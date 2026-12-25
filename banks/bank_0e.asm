; Bank 0E at A000h. page_a000_0e maps this window.
; Palettes for the ending in bank 0D, which is mapped at 8000h with this bank.
; set_colors records: index, R<<4|B, G, and FFh ends each list.
; The first bytes are the end of bank_0d.ending_pal_heli.
	defb 004h
	defb 006h,030h,002h
	defb 007h,077h,007h
	defb 008h,070h,000h
	defb 009h,070h,003h
	defb 00ah,044h,004h
	defb 00bh,070h,005h
	defb 00dh,033h,003h
	defb 00eh,022h,002h
	defb 00fh,000h,000h
	defb 0ffh
; A01Dh. The palette of the staff_roll steps in bank 0D.
ending_pal_sunset:
	defb 001h,040h,002h
	defb 002h,050h,002h
	defb 003h,060h,002h
	defb 004h,070h,000h
	defb 005h,005h,000h
	defb 006h,070h,003h
	defb 007h,077h,007h
	defb 008h,070h,004h
	defb 009h,070h,006h
	defb 00ah,073h,007h
	defb 00bh,007h,000h
	defb 0ffh
; A03Fh. Slide 0Bh.
cast_pal_11:
	defb 000h,000h,000h
	defb 001h,011h,001h
	defb 002h,023h,002h
	defb 003h,034h,003h
	defb 004h,045h,004h
	defb 005h,056h,005h
	defb 006h,067h,006h
	defb 007h,067h,006h
	defb 008h,034h,003h
	defb 009h,045h,004h
	defb 00ah,056h,005h
	defb 00bh,045h,004h
	defb 00ch,034h,003h
	defb 00dh,023h,002h
	defb 00eh,012h,001h
	defb 0ffh
; A06Dh. Slide 0Ch, and the fade to white after it.
cast_pal_last:
	defb 000h,000h,000h
	defb 001h,077h,007h
	defb 002h,012h,001h
	defb 003h,034h,003h
	defb 004h,045h,004h
	defb 005h,023h,002h
	defb 006h,045h,004h
	defb 007h,067h,006h
	defb 008h,023h,002h
	defb 009h,023h,002h
	defb 00ah,034h,003h
	defb 00bh,045h,004h
	defb 00ch,056h,005h
	defb 00dh,067h,006h
	defb 00eh,055h,005h
	defb 00fh,000h,000h
	defb 0ffh
; A09Eh. Most of the thirteen slides (cast_palettes in bank 0D).
cast_pal:
	defb 000h,000h,000h
	defb 001h,023h,002h
	defb 002h,034h,003h
	defb 003h,012h,001h
	defb 004h,034h,003h
	defb 005h,045h,004h
	defb 006h,056h,005h
	defb 007h,067h,006h
	defb 008h,034h,003h
	defb 00ah,012h,001h
	defb 00bh,045h,004h
	defb 00ch,023h,002h
	defb 00dh,023h,002h
	defb 00eh,012h,001h
	defb 00fh,000h,000h
	defb 0ffh
; A0CCh. Slide 1.
cast_pal_1:
	defb 000h,000h,000h
	defb 001h,023h,002h
	defb 002h,034h,003h
	defb 003h,012h,001h
	defb 004h,056h,005h
	defb 005h,045h,004h
	defb 006h,056h,005h
	defb 007h,067h,006h
	defb 008h,034h,003h
	defb 00ah,012h,001h
	defb 00bh,045h,004h
	defb 00ch,023h,002h
	defb 00dh,034h,003h
	defb 00eh,023h,002h
	defb 00fh,000h,000h
	defb 0ffh
; A0FAh. Slide 6.
cast_pal_6:
	defb 000h,000h,000h
	defb 001h,023h,002h
	defb 002h,023h,002h
	defb 003h,012h,001h
	defb 004h,045h,004h
	defb 005h,045h,004h
	defb 006h,056h,005h
	defb 007h,067h,006h
	defb 008h,034h,003h
	defb 00ah,012h,001h
	defb 00bh,034h,003h
	defb 00ch,012h,001h
	defb 00dh,023h,002h
	defb 00eh,012h,001h
	defb 00fh,000h,000h
	defb 0ffh
; A128h. Slide 8.
cast_pal_8:
	defb 000h,000h,000h
	defb 001h,023h,002h
	defb 002h,034h,003h
	defb 003h,012h,001h
	defb 004h,056h,005h
	defb 005h,045h,004h
	defb 006h,056h,005h
	defb 007h,067h,006h
	defb 008h,034h,003h
	defb 00ah,012h,001h
	defb 00bh,045h,004h
	defb 00ch,023h,002h
	defb 00dh,023h,002h
	defb 00eh,012h,001h
	defb 00fh,000h,000h
	defb 0ffh
; A156h. Every color black. cast_load sets it before each slide.
pal_black:
	defb 000h,000h,000h
	defb 001h,000h,000h
	defb 002h,000h,000h
	defb 003h,000h,000h
	defb 004h,000h,000h
	defb 005h,000h,000h
	defb 006h,000h,000h
	defb 007h,000h,000h
	defb 008h,000h,000h
	defb 009h,000h,000h
	defb 00ah,000h,000h
	defb 00bh,000h,000h
	defb 00ch,000h,000h
	defb 00dh,000h,000h
	defb 00eh,000h,000h
	defb 00fh,000h,000h
	defb 0ffh
; A187h. The whole title at once: the logo from page 0 to (33h, 14h) and the copyright
; line. A button during either attract sequence comes here.
title_draw:
	ld hl,00000h
	ld de,01433h
	ld bc,0d850h
	call hmmm_from_other
	jp copyright_draw
; A196h. The title builds up, by title_anim_step.
title_run:
	ld a,(title_anim_step)
	call dispatch_a
	defw title_start, title_metal_gear, title_rest, title_2, title_solid_snake
; A1A6h. Step 0. The first word has 0Dh double rows to open.
title_start:
	ld a,00dh
	ld (title_anim_rows),a
	ld a,001h
	ld (title_anim_wait),a
	ld (title_anim_on),a
; A1B3h. Advances title_anim_step.
title_next:
	ld hl,title_anim_step
	inc (hl)
	ret
; A1B8h. Step 1. "METAL GEAR" opens from its middle line, two rows every 6 frames. Then
; 10h frames of rest.
title_metal_gear:
	ld hl,title_anim_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,title_anim_rows
	dec (hl)
	ld a,(hl)
	inc a
	jr z,title_metal_gear_end
	ld hl,00000h
	ld de,01440h
	ld bc,0b80dh
	jp title_open
title_metal_gear_end:
	ld a,010h
	ld (title_anim_rows),a
	jr title_next
; A1DAh. Step 2. The rest.
title_rest:
	ld hl,title_anim_rows
	dec (hl)
	ret nz
	ld a,00dh
	ld (title_anim_rows),a
	jr title_next
; A1E6h. Step 3. The "2", in the same way.
title_2:
	ld hl,title_anim_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,title_anim_rows
	dec (hl)
	ld a,(hl)
	inc a
	jr z,title_2_end
	ld hl,0bc00h
	ld de,0d040h
	ld bc,0180dh
	jp title_open
title_2_end:
	ld a,01ch
	ld (title_anim_rows),a
	jr title_next
; A208h. Step 4. "SOLID SNAKE", in the same way. Then the title song, the copyright
; line, and title_anim_on is cleared.
title_solid_snake:
	ld hl,title_anim_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,title_anim_rows
	dec (hl)
	ld a,(hl)
	inc a
	jr z,title_solid_snake_end
	ld hl,0001ah
	ld de,01469h
	ld bc,0d81ch
	jp title_open
title_solid_snake_end:
	call bgm_title
	call copyright_draw
	xor a
	ld (title_anim_on),a
	ret
; A22Eh. Draws the copyright line, "(C) KONAMI 1990", from (60h, A0h).
copyright_draw:
	ld de,060a0h
	ld hl,copyright_tiles
copyright_loop:
	ld a,(hl)
	inc a
	ret z
	ld a,(hl)
	inc hl
	push hl
	ld l,(hl)
	ld h,a
	ld bc,00808h
	ld a,080h
	push de
	call lmmm
	pop de
	pop hl
	inc hl
	ld a,(hl)
	add a,d
	ld d,a
	inc hl
	jr copyright_loop
; X and Y of the 8 by 8 tile on the other page, and the step to the next one. FFh ends
; the list.
copyright_tiles:
	defb 018h,010h,00ch	; (C)
	defb 0e8h,008h,006h	; K
	defb 090h,008h,005h	; O
	defb 088h,008h,006h	; N
	defb 030h,008h,005h	; A
	defb 080h,008h,007h	; M
	defb 070h,008h,006h	; I
	defb 0d0h,008h,004h	; 1
	defb 0d8h,008h,005h	; 9
	defb 0d8h,008h,005h	; 9
	defb 0e0h,008h,008h	; 0
	defb 0ffh
; A270h. HL is the word on the other page, DE where its middle line goes, B its width
; and C half its height. title_anim_rows is how much of each half is still hidden: the
; top rows rise out of the middle line and the bottom rows sink out of it.
title_open:
	push bc
	push hl
	push hl
	ld a,(title_anim_rows)
	ld h,a
	ld a,c
	sub h
	ld (title_anim_height),a
	ld c,a
	pop hl
	push de
	ld a,e
	sub c
	ld e,a
	call hmmm_from_other
	pop de
	pop hl
	pop bc
	ld a,c
	add a,a
	ld c,a
	ld a,(title_anim_height)
	push af
	neg
	add a,c
	add a,l
	ld l,a
	pop af
	ld c,a
	jp hmmm_from_other
; A299h. The title fades to white, by title_anim_step.
title_leave_run:
	ld a,(title_anim_step)
	call dispatch_a
	defw title_leave_start, title_leave_white, title_leave_rest, title_leave_end
; A2A7h. Step 0.
title_leave_start:
	call bank_0d.intro_pal_flash_load
	jp title_next
; A2ADh. Step 1. Every second frame, one step toward intro_pal_white. When it is all white,
; 20h frames of rest.
title_leave_white:
	ld a,(tick)
	and 001h
	ret nz
	ld de,bank_0d.intro_pal_white
	call bank_0d.pal_step_up
	ret nz
	ld a,020h
	ld (title_anim_rows),a
	jp title_next
; A2C2h. Step 2. The rest.
title_leave_rest:
	ld hl,title_anim_rows
	dec (hl)
	ret nz
	jp title_next
; A2CAh. Step 3. title_anim_on is cleared.
title_leave_end:
	xor a
	ld (title_anim_on),a
	ret
; A2CFh. The other attract sequence, the story so far: intro_step from 80h. Twelve pages
; of text type themselves out, four of the pictures behind them stay for two pages each.
prologue_run:
	ld a,(intro_step)
	sub 080h
	call dispatch_a
	defw prologue_start, prologue_type, prologue_rest, prologue_pistol, prologue_pistol_type, prologue_rest, prologue_pistol_2
	defw prologue_type, prologue_rest, prologue_page_4, prologue_type, prologue_rest, prologue_belt, prologue_belt_type
	defw prologue_rest, prologue_belt_2, prologue_type, prologue_rest, prologue_page_7, prologue_type, prologue_rest
	defw prologue_knife, prologue_knife_type, prologue_rest, prologue_knife_2, prologue_type, prologue_rest, prologue_face
	defw prologue_face_type, prologue_rest, prologue_face_2, prologue_type, prologue_rest, prologue_page_12, prologue_type
	defw prologue_rest, prologue_end, prologue_over
; A323h. 80h. Page 1, on black, and the song.
prologue_start:
	call prologue_black
	ld hl,prologue_text_1
	ld a,00ch
	ld de,02840h
	call prologue_text_set
	ld d,000h
	call clear_page
	call bgm_intro_2
	jp prologue_next
; A33Ch. Types the page. Then it rests for C0h frames.
prologue_type:
	call prologue_letter
	ret c
	call prologue_fade_set
	ld hl,000c0h
	ld (intro_delay),hl
	jp prologue_next
; A34Ch. 83h. When the last text has faded: the pistol, and page 2. The picture starts
; black.
prologue_pistol:
	call prologue_fade_text
	ret c
	call pistol_draw
	ld hl,prologue_text_2
	ld a,008h
	ld de,00820h
	call prologue_text_set
	ld de,pistol_palette
	call picture_fade_set
	call vdp_wait
	call prologue_text_white
	jp prologue_next
; A36Dh. The rest.
prologue_rest:
	call prologue_count
	ret nz
	jr prologue_next
; A373h. 84h. Types page 2. From the row at Y 38h on, the picture fades in.
prologue_pistol_type:
	call prologue_letter
	jr nc,prologue_pistol_typed
	ld a,(tile_rows_pos)
	cp 038h
	ret c
	ld de,pistol_palette
	jp picture_fade_in
prologue_pistol_typed:
	ld hl,00080h
	ld (intro_delay),hl
	call prologue_fade_set
	jr prologue_next
; A38Fh. 86h. The text fades. Half way the picture is copied again, which takes the
; letters off it. Then page 3.
prologue_pistol_2:
	call prologue_fade_text
	jr nc,prologue_pistol_page
	ld a,(intro_fade_left)
	cp 020h
	ret nz
	jp pistol_copy
prologue_pistol_page:
	call pistol_clear_around
	ld hl,prologue_text_3
	ld a,00ch
	ld de,00850h
	call prologue_text_set
	call vdp_wait
	call prologue_text_white
	jr prologue_next
; A3B3h. 89h. When text and picture have faded, page 4, on black.
prologue_page_4:
	call prologue_fade_all
	ret c
	ld d,000h
	call clear_page
	ld hl,prologue_text_4
	ld a,008h
	ld de,03840h
	call prologue_text_set
	call vdp_wait
	call prologue_text_white
	jr prologue_next
; A3CFh. 8Ch. The cartridge belt with the cigarettes, and page 5.
prologue_belt:
	call prologue_fade_text
	ret c
	call belt_draw
	ld hl,prologue_text_5
	ld a,008h
	ld de,00840h
	call prologue_text_set
	ld de,belt_palette
	call picture_fade_set
	call prologue_text_white
; A3EAh. Advances intro_step.
prologue_next:
	ld hl,intro_step
	inc (hl)
	ret
; A3EFh. 8Dh. Types page 5 while the picture fades in.
prologue_belt_type:
	call prologue_letter
	ld de,belt_palette
	jp c,picture_fade_in
	ld hl,00080h
	ld (intro_delay),hl
	call prologue_fade_set
	jr prologue_next
; A403h. 8Fh. As prologue_pistol_2, and page 6.
prologue_belt_2:
	call prologue_fade_text
	jr nc,prologue_belt_page
	ld a,(intro_fade_left)
	cp 020h
	ret nz
	jp belt_copy
prologue_belt_page:
	call belt_clear_around
	ld hl,prologue_text_6
	ld a,008h
	ld de,00820h
	call prologue_text_set
	call vdp_wait
	call prologue_text_white
	jr prologue_next
; A427h. 92h. As prologue_page_4, page 7.
prologue_page_7:
	call prologue_fade_all
	ret c
	ld d,000h
	call clear_page
	ld hl,prologue_text_7
	ld a,00ch
	ld de,01838h
	call prologue_text_set
	call vdp_wait
	call prologue_text_white
	jr prologue_next
; A443h. 95h. The knife and the dog tags, and page 8.
prologue_knife:
	call prologue_fade_text
	ret c
	call knife_draw
	ld hl,prologue_text_8
	ld a,008h
	ld de,00820h
	call prologue_text_set
	ld de,knife_palette
	call picture_fade_set
	call vdp_wait
	call prologue_text_white
	jp prologue_next
