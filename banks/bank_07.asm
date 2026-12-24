; Bank 07 at A000h. page_a000_07 maps this window.

; A000h. Fills 14 bytes at in_car with 0.
fill_d8:
	ld hl,in_car
	ld bc,0000dh
	jp fill_byte
; A009h. Calls the clear check. elev_step selects one of twenty steps.
; Zanzibar 1F screen 0Bh keeps gfx_id at 0: the car is drawn on the map.
; The punch there hits call_recs record 0 and sets elev_slot 2. That car's
; floor walks 3, 2, 1. Step 2 waits 20h once the floor matches elev_floor.
; Step 3 opens the doors and step 4 holds them. Walking in skips step 5.
; enter_car then sets in_car, and handler 0Fh walks pos_y from 50h to 78h.
go_c1:
	call gate_c2
	ld a,(elev_step)
	call dispatch_a
	defw c1_0
	defw c1_1
	defw c1_2
	defw c1_3
	defw c1_4
	defw c1_5
	defw c1_6
	defw c1_7
	defw c1_8
	defw c1_9
	defw c1_a
	defw c1_b
	defw c1_c
	defw c1_d
	defw c1_e
	defw c1_f
	defw c1_g
	defw c1_h
	defw c1_i
	defw c1_j
; A03Ah. elev_slot clear returns. elev_left or edge_id set clears door_open and elev_doors_moving.
gate_c2:
	ld a,(elev_slot)
	or a
	ret z
	ld a,(elev_left)
	or a
	jr nz,doors_stop
	ld a,(edge_id)
	or a
	ret z
doors_stop:
	xor a
	ld (door_open),a
	ld (elev_doors_moving),a
	jp wipe_c
; A054h. elev_slot clear returns. Otherwise it clears elev_left and jumps to 6C33h.
c1_0:
	call set_cd
	call scan_ff
	ld a,(elev_slot)
	or a
	ret z
	xor a
	ld (elev_left),a
	call draw_button_on
	ld b,car.called
	call car_field
	ld (hl),001h
	call inc_c1
	call stamp_door
	jp stub_46
; A076h. Increments elev_step.
inc_c1:
	ld hl,elev_step
	inc (hl)
	ret
; A07Bh. car.floor matching elev_floor copies the slot's last, idx, and floor, stores 20h at elev_wait, and plays sfx_elev_slow.
c1_1:
	ld b,car.floor
	call car_field
	ld a,(elev_floor)
	cp (hl)
	ret nz
	call car_to_elev
	call inc_c1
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
; A0B0h. Counts elev_wait down, stores 1 at elev_doors_moving, and plays sfx_door.
c1_2:
	ld hl,elev_wait
	dec (hl)
	ret nz
	call draw_button
	call inc_c1
	ld a,001h
	ld (elev_doors_moving),a
	call stamp_door
	jp sfx_door
; A0C6h. Adds 2 to door_open. At 10h it stores 40h at elev_wait and clears elev_doors_moving.
c1_3:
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
	jr inc_c1
; A0E2h. A hit in the box calls tick_followers_07 and advances elev_step twice.
c1_4:
	call box_c8
	jr nc,miss_d
	call enter_car
	ld a,(follow_mode)
	or a
	jr nz,hit_d
	ld a,(gfx_id)
	cp 018h
	jr nz,hit_d
	ld a,story_reached_b3
	call test_story_07
	jr nz,hit_d
	ld a,001h
	ld (follow_mode),a
	ld hl,story_flags+(story_natasha_met>>3)
	set 7-(story_natasha_met&7),(hl)
	ld hl,story_flags+(story_natasha_ahead>>3)
	res 7-(story_natasha_ahead&7),(hl)
hit_d:
	call tick_followers_07
	call inc_c1
	jp inc_c1
miss_d:
	ld hl,elev_wait
	dec (hl)
	ret nz
	call inc_c1
	ld a,001h
	ld (elev_doors_moving),a
	call restore_door
	jp sfx_door
; A129h. Returns carry when dir is 1 and the position sits in the door_x box.
box_c8:
	ld a,(dir)
	dec a
	jr nz,out_c8
	ld a,(equipped_item)
	cp 00ah
	jr z,out_c8
	cp 00bh
	jr z,out_c8
	ld a,(door_top)
	ld b,a
	sub 004h
	ld c,a
	ld a,(pos_y)
	cp b
	ret nc
	cp c
	jr c,out_c8
	ld a,(door_x)
	ld b,a
	add a,020h
	ld c,a
	ld a,(pos_x)
	cp b
	jr c,out_c8
	cp c
	ret
out_c8:
	and a
	ret
; A15Ah. Subtracts 2 from door_open. At 0 it clears the slot, elev_step, and elev_slot.
c1_5:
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
; A17Bh. elev_step below 0Dh and elev_dir set stores 10h at door_open and 2 at elev_wait.
c1_6:
	call reset_pos
	ld a,(elev_step)
	cp 00dh
	ret nc
	call arm_panel
	ld a,(elev_dir)
	or a
	ret z
	ld a,010h
	ld (door_open),a
	ld a,002h
	ld (elev_wait),a
	call inc_c1
	jp stub_46
; A19Ch. Counts elev_wait down and subtracts 2 from door_open. At 0 it stores 2 at car_phase.
c1_7:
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
	jp inc_c1
; A1C1h. Counts elev_wait down. At 0 it stores 18h, steps the floor index, and plays sfx_elev_move.
c1_8:
	ld hl,elev_wait
	dec (hl)
	ret nz
	ld hl,elev_wait
	ld (hl),018h
	call load_d2
	call sfx_elev_move
	jp inc_c1
; A1D4h. ultrabox_step set returns. Otherwise it steps elev_floor toward elev_dest.
; elev_dir 1 steps the floor up. 2 steps it down. A sum of 0 is stepped again.
c1_9:
	ld a,(ultrabox_step)
	or a
	ret nz
	call elev_shaft_move
	call copy_8
	ld hl,elev_wait
	dec (hl)
	jr z,step_cd
	ld a,(hl)
	cp 008h
	ret nz
	ld a,(elev_dir)
	ld b,0ffh
	dec a
	jr z,lo_d2
	ld b,001h
lo_d2:
	ld a,(elev_dest)
	add a,b
	or a
	jr nz,eq_cd
	add a,b
eq_cd:
	ld hl,elev_floor
	cp (hl)
	jp z,sfx_elev_slow
	ret
step_cd:
	ld a,(elev_dir)
	ld b,001h
	dec a
	jr z,neg_b
	ld b,0ffh
neg_b:
	ld hl,elev_floor
	ld a,(hl)
	add a,b
	or a
	jr nz,store_cd
	add a,b
store_cd:
	ld (hl),a
	call draw_floor
	call ultrabox_ambush
	ld a,(ultrabox_step)
	or a
	ret nz
	ld b,018h
	ld a,(elev_slot)
	cp 004h
	jr c,b_18
	cp 007h
	jr nc,b_18
	ld b,00ch
b_18:
	ld hl,elev_wait
	ld (hl),b
	ld a,(elev_floor)
	ld hl,elev_dest
	cp (hl)
	ret nz
	ld hl,elev_wait
	ld (hl),008h
	call elev_shaft_erase
	jp inc_c1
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
	call load_d2
	ld a,00fh
	ld (elev_step),a
	call elev_shaft_reset
	ld hl,elev_wait
	ld (hl),010h
	jp sfx_elev_slow
; A276h. Counts elev_wait down. At 0 it stores 20h and plays sfx_elev_stop.
c1_a:
	ld hl,elev_wait
	dec (hl)
	jr z,set_20
	ld a,(hl)
	cp 005h
	ret nc
	jr low_5
set_20:
	ld (hl),020h
	call inc_c1
	call vdp_12
	jp sfx_elev_stop
low_5:
	ld a,(elev_wait)
	dec a
	ld b,0e0h
	rra
	jr c,reg_c
; A296h. Writes 0 to VDP register 12.
vdp_12:
	ld b,000h
reg_c:
	ld c,012h
	jp WRTVDP
; A29Dh. elev_dir set stores 8 at elev_step and 10h at elev_wait.
c1_b:
	ld hl,elev_wait
	dec (hl)
	jr z,two_c3
	call arm_panel
	ld a,(elev_dir)
	or a
	ret z
	ld a,008h
	ld (elev_step),a
	ld a,010h
	ld (elev_wait),a
	jp stub_46
two_c3:
	ld a,002h
	ld (elev_wait),a
	call inc_c1
	jp sfx_door
; A2C3h. Adds 2 to door_open. At 10h it stores 1 at car_phase and 6 at elev_step.
c1_c:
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
; A2E9h. edge_id set clears the slot. Otherwise it subtracts 2 from door_open.
c1_d:
	ld a,(edge_id)
	or a
	jr nz,wipe_c
	ld a,(door_open)
	sub 002h
	ld (door_open),a
	call slide_door
	ld a,(door_open)
	or a
	ret nz
wipe_c:
	ld b,car.called
	call car_field
	xor a
	ld (hl),a
	ld (elev_step),a
	ld (elev_slot),a
	inc a
	ld (elev_shut),a
	ld c,003h
	jp clr_c_07
; A315h. A hit in the box stores 6 at elev_step. follow_mode set calls 8D75h.
c1_e:
	call box_c8
	ret nc
	call enter_car
	ld a,(follow_mode)
	or a
	call nz,tick_followers_07
	ld a,006h
	ld (elev_step),a
	ret
; A329h. Counts elev_wait down. At 0 it stores 1 at ultrabox_step and advances.
c1_f:
	ld hl,elev_wait
	dec (hl)
	jr z,zero_c3
	ld a,(hl)
	cp 004h
	ld b,0e0h
	jr z,reg_b
	cp 002h
	ld b,020h
	jr z,reg_b
	or a
	ret nz
zero_c3:
	call vdp_12
	xor a
	ld (elev_running),a
	inc a
	ld (ultrabox_step),a
	ld hl,elev_wait
	ld (hl),002h
	jp inc_c1
reg_b:
	ld c,012h
	jp WRTVDP
; A356h. boss_progress+10 of FFh and rec_card7 set counts elev_floor down toward elev_dest.
c1_g:
	ld a,(boss_progress+10)
	cp 0ffh
	ret nz
	ld a,(rec_card7)
	or a
	ret z
	ld hl,elev_running
	ld a,(hl)
	or a
	jr nz,do_39
	ld (hl),001h
	call stub_05
	call stub_8a
