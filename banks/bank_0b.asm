; Bank 0B at A000h. page_a000_0b maps this window.


; A000h. act_enter: the start of the game on the shore, by landing_step. The picture
; fades in, Snake climbs ashore in five pictures, crawls to X 8Ah, and the first call
; begins.
landing_run:
	ld a,(landing_step)
	call dispatch_a
	defw landing_fade_start
	defw landing_fade
	defw landing_wait_music
	defw landing_climb
	defw landing_crawl_start
	defw landing_crawl
	defw landing_call
	defw landing_end
; A016h. Clears opening_colors, calls fade_in_begin_0b with HL = bank_0e.opening_pal_up and C = 4, and advances landing_step.
landing_fade_start:
	xor a
	ld (opening_colors),a
	ld hl,bank_0e.opening_pal_up
	ld c,004h
	call fade_in_begin_0b
	jr landing_next
; A024h. Calls fade_in_step_0b with DE = bank_0e.opening_pal_up and C = 4. fade_mode set returns. Otherwise landing_step advances.
landing_fade:
	ld de,bank_0e.opening_pal_up
	ld c,004h
	call fade_in_step_0b
	ld a,(fade_mode)
	or a
	ret nz
	jr landing_next
; A033h. landing_step 2. Waits, starts bgm_landing 0Ch frames before he moves, then the
; first picture of the climb.
landing_wait_music:
	ld hl,landing_wait
	dec (hl)
	jr nz,landing_music
	ld (hl),010h
	ld hl,op_id
	inc (hl)
; A03Fh. Increments landing_step.
landing_next:
	ld hl,landing_step
	inc (hl)
	ret
landing_music:
	ld a,(hl)
	cp 00ch
	ret nz
	jp bgm_landing
; A04Bh. landing_step 3. A new picture and place every 8 frames, four of them from
; landing_places. Then he stands on the shore, crouched.
landing_climb:
	ld hl,landing_wait
	dec (hl)
	ret nz
	ld (hl),008h
	inc hl
	inc (hl)
	ld a,(hl)
	cp 005h
	jr nc,landing_ashore
	ld hl,landing_places
	add a,a
	call add_hl_a
	ld a,(hl)
	ld (pos_y),a
	inc hl
	ld a,(hl)
	ld (pos_x),a
	ret
landing_ashore:
	ld a,(pos_y)
	add a,020h
	ld (pos_y),a
	ld a,(pos_x)
	add a,008h
	ld (pos_x),a
	ld hl,landing_wait
	ld (hl),014h
landing_crouch:
	ld hl,op_id
	ld (hl),004h
	ld a,001h
	ld (hold),a
	ld a,007h
	ld (pose_id),a
; Falling through runs the first word as jr landing_next.
landing_places:
	jr landing_next
	defw 0a56eh
	defw 0a36dh
	defw 0a169h
	defw 0a160h
; A098h. landing_step 4. He lies down to crawl to the left.
landing_crawl_start:
	ld hl,landing_wait
	dec (hl)
	ret nz
	ld a,002h
	ld hl,op_id
	ld (hl),a
	xor a
	ld (hold),a
	ld a,001h
	ld (gait),a
	ld a,002h
	ld (gait_wait),a
	ld a,(pos_x)
	sub 008h
	ld (pos_x),a
	jr landing_next
; A0BBh. landing_step 5. Crawls to X 8Ah and crouches there for 40h frames.
landing_crawl:
	call commit_step
	ld hl,pos_x
	ld a,(hl)
	cp 08ah
	ret nc
	ld (hl),08ah
	ld hl,landing_wait
	ld (hl),040h
	ld a,000h
	ld (gait),a
	jr landing_crouch
landing_call_mark:
	xor a
	jp arm_call_0b
; A0D7h. landing_step 6. In the last 22h frames the call mark blinks and sounds.
landing_call:
	ld hl,landing_wait
	dec (hl)
	ld a,(hl)
	cp 022h
	jr z,landing_call_mark
	cp 022h
	ret nc
	or a
	jp nz,call_mark_blink_0b
	call landing_next
	jp stop_call_0b
; A0EDh. dbg_skip_opening set clears frame_done, player_state, op_id, and hold, then plays bgm_zanzibar. Otherwise it calls opening_call_start, sets gait_wait to 2, and clears those three. The zone 00 opening took the opening_call_start path.
landing_end:
	ld a,(dbg_skip_opening)
	or a
	jr nz,landing_end_debug
	call opening_call_start
	ld a,002h
	ld (gait_wait),a
	xor a
	ld hl,player_state
	ld (hl),a
	inc l
	ld (hl),a
	ld (hold),a
	ret
landing_end_debug:
	xor a
	ld hl,frame_done
	ld (hl),a
	ld hl,player_state
	ld (hl),a
	inc l
	ld (hl),a
	ld (hold),a
	jp bgm_zanzibar
; A117h. Carry when the point in DE is on a hollow wall that is still closed. test_ahead
; then plays sfx_hollow_wall for the punch, not sfx_blocked.
hollow_wall_here:
	ld a,(screen_id)
	ld c,a
	call hollow_wall_find
	ret nc
	call hollow_wall_bit
	ccf
	ret
; A124h. A plastic explosive has gone off at DE on screen C. A hollow wall there opens,
; and its other side with it. If Snake is still on that screen it is redrawn. Wall 6 is
; the roof door.
hollow_wall_open:
	ld a,c
	ld (scratch+013h),a
	call hollow_wall_find
	ret nc
	cp 006h
	jr nz,hollow_wall_open_set
	push hl
	ld hl,story_flags+(story_roof_door_melted>>3)
	set 7-(story_roof_door_melted&7),(hl)
	ld hl,story_flags+(story_roof_door_sealed>>3)
	res 7-(story_roof_door_sealed&7),(hl)
	ld hl,story_flags+(story_roof_door_open>>3)
	set 7-(story_roof_door_open&7),(hl)
	pop hl
hollow_wall_open_set:
	call hollow_wall_set
	ret c
	call sfx_wall_open
	push hl
	ld a,(scratch+013h)
	ld hl,screen_id
	cp (hl)
	pop hl
	ret nz
	push hl
	push de
	push bc
	call plastics_lift
	call explosions_lift
	pop bc
	pop de
	pop hl
	call hollow_wall_cells_put
	call plastics_put_back
	jp explosions_put_back
; A167h. Walks hollow_walls. Carry when the pager, the screen, and the point in DE sit in a record. gfx_id 26h ignores bit 7 of the screen byte. A is byte 6 and HL is the following word. DE and BC come back as that rectangle divided by 8.
hollow_wall_find:
	ld a,c
	ld (scratch+013h),a
	ld hl,hollow_walls
hollow_wall_find_loop:
	ld a,(scratch+013h)
	ld c,a
	ld a,(hl)
	cp 0ffh
	jr z,hollow_wall_find_no
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,hollow_wall_find_next
	inc hl
	ld b,(hl)
	ld a,(gfx_id)
	or a
	jr z,hollow_wall_find_screen
	cp 026h
	jr nz,hollow_wall_find_next
	ld a,b
	and 07fh
	ld b,a
hollow_wall_find_screen:
	ld a,c
	cp b
	jr nz,hollow_wall_find_next
	inc hl
	ld c,(hl)
	inc hl
	ld b,(hl)
	ld a,e
	cp c
	jr c,hollow_wall_find_next
	ld a,d
	cp b
	jr c,hollow_wall_find_next
	inc hl
	ld a,(hl)
	add a,c
	ld c,a
	inc hl
	ld a,(hl)
	add a,b
	ld b,a
	ld a,e
	cp c
	jr nc,hollow_wall_find_next
	ld a,d
	cp b
	jr nc,hollow_wall_find_next
	pop de
	push hl
	ld c,(hl)
	rrc c
	rrc c
	rrc c
	dec hl
	ld b,(hl)
	rrc b
	rrc b
	rrc b
	dec hl
	ld d,(hl)
	dec hl
	ld e,(hl)
	pop hl
	inc hl
	ld a,(hl)
	push af
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	pop af
	scf
	ret
hollow_wall_find_next:
	pop hl
	ld a,009h
	call add_hl_a
	jr hollow_wall_find_loop
	pop hl
hollow_wall_find_no:
	and a
	ret
; A1DAh. Carry when wall A is open.
hollow_wall_bit:
	ld hl,hollow_walls_open
	call lookup_byte
	rra
	ret
; A1E2h. Opens wall A and the one hollow_wall_backs pairs it with. Carry when it was
; open already.
hollow_wall_set:
	push hl
	exx
	ld b,a
	exx
	call hollow_wall_bit
	jr c,hollow_wall_set_end
	ld (hl),001h
	exx
	ld a,b
	exx
	ld hl,hollow_wall_backs
	call lookup_byte
	cp 0ffh
	jr z,hollow_wall_set_ok
	call hollow_wall_bit
	ld (hl),001h
hollow_wall_set_ok:
	and a
hollow_wall_set_end:
	pop hl
	ret
hollow_wall_backs:
	defb 004h, 0ffh, 003h, 002h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 00ah, 009h
; A20Dh. Draws the open walls of this screen. Not in the car, nor in a room of pager
; 0Ch.
hollow_walls_draw:
	ld a,(in_car)
	or a
	ret nz
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr nz,hollow_walls_draw_go
	ld a,(gfx_id)
	or a
	ret nz
hollow_walls_draw_go:
	ld hl,hollow_walls
hollow_walls_draw_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,hollow_walls_draw_next
	inc hl
	ld b,(hl)
	ld a,(gfx_id)
	or a
	jr z,hollow_walls_draw_screen
	cp 026h
	jr nz,hollow_walls_draw_next
	ld a,b
	and 07fh
	ld b,a
hollow_walls_draw_screen:
	ld a,(screen_id)
	cp b
	jr nz,hollow_walls_draw_next
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld b,(hl)
	rrc b
	rrc b
	rrc b
	inc hl
	ld c,(hl)
	rrc c
	rrc c
	rrc c
	inc hl
	ld a,(hl)
	push hl
	call hollow_wall_bit
	pop hl
	jr nc,hollow_walls_draw_next
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	call hollow_wall_cells_put
hollow_walls_draw_next:
	pop hl
	ld a,009h
	call add_hl_a
	jr hollow_walls_draw_loop
; Nine bytes each: pager, screen, Y, X, height, width, the wall's index, and the tiles
; once it is open. FFh ends. Bit 7 of the screen marks the two in room 26h.
hollow_walls:
	defb 00ch, 004h, 000h, 000h, 048h, 028h, 000h, 0c1h, 0a2h
	defb 00ch, 005h, 060h, 038h, 048h, 030h, 001h, 0eeh, 0a2h
	defb 00ch, 006h, 020h, 0a0h, 040h, 020h, 002h, 024h, 0a3h
	defb 00ch, 007h, 020h, 000h, 040h, 020h, 003h, 024h, 0a3h
	defb 00ch, 007h, 0a0h, 000h, 020h, 028h, 004h, 044h, 0a3h
	defb 00ch, 008h, 060h, 058h, 048h, 030h, 005h, 0eeh, 0a2h
	defb 00fh, 000h, 000h, 060h, 020h, 020h, 006h, 058h, 0a3h
	defb 006h, 081h, 060h, 0b8h, 058h, 008h, 009h, 068h, 0a3h
	defb 006h, 082h, 060h, 000h, 058h, 010h, 00ah, 073h, 0a3h
	defb 0ffh

hollow_wall_tiles:
rec9_tiles_0:
	defb 041h,004h,001h,034h,078h,041h,004h,001h,034h,078h,041h,004h,001h,034h,078h,041h
	defb 004h,001h,034h,07ah,041h,004h,001h,035h,030h,041h,004h,001h,036h,032h,041h,004h
	defb 001h,037h,032h,041h,004h,001h,052h,050h,041h,004h,001h,003h,004h
rec9_tiles_1:
	defb 077h,02eh,001h,001h,02fh,075h,079h,041h,013h,001h,034h,078h,079h,041h,004h,001h
	defb 034h,078h,07bh,041h,004h,001h,034h,07ah,051h,045h,004h,001h,035h,030h,040h,043h
	defb 004h,001h,036h,032h,040h,044h,004h,001h,037h,032h,04ch,04dh,004h,001h,052h,050h
	defb 004h,004h,004h,001h,003h,004h
rec9_tiles_2:
	defb 030h,051h,030h,051h,032h,040h,032h,040h,032h,040h,032h,040h,050h,04ch,050h,04ch
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
rec9_tiles_3:
	defb 041h,004h,004h,004h,004h,041h,004h,001h,001h,001h,041h,004h,001h,001h,001h,041h
	defb 004h,001h,02fh,075h
rec9_tiles_4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 056h,057h,058h,059h,08ah,081h,088h,081h,0f1h,062h,062h
rec9_tiles_5:
	defb 049h,082h,04ah,085h,04bh,082h,04ch,082h,085h,085h,081h,081h,081h,081h,088h,088h
	defb 0f0h,081h,02bh,083h,02bh,085h
; A389h. The refuse room, Zanzibar B2 screen 10h: a bar that pushes the trash from the
; chute at the top into the grinder pit on the left. Puts the bar at A8h. Any other
; screen has none.
pusher_init:
	xor a
	ld (pusher_on),a
	ld (trash_on),a
	ld a,(pager_index)
	cp zone_zanzibar_b2
	ret nz
	ld a,(screen_id)
	cp 010h
	ret nz
	xor a
	ld (pusher_step),a
	inc a
	ld (pusher_on),a
	ld a,0a8h
	ld (pusher_x),a
	call pusher_sprites
	call grinder_turn
	ld hl,cell_map+6*018h+6
	call pusher_pipes_open
	ld hl,cell_map+7*018h+6
	call pusher_pipes_open
	ld hl,cell_map+8*018h+6
; A3BEh. Tile 9Dh, open ground, in the two bytes at HL. The three calls cover the two
; white pipes that come out of the wall and bend down into the ground at the edge of the
; pit (tiles EBh, ECh, EDh, X 30h to 3Fh). They are decoration: they stay on the screen
; but no longer block. Not the chute: that is at X 88h, where
; trash_start drops the refuse.
pusher_pipes_open:
	ld a,09dh
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; A3C4h. One frame of the bar and of the piece of trash.
pusher_tick:
	ld a,(pusher_on)
	or a
	ret z
	call pusher_run
	call pusher_sprites
	call grinder_turn
	call trash_new
	ld a,(trash_on)
	or a
	ret z
	call trash_run
	jp trash_draw
; A3E0h. pusher_step selects one of three steps: wait, push, go back.
pusher_run:
	ld a,(pusher_step)
	call dispatch_a
	defw pusher_wait
	defw pusher_push
	defw pusher_return
; A3ECh. Step 0. Once a piece of trash has almost landed, starts to push.
pusher_wait:
	ld a,(trash_on)
	or a
	ret z
	ld a,(trash_dy+1)
	cp 003h
	ret nc
	jr pusher_step_next
; A3F9h. Step 1. One pixel left a frame, down to 40h, the edge of the pit.
pusher_push:
	call pusher_sound
	ld hl,pusher_x
	dec (hl)
	ld a,(hl)
	cp 041h
	ret nc
pusher_step_next:
	ld hl,pusher_step
	inc (hl)
	ret
; A409h. Its noise, but not when Snake is dead or in player_state 14h.
pusher_sound:
	ld a,(player_state)
	cp act_dying
	ret z
	cp act_death
	ret nc
	jp sfx_pusher