; A464h. 96h. Types page 8 while the picture fades in.
prologue_knife_type:
	call prologue_letter
	ld de,knife_palette
	jp c,picture_fade_in
	call prologue_fade_set
	ld hl,00080h
	ld (intro_delay),hl
	jp prologue_next
; A479h. 98h. As prologue_pistol_2, and page 9.
prologue_knife_2:
	call prologue_fade_text
	jr nc,prologue_knife_page
	ld a,(intro_fade_left)
	cp 020h
	ret nz
	jp knife_copy
prologue_knife_page:
	call knife_clear_around
	ld hl,prologue_text_9
	ld a,008h
	ld de,00838h
	call prologue_text_set
	call vdp_wait
	call prologue_text_white
	jp prologue_next
; A49Eh. 9Bh. When all has faded: Snake's face, and page 10.
prologue_face:
	call prologue_fade_all
	ret c
	call face_draw
	ld hl,prologue_text_10
	ld a,008h
	ld de,00820h
	call prologue_text_set
	ld de,face_palette
	call picture_fade_set
	call vdp_wait
	call prologue_text_white
	jp prologue_next
; A4BFh. 9Ch. Types page 10. From the row at Y 38h on, the picture fades in.
prologue_face_type:
	call prologue_letter
	jr nc,prologue_face_typed
	ld a,(tile_rows_pos)
	cp 038h
	ret c
	ld de,face_palette
	jp picture_fade_in
prologue_face_typed:
	call prologue_fade_set
	ld hl,00080h
	ld (intro_delay),hl
	jp prologue_next
; A4DCh. 9Eh. As prologue_pistol_2, and page 11.
prologue_face_2:
	call prologue_fade_text
	jr nc,prologue_face_page
	ld a,(intro_fade_left)
	cp 020h
	ret nz
	jp face_copy
prologue_face_page:
	call face_clear_around
	ld hl,prologue_text_11
	ld a,008h
	ld de,00838h
	call prologue_text_set
	call vdp_wait
	call prologue_text_white
	jp prologue_next
; A501h. A1h. As prologue_page_4, page 12.
prologue_page_12:
	call prologue_fade_all
	ret c
	ld d,000h
	call clear_page
	ld hl,prologue_text_12
	ld a,00ch
	ld de,01050h
	call prologue_text_set
	call prologue_fade_set
	call vdp_wait
	call prologue_text_white
	jp prologue_next
; A521h. A4h. When all has faded, the music fades too.
prologue_end:
	call prologue_fade_all
	ret c
	call snd_fade_all
	jp prologue_next
; A52Bh. A5h. intro_step of 0: the title comes next.
prologue_over:
	xor a
	ld (intro_step),a
	ret
; A530h. Counts intro_delay down. Z when it is 0.
prologue_count:
	ld bc,(intro_delay)
	dec bc
	ld (intro_delay),bc
	ld a,b
	or c
	ret
; A53Ch. Colors 0 to 0Eh black, and 0Fh, the letters, white.
prologue_black:
	ld bc,00f00h
prologue_black_loop:
	ld a,c
	ld de,00000h
	call set_color
	inc c
	djnz prologue_black_loop
; A549h. Color 0Fh, the letters, white again.
prologue_text_white:
	ld a,00fh
	ld de,07707h
	jp set_color
; A551h. Starts a page: HL its text, D and E the X and Y of the first letter, A the
; frames for each letter.
prologue_text_set:
	ld (tile_rows_ptr),hl
	ld (tile_rows_pos),de
	ld (tile_rows_delay),a
	xor a
	ld (tile_rows_col),a
	inc a
	ld (tile_rows_wait),a
	ret
; A564h. The next letter when its time has come. Carry until the page is done. A byte is
; a letter 10h by 10h on page 3: the low digit is its column and the high digit its row.
; FEh starts a new row 18h below. FDh does the same, and the byte after it is the X of
; the new row. FFh ends the page.
prologue_letter:
	ld hl,tile_rows_wait
	dec (hl)
	ld a,(hl)
	and a
	scf
	ret nz
	ld a,(tile_rows_delay)
	ld (hl),a
	ld hl,(tile_rows_ptr)
	ld a,(hl)
	inc hl
	ld (tile_rows_ptr),hl
	ld c,a
	inc a
	jr z,prologue_page_done
	inc a
	jr z,prologue_row_next
	inc a
	jr z,prologue_row_at
	ld a,c
	and 0f0h
	ld l,a
	ld a,c
	rrca
	rrca
	rrca
	rrca
	and 0f0h
	ld h,a
	ld a,(tile_rows_col)
	add a,a
	add a,a
	add a,a
	add a,a
	ld de,(tile_rows_pos)
	add a,d
	ld d,a
	ld bc,01010h
	ld a,0c8h
	call lmmm
	ld hl,tile_rows_col
	inc (hl)
	scf
	ret
prologue_row_at:
	ld a,(hl)
	ld (0ca34h),a
	inc hl
	ld (tile_rows_ptr),hl
prologue_row_next:
	xor a
	ld (tile_rows_col),a
	ld de,(tile_rows_pos)
	ld a,e
	add a,018h
	ld e,a
	ld (tile_rows_pos),de
	scf
	ret
prologue_page_done:
	or a
	ret
; A5C5h. A picture is about to fade in: a palette of black in unpack_buf, as set_colors
; records, and 81h frames.
picture_fade_set:
	ld a,081h
	ld (intro_fade_left),a
	ld hl,unpack_buf
	ld de,0e901h
	ld bc,00030h
	ld (hl),000h
	ldir
	xor a
	ld b,00fh
	ld hl,unpack_buf
picture_fade_set_loop:
	ld (hl),a
	inc hl
	inc hl
	inc hl
	inc a
	djnz picture_fade_set_loop
	ld (hl),0ffh
	ret
; A5E7h. Every 10h frames one step from black toward the palette at DE, two bytes a
; color.
picture_fade_in:
	ld hl,intro_fade_left
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld a,(hl)
	and 00fh
	ret nz
	push de
	ld hl,0e901h
	ld b,00fh
picture_fade_color:
	push bc
	ld a,(de)
	and 0f0h
	ld b,a
	ld a,(hl)
	and 0f0h
	cp b
	jr z,picture_fade_blue
	add a,010h
picture_fade_blue:
	ld c,a
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	jr z,picture_fade_green
	inc a
picture_fade_green:
	or c
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	jr z,picture_fade_next
	inc a
picture_fade_next:
	ld (hl),a
	inc hl
	inc hl
	inc de
	pop bc
	djnz picture_fade_color
	pop de
	ld hl,0e901h
	ld b,00fh
picture_fade_compare:
	ld a,(de)
	cp (hl)
	jr nz,picture_fade_put
	inc de
	inc hl
	ld a,(de)
	cp (hl)
	jr nz,picture_fade_put
	inc hl
	inc hl
	inc de
	djnz picture_fade_compare
picture_fade_put:
	push af
	ld hl,unpack_buf
	call set_colors
	pop af
	ret
; A645h. A fade out takes 41h frames.
prologue_fade_set:
	ld a,041h
	ld (intro_fade_left),a
	ret
; A64Bh. Everything on the screen fades to black, one step every 8 frames. Carry until
; it is over.
prologue_fade_all:
	ld hl,intro_fade_left
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld a,(hl)
	and 007h
	scf
	ret nz
	call bank_0d.fade_vram_now
	scf
	ret
; A65Ch. Only color 0Fh, the letters, fades. Carry until it is over.
prologue_fade_text:
	ld hl,intro_fade_left
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld a,(hl)
	and 007h
	scf
	ret nz
	ld b,00fh
	ld hl,0f69eh
	call bank_0d.fade_vram_one
	scf
	ret
; A672h. The pistol, 80h by 78h, from (80h, 70h) on page 2 to (68h, 40h).
pistol_copy:
	ld hl,08070h
	ld de,06840h
	ld bc,08078h
	ld a,002h
	jp hmmm
; A680h. The same, and everything around it black.
pistol_draw:
	call pistol_copy
; A683h. Black in the four parts of the text area around the picture.
pistol_clear_around:
	ld hl,00808h
	ld bc,0f038h
	xor a
	ld d,a
	call hmmv
	ld hl,00840h
	ld bc,06080h
	xor a
	ld d,a
	call hmmv
	ld hl,0e840h
	ld bc,01080h
	xor a
	ld d,a
	call hmmv
	ld hl,068b8h
	ld bc,08008h
	xor a
	ld d,a
	jp hmmv
; A6AFh. The belt, A0h by 70h, from (0, 0) on page 2 to (18h, 18h).
belt_copy:
	ld hl,00000h
	ld de,01818h
	ld bc,0a070h
	ld a,002h
	jp hmmm
; A6BDh. The same, and everything around it black.
belt_draw:
	call belt_copy
; A6C0h. Black around the picture.
belt_clear_around:
	ld hl,00808h
	ld bc,0f010h
	xor a
	ld d,a
	call hmmv
	ld hl,00818h
	ld bc,01070h
	xor a
	ld d,a
	call hmmv
	ld hl,0b818h
	ld bc,04070h
	xor a
	ld d,a
	call hmmv
	ld hl,00888h
	ld bc,0f038h
	xor a
	ld d,a
	jp hmmv
; A6ECh. The knife, 80h by 78h, from (0, 70h) on page 2 to (68h, 18h).
knife_copy:
	ld hl,00070h
	ld de,06818h
	ld bc,08078h
	ld a,002h
	jp hmmm
; A6FAh. The same, and everything around it black.
knife_draw:
	call knife_copy
; A6FDh. Black around the picture.
knife_clear_around:
	ld hl,00808h
	ld bc,0f010h
	xor a
	ld d,a
	call hmmv
	ld hl,00818h
	ld bc,06078h
	xor a
	ld d,a
	call hmmv
	ld hl,0e818h
	ld bc,01078h
	xor a
	ld d,a
	call hmmv
	ld hl,00890h
	ld bc,0f030h
	xor a
	ld d,a
	jp hmmv
; A729h. Snake's face (the cast ends with the same picture), 58h by 70h, from (A0h, 0)
; on page 2 to (18h, 40h).
face_copy:
	ld hl,0a000h
	ld de,01840h
	ld bc,05870h
	ld a,002h
	jp hmmm
; A737h. The same, and everything around it black.
face_draw:
	call face_copy
; A73Ah. Black around the picture.
face_clear_around:
	ld hl,00808h
	ld bc,0f038h
	xor a
	ld d,a
	call hmmv
	ld hl,00840h
	ld bc,01080h
	xor a
	ld d,a
	call hmmv
	ld hl,07040h
	ld bc,08880h
	xor a
	ld d,a
	call hmmv
	ld hl,018b0h
	ld bc,05810h
	xor a
	ld d,a
	jp hmmv
; Colors 0 to 0Eh of each picture: R and B, then G.
pistol_palette:
	defb 000h,000h,000h,000h,001h,001h,012h,002h,023h,003h,034h,004h,045h,005h,056h
	defb 006h,030h,001h,050h,003h,060h,006h,074h,007h,050h,000h,077h,007h,000h,000h
belt_palette:
	defb 000h,000h,020h,001h,031h,002h,041h,003h,051h,004h,073h,006h,010h,002h,021h
	defb 002h,030h,000h,040h,000h,051h,002h,003h,001h,004h,002h,044h,004h,076h,007h
knife_palette:
	defb 000h,000h,001h,001h,012h,002h,023h,003h,034h,004h,045h,005h,056h,006h,065h
	defb 006h,030h,001h,020h,001h,076h,007h,065h,006h,000h,000h,040h,002h,030h,002h
face_palette:
	defb 000h,000h,077h,007h,030h,002h,001h,003h,002h,005h,003h,002h,006h,005h,077h
	defb 007h,001h,002h,052h,003h,063h,004h,074h,005h,075h,006h,075h,007h,044h,004h
; The twelve pages, as prologue_letter reads them. The words are beside each row.
prologue_text_1:
	defb 0d1h,0d2h,0d2h,0d3h,000h,001h,002h,003h,0cbh,0cbh,0cbh,0feh	; １９９０年代後半・・・
	defb 004h,005h,08dh,006h,007h,008h,08eh,009h,001h,08fh,00ah,0feh	; 世界は安定化の時代を迎
	defb 091h,092h,093h,094h,095h,096h,097h,098h,0deh,0ffh	; えようとしていた。
prologue_text_2:
	defb 00bh,0b6h,0dfh,00ch,0b6h,099h,09ah,08eh,00dh,00eh,00fh,08eh,010h,011h,09bh,0feh	; 米ソ、中ソなどの大国間の雪解け
	defb 09ch,012h,09dh,09eh,0dfh,013h,014h,08eh,014h,015h,016h,017h,09fh,018h,011h,0feh	; に始まり、各地の地域紛争も和解
	defb 019h,018h,09ch,0e2h,097h,0dfh,09fh,08dh,0a1h,01ah,004h,01bh,08fh,01ch,09dh,0feh	; 緩和に向い、もはや今世紀を悩ま
	defb 0a2h,098h,0e0h,01dh,08eh,01eh,01fh,0e1h,09fh,020h,021h,08eh,022h,023h,094h,0feh	; せた『核の脅威』も過去の産物と
	defb 008h,095h,096h,097h,098h,0deh,0ffh	; 化していた。
prologue_text_3:
	defb 095h,090h,095h,0dfh,024h,018h,08fh,025h,09dh,099h,097h,026h,098h,0a3h,09fh,0feh	; しかし、平和を好まない者たちも
	defb 097h,098h,0cbh,0cbh,0cbh,0ffh	; いた・・・
prologue_text_4:
	defb 00ch,027h,0a4h,028h,029h,099h,02ah,02bh,0a5h,0fdh,048h,02ch,09dh,0a6h,096h,097h	; 中東で不穏な空気が / 高まってい
	defb 098h,0deh,0ffh	; た。
prologue_text_5:
	defb 0b6h,02dh,0dfh,00ch,00eh,0dfh,00ch,02eh,027h,09ch,02fh,030h,0a7h,0a8h,031h,0feh	; ソ連、中国、中近東に隣接する小
	defb 00eh,0dfh,0b7h,0b8h,0b9h,0bah,0bbh,0bch,0b8h,0bdh,09ch,032h,033h,034h,035h,0feh	; 国、ザンジバーランドに軍事政権
	defb 0a5h,036h,037h,0deh,0ffh	; が樹立。
prologue_text_6:
	defb 0b7h,0b8h,0b9h,0bah,0bbh,0bch,0b8h,0bdh,08dh,004h,005h,013h,00eh,08eh,0e0h,0feh	; ザンジバーランドは世界各国の『
	defb 038h,039h,03ah,01dh,03bh,03ch,03dh,03eh,03fh,0e1h,08fh,040h,041h,0dfh,042h,0feh	; 廃棄用核兵器貯蔵庫』を襲撃、未
	defb 038h,039h,0a4h,0a9h,0a6h,098h,01dh,03bh,03ch,08fh,043h,097h,0dfh,004h,005h,0feh	; 廃棄であった核兵器を奪い、世界
	defb 0a4h,044h,045h,08eh,01dh,046h,047h,08fh,048h,0aah,098h,002h,0dfh,02fh,00eh,0feh	; で唯一の核武装を遂げた後、隣国
	defb 09ch,049h,095h,096h,04ah,04bh,04ch,04dh,04eh,08fh,04fh,012h,095h,098h,08eh,0feh	; に対して無差別侵攻を開始したの
	defb 0a4h,0a9h,0a8h,0deh,0ffh	; である。