do_39:
	call odd_12
	call elev_shaft_move
	ld hl,elev_wait
	dec (hl)
	ret nz
	ld (hl),002h
	ld hl,elev_floor
	dec (hl)
	call draw_floor
	ld hl,elev_floor
	ld a,(elev_dest)
	cp (hl)
	ret nz
	call vdp_12
	call elev_shaft_erase
	ld hl,elev_wait
	ld (hl),008h
	call stub_87
	jp inc_c1
; A39Dh. Odd elev_wait writes E0h to register 12. Even writes 0.
odd_12:
	ld a,(elev_wait)
	ld b,0f0h
	rra
	jp c,reg_c
	jp vdp_12
; A3A9h. Counts elev_wait down, then turns the screen off and stores 20h.
c1_h:
	call reg_e0
	ld hl,elev_wait
	dec (hl)
	ret nz
	call vdp_12
	ld hl,elev_wait
	ld (hl),020h
	call screen_off
	jp inc_c1
; A3BFh. Odd elev_wait writes E0h to register 12. Even writes 20h.
reg_e0:
	ld a,(elev_wait)
	rra
	ld b,0e0h
	jr c,b_20
	ld b,020h
b_20:
	ld c,012h
	jp WRTVDP
; A3CEh. Counts elev_wait down, stores 10h at door_open, turns the screen
; on, and plays sfx_elev_arrive.
c1_i:
	call screen_off
	ld hl,elev_wait
	dec (hl)
	ret nz
	ld a,010h
	ld (door_open),a
	call slide_door
	ld hl,elev_colors_due
	ld (hl),000h
	call colors_c9e
	call screen_on
	call sfx_elev_arrive
	xor a
	ld (elev_running),a
	jp inc_c1
; A3F3h. elev_colors_due set calls 8529h. rec_card7 set reloads the position.
c1_j:
	ld hl,elev_colors_due
	ld a,(hl)
	or a
	jr z,no_bd
	ld (hl),000h
	call colors_c9e
no_bd:
	ld hl,car_bound
	ld (hl),000h
	ld a,(rec_card7)
	or a
	jp nz,reset_pos
	inc (hl)
	ret
; A40Dh. Enter the car. Sets in_car and car_phase, draws the interior,
; then stores pos_y 50h, pos_x 60h, dir 2, and handler 0Fh.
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
	call clr_df
	ld hl,shots
	ld bc,0005fh
	call fill_byte
	call ultrabox_no_alert
	call draw_b809
	call wipe_ce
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
	ld a,00fh
	ld (player_state),a
	ld a,(crouched)
	or a
	jr z,op_2
	ld a,002h
op_2:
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
	jr nz,is_9
	ld a,(rec_glider)
	or a
	ret z
	ld a,(pager_index)
	cp 00dh
	ret z
	ld a,(phase)
	or a
	ret z
do_af:
	call phase_07
	jp run_stub_07
is_9:
	cp 009h
	ret nz
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(phase)
	or a
	ret z
	jr do_af
; A49Dh. Fills 40h bytes at marks with 0.
clr_df:
	ld hl,marks
	ld bc,0003fh
	jp fill_byte
; A4A6h. Redraws the screen on entering the car. Clears both pages, draws
; the interior, stamps it into the doorway, draws the floor, and shows the page.
redraw_car:
	call sprites_off
	xor a
	call clear_c0
	ld a,001h
	call clear_c0
	call bank_ab91
	call refresh_07
	ld a,(vram_page)
	xor 001h
	ld (vram_page),a
	call strip_07
	call colors_bf2
	call draw_interior
	call stamp_door
	ld a,(ultrabox_step)
	or a
	call z,erase_car_pic
	call draw_floor
	ld a,(vram_page)
	call show_page
	ld a,(story_flags+(story_petro_met>>3))
	bit 7-(story_petro_met&7),a
	jr nz,on_spr
	ld hl,follower_b
	ld (hl),000h
on_spr:
	jp sprites_on
; A4EBh. equipped_item 2 and gfx_id 2Ah returns. elev_step of 1 draws the lit button and the door.
id_02:
	ld a,(equipped_item)
	cp 002h
	jr nz,nz_02
	ld a,(gfx_id)
	cp 02ah
	ret z
	ld a,(pan_moved)
	or a
	ret nz
nz_02:
	ld a,(elev_step)
	or a
	ret z
	cp 001h
	call z,draw_button_on
	jp slide_door
; A50Ah. player_state of 3 and dir of 1 walks the FFh-ended list.
scan_ff:
	ld a,(player_state)
	cp 003h
	ret nz
	ld a,(dir)
	dec a
	ret nz
	ld hl,call_recs
next_8:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call match_4a
	pop hl
	ld a,(elev_slot)
	or a
	jr nz,stop_3
	ld de,00008h
	add hl,de
	jr next_8
stop_3:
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
; A543h. Matches pager_index. A hit stores the record byte at btn_y.
match_4a:
	ld a,(pager_index)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	cp 0ffh
	jr z,id_18
	cp 0feh
	jr z,id_2e
	jr id_sc
id_18:
	ld a,(gfx_id)
	cp 018h
	ret nz
	ld a,(screen_id)
	dec a
	ret nz
	jr hit_sc
id_2e:
	ld a,(gfx_id)
	cp 02eh
	ret nz
	jr hit_sc
id_sc:
	ld a,(screen_id)
	cp (hl)
	ret nz
hit_sc:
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
	jr z,hit_sc_skip
	ld a,b
	cp 005h
	jr nz,hit_sc_skip
	xor a
	ld (elev_slot),a
	ret
hit_sc_skip:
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
	cp 007h
	ld a,010h
	jr c,shift_src
	ld a,008h
shift_src:
	add a,h
	ld h,a
	jr copy_button
; A5E9h. Returns the call-button picture origin in HL. pager_index selects it. The last case is (C8h, F0h) for slot 1 and (D0h, F0h) otherwise.
button_origin:
	ld a,(pager_index)
	ld hl,07028h
	cp 012h
	ret z
	cp 013h
	ret z
	ld hl,0e878h
	cp 00ch
	ret z
	cp 00dh
	ret z
	cp 00eh
	ret z
	ld hl,070a8h
	cp 00bh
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
arm_panel:
	xor a
	ld (elev_dir),a
	ld a,(player_state)
	cp 003h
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
	jr c,panel_down
panel_up:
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
panel_down:
	ld a,(pager_index)
	cp 012h
	ret z
	cp 011h
	ret z
	ld a,(floor_idx)
	or a
	ret z
	ld a,002h
	ld (elev_dir),a
	ret
; A667h. Stores the pager's byte at elev_floor. Pager 6 uses the screen.
set_cd:
	ld a,(pager_index)
	cp 006h
	jr z,pg_6
	ld hl,tab_cd
	call lookup_byte
	ld (elev_floor),a
	ret
pg_6:
	ld a,(screen_id)
	cp 023h
	ld a,0ffh
	jr z,ff_cd
	dec a
ff_cd:
	ld (elev_floor),a
	ret
tab_cd:
	defb 000h,001h,002h,003h,004h,0ffh,0feh,001h,0fdh,001h,001h,001h,00ah,014h,01eh,01fh,001h,001h,0fdh,0ffh
; A69Ah. Facing up in the doorway (pos_y below 50h, pos_x in 58h..68h) leaves the car.
; The floor record supplies the exit pos_y and pos_x. dir becomes 2. in_car and car_phase clear.
; Slot 2 floor 4 exits at (80h, ACh) and the pager becomes 4.
reset_pos:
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
	call clr_df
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
	call cells_50
	call walk_list
	ld a,010h
	ld (door_open),a
	call stamp_door
	call slide_door
	call arm_d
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
arm_d:
	ld a,(elev_slot)
	cp 008h
	jr nz,set_d
	ld a,(elev_floor)
	cp 001h
	jr nz,set_d
	ld a,00eh
	ld (elev_step),a
	ld hl,door_x
	ld (hl),060h
	inc hl
	ld (hl),029h
	ret
set_d:
	ld a,00dh
	ld (elev_step),a
	ret
; A731h. Stores a cell0 pair chosen from elev_slot and elev_floor.
cells_50:
	ld a,(pager_index)
	sub 00bh
	cp 006h
	push bc
	call c,show_list_07
	pop bc
	ld a,(elev_slot)
	cp 003h
	jp z,cells_50_skip9
	cp 005h
	jr z,cells_50_skip3
	cp 007h
	jr z,cells_50_skip2
	cp 008h
	jr z,cells_50_skip5
	cp 009h
	jr z,cells_50_skip7
	cp 00ah
	jp nz,cells_50_skip10
	ld hl,cell0
	push bc
	ld a,(elev_floor)
	cp 001h
	ld bc,00106h
	jr z,cells_50_skip
	ld bc,00c07h
cells_50_skip:
	ld (hl),b
	inc hl
	ld (hl),c
	pop bc
	jr cells_50_skip10
cells_50_skip2:
	ld a,(elev_floor)
	cp 001h
	jr nz,cells_50_skip10
	ld hl,cell0
	ld (hl),001h
	inc hl
	ld (hl),009h
	jr cells_50_skip10
cells_50_skip3:
	ld hl,cell0
	ld (hl),004h
	ld a,(elev_floor)
	rla
	jr nc,cells_50_skip4
	ld (hl),00ch
cells_50_skip4:
	inc hl
	ld (hl),007h
	jr cells_50_skip10
cells_50_skip5:
	ld a,(elev_floor)
	rla
	jr nc,cells_50_skip6
	ld hl,cell0
	ld (hl),005h
	inc hl
	ld (hl),005h
	jr cells_50_skip10
cells_50_skip6:
	ld hl,cell0
	ld (hl),001h
	inc hl
	ld (hl),008h
	ld a,02ah
	ld (gfx_id),a
	ld a,b
	jp set_pager_07
cells_50_skip7:
	ld a,(elev_floor)
	rla
	jr nc,cells_50_skip8
	ld hl,cell0
	ld (hl),002h
	inc hl
	ld (hl),007h
	jr cells_50_skip10
cells_50_skip8:
	ld hl,cell0
	ld (hl),001h
	inc hl
	ld (hl),007h
	ld a,02eh
	ld (gfx_id),a
	ld a,b
	jp set_pager_07
cells_50_skip9:
	ld a,(elev_floor)
	rla
	jr nc,cells_50_skip12
	ld a,007h
	ld (cell1),a