; A415h. Step 2. Two pixels right a frame, back to A8h.
pusher_return:
	call pusher_sound
	ld hl,pusher_x
	inc (hl)
	inc (hl)
	ld a,(hl)
	cp 0a8h
	ret c
	ld hl,pusher_step
	ld (hl),000h
	ret
; A427h. Draws it on a redraw of the screen, also seen from cell 5,8.
pusher_draw:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	ret nz
	ld a,(cell0)
	cp 005h
	ret nz
	ld a,(cell1)
	cp 008h
	ret nz
	ld hl,pusher_x
	ld a,(hl)
	or a
	jr nz,pusher_draw_go
	ld (hl),0a8h
pusher_draw_go:
	xor a
	call grinder_draw
; A446h. One sprite at the top and eight below it, then their colors.
pusher_sprites:
	call pusher_sprites_top
	call pusher_sprites_column
	jr pusher_colors
; A44Eh. One sprite at X 27h, Y pusher_x, pattern F0h, and the three patterns after it.
pusher_sprites_top:
	ld hl,pusher_x
	ld d,(hl)
	ld e,027h
	ld c,0f0h
	ld hl,sprite_attr+028h
	jp pusher_sprite_put
; A45Ch. Eight sprites from Y 37h, pattern F8h, 10h apart.
pusher_sprites_column:
	ld e,037h
	ld b,008h
pusher_sprites_loop:
	ld c,0f8h
	call pusher_sprite_put
	ld a,e
	add a,010h
	ld e,a
	djnz pusher_sprites_loop
	ret
; A46Ch. Writes one sprite, then three more whose patterns are 4 apart.
pusher_sprite_put:
	call put_sprite
	ld a,c
	add a,004h
	ld c,a
	bit 2,a
	jr nz,pusher_sprite_put
	ret
pusher_colors:
	ld hl,sprite_color+0a0h
	ld de,sprite_color+0a1h
	ld b,009h
pusher_colors_loop:
	push bc
	ld (hl),008h
	ld bc,0000fh
	ldir
	inc hl
	inc de
	ld (hl),047h
	ld bc,0000fh
	ldir
	inc hl
	inc de
	pop bc
	djnz pusher_colors_loop
	ret
; A497h. The grinder in the pit turns: another of its four pictures every second frame.
grinder_turn:
	ld a,(tick)
	rra
	and 003h
; A49Dh. A selects one word of grinder_grids, then jumps to 714Fh.
grinder_draw:
	ld hl,grinder_grids
	call lookup_word
	jp grinder_grid_draw
grinder_grids:
	defw 0a3c2h
	defw 0a3d6h
	defw 0a3eah
	defw 0a3feh

; A4AEh. With the bar at rest, no trash left and Snake in the lower part of the room
; (pos_y from 78h), drops the next piece from the chute. Its color is random.
trash_new:
	ld a,(trash_on)
	or a
	ret nz
	ld a,(pusher_step)
	or a
	ret nz
	ld a,(pos_y)
	cp 078h
	ret c
	ld de,trash_on
	ld hl,trash_start
	ld bc,0000bh
	ldir
	ld hl,trash_landed
	ld (hl),000h
	ld a,r
	ld hl,tick
	ld b,(hl)
	rlca
	rlca
	rlca
	xor (hl)
	add a,b
	and 007h
	add a,008h
	cp 00fh
	jr nz,trash_new_color
	ld a,00ah
trash_new_color:
	ld (de),a
	ret
trash_start:
	defb 001h, 000h, 000h, 022h, 000h, 088h, 000h, 004h, 000h, 000h, 000h

; A4F0h. One frame of the trash: falls, is pushed, drops into the grinder pit, and waits
; before the next.
trash_run:
	ld a,(trash_step)
	call dispatch_a
	defw trash_drop
	defw trash_pushed
	defw trash_thrown
	defw trash_wait
; A4FEh. Falls, 30h slower each frame, until it lies still.
trash_drop:
	ld de,0ffd0h
	ld hl,(trash_dy)
	add hl,de
	ld (trash_dy),hl
	rl h
	jp nc,trash_land
	jr trash_next
; A50Fh. Moves with the bar, 0Ch left of it. At 38h it goes over the edge of the pit.
trash_pushed:
	ld a,(pusher_x)
	cp 094h
	ret nc
	sub 00ch
	ld hl,trash_x
	ld (hl),a
	cp 038h
	ret nc
	xor a
	ld hl,trash_dy
	ld (hl),a
	inc hl
	ld (hl),002h
	inc hl
	ld (hl),a
	inc hl
	ld (hl),0feh
trash_next:
	ld hl,trash_step
	inc (hl)
	ret
; A530h. Falls into the grinder pit, down and to the left. Then waits 8 frames.
trash_thrown:
	call trash_move
	ld a,(trash_x)
	cp 010h
	ret nc
	ld hl,trash_wait_left
	ld (hl),008h
	jr trash_next
; A540h. The wait before the next piece may come.
trash_wait:
	ld hl,trash_wait_left
	dec (hl)
	ret nz
	xor a
	ld (trash_on),a
	ret
; A54Ah. The noise of landing, once.
trash_land:
	call trash_move
	ld a,(trash_y)
	cp 034h
	ret c
	ld hl,trash_landed
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_trash_land
; A55Eh. Adds the two speed words to Y and X.
trash_move:
	ld hl,(trash_dy)
	ld d,h
	ld e,l
	ld hl,(trash_y_frac)
	add hl,de
	ld (trash_y_frac),hl
	ld hl,(trash_dx)
	ld d,h
	ld e,l
	ld hl,(trash_x_frac)
	add hl,de
	ld (trash_x_frac),hl
	ret
; A577h. Pager 6 and a screen below 18h fall through into the actor draw. Any other pager or screen returns.
trash_redraw:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	ret nz
	ld a,(screen_id)
	cp 018h
	ret nc
; A583h. Draws the piece of refuse on its screen, or hides it when there is none.
trash_draw:
	ld a,(trash_on)
	or a
	jr z,trash_hide
	ld a,(pager_index)
	cp zone_zanzibar_b2
	ret nz
	ld a,(screen_id)
	cp 010h
	ret nz
	call trash_sprite
	call trash_colors
	jr trash_clip
trash_hide:
	ld hl,sprite_attr+070h
	ld de,sprite_attr+071h
	ld (hl),0e0h
	ld bc,00007h
	ldir
	ret
; A5ABh. Its two sprites.
trash_sprite:
	ld hl,sprite_attr+070h
	ld a,(trash_y)
	ld e,a
	ld a,(trash_x)
	ld d,a
	ld c,0e8h
	call put_sprite
	jp put_sprite_next
; A5BEh. Their colors: 7, and the random one.
trash_colors:
	ld hl,sprite_color+01c0h
	ld de,sprite_color+01c1h
	ld (hl),007h
	ld bc,0000fh
	ldir
	inc hl
	inc de
	ld a,(trash_color)
	add a,040h
	ld (hl),a
	ld bc,0000fh
	ldir
	ret
; Hides the rows above Y 32h, so that it comes out of the chute.
trash_clip:
	ld a,(trash_y)
	sub 032h
	ret nc
	neg
	cp 010h
	jr c,trash_clip_rows
	ld a,010h
trash_clip_rows:
	ld c,a
	ld b,000h
	push bc
	ld hl,sprite_color+01c0h
	ld de,sprite_color+01c1h
	ld (hl),000h
	ldir
	pop bc
	ld hl,sprite_color+01d0h
	ld de,sprite_color+01d1h
	ld (hl),000h
	ldir
	ret
; A601h. Draws the plastic explosives of this screen, and the mat, on a fresh picture.
plastics_appear:
	call plastics_draw
	jp camo_mat_appear
; A607h. Each plastic explosive on this screen: keeps the ground under it, and draws it.
plastics_draw:
	ld ix,plastics
	ld b,008h
plastics_draw_loop:
	push bc
	ld a,(ix+laid.place)
	or a
	call nz,plastic_draw_here
	ld de,00010h
	add ix,de
	pop bc
	djnz plastics_draw_loop
	ret
; A61Eh. Draws them again without keeping the ground.
plastics_redraw:
	ld ix,plastics
	ld b,008h
plastics_redraw_loop:
	ld a,(ix+laid.place)
	or a
	jr z,plastics_redraw_next
	push bc
	call plastic_on_screen
	call z,plastic_blit
	pop bc
plastics_redraw_next:
	ld de,00010h
	add ix,de
	djnz plastics_redraw_loop
	ret
; A63Ah. Z when it lies in Snake's kind of place and cell.
plastic_on_screen:
	push bc
	call plastic_class
	pop bc
	ret nz
	ld a,(cell0)
	cp (ix+laid.cell0)
	ret nz
	ld a,(cell1)
	cp (ix+laid.cell1)
	ret
; A64Eh. plastic_draw, if it is on this screen.
plastic_draw_here:
	call plastic_on_screen
	ret nz
; A652h. Keeps the ground under it on the other page, and draws it.
plastic_draw:
	call plastic_save_under
; A655h. The 8 by 8 picture, copied transparently to its place.
plastic_blit:
	ld e,(ix+laid.pos_y)
	ld d,(ix+laid.pos_x)
	ld hl,000b0h
	ld bc,00808h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp lmmm
; A66Dh. Copies the ground under it to the other page.
plastic_save_under:
	call plastic_rects
	jp hmmm_to_other
; A673h. Where slot B's ground is kept: four 8 by 8 cells at Y B0h and four at B8h. HL
; is its place on the screen.
plastic_rects:
	dec b
	ld a,b
	and 004h
	ld a,b
	ld e,0b0h
	jr z,plastic_rects_row
	ld e,0b8h
plastic_rects_row:
	and 003h
	rlca
	rlca
	rlca
	add a,0c0h
	ld d,a
	ld l,(ix+laid.pos_y)
	ld h,(ix+laid.pos_x)
	ld bc,00808h
	ret
; A690h. Puts back the ground under all of them on this screen. A hole opening in a wall
; does this before the wall changes.
plastics_lift:
	ld ix,plastics
	ld b,008h
plastics_lift_loop:
	ld a,(ix+laid.place)
	or a
	jr z,plastics_lift_next
	push bc
	call plastic_on_screen
	call z,plastic_lift
	pop bc
plastics_lift_next:
	ld de,00010h
	add ix,de
	djnz plastics_lift_loop
	ret
; A6ACh. Puts back the ground under it.
plastic_lift:
	call plastic_rects
	ex de,hl
	jp hmmm_from_other
; A6B3h. After plastics_lift: keeps the new ground and draws them again.
plastics_put_back:
	ld ix,plastics
	ld b,008h
plastics_put_back_loop:
	ld a,(ix+laid.place)
	or a
	jr z,plastics_put_back_next
	ld a,(cell0)
	cp (ix+laid.cell0)
	jr nz,plastics_put_back_next
	ld a,(cell1)
	cp (ix+laid.cell1)
	jr nz,plastics_put_back_next
	push bc
	push bc
	call plastic_save_under
	pop bc
	call plastic_blit
	pop bc
plastics_put_back_next:
	ld de,00010h
	add ix,de
	djnz plastics_put_back_loop
	ret
; A6E1h. The sprites of what Snake holds or has fired, once a frame. Not in the handlers
; 9 and 0Ah. A mine he is putting down comes first, and a Stinger in the air stays drawn
; when he changes weapons.
weapon_sprites:
	ld a,(player_state)
	cp act_bucket
	ret z
	cp act_box
	ret z
	ld a,(mine_placed)
	or a
	jp nz,mines_new_draw
	ld a,(flame_mode)
	or a
	call z,weapon_sprites_hide
	ld a,(equipped_weapon)
	or a
	jr nz,weapon_sprites_by_id
	ld a,(shots)
	cp fired_stinger
	jp z,stinger_draw
	ld a,(drawn_weapon)
	or a
	ret z
weapon_sprites_by_id:
	dec a
	call dispatch_a
	defw bullets_draw
	defw bullets_draw
	defw grenade_draw
	defw bullets_draw_end
	defw stinger_draw
	defw remote_draw
	defw bullets_draw_end
	defw mines_new_draw
	defw bullets_draw_end
	defw gas_grenade_draw
	defw mouse_draw
	defw bullets_draw_end
	defw bullets_draw_end
; A729h. Every round in shots, one sprite each.
bullets_draw:
	ld ix,shots
	ld hl,sprite_attr+010h
	ld de,sprite_color+040h
	ld b,006h
bullets_draw_loop:
	push bc
	ld a,(ix+actor.kind)
	or a
	call nz,bullet_draw
	push de
	ld de,00010h
	add ix,de
	pop de
	pop bc
	djnz bullets_draw_loop
bullets_draw_end:
	ret
; A748h. Pattern 18h, a dot of 2 by 2 pixels, in color 7.
bullet_draw:
	push de
	ld e,(ix+actor.pos_y)
	ld d,(ix+actor.pos_x)
	ld c,018h
	call put_sprite
	pop de
	push hl
	ld a,007h
	ld bc,0000fh
	ld h,d
	ld l,e
	call fill_with
	pop hl
	ret
; A762h. The mouse: two sprites, one over the other.
mouse_draw:
	ld ix,shots
	ld a,(ix+actor.kind)
	cp fired_mouse
	ret nz
	call mouse_picture
	ld a,(ix+mouse.dir)
	cp 003h
	jr c,mouse_draw_go
mouse_draw_go:
	call mouse_sprites
	jp shot_colors
; A77Ch. Copies the mouse's picture into the sprite patterns.
mouse_picture:
	call mouse_picture_at
	jp shot_picture_copy
; A782h. HL is the picture for its way and its step: a row of the picture table, in the
; first or the second half.
mouse_picture_at:
	ld a,(ix+mouse.dir)
	add a,0bfh
	ld l,a
	ld h,000h
	ld a,(ix+mouse.step)
	or a
	ret z
	ld h,080h
	ret
; A792h. Its two sprites, patterns 20h and 24h.
mouse_sprites:
	ld e,(ix+actor.pos_y)
	ld d,(ix+actor.pos_x)
	ld hl,sprite_attr+010h
	ld c,020h
	call put_sprite
	jp put_sprite_next
; A7A3h. The gas grenade, colors 7 and 48h.
gas_grenade_draw:
	ld bc,fired_gas*256+048h
	jr thrown_draw
; A7A8h. The grenade, colors 7 and 4Eh, and the spot it will land on.
grenade_draw:
	ld bc,fired_grenade*256+04eh
	push bc
	call throw_spot_draw
	pop bc
; B is the kind, C the second color. Nothing if the first slot has another kind.
thrown_draw:
	ld ix,shots
	ld a,(ix+actor.kind)
	cp b
	ret nz
	call thrown_colors
; A7BCh. Two sprites at the place of the shot, patterns 20h and 24h.
shot_sprites:
	ld hl,sprite_attr+010h
	ld e,(ix+actor.pos_y)
	ld d,(ix+actor.pos_x)
	ld c,020h
	call put_sprite
	jp put_sprite_next
; A7CDh. The colors of those two: 7, then C.
thrown_colors:
	push bc
	ld hl,sprite_color+040h
	ld a,007h
	ld bc,0000fh
	call fill_with
	inc hl
	inc de
	pop bc
	ld a,c
	ld bc,0000fh
	jp fill_with
