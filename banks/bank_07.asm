; Bank 07 at A000h. page_a000_07 maps this window.

; A000h. Fills 14 bytes at in_car with 0.
car_state_clear:
	ld hl,in_car
	ld bc,0000dh
	jp fill_byte
; A009h. The elevator, by elev_step. On the map: 0 waits for a punch on a call button, 1
; for the car, 2 to 5 open and shut the doors. In the car: 6 the buttons, 7 and 8 shut
; the doors and start, 9 rides, 0Ah to 0Ch stop and open. 0Dh and 0Eh follow when he
; gets out, and 0Fh to 13h are the ambush of Ultrabox.
car_run:
	call car_dropped_test
	ld a,(elev_step)
	call dispatch_a
	defw car_await_call
	defw car_await_car
	defw car_await_doors
	defw car_doors_opening
	defw car_doors_open
	defw car_doors_closing
	defw car_inside_open
	defw car_inside_closing
	defw car_starts
	defw car_rides
	defw car_stops
	defw car_stopped
	defw car_inside_opening
	defw car_left_closing
	defw car_rear_open
	defw ambush_stop
	defw ambush_ride
	defw ambush_ride_end
	defw ambush_dark
	defw ambush_over
; A03Ah. Once Snake has left by a door or over the edge of the screen, the elevator
; there is dropped.
car_dropped_test:
	ld a,(elev_slot)
	or a
	ret z
	ld a,(elev_left)
	or a
	jr nz,car_drop
	ld a,(edge_id)
	or a
	ret z
car_drop:
	xor a
	ld (door_open),a
	ld (elev_doors_moving),a
	jp car_release
; A054h. elev_step 0. A punch on a call button (car_call_test) lights it and calls the
; car.
car_await_call:
	call elev_floor_here
	call car_call_test
	ld a,(elev_slot)
	or a
	ret z
	xor a
	ld (elev_left),a
	call draw_button_on
	ld b,car.called
	call car_field
	ld (hl),001h
	call car_next_step
	call car_doors_prepare
	jp sfx_switch
; A076h. Increments elev_step.
car_next_step:
	ld hl,elev_step
	inc (hl)
	ret
; A07Bh. elev_step 1. Until the car is on this floor.
car_await_car:
	ld b,car.floor
	call car_field
	ld a,(elev_floor)
	cp (hl)
	ret nz
	call car_to_elev
	call car_next_step
	ld hl,elev_wait
	ld (hl),020h
	jp sfx_elev_slow
; A093h. last, idx and floor of the car go to floor_lim, floor_idx and elev_floor.
car_to_elev:
	ld b,car.last
	call car_field
	ld de,floor_lim
	ldi
	ldi
	ldi
	ret
; A0A2h. HL is byte B of the car in elev_slot.
car_field:
	ld a,(elev_slot)
	dec a
	add a,a
	add a,a
	add a,a
	add a,b
	ld hl,cars
	jp add_hl_a
; A0B0h. elev_step 2. 20h frames, then the button goes out and the doors open.
car_await_doors:
	ld hl,elev_wait
	dec (hl)
	ret nz
	call draw_button
	call car_next_step
	ld a,001h
	ld (elev_doors_moving),a
	call car_doors_prepare
	jp sfx_door
; A0C6h. elev_step 3. The doors open, 2 pixels a frame up to 10h.
car_doors_opening:
	ld a,(door_open)
	add a,002h
	ld (door_open),a
	call slide_door
	ld a,(door_open)
	cp 010h
	ret nz
	ld a,040h
	ld (elev_wait),a
	xor a
	ld (elev_doors_moving),a
	jr car_next_step
; A0E2h. elev_step 4. The doors stay open for 40h frames. If Snake walks in, step 5 is
; left out. In the women's toilet Natasha comes along from here on (follow_mode 1).
car_doors_open:
	call car_entered_test
	jr nc,car_doors_wait
	call enter_car
	ld a,(follow_mode)
	or a
	jr nz,car_doors_entered
	ld a,(gfx_id)
	cp 018h
	jr nz,car_doors_entered
	ld a,story_reached_b3
	call test_story_07
	jr nz,car_doors_entered
	ld a,001h
	ld (follow_mode),a
	ld hl,story_flags+(story_natasha_met>>3)
	set 7-(story_natasha_met&7),(hl)
	ld hl,story_flags+(story_natasha_ahead>>3)
	res 7-(story_natasha_ahead&7),(hl)
car_doors_entered:
	call tick_followers_07
	call car_next_step
	jp car_next_step
car_doors_wait:
	ld hl,elev_wait
	dec (hl)
	ret nz
	call car_next_step
	ld a,001h
	ld (elev_doors_moving),a
	call car_doors_put_back
	jp sfx_door
; A129h. Carry when Snake walks up into the open car. Not in the cardboard box, not
; under the bucket.
car_entered_test:
	ld a,(dir)
	dec a
	jr nz,car_entered_no
	ld a,(equipped_item)
	cp equip_box
	jr z,car_entered_no
	cp equip_bucket
	jr z,car_entered_no
	ld a,(door_top)
	ld b,a
	sub 004h
	ld c,a
	ld a,(pos_y)
	cp b
	ret nc
	cp c
	jr c,car_entered_no
	ld a,(door_x)
	ld b,a
	add a,020h
	ld c,a
	ld a,(pos_x)
	cp b
	jr c,car_entered_no
	cp c
	ret
car_entered_no:
	and a
	ret
; A15Ah. elev_step 5. Nobody got in: the doors shut, and the elevator is free again.
car_doors_closing:
	ld a,(door_open)
	sub 002h
	ld (door_open),a
	call slide_door
	ld a,(door_open)
	or a
	ret nz
	ld b,car.called
	call car_field
	xor a
	ld (hl),a
	ld (elev_doors_moving),a
	ld (elev_step),a
	ld (elev_slot),a
	ret
; A17Bh. elev_step 6. In the car with the doors open: he walks out (car_leave), or
; punches a button.
car_inside_open:
	call car_leave
	ld a,(elev_step)
	cp 00dh
	ret nc
	call car_buttons
	ld a,(elev_dir)
	or a
	ret z
	ld a,010h
	ld (door_open),a
	ld a,002h
	ld (elev_wait),a
	call car_next_step
	jp sfx_switch
; A19Ch. elev_step 7. The doors shut, 2 pixels every other frame.
car_inside_closing:
	ld hl,elev_wait
	dec (hl)
	ret nz
	ld a,002h
	ld (hl),a
	ld a,(door_open)
	sub 002h
	ld (door_open),a
	call slide_door
	ld a,(door_open)
	or a
	ret nz
	ld a,010h
	ld (elev_wait),a
	ld a,002h
	ld (car_phase),a
	jp car_next_step
; A1C1h. elev_step 8. After 10h frames the car starts for the next floor of its list.
car_starts:
	ld hl,elev_wait
	dec (hl)
	ret nz
	ld hl,elev_wait
	ld (hl),018h
	call elev_dest_next
	call sfx_elev_move
	jp car_next_step
; A1D4h. elev_step 9. The lines of the shaft run past, the arrow blinks, and elev_floor
; counts up to elev_dest: a floor every 18h frames, or 0Ch in elevators 4 to 6, those of
; the Tower. There is no floor 0. Not while Ultrabox attacks.
car_rides:
	ld a,(ultrabox_step)
	or a
	ret nz
	call elev_shaft_move
	call car_arrow_blink
	ld hl,elev_wait
	dec (hl)
	jr z,car_rides_floor
	ld a,(hl)
	cp 008h
	ret nz
	ld a,(elev_dir)
	ld b,0ffh
	dec a
	jr z,car_rides_near
	ld b,001h
car_rides_near:
	ld a,(elev_dest)
	add a,b
	or a
	jr nz,car_rides_near_test
	add a,b
car_rides_near_test:
	ld hl,elev_floor
	cp (hl)
	jp z,sfx_elev_slow
	ret
car_rides_floor:
	ld a,(elev_dir)
	ld b,001h
	dec a
	jr z,car_rides_floor_add
	ld b,0ffh
car_rides_floor_add:
	ld hl,elev_floor
	ld a,(hl)
	add a,b
	or a
	jr nz,car_rides_floor_put
	add a,b
car_rides_floor_put:
	ld (hl),a
	call elev_floor_draw
	call ultrabox_ambush
	ld a,(ultrabox_step)
	or a
	ret nz
	ld b,018h
	ld a,(elev_slot)
	cp 004h
	jr c,car_rides_floor_wait
	cp 007h
	jr nc,car_rides_floor_wait
	ld b,00ch
car_rides_floor_wait:
	ld hl,elev_wait
	ld (hl),b
	ld a,(elev_floor)
	ld hl,elev_dest
	cp (hl)
	ret nz
	ld hl,elev_wait
	ld (hl),008h
	call elev_shaft_erase
	jp car_next_step
; A248h. Car 5 on its way up reaches floor 19 (13h) with the hang glider in his bag: it
; turns round, and step 0Fh starts Ultrabox's ambush.
ultrabox_ambush:
	ld a,(elev_floor)
	cp 013h
	ret nz
	ld a,(rec_glider)
	or a
	ret z
	ld a,(elev_slot)
	cp 005h
	ret nz
	ld a,(elev_dir)
	dec a
	ret nz
	ld a,002h
	ld (elev_dir),a
	call elev_dest_next
	ld a,00fh
	ld (elev_step),a
	call elev_shaft_reset
	ld hl,elev_wait
	ld (hl),010h
	jp sfx_elev_slow
; A276h. elev_step 0Ah. The picture shakes in the last frames (VDP register 18), and the
; car stands.
car_stops:
	ld hl,elev_wait
	dec (hl)
	jr z,car_stops_done
	ld a,(hl)
	cp 005h
	ret nc
	jr car_stops_shake
car_stops_done:
	ld (hl),020h
	call car_next_step
	call shake_off
	jp sfx_elev_stop
car_stops_shake:
	ld a,(elev_wait)
	dec a
	ld b,0e0h
	rra
	jr c,shake_put
; A296h. Writes 0 to VDP register 12.
shake_off:
	ld b,000h
shake_put:
	ld c,012h
	jp WRTVDP
; A29Dh. elev_step 0Bh. 20h frames before the doors open. A punch on a button in that
; time goes straight on to the next floor.
car_stopped:
	ld hl,elev_wait
	dec (hl)
	jr z,car_stopped_open
	call car_buttons
	ld a,(elev_dir)
	or a
	ret z
	ld a,008h
	ld (elev_step),a
	ld a,010h
	ld (elev_wait),a
	jp sfx_switch
car_stopped_open:
	ld a,002h
	ld (elev_wait),a
	call car_next_step
	jp sfx_door
; A2C3h. elev_step 0Ch. The doors open, and back to step 6.
car_inside_opening:
	ld hl,elev_wait
	dec (hl)
	ret nz
	ld a,002h
	ld (elev_wait),a
	ld a,(door_open)
	add a,002h
	ld (door_open),a
	call slide_door
	ld a,(door_open)
	cp 010h
	ret nz
	ld a,001h
	ld (car_phase),a
	ld a,006h
	ld (elev_step),a
	ret
; A2E9h. elev_step 0Dh. Snake is out: the doors shut behind him, or he has left the
; screen.
car_left_closing:
	ld a,(edge_id)
	or a
	jr nz,car_release
	ld a,(door_open)
	sub 002h
	ld (door_open),a
	call slide_door
	ld a,(door_open)
	or a
	ret nz
; The elevator is free. What he laid down inside is gone.
car_release:
	ld b,car.called
	call car_field
	xor a
	ld (hl),a
	ld (elev_step),a
	ld (elev_slot),a
	inc a
	ld (elev_shut),a
	ld c,003h
	jp laid_forget_07
; A315h. elev_step 0Eh. Elevator 8 on the Zanzibar rear has no call button: it stays
; open there until he walks back in.
car_rear_open:
	call car_entered_test
	ret nc
	call enter_car
	ld a,(follow_mode)
	or a
	call nz,tick_followers_07
	ld a,006h
	ld (elev_step),a
	ret
; A329h. elev_step 0Fh. The car stops with a jolt, and the fight with the Ultrabox team
; begins (ultrabox_step 1).
ambush_stop:
	ld hl,elev_wait
	dec (hl)
	jr z,ambush_stop_done
	ld a,(hl)
	cp 004h
	ld b,0e0h
	jr z,ambush_stop_shake
	cp 002h
	ld b,020h
	jr z,ambush_stop_shake
	or a
	ret nz
ambush_stop_done:
	call shake_off
	xor a
	ld (elev_running),a
	inc a
	ld (ultrabox_step),a
	ld hl,elev_wait
	ld (hl),002h
	jp car_next_step
ambush_stop_shake:
	ld c,012h
	jp WRTVDP
; A356h. elev_step 10h. They are beaten and Snake has card 7: the long ride down, a
; floor every other frame, with its own song.
ambush_ride:
	ld a,(boss_progress+10)
	cp 0ffh
	ret nz
	ld a,(rec_card7)
	or a
	ret z
	ld hl,elev_running
	ld a,(hl)
	or a
	jr nz,ambush_ride_go
	ld (hl),001h
	call snd_stop_sfx
	call bgm_long_ride
ambush_ride_go:
	call ambush_shake
	call elev_shaft_move
	ld hl,elev_wait
	dec (hl)
	ret nz
	ld (hl),002h
	ld hl,elev_floor
	dec (hl)
	call elev_floor_draw
	ld hl,elev_floor
	ld a,(elev_dest)
	cp (hl)
	ret nz
	call shake_off
	call elev_shaft_erase
	ld hl,elev_wait
	ld (hl),008h
	call bgm_long_ride_end
	jp car_next_step
; A39Dh. Odd elev_wait writes E0h to register 12. Even writes 0.
ambush_shake:
	ld a,(elev_wait)
	ld b,0f0h
	rra
	jp c,shake_put
	jp shake_off
; A3A9h. elev_step 11h. Shakes for 8 more frames, then the screen goes dark.
ambush_ride_end:
	call ambush_shake_hard
	ld hl,elev_wait
	dec (hl)
	ret nz
	call shake_off
	ld hl,elev_wait
	ld (hl),020h
	call screen_off
	jp car_next_step
; A3BFh. Odd elev_wait writes E0h to register 12. Even writes 20h.
ambush_shake_hard:
	ld a,(elev_wait)
	rra
	ld b,0e0h
	jr c,ambush_shake_hard_put
	ld b,020h
ambush_shake_hard_put:
	ld c,012h
	jp WRTVDP
; A3CEh. elev_step 12h. 20h frames in the dark, then the doors stand open and everything
; is red.
ambush_dark:
	call screen_off
	ld hl,elev_wait
	dec (hl)
	ret nz
	ld a,010h
	ld (door_open),a
	call slide_door
	ld hl,elev_colors_due
	ld (hl),000h
	call elevator_red_colors
	call screen_on
	call sfx_elev_arrive
	xor a
	ld (elev_running),a
	jp car_next_step
