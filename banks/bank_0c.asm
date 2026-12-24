; Bank 0C at 6000h. page_6000_0c maps this window.


; 6000h. Opens the save menu: SAVE and LOAD on the left. Step 1.
save_menu_open:
	call screen_off
	call slot_bits
	xor a
	ld (menu_slot),a
	ld (menu_medium),a
	ld (save_mode),a
	ld (menu_result),a
	ld a,001h
	ld (menu_step),a
	ld a,(vram_page)
	call clear_c0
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
	cp 004h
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
bit_i:
	ld a,(hl)
	inc a
	or a
	jr nz,bit_on
	scf
bit_on:
	rl c
	inc hl
	djnz bit_i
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
	jr c,slot_dn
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
slot_dn:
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
	ld hl,area_stub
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
bit_u:
	rl c
	ld a,000h
	jr nc,st_ff
	ld a,0ffh
st_ff:
	ld (hl),a
	inc hl
	djnz bit_u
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
; 67E1h. cc_fill with bank 38 at A000h. The caller's bank is restored.
load_mines:
	ld a,(bank_a000)
	push af
	call page_a000_38
	call cc_fill
	pop af
	push af
	jp page_a000
; 67F0h. Clears all mines. In the open the ones already lying there are put in
; mines_placed: zone 07, zone 12h until its boss is beaten, and zone 0Ah, whose second
; screen starts at slot 0Ah of them. In zone 07 the second list goes over the first four
; mines of the first (docs/UNUSED.md).
cc_fill:
	ld hl,mines
	ld bc,0017fh
	call fill_byte
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(pager_index)
	cp 007h
	jr nz,pg_12
	ld bc,00307h
	ld hl,bank_38.pos_list_be9d
	call rec_cd
	ld bc,00407h
	ld hl,bank_38.pos_list_bebc
	jr rec_cd
pg_12:
	cp 012h
	ld bc,00208h
	ld hl,bank_38.pos_list_bee7
	jr nz,pg_0a
	ld a,(boss_progress+8)
	inc a
	jr nz,rec_cd
pg_0a:
	cp 00ah
nz_0a:
	ret nz
	ld bc,00106h
	ld hl,bank_38.pos_list_bec5
	call rec_cd
	ld bc,00107h
	ld hl,bank_38.pos_list_beda
	ld de,mines_placed+050h
	jr rec_n
; 683Dh. Fills slots from the Y and X pairs at HL until FFh. B and C are cell0 and
; cell1. Kind 1 lies in the open.
rec_cd:
	ld de,mines_placed
rec_n:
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
	jr rec_n
; 685Ah. Returns while phase is set, the handler is 11h, or the pager is 8 or 0Fh. Clears the actors at CE00h and arms one from the pager's list.
spawn_ce:
	ld a,(phase)
	and a
	ret nz
; 685Fh. The same without the phase test.
spawn_ce_go:
	ld a,(player_state)
	cp 011h
	ret z
	ld a,(pager_index)
	cp 008h
	ret z
	cp 00fh
	ret z
	ld a,(actors_armed)
	and a
	ret z
	ld b,a
	ld ix,actors
	ld c,000h
act_n:
	push bc
	ld a,(ix+actor.kind)
	and a
	call z,clr_ix
	ld de,00040h
	add ix,de
	pop bc
	inc c
	djnz act_n
	ret
; 688Ch. Clears 40h bytes at IX and returns Z when the record's cell is not the player's.
clr_ix:
	push bc
	push ix
	pop hl
	ld bc,0003fh
	call fill_byte
	pop bc
	ld a,(pager_index)
	ld hl,bank_38.spawn_lists_b086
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
	call hit_2
	pop hl
	ret z
	jp arm_ix
; 68B4h. Compares the cell in B with the player's cell. Pager 0Ch, or a gfx_id, must match exactly. Otherwise both cells must be within 1.
hit_2:
	ld hl,(cell0)
	ld a,b
	call bank_04_05.split_nibble_de
	ex de,hl
	ld a,(pager_index)
	cp 00ch
	jr z,same_p
	ld a,(gfx_id)
	and a
	jr z,near_3
same_p:
	ld a,h
	cp d
	ret nz
	ld a,l
	cp e
	ret
near_3:
	ld a,h
	sub d
	inc a
	cp 003h
	jr nc,miss_3
	ld a,l
	sub e
	inc a
	cp 003h
	jr nc,miss_3
	xor a
	ret
miss_3:
	ld a,001h
	and a
	ret
; 68E3h. Clears the CE00h actors and arms every record of the pager's list at B086h.
; Pager 8 returns once follow_mode is 2.
load_spawns:
	ld a,(pager_index)
	cp 008h
	jr nz,not_8
	ld a,(follow_mode)
	cp 002h
	ret nc
not_8:
	ld hl,actors
	ld bc,005ffh
	call fill_byte
	xor a
	ld (actors_armed),a
	ld a,(pager_index)
	ld hl,bank_38.spawn_lists_b086
	call lookup_word
	ld ix,actors
rec_ce:
	ld a,(hl)
	inc a
	jp z,tail_ce
	call arm_ix
	inc hl
	ex de,hl
	ld hl,actors_armed
	inc (hl)
	ex de,hl
	ld a,(phase)
	and a
	jr z,next_ix
	ld a,(ix+actor.kind)
	and a
	jr z,next_ix
	set 7,(ix+actor.kind)
next_ix:
	ld bc,00040h
	add ix,bc
	jr rec_ce
; 6930h. kind_guard_4f02 is Natasha in uniform. She is on 4F only from the call where
; Pettrovich mentions Marv's languages (story_told_marv_czech) until she dies.
drop_8:
	ld a,(ix+actor.kind)
	cp 008h
	ret nz
	ld a,(story_flags+(story_told_marv_czech>>3))
	and 080h>>(story_told_marv_czech&7)
	jr z,clr_k
	ld a,(story_flags+(story_natasha_dead>>3))
	and 080h>>(story_natasha_dead&7)
	ret z
clr_k:
	ld (ix+actor.kind),000h
	ret
; 6948h. Fills the actor at IX from the spawn record at HL: kind, Y, X, cell, and a byte
; with guard.route in bits 0 to 5 and guard.speed in 6 and 7. A cell of 0 is this one.
; kind_guard_still faces down on prison B3 and right elsewhere. Guards take 3 hits,
; children and hamsters 1, the rest FFh.
arm_ix:
	xor a
	ld (ix+actor.state),a
	ld (ix+guard.shake),a
	ld a,(hl)
	ld c,a
	ld (ix+actor.kind),a
	call drop_8
	ld a,c
	cp kind_guard_still
	jr nz,pos_go
	ld a,(pager_index)
	cp zone_prison_b3
	ld a,006h               ; facing right
	jr nz,fr_6
	ld a,002h               ; facing down
fr_6:
	ld (ix+actor.frame),a
pos_go:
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
	jr c,st_10
	ld c,001h
	cp 013h
	jr c,st_10
	ld c,0ffh
st_10:
	ld (ix+actor.hits),c
	ret
tail_ce:
	call pg_08
	ld a,(beret_trail)
	dec a
	ret nz
	ld ix,beam_actors
	ld hl,rec_03
	jp arm_ix
rec_03:
	defb kind_guard_green, 08ah, 080h, 015h, 000h
; 69BDh. Pages bank 08 at A000h, calls camera_arm, and pages bank 06 back.
pg_08:
	ld a,(bank_a000)
	push af
	call page_a000_08
	call bank_08.camera_arm
	pop af
	push af
	jp page_a000
; 69CCh. Returns when gfx_id is set. Clears naval_mines_gone, fills the pager-6 slots, then arms the gfx_id list. gfx_id 39h uses CE00h when story_hamsters_left is set.
gfx_sp:
	ld a,(gfx_id)
	and a
	ret nz
	ld hl,naval_mines_gone
	ld bc,00007h
	call fill_byte
	call naval_mines_load
	jp pg4_sp
; 69E0h. The same for a room: gfx_spawn_tab picks the list by gfx_id.
load_room_spawns:
	ld hl,bank_38.gfx_spawn_tab
	ld a,(gfx_id)
id_n:
	ld b,(hl)
	inc b
	ret z
	cp (hl)
	inc hl
	jr z,got_id
	inc hl
	inc hl
	jr id_n
got_id:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld a,(gfx_id)
	cp 039h
	ld ix,beam_actors
	jr nz,rec_z
	ld ix,actors
	ld a,(story_flags+(story_hamsters_left>>3))
	and 080h>>(story_hamsters_left&7)
	ret z
