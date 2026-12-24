; Bank 08 at A000h. page_a000_08 maps this window.

; A000h. Increments desert_guard_tick and dispatches the actor state.
desert_guard_run:
	ld hl,desert_guard_tick
	inc (hl)
	ld a,(ix+001h)
	call dispatch_a
	defw st00_start,st01_unpack,st02_below_y,st03_blink,st04_gate,st05_advance,st06_probe,st07_back
	defw bank_04_05.tick_w_far, bank_04_05.kept_wait, st0a_arm, st03_blink, st0c_restore, st0d_clear
; A026h. Clears desert_guard_tick, calls 08E37h with A of 1, and advances the state.
st00_start:
	xor a
	ld (desert_guard_tick),a
	inc a
	call bank_04_05.anim_ph_08
st_advance:
	inc (ix+001h)
	ret
; A032h. Sets byte 0Ch to 1, calls 081C5h, and advances the state.
st01_unpack:
	ld (ix+00ch),001h
	call bank_04_05.unpack_2e
	jp st_advance
; A03Ch. Byte 3 below 70h takes the 09022h path.
st02_below_y:
	ld a,(ix+003h)
	cp 070h
	jp c,st_to_9022
; A044h. Sets byte 0Dh to 4 and byte 0Eh to 30h, then advances the state.
st0a_arm:
	ld (ix+00dh),004h
	ld (ix+00eh),030h
	xor a
	ld (ix+00ch),a
	ld (ix+00fh),a
	jr st_advance
; A055h. Screen 9 sets D509h when byte 3 is under the phase limit.
st04_gate:
	ld a,(phase)
	and a
	ld b,02ch
	jr z,st04_check_y
	ld b,030h
; On Zanzibar 4F screen 9 he opens the door he goes back to.
st04_check_y:
	ld a,(ix+007h)
	rla
	jr nc,st_to_9022
	ld a,(ix+003h)
	cp b
	jr nc,st_to_9022
	ld a,(screen_id)
	cp 009h
	jr nz,st_advance
	ld a,001h
	ld (doors+door.open_now),a
	jr st_advance
st_to_9022:
	ld b,006h
	jp bank_04_05.fr_inc
; A07Eh. Sets the state to 4 and calls 08E37h with A of 0.
st07_back:
	ld (ix+001h),004h
	xor a
	jp bank_04_05.anim_ph_08
; A086h. Counts byte 0Eh down and reloads byte 0Dh from four bytes.
st03_blink:
	dec (ix+00eh)
	jr z,st03_end
	ld a,(ix+00eh)
	and 007h
	ret nz
	ld a,(ix+00fh)
	inc a
	and 003h
	ld (ix+00fh),a
	ld hl,blink_frames
	call add_hl_a
	ld a,(hl)
	ld (ix+00dh),a
	ret
st03_end:
	xor a
	call bank_04_05.anim_ph_08
; A0A9h. Jumps to the state advance.
st05_advance:
	jp st_advance
blink_frames:
	defb 004h,005h,004h,006h
; A0B0h. Calls 08273h and 080F3h, then sets the state to 0Dh.
st06_probe:
	defb 0cdh,073h,082h
	call bank_04_05.bank_ba17
	ld (ix+001h),00dh
	ret
; A0BBh. Clears guards_here, stores 20h at spawn_delay, and jumps to 0834Ch.
st0d_clear:
	xor a
	ld (guards_here),a
	ld a,020h
	ld (spawn_delay),a
	jp bank_04_05.drop_13
; A0C7h. Calls 08E37h with byte 1Eh and restores the saved bytes.
st0c_restore:
	ld a,(ix+01eh)
	call bank_04_05.anim_ph_08
	ld a,(ix+024h)
	ld (ix+003h),a
	ld a,(ix+025h)
	ld (ix+005h),a
	ld a,(ix+021h)
	ld (ix+001h),a
	ld a,(ix+023h)
	ld (ix+00ch),a
	ret
; A0E6h. Flips vram_page around the screen check, then restores it.
page_flip_check:
	ld hl,story_flags+(story_in_dark>>3)
	res 7-(story_in_dark&7),(hl)
	ld hl,vram_page
	ld a,(hl)
	push af
	push hl
	xor 001h
	ld (hl),a
	call screen_gate
	pop hl
	pop af
	ld (hl),a
	ret
; A0FBh. Pager 3 or 4 selects one hidden-room byte at dark_3f_00 through dark_4f_0e.
; A set byte wipes the playfield. Night vision uses colors_bccf and leaves
; the map. 4F screen 05 is dark_4f_05, and that wipe is left as it is.
; Screen 0Eh then blits the 8 by 8 at (10h, 48h).
screen_gate:
	ld a,(screen_id)
	ld b,a
	ld a,(pager_index)
	cp 003h
	jr z,screen_gate_p3
	cp 004h
	ret nz
	ld a,b
	ld hl,dark_4f_05
	cp 005h
	jr z,screen_gate_test
	inc hl
	cp 00eh
	jr z,screen_gate_test
	cp 013h
	ret nz
	jr screen_gate_test
screen_gate_p3:
	ld hl,dark_room_0c
	ld a,(gfx_id)
	cp 00ch
	jr z,screen_gate_test
	and a
	ret nz
	ld a,b
	ld hl,dark_3f_00
	and a
	jr z,screen_gate_test
	cp 005h
	jr z,screen_gate_test
	cp 010h
	ret nz
	inc hl
screen_gate_test:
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
	jr nz,screen_gate_draw
	jp colors_bccf
screen_gate_draw:
	ld a,(vram_page)
	push bc
	call clear_c0
	pop bc
	ld hl,story_flags+(story_in_dark>>3)
	set 7-(story_in_dark&7),(hl)
	ld a,b
	and a
	jr nz,screen_gate_alt
	ld a,(gfx_id)
	cp 00ch
	ld de,08828h
	jr z,screen_gate_blit
	ld a,(screen_id)
	and a
	ld de,04888h
	jr z,screen_gate_blit
	cp 010h
	ld d,0a8h
	ret nz
screen_gate_blit:
	ld a,053h
	jp blit8_page
screen_gate_alt:
	ld a,(screen_id)
	cp 00eh
	ld de,01048h
	jr z,screen_gate_blit
	ret                            ; 4F screens 05 and 13 stay black
; A187h. Clears story_in_dark, then blanks the display, redraws, and shows it again.
screen_reshow:
	ld hl,story_flags+(story_in_dark>>3)
	res 7-(story_in_dark&7),(hl)
	call save_map
	call display_off
	call redraw_0408
	call display_on
	call reload_08
	call wait_1000
	call display_off
	call wait_1000
	call display_on
	call wait_1000
	call display_off
	call wait_1000
	call display_on
	ld a,(pager_index)
	cp 004h
	ret nz
	ld a,(cell1)
	cp 009h
	ret nz
	ld a,(phase)
	and a
	ret nz
	call bank_04_05.scan_ce_far
	ret nc
	jp bank_04_05.raise_alert_far
; A1CBh. Counts BC down from 1000h.
wait_1000:
	ld bc,01000h
wait_1000_loop:
	push bc
	pop bc
	dec bc
	ld a,b
	or c
	jr nz,wait_1000_loop
	ret
; A1D6h. kind_guard_still. State 8 jumps to bank_04_05.tick_w_far. Kind bit 7 returns.
; Any phase other than phase_alert returns, so he stands. phase_alert
; calls blocked_hl and returns through bank 0B. mark_lo turns him into
; kind_guard when he shares the player's cell.
hook_state8:
	ld a,(ix+001h)
	sub 008h
	jp z,bank_04_05.tick_w_far
	jp z,bank_04_05.kept_wait
	ld a,(ix+000h)
	rla
	ret c
	ld a,(phase)
	cp phase_alert
	ret nz
	ld c,(ix+001h)
	jp bank_04_05.state_go
; A1F2h. State 8 jumps to 08ECDh. State 9 jumps to 08ED9h.
step_b_run:
	ld a,(ix+001h)
	cp 008h
	jp z,bank_04_05.tick_w_far
	cp 009h
	jp z,bank_04_05.kept_wait
	call dispatch_a
	defw b00_init,b01_gate,b02_wait,b03_wait,b04_save,b05_restore
; A20Eh. Calls 08E37h with 3, clears byte 0Fh and beret_trail_left, and sets byte 2Ch.
b00_init:
	ld a,003h
	call bank_04_05.anim_ph_08
	xor a
	ld (ix+00fh),a
	ld (beret_trail_left),a
	inc a
	ld (ix+02ch),a
	call expand_77ef
b_advance:
	inc (ix+001h)
	ret
; A225h. Calls 08100h. Z, or beret_trail_left set, continues into the position check.
b01_gate:
	call bank_04_05.actor_cell
	jr z,b01_probe
	ld a,(beret_trail_left)
	and a
	jr z,b01_clear_d300
b01_probe:
	call bank_04_05.pace_fr
	call b_tick_19
	ld c,(ix+003h)
	ld b,(ix+005h)
	ld a,(ix+00dh)
	add a,a
	and 00ch
	ld hl,probe_off_tab
	call add_hl_a
	call probe_cell_08
	jr c,b01_blocked
	call probe_cell_08
	jr c,b01_blocked
	ld a,(ix+02bh)
	and a
	jr z,b01_hit
	call edge_check
	jr nc,b01_blocked
b01_hit:
	call bank_04_05.bank_b88f
	ret c
	ld a,(ix+00dh)
	rrca
	and 003h
	inc a
	ld (beret_trail_edge),a
	ld a,(ix+019h)
	cp 005h
	ld a,02dh
	jr nz,b01_set_trail
	ld a,001h
b01_set_trail:
	ld (beret_trail_left),a
	jp expand_77ef
b01_clear_d300:
	xor a
	ld (beam_actors),a
	ret
b01_blocked:
	ld a,(ix+019h)
	cp 005h
	jp nc,b03_next_seq
	ld a,(ix+02ch)
	and a
	jp nz,b03_next_seq
	ld (ix+00ch),000h
	jp b02_reload
; A297h. Sets the low bits of byte 3 to 0Ah and of byte 5 to 8.
snap_to_cell:
	ld a,(ix+003h)
	and 0f8h
	or 00ah
	ld (ix+003h),a
	ld a,(ix+005h)
	and 0f8h
	or 008h
	ld (ix+005h),a
	ret
; A2ACh. Sets use_map_copy, adds the word at HL to BC, calls 07F3Dh, and clears use_map_copy.
probe_cell_08:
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
; A2C7h. Returns unless byte 19h is 4.
b_tick_19:
	ld a,(ix+019h)
	cp 004h
	ret nz
	ld a,(tick)
	rra
	ret nc
	jp stub_51
; A2D5h. The position bytes pick a compare. The index is one-based.
edge_check:
	ld d,(ix+005h)
	ld e,(ix+003h)
	dec a
	call dispatch_a
	defw edge_x_a4,edge_y_5c,edge_x_84,edge_x_44,edge_y_8c,edge_y_44
; A2EBh. Returns the flags of D compared with A4h.
edge_x_a4:
	ld a,d
	cp 0a4h
	ret
; A2EFh. Carry when E is at least 5Ch.
edge_y_5c:
	ld a,e
	cp 05ch
	ccf
	ret
; A2F4h. Returns the flags of D compared with 84h.
edge_x_84:
	ld a,d
	cp 084h
	ret
; A2F8h. Returns the flags of D compared with 44h.
edge_x_44:
	ld a,d
	cp 044h
	ret
; A2FCh. Returns the flags of E compared with 8Ch.
edge_y_8c:
	ld a,e
	cp 08ch
	ret
; A300h. Carry when E is at least 44h.
edge_y_44:
	ld a,e
	cp 044h
	ccf
	ret
probe_off_tab:
	defb 0f4h,0fch,0f4h,003h,004h,0fch,004h,003h,0fah,0f8h,003h,0f8h,0fah,007h,003h,007h
; A315h. Counts byte 0Eh down. At 0, when byte 19h is below 5, it snaps bytes 3 and 5.
b02_wait:
	dec (ix+00eh)
	ret nz
	ld a,(ix+019h)
	cp 005h
	jp nc,b03_next_seq
	call rotate_dir
	ld a,(ix+003h)
	or 00ch
	and 0fch
	ld (ix+003h),a
	ld a,(ix+005h)
	or 008h
	and 0f8h
	ld (ix+005h),a
	call bank_04_05.actor_cell
	call z,stub_50
b02_reload:
	ld (ix+00eh),010h
	jp b_advance