; A7E3h. The sight where the grenade would land. Not in act_crouch, act_stand_up,
; act_span and act_car_in, not
; through the binoculars, not while an explosion or a shot is there, nor off the screen.
throw_spot_draw:
	ld a,(player_state)
	cp act_crouch
	ret z
	cp act_stand_up
	ret z
	cp act_span
	ret z
	cp act_car_in
	ret z
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	call no_explosion
	ret nc
	ld a,(shots)
	or a
	ret nz
	ld a,(throw_y)
	cp 0b1h
	ret nc
	ld e,a
	ld a,(throw_x)
	cp 0b1h
	ret nc
	ld d,a
	ld hl,sprite_attr+018h
	ld c,01ch
	call put_sprite
	ld hl,sprite_color+060h
	ld a,007h
	ld bc,0000fh
	jp fill_with
; A822h. Carry when there is no explosion.
no_explosion:
	ld hl,explosions
	ld b,008h
	ld de,00008h
no_explosion_loop:
	ld a,(hl)
	or a
	ret nz
	add hl,de
	djnz no_explosion_loop
	scf
	ret
; A832h. The remote missile.
remote_draw:
	ld ix,shots
	ld a,(ix+actor.kind)
	cp fired_remote
	ret nz
	call remote_picture
	call shot_sprites
	jp shot_colors
; A845h. Copies the missile's picture for its way into the sprite patterns.
remote_picture:
	call remote_picture_at
	jp shot_picture_copy
; A84Bh. HL is that picture: up and down in one row, left and right in the next, each
; with two halves.
remote_picture_at:
	ld l,0c0h
	ld a,(ix+remote.dir)
	cp 003h
	jr c,missile_picture_half
missile_picture_low:
	inc l
missile_picture_half:
	ld h,000h
	rra
	ret c
	ld h,080h
	ret
; A85Ch. A mine is drawn as sprites while Snake puts it down (state 0), and into the
; picture after that.
mines_new_draw:
	ld ix,mines
	ld b,010h
mines_new_draw_loop:
	push bc
	ld a,(ix+laid.place)
	or a
	call nz,mine_new_draw
	ld de,00008h
	add ix,de
	pop bc
	djnz mines_new_draw_loop
	ret
; A873h. One of them, colors 7 and 48h.
mine_new_draw:
	ld a,(ix+laid.state)
	or a
	ret nz
	call mine_new_sprites
	jp shot_colors
; A87Eh. Its two sprites.
mine_new_sprites:
	ld hl,sprite_attr+010h
	ld e,(ix+laid.pos_y)
	ld d,(ix+laid.pos_x)
	ld c,020h
	call put_sprite
	jp put_sprite_next
; A88Fh. Takes the six weapon sprites off the screen.
weapon_sprites_hide:
	ld hl,sprite_attr+010h
	ld a,0e0h
	ld bc,00017h
	jp fill_with
; A89Ah. The sight on the radar, and the Stinger while it is seen (picture not 0).
; stinger_sprite_skip leaves both out for one frame.
stinger_draw:
	ld hl,stinger_sprite_skip
	ld a,(hl)
	or a
	jr z,stinger_draw_go
	ld (hl),000h
	ret
stinger_draw_go:
	ld ix,shots
	call stinger_sight_draw
	ld a,(ix+actor.pos_y)
	cp 0c0h
	ret nc
	ld a,(ix+stinger.picture)
	or a
	ret z
	call stinger_picture
	call shot_sprites
; A8BCh. The colors of a shot's two sprites, 7 and 48h.
shot_colors:
	ld hl,sprite_color+040h
	ld bc,0000fh
	ld a,007h
	call fill_with
	inc de
	inc hl
	ld bc,0000fh
	ld a,048h
	jp fill_with
; A8D1h. Copies the Stinger's picture into the sprite patterns.
stinger_picture:
	call stinger_picture_at
; A8D4h. One row of the picture table, 80h wide, to the patterns 20h on.
shot_picture_copy:
	ld de,000f2h
	ld bc,08001h
	ld a,007h
	jp hmmm
; A8DFh. HL for picture: 1 and 2 are the two halves of the first row, 3 and 4 of the
; second.
stinger_picture_at:
	ld a,(ix+stinger.picture)
	or a
	ret z
	ld l,0c0h
	cp 003h
	jp c,missile_picture_half
	jp missile_picture_low
; A8EEh. The sight, centred on sight_y and sight_x. Through the binoculars it is off the
; screen.
stinger_sight_draw:
	ld hl,sprite_attr+018h
	ld a,(ix+stinger.sight_y)
	sub 007h
	ld e,a
	ld a,(equipped_item)
	cp equip_binoculars
	jr nz,stinger_sight_y
	ld e,0e0h
stinger_sight_y:
	ld a,(ix+stinger.sight_x)
	sub 007h
	ld d,a
	ld c,01ch
	call put_sprite
	ld hl,sprite_color+060h
	ld a,007h
	ld bc,0000fh
	jp fill_with
; A916h. Puts back the ground under every explosion of this screen that is drawn into
; the picture.
explosions_lift:
	ld ix,explosions
	ld b,008h
explosions_lift_loop:
	ld a,(ix+explosion.flags)
	and 07fh
	jr z,explosions_lift_next
	ld a,(ix+explosion.how)
	and 00fh
	jr z,explosions_lift_next
	ld a,(cell0)
	cp (ix+explosion.cell0)
	jr nz,explosions_lift_next
	ld a,(cell1)
	cp (ix+explosion.cell1)
	jr nz,explosions_lift_next
	push bc
	call explosion_put_back_0b
	pop bc
explosions_lift_next:
	ld de,00008h
	add ix,de
	djnz explosions_lift_loop
	ret
; A947h. After explosions_lift: keeps the new ground and draws them again.
explosions_put_back:
	ld ix,explosions
	ld b,008h
explosions_put_back_loop:
	ld a,(ix+explosion.flags)
	and 07fh
	jr z,explosions_put_back_next
	ld a,(ix+explosion.how)
	and 00fh
	jr z,explosions_put_back_next
	ld a,(cell0)
	cp (ix+explosion.cell0)
	jr nz,explosions_put_back_next
	ld a,(cell1)
	cp (ix+explosion.cell1)
	jr nz,explosions_put_back_next
	push bc
	push bc
	call explosion_save_under_0b
	pop bc
	call explosion_blit_0b
	pop bc
explosions_put_back_next:
	ld de,00008h
	add ix,de
	djnz explosions_put_back_loop
	ret
; A97Dh. The handgun, on a press of the button. A free slot in shots takes the round.
; Without the suppressor it makes a noise.
use_handgun:
	ld a,(input_edge)
	and 010h
	ret z
	ld b,006h
handgun_slot:
	ld a,(ix+actor.kind)
	or a
	jr z,handgun_fire
	ld de,00010h
	add ix,de
	djnz handgun_slot
	ret
handgun_fire:
	ld a,001h
	ld (weapon_used),a
	ld (ix+actor.kind),fired_handgun
	ld (ix+actor.state),000h
	call place_muzzle_0b
	ld hl,bank_06.handgun_off
	call copy4_dir_0b
	ld a,(ix+actor.pos_y)
	ld (ix+bullet.start_y),a
	ld a,(ix+actor.pos_x)
	ld (ix+bullet.start_x),a
	ld a,(suppressor)
	or a
	call z,phase_low_0b
	jp shot_sound
; A9BFh. The handgun's round.
shot_handgun:
	jp shot_range
; A9C2h. The submachine gun, while the button is held: a round every third call. A free
; slot in shots takes it. smg_spray steps through the eight directions of the fan and
; starts over at 8, and letting go starts it over too. Without the suppressor the shot
; is a noise.
use_smg:
	ld hl,smg_wait
	ld a,(hl)
	or a
	jr z,smg_go
	dec (hl)
	ret
smg_go:
	ld (hl),002h
	ld b,006h
smg_slot:
	ld a,(ix+actor.kind)
	or a
	jr z,smg_fire
	ld de,00010h
	add ix,de
	djnz smg_slot
	ret
smg_fire:
	ld a,001h
	ld (weapon_used),a
	ld (ix+actor.kind),fired_smg
	ld (ix+actor.state),000h
	call place_muzzle_0b
	call smg_aim
	ld a,(ix+actor.pos_y)
	ld (ix+bullet.start_y),a
	ld a,(ix+actor.pos_x)
	ld (ix+bullet.start_x),a
	ld a,(suppressor)
	or a
	call z,phase_low_0b
	call shot_sound
	ld hl,smg_spray
	inc (hl)
	ld a,(hl)
	cp 008h
	ret c
	xor a
	ld (hl),a
	ret
; AA11h. The shot of either gun: sfx_shot, or sfx_shot_silenced with the suppressor.
shot_sound:
	ld a,(suppressor)
	or a
	jp z,sfx_shot
	jp sfx_shot_silenced
; AA1Bh. The direction of this round: entry smg_spray of the eight smg_fan has for dir.
; scale_08_0b turns it into the slot's two speed words.
smg_aim:
	ld a,(dir)
	dec a
	add a,a
	add a,a
	add a,a
	ld b,a
	ld a,(smg_spray)
	add a,b
	ld hl,smg_fan
	call add_hl_a
	ld a,(hl)
	ld b,008h
	call scale_08_0b
	ld (ix+actor.dpos_y_frac),e
	ld (ix+actor.dpos0),d
	ld (ix+actor.dpos_x_frac),l
	ld (ix+actor.dpos1),h
	ret
smg_fan:
	defb 006h, 007h, 008h, 007h, 006h, 005h, 004h, 005h, 012h, 013h, 014h, 013h, 012h, 011h, 010h, 011h, 00ch
smg_fan_rest:
	defb 00dh, 00eh, 00dh, 00ch, 00bh, 00ah, 00bh, 000h
	defb 001h, 002h, 001h, 000h, 017h, 016h, 017h
; AA60h. A round is gone 40h pixels from where it left the gun, in Y or X.
shot_range:
	ld a,(ix+bullet.start_y)
	sub (ix+actor.pos_y)
	jr nc,shot_range_y
	neg
shot_range_y:
	cp 040h
	jr nc,shot_range_end
	ld a,(ix+bullet.start_x)
	sub (ix+actor.pos_x)
	jr nc,shot_range_x
	neg
shot_range_x:
	cp 040h
	ret c
shot_range_end:
	xor a
	ld (ix+actor.kind),a
	ret
; AA80h. The remote missile, one at a time. Refused where Metal Gear is.
use_remote:
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,remote_fire
	ld a,(screen_id)
	cp 008h
	jp z,sfx_refuse
remote_fire:
	ld a,(ix+actor.kind)
	cp fired_remote
	ret z
	ld (ix+actor.kind),fired_remote
	xor a
	ld (ix+actor.state),a
	ld (remote_steered),a
	inc a
	ld (weapon_used),a
	call place_muzzle_0b
	ld hl,bank_06.remote_off
	ld a,(dir)
	ld (ix+remote.dir),a
	call copy4_dir_0b
	jp sfx_missile
; AAB6h. A press of a direction steers it. remote_steered lets it hit Snake too.
shot_remote:
	ld a,(input_edge)
	and 00fh
	ret z
	ld b,001h
	rra
	jr c,remote_turn
	inc b
	rra
	jr c,remote_turn
	inc b
	rra
	jr c,remote_turn
	inc b
remote_turn:
	ld a,b
	ld (ix+remote.dir),a
	ld hl,bank_06.remote_off
	call shot_speed_set_0b
	ld a,001h
	ld (remote_steered),a
	ret
; AADAh. Lets the mouse go, one at a time, on a line of the 8-pixel grid. Refused where
; Metal Gear is.
use_mouse:
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,mouse_go
	ld a,(screen_id)
	cp 008h
	jp z,sfx_refuse
mouse_go:
	ld ix,shots
	ld a,(ix+actor.kind)
	cp fired_mouse
	ret z
	ld (ix+actor.kind),fired_mouse
	xor a
	ld (ix+actor.state),a
	ld (ix+actor.pos_y_frac),a
	ld (ix+actor.pos_x_frac),a
	ld (ix+mouse.step),a
	ld (ix+mouse.ticks),a
	ld (ix+mouse.turns),a
	inc a
	ld (weapon_used),a
	ld a,(pos_y)
	ld b,a
	ld a,(pose_dy)
	add a,b
	sub 008h
	and 0f8h
	ld (ix+actor.pos_y),a
	ld a,(pos_x)
	and 0f8h
	ld (ix+actor.pos_x),a
	ld a,(dir)
	ld (ix+mouse.first_dir),a
	ld (ix+mouse.dir),a
	ld hl,bank_06.mouse_off
	call copy4_dir_0b
	jp sfx_squeak
; AB37h. The mouse runs straight on. At a wall it turns. Off the screen it is gone.
shot_mouse:
	call mouse_feet
	ld a,(ix+actor.pos_y)
	cp 0c0h
	jp nc,mouse_gone
	ld a,(ix+actor.pos_x)
	cp 0c0h
	jp nc,mouse_gone
	call mouse_at_refuse_pit
	jr c,mouse_turn
	call mouse_ahead
	call map_blocked_0b
	jr c,mouse_turn
	ret
; AB58h. Turns it to B, and moves it so that it stays on its line. It does not run this
; frame.
mouse_turn_to:
	ld (ix+mouse.turned),001h
	ld a,(ix+mouse.dir)
	ld (ix+mouse.dir),b
	dec a
	dec b
	rlca
	rlca
	add a,b
	ld hl,mouse_turn_shifts
	call lookup_word
	ld a,(ix+actor.pos_y)
	add a,l
	ld (ix+actor.pos_y),a
	ld a,(ix+actor.pos_x)
	add a,h
	ld (ix+actor.pos_x),a
	ld a,b
	inc a
	ld hl,bank_06.mouse_off
	jp shot_speed_set_0b
mouse_turn_shifts:
	defw 00000h
	defw 00000h
	defw 0f800h
	defw 00000h
	defw 00000h
	defw 00000h
	defw 0f808h
	defw 00008h
	defw 000f8h
	defw 00000h
	defw 00000h
	defw 00000h
	defw 008f8h
	defw 00800h
	defw 00000h
	defw 00000h

; ABA3h. Carry at the refuse pit of Zanzibar B2, screen 10h: it runs left there and is
; at X 48h. It turns as at a wall.
mouse_at_refuse_pit:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	jr nz,mouse_at_refuse_pit_no
	ld a,(screen_id)
	cp 010h
	jr nz,mouse_at_refuse_pit_no
	ld a,(ix+mouse.dir)
	cp 003h
	jr nz,mouse_at_refuse_pit_no
	ld a,(ix+actor.pos_x)
	cp 048h
	ret
mouse_at_refuse_pit_no:
	or a
	ret
; A wall ahead. It looks to its left and right and takes a free side, one at random when
; both are. With none, or at its sixth turn, it is gone.
mouse_turn:
	inc (ix+mouse.turns)
	ld a,(ix+mouse.turns)
	cp 006h
	jr nc,mouse_gone
	ld a,(ix+mouse.dir)
	cp 003h
	ld b,001h
	jr nc,mouse_turn_first
	ld b,003h
mouse_turn_first:
	ld a,b
	call mouse_way_blocked
	ld c,000h
	jr c,mouse_turn_second
	inc c
mouse_turn_second:
	inc b
	ld a,b
	call mouse_way_blocked
	jr c,mouse_turn_pick
	set 1,c
mouse_turn_pick:
	ld a,c
	or a
	jr z,mouse_gone
	cp 003h
	jr z,mouse_turn_any
	ld a,c
	rra
	jp nc,mouse_turn_to
	dec b
	jp mouse_turn_to
