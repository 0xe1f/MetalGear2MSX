; Bank 08 at A000h. page_a000_08 maps this window.

; A000h. kind_sauna_man, the nude man of the sauna. He walks in, looks about at Y 70h
; and walks out again. In an alert he runs out at once.
sauna_man_run:
	ld hl,sauna_dot_tick
	inc (hl)
	ld a,(ix+actor.state)
	call dispatch_a
	defw sauna_start,sauna_show,sauna_walk_in,sauna_look,sauna_walk_out,sauna_at_door,sauna_gone,sauna_fright
	defw bank_04_05.guard_reel_tick_far, bank_04_05.guard_dazed, sauna_stop, sauna_look, sauna_heard_end, sauna_away
; A026h. Walks down.
sauna_start:
	xor a
	ld (sauna_dot_tick),a
	inc a
	call bank_04_05.guard_walk_08
sauna_advance:
	inc (ix+actor.state)
	ret
; A032h. Claims his sprites.
sauna_show:
	ld (ix+actor.move),001h
	call bank_04_05.actor_colors
	jp sauna_advance
; A03Ch. Down to Y 70h, then falls into sauna_stop.
sauna_walk_in:
	ld a,(ix+actor.pos_y)
	cp 070h
	jp c,sauna_step
; A044h. Stands facing left. sauna_look runs for 30h frames. A noise brings him here
; too, at state 0Ah.
sauna_stop:
	ld (ix+actor.frame),004h
	ld (ix+actor.timer),030h
	xor a
	ld (ix+actor.move),a
	ld (ix+sauna.look_step),a
	jr sauna_advance
; A055h. Back up to the door. On screen 9 it opens for him at Y 2Ch, or 30h in an alert.
sauna_walk_out:
	ld a,(phase)
	and a
	ld b,02ch
	jr z,sauna_out_door
	ld b,030h
; On Zanzibar 4F screen 9 he opens the door he goes back to.
sauna_out_door:
	ld a,(ix+actor.dpos0)
	rla
	jr nc,sauna_step
	ld a,(ix+actor.pos_y)
	cp b
	jr nc,sauna_step
	ld a,(screen_id)
	cp 009h
	jr nz,sauna_advance
	ld a,001h
	ld (doors+door.open_now),a
	jr sauna_advance
sauna_step:
	ld b,006h
	jp bank_04_05.walk_frame_tick_b
; A07Eh. The alert (actor_alert): he turns and runs up.
sauna_fright:
	ld (ix+actor.state),004h
	xor a
	jp bank_04_05.guard_walk_08
; A086h. Another picture from blink_frames every 8 frames. At the end he turns up.
sauna_look:
	dec (ix+actor.timer)
	jr z,sauna_look_end
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	ld a,(ix+sauna.look_step)
	inc a
	and 003h
	ld (ix+sauna.look_step),a
	ld hl,blink_frames
	call add_hl_a
	ld a,(hl)
	ld (ix+actor.frame),a
	ret
sauna_look_end:
	xor a
	call bank_04_05.guard_walk_08
; A0A9h. One frame more.
sauna_at_door:
	jp sauna_advance
blink_frames:
	defb 004h,005h,004h,006h
; A0B0h. Out of the door: his sprites go.
sauna_gone:
	call bank_04_05.sprite_slots_addr
	call bank_04_05.sprite_slots_free_far
	ld (ix+actor.state),00dh
	ret
; A0BBh. The slot is free. In an alert actor_remove clears sauna_man_room, and the guards
; come 20h frames later.
sauna_away:
	xor a
	ld (guards_here),a
	ld a,020h
	ld (spawn_delay),a
	jp bank_04_05.actor_remove
; A0C7h. After a noise he goes on as before: place, state and move from the saved bytes.
sauna_heard_end:
	ld a,(ix+guard.kept_dir)
	call bank_04_05.guard_walk_08
	ld a,(ix+actor.saved0)
	ld (ix+actor.pos_y),a
	ld a,(ix+actor.saved1)
	ld (ix+actor.pos_x),a
	ld a,(ix+actor.saved_state)
	ld (ix+actor.state),a
	ld a,(ix+actor.saved_move)
	ld (ix+actor.move),a
	ret
; A0E6h. The dark-room check on the page that is not shown.
dark_room_other_page:
	ld hl,story_flags+(story_in_dark>>3)
	res 7-(story_in_dark&7),(hl)
	ld hl,vram_page
	ld a,(hl)
	push af
	push hl
	xor 001h
	ld (hl),a
	call dark_room_check
	pop hl
	pop af
	ld (hl),a
	ret
; A0FBh. The dark rooms of Zanzibar 3F and 4F: a byte for each, dark_3f_00 to
; dark_4f_0e. While it is set the playfield is wiped, unless Snake has the night
; vision goggles on. Where there is a light switch (light_switches), its tile is
; drawn.
dark_room_check:
	ld a,(screen_id)
	ld b,a
	ld a,(pager_index)
	cp zone_zanzibar_3f
	jr z,dark_room_check_3f
	cp zone_zanzibar_4f
	ret nz
	ld a,b
	ld hl,dark_4f_05
	cp 005h
	jr z,dark_room_test
	inc hl
	cp 00eh
	jr z,dark_room_test
	cp 013h
	ret nz
	jr dark_room_test
dark_room_check_3f:
	ld hl,dark_room_0c
	ld a,(gfx_id)
	cp 00ch
	jr z,dark_room_test
	and a
	ret nz
	ld a,b
	ld hl,dark_3f_00
	and a
	jr z,dark_room_test
	cp 005h
	jr z,dark_room_test
	cp 010h
	ret nz
	inc hl
dark_room_test:
	ld a,(hl)
	and a
	jp z,colors_id_08
; A13Bh. A dark screen on Zanzibar 3F or 4F: equip_night shows it, and without it the
; playfield is cleared and at most one tile is drawn.
dark_screen_draw:
	ld a,(pager_index)
	sub 003h
	cp 002h
	ret nc
	ld b,a
	ld a,(equipped_item)
	cp equip_night
	jr nz,dark_screen_wipe
	jp dark_screen_colors
dark_screen_wipe:
	ld a,(vram_page)
	push bc
	call play_area_clear_a
	pop bc
	ld hl,story_flags+(story_in_dark>>3)
	set 7-(story_in_dark&7),(hl)
	ld a,b
	and a
	jr nz,dark_screen_4f
	ld a,(gfx_id)
	cp 00ch
	ld de,08828h
	jr z,dark_screen_tile
	ld a,(screen_id)
	and a
	ld de,04888h
	jr z,dark_screen_tile
	cp 010h
	ld d,0a8h
	ret nz
dark_screen_tile:
	ld a,053h
	jp blit8_page
dark_screen_4f:
	ld a,(screen_id)
	cp 00eh
	ld de,01048h
	jr z,dark_screen_tile
	ret                            ; 4F screens 05 and 13 stay black
; A187h. The light goes on in a dark room: clears story_in_dark, draws the screen again,
; and it flickers twice. On Zanzibar 4F with cell1 9, a guard on the screen raises the
; alert.
lights_on:
	ld hl,story_flags+(story_in_dark>>3)
	res 7-(story_in_dark&7),(hl)
	call save_map
	call display_off
	call redraw_04_08
	call display_on
	call reload_08
	call flicker_wait
	call display_off
	call flicker_wait
	call display_on
	call flicker_wait
	call display_off
	call flicker_wait
	call display_on
	ld a,(pager_index)
	cp zone_zanzibar_4f
	ret nz
	ld a,(cell1)
	cp 009h
	ret nz
	ld a,(phase)
	and a
	ret nz
	call bank_04_05.guard_on_screen_far
	ret nc
	jp bank_04_05.raise_alert_far
; A1CBh. A short wait, 1000h turns of a loop.
flicker_wait:
	ld bc,01000h
flicker_wait_loop:
	push bc
	pop bc
	dec bc
	ld a,b
	or c
	jr nz,flicker_wait_loop
	ret
; A1D6h. kind_guard_still. He stands, and only an alert makes him act, through
; guard_attack. guard_alert turns him into kind_guard when he is on Snake's screen.
; State 8 is the hit guard's. State 9 should be too, but the test for it is wrong.
still_guard_run:
	ld a,(ix+actor.state)
	sub 008h
	jp z,bank_04_05.guard_reel_tick_far
	jp z,bank_04_05.guard_dazed	; never: Z has just been tested (docs/UNUSED.md)
	ld a,(ix+actor.kind)
	rla
	ret c
	ld a,(phase)
	cp phase_alert
	ret nz
	ld c,(ix+actor.state)
	jp bank_04_05.guard_attack
; A1F2h. kind_guard_green, the green beret to follow. States 8 and 9 are the hit
; guard's.
beret_run:
	ld a,(ix+actor.state)
	cp 008h
	jp z,bank_04_05.guard_reel_tick_far
	cp 009h
	jp z,bank_04_05.guard_dazed
	call dispatch_a
	defw beret_start,beret_walk,beret_stop,beret_look_back,beret_heard,beret_heard_end
; A20Eh. Walks right.
beret_start:
	ld a,003h
	call bank_04_05.guard_walk_08
	xor a
	ld (ix+guard.route_pos),a
	ld (beret_trail_left),a
	inc a
	ld (ix+beret.no_look),a
	call actor_map_rear
beret_advance:
	inc (ix+actor.state)
	ret
; A225h. Walks his leg until a wall or its stop_line. Leaving the screen stores
; beret_trail_edge, and Snake has 2Dh frames to come after him (1 when speed is 5). When
; that runs out he is gone.
beret_walk:
	call bank_04_05.actor_cell
	jr z,beret_walk_step
	ld a,(beret_trail_left)
	and a
	jr z,beret_lost
beret_walk_step:
	call bank_04_05.walk_frame_tick
	call beret_run_sound
	ld c,(ix+actor.pos_y)
	ld b,(ix+actor.pos_x)
	ld a,(ix+actor.frame)
	add a,a
	and 00ch
	ld hl,beret_probe_points
	call add_hl_a
	call beret_probe
	jr c,beret_walk_blocked
	call beret_probe
	jr c,beret_walk_blocked
	ld a,(ix+beret.stop_line)
	and a
	jr z,beret_walk_edge
	call beret_stop_check
	jr nc,beret_walk_blocked
beret_walk_edge:
	call bank_04_05.actor_cross_edge_far
	ret c
	ld a,(ix+actor.frame)
	rrca
	and 003h
	inc a
	ld (beret_trail_edge),a
	ld a,(ix+guard.speed)
	cp 005h
	ld a,02dh
	jr nz,beret_trail_set
	ld a,001h
beret_trail_set:
	ld (beret_trail_left),a
	jp actor_map_rear
beret_lost:
	xor a
	ld (beam_actors),a
	ret
beret_walk_blocked:
	ld a,(ix+guard.speed)
	cp 005h
	jp nc,beret_next_leg
	ld a,(ix+beret.no_look)
	and a
	jp nz,beret_next_leg
	ld (ix+actor.move),000h
	jp beret_stop_wait
; A297h. Snaps Y to 0Ah and X to 8 within the 16 pixel cell.
snap_to_cell:
	ld a,(ix+actor.pos_y)
	and 0f8h
	or 00ah
	ld (ix+actor.pos_y),a
	ld a,(ix+actor.pos_x)
	and 0f8h
	or 008h
	ld (ix+actor.pos_x),a
	ret
; A2ACh. Carry when the map is blocked at the point he is about to step on: BC plus
; the next Y and X at HL. It reads the map copy (use_map_copy).
beret_probe:
	ld a,001h
	ld (use_map_copy),a
	ld a,c
	add a,(hl)
	ld e,a
	inc hl
	ld a,b
	add a,(hl)
	ld d,a
	inc hl
	push hl
	push bc
	ex de,hl
	call map_blocked
	pop bc
	pop hl
	ld a,000h
	ld (use_map_copy),a
	ret
; A2C7h. Speed 4 is a run: song 51h every other tick.
beret_run_sound:
	ld a,(ix+guard.speed)
	cp 004h
	ret nz
	ld a,(tick)
	rra
	ret nc
	jp sfx_run
; A2D5h. Carry when he is not yet at the line of A, 1 to 6: X A4h, Y 5Ch, X 84h, X 44h,
; Y 8Ch, Y 44h.
beret_stop_check:
	ld d,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	dec a
	call dispatch_a
	defw beret_at_x_a4,beret_at_y_5c,beret_at_x_84,beret_at_x_44,beret_at_y_8c,beret_at_y_44
; A2EBh. X A4h.
beret_at_x_a4:
	ld a,d
	cp 0a4h
	ret
; A2EFh. Y 5Ch.
beret_at_y_5c:
	ld a,e
	cp 05ch
	ccf
	ret
; A2F4h. X 84h.
beret_at_x_84:
	ld a,d
	cp 084h
	ret
; A2F8h. X 44h.
beret_at_x_44:
	ld a,d
	cp 044h
	ret
; A2FCh. Y 8Ch.
beret_at_y_8c:
	ld a,e
	cp 08ch
	ret
; A300h. Y 44h.
beret_at_y_44:
	ld a,e
	cp 044h
	ccf
	ret
beret_probe_points:
	defb 0f4h,0fch,0f4h,003h,004h,0fch,004h,003h,0fah,0f8h,003h,0f8h,0fah,007h,003h,007h
; A315h. He stands 10h frames, then turns round to look, with song 50h.
beret_stop:
	dec (ix+actor.timer)
	ret nz
	ld a,(ix+guard.speed)
	cp 005h
	jp nc,beret_next_leg
	call beret_turn_round
	ld a,(ix+actor.pos_y)
	or 00ch
	and 0fch
	ld (ix+actor.pos_y),a
	ld a,(ix+actor.pos_x)
	or 008h
	and 0f8h
	ld (ix+actor.pos_x),a
	call bank_04_05.actor_cell
	call z,sfx_beret_stop
beret_stop_wait:
	ld (ix+actor.timer),010h
	jp beret_advance
; A345h. Faces the other way.
beret_turn_round:
	ld a,(ix+actor.frame)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+actor.frame),a
	ret
; A351h. 10h frames later he goes on.
beret_look_back:
	dec (ix+actor.timer)
	ret nz
beret_next_leg:
	call snap_to_cell
	ld (ix+actor.state),001h
	ld b,(ix+guard.route_pos)
	inc (ix+guard.route_pos)
	ld a,(ix+guard.route_pos)
	cp 034h
	jr c,beret_leg_read
	ld (ix+guard.route_pos),032h
beret_leg_read:
	ld a,b
	ld hl,beret_legs
	call add_hl_a
	ld a,(hl)
	rlca
	rlca
	rlca
	ld b,a
	and 007h
	ld (ix+beret.stop_line),a
	ld a,b
	rlca
	ld b,a
	and 001h
	ld (ix+beret.no_look),a
	ld a,(ix+guard.speed)
	cp 005h
	jr z,beret_set_dir
	ld a,b
	rlca
	ld a,004h
	jr c,beret_set_speed
	xor a