; A345h. Rotates byte 0Dh and returns its carry.
rotate_dir:
	ld a,(ix+00dh)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+00dh),a
	ret
; A351h. Counts byte 0Eh down, then snaps byte 3 and sets the state to 1.
b03_wait:
	dec (ix+00eh)
	ret nz
b03_next_seq:
	call snap_to_cell
	ld (ix+001h),001h
	ld b,(ix+00fh)
	inc (ix+00fh)
	ld a,(ix+00fh)
	cp 034h
	jr c,b03_seq_lookup
	ld (ix+00fh),032h
b03_seq_lookup:
	ld a,b
	ld hl,aim_tab
	call add_hl_a
	ld a,(hl)
	rlca
	rlca
	rlca
	ld b,a
	and 007h
	ld (ix+02bh),a
	ld a,b
	rlca
	ld b,a
	and 001h
	ld (ix+02ch),a
	ld a,(ix+019h)
	cp 005h
	jr z,b03_set_dir
	ld a,b
	rlca
	ld a,004h
	jr c,b03_set_19
	xor a
b03_set_19:
	ld (ix+019h),a
b03_set_dir:
	ld a,(hl)
	and 003h
	jp bank_04_05.anim_ph_08
aim_tab:
	defb 010h,003h,001h,003h,010h,002h,010h,033h,000h,002h,000h,002h,001h,012h,050h,002h
	defb 000h,002h,001h,013h,001h,003h,011h,063h,011h,012h,010h,002h,001h,083h,0a1h,013h
	defb 000h,003h,009h,003h,008h,002h,010h,012h,000h,012h,011h,002h,000h,003h,010h,002h
	defb 0c8h,010h,013h,012h
; A3D1h. Copies byte 0Ch to byte 23h, clears byte 0Ch, sets byte 0Eh to 20h, and advances the state.
b04_save:
	call rotate_dir
	ld a,(ix+00ch)
	ld (ix+023h),a
	ld (ix+00ch),000h
	ld (ix+00eh),020h
	jp b_advance
; A3E5h. Counts byte 0Eh down, then copies byte 23h to byte 0Ch.
b05_restore:
	dec (ix+00eh)
	ret nz
	ld a,(ix+023h)
	ld (ix+00ch),a
	ld a,(ix+021h)
	ld (ix+001h),a
	call rotate_dir
	ld a,(ix+00dh)
	rrca
	and 003h
	jp bank_04_05.anim_ph_08
; A401h. Dispatches the actor state.
step_c_run:
	ld a,(ix+001h)
	call dispatch_a
	defw c0_init,c1_aim,c2_walk,c3_launch,c4_aim_vel,c5_fly
; A413h. Clears pigeon_held and the countdown bytes, then calls rand_2_to_5.
c0_init:
	xor a
	ld (pigeon_held),a
	ld (ix+00eh),a
	ld (ix+00fh),a
	ld (ix+00ch),a
	ld (ix+00dh),a
	ld (ix+022h),a
	ld (ix+018h),a
	ld (ix+025h),a
	ld (ix+027h),a
	call rand_2_to_5
	ld a,(ix+000h)
	cp 017h
	jr nz,c0_cell
	ld (ix+025h),020h
	ld (ix+027h),010h
c0_cell:
	call cell_target
c_advance:
	inc (ix+001h)
	ret
; A448h. Calls 08100h, then compares pos_x with byte 5.
aim_range_y:
	call bank_04_05.actor_cell
	jr nz,aim_out
	ld a,(pos_x)
	sub (ix+005h)
	jr nc,aim_abs_x
	neg
aim_abs_x:
	cp b
	ret nc
	ld a,010h
	add a,b
	ld b,a
	ld a,(pos_y)
	sub (ix+003h)
	jr nc,aim_abs_y
	neg
aim_abs_y:
	cp b
	ret
aim_out:
	or a
	ret
; A46Bh. Kind 17h takes its own countdown.
c1_aim:
	ld a,(ix+000h)
	cp 017h
	jr z,c1_walk
	ld a,(ix+00eh)
	cp 020h
	jr nz,c1_walk
	ld b,030h
	call aim_range_y
	jr c,c1_walk
	dec (ix+029h)
	jr nz,c1_walk
	ld a,(pigeon_held)
	and a
	ret nz
	ld hl,0ce41h
	inc (hl)
	ld a,020h
	ld (ix+023h),a
	ld (0ce63h),a
	jp c_advance
c1_walk:
	ld a,(tick)
	ld b,a
	ld a,(ix+000h)
	cp 017h
	jr z,c1_path
	call wide_dir
	ld a,(ix+001h)
	dec a
	ld c,004h
	jr z,c1_dir_mask
	ld c,002h
c1_dir_mask:
	ld a,b
	and c
	jr nz,c1_path
	call bank_04_05.flip_fr
	ld a,(screen_id)
	and a
	call nz,probe_step
c1_path:
	rr b
	ret c
	ld a,(ix+00eh)
	ld hl,curve_bf7d
	call add_hl_a
	ld a,(hl)
	srl a
	ld b,a
	ld a,(ix+00fh)
	and 003h
	ld c,a
	cp 002h
	ld a,b
	jr nc,c1_neg_x
	neg
c1_neg_x:
	add a,(ix+012h)
	ld (ix+003h),a
	ld hl,curve_bf7d
	ld a,03fh
	sub (ix+00eh)
	call add_hl_a
	ld a,(hl)
	srl a
	ld b,a
	ld a,c
	dec a
	cp 002h
	ld a,b
	jr c,c1_neg_y
	neg
c1_neg_y:
	add a,(ix+013h)
	ld (ix+005h),a
	ld a,c
	rra
	jr c,c1_back
	inc (ix+00eh)
	ld a,(ix+00eh)
	cp 03fh
	jr c,c1_cell
	jr c1_wrap
c1_back:
	dec (ix+00eh)
	jr nz,c1_cell
c1_wrap:
	inc (ix+00fh)
c1_cell:
	call bank_04_05.bank_b88f
	ret c
; A51Ch. Byte 0Ah of 4 selects B from byte 0Bh.
cell_target:
	ld a,(ix+00ah)
	cp 004h
	ld b,000h
	ld a,(ix+00bh)
	jr nc,cell_hi
	ld b,002h
	cp 007h
	jr nc,cell_store
	jr cell_inc_08
cell_hi:
	cp 007h
	jr c,cell_store
cell_inc_08:
	inc b
cell_store:
	ld (ix+022h),b
	ld a,b
	and 003h
	add a,a
	ld hl,adj_tab
	call add_hl_a
	ld a,(hl)
	add a,(ix+025h)
	ld (ix+012h),a
	inc hl
	ld a,(hl)
	add a,(ix+027h)
	ld (ix+013h),a
	ret
adj_tab:
	defb 09fh,098h,09fh,0e9h,0f0h,0e9h,0f0h,098h
; A55Ah. Calls 08100h and jumps to 06C7Bh or 06B02h.
probe_step:
	dec c
	ld a,b
	and c
	ret nz
	call bank_04_05.actor_cell
	jp nz,stub_5d
	jp stub_3b
; A567h. Byte 0Eh below 20h takes the short path.
wide_dir:
	ld a,(ix+00eh)
	cp 020h
	jr c,wide_short
	ld c,004h
	ld a,(ix+00ah)
	cp 004h
	jr z,wide_store
	ld c,006h
	jr wide_store
wide_short:
	ld c,000h
	ld a,(ix+00bh)
	cp 006h
	jr z,wide_store
	ld c,002h
wide_store:
	ld (ix+00dh),c
	ret
; A58Ah. Counts byte 23h down.
c2_walk:
	dec (ix+023h)
	jr z,c2_end
	ld a,(ix+000h)
	cp 017h
	jp z,c2_proj_frame
	inc (ix+025h)
	ld a,(ix+023h)
	rra
	jr nc,c2_cell
	inc (ix+027h)
c2_cell:
	call cell_target
	jp c1_walk
c2_end:
	call c_advance
	ld (ix+023h),000h
c2_turn:
	call bank_04_05.actor_cell
	call z,stub_57
	ld a,(ix+000h)
	cp kind_pigeon_fast
	jr z,c2_kill
	ld (ix+00ch),003h
	call rand_byte
	and 003h
	ld b,a
	ld hl,dir_step1_tab
	call lookup_word
	ld (ix+007h),l
	ld (ix+009h),h
	xor a
	ld (ix+006h),a
	ld (ix+008h),a
	ld a,b
c2_set_dir:
	ld (ix+01dh),a
	add a,a
	add a,008h
	ld (ix+00dh),a
	ld (ix+028h),010h
	ret
c2_kill:
	ld (ix+000h),000h
	ld a,(ix+02eh)
	add a,a
	add a,a
	ld hl,sprite_attr+024h
	call add_hl_a
	ld (hl),0e0h
	ret
c2_proj_frame:
	ld a,(ix+023h)
	ld b,000h
	cp 016h
	jr nc,c2_proj_store
	cp 00ch
	inc b
	jr nc,c2_proj_store
	inc b
c2_proj_store:
	ld (ix+00dh),b
	jp c1_walk
dir_step1_tab:
	defb 0ffh,000h,001h,000h,000h,0ffh,000h,001h
; A618h. kind_pigeon_fast advances the state. kind_pigeon counts byte 23h
; down. A frozen ration uses the short aim. equip_ration2 uses c3_range.
c3_launch:
	ld a,(ix+000h)
	cp kind_pigeon_fast
	jp z,c_advance
	ld a,(pigeon_held)
	and a
	jr nz,c3_spawn
	dec (ix+023h)
	jr z,c3_spawn
	ld a,(frozen)
	and a
	jr nz,c3_aim
	ld a,(equipped_item)
	cp equip_ration2
	jr z,c3_range
c3_aim:
	ld b,020h
	call aim_range_y
	jr c,c3_spawn
c3_range:
	ld a,(ix+007h)
	and a
	jr nz,c3_range_alt
	ld c,(ix+005h)
	ld de,020a0h
	jr c3_check
c3_range_alt:
	ld a,(ix+00bh)
	cp 007h
	ld de,038b0h
	ld c,(ix+003h)
	jr nz,c3_check
	ld a,(ix+00ah)
	cp 003h
	ld de,06050h
	jr z,c3_check
	ld de,03860h
c3_check:
	ld a,c
	sub d
	cp e
	jr nc,c3_move
	call bank_04_05.actor_cell
	jr nz,c3_wait
	call bank_04_05.probe_4
	ld a,(ix+007h)
	and a
	ld a,003h
	jr nz,c3_mask
	ld a,00ch
c3_mask:
	and c
	jr nz,c3_move
c3_wait:
	dec (ix+028h)
	jp z,c2_turn
	ld a,(ix+028h)
	and 003h
	ret nz
	jp bank_04_05.flip_fr
c3_move:
	call bank_04_05.neg_both
	ld (ix+028h),008h
	ld a,(ix+01dh)
	rra
	ccf
	rla
	jp c2_set_dir
c3_spawn:
	ld iy,0ce40h
	ld (iy+000h),017h
	ld (iy+001h),003h
	ld a,(ix+003h)
	ld b,(iy+003h)
	ld (iy+003h),a
	sub b
	add a,020h
	ld (iy+025h),a
	ld (ix+025h),a
	ld a,(ix+005h)
	ld c,(iy+005h)
	ld (iy+005h),a
	sub c
	add a,010h
	ld (iy+027h),a
	ld (ix+027h),a
	ld a,002h
	ld (iy+00dh),a
	ld a,(ix+00eh)
	ld (iy+00eh),a
	ld a,(ix+00fh)
	ld (iy+00fh),a
	ld a,(ix+00ah)
	ld (iy+00ah),a
	ld a,(ix+00bh)
	ld (iy+00bh),a
	xor a
	ld (ix+00ch),a
	ld a,(iy+02eh)
	and a
	jr nz,c3_done
	ld (iy+02eh),003h
	ld a,001h
	ld (actor_flags+2),a
	ld hl,sprite_color+0c0h
	ld bc,0000fh
	ld a,00fh
	call fill_with
c3_done:
	jp c_advance
; A70Eh. Kind 16h uses a zero BC.
c4_aim_vel:
	ld a,(ix+000h)
	cp 016h
	ld bc,00000h
	jr z,c4_offset
	ld bc,02010h
c4_offset:
	ld a,(ix+025h)
	sub b
	push bc
	call vel_scale
	pop bc
	ld (ix+007h),d
	ld (ix+006h),e
	ld a,(ix+027h)
	sub c
	call vel_scale
	ld (ix+009h),d
	ld (ix+008h),e
	ld (ix+023h),020h
	ld (ix+00ch),000h
	jp c_advance