mouse_turn_any:
	ld hl,tick
	ld a,r
	xor (hl)
	rra
	rra
	jp c,mouse_turn_to
	dec b
	jp mouse_turn_to
; AC07h. Carry when way A is blocked.
mouse_way_blocked:
	push bc
	call mouse_beside
	call map_blocked_0b
	pop bc
	ret
; AC10h. It is gone. mouse_noticed is cleared.
mouse_gone:
	xor a
	ld (ix+actor.kind),a
	ld (drawn_weapon),a
	ld (mouse_noticed),a
	jp snd_stop_loop
; AC1Dh. HL is the point it runs into.
mouse_ahead:
	ld a,(ix+mouse.dir)
	ld hl,mouse_ahead_steps
	jr mouse_point
; AC25h. HL is the point 8 pixels from it in way A.
mouse_beside:
	ld hl,mouse_beside_steps
mouse_point:
	dec a
	call lookup_word
	ld a,(ix+actor.pos_y)
	add a,l
	ld l,a
	ld a,(ix+actor.pos_x)
	add a,h
	ld h,a
	ret
mouse_ahead_steps:
	defw 000ffh
	defw 00010h
	defw 0ff00h
	defw 01000h
mouse_beside_steps:
	defw 000f8h
	defw 00008h
	defw 0f800h
	defw 00800h

; AC47h. Every other frame the other picture of its walk.
mouse_feet:
	inc (ix+mouse.ticks)
	ld a,(ix+mouse.ticks)
	rra
	ret nc
	ld a,(ix+mouse.step)
	xor 001h
	ld (ix+mouse.step),a
	ret
; AC58h. The throw begins when throw_ready is set. The grenade stays in Snake's hand
; until throw_tick lets go.
use_grenade:
	ld hl,throw_ready
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	ld b,fired_grenade
	call throw_start
	ld a,(weapon_used)
	or a
	ret z
	jr grenade_speed
; AC6Ch. Puts a grenade of kind B in the first slot, unless it is there already or
; something explodes.
throw_start:
	ld ix,shots
	ld a,(ix+actor.kind)
	cp b
	ret z
	ld a,(explosions)
	or a
	ret nz
	ld (ix+actor.kind),b
	xor a
	ld (ix+actor.state),a
	inc a
	ld (weapon_used),a
	ld hl,bank_06.thrown_off
	jp shot_place_0b
; AC8Bh. The gas grenade, the same way. Refused where Metal Gear is, and there is only
; one gas cloud at a time.
use_gas:
	ld hl,throw_ready
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,use_gas_go
	ld a,(screen_id)
	cp 008h
	jp z,sfx_refuse
use_gas_go:
	ld a,(gas_cloud_on)
	or a
	ret nz
	ld b,fired_gas
	call throw_start
	ld a,(weapon_used)
	or a
	ret z
	ld hl,gas_grenade_speeds
	jr thrown_speed
grenade_speed:
	ld hl,grenade_speeds
thrown_speed:
	push hl
	call shot_speed_ptr
	pop hl
	ld a,(dir)
	dec a
	add a,a
	ld b,a
	add a,a
	add a,b
	call add_hl_a
	ld bc,00006h
	ldir
	xor a
	ld (de),a
	inc de
	ld (de),a
	ld a,(dir)
	ld (ix+thrown.dir),a
	ret
; For up, down, left and right: its speed in Y and in X, and what is added to the speed
; in Y each frame. It flies in a curve.
grenade_speeds:
	defb 000h,0eeh,090h,0ffh,0a0h,001h,000h,0f7h
	defb 060h,000h,0a0h,001h,080h,0f9h,000h,0fah
	defb 050h,001h,080h,0f9h,000h,006h,050h,001h
; The same for the gas grenade: up and down it slows down, left and right it falls.
gas_grenade_speeds:
	defb 000h,0f8h,000h,0ffh,000h,000h,000h,008h
	defb 000h,001h,000h,000h,000h,004h,000h,0f6h
	defb 000h,000h,000h,004h,000h,006h,000h,000h
; AD09h. In the air. The pull is added to its speed.
shot_thrown:
	ld a,(ix+actor.state)
	or a
	ret z
	call thrown_lands
	ld a,(ix+actor.kind)
	or a
	ret z
	ld e,(ix+actor.dpos_y_frac)
	ld d,(ix+actor.dpos0)
	ld l,(ix+thrown.pull_y_frac)
	ld h,(ix+thrown.pull_y)
	add hl,de
	ld (ix+actor.dpos_y_frac),l
	ld (ix+actor.dpos0),h
	ld e,(ix+actor.dpos_x_frac)
	ld d,(ix+actor.dpos1)
	ld l,(ix+thrown.pull_x_frac)
	ld h,(ix+thrown.pull_x)
	add hl,de
	ld (ix+actor.dpos_x_frac),l
	ld (ix+actor.dpos1),h
	ret
; AD3Dh. Has it reached throw_y or throw_x? By the way it was thrown.
thrown_lands:
	ld a,(ix+thrown.dir)
	dec a
	call dispatch_a
	defw thrown_lands_up
	defw thrown_lands_down
	defw thrown_lands_left
	defw thrown_lands_right
; AD4Ch. Up. The grenade comes down again and lands on its way back.
thrown_lands_up:
	ld a,(ix+actor.pos_y)
	cp 0c8h
	ret nc
	ld a,(ix+actor.kind)
	cp fired_gas
	jr z,gas_grenade_lands_up
	ld a,(ix+actor.dpos0)
	rla
	ret c
	ld a,(throw_y)
	cp (ix+actor.pos_y)
	ret nc
; It lands. On the screen a grenade explodes at throw_y and throw_x, and the gas starts
; there.
thrown_landed:
	ld b,(ix+actor.kind)
	xor a
	ld (ix+actor.kind),a
	ld (drawn_weapon),a
	ld a,(throw_y)
	cp 0b8h
	ret nc
	ld l,a
	ld a,(throw_x)
	cp 0b8h
	ret nc
	ld h,a
	ld a,b
	cp fired_gas
	jr z,gas_grenade_landed
	ld c,000h
	jp explode_0b
gas_grenade_landed:
	ld e,l
	ld d,h
	jp gas_cloud_start
; The gas grenade lands as soon as it is that far up.
gas_grenade_lands_up:
	ld a,(throw_y)
	cp (ix+actor.pos_y)
	ret c
	jr thrown_landed
; AD95h. Down.
thrown_lands_down:
	ld a,(ix+actor.pos_y)
	cp 0c8h
	ret nc
	ld a,(throw_y)
	cp (ix+actor.pos_y)
	ret nc
	jr thrown_landed
; ADA4h. Left.
thrown_lands_left:
	ld a,(throw_x)
	cp 0c8h
	ret nc
	ld a,(ix+actor.pos_x)
	sub 008h
	ld c,a
	ld a,(throw_x)
	cp c
	ret c
	jr thrown_landed
; ADB7h. Right.
thrown_lands_right:
	ld a,(throw_x)
	cp (ix+actor.pos_x)
	ret nc
	jr thrown_landed
; ADC0h. The camouflage mat. Snake has to face up or down, and there is only one.
; Refused between bridge_reached and Natasha's death, and where camo_mat_place says so.
use_camo:
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	jr z,use_camo_go
	ld a,(story_flags+(story_natasha_dead>>3))
	rra
	jp nc,sfx_refuse
use_camo_go:
	ld a,(dir)
	cp 003h
	jp nc,sfx_refuse
	ld ix,camo_mat
	ld a,(ix+laid.place)
	or a
	ret nz
	call camo_mat_place
	jp c,sfx_refuse
	call camo_mat_draw
	ld a,001h
	ld (weapon_used),a
	jp sfx_place
; ADF0h. Lays the mat in front of Snake. Carry refuses it: off the screen, an actor or a
; wall in the way, the sonar, the floor-10 box or a beam under it, or ground camo_ground_refuses and
; camo_while_choked refuse. Otherwise the slot gets the cell and where it lies (the kind).
camo_mat_place:
	call camo_in_front
	call camo_off_screen
	ret c
	ld a,(ix+laid.pos_y)
	add a,022h
	ld l,a
	ld a,(ix+laid.pos_x)
	add a,009h
	ld h,a
	ld de,00a23h
	push de
	push hl
	call ground_taken_0b
	pop hl
	pop de
	ret c
	call call_sensor
	ret c
	call camo_on_wall
	ret c
	call camo_ground_refuses
	ret c
	call bridge_scene_here
	ret c
	call camo_while_choked
	ret c
	ld a,(cell0)
	ld (ix+laid.cell0),a
	ld a,(cell1)
	ld (ix+laid.cell1),a
	xor a
	ld (ix+laid.state),a
	ld (ix+laid.timer),a
	inc a
	ld (ix+laid.field_07),a
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,camo_mat_place_put
	dec b
	ld a,(in_truck)
	or a
	jr nz,camo_mat_place_put
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,camo_mat_place_put
	ld b,001h
camo_mat_place_put:
	ld (ix+laid.place),b
nc_ret:
	and a
	ret
; AE57h. Carry on Pettrovich's screen while he hangs on to Snake.
camo_while_choked:
	ld a,(pager_index)
	cp zone_prison_b1
	jr nz,nc_ret
	ld a,(screen_id)
	cp 005h
	jr nz,nc_ret
	ld a,(bosses+020h+actor.state)
	cp 00dh
	jr nz,nc_ret
	scf
	ret
; AE6Eh. Carry on ground that takes no mat: tile_kind, the arrival on B3, the swamp, the
; jungle.
camo_ground_refuses:
	ld a,(tile_kind)
	or a
	jr nz,camo_ground_refuses_yes
	ld a,(b3_arrival)
	or a
	jr nz,camo_ground_refuses_yes
	ld a,(on_swamp)
	or a
	jr nz,camo_ground_refuses_yes
	ld a,(in_jungle)
	or a
	ret z
camo_ground_refuses_yes:
	scf
	ret
; AE87h. Its place: above or below Snake.
camo_in_front:
	ld a,(dir)
	dec a
	ld hl,camo_spots
	call lookup_word
	ld a,(pos_y)
	add a,l
	ld (ix+laid.pos_y),a
	ld a,(pos_x)
	add a,h
	ld (ix+laid.pos_x),a
	ret
camo_spots:
	defw 0f8d0h
	defw 0f804h
; AEA4h. Carry when it would stick out below or to the right.
camo_off_screen:
	ld a,(ix+laid.pos_y)
	cp 09eh
	ccf
	ret c
	ld a,(ix+laid.pos_x)
	cp 0b0h
	ccf
	ret
; AEB2h. The mat appearing on a page, if it is on this screen. Falls into camo_mat_draw.
camo_mat_appear:
	call camo_mat_on_screen
	ret nz
; AEB6h. Saves the 12h by 22h block of the picture under the mat to EEB0h on the other
; page, then draws the mat, a 10h by 20h rectangle of color 0Dh, on vram_page.
camo_mat_draw:
	call camo_mat_pos
	push hl
	call camo_save_under
	pop hl
	ld de,01020h
	ld c,00dh
	ld a,(vram_page)
	jp rect
; AEC9h. Draws the mat again if it is on this screen, without saving what is under it.
camo_mat_redraw:
	call camo_mat_on_screen
	ret nz
	call camo_mat_pos
	ld de,01020h
	ld c,00dh
	ld a,(vram_page)
	jp rect
; AEDBh. Keeps the 12h by 22h block under the mat on the other page.
camo_save_under:
	ld de,0eeb0h
	ld bc,01222h
	jp hmmm_to_other
; AEE4h. Snake takes the mat up. The ground under it is put back.
camo_mat_lift:
	xor a
	ld (ix+laid.place),a
	ld (drawn_weapon),a
	call camo_mat_pos
	ld de,0eeb0h
	ex de,hl
	ld bc,01222h
	jp hmmm_from_other
; AEF8h. Its place in HL.
camo_mat_pos:
	ld l,(ix+laid.pos_y)
	ld h,(ix+laid.pos_x)
	ret
; AEFFh. Z when there is a mat and it lies here: the same kind of place, the same cell.
camo_mat_on_screen:
	ld ix,camo_mat
	ld a,(ix+laid.place)
	or a
	jr z,camo_mat_on_screen_no
	call camo_mat_place_same
	ret nz
	ld a,(cell0)
	cp (ix+laid.cell0)
	ret nz
	ld a,(cell1)
	cp (ix+laid.cell1)
	ret
camo_mat_on_screen_no:
	ld a,0ffh
	sub 050h
	ret
; AF20h. Carry when a wall is under any of eight points of the mat.
camo_on_wall:
	call camo_mat_pos
	call tile_blocked_0b
	ret c
	call camo_on_wall_row
	ret c
	ld a,l
	sub 018h
	ld l,a
	ld a,h
	add a,00fh
	ld h,a
	call tile_blocked_0b
	ret c
; AF37h. Three points, 8 apart in Y.
camo_on_wall_row:
	ld b,003h
camo_on_wall_loop:
	ld a,l
	add a,008h
	ld l,a
	push bc
	call tile_blocked_0b
	pop bc
	ret c
	djnz camo_on_wall_loop
	and a
	ret
; AF47h. Once a frame while a mat lies here. It is gone when Snake is more than one cell
; away. A crouch (player_state 2) within 4 pixels of it sideways hides him: under_camo
; and expose_side get 1 or 2 for the side he sticks out of, and expose how much of him
; still shows. Anywhere else, or on his feet, he is in full view (expose 20h).
; player_state 0Bh leaves it alone.
camo_mat_tick:
	ld ix,camo_mat
	ld a,(ix+laid.place)
	or a
	ret z
	call camo_mat_place_same
	ret nz
	call camo_mat_keep
	ret nc
	call camo_mat_place_same
	ret nz
	ld a,(player_state)
	cp act_span
	ret z
	cp act_crouch
	jr nz,camo_mat_tick_seen
	ld a,(cell0)
	cp (ix+laid.cell0)
	ret nz
	ld a,(cell1)
	cp (ix+laid.cell1)
	ret nz
	ld a,(pos_x)
	sub 008h
	sub (ix+laid.pos_x)
	jr nc,camo_mat_tick_beside
	neg
camo_mat_tick_beside:
	cp 004h
	jr nc,camo_mat_tick_seen
	ld a,(pos_y)
	inc a
	sub (ix+laid.pos_y)
	ret c
	cp 020h
	jr nc,camo_mat_tick_above
	ld b,a
	ld a,020h
	sub b
	cp 020h
	jr nc,camo_mat_tick_seen
	ld (expose),a
	ld a,002h
	ld (expose_side),a
	ld (under_camo),a
	ret
camo_mat_tick_above:
	sub 020h
	cp 020h
	jr nc,camo_mat_tick_seen
	ld (expose),a
	ld a,001h
	ld (expose_side),a
	ld (under_camo),a
	ret
camo_mat_tick_seen:
	xor a
	ld (under_camo),a
	ld (expose_side),a
	ld a,020h
	ld (expose),a
	ret
; AFC3h. Z when Snake is in the kind of place the mat lies in. B is that place: 3
; in_car, 2 in_truck, 4 gfx_id, 1 none of them.
camo_mat_place_same:
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,camo_mat_place_test
	dec b
	ld a,(in_truck)
	or a
	jr nz,camo_mat_place_test
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,camo_mat_place_test
	ld b,001h
camo_mat_place_test:
	ld a,b
	cp (ix+laid.place)
	ret