beret_set_speed:
	ld (ix+guard.speed),a
beret_set_dir:
	ld a,(hl)
	and 003h
	jp bank_04_05.guard_walk_08
; His way, one byte a leg. Bits 0 and 1 the direction, bit 3 runs, bit 4 does not look
; back, bits 5 to 7 stop_line. The last two repeat.
beret_legs:
	defb 010h,003h,001h,003h,010h,002h,010h,033h,000h,002h,000h,002h,001h,012h,050h,002h
	defb 000h,002h,001h,013h,001h,003h,011h,063h,011h,012h,010h,002h,001h,083h,0a1h,013h
	defb 000h,003h,009h,003h,008h,002h,010h,012h,000h,012h,011h,002h,000h,003h,010h,002h
	defb 0c8h,010h,013h,012h
; A3D1h. A noise: he turns round and stands 20h frames.
beret_heard:
	call beret_turn_round
	ld a,(ix+actor.move)
	ld (ix+actor.saved_move),a
	ld (ix+actor.move),000h
	ld (ix+actor.timer),020h
	jp beret_advance
; A3E5h. Then he goes on as before.
beret_heard_end:
	dec (ix+actor.timer)
	ret nz
	ld a,(ix+actor.saved_move)
	ld (ix+actor.move),a
	ld a,(ix+actor.saved_state)
	ld (ix+actor.state),a
	call beret_turn_round
	ld a,(ix+actor.frame)
	rrca
	and 003h
	jp bank_04_05.guard_walk_08
; A401h. kind_pigeon and kind_pigeon_shadow. They circle where four screens of the tower
; roof meet. After a random while the bird lands, unless Snake is near. On the ground it
; walks, and flies off when he comes close, except to the B2 ration.
pigeon_run:
	ld a,(ix+actor.state)
	call dispatch_a
	defw pigeon_start,pigeon_circle,pigeon_land,pigeon_ground,pigeon_rise_speed,pigeon_rise
; A413h. In the air. The shadow starts 20h lower and 10h to the right.
pigeon_start:
	xor a
	ld (pigeon_held),a
	ld (ix+pigeon.angle),a
	ld (ix+pigeon.quarter),a
	ld (ix+actor.move),a
	ld (ix+actor.frame),a
	ld (ix+pigeon.corner),a
	ld (ix+pigeon.field_18),a
	ld (ix+pigeon.off_y),a
	ld (ix+pigeon.off_x),a
	call pigeon_passes_new
	ld a,(ix+actor.kind)
	cp kind_pigeon_shadow
	jr nz,pigeon_start_centre
	ld (ix+pigeon.off_y),020h
	ld (ix+pigeon.off_x),010h
pigeon_start_centre:
	call pigeon_centre
pigeon_advance:
	inc (ix+actor.state)
	ret
; A448h. Carry when Snake is on its screen, less than B away in X and less than B plus
; 10h in Y.
pigeon_near_snake:
	call bank_04_05.actor_cell
	jr nz,pigeon_near_no
	ld a,(pos_x)
	sub (ix+actor.pos_x)
	jr nc,pigeon_near_x
	neg
pigeon_near_x:
	cp b
	ret nc
	ld a,010h
	add a,b
	ld b,a
	ld a,(pos_y)
	sub (ix+actor.pos_y)
	jr nc,pigeon_near_y
	neg
pigeon_near_y:
	cp b
	ret
pigeon_near_no:
	or a
	ret
; A46Bh. In the middle of a quarter, with Snake not within 30h, it counts passes down
; and then lands. The shadow is told to land with it.
pigeon_circle:
	ld a,(ix+actor.kind)
	cp kind_pigeon_shadow
	jr z,pigeon_orbit
	ld a,(ix+pigeon.angle)
	cp 020h
	jr nz,pigeon_orbit
	ld b,030h
	call pigeon_near_snake
	jr c,pigeon_orbit
	dec (ix+pigeon.passes)
	jr nz,pigeon_orbit
	ld a,(pigeon_held)
	and a
	ret nz
	ld hl,actors+040h+actor.state
	inc (hl)
	ld a,020h
	ld (ix+pigeon.wait),a
	ld (actors+040h+pigeon.wait),a
	jp pigeon_advance
pigeon_orbit:
	ld a,(tick)
	ld b,a
	ld a,(ix+actor.kind)
	cp kind_pigeon_shadow
	jr z,pigeon_orbit_pos
	call pigeon_orbit_frame
	ld a,(ix+actor.state)
	dec a
	ld c,004h
	jr z,pigeon_flap
	ld c,002h
pigeon_flap:
	ld a,b
	and c
	jr nz,pigeon_orbit_pos
	call bank_04_05.walk_frame_flip
	ld a,(screen_id)
	and a
	call nz,pigeon_flap_sound
pigeon_orbit_pos:
	rr b
	ret c
	ld a,(ix+pigeon.angle)
	ld hl,sine_quarter
	call add_hl_a
	ld a,(hl)
	srl a
	ld b,a
	ld a,(ix+pigeon.quarter)
	and 003h
	ld c,a
	cp 002h
	ld a,b
	jr nc,pigeon_orbit_y
	neg
pigeon_orbit_y:
	add a,(ix+pigeon.centre_y)
	ld (ix+actor.pos_y),a
	ld hl,sine_quarter
	ld a,03fh
	sub (ix+pigeon.angle)
	call add_hl_a
	ld a,(hl)
	srl a
	ld b,a
	ld a,c
	dec a
	cp 002h
	ld a,b
	jr c,pigeon_orbit_x
	neg
pigeon_orbit_x:
	add a,(ix+pigeon.centre_x)
	ld (ix+actor.pos_x),a
	ld a,c
	rra
	jr c,pigeon_orbit_back
	inc (ix+pigeon.angle)
	ld a,(ix+pigeon.angle)
	cp 03fh
	jr c,pigeon_orbit_cell
	jr pigeon_orbit_quarter
pigeon_orbit_back:
	dec (ix+pigeon.angle)
	jr nz,pigeon_orbit_cell
pigeon_orbit_quarter:
	inc (ix+pigeon.quarter)
pigeon_orbit_cell:
	call bank_04_05.actor_cross_edge_far
	ret c
; A51Ch. The circle lies round the corner where the four screens meet. Its centre is
; seen from each of them at another place, from pigeon_centres.
pigeon_centre:
	ld a,(ix+actor.cell0)
	cp 004h
	ld b,000h
	ld a,(ix+actor.cell1)
	jr nc,pigeon_centre_hi
	ld b,002h
	cp 007h
	jr nc,pigeon_centre_set
	jr pigeon_centre_inc
pigeon_centre_hi:
	cp 007h
	jr c,pigeon_centre_set
pigeon_centre_inc:
	inc b
pigeon_centre_set:
	ld (ix+pigeon.corner),b
	ld a,b
	and 003h
	add a,a
	ld hl,pigeon_centres
	call add_hl_a
	ld a,(hl)
	add a,(ix+pigeon.off_y)
	ld (ix+pigeon.centre_y),a
	inc hl
	ld a,(hl)
	add a,(ix+pigeon.off_x)
	ld (ix+pigeon.centre_x),a
	ret
pigeon_centres:
	defb 09fh,098h,09fh,0e9h,0f0h,0e9h,0f0h,098h
; A55Ah. Song 3Bh on its screen, 5Dh from another.
pigeon_flap_sound:
	dec c
	ld a,b
	and c
	ret nz
	call bank_04_05.actor_cell
	jp nz,sfx_pigeon_flap_far
	jp sfx_pigeon_flap
; A567h. Which way it faces.
pigeon_orbit_frame:
	ld a,(ix+pigeon.angle)
	cp 020h
	jr c,pigeon_frame_low
	ld c,004h
	ld a,(ix+actor.cell0)
	cp 004h
	jr z,pigeon_frame_set
	ld c,006h
	jr pigeon_frame_set
pigeon_frame_low:
	ld c,000h
	ld a,(ix+actor.cell1)
	cp 006h
	jr z,pigeon_frame_set
	ld c,002h
pigeon_frame_set:
	ld (ix+actor.frame),c
	ret
; A58Ah. 20h frames. The bird comes down to its shadow: 20h in Y, 10h in X. Then the
; shadow goes.
pigeon_land:
	dec (ix+pigeon.wait)
	jr z,pigeon_landed
	ld a,(ix+actor.kind)
	cp kind_pigeon_shadow
	jp z,pigeon_shadow_grow
	inc (ix+pigeon.off_y)
	ld a,(ix+pigeon.wait)
	rra
	jr nc,pigeon_orbit_go
	inc (ix+pigeon.off_x)
pigeon_orbit_go:
	call pigeon_centre
	jp pigeon_orbit
pigeon_landed:
	call pigeon_advance
	ld (ix+pigeon.wait),000h
pigeon_new_dir:
	call bank_04_05.actor_cell
	call z,sfx_pigeon_coo
	ld a,(ix+actor.kind)
	cp kind_pigeon_shadow
	jr z,pigeon_shadow_off
	ld (ix+actor.move),003h
	call rand_byte
	and 003h
	ld b,a
	ld hl,pigeon_steps
	call lookup_word
	ld (ix+actor.dpos0),l
	ld (ix+actor.dpos1),h
	xor a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos_x_frac),a
	ld a,b
pigeon_set_dir:
	ld (ix+pigeon.heading),a
	add a,a
	add a,008h
	ld (ix+actor.frame),a
	ld (ix+pigeon.steps),010h
	ret
pigeon_shadow_off:
	ld (ix+actor.kind),000h
	ld a,(ix+actor.sprite_slots)
	add a,a
	add a,a
	ld hl,sprite_attr+024h
	call add_hl_a
	ld (hl),0e0h
	ret
; The shadow's frame goes 0, 1, 2 as the bird comes down.
pigeon_shadow_grow:
	ld a,(ix+pigeon.wait)
	ld b,000h
	cp 016h
	jr nc,pigeon_shadow_frame
	cp 00ch
	inc b
	jr nc,pigeon_shadow_frame
	inc b
pigeon_shadow_frame:
	ld (ix+actor.frame),b
	jp pigeon_orbit
pigeon_steps:
	defb 0ffh,000h,001h,000h,000h,0ffh,000h,001h
; A618h. It walks about. Within 20h of Snake it flies off, and after 100h frames anyway.
; The B2 ration, not frozen, keeps it calm: then it only turns back at walls and edges.
; Once caught (pigeon_held) it flies off.
pigeon_ground:
	ld a,(ix+actor.kind)
	cp kind_pigeon_shadow
	jp z,pigeon_advance
	ld a,(pigeon_held)
	and a
	jr nz,pigeon_fly_off
	dec (ix+pigeon.wait)
	jr z,pigeon_fly_off
	ld a,(frozen)
	and a
	jr nz,pigeon_wary
	ld a,(equipped_item)
	cp equip_ration2
	jr z,pigeon_calm
pigeon_wary:
	ld b,020h
	call pigeon_near_snake
	jr c,pigeon_fly_off
pigeon_calm:
	ld a,(ix+actor.dpos0)
	and a
	jr nz,pigeon_calm_y
	ld c,(ix+actor.pos_x)
	ld de,020a0h
	jr pigeon_calm_edge
pigeon_calm_y:
	ld a,(ix+actor.cell1)
	cp 007h
	ld de,038b0h
	ld c,(ix+actor.pos_y)
	jr nz,pigeon_calm_edge
	ld a,(ix+actor.cell0)
	cp 003h
	ld de,06050h
	jr z,pigeon_calm_edge
	ld de,03860h
pigeon_calm_edge:
	ld a,c
	sub d
	cp e
	jr nc,pigeon_walk_back
	call bank_04_05.actor_cell
	jr nz,pigeon_walk
	call bank_04_05.walls_around
	ld a,(ix+actor.dpos0)
	and a
	ld a,003h
	jr nz,pigeon_calm_wall
	ld a,00ch
pigeon_calm_wall:
	and c
	jr nz,pigeon_walk_back
pigeon_walk:
	dec (ix+pigeon.steps)
	jp z,pigeon_new_dir
	ld a,(ix+pigeon.steps)
	and 003h
	ret nz
	jp bank_04_05.walk_frame_flip
pigeon_walk_back:
	call bank_04_05.dpos_negate
	ld (ix+pigeon.steps),008h
	ld a,(ix+pigeon.heading)
	rra
	ccf
	rla
	jp pigeon_set_dir
; The shadow is made again under it, at frame 2.
pigeon_fly_off:
	ld iy,actors+040h
	ld (iy+actor.kind),kind_pigeon_shadow
	ld (iy+actor.state),003h
	ld a,(ix+actor.pos_y)
	ld b,(iy+actor.pos_y)
	ld (iy+actor.pos_y),a
	sub b
	add a,020h
	ld (iy+pigeon.off_y),a
	ld (ix+pigeon.off_y),a
	ld a,(ix+actor.pos_x)
	ld c,(iy+actor.pos_x)
	ld (iy+actor.pos_x),a
	sub c
	add a,010h
	ld (iy+pigeon.off_x),a
	ld (ix+pigeon.off_x),a
	ld a,002h
	ld (iy+actor.frame),a
	ld a,(ix+pigeon.angle)
	ld (iy+pigeon.angle),a
	ld a,(ix+pigeon.quarter)
	ld (iy+pigeon.quarter),a
	ld a,(ix+actor.cell0)
	ld (iy+actor.cell0),a
	ld a,(ix+actor.cell1)
	ld (iy+actor.cell1),a
	xor a
	ld (ix+actor.move),a
	ld a,(iy+actor.sprite_slots)
	and a
	jr nz,pigeon_fly_go
	ld (iy+actor.sprite_slots),003h
	ld a,001h
	ld (actor_flags+2),a
	ld hl,sprite_color+0c0h
	ld bc,0000fh
	ld a,00fh
	call fill_with
pigeon_fly_go:
	jp pigeon_advance
; A70Eh. The way back to the circle in 20h steps.
pigeon_rise_speed:
	ld a,(ix+actor.kind)
	cp kind_pigeon
	ld bc,00000h
	jr z,pigeon_rise_offset
	ld bc,02010h
pigeon_rise_offset:
	ld a,(ix+pigeon.off_y)
	sub b
	push bc
	call pigeon_step_32
	pop bc
	ld (ix+actor.dpos0),d
	ld (ix+actor.dpos_y_frac),e
	ld a,(ix+pigeon.off_x)
	sub c
	call pigeon_step_32
	ld (ix+actor.dpos1),d
	ld (ix+actor.dpos_x_frac),e
	ld (ix+pigeon.wait),020h
	ld (ix+actor.move),000h
	jp pigeon_advance