; A3F3h. elev_step 13h. He walks out. Without card 7 he is kept inside (car_bound).
ambush_over:
	ld hl,elev_colors_due
	ld a,(hl)
	or a
	jr z,ambush_over_go
	ld (hl),000h
	call elevator_red_colors
ambush_over_go:
	ld hl,car_bound
	ld (hl),000h
	ld a,(rec_card7)
	or a
	jp nz,car_leave
	inc (hl)
	ret
; A40Dh. Enter the car. Sets in_car and car_phase, draws the interior,
; then stores pos_y 50h, pos_x 60h, dir 2, and act_car_in.
enter_car:
	xor a
	ld (gas_cloud_on),a
	ld (elev_dir),a
	ld (hold),a
	inc a
	ld (in_car),a
	ld (car_phase),a
	ld hl,pins
	ld bc,0000fh
	call fill_byte
	call car_explosions_clear
	ld hl,shots
	ld bc,0005fh
	call fill_byte
	call ultrabox_no_alert
	call elevator_tiles_load
	call actors_reset
	call hide_sprites
	call redraw_car
	call elev_shaft_reset
	ld hl,lim0
	ld (hl),040h
	inc hl
	ld (hl),081h
	ld a,050h
	ld (pos_y),a
	ld a,060h
	ld (pos_x),a
	ld a,act_car_in
	ld (player_state),a
	ld a,(crouched)
	or a
	jr z,enter_car_pose
	ld a,002h
enter_car_pose:
	ld (op_id),a
	ld a,002h
	ld (dir),a
	ld (last_dir),a
	ret
; A470h. Getting into car 5 with the hang glider, or car 9, ends an alert, so the ambush
; starts without one.
ultrabox_no_alert:
	ld a,(elev_slot)
	cp 005h
	jr nz,ultrabox_no_alert_9
	ld a,(rec_glider)
	or a
	ret z
	ld a,(pager_index)
	cp zone_tower_floor_20
	ret z
	ld a,(phase)
	or a
	ret z
ultrabox_alert_end:
	call clear_phase_07
	jp area_song_start_07
ultrabox_no_alert_9:
	cp 009h
	ret nz
	ld a,(pager_index)
	cp zone_tower_rear
	ret nz
	ld a,(phase)
	or a
	ret z
	jr ultrabox_alert_end
; A49Dh. Fills 40h bytes at explosions with 0.
car_explosions_clear:
	ld hl,explosions
	ld bc,0003fh
	jp fill_byte
; A4A6h. Redraws the screen on entering the car. Clears both pages, draws
; the interior, stamps it into the doorway, draws the floor, and shows the page.
redraw_car:
	call sprites_off
	xor a
	call play_area_clear_a
	ld a,001h
	call play_area_clear_a
	call panel_copy_far
	call radar_draw_07
	ld a,(vram_page)
	xor 001h
	ld (vram_page),a
	call radar_finish_07
	call elevator_colors
	call draw_interior
	call car_doors_prepare
	ld a,(ultrabox_step)
	or a
	call z,erase_car_pic
	call elev_floor_draw
	ld a,(vram_page)
	call show_page
	ld a,(story_flags+(story_petro_met>>3))
	bit 7-(story_petro_met&7),a
	jr nz,redraw_car_end
	ld hl,follower_b
	ld (hl),000h
redraw_car_end:
	jp sprites_on
; A4EBh. equipped_item 2 and gfx_id 2Ah returns. elev_step of 1 draws the lit button and the door.
car_door_draw:
	ld a,(equipped_item)
	cp equip_binoculars
	jr nz,car_door_draw_go
	ld a,(gfx_id)
	cp 02ah
	ret z
	ld a,(pan_moved)
	or a
	ret nz
car_door_draw_go:
	ld a,(elev_step)
	or a
	ret z
	cp 001h
	call z,draw_button_on
	jp slide_door
; A50Ah. A punch up at a call button of this screen: elev_slot is its elevator.
car_call_test:
	ld a,(player_state)
	cp act_punch
	ret nz
	ld a,(dir)
	dec a
	ret nz
	ld hl,call_recs
car_call_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call car_call_match
	pop hl
	ld a,(elev_slot)
	or a
	jr nz,car_call_natasha
	ld de,00008h
	add hl,de
	jr car_call_loop
; Elevator 3, in the women's toilet on 4F, does not come before Snake has met Natasha.
car_call_natasha:
	ld a,(elev_slot)
	cp 003h
	ret nz
	ld a,(natasha_joined)
	or a
	ret nz
	ld a,(story_flags+(story_natasha_met>>3))
	bit 7-(story_natasha_met&7),a
	ret nz
	xor a
	ld (elev_slot),a
	ret
; A543h. A hit stores elev_slot and the places of the button and the door. Elevator 5 is
; sealed once Ultrabox is beaten.
car_call_match:
	ld a,(pager_index)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	cp 0ffh
	jr z,car_call_toilet
	cp 0feh
	jr z,car_call_room_2e
	jr car_call_screen
car_call_toilet:
	ld a,(gfx_id)
	cp 018h
	ret nz
	ld a,(screen_id)
	dec a
	ret nz
	jr car_call_button
car_call_room_2e:
	ld a,(gfx_id)
	cp 02eh
	ret nz
	jr car_call_button
car_call_screen:
	ld a,(screen_id)
	cp (hl)
	ret nz
car_call_button:
	inc hl
	ld a,(elev_slot)
	cp (hl)
	ret z
	ld b,(hl)
	inc hl
	ld a,(hl)
	ld (btn_y),a
	ld a,(pos_y)
	sub 01ch
	cp (hl)
	ret c
	ld a,(hl)
	add a,010h
	ld c,a
	ld a,(pos_y)
	sub 01ch
	cp c
	ret nc
	inc hl
	ld a,(hl)
	ld (btn_x),a
	ld a,(pos_x)
	add a,004h
	cp (hl)
	ret c
	ld a,(hl)
	add a,010h
	ld c,a
	ld a,(pos_x)
	add a,004h
	cp c
	ret nc
	ld a,b
	ld (elev_slot),a
	ld a,(story_flags+(story_ultrabox_beaten>>3))
	bit 7-(story_ultrabox_beaten&7),a
	jr z,car_call_door
	ld a,b
	cp 005h
	jr nz,car_call_door
	xor a
	ld (elev_slot),a
	ret
car_call_door:
	inc hl
	ld de,door_y
	ldi
	ldi
	ldi
	ret
; A5C3h. Draws the idle call button at btn_y, btn_x. The picture comes from button_origin.
draw_button:
	call button_origin
; A5C6h. Copies that 8 by 8 picture onto the button.
copy_button:
	ld de,(btn_y)
	ld a,(vram_page)
	rlca
	rlca
	or 002h
	ld bc,00808h
	jp hmmm
; A5D7h. Draws the lit call button. The source X is 10h to the right, or 8 when pager_index is 7 or more.
draw_button_on:
	call button_origin
	ld a,(pager_index)
	cp zone_zanzibar_rear
	ld a,010h
	jr c,draw_button_lit
	ld a,008h
draw_button_lit:
	add a,h
	ld h,a
	jr copy_button
; A5E9h. Returns the call-button picture origin in HL. pager_index selects it. The last case is (C8h, F0h) for slot 1 and (D0h, F0h) otherwise.
button_origin:
	ld a,(pager_index)
	ld hl,07028h
	cp zone_prison_b3
	ret z
	cp zone_prison_b1
	ret z
	ld hl,0e878h
	cp zone_tower_floor_10
	ret z
	cp zone_tower_floor_20
	ret z
	cp zone_tower_floor_30
	ret z
	ld hl,070a8h
	cp zone_tower_floor_1
	ret z
	ld l,0f8h
	cp 00ah
	ret z
	ld hl,0a830h
	cp 008h
	ret z
	ld hl,0c8f0h
	ld a,(elev_slot)
	dec a
	ret z
	ld h,0d0h
	ret
; A61Dh. Arms elev_dir from the car panel. A punch facing up, with pos_y in
; 40h..5Bh. pos_x 77h..7Fh is up and stores 1, unless floor_idx has reached
; floor_lim. pos_x 3Ch..47h is down and stores 2, unless floor_idx is 0 or
; the pager is 11h or 12h. Any other punch clears elev_dir.
car_buttons:
	xor a
	ld (elev_dir),a
	ld a,(player_state)
	cp act_punch
	ret nz
	ld a,(dir)
	dec a
	ret nz
	ld a,(pos_y)
	cp 040h
	ret c
	cp 05ch
	ret nc
	ld a,(pos_x)
	cp 03ch
	ret c
	cp 048h
	jr c,car_button_down
car_button_up:
	cp 077h
	ret c
	cp 080h
	ret nc
	ld hl,floor_lim
	ld a,(floor_idx)
	cp (hl)
	ret nc
	ld a,001h
	ld (elev_dir),a
	ret
car_button_down:
	ld a,(pager_index)
	cp zone_prison_b3
	ret z
	cp zone_prison_escape
	ret z
	ld a,(floor_idx)
	or a
	ret z
	ld a,002h
	ld (elev_dir),a
	ret
; A667h. The floor Snake is on, by zone: 1 up, FFh B1, FEh B2, FDh B3. Screen 23h of
; Zanzibar B2, elevator 5, says B1.
elev_floor_here:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	jr z,elev_floor_b2
	ld hl,elev_floor_tab
	call lookup_byte
	ld (elev_floor),a
	ret
elev_floor_b2:
	ld a,(screen_id)
	cp 023h
	ld a,0ffh
	jr z,elev_floor_put
	dec a
elev_floor_put:
	ld (elev_floor),a
	ret
elev_floor_tab:
	defb 000h,001h,002h,003h,004h,0ffh,0feh,001h,0fdh,001h,001h,001h,00ah,014h,01eh,01fh,001h,001h,0fdh,0ffh
; A69Ah. Facing up in the doorway (pos_y below 50h, pos_x in 58h..68h) leaves the car.
; The floor record supplies the exit pos_y and pos_x. dir becomes 2. in_car and car_phase clear.
; Slot 2 floor 4 exits at (80h, ACh) and the pager becomes 4.
car_leave:
	ld a,(dir)
	dec a
	ret nz
	ld a,(pos_y)
	cp 050h
	ret nc
	ld a,(pos_x)
	cp 058h
	ret c
	cp 069h
	ret nc
	xor a
	ld (in_car),a
	call car_explosions_clear
	ld hl,car_floors
	ld a,(elev_slot)
	dec a
	call lookup_word
	ld a,(floor_idx)
	add a,a
	add a,a
	inc a
	call add_hl_a
	ld b,(hl)
	inc hl
	ld a,(hl)
	ld (pos_y),a
	inc hl
	ld a,(hl)
	ld (pos_x),a
	ld a,002h
	ld (dir),a
	ld (last_dir),a
	xor a
	ld (car_phase),a
	push bc
	call hide_sprites
	call tick_followers_07
	pop bc
	call car_leave_zone
	call door_place_find
	ld a,010h
	ld (door_open),a
	call car_doors_prepare
	call slide_door
	call car_leave_step
	ld b,001h
	call car_field
	ld (hl),000h
	inc hl
	inc hl
	ex de,hl
	ld hl,floor_lim
	ldi
	ldi
	ldi
	ret
; A70Fh. elev_slot of 8 and elev_floor of 1 stores 0Eh at elev_step. Otherwise 0Dh.
car_leave_step:
	ld a,(elev_slot)
	cp 008h
	jr nz,car_leave_step_put
	ld a,(elev_floor)
	cp 001h
	jr nz,car_leave_step_put
	ld a,00eh
	ld (elev_step),a
	ld hl,door_x
	ld (hl),060h
	inc hl
	ld (hl),029h
	ret
car_leave_step_put:
	ld a,00dh
	ld (elev_step),a
	ret
; A731h. The zone B, and the cell for the elevators that go from one building or level
; of the map to another. Elevators 3, 8 and 9 end in a room at one end.
car_leave_zone:
	ld a,(pager_index)
	sub 00bh
	cp 006h
	push bc
	call c,zone_tiles_restore_07
	pop bc
	ld a,(elev_slot)
	cp 003h
	jp z,car_leave_3
	cp 005h
	jr z,car_leave_5
	cp 007h
	jr z,car_leave_7
	cp 008h
	jr z,car_leave_8
	cp 009h
	jr z,car_leave_9
	cp 00ah
	jp nz,car_leave_map
	ld hl,cell0
	push bc
	ld a,(elev_floor)
	cp 001h
	ld bc,00106h
	jr z,car_leave_10_put
	ld bc,00c07h
car_leave_10_put:
	ld (hl),b
	inc hl
	ld (hl),c
	pop bc
	jr car_leave_map
car_leave_7:
	ld a,(elev_floor)
	cp 001h
	jr nz,car_leave_map
	ld hl,cell0
	ld (hl),001h
	inc hl
	ld (hl),009h
	jr car_leave_map
car_leave_5:
	ld hl,cell0
	ld (hl),004h
	ld a,(elev_floor)
	rla
	jr nc,car_leave_5_put
	ld (hl),00ch
car_leave_5_put:
	inc hl
	ld (hl),007h
	jr car_leave_map
car_leave_8:
	ld a,(elev_floor)
	rla
	jr nc,car_leave_8_room
	ld hl,cell0
	ld (hl),005h
	inc hl
	ld (hl),005h
	jr car_leave_map
car_leave_8_room:
	ld hl,cell0
	ld (hl),001h
	inc hl
	ld (hl),008h
	ld a,02ah
	ld (gfx_id),a
	ld a,b
	jp zone_change_07
car_leave_9:
	ld a,(elev_floor)
	rla
	jr nc,car_leave_9_room
	ld hl,cell0
	ld (hl),002h
	inc hl
	ld (hl),007h
	jr car_leave_map
car_leave_9_room:
	ld hl,cell0
	ld (hl),001h
	inc hl
	ld (hl),007h
	ld a,02eh
	ld (gfx_id),a
	ld a,b
	jp zone_change_07
car_leave_3:
	ld a,(elev_floor)
	rla
	jr nc,car_leave_3_room
	ld a,007h
	ld (cell1),a
car_leave_map:
	xor a
	ld (gfx_id),a
	ld a,(phase)
	and a
	ld a,b
	jr z,car_leave_set_zone
	push af
	cp 00ch
	call z,phase_end_07
	pop af
	push af
	cp 006h
	call z,phase_end_07
	pop af
car_leave_set_zone:
	jp zone_change_07
car_leave_3_room:
	ld a,008h
	ld (cell1),a
	ld a,018h
	ld (gfx_id),a
	ld a,b
	jp zone_change_07
; A80Bh. The place of the elevator door on the new screen.
door_place_find:
	ld hl,call_recs
