; Bank 0F at A000h. page_a000_0f maps this window.


; A000h. Loads the doors of this screen and draws them.
doors_load_step:
	call doors_load
	jr doors_step
; A005h. The same on a new screen: door_flags count down first.
doors_update:
	call doors_load_tick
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
doors_load_tick:
	call door_flags_tick
; A04Ch. Clears doors and fills a slot from each record of this screen, from doors_...
; of the zone or room. The story changes some. On Zanzibar B3 door 0 stands open until
; Natasha is dead. Once she is dead the women's toilet needs no card, and beaten
; bosses take the card off a few more.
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
	jp nz,door_load_on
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
	cp zone_zanzibar_b3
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
	jr nz,door_load_toilet
	ld a,(ix+door.id)
	cp 01ch
	jr nz,door_load_toilet
	ld a,(story_flags+(story_natasha_dead>>3))
	and 080h>>(story_natasha_dead&7)
	jr nz,door_load_no_card
door_load_toilet:
	ld a,(ix+door.kind)
	cp 00ch
	jr nz,door_load_room_29
	ld a,(story_flags+(story_natasha_dead>>3))
	and 080h>>(story_natasha_dead&7)
	jr nz,door_load_no_card
	ld a,(natasha_away)
	and a
	jr z,door_load_room_29
door_load_no_card:
	ld (ix+door.card),000h
door_load_room_29:
	ld a,b
	cp 029h
	jr nz,door_load_zone
	ld a,(screen_id)
	cp 002h
	jr nz,door_load_zone
	ld a,(running_man_door_gone)
	and a
	jr z,door_load_zone
	ld (ix+door.kind),000h
door_load_zone:
	ld a,(pager_index)
	cp zone_tower_floor_30
	jr z,door_load_floor_30
	cp zone_prison_b1
	jr z,door_load_prison_b1
	cp zone_prison_b3
	jr z,door_load_prison_b3
	jr door_load_next
; A0F6h. Tower floor 30: no card once Red Blaster is beaten.
door_load_floor_30:
	ld a,(boss_progress+5)
	inc a
	jr nz,door_load_next
	jr door_load_no_card_b
; A0FEh. Prison B1: doors 0 and 1 need no card once Night Sight is beaten.
door_load_prison_b1:
	ld a,(boss_progress+4)
	inc a
	jr nz,door_load_next
	ld a,(ix+door.id)
	cp 002h
	jr nc,door_load_next
	jr door_load_no_card_b
; A10Dh. Prison B3: door 13h needs no card once Big Boss is beaten.
door_load_prison_b3:
	ld a,(boss_progress+9)
	inc a
	jr nz,door_load_next
	ld a,(ix+door.id)
	cp 013h
	jr nz,door_load_next
door_load_no_card_b:
	ld (ix+door.card),000h
door_load_next:
	ld de,00010h
	add ix,de
door_load_on:
	ld a,006h
	call add_hl_a
	jp doors_load_loop
; A12Bh. Kinds 3 and 4 are drawn as 7 pieces, unless the screen is dark.
door_draw_closed:
	call door_in_dark
	ret c
	ld a,(ix+door.kind)
	sub 003h
	cp 002h
	ret nc
	and a
	ld hl,door_left_cells
	jr z,door_draw_side
	ld hl,door_right_cells
door_draw_side:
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
; A16Dh. Source X of the 7 pieces that door_draw_closed copies for kind 3, a door on
; the left.
door_left_cells:
	defb 088h,098h,0e8h,0d8h,0a8h,0b8h,0c8h
; The same for kind 4, on the right.
door_right_cells:
	defb 080h,090h,0e0h,0d0h,0a0h,0b0h,0c0h
; A17Bh. Carry when the screen is dark and Snake has no night vision: 3F screen 00h and
; 4F screen 0Eh.
door_in_dark:
	ld a,(equipped_item)
	cp equip_night
	jr z,door_in_light
	ld a,(screen_id)
	ld b,a
	ld a,(pager_index)
	sub 003h
	jr z,door_in_dark_3f
	dec a
	jr nz,door_in_light
	ld a,b
	cp 00eh
	jr nz,door_in_light
	ld a,(dark_4f_0e)
	and a
	ret z
	scf
	ret
; A19Ch. Returns when B is set.
door_in_dark_3f:
	ld a,b
	and a
	ret nz
	ld a,(dark_3f_00)
	and a
	ret z
	scf
	ret
; A1A6h. Clears carry and returns.
door_in_light:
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
	defb 020h,018h	; 01h, above
	defb 008h,018h	; 02h, below
	defb 020h,008h	; 03h, left
	defb 020h,008h	; 04h, right
	defb 020h,030h	; 05h, above, in two halves
	defb 008h,030h	; 06h, below, in two halves
	defb 01ah,018h	; 07h, above, in two halves, slanted at the top
	defb 008h,020h	; 08h, below, in two halves
	defb 01eh,018h	; 09h, above
	defb 01ch,020h	; 0Ah, above
	defb 020h,018h	; 0Bh, the men's toilet
	defb 020h,018h	; 0Ch, the women's toilet
	defb 020h,018h	; 0Dh, a flap
	defb 008h,050h	; 0Eh, a way out below
	defb 008h,028h	; 0Fh, below
	defb 008h,020h	; 10h, below
	defb 020h,020h	; 11h, above, in two halves
	defb 010h,020h	; 12h, above, in two halves
	defb 020h,018h	; 13h, the sauna
	defb 008h,070h	; 14h, a way out below
	defb 01eh,019h	; 15h, above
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
	defw door_erase,door_erase,door_frame_left,door_frame_right,door_erase,door_erase,door_bar_draw,door_erase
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
; A238h. Paints it black, and opens it in cell_map.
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
; A255h. Fills C lines by B pixels at the door, on the page that is not shown.
rect_fill_other:
	call door_xy
; A258h. The same at HL.
rect_fill_other_hl:
	ld a,(vram_page)
	xor 001h
	ld d,a
	ld a,0ffh
	jp hmmv
; A263h. L is its Y and H its X.
door_xy:
	ld l,(ix+door.pos_y)
	ld h,(ix+door.pos_x)
	ret
; A26Ah. Kind 3 open: the frame of a door on the left, eight lines side by side.
door_frame_left:
	ld e,001h
	call door_frame_box
	call door_xy
	xor a
	jp door_hgt_clear
; A276h. E is the step from one line to the next, 1 or FFh.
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
	ld de,door_frame_lengths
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
; A2A5h. The lengths of the lines, from the last to the first.
door_frame_lengths:
	defb 024h,028h,02ch,02ch,02ch,02ch,028h,024h
; The same for kind 4, on the right.
door_frame_right:
	ld e,0ffh
	call door_frame_box
	call door_xy
	ld a,0ffh
	jp door_hgt_clear
; A2BAh. Kind 7 open: four lines, each wider than the last, over the black.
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
	cp zone_zanzibar_2f
	ld hl,door_flags+004h
	ld de,door_flags+001h
	jr z,door_flags_set_pair
	cp zone_zanzibar_3f
	ld de,door_flags+025h
	jr z,door_flags_set_pair
	cp zone_zanzibar_b1
	ld hl,door_flags+00eh
	ld de,door_flags+01bh
	ret nz
door_flags_set_pair:
	ld a,0ffh
	ld (hl),a
	ld (de),a
	ret
; A316h. Runs each door of the screen. One that starts to slide becomes the moving
; one. Not while an elevator's doors move, or as Snake leaves the screen.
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
; A348h. This door is moving: door_active_step runs it alone until it is done.
door_active_set:
	ld a,001h
	ld (door_moving),a
	push ix
	pop hl
	ld (door_moving_ptr),hl
	ret
; A354h. One frame of the moving door.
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
	defw door_up_run,door_up_run,door_up_run,door_up_run,door_flap_run,door_way_run,door_down_run,door_down_run
	defw door_split_up_run,door_split_up_run,door_up_run,door_way_run,door_up_run
; A399h. Carry when the door needs no card or Snake has the right one out. Not while
; he throws his things away.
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
; A3BAh. The wrong card.
door_card_no:
	or a
	ret