rec_z:
	ld a,(hl)
	inc a
	jr z,pg_08
	push hl
	push ix
	pop hl
	ld bc,0003fh
	call fill_byte
	pop hl
	call arm_ix
	inc hl
	ld (ix+guard.place),001h
	ld bc,00040h
	add ix,bc
	jr rec_z
; 6A28h. Zanzibar 4F only. Screen 06h arms three actors from one recs_b6e9
; record. Screen 01h arms one from tab_b6e1. Any other screen returns.
; Phase below phase_alert stores kind_guard_still. phase_alert and above
; store kind_guard. Both use the soldier picture list.
pg4_sp:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	ret nz
	ld a,(screen_id)
	cp 006h
	jr z,scr_6
	dec a
	ret nz
	call rand_byte
	and 003h
	add a,a
	ld hl,bank_38.tab_b6e1
	call add_hl_a
	ld bc,00101h            ; one actor, cell0 1
	ld de,bank_38.tab_b701
	jr fill_d3
; Screen 06h. rand_byte masked with 3 is the trio. Three actors, cell0 2.
scr_6:
	call rand_byte
	and 003h
	ld (dummy_trio),a
	call off_6e
	ld bc,00302h
	ld de,bank_38.tab_b709
fill_d3:
	exx
	ld hl,beam_actors
	ld bc,000ffh
	call fill_byte
	exx
	ld ix,beam_actors
one_d3:
	push de
	ld a,(phase)
	cp phase_alert
	ld a,kind_guard_still
	jr c,k_0c
	ld a,kind_guard
k_0c:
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
	djnz one_d3
	ret
; 6AA6h. dummy_trio selects one six-byte record at recs_b6e9.
off_a:
	ld a,(dummy_trio)
; 6AA9h. A times 6 is the offset of one recs_b6e9 record.
off_6e:
	add a,a
	ld b,a
	add a,a
	add a,b
	ld hl,bank_38.recs_b6e9
	jp add_hl_a
; 6AB3h. When near_id is 0Dh, arms the D300h actor from the list at B0AEh until FFh.
snake_d:
	ld a,(near_id)
	cp 00dh
	ret nz
	ld hl,bank_38.spawn_list_b0ae
	ld ix,beam_actors
rec_65:
	ld a,(hl)
	inc a
	jp z,bank_04_05.actors_colors_all
	call arm_ix
	ld (ix+guard.place),002h
	inc hl
	ld bc,00040h
	add ix,bc
	jr rec_65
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
; 6B42h. Zanzibar B2, on the map: fills naval_mines from recs_b431 for this cell,
; leaving out those in naval_mines_gone.
naval_mines_load:
	ld a,(pager_index)
	cp 006h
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
	ld hl,bank_38.recs_b431
id_c:
	ld a,(hl)
	inc a
	ret z
	ld a,(hl)
	inc hl
	cp c
	jr nz,skip_3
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
	jr z,k_13
	xor a
k_13:
	ld (ix+actor.kind),a
	push bc
	ld bc,00040h
	add ix,bc
	pop bc
	jr id_c
skip_3:
	inc hl
	inc hl
	jr id_c
; 6BA5h. Clears metal_gear_drawn and the four bosses slots, then dispatches the pager through boss_load_tab.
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
; 6BE6h. For each live bosses slot, caps byte 1 from the table at cap_ret and writes it at boss_progress-1 plus the kind.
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
	jr nc,st_e
	ld e,(hl)
	cp e
	jr c,boss_save_next
st_e:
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
cap_ret:
	ret
; The state each boss is held at, one byte per kind, index base 1.
boss_state_cap:
	defb 004h,000h,006h,00bh,003h,005h,003h,000h,000h,000h,000h
; 6C2Ch. Copies the record at A19Bh into bosses and stores 12h at bosses+actor.frame.
boss_load_zanzibar_3f:
	ld hl,bank_38.rec_a19b
	call copy_80
	ld a,012h
	ld (bosses+actor.frame),a
	ret
; 6C38h. Copies A1A1h into bosses and A1D1h into bosses+060h+boss.room. Clears bosses+060h unless story_petro_called is set.
boss_load_zanzibar_rear:
	ld hl,bank_38.rec_a1a1
	call copy_80
	ld hl,bank_38.rec_a1d1
	call copy_72
	ld a,(story_flags+(story_petro_called>>3))
	and 080h>>(story_petro_called&7)
	ret nz
	xor a
	ld (bosses+060h),a
	ret
; 6C4Fh. Pager 0Ah. Copies rec_a1ad into bosses. The kind byte is boss_predator.
boss_load_tower_rear:
	ld hl,bank_38.rec_a1ad
	jr copy_80
; 6C54h. Pager 12h, prison B3. Copies rec_a1b3 into bosses. The kind byte
; is boss_metal_gear, the guard_fire path that plays song 1Dh. boss_grey_fox
; and boss_big_boss go into bosses+020h and bosses+040h, and those two slots are then cleared.
boss_load_prison_b3:
	ld hl,bank_38.rec_a1b3
	call copy_80
	ld hl,bank_38.rec_a1bf
	ld de,bosses+020h
	call put_slot
	ld hl,bank_38.rec_a1c5
	ld de,bosses+040h
	call put_slot
	xor a
	ld (bosses+020h),a
	ld (bosses+040h),a
	ret
; 6C74h. Copies A1B9h (boss_night_sight) into bosses and A1CBh (boss_pettrovich) into bosses+020h. Clears bosses+020h unless boss_progress+4 is FFh.
boss_load_prison_b1:
	ld hl,bank_38.rec_a1b9
	call copy_80
	ld hl,bank_38.rec_a1cb
	ld de,bosses+020h
	call put_slot
	ld a,(boss_progress+4)
	inc a
	ret z
	xor a
	ld (bosses+020h),a
	ret
; 6C8Dh. Copies the record at A1A7h into bosses.
boss_load_tower_30:
	ld hl,bank_38.rec_a1a7
; 6C90h. Copies one record from HL into bosses.
copy_80:
	ld de,bosses
	jr put_slot
; 6C95h. Copies the first byte to bosses+060h+boss.room and the record to bosses+060h.
copy_72:
	ld de,bosses+060h+boss.room
	ldi
	ld de,bosses+060h
; 6C9Dh. Copies the record at HL into DE when the byte at boss_progress-1 plus the kind is not FFh.
put_slot:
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
	jr z,res_4
	set 7-(story_radar_jammed&7),(hl)
	jr al_go
res_4:
	res 4,(hl)
al_go:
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
al_run:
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
	cp 011h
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
	jr nz,al_2
	call plot_snake
	call plot_near
	call plot_bosses
	call plot_fixed
al_2:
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
	jr z,arm_1
	dec (hl)
	ret
arm_1:
	ld a,001h
	jp al_run
; 6D99h. Stores 0 at HL.
hl_0:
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
	call z,hl_0
	ld hl,sweep_dir
	ld a,(hl)
	inc hl
	ld c,(hl)
	and a
	jr nz,dec_c
	inc (hl)
	ld a,(hl)
	cp 01ch
	jr c,do_bar
	dec hl
	ld (hl),001h
	jr do_bar
dec_c:
	dec (hl)
	ld a,(hl)
	and a
	jr nz,do_bar
	dec hl
	ld (hl),000h
do_bar:
	call sweep_pos
	ld bc,0023ch
hmm_1:
	ld d,h
	ld e,l
	ld a,(vram_page)
	and a
	ld a,001h
	jr z,a_4
	ld a,004h
a_4:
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
	jr z,carry_g
	ld a,(rec_detector)
	and a
	ret z
	ld a,(gfx_id)
	cp 029h
	jr z,carry_g
	ld a,(equipped_item)
	cp equip_detector
	jr z,carry_g
	or a
	ret
carry_g:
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
	jr mines_go
; 6E4Fh. dot_clear stays 0. The 30h slots at CC80h are drawn in white.
; active_6e4 takes this path when the mine detector is equipped.
draw_mines:
	xor a
mines_go:
	ld (dot_clear),a
	ld a,(radar_jam_room)
	and a
	ret nz
	ld hl,mines
	ld b,030h
cc_n:
	push hl
	push bc
	call mine_dot
	pop bc
	pop hl
	ld a,008h
	call add_hl_a
	djnz cc_n
	ret
; 6E6Ch. One slot, HL on entry. dot_clear is 1, so the dot is removed.
; mine_goes_off calls this as a mine slot is wiped. mine_gate must carry.
erase_mine:
	ld a,001h
	jr mine_go
; 6E70h. dot_clear is 0, so the dot is drawn.
draw_mine:
	xor a
mine_go:
	ld (dot_clear),a
	call mine_gate
	ret nc
