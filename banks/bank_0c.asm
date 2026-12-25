; Bank 0C at 6000h. page_6000_0c maps this window.


; 6000h. Opens the save menu: SAVE and LOAD on the left. Step 1.
save_menu_open:
	call screen_off
	call save_medium_find
	xor a
	ld (menu_slot),a
	ld (menu_medium),a
	ld (save_mode),a
	ld (menu_result),a
	ld a,001h
	ld (menu_step),a
	ld a,(vram_page)
	call play_area_clear_a
	ld hl,01018h
	ld bc,0381ch
	call frame_99
	ld hl,01c04h
	ld bc,08810h
	call frame_99
	ld hl,bank_06.save_menu_list
	call list_lmmm
	call mode_marker
	jp display_on
; 603Ch. Fills the rectangle at HL, size BC, with 99h on vram_page, then outlines it in color 7.
frame_99:
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	push de
	push bc
	call hmmv
	pop de
	pop af
	pop hl
	ld c,007h
	jp rect
text_sram:
	text "SRAM"
	defb 0ffh
; 6055h. Runs menu_step, one call a frame. 1 SAVE or LOAD, 2 the medium, 3 the slot, 4
; the disk, 6 the SRAM, 5 and 7 wait for a function key, 8 the password, 9 after a wrong
; one.
save_menu_step:
	ld a,(menu_step)
	dec a
	call dispatch_a
	defw menu_mode_key, menu_medium_key, menu_slot_key, menu_disk_run, menu_wait_step, menu_sram_run, menu_wait_step, menu_password_step, menu_password_retry
; 606Eh. Step 1. Up or down switches between SAVE and LOAD, a trigger takes it.
menu_mode_key:
	call menu_close_key
	ret nz
	ld a,(input_edge)
	rra
	jr c,menu_mode_toggle
	rra
	jr c,menu_mode_toggle
	and 00ch
	jr nz,menu_mode_chosen
	ret
menu_mode_toggle:
	call sfx_cursor
	ld hl,save_mode
	ld a,(hl)
	xor 001h
	ld (hl),a
	jp mode_marker
menu_mode_chosen:
	ld a,(save_medium)
	ld c,010h
	and a
	jr z,menu_medium_box
	cp 003h
	ld c,01ch
	jr c,menu_medium_box
	ld c,028h
menu_medium_box:
	ld hl,05818h
	ld b,058h
	call frame_99
	ld hl,bank_06.save_device_list
	call list_lmmm
	ld hl,bank_06.save_disk_list
	ld a,(save_medium)
	rra
	call c,list_lmmm
	ld a,(save_medium)
	sub 002h
	jr c,menu_mode_next
	ld de,06828h
	jr z,menu_sram_row
	ld e,034h
menu_sram_row:
	ld hl,text_sram
	ld c,0ffh
	call list_tile
menu_mode_next:
	call medium_marker
; 60CEh. Goes to the next step.
menu_step_next:
	ld hl,menu_step
	inc (hl)
	ret
; 60D3h. Puts the marker beside SAVE or LOAD.
mode_marker:
	ld a,(save_mode)
	and a
	ld de,0181ch
	jr z,mode_marker_at
	ld e,028h
	jr mode_marker_at
; 60E0h. Puts the marker beside the slot in menu_slot.
slot_marker:
	ld a,(menu_slot)
	ld de,06054h
	add a,a
	add a,a
	add a,a
	add a,a
	call add_de_a
	jr slot_marker_at
; 60EFh. Puts the marker beside the row in menu_medium.
medium_marker:
	ld de,0601ch
	ld a,(menu_medium)
	add a,a
	add a,a
	ld b,a
	add a,a
	add a,b
	call add_de_a
	jr medium_marker_at
mode_marker_at:
	push de
	ld hl,0181ch
	ld bc,00814h
	ld a,(vram_page)
	ld d,a
	ld a,099h
	call hmmv
	pop de
	jr menu_marker_put
medium_marker_at:
	push de
	ld a,(save_medium)
	and a
	jr z,medium_marker_put
	cp 003h
	ld c,014h
	jr c,medium_marker_wipe
	ld c,020h
medium_marker_wipe:
	ld hl,0601ch
	ld b,008h
	ld a,(vram_page)
	ld d,a
	ld a,099h
	call hmmv
medium_marker_put:
	pop de
	jr menu_marker_put
slot_marker_at:
	push de
	ld hl,06054h
	ld bc,00828h
	ld a,(vram_page)
	ld d,a
	ld a,099h
	call hmmv
	pop de
; 6143h. Draws the marker, the 8 by 8 at (50h, 38h) of page 3, at DE.
menu_marker_put:
	ld hl,05038h
	ld bc,00808h
	ld a,(vram_page)
	rrca
	rrca
	rrca
	rrca
	or 0c8h
	jp lmmm
; 6155h. Step 2. Up and down choose PASSWORD, DISK or SRAM, a trigger takes it. With
; neither a disk nor the SRAM cartridge the password is taken at once.
menu_medium_key:
	call menu_close_key
	ret nz
	ld hl,menu_medium
	ld a,(save_medium)
	ld b,002h
	and a
	jr z,medium_chosen
	cp 003h
	jr c,medium_key_test
	inc b
medium_key_test:
	ld a,(input_edge)
	rra
	jr c,medium_up
	rra
	jr c,medium_down
	and 00ch
	ret z
; SAVE packs the game first. Row 0 is the password, the others go on to the slots.
medium_chosen:
	call checkpoint_take
	ld a,(menu_medium)
	and a
	jr z,password_open
	call slot_box_draw
	call slot_marker
	jp menu_step_next
; Step 8. SAVE shows the password. LOAD opens an empty grid.
password_open:
	ld a,008h
	ld (menu_step),a
	xor a
	ld (menu_result),a
	ld hl,00c38h
	ld bc,0a888h
	call frame_99
	ld a,(save_mode)
	and a
	jr nz,password_clear
	call page_a000_0e
	call bank_0e.password_make
	jp page_a000_06
password_clear:
	ld hl,unpack_buf
	ld bc,004ffh
	call fill_byte
	ld hl,password_len
	ld bc,0023fh
	call fill_byte
	ld hl,password_chars
	ld bc,000ffh
	ld a,0ffh
	call fill_with
	call page_a000_0e
	call bank_0e.password_grid
	jp page_a000_06
medium_up:
	ld a,(hl)
	sub 001h
	jr nc,medium_set
	ld a,b
	dec a
	jr medium_set
medium_down:
	ld a,(hl)
	inc a
	cp b
	jr c,medium_set
	xor a
medium_set:
	ld (hl),a
	call sfx_cursor
	jp medium_marker
; 61E4h. Draws the box with SNAKE1, SNAKE2 and SNAKE3.
slot_box_draw:
	ld hl,05850h
	ld bc,05830h
	call frame_99
	ld hl,bank_06.save_slot_list
	jp list_lmmm
; 61F3h. For SAVE only, checkpoint_pack.
checkpoint_take:
	ld a,(save_mode)
	and a
	ret nz
; 61F8h. Packs the game into checkpoint, all but the place, which save_checkpoint has
; put there. On zone 4, until he has been to B3, Natasha is taken back to where he meets
; her.
checkpoint_pack:
	call page_a000_0e
	call bank_0e.cards_missed_give
	call page_a000_06
	ld a,(pager_index)
	cp zone_zanzibar_4f
	jr nz,save_go
	ld hl,story_flags+(story_natasha_met>>3)
	ld a,(hl)
	rra
	jr c,save_go
	res 7-(story_natasha_met&7),(hl)
	ld hl,story_flags+(story_natasha_ahead>>3)
	set 7-(story_natasha_ahead&7),(hl)
	xor a
	ld (follow_mode),a
save_go:
	ld hl,checkpoint+save.area_music
	ld a,(area_music)
	ld (hl),a
	inc hl
	ld a,(follow_mode)
	ld (hl),a
	inc hl
	ld a,(rank)
	ld (hl),a
	inc hl
	ld a,(beret_trail)
	ld (hl),a
	ld hl,boss_progress
	call pack_8
	ld a,c
	ld (checkpoint+save.bosses_lo),a
	ld hl,boss_progress+8
	call pack_8
	ld a,c
	ld (checkpoint+save.bosses_hi),a
	ld hl,story_flags
	ld de,checkpoint+save.story
	ld bc,00015h
	ldir
	ld hl,pin_flags
	ld de,checkpoint+save.pins
	ld bc,00005h
	ldir
	ld de,weapon_recs
	ld hl,checkpoint+save.owned
	ld c,006h
save_owned_byte:
	ld b,008h
save_owned_bit:
	ld a,(de)
	rra
	rl (hl)
	inc de
	inc de
	inc de
	inc de
	djnz save_owned_bit
	inc hl
	dec c
	jr nz,save_owned_byte
	ld hl,weapon_recs+item.count
	ld de,checkpoint+save.count
	ld b,030h
save_count:
	ld a,(hl)
	ld (de),a
	inc de
	inc hl
	inc hl
	inc hl
	inc hl
	djnz save_count
	ld hl,weapon_recs+item.count_hi
	ld de,checkpoint+save.hundreds
	ld b,018h
save_hundreds:
	ld a,(hl)
	rlca
	rlca
	rlca
	rlca
	and 0f0h
	ld c,a
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	and 00fh
	or c
	ld (de),a
	inc de
	inc hl
	inc hl
	inc hl
	inc hl
	djnz save_hundreds
	ret
; 62A4h. Packs eight bytes at HL into the bits of C. A byte of FFh sets the bit.
pack_8:
	ld c,000h
	ld b,008h
pack_8_bit:
	ld a,(hl)
	inc a
	or a
	jr nz,pack_8_put
	scf
pack_8_put:
	rl c
	inc hl
	djnz pack_8_bit
	ret
; 62B4h. Step 3. Up and down choose the slot, a trigger takes it. Then the disk, or the
; SRAM when row 2 was chosen or there is no disk.
menu_slot_key:
	call menu_close_key
	ret nz
	ld hl,menu_slot
	ld a,(input_edge)
	rra
	jr c,slot_up
	rra
	jr c,slot_down
	and 00ch
	ret z
	call snd_pause
	ld a,(menu_medium)
	cp 002h
	jr z,slot_to_sram
	ld a,(save_medium)
	cp 002h
	jp nz,menu_step_next
slot_to_sram:
	ld a,006h
	ld (menu_step),a
	ret
slot_down:
	ld a,(hl)
	inc a
	cp 003h
	jr c,slot_set
	xor a
	jr slot_set
slot_up:
	ld a,(hl)
	dec a
	cp 0ffh
	jr nz,slot_set
	ld a,002h
slot_set:
	ld (hl),a
	call sfx_cursor
	jp slot_marker
; 62F7h. Step 4. Writes or reads the disk. After an error, a sound and 40h frames. A
; save says SAVE COMPLETE. A load restores the game and stores FFh in menu_step.
menu_disk_run:
	call disk_transfer
	call snd_resume
	ld a,(menu_result)
	cp 002h
	jr nz,menu_disk_ok
	ld a,040h
	ld (menu_wait),a
	call sfx_error
	jp menu_step_next
menu_disk_ok:
	ld a,(save_mode)
	and a
	jr nz,menu_load_done
	ld hl,bank_06.save_complete_list
	call list_lmmm
	jp menu_step_next
menu_load_done:
	call checkpoint_restore
	ld a,0ffh
	ld (menu_step),a
	ret
; 6327h. Clears the play state and unpacks checkpoint into it.
checkpoint_restore:
	ld a,(vram_page)
	push af
	ld hl,area_song
	ld bc,026deh
	call fill_byte
	pop af
	ld (vram_page),a
	ld hl,checkpoint
	ld a,(hl)
	ld (pager_index),a
	inc hl
	ld a,(hl)
	ld (gfx_id),a
	inc hl
	ld a,(hl)
	ld (pos_y),a
	inc hl
	ld a,(hl)
	ld (pos_x),a
	inc hl
	ld a,(hl)
	ld (cell0),a
	inc hl
	ld a,(hl)
	ld (cell1),a
	inc hl
	ld a,(hl)
	ld (area_music),a
	inc hl
	ld a,(hl)
	ld (follow_mode),a
	inc hl
	ld a,(hl)
	ld (rank),a
	inc hl
	ld a,(hl)
	ld (beret_trail),a
	ld hl,boss_progress
	ld a,(checkpoint+save.bosses_lo)
	call unpack_8
	ld hl,boss_progress+8
	ld a,(checkpoint+save.bosses_hi)
	call unpack_8
	ld hl,checkpoint+save.story
	ld de,story_flags
	ld bc,00015h
	ldir
	ld hl,checkpoint+save.pins
	ld de,pin_flags
	ld bc,00005h
	ldir
	ld hl,checkpoint+save.owned
	ld de,weapon_recs
	ld c,006h
load_owned_byte:
	ld b,008h
load_owned_bit:
	xor a
	rl (hl)
	rla
	ld (de),a
	inc de
	inc de
	inc de
	inc de
	djnz load_owned_bit
	inc hl
	dec c
	jr nz,load_owned_byte
	ld hl,checkpoint+save.count
	ld de,weapon_recs+item.count
	ld b,030h
load_count:
	ld a,(hl)
	ld (de),a
	inc hl
	inc de
	inc de
	inc de
	inc de
	djnz load_count
	ld hl,checkpoint+save.hundreds
	ld de,weapon_recs+item.count_hi
	ld b,018h
load_hundreds:
	ld a,(hl)
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld (de),a
	inc de
	inc de
	inc de
	inc de
	ld a,(hl)
	and 00fh
	ld (de),a
	inc hl
	inc de
	inc de
	inc de
	inc de
	djnz load_hundreds
	ret
; 63DEh. Expands the bits of A into eight bytes at HL. A set bit writes FFh. Stores 1 at play_on.
unpack_8:
	ld c,a
	ld b,008h
unpack_8_bit:
	rl c
	ld a,000h
	jr nc,unpack_8_put
	ld a,0ffh
unpack_8_put:
	ld (hl),a
	inc hl
	djnz unpack_8_bit
	ld a,001h
	ld (play_on),a
	ret
; 63F3h. Steps 5 and 7. When menu_wait has run out a function key closes the menu.
menu_wait_step:
	ld hl,menu_wait
	ld a,(hl)
	and a
	jr z,menu_close_key
	dec (hl)
	ret
; 63FCh. Returns Z with no function key. F1 to F5 close the menu.
menu_close_key:
	ld a,(func_edge)
	and 01fh
	ret z
	ld a,(game_mode)
	cp 005h
	jr nz,menu_closed
	call redraw_0c
menu_closed:
	xor a
	ld (menu_step),a
	or 001h
	ret
; 6413h. Step 6. The same as step 4, with the SRAM cartridge.
menu_sram_run:
	call sram_transfer
	call snd_resume
	ld a,(menu_result)
	and a
	jr z,menu_sram_ok
	ld a,040h
	ld (menu_wait),a
	call sfx_error
	jp menu_step_next
menu_sram_ok:
	ld a,(save_mode)
	and a
	jp nz,menu_load_done
	ld hl,bank_06.save_complete_list
	call list_lmmm
	jp menu_step_next
; 643Ah. Step 8. SAVE leaves the password on the screen until a function key. LOAD
; types: a right one loads the game, a wrong one goes to step 9.
menu_password_step:
	ld a,(save_mode)
	and a
	jp z,menu_close_key
	call page_a000_0e
	call bank_0e.password_step
	call page_a000_06
	ld a,(menu_result)
	and a
	jp z,menu_close_key
	dec a
	jp z,menu_load_done
	jp menu_step_next
; 6458h. Step 9, after a wrong password. Any key goes back to it, with the cursor at the
; start.
menu_password_retry:
	ld a,(input_edge)
	and a
	jp z,menu_close_key
	xor a
	ld (password_cursor),a
	ld (menu_result),a
	ld a,008h
	ld (menu_step),a
	ld hl,00c38h
	ld bc,0a888h
	call frame_99
	call page_a000_0e
	call bank_0e.password_draw
	call bank_0e.password_grid
	jp page_a000_06