; A3BCh. A color card is good for three doors in a row: A is 0 for red, 1 for blue and
; 2 for green.
door_card_range:
	inc a
	ld b,a
	add a,a
	add a,b
	sub c
	cp 003h
	ret
; A3C4h. Kind 0Dh, a flap that does not slide. Some want the brooch in its other shape.
door_flap_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_flap_wait,door_flap_draw,door_up_enter,door_enter
door_flap_wait:
	call door_up_asked
	ret nc
	ld a,(pager_index)
	ld b,01ah
	cp 004h
	jr z,door_flap_test
	ld b,004h
door_flap_test:
	ld a,(ix+door.id)
	cp b
	jr nz,door_flap_open
	ld a,(equipped_item)
	cp equip_brooch
	ret nz
	ld a,(pager_index)
	cp zone_zanzibar_4f
	ld b,brooch_hot               ; pager 4 wants the sauna key
	jr z,door_flap_brooch
	ld b,000h                     ; anywhere else, the freezer key
door_flap_brooch:
	ld a,(brooch_frame)
	cp b
	ret nz
	ld a,b
	and a
	jr nz,door_flap_open
	ld hl,story_flags+(story_cold_key_unused>>3)
	res 7-(story_cold_key_unused&7),(hl)
door_flap_open:
	ld a,(ix+door.id)
	call door_flag_set
	jp door_next_state
; A40Fh. It opens at once.
door_flap_draw:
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
	call door_up_asked
	ret nc
	ld (ix+door.shut_wait),014h
	call door_flag_open
	call door_xy
	ld c,(ix+door.height)
	ld b,(ix+door.width)
	ld de,0c8d8h
; A443h. Copies B by C pixels from HL to DE on this page: the door is kept there while
; it slides.
door_part_keep:
	ld a,(vram_page)
	and 003h
	jp hmmm
; A44Bh. Carry when the door should open: open_now, or he has the card, is not crouched
; and walks up against it.
door_up_asked:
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
; A483h. It shuts again, but not while the guards stand at attention.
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
	call door_picture_keep
	ld (ix+door.state),004h
	ld a,(ix+door.id)
	ld hl,door_flags
	call add_hl_a
	ld (hl),000h
	ret
; A4F4h. Snake walks up through the open door.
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
; A514h. Z when he faces up and the stick is held up.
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
; A524h. NZ.
not_pushing:
	ld a,001h
	and a
	ret
; A528h. The same down.
pushing_down:
	ld bc,00200h+in_down
	jr pushing_dir
; A52Dh. Left.
pushing_left:
	ld bc,00300h+in_left
	jr pushing_dir
; A532h. Right.
pushing_right:
	ld bc,00400h+in_right
	jr pushing_dir
; A537h. Draws the shut door at (C0h, D8h), for a door that shuts by itself. The toilets
; have their own pictures.
door_picture_keep:
	call page_8000_1b
	ld a,(ix+door.kind)
	cp 00bh
	ld hl,bank_1b_1c.tileset_zanzibar_4f_0+08ch*16
	jr z,door_picture_keep_go
	cp 00ch
	ld hl,bank_1b_1c.tileset_zanzibar_4f_0+08dh*16
	jr z,door_picture_keep_go
	ld hl,door_picture_tiles
door_picture_keep_go:
	ld bc,00404h
	ld a,002h
	ld (blit_cmd),a
	ld de,0c0d8h
door_picture_keep_row:
	push de
	ld c,004h
door_picture_keep_cell:
	ld a,(hl)
	call blit8_run
	ld a,d
	add a,008h
	ld d,a
	inc hl
	dec c
	jr nz,door_picture_keep_cell
	pop de
	ld a,e
	add a,008h
	ld e,a
	djnz door_picture_keep_row
	jp after_123_a000_0f
; A572h. The door of every kind but the toilets, 4 by 4 tiles.
door_picture_tiles:
	defb 0d8h,09fh,0a0h,0d9h,0dah,0deh,0dfh,0dch,0dah,0cfh,090h,0dch,0dbh,0adh,0aeh,0ddh
; Kinds 0Eh and 14h, a way out in the wall below with no door in it.
door_way_run:
	ld a,(ix+door.state)
	call dispatch_a
	defw door_way_wait,door_down_close,door_down_enter,door_enter
door_way_wait:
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
; A5DCh. Clears the place at (C0h, D4h) where a door is kept while it slides.
door_gap_clear:
	ld hl,0c0d4h
	ld bc,0402ch
	ld d,000h
	jr door_fill_hmmv
; A5E6h. Carry when he stands right above it, clear of its sides.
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
; A600h. It slides to one side, 2 pixels a frame.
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
; A628h. Open: the way is free in cell_map.
door_down_close:
	ld a,(ix+door.width)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	xor a
	jp door_map_open
; A635h. Snake walks down through it.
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
; A6B1h. It slides up its slanted track, 2 pixels a frame.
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
; A6E1h. Open: the way is free in cell_map.
door_left_done:
	call door_xy
	xor a
	call door_hgt_clear
	jp door_next_state
; A6EBh. Clears three rows of cell_map at the door, A to the side of it.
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
; A702h. Snake walks left through it.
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
; A77Ch. The same on the right.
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
; A7ACh. Open: the way is free in cell_map.
door_right_done:
	call door_xy
	dec h
	ld a,0ffh
	call door_hgt_clear
	jp door_next_state
; A7B8h. Snake walks right through it.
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
	call door_up_asked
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
	call door_part_keep
	pop bc
	pop hl
	ld a,h
	add a,b
	ld h,a
	ld de,0e8d8h
	jp door_part_keep
; A807h. The halves slide apart, 2 pixels a frame each.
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
; A84Ch. What is left of one half: C less B pixels wide.
door_split_blit:
	ld a,c
	sub b
	ld b,a
	ld a,(scratch)
	ld c,a
; A853h. lmmm on this page.
blit_page_shift:
	ld a,(vram_page)
	and 003h
	rlca
	rlca
	rlca
	rlca
	jp lmmm
; A85Fh. Open or shut: the row in cell_map. A door that has shut again goes back to
; state 0.
door_up_done:
	ld a,(ix+door.width)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	ld a,(ix+door.height)
	sub 004h
door_map_open:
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
; A890h. Two rows of cell_map, B cells wide, A less 8 below L.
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
; A8B0h. 0 is free. In state 4 the door is shut again, 80h.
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
; A8FEh. The black gap grows from the middle.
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
	call door_up_asked
	ret nc
	call door_flag_open
	jp door_split_draw
; A938h. The same as door_split_up_open, with three slanted lines at the top.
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
; A961h. The slanted top of both halves, three lines, each one pixel further.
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
door_split_save_left:
	call door_split_save_line
	inc b
	dec h
	inc l
	dec d
	inc e
	dec c
	jr nz,door_split_save_left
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
door_split_save_right:
	call door_split_save_line
	inc b
	inc l
	inc e
	dec c
	jr nz,door_split_save_right
	ret
; A99Ah. One line, B pixels wide. None when B is 0 or less.
door_split_save_line:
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
; A9ABh. Snake goes through. The record of the door in door_targets has where to: a
; zone, a room, back to the map, or on in the same room.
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
	defw enter_zone,enter_room,leave_room,enter_same_room
; A9DCh. Hides the four player sprites.
door_hide_player:
	ld hl,sprite_attr
	ld bc,0000fh
	ld a,0e0h
	call fill_with
	call upload_sat_0f
	jp flip_sat
; A9EDh. Through a door to another zone, or to another screen of this one.
enter_zone:
	call door_target_read
	push af
	push bc
	ld a,(hl)
	and 03fh
	ld hl,pager_index
	cp (hl)
	jr z,enter_place
	push bc
	call zone_change_0f
	pop bc
	call place_player
	call save_checkpoint
	jr enter_finish
; AA08h. Another screen of this zone.
enter_place:
	call place_player