; 6E78h. Byte 0 of the slot is 1 or 4. The cell has to be inside the
; nine screens. White when drawing. Color 0 when dot_clear is set,
; which punches black over a wall until the sweep copies it back.
mine_dot:
	ld a,(hl)
	cp 004h
	jr z,cc_ok
	dec a
	ret nz
cc_ok:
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
	jr z,a_0b
	xor a
a_0b:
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
	jr nc,have_h
	ld hl,tower_pic
	call add_hl_a
	ld a,(hl)
	call times_29
	ld de,08000h
	add hl,de
have_h:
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
row3:
	push bc
	push hl
	ld b,c
col3:
	push bc
	push de
	push hl
	ld a,(in_duct)
	and a
	jr nz,next_e
	ld a,(car_phase)
	and a
	jr nz,next_e
	ld a,(radar_jam_room)
	and a
	jr nz,next_e
	ld a,(pager_index)
	and a
	ld c,00ah
	jr z,cmp_c
	cp zone_tower_exterior
	ld c,003h
	jr z,cmp_c
	ld c,080h
cmp_c:
	ld a,(hl)
	cp c
	call c,blit_room
next_e:
	pop hl
	pop de
	pop bc
	inc hl
	inc e
	djnz col3
	pop hl
	ld a,l
	sub 010h                        ; next row south
	ld l,a
	pop bc
	djnz row3
	ret
; Screen index where each tower floor's pictures start. Floors 0Bh-10h
; are packed as one run, so a move between them does not pack again.
tower_pic:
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
times_29:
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
	call times_29
	ld a,(gfx_id)
	and a
	ld bc,(radar_base)
	jr z,bc_8c
	ld bc,08c00h
bc_8c:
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
	jr z,b_0
	ld b,000h
b_0:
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
row12:
	push bc
	xor a
	ld bc,00009h
	call vram_write
	ld a,080h
	call add_de_a
	pop bc
	djnz row12
	ret
; 6FC4h. B bytes of 1bpp at HL become 4bpp at EA00h.
; A set bit is nibble C, the wall. A clear bit is 0Fh, the floor.
expand_bits:
	ld de,0ea00h
col_ea:
	push bc
	push hl
	ex de,hl
	ld a,(de)
	ld d,a
	ld b,004h
bit4:
	ld a,c
	rl d
	jr c,nib_f
	ld a,00fh
nib_f:
	rld
	ld a,c
	rl d
	jr c,nib_2
	ld a,00fh
nib_2:
	rld
	inc hl
	djnz bit4
	ex de,hl
	pop hl
	inc hl
	pop bc
	djnz col_ea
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
	jr nc,a_4b
	ld a,004h
a_4b:
	inc hl
	ld (hl),a
; 6FFEh. Paint the bracket corners for blink_phase.
paint_corners:
	ld hl,corner_nw
	ld a,(blink_phase)
	and a
	ld c,0ffh
	jr nz,c_go2
	ld a,(phase)
	ld c,0cch
	dec a
	jr z,c_go2
	ld c,0aah
c_go2:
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
box_n:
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
	djnz box_n
	ret
; Northwest bracket, then the southeast one. Each is two rectangles.
corner_nw:
	defb 0c4h, 017h, 018h, 006h, 0c4h, 01dh, 006h, 012h
corner_se:
	defb 0e4h, 049h, 018h, 006h, 0f6h, 037h, 006h, 012h
; 705Ah. Snake's dot. State 11h returns. near_id keeps the saved point,
; which is where he stood outside the truck. Otherwise pos_y and pos_x
; are stored. The dot is red, only while bit 2 of tick is set, and
; edge_id leaves it off. dot_clear copies 2 by 1 back from the other page.
plot_snake:
	ld a,(player_state)
	cp 011h
	ret z
	ld a,(near_id)
	and a
	jr nz,have_p
	ld a,(pos_y)
	ld (radar_y),a
	ld a,(pos_x)
	ld (radar_x),a
have_p:
	ld de,(radar_y)
	call pos_radar
	ld de,0d72ah                    ; center cell of radar_origin
	add hl,de
	ld a,(dot_clear)
	and a
	jr nz,bc_21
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
bc_21:
	ld bc,00201h
	jp hmm_1
; 70A0h. The CE00h actors inside the nine screens. Fast pigeons, kind 18h,
; and naval mines are not dots. kind_guard_4f02 is not a dot while natasha_away is set. near_id cuts the walk from 24 slots to 20.
; On the zone map place must be 0. In a gfx_id room it must be 1,
; and kind_guard_4f08 is left out of those rooms, except gfx_id 18h.
plot_near:
	ld ix,actors
	ld a,(near_id)
	and a
	ld b,018h
	jr z,ce_n
	ld b,014h
ce_n:
	ld a,(ix+actor.kind)
	ld c,a
	and a
	jr z,ce_nx
	cp kind_pigeon_shadow
	jr z,ce_nx
	cp kind_trash_bag
	jr z,ce_nx
	cp kind_naval_mine
	jr z,ce_nx
	cp kind_guard_4f02
	jr nz,k_8
	ld a,(natasha_away)
	and a
	jr nz,ce_nx
k_8:
	ld a,(gfx_id)
	ld d,a
	and a
	ld a,(ix+guard.place)
	jr z,k_9
	dec a
	jr nz,ce_nx
	ld e,a
	ld a,(ix+actor.kind)
	cp kind_guard_4f08
	ld a,e
	jr nz,k_9
	ld a,d
	cp 018h                        ; 18h falls through with A still set
	jr nz,ce_nx
k_9:
	and a
	jr nz,ce_nx
	ld a,(cell0)
	sub (ix+actor.cell0)
	inc a
	cp 003h
	jr nc,ce_nx
	ld a,(cell1)
	sub (ix+actor.cell1)
	inc a
	cp 003h
	exx
	call c,plot_one
	exx
ce_nx:
	ld de,00040h
	add ix,de
	djnz ce_n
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
	jr c,adj_20
	ld c,001h
	ld a,(ix+actor.state)
	cp 020h
	ret nc
	ld a,(ix+actor.kind)
	cp boss_heli
	jr nz,adj_20
	ld a,(ix+actor.state)
	cp 003h
	jr c,adj_20
	ld a,d
	sub 020h
	ld d,a
	ld a,e
	sub 020h
	ld e,a
adj_20:
	push bc
	call pos_radar
	pop bc
	ld a,c
	and a
	jr z,sub_y
	ld a,h
	cp 012h
	jr c,sub_x
	sub 019h
	ld h,a
sub_x:
	ld a,l
	cp 012h
	jr c,sub_y
	sub 019h
	ld l,a
sub_y:
	push bc
	call load_cell
	pop bc
	ld a,l
	cp 016h
	ret c
	ld a,(dot_clear)
	and a
	jp nz,bc_21
	ld a,(vram_page)
	ld b,a
	ld a,c
	and a
	jr z,k_15
	ld a,(ix+actor.state)
	ld c,a
	ld a,(ix+actor.kind)
	cp boss_black_color
	jr z,k_36
	cp boss_red_blaster
	jr nz,k_15
	ld a,c
	cp 009h
	ret nc
	jr nz,k_15
k_36:
	ld a,c
	cp 003h
	jr nc,k_15
	ld d,b
	ld a,00ah                       ; red, the same dot as Snake
	jp plot_color
k_15:
	ld a,(ix+actor.kind)
	cp kind_camera
	jr nz,do_a
	ld a,(tick)
	and 004h                       ; the camera sprite is drawn on this bit
	ret z
do_a:
	ld a,b
	jp plot_white
; 71A6h. The actor's cell, then the radar cell that cell falls in.
load_cell:
	ld b,(ix+actor.cell0)
	ld c,(ix+actor.cell1)
; 71ACh. Add the origin of whichever of the nine cells this one is.
; North and west come out low, so the first word is the northwest cell.
add_origin:
	ld a,(cell0)
	cp b
	ld b,000h
	jr c,b_set
	ld b,003h
	jr z,b_set
	ld b,006h
b_set:
	inc b
	inc b
	ld a,(cell1)
	cp c
	jr c,b_y
	ex af,af'
	dec b
	ex af,af'
	jr z,b_y
	dec b
b_y:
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
	jr nz,k_5
	ld a,(ix+actor.kind)
	cp boss_night_sight
	ret z
k_5:
	ld a,(ix+actor.kind)
	cp boss_predator
	jr nz,k_7
	ld a,(ix+predator.unseen)
	and a
	ret nz