cells_50_skip10:
	xor a
	ld (gfx_id),a
	ld a,(phase)
	and a
	ld a,b
	jr z,cells_50_skip11
	push af
	cp 00ch
	call z,phase_end_07
	pop af
	push af
	cp 006h
	call z,phase_end_07
	pop af
cells_50_skip11:
	jp set_pager_07
cells_50_skip12:
	ld a,008h
	ld (cell1),a
	ld a,018h
	ld (gfx_id),a
	ld a,b
	jp set_pager_07
; A80Bh. Walks the FFh-ended list and copies a hit into door_y.
walk_list:
	ld hl,call_recs
next_ff:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call match_pg
	pop hl
	ret c
	ld de,00008h
	add hl,de
	jr next_ff
; A81Eh. pager_index and elev_slot matching the record returns carry.
match_pg:
	ld a,(pager_index)
	cp (hl)
	jr nz,no_pg
	inc hl
	inc hl
	ld a,(elev_slot)
	cp (hl)
	jr nz,no_pg
	inc hl
	inc hl
	inc hl
	ld de,door_y
	ldi
	ldi
	scf
	ret
no_pg:
	or a
	ret
; A83Ah. Copies the two door panels into the doorway and saves the four
; 16 by 16 squares that cover them. The save is page 3, Y B0h, X A0h B0h C0h D0h.
stamp_door:
	call place_panels
	ld hl,0c0e0h
	ld de,0a0b0h
	call stash_square
	ld hl,0c0f0h
	ld de,0b0b0h
	call stash_square
	ld hl,0f0e0h
	ld de,0c0b0h
	call stash_square
	ld hl,0f0f0h
	ld de,0d0b0h
; A85Eh. Copies one of those squares from page 0 to page 3.
stash_square:
	ld a,00ch
	jr square_16
; A862h. Clears the doorway and copies the four saved squares back onto page 0.
restore_door:
	ld hl,0c0e0h
	ld bc,04020h
	xor a
	ld d,a
	call hmmv
	ld de,0c0e0h
	ld hl,0a0b0h
	call restore_square
	ld de,0c0f0h
	ld hl,0b0b0h
	call restore_square
	ld de,0f0e0h
	ld hl,0c0b0h
	call restore_square
	ld de,0f0f0h
	ld hl,0d0b0h
; A88Eh. Copies one saved square from page 3 back to page 0.
restore_square:
	ld a,003h
; A890h. Shared 16 by 16 copy. BC is the size and A is the page pair.
square_16:
	ld bc,01010h
vdp_copy:
	jp hmmm
; A896h. Clears the doorway and copies the two 16 by 26 panels from door_origin.
place_panels:
	call clear_doorway
	ld b,000h
	call door_origin
	ex de,hl
	ld de,0c0e5h
	push de
	push hl
	call copy_panel
	pop hl
	pop de
	ld a,h
	add a,010h
	ld h,a
	ld a,d
	add a,030h
	ld d,a
; A8B1h. Copies one 16 by 26 panel. The source page is vram_page and the destination page is 0.
copy_panel:
	ld bc,0101ah
	ld a,(vram_page)
	jr vdp_copy
; A8B9h. Clears the doorway on page 0. The rectangle is (C0h, D4h), 40h by 2Ch.
clear_doorway:
	ld hl,0c0d4h
	ld bc,0402ch
	xor a
	ld d,a
	jr vdp_fill
; A8C3h. Erases the interior source after the panels are copied. (50h, 2Dh), 20h by 19h, on vram_page.
erase_car_pic:
	ld hl,0502dh
	ld bc,02019h
	ld a,(vram_page)
	ld d,a
	xor a
vdp_fill:
	jp hmmv
; A8D1h. Draws the sliding door at door_open. 0 is shut and 10h is open.
slide_door:
	call slide_right
	jr slide_left
; A8D6h. Right half. Source X is F0h minus door_open, and the destination X is the origin plus 10h.
slide_right:
	ld a,(door_open)
	ld b,a
	ld a,0f0h
	sub b
	ld h,a
	ld l,0e5h
	ld b,010h
	call door_origin
; A8E5h. Copies one 16 by 26 strip from page 0 onto vram_page.
copy_strip:
	ld bc,0101ah
	ld a,(vram_page)
	rlca
	rlca
	jp hmmm
; A8F0h. Left half. Source X is C0h plus door_open, and the destination X is the origin.
slide_left:
	ld a,(door_open)
	add a,0c0h
	ld h,a
	ld l,0e5h
	ld b,000h
	call door_origin
	jr copy_strip
; A8FFh. Panel origin in DE. On the map that is the door. In the car it is (50h, 28h).
; Then adds B to X and 5 to Y.
door_origin:
	ld a,(door_x)
	ld d,a
	ld a,(door_y)
	ld e,a
	ld a,(in_car)
	or a
	jr z,shift_origin
	ld de,05028h
shift_origin:
	ld a,d
	add a,b
	ld d,a
	ld a,e
	add a,005h
	ld e,a
	ret
; A918h. Steps floor_idx by elev_dir and stores that list floor at elev_dest.
load_d2:
	call step_cc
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
step_cc:
	ld a,(elev_dir)
	or a
	ret z
	ld b,001h
	dec a
	ld a,(floor_idx)
	jr z,add_cc
	ld b,0ffh
add_cc:
	add a,b
	ld (floor_idx),a
	ret
; A945h. elev_slot clear returns. Otherwise it stores the looked-up byte at elev_floor.
load_cd:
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
; A95Dh. Copies an 8 by 8 block. elev_dir of 1 uses the high source.
copy_8:
	ld hl,0e8d0h
	ld de,07830h
	ld a,(elev_dir)
	dec a
	jr z,src_e0
	ld h,0e0h
	ld d,040h
src_e0:
	ld a,(elev_wait)
	rra
	rra
	jr nc,add_10
	ld bc,01000h
	add hl,bc
add_10:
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
; Byte 0 is the floor id. Byte 1 is passed to cells_50 in B.
; Bytes 2 and 3 are the exit pos_y and pos_x reset_pos stores.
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
	jr page_d
; ABA2h. Steps elev_shaft_frame, then draws that frame with C of 2.
elev_shaft_move:
	call elev_shaft_erase
	call elev_shaft_next
	ld a,(hl)
	ld c,002h
page_d:
	call page_8000_39
	call lines_50
	jp after_123_a000_07
; ABB4h. Draws three line pairs from the word at 8050h plus 8 times A.
lines_50:
	add a,a
	add a,a
	add a,a
	ld hl,bank_39_3a.lines_8050
	call add_hl_a
	push hl
	call word_hl
	ld b,018h
	call x_line
	ld b,02ch
	call y_line
	pop hl
	inc hl
	inc hl
	push hl
	call word_hl
	ld b,018h
	ld a,h
	sub b
	ld h,a
	call x_line
	ld b,02ch
	ld a,h
	add a,018h
	ld h,a
	call y_line
	pop hl
	inc hl
	inc hl
	push hl
	call word_hl
	ld b,020h
	call y_line
	pop hl
	inc hl
	inc hl
	call word_hl
	ld b,020h
; ABF7h. Draws a horizontal line on vram_page. B is the length.
y_line:
	ld a,(vram_page)
	push bc
	push hl
	call line_y
	jr pop_ln
; AC01h. Draws a vertical line on vram_page. B is the length.
x_line:
	ld a,(vram_page)
	push bc
	push hl
	call line_x
pop_ln:
	pop hl
	pop bc
	ret
; AC0Ch. Steps elev_shaft_frame up or down and wraps it through 0..5.
elev_shaft_next:
	ld hl,elev_shaft_frame
	ld a,(elev_step)
	cp 00fh
	jr c,lo_c1
	ld a,(hl)
	jr up_d1
lo_c1:
	ld a,(elev_dir)
	or a
	ret z
	dec a
	ld a,(hl)
	jr z,dn_d1
up_d1:
	inc a
	cp 006h
	jr c,st_d1
	xor a
st_d1:
	ld (hl),a
	ret
dn_d1:
	dec a
	cp 0ffh
	jr nz,st_d1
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
; AC38h. When edge_id is 0, runs the hit scans.
scan_41:
	ld a,(edge_id)
	or a
	ret nz
	call hit_ce
	call hit_46
	call hit_80
	call clr_cf
	call d8_4
	call mix_80
	call df_8
	call df_ce
	call df_d8
	call mines_touch
	call cc_ce
	call cc_d8
	call trash_pickups
	call gas_cloud_hits
	jp camo_mat_pick_up
; AC6Ah. Walks the 18h actors at CE00h.
hit_ce:
	ld a,(under_camo)
	or a
	jp nz,nz_8d
	ld a,(pager_index)
	cp 00fh
	jr nz,not_0f
	call ply_box
	ret nz
	jr ce_18
not_0f:
	call wide_0a
	ret nz
ce_18:
	ld ix,actors
	ld b,018h
nxt_ce:
	exx
	call box_ce
	exx
	jr nz,nxt_40
	call box_hit
	jr nc,nxt_40
	ld a,(ix+actor.kind)
	and 07fh
	ld c,a
	cp 018h
	jr z,nxt_40
	cp 016h
	jr z,k_16
	cp 00ah
	jr z,nxt_40
	sub 010h
	cp 002h
	jr c,k_10
	ld a,c
	cp 013h
	ld c,004h
	jr nz,set_c
	ld (ix+actor.state),002h
	ld c,00ch
set_c:
	xor a
	call hit_armor
	ld a,(ix+actor.kind)
	and 07fh
	cp 010h
	jr nc,nxt_40
	ld a,(phase)
	cp 002h
	jr nc,nxt_40
	ld a,(equipped_item)
	sub 00ah
	cp 002h
	push bc
	call nc,raise_alert_far_07
	pop bc
nxt_40:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz nxt_ce
	ret
k_16:
	ld a,(equipped_item)
	cp 021h
	jr nz,nxt_40
	ld a,(ix+actor.state)
	cp 003h
	jr nz,nxt_40
	ld a,(ix+child.talk_wait)
	and a
	jr nz,nxt_40
	ld a,001h
	ld (pigeon_held),a
	ld hl,story_flags+(story_pigeon_caught>>3)
	set 7-(story_pigeon_caught&7),(hl)
	ld hl,story_flags+(story_pigeon_loose>>3)
	res 7-(story_pigeon_loose&7),(hl)
	jr arm_3c
k_10:
	ld a,(ix+child.talk_wait)
	and a
	jr nz,nxt_40