enter_finish:
	call sprites_free_all
	call load_zone_map_0f
	pop bc
	pop af
	call enter_metal_gear
	call new_screen_edge_0f
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr z,enter_tower_floor_10
	cp zone_tower_floor_20
	jr z,enter_tower_floor_20
	cp zone_zanzibar_4f
	jr nz,enter_screen_on
	ld a,(screen_id)
	cp 009h
	jr z,enter_alert_off
	ld bc,00000h
	cp 011h
	jr z,enter_set_flags
	cp 006h
	jr z,enter_4f_screen_06
	ld bc,00001h
	cp 016h
	jr z,enter_set_flags
	ld bc,00100h
	cp 007h
	jr nz,enter_screen_on
	call natasha_can_come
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
; AA5Fh. An alert ends here.
enter_alert_off:
	ld a,(phase)
	and a
	ret z
	call hide_sprites
	call phase_end_0f
	jr enter_screen_on
; AA6Ch. The alert ends on screen 06h. On screen 03h the song is bgm_spotted.
enter_tower_floor_10:
	ld a,(screen_id)
	cp 006h
	jr z,enter_alert_off
	cp 003h
	jr nz,enter_screen_on
	call bgm_spotted
	jr enter_screen_on
; AA7Ch. The alert ends on screen 02h.
enter_tower_floor_20:
	ld a,(screen_id)
	cp 002h
	jr nz,enter_screen_on
	jr enter_alert_off
; AA85h. bgm_tail stops while Natasha can come.
enter_4f_screen_06:
	call natasha_can_come
	jr nz,enter_screen_on
	jr enter_set_flags
; AA8Ch. Z when Natasha in uniform is on 4F: Pettrovich has told of her
; (story_told_marv_czech) and Snake has neither card 5 nor the blue card yet.
natasha_can_come:
	ld a,(rec_card5)
	and a
	ret nz
	ld a,(rec_blue)
	and a
	ret nz
	ld a,(story_flags+(story_told_marv_czech>>3))
	and 080h>>(story_told_marv_czech&7)
	jr z,natasha_can_come_no
	xor a
	ret
; AA9Fh. NZ.
natasha_can_come_no:
	or 001h
	ret
; AAA2h. Coming into Prison B3 to Metal Gear, by door kind A: 5 is the way to him, and 6
; the way back. Not once he is beaten.
enter_metal_gear:
	ld b,a
	ld a,(boss_progress+1)
	inc a
	ret z
	ld a,(pager_index)
	cp zone_prison_b3
	ret nz
	ld a,b
	cp 005h
	jr z,enter_metal_gear_in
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
; AADFh. To him: he scrolls in on page 1.
enter_metal_gear_in:
	ld a,001h
	ld (b3_arrival),a
	ld (vram_page),a
	ld a,(split_on_saved)
	ld (split_on),a
	ld bc,01600h
	call WRTVDP
	jp screen_off
; AAF6h. The new cell and the door Snake comes out of, which opens. He stands up, if
; he was crouching. A is the kind of the door he went in by, B the one he comes out
; of, and HL the record.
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
; AB4Fh. Into a room. Bits 0 to 5 of the target are the gfx_id, and the zone stays.
; The collapsed floors are whole again.
enter_room:
	call door_target_read
	ld a,(hl)
	and 03fh
	ld (gfx_id),a
	push de
	push bc
	call sprites_free_all
	call load_zone_map_0f
	call pack_screens_0f
	call radar_blank_other_0f
	xor a
	ld (hamster_out),a
	ld (hamster_wait),a
	ld (hamster_back),a
	ld (collapse_slots),a
	ld (collapse_slots+8),a
	pop bc
	call place_player
	pop de
	call enter_room_alert
	call load_room_spawns_0f
	call call_roadblock_load_0a
	call new_room_screen_door_0f
	call load_mines_0f
	ld a,(gfx_id)
	cp 002h
	jr z,arm_anthem
	cp 026h
	jr z,pump_sound
	cp 031h
	jr z,enter_room_song
	cp 039h
	ret nz
enter_room_song:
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
; ABB0h. Room 26h by its middle screen: song 35h.
pump_sound:
	ld a,(cell1)
	cp 007h
	ret nz
	jp sfx_pump
; ABB9h. Puts Snake beside the door he comes out of, B. At cell (2, 8) of Prison B3 he
; stands at Y 60h, X 70h.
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
; ABD9h. The door list of the room or the zone.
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
; ABF9h. The door's Y and X, plus the offsets of its kind.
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
; Rooms 02h, 29h, 2Dh and 31h end an alert, and so does the women's toilet (door kind
; D 0Ch).
enter_room_alert:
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
; AC5Eh. Out of a room, back to the map. bits 0 to 5 of the target are the zone.
leave_room:
	call door_target_read
	ld a,(hl)
	and 03fh
	ld (pager_index),a
	ld a,(gfx_id)
	push af
	push bc
	call zone_tiles_restore_0f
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
	jr nz,leave_room_draw
	ld a,080h
	ld (bosses+020h+actor.pos_y),a
	ld a,078h
	ld (bosses+020h+actor.pos_x),a
leave_room_draw:
	call new_screen_edge_0f
	call load_mines_0f
	ld c,004h
	call laid_forget_0f
	pop af
	cp 002h
	jr z,leave_anthem
	cp 031h
	jr z,leave_room_song
	cp 039h
	ret nz
	xor a
	ld (hamster_phase),a
leave_room_song:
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
; ACCDh. From one screen of a room to another.
enter_same_room:
	call door_target_read
	push bc
	call sprites_free_all
	call load_zone_map_0f
	pop bc
	call place_player
	jp new_room_screen_door_0f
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
	defw doors_zanzibar_exterior,doors_zanzibar_1f,doors_zanzibar_2f,doors_zanzibar_3f,doors_zanzibar_4f,doors_zanzibar_b1,doors_zanzibar_b2,doors_zanzibar_rear
	defw doors_zanzibar_b3,doors_tower_exterior,doors_tower_rear,doors_floor_1,doors_floor_10,doors_floor_20,doors_floor_30,doors_none
	defw doors_none,doors_none,doors_prison_b3,doors_prison_b1
; Zanzibar exterior.
doors_zanzibar_exterior:
	defb 008h,00ah,01ah,050h,001h,000h
	defb 0ffh
; Zanzibar 1F.
doors_zanzibar_1f:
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
; Tower roof, Tower stairs, Prison escape. No doors.
doors_none:
	defb 0ffh
; Zanzibar 2F.
doors_zanzibar_2f:
	defb 003h,003h,068h,040h,002h,000h
	defb 005h,004h,020h,07fh,001h,001h
	defb 008h,004h,080h,07fh,001h,002h
	defb 0ffh
; Zanzibar 3F.
doors_zanzibar_3f:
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
; Zanzibar 4F.
doors_zanzibar_4f:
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
; Zanzibar B1.
doors_zanzibar_b1:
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
; Zanzibar B2.
doors_zanzibar_b2:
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
; Zanzibar rear.
doors_zanzibar_rear:
	defb 004h,002h,0b8h,064h,004h,000h
	defb 009h,009h,042h,064h,002h,001h
	defb 00ch,009h,042h,044h,002h,002h
	defb 0ffh
; Zanzibar B3.
doors_zanzibar_b3:
	defb 000h,015h,002h,014h,006h,000h
	defb 002h,002h,0b8h,014h,006h,001h
	defb 009h,015h,002h,054h,005h,002h
	defb 00ah,002h,0b8h,054h,005h,003h
	defb 0ffh
; Tower exterior.
doors_tower_exterior:
	defb 001h,00ah,01ah,050h,004h,000h
	defb 0ffh
; Tower rear.
doors_tower_rear:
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
; Tower floor 1.
doors_floor_1:
	defb 001h,002h,0b8h,054h,004h,000h
	defb 006h,001h,000h,044h,006h,001h
	defb 008h,001h,040h,064h,007h,002h
	defb 0ffh
; Tower floor 10.
doors_floor_10:
	defb 003h,001h,000h,064h,007h,000h
	defb 004h,001h,080h,024h,004h,001h
	defb 005h,001h,080h,084h,001h,002h
	defb 006h,002h,0b8h,064h,007h,003h
	defb 0ffh
; Tower floor 20.
doors_floor_20:
	defb 000h,001h,000h,064h,007h,000h
	defb 001h,001h,080h,084h,006h,001h
	defb 002h,002h,0b8h,064h,007h,002h
	defb 002h,001h,080h,034h,003h,003h
	defb 004h,001h,080h,024h,006h,004h
	defb 0ffh