prologue_text_7:
	defb 01dh,050h,051h,08fh,052h,039h,095h,098h,004h,005h,09ch,053h,0abh,0feh	; 核保有を放棄した世界に再び
	defb 0e0h,01dh,08eh,01eh,01fh,0e1h,0a5h,054h,08fh,055h,0ach,093h,094h,0feh	; 『核の脅威』が芽を出そうと
	defb 095h,096h,097h,098h,0deh,0ffh	; していた。
prologue_text_8:
	defb 045h,056h,0dfh,0d4h,0d3h,000h,08dh,0a0h,0adh,094h,057h,0aeh,0afh,098h,014h,0feh	; 一方、３０年は持つと言われた地
	defb 058h,08eh,059h,05ah,05bh,05ch,08eh,05dh,05eh,0a5h,05fh,060h,061h,062h,09ch,0feh	; 球の石油資源の枯渇が予想以上に
	defb 063h,0b0h,064h,0afh,0dfh,059h,05ah,09ch,065h,0aeh,0a8h,006h,066h,099h,001h,0feh	; 早く訪れ、石油に変わる安全な代
	defb 067h,0beh,0bfh,0c0h,0c1h,0bbh,0a5h,068h,0b1h,0afh,099h,097h,09dh,09dh,004h,0feh	; 替エネルギーが得られないまま世
	defb 005h,08dh,069h,06ah,099h,0beh,0bfh,0c0h,0c1h,0bbh,06bh,06ch,09ch,06dh,06eh,0feh	; 界は深刻なエネルギー危機に直面
	defb 095h,096h,097h,098h,0deh,0ffh	; していた。
prologue_text_9:
	defb 0ach,0b2h,099h,00ch,0dfh,0c2h,0c3h,0c4h,08eh,06fh,023h,070h,026h,0dfh,0feh	; そんな中、チェコの生物学者、
	defb 0d5h,0d6h,0d7h,0f0h,0d8h,0d9h,0dah,0dbh,071h,072h,09ch,092h,0a6h,096h,02ch,0feh	; ＫＩＯ　ＭＡＲＶ博士によって高
	defb 073h,074h,08eh,059h,05ah,08fh,075h,076h,0a7h,0a8h,094h,097h,093h,077h,06fh,0feh	; 純度の石油を精製するという微生
	defb 023h,0e0h,0d7h,0d6h,0dch,0d6h,0ddh,0e1h,0a5h,078h,079h,0b3h,0afh,098h,0deh,0ffh	; 物『ＯＩＬＩＸ』が発明された。
prologue_text_10:
	defb 0e0h,0d7h,0d6h,0dch,0d6h,0ddh,0e1h,08fh,07ah,0a6h,096h,004h,005h,08dh,053h,0feh	; 『ＯＩＬＩＸ』を巡って世界は再
	defb 0abh,0dfh,07bh,07ch,07dh,07eh,09ch,07fh,080h,0deh,0c5h,0c6h,0c7h,0c8h,08eh,0feh	; び、緊張状態に移行。アメリカの
	defb 070h,081h,09ch,055h,082h,0a7h,0a8h,098h,0b4h,09ch,0dfh,0c2h,0c3h,0c4h,08fh,0feh	; 学会に出席するために、チェコを
	defb 083h,0afh,098h,0c9h,0cah,0cbh,0cch,0c0h,0cdh,08dh,084h,00bh,085h,00ch,0dfh,0feh	; 離れたキオ・マルフは渡米途中、
	defb 0b7h,0b8h,0b9h,0bah,0bbh,0bch,0b8h,0bdh,09ch,092h,0a6h,096h,086h,087h,0b3h,0feh	; ザンジバーランドによって拉致さ
	defb 0afh,096h,095h,09dh,0a6h,098h,0deh,0ffh	; れてしまった。
prologue_text_11:
	defb 0b7h,0b8h,0b9h,0bah,0bbh,0bch,0b8h,0bdh,08dh,01dh,03bh,03ch,094h,0e0h,0d7h,0feh	; ザンジバーランドは核兵器と『Ｏ
	defb 0d6h,0dch,0d6h,0ddh,0e1h,09ch,092h,0a6h,096h,032h,033h,088h,089h,08fh,08ah,0feh	; ＩＬＩＸ』によって軍事優位を確
	defb 050h,095h,092h,093h,094h,095h,096h,097h,0a8h,08eh,0a4h,0a9h,0a8h,0deh,0ffh	; 保しようとしているのである。
prologue_text_12:
	defb 0aeh,0b5h,090h,08bh,0ceh,0cfh,0d0h,0b8h,08eh,077h,06fh,023h,0a5h,0feh	; わずか数ミクロンの微生物が
	defb 004h,005h,08fh,08ch,090h,0ach,093h,094h,095h,096h,097h,0a8h,0deh,0ffh	; 世界を動かそうとしている。
; Colors 4, 5, 6 and 8 for the landing (bank 0B): black at first, and what they fade up
; to.
opening_pal_black:
	defb 004h,000h,000h,005h,000h,000h,006h,000h,000h,008h,000h,000h,0ffh
opening_pal_up:
	defb 004h,011h,001h,005h,022h,002h,006h,033h,003h,008h,033h,003h,0ffh
; AA5Eh. Metal Gear's two missiles, on its screen.
mg_shots_walk:
	ld a,(pager_index)
	cp zone_prison_b3
	ret nz
	ld a,(screen_id)
	cp 008h
	ret nz
	ld ix,metal_gear_shots
	ld b,002h
mg_shots_loop:
	push bc
	ld a,(ix+actor.kind)
	and a
	jr z,mg_shots_next
	call mg_shot_step
	ld a,003h
	call bank_04_05.actor_move_by
	call mg_shot_bounds
	call mg_shot_draw
mg_shots_next:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz mg_shots_loop
	ret
; AA8Eh. By state.
mg_shot_step:
	ld a,(ix+actor.state)
	call dispatch_a
	defw mg_shot_down, mg_shot_turn, mg_shot_level, mg_shot_blast
; AA9Ch. State 0. It comes down until it is 20h above Snake, and then turns toward his
; side.
mg_shot_down:
	ld a,(pos_y)
	sub 020h
	cp (ix+actor.pos_y)
	ret nc
	ld a,(pos_x)
	cp (ix+actor.pos_x)
	ld b,001h
	ld de,00303h
	jr nc,mg_shot_turn_left
	ld d,0fdh
	ld b,004h
mg_shot_turn_left:
	ld (ix+enemy_shot.picture),b
	ld (ix+actor.dpos0),e
	ld (ix+actor.dpos1),d
	ld (ix+enemy_shot.wait),004h
	jr mg_shot_next
; AAC5h. State 1. Four frames on the slant, then level.
mg_shot_turn:
	dec (ix+enemy_shot.wait)
	ret nz
	ld (ix+actor.dpos0),000h
	ld (ix+actor.dpos_y_frac),000h
	inc (ix+enemy_shot.picture)
; AAD4h. Advances the state.
mg_shot_next:
	inc (ix+actor.state)
; AAD7h. Returns.
mg_shot_level:
	ret
; AAD8h. State 3. It explodes, two pictures by turns.
mg_shot_blast:
	dec (ix+enemy_shot.wait)
	jr z,mg_shot_hide
	ld a,(ix+enemy_shot.wait)
	rra
	rra
	ld a,006h
	jr c,mg_shot_blast_picture
	inc a
mg_shot_blast_picture:
	ld (ix+enemy_shot.picture),a
	ret
; AAEBh. At the edge of the screen it explodes.
mg_shot_bounds:
	ld a,(ix+actor.state)
	cp 003h
	ret z
	ld a,(ix+actor.pos_y)
	ld l,a
	cp 0c0h
	jr nc,mg_shot_burst
	ld a,(ix+actor.pos_x)
	sub 010h
	cp 0a0h
	ret c
mg_shot_burst:
	ld (ix+actor.state),003h
	ld (ix+enemy_shot.wait),010h
	xor a
	ld (ix+actor.dpos0),a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos1),a
	ld (ix+actor.dpos_x_frac),a
	jp sfx_explosion_2
; AB19h. The slot and its two sprites are free again.
mg_shot_hide:
	ld (ix+actor.kind),000h
	ld a,(ix+enemy_shot.slot)
	ld b,a
	add a,a
	add a,a
	ld hl,sprite_attr+028h
	call add_hl_a
	ld d,h
	ld a,l
	add a,004h
	ld e,a
	ld a,0e0h
	ld (ix+actor.pos_y),a
	ld (hl),a
	ld (de),a
	ld hl,actor_flags
	ld a,b
	call add_hl_a
	xor a
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; AB41h. Its two sprites, with other colors while it explodes.
mg_shot_draw:
	ld a,(ix+enemy_shot.slot)
	add a,a
	add a,a
	ld hl,sprite_attr+028h
	call add_hl_a
	ld b,h
	ld a,l
	add a,004h
	ld c,a
	ld a,(ix+actor.pos_y)
	ld (hl),a
	ld (bc),a
	inc l
	inc c
	ld a,(ix+actor.pos_x)
	sub 008h
	ld (hl),a
	ld (bc),a
	inc l
	inc c
	ld a,(ix+enemy_shot.picture)
	ld de,mg_shot_pictures
	call add_de_a
	ld a,(de)
	ld (hl),a
	add a,004h
	ld (bc),a
	ld a,(ix+actor.state)
	cp 003h
	ld bc,00d47h
	jr nz,mg_shot_draw_colors
	ld bc,0074ah
mg_shot_draw_colors:
	ld l,(ix+enemy_shot.slot)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld de,sprite_color+0a0h
	add hl,de
	ld a,b
	push bc
	call mg_shot_color
	pop bc
	ld a,c
; AB90h. The 10h color bytes of one sprite, at HL, are A.
mg_shot_color:
	ld bc,0000fh
	jp fill_with
mg_shot_pictures:
	defb 040h,048h,050h,058h,060h,068h,030h,038h
; AB9Eh. Red Blaster, on Tower floor 30. Not while Snake is in the elevator.
red_blaster_step:
	ld a,(car_phase)
	and a
	jp nz,bank_04_05.alert_theme_clear
	ld hl,bgm_boss_talk
	call bank_04_05.boss_intro_once
	ld a,(ix+actor.state)
	ld hl,red_blaster_states
	call dispatch_hl
	ld a,(ix+actor.move)
	call bank_04_05.actor_move_by
	ld a,(ix+actor.state)
	sub 005h
	cp 004h
	ret nc
	jp bank_04_05.alert_theme_arm
red_blaster_states:
	defw red_blaster_meet,red_blaster_intro,red_blaster_talk,red_blaster_come_in,red_blaster_talk_2,red_blaster_fight,red_blaster_walk,red_blaster_throw
	defw red_blaster_throw_end
; State 0. Snake is on his row of screens.
red_blaster_meet:
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
	ld a,001h
	ld (busy),a
	ld hl,story_flags+(story_red_blaster_met>>3)
	set 7-(story_red_blaster_met&7),(hl)
	ld (ix+actor.timer),01eh
	jr red_blaster_next
; ABEEh. State 1. After 1Eh frames the boss song, and he speaks.
red_blaster_intro:
	dec (ix+actor.timer)
	ret nz
	call bank_04_05.alert_theme_set
	ld de,00a80h
	call blit_0e
red_blaster_next:
	inc (ix+actor.state)
	ret
; ABFFh. State 2. The rest. Then he walks toward Snake.
red_blaster_talk:
	call run_0e
	ret nz
	call red_blaster_aim
	jr red_blaster_next
; AC08h. State 3. On Snake's screen he stops at X 60h and speaks again.
red_blaster_come_in:
	call red_blaster_cross
	call bank_04_05.walk_frame_flip
	call bank_04_05.actor_cell1
	ret nz
	ld a,(ix+actor.pos_x)
	cp 060h
	ret c
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.frame),a
	ld d,00bh
	call kind_0e
	jr red_blaster_next
; AC26h. State 4. The rest of it.
red_blaster_talk_2:
	call run_0e
	ret nz
	call text_box_close_0e
	jp red_blaster_next
; AC30h. State 5. The fight starts.
red_blaster_fight:
	call bank_04_05.boss_fight_theme
	xor a
	ld (busy),a
	ld (ix+boss.anim),a
	inc a
	ld (ix+boss.can_hit),a
	ld (ix+actor.timer),020h
	call red_blaster_aim
	jp red_blaster_next
; AC48h. Walks left or right, toward Snake.
red_blaster_aim:
	ld de,00200h
	call bank_04_05.actor_cell1
	jr z,red_blaster_aim_here
	jr nc,red_blaster_aim_put
	jr red_blaster_aim_left
red_blaster_aim_here:
	ld a,(pos_x)
	cp (ix+actor.pos_x)
	jr nc,red_blaster_aim_put
red_blaster_aim_left:
	call negate_de
red_blaster_aim_put:
	ld (ix+actor.dpos1),d
	ld (ix+actor.dpos_x_frac),e
	ld (ix+actor.move),002h
	jr red_blaster_face
; AC6Bh. State 6. Walks until he is within 8 of Snake's X, then stops to throw. When the
; timer has run out he turns to Snake again.
red_blaster_walk:
	call red_blaster_cross
	call red_blaster_edge
	inc (ix+boss.anim)
	ld a,(ix+boss.anim)
	and 003h
	call z,bank_04_05.walk_frame_flip
	ld a,(ix+actor.timer)
	and a
	jr nz,red_blaster_walk_wait
	call bank_04_05.actor_cell1
	jr z,red_blaster_walk_near
red_blaster_walk_wait:
	dec (ix+actor.timer)
	ret nz
	jp red_blaster_aim
red_blaster_walk_near:
	ld a,(pos_x)
	sub (ix+actor.pos_x)
	jr nc,red_blaster_walk_near_test
	neg
red_blaster_walk_near_test:
	cp 008h
	ret nc
	ld (ix+actor.move),000h
	ld (ix+actor.frame),002h
	ld (ix+actor.timer),004h
	jp red_blaster_next
; ACAAh. Goes to the next screen at an edge.
red_blaster_cross:
	ld a,(ix+actor.pos_x)
	cp 010h
	jr c,red_blaster_cross_left
	cp 0b1h
	ret c
	ld (ix+actor.pos_x),010h
	inc (ix+actor.cell1)
	ret
red_blaster_cross_left:
	ld (ix+actor.pos_x),0b0h
	dec (ix+actor.cell1)
	ret
; ACC4h. At the ends of his way he turns back.
red_blaster_edge:
	ld a,(ix+actor.cell1)
	cp 006h
	jr z,red_blaster_edge_left
	ld a,(ix+actor.pos_x)
	cp 0ach
	ret c
red_blaster_back:
	ld (ix+actor.timer),010h
	call bank_04_05.dpos_x_negate
red_blaster_face:
	ld a,(ix+actor.dpos1)
	rla
	ld a,004h
	jr c,red_blaster_face_put
	xor a
red_blaster_face_put:
	ld (ix+actor.frame),a
	ret
red_blaster_edge_left:
	ld a,(ix+actor.pos_x)
	cp 014h
	ret nc
	jr red_blaster_back
; ACEDh. State 7. Throws.
red_blaster_throw:
	dec (ix+actor.timer)
	ret nz
	inc (ix+actor.frame)
	ld (ix+actor.timer),004h
	call bank_04_05.red_grenade_fire
	jp red_blaster_next
; ACFEh. State 8. Then he walks on.
red_blaster_throw_end:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),008h
	ld (ix+actor.state),006h
	call red_blaster_aim
	jr red_blaster_face