door_place_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call door_place_match
	pop hl
	ret c
	ld de,00008h
	add hl,de
	jr door_place_loop
; A81Eh. pager_index and elev_slot matching the record returns carry.
door_place_match:
	ld a,(pager_index)
	cp (hl)
	jr nz,door_place_no
	inc hl
	inc hl
	ld a,(elev_slot)
	cp (hl)
	jr nz,door_place_no
	inc hl
	inc hl
	inc hl
	ld de,door_y
	ldi
	ldi
	scf
	ret
door_place_no:
	or a
	ret
; A83Ah. Copies the two door panels to page 0, where slide_door takes them from, and
; keeps what was there.
car_doors_prepare:
	call car_doors_copy
	ld hl,0c0e0h
	ld de,0a0b0h
	call car_doors_keep
	ld hl,0c0f0h
	ld de,0b0b0h
	call car_doors_keep
	ld hl,0f0e0h
	ld de,0c0b0h
	call car_doors_keep
	ld hl,0f0f0h
	ld de,0d0b0h
; A85Eh. Copies one of those squares from page 0 to page 3.
car_doors_keep:
	ld a,00ch
	jr copy_16_square
; A862h. Clears the doorway and copies the four saved squares back onto page 0.
car_doors_put_back:
	ld hl,0c0e0h
	ld bc,04020h
	xor a
	ld d,a
	call hmmv
	ld de,0c0e0h
	ld hl,0a0b0h
	call car_doors_put_square
	ld de,0c0f0h
	ld hl,0b0b0h
	call car_doors_put_square
	ld de,0f0e0h
	ld hl,0c0b0h
	call car_doors_put_square
	ld de,0f0f0h
	ld hl,0d0b0h
; A88Eh. Copies one saved square from page 3 back to page 0.
car_doors_put_square:
	ld a,003h
; A890h. Shared 16 by 16 copy. BC is the size and A is the page pair.
copy_16_square:
	ld bc,01010h
car_copy:
	jp hmmm
; A896h. Clears the doorway and copies the two 16 by 26 panels from door_origin.
car_doors_copy:
	call car_doors_clear
	ld b,000h
	call door_origin
	ex de,hl
	ld de,0c0e5h
	push de
	push hl
	call car_door_copy
	pop hl
	pop de
	ld a,h
	add a,010h
	ld h,a
	ld a,d
	add a,030h
	ld d,a
; A8B1h. Copies one 16 by 26 panel. The source page is vram_page and the destination page is 0.
car_door_copy:
	ld bc,0101ah
	ld a,(vram_page)
	jr car_copy
; A8B9h. Clears the doorway on page 0. The rectangle is (C0h, D4h), 40h by 2Ch.
car_doors_clear:
	ld hl,0c0d4h
	ld bc,0402ch
	xor a
	ld d,a
	jr car_fill
; A8C3h. Erases the interior source after the panels are copied. (50h, 2Dh), 20h by 19h, on vram_page.
erase_car_pic:
	ld hl,0502dh
	ld bc,02019h
	ld a,(vram_page)
	ld d,a
	xor a
car_fill:
	jp hmmv
; A8D1h. Draws the sliding door at door_open. 0 is shut and 10h is open.
slide_door:
	call slide_door_right
	jr slide_door_left
; A8D6h. Right half. Source X is F0h minus door_open, and the destination X is the origin plus 10h.
slide_door_right:
	ld a,(door_open)
	ld b,a
	ld a,0f0h
	sub b
	ld h,a
	ld l,0e5h
	ld b,010h
	call door_origin
; A8E5h. Copies one 16 by 26 strip from page 0 onto vram_page.
slide_door_copy:
	ld bc,0101ah
	ld a,(vram_page)
	rlca
	rlca
	jp hmmm
; A8F0h. Left half. Source X is C0h plus door_open, and the destination X is the origin.
slide_door_left:
	ld a,(door_open)
	add a,0c0h
	ld h,a
	ld l,0e5h
	ld b,000h
	call door_origin
	jr slide_door_copy
; A8FFh. Panel origin in DE. On the map that is the door. In the car it is (50h, 28h).
; Then adds B to X and 5 to Y.
door_origin:
	ld a,(door_x)
	ld d,a
	ld a,(door_y)
	ld e,a
	ld a,(in_car)
	or a
	jr z,door_origin_put
	ld de,05028h
door_origin_put:
	ld a,d
	add a,b
	ld d,a
	ld a,e
	add a,005h
	ld e,a
	ret
; A918h. The next floor of the list goes to elev_dest.
elev_dest_next:
	call floor_idx_step
	ld hl,car_floors
	ld a,(elev_slot)
	dec a
	call lookup_word
	ld a,(floor_idx)
	add a,a
	add a,a
	call lookup_byte
	ld (elev_dest),a
	ret
; A931h. elev_dir of 1 adds 1 to floor_idx. 2 subtracts 1. 0 leaves it.
floor_idx_step:
	ld a,(elev_dir)
	or a
	ret z
	ld b,001h
	dec a
	ld a,(floor_idx)
	jr z,floor_idx_put
	ld b,0ffh
floor_idx_put:
	add a,b
	ld (floor_idx),a
	ret
; A945h. elev_slot clear returns. Otherwise it stores the looked-up byte at elev_floor.
elev_floor_unused:
	ld a,(elev_slot)
	or a
	ret z
	dec a
	ld hl,car_floors
	call lookup_word
	ld a,(floor_idx)
	add a,a
	add a,a
	call lookup_byte
	ld (elev_floor),a
	ret
; A95Dh. The arrow he punched blinks, every 4 frames.
car_arrow_blink:
	ld hl,0e8d0h
	ld de,07830h
	ld a,(elev_dir)
	dec a
	jr z,car_arrow_pick
	ld h,0e0h
	ld d,040h
car_arrow_pick:
	ld a,(elev_wait)
	rra
	rra
	jr nc,car_arrow_put
	ld bc,01000h
	add hl,bc
car_arrow_put:
	ld bc,00808h
	ld a,(vram_page)
	rlca
	rlca
	or 002h
	jp hmmm
; A985h. All ten elevators at their first floors, for a new or a continued game.
cars_load:
	call page_8000_39
	ld de,cars
	ld hl,bank_39_3a.cars_start
	ld bc,00050h
	ldir
	jp after_123_a000_07
; A996h. Moves the elevators, once a frame. Number 10 only runs while Snake uses it. The
; loop goes on over six more slots that nothing fills.
cars_walk:
	ld ix,cars
	ld b,010h
cars_loop:
	ld a,(ix+car.list)
	or a
	jr z,cars_next
	cp 00ah
	jr nz,cars_one
	ld a,(elev_slot)
	cp 00ah
	jr nz,cars_next
cars_one:
	push bc
	call car_tick
	pop bc
cars_next:
	ld de,00008h
	add ix,de
	djnz cars_loop
	ret
; A9BAh. Every 20h frames it goes one floor.
car_tick:
	dec (ix+car.wait)
	ret nz
	ld (ix+car.wait),020h
	call car_step
	call car_floor_set
	ret
; A9C9h. Called, it comes nearer to elev_floor. Otherwise it goes up or down at random.
car_step:
	ld a,(ix+car.called)
	or a
	jr z,car_wander
	ld a,(ix+car.floor)
	add a,010h
	ld b,a
	ld a,(elev_floor)
	add a,010h
	cp b
	ret z
	jr c,car_idx_down
	jr car_idx_up
car_wander:
	ld a,r
	rra
	jr c,car_idx_up
car_idx_down:
	ld a,(ix+car.idx)
	or a
	ret z
	dec (ix+car.idx)
	ret
car_idx_up:
	ld a,(ix+car.idx)
	cp (ix+car.last)
	ret z
	inc (ix+car.idx)
	ret
; A9F9h. floor from idx, by the list in car_floors.
car_floor_set:
	ld a,(ix+car.list)
	dec a
	ld hl,car_floors
	call lookup_word
	ld a,(ix+car.idx)
	add a,a
	add a,a
	call lookup_byte
	ld (ix+car.floor),a
	ret
; Byte 0 is the floor id. Byte 1 is passed to car_leave_zone in B.
; Bytes 2 and 3 are the exit pos_y and pos_x car_leave stores.
; car_floors_2 is slot 2, the 1F car: floors 1, 2, 3, 4.
car_floors:
	defw car_floors_1,car_floors_2,car_floors_3,car_floors_4,car_floors_5
	defw car_floors_6,car_floors_7,car_floors_8,car_floors_9,car_floors_10
car_floors_1:
	defb 0feh,006h,0ach,040h
	defb 0ffh,005h,0ach,040h
	defb 002h,002h,0ach,040h
car_floors_2:
	defb 001h,001h,0ach,080h
	defb 002h,002h,0ach,080h
	defb 003h,003h,0ach,080h
	defb 004h,004h,0ach,080h
car_floors_3:
	defb 0fdh,008h,06ch,080h
	defb 004h,004h,04ch,090h
car_floors_4:
	defb 001h,00bh,04ch,050h
	defb 01eh,00eh,04ch,050h
car_floors_5:
	defb 0ffh,006h,0ach,030h
	defb 001h,00bh,0ach,030h
	defb 014h,00dh,0ach,030h
car_floors_6:
	defb 001h,00bh,04ch,090h
	defb 00ah,00ch,04ch,090h
car_floors_7:
	defb 0fdh,008h,06ch,060h
	defb 001h,00ah,08ch,060h
car_floors_8:
	defb 0fdh,008h,06ch,060h
	defb 001h,007h,029h,070h
car_floors_9:
	defb 0ffh,013h,02ch,060h
	defb 001h,00ah,02ch,060h
car_floors_10:
	defb 0fdh,012h,070h,050h
	defb 001h,011h,070h,050h
; Eight bytes: pager, screen, slot, button Y, button X, door_y, door_x, door_top.
; Screen FFh is gfx_id 18h on screen 1. FEh is gfx_id 2Eh. D0h is not a call.
; A punch facing up hits when pos_y-1Ch is inside [button Y, +10h)
; and pos_x+4 is inside [button X, +10h). The 1F punch hit record 0.
call_recs:
	defb 001h,00bh,002h,088h,090h,07fh,070h,0a8h
	defb 002h,004h,001h,088h,028h,07fh,030h,0a8h
	defb 002h,004h,002h,088h,090h,07fh,070h,0a8h
	defb 003h,00ah,002h,088h,090h,07fh,070h,0a8h
	defb 004h,00ch,002h,088h,090h,07fh,070h,0a8h
	defb 004h,0ffh,003h,028h,0a0h,01fh,080h,048h
	defb 005h,004h,001h,088h,028h,07fh,030h,0a8h
	defb 006h,007h,001h,088h,028h,07fh,030h,0a8h
	defb 006h,023h,005h,088h,040h,07fh,020h,0a8h
	defb 007h,0d0h,008h,0e0h,0e0h,000h,060h,029h
	defb 008h,007h,008h,048h,040h,03fh,050h,068h
	defb 008h,00fh,007h,048h,040h,03fh,050h,068h
	defb 008h,000h,003h,048h,060h,03fh,070h,068h
	defb 00ah,0d0h,007h,0e0h,0e0h,05fh,050h,088h
	defb 00ah,0feh,009h,008h,070h,000h,050h,028h
	defb 00bh,004h,004h,028h,068h,01fh,040h,048h
	defb 00bh,007h,005h,088h,048h,07fh,020h,0a8h
	defb 00bh,007h,006h,028h,0a8h,01fh,080h,048h
	defb 00ch,007h,006h,028h,0a0h,01fh,080h,048h
	defb 00dh,003h,005h,088h,040h,07fh,020h,0a8h
	defb 00eh,005h,004h,028h,060h,01fh,040h,048h
	defb 011h,0d0h,00ah,0e0h,0e0h,03fh,040h,068h
	defb 012h,013h,00ah,048h,078h,03fh,050h,068h
	defb 013h,002h,009h,008h,078h,000h,050h,028h
	defb 0ffh
; AB44h. The floor signs over the two elevators of the Zanzibar Building, on the screen
; at cell (3,7) of each floor.
draw_lift_signs:
	ld a,(in_car)
	or a
	ret nz
	ld a,(pager_index)
	or a
	ret z
	cp 007h
	ret nc
	ld a,(cell0)
	cp 003h
	ret nz
	ld a,(cell1)
	cp 007h
	ret nz
	call page_8000_39
	call lift_signs
	jp after_123_a000_07
; AB66h. The left sign shows where car 1 is, at (30h, 7Ch), the right one car 2, at
; (70h, 7Ch).
lift_signs:
	ld a,(cars+car.floor)
	or a
	jr z,lift_sign_right
	call lift_sign_cells
	ld de,0307ch
	call lift_sign_draw
lift_sign_right:
	ld a,(cars+008h+car.floor)
	or a
	ret z
	call lift_sign_cells
	ld de,0707ch
; AB80h. Draws a sign, 1 by 4 tiles.
lift_sign_draw:
	ld bc,00104h
	jp grid_copy
; AB86h. HL is the four tiles for floor A.
lift_sign_cells:
	bit 7,a
lift_sign_floor:
	ld b,001h
	jr z,lift_sign_add
	inc b
lift_sign_add:
	add a,b
	ld hl,bank_39_3a.lift_sign_tiles
	add a,a
	add a,a
	jp add_hl_a
; AB96h. Stores 0 at elev_shaft_frame.
elev_shaft_reset:
	xor a
	ld (elev_shaft_frame),a
	ret
; AB9Bh. Loads elev_shaft_frame with C of 0 and joins the page 39 draw.
elev_shaft_erase:
	ld a,(elev_shaft_frame)
	ld c,000h
	jr elev_shaft_draw
; ABA2h. Steps elev_shaft_frame, then draws that frame with C of 2.
elev_shaft_move:
	call elev_shaft_erase
	call elev_shaft_next
	ld a,(hl)
	ld c,002h
elev_shaft_draw:
	call page_8000_39
	call elev_shaft_lines
	jp after_123_a000_07
; ABB4h. The two walls of the shaft, seen from inside: frame A of elevator_shaft_line_ends.
elev_shaft_lines:
	add a,a
	add a,a
	add a,a
	ld hl,bank_39_3a.elevator_shaft_line_ends
	call add_hl_a
	push hl
	call word_hl
	ld b,018h
	call shaft_line_across
	ld b,02ch
	call shaft_line_down
	pop hl
	inc hl
	inc hl
	push hl
	call word_hl
	ld b,018h
	ld a,h
	sub b
	ld h,a
	call shaft_line_across
	ld b,02ch
	ld a,h
	add a,018h
	ld h,a
	call shaft_line_down
	pop hl
	inc hl
	inc hl
	push hl
	call word_hl
	ld b,020h
	call shaft_line_down
	pop hl
	inc hl
	inc hl
	call word_hl
	ld b,020h