; A742h. DE is A, a signed distance in pixels, divided by 32 and with the sign turned
; round: the step that takes it back to 0 in 20h frames.
pigeon_step_32:
	ld b,005h
	ld de,00000h
	and a
	ret z
	ld c,e
	bit 7,a
	jr z,pigeon_step_32_pos
	neg
	ld c,001h
pigeon_step_32_pos:
	ld d,a
pigeon_step_32_loop:
	srl d
	rr e
	djnz pigeon_step_32_loop
	ld a,c
	and a
	call z,negate_de
	ret
; A75Fh. Up again. The shadow's frame goes 2, 1, 0.
pigeon_rise:
	dec (ix+pigeon.wait)
	jr z,pigeon_risen
	ld a,(ix+actor.kind)
	cp kind_pigeon_shadow
	jr z,pigeon_shadow_shrink
	ld a,(tick)
	rra
	call c,bank_04_05.walk_frame_flip
	jr pigeon_rise_move
pigeon_shadow_shrink:
	ld a,(ix+pigeon.wait)
	ld b,002h
	cp kind_pigeon
	jr nc,pigeon_shadow_set
	cp 00ch
	dec b
	jr nc,pigeon_shadow_set
	dec b
pigeon_shadow_set:
	ld (ix+actor.frame),b
pigeon_rise_move:
	call pigeon_orbit_go
	ld l,(ix+pigeon.off_y_frac)
	ld h,(ix+pigeon.off_y)
	ld e,(ix+actor.dpos_y_frac)
	ld d,(ix+actor.dpos0)
	add hl,de
	ld (ix+pigeon.off_y_frac),l
	ld (ix+pigeon.off_y),h
	ex de,hl
	ld l,(ix+pigeon.off_x_frac)
	ld h,(ix+pigeon.off_x)
	ld c,(ix+actor.dpos_x_frac)
	ld b,(ix+actor.dpos1)
	add hl,bc
	ld (ix+pigeon.off_x_frac),l
	ld (ix+pigeon.off_x),h
	ret
pigeon_risen:
	ld a,(ix+actor.kind)
	cp kind_pigeon
	ld bc,00000h
	jr z,pigeon_risen_set
	ld bc,02010h
pigeon_risen_set:
	xor a
	ld (ix+pigeon.off_y),b
	ld (ix+pigeon.off_y_frac),a
	ld (ix+pigeon.off_x),c
	ld (ix+pigeon.off_x_frac),a
	ld (ix+actor.state),001h
; A7CFh. passes becomes 2 to 5.
pigeon_passes_new:
	call rand_byte
	and 003h
	add a,002h
	ld (ix+pigeon.passes),a
	ret
; A7DAh. Returns unless gfx_id is 39h. Screen 1 stores 1 at hamster_phase. Was room_39_flag.
hamster_arm:
	ld a,(gfx_id)
	cp 039h
	ret nz
	ld hl,hamster_phase
	ld a,(screen_id)
	dec a
	ret nz
	ld (hl),001h
	ret
; A7EBh. Snake steps on a hamster: it squeaks, song 24h.
hamster_touch:
	ld ix,actors
	ld b,018h
hamster_touch_loop:
	ld a,(ix+actor.kind)
	cp kind_hamster
	jr nz,hamster_touch_next
	call bank_04_05.actor_cell
	jp z,sfx_squeak
hamster_touch_next:
	ld de,00040h
	add ix,de
	djnz hamster_touch_loop
	ret
; A806h. The hamster lure. Returns unless the screen is 0. A frozen ration, a crouch, or an item other than
; equip_ration3 (the ration with cheese) returns. hamster_phase of 1 (hamster_arm) becomes 2, clears the return
; counters, and starts every kind_hamster at state 4. Was kind12_trigger.
hamster_lure:
	ld a,(screen_id)
	and a
	ret nz
	ld a,(frozen)
	and a
	ret nz
	ld a,(crouched)
	and a
	ret nz
	ld a,(equipped_item)
	cp equip_ration3
	ret nz
	ld hl,hamster_phase
	ld a,(hl)
	dec a
	ret nz
	inc (hl)
	xor a
	ld (hamster_out),a
	ld (hamster_wait),a
	ld (hamster_back),a
	ld hl,actors
	ld b,018h
hamster_lure_loop:
	ld a,(hl)
	cp kind_hamster
	jr nz,hamster_lure_next
	inc hl
	ld (hl),004h
	dec hl
hamster_lure_next:
	ld a,040h
	call add_hl_a
	djnz hamster_lure_loop
	ret
; A842h. gfx_id 39h runs hamster_touch. Once hamster_phase is set, on screen 0 and standing:
; hamsters_left_check, then with hamster_out at 0Bh, every 10h frames of hamster_wait one more
; hamster (hamster_back) returns at state 8 from (4Ch, 60h). Was room_39_tick.
hamster_tick:
	ld a,(gfx_id)
	cp 039h
	ret nz
	call hamster_touch
	ld a,(hamster_phase)
	and a
	ret z
	ld a,(screen_id)
	and a
	ret nz
	ld a,(crouched)
	and a
	ret nz
	call hamsters_left_check
	ld a,(hamster_out)
	cp 00bh
	ret c
	ld hl,hamster_wait
	inc (hl)
	ld a,(hl)
	cp 010h
	ret c
	ld (hl),000h
	inc hl
	ld a,(hl)
	cp 00bh
	ret nc
	inc (hl)
	ld l,a
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ex de,hl
	ld ix,actors
	add ix,de
	ld (ix+actor.state),008h
	dec (ix+actor.cell0)
	ld (ix+actor.pos_y),04ch
	ld (ix+actor.pos_x),060h
	xor a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos0),003h
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.dpos1),a
	ld (ix+actor.move),003h
	ld (ix+hamster.home_y),048h
	ld (ix+hamster.home_x),030h
	call bank_04_05.actor_colors
	ld bc,0100fh
; A8B2h. timer is B plus a random number masked with C.
hamster_wait_random:
	call rand_byte
	and c
	add a,b
	ld (ix+actor.timer),a
	ret
; A8BBh. With no actor left in the room, all the hamsters are gone: clears
; story_hamsters_left, so they do not come back.
hamsters_left_check:
	ld hl,actors
	ld b,018h
hamsters_left_loop:
	ld a,(hl)
	and a
	ret nz
	ld a,040h
	call add_hl_a
	djnz hamsters_left_loop
	ld hl,story_flags+(story_hamsters_left>>3)
	res 7-(story_hamsters_left&7),(hl)
	ret
; A8D0h. kind_hamster. Calls hamster_lure, then dispatches the state. States 4-6 walk out toward X 5Ch
; and off the bottom, and hamster_out counts each one that leaves. Was step_d_run.
hamster_run:
	call hamster_lure
	ld a,(ix+actor.state)
	call dispatch_a
	defw hamster_start,hamster_wander,hamster_dash,hamster_stay,hamster_leave,hamster_leave_middle,hamster_leave_down,hamster_stay,hamster_dash
; A8EBh. Out from both sides toward X 5Ch.
hamster_leave:
	ld a,(ix+actor.pos_x)
	cp 060h
	ld de,00400h
	ld b,006h
	jr c,hamster_leave_set
	call negate_de
	ld b,004h
hamster_leave_set:
	ld (ix+actor.dpos1),d
	ld (ix+actor.dpos_x_frac),e
	ld (ix+actor.frame),b
	ld (ix+actor.move),002h
hamster_advance:
	inc (ix+actor.state)
hamster_stay:
	ret
; A90Dh. Near the middle it turns down.
hamster_leave_middle:
	ld a,(ix+actor.pos_x)
	sub 05ch
	cp 008h
	ret nc
	ld (ix+actor.dpos0),004h
	ld (ix+actor.dpos_y_frac),000h
	ld (ix+actor.frame),002h
	ld (ix+actor.move),001h
	jr hamster_advance
; A927h. Counted in hamster_out when it is off the bottom.
hamster_leave_down:
	ld a,(ix+actor.pos_y)
	cp 0b8h
	ret c
	ld (ix+actor.move),000h
	ld hl,hamster_out
	inc (hl)
	jr hamster_advance
; A937h. Remembers a box of 20h by 28h round itself, and picks a way and a speed.
hamster_start:
	inc (ix+actor.state)
	ld a,(ix+actor.pos_y)
	sub 010h
	ld (ix+hamster.home_y),a
	ld a,(ix+actor.pos_x)
	sub 014h
	ld (ix+hamster.home_x),a
hamster_new_dir:
	call rand_byte
	and 006h
	ld (ix+actor.frame),a
	srl a
	ld c,a
	rra
	ld hl,00180h
	call nc,negate_hl
	ld (ix+guard.speed),001h
	call rand_byte
	rra
	jr c,hamster_new_speed
	add hl,hl
hamster_new_speed:
	call hamster_step_set
	ld (ix+actor.move),003h
	ld bc,00407h
	call hamster_wait_random
; A974h. pace from speed.
hamster_pace_reset:
	ld a,(ix+guard.speed)
	ld (ix+guard.pace),a
	ret
; A97Bh. The step HL goes to Y for direction C 0 or 1, and to X for 2 or 3. The other
; is 0.
hamster_step_set:
	ld de,00000h
	ld a,c
	cp 002h
	jr c,hamster_step_store
	ex de,hl
hamster_step_store:
	ld (ix+actor.dpos_y_frac),l
	ld (ix+actor.dpos0),h
	ld (ix+actor.dpos_x_frac),e
	ld (ix+actor.dpos1),d
	ret
; A991h. It stays in its box. hamster_charge runs when it is on Snake's screen and his Y
; is from 20h to 8Fh, or he has the ration with cheese out, not frozen.
hamster_wander:
	call bank_04_05.actor_cell
	jr nz,hamster_wander_step
	ld a,(pos_y)
	sub 020h
	cp 070h
	jp c,hamster_charge
	ld a,(frozen)
	and a
	jr nz,hamster_wander_step
	ld a,(equipped_item)
	cp equip_ration3
	jp z,hamster_charge
hamster_wander_step:
	call hamster_pace
	ld bc,02028h
	ld a,(ix+actor.dpos0)
	or (ix+actor.dpos_y_frac)
	jr z,hamster_wander_x
	ld a,(ix+actor.pos_y)
	sub (ix+hamster.home_y)
	cp b
	jr nc,hamster_turn_back
	jr hamster_wander_wait
hamster_wander_x:
	ld a,(ix+actor.pos_x)
	sub (ix+hamster.home_x)
	cp c
	jr nc,hamster_turn_back
hamster_wander_wait:
	dec (ix+actor.timer)
	ret nz
	jp hamster_new_dir
hamster_turn_back:
	call bank_04_05.dpos_negate
	ld a,(ix+actor.frame)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+actor.frame),a
	ld bc,00407h
	jp hamster_wait_random
; A9EBh. The next walk picture when pace runs out.
hamster_pace:
	dec (ix+guard.pace)
	ret nz
	call hamster_pace_reset
hamster_flip_frame:
	jp bank_04_05.walk_frame_flip
; A9F5h. Runs at him, and takes a new aim every 4 frames.
hamster_dash:
	dec (ix+actor.timer)
	jr nz,hamster_flip_frame
	jr hamster_charge_dir
; Only every fourth hamster, by its slot. The others wander on.
hamster_charge:
	push ix
	pop hl
	ld a,l
	and a
	jp nz,hamster_wander_step
	inc (ix+actor.state)
; At Snake, along the longer distance, at 4 pixels a frame.
hamster_charge_dir:
	call hamster_aim
	ld (ix+actor.timer),004h
	ld (ix+guard.pace),001h
	ld a,(ix+actor.frame)
	and 007h
	srl a
	ld c,a
	ld hl,00400h
	rra
	call nc,negate_hl
	jp hamster_step_set
; AA24h. Turns to Snake along the longer distance: C and frame are 0, 2, 4 or 6 for up,
; down, left and right.
hamster_aim:
	call bank_04_05.snake_side
	call bank_04_05.snake_axis
	and b
	ld bc,00400h
hamster_aim_loop:
	rra
	jr c,hamster_aim_set
	inc c
	inc c
	djnz hamster_aim_loop
	ld c,002h
hamster_aim_set:
	ld (ix+actor.frame),c
	ret
; AA3Bh. kind_boy and kind_girl. A guard.route below 10h walks that list of
; child_routes. From 10h on the child wanders about the room.
child_run:
	ld a,(ix+child.talk_wait)
	and a
	jr z,child_run_state
	dec (ix+child.talk_wait)
child_run_state:
	ld a,(ix+guard.route)
	cp 010h
	jp nc,child_wander
	ld a,(ix+actor.state)
	call dispatch_a
	defw child_start,child_walk
child_start:
	call child_route
	call child_leg_dir
	inc hl
	call bank_04_05.route_goal
	xor a
	ld a,(ix+child.talk_wait)
	inc a
	ld (ix+guard.route_pos),a
child_advance:
	inc (ix+actor.state)
	ret
; AA6Ch. HL is its route: 3 bytes a leg, direction, cell, coordinate. FFh starts again.
child_route:
	ld a,(ix+guard.route)
	ld hl,child_routes
	jp lookup_word
; AA75h. Walks until the leg is done.
child_walk:
	call bank_04_05.goal_reached
	jr c,child_next_leg
	ld a,(tick)
	rra
	ret c
	jp bank_04_05.walk_frame_flip
child_next_leg:
	call child_route
	ld a,(ix+guard.route_pos)
	ld b,a
	inc (ix+guard.route_pos)
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	inc a
	call z,child_route_again
	call child_leg_dir
	inc hl
	jp bank_04_05.route_goal
; AA9Dh. From the first leg.
child_route_again:
	ld (ix+guard.route_pos),001h
	jp child_route
child_wander:
	call bank_04_05.actor_cell
	jr nz,child_wander_stop
	ld a,(ix+actor.state)
	call dispatch_a
	defw child_wander_turn,child_wander_walk,child_wander_rest
child_wander_stop:
	ld (ix+actor.move),000h
	ret
; AABAh. Picks a direction with no wall, and 40h to 7Fh frames to walk it.
child_wander_turn:
	call bank_04_05.walls_around
	call rand_byte
	rra
	and 003h
child_wander_pick:
	call child_wall_bit
	jr nc,child_wander_go
	inc a
	and 003h
	jr child_wander_pick
child_wander_go:
	call child_way_set
	call rand_byte
	res 7,a
	set 6,a
	ld (ix+actor.timer),a
	xor a
	ld a,(ix+child.talk_wait)
	jp child_advance
; AAE1h. Carry when the bit of direction A is set in C: a wall is there.
child_wall_bit:
	ld d,c
	ld b,a
	inc b
child_wall_bit_loop:
	rr d
	djnz child_wall_bit_loop
	ret
; AAE9h. The direction of the leg at HL.
child_leg_dir:
	ld a,(hl)
	and 003h