; AFE1h. Carry when Snake is within one cell of the mat both ways. Otherwise the mat is
; gone and drawn_weapon is cleared.
camo_mat_keep:
	ld a,(cell0)
	sub (ix+laid.cell0)
	jr nc,camo_mat_keep_cell0
	neg
camo_mat_keep_cell0:
	cp 002h
	jr nc,camo_mat_lost
	ld a,(cell1)
	sub (ix+laid.cell1)
	jr nc,camo_mat_keep_cell1
	neg
camo_mat_keep_cell1:
	cp 002h
	ret c
camo_mat_lost:
	xor a
	ld (ix+laid.place),a
	ld (drawn_weapon),a
	ret
; B004h. The Stinger. Taking it out starts the aiming. Not in room 39h.
use_stinger:
	ld a,(gfx_id)
	cp 039h
	ret z
	ld ix,shots
	ld a,(ix+actor.kind)
	cp fired_stinger
	ret z
	ld a,001h
	ld (weapon_used),a
	ld (ix+actor.kind),fired_stinger
	xor a
	ld (ix+actor.state),a
	ld (ix+actor.pos_y_frac),a
	ld (ix+actor.pos_x_frac),a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos0),a
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.dpos1),a
	ld (ix+stinger.picture),a
	ld a,(pos_y)
	ld b,a
	ld a,(pose_dy)
	add a,b
	sub 028h
	ld (ix+actor.pos_y),a
	ld a,(pos_x)
	sub 008h
	ld (ix+actor.pos_x),a
	ld (ix+stinger.aim_row),008h
	ld (ix+stinger.aim_col),008h
	jp stinger_sight_move
; B056h. The Stinger, by state.
shot_stinger:
	ld a,(ix+actor.state)
	call dispatch_a
	defw stinger_aiming
	defw stinger_up
	defw stinger_away
	defw stinger_down
; B064h. State 0. The directions move the sight over the 3 by 3 screens of the radar.
; The button fires.
stinger_aiming:
	ld a,(input_edge)
	bit 4,a
	jr nz,stinger_fire
	ld a,(input)
	and 00fh
	ret z
	call stinger_steer
	call stinger_sight_move
	ret
stinger_fire:
	inc (ix+actor.state)
	xor a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.dpos1),a
	inc a
	ld (ix+stinger.picture),a
	ld (ix+actor.dpos0),0fah
	ld a,(ix+actor.pos_y)
	ld (ix+stinger.leg),a
	ld a,(ix+stinger.aim_row)
	ld hl,stinger_aim
	ld (hl),a
	inc hl
	ld a,(ix+stinger.aim_col)
	ld (hl),a
	call sfx_missile
	push ix
	ld a,(equipped_weapon)
	call weapon_spend_0b
	pop ix
	ret
; B0ADh. State 1. It goes up. After 10h pixels the second picture, after 20h it is out
; of sight.
stinger_up:
	ld a,(ix+stinger.leg)
	sub (ix+actor.pos_y)
	cp 010h
	ret c
	cp 020h
	jr nc,stinger_up_end
	ld a,002h
	ld (ix+stinger.picture),a
	ret
stinger_up_end:
	ld (ix+stinger.leg),008h
	inc (ix+actor.state)
	xor a
	ld (ix+stinger.picture),a
	ld (ix+actor.dpos0),a
	ret
; B0CFh. State 2. 8 frames later it comes down where the sight was.
stinger_away:
	dec (ix+stinger.leg)
	ret nz
	call stinger_place
	call stinger_goal_cell
	call stinger_in_sight
	xor a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos0),006h
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.dpos1),a
	inc (ix+actor.state)
	ld a,001h
	ld (stinger_sprite_skip),a
	ret
; B0F3h. Its place in the cell it comes down in. leg becomes the Y it hits, and it
; starts 40h above.
stinger_place:
	ld a,(ix+stinger.aim_row)
	cp 006h
	jr c,stinger_place_y
	sub 006h
	cp 006h
	jr c,stinger_place_y
	sub 006h
stinger_place_y:
	call stinger_step_pos
	ld (ix+stinger.leg),a
	sub 040h
	jr nc,stinger_place_top
	xor a
stinger_place_top:
	ld (ix+actor.pos_y),a
	ld a,(ix+stinger.aim_col)
	cp 006h
	jr c,stinger_place_x
	sub 006h
	cp 006h
	jr c,stinger_place_x
	sub 006h
stinger_place_x:
	call stinger_step_pos
	ld (ix+actor.pos_x),a
	ret
; B126h. A step of the sight is 20h pixels. The first is at 10h.
stinger_step_pos:
	rlca
	rlca
	rlca
	rlca
	rlca
	add a,010h
	ret
; B12Eh. It is seen only when it comes down on Snake's screen.
stinger_in_sight:
	ld b,000h
	ld a,(cell0)
	cp (ix+stinger.aim_row)
	jr nz,stinger_in_sight_put
	ld a,(cell1)
	cp (ix+stinger.aim_col)
	jr nz,stinger_in_sight_put
	ld b,003h
stinger_in_sight_put:
	ld (ix+stinger.picture),b
	ret
; B146h. aim_row and aim_col become the cell: one up, the same or one down, and the same
; for left and right.
stinger_goal_cell:
	ld b,001h
	ld a,(ix+stinger.aim_row)
	cp 006h
	jr c,stinger_goal_cell0
	dec b
	cp 00ch
	jr c,stinger_goal_cell0
	dec b
stinger_goal_cell0:
	ld a,(cell0)
	add a,b
	ld (ix+stinger.aim_row),a
	ld b,0ffh
	ld a,(ix+stinger.aim_col)
	cp 006h
	jr c,stinger_goal_cell1
	inc b
	cp 00ch
	jr c,stinger_goal_cell1
	inc b
stinger_goal_cell1:
	ld a,(cell1)
	add a,b
	ld (ix+stinger.aim_col),a
	ret
; B173h. State 3. The last picture 18h above the ground. At leg it explodes, here or in
; its cell.
stinger_down:
	ld a,(ix+stinger.leg)
	sub 008h
	sub (ix+actor.pos_y)
	jr c,stinger_lands
	cp 010h
	ret nc
	ld a,(ix+stinger.picture)
	or a
	ret z
	ld a,004h
	ld (ix+stinger.picture),a
	ret
stinger_lands:
	xor a
	ld (ix+actor.kind),a
	ld (drawn_weapon),a
	ld e,(ix+stinger.aim_row)
	ld d,(ix+stinger.aim_col)
	ld l,(ix+stinger.leg)
	ld h,(ix+actor.pos_x)
	ld c,000h
	ld a,(cell0)
	cp e
	jp nz,explode_go_0b
	ld a,(cell1)
	cp d
	jp nz,explode_go_0b
	jp explode_at_0b
; B1B1h. One step of the sight per frame, up to 11h.
stinger_steer:
	rra
	jr c,stinger_steer_up
	rra
	jr c,stinger_steer_down
	rra
	jr c,stinger_steer_left
	ld a,(ix+stinger.aim_col)
	cp 011h
	ret nc
	inc (ix+stinger.aim_col)
	ret
stinger_steer_up:
	ld a,(ix+stinger.aim_row)
	or a
	ret z
	dec (ix+stinger.aim_row)
	ret
stinger_steer_down:
	ld a,(ix+stinger.aim_row)
	cp 011h
	ret nc
	inc (ix+stinger.aim_row)
	ret
stinger_steer_left:
	ld a,(ix+stinger.aim_col)
	or a
	ret z
	dec (ix+stinger.aim_col)
	ret
; B1E0h. sight_y and sight_x from the two steps.
stinger_sight_move:
	ld a,(ix+stinger.aim_row)
	ld hl,stinger_sight_steps
	call add_hl_a
	ld a,(hl)
	add a,016h
	ld (ix+stinger.sight_y),a
	ld a,(ix+stinger.aim_col)
	ld hl,stinger_sight_steps
	call add_hl_a
	ld a,(hl)
	add a,0c4h
	ld (ix+stinger.sight_x),a
	ret
stinger_sight_steps:
	defb 001h,004h,007h,00ah,00dh,010h,014h,017h
	defb 01ah,01dh,020h,023h,027h,02ah,02dh,030h
	defb 033h,036h
; B211h. The lighter. With the hairspray equipped it throws the long flame (flame_mode
; 2), otherwise it only flickers for 0Ch frames (flame_mode 1). Not after Big Boss is
; beaten.
use_lighter:
	ld a,(story_flags+(story_big_boss_beaten>>3))
	bit 7-(story_big_boss_beaten&7),a
	ret nz
	ld hl,flame_mode
use_lighter_go:
	ld a,(hl)
	or a
	ret nz
	ld a,(equipped_item)
	cp equip_spray
	ld a,002h
	ld b,a
	jr z,use_lighter_mode
	dec a
	ld b,00ch
use_lighter_mode:
	ld (hl),a
	ld c,a
	inc l
	xor a
use_lighter_put:
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),b
	ld a,001h
	ld (weapon_used),a
	dec c
	jp z,sfx_switch
	jp sfx_flame
; B23Fh. flame_mode clear returns. Blanks the sprite row and paints its color. A count of 1 finishes the run. Otherwise the phase steps and the sprites are placed.
flame_tick:
	ld a,(flame_mode)
	or a
	ret z
	call flame_sprites_hide
	call flame_colors
	ld a,(flame_mode)
	dec a
	jp z,flame_flicker
	call flame_grow
	jr flame_draw
; B256h. flame_phase selects the phase. The count at flame_wait steps flame_len up, holds, then steps it down until flame_mode clears.
flame_grow:
	ld a,(flame_phase)
	dec a
	jr z,flame_hold
	dec a
	jr z,flame_shrink
	ld hl,flame_wait
	dec (hl)
	ret nz
	ld (hl),002h
	ld a,001h
	call flame_len_add
	cp 004h
	ret c
	ld hl,flame_phase
	inc (hl)
	inc l
	inc l
	ld (hl),004h
	ret
flame_hold:
	ld hl,flame_wait
	dec (hl)
	ret nz
	ld (hl),001h
	dec l
	dec l
	inc (hl)
	ret
flame_shrink:
	ld hl,flame_wait
	dec (hl)
	ret nz
	ld (hl),002h
	ld a,0ffh
	call flame_len_add
	or a
	ret nz
	xor a
	ld (flame_mode),a
	ret
; B295h. Adds A to flame_len and returns the sum.
flame_len_add:
	ld hl,flame_len
	add a,(hl)
	ld (hl),a
	ret
flame_draw:
	ld a,(flame_len)
	or a
	ret z
	ld b,a
	call flame_place
	ld a,e
	cp 0b1h
	ret nc
	ld a,d
	cp 0b1h
	ret nc
	call flame_pattern
	ld hl,sprite_attr+010h
flame_draw_loop:
	call flame_sprite_put
	ld a,c
	add a,004h
	ld c,a
	call flame_next_place
	djnz flame_draw_loop
	ret
; B2BFh. C is the flame_patterns byte for dir.
flame_pattern:
	ld a,(dir)
	dec a
	ld hl,flame_patterns
	call add_hl_a
	ld c,(hl)
	ret
; B2CBh. The next piece of the flame, 10h further in dir. Past the edge of the screen it
; is hidden.
flame_next_place:
	ld a,(dir)
	dec a
	jr z,flame_next_up
	dec a
	jr z,flame_next_down
	dec a
	jr z,flame_next_left
	ld a,d
	add a,010h
	ld d,a
	cp 0b1h
	ret c
	ld e,0e0h
	ret
flame_next_up:
	ld a,e
	cp 0e0h
	ret z
	sub 010h
	ld e,a
	cp 0b1h
	ret c
	ld e,0e0h
	ret
flame_next_down:
	ld a,e
	cp 0e0h
	ret z
	add a,010h
	ld e,a
	cp 0b1h
	ret c
	ld e,0e0h
	ret
flame_next_left:
	ld a,d
	sub 010h
	ld d,a
	cp 0b1h
	ret c
	ld e,0e0h
	ret
; B305h. Counts flame_wait down. At 0, flame_mode clears. Otherwise the small flame is put at the lighter.
flame_flicker:
	ld hl,flame_wait
	dec (hl)
	jr z,flame_out
	call flicker_pattern
	jr flicker_draw
flame_out:
	xor a
	ld (flame_mode),a
	ret
; B315h. Meant to give pattern 10h or 14h by turns, from tick. But RRA does not set Z, and
; Z is clear from the dec in flame_flicker, so it is always 14h (docs/UNUSED.md).
flicker_pattern:
	ld a,(tick)
	rra
	rra
	ld c,010h
	ret z
	ld c,014h
	ret
flicker_draw:
	call flicker_place
	ld hl,sprite_attr+010h
; B326h. Y at or above C0h forces X to E0h, then places the sprite.
flame_sprite_put:
	ld a,d
	cp 0c0h
	jp c,put_sprite
	ld e,0e0h
	jp put_sprite
; B331h. DE is pos_y and pos_x plus the flicker_places word for dir.
flicker_place:
	ld hl,flicker_places
	jr flame_place_go
; B336h. DE is pos_y and pos_x plus the flame_places word for dir. Both must be below B1h.
flame_place:
	ld hl,flame_places
flame_place_go:
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld a,(pos_y)
	add a,e
	ld e,a
	ld a,(pos_x)
	add a,d
	ld d,a
flame_ret:
	ret
; B34Fh. Fills 10h bytes at DC10h with E0h.
flame_sprites_hide:
	ld hl,sprite_attr+010h
	ld bc,0000fh
	ld a,0e0h
	jp fill_with
; B35Ah. The flame flashes between two colors, every frame.
flame_colors:
	ld a,(tick)
	rra
	ld a,00ah
flame_colors_pick:
	jr c,flame_colors_put
	dec a
flame_colors_put:
	ld hl,sprite_color+040h
	ld bc,0003fh
	jp fill_with
flame_patterns:
	defb 020h,0e0h,030h,0f0h
flicker_places:
	defw 0f8d0h
	defw 0f6deh
	defw 0f0d5h
	defw 000d5h
flame_places:
	defw 0f8d0h
	defw 0f6f0h
	defw 0e8ddh
	defw 008ddh
; B380h. A plastic explosive, up to eight. weapon_used stays clear when plastic_place
; refuses.
use_plastic:
	ld ix,plastics
	ld b,008h
plastic_slot:
	ld a,(ix+laid.place)
	or a
	jr z,plastic_slot_free
	ld de,00010h
	add ix,de
	djnz plastic_slot
	jp sfx_refuse
plastic_slot_free:
	push bc
	call plastic_place
	pop bc
	ld a,(weapon_used)
	or a
	jp z,sfx_refuse
	ld hl,plastic_placed
	ld (hl),001h
	call plastic_draw
	jp sfx_place
; B3ADh. Lays it in front of Snake. Refused on something that lies there already, the
; sonar box, a beam, the bridge in its scene, and ground camo_ground_refuses names. With
; plastic_timer it goes off after 40h frames, otherwise when the player presses the
; button.
plastic_place:
	call plastic_spot
	call laid_place_min
	ld a,e
	cp 0b9h
	ret nc
	ld a,d
	cp 0b9h
	ret nc
	ld (ix+laid.pos_y),e
	ld (ix+laid.pos_x),d
	ld a,e
	add a,00ch
	ld l,a
	ld a,d
	add a,004h
	ld h,a
	ld de,00810h
	push de
	push hl
	call ground_taken_0b
	pop hl
	pop de
	ret c
	call call_sensor
	ret c
	call bridge_scene_here
	ret c
	ld a,(tile_kind)
	or a
	ret nz
	ld a,(b3_arrival)
	or a
	ret nz
	ld a,(on_swamp)
	or a
	ret nz
	ld a,(in_jungle)
	or a
	ret nz
	ld a,001h
	ld (weapon_used),a
	ld (ix+laid.state),000h
	call plastic_class_put
	ld a,(plastic_timer)
	or a
	jr z,plastic_place_cell
	ld a,(ix+laid.place)
	add a,080h
	ld (ix+laid.place),a