; ABF7h. A vertical line on vram_page. B is the length.
shaft_line_down:
	ld a,(vram_page)
	push bc
	push hl
	call line_y
	jr shaft_line_end
; AC01h. A horizontal line on vram_page. B is the length.
shaft_line_across:
	ld a,(vram_page)
	push bc
	push hl
	call line_x
shaft_line_end:
	pop hl
	pop bc
	ret
; AC0Ch. Steps elev_shaft_frame up or down and wraps it through 0..5.
elev_shaft_next:
	ld hl,elev_shaft_frame
	ld a,(elev_step)
	cp 00fh
	jr c,elev_shaft_by_dir
	ld a,(hl)
	jr elev_shaft_up
elev_shaft_by_dir:
	ld a,(elev_dir)
	or a
	ret z
	dec a
	ld a,(hl)
	jr z,elev_shaft_down
elev_shaft_up:
	inc a
	cp 006h
	jr c,elev_shaft_put
	xor a
elev_shaft_put:
	ld (hl),a
	ret
elev_shaft_down:
	dec a
	cp 0ffh
	jr nz,elev_shaft_put
	ld a,005h
	ld (hl),a
	ret
; AC33h. Loads the word at HL into HL.
word_hl:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ret
; AC38h. Everything that can touch, once a frame. Not while the screen changes.
hits_scan:
	ld a,(edge_id)
	or a
	ret nz
	call snake_meets_actors
	call enemy_shots_hit
	call shots_hit_actors
	call remote_hits_snake
	call snake_meets_bosses
	call shots_hit_bosses
	call explosions_hit_snake
	call explosions_hit_actors
	call explosions_hit_bosses
	call mines_touch
	call mines_hit_actors
	call mines_hit_bosses
	call trash_pickups
	call gas_cloud_hits
	jp camo_mat_pick_up
; AC6Ah. Snake against the actors, when he is not under the mat. A guard hurts him by 4
; and raises the alert, unless he is in the box or the bucket. A naval mine takes 0Ch. A
; child or the pigeon gets touch_talk_step.
snake_meets_actors:
	ld a,(under_camo)
	or a
	jp nz,mat_meets_actors
	ld a,(pager_index)
	cp zone_tower_roof
	jr nz,snake_meets_wide
	call snake_box
	ret nz
	jr snake_meets_go
snake_meets_wide:
	call snake_touch_box
	ret nz
snake_meets_go:
	ld ix,actors
	ld b,018h
snake_meets_loop:
	exx
	call actor_body_box
	exx
	jr nz,snake_meets_next
	call box_hit
	jr nc,snake_meets_next
	ld a,(ix+actor.kind)
	and 07fh
	ld c,a
	cp 018h
	jr z,snake_meets_next
	cp 016h
	jr z,snake_meets_pigeon
	cp 00ah
	jr z,snake_meets_next
	sub 010h
	cp 002h
	jr c,snake_meets_child
	ld a,c
	cp 013h
	ld c,004h
	jr nz,snake_meets_hurt
	ld (ix+actor.state),002h
	ld c,00ch
snake_meets_hurt:
	xor a
	call hurt_maybe_armor
	ld a,(ix+actor.kind)
	and 07fh
	cp 010h
	jr nc,snake_meets_next
	ld a,(phase)
	cp phase_alert
	jr nc,snake_meets_next
	ld a,(equipped_item)
	sub 00ah
	cp 002h
	push bc
	call nc,raise_alert_far_07
	pop bc
snake_meets_next:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz snake_meets_loop
	ret
snake_meets_pigeon:
	ld a,(equipped_item)
	cp equip_ration2
	jr nz,snake_meets_next
	ld a,(ix+actor.state)
	cp 003h
	jr nz,snake_meets_next
	ld a,(ix+child.talk_wait)
	and a
	jr nz,snake_meets_next
	ld a,001h
	ld (pigeon_held),a
	ld hl,story_flags+(story_pigeon_caught>>3)
	set 7-(story_pigeon_caught&7),(hl)
	ld hl,story_flags+(story_pigeon_loose>>3)
	res 7-(story_pigeon_loose&7),(hl)
	jr snake_meets_talk
snake_meets_child:
	ld a,(ix+child.talk_wait)
	and a
	jr nz,snake_meets_next
snake_meets_talk:
	ld a,001h
	ld (touch_talk_step),a
	push ix
	pop hl
	ld (touch_talk_actor),hl
	ld (ix+child.talk_wait),03ch
	ret
; Under the mat: an actor that walks over him hurts him by 4. Not the pigeon, a sleeper
; or a child.
mat_meets_actors:
	call snake_box
	ret nz
	ld ix,actors
	ld b,018h
mat_meets_loop:
	exx
	call actor_box
	exx
	jr nz,mat_meets_next
	call box_hit
	jr nc,mat_meets_next
	ld a,(ix+actor.kind)
	and 07fh
	cp 016h
	jr z,mat_meets_next
	cp 00ah
	jr z,mat_meets_next
	sub 010h
	cp 002h
	jr c,mat_meets_next
	ld c,004h
	xor a
	call hurt_maybe_armor
mat_meets_next:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz mat_meets_loop
	ret
; AD57h. Enemy shots against Snake. Not under the mat, nor while the helicopter's pieces
; fall.
enemy_shots_hit:
	ld a,(under_camo)
	or a
	ret nz
	ld a,(boss_debris_on)
	and a
	ret nz
	call snake_box
	ret nz
	ld ix,enemy_shots
	ld b,006h
enemy_shots_hit_loop:
	exx
	call enemy_shot_box
	exx
	jr nz,enemy_shots_hit_next
	call box_hit
	jr nc,enemy_shots_hit_next
	call boss_shot_damage
	ld a,001h
	call hurt_maybe_armor
	call enemy_shot_end_saved
enemy_shots_hit_next:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz enemy_shots_hit_loop
	ret
; AD8Ch. What Snake fired against the actors. A round, a missile or a grenade in the air
; kills a guard at once: hits are not counted, that is for the fists (actor_hurt). The
; remote missile explodes. Shooting a child costs Snake 10h. The mouse is hit by nothing
; but a tank.
shots_hit_actors:
	ld iy,shots
	exx
	ld b,006h
shots_hit_actors_loop:
	exx
	call shot_box
	jr nz,shots_hit_actors_next
	ld ix,actors
	ld b,018h
shots_hit_actor:
	ld a,(ix+actor.kind)
	cp 014h
	jr z,shots_hit_actor_box
	ld a,(iy+actor.kind)
	cp fired_mouse
	jr z,shots_hit_actor_next
shots_hit_actor_box:
	exx
	call actor_box
	exx
	jr nz,shots_hit_actor_next
	call box_hit
	jr nc,shots_hit_actor_next
	ld a,(iy+actor.kind)
	cp fired_remote
	jr nz,shots_hit_actor_shot
	xor a
	ld (iy+actor.kind),a
	ld (drawn_weapon),a
	call remote_explodes
	jr shots_hit_actors_next
shots_hit_actor_shot:
	ld a,(ix+actor.kind)
	and 07fh
	sub 016h
	cp 002h
	jr c,shots_hit_actor_next
	xor a
	ld (iy+actor.kind),a
	ld (drawn_weapon),a
	ld a,(ix+actor.kind)
	and 07fh
	sub 010h
	cp 002h
	jr nc,shots_hit_actor_kill
	ld c,010h
	xor a
	call hurt_maybe_armor
shots_hit_actor_kill:
	call actor_kill
	jr shots_hit_actors_next
shots_hit_actor_next:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz shots_hit_actor
shots_hit_actors_next:
	ld de,00010h
	add iy,de
	exx
	djnz shots_hit_actors_loop
	exx
	ret
; AE07h. The remote missile hits Snake himself, once he has steered it.
remote_hits_snake:
	ld a,(remote_steered)
	or a
	ret z
	call snake_box
	ret nz
	ld iy,shots
	ld b,006h
remote_hits_snake_loop:
	exx
	call shot_box
	exx
	jr nz,remote_hits_snake_next
	call box_hit
	jr nc,remote_hits_snake_next
	ld a,(iy+actor.kind)
	cp fired_remote
	jr nz,remote_hits_snake_next
	xor a
	ld (iy+actor.kind),a
	ld (drawn_weapon),a
	call remote_explodes
remote_hits_snake_next:
	exx
	ld de,00010h
	add iy,de
	exx
	djnz remote_hits_snake_loop
	ret
; AE3Dh. It explodes where it is.
remote_explodes:
	push de
	push bc
	push hl
	ld a,(cell0)
	ld e,a
	ld a,(cell1)
	ld d,a
	ld c,080h
	ld l,(iy+actor.pos_y)
	ld h,(iy+actor.pos_x)
	call explode_at_07
	pop hl
	pop bc
	pop de
	ret
; AE57h. A boss he touches hurts him by 4. Not Grey Fox.
snake_meets_bosses:
	call snake_box
	ret nz
	ld ix,bosses
	ld b,004h
snake_meets_boss:
	exx
	call boss_box
	exx
	jr nz,snake_meets_boss_next
	ld a,(ix+actor.kind)
	cp 009h
	jr z,snake_meets_boss_next
	call box_hit
	jr nc,snake_meets_boss_next
	ld c,004h
	xor a
	call hurt_maybe_armor
snake_meets_boss_next:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz snake_meets_boss
	ret
; AE84h. What Snake fired against the bosses. The inner loop goes round 20h times, not
; 4: see docs/UNUSED.md.
shots_hit_bosses:
	ld iy,shots
	exx
	ld b,006h
shots_hit_bosses_loop:
	exx
	call shot_box
	jr nz,shots_hit_bosses_next
	ld ix,bosses
	ld b,020h
shots_hit_boss:
	exx
	call boss_box_shot
	exx
	jr nz,shots_hit_boss_next
	call box_hit
	jr nc,shots_hit_boss_next
	ld a,(iy+actor.kind)
	ld c,a
	xor a
	ld (iy+actor.kind),a
	ld (drawn_weapon),a
	ld a,c
	cp fired_remote
	jr nz,shots_hit_boss_hurt
	call remote_explodes
	jr shots_hit_boss_next
shots_hit_boss_hurt:
	call boss_hurt_by_shot
	call boss_hurt_saved
shots_hit_boss_next:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz shots_hit_boss
shots_hit_bosses_next:
	ld de,00010h
	add iy,de
	exx
	djnz shots_hit_bosses_loop
	exx
	ret
; AED1h. His fist. A punch at a child costs him 4.
punch_hits_actors:
	call punch_box
	ret nz
	ld ix,actors
	ld b,018h
punch_hits_actor:
	exx
	call actor_box
	exx
	jr nz,punch_hits_actor_next
	call box_hit
	jr nc,punch_hits_actor_next
	ld a,(ix+actor.kind)
	and 07fh
	cp 00ah
	jr z,punch_hits_actor_next
	cp 010h
	jr c,punch_hits_actor_hurt
	sub 010h
	cp 002h
	jr nc,punch_hits_actor_next
	ld c,004h
	xor a
	call hurt_maybe_armor
punch_hits_actor_hurt:
	call actor_hurt_saved
punch_hits_actor_next:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz punch_hits_actor
	ret
; AF0Dh. His fist takes 1 off a boss. Not off Big Boss.
punch_hits_bosses:
	call punch_box
	ret nz
	ld ix,bosses
	ld b,004h
punch_hits_boss:
	ld a,(ix+actor.kind)
	cp 00ah
	jr z,punch_hits_boss_next
	exx
	call boss_box_shot
	exx
	jr nz,punch_hits_boss_next
	call box_hit
	jr nc,punch_hits_boss_next
	ld c,001h
	call boss_hurt_saved
punch_hits_boss_next:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz punch_hits_boss
	ret
; AF39h. The lighter with the hairspray, on Prison B3 only: 6.
flame_hits_bosses:
	ld a,(pager_index)
	cp zone_prison_b3
	ret nz
	call flame_box
	ret nz
	ld ix,bosses
	ld b,004h
flame_hits_boss:
	exx
	call boss_box_shot
	exx
	jr nz,flame_hits_boss_next
	call box_hit
	jr nc,flame_hits_boss_next
	ld c,006h
	call boss_hurt_saved
flame_hits_boss_next:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz flame_hits_boss
	ret
; AF64h. An explosion takes 12h.
explosions_hit_snake:
	call snake_body_box
	ret nz
	ld iy,explosions
	ld b,008h
explosions_hit_snake_loop:
	exx
	call explosion_box_here
	exx
	jr nz,explosions_hit_snake_next
	call box_hit
	jr nc,explosions_hit_snake_next
	ld c,012h
	xor a
	call hurt_maybe_armor
explosions_hit_snake_next:
	exx
	ld de,00008h
	add iy,de
	exx
	djnz explosions_hit_snake_loop
	ret
; AF8Ah. It kills a guard at once, and a child in it costs Snake 10h.
explosions_hit_actors:
	ld iy,explosions
	exx
	ld b,008h
explosions_hit_actors_loop:
	exx
	call explosion_box
	jr nz,explosions_hit_actors_next
	ld ix,actors
	ld b,018h
explosions_hit_actor:
	exx
	call actor_box_explosion
	exx
	jr nz,explosions_hit_actor_next
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr nz,explosions_hit_actor_box
	ld a,(ix+actor.cell0)
	cp 003h
	jr nz,explosions_hit_actor_box
	ld a,(ix+actor.cell1)
	cp 006h
	jr nz,explosions_hit_actor_box
	ld a,(screen_id)
	cp 003h
	jr nz,explosions_hit_actor_next
explosions_hit_actor_box:
	call box_hit
	jr nc,explosions_hit_actor_next
	ld a,(ix+actor.kind)
	and 07fh
	sub 016h
	cp 002h
	jr c,explosions_hit_actor_next
	ld a,(ix+actor.kind)
	and 07fh
	sub 010h
	cp 002h
	jr nc,explosions_hit_actor_kill
	ld c,010h
	xor a
	call hurt_maybe_armor
explosions_hit_actor_kill:
	call actor_kill
explosions_hit_actor_next:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz explosions_hit_actor
explosions_hit_actors_next:
	ld de,00008h
	add iy,de
	exx
	djnz explosions_hit_actors_loop
	exx
	ret
; AFF7h. It takes 6 off a boss, or 3. Bit 7 of his own dpos0 decides, so 3 while he goes
; up. explosion.how, 80h for the remote missile, was probably meant: see docs/UNUSED.md.
explosions_hit_bosses:
	ld iy,explosions
	exx
	ld b,008h
explosions_hit_bosses_loop:
	exx
	call explosion_box
	jr nz,explosions_hit_bosses_next
	ld ix,bosses
	ld b,004h
