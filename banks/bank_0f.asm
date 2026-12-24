; Bank 0F at A000h. page_a000_0f maps this window.


; A000h. Loads the doors of this screen and draws them.
doors_load_step:
	call doors_load
	jr doors_step
; A005h. The same on a new screen: door_flags count down first.
doors_update:
	call doors_clear_all
doors_step:
	ld a,(split_on)
	and a
	ret nz
	ld ix,doors
	ld b,008h
doors_loop:
	push bc
	ld a,(ix+door.kind)
	and a
	jr z,door_closed
	ld a,(ix+door.state)
	cp 002h
	jr z,door_open_now
	ld a,(ix+door.id)
	ld hl,door_flags
	call add_hl_a
	ld a,(hl)
	and a
	jr z,door_closed
door_open_now:
	call door_open_draw
	ld a,002h
	jr door_set_state
; A035h. A is 0: shut.
door_closed:
	ld (ix+door.state),a
	call door_draw_closed
	jr doors_next
; A03Dh. A is 2: open.
door_set_state:
	ld (ix+door.state),a
doors_next:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz doors_loop
	ret
; A049h. Counts door_flags down, then loads.
doors_clear_all:
	call door_flags_tick
; A04Ch. Clears doors and fills a slot from each record of this screen, from
; door_lists_zone or door_lists_room. The story changes some: Natasha dead opens the
; women's toilet, and three boss_progress bytes take the card off a door.
doors_load:
	ld hl,doors
	ld bc,0007fh
	call fill_byte
	ld a,(gfx_id)
	and a
	ld hl,door_lists_room-2
	jr nz,doors_list_pick
	ld hl,door_lists_zone
	ld a,(pager_index)
doors_list_pick:
	call lookup_word
	ld ix,doors
doors_load_loop:
	ld a,(hl)
	inc a
	ret z
	ld a,(screen_id)
	cp (hl)
	jp nz,door_load_skip
	push hl
	inc hl
	push ix
	pop de
	ldi
	inc de
	ldi
	ldi
	ldi
	ldi
	call door_size_set
	pop hl
	ld a,(pager_index)
	cp 008h
	jr nz,door_load_special
	ld a,(ix+door.id)
	and a
	jr nz,door_load_special
	ld a,(story_flags+(story_natasha_dead>>3))
	and 080h>>(story_natasha_dead&7)
	jr nz,door_load_special
	ld (ix+door.state),002h
door_load_special:
	ld a,(gfx_id)
	ld b,a
	cp 018h
	jr nz,door_load_kind_0c
	ld a,(ix+door.id)
	cp 01ch
	jr nz,door_load_kind_0c
	ld a,(story_flags+(story_natasha_dead>>3))
	and 080h>>(story_natasha_dead&7)
	jr nz,door_unlock_a
door_load_kind_0c:
	ld a,(ix+door.kind)
	cp 00ch
	jr nz,door_load_gfx_29
	ld a,(story_flags+(story_natasha_dead>>3))
	and 080h>>(story_natasha_dead&7)
	jr nz,door_unlock_a
	ld a,(natasha_away)
	and a
	jr z,door_load_gfx_29
door_unlock_a:
	ld (ix+door.card),000h
door_load_gfx_29:
	ld a,b
	cp 029h
	jr nz,door_load_pager
	ld a,(screen_id)
	cp 002h
	jr nz,door_load_pager
	ld a,(running_man_door_gone)
	and a
	jr z,door_load_pager
	ld (ix+door.kind),000h
door_load_pager:
	ld a,(pager_index)
	cp 00eh
	jr z,door_load_p0e
	cp 013h
	jr z,door_load_p13
	cp 012h
	jr z,door_load_p12
	jr door_load_next
; A0F6h. boss_progress+5 other than FFh takes the other path. FFh unlocks the
; door. roadblock_load skips the floor-30 lines on that same value.
door_load_p0e:
	ld a,(boss_progress+5)
	inc a
	jr nz,door_load_next
	jr door_unlock_b
; A0FEh. boss_progress+4 other than FFh takes the other path.
door_load_p13:
	ld a,(boss_progress+4)
	inc a
	jr nz,door_load_next
	ld a,(ix+door.id)
	cp 002h
	jr nc,door_load_next
	jr door_unlock_b
; A10Dh. boss_progress+9 other than FFh takes the other path.
door_load_p12:
	ld a,(boss_progress+9)
	inc a
	jr nz,door_load_next
	ld a,(ix+door.id)
	cp 013h
	jr nz,door_load_next
door_unlock_b:
	ld (ix+door.card),000h
door_load_next:
	ld de,00010h
	add ix,de
door_load_skip:
	ld a,006h
	call add_hl_a
	jp doors_load_loop
; A12Bh. Kinds 3 and 4 are drawn as 7 pieces, unless the screen is dark.
door_draw_closed:
	call door_draw_gate
	ret c
	ld a,(ix+door.kind)
	sub 003h
	cp 002h
	ret nc
	and a
	ld hl,src_x_a
	jr z,door_draw_pick
	ld hl,src_x_b
door_draw_pick:
	ld e,(ix+door.pos_y)
	ld a,(ix+door.pos_x)
	and 0f8h
	ld d,a
	ld b,007h
door_draw_loop:
	push hl
	push de
	push bc
	ld h,(hl)
	ld l,078h
	ld bc,00808h
	ld a,(vram_page)
	xor 001h
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	call lmmm
	pop bc
	pop de
	pop hl
	inc hl
	ld a,e
	add a,008h
	ld e,a
	djnz door_draw_loop
	ret
; A16Dh. Source X of the 7 pieces that door_draw_closed copies for kind 3 (the other list is for kind 4).
src_x_a:
	defb 088h,098h,0e8h,0d8h,0a8h,0b8h,0c8h
src_x_b:
	defb 080h,090h,0e0h,0d0h,0a0h,0b0h,0c0h
; A17Bh. equipped_item of 3 takes the other path.
door_draw_gate:
	ld a,(equipped_item)
	cp 003h
	jr z,carry_clear
	ld a,(screen_id)
	ld b,a
	ld a,(pager_index)
	sub 003h
	jr z,door_draw_gate_b
	dec a
	jr nz,carry_clear
	ld a,b
	cp 00eh
	jr nz,carry_clear
	ld a,(dark_4f_0e)
	and a
	ret z
	scf
	ret
; A19Ch. Returns when B is set.
door_draw_gate_b:
	ld a,b
	and a
	ret nz
	ld a,(dark_3f_00)
	and a
	ret z
	scf
	ret
; A1A6h. Clears carry and returns.
carry_clear:
	or a
	ret
; A1A8h. height and width from door_sizes.
door_size_set:
	ld a,(ix+door.kind)
	ld hl,door_sizes-2
	call lookup_word
	ld (ix+door.height),l
	ld (ix+door.width),h
	ret
; A1B8h. Height and width in pixels of each kind of door, index base 1.
door_sizes:
	defb 020h,018h
	defb 008h,018h
	defb 020h,008h
	defb 020h,008h
	defb 020h,030h
	defb 008h,030h
	defb 01ah,018h
	defb 008h,020h
	defb 01eh,018h
	defb 01ch,020h
	defb 020h,018h
	defb 020h,018h
	defb 020h,018h
	defb 008h,050h
	defb 008h,028h
	defb 008h,020h
	defb 020h,020h
	defb 010h,020h
	defb 020h,018h
	defb 008h,070h
	defb 01eh,019h
; A1E2h. Takes one off every flag, except 0 and FFh.
door_flags_tick:
	ld hl,door_flags
	ld b,080h
door_flags_tick_loop:
	ld a,(hl)
	and a
	jr z,door_flags_tick_next
	inc a
	jr z,door_flags_tick_next
	dec (hl)
door_flags_tick_next:
	inc hl
	djnz door_flags_tick_loop
	ret
; A1F3h. Draws an open door, by its kind.
door_open_draw:
	ld a,(ix+door.kind)
	dec a
	call dispatch_a
	defw door_erase,door_erase,door_frame_1,door_frame_ff,door_erase,door_erase,door_bar_draw,door_erase
	defw door_erase,door_erase,door_erase,door_erase,door_flip_draw,door_none,door_erase,door_erase
	defw door_erase,door_erase,door_erase,door_none,door_erase
door_flip_draw:
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call door_xy
	ex de,hl
	call door_picture_draw
	pop af
	pop hl
	ld (hl),a
	ret
; A238h. C is height and B is width.
door_erase:
	ld c,(ix+door.height)
	ld b,(ix+door.width)
	call rect_fill_other
door_erase_map:
	call door_xy
	ld a,(ix+door.width)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	ld a,(ix+door.height)
	sub 008h
	jp door_map_fill
; A255h. Loads pos_y and pos_x, then uses the other page.
rect_fill_other:
	call door_xy
; A258h. D is vram_page with bit 0 flipped.
rect_fill_other_hl:
	ld a,(vram_page)
	xor 001h
	ld d,a
	ld a,0ffh
	jp hmmv
; A263h. L is pos_y and H is pos_x.
door_xy:
	ld l,(ix+door.pos_y)
	ld h,(ix+door.pos_x)
	ret
; A26Ah. E is 1, then it draws from pos_y and pos_x.
door_frame_1:
	ld e,001h
	call door_frame_box
	call door_xy
	xor a
	jp door_hgt_clear
; A276h. C is 0Fh and D is 8. The position is pos_y and pos_x.
door_frame_box:
	call door_xy
	ld c,00fh
	ld d,008h
door_frame_loop:
	push hl
	push de
	push bc
	ld a,d
	dec a
	ld de,box_step_tab
	call add_de_a
	ld a,(de)
	ld b,a
	ld a,(vram_page)
	xor 001h
	call line_y
	pop bc
	pop de
	pop hl
	ld a,h
	add a,e
	ld h,a
	ld a,d
	cp 007h
	jr nc,door_frame_next
	inc l
	inc l
	inc l
	inc l
door_frame_next:
	dec d
	jr nz,door_frame_loop
door_none:
	ret
; A2A5h. Step of H for each line of door_frame_box.
box_step_tab:
	defb 024h,028h,02ch,02ch,02ch,02ch,028h,024h
door_frame_ff:
	ld e,0ffh
	call door_frame_box
	call door_xy
	ld a,0ffh
	jp door_hgt_clear
; A2BAh. Adds 3 to H after loading pos_y and pos_x.
door_bar_draw:
	call door_xy
	ld a,h
	add a,003h
	ld h,a
	ld bc,0110fh
	ld d,004h
	ld a,(vram_page)
	xor 001h
door_bar_loop:
	call hline
	inc l
	dec h
	inc b
	inc b
	dec d
	jr nz,door_bar_loop
	ld a,(ix+door.height)
	sub 003h
	ld c,a
	ld b,(ix+door.width)
	call door_xy
	ld a,l
	add a,003h
	ld l,a
	call rect_fill_other_hl
	jp door_erase_map
; A2EBh. Entering a zone: every door is shut, but Zanzibar 2F, 3F and B1 have one door
; into a room that stands open, seen from both sides.
door_flags_reset:
	ld hl,door_flags
	ld bc,0007fh
	call fill_byte
	ld a,(pager_index)
	cp 002h
	ld hl,door_flags+004h
	ld de,door_flags+001h
	jr z,door_flags_set_pair
	cp 003h
	ld de,door_flags+025h
	jr z,door_flags_set_pair
	cp 005h
	ld hl,door_flags+00eh
	ld de,door_flags+01bh
	ret nz
door_flags_set_pair:
	ld a,0ffh
	ld (hl),a
	ld (de),a
	ret
; A316h. Returns when elev_doors_moving is set.
doors_scan_active:
	ld a,(elev_doors_moving)
	and a
	ret nz
	ld a,(edge_id)
	and a
	ret nz
	ld ix,doors
	ld bc,00800h
doors_scan_loop:
	ld a,(ix+door.kind)
	and a
	jr z,doors_scan_next
	push bc
	push ix
	call door_run_kind
	pop ix
	pop bc
	ld a,(ix+door.state)
	dec a
	jr z,door_active_set
	cp 003h
	jr z,door_active_set
doors_scan_next:
	ld de,00010h
	add ix,de
	djnz doors_scan_loop
	ret
; A348h. Stores 1 at door_moving.
door_active_set:
	ld a,001h
	ld (door_moving),a
	push ix
	pop hl
	ld (door_moving_ptr),hl
	ret
; A354h. IX is the word at door_moving_ptr.
door_active_step:
	ld ix,(door_moving_ptr)
	call door_run_kind
	ld a,(ix+door.state)
	dec a
	ret z
	cp 003h
	ret z
	xor a
	ld (door_moving),a
	ret
; A368h. Runs a door, by its kind.
door_run_kind:
	ld a,(ix+door.kind)
	dec a
	call dispatch_a
	defw door_up_run,door_down_run,door_left_run,door_right_run,door_split_up_run,door_split_down_run,door_split_up_b_run,door_split_down_run
	defw door_up_run,door_up_run,door_up_run,door_up_run,door_trigger_run,door_down_b_run,door_down_run,door_down_run
	defw door_split_up_run,door_split_up_run,door_up_run,door_down_b_run,door_up_run
; A399h. Returns when discard_mode is set.
door_card_ok:
	ld a,(discard_mode)
	and a
	ret nz
	ld a,(ix+door.card)
	ld c,a
	and a
	jr nz,door_card_test
	scf
	ret
; A3A7h. The red, blue, and green cards cover levels 1-3, 4-6, and 7-9.
; Cards 1 through 9 match that level. Anything past card 9 fails.
door_card_test:
	ld a,(equipped_item)
	sub equip_red
	cp 00ch
	ret nc
	cp 003h
	jr c,door_card_range
	sub 002h
	cp c
	jr nz,door_card_no
	scf
	ret