; AD0Fh. One of the four of Ultrabox, while the fight runs. It can be hit on the floor,
; in states 3 and 4, but not just after a hit.
ultrabox_step_one:
	ld a,(ultrabox_step)
	and a
	ret z
	ld a,(ix+actor.state)
	ld b,a
	ld a,(ix+boss.flash)
	and a
	jr nz,ultrabox_step_safe
	ld a,b
	sub 003h
	cp 002h
	ld a,001h
	jr c,ultrabox_step_go
ultrabox_step_safe:
	xor a
ultrabox_step_go:
	ld (ix+boss.can_hit),a
	ld a,b
	ld hl,ultrabox_states
	call dispatch_hl
	ld a,(ix+actor.move)
	jp bank_04_05.actor_move_by
ultrabox_states:
	defw ultrabox_at_side,ultrabox_jump,ultrabox_in_air,ultrabox_walk,ultrabox_shoot,ultrabox_back,ultrabox_one_beaten,ultrabox_burst
; State 0. Waits at its side of the car.
ultrabox_at_side:
	ld (ix+boss.can_hit),000h
	ret
; AD4Dh. State 1. Jumps in.
ultrabox_jump:
	ld a,(ix+ultrabox.number)
	add a,a
	add a,a
	ld hl,ultrabox_jumps
	call add_hl_a
	ld a,(hl)
	ld (ix+actor.dpos0),a
	inc hl
	ld a,(hl)
	ld (ix+actor.dpos_x_frac),a
	inc hl
	ld a,(hl)
	ld (ix+actor.dpos1),a
	inc hl
	ld a,(hl)
	ld (ix+actor.timer),a
	xor a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+ultrabox.fall),a
	ld (ix+ultrabox.fall_frac),080h
	ld (ix+boss.anim),a
	ld (ix+ultrabox.rounds),a
	ld (ix+actor.move),003h
	call sfx_ultrabox_jump
	jp ultrabox_next
; dy whole, dx word and frames of the jump, by number.
ultrabox_jumps:
	defb 0feh,000h,000h,014h,0fdh,000h,000h,008h
	defb 0feh,080h,001h,00fh,0feh,080h,0feh,00fh
; AD96h. State 2. Falls. When it lands, its speed is kept for the jump back.
ultrabox_in_air:
	dec (ix+actor.timer)
	jr z,ultrabox_land
ultrabox_fall_step:
	ld h,(ix+actor.dpos0)
	ld l,(ix+actor.dpos_y_frac)
	ld d,(ix+ultrabox.fall)
	ld e,(ix+ultrabox.fall_frac)
	add hl,de
	ld (ix+actor.dpos0),h
	ld (ix+actor.dpos_y_frac),l
	ret
ultrabox_land:
	ld a,(ix+actor.dpos_y_frac)
	ld (ix+ultrabox.jump_dy_frac),a
	ld a,(ix+actor.dpos0)
	ld (ix+ultrabox.jump_dy),a
	ld a,(ix+actor.dpos_x_frac)
	ld (ix+ultrabox.jump_dx_frac),a
	ld a,(ix+actor.dpos1)
	ld (ix+ultrabox.jump_dx),a
	call ultrabox_chase
	ld a,(ix+actor.pos_y)
	ld b,0a8h
	cp b
	jr c,ultrabox_land_top
	ld a,b
ultrabox_land_top:
	ld b,04ah
	cp b
	jr nc,ultrabox_land_put
	ld a,b
ultrabox_land_put:
	ld (ix+actor.pos_y),a
	call rand_byte
	and 01fh
	ld (ix+actor.timer),a
	call sfx_glider_land
; ADE7h. The next state.
ultrabox_next:
	inc (ix+actor.state)
	ret
; ADEBh. Those from the top and the bottom walk left or right to get in line with Snake,
; the two from the sides up or down.
ultrabox_chase:
	ld a,(ix+ultrabox.number)
	cp 002h
	jr c,ultrabox_chase_x
	ld a,(pos_y)
	cp (ix+actor.pos_y)
	ld de,00400h
	ld b,002h
	jr nc,ultrabox_chase_y_put
	call negate_de
	ld b,000h
ultrabox_chase_y_put:
	ld (ix+actor.frame),b
	ld (ix+actor.dpos_y_frac),e
	ld (ix+actor.dpos0),d
	ld (ix+actor.move),001h
	ret
ultrabox_chase_x:
	ld a,(pos_x)
	cp (ix+actor.pos_x)
	ld de,00400h
	ld b,006h
	jr nc,ultrabox_chase_x_put
	call negate_de
	ld b,004h
ultrabox_chase_x_put:
	ld (ix+actor.frame),b
	ld (ix+actor.dpos_x_frac),e
	ld (ix+actor.dpos1),d
	ld (ix+actor.move),002h
	ret
; AE32h. State 3. Walks up and down, and stops to shoot once in line with Snake. If
; Snake comes close, or it was hit, it jumps back.
ultrabox_walk:
	call bank_04_05.boss_anim_step
	call ultrabox_in_danger
	jr c,ultrabox_jump_back
	ld a,(ix+actor.timer)
	and a
	jr z,ultrabox_walk_aim
	dec (ix+actor.timer)
	jr ultrabox_walk_edge
ultrabox_walk_aim:
	call ultrabox_in_line
	jp c,ultrabox_stand
ultrabox_walk_edge:
	ld a,(ix+ultrabox.number)
	cp 002h
	jr c,ultrabox_walk_edge_x
	ld a,(ix+actor.pos_y)
	sub 050h
	cp 058h
	ret c
	call bank_04_05.dpos_y_negate
	jr ultrabox_walk_frame
ultrabox_walk_edge_x:
	ld a,(ix+actor.pos_x)
	sub 038h
	cp 050h
	ret c
	call bank_04_05.dpos_x_negate
ultrabox_walk_frame:
	ld a,(ix+actor.frame)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+actor.frame),a
	ret
; State 5 comes: back the way it came.
ultrabox_jump_back:
	ld e,(ix+ultrabox.jump_dy_frac)
	ld d,(ix+ultrabox.jump_dy)
	call negate_de
	ld (ix+actor.dpos_y_frac),e
	ld (ix+actor.dpos0),d
	ld e,(ix+ultrabox.jump_dx_frac)
	ld d,(ix+ultrabox.jump_dx)
	call negate_de
	ld (ix+actor.dpos_x_frac),e
	ld (ix+actor.dpos1),d
	ld a,(ix+ultrabox.number)
	inc a
	add a,a
	add a,a
	ld hl,ultrabox_jumps
	call add_hl_a
	dec hl
	ld a,(hl)
	ld (ix+actor.timer),a
	ld (ix+actor.move),003h
	ld (ix+actor.state),005h
	call sfx_ultrabox_jump
	ld hl,ultrabox_back_frames
; AEB3h. Frame by number, from HL.
ultrabox_frame:
	ld a,(ix+ultrabox.number)
	call add_hl_a
	ld a,(hl)
	ld (ix+actor.frame),a
	ret
ultrabox_stand:
	call ultrabox_in_danger
	jr c,ultrabox_jump_back
	ld hl,ultrabox_shoot_frames
	call ultrabox_frame
	ld (ix+actor.move),000h
	ld (ix+actor.timer),018h
	jp ultrabox_next
; AED4h. Carry when Snake is within 4 of its line.
ultrabox_in_line:
	ld a,(ix+ultrabox.number)
	cp 002h
	jr c,ultrabox_in_line_x
	ld a,(pos_y)
	sub (ix+actor.pos_y)
	jr ultrabox_in_line_test
ultrabox_in_line_x:
	ld a,(pos_x)
	sub (ix+actor.pos_x)
ultrabox_in_line_test:
	sub 0fch
	cp 008h
	ret
; AEEEh. Carry when it was hit, or Snake is within 20h on both axes. The last one left
; never flees.
ultrabox_in_danger:
	call ultrabox_count
	or a
	dec c
	ret z
	ld a,(ix+boss.flash)
	and a
	scf
	ret nz
	call bank_04_05.snake_pos
	ld a,l
	sub (ix+actor.pos_y)
	sub 0e0h
	cp 040h
	ret nc
	ld a,h
	sub (ix+actor.pos_x)
	sub 0e0h
	cp 040h
	ret
; AF0Fh. State 4. Shoots every 8 frames, for 18h frames. After two such rounds it jumps
; back. Otherwise it walks again.
ultrabox_shoot:
	dec (ix+actor.timer)
	jr z,ultrabox_shoot_end
	ld a,(ix+actor.timer)
	and 007h
	jp z,bank_04_05.ultrabox_fire
	ret
ultrabox_shoot_end:
	inc (ix+ultrabox.rounds)
	ld a,(ix+ultrabox.rounds)
	cp 002h
	jp nc,ultrabox_jump_back
	call ultrabox_chase
	call rand_byte
	and 01fh
	ld (ix+actor.timer),a
	dec (ix+actor.state)
	ret
; AF37h. State 5. In the air, then at its side again, state 0.
ultrabox_back:
	dec (ix+actor.timer)
	jp nz,ultrabox_fall_step
	ld a,(ix+ultrabox.number)
	ld b,a
	add a,a
	add a,b
	ld hl,ultrabox_places
	call add_hl_a
	ld a,(ix+ultrabox.number)
	cp 002h
	jr nc,ultrabox_back_x
	ld a,(hl)
	ld (ix+actor.pos_y),a
	inc hl
	jr ultrabox_back_frame
ultrabox_back_x:
	inc hl
	ld a,(hl)
	ld (ix+actor.pos_x),a
ultrabox_back_frame:
	inc hl
	ld a,(hl)
	ld (ix+actor.frame),a
	xor a
	ld (ix+actor.pos_y_frac),a
	ld (ix+actor.pos_x_frac),a
	ld (ix+actor.move),a
	ld (ix+actor.state),a
	ret
ultrabox_back_frames:
	defb 008h,009h,00ah,00bh
ultrabox_shoot_frames:
	defb 002h,000h,006h,004h
; State 6. It explodes. For the last one the boss explosion song plays.
ultrabox_one_beaten:
	ld (ix+actor.timer),00ch
	ld (ix+actor.frame),080h
	ld (ix+actor.move),000h
	call boss_burst_load_0e
	call ultrabox_next
	call ultrabox_count
	dec c
	jp nz,sfx_explosion
	call snd_stop_sfx
	jp bgm_boss_explosion
; C is how many of the four are left.
ultrabox_count:
	ld hl,bosses
	ld bc,00400h
ultrabox_count_loop:
	ld a,(hl)
	and a
	jr z,ultrabox_count_next
	inc c
	ld d,h
	ld e,l
ultrabox_count_next:
	ld a,020h
	call add_hl_a
	djnz ultrabox_count_loop
	ret
; AFABh. State 7. The pictures of that, then its slot is empty.
ultrabox_burst:
	dec (ix+actor.timer)
	jr z,ultrabox_gone
	ld a,(ix+actor.timer)
	and 003h
	ret nz
	inc (ix+actor.frame)
	ret
; AFBAh. Empties the slot and hides its sprites.
ultrabox_gone:
	ld (ix+actor.kind),000h
	push ix
	pop hl
	ld de,bosses
	or a
	sbc hl,de
	srl l
	ld de,sprite_attr+028h
	add hl,de
	ld a,0e0h
	ld bc,0000fh
	jp fill_with
; Y, X and frame at the sides, as in ultrabox_spots.
ultrabox_places:
	defb 01ch,060h,009h,0b0h,060h,008h,070h,024h,00bh,070h,09ch,00ah
; AFE1h. Facing and pose after a CONTINUE. On the Zanzibar exterior (zone 0) he starts
; crawling from cell0 5 up. On prison B1 with story_has_cartridge set he starts at (32h,
; 52h) on screen 5.
restart_facing:
	ld a,003h
	ld (exterior_colors),a
	ld a,(pager_index)
	ld b,a
	and a
	jr nz,restart_prison_b1
	ld a,(cell0)
	ld c,a
	dec a
	jr nz,restart_crawl
	xor a
	ld (exterior_colors),a
restart_crawl:
	ld a,c
	cp 005h
	jr c,restart_prison_b1
	xor a
	ld (crouch_phase),a
	inc a
	ld (crouched),a
	ld (gait),a
	ld (gait_wait),a
	inc a
	ld (player_state),a
	ld (op_id),a
restart_prison_b1:
	ld a,002h
	ld (dir),a
	ld a,b
	cp 013h
	jr nz,restart_facing_end
	ld a,(story_flags+(story_has_cartridge>>3))
	and 080h>>(story_has_cartridge&7)
	jr z,restart_facing_end
	ld a,032h
	ld (pos_y),a
	ld a,052h
	ld (pos_x),a
	ld hl,00804h
	ld (cell0),hl
	ld a,005h
	ld (screen_id),a
restart_facing_end:
	ld a,b
	ret
; B03Ah. After a CONTINUE, entry_pos is set on pager 0Ah screen 9, and Pettrovich in bosses+020h
; goes back to state 11h.
restart_boss:
	ld a,(pager_index)
	cp zone_tower_rear
	jr nz,restart_pettrovich
	ld a,(screen_id)
	cp 009h
	jr nz,restart_pettrovich
	ld hl,00c30h
	ld (entry_pos),hl
	ld a,004h
	ld (entry_dir),a
restart_pettrovich:
	ld hl,bosses+020h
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
	ld (hl),060h
	inc hl
	inc hl
	ld (hl),070h
	ret
; B06Bh. Where a CONTINUE starts once Metal Gear is beaten. On the escape (zone 11h) and
; after Big Boss it is cell (4, 7) of prison B3, without Holly's handgun, and with
; Holly's return, the last stand and the helicopter still to come. With Grey Fox still
; to beat it is cell (3, 9), and the gear burns, or (2, 9) when the pack is already
; empty. With Big Boss still to beat it is cell (2, 8), with the cartridge and nothing
; else.
restart_zone:
	ld a,(pager_index)
	cp zone_prison_escape
	jr nz,restart_after_metal_gear
	ld a,012h
	ld (checkpoint),a
	ld (pager_index),a
	jr restart_escape
restart_after_metal_gear:
	cp 012h
	ret nz
	ld a,(boss_progress+1)
	inc a
	ret nz
	ld a,(boss_progress+8)
	inc a
	jr nz,restart_grey_fox
	ld a,(boss_progress+9)
	inc a
	jr nz,restart_big_boss
restart_escape:
	ld hl,story_flags
	res 7-(story_last_stand&7),(hl)
	inc hl
	res 7-(story_helicopter_came&7),(hl)
	ld hl,story_flags+(story_holly_back>>3)
	res 7-(story_holly_back&7),(hl)
	xor a
	ld (follow_mode),a
	ld (weapon_recs),a
	ld (weapon_recs+item.count),a
	ld (weapon_recs+item.count_hi),a
	ld hl,pins_taken
	ld (hl),0feh
	inc hl
	ld (hl),0ffh
	ld hl,00704h
	ld bc,0a001h
	jr restart_put
restart_grey_fox:
	ld a,001h
	ld (grey_fox_on),a
	ld (fox_theme_due),a
	ld a,boss_grey_fox
	ld (bosses+020h),a
	ld a,(gear_dropped)
	inc a
	jr z,restart_fox_door
	call discard_start_0e
	ld hl,00903h
	ld c,002h
	jr restart_put_y