; A742h. B is 5. A of 0 returns.
vel_scale:
	ld b,005h
	ld de,00000h
	and a
	ret z
	ld c,e
	bit 7,a
	jr z,vel_pos
	neg
	ld c,001h
vel_pos:
	ld d,a
vel_shift:
	srl d
	rr e
	djnz vel_shift
	ld a,c
	and a
	call z,negate_de
	ret
; A75Fh. Counts byte 23h down. Kind 17h is separate.
c5_fly:
	dec (ix+023h)
	jr z,c5_end
	ld a,(ix+000h)
	cp 017h
	jr z,c5_proj_frame
	ld a,(tick)
	rra
	call c,bank_04_05.flip_fr
	jr c5_move
c5_proj_frame:
	ld a,(ix+023h)
	ld b,002h
	cp 016h
	jr nc,c5_store
	cp 00ch
	dec b
	jr nc,c5_store
	dec b
c5_store:
	ld (ix+00dh),b
c5_move:
	call c2_cell
	ld l,(ix+024h)
	ld h,(ix+025h)
	ld e,(ix+006h)
	ld d,(ix+007h)
	add hl,de
	ld (ix+024h),l
	ld (ix+025h),h
	ex de,hl
	ld l,(ix+026h)
	ld h,(ix+027h)
	ld c,(ix+008h)
	ld b,(ix+009h)
	add hl,bc
	ld (ix+026h),l
	ld (ix+027h),h
	ret
c5_end:
	ld a,(ix+000h)
	cp 016h
	ld bc,00000h
	jr z,c5_reset
	ld bc,02010h
c5_reset:
	xor a
	ld (ix+025h),b
	ld (ix+024h),a
	ld (ix+027h),c
	ld (ix+026h),a
	ld (ix+001h),001h
; A7CFh. Stores a value from rand_byte, masked to 3 and plus 2, in byte 29h.
rand_2_to_5:
	call rand_byte
	and 003h
	add a,002h
	ld (ix+029h),a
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
; A7EBh. Walks the actors at CE00h for kind_hamster. One on Snake's cell plays song 24h (sfx_squeak).
; Was find_kind_12.
hamster_touch:
	ld ix,actors
	ld b,018h
touch_loop:
	ld a,(ix+000h)
	cp kind_hamster
	jr nz,touch_next
	call bank_04_05.actor_cell
	jp z,sfx_squeak
touch_next:
	ld de,00040h
	add ix,de
	djnz touch_loop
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
	cp 022h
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
lure_loop:
	ld a,(hl)
	cp kind_hamster
	jr nz,lure_next
	inc hl
	ld (hl),004h
	dec hl
lure_next:
	ld a,040h
	call add_hl_a
	djnz lure_loop
	ret
; A842h. gfx_id 39h runs hamster_touch. Once hamster_phase is set, on screen 0 and standing:
; scan_actors, then with hamster_out at 0Bh, every 10h frames of hamster_wait one more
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
	call scan_actors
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
	ld (ix+001h),008h
	dec (ix+00ah)
	ld (ix+003h),04ch
	ld (ix+005h),060h
	xor a
	ld (ix+006h),a
	ld (ix+007h),003h
	ld (ix+008h),a
	ld (ix+009h),a
	ld (ix+00ch),003h
	ld (ix+020h),048h
	ld (ix+021h),030h
	call bank_04_05.unpack_2e
	ld bc,0100fh
; A8B2h. Masks rand_byte with C, adds B, and stores the sum in byte 0Eh.
rand_delay:
	call rand_byte
	and c
	add a,b
	ld (ix+00eh),a
	ret
; A8BBh. Walks the 18h actors at CE00h. With none left, clears story_hamsters_left, so gfx_sp stops
; arming the room 39h hamsters.
scan_actors:
	ld hl,actors
	ld b,018h
scan_actors_loop:
	ld a,(hl)
	and a
	ret nz
	ld a,040h
	call add_hl_a
	djnz scan_actors_loop
	ld hl,story_flags+(story_hamsters_left>>3)
	res 7-(story_hamsters_left&7),(hl)
	ret
; A8D0h. kind_hamster. Calls hamster_lure, then dispatches the state. States 4-6 walk out toward X 5Ch
; and off the bottom, and hamster_out counts each one that leaves. Was step_d_run.
hamster_run:
	call hamster_lure
	ld a,(ix+001h)
	call dispatch_a
	defw d0_start,d1_aim,d2_wait,d_stay,d4_start,d5_wait,d6_wait,d_stay,d2_wait
; A8EBh. Byte 5 below 60h stores DE of 0400h and B of 6.
d4_start:
	ld a,(ix+005h)
	cp 060h
	ld de,00400h
	ld b,006h
	jr c,d4_store
	call negate_de
	ld b,004h
d4_store:
	ld (ix+009h),d
	ld (ix+008h),e
	ld (ix+00dh),b
	ld (ix+00ch),002h
d_advance:
	inc (ix+001h)
d_stay:
	ret
; A90Dh. Continues when byte 5 is within 7 of 5Ch.
d5_wait:
	ld a,(ix+005h)
	sub 05ch
	cp 008h
	ret nc
	ld (ix+007h),004h
	ld (ix+006h),000h
	ld (ix+00dh),002h
	ld (ix+00ch),001h
	jr d_advance
; A927h. Returns when byte 3 is below B8h. Otherwise it clears byte 0Ch and increments hamster_out.
d6_wait:
	ld a,(ix+003h)
	cp 0b8h
	ret c
	ld (ix+00ch),000h
	ld hl,hamster_out
	inc (hl)
	jr d_advance
; A937h. Advances the state and stores byte 3 minus 10h and byte 5 minus 14h.
d0_start:
	inc (ix+001h)
	ld a,(ix+003h)
	sub 010h
	ld (ix+020h),a
	ld a,(ix+005h)
	sub 014h
	ld (ix+021h),a
d0_pick_dir:
	call rand_byte
	and 006h
	ld (ix+00dh),a
	srl a
	ld c,a
	rra
	ld hl,00180h
	call nc,negate_hl
	ld (ix+019h),001h
	call rand_byte
	rra
	jr c,d0_scale
	add hl,hl
d0_scale:
	call dpos_set
	ld (ix+00ch),003h
	ld bc,00407h
	call rand_delay
; A974h. Copies byte 19h to byte 18h.
copy_19_to_18:
	ld a,(ix+019h)
	ld (ix+018h),a
	ret
; A97Bh. C below 2 leaves DE at 0.
dpos_set:
	ld de,00000h
	ld a,c
	cp 002h
	jr c,dpos_store
	ex de,hl
dpos_store:
	ld (ix+006h),l
	ld (ix+007h),h
	ld (ix+008h),e
	ld (ix+009h),d
	ret
; A991h. Calls 08100h and compares pos_y minus 20h. A frozen ration turns away.
d1_aim:
	call bank_04_05.actor_cell
	jr nz,d1_turn
	ld a,(pos_y)
	sub 020h
	cp 070h
	jp c,d2_start
	ld a,(frozen)
	and a
	jr nz,d1_turn
	ld a,(equipped_item)
	cp 022h
	jp z,d2_start
d1_turn:
	call tick_18_flip
	ld bc,02028h
	ld a,(ix+007h)
	or (ix+006h)
	jr z,d1_y_cmp
	ld a,(ix+003h)
	sub (ix+020h)
	cp b
	jr nc,d1_bounce
	jr d1_wait
d1_y_cmp:
	ld a,(ix+005h)
	sub (ix+021h)
	cp c
	jr nc,d1_bounce
d1_wait:
	dec (ix+00eh)
	ret nz
	jp d0_pick_dir
d1_bounce:
	call bank_04_05.neg_both
	ld a,(ix+00dh)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+00dh),a
	ld bc,00407h
	jp rand_delay
; A9EBh. Counts byte 18h down, reloads it, and jumps to 0902Eh.
tick_18_flip:
	dec (ix+018h)
	ret nz
	call copy_19_to_18
flip_frame:
	jp bank_04_05.flip_fr
; A9F5h. Counts byte 0Eh down.
d2_wait:
	dec (ix+00eh)
	jr nz,flip_frame
	jr d2_restart
d2_start:
	push ix
	pop hl
	ld a,l
	and a
	jp nz,d1_turn
	inc (ix+001h)
d2_restart:
	call probe_two
	ld (ix+00eh),004h
	ld (ix+018h),001h
	ld a,(ix+00dh)
	and 007h
	srl a
	ld c,a
	ld hl,00400h
	rra
	call nc,negate_hl
	jp dpos_set
; AA24h. Calls 090A9h and 0908Ch.
probe_two:
	call bank_04_05.side_bits
	call bank_04_05.axis_3c
	and b
	ld bc,00400h
probe_dir_loop:
	rra
	jr c,probe_dir_store
	inc c
	inc c
	djnz probe_dir_loop
	ld c,002h
probe_dir_store:
	ld (ix+00dh),c
	ret
; AA3Bh. Counts byte 21h down.
seq_actor_run:
	ld a,(ix+021h)
	and a
	jr z,seq_run_id
	dec (ix+021h)
seq_run_id:
	ld a,(ix+011h)
	cp 010h
	jp nc,seq2_run
	ld a,(ix+001h)
	call dispatch_a
	defw seq_first,seq_step
seq_first:
	call seq_word
	call seq_dir
	inc hl
	call bank_04_05.split_12
	xor a
	ld a,(ix+021h)
	inc a
	ld (ix+00fh),a
seq_advance:
	inc (ix+001h)
	ret
; AA6Ch. Looks up a word from byte 11h.
seq_word:
	ld a,(ix+011h)
	ld hl,seq_tab_b976
	jp lookup_word
; AA75h. Calls 08E82h, and on no carry uses bit 0 of tick.
seq_step:
	call bank_04_05.cell_step
	jr c,seq_read
	ld a,(tick)
	rra
	ret c
	jp bank_04_05.flip_fr
seq_read:
	call seq_word
	ld a,(ix+00fh)
	ld b,a
	inc (ix+00fh)
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	inc a
	call z,seq_restart
	call seq_dir
	inc hl
	jp bank_04_05.split_12
; AA9Dh. Sets byte 0Fh to 1 and jumps to the word lookup.
seq_restart:
	ld (ix+00fh),001h
	jp seq_word
seq2_run:
	call bank_04_05.actor_cell
	jr nz,seq2_stop
	ld a,(ix+001h)
	call dispatch_a
	defw seq2_turn,seq2_walk,seq2_end
seq2_stop:
	ld (ix+00ch),000h
	ret
; AABAh. Calls 090C8h and keeps two bits of 04256h.
seq2_turn:
	call bank_04_05.probe_4
	call rand_byte
	rra
	and 003h
seq2_dir_loop:
	call dir_rotate
	jr nc,seq2_go
	inc a
	and 003h
	jr seq2_dir_loop
seq2_go:
	call dir_set
	call rand_byte
	res 7,a
	set 6,a
	ld (ix+00eh),a
	xor a
	ld a,(ix+021h)
	jp seq_advance
; AAE1h. Shifts C into B.
dir_rotate:
	ld d,c
	ld b,a
	inc b
dir_rotate_loop:
	rr d
	djnz dir_rotate_loop
	ret
; AAE9h. Masks the byte at HL to two bits.
seq_dir:
	ld a,(hl)
	and 003h
; AAECh. Plays the pattern selected by C.
dir_set:
	ld c,a
	ld de,dpos_tab
	call bank_04_05.load_dpos
	ld a,c
	add a,a
	ld (ix+00dh),a
	ret
dpos_tab:
	defb 0e0h,0feh,000h,000h,020h,001h,000h,000h,000h,000h,0e0h,0feh,000h,000h,020h,001h
seq2_walk:
	call bank_04_05.probe_4
	ld a,(ix+00ch)
	rra
	ld a,003h
	jr c,seq2_check
	ld a,00ch
seq2_check:
	and c
	jr nz,seq2_rand_wait
	ld a,(ix+003h)
	sub 020h
	cp 0a0h
	jr nc,seq2_flip_x
	ld a,(ix+005h)
	sub 008h
	cp 0b0h
	jr nc,seq2_flip_y
	dec (ix+00eh)
	jr z,seq2_rand_wait
	ld a,(tick)
	and 007h
	ret nz
	jp bank_04_05.flip_fr