; A3BAh. Clears carry and returns.
door_card_no:
	or a
	ret
; A3BCh. Increments A and doubles it.
door_card_range:
	inc a
	ld b,a
	add a,a
	add a,b
	sub c
	cp 003h
	ret
; A3C4h. Kind 0Dh. It does not slide.
door_trigger_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_trigger_wait,door_trigger_draw,door_up_enter,door_enter
door_trigger_wait:
	call door_up_touch
	ret nc
	ld a,(pager_index)
	ld b,01ah
	cp 004h
	jr z,door_trigger_card
	ld b,004h
door_trigger_card:
	ld a,(ix+door.id)
	cp b
	jr nz,door_trigger_open
	ld a,(equipped_item)
	cp equip_brooch
	ret nz
	ld a,(pager_index)
	cp 004h
	ld b,brooch_hot               ; pager 4 wants the sauna key
	jr z,door_trigger_item
	ld b,000h                     ; anywhere else, the freezer key
door_trigger_item:
	ld a,(brooch_frame)
	cp b
	ret nz
	ld a,b
	and a
	jr nz,door_trigger_open
	ld hl,story_flags+(story_cold_key_unused>>3)
	res 7-(story_cold_key_unused&7),(hl)
door_trigger_open:
	ld a,(ix+door.id)
	call door_flag_set
	jp door_next_state
; A40Fh. Loads pos_y and pos_x into DE and calls door_picture_draw.
door_trigger_draw:
	call door_xy
	ex de,hl
	call door_picture_draw
	call sfx_switch
	jp door_up_done
; A41Ch. A door in the wall above.
door_up_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_up_wait,door_up_grow,door_timed,door_enter,door_up_close
door_up_wait:
	call door_up_touch
	ret nc
	ld (ix+door.shut_wait),014h
	call door_flag_open
	call door_xy
	ld c,(ix+door.height)
	ld b,(ix+door.width)
	ld de,0c8d8h
; A443h. Masks vram_page to 3 and jumps to hmmm.
copy_rect_page:
	ld a,(vram_page)
	and 003h
	jp hmmm
; A44Bh. Carry when the door should open: open_now, or he has the card, is not crouched
; and walks up against it.
door_up_touch:
	ld a,(ix+door.open_now)
	and a
	scf
	ret nz
	ld a,(crouched)
	and a
	ret nz
	call door_card_ok
	ret nc
	call pushing_up
	ret nz
	call door_xy
	ld a,(ix+door.kind)
	cp 00ah
	ld b,00ah
	jr nz,door_up_touch_x
	ld b,00eh
door_up_touch_x:
	ld a,(pos_y)
	sub l
	sub (ix+door.height)
	cp b
	ret nc
	ld a,(ix+door.width)
	sub 008h
	ld b,a
	ld a,(pos_x)
	sub h
	sub 004h
	cp b
	ret
; A483h. Returns when anthem_run is set.
door_up_close:
	ld a,(anthem_run)
	and a
	ret nz
door_up_grow:
	ld a,(ix+door.slide)
	add a,a
	ld b,a
	cp (ix+door.width)
	jp nc,door_up_done
	inc (ix+door.slide)
	ld a,(ix+door.state)
	cp 004h
	ld a,b
	jr nz,door_up_grow_rest
	sub 018h
	neg
door_up_grow_rest:
	ld b,a
	ret z
	call door_xy
	add a,h
	ld d,a
	ld e,l
	ld a,(ix+door.width)
	sub b
	ret z
	ret c
	ld b,a
	ld c,(ix+door.height)
	ld hl,0c6d8h
	ld a,(vram_page)
	rrca
	rrca
	rrca
	rrca
	and 030h
	jp lmmm
; A4C3h. An open door that shuts by itself: the toilets, and the sauna's (13h) while
; there is no alert. shut_wait counts down. Then the flag goes to 0 and the state to 4.
door_timed:
	ld a,(ix+door.kind)
	cp 00bh
	jr z,door_timed_count
	cp 00ch
	jr z,door_timed_count
	cp 013h
	jr nz,door_up_enter
	ld a,(phase)
	and a
	jr nz,door_up_enter
door_timed_count:
	dec (ix+door.shut_wait)
	jr nz,door_up_enter
	ld (ix+door.slide),000h
	call door_tiles_draw
	ld (ix+door.state),004h
	ld a,(ix+door.id)
	ld hl,door_flags
	call add_hl_a
	ld (hl),000h
	ret
; A4F4h. Calls the dir step and returns when that is NZ.
door_up_enter:
	call pushing_up
	ret nz
	call door_xy
	ld a,(ix+door.height)
	sub 008h
	ld b,a
	ld a,(pos_y)
	sub l
	sub b
	cp 00ah
	ret nc
	ld a,(pos_x)
	sub h
	cp (ix+door.width)
	ret nc
	jp door_next_state
; A514h. BC is 0101h. A is dir minus B.
pushing_up:
	ld bc,00100h+in_up
pushing_dir:
	ld a,(dir)
	sub b
	ret nz
	ld a,(input)
	and c
	jr z,not_pushing
	xor a
	ret
; A524h. A is 1 and it returns.
not_pushing:
	ld a,001h
	and a
	ret
; A528h. BC is 0202h.
pushing_down:
	ld bc,00200h+in_down
	jr pushing_dir
; A52Dh. BC is 0304h.
pushing_left:
	ld bc,00300h+in_left
	jr pushing_dir
; A532h. BC is 0408h.
pushing_right:
	ld bc,00400h+in_right
	jr pushing_dir
; A537h. Calls page_8000_1b. kind of 0Bh takes the other path.
door_tiles_draw:
	call page_8000_1b
	ld a,(ix+door.kind)
	cp 00bh
	ld hl,bank_1b_1c.tileset_89f9+08ch*16
	jr z,door_tiles_start
	cp 00ch
	ld hl,bank_1b_1c.tileset_89f9+08dh*16
	jr z,door_tiles_start
	ld hl,tile_ids_a572
door_tiles_start:
	ld bc,00404h
	ld a,002h
	ld (blit_cmd),a
	ld de,0c0d8h
door_tiles_row:
	push de
	ld c,004h
door_tiles_col:
	ld a,(hl)
	call blit8_run
	ld a,d
	add a,008h
	ld d,a
	inc hl
	dec c
	jr nz,door_tiles_col
	pop de
	ld a,e
	add a,008h
	ld e,a
	djnz door_tiles_row
	jp after_123_a000_0f
; A572h. Tile ids that door_tiles_draw uses for kinds other than 0Bh and 0Ch.
tile_ids_a572:
	defb 0d8h,09fh,0a0h,0d9h,0dah,0deh,0dfh,0dch,0dah,0cfh,090h,0dch,0dbh,0adh,0aeh,0ddh
door_down_b_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_down_b_wait,door_down_close,door_down_enter,door_enter
door_down_b_wait:
	call pushing_down
	ret nz
	call door_down_near
	ret nc
	ld a,(ix+door.id)
	call door_flag_set
	jp door_next_state
; A5A1h. A door in the wall below.
door_down_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_down_wait,door_down_open,door_down_enter,door_enter
door_down_wait:
	ld a,(ix+door.open_now)
	and a
	jr nz,door_flag_open
	ld a,(crouched)
	and a
	ret nz
	call pushing_down
	ret nz
	call door_card_ok
	ret nc
	call door_down_near
	ret nc
; A5C6h. Opens the door: its flag, slide and open_now cleared, the way through painted,
; and sfx_door.
door_flag_open:
	ld a,(ix+door.id)
	call door_flag_set
	xor a
	ld (ix+door.slide),a
	ld (ix+door.open_now),a
	call door_gap_clear
	call door_next_state
	jp sfx_door
; A5DCh. HL is C0D4h. BC is 402Ch.
door_gap_clear:
	ld hl,0c0d4h
	ld bc,0402ch
	ld d,000h
	jr door_fill_hmmv
; A5E6h. Compares pos_y with L from pos_y and pos_x.
door_down_near:
	call door_xy
	ld a,(pos_y)
	sub l
	neg
	cp 008h
	ret nc
	ld a,(ix+door.width)
	sub 008h
	ld b,a
	ld a,(pos_x)
	sub h
	sub 004h
	cp b
	ret
; A600h. Compares slide with width.
door_down_open:
	ld a,(ix+door.slide)
	cp (ix+door.width)
	jr nc,door_down_close
	inc (ix+door.slide)
	inc (ix+door.slide)
	call door_xy
	ld a,(ix+door.slide)
door_fill_black:
	ld b,a
	ld c,(ix+door.height)
	ld a,(split_on)
	and a
	ld d,001h
	jr nz,door_fill_hmmv
	ld a,(vram_page)
	ld d,a
door_fill_hmmv:
	xor a
	jp hmmv
; A628h. Rotates width right twice.
door_down_close:
	ld a,(ix+door.width)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	xor a
	jp door_map_unblock
; A635h. Calls the 0202h step and returns when that is NZ.
door_down_enter:
	call pushing_down
	ret nz
	call door_xy
	ld a,(pos_y)
	sub 002h
	sub l
	cp (ix+door.height)
	ret nc
	ld a,(pos_x)
	sub h
	cp (ix+door.width)
	ret nc
	jp door_next_state
; A651h. A door in the wall on the left.
door_left_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_left_wait,door_left_open,door_left_enter,door_enter
door_left_wait:
	ld a,(ix+door.open_now)
	and a
	jr nz,door_left_draw
	ld a,(crouched)
	and a
	ret nz
	call pushing_left
	ret nz
	call door_card_ok
	ret nc
	call door_xy
	ld a,(pos_y)
	sub l
	sub 020h
	cp 020h
	ret nc
	ld a,(pos_x)
	sub h
	sub 00ch
	cp 008h
	ret nc
door_left_draw:
	call door_flag_open
	ld b,006h
	ld de,0c8d8h
	call door_xy
	inc h
	ld a,(vram_page)
	and 003h
	rrca
	rrca
door_left_draw_loop:
	push af
	push bc
	push de
	push hl
	ld bc,00120h
	call lmmm
	pop hl
	pop de
	pop bc
	pop af
	inc d
	inc h
	inc l
	inc l
	inc l
	inc l
	djnz door_left_draw_loop
	ret
; A6B1h. Doubles slide into C.
door_left_open:
	ld a,(ix+door.slide)
	add a,a
	ld c,a
	cp 020h
	jr nc,door_left_done
	inc (ix+door.slide)
	call door_xy
	ld d,h
	inc d
	add a,l
	ld e,a
	ld hl,0c8d6h
	ld b,006h
door_left_open_loop:
	push bc
	push de
	push hl
	ld b,001h
	ld a,020h
	sub c
	ld c,a
	call blit_page_shift
	pop hl
	pop de
	pop bc
	inc h
	inc d
	inc e
	inc e
	inc e
	inc e
	djnz door_left_open_loop
	ret
; A6E1h. Loads pos_y and pos_x and adds A of 0.
door_left_done:
	call door_xy
	xor a
	call door_hgt_clear
	jp door_next_state
; A6EBh. Adds A to H.
door_hgt_clear:
	add a,h
	ld h,a
	ld a,l
	add a,020h
	ld l,a
	call map_addr
	ld b,003h
door_hgt_loop:
	ld (hl),000h
	ld a,018h
	call add_hl_a
	djnz door_hgt_loop
	jp door_map_done
; A702h. Calls the 0304h step and returns when that is NZ.
door_left_enter:
	call pushing_left
	ret nz
	call door_xy
	ld a,(pos_y)
	sub l
	sub 020h
	cp 020h
	ret nc
	ld a,(pos_x)
	sub h
	cp 00fh
	ret nc
	jp door_next_state
; A71Ch. A door in the wall on the right.
door_right_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_right_wait,door_right_open,door_right_enter,door_enter
door_right_wait:
	ld a,(ix+door.open_now)
	and a
	jr nz,door_right_draw
	ld a,(crouched)
	and a
	ret nz
	call pushing_right
	ret nz
	call door_card_ok
	ret nc
	call door_xy
	ld a,(pos_y)
	sub l
	sub 020h
	cp 020h
	ret nc
	ld a,(pos_x)
	sub h
	add a,010h
	cp 008h
	ret nc
door_right_draw:
	call door_flag_open
	call door_xy
	dec h
	ld a,(vram_page)
	and 003h
	rrca
	rrca
	ld b,006h
	ld de,0c8d8h
door_right_draw_loop:
	push af
	push bc
	push de
	push hl
	ld bc,00120h
	call lmmm
	pop hl
	pop de
	pop bc
	pop af
	inc d
	dec h
	inc l
	inc l
	inc l
	inc l
	djnz door_right_draw_loop
	ret
; A77Ch. Doubles slide into C.
door_right_open:
	ld a,(ix+door.slide)
	add a,a
	ld c,a
	cp 020h
	jr nc,door_right_done
	inc (ix+door.slide)
	call door_xy
	ld d,h
	dec d
	add a,l
	ld e,a
	ld hl,0c8d6h
	ld b,006h
door_right_open_loop:
	push bc
	push de
	push hl
	ld b,001h
	ld a,020h
	sub c
	ld c,a
	call blit_page_shift
	pop hl
	pop de
	pop bc
	inc h
	dec d
	inc e
	inc e
	inc e
	inc e
	djnz door_right_open_loop
	ret
; A7ACh. Steps H down after loading pos_y and pos_x.
door_right_done:
	call door_xy
	dec h
	ld a,0ffh
	call door_hgt_clear
	jp door_next_state
; A7B8h. Calls the 0408h step and returns when that is NZ.
door_right_enter:
	call pushing_right
	ret nz
	call door_xy
	ld a,(pos_y)
	sub l
	sub 020h
	cp 020h
	ret nc
	ld a,(pos_x)
	sub h
	add a,00ch
	cp 008h
	ret nc
	jp door_next_state