; 6480h. Writes checkpoint to the disk, or reads it. The key interrupt is off meanwhile,
; and a failure returns from here through disk_sp.
disk_transfer:
	di
	ld bc,00600h
	call WRTVDP
	di
	ld a,(H_KEYI)
	ld (disk_keyi),a
	ld a,0c9h
	ld (H_KEYI),a
	ld (disk_sp),sp
	call disk_swap_work
	call disk_fcb_name
	call disk_open
	call disk_fcb_sizes
	call disk_record
	call disk_close
	di
	call disk_leave
	ld a,(disk_keyi)
	ld (H_KEYI),a
	ld bc,01600h
	call WRTVDP
	ei
	ret
; 64BBh. The transfer address is checkpoint, and the size save_size records of 1 byte.
disk_record:
	ld de,checkpoint
	ld c,01ah
	call BDOS
	ld hl,save_size
	jp disk_read_write
; 64C9h. LOAD opens the file and SAVE creates it. FFh is a failure.
disk_open:
	ld a,(save_mode)
	and a
	jr z,disk_create
	ld de,(fcb_ptr)
	ld c,00fh
	call BDOS
	ld c,001h
	inc a
	jp z,bank_06.disk_fail
	ret
disk_create:
	ld de,(fcb_ptr)
	ld c,016h
	call BDOS
	ld c,005h
	inc a
	jp z,bank_06.disk_fail
	ret
; 64EFh. Closes the file. FFh is a failure.
disk_close:
	ld de,(fcb_ptr)
	ld c,010h
	call BDOS
	ld c,002h
	inc a
	jp z,bank_06.disk_fail
	ret
	ld (fcb_ptr),hl
; 6502h. A record size of 1, from record 0.
disk_fcb_sizes:
	ld hl,(fcb_ptr)
	ld bc,0000ch
	add hl,bc
	ld (hl),b
	inc hl
	ld (hl),b
	inc hl
	ld bc,00001h
	ld (hl),c
	inc hl
	ld (hl),b
	ld bc,00011h
	add hl,bc
	ld b,005h
	xor a
disk_fcb_zero:
	ld (hl),a
	inc hl
	djnz disk_fcb_zero
	ret
; 651Fh. Makes the FCB of the slot: SNAKE1.MG2 to SNAKE3.MG2 on the current drive.
disk_fcb_name:
	ld a,(menu_slot)
	ld b,a
	add a,a
	ld c,a
	add a,a
	add a,a
	add a,b
	add a,c
	ld hl,disk_names
	call add_hl_a
	ld de,save_fcb
	ld (fcb_ptr),de
	xor a
	ld (de),a
	inc de
	ld bc,0000bh
	ldir
	xor a
	ld b,019h
disk_fcb_clear:
	ld (de),a
	inc de
	djnz disk_fcb_clear
	ret
disk_names:
	defb 053h, 04eh, 041h, 04bh, 045h, 031h, 020h, 020h, 04dh, 047h, 032h
	defb 053h, 04eh, 041h, 04bh, 045h, 032h, 020h, 020h, 04dh, 047h, 032h
	defb 053h, 04eh, 041h, 04bh, 045h, 033h, 020h, 020h, 04dh, 047h, 032h
; 6567h. Writes HL records.
disk_write:
	ld de,(fcb_ptr)
	ld c,026h
	call BDOS
	ld c,004h
	or a
	jp nz,bank_06.disk_fail
	ret
; 6577h. Reads HL records for LOAD, writes them for SAVE.
disk_read_write:
	ld a,(save_mode)
	and a
	jr z,disk_write
	ld de,(fcb_ptr)
	ld c,027h
	call BDOS
	ld c,000h
	or a
	jp nz,bank_06.disk_fail
	ret
; 658Dh. Puts the RAM of ram_slot at 8000h.
ram_slot_page2:
	ld a,(ram_slot)
	ld h,080h
	jp ENASLT
; 6595h. Swaps the 1680h bytes at cell_map, where the disk ROM keeps its work area, with
; the copy at 9600h, and points DISKVE at the error handler.
disk_swap_work:
	call ram_slot_page2
	ld hl,09600h
	ld de,cell_map
	ld bc,01680h
disk_swap_byte:
	push bc
	ld b,(hl)
	ld a,(de)
	ld (hl),a
	ld a,b
	ld (de),a
	inc hl
	inc de
	pop bc
	dec bc
	ld a,b
	or c
	jr nz,disk_swap_byte
	ld hl,00000h
	ld (0f1c0h),hl
	ld hl,bank_06.disk_err_ptr
	ld (DISKVE),hl
	ld a,(boot_slots)
	jp WSLREG
; 65C1h. Waits for the motor, then swaps back.
disk_leave:
	call motor_off_ticks
	jr disk_swap_work
; 65C6h. Calls the BIOS H.TIMI hook 256 times, so the drive stops.
motor_off_ticks:
	ld b,000h
motor_off_tick:
	push bc
	call saved_htimi
	pop bc
	djnz motor_off_tick
	ret
; 65D0h. Looks for the three files and sets a bit in disk_saves_found for each. Nothing
; calls it.
disk_find_saves:
	ld bc,00300h
find_save_next:
	push bc
	call disk_fcbs_clear
	pop bc
	push bc
	ld a,c
	add a,a
	add a,a
	add a,a
	add a,b
	ld hl,disk_names
	call add_hl_a
	ld de,save_fcb+1
	ld bc,0000bh
	ldir
	ld de,find_result
	ld c,01ah
	call BDOS
	ld de,save_fcb
	ld c,011h
	call BDOS
	pop bc
	inc a
	jr z,find_save_skip
	ld a,c
	ld d,001h
	and a
	jr z,find_save_mark
	inc d
	dec a
	jr z,find_save_mark
	ld d,004h
find_save_mark:
	ld hl,disk_saves_found
	ld a,(hl)
	or d
	ld (hl),a
find_save_skip:
	inc c
	djnz find_save_next
	ret
; 6616h. Clears find_result and save_fcb.
disk_fcbs_clear:
	ld hl,find_result
	ld bc,00024h
	call fill_byte
	ld hl,save_fcb
	ld bc,00024h
	jp fill_byte
; 6628h. As disk_transfer, for the SRAM cartridge.
sram_transfer:
	di
	ld bc,00600h
	call WRTVDP
	di
	ld a,(H_KEYI)
	ld (disk_keyi),a
	ld a,0c9h
	ld (H_KEYI),a
	ld (disk_sp),sp
	call sram_fcb_name
	call sram_record
	ld a,(disk_keyi)
	ld (H_KEYI),a
	ld bc,01600h
	call WRTVDP
	ei
	ret
sram_range:
	defw checkpoint, save_size
sram_names:
	defb 053h, 04eh, 041h, 04bh, 031h
	defb 053h, 04eh, 041h, 04bh, 032h
	defb 053h, 04eh, 041h, 04bh, 033h
; 6666h. Names the file SNAK1 to SNAK3 and stores the slot id of this cartridge after
; the range.
sram_fcb_name:
	ld a,(menu_slot)
	ld b,a
	add a,a
	add a,a
	add a,b
	ld hl,sram_names
	call add_hl_a
	ld de,save_fcb
	ld (fcb_ptr),de
	ld bc,00005h
	ldir
	ld de,save_fcb+5
	xor a
	ld b,008h
sram_fcb_clear:
	ld (de),a
	inc de
	djnz sram_fcb_clear
	inc de
	inc de
	inc de
	inc de
	ld a,(cart_slot_id)
	ld (de),a
	ret
; 6692h. SAVE calls function 0 first and ignores what it returns. Then 2, the range, 9
; to write or 8 to read, and 1. sram_call has the functions.
sram_record:
	ld a,(save_mode)
	and a
	jr nz,sram_open
	ld de,(fcb_ptr)
	ld c,000h
	call sram_call
sram_open:
	ld de,(fcb_ptr)
	ld c,002h
	call sram_try
	ld hl,sram_range
	ld de,save_fcb+00dh
	ld bc,00004h
	ldir
	ld a,(save_mode)
	and a
	ld c,009h
	jr z,sram_move
	ld c,008h
sram_move:
	ld de,(fcb_ptr)
	call sram_try
	ld de,(fcb_ptr)
	ld c,001h
	call sram_try
	xor a
	ld (menu_result),a
	ret
; 66D4h. Calls function C of the SRAM cartridge at 8000h, with its bank 4 there and
; save_fcb in DE. The numbers are what the save uses: 0 before a new save, 2 opens, 8
; reads, 9 writes, 1 closes, 6 after an error.
sram_call:
	push bc
	ld a,(sram_id)
	ld h,080h
	call ENASLT
	ld a,004h
	ld (08000h),a
	pop bc
	ld de,(fcb_ptr)
	call 08000h             ; the save cartridge's own ROM, not bank 2
	push af
	ld a,(cart_slot_id)
	ld h,080h
	call ENASLT
	pop af
	ret
; 66F5h. sram_call, and back if it returns 0. Otherwise shows the error, sets
; menu_result to 2, and returns from sram_transfer through disk_sp.
sram_try:
	call sram_call
	and a
	ret z
	push af
	ld c,006h
	call sram_call
	pop af
	cp 001h
	ld hl,sram_err_exists
	jr z,sram_err_show
	sub 0f6h
	ld hl,sram_err_tab
	call lookup_word
sram_err_show:
	call list_lmmm
	ld hl,sram_err_head
	call list_lmmm
	ld a,(disk_keyi)
	ld (H_KEYI),a
	ld a,002h
	ld (menu_result),a
	ld sp,(disk_sp)
	ei
	ret
; 672Ah. One list per SRAM error F6h-FFh. The F7h word is disk_msg_not_found in bank 06,
; which is at A000h here, so FILE NOT FOUND is shared with the disk messages.
sram_err_tab:
	defw sram_err_bad_name, bank_06.disk_msg_not_found, sram_err_not_open, sram_err_full
	defw sram_err_read, sram_err_write, sram_err_out_of_data, sram_err_close
	defw sram_err_unformat, sram_err_system
; list_lmmm lists: X, Y, tiles.
sram_err_head:
	defb 040h,08ch
	text "SRAM ERROR"
	defb 0ffh
sram_err_exists:
	defb 020h,09ch
	text "FILE ALREADY EXIST"
	defb 0ffh
sram_err_bad_name:
	defb 038h,09ch
	text "BAD FILE NAME"
	defb 0ffh
sram_err_not_open:
	defb 038h,09ch
	text "FILE NOT OPEN"
	defb 0ffh
sram_err_full:
	defb 048h,09ch
	text "SRAM FULL"
	defb 0ffh
sram_err_read:
	defb 040h,09ch
	text "READ ERROR"
	defb 0ffh
sram_err_write:
	defb 040h,09ch
	text "WRITE ERROR"
	defb 0ffh
sram_err_out_of_data:
	defb 040h,09ch
	text "OUT OF DATA"
	defb 0ffh
sram_err_close:			; sic, FLLE
	defb 030h,09ch
	text "FLLE CLOSE FAIL"
	defb 0ffh
sram_err_unformat:
	defb 048h,09ch
	text "UNFORMAT"
	defb 0ffh
sram_err_system:
	defb 038h,09ch
	text "SYSTEM ERROR"
	defb 0ffh
; 67E1h. mines_load with bank 38 at A000h. The caller's bank is restored.
load_mines:
	ld a,(bank_a000)
	push af
	call page_a000_38
	call mines_load
	pop af
	push af
	jp page_a000
; 67F0h. Clears all mines. In the open the ones already lying there are put in
; mines_placed: zone 07, zone 12h until its boss is beaten, and zone 0Ah, whose second
; screen starts at slot 0Ah of them. In zone 07 the second list goes over the first four
; mines of the first (docs/UNUSED.md).
mines_load:
	ld hl,mines
	ld bc,0017fh
	call fill_byte
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(pager_index)
	cp zone_zanzibar_rear
	jr nz,mines_load_prison
	ld bc,00307h
	ld hl,bank_38.mines_rear_37
	call mines_lay
	ld bc,00407h
	ld hl,bank_38.mines_rear_47
	jr mines_lay
mines_load_prison:
	cp 012h
	ld bc,00208h
	ld hl,bank_38.mines_prison_28
	jr nz,mines_load_tower
	ld a,(boss_progress+8)
	inc a
	jr nz,mines_lay
mines_load_tower:
	cp 00ah
mines_load_none:
	ret nz
	ld bc,00106h
	ld hl,bank_38.mines_tower_16
	call mines_lay
	ld bc,00107h
	ld hl,bank_38.mines_tower_17
	ld de,mines_placed+050h
	jr mines_lay_next
; 683Dh. Fills slots from the Y and X pairs at HL until FFh. B and C are cell0 and
; cell1. Kind 1 lies in the open.
mines_lay:
	ld de,mines_placed
mines_lay_next:
	ld a,(hl)
	inc a
	ret z
	ld a,001h
	ld (de),a
	inc de
	inc de
	push bc
	ldi
	ldi
	pop bc
	ld a,b
	ld (de),a
	inc de
	ld a,c
	ld (de),a
	ld a,003h
	call add_de_a
	jr mines_lay_next
; 685Ah. Guards who were killed come back. Not in an alert, nor in player_state 11h, nor
; on zones 08h and 0Fh. Each empty slot of the screen's spawn list is filled again,
; unless its cell is near Snake.
spawns_refill:
	ld a,(phase)
	and a
	ret nz
; 685Fh. The same without the phase test.
spawns_refill_go:
	ld a,(player_state)
	cp act_slide
	ret z
	ld a,(pager_index)
	cp zone_zanzibar_b3
	ret z
	cp zone_tower_roof
	ret z
	ld a,(actors_armed)
	and a
	ret z
	ld b,a
	ld ix,actors
	ld c,000h
spawns_refill_loop:
	push bc
	ld a,(ix+actor.kind)
	and a
	call z,spawn_refill
	ld de,00040h
	add ix,de
	pop bc
	inc c
	djnz spawns_refill_loop
	ret
; 688Ch. Fills the slot at IX again from record C of the spawn list. Not while
; spawn_near says its cell is near.
spawn_refill:
	push bc
	push ix
	pop hl
	ld bc,0003fh
	call fill_byte
	pop bc
	ld a,(pager_index)
	ld hl,bank_38.spawn_lists
	call lookup_word
	ld a,c
	add a,a
	add a,a
	add a,c
	call add_hl_a
	push hl
	inc hl
	inc hl
	inc hl
	ld b,(hl)
	call spawn_near
	pop hl
	ret z
	jp spawn_put
; 68B4h. Z when the cell in B is near Snake: his own or one beside it, also slantwise.
; On zone 0Ch and in a room only his own counts.
spawn_near:
	ld hl,(cell0)
	ld a,b
	call bank_04_05.split_nibble_de
	ex de,hl
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr z,spawn_near_same
	ld a,(gfx_id)
	and a
	jr z,spawn_near_around
spawn_near_same:
	ld a,h
	cp d
	ret nz
	ld a,l
	cp e
	ret
spawn_near_around:
	ld a,h
	sub d
	inc a
	cp 003h
	jr nc,spawn_near_no
	ld a,l
	sub e
	inc a
	cp 003h
	jr nc,spawn_near_no
	xor a
	ret
spawn_near_no:
	ld a,001h
	and a
	ret
; 68E3h. Clears the actors and puts in every record of the zone's spawn list. In an
; alert they come in on hold, bit 7 of the kind. Zone 08h has none once two people
; follow Snake.
load_spawns:
	ld a,(pager_index)
	cp zone_zanzibar_b3
	jr nz,load_spawns_go
	ld a,(follow_mode)
	cp 002h
	ret nc
