; Bank 0B at A000h. page_a000_0b maps this window.


; A000h. landing_step selects one of eight steps. act_enter runs this.
; The zone 00 opening caught steps 4 to 7: op_2 walks pos_x down to 8Ah,
; floor_8a waits 40h steps, and end_48 returns control.
step_48:
	ld a,(landing_step)
	call dispatch_a
	defw list_4
	defw id_4
	defw wait_10
	defw pos_5
	defw op_2
	defw floor_8a
	defw tick_22
	defw end_48
; A016h. Clears opening_colors, calls fade_in_begin_0b with HL = bank_0e.pal_set_b and C = 4, and advances landing_step.
list_4:
	xor a
	ld (opening_colors),a
	ld hl,bank_0e.pal_set_b
	ld c,004h
	call fade_in_begin_0b
	jr inc_48
; A024h. Calls fade_in_step_0b with DE = bank_0e.pal_set_b and C = 4. fade_mode set returns. Otherwise landing_step advances.
id_4:
	ld de,bank_0e.pal_set_b
	ld c,004h
	call fade_in_step_0b
	ld a,(fade_mode)
	or a
	ret nz
	jr inc_48
; A033h. Counts landing_wait down. The value 0Ch plays bgm_landing. At 0 it reloads 10h, increments op_id, and advances landing_step.
wait_10:
	ld hl,landing_wait
	dec (hl)
	jr nz,c_0c
	ld (hl),010h
	ld hl,op_id
	inc (hl)
; A03Fh. Increments landing_step.
inc_48:
	ld hl,landing_step
	inc (hl)
	ret
c_0c:
	ld a,(hl)
	cp 00ch
	ret nz
	jp bgm_landing
; A04Bh. Counts landing_wait down from 8. landing_pic below 5 copies that word of pos_w into pos_y and pos_x. From 5 on, pos_y gains 20h, pos_x gains 8, and the op_id 4 step runs.
pos_5:
	ld hl,landing_wait
	dec (hl)
	ret nz
	ld (hl),008h
	inc hl
	inc (hl)
	ld a,(hl)
	cp 005h
	jr nc,slide_p
	ld hl,pos_w
	add a,a
	call add_hl_a
	ld a,(hl)
	ld (pos_y),a
	inc hl
	ld a,(hl)
	ld (pos_x),a
	ret
slide_p:
	ld a,(pos_y)
	add a,020h
	ld (pos_y),a
	ld a,(pos_x)
	add a,008h
	ld (pos_x),a
	ld hl,landing_wait
	ld (hl),014h
set_4:
	ld hl,op_id
	ld (hl),004h
	ld a,001h
	ld (hold),a
	ld a,007h
	ld (pose_id),a
; Falling through runs the first word as jr inc_48.
pos_w:
	jr inc_48
	defw 0a56eh
	defw 0a36dh
	defw 0a169h
	defw 0a160h
; A098h. Counts landing_wait down, then sets op_id to 2, clears hold, sets gait and gait_wait, and subtracts 8 from pos_x.
op_2:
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
	jr inc_48
; A0BBh. Calls 9430h. pos_x of at least 8Ah returns. Otherwise it is clamped to 8Ah, landing_wait is set to 40h, gait is cleared, and the op_id 4 step runs.
floor_8a:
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
	jr set_4
clr_8f:
	xor a
	jp arm_call_0b
; A0D7h. Counts landing_wait down. At 22h, A is cleared and arm_call_0b starts the call mark. Above that it returns. A remaining count steps the mark through call_mark_blink_0b, which plays sfx_call. At 0 it advances landing_step and stop_call_0b clears the mark.
tick_22:
	ld hl,landing_wait
	dec (hl)
	ld a,(hl)
	cp 022h
	jr z,clr_8f
	cp 022h
	ret nc
	or a
	jp nz,call_mark_blink_0b
	call inc_48
	jp stop_call_0b
; A0EDh. dbg_skip_opening set clears frame_done, player_state, op_id, and hold, then plays bgm_zanzibar. Otherwise it calls span_seq, sets gait_wait to 2, and clears those three. The zone 00 opening took the span_seq path.
end_48:
	ld a,(dbg_skip_opening)
	or a
	jr nz,end_ba
	call span_seq
	ld a,002h
	ld (gait_wait),a
	xor a
	ld hl,player_state
	ld (hl),a
	inc l
	ld (hl),a
	ld (hold),a
	ret
end_ba:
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
	jr nz,not_6
	push hl
	ld hl,story_flags+(story_roof_door_melted>>3)
	set 7-(story_roof_door_melted&7),(hl)
	ld hl,story_flags+(story_roof_door_sealed>>3)
	res 7-(story_roof_door_sealed&7),(hl)
	ld hl,story_flags+(story_roof_door_open>>3)
	set 7-(story_roof_door_open&7),(hl)
	pop hl
not_6:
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
	call save_all
	call hit_3e
	pop bc
	pop de
	pop hl
	call grid_62b1
	call both_8
	jp hit_36
; A167h. Walks hollow_walls. Carry when the pager, the screen, and the point in DE sit in a record. gfx_id 26h ignores bit 7 of the screen byte. A is byte 6 and HL is the following word. DE and BC come back as that rectangle divided by 8.
hollow_wall_find:
	ld a,c
	ld (scratch+013h),a
	ld hl,hollow_walls
rec_i:
	ld a,(scratch+013h)
	ld c,a
	ld a,(hl)
	cp 0ffh
	jr z,rec_no
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,rec_nx
	inc hl
	ld b,(hl)
	ld a,(gfx_id)
	or a
	jr z,scr_eq
	cp 026h
	jr nz,rec_nx
	ld a,b
	and 07fh
	ld b,a
scr_eq:
	ld a,c
	cp b
	jr nz,rec_nx
	inc hl
	ld c,(hl)
	inc hl
	ld b,(hl)
	ld a,e
	cp c
	jr c,rec_nx
	ld a,d
	cp b
	jr c,rec_nx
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
	jr nc,rec_nx
	ld a,d
	cp b
	jr nc,rec_nx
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
rec_nx:
	pop hl
	ld a,009h
	call add_hl_a
	jr rec_i
	pop hl
rec_no:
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
	jr c,pop_df
	ld (hl),001h
	exx
	ld a,b
	exx
	ld hl,hollow_wall_backs
	call lookup_byte
	cp 0ffh
	jr z,bit_ok
	call hollow_wall_bit
	ld (hl),001h
bit_ok:
	and a
pop_df:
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
	cp 00ch
	jr nz,pg_0c
	ld a,(gfx_id)
	or a
	ret nz
pg_0c:
	ld hl,hollow_walls
rec_b:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,rec_bn
	inc hl
	ld b,(hl)
	ld a,(gfx_id)
	or a
	jr z,id_eq
	cp 026h
	jr nz,rec_bn
	ld a,b
	and 07fh
	ld b,a
id_eq:
	ld a,(screen_id)
	cp b
	jr nz,rec_bn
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
	jr nc,rec_bn
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	call grid_62b1
rec_bn:
	pop hl
	ld a,009h
	call add_hl_a
	jr rec_b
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

rec_9_tab:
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
	cp 006h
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
	call pat_t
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
	call pat_t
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
	cp 014h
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
	cp 006h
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
	jr nz,ea_ok
	ld (hl),0a8h
ea_ok:
	xor a
	call pat_a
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
	jp pat_4
; A45Ch. Eight sprites from Y 37h, pattern F8h, 10h apart.
pusher_sprites_column:
	ld e,037h
	ld b,008h
f8_lp:
	ld c,0f8h
	call pat_4
	ld a,e
	add a,010h
	ld e,a
	djnz f8_lp
	ret
; A46Ch. Writes one sprite, then three more whose patterns are 4 apart.
pat_4:
	call put_sprite
	ld a,c
	add a,004h
	ld c,a
	bit 2,a
	jr nz,pat_4
	ret
pusher_colors:
	ld hl,sprite_color+0a0h
	ld de,sprite_color+0a1h
	ld b,009h
row_i:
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
	djnz row_i
	ret
; A497h. The low bits of tick select one of the four pattern words.
pat_t:
	ld a,(tick)
	rra
	and 003h
; A49Dh. A selects one word of pat_w, then jumps to 714Fh.
pat_a:
	ld hl,pat_w
	call lookup_word
	jp grid_1068
pat_w:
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
	jr nz,rnd_ok
	ld a,00ah
rnd_ok:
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
	cp 006h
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
	cp 006h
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
	jp put_edc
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
; A601h. Copies the matching CC00h tiles off the page, then jumps to camo_mat_appear.
take_cc:
	call cc_hide
	jp camo_mat_appear
; A607h. For each live CC00h slot on this cell, copies the 8 by 8 tile off the page.
cc_hide:
	ld ix,plastics
	ld b,008h
cc_lp:
	push bc
	ld a,(ix+000h)
	or a
	call nz,save_8
	ld de,00010h
	add ix,de
	pop bc
	djnz cc_lp
	ret
; A61Eh. For each live CC00h slot on this cell, copies that tile back.
show_cc:
	ld ix,plastics
	ld b,008h
cc_l2:
	ld a,(ix+000h)
	or a
	jr z,cc_nx
	push bc
	call cell_ix
	call z,lmmm_8
	pop bc
cc_nx:
	ld de,00010h
	add ix,de
	djnz cc_l2
	ret
; A63Ah. Z when B4F3h returns Z and bytes 4 and 5 match cell0 and cell1.
cell_ix:
	push bc
	call cls_lo
	pop bc
	ret nz
	ld a,(cell0)
	cp (ix+004h)
	ret nz
	ld a,(cell1)
	cp (ix+005h)
	ret
; A64Eh. On a cell match, copies the tile to the other page and back.
save_8:
	call cell_ix
	ret nz
; A652h. Copies the slot's 8 by 8 tile to the other page, then back.
away_8:
	call to_page
; A655h. Transparent copy of an 8 by 8 from the B0h grid onto bytes 2 and 3 of the slot. The high nibble of vram_page is the destination page.
lmmm_8:
	ld e,(ix+002h)
	ld d,(ix+003h)
	ld hl,000b0h
	ld bc,00808h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp lmmm
; A66Dh. Copies that rectangle onto the other page.
to_page:
	call rect_8
	jp hmmm_to_other
; A673h. B selects an 8 by 8 cell in the B0h row, or the B8h row when bit 2 is set. HL is bytes 2 and 3 of the slot.
rect_8:
	dec b
	ld a,b
	and 004h
	ld a,b
	ld e,0b0h
	jr z,y_b8
	ld e,0b8h
y_b8:
	and 003h
	rlca
	rlca
	rlca
	add a,0c0h
	ld d,a
	ld l,(ix+002h)
	ld h,(ix+003h)
	ld bc,00808h
	ret
; A690h. For each live CC00h slot on this cell, copies the tile back from the other page.
save_all:
	ld ix,plastics
	ld b,008h
sv_lp:
	ld a,(ix+000h)
	or a
	jr z,sv_nx
	push bc
	call cell_ix
	call z,from_pg
	pop bc
sv_nx:
	ld de,00010h
	add ix,de
	djnz sv_lp
	ret
; A6ACh. Copies the slot rectangle back from the other page.
from_pg:
	call rect_8
	ex de,hl
	jp hmmm_from_other
; A6B3h. For each CC00h slot on this cell, copies the tile away and then back.
both_8:
	ld ix,plastics
	ld b,008h
both_lp:
	ld a,(ix+000h)
	or a
	jr z,both_nx
	ld a,(cell0)
	cp (ix+004h)
	jr nz,both_nx
	ld a,(cell1)
	cp (ix+005h)
	jr nz,both_nx
	push bc
	push bc
	call to_page
	pop bc
	call lmmm_8
	pop bc