; Tower floor 30.
doors_floor_30:
	defb 003h,001h,000h,064h,0ffh,000h
	defb 004h,002h,0b8h,064h,0ffh,001h
	defb 0ffh
; Prison B3.
doors_prison_b3:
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
; Prison B1.
doors_prison_b1:
	defb 003h,001h,000h,084h,0ffh,000h
	defb 004h,002h,0b8h,084h,0ffh,001h
	defb 004h,001h,000h,094h,009h,002h
	defb 005h,002h,0b8h,094h,009h,003h
	defb 005h,00dh,010h,048h,000h,004h
	defb 0ffh
; B153h. One word per pager_index: a list of door ids that door_flag_set matches. Bit 7 of an id makes the door flag FFh, otherwise 4. FFh ends a list.
door_flag_lists:
	defw follow_doors_zanzibar_exterior,follow_doors_zanzibar_1f,follow_doors_zanzibar_2f,follow_doors_zanzibar_3f,follow_doors_zanzibar_4f,follow_doors_zanzibar_b1,follow_doors_zanzibar_b2,follow_doors_zanzibar_exterior
	defw follow_doors_zanzibar_b3,follow_doors_tower_exterior,follow_doors_tower_rear,follow_doors_floor_1,follow_doors_floor_10,follow_doors_floor_20,follow_doors_floor_30,follow_doors_tower_roof
	defw follow_doors_tower_roof,follow_doors_tower_roof,follow_doors_prison_b3,follow_doors_prison_b1
; Zanzibar 1F.
follow_doors_zanzibar_1f:
	defb 006h,007h,009h,00ah,00ch
; Zanzibar exterior, Zanzibar rear.
follow_doors_zanzibar_exterior:
	defb 0ffh
; Zanzibar 2F.
follow_doors_zanzibar_2f:
	defb 000h,081h,002h,003h,084h,005h,0ffh
; Zanzibar 3F.
follow_doors_zanzibar_3f:
	defb 084h,005h,088h,00ah,00dh,013h,094h,099h,09ah,01bh,09ch,09dh,09eh,09fh,0a0h,0a1h
	defb 022h,023h,0a4h,0a5h,026h,028h,0adh,0ffh
; Zanzibar 4F.
follow_doors_zanzibar_4f:
	defb 00dh,00eh,014h,095h,017h,0a4h,0ffh
; Zanzibar B1.
follow_doors_zanzibar_b1:
	defb 000h,001h,002h,003h,004h,005h,086h,007h,008h,009h,00ah,00bh,00ch,00dh,08eh,00fh
	defb 010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,01ah,09bh,01ch,01dh,0ffh
; Zanzibar B2.
follow_doors_zanzibar_b2:
	defb 000h,001h,002h,003h,0ffh
; Zanzibar B3.
follow_doors_zanzibar_b3:
	defb 080h,081h,082h,083h
; Tower exterior.
follow_doors_tower_exterior:
	defb 0ffh
; Tower rear.
follow_doors_tower_rear:
	defb 008h,089h,08bh,08ch,017h,098h,099h,09ah,0ffh
; Tower floor 1.
follow_doors_floor_1:
	defb 002h,003h,0ffh
; Tower floor 10.
follow_doors_floor_10:
	defb 001h,002h,004h,005h,0ffh
; Tower floor 20.
follow_doors_floor_20:
	defb 001h,005h,0ffh
; Tower floor 30.
follow_doors_floor_30:
	defb 080h,081h
; Tower roof, Tower stairs, Prison escape.
follow_doors_tower_roof:
	defb 0ffh
; Prison B1.
follow_doors_prison_b1:
	defb 080h,081h,0ffh
; Prison B3.
follow_doors_prison_b3:
	defb 080h,085h,086h,087h,089h,08ah,08ch,08dh,08eh,090h,091h,092h,094h,096h,097h,098h
	defb 099h,09ah,09bh,09ch,09dh,0ffh
; B200h. One word per gfx_id (1 to 39h): the door records for that gfx_id, in the same 6-byte layout as door_lists_zone.
door_lists_room:
	defw doors_room_01,doors_room_02,doors_room_03,doors_room_04,doors_room_05,doors_room_06,doors_room_07,doors_room_08
	defw doors_room_09,doors_room_0a,doors_room_0b,doors_room_0c,doors_room_0d,doors_room_0e,doors_room_0f,doors_room_10
	defw doors_room_11,doors_room_12,doors_room_13,doors_room_14,doors_room_15,doors_room_16,doors_room_17,doors_room_18
	defw doors_room_19,doors_room_1a,doors_room_1b,doors_room_1c,doors_room_1d,doors_room_1e,doors_room_1f,doors_room_20
	defw doors_room_21,doors_room_22,doors_room_23,doors_room_24,doors_room_25,doors_room_26,doors_room_27,doors_room_28
	defw doors_room_29,doors_room_2a,doors_room_2b,doors_room_2c,doors_room_2d,doors_room_2e,doors_room_2f,doors_room_30
	defw doors_room_31,doors_room_32,doors_room_33,doors_room_34,doors_room_35,doors_room_36,doors_room_37,doors_room_38
	defw doors_room_39
; Room 01h.
doors_room_01:
	defb 000h,004h,048h,09fh,003h,00dh
	defb 0ffh
; Room 02h.
doors_room_02:
	defb 000h,002h,0b8h,044h,000h,00eh
	defb 0ffh
; Room 03h.
doors_room_03:
	defb 000h,002h,098h,054h,006h,00fh
	defb 0ffh
; Room 04h.
doors_room_04:
	defb 000h,004h,048h,09fh,006h,010h
	defb 001h,002h,098h,054h,003h,011h
	defb 001h,003h,048h,020h,006h,012h
	defb 001h,004h,048h,09fh,009h,013h
	defb 001h,007h,026h,054h,003h,014h
	defb 002h,003h,048h,020h,009h,015h
	defb 0ffh
; Room 05h.
doors_room_05:
	defb 000h,004h,048h,09fh,002h,003h
	defb 0ffh
; Room 06h.
doors_room_06:
	defb 000h,003h,048h,020h,001h,004h
	defb 001h,003h,048h,020h,001h,005h
	defb 0ffh
; Room 07h.
doors_room_07:
	defb 000h,002h,098h,054h,001h,025h
	defb 0ffh
; Room 08h.
doors_room_08:
	defb 000h,002h,098h,054h,003h,026h
	defb 0ffh
; Room 09h.
doors_room_09:
	defb 000h,002h,098h,054h,004h,027h
	defb 0ffh
; Room 0Ah.
doors_room_0a:
	defb 000h,002h,098h,054h,004h,028h
	defb 0ffh
; Room 0Bh.
doors_room_0b:
	defb 000h,002h,098h,054h,004h,029h
	defb 0ffh
; Room 0Ch.
doors_room_0c:
	defb 000h,002h,098h,054h,004h,02ah
	defb 000h,001h,020h,054h,004h,02bh
	defb 0ffh
; Room 0Dh.
doors_room_0d:
	defb 000h,002h,0b8h,054h,001h,02ch
	defb 0ffh
; Room 0Eh.
doors_room_0e:
	defb 000h,003h,048h,020h,002h,02dh
	defb 0ffh
; Room 0Fh.
doors_room_0f:
	defb 000h,002h,0b8h,044h,004h,01fh
	defb 000h,003h,048h,000h,001h,020h
	defb 000h,004h,048h,0bfh,001h,021h
	defb 0ffh
; Room 10h.
doors_room_10:
	defb 000h,003h,048h,020h,002h,022h
	defb 0ffh
; Room 11h.
doors_room_11:
	defb 000h,003h,048h,020h,001h,023h
	defb 0ffh
; Room 12h.
doors_room_12:
	defb 000h,002h,098h,064h,006h,024h
	defb 0ffh
; Room 13h.
doors_room_13:
	defb 000h,002h,098h,064h,006h,025h
	defb 0ffh
; Room 14h.
doors_room_14:
	defb 000h,002h,098h,064h,005h,026h
	defb 0ffh
; Room 15h.
doors_room_15:
	defb 000h,00eh,07ch,028h,000h,027h
	defb 0ffh