load_spawns_go:
	ld hl,actors
	ld bc,005ffh
	call fill_byte
	xor a
	ld (actors_armed),a
	ld a,(pager_index)
	ld hl,bank_38.spawn_lists
	call lookup_word
	ld ix,actors
load_spawns_loop:
	ld a,(hl)
	inc a
	jp z,load_spawns_end
	call spawn_put
	inc hl
	ex de,hl
	ld hl,actors_armed
	inc (hl)
	ex de,hl
	ld a,(phase)
	and a
	jr z,load_spawns_next
	ld a,(ix+actor.kind)
	and a
	jr z,load_spawns_next
	set 7,(ix+actor.kind)
load_spawns_next:
	ld bc,00040h
	add ix,bc
	jr load_spawns_loop
; 6930h. kind_guard_4f02 is Natasha in uniform. She is on 4F only from the call where
; Pettrovich mentions Marv's languages (story_told_marv_czech) until she dies.
spawn_natasha:
	ld a,(ix+actor.kind)
	cp 008h
	ret nz
	ld a,(story_flags+(story_told_marv_czech>>3))
	and 080h>>(story_told_marv_czech&7)
	jr z,spawn_natasha_none
	ld a,(story_flags+(story_natasha_dead>>3))
	and 080h>>(story_natasha_dead&7)
	ret z
spawn_natasha_none:
	ld (ix+actor.kind),000h
	ret
; 6948h. Fills the actor at IX from the spawn record at HL: kind, Y, X, cell, and a byte
; with guard.route in bits 0 to 5 and guard.speed in 6 and 7. A cell of 0 is this one.
; kind_guard_still faces down on prison B3 and right elsewhere. Guards take 3 hits,
; children and hamsters 1, the rest FFh.
spawn_put:
	xor a
	ld (ix+actor.state),a
	ld (ix+guard.shake),a
	ld a,(hl)
	ld c,a
	ld (ix+actor.kind),a
	call spawn_natasha
	ld a,c
	cp kind_guard_still
	jr nz,spawn_put_place
	ld a,(pager_index)
	cp zone_prison_b3
	ld a,006h               ; facing right
	jr nz,spawn_put_frame
	ld a,002h               ; facing down
spawn_put_frame:
	ld (ix+actor.frame),a
spawn_put_place:
	inc hl
	ld a,(hl)
	ld (ix+actor.pos_y),a
	inc hl
	ld a,(hl)
	ld (ix+actor.pos_x),a
	inc hl
	ld a,(hl)
	and a
	ld de,(cell0)
	call nz,bank_04_05.split_nibble_de
	ld (ix+actor.cell0),e
	ld (ix+actor.cell1),d
	inc hl
	ld a,(hl)
	and 03fh
	ld (ix+guard.route),a
	ld a,(hl)
	rlca
	rlca
	and 003h
	ld (ix+guard.speed),a
	ld a,c
	ld c,003h
	cp 010h
	jr c,spawn_put_hits
	ld c,001h
	cp 013h
	jr c,spawn_put_hits
	ld c,0ffh
spawn_put_hits:
	ld (ix+actor.hits),c
	ret
; After the list: the camera, and the green beret at cell (1, 5) of the forest while his
; trail runs.
load_spawns_end:
	call camera_arm_0c
	ld a,(beret_trail)
	dec a
	ret nz
	ld ix,beam_actors
	ld hl,spawn_green_beret
	jp spawn_put
spawn_green_beret:
	defb kind_guard_green, 08ah, 080h, 015h, 000h
; 69BDh. Pages bank 08 at A000h, calls camera_arm, and pages bank 06 back.
camera_arm_0c:
	ld a,(bank_a000)
	push af
	call page_a000_08
	call bank_08.camera_arm
	pop af
	push af
	jp page_a000
; 69CCh. Back on the map from a room: the naval mines of Zanzibar B2 are whole again,
; and 4F gets its men among the mannequins.
map_spawns_load:
	ld a,(gfx_id)
	and a
	ret nz
	ld hl,naval_mines_gone
	ld bc,00007h
	call fill_byte
	call naval_mines_load
	jp mannequin_guards_load
; 69E0h. The actors of a room: room_spawn_lists picks the list by gfx_id. They go in the
; last four slots. The hamsters of room 39h take the first ones, and are left out once
; story_hamsters_left is clear.
load_room_spawns:
	ld hl,bank_38.room_spawn_lists
	ld a,(gfx_id)
room_spawns_find:
	ld b,(hl)
	inc b
	ret z
	cp (hl)
	inc hl
	jr z,room_spawns_found
	inc hl
	inc hl
	jr room_spawns_find
room_spawns_found:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld a,(gfx_id)
	cp 039h
	ld ix,beam_actors
	jr nz,room_spawns_loop
	ld ix,actors
	ld a,(story_flags+(story_hamsters_left>>3))
	and 080h>>(story_hamsters_left&7)
	ret z
room_spawns_loop:
	ld a,(hl)
	inc a
	jr z,camera_arm_0c
	push hl
	push ix
	pop hl
	ld bc,0003fh
	call fill_byte
	pop hl
	call spawn_put
	inc hl
	ld (ix+guard.place),001h
	ld bc,00040h
	add ix,bc
	jr room_spawns_loop
; 6A28h. Zanzibar 4F only: the live guards who stand among the mannequins. One on screen
; 01h, three on screen 06h, at random places. They stand still (kind_guard_still) until
; an alert, and are plain guards during one.
mannequin_guards_load:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	ret nz
	ld a,(screen_id)
	cp 006h
	jr z,mannequin_guards_trio
	dec a
	ret nz
	call rand_byte
	and 003h
	add a,a
	ld hl,bank_38.mannequin_guard_01
	call add_hl_a
	ld bc,00101h            ; one actor, cell0 1
	ld de,bank_38.mannequin_guard_places
	jr mannequin_guards_put
; Screen 06h. rand_byte masked with 3 is the trio. Three actors, cell0 2.
mannequin_guards_trio:
	call rand_byte
	and 003h
	ld (dummy_trio),a
	call mannequin_trio_rec
	ld bc,00302h
	ld de,bank_38.mannequin_places
mannequin_guards_put:
	exx
	ld hl,beam_actors
	ld bc,000ffh
	call fill_byte
	exx
	ld ix,beam_actors
mannequin_guards_loop:
	push de
	ld a,(phase)
	cp phase_alert
	ld a,kind_guard_still
	jr c,mannequin_guard_kind
	ld a,kind_guard
mannequin_guard_kind:
	ld (ix+actor.kind),a
	ld (ix+actor.cell0),c
	ld (ix+actor.cell1),006h
	ld (ix+actor.hits),003h
	ld (ix+actor.move),000h
	ld a,(hl)               ; index into the position pairs
	add a,a
	call add_de_a
	ld a,(de)
	ld (ix+actor.pos_y),a
	inc de
	ld a,(de)
	ld (ix+actor.pos_x),a
	inc hl
	ld a,(hl)
	ld (ix+actor.frame),a
	inc hl
	ld de,00040h
	add ix,de
	pop de
	djnz mannequin_guards_loop
	ret
; 6AA6h. dummy_trio selects one six-byte record at mannequin_guard_trios.
dummy_trio_rec:
	ld a,(dummy_trio)
; 6AA9h. A times 6 is the offset of one mannequin_guard_trios record.
mannequin_trio_rec:
	add a,a
	ld b,a
	add a,a
	add a,b
	ld hl,bank_38.mannequin_guard_trios
	jp add_hl_a
; 6AB3h. In the truck with in_truck 0Dh: three guards wait in the back.
truck_guards_load:
	ld a,(in_truck)
	cp 00dh
	ret nz
	ld hl,bank_38.spawn_list_truck
	ld ix,beam_actors
truck_guards_loop:
	ld a,(hl)
	inc a
	jp z,bank_04_05.actors_colors_all
	call spawn_put
	ld (ix+guard.place),002h
	inc hl
	ld bc,00040h
	add ix,bc
	jr truck_guards_loop
; 6AD4h. Zanzibar 4F screen 9, the sauna. With no alert and no anthem, opens the door
; when sauna_man_wait has run out, and 4 frames later the nude man comes in.
sauna_man_tick:
	ld a,(anthem_run)
	and a
	ret nz
	ld a,(sauna_man_due)
	and a
	jr nz,sauna_man_place
	ld a,(phase)
	and a
	ret nz
	ld a,(sauna_man_room)
	and a
	ret z
	ld a,(sauna_man)
	and a
	ret nz
	ld hl,sauna_man_wait
	dec (hl)
	ret nz
	ld a,001h
	ld (doors+door.open_now),a
	ld a,004h
	ld (sauna_man_due),a
	ld hl,sauna_man
	ld bc,0003fh
	jp fill_byte
sauna_man_place:
	ld hl,sauna_man_due
	dec (hl)
	ret nz
	ld a,kind_sauna_man
	ld (sauna_man),a
	ld a,020h
	ld d,a
	ld (sauna_man+actor.pos_y),a
	ld a,0a0h
	ld e,a
	ld (sauna_man+actor.pos_x),a
	ld a,009h
	ld (sauna_man+actor.cell1),a
	ld a,002h
	ld (sauna_man+actor.cell0),a
	ld (sauna_man+actor.frame),a
	inc a
	ld (sauna_man+actor.hits),a
	ld a,03ch
	ld (sauna_man_wait),a
	call rand_byte
	and 003h
	inc a
	ld (0d421h),a
	ld hl,00000h
	ld (sauna_dot_tick),hl
	ret
; 6B42h. Zanzibar B2, on the map: fills naval_mines from naval_mine_recs for this cell,
; leaving out those in naval_mines_gone.
naval_mines_load:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	ret nz
	ld a,(gfx_id)
	and a
	ret nz
	ld hl,naval_mines
	ld bc,001ffh
	call fill_byte
	ld de,naval_mines_gone
	ld ix,naval_mines
	ld bc,(cell0)
	ld a,c
	rlca
	rlca
	rlca
	rlca
	or b
	ld c,a
	ld hl,bank_38.naval_mine_recs
naval_mines_loop:
	ld a,(hl)
	inc a
	ret z
	ld a,(hl)
	inc hl
	cp c
	jr nz,naval_mines_skip
	ld a,(hl)
	ld (ix+actor.pos_y),a
	inc hl
	ld a,(hl)
	ld (ix+actor.pos_x),a
	inc hl
	ld a,c
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld (ix+actor.cell0),a
	ld a,c
	and 00fh
	ld (ix+actor.cell1),a
	ld a,(de)
	inc de
	and a
	ld a,kind_naval_mine
	jr z,naval_mine_kind
	xor a
naval_mine_kind:
	ld (ix+actor.kind),a
	push bc
	ld bc,00040h
	add ix,bc
	pop bc
	jr naval_mines_loop
naval_mines_skip:
	inc hl
	inc hl
	jr naval_mines_loop
; 6BA5h. Keeps the state of the bosses, clears the four slots, and puts in the zone's
; own.
bosses_load:
	call bosses_save_state
	xor a
	ld (metal_gear_drawn),a
	ld hl,bosses
	ld bc,0007fh
	call fill_byte
	ld a,(pager_index)
	ld hl,boss_load_tab
	call dispatch_a
boss_load_tab:
	defw boss_load_none, boss_load_none, boss_load_none, boss_load_zanzibar_3f, boss_load_none, boss_load_none, boss_load_none, boss_load_zanzibar_rear
	defw boss_load_none, boss_load_none, boss_load_tower_rear, boss_load_none, boss_load_none, boss_load_none, boss_load_tower_30
	defw boss_load_none, boss_load_none, boss_load_none, boss_load_prison_b3, boss_load_prison_b1
; 6BE6h. Keeps byte 1, the state, of each boss that is left, in boss_progress by its
; kind. It is kept no higher than boss_state_cap, so that the fight can be taken up
; again. From 20h on he is beaten. One already beaten (FFh) is left alone, and Ultrabox
; is not kept.
bosses_save_state:
	ld hl,bosses
	ld b,004h
boss_save_loop:
	push hl
	ld a,(hl)
	ld c,a
	and a
	jr z,boss_save_next
	cp 00bh
	jr z,boss_save_next
	inc hl
	ld a,(hl)
	ld d,a
	and a
	jr z,boss_save_next
	ld a,c
	ld hl,boss_state_cap-1
	call add_hl_a
	ld a,d
	ld e,a
	cp 020h
	jr nc,boss_save_put
	ld e,(hl)
	cp e
	jr c,boss_save_next
boss_save_put:
	ld a,c
	ld hl,boss_progress-1
	call add_hl_a
	ld a,(hl)
	inc a
	jr z,boss_save_next
	ld (hl),e
boss_save_next:
	pop hl
	ld a,020h
	call add_hl_a
	djnz boss_save_loop
boss_save_ret:
	ret
; The highest state that is kept, one byte per kind from 1. 0 keeps nothing.
boss_state_cap:
	defb 004h,000h,006h,00bh,003h,005h,003h,000h,000h,000h,000h
; 6C2Ch. Black Color, at frame 12h.
boss_load_zanzibar_3f:
	ld hl,bank_38.boss_rec_black_color
	call boss_put_first
	ld a,012h
	ld (bosses+actor.frame),a
	ret
; 6C38h. The helicopter, and Running Man in room 29h, who is only there once
; story_petro_called is set.
boss_load_zanzibar_rear:
	ld hl,bank_38.boss_rec_heli
	call boss_put_first
	ld hl,bank_38.boss_rec_running_man
	call boss_put_room
	ld a,(story_flags+(story_petro_called>>3))
	and 080h>>(story_petro_called&7)
	ret nz
	xor a
	ld (bosses+060h),a
	ret
; 6C4Fh. Predator.
boss_load_tower_rear:
	ld hl,bank_38.boss_rec_predator
	jr boss_put_first
; 6C54h. Metal Gear. Grey Fox and Big Boss are put in the second and third slot with
; their kinds cleared: they come later.
boss_load_prison_b3:
	ld hl,bank_38.boss_rec_metal_gear
	call boss_put_first
	ld hl,bank_38.boss_rec_grey_fox
	ld de,bosses+020h
	call boss_put
	ld hl,bank_38.boss_rec_big_boss
	ld de,bosses+040h
	call boss_put
	xor a
	ld (bosses+020h),a
	ld (bosses+040h),a
	ret
; 6C74h. Night Sight, and Pettrovich once Night Sight is beaten.
boss_load_prison_b1:
	ld hl,bank_38.boss_rec_night_sight
	call boss_put_first
	ld hl,bank_38.boss_rec_pettrovich
	ld de,bosses+020h
	call boss_put
	ld a,(boss_progress+4)
	inc a
	ret z
	xor a
	ld (bosses+020h),a
	ret
; 6C8Dh. Red Blaster.
boss_load_tower_30:
	ld hl,bank_38.boss_rec_red_blaster
; 6C90h. Copies one record from HL into bosses.
boss_put_first:
	ld de,bosses
	jr boss_put
; 6C95h. Copies the first byte to bosses+060h+boss.room and the record to bosses+060h.
boss_put_room:
	ld de,bosses+060h+boss.room
	ldi
	ld de,bosses+060h
; 6C9Dh. Fills the boss slot at DE from the record at HL: kind, Y, X, cell and hits. Not
; when he is beaten. Pettrovich is put back lying on the floor when he has fallen
; (petro_down).
boss_put:
	ld a,(hl)
	push hl
	ld hl,boss_progress-1
	call add_hl_a
	ld a,(hl)
	ld c,a
	inc c
	pop hl
	ret z
	push de
	ldi
	ld (de),a
	inc e
	inc e
	ldi
	inc e
	ldi
	ld a,e
	add a,004h
	ld e,a
	ldi
	ldi
	ld a,e
	add a,004h
	ld e,a
	ldi
	pop hl
	ld a,(hl)
	cp boss_pettrovich
	ret nz
	ld a,(petro_down)
	inc a
	ret nz
	inc hl
	ld (hl),011h
	inc hl
	inc hl
	ld (hl),080h
	inc hl
	inc hl
	ld (hl),078h
	ld a,011h
	call add_hl_a
	ld (hl),000h