; A7D4h. A door above, in two halves.
door_split_up_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_split_up_wait,door_split_up_open,door_up_enter,door_enter
door_split_up_wait:
	call door_up_touch
	ret nc
	call door_flag_open
door_split_draw:
	call door_xy
	ld b,(ix+door.width)
	srl b
	ld c,(ix+door.height)
	push hl
	push bc
	ld de,0c8d8h
	call copy_rect_page
	pop bc
	pop hl
	ld a,h
	add a,b
	ld h,a
	ld de,0e8d8h
	jp copy_rect_page
; A807h. Shifts width right into C.
door_split_up_open:
	ld a,(ix+door.width)
	srl a
	ld c,a
	ld a,(ix+door.slide)
	add a,a
	ld b,a
	cp c
	jr nc,door_up_done
	inc (ix+door.slide)
	ld h,0d8h
	ld l,(ix+door.height)
	ld e,(ix+door.pos_y)
	ld a,0cah
door_split_step:
	ld (scratch),hl
	ld (scratch+2),a
	ld d,(ix+door.pos_x)
	push de
	push bc
	ld a,d
	add a,c
	add a,b
	ld d,a
	ld a,(scratch+2)
	rra
	ld h,0e6h
	jr nc,door_split_page
	inc h
door_split_page:
	ld a,(scratch+1)
	ld l,a
	call door_split_blit
	pop bc
	pop de
	ld a,(scratch+1)
	ld l,a
	ld a,(scratch+2)
	add a,b
	ld h,a
; A84Ch. B becomes C minus B.
door_split_blit:
	ld a,c
	sub b
	ld b,a
	ld a,(scratch)
	ld c,a
; A853h. Masks vram_page to 3 and shifts it left.
blit_page_shift:
	ld a,(vram_page)
	and 003h
	rlca
	rlca
	rlca
	rlca
	jp lmmm
; A85Fh. Rotates width right twice.
door_up_done:
	ld a,(ix+door.width)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	ld a,(ix+door.height)
	sub 004h
door_map_unblock:
	call door_xy
	call door_map_fill
	ld a,(ix+door.state)
	cp 004h
	jr nz,door_next_state
	ld a,(ix+door.kind)
	cp 013h
	jr z,door_reset_state
	sub 00bh
	cp 002h
	jr c,door_reset_state
door_next_state:
	inc (ix+door.state)
	ret
; A88Bh. Shut again.
door_reset_state:
	ld (ix+door.state),000h
	ret
; A890h. L becomes L plus A, minus 8.
door_map_fill:
	add a,l
	sub 008h
	ld l,a
	call map_addr
	push hl
	push bc
	call door_map_row
	pop bc
	pop hl
	ld a,018h
	call add_hl_a
	call door_map_row
door_map_done:
	ld a,(ix+door.open_now)
	and a
	ret z
	xor a
	ld (busy),a
	ret
; A8B0h. state of 4 selects A of 80h.
door_map_row:
	ld a,(ix+door.state)
	cp 004h
	ld a,080h
	jr z,door_map_store
	xor a
door_map_store:
	ld (hl),a
	inc hl
	djnz door_map_row
	ret
; A8BFh. A door below, in two halves.
door_split_down_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_split_down_wait,door_split_down_open,door_down_enter,door_enter
door_split_down_wait:
	ld a,(ix+door.open_now)
	and a
	jp nz,door_flag_open
	ld a,(crouched)
	and a
	ret nz
	call pushing_down
	ret nz
	call door_card_ok
	ret nc
	call door_xy
	ld a,(pos_y)
	sub l
	neg
	cp 008h
	ret nc
	ld a,(ix+door.width)
	sub 010h
	ld b,a
	ld a,(pos_x)
	sub h
	sub 008h
	cp b
	ret nc
	jp door_flag_open
; A8FEh. Shifts width right into B.
door_split_down_open:
	ld b,(ix+door.width)
	srl b
	ld a,(ix+door.slide)
	cp b
	jp nc,door_down_close
	inc (ix+door.slide)
	inc (ix+door.slide)
	ld a,b
	sub (ix+door.slide)
	call door_xy
	add a,h
	ld h,a
	ld a,(ix+door.slide)
	add a,a
	jp door_fill_black
; A920h. The same, drawn with a slanted edge.
door_split_up_b_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_split_up_b_wait,door_split_up_b_open,door_up_enter,door_enter
door_split_up_b_wait:
	call door_up_touch
	ret nc
	call door_flag_open
	jp door_split_draw
; A938h. Shifts width right into C.
door_split_up_b_open:
	ld a,(ix+door.width)
	srl a
	ld c,a
	ld a,(ix+door.slide)
	ld b,a
	cp c
	jp nc,door_up_done
	inc (ix+door.slide)
	push bc
	call door_split_save
	pop bc
	ld a,(ix+door.pos_y)
	add a,003h
	ld e,a
	ld a,(ix+door.height)
	sub 003h
	ld l,a
	ld h,0dbh
	ld a,0c9h
	jp door_split_step
; A961h. Saves BC and pos_y and pos_x.
door_split_save:
	push bc
	call door_xy
	push hl
	ld e,l
	ld a,h
	add a,003h
	ld d,a
	ld a,0cch
	add a,b
	ld h,a
	ld l,0d8h
	ld b,008h
	ld c,003h
door_split_save_loop:
	call blit_if_b
	inc b
	dec h
	inc l
	dec d
	inc e
	dec c
	jr nz,door_split_save_loop
	pop hl
	pop bc
	ld e,l
	ld a,h
	add a,c
	add a,b
	ld d,a
	ld hl,0e7d8h
	ld a,008h
	sub b
	ld b,a
	ld c,003h
door_split_restore_loop:
	call blit_if_b
	inc b
	inc l
	inc e
	dec c
	jr nz,door_split_restore_loop
	ret
; A99Ah. Returns when B is 0.
blit_if_b:
	ld a,b
	and a
	ret z
	rla
	ret c
	push hl
	push de
	push bc
	ld c,001h
	call blit_page_shift
	pop bc
	pop de
	pop hl
	ret
; A9ABh. Clears spawn_blocked.
door_enter:
	xor a
	ld (spawn_blocked),a
	inc a
	ld (door_used),a
	call door_hide_player
	ld a,(pager_index)
	ld hl,door_targets
	call lookup_word
	ex de,hl
	ld l,(ix+door.id)
	ld h,000h
	ld c,l
	ld b,h
	add hl,hl
	add hl,bc
	add hl,de
	ld a,(hl)
	rlca
	rlca
	and 003h
	inc hl
	ex de,hl
	call dispatch_a
	defw enter_pager,enter_gfx,enter_pager_set,enter_plain
; A9DCh. Hides the four player sprites.
door_hide_player:
	ld hl,sprite_attr
	ld bc,0000fh
	ld a,0e0h
	call fill_with
	call upload_sat_0f
	jp flip_sat
; A9EDh. Calls the stream reader and saves AF and BC.
enter_pager:
	call door_target_read
	push af
	push bc
	ld a,(hl)
	and 03fh
	ld hl,pager_index
	cp (hl)
	jr z,enter_place
	push bc
	call set_pager_0f
	pop bc
	call place_player
	call save_checkpoint
	jr enter_finish
; AA08h. Calls the pager check, then sprites_free_all and load_zone_map_0f.
enter_place:
	call place_player
enter_finish:
	call sprites_free_all
	call load_zone_map_0f
	pop bc
	pop af
	call enter_prep
	call rebuild_0_0f
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr z,enter_tower_floor_10
	cp zone_tower_floor_20
	jr z,enter_tower_floor_20
	cp zone_zanzibar_4f
	jr nz,enter_screen_on
	ld a,(screen_id)
	cp 009h
	jr z,enter_phase_gate
	ld bc,00000h
	cp 011h
	jr z,enter_set_flags
	cp 006h
	jr z,enter_screen_6
	ld bc,00001h
	cp 016h
	jr z,enter_set_flags
	ld bc,00100h
	cp 007h
	jr nz,enter_screen_on
	call enter_flags_clear
	jr nz,enter_screen_on
enter_set_flags:
	ld a,b
	ld (theme_tail_on),a
	ld a,c
	ld (theme_2f_b1_on),a
	ld a,(phase)
	and a
	call z,area_song_start_0f
enter_screen_on:
	jp screen_on
; AA5Fh. Returns when phase is 0.
enter_phase_gate:
	ld a,(phase)
	and a
	ret z
	call hide_sprites
	call phase_end_0f
	jr enter_screen_on
; AA6Ch. Tower floor 10. screen_id of 6 joins the phase check.
enter_tower_floor_10:
	ld a,(screen_id)
	cp 006h
	jr z,enter_phase_gate
	cp 003h
	jr nz,enter_screen_on
	call bgm_spotted
	jr enter_screen_on
; AA7Ch. Tower floor 20. screen_id other than 2 takes the other path.
enter_tower_floor_20:
	ld a,(screen_id)
	cp 002h
	jr nz,enter_screen_on
	jr enter_phase_gate
; AA85h. Calls the rec_card5 check and leaves when that is NZ.
enter_screen_6:
	call enter_flags_clear
	jr nz,enter_screen_on
	jr enter_set_flags
; AA8Ch. NZ when Snake has card 5 or the blue card, or story_told_marv_czech is set.
enter_flags_clear:
	ld a,(rec_card5)
	and a
	ret nz
	ld a,(rec_blue)
	and a
	ret nz
	ld a,(story_flags+(story_told_marv_czech>>3))
	and 080h>>(story_told_marv_czech&7)
	jr z,flag_or_bit0
	xor a
	ret
; AA9Fh. Sets bit 0 of A and returns.
flag_or_bit0:
	or 001h
	ret
; AAA2h. B becomes A. boss_progress+1 of FFh takes the other path.
enter_prep:
	ld b,a
	ld a,(boss_progress+1)
	inc a
	ret z
	ld a,(pager_index)
	cp zone_prison_b3
	ret nz
	ld a,b
	cp 005h
	jr z,enter_prison_b3_on
	cp 006h
	ret nz
	call screen_off
	ld hl,split_on
	ld a,(hl)
	ld (split_on_saved),a
	xor a
	ld (b3_arrival),a
	ld (hl),a
	call wipe_c0_page
	ld a,001h
	call wipe_c0_page
	call draw_chrome_0f
	call call_hud_weapon_draw
	ld bc,00600h
	call WRTVDP
	ld bc,00017h
	jp WRTVDP
; AADFh. Prison B3. Stores 1 at b3_arrival and at vram_page.
enter_prison_b3_on:
	ld a,001h
	ld (b3_arrival),a
	ld (vram_page),a
	ld a,(split_on_saved)
	ld (split_on),a
	ld bc,01600h
	call WRTVDP
	jp screen_off
; AAF6h. Swaps DE with HL and reads the byte there.
door_target_read:
	ex de,hl
	push hl
	ld a,(hl)
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld (cell0),a
	ld a,(hl)
	and 00fh
	ld (cell1),a
	inc hl
	ld a,(hl)
	ld (entry_door),a
	push af
	call door_flag_set
	pop bc
	pop hl
	dec hl
	ld a,001h
	ld (elev_left),a
	ld (step_frame),a
	ld d,(ix+door.kind)
	ld (ix+door.kind),000h
	ld a,(player_state)
	cp act_crouch
	jr z,door_target_player
	cp act_span
	ld a,d
	ret nz
door_target_player:
	ld a,(resume_state)
	ld (player_state),a
	ld (op_id),a
	xor a
	ld (expose_side),a
	ld (gait),a
	ld (hold),a
	ld (crouched),a
	inc a
	ld (step_frame),a
	ld a,020h
	ld (expose),a
	ld a,d
	ret
; AB4Fh. Enter a room. The low 6 bits are the gfx_id. The zone stays.
; Both collapse slots are cleared.
enter_gfx:
	call door_target_read
	ld a,(hl)
	and 03fh
	ld (gfx_id),a
	push de
	push bc
	call sprites_free_all
	call load_zone_map_0f
	call pack_screens_0f
	call frame_other_0f
	xor a
	ld (hamster_out),a
	ld (hamster_wait),a
	ld (hamster_back),a
	ld (collapse_slots),a
	ld (collapse_slots+8),a
	pop bc
	call place_player
	pop de
	call gfx_gate
	call load_room_spawns_0f
	call call_roadblock_load_0a
	call rebuild_gfx_1_0f
	call load_mines_0f
	ld a,(gfx_id)
	cp 002h
	jr z,arm_anthem
	cp 026h
	jr z,pump_sound
	cp 031h
	jr z,enter_gfx_flag
	cp 039h
	ret nz
enter_gfx_flag:
	ld a,001h
	ld (theme_2f_b1_on),a
	jp area_song_start_0f_b
; ABA4h. Entering gfx_id 02h. 012Ch goes to anthem_wait and anthem_phase becomes 1.
; anthem_tick waits that out, fades, then plays bgm_anthem. Was timer_set_12c.
arm_anthem:
	ld hl,0012ch
	ld (anthem_wait),hl
	ld a,001h
	ld (anthem_phase),a
	ret
; ABB0h. Returns unless cell1 is 7, then jumps to sfx_pump.
pump_sound:
	ld a,(cell1)
	cp 007h
	ret nz
	jp sfx_pump
; ABB9h. Pager 12h with cell 2,8 stores pos_y 60h and pos_x 70h.
place_player:
	ld a,(pager_index)
	ld c,a
	cp 012h
	jr nz,place_from_list
	ld hl,(cell0)
	ld a,l
	cp 002h
	jr nz,place_from_list
	ld a,h
	cp 008h
	jr nz,place_from_list
	ld a,060h
	ld (pos_y),a
	ld a,070h
	ld (pos_x),a
	ret