both_nx:
	ld de,00010h
	add ix,de
	djnz both_lp
	ret
; A6E1h. Returns for handler 9 or 0Ah. mine_placed draws the CC80h row. Kind 5 of the actor at shots takes that step. Otherwise equipped_weapon, or else drawn_weapon, minus one, selects one of 13 sprite steps.
spr_cb:
	ld a,(player_state)
	cp 009h
	ret z
	cp 00ah
	ret z
	ld a,(mine_placed)
	or a
	jp nz,row_cc
	ld a,(flame_mode)
	or a
	call z,clr_18
	ld a,(equipped_weapon)
	or a
	jr nz,spr_cb_skip
	ld a,(shots)
	cp 005h
	jp z,ix_5
	ld a,(drawn_weapon)
	or a
	ret z
spr_cb_skip:
	dec a
	call dispatch_a
	defw six_cb
	defw six_cb
	defw bc_4e
	defw cb_ret
	defw ix_5
	defw act_6
	defw cb_ret
	defw row_cc
	defw cb_ret
	defw bc_48
	defw ix_8
	defw cb_ret
	defw cb_ret
; A729h. Six actors at shots. A live slot is drawn at pos_y and pos_x, pattern 18h, in color 7.
six_cb:
	ld ix,shots
	ld hl,sprite_attr+010h
	ld de,sprite_color+040h
	ld b,006h
six_lp:
	push bc
	ld a,(ix+000h)
	or a
	call nz,fill_ix_row
	push de
	ld de,00010h
	add ix,de
	pop de
	pop bc
	djnz six_lp
cb_ret:
	ret
; A748h. Places the sprite for the actor at IX (position bytes 3 and 5, C = 18h) and fills 10h bytes at DE with 7.
fill_ix_row:
	push de
	ld e,(ix+003h)
	ld d,(ix+005h)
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
; A762h. Kind 8. The pattern comes from byte 0Bh and byte 0Fh, the sprite is placed, and the color row is 48h.
ix_8:
	ld ix,shots
	ld a,(ix+000h)
	cp 008h
	ret nz
	call pat_bf
	ld a,(ix+00bh)
	cp 003h
	jr c,k8_go
k8_go:
	call put_20
	jp fill_48
; A77Ch. The pattern is byte 0Bh plus BFh, with the high byte set when byte 0Fh is set. Then one row is copied.
pat_bf:
	call hl_bf
	jp hmmm_1
; A782h. L is byte 0Bh plus BFh. H is 0, or 80h when byte 0Fh is set.
hl_bf:
	ld a,(ix+00bh)
	add a,0bfh
	ld l,a
	ld h,000h
	ld a,(ix+00fh)
	or a
	ret z
	ld h,080h
	ret
; A792h. Places the sprite at pos_y and pos_x, pattern 20h, and the next pattern.
put_20:
	ld e,(ix+003h)
	ld d,(ix+005h)
	ld hl,sprite_attr+010h
	ld c,020h
	call put_sprite
	jp put_edc
; A7A3h. Kind 48h, color 7. Same draw as the 4Eh step.
bc_48:
	ld bc,00748h
	jr kind_go
; A7A8h. Kind 4Eh, color 3. Also plants the aim sprite when the handler allows it.
bc_4e:
	ld bc,0034eh
	push bc
	call aim_1c
	pop bc
kind_go:
	ld ix,shots
	ld a,(ix+000h)
	cp b
	ret nz
	call fill_7c
; A7BCh. Places the sprite at pos_y and pos_x, pattern 20h, and the next pattern.
put_20b:
	ld hl,sprite_attr+010h
	ld e,(ix+003h)
	ld d,(ix+005h)
	ld c,020h
	call put_sprite
	jp put_edc
; A7CDh. Fills a color row with 7, then the next row with C.
fill_7c:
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
; A7E3h. Returns for handlers 2, 5, 0Bh, and 0Fh, and for equipped_item 2. When the eight marks bytes and the actor kind are clear, throw_y and throw_x below B1h place pattern 1Ch in color 7.
aim_1c:
	ld a,(player_state)
	cp 002h
	ret z
	cp 005h
	ret z
	cp 00bh
	ret z
	cp 00fh
	ret z
	ld a,(equipped_item)
	cp 002h
	ret z
	call df_clear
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
; A822h. Carry when all eight bytes at marks are clear.
df_clear:
	ld hl,marks
	ld b,008h
	ld de,00008h
df_lp:
	ld a,(hl)
	or a
	ret nz
	add hl,de
	djnz df_lp
	scf
	ret
; A832h. Kind 6. The pattern comes from byte 0Bh, the sprite uses pattern 20h, and the color row is 48h.
act_6:
	ld ix,shots
	ld a,(ix+000h)
	cp 006h
	ret nz
	call pat_c0
	call put_20b
	jp fill_48
; A845h. The pattern is C0h, or C1h when byte 0Bh is at least 3. The high byte is set when the low bit of byte 0Bh is clear.
pat_c0:
	call hl_c0
	jp hmmm_1
; A84Bh. L is C0h, plus one when byte 0Bh is at least 3. H is 80h when the low bit of that byte is clear.
hl_c0:
	ld l,0c0h
	ld a,(ix+00bh)
	cp 003h
	jr c,h_set
l_inc:
	inc l
h_set:
	ld h,000h
	rra
	ret c
	ld h,080h
	ret
; A85Ch. Sixteen CC80h slots. A slot whose second byte is 0 is drawn and painted color 48h.
row_cc:
	ld ix,mines
	ld b,010h
r80_lp:
	push bc
	ld a,(ix+000h)
	or a
	call nz,slot_cc
	ld de,00008h
	add ix,de
	pop bc
	djnz r80_lp
	ret
; A873h. Returns when the slot's second byte is set. Places the sprite and paints color 48h.
slot_cc:
	ld a,(ix+001h)
	or a
	ret nz
	call put_02
	jp fill_48
; A87Eh. Places the sprite at bytes 2 and 3, pattern 20h, and the next pattern.
put_02:
	ld hl,sprite_attr+010h
	ld e,(ix+002h)
	ld d,(ix+003h)
	ld c,020h
	call put_sprite
	jp put_edc
; A88Fh. Fills 18h sprite bytes at DC10h with E0h.
clr_18:
	ld hl,sprite_attr+010h
	ld a,0e0h
	ld bc,00017h
	jp fill_with
; A89Ah. stinger_sprite_skip set clears itself and returns. Otherwise the aim sprite is placed, and while pos_y is below C0h and byte 0Fh is set, the pattern row is copied and the color is 48h.
ix_5:
	ld hl,stinger_sprite_skip
	ld a,(hl)
	or a
	jr z,k5_go
	ld (hl),000h
	ret
k5_go:
	ld ix,shots
	call spr_1c
	ld a,(ix+003h)
	cp 0c0h
	ret nc
	ld a,(ix+00fh)
	or a
	ret z
	call row_f2
	call put_20b
; A8BCh. Fills a color row with 7, then the next row with 48h.
fill_48:
	ld hl,sprite_color+040h
	ld bc,0000fh
	ld a,007h
	call fill_with
	inc de
	inc hl
	ld bc,0000fh
	ld a,048h
	jp fill_with
; A8D1h. Builds the pattern from byte 0Fh, then copies one row from X F2h.
row_f2:
	call hl_0f
; A8D4h. Copies a 1 by 80h row from X F2h in color 7.
hmmm_1:
	ld de,000f2h
	ld bc,08001h
	ld a,007h
	jp hmmm
; A8DFh. Returns when byte 0Fh is 0. Below 3 the pattern is C0h. Otherwise it is C1h. The high byte follows the low bit.
hl_0f:
	ld a,(ix+00fh)
	or a
	ret z
	ld l,0c0h
	cp 003h
	jp c,h_set
	jp l_inc
; A8EEh. Sprite at bytes 0Ch and 0Dh minus 7. equipped_item 2 uses X E0h instead. Pattern 1Ch, color 7.
spr_1c:
	ld hl,sprite_attr+018h
	ld a,(ix+00ch)
	sub 007h
	ld e,a
	ld a,(equipped_item)
	cp 002h
	jr nz,y_1c
	ld e,0e0h
y_1c:
	ld a,(ix+00dh)
	sub 007h
	ld d,a
	ld c,01ch
	call put_sprite
	ld hl,sprite_color+060h
	ld a,007h
	ld bc,0000fh
	jp fill_with
; A916h. For each mark on this cell whose low nibble is set, calls 8F3Eh.
hit_3e:
	ld ix,marks
	ld b,008h
h3_lp:
	ld a,(ix+000h)
	and 07fh
	jr z,h3_nx
	ld a,(ix+007h)
	and 00fh
	jr z,h3_nx
	ld a,(cell0)
	cp (ix+004h)
	jr nz,h3_nx
	ld a,(cell1)
	cp (ix+005h)
	jr nz,h3_nx
	push bc
	call mark_back_0b
	pop bc
h3_nx:
	ld de,00008h
	add ix,de
	djnz h3_lp
	ret
; A947h. For each such mark, calls mark_save_0b and then 8F2Eh.
hit_36:
	ld ix,marks
	ld b,008h
h6_lp:
	ld a,(ix+000h)
	and 07fh
	jr z,h6_nx
	ld a,(ix+007h)
	and 00fh
	jr z,h6_nx
	ld a,(cell0)
	cp (ix+004h)
	jr nz,h6_nx
	ld a,(cell1)
	cp (ix+005h)
	jr nz,h6_nx
	push bc
	push bc
	call mark_save_0b
	pop bc
	call blit_mark_0b
	pop bc
h6_nx:
	ld de,00008h
	add ix,de
	djnz h6_lp
	ret
; A97Dh. The handgun. Trigger A finds an empty actor
; among the six at IX, marks it kind 1, and copies the record at BEDCh.
; suppressor clear calls phase_low_0b, so the shot is a noise. shot_sound
; then plays sfx_shot, or song 3Ah when suppressor is set. The screen 09
; shot spawned at shots and the count at weapon_recs+item.count stepped 30h, 29h, 28h.
use_handgun:
	ld a,(input_edge)
	and 010h
	ret z
	ld b,006h
s1_lp:
	ld a,(ix+000h)
	or a
	jr z,handgun_fire
	ld de,00010h
	add ix,de
	djnz s1_lp
	ret
handgun_fire:
	ld a,001h
	ld (weapon_used),a
	ld (ix+000h),001h
	ld (ix+001h),000h
	call place_beach_0b
	ld hl,bank_06.handgun_off
	call copy4_dir_0b
	ld a,(ix+003h)
	ld (ix+00ah),a
	ld a,(ix+005h)
	ld (ix+00bh),a
	ld a,(suppressor)
	or a
	call z,phase_low_0b
	jp shot_sound
; A9BFh. Jumps to the distance check.
shot_handgun:
	jp shot_range
; A9C2h. The submachine gun, while the button is held: a round every third call. A free
; slot in shots takes it, as kind 2. smg_spray steps through the eight directions of the
; fan and starts over at 8, and letting go starts it over too. Without the suppressor
; the shot is a noise.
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
s2_lp:
	ld a,(ix+000h)
	or a
	jr z,smg_fire
	ld de,00010h
	add ix,de
	djnz s2_lp
	ret
smg_fire:
	ld a,001h
	ld (weapon_used),a
	ld (ix+000h),002h
	ld (ix+001h),000h
	call place_beach_0b
	call smg_aim
	ld a,(ix+003h)
	ld (ix+00ah),a
	ld a,(ix+005h)
	ld (ix+00bh),a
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
; AA1Bh. The direction of this round: entry smg_spray of the eight dir_t has for dir.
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
	ld hl,dir_t
	call add_hl_a
	ld a,(hl)
	ld b,008h
	call scale_08_0b
	ld (ix+006h),e
	ld (ix+007h),d
	ld (ix+008h),l
	ld (ix+009h),h
	ret