k_7:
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
	jr z,k_2
	cp boss_heli
	jp nz,plot_one
	ld a,(ix+actor.state)
	cp 004h
	jp nc,plot_one
	ld de,05000h
	jr draw_it
k_2:
	ld a,(ix+actor.pos_x)
	sub 010h
	ld d,a
	ld a,(ix+actor.pos_y)
	sub 030h
	ld e,a
draw_it:
	call pos_radar
	call load_cell
	ld a,(dot_clear)
	and a
	jp nz,bc_45
	ld bc,00307h
line_5:
	push hl
	push bc
	ld b,005h
	ld a,(vram_page)
	call line_y
	pop bc
	pop hl
	inc h
	djnz line_5
	ret
bc_45:
	ld bc,00405h
	jp hmm_1
; 7272h. A white dot at a fixed pixel in the east cell. cell1 must be 7.
; Room 26h, unless story_holly_free or story_holly_rescued is set. Room 2Ah, unless story_petro_met is set.
plot_fixed:
	ld a,(cell1)
	cp 007h
	ret nz
	ld a,(gfx_id)
	cp 02ah
	jr z,id_2a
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
do_mk:
	ld a,(vram_page)
	jp plot_white
id_2a:
	ld a,(story_flags+(story_petro_met>>3))
	and 080h>>(story_petro_met&7)
	ret nz
	ld hl,0ec34h
	jr do_mk
; 72A1h. Returns when gfx_id or car_phase is set. Pager 1 or 4 picks a 3 by 3 list from the cell and places each nonzero byte.
grid_pg:
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(car_phase)
	and a
	ret nz
	ld bc,(cell0)
	ld a,(pager_index)
	cp 004h
	jr z,pg_4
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
	ld hl,bank_38.tab_b6ad
	dec a
	jr z,use_hl
	ld hl,bank_38.tab_b6a8
	dec a
	jr z,use_hl
	ld hl,bank_38.tab_b6a3
	dec a
	jr z,use_hl
	ld hl,bank_38.tab_b6b2
	jr use_hl
pg_4:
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
	ld hl,bank_38.tab_b68f
	cp 001h
	jr z,use_hl
	ld hl,bank_38.tab_b68a
	jr nc,use_hl
	ld hl,bank_38.tab_b694
use_hl:
	ld a,b
	call add_hl_a
	ld b,003h
	ld d,000h
row_b:
	ld c,003h
col_c:
	ld a,(hl)
	and a
	jr z,nz_b
	push hl
	push de
	push bc
	call put_grid
	pop bc
	pop de
	pop hl
nz_b:
	inc hl
	inc d
	dec c
	jr nz,col_c
	inc hl
	inc hl
	djnz row_b
	ret
; 731Bh. Pager 1 uses the lists at B60Ch and B58Eh. Any other pager uses B492h or B510h, or the actor record when the byte is past 2. D selects the cell in radar_origin.
put_grid:
	ld a,(pager_index)
	dec a
	jr z,put_grid_skip
	ld a,(hl)
	dec a
	ld hl,bank_38.pixels_b492
	jr z,put_grid_skip2
	dec a
	ld hl,bank_38.pixels_b510
	jr nz,col_d8
	jr put_grid_skip2
put_grid_skip:
	ld a,(hl)
	dec a
	ld hl,bank_38.pixels_b60c
	jr z,put_grid_skip2
	ld hl,bank_38.pixels_b58e
put_grid_skip2:
	push de
	call clr_70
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
	call z,blit_e0
	pop af
	pop de
	xor 001h
; 735Dh. Returns when equipped_item is 2. Otherwise copies the 12h by 0Eh block at (E0h, A).
blit_e0:
	ex af,af'
	ld a,(equipped_item)
	cp 002h
	ret z
	ex af,af'
	rlca
	rlca
	rlca
	rlca
	ld hl,000e0h
	ld bc,0120eh
	jp lmmm
; 7372h. Clears 0Eh rows of 9 bytes at VRAM 7000h.
clr_70:
	ld de,07000h
	ld b,00eh
clr_70_loop:
	push bc
	ld bc,00009h
	xor a
	call vram_write
	ex de,hl
	ld bc,00080h
	add hl,bc
	ex de,hl
	pop bc
	djnz clr_70_loop
	ret
; 7389h. Zanzibar 4F screen 06h. Walks the 16 positions at tab_b709.
; The three indexes in the dummy_trio record are the actors, so they are
; not drawn. Each other spot gets a 2 by 4 mannequin and a wall stamp.
; D selects the cell in radar_origin. page_span 0 draws both pages.
col_d8:
	ld a,d
	ld (scratch),a
	call off_a
	ld c,(hl)
	inc hl
	inc hl
	ld d,(hl)
	inc hl
	inc hl
	ld e,(hl)
	ld a,(screen_id)
	cp 006h
	jr z,ff_3
	ld c,0ffh
	ld d,c
	ld e,c
ff_3:
	ld hl,bank_38.tab_b709
	ld b,010h
cell_i:
	push bc
	push de
	push hl
	ld a,b
	sub 010h
	neg
	cp c
	jr z,skip_i
	cp d
	jr z,skip_i
	cp e
	jr z,skip_i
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
	call z,page_a7
	pop af
	pop hl
	xor 001h
	call page_a7
	pop de
	ld a,d
	sub 008h
	ld d,a
	ld a,e
	sub 01fh
	ld e,a
	push de
	call scr6_bl
	pop hl
	call scr6_mk
skip_i:
	pop hl
	pop de
	pop bc
	inc hl
	inc hl
	djnz cell_i
	ret
; 73F8h. Binoculars return. Otherwise the point in HL is drawn on the page in A.
page_a7:
	ld d,a
	ld a,(equipped_item)
	cp equip_binoculars
	ld a,d
	ret z
	jp plot_white
; 7403h. Returns unless the screen is 6. Blits a 2 by 4 mannequin.
; The low bit of rand_byte picks cells_b6c1 or cells_b6c9.
scr6_bl:
	ld a,(screen_id)
	cp 006h
	ret nz
	ld hl,00200h
	ld (idx0),hl
	call rand_byte
	rra
	ld hl,bank_38.cells_b6c1
	jr c,tile_24
	ld hl,bank_38.cells_b6c9
; 741Bh. Blits B by C 8-pixel tiles from HL at DE. The entry sets B to 2 and C to 4.
tile_24:
	ld bc,00204h
row_4:
	push bc
	push de
col_2:
	ld a,(hl)
	call lmmm8_other
	inc hl
	ld a,d
	add a,008h
	ld d,a
	djnz col_2
	pop de
	pop bc
	ld a,e
	add a,008h
	ld e,a
	dec c
	jr nz,row_4
	ret
ids_16:
	defb 005h, 006h, 001h, 002h, 007h, 008h, 003h, 004h
	defb 009h, 00ah, 00dh, 00eh, 00fh, 00bh, 010h, 00ch
; 7445h. Binoculars return. Any screen but 6 returns. Otherwise the wall stamp.
scr6_mk:
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	ld a,(screen_id)
	cp 006h
	ret nz
; 7451h. Three rows of two cells of 80h, from the mannequin's top-left.
; HL is left on the second cell, so adding 17h steps one row down.
; On this screen a cell below 81h is blocked at lim0, and 80h is.
map_80:
	call map_addr
	ld bc,00380h
pair_i:
	ld (hl),c
	inc hl
	ld (hl),c
	ld a,017h
	call add_hl_a
	djnz pair_i
	ret
; 7462h. Zanzibar 4F screen 06h enters col_d8. Pager 1 draws the
; screen-8 or screen-0Dh list. 0746Bh is the pager 1 entry.
pic_pg:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	jr z,pg_4b
	dec a
	ret nz
; 746Bh. The pager 1 part.
pic_pg1:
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
	jr z,scr_8
	cp 00dh
	ret nz
; Screen 0Dh. Five figures. C+1 is how many leading ones use cells_b6d9.
	ld hl,bank_38.tab_b729
	ld bc,00501h
	jr pic_i
; Screen 08h. Ten figures, five with cells_b6d9 and then five with cells_b6d1.
scr_8:
	ld hl,bank_38.tab_b733
	ld bc,00a04h
; B counts the figures. C counts down, and the picture changes once it wraps.
pic_i:
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	push bc
	push hl
	push de
	ld a,c
	rla
	ld hl,bank_38.cells_b6d1
	jr c,list_c
	ld hl,bank_38.cells_b6d9
list_c:
	call tile_24
	pop hl
	call map_80
	pop hl
	pop bc
	dec c
	djnz pic_i
	ret
pg_4b:
	ld a,(screen_id)
	cp 006h
	ret nz
	ld d,004h
	jp col_d8
