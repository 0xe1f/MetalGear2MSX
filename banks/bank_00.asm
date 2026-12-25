; ===========================================================================
;  Bank 0 at 4000h-5FFFh. Cartridge header, H.STKE boot, H.KEYI/H.TIMI,
;  and the Konami SCC pagers (7000h / 9000h / B000h). Page 4000h is
;  selected at 5000h and left on bank 0.
; ===========================================================================

; --- cartridge header (BIOS jumps to init; these bytes are not executed)
rom_header:
	defb "AB"
	defw init                       ; INIT
	defw 0                          ; STATEMENT
	defw 0                          ; DEVICE
	defw 0                          ; TEXT
	ds 6, 0
; 4010h: Konami's cartridge id, "CD" and the product number, 07h 67h: RC-767.
; Other Konami cartridges read it. The boot path skips it.
	defb 043h, 044h, 007h, 067h, 0ffh
	ds 19, 0
	defb 081h, 002h, 001h, 002h, 080h, 0f6h

init:
	di
	call cart_slot          ; cartridge slot id -> A
	di
	ld h,a                  ; RST 30h slot byte
	ld l,0f7h               ; RST 30h
	ld (H_STKE),hl          ; hook F7, slot
	ld hl,h_stke
	ld (H_STKE+2),hl        ; hook address; BIOS left RET
	ret                     ; BIOS runs H_STKE later

h_stke:
	di
	im 1
	ld sp,irq_ram
	ld hl,H_TIMI
	ld de,saved_htimi
	ld bc,00005h
	ldir                    ; save the BIOS timer hook
	ld a,0c9h               ; RET
	ld (H_KEYI),a           ; hold key interrupt
	ld (H_TIMI),a           ; hold timer interrupt
	call enable_page2       ; enable our slot in page 2
	call cart_slot          ; slot id -> A and cart_slot_id
	call RSLREG
	ld (boot_slots),a           ; primary slot register
	call scan_ram
	ld (ram_slot),a
	ld a,(boot_slots)
	call WSLREG             ; restore slot register
	call sram_find
	ld a,(H_PHYD)
	cp 0c9h
	call nz,disk_stash
	ld hl,0c400h
	ld bc,02cffh
	call fill_byte          ; zero C400h-F0FFh
	ld hl,irq_src
	ld de,irq_ram
	ld bc,000a0h
	ldir
	ld hl,irq_status_src
	ld de,irq_status_ram
	ld bc,000a0h
	ldir
	ld hl,sound_play_src
	ld de,sound_play_ram
	ld bc,00040h
	ldir
	ld hl,sound_reset_src
	ld de,sound_reset_ram
	ld bc,00040h
	ldir
	ld hl,bank_4000
	xor a
	ld (05000h),a           ; bank 0 at 4000h
	ld (hl),a
	inc a
	ld (07000h),a           ; bank 1 at 6000h
	inc hl
	ld (hl),a
	inc a
	ld (09000h),a           ; bank 2 at 8000h
	inc hl
	ld (hl),a
	inc a
	ld (0b000h),a           ; bank 3 at A000h
	inc hl
	ld (hl),a
	call screen_init_far
	di
	ld a,0c3h               ; JP
	ld (H_KEYI),a
	ld hl,irq_ram
	ld (H_KEYI+1),hl        ; H.KEYI -> RAM copy
	ld hl,irq_ram
	ld (H_KEYI+1),hl        ; ROM writes the address twice
	ld a,(boot_slots)
	call WSLREG
	xor a
	ld (CLIKSW),a           ; key click off
	call RDVDP
	ei
h_stke_spin:
	jr h_stke_spin               ; spin; interrupts run the frame

; Pagers. A is the first bank. Mirrors: bank_6000 / bank_8000 / bank_a000.
; page_triplet writes A, A+1, A+2 to 6000h / 8000h / A000h.
; page_pair writes A, A+1 to 8000h / A000h. page_6000 / page_8000 / page_a000
; write one page. after_123_* calls page_123 first. page_pair_in_a uses A.
page_123:
	push af
	ld a,001h               ; banks 1, 2, 3
page_triplet:
	di
	push hl
	ld hl,bank_6000
	ld (hl),a
	ld (07000h),a           ; 6000h-7FFFh
	inc a
	inc hl
	ld (hl),a
	ld (09000h),a           ; 8000h-9FFFh
	jr page_next_a000
page_triplet_20:
	push af
	ld a,020h
	jr page_triplet
page_triplet_23:
	push af
	ld a,023h
	jr page_triplet
page_triplet_18:
	push af
	ld a,018h
	jr page_triplet
page_pair_1b:
	push af
	ld a,01bh
	jr page_pair
page_pair_1d:
	push af
	ld a,01dh
	jr page_pair
page_pair_30:
	push af
	ld a,030h
	jr page_pair
page_pair_32:
	push af
	ld a,032h
	jr page_pair
page_pair_34:
	push af
	ld a,034h
	jr page_pair
page_pair_39:
	push af
	ld a,039h
	jr page_pair
page_pair_3c:
	push af
	ld a,03ch
	jr page_pair
page_pair_3e:
	push af
	ld a,03eh
	jr page_pair
page_pair_in_a:
	push af
	di
	jr page_pair
after_123_pair_04:
	call page_123
page_pair_04:
	push af
	ld a,004h
page_pair:
	di
	push hl
	ld hl,bank_8000
	ld (hl),a
	ld (09000h),a           ; 8000h-9FFFh
page_next_a000:
	inc a
	inc hl
	ld (hl),a
	ld (0b000h),a           ; A000h-BFFFh
	pop hl
	pop af
	ei
	ret
page_pair_24:
	push af
	ld a,024h
	jr page_pair
page_pair_26:
	push af
	ld a,026h
	jr page_pair
page_pair_28:
	push af
	ld a,028h
	jr page_pair
page_pair_2a:
	push af
	ld a,02ah
	jr page_pair
page_pair_2c:
	push af
	ld a,02ch
	jr page_pair
page_pair_2e:
	push af
	ld a,02eh
	jr page_pair
after_123_pair_0d:
	call page_123
page_pair_0d:
	push af
	ld a,00dh
	jr page_pair
page_a000_35:
	push af
	ld a,035h
	jr page_a000
page_a000_36:
	push af
	ld a,036h
	jr page_a000
page_pair_04_0c:
	call page_pair_04
	call page_6000_0c
page_a000_38:
	push af
	ld a,038h
	jr page_a000
page_a000_3a:
	push af
	ld a,03ah
	jr page_a000
page_a000_3f:
	push af
	ld a,03fh
	jr page_a000
after_123_a000_06:
	call page_123
page_a000_06:
	push af
	ld a,006h
page_a000:
	di
	ld (bank_a000),a
	ld (0b000h),a           ; A000h-BFFFh
	pop af
	ei
	ret
after_123_a000_07:
	call page_123
page_a000_07:
	push af
	ld a,007h
	jr page_a000
page_04_08:
	call after_123_pair_04
	jr page_a000_08
after_123_a000_08:
	call page_123
page_a000_08:
	push af
	ld a,008h
	jr page_a000
after_123_a000_09:
	call page_123
page_a000_09:
	push af
	ld a,009h
	jr page_a000
after_123_a000_0a:
	call page_123
page_a000_0a:
	push af
	ld a,00ah
	jr page_a000
after_123_a000_0b:
	call page_123
page_a000_0b:
	push af
	ld a,00bh
	jr page_a000
after_123_6000_0c:
	call page_123
page_6000_0c:
	push af
	ld a,00ch
page_6000:
	di
	ld (bank_6000),a
	ld (07000h),a           ; 6000h-7FFFh
	pop af
	ei
	ret
page_6000_01:
	push af
	ld a,001h
	jr page_6000
page_a000_0e:
	push af
	ld a,00eh
	jr page_a000
after_123_a000_0f:
	call page_123
page_a000_0f:
	push af
	ld a,00fh
	jr page_a000
page_a000_25:
	push af
	ld a,025h
	jr page_a000
page_a000_2f:
	push af
	ld a,02fh
	jr page_a000
page_a000_1e:
	push af
	ld a,01eh
	jr page_a000
page_a000_1f:
	push af
	ld a,01fh
	jr page_a000
page_a000_31:
	push af
	ld a,031h
	jr page_a000
page_a000_33:
	push af
	ld a,033h
	jr page_a000
page_8000_32:
	push af
	ld a,032h
	jr page_8000
page_8000_39:
	push af
	ld a,039h
	jr page_8000
page_8000_04:
	push af
	ld a,004h
	jr page_8000
page_8000_1b:
	push af
	ld a,01bh
page_8000:
	di
	ld (bank_8000),a
	ld (09000h),a           ; 8000h-9FFFh
	pop af
	ei
	ret
; Fill BC+1 bytes at HL with 0.
fill_byte:
	xor a
; Fill BC+1 bytes at HL with A.
fill_with:
	ld d,h
	ld e,l
	inc de
	ld (hl),a
	ldir
	ret
; HL += A
add_hl_a:
	add a,l
	ld l,a
	ret nc
	inc h
	ret
; DE += A
add_de_a:
	add a,e
	ld e,a
	ret nc
	inc d
	ret
; A = byte at (HL + A)
lookup_byte:
	call add_hl_a
	ld a,(hl)
	ret
; Jump through the word table that follows the call.
dispatch_a:
	pop hl                  ; word table follows the call
; 424Eh. Jump through the word table at HL, indexed by A.
dispatch_hl:
	add a,a
	call lookup_byte          ; low byte
	inc hl
	ld h,(hl)
	ld l,a
	jp (hl)
; 4256h. Mixes the R register with tick shifted right by 4.
rand_byte:
	push bc
	ld a,(tick)
	rrca
	rrca
	rrca
	rrca
	ld b,a
	ld a,r
	rlca
	rlca
	add a,b
	pop bc
	ret
; 32 sprite slots at sprite_attr, 4 bytes each. Byte 0 is Y. E0 means empty.
; Fills all 128 bytes with E0. The upload bumps a Y of D8h so it does not end the list.
clear_sprites:
	ld hl,sprite_attr
	ld bc,0007fh
	ld a,0e0h
	jr fill_with
; Draws the status panel, then returns through pair 04.
panel_draw_04:
	call panel_draw
	jp after_123_pair_04
; Loads the panel's tiles, then draws it.
panel_load:
	call frame_tiles_load
; Draws the status panel on the right and below: the radar's green square and its frame,
; the parts and numbers, the box of the life bar and the bar itself.
panel_draw:
	call radar_blank
	call radar_frame_draw
	call radar_column_in
	call hud_parts_draw
	call life_bar_box
; The life bar. In an alert bank 04 draws its part as well (alert_life_draw).
life_bar_draw:
	call life_bar_clear
	call life_bar_paint
	ld a,(phase)
	and a
	ret z
	call page_pair_04
	call bank_04_05.alert_life_draw
	jp page_123
; Draw the bar, then bank 0Ah at A000h.
life_bar_draw_0a:
	call life_bar_draw
	jp after_123_a000_0a
; The life bar, then pair 04.
life_bar_draw_04:
	call life_bar_draw
	jp after_123_pair_04
; The box of the oxygen gauge. Its width is player_oxygen_max.
oxygen_gauge_box:
	ld a,(player_oxygen_max)
	jr gauge_box_draw
; The box of the gas gauge, in the same place. Its width is gas_left_max.
gas_gauge_box:
	ld a,(gas_left_max)
; A is the width. Nothing while gauge_on is 0. The box is 2 wider, 5 high and color 7,
; at X 87h, Y CAh on vram_page.
gauge_box_draw:
	ld b,a
	ld a,(gauge_on)
	or a
	ret z
	ld a,b
	ld hl,087cah
	jr bar_box_draw
; The box of the life bar, at X 0Fh, Y CAh: player_health_max and 2 wide.
life_bar_box:
	ld a,(player_health_max)
	ld hl,00fcah
bar_box_draw:
	ld e,005h
	add a,002h
	ld d,a
	ld c,007h
	ld a,(vram_page)
	jp rect
; Black over the gauge, A pixels wide, at X 88h, Y CBh.
gauge_bar_clear:
	ld hl,088cbh
	jr bar_fill_black
; Black over the life bar, player_health_max wide, at X 10h, Y CBh.
life_bar_clear:
	ld a,(player_health_max)
	ld hl,010cbh
; A black bar of 3 lines. A is the width, H X and L Y.
bar_fill_black:
	ld b,a
	ld c,003h
	call bar_page
	ld d,a
	xor a
	jp hmmv
; The life left, at X 10h, Y CBh. Bit 0 of player_health is dropped. 0 and 80h up draw
; nothing.
life_bar_paint:
	ld a,(player_health)
	and 0feh
	or a
	ret z
	cp 080h
	ret nc
	ld hl,010cbh
; A lit bar of 3 lines (color 0Ah). A is the width, H X and L Y.
bar_fill_lit:
	ld b,a
	ld c,003h
	call bar_page
	ld d,a
	ld a,0aah
	jp hmmv
; D gets the page for the bars: vram_page, or 1 while b3_arrival is set.
bar_page:
	ld a,(b3_arrival)
	or a
	ld a,(vram_page)
	ret z
	ld a,001h
	ret
; Black over the place of the gauge, 5Ah by 10h at X 80h, Y C0h, on both pages.
gauge_area_clear:
	ld hl,080c0h
	ld bc,05a10h
	push hl
	push bc
	ld d,000h
	call fill_black
	pop bc
	pop hl
	ld d,001h
fill_black:
	xor a
	jp hmmv
; The oxygen gauge. Nothing while gauge_on is 0. When the most it can hold is 40h, the
; level drawn is kept in oxygen_drawn.
oxygen_gauge_draw:
	ld a,(gauge_on)
	or a
	ret z
	ld a,(player_oxygen_max)
	call gauge_bar_clear
	ld hl,player_oxygen
	ld de,oxygen_drawn
	jr gauge_level_draw
; The gas gauge, the same way: gas_left of gas_left_max, kept in gas_left_drawn.
gas_gauge_draw:
	ld a,(gauge_on)
	or a
	ret z
	ld a,(gas_left_max)
	call gauge_bar_clear
	ld hl,gas_left
	ld de,gas_left_drawn
gauge_level_draw:
	push hl
	push de
	call gauge_paint
	pop de
	pop hl
	dec hl
	ld a,(hl)
	cp 040h
	ret nz
	inc hl
	ldi
	ret
; Paints the level at HL, at X 88h, Y CBh. Bit 0 is dropped. 0 and 80h up draw nothing.
gauge_paint:
	ld a,(hl)
	and 0feh
	or a
	ret z
	cp 080h
	ret nc
	ld hl,088cbh
	jr bar_fill_lit
; Nothing calls this. The radar, then bank 07 at A000h.
radar_show_07:
	call radar_show
	jp after_123_a000_07
; The rooms around Snake on the radar, then its frame. Not on prison B3 screen 08h while
; b3_arrival is set.
radar_show:
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,radar_show_go
	ld a,(screen_id)
	cp 008h
	jr nz,radar_show_go
	ld a,(b3_arrival)
	and a
	ret nz
radar_show_go:
	call radar_rooms_far
	jp radar_frame_draw
; Copies the radar's part of the screen, X C2h to the right edge, Y 16h, 3Ch lines, from
; the other page onto vram_page.
radar_column_in:
	ld a,(vram_page)
	and a
	ld a,004h
	jr nz,radar_column_in_go
	ld a,001h
radar_column_in_go:
	jr radar_column_copy
; The same part, from vram_page onto the other page.
radar_column_out:
	ld a,(vram_page)
	and a
	ld a,004h
	jr z,radar_column_copy
	ld a,001h
radar_column_copy:
	ld hl,0c216h
	ld d,03ch
	ld e,l
	jp ymmm
; The radar's frame in color 0Dh on the page that is not vram_page: 3Ah by 3Ah at X C3h,
; Y 16h. With no alert (phase 0) also the lines between its nine rooms, 13h apart.
radar_frame_draw:
	ld bc,03a0dh
	ld a,(phase)
	and a
	ld a,004h
	jr z,radar_frame_lines
	ld a,002h
radar_frame_lines:
	push bc
	push af
	call radar_frame_hlines
	pop af
	pop bc
	ld hl,radar_frame_x
radar_frame_vline:
	push af
	push hl
	ld h,(hl)
	ld l,016h
	ld a,(vram_page)
	xor 001h
	call vline
	pop hl
	pop af
	inc hl
	dec a
	jr nz,radar_frame_vline
	ret
radar_frame_x:
	defb 0c3h, 0fch, 0d6h, 0e9h
radar_frame_hlines:
	ld hl,radar_frame_y
radar_frame_hline:
	push af
	push hl
	ld l,(hl)
	ld h,0c3h
	ld a,(vram_page)
	xor 001h
	call hline
	pop hl
	pop af
	inc hl
	dec a
	jr nz,radar_frame_hline
	ret