; ABD9h. gfx_id of 0 uses the list at AD0Ch. Any other value uses B1FEh.
place_from_list:
	ld a,(gfx_id)
	and a
	ld hl,door_lists_room-2
	jr nz,place_lookup
	ld a,c
	ld hl,door_lists_zone
place_lookup:
	call lookup_word
	ld a,005h
	call add_hl_a
place_find:
	ld a,(hl)
	cp b
	jr z,place_apply
	ld a,006h
	call add_hl_a
	jr place_find
; ABF9h. Adds the looked-up pair to pos_y and pos_x.
place_apply:
	dec hl
	dec hl
	ld e,(hl)
	dec hl
	ld d,(hl)
	dec hl
	ld a,(hl)
	ld hl,door_arrive_offsets-2
	call lookup_word
	ld a,h
	add a,d
	ld (pos_y),a
	ld a,l
	add a,e
	ld (pos_x),a
	ret
; AC11h. Where the player is placed relative to a door of each kind, one pair of offsets per kind, index base 1.
door_arrive_offsets:
	defb 00ch,024h
	defb 00ch,000h
	defb 00ch,02ch
	defb 0f4h,02ch
	defb 018h,024h
	defb 018h,000h
	defb 00ch,020h
	defb 010h,000h
	defb 00ch,022h
	defb 010h,024h
	defb 00ch,024h
	defb 00ch,024h
	defb 00ch,024h
	defb 028h,000h
	defb 014h,000h
	defb 010h,000h
	defb 010h,020h
	defb 010h,010h
	defb 00ch,024h
	defb 038h,000h
	defb 00dh,022h
gfx_gate:
	ld a,(phase)
	and a
	ret z
	ld a,(gfx_id)
	cp 002h
	jp z,phase_end_0f
	cp 029h
	jp z,phase_end_0f
	cp 02dh
	jp z,phase_end_0f
	cp 031h
	jp z,phase_end_0f
	ld a,d
	cp 00ch
	ret nz
	jp phase_end_0f
; AC5Eh. The stream byte's low 6 bits become the pager.
enter_pager_set:
	call door_target_read
	ld a,(hl)
	and 03fh
	ld (pager_index),a
	ld a,(gfx_id)
	push af
	push bc
	call show_list_go_0f
	xor a
	ld (gfx_id),a
	call sprites_free_all
	call load_zone_map_0f
	pop bc
	call place_player
	ld hl,beam_actors
	ld bc,000ffh
	call fill_byte
	ld a,(bosses+020h)
	cp 008h
	jr nz,enter_pager_set_end
	ld a,080h
	ld (bosses+020h+actor.pos_y),a
	ld a,078h
	ld (bosses+020h+actor.pos_x),a
enter_pager_set_end:
	call rebuild_0_0f
	call load_mines_0f
	ld c,004h
	call laid_forget_0f
	pop af
	cp 002h
	jr z,leave_anthem
	cp 031h
	jr z,enter_theme_80_off
	cp 039h
	ret nz
	xor a
	ld (hamster_phase),a
enter_theme_80_off:
	xor a
	ld (theme_2f_b1_on),a
	jp area_song_start_0f
; ACB9h. Leaving gfx_id 02h. anthem_phase of 2 is the fade, before the anthem,
; and jumps to snd_fade_cancel. anthem_phase of 3 clears anthem_done and anthem_hold and jumps to area_song_start_0f_b.
; Was enter_check_f6.
leave_anthem:
	ld a,(anthem_phase)
	dec a
	dec a
	jp z,snd_fade_cancel
	dec a
	ret nz
	xor a
	ld (anthem_done),a
	ld (anthem_hold),a
	jp area_song_start_0f_b
; ACCDh. Calls the stream reader, then the pager check, and jumps to rebuild_gfx_1_0f.
enter_plain:
	call door_target_read
	push bc
	call sprites_free_all
	call load_zone_map_0f
	pop bc
	call place_player
	jp rebuild_gfx_1_0f
; ACDEh. A is a door id, FFh for none. Its flag becomes FFh or 4 when the zone's list in
; door_flag_lists has it, and 1 otherwise. A 1 is counted down at the next screen, so
; that door has shut behind him and no guard follows through it.
door_flag_set:
	ld b,a
	rla
	ret c
	ld a,(pager_index)
	ld hl,door_flag_lists
	call lookup_word
	ld a,b
	ld de,door_flags
	call add_de_a
door_flag_find:
	ld a,(hl)
	cp 0ffh
	jr z,door_flag_one
	and 07fh
	cp b
	jr z,door_flag_apply
	inc hl
	jr door_flag_find
; ACFEh. In the list: with bit 7 it stays open. Otherwise it counts down from 4 and is
; shut again on the fourth screen from here.
door_flag_apply:
	ld a,(hl)
	rla
	ld a,0ffh
	jr c,door_flag_store
	ld a,004h
door_flag_store:
	ld (de),a
	ret
; AD08h. Not in the list.
door_flag_one:
	ld a,001h
	ld (de),a
	ret
; AD0Ch. One word per pager_index: the list of 6-byte door records for that pager. Record: +0 screen, +1 door kind (1-21), +2 and +3 position, +4 card level that opens it (0 is open), +5 door id. FFh ends a list. Only used when gfx_id is 0.
door_lists_zone:
	defw door_list_ad34,door_list_ad3b,door_list_ad8a,door_list_ad9d,door_list_ae88,door_list_af2b,door_list_af92,door_list_afcf
	defw door_list_afe2,door_list_affb,door_list_b002,door_list_b057,door_list_b06a,door_list_b083,door_list_b0a2,door_list_ad89
	defw door_list_ad89,door_list_ad89,door_list_b0af,door_list_b134
door_list_ad34:
	defb 008h,00ah,01ah,050h,001h,000h
	defb 0ffh
door_list_ad3b:
	defb 001h,010h,0b8h,050h,001h,000h
	defb 003h,005h,010h,028h,006h,001h
	defb 004h,003h,068h,020h,003h,002h
	defb 006h,007h,046h,044h,000h,003h
	defb 008h,006h,0b8h,028h,006h,004h
	defb 00dh,007h,046h,034h,006h,005h
	defb 00eh,007h,006h,064h,003h,006h
	defb 00fh,007h,006h,064h,002h,007h
	defb 010h,007h,006h,054h,003h,008h
	defb 012h,002h,0b8h,064h,003h,009h
	defb 013h,002h,0b8h,064h,002h,00ah
	defb 014h,002h,0a0h,054h,003h,00bh
	defb 016h,007h,006h,064h,004h,00ch
door_list_ad89:
	defb 0ffh
door_list_ad8a:
	defb 003h,003h,068h,040h,002h,000h
	defb 005h,004h,020h,07fh,001h,001h
	defb 008h,004h,080h,07fh,001h,002h
	defb 0ffh
door_list_ad9d:
	defb 000h,004h,078h,0bfh,002h,000h
	defb 000h,004h,028h,0bfh,001h,001h
	defb 001h,003h,078h,000h,002h,002h
	defb 001h,003h,028h,000h,001h,003h
	defb 003h,001h,020h,054h,001h,004h
	defb 004h,001h,020h,054h,003h,005h
	defb 005h,001h,000h,044h,001h,006h
	defb 006h,004h,048h,0bfh,001h,007h
	defb 006h,001h,000h,044h,002h,008h
	defb 007h,003h,048h,000h,001h,009h
	defb 007h,001h,020h,024h,004h,00ah
	defb 007h,001h,020h,084h,004h,00bh
	defb 008h,001h,080h,054h,004h,00ch
	defb 009h,001h,080h,054h,004h,00dh
	defb 009h,004h,060h,0bfh,004h,00eh
	defb 009h,001h,000h,024h,002h,00fh
	defb 009h,001h,000h,084h,004h,010h
	defb 00ah,002h,0b8h,044h,001h,011h
	defb 00ah,003h,048h,000h,004h,012h
	defb 00ah,001h,000h,084h,001h,013h
	defb 00bh,002h,0b8h,044h,002h,014h
	defb 00bh,001h,040h,084h,001h,015h
	defb 00ch,002h,0b8h,084h,004h,016h
	defb 00dh,002h,0b8h,024h,002h,017h
	defb 00dh,002h,0b8h,084h,004h,018h
	defb 00dh,001h,000h,024h,001h,019h
	defb 00dh,001h,000h,084h,001h,01ah
	defb 00eh,002h,0b8h,084h,001h,01bh
	defb 00eh,001h,000h,024h,002h,01ch
	defb 011h,002h,0b8h,024h,001h,01dh
	defb 011h,002h,0b8h,084h,001h,01eh
	defb 011h,004h,048h,0bfh,003h,01fh
	defb 012h,002h,0b8h,024h,002h,020h
	defb 012h,003h,048h,000h,003h,021h
	defb 012h,004h,048h,0bfh,001h,022h
	defb 013h,003h,048h,000h,001h,023h
	defb 014h,004h,050h,09fh,002h,024h
	defb 00ch,001h,000h,064h,001h,02eh
	defb 010h,002h,0b8h,064h,001h,02fh
	defb 0ffh
door_list_ae88:
	defb 000h,001h,000h,024h,003h,000h
	defb 000h,004h,060h,0bfh,003h,001h
	defb 001h,003h,060h,000h,003h,002h
	defb 004h,00bh,040h,024h,000h,003h
	defb 004h,00ch,040h,064h,0ffh,004h
	defb 005h,002h,0b8h,024h,003h,005h
	defb 005h,001h,020h,054h,004h,006h
	defb 006h,004h,028h,0bfh,004h,007h
	defb 007h,003h,028h,000h,004h,008h
	defb 008h,004h,048h,09fh,001h,009h
	defb 009h,013h,000h,094h,001h,00ah
	defb 00ah,004h,068h,03fh,001h,00bh
	defb 00ah,003h,068h,080h,001h,00ch
	defb 00bh,004h,048h,0bfh,004h,00dh
	defb 00ch,003h,048h,000h,004h,00eh
	defb 00dh,004h,068h,0bfh,003h,00fh
	defb 00eh,003h,068h,000h,003h,010h
	defb 00eh,002h,0b8h,094h,001h,011h
	defb 00fh,004h,068h,03fh,002h,012h
	defb 011h,001h,080h,024h,005h,013h
	defb 011h,001h,000h,084h,006h,014h
	defb 013h,001h,040h,064h,006h,015h
	defb 014h,001h,080h,094h,006h,016h
	defb 016h,002h,0b8h,084h,006h,017h
	defb 016h,00dh,080h,028h,000h,018h
	defb 016h,00dh,040h,028h,000h,019h
	defb 016h,00dh,040h,088h,000h,01ah
	defb 0ffh
door_list_af2b:
	defb 000h,003h,048h,020h,004h,000h
	defb 000h,004h,048h,0bfh,005h,001h
	defb 001h,009h,082h,034h,001h,002h
	defb 001h,003h,048h,000h,005h,003h
	defb 001h,009h,062h,094h,004h,004h
	defb 001h,009h,002h,054h,002h,005h
	defb 002h,009h,082h,034h,002h,006h
	defb 002h,009h,002h,094h,004h,007h
	defb 003h,004h,060h,03fh,005h,008h
	defb 004h,002h,0b8h,054h,002h,009h
	defb 005h,009h,062h,074h,003h,00ah
	defb 005h,009h,002h,034h,005h,00bh
	defb 006h,003h,040h,020h,005h,00ch
	defb 006h,003h,028h,0a0h,006h,00dh
	defb 007h,009h,082h,010h,001h,00eh
	defb 007h,002h,040h,094h,001h,00fh
	defb 008h,009h,022h,074h,004h,010h
	defb 0ffh
door_list_af92:
	defb 002h,001h,000h,064h,001h,000h
	defb 007h,002h,0b8h,064h,001h,001h
	defb 007h,001h,000h,064h,004h,002h
	defb 00ch,002h,0b8h,064h,004h,003h
	defb 00dh,001h,000h,054h,001h,004h
	defb 010h,002h,0b8h,054h,001h,005h
	defb 01dh,001h,020h,024h,003h,006h
	defb 01dh,001h,020h,084h,002h,007h
	defb 021h,001h,080h,094h,003h,008h
	defb 022h,001h,080h,024h,001h,009h
	defb 0ffh
door_list_afcf:
	defb 004h,002h,0b8h,064h,004h,000h
	defb 009h,009h,042h,064h,002h,001h
	defb 00ch,009h,042h,044h,002h,002h
	defb 0ffh
door_list_afe2:
	defb 000h,015h,002h,014h,006h,000h
	defb 002h,002h,0b8h,014h,006h,001h
	defb 009h,015h,002h,054h,005h,002h
	defb 00ah,002h,0b8h,054h,005h,003h
	defb 0ffh
door_list_affb:
	defb 001h,00ah,01ah,050h,004h,000h
	defb 0ffh
door_list_b002:
	defb 000h,002h,0b8h,044h,006h,000h
	defb 005h,011h,000h,060h,007h,001h
	defb 00bh,008h,0b8h,060h,007h,002h
	defb 010h,012h,000h,060h,008h,003h
	defb 015h,008h,0b8h,060h,008h,004h
	defb 015h,009h,042h,044h,008h,005h
	defb 00dh,009h,082h,054h,008h,006h
	defb 00dh,009h,002h,094h,001h,007h
	defb 00fh,009h,002h,014h,002h,008h
	defb 012h,009h,002h,074h,008h,009h
	defb 014h,009h,022h,014h,004h,00ah
	defb 016h,004h,060h,05fh,004h,00bh
	defb 016h,002h,030h,084h,001h,00ch
	defb 017h,009h,042h,074h,008h,00dh
	defb 0ffh