plastic_place_cell:
	ld a,(cell0)
	ld (ix+laid.cell0),a
	ld a,(cell1)
	ld (ix+laid.cell1),a
	ld (ix+laid.timer),040h
	ret
; B41Bh. Its kind of place: 3 an elevator car, 2 in_truck, 4 a room, 1 the map.
plastic_class_put:
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,plastic_class_put_end
	dec b
	ld a,(in_truck)
	or a
	jr nz,plastic_class_put_end
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,plastic_class_put_end
	ld b,001h
plastic_class_put_end:
	ld (ix+laid.place),b
	ret
; B438h. At least 4 in Y and X.
laid_place_min:
	ld a,e
	cp 004h
	jr nc,laid_place_min_x
	ld e,004h
laid_place_min_x:
	ld a,d
	cp 004h
	ret nc
	ld d,004h
	ret
; B446h. In front of Snake, on even pixels.
plastic_spot:
	ld a,(dir)
	dec a
	add a,a
	ld hl,plastic_spots
	call add_hl_a
	ld a,(pos_y)
	add a,(hl)
	cp 0e0h
	jr c,plastic_spot_y
	ld a,002h
plastic_spot_y:
	and 0feh
	ld e,a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	cp 0e0h
	jr c,plastic_spot_x
	ld a,002h
plastic_spot_x:
	and 0feh
	ld d,a
	ret
plastic_spots:
	defw 0fce8h
	defw 0fc00h
	defw 0f0fch
	defw 008fch
; B475h. Carry on the bridge behind the Tower, Tower rear screen 4, once Snake has
; reached it and until Natasha is dead.
bridge_scene_here:
	ld a,(pager_index)
	cp zone_tower_rear
	jr nz,bridge_scene_here_no
	ld a,(screen_id)
	cp 004h
	jr nz,bridge_scene_here_no
	ld a,(story_flags+(story_natasha_dead>>3))
	rra
	jr c,bridge_scene_here_no
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	jr z,bridge_scene_here_no
	scf
	ret
bridge_scene_here_no:
	or a
	ret
; B494h. One plastic explosive, once a frame. Waits while the card of a beaten Ultrabox
; or Running Man is still to be picked up, as in menu_allowed. Not in a scene. The timer
; runs only while Snake is in its kind of place, and the button works only there.
plastic_tick:
	ld a,(boss_progress+1)
	inc a
	jr z,plastic_tick_go
	ld a,(boss_progress+10)
	inc a
	jr nz,plastic_tick_card3
	ld a,(rec_green)
	or a
	jr nz,plastic_tick_card3
	ld a,(rec_card7)
	or a
	ret z
plastic_tick_card3:
	ld a,(boss_progress+3)
	inc a
	jr nz,plastic_tick_go
	ld a,(rec_red)
	or a
	jr nz,plastic_tick_go
	ld a,(rec_card3)
	or a
	ret z
plastic_tick_go:
	ld a,(scene_id)
	or a
	ret nz
	ld a,(busy)
	or a
	ret nz
	ld a,(ix+laid.place)
	bit 7,a
	jr z,plastic_tick_by_hand
	ld a,(ix+laid.state)
	dec a
	jr z,plastic_goes_off
	call plastic_class
	ret nz
	dec (ix+laid.timer)
	ret nz
	inc (ix+laid.state)
	ret
plastic_tick_by_hand:
	ld a,(ix+laid.state)
	dec a
	jr z,plastic_goes_off
	ld a,(input_edge)
	and 020h
	ret z
	call plastic_class
	ret nz
	inc (ix+laid.state)
	ret
; B4F3h. Z when Snake is in its kind of place.
plastic_class:
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,plastic_class_cmp
	dec b
	ld a,(in_truck)
	or a
	jr nz,plastic_class_cmp
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,plastic_class_cmp
	ld b,001h
plastic_class_cmp:
	ld a,(ix+laid.place)
	and 007h
	cp b
	ret
; It goes off: the ground is put back, a hollow wall there opens, and it explodes.
plastic_goes_off:
	xor a
	ld (ix+laid.place),a
	ld (drawn_weapon),a
	call plastic_lift_seen
	ld b,(ix+laid.cell1)
	ld c,(ix+laid.cell0)
	call cell_byte
	ld c,a
	ld a,(ix+laid.pos_y)
	add a,004h
	ld e,a
	ld a,(ix+laid.pos_x)
	add a,004h
	ld d,a
	push ix
	call hollow_wall_open
	pop ix
	ld a,(ix+laid.pos_y)
	sub 004h
	jr nc,plastic_goes_off_top
	xor a
plastic_goes_off_top:
	cp 0b0h
	jr c,plastic_goes_off_y
	ld a,0b0h
plastic_goes_off_y:
	ld l,a
	ld a,(ix+laid.pos_x)
	sub 004h
	jr nc,plastic_goes_off_left
	xor a
plastic_goes_off_left:
	cp 0b0h
	jr c,plastic_goes_off_x
	ld a,0b0h
plastic_goes_off_x:
	ld h,a
	ld e,(ix+laid.cell0)
	ld d,(ix+laid.cell1)
	ld c,001h
	jp explode_at_0b
; B563h. Puts back the ground if it is on this screen.
plastic_lift_seen:
	ld a,(cell0)
	cp (ix+laid.cell0)
	ret nz
	ld a,(cell1)
	cp (ix+laid.cell1)
	ret nz
	jp plastic_lift
; B574h. A mine, up to 10h.
use_mine:
	ld ix,mines
	ld b,010h
mine_slot:
	ld a,(ix+laid.place)
	or a
	jr z,mine_slot_free
	ld de,00008h
	add ix,de
	djnz mine_slot
	jp sfx_refuse
mine_slot_free:
	call mine_place
	ld a,(weapon_used)
	or a
	jp z,sfx_refuse
	push ix
	pop hl
	call draw_mine_0b
	ld hl,mine_placed
	ld (hl),001h
	jp sfx_place
; B5A2h. Lays it in front of Snake. Refused like a plastic explosive, and on a wall.
mine_place:
	call mine_spot
	ld a,(ix+laid.pos_y)
	cp 0c0h
	ret nc
	ld a,(ix+laid.pos_x)
	cp 0c0h
	ret nc
	call laid_place_min
	ld a,(ix+laid.pos_y)
	add a,00ch
	ld l,a
	ld a,(ix+laid.pos_x)
	add a,004h
	ld h,a
	ld de,00810h
	push de
	push hl
	call ground_taken_0b
	pop hl
	pop de
	ret c
	call call_sensor
	ret c
	call bridge_scene_here
	ret c
	ld l,(ix+laid.pos_y)
	ld h,(ix+laid.pos_x)
	call map_blocked
	ret c
	ld a,(ix+laid.pos_y)
	add a,008h
	ld l,a
	ld h,(ix+laid.pos_x)
	call map_blocked
	ret c
	ld l,(ix+laid.pos_y)
	ld a,(ix+laid.pos_x)
	add a,008h
	ld h,a
	call map_blocked
	ret c
	ld a,(ix+laid.pos_y)
	add a,008h
	ld l,a
	ld a,(ix+laid.pos_x)
	add a,008h
	ld h,a
	call map_blocked
	ret c
	ld a,(tile_kind)
	or a
	ret nz
	ld a,(b3_arrival)
	or a
	ret nz
	ld a,(on_swamp)
	or a
	ret nz
	ld a,(in_jungle)
	or a
	ret nz
	ld a,001h
	ld (weapon_used),a
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,mine_place_put
	dec b
	ld a,(in_car)
	or a
	jr nz,mine_place_put
	dec b
	ld a,(in_truck)
	or a
	jr nz,mine_place_put
	dec b
mine_place_put:
	ld (ix+laid.place),b
	ld (ix+laid.state),000h
	ld a,(cell0)
	ld (ix+laid.cell0),a
	ld a,(cell1)
	ld (ix+laid.cell1),a
	ret
; B64Bh. In front of Snake.
mine_spot:
	ld a,(dir)
	dec a
	add a,a
	ld hl,mine_spots
	call add_hl_a
	ld a,(pos_y)
	add a,(hl)
	ld (ix+laid.pos_y),a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	ld (ix+laid.pos_x),a
	ret
mine_spots:
	defw 0fce0h
	defw 0fc04h
	defw 0eff8h
	defw 008f8h
; B66Eh. Once Snake has put it down, it is no longer drawn as sprites.
mine_new_step:
	ld a,(ix+laid.state)
	dec a
	ret z
	ld a,(op_id)
	cp 004h
	ret z
	inc (ix+laid.state)
	ret
; B67Dh. Sends the sprites when people walk with Snake, in an order that puts the one
; lower on the screen in front. The rows go to the tables back to front, and
; follower_flip changes the order every frame, so that not always the same ones drop out
; when a line has too many.
follow_sprites_send:
	ld a,(follow_mode)
	dec a
	call dispatch_a
	defw sprites_one_follower
	defw sprites_two_followers
	defw sprites_two_followers
	defw sprites_follower_c
; B68Ch. Compares pos_y with follower_a+follower.pos_y and sets B. follower_flip bit 0 picks the copy.
sprites_one_follower:
	ld b,000h
	ld hl,follower_a+follower.pos_y
	ld a,(pos_y)
	cp (hl)
	jr nc,sprites_one_flip
	ld b,001h
sprites_one_flip:
	ld hl,follower_flip
	inc (hl)
	ld a,(hl)
	rra
	jr c,sprites_one_other
	ld a,b
	or a
	jr z,sprites_snake_below
	jp sprites_snake_above
sprites_one_other:
	ld a,b
	or a
	jp z,sprites_snake_below_flip
	jp sprites_snake_above_flip
; B6B0h. Orders the sprites of Snake and two followers by pos_y. With Snake above
; follower_a the two tests read follower_b's state (1-3) where the other branch
; reads its pos_y. A state is below any pos_y on the screen, so that side always takes
; sprites_snake_above and neither sprites_order_unused_a nor sprites_order_unused_b.
sprites_two_followers:
	ld a,(pos_y)
	ld hl,follower_a+follower.pos_y
	cp (hl)
	jr nc,sprites_two_below
	ld a,(follower_b)
	cp (hl)
	jr nc,sprites_order_unused_a
	ld hl,pos_y
	cp (hl)
	jr nc,sprites_order_unused_b
	jp sprites_snake_above
sprites_two_below:
	ld hl,follower_b+follower.pos_y
	cp (hl)
	jp c,sprites_snake_between
	ld a,(follower_a+follower.pos_y)
	cp (hl)
	jp c,upload_sprites
	jr sprites_snake_below
; B6D8h. pos_y below follower_c+follower.pos_y jumps to sprites_snake_above. Otherwise jumps to upload_sprites.
sprites_follower_c:
	ld hl,follower_c+follower.pos_y
	ld a,(pos_y)
	cp (hl)
	jp c,sprites_snake_above
	jp upload_sprites
sprites_order_unused_a:
	ld de,00080h
	ld bc,00480h
	ld hl,sprite_color
	call color_rows_send
	ld de,00020h
	ld bc,00420h
	ld hl,sprite_attr
	jp attr_rows_send
sprites_order_unused_b:
	ld de,00040h
	ld bc,00840h
	ld hl,sprite_color
	call color_rows_send
	ld de,00010h
	ld bc,00810h
	ld hl,sprite_attr
	jp attr_rows_send
sprites_snake_below:
	ld de,00200h
	ld hl,sprite_color
	call color_place
	ld bc,00040h
	xor a
	call vram_write
	ld de,00040h
	ld bc,00740h
	call color_rows_send
	ld de,00080h
	ld hl,sprite_attr
	call attr_place
	ld bc,00010h
	xor a
	call vram_write
	ld de,00010h
	ld bc,00710h
	jp attr_rows_send
; B747h. Snake between the two followers.
sprites_snake_between:
	ld de,00080h
	ld hl,sprite_color
	call color_place
	ld bc,00040h
	xor a
	call vram_write
	ld de,00200h
	call color_place
	ld bc,00180h
	xor a
	call vram_write
	ld de,00040h
	call color_place
	ld bc,00040h
	xor a
	call vram_write
	ld de,00020h
	ld hl,sprite_attr
	call attr_place
	ld bc,00010h
	xor a
	call vram_write
	ld de,00080h
	call attr_place
	ld bc,00060h
	xor a
	call vram_write
	ld de,00010h
	call attr_place
	ld bc,00010h
	xor a
	jp vram_write
; B79Bh. Snake behind everybody.
sprites_snake_above:
	ld de,00040h
	ld hl,sprite_color
	call color_place
	ld bc,00040h
	xor a
	call vram_write
	ld de,00200h
	call color_place
	ld bc,001c0h
	xor a
	call vram_write
	ld de,00010h
	ld hl,sprite_attr
	call attr_place
	ld bc,00010h
	xor a
	call vram_write
	ld de,00080h
	call attr_place
	ld bc,00070h
	xor a
	jp vram_write
; B7D5h. Snake in front, the other order.
sprites_snake_below_flip:
	ld de,00080h
	ld bc,00740h
	ld hl,sprite_color
	call color_rows_send
	ld de,00040h
	call color_place
	ld bc,00040h
	xor a
	call vram_write
	ld de,00020h
	ld bc,00710h
	ld hl,sprite_attr
	call attr_rows_send
	ld de,00010h
	call attr_place
	ld bc,00010h
	xor a
	jp vram_write
; B807h. Snake behind, the other order.
sprites_snake_above_flip:
	ld de,00160h
	ld hl,sprite_color
	call color_place
	ld bc,00160h
	xor a
	call vram_write
	ld de,00200h
	call color_place
	ld bc,000a0h
	xor a
	call vram_write
	ld de,00058h
	ld hl,sprite_attr
	call attr_place
	ld bc,00058h
	xor a
	call vram_write
	ld de,00080h
	call attr_place
	ld bc,00028h
	xor a
	jp vram_write
; B841h. Writes B color rows, stepping the destination back by the row length.
color_rows_send:
	call color_place
color_rows_loop:
	push bc
	ld b,000h
	push bc
	xor a
	call vram_write
	or a
	ex de,hl
	pop bc
	sbc hl,bc
	ex de,hl
	pop bc
	djnz color_rows_loop
	ret
; B856h. DE becomes the word at sat_color plus 200h minus the old DE.
color_place:
	push hl
	and a
	ld hl,00200h
	sbc hl,de
	ld de,(sat_color)
	add hl,de
	ex de,hl
	pop hl
	ret
; B865h. Writes B attribute rows, stepping E back by C.
attr_rows_send:
	call attr_place
attr_rows_loop:
	push bc
	ld b,000h
	xor a
	call vram_write
	ld a,e
	pop bc
	sub c
	ld e,a
	djnz attr_rows_loop
	ret
; B876h. DE becomes the word at sat_attr plus 80h minus the old DE.
attr_place:
	push hl
	and a
	ld hl,00080h
	sbc hl,de
	ld de,(sat_attr)
	add hl,de
	ex de,hl
	pop hl
	ret