dir_t:
	defb 006h, 007h, 008h, 007h, 006h, 005h, 004h, 005h, 012h, 013h, 014h, 013h, 012h, 011h, 010h, 011h, 00ch
list_b:
	defb 00dh, 00eh, 00dh, 00ch, 00bh, 00ah, 00bh, 000h
	defb 001h, 002h, 001h, 000h, 017h, 016h, 017h
; AA60h. Clears the actor when pos_y or pos_x has moved 40h from bytes 0Ah and 0Bh.
shot_range:
	ld a,(ix+00ah)
	sub (ix+003h)
	jr nc,dx_ok
	neg
dx_ok:
	cp 040h
	jr nc,clr_40
	ld a,(ix+00bh)
	sub (ix+005h)
	jr nc,dy_ok
	neg
dy_ok:
	cp 040h
	ret c
clr_40:
	xor a
	ld (ix+000h),a
	ret
; AA80h. The remote missile. Pager 12h, screen 8, jumps to sfx_refuse. Otherwise stores kind byte 6 on this shots slot (the same byte as kind_guard_4f16, a different actor), stores dir in byte 0Bh, and jumps to stub_21.
use_remote:
	ld a,(pager_index)
	cp 012h
	jr nz,set_6
	ld a,(screen_id)
	cp 008h
	jp z,sfx_refuse
set_6:
	ld a,(ix+000h)
	cp 006h
	ret z
	ld (ix+000h),006h
	xor a
	ld (ix+001h),a
	ld (remote_steered),a
	inc a
	ld (weapon_used),a
	call place_beach_0b
	ld hl,bank_06.remote_off
	ld a,(dir)
	ld (ix+00bh),a
	call copy4_dir_0b
	jp stub_21
; AAB6h. The first of the four direction bits in input_edge is stored in byte 0Bh, and remote_steered is set.
shot_remote:
	ld a,(input_edge)
	and 00fh
	ret z
	ld b,001h
	rra
	jr c,dir_n
	inc b
	rra
	jr c,dir_n
	inc b
	rra
	jr c,dir_n
	inc b
dir_n:
	ld a,b
	ld (ix+00bh),a
	ld hl,bank_06.remote_off
	call copy4_a_0b
	ld a,001h
	ld (remote_steered),a
	ret
; AADAh. Pager 12h, screen 8, jumps to sfx_refuse. Otherwise stores kind byte 8 on the shots slot (the same byte as kind_guard_4f02, a different actor), aligned to pos_y plus pose_dy and to pos_x, and jumps to sfx_squeak.
; The mouse (Jerry 2).
use_mouse:
	ld a,(pager_index)
	cp 012h
	jr nz,set_8
	ld a,(screen_id)
	cp 008h
	jp z,sfx_refuse
set_8:
	ld ix,shots
	ld a,(ix+000h)
	cp 008h
	ret z
	ld (ix+000h),008h
	xor a
	ld (ix+001h),a
	ld (ix+002h),a
	ld (ix+004h),a
	ld (ix+00fh),a
	ld (ix+00eh),a
	ld (ix+00ch),a
	inc a
	ld (weapon_used),a
	ld a,(pos_y)
	ld b,a
	ld a,(pose_dy)
	add a,b
	sub 008h
	and 0f8h
	ld (ix+003h),a
	ld a,(pos_x)
	and 0f8h
	ld (ix+005h),a
	ld a,(dir)
	ld (ix+00ah),a
	ld (ix+00bh),a
	ld hl,bank_06.mouse_off
	call copy4_dir_0b
	jp sfx_squeak
; AB37h. Flips byte 0Fh every other tick. pos_y or pos_x past C0h, a blocked probe, or the pager-6 limit clears the actor or turns it.
shot_mouse:
	call tog_e
	ld a,(ix+003h)
	cp 0c0h
	jp nc,off_8
	ld a,(ix+005h)
	cp 0c0h
	jp nc,off_8
	call y_48
	jr c,turn_c
	call cell_h
	call map_blocked_0b
	jr c,turn_c
	ret
; AB58h. Adds the off_b word for the old dir and the new dir to pos_y and pos_x, and stores the new dir.
nudge_b:
	ld (ix+00dh),001h
	ld a,(ix+00bh)
	ld (ix+00bh),b
	dec a
	dec b
	rlca
	rlca
	add a,b
	ld hl,off_b
	call lookup_word
	ld a,(ix+003h)
	add a,l
	ld (ix+003h),a
	ld a,(ix+005h)
	add a,h
	ld (ix+005h),a
	ld a,b
	inc a
	ld hl,bank_06.mouse_off
	jp copy4_a_0b
off_b:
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

; ABA3h. Carry when the pager is 6, the screen is 10h, byte 0Bh is 3, and pos_x is below 48h.
y_48:
	ld a,(pager_index)
	cp 006h
	jr nz,y_nc
	ld a,(screen_id)
	cp 010h
	jr nz,y_nc
	ld a,(ix+00bh)
	cp 003h
	jr nz,y_nc
	ld a,(ix+005h)
	cp 048h
	ret
y_nc:
	or a
	ret
turn_c:
	inc (ix+00ch)
	ld a,(ix+00ch)
	cp 006h
	jr nc,off_8
	ld a,(ix+00bh)
	cp 003h
	ld b,001h
	jr nc,b_go
	ld b,003h
b_go:
	ld a,b
	call probe_c
	ld c,000h
	jr c,b_2
	inc c
b_2:
	inc b
	ld a,b
	call probe_c
	jr c,c_bits
	set 1,c
c_bits:
	ld a,c
	or a
	jr z,off_8
	cp 003h
	jr z,c_both
	ld a,c
	rra
	jp nc,nudge_b
	dec b
	jp nudge_b
c_both:
	ld hl,tick
	ld a,r
	xor (hl)
	rra
	rra
	jp c,nudge_b
	dec b
	jp nudge_b
; AC07h. Carry follows map_blocked_0b at the cell for direction A.
probe_c:
	push bc
	call cell_g
	call map_blocked_0b
	pop bc
	ret
; AC10h. Clears the actor, drawn_weapon, and mouse_noticed, then jumps to 6A6Bh.
off_8:
	xor a
	ld (ix+000h),a
	ld (drawn_weapon),a
	ld (mouse_noticed),a
	jp stub_04
; AC1Dh. HL is pos_y and pos_x plus the off_h word for byte 0Bh.
cell_h:
	ld a,(ix+00bh)
	ld hl,off_h
	jr add_d
; AC25h. HL is pos_y and pos_x plus the off_g word for byte 0Bh.
cell_g:
	ld hl,off_g
add_d:
	dec a
	call lookup_word
	ld a,(ix+003h)
	add a,l
	ld l,a
	ld a,(ix+005h)
	add a,h
	ld h,a
	ret
off_h:
	defw 000ffh
	defw 00010h
	defw 0ff00h
	defw 01000h
off_g:
	defw 000f8h
	defw 00008h
	defw 0f800h
	defw 00800h

; AC47h. Every other tick, flips byte 0Fh.
tog_e:
	inc (ix+00eh)
	ld a,(ix+00eh)
	rra
	ret nc
	ld a,(ix+00fh)
	xor 001h
	ld (ix+00fh),a
	ret
; AC58h. throw_ready set clears it and calls mark_b with B = 3. weapon_used set then copies six bytes for dir.
use_grenade:
	ld hl,throw_ready
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	ld b,003h
	call mark_b
	ld a,(weapon_used)
	or a
	ret z
	jr copy_a
; AC6Ch. B is the kind. Returns when shots already has that kind, or when marks is set. Otherwise stores the kind, clears the state, sets weapon_used, and jumps to place_dir_0b with HL = BEB4h.
mark_b:
	ld ix,shots
	ld a,(ix+000h)
	cp b
	ret z
	ld a,(marks)
	or a
	ret nz
	ld (ix+000h),b
	xor a
	ld (ix+001h),a
	inc a
	ld (weapon_used),a
	ld hl,bank_06.thrown_off_beb4
	jp place_dir_0b
; AC8Bh. throw_ready set clears it. Pager 12h and screen 8 jump to 6C77h. gas_cloud_on set returns. Otherwise marks kind 7 and copies six bytes for dir from dir_b.
use_gas:
	ld hl,throw_ready
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	ld a,(pager_index)
	cp 012h
	jr nz,use_gas_go
	ld a,(screen_id)
	cp 008h
	jp z,sfx_refuse
use_gas_go:
	ld a,(gas_cloud_on)
	or a
	ret nz
	ld b,007h
	call mark_b
	ld a,(weapon_used)
	or a
	ret z
	ld hl,dir_b
	jr copy_6
copy_a:
	ld hl,dir_a
copy_6:
	push hl
	call ix_6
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
	ld (ix+00eh),a
	ret
dir_a:
	defb 000h,0eeh,090h,0ffh,0a0h,001h,000h,0f7h
	defb 060h,000h,0a0h,001h,080h,0f9h,000h,0fah
	defb 050h,001h,080h,0f9h,000h,006h,050h,001h
dir_b:
	defb 000h,0f8h,000h,0ffh,000h,000h,000h,008h
	defb 000h,001h,000h,000h,000h,004h,000h,0f6h
	defb 000h,000h,000h,004h,000h,006h,000h,000h
; AD09h. State 0 returns. Otherwise calls side_4, and a cleared kind returns. The word at byte 0Ah is added into the word at byte 6, and the word at byte 0Ch into the word at byte 8.
shot_thrown:
	ld a,(ix+001h)
	or a
	ret z
	call side_4
	ld a,(ix+000h)
	or a
	ret z
	ld e,(ix+006h)
	ld d,(ix+007h)
	ld l,(ix+00ah)
	ld h,(ix+00bh)
	add hl,de
	ld (ix+006h),l
	ld (ix+007h),h
	ld e,(ix+008h)
	ld d,(ix+009h)
	ld l,(ix+00ch)
	ld h,(ix+00dh)
	add hl,de
	ld (ix+008h),l
	ld (ix+009h),h
	ret
; AD3Dh. Byte 0Eh, minus 1, selects one of four sides. Each side can clear the kind.
side_4:
	ld a,(ix+00eh)
	dec a
	call dispatch_a
	defw s4_0
	defw s4_1
	defw s4_2
	defw s4_3
; AD4Ch. Byte 3 at or above C8h returns. Kind 7 uses s4_lo. A negative byte 7 returns. throw_y at or above byte 3 returns. Otherwise the kind is cleared.
s4_0:
	ld a,(ix+003h)
	cp 0c8h
	ret nc
	ld a,(ix+000h)
	cp 007h
	jr z,s4_lo
	ld a,(ix+007h)
	rla
	ret c
	ld a,(throw_y)
	cp (ix+003h)
	ret nc
clr_k:
	ld b,(ix+000h)
	xor a
	ld (ix+000h),a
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
	cp 007h
	jr z,k7_go
	ld c,000h
	jp place_mark_0b
k7_go:
	ld e,l
	ld d,h
	jp gas_cloud_start
s4_lo:
	ld a,(throw_y)
	cp (ix+003h)
	ret c
	jr clr_k
; AD95h. Byte 3 at or above C8h returns. throw_y at or above byte 3 returns. Otherwise the kind is cleared.
s4_1:
	ld a,(ix+003h)
	cp 0c8h
	ret nc
	ld a,(throw_y)
	cp (ix+003h)
	ret nc
	jr clr_k