door_list_b057:
	defb 001h,002h,0b8h,054h,004h,000h
	defb 006h,001h,000h,044h,006h,001h
	defb 008h,001h,040h,064h,007h,002h
	defb 0ffh
door_list_b06a:
	defb 003h,001h,000h,064h,007h,000h
	defb 004h,001h,080h,024h,004h,001h
	defb 005h,001h,080h,084h,001h,002h
	defb 006h,002h,0b8h,064h,007h,003h
	defb 0ffh
door_list_b083:
	defb 000h,001h,000h,064h,007h,000h
	defb 001h,001h,080h,084h,006h,001h
	defb 002h,002h,0b8h,064h,007h,002h
	defb 002h,001h,080h,034h,003h,003h
	defb 004h,001h,080h,024h,006h,004h
	defb 0ffh
door_list_b0a2:
	defb 003h,001h,000h,064h,0ffh,000h
	defb 004h,002h,0b8h,064h,0ffh,001h
	defb 0ffh
door_list_b0af:
	defb 000h,001h,020h,054h,003h,000h
	defb 001h,001h,000h,034h,0ffh,001h
	defb 001h,004h,040h,0bfh,0ffh,002h
	defb 002h,003h,040h,020h,0ffh,003h
	defb 002h,004h,040h,09fh,0ffh,004h
	defb 003h,003h,040h,020h,0ffh,005h
	defb 003h,002h,0a0h,054h,003h,006h
	defb 003h,004h,040h,09fh,001h,007h
	defb 003h,005h,000h,048h,004h,008h
	defb 004h,003h,050h,020h,001h,009h
	defb 005h,001h,040h,084h,005h,00ah
	defb 006h,002h,0b8h,034h,0ffh,00bh
	defb 006h,001h,040h,024h,000h,00ch
	defb 006h,001h,040h,084h,003h,00dh
	defb 007h,001h,040h,024h,004h,00eh
	defb 008h,006h,0b8h,048h,004h,00fh
	defb 009h,002h,0b8h,084h,002h,010h
	defb 00ah,002h,0b8h,024h,000h,011h
	defb 00ah,002h,0b8h,084h,004h,012h
	defb 00ah,001h,000h,044h,0ffh,013h
	defb 00bh,002h,0b8h,024h,001h,014h
	defb 00ch,002h,0b8h,044h,0ffh,015h
	defb 0ffh
door_list_b134:
	defb 003h,001h,000h,084h,0ffh,000h
	defb 004h,002h,0b8h,084h,0ffh,001h
	defb 004h,001h,000h,094h,009h,002h
	defb 005h,002h,0b8h,094h,009h,003h
	defb 005h,00dh,010h,048h,000h,004h
	defb 0ffh
; B153h. One word per pager_index: a list of door ids that door_flag_set matches. Bit 7 of an id makes the door flag FFh, otherwise 4. FFh ends a list.
door_flag_lists:
	defw door_flag_list_b180,door_flag_list_b17b,door_flag_list_b181,door_flag_list_b188,door_flag_list_b1a0,door_flag_list_b1a7,door_flag_list_b1c6,door_flag_list_b180
	defw door_flag_list_b1cb,door_flag_list_b1cf,door_flag_list_b1d0,door_flag_list_b1d9,door_flag_list_b1dc,door_flag_list_b1e1,door_flag_list_b1e4,door_flag_list_b1e6
	defw door_flag_list_b1e6,door_flag_list_b1e6,door_flag_list_b1ea,door_flag_list_b1e7
door_flag_list_b17b:
	defb 006h,007h,009h,00ah,00ch
door_flag_list_b180:
	defb 0ffh
door_flag_list_b181:
	defb 000h,081h,002h,003h,084h,005h,0ffh
door_flag_list_b188:
	defb 084h,005h,088h,00ah,00dh,013h,094h,099h,09ah,01bh,09ch,09dh,09eh,09fh,0a0h,0a1h
	defb 022h,023h,0a4h,0a5h,026h,028h,0adh,0ffh
door_flag_list_b1a0:
	defb 00dh,00eh,014h,095h,017h,0a4h,0ffh
door_flag_list_b1a7:
	defb 000h,001h,002h,003h,004h,005h,086h,007h,008h,009h,00ah,00bh,00ch,00dh,08eh,00fh
	defb 010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,01ah,09bh,01ch,01dh,0ffh
door_flag_list_b1c6:
	defb 000h,001h,002h,003h,0ffh
door_flag_list_b1cb:
	defb 080h,081h,082h,083h
door_flag_list_b1cf:
	defb 0ffh
door_flag_list_b1d0:
	defb 008h,089h,08bh,08ch,017h,098h,099h,09ah,0ffh
door_flag_list_b1d9:
	defb 002h,003h,0ffh
door_flag_list_b1dc:
	defb 001h,002h,004h,005h,0ffh
door_flag_list_b1e1:
	defb 001h,005h,0ffh
door_flag_list_b1e4:
	defb 080h,081h
door_flag_list_b1e6:
	defb 0ffh
door_flag_list_b1e7:
	defb 080h,081h,0ffh
door_flag_list_b1ea:
	defb 080h,085h,086h,087h,089h,08ah,08ch,08dh,08eh,090h,091h,092h,094h,096h,097h,098h
	defb 099h,09ah,09bh,09ch,09dh,0ffh
; B200h. One word per gfx_id (1 to 39h): the door records for that gfx_id, in the same 6-byte layout as door_lists_zone.
door_lists_room:
	defw door_list_b272,door_list_b279,door_list_b280,door_list_b287,door_list_b2ac,door_list_b2b3,door_list_b2c0,door_list_b2c7
	defw door_list_b2ce,door_list_b2d5,door_list_b2dc,door_list_b2e3,door_list_b2f0,door_list_b2f7,door_list_b2fe,door_list_b311
	defw door_list_b318,door_list_b31f,door_list_b326,door_list_b32d,door_list_b334,door_list_b33b,door_list_b342,door_list_b349
	defw door_list_b356,door_list_b35d,door_list_b364,door_list_b36b,door_list_b372,door_list_b379,door_list_b380,door_list_b387
	defw door_list_b38e,door_list_b395,door_list_b39c,door_list_b3a3,door_list_b3aa,door_list_b3b1,door_list_b3be,door_list_b3c5
	defw door_list_b3cc,door_list_b3eb,door_list_b3f2,door_list_b3f9,door_list_b400,door_list_b413,door_list_b41a,door_list_b421
	defw door_list_b428,door_list_b453,door_list_b45a,door_list_b461,door_list_b468,door_list_b46f,door_list_b476,door_list_b47d
	defw door_list_b4ae
door_list_b272:
	defb 000h,004h,048h,09fh,003h,00dh
	defb 0ffh
door_list_b279:
	defb 000h,002h,0b8h,044h,000h,00eh
	defb 0ffh
door_list_b280:
	defb 000h,002h,098h,054h,006h,00fh
	defb 0ffh
door_list_b287:
	defb 000h,004h,048h,09fh,006h,010h
	defb 001h,002h,098h,054h,003h,011h
	defb 001h,003h,048h,020h,006h,012h
	defb 001h,004h,048h,09fh,009h,013h
	defb 001h,007h,026h,054h,003h,014h
	defb 002h,003h,048h,020h,009h,015h
	defb 0ffh
door_list_b2ac:
	defb 000h,004h,048h,09fh,002h,003h
	defb 0ffh
door_list_b2b3:
	defb 000h,003h,048h,020h,001h,004h
	defb 001h,003h,048h,020h,001h,005h
	defb 0ffh
door_list_b2c0:
	defb 000h,002h,098h,054h,001h,025h
	defb 0ffh
door_list_b2c7:
	defb 000h,002h,098h,054h,003h,026h
	defb 0ffh
door_list_b2ce:
	defb 000h,002h,098h,054h,004h,027h
	defb 0ffh
door_list_b2d5:
	defb 000h,002h,098h,054h,004h,028h
	defb 0ffh
door_list_b2dc:
	defb 000h,002h,098h,054h,004h,029h
	defb 0ffh
door_list_b2e3:
	defb 000h,002h,098h,054h,004h,02ah
	defb 000h,001h,020h,054h,004h,02bh
	defb 0ffh
door_list_b2f0:
	defb 000h,002h,0b8h,054h,001h,02ch
	defb 0ffh
door_list_b2f7:
	defb 000h,003h,048h,020h,002h,02dh
	defb 0ffh
door_list_b2fe:
	defb 000h,002h,0b8h,044h,004h,01fh
	defb 000h,003h,048h,000h,001h,020h
	defb 000h,004h,048h,0bfh,001h,021h
	defb 0ffh
door_list_b311:
	defb 000h,003h,048h,020h,002h,022h
	defb 0ffh
door_list_b318:
	defb 000h,003h,048h,020h,001h,023h
	defb 0ffh
door_list_b31f:
	defb 000h,002h,098h,064h,006h,024h
	defb 0ffh
door_list_b326:
	defb 000h,002h,098h,064h,006h,025h
	defb 0ffh
door_list_b32d:
	defb 000h,002h,098h,064h,005h,026h
	defb 0ffh
door_list_b334:
	defb 000h,00eh,07ch,028h,000h,027h
	defb 0ffh
door_list_b33b:
	defb 000h,00eh,07ch,028h,000h,028h
	defb 0ffh
door_list_b342:
	defb 000h,00eh,07ch,028h,000h,029h
	defb 0ffh
door_list_b349:
	defb 000h,002h,0b8h,064h,000h,01bh
	defb 001h,002h,0b8h,064h,0ffh,01ch
	defb 0ffh
door_list_b356:
	defb 000h,002h,098h,054h,001h,012h
	defb 0ffh
door_list_b35d:
	defb 000h,002h,098h,054h,004h,013h
	defb 0ffh
door_list_b364:
	defb 000h,002h,098h,054h,002h,014h
	defb 0ffh
door_list_b36b:
	defb 000h,002h,098h,054h,004h,015h
	defb 0ffh
door_list_b372:
	defb 000h,003h,048h,020h,005h,016h
	defb 0ffh
door_list_b379:
	defb 000h,002h,098h,054h,003h,017h
	defb 0ffh
door_list_b380:
	defb 000h,002h,098h,054h,005h,018h
	defb 0ffh
door_list_b387:
	defb 000h,004h,048h,09fh,005h,019h
	defb 0ffh
door_list_b38e:
	defb 000h,004h,048h,09fh,006h,01ah
	defb 0ffh
door_list_b395:
	defb 000h,002h,098h,054h,001h,01bh
	defb 0ffh
door_list_b39c:
	defb 000h,001h,020h,054h,001h,01ch
	defb 0ffh
door_list_b3a3:
	defb 000h,002h,098h,054h,004h,01dh
	defb 0ffh
door_list_b3aa:
	defb 000h,004h,048h,09fh,005h,011h
	defb 0ffh
door_list_b3b1:
	defb 000h,002h,0b8h,054h,003h,00ah
	defb 001h,002h,0b8h,054h,001h,00bh
	defb 0ffh
door_list_b3be:
	defb 000h,002h,098h,054h,003h,00ch
	defb 0ffh
door_list_b3c5:
	defb 000h,002h,098h,054h,002h,00dh
	defb 0ffh
door_list_b3cc:
	defb 000h,002h,0b8h,074h,002h,003h
	defb 000h,004h,068h,0bfh,003h,004h
	defb 000h,001h,000h,054h,001h,005h
	defb 001h,003h,068h,000h,003h,006h
	defb 002h,002h,0b8h,054h,001h,007h
	defb 0ffh
door_list_b3eb:
	defb 000h,002h,0b8h,054h,002h,008h
	defb 0ffh
door_list_b3f2:
	defb 000h,002h,098h,054h,001h,016h
	defb 0ffh
door_list_b3f9:
	defb 000h,002h,098h,054h,002h,017h
	defb 0ffh
door_list_b400:
	defb 000h,002h,0b8h,054h,008h,018h
	defb 001h,003h,048h,000h,004h,019h
	defb 001h,001h,000h,054h,001h,01ah
	defb 0ffh
door_list_b413:
	defb 000h,002h,0b8h,054h,008h,01bh
	defb 0ffh
door_list_b41a:
	defb 000h,002h,098h,054h,004h,01ch
	defb 0ffh
door_list_b421:
	defb 000h,002h,098h,054h,008h,015h
	defb 0ffh
door_list_b428:
	defb 000h,002h,0b8h,054h,008h,00eh
	defb 000h,001h,000h,054h,008h,00fh
	defb 001h,004h,060h,0bfh,006h,010h
	defb 002h,002h,0b8h,054h,008h,011h
	defb 002h,003h,060h,000h,006h,012h
	defb 002h,004h,060h,0bfh,007h,013h
	defb 003h,003h,060h,000h,007h,014h
	defb 0ffh
door_list_b453:
	defb 000h,002h,0b8h,054h,007h,003h
	defb 0ffh
door_list_b45a:
	defb 000h,002h,098h,054h,004h,004h
	defb 0ffh
door_list_b461:
	defb 000h,002h,098h,054h,001h,005h
	defb 0ffh
door_list_b468:
	defb 000h,002h,098h,054h,006h,005h
	defb 0ffh
door_list_b46f:
	defb 000h,002h,098h,054h,003h,006h
	defb 0ffh
door_list_b476:
	defb 000h,002h,098h,054h,006h,007h
	defb 0ffh
door_list_b47d:
	defb 000h,002h,0b8h,024h,005h,016h
	defb 000h,002h,0b8h,084h,000h,017h
	defb 000h,001h,000h,024h,002h,018h
	defb 000h,001h,000h,084h,000h,019h
	defb 001h,002h,0b8h,024h,003h,01ah
	defb 001h,002h,0b8h,084h,004h,01bh
	defb 001h,001h,000h,024h,004h,01ch
	defb 001h,001h,000h,084h,001h,01dh
	defb 0ffh