explosions_hit_boss:
	exx
	call boss_box_explosion
	exx
	jr nz,explosions_hit_boss_next
	call box_hit
	jr nc,explosions_hit_boss_next
	ld a,(ix+actor.dpos0)
	ld c,003h
	and 080h
	jr nz,explosions_hit_boss_hurt
	ld c,006h
explosions_hit_boss_hurt:
	call boss_hurt_saved
explosions_hit_boss_next:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz explosions_hit_boss
explosions_hit_bosses_next:
	ld de,00008h
	add iy,de
	exx
	djnz explosions_hit_bosses_loop
	exx
	ret
; B037h. The mines Snake touches. Crouching or crawling he picks one up. Standing on it
; sets it off.
mines_touch:
	ld a,(glider_on)
	or a
	ret nz
	call snake_body_box
	ret nz
	ld iy,mines
	ld b,030h
mines_touch_loop:
	exx
	call mine_box_here
	exx
	jr nz,mines_touch_next
	call box_hit
	jr nc,mines_touch_next
	ld a,(player_state)
	cp act_crouch
	jr z,mine_pick_up
	cp act_span
	jr z,mine_pick_up
	call mine_goes_off
mines_touch_next:
	exx
	ld de,00008h
	add iy,de
	exx
	djnz mines_touch_loop
	ret
; One more mine.
mine_pick_up:
	call mine_goes_off_drop
	xor a
	ld (iy+laid.place),a
	ld (drawn_weapon),a
	push bc
	push hl
	push de
	ld hl,rec_mine
	ld (hl),001h
	call add_0107_07
	pop de
	pop hl
	pop bc
	jp sfx_pickup
; B085h. All 30h mines against the actors. A guard who steps on one sets it off. Not the
; pigeon or its shadow.
mines_hit_actors:
	ld iy,mines
	exx
	ld b,030h
mines_hit_actors_loop:
	exx
	call mine_box
	jr nz,mines_hit_actors_next
	ld ix,actors
	ld b,018h
mines_hit_actor:
	ld a,(iy+laid.place)
	cp 001h
	jr z,mines_hit_actor_cell
	cp 004h
	jr z,mines_hit_actor_cell
	cp (ix+guard.place)
	jr z,mines_hit_actor_next
mines_hit_actor_cell:
	ld a,(ix+actor.cell0)
	cp (iy+laid.cell0)
	jr nz,mines_hit_actor_next
mines_hit_actor_cell1:
	ld a,(ix+actor.cell1)
	cp (iy+laid.cell1)
	jr nz,mines_hit_actor_next
	exx
	call actor_box_mine
	exx
	jr nz,mines_hit_actor_next
	call box_hit
	jr nc,mines_hit_actor_next
	ld a,(ix+actor.kind)
	and 07fh
	sub 016h
	cp 002h
	jr c,mines_hit_actor_next
	call mine_goes_off
mines_hit_actor_next:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz mines_hit_actor
mines_hit_actors_next:
	ld de,00008h
	add iy,de
	exx
	djnz mines_hit_actors_loop
	exx
	ret
; B0E5h. The 10h mines Snake lays, against the bosses. Mines in the elevator car are for
; Ultrabox only.
mines_hit_bosses:
	ld iy,mines
	exx
	ld b,010h
mines_hit_bosses_loop:
	exx
	call mine_box
	jr nz,mines_hit_bosses_next
	ld ix,bosses
	ld b,004h
mines_hit_boss:
	exx
	call boss_box_mine
	exx
	jr nz,mines_hit_boss_next
	ld a,(iy+laid.place)
	cp 001h
	jr z,mines_hit_boss_open
	cp 004h
	jr z,mines_hit_boss_open
	cp 002h
	jr z,mines_hit_boss_next
	ld a,(ix+actor.kind)
	cp 00bh
	jr nz,mines_hit_boss_next
	jr mines_hit_boss_cell
mines_hit_boss_open:
	ld a,(ix+actor.kind)
	cp 00bh
	jr z,mines_hit_boss_next
mines_hit_boss_cell:
	ld a,(ix+actor.cell0)
	cp (iy+laid.cell0)
	jr nz,mines_hit_boss_next
	ld a,(ix+actor.cell1)
	cp (iy+laid.cell1)
	jr nz,mines_hit_boss_next
	call box_hit
	jr nc,mines_hit_boss_next
	call mine_goes_off
mines_hit_boss_next:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz mines_hit_boss
mines_hit_bosses_next:
	ld de,00008h
	add iy,de
	exx
	djnz mines_hit_bosses_loop
	exx
	ret
; B149h. While a gas cloud is out, tests it against Snake, the actors and the bosses.
gas_cloud_hits:
	ld a,(gas_cloud_on)
	or a
	ret z
	call gas_cloud_hit_snake
	call gas_cloud_hit_actors
	jr gas_cloud_hit_bosses
; B156h. The gas against Snake. The gas mask keeps it off. A hit is C of 10h.
gas_cloud_hit_snake:
	ld a,(equipped_item)
	cp equip_mask
	ret z
	call snake_box
	ret nz
	exx
	call gas_cloud_box
	exx
	ret nz
	call box_hit
	ret nc
	ld c,010h
	xor a
	jp hurt_maybe_armor
; B170h. The gas kills guards. Not while guards_masked is set. A child in it costs
; Snake 6.
gas_cloud_hit_actors:
	ld a,(guards_masked)
	or a
	ret nz
	call gas_cloud_box
	ld ix,actors
	ld b,018h
gas_cloud_hit_actor:
	exx
	call actor_box
	exx
	jr nz,gas_cloud_hit_actor_next
	call box_hit
	jr nc,gas_cloud_hit_actor_next
	ld a,(ix+actor.kind)
	and 07fh
	cp 013h
	jr nc,gas_cloud_hit_actor_next
	ld a,(ix+actor.kind)
	and 07fh
	sub 010h
	cp 002h
	jr nc,gas_cloud_hit_actor_kill
	ld c,006h
	xor a
	call hurt_maybe_armor
gas_cloud_hit_actor_kill:
	call actor_kill
gas_cloud_hit_actor_next:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz gas_cloud_hit_actor
	ret
; The gas takes 3 off Pettrovich and Night Sight, and nothing off the others.
gas_cloud_hit_bosses:
	call gas_cloud_box
	ld ix,bosses
	ld b,004h
gas_cloud_hit_boss:
	exx
	call boss_box_shot
	exx
	jr nz,gas_cloud_hit_boss_next
	ld a,(ix+actor.kind)
	cp 008h
	jr z,gas_cloud_hit_boss_box
	cp 005h
	jr nz,gas_cloud_hit_boss_next
gas_cloud_hit_boss_box:
	call box_hit
	jr nc,gas_cloud_hit_boss_next
	ld c,003h
	call boss_hurt_saved
gas_cloud_hit_boss_next:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz gas_cloud_hit_boss
	ret
; Snake picks up the camouflage mat he left. Not while the card of a beaten Ultrabox or
; Running Man is still to be picked up, as in menu_allowed.
camo_mat_pick_up:
	ld a,(boss_progress+1)
	inc a
	jr z,camo_mat_pick_go
	ld a,(boss_progress+10)
	inc a
	jr nz,camo_mat_card3_test
	ld a,(rec_green)
	or a
	jr nz,camo_mat_card3_test
	ld a,(rec_card7)
	or a
	ret z
camo_mat_card3_test:
	ld a,(boss_progress+3)
	inc a
	jr nz,camo_mat_pick_go
	ld a,(rec_red)
	or a
	jr nz,camo_mat_pick_go
	ld a,(rec_card3)
	or a
	ret z
camo_mat_pick_go:
	ld a,(under_camo)
	or a
	ret nz
	call camo_mat_in_reach
	ret nz
	ld a,(player_state)
	cp act_span
	ret z
	cp act_crouch
	jr nz,camo_mat_pick_box
	ld a,(dir)
	cp 003h
	ret c
camo_mat_pick_box:
	call snake_body_box
	ret nz
	exx
	call camo_mat_box
	exx
	ret nz
	call box_hit
	ret nc
	call sfx_pickup
	call camo_mat_lift_07
	ld a,009h
	jp weapon_put_back_07
; B23Ah. Compares camo_mat with the limit from in_car, in_truck, and gfx_id.
camo_mat_in_reach:
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,camo_mat_here
	dec b
	ld a,(in_truck)
	or a
	jr nz,camo_mat_here
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,camo_mat_here
	ld b,001h
camo_mat_here:
	ld a,(camo_mat)
	cp b
	ret
; B258h. What Snake picks up by touch: trash bags, and the refuse on B2.
trash_pickups:
	call trash_bag_touch
	jr trash_touch
; B25Dh. A trash bag (kind 18h) he touches gives a supply and is gone.
trash_bag_touch:
	call snake_body_box
	ret nz
	ld ix,actors
	ld b,018h
trash_bag_loop:
	exx
	call actor_box
	exx
	jr nz,trash_bag_next
	ld a,(ix+actor.kind)
	and 07fh
	cp 018h
	jr nz,trash_bag_next
	call box_hit
	jr nc,trash_bag_next
	push ix
	push de
	push bc
	push hl
	call sfx_pickup
	call drop_13_07
	call bag_supply
	pop hl
	pop bc
	pop de
	pop ix
	ret
trash_bag_next:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz trash_bag_loop
	ret
; So does the piece of refuse in the B2 refuse room, before it goes into the pit.
trash_touch:
	ld a,(trash_on)
	or a
	ret z
	call snake_body_box
	ret nz
	exx
	call trash_box
	exx
	call box_hit
	ret nc
	call sfx_pickup
	xor a
	ld (trash_on),a
	ld hl,sprite_attr+070h
	ld de,sprite_attr+071h
	ld (hl),0e0h
	ld bc,00007h
	ldir
; B2C0h. A random supply from bag_supplies. After three rations in this zone only the first
; eight entries, which have none.
bag_supply:
	ld l,00fh
	ld a,(bag_rations)
	cp 003h
	jr c,bag_supply_pick
	ld l,007h
bag_supply_pick:
	ld a,r
	and l
	ld hl,bag_supplies
	call add_hl_a
	ld a,(hl)
	push af
	cp pin_ammo
	jr nc,bag_supply_give
	ld a,(bag_rations)
	cp 003h
	jr nc,bag_supply_give
	inc a
	ld (bag_rations),a
bag_supply_give:
	pop af
	jp id_lim_07
bag_supplies:
	defb pin_fish_bones,pin_bug_list,pin_droppings,pin_snakeskin,pin_mannequin_arm,pin_empty_bottle,pin_mannequin_arm,pin_dead_rat
	defb pin_ration1,pin_ration1,pin_cigarette_butt,pin_paradigm,pin_ration2,pin_banana_peel,pin_ration2,pin_ration3
; B2F9h. The box of the piece of refuse.
trash_box:
	ld a,(trash_y)
	add a,010h
	ld l,a
	ld a,(trash_x)
	add a,008h
	ld h,a
	ld de,00810h
	ret
; B309h. Walks the two slots at metal_gear_shots. A hit calls out_3_skip_07 with C of 18h.
mg_shots_hit:
	call snake_box
	ret nz
	ld ix,metal_gear_shots
	ld b,002h
mg_shots_hit_loop:
	exx
	call mg_shot_box
	exx
	jr nz,mg_shots_hit_next
	call box_hit
	jr nc,mg_shots_hit_next
	ld c,018h
	xor a
	call hurt
	push hl
	push de
	push bc
	call out_3_skip_07
	pop bc
	pop de
	pop hl
mg_shots_hit_next:
	exx
	ld de,00010h
	add ix,de
mg_shots_hit_end:
	exx
	djnz mg_shots_hit_loop
	ret
; B338h. Grey Fox's fist takes 4 and throws Snake back (jolt_on).
grey_fox_punch_hits:
	ld a,(screen_id)
	cp 002h
	ret nz
	ld ix,bosses+020h
	ld a,(ix+actor.kind)
	cp 009h
	ret nz
	ld a,(ix+actor.frame)
	sub 008h
	cp 004h
	ret nc
	call snake_box
	exx
	call grey_fox_fist_box
	exx
	call box_hit
	ret nc
	ld c,004h
	call hurt_no_armor
	ld a,(jolt_on)
	or a
	ret nz
	ld a,001h
	ld (jolt_on),a
	ld a,009h
	ld (jolt_left),a
	ret
; B371h. C off Snake's health. The body armor does not help.
hurt_no_armor:
	xor a
	ld (armor_helps),a
	jr hurt
; B377h. C off Snake's health. With A set the body armor halves it. Not while the screen
; changes or in a scene. The tank and the hamsters kill at a touch.
hurt_maybe_armor:
	ld (armor_helps),a
	ld a,(edge_id)
	and a
	ret nz
	ld a,(busy)
	or a
	ret nz
	ld a,(ix+actor.kind)
	and 07fh
	cp 014h
	jp z,die_begin_07
	cp 012h
	jp z,die_begin_07
; B393h. The hit itself, the health bar, the flash and sfx_hurt.
hurt:
	push hl
	push de
	push bc
	call hurt_take
	call draw_bar_07
	call hurt_flash_start_07
	pop bc
	pop de
	pop hl
	jp sfx_hurt
; B3A5h. Nothing while he still flashes from the last hit, or in act_dying. At 0 a
; ration heals him, or he dies.
hurt_take:
	ld a,(hurt_flash)
	or a
	ret nz
	ld a,(player_state)
	cp act_dying
	ret z
	ld a,(armor_helps)
	or a
	jr z,hurt_take_off
	ld a,(equipped_item)
	cp equip_armor
	jr nz,hurt_take_off
	ld a,c
	rra
	and 07fh
	ld c,a
hurt_take_off:
	ld hl,player_health
	ld a,(hl)
	sub c
	jr z,hurt_take_all
	jr c,hurt_take_all
	ld (hl),a
	ret
hurt_take_all:
	ld (hl),000h
	call call_heal_auto_07
	ld a,(player_health)
	or a
	jp z,die_begin_07
	ret
; B3DAh. actor_hurt with the registers saved.
actor_hurt_saved:
	push hl
	push de
	push bc
	call actor_hurt
	jp hurt_registers
; B3E3h. A punch: sfx_hit, he shakes, and hits goes down, unless it is FFh. At 0 he is
; dead, and may leave something.
actor_hurt:
	ld a,(ix+actor.hits)
	cp 0ffh
	ret z
	call sfx_hit
	ld (ix+guard.shake),004h
	dec (ix+actor.hits)
	jr z,actor_hurt_dead
	jp guard_reel_far_07
actor_hurt_dead:
	call guard_drop
	call guard_killed_07
	jp phase_tick_07