; 74BCh. Counts the byte after mark_box_rec. Bit 6 clear opens the box. The count hitting 0 closes it.
box_tick:
	ld hl,mark_box_rec
	ld a,(hl)
	and a
	ret z
	and 040h
	jr z,open_bx
	ld a,(hl)
	inc hl
	dec (hl)
	dec hl
	ret nz
; 74CBh. Clears mark_box_rec and box_on. Restores the saved rectangle when the cells match and the low 6 bits were 1.
box_run:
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
	jp nz,rest_b
	ld hl,0c080h
	ld bc,01010h
	jp hmmm_from_other
open_bx:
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
	jr nz,box_n1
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
box_n1:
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
	jr c,wide_b
	ld b,038h
wide_b:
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
tile_i:
	ld a,(hl)
	ld c,a
	inc c
	ret z
	call tile_blit
	ld a,d
	add a,008h
	ld d,a
	jr tile_i
rest_b:
	rla
	ld b,05ah
	jr c,rest_w
	ld b,03ah
rest_w:
	ld hl,000e0h
	ld c,00ch
	ld a,(vram_page)
	rlca
	rlca
	jp hmmm
; 758Dh. Closes an open box, then sets box_on and arms mark_box_rec from IX with type 1 and a delay of 10h.
box_new:
	ld hl,mark_box_rec
	ld a,(hl)
	and a
	push hl
	call nz,box_run
	pop hl
	ld a,001h
	ld (box_on),a
	ld (hl),a
	inc hl
	ld (hl),010h
	inc hl
	ld a,(ix+actor.pos_y)
	sub 028h
	jr nc,x_ok
	xor a
x_ok:
	ld (hl),a
	ld e,a
	inc hl
	ld a,(ix+actor.pos_x)
	cp 080h
	ld c,004h
	jr c,y_hi
	ld c,0ech
y_hi:
	add a,c
	ld (hl),a
	ld d,a
	inc hl
	ld bc,(cell0)
	ld (hl),c
	inc hl
	ld (hl),b
	ret
; 75C3h. Arms mark_box_rec from B and C when it is empty. B of 8 keeps the position already in DE.
box_set:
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
	jr z,have_e
	ld e,(ix+actor.pos_y)
	ld d,(ix+actor.pos_x)
have_e:
	ld a,e
	sub 030h
	jr nc,x_cl
	xor a
x_cl:
	ld e,a
	ld (hl),e
	inc hl
	ld a,b
	rla
	ld c,02ch
	jr c,y_lo
	ld c,01ch
y_lo:
	ld a,d
	and 0feh
	sub c
	ld d,000h
	jr c,y_ok
	ld d,068h
	cp d
	jr nc,y_ok
	ld d,a
y_ok:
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
; 7688h. Returns when seq_id or the handler is 4, or tile_kind is 2 or more. Runs the op_id handlers under bank 3Fh.
snake_colors_step_a:
	ld a,(seq_id)
	cp 004h
	ret z
	ld a,(player_state)
	cp 004h
	ret z
	call hide_2
	ld a,(tile_kind)
	cp 002h
	ret nc
step_run:
	xor a
	ld (pose_dy),a
	call page_a000_3f
	call op_a
	call spr_78
	call mov_40
	call blink_da
	call gap_20
	call spr_sh
	call set_28
	call add_spr
	call jolt_draw
	call roll_da
	jp after_123_6000_0c
; 76C5h. Dispatches op_id through the 15 words at op_jt.
op_a:
	ld a,(op_id)
	call dispatch_a
op_jt:
	defw spr_u, spr_u, hold_u, spr_3, hold_s, spr_5, spr_5, spr_7
	defw dir_s, spr_9, z_mv, pos_18, spr_b2, clr_dc, id_sp
; 76E9h. Returns when the handler is 4 or tile_kind is 2 or more. Runs the second op_id table under bank 3Fh.
snake_colors_step_b:
	ld a,(player_state)
	cp 004h
	ret z
	call alt_bar
	ld a,(tile_kind)
	cp 002h
	ret nc
	call page_a000_3f
	call op_b
	call one_bar
	jp after_123_6000_0c
; 7704h. Dispatches op_id through the 15 words at op_b_jt.
op_b:
	ld a,(op_id)
	call dispatch_a
op_b_jt:
	defw bar_d0, bar_dc, hold_b, lbar_3, lbar_h, b4_w, b4_w2, lbar_7
	defw xy_op, y_dir, mv_b, y_c9, bar_17, op_ret, rec_bar
; 7728h. Places the sprite, then unpacks the pattern for op_id.
spr_u:
	call put_spr
	jp unp_op
; 772Eh. Adds dir and step_frame to D0h and copies the bar.
bar_d0:
	ld l,0d0h
	call add_l
; 7733h. Copies an 80h by 1 bar at Y F0h. tile_kind selects X 0 or X 1.
wipe_f0:
	ld h,000h
	ld a,(tile_kind)
	or a
	jr nz,y_f0
	ld de,001f0h
	ld a,007h
	jp ymmm
y_f0:
	ld de,000f0h
x_f0:
	ld bc,08001h
	ld a,007h
	jp hmmm
; 774Eh. Adds dir times 3 and step_frame to L.
add_l:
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
; 775Dh. Places the sprite at pos_y minus 20h and pos_x minus 8. tile_kind 0 places two more.
put_spr:
	ld a,(pos_y)
	sub 020h
	ld e,a
y_sub:
	ld a,(pos_x)
	sub 008h
	jr nc,y_clp
	xor a
y_clp:
	ld d,a
	call pat_adj
	ld hl,sprite_attr
	ld c,000h
	call put_sprite
	call put_edc
	ld a,(tile_kind)
	or a
	ret nz
	ld a,e
	add a,010h
	ld e,a
	call put_edc
	jp put_edc
; 7789h. Nudges the sprite when weapon_used is set, the handler is 1, and equipped_weapon is 3, 5, or 6.
pat_adj:
	ld a,(weapon_used)
	or a
	ret z
	ld a,(player_state)
	dec a
	ret nz
	ld a,(equipped_weapon)
	cp 003h
	jr c,dir_go
	cp 005h
	jr z,dir_go
	cp 006h
	ret nz
dir_go:
	ld a,(dir)
	dec a
	call dispatch_a
	defw p0_inc, p0_dec, p1_inc, p1_dec
; 77B0h. Adds 1 to the pos_y axis of the sprite.
p0_inc:
	inc e
	ret
; 77B2h. Subtracts 1 from the pos_y axis of the sprite.
p0_dec:
	dec e
	ret
; 77B4h. Adds 1 to the pos_x axis of the sprite.
p1_inc:
	inc d
	ret
; 77B6h. Subtracts 1 from the pos_x axis of the sprite.
p1_dec:
	dec d
	ret
; 77B8h. Unpacks the pattern list op_id selects at B1CCh.
unp_op:
	ld a,(op_id)
	ld hl,bank_3e_3f.snake_color_ids
	call lookup_word
; 77C1h. Indexes HL by dir and step_frame.
dir_ix:
	ld a,(dir)
dec_d:
	dec a
	call mul6
	jr unp_b
; 77CAh. Adds A times 6 and step_frame times 2 to HL.
mul6:
	add a,a
	ld b,a
	add a,a
	add a,b
	ld b,a
	ld a,(step_frame)
	add a,a
	add a,b
	jp add_hl_a
; 77D7h. Unpacks the byte at HL through the list at B620h, then one more list 20h bytes later.
unp_a:
	ld de,unpack_buf
	push hl
	push de
	ld a,(hl)
	ld hl,bank_3e_3f.snake_colors_b
	jr unp_go
; 77E2h. Unpacks the byte at HL through the list at B282h, then one more list 20h bytes later.
unp_b:
	ld de,unpack_buf
	push hl
	push de
	ld a,(hl)
	ld hl,bank_3e_3f.snake_colors_a
unp_go:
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
; 7805h. Adds dir and step_frame to DCh and copies the bar.
bar_dc:
	ld l,0dch
	call add_l
	jp wipe_f0
; 780Dh. The held pose uses hold_s. Otherwise places the sprite and unpacks op_id.
hold_u:
	ld a,(hold)
	or a
	jp nz,hold_s
	call spr_alt
	jp unp_op
; 781Ah. The held pose uses lbar_h. Otherwise adds dir and step_frame to E8h and copies the bar.
hold_b:
	ld a,(hold)
	or a
	jp nz,lbar_h
	ld l,0e8h
	call add_l
	jp wipe_f0