; Room 16h.
doors_room_16:
	defb 000h,00eh,07ch,028h,000h,028h
	defb 0ffh
; Room 17h.
doors_room_17:
	defb 000h,00eh,07ch,028h,000h,029h
	defb 0ffh
; Room 18h.
doors_room_18:
	defb 000h,002h,0b8h,064h,000h,01bh
	defb 001h,002h,0b8h,064h,0ffh,01ch
	defb 0ffh
; Room 19h.
doors_room_19:
	defb 000h,002h,098h,054h,001h,012h
	defb 0ffh
; Room 1Ah.
doors_room_1a:
	defb 000h,002h,098h,054h,004h,013h
	defb 0ffh
; Room 1Bh.
doors_room_1b:
	defb 000h,002h,098h,054h,002h,014h
	defb 0ffh
; Room 1Ch.
doors_room_1c:
	defb 000h,002h,098h,054h,004h,015h
	defb 0ffh
; Room 1Dh.
doors_room_1d:
	defb 000h,003h,048h,020h,005h,016h
	defb 0ffh
; Room 1Eh.
doors_room_1e:
	defb 000h,002h,098h,054h,003h,017h
	defb 0ffh
; Room 1Fh.
doors_room_1f:
	defb 000h,002h,098h,054h,005h,018h
	defb 0ffh
; Room 20h.
doors_room_20:
	defb 000h,004h,048h,09fh,005h,019h
	defb 0ffh
; Room 21h.
doors_room_21:
	defb 000h,004h,048h,09fh,006h,01ah
	defb 0ffh
; Room 22h.
doors_room_22:
	defb 000h,002h,098h,054h,001h,01bh
	defb 0ffh
; Room 23h.
doors_room_23:
	defb 000h,001h,020h,054h,001h,01ch
	defb 0ffh
; Room 24h.
doors_room_24:
	defb 000h,002h,098h,054h,004h,01dh
	defb 0ffh
; Room 25h.
doors_room_25:
	defb 000h,004h,048h,09fh,005h,011h
	defb 0ffh
; Room 26h.
doors_room_26:
	defb 000h,002h,0b8h,054h,003h,00ah
	defb 001h,002h,0b8h,054h,001h,00bh
	defb 0ffh
; Room 27h.
doors_room_27:
	defb 000h,002h,098h,054h,003h,00ch
	defb 0ffh
; Room 28h.
doors_room_28:
	defb 000h,002h,098h,054h,002h,00dh
	defb 0ffh
; Room 29h.
doors_room_29:
	defb 000h,002h,0b8h,074h,002h,003h
	defb 000h,004h,068h,0bfh,003h,004h
	defb 000h,001h,000h,054h,001h,005h
	defb 001h,003h,068h,000h,003h,006h
	defb 002h,002h,0b8h,054h,001h,007h
	defb 0ffh
; Room 2Ah.
doors_room_2a:
	defb 000h,002h,0b8h,054h,002h,008h
	defb 0ffh
; Room 2Bh.
doors_room_2b:
	defb 000h,002h,098h,054h,001h,016h
	defb 0ffh
; Room 2Ch.
doors_room_2c:
	defb 000h,002h,098h,054h,002h,017h
	defb 0ffh
; Room 2Dh.
doors_room_2d:
	defb 000h,002h,0b8h,054h,008h,018h
	defb 001h,003h,048h,000h,004h,019h
	defb 001h,001h,000h,054h,001h,01ah
	defb 0ffh
; Room 2Eh.
doors_room_2e:
	defb 000h,002h,0b8h,054h,008h,01bh
	defb 0ffh
; Room 2Fh.
doors_room_2f:
	defb 000h,002h,098h,054h,004h,01ch
	defb 0ffh
; Room 30h.
doors_room_30:
	defb 000h,002h,098h,054h,008h,015h
	defb 0ffh
; Room 31h.
doors_room_31:
	defb 000h,002h,0b8h,054h,008h,00eh
	defb 000h,001h,000h,054h,008h,00fh
	defb 001h,004h,060h,0bfh,006h,010h
	defb 002h,002h,0b8h,054h,008h,011h
	defb 002h,003h,060h,000h,006h,012h
	defb 002h,004h,060h,0bfh,007h,013h
	defb 003h,003h,060h,000h,007h,014h
	defb 0ffh
; Room 32h.
doors_room_32:
	defb 000h,002h,0b8h,054h,007h,003h
	defb 0ffh
; Room 33h.
doors_room_33:
	defb 000h,002h,098h,054h,004h,004h
	defb 0ffh
; Room 34h.
doors_room_34:
	defb 000h,002h,098h,054h,001h,005h
	defb 0ffh
; Room 35h.
doors_room_35:
	defb 000h,002h,098h,054h,006h,005h
	defb 0ffh
; Room 36h.
doors_room_36:
	defb 000h,002h,098h,054h,003h,006h
	defb 0ffh
; Room 37h.
doors_room_37:
	defb 000h,002h,098h,054h,006h,007h
	defb 0ffh
; Room 38h.
doors_room_38:
	defb 000h,002h,0b8h,024h,005h,016h
	defb 000h,002h,0b8h,084h,000h,017h
	defb 000h,001h,000h,024h,002h,018h
	defb 000h,001h,000h,084h,000h,019h
	defb 001h,002h,0b8h,024h,003h,01ah
	defb 001h,002h,0b8h,084h,004h,01bh
	defb 001h,001h,000h,024h,004h,01ch
	defb 001h,001h,000h,084h,001h,01dh
	defb 0ffh
; Room 39h.
doors_room_39:
	defb 000h,014h,098h,028h,000h,005h
	defb 0ffh
; B4B5h. One word per pager_index: 3-byte records indexed by the door id. Bits 7-6 of byte 0 select enter_zone, enter_room, leave_room or enter_same_room, and its low 6 bits are the new zone or room. Byte 1 holds cell0 (high nibble) and cell1. Byte 2 goes to entry_door and, through door_flag_set, to the door flags.
door_targets:
	defw door_targets_zanzibar_exterior,door_targets_zanzibar_1f,door_targets_zanzibar_2f,door_targets_zanzibar_3f,door_targets_zanzibar_4f,door_targets_zanzibar_b1,door_targets_zanzibar_b2,door_targets_zanzibar_rear
	defw door_targets_zanzibar_b3,door_targets_tower_exterior,door_targets_tower_rear,door_targets_floor_1,door_targets_floor_10,door_targets_floor_20,door_targets_floor_30,door_targets_none
	defw door_targets_none,door_targets_none,door_targets_prison_b3,door_targets_prison_b1
; Zanzibar exterior.
door_targets_zanzibar_exterior:
	defb 001h,017h,000h
	defb 0ffh
; Zanzibar 1F.
door_targets_zanzibar_1f:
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
; Tower roof, Tower stairs, Prison escape. No doors.
door_targets_none:
	defb 0ffh
; Zanzibar 2F.
door_targets_zanzibar_2f:
	defb 045h,017h,003h
	defb 046h,017h,004h
	defb 046h,027h,005h
	defb 082h,036h,000h
	defb 082h,038h,001h
	defb 082h,048h,002h
	defb 0ffh
; Zanzibar 3F.
door_targets_zanzibar_3f:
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
; Zanzibar 4F.
door_targets_zanzibar_4f:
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
; Zanzibar B1.
door_targets_zanzibar_b1:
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
; Zanzibar B2.
door_targets_zanzibar_b2:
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
; Zanzibar rear.
door_targets_zanzibar_rear:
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
; Zanzibar B3.
door_targets_zanzibar_b3:
	defb 008h,027h,001h
	defb 008h,017h,000h
	defb 008h,067h,003h
	defb 008h,057h,002h
	defb 0ffh
; Tower exterior.
door_targets_tower_exterior:
	defb 00bh,027h,000h
	defb 0ffh
; Tower rear.
door_targets_tower_rear:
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
; Tower floor 1.
door_targets_floor_1:
	defb 009h,017h,000h
	defb 00ah,016h,000h
	defb 072h,017h,003h
	defb 08bh,048h,002h
	defb 0ffh