; AAECh. Walks in direction A.
child_way_set:
	ld c,a
	ld de,child_speeds
	call bank_04_05.dpos_load
	ld a,c
	add a,a
	ld (ix+actor.frame),a
	ret
; Up, down, left and right, 1.125 pixels a frame.
child_speeds:
	defb 0e0h,0feh,000h,000h,020h,001h,000h,000h,000h,000h,0e0h,0feh,000h,000h,020h,001h
child_wander_walk:
	call bank_04_05.walls_around
	ld a,(ix+actor.move)
	rra
	ld a,003h
	jr c,child_wander_wall
	ld a,00ch
child_wander_wall:
	and c
	jr nz,child_wander_pause
	ld a,(ix+actor.pos_y)
	sub 020h
	cp 0a0h
	jr nc,child_wander_flip_y
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jr nc,child_wander_flip_x
	dec (ix+actor.timer)
	jr z,child_wander_pause
	ld a,(tick)
	and 007h
	ret nz
	jp bank_04_05.walk_frame_flip
child_wander_pause:
	call rand_byte
	srl a
	srl a
	cp 010h
	jr nc,child_wander_pause_set
	ld a,010h
child_wander_pause_set:
	ld (ix+actor.timer),a
	ld (ix+actor.move),000h
	jp child_advance
child_wander_flip_y:
	call bank_04_05.dpos_y_negate
	jr child_wander_back
child_wander_flip_x:
	call bank_04_05.dpos_x_negate
child_wander_back:
	call rand_byte
	srl a
	srl a
	cp 010h
	jr nc,child_wander_back_set
	ld a,010h
child_wander_back_set:
	ld (ix+actor.timer),a
	ld a,(ix+actor.frame)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+actor.frame),a
	ret
; AB74h. Stands, then picks again.
child_wander_rest:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.state),000h
	ret
; AB7Dh. IX comes from touch_talk_actor. touch_talk_step minus 1 picks the handler.
touch_talk_run:
	ld ix,(touch_talk_actor)
	ld a,(touch_talk_step)
	dec a
	call dispatch_a
	defw touch_talk_start,touch_talk_wait,touch_talk_end
; AB8Eh. Snake touched a child or the pigeon. The child turns to him.
touch_talk_start:
	ld a,(ix+actor.frame)
	ld (ix+guard.kept_frame),a
	ld a,(ix+actor.kind)
	cp kind_pigeon
	call nz,child_face_snake
	call touch_text_open
touch_talk_next:
	ld hl,touch_talk_step
	inc (hl)
	ret
; ABA4h. Waits for the text to end.
touch_talk_wait:
	call run_08
	ret nz
	jr touch_talk_next
; ABAAh. Waits for a key. Then the box goes and the frame comes back.
touch_talk_end:
	ld a,(input_edge)
	and a
	ret z
	call text_box_close_08
	ld a,(ix+guard.kept_frame)
	ld (ix+actor.frame),a
	xor a
	ld (touch_talk_step),a
	ret
; ABBDh. Faces Snake, along the longer distance.
child_face_snake:
	ld bc,00202h
	ld a,(pos_y)
	sub (ix+actor.pos_y)
	jr nc,child_face_snake_x
	ld b,000h
	neg
child_face_snake_x:
	ld d,a
	ld a,(pos_x)
	sub (ix+actor.pos_x)
	jr nc,child_face_snake_pick
	ld c,000h
	neg
child_face_snake_pick:
	cp d
	ld a,004h
	jr nc,child_face_snake_set
	xor a
	ld c,b
child_face_snake_set:
	add a,c
	ld (ix+actor.frame),a
	ret
; ABE5h. kind_trash_bag. Outside an alert it stays by the guard who carries it, actor
; slot 7: his Y, his X plus 10h, his cell. Not while his state is 8 to 0Fh.
bag_follow:
	ld a,(phase)
	and a
	ret nz
	ld hl,actors+7*040h
	inc l
	ld a,(hl)
	sub 008h
	cp 008h
	ret c
	ld a,002h
	add a,l
	ld l,a
	ld a,(hl)
	ld (ix+actor.pos_y),a
	inc hl
	inc hl
	ld a,(hl)
	add a,010h
	cp 0b8h
	jr c,bag_x
	ld a,0b8h
bag_x:
	ld (ix+actor.pos_x),a
	ld a,005h
	add a,l
	ld l,a
	ld a,(hl)
	ld (ix+actor.cell0),a
	inc hl
	ld a,(hl)
	ld (ix+actor.cell1),a
	call bank_04_05.actor_cell
	jr nz,bag_off
	ld a,(ix+actor.sprite_slots)
	and a
	ret nz
	jp bank_04_05.actor_colors
bag_off:
	call bank_04_05.sprite_slots_addr
	jp bank_04_05.sprite_slots_free_far
; AC2Ah. kind_tank. sfx_tank on its screen. It drives its list from tank_routes and
; never shoots. actor_cross_edge lets it use the screen edge (0 and C0h) where a soldier stops at
; 10h.
tank_run:
	call bank_04_05.actor_cell
	jr nz,tank_state
	call sfx_tank
tank_state:
	ld a,(ix+actor.state)
	cp 001h
	jr z,tank_next_leg
	jr nc,tank_drive
	ld (ix+guard.route_pos),000h
	jr tank_advance
tank_next_leg:
	ld a,(ix+tank.leg_sound)
	and a
	jr z,tank_leg_read
	call bank_04_05.actor_cell
	call z,sfx_tank_turn
tank_leg_read:
	ld a,(ix+guard.route)
	ld hl,tank_routes
	call lookup_word
	ld a,(ix+guard.route_pos)
	ld b,a
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	cp 0ffh
	jr nz,tank_leg
	ld (ix+guard.route_pos),000h
	jr tank_next_leg
tank_leg:
	ld a,(hl)
	and 07fh
	ld (ix+guard.heading),a
	ld a,(hl)
	rla
	ld a,001h
	jr c,tank_leg_flag
	xor a
tank_leg_flag:
	ld (ix+tank.leg_sound),a
	inc hl
	ld a,(ix+guard.heading)
	push af
	call bank_04_05.route_goal
	pop af
	ld hl,tank_steps
	call lookup_word
	ld (ix+actor.dpos0),l
	ld (ix+actor.dpos1),h
	xor a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos_x_frac),a
	ld a,l
	and a
	ld a,001h
	jr nz,tank_leg_move
	ld a,002h
tank_leg_move:
	ld (ix+actor.move),a
tank_advance:
	inc (ix+actor.state)
	ret
tank_drive:
	call bank_04_05.actor_cross_edge_far
	ld a,(ix+actor.cell0)
	cp (ix+guard.goal_cell0)
	ret nz
	ld a,(ix+actor.cell1)
	cp (ix+guard.goal_cell1)
	ret nz
	ld a,(ix+actor.move)
	rra
	ld b,(ix+actor.pos_y)
	ld a,(ix+actor.dpos0)
	jr c,tank_axis
	ld b,(ix+actor.pos_x)
	ld a,(ix+actor.dpos1)
tank_axis:
	rla
	ld a,(ix+guard.goal)
	jr c,tank_axis_neg
	cp b
	ret nc
	jr tank_leg_done
tank_axis_neg:
	cp b
	ret c
tank_leg_done:
	inc (ix+guard.route_pos)
	dec (ix+actor.state)
	ret
tank_steps:
	defb 0fch,000h,004h,000h,000h,0fch,000h,004h
tank_routes:
	defw tank_route_0,tank_route_1,tank_route_2,tank_route_3
tank_route_0:
	defb 083h,057h,058h,002h,056h,0a4h,001h,046h,054h,082h,046h,028h,083h,046h,098h,001h
	defb 046h,090h,083h,047h,098h,082h,046h,0a6h,000h,046h,058h,082h,046h,024h,083h,046h
	defb 098h,000h,056h,080h,082h,055h,026h,0ffh
tank_route_1:
	defb 081h,036h,094h,083h,036h,038h,081h,026h,094h,080h,036h,0a0h,082h,036h,026h,000h
	defb 036h,020h,0ffh
tank_route_2:
	defb 081h,037h,094h,083h,037h,098h,081h,027h,094h,082h,027h,026h,080h,037h,098h,003h
	defb 037h,058h,000h,037h,020h,0ffh
tank_route_3:
	defb 081h,017h,094h,080h,027h,040h,0ffh
; AD43h. kind_camera. It slides along its track one pixel a frame, along Y here and
; along X in camera_x (sideways set). State 1 slides to one end, state 2 turns it round,
; state 3 holds it while phase is set.
camera_y:
	ld a,(ix+camera.sideways)
	and a
	jp nz,camera_x
	ld a,(ix+actor.state)
	call dispatch_a
	defw camera_step,camera_glide,camera_flip_y,camera_hold
; AD58h. Every kind_camera in state 0 gets its track.
camera_arm:
	ld ix,actors
	ld b,018h
camera_arm_loop:
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_camera
	push bc
	jr nz,camera_arm_next
	ld a,(ix+actor.state)
	and a
	call z,camera_load
camera_arm_next:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz camera_arm_loop
	ret
; AD78h. camera_tracks[pager_index], then the low 6 bits of track, selects a 10-byte track.
; 0 pos_y, 1 pos_x, 2 cell0 and 3 cell1: the near end, kept in near_y to near_cell1.
; 4 and 5 are the far stop, far_y and far_x.
; Direction 0 or 1 uses byte 4 first. Direction 2 or 3 uses byte 5.
; 6 and 7 are the cell the first leg stops on. The saved cell is the return leg.
; 8 is the direction: 0 up, 1 down, 2 left, 3 right, one pixel from camera_vel.
; Direction 0 or 1 sets move to 1. Direction 2 or 3 sets move to 2.
; 9 is the frame, and the direction the camera looks. A set phase stores
; state 3, so the next step holds instead of gliding.
camera_load:
	ld (ix+camera.leg),000h
	ld a,(pager_index)
	ld hl,camera_tracks
	call lookup_word
	ld a,(ix+camera.track)
	and 03fh
	add a,a
	ld b,a
	add a,a
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	ld (ix+actor.pos_y),a
	ld (ix+camera.near_y),a
	ld (ix+actor.pos_y_frac),000h
	inc hl
	ld a,(hl)
	ld (ix+actor.pos_x),a
	ld (ix+camera.near_x),a
	ld (ix+actor.pos_x_frac),000h
	inc hl
	ld a,(hl)
	ld (ix+actor.cell0),a
	ld (ix+camera.near_cell0),a
	inc hl
	ld a,(hl)
	ld (ix+actor.cell1),a
	ld (ix+camera.near_cell1),a
	inc hl
	ld a,(hl)
	ld (ix+camera.far_y),a
	inc hl
	ld a,(hl)
	ld (ix+camera.far_x),a
	inc hl
	ld a,(hl)
	ld (ix+camera.far_cell0),a
	ld (ix+guard.goal_cell0),a
	inc hl
	ld a,(hl)
	ld (ix+camera.far_cell1),a
	ld (ix+guard.goal_cell1),a
	inc hl
	ld a,(hl)
	ld c,a
	cp 002h
	ld b,(ix+camera.far_y)
	jr c,camera_axis
	ld b,(ix+camera.far_x)
camera_axis:
	ld (ix+guard.goal),b
	ld de,camera_vel
	push hl
	call bank_04_05.dpos_load
	pop hl
	inc hl
	ld a,(hl)
	ld (ix+actor.frame),a
	ld a,(ix+actor.move)
	ld (ix+camera.route_move),a
	ld a,(phase)
	and a
	ret z
	ld a,(ix+actor.kind)
	ld (ix+actor.state),003h
	ret
; AE03h. Clears move. A set phase returns, so the camera stays put.
; The player's cell returns too. Otherwise the state comes back from +28h
; and move from +16h.
camera_hold:
	ld (ix+actor.move),000h
	ld a,(phase)
	and a
	ret nz
	call bank_04_05.actor_cell
	ret z
	ld a,(ix+camera.kept_state)
	ld (ix+actor.state),a
	ld a,(ix+camera.route_move)
	ld (ix+actor.move),a
	ret
; AE1Dh. Carry from goal_reached means the stop cell and the axis limit are
; both reached, so the state advances into the turn.
camera_glide:
	call bank_04_05.goal_reached
	ret nc
camera_step:
	inc (ix+actor.state)
	ret
; AE25h. Reverses the Y delta. The limit and the stop cell swap with the
; other end of the track, and the state returns to the glide.
camera_flip_y:
	call bank_04_05.dpos_y_negate
	ld b,(ix+camera.near_y)
	ld c,(ix+camera.far_y)
camera_swap:
	ld (ix+actor.state),001h
	ld a,(ix+camera.leg)
	inc (ix+camera.leg)
	rra
	ld d,(ix+camera.near_cell0)
	ld e,(ix+camera.near_cell1)
	jr nc,camera_swap_set
	ld b,c
	ld d,(ix+camera.far_cell0)
	ld e,(ix+camera.far_cell1)
camera_swap_set:
	ld (ix+guard.goal),b
	ld (ix+guard.goal_cell0),d
	ld (ix+guard.goal_cell1),e
	ret
; AE52h. The same along X.
camera_x:
	ld a,(ix+actor.state)
	call dispatch_a
	defw camera_step,camera_glide,camera_flip_x,camera_hold
; AE60h. Reverses the X delta and swaps to the other end of the track.
camera_flip_x:
	call bank_04_05.dpos_x_negate
	ld b,(ix+camera.near_x)
	ld c,(ix+camera.far_x)
	jr camera_swap
; One pixel per frame: up, down, left, right. dpos_load copies four bytes.
camera_vel:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,001h
sleepers_draw_4f:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	ret nz
; AE81h. Draws the guards asleep, frame 0. Those of cell1 9 only while the room is lit,
; or with night vision.
sleepers_draw:
	ld ix,actors
	ld b,018h
sleepers_loop:
	push bc
	ld a,(ix+actor.kind)
	cp kind_guard_sleep
	jr nz,sleepers_next
	call bank_04_05.actor_cell
	jr nz,sleepers_next
	ld a,(ix+actor.cell1)
	cp 009h
	jr nz,sleepers_draw_one
	ld a,(equipped_item)
	cp equip_night
	jr z,sleepers_draw_one
	ld a,(dark_4f_0e)
	and a
	jr nz,sleepers_next
sleepers_draw_one:
	ld (ix+actor.frame),000h
	call sleeper_draw
sleepers_next:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz sleepers_loop
	ret
; AEB8h. Draws him on the page that is not shown, in the usual colors.
sleeper_draw_hidden:
	ld de,00706h
; AEBBh. Draws him on the page that is not shown. Nothing when he is on another screen.
sleeper_draw_other:
	call bank_04_05.actor_cell
	ret nz