; ADA4h. throw_x at or above C8h returns. throw_x below byte 5 minus 8 returns. Otherwise the kind is cleared.
s4_2:
	ld a,(throw_x)
	cp 0c8h
	ret nc
	ld a,(ix+005h)
	sub 008h
	ld c,a
	ld a,(throw_x)
	cp c
	ret c
	jr clr_k
; ADB7h. throw_x at or above byte 5 returns. Otherwise the kind is cleared.
s4_3:
	ld a,(throw_x)
	cp (ix+005h)
	ret nc
	jr clr_k
; ADC0h. The camouflage mat. story_natasha_dead clear, dir at or above 3,
; a taken camo_mat slot, or camo_mat_place carry refuses it with sfx_refuse.
; A free slot sets weapon_used and plays song 17h. The mine and the
; plastic explosive play that same id.
use_camo:
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	jr z,d4_ok
	ld a,(story_flags+(story_natasha_dead>>3))
	rra
	jp nc,sfx_refuse
d4_ok:
	ld a,(dir)
	cp 003h
	jp nc,sfx_refuse
	ld ix,camo_mat
	ld a,(ix+000h)
	or a
	ret nz
	call camo_mat_place
	jp c,sfx_refuse
	call camo_mat_draw
	ld a,001h
	ld (weapon_used),a
	jp sfx_place
; ADF0h. Lays the mat in front of Snake. Carry refuses it: off the screen, an actor or a
; wall in the way, the sonar, the floor-10 box or a beam under it, or ground blk_n and
; pg13_c refuse. Otherwise the slot gets the cell and where it lies (the kind).
camo_mat_place:
	call at_d
	call off_b0
	ret c
	ld a,(ix+002h)
	add a,022h
	ld l,a
	ld a,(ix+003h)
	add a,009h
	ld h,a
	ld de,00a23h
	push de
	push hl
	call scan_all_0b
	pop hl
	pop de
	ret c
	call call_sensor
	ret c
	call probe_h
	ret c
	call blk_n
	ret c
	call c_0a04
	ret c
	call pg13_c
	ret c
	ld a,(cell0)
	ld (ix+004h),a
	ld a,(cell1)
	ld (ix+005h),a
	xor a
	ld (ix+001h),a
	ld (ix+006h),a
	inc a
	ld (ix+007h),a
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,camo_mat_place_skip
	dec b
	ld a,(near_id)
	or a
	jr nz,camo_mat_place_skip
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,camo_mat_place_skip
	ld b,001h
camo_mat_place_skip:
	ld (ix+000h),b
nc_ret:
	and a
	ret
; AE57h. Carry when the pager is 13h, the screen is 5, and bosses+020h+actor.state is 0Dh.
pg13_c:
	ld a,(pager_index)
	cp 013h
	jr nz,nc_ret
	ld a,(screen_id)
	cp 005h
	jr nz,nc_ret
	ld a,(bosses+020h+actor.state)
	cp 00dh
	jr nz,nc_ret
	scf
	ret
; AE6Eh. Carry when tile_kind, b3_arrival, on_swamp, or in_jungle is set.
blk_n:
	ld a,(tile_kind)
	or a
	jr nz,blk_n_carry
	ld a,(b3_arrival)
	or a
	jr nz,blk_n_carry
	ld a,(on_swamp)
	or a
	jr nz,blk_n_carry
	ld a,(in_jungle)
	or a
	ret z
blk_n_carry:
	scf
	ret
; AE87h. Adds the dir word at off_2 to pos_y and pos_x and stores the pair at bytes 2 and 3.
at_d:
	ld a,(dir)
	dec a
	ld hl,off_2
	call lookup_word
	ld a,(pos_y)
	add a,l
	ld (ix+002h),a
	ld a,(pos_x)
	add a,h
	ld (ix+003h),a
	ret
off_2:
	defw 0f8d0h
	defw 0f804h
; AEA4h. Carry when byte 2 is at or above 9Eh, or byte 3 is at or above B0h.
off_b0:
	ld a,(ix+002h)
	cp 09eh
	ccf
	ret c
	ld a,(ix+003h)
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
	call hl_xy
	push hl
	call to_ee
	pop hl
	ld de,01020h
	ld c,00dh
	ld a,(vram_page)
	jp rect
; AEC9h. Draws the mat again if it is on this screen, without saving what is under it.
camo_mat_redraw:
	call camo_mat_on_screen
	ret nz
	call hl_xy
	ld de,01020h
	ld c,00dh
	ld a,(vram_page)
	jp rect
; AEDBh. Copies 12h by 22h from EEB0h onto the other page.
to_ee:
	ld de,0eeb0h
	ld bc,01222h
	jp hmmm_to_other
; AEE4h. Clears the kind and drawn_weapon, then copies that block back from the other page.
from_ee:
	xor a
	ld (ix+000h),a
	ld (drawn_weapon),a
	call hl_xy
	ld de,0eeb0h
	ex de,hl
	ld bc,01222h
	jp hmmm_from_other
; AEF8h. Returns bytes 2 and 3 in HL.
hl_xy:
	ld l,(ix+002h)
	ld h,(ix+003h)
	ret
; AEFFh. Z when there is a mat and it lies here: the same kind of place, the same cell.
camo_mat_on_screen:
	ld ix,camo_mat
	ld a,(ix+000h)
	or a
	jr z,camo_mat_on_screen_skip
	call camo_mat_class
	ret nz
	ld a,(cell0)
	cp (ix+004h)
	ret nz
	ld a,(cell1)
	cp (ix+005h)
	ret
camo_mat_on_screen_skip:
	ld a,0ffh
	sub 050h
	ret
; AF20h. Probes HL, then the point 18h left and 0Fh down, then three more points 8 apart in Y. Carry returns.
probe_h:
	call hl_xy
	call blocked_hl_0b
	ret c
	call probe_y
	ret c
	ld a,l
	sub 018h
	ld l,a
	ld a,h
	add a,00fh
	ld h,a
	call blocked_hl_0b
	ret c
; AF37h. Probes three points, stepping Y by 8. Carry returns.
probe_y:
	ld b,003h
probe_y_loop:
	ld a,l
	add a,008h
	ld l,a
	push bc
	call blocked_hl_0b
	pop bc
	ret c
	djnz probe_y_loop
	and a
	ret
; AF47h. Once a frame while a mat lies here. It is gone when Snake is more than one cell
; away. A crouch (player_state 2) within 4 pixels of it sideways hides him: under_camo
; and expose_side get 1 or 2 for the side he sticks out of, and expose how much of him
; still shows. Anywhere else, or on his feet, he is in full view (expose 20h).
; player_state 0Bh leaves it alone.
camo_mat_tick:
	ld ix,camo_mat
	ld a,(ix+000h)
	or a
	ret z
	call camo_mat_class
	ret nz
	call camo_mat_keep
	ret nc
	call camo_mat_class
	ret nz
	ld a,(player_state)
	cp 00bh
	ret z
	cp 002h
	jr nz,camo_mat_tick_skip3
	ld a,(cell0)
	cp (ix+004h)
	ret nz
	ld a,(cell1)
	cp (ix+005h)
	ret nz
	ld a,(pos_x)
	sub 008h
	sub (ix+003h)
	jr nc,camo_mat_tick_skip
	neg
camo_mat_tick_skip:
	cp 004h
	jr nc,camo_mat_tick_skip3
	ld a,(pos_y)
	inc a
	sub (ix+002h)
	ret c
	cp 020h
	jr nc,camo_mat_tick_skip2
	ld b,a
	ld a,020h
	sub b
	cp 020h
	jr nc,camo_mat_tick_skip3
	ld (expose),a
	ld a,002h
	ld (expose_side),a
	ld (under_camo),a
	ret
camo_mat_tick_skip2:
	sub 020h
	cp 020h
	jr nc,camo_mat_tick_skip3
	ld (expose),a
	ld a,001h
	ld (expose_side),a
	ld (under_camo),a
	ret
camo_mat_tick_skip3:
	xor a
	ld (under_camo),a
	ld (expose_side),a
	ld a,020h
	ld (expose),a
	ret
; AFC3h. Z when Snake is in the kind of place the mat lies in. B is that place: 3
; in_car, 2 near_id, 4 gfx_id, 1 none of them.
camo_mat_class:
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,camo_mat_class_skip
	dec b
	ld a,(near_id)
	or a
	jr nz,camo_mat_class_skip
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,camo_mat_class_skip
	ld b,001h
camo_mat_class_skip:
	ld a,b
	cp (ix+000h)
	ret
; AFE1h. Carry when Snake is within one cell of the mat both ways. Otherwise the mat is
; gone and drawn_weapon is cleared.
camo_mat_keep:
	ld a,(cell0)
	sub (ix+004h)
	jr nc,camo_mat_keep_skip
	neg
camo_mat_keep_skip:
	cp 002h
	jr nc,camo_mat_keep_skip3
	ld a,(cell1)
	sub (ix+005h)
	jr nc,camo_mat_keep_skip2
	neg
camo_mat_keep_skip2:
	cp 002h
	ret c
camo_mat_keep_skip3:
	xor a
	ld (ix+000h),a
	ld (drawn_weapon),a
	ret
; B004h. gfx_id 39h returns. Kind 5 returns. Otherwise sets weapon_used and kind 5, clears the state and the delta bytes, stores a position from pos_y, pose_dy, and pos_x, and jumps to pix_ab.
use_stinger:
	ld a,(gfx_id)
	cp 039h
	ret z
	ld ix,shots
	ld a,(ix+000h)
	cp 005h
	ret z
	ld a,001h
	ld (weapon_used),a
	ld (ix+000h),005h
	xor a
	ld (ix+001h),a
	ld (ix+002h),a
	ld (ix+004h),a
	ld (ix+006h),a
	ld (ix+007h),a
	ld (ix+008h),a
	ld (ix+009h),a
	ld (ix+00fh),a
	ld a,(pos_y)
	ld b,a
	ld a,(pose_dy)
	add a,b
	sub 028h
	ld (ix+003h),a
	ld a,(pos_x)
	sub 008h
	ld (ix+005h),a
	ld (ix+00ah),008h
	ld (ix+00bh),008h
	jp pix_ab
; B056h. Byte 1 selects one of four states.
shot_stinger:
	ld a,(ix+001h)
	call dispatch_a
	defw st0
	defw st1
	defw st2
	defw st3
; B064h. Trigger A advances the state, stores the position, and calls weapon_spend_0b with equipped_weapon. Direction bits call key_ab and pix_ab.
st0:
	ld a,(input_edge)
	bit 4,a
	jr nz,st0_skip
	ld a,(input)
	and 00fh
	ret z
	call key_ab
	call pix_ab
	ret
st0_skip:
	inc (ix+001h)
	xor a
	ld (ix+006h),a
	ld (ix+008h),a
	ld (ix+009h),a
	inc a
	ld (ix+00fh),a
	ld (ix+007h),0fah
	ld a,(ix+003h)
	ld (ix+00eh),a
	ld a,(ix+00ah)
	ld hl,stinger_aim
	ld (hl),a
	inc hl
	ld a,(ix+00bh)
	ld (hl),a
	call stub_21
	push ix
	ld a,(equipped_weapon)
	call weapon_spend_0b
	pop ix
	ret
; B0ADh. Byte 0Eh minus byte 3 below 10h returns. Below 20h sets byte 0Fh to 2. Otherwise byte 0Eh becomes 8 and the state advances.
st1:
	ld a,(ix+00eh)
	sub (ix+003h)
	cp 010h
	ret c
	cp 020h
	jr nc,st1_skip
	ld a,002h
	ld (ix+00fh),a
	ret