seq2_rand_wait:
	call rand_byte
	srl a
	srl a
	cp 010h
	jr nc,seq2_wait_store
	ld a,010h
seq2_wait_store:
	ld (ix+00eh),a
	ld (ix+00ch),000h
	jp seq_advance
seq2_flip_x:
	call bank_04_05.neg_dpos0
	jr seq2_new_wait
seq2_flip_y:
	call bank_04_05.neg_dpos1
seq2_new_wait:
	call rand_byte
	srl a
	srl a
	cp 010h
	jr nc,seq2_new_wait_store
	ld a,010h
seq2_new_wait_store:
	ld (ix+00eh),a
	ld a,(ix+00dh)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+00dh),a
	ret
; AB74h. Counts byte 0Eh down and clears the state.
seq2_end:
	dec (ix+00eh)
	ret nz
	ld (ix+001h),000h
	ret
; AB7Dh. IX comes from touch_talk_actor. touch_talk_step minus 1 picks the handler.
hold_run:
	ld ix,(touch_talk_actor)
	ld a,(touch_talk_step)
	dec a
	call dispatch_a
	defw hold_start,hold_wait_08,hold_release
; AB8Eh. Copies byte 0Dh to byte 15h. A kind other than kind_pigeon calls face_player.
hold_start:
	ld a,(ix+00dh)
	ld (ix+015h),a
	ld a,(ix+000h)
	cp kind_pigeon
	call nz,face_player
	call blit_16
hold_next:
	ld hl,touch_talk_step
	inc (hl)
	ret
; ABA4h. Calls 0620Bh and returns when that is NZ.
hold_wait_08:
	call run_08
	ret nz
	jr hold_next
; ABAAh. Returns unless input_edge is set, then restores byte 0Dh from byte 15h and clears touch_talk_step.
hold_release:
	ld a,(input_edge)
	and a
	ret z
	call text_box_close_08
	ld a,(ix+015h)
	ld (ix+00dh),a
	xor a
	ld (touch_talk_step),a
	ret
; ABBDh. BC starts at 0202h and shrinks toward pos_y and pos_x.
face_player:
	ld bc,00202h
	ld a,(pos_y)
	sub (ix+003h)
	jr nc,face_x
	ld b,000h
	neg
face_x:
	ld d,a
	ld a,(pos_x)
	sub (ix+005h)
	jr nc,face_y
	ld c,000h
	neg
face_y:
	cp d
	ld a,004h
	jr nc,face_pick
	xor a
	ld c,b
face_pick:
	add a,c
	ld (ix+00dh),a
	ret
; ABE5h. kind_trash_bag. Returns when phase is set. Otherwise it reads the record at CFC1h
; and follows that actor: pos_y, pos_x plus 10h capped at B8h, and the frame bytes. Was copy_cfc0.
bag_follow:
	ld a,(phase)
	and a
	ret nz
	ld hl,0cfc0h
	inc l
	ld a,(hl)
	sub 008h
	cp 008h
	ret c
	ld a,002h
	add a,l
	ld l,a
	ld a,(hl)
	ld (ix+003h),a
	inc hl
	inc hl
	ld a,(hl)
	add a,010h
	cp 0b8h
	jr c,bag_x
	ld a,0b8h
bag_x:
	ld (ix+005h),a
	ld a,005h
	add a,l
	ld l,a
	ld a,(hl)
	ld (ix+00ah),a
	inc hl
	ld a,(hl)
	ld (ix+00bh),a
	call bank_04_05.actor_cell
	jr nz,bag_off
	ld a,(ix+02eh)
	and a
	ret nz
	jp bank_04_05.unpack_2e
bag_off:
	call bank_04_05.ix_2e
	jp bank_04_05.bank_ba17
; AC2Ah. kind_tank. A cell match plays sfx_tank. Otherwise field_11 selects a
; step list and the actor walks it. No shot is opened. wrap_ce lets this kind
; use the screen edge (limits 0 and C0h) where a soldier stops at 10h.
patrol_run:
	call bank_04_05.actor_cell
	jr nz,patrol_state
	call sfx_tank
patrol_state:
	ld a,(ix+001h)
	cp 001h
	jr z,patrol_next_step
	jr nc,patrol_walk
	ld (ix+00fh),000h
	jr patrol_advance
patrol_next_step:
	ld a,(ix+020h)
	and a
	jr z,patrol_lookup
	call bank_04_05.actor_cell
	call z,stub_55
patrol_lookup:
	ld a,(ix+011h)
	ld hl,step_list_tab
	call lookup_word
	ld a,(ix+00fh)
	ld b,a
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	cp 0ffh
	jr nz,patrol_entry
	ld (ix+00fh),000h
	jr patrol_next_step
patrol_entry:
	ld a,(hl)
	and 07fh
	ld (ix+01dh),a
	ld a,(hl)
	rla
	ld a,001h
	jr c,patrol_dir_flag
	xor a
patrol_dir_flag:
	ld (ix+020h),a
	inc hl
	ld a,(ix+01dh)
	push af
	call bank_04_05.split_12
	pop af
	ld hl,dir_step_tab
	call lookup_word
	ld (ix+007h),l
	ld (ix+009h),h
	xor a
	ld (ix+006h),a
	ld (ix+008h),a
	ld a,l
	and a
	ld a,001h
	jr nz,patrol_move_flag
	ld a,002h
patrol_move_flag:
	ld (ix+00ch),a
patrol_advance:
	inc (ix+001h)
	ret
patrol_walk:
	call bank_04_05.bank_b88f
	ld a,(ix+00ah)
	cp (ix+012h)
	ret nz
	ld a,(ix+00bh)
	cp (ix+013h)
	ret nz
	ld a,(ix+00ch)
	rra
	ld b,(ix+003h)
	ld a,(ix+007h)
	jr c,patrol_axis
	ld b,(ix+005h)
	ld a,(ix+009h)
patrol_axis:
	rla
	ld a,(ix+014h)
	jr c,patrol_axis_neg
	cp b
	ret nc
	jr patrol_step_done
patrol_axis_neg:
	cp b
	ret c
patrol_step_done:
	inc (ix+00fh)
	dec (ix+001h)
	ret
dir_step_tab:
	defb 0fch,000h,004h,000h,000h,0fch,000h,004h
step_list_tab:
	defw step_list_aceb,step_list_ad13,step_list_ad26,step_list_ad3c
step_list_aceb:
	defb 083h,057h,058h,002h,056h,0a4h,001h,046h,054h,082h,046h,028h,083h,046h,098h,001h
	defb 046h,090h,083h,047h,098h,082h,046h,0a6h,000h,046h,058h,082h,046h,024h,083h,046h
	defb 098h,000h,056h,080h,082h,055h,026h,0ffh
step_list_ad13:
	defb 081h,036h,094h,083h,036h,038h,081h,026h,094h,080h,036h,0a0h,082h,036h,026h,000h
	defb 036h,020h,0ffh
step_list_ad26:
	defb 081h,037h,094h,083h,037h,098h,081h,027h,094h,082h,027h,026h,080h,037h,098h,003h
	defb 037h,058h,000h,037h,020h,0ffh
step_list_ad3c:
	defb 081h,017h,094h,080h,027h,040h,0ffh
; AD43h. kind_camera. field_19 clear slides on Y and reverses that delta at the end.
; A set field_19 jumps to camera_x, which reverses the X delta. step_ce adds
; the delta after this returns. State 0 advances. State 1 glides until the
; stop cell and the axis limit are both reached. State 2 reverses and swaps
; in the other end of the track. State 3 holds while phase is set.
camera_y:
	ld a,(ix+019h)
	and a
	jp nz,camera_x
	ld a,(ix+001h)
	call dispatch_a
	defw camera_step,camera_glide,camera_flip_y,camera_hold
; AD58h. Walks the actors at CE00h. A kind_camera in state 0 copies its track.
camera_arm:
	ld ix,actors
	ld b,018h
camera_arm_lp:
	ld a,(ix+000h)
	and 07fh
	cp kind_camera
	push bc
	jr nz,camera_arm_nx
	ld a,(ix+001h)
	and a
	call z,camera_load
camera_arm_nx:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz camera_arm_lp
	ret
; AD78h. camera_tab[pager_index], then field_11 low 6 bits, selects a 10-byte track.
; 0 pos_y, saved at +20h. 1 pos_x, saved at +21h. 2 cell0, saved at +22h.
; 3 cell1, saved at +23h. 4 and 5 are the two stops on the move axis.
; Direction 0 or 1 uses byte 4 first. Direction 2 or 3 uses byte 5.
; 6 and 7 are the cell the first leg stops on. The saved cell is the return leg.
; 8 is the direction: 0 up, 1 down, 2 left, 3 right, one pixel from camera_vel.
; Direction 0 or 1 sets move to 1. Direction 2 or 3 sets move to 2.
; 9 is the frame, and the direction the camera looks. A set phase stores
; state 3, so the next step holds instead of gliding.
camera_load:
	ld (ix+00fh),000h
	ld a,(pager_index)
	ld hl,camera_tab
	call lookup_word
	ld a,(ix+011h)
	and 03fh
	add a,a
	ld b,a
	add a,a
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	ld (ix+003h),a
	ld (ix+020h),a
	ld (ix+002h),000h
	inc hl
	ld a,(hl)
	ld (ix+005h),a
	ld (ix+021h),a
	ld (ix+004h),000h
	inc hl
	ld a,(hl)
	ld (ix+00ah),a
	ld (ix+022h),a
	inc hl
	ld a,(hl)
	ld (ix+00bh),a
	ld (ix+023h),a
	inc hl
	ld a,(hl)
	ld (ix+024h),a
	inc hl
	ld a,(hl)
	ld (ix+025h),a
	inc hl
	ld a,(hl)
	ld (ix+026h),a
	ld (ix+012h),a
	inc hl
	ld a,(hl)
	ld (ix+027h),a
	ld (ix+013h),a
	inc hl
	ld a,(hl)
	ld c,a
	cp 002h
	ld b,(ix+024h)
	jr c,camera_axis
	ld b,(ix+025h)
camera_axis:
	ld (ix+014h),b
	ld de,camera_vel
	push hl
	call bank_04_05.load_dpos
	pop hl
	inc hl
	ld a,(hl)
	ld (ix+00dh),a
	ld a,(ix+00ch)
	ld (ix+016h),a
	ld a,(phase)
	and a
	ret z
	ld a,(ix+000h)
	ld (ix+001h),003h
	ret
; AE03h. Clears move. A set phase returns, so the camera stays put.
; The player's cell returns too. Otherwise the state comes back from +28h
; and move from +16h.
camera_hold:
	ld (ix+00ch),000h
	ld a,(phase)
	and a
	ret nz
	call bank_04_05.actor_cell
	ret z
	ld a,(ix+028h)
	ld (ix+001h),a
	ld a,(ix+016h)
	ld (ix+00ch),a
	ret
; AE1Dh. Carry from cell_step means the stop cell and the axis limit are
; both reached, so the state advances into the turn.
camera_glide:
	call bank_04_05.cell_step
	ret nc
camera_step:
	inc (ix+001h)
	ret
; AE25h. Reverses the Y delta. The limit and the stop cell swap with the
; other end of the track, and the state returns to the glide.
camera_flip_y:
	call bank_04_05.neg_dpos0
	ld b,(ix+020h)
	ld c,(ix+024h)
camera_swap:
	ld (ix+001h),001h
	ld a,(ix+00fh)
	inc (ix+00fh)
	rra
	ld d,(ix+022h)
	ld e,(ix+023h)
	jr nc,camera_swap_st
	ld b,c
	ld d,(ix+026h)
	ld e,(ix+027h)
camera_swap_st:
	ld (ix+014h),b
	ld (ix+012h),d
	ld (ix+013h),e
	ret
; AE52h. kind_camera with field_19 set. Same states, reversing the X delta.
camera_x:
	ld a,(ix+001h)
	call dispatch_a
	defw camera_step,camera_glide,camera_flip_x,camera_hold
; AE60h. Reverses the X delta and swaps to the other end of the track.
camera_flip_x:
	call bank_04_05.neg_dpos1
	ld b,(ix+021h)
	ld c,(ix+025h)
	jr camera_swap
; One pixel per frame: up, down, left, right. load_dpos copies four bytes.
camera_vel:
	defb 000h,0ffh,000h,000h,000h,001h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,001h
kind0a_blit_p4:
	ld a,(pager_index)
	cp 004h
	ret nz
; AE81h. Walks the actors at CE00h for kind_guard_sleep.
kind0a_blit_all:
	ld ix,actors
	ld b,018h