restart_fox_door:
	ld a,005h
	ld (bosses+020h+actor.state),a
	ld hl,00802h
	ld (bosses+020h+actor.cell0),hl
	ld a,060h
	ld (bosses+020h+actor.pos_y),a
	ld a,050h
	ld (bosses+020h+actor.pos_x),a
	ld hl,00902h
restart_face_left:
	ld c,003h
restart_put_y:
	ld b,068h
restart_put:
	ld (cell0),hl
	ld a,b
	ld (pos_y),a
	ld a,060h
	ld (pos_x),a
	ld a,c
	ld (dir),a
	ret
restart_big_boss:
	ld hl,weapon_recs
	ld bc,000ffh
	call fill_byte
	ld hl,pin_flags
	ld bc,0000fh
	call fill_byte
	ld a,001h
	ld (big_boss_on),a
	ld (rec_cartridge),a
	ld a,boss_big_boss
	ld (bosses+040h),a
	ld hl,00802h
	jr restart_face_left
; B128h. A guard or a camera has seen Snake. Nothing while Snake is in states 14h or
; from act_death (1Bh) up. The green beret and the two masked men of Zanzibar 3F have
; their own answer. A camera plays song 8Eh, the others 8Ch. All actors get the alarm
; (actors_alert), the alert's quota is set, and phase becomes phase_alert, or phase_lock
; in a place where the alert never ends by itself. The anthem is called off.
raise_alert:
	ld a,(player_state)
	cp act_dying
	ret z
	sub act_death
	ret nc
	call bank_04_05.send_soon
	call sent_slots_clear
	xor a
	ld (anthem_phase),a
	ld a,(gfx_id)
	and a
	ld a,(entry_dir)
	jr z,raise_alert_way
	ld a,(room_entry_dir)
raise_alert_way:
	ld (entry_dir_kept),a
	ld a,(ix+actor.kind)
	cp kind_guard_green
	jp z,green_guard_alert
	cp 004h
	jp z,mask_z3f_alert
	cp 005h
	jp z,mask_z3f_2_alert
raise_alert_song:
	ld a,(player_state)
	cp act_dying
	ret z
	sub act_death
	ret nc
	ld a,(ix+actor.kind)
	cp kind_camera
	jr z,raise_alert_camera
	call bgm_spotted
	jr alert_start
raise_alert_camera:
	call bgm_spotted_sensor
	jr alert_start
; B176h. A beam or the sonar comes in here (alert_by_sensor): song 8Eh has been played.
alert_tail:
	ld a,(gfx_id)
	and a
	ld a,(entry_dir)
	jr z,alert_tail_way
	ld a,(room_entry_dir)
alert_tail_way:
	ld (entry_dir_kept),a
alert_start:
	call actors_alert
	xor a
	ld (song_wait),a
	ld h,a
	ld l,a
	ld (song_due),hl
	ld (alert_losses),a
	ld a,(guards_here)
	ld (alert_guards),a
	ld a,(screen_id)
	ld c,a
	ld a,(pager_index)
	ld b,a
	cp 007h
	jr nz,alert_lock_tower_rear
	ld a,c
	cp 009h
	jr z,alert_locked
	cp 00ch
	jr z,alert_locked
alert_lock_tower_rear:
	ld a,b
	cp 00ah
	jr nz,alert_lock_1f
	ld a,c
	cp 015h
	jr z,alert_locked
alert_lock_1f:
	ld a,b
	dec a
	jr nz,alert_lock_3f
	ld a,c
	cp 016h
	jr z,alert_locked
alert_lock_3f:
	ld a,b
	cp 003h
	jr nz,alert_lock_4f
	ld a,c
	and a
	jr z,alert_locked
	cp 005h
	jr z,alert_locked
	cp 00ch
	jr z,alert_locked
	cp 010h
	jr z,alert_locked
alert_lock_4f:
	ld a,b
	cp 004h
	jr nz,alert_lock_tower_1
	ld a,c
	cp 006h
	jr z,alert_locked
alert_lock_tower_1:
	ld a,b
	cp 00bh
	jr nz,alert_lock_rooms
	ld a,c
	cp 002h
	jr z,alert_locked
alert_lock_rooms:
	ld b,phase_alert
	ld a,(gfx_id)
	cp 002h
	jr z,alert_locked
	cp 00dh
	jr z,alert_locked
	cp 018h
	jr z,alert_locked
	cp 02eh
	jr z,alert_locked
	cp 031h
	jr z,alert_locked
	cp 032h
	jr nz,alert_phase_put
alert_locked:
	ld b,phase_lock
alert_phase_put:
	ld a,b
	ld (phase),a
	call alert_quota_set
	jp bank_04_05.radar_reset_0e
; B214h. Empties the last four actor slots, where the guards who are sent go. Guards
; (kinds below 10h) and cameras stay.
sent_slots_clear:
	ld hl,beam_actors
	ld b,004h
sent_slots_loop:
	push bc
	push hl
	ld a,(hl)
	cp kind_camera
	jr z,sent_slots_next
	cp 010h
	jr c,sent_slots_next
	ld bc,0003fh
	call fill_byte
sent_slots_next:
	pop hl
	ld bc,00040h
	add hl,bc
	pop bc
	djnz sent_slots_loop
	ret
; B233h. How many guards this alert may use: alert_quota_base for the rank, and one for
; each actor on Snake's screen.
alert_quota_set:
	ld a,(rank)
	and 007h
	ld hl,alert_quota_base
	call add_hl_a
	ld c,(hl)
	push ix
	ld ix,actors
	ld b,018h
alert_quota_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,alert_quota_next
	call bank_04_05.actor_cell
	jr nz,alert_quota_next
	inc c
alert_quota_next:
	ld de,00040h
	add ix,de
	djnz alert_quota_loop
	pop ix
	ld a,c
	ld (alert_quota),a
	ret
alert_quota_base:
	defb 003h,003h,004h,005h,006h,007h,008h,008h
; B269h. All enemy shots are gone.
enemy_shots_end:
	ld ix,enemy_shots
	ld b,006h
enemy_shots_end_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,enemy_shots_end_next
	push bc
	push bc
	call bank_04_05.enemy_shot_end
	pop bc
	pop bc
enemy_shots_end_next:
	ld de,00010h
	add ix,de
	djnz enemy_shots_end_loop
	ret
; B284h. The alarm for every actor: guards_here and truck_guards_left start again from
; 0, the enemy's shots are gone, and each actor does its part (actor_alert).
actors_alert:
	push ix
	xor a
	ld (guards_here),a
	ld (truck_guards_left),a
	call enemy_shots_end
	ld ix,actors
	ld b,018h
actors_alert_loop:
	ld a,(ix+actor.kind)
	and a
	push hl
	push bc
	call nz,actor_alert
	pop bc
	pop hl
	ld de,00040h
	add ix,de
	djnz actors_alert_loop
	pop ix
	ret
; B2ABh. By kind: a man asleep, the man in the sauna, a guard, or a camera. The others
; take no notice.
actor_alert:
	and 07fh
	cp kind_guard_sleep
	jp z,sleep_guard_alert
	cp kind_sauna_man
	jr z,sauna_man_alert
	cp 010h
	jr c,guard_alert
	sub 010h
	call dispatch_a
	defw actor_alert_none, actor_alert_none, actor_alert_none, actor_alert_none, actor_alert_none, camera_alert, actor_alert_none, actor_alert_none, actor_alert_none
; B2D1h. State 7.
sauna_man_alert:
	ld (ix+actor.state),007h
	ret
; B2D6h. A guard. Before the first alarm, his way and frame on his route are kept. One
; who is on Snake's screen and in the same kind of place starts over (state 0, after 4
; frames) and counts in guards_here. Any other is put on hold, bit 7 of his kind. The
; green berets stay what they are. All others are plain guards from now on.
guard_alert:
	ld a,(phase)
	and a
	jr nz,guard_alert_stop
	ld a,(ix+actor.frame)
	ld (ix+guard.route_frame),a
	ld a,(ix+actor.move)
	ld (ix+guard.route_move),a
guard_alert_stop:
	ld (ix+actor.move),000h
	call bank_04_05.place_test_keep
	jr c,guard_alert_hold
	call bank_04_05.actor_cell
	jr z,guard_alert_here
guard_alert_hold:
	set 7,(ix+actor.kind)
	ret
guard_alert_here:
	res 7,(ix+actor.kind)
	ld (ix+actor.state),000h
	ld hl,guards_here
	inc (hl)
	ld (ix+actor.wait),004h
	ld a,(ix+actor.kind)
	sub 002h
	cp 002h
	ret c
	ld (ix+actor.kind),001h
; B317h. No answer.
actor_alert_none:
	ret
; B318h. A man asleep: state 5 if he is on Snake's screen, and he counts in guards_here.
; State 4 if not.
sleep_guard_alert:
	call bank_04_05.actor_cell
	ld a,004h
	jr nz,sleep_guard_alert_put
	inc a
sleep_guard_alert_put:
	ld (ix+actor.state),a
	call bank_04_05.actor_cell
	ret nz
	ld hl,guards_here
	inc (hl)
	ret
; B32Ch. A camera stops, state 3. Its state, way and frame are kept for later. On
; Snake's screen its sprites are freed, and it is drawn into the map.
camera_alert:
	ld a,(ix+actor.state)
	cp 003h
	ret nc
	ld (ix+camera.kept_state),a
	ld a,(ix+actor.move)
	ld (ix+camera.route_move),a
	ld a,(ix+actor.frame)
	ld (ix+camera.route_frame),a
	ld (ix+actor.state),003h
	call bank_04_05.actor_cell
	ret nz
	call bank_04_05.sprite_slots_addr
	call bank_04_05.sprite_slots_free_far
; B34Fh. Draws a camera into the map: 10h by 10h from (28h + 10h for each frame, B0h) to
; 8 left of its X and 0Fh above its Y, on the page that shows.
camera_draw:
	ld a,(ix+actor.frame)
	add a,a
	add a,a
	add a,a
	add a,a
	add a,028h
	ld h,a
	ld l,0b0h
	ld a,(ix+actor.pos_x)
	sub 008h
	ld d,a
	ld a,(ix+actor.pos_y)
	sub 00fh
	ld e,a
	ld bc,01010h
	ld a,(vram_page)
	and a
	ld a,0c8h
	jr z,camera_draw_go
	ld a,0d8h
camera_draw_go:
	jp lmmm
; B377h. Draws every camera on Snake's screen that has stopped, after the map has been
; drawn again.
camera_blit:
	ld ix,actors
	ld b,018h
camera_blit_loop:
	ld a,(ix+actor.kind)
	cp kind_camera
	jr nz,camera_blit_next
	call bank_04_05.actor_cell
	jr nz,camera_blit_next
	ld a,(ix+actor.state)
	cp 003h
	call z,camera_draw
camera_blit_next:
	ld de,00040h
	add ix,de
	djnz camera_blit_loop
	ret
; B399h. The green beret has seen Snake: he runs, at speed 5, and that is all the first
; time. On screen 0Ch he raises the alarm like the others.
green_guard_alert:
	ld a,(ix+guard.speed)
	cp 005h
	ret z
	ld a,(screen_id)
	cp 00ch
	jr z,green_guard_ring
	call bgm_spotted
	ld a,005h
	ld (ix+guard.speed),a
	ld a,(ix+actor.state)
	dec a
	jr z,green_guard_go
	ld (ix+actor.timer),001h
	cp 008h
	ret nz
	ld a,(ix+guard.kept_frame)
	ld (ix+actor.frame),a
green_guard_go:
	ld a,(ix+actor.frame)
	rra
	and 003h
	jp bank_04_05.guard_walk_0e
green_guard_ring:
	ld a,(ix+actor.kind)
	and 07fh
	cp 00ah
	jr z,green_guard_kind
	sub 002h
	cp 002h
	ld a,002h
	jr c,green_guard_kind
	ld a,001h
green_guard_kind:
	ld (ix+actor.kind),a
	jp raise_alert_song
; B3E3h. The masked man of 3F screen 00h. In the dark (dark_3f_00) he is a guard like
; the others. With the light on he goes to the switch, to put it out: states 15h to 17h.
mask_z3f_alert:
	ld a,(dark_3f_00)
	and a
	jp nz,raise_alert_song
	ld hl,01504h
	ld de,01604h
	ld b,017h
	jr mask_switch_alert
; B3F4h. The masked man of 3F screen 10h, in the same way: states 18h to 1Ah.
mask_z3f_2_alert:
	ld a,(dark_3f_10)
	and a
	jp nz,raise_alert_song
	ld hl,01804h
	ld de,01a06h
	ld b,019h
; B403h. The alarm, phase_lock at once, and the radar goes. Then his first state on the
; way to the switch, by where he stands.
mask_switch_alert:
	push hl
	push de
	push bc
	call bgm_spotted
	call actors_alert
	ld a,003h
	ld (phase),a
	call bank_04_05.radar_reset_0e
	pop bc
	pop de
	pop hl
	ld a,(ix+actor.dpos0)
	and a
	jr nz,mask_switch_below
mask_switch_side:
	ld a,(ix+actor.pos_y)
	cp 060h
	jr c,mask_switch_put
	ex de,hl
mask_switch_put:
	ld (ix+actor.state),h
	ld (ix+actor.frame),l
	jr green_guard_go
mask_switch_below:
	ld a,(ix+actor.pos_y)
	cp 0b0h
	jr nc,mask_switch_side
	ld (ix+actor.state),b
	ld (ix+actor.frame),002h
	jr green_guard_go
; B43Dh. Snake punches, facing up. If a light switch is there, it flips: the byte of
; that dark place changes, and the screen is drawn again with the light on, or dark.
light_switch_punch:
	ld a,(dir)
	dec a
	ret nz
	ld hl,light_switches
light_switch_next:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,light_switch_skip
	inc hl
	ld a,(hl)
	cp 0ffh
	ld b,a
	ld a,(screen_id)
	jr nz,light_switch_box
	ld b,00ch
	ld a,(gfx_id)
light_switch_box:
	cp b
	jr nz,light_switch_skip
	inc hl
	ld a,(pos_y)
	cp (hl)
	jr c,light_switch_skip
	ld a,(hl)
	add a,014h
	ld b,a
	ld a,(pos_y)
	cp b
	jr nc,light_switch_skip
	inc hl
	ld a,(pos_x)
	cp (hl)
	jr c,light_switch_skip
	ld a,(hl)
	add a,010h
	ld b,a
	ld a,(pos_x)
	cp b
	jr nc,light_switch_skip
	inc hl
	ld e,(hl)
	pop hl
	ld hl,dark_3f_00
	ld d,000h
	add hl,de
	ld a,(hl)
	xor 001h
	ld (hl),a
	push af
	call sfx_switch
	pop af
	jp z,lights_on_0d
	jp dark_screen_draw_0d
light_switch_skip:
	pop hl
	ld a,005h
	call add_hl_a
	jr light_switch_next
; Zone, screen (FFh is room 0Ch), Y, X, and which byte from dark_3f_00 on. The box is
; 14h high and 10h wide. FFh ends the list.
light_switches:
	defb 003h, 000h, 0a4h, 047h, 000h
	defb 003h, 010h, 0a4h, 0a7h, 001h
	defb 003h, 0ffh, 044h, 087h, 002h
	defb 004h, 00eh, 064h, 010h, 004h
	defb 0ffh
; B4B9h. Arms the sonar for this screen. A room, a truck, an alarm
; already up, or the binoculars leave it off. sonar_rooms is zone, screen,
; Y, X. A match saves the background, draws the first square, and plays
; sfx_sonar.
sonar_arm:
	xor a
	ld (sonar_on),a
	ld a,(gfx_id)
	or a
	ret nz
	ld a,(in_truck)
	or a
	ret nz
	ld a,(phase)
	or a
	ret nz
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	ld hl,sonar_rooms
sonar_arm_next:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call sonar_match
	pop hl
	ld a,(sonar_on)
	or a
	jr nz,sonar_begin
	ld de,00004h
	add hl,de
	jr sonar_arm_next