; Tower floor 10.
door_targets_floor_10:
	defb 00ch,046h,003h
	defb 073h,017h,004h
	defb 074h,017h,005h
	defb 00ch,036h,000h
	defb 08ch,037h,001h
	defb 08ch,038h,002h
	defb 0ffh
; Tower floor 20.
door_targets_floor_20:
	defb 00dh,046h,002h
	defb 075h,017h,005h
	defb 00dh,036h,000h
	defb 076h,017h,006h
	defb 077h,017h,007h
	defb 08dh,037h,001h
	defb 08dh,046h,003h
	defb 08dh,048h,004h
	defb 0ffh
; Tower floor 30.
door_targets_floor_30:
	defb 00eh,036h,001h
	defb 00eh,026h,000h
	defb 0ffh
; Prison B3.
door_targets_prison_b3:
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
; Prison B1.
door_targets_prison_b1:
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
	jr nz,heli_rise_draw
	ld a,(ix+heli.burst_wait)
	and a
	ret nz
heli_rise_draw:
	cp 004h
	jp nc,heli_fly_draw
	ld bc,00040h
	call bank_04_05.sprites_hide_4
	ld a,(ix+actor.frame)
	ld hl,heli_rise_sprites
	call lookup_word
	exx
	ld a,(ix+heli.burst)
	sub 028h
	ld d,a
	ld e,0c0h
	ld c,080h
	exx
	call heli_parts_load
	jp heli_clip_panel
; B833h. The sprites from the sixth on.
heli_parts_load:
	ld de,sprite_attr+028h
; B836h. Puts the sprites of the list at HL: the first pattern, how many, then Y and X
; of each. D and E are added to them, and a sprite below line C or too far to the
; right is hidden.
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
; B867h. All eight sprites in color A.
heli_color_fill:
	ld hl,sprite_color+0a0h
	ld bc,0007fh
	jp fill_with
; B870h. The helicopter in flight, from above: four sprites for the body, by the way it
; flies, and four for the rotor.
heli_fly_draw:
	ld a,(cell0)
	sub 007h
	cp 002h
	ld bc,0001fh
	call c,bank_04_05.sprites_hide_4
	call bank_04_05.actor_cell
	ret nz
	ld a,(ix+actor.frame)
	ld hl,heli_fly_sprites
	call lookup_word
	exx
	ld de,00000h
	ld c,0c0h
	exx
	call heli_parts_load
	ld a,(ix+heli.blades)
	and a
	ld hl,heli_rotor_a
	jr z,heli_rotor_draw
	ld hl,heli_rotor_b
heli_rotor_draw:
	exx
	ld a,(ix+actor.frame)
	ld hl,heli_rotor_offsets
	call lookup_word
	ex de,hl
	ld c,0c0h
	exx
	ld de,sprite_attr+038h
	call heli_parts_pairs
	ld a,00fh
	call heli_color_fill
; Blanks the lines of its sprites that would lie over the panel, from line C0h.
heli_clip_panel:
	ld hl,sprite_attr+028h
	ld de,sprite_color+0a0h
	ld b,008h
heli_clip_loop:
	push bc
	push hl
	push de
	ld a,(hl)
	sub 0b0h
	cp 010h
	jr nc,heli_clip_next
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
heli_clip_next:
	pop de
	pop hl
	ld a,004h
	call add_hl_a
	ld a,010h
	call add_de_a
	pop bc
	djnz heli_clip_loop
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
	defw heli_start,heli_wait,heli_warm_up,heli_rise,heli_fight_start,heli_fly
; B925h. Carry on its four screens.
heli_area:
	ld a,(screen_id)
	sub 010h
	cp 004h
	ret
; B92Dh. State 0. Once Snake is on its screen he cannot act (busy), and its sprites are
; unpacked.
heli_start:
	call bank_04_05.actor_cell
	ret nz
	ld hl,story_flags+(story_heli_met>>3)
	set 7-(story_heli_met&7),(hl)
	ld a,001h
	ld (busy),a
	ld l,000h
	ld c,060h
	call heli_picture_copy
	xor a
	ld (ix+actor.frame),a
	ld (ix+heli.burst),060h
	call heli_rise_sprites_load
	ld a,007h
	call heli_color_fill
	ld (ix+actor.timer),010h
	jp heli_next_state
; B959h. State 1. 10h frames.
heli_wait:
	dec (ix+actor.timer)
	ret nz
	call bank_04_05.alert_theme_set
	ld (ix+actor.timer),000h
	ld (ix+heli.burst_wait),014h
; The next state.
heli_next_state:
	inc (ix+actor.state)
	ret
; B96Ch. Nothing calls it.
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
; B97Fh. State 2. The rotor turns for 40h frames before it comes up.
heli_warm_up:
	ld a,(ix+heli.burst_wait)
	and a
	jr z,heli_warm_up_go
	dec (ix+heli.burst_wait)
	ret nz
heli_warm_up_go:
	ld c,003h
	call heli_rotor_turn
	ld a,(ix+actor.timer)
	cp 040h
	ret c
	jp heli_next_state
; B997h. State 3. It comes up, a line a frame (burst counts the lines from 60h down).
; The rotor turns faster in the last 50h.
heli_rise:
	ld a,(ix+heli.burst)
	cp 050h
	ld c,001h
	jr nc,heli_rise_go
	dec c
heli_rise_go:
	call heli_rotor_turn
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
	jr z,heli_rise_end
	ld c,(ix+heli.burst)
	ld a,060h
	sub c
	ld l,a
; B9C1h. 30h by 30h pixels from the other page to (48h, 0).
heli_picture_copy:
	ld de,04800h
	ld h,030h
	ld b,030h
	jp hmmm_from_other
; B9CBh. Up: Snake can act again.
heli_rise_end:
	xor a
	ld (busy),a
	call heli_sprites_load
	jp heli_next_state
; B9D5h. State 4. The fight: it can be hit, flies down, and the song changes.
heli_fight_start:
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
; B9FAh. The blinking pieces, and the next of three rotor pictures every C+1 frames.
heli_rotor_turn:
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
	jr c,heli_rotor_frame
	xor a
heli_rotor_frame:
	ld (ix+actor.frame),a
	ret
; BA14h. Two 8 by 8 pieces of the picture that change every 8 frames.
heli_blink:
	ld a,(ix+actor.timer)
	and 008h
	ld hl,02038h
	jr z,heli_blink_put
	ld hl,05058h
heli_blink_put:
	push hl
	ld e,018h
	call heli_blink_piece
	pop hl
	ld h,l
	ld e,030h
; BA2Bh. One of them, from the row at Y 70h, to (40h, E) on the other page.
heli_blink_piece:
	ld l,070h
	ld bc,00808h
	ld a,(ix+actor.state)
	cp 002h
	jr z,heli_blink_piece_rise
	ld d,040h
	ld a,(vram_page)
	xor 001h
	rlca
	rlca
	or 002h
	jp hmmm
; BA45h. While it warms up: to (58h, E).
heli_blink_piece_rise:
	ld d,058h
	ld a,(vram_page)
	rlca
	rlca
	or 002h
	jp hmmm
; BA51h. State 5. It flies round its four screens, shoots in bursts and can be hit.
heli_fly:
	call heli_sound
	call heli_flash_tick
	call heli_shoot
	call heli_cross_edge
	ld a,(ix+actor.frame)
	ld b,(ix+actor.pos_y)
	ld c,(ix+actor.pos_x)
	ld d,(ix+actor.cell0)
	ld e,(ix+actor.cell1)
	ld hl,heli_turn_tests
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
; BAA4h. Carry when it is time to turn, by the way it flies. The four screens are rows 7
; and 8 and columns 7 and 8, and it goes round them: down, right, up, left. D and B are
; its row and Y, E and C its column and X.
heli_turn_tests:
	defw heli_turn_down,heli_turn_down_right,heli_turn_right,heli_turn_up_right,heli_turn_up,heli_turn_up_left,heli_turn_left,heli_turn_down_left
; Down: row 7, from Y 40h.
heli_turn_down:
	ld hl,00740h
heli_turn_past:
	ld a,d
	cp h
	jr nz,heli_turn_no
	ld a,b
	cp l
	ccf
	ret
; BABFh. Clears carry and returns.
heli_turn_no:
	or a
	ret