kind0a_blit_loop:
	push bc
	ld a,(ix+000h)
	cp kind_guard_sleep
	jr nz,kind0a_blit_next
	call bank_04_05.actor_cell
	jr nz,kind0a_blit_next
	ld a,(ix+00bh)
	cp 009h
	jr nz,kind0a_blit_one
	ld a,(equipped_item)
	cp 003h
	jr z,kind0a_blit_one
	ld a,(dark_4f_0e)
	and a
	jr nz,kind0a_blit_next
kind0a_blit_one:
	ld (ix+00dh),000h
	call blit_de_0706
kind0a_blit_next:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz kind0a_blit_loop
	ret
; AEB8h. DE is 0706h, then it checks 08100h.
blit_flip_76:
	ld de,00706h
; AEBBh. Calls 08100h and returns when that is NZ.
blit_other_page:
	call bank_04_05.actor_cell
	ret nz
; AEBFh. The same without the cell test.
blit_other_page_go2:
	ld a,(ix+00bh)
	cp 009h
	jr nz,blit_other_page_go
	ld a,(equipped_item)
	cp 003h
	jr z,blit_other_page_go
	ld a,(dark_4f_0e)
	and a
	ret nz
blit_other_page_go:
	ld hl,vram_page
	ld a,(hl)
	push af
	xor 001h
	ld (hl),a
	push hl
	call blit_sprite_ix
	pop hl
	pop af
	ld (hl),a
	ret
; AEE2h. DE is 0706h, then it blits.
blit_de_0706:
	ld de,00706h
; AEE5h. Stores DE in idx0 and idx1 and calls 0741Eh.
blit_sprite_ix:
	ld (idx0),de
	ld a,(ix+00dh)
	ld hl,blit_tab
	call lookup_word
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld a,(ix+005h)
	sub (hl)
	ld d,a
	inc hl
	ld a,(ix+003h)
	sub (hl)
	ld e,a
	inc hl
	call page_6000_0c
	call bank_0c.row_4
	jp page_04_08
; AF0Bh. Dispatches the state.
kind0a_run:
	ld a,(ix+001h)
	call dispatch_a
	defw kind0a_00_none,kind0a_01_arm,kind0a_02_wait,kind0a_03_wait,kind0a_04_phase,kind0a_05_fall
; AF1Dh. Reloads byte 0Eh and joins the state advance.
kind0a_01_arm:
	call kind0a_rand_wait
	jr kind0a_rand_next
; AF22h. Counts byte 0Eh down, then runs the 0706h check.
kind0a_02_wait:
	dec (ix+00eh)
	ret nz
	ld (ix+00dh),001h
	call blit_flip_76
	ld (ix+00fh),008h
kind0a_rand_next:
	call kind0a_rand_wait
kind0a_advance:
	inc (ix+001h)
kind0a_00_none:
	ret
; AF38h. Stores a value from rand_byte, masked to 7 and plus 4, in byte 0Eh.
kind0a_rand_wait:
	call rand_byte
	and 007h
	add a,004h
	ld (ix+00eh),a
	ret
; AF43h. Counts byte 0Eh down, then steps byte 0Fh.
kind0a_03_wait:
	dec (ix+00eh)
	ret nz
	dec (ix+00fh)
	jr z,kind0a_done
	call kind0a_rand_wait
	ld a,(ix+00fh)
	and 003h
	ld hl,dir_frame_tab
	call add_hl_a
	ld a,(hl)
	ld (ix+00dh),a
	jp blit_flip_76
kind0a_done:
	xor a
	ld (ix+001h),a
	ld (ix+00dh),a
	jp blit_flip_76
dir_frame_tab:
	defb 002h,003h,002h,004h
; AF6Fh. Calls 08100h. Phase of 2 or more advances the state.
kind0a_04_phase:
	call bank_04_05.actor_cell
	ret nz
	ld a,(phase)
	cp 002h
	jr nc,kind0a_advance
	ld (ix+001h),000h
	ret
; AF7Fh. Sets byte 0Dh to 5 and shifts bytes 3 and 5.
kind0a_05_fall:
	ld (ix+00dh),005h
	ld de,00100h
	call blit_other_page
	ld a,(ix+003h)
	add a,008h
	ld (ix+003h),a
	ld a,(ix+005h)
	sub 014h
	ld (ix+005h),a
	ld (ix+000h),001h
	xor a
	ld (ix+001h),a
	ld (ix+00dh),a
	jp bank_04_05.unpack_2e
blit_tab:
	defw blit_afb3,blit_afc3,blit_afcd,blit_afd2,blit_afd7,blit_afdc
blit_afb3:
	defb 003h,004h,00ch,00fh,00fh,011h,010h,001h,002h,003h,004h,005h,006h,007h,008h,009h
blit_afc3:
	defb 003h,002h,00ch,00fh,00dh,012h,00eh,00ah,00bh,00ch
blit_afcd:
	defb 001h,001h,004h,00fh,012h
blit_afd2:
	defb 001h,001h,004h,00fh,014h
blit_afd7:
	defb 001h,001h,004h,00fh,013h
blit_afdc:
	defb 003h,004h,00ch,00fh,0bch,0bdh,0beh,095h,087h,096h,086h,086h,088h,086h,086h,088h
; AFECh. kind_naval_mine. State 0 arms a wait and advances. State 1 counts it down and toggles the frame. State 2 sets frame 2 and plays song 15h. State 3 blinks colors 7 and 0Ah, then drop_13.
step_i_run:
	ld a,(ix+001h)
	call dispatch_a
	defw i0_wait,i1_wait,i2_arm,i3_end
; AFFAh. Counts byte 0Eh down, then calls 0902Eh.
i1_wait:
	dec (ix+00eh)
	ret nz
	call bank_04_05.flip_fr
	jr i_rand_wait
; B003h. Advances the state, then reloads byte 0Eh from 04256h.
i0_wait:
	call st_inc_08
i_rand_wait:
	call rand_byte
	and 007h
	add a,004h
	ld (ix+00eh),a
	ret
; B011h. Sets byte 0Dh to 2 and byte 0Eh to 10h.
i2_arm:
	ld (ix+00dh),002h
	ld (ix+00eh),010h
	call stub_15
; B01Ch. Advances the state.
st_inc_08:
	inc (ix+001h)
	ret
; B020h. Fills 10h bytes of the pattern at DAA0h.
fill_pat_08:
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
; B032h. Counts byte 0Eh down and fills two patterns.
i3_end:
	dec (ix+00eh)
	jp z,bank_04_05.drop_13
	ld a,(ix+02eh)
	ld c,007h
	call fill_pat_08
	ld a,(ix+02fh)
	ld c,00ah
	call fill_pat_08
	ld a,(ix+00eh)
	rra
	jp c,bank_04_05.flip_fr
	ret
; B050h. pager_index selects a list. Byte 11h selects the record.
seq_pager_tab:
	defw seq_tab_6c,seq_tab_80,seq_tab_a0,seq_tab_aa,seq_tab_be,seq_tab_ce,seq_tab_e2,seq_tab_e2
	defw seq_tab_6c,seq_tab_ec,seq_tab_f6,seq_tab_14,seq_tab_6c,seq_tab_1e
seq_tab_6c:
	defw seq_b126,seq_b147,seq_b161,seq_b19d,seq_b1c7,seq_b1da,seq_b1f2,seq_b205
	defw seq_b20c,seq_b21f
seq_tab_80:
	defw seq_b235,seq_b24e,seq_b25f,seq_b27c,seq_b2ab,seq_b2e2,seq_b307,seq_b307
	defw seq_b314,seq_b32a,seq_b332,seq_b33f,seq_b353,seq_b353,seq_b35c,seq_b365
seq_tab_a0:
	defw seq_b37e,seq_b39c,seq_b3b0,seq_b3ca,seq_b3e3
seq_tab_aa:
	defw seq_b407,seq_b41c,seq_b42b,seq_b43a,seq_b447,seq_b454,seq_b461,seq_b474
	defw seq_b47b,seq_b482
seq_tab_be:
	defw seq_b489,seq_b4a5,seq_b4a5,seq_b4b8,seq_b4cd,seq_b4ff,seq_b555,seq_b563
seq_tab_ce:
	defw seq_b58a,seq_b5a7,seq_b5b7,seq_b5be,seq_b5d5,seq_b5e0,seq_b5f8,seq_b60d
	defw seq_b61e,seq_b628
seq_tab_e2:
	defw seq_b63e,seq_b655,seq_b666,seq_b67e,seq_b68f
seq_tab_ec:
	defw seq_b6a3,seq_b6b4,seq_b6c2,seq_b6d6,seq_b6ed
seq_tab_f6:
	defw seq_b6f5,seq_b702,seq_b70b,seq_b716,seq_b72b,seq_b73f,seq_b750,seq_b760
	defw seq_b776,seq_b793,seq_b7a8,seq_b7bf,seq_b7c7,seq_b7ce,seq_b7e2
seq_tab_14:
	defw seq_b7eb,seq_b801,seq_b85c,seq_b8b1,seq_b900
seq_tab_1e:
	defw seq_b921,seq_b92c,seq_b945,seq_b964
seq_b126:
	defb 001h,028h,0a4h,002h,027h,074h,080h,042h,027h,017h,000h,027h,06fh,003h,027h,06ch
	defb 081h,003h,028h,030h,001h,028h,080h,043h,028h,069h,040h,038h,0adh,002h,038h,02bh
	defb 0ffh
seq_b147:
	defb 041h,026h,07ah,043h,027h,073h,041h,027h,0a9h,002h,026h,09ch,000h,036h,0adh,002h
	defb 036h,06ah,001h,026h,02bh,083h,042h,026h,029h,0ffh
seq_b161:
	defb 001h,036h,0b0h,003h,036h,04ch,000h,036h,07bh,003h,036h,0abh,001h,026h,038h,003h
	defb 028h,00bh,000h,038h,070h,003h,038h,088h,000h,038h,030h,001h,038h,069h,002h,038h
	defb 016h,001h,028h,036h,002h,026h,0b5h,000h,036h,080h,002h,036h,050h,083h,001h,036h
	defb 0b0h,002h,036h,030h,080h,002h,036h,017h,000h,036h,060h,0ffh
seq_b19d:
	defb 002h,037h,0afh,001h,037h,0aeh,002h,037h,06fh,080h,002h,037h,015h,000h,037h,03ah
	defb 002h,036h,036h,041h,036h,060h,000h,036h,03ah,003h,037h,012h,001h,037h,0a9h,003h
	defb 037h,0aah,000h,037h,02ch,003h,038h,06ch,081h,0ffh
seq_b1c7:
	defb 002h,037h,036h,083h,001h,037h,074h,003h,037h,074h,081h,003h,037h,08ah,082h,000h
	defb 037h,033h,0ffh
seq_b1da:
	defb 002h,048h,070h,080h,002h,048h,013h,001h,048h,0ach,003h,048h,0a5h,080h,002h,048h
	defb 013h,000h,048h,054h,003h,048h,08ch,0ffh
seq_b1f2:
	defb 042h,047h,05fh,003h,047h,0a7h,001h,047h,0aah,002h,047h,06fh,003h,047h,0a6h,000h
	defb 047h,079h,0ffh
seq_b205:
	defb 043h,047h,083h,042h,047h,034h,0ffh
seq_b20c:
	defb 002h,046h,07bh,040h,046h,058h,043h,047h,058h,002h,046h,09ah,041h,046h,0abh,003h
	defb 046h,0a3h,0ffh
seq_b21f:
	defb 000h,046h,05ah,081h,002h,046h,016h,083h,041h,046h,099h,000h,046h,05ah,003h,046h
	defb 043h,082h,041h,046h,0a5h,0ffh
seq_b235:
	defb 002h,016h,020h,000h,016h,020h,003h,016h,0a0h,081h,003h,017h,09eh,081h,003h,018h
	defb 0a7h,001h,018h,076h,002h,017h,059h,080h,0ffh
seq_b24e:
	defb 041h,016h,093h,043h,017h,09ch,000h,017h,020h,002h,017h,05ah,081h,042h,016h,09dh
	defb 0ffh
seq_b25f:
	defb 000h,025h,03ah,082h,000h,035h,034h,042h,035h,026h,003h,035h,0a9h,040h,045h,099h
	defb 001h,025h,02eh,002h,025h,06bh,003h,025h,0a9h,041h,025h,05dh,0ffh