; B885h. A gas grenade has burst at DE. The gas starts there, loads its picture for
; wind_dir and plays its sound.
gas_cloud_start:
	ld hl,gas_cloud_on
	ld (hl),001h
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),e
	inc hl
	ld (hl),d
	call gas_plume_start
	ld hl,gas_plume_y
	ld (hl),e
	inc hl
	ld (hl),d
	call gas_plume_load
	jp sfx_gas_cloud
; B8A3h. The edge of the gas starts 10h from the grenade, on the side the wind blows to.
gas_plume_start:
	ld a,(wind_dir)
	dec a
	add a,a
	ld hl,gas_plume_offsets
	call add_hl_a
	ld a,(gas_cloud_y)
	add a,(hl)
	ld e,a
	inc hl
	ld a,(gas_cloud_x)
	add a,(hl)
	ld d,a
	ret
gas_plume_offsets:
	defw 000f0h
	defw 00010h
	defw 0f000h
	defw 01000h
; B8C2h. Once a frame. Leaving the screen ends the gas.
gas_cloud_tick:
	ld a,(edge_id)
	or a
	jr z,gas_cloud_go
	ld hl,gas_cloud_on
	ld (hl),000h
gas_cloud_ret:
	ret
gas_cloud_go:
	ld hl,gas_cloud_on
gas_cloud_go_test:
	ld a,(hl)
	or a
	ret z
	call gas_cloud_step
	jr gas_cloud_draw
; B8D9h. Moves the edge of the gas and, every other frame, goes to the next of the three
; frames of the burst.
gas_cloud_step:
	call gas_plume_step
	ld hl,gas_cloud_on
	ld a,(hl)
	or a
	ret z
	inc hl
	dec (hl)
	ld a,(hl)
	and 001h
	ret nz
	inc hl
	inc (hl)
	ld a,(hl)
	cp 003h
	ret c
	ld (hl),000h
	ret
; B8F1h. Off the screen (C0h) the gas is gone.
gas_plume_step:
	call gas_plume_drift
	ld hl,gas_plume_y
	ld a,(hl)
	cp 0c0h
	jr nc,gas_plume_gone
	inc hl
gas_plume_step_x:
	ld a,(hl)
	cp 0c0h
	ret c
gas_plume_gone:
	ld hl,gas_cloud_on
	ld (hl),000h
	ret
; B907h. 4 pixels a frame the way the wind blows.
gas_plume_drift:
	ld a,(wind_dir)
	or a
	ret z
	dec a
	call dispatch_a
	defw gas_plume_north
	defw gas_plume_south
	defw gas_plume_west
	defw gas_plume_east
; B918h. Up.
gas_plume_north:
	ld hl,gas_plume_y
	ld a,(hl)
	sub 004h
	ld (hl),a
	ret
; B920h. Down.
gas_plume_south:
	ld hl,gas_plume_y
	ld a,(hl)
	add a,004h
	ld (hl),a
	ret
; B928h. Left.
gas_plume_west:
	ld hl,gas_plume_x
	ld a,(hl)
	sub 004h
	ld (hl),a
	ret
; B930h. Right.
gas_plume_east:
	ld hl,gas_plume_x
	ld a,(hl)
	add a,004h
	ld (hl),a
	ret
gas_cloud_draw:
	ld hl,sprite_attr+010h
	ld de,sprite_attr+011h
	ld (hl),0e0h
	ld bc,0000bh
	ldir
	ld a,(gas_cloud_on)
	or a
	ret z
	call gas_cloud_sprites
	call gas_cloud_colors
	ld a,(wind_dir)
	or a
	ret z
	call gas_plume_sprite
	jr gas_plume_color
; B95Ah. The burst, where the grenade went off.
gas_cloud_sprites:
	ld hl,sprite_attr+010h
	ld a,(gas_cloud_frame)
	rlca
	rlca
	rlca
	add a,028h
	ld c,a
	ld a,(gas_cloud_y)
	ld e,a
	ld a,(gas_cloud_x)
	ld d,a
	call put_sprite
	jp put_sprite_next
; B974h. The two colors of the burst for this frame.
gas_cloud_colors:
	ld a,(gas_cloud_frame)
	add a,a
	ld hl,gas_cloud_color_pairs
	call add_hl_a
	ld b,(hl)
	inc hl
	ld c,(hl)
	push bc
	ld de,sprite_color+040h
	ld h,d
	ld l,e
	inc de
	ld (hl),b
	ld bc,0000fh
	ldir
	inc de
	inc hl
	pop bc
	ld (hl),c
	ld bc,0000fh
	ldir
	ret
gas_cloud_color_pairs:
	defb 007h,04bh,00ah,04bh,003h,04ch
; B99Eh. The edge of the gas.
gas_plume_sprite:
	ld hl,gas_plume_y
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,sprite_attr+018h
	ld c,010h
	jp put_sprite
gas_plume_color:
	ld a,(tick)
	rra
	and 007h
	add a,007h
	ld hl,sprite_color+060h
	ld de,sprite_color+061h
	ld (hl),a
	ld bc,0000fh
	ldir
	ret
; B9C1h. The tapping on the wall of room 2Ah, on screen 0, until Petrovich has been
; called.
tap_code_tick:
	ld a,(story_flags+(story_petro_called>>3))
	bit 7-(story_petro_called&7),a
	jr nz,tap_code_never
	ld a,(edge_id)
	or a
	jr nz,tap_code_stop
	ld a,(gfx_id)
	cp 02ah
	jr nz,tap_code_stop
	ld a,(screen_id)
	or a
	jr nz,tap_code_stop
	ld hl,tap_code_on
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_tap_code
tap_code_stop:
	ld hl,tap_code_on
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	ld hl,0cabfh
	ld (hl),a
	jp snd_stop_sfx
; B9F5h. Stores 1 at CABFh. No caller, and nothing reads the byte.
tap_code_unused:
	ld hl,0cabfh
	ld (hl),001h
	ret
tap_code_never:
	xor a
	ld (tap_code_on),a
	ld (0cabfh),a
	ret
; BA03h. Whether the ground ahead stops Snake: low places for the crawl, the box and the
; bucket. probe_tiles has the tiles. Carry blocks the step.
step_blocked:
	ld hl,probe_tiles
	ld a,(player_state)
	cp act_crouch
	jr z,step_blocked_crawl
	cp act_span
	jr z,step_blocked_no
	ld a,(pager_index)
	cp zone_zanzibar_b2
	jr nz,step_blocked_go
	ld a,(screen_id)
	cp 010h
	jr z,step_blocked_no
step_blocked_go:
	ld a,(equipped_item)
	cp equip_box
	jr z,step_blocked_box
	cp equip_bucket
	jr z,step_blocked_bucket
step_blocked_no:
	or a
	ret
step_blocked_crawl:
	call steps_ahead
	ret c
	jr swamp_ahead
step_blocked_box:
	call steps_ahead
	ret c
	call water_ahead
	ret c
	jr swamp_ahead
step_blocked_bucket:
	call water_ahead
	ret c
	jr swamp_ahead
; BA42h. Whether there are steps or a ladder ahead. Snake does not climb them while he
; crawls, nor in the cardboard box. The bucket is no hindrance.
steps_ahead:
	push hl
	call steps_ahead_go
	pop hl
	ret
; BA48h. Carry when one of the three tiles at HL is one of the steps: 2Ch-31h on
; Zanzibar 1F, 12h-13h on Zanzibar B2, 96h-97h and 9Ch-A1h on the Zanzibar rear, 98h-9Fh
; behind the Tower.
steps_ahead_go:
	ld a,(pager_index)
	cp zone_zanzibar_1f
	jr z,steps_1f
	cp zone_zanzibar_b2
	jr z,steps_b2
	cp zone_zanzibar_rear
	jr z,steps_rear
	cp zone_tower_rear
	jr z,steps_tower
	or a
	ret
steps_1f:
	ld b,003h
steps_1f_loop:
	ld a,(hl)
	cp 02ch
	jr c,steps_1f_next
	cp 032h
	ret c
steps_1f_next:
	inc hl
	djnz steps_1f_loop
	or a
	ret
steps_b2:
	ld b,003h
steps_b2_loop:
	ld a,(hl)
	cp 012h
	jr c,steps_b2_next
	cp 014h
	ret c
steps_b2_next:
	inc hl
	djnz steps_b2_loop
	or a
	ret
steps_rear:
	ld b,003h
steps_rear_loop:
	ld a,(hl)
	cp 096h
	jr c,steps_rear_next
	cp 098h
	ret c
	cp 09ch
	jr c,steps_rear_next
	cp 0a2h
	ret c
steps_rear_next:
	inc hl
	djnz steps_rear_loop
	or a
	ret
steps_tower:
	ld b,003h
steps_tower_loop:
	ld a,(hl)
	cp 098h
	jr c,steps_tower_next
	cp 0a0h
	ret c
steps_tower_next:
	inc hl
	djnz steps_tower_loop
	or a
	ret
swamp_ahead:
	push hl
	call swamp_ahead_go
	pop hl
	ret
; BAA6h. Zanzibar rear, gfx_id 0, screens 02h-04h, 08h, and 09h. Three tiles at HL.
; Carry when one is swamp, the hidden path included, or the grass at its edge: 00h,
; 01h-03h, 06h-0Fh, 17h-1Fh, 2Ah, 30h-36h, and 43h-4Ah. A crawl, the box and the
; bucket stop there, so he has to go through the swamp on foot.
swamp_ahead_go:
	ld a,(pager_index)
	cp zone_zanzibar_rear
	jr nz,swamp_ahead_no
	ld a,(gfx_id)
	or a
	jr nz,swamp_ahead_no
	ld a,(screen_id)
	cp 002h
	jr c,swamp_ahead_no
	cp 005h
	jr c,swamp_ahead_test
	cp 008h
	jr z,swamp_ahead_test
	cp 009h
	jr z,swamp_ahead_test
swamp_ahead_no:
	or a
	ret
swamp_ahead_test:
	ld b,003h
swamp_ahead_loop:
	ld a,(hl)
	or a
	jr z,swamp_ahead_yes
	cp 004h
	ret c
	cp 006h
	jr c,swamp_ahead_next
	cp 010h
	ret c
	cp 017h
	jr c,swamp_ahead_next
	cp 020h
	ret c
	cp 02ah
	jr z,swamp_ahead_yes
	cp 030h
	jr c,swamp_ahead_next
	cp 037h
	jr c,swamp_ahead_yes
	cp 043h
	jr c,swamp_ahead_next
	cp 04bh
	ret c
swamp_ahead_next:
	inc hl
	djnz swamp_ahead_loop
	or a
	ret
swamp_ahead_yes:
	scf
	ret
; BAF9h. Whether there is water ahead, on Zanzibar B2: the box and the bucket stay out
; of it.
water_ahead:
	push hl
	call water_ahead_go
	pop hl
	ret
; BAFFh. Pager 6 only. Carry when one of three bytes is in 90h..B3h or B8h..DBh.
water_ahead_go:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	jr z,water_ahead_b2
	or a
	ret
water_ahead_b2:
	ld b,003h
water_ahead_loop:
	ld a,(hl)
	cp 090h
	jr c,water_ahead_next
	cp 0b4h
	ret c
	cp 0b8h
	jr c,water_ahead_next
	cp 0dch
	ret c
water_ahead_next:
	inc hl
	djnz water_ahead_loop
	or a
	ret
; BB1Eh. tape_on clear returns. tape_step of 1 stores 1 at anthem_hold and jumps to sfx_switch, then to bgm_anthem_ripped or bgm_anthem from tape_uses. tape_step of 2 returns. Any other value calls snd_silence and increments tape_step.
tape_run:
	ld hl,tape_on
	ld a,(hl)
	or a
	ret z
	inc hl
	ld a,(hl)
	dec a
	jr z,tape_run_song
	dec a
	ret z
	call snd_silence
; BB2Eh. Increments tape_step.
tape_next_step:
	ld hl,tape_step
	inc (hl)
	ret
tape_run_song:
	call tape_next_step
	ld hl,anthem_hold
	ld (hl),001h
	call sfx_switch
	ld a,(tape_uses)
	cp 00ah
	jp z,bgm_anthem_ripped
	jp bgm_anthem
; BB49h. rec_brooch clear returns. The freezer steps brooch_frame down toward
; the freezer key. The sauna steps it up toward the sauna key. Frame 2
; clears story_brooch_cold and story_brooch_hot.
; brooch_wait counts down while busy is clear.
brooch_tick:
	ld a,(rec_brooch)
	or a
	ret z
	ld a,(climate)
	or a
	jr nz,brooch_change
	ld a,(brooch_frame)
	cp 002h
	jr z,brooch_normal
	ld hl,(brooch_wait)
	ld a,h
	or l
	jr z,brooch_back
	ld a,(busy)
	or a
	ret nz
	dec hl
	ld (brooch_wait),hl
	ret
brooch_normal:
	ld hl,story_flags+(story_brooch_cold>>3)
	ld a,(hl)
	and 0f3h                ; not brooch_cold, brooch_hot
	ld (hl),a
	ret
brooch_back:
	call brooch_normal
	ld hl,brooch_step_wait
	dec (hl)
	ret nz
	ld (hl),008h
brooch_back_step:
	ld hl,brooch_frame
	ld a,(hl)
	cp 002h
	ld b,0ffh
	jr nc,brooch_back_put
	ld b,001h
brooch_back_put:
	add a,b
	ld (hl),a
	jr brooch_draw
brooch_change:
	ld bc,000ffh                 ; freezer: step down toward 0
	ld a,(climate)
	dec a
	jr z,brooch_change_step
	ld bc,brooch_hot*100h+001h    ; sauna: step up toward brooch_hot
brooch_change_step:
	ld a,(brooch_frame)
	cp b
	ret z
	ld hl,brooch_step_wait
	dec (hl)
	ret nz
	ld (hl),010h
	ld hl,brooch_frame
	ld a,(hl)
	add a,c
	ld (hl),a
	cp b
	jr nz,brooch_draw
	ld hl,story_flags+(story_brooch_hot>>3)
	or a
	jr z,brooch_cold_now
	set 7-(story_brooch_hot&7),(hl)
	ld hl,00400h
	ld (brooch_wait),hl
	jr brooch_draw
brooch_cold_now:
	set 7-(story_brooch_cold&7),(hl)
	ld hl,08000h
	ld (brooch_wait),hl
brooch_draw:
	ld a,(equipped_item)
	cp equip_brooch
	ret nz
	call hud_equip_blank_0b
	ld a,(brooch_frame)
	ld hl,brooch_pictures
	call lookup_word
	ld de,0d8a4h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	ld bc,01010h
	jp lmmm
; Same five sources as brooch_icon_places, in the same order.
brooch_pictures:
	defw 010a0h
	defw 0f090h
	defw 0e090h
	defw 0f090h
	defb 0a0h,000h                  ; frame 4, the sauna key at (00h, A0h)
; BBF5h. HL is D8A4h. Jumps to 8F0Eh.
hud_equip_blank_0b:
	ld hl,0d8a4h
	jp hud_slot_blank_0b
; BBFBh. Snake has the owl egg. It hatches after a while.
owl_egg_start:
	ld hl,owl_egg_state
	ld (hl),001h
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),006h
	ld hl,story_flags+(story_has_owl_egg>>3)
	set 7-(story_has_owl_egg&7),(hl)
	ret