; BAC1h. Down and right: row 7, from Y 80h.
heli_turn_down_right:
	ld hl,00780h
	jr heli_turn_past
; BAC6h. Right: column 8, from X 40h.
heli_turn_right:
	ld hl,00840h
	ld d,e
	ld b,c
	jr heli_turn_past
; BACDh. Up and right: column 8, from X 80h.
heli_turn_up_right:
	ld hl,00880h
	ld d,e
	ld b,c
	jr heli_turn_past
; BAD4h. Up: row 8, above Y 80h.
heli_turn_up:
	ld hl,00880h
heli_turn_before:
	ld a,d
	cp h
	jr nz,heli_turn_no
	ld a,b
	cp l
	ret
; BADEh. Up and left: row 8, above Y 40h.
heli_turn_up_left:
	ld hl,00840h
	jr heli_turn_before
; BAE3h. Left: column 7, left of X 80h.
heli_turn_left:
	ld hl,00780h
	ld d,e
	ld b,c
	jr heli_turn_before
; BAEAh. Down and left: column 7, left of X 40h.
heli_turn_down_left:
	ld hl,00740h
	ld d,e
	ld b,c
	jr heli_turn_before
; BAF1h. Over the edge of a screen it goes on to the next. First left and right.
heli_cross_edge:
	ld a,(ix+actor.dpos0)
	and a
	jr nz,heli_cross_y
	ld a,(ix+actor.pos_x)
	sub 0c0h
	cp 040h
	ret nc
	ld a,(ix+actor.dpos1)
	rla
	jr c,heli_cross_left
	inc (ix+actor.cell1)
	ld (ix+actor.pos_x),000h
	ret
; BB0Dh. To the screen on the left.
heli_cross_left:
	dec (ix+actor.cell1)
	ld (ix+actor.pos_x),0c0h
	ret
; BB15h. Up and down.
heli_cross_y:
	ld a,(ix+actor.pos_y)
	sub 0c0h
	cp 040h
	ret nc
	ld a,(ix+actor.dpos0)
	rla
	jr c,heli_cross_up
	dec (ix+actor.cell0)
	ld (ix+actor.pos_y),000h
	ret
; BB2Bh. To the screen above.
heli_cross_up:
	inc (ix+actor.cell0)
	ld (ix+actor.pos_y),0c0h
	ret
; BB33h. The rotor: loud on its own screen, and low on the others.
heli_sound:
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
; BBA4h. On another screen the burst stops.
heli_shoot:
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
	call heli_burst_far
	ld bc,(heli_fire_x)
	add hl,bc
	ex de,hl
	ld h,(ix+heli.aim_dy)
	ld l,(ix+heli.aim_dy_frac)
	call heli_burst_far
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
; BBE8h. The step HL for this shot of the burst: 4 times for the first, 6 for the
; second, and so on.
heli_burst_far:
	ld a,(ix+heli.burst)
	sub 00ch
	ret z
	neg
	ld b,a
	add hl,hl
	push de
	ld d,h
	ld e,l
heli_burst_far_loop:
	add hl,de
	djnz heli_burst_far_loop
	pop de
	ret
; BBFAh. Where the rotor sits on the body: X and Y for the eight ways.
heli_rotor_offsets:
	defb 000h,004h,004h,004h,004h,000h,004h,0fch,000h,0fch,0fch,0fch,0fch,000h,0fch,004h
; BC0Ah. Three pictures of its rise. Each is the first pattern and the number of
; sprites, then Y and X of each.
heli_rise_sprites:
	defw heli_rise_sprites_0,heli_rise_sprites_1,heli_rise_sprites_2
heli_rise_sprites_0:
	defb 040h,008h,0f8h,028h,0e8h,020h,0e8h,030h,0d8h,038h,0f8h,088h,0e8h,078h,0e8h,088h,0d8h,078h
heli_rise_sprites_1:
	defb 060h,007h,000h,040h,000h,050h,0f0h,048h,0e0h,050h,0e0h,08ah,0d0h,08ah,0d0h,07ah
heli_rise_sprites_2:
	defb 07ch,006h,0c8h,020h,000h,04ah,000h,05ah,0f0h,052h,0e0h,052h,0c8h,090h
; BC40h. The four sprites of the helicopter for each of its eight ways, in the same
; form.
heli_fly_sprites:
	defw heli_fly_down,heli_fly_down_right,heli_fly_right,heli_fly_up_right,heli_fly_up,heli_fly_up_left,heli_fly_left,heli_fly_down_left
heli_fly_down:
	defb 090h,004h,004h,0f8h,0f4h,0f0h,0f4h,000h,0e4h,0f8h
heli_fly_down_right:
	defb 080h,004h,0fch,004h,0fch,0f4h,0ech,0fch,0ech,0ech
heli_fly_right:
	defb 060h,004h,0f9h,004h,0f1h,0f4h,001h,0f4h,0f9h,0e4h
heli_fly_up_right:
	defb 050h,004h,0f5h,004h,0f5h,0f4h,005h,0fch,005h,0ech
heli_fly_up:
	defb 040h,004h,0ech,0f9h,0fch,0f1h,0fch,001h,00ch,0f9h
heli_fly_up_left:
	defb 0c0h,004h,0f5h,0edh,0f5h,0fdh,005h,0f5h,005h,005h
heli_fly_left:
	defb 0b0h,004h,0f9h,0edh,0f1h,0fdh,001h,0fdh,0f9h,00dh
heli_fly_down_left:
	defb 0a0h,004h,0fch,0edh,0fch,0fdh,0ech,0f5h,0ech,005h
; The two pictures of the rotor.
heli_rotor_a:
	defb 0d0h,004h,0e9h,0f8h,0f9h,0e8h,009h,0f8h,0f9h,008h
heli_rotor_b:
	defb 0e0h,004h,0f1h,0f1h,001h,0f1h,0f1h,000h,001h,001h
; The way through the swamp of the Zanzibar rear. It cannot be seen: the water looks
; the same everywhere, and here pieces of cell_map get tile 0. On those Snake wades,
; and beside them he sinks (swamp_tick). The map of it is in game-notes.
swamp_path_lay:
	ld a,(pager_index)
	cp zone_zanzibar_rear
	ret nz
; BCBAh. The pieces of this screen. DE is X and Y, and BC the rows and the cells in a
; row, 8 pixels each.
swamp_path_screen:
	ld a,(screen_id)
	cp 002h
	jr z,swamp_path_02
	cp 003h
	jr z,swamp_path_03
	cp 004h
	jp z,swamp_path_04
	cp 008h
	jp z,swamp_path_08
	cp 009h
	jp z,swamp_path_09
	ret
; BCD5h. Screen 02h.
swamp_path_02:
	ld de,03040h
	ld bc,00206h
	call swamp_path_piece
	ld de,05030h
	call swamp_path_piece
	ld de,09040h
	call map_fill_0
	ld de,03050h
	ld bc,00602h
	call swamp_path_piece
	ld de,04070h
	call map_fill_0
	ld de,08030h
	ld bc,00802h
	call map_fill_0
	ld de,05090h
	ld bc,0020eh
	jr swamp_path_last
; BD0Ah. Screen 03h.
swamp_path_03:
	ld de,00040h
	ld bc,00206h
	call swamp_path_piece
	ld de,09060h
	call map_fill_0
	ld de,09000h
	ld bc,00402h
	call swamp_path_piece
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
swamp_path_last:
	jp map_fill_0
; BD43h. Screen 04h.
swamp_path_04:
	ld de,06030h
	ld bc,00206h
	call swamp_path_piece
	ld de,00060h
	call map_fill_0
	ld de,03060h
	ld bc,00602h
	call swamp_path_piece
	ld de,06050h
	call swamp_path_piece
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
	jr swamp_path_last
; BD81h. Screen 08h.
swamp_path_08:
	ld de,04050h
	ld bc,00206h
	call swamp_path_piece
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
	jr swamp_path_last
; BDAAh. Screen 09h, only its left edge.
swamp_path_09:
	ld de,00020h
	ld bc,00204h
	jr swamp_path_last
; BDB2h. One piece, with BC kept for the next.
swamp_path_piece:
	push bc
	call map_fill_0
	pop bc
	ret