seq_b27c:
	defb 000h,045h,031h,002h,045h,035h,001h,045h,0aah,002h,045h,016h,001h,035h,076h,003h
	defb 035h,02ch,041h,025h,06dh,000h,035h,079h,002h,035h,015h,000h,035h,036h,083h,000h
	defb 045h,0b0h,003h,045h,02bh,000h,045h,031h,003h,045h,0a8h,041h,045h,05dh,0ffh
seq_b2ab:
	defb 002h,027h,092h,040h,027h,0a0h,002h,026h,0b5h,001h,026h,0b6h,002h,026h,04ch,000h
	defb 026h,080h,002h,026h,013h,000h,046h,061h,003h,047h,010h,001h,047h,077h,003h,047h
	defb 06ah,000h,047h,061h,003h,048h,00bh,000h,048h,03eh,003h,048h,0ach,001h,028h,058h
	defb 002h,028h,096h,001h,028h,0b5h,0ffh
seq_b2e2:
	defb 003h,027h,0abh,001h,027h,08fh,003h,028h,06ch,000h,028h,019h,002h,028h,055h,040h
	defb 048h,099h,002h,046h,0b4h,000h,046h,07bh,002h,046h,056h,001h,036h,035h,003h,036h
	defb 069h,041h,026h,070h,0ffh
seq_b307:
	defb 002h,048h,059h,001h,038h,05ch,003h,038h,08bh,000h,048h,059h,0ffh
seq_b314:
	defb 002h,037h,0b4h,000h,037h,033h,002h,037h,015h,001h,037h,0ach,003h,037h,0aah,000h
	defb 037h,073h,043h,038h,050h,0ffh
seq_b32a:
	defb 042h,046h,02ah,003h,046h,093h,080h,0ffh
seq_b332:
	defb 042h,047h,031h,041h,047h,05dh,000h,047h,02eh,043h,047h,08fh,0ffh
seq_b33f:
	defb 001h,059h,0a6h,042h,059h,053h,040h,059h,046h,001h,059h,0a6h,003h,059h,088h,082h
	defb 000h,059h,059h,0ffh
seq_b353:
	defb 043h,017h,057h,080h,042h,017h,01bh,080h,0ffh
seq_b35c:
	defb 042h,017h,06bh,080h,043h,017h,0aah,080h,0ffh
seq_b365:
	defb 002h,056h,05bh,001h,056h,090h,002h,055h,098h,000h,055h,030h,003h,056h,056h,001h
	defb 056h,090h,003h,056h,098h,000h,056h,030h,0ffh
seq_b37e:
	defb 000h,038h,0ach,002h,038h,078h,000h,038h,04dh,083h,002h,037h,0b6h,001h,037h,0a8h
	defb 042h,037h,08fh,001h,027h,081h,003h,028h,069h,080h,003h,028h,08bh,0ffh
seq_b39c:
	defb 043h,027h,02ah,000h,037h,0ach,083h,002h,037h,00eh,040h,037h,08ah,042h,036h,053h
	defb 041h,026h,070h,0ffh
seq_b3b0:
	defb 001h,036h,034h,003h,036h,050h,041h,036h,086h,003h,037h,009h,000h,037h,02fh,043h
	defb 037h,028h,000h,047h,08dh,083h,002h,046h,031h,0ffh
seq_b3ca:
	defb 042h,047h,04fh,001h,047h,085h,002h,047h,033h,001h,037h,02ch,003h,037h,0aah,001h
	defb 037h,047h,043h,038h,06ah,000h,048h,04dh,0ffh
seq_b3e3:
	defb 003h,047h,050h,081h,003h,048h,069h,080h,001h,028h,018h,003h,028h,084h,001h,028h
	defb 082h,002h,026h,056h,000h,036h,033h,002h,036h,032h,040h,046h,07eh,003h,046h,04ah
	defb 000h,046h,04dh,0ffh
seq_b407:
	defb 001h,035h,0abh,083h,001h,025h,093h,003h,026h,089h,000h,036h,0b2h,082h,000h,036h
	defb 032h,002h,035h,035h,0ffh
seq_b41c:
	defb 000h,035h,0b2h,082h,040h,035h,03fh,001h,035h,0afh,0c3h,001h,025h,07ch,0ffh
seq_b42b:
	defb 001h,036h,0aeh,083h,041h,026h,079h,000h,036h,0b2h,082h,040h,036h,03dh,0ffh
seq_b43a:
	defb 041h,056h,0aah,042h,056h,073h,040h,056h,04fh,043h,056h,0abh,0ffh
seq_b447:
	defb 000h,057h,032h,002h,056h,02fh,001h,046h,093h,003h,047h,08eh,0ffh
seq_b454:
	defb 003h,017h,0aah,000h,017h,032h,002h,017h,076h,001h,017h,0ach,0ffh
seq_b461:
	defb 002h,049h,054h,001h,049h,0ach,003h,049h,080h,002h,049h,054h,000h,049h,034h,003h
	defb 049h,0ach,0ffh
seq_b474:
	defb 041h,039h,060h,040h,039h,050h,0ffh
seq_b47b:
	defb 041h,039h,080h,040h,039h,070h,0ffh
seq_b482:
	defb 041h,039h,0a0h,040h,039h,090h,0ffh
seq_b489:
	defb 000h,055h,050h,003h,056h,06bh,001h,056h,091h,083h,041h,046h,03bh,000h,056h,050h
	defb 002h,055h,015h,001h,035h,033h,083h,001h,035h,08bh,083h,0ffh
seq_b4a5:
	defb 001h,036h,0adh,002h,036h,073h,040h,046h,067h,001h,036h,0adh,003h,036h,0adh,000h
	defb 036h,049h,0ffh
seq_b4b8:
	defb 003h,047h,0aah,082h,040h,047h,050h,042h,046h,07bh,003h,047h,0aah,080h,001h,047h
	defb 0aeh,002h,047h,011h,0ffh
seq_b4cd:
	defb 003h,017h,090h,000h,027h,02fh,003h,028h,02fh,001h,018h,092h,003h,018h,094h,001h
	defb 018h,0a8h,003h,019h,050h,000h,019h,070h,002h,019h,02eh,080h,003h,019h,06fh,000h
	defb 019h,05fh,001h,019h,072h,002h,018h,08ch,000h,028h,030h,002h,027h,02eh,001h,017h
	defb 08eh,0ffh
seq_b4ff:
	defb 002h,028h,030h,081h,002h,027h,090h,081h,002h,027h,030h,001h,027h,0a0h,002h,027h
	defb 03bh,082h,001h,017h,08dh,003h,017h,08fh,080h,003h,018h,08ah,080h,000h,018h,071h
	defb 003h,019h,06fh,080h,003h,019h,0ach,001h,019h,0a8h,002h,019h,04dh,000h,019h,074h
	defb 002h,019h,030h,000h,019h,060h,000h,017h,090h,002h,017h,017h,000h,017h,034h,003h
	defb 017h,0a8h,001h,017h,098h,002h,017h,074h,001h,017h,0b8h,001h,019h,06eh,002h,018h
	defb 08eh,000h,028h,034h,081h,0ffh
seq_b555:
	defb 041h,018h,06ah,002h,018h,03bh,081h,000h,028h,07dh,003h,028h,035h,0ffh
seq_b563:
	defb 003h,057h,0aah,000h,057h,02eh,002h,057h,016h,001h,057h,064h,003h,057h,02ch,080h
	defb 003h,058h,020h,000h,058h,04ch,003h,058h,07bh,080h,002h,057h,0b0h,000h,057h,02dh
	defb 002h,057h,016h,001h,057h,0ach,0ffh
seq_b58a:
	defb 001h,036h,036h,082h,083h,001h,026h,027h,003h,026h,06ch,000h,036h,078h,083h,000h
	defb 046h,036h,082h,001h,026h,059h,002h,026h,034h,000h,046h,036h,0ffh
seq_b5a7:
	defb 041h,027h,053h,001h,027h,0b0h,043h,027h,030h,002h,027h,015h,000h,027h,029h,0ffh
seq_b5b7:
	defb 042h,037h,060h,043h,037h,079h,0ffh
seq_b5be:
	defb 002h,027h,074h,000h,027h,059h,082h,000h,027h,031h,003h,027h,0adh,002h,027h,074h
	defb 041h,027h,08eh,003h,027h,0b0h,0ffh
seq_b5d5:
	defb 002h,047h,064h,081h,002h,047h,018h,043h,047h,08dh,0ffh
seq_b5e0:
	defb 003h,028h,06bh,000h,028h,060h,082h,001h,028h,093h,003h,028h,09fh,080h,002h,028h
	defb 076h,001h,028h,0ach,002h,028h,015h,0ffh
seq_b5f8:
	defb 002h,028h,075h,041h,028h,057h,002h,028h,016h,081h,003h,028h,06ch,081h,000h,028h
	defb 031h,003h,028h,0b1h,0ffh
seq_b60d:
	defb 003h,038h,0abh,000h,038h,031h,042h,038h,054h,001h,038h,0abh,082h,000h,038h,091h
	defb 0ffh
seq_b61e:
	defb 002h,048h,071h,042h,048h,025h,003h,048h,0aah,0ffh
seq_b628:
	defb 003h,048h,04ah,041h,048h,047h,003h,048h,0abh,080h,081h,002h,048h,056h,081h,000h
	defb 048h,031h,002h,048h,016h,0ffh
seq_b63e:
	defb 041h,029h,068h,002h,029h,090h,081h,002h,029h,032h,000h,029h,02fh,041h,029h,068h
	defb 003h,029h,0aeh,000h,029h,033h,0ffh
seq_b655:
	defb 042h,057h,06eh,001h,057h,0abh,083h,002h,057h,03bh,040h,057h,038h,003h,057h,0aah
	defb 0ffh
seq_b666:
	defb 003h,057h,035h,081h,000h,057h,02ch,043h,057h,066h,001h,057h,0afh,083h,002h,057h
	defb 037h,000h,057h,077h,002h,057h,017h,0ffh
seq_b67e:
	defb 000h,067h,090h,082h,083h,040h,067h,021h,001h,067h,072h,083h,082h,041h,067h,0a7h
	defb 0ffh
seq_b68f:
	defb 001h,067h,073h,082h,041h,067h,08eh,003h,067h,066h,002h,067h,03dh,001h,067h,0b1h
	defb 000h,067h,020h,0ffh
seq_b6a3:
	defb 000h,016h,05dh,003h,016h,03eh,080h,003h,016h,071h,041h,016h,09ch,002h,016h,017h
	defb 0ffh
seq_b6b4:
	defb 003h,017h,04fh,041h,017h,074h,000h,017h,059h,083h,002h,016h,0a7h,0ffh
seq_b6c2:
	defb 041h,018h,073h,000h,018h,05ah,083h,042h,017h,077h,041h,017h,078h,000h,017h,05ah
	defb 003h,018h,032h,0ffh
seq_b6d6:
	defb 001h,018h,0aeh,042h,018h,06bh,000h,018h,088h,001h,018h,0aeh,042h,018h,036h,003h
	defb 018h,0a7h,000h,018h,05fh,082h,0ffh
seq_b6ed:
	defb 041h,018h,061h,000h,018h,05ch,083h,0ffh
seq_b6f5:
	defb 002h,037h,05ch,040h,037h,03eh,041h,037h,07bh,043h,037h,098h,0ffh
seq_b702:
	defb 003h,037h,055h,080h,002h,037h,023h,080h,0ffh
seq_b70b:
	defb 003h,049h,056h,080h,043h,04ah,085h,042h,048h,01dh,0ffh
seq_b716:
	defb 001h,05ah,06ch,082h,001h,04ah,091h,042h,04ah,06bh,003h,04ah,0a9h,000h,05ah,033h
	defb 082h,000h,06ah,039h,0ffh
seq_b72b:
	defb 003h,068h,032h,001h,058h,056h,003h,058h,052h,001h,048h,053h,083h,002h,048h,017h
	defb 000h,068h,05fh,0ffh
seq_b73f:
	defb 001h,049h,026h,002h,049h,026h,081h,002h,048h,072h,040h,058h,075h,003h,059h,02eh
	defb 0ffh
seq_b750:
	defb 002h,059h,072h,081h,000h,069h,092h,082h,003h,06ah,06fh,080h,041h,05ah,073h,0ffh
seq_b760:
	defb 002h,069h,094h,041h,059h,048h,003h,05ah,041h,041h,05ah,073h,000h,05ah,050h,003h
	defb 05ah,04eh,000h,06ah,0b4h,0ffh