; AEBFh. The same without the cell test. Those of cell1 9 only while the room is lit, or
; with night vision.
sleeper_draw_other_lit:
	ld a,(ix+actor.cell1)
	cp 009h
	jr nz,sleeper_draw_other_go
	ld a,(equipped_item)
	cp equip_night
	jr z,sleeper_draw_other_go
	ld a,(dark_4f_0e)
	and a
	ret nz
sleeper_draw_other_go:
	ld hl,vram_page
	ld a,(hl)
	push af
	xor 001h
	ld (hl),a
	push hl
	call sleeper_blit
	pop hl
	pop af
	ld (hl),a
	ret
; AEE2h. Draws him in the usual colors.
sleeper_draw:
	ld de,00706h
; AEE5h. Draws the picture of frame. E and D are the two colors (idx0 and idx1).
sleeper_blit:
	ld (idx0),de
	ld a,(ix+actor.frame)
	ld hl,sleeper_pictures
	call lookup_word
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld a,(ix+actor.pos_x)
	sub (hl)
	ld d,a
	inc hl
	ld a,(ix+actor.pos_y)
	sub (hl)
	ld e,a
	inc hl
	call page_6000_0c
	call bank_0c.tiles_blit
	jp page_04_08
; AF0Bh. kind_guard_sleep. A noise makes him turn in his sleep (state 1) until tosses is
; 0. An alert on his screen gets him up.
sleeper_run:
	ld a,(ix+actor.state)
	call dispatch_a
	defw sleeper_none,sleeper_wait_long,sleeper_stir,sleeper_toss,sleeper_alarm,sleeper_get_up
; AF1Dh. 4 to 0Bh frames, as between all his moves.
sleeper_wait_long:
	call sleeper_new_wait
	jr sleeper_next
; AF22h. First picture. tosses starts at 8.
sleeper_stir:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.frame),001h
	call sleeper_draw_hidden
	ld (ix+sleeper.tosses),008h
sleeper_next:
	call sleeper_new_wait
sleeper_advance:
	inc (ix+actor.state)
sleeper_none:
	ret
; AF38h. timer is 4 to 0Bh.
sleeper_new_wait:
	call rand_byte
	and 007h
	add a,004h
	ld (ix+actor.timer),a
	ret
; AF43h. The next picture from sleeper_toss_frames. At 0 he lies as before.
sleeper_toss:
	dec (ix+actor.timer)
	ret nz
	dec (ix+sleeper.tosses)
	jr z,sleeper_settle
	call sleeper_new_wait
	ld a,(ix+sleeper.tosses)
	and 003h
	ld hl,sleeper_toss_frames
	call add_hl_a
	ld a,(hl)
	ld (ix+actor.frame),a
	jp sleeper_draw_hidden
sleeper_settle:
	xor a
	ld (ix+actor.state),a
	ld (ix+actor.frame),a
	jp sleeper_draw_hidden
sleeper_toss_frames:
	defb 002h,003h,002h,004h
; AF6Fh. On his screen with phase 2 or more he gets up. Below that he sleeps on.
sleeper_alarm:
	call bank_04_05.actor_cell
	ret nz
	ld a,(phase)
	cp phase_alert
	jr nc,sleeper_advance
	ld (ix+actor.state),000h
	ret
; AF7Fh. Beside the bed he becomes kind_guard.
sleeper_get_up:
	ld (ix+actor.frame),005h
	ld de,00100h
	call sleeper_draw_other
	ld a,(ix+actor.pos_y)
	add a,008h
	ld (ix+actor.pos_y),a
	ld a,(ix+actor.pos_x)
	sub 014h
	ld (ix+actor.pos_x),a
	ld (ix+actor.kind),kind_guard
	xor a
	ld (ix+actor.state),a
	ld (ix+actor.frame),a
	jp bank_04_05.actor_colors
; By frame: asleep (0), four pictures of him tossing (1 to 4), and the empty bed (5).
; Each is tiles wide and high, X and Y of the corner before his place, then the tiles.
sleeper_pictures:
	defw sleeper_picture_0,sleeper_picture_1,sleeper_picture_2,sleeper_picture_3,sleeper_picture_4,sleeper_picture_5
sleeper_picture_0:
	defb 003h,004h,00ch,00fh,00fh,011h,010h,001h,002h,003h,004h,005h,006h,007h,008h,009h
sleeper_picture_1:
	defb 003h,002h,00ch,00fh,00dh,012h,00eh,00ah,00bh,00ch
sleeper_picture_2:
	defb 001h,001h,004h,00fh,012h
sleeper_picture_3:
	defb 001h,001h,004h,00fh,014h
sleeper_picture_4:
	defb 001h,001h,004h,00fh,013h
sleeper_picture_5:
	defb 003h,004h,00ch,00fh,0bch,0bdh,0beh,095h,087h,096h,086h,086h,088h,086h,086h,088h
; AFECh. kind_naval_mine. It bobs. Hit, it plays song 15h, blinks for 10h frames and is
; gone.
naval_mine_run:
	ld a,(ix+actor.state)
	call dispatch_a
	defw naval_mine_start,naval_mine_bob,naval_mine_hit,naval_mine_blast
; AFFAh. The other picture every 4 to 0Bh frames.
naval_mine_bob:
	dec (ix+actor.timer)
	ret nz
	call bank_04_05.walk_frame_flip
	jr naval_mine_wait
; B003h. First wait.
naval_mine_start:
	call naval_mine_next
naval_mine_wait:
	call rand_byte
	and 007h
	add a,004h
	ld (ix+actor.timer),a
	ret
; B011h. Frame 2 and song 15h.
naval_mine_hit:
	ld (ix+actor.frame),002h
	ld (ix+actor.timer),010h
	call sfx_explosion_2
; B01Ch. The next state.
naval_mine_next:
	inc (ix+actor.state)
	ret
; B020h. Colors sprite A, counted from 1, with C: 10h rows of sprite_color.
naval_mine_color:
	dec a
	ld hl,sprite_color+0a0h
	add a,a
	add a,a
	add a,a
	add a,a
	call add_hl_a
	ld a,c
	ld bc,0000fh
	jp fill_with
; B032h. Colours 7 and 0Ah in turn.
naval_mine_blast:
	dec (ix+actor.timer)
	jp z,bank_04_05.actor_remove
	ld a,(ix+actor.sprite_slots)
	ld c,007h
	call naval_mine_color
	ld a,(ix+actor.sprite_slots+1)
	ld c,00ah
	call naval_mine_color
	ld a,(ix+actor.timer)
	rra
	jp c,bank_04_05.walk_frame_flip
	ret
; B050h. The guards' routes: a list for each zone, and guard.route picks one in it
; (route_find). A leg is three bytes: the way, the screen it ends on (cell0 and
; cell1), and Y or X there. In the way, bits 0 and 1 are up, down, left, right, and
; bit 6 makes him look about at the end. A byte with bit 7 is a stop: he turns that
; way and looks about. After FFh the route starts again.
guard_routes:
	defw routes_ext,routes_1f,routes_2f,routes_3f,routes_4f,routes_b1,routes_rear,routes_rear
	defw routes_ext,routes_tower_ext,routes_tower_rear,routes_floor_1,routes_ext,routes_floor_20
; Zanzibar exterior. B3 and Tower floor 10 have this list too, but nobody there walks a
; route.
routes_ext:
	defw route_ext_0,route_ext_1,route_ext_2,route_ext_3,route_ext_4,route_ext_5,route_ext_6,route_ext_7
	defw route_ext_8,route_ext_9
; Zanzibar 1F.
routes_1f:
	defw route_1f_0,route_1f_1,route_1f_2,route_1f_3,route_1f_4,route_1f_5,route_1f_7,route_1f_7
	defw route_1f_8,route_1f_9,route_1f_10,route_1f_11,route_1f_13,route_1f_13,route_1f_14,route_1f_15
; Zanzibar 2F.
routes_2f:
	defw route_2f_0,route_2f_1,route_2f_2,route_2f_3,route_2f_4
; Zanzibar 3F.
routes_3f:
	defw route_3f_0,route_3f_1,route_3f_2,route_3f_3,route_3f_4,route_3f_5,route_3f_6,route_3f_7
	defw route_3f_8,route_3f_9
; Zanzibar 4F.
routes_4f:
	defw route_4f_0,route_4f_2,route_4f_2,route_4f_3,route_4f_4,route_4f_5,route_4f_6,route_4f_7
; Zanzibar B1.
routes_b1:
	defw route_b1_0,route_b1_1,route_b1_2,route_b1_3,route_b1_4,route_b1_5,route_b1_6,route_b1_7
	defw route_b1_8,route_b1_9
; Zanzibar rear. B2 has this list too, and no guards.
routes_rear:
	defw route_rear_0,route_rear_1,route_rear_2,route_rear_3,route_rear_4
; Tower exterior.
routes_tower_ext:
	defw route_tower_ext_0,route_tower_ext_1,route_tower_ext_2,route_tower_ext_3,route_tower_ext_4
; Tower rear.
routes_tower_rear:
	defw route_tower_rear_0,route_tower_rear_1,route_tower_rear_2,route_tower_rear_3,route_tower_rear_4,route_tower_rear_5,route_tower_rear_6,route_tower_rear_7
	defw route_tower_rear_8,route_tower_rear_9,route_tower_rear_10,route_tower_rear_11,route_tower_rear_12,route_tower_rear_13,route_tower_rear_14
; Tower floor 1.
routes_floor_1:
	defw route_floor_1_0,route_floor_1_1,route_floor_1_2,route_floor_1_3,route_floor_1_4
; Tower floor 20.
routes_floor_20:
	defw route_floor_20_0,route_floor_20_1,route_floor_20_2,route_floor_20_3
; The guard who starts on cell (3, 8).
route_ext_0:
	defb 001h,028h,0a4h,002h,027h,074h,080h,042h,027h,017h,000h,027h,06fh,003h,027h,06ch
	defb 081h,003h,028h,030h,001h,028h,080h,043h,028h,069h,040h,038h,0adh,002h,038h,02bh
	defb 0ffh
; The guard who starts on cell (2, 6).
route_ext_1:
	defb 041h,026h,07ah,043h,027h,073h,041h,027h,0a9h,002h,026h,09ch,000h,036h,0adh,002h
	defb 036h,06ah,001h,026h,02bh,083h,042h,026h,029h,0ffh
; The guard who starts on cell (3, 6).
route_ext_2:
	defb 001h,036h,0b0h,003h,036h,04ch,000h,036h,07bh,003h,036h,0abh,001h,026h,038h,003h
	defb 028h,00bh,000h,038h,070h,003h,038h,088h,000h,038h,030h,001h,038h,069h,002h,038h
	defb 016h,001h,028h,036h,002h,026h,0b5h,000h,036h,080h,002h,036h,050h,083h,001h,036h
	defb 0b0h,002h,036h,030h,080h,002h,036h,017h,000h,036h,060h,0ffh
; The guard who starts on cell (3, 8).
route_ext_3:
	defb 002h,037h,0afh,001h,037h,0aeh,002h,037h,06fh,080h,002h,037h,015h,000h,037h,03ah
	defb 002h,036h,036h,041h,036h,060h,000h,036h,03ah,003h,037h,012h,001h,037h,0a9h,003h
	defb 037h,0aah,000h,037h,02ch,003h,038h,06ch,081h,0ffh
; The guard who starts on cell (3, 7).
route_ext_4:
	defb 002h,037h,036h,083h,001h,037h,074h,003h,037h,074h,081h,003h,037h,08ah,082h,000h
	defb 037h,033h,0ffh
; The guard who starts on cell (4, 8).
route_ext_5:
	defb 002h,048h,070h,080h,002h,048h,013h,001h,048h,0ach,003h,048h,0a5h,080h,002h,048h
	defb 013h,000h,048h,054h,003h,048h,08ch,0ffh
; The guard who starts on cell (4, 7).
route_ext_6:
	defb 042h,047h,05fh,003h,047h,0a7h,001h,047h,0aah,002h,047h,06fh,003h,047h,0a6h,000h
	defb 047h,079h,0ffh
; The guard who starts on cell (4, 7).
route_ext_7:
	defb 043h,047h,083h,042h,047h,034h,0ffh
; The guard who starts on cell (4, 6).
route_ext_8:
	defb 002h,046h,07bh,040h,046h,058h,043h,047h,058h,002h,046h,09ah,041h,046h,0abh,003h
	defb 046h,0a3h,0ffh
; The guard who starts on cell (4, 6).
route_ext_9:
	defb 000h,046h,05ah,081h,002h,046h,016h,083h,041h,046h,099h,000h,046h,05ah,003h,046h
	defb 043h,082h,041h,046h,0a5h,0ffh
; The guard who starts on cell (1, 7).
route_1f_0:
	defb 002h,016h,020h,000h,016h,020h,003h,016h,0a0h,081h,003h,017h,09eh,081h,003h,018h
	defb 0a7h,001h,018h,076h,002h,017h,059h,080h,0ffh
; The guard who starts on cell (1, 6).
route_1f_1:
	defb 041h,016h,093h,043h,017h,09ch,000h,017h,020h,002h,017h,05ah,081h,042h,016h,09dh
	defb 0ffh
; The guard who starts on cell (2, 5).
route_1f_2:
	defb 000h,025h,03ah,082h,000h,035h,034h,042h,035h,026h,003h,035h,0a9h,040h,045h,099h
	defb 001h,025h,02eh,002h,025h,06bh,003h,025h,0a9h,041h,025h,05dh,0ffh
; The guard who starts on cell (4, 5).
route_1f_3:
	defb 000h,045h,031h,002h,045h,035h,001h,045h,0aah,002h,045h,016h,001h,035h,076h,003h
	defb 035h,02ch,041h,025h,06dh,000h,035h,079h,002h,035h,015h,000h,035h,036h,083h,000h
	defb 045h,0b0h,003h,045h,02bh,000h,045h,031h,003h,045h,0a8h,041h,045h,05dh,0ffh
; The guard who starts on cell (2, 8).
route_1f_4:
	defb 002h,027h,092h,040h,027h,0a0h,002h,026h,0b5h,001h,026h,0b6h,002h,026h,04ch,000h
	defb 026h,080h,002h,026h,013h,000h,046h,061h,003h,047h,010h,001h,047h,077h,003h,047h
	defb 06ah,000h,047h,061h,003h,048h,00bh,000h,048h,03eh,003h,048h,0ach,001h,028h,058h
	defb 002h,028h,096h,001h,028h,0b5h,0ffh
; The guard who starts on cell (2, 6).
route_1f_5:
	defb 003h,027h,0abh,001h,027h,08fh,003h,028h,06ch,000h,028h,019h,002h,028h,055h,040h
	defb 048h,099h,002h,046h,0b4h,000h,046h,07bh,002h,046h,056h,001h,036h,035h,003h,036h
	defb 069h,041h,026h,070h,0ffh