door_list_b4ae:
	defb 000h,014h,098h,028h,000h,005h
	defb 0ffh
; B4B5h. One word per pager_index: 3-byte records indexed by the door id. Bits 7-6 of byte 0 select enter_pager, enter_gfx, enter_pager_set or enter_plain, and its low 6 bits are the new zone or room. Byte 1 holds cell0 (high nibble) and cell1. Byte 2 goes to entry_door and, through door_flag_set, to the door flags.
door_targets:
	defw door_targets_b4dd,door_targets_b4e1,door_targets_b524,door_targets_b537,door_targets_b5c8,door_targets_b647,door_targets_b6a2,door_targets_b6cd
	defw door_targets_b6e9,door_targets_b6f6,door_targets_b6fa,door_targets_b752,door_targets_b75f,door_targets_b772,door_targets_b78b,door_targets_b523
	defw door_targets_b523,door_targets_b523,door_targets_b792,door_targets_b7ed
door_targets_b4dd:
	defb 001h,017h,000h
	defb 0ffh
door_targets_b4e1:
	defb 000h,047h,000h
	defb 001h,029h,004h
	defb 041h,017h,00dh
	defb 042h,017h,00eh
	defb 001h,019h,001h
	defb 043h,017h,00fh
	defb 001h,055h,009h
	defb 001h,056h,00ah
	defb 044h,017h,011h
	defb 001h,045h,006h
	defb 001h,046h,007h
	defb 044h,017h,014h
	defb 007h,019h,000h
	defb 081h,025h,002h
	defb 081h,027h,003h
	defb 081h,039h,005h
	defb 0c4h,017h,012h
	defb 081h,047h,008h
	defb 0c4h,016h,010h
	defb 0c4h,018h,015h
	defb 081h,057h,00bh
	defb 0c4h,017h,013h
door_targets_b523:
	defb 0ffh
door_targets_b524:
	defb 045h,017h,003h
	defb 046h,017h,004h
	defb 046h,027h,005h
	defb 082h,036h,000h
	defb 082h,038h,001h
	defb 082h,048h,002h
	defb 0ffh
door_targets_b537:
	defb 003h,018h,002h
	defb 003h,018h,003h
	defb 003h,017h,000h
	defb 003h,017h,001h
	defb 047h,017h,025h
	defb 048h,017h,026h
	defb 003h,037h,011h
	defb 003h,029h,009h
	defb 003h,038h,014h
	defb 003h,028h,007h
	defb 04bh,017h,029h
	defb 04ch,017h,02ah
	defb 049h,017h,027h
	defb 04ah,017h,028h
	defb 003h,037h,012h
	defb 003h,046h,017h
	defb 003h,046h,018h
	defb 003h,027h,006h
	defb 003h,036h,00eh
	defb 003h,047h,01bh
	defb 003h,028h,008h
	defb 04dh,017h,02ch
	defb 04ch,017h,02bh
	defb 003h,036h,00fh
	defb 003h,036h,010h
	defb 003h,056h,01dh
	defb 003h,056h,01eh
	defb 003h,037h,013h
	defb 003h,057h,020h
	defb 003h,046h,019h
	defb 003h,046h,01ah
	defb 003h,057h,021h
	defb 003h,047h,01ch
	defb 003h,056h,01fh
	defb 003h,058h,023h
	defb 003h,057h,022h
	defb 04eh,017h,02dh
	defb 083h,025h,004h
	defb 083h,026h,005h
	defb 083h,035h,00ch
	defb 083h,036h,00dh
	defb 083h,029h,00ah
	defb 083h,029h,00bh
	defb 083h,039h,016h
	defb 083h,038h,015h
	defb 083h,059h,024h
	defb 003h,049h,02fh
	defb 003h,039h,02eh
	defb 0ffh
door_targets_b5c8:
	defb 004h,025h,005h
	defb 004h,016h,002h
	defb 004h,015h,001h
	defb 058h,017h,01bh
	defb 058h,018h,01ch
	defb 004h,015h,000h
	defb 04fh,017h,01fh
	defb 004h,027h,008h
	defb 004h,026h,007h
	defb 051h,017h,023h
	defb 004h,039h,011h
	defb 04fh,017h,020h
	defb 04fh,017h,021h
	defb 004h,037h,00eh
	defb 004h,036h,00dh
	defb 004h,039h,010h
	defb 004h,038h,00fh
	defb 004h,029h,00ah
	defb 050h,017h,022h
	defb 054h,017h,026h
	defb 004h,057h,017h
	defb 052h,017h,024h
	defb 053h,017h,025h
	defb 004h,047h,014h
	defb 055h,017h,027h
	defb 056h,017h,028h
	defb 057h,017h,029h
	defb 084h,019h,003h
	defb 084h,019h,004h
	defb 084h,025h,006h
	defb 0cfh,027h,01fh
	defb 084h,025h,006h
	defb 084h,035h,00bh
	defb 084h,035h,00ch
	defb 084h,045h,012h
	defb 084h,028h,009h
	defb 084h,049h,015h
	defb 084h,055h,016h
	defb 084h,047h,013h
	defb 084h,057h,018h
	defb 084h,057h,019h
	defb 084h,057h,01ah
	defb 0ffh
door_targets_b647:
	defb 065h,017h,011h
	defb 005h,027h,003h
	defb 059h,017h,012h
	defb 005h,026h,001h
	defb 05ah,017h,013h
	defb 005h,037h,009h
	defb 05bh,017h,014h
	defb 05ch,017h,015h
	defb 05dh,017h,016h
	defb 005h,027h,005h
	defb 05eh,017h,017h
	defb 05fh,017h,018h
	defb 060h,017h,019h
	defb 061h,017h,01ah
	defb 062h,017h,01bh
	defb 063h,017h,01ch
	defb 064h,017h,01dh
	defb 085h,026h,000h
	defb 085h,027h,002h
	defb 085h,027h,004h
	defb 085h,028h,006h
	defb 085h,028h,007h
	defb 085h,036h,008h
	defb 085h,038h,00ah
	defb 085h,038h,00bh
	defb 085h,046h,00ch
	defb 085h,046h,00dh
	defb 085h,047h,00eh
	defb 085h,047h,00fh
	defb 085h,048h,010h
	defb 0ffh
door_targets_b6a2:
	defb 006h,037h,001h
	defb 006h,027h,000h
	defb 006h,047h,003h
	defb 006h,037h,002h
	defb 006h,058h,005h
	defb 006h,048h,004h
	defb 067h,017h,00ch
	defb 068h,017h,00dh
	defb 066h,016h,00ah
	defb 066h,017h,00bh
	defb 086h,0c5h,008h
	defb 086h,0c6h,009h
	defb 086h,0b6h,006h
	defb 086h,0b6h,007h
	defb 0ffh
door_targets_b6cd:
	defb 001h,059h,00ch
	defb 069h,017h,003h
	defb 06ah,017h,008h
	defb 087h,029h,001h
	defb 0e9h,018h,006h
	defb 0e9h,027h,007h
	defb 0e9h,017h,004h
	defb 0e9h,017h,005h
	defb 087h,045h,002h
	defb 0ffh
door_targets_b6e9:
	defb 008h,027h,001h
	defb 008h,017h,000h
	defb 008h,067h,003h
	defb 008h,057h,002h
	defb 0ffh
door_targets_b6f6:
	defb 00bh,027h,000h
	defb 0ffh
door_targets_b6fa:
	defb 00bh,046h,001h
	defb 00ah,044h,002h
	defb 00ah,034h,001h
	defb 00ah,064h,004h
	defb 00ah,054h,003h
	defb 071h,017h,00eh
	defb 070h,017h,015h
	defb 06bh,017h,016h
	defb 06ch,017h,017h
	defb 06dh,017h,018h
	defb 06fh,017h,01ch
	defb 06dh,027h,019h
	defb 06dh,027h,01ah
	defb 06eh,017h,01bh
	defb 08ah,064h,005h
	defb 0f1h,027h,011h
	defb 0f1h,027h,012h
	defb 0f1h,017h,00fh
	defb 0f1h,026h,010h
	defb 0f1h,028h,014h
	defb 0f1h,027h,013h
	defb 08ah,048h,006h
	defb 08ah,048h,007h
	defb 08ah,04ah,008h
	defb 08ah,058h,009h
	defb 08ah,068h,00bh
	defb 08ah,068h,00ch
	defb 08ah,069h,00dh
	defb 08ah,05ah,00ah
	defb 0ffh
door_targets_b752:
	defb 009h,017h,000h
	defb 00ah,016h,000h
	defb 072h,017h,003h
	defb 08bh,048h,002h
	defb 0ffh
door_targets_b75f:
	defb 00ch,046h,003h
	defb 073h,017h,004h
	defb 074h,017h,005h
	defb 00ch,036h,000h
	defb 08ch,037h,001h
	defb 08ch,038h,002h
	defb 0ffh
door_targets_b772:
	defb 00dh,046h,002h
	defb 075h,017h,005h
	defb 00dh,036h,000h
	defb 076h,017h,006h
	defb 077h,017h,007h
	defb 08dh,037h,001h
	defb 08dh,046h,003h
	defb 08dh,048h,004h
	defb 0ffh
door_targets_b78b:
	defb 00eh,036h,001h
	defb 00eh,026h,000h
	defb 0ffh
door_targets_b792:
	defb 012h,029h,006h
	defb 012h,037h,00bh
	defb 012h,028h,003h
	defb 012h,027h,002h
	defb 012h,029h,005h
	defb 012h,028h,004h
	defb 012h,019h,000h
	defb 012h,02ah,009h
	defb 012h,039h,00fh
	defb 012h,029h,007h
	defb 078h,017h,016h
	defb 012h,027h,001h
	defb 078h,017h,017h
	defb 078h,018h,01ah
	defb 078h,018h,01bh
	defb 012h,029h,008h
	defb 078h,017h,018h
	defb 078h,017h,019h
	defb 078h,018h,01ch
	defb 012h,057h,015h
	defb 078h,018h,01dh
	defb 012h,047h,013h
	defb 092h,036h,00ah
	defb 092h,037h,00ch
	defb 092h,046h,010h
	defb 092h,047h,011h
	defb 092h,037h,00dh
	defb 092h,038h,00eh
	defb 092h,047h,012h
	defb 092h,048h,014h
	defb 0ffh
door_targets_b7ed:
	defb 013h,038h,001h
	defb 013h,028h,000h
	defb 013h,048h,003h
	defb 013h,038h,002h
	defb 079h,017h,005h
	defb 093h,048h,004h
	defb 0ffh
; B800h. The helicopter's sprites. While it rises, what is below row burst is not drawn.
heli_parts_draw:
	ld a,(ix+actor.state)
	cp 002h
	ret c
	jr nz,heli_state_2
	ld a,(ix+heli.burst_wait)
	and a
	ret nz
heli_state_2:
	cp 004h
	jp nc,heli_cell_step
	ld bc,00040h
	call bank_04_05.sprites_hide_4
	ld a,(ix+actor.frame)
	ld hl,parts_tab
	call lookup_word
	exx
	ld a,(ix+heli.burst)
	sub 028h
	ld d,a
	ld e,0c0h
	ld c,080h
	exx
	call heli_parts_load
	jp heli_clear_rows
; B833h. DE is DC28h, then it copies the record at HL.
heli_parts_load:
	ld de,sprite_attr+028h
; B836h. C is the count at HL. Each step writes a pair.
heli_parts_pairs:
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
heli_pair_loop:
	ld a,(hl)
	add a,(ix+actor.pos_y)
	exx
	add a,d
	cp c
	exx
	jr c,heli_y_store
	ld a,0e0h
heli_y_store:
	ld (de),a
	inc hl
	ld a,(hl)
	add a,(ix+actor.pos_x)
	exx
	add a,e
	exx
	cp 0b0h
	jr c,heli_x_store
	push af
	ld a,0e0h
	ld (de),a
	pop af
heli_x_store:
	inc de
	ld (de),a
	inc hl
	inc de
	ld a,c
	ld (de),a
	inc de
	inc de
	inc c
	inc c
	inc c
	inc c
	djnz heli_pair_loop
	ret
; B867h. Fills 80h bytes at DAA0h with A.
fill_daa0:
	ld hl,sprite_color+0a0h
	ld bc,0007fh
	jp fill_with
; B870h. cell0 minus 7, compared with 2.
heli_cell_step:
	ld a,(cell0)
	sub 007h
	cp 002h
	ld bc,0001fh
	call c,bank_04_05.sprites_hide_4
	call bank_04_05.actor_cell
	ret nz
	ld a,(ix+actor.frame)
	ld hl,chunk_tab
	call lookup_word
	exx
	ld de,00000h
	ld c,0c0h
	exx
	call heli_parts_load
	ld a,(ix+heli.blades)
	and a
	ld hl,chunk_bca0
	jr z,heli_chunk_pick
	ld hl,chunk_bcaa
heli_chunk_pick:
	exx
	ld a,(ix+actor.frame)
	ld hl,heli_rotor_spots
	call lookup_word
	ex de,hl
	ld c,0c0h
	exx
	ld de,sprite_attr+038h
	call heli_parts_pairs
	ld a,00fh
	call fill_daa0
heli_clear_rows:
	ld hl,sprite_attr+028h
	ld de,sprite_color+0a0h
	ld b,008h
heli_row_loop:
	push bc
	push hl
	push de
	ld a,(hl)
	sub 0b0h
	cp 010h
	jr nc,heli_row_next
	inc a
	ld c,a
	sub 010h
	neg
	call add_de_a
	ld h,d
	ld l,e
	inc de
	ld b,000h
	ld (hl),b
	ldir