st1_skip:
	ld (ix+00eh),008h
	inc (ix+001h)
	xor a
	ld (ix+00fh),a
	ld (ix+007h),a
	ret
; B0CFh. Counts byte 0Eh down. At 0 it places the cells, advances the state, and sets stinger_sprite_skip.
st2:
	dec (ix+00eh)
	ret nz
	call pack_ab
	call step_ab
	call on_cell
	xor a
	ld (ix+006h),a
	ld (ix+007h),006h
	ld (ix+008h),a
	ld (ix+009h),a
	inc (ix+001h)
	ld a,001h
	ld (stinger_sprite_skip),a
	ret
; B0F3h. Folds bytes 0Ah and 0Bh into 0..5, scales them, and stores the position at bytes 3 and 5.
pack_ab:
	ld a,(ix+00ah)
	cp 006h
	jr c,pack_ab_skip
	sub 006h
	cp 006h
	jr c,pack_ab_skip
	sub 006h
pack_ab_skip:
	call mul32
	ld (ix+00eh),a
	sub 040h
	jr nc,pack_ab_skip2
	xor a
pack_ab_skip2:
	ld (ix+003h),a
	ld a,(ix+00bh)
	cp 006h
	jr c,pack_ab_skip3
	sub 006h
	cp 006h
	jr c,pack_ab_skip3
	sub 006h
pack_ab_skip3:
	call mul32
	ld (ix+005h),a
	ret
; B126h. Returns A times 32 plus 10h.
mul32:
	rlca
	rlca
	rlca
	rlca
	rlca
	add a,010h
	ret
; B12Eh. Byte 0Fh is 3 when bytes 0Ah and 0Bh match cell0 and cell1, and 0 otherwise.
on_cell:
	ld b,000h
	ld a,(cell0)
	cp (ix+00ah)
	jr nz,on_cell_skip
	ld a,(cell1)
	cp (ix+00bh)
	jr nz,on_cell_skip
	ld b,003h
on_cell_skip:
	ld (ix+00fh),b
	ret
; B146h. Byte 0Ah picks -1, 0, or 1 and adds it to cell0. Byte 0Bh picks the other way and adds it to cell1.
step_ab:
	ld b,001h
	ld a,(ix+00ah)
	cp 006h
	jr c,step_ab_skip
	dec b
	cp 00ch
	jr c,step_ab_skip
	dec b
step_ab_skip:
	ld a,(cell0)
	add a,b
	ld (ix+00ah),a
	ld b,0ffh
	ld a,(ix+00bh)
	cp 006h
	jr c,step_ab_skip2
	inc b
	cp 00ch
	jr c,step_ab_skip2
	inc b
step_ab_skip2:
	ld a,(cell1)
	add a,b
	ld (ix+00bh),a
	ret
; B173h. Byte 0Eh minus 8 below byte 3 clears the kind and jumps to place_mark_de_0b or 8F26h. A gap of 10h or more returns. Byte 0Fh clear returns. Otherwise byte 0Fh becomes 4.
st3:
	ld a,(ix+00eh)
	sub 008h
	sub (ix+003h)
	jr c,st3_skip
	cp 010h
	ret nc
	ld a,(ix+00fh)
	or a
	ret z
	ld a,004h
	ld (ix+00fh),a
	ret
st3_skip:
	xor a
	ld (ix+000h),a
	ld (drawn_weapon),a
	ld e,(ix+00ah)
	ld d,(ix+00bh)
	ld l,(ix+00eh)
	ld h,(ix+005h)
	ld c,000h
	ld a,(cell0)
	cp e
	jp nz,mark_take_0b
	ld a,(cell1)
	cp d
	jp nz,mark_take_0b
	jp place_mark_de_0b
; B1B1h. The direction nibble steps byte 0Ah or byte 0Bh, clamped to 0..11h.
key_ab:
	rra
	jr c,key_ab_skip
	rra
	jr c,key_ab_skip2
	rra
	jr c,key_ab_skip3
	ld a,(ix+00bh)
	cp 011h
	ret nc
	inc (ix+00bh)
	ret
key_ab_skip:
	ld a,(ix+00ah)
	or a
	ret z
	dec (ix+00ah)
	ret
key_ab_skip2:
	ld a,(ix+00ah)
	cp 011h
	ret nc
	inc (ix+00ah)
	ret
key_ab_skip3:
	ld a,(ix+00bh)
	or a
	ret z
	dec (ix+00bh)
	ret
; B1E0h. Byte 0Ah indexes pix_t, plus 16h, into byte 0Ch. Byte 0Bh indexes it, plus C4h, into byte 0Dh.
pix_ab:
	ld a,(ix+00ah)
	ld hl,pix_t
	call add_hl_a
	ld a,(hl)
	add a,016h
	ld (ix+00ch),a
	ld a,(ix+00bh)
	ld hl,pix_t
	call add_hl_a
	ld a,(hl)
	add a,0c4h
	ld (ix+00dh),a
	ret
pix_t:
	defb 001h,004h,007h,00ah,00dh,010h,014h,017h
	defb 01ah,01dh,020h,023h,027h,02ah,02dh,030h
	defb 033h,036h
; B211h. story_big_boss_beaten returns. flame_mode set returns. equipped_item 1Dh stores 2 and jumps to 6C87h. Otherwise stores 1 and jumps to 6C33h.
use_lighter:
	ld a,(story_flags+(story_big_boss_beaten>>3))
	bit 7-(story_big_boss_beaten&7),a
	ret nz
	ld hl,flame_mode
set_44_skip:
	ld a,(hl)
	or a
	ret nz
	ld a,(equipped_item)
	cp 01dh
	ld a,002h
	ld b,a
	jr z,set_44_skip2
	dec a
	ld b,00ch
set_44_skip2:
	ld (hl),a
	ld c,a
	inc l
	xor a
set_44_skip3:
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),b
	ld a,001h
	ld (weapon_used),a
	dec c
	jp z,stub_46
	jp stub_60
; B23Fh. flame_mode clear returns. Blanks the sprite row and paints its color. A count of 1 finishes the run. Otherwise the phase steps and the sprites are placed.
flame_tick:
	ld a,(flame_mode)
	or a
	ret z
	call wipe_10
	call fill_0a
	ld a,(flame_mode)
	dec a
	jp z,flame_flicker
	call flame_grow
	jr bump_46_skip
; B256h. flame_phase selects the phase. The count at flame_wait steps flame_len up, holds, then steps it down until flame_mode clears.
flame_grow:
	ld a,(flame_phase)
	dec a
	jr z,ph_45_skip
	dec a
	jr z,ph_45_skip2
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
ph_45_skip:
	ld hl,flame_wait
	dec (hl)
	ret nz
	ld (hl),001h
	dec l
	dec l
	inc (hl)
	ret
ph_45_skip2:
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
bump_46_skip:
	ld a,(flame_len)
	or a
	ret z
	ld b,a
	call xy_378
	ld a,e
	cp 0b1h
	ret nc
	ld a,d
	cp 0b1h
	ret nc
	call pat_d
	ld hl,sprite_attr+010h
bump_46_loop:
	call put_sat
	ld a,c
	add a,004h
	ld c,a
	call move_10
	djnz bump_46_loop
	ret
; B2BFh. C is the pat_c byte for dir.
pat_d:
	ld a,(dir)
	dec a
	ld hl,pat_c
	call add_hl_a
	ld c,(hl)
	ret
; B2CBh. Steps X or Y by 10h from dir. Past B1h, or when X is already E0h, X becomes E0h.
move_10:
	ld a,(dir)
	dec a
	jr z,move_10_skip
	dec a
	jr z,move_10_skip2
	dec a
	jr z,move_10_skip3
	ld a,d
	add a,010h
	ld d,a
	cp 0b1h
	ret c
	ld e,0e0h
	ret
move_10_skip:
	ld a,e
	cp 0e0h
	ret z
	sub 010h
	ld e,a
	cp 0b1h
	ret c
	ld e,0e0h
	ret
move_10_skip2:
	ld a,e
	cp 0e0h
	ret z
	add a,010h
	ld e,a
	cp 0b1h
	ret c
	ld e,0e0h
	ret
move_10_skip3:
	ld a,d
	sub 010h
	ld d,a
	cp 0b1h
	ret c
	ld e,0e0h
	ret
; B305h. Counts flame_wait down. At 0, flame_mode clears. Otherwise the pattern alternates from tick.
flame_flicker:
	ld hl,flame_wait
	dec (hl)
	jr z,die_44_skip
	call pat_14
	jr pat_14_skip
die_44_skip:
	xor a
	ld (flame_mode),a
	ret
; B315h. Pattern 10h or 14h from tick bits 1 and 2.
pat_14:
	ld a,(tick)
	rra
	rra
	ld c,010h
	ret z
	ld c,014h
	ret
pat_14_skip:
	call xy_370
	ld hl,sprite_attr+010h
; B326h. Y at or above C0h forces X to E0h, then places the sprite.
put_sat:
	ld a,d
	cp 0c0h
	jp c,put_sprite
	ld e,0e0h
	jp put_sprite
; B331h. DE is pos_y and pos_x plus the xy_w word for dir.
xy_370:
	ld hl,xy_w
	jr xy_378_skip
; B336h. DE is pos_y and pos_x plus the xy_x word for dir. Both must be below B1h.
xy_378:
	ld hl,xy_x
xy_378_skip:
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
xy_378_ret:
	ret
; B34Fh. Fills 10h bytes at DC10h with E0h.
wipe_10:
	ld hl,sprite_attr+010h
	ld bc,0000fh
	ld a,0e0h
	jp fill_with
; B35Ah. Fills 40h bytes at DA40h with 0Ah or 09h from tick bit 0.
fill_0a:
	ld a,(tick)
	rra
	ld a,00ah
fill_0a_skip:
	jr c,fill_0a_skip2
	dec a
fill_0a_skip2:
	ld hl,sprite_color+040h
	ld bc,0003fh
	jp fill_with
pat_c:
	defb 020h,0e0h,030h,0f0h
xy_w:
	defw 0f8d0h
	defw 0f6deh
	defw 0f0d5h
	defw 000d5h
xy_x:
	defw 0f8d0h
	defw 0f6f0h
	defw 0e8ddh
	defw 008ddh
; B380h. The plastic explosive. An empty CC00h slot with weapon_used set
; plays song 17h. No free slot, or weapon_used clear, plays sfx_refuse.
use_plastic:
	ld ix,plastics
	ld b,008h
hunt_cc_loop:
	ld a,(ix+000h)
	or a
	jr z,hunt_cc_skip
	ld de,00010h
	add ix,de
	djnz hunt_cc_loop
	jp sfx_refuse
hunt_cc_skip:
	push bc
	call make_cc
	pop bc
	ld a,(weapon_used)
	or a
	jp z,sfx_refuse
	ld hl,plastic_placed
	ld (hl),001h
	call away_8
	jp sfx_place
; B3ADh. Places the slot from dir. A probe or a set flag returns. call_sensor returns carry when the box meets the sonar, the floor-10 box, or a beam. Otherwise sets weapon_used, stores the class as the kind, adds 80h when plastic_timer is set, and stores the cells.
make_cc:
	call even_pd
	call min_ed
	ld a,e
	cp 0b9h
	ret nc
	ld a,d
	cp 0b9h
	ret nc
	ld (ix+002h),e
	ld (ix+003h),d
	ld a,e
	add a,00ch
	ld l,a
	ld a,d
	add a,004h
	ld h,a
	ld de,00810h
	push de
	push hl
	call scan_all_0b
	pop hl
	pop de
	ret c
	call call_sensor
	ret c
	call c_0a04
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
	ld (ix+001h),000h
	call cls_ix
	ld a,(plastic_timer)
	or a
	jr z,make_cc_skip
	ld a,(ix+000h)
	add a,080h
	ld (ix+000h),a