seq_b776:
	defb 001h,059h,028h,002h,058h,072h,081h,002h,058h,050h,000h,068h,02ch,002h,068h,01dh
	defb 003h,068h,04dh,001h,058h,027h,003h,059h,00dh,000h,069h,079h,0ffh
seq_b793:
	defb 001h,069h,068h,003h,06ah,02eh,000h,06ah,03dh,083h,001h,06ah,068h,002h,069h,051h
	defb 000h,069h,02ch,082h,0ffh
seq_b7a8:
	defb 001h,064h,068h,002h,064h,029h,081h,002h,064h,013h,000h,064h,02eh,001h,064h,068h
	defb 003h,064h,08fh,000h,064h,020h,0ffh
seq_b7bf:
	defb 003h,064h,0a3h,080h,002h,064h,019h,0ffh
seq_b7c7:
	defb 043h,017h,0a0h,042h,017h,020h,0ffh
seq_b7ce:
	defb 001h,017h,079h,080h,002h,017h,019h,041h,017h,0a0h,000h,017h,079h,003h,017h,0adh
	defb 000h,017h,050h,0ffh
seq_b7e2:
	defb 003h,049h,080h,081h,002h,049h,050h,081h,0ffh
seq_b7eb:
	defb 000h,038h,095h,003h,038h,08bh,000h,048h,075h,042h,048h,034h,001h,038h,095h,003h
	defb 038h,064h,041h,028h,03ah,0ffh
seq_b801:
	defb 002h,048h,033h,000h,048h,051h,002h,046h,017h,001h,026h,0a8h,003h,027h,0aah,000h
	defb 047h,0afh,002h,046h,057h,001h,026h,047h,003h,027h,06bh,000h,037h,0afh,002h,036h
	defb 093h,000h,036h,030h,003h,037h,00ah,001h,037h,047h,003h,037h,06ah,002h,037h,015h
	defb 000h,037h,02eh,002h,036h,095h,001h,036h,0a3h,003h,037h,06bh,001h,027h,047h,002h
	defb 026h,054h,000h,046h,0aeh,003h,047h,0ach,001h,027h,0a8h,002h,026h,015h,000h,046h
	defb 04eh,003h,048h,02ch,001h,048h,063h,003h,048h,08fh,0ffh
seq_b85c:
	defb 001h,047h,04fh,002h,046h,016h,001h,026h,0adh,003h,027h,0aah,000h,047h,0b0h,002h
	defb 046h,056h,001h,026h,052h,003h,027h,06bh,000h,037h,0b2h,002h,036h,094h,000h,036h
	defb 032h,003h,037h,00bh,001h,037h,050h,003h,037h,05eh,002h,037h,015h,000h,037h,034h
	defb 002h,036h,096h,001h,036h,0aeh,003h,037h,06bh,001h,027h,052h,002h,026h,055h,000h
	defb 046h,0afh,003h,047h,0ach,001h,027h,0adh,002h,026h,013h,000h,046h,053h,003h,047h
	defb 02eh,000h,047h,02ch,0ffh
seq_b8b1:
	defb 002h,046h,017h,001h,026h,0b0h,003h,027h,0ach,000h,047h,0b5h,002h,046h,056h,001h
	defb 026h,04dh,003h,027h,06bh,000h,037h,0b7h,002h,036h,096h,000h,036h,03ch,003h,037h
	defb 00ah,001h,037h,057h,003h,037h,041h,002h,037h,013h,000h,037h,03ch,002h,036h,096h
	defb 001h,036h,0afh,003h,037h,06bh,001h,027h,048h,002h,026h,055h,000h,046h,0b5h,003h
	defb 047h,0abh,001h,027h,0afh,002h,026h,015h,000h,046h,05bh,003h,046h,040h,0ffh
seq_b900:
	defb 003h,017h,0adh,080h,001h,017h,0b0h,002h,017h,013h,000h,017h,079h,043h,017h,050h
	defb 002h,017h,013h,080h,001h,017h,0b0h,003h,017h,0afh,000h,017h,079h,042h,017h,088h
	defb 0ffh
seq_b921:
	defb 002h,037h,014h,080h,003h,037h,0aeh,002h,037h,070h,0ffh
seq_b92c:
	defb 001h,047h,054h,082h,043h,047h,08ch,001h,047h,0afh,082h,001h,037h,053h,082h,000h
	defb 047h,054h,002h,047h,053h,040h,057h,0aah,0ffh
seq_b945:
	defb 000h,057h,04fh,003h,058h,054h,041h,058h,089h,002h,058h,097h,001h,058h,0adh,002h
	defb 058h,02eh,000h,058h,065h,002h,057h,019h,001h,057h,089h,002h,057h,010h,0ffh
seq_b964:
	defb 001h,048h,0ach,080h,042h,047h,0a2h,003h,048h,06ch,000h,048h,05bh,082h,001h,048h
	defb 080h,0ffh
seq_tab_b976:
	defw seq_b995,seq_b9a8,seq_b9b5,seq_b9c5,seq_b9cc,seq_b9d3,seq_b9da,seq_b9e1
	defw seq_b9e8,seq_b9ef,seq_b9f6,seq_b98e
seq_b98e:
	defb 002h,025h,069h,003h,025h,0a6h,0ffh
seq_b995:
	defb 001h,027h,055h,002h,026h,0abh,000h,036h,04bh,001h,026h,055h,003h,027h,015h,000h
	defb 027h,02ch,0ffh
seq_b9a8:
	defb 002h,046h,076h,001h,046h,0afh,000h,046h,06eh,003h,047h,04eh,0ffh
seq_b9b5:
	defb 002h,0b5h,07eh,000h,0b5h,025h,003h,0b5h,0a5h,001h,0b5h,04dh,003h,0b6h,05dh,0ffh
seq_b9c5:
	defb 001h,0c7h,0ach,000h,0c7h,029h,0ffh
seq_b9cc:
	defb 002h,0b9h,013h,003h,0b9h,08ch,0ffh
seq_b9d3:
	defb 001h,028h,056h,000h,028h,04ah,0ffh
seq_b9da:
	defb 002h,019h,07ch,003h,019h,0a1h,0ffh
seq_b9e1:
	defb 002h,038h,019h,003h,038h,0a9h,0ffh
seq_b9e8:
	defb 003h,038h,08ch,002h,037h,010h,0ffh
seq_b9ef:
	defb 002h,047h,010h,003h,048h,0ach,0ffh
seq_b9f6:
	defb 003h,048h,0a8h,002h,047h,010h,0ffh
list_tab_b9fd:
	defw list_tab_ba37,list_tab_ba47,list_tab_ba47,list_tab_ba3f,list_tab_ba3f,list_tab_ba37,list_tab_ba3f,list_tab_ba37
	defw list_tab_ba37,list_tab_ba37,list_tab_ba5f,list_tab_ba37,00000h,00000h,00000h,list_tab_ba57
	defw list_tab_ba5b,list_tab_ba6f,list_tab_ba53,list_tab_ba73,list_tab_ba6b,list_tab_ba6b,list_tab_ba69,list_tab_ba4f
	defw list_tab_ba4f
; BA2Fh. Kind 1 with alt_guard_sprites set.
list_tab_ba2f:
	defw list_bb35,list_bb3e,list_bab2,list_bab5
list_tab_ba37:
	defw list_ba97,list_baa4,list_bab2,list_bab5
list_tab_ba3f:
	defw list_bb35,list_bb3e,list_bab2,list_bab5
list_tab_ba47:
	defw list_ba97,list_baab,list_bab2,list_bab5
list_tab_ba4f:
	defw list_bab8,list_bb17
list_tab_ba53:
	defw list_bab8,list_babb
list_tab_ba57:
	defw list_bac1,list_bad2
list_tab_ba5b:
	defw list_bae4,list_baf2
list_tab_ba5f:
	defw list_baff,list_bb0a,list_bb14,list_bab5,list_babe
list_tab_ba69:
	defw list_babe
; kind_camera and kind_pigeon. White, then the grey body.
list_tab_ba6b:
	defw list_bab8,list_bb17
list_tab_ba6f:
	defw list_bab2,list_bab5
list_tab_ba73:
	defw list_bab8,list_bb17,list_bab8,list_bb17,list_bab8,list_bb17,list_bb14,list_bab5
	defw list_bb14,list_bab5,list_bb14,list_bab5,list_bb14,list_bab5,list_bb14,list_bab5
	defw list_bb14,list_bab5
list_ba97:
	defb 081h,003h,003h,007h,002h,00bh,004h,003h,003h,00bh,003h,003h,000h
list_baa4:
	defb 081h,04ch,003h,04ah,00ch,04ch,000h
list_baab:
	defb 081h,04ch,003h,04eh,00ch,04ch,000h
list_bab2:
	defb 010h,003h,000h
list_bab5:
	defb 010h,04ch,000h
list_bab8:
	defb 010h,007h,000h
list_babb:
	defb 010h,049h,000h
list_babe:
	defb 010h,00fh,000h
list_bac1:
	defb 003h,00dh,08dh,003h,00bh,003h,007h,007h,00bh,009h,00ch,00ch,00bh,00dh,00dh,000h
	defb 000h
list_bad2:
	defb 083h,04eh,04ah,04ah,003h,04ch,002h,04bh,084h,04ch,04eh,04bh,04bh,003h,04eh,081h
	defb 040h,000h
list_bae4:
	defb 005h,00bh,003h,007h,002h,00ah,086h,003h,00bh,00bh,00ah,00bh,000h,000h
list_baf2:
	defb 006h,04ch,002h,04ah,002h,047h,003h,04ch,083h,04dh,04ch,040h,000h
list_baff:
	defb 081h,00bh,003h,007h,002h,00bh,002h,007h,008h,00bh,000h
list_bb0a:
	defb 081h,04ch,003h,04ah,082h,04ch,047h,00ah,04ch,000h
list_bb14:
	defb 010h,00bh,000h
list_bb17:
	defb 010h,048h,000h
; BB1Ah, BB2Ch. Color rows of the two follower_b sprites. pat_follower_b unpacks them.
follower_b_colors_a:
	defb 085h,007h,00bh,007h,007h,00bh,00bh,007h,086h,048h,04ch,04bh,04ch,04ch,04bh
	defb 00ah,048h,000h
follower_b_colors_b:
	defb 00ah,007h,006h,003h,00ah,048h,006h,04ch,000h
list_bb35:
	defb 008h,007h,002h,003h,003h,00bh,003h,003h,000h
list_bb3e:
	defb 004h,048h,081h,04ah,003h,048h,008h,04ch,000h
list_bb47:
	defb 008h,00bh,083h,007h,00bh,007h,003h
	defb 00bh,002h,003h,004h,04ch,081h,04eh,004h,04ch,084h,047h,048h,047h,047h,003h,04ch
	defb 000h
list_bb5f:
	defb 010h,003h,010h,04ch,000h
list_bb64:
	defb 003h,000h,006h,00bh,002h,007h,085h,00bh,007h,00bh
	defb 007h,007h,003h,040h,003h,04ch,081h,04eh,004h,04ch,085h,047h,04ch,04ch,048h,048h
	defb 000h
list_bb7f:
	defb 088h,00dh,00bh,00bh,00dh,00dh,00bh,003h,00bh,003h,00dh,004h,00bh,08ah,00dh
	defb 04eh,04ch,04ch,04bh,04bh,04ch,04ch,04eh,04bh,004h,04eh,083h,04ch,04eh,04bh,000h
list_bb9e:
	defb 008h,00dh,008h,003h,003h,043h,006h,04eh,007h,04ch,000h
; BBA9h. One track list per pager. Pagers 0Eh through 13h point at
; cutscene_tick. Those areas do not spawn a camera.
camera_tab:
	defw camera_1f,camera_1f,camera_3f,camera_3f,camera_4f,camera_b1,camera_rear,camera_rear
	defw camera_rear,camera_rear,camera_rear,camera_t20,camera_t20,camera_t20,cutscene_tick,cutscene_tick
	defw cutscene_tick,cutscene_tick,cutscene_tick,cutscene_tick
; Pagers 0 and 1. Zanzibar 1F spawns both.
; Screen 0Eh, cell (4,5). Y 79h to 40h at X 1Ch. Looks right.
camera_1f:
	defb 079h,01ch,004h,005h,040h,01ch,004h,005h,000h,003h
; Screen 0Ah, cell (3,6), down onto screen 05h, cell (2,6). X 83h. Looks left.
	defb 029h,083h,003h,006h,03ah,083h,002h,006h,001h,002h