; 6CDFh. Returns. The bosses dispatch uses this for the kinds that copy nothing.
boss_load_none:
	ret
; 6CE0h. Sets story_radar_jammed when in_duct or radar_jam_room is set. With phase clear, erases
; nothing here: sweep_step already put the floor back, and this pass plots
; the dots at the new positions. While radar_count is at least 2, a restart
; of the column counts it down, plays sfx_radar, and draws the sweep line.
radar_pass:
	ld a,(in_duct)
	ld hl,radar_jam_room
	or (hl)
	ld hl,story_flags+(story_radar_jammed>>3)
	jr z,radar_not_jammed
	set 7-(story_radar_jammed&7),(hl)
	jr radar_pass_go
radar_not_jammed:
	res 4,(hl)
radar_pass_go:
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	ld a,(split_on)
	and a
	ret nz
	ld a,(scene_id)
	and a
	ret nz
	xor a
radar_dots:
	ld (dot_clear),a
	ld a,(glider_on)
	and a
	ret nz
	ld a,(frame_done)
	and a
	ret nz
	ld a,(phase)
	and a
	jp nz,blink_corners
	ld a,(in_duct)
	and a
	ret nz
	ld a,(player_state)
	cp act_slide
	ret z
	ld a,(car_phase)
	and a
	ret nz
	ld a,(radar_jam_room)
	and a
	ret nz
	ld hl,dot_wait
	ld a,(hl)
	and a
	jr nz,radar_pass_sweep
	call plot_snake
	call plot_near
	call plot_bosses
	call plot_fixed
radar_pass_sweep:
	ld a,(dot_clear)
	and a
	ret nz
	ld a,(radar_count)
	cp 002h
	ret c
	ld hl,sweep_col
	ld c,(hl)
	ld a,c
	dec a
	jr nz,sweep_line
	ld a,(dot_clear)
	and a
	jr nz,sweep_line
	ld hl,radar_count
	dec (hl)
	ld a,(hl)
	cp 002h
	ret c
	call sfx_radar
sweep_line:
	call sweep_pos
	ld c,00ch
	ld a,(vram_page)
	jp line_y
; 6D6Eh. Column C of the sweep. Y is 17h, X is C*2+C3h, and the height in B is 38h.
sweep_pos:
	ld l,017h
	ld a,c
	add a,a
	add a,0c3h
	ld h,a
	ld b,038h
	ret
; 6D78h. One frame of the sweep. The binoculars, split_on, and an alert skip it.
; The column copies across while radar_count is at least 1. Once dot_wait
; hits 0, the dots are put back to the floor before the actors move.
sweep_step:
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	ld a,(split_on)
	and a
	ret nz
	ld a,(phase)
	and a
	ret nz
	call sweep_copy
	ld hl,dot_wait
	ld a,(hl)
	and a
	jr z,sweep_step_dots
	dec (hl)
	ret
sweep_step_dots:
	ld a,001h
	jp radar_dots
; 6D99h. Stores 0 at HL.
sweep_stop:
	ld (hl),000h
	ret
; 6D9Ch. Step sweep_col while radar_count is at least 1, then copy that
; 2-pixel column from the other page onto vram_page. The clean picture
; is on the other page, so the column wipes whatever the dots drew.
sweep_copy:
	ld a,(frame_done)
	and a
	ret nz
	ld hl,radar_count
	ld a,(hl)
	cp 001h
	ret c
	call z,sweep_stop
	ld hl,sweep_dir
	ld a,(hl)
	inc hl
	ld c,(hl)
	and a
	jr nz,sweep_copy_left
	inc (hl)
	ld a,(hl)
	cp 01ch
	jr c,sweep_copy_put
	dec hl
	ld (hl),001h
	jr sweep_copy_put
sweep_copy_left:
	dec (hl)
	ld a,(hl)
	and a
	jr nz,sweep_copy_put
	dec hl
	ld (hl),000h
sweep_copy_put:
	call sweep_pos
	ld bc,0023ch
; Copies B by C at HL from the other page, where the radar is clean.
radar_restore:
	ld d,h
	ld e,l
	ld a,(vram_page)
	and a
	ld a,001h
	jr z,radar_restore_go
	ld a,004h
radar_restore_go:
	jp hmmm
plot_white:
	ld d,a
	ld a,007h
plot_color:
	ld e,000h
	jp pset
; 6DE4h. E is a pos_y byte and D is a pos_x byte. HL comes back as the
; pixel inside one radar room: H is X, L is Y, each 0 through 17.
pos_radar:
	ld a,e
	call axis_pixel
	ld l,b
	ld a,d
	call axis_pixel
	ld h,b
	ret
; 6DEFh. One position byte becomes a pixel in B, 0 through 17.
; Bits 7-5 are the metatile, and each metatile is 3 pixels.
; The low 5 bits pick which pixel: 0-7 the left, 8-23 the center, 24-31 the right.
axis_pixel:
	ld c,a
	rlca
	rlca
	rlca
	and 007h
	ld b,a
	add a,a
	add a,b
	ld b,a
	ld a,c
	and 01fh
	cp 008h
	ret c
	inc b
	cp 018h
	ret c
	inc b
	ret
; 6E05h. Top-left of each of the nine radar cells. The low byte is Y and the
; high byte is X. North is the first row and west is the first column.
; The cells are 19 pixels apart, so an 18-pixel picture leaves the grid line.
radar_origin:
	defw 0c417h, 0d717h, 0ea17h
	defw 0c42ah, 0d72ah, 0ea2ah
	defw 0c43dh, 0d73dh, 0ea3dh
; 6E17h. radar_jam_room set returns with carry clear, and the mine walkers stop.
; Otherwise falls into mine_carry.
mine_gate:
	ld a,(radar_jam_room)
	and a
	ret nz
; 6E1Ch. Carry when the mines belong on the radar: pager 12h, or rec_detector
; set and either gfx_id is 29h or the mine detector is equipped.
mine_carry:
	ld a,(pager_index)
	cp zone_prison_b3
	jr z,mine_carry_yes
	ld a,(rec_detector)
	and a
	ret z
	ld a,(gfx_id)
	cp 029h
	jr z,mine_carry_yes
	ld a,(equipped_item)
	cp equip_detector
	jr z,mine_carry_yes
	or a
	ret
mine_carry_yes:
	scf
	ret
; 6E3Ah. On carry from mine_gate, draws every mine on the hidden page.
; mine_dots_staged makes mine_dot skip the visible page, so the flip can show them.
stage_mines:
	call mine_gate
	ret nc
	ld hl,mine_dots_staged
	ld (hl),001h
	push hl
	call draw_mines
	pop hl
	ld (hl),000h
	ret
; 6E4Bh. dot_clear becomes 1 and every mine slot is drawn, which puts the floor back.
clear_mines:
	ld a,001h
	jr mines_draw_go
; 6E4Fh. dot_clear stays 0. The 30h slots at CC80h are drawn in white.
; mines_show takes this path when the mine detector is equipped.
draw_mines:
	xor a
mines_draw_go:
	ld (dot_clear),a
	ld a,(radar_jam_room)
	and a
	ret nz
	ld hl,mines
	ld b,030h
mines_draw_loop:
	push hl
	push bc
	call mine_dot
	pop bc
	pop hl
	ld a,008h
	call add_hl_a
	djnz mines_draw_loop
	ret
; 6E6Ch. One slot, HL on entry. dot_clear is 1, so the dot is removed.
; mine_goes_off calls this as a mine slot is wiped. mine_gate must carry.
erase_mine:
	ld a,001h
	jr mine_draw_go
; 6E70h. dot_clear is 0, so the dot is drawn.
draw_mine:
	xor a
mine_draw_go:
	ld (dot_clear),a
	call mine_gate
	ret nc
; 6E78h. Byte 0 of the slot is 1 or 4. The cell has to be inside the
; nine screens. White when drawing. Color 0 when dot_clear is set,
; which punches black over a wall until the sweep copies it back.
mine_dot:
	ld a,(hl)
	cp 004h
	jr z,mine_dot_place
	dec a
	ret nz
mine_dot_place:
	inc hl
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld b,(hl)
	ld a,(cell0)
	sub b
	inc a
	cp 003h
	ret nc
	inc hl
	ld c,(hl)
	ld a,(cell1)
	sub c
	inc a
	cp 003h
	ret nc
	push bc
	call pos_radar
	pop bc
	call add_origin
	ld a,(vram_page)
	xor 001h
	ld d,a
	ld a,(dot_clear)
	and a
	ld a,007h
	jr z,mine_dot_color
	xor a
mine_dot_color:
	push af
	call plot_dot
	pop bc
	ld a,(mine_dots_staged)
	and a
	ret nz
	ld a,(phase)
	and a
	ret nz
	ld a,(vram_page)
	ld d,a
	ld a,b
; 6EC3h. D is the page and A is the color. HL is the pixel. One PSET.
plot_dot:
	ld e,000h
	jp pset
; 6EC8h. The nine screens around Snake, on the page that is not vram_page.
; North is up. The center cell is his. A byte at or above the limit is
; left as the EEh fill: no room there. The exterior keeps only the low
; screen ids, so its north row stays blank. The tower exterior keeps
; ids below 3. Every other floor takes a byte below 80h.
radar_rooms:
	call fill_radar
	ld hl,08000h
	ld a,(pager_index)
	sub zone_tower_floor_1
	cp 006h
	jr nc,radar_rooms_go
	ld hl,radar_tower_rooms
	call add_hl_a
	ld a,(hl)
	call radar_room_offset
	ld de,08000h
	add hl,de
radar_rooms_go:
	ld (radar_base),hl
	ld hl,(cell0)
	inc l
	ld a,l
	add a,a
	add a,a
	add a,a
	add a,a
	dec h
	add a,h
	ld hl,zone_map
	call add_hl_a
	ld bc,00303h
	ld e,000h
radar_rooms_row:
	push bc
	push hl
	ld b,c
radar_rooms_room:
	push bc
	push de
	push hl
	ld a,(in_duct)
	and a
	jr nz,radar_rooms_next
	ld a,(car_phase)
	and a
	jr nz,radar_rooms_next
	ld a,(radar_jam_room)
	and a
	jr nz,radar_rooms_next
	ld a,(pager_index)
	and a
	ld c,00ah
	jr z,radar_rooms_test
	cp zone_tower_exterior
	ld c,003h
	jr z,radar_rooms_test
	ld c,080h
radar_rooms_test:
	ld a,(hl)
	cp c
	call c,blit_room
radar_rooms_next:
	pop hl
	pop de
	pop bc
	inc hl
	inc e
	djnz radar_rooms_room
	pop hl
	ld a,l
	sub 010h                        ; next row south
	ld l,a
	pop bc
	djnz radar_rooms_row
	ret
; Screen index where each tower floor's pictures start. Floors 0Bh-10h
; are packed as one run, so a move between them does not pack again.
radar_tower_rooms:
	defb 000h, 009h, 012h, 019h, 01fh, 024h
; 6F41h. The radar interior, 38h by 38h at (C4h, 17h), color EEh.
; That is the wall color, so a missing neighbor has no floor.
fill_radar:
	ld a,(vram_page)
	xor 001h
	ld d,a
	ld a,0eeh
; 6F49h. The same square in color A on page D.
fill_radar_a:
	ld hl,0c417h
	ld bc,03838h
	jp hmmv
; 6F52h. HL = A * 29h, the packed-screen stride.
radar_room_offset:
	ld l,a
	ld h,000h
	ld b,h
	ld c,l
	add hl,hl
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,bc
	add hl,de
	ret
; 6F61h. Screen id in A, radar cell in E. Expand that picture and copy
; the 18 by 18 block onto the cell. A gfx_id room is taken from 8C00h.
blit_room:
	push de
	call radar_room_offset
	ld a,(gfx_id)
	and a
	ld bc,(radar_base)
	jr z,blit_room_from
	ld bc,08c00h
blit_room_from:
	add hl,bc
	call expand_room
	pop de
	ld a,e
	ld hl,radar_origin
	call lookup_word
	ex de,hl
	ld hl,000e0h
	ld a,(vram_page)
	and a
	ld b,010h
	jr z,blit_room_page
	ld b,000h
blit_room_page:
	ld a,b
	ld bc,01212h
	jp lmmm
; 6F93h. Map the RAM of ram_slot into page 2 and expand the picture at HL.
; 18 rows of 18 pixels land at VRAM 7000h, which is (0, E0h) on page 0.
expand_room:
	push hl
	ld a,(ram_slot)
	ld h,080h
	call ENASLT
	di
	pop hl
	ld bc,02c0eh
	call expand_bits
	ld a,(boot_slots)
	call WSLREG
	ei
	ld hl,0ea00h
	ld de,07000h
	ld b,012h
expand_room_row:
	push bc
	xor a
	ld bc,00009h
	call vram_write
	ld a,080h
	call add_de_a
	pop bc
	djnz expand_room_row
	ret
; 6FC4h. B bytes of 1bpp at HL become 4bpp at EA00h.
; A set bit is nibble C, the wall. A clear bit is 0Fh, the floor.
expand_bits:
	ld de,0ea00h
expand_bits_byte:
	push bc
	push hl
	ex de,hl
	ld a,(de)
	ld d,a
	ld b,004h
expand_bits_pair:
	ld a,c
	rl d
	jr c,expand_bits_put
	ld a,00fh
expand_bits_put:
	rld
	ld a,c
	rl d
	jr c,expand_bits_put_2
	ld a,00fh
expand_bits_put_2:
	rld
	inc hl
	djnz expand_bits_pair
	ex de,hl
	pop hl
	inc hl
	pop bc
	djnz expand_bits_byte
	ret
; 6FEAh. The alert corners. blink_wait counts down, then blink_phase
; steps through 0..3 and the two brackets are painted again.
; blink_phase 0 paints the northwest pair and blink_phase 2 paints
; the southeast pair. Phase 1 uses CCh. Any other phase uses AAh.
; A blink that does not match that bracket uses FFh.
blink_corners:
	ld hl,blink_wait
	dec (hl)
	ret nz
	dec hl
	ld a,(hl)
	inc a
	and 003h
	ld (hl),a
	rra
	ld a,008h
	jr nc,blink_corners_wait
	ld a,004h
blink_corners_wait:
	inc hl
	ld (hl),a
; 6FFEh. Paint the bracket corners for blink_phase.
paint_corners:
	ld hl,corner_nw
	ld a,(blink_phase)
	and a
	ld c,0ffh
	jr nz,paint_corners_go
	ld a,(phase)
	ld c,0cch
	dec a
	jr z,paint_corners_go
	ld c,0aah
paint_corners_go:
	call paint_pair
	ld hl,corner_se
	ld a,(blink_phase)
	cp 002h
	ld c,0ffh
	jr nz,paint_pair
	ld a,(phase)
	ld c,0cch
	dec a
	jr z,paint_pair
	ld c,0aah
; 702Ch. Two rectangles at HL, color C, on vram_page.
; Each record is X, Y, width, height.
paint_pair:
	ld a,c
	ld b,002h
paint_pair_loop:
	push af
	push bc
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	push hl
	ex de,hl
	ex af,af'
	ld a,(vram_page)
	ld d,a
	ex af,af'
	call hmmv
	pop hl
	pop bc
	pop af
	djnz paint_pair_loop
	ret
; Northwest bracket, then the southeast one. Each is two rectangles.
corner_nw:
	defb 0c4h, 017h, 018h, 006h, 0c4h, 01dh, 006h, 012h
corner_se:
	defb 0e4h, 049h, 018h, 006h, 0f6h, 037h, 006h, 012h