arm_3c:
	ld a,001h
	ld (touch_talk_step),a
	push ix
	pop hl
	ld (touch_talk_actor),hl
	ld (ix+child.talk_wait),03ch
	ret
nz_8d:
	call ply_box
	ret nz
	ld ix,actors
	ld b,018h
nxt_28:
	exx
	call box_10
	exx
	jr nz,nxt_4d
	call box_hit
	jr nc,nxt_4d
	ld a,(ix+000h)
	and 07fh
	cp 016h
	jr z,nxt_4d
	cp 00ah
	jr z,nxt_4d
	sub 010h
	cp 002h
	jr c,nxt_4d
	ld c,004h
	xor a
	call hit_armor
nxt_4d:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz nxt_28
	ret
; AD57h. Walks the six slots at enemy_shots when under_camo and boss_debris_on are clear.
hit_46:
	ld a,(under_camo)
	or a
	ret nz
	ld a,(boss_debris_on)
	and a
	ret nz
	call ply_box
	ret nz
	ld ix,enemy_shots
	ld b,006h
nxt_6b:
	exx
	call kind_46
	exx
	jr nz,nxt_82
	call box_hit
	jr nc,nxt_82
	call boss_shot_damage
	ld a,001h
	call hit_armor
	call pop_c8
nxt_82:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz nxt_6b
	ret
; AD8Ch. Walks the six actors at shots against the actors at CE00h.
; An overlap clears the shots kind and calls ix_10, so the soldier is
; removed with his hits left as they were. The screen 09 handgun did
; that to the kind 1 actor at (4Dh, 68h): sfx_knockout, hits still 3.
hit_80:
	ld iy,shots
	exx
	ld b,006h
nxt_93:
	exx
	call box_iy
	jr nz,nxt_fd
	ld ix,actors
	ld b,018h
nxt_9f:
	ld a,(ix+000h)
	cp 014h
	jr z,k_14
	ld a,(iy+000h)
	cp 008h
	jr z,nxt_f4
k_14:
	exx
	call box_10
	exx
	jr nz,nxt_f4
	call box_hit
	jr nc,nxt_f4
	ld a,(iy+000h)
	cp 006h
	jr nz,not_6
	xor a
	ld (iy+000h),a
	ld (drawn_weapon),a
	call mark_db
	jr nxt_fd
not_6:
	ld a,(ix+000h)
	and 07fh
	sub 016h
	cp 002h
	jr c,nxt_f4
	xor a
	ld (iy+000h),a
	ld (drawn_weapon),a
	ld a,(ix+000h)
	and 07fh
	sub 010h
	cp 002h
	jr nc,do_ef
	ld c,010h
	xor a
	call hit_armor
do_ef:
	call ix_10
	jr nxt_fd
nxt_f4:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz nxt_9f
nxt_fd:
	ld de,00010h
	add iy,de
	exx
	djnz nxt_93
	exx
	ret
; AE07h. When remote_steered is set, clears kind 6 of the actors at shots.
clr_cf:
	ld a,(remote_steered)
	or a
	ret z
	call ply_box
	ret nz
	ld iy,shots
	ld b,006h
nxt_16:
	exx
	call box_iy
	exx
	jr nz,nxt_33
	call box_hit
	jr nc,nxt_33
	ld a,(iy+000h)
	cp 006h
	jr nz,nxt_33
	xor a
	ld (iy+000h),a
	ld (drawn_weapon),a
	call mark_db
nxt_33:
	exx
	ld de,00010h
	add iy,de
	exx
	djnz nxt_16
	ret
; AE3Dh. Calls place_mark_de_07 with cell0, cell1, and the IY pair.
mark_db:
	push de
	push bc
	push hl
	ld a,(cell0)
	ld e,a
	ld a,(cell1)
	ld d,a
	ld c,080h
	ld l,(iy+003h)
	ld h,(iy+005h)
	call place_mark_de_07
	pop hl
	pop bc
	pop de
	ret
; AE57h. Walks the four actors at bosses and skips kind 9.
d8_4:
	call ply_box
	ret nz
	ld ix,bosses
	ld b,004h
nxt_61:
	exx
	call boss_box
	exx
	jr nz,nxt_7a
	ld a,(ix+000h)
	cp 009h
	jr z,nxt_7a
	call box_hit
	jr nc,nxt_7a
	ld c,004h
	xor a
	call hit_armor
nxt_7a:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz nxt_61
	ret
; AE84h. Walks the actors at shots against the actors at bosses.
mix_80:
	ld iy,shots
	exx
	ld b,006h
nxt_8b:
	exx
	call box_iy
	jr nz,nxt_c7
	ld ix,bosses
	ld b,020h
nxt_97:
	exx
	call cell_3
	exx
	jr nz,nxt_be
	call box_hit
	jr nc,nxt_be
	ld a,(iy+000h)
	ld c,a
	xor a
	ld (iy+000h),a
	ld (drawn_weapon),a
	ld a,c
	cp 006h
	jr nz,not_06
	call mark_db
	jr nxt_be
not_06:
	call boss_hurt_by_shot
	call boss_hurt_saved
nxt_be:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz nxt_97
nxt_c7:
	ld de,00010h
	add iy,de
	exx
	djnz nxt_8b
	exx
	ret
; AED1h. Walks CE00h when the direction box returns Z.
ce_70:
	call off_dir
	ret nz
	ld ix,actors
	ld b,018h
nxt_db:
	exx
	call box_10
	exx
	jr nz,nxt_03
	call box_hit
	jr nc,nxt_03
	ld a,(ix+000h)
	and 07fh
	cp 00ah
	jr z,nxt_03
	cp 010h
	jr c,do_00
	sub 010h
	cp 002h
	jr nc,nxt_03
	ld c,004h
	xor a
	call hit_armor
do_00:
	call dec_10
nxt_03:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz nxt_db
	ret
; AF0Dh. Walks bosses when the direction box returns Z, and skips kind 0Ah.
d8_70:
	call off_dir
	ret nz
	ld ix,bosses
	ld b,004h
nxt_17:
	ld a,(ix+000h)
	cp 00ah
	jr z,nxt_2f
	exx
	call cell_3
	exx
	jr nz,nxt_2f
	call box_hit
	jr nc,nxt_2f
	ld c,001h
	call boss_hurt_saved
nxt_2f:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz nxt_17
	ret
; AF39h. Pager 12h walks the four actors at bosses when the flame_mode box returns Z.
pg_12:
	ld a,(pager_index)
	cp 012h
	ret nz
	call flame_box
	ret nz
	ld ix,bosses
	ld b,004h
nxt_49:
	exx
	call cell_3
	exx
	jr nz,nxt_5a
	call box_hit
	jr nc,nxt_5a
	ld c,006h
	call boss_hurt_saved
nxt_5a:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz nxt_49
	ret
; AF64h. Walks the eight marks at marks when the player box returns Z.
df_8:
	call add_43
	ret nz
	ld iy,marks
	ld b,008h
nxt_6e:
	exx
	call cell_iy
	exx
	jr nz,nxt_80
	call box_hit
	jr nc,nxt_80
	ld c,012h
	xor a
	call hit_armor
nxt_80:
	exx
	ld de,00008h
	add iy,de
	exx
	djnz nxt_6e
	ret
; AF8Ah. Walks the marks at marks against the actors at CE00h.
df_ce:
	ld iy,marks
	exx
	ld b,008h
nxt_91:
	exx
	call nz_iy
	jr nz,nxt_ed
	ld ix,actors
	ld b,018h
nxt_9d:
	exx
	call iy_de
	exx
	jr nz,nxt_e4
	ld a,(pager_index)
	cp 00ch
	jr nz,not_0c
	ld a,(ix+00ah)
	cp 003h
	jr nz,not_0c
	ld a,(ix+00bh)
	cp 006h
	jr nz,not_0c
	ld a,(screen_id)
	cp 003h
	jr nz,nxt_e4
not_0c:
	call box_hit
	jr nc,nxt_e4
	ld a,(ix+000h)
	and 07fh
	sub 016h
	cp 002h
	jr c,nxt_e4
	ld a,(ix+000h)
	and 07fh
	sub 010h
	cp 002h
	jr nc,do_e1
	ld c,010h
	xor a
	call hit_armor
do_e1:
	call ix_10
nxt_e4:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz nxt_9d
nxt_ed:
	ld de,00008h
	add iy,de
	exx
	djnz nxt_91
	exx
	ret
; AFF7h. Walks the marks at marks against the actors at bosses.
df_d8:
	ld iy,marks
	exx
	ld b,008h
nxt_fe:
	exx
	call nz_iy
	jr nz,nxt_2d
	ld ix,bosses
	ld b,004h
nxt_0a:
	exx
	call iy_d8
	exx
	jr nz,nxt_24
	call box_hit
	jr nc,nxt_24
	ld a,(ix+007h)
	ld c,003h
	and 080h
	jr nz,c_03
	ld c,006h
c_03:
	call boss_hurt_saved
nxt_24:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz nxt_0a
nxt_2d:
	ld de,00008h
	add iy,de
	exx
	djnz nxt_fe
	exx
	ret
; B037h. The mines Snake touches. Crouching or crawling he picks one up. Standing on it
; sets it off.
mines_touch:
	ld a,(glider_on)
	or a
	ret nz
	call add_43
	ret nz
	ld iy,mines
	ld b,030h
nxt_46:
	exx
	call gfx_iy
	exx
	jr nz,nxt_60
	call box_hit
	jr nc,nxt_60
	ld a,(player_state)
	cp 002h
	jr z,mine_pick_up
	cp 00bh
	jr z,mine_pick_up
	call clear_iy
nxt_60:
	exx
	ld de,00008h
	add iy,de
	exx
	djnz nxt_46
	ret
; One more mine.
mine_pick_up:
	call drop_iy
	xor a
	ld (iy+000h),a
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
; B085h. Walks the 30h slots at CC80h against the actors at CE00h.
cc_ce:
	ld iy,mines
	exx
	ld b,030h
nxt_8c:
	exx
	call nz_cc
	jr nz,step_db
	ld ix,actors
	ld b,018h
nxt_98:
	ld a,(iy+000h)
	cp 001h
	jr z,k_01
	cp 004h
	jr z,k_01
	cp (ix+guard.place)
	jr z,nxt_d2
k_01:
	ld a,(ix+actor.cell0)
	cp (iy+004h)
	jr nz,nxt_d2