make_cc_skip:
	ld a,(cell0)
	ld (ix+004h),a
	ld a,(cell1)
	ld (ix+005h),a
	ld (ix+006h),040h
	ret
; B41Bh. Kind is 3 when in_car is set, 2 when near_id is set, 4 when gfx_id is set, and 1 otherwise.
cls_ix:
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,cls_ix_skip
	dec b
	ld a,(near_id)
	or a
	jr nz,cls_ix_skip
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,cls_ix_skip
	ld b,001h
cls_ix_skip:
	ld (ix+000h),b
	ret
; B438h. Both coordinates are forced to at least 4.
min_ed:
	ld a,e
	cp 004h
	jr nc,min_ed_skip
	ld e,004h
min_ed_skip:
	ld a,d
	cp 004h
	ret nc
	ld d,004h
	ret
; B446h. Adds the off_e word for dir to pos_y and pos_x. A value at or above E0h becomes 2, then the low bit clears.
even_pd:
	ld a,(dir)
	dec a
	add a,a
	ld hl,off_e
	call add_hl_a
	ld a,(pos_y)
	add a,(hl)
	cp 0e0h
	jr c,even_pd_skip
	ld a,002h
even_pd_skip:
	and 0feh
	ld e,a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	cp 0e0h
	jr c,even_pd_skip2
	ld a,002h
even_pd_skip2:
	and 0feh
	ld d,a
	ret
off_e:
	defw 0fce8h
	defw 0fc00h
	defw 0f0fch
	defw 008fch
; B475h. Carry for pager 0Ah, screen 4, story_natasha_dead clear, and story_bridge_reached set.
c_0a04:
	ld a,(pager_index)
	cp 00ah
	jr nz,c_0a04_clear
	ld a,(screen_id)
	cp 004h
	jr nz,c_0a04_clear
	ld a,(story_flags+(story_natasha_dead>>3))
	rra
	jr c,c_0a04_clear
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	jr z,c_0a04_clear
	scf
	ret
c_0a04_clear:
	or a
	ret
; B494h. One plastic explosive in place. Waits while the card of a beaten Ultrabox or
; Running Man is still to be picked up, as in menu_allowed. scene_id or busy returns.
; Kind bit 7 counts byte 6 down and advances the state. Otherwise trigger B does, when
; the class matches. State 1 clears the slot and opens the cell.
plastic_tick:
	ld a,(boss_progress+1)
	inc a
	jr z,plastic_tick_skip2
	ld a,(boss_progress+10)
	inc a
	jr nz,plastic_tick_skip
	ld a,(rec_green)
	or a
	jr nz,plastic_tick_skip
	ld a,(rec_card7)
	or a
	ret z
plastic_tick_skip:
	ld a,(boss_progress+3)
	inc a
	jr nz,plastic_tick_skip2
	ld a,(rec_red)
	or a
	jr nz,plastic_tick_skip2
	ld a,(rec_card3)
	or a
	ret z
plastic_tick_skip2:
	ld a,(scene_id)
	or a
	ret nz
	ld a,(busy)
	or a
	ret nz
	ld a,(ix+000h)
	bit 7,a
	jr z,plastic_tick_skip3
	ld a,(ix+001h)
	dec a
	jr z,cls_lo_skip2
	call cls_lo
	ret nz
	dec (ix+006h)
	ret nz
	inc (ix+001h)
	ret
plastic_tick_skip3:
	ld a,(ix+001h)
	dec a
	jr z,cls_lo_skip2
	ld a,(input_edge)
	and 020h
	ret z
	call cls_lo
	ret nz
	inc (ix+001h)
	ret
; B4F3h. Same class as camo_mat_class, compared with the kind masked by 7.
cls_lo:
	ld b,003h
	ld a,(in_car)
	or a
	jr nz,cls_lo_skip
	dec b
	ld a,(near_id)
	or a
	jr nz,cls_lo_skip
	ld b,004h
	ld a,(gfx_id)
	or a
	jr nz,cls_lo_skip
	ld b,001h
cls_lo_skip:
	ld a,(ix+000h)
	and 007h
	cp b
	ret
cls_lo_skip2:
	xor a
	ld (ix+000h),a
	ld (drawn_weapon),a
	call same_c
	ld b,(ix+005h)
	ld c,(ix+004h)
	call cell_byte
	ld c,a
	ld a,(ix+002h)
	add a,004h
	ld e,a
	ld a,(ix+003h)
	add a,004h
	ld d,a
	push ix
	call hollow_wall_open
	pop ix
	ld a,(ix+002h)
	sub 004h
	jr nc,cls_lo_skip3
	xor a
cls_lo_skip3:
	cp 0b0h
	jr c,cls_lo_skip4
	ld a,0b0h
cls_lo_skip4:
	ld l,a
	ld a,(ix+003h)
	sub 004h
	jr nc,cls_lo_skip5
	xor a
cls_lo_skip5:
	cp 0b0h
	jr c,cls_lo_skip6
	ld a,0b0h
cls_lo_skip6:
	ld h,a
	ld e,(ix+004h)
	ld d,(ix+005h)
	ld c,001h
	jp place_mark_de_0b
; B563h. Returns when the cells differ. A match jumps to from_pg.
same_c:
	ld a,(cell0)
	cp (ix+004h)
	ret nz
	ld a,(cell1)
	cp (ix+005h)
	ret nz
	jp from_pg
; B574h. The mine. An empty CC80h slot with weapon_used set plays song 17h.
; No free slot, or weapon_used clear, plays sfx_refuse.
use_mine:
	ld ix,mines
	ld b,010h
hunt_80_loop:
	ld a,(ix+000h)
	or a
	jr z,hunt_80_skip
	ld de,00008h
	add ix,de
	djnz hunt_80_loop
	jp sfx_refuse
hunt_80_skip:
	call make_80
	ld a,(weapon_used)
	or a
	jp z,sfx_refuse
	push ix
	pop hl
	call draw_mine_0b
	ld hl,mine_placed
	ld (hl),001h
	jp sfx_place
; B5A2h. Places the slot from dir. Both coordinates must be below C0h. Four probes or a set flag return. call_sensor returns carry when the box meets the sonar, the floor-10 box, or a beam. The kind comes from gfx_id, then in_car, then near_id.
make_80:
	call off_66
	ld a,(ix+002h)
	cp 0c0h
	ret nc
	ld a,(ix+003h)
	cp 0c0h
	ret nc
	call min_ed
	ld a,(ix+002h)
	add a,00ch
	ld l,a
	ld a,(ix+003h)
	add a,004h
	ld h,a
	ld de,00810h
	push de
	push hl
	call scan_all_0b
	pop hl
	pop de
	ret c
	call call_sensor
	ret c
	call c_0a04
	ret c
	ld l,(ix+002h)
	ld h,(ix+003h)
	call map_blocked
	ret c
	ld a,(ix+002h)
	add a,008h
	ld l,a
	ld h,(ix+003h)
	call map_blocked
	ret c
	ld l,(ix+002h)
	ld a,(ix+003h)
	add a,008h
	ld h,a
	call map_blocked
	ret c
	ld a,(ix+002h)
	add a,008h
	ld l,a
	ld a,(ix+003h)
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
	jr nz,make_80_skip
	dec b
	ld a,(in_car)
	or a
	jr nz,make_80_skip
	dec b
	ld a,(near_id)
	or a
	jr nz,make_80_skip
	dec b
make_80_skip:
	ld (ix+000h),b
	ld (ix+001h),000h
	ld a,(cell0)
	ld (ix+004h),a
	ld a,(cell1)
	ld (ix+005h),a
	ret
; B64Bh. Adds the off_6 word for dir to pos_y and pos_x and stores bytes 2 and 3.
off_66:
	ld a,(dir)
	dec a
	add a,a
	ld hl,off_6
	call add_hl_a
	ld a,(pos_y)
	add a,(hl)
	ld (ix+002h),a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	ld (ix+003h),a
	ret
off_6:
	defw 0fce0h
	defw 0fc04h
	defw 0eff8h
	defw 008f8h
; B66Eh. State 1 returns. op_id 4 returns. Otherwise the state advances.
bump_st:
	ld a,(ix+001h)
	dec a
	ret z
	ld a,(op_id)
	cp 004h
	ret z
	inc (ix+001h)
	ret
; B67Dh. follow_mode minus 1 selects the sprite copy. The second and third entries are the same.
go_a0:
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
	jr nc,a0_0_skip
	ld b,001h
a0_0_skip:
	ld hl,follower_flip
	inc (hl)
	ld a,(hl)
	rra
	jr c,a0_0_skip2
	ld a,b
	or a
	jr z,sprites_snake_below
	jp lay_9b
a0_0_skip2:
	ld a,b
	or a
	jp z,lay_d5
	jp lay_07
; B6B0h. Orders the sprites of Snake and two followers by pos_y. With Snake above
; follower_a the two tests read follower_b's state (1-3) where the other branch
; reads its pos_y. A state is below any pos_y on the screen, so that side always takes
; lay_9b and neither sprites_order_unused_a nor sprites_order_unused_b.
sprites_two_followers:
	ld a,(pos_y)
	ld hl,follower_a+follower.pos_y
	cp (hl)
	jr nc,a0_1_skip
	ld a,(follower_b)
	cp (hl)
	jr nc,sprites_order_unused_a
	ld hl,pos_y
	cp (hl)
	jr nc,sprites_order_unused_b
	jp lay_9b
a0_1_skip:
	ld hl,follower_b+follower.pos_y
	cp (hl)
	jp c,lay_47
	ld a,(follower_a+follower.pos_y)
	cp (hl)
	jp c,upload_sprites
	jr sprites_snake_below
; B6D8h. pos_y below follower_c+follower.pos_y jumps to lay_9b. Otherwise jumps to upload_sprites.
sprites_follower_c:
	ld hl,follower_c+follower.pos_y
	ld a,(pos_y)
	cp (hl)
	jp c,lay_9b
	jp upload_sprites
sprites_order_unused_a:
	ld de,00080h
	ld bc,00480h
	ld hl,sprite_color
	call rows_da
	ld de,00020h
	ld bc,00420h
	ld hl,sprite_attr
	jp rows_at
sprites_order_unused_b:
	ld de,00040h
	ld bc,00840h
	ld hl,sprite_color
	call rows_da
	ld de,00010h
	ld bc,00810h
	ld hl,sprite_attr
	jp rows_at
sprites_snake_below:
	ld de,00200h
	ld hl,sprite_color
	call de_sat
	ld bc,00040h
	xor a
	call vram_write
	ld de,00040h
	ld bc,00740h
	call rows_da
	ld de,00080h
	ld hl,sprite_attr
	call de_attr
	ld bc,00010h
	xor a
	call vram_write
	ld de,00010h
	ld bc,00710h
	jp rows_at
; B747h. Copies color and attribute rows into the sprite tables.
lay_47:
	ld de,00080h
	ld hl,sprite_color
	call de_sat
	ld bc,00040h
	xor a
	call vram_write
	ld de,00200h
	call de_sat
	ld bc,00180h
	xor a
	call vram_write
	ld de,00040h
	call de_sat
	ld bc,00040h
	xor a
	call vram_write
	ld de,00020h
	ld hl,sprite_attr
	call de_attr
	ld bc,00010h
	xor a
	call vram_write
	ld de,00080h
	call de_attr
	ld bc,00060h
	xor a
	call vram_write
	ld de,00010h
	call de_attr
	ld bc,00010h
	xor a
	jp vram_write