; B401h. A killed guard may leave a pin where he stood. Not in an alert, and only kinds
; below 0Ah. guard_drop_odds is compared with tick*4: about 3 in 10 at rank 0, 1 in 10
; at rank 6. Rank 7 reads the byte behind the table, which comes to the same. The low nibble of tick then picks the B1, B2 or B3 ration or ammo, four
; values each. Ammo needs a gun.
guard_drop:
	ld a,(phase)
	and a
	ret nz
	ld a,(ix+actor.kind)
	and 07fh
	cp 00ah
	ret nc
	ld a,(rank)
	ld hl,guard_drop_odds
	call add_hl_a
	ld a,(tick)
	ld b,a
	add a,a
	add a,a
	cp (hl)
	ret c
	ld a,b
	and 00fh
	ld c,000h
	cp 004h
	jr c,guard_drop_kind
	inc c
	cp 008h
	jr c,guard_drop_kind
	inc c
	cp 00ch
	jr c,guard_drop_kind
	inc c
guard_drop_kind:
	ld a,c
	add a,02eh
	ld c,a
	cp 031h
	jr nz,guard_drop_go
	ld a,(weapon_recs)
	ld b,a
	ld a,(rec_smg)
	or b
	ret z
guard_drop_go:
	jp pos_m8_07
guard_drop_odds:
	defb 0b0h,0b8h,0c8h,0d0h,0d8h,0e0h,0e8h
; B44Eh. enemy_shot_end with the registers saved.
enemy_shot_end_saved:
	push hl
	push de
	push bc
	call enemy_shot_end_07
	jr hurt_registers
; B456h. Dead at once, without counting hits. Not with FFh.
actor_kill:
	ld a,(ix+actor.hits)
	cp 0ffh
	ret z
	push hl
	push de
	push bc
	call guard_killed_07
	call phase_tick_07
hurt_registers:
	pop bc
	pop de
	pop hl
	ret
; B469h. boss_hurt with the registers saved.
boss_hurt_saved:
	push hl
	push de
	push bc
	call boss_hurt
	jr hurt_registers
; B471h. Takes C off his hits. If some are left, he flashes for four frames a point, 0Ah
; at least, and nothing hits him until then. Grey Fox jumps up 3.
boss_hurt:
	push bc
	call night_sight_hurt
	pop bc
	ld a,(ix+actor.hits)
	sub c
	jr nc,boss_hurt_put
	xor a
boss_hurt_put:
	ld (ix+actor.hits),a
	and a
	jr z,boss_hurt_dead
	push bc
	call boss_hurt_sound
	pop bc
	ld (ix+boss.can_hit),000h
	ld a,c
	add a,a
	add a,a
	cp 00ah
	jr nc,boss_hurt_flash
	ld a,00ah
boss_hurt_flash:
	ld (ix+boss.flash),a
	ld a,(ix+actor.kind)
	cp 009h
	ret nz
	ld (ix+boss.draw_dy),0fdh
	ret
; B4A3h. Song 48h with many hits left, 4Eh with few: below 18h for Red Blaster,
; Pettrovich and Big Boss, below 8 for the others. Only bosses come here. A guard's hit
; is actor_hurt and sfx_hit.
boss_hurt_sound:
	ld a,(ix+actor.kind)
	ld c,018h
	cp 006h
	jr z,boss_hurt_sound_pick
	cp 00ah
	jr z,boss_hurt_sound_pick
	cp 008h
	jr z,boss_hurt_sound_pick
	ld c,008h
boss_hurt_sound_pick:
	ld a,(ix+actor.hits)
	cp c
	jp nc,sfx_damage_low
	jp sfx_damage_high
; Beaten. The state his end begins with comes from boss_beaten_states, and he flashes 4
; frames.
boss_hurt_dead:
	ld hl,boss_beaten_states
	ld a,(ix+actor.kind)
	call add_hl_a
	ld a,(hl)
	ld (ix+actor.state),a
	ld (ix+boss.can_hit),000h
	ld (ix+boss.flash),004h
; B4D5h. Clears enemy_shots and metal_gear_shots, then fills DC68h with E0h.
enemy_shots_clear:
	ld hl,enemy_shots
	ld bc,0005fh
	call fill_byte
	ld hl,metal_gear_shots
	ld bc,0001fh
	call fill_byte
	ld hl,sprite_attr+068h
	ld bc,00017h
	ld a,0e0h
	call fill_with
	ld a,(b3_arrival)
	and a
	ret z
	ld hl,sprite_attr+028h
	ld bc,0000fh
	ld a,0e0h
	jp fill_with
; B502h. Night Sight stands still for 6 frames, and his move and frame are kept.
night_sight_hurt:
	ld a,(ix+actor.kind)
	cp 005h
	ret nz
	ld (ix+night_sight.flinch),006h
	ld a,(ix+actor.move)
	ld (ix+night_sight.kept_move),a
	ld a,(ix+actor.frame)
	ld (ix+night_sight.kept_frame),a
	xor a
	ld (ix+actor.move),a
	ld (ix+boss.can_hit),a
	or a
boss_beaten_states:
	ret
	defb 000h,000h,00dh,00fh,020h,020h,020h,00fh,010h,00ch,006h
; B52Ch. How much a shot of kind C takes off a boss: 2 for a round, 4 for a missile or a
; grenade in the air.
boss_hurt_by_shot:
	ld a,c
	ld hl,boss_hurt_by_shot_tab
	call add_hl_a
	ld c,(hl)
boss_hurt_by_shot_tab:
	ret
	defb 002h,002h,004h,000h,004h,004h,000h,000h
; B53Dh. C is what an enemy shot takes: 0Ah with an Ultrabox about, 10h with Big Boss in
; the third slot, otherwise enemy_shot_damage by its kind.
boss_shot_damage:
	ld a,(ultrabox_step)
	and a
	ld c,00ah
	ld a,001h
	ret nz
	ld a,(bosses+040h)
	cp 00ah
	ld c,010h
	ld a,001h
	ret z
	ld a,(ix+actor.kind)
	ld hl,enemy_shot_damage
	call add_hl_a
	ld c,(hl)
enemy_shot_damage:
	ret
	defb 000h,000h,012h,006h,006h,006h,018h,00ah
; B563h. The mine at IY explodes.
mine_goes_off:
	push hl
	push de
	push bc
	push iy
	pop hl
	call erase_mine_07
	xor a
	ld (iy+laid.place),a
	ld (drawn_weapon),a
	ld a,c
	ld e,(iy+laid.cell0)
	ld d,(iy+laid.cell1)
	ld c,001h
	ld a,(iy+laid.pos_y)
	sub 004h
	jr nc,mine_goes_off_top
	xor a
mine_goes_off_top:
	and 0feh
	cp 0b0h
	jr c,mine_goes_off_y
	ld a,0b0h
mine_goes_off_y:
	ld l,a
	ld a,(iy+laid.pos_x)
	sub 004h
	jr nc,mine_goes_off_left
	xor a
mine_goes_off_left:
	and 0feh
	cp 0b0h
	jr c,mine_goes_off_x
	ld a,0b0h
mine_goes_off_x:
	ld h,a
	call explode_at_07
mine_goes_off_end:
	jp hurt_registers
; B5A4h. Clears the IY slot and pops the saved registers.
mine_goes_off_drop:
	push hl
	push de
	push bc
	push iy
	pop hl
	call erase_mine_07
	jr mine_goes_off_end
; B5AFh. Returns carry when the box in HL and DE overlaps the alternate box.
box_hit:
	exx
	ld a,d
	exx
	add a,d
	ld c,a
	exx
	ld a,h
	exx
	sub h
	jr nc,box_hit_x
	neg
box_hit_x:
	cp c
	ret nc
	exx
	ld a,l
	exx
	sub l
	jr c,box_hit_y
	exx
	cp e
	exx
	ret
box_hit_y:
	neg
	cp e
	ret
; B5CCh. The box of all of Snake, by the picture he has: for shots and blasts. NZ, no
; box, while he is hidden. Under the mat and on the four screens behind the Tower where
; the box and the bucket do not work he always has one.
snake_box:
	ld a,(pager_index)
	cp zone_tower_rear
	jr nz,snake_box_hidden
	ld a,(screen_id)
	cp 00bh
	jr z,snake_box_go
	cp 00ch
	jr z,snake_box_go
	cp 010h
	jr z,snake_box_go
	cp 011h
	jr z,snake_box_go
snake_box_hidden:
	ld a,(under_camo)
	or a
	jr nz,snake_box_go
	ld a,(hidden)
	or a
	jr nz,box_none
snake_box_go:
	call snake_box_size
	ld a,(under_camo)
	or a
	jr z,snake_box_part
	xor a
	ret
snake_box_part:
	push af
	ld a,(pose_dy)
	add a,l
	ld l,a
	call snake_box_clip
	pop af
	ret
; B608h. expose_side of 1 copies expose to E. Any other set value shifts L.
snake_box_clip:
	ld a,(expose_side)
	or a
	ret z
	dec a
	jr z,snake_box_clip_top
	ld a,(expose)
	ld c,a
	sub 004h
	ld e,a
	ld a,020h
	sub c
	ld c,a
	ld a,l
	sub c
	ld l,a
	ret
snake_box_clip_top:
	ld a,(expose)
	ld e,a
	ret
; B624h. op_id below 0Ch picks the player size.
snake_box_size:
	ld a,(op_id)
	cp 00ch
	jr nc,box_none
	call dispatch_a
	defw snake_box_standing,snake_box_standing,snake_box_crawling,snake_box_standing,snake_box_crouched,snake_box_standing
	defw snake_box_standing,snake_box_crouched,snake_box_standing,snake_box_standing,snake_box_standing,snake_box_carton
box_none:
	or 001h
	ret
; B649h. HL is the position and DE is 061Ch.
snake_box_standing:
	call snake_place
	ld de,0061ch
	ret
; B650h. DE is 0E06h, or 080Dh when dir is below 3.
snake_box_crawling:
	call snake_place
	ld de,00e06h
	ld a,(dir)
	cp 003h
	jr nc,snake_box_crawling_end
	ld de,0080dh
snake_box_crawling_end:
	xor a
	ret
; B662h. HL is the position and DE is 0614h.
snake_box_crouched:
	call snake_place
	ld de,00614h
	ret
; B669h. HL is the position and DE is 0810h.
snake_box_carton:
	call snake_place
	ld de,00810h
	ret
; B670h. The box for touching somebody: a small one at his middle when he stands.
snake_touch_box:
	ld a,(pager_index)
	cp zone_tower_rear
	jr nz,snake_touch_box_hidden
	ld a,(screen_id)
	cp 00bh
	jr z,snake_touch_box_go
	cp 00ch
	jr z,snake_touch_box_go
	cp 010h
	jr z,snake_touch_box_go
	cp 011h
	jr z,snake_touch_box_go
snake_touch_box_hidden:
	ld a,(hidden)
	or a
	jr nz,box_none
snake_touch_box_go:
	call snake_touch_size
	push af
	ld a,(pose_dy)
	add a,l
	ld l,a
	pop af
	ret
; B69Bh. op_id below 0Ch picks the second size.
snake_touch_size:
	ld a,(op_id)
	cp 00ch
	jr nc,box_none
	call dispatch_a
	defw snake_touch_standing,snake_touch_standing,snake_box_crawling,snake_touch_standing,snake_box_crouched,snake_touch_standing
	defw snake_touch_standing,snake_box_crouched,snake_touch_standing,snake_touch_standing,snake_touch_standing,snake_box_carton
; B6BDh. L is pos_y minus 0Ch and DE is 0508h.
snake_touch_standing:
	ld a,(pos_y)
	sub 00ch
	ld l,a
	ld a,(pos_x)
	ld h,a
	ld de,00508h
	xor a
	ret
; B6CCh. hidden set returns NZ. Otherwise takes that size and adds pose_dy to L.
snake_body_box:
	ld a,(hidden)
	or a
	jp nz,box_none
	call snake_body_size
	push af
	ld a,(pose_dy)
	add a,l
	ld l,a
	pop af
	ret
; B6DEh. op_id below 0Ch picks the third size.
snake_body_size:
	ld a,(op_id)
	cp 00ch
	jp nc,box_none
	call dispatch_a
	defw snake_body_feet,snake_body_feet,snake_box_crawling,snake_body_feet,snake_body_feet,snake_body_feet
	defw snake_body_feet,snake_body_feet,snake_body_feet,snake_body_feet,snake_body_feet,snake_body_carton
; B701h. HL is the position and DE is 0604h.
snake_body_feet:
	call snake_place
	ld de,00604h
	ret
; B708h. HL is the position and DE is 0808h.
snake_body_carton:
	call snake_place
	ld de,00808h
	ret
; B70Fh. The box of his fist, by the way he looks.
punch_box:
	ld de,00204h
	ld a,(dir)
	dec a
	ld hl,punch_boxes
	add a,a
	call add_hl_a
	call word_hl
	ld a,(pos_y)
	add a,l
	ld l,a
	ld a,(pos_x)
	add a,h
	ld h,a
	xor a
	ret
punch_boxes:
	defw 000e0h,00000h,0f6e4h,00ae4h
; B734h. The box of what Snake fired, by kind. NZ for those that hit nothing by
; themselves: the grenades and the Stinger, which only explode.
shot_box:
	ld a,(iy+actor.kind)
	call dispatch_a
	defw box_none,bullet_box,bullet_box,box_none,box_none,box_none
	defw remote_box,box_none,box_none,bullet_box
; B74Eh. A round.
bullet_box:
	ld a,(iy+actor.pos_y)
	add a,002h
	ld l,a
	ld a,(iy+actor.pos_x)
	inc a
	ld h,a
	ld de,00102h
	xor a
	ret
; B75Eh. The missile. The box lies flat or stands by its way.
remote_box:
	ld a,(iy+remote.dir)
	cp 002h
	jr c,remote_box_tall
	ld de,00806h
	ld a,(iy+actor.pos_y)
	add a,006h
	ld l,a
	ld a,(iy+actor.pos_x)
	add a,008h
	ld h,a
	xor a
	ret
remote_box_tall:
	ld de,00310h
	ld a,(iy+actor.pos_y)
	add a,010h
	ld l,a
	ld a,(iy+actor.pos_x)
	add a,003h
	ld h,a
	xor a
	ret
; B787h. The box of an explosion, 18h by 30h.
explosion_box:
	ld a,(iy+explosion.flags)
	or a
	jp z,box_none
	jr explosion_box_go
; B790h. The same, only in Snake's cell.
explosion_box_here:
	ld a,(iy+explosion.flags)
	or a
	jp z,box_none
	ld a,(cell0)
	cp (iy+explosion.cell0)
	ret nz
	ld a,(cell1)
	cp (iy+explosion.cell1)
	ret nz
explosion_box_go:
	ld a,(iy+explosion.pos_y)
	add a,020h
	ld l,a
	ld a,(iy+explosion.pos_x)
	add a,008h
	ld h,a
	ld de,01830h
	xor a
	ret
; B7B6h. The box of a mine.
mine_box:
	ld a,(iy+laid.place)
	or a
	jp z,box_none
	jr mine_box_go