; BDB8h. Whether a boss fight goes on here. B is 1, 2 or 3 for the first boss who says
; so: boss_ends_alert ends an alert by it, and music_radio refuses the 140.07 radio.
boss_probe:
	ld ix,bosses
	ld b,004h
boss_probe_loop:
	call boss_probe_one
	ld a,c
	and a
	jr nz,boss_probe_done
	ld de,00020h
	add ix,de
	djnz boss_probe_loop
boss_probe_done:
	ld b,c
	ret
; BDCEh. C for one slot, by the kind of boss. Ultrabox never says so. Night Sight's
; test is for Tower floor 30, where he never is: boss_load_prison_b1 loads him only on
; Prison B1.
boss_probe_one:
	ld a,(ix+actor.kind)
	and a
	jr z,boss_probe_0
	dec a
	call dispatch_a
	defw boss_probe_heli,boss_probe_cell,boss_probe_black_color,boss_probe_running_man,boss_probe_night_sight,boss_probe_red_blaster,boss_probe_predator,boss_probe_cell
	defw boss_probe_cell,boss_probe_cell,boss_probe_0
; On his cell: 1 before the fight, 3 in it.
boss_probe_black_color:
	call bank_04_05.actor_cell
	jr nz,boss_probe_0
	ld a,(ix+actor.state)
	cp 002h
	ld c,001h
	ret c
	jr boss_probe_3
; BDFDh. 2 on his cell.
boss_probe_cell:
	call bank_04_05.actor_cell
	jr nz,boss_probe_0
boss_probe_2:
	ld c,002h
	ret
; BE05h. 2 in room 29h.
boss_probe_running_man:
	ld a,(gfx_id)
	cp 029h
	jr z,boss_probe_2
boss_probe_0:
	ld c,000h
	ret
; BE0Fh. Its four screens.
boss_probe_heli:
	ld a,(screen_id)
	sub 010h
	cp 004h
	jr nc,boss_probe_0
; 1 before the fight, 3 in it.
boss_probe_state:
	ld a,(ix+actor.state)
	and a
	ld c,001h
	ret z
boss_probe_3:
	ld c,003h
	ret
; BE22h. 2 on Tower floor 30, where he never is.
boss_probe_night_sight:
	ld a,(pager_index)
	cp zone_tower_floor_30
	jr z,boss_probe_2
	jr boss_probe_0
; BE2Bh. 1 on Tower floor 30.
boss_probe_red_blaster:
	ld a,(pager_index)
	cp zone_tower_floor_30
	jr nz,boss_probe_0
	ld c,001h
	ret
; BE35h. His four screens, cells (4, 4) to (5, 5).
boss_probe_predator:
	ld hl,(cell0)
	ld a,l
	sub 004h
	cp 002h
	jr nc,boss_probe_0
	ld a,h
	sub 004h
	cp 002h
	jr nc,boss_probe_0
	jr boss_probe_state
; BE48h. How long the search lasts, by rank. The ret is missing. The Z80 runs on into
; search_times, whose first bytes happen to be ld a,b, sub b and and b, and its ret z,
; C8h, leaves (docs/UNUSED.md).
search_time_set:
	ld a,(rank)
	ld hl,search_times
	call lookup_word
	ld (search_left),hl
; BE54h. By rank, in steps of 8 for each count on the panel: 15, 15, 18, 20, 20, 20,
; 25 and 25.
search_times:
	defw 00078h,00078h,00090h,000a0h,000a0h,000a0h,000c8h,000c8h
; BE64h. Carry when Snake came in by a place where no guard can follow, from
; entry_no_follow_spots. Not in a room or an elevator.
entry_no_followers:
	ld a,(car_phase)
	and a
	ret nz
	ld a,(gfx_id)
	and a
	ret nz
	ld de,entry_no_follow_spots
entry_no_followers_loop:
	ld h,d
	ld l,e
	ld a,(hl)
	inc a
	jr z,entry_no_followers_no
	ld a,(pager_index)
	cp (hl)
	jr nz,entry_no_followers_next
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,entry_no_followers_next
	inc hl
	ld a,(entry_pos)
	sub (hl)
	cp 010h
	jr nc,entry_no_followers_next
	inc hl
	ld a,(entry_pos+1)
	sub (hl)
	cp 020h
	ret c
entry_no_followers_next:
	ld a,004h
	call add_de_a
	jr entry_no_followers_loop
; BE9Ch. Clears carry and returns.
entry_no_followers_no:
	or a
	ret
; BE9Eh. Zone, screen, Y and X of a place 10h high and 20h wide, compared with
; entry_pos. FFh ends the list.
entry_no_follow_spots:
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
; BED7h. NZ while the alert goes on: guards are left, or more can come. Z when nobody
; is left and none can come. NZ too without an alert, and while Holly is with Snake
; (follow_mode 4).
alert_guards_left:
	ld a,(follow_mode)
	cp 004h
	jr z,alert_guards_yes
	ld a,(phase)
	and a
	jr z,alert_guards_yes
	ld hl,story_flags+(story_holly_back>>3)
	and 080h>>(story_holly_back&7)
	ret nz				; never: A is still phase, ld a,(hl) is missing (docs/UNUSED.md)
	ld a,(spawn_blocked)
	and a
	jr nz,alert_guards_find
	ld a,(car_phase)
	cp 002h
	ret nz
alert_guards_find:
	ld ix,beam_actors
	ld b,004h
alert_guards_loop:
	ld a,(ix+actor.kind)
	and a
	ret nz
	ld de,00040h
	add ix,de
	djnz alert_guards_loop
	xor a
	ret
; BF0Ah. NZ.
alert_guards_yes:
	or 001h
	ret
; BF0Dh. A guard an alert sends, in the slot IX: at Y D, X E on this screen. C is where
; he comes from (guard.place), which gives the way he looks: 0 the edge or door Snake
; came by, 1 the same in a room, 2 up, 3 down.
hunter_init:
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
	jr z,hunter_face_entry
	dec a
	ld hl,room_entry_dir
	jr z,hunter_face_entry
	dec a
	ld c,000h
	jr z,hunter_face_store
	ld c,002h
	jr hunter_face_store
; BF53h. The way he looks: the way Snake came in.
hunter_face_entry:
	ld a,(hl)
	dec a
	add a,a
	ld c,a
hunter_face_store:
	ld (ix+actor.frame),c
	ret
; BF5Bh. Where a guard comes from on the few screens that only have fixed spots: the
; stairs, Tower floor 10 screens 00h to 03h and Tower floor 20 screen 00h.
hunter_spot_pick:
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
	jr c,hunter_spot_read
	ld a,(pager_index)
	cp zone_tower_floor_10
	ld a,c
	jr nz,hunter_spot_read
	ld a,004h
hunter_spot_read:
	ld c,a
	add a,a
	add a,c
	ld hl,hunter_spots
	call add_hl_a
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld a,(hl)
	ld (entry_dir),a
	ret
; BF89h. Y, X, and the way Snake came in (entry_dir), which gives the way the guard
; looks. The last is Tower floor 10.
hunter_spots:
	defb 06ch,0b8h,003h
	defb 018h,070h,002h
	defb 0c0h,050h,001h
	defb 048h,008h,004h
	defb 0c0h,070h,001h
; BF98h. Draws A, below 100, in two digits on the panel, at (CFh, 40h) and (D5h, 40h).
number_draw:
	ld b,000h
number_draw_tens:
	cp 00ah
	jr c,number_draw_pack
	sub 00ah
	inc b
	jr number_draw_tens
; BFA3h. B is the tens and A the units.
number_draw_pack:
	sla b
	sla b
; BFA7h. A becomes two decimal digits.
number_draw_or:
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
; BFBFh. One digit A at DE.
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
	jr z,digit_blit_page
	ld a,0d8h
digit_blit_page:
	jp lmmm
tail_bfd7:
	defb 080h,060h,080h,07fh,080h,060h,080h,040h,080h,020h,080h,000h,080h,0e0h,080h,0c0h
	defb 080h,0a0h,080h,0a0h,080h,0c0h,080h,0e0h,080h,000h,080h,080h,080h,080h,080h,080h
	defb 080h,010h,080h,080h,080h,080h,080h,080h,080h