; Pagers 2 and 3. Zanzibar 3F spawns both. The first reverses X.
; Screen 07h, cell (2,9). X 10h to B0h at Y 1Eh. Looks down.
camera_3f:
	defb 01eh,010h,002h,009h,01eh,0b0h,002h,009h,003h,001h
; Screen 14h, cell (5,9). Y 20h to B0h at X A7h. Looks left.
	defb 020h,0a7h,005h,009h,0b0h,0a7h,005h,009h,001h,002h
; Pager 4. Zanzibar 4F.
; Screen 15h, cell (5,6). Y 50h to 18h at X 87h, the right wall. Looks left.
camera_4f:
	defb 050h,087h,005h,006h,018h,087h,005h,006h,000h,002h
; Screen 0Dh, cell (3,8), up onto screen 12h, cell (4,8). X 1Bh. Looks right.
	defb 0b0h,01bh,003h,008h,018h,01bh,004h,008h,000h,003h
; Pager 5. Zanzibar B1.
; Screen 06h, cell (4,6), down onto screen 03h, cell (3,6). X 9Bh. Looks right.
camera_b1:
	defb 01bh,09bh,004h,006h,03bh,09bh,003h,006h,001h,003h
; Screen 00h, cell (2,6). Y 12h to 79h at X 1Bh. Looks right.
	defb 012h,01bh,002h,006h,079h,01bh,002h,006h,001h,003h
; Screen 03h, cell (3,6), down onto screen 00h, cell (2,6). X 9Bh. Looks right.
	defb 090h,09bh,003h,006h,070h,09bh,002h,006h,001h,003h
; Pagers 06h through 0Ah. gfx_id 31h arms both, on tower rear screen 01h, cell (1,7).
; Y 15h to 7Ah at X 1Ah. Looks right.
camera_rear:
	defb 015h,01ah,001h,007h,07ah,01ah,001h,007h,001h,003h
; Y 5Ah to 15h at X A9h. Looks left.
	defb 05ah,0a9h,001h,007h,015h,0a9h,001h,007h,000h,002h
; Pagers 0Bh through 0Dh. Tower floor 20 spawns both, and they reverse X.
; Screen 02h, cell (4,6), right onto screen 03h, cell (4,7). Y 1Eh. Looks down.
camera_t20:
	defb 01eh,089h,004h,006h,01eh,039h,004h,007h,003h,001h
; Screen 04h, cell (4,8), left onto screen 03h, cell (4,7). Y 7Eh. Looks down.
	defb 07eh,020h,004h,008h,07eh,0a9h,004h,007h,002h,001h
; BC53h. The truck ride. seq_id 6 runs this once a frame, from b06, in place
; of the live frame. cutscene_step advances the ride. While cutscene_on is
; set it draws the sprite pair and the lists with cutscene_draw.
cutscene_tick:
	call cutscene_step
	ld a,(cutscene_on)
	or a
	ret z
	jp cutscene_draw
; BC5Eh. Dispatches cutscene_state.
cutscene_step:
	ld a,(cutscene_state)
	call dispatch_a
	defw cutscene_init,cutscene_set_y,cutscene_box_a,cutscene_box_a_end,cutscene_shake,cutscene_box_b,cutscene_box_b_end,cutscene_scroll
	defw cutscene_end
; BC76h. Step 0. Sets cutscene_y to FFh and landing_belt_due to 1, redraws the picture,
; draws the frame, and sets pos_y to A8h and pos_x to 60h. landing_belt_due stays set
; for the whole ride, because b06 does not run the belt handler. The first
; live frame after the ride clears it and scans. A8h is below room 32's
; belt, whose Y1 is 9Bh.
cutscene_init:
	ld a,0ffh
	ld (cutscene_y),a
	ld hl,landing_belt_due
	ld (hl),001h
	call screen_off
	call draw_7118_08
	call clear_sprites
	call clear_sat
	call map_08
	call colors_08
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
	call fill_ee_08
	call draw_frame
	call strip_in
	call vdp_wait
	call screen_on
; BCB6h. Adds 1 to cutscene_state.
cutscene_next:
	ld hl,cutscene_state
	inc (hl)
	ret
; BCBBh. Step 1. Sets cutscene_y to 70h and goes to the next step.
cutscene_set_y:
	ld a,070h
	ld (cutscene_y),a
	jr cutscene_next
; BCC2h. Step 2. Saves the 60h by 10h strip at (30h, 24h), draws the box there, blits cutscene_text_a at (28h, 38h), sets cutscene_wait to 40h and goes to the next step.
cutscene_box_a:
	ld hl,03024h
	ld bc,06010h
	push hl
	push bc
	call cutscene_box_save
	pop bc
	pop hl
	call cutscene_box_draw
	ld hl,cutscene_text_a
	ld de,03828h
	call list_blit
	ld hl,cutscene_wait
	ld (hl),040h
	jr cutscene_next
; BCE2h. Copies the box strip at HL to (30h, E0h), on vram_page bit 0.
cutscene_box_save:
	ld de,030e0h
	ld a,(vram_page)
	and 001h
; BCEAh. Runs the HMMM for cutscene_box_save and cutscene_box_restore.
cutscene_box_copy:
	jp hmmm
; BCEDh. Copies the saved strip at (30h, E0h) back to (30h, 24h) on the other page.
cutscene_box_restore:
	ld de,03024h
	ld hl,030e0h
	ld bc,06010h
	ld a,(vram_page)
	rlca
	rlca
	and 00ch
	jr cutscene_box_copy
; BCFFh. Fills the box HL, BC with 99h and outlines it in color 7.
cutscene_box_draw:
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
; BD14h. Text list for cutscene_box_a.
cutscene_text_a:
	defb 026h,026h,05ch,0e6h,026h,071h,037h,02ch,04eh,0e0h,0ffh
; BD1Fh. Step 3. Counts cutscene_wait down. At 0 it restores the strip, calls 06AB7h, reloads cutscene_wait with F0h and goes to the next step.
cutscene_box_a_end:
	ld hl,cutscene_wait
	dec (hl)
	ret nz
	ld hl,cutscene_wait
	ld (hl),0f0h
	call cutscene_box_restore
	call sfx_truck_move
	jp cutscene_next
; BD32h. Step 4. Writes cutscene_shake_value to R#18 each frame. When cutscene_wait runs out it clears R#18, calls 06ABBh and goes to the next step.
cutscene_shake:
	call cutscene_shake_value
	ld hl,cutscene_wait
	dec (hl)
	ret nz
	ld b,000h
	call cutscene_set_r18
	call sfx_truck_stop
	jp cutscene_next
; BD45h. B is bit 0 of tick, moved to bit 6.
cutscene_shake_value:
	ld a,(tick)
	rra
	and 001h
	rrca
	rrca
	ld b,a
; BD4Eh. Writes B to R#18.
cutscene_set_r18:
	ld c,012h
	jp WRTVDP
; BD53h. Step 5. Like cutscene_box_a with cutscene_text_b at (48h, 28h).
cutscene_box_b:
	ld hl,03024h
	ld bc,06010h
	push hl
	push bc
	call cutscene_box_save
	pop bc
	pop hl
	call cutscene_box_draw
	ld hl,cutscene_text_b
	ld de,04828h
	call list_blit
	ld hl,cutscene_wait
	ld (hl),040h
	jp cutscene_next
; BD74h. Text list for cutscene_box_b.
cutscene_text_b:
	defb 036h,026h,034h,05ch,0e0h,0ffh
; BD7Ah. Step 6. Counts cutscene_wait down, restores the strip and goes to the next step.
cutscene_box_b_end:
	ld hl,cutscene_wait
	dec (hl)
	ret nz
	call cutscene_box_restore
	jp cutscene_next
; BD85h. Step 7. Flips the frame every 8 ticks, adds 1 to cutscene_y and cutscene_follow. At B8h it sets cutscene_wait to 40h and goes to the next step.
cutscene_scroll:
	call cutscene_flip_frame
	ld hl,cutscene_y
	inc (hl)
	call cutscene_follow
	ld a,(hl)
	cp 0b8h
	ret c
	ld hl,cutscene_wait
	ld (hl),040h
	jp cutscene_next
; BD9Bh. Adds 1 to pos_y when it is more than 16h below cutscene_y.
cutscene_follow:
	ld a,(pos_y)
	sub 016h
	cp (hl)
	ret nc
	ld hl,pos_y
	inc (hl)
	ret
; BDA7h. Step 8. Counts cutscene_wait down. At 0 it clears cutscene_on and
; sets cutscene_y to FFh. gfx_id 32h, the room the belt just left, lands on
; the tower rear. Any other departure lands on the tower exterior. Both
; points sit in the belt at that screen, and landing_belt_due is still set, so the
; next live frame takes it. The rear belt steps him off. The exterior belt
; is mode 0, which warps on to tower floor 1 screen 02.
cutscene_end:
	ld hl,cutscene_wait
	dec (hl)
	ret nz
	xor a
	ld (cutscene_on),a
	ld a,0ffh
	ld (cutscene_y),a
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
	jp set_pager_08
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
	call set_pager_08
	ld hl,00c30h
	ld (entry_pos),hl
	ld a,004h
	ld (entry_dir),a
	ret
; BDFAh. Changes the foot of the person in the cutscene every 8 ticks.
cutscene_flip_frame:
	ld a,(tick)
	and 007h
	ret nz
	ld a,(walker_frame)
	xor 001h
	ld (walker_frame),a
	ret
; BE09h. Draws the cutscene sprites with cutscene_sprites, then falls into cutscene_lists.
cutscene_draw:
	call cutscene_sprites
	jr cutscene_lists
; BE0Eh. Puts the sprite pair at X 58h, Y cutscene_y minus 20h, and one 10h lower, offset by 8 in X when walker_frame is set.
cutscene_sprites:
	ld hl,sprite_attr+040h
	ld a,(cutscene_y)
	sub 020h
	ld e,a
	ld d,058h
	ld c,058h
	call put_sprite
	call put_edc
	ld a,e
	add a,010h
	ld e,a
	ld a,(walker_frame)
	or a
	jr z,cutscene_sprite_x
	ld a,008h
cutscene_sprite_x:
	add a,c
	ld c,a
	call put_edc
	jp put_edc
; BE35h. Blits list_ba97, list_baa4, list_bab2 and list_bab5 to the tables at DB00h to DB30h, then again to DB40h to DB70h with call 08DE8h.
cutscene_lists:
	ld de,list_ba97
	ld hl,sprite_color+0100h
	call unpack_08_08
	ld de,list_baa4
	ld hl,sprite_color+0110h
	call unpack_08_08
	ld de,list_bab2
	ld hl,sprite_color+0120h
	call unpack_08_08
	ld de,list_bab5
	ld hl,sprite_color+0130h
	call unpack_08_08
	ld de,list_ba97
	ld hl,sprite_color+0140h
	call unpack_08_08
	ld de,list_baa4
	ld hl,sprite_color+0150h
	call unpack_08_08
	ld de,list_bab2
	ld hl,sprite_color+0160h
	call unpack_08_08
	ld de,list_bab5
	ld hl,sprite_color+0170h
	jp unpack_08_08
; BE7Dh. Coarse slope to an angle. delta_xy indexes it with |dy|'s top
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
curve_bf7d:
	defb 000h,006h,00ch,012h,019h,01fh,026h,02ch,032h,038h,03eh,044h,04ah,050h,056h,05ch
	defb 062h,068h,06dh,073h,079h,07eh,084h,089h,08eh,093h,099h,09eh,0a2h,0a7h,0ach,0b1h
	defb 0b5h,0b9h,0beh,0c2h,0c6h,0cah,0ceh,0d1h,0d5h,0d8h,0dch,0dfh,0e2h,0e5h,0e7h,0eah
	defb 0edh,0efh,0f1h,0f3h,0f5h,0f7h,0f8h,0fah,0fbh,0fch,0fdh,0feh,0feh,0ffh,0ffh,0ffh
	defb 000h,001h,0f7h,000h,0ddh,000h,0b5h,000h,080h,000h,042h,000h,000h,000h,0beh,0ffh
	defb 080h,0ffh,04bh,0ffh,023h,0ffh,009h,0ffh,000h,0ffh,009h,0ffh,023h,0ffh,04bh,0ffh
	defb 080h,0ffh,0beh,0ffh,000h,000h,042h,000h,080h,000h,0b5h,000h,0ddh,000h,0f7h,000h
	defb 000h,001h,0f7h,000h,0ddh,000h,0b5h,000h,080h,000h,042h,000h
	ret nz
	ld hl,0d8a4h
	jp bank_0a.hud_slot_clear