y_eq:
	ld a,(ix+actor.cell1)
	cp (iy+005h)
	jr nz,nxt_d2
	exx
	call box_14
	exx
	jr nz,nxt_d2
	call box_hit
	jr nc,nxt_d2
	ld a,(ix+actor.kind)
	and 07fh
	sub 016h
	cp 002h
	jr c,nxt_d2
	call clear_iy
nxt_d2:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz nxt_98
step_db:
	ld de,00008h
	add iy,de
	exx
	djnz nxt_8c
	exx
	ret
; B0E5h. Walks 10h slots at CC80h against the actors at bosses.
cc_d8:
	ld iy,mines
	exx
	ld b,010h
nxt_ec:
	exx
	call nz_cc
	jr nz,nxt_3f
	ld ix,bosses
	ld b,004h
nxt_f8:
	exx
	call iy_3
	exx
	jr nz,nxt_36
	ld a,(iy+000h)
	cp 001h
	jr z,k_04
	cp 004h
	jr z,k_04
	cp 002h
	jr z,nxt_36
	ld a,(ix+000h)
	cp 00bh
	jr nz,nxt_36
	jr do_11
k_04:
	ld a,(ix+000h)
	cp 00bh
	jr z,nxt_36
do_11:
	ld a,(ix+00ah)
	cp (iy+004h)
	jr nz,nxt_36
	ld a,(ix+00bh)
	cp (iy+005h)
	jr nz,nxt_36
	call box_hit
	jr nc,nxt_36
	call clear_iy
nxt_36:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz nxt_f8
nxt_3f:
	ld de,00008h
	add iy,de
	exx
	djnz nxt_ec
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
	cp 004h
	ret z
	call ply_box
	ret nz
	exx
	call gas_cloud_box
	exx
	ret nz
	call box_hit
	ret nc
	ld c,010h
	xor a
	jp hit_armor
; B170h. Walks CE00h when alt_guard_sprites is clear. Kinds below 13h are the hits.
gas_cloud_hit_actors:
	ld a,(alt_guard_sprites)
	or a
	ret nz
	call gas_cloud_box
	ld ix,actors
	ld b,018h
nxt_7e:
	exx
	call box_10
	exx
	jr nz,nxt_a7
	call box_hit
	jr nc,nxt_a7
	ld a,(ix+000h)
	and 07fh
	cp 013h
	jr nc,nxt_a7
	ld a,(ix+000h)
	and 07fh
	sub 010h
	cp 002h
	jr nc,do_a4
	ld c,006h
	xor a
	call hit_armor
do_a4:
	call ix_10
nxt_a7:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz nxt_7e
	ret
gas_cloud_hit_bosses:
	call gas_cloud_box
	ld ix,bosses
	ld b,004h
nxt_ba:
	exx
	call cell_3
	exx
	jr nz,nxt_d6
	ld a,(ix+000h)
	cp 008h
	jr z,do_cc
	cp 005h
	jr nz,nxt_d6
do_cc:
	call box_hit
	jr nc,nxt_d6
	ld c,003h
	call boss_hurt_saved
nxt_d6:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz nxt_ba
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
	call lim_c0
	ret nz
	ld a,(player_state)
	cp 00bh
	ret z
	cp 002h
	jr nz,not_02
	ld a,(dir)
	cp 003h
	ret c
not_02:
	call add_43
	ret nz
	exx
	call camo_mat_box
	exx
	ret nz
	call box_hit
	ret nc
	call sfx_pickup
	call from_ee_07
	ld a,009h
	jp weapon_put_back_07
; B23Ah. Compares camo_mat with the limit from in_car, near_id, and gfx_id.
lim_c0:
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,camo_mat_here
	dec b
	ld a,(near_id)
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
	call add_43
	ret nz
	ld ix,actors
	ld b,018h
nxt_67:
	exx
	call box_10
	exx
	jr nz,nxt_90
	ld a,(ix+000h)
	and 07fh
	cp 018h
	jr nz,nxt_90
	call box_hit
	jr nc,nxt_90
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
nxt_90:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz nxt_67
	ret
; So does the piece of refuse in the B2 refuse room, before it goes into the pit.
trash_touch:
	ld a,(trash_on)
	or a
	ret z
	call add_43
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
; B2C0h. A random supply from tab_r. After three rations in this zone only the first
; eight entries, which have none.
bag_supply:
	ld l,00fh
	ld a,(bag_rations)
	cp 003h
	jr c,use_l
	ld l,007h
use_l:
	ld a,r
	and l
	ld hl,tab_r
	call add_hl_a
	ld a,(hl)
	push af
	cp 031h
	jr nc,pop_r
	ld a,(bag_rations)
	cp 003h
	jr nc,pop_r
	inc a
	ld (bag_rations),a
pop_r:
	pop af
	jp id_lim_07
tab_r:
	defb 032h,037h,033h,034h,035h,03bh,035h,036h
	defb 02eh,02eh,038h,03ah,02fh,039h,02fh,030h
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
	call ply_box
	ret nz
	ld ix,metal_gear_shots
	ld b,002h
nxt_13:
	exx
	call alive_4
	exx
	jr nz,nxt_2e
	call box_hit
	jr nc,nxt_2e
	ld c,018h
	xor a
	call do_dc
	push hl
	push de
	push bc
	call out_3_skip_07
	pop bc
	pop de
	pop hl
nxt_2e:
	exx
	ld de,00010h
	add ix,de
step_2:
	exx
	djnz nxt_13
	ret
; B338h. Screen 2 and the kind 9 actor at bosses+020h arm jolt_on.
scr_02:
	ld a,(screen_id)
	cp 002h
	ret nz
	ld ix,bosses+020h
	ld a,(ix+000h)
	cp 009h
	ret nz
	ld a,(ix+00dh)
	sub 008h
	cp 004h
	ret nc
	call ply_box
	exx
	call off_0d
	exx
	call box_hit
	ret nc
	ld c,004h
	call hit_no_armor
	ld a,(jolt_on)
	or a
	ret nz
	ld a,001h
	ld (jolt_on),a
	ld a,009h
	ld (jolt_left),a
	ret
; B371h. Stores 0 at armor_helps and joins the hit call.
hit_no_armor:
	xor a
	ld (armor_helps),a
	jr do_dc
; B377h. Stores A at armor_helps unless edge_id or busy is set.
hit_armor:
	ld (armor_helps),a
	ld a,(edge_id)
	and a
	ret nz
	ld a,(busy)
	or a
	ret nz
	ld a,(ix+000h)
	and 07fh
	cp 014h
	jp z,die_begin_07
	cp 012h
	jp z,die_begin_07
; B393h. Calls the gate, draw_bar_07, and hurt_flash_start_07, then plays sfx_hurt.
do_dc:
	push hl
	push de
	push bc
	call gate_3d
	call draw_bar_07
	call hurt_flash_start_07
	pop bc
	pop de
	pop hl
	jp sfx_hurt
; B3A5h. Returns when hurt_flash is set or player_state is 14h.
gate_3d:
	ld a,(hurt_flash)
	or a
	ret nz
	ld a,(player_state)
	cp 014h
	ret z
	ld a,(armor_helps)
	or a
	jr z,no_3d
	ld a,(equipped_item)
	cp 005h
	jr nz,no_3d
	ld a,c
	rra
	and 07fh
	ld c,a
no_3d:
	ld hl,player_health
	ld a,(hl)
	sub c
	jr z,clr_hl
	jr c,clr_hl
	ld (hl),a
	ret
clr_hl:
	ld (hl),000h
	call call_heal_auto_07
	ld a,(player_health)
	or a
	jp z,die_begin_07
	ret
; B3DAh. Counts hits down and pops the saved registers.
dec_10:
	push hl
	push de
	push bc
	call step_10
	jp pop_3
; B3E3h. Counts hits down when it is not FFh. sfx_hit each step.
; hits reaching 0 removes the actor, which plays sfx_knockout.
step_10:
	ld a,(ix+actor.hits)
	cp 0ffh
	ret z
	call sfx_hit
	ld (ix+guard.shake),004h
	dec (ix+actor.hits)
	jr z,hit_0
	jp snap_8_far_07
hit_0:
	call guard_drop
	call clear_k3_07
	jp phase_tick_07
; B401h. A killed guard may leave a pin where he stood. Not in an alert, and only kinds
; below 0Ah. guard_drop_odds is compared with tick*4: about 3 in 10 at rank 0, 1 in 10
; at rank 6. The low nibble of tick then picks the B1, B2 or B3 ration or ammo, four
; values each. Ammo needs a gun.
guard_drop:
	ld a,(phase)
	and a
	ret nz
	ld a,(ix+000h)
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
; B44Eh. Calls box_out_07 and pops the saved registers.
pop_c8:
	push hl
	push de
	push bc
	call box_out_07
	jr pop_3
; B456h. Returns when hits is FFh, then calls clear_k3_07 and 07AE0h.
; hit_80 takes this for a bullet, so the actor is removed without the
; sfx_hit count step_10 uses.
ix_10:
	ld a,(ix+actor.hits)
	cp 0ffh
	ret z
	push hl
	push de
	push bc
	call clear_k3_07
	call phase_tick_07
pop_3:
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
	jr pop_3
; B471h. Takes C off his hits. If some are left, he flashes for four frames a point, 0Ah
; at least, and nothing hits him until then. Grey Fox jumps up 3.
boss_hurt:
	push bc
	call night_sight_hurt
	pop bc
	ld a,(ix+actor.hits)
	sub c
	jr nc,st_10
	xor a
st_10:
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
	jr nc,cap_a
	ld a,00ah
cap_a:
	ld (ix+boss.flash),a
	ld a,(ix+actor.kind)
	cp 009h
	ret nz
	ld (ix+boss.draw_dy),0fdh
	ret
; B4A3h. Song 48h with many hits left, 4Eh with few: below 18h for Red Blaster,
; Pettrovich and Big Boss, below 8 for the others. Only bosses come here. A guard's hit
; is step_10 and sfx_hit.
boss_hurt_sound:
	ld a,(ix+actor.kind)
	ld c,018h
	cp 006h
	jr z,c_18
	cp 00ah
	jr z,c_18
	cp 008h
	jr z,c_18
	ld c,008h
c_18:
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
clr_46:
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
; B52Ch. C is the byte at boss_hurt_by_shot_tab plus the kind in C.
boss_hurt_by_shot:
	ld a,c
	ld hl,boss_hurt_by_shot_tab
	call add_hl_a
	ld c,(hl)
boss_hurt_by_shot_tab:
	ret
	defb 002h,002h,004h,000h,004h,004h,000h,000h