radar_frame_y:
	defb 016h, 04fh, 029h, 03ch
; Swaps the BC bytes at HL with those at DE.
swap_bytes:
	push bc
	ld c,(hl)
	ld a,(de)
	ld (hl),a
	ld a,c
	ld (de),a
	inc hl
	inc de
	pop bc
	dec bc
	ld a,b
	or c
	jr nz,swap_bytes
	ret
; HL = word at (HL + 2*A). A is preserved.
lookup_word:
	add a,a
	add a,l
	ld l,a
	jr nc,read_word
	inc h
; HL = the word at HL. A is kept.
read_word:
	push af
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	pop af
	ret
; DE = word at (DE + 2*A). A is consumed.
lookup_word_de:
	add a,a
	add a,e
	ld e,a
	jr nc,lookup_word_de_go
	inc d
lookup_word_de_go:
	ld a,(de)
	inc de
	push af
	ld a,(de)
	ld d,a
	pop af
	ld e,a
	ret
; A pixel position, H the X and L the Y, to its tile's address in cell_map: 24 tiles a
; row. While use_map_copy is set, in actor_map.
map_addr:
	ld a,h
	rra
	rra
	rra
	and 01fh
	push af
	ld h,000h
	ld a,l
	rla
	rl h
	and 0f0h
	add a,l
	jr nc,map_addr_row
	inc h
map_addr_row:
	and 0f8h
	ld l,a
	pop af
	add a,l
	jr nc,map_addr_col
	inc h
map_addr_col:
	ld l,a
	ld a,(use_map_copy)
	and a
	ld a,cell_map>>8
	jr z,map_addr_base
	ld a,actor_map>>8
map_addr_base:
	add a,h
	ld h,a
	ret
; 443Ah. HL = -HL
negate_hl:
	ld a,h
	cpl
	ld h,a
	ld a,l
	cpl
	ld l,a
	inc hl
	ret
; 4442h. DE = -DE
negate_de:
	ld a,d
	cpl
	ld d,a
	ld a,e
	cpl
	ld e,a
	inc de
	ret
; Clears page A, 256 by 256, to color 0.
page_clear_a:
	ld bc,00000h
	jr fill_corner
; Clears the play area, C0h by C0h from the corner, on vram_page.
play_area_clear:
	ld a,(vram_page)
; The same on page A.
play_area_clear_a:
	ld bc,0c0c0h
; HMMV at (0, 0), color 0. A is the page. BC is the size. 0 means 256.
fill_corner:
	ld d,a
	xor a
	jr fill_corner_go
; Fills the play area on vram_page with color 9.
play_area_fill_99:
	ld bc,0c0c0h
	ld a,(vram_page)
	ld d,a
	ld a,099h
fill_corner_go:
	ld hl,00000h
	jp hmmv
; Copy BC bytes from VRAM at HL to DE. Bit 0 of A is address bit 16.
; C is the first block. A 0 there means 256 bytes. When C is 0, B is how
; many 256-byte blocks follow; otherwise B is how many of those follow.
vram_read:
	call vdp_wait
	call vram_addr_r
	call vram_blocks
	ex af,af'
	ld a,(00006h)
	ld c,a
	ex af,af'
vram_inir:
	inir
	dec a
	jr nz,vram_inir
	ex de,hl
	ret
; Swap HL and DE. C is the first inir block, and 0 means 256.
; A returns as the number of inir passes.
vram_blocks:
	ex de,hl
	ld a,c
	or a
	ld a,b
	ld b,c
	ret z
	inc a
	ret
; Copy BC bytes from HL to VRAM at DE. Bit 0 of A is address bit 16.
; C is the first block. A 0 there means 256 bytes. When C is 0, B is the
; number of 256-byte blocks; otherwise B is how many of those follow.
vram_write:
	call vdp_wait
	ex de,hl
	call vram_addr_w
	call vram_blocks
	ex af,af'
	ld a,(00007h)
	ld c,a
	ex af,af'
vram_otir:
	otir
	dec a
	jr nz,vram_otir
	ret
; Fill BC bytes of VRAM at HL with A. Bit 0 of D is address bit 16.
; C is the first block. A 0 there means 256 bytes. When C is 0, B is the
; number of 256-byte blocks; otherwise B is how many of those follow.
vram_fill:
	call vdp_wait
	push de
	push af
	ld a,d
	call vram_addr_w
	ld d,c
	ld a,c
	or a
	jr z,vram_fill_byte
	inc b
vram_fill_byte:
	ld a,(00007h)
	ld c,a
	pop af
vram_fill_out:
	out (c),a
	dec d
	jr nz,vram_fill_out
	djnz vram_fill_out
	pop de
	ret
; Read one byte from VRAM at HL into A. Bit 0 of A is address bit 16.
vram_read1:
	call vdp_wait
	push bc
	call vram_addr_r
	ld a,(00006h)
	ld c,a
	in a,(c)
	pop bc
	ret
; Write A to VRAM at HL. Address bit 16 is clear.
vram_write1:
	call vdp_wait
	push bc
	push af
	xor a
	jr vram_write1_out
; Write A to VRAM at HL. Bit 0 of D is address bit 16.
vram_write1_d:
	call vdp_wait
	push bc
	push af
	ld a,d
vram_write1_out:
	call vram_addr_w
	ld a,(00007h)
	ld c,a
	pop af
	out (c),a
	pop bc
	ret
; VRAM write address. HL is the address. Bit 0 of A is address bit 16.
vram_addr_w:
	push bc
	rra
	ld a,(00007h)
	inc a
	ld c,a
	ld a,h
	rla
	rla
	rla
	and 007h
	di
	out (c),a
	ld a,08eh
	out (c),a
	ld a,l
	out (c),a
	ld a,h
	and 03fh
	or 040h
	out (c),a
	pop bc
	ei
	ret
; VRAM read address. HL and A match vram_addr_w.
vram_addr_r:
	push bc
	rra
	ld a,(00007h)
	inc a
	ld c,a
	ld a,h
	rla
	rla
	rla
	and 007h
	di
	out (c),a
	ld a,08eh
	out (c),a
	ld a,l
	out (c),a
	ld a,h
	and 03fh
	out (c),a
	pop bc
	ei
	ret
; B = value, C = register number.
set_vreg:
	ld a,c
	ex af,af'
	ld a,(00007h)
	inc a
	ld c,a
	ld a,b
	di
	out (c),a
	ex af,af'
	or 080h
	ei
	out (c),a
	ret
; DE points at a page byte, a VRAM word, then the stream. No bit reversal.
unpack_vram_hdr:
	ld c,000h
; Read that header. A is the page byte, HL the VRAM address, DE the stream.
unpack_vram_ptr:
	ex de,hl
	ld a,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ex de,hl
; Set the write address, then send the stream. Bit 0 of C reverses each byte.
unpack_vram_at:
	call vdp_wait
	call vram_addr_w
	exx
	ld a,(00007h)
	ld c,a
	exx
unpack_vram_next:
	ld a,(de)
	and a
	ret z
	inc de
	ld b,a
	and 07fh
	cp b
	jr z,unpack_vram_run
	and a
	jr z,unpack_vram_hdr
	ld b,a
unpack_vram_lit:
	call stream_byte
	exx
	out (c),a
	exx
	djnz unpack_vram_lit
	jr unpack_vram_next
unpack_vram_run:
	call stream_byte
unpack_vram_fill:
	exx
	out (c),a
	exx
	djnz unpack_vram_fill
	jr unpack_vram_next
; HL is the VRAM address, bit 0 of A is address bit 16, DE is the stream.
; Control bytes match unpack, except 80h, which takes the header path and
; clears bit reversal.
unpack_vram:
	ld c,000h
	jr unpack_vram_at
; Header path with bit reversal on.
unpack_vram_hdr_rev:
	ld c,001h
	jr unpack_vram_ptr
; Address already set, with bit reversal on.
unpack_vram_rev:
	ld c,001h
	jr unpack_vram_at
; Copy C blocks from VRAM at HL to VRAM at DE, reversing the bits of each byte.
; Each block is one or two rows of 10h. DE advances by 20h after a block.
vram_rev:
	call vram_rev_rows
	ld a,020h
	call add_de_a
	dec c
	jr nz,vram_rev
	ret
; One block. A row is 10h bytes along E. E then drops by 20h, and another
; row runs while bit 4 of E is clear. DE is restored. HL stays past the copy.
vram_rev_rows:
	push de
vram_rev_row:
	ld b,010h
vram_rev_byte:
	xor a
	call vram_read1
	call rev_bits
	ex de,hl
	call vram_write1
	ex de,hl
	inc e
	inc hl
	djnz vram_rev_byte
	ld a,e
	sub 020h
	ld e,a
	bit 4,e
	jr z,vram_rev_row
	pop de
	ret
; Next stream byte. Bit 0 of C reverses it.
stream_byte:
	ld a,(de)
	inc de
	bit 0,c
	ret z
; Reverse the eight bits of A.
rev_bits:
	push bc
	ld c,a
	ld b,008h
rev_bits_loop:
	rr c
	rla
	djnz rev_bits_loop
	pop bc
	ret
; Clear both sprite tables, blank the display, clear VRAM page 0, and set vertical scroll to 0.
page0_blank:
	call clear_sat
	call screen_off