; 705Ah. Snake's dot. State 11h returns. in_truck keeps the saved point,
; which is where he stood outside the truck. Otherwise pos_y and pos_x
; are stored. The dot is red, only while bit 2 of tick is set, and
; edge_id leaves it off. dot_clear copies 2 by 1 back from the other page.
plot_snake:
	ld a,(player_state)
	cp act_slide
	ret z
	ld a,(in_truck)
	and a
	jr nz,plot_snake_go
	ld a,(pos_y)
	ld (radar_y),a
	ld a,(pos_x)
	ld (radar_x),a
plot_snake_go:
	ld de,(radar_y)
	call pos_radar
	ld de,0d72ah                    ; center cell of radar_origin
	add hl,de
	ld a,(dot_clear)
	and a
	jr nz,radar_dot_clear
	ld a,(vram_page)
	ld d,a
	ld a,(tick)
	and 004h
	ret z
	ld a,(edge_id)
	and a
	ret nz
	ld e,00ah                       ; red, palette 0Ah
	ld a,e
	ld e,000h
	jp pset
radar_dot_clear:
	ld bc,00201h
	jp radar_restore
; 70A0h. The CE00h actors inside the nine screens. Fast pigeons, kind 18h,
; and naval mines are not dots. kind_guard_4f02 is not a dot while natasha_away is set. in_truck cuts the walk from 24 slots to 20.
; On the zone map place must be 0. In a gfx_id room it must be 1,
; and kind_guard_4f08 is left out of those rooms, except gfx_id 18h.
plot_near:
	ld ix,actors
	ld a,(in_truck)
	and a
	ld b,018h
	jr z,plot_near_loop
	ld b,014h
plot_near_loop:
	ld a,(ix+actor.kind)
	ld c,a
	and a
	jr z,plot_near_next
	cp kind_pigeon_shadow
	jr z,plot_near_next
	cp kind_trash_bag
	jr z,plot_near_next
	cp kind_naval_mine
	jr z,plot_near_next
	cp kind_guard_4f02
	jr nz,plot_near_place
	ld a,(natasha_away)
	and a
	jr nz,plot_near_next
plot_near_place:
	ld a,(gfx_id)
	ld d,a
	and a
	ld a,(ix+guard.place)
	jr z,plot_near_cell
	dec a
	jr nz,plot_near_next
	ld e,a
	ld a,(ix+actor.kind)
	cp kind_guard_4f08
	ld a,e
	jr nz,plot_near_cell
	ld a,d
	cp 018h                        ; 18h falls through with A still set
	jr nz,plot_near_next
plot_near_cell:
	and a
	jr nz,plot_near_next
	ld a,(cell0)
	sub (ix+actor.cell0)
	inc a
	cp 003h
	jr nc,plot_near_next
	ld a,(cell1)
	sub (ix+actor.cell1)
	inc a
	cp 003h
	exx
	call c,plot_one
	exx
plot_near_next:
	ld de,00040h
	add ix,de
	djnz plot_near_loop
	ret
; 710Ah. dot_clear becomes 1, then the actor at IX is drawn, which
; copies the floor back over the dot. codec_speaker_mark takes this when codec_sending drops.
restore_actor:
	ld a,001h
	ld (dot_clear),a
; 710Fh. One actor. H and L come back as the radar pixel.
; A slot at or above bosses is shifted: boss_heli in state 3 or more
; loses one metatile on both axes, and a pixel past the first room
; is pulled back by 19h so it stays inside the nine cells.
; On a D800 slot, boss_black_color below state 3 is red.
; boss_red_blaster at state 9 or above is not drawn, and every lower
; state is white. kind_camera blinks with bit 2 of tick.
; Anything else is white. A pixel whose Y lands below 16h is left off.
; dot_clear copies 2 by 1 back from the other page.
plot_one:
	ld d,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	push hl
	push de
	push ix
	pop hl
	ld de,bosses
	call DCOMPR
	pop de
	pop hl
	ld c,000h
	jr c,plot_one_pixel
	ld c,001h
	ld a,(ix+actor.state)
	cp 020h
	ret nc
	ld a,(ix+actor.kind)
	cp boss_heli
	jr nz,plot_one_pixel
	ld a,(ix+actor.state)
	cp 003h
	jr c,plot_one_pixel
	ld a,d
	sub 020h
	ld d,a
	ld a,e
	sub 020h
	ld e,a
plot_one_pixel:
	push bc
	call pos_radar
	pop bc
	ld a,c
	and a
	jr z,plot_one_cell
	ld a,h
	cp 012h
	jr c,plot_one_y
	sub 019h
	ld h,a
plot_one_y:
	ld a,l
	cp 012h
	jr c,plot_one_cell
	sub 019h
	ld l,a
plot_one_cell:
	push bc
	call actor_radar_cell
	pop bc
	ld a,l
	cp 016h
	ret c
	ld a,(dot_clear)
	and a
	jp nz,radar_dot_clear
	ld a,(vram_page)
	ld b,a
	ld a,c
	and a
	jr z,plot_one_camera
	ld a,(ix+actor.state)
	ld c,a
	ld a,(ix+actor.kind)
	cp boss_black_color
	jr z,plot_one_red
	cp boss_red_blaster
	jr nz,plot_one_camera
	ld a,c
	cp 009h
	ret nc
	jr nz,plot_one_camera
plot_one_red:
	ld a,c
	cp 003h
	jr nc,plot_one_camera
	ld d,b
	ld a,00ah                       ; red, the same dot as Snake
	jp plot_color
plot_one_camera:
	ld a,(ix+actor.kind)
	cp kind_camera
	jr nz,plot_one_white
	ld a,(tick)
	and 004h                       ; the camera sprite is drawn on this bit
	ret z
plot_one_white:
	ld a,b
	jp plot_white
; 71A6h. The actor's cell, then the radar cell that cell falls in.
actor_radar_cell:
	ld b,(ix+actor.cell0)
	ld c,(ix+actor.cell1)
; 71ACh. Add the origin of whichever of the nine cells this one is.
; North and west come out low, so the first word is the northwest cell.
add_origin:
	ld a,(cell0)
	cp b
	ld b,000h
	jr c,add_origin_column
	ld b,003h
	jr z,add_origin_column
	ld b,006h
add_origin_column:
	inc b
	inc b
	ld a,(cell1)
	cp c
	jr c,add_origin_go
	ex af,af'
	dec b
	ex af,af'
	jr z,add_origin_go
	dec b
add_origin_go:
	ex de,hl
	ld a,b
	ld hl,radar_origin
	call lookup_word
	ld a,h
	add a,d
	ld h,a
	ld a,l
	add a,e
	ld l,a
	ret
; 71D7h. The bosses bosses inside the nine screens. A gfx_id room
; has the one slot at bosses+060h. The map walks the first three.
plot_bosses:
	ld a,(gfx_id)
	and a
	ld ix,bosses
	ld b,003h
	jr z,boss_plot_loop
	ld ix,bosses+060h
	ld b,001h
boss_plot_loop:
	push bc
	call boss_dot
	ld bc,00020h
	add ix,bc
	pop bc
	djnz boss_plot_loop
	ret
; 71F6h. One boss, if its cell is inside the nine screens.
; boss_night_sight is skipped while dbg_unseen is clear. boss_predator
; is skipped while predator.unseen is set. boss_heli in an early state, and
; boss_metal_gear, are a block of strokes instead of one pixel.
boss_dot:
	ld a,(ix+actor.kind)
	and a
	ret z
	ld a,(dbg_unseen)
	and a
	jr nz,boss_dot_seen
	ld a,(ix+actor.kind)
	cp boss_night_sight
	ret z
boss_dot_seen:
	ld a,(ix+actor.kind)
	cp boss_predator
	jr nz,boss_dot_cell
	ld a,(ix+predator.unseen)
	and a
	ret nz
boss_dot_cell:
	ld a,(cell0)
	sub (ix+actor.cell0)
	inc a
	cp 003h
	ret nc
	ld a,(cell1)
	sub (ix+actor.cell1)
	inc a
	cp 003h
	ret nc
	ld a,(ix+actor.kind)
	cp boss_metal_gear
	jr z,boss_dot_metal_gear
	cp boss_heli
	jp nz,plot_one
	ld a,(ix+actor.state)
	cp 004h
	jp nc,plot_one
	ld de,05000h
	jr boss_dot_big
boss_dot_metal_gear:
	ld a,(ix+actor.pos_x)
	sub 010h
	ld d,a
	ld a,(ix+actor.pos_y)
	sub 030h
	ld e,a
boss_dot_big:
	call pos_radar
	call actor_radar_cell
	ld a,(dot_clear)
	and a
	jp nz,boss_dot_clear
	ld bc,00307h
boss_dot_line:
	push hl
	push bc
	ld b,005h
	ld a,(vram_page)
	call line_y
	pop bc
	pop hl
	inc h
	djnz boss_dot_line
	ret
boss_dot_clear:
	ld bc,00405h
	jp radar_restore
; 7272h. A white dot at a fixed pixel in the east cell. cell1 must be 7.
; Room 26h, unless story_holly_free or story_holly_rescued is set. Room 2Ah, unless story_petro_met is set.
plot_fixed:
	ld a,(cell1)
	cp 007h
	ret nz
	ld a,(gfx_id)
	cp 02ah
	jr z,plot_fixed_petro
	cp 026h
	ret nz
	ld a,(story_flags+(story_holly_free>>3))
	ld b,a
	and 080h>>(story_holly_free&7)
	ret nz
	ld a,b
	and 020h
	ret nz
	ld hl,0f334h
plot_fixed_go:
	ld a,(vram_page)
	jp plot_white
plot_fixed_petro:
	ld a,(story_flags+(story_petro_met>>3))
	and 080h>>(story_petro_met&7)
	ret nz
	ld hl,0ec34h
	jr plot_fixed_go
; 72A1h. The rooms of Zanzibar 1F and 4F that are full of figures: the radar shows the
; figures as if they were guards, in white. Not in a room or the elevator. The zone and
; the cell pick a list of nine: what each of the nine screens on the radar gets.
radar_figures:
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(car_phase)
	and a
	ret nz
	ld bc,(cell0)
	ld a,(pager_index)
	cp zone_zanzibar_4f
	jr z,radar_figures_4f
	dec a
	ret nz
	ld a,b
	sub 008h
	ld b,a
	cp 002h
	ret nc
	ld a,c
	dec a
	ld c,a
	cp 004h
	ret nc
	ld a,c
	ld hl,bank_38.radar_figures_1f_b
	dec a
	jr z,radar_figures_go
	ld hl,bank_38.radar_figures_1f_c
	dec a
	jr z,radar_figures_go
	ld hl,bank_38.radar_figures_1f_d
	dec a
	jr z,radar_figures_go
	ld hl,bank_38.radar_figures_1f_a
	jr radar_figures_go
radar_figures_4f:
	ld a,c
	dec a
	ld c,a
	cp 003h
	ret nc
	ld a,b
	sub 005h
	ld b,a
	cp 003h
	ret nc
	ld a,c
	ld hl,bank_38.radar_figures_4f_b
	cp 001h
	jr z,radar_figures_go
	ld hl,bank_38.radar_figures_4f_c
	jr nc,radar_figures_go
	ld hl,bank_38.radar_figures_4f_a
radar_figures_go:
	ld a,b
	call add_hl_a
	ld b,003h
	ld d,000h
radar_figures_row:
	ld c,003h
radar_figures_col:
	ld a,(hl)
	and a
	jr z,radar_figures_next
	push hl
	push de
	push bc
	call radar_figures_put
	pop bc
	pop de
	pop hl
radar_figures_next:
	inc hl
	inc d
	dec c
	jr nz,radar_figures_col
	inc hl
	inc hl
	djnz radar_figures_row
	ret
; 731Bh. One of them, at radar cell D: a ready picture of 18 by 14, or on 4F, for a 3,
; the mannequins of screen 06h as dots (mannequins_draw).
radar_figures_put:
	ld a,(pager_index)
	dec a
	jr z,radar_figures_put_1f
	ld a,(hl)
	dec a
	ld hl,bank_38.radar_picture_4f_1
	jr z,radar_figures_put_go
	dec a
	ld hl,bank_38.radar_picture_4f_2
	jr nz,mannequins_draw
	jr radar_figures_put_go
radar_figures_put_1f:
	ld a,(hl)
	dec a
	ld hl,bank_38.radar_picture_1f_1
	jr z,radar_figures_put_go
	ld hl,bank_38.radar_picture_1f_2
radar_figures_put_go:
	push de
	call radar_picture_send
	pop de
	ld a,d
	ex de,hl
	ld hl,radar_origin
	call lookup_word
	ex de,hl
	inc e
	inc e
	inc e
	ld a,(vram_page)
	ld b,a
	ld a,(page_span)
	and a
	push de
	ld a,b
	push af
	call z,radar_figures_blit
	pop af
	pop de
	xor 001h
; 735Dh. Puts the picture on page A. Not while the binoculars are used.
radar_figures_blit:
	ex af,af'
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	ex af,af'
	rlca
	rlca
	rlca
	rlca
	ld hl,000e0h
	ld bc,0120eh
	jp lmmm
; 7372h. Sends the 18 by 14 picture at HL, 9 bytes a row, to (0, E0h).
radar_picture_send:
	ld de,07000h
	ld b,00eh
radar_picture_row:
	push bc
	ld bc,00009h
	xor a
	call vram_write
	ex de,hl
	ld bc,00080h
	add hl,bc
	ex de,hl
	pop bc
	djnz radar_picture_row
	ret
; 7389h. The mannequins of Zanzibar 4F screen 06h: sixteen places, less the three where
; the live guards stand (dummy_trio). Each gets its dot on the radar at cell D, and on
; the screen itself its picture and a wall. page_span of 0 puts the dots on both pages.
mannequins_draw:
	ld a,d
	ld (scratch),a
	call dummy_trio_rec
	ld c,(hl)
	inc hl
	inc hl
	ld d,(hl)
	inc hl
	inc hl
	ld e,(hl)
	ld a,(screen_id)
	cp 006h
	jr z,mannequins_draw_go
	ld c,0ffh
	ld d,c
	ld e,c
mannequins_draw_go:
	ld hl,bank_38.mannequin_places
	ld b,010h
mannequins_draw_loop:
	push bc
	push de
	push hl
	ld a,b
	sub 010h
	neg
	cp c
	jr z,mannequins_draw_next
	cp d
	jr z,mannequins_draw_next
	cp e
	jr z,mannequins_draw_next
	ld e,(hl)
	inc hl
	ld d,(hl)
	push de
	call pos_radar
	ex de,hl
	ld a,(scratch)
	ld hl,radar_origin
	call lookup_word
	add hl,de
	ld a,(vram_page)
	ld b,a
	ld a,(page_span)
	and a
	push hl
	ld a,b
	push af
	call z,mannequin_dot
	pop af
	pop hl
	xor 001h
	call mannequin_dot
	pop de
	ld a,d
	sub 008h
	ld d,a
	ld a,e
	sub 01fh
	ld e,a
	push de
	call mannequin_picture
	pop hl
	call mannequin_wall
mannequins_draw_next:
	pop hl
	pop de
	pop bc
	inc hl
	inc hl
	djnz mannequins_draw_loop
	ret
; 73F8h. A white dot at HL on page A. Not while the binoculars are used.
mannequin_dot:
	ld d,a
	ld a,(equipped_item)
	cp equip_binoculars
	ld a,d
	ret z
	jp plot_white
; 7403h. On screen 06h only. One of the two pictures, at random.
mannequin_picture:
	ld a,(screen_id)
	cp 006h
	ret nz
	ld hl,00200h
	ld (idx0),hl
	call rand_byte
	rra
	ld hl,bank_38.mannequin_4f_a
	jr c,figure_blit
	ld hl,bank_38.mannequin_4f_b
; 741Bh. Draws a figure 2 tiles wide and 4 high from the list at HL.
figure_blit:
	ld bc,00204h