; 7829h. Places the sprite 10h or 18h back from the position. hold and dir pick the pair.
spr_alt:
	ld a,(hold)
	or a
	jr nz,hold_y
	ld a,(dir)
	cp 003h
	jp c,put_spr
	jr x_10
hold_y:
	ld a,(pose_id)
	cp 003h
	jr nc,y_18
	ld a,(pos_y)
	sub 018h
	ld e,a
	jp y_sub
y_18:
	ld a,(pos_y)
	sub 018h
	ld e,a
	jr y_10b
x_10:
	ld a,(pos_y)
	sub 010h
	ld e,a
y_10b:
	ld a,(pos_x)
	sub 010h
	ld d,a
	ld hl,sprite_attr
	ld c,000h
	push de
	ld a,d
	cp 0f0h
	jr c,x_ok2
	ld e,0e0h
x_ok2:
	call put_sprite
	call put_edc
	pop de
	ld a,d
	add a,010h
	ld d,a
	call put_edc
	jp put_edc
; 787Bh. Places the sprite, then unpacks the list pose_id selects.
spr_3:
	call put_spr
	jp unp_17
; 7881h. Copies the bar at the X cb17 selects.
lbar_3:
	call l_17
	jp wipe_f0
; 7887h. Returns an X in L from pose_id. Values below 0Dh and from 0Dh up use different bases.
l_17:
	ld a,(pose_id)
	cp 00dh
	jr nc,l_hi
	sub 005h
	add a,0f4h
	ld l,a
	ret
l_hi:
	sub 00dh
	add a,0cch
	ld l,a
	ret
unp_17:
	ld a,(pose_id)
	call off_9
	jp unp_b
; 78A3h. Points HL at B26Ah plus A minus 9, times 2.
off_9:
	ld hl,bank_3e_3f.snake_ids_b26a
	sub 009h
	add a,a
	jp add_hl_a
; 78ACh. Places the held sprite and unpacks the list pose_id selects.
hold_s:
	call put_spr
	jp held_u
; 78B2h. Copies the bar at the X the held pose_id selects.
lbar_h:
	call l_17
	jp wipe_f0
held_u:
	ld a,(pose_id)
	ld hl,bank_3e_3f.snake_ids_b25a
	cp 00dh
	jr c,ix_5
	sub 00dh
	add a,009h
ix_5:
	sub 005h
	add a,a
	call add_hl_a
	jp unp_b
; 78CFh. Places the sprite, then unpacks the list the handler and pose_id select.
spr_5:
	call put_spr
	jp unp_4
; 78D5h. Copies the bar at the X the four bytes at byte_4a select.
b4_w:
	ld hl,byte_4a
	call byte_l
	jp wipe_f0
; 78DEh. Returns the byte at HL plus pose_id minus 1 in L.
byte_l:
	ld a,(pose_id)
	dec a
	call add_hl_a
	ld l,(hl)
	ret
byte_4a:
	defb 0d1h, 0d4h, 0d7h, 0dah
unp_4:
	ld a,(pose_id)
	ld hl,bank_3e_3f.snake_color_ids_4
	call off_h
	jp unp_b
; 78F7h. Looks up the handler in the table at HL, then adds pose_id minus 1, times 2.
off_h:
	ld b,a
	ld a,(player_state)
	call lookup_word
	ld a,b
	dec a
	add a,a
	jp add_hl_a
; 7904h. Copies the bar at the X the four bytes at byte_4b select.
b4_w2:
	ld hl,byte_4b
	call byte_l
	jp wipe_f0
byte_4b:
	defb 0ddh, 0e0h, 0e3h, 0e6h
; 7911h. Places the sprite, then unpacks the list pose_id selects at B25Ah.
spr_7:
	call put_spr
	jp unp_7
; 7917h. Copies the bar at X = pose_id plus EFh.
lbar_7:
	call l_ef
	jp wipe_f0
; 791Dh. Returns pose_id plus EFh in L.
l_ef:
	ld a,(pose_id)
	add a,0efh
	ld l,a
	ret
unp_7:
	ld a,(pose_id)
	call off_b2
	jp unp_b
; 792Dh. Points HL at B25Ah plus A minus 1, times 2.
off_b2:
	ld hl,bank_3e_3f.snake_ids_b25a
	dec a
	add a,a
	jp add_hl_a
; 7935h. Saves dir at scratch, places the sprite, and unpacks the dir's list.
dir_s:
	ld a,(dir)
	ld (scratch),a
	call put_spr
	jr unp_d
; 7940h. Builds a point from dir and pose_id, then copies the bar and a column.
xy_op:
	call xy_hl
	call h_f0
	jp y_80
; 7949h. Returns a point in HL from dir and pose_id. pose_id of 1 uses FCh or FDh.
xy_hl:
	ld a,(dir)
	ld (scratch),a
	ld a,(pose_id)
	dec a
	jr nz,l_f8
	ld l,0fch
	ld a,(scratch)
	cp 003h
	jr c,h_80
	inc l
h_80:
	ld h,080h
	ld a,(scratch)
	rra
	ret nc
	ld h,000h
	ret
l_f8:
	ld h,000h
	ld a,(scratch)
	dec a
	add a,0f8h
	ld l,a
	ret
; 7973h. Copies an 80h by 1 bar at (0, F0h).
h_f0:
	ld de,000f0h
do_hm:
	ld bc,08001h
	ld a,007h
	jp hmmm
y_80:
	ld a,(scratch)
	add a,0f7h
	ld l,a
	ld h,080h
	ld de,001f0h
	ld a,007h
	jp ymmm
unp_d:
	ld a,(pose_id)
	ld hl,bank_3e_3f.snake_ids_b272
	dec a
	jr z,hl_26
	ld hl,bank_3e_3f.snake_ids_b26a
hl_26:
	call off_d8
	jp unp_b
; 79A0h. Adds scratch minus 1, times 2, to HL.
off_d8:
	ld a,(scratch)
	dec a
	add a,a
	jp add_hl_a
; 79A8h. Places the sprite, then unpacks the list dir selects.
spr_9:
	call put_spr
	jr unp_9
; 79ADh. Copies a column at the X dir selects, then the bar.
y_dir:
	call h_fe
	call h_f0
	ld hl,080d0h
	call add_l
	ld de,001f0h
	ld a,007h
	jp ymmm
; 79C1h. Returns FEh or FFh in L and 0 or 80h in H from dir.
h_fe:
	ld a,(dir)
	ld l,0feh
	cp 003h
	jr c,h_00
	inc l
h_00:
	ld h,000h
	rra
	ret c
	ld h,080h
	ret
unp_9:
	ld a,(dir)
	call off_27
	jp unp_b
; 79DBh. Points HL at B27Ah plus A minus 1, times 2.
off_27:
	ld hl,bank_3e_3f.snake_ids_b27a
	dec a
	add a,a
	jp add_hl_a
; 79E3h. Copies the bar. moved clear then copies the dir's strip.
mv_b:
	call v_c8
	ld a,(moved)
	or a
	ret nz
	jp v_word
; 79EEh. Clears the pattern bytes. moved clear then places the sprite and clears two colors.
z_mv:
	call z_pat
	ld a,(moved)
	or a
	jr nz,spr_mv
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
	jr z,e_2
	inc a
e_2:
	add a,b
	ld e,a
	call put_sprite
	call put_edc
	dec d
	pop af
	add a,010h
	ld e,a
	call put_edc
	jp put_edc
spr_mv:
	ld hl,sprite_attr
	ld a,(pos_y)
	sub 010h
	ld e,a
	ld a,(pos_x)
	sub 008h
	ld d,a
	ld c,000h
	call put_sprite
	call put_edc
	ld a,0e0h
	ld (hl),a
	inc l
	inc l
	inc l
	inc l
	ld (hl),a
	ret
; 7A45h. Copies an 80h by 1 bar from (0, C8h) or (80h, C8h). step_frame of 1 selects 80h.
v_c8:
	ld l,0c8h
	ld h,080h
	ld a,(step_frame)
	dec a
	jr z,h_00b
	ld h,000h
h_00b:
	ld de,000f0h
hmm_80:
	ld bc,08001h
	ld a,007h
	jp hmmm
; 7A5Ch. Copies an 80h by 1 bar from the word dir and step_frame select in bar_w.
v_word:
	ld a,(dir)
ix_dw:
	dec a
	add a,a
	ld b,a
	add a,a
	add a,b
	ld b,a
	ld a,(step_frame)
	add a,a
	add a,b
	ld hl,bar_w
	call add_hl_a
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld de,080f0h
	jr hmm_80