; Clear VRAM page 0 and set vertical scroll (R#23) to 0.
clear_scroll:
	ld d,000h
	call clear_page
; 45BEh. Set vertical scroll (R#23) to 0.
scroll_zero:
	ld b,000h
	ld c,017h
	jp set_vreg
; Set R#1 bit 6. The screen comes on. RG1SAV is left unchanged.
display_on:
	ld a,(RG1SAV)
	or 040h
	jr write_r1
; Clear R#1 bit 6. The screen goes blank. RG1SAV is left unchanged.
display_off:
	ld a,(RG1SAV)
	and 0bfh
write_r1:
	ld b,a
	ld c,001h
	jp set_vreg
; Both sprite attribute tables: 128 bytes of E0 at F600h and at F200h.
; flip_sat points sat_attr at F200h or F600h. E0 marks an empty slot.
clear_sat:
	ld hl,0f600h
	ld bc,00080h
	ld d,000h
	ld a,0e0h
	call vram_fill
	ld hl,0f200h
	ld d,000h
	ld a,0e0h
	ld bc,00080h
	jp vram_fill
; Blank the screen, then disable sprites.
screen_off:
	call display_off
	jr sprites_off
; Set R#8 bit 1. Sprites stay off until sprites_on.
sprites_off:
	ld a,(RG8SAV)
	or 002h
	jr set_r8
; Clear both sprite tables, blank the display, clear VRAM page 0, and set
; vertical scroll to 0. Then show the screen and enable sprites.
page0_blank_on:
	call clear_sat
	call screen_off
	call clear_scroll
; Show the screen and enable sprites.
screen_on:
	call display_on
; Clear R#8 bit 1.
sprites_on:
	ld a,(RG8SAV)
	and 0fdh
set_r8:
	ld b,a
	ld c,008h
	jp set_vreg
; Palette entry A is set from D and E. Those two bytes are also written
; at VRAM F680h + 2*A.
set_color:
	push bc
	push hl
	ld b,a
	ld a,(00007h)
	inc a
	ld c,a
	di
	out (c),b
	ld a,090h
	out (c),a
	inc c
	out (c),d
	push af
	pop af
	out (c),e
	dec c
	ld hl,0f680h
	ld a,b
	add a,a
	add a,l
	ld l,a
	xor a
	call vram_addr_w
	dec c
	out (c),d
	out (c),e
	pop hl
	pop bc
	ei
	ret
; HL is the list. Each record is an index and the two palette bytes. FFh ends it.
set_colors:
	call vdp_wait
	ld a,(hl)
	inc hl
	inc a
	ret z
	dec a
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	call set_color
	jr set_colors
; Spin while VDP status register 2 bit 0 (command executing) is set.
vdp_wait:
	push af
vdp_wait_busy:
	ld a,002h
	call vdp_status
	rra
	jp c,vdp_wait_busy
	pop af
	ret
; A = VDP status register A (R#15 select, then read the status port).
vdp_status:
	push bc
	push hl
	ld hl,(00006h)
	inc h
	inc l
	ld c,h
	di
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	push af
	xor a
	ld c,h
	out (c),a
	ld a,08fh
	out (c),a
	pop af
	pop hl
	pop bc
	ei
	ret
; Horizontal LINE, command 70h. H = X, L = Y, A = Y page.
; B = pixel count, and 0 means 256. C = color.
line_x:
	ld d,000h
	jr line
; Vertical LINE. Registers match line_x.
line_y:
	ld d,001h
; D = 0 draws along X. D = 1 draws along Y.
line:
	ex af,af'
	call vdp_wait
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	out (c),a
	pop hl
	xor a
	cp h
	jr nz,line_nx
	inc a
line_nx:
	dec h
	out (c),h
	out (c),a
	xor a
	out (c),a
	out (c),a
	out (c),l
	ld a,d
	out (c),a
	ld a,070h
	out (c),a
	ei
	ret
; H is X, L is Y, D is the width, and E is the height. C is the color and A is the page.
rect:
	ld b,e
	call vline
	ld b,d
	call hline
	push hl
	push af
	ld a,l
	dec a
	add a,e
	ld l,a
	ld b,d
	pop af
	call hline
	pop hl
	push af
	ld a,h
	dec a
	add a,d
	ld h,a
	ld b,e
	pop af
	jp vline
vline:
	push af
	push hl
	push de
	push bc
	call line_y
	pop bc
	pop de
	pop hl
	pop af
	ret
hline:
	push af
	push hl
	push de
	push bc
	call line_x
	pop bc
	pop de
	pop hl
	pop af
	ret
; HMMV on vram_page. H = DX, L = DY low, BC = size, A = color.
hmmv_color:
	push af
	ld a,(vram_page)
	ld d,a
	pop af
	jr hmmv
; HMMV on vram_page in color 0. H = DX, L = DY low, BC = size.
hmmv_clear:
	ld a,(vram_page)
	ld d,a
	xor a
; HMMV, command C0h. H = DX, L = DY low, D = DY high, BC = size, A' = color.
; A size byte of 0 is sent as 256.
hmmv:
	ex af,af'
	call vdp_wait
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	out (c),d
	pop hl
	out (c),h
	cp h
	jr nz,hmmv_nx
	inc a
hmmv_nx:
	out (c),a
	xor a
	out (c),l
	cp l
	jr nz,hmmv_ny
	inc a
hmmv_ny:
	out (c),a
	ex af,af'
	out (c),a
	xor a
	out (c),a
	ld a,0c0h
	out (c),a
	ei
	ret
; HMMM from page 3 onto vram_page. Registers match hmmm.
hmmm_page3:
	ld a,(vram_page)
	rlca
	rlca
	or 003h
	jr hmmm
; HMMM from page 2 onto vram_page. Registers match hmmm.
hmmm_page2:
	ld a,(vram_page)
	rlca
	rlca
	or 002h
	jr hmmm
; HMMM from vram_page onto the other page. Registers match hmmm.
hmmm_to_other:
	push bc
	ld a,(vram_page)
	ld b,a
	xor 001h
	rlca
	rlca
	or b
	pop bc
	jr hmmm
; HMMM from the other page onto vram_page. Registers match hmmm.
hmmm_from_other:
	push bc
	ld a,(vram_page)
	xor 001h
	ld b,a
	xor 001h
	rlca
	rlca
	or b
	pop bc
; HMMM, command D0h. H = SX, L = SY, D = DX, E = DY, BC = size.
; Bits 1-0 of A are the source page. Bits 3-2 are the destination page.
hmmm:
	ex af,af'
	call vdp_wait
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,020h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	ld l,a
	and 003h
	out (c),a
	out (c),d
	xor a
	out (c),a
	out (c),e
	ld a,l
	rra
	rra
	and 003h
	out (c),a
	pop hl
	out (c),h
	xor a
	out (c),a
	out (c),l
	out (c),a
	out (c),a
	out (c),a
	ld a,0d0h
	out (c),a
	ei
	ret
; YMMM, command E0h. H = X, L = source Y, E = dest Y, D = height.
; A height of 0 is sent as 256. Bits 1-0 of A are the source page.
; Bits 3-2 are the destination page.
ymmm:
	ex af,af'
	call vdp_wait
	ld a,(00007h)
	inc a
	ld c,a
	ld a,022h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),l
	ex af,af'
	ld l,a
	and 003h
	out (c),a
	out (c),h
	xor a
	out (c),a
	out (c),e
	ld a,l
	rra
	rra
	and 003h
	out (c),a
	xor a
	out (c),a
	out (c),a
	out (c),d
	cp d
	jr nz,ymmm_ny
	inc a
ymmm_ny:
	out (c),a
	xor a
	out (c),a
	out (c),a
	ld a,0e0h
	out (c),a
	ei
	ret
; LMMM, command 90h. H = SX, L = SY low, D = DX, E = DY low, BC = size.
; A bits 7-6 are SY high, bits 5-4 are DY high, bits 3-0 are the logical op.
; A width of 0 is sent as 256.
lmmm:
	ex af,af'
	call vdp_wait
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,020h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	rlca
	rlca
	ld l,a
	and 003h
	out (c),a
	out (c),d
	xor a
	out (c),a
	out (c),e
	ld a,l
	ld e,a
	rlca
	rlca
	and 003h
	out (c),a
	pop hl
	ld a,h
	and a
	ld a,000h
	jr nz,lmmm_nx
	inc a
lmmm_nx:
	out (c),h
	out (c),a
	out (c),l
	xor a
	out (c),a
	out (c),a
	out (c),a
	ld a,e
	rra
	rra
	and 00fh
	or 090h
	out (c),a
	ei
	ret
; 4840h. PSET, command 50h. H is X, L is Y, D is the page, and A is the color.
; E is OR'd into the command. The radar enters with E cleared, so the pixel replaces.
pset:
	ex af,af'
	call vdp_wait
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	out (c),d
	ld a,(00007h)
	inc a
	ld c,a
	ld a,02ch
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	ex af,af'
	out (c),a
	xor a
	out (c),a
	ld a,050h
	or e
	out (c),a
	ei
	ret
; Show VRAM page A. Bit 5 of R#2 and bit 4 of R#4 follow A.
; The other bits stay as RG2SAV and RG4SAV hold them.
show_page:
	ld (DPPAGE),a
	add a,a
	add a,a
	add a,a
	add a,a
	ld e,a
	add a,a
	ld h,a
	ld a,(RG2SAV)
	and 01fh
	or h
	ld b,a
	ld c,002h
	call set_vreg
	ld a,(RG4SAV)
	and 00fh
	or e
	ld b,a
	ld c,004h
	call set_vreg
	ret
; B glyphs of 1bpp at HL. C is the color nibble. DE is the destination.
; Each glyph is 8 bytes. B = 0 counts 256. X steps by 8, and Y steps by 8
; when X wraps through 0.
glyph_run:
	call glyph_blit
	call step_xy8
	djnz glyph_run
	ret
; Expand 8 rows of 1bpp at HL into E7C0h. A set bit uses color C. A clear bit
; is nibble 0. Two pixels per byte. HL advances by 8.
glyph_expand:
	ld b,008h
	ld de,glyph_buf
glyph_row:
	push bc
	push hl
	ex de,hl
	ld a,(de)
	ld d,a
	ld b,004h
glyph_pix:
	ld a,c
	rl d
	jr c,glyph_hi
	xor a
glyph_hi:
	rld
	ld a,c
	rl d
	jr c,glyph_lo
	xor a
glyph_lo:
	rld
	inc hl
	djnz glyph_pix
	ex de,hl
	pop hl
	inc hl
	pop bc
	djnz glyph_row
	ret
; Expand the glyph at HL and copy it to VRAM. HL advances by 8.
; DE is swapped, shifted right, and 80h is added to the high byte.
glyph_blit:
	push bc
	push de
	push hl
	push de
	call glyph_expand
	pop de
	ld b,d
	ld d,e
	ld e,b
	srl d
	rr e
	ld a,d
	add a,080h
	ld d,a
	ld hl,glyph_buf
	call vram_8x8
	pop hl
	ld bc,00008h
	add hl,bc
	pop de
	pop bc
	ret
; 8 by 8 pixels from HL to VRAM at DE. Address bit 16 is set.
; Each row is 4 bytes, and the next row is 80h bytes later in VRAM.
vram_8x8:
	push de
	ld b,008h
vram_row:
	push bc
	ld bc,00004h
	ld a,001h
	call vram_write
	ex de,hl
	ld bc,00080h
	add hl,bc
	ex de,hl
	pop bc
	djnz vram_row
	pop de
	ret
; Upload B tiles from HL to VRAM at DE. A tile is 8 rows of 4 bytes.
; Address bit 16 is set. The next tile is 8 pixels to the right.
; When the low address byte reaches 80h, it returns to 0 and the high byte adds 4.
upload_tiles:
	push bc
	call vram_8x8
	ld a,004h
	add a,e
	cp 080h
	jr nz,upload_x
	ld a,004h
	add a,d
	ld d,a
	xor a
upload_x:
	ld e,a
	pop bc
	djnz upload_tiles
	ret
; Draw the list at HL. The first two bytes are X and Y. Then tile ids.
; FFh ends it. FEh reads a new X and Y and keeps later ids.
; list_lmmm0 forces every id to 0 until an FEh.
list_lmmm:
	ld c,0ffh
	jr list_pos
list_lmmm0:
	ld c,000h
list_pos:
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
list_tile:
	ld a,(hl)
	inc hl
	ld b,a
	inc b
	ret z
	inc b
	jr z,list_lmmm
	and c
	call lmmm8_page3
	ld a,d
	add a,008h
	ld d,a
	jr list_tile
; Same list as list_lmmm, drawn with hmmm8_page3.
list_hmmm:
	ld c,0ffh
	jr list_hmmm_pos
list_hmmm0:
	ld c,000h
list_hmmm_pos:
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
list_hmmm_tile:
	ld a,(hl)
	inc hl
	ld b,a
	inc b
	ret z
	inc b
	jr z,list_hmmm
	and c
	call hmmm8_page3
	ld a,d
	add a,008h
	ld d,a
	jr list_hmmm_tile
; Draw tile ids at HL with tile_blit. DE is the destination, D the X and E the Y.
; FFh ends the list and restores DE. FEh returns to the saved X and steps E by 9.
list_blit:
	push de
list_blit_tile:
	ld a,(hl)
	ld b,a
	inc b
	jr z,list_blit_end
	inc b
	jr z,list_blit_row
	call tile_blit
	ld a,d
	add a,008h
	ld d,a
	jr list_blit_tile
list_blit_end:
	pop de
	ret
list_blit_row:
	pop de
	ld a,e
	add a,009h
	ld e,a
	inc hl
	jr list_blit
; 8x8 HMMM from page 2 onto the other page. A is the tile. Y base is 0.
; DE is the destination, D the X and E the Y.
hmmm8_page2:
	push af
	ld a,(vram_page)
	xor 001h
	rlca
	rlca
	or 002h
hmmm8:
	ld (blit_cmd),a
	pop af
	push bc
	push hl
	push de
	call tile_y0
	ld bc,00808h
	ld a,(blit_cmd)
	call hmmm
	pop de
	pop hl
	pop bc
	ret
; Same copy from page 3.
hmmm8_page3:
	push af
	ld a,(vram_page)
	xor 001h
	rlca
	rlca
	or 003h
	jr hmmm8
; 8x8 HMMM from page 3 onto vram_page. A is the tile. Y base is 0.
hmmm8_vram:
	push af
	ld a,(vram_page)
	and a
	ld a,003h
	jr z,hmmm8_vram_3
	ld a,007h
hmmm8_vram_3:
	jr hmmm8
; 8x8 HMMM from page 3 onto vram_page. Source Y is 60h past the tile row.
hmmm8_60:
	push bc
	push hl
	push de
	call tile_y0
	ld a,l
	add a,060h
	ld l,a
	ld bc,00808h
	ld a,(vram_page)
	rlca
	rlca
	or 003h
	call hmmm
	pop de
	pop hl
	pop bc
	ret
; 8x8 transparent LMMM from page 3 onto vram_page. A is the tile. Y base is 0.
lmmm8_page3:
	push bc
	push hl
	push de
	call tile_y0
	ld bc,00808h
	ld a,(vram_page)
	rrca
	rrca
	rrca
	rrca
	or 0c8h
	call lmmm
	pop de
	pop hl
	pop bc
	ret
; 8x8 HMMM from page 2 onto the other page, via tile_y0_jr.
hmmm8b_page2:
	push af
	ld a,(vram_page)
	xor 001h
	rlca
	rlca
	or 002h
hmmm8b:
	ld (blit_cmd),a
	pop af
	push bc
	push hl
	push de
	call tile_y0_jr
	ld bc,00808h
	ld a,(blit_cmd)
	call hmmm
	pop de
	pop hl
	pop bc
	ret
; 8x8 HMMM from page 3 onto page 3. A is the tile. Y base is 0.
hmmm8_page33:
	push af
	ld a,00fh
	ld (blit_cmd),a
	jr hmmm8b
; 8x8 HMMM from page 3 onto page 2. A is the tile.
; Bits 1-0 of C, shifted to bits 7-6, are added to the source Y.
tile_page2:
	push af
	ld a,00bh
	ld (blit_cmd),a
	jr tile_hmmm
; 8x8 copy from page 2 onto the page that is not vram_page.
; A is the tile. DE is the destination, D the X and E the Y.
blit8_other:
	push af
	ld a,(vram_page)
	xor 001h
	rlca
	rlca
	or 002h
blit8:
	ld (blit_cmd),a
	pop af
; 4A19h. Copy tile A (8 by 8) to D, E with the command already in blit_cmd.
blit8_run:
	push bc
	push hl
	push de
	call tile_src
	ld bc,00808h
	ld a,(blit_cmd)
	call hmmm
	pop de
	pop hl
	pop bc
	ret
; 8x8 copy from page 2 onto vram_page. Registers match blit8_other.
blit8_page:
	push af
	ld a,(vram_page)
	rlca
	rlca
	or 002h
	jr blit8
; Tile A to a source pixel on page 2. H = (A & 1Fh)*8.
; L = (A >> 5)*8. Rows 0-3 add idx0*20h, rows 4-7 add idx1*20h.
; Bit 7-idx of tile_set_shift subtracts 20h.
tile_src:
	ld c,000h
	ld b,a
	and 01fh
	add a,a
	add a,a
	add a,a
	ld h,a
	ld a,b
	and 0e0h
	rrca
	rrca
	add a,c
	ld l,a
	push hl
	cp 020h
	ld hl,idx0
	jr c,tile_src_idx
	inc hl
tile_src_idx:
	ld a,(hl)
	ld b,a
	inc b
	add a,a
	add a,a
	add a,a
	add a,a
	add a,a
	ld c,a
	ld a,(tile_set_shift)
tile_src_bit:
	rla
	djnz tile_src_bit
	ld a,c
	jr nc,tile_src_y
	sub 020h
tile_src_y:
	pop hl
	add a,l
	ld l,a
	ret
; 8x8 HMMM from page 2. A is the tile. B is the destination page.
; DE is the destination, D the X and E the Y.
; Bits 1-0 of C, shifted to bits 7-6, are added to the source Y.
tile_hmmm2:
	push af
	ld a,b
	rlca
	rlca
	or 002h
tile_hmmm:
	ld (blit_cmd),a
	pop af
	push bc
	push hl
	push de
	call tile_band
	ld bc,00808h
	ld a,(blit_cmd)
	call hmmm
	pop de
	pop hl
	pop bc
	ret
; Same copy from page 3.
tile_hmmm3:
	push af
	ld a,b
	rlca
	rlca
	or 003h
	jr tile_hmmm
; 8x8 transparent LMMM from page 2 onto the other page.
; A is the tile. DE is the destination. Source Y follows tile_src.
lmmm8_other:
	push bc
	push hl
	push de
	call tile_src
	ld bc,00808h
	ld a,(vram_page)
	xor 001h
	rlca
	rlca
	rlca
	rlca
	or 088h
	call lmmm
	pop de
	pop hl
	pop bc
	ret
; 8x8 transparent LMMM from page 2. A is the tile. B is the destination page.
; DE is the destination, D the X and E the Y.
; Bits 1-0 of C, shifted to bits 7-6, are added to the source Y.
tile_lmmm2:
	push af
	ld a,b
	rlca
	rlca
	rlca
	rlca
	or 080h
tile_lmmm:
	or 008h
	ld (blit_cmd),a
	pop af
	push bc
	push hl
	push de
	call tile_band
	ld bc,00808h
	ld a,(blit_cmd)
	call lmmm
	pop de
	pop hl
	pop bc
	ret
; Same copy from page 3.
tile_lmmm3:
	push af
	ld a,b
	rlca
	rlca
	rlca
	rlca
	or 0c0h
	jr tile_lmmm
; A is the tile. Bits 1-0 of C, shifted to bits 7-6, are added to the source Y.
; Returns H = X and L = Y, in pixels.
tile_band:
	push bc
	push af
	ld a,c
	rrca
	rrca
	and 0c0h
	ld c,a
	pop af
	call tile_pos
	pop bc
	ret
; Tile A to pixels with source Y based at C0h.
tile_y_c0:
	ld c,0c0h
	jr tile_pos
; Source Y base 0, reached by a jump.
tile_y0_jr:
	ld c,000h
	jr tile_pos
; Source Y base 0. Falls into tile_pos.
tile_y0:
	ld c,000h
; Tile A to pixels. H = (A & 1Fh)*8. L = ((A >> 5)*8) + C.
tile_pos:
	ld b,a
	and 01fh
	add a,a
	add a,a
	add a,a
	ld h,a
	ld a,b
	and 0e0h
	rrca
	rrca
	add a,c
	ld l,a
	ret
; Step D by 8. When that wraps D through 0, step E by 8 too.
step_xy8:
	ld a,d
	add a,008h
	ld d,a
	ret nz
	ld a,e
	add a,008h
	ld e,a
	ret
; B tiles of 1 bit per pixel at HL. DE is the VRAM address.
; A tile is 8 bytes. Each bit indexes the color at E800h.
; The pixels land at E900h, then upload_tiles sends them.
expand_1bpp:
	push bc
	push de
	exx
	ld hl,unpack_buf
	exx
expand_1bpp_tile:
	push bc
	call rows_1bpp
	pop bc
	djnz expand_1bpp_tile
	pop de
	pop bc
	ld hl,unpack_buf
	jp upload_tiles
; Eight rows. HL is the source. HL' receives the pixels.
rows_1bpp:
	ld b,008h
rows_1bpp_row:
	ld e,(hl)
	inc hl
	push bc
	call row_1bpp
	pop bc
	djnz rows_1bpp_row
	ret
; One row. Eight bits become four bytes. The first bit is the high nibble.
row_1bpp:
	ld b,004h
row_1bpp_pair:
	xor a
	rl e
	rla
	exx
	ld e,a
	ld d,tile_colors>>8
	ld a,(de)
	add a,a
	add a,a
	add a,a
	add a,a
	ld c,a
	exx
	xor a
	rl e
	rla
	exx
	ld e,a
	ld d,tile_colors>>8
	ld a,(de)
	or c
	ld (hl),a
	inc hl
	exx
	djnz row_1bpp_pair
	ret
; B tiles of two bitplanes at HL. DE is the VRAM address.
; A tile is 8 rows of two bytes. The index is two bits.
expand_2bpp:
	push bc
	push de
	exx
	ld hl,unpack_buf
	exx
expand_2bpp_tile:
	push bc
	call rows_2bpp
	pop bc
	djnz expand_2bpp_tile
	pop de
	pop bc
	ld hl,unpack_buf
	jp upload_tiles
; Eight rows. HL is the source. HL' receives the pixels.
rows_2bpp:
	ld b,008h
rows_2bpp_row:
	push bc
	call row_2bpp
	pop bc
	djnz rows_2bpp_row
	ret
; One row. The second byte is bit 1 of the index. The first byte is bit 0.
row_2bpp:
	ld b,004h
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
row_2bpp_pair:
	xor a
	rl d
	rla
	rl e
	rla
	exx
	ld e,a
	ld d,tile_colors>>8
	ld a,(de)
	add a,a
	add a,a
	add a,a
	add a,a
	ld c,a
	exx
	xor a
	rl d
	rla
	rl e
	rla
	exx
	ld e,a
	ld d,tile_colors>>8
	ld a,(de)
	or c
	ld (hl),a
	inc hl
	exx
	djnz row_2bpp_pair
	ret
; B tiles of three bitplanes at HL. DE is the VRAM address.
; A tile is 8 rows of three bytes. The index is three bits.
expand_3bpp:
	push bc
	push de
	exx
	ld hl,unpack_buf
	exx
expand_3bpp_tile:
	push bc
	call rows_3bpp
	pop bc
	djnz expand_3bpp_tile
	pop de
	pop bc
	ld hl,unpack_buf
	jp upload_tiles
; Eight rows. HL is the source. HL' receives the pixels.
rows_3bpp:
	ld b,008h
rows_3bpp_row:
	push bc
	call row_3bpp
	pop bc
	djnz rows_3bpp_row
	ret
; One row. The third byte is bit 2, the second is bit 1, and the first is bit 0.
row_3bpp:
	ld b,004h
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld c,(hl)
	inc hl
row_3bpp_pair:
	xor a
	rl c
	rla
	rl d
	rla
	rl e
	rla
	exx
	ld e,a
	ld d,tile_colors>>8
	ld a,(de)
	add a,a
	add a,a
	add a,a
	add a,a
	ld c,a
	exx
	xor a
	rl c
	rla
	rl d
	rla
	rl e
	rla
	exx
	ld e,a
	ld d,tile_colors>>8
	ld a,(de)
	or c
	ld (hl),a
	inc hl
	exx
	djnz row_3bpp_pair
	ret
; HMMV color 0 across 256 by 256 at DX 0, DY low 0. D is DY high.
clear_page:
	xor a
	ld h,a
	ld l,a
	ld b,a
	ld c,a
	jp hmmv
; All the tiles of the zone, onto page 2: its record list, then its eight tile lists.
zone_tiles_load:
	ld d,002h
	call clear_page
	call page_triplet_20
	call tile_records_load
	ld c,000h
	call tile_slots_load
	jp page_123
; The eight tile lists of the zone (slot_heads). With C not 0 only the last two.
tile_slots_load:
	call page_gfx20
	ld a,(pager_index)
	ld hl,bank_20_21_22.slot_heads
	call lookup_word
	ld a,c
	jp tile_slots_draw
; Every record in the zone's record list (record_heads). FFh ends it. Returns through
; page_123.
tile_records_load:
	call page_triplet_20
	ld a,(pager_index)
	ld hl,bank_20_21_22.record_heads
	call lookup_word
tile_records_next:
	ld a,(hl)
	cp 0ffh
	jp z,page_123
	call tile_record_load
	jr tile_records_next
; One record: the pager for its bank (gfx20_pager), the color sets, the tile list, and
; the byte that says where in VRAM.
tile_record_load:
	push hl
	call page_gfx20_a
	pop hl
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld a,(hl)
	push hl
	ld h,b
	ld l,c
	call tile_record_place
	pop hl
	inc hl
	ret
; A says where in VRAM: the low 6 bits times 20h are the high byte. Bit 7 adds 10h to
; it, otherwise bit 6 adds F0h. DE is the color sets and HL the tile list. Continues at
; draw_list.
tile_record_place:
	ld b,a
	rla
	ld c,010h
	jr c,tile_record_place_go
	rla
	ld c,0f0h
	jr c,tile_record_place_go
	ld c,000h
tile_record_place_go:
	ld a,b
	and 03fh
	add a,a
	add a,a
	add a,a
	add a,a
	add a,a
	add a,c
	ld b,a
	jp draw_list
; Pages the tiles of the zone.
page_gfx20:
	call page_triplet_20
	ld a,(pager_index)
	ld b,a
	ld hl,gfx20_map
	call lookup_byte
; A selects the gfx20 pager.
page_gfx20_a:
	ld hl,gfx20_pager
	call dispatch_a
; The pagers for the tiles, by the zone's byte in gfx20_map or by the first byte of a
; tile record.
gfx20_pager:
	defw page_triplet_20
	defw page_triplet_23
	defw page_pair_26
	defw page_pair_28
	defw page_pair_2a
	defw page_pair_2c
; One byte per pager_index.
gfx20_map:
	defb 000h, 002h, 002h, 003h, 003h, 004h, 004h, 004h, 005h, 000h
	defb 000h, 003h, 003h, 003h, 003h, 003h, 003h, 004h, 000h, 005h
; The tiles of Metal Gear for scene 5, as it comes out of the dark. Returns through bank
; 09 at A000h.
blast_tiles_load:
	call blast_tiles_load_go
	jp after_123_a000_09
; Nothing calls this. It was meant to return through bank 0A, but blast_tiles_load_go
; has already returned through bank 09.
blast_tiles_load_0a:
	call blast_tiles_load_go
	jp after_123_a000_0a
blast_tiles_load_go:
	call page_gfx20
	ld hl,bank_20_21_22.tile_list_prison_b3_slot_2
	ld de,bank_20_21_22.color_sets_prison_b3
	call draw_60
	jp after_123_a000_09
; The tiles of the helicopter for the cast at the end. Returns through pair 0D.
cast_heli_tiles_load:
	call page_triplet_20
	call page_pair_2a
	ld hl,bank_2a_2b.tile_list_zanzibar_rear_slot_3
	ld de,bank_20_21_22.color_sets_zanzibar_rear
	call draw_20
	jp after_123_pair_0d
; Puts back the tiles that an elevator or a room replaced. In an elevator (car_phase)
; its own tiles are loaded instead. On tower rear screen 1Bh all of the zone's are
; loaded. Elsewhere only the last two lists and the records placed at 3, and the tile at
; (0, E0h) of page 2 is cleared.
zone_tiles_restore:
	ld a,(car_phase)
	and a
	jp nz,elevator_tiles_load
	ld a,(pager_index)
	ld c,a
	ld a,(screen_id)
	ld b,a
	ld a,c
	cp 004h
	jr nz,zone_tiles_restore_go
; Compares the zone with Zanzibar 4F and then goes on the same way whatever it is.
zone_tiles_restore_go:
	ld a,(pager_index)
	cp zone_tower_rear
	jr nz,zone_tiles_restore_part
	ld a,(screen_id)
	cp 01bh
	jp z,zone_tiles_load
zone_tiles_restore_part:
	ld c,001h
	call tile_slots_load
	ld hl,000e0h
	ld bc,00808h
	ld d,002h
	xor a
	call hmmv
	call tile_records_load_3
	jp page_123
; The zone's records whose last byte is 3. FFh ends the list. Returns through page_123.
tile_records_load_3:
	ld a,(pager_index)
	ld hl,bank_20_21_22.record_heads
	call lookup_word
tile_records_3_next:
	ld a,(hl)
	cp 0ffh
	jp z,page_123
	ld d,h
	ld e,l
	ld a,005h
	call lookup_byte
	cp 003h
	jr z,tile_records_3_load
	inc hl
	jr tile_records_3_next
tile_records_3_load:
	ex de,hl
	ld a,(hl)
	call tile_record_load
	jr tile_records_3_next
; The tiles of the inside of a truck, then bank 08 at A000h.
truck_tiles_load_08:
	call truck_tiles_load
	jp page_a000_08
; The tiles of the inside of a truck.
truck_tiles_load:
	call page_triplet_20
	ld de,bank_20_21_22.color_sets_zanzibar_exterior
	ld hl,bank_20_21_22.tile_list_truck
	call draw_60
	jp page_123
; The tiles of the slide, onto the top of page 2.
slide_tiles_load:
	call page_triplet_20
	ld de,bank_20_21_22.color_sets_zanzibar_exterior
	ld hl,bank_20_21_22.tile_list_zanzibar_exterior_slot_4
	call draw_00
	jp page_123
; Same cell list as draw_60. The name is the VRAM high byte.
draw_80:
	ld b,080h
	jr draw_list
draw_a0:
	ld b,0a0h
	jr draw_list
draw_c0:
	ld b,0c0h
	jr draw_list
draw_e0:
	ld b,0e0h
	jr draw_list
draw_00:
	ld b,000h
	jr draw_list
draw_20:
	ld b,020h
	jr draw_list
draw_40:
	ld b,040h
	jr draw_list
; Draw 8x8 cells from the list at HL into VRAM at 60xxh. Address bit 16 is set.
; DE is the nibble-map word table. FFh ends the list.
draw_60:
	ld b,060h
	jr draw_list
; HL is the zone's record in slot_heads: the color sets, then eight tile lists (0 is
; none). With A not 0 the first six are skipped. Lists 0 and 1 go to VRAM 00xxh, 2 and 3
; to 20xxh, 4 and 5 to 40xxh, 6 and 7 to 60xxh.
tile_slots_draw:
	ld (scratch),a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld bc,00800h
tile_slots_next:
	ld a,(hl)
	inc hl
	or (hl)
	jr z,tile_slots_step
	dec hl
	ld a,c
	cp 006h
	jr nc,tile_slots_one
	ld a,(scratch)
	and a
	jr z,tile_slots_one
	inc hl
	jr tile_slots_step
tile_slots_one:
	ld a,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,a
	push bc
	push de
	ld a,c
	and 006h
	rlca
	rlca
	rlca
	rlca
	ld b,a
	call draw_list
	pop de
	pop bc
	pop hl
tile_slots_step:
	inc hl
	inc c
	djnz tile_slots_next
	ret
; B is the high byte of the VRAM address. A record is five bytes: flags, map
; index, cell, and a source pointer. The cell's low 5 bits are the column
; and its high 3 bits the row. Bit 7 of the flags selects three bitplanes
; and bit 6 selects two. Otherwise the cell is one bitplane. The low 6 bits
; are the cell count.
draw_list:
	ld c,000h
	ld (draw_base),bc
draw_list_next:
	ld a,(hl)
	ld c,a
	inc a
	ret z
	push de
	inc hl
	ld a,(hl)
	ex de,hl
	call lookup_word
	push de
	push bc
	ld a,c
	rlca
	rlca
	rlca
	and 006h
	jr nz,draw_list_colors
	ld a,001h
draw_list_colors:
	ld b,a
	ld de,tile_colors
draw_list_color:
	ld a,(hl)
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld (de),a
	inc de
	ld a,(hl)
	and 00fh
	ld (de),a
	inc de
	inc hl
	djnz draw_list_color
	pop bc
	pop hl
	inc hl
	push hl
	ld a,(hl)
	ld b,a
	and 0e0h
	ld h,000h
	ld l,a
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld de,(draw_base)
	add hl,de
	ld a,b
	and 01fh
	add a,a
	add a,a
	call add_hl_a
	ex de,hl
	pop hl
	ld a,c
	and 03fh
	ld b,a
	inc hl
	ld a,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,a
	call blit_depth
	pop hl
	pop de
	inc hl
	jr draw_list_next
; Bit 7 of C selects three bitplanes. Bit 6 selects two. Otherwise one.
; B is the tile count. HL is the source. DE is the VRAM address.
blit_depth:
	ld a,c
	rla
	jp c,expand_3bpp
	rla
	jp c,expand_2bpp
	jp expand_1bpp
; The guard's sprites at pattern 80h, for the people who walk in scenes 5 and 7
; (walker_draw). Returns through bank 09.
walker_sprites_load:
	call page_triplet_23
	ld de,bank_23_24_25.sprites_guard
	ld hl,0fc00h
scene_sprites_load_go:
	xor a
	call unpack_vram
	jp after_123_a000_09
; The sprites of Metal Gear's shot at pattern E0h, for scene 5. Returns through bank 09.
scene_shot_sprites_load:
	call page_triplet_23
	ld de,bank_23_24_25.sprites_metal_gear_shot
	ld hl,0ff00h
	jr scene_sprites_load_go
; The screen's sprites, then bank 09 at A000h.
actor_sprites_load_09:
	call actor_sprites_load
	jp after_123_a000_09
; The sprites of the people and things on this screen, at patterns 40h and up. The
; zone's list gives the screen an entry, and the entry two streams, for patterns 40h and
; F0h. A screen that is not listed gets the guards. Not while flying the glider, nor
; while discarding.
actor_sprites_load:
	ld a,(glider_on)
	or a
	ret nz
	ld a,(discard_mode)
	or a
	ret nz
	ld a,(follow_mode)
	and a
	jr z,actor_sprites_find
	ld a,(pager_index)
	cp zone_zanzibar_b3
	jr nz,actor_sprites_find
	call natasha_sprites_load
	ld a,(follow_mode)
	cp 002h
	jp nc,petro_sprites_load
actor_sprites_find:
	call page_triplet_23
	ld a,(pager_index)
	ld hl,bank_23_24_25.zone_sprite_lists
	call lookup_word
	ld c,000h
actor_sprites_test:
	ld de,00001h
	ld b,(hl)
	inc b
	jr z,actor_sprites_heli
	ld a,(screen_id)
	cp (hl)
	jr z,actor_sprites_found
	inc hl
	inc hl
	jr actor_sprites_test
actor_sprites_found:
	inc hl
	ld c,(hl)
	ld a,c
	ld hl,bank_23_24_25.sprite_entries
	call lookup_word
	ex de,hl
actor_sprites_heli:
	ld a,e
	cp 014h
	jr nz,actor_sprites_metal_gear
	ld a,(boss_progress)
	inc a
	jr nz,actor_sprites_metal_gear
	ld de,00001h
actor_sprites_metal_gear:
	ld a,e
	cp 010h
	jr nz,actor_sprites_pettrovich
	ld a,(boss_progress+1)
	inc a
	jr nz,actor_sprites_pettrovich
	ld de,00013h
actor_sprites_pettrovich:
	ld a,e
	cp 01ah
	jp z,petro_fight_sprites_load
	push de
	ld a,e
	ld de,0fa00h
	call sprites_by_number
	pop de
	ld a,e
	cp 001h
	jr z,actor_sprites_guards
	cp 004h
	jr nz,actor_sprites_second
	push de
	ld de,bank_23_24_25.sprites_camera_down
	ld hl,0ff00h
	call sprites_unpack
	pop de
	jr actor_sprites_second
actor_sprites_guards:
	push de
	ld de,bank_23_24_25.sprites_guard_2
	ld hl,0fb80h
	call sprites_unpack
	ld c,000h
	ld a,(pager_index)
	cp zone_zanzibar_3f
	jr z,actor_sprites_masks
	cp zone_tower_rear
	jr nz,actor_sprites_masked
	ld a,(cell0)
	cp 004h
	jr c,actor_sprites_masked
actor_sprites_masks:
	call mask_sprites_load
	ld c,001h
actor_sprites_masked:
	ld a,c
	ld (guards_masked),a
	pop de
actor_sprites_second:
	ld a,d
	and a
	jr z,actor_sprites_boss
	ld de,0ff80h
	call sprites_by_number
actor_sprites_boss:
	call black_color_sprites_load
	call page_123
	ld a,(pager_index)
	cp zone_tower_rear
	ret nz
	ld a,(follow_mode)
	and a
	ret z
	ld a,(screen_id)
	cp 005h
	ret nc
; The sprites of Natasha, then Pettrovich's.
natasha_petro_sprites_load:
	call natasha_sprites_load
; Pettrovich's sprites, at pattern 40h.
petro_sprites_load:
	call page_triplet_23
	ld de,bank_23_24_25.sprites_pettrovich
	ld hl,0fa00h
	jr natasha_sprites_load_go
; Pettrovich as he fights, from bank 3A.
petro_fight_sprites_load:
	push de
	call page_a000_3a
	ld de,bank_39_3a.sprites_pettrovich_fight
	ld hl,0fa00h
	call sprites_unpack
	call page_triplet_23
	pop de
	jr actor_sprites_second
; Natasha's sprites, at pattern A0h.
natasha_sprites_load:
	call page_triplet_23
	ld de,bank_23_24_25.sprites_natasha
	ld hl,0fd00h
natasha_sprites_load_go:
	call sprites_unpack
	jp page_123
; The heads of guards with gas masks, over the plain ones.
mask_sprites_load:
	ld de,bank_23_24_25.sprites_mask
	ld hl,0fd00h
	call sprites_unpack
	ld de,bank_23_24_25.sprites_mask_2
	ld hl,0fa00h
	xor a
	call unpack_vram
	ld de,bank_23_24_25.sprites_mask_3
	ld hl,0fac0h
	xor a
	call unpack_vram
	ld de,bank_23_24_25.sprites_mask_4
	ld hl,0fc40h
	jr sprites_unpack
; A is the number of a stream in gfx_stream_table, and 0 is none. DE is the VRAM
; address.
sprites_by_number:
	and a
	ret z
	ld hl,bank_23_24_25.sprite_streams
	call lookup_word
	ex de,hl
; Unpacks the sprites at DE to VRAM at HL, then makes the turned copies its list asks
; for (sprite_copies_make).
sprites_unpack:
	push ix
	xor a
	call unpack_vram
	inc de
	push de
	pop ix
	call sprite_copies_make
	pop ix
	ret
; The guard's sprites, at pattern 40h. Returns through pair 04.
guard_sprites_load:
	call page_triplet_23
	ld de,bank_23_24_25.sprites_guard
	ld hl,0fa00h
	xor a
	call unpack_vram
	ld de,bank_23_24_25.sprites_guard_2
	ld hl,0fb80h
	call sprites_unpack
	jp after_123_pair_04
; Blank sprite slots 10 through 31, then upload the sprite tables.
hide_mid:
	ld hl,sprite_attr+028h
	ld bc,00057h
	jr hide_upload
; Blank sprite slots 28 through 31, then upload the sprite tables.
hide_tail:
	ld hl,sprite_attr+070h
	ld bc,0000fh
hide_upload:
	push af
	ld a,0e0h
	call fill_with
	call upload_sprites
	pop af
	ret
; Copy sprite_color and the sprite_attr that follows it to VRAM at sat_color.
; 200h color bytes, then 80h attribute bytes. Address bit 16 is clear.
upload_sprites:
	ld hl,sprite_color
	ld de,(sat_color)
	ld bc,00280h
	xor a
	jp vram_write
; The sprites of a room, then banks 1-3.
room_sprites_load:
	call room_sprites_pick
	jp page_123
; What a room off the map has: room 2Ah Pettrovich and Natasha, 29h Running Man, 2Dh the
; tank, 31h cameras, 39h the hamsters. Room 18h is the toilets: guards in the men's
; half, Pettrovich and Natasha loaded in the other. The rooms in child_rooms have
; children. Any other keeps the sprites it has.
room_sprites_pick:
	ld bc,(screen_id)
	ld a,(gfx_id)
	cp 02ah
	jp z,natasha_petro_sprites_load
	cp 029h
	jr z,room_sprites_running_man
	cp 02dh
	jr z,room_sprites_tank
	cp 031h
	jr z,room_sprites_cameras
	cp 039h
	jr z,room_sprites_hamsters
	cp 018h
	jr nz,room_sprites_children
	ld a,(cell1)
	cp 007h
	jp z,guard_sprites_load
	jp natasha_petro_sprites_load
room_sprites_children:
	ld hl,child_rooms
room_sprites_children_test:
	ld b,(hl)
	inc b
	ret z
	cp (hl)
	jr z,child_sprites_load
	inc hl
	jr room_sprites_children_test
; Rooms with children. FFh ends the list.
child_rooms:
	defb 009h, 00fh, 010h, 013h, 014h, 015h, 026h, 02bh, 02fh, 030h, 036h, 037h, 0ffh
; Room 31h: the cameras, at pattern F0h.
room_sprites_cameras:
	ld de,bank_23_24_25.sprites_camera
	ld hl,0ff80h
	call vdp_wait
	jr sprites_load_at
; Room 39h: the hamsters.
room_sprites_hamsters:
	ld de,bank_23_24_25.sprites_hamster
	jr sprites_load_fa00
; Room 2Dh: the tank.
room_sprites_tank:
	ld de,bank_23_24_25.sprites_tank
	jr sprites_load_fa00
; Room 29h: Running Man, and children on screens 0 and 1.
room_sprites_running_man:
	ld a,(screen_id)
	cp 002h
	jr c,child_sprites_load
	ld de,bank_23_24_25.sprites_running_man
	jr sprites_load_fa00
; Grey Fox. Returns through pair 04.
grey_fox_sprites_load:
	ld de,bank_23_24_25.sprites_grey_fox
	call sprites_load_fa00
	jp after_123_pair_04
; Ultrabox. Returns through pair 04.
ultrabox_sprites_load:
	ld de,bank_23_24_25.sprites_ultrabox
	jr sprites_load_04
; The children.
child_sprites_load:
	ld de,bank_23_24_25.sprites_children
	jr sprites_load_fa00
; Black Color, on Zanzibar 3F screen 06h until he is beaten.
black_color_sprites_load:
	ld a,(boss_progress+2)
	inc a
	ret z
	ld a,(pager_index)
	cp zone_zanzibar_3f
	ret nz
	ld a,(screen_id)
	cp 006h
	ret nz
	ld de,bank_23_24_25.sprites_black_color
sprites_load_04:
	call sprites_load_fa00
	jp page_pair_04
; Unpack the stream at DE to FA00h. Address bit 16 is clear.
; Returns through banks 1-3.
sprites_load_fa00:
	call vdp_wait
	ld hl,0fa00h
; Unpack the stream at DE to VRAM at HL. Address bit 16 is clear.
sprites_load_at:
	call page_triplet_23
	call sprites_unpack
	jp page_123
; The helicopter's sprites for the fight, and its shots at pattern F0h. Returns through
; bank 0F at A000h.
heli_sprites_load:
	ld de,bank_23_24_25.sprites_heli
	call sprites_load_04
	call page_triplet_23
	xor a
	ld de,bank_23_24_25.sprites_heli_shot
	ld hl,0ff80h
	call unpack_vram
	call after_123_pair_04
	jp page_a000_0f
; The helicopter's sprites while it rises. Returns through bank 0F at A000h.
heli_rise_sprites_load:
	ld de,bank_23_24_25.sprites_heli_rise
	call sprites_load_04
	jp page_a000_0f
; Big Boss in flames, at pattern 90h. Returns through pair 04.
big_boss_fire_sprites_load:
	ld de,bank_23_24_25.sprites_big_boss_fire
	ld hl,0fc80h
	call sprites_load_at
	jp page_pair_04
; Grid copy. The low byte of the style is the grid_draw index. The high byte
; is the source band. HL, DE, and the caller's BC match grid_copy.
grid_lmmm3_both_c0:
	push bc
	ld bc,0030ch
	jp grid_go
grid_page2_80:
	push bc
	ld bc,0020bh
	jp grid_go
grid_hmmm2_page_00:
	push bc
	ld bc,00002h
	jr grid_go
grid_lmmm2_other_00:
	push bc
	ld bc,00007h
	jr grid_go
grid_lmmm2_page_00:
	push bc
	ld bc,00008h
	jr grid_go
grid_hmmm3_both_40:
	push bc
	ld bc,00101h
	jr grid_go
grid_hmmm2_page_40:
	push bc
	ld bc,00102h
	jr grid_go
grid_hmmm2_other_40:
	push bc
	ld bc,00105h
	jr grid_go
grid_hmmm3_other_40:
	push bc
	ld bc,00106h
	jr grid_go
grid_lmmm2_other_40:
	push bc
	ld bc,00107h
	jr grid_go
grid_lmmm2_page_40:
	push bc
	ld bc,00108h
	jr grid_go
grid_lmmm3_other_40:
	push bc
	ld bc,00109h
	jr grid_go
grid_lmmm3_page_40:
	push bc
	ld bc,0010ah
	jr grid_go
grid_lmmm3_both_80:
	push bc
	ld bc,00200h
	jr grid_go
grid_hmmm3_both_80:
	push bc
	ld bc,00201h
	jr grid_go
grid_hmmm2_page_80:
	push bc
	ld bc,00202h
	jr grid_go
grid_hmmm2_other_80:
	push bc
	ld bc,00205h
	jr grid_go
grid_lmmm2_other_80:
	push bc
	ld bc,00207h
	jr grid_go
; Copy a grid of 8x8 tiles from page 2, source Y band C0h, onto vram_page.
; HL is one tile byte per cell. DE is the top left, D the X and E the Y.
; B is the row count, C the column count. Command D0h.
grid_copy:
	push bc
	ld bc,00302h
	jr grid_go
grid_hmmm2_0_c0:
	push bc
	ld bc,00303h
	jr grid_go
grid_hmmm3_3_c0:
	push bc
	ld bc,00304h
	jr grid_go
grid_hmmm2_other_c0:
	push bc
	ld bc,00305h
	jr grid_go
grid_lmmm2_other_c0:
	push bc
	ld bc,00307h
	jr grid_go
grid_lmmm2_page_c0:
	push bc
	ld bc,00308h
; Style pair is in BC. Caller's B is the row count and C the column count.
grid_go:
	ld (grid_style),bc
	pop bc
grid_row:
	push bc
	push de
	ld b,c
grid_cell:
	ld a,(hl)
	push hl
	push bc
	push de
	call grid_draw
	pop de
	pop bc
	pop hl
	ld a,d
	add a,008h
	ld d,a
	inc hl
	djnz grid_cell
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz grid_row
	ret
; Draw one grid cell. A is the tile. DE is the destination.
; The low byte of grid_style picks the copy. The high byte is C, the source band.
; 0 copies with tile_lmmm3 onto pages 0 and 1. 1 is tile_hmmm3 onto those pages.
; 2 is tile_hmmm2 onto vram_page. 3 is tile_hmmm2 onto page 0.
; 4 is tile_hmmm3 onto page 3. 5 is tile_hmmm2 onto the other page.
; 6 is tile_hmmm3 onto the other page. 7 is tile_lmmm2 onto the other page.
; 8 is tile_lmmm2 onto vram_page. 9 is tile_lmmm3 onto the other page.
; 10 is tile_lmmm3 onto vram_page. 11 is tile_page2.
grid_draw:
	push af
	ld bc,(grid_style)
	ld a,c
	ld c,b
	dec a
	jr z,grid_hmmm3_both
	dec a
	jr z,grid_hmmm2_page
	dec a
	jr z,grid_hmmm2_0
	dec a
	jr z,grid_hmmm3_3
	dec a
	jr z,grid_hmmm2_other
	dec a
	jr z,grid_hmmm3_other
	dec a
	jr z,grid_lmmm2_other
	dec a
	jr z,grid_lmmm2_page
	dec a
	jr z,grid_lmmm3_other
	dec a
	jr z,grid_lmmm3_page
	dec a
	jr z,grid_to_page2
	pop af
	ld b,000h
	push de
	push bc
	push af
	call tile_lmmm3
	pop af
	pop bc
	pop de
	inc b
	jp tile_lmmm3
grid_hmmm3_both:
	pop af
	ld b,000h
	push de
	push bc
	push af
	call tile_hmmm3
	pop af
	pop bc
	pop de
	inc b
	jp tile_hmmm3
grid_hmmm2_page:
	call page_in_b
	pop af
	jp tile_hmmm2
grid_hmmm2_0:
	pop af
	ld b,000h
	jp tile_hmmm2
grid_hmmm3_3:
	pop af
	ld b,003h
	jp tile_hmmm3
grid_hmmm2_other:
	call other_in_b
	pop af
	jp tile_hmmm2
grid_hmmm3_other:
	call other_in_b
	pop af
	jp tile_hmmm3
grid_lmmm2_other:
	call other_in_b
	pop af
	jp tile_lmmm2
grid_lmmm2_page:
	call page_in_b
	pop af
	jp tile_lmmm2
grid_lmmm3_other:
	call other_in_b
	pop af
	jp tile_lmmm3
grid_lmmm3_page:
	call page_in_b
	pop af
	jp tile_lmmm3
grid_to_page2:
	call page_in_b
	pop af
	jp tile_page2
; Nothing picks this, a twelfth copy: from page 3 onto page 0.
grid_hmmm3_0:
	pop af
	ld b,000h
	jp tile_hmmm3
; Destination page for a tile copy. B = vram_page.
page_in_b:
	ld a,(vram_page)
	ld b,a
	ret
; B = the page that is not vram_page.
other_in_b:
	ld a,(vram_page)
	xor 001h
	ld b,a
	ret
; Unpacks one byte for each screen of the zone into screen_colors: which of the zone's
; palettes it has (map_colors_set).
screen_colors_load:
	call page_a000_38
	ld a,(pager_index)
	ld hl,bank_38.screen_colors_zone
	call lookup_word
	ex de,hl
	ld hl,screen_colors
	call unpack
	jp page_123
; Unpack the stream at DE into HL. A control byte of 0 ends it.
; Bit 7 clear: store the next byte that many times (1..127).
; Bit 7 set: copy that many following bytes. A count of 0 copies 256.
unpack:
	ld c,000h
unpack_next:
	ld a,(de)
	and a
	ret z
	inc de
	ld b,a
	and 07fh
	cp b
	jr z,unpack_run
	ld b,a
unpack_lit:
	ld a,(de)
	ld (hl),a
	inc de
	inc hl
	djnz unpack_lit
	jr unpack_next
unpack_run:
	ld a,(de)
	inc de
unpack_fill:
	ld (hl),a
	inc hl
	djnz unpack_fill
	jr unpack_next
; The radio's meter at level A: 6 tiles above and 2 below, at X 48h, Y 38h. Returns
; through bank 09.
meter_draw_a:
	call page_pair_2e
	push af
	ld hl,bank_2e_2f.meter_grids_top
	call lookup_word
	ld de,04838h
	ld bc,00106h
	call grid_copy
	pop af
	ld hl,bank_2e_2f.meter_grids_bottom
	call lookup_word
	ld de,04840h
	ld bc,00102h
	call grid_copy
	jp after_123_a000_09
; Makes the turned sprites from the unpacked ones. IX is a list of sprite_copy records.
; Kind 1 is upside down, any other mirrored, and 0 ends the list.
sprite_copies_make:
	ld a,(ix+sprite_copy.kind)
	and a
	ret z
	dec a
	push af
	call z,sprites_flip
	pop af
	call nz,sprites_mirror
	ld bc,00004h
	add ix,bc
	jr sprite_copies_make
; Turns count sprites upside down: from pattern idx_a to pattern idx_b.
sprites_flip:
	ld a,(ix+sprite_copy.count)
	or a
	ret z
	ld (scratch+010h),a
	ld l,(ix+sprite_copy.idx_a)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,0f800h
	add hl,bc
	ld (scratch+012h),hl
	ld l,(ix+sprite_copy.idx_b)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,bc
	ld (scratch+014h),hl
sprites_flip_next:
	ld hl,(scratch+012h)
	ld de,flip_from
	ld bc,00020h
	xor a
	call vram_read
	call sprite_flip
	ld de,(scratch+014h)
	ld hl,flip_to
	ld bc,00020h
	xor a
	call vram_write
	ld bc,00020h
	ld hl,(scratch+012h)
	add hl,bc
	ld (scratch+012h),hl
	ld hl,(scratch+014h)
	add hl,bc
	ld (scratch+014h),hl
	ld hl,scratch+010h
	dec (hl)
	jr nz,sprites_flip_next
	ret
; Reverses the lines of the two halves of a sprite.
sprite_flip:
	ld hl,flip_from
	ld de,flip_to+00fh
	ld b,010h
	call sprite_flip_half
	ld hl,flip_from+010h
	ld de,flip_to+01fh
	ld b,010h
; Copy B bytes from HL to DE, walking DE backward.
sprite_flip_half:
	ld a,(hl)
	ld (de),a
	inc hl
	dec de
	djnz sprite_flip_half
	ret
; Mirrors count sprites from pattern idx_a to pattern idx_b, by reversing the bits of
; each line. The halves change places.
sprites_mirror:
	ld a,(ix+sprite_copy.count)
	or a
	ret z
	ld l,(ix+sprite_copy.idx_b)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,0f810h
	add hl,bc
	ex de,hl
	ld l,(ix+sprite_copy.idx_a)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,0f800h
	add hl,bc
	ld c,(ix+sprite_copy.count)
	jp vram_rev
; A new screen, reached over an edge.
new_screen_edge:
	xor a
	jr new_screen
; A new screen, reached by a door.
new_screen_door:
	ld a,001h
; Draws the screen Snake has come to and arms everything on it. A is stored at
; came_by_door. On prison B3 after b3_arrival the short way. An edge that leads to
; another zone changes the zone first. The middle of the Zanzibar rear is the forest one
; gets lost in (forest_screen).
new_screen:
	ld (came_by_door),a
	ld a,(b3_arrival)
	and a
	jp nz,new_screen_b3
	ld a,(forest_lost)
	and a
	jr nz,new_screen_forest
	call set_screen
	cp 080h
	jr c,new_screen_forest
	call zone_from_edge
	jr new_screen_go
new_screen_forest:
	ld a,(beret_trail)
	cp 002h
	jr z,new_screen_go
	ld a,(pager_index)
	cp zone_zanzibar_rear
	jr nz,new_screen_go
	ld bc,(cell0)
	ld a,c
	dec a
	cp 004h
	jr nc,new_screen_go
	ld a,b
	sub 005h
	cp 003h
	jp c,forest_screen
new_screen_go:
	call duct_check
	call mark_radar_jam
	call mark_sauna_room
	call tile_shift_load
	call screen_map_draw
	xor a
	ld (gas_cloud_on),a
	call page_123
	call map_things_draw_other
	call clear_shots
	call panel_copy_far
	call clear_pages
	call truck_doors_load_far
	call stair_sign_draw_far
	call pair_tiles
	call both_idx
	call page_pair_04_0c
	call bank_0c.spawns_refill
	call bank_0c.map_spawns_load
	call figures_draw_1f_far
	call after_123_pair_04
	call bank_04_05.pettrovich_floor_draw
	call page_a000_08
	call bank_08.sleepers_draw_4f
	call page_123
	call radar_draw
	call sprites_off
	call door_bit
	call actor_sprites_load
	call map_colors_set
	call page_04_08
	call bank_08.dark_room_other_page
	call page_123
	call flip_page
	call gas_room_scan
	call screen_people_load_far
	call sprites_on
	call b3_screens_draw
	ld a,(frame_done)
	and a
	call z,radar_finish
	call page_pair_04
	call bank_04_05.alert_new_screen
	call bank_04_05.metal_gear_draw
	call after_123_a000_0a
	call bank_0a.room_conditions_set
	call bank_0a.wind_select
	call bank_0a.collapse_init
	call page_123
	call tick_followers
	call page_a000_0a
	call bank_0a.area_flags
	call after_123_a000_06
	call bank_06.bubbles_init
	call page_a000_0b
	call bank_0b.plastics_appear
	call page_123
	call call_mark_open
	call pins_pager
	call page_a000_0e
	call bank_0e.sonar_arm
	call bank_0e.beam_arm
	call after_123_a000_0f
	call bank_0f.swamp_path_lay
	call page_123
	call pusher_init_far
	call entry_save
	ld a,(phase)
	and a
	ld b,000h
	jr z,new_screen_wait
	ld b,002h
new_screen_wait:
	ld hl,spawn_left
	ld a,(hl)
	cp 001h
	jr nz,new_screen_wait_set
	ld b,a
new_screen_wait_set:
	ld (hl),b
	ld a,b
	ld (phase_wait),a
	call page_pair_04
	call bank_04_05.actors_colors_all
	call after_123_a000_0a
	call bank_0a.roadblock_show
	call bank_0a.laser_fence_save
	jp page_123
; Keeps where and which way Snake came in: at entry_pos and entry_dir over an edge, at
; room_entry_pos and room_entry_dir by a door.
entry_save:
	ld a,(pos_y)
	call clamp_pos_y
	ld d,b
	ld a,(pos_x)
	call clamp_pos_x
	ld e,b
	ld a,(came_by_door)
	and a
	ld a,(dir)
	ld (entry_dir_kept),a
	jr nz,entry_save_door
	ld hl,entry_pos
	ld (entry_dir),a
	jr entry_save_go
entry_save_door:
	ld hl,room_entry_pos
	ld (room_entry_dir),a
entry_save_go:
	ld (hl),d
	inc hl
	ld (hl),e
	ret
; Sprites off, clear sprite_attr and both attribute tables, sprites on.
reset_sprites:
	call sprites_off
	call clear_sprites
	call clear_sat
	jp sprites_on
; Clear the sprites, flip vram_page, and show that page.
flip_page:
	call reset_sprites
	ld hl,vram_page
	ld a,(hl)
	xor 001h
	ld (hl),a
	jp show_page
; Page triplet 18, then the pager for this pager_index.
; 0 leaves 18-1A mapped. 1 pages pair 1B, 2 pages pair 1D, 3 pages bank 1F at A000.
page_gfx18:
	call page_triplet_18
	ld a,(pager_index)
	ld hl,gfx18_map
	call lookup_byte
	and a
	ret z
	dec a
	call dispatch_a
	defw page_pair_1b
	defw page_pair_1d
	defw page_a000_1f
gfx18_map:
	defb 000h, 001h, 000h, 002h, 001h, 002h, 002h, 000h, 003h, 000h
	defb 000h, 003h, 002h, 002h, 002h, 002h, 002h, 000h, 001h, 003h
; radar_draw, then bank 07 at A000h.
radar_draw_07:
	call radar_draw
	jp after_123_a000_07
; radar_draw, then pair 04.
radar_draw_04:
	call radar_draw
	jp after_123_pair_04
; radar_finish, then bank 07 at A000h.
radar_finish_07:
	call radar_finish
	jp after_123_a000_07
; radar_finish, then pair 04.
radar_finish_04:
	call radar_finish
	jp after_123_pair_04
; Before the pages flip. With no alert the radar and its figures on both pages, and the
; mines on it. In an alert the sign and level of the alert on the page that comes next.
radar_draw:
	ld a,(phase)
	and a
	jr nz,radar_draw_alert
	ld a,(frame_done)
	and a
	call z,radar_show
	call radar_figures_both
	jp stage_mines_far
radar_draw_alert:
	call radar_figures_other
	call stage_mines_far
	jp alert_panel_other
; After the pages flip. With no alert the radar's column is copied onto the other page.
; In an alert it is drawn there.
radar_finish:
	ld a,(phase)
	and a
	jp z,radar_column_out
	call radar_show
	call radar_figures_other
	jp stage_mines_far
; The short new_screen, used when b3_arrival is set.
new_screen_b3:
	call set_screen
	call tile_shift_load
	call screen_map_draw
	call page_123
	call both_idx
	call doors_redraw
	call sprites_off
	call actor_sprites_load
	call map_colors_set
	call flip_page
	call sprites_on
	call page_pair_04
	call bank_04_05.metal_gear_draw
	jp page_123
; alert_panel on the other page, then bank 07 at A000h.
alert_panel_other_07:
	call alert_panel_other
	jp page_a000_07
; Same as alert_panel_other_07.
alert_panel_other_07b:
	call alert_panel_other
	jp page_a000_07
; alert_panel on the page that is not vram_page.
alert_panel_other:
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call alert_panel
	pop af
	pop hl
	ld (hl),a
	ret
; In an alert: a square of color 0Fh over the radar, with the level and the sign of the
; alert on it. With no alert nothing.
alert_panel:
	ld a,(phase)
	and a
	ret z
	exx
	ld a,(vram_page)
	ld d,a
	ld a,0ffh
	ld hl,0c417h
	ld bc,03838h
	call hmmv
	call page_pair_04
	call bank_04_05.alert_level_draw
	call bank_04_05.alert_sign_draw
	call page_123
	exx
	ret
; The forest behind the building. Whoever leaves a screen by the edge the green beret
; took, soon enough after him (beret_trail_left), gets on, and out of it at cell0 4. Any
; other edge leads to the same trees again.
forest_screen:
	ld a,(forest_lost)
	and a
	jp nz,forest_way_back
	ld hl,beret_trail_left
	ld a,(hl)
	and a
	jr z,forest_lost_screen
	inc hl
	ld a,(edge_id)
	cp (hl)
	jr nz,forest_lost_screen
	ld a,(cell0)
	cp 004h
	jr c,forest_screen_go
	ld a,002h
	ld (beret_trail),a
	push hl
	ld hl,story_flags+(story_forest_crossed>>3)
	set 7-(story_forest_crossed&7),(hl)
	res 7-(story_forest_ahead&7),(hl)
	ld a,001h
	ld (theme_outdoors_on),a
	ld hl,bgm_outdoors
	ld (song_due),hl
	ld a,0b4h
	ld (song_wait),a
	call snd_fade_music
	pop hl
forest_screen_go:
	dec hl
	ld (hl),000h
	jp new_screen_go
; Lost: the same trees at every edge. The beret's trail is over, the plastic explosives
; are gone, and Snake stands in the middle of the edge.
forest_lost_screen:
	ld a,(forest_lost)
	and a
	jr nz,forest_lost_draw
	ld hl,beret_trail
	ld a,(hl)
	and a
	ld (hl),000h
	call nz,area_song_start
forest_lost_draw:
	xor a
	ld (beam_actors),a
	inc a
	ld (forest_lost),a
	ld hl,plastics
	ld bc,0007fh
	call fill_byte
	call pos_to_middle
	call panel_copy_far
	call page_gfx18
	ld de,bank_18_19_1a.tileset_forest_desert
	ld hl,bank_18_19_1a.screen_forest_lost
; DE is the tile set and HL the 36 tile ids. Draws them and flips the page.
screen_draw_at:
	ld (tile_ptr),de
	call cell_map_expand
	call draw_map
	call page_123
	jp flip_page
; To the middle of the edge: up or down X 88h, left or right Y 88h.
pos_to_middle:
	ld a,(dir)
	cp 003h
	ld a,088h
	jr c,pos_to_middle_x
	ld (pos_y),a
	ret
pos_to_middle_x:
	ld (pos_x),a
	ret
; The screen of the slide. DE and HL as in screen_draw_at.
slide_screen_draw:
	call page_triplet_18
	jr screen_draw_at
; Lost already. Down and left (edges 2 and 3) lead back to screen 0, cell (1,5). The
; other edges lead to the same trees again.
forest_way_back:
	ld a,(edge_id)
	sub 002h
	cp 002h
	jr nc,forest_lost_screen
	xor a
	ld (forest_lost),a
	ld (screen_id),a
	ld hl,00501h
	ld (cell0),hl
	jp new_screen_go
; A new screen of a room, reached over an edge.
new_room_screen_edge:
	xor a
	jr new_room_screen
; A new screen of a room, reached by a door.
new_room_screen_door:
	ld a,001h
new_room_screen:
	ld (came_by_door),a
	call set_screen
new_room_screen_go:
	call radar_draw
	call tile_shift_load
	call room_tile_sets
	ld (idx0),hl
	call room_screen_draw
	call doors_redraw
	xor a
	ld (gas_cloud_on),a
	call map_things_draw_other
	call clear_shots
	call sprites_off
	call room_sprites_load
	call stage_mines_far
	call panel_copy_far
	call both_idx
	call map_colors_set
	call page_04_08
	call bank_08.dark_room_other_page
	call page_123
	call flip_page
	call radar_finish
	call gas_room_scan
	call screen_people_load_far
	call sprites_on
	call tick_followers
	call page_a000_0a
	call bank_0a.room_conditions_set
	call bank_0a.wind_select
	call bank_0a.area_flags
	call after_123_a000_0b
	call bank_0b.plastics_appear
	call page_123
	call call_mark_open
	call page_a000_0e
	call bank_0e.beam_arm
	call page_pair_04
	call bank_04_05.alert_new_screen
	call bank_04_05.actors_colors_all
	call page_a000_08
	call bank_08.hamster_arm
	call after_123_a000_0a
	call bank_0a.roadblock_show
	call page_123
	call entry_save
	jp pins_gfx
; The two tile sets of the room: L is for idx0 and H for idx1.
room_tile_sets:
	call page_a000_38
	call room_tile_sets_go
	jp page_123
; One byte for each room, idx0 in the high nibble. In two rooms the column cell0 2 has
; others: 0Fh and 39h.
room_tile_sets_go:
	ld a,(gfx_id)
	ld c,a
	ld hl,bank_38.room_tile_set_pairs
	call lookup_byte
	ld b,a
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld l,a
	ld a,b
	and 00fh
	ld h,a
	ld a,(cell0)
	cp 002h
	ret nz
	ld a,c
	cp 00fh
	jr z,room_tile_sets_0f
	cp 039h
	ret nz
	ld hl,00504h
	ret
room_tile_sets_0f:
	ld hl,00100h
	ret
; Draws the screen of a room.
room_screen_draw:
	ld a,(screen_id)
	ld b,a
	call room_screen_expand
	jp draw_map
; Screen B of the room into cell_map. Its 36 tile ids are at room_tiles + B * 36.
room_screen_expand:
	call page_gfx18
	push bc
	call room_tiles_load
	pop bc
	ld (tile_ptr),hl
	ld l,b
	ld h,000h
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,de
	ld de,room_tiles
	add hl,de
	jp cell_map_expand
; Unpacks the tile ids of all the screens of the room to room_tiles. HL gets the tile
; set: the zone's, but on Zanzibar 4F rooms 0Fh, 10h and 12h to 14h have another.
room_tiles_load:
	ld a,(gfx_id)
	ld hl,bank_18_19_1a.gfx_streams-2
	call lookup_word
	ld de,room_tiles
	ex de,hl
	call unpack
	ld a,(pager_index)
	ld b,a
	cp 004h
	jr z,room_tile_set_4f
room_tile_set_zone:
	ld a,b
	ld hl,tile_sets
	jp lookup_word
room_tile_set_4f:
	ld a,(gfx_id)
	cp 00fh
	jr z,room_tile_set_4f_other
	cp 010h
	jr z,room_tile_set_4f_other
	sub 012h
	cp 003h
	jr nc,room_tile_set_zone
room_tile_set_4f_other:
	ld hl,bank_1b_1c.tileset_zanzibar_4f_0
; 56EEh. Zones without rooms.
no_tile_set:
	ret
; One tile-set pointer per pager_index.
tile_sets:
	defw no_tile_set, bank_1b_1c.tileset_zanzibar_1f_2, bank_18_19_1a.tileset_rooms_zanzibar, bank_1d_1e.tileset_zanzibar_3f_0, bank_1b_1c.tileset_zanzibar_4f_2
	defw bank_18_19_1a.tileset_rooms_zanzibar, bank_1d_1e.tileset_zanzibar_b2_3, bank_18_19_1a.tileset_rooms_zanzibar, no_tile_set, no_tile_set
	defw bank_18_19_1a.tileset_tower_rear_3, bank_1f.tileset_tower_floor_1_0, bank_1d_1e.tileset_zanzibar_3f_0, bank_1d_1e.tileset_zanzibar_3f_0, no_tile_set
	defw no_tile_set, no_tile_set, no_tile_set, bank_1b_1c.tileset_prison_b3_0, bank_1f.tileset_prison_b1_0
; Nothing calls this. Loads the panel and draws the map of the screen on vram_page, then
; pair 04.
show_room:
	call page_123
	call panel_load
	call load_map
	call draw_map_page
	jp after_123_pair_04
; The map of a new screen, and its doors. On prison B3 screen 02h is left empty until
; Grey Fox is beaten, and screen 03h the first time until Metal Gear is. Screen 08h has
; only Metal Gear's walls (metal_gear_walls_far).
screen_map_draw:
	ld a,(screen_id)
	ld b,a
	call load_map
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,screen_map_draw_go
	ld a,(boss_progress+8)
	inc a
	jr z,screen_map_metal_gear
	ld a,(screen_id)
	cp 002h
	jr z,screen_map_empty
screen_map_metal_gear:
	ld a,(boss_progress+1)
	inc a
	jr z,screen_map_draw_go
	ld a,(screen_id)
	cp 008h
	jr z,screen_map_walls
	cp 003h
	jr nz,screen_map_draw_go
	ld hl,b3_screen_3_cleared
	ld a,(hl)
	and a
	jr nz,screen_map_draw_go
	inc (hl)
; Clear C0h by C0h, color 0, on the page that is not vram_page.
screen_map_empty:
	ld a,(vram_page)
	xor 001h
	jp play_area_clear_a
screen_map_walls:
	call page_pair_04
	call bank_04_05.metal_gear_walls_far
	jp page_123
screen_map_draw_go:
	call draw_map
; A new screen: counts door_flags down, loads the doors and draws them.
doors_redraw:
	call page_a000_0f
	call bank_0f.doors_update
	jp page_123
; Prison B3 only. Draws screen 02h until Grey Fox is beaten, and 03h until Metal Gear
; is, on the page left empty before. On 02h also 40h by 20h pixels at X 40h, Y 50h from
; the other page.
b3_screens_draw:
	ld a,(pager_index)
	cp zone_prison_b3
	ret nz
	ld a,(screen_id)
	ld b,a
	cp 002h
	jr z,b3_screens_fox
	cp 003h
	ret nz
	ld a,(boss_progress+1)
	inc a
	ret z
	jr b3_screens_go
b3_screens_fox:
	ld a,(boss_progress+8)
	inc a
	ret z
b3_screens_go:
	call load_map
	call draw_map
	call doors_redraw
	ld a,(screen_id)
	cp 002h
	ret nz
	ld hl,04050h
	ld d,h
	ld e,l
	ld bc,04020h
	jp hmmm_from_other
; Draw the 24 by 24 map at DD00h. Each cell is 8 by 8, from (0, 0),
; copied from page 2 onto the page that is not vram_page.
draw_map:
	ld c,000h
draw_map_cells:
	xor a
	ld (mark_box_rec),a
	ld (box_on),a
	ld (noise_wait),a
	ld hl,cell_map
	ld de,00000h
	ld b,018h
draw_map_row:
	push bc
	ld b,018h
	push de
draw_map_col:
	push bc
	ld a,(hl)
	rr c
	jr c,draw_map_on
	call blit8_other
	jr draw_map_step
draw_map_on:
	call blit8_page
draw_map_step:
	inc hl
	ld a,d
	add a,008h
	ld d,a
	pop bc
	djnz draw_map_col
	pop de
	pop bc
	ld a,e
	add a,008h
	ld e,a
	djnz draw_map_row
	ret
; Same draw onto vram_page.
draw_map_page:
	ld c,001h
	jr draw_map_cells
; The binoculars go down: draws Snake's own screen again.
look_screen_back:
	call sprites_free_all
	ld bc,(cell0)
	jr look_screen_go
; The binoculars: draws the screen at cell BC, with the people on it.
look_screen_draw:
	push bc
	ld (cell0),bc
	call save_map
	call sprites_free_all
	pop bc
; Draws the screen at cell BC as a new screen is drawn: map, sprites, colors, people,
; doors, items and what the radar shows.
look_screen_go:
	call set_screen_bc
	push af
	call page_gfx18
	pop bc
	push bc
	call screen_map_pick
	call draw_map_page
	call page_123
	call clear_sprites
	call screen_sprites_pick
	call map_colors_set
	pop bc
	ld a,(screen_id)
	push af
	ld a,b
	ld (screen_id),a
	call screen_pins_load
	pop af
	ld (screen_id),a
	call follower_b_clear_far
	ld a,(gfx_id)
	or a
	call nz,screen_people_load_far
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call radar_figures_both
	call page_a000_0f
	call bank_0f.doors_load_step
	call page_pair_04_0c
	call figures_draw_1f_far
	call after_123_pair_04
	call bank_04_05.heli_picture_prepare
	call page_04_08
	call bank_08.sleepers_draw_4f
	call bank_08.dark_room_other_page
	call page_123
	call stair_sign_draw_far
	call pair_tiles
	pop af
	pop hl
	ld (hl),a
	call page_a000_0a
	call bank_0a.roadblock_show
	call page_pair_04
	call bank_04_05.actors_colors_all
	call page_123
	jp reload_map
; The items of the screen, on the map or in a room.
screen_pins_load:
	ld a,(gfx_id)
	or a
	jp z,pins_pager
	jp pins_gfx
; The sprites of the screen, on the map or in a room.
screen_sprites_pick:
	ld a,(gfx_id)
	or a
	jp nz,room_sprites_load
	jp actor_sprites_load
; Screen B into cell_map, on the map or in a room.
screen_map_pick:
	ld a,(gfx_id)
	or a
	jr z,load_map
	push bc
	call room_tile_sets
	pop bc
	ld (idx0),hl
	jp room_screen_expand
; Fills cell_map, 24 by 24 tiles, with screen B of the zone. screen_tile_set_pairs
; gives idx0 and idx1 for the screen. Its record is 37 bytes in the bank of the zone:
; one byte for the tile set, then 36 tile ids.
load_map:
	call page_a000_38
	ld a,(pager_index)
	ld c,a
	ld hl,bank_38.screen_tile_set_pairs
	call lookup_word
	ld a,b
	call lookup_byte
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld de,idx0
	ld (de),a
	ld a,(hl)
	and 00fh
	inc e
	ld (de),a
	call page_gfx18
	call times_37
	ex de,hl
	ld a,c
	ld hl,bank_18_19_1a.screen_lists
	call lookup_word
	add hl,de
	ex de,hl
	ld a,c
	ld hl,bank_18_19_1a.tile_set_lists
	call lookup_word
	ld a,(de)
	call lookup_word
	ld (tile_ptr),hl
	ex de,hl
	inc hl
; Expand that list into the map at DD00h.
cell_map_expand:
	ld de,cell_map
; HL is the tile ids. tile_ptr is the base of the 16-byte tiles.
; Six bands of four rows, six tiles across, stride 24.
expand_map:
	ld a,006h
map_band:
	ex af,af'
	ld b,006h
expand_col:
	ld a,(hl)
	push de
	exx
	ld bc,(tile_ptr)
	ld h,000h
	ld l,a
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,bc
	ld bc,004ffh
	pop de
expand_row:
	ldi
	ldi
	ldi
	ldi
	ld a,014h
	add a,e
	ld e,a
	jr nc,expand_wrap
	inc d
expand_wrap:
	djnz expand_row
	exx
	inc hl
	inc e
	inc e
	inc e
	inc de
	djnz expand_col
	ex de,hl
	ld bc,00048h
	add hl,bc
	ex de,hl
	ex af,af'
	dec a
	jp nz,map_band
	ret
; The Zanzibar rear screen the actor is on into actor_map. Returns through pair 04 and
; bank 08.
actor_map_rear:
	ld hl,bank_18_19_1a.screens_pager_07
	ld de,bank_18_19_1a.tileset_forest_desert
	call actor_map_expand
	jp page_04_08
; The screen of the room the actor is on into actor_map. Returns through pair 04.
actor_map_room:
	ld c,(ix+actor.cell0)
	ld b,(ix+actor.cell1)
	call cell_byte
	ld l,a
	push hl
	call page_gfx18
	call room_tiles_load
	ld (tile_ptr),hl
	pop hl
	ld h,000h
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,de
	ld de,room_tiles
	add hl,de
	ld de,actor_map
	call expand_map
	jp after_123_pair_04
; The map screen the actor is on into actor_map, for the zones where bosses walk: prison
; B3, the tower rear, and otherwise prison B1. Returns through pair 04.
actor_map_zone:
	ld a,(pager_index)
	cp zone_prison_b3
	ld hl,bank_1b_1c.screens_pager_12
	ld de,bank_1b_1c.tileset_prison_b3_0
	jr z,actor_map_zone_go
	cp zone_tower_rear
	ld hl,bank_18_19_1a.screens_pager_0a
	ld de,bank_18_19_1a.tileset_tower_rear_0
	jr z,actor_map_zone_go
	ld hl,bank_1f.screens_pager_13
	ld de,bank_1f.tileset_prison_b1_0
actor_map_zone_go:
	call actor_map_expand
	jp after_123_pair_04
; HL is the zone's screens and DE the tile set. The actor's cell picks the screen.
actor_map_expand:
	push de
	push hl
	ld c,(ix+actor.cell0)
	ld b,(ix+actor.cell1)
	call cell_byte
	ld b,a
	call page_gfx18
	call times_37
	pop de
	add hl,de
	inc hl
	pop de
	ld (tile_ptr),de
	ld de,actor_map
	jp expand_map
; HL = B * 37.
times_37:
	xor a
	ld h,a
	ld l,b
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,de
	ld e,b
	ld d,a
	add hl,de
	ret
; A is the new zone, which may be the same. Forgets the actors, loads the zone and draws
; the screen, or the screen of the room (gfx_id).
zone_change:
	push af
	call reset_play
	pop af
	ld hl,pager_index
	ld c,(hl)
	cp (hl)
	jr z,zone_change_same
	ld (hl),a
	sub 00bh
	cp 006h
	jr c,zone_change_open
	ld c,(hl)
zone_change_open:
	call zone_open
	jr zone_change_go
zone_change_same:
	call radar_draw
	call zone_tiles_restore
	call zone_arm
	call radar_finish
zone_change_go:
	xor a
	ld (bag_rations),a
	ld a,(gfx_id)
	and a
	jp z,new_screen_go
	call radar_pictures_room
	jp new_room_screen_go
; Forgets which items were taken, the actors, and everything from beam_actors to the end
; of that page. The sprites go.
reset_play:
	ld hl,pins_taken
	ld bc,00007h
	call fill_byte
	call sprites_off
	call clear_sprites
	call clear_sat
; 59EFh. The same without the items. Snake's sprites stay.
hide_sprites:
	call sprites_off
	ld hl,sprite_attr+010h
	ld bc,0006fh
	ld a,0e0h
	call fill_with
	call sprites_free_all
	ld hl,beam_actors
	ld bc,000ffh
	call fill_byte
	call guard_counts_clear
	jp sprites_on
; No guards here. spawn_left and phase_wait become 2, scan_empty 0.
guard_counts_clear:
	ld c,000h
; The same with C guards.
guard_counts_set:
	ld a,002h
	ld (spawn_left),a
	ld (phase_wait),a
	ld a,c
	ld (guards_here),a
	ld (alert_guards),a
	xor a
	ld (scan_empty),a
	ret
; An edge that leads to another zone: screen_id has bit 7 and the zone. On Zanzibar 1F
; the beret's trail ends, and on the Zanzibar rear the alert, unless the beret was
; followed to the end.
zone_from_edge:
	call reset_play
	ld hl,pager_index
	ld c,(hl)
	ld a,(screen_id)
	and 07fh
	ld (hl),a
	ld b,a
	ld a,(beret_trail)
	cp 002h
	jr nc,zone_from_edge_go
	ld a,b
	dec a
	jr nz,zone_from_edge_rear
	xor a
	ld (beret_trail),a
	jr zone_from_edge_go
zone_from_edge_rear:
	ld a,b
	cp 007h
	jr nz,zone_from_edge_go
	xor a
	ld (phase),a
zone_from_edge_go:
	push bc
	call fix_cell
	pop bc
; Loads what the new zone needs: its tiles, the pictures for the radar, its palettes. C
; is the old zone. From one tower floor to another (0Bh to 10h) tiles and radar pictures
; stay as they are.
zone_open:
	ld a,c
	sub 00bh
	cp 006h
	jr c,zone_open_go
	call play_area_fill_99
	call radar_blank_other
	call start_picture_draw
	call zone_tiles_load
	call radar_pictures_load
	ld a,(in_duct)
	and a
	call nz,snd_stop_loop
zone_open_go:
	call screen_colors_load
	call page_a000_0f
	call bank_0f.door_flags_reset
	call page_123
; Sets the new zone up: its map, the dark rooms, stair_step on tower floors 10 and 20,
; mines, roadblocks, laser fences, spawns, bosses, the doors' flags. On prison B3 before
; Metal Gear is beaten Snake arrives in cell (2,9) in the middle of the screen
; (b3_arrival). Then the checkpoint is saved.
zone_arm:
	call load_zone_map
	ld hl,00000h
	ld (dark_3f_00),hl
	ld a,001h
	ld (dark_room_0c),a
	ld (dark_4f_05),a
	ld (dark_4f_0e),a
	ld a,0ffh
	ld (entry_door),a
	ld a,(pager_index)
	ld b,a
	dec a
	jr nz,zone_arm_stairs
	ld hl,area_music
	ld a,(hl)
	and a
	jr nz,zone_arm_stairs
	ld (hl),00ah
zone_arm_stairs:
	ld a,b
	sub zone_tower_floor_10
	ld c,000h
	jr z,zone_arm_step
	dec a
	ld c,008h
	jr nz,zone_arm_load
zone_arm_step:
	ld a,c
	ld (stair_step),a
zone_arm_load:
	call page_6000_0c
	call bank_0c.load_mines
	call after_123_a000_0a
	call bank_0a.roadblock_load
	call bank_0a.laser_fence_start
	call page_pair_04_0c
	call bank_0c.load_spawns
	call bosses_load_far
	call page_123
	call clear_slots
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,zone_arm_save
	ld a,(boss_progress+1)
	inc a
	jr z,zone_arm_save
	ld a,001h
	ld (b3_arrival),a
	ld hl,00902h
	ld (cell0),hl
	ld a,060h
	ld (pos_y),a
	ld (pos_x),a
	ld a,(vram_page)
	call play_area_clear_a
zone_arm_save:
	call set_screen
	call themes_clear
; 5AFEh. Copies pager_index, gfx_id, the position and the cell to checkpoint, the place
; CONTINUE restarts from. Pager 10h is not saved.
save_checkpoint:
	ld a,(pager_index)
	cp zone_tower_stairs
	ret z
	ld hl,checkpoint
	ld (hl),a
	inc hl
	ld a,(gfx_id)
	ld (hl),a
	inc hl
	ld a,(pos_y)
	ld (hl),a
	inc hl
	ld a,(pos_x)
	ld (hl),a
	inc hl
	ld de,(cell0)
	ld (hl),e
	inc hl
	ld (hl),d
	ld a,(pager_index)
	dec a
	ret nz
	ld a,(screen_id)
	and a
	jr z,save_checkpoint_1f
	dec a
	dec a
	ret nz
save_checkpoint_1f:
	ld a,095h
	ld (checkpoint+save.pos_y),a
	ret
; No theme of the outdoors, of 2F and B1 or of the tail. With no alert and not in a duct
; the song of the place starts.
themes_clear:
	xor a
	ld (theme_2f_b1_on),a
	ld (theme_outdoors_on),a
	ld (theme_tail_on),a
	ld a,(in_duct)
	and a
	ret nz
	ld a,(phase)
	and a
	ret nz
; The song of the place, if it is not the one that plays. The old one fades out, and the
; new one starts after B4h frames, or at once with theme_at_once. Not during the anthem.
area_song_enter:
	ld a,(anthem_run)
	and a
	ret nz
	call area_song_find
	push hl
	ld de,(area_song)
	call DCOMPR
	pop hl
	ld (area_song),hl
	ret z
	ld (song_due),hl
	ld a,(theme_at_once)
	and a
	ld a,0b4h
	jr z,area_song_enter_wait
	xor a
	ld (theme_at_once),a
	inc a
area_song_enter_wait:
	ld (song_wait),a
	jp snd_fade_music
; Pick the song of the place, then bank 09 at A000h.
area_song_enter_09:
	call area_song_enter
	jp after_123_a000_09
; The empty radar and its frame on the page that is not vram_page.
radar_blank_other:
	ld hl,vram_page
	push hl
	ld a,(hl)
	push af
	xor 001h
	ld (hl),a
	call radar_blank
	call radar_frame_draw
	pop af
	pop hl
	ld (hl),a
	ret
; The current screen into cell_map, on the map or in a room. Returns through banks 1-3.
screen_map_pick_123:
	ld a,(screen_id)
	ld b,a
	ld a,(gfx_id)
	and a
	jr nz,screen_map_room_123
	call load_map
	jp page_123
screen_map_room_123:
	call room_screen_expand
	jp page_123
; Makes the radar pictures of the zone's screens, 29h bytes each, from 8000h in RAM. The
; tower floors, 0Bh to 10h, are made together.
radar_pictures_load:
	ld de,08000h
	ld hl,pager_index
	ld a,(hl)
	sub 00bh
	cp 006h
	jr nc,radar_pictures_zone
	ld c,(hl)
	ld (hl),00bh
	ld b,006h
radar_pictures_floor:
	push hl
	push bc
	call radar_pictures_zone
	pop bc
	pop hl
	inc (hl)
	djnz radar_pictures_floor
	ld (hl),c
	ret
; The pictures of every screen of the zone in pager_index.
radar_pictures_zone:
	ld a,(pager_index)
	ld hl,screen_counts
	call add_hl_a
	ld b,(hl)
	ld c,000h
radar_pictures_screen:
	push bc
	push de
	push bc
	ld b,c
	call load_map
	call page_123
	pop bc
	ld a,c
	ld (screen_id),a
	call both_idx
	call radar_picture_make
	ld a,(ram_slot)
	ld h,080h
	call 00024h
	di
	pop de
	ld hl,unpack_buf
	ld bc,00029h
	ldir
	ld a,(boot_slots)
	call 0013bh
	ei
	pop bc
	inc c
	djnz radar_pictures_screen
	ret
; One screen count per pager_index, pagers 0 through 13h.
screen_counts:
	defb 00dh, 017h, 009h, 015h, 018h, 009h, 024h, 015h, 010h, 005h
	defb 019h, 009h, 009h, 007h, 006h, 005h, 004h, 006h, 014h, 006h
; Pack the 24 by 24 walk map at DD00h into the 18 by 18 radar picture at E900h.
; A cell below 81h uses lim0. Any other cell uses lim1. The bit is set when
; the cell is at or above that limit, the same test as map_blocked, so a
; set bit is a wall. 24 cells a row, 3 bytes.
; Each 4 rows become 3. The kept rows are copied. The middle pair is AND'd,
; so a one-cell horizontal wall on a merged row drops out. 6 groups cover
; the map. The loop runs 24 times; blit_room keeps the first 29h bytes.
; Each of those bytes then loses two bits. radar_picture_masks tests 80, 60, 10, 08,
; 06, and 01, so each 4 cells become 3 pixels: the cell, the OR of the next
; two, and the last cell. A wall in either of the middle pair shows.
; The first 37h bytes at E980h are packed back into E900h. 54 bytes times
; 6 bits is the 18 by 18 picture. radar_pictures_load and radar_pictures_room copy 29h.
radar_picture_make:
	exx
	ld hl,unpack_buf
	ld de,(lim0)
	exx
	ld de,cell_map
	xor a
	ld (pack_bits),a
	ld b,018h
radar_picture_line:
	ld c,018h
radar_picture_cell:
	ld a,(de)
	exx
	cp 081h
	ld c,e
	jr c,radar_picture_wall
	ld c,d
radar_picture_wall:
	cp c
	ccf
	call radar_picture_put
	exx
	inc de
	dec c
	jr nz,radar_picture_cell
	djnz radar_picture_line
	ld hl,unpack_buf
	ld de,radar_fold
	ld b,018h
radar_picture_fold:
	push bc
	ldi
	ldi
	ldi
	ld a,003h
radar_picture_fold_and:
	ex af,af'
	ld b,h
	ld a,l
	add a,003h
	ld c,a
	ld a,(bc)
	and (hl)
	ld (de),a
	inc hl
	inc de
	ex af,af'
	dec a
	jr nz,radar_picture_fold_and
	inc hl
	inc hl
	inc hl
	ldi
	ldi
	ldi
	pop bc
	djnz radar_picture_fold
	exx
	ld hl,unpack_buf
	ld de,radar_fold
	exx
	xor a
	ld (pack_bits),a
	ld b,037h
radar_picture_byte:
	ld a,006h
radar_picture_pixel:
	dec a
	push af
	exx
	ld bc,radar_picture_masks
	add a,c
	ld c,a
	jr nc,radar_picture_pixel_go
	inc b
radar_picture_pixel_go:
	ld a,(bc)
	call radar_picture_bit
	exx
	pop af
	jr nz,radar_picture_pixel
	exx
	inc de
	exx
	djnz radar_picture_byte
	ret
; Masks for the repack. The caller indexes from the last byte back to the first.
radar_picture_masks:
	defb 001h, 006h, 008h, 010h, 060h, 080h
; Pack a set bit when A masked with (HL) is nonzero.
radar_picture_bit:
	ex de,hl
	and (hl)
	ex de,hl
	jr z,radar_picture_put
	scf
; Pack the carry into the byte at HL. pack_bits counts the bits.
; Eight bits advance HL.
radar_picture_put:
	rl (hl)
	push hl
	ld hl,pack_bits
	inc (hl)
	ld a,(hl)
	cp 008h
	jr c,radar_picture_put_end
	ld (hl),000h
	pop hl
	inc hl
	ret
radar_picture_put_end:
	pop hl
	ret
; The radar pictures of the room's screens, from 8C00h in RAM.
radar_pictures_room:
	call room_screen_count
	ld c,000h
	ld de,08c00h
radar_pictures_room_screen:
	push bc
	push de
	push bc
	ld b,c
	ld a,c
	ld (screen_id),a
	push bc
	call room_tile_sets
	pop bc
	ld (idx0),hl
	call room_screen_expand
	call page_123
	pop bc
	call both_idx
	call radar_picture_make
	ld a,(ram_slot)
	ld h,080h
	call ENASLT
	pop de
	ld hl,unpack_buf
	ld bc,00029h
	ldir
	ld a,(boot_slots)
	call WSLREG
	pop bc
	inc c
	djnz radar_pictures_room_screen
	ret
; B = how many screens the room has. A room that is not in the list has 1.
room_screen_count:
	ld a,(gfx_id)
	ld b,001h
	ld hl,room_screen_counts
room_screen_count_test:
	ld c,(hl)
	inc c
	ret z
	cp (hl)
	inc hl
	jr z,room_screen_count_found
	inc hl
	jr room_screen_count_test
room_screen_count_found:
	ld b,(hl)
	ret
; The room (gfx_id) and its number of screens. FFh ends the list.
room_screen_counts:
	defb 004h, 003h
	defb 006h, 002h
	defb 018h, 002h
	defb 026h, 003h
	defb 029h, 006h
	defb 02ah, 002h
	defb 02dh, 002h
	defb 031h, 004h
	defb 038h, 002h
	defb 039h, 002h
	defb 0ffh
; 8x8 transparent copy from the tile sheet on page 3 onto vram_page.
; A is the tile: bits 0-4 the column, bits 5-7 the row, both times 8.
; DE is the destination, D the X and E the Y. F8h takes the tile from the
; next stream byte, adds 40h to the source Y, and returns C = 40h.
; HL is that stream and is left past the bytes just consumed.
tile_blit:
	inc hl
	ld c,000h
	cp 0f8h
	jr nz,tile_blit_go
	ld a,(hl)
	ld c,040h
	inc hl
tile_blit_go:
	push hl
	push de
	push bc
	call tile_pos
	ld bc,00808h
	ld a,(vram_page)
	and a
	ld a,0c8h
	jr z,tile_blit_copy
	ld a,0d8h
tile_blit_copy:
	call lmmm
	pop bc
	pop de
	pop hl
	ret
; put_sprite with the next pattern (C + 4).
put_sprite_next:
	ld a,c
	add a,004h
	ld c,a
; 5D41h. Store E (Y), D (X), and C (pattern) at HL. HL returns at +4.
put_sprite:
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	ld (hl),c
	inc l
	inc l
	ret
; Bank 06 at A000h and bank 0C at 6000h.
page_06_0c:
	call page_a000_06
	jp page_6000_0c
; Page pair 04 and bank 0C at 6000h, call bank_0c.naval_mines_load, and return through pair 04.
naval_mines_load_far:
	call page_pair_04_0c
	call bank_0c.naval_mines_load
	call after_123_pair_04
; Zero 16h bytes at actor_flags, call bank_04_05.actors_colors_all, and return through banks 1-3.
clear_actor_flags:
	ld hl,actor_flags
	ld bc,00015h
	call fill_byte
	call bank_04_05.actors_colors_all
	jr back_123
; Page bank 0C at 6000h, call bank_0c.bosses_save_state, and return through banks 1-3.
bosses_save_state_far:
	call page_6000_0c
	call bank_0c.bosses_save_state
	jr back_123
; Saves the state of the bosses and opens the save menu. Returns through banks 1-3.
save_menu_open_far:
	call page_06_0c
	call bank_0c.bosses_save_state
	call bank_0c.save_menu_open
	call menu_colors
	jr back_123
; Page banks 06 and 0C, call bank_0c.save_menu_step, and return through banks 1-3.
save_menu_step_far:
	call page_06_0c
	call bank_0c.save_menu_step
back_123:
	jp page_123
; Page banks 06 and 0C, call bank_0c.checkpoint_pack, and return through banks 1-3.
checkpoint_pack_far:
	call page_06_0c
	call bank_0c.checkpoint_pack
	jr back_123
; Page banks 06 and 0C, call bank_0c.checkpoint_restore, and return through banks 1-3.
checkpoint_restore_far:
	call page_06_0c
	call bank_0c.checkpoint_restore
	jr back_123
; Page bank 07 at A000h, call bank_07.redraw_car, and return through banks 1-3.
redraw_car_far:
	call page_a000_07
	call bank_07.redraw_car
	jr back_123
; Page pair 04, bank 38 at A000h, and bank 0C at 6000h. Call bank_0c.bosses_load.
; Returns through banks 1-3.
bosses_load_far:
	call page_pair_04
	call page_a000_38
	call page_6000_0c
	call bank_0c.bosses_load
	jr back_123
; Page bank 04 at 8000h, bank 0C at 6000h, and bank 38 at A000h.
; Call bank_0c.actors_draw and return through banks 1-3.
actors_draw_far:
	call page_pair_04_0c
	call bank_0c.actors_draw
	jr back_123
; Page bank 04 at 8000h, bank 0C at 6000h, and bank 38 at A000h.
; Call bank_0c.load_spawns and return through banks 1-3.
load_spawns_far:
	call page_pair_04_0c
	call bank_0c.load_spawns
	jr back_123
; Page bank 04 at 8000h, bank 0C at 6000h, and bank 38 at A000h.
; Call bank_0c.truck_guards_load and return through banks 1-3.
truck_guards_load_far:
	call page_pair_04_0c
	call bank_0c.truck_guards_load
	jr back_123
; Page banks 1-3, then bank 0C at 6000h. Call bank_0c.snake_put and return through banks 1-3.
snake_put_far:
	call after_123_6000_0c
	call bank_0c.snake_put
	jr back_123
; Page banks 1-3, then bank 0C at 6000h. Call bank_0c.snake_shape and return through banks 1-3.
snake_shape_far:
	call after_123_6000_0c
	call bank_0c.snake_shape
	jr back_123
; Page banks 1-3, then bank 0C at 6000h. Call bank_0c.snake_shape, wait for the VDP,
; call bank_0c.snake_put, and return through pair 04.
snake_shape_put:
	call after_123_6000_0c
	call bank_0c.snake_shape
	call vdp_wait
	call bank_0c.snake_put
	jp after_123_pair_04
; Rebuild the screen with banks 1-3 mapped, then return through bank 0C at 6000h.
redraw_0c:
	call page_123
	call redraw
	jp page_6000_0c
; Rebuild the screen with banks 1-3 mapped, then return through pair 04
; and bank 08 at A000h.
redraw_04_08:
	call page_123
	call redraw
	jp page_04_08
; Rebuild the screen with banks 1-3 mapped, then return through pair 04.
redraw_04:
	call page_123
	call redraw
	jp after_123_pair_04
; Draws the whole screen again, as when a menu or the radio closes, with the display
; off. Prison B3 after b3_arrival and the forest while Snake is lost in it have their
; own ways.
redraw:
	ld hl,(idx0)
	push hl
	call redraw_all
	pop hl
	ld (idx0),hl
	ret
redraw_all:
	call screen_off
	call clear_sprites
	call clear_sat
	call save_map
	call screen_map_pick_123
	ld a,(b3_arrival)
	and a
	jr nz,redraw_b3
	call map_colors_set
	ld a,(forest_lost)
	and a
	jp nz,redraw_forest
	call redraw_map
	call map_things_draw
	ld a,(in_car)
	and a
	jr nz,redraw_rest
	ld a,(in_truck)
	and a
	jr nz,redraw_rest
	call page_pair_04
	call page_a000_0e
	call bank_0e.camera_blit                    ; camera_blit
	call after_123_a000_0a
	call bank_0a.roadblock_show
	call bank_0a.laser_fence_save
	call bank_0a.collapse_restore
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call page_04_08
	call bank_08.dark_room_other_page
	call bank_08.sleepers_draw_4f
	call page_123
	call stair_sign_draw_far
	call pair_tiles
	pop af
	pop hl
	ld (hl),a
redraw_rest:
	call mines_show
	ld a,(in_car)
	or a
	call z,reload_map
	ld a,(equipped_item)
	dec a                         ; cigarettes
	call z,beam_draw_far
	call draw_pins
	call page_a000_0b
	call bank_0b.plastics_appear
	call page_123
	jr redraw_on
redraw_b3:
	call page_a000_0a
	call bank_0a.split_scroll_apply
	call page_123
	ld hl,(bank_8000)
	push hl
	call page_pair_04
	ld hl,vram_page
	ld a,(hl)
	push af
	push hl
	xor 001h
	ld (hl),a
	call bank_04_05.metal_gear_walls_far
	pop hl
	pop af
	ld (hl),a
	call bank_04_05.metal_gear_draw
	pop hl
	ld a,l
	call page_pair_in_a
	call reload_map
redraw_on:
	call vdp_wait
	jp screen_on
redraw_forest:
	call page_gfx18
	ld de,bank_18_19_1a.tileset_forest_desert
	ld hl,bank_18_19_1a.screen_forest_lost
	ld (tile_ptr),de
	call cell_map_expand
	call draw_map_page
	call page_123
	jr redraw_on
; Shows the mines when the mine detector is worn, and otherwise puts the floor back over
; them. Not on prison B3, in room 29h or in the forest while lost.
mines_show:
	ld a,(pager_index)
	cp zone_prison_b3
	ret z
	ld a,(gfx_id)
	cp 029h
	ret z
	ld a,(forest_lost)
	and a
	ret nz
	ld a,(equipped_item)
	cp equip_detector
	jp nz,clear_mines_far
	jp draw_mines_far
; in_car takes redraw_car_far. in_truck jumps to truck_inside_draw_other.
; Otherwise the map is drawn on vram_page.
redraw_map:
	ld a,(in_car)
	and a
	jp nz,redraw_car_far
	ld a,(in_truck)
	and a
	jp nz,truck_inside_draw_other
	jp draw_map_page
; Page bank 0C at 6000h, call bank_0c.load_mines, and return through bank 0F at A000h.
load_mines_0f:
	call page_6000_0c
	call bank_0c.load_mines
back_0f:
	jp after_123_a000_0f
; Page bank 04 at 8000h, bank 0C at 6000h, and bank 38 at A000h.
; Call bank_0c.load_room_spawns and return through bank 0F at A000h.
load_room_spawns_0f:
	call page_pair_04_0c
	call bank_0c.load_room_spawns
	jr back_0f
; Page bank 04 at 8000h, bank 0C at 6000h, and bank 38 at A000h.
; Call bank_0c.sauna_man_tick and return through pair 04.
sauna_man_tick_04:
	call page_pair_04_0c
	call bank_0c.sauna_man_tick
	jp after_123_pair_04
; Page banks 1-3 and enter redraw_map. redraw_map jumps away,
; so the return through bank 09 is not reached.
redraw_map_09:
	call page_123
	call redraw_map
	jr back_09
; Rebuild the screen and return through bank 09 at A000h.
redraw_09:
	call page_123
	call redraw
	jr back_09
; Page banks 1-3, then bank 0C at 6000h. Call bank_0c.snake_put and return through bank 09.
snake_put_09:
	call after_123_6000_0c
	call bank_0c.snake_put
back_09:
	jp after_123_a000_09
; Page banks 1-3, then bank 0C at 6000h. Call bank_0c.snake_shape and return through bank 09.
snake_shape_09:
	call after_123_6000_0c
	call bank_0c.snake_shape
	jr back_09
; 5F3Ch. Song 08h. The radar sweep plays it when the column restarts
; and radar_count is still at least 2. The opening did that on Campbell's
; white-dot line. The later pass, during Snake's range question, loses
; to bgm_briefing: this song's priority is 50h and that track holds the
; channels at E0h.
sfx_radar:
	ld a,008h
sound_play_a:
	jp sound_play_ram
; A is FAh. Jump to the same RAM routine.
snd_pause:
	ld a,0fah
	jr sound_play_a
; A is FBh.
snd_resume:
	ld a,0fbh
	jr sound_play_a
; Song 11h. A menu cursor moved. cursor_input plays it for the
; equipment and weapon menus, the item-7 toggle plays it, and the
; save menu plays it when the side, row, or slot marker moves.
sfx_cursor:
	ld a,011h
	jr sound_play_a
; Song 3Fh. A disk or SRAM error, and a wrong password. The ending uses it too, as the
; MSX screen comes on.
sfx_error:
	ld a,03fh
	jr sound_play_a
; Step the frame column, then return through bank 09 at A000h.
radar_sweep_09:
	call radar_sweep_far
	jp page_a000_09
; Page bank 0C at 6000h, call radar_pass (bank_0c.radar_pass), and return through banks 1-3.
radar_pass_far:
	call page_6000_0c
	call bank_0c.radar_pass
	jr back_123_b
; The radar's sweep (bank_0c.sweep_step). Returns through banks 1-3.
radar_sweep_far:
	call page_6000_0c
	call bank_0c.sweep_step
back_123_b:
	jp page_123
; Page bank 0C at 6000h, call stage_mines (bank_0c.stage_mines), and return through banks 1-3.
stage_mines_far:
	call page_6000_0c
	call bank_0c.stage_mines
	jr back_123_b
; Page bank 0C at 6000h, call clear_mines (bank_0c.clear_mines), and return through banks 1-3.
clear_mines_far:
	call page_6000_0c
	call bank_0c.clear_mines
	jr back_123_b
; Page bank 0C at 6000h, call draw_mines (bank_0c.draw_mines), and return through banks 1-3.
draw_mines_far:
	call page_6000_0c
	call bank_0c.draw_mines
	jr back_123_b
; Page bank 0C at 6000h, call erase_mine (bank_0c.erase_mine), and return through banks 1-3.
erase_mine_far:
	call page_6000_0c
	call bank_0c.erase_mine
	jr back_123_b
; Page bank 0C at 6000h, call bank_0c.draw_mine, which draws the one mine, and return
; through banks 1-3.
draw_mine_far:
	call page_6000_0c
	call bank_0c.draw_mine
	jr back_123_b
; Page bank 0C at 6000h, call radar_rooms (bank_0c.radar_rooms), and return through banks 1-3.
radar_rooms_far:
	call page_6000_0c
	call bank_0c.radar_rooms
	jr back_123_b
; The empty radar, 38h by 38h of color 0Eh, on the page that is not vram_page
; (bank_0c.fill_radar).
radar_blank:
	call page_6000_0c
	call bank_0c.fill_radar
	jr back_123_b
; The figures on the radar, on both pages (bank_0c.radar_figures).
radar_figures_both:
	call page_a000_38
	call page_6000_0c
	xor a
	ld (page_span),a
	call bank_0c.radar_figures
	jr back_123_b
; The figures on the radar, on the page that is not vram_page.
radar_figures_other:
	call page_a000_38
	call page_6000_0c
	ld a,001h
	ld (page_span),a
	call bank_0c.radar_figures
	jr back_123_b
; The people painted into the map on Zanzibar 1F (bank_0c.figures_draw_1f). Returns
; through banks 1-3.
figures_draw_1f_far:
	call page_6000_0c
	call page_a000_38
	call bank_0c.figures_draw_1f
	jr back_123_b
; The people painted into the map, on Zanzibar 1F and 4F (bank_0c.figures_draw). Returns
; through banks 1-3.
figures_draw_far:
	call page_6000_0c
	call page_a000_38
	call bank_0c.figures_draw
	jr back_123_b
; Nothing calls this.
draw_mine_04:
	call draw_mine_far
	jr back_04
; Nothing calls this.
erase_mine_04:
	call erase_mine_far
back_04:
	jp page_pair_04
; erase_mine, then bank 07 at A000h.
erase_mine_07:
	call erase_mine_far
back_07:
	jp page_a000_07
; The empty radar, then bank 07 at A000h. Nothing calls this.
radar_blank_07:
	call radar_blank
	jr back_07
; The empty radar, then bank 08 at A000h.
radar_blank_08:
	call radar_blank
	jp page_a000_08
; Read the page-1 slot and enable it in page 2. slot_page2 calls ENASLT.
enable_page2:
	call RSLREG                     ; primary slot register
	rrca                            ; page 1 slot is bits 2-3
	rrca
	and 003h
	ld c,a
	ld b,000h
	ld hl,EXPTBL                    ; expanded-slot flag for that primary
	add hl,bc
	ld a,(hl)                       ; slot_page2 enables page 2 and returns