; B53Dh. C is 0Ah when ultrabox_step is set, 10h for kind 0Ah at bosses+040h, otherwise the kind byte.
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
	ld hl,tab_5a
	call add_hl_a
	ld c,(hl)
tab_5a:
	ret
	defb 000h,000h,012h,006h,006h,006h,018h,00ah
; B563h. Clears the IY slot through erase_mine_07.
clear_iy:
	push hl
	push de
	push bc
	push iy
	pop hl
	call erase_mine_07
	xor a
	ld (iy+000h),a
	ld (drawn_weapon),a
	ld a,c
	ld e,(iy+004h)
	ld d,(iy+005h)
	ld c,001h
	ld a,(iy+002h)
	sub 004h
	jr nc,y_ge
	xor a
y_ge:
	and 0feh
	cp 0b0h
	jr c,cap_b0
	ld a,0b0h
cap_b0:
	ld l,a
	ld a,(iy+003h)
	sub 004h
	jr nc,x_ge
	xor a
x_ge:
	and 0feh
	cp 0b0h
	jr c,cap_x
	ld a,0b0h
cap_x:
	ld h,a
	call place_mark_de_07
pop_iy:
	jp pop_3
; B5A4h. Clears the IY slot and pops the saved registers.
drop_iy:
	push hl
	push de
	push bc
	push iy
	pop hl
	call erase_mine_07
	jr pop_iy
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
	jr nc,abs_h
	neg
abs_h:
	cp c
	ret nc
	exx
	ld a,l
	exx
	sub l
	jr c,abs_l
	exx
	cp e
	exx
	ret
abs_l:
	neg
	cp e
	ret
; B5CCh. Returns Z with the player box in HL and DE.
; hidden set returns NZ, unless under_camo is set.
ply_box:
	ld a,(pager_index)
	cp 00ah
	jr nz,not_0a
	ld a,(screen_id)
	cp 00bh
	jr z,do_f2
	cp 00ch
	jr z,do_f2
	cp 010h
	jr z,do_f2
	cp 011h
	jr z,do_f2
not_0a:
	ld a,(under_camo)
	or a
	jr nz,do_f2
	ld a,(hidden)
	or a
	jr nz,ret_nz
do_f2:
	call de_op
	ld a,(under_camo)
	or a
	jr z,add_l
	xor a
	ret
add_l:
	push af
	ld a,(pose_dy)
	add a,l
	ld l,a
	call cb_28
	pop af
	ret
; B608h. expose_side of 1 copies expose to E. Any other set value shifts L.
cb_28:
	ld a,(expose_side)
	or a
	ret z
	dec a
	jr z,e_29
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
e_29:
	ld a,(expose)
	ld e,a
	ret
; B624h. op_id below 0Ch picks the player size.
de_op:
	ld a,(op_id)
	cp 00ch
	jr nc,ret_nz
	call dispatch_a
	defw de_1c,de_1c,de_06,de_1c,de_14,de_1c
	defw de_1c,de_14,de_1c,de_1c,de_1c,de_10
ret_nz:
	or 001h
	ret
; B649h. HL is the position and DE is 061Ch.
de_1c:
	call hl_pos
	ld de,0061ch
	ret
; B650h. DE is 0E06h, or 080Dh when dir is below 3.
de_06:
	call hl_pos
	ld de,00e06h
	ld a,(dir)
	cp 003h
	jr nc,clr_a
	ld de,0080dh
clr_a:
	xor a
	ret
; B662h. HL is the position and DE is 0614h.
de_14:
	call hl_pos
	ld de,00614h
	ret
; B669h. HL is the position and DE is 0810h.
de_10:
	call hl_pos
	ld de,00810h
	ret
; B670h. Pager 0Ah screens 0Bh, 0Ch, 10h, and 11h skip the hidden test.
wide_0a:
	ld a,(pager_index)
	cp 00ah
	jr nz,chk_32
	ld a,(screen_id)
	cp 00bh
	jr z,do_90
	cp 00ch
	jr z,do_90
	cp 010h
	jr z,do_90
	cp 011h
	jr z,do_90
chk_32:
	ld a,(hidden)
	or a
	jr nz,ret_nz
do_90:
	call de_op2
	push af
	ld a,(pose_dy)
	add a,l
	ld l,a
	pop af
	ret
; B69Bh. op_id below 0Ch picks the second size.
de_op2:
	ld a,(op_id)
	cp 00ch
	jr nc,ret_nz
	call dispatch_a
	defw de_08,de_08,de_06,de_08,de_14,de_08
	defw de_08,de_14,de_08,de_08,de_08,de_10
; B6BDh. L is pos_y minus 0Ch and DE is 0508h.
de_08:
	ld a,(pos_y)
	sub 00ch
	ld l,a
	ld a,(pos_x)
	ld h,a
	ld de,00508h
	xor a
	ret
; B6CCh. hidden set returns NZ. Otherwise takes that size and adds pose_dy to L.
add_43:
	ld a,(hidden)
	or a
	jp nz,ret_nz
	call de_op3
	push af
	ld a,(pose_dy)
	add a,l
	ld l,a
	pop af
	ret
; B6DEh. op_id below 0Ch picks the third size.
de_op3:
	ld a,(op_id)
	cp 00ch
	jp nc,ret_nz
	call dispatch_a
	defw de_04,de_04,de_06,de_04,de_04,de_04
	defw de_04,de_04,de_04,de_04,de_04,de_88
; B701h. HL is the position and DE is 0604h.
de_04:
	call hl_pos
	ld de,00604h
	ret
; B708h. HL is the position and DE is 0808h.
de_88:
	call hl_pos
	ld de,00808h
	ret
; B70Fh. dir picks a word at off_72 and adds it to the position. DE starts at 0204h.
off_dir:
	ld de,00204h
	ld a,(dir)
	dec a
	ld hl,off_72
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
off_72:
	defw 000e0h,00000h,0f6e4h,00ae4h
; B734h. The IY kind picks the box.
box_iy:
	ld a,(iy+000h)
	call dispatch_a
	defw ret_nz,box_02,box_02,ret_nz,ret_nz,ret_nz
	defw box_0b,ret_nz,ret_nz,box_02
; B74Eh. L is IY byte 3 plus 2 and H is byte 5 plus 1. DE is 0102h.
box_02:
	ld a,(iy+003h)
	add a,002h
	ld l,a
	ld a,(iy+005h)
	inc a
	ld h,a
	ld de,00102h
	xor a
	ret
; B75Eh. IY byte 0Bh below 2 uses DE of 0310h. Otherwise DE is 0806h.
box_0b:
	ld a,(iy+00bh)
	cp 002h
	jr c,tall_b
	ld de,00806h
	ld a,(iy+003h)
	add a,006h
	ld l,a
	ld a,(iy+005h)
	add a,008h
	ld h,a
	xor a
	ret
tall_b:
	ld de,00310h
	ld a,(iy+003h)
	add a,010h
	ld l,a
	ld a,(iy+005h)
	add a,003h
	ld h,a
	xor a
	ret
; B787h. A set IY kind builds HL from bytes 2 and 3. DE is 1830h.
nz_iy:
	ld a,(iy+000h)
	or a
	jp z,ret_nz
	jr wide_30
; B790h. Also requires cell0 and cell1 to match IY bytes 4 and 5.
cell_iy:
	ld a,(iy+000h)
	or a
	jp z,ret_nz
	ld a,(cell0)
	cp (iy+004h)
	ret nz
	ld a,(cell1)
	cp (iy+005h)
	ret nz
wide_30:
	ld a,(iy+002h)
	add a,020h
	ld l,a
	ld a,(iy+003h)
	add a,008h
	ld h,a
	ld de,01830h
	xor a
	ret
; B7B6h. A set IY kind builds the box with DE of 060Ch.
nz_cc:
	ld a,(iy+000h)
	or a
	jp z,ret_nz
	jr box_0c
; B7BFh. The kind must match the gfx_id limit, and the cells must match.
gfx_iy:
	ld a,(iy+000h)
	ld e,a
	or a
	jp z,ret_nz
	ld d,004h
	ld a,(gfx_id)
	or a
	jr nz,cmp_d
	dec d
	ld a,(car_phase)
	and a
	jr nz,cmp_d
	dec d
	ld a,(near_id)
	ld d,002h
	and a
	jr nz,cmp_d
	dec d
cmp_d:
	ld a,e
	cp d
	jp nz,ret_nz
	ld de,(cell0)
	ld a,e
	cp (iy+004h)
	ret nz
	ld a,d
	cp (iy+005h)
	ret nz
box_0c:
	ld a,(iy+002h)
	add a,00ah
	ld l,a
	ld a,(iy+003h)
	add a,004h
	ld h,a
	ld de,0060ch
	xor a
	ret
; B804h. The mat as something to walk into, tested against the box, when it lies in the
; place and the cell Snake is in.
camo_mat_box:
	ld ix,camo_mat
	ld a,(ix+000h)
	or a
	jp z,ret_nz
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,cmp_b
	dec b
	ld a,(in_car)
	or a
	jr nz,cmp_b
	dec b
	ld a,(near_id)
	or a
	jr nz,cmp_b
	dec b
cmp_b:
	ld a,b
	cp (ix+000h)
	ret nz
	ld a,(cell0)
	cp (ix+004h)
	ret nz
	ld a,(cell1)
	cp (ix+005h)
	ret nz
	ld a,(ix+002h)
	add a,020h
	ld l,a
	ld a,(ix+003h)
	add a,008h
	ld h,a
	ld de,00820h
	xor a
	ret
; B84Ah. flame_mode set and flame_len at least 4. dir picks the box.
flame_box:
	ld a,(flame_mode)
	or a
	jp z,ret_nz
	ld a,(flame_len)
	cp 004h
	jp c,ret_nz
	ld a,(dir)
	dec a
	add a,a
	add a,a
	ld hl,tab_79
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
add_h:
	ld a,(pos_x)
	add a,h
	ld h,a
	xor a
	ret
tab_79:
	defb 040h,004h,0e0h,000h,040h,004h,030h,0feh
	defb 010h,020h,0eah,0d8h,010h,020h,0eah,028h
; B889h. The box of the gas, for the wind it blows in. NZ when there is none.
gas_cloud_box:
	ld a,(gas_cloud_on)
	or a
	jp z,ret_nz
	ld a,(wind_dir)
	or a
	jp z,ret_nz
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
hl_pos:
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	xor a
ret_0:
	ret