; 7A79h. Clears two or three pattern bytes at E920h and at E930h. step_frame of 1 clears two.
z_pat:
	ld hl,bank_3e_3f.snake_ids_b242
	call dir_ix
	ld hl,0e920h
	call z_3
	ld hl,0e930h
; 7A88h. Clears the byte at HL and the next one. step_frame above 1 clears one more.
z_3:
	ld (hl),000h
	inc l
	ld (hl),000h
	ld a,(step_frame)
	dec a
	ret z
	inc l
	ld (hl),000h
	ret
dir_26:
	ld hl,bank_3e_3f.snake_ids_b26a
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	jp unp_b
bar_w:
	defb 0d0h, 080h, 0d1h, 080h, 0d2h, 080h, 0d3h, 080h, 0d4h, 080h, 0d5h, 080h
	defb 0d6h, 080h, 0d7h, 080h, 0d8h, 080h, 0d9h, 080h, 0dah, 080h, 0dbh, 080h
; 7ABCh. Places the sprite 18h above pos_y, then paints the 0Bh 4Ch 03h 4Ch pattern.
pos_18:
	ld a,(pos_y)
	sub 018h
	ld e,a
	call y_sub
	jr pat_0b
; 7AC7h. Copies the column at (C9h, 1F0h).
y_c9:
	ld hl,000c9h
	ld de,001f0h
	ld a,007h
	jp ymmm
; 7AD2h. Places one sprite at pos_y minus 10h and pos_x plus 8.
fr_bar:
	ld a,(pos_y)
	sub 010h
	ld e,a
	ld a,(pos_x)
	add a,008h
	ld hl,sprite_attr+010h
	ld c,010h
	jp put_sprite
; 7AE5h. Paints 0Bh, 4Ch, 03h, and 4Ch across sprite_color.
pat_0b:
	ld de,sprite_color+1
	ld hl,sprite_color
	ld (hl),00bh
	call copy_f
	ld (hl),04ch
	call copy_f
	ld (hl),003h
	call copy_f
	ld (hl),04ch
; 7AFCh. Copies 0Fh bytes from DE to HL and steps both past the following byte.
copy_f:
	ld bc,0000fh
	ldir
	inc hl
	inc de
	ret
; 7B04h. Copies the bar, then the strip pose_id selects.
bar_17:
	call v_c8
	ld a,(pose_id)
	jp ix_dw
; 7B0Dh. Places the sprite, then unpacks the list pose_id selects at B242h.
spr_b2:
	call put_spr
	ld hl,bank_3e_3f.snake_ids_b242
	ld a,(pose_id)
	jp dec_d
; 7B19h. Fills 10h sprite-attribute bytes with E0h.
clr_dc:
	ld hl,sprite_attr
	ld a,0e0h
	ld bc,0000fh
	jp fill_with
; 7B24h. Copies the bar from the word landing_pic selects, then the strip at 80C7h.
rec_bar:
	call rec_4a
	call h_f0
	jp bar_c7
; 7B2Dh. Places the sprite at pos_y and pos_x, then unpacks the list landing_pic selects.
id_sp:
	ld hl,sprite_attr
	ld a,(pos_y)
	ld e,a
	ld a,(pos_x)
	ld d,a
	ld c,000h
	call put_sprite
	call put_edc
	ld a,e
	add a,010h
	ld e,a
	call put_edc
	call put_edc
	ld a,(landing_pic)
	ld hl,bank_3e_3f.snake_ids_b1d8
	add a,a
	call add_hl_a
	jp unp_a
; 7B57h. Returns the word landing_pic selects at rec_w.
rec_4a:
	ld a,(landing_pic)
	ld hl,rec_w
	jp lookup_word
rec_w:
	defb 0c5h, 000h, 0c5h, 080h, 0c6h, 000h, 0c6h, 080h, 0c7h, 000h
bar_c7:
	ld hl,080c7h
	ld de,080f0h
	jp do_hm
; 7B73h. Copies 40h bytes from E900h to sprite_color unless op_id is 0Bh.
mov_40:
	ld a,(op_id)
	cp 00bh
	ret z
	ld hl,unpack_buf
	ld de,sprite_color
	ld bc,00040h
	ldir
; 7B84h. Returns.
op_ret:
	ret
; 7B85h. Returns when equipped_item is 2 and pan_moved is set, or tile_kind is below 2. Copies the bar. tick bit 2 picks the X.
alt_bar:
	ld a,(equipped_item)
	cp 002h
	jr nz,kind_2
	ld a,(pan_moved)
	or a
	ret nz
kind_2:
	ld a,(tile_kind)
	or a
	ret z
	dec a
	ret z
	ld hl,080cah
	ld a,(tick)
	rra
	rra
	jr c,hl_cb
	ld hl,000cbh
hl_cb:
	ld de,000f0h
	ld bc,08001h
	ld a,007h
	jp hmmm
; 7BB0h. Returns on the same tests as alt_bar. Places the sprite and fills two color rows with 7 and 0Fh.
hide_2:
	ld a,(equipped_item)
	cp 002h
	jr nz,go_2
	ld a,(pan_moved)
	or a
	ret nz
go_2:
	ld a,(tile_kind)
	or a
	ret z
	dec a
	ret z
	call spr_e0
	ld hl,sprite_color
	ld bc,0000fh
	ld a,007h
	call fill_with
	inc hl
	ld bc,0000fh
	ld a,00fh
	jp fill_with
; 7BDAh. Places the sprite 10h and 8 back from the position and writes E0h over two attributes.
spr_e0:
	ld a,(pos_y)
	sub 010h
	ld e,a
	ld a,(pos_x)
	sub 008h
	ld d,a
	ld hl,sprite_attr
	ld c,000h
	call put_sprite
	call put_edc
	ld a,0e0h
	ld (hl),a
	inc l
	inc l
	inc l
	inc l
	ld (hl),a
	ret
; 7BFAh. Returns unless tile_kind is 1. Clears a bar and copies the column. tick bit 2 picks the X.
one_bar:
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
	jr c,h_40
	ld h,040h
h_40:
	ld de,080f0h
	ld bc,04001h
	ld a,007h
	jp hmmm
; 7C25h. Returns unless tile_kind is 1. Shifts one sprite by 10h and fills a color row with 7.
spr_sh:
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
clr_at:
	ld hl,sprite_attr
	ld a,0e0h
	ld bc,0000fh
	jp fill_with
; 7C5Eh. When on_swamp is set, stores 20h minus expose at pose_dy.
gap_20:
	ld a,(on_swamp)
	or a
	ret z
	ld a,(expose)
	ld b,a
	ld a,020h
	sub b
	ld (pose_dy),a
	ret
; 7C6Eh. Adds C to the four sprite bytes at DC00h.
add_spr:
	ld a,(pose_dy)
	ld c,a
add_lp:
	ld hl,sprite_attr
	ld de,00004h
	ld b,004h
spr_i:
	ld a,(hl)
	add a,c
	ld (hl),a
	add hl,de
	djnz spr_i
	ret
; 7C81h. When jolt_on is set, subtracts 8 from the four sprite bytes.
jolt_draw:
	ld a,(jolt_on)
	or a
	ret z
	ld c,0f8h
	jr add_lp
; 7C8Ah. Scrolls the sprite colors from expose_side and expose. Dir 3 or 4 with op_id 2 and hold clear blanks them.
roll_da:
	ld hl,expose_side
	ld a,(hl)
	or a
	ret z
	ld a,(op_id)
	cp 002h
	jr nz,wide_c
	ld a,(hold)
	or a
	jr nz,wide_c
	ld a,(dir)
	cp 003h
	jr nc,clr_3f
wide_c:
	ld a,(expose)
	cp 020h
	ret z
	ld b,a
	ld a,020h
	sub b
	ld c,a
	ld b,000h
	sub 010h
	jr c,c_lo
	jr z,c_lo
	ld b,a
c_lo:
	ld a,(hl)
	dec a
	jr nz,roll_l
	jr roll_r
roll_l:
	jr roll_l2
clr_3f:
	ld hl,sprite_color
	ld bc,0003fh
	jp fill_byte
roll_r:
	push bc
	ld b,000h
	ld hl,sprite_color
	ld de,sprite_color+1
	ld (hl),000h
	dec c
	jr z,row_10
	ldir
row_10:
	pop bc
	push bc
	ld b,000h
	ld hl,sprite_color+010h
	ld de,sprite_color+011h
	ld (hl),000h
	dec c
	jr z,row_20
	ldir
row_20:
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
	jr z,row_30
	ldir
row_30:
	pop bc
	ld hl,sprite_color+030h
	ld de,sprite_color+031h
	ld (hl),000h
	dec c
	ret z
	ldir
	ret