heli_row_next:
	pop de
	pop hl
	ld a,004h
	call add_hl_a
	ld a,010h
	call add_de_a
	pop bc
	djnz heli_row_loop
	ret
; B8ECh. One frame of the helicopter, on screens 10h to 13h of Zanzibar rear.
heli_step:
	call heli_area
	jp nc,bank_04_05.alert_theme_clear
	ld hl,bgm_helicopter
	call bank_04_05.boss_intro_once
	ld a,(ix+actor.state)
	ld hl,heli_state_tab
	call dispatch_hl
	ld a,(ix+actor.state)
	cp 004h
	ret c
	call heli_area
	ld a,(ix+actor.move)
	call bank_04_05.actor_move_by
	ld a,(ix+actor.state)
	cp 004h
	ret c
	jp bank_04_05.alert_theme_arm
; B919h. Six states of the composite actor, selected by byte 1.
heli_state_tab:
	defw heli_s0_start,heli_s1_wait,heli_s2_anim,heli_s3_shrink,heli_s4_reset,heli_s5_move
; B925h. Carry on its four screens.
heli_area:
	ld a,(screen_id)
	sub 010h
	cp 004h
	ret
; B92Dh. Returns when bank_04_05.actor_cell is NZ. Sets story_heli_met and stores 1 at busy.
heli_s0_start:
	call bank_04_05.actor_cell
	ret nz
	ld hl,story_flags+(story_heli_met>>3)
	set 7-(story_heli_met&7),(hl)
	ld a,001h
	ld (busy),a
	ld l,000h
	ld c,060h
	call heli_from_other
	xor a
	ld (ix+actor.frame),a
	ld (ix+heli.burst),060h
	call unpack_6860
	ld a,007h
	call fill_daa0
	ld (ix+actor.timer),010h
	jp heli_next_state
; B959h. Counts byte 0Eh down.
heli_s1_wait:
	dec (ix+actor.timer)
	ret nz
	call bank_04_05.alert_theme_set
	ld (ix+actor.timer),000h
	ld (ix+heli.burst_wait),014h
heli_next_state:
	inc (ix+actor.state)
	ret
; B96Ch. vram_page of 0 uses 48h, otherwise 18h, then issues lmmm.
heli_copy_pic:
	ld a,(vram_page)
	and a
	ld a,048h
	jr z,heli_copy_go
	ld a,018h
heli_copy_go:
	ld b,030h
	ld h,b
	ld de,04800h
	jp lmmm
; B97Fh. Byte 1Fh clear skips the countdown.
heli_s2_anim:
	ld a,(ix+heli.burst_wait)
	and a
	jr z,heli_s2_step
	dec (ix+heli.burst_wait)
	ret nz
heli_s2_step:
	ld c,003h
	call heli_s2_frame
	ld a,(ix+actor.timer)
	cp 040h
	ret c
	jp heli_next_state
; B997h. Byte 0Fh compared with 50h.
heli_s3_shrink:
	ld a,(ix+heli.burst)
	cp 050h
	ld c,001h
	jr nc,heli_s3_step
	dec c
heli_s3_step:
	call heli_s2_frame
	dec (ix+heli.burst)
	ld a,(ix+heli.burst)
	ld l,a
	ld e,a
	push af
	ld h,000h
	ld d,048h
	ld bc,03001h
	call hmmm_from_other
	pop af
	jr z,heli_s3_end
	ld c,(ix+heli.burst)
	ld a,060h
	sub c
	ld l,a
; B9C1h. DE is 4800h. H and B are 30h. Copies from the other page.
heli_from_other:
	ld de,04800h
	ld h,030h
	ld b,030h
	jp hmmm_from_other
; B9CBh. Clears busy and unpacks 670Eh.
heli_s3_end:
	xor a
	ld (busy),a
	call unpack_670e
	jp heli_next_state
; B9D5h. Clears bytes 0Fh, 0Dh, 18h, and 9.
heli_s4_reset:
	xor a
	ld (ix+heli.burst),a
	ld (ix+actor.frame),a
	ld (ix+heli.blades),a
	ld (ix+actor.dpos1),a
	inc a
	ld (ix+boss.can_hit),a
	ld (ix+actor.dpos0),004h
	ld (ix+actor.move),003h
	call heli_burst_delay
	call bgm_boss_fight_2
	call snd_stop_sfx
	jp heli_next_state
; B9FAh. Saves BC and calls the 8 by 8 copy.
heli_s2_frame:
	push bc
	call heli_blink
	pop bc
	inc (ix+actor.timer)
	ld a,(ix+actor.timer)
	and c
	ret nz
	ld a,(ix+actor.frame)
	inc a
	cp 003h
	jr c,heli_frame_store
	xor a
heli_frame_store:
	ld (ix+actor.frame),a
	ret
; BA14h. Bit 3 of byte 0Eh selects 2038h or 5058h.
heli_blink:
	ld a,(ix+actor.timer)
	and 008h
	ld hl,02038h
	jr z,heli_blink_go
	ld hl,05058h
heli_blink_go:
	push hl
	ld e,018h
	call heli_blit
	pop hl
	ld h,l
	ld e,030h
; BA2Bh. L is 70h and BC is 0808h.
heli_blit:
	ld l,070h
	ld bc,00808h
	ld a,(ix+actor.state)
	cp 002h
	jr z,heli_blit_alt
	ld d,040h
	ld a,(vram_page)
	xor 001h
	rlca
	rlca
	or 002h
	jp hmmm
; BA45h. D is 58h. vram_page is shifted left twice.
heli_blit_alt:
	ld d,058h
	ld a,(vram_page)
	rlca
	rlca
	or 002h
	jp hmmm
; BA51h. Calls the screen check, the countdown, and the 08100h path.
heli_s5_move:
	call heli_screen_hit
	call heli_flash_tick
	call heli_hit_check
	call heli_edge_check
	ld a,(ix+actor.frame)
	ld b,(ix+actor.pos_y)
	ld c,(ix+actor.pos_x)
	ld d,(ix+actor.cell0)
	ld e,(ix+actor.cell1)
	ld hl,heli_turn_points
	call dispatch_hl
	call c,heli_dir_next
	ld a,(ix+heli.blades)
	xor 001h
	ld (ix+heli.blades),a
	ret
; BA7Eh. The next of its eight ways: down, down right, right, and on round.
heli_dir_next:
	ld a,(ix+actor.frame)
	inc a
	and 007h
	ld (ix+actor.frame),a
	ld hl,heli_ways
	call lookup_word
	ld (ix+actor.dpos1),h
	ld (ix+actor.dpos0),l
	ret
; dy and dx for the eight ways it can fly.
heli_ways:
	defb 004h,000h,004h,004h,000h,004h,0fch,004h,0fch,000h,0fch,0fch,000h,0fch,004h,0fch
; BAA4h. Eight edge tests, one per direction of byte 0Dh. Each compares D and B with a screen edge and returns the carry.
heli_turn_points:
	defw edge_dir0,edge_dir1,edge_dir2,edge_dir3,edge_dir4,edge_dir5,edge_dir6,edge_dir7
edge_dir0:
	ld hl,00740h
heli_edge_cmp:
	ld a,d
	cp h
	jr nz,edge_none
	ld a,b
	cp l
	ccf
	ret
; BABFh. Clears carry and returns.
edge_none:
	or a
	ret
; BAC1h. HL is 0780h.
edge_dir1:
	ld hl,00780h
	jr heli_edge_cmp
; BAC6h. HL is 0840h.
edge_dir2:
	ld hl,00840h
	ld d,e
	ld b,c
	jr heli_edge_cmp
; BACDh. HL is 0880h.
edge_dir3:
	ld hl,00880h
	ld d,e
	ld b,c
	jr heli_edge_cmp
; BAD4h. HL is 0880h, then D is compared with H.
edge_dir4:
	ld hl,00880h
edge_cmp_b:
	ld a,d
	cp h
	jr nz,edge_none
	ld a,b
	cp l
	ret
; BADEh. HL is 0840h.
edge_dir5:
	ld hl,00840h
	jr edge_cmp_b
; BAE3h. HL is 0780h.
edge_dir6:
	ld hl,00780h
	ld d,e
	ld b,c
	jr edge_cmp_b
; BAEAh. HL is 0740h.
edge_dir7:
	ld hl,00740h
	ld d,e
	ld b,c
	jr edge_cmp_b
; BAF1h. Byte 7 clear tests byte 5 against C0h.
heli_edge_check:
	ld a,(ix+actor.dpos0)
	and a
	jr nz,heli_edge_x
	ld a,(ix+actor.pos_x)
	sub 0c0h
	cp 040h
	ret nc
	ld a,(ix+actor.dpos1)
	rla
	jr c,heli_wrap_y_dec
	inc (ix+actor.cell1)
	ld (ix+actor.pos_x),000h
	ret
; BB0Dh. Counts byte 0Bh down and stores C0h in byte 5.
heli_wrap_y_dec:
	dec (ix+actor.cell1)
	ld (ix+actor.pos_x),0c0h
	ret
; BB15h. Byte 3 minus C0h, compared with 40h.
heli_edge_x:
	ld a,(ix+actor.pos_y)
	sub 0c0h
	cp 040h
	ret nc
	ld a,(ix+actor.dpos0)
	rla
	jr c,heli_wrap_x_inc
	dec (ix+actor.cell0)
	ld (ix+actor.pos_y),000h
	ret
; BB2Bh. Counts byte 0Ah up and stores C0h in byte 3.
heli_wrap_x_inc:
	inc (ix+actor.cell0)
	ld (ix+actor.pos_y),0c0h
	ret
; BB33h. Returns carry when screen_id is below 10h.
heli_screen_hit:
	ld a,(screen_id)
	cp 010h
	ret c
	call bank_04_05.actor_cell
	jp z,sfx_heli_near
	jp sfx_heli_far
; BB42h. The screen flickers while heli_hit_flash counts down.
heli_flash_tick:
	ld hl,heli_hit_flash
	ld a,(hl)
	and a
	ret z
	dec (hl)
	rra
	ld bc,00f07h
	jr c,heli_flash_vdp
	ld b,007h
heli_flash_vdp:
	jp WRTVDP
; BB54h. At the end of the wait, on Snake's screen, a burst of 0Ch shots begins. It is
; aimed once, at its start.
heli_burst_start:
	dec (ix+heli.burst_wait)
	ret nz
	call bank_04_05.actor_cell
	jr nz,heli_burst_delay
	ld a,(ix+heli.burst)
	and a
	jr nz,heli_burst_delay
	ld (ix+heli.burst),00ch
	call bank_04_05.snake_pos
	ld a,l
	sub 010h
	ld l,a
	ld d,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	ld a,0f0h
	ld b,001h
	call aim_as_0f
	ld (ix+heli.aim_dx),h
	ld (ix+heli.aim_dx_frac),l
	ld (ix+heli.aim_dy),d
	ld (ix+heli.aim_dy_frac),e
	ld h,(ix+actor.pos_x)
	ld l,(ix+actor.pos_x_frac)
	ld (heli_fire_x),hl
	ld h,(ix+actor.pos_y)
	ld l,(ix+actor.pos_y_frac)
	ld (heli_fire_y),hl
; BB99h. 4 to 11 frames until the next burst.
heli_burst_delay:
	call rand_byte
	and 007h
	add a,004h
	ld (ix+heli.burst_wait),a
	ret
; BBA4h. bank_04_05.actor_cell returning NZ clears byte 0Fh.
heli_hit_check:
	call bank_04_05.actor_cell
	jr z,heli_burst_step
	ld (ix+heli.burst),000h
; One shot of the burst, each a step further on the line. It ends at the edge of the
; screen.
heli_burst_step:
	ld a,(ix+heli.burst)
	and a
	jr z,heli_burst_start
	dec (ix+heli.burst)
	ld h,(ix+heli.aim_dx)
	ld l,(ix+heli.aim_dx_frac)
	call scale_by_0f
	ld bc,(heli_fire_x)
	add hl,bc
	ex de,hl
	ld h,(ix+heli.aim_dy)
	ld l,(ix+heli.aim_dy_frac)
	call scale_by_0f
	ld bc,(heli_fire_y)
	add hl,bc
	ld l,d
	ld a,h
	sub 008h
	cp 0a8h
	jr nc,heli_burst_end
	ld a,l
	sub 008h
	cp 0a8h
	jp c,bank_04_05.heli_round_fire
heli_burst_end:
	ld (ix+heli.burst),000h
	ret
; BBE8h. Returns when byte 0Fh is 0Ch.
scale_by_0f:
	ld a,(ix+heli.burst)
	sub 00ch
	ret z
	neg
	ld b,a
	add hl,hl
	push de
	ld d,h
	ld e,l
scale_loop:
	add hl,de
	djnz scale_loop
	pop de
	ret
; BBFAh. dx, dy for the 8 directions of byte 0Dh, read with lookup_word.
heli_rotor_spots:
	defb 000h,004h,004h,004h,004h,000h,004h,0fch,000h,0fch,0fch,0fch,0fch,000h,0fch,004h
; BC0Ah. Three sprite part lists for heli_parts_load, selected by byte 0Dh.
parts_tab:
	defw parts_bc10,parts_bc22,parts_bc32
parts_bc10:
	defb 040h,008h,0f8h,028h,0e8h,020h,0e8h,030h,0d8h,038h,0f8h,088h,0e8h,078h,0e8h,088h,0d8h,078h
parts_bc22:
	defb 060h,007h,000h,040h,000h,050h,0f0h,048h,0e0h,050h,0e0h,08ah,0d0h,08ah,0d0h,07ah