; B8C5h. Builds the CE00h box from the kind table.
box_ce:
	ld de,(cell0)
	ld a,(ix+000h)
	and 07fh
	cp 010h
	ld hl,t_95
	jr nc,use_t
	ld a,(ix+001h)
	sub 008h
	cp 002h
	jp c,ret_1
	ld hl,t_92
	jr use_t
; B8E4h. DE comes from IY bytes 4 and 5, then the CE00h box.
iy_de:
	ld d,(iy+005h)
	ld e,(iy+004h)
	jr de_iy
; B8ECh. The same box, and kind 14h uses the other table.
box_14:
	ld d,(iy+005h)
	ld e,(iy+004h)
	ld a,(ix+000h)
	and 07fh
	cp 014h
	ld hl,t_bf
	jr z,use_t
	cp 010h
	ld hl,t_d1
	jr nc,use_t
	ld hl,t_ce
	jr use_t
; B90Ah. Kinds at least 10h use the second table.
box_10:
	ld de,(cell0)
de_iy:
	ld a,(ix+000h)
	and 07fh
	cp 010h
	ld hl,t_b3
	jr nc,use_t
	ld hl,t_b0
use_t:
	ld a,(ix+000h)
	and 07fh
	ld c,a
	and a
	jr z,ret_1
	cp 008h
	jr nz,not_08
	ld a,(natasha_away)
	and a
	jr nz,ret_1
not_08:
	call page_6000_0c
	push de
	call bank_0c.try_80
	pop de
	call after_123_a000_07
	jr c,ret_1
	ld a,e
	cp (ix+00ah)
	jr nz,ret_1
	ld a,d
	cp (ix+00bh)
	jr nz,ret_1
	ld a,(ix+000h)
	and 07fh
	ld c,a
	cp 013h
	jr nz,k_13
	ld a,(ix+001h)
	cp 002h
	jr nc,ret_1
k_13:
	ld a,c
	sub 010h
	jr c,add_3
	ld c,a
	add a,a
	add a,c
	call add_hl_a
add_3:
	ld a,(hl)
	and a
	jr z,ret_1
	ld e,a
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	add a,(ix+003h)
	ld l,a
	ld h,(ix+005h)
	xor a
	ret
ret_1:
	or 001h
	ret
; B97Ah. The box of a boss for Snake's screen. NZ when there is none: he cannot be hit
; now, he is on another screen, or he is Predator unseen or in his pose.
boss_box:
	ld de,(cell0)
	ld a,(ix+actor.kind)
	sub 003h
	jr c,ret_1
	cp 007h
	ld hl,t_92
	jr nz,have_t
	ld hl,t_95
	jr have_t
; B991h. DE comes from IY bytes 4 and 5, then that bosses box.
iy_d8:
	ld d,(iy+005h)
	ld e,(iy+004h)
	jr join_d
; B999h. The bosses box from the IY cells, for a set kind.
iy_3:
	ld d,(iy+005h)
	ld e,(iy+004h)
	ld a,(ix+actor.kind)
	and a
	jr z,ret_1
	cp 003h
	jr c,ret_1
	cp 007h
	ld hl,t_ce
	jr nz,have_t
	ld hl,t_d1
	jr have_t
; B9B5h. The cell box for kinds 3 through 6.
cell_3:
	ld de,(cell0)
join_d:
	ld a,(ix+actor.kind)
	cp 003h
	jr c,ret_1
	cp 007h
	ld hl,t_b0
	jr nz,have_t
	ld hl,t_b3
have_t:
	ld a,(ix+boss.can_hit)
	and a
	jr z,ret_1
	ld a,(gfx_id)
	and a
	jr z,xy_eq
	ld a,(ix+boss.room)
	cp 029h
	jr nz,ret_1
xy_eq:
	ld a,e
	cp (ix+actor.cell0)
	jr nz,ret_1
	ld a,d
	cp (ix+actor.cell1)
	jr nz,ret_1
	ld a,(ix+actor.kind)
	cp 007h
	jr nz,k_07
	ld a,(ix+predator.unseen)
	and a
	jp nz,ret_1
	ld a,(ix+actor.frame)
	cp 008h
	jp z,ret_1
k_07:
	ld a,(ix+actor.kind)
	cp 00bh
	jr z,take_d
	ld a,(car_phase)
	and a
	jp nz,ret_1
take_d:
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
; BA1Dh. The metal_gear_shots kind is set and its state is below 3.
alive_4:
	ld a,(ix+000h)
	and a
	jp z,ret_1
	ld a,(ix+001h)
	cp 003h
	jp nc,ret_1
	ld a,(ix+00fh)
	cp 003h
	jr c,idx_3
	sub 003h
idx_3:
	ld hl,t_04
	jr add_4
; BA3Ah. The enemy_shots kind is at least 3.
kind_46:
	ld a,(ix+000h)
	and a
	jp z,ret_1
	cp 003h
	jp c,ret_1
	jr z,st_3
	sub 004h
	ld hl,t_ec
add_4:
	add a,a
	add a,a
	call add_hl_a
load_4:
	ld a,(hl)
	ld e,a
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	add a,(ix+003h)
	ld c,a
	inc hl
	ld a,(hl)
	add a,(ix+005h)
	ld h,a
	ld l,c
	xor a
	ret
st_3:
	ld a,(ix+001h)
	and a
	jp z,ret_1
	ld hl,t_00
	jr load_4
; BA71h. Adds the word for byte 0Dh minus 8. DE is 0204h.
off_0d:
	ld a,(ix+00dh)
	sub 008h
	ld hl,w_0d
	call lookup_word
	ld a,(ix+005h)
	add a,h
	ld h,a
	ld a,(ix+003h)
	add a,l
	ld l,a
	ld de,00204h
	ret
w_0d:
	defb 0e2h,000h,0f2h,000h,0eeh,0f5h,0eeh,00ah
t_92:
	defb 008h,005h,0f4h
t_95:
	defb 006h,005h,0fbh,006h,005h,0fbh,006h,005h
	defb 0fbh,006h,005h,0fbh,020h,014h,010h,000h
	defb 000h,000h,006h,005h,0fbh,000h,000h,000h
	defb 006h,005h,0fbh
t_b0:
	defb 01ch,005h,0fch
t_b3:
	defb 018h,005h,0feh,018h,005h,0feh,00eh,005h
	defb 0feh,00eh,005h,0feh
t_bf:
	defb 030h,018h,018h,000h,000h,000h,018h,005h
	defb 0feh,000h,000h,000h,00eh,005h,0feh
t_ce:
	defb 004h,006h,000h
t_d1:
	defb 004h,005h,000h,004h,005h,000h,004h,005h
	defb 000h,004h,005h,000h,018h,010h,0f8h,000h
	defb 000h,000h,004h,005h,000h,000h,000h,000h
	defb 004h,005h,000h
t_ec:
	defb 002h,001h,002h,001h,003h,003h,003h,001h
	defb 002h,001h,002h,001h,004h,002h,004h,001h
	defb 002h,001h,002h,001h
t_00:
	defb 010h,008h,010h,004h
t_04:
	defb 008h,002h,00ch,008h,008h,008h,00ch,008h
	defb 004h,004h,006h,008h
; BB10h. Tries each hit scan and returns carry on the first hit. gfx_id of 0 also tries the collapse slots.
scan_all:
	push ix
	call pin_4
	jr c,pop_ix
	call scan_00
	jr c,pop_ix
	call scan_80
	jr c,pop_ix
	call camo_mat_scan
	jr c,pop_ix
	call pg_0e
	jr c,pop_ix
	call open_c0
	jr c,pop_ix
	call try_38
	jr c,pop_ix
	call hits_door
	jr c,pop_ix
	call pg_134
	jr c,pop_ix
	call pg_04
	jr c,pop_ix
	ld a,(gfx_id)
	or a
	jr nz,no_76
	call scan_collapse
	jr c,pop_ix
no_76:
	call scan_df
pop_ix:
	pop ix
	ret
; BB55h. Walks the eight slots at CC00h and returns carry on a hit.
scan_00:
	ld ix,plastics
	ld b,008h
n_00:
	exx
	call hit_78
	exx
	jr nc,sk_00
	call box_hit
	ret c
sk_00:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz n_00
	or a
	ret
; BB71h. Walks the 30h slots at CC80h and returns carry on a hit.
scan_80:
	ld ix,mines
	ld b,030h
n_80:
	exx
	call hit_a1
	exx
	jr nc,sk_80
	call box_hit
	ret c
sk_80:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz n_80
	or a
	ret
; BB8Dh. Tests the mat against the box. Carry is a hit.
camo_mat_scan:
	ld ix,camo_mat
	ld b,001h
n_76:
	exx
	call hit_c8
	exx
	jr nc,sk_76
	call box_hit
	ret c
sk_76:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz n_76
	or a
	ret
; BBA9h. Walks the eight marks at marks and returns carry on a hit.
scan_df:
	ld ix,marks
	ld b,008h
n_df:
	exx
	call hit_df
	exx
	jr nc,sk_df
	call box_hit
	ret c
sk_df:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz n_df
	or a
	ret
; BBC5h. Walks the four pins at pins. Carry when one hits the box.
pin_4:
	ld ix,pins
	ld b,004h
n_pin:
	exx
	call hit_pin
	exx
	jr nc,sk_pin
	call box_hit
	ret c
sk_pin:
	exx
	ld de,00004h
	add ix,de
	exx
	djnz n_pin
	or a
	ret
; BBE1h. Walks the two collapse_slots. A zero first byte is empty.
scan_collapse:
	ld ix,collapse_slots
	ld b,002h
n_collapse:
	ld a,(ix+000h)
	or a
	jr z,sk_collapse
	exx
	call collapse_box
	exx
	jr nc,sk_collapse
	call box_hit
	ret c
sk_collapse:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz n_collapse
miss_e:
	or a
	ret
; BC03h. Pager 0Ah and screen 0Eh use DE of 2018h and HL of 6080h.
pg_0e:
	ld a,(pager_index)
	cp 00ah
	jr nz,miss_e
	ld a,(screen_id)
	cp 00eh
	jr nz,miss_e
	exx
	ld de,02018h
	ld hl,06080h
	exx
	jp box_hit
; BC1Ch. When in_car is set, DE is 1218h and HL is 6046h.
open_c0:
	ld a,(in_car)
	or a
	ret z
	exx
	ld de,01218h
	ld hl,06046h
	exx
	jp box_hit