; The guard who starts on cell (4, 8); numbers 6h and 7h are the same.
route_1f_7:
	defb 002h,048h,059h,001h,038h,05ch,003h,038h,08bh,000h,048h,059h,0ffh
; The guard who starts on cell (3, 8).
route_1f_8:
	defb 002h,037h,0b4h,000h,037h,033h,002h,037h,015h,001h,037h,0ach,003h,037h,0aah,000h
	defb 037h,073h,043h,038h,050h,0ffh
; The guard who starts on cell (4, 6).
route_1f_9:
	defb 042h,046h,02ah,003h,046h,093h,080h,0ffh
; The guard who starts on cell (4, 7).
route_1f_10:
	defb 042h,047h,031h,041h,047h,05dh,000h,047h,02eh,043h,047h,08fh,0ffh
; The guard who starts on cell (5, 9).
route_1f_11:
	defb 001h,059h,0a6h,042h,059h,053h,040h,059h,046h,001h,059h,0a6h,003h,059h,088h,082h
	defb 000h,059h,059h,0ffh
; A guard of room 02h; numbers Ch and Dh are the same.
route_1f_13:
	defb 043h,017h,057h,080h,042h,017h,01bh,080h,0ffh
; The other guard of room 02h.
route_1f_14:
	defb 042h,017h,06bh,080h,043h,017h,0aah,080h,0ffh
; The green beret on patrol, from cell (5, 6).
route_1f_15:
	defb 002h,056h,05bh,001h,056h,090h,002h,055h,098h,000h,055h,030h,003h,056h,056h,001h
	defb 056h,090h,003h,056h,098h,000h,056h,030h,0ffh
; The guard who starts on cell (2, 8).
route_2f_0:
	defb 000h,038h,0ach,002h,038h,078h,000h,038h,04dh,083h,002h,037h,0b6h,001h,037h,0a8h
	defb 042h,037h,08fh,001h,027h,081h,003h,028h,069h,080h,003h,028h,08bh,0ffh
; The guard who starts on cell (2, 6).
route_2f_1:
	defb 043h,027h,02ah,000h,037h,0ach,083h,002h,037h,00eh,040h,037h,08ah,042h,036h,053h
	defb 041h,026h,070h,0ffh
; The guard who starts on cell (4, 6).
route_2f_2:
	defb 001h,036h,034h,003h,036h,050h,041h,036h,086h,003h,037h,009h,000h,037h,02fh,043h
	defb 037h,028h,000h,047h,08dh,083h,002h,046h,031h,0ffh
; The guard who starts on cell (4, 8).
route_2f_3:
	defb 042h,047h,04fh,001h,047h,085h,002h,047h,033h,001h,037h,02ch,003h,037h,0aah,001h
	defb 037h,047h,043h,038h,06ah,000h,048h,04dh,0ffh
; The guard who starts on cell (4, 6).
route_2f_4:
	defb 003h,047h,050h,081h,003h,048h,069h,080h,001h,028h,018h,003h,028h,084h,001h,028h
	defb 082h,002h,026h,056h,000h,036h,033h,002h,036h,032h,040h,046h,07eh,003h,046h,04ah
	defb 000h,046h,04dh,0ffh
; The guard who starts on cell (3, 5).
route_3f_0:
	defb 001h,035h,0abh,083h,001h,025h,093h,003h,026h,089h,000h,036h,0b2h,082h,000h,036h
	defb 032h,002h,035h,035h,0ffh
; The guard who starts on cell (2, 5).
route_3f_1:
	defb 000h,035h,0b2h,082h,040h,035h,03fh,001h,035h,0afh,0c3h,001h,025h,07ch,0ffh
; The guard who starts on cell (3, 6).
route_3f_2:
	defb 001h,036h,0aeh,083h,041h,026h,079h,000h,036h,0b2h,082h,040h,036h,03dh,0ffh
; The guard who starts on cell (5, 6).
route_3f_3:
	defb 041h,056h,0aah,042h,056h,073h,040h,056h,04fh,043h,056h,0abh,0ffh
; Nobody walks this one.
route_3f_4:
	defb 000h,057h,032h,002h,056h,02fh,001h,046h,093h,003h,047h,08eh,0ffh
; The guard with a gas mask who starts on cell (1, 7).
route_3f_5:
	defb 003h,017h,0aah,000h,017h,032h,002h,017h,076h,001h,017h,0ach,0ffh
; The other guard with a gas mask who starts on cell (4, 9).
route_3f_6:
	defb 002h,049h,054h,001h,049h,0ach,003h,049h,080h,002h,049h,054h,000h,049h,034h,003h
	defb 049h,0ach,0ffh
; The guard who starts on cell (3, 9).
route_3f_7:
	defb 041h,039h,060h,040h,039h,050h,0ffh
; The guard who starts on cell (3, 9).
route_3f_8:
	defb 041h,039h,080h,040h,039h,070h,0ffh
; The guard who starts on cell (3, 9).
route_3f_9:
	defb 041h,039h,0a0h,040h,039h,090h,0ffh
; The guard who starts on cell (3, 5).
route_4f_0:
	defb 000h,055h,050h,003h,056h,06bh,001h,056h,091h,083h,041h,046h,03bh,000h,056h,050h
	defb 002h,055h,015h,001h,035h,033h,083h,001h,035h,08bh,083h,0ffh
; The guard who starts on cell (3, 6); numbers 1h and 2h are the same.
route_4f_2:
	defb 001h,036h,0adh,002h,036h,073h,040h,046h,067h,001h,036h,0adh,003h,036h,0adh,000h
	defb 036h,049h,0ffh
; The guard who starts on cell (4, 7).
route_4f_3:
	defb 003h,047h,0aah,082h,040h,047h,050h,042h,046h,07bh,003h,047h,0aah,080h,001h,047h
	defb 0aeh,002h,047h,011h,0ffh
; Natasha, from cell (1, 7).
route_4f_4:
	defb 003h,017h,090h,000h,027h,02fh,003h,028h,02fh,001h,018h,092h,003h,018h,094h,001h
	defb 018h,0a8h,003h,019h,050h,000h,019h,070h,002h,019h,02eh,080h,003h,019h,06fh,000h
	defb 019h,05fh,001h,019h,072h,002h,018h,08ch,000h,028h,030h,002h,027h,02eh,001h,017h
	defb 08eh,0ffh
; The soldier who starts on cell (2, 8).
route_4f_5:
	defb 002h,028h,030h,081h,002h,027h,090h,081h,002h,027h,030h,001h,027h,0a0h,002h,027h
	defb 03bh,082h,001h,017h,08dh,003h,017h,08fh,080h,003h,018h,08ah,080h,000h,018h,071h
	defb 003h,019h,06fh,080h,003h,019h,0ach,001h,019h,0a8h,002h,019h,04dh,000h,019h,074h
	defb 002h,019h,030h,000h,019h,060h,000h,017h,090h,002h,017h,017h,000h,017h,034h,003h
	defb 017h,0a8h,001h,017h,098h,002h,017h,074h,001h,017h,0b8h,001h,019h,06eh,002h,018h
	defb 08eh,000h,028h,034h,081h,0ffh
; The guard who starts on cell (2, 8).
route_4f_6:
	defb 041h,018h,06ah,002h,018h,03bh,081h,000h,028h,07dh,003h,028h,035h,0ffh
; The guard with the trash bag, from cell (5, 7).
route_4f_7:
	defb 003h,057h,0aah,000h,057h,02eh,002h,057h,016h,001h,057h,064h,003h,057h,02ch,080h
	defb 003h,058h,020h,000h,058h,04ch,003h,058h,07bh,080h,002h,057h,0b0h,000h,057h,02dh
	defb 002h,057h,016h,001h,057h,0ach,0ffh
; The guard who starts on cell (4, 6).
route_b1_0:
	defb 001h,036h,036h,082h,083h,001h,026h,027h,003h,026h,06ch,000h,036h,078h,083h,000h
	defb 046h,036h,082h,001h,026h,059h,002h,026h,034h,000h,046h,036h,0ffh
; The guard who starts on cell (2, 7).
route_b1_1:
	defb 041h,027h,053h,001h,027h,0b0h,043h,027h,030h,002h,027h,015h,000h,027h,029h,0ffh
; Nobody walks this one.
route_b1_2:
	defb 042h,037h,060h,043h,037h,079h,0ffh
; Nobody walks this one.
route_b1_3:
	defb 002h,027h,074h,000h,027h,059h,082h,000h,027h,031h,003h,027h,0adh,002h,027h,074h
	defb 041h,027h,08eh,003h,027h,0b0h,0ffh
; The guard who starts on cell (4, 7).
route_b1_4:
	defb 002h,047h,064h,081h,002h,047h,018h,043h,047h,08dh,0ffh
; The guard who starts on cell (2, 8).
route_b1_5:
	defb 003h,028h,06bh,000h,028h,060h,082h,001h,028h,093h,003h,028h,09fh,080h,002h,028h
	defb 076h,001h,028h,0ach,002h,028h,015h,0ffh
; Nobody walks this one.
route_b1_6:
	defb 002h,028h,075h,041h,028h,057h,002h,028h,016h,081h,003h,028h,06ch,081h,000h,028h
	defb 031h,003h,028h,0b1h,0ffh
; The guard who starts on cell (3, 8).
route_b1_7:
	defb 003h,038h,0abh,000h,038h,031h,042h,038h,054h,001h,038h,0abh,082h,000h,038h,091h
	defb 0ffh
; The guard who starts on cell (4, 8).
route_b1_8:
	defb 002h,048h,071h,042h,048h,025h,003h,048h,0aah,0ffh
; The guard who starts on cell (4, 8).
route_b1_9:
	defb 003h,048h,04ah,041h,048h,047h,003h,048h,0abh,080h,081h,002h,048h,056h,081h,000h
	defb 048h,031h,002h,048h,016h,0ffh
; The guard who starts on cell (2, 9).
route_rear_0:
	defb 041h,029h,068h,002h,029h,090h,081h,002h,029h,032h,000h,029h,02fh,041h,029h,068h
	defb 003h,029h,0aeh,000h,029h,033h,0ffh
; The guard who starts on cell (5, 7).
route_rear_1:
	defb 042h,057h,06eh,001h,057h,0abh,083h,002h,057h,03bh,040h,057h,038h,003h,057h,0aah
	defb 0ffh
; The guard who starts on cell (5, 7).
route_rear_2:
	defb 003h,057h,035h,081h,000h,057h,02ch,043h,057h,066h,001h,057h,0afh,083h,002h,057h
	defb 037h,000h,057h,077h,002h,057h,017h,0ffh
; The guard who starts on cell (6, 7).
route_rear_3:
	defb 000h,067h,090h,082h,083h,040h,067h,021h,001h,067h,072h,083h,082h,041h,067h,0a7h
	defb 0ffh
; The guard who starts on cell (6, 7).
route_rear_4:
	defb 001h,067h,073h,082h,041h,067h,08eh,003h,067h,066h,002h,067h,03dh,001h,067h,0b1h
	defb 000h,067h,020h,0ffh
; The guard who starts on cell (1, 6).
route_tower_ext_0:
	defb 000h,016h,05dh,003h,016h,03eh,080h,003h,016h,071h,041h,016h,09ch,002h,016h,017h
	defb 0ffh
; The guard who starts on cell (1, 6).
route_tower_ext_1:
	defb 003h,017h,04fh,041h,017h,074h,000h,017h,059h,083h,002h,016h,0a7h,0ffh
; The guard who starts on cell (1, 8).
route_tower_ext_2:
	defb 041h,018h,073h,000h,018h,05ah,083h,042h,017h,077h,041h,017h,078h,000h,017h,05ah
	defb 003h,018h,032h,0ffh
; The guard who starts on cell (1, 8).
route_tower_ext_3:
	defb 001h,018h,0aeh,042h,018h,06bh,000h,018h,088h,001h,018h,0aeh,042h,018h,036h,003h
	defb 018h,0a7h,000h,018h,05fh,082h,0ffh
; The guard who starts on cell (1, 8).
route_tower_ext_4:
	defb 041h,018h,061h,000h,018h,05ch,083h,0ffh
; The guard who starts on cell (3, 7).
route_tower_rear_0:
	defb 002h,037h,05ch,040h,037h,03eh,041h,037h,07bh,043h,037h,098h,0ffh
; The guard who starts on cell (3, 7).
route_tower_rear_1:
	defb 003h,037h,055h,080h,002h,037h,023h,080h,0ffh
; Nobody walks this one.
route_tower_rear_2:
	defb 003h,049h,056h,080h,043h,04ah,085h,042h,048h,01dh,0ffh
; Nobody walks this one.
route_tower_rear_3:
	defb 001h,05ah,06ch,082h,001h,04ah,091h,042h,04ah,06bh,003h,04ah,0a9h,000h,05ah,033h
	defb 082h,000h,06ah,039h,0ffh
; The guard who starts on cell (6, 8).
route_tower_rear_4:
	defb 003h,068h,032h,001h,058h,056h,003h,058h,052h,001h,048h,053h,083h,002h,048h,017h
	defb 000h,068h,05fh,0ffh
; Nobody walks this one.
route_tower_rear_5:
	defb 001h,049h,026h,002h,049h,026h,081h,002h,048h,072h,040h,058h,075h,003h,059h,02eh
	defb 0ffh
; The guard who starts on cell (5, 10).
route_tower_rear_6:
	defb 002h,059h,072h,081h,000h,069h,092h,082h,003h,06ah,06fh,080h,041h,05ah,073h,0ffh
; The guard who starts on cell (6, 10).
route_tower_rear_7:
	defb 002h,069h,094h,041h,059h,048h,003h,05ah,041h,041h,05ah,073h,000h,05ah,050h,003h
	defb 05ah,04eh,000h,06ah,0b4h,0ffh
; The guard who starts on cell (6, 9).
route_tower_rear_8:
	defb 001h,059h,028h,002h,058h,072h,081h,002h,058h,050h,000h,068h,02ch,002h,068h,01dh
	defb 003h,068h,04dh,001h,058h,027h,003h,059h,00dh,000h,069h,079h,0ffh
; The guard who starts on cell (6, 9).
route_tower_rear_9:
	defb 001h,069h,068h,003h,06ah,02eh,000h,06ah,03dh,083h,001h,06ah,068h,002h,069h,051h
	defb 000h,069h,02ch,082h,0ffh
; The guard who starts on cell (6, 4).
route_tower_rear_10:
	defb 001h,064h,068h,002h,064h,029h,081h,002h,064h,013h,000h,064h,02eh,001h,064h,068h
	defb 003h,064h,08fh,000h,064h,020h,0ffh
; Nobody walks this one.
route_tower_rear_11:
	defb 003h,064h,0a3h,080h,002h,064h,019h,0ffh
; A guard of room 2Eh.
route_tower_rear_12:
	defb 043h,017h,0a0h,042h,017h,020h,0ffh