parts_bc32:
	defb 07ch,006h,0c8h,020h,000h,04ah,000h,05ah,0f0h,052h,0e0h,052h,0c8h,090h
; BC40h. Eight sprite chunk lists, one per direction. Each is a header pair and four y, x pairs.
chunk_tab:
	defw chunk_bc50,chunk_bc5a,chunk_bc64,chunk_bc6e,chunk_bc78,chunk_bc82,chunk_bc8c,chunk_bc96
chunk_bc50:
	defb 090h,004h,004h,0f8h,0f4h,0f0h,0f4h,000h,0e4h,0f8h
chunk_bc5a:
	defb 080h,004h,0fch,004h,0fch,0f4h,0ech,0fch,0ech,0ech
chunk_bc64:
	defb 060h,004h,0f9h,004h,0f1h,0f4h,001h,0f4h,0f9h,0e4h
chunk_bc6e:
	defb 050h,004h,0f5h,004h,0f5h,0f4h,005h,0fch,005h,0ech
chunk_bc78:
	defb 040h,004h,0ech,0f9h,0fch,0f1h,0fch,001h,00ch,0f9h
chunk_bc82:
	defb 0c0h,004h,0f5h,0edh,0f5h,0fdh,005h,0f5h,005h,005h
chunk_bc8c:
	defb 0b0h,004h,0f9h,0edh,0f1h,0fdh,001h,0fdh,0f9h,00dh
chunk_bc96:
	defb 0a0h,004h,0fch,0edh,0fch,0fdh,0ech,0f5h,0ech,005h
chunk_bca0:
	defb 0d0h,004h,0e9h,0f8h,0f9h,0e8h,009h,0f8h,0f9h,008h
chunk_bcaa:
	defb 0e0h,004h,0f1h,0f1h,001h,0f1h,0f1h,000h,001h,001h
pager7_gate:
	ld a,(pager_index)
	cp 007h
	ret nz
; BCBAh. screen_id of 2, 3, 4, 8, or 9 picks a placement list.
rects_pick:
	ld a,(screen_id)
	cp 002h
	jr z,rects_screen_2
	cp 003h
	jr z,rects_screen_3
	cp 004h
	jp z,rects_screen_4
	cp 008h
	jp z,rects_screen_8
	cp 009h
	jp z,rects_screen_9
	ret
; BCD5h. DE is 3040h and BC is 0206h.
rects_screen_2:
	ld de,03040h
	ld bc,00206h
	call rect_call
	ld de,05030h
	call rect_call
	ld de,09040h
	call map_fill_0
	ld de,03050h
	ld bc,00602h
	call rect_call
	ld de,04070h
	call map_fill_0
	ld de,08030h
	ld bc,00802h
	call map_fill_0
	ld de,05090h
	ld bc,0020eh
	jr rects_last
; BD0Ah. DE is 0040h and BC is 0206h.
rects_screen_3:
	ld de,00040h
	ld bc,00206h
	call rect_call
	ld de,09060h
	call map_fill_0
	ld de,09000h
	ld bc,00402h
	call rect_call
	ld de,09070h
	call map_fill_0
	ld de,03020h
	ld bc,00602h
	call map_fill_0
	ld de,04020h
	ld bc,0020ch
	call map_fill_0
	ld de,00090h
	ld bc,00218h
rects_last:
	jp map_fill_0
; BD43h. DE is 6030h and BC is 0206h.
rects_screen_4:
	ld de,06030h
	ld bc,00206h
	call rect_call
	ld de,00060h
	call map_fill_0
	ld de,03060h
	ld bc,00602h
	call rect_call
	ld de,06050h
	call rect_call
	ld de,09030h
	call map_fill_0
	ld de,04000h
	ld bc,00804h
	call map_fill_0
	ld de,07050h
	ld bc,00204h
	call map_fill_0
	ld bc,00202h
	ld de,00090h
	jr rects_last
; BD81h. DE is 4050h and BC is 0206h.
rects_screen_8:
	ld de,04050h
	ld bc,00206h
	call rect_call
	ld de,06080h
	call map_fill_0
	ld bc,00802h
	ld de,09080h
	call map_fill_0
	ld de,02040h
	ld bc,00404h
	call map_fill_0
	ld de,02080h
	ld bc,00408h
	jr rects_last
; BDAAh. DE is 0020h and BC is 0204h.
rects_screen_9:
	ld de,00020h
	ld bc,00204h
	jr rects_last
; BDB2h. Saves BC and calls map_fill_0.
rect_call:
	push bc
	call map_fill_0
	pop bc
	ret
; BDB8h. IX is bosses. B is 4. Probes the four boss slots and returns the first
; nonzero C in B: 1, 2 or 3 is a live boss fight here. boss_ends_alert ends an alert
; on it, and music_radio refuses the 140.07 radio.
probe_actors:
	ld ix,bosses
	ld b,004h
probe_loop:
	call probe_actor
	ld a,c
	and a
	jr nz,probe_actors_done
	ld de,00020h
	add ix,de
	djnz probe_loop
probe_actors_done:
	ld b,c
	ret
; BDCEh. Byte 0 clear leaves C at 0. One entry per boss kind, from boss_heli:
; heli on screens 10h-13h, Metal Gear on Snake's cell, Black Color on his cell,
; Running Man in gfx_id 29h, Night Sight on tower floor 30, Red Blaster on
; tower floor 30, Predator near cells 4-5, Pettrovich, Grey Fox and Big Boss
; on his cell, Ultrabox never.
; boss_load_prison_b1 loads Night Sight only on prison B1, and bosses_load clears the slots on
; each zone, so his tower-floor-30 test cannot fire. Nothing else found stores
; his kind.
probe_actor:
	ld a,(ix+actor.kind)
	and a
	jr z,probe_0
	dec a
	call dispatch_a
	defw probe_screen_10,probe_cell_hit,probe_cell_state,probe_gfx_29,probe_tower_floor_30,probe_pager_other,probe_near_cell,probe_cell_hit
	defw probe_cell_hit,probe_cell_hit,probe_0
probe_cell_state:
	call bank_04_05.actor_cell
	jr nz,probe_0
	ld a,(ix+actor.state)
	cp 002h
	ld c,001h
	ret c
	jr probe_three
; BDFDh. bank_04_05.actor_cell returning NZ leaves C at 0.
probe_cell_hit:
	call bank_04_05.actor_cell
	jr nz,probe_0
probe_2:
	ld c,002h
	ret
; BE05h. gfx_id of 29h returns C of 2.
probe_gfx_29:
	ld a,(gfx_id)
	cp 029h
	jr z,probe_2
probe_0:
	ld c,000h
	ret
; BE0Fh. screen_id minus 10h, compared with 4.
probe_screen_10:
	ld a,(screen_id)
	sub 010h
	cp 004h
	jr nc,probe_0
probe_state:
	ld a,(ix+actor.state)
	and a
	ld c,001h
	ret z
probe_three:
	ld c,003h
	ret
; BE22h. Tower floor 30 returns C of 2.
probe_tower_floor_30:
	ld a,(pager_index)
	cp zone_tower_floor_30
	jr z,probe_2
	jr probe_0
; BE2Bh. A pager other than Tower floor 30 leaves C at 0.
probe_pager_other:
	ld a,(pager_index)
	cp zone_tower_floor_30
	jr nz,probe_0
	ld c,001h
	ret
; BE35h. Both cells within 4 of the low nibble take C of 1.
probe_near_cell:
	ld hl,(cell0)
	ld a,l
	sub 004h
	cp 002h
	jr nc,probe_0
	ld a,h
	sub 004h
	cp 002h
	jr nc,probe_0
	jr probe_state
; BE48h. Looks up rank and stores the word at search_left.
limit_b5_set:
	ld a,(rank)
	ld hl,limit_b5_tab
	call lookup_word
	ld (search_left),hl
; BE54h. Eight words for limit_b5_set, one per rank.
limit_b5_tab:
	defw 00078h,00078h,00090h,000a0h,000a0h,000a0h,000c8h,000c8h
; BE64h. Returns when car_phase or gfx_id is set.
guard_check:
	ld a,(car_phase)
	and a
	ret nz
	ld a,(gfx_id)
	and a
	ret nz
	ld de,guard_list
guard_loop:
	ld h,d
	ld l,e
	ld a,(hl)
	inc a
	jr z,guard_none
	ld a,(pager_index)
	cp (hl)
	jr nz,guard_next
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,guard_next
	inc hl
	ld a,(entry_pos)
	sub (hl)
	cp 010h
	jr nc,guard_next
	inc hl
	ld a,(entry_pos+1)
	sub (hl)
	cp 020h
	ret c
guard_next:
	ld a,004h
	call add_de_a
	jr guard_loop
; BE9Ch. Clears carry and returns.
guard_none:
	or a
	ret
; BE9Eh. 4-byte records: pager, screen, Y and X of a spot guard_check compares with the player. FFh ends the list.
guard_list:
	defb 000h,008h,02fh,050h
	defb 001h,00bh,09fh,070h
	defb 001h,016h,01fh,060h
	defb 002h,004h,09fh,030h
	defb 002h,004h,09fh,070h
	defb 007h,004h,0a7h,060h
	defb 009h,001h,02fh,050h
	defb 00ah,000h,0a7h,040h
	defb 00bh,001h,0a7h,050h
	defb 00bh,004h,03fh,040h
	defb 00bh,007h,09fh,020h
	defb 00bh,006h,01fh,040h
	defb 00bh,007h,03fh,080h
	defb 00dh,003h,09fh,020h
	defb 0ffh
; BED7h. follow_mode of 4, or phase of 0, returns with bit 0 set.
phase_or_gate:
	ld a,(follow_mode)
	cp 004h
	jr z,slot_or_bit0
	ld a,(phase)
	and a
	jr z,slot_or_bit0
	ld hl,story_flags+(story_holly_back>>3)
	and 080h>>(story_holly_back&7)
	ret nz
	ld a,(spawn_blocked)
	and a
	jr nz,slot_find
	ld a,(car_phase)
	cp 002h
	ret nz
slot_find:
	ld ix,beam_actors
	ld b,004h
slot_find_loop:
	ld a,(ix+actor.kind)
	and a
	ret nz
	ld de,00040h
	add ix,de
	djnz slot_find_loop
	xor a
	ret
; BF0Ah. Sets bit 0 of A and returns.
slot_or_bit0:
	or 001h
	ret
; BF0Dh. Clears 40h bytes at IX and stores 1 in byte 0.
slot_init:
	exx
	push ix
	pop hl
	ld bc,0003fh
	call fill_byte
	exx
	ld (ix+actor.kind),001h
	ld (ix+actor.pos_y),d
	ld (ix+actor.pos_x),e
	ld de,(cell0)
	ld (ix+actor.cell0),e
	ld (ix+actor.cell1),d
	ld (ix+actor.hits),003h
	xor a
	ld (ix+actor.state),a
	ld (ix+actor.wait),a
	ld (ix+guard.shake),a
	ld (ix+guard.place),c
	ld hl,entry_dir
	ld a,c
	and a
	jr z,slot_dir_from_hl
	dec a
	ld hl,room_entry_dir
	jr z,slot_dir_from_hl
	dec a
	ld c,000h
	jr z,slot_dir_store
	ld c,002h
	jr slot_dir_store
; BF53h. The byte at HL, minus 1, is doubled into C.
slot_dir_from_hl:
	ld a,(hl)
	dec a
	add a,a
	ld c,a
slot_dir_store:
	ld (ix+actor.frame),c
	ret
; BF5Bh. cell0 minus 2, doubled, plus cell1 minus 5.
slot_pick_spot:
	ld bc,(cell0)
	ld a,c
	sub 002h
	add a,a
	ld c,a
	ld a,b
	sub 005h
	add a,c
	ld c,a
	cp 003h
	jr c,slot_pick_store
	ld a,(pager_index)
	cp 00ch
	ld a,c
	jr nz,slot_pick_store
	ld a,004h
slot_pick_store:
	ld c,a
	add a,a
	add a,c
	ld hl,spot_tab
	call add_hl_a
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld a,(hl)
	ld (entry_dir),a
	ret
; BF89h. Five 3-byte records for slot_pick_spot: Y, X and the byte stored at entry_dir.
spot_tab:
	defb 06ch,0b8h,003h
	defb 018h,070h,002h
	defb 0c0h,050h,001h
	defb 048h,008h,004h
	defb 0c0h,070h,001h
; BF98h. Turns A into decimal digits: B counts how many times 0Ah fits, and A keeps the rest.
bcd_div_10:
	ld b,000h
bcd_div_10_loop:
	cp 00ah
	jr c,bcd_pack
	sub 00ah
	inc b
	jr bcd_div_10_loop
; BFA3h. Shifts B left twice.
bcd_pack:
	sla b
	sla b
; BFA7h. Shifts B left twice more and ORs it into A.
bcd_pack_b:
	sla b
	sla b
	or b
	push af
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld de,0cf40h
	call digit_blit
	pop af
	and 00fh
	ld de,0d540h
; BFBFh. A times 8, plus 68h, is the row passed to lmmm.
digit_blit:
	add a,a
	add a,a
	add a,a
	add a,068h
	ld h,a
	ld l,068h
	ld bc,00808h
	ld a,(vram_page)
	and a
	ld a,0c8h
	jr z,digit_blit_go
	ld a,0d8h
digit_blit_go:
	jp lmmm
tail_bfd7:
	defb 080h,060h,080h,07fh,080h,060h,080h,040h,080h,020h,080h,000h,080h,0e0h,080h,0c0h
	defb 080h,0a0h,080h,0a0h,080h,0c0h,080h,0e0h,080h,000h,080h,080h,080h,080h,080h,080h
	defb 080h,010h,080h,080h,080h,080h,080h,080h,080h