; B4EAh. Returns unless the record matches pager_index and screen_id.
; E takes the Y byte and D the X byte, and sonar_on increments.
sonar_match:
	ld a,(pager_index)
	cp (hl)
	ret nz
	inc hl
	ld a,(screen_id)
	cp (hl)
	ret nz
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,sonar_on
	inc (hl)
	ret
; B4FAh. One sonar. Zone, screen, Y, X. FFh ends the list.
sonar_rooms:
	defb zone_zanzibar_3f, 003h, 068h, 050h	; screen 03. Y 68h, X 50h.
	defb zone_zanzibar_3f, 004h, 078h, 070h	; screen 04. Y 78h, X 70h.
	defb zone_zanzibar_3f, 013h, 068h, 070h	; screen 13h. Y 68h, X 70h.
	defb zone_zanzibar_4f, 00bh, 068h, 050h	; screen 0Bh. Y 68h, X 50h.
	defb zone_tower_rear, 009h, 048h, 050h	; screen 09. Y 48h, X 50h. Open road, left of the truck.
	defb zone_tower_rear, 00ah, 048h, 030h	; screen 0Ah. Y 48h, X 30h. Open ground, left of the truck.
	defb zone_tower_floor_10, 006h, 048h, 040h	; screen 06. Y 48h, X 40h. The pause flips Y by C0h.
	defb 0ffh
sonar_begin:
	call sonar_init
	call sonar_backup
	call sonar_show
	jp sfx_sonar
; B527h. State 0, wait 2, the matched origin, radius 4, and sonar_save clear.
sonar_init:
	ld hl,sonar_state
	xor a
	ld (hl),a
	inc hl
	ld (hl),002h
	inc hl
	ld (hl),e
	inc hl
	ld (hl),d
	inc hl
	ld (hl),004h
	inc hl
	ld (hl),a
	ret
; B539h. Copies the background onto the other page, from the origin minus
; 30h, 62h on a side. Tower floor 10 saves C4h down from Y 18h, so both
; flipped origins fit in the one copy.
sonar_backup:
	ld a,(sonar_y)
	sub 030h
	ld l,a
	ld a,(sonar_x)
	sub 030h
	ld h,a
	ld b,062h
	ld c,b
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr nz,sonar_backup_size
	ld c,0c4h
	ld l,018h
sonar_backup_size:
	ld d,h
	ld e,l
	jp hmmm_to_other
; B558h. One frame of the sonar. A room, a truck, or the B2 refuse bar at
; pusher_on returns. sonar_on clear returns. sonar_save set recopies the
; background. Binoculars leave the square where it is. A catch counts
; sonar_delay down and then raises the alarm.
sonar_tick:
	ld a,(gfx_id)
	or a
	ret nz
	ld a,(in_truck)
	or a
	ret nz
	ld a,(pusher_on)
	or a
	ret nz
	ld a,(sonar_on)
	or a
	ret z
	ld hl,sonar_save
	ld a,(hl)
	or a
	jr nz,sonar_resave
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	ld a,(sonar_hit)
	or a
	jr nz,sonar_alarm
	call sonar_step
	jp sonar_catch
sonar_resave:
	ld (hl),000h
	jr sonar_backup
; B58Ah. At 0 the square is wiped at radius 30h, the ping is disarmed,
; and alert_by_sensor_0e plays song 8Eh and enters alert_tail. That tail stores
; phase_alert except on its lock list. Tower rear screen 09 is not on
; the list.
sonar_alarm:
	ld hl,sonar_delay
	dec (hl)
	ret nz
	ld a,030h
	ld (sonar_radius),a
	call sonar_hide
	xor a
	ld (sonar_hit),a
	ld (sonar_on),a
	call alert_by_sensor_0e
	jp actor_sprites_load_0e
; B5A3h. State 0 draws a larger square every two frames. Past 30h the
; state advances and the radius returns to 4. State 1 wipes the same way.
; State 2 waits 30h frames, then draws again and plays sfx_sonar. Tower
; floor 10 skips the wait and flips sonar_y by C0h, so screen 06 alternates
; Y 48h and Y 88h.
sonar_step:
	ld a,(sonar_state)
	dec a
	jr z,sonar_wipe
	dec a
	jr z,sonar_hold
	ld hl,sonar_wait
	dec (hl)
	ret nz
	ld (hl),002h
	ld a,(sonar_radius)
	add a,008h
	ld (sonar_radius),a
	cp 031h
	jr nc,sonar_next
	jr sonar_show
sonar_next:
	ld a,004h
	ld (sonar_radius),a
	ld hl,sonar_state
	inc (hl)
	ret
sonar_wipe:
	ld hl,sonar_wait
	dec (hl)
	ret nz
	ld (hl),002h
	ld a,(sonar_radius)
	add a,008h
	ld (sonar_radius),a
	cp 031h
	jr nc,sonar_pause
	jr sonar_hide
sonar_pause:
	call sonar_next
	ld a,030h
	ld (sonar_wait),a
	ld a,(pager_index)
	cp zone_tower_floor_10
	ret nz
	ld a,(sonar_y)
	xor 0c0h
	ld (sonar_y),a
	ret
sonar_hold:
	ld hl,sonar_wait
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr z,sonar_restart
	dec (hl)
	ret nz
sonar_restart:
	ld (hl),002h
	xor a
	ld (sonar_state),a
	call sonar_show
	jp sfx_sonar
; B60Fh. Copies the square back from the other page. The side is twice
; the radius plus 2, so the outline goes with it.
sonar_hide:
	call sonar_corner
	ld d,h
	ld e,l
	ld a,b
	add a,a
	add a,002h
	ld b,a
	ld c,a
	jp hmmm_from_other
; B61Dh. Draws the outline in color 0Ah. The side is twice the radius.
sonar_show:
	call sonar_corner
	ld a,b
	add a,a
	ld d,a
	ld e,a
	ld c,00ah
	ld a,(vram_page)
	jp rect
; B62Ch. B is the radius. HL is the top-left: L is Y, H is X.
sonar_corner:
	ld a,(sonar_radius)
	ld b,a
	ld a,(sonar_y)
	sub b
	ld l,a
	ld a,(sonar_x)
	sub b
	ld h,a
	ret
; B63Ah. Phase is up. Wipe a 30h square and disarm.
sonar_clear:
	ld a,030h
	ld (sonar_radius),a
	call sonar_hide
	xor a
	ld (sonar_on),a
	ret
; B648h. Phase set disarms. The pause does not test. The remote missile
; and the mouse are tested first. The player point is pos_y minus 8 and
; pos_x, and both axes have to fall inside the reach.
sonar_catch:
	ld a,(phase)
	or a
	jr nz,sonar_clear
	ld a,(sonar_state)
	cp 002h
	ret z
	call sonar_shot
	ld a,(sonar_hit)
	or a
	ret nz
	call sonar_reach
	ld c,a
	ld a,(pos_y)
	sub 008h
	ld e,a
	ld a,(pos_x)
	ld d,a
	ld a,(sonar_y)
	sub e
	jr nc,sonar_catch_x
	neg
sonar_catch_x:
	cp c
	ret nc
	ld a,(sonar_x)
	sub d
	jr nc,sonar_catch_y
	neg
sonar_catch_y:
	cp c
	ret nc
; B67Ch. The catch. sonar_delay is 4 frames.
sonar_mark:
	ld hl,sonar_hit
	ld (hl),001h
	inc hl
	ld (hl),004h
	ret
; B687h. The first shots slot, when it is the remote missile or the mouse.
; The point is pos_y minus 8 and pos_x plus 10h.
sonar_shot:
	ld a,(shots)
	cp fired_mouse
	jr z,sonar_shot_box
	cp fired_remote
	ret nz
sonar_shot_box:
	call sonar_reach
	ld c,a
	ld hl,shots+actor.pos_y
	ld a,(hl)
	sub 008h
	ld e,a
	inc hl
	inc hl
	ld a,(hl)
	add a,010h
	ld d,a
	ld a,(sonar_y)
	sub e
	jr nc,sonar_shot_x
	neg
sonar_shot_x:
	cp c
	ret nc
	ld a,(sonar_x)
	sub d
	jr nc,sonar_shot_y
	neg
sonar_shot_y:
	cp c
	ret nc
	jr sonar_mark
; B6B8h. While the squares are being wiped the reach is 30h, larger than
; the last ring. Otherwise it is the radius on screen.
sonar_reach:
	ld a,(sonar_state)
	dec a
	ld a,030h
	ret z
	ld a,(sonar_radius)
	ret
; B6C3h. Arms the infrared beams when phase is 0. Pager 3 uses beam_hdrs
; and matches screen_id. gfx 0Dh uses beam_hdr_0d. gfx 31h uses
; beam_hdr_31_6 when cell1 is 6 (room 31 screen 1) and beam_hdr_31
; otherwise (room 31 screen 3, cell1 8). cell1 7 is the corridor and
; returns. Sets story_at_beams, which Miller's cigarette record (text_miller_beams) tests.
beam_arm:
	xor a
	ld (beam_on),a
	ld hl,story_flags+(story_at_beams>>3)
	res 7-(story_at_beams&7),(hl)
	call beam_clear
	ld a,(phase)
	or a
	ret nz
	ld a,(gfx_id)
	or a
	jr nz,beam_arm_room
	ld a,(pager_index)
	ld hl,bank_38.beam_hdrs
	cp zone_zanzibar_3f
	ret nz
beam_arm_go:
	call beam_load_0e
	ld hl,story_flags+(story_at_beams>>3)
	set 7-(story_at_beams&7),(hl)
	jr beam_draw
beam_arm_room:
	cp 00dh
	ld hl,bank_38.beam_hdr_0d
	jr z,beam_arm_go
	cp 031h
	ret nz
	ld a,(cell1)
	cp 007h
	ret z
	cp 006h
	ld hl,bank_38.beam_hdr_31_6
	jr z,beam_arm_go
	ld hl,bank_38.beam_hdr_31
	jr beam_arm_go
; B709h. Clears the eight beam slots.
beam_clear:
	ld hl,beam_slots
	ld bc,0003fh
	jp fill_byte
; B712h. Returns unless the cigarettes are equipped. Draws each live
; slot in color 0Ah and stops at the first empty one.
beam_draw:
	ld a,(equipped_item)
	dec a                         ; cigarettes
	ret nz
	ld ix,beam_slots
	ld b,008h
beam_draw_slot:
	ld a,(ix+beam.slot)
	or a
	ret z
	push bc
	call beam_line
	pop bc
	ld de,00008h
	add ix,de
	djnz beam_draw_slot
	ret
; B72Fh. Saves the slot's rectangle on the other page, then draws it.
; len_y of 3 or more is a vertical line. Otherwise the line is
; horizontal and the length is len_x.
beam_line:
	call beam_rect
	call hmmm_to_other
	ld l,(ix+beam.y)
	ld h,(ix+beam.x)
	ld c,00ah
	ld a,(ix+beam.len_y)
	cp 003h
	ld b,a
	ld a,(vram_page)
	jp nc,line_y
	ld b,(ix+beam.len_x)
	jp line_x
; B74Fh. Origin in HL and DE. BC is one taller and two wider than the
; line, so the wipe covers the stroke.
beam_rect:
	ld l,(ix+beam.y)
	ld h,(ix+beam.x)
	ld c,(ix+beam.len_y)
	inc c
	ld b,(ix+beam.len_x)
	inc b
	inc b
	ld e,l
	ld d,h
	ret
; B761h. Returns when the beams are off. Phase set wipes them and
; clears beam_on. Otherwise tests the slots, then counts beam_timer
; down. At 0 it reloads 20h, wipes, cycles beam_pat, and refills from
; the pattern id at beam_pats.
beam_tick:
	ld a,(beam_on)
	or a
	ret z
	ld a,(phase)
	or a
	jr nz,beam_stop
	call beam_test
	ld hl,beam_timer
	dec (hl)
	ret nz
	ld (hl),020h
	call beam_wipe
	call beam_clear
	call beam_cycle
	ld hl,beam_pats
	call add_hl_a
	ld a,(hl)
	call beam_fill_0e
	jp beam_draw
; B78Ch. Next of the four pattern ids.
beam_cycle:
	ld hl,beam_pat
	ld a,(hl)
	inc a
	and 003h
	ld (hl),a
	ret
beam_stop:
	call beam_wipe
	call beam_clear
	xor a
	ld (beam_on),a
	ld hl,beam_timer
	ld (hl),001h
	ret
; B7A5h. Returns unless the cigarettes are equipped. Copies each live
; slot back from the other page and stops at the first empty one.
beam_wipe:
	ld a,(equipped_item)
	dec a                         ; cigarettes
	ret nz
	ld ix,beam_slots
	ld b,008h
beam_wipe_slot:
	ld a,(ix+beam.slot)
	or a
	ret z
	push bc
	call beam_rect
	call hmmm_from_other
	pop bc
	ld de,00008h
	add ix,de
	djnz beam_wipe_slot
	ret
; B7C5h. Returns when phase or edge_id is set. Tests the player, then
; the kind 6 or 8 actor at shots, against each live slot. Stops at the
; first empty slot. A hit does not return.
beam_test:
	ld a,(phase)
	or a
	ret nz
	ld a,(edge_id)
	or a
	ret nz
	ld ix,beam_slots
	ld b,008h
beam_test_slot:
	ld a,(phase)
	or a
	ret nz
	ld a,(ix+beam.slot)
	or a
	ret z
	push bc
	call beam_player
	call beam_actor
	pop bc
	ld de,00008h
	add ix,de
	djnz beam_test_slot
	ret
; B7EFh. The mouse or the remote missile at shots. The box is that actor's pos_y and pos_x
; plus 10h, 10h by 10h.
beam_actor:
	ld a,(shots)
	cp fired_mouse
	jr z,beam_actor_box
	cp fired_remote
	ret nz
beam_actor_box:
	ld hl,shots+actor.pos_y
	ld a,(hl)
	inc hl
	inc hl
	add a,010h
	ld e,a
	ld a,(hl)
	add a,010h
	ld d,a
	ld b,010h
	ld c,010h
	jr beam_box
; B80Ch. Player box is pos_x+6, pos_y, 0Ch by 18h. Crouch does not
; shrink it. A hit calls alert_by_sensor_0e, which plays song 8Eh and enters
; alert_tail, and does not return. beam_box overlaps (E, D) size
; (C, B) with the slot's own rectangle, not the saved stroke.
beam_player:
	ld a,(pos_x)
	add a,006h
	ld d,a
	ld a,(pos_y)
	ld e,a
	ld b,00ch
	ld c,018h
beam_box:
	ld l,(ix+beam.y)
	ld h,(ix+beam.x)
	ld a,e
	cp l
	ret c
	ld a,d
	cp h
	ret c
	ld a,l
	add a,(ix+beam.len_y)
	ld l,a
	ld a,h
	add a,(ix+beam.len_x)
	ld h,a
	ld a,d
	sub b
	ld d,a
	ld a,e
	sub c
	ld e,a
	ld a,l
	cp e
	ret c
	ld a,h
	cp d
	ret c
	call alert_by_sensor_0e
	jp actor_sprites_load_0e