; Draws B by C tiles of 8 by 8 from the list at HL, at DE.
tiles_blit:
	push bc
	push de
tiles_blit_loop:
	ld a,(hl)
	call lmmm8_other
	inc hl
	ld a,d
	add a,008h
	ld d,a
	djnz tiles_blit_loop
	pop de
	pop bc
	ld a,e
	add a,008h
	ld e,a
	dec c
	jr nz,tiles_blit
	ret
; Two lists for Pettrovich's room, prison B1 screen 5: a piece of the room 2 by 4, and
; Pettrovich on the floor, 4 by 2.
prison_b1_tiles:
	defb 005h, 006h, 001h, 002h, 007h, 008h, 003h, 004h
	defb 009h, 00ah, 00dh, 00eh, 00fh, 00bh, 010h, 00ch
; 7445h. The wall under a mannequin, on screen 06h only. Not while the binoculars are
; used.
mannequin_wall:
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	ld a,(screen_id)
	cp 006h
	ret nz
; 7451h. A figure is solid: three rows of two cells of 80h in the walk map, from its top
; left. A cell of 80h is blocked by lim0 there.
figure_wall:
	call map_addr
	ld bc,00380h
figure_wall_loop:
	ld (hl),c
	inc hl
	ld (hl),c
	ld a,017h
	call add_hl_a
	djnz figure_wall_loop
	ret
; 7462h. The figures that stand in rooms and are not in the map: 4F screen 06h, and 1F
; screens 08h and 0Dh.
figures_draw:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	jr z,figures_draw_4f
	dec a
	ret nz
; 746Bh. Only those of 1F.
figures_draw_1f:
	ld a,(pager_index)
	dec a
	ret nz
	ld a,(gfx_id)
	and a
	ret nz
	ld hl,00706h
	ld (idx0),hl
	ld a,(screen_id)
	cp 008h
	jr z,figures_draw_08
	cp 00dh
	ret nz
; Screen 0Dh. Five figures. C+1 is how many leading ones use figure_1f_b.
	ld hl,bank_38.figure_places_0d
	ld bc,00501h
	jr figures_draw_loop
; Screen 08h. Ten figures, five with figure_1f_b and then five with figure_1f_a.
figures_draw_08:
	ld hl,bank_38.figure_places_08
	ld bc,00a04h
; B counts the figures. C counts down, and the picture changes once it wraps.
figures_draw_loop:
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	push bc
	push hl
	push de
	ld a,c
	rla
	ld hl,bank_38.figure_1f_a
	jr c,figures_draw_one
	ld hl,bank_38.figure_1f_b
figures_draw_one:
	call figure_blit
	pop hl
	call figure_wall
	pop hl
	pop bc
	dec c
	djnz figures_draw_loop
	ret
figures_draw_4f:
	ld a,(screen_id)
	cp 006h
	ret nz
	ld d,004h
	jp mannequins_draw
; 74BCh. The mark or speech box over somebody's head. A new one is drawn, one that has
; been up long enough goes.
box_tick:
	ld hl,mark_box_rec
	ld a,(hl)
	and a
	ret z
	and 040h
	jr z,box_open_up
	ld a,(hl)
	inc hl
	dec (hl)
	dec hl
	ret nz
; 74CBh. Takes the box away and puts the screen under it back, if Snake is still on that
; screen.
box_close:
	ex af,af'
	xor a
	ld (box_on),a
	ld (hl),a
	inc hl
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld bc,(cell0)
	ld a,c
	cp (hl)
	ret nz
	inc hl
	ld a,b
	cp (hl)
	ret nz
	ex af,af'
	ld b,a
	and 03fh
	dec a
	ld a,b
	jp nz,box_close_speech
	ld hl,0c080h
	ld bc,01010h
	jp hmmm_from_other
box_open_up:
	set 6,(hl)
	ld a,(hl)
	ld b,a
	inc hl
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	and 03fh
	dec a
	jr nz,box_draw_speech
	push de
	ex de,hl
	ld de,0c080h
	ld bc,01010h
	push bc
	call hmmm_to_other
	pop bc
	pop de
	ld hl,008b0h
	ld a,(vram_page)
	rrca
	rrca
	rrca
	rrca
	or 0c8h
	jp lmmm
box_draw_speech:
	push de
	push bc
	ex de,hl
	ld de,000e0h
	ld bc,05a10h
	ld a,(vram_page)
	push hl
	call hmmm
	pop hl
	pop af
	rla
	ld b,058h
	jr c,box_draw_frame
	ld b,038h
box_draw_frame:
	ld c,00ch
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	push bc
	call hmmv
	pop de
	pop hl
	ld c,007h
	ld a,(vram_page)
	call rect
	ld a,(mark_box_rec)
	and 03fh
	sub 002h
	ld b,a
	add a,a
	add a,b
	ld hl,speech_lines
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	ex de,hl
	pop de
	add a,d
	ld d,a
	ld a,e
	add a,002h
	ld e,a
box_draw_letter:
	ld a,(hl)
	ld c,a
	inc c
	ret z
	call tile_blit
	ld a,d
	add a,008h
	ld d,a
	jr box_draw_letter
box_close_speech:
	rla
	ld b,05ah
	jr c,box_close_size
	ld b,03ah
box_close_size:
	ld hl,000e0h
	ld c,00ch
	ld a,(vram_page)
	rlca
	rlca
	jp hmmm
; 758Dh. The mark over IX, for 10h frames: he has noticed something. A box already up is
; closed first.
box_mark:
	ld hl,mark_box_rec
	ld a,(hl)
	and a
	push hl
	call nz,box_close
	pop hl
	ld a,001h
	ld (box_on),a
	ld (hl),a
	inc hl
	ld (hl),010h
	inc hl
	ld a,(ix+actor.pos_y)
	sub 028h
	jr nc,box_mark_y
	xor a
box_mark_y:
	ld (hl),a
	ld e,a
	inc hl
	ld a,(ix+actor.pos_x)
	cp 080h
	ld c,004h
	jr c,box_mark_x
	ld c,0ech
box_mark_x:
	add a,c
	ld (hl),a
	ld d,a
	inc hl
	ld bc,(cell0)
	ld (hl),c
	inc hl
	ld (hl),b
	ret
; 75C3h. Speech line B over IX for C frames. Bit 7 of B is a wide box. Line 8, Snake's
; sneeze, takes the place in DE. Nothing if a box is up.
box_say:
	ld hl,mark_box_rec
	ld a,(hl)
	and a
	ret nz
	ld (hl),b
	inc hl
	ld (hl),c
	inc hl
	ld a,b
	cp 008h
	jr z,box_say_at
	ld e,(ix+actor.pos_y)
	ld d,(ix+actor.pos_x)
box_say_at:
	ld a,e
	sub 030h
	jr nc,box_say_y
	xor a
box_say_y:
	ld e,a
	ld (hl),e
	inc hl
	ld a,b
	rla
	ld c,02ch
	jr c,box_say_x
	ld c,01ch
box_say_x:
	ld a,d
	and 0feh
	sub c
	ld d,000h
	jr c,box_say_put
	ld d,068h
	cp d
	jr nc,box_say_put
	ld d,a
box_say_put:
	ld (hl),d
	inc hl
	ld bc,(cell0)
	ld (hl),c
	inc hl
	ld (hl),b
	ret
; What a guard, Snake or a boss says over his head (say_line), from line 2: the text and
; its X in the box.
speech_lines:
	defw line_not_here
	defb 004h
	defw line_a_mouse
	defb 00ch
	defw line_what_sound
	defb 00ch
	defw line_whats_this
	defb 00ch
	defw line_nothing_wrong
	defb 004h
	defw line_attention
	defb 008h
	defw line_achoo
	defb 006h
	defw line_cant_breathe
	defb 00ch
	defw line_snake
	defb 004h
	defw line_so_late
	defb 00ch
	defw line_not_yet
	defb 004h
	defw line_snake_last
	defb 004h
line_not_here:
	text "ここにはいないようだ"
	defb end_delay
line_a_mouse:
	text "なんだ"
	defb 0f0h
	text "ねずみか"
	defb end_delay
line_what_sound:
	text "なんの"
	defb 0f0h
	text "おとだ！"
	defb end_delay
line_whats_this:
	text "なんだ？"
	defb end_delay
line_nothing_wrong:
	text "いじょうなし"
	defb end_delay
line_attention:
	text "きおつけ"
	defb end_delay
line_achoo:
	text "はっくしょん"
	defb end_delay
line_cant_breathe:
	text "くるしい！"
	defb end_delay
line_so_late:
	text "もうこんな時間か"
	defb end_delay
line_snake:
	text "スネーク！！"
	defb end_delay
line_not_yet:
	text "まだだ。。まだだ。。"
	defb end_delay
line_snake_last:
	text "スネーク。。ス。ネ。"
	defb end_delay
; 7688h. Snake's four sprites: their places and colors, by op_id. The shapes are loaded
; by snake_shape. In the water only a part of him shows.
snake_put:
	ld a,(seq_id)
	cp 004h
	ret z
	ld a,(player_state)
	cp act_away
	ret z
	call dive_put
	ld a,(tile_kind)
	cp 002h
	ret nc
snake_put_go:
	xor a
	ld (pose_dy),a
	call page_a000_3f
	call snake_put_picture
	call gear_fire_put
	call snake_colors_put
	call snake_blink
	call swamp_lower
	call wade_put
	call jungle_hide
	call snake_lower
	call jolt_draw
	call snake_hide_part
	jp after_123_6000_0c
; 76C5h. By op_id, the picture of Snake: 0 walking, 1 with a weapon, 2 crawling, 3 a
; punch, 4 crouched, 5 and 6 the turn of 0 and 1, 7 the turn of 2, 8 a throw, 9 smoking,
; 0Ah the bucket, 0Bh the cardboard box, 0Ch the turn in the bucket, 0Dh nothing, 0Eh
; the landing. Each was looked at in openMSX.
snake_put_picture:
	ld a,(op_id)
	call dispatch_a
snake_puts:
	defw snake_put_walk, snake_put_walk, snake_put_crawl, snake_put_punch, snake_put_crouch, snake_put_turn, snake_put_turn, snake_put_crawl_turn
	defw snake_put_throw, snake_put_smoke, snake_put_bucket, snake_put_box, snake_put_bucket_turn, snake_put_none, snake_put_landing
; 76E9h. The shapes of the same sprites. Line F0h of page 1 is Snake's place in the
; pattern table. A line of the pictures on page 3 is four sprites, half a line two.
snake_shape:
	ld a,(player_state)
	cp act_away
	ret z
	call dive_shape
	ld a,(tile_kind)
	cp 002h
	ret nc
	call page_a000_3f
	call snake_shape_picture
	call wade_shape
	jp after_123_6000_0c
; 7704h. Dispatches op_id through the 15 words at snake_shapes.
snake_shape_picture:
	ld a,(op_id)
	call dispatch_a
snake_shapes:
	defw snake_shape_walk, snake_shape_armed, snake_shape_crawl, snake_shape_punch, snake_shape_crouch, snake_shape_turn, snake_shape_turn_armed, snake_shape_crawl_turn
	defw snake_shape_throw, snake_shape_smoke, snake_shape_bucket, snake_shape_box, snake_shape_bucket_turn, snake_shape_none, snake_shape_landing
; 7728h. 0 and 1: walking, by dir and step_frame.
snake_put_walk:
	call snake_sprites
	jp snake_colors_walk
; 772Eh. Lines D0h to DBh.
snake_shape_walk:
	ld l,0d0h
	call snake_shape_way
; 7733h. Copies line L of page 3 to F0h. In the water only its first half, his upper
; body.
snake_shape_line:
	ld h,000h
	ld a,(tile_kind)
	or a
	jr nz,snake_shape_half
	ld de,001f0h
	ld a,007h
	jp ymmm
snake_shape_half:
	ld de,000f0h
snake_shape_half_at:
	ld bc,08001h
	ld a,007h
	jp hmmm
; 774Eh. Adds the picture for dir and step_frame to L, three for each dir.
snake_shape_way:
	ld a,(dir)
	dec a
	ld b,a
	add a,a
	add a,b
	add a,l
	ld l,a
	ld a,(step_frame)
	add a,l
	ld l,a
	ret
; 775Dh. The four sprites: two at 20h above his Y and 8 left of his X, and two 10h below
; them. In the water only the upper two.
snake_sprites:
	ld a,(pos_y)
	sub 020h
	ld e,a
snake_sprites_y:
	ld a,(pos_x)
	sub 008h
	jr nc,snake_sprites_x
	xor a
snake_sprites_x:
	ld d,a
	call snake_recoil
	ld hl,sprite_attr
	ld c,000h
	call put_sprite
	call put_sprite_next
	ld a,(tile_kind)
	or a
	ret nz
	ld a,e
	add a,010h
	ld e,a
	call put_sprite_next
	jp put_sprite_next
; 7789h. He is pushed back by a pixel while he fires the handgun, the submachine gun, a
; Stinger or a remote missile.
snake_recoil:
	ld a,(weapon_used)
	or a
	ret z
	ld a,(player_state)
	dec a
	ret nz
	ld a,(equipped_weapon)
	cp 003h
	jr c,snake_recoil_go
	cp 005h
	jr z,snake_recoil_go
	cp 006h
	ret nz
snake_recoil_go:
	ld a,(dir)
	dec a
	call dispatch_a
	defw snake_recoil_down, snake_recoil_up, snake_recoil_right, snake_recoil_left
; 77B0h. Adds 1 to the pos_y axis of the sprite.
snake_recoil_down:
	inc e
	ret
; 77B2h. Subtracts 1 from the pos_y axis of the sprite.
snake_recoil_up:
	dec e
	ret
; 77B4h. Adds 1 to the pos_x axis of the sprite.
snake_recoil_right:
	inc d
	ret
; 77B6h. Subtracts 1 from the pos_x axis of the sprite.
snake_recoil_left:
	dec d
	ret
; 77B8h. The colors for op_id, dir and step_frame.
snake_colors_walk:
	ld a,(op_id)
	ld hl,bank_3e_3f.snake_ids_walking
	call lookup_word
; 77C1h. Indexes HL by dir and step_frame.
snake_colors_way:
	ld a,(dir)
snake_colors_way_go:
	dec a
	call snake_ids_way
	jr snake_colors_load
; 77CAh. Adds A times 6 and step_frame times 2 to HL.
snake_ids_way:
	add a,a
	ld b,a
	add a,a
	add a,b
	ld b,a
	ld a,(step_frame)
	add a,a
	add a,b
	jp add_hl_a
; 77D7h. Two color streams, by the two bytes at HL. Both from snake_colors_b.
snake_colors_landing:
	ld de,unpack_buf
	push hl
	push de
	ld a,(hl)
	ld hl,bank_3e_3f.snake_colors_b
	jr snake_colors_load_go
; 77E2h. Two color streams, by the two bytes at HL: the first from snake_colors_a for
; the first two sprites, the second from snake_colors_b for the others.
snake_colors_load:
	ld de,unpack_buf
	push hl
	push de
	ld a,(hl)
	ld hl,bank_3e_3f.snake_colors_a
snake_colors_load_go:
	call lookup_word
	ex de,hl
	call unpack
	pop de
	pop hl
	inc hl
	ld a,(hl)
	ld hl,bank_3e_3f.snake_colors_b
	call lookup_word
	ld a,020h
	call add_de_a
	ex de,hl
	jp unpack
; 7805h. Lines DCh to E7h.
snake_shape_armed:
	ld l,0dch
	call snake_shape_way
	jp snake_shape_line
; 780Dh. 2. While hold is set he is not down yet: crouched.
snake_put_crawl:
	ld a,(hold)
	or a
	jp nz,snake_put_crouch
	call snake_sprites_crawl
	jp snake_colors_walk