; B7BFh. The same, only in Snake's kind of place and cell.
mine_box_here:
	ld a,(iy+laid.place)
	ld e,a
	or a
	jp z,box_none
	ld d,004h
	ld a,(gfx_id)
	or a
	jr nz,mine_box_here_cmp
	dec d
	ld a,(car_phase)
	and a
	jr nz,mine_box_here_cmp
	dec d
	ld a,(in_truck)
	ld d,002h
	and a
	jr nz,mine_box_here_cmp
	dec d
mine_box_here_cmp:
	ld a,e
	cp d
	jp nz,box_none
	ld de,(cell0)
	ld a,e
	cp (iy+laid.cell0)
	ret nz
	ld a,d
	cp (iy+laid.cell1)
	ret nz
mine_box_go:
	ld a,(iy+laid.pos_y)
	add a,00ah
	ld l,a
	ld a,(iy+laid.pos_x)
	add a,004h
	ld h,a
	ld de,0060ch
	xor a
	ret
; B804h. The mat as something to walk into, tested against the box, when it lies in the
; place and the cell Snake is in.
camo_mat_box:
	ld ix,camo_mat
	ld a,(ix+laid.place)
	or a
	jp z,box_none
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,camo_mat_box_cmp
	dec b
	ld a,(in_car)
	or a
	jr nz,camo_mat_box_cmp
	dec b
	ld a,(in_truck)
	or a
	jr nz,camo_mat_box_cmp
	dec b
camo_mat_box_cmp:
	ld a,b
	cp (ix+laid.place)
	ret nz
	ld a,(cell0)
	cp (ix+laid.cell0)
	ret nz
	ld a,(cell1)
	cp (ix+laid.cell1)
	ret nz
	ld a,(ix+laid.pos_y)
	add a,020h
	ld l,a
	ld a,(ix+laid.pos_x)
	add a,008h
	ld h,a
	ld de,00820h
	xor a
	ret
; B84Ah. flame_mode set and flame_len at least 4. dir picks the box.
flame_box:
	ld a,(flame_mode)
	or a
	jp z,box_none
	ld a,(flame_len)
	cp 004h
	jp c,box_none
	ld a,(dir)
	dec a
	add a,a
	add a,a
	ld hl,flame_boxes
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld a,(pos_y)
	add a,l
	ld l,a
flame_box_x:
	ld a,(pos_x)
	add a,h
	ld h,a
	xor a
	ret
flame_boxes:
	defb 040h,004h,0e0h,000h,040h,004h,030h,0feh
	defb 010h,020h,0eah,0d8h,010h,020h,0eah,028h
; B889h. The box of the gas, for the wind it blows in. NZ when there is none.
gas_cloud_box:
	ld a,(gas_cloud_on)
	or a
	jp z,box_none
	ld a,(wind_dir)
	or a
	jp z,box_none
	dec a
	call dispatch_a
	defw gas_cloud_box_row,gas_cloud_box_row,gas_cloud_box_column,gas_cloud_box_column
; B8A3h. Wind north or south: a band across the whole screen at gas_plume_y.
gas_cloud_box_row:
	ld a,(gas_plume_y)
	ld l,a
	ld h,060h
	ld de,06010h
	xor a
	ret
; B8AEh. Wind west or east: a band down the whole screen at gas_plume_x.
gas_cloud_box_column:
	ld a,(gas_plume_x)
	add a,008h
	ld h,a
	ld l,0c0h
	ld de,008c0h
	xor a
	ret
; B8BBh. HL is pos_y and pos_x, and A is 0.
snake_place:
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	xor a
box_ret:
	ret
; B8C5h. The body of an actor, for touching it. Smaller than for a shot. None in guard
; states 8 and 9.
actor_body_box:
	ld de,(cell0)
	ld a,(ix+actor.kind)
	and 07fh
	cp 010h
	ld hl,body_sizes
	jr nc,actor_box_by_kind
	ld a,(ix+actor.state)
	sub 008h
	cp 002h
	jp c,actor_box_none
	ld hl,boss_body_size
	jr actor_box_by_kind
; B8E4h. An actor's box for a shot, in the cell of the explosion at IY.
actor_box_explosion:
	ld d,(iy+explosion.cell1)
	ld e,(iy+explosion.cell0)
	jr actor_box_cell
; B8ECh. An actor's feet, in the cell of the mine at IY. The tank's is 30h.
actor_box_mine:
	ld d,(iy+laid.cell1)
	ld e,(iy+laid.cell0)
	ld a,(ix+actor.kind)
	and 07fh
	cp 014h
	ld hl,mine_sizes_10
	jr z,actor_box_by_kind
	cp 010h
	ld hl,mine_sizes
	jr nc,actor_box_by_kind
	ld hl,mine_size
	jr actor_box_by_kind
; B90Ah. An actor's box for a shot or a punch.
actor_box:
	ld de,(cell0)
actor_box_cell:
	ld a,(ix+actor.kind)
	and 07fh
	cp 010h
	ld hl,actor_sizes
	jr nc,actor_box_by_kind
	ld hl,boss_size
actor_box_by_kind:
	ld a,(ix+actor.kind)
	and 07fh
	ld c,a
	and a
	jr z,actor_box_none
	cp 008h
	jr nz,actor_box_place
	ld a,(natasha_away)
	and a
	jr nz,actor_box_none
actor_box_place:
	call page_6000_0c
	push de
	call bank_0c.place_test_0c
	pop de
	call after_123_a000_07
	jr c,actor_box_none
	ld a,e
	cp (ix+actor.cell0)
	jr nz,actor_box_none
	ld a,d
	cp (ix+actor.cell1)
	jr nz,actor_box_none
	ld a,(ix+actor.kind)
	and 07fh
	ld c,a
	cp 013h
	jr nz,actor_box_size
	ld a,(ix+actor.state)
	cp 002h
	jr nc,actor_box_none
actor_box_size:
	ld a,c
	sub 010h
	jr c,actor_box_read
	ld c,a
	add a,a
	add a,c
	call add_hl_a
actor_box_read:
	ld a,(hl)
	and a
	jr z,actor_box_none
	ld e,a
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	add a,(ix+actor.pos_y)
	ld l,a
	ld h,(ix+actor.pos_x)
	xor a
	ret
actor_box_none:
	or 001h
	ret
; B97Ah. The box of a boss for Snake's screen. NZ when there is none: he cannot be hit
; now, he is on another screen, or he is Predator unseen or in his pose.
boss_box:
	ld de,(cell0)
	ld a,(ix+actor.kind)
	sub 003h
	jr c,actor_box_none
	cp 007h
	ld hl,boss_body_size
	jr nz,boss_box_by_kind
	ld hl,body_sizes
	jr boss_box_by_kind
; B991h. A boss's box in the cell of the explosion at IY.
boss_box_explosion:
	ld d,(iy+explosion.cell1)
	ld e,(iy+explosion.cell0)
	jr boss_box_cell
; B999h. His feet in the cell of the mine at IY.
boss_box_mine:
	ld d,(iy+laid.cell1)
	ld e,(iy+laid.cell0)
	ld a,(ix+actor.kind)
	and a
	jr z,actor_box_none
	cp 003h
	jr c,actor_box_none
	cp 007h
	ld hl,mine_size
	jr nz,boss_box_by_kind
	ld hl,mine_sizes
	jr boss_box_by_kind
; B9B5h. A boss's box for a shot, in Snake's cell.
boss_box_shot:
	ld de,(cell0)
boss_box_cell:
	ld a,(ix+actor.kind)
	cp 003h
	jr c,actor_box_none
	cp 007h
	ld hl,boss_size
	jr nz,boss_box_by_kind
	ld hl,actor_sizes
boss_box_by_kind:
	ld a,(ix+boss.can_hit)
	and a
	jr z,actor_box_none
	ld a,(gfx_id)
	and a
	jr z,boss_box_place
	ld a,(ix+boss.room)
	cp 029h
	jr nz,actor_box_none
boss_box_place:
	ld a,e
	cp (ix+actor.cell0)
	jr nz,actor_box_none
	ld a,d
	cp (ix+actor.cell1)
	jr nz,actor_box_none
	ld a,(ix+actor.kind)
	cp 007h
	jr nz,boss_box_car
	ld a,(ix+predator.unseen)
	and a
	jp nz,actor_box_none
	ld a,(ix+actor.frame)
	cp 008h
	jp z,actor_box_none
boss_box_car:
	ld a,(ix+actor.kind)
	cp 00bh
	jr z,boss_box_read
	ld a,(car_phase)
	and a
	jp nz,actor_box_none
boss_box_read:
	ld a,(hl)
	ld e,a
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	add a,(ix+actor.pos_y)
	ld c,a
	ld h,(ix+actor.pos_x)
	ld l,c
	xor a
	ret
; BA1Dh. Metal Gear's missile, until it explodes. By its picture.
mg_shot_box:
	ld a,(ix+actor.kind)
	and a
	jp z,actor_box_none
	ld a,(ix+actor.state)
	cp 003h
	jp nc,actor_box_none
	ld a,(ix+enemy_shot.picture)
	cp 003h
	jr c,mg_shot_box_picture
	sub 003h
mg_shot_box_picture:
	ld hl,mg_shot_boxes
	jr enemy_shot_box_pick
; BA3Ah. An enemy shot, by kind. None for the question mark, and Red Blaster's grenade
; only when it has gone off.
enemy_shot_box:
	ld a,(ix+actor.kind)
	and a
	jp z,actor_box_none
	cp 003h
	jp c,actor_box_none
	jr z,red_grenade_box
	sub 004h
	ld hl,enemy_shot_boxes
enemy_shot_box_pick:
	add a,a
	add a,a
	call add_hl_a
enemy_shot_box_read:
	ld a,(hl)
	ld e,a
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	add a,(ix+actor.pos_y)
	ld c,a
	inc hl
	ld a,(hl)
	add a,(ix+actor.pos_x)
	ld h,a
	ld l,c
	xor a
	ret
red_grenade_box:
	ld a,(ix+actor.state)
	and a
	jp z,actor_box_none
	ld hl,red_grenade_burst_box
	jr enemy_shot_box_read
; BA71h. Grey Fox's fist, by frame 8 to 0Bh.
grey_fox_fist_box:
	ld a,(ix+actor.frame)
	sub 008h
	ld hl,grey_fox_fists
	call lookup_word
	ld a,(ix+actor.pos_x)
	add a,h
	ld h,a
	ld a,(ix+actor.pos_y)
	add a,l
	ld l,a
	ld de,00204h
	ret
grey_fox_fists:
	defb 0e2h,000h,0f2h,000h,0eeh,0f5h,0eeh,00ah
boss_body_size:
	defb 008h,005h,0f4h
body_sizes:
	defb 006h,005h,0fbh,006h,005h,0fbh,006h,005h
	defb 0fbh,006h,005h,0fbh,020h,014h,010h,000h
	defb 000h,000h,006h,005h,0fbh,000h,000h,000h
	defb 006h,005h,0fbh
boss_size:
	defb 01ch,005h,0fch
actor_sizes:
	defb 018h,005h,0feh,018h,005h,0feh,00eh,005h
	defb 0feh,00eh,005h,0feh
mine_sizes_10:
	defb 030h,018h,018h,000h,000h,000h,018h,005h
	defb 0feh,000h,000h,000h,00eh,005h,0feh
mine_size:
	defb 004h,006h,000h
mine_sizes:
	defb 004h,005h,000h,004h,005h,000h,004h,005h
	defb 000h,004h,005h,000h,018h,010h,0f8h,000h
	defb 000h,000h,004h,005h,000h,000h,000h,000h
	defb 004h,005h,000h
enemy_shot_boxes:
	defb 002h,001h,002h,001h,003h,003h,003h,001h
	defb 002h,001h,002h,001h,004h,002h,004h,001h
	defb 002h,001h,002h,001h
red_grenade_burst_box:
	defb 010h,008h,010h,004h
mg_shot_boxes:
	defb 008h,002h,00ch,008h,008h,008h,00ch,008h
	defb 004h,004h,006h,008h
; BB10h. Carry when something lies in the box HL, DE already: a pin, a plastic
; explosive, a mine, the mat, an elevator, a door, a trap floor, an explosion.
ground_taken:
	push ix
	call ground_pin
	jr c,ground_taken_end
	call ground_plastic
	jr c,ground_taken_end
	call ground_mine
	jr c,ground_taken_end
	call ground_camo
	jr c,ground_taken_end
	call ground_lift_rear
	jr c,ground_taken_end
	call ground_lift_inside
	jr c,ground_taken_end
	call ground_lift
	jr c,ground_taken_end
	call ground_door
	jr c,ground_taken_end
	call ground_acid
	jr c,ground_taken_end
	call ground_beds
	jr c,ground_taken_end
	ld a,(gfx_id)
	or a
	jr nz,ground_taken_explosion
	call ground_collapse
	jr c,ground_taken_end
ground_taken_explosion:
	call ground_explosion
ground_taken_end:
	pop ix
	ret
; BB55h. A plastic explosive.
ground_plastic:
	ld ix,plastics
	ld b,008h
ground_plastic_loop:
	exx
	call plastic_ground_box
	exx
	jr nc,ground_plastic_next
	call box_hit
	ret c
ground_plastic_next:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz ground_plastic_loop
	or a
	ret
; BB71h. A mine, any of the 30h.
ground_mine:
	ld ix,mines
	ld b,030h
ground_mine_loop:
	exx
	call mine_ground_box
	exx
	jr nc,ground_mine_next
	call box_hit
	ret c
ground_mine_next:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz ground_mine_loop
	or a
	ret
; BB8Dh. Tests the mat against the box. Carry is a hit.
ground_camo:
	ld ix,camo_mat
	ld b,001h
ground_camo_loop:
	exx
	call camo_ground_box
	exx
	jr nc,ground_camo_next
	call box_hit
	ret c
ground_camo_next:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz ground_camo_loop
	or a
	ret
; BBA9h. An explosion.
ground_explosion:
	ld ix,explosions
	ld b,008h
ground_explosion_loop:
	exx
	call explosion_ground_box
	exx
	jr nc,ground_explosion_next
	call box_hit
	ret c
ground_explosion_next:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz ground_explosion_loop
	or a
	ret
; BBC5h. Walks the four pins at pins. Carry when one hits the box.
ground_pin:
	ld ix,pins
	ld b,004h
ground_pin_loop:
	exx
	call pin_ground_box
	exx
	jr nc,ground_pin_next
	call box_hit
	ret c
ground_pin_next:
	exx
	ld de,00004h
	add ix,de
	exx
	djnz ground_pin_loop
	or a
	ret
; BBE1h. A trap floor, open or not.
ground_collapse:
	ld ix,collapse_slots
	ld b,002h
ground_collapse_loop:
	ld a,(ix+collapse.on)
	or a
	jr z,ground_collapse_next
	exx
	call collapse_box
	exx
	jr nc,ground_collapse_next
	call box_hit
	ret c