; B842h. The sight sector for this frame. kind_camera reads camera_sectors, kind_boy
; returns FFh (guard_sight rejects it), kind_sauna_man reads sauna_man_sectors, kind_guard_sleep reads
; sleep_guard_sectors, and any other kind, including kind_guard, reads guard_sectors. Walking
; frames 0..7 look straight along the facing: up is 6, down 2, left 4,
; right 0. Frames 8..0Fh look along the diagonal to either side of it.
look_sector:
	ld a,(ix+actor.kind)
	and 07fh
	ld hl,camera_sectors
	cp kind_camera
	jr z,look_sector_get
	cp kind_boy
	jr z,look_sector_none
	ld hl,sauna_man_sectors
	cp kind_sauna_man
	jr z,look_sector_get
	ld hl,sleep_guard_sectors
	cp kind_guard_sleep
	jr z,look_sector_get
	ld hl,guard_sectors
look_sector_get:
	ld a,(ix+actor.frame)
	call add_hl_a
	ld a,(hl)
	ret
look_sector_none:
	ld a,0ffh
	ret
guard_sectors:
	defb 006h, 006h, 002h, 002h, 004h, 004h, 000h, 000h
	defb 005h, 007h, 001h, 003h, 003h, 005h, 007h, 001h
sauna_man_sectors:
	defb 006h, 006h, 002h, 002h, 004h, 005h, 003h
sleep_guard_sectors:
	defb 0ffh, 002h, 003h, 002h, 001h, 0ffh
; The frame is the sector: 0 up, 1 down, 2 left, 3 right.
camera_sectors:
	defb 000h, 001h, 002h, 003h
; B88Fh. An actor that walks off the screen comes in on the next one: its cell and its
; place change, and its sprites are put off the screen. The tank goes right to the edge.
actor_cross_edge:
	ld a,(ix+actor.kind)
	ld d,a
	cp kind_tank
	ld b,002h
	jr z,actor_cross_limits
	ld b,010h
actor_cross_limits:
	ld a,(ix+actor.pos_y)
	cp b
	jr c,actor_cross_up
	cp 0c0h
	jr nc,actor_cross_down
	ld a,(ix+actor.kind)
	cp kind_tank
	ld bc,009b9h
	jr nz,actor_cross_x
	ld bc,002c0h
actor_cross_x:
	ld a,(ix+actor.pos_x)
	cp b
	jr c,actor_cross_left
	cp c
	ret c
	ld a,d
	cp kind_tank
	jr nz,actor_cross_right
	ld b,000h
actor_cross_right:
	ld (ix+actor.pos_x),b
	ld (ix+actor.pos_x_frac),000h
	inc (ix+actor.cell1)
	jr actor_crossed
actor_cross_left:
	ld (ix+actor.pos_x),c
	ld (ix+actor.pos_x_frac),000h
	dec (ix+actor.cell1)
	jr actor_crossed
actor_cross_down:
	ld a,d
	cp kind_tank
	jr nz,actor_cross_down_go
	ld b,000h
actor_cross_down_go:
	ld (ix+actor.pos_y),b
	ld (ix+actor.pos_y_frac),000h
	dec (ix+actor.cell0)
	jr actor_crossed
actor_cross_up:
	ld (ix+actor.pos_y),0c0h
	ld (ix+actor.pos_y_frac),000h
	inc (ix+actor.cell0)
actor_crossed:
	call bank_04_05.sprite_slots_addr
	ld a,(de)
	and a
	jr z,actor_crossed_new
	ld b,012h
actor_crossed_loop:
	ld a,(de)
	push bc
	push de
	call sprite_slot_one_free
	pop de
	xor a
	ld (de),a
	inc e
	pop bc
	djnz actor_crossed_loop
	or a
	ret
; B90Fh. Frees sprite slot A, counted from 1: its actor_flags byte, and its sprite is
; put off the screen. 0 is none.
sprite_slot_one_free:
	and a
	ret z
	dec a
	ld b,a
	ld hl,actor_flags
	call add_hl_a
	xor a
	ld (hl),a
	ld a,b
	add a,a
	add a,a
	ld hl,sprite_attr+028h
	call add_hl_a
	ld (hl),0e0h
	ret
actor_crossed_new:
	call bank_04_05.actor_cell
	jr nz,actor_crossed_end
	call bank_04_05.actor_colors_load_0e
actor_crossed_end:
	or a
	ret
; B931h. Carry when phase is set and the guard at IX is in an open door. Only
; for the four actors from beam_actors on.
guard_at_open_door:
	push ix
	pop hl
	ld de,beam_actors
	call DCOMPR
	ccf
	ret nc
	ld a,(phase)
	and a
	ret z
	ld iy,doors
	ld b,008h
guard_door_next:
	ld a,(iy+door.kind)
	and a
	jr z,guard_door_skip
	ld a,(iy+door.state)
	cp 002h
	jr nz,guard_door_skip
	ld d,(iy+door.pos_x)
	ld e,(iy+door.pos_y)
	call guard_door_hit
	ret c
guard_door_skip:
	ld de,00010h
	add iy,de
	djnz guard_door_next
	or a
	ret
; B967h. guard_door_tests picks the test by the kind.
guard_door_hit:
	ld a,(iy+door.kind)
	ld hl,guard_door_tests-1
	call add_hl_a
	ld a,(hl)
	call dispatch_a
	defw guard_door_up, guard_door_down, guard_door_left, guard_door_right
guard_door_tests:
	defb 000h, 001h, 002h, 003h, 000h, 001h, 000h, 001h
	defb 000h, 000h, 000h, 000h, 000h, 001h, 001h, 001h
	defb 000h, 000h, 000h, 001h, 000h
; B991h. A door in the wall above him: his Y is in its last 8 lines and his X within 20h
; of its right edge.
guard_door_up:
	ld a,e
	add a,(iy+door.height)
	sub (ix+actor.pos_y)
	cp 008h
	ret nc
guard_door_x:
	ld a,d
	add a,(iy+door.width)
	sub (ix+actor.pos_x)
	cp 020h
	ret
; B9A5h. A door below him: his Y is 4 to 0Bh below its top, the same X.
guard_door_down:
	ld a,e
	add a,004h
	sub (ix+actor.pos_y)
	neg
	cp 008h
	ret nc
	jr guard_door_x
; B9B2h. A door to his left: his Y is 18h to 37h below its top, his X less than 0Ch to
; the right of it.
guard_door_left:
	ld a,e
	add a,018h
	sub (ix+actor.pos_y)
	neg
	cp 020h
	ret nc
	ld a,d
	sub (ix+actor.pos_x)
	neg
	cp 00ch
	ret
; B9C6h. A door to his right: the same Y, his X less than 0Ch to the left of it.
guard_door_right:
	ld a,e
	add a,018h
	sub (ix+actor.pos_y)
	neg
	cp 020h
	ret nc
	ld a,d
	sub 00ch
	sub (ix+actor.pos_x)
	neg
	cp 00ch
	ret
; B9DCh. Carry when the actor is not in the same kind of place as Snake: on the map, in
; a room, by the trucks, or in the elevator car (guard.place). kind_guard_4f08 counts
; only on the map and in room 18h.
place_test:
	ld a,(gfx_id)
	ld b,a
	cp 018h
	jr z,place_test_snake
	and a
	jr z,place_test_snake
	ld a,(ix+actor.kind)
	and 07fh
	cp 009h
	jr z,place_test_no
place_test_snake:
	ld a,b
	and a
	ld c,001h
	jr nz,place_test_same
	ld a,(in_truck)
	and a
	ld c,002h
	jr nz,place_test_same
	ld a,(car_phase)
	and a
	ld c,003h
	jr nz,place_test_same
	ld a,(ix+guard.place)
	and a
	ret z
	scf
	ret
place_test_same:
	ld a,(ix+guard.place)
	sub c
	jr z,place_test_yes
place_test_no:
	scf
	ret
place_test_yes:
	or a
	ret
; BA17h. Frees the sprite slots in the list at DE, up to 12h of them: clears each one's
; actor_flags byte and puts its sprite off the screen.
sprite_slots_free:
	ld b,012h
sprite_slots_free_loop:
	ld a,(de)
	and a
	ret z
	dec a
	ld c,a
	add a,a
	add a,a
	ld hl,sprite_attr+028h
	call add_hl_a
	ld (hl),0e0h
	ld hl,actor_flags
	ld a,c
	call add_hl_a
	xor a
	ld (hl),a
	ld (de),a
	inc de
	djnz sprite_slots_free_loop
	ret
; BA36h. Moves IX: bit 0 of A by dpos0, bit 1 by dpos1, whole and fraction.
actor_move_word:
	rra
	jr nc,actor_move_word_x
	ld l,(ix+actor.pos_y_frac)
	ld h,(ix+actor.pos_y)
	ld e,(ix+actor.dpos_y_frac)
	ld d,(ix+actor.dpos0)
	add hl,de
	ld (ix+actor.pos_y_frac),l
	ld (ix+actor.pos_y),h
actor_move_word_x:
	rra
	ret nc
	ld l,(ix+actor.pos_x_frac)
	ld h,(ix+actor.pos_x)
	ld e,(ix+actor.dpos_x_frac)
	ld d,(ix+actor.dpos1)
	add hl,de
	ld (ix+actor.pos_x_frac),l
	ld (ix+actor.pos_x),h
	ret
; BA62h. The Zanzibar anthem in room 02h. In anthem_phase 1 it waits out anthem_wait and
; fades the music. In 2 it waits out 00B4h more, starts the anthem and sets anthem_hold:
; the guards stand at attention. The interrupt counts anthem_wait down.
anthem_tick:
	ld a,(gfx_id)
	cp 002h
	ret nz
	ld hl,anthem_phase
	ld a,(hl)
	and a
	ret z
	dec a
	jr z,anthem_fade
	dec a
	jr z,anthem_start
	ret
anthem_fade:
	call anthem_wait_over
	ret nz
	inc (hl)
	ld bc,000b4h
	ld (anthem_wait),bc
	jp snd_fade_music
anthem_start:
	call anthem_wait_over
	ret nz
	ld a,001h
	ld (anthem_hold),a
	inc (hl)
	jp bgm_anthem
; BA91h. Z when anthem_wait is 0.
anthem_wait_over:
	ld bc,(anthem_wait)
	ld a,b
	or c
	ret
; BA98h. Makes the password of checkpoint: squeezes it, adds the seed, puts seed, sum
; and length in front, and cuts the bits into characters of 6, high bit first.
password_make:
	ld hl,unpack_buf
	ld bc,004ffh
	call fill_byte
	ld hl,password_len
	ld bc,0023fh
	call fill_byte
	ld a,(tick)
	ld (password_seed),a
	call checkpoint_squeeze
	ld hl,(scratch+5)
	ld de,password_body
	or a
	sbc hl,de
	ld a,l
	inc a
	ld (password_len),a
	call password_sum_store
	ld hl,password_bin
	ld a,(password_seed)
	ld (hl),a
	inc hl
	ld de,(password_sum)
	ld (hl),d
	inc hl
	ld (hl),e
	inc hl
	ld a,(password_len)
	ld (hl),a
	call password_scramble
	ld a,(password_len)
	add a,004h
	ld c,a
	ld de,password_bin
	ld hl,unpack_buf
make_bits_byte:
	ld b,008h
	ld a,(de)
make_bits_bit:
	rl a
	rl (hl)
	inc hl
	djnz make_bits_bit
	inc de
	dec c
	jr nz,make_bits_byte
	ld (hl),0ffh
	ld de,unpack_buf
	ld hl,password_chars
make_char:
	ld b,006h
make_char_bit:
	ld a,(de)
	inc a
	jr z,make_char_end
	ld a,(de)
	rra
	rl (hl)
	inc de
	djnz make_char_bit
	inc hl
	jr make_char
make_char_end:
	ld a,b
	cp 006h
	jr z,make_done
make_char_pad:
	or a
	rl (hl)
	djnz make_char_pad
	inc hl
make_done:
	ld (hl),0ffh
	jp password_draw
; BB1Dh. Adds the seed to each byte of the body, and 8 times the bytes left, itself
; included.
password_scramble:
	ld hl,password_body
	ld a,(password_len)
	ld b,a
scramble_byte:
	ld a,b
	add a,a
	add a,a
	add a,a
	ld c,a
	ld a,(password_seed)
	add a,c
	add a,(hl)
	ld (hl),a
	inc hl
	djnz scramble_byte
	ret
; BB33h. password_sum is the sum of the body.
password_sum_store:
	call password_sum_of
	ld (password_sum),hl
	ret
; BB3Ah. D adds up every byte, then every second one from byte 0 again. E adds up every
; third and every fourth, both from byte 1. Those two can reach one byte past the body,
; a 0. HL is DE.
password_sum_of:
	ld hl,password_body
	ld a,(password_len)
	ld b,a
	push hl
	push bc
	xor a
password_sum_all:
	add a,(hl)
	inc hl
	djnz password_sum_all
	pop bc
	pop hl
	push hl
	push bc
password_sum_2nd:
	add a,(hl)
	inc hl
	dec b
	jr z,password_sum_2nd_end
	inc hl
	djnz password_sum_2nd
password_sum_2nd_end:
	ld d,a
	pop bc
	pop hl
	inc hl
	push hl
	push bc
	xor a
password_sum_3rd:
	add a,(hl)
	inc hl
	dec b
	jr z,password_sum_3rd_end
	inc hl
	dec b
	jr z,password_sum_3rd_end
	inc hl
	djnz password_sum_3rd
password_sum_3rd_end:
	pop bc
	pop hl
password_sum_4th:
	add a,(hl)
	inc hl
	dec b
	jr z,password_sum_4th_end
	inc hl
	dec b
	jr z,password_sum_4th_end
	inc hl
	dec b
	jr z,password_sum_4th_end
	inc hl
	djnz password_sum_4th
password_sum_4th_end:
	ld e,a
	ex de,hl
	ret
password_up:
	ld a,(hl)
	sub 010h
	jr nc,password_cursor_set
	add a,0b0h
	jr password_cursor_set
password_down:
	ld a,(hl)
	add a,010h
	cp 0b0h
	jr c,password_cursor_set
	sub 0b0h
	jr password_cursor_set
password_left:
	ld a,(hl)
	ld c,a
	and 0f0h
	ld b,a
	ld a,c
	dec a
	and 00fh
	or b
	jr password_cursor_set
password_right:
	ld a,(hl)
	ld c,a
	and 0f0h
	ld b,a
	ld a,c
	inc a
	and 00fh
	or b
password_cursor_set:
	ld (hl),a
; BBA7h. Draws the eleven lines and the cursor.
password_grid:
	ld d,00bh
	ld hl,01244h
	ld bc,09c09h
password_grid_line:
	ld a,(vram_page)
	call hline
	ld a,l
	add a,00ch
	ld l,a
	dec d
	jr nz,password_grid_line
	ld de,04412h
	ld a,(password_cursor)
	call password_cell_xy
	ld bc,0080ah
	ld a,(vram_page)
	jp line_x
; BBCEh. The point of cell A, from DE. Lines are 0Ch apart, columns 9, with a gap after
; every fourth.
password_cell_xy:
	ld c,a
	and 0f0h
	rrca
	ld b,a
	rrca
	add a,b
	add a,d
	ld l,a
	ld a,c
	and 003h
	ld b,a
	add a,a
	add a,a
	add a,a
	add a,b
	ld b,a
	ld a,c
	and 00ch
	add a,a
	ld c,a
	add a,a
	add a,a
	add a,c
	add a,b
	add a,e
	ld h,a
	ret