; The other guard of room 2Eh.
route_tower_rear_13:
	defb 001h,017h,079h,080h,002h,017h,019h,041h,017h,0a0h,000h,017h,079h,003h,017h,0adh
	defb 000h,017h,050h,0ffh
; The guard with a gas mask who starts on cell (4, 9).
route_tower_rear_14:
	defb 003h,049h,080h,081h,002h,049h,050h,081h,0ffh
; The guard who starts on cell (2, 8).
route_floor_1_0:
	defb 000h,038h,095h,003h,038h,08bh,000h,048h,075h,042h,048h,034h,001h,038h,095h,003h
	defb 038h,064h,041h,028h,03ah,0ffh
; The guard who starts on cell (4, 8).
route_floor_1_1:
	defb 002h,048h,033h,000h,048h,051h,002h,046h,017h,001h,026h,0a8h,003h,027h,0aah,000h
	defb 047h,0afh,002h,046h,057h,001h,026h,047h,003h,027h,06bh,000h,037h,0afh,002h,036h
	defb 093h,000h,036h,030h,003h,037h,00ah,001h,037h,047h,003h,037h,06ah,002h,037h,015h
	defb 000h,037h,02eh,002h,036h,095h,001h,036h,0a3h,003h,037h,06bh,001h,027h,047h,002h
	defb 026h,054h,000h,046h,0aeh,003h,047h,0ach,001h,027h,0a8h,002h,026h,015h,000h,046h
	defb 04eh,003h,048h,02ch,001h,048h,063h,003h,048h,08fh,0ffh
; The guard who starts on cell (4, 7).
route_floor_1_2:
	defb 001h,047h,04fh,002h,046h,016h,001h,026h,0adh,003h,027h,0aah,000h,047h,0b0h,002h
	defb 046h,056h,001h,026h,052h,003h,027h,06bh,000h,037h,0b2h,002h,036h,094h,000h,036h
	defb 032h,003h,037h,00bh,001h,037h,050h,003h,037h,05eh,002h,037h,015h,000h,037h,034h
	defb 002h,036h,096h,001h,036h,0aeh,003h,037h,06bh,001h,027h,052h,002h,026h,055h,000h
	defb 046h,0afh,003h,047h,0ach,001h,027h,0adh,002h,026h,013h,000h,046h,053h,003h,047h
	defb 02eh,000h,047h,02ch,0ffh
; The guard who starts on cell (4, 6).
route_floor_1_3:
	defb 002h,046h,017h,001h,026h,0b0h,003h,027h,0ach,000h,047h,0b5h,002h,046h,056h,001h
	defb 026h,04dh,003h,027h,06bh,000h,037h,0b7h,002h,036h,096h,000h,036h,03ch,003h,037h
	defb 00ah,001h,037h,057h,003h,037h,041h,002h,037h,013h,000h,037h,03ch,002h,036h,096h
	defb 001h,036h,0afh,003h,037h,06bh,001h,027h,048h,002h,026h,055h,000h,046h,0b5h,003h
	defb 047h,0abh,001h,027h,0afh,002h,026h,015h,000h,046h,05bh,003h,046h,040h,0ffh
; The guard of room 32h.
route_floor_1_4:
	defb 003h,017h,0adh,080h,001h,017h,0b0h,002h,017h,013h,000h,017h,079h,043h,017h,050h
	defb 002h,017h,013h,080h,001h,017h,0b0h,003h,017h,0afh,000h,017h,079h,042h,017h,088h
	defb 0ffh
; The guard who starts on cell (3, 7).
route_floor_20_0:
	defb 002h,037h,014h,080h,003h,037h,0aeh,002h,037h,070h,0ffh
; The guard who starts on cell (5, 7).
route_floor_20_1:
	defb 001h,047h,054h,082h,043h,047h,08ch,001h,047h,0afh,082h,001h,037h,053h,082h,000h
	defb 047h,054h,002h,047h,053h,040h,057h,0aah,0ffh
; The guard who starts on cell (5, 7).
route_floor_20_2:
	defb 000h,057h,04fh,003h,058h,054h,041h,058h,089h,002h,058h,097h,001h,058h,0adh,002h
	defb 058h,02eh,000h,058h,065h,002h,057h,019h,001h,057h,089h,002h,057h,010h,0ffh
; The guard who starts on cell (4, 8).
route_floor_20_3:
	defb 001h,048h,0ach,080h,042h,047h,0a2h,003h,048h,06ch,000h,048h,05bh,082h,001h,048h
	defb 080h,0ffh
; The routes of the children, by guard.route.
child_routes:
	defw child_route_0,child_route_1,child_route_2,child_route_3,child_route_4,child_route_5,child_route_6,child_route_7
	defw child_route_8,child_route_9,child_route_10,child_route_11
; Zanzibar 4F, from cell (2, 5).
child_route_11:
	defb 002h,025h,069h,003h,025h,0a6h,0ffh
; Zanzibar B2, from cell (2, 7).
child_route_0:
	defb 001h,027h,055h,002h,026h,0abh,000h,036h,04bh,001h,026h,055h,003h,027h,015h,000h
	defb 027h,02ch,0ffh
; Zanzibar B2, from cell (4, 7).
child_route_1:
	defb 002h,046h,076h,001h,046h,0afh,000h,046h,06eh,003h,047h,04eh,0ffh
; Zanzibar B2, from cell (B, 6).
child_route_2:
	defb 002h,0b5h,07eh,000h,0b5h,025h,003h,0b5h,0a5h,001h,0b5h,04dh,003h,0b6h,05dh,0ffh
; Zanzibar B2, from cell (C, 7).
child_route_3:
	defb 001h,0c7h,0ach,000h,0c7h,029h,0ffh
; Zanzibar B2, from cell (B, 9).
child_route_4:
	defb 002h,0b9h,013h,003h,0b9h,08ch,0ffh
; Zanzibar rear, from cell (2, 8).
child_route_5:
	defb 001h,028h,056h,000h,028h,04ah,0ffh
; Zanzibar rear, from cell (1, 9).
child_route_6:
	defb 002h,019h,07ch,003h,019h,0a1h,0ffh
; Tower floor 10, from cell (3, 8).
child_route_7:
	defb 002h,038h,019h,003h,038h,0a9h,0ffh
; Tower floor 10, from cell (3, 7).
child_route_8:
	defb 003h,038h,08ch,002h,037h,010h,0ffh
; Tower floor 10, from cell (4, 8).
child_route_9:
	defb 002h,047h,010h,003h,048h,0ach,0ffh
; Tower floor 10, from cell (4, 7).
child_route_10:
	defb 003h,048h,0a8h,002h,047h,010h,0ffh
; The sprite colors of each kind of actor, by kind minus 1. One list for each of its
; sprites, packed. The last word has no kind. In a color, 40h is the CC bit: the sprite
; mixes with the one before it.
kind_colors:
	defw guard_colors,beret_colors,beret_colors,mask_colors,mask_colors,guard_colors,mask_colors,guard_colors
	defw guard_colors,guard_colors,sauna_man_colors,guard_colors,00000h,00000h,00000h,boy_colors
	defw girl_colors,hamster_colors,naval_mine_colors,tank_colors,pigeon_colors,pigeon_colors,pigeon_shadow_colors,bag_colors
	defw bag_colors
; BA2Fh. The guards of Zanzibar 3F and the upper half of the Tower rear, who wear gas
; masks (guards_masked).
guard_colors_masked:
	defw colors_mask_upper_a,colors_mask_upper_b,colors_solid_03,colors_solid_4c
; A red beret: the upper half in two sprites, then the lower.
guard_colors:
	defw colors_guard_upper_a,colors_guard_upper_b,colors_solid_03,colors_solid_4c
; The three kinds who always wear a gas mask. The same as guard_colors_masked.
mask_colors:
	defw colors_mask_upper_a,colors_mask_upper_b,colors_solid_03,colors_solid_4c
; A green beret.
beret_colors:
	defw colors_guard_upper_a,colors_beret_upper_b,colors_solid_03,colors_solid_4c
bag_colors:
	defw colors_solid_07,colors_solid_48
naval_mine_colors:
	defw colors_solid_07,colors_solid_49
boy_colors:
	defw colors_boy_a,colors_boy_b
girl_colors:
	defw colors_girl_a,colors_girl_b
; The fifth is the black dot.
sauna_man_colors:
	defw colors_sauna_man_a,colors_sauna_man_b,colors_solid_0b,colors_solid_4c,colors_solid_0f
pigeon_shadow_colors:
	defw colors_solid_0f
; kind_camera and kind_pigeon. White, then the grey body.
pigeon_colors:
	defw colors_solid_07,colors_solid_48
hamster_colors:
	defw colors_solid_03,colors_solid_4c
tank_colors:
	defw colors_solid_07,colors_solid_48,colors_solid_07,colors_solid_48,colors_solid_07,colors_solid_48,colors_solid_0b,colors_solid_4c
	defw colors_solid_0b,colors_solid_4c,colors_solid_0b,colors_solid_4c,colors_solid_0b,colors_solid_4c,colors_solid_0b,colors_solid_4c
	defw colors_solid_0b,colors_solid_4c
colors_guard_upper_a:
	defb 081h,003h,003h,007h,002h,00bh,004h,003h,003h,00bh,003h,003h,000h
colors_guard_upper_b:
	defb 081h,04ch,003h,04ah,00ch,04ch,000h
colors_beret_upper_b:
	defb 081h,04ch,003h,04eh,00ch,04ch,000h
colors_solid_03:
	defb 010h,003h,000h
colors_solid_4c:
	defb 010h,04ch,000h
colors_solid_07:
	defb 010h,007h,000h
colors_solid_49:
	defb 010h,049h,000h
colors_solid_0f:
	defb 010h,00fh,000h
colors_boy_a:
	defb 003h,00dh,08dh,003h,00bh,003h,007h,007h,00bh,009h,00ch,00ch,00bh,00dh,00dh,000h
	defb 000h
colors_boy_b:
	defb 083h,04eh,04ah,04ah,003h,04ch,002h,04bh,084h,04ch,04eh,04bh,04bh,003h,04eh,081h
	defb 040h,000h
colors_girl_a:
	defb 005h,00bh,003h,007h,002h,00ah,086h,003h,00bh,00bh,00ah,00bh,000h,000h
colors_girl_b:
	defb 006h,04ch,002h,04ah,002h,047h,003h,04ch,083h,04dh,04ch,040h,000h
colors_sauna_man_a:
	defb 081h,00bh,003h,007h,002h,00bh,002h,007h,008h,00bh,000h
colors_sauna_man_b:
	defb 081h,04ch,003h,04ah,082h,04ch,047h,00ah,04ch,000h
colors_solid_0b:
	defb 010h,00bh,000h
colors_solid_48:
	defb 010h,048h,000h
; BB1Ah, BB2Ch. Color rows of the two follower_b sprites. colors_follower_b unpacks them.
follower_b_colors_a:
	defb 085h,007h,00bh,007h,007h,00bh,00bh,007h,086h,048h,04ch,04bh,04ch,04ch,04bh
	defb 00ah,048h,000h
follower_b_colors_b:
	defb 00ah,007h,006h,003h,00ah,048h,006h,04ch,000h
colors_mask_upper_a:
	defb 008h,007h,002h,003h,003h,00bh,003h,003h,000h
colors_mask_upper_b:
	defb 004h,048h,081h,04ah,003h,048h,008h,04ch,000h
follower_a_colors_upper:
	defb 008h,00bh,083h,007h,00bh,007h,003h
	defb 00bh,002h,003h,004h,04ch,081h,04eh,004h,04ch,084h,047h,048h,047h,047h,003h,04ch
	defb 000h
follower_a_colors_lower:
	defb 010h,003h,010h,04ch,000h
follower_a_colors_upper_5:
	defb 003h,000h,006h,00bh,002h,007h,085h,00bh,007h,00bh
	defb 007h,007h,003h,040h,003h,04ch,081h,04eh,004h,04ch,085h,047h,04ch,04ch,048h,048h
	defb 000h
follower_c_colors_upper:
	defb 088h,00dh,00bh,00bh,00dh,00dh,00bh,003h,00bh,003h,00dh,004h,00bh,08ah,00dh
	defb 04eh,04ch,04ch,04bh,04bh,04ch,04ch,04eh,04bh,004h,04eh,083h,04ch,04eh,04bh,000h
follower_c_colors_lower:
	defb 008h,00dh,008h,003h,003h,043h,006h,04eh,007h,04ch,000h
; BBA9h. The tracks of each zone, 10 bytes a track (camera_load). The zones from 0Eh
; on have no camera, and their words point behind the last track.
camera_tracks:
	defw camera_tracks_1f,camera_tracks_1f,camera_tracks_3f,camera_tracks_3f,camera_tracks_4f,camera_tracks_b1,camera_tracks_rear,camera_tracks_rear
	defw camera_tracks_rear,camera_tracks_rear,camera_tracks_rear,camera_tracks_floor_20,camera_tracks_floor_20,camera_tracks_floor_20,truck_ride_tick,truck_ride_tick
	defw truck_ride_tick,truck_ride_tick,truck_ride_tick,truck_ride_tick
; Pagers 0 and 1. Zanzibar 1F spawns both.
; Screen 0Eh, cell (4,5). Y 79h to 40h at X 1Ch. Looks right.
camera_tracks_1f:
	defb 079h,01ch,004h,005h,040h,01ch,004h,005h,000h,003h
; Screen 0Ah, cell (3,6), down onto screen 05h, cell (2,6). X 83h. Looks left.
	defb 029h,083h,003h,006h,03ah,083h,002h,006h,001h,002h
; Pagers 2 and 3. Zanzibar 3F spawns both. The first reverses X.
; Screen 07h, cell (2,9). X 10h to B0h at Y 1Eh. Looks down.
camera_tracks_3f:
	defb 01eh,010h,002h,009h,01eh,0b0h,002h,009h,003h,001h
; Screen 14h, cell (5,9). Y 20h to B0h at X A7h. Looks left.
	defb 020h,0a7h,005h,009h,0b0h,0a7h,005h,009h,001h,002h
; Pager 4. Zanzibar 4F.
; Screen 15h, cell (5,6). Y 50h to 18h at X 87h, the right wall. Looks left.
camera_tracks_4f:
	defb 050h,087h,005h,006h,018h,087h,005h,006h,000h,002h
; Screen 0Dh, cell (3,8), up onto screen 12h, cell (4,8). X 1Bh. Looks right.
	defb 0b0h,01bh,003h,008h,018h,01bh,004h,008h,000h,003h
; Pager 5. Zanzibar B1.
; Screen 06h, cell (4,6), down onto screen 03h, cell (3,6). X 9Bh. Looks right.
camera_tracks_b1:
	defb 01bh,09bh,004h,006h,03bh,09bh,003h,006h,001h,003h