; BC0Ch. owl_egg_state clear returns. Otherwise owl_egg_state minus 1 selects one of five steps.
owl_egg_tick:
	ld a,(owl_egg_state)
	or a
	ret z
	dec a
	call dispatch_a
	defw owl_egg_whole
	defw owl_egg_cracked
	defw owl_egg_hatches
	defw owl_quiet
	defw owl_hooting
; BC1Fh. State 1. After the first wait the egg cracks.
owl_egg_whole:
	call owl_egg_count
	ret nz
	ld de,00300h
	call owl_egg_wait_set
	ld hl,0c090h
	call owl_egg_draw
; BC2Fh. Increments owl_egg_state.
owl_egg_next:
	ld hl,owl_egg_state
	inc (hl)
	ret
; BC34h. State 2. The crack grows.
owl_egg_cracked:
	call owl_egg_count
	ret nz
	ld de,00080h
	call owl_egg_wait_set
	ld hl,0d090h
	call owl_egg_draw
	jr owl_egg_next
; BC46h. State 3. The owl is out.
owl_egg_hatches:
	call owl_egg_count
	ret nz
	ld de,00020h
	call owl_egg_wait_set
	ld hl,0b0a0h
	call owl_egg_draw
	ld hl,story_flags+(story_owl_hatched>>3)
	set 7-(story_owl_hatched&7),(hl)
	ld hl,story_flags+(story_owl_egg_whole>>3)
	res 7-(story_owl_egg_whole&7),(hl)
	jr owl_egg_next
; BC62h. State 4. The owl hoots, if it is in his hand: the guards hear it, and
; story_owl_hooted is set.
owl_quiet:
	call owl_egg_count
	ret nz
	ld de,00010h
	call owl_egg_wait_set
	ld hl,0c0a0h
	call owl_egg_draw
	call owl_egg_next
	ld a,(equipped_item)
	cp equip_owl_egg
	ret nz
	ld hl,story_flags+(story_owl_hooted>>3)
	set 7-(story_owl_hooted&7),(hl)
	ld hl,story_flags+(story_owl_silent>>3)
	res 7-(story_owl_silent&7),(hl)
	call phase_low_0b
	jp sfx_owl
; BC8Bh. State 5. The hoot is over, back to state 4 for 100h frames.
owl_hooting:
	call owl_egg_count
	ret nz
	ld de,00100h
	call owl_egg_wait_set
	ld hl,0b0a0h
	call owl_egg_draw
	ld hl,owl_egg_state
	dec (hl)
	ret
; BCA0h. Counts the word at owl_egg_wait down. Returns Z when it reaches 0.
owl_egg_count:
	ld hl,(owl_egg_wait)
	dec hl
	ld (owl_egg_wait),hl
	ld a,l
	or h
	ret
; BCAAh. Stores DE at owl_egg_wait.
owl_egg_wait_set:
	ld hl,owl_egg_wait
	ld (hl),e
	inc hl
	ld (hl),d
	ret
; BCB1h. Returns unless the owl egg is equipped. Calls hud_slot_blank_0b for D8A4h, then copies a 10h square from HL onto D8A4h.
owl_egg_draw:
	ld a,(equipped_item)
	cp equip_owl_egg
	ret nz
	push hl
	ld hl,0d8a4h
	call hud_slot_blank_0b
	pop hl
	ld de,0d8a4h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	ld bc,01010h
	jp lmmm
; BCD1h. The smoke of the cigarette, blown the way of the wind. Only while Snake stands
; still.
smoke_draw:
	ld a,(player_state)
	cp act_stoop
	ret z
	ld a,(equipped_item)
	dec a
	ret nz
	ld a,(player_state)
	cp act_dying
	jr z,smoke_hide_put
	cp act_death
	jr nc,smoke_hide_put
	call snake_idle
	ret nc
	ld a,(player_state)
	cp act_crouch
	jr z,smoke_hide
	cp act_span
	jr z,smoke_hide
	ld a,(wind_dir)
	or a
	ret z
	ld a,(smoke_pose)
	cp 002h
	jr c,smoke_hide
	call smoke_shape
	call smoke_sprite
	ld hl,sprite_color+040h
	ld de,sprite_color+041h
	ld (hl),007h
	ld bc,0000fh
	ldir
	ret
smoke_hide_put:
	ld a,0e0h
	ld (sprite_attr+010h),a
	ret
smoke_hide:
	ld a,(player_state)
	cp act_stoop
	ret z
	ld hl,sprite_attr+010h
	ld de,sprite_attr+011h
	ld (hl),0e0h
	ldi
	ldi
	ldi
	ret
; BD31h. Carry when Snake stands still and nothing he has shot or thrown is about.
snake_idle:
	ld a,(stopped)
	or a
	ret z
	ld hl,shots
	ld de,00010h
	ld b,006h
snake_idle_loop:
	ld a,(hl)
	or a
	ret nz
	add hl,de
	djnz snake_idle_loop
	scf
	ret
; BD46h. Copies a 40h by 1 strip. smoke_source chooses the source.
smoke_shape:
	call smoke_source
	ld de,040f1h
	ld bc,04001h
	ld a,007h
	jp hmmm
; BD54h. HL is the source. wind_dir picks the low byte and bit 0 of that id picks the high byte. smoke_pose of 3 adds 40h.
smoke_source:
	ld l,0c4h
	ld a,(wind_dir)
	cp 003h
	jr c,smoke_source_way
	inc l
smoke_source_way:
	ld h,000h
	rra
	jr c,smoke_source_pose
	ld h,080h
smoke_source_pose:
	ld a,(smoke_pose)
	cp 003h
	ret nz
	ld a,h
	add a,040h
	ld h,a
	ret
; BD70h. dir and wind_dir pick a pair from smoke_places. The pair is added to pos_y, pose_dy, and pos_x and stored as a sprite at DC10h, pattern 14h.
smoke_sprite:
	ld a,(dir)
	dec a
	add a,a
	add a,a
	add a,a
	ld b,a
	ld a,(wind_dir)
	dec a
	add a,a
	add a,b
	ld hl,smoke_places
	call add_hl_a
	ld a,(pos_y)
	add a,(hl)
	ld e,a
	ld a,(pose_dy)
	add a,e
	ld e,a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	ld hl,sprite_attr+010h
	ld (hl),e
	inc l
	ld (hl),a
	inc l
	ld (hl),014h
	ret
smoke_places:
	defb 0d8h,0f8h,0e3h,0f8h,0dfh,0f3h,0deh,003h
	defb 0ddh,0f8h,0e8h,0fch,0e1h,0f2h,0e2h,001h
	defb 0dah,0f7h,0e6h,0f9h,0dfh,0f1h,0e0h,0feh
	defb 0dah,002h,0e5h,000h,0dfh,0f7h,0dfh,005h
; BDBDh. Everything lying in the kind of place C is gone: 4 when Snake leaves a
; room, 3 an elevator car, 2 a truck.
laid_forget:
	push ix
	call plastics_forget
	call mines_forget
	call camo_mat_clear
	pop ix
	ret
; BDCBh. The plastic explosives.
plastics_forget:
	ld ix,plastics
	ld b,008h
plastics_forget_loop:
	ld a,(ix+laid.place)
	and 07fh
	jr z,plastics_forget_next
	cp c
	jr nz,plastics_forget_next
	ld (ix+laid.place),000h
plastics_forget_next:
	ld de,00010h
	add ix,de
	djnz plastics_forget_loop
	ret
; BDE7h. The mines.
mines_forget:
	ld ix,mines
	ld b,010h
mines_forget_loop:
	ld a,(ix+laid.place)
	and 07fh
	jr z,mines_forget_next
	cp c
	jr nz,mines_forget_next
	ld (ix+laid.place),000h
mines_forget_next:
	ld de,00008h
	add ix,de
	djnz mines_forget_loop
	ret
; BE03h. Forgets the mat when it lies in the kind of place in C.
camo_mat_clear:
	ld a,(camo_mat)
	or a
	ret z
	cp c
	ret nz
	xor a
	ld (camo_mat),a
	ret
; BE0Fh. heli_shot_wait counts down and reloads 2. heli_shot_step of 17h clears heli_shot_on. Otherwise the next heli_shot_path word is stored at heli_shot_y, heli_shot_on is set, and it jumps to sfx_heli_gun.
heli_shot_tick:
	ld hl,heli_shot_wait
	dec (hl)
	ret nz
	ld (hl),002h
	ld a,(heli_shot_step)
	cp 017h
	jr z,heli_shot_end
	add a,a
	ld hl,heli_shot_path
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,heli_shot_on
	ld (hl),001h
	inc hl
	ld (hl),e
	inc hl
	ld (hl),d
	ld hl,heli_shot_step
	inc (hl)
	jp sfx_heli_gun
heli_shot_end:
	ld hl,heli_shot_on
	ld (hl),000h
	ret
heli_shot_path:
	defw 03034h
	defw 04034h
	defw 03044h
	defw 04044h
	defw 03054h
	defw 04054h
	defw 03064h
	defw 04064h
	defw 03074h
	defw 04074h
	defw 05074h
	defw 06074h
	defw 07074h
	defw 08074h
	defw 09074h
	defw 08064h
	defw 09064h
	defw 08054h
	defw 09054h
	defw 08044h
	defw 09044h
	defw 08034h
	defw 09034h
; BE6Bh. heli_shot_on clear returns. Places the sprite at heli_shot_y with pattern F0h or F4h and fills its color with 7.
heli_shot_draw:
	ld a,(heli_shot_on)
	or a
	ret z
	ld hl,sprite_attr+010h
	ld a,(heli_shot_y)
	ld (hl),a
	inc hl
	ld a,(heli_shot_x)
	ld (hl),a
	inc hl
	ld a,(heli_shot_wait)
	cp 002h
	ld c,0f0h
	jr z,heli_shot_draw_go
	ld c,0f4h
heli_shot_draw_go:
	ld (hl),c
	ld hl,sprite_color+040h
	ld bc,0000fh
	ld a,007h
	jp fill_with
; BE94h. Fills 10h sprite bytes at DC10h with E0h.
radar_pointer_clear:
	ld hl,sprite_attr+010h
	ld de,sprite_attr+011h
	ld (hl),0e0h
radar_pointer_clear_go:
	ld bc,0000fh
	ldir
	ret
; BEA2h. While Campbell explains the radar in the first call, two sprites point at it in
; turn, each blinking twice at its own place.
radar_pointer_draw:
	ld a,(opening_on)
	or a
	ret z
	ld a,(radar_pointer_on)
	or a
	jr z,radar_pointer_clear
	ld hl,sprite_attr+010h
radar_pointer_go:
	ld de,sprite_attr+011h
	ld (hl),0e0h
	ld bc,0000fh
	ldir
	call radar_pointer_blink
	ld hl,sprite_color+040h
	ld de,sprite_color+041h
	ld (hl),007h
	ld bc,0001fh
	ldir
	ret
; BECBh. tick shifted right, masked to 7, selects the sprite pattern.
radar_pointer_blink:
	ld a,(tick)
	rra
	and 007h
	call dispatch_a
	defw radar_pointer_a
	defw radar_pointer_off
	defw radar_pointer_a
	defw radar_pointer_off
radar_pointer_table_2:
	defw radar_pointer_b
	defw radar_pointer_off
	defw radar_pointer_b
	defw radar_pointer_off
; BEE4h. Places a 20h sprite from C810h and sets the color base to D8h.
radar_pointer_b:
	ld hl,sprite_attr+010h
	ld c,020h
	ld de,0c810h
	call put_sprite
	ld d,0d8h
	jp put_sprite_next
; BEF4h. Places an 18h sprite from C42Eh and sets the color base to D4h.
radar_pointer_a:
	ld hl,sprite_attr+010h
	ld c,018h
	ld de,0c42eh
	call put_sprite
	ld d,0d4h
	jp put_sprite_next
; BF04h. Fills 8 sprite bytes at DC10h with E0h.
radar_pointer_off:
	ld hl,sprite_attr+010h
	ld a,0e0h
	ld bc,00007h
	jp fill_with
; BF0Fh. Draws the hang glider.
glider_draw:
	call glider_sprites
	jr glider_clip
; BF14h. Seven pairs of sprites at glider_y and glider_x.
glider_sprites:
	ld de,glider_sprite_offsets
	ld hl,sprite_attr+010h
	exx
	ld c,00ch
	exx
	ld b,007h
glider_sprites_loop:
	push bc
	ld a,(glider_y)
	ld b,a
	ld a,(de)
	add a,b
	ld c,a
	inc de
	ld (hl),c
	inc hl
	ld a,(glider_x)
	ld b,a
	ld a,(de)
	add a,b
	ld b,a
	inc de
	ld (hl),b
	inc hl
	exx
	ld a,c
	add a,004h
	ld c,a
	exx
	ld (hl),a
	inc hl
	inc hl
	ld (hl),c
	inc hl
	ld (hl),b
	inc hl
	exx
	ld a,c
	add a,004h
	ld c,a
	exx
	ld (hl),a
	inc hl
	inc hl
	pop bc
	djnz glider_sprites_loop
	ret
glider_sprite_offsets:
	defb 000h,010h,000h,020h,010h,000h,010h,010h
	defb 010h,020h,010h,030h,020h,018h
glider_clip:
	ld a,(glider_y)
	cp 0c0h
	jr c,glider_clip_go
glider_clip_test:
	cp 0d0h
	jr nc,glider_clip_go
	ld hl,sprite_attr+010h
	ld bc,00037h
	ld a,0e0h
	jp fill_with
glider_clip_go:
	call glider_colors
	jr glider_clip_rows
; BF78h. The colors: six pairs for the glider, one for Snake.
glider_colors:
	ld de,sprite_color+041h
	ld hl,sprite_color+040h
	ld bc,0060ch
	ld a,043h
	call glider_color_rows
	ld bc,00103h
	ld a,04eh
; BF8Bh. B rows. Each row is C for 10h bytes, then A for 10h bytes.
glider_color_rows:
	push bc
	ld (hl),c
	ld bc,0000fh
	ldir
	inc hl
	inc de
	ld (hl),a
	ld bc,0000fh
	ldir
	inc hl
	inc de
	pop bc
	djnz glider_color_rows
	ret
; Hides the rows that are past the bottom edge, from Y 90h on.
glider_clip_rows:
	ld a,(glider_y)
	cp 090h
	ret c
	cp 0a0h
	jr c,glider_clip_rows_a0
	cp 0b0h
	jr c,glider_clip_rows_b0
	cp 0c0h
	ret nc
	ld hl,sprite_color+080h
	ld bc,0009fh
	call fill_byte
	ld hl,sprite_color+040h
	ld c,004h
	jr glider_clip_rows_go
glider_clip_rows_b0:
	ld hl,sprite_color+0100h
	ld bc,0001fh
	call fill_byte
	ld hl,sprite_color+080h
	ld c,008h
	jr glider_clip_rows_go
glider_clip_rows_a0:
	ld hl,sprite_color+0100h
	ld c,002h
glider_clip_rows_go:
	ld a,(glider_y)
	and 00fh
	or a
	ret z
	ld b,a
	ld a,010h
	sub b
	call add_hl_a
glider_clip_rows_loop:
	push hl
	push bc
glider_clip_row:
	ld (hl),000h
	inc hl
	djnz glider_clip_row
	pop bc
	pop hl
	ld de,00010h
	add hl,de
	dec c
	jr nz,glider_clip_rows_loop
	ret
; BFF5h. Bank tail: the same bytes end bank 0D (game-notes "Bank tails").
tail_bff5:
	defb 002h,001h,002h,003h,001h,003h,004h,002h,004h,005h,073h