; B79Bh. Copies color and attribute rows into the sprite tables.
lay_9b:
	ld de,00040h
	ld hl,sprite_color
	call de_sat
	ld bc,00040h
	xor a
	call vram_write
	ld de,00200h
	call de_sat
	ld bc,001c0h
	xor a
	call vram_write
	ld de,00010h
	ld hl,sprite_attr
	call de_attr
	ld bc,00010h
	xor a
	call vram_write
	ld de,00080h
	call de_attr
	ld bc,00070h
	xor a
	jp vram_write
; B7D5h. Copies color and attribute rows into the sprite tables.
lay_d5:
	ld de,00080h
	ld bc,00740h
	ld hl,sprite_color
	call rows_da
	ld de,00040h
	call de_sat
	ld bc,00040h
	xor a
	call vram_write
	ld de,00020h
	ld bc,00710h
	ld hl,sprite_attr
	call rows_at
	ld de,00010h
	call de_attr
	ld bc,00010h
	xor a
	jp vram_write
; B807h. Copies color and attribute rows into the sprite tables.
lay_07:
	ld de,00160h
	ld hl,sprite_color
	call de_sat
	ld bc,00160h
	xor a
	call vram_write
	ld de,00200h
	call de_sat
	ld bc,000a0h
	xor a
	call vram_write
	ld de,00058h
	ld hl,sprite_attr
	call de_attr
	ld bc,00058h
	xor a
	call vram_write
	ld de,00080h
	call de_attr
	ld bc,00028h
	xor a
	jp vram_write
; B841h. Writes B color rows, stepping the destination back by the row length.
rows_da:
	call de_sat
rows_da_loop:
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
	djnz rows_da_loop
	ret
; B856h. DE becomes the word at sat_color plus 200h minus the old DE.
de_sat:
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
rows_at:
	call de_attr
rows_at_loop:
	push bc
	ld b,000h
	xor a
	call vram_write
	ld a,e
	pop bc
	sub c
	ld e,a
	djnz rows_at_loop
	ret
; B876h. DE becomes the word at sat_attr plus 80h minus the old DE.
de_attr:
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
gas_cloud_tick_ret:
	ret
gas_cloud_go:
	ld hl,gas_cloud_on
gas_cloud_go_skip:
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
	jr nc,gas_plume_step_skip2
	inc hl
gas_plume_step_skip:
	ld a,(hl)
	cp 0c0h
	ret c
gas_plume_step_skip2:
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
	jp put_edc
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
; B9C1h. story_petro_called, which mark_petro_called sets, clears tap_code_on and CABFh. gfx_id 2Ah on screen 0 with no edge sets tap_code_on and jumps to sfx_tap_code. Any other case clears tap_code_on and jumps to stub_05 when it was set.
gate_de:
	ld a,(story_flags+(story_petro_called>>3))
	bit 7-(story_petro_called&7),a
	jr nz,set_bf_skip
	ld a,(edge_id)
	or a
	jr nz,gate_de_skip
	ld a,(gfx_id)
	cp 02ah
	jr nz,gate_de_skip
	ld a,(screen_id)
	or a
	jr nz,gate_de_skip
	ld hl,tap_code_on
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_tap_code
gate_de_skip:
	ld hl,tap_code_on
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	ld hl,0cabfh
	ld (hl),a
	jp stub_05
; B9F5h. Stores 1 at CABFh. No caller, and nothing reads the byte.
set_bf:
	ld hl,0cabfh
	ld (hl),001h
	ret
set_bf_skip:
	xor a
	ld (tap_code_on),a
	ld (0cabfh),a
	ret
; BA03h. HL enters at probe_tiles. act_span returns clear. act_crouch
; runs pg_rng and then off_path. The box runs pg_rng and pg6_rng, then
; off_path. The bucket runs pg6_rng, then off_path. Any other state
; returns clear, so a standing walk is not tested. Carry blocks the step.
scan_ed:
	ld hl,probe_tiles
	ld a,(player_state)
	cp act_crouch
	jr z,scan_ed_skip2
	cp act_span
	jr z,scan_ed_clear
	ld a,(pager_index)
	cp zone_zanzibar_b2
	jr nz,scan_ed_skip
	ld a,(screen_id)
	cp 010h
	jr z,scan_ed_clear
scan_ed_skip:
	ld a,(equipped_item)
	cp equip_box
	jr z,scan_ed_skip3
	cp equip_bucket
	jr z,scan_ed_skip4
scan_ed_clear:
	or a
	ret
scan_ed_skip2:
	call rng_3
	ret c
	jr pg_rng_skip9
scan_ed_skip3:
	call rng_3
	ret c
	call pg6_w
	ret c
	jr pg_rng_skip9
scan_ed_skip4:
	call pg6_w
	ret c
	jr pg_rng_skip9
; BA42h. Calls pg_rng and keeps HL.
rng_3:
	push hl
	call pg_rng
	pop hl
	ret
; BA48h. Three bytes at HL. Carry when one sits in the range for pager 1, 6, 7, or 0Ah.
; Pager 7 carries on 96h-97h or 9Ch-A1h. scan_ed runs this before off_path
; for a crouch or the box, so those doorway cells block both. The bucket skips it.
pg_rng:
	ld a,(pager_index)
	cp 001h
	jr z,pg_rng_skip
	cp 006h
	jr z,pg_rng_skip3
	cp zone_zanzibar_rear
	jr z,pg_rng_skip5
	cp 00ah
	jr z,pg_rng_skip7
	or a
	ret
pg_rng_skip:
	ld b,003h
pg_rng_loop:
	ld a,(hl)
	cp 02ch
	jr c,pg_rng_skip2
	cp 032h
	ret c
pg_rng_skip2:
	inc hl
	djnz pg_rng_loop
	or a
	ret
pg_rng_skip3:
	ld b,003h
pg_rng_loop2:
	ld a,(hl)
	cp 012h
	jr c,pg_rng_skip4
	cp 014h
	ret c
pg_rng_skip4:
	inc hl
	djnz pg_rng_loop2
	or a
	ret
pg_rng_skip5:
	ld b,003h
pg_rng_loop3:
	ld a,(hl)
	cp 096h
	jr c,pg_rng_skip6
	cp 098h
	ret c
	cp 09ch
	jr c,pg_rng_skip6
	cp 0a2h
	ret c
pg_rng_skip6:
	inc hl
	djnz pg_rng_loop3
	or a
	ret
pg_rng_skip7:
	ld b,003h
pg_rng_loop4:
	ld a,(hl)
	cp 098h
	jr c,pg_rng_skip8
	cp 0a0h
	ret c
pg_rng_skip8:
	inc hl
	djnz pg_rng_loop4
	or a
	ret
pg_rng_skip9:
	push hl
	call off_path
	pop hl
	ret
; BAA6h. Zanzibar rear, gfx_id 0, screens 02h-04h, 08h, and 09h.
; Three tiles at HL. Carry when one is off the path, and the step stops.
; On the path: 04h-05h, 10h-16h, 20h-2Fh except 2Ah, 37h-42h, and 4Bh up.
; 00h, 01h-03h, 06h-0Fh, 17h-1Fh, 2Ah, 30h-36h, and 43h-4Ah are off it.
off_path:
	ld a,(pager_index)
	cp zone_zanzibar_rear
	jr nz,off_path_clear
	ld a,(gfx_id)
	or a
	jr nz,off_path_clear
	ld a,(screen_id)
	cp 002h
	jr c,off_path_clear
	cp 005h
	jr c,off_path_skip
	cp 008h
	jr z,off_path_skip
	cp 009h
	jr z,off_path_skip
off_path_clear:
	or a
	ret
off_path_skip:
	ld b,003h
off_path_loop:
	ld a,(hl)
	or a
	jr z,off_path_carry
	cp 004h
	ret c
	cp 006h
	jr c,off_path_skip2
	cp 010h
	ret c
	cp 017h
	jr c,off_path_skip2
	cp 020h
	ret c
	cp 02ah
	jr z,off_path_carry
	cp 030h
	jr c,off_path_skip2
	cp 037h
	jr c,off_path_carry
	cp 043h
	jr c,off_path_skip2
	cp 04bh
	ret c
off_path_skip2:
	inc hl
	djnz off_path_loop
	or a
	ret
off_path_carry:
	scf
	ret
; BAF9h. Calls pg6_rng and keeps HL.
pg6_w:
	push hl
	call pg6_rng
	pop hl
	ret
; BAFFh. Pager 6 only. Carry when one of three bytes is in 90h..B3h or B8h..DBh.
pg6_rng:
	ld a,(pager_index)
	cp 006h
	jr z,pg6_rng_skip
	or a
	ret
pg6_rng_skip:
	ld b,003h
pg6_rng_loop:
	ld a,(hl)
	cp 090h
	jr c,pg6_rng_skip2
	cp 0b4h
	ret c
	cp 0b8h
	jr c,pg6_rng_skip2
	cp 0dch
	ret c
pg6_rng_skip2:
	inc hl
	djnz pg6_rng_loop
	or a
	ret
; BB1Eh. tape_on clear returns. tape_step of 1 stores 1 at anthem_hold and jumps to 6C33h, then to 6C9Bh or 6ABFh from tape_uses. tape_step of 2 returns. Any other value calls stub_01 and increments tape_step.
step_f1:
	ld hl,tape_on
	ld a,(hl)
	or a
	ret z
	inc hl
	ld a,(hl)
	dec a
	jr z,inc_f2_skip
	dec a
	ret z
	call stub_01
; BB2Eh. Increments tape_step.
inc_f2:
	ld hl,tape_step
	inc (hl)
	ret
inc_f2_skip:
	call inc_f2
	ld hl,anthem_hold
	ld (hl),001h
	call stub_46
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
	jr nz,brooch_tick_skip4
	ld a,(brooch_frame)
	cp 002h
	jr z,brooch_tick_loop
	ld hl,(brooch_wait)
	ld a,h
	or l
	jr z,brooch_tick_skip
	ld a,(busy)
	or a
	ret nz
	dec hl
	ld (brooch_wait),hl
	ret
brooch_tick_loop:
	ld hl,story_flags+(story_brooch_cold>>3)
	ld a,(hl)
	and 0f3h                ; not brooch_cold, brooch_hot
	ld (hl),a
	ret
brooch_tick_skip:
	call brooch_tick_loop
	ld hl,brooch_step_wait
	dec (hl)
	ret nz
	ld (hl),008h
brooch_tick_skip2:
	ld hl,brooch_frame
	ld a,(hl)
	cp 002h
	ld b,0ffh
	jr nc,brooch_tick_skip3
	ld b,001h
brooch_tick_skip3:
	add a,b
	ld (hl),a
	jr brooch_tick_skip7
brooch_tick_skip4:
	ld bc,000ffh                 ; freezer: step down toward 0
	ld a,(climate)
	dec a
	jr z,brooch_tick_skip5
	ld bc,brooch_hot*100h+001h    ; sauna: step up toward brooch_hot
brooch_tick_skip5:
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
	jr nz,brooch_tick_skip7
	ld hl,story_flags+(story_brooch_hot>>3)
	or a
	jr z,brooch_tick_skip6
	set 7-(story_brooch_hot&7),(hl)
	ld hl,00400h
	ld (brooch_wait),hl
	jr brooch_tick_skip7
brooch_tick_skip6:
	set 7-(story_brooch_cold&7),(hl)
	ld hl,08000h
	ld (brooch_wait),hl