; 781Ah. Lines E8h to F3h, or crouched.
snake_shape_crawl:
	ld a,(hold)
	or a
	jp nz,snake_shape_crouch
	ld l,0e8h
	call snake_shape_way
	jp snake_shape_line
; 7829h. Left and right the four sprites lie side by side, 10h above his Y. Up and down
; they are as when he stands.
snake_sprites_crawl:
	ld a,(hold)
	or a
	jr nz,snake_sprites_crouch
	ld a,(dir)
	cp 003h
	jp c,snake_sprites
	jr snake_sprites_crawl_side
snake_sprites_crouch:
	ld a,(pose_id)
	cp 003h
	jr nc,snake_sprites_crouch_side
	ld a,(pos_y)
	sub 018h
	ld e,a
	jp snake_sprites_y
snake_sprites_crouch_side:
	ld a,(pos_y)
	sub 018h
	ld e,a
	jr snake_sprites_side
snake_sprites_crawl_side:
	ld a,(pos_y)
	sub 010h
	ld e,a
snake_sprites_side:
	ld a,(pos_x)
	sub 010h
	ld d,a
	ld hl,sprite_attr
	ld c,000h
	push de
	ld a,d
	cp 0f0h
	jr c,snake_sprites_side_go
	ld e,0e0h
snake_sprites_side_go:
	call put_sprite
	call put_sprite_next
	pop de
	ld a,d
	add a,010h
	ld d,a
	call put_sprite_next
	jp put_sprite_next
; 787Bh. 3. The poses 9 to 0Ch, by dir.
snake_put_punch:
	call snake_sprites
	jp snake_colors_punch
; 7881h. The line of pose_line.
snake_shape_punch:
	call pose_line
	jp snake_shape_line
; 7887h. The line of the crouched and punching poses: F4h up for 5 to 0Ch, CCh up for
; 0Dh to 10h.
pose_line:
	ld a,(pose_id)
	cp 00dh
	jr nc,pose_line_kneel
	sub 005h
	add a,0f4h
	ld l,a
	ret
pose_line_kneel:
	sub 00dh
	add a,0cch
	ld l,a
	ret
snake_colors_punch:
	ld a,(pose_id)
	call snake_ids_of_punch
	jp snake_colors_load
; 78A3h. Two bytes for each pose from 9.
snake_ids_of_punch:
	ld hl,bank_3e_3f.snake_ids_punch
	sub 009h
	add a,a
	jp add_hl_a
; 78ACh. 4. Crouched: the poses 5 to 8 by dir. The poses 0Dh to 10h are kneeling.
snake_put_crouch:
	call snake_sprites
	jp snake_colors_crouch
; 78B2h. The line of pose_line.
snake_shape_crouch:
	call pose_line
	jp snake_shape_line
snake_colors_crouch:
	ld a,(pose_id)
	ld hl,bank_3e_3f.snake_ids_crouch
	cp 00dh
	jr c,snake_colors_crouch_go
	sub 00dh
	add a,009h
snake_colors_crouch_go:
	sub 005h
	add a,a
	call add_hl_a
	jp snake_colors_load
; 78CFh. 5 and 6. The short turn between two dirs. pose_id is 1 to 4.
snake_put_turn:
	call snake_sprites
	jp snake_colors_turn
; 78D5h. Lines D1h, D4h, D7h and DAh.
snake_shape_turn:
	ld hl,turn_lines
	call turn_line
	jp snake_shape_line
; 78DEh. Returns the byte at HL plus pose_id minus 1 in L.
turn_line:
	ld a,(pose_id)
	dec a
	call add_hl_a
	ld l,(hl)
	ret
turn_lines:
	defb 0d1h, 0d4h, 0d7h, 0dah
snake_colors_turn:
	ld a,(pose_id)
	ld hl,bank_3e_3f.snake_ids_turning
	call turn_ids
	jp snake_colors_load
; 78F7h. Looks up the handler in the table at HL, then adds pose_id minus 1, times 2.
turn_ids:
	ld b,a
	ld a,(player_state)
	call lookup_word
	ld a,b
	dec a
	add a,a
	jp add_hl_a
; 7904h. Lines DDh, E0h, E3h and E6h.
snake_shape_turn_armed:
	ld hl,turn_lines_armed
	call turn_line
	jp snake_shape_line
turn_lines_armed:
	defb 0ddh, 0e0h, 0e3h, 0e6h
; 7911h. 7. The same for crawling. turn_tick does not turn him while he is down
; (crouched), so this is not seen.
snake_put_crawl_turn:
	call snake_sprites
	jp snake_colors_crawl_turn
; 7917h. Lines F0h up.
snake_shape_crawl_turn:
	call crawl_turn_line
	jp snake_shape_line
; 791Dh. Returns pose_id plus EFh in L.
crawl_turn_line:
	ld a,(pose_id)
	add a,0efh
	ld l,a
	ret
snake_colors_crawl_turn:
	ld a,(pose_id)
	call crawl_turn_ids
	jp snake_colors_load
; 792Dh. Two bytes for each pose from 1.
crawl_turn_ids:
	ld hl,bank_3e_3f.snake_ids_crouch
	dec a
	add a,a
	jp add_hl_a
; 7935h. 8. A throw: pose_id 1 has the arm back, any other is the punch.
snake_put_throw:
	ld a,(dir)
	ld (scratch),a
	call snake_sprites
	jr snake_colors_throw
; 7940h. Builds a point from dir and pose_id, then copies the bar and a column.
snake_shape_throw:
	call throw_lines
	call snake_shape_upper
	jp snake_shape_throw_legs
; 7949h. HL is the first half: X and line by dir and pose_id.
throw_lines:
	ld a,(dir)
	ld (scratch),a
	ld a,(pose_id)
	dec a
	jr nz,throw_lines_out
	ld l,0fch
	ld a,(scratch)
	cp 003h
	jr c,throw_lines_x
	inc l
throw_lines_x:
	ld h,080h
	ld a,(scratch)
	rra
	ret nc
	ld h,000h
	ret
throw_lines_out:
	ld h,000h
	ld a,(scratch)
	dec a
	add a,0f8h
	ld l,a
	ret
; 7973h. Copies half a line, the first two sprites.
snake_shape_upper:
	ld de,000f0h
snake_shape_half_go:
	ld bc,08001h
	ld a,007h
	jp hmmm
snake_shape_throw_legs:
	ld a,(scratch)
	add a,0f7h
	ld l,a
	ld h,080h
	ld de,001f0h
	ld a,007h
	jp ymmm
snake_colors_throw:
	ld a,(pose_id)
	ld hl,bank_3e_3f.snake_ids_arm_back
	dec a
	jr z,snake_colors_throw_go
	ld hl,bank_3e_3f.snake_ids_punch
snake_colors_throw_go:
	call throw_ids
	jp snake_colors_load
; 79A0h. Adds scratch minus 1, times 2, to HL.
throw_ids:
	ld a,(scratch)
	dec a
	add a,a
	jp add_hl_a
; 79A8h. 9. He lights a cigarette, by dir.
snake_put_smoke:
	call snake_sprites
	jr snake_colors_smoke
; 79ADh. Half of line FEh or FFh, and his legs from line D0h up.
snake_shape_smoke:
	call smoke_line
	call snake_shape_upper
	ld hl,080d0h
	call snake_shape_way
	ld de,001f0h
	ld a,007h
	jp ymmm
; 79C1h. Returns FEh or FFh in L and 0 or 80h in H from dir.
smoke_line:
	ld a,(dir)
	ld l,0feh
	cp 003h
	jr c,smoke_line_x
	inc l
smoke_line_x:
	ld h,000h
	rra
	ret c
	ld h,080h
	ret
snake_colors_smoke:
	ld a,(dir)
	call smoke_ids
	jp snake_colors_load
; 79DBh. Two bytes for each dir from 1.
smoke_ids:
	ld hl,bank_3e_3f.snake_ids_smoke
	dec a
	add a,a
	jp add_hl_a
; 79E3h. 0Ah. The bucket, and his legs under it while he walks (stopped clear).
snake_shape_bucket:
	call bucket_shape
	ld a,(stopped)
	or a
	ret nz
	jp bucket_legs
; 79EEh. 0Ah. The bucket. While he walks it is higher, and bobs, and his legs show. When
; he stands still it is on the ground.
snake_put_bucket:
	call bucket_colors
	ld a,(stopped)
	or a
	jr nz,snake_put_bucket_down
	ld hl,sprite_attr
	ld c,000h
	ld a,(pos_x)
	sub 007h
	ld d,a
	ld a,(pos_y)
	sub 020h
	push af
	ld b,a
	ld a,(step_frame)
	dec a
	ld a,002h
	jr z,snake_put_bucket_bob
	inc a
snake_put_bucket_bob:
	add a,b
	ld e,a
	call put_sprite
	call put_sprite_next
	dec d
	pop af
	add a,010h
	ld e,a
	call put_sprite_next
	jp put_sprite_next
snake_put_bucket_down:
	ld hl,sprite_attr
	ld a,(pos_y)
	sub 010h
	ld e,a
	ld a,(pos_x)
	sub 008h
	ld d,a
	ld c,000h
	call put_sprite
	call put_sprite_next
	ld a,0e0h
	ld (hl),a
	inc l
	inc l
	inc l
	inc l
	ld (hl),a
	ret
; 7A45h. Line C8h: two pictures of the bucket.
bucket_shape:
	ld l,0c8h
	ld h,080h
	ld a,(step_frame)
	dec a
	jr z,bucket_shape_go
	ld h,000h
bucket_shape_go:
	ld de,000f0h
bucket_shape_copy:
	ld bc,08001h
	ld a,007h
	jp hmmm
; 7A5Ch. The legs, by dir and step_frame.
bucket_legs:
	ld a,(dir)
bucket_legs_way:
	dec a
	add a,a
	ld b,a
	add a,a
	add a,b
	ld b,a
	ld a,(step_frame)
	add a,a
	add a,b
	ld hl,bucket_leg_lines
	call add_hl_a
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld de,080f0h
	jr bucket_shape_copy
; 7A79h. The colors of the legs. The first lines are clear, under the rim.
bucket_colors:
	ld hl,bank_3e_3f.snake_ids_bucket
	call snake_colors_way
	ld hl,0e920h
	call bucket_colors_rim
	ld hl,0e930h
; 7A88h. Clears the byte at HL and the next one. step_frame above 1 clears one more.
bucket_colors_rim:
	ld (hl),000h
	inc l
	ld (hl),000h
	ld a,(step_frame)
	dec a
	ret z
	inc l
	ld (hl),000h
	ret
snake_colors_throw_unused:
	ld hl,bank_3e_3f.snake_ids_punch
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	jp snake_colors_load
bucket_leg_lines:
	defb 0d0h, 080h, 0d1h, 080h, 0d2h, 080h, 0d3h, 080h, 0d4h, 080h, 0d5h, 080h
	defb 0d6h, 080h, 0d7h, 080h, 0d8h, 080h, 0d9h, 080h, 0dah, 080h, 0dbh, 080h
; 7ABCh. 0Bh. The cardboard box.
snake_put_box:
	ld a,(pos_y)
	sub 018h
	ld e,a
	call snake_sprites_y
	jr box_colors
; 7AC7h. Line C9h.
snake_shape_box:
	ld hl,000c9h
	ld de,001f0h
	ld a,007h
	jp ymmm
; 7AD2h. Places one sprite at pos_y minus 10h and pos_x plus 8.
snake_sprite_five:
	ld a,(pos_y)
	sub 010h
	ld e,a
	ld a,(pos_x)
	add a,008h
	ld hl,sprite_attr+010h
	ld c,010h
	jp put_sprite
; 7AE5h. Paints 0Bh, 4Ch, 03h, and 4Ch across sprite_color.
box_colors:
	ld de,sprite_color+1
	ld hl,sprite_color
	ld (hl),00bh
	call box_colors_fill
	ld (hl),04ch
	call box_colors_fill
	ld (hl),003h
	call box_colors_fill
	ld (hl),04ch
; 7AFCh. Copies 0Fh bytes from DE to HL and steps both past the following byte.
box_colors_fill:
	ld bc,0000fh
	ldir
	inc hl
	inc de
	ret
; 7B04h. The bucket, and the legs by pose_id.
snake_shape_bucket_turn:
	call bucket_shape
	ld a,(pose_id)
	jp bucket_legs_way
; 7B0Dh. 0Ch. The turn in the bucket.
snake_put_bucket_turn:
	call snake_sprites
	ld hl,bank_3e_3f.snake_ids_bucket
	ld a,(pose_id)
	jp snake_colors_way_go
; 7B19h. 0Dh. Snake is not shown.
snake_put_none:
	ld hl,sprite_attr
	ld a,0e0h
	ld bc,0000fh
	jp fill_with
; 7B24h. 0Eh. The landing on the shore, by landing_pic.
snake_shape_landing:
	call landing_line
	call snake_shape_upper
	jp snake_shape_landing_low
; 7B2Dh. Places the sprite at pos_y and pos_x, then unpacks the list landing_pic selects.
snake_put_landing:
	ld hl,sprite_attr
	ld a,(pos_y)
	ld e,a
	ld a,(pos_x)
	ld d,a
	ld c,000h
	call put_sprite
	call put_sprite_next
	ld a,e
	add a,010h
	ld e,a
	call put_sprite_next
	call put_sprite_next
	ld a,(landing_pic)
	ld hl,bank_3e_3f.snake_ids_landing
	add a,a
	call add_hl_a
	jp snake_colors_landing
; 7B57h. The half line of landing_pic.
landing_line:
	ld a,(landing_pic)
	ld hl,landing_lines
	jp lookup_word
landing_lines:
	defb 0c5h, 000h, 0c5h, 080h, 0c6h, 000h, 0c6h, 080h, 0c7h, 000h
snake_shape_landing_low:
	ld hl,080c7h
	ld de,080f0h
	jp snake_shape_half_go
; 7B73h. Puts the colors in the sprite table. The box has done that itself.
snake_colors_put:
	ld a,(op_id)
	cp 00bh
	ret z
	ld hl,unpack_buf
	ld de,sprite_color
	ld bc,00040h
	ldir
; 7B84h. 0Dh needs no shape.
snake_shape_none:
	ret
; 7B85h. Under water (tile_kind 2 up): only rings and bubbles, two pictures by turns.
dive_shape:
	ld a,(equipped_item)
	cp equip_binoculars
	jr nz,dive_shape_test
	ld a,(pan_moved)
	or a
	ret nz
dive_shape_test:
	ld a,(tile_kind)
	or a
	ret z
	dec a
	ret z
	ld hl,080cah
	ld a,(tick)
	rra
	rra
	jr c,dive_shape_go
	ld hl,000cbh
dive_shape_go:
	ld de,000f0h
	ld bc,08001h
	ld a,007h
	jp hmmm
; 7BB0h. Under water: the two sprites of the rings, white and black.
dive_put:
	ld a,(equipped_item)
	cp equip_binoculars
	jr nz,dive_put_test
	ld a,(pan_moved)
	or a
	ret nz
dive_put_test:
	ld a,(tile_kind)
	or a
	ret z
	dec a
	ret z
	call dive_sprites
	ld hl,sprite_color
	ld bc,0000fh
	ld a,007h
	call fill_with
	inc hl
	ld bc,0000fh
	ld a,00fh
	jp fill_with
; 7BDAh. Places the sprite 10h and 8 back from the position and writes E0h over two attributes.
dive_sprites:
	ld a,(pos_y)
	sub 010h
	ld e,a
	ld a,(pos_x)
	sub 008h
	ld d,a
	ld hl,sprite_attr
	ld c,000h
	call put_sprite
	call put_sprite_next
	ld a,0e0h
	ld (hl),a
	inc l
	inc l
	inc l
	inc l
	ld (hl),a
	ret