roll_l2:
	push bc
	ld b,000h
	ld hl,sprite_color+02fh
	ld de,sprite_color+02eh
	ld (hl),000h
	dec c
	jr z,row_3f
	lddr
row_3f:
	pop bc
	push bc
	ld b,000h
	ld hl,sprite_color+03fh
	ld de,sprite_color+03eh
	ld (hl),000h
	dec c
	jr z,row_0f
	lddr
row_0f:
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
	jr z,row_1f
	lddr
row_1f:
	pop bc
	ld hl,sprite_color+01fh
	ld de,sprite_color+01eh
	ld (hl),000h
	dec c
	ret z
	lddr
	ret
; 7D51h. Blanks the sprite colors while scene_id and pickup_box_on are clear and the discard_mode or hurt_flash blink is on.
blink_da:
	ld a,(scene_id)
	or a
	ret nz
	ld a,(pickup_box_on)
	or a
	ret nz
	ld a,(discard_mode)
	or a
	jr z,no_4b
	ld a,(tick)
	rra
	ret c
	jr do_z
no_4b:
	ld hl,hurt_flash
	ld a,(hl)
	or a
	ret z
	inc hl
	ld a,(hl)
	rra
	ret c
do_z:
	ld hl,sprite_color
	ld bc,0003fh
	jp fill_byte
; 7D7Bh. When in_jungle is set, stores 10h at pose_dy and arms expose_side. op_id 2 with hold clear uses a zero count.
set_28:
	ld a,(in_jungle)
	or a
	ret z
	ld a,010h
	ld (pose_dy),a
	ld bc,00210h
	ld a,(hold)
	or a
	jp nz,bc_10
	ld a,(op_id)
	cp 002h
	jr nz,bc_10
	ld bc,00200h
bc_10:
	ld hl,expose_side
	ld (hl),b
	inc l
	ld (hl),c
	ret
; 7DA0h. When discard_mode is set, places the sprite at DC78h and paints 0Ah and 0Bh at DBE0h.
spr_78:
	ld hl,discard_mode
	ld a,(hl)
	or a
	ret z
	inc l
	inc l
	ld c,0f0h
	ld a,(hl)
	or a
	jr z,have_c
	ld c,0f8h
have_c:
	ld hl,sprite_attr+078h
	ld a,(pos_y)
	sub 028h
	ld e,a
	ld a,(pos_x)
	sub 008h
	ld d,a
	call put_sprite
	call put_edc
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
; 7DDCh. Walks the 18h actors at CE00h. kind_guard_4f02 is not drawn while natasha_away is set. A kind that passes the bank-4 test is drawn as sprites.
; The picture is the word at A808h. anthem_hold set and gfx_id 02h, with a nonzero
; frame, draws offset 0: the first frame of that list, facing forward with
; the arms at the sides. A zero frame keeps the stride already in A.
actors_draw:
	ld ix,actors
	ld b,018h
act_i:
	push bc
	ld a,(ix+actor.kind)
	ld c,a
	and a
	jr z,act_nx
	cp kind_guard_4f02
	jr nz,k_ok
	ld a,(natasha_away)
	and a
	jr nz,act_nx
k_ok:
	call try_80
	jr c,act_nx
	call bank_04_05.actor_cell
	jr nz,act_nx
	ld a,c
	ld hl,bank_38.lists_a80a-2
	call lookup_word
	ld a,(hl)
	add a,a
	ld c,a
	inc hl
	ld a,(ix+actor.frame)
	and a
	jr z,do_82
	ld b,a
	ld a,(anthem_hold)
	and a
	jr z,use_f
	ld a,(gfx_id)
	cp 002h
	ld a,000h
	jr z,do_82
use_f:
	xor a
add_f:
	add a,c
	djnz add_f
do_82:
	call add_hl_a
	call bank_04_05.sprite_slots_addr
	call row_12
act_nx:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz act_i
	ret
; 7E35h. Calls 806Fh in bank 4 and keeps BC.
try_80:
	push bc
	call call_04
	pop bc
	ret
; 7E3Bh. Pages bank 4 at 8000h, calls bank_04_05.place_test_keep, and pages the saved bank back.
call_04:
	ld a,(bank_8000)
	push af
	call page_8000_04
	call bank_04_05.place_test_keep
	pop bc
	ld a,b
	push af
	jp page_8000
; 7E4Bh. Draws from the sprite_slots at DE. 0 ends the list. shake counts down here.
row_12:
	ld a,(ix+guard.shake)
	and a
	jr z,t_z
	dec (ix+guard.shake)
t_z:
	ld b,012h
spr_i2:
	ld a,(de)
	and a
	ret z
	push bc
	push de
	call one_spr
	pop de
	pop bc
	inc e
	djnz spr_i2
	ret
; 7E64h. One sprite. The fifth of the nude man is his black dot (dot_sprite).
one_spr:
	dec a
	ld c,a
	add a,a
	add a,a
	ld de,sprite_attr+028h
	add a,e
	ld e,a
	ld a,c
	cp 004h
	jr nz,not_4
	ld a,(ix+actor.kind)
	cp 00bh
	jp z,dot_sprite
not_4:
	ld a,(hl)
	exx
	ld hl,bank_38.offsets_a7ee
	call lookup_word
	ld a,l
	exx
	add a,(ix+actor.pos_y)
	cp 0f0h
	jr nc,x_cl2
	cp 0b4h
	jr c,x_cl2
	ld a,0e0h
x_cl2:
	push bc
	call shake_y
	pop bc
	ld (de),a
	inc e
	exx
	ld a,h
	exx
	add a,(ix+actor.pos_x)
	cp 0b1h
	jr c,y_ok2
	push af
	dec e
	ld a,0e0h
	ld (de),a
	inc e
	pop af
y_ok2:
	ld (de),a
	inc e
	inc hl
	ld a,(hl)
	ld (de),a
	inc hl
	ret
; 7EB0h. Shakes a guard who was hit: adds shake_tab[shake] to the Y. Not from kind 10h
; up.
shake_y:
	ld b,a
	cp 0e0h
	ret z
	ld a,(ix+guard.shake)
	and a
	jr z,shake_none
	ld c,a
	ld a,(ix+actor.kind)
	cp 010h
	jr nc,shake_none
	push hl
	ld hl,shake_tab
	ld a,c
	call add_hl_a
	ld a,(hl)
	pop hl
	add a,b
	ret
shake_none:
	ld a,b
shake_tab:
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
	jr c,n_lo
	sub 01fh
	neg
n_lo:
	and 00fh
	ld hl,dot_swing_tab
	call add_hl_a
	ld a,(hl)
	pop hl
	ret
dot_swing_tab:
	defb 000h, 000h, 000h, 000h, 001h, 001h, 002h, 002h
	defb 003h, 004h, 005h, 005h, 006h, 006h, 007h, 007h
; 7F25h. Pages bank 38, reads one beam rectangle, counts beam_step up
; unless it is FFh, and pages bank 07.
page_38:
	call page_a000_38
	exx
	call pick_a6
	exx
	push hl
	ld hl,beam_step
	ld a,(hl)
	cp 0ffh
	jr z,no_ff
	inc (hl)
no_ff:
	pop hl
	jp page_a000_07
; 7F3Bh. One beam rectangle per beam_step. Pager 3 matches screen_id
; against screens_a5ea. gfx 0Dh uses idx_list_a623. gfx 31h cell1 6
; (room 31 screen 1) uses idx_list_a60d. cell1 8 (screen 3) uses
; idx_list_a618. No match stores FFh at beam_step. Returns E = Y,
; D = X, L = len_y, H = len_x.
pick_a6:
	ld a,(pager_index)
	cp 003h
	jr nz,not_3
	ld b,000h
	ld a,(screen_id)
	ld hl,bank_38.screens_a5ea
scr_i:
	cp (hl)
	jr z,got_s
	inc hl
	inc b
	ld c,a
	ld a,b
	cp 003h
	ld a,c
	jr c,scr_i
	jr no_rec
got_s:
	ld hl,bank_38.idx_words_a5ed
	ld a,b
	call lookup_word
rec_i:
	ld a,(beam_step)
	call add_hl_a
	ld a,(hl)
	cp 0ffh
	jr z,no_rec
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
not_3:
	ld hl,bank_38.idx_list_a623
	ld a,(gfx_id)
	cp 00dh
	jr z,rec_i
	ld hl,bank_38.idx_list_a60d
	cp 031h
	jr nz,no_rec
	ld a,(cell1)
	cp 006h
	jr z,rec_i
	ld hl,bank_38.idx_list_a618
	cp 008h
	jr z,rec_i
no_rec:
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