; Screen 00h, cell (2,6). Y 12h to 79h at X 1Bh. Looks right.
	defb 012h,01bh,002h,006h,079h,01bh,002h,006h,001h,003h
; Screen 03h, cell (3,6), down onto screen 00h, cell (2,6). X 9Bh. Looks right.
	defb 090h,09bh,003h,006h,070h,09bh,002h,006h,001h,003h
; Pagers 06h through 0Ah. gfx_id 31h arms both, on tower rear screen 01h, cell (1,7).
; Y 15h to 7Ah at X 1Ah. Looks right.
camera_tracks_rear:
	defb 015h,01ah,001h,007h,07ah,01ah,001h,007h,001h,003h
; Y 5Ah to 15h at X A9h. Looks left.
	defb 05ah,0a9h,001h,007h,015h,0a9h,001h,007h,000h,002h
; Pagers 0Bh through 0Dh. Tower floor 20 spawns both, and they reverse X.
; Screen 02h, cell (4,6), right onto screen 03h, cell (4,7). Y 1Eh. Looks down.
camera_tracks_floor_20:
	defb 01eh,089h,004h,006h,01eh,039h,004h,007h,003h,001h
; Screen 04h, cell (4,8), left onto screen 03h, cell (4,7). Y 7Eh. Looks down.
	defb 07eh,020h,004h,008h,07eh,0a9h,004h,007h,002h,001h
; BC53h. The truck ride. seq_id 6 runs this once a frame, from play_truck_ride, in place
; of the live frame. truck_ride_step advances the ride. While truck_ride_on is
; set it draws the sprite pair and the lists with truck_ride_draw.
truck_ride_tick:
	call truck_ride_step
	ld a,(truck_ride_on)
	or a
	ret z
	jp truck_ride_draw
; BC5Eh. Dispatches truck_ride_state.
truck_ride_step:
	ld a,(truck_ride_state)
	call dispatch_a
	defw truck_ride_init,truck_ride_set_y,truck_ride_box_a,truck_ride_box_a_end,truck_ride_shake,truck_ride_box_b,truck_ride_box_b_end,truck_ride_scroll
	defw truck_ride_end
; BC76h. Step 0. Sets truck_ride_y to FFh and landing_belt_due to 1, redraws the picture,
; draws the frame, and sets pos_y to A8h and pos_x to 60h. landing_belt_due stays set
; for the whole ride, because play_truck_ride does not run the belt handler. The first
; live frame after the ride clears it and scans. A8h is below room 32's
; belt, whose Y1 is 9Bh.
truck_ride_init:
	ld a,0ffh
	ld (truck_ride_y),a
	ld hl,landing_belt_due
	ld (hl),001h
	call screen_off
	call truck_tiles_load_08
	call clear_sprites
	call clear_sat
	call truck_inside_draw_08
	call truck_colors_08
	ld hl,00000h
	ld d,h
	ld e,l
	ld bc,0c0c0h
	call hmmm_from_other
	ld de,060a8h
	ld hl,pos_y
	ld (hl),e
	inc hl
	inc hl
	ld (hl),d
	call radar_blank_08
	call radar_frame_draw
	call radar_column_in
	call vdp_wait
	call screen_on
; BCB6h. The next step.
truck_ride_next:
	ld hl,truck_ride_state
	inc (hl)
	ret
; BCBBh. Step 1. The people start at 70h.
truck_ride_set_y:
	ld a,070h
	ld (truck_ride_y),a
	jr truck_ride_next
; BCC2h. Step 2. A box, with what is under it kept, and the first line in it for 40h
; frames.
truck_ride_box_a:
	ld hl,03024h
	ld bc,06010h
	push hl
	push bc
	call truck_ride_box_save
	pop bc
	pop hl
	call truck_ride_box_draw
	ld hl,truck_ride_text_a
	ld de,03828h
	call list_blit
	ld hl,truck_ride_wait
	ld (hl),040h
	jr truck_ride_next
; BCE2h. Keeps what is under the box at HL, on the other page at (30h, E0h).
truck_ride_box_save:
	ld de,030e0h
	ld a,(vram_page)
	and 001h
; BCEAh. A is the two pages, for hmmm.
truck_ride_box_copy:
	jp hmmm
; BCEDh. The box goes.
truck_ride_box_restore:
	ld de,03024h
	ld hl,030e0h
	ld bc,06010h
	ld a,(vram_page)
	rlca
	rlca
	and 00ch
	jr truck_ride_box_copy
; BCFFh. A box at HL, BC wide and high, with a white frame.
truck_ride_box_draw:
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	push bc
	call hmmv
	pop de
	pop hl
	ld a,(vram_page)
	ld c,007h
	jp rect
; BD14h. "All right, go!"
truck_ride_text_a:
	text "いいぞ・いってくれ！"
	defb 0ffh
; BD1Fh. Step 3. After the wait the box goes and the truck starts, with song 2Fh.
truck_ride_box_a_end:
	ld hl,truck_ride_wait
	dec (hl)
	ret nz
	ld hl,truck_ride_wait
	ld (hl),0f0h
	call truck_ride_box_restore
	call sfx_truck_move
	jp truck_ride_next
; BD32h. Step 4. The picture shakes for F0h frames. Then the truck stops, with song
; 30h.
truck_ride_shake:
	call truck_ride_shake_value
	ld hl,truck_ride_wait
	dec (hl)
	ret nz
	ld b,000h
	call truck_ride_set_r18
	call sfx_truck_stop
	jp truck_ride_next
; BD45h. B is 0 or 40h, by bit 1 of tick: the picture jumps by 4 lines every 2 frames.
truck_ride_shake_value:
	ld a,(tick)
	rra
	and 001h
	rrca
	rrca
	ld b,a
; BD4Eh. R#18, the adjustment of the picture.
truck_ride_set_r18:
	ld c,012h
	jp WRTVDP
; BD53h. Step 5. The second line, in the same box.
truck_ride_box_b:
	ld hl,03024h
	ld bc,06010h
	push hl
	push bc
	call truck_ride_box_save
	pop bc
	pop hl
	call truck_ride_box_draw
	ld hl,truck_ride_text_b
	ld de,04828h
	call list_blit
	ld hl,truck_ride_wait
	ld (hl),040h
	jp truck_ride_next
; BD74h. "We're here!"
truck_ride_text_b:
	text "ついたぞ！"
	defb 0ffh
; BD7Ah. Step 6. The box goes.
truck_ride_box_b_end:
	ld hl,truck_ride_wait
	dec (hl)
	ret nz
	call truck_ride_box_restore
	jp truck_ride_next
; BD85h. Step 7. The other person walks down to B8h, and Snake goes ahead.
truck_ride_scroll:
	call truck_ride_flip_frame
	ld hl,truck_ride_y
	inc (hl)
	call truck_ride_follow
	ld a,(hl)
	cp 0b8h
	ret c
	ld hl,truck_ride_wait
	ld (hl),040h
	jp truck_ride_next
; BD9Bh. Keeps Snake at least 16h below the other person.
truck_ride_follow:
	ld a,(pos_y)
	sub 016h
	cp (hl)
	ret nc
	ld hl,pos_y
	inc (hl)
	ret
; BDA7h. Step 8. Counts truck_ride_wait down. At 0 it clears truck_ride_on and
; sets truck_ride_y to FFh. gfx_id 32h, the room the belt just left, lands on
; the tower rear. Any other departure lands on the tower exterior. Both
; points sit in the belt at that screen, and landing_belt_due is still set, so the
; next live frame takes it. The rear belt steps him off. The exterior belt
; is mode 0, which warps on to tower floor 1 screen 02.
truck_ride_end:
	ld hl,truck_ride_wait
	dec (hl)
	ret nz
	xor a
	ld (truck_ride_on),a
	ld a,0ffh
	ld (truck_ride_y),a
	ld a,(gfx_id)
	cp 032h
	jr z,ride_to_rear
ride_to_exterior:
	ld hl,cell0
	ld (hl),001h
	inc l
	ld (hl),008h
	ld a,05fh
	ld (pos_y),a
	ld a,080h
	ld (pos_x),a
	ld a,zone_tower_exterior
	jp zone_change_08
; BDD3h. Room 32's ride. Clears gfx_id, sets cell (3, 8) and (40h, 90h),
; which is inside the tower rear screen 09 belt, and switches to that zone.
; Then stores Y 30h, X 0Ch and dir 4 at the spawn point entry_pos.
ride_to_rear:
	xor a
	ld (gfx_id),a
	ld hl,cell0
	ld (hl),003h
	inc l
	ld (hl),008h
	ld a,040h
	ld (pos_y),a
	ld a,090h
	ld (pos_x),a
	ld a,zone_tower_rear
	call zone_change_08
	ld hl,00c30h
	ld (entry_pos),hl
	ld a,004h
	ld (entry_dir),a
	ret
; BDFAh. The other foot every 8 frames.
truck_ride_flip_frame:
	ld a,(tick)
	and 007h
	ret nz
	ld a,(walker_frame)
	xor 001h
	ld (walker_frame),a
	ret
; BE09h. The other person's sprites and their colors.
truck_ride_draw:
	call truck_ride_sprites
	jr truck_ride_lists
; BE0Eh. Two sprites at X 58h, 20h above truck_ride_y, and two 10h lower. walker_frame
; moves the lower ones 8 to the right.
truck_ride_sprites:
	ld hl,sprite_attr+040h
	ld a,(truck_ride_y)
	sub 020h
	ld e,a
	ld d,058h
	ld c,058h
	call put_sprite
	call put_sprite_next
	ld a,e
	add a,010h
	ld e,a
	ld a,(walker_frame)
	or a
	jr z,truck_ride_sprite_x
	ld a,008h
truck_ride_sprite_x:
	add a,c
	ld c,a
	call put_sprite_next
	jp put_sprite_next
; BE35h. The colors, those of a guard, for two people. Only one is drawn.
truck_ride_lists:
	ld de,colors_guard_upper_a
	ld hl,sprite_color+0100h
	call unpack_08_08
	ld de,colors_guard_upper_b
	ld hl,sprite_color+0110h
	call unpack_08_08
	ld de,colors_solid_03
	ld hl,sprite_color+0120h
	call unpack_08_08
	ld de,colors_solid_4c
	ld hl,sprite_color+0130h
	call unpack_08_08
	ld de,colors_guard_upper_a
	ld hl,sprite_color+0140h
	call unpack_08_08
	ld de,colors_guard_upper_b
	ld hl,sprite_color+0150h
	call unpack_08_08
	ld de,colors_solid_03
	ld hl,sprite_color+0160h
	call unpack_08_08
	ld de,colors_solid_4c
	ld hl,sprite_color+0170h
	jp unpack_08_08
; BE7Dh. Coarse slope to an angle. aim_angle indexes it with |dy|'s top
; nibble in the high nibble and |dx|>>4 in the low. 0 is horizontal and
; 40h would be straight up or down. Bank 08 is at A000h when it is read.
aim_slope:
	defb 020h,00dh,008h,006h,004h,004h,003h,003h,002h,002h,002h,002h,001h,001h,001h,001h
	defb 033h,020h,016h,010h,00dh,00bh,009h,008h,007h,006h,006h,005h,005h,004h,004h,004h
	defb 038h,02ah,020h,019h,015h,011h,00fh,00dh,00ch,00ah,009h,009h,008h,007h,007h,006h
	defb 03ah,02fh,027h,020h,01bh,017h,014h,012h,010h,00eh,00dh,00ch,00bh,00ah,00ah,009h
	defb 03bh,033h,02bh,025h,020h,01ch,019h,016h,014h,012h,010h,00fh,00eh,00dh,00ch,00bh
	defb 03ch,035h,02eh,029h,024h,020h,01ch,01ah,017h,015h,014h,012h,011h,010h,00fh,00eh
	defb 03dh,037h,031h,02ch,027h,023h,020h,01dh,01ah,018h,016h,015h,013h,012h,011h,010h
	defb 03dh,038h,033h,02eh,02ah,026h,023h,020h,01dh,01bh,019h,017h,016h,015h,013h,012h
	defb 03dh,039h,034h,030h,02ch,028h,025h,022h,020h,01eh,01ch,01ah,018h,017h,015h,014h
	defb 03eh,039h,035h,031h,02eh,02ah,027h,025h,022h,020h,01eh,01ch,01ah,019h,017h,016h
	defb 03eh,03ah,036h,033h,02fh,02ch,029h,027h,024h,022h,020h,01eh,01ch,01bh,019h,018h
	defb 03eh,03bh,037h,034h,031h,02eh,02bh,028h,026h,024h,022h,020h,01eh,01dh,01bh,01ah
	defb 03eh,03bh,038h,035h,032h,02fh,02ch,02ah,028h,025h,023h,022h,020h,01eh,01dh,01ch
	defb 03eh,03bh,038h,036h,033h,030h,02eh,02bh,029h,027h,025h,023h,021h,020h,01eh,01dh
	defb 03eh,03ch,039h,036h,034h,031h,02fh,02ch,02ah,028h,026h,025h,023h,021h,020h,01eh
	defb 03fh,03ch,039h,037h,034h,032h,030h,02dh,02bh,029h,028h,026h,024h,023h,021h,020h
; A quarter of a sine wave in 40h steps, 0 to FFh.
sine_quarter:
	defb 000h,006h,00ch,012h,019h,01fh,026h,02ch,032h,038h,03eh,044h,04ah,050h,056h,05ch
	defb 062h,068h,06dh,073h,079h,07eh,084h,089h,08eh,093h,099h,09eh,0a2h,0a7h,0ach,0b1h
	defb 0b5h,0b9h,0beh,0c2h,0c6h,0cah,0ceh,0d1h,0d5h,0d8h,0dch,0dfh,0e2h,0e5h,0e7h,0eah
	defb 0edh,0efh,0f1h,0f3h,0f5h,0f7h,0f8h,0fah,0fbh,0fch,0fdh,0feh,0feh,0ffh,0ffh,0ffh
; BFBDh. Cosines in 24 steps of 15 degrees, words, 0100h is 1. scale_de reads them from here for
; the one axis and from cos_24_quarter, 90 degrees on, for the other. The last six repeat the first.
cos_24:
	defw 00100h,000f7h,000ddh,000b5h,00080h,00042h
cos_24_quarter:
	defw 00000h,0ffbeh,0ff80h,0ff4bh,0ff23h,0ff09h,0ff00h,0ff09h,0ff23h,0ff4bh,0ff80h,0ffbeh
	defw 00000h,00042h,00080h,000b5h,000ddh,000f7h,00100h,000f7h,000ddh,000b5h,00080h,00042h
; BFF9h. Bank tail: the live end of bank 0A (game-notes "Bank tails").
tail_bff9:
	defb 0c0h,021h,0a4h,0d8h,0c3h,0e5h,0b3h