brooch_tick_skip7:
	ld a,(equipped_item)
	cp 010h
	ret nz
	call hud_equip_blank_0b
	ld a,(brooch_frame)
	ld hl,xy_89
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
; Same five sources as icon_10_table, in the same order.
xy_89:
	defw 010a0h
	defw 0f090h
	defw 0e090h
	defw 0f090h
	defb 0a0h,000h                  ; frame 4, the sauna key at (00h, A0h)
; BBF5h. HL is D8A4h. Jumps to 8F0Eh.
hud_equip_blank_0b:
	ld hl,0d8a4h
	jp hud_slot_blank_0b
; BBFBh. Stores 1, 0, and 6 at owl_egg_state and sets story_has_owl_egg.
arm_90:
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
go_90:
	ld a,(owl_egg_state)
	or a
	ret z
	dec a
	call dispatch_a
	defw w90_0
	defw w90_1
	defw w90_2
	defw w90_3
	defw w90_4
; BC1Fh. Counts owl_egg_wait down from 0300h, then copies a 10h square from C090h and advances owl_egg_state.
w90_0:
	call dec_91
	ret nz
	ld de,00300h
	call set_91
	ld hl,0c090h
	call blit_91
; BC2Fh. Increments owl_egg_state.
inc_90:
	ld hl,owl_egg_state
	inc (hl)
	ret
; BC34h. Counts owl_egg_wait down from 0080h, then copies a 10h square from D090h and advances owl_egg_state.
w90_1:
	call dec_91
	ret nz
	ld de,00080h
	call set_91
	ld hl,0d090h
	call blit_91
	jr inc_90
; BC46h. Counts owl_egg_wait down from 0020h, copies a 10h square from B0A0h, sets story_owl_hatched, clears story_owl_egg_whole, and advances owl_egg_state.
w90_2:
	call dec_91
	ret nz
	ld de,00020h
	call set_91
	ld hl,0b0a0h
	call blit_91
	ld hl,story_flags+(story_owl_hatched>>3)
	set 7-(story_owl_hatched&7),(hl)
	ld hl,story_flags+(story_owl_egg_whole>>3)
	res 7-(story_owl_egg_whole&7),(hl)
	jr inc_90
; BC62h. Counts owl_egg_wait down from 0010h and copies a 10h square from C0A0h. The owl egg sets story_owl_hooted, clears story_owl_silent, arms noise_wait, and plays sfx_owl.
w90_3:
	call dec_91
	ret nz
	ld de,00010h
	call set_91
	ld hl,0c0a0h
	call blit_91
	call inc_90
	ld a,(equipped_item)
	cp 00fh
	ret nz
	ld hl,story_flags+(story_owl_hooted>>3)
	set 7-(story_owl_hooted&7),(hl)
	ld hl,story_flags+(story_owl_silent>>3)
	res 7-(story_owl_silent&7),(hl)
	call phase_low_0b
	jp sfx_owl
; BC8Bh. Counts owl_egg_wait down from 0100h, copies a 10h square from B0A0h, and steps owl_egg_state back.
w90_4:
	call dec_91
	ret nz
	ld de,00100h
	call set_91
	ld hl,0b0a0h
	call blit_91
	ld hl,owl_egg_state
	dec (hl)
	ret
; BCA0h. Counts the word at owl_egg_wait down. Returns Z when it reaches 0.
dec_91:
	ld hl,(owl_egg_wait)
	dec hl
	ld (owl_egg_wait),hl
	ld a,l
	or h
	ret
; BCAAh. Stores DE at owl_egg_wait.
set_91:
	ld hl,owl_egg_wait
	ld (hl),e
	inc hl
	ld (hl),d
	ret
; BCB1h. Returns unless the owl egg is equipped. Calls hud_slot_blank_0b for D8A4h, then copies a 10h square from HL onto D8A4h.
blit_91:
	ld a,(equipped_item)
	cp 00fh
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
; BCD1h. player_state 6 returns. equipped_item must be 1. Handler 14h or act_death and above hides the sprite. free_6 not set returns. Handlers 2 and 0Bh blank four sprite bytes. Otherwise a set wind_dir and smoke_pose of at least 2 draw the sprite.
id_one:
	ld a,(player_state)
	cp 006h
	ret z
	ld a,(equipped_item)
	dec a
	ret nz
	ld a,(player_state)
	cp 014h
	jr z,hid_e0
	cp act_death
	jr nc,hid_e0
	call free_6
	ret nc
	ld a,(player_state)
	cp 002h
	jr z,hid_4
	cp 00bh
	jr z,hid_4
	ld a,(wind_dir)
	or a
	ret z
	ld a,(smoke_pose)
	cp 002h
	jr c,hid_4
	call hmmm_61
	call put_61
	ld hl,sprite_color+040h
	ld de,sprite_color+041h
	ld (hl),007h
	ld bc,0000fh
	ldir
	ret
hid_e0:
	ld a,0e0h
	ld (sprite_attr+010h),a
	ret
hid_4:
	ld a,(player_state)
	cp 006h
	ret z
	ld hl,sprite_attr+010h
	ld de,sprite_attr+011h
	ld (hl),0e0h
	ldi
	ldi
	ldi
	ret
; BD31h. Carry when moved is set and all six shots kinds are clear.
free_6:
	ld a,(moved)
	or a
	ret z
	ld hl,shots
	ld de,00010h
	ld b,006h
free_6_loop:
	ld a,(hl)
	or a
	ret nz
	add hl,de
	djnz free_6_loop
	scf
	ret
; BD46h. Copies a 40h by 1 strip. org_61 chooses the source.
hmmm_61:
	call org_61
	ld de,040f1h
	ld bc,04001h
	ld a,007h
	jp hmmm
; BD54h. HL is the source. wind_dir picks the low byte and bit 0 of that id picks the high byte. smoke_pose of 3 adds 40h.
org_61:
	ld l,0c4h
	ld a,(wind_dir)
	cp 003h
	jr c,org_61_skip
	inc l
org_61_skip:
	ld h,000h
	rra
	jr c,org_61_skip2
	ld h,080h
org_61_skip2:
	ld a,(smoke_pose)
	cp 003h
	ret nz
	ld a,h
	add a,040h
	ld h,a
	ret
; BD70h. dir and wind_dir pick a pair from off_d. The pair is added to pos_y, pose_dy, and pos_x and stored as a sprite at DC10h, pattern 14h.
put_61:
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
	ld hl,off_d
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
off_d:
	defb 0d8h,0f8h,0e3h,0f8h,0dfh,0f3h,0deh,003h
	defb 0ddh,0f8h,0e8h,0fch,0e1h,0f2h,0e2h,001h
	defb 0dah,0f7h,0e6h,0f9h,0dfh,0f1h,0e0h,0feh
	defb 0dah,002h,0e5h,000h,0dfh,0f7h,0dfh,005h
; BDBDh. C is the kind. Clears a matching CC00h slot, CC80h slot, and the camo_mat kind.
clr_c:
	push ix
	call clr_cc
	call clr_80
	call camo_mat_clear
	pop ix
	ret
; BDCBh. Clears a CC00h kind whose low 7 bits equal C.
clr_cc:
	ld ix,plastics
	ld b,008h
clr_cc_loop:
	ld a,(ix+000h)
	and 07fh
	jr z,clr_cc_skip
	cp c
	jr nz,clr_cc_skip
	ld (ix+000h),000h
clr_cc_skip:
	ld de,00010h
	add ix,de
	djnz clr_cc_loop
	ret
; BDE7h. Clears a CC80h kind whose low 7 bits equal C.
clr_80:
	ld ix,mines
	ld b,010h
clr_80_loop:
	ld a,(ix+000h)
	and 07fh
	jr z,clr_80_skip
	cp c
	jr nz,clr_80_skip
	ld (ix+000h),000h
clr_80_skip:
	ld de,00008h
	add ix,de
	djnz clr_80_loop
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
; BE0Fh. heli_shot_wait counts down and reloads 2. heli_shot_step of 17h clears heli_shot_on. Otherwise the next heli_shot_path word is stored at heli_shot_y, heli_shot_on is set, and it jumps to 6C2Bh.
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
	jp stub_43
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
spr_78:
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
	jr z,spr_78_skip
	ld c,0f4h
spr_78_skip:
	ld (hl),c
	ld hl,sprite_color+040h
	ld bc,0000fh
	ld a,007h
	jp fill_with
; BE94h. Fills 10h sprite bytes at DC10h with E0h.
hide_10:
	ld hl,sprite_attr+010h
	ld de,sprite_attr+011h
	ld (hl),0e0h
hide_10_skip:
	ld bc,0000fh
	ldir
	ret
; BEA2h. opening_on clear returns. radar_pointer_on clear hides the sprite. Otherwise blanks it, places the tick pattern, and fills 20h color bytes with 7.
spr_97:
	ld a,(opening_on)
	or a
	ret z
	ld a,(radar_pointer_on)
	or a
	jr z,hide_10
	ld hl,sprite_attr+010h
spr_97_skip:
	ld de,sprite_attr+011h
	ld (hl),0e0h
	ld bc,0000fh
	ldir
	call tick_pat
	ld hl,sprite_color+040h
	ld de,sprite_color+041h
	ld (hl),007h
	ld bc,0001fh
	ldir
	ret
; BECBh. tick shifted right, masked to 7, selects the sprite pattern.
tick_pat:
	ld a,(tick)
	rra
	and 007h
	call dispatch_a
	defw pat_18
	defw pat_e0
	defw pat_18
	defw pat_e0
pat_w4:
	defw pat_20
	defw pat_e0
	defw pat_20
	defw pat_e0
; BEE4h. Places a 20h sprite from C810h and sets the color base to D8h.
pat_20:
	ld hl,sprite_attr+010h
	ld c,020h
	ld de,0c810h
	call put_sprite
	ld d,0d8h
	jp put_edc
; BEF4h. Places an 18h sprite from C42Eh and sets the color base to D4h.
pat_18:
	ld hl,sprite_attr+010h
	ld c,018h
	ld de,0c42eh
	call put_sprite
	ld d,0d4h
	jp put_edc
; BF04h. Fills 8 sprite bytes at DC10h with E0h.
pat_e0:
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
	jr c,glider_clip_skip2
glider_clip_skip:
	cp 0d0h
	jr nc,glider_clip_skip2
	ld hl,sprite_attr+010h
	ld bc,00037h
	ld a,0e0h
	jp fill_with
glider_clip_skip2:
	call glider_colors
	jr glider_clip_rows
; BF78h. The colors: six pairs for the glider, one for Snake.
glider_colors:
	ld de,sprite_color+041h
	ld hl,sprite_color+040h
	ld bc,0060ch
	ld a,043h
	call fill_ca
	ld bc,00103h
	ld a,04eh
; BF8Bh. B rows. Each row is C for 10h bytes, then A for 10h bytes.
fill_ca:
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
	djnz fill_ca
	ret
; Hides the rows that are past the bottom edge, from Y 90h on.
glider_clip_rows:
	ld a,(glider_y)
	cp 090h
	ret c
	cp 0a0h
	jr c,glider_clip_rows_skip2
	cp 0b0h
	jr c,glider_clip_rows_skip
	cp 0c0h
	ret nc
	ld hl,sprite_color+080h
	ld bc,0009fh
	call fill_byte
	ld hl,sprite_color+040h
	ld c,004h
	jr glider_clip_rows_skip3
glider_clip_rows_skip:
	ld hl,sprite_color+0100h
	ld bc,0001fh
	call fill_byte
	ld hl,sprite_color+080h
	ld c,008h
	jr glider_clip_rows_skip3
glider_clip_rows_skip2:
	ld hl,sprite_color+0100h
	ld c,002h
glider_clip_rows_skip3:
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
band_d2_loop2:
	ld (hl),000h
	inc hl
	djnz band_d2_loop2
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