; BBECh. Moves the cursor or types a character. Space types a blank, and RETURN
; checks the password. FFh from password_key is the voiced mark: ka to to and ha to ho
; before the cursor become ga to do and ba to bo.
password_step:
	ld hl,password_cursor
	ld a,(input_edge)
	rra
	jr c,password_up
	rra
	jr c,password_down
	rra
	jr c,password_left
	rra
	jr c,password_right
	rra
	jr c,password_space
	ld a,(func_edge)
	and 020h
	jp nz,password_check
	call password_key
	and a
	ret z
	ld hl,password_cursor
	ld de,password_chars
	ld b,a
	inc a
	jr nz,password_char_put
	ld a,(hl)
	dec a
	cp 0ffh
	jr nz,password_mark_prev
	ld a,0afh
password_mark_prev:
	call add_de_a
	ld a,(de)
	ld c,a
	sub 005h
	cp 00fh
	jr nc,password_half_mark
	ld a,04eh
	jr password_mark_put
password_half_mark:
	ld a,c
	sub 019h
	cp 005h
	ret nc
	ld a,049h
password_mark_put:
	add a,c
	ld b,a
	dec (hl)
	ld a,(hl)
	cp 0ffh
	jr nz,password_char_put
	ld (hl),0afh
	jr password_char_put
password_space:
	ld b,078h
password_char_put:
	ld a,(hl)
	push af
	inc (hl)
	ld a,(hl)
	cp 0b0h
	jr c,password_char_store
	ld (hl),000h
password_char_store:
	pop af
	ld hl,password_chars
	call add_hl_a
	ld a,b
	cp 051h
	jr c,password_char_id
	sub 002h
password_char_id:
	sub 025h
	ld (hl),a
	call password_grid
	ld de,03c12h
	ld a,(password_cursor)
	dec a
	cp 0ffh
	jr nz,password_char_draw
	ld a,0afh
password_char_draw:
	push af
	call password_cell_xy
	ex de,hl
	pop af
	ld hl,password_chars
	call add_hl_a
	jp password_tile
; BC7Fh. Draws the characters, 10h a line, up to the FFh.
password_draw:
	ld hl,password_chars
	ld c,000h
	ld de,0123ch
password_draw_char:
	ld a,(hl)
	inc a
	ret z
	push bc
	push de
	push hl
	call password_tile
	pop hl
	pop de
	pop bc
	inc c
	ld a,c
	cp 010h
	jr nc,password_draw_line
	and 003h
	ld a,009h
	jr nz,password_draw_gap
	ld a,00dh
password_draw_gap:
	add a,d
	ld d,a
	jr password_draw_next
password_draw_line:
	ld c,000h
	ld d,012h
	ld a,e
	add a,00ch
	ld e,a
password_draw_next:
	inc hl
	jr password_draw_char
; BCB0h. Draws a character: clears the cell, then copies the hiragana at 25h plus the
; character, two further from 51h on.
password_tile:
	push hl
	push de
	ld hl,05060h
	ld bc,00808h
	ld a,(vram_page)
	and a
	ld a,0c0h
	jr z,password_tile_op
	ld a,0d0h
password_tile_op:
	call lmmm
	pop de
	pop hl
	ld a,(hl)
	add a,025h
	cp 051h
	jr c,password_tile_id
	add a,002h
password_tile_id:
	jp lmmm8_page3
; BCD3h. Drops the spaces, turns the characters back into bytes, and takes the seed off.
; If the sum fits, unpacks the body into checkpoint. Fewer than 4 characters are wrong
; at once.
password_check:
	call password_length
	jr c,password_wrong
	ld de,password_chars
	ld hl,unpack_buf
	ld c,000h
password_keep_char:
	ld a,(de)
	inc a
	jr z,password_packed
	ld a,(de)
	cp 040h
	jr nc,password_keep_next
	ld (hl),a
	inc hl
	inc c
password_keep_next:
	inc de
	jr password_keep_char
password_packed:
	ld (hl),0ffh
	inc c
	ld b,000h
	ld hl,unpack_buf
	ld de,password_chars
	ldir
	ld hl,unpack_buf
	ld bc,004ffh
	call fill_byte
	call password_bytes
	call password_unscramble
	call password_sum_test
	jr nz,password_wrong
	ld a,001h
	ld (menu_result),a
	ld de,password_body
	ld hl,checkpoint
	jp unpack
; BD1Eh. A sound, the box that says it is wrong, and menu_result 2.
password_wrong:
	call sfx_error
	ld a,002h
	ld (menu_result),a
	ld hl,03074h
	ld bc,06010h
	call bank_0c.frame_99
	ld hl,text_password_wrong
	jp list_lmmm
text_password_wrong:
	defb 034h, 078h, 0c3h, 08ch, 0abh, 0ebh, 0bch
	defb 053h, 035h, 053h, 026h, 043h, 031h, 0ffh
; BD43h. Counts the characters. Carry with fewer than 4.
password_length:
	ld hl,password_chars
	ld c,000h
password_length_char:
	ld a,(hl)
	inc a
	jr z,password_length_end
	inc hl
	inc c
	jr password_length_char
password_length_end:
	ld a,c
	cp 004h
	ret
; BD54h. Six bits of each character, one after the other, cut into bytes at
; password_bin.
password_bytes:
	ld de,password_chars
	ld hl,unpack_buf
	ld c,000h
bytes_char:
	ld a,(de)
	inc a
	jr z,bytes_pack
	ld a,(de)
	rla
	rla
	ld b,006h
bytes_char_bit:
	rla
	rl (hl)
	inc hl
	djnz bytes_char_bit
	inc de
	jr bytes_char
bytes_pack:
	ld (hl),0ffh
	ld de,unpack_buf
	ld hl,password_bin
bytes_byte:
	ld b,008h
bytes_byte_bit:
	ld a,(de)
	inc a
	jr z,bytes_end
	ld a,(de)
	rra
	rl (hl)
	inc de
	djnz bytes_byte_bit
	inc hl
	jr bytes_byte
bytes_end:
	ld a,b
	cp 008h
	ret z
bytes_pad:
	or a
	rl (hl)
	djnz bytes_pad
	ret
; BD90h. Reads the seed, the sum and the length, and takes off what password_scramble
; added.
password_unscramble:
	ld hl,password_bin
	ld a,(hl)
	ld (password_seed),a
	inc hl
	ld d,(hl)
	inc hl
	ld e,(hl)
	ld (password_sum),de
	inc hl
	ld a,(hl)
	ld (password_len),a
	inc hl
	ld b,a
unscramble_byte:
	ld a,b
	add a,a
	add a,a
	add a,a
	ld c,a
	ld a,(password_seed)
	add a,c
	ld c,a
	ld a,(hl)
	sub c
	ld (hl),a
	inc hl
	djnz unscramble_byte
	ret
; BDB7h. Z when the sum fits.
password_sum_test:
	call password_sum_of
	ld de,(password_sum)
	jp DCOMPR
; BDC1h. The character of a key that just went down, 0 for none and FFh for the voiced
; mark. KANAMD picks the layout.
password_key:
	ld hl,kana_edge
	ld bc,00600h
password_key_row:
	ld a,(hl)
	and a
	jr nz,password_key_found
	inc hl
	inc c
	djnz password_key_row
	xor a
	ret
password_key_found:
	ld b,a
	ld a,(KANAMD)
	and a
	ld hl,kana_keys_50on
	jr z,password_key_table
	ld hl,kana_keys_jis
password_key_table:
	ld a,c
	add a,a
	add a,a
	add a,a
	call add_hl_a
	ld a,b
	ld bc,00800h
password_key_bit:
	rla
	jr c,password_key_char
	inc c
	djnz password_key_bit
	xor a
	ret
password_key_char:
	ld a,c
	call add_hl_a
	ld a,(hl)
	ret
kana_keys_jis:
	defb 048h, 029h, 028h, 027h, 025h, 040h, 03bh, 050h
	defb 04eh, 000h, 0ffh, 000h, 041h, 042h, 04ah, 049h
	defb 02eh, 035h, 04fh, 046h, 04dh, 03ch, 045h, 02dh
	defb 043h, 03ah, 02ch, 02bh, 03eh, 026h, 030h, 033h
	defb 031h, 034h, 032h, 04bh, 044h, 047h, 04ch, 03dh
	defb 036h, 000h, 02fh, 037h, 03fh, 039h, 02ah, 038h
kana_keys_50on:
	defb 03ah, 039h, 029h, 028h, 027h, 026h, 025h, 03dh
	defb 047h, 04fh, 04eh, 04dh, 04ch, 04bh, 03ch, 03bh
	defb 038h, 02fh, 000h, 000h, 050h, 04ah, 000h, 0ffh
	defb 044h, 040h, 043h, 033h, 032h, 02ch, 031h, 036h
	defb 02dh, 02ah, 042h, 041h, 048h, 049h, 046h, 045h
	defb 034h, 03eh, 035h, 02bh, 037h, 03fh, 02eh, 030h
; BE57h. Packs the save_size bytes of checkpoint the way unpack reads them, into
; password_body. scratch+5 is left at the 0 that ends it.
checkpoint_squeeze:
	ld hl,scratch
	ld bc,00006h
	call fill_byte
	ld hl,checkpoint
	ld de,checkpoint+save_size
	ld (scratch+3),de
	ld de,password_body
squeeze_run:
	ld a,081h
	ld (scratch),a
	ld c,(hl)
	ld (scratch+1),de
	inc de
	ld a,c
	ld (de),a
	inc hl
	inc de
	call squeeze_at_end
	jp z,squeeze_stop
	ld a,c
	cp (hl)
	jr z,squeeze_repeat
	ld a,001h
	ld (scratch),a
squeeze_literal:
	ld c,(hl)
	inc hl
	ld a,c
	ld (de),a
	inc de
	call squeeze_at_end
	jp z,squeeze_literal_close
	cp (hl)
	jr nz,squeeze_literal_next
	inc hl
	call squeeze_at_end
	jr z,squeeze_last
	cp (hl)
	dec hl
	jr nz,squeeze_literal_next
squeeze_literal_end:
	dec hl
	dec de
	push hl
	ld hl,(scratch+1)
	ld a,(scratch)
	set 7,a
	ld (hl),a
	pop hl
	ld (scratch+1),de
	jr squeeze_run
squeeze_literal_next:
	ld a,(scratch)
	cp 07fh
	jr z,squeeze_literal_end
	inc a
	ld (scratch),a
	jr squeeze_literal
squeeze_repeat:
	ld a,002h
	ld (scratch),a
squeeze_repeat_next:
	inc hl
	call squeeze_at_end
	jr z,squeeze_stop
	ld a,c
	cp (hl)
	jr z,squeeze_repeat_full
squeeze_repeat_end:
	ld de,(scratch+1)
	ld a,(scratch)
	ld (de),a
	inc de
	inc de
	ld (scratch+1),de
	jp squeeze_run
squeeze_repeat_full:
	ld a,(scratch)
	cp 07fh
	jr z,squeeze_repeat_end
	inc a
	ld (scratch),a
	jr squeeze_repeat_next
; BEF0h. Z at the end of the save.
squeeze_at_end:
	push hl
	push de
	ld de,(scratch+3)
	and a
	sbc hl,de
	pop de
	pop hl
	ret
squeeze_last:
	dec hl
	ld a,(hl)
	ld (de),a
	inc de
	ld a,(scratch)
	inc a
	ld (scratch),a
squeeze_literal_close:
	ld a,(scratch)
	inc a
	set 7,a
	cp 080h
	jr nz,squeeze_count
	ld hl,(scratch+1)
	ld (hl),0ffh
	ex de,hl
	dec hl
	ld a,(hl)
	ld (hl),081h
	inc hl
	ld (hl),a
	inc hl
	ld (hl),000h
	ex de,hl
	ld a,081h
	jr squeeze_end
squeeze_count:
	ld (scratch),a
squeeze_stop:
	xor a
	ld (de),a
	ld a,(scratch)
	ld hl,(scratch+1)
	ld (hl),a
squeeze_end:
	ld (scratch+5),de
	ret
; BF36h. Before a checkpoint is packed, hands over the card of a beaten boss that Snake
; left lying, so that he cannot be locked out. Card 2 is Black Color's, 3 Running Man's,
; 8 Predator's and 7 Ultrabox's. Pagers from 12h on return. This part does card 2.
cards_missed_give:
	ld a,(pager_index)
	cp zone_prison_b3
	ret nc
	call card3_missed_give
	call card8_missed_give
	call card7_missed_give
	ld a,(boss_progress+2)
	cp 0ffh
	ret nz
	ld hl,pin_flags+4
	bit 7,(hl)
	ret nz
	set 7,(hl)
	ld hl,rec_card2
; Owned, and one of it.
card_give:
	ld a,001h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; BF5Ch. Card 3: Running Man (boss_progress+3) is beaten and pin index 21h was never
; taken.
card3_missed_give:
	ld a,(boss_progress+3)
	cp 0ffh
	ret nz
	ld hl,pin_flags+4
	bit 6,(hl)
	ret nz
	set 6,(hl)
	ld hl,rec_card3
	jr card_give
; BF6Fh. Card 8: Predator (boss_progress+6) is beaten and pin index 22h was never taken.
card8_missed_give:
	ld a,(boss_progress+6)
	cp 0ffh
	ret nz
	ld hl,pin_flags+4
	bit 5,(hl)
	ret nz
	set 5,(hl)
	ld hl,rec_card8
	jr card_give
; BF82h. Card 7: Ultrabox (boss_progress+10) is beaten and the pager is 0Bh. It has no
; pin flag to test, so a card he already has is simply stored again.
card7_missed_give:
	ld a,(boss_progress+10)
	cp 0ffh
	ret nz
	ld a,(pager_index)
	cp zone_tower_floor_1
	ret nz
	ld hl,rec_card7
	jr card_give
; BF93h. Copy of the tail of song 29h. The driver reads that song from bank 11h
; at 6000h: type 30h, streams at 7F7Eh and 7FD2h (7FD2h is 3Fh bytes into this
; copy). Channel 0 reaches 7F93h after its repeat, and channel 1 starts at
; 7FD2h. Both are mode 2 and call the drum bytes at 8026h and 8047h in bank
; 12h. freq_tap_code_check plays it, through sfx_tap_code_campbell, when freq_frac is 66h. No word in the
; ROM is BF93h, so this copy is not the one stream_next reads. Was tail_recs.
song_29_tail:
	defb 0e0h,028h,0f5h,0f9h,026h,080h,0fbh,004h
	defb 0e0h,050h,0f5h,0f9h,026h,080h,0fbh,007h
	defb 0e0h,028h,0f5h,0f9h,026h,080h,0fbh,005h
	defb 0e0h,050h,0f5h,0f9h,026h,080h,0fbh,006h
	defb 0e0h,028h,0f5h,0f9h,026h,080h,0fbh,002h
	defb 0e0h,050h,0f5h,0f9h,026h,080h,0fbh,006h
	defb 0e0h,028h,0f5h,0f9h,026h,080h,0fbh,004h
	defb 0e0h,0c0h,0e0h,0c0h,0fdh,07eh,07fh,0feh
	defb 002h,0f5h,0f9h,047h,080h,0fbh,006h,0e0h
	defb 028h,0f9h,047h,080h,0e0h,050h,0f5h,0f9h
	defb 047h,080h,0fbh,006h,0e0h,028h,0f5h,0f9h
	defb 047h,080h,0fbh,004h,0e0h,050h,0f5h,0f9h
	defb 047h,080h,0fbh,007h,0e0h,028h,0f5h,0f9h
	defb 047h,080h,0fbh,005h,0e0h