; BC2Ch. When in_car is clear, a list hit goes to the box test.
try_38:
	ld a,(in_car)
	or a
	ret nz
	call hit_83
	ret nc
	jp box_hit
; BC38h. Walks the records at call_recs for pager_index. Carry on a match.
hit_83:
	exx
	push bc
	ld hl,call_recs
n_83:
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,nxt_83
	inc hl
	ld a,(hl)
	cp 0d0h
	jr z,nxt_83
	cp 0ffh
	jr nz,fe_83
	ld a,(gfx_id)
	cp 018h
	jr nz,nxt_83
	ld a,(screen_id)
	dec a
	jr nz,nxt_83
	jr got_83
fe_83:
	cp 0feh
	jr nz,id_83
	ld a,(gfx_id)
	cp 02eh
	jr nz,nxt_83
	jr got_83
id_83:
	ld a,(screen_id)
	cp (hl)
	jr nz,nxt_83
got_83:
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
nxt_83:
	pop hl
	ld de,00008h
	add hl,de
	ld a,(hl)
	cp 0ffh
	jr nz,n_83
	pop bc
	exx
	and a
	ret
; BC95h. Carry when the box hits one of the doors.
hits_door:
	ld ix,doors
	ld b,008h
hits_door_next:
	ld a,(ix+door.kind)
	or a
	jr z,hits_door_skip
	exx
	ld a,(ix+door.width)
	rra
	and 07fh
	ld d,a
	add a,(ix+door.pos_x)
	ld h,a
	call door_reach_y
	ld e,a
	add a,(ix+door.pos_y)
	ld l,a
	exx
	call box_hit
	ret c
hits_door_skip:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz hits_door_next
	and a
	ret
; BCC5h. The height of a door, 12h more for the narrow ones at the sides.
door_reach_y:
	ld a,(ix+door.width)
	cp 008h
	ld a,(ix+door.height)
	ret nz
	add a,012h
	ret
; BCD1h. Pager 13h and screen 4 try three boxes from tab_fc.
pg_134:
	ld a,(pager_index)
	cp 013h
	jr nz,miss_4
	ld a,(screen_id)
	cp 004h
	jr nz,miss_4
	ld b,003h
n_134:
	ld a,b
	exx
	dec a
	add a,a
	add a,a
	ld hl,tab_fc
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	call word_hl
	exx
	call box_hit
	ret c
	djnz n_134
miss_4:
	and a
	ret
tab_fc:
	defb 024h,012h,040h,0a2h,024h,010h,060h,050h,01ch,010h,0b8h,04ch
; BD08h. Pager 4 uses the screen list and returns carry on a hit.
pg_04:
	ld a,(pager_index)
	cp 004h
	jr nz,miss_4
	call list_sc
	jr nz,miss_4
n_04:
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
	call list_sc
	pop bc
	djnz n_04
	and a
	ret
; BD2Fh. Returns Z for screens 17h, 13h, 12h, 0Dh, and 0Eh, with the word list in HL'.
list_sc:
	ld b,002h
	exx
	ld hl,w_62
	exx
	ld a,(screen_id)
	cp 017h
	ret z
	exx
	ld hl,w_6c
	exx
	cp 013h
	ret z
	ld b,004h
	exx
	ld hl,w_66
	exx
	cp 012h
	ret z
	exx
	ld hl,w_5e
	exx
	cp 00dh
	ret z
	exx
	ld hl,w_70
	exx
	cp 00eh
	ret
w_5e:
	defw 04c38h,07438h
w_62:
	defw 04c98h,07498h
w_66:
	defw 04c58h,07458h,074c8h
w_6c:
	defw 04cc8h,08cc8h
w_70:
	defw 04c38h,08c38h,04c98h,08c98h
; BD78h. Carry when the cells match. HL adds 0Ch and 4 to bytes 2 and 3. DE is 0810h.
hit_78:
	ld a,(ix+000h)
	or a
	jr z,miss_c
	ld a,(cell0)
	cp (ix+004h)
	jr nz,miss_c
	ld a,(cell1)
	cp (ix+005h)
	jr nz,miss_c
	ld a,(ix+002h)
	add a,00ch
	ld l,a
	ld a,(ix+003h)
	add a,004h
	ld h,a
	ld de,00810h
	scf
	ret
miss_c:
	or a
	ret
; BDA1h. Carry when the cells match. HL adds 0Ch and 4 to bytes 2 and 3. DE is 0810h.
hit_a1:
	ld a,(ix+000h)
	or a
	jr z,miss_c
	ld a,(cell0)
	cp (ix+004h)
	jr nz,miss_c
	ld a,(cell1)
	cp (ix+005h)
	jr nz,miss_c
	ld a,(ix+002h)
	add a,00ch
	ld l,a
	ld a,(ix+003h)
	add a,004h
	ld h,a
	ld de,00810h
	scf
	ret
; BDC8h. Carry when the cells match. HL adds 22h and 9. DE is 0A23h.
hit_c8:
	ld a,(ix+000h)
	or a
	jr z,miss_c
	ld a,(cell0)
	cp (ix+004h)
	jr nz,miss_c
y_c8:
	ld a,(cell1)
	cp (ix+005h)
	jr nz,miss_c
	ld a,(ix+002h)
	add a,022h
	ld l,a
	ld a,(ix+003h)
	add a,009h
	ld h,a
	ld de,00a23h
	scf
	ret
; BDEFh. Carry when the cells match. HL adds 10h and 8. DE is 0A12h.
hit_df:
	ld a,(ix+000h)
	or a
	jr z,miss_c
	ld a,(cell0)
	cp (ix+004h)
	jr nz,miss_c
	ld a,(cell1)
	cp (ix+005h)
	jr nz,miss_c
	ld a,(ix+002h)
	add a,010h
	ld l,a
	ld a,(ix+003h)
	add a,008h
	ld h,a
	ld de,00a12h
	scf
	ret
; BE16h. Carry when byte 0 is set. HL adds 10h and 8 to bytes 1 and 2. DE is 0A12h.
hit_pin:
	ld a,(ix+000h)
	or a
	jr z,miss_c
	ld a,(ix+001h)
	add a,010h
	ld l,a
	ld a,(ix+002h)
	add a,008h
	ld h,a
	ld de,00a12h
	scf
	ret
; BE2Dh. The collapse box. Y plus 20h and X plus 10h, and DE is 1020h.
collapse_box:
	ld a,(ix+002h)
	add a,020h
	ld l,a
	ld a,(ix+003h)
	add a,010h
	ld h,a
	ld de,01020h
	scf
	ret
; BE3Eh. Returns with carry clear.
nc_ret:
	and a
	ret
; BE40h. Screen 8 clears matching actors at shots when bosses is kind 2, bosses+boss.can_hit is set, and bosses+actor.state is below 0Ah.
scr_8:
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
	call near_y
	call arm_16
	ld ix,shots
	ld b,006h
n_63:
	push bc
	ld a,(ix+000h)
	and a
	jr z,sk_63
	ld b,(ix+005h)
	ld c,(ix+003h)
	call pass_6
	jr nc,sk_63
	ld (ix+000h),000h
sk_63:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz n_63
	ret
; BE82h. Kinds below 3 and kind 6 take the distance test.
pass_6:
	ld a,(ix+000h)
	cp 006h
	jr z,dist_c
	cp 003h
	jr c,dist_c
	ret
; BE8Eh. B is pos_x minus 4 and C is pos_y. A hit jumps to 08DBDh.
near_y:
	ld a,(pos_x)
	sub 004h
	ld b,a
	ld a,(pos_y)
	ld c,a
	call dist_c
	ret nc
	jp die_begin_07
; BE9Fh. Measures bosses+actor.pos_y against C. Carry when B falls in the looked-up span.
dist_c:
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
	jr nc,hi_c
	ld hl,w_2c
	call lookup_word
; BEBAh. Carry when B minus L is below H.
cmp_bh:
	ld a,b
	sub l
	cp h
	ret
hi_c:
	sub 00ch
	add a,a
	add a,a
	ld hl,rec_4c
; BEC5h. Reads a 4-byte record into DE and HL, then compares B.
rec_4:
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
	call cmp_bh
	pop hl
	ret c
	jr cmp_bh
; BED8h. When bosses+boss.can_hit and marks are set and marks+mark.field_07 is clear, a hit plays song 48h and counts bosses+actor.hits down.
arm_16:
	ld a,(bosses+boss.can_hit)
	and a
	ret z
	ld a,(marks)
	and a
	ret z
	ld a,(marks+mark.field_07)
	and a
	ret nz
	ld hl,(marks+mark.origin_lo)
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
	ld hl,rec_44
	call rec_4
	pop bc
	ret nc
	call sfx_damage_low
	ld hl,bosses+actor.hits
	dec (hl)
	jr nz,zero_16
	ld a,00ah
	ld (bosses+actor.state),a
	jp clr_46
zero_16:
	xor a
	ld (bosses+boss.can_hit),a
	ld a,010h
	ld (bosses+boss.flash),a
	ret
w_2c:
	defw 05530h,05530h,05030h,04830h,05530h,06030h
	defw 05530h,04540h,04040h,04040h,04040h,04040h
rec_44:
	defb 040h,020h,070h,018h,040h,020h,070h,018h
rec_4c:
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
	call pg_c6
	pop hl
	pop de
	ret c
	call page_6000_0c
	call loop_74
	jp after_123_a000_07
; BF7Dh. Clears beam_step, calls page_38 for the next beam rectangle,
; and returns carry when the box hits.
loop_74:
	ld hl,beam_step
	ld (hl),000h
n_74:
	call bank_0c.page_38
chk_ff:
	ld a,(beam_step)
	cp 0ffh
	jr nz,do_bx
clr_a2:
	or a
ret_a:
	ret
do_bx:
	call box_hit
	jr nc,n_74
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
	jr ex_bx
; BFAAh. Tower floor 10 screen 06 only, and only after the sonar box
; missed. The alternate box is H 40h, L B8h, D 30h, E B0h. Any other
; screen returns no carry. This is not the sonar origin.
pg_c6:
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr nz,clr_a2
	ld a,(screen_id)
	cp 006h
	jr nz,clr_a2
	exx
	ld de,030b0h
	ld hl,040b8h
ex_bx:
	exx
	jp box_hit
ex_bx_tab:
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
; BFFAh. HL is D8A4h and it jumps to step_10 plus 2.
hl_d4:
	ld hl,0d8a4h
	jp step_10+2