ground_collapse_next:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz ground_collapse_loop
ground_no:
	or a
	ret
; BC03h. The door of elevator 7 behind the Tower, screen 0Eh, which has no button in
; call_recs.
ground_lift_rear:
	ld a,(pager_index)
	cp zone_tower_rear
	jr nz,ground_no
	ld a,(screen_id)
	cp 00eh
	jr nz,ground_no
	exx
	ld de,02018h
	ld hl,06080h
	exx
	jp box_hit
; BC1Ch. The door inside the car.
ground_lift_inside:
	ld a,(in_car)
	or a
	ret z
	exx
	ld de,01218h
	ld hl,06046h
	exx
	jp box_hit
; BC2Ch. When in_car is clear, a list hit goes to the box test.
ground_lift:
	ld a,(in_car)
	or a
	ret nz
	call lift_door_box
	ret nc
	jp box_hit
; BC38h. The box of the elevator door on this screen.
lift_door_box:
	exx
	push bc
	ld hl,call_recs
lift_door_loop:
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,lift_door_next
	inc hl
	ld a,(hl)
	cp 0d0h
	jr z,lift_door_next
	cp 0ffh
	jr nz,lift_door_room_2e
	ld a,(gfx_id)
	cp 018h
	jr nz,lift_door_next
	ld a,(screen_id)
	dec a
	jr nz,lift_door_next
	jr lift_door_found
lift_door_room_2e:
	cp 0feh
	jr nz,lift_door_screen
	ld a,(gfx_id)
	cp 02eh
	jr nz,lift_door_next
	jr lift_door_found
lift_door_screen:
	ld a,(screen_id)
	cp (hl)
	jr nz,lift_door_next
lift_door_found:
	pop hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	add a,020h
	ld c,a
	inc hl
	ld a,(hl)
	add a,010h
	ld h,a
	ld l,c
	ld de,01220h
	pop bc
	exx
	scf
	ret
lift_door_next:
	pop hl
	ld de,00008h
	add hl,de
	ld a,(hl)
	cp 0ffh
	jr nz,lift_door_loop
	pop bc
	exx
	and a
	ret
; BC95h. Carry when the box hits one of the doors.
ground_door:
	ld ix,doors
	ld b,008h
ground_door_loop:
	ld a,(ix+door.kind)
	or a
	jr z,ground_door_next
	exx
	ld a,(ix+door.width)
	rra
	and 07fh
	ld d,a
	add a,(ix+door.pos_x)
	ld h,a
	call ground_door_height
	ld e,a
	add a,(ix+door.pos_y)
	ld l,a
	exx
	call box_hit
	ret c
ground_door_next:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz ground_door_loop
	and a
	ret
; BCC5h. The height of a door, 12h more for the narrow ones at the sides.
ground_door_height:
	ld a,(ix+door.width)
	cp 008h
	ld a,(ix+door.height)
	ret nz
	add a,012h
	ret
; BCD1h. The three puddles of acid on prison B1 screen 4.
ground_acid:
	ld a,(pager_index)
	cp zone_prison_b1
	jr nz,ground_acid_no
	ld a,(screen_id)
	cp 004h
	jr nz,ground_acid_no
	ld b,003h
ground_acid_loop:
	ld a,b
	exx
	dec a
	add a,a
	add a,a
	ld hl,ground_acid_boxes
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	call word_hl
	exx
	call box_hit
	ret c
	djnz ground_acid_loop
ground_acid_no:
	and a
	ret
ground_acid_boxes:
	defb 024h,012h,040h,0a2h,024h,010h,060h,050h,01ch,010h,0b8h,04ch
; BD08h. The beds on Zanzibar 4F, screens 0Dh, 0Eh, 12h, 13h and 17h.
ground_beds:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	jr nz,ground_acid_no
	call ground_beds_find
	jr nz,ground_acid_no
ground_beds_loop:
	ld a,b
	exx
	dec a
	add a,a
	call add_hl_a
	call word_hl
	ld de,00c38h
	exx
	call box_hit
	ret c
	push bc
	call ground_beds_find
	pop bc
	djnz ground_beds_loop
	and a
	ret
; BD2Fh. Z on a screen with beds: B is how many, and HL' their places. The lists run on
; into each other.
ground_beds_find:
	ld b,002h
	exx
	ld hl,beds_17
	exx
	ld a,(screen_id)
	cp 017h
	ret z
	exx
	ld hl,beds_13
	exx
	cp 013h
	ret z
	ld b,004h
	exx
	ld hl,beds_12
	exx
	cp 012h
	ret z
	exx
	ld hl,beds_0d
	exx
	cp 00dh
	ret z
	exx
	ld hl,beds_0e
	exx
	cp 00eh
	ret
beds_0d:
	defw 04c38h,07438h
beds_17:
	defw 04c98h,07498h
beds_12:
	defw 04c58h,07458h,074c8h
beds_13:
	defw 04cc8h,08cc8h
beds_0e:
	defw 04c38h,08c38h,04c98h,08c98h
; BD78h. Carry and its box, when it is in Snake's cell.
plastic_ground_box:
	ld a,(ix+laid.place)
	or a
	jr z,ground_box_none
	ld a,(cell0)
	cp (ix+laid.cell0)
	jr nz,ground_box_none
	ld a,(cell1)
	cp (ix+laid.cell1)
	jr nz,ground_box_none
	ld a,(ix+laid.pos_y)
	add a,00ch
	ld l,a
	ld a,(ix+laid.pos_x)
	add a,004h
	ld h,a
	ld de,00810h
	scf
	ret
ground_box_none:
	or a
	ret
; BDA1h. The same for a mine.
mine_ground_box:
	ld a,(ix+laid.place)
	or a
	jr z,ground_box_none
	ld a,(cell0)
	cp (ix+laid.cell0)
	jr nz,ground_box_none
	ld a,(cell1)
	cp (ix+laid.cell1)
	jr nz,ground_box_none
	ld a,(ix+laid.pos_y)
	add a,00ch
	ld l,a
	ld a,(ix+laid.pos_x)
	add a,004h
	ld h,a
	ld de,00810h
	scf
	ret
; BDC8h. The same for the mat.
camo_ground_box:
	ld a,(ix+laid.place)
	or a
	jr z,ground_box_none
	ld a,(cell0)
	cp (ix+laid.cell0)
	jr nz,ground_box_none
camo_ground_box_cell1:
	ld a,(cell1)
	cp (ix+laid.cell1)
	jr nz,ground_box_none
	ld a,(ix+laid.pos_y)
	add a,022h
	ld l,a
	ld a,(ix+laid.pos_x)
	add a,009h
	ld h,a
	ld de,00a23h
	scf
	ret
; BDEFh. The same for an explosion.
explosion_ground_box:
	ld a,(ix+explosion.flags)
	or a
	jr z,ground_box_none
	ld a,(cell0)
	cp (ix+explosion.cell0)
	jr nz,ground_box_none
	ld a,(cell1)
	cp (ix+explosion.cell1)
	jr nz,ground_box_none
	ld a,(ix+explosion.pos_y)
	add a,010h
	ld l,a
	ld a,(ix+explosion.pos_x)
	add a,008h
	ld h,a
	ld de,00a12h
	scf
	ret
; BE16h. A pin on this screen.
pin_ground_box:
	ld a,(ix+pin.kind)
	or a
	jr z,ground_box_none
	ld a,(ix+pin.coord_l)
	add a,010h
	ld l,a
	ld a,(ix+pin.coord_h)
	add a,008h
	ld h,a
	ld de,00a12h
	scf
	ret
; BE2Dh. The box of a trap floor.
collapse_box:
	ld a,(ix+collapse.pos_y)
	add a,020h
	ld l,a
	ld a,(ix+collapse.pos_x)
	add a,010h
	ld h,a
	ld de,01020h
	scf
	ret
; BE3Eh. Returns with carry clear.
collapse_ret:
	and a
	ret
; BE40h. The Metal Gear fight, prison B3 screen 8. Its body stops rounds and the remote
; missile, and crushes Snake. While can_hit is set and it is not beaten.
metal_gear_body:
	ld a,(bosses)
	cp 002h
	ret nz
	ld a,(screen_id)
	cp 008h
	ret nz
	ld a,(bosses+boss.can_hit)
	and a
	ret z
	ld a,(bosses+actor.state)
	cp 00ah
	ret nc
	call metal_gear_body_kills
	call metal_gear_foot_blast
	ld ix,shots
	ld b,006h
metal_gear_body_loop:
	push bc
	ld a,(ix+actor.kind)
	and a
	jr z,metal_gear_body_next
	ld b,(ix+actor.pos_x)
	ld c,(ix+actor.pos_y)
	call metal_gear_body_stops
	jr nc,metal_gear_body_next
	ld (ix+actor.kind),000h
metal_gear_body_next:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz metal_gear_body_loop
	ret
; BE82h. Carry when B, C is in its body, for a round or the missile.
metal_gear_body_stops:
	ld a,(ix+actor.kind)
	cp fired_remote
	jr z,metal_gear_body_at
	cp fired_grenade
	jr c,metal_gear_body_at
	ret
; BE8Eh. Snake under it dies.
metal_gear_body_kills:
	ld a,(pos_x)
	sub 004h
	ld b,a
	ld a,(pos_y)
	ld c,a
	call metal_gear_body_at
	ret nc
	jp die_begin_07
; BE9Fh. Carry when X B and Y C are in its body. Rows of 8 pixels, from
; metal_gear_body_spans. From row 0Ch down there are only its two legs.
metal_gear_body_at:
	ld a,(bosses+actor.pos_y)
	sub c
	cp 080h
	ret nc
	srl a
	srl a
	srl a
	sub 00fh
	neg
	cp 00ch
	jr nc,metal_gear_legs_at
	ld hl,metal_gear_body_spans
	call lookup_word
; BEBAh. Carry when B minus L is below H.
metal_gear_body_span:
	ld a,b
	sub l
	cp h
	ret
metal_gear_legs_at:
	sub 00ch
	add a,a
	add a,a
	ld hl,metal_gear_leg_spans
; BEC5h. Carry when B is in one of the two spans of a record.
metal_gear_two_legs:
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	push de
	call metal_gear_body_span
	pop hl
	ret c
	jr metal_gear_body_span
; BED8h. Only an explosion at its feet hurts it, by 1: a grenade or a Stinger, from row
; 0Ah down. At 0 it is beaten.
metal_gear_foot_blast:
	ld a,(bosses+boss.can_hit)
	and a
	ret z
	ld a,(explosions)
	and a
	ret z
	ld a,(explosions+explosion.how)
	and a
	ret nz
	ld hl,(explosions+explosion.pos_y)
	ld bc,00808h
	add hl,bc
	ld b,h
	ld c,l
	ld a,(bosses+actor.pos_y)
	sub c
	cp 080h
	ret nc
	srl a
	srl a
	srl a
	sub 00fh
	neg
	cp 00ah
	ret c
	push bc
	sub 00ah
	add a,a
	add a,a
	ld hl,metal_gear_foot_spans
	call metal_gear_two_legs
	pop bc
	ret nc
	call sfx_damage_low
	ld hl,bosses+actor.hits
	dec (hl)
	jr nz,metal_gear_foot_hurt
	ld a,00ah
	ld (bosses+actor.state),a
	jp enemy_shots_clear
metal_gear_foot_hurt:
	xor a
	ld (bosses+boss.can_hit),a
	ld a,010h
	ld (bosses+boss.flash),a
	ret
metal_gear_body_spans:
	defw 05530h,05530h,05030h,04830h,05530h,06030h
	defw 05530h,04540h,04040h,04040h,04040h,04040h
metal_gear_foot_spans:
	defb 040h,020h,070h,018h,040h,020h,070h,018h
metal_gear_leg_spans:
	defb 040h,020h,070h,018h,038h,020h,070h,018h
	defb 038h,018h,070h,020h,040h,008h,078h,018h
; BF5Ch. Saves IX and runs the placement tests. Carry refuses the box.
sensor_place:
	push ix
	call sensor_test
	pop ix
	ret
; BF64h. Tries the sonar box, then the tower floor 10 box, then the
; infrared beams. Carry from any of them returns. The caller keeps its
; own box in HL and DE.
sensor_test:
	push de
	push hl
	call sonar_place
	pop hl
	pop de
	ret c
	push de
	push hl
	call sensor_floor_10
	pop hl
	pop de
	ret c
	call page_6000_0c
	call beams_test
	jp after_123_a000_07
; BF7Dh. Clears beam_step, calls beam_rect_next for the next beam rectangle,
; and returns carry when the box hits.
beams_test:
	ld hl,beam_step
	ld (hl),000h
beams_test_loop:
	call bank_0c.beam_rect_next
beams_test_last:
	ld a,(beam_step)
	cp 0ffh
	jr nz,beams_test_hit
sensor_no:
	or a
sensor_ret:
	ret
beams_test_hit:
	call box_hit
	jr nc,beams_test_loop
	ret
; BF94h. While a ping is armed, the alternate box is the sonar.
; H is sonar_x, L is sonar_y plus 32h, D is 32h, and E is 34h.
; box_hit returns carry when the caller's box meets it. This is a
; fixed box, not the ring on screen.
sonar_place:
	ld a,(sonar_on)
	or a
	ret z
	exx
	ld a,(sonar_y)
	add a,032h
	ld l,a
	ld e,034h
	ld a,(sonar_x)
	ld h,a
	ld d,032h
	jr sensor_hit
; BFAAh. Tower floor 10 screen 06 only, and only after the sonar box
; missed. The alternate box is H 40h, L B8h, D 30h, E B0h. Any other
; screen returns no carry. This is not the sonar origin.
sensor_floor_10:
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr nz,sensor_no
	ld a,(screen_id)
	cp 006h
	jr nz,sensor_no
	exx
	ld de,030b0h
	ld hl,040b8h
sensor_hit:
	exx
	jp box_hit
tail_sines:
sine_07:
	defw 000b5h
	defw 00080h
sine_07_b:
	defw 00042h
	defw 00000h
	defw 0ffbeh
	defw 0ff80h
	defw 0ff4bh
	defw 0ff23h
	defw 0ff09h
	defw 0ff00h
	defw 0ff09h
	defw 0ff23h
	defw 0ff4bh
	defw 0ff80h
	defw 0ffbeh
	defw 00000h
	defw 00042h
	defw 00080h
	defw 000b5h
	defw 000ddh
	defw 000f7h
	defw 00100h
	defw 000f7h
	defw 000ddh
	defw 000b5h
	defw 00080h
	defw 00042h
	ret nz
; BFFAh. Bank tail: the last two instructions of bank 0A, where B3E5h is hud_slot_clear.
tail_jump:
	ld hl,0d8a4h
	jp actor_hurt+2