; 7BFAh. Waist deep (tile_kind 1): no legs, but a ring of water, two pictures by turns.
wade_shape:
	ld a,(tile_kind)
	or a
	ret z
	cp 001h
	ret nz
	ld hl,0c0f0h
	ld bc,08001h
	xor a
	ld d,001h
	call hmmv
	ld hl,000cah
	ld a,(tick)
	rra
	rra
	jr c,wade_shape_go
	ld h,040h
wade_shape_go:
	ld de,080f0h
	ld bc,04001h
	ld a,007h
	jp hmmm
; 7C25h. Waist deep: the third sprite is the ring, in white, the fourth is gone, and he
; stands 0Bh lower.
wade_put:
	ld a,(tile_kind)
	or a
	ret z
	cp 001h
	ret nz
	ld a,00bh
	ld (pose_dy),a
	ld hl,sprite_attr
	ld de,sprite_attr+8
	ld a,(hl)
	add a,010h
	ld (de),a
	inc hl
	inc de
	ldi
	ld a,008h
	ld (de),a
	ld hl,sprite_attr+00ch
	ld (hl),0e0h
	ld hl,sprite_color+020h
	ld bc,0000fh
	ld a,007h
	jp fill_with
; 7C53h. Fills 10h sprite-attribute bytes with E0h.
snake_sprites_off:
	ld hl,sprite_attr
	ld a,0e0h
	ld bc,0000fh
	jp fill_with
; 7C5Eh. In the swamp he is drawn lower by what has sunk.
swamp_lower:
	ld a,(on_swamp)
	or a
	ret z
	ld a,(expose)
	ld b,a
	ld a,020h
	sub b
	ld (pose_dy),a
	ret
; 7C6Eh. Moves Snake down by pose_dy.
snake_lower:
	ld a,(pose_dy)
	ld c,a
snake_move_y:
	ld hl,sprite_attr
	ld de,00004h
	ld b,004h
snake_move_y_loop:
	ld a,(hl)
	add a,c
	ld (hl),a
	add hl,de
	djnz snake_move_y_loop
	ret
; 7C81h. When jolt_on is set, subtracts 8 from the four sprite bytes.
jolt_draw:
	ld a,(jolt_on)
	or a
	ret z
	ld c,0f8h
	jr snake_move_y
; 7C8Ah. Hides the part of Snake that expose says is covered: from the top for
; expose_side 1, from the bottom for 2. The lines of those sprites get color 0. A crawl
; to the left or right is hidden whole.
snake_hide_part:
	ld hl,expose_side
	ld a,(hl)
	or a
	ret z
	ld a,(op_id)
	cp 002h
	jr nz,hide_part_count
	ld a,(hold)
	or a
	jr nz,hide_part_count
	ld a,(dir)
	cp 003h
	jr nc,hide_whole
hide_part_count:
	ld a,(expose)
	cp 020h
	ret z
	ld b,a
	ld a,020h
	sub b
	ld c,a
	ld b,000h
	sub 010h
	jr c,hide_part_go
	jr z,hide_part_go
	ld b,a
hide_part_go:
	ld a,(hl)
	dec a
	jr nz,hide_part_low
	jr hide_top
hide_part_low:
	jr hide_bottom
hide_whole:
	ld hl,sprite_color
	ld bc,0003fh
	jp fill_byte
hide_top:
	push bc
	ld b,000h
	ld hl,sprite_color
	ld de,sprite_color+1
	ld (hl),000h
	dec c
	jr z,hide_top_2
	ldir
hide_top_2:
	pop bc
	push bc
	ld b,000h
	ld hl,sprite_color+010h
	ld de,sprite_color+011h
	ld (hl),000h
	dec c
	jr z,hide_top_3
	ldir
hide_top_3:
	pop bc
	ld a,b
	or a
	ret z
	ld c,b
	ld b,000h
	push bc
	ld hl,sprite_color+020h
	ld de,sprite_color+021h
	ld (hl),000h
	dec c
	jr z,hide_top_4
	ldir
hide_top_4:
	pop bc
	ld hl,sprite_color+030h
	ld de,sprite_color+031h
	ld (hl),000h
	dec c
	ret z
	ldir
	ret
hide_bottom:
	push bc
	ld b,000h
	ld hl,sprite_color+02fh
	ld de,sprite_color+02eh
	ld (hl),000h
	dec c
	jr z,hide_bottom_2
	lddr
hide_bottom_2:
	pop bc
	push bc
	ld b,000h
	ld hl,sprite_color+03fh
	ld de,sprite_color+03eh
	ld (hl),000h
	dec c
	jr z,hide_bottom_3
	lddr
hide_bottom_3:
	pop bc
	ld a,b
	or a
	ret z
	ld c,b
	ld b,000h
	push bc
	ld hl,sprite_color+00fh
	ld de,sprite_color+00eh
	ld (hl),000h
	dec c
	jr z,hide_bottom_4
	lddr
hide_bottom_4:
	pop bc
	ld hl,sprite_color+01fh
	ld de,sprite_color+01eh
	ld (hl),000h
	dec c
	ret z
	lddr
	ret
; 7D51h. Snake flickers every other frame, after a hit and while his gear burns. Not in
; a scene or while a pickup box is up.
snake_blink:
	ld a,(scene_id)
	or a
	ret nz
	ld a,(pickup_box_on)
	or a
	ret nz
	ld a,(discard_mode)
	or a
	jr z,snake_blink_hurt
	ld a,(tick)
	rra
	ret c
	jr snake_blink_off
snake_blink_hurt:
	ld hl,hurt_flash
	ld a,(hl)
	or a
	ret z
	inc hl
	ld a,(hl)
	rra
	ret c
snake_blink_off:
	ld hl,sprite_color
	ld bc,0003fh
	jp fill_byte
; 7D7Bh. In Predator's jungle he is drawn 10h lower and his lower half is hidden by the
; leaves, all of him when he crawls.
jungle_hide:
	ld a,(in_jungle)
	or a
	ret z
	ld a,010h
	ld (pose_dy),a
	ld bc,00210h
	ld a,(hold)
	or a
	jp nz,jungle_hide_put
	ld a,(op_id)
	cp 002h
	jr nz,jungle_hide_put
	ld bc,00200h
jungle_hide_put:
	ld hl,expose_side
	ld (hl),b
	inc l
	ld (hl),c
	ret
; 7DA0h. While his gear burns: the flames on his back, two sprites, two pictures by
; turns.
gear_fire_put:
	ld hl,discard_mode
	ld a,(hl)
	or a
	ret z
	inc l
	inc l
	ld c,0f0h
	ld a,(hl)
	or a
	jr z,gear_fire_go
	ld c,0f8h
gear_fire_go:
	ld hl,sprite_attr+078h
	ld a,(pos_y)
	sub 028h
	ld e,a
	ld a,(pos_x)
	sub 008h
	ld d,a
	call put_sprite
	call put_sprite_next
	ld hl,sprite_color+01e0h
	ld de,sprite_color+01e1h
	ld (hl),00ah
	ld bc,0000fh
	ldir
	inc de
	inc hl
	ld (hl),00bh
	ld bc,0000fh
	ldir
	ret
; 7DDCh. Every actor on Snake's screen and in the same kind of place, from
; actor_pictures by its kind and frame. Natasha in uniform is left out once she has gone
; through her door (natasha_away). While the anthem plays in room 02h all stand at
; attention, frame 0.
actors_draw:
	ld ix,actors
	ld b,018h
actors_draw_each:
	push bc
	ld a,(ix+actor.kind)
	ld c,a
	and a
	jr z,actors_draw_skip
	cp kind_guard_4f02
	jr nz,actors_draw_here
	ld a,(natasha_away)
	and a
	jr nz,actors_draw_skip
actors_draw_here:
	call place_test_0c
	jr c,actors_draw_skip
	call bank_04_05.actor_cell
	jr nz,actors_draw_skip
	ld a,c
	ld hl,bank_38.actor_pictures-2
	call lookup_word
	ld a,(hl)
	add a,a
	ld c,a
	inc hl
	ld a,(ix+actor.frame)
	and a
	jr z,actors_draw_put
	ld b,a
	ld a,(anthem_hold)
	and a
	jr z,actors_draw_frame
	ld a,(gfx_id)
	cp 002h
	ld a,000h
	jr z,actors_draw_put
actors_draw_frame:
	xor a
actors_draw_stride:
	add a,c
	djnz actors_draw_stride
actors_draw_put:
	call add_hl_a
	call bank_04_05.sprite_slots_addr
	call actor_sprites_put
actors_draw_skip:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz actors_draw_each
	ret
; 7E35h. place_test_keep with BC kept: carry when the actor is in another kind of place
; than Snake.
place_test_0c:
	push bc
	call place_test_0c_page
	pop bc
	ret
; 7E3Bh. With bank 04 at 8000h.
place_test_0c_page:
	ld a,(bank_8000)
	push af
	call page_8000_04
	call bank_04_05.place_test_keep
	pop bc
	ld a,b
	push af
	jp page_8000
; 7E4Bh. Sets the sprites in the actor's list at DE, from the picture at HL: for each an
; offset and a pattern. 0 ends the list. shake counts down here.
actor_sprites_put:
	ld a,(ix+guard.shake)
	and a
	jr z,actor_sprites_go
	dec (ix+guard.shake)
actor_sprites_go:
	ld b,012h
actor_sprites_loop:
	ld a,(de)
	and a
	ret z
	push bc
	push de
	call actor_sprite_put
	pop de
	pop bc
	inc e
	djnz actor_sprites_loop
	ret
; 7E64h. One sprite. The fifth of the nude man is his black dot (dot_sprite).
actor_sprite_put:
	dec a
	ld c,a
	add a,a
	add a,a
	ld de,sprite_attr+028h
	add a,e
	ld e,a
	ld a,c
	cp 004h
	jr nz,actor_sprite_y
	ld a,(ix+actor.kind)
	cp 00bh
	jp z,dot_sprite
actor_sprite_y:
	ld a,(hl)
	exx
	ld hl,bank_38.sprite_offsets
	call lookup_word
	ld a,l
	exx
	add a,(ix+actor.pos_y)
	cp 0f0h
	jr nc,actor_sprite_shake
	cp 0b4h
	jr c,actor_sprite_shake
	ld a,0e0h
actor_sprite_shake:
	push bc
	call guard_shake
	pop bc
	ld (de),a
	inc e
	exx
	ld a,h
	exx
	add a,(ix+actor.pos_x)
	cp 0b1h
	jr c,actor_sprite_x
	push af
	dec e
	ld a,0e0h
	ld (de),a
	inc e
	pop af
actor_sprite_x:
	ld (de),a
	inc e
	inc hl
	ld a,(hl)
	ld (de),a
	inc hl
	ret
; 7EB0h. Shakes a guard who was hit: adds guard_shakes[shake] to the Y. Not from kind 10h
; up.
guard_shake:
	ld b,a
	cp 0e0h
	ret z
	ld a,(ix+guard.shake)
	and a
	jr z,guard_shake_no
	ld c,a
	ld a,(ix+actor.kind)
	cp 010h
	jr nc,guard_shake_no
	push hl
	ld hl,guard_shakes
	ld a,c
	call add_hl_a
	ld a,(hl)
	pop hl
	add a,b
	ret
guard_shake_no:
	ld a,b
; Entry 0 is never read. Its byte is C9h, the return of the code above.
guard_shakes:
	defb 0c9h, 0ffh, 0feh, 0fdh, 0ffh
; The black dot over the nude man's privates. It swings on its own, by sauna_dot_tick,
; in Y at half the speed of X. Not drawn from frame 4 up, while he looks about.
dot_sprite:
	ld a,(sauna_dot_tick)
	rra
	call dot_swing
	add a,(ix+actor.pos_y)
	sub 01ch
	ld b,a
	ld a,(ix+actor.frame)
	cp 004h
	jr c,dot_y
	ld b,0e0h
dot_y:
	ld a,b
	ld (de),a
	inc hl
	inc e
	ld a,(sauna_dot_tick)
	call dot_swing
	add a,(ix+actor.pos_x)
	sub 00ch
	ld (de),a
	inc e
	ld a,090h
	ld (de),a
	ret
; 7EFFh. The swing for A: 0 up to 7 and back, 20h steps.
dot_swing:
	push hl
	and 01fh
	cp 010h
	jr c,dot_swing_up
	sub 01fh
	neg
dot_swing_up:
	and 00fh
	ld hl,dot_swing_tab
	call add_hl_a
	ld a,(hl)
	pop hl
	ret
dot_swing_tab:
	defb 000h, 000h, 000h, 000h, 001h, 001h, 002h, 002h
	defb 003h, 004h, 005h, 005h, 006h, 006h, 007h, 007h
; 7F25h. The next beam of this screen, for the box tests in bank 07. beam_step counts
; up. FFh is the end.
beam_rect_next:
	call page_a000_38
	exx
	call beam_rect_pick
	exx
	push hl
	ld hl,beam_step
	ld a,(hl)
	cp 0ffh
	jr z,beam_rect_next_end
	inc (hl)
beam_rect_next_end:
	pop hl
	jp page_a000_07
; 7F3Bh. Beam number beam_step of this place, from the lists for 3F screens 0Bh, 0Fh and
; 14h, room 0Dh, and room 31h screens 1 and 3. E is Y, D is X, L and H are the height
; and the width. FFh at beam_step when there is none.
beam_rect_pick:
	ld a,(pager_index)
	cp zone_zanzibar_3f
	jr nz,beam_rect_room
	ld b,000h
	ld a,(screen_id)
	ld hl,bank_38.beam_screens_3f
beam_rect_screen:
	cp (hl)
	jr z,beam_rect_found
	inc hl
	inc b
	ld c,a
	ld a,b
	cp 003h
	ld a,c
	jr c,beam_rect_screen
	jr beam_rect_none
beam_rect_found:
	ld hl,bank_38.beam_lists_3f
	ld a,b
	call lookup_word
beam_rect_read:
	ld a,(beam_step)
	call add_hl_a
	ld a,(hl)
	cp 0ffh
	jr z,beam_rect_none
	ld hl,bank_38.beam_recs
	add a,a
	add a,a
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ret
beam_rect_room:
	ld hl,bank_38.beam_list_room_0d
	ld a,(gfx_id)
	cp 00dh
	jr z,beam_rect_read
	ld hl,bank_38.beam_list_31_1
	cp 031h
	jr nz,beam_rect_none
	ld a,(cell1)
	cp 006h
	jr z,beam_rect_read
	ld hl,bank_38.beam_list_31_3
	cp 008h
	jr z,beam_rect_read
beam_rect_none:
	ld hl,beam_step
	ld (hl),0ffh
	ret
; 7FA0h. Moves the walker at IX 2 pixels the way it faces, and flips its foot.
walker_step:
	call walker_step_frame
	ld a,(ix+walker.facing)
	dec a
	add a,a
	ld hl,walker_steps
	call add_hl_a
	ld a,(hl)
	add a,(ix+walker.pos_y)
	ld (ix+walker.pos_y),a
	inc hl
	ld a,(hl)
	add a,(ix+walker.pos_x)
	ld (ix+walker.pos_x),a
	ret
walker_steps:
	defb 0feh, 000h, 002h, 000h, 000h, 0feh, 000h, 002h
; 7FC6h. Every other frame, the other foot.
walker_step_frame:
	ld a,(tick)
	rra
	ret c
	ld a,(ix+walker.frame)
	xor 001h
	ld (ix+walker.frame),a
	ret
; 7FD4h. Bank tail: the same bytes end bank 0D (game-notes "Bank tails").
tail_7fd4:
	defb 023h,004h,007h,077h,007h,008h,044h,004h,009h,006h,002h,00ah,070h,000h,00bh,064h
	defb 005h,00ch,050h,003h,00dh,002h,004h,00eh,001h,002h,00fh,000h,000h,0ffh,001h,000h
	defb 001h,002h,001h,002h,003h,001h,003h,004h,002h,004h,005h,073h
