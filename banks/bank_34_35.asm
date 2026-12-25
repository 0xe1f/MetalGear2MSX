; Banks 34h and 35h at 8000h and A000h. page_pair_34 maps them; page_a000_35 maps bank 35h alone for the glyph lists credit_job_put and credit_name_put draw.
; Bank 34h starts with the color-set table of the tile lists draw_list draws (intro_pictures_load, intro_letters_load, start_letters_load, word_letters_load, ending_letters_load), then the cell-grid records cell_recs_draw draws from 8336h.
; The tile data runs on through bank 35h to BBC9h. Bank 35h ends with the VRAM stream intro_pictures_load unpacks to F800h and the glyph lists credit_job_put and credit_name_put draw (bank 0Dh picks them through credit_jobs and credit_names).

; 8000h. Color-set table, 53 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_letters:
	defw tile_colors_letters_00
	defw tile_colors_letters_01
	defw tile_colors_letters_02
	defw tile_colors_letters_03
	defw tile_colors_letters_04
	defw tile_colors_letters_05
	defw tile_colors_letters_06
	defw tile_colors_letters_07
	defw tile_colors_letters_08
	defw tile_colors_letters_09
	defw tile_colors_letters_0a
	defw tile_colors_letters_0b
	defw tile_colors_letters_0c
	defw tile_colors_letters_0d
	defw tile_colors_letters_0e
	defw tile_colors_letters_0f
	defw tile_colors_letters_10
	defw tile_colors_letters_11
	defw tile_colors_letters_12
	defw tile_colors_letters_13
	defw tile_colors_letters_14
	defw tile_colors_letters_15
	defw tile_colors_letters_16
	defw tile_colors_letters_17
	defw tile_colors_letters_18
	defw tile_colors_letters_19
	defw tile_colors_letters_1a
	defw tile_colors_letters_1b
	defw tile_colors_letters_1c
	defw tile_colors_letters_1d
	defw tile_colors_letters_1e
	defw tile_colors_letters_1f
	defw tile_colors_letters_20
	defw tile_colors_letters_21
	defw tile_colors_letters_22
	defw tile_colors_letters_23
	defw tile_colors_letters_24
	defw tile_colors_letters_25
	defw tile_colors_letters_26
	defw tile_colors_letters_27
	defw tile_colors_letters_28
	defw tile_colors_letters_29
	defw tile_colors_letters_2a
	defw tile_colors_letters_2b
	defw tile_colors_letters_2c
	defw tile_colors_letters_2d
	defw tile_colors_letters_2e
	defw tile_colors_letters_2f
	defw tile_colors_letters_30
	defw tile_colors_letters_31
	defw tile_colors_letters_32
	defw tile_colors_letters_33
	defw tile_colors_letters_34
; 806Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_00:
	defb 001h,025h
; 806Ch. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_01:
	defb 002h,034h
; 806Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_02:
	defb 002h,035h
; 8070h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_03:
	defb 006h,013h
; 8072h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_04:
	defb 002h,056h
; 8074h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_05:
	defb 002h,045h
; 8076h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_06:
	defb 002h,056h
; 8078h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_07:
	defb 003h,045h
; 807Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_08:
	defb 006h,0ach
; 807Ch. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_09:
	defb 001h,0bch
; 807Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_0a:
	defb 001h,03ah
; 8080h. 1 byte of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_0b:
	defb 00ah
; 8081h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_0c:
	defb 009h,0adh
; 8083h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_0d:
	defb 009h,0ach
; 8085h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_0e:
	defb 005h,07fh
; 8087h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_0f:
	defb 001h,034h
; 8089h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_10:
	defb 001h,026h
; 808Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_11:
	defb 001h,023h,045h,068h
; 808Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_12:
	defb 001h,024h,036h,07fh
; 8093h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_13:
	defb 002h,036h,07bh,0cfh
; 8097h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_14:
	defb 012h,06fh,008h,0cdh
; 809Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_15:
	defb 001h,024h,068h,0dfh
; 809Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_16:
	defb 015h,06fh,027h,0adh
; 80A3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_17:
	defb 024h,067h,08ch,0dfh
; 80A7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_18:
	defb 068h,0dfh,012h,045h
; 80ABh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_19:
	defb 015h,06dh,083h,0cfh
; 80AFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_1a:
	defb 001h,06fh,048h,0cdh
; 80B3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_1b:
	defb 007h,0dfh,046h,08ah
; 80B7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_1c:
	defb 046h,078h,0ach,0dfh
; 80BBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_1d:
	defb 016h,08fh,02bh,0cdh
; 80BFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_1e:
	defb 07ah,0efh,008h,0cdh
; 80C3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_1f:
	defb 008h,0efh,04ah,0cdh
; 80C7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_20:
	defb 00dh,0efh,047h,0bch
; 80CBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_21:
	defb 0ach,0efh,007h,0bdh
; 80CFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_22:
	defb 08ch,0efh,004h,07dh
; 80D3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_23:
	defb 08dh,0efh,004h,07ah
; 80D7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_24:
	defb 001h,0abh,03ch,0deh
; 80DBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_25:
	defb 004h,09ch,07ah,0dfh
; 80DFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_26:
	defb 001h,023h,045h,06fh
; 80E3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_27:
	defb 001h,056h,08dh,0efh
; 80E7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_28:
	defb 002h,06fh,01ah,0cdh
; 80EBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_29:
	defb 056h,0dfh,018h,0ceh
; 80EFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_2a:
	defb 008h,0deh,014h,0afh
; 80F3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_2b:
	defb 008h,0abh,0cdh,0efh
; 80F7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_2c:
	defb 001h,02ch,06ah,0bfh
; 80FBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_2d:
	defb 056h,0cfh,024h,08dh
; 80FFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_2e:
	defb 004h,08ah,0bch,0dfh
; 8103h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_2f:
	defb 002h,046h,08ch,0dfh
; 8107h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_30:
	defb 068h,0efh,014h,05dh
; 810Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_31:
	defb 005h,06fh,014h,08eh
; 810Fh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_32:
	defb 002h,013h
; 8111h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_33:
	defb 001h,036h
; 8113h. 1 byte of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_letters_34:
	defb 097h
; 8114h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_letters:
	defb 03fh,01bh,001h			; 63 tiles, 1 bitplane, cell 0/1
	defw tiles_letters_01
	defb 005h,01bh,040h			; 5 tiles, 1 bitplane, cell 2/0
	defw tiles_letters_40
	defb 0ffh
; 811Fh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_letters_green:
	defb 03fh,00eh,001h			; 63 tiles, 1 bitplane, cell 0/1
	defw tiles_letters_01
	defb 005h,00eh,040h			; 5 tiles, 1 bitplane, cell 2/0
	defw tiles_letters_40
	defb 0ffh
; 812Ah. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_start_letters:
	defb 03fh,034h,001h			; 63 tiles, 1 bitplane, cell 0/1
	defw tiles_letters_01
	defb 005h,034h,040h			; 5 tiles, 1 bitplane, cell 2/0
	defw tiles_letters_40
	defb 0ffh
; 8135h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_intro_2:
	defb 001h,000h,001h			; 1 tiles, 1 bitplane, cell 0/1
	defw tiles_intro_2_01
	defb 007h,001h,002h			; 7 tiles, 1 bitplane, cell 0/2
	defw tiles_intro_2_02
	defb 005h,003h,009h			; 5 tiles, 1 bitplane, cell 0/9
	defw tiles_intro_2_09
	defb 042h,027h,00eh			; 2 tiles, 2 bitplanes, cell 0/14
	defw tiles_intro_2_0e
	defb 053h,032h,010h			; 19 tiles, 2 bitplanes, cell 0/16
	defw tiles_intro_2_10
	defb 043h,000h,023h			; 3 tiles, 2 bitplanes, cell 1/3
	defw tiles_intro_2_23
	defb 042h,001h,026h			; 2 tiles, 2 bitplanes, cell 1/6
	defw tiles_intro_2_26
	defb 043h,002h,028h			; 3 tiles, 2 bitplanes, cell 1/8
	defw tiles_intro_2_28
	defb 041h,033h,02bh			; 1 tiles, 2 bitplanes, cell 1/11
	defw tiles_intro_2_2b
	defb 041h,004h,02ch			; 1 tiles, 2 bitplanes, cell 1/12
	defw tiles_intro_2_2c
	defb 043h,004h,02dh			; 3 tiles, 2 bitplanes, cell 1/13
	defw tiles_intro_2_2d
	defb 043h,005h,030h			; 3 tiles, 2 bitplanes, cell 1/16
	defw tiles_intro_2_30
	defb 041h,006h,033h			; 1 tiles, 2 bitplanes, cell 1/19
	defw tiles_intro_2_33
	defb 041h,007h,034h			; 1 tiles, 2 bitplanes, cell 1/20
	defw tiles_intro_2_34
	defb 041h,013h,035h			; 1 tiles, 2 bitplanes, cell 1/21
	defw tiles_intro_2_35
	defb 043h,012h,036h			; 3 tiles, 2 bitplanes, cell 1/22
	defw tiles_intro_2_36
	defb 0b7h,011h,039h			; 55 tiles, 3 bitplanes, cell 1/25
	defw tiles_intro_2_39
	defb 0bfh,011h,070h			; 63 tiles, 3 bitplanes, cell 3/16
	defw tiles_intro_2_70
	defb 0b1h,011h,0afh			; 49 tiles, 3 bitplanes, cell 5/15
	defw tiles_intro_2_af
	defb 0ffh
; 8195h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_intro_3:
	defb 001h,001h,001h			; 1 tiles, 1 bitplane, cell 0/1
	defw tiles_intro_3_01
	defb 001h,003h,002h			; 1 tiles, 1 bitplane, cell 0/2
	defw tiles_intro_3_02
	defb 041h,012h,003h			; 1 tiles, 2 bitplanes, cell 0/3
	defw tiles_intro_3_03
	defb 041h,008h,004h			; 1 tiles, 2 bitplanes, cell 0/4
	defw tiles_intro_3_04
	defb 041h,01eh,005h			; 1 tiles, 2 bitplanes, cell 0/5
	defw tiles_intro_3_05
	defb 043h,021h,006h			; 3 tiles, 2 bitplanes, cell 0/6
	defw tiles_intro_3_06
	defb 085h,012h,009h			; 5 tiles, 3 bitplanes, cell 0/9
	defw tiles_intro_3_09
	defb 081h,013h,00eh			; 1 tiles, 3 bitplanes, cell 0/14
	defw tiles_intro_3_0e
	defb 088h,014h,00fh			; 8 tiles, 3 bitplanes, cell 0/15
	defw tiles_intro_3_0f
	defb 081h,015h,017h			; 1 tiles, 3 bitplanes, cell 0/23
	defw tiles_intro_3_17
	defb 081h,016h,018h			; 1 tiles, 3 bitplanes, cell 0/24
	defw tiles_intro_3_18
	defb 082h,017h,019h			; 2 tiles, 3 bitplanes, cell 0/25
	defw tiles_intro_3_19
	defb 081h,018h,01bh			; 1 tiles, 3 bitplanes, cell 0/27
	defw tiles_intro_3_1b
	defb 081h,019h,01ch			; 1 tiles, 3 bitplanes, cell 0/28
	defw tiles_intro_3_1c
	defb 081h,012h,01dh			; 1 tiles, 3 bitplanes, cell 0/29
	defw tiles_intro_3_1d
	defb 082h,01ah,01eh			; 2 tiles, 3 bitplanes, cell 0/30
	defw tiles_intro_3_1e
	defb 084h,01bh,020h			; 4 tiles, 3 bitplanes, cell 1/0
	defw tiles_intro_3_20
	defb 081h,01ch,024h			; 1 tiles, 3 bitplanes, cell 1/4
	defw tiles_intro_3_24
	defb 081h,01dh,025h			; 1 tiles, 3 bitplanes, cell 1/5
	defw tiles_intro_3_25
	defb 08fh,01eh,026h			; 15 tiles, 3 bitplanes, cell 1/6
	defw tiles_intro_3_26
	defb 086h,01fh,035h			; 6 tiles, 3 bitplanes, cell 1/21
	defw tiles_intro_3_35
	defb 085h,020h,03bh			; 5 tiles, 3 bitplanes, cell 1/27
	defw tiles_intro_3_3b
	defb 085h,021h,040h			; 5 tiles, 3 bitplanes, cell 2/0
	defw tiles_intro_3_40
	defb 001h,01bh,045h			; 1 tiles, 1 bitplane, cell 2/5
	defw tiles_intro_3_45
	defb 041h,01bh,046h			; 1 tiles, 2 bitplanes, cell 2/6
	defw tiles_intro_3_46
	defb 042h,02ah,047h			; 2 tiles, 2 bitplanes, cell 2/7
	defw tiles_intro_3_47
	defb 042h,01fh,049h			; 2 tiles, 2 bitplanes, cell 2/9
	defw tiles_intro_3_49
	defb 0bch,022h,04bh			; 60 tiles, 3 bitplanes, cell 2/11
	defw tiles_intro_3_4b
	defb 086h,023h,087h			; 6 tiles, 3 bitplanes, cell 4/7
	defw tiles_intro_3_87
	defb 001h,008h,08dh			; 1 tiles, 1 bitplane, cell 4/13
	defw tiles_intro_3_8d
	defb 04ch,014h,08eh			; 12 tiles, 2 bitplanes, cell 4/14
	defw tiles_intro_3_8e
	defb 041h,01ah,099h			; 1 tiles, 2 bitplanes, cell 4/25
	defw tiles_intro_3_99
	defb 041h,028h,09ah			; 1 tiles, 2 bitplanes, cell 4/26
	defw tiles_intro_3_9a
	defb 043h,01ah,09bh			; 3 tiles, 2 bitplanes, cell 4/27
	defw tiles_intro_3_9b
	defb 048h,023h,09eh			; 8 tiles, 2 bitplanes, cell 4/30
	defw tiles_intro_3_9e
	defb 042h,01dh,0a6h			; 2 tiles, 2 bitplanes, cell 5/6
	defw tiles_intro_3_a6
	defb 043h,016h,0a8h			; 3 tiles, 2 bitplanes, cell 5/8
	defw tiles_intro_3_a8
	defb 041h,019h,0abh			; 1 tiles, 2 bitplanes, cell 5/11
	defw tiles_intro_3_ab
	defb 041h,02dh,0ach			; 1 tiles, 2 bitplanes, cell 5/12
	defw tiles_intro_3_ac
	defb 042h,010h,0adh			; 2 tiles, 2 bitplanes, cell 5/13
	defw tiles_intro_3_ad
	defb 043h,031h,0afh			; 3 tiles, 2 bitplanes, cell 5/15
	defw tiles_intro_3_af
	defb 043h,01fh,0b2h			; 3 tiles, 2 bitplanes, cell 5/18
	defw tiles_intro_3_b2
	defb 041h,020h,0b5h			; 1 tiles, 2 bitplanes, cell 5/21
	defw tiles_intro_3_b5
	defb 041h,018h,0b6h			; 1 tiles, 2 bitplanes, cell 5/22
	defw tiles_intro_3_b6
	defb 041h,029h,0b7h			; 1 tiles, 2 bitplanes, cell 5/23
	defw tiles_intro_3_b7
	defb 041h,030h,0b8h			; 1 tiles, 2 bitplanes, cell 5/24
	defw tiles_intro_3_b8
	defb 041h,022h,0b9h			; 1 tiles, 2 bitplanes, cell 5/25
	defw tiles_intro_3_b9
	defb 08ch,027h,0bah			; 12 tiles, 3 bitplanes, cell 5/26
	defw tiles_intro_3_ba
	defb 089h,028h,0c6h			; 9 tiles, 3 bitplanes, cell 6/6
	defw tiles_intro_3_c6
	defb 086h,029h,0cfh			; 6 tiles, 3 bitplanes, cell 6/15
	defw tiles_intro_3_cf
	defb 08eh,02ah,0d5h			; 14 tiles, 3 bitplanes, cell 6/21
	defw tiles_intro_3_d5
	defb 088h,02bh,0e3h			; 8 tiles, 3 bitplanes, cell 7/3
	defw tiles_intro_3_e3
	defb 083h,02ch,0ebh			; 3 tiles, 3 bitplanes, cell 7/11
	defw tiles_intro_3_eb
	defb 082h,02dh,0eeh			; 2 tiles, 3 bitplanes, cell 7/14
	defw tiles_intro_3_ee
	defb 082h,02eh,0f0h			; 2 tiles, 3 bitplanes, cell 7/16
	defw tiles_intro_3_f0
	defb 081h,02fh,0f2h			; 1 tiles, 3 bitplanes, cell 7/18
	defw tiles_intro_3_f2
	defb 082h,030h,0f3h			; 2 tiles, 3 bitplanes, cell 7/19
	defw tiles_intro_3_f3
	defb 081h,031h,0f5h			; 1 tiles, 3 bitplanes, cell 7/21
	defw tiles_intro_3_f5
	defb 0ffh
; 82B8h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_intro_1:
	defb 001h,00eh,045h			; 1 tiles, 1 bitplane, cell 2/5
	defw tiles_intro_1_45
	defb 00ch,01bh,046h			; 12 tiles, 1 bitplane, cell 2/6
	defw tiles_intro_1_46
	defb 044h,00eh,052h			; 4 tiles, 2 bitplanes, cell 2/18
	defw tiles_intro_1_52
	defb 002h,020h,056h			; 2 tiles, 1 bitplane, cell 2/22
	defw tiles_intro_1_56
	defb 002h,00ch,058h			; 2 tiles, 1 bitplane, cell 2/24
	defw tiles_intro_1_58
	defb 002h,00bh,05ah			; 2 tiles, 1 bitplane, cell 2/26
	defw tiles_intro_1_5a
	defb 003h,000h,05ch			; 3 tiles, 1 bitplane, cell 2/28
	defw tiles_intro_1_5c
	defb 043h,00ch,05fh			; 3 tiles, 2 bitplanes, cell 2/31
	defw tiles_intro_1_5f
	defb 042h,025h,062h			; 2 tiles, 2 bitplanes, cell 3/2
	defw tiles_intro_1_62
	defb 043h,00dh,064h			; 3 tiles, 2 bitplanes, cell 3/4
	defw tiles_intro_1_64
	defb 043h,02ch,067h			; 3 tiles, 2 bitplanes, cell 3/7
	defw tiles_intro_1_67
	defb 082h,025h,06ah			; 2 tiles, 3 bitplanes, cell 3/10
	defw tiles_intro_1_6a
	defb 00eh,000h,06ch			; 14 tiles, 1 bitplane, cell 3/12
	defw tiles_intro_1_6c
	defb 006h,007h,07ah			; 6 tiles, 1 bitplane, cell 3/26
	defw tiles_intro_1_7a
	defb 008h,01bh,080h			; 8 tiles, 1 bitplane, cell 4/0
	defw tiles_intro_1_80
	defb 044h,009h,088h			; 4 tiles, 2 bitplanes, cell 4/8
	defw tiles_intro_1_88
	defb 048h,00ah,08ch			; 8 tiles, 2 bitplanes, cell 4/12
	defw tiles_intro_1_8c
	defb 042h,024h,094h			; 2 tiles, 2 bitplanes, cell 4/20
	defw tiles_intro_1_94
	defb 087h,024h,096h			; 7 tiles, 3 bitplanes, cell 4/22
	defw tiles_intro_1_96
	defb 002h,007h,09dh			; 2 tiles, 1 bitplane, cell 4/29
	defw tiles_intro_1_9d
	defb 041h,00fh,09fh			; 1 tiles, 2 bitplanes, cell 4/31
	defw tiles_intro_1_9f
	defb 045h,001h,0a0h			; 5 tiles, 2 bitplanes, cell 5/0
	defw tiles_intro_1_a0
	defb 045h,011h,0a5h			; 5 tiles, 2 bitplanes, cell 5/5
	defw tiles_intro_1_a5
	defb 042h,033h,0aah			; 2 tiles, 2 bitplanes, cell 5/10
	defw tiles_intro_1_aa
	defb 0bbh,026h,0ach			; 59 tiles, 3 bitplanes, cell 5/12
	defw tiles_intro_1_ac
	defb 0ffh
; 8336h. Cell-grid records: Y, X, row count, column count, then the cell stream. FFh ends the list. cell_recs_draw draws them.
intro_cell_recs_1:
	defb 000h,0e0h,008h,004h			; Y 00h, X E0h, 8 rows by 4 columns
	defw intro_cells_1_00
	defb 048h,0e0h,00ah,004h			; Y 48h, X E0h, 10 rows by 4 columns
	defw intro_cells_1_01
	defb 070h,0c0h,005h,004h			; Y 70h, X C0h, 5 rows by 4 columns
	defw intro_cells_1_02
	defb 038h,080h,002h,007h			; Y 38h, X 80h, 2 rows by 7 columns
	defw intro_cells_1_03
	defb 060h,080h,001h,007h			; Y 60h, X 80h, 1 rows by 7 columns
	defw intro_cells_1_04
	defb 068h,080h,008h,006h			; Y 68h, X 80h, 8 rows by 6 columns
	defw intro_cells_1_05
	defb 038h,0b8h,006h,002h			; Y 38h, X B8h, 6 rows by 2 columns
	defw intro_cells_1_06
	defb 000h,080h,007h,00bh			; Y 00h, X 80h, 7 rows by 11 columns
	defw intro_cells_1_07
	defb 0ffh
; 8367h. Cell-grid records: Y, X, row count, column count, then the cell stream. FFh ends the list. cell_recs_draw draws them.
intro_cell_recs_2:
	defb 000h,000h,015h,010h			; Y 00h, X 00h, 21 rows by 16 columns
	defw intro_cells_2_00
	defb 068h,0e0h,001h,003h			; Y 68h, X E0h, 1 rows by 3 columns
	defw intro_cells_2_01
	defb 090h,0e0h,001h,003h			; Y 90h, X E0h, 1 rows by 3 columns
	defw intro_cells_2_01
	defb 090h,0c0h,001h,003h			; Y 90h, X C0h, 1 rows by 3 columns
	defw intro_cells_2_01
	defb 000h,0e0h,004h,003h			; Y 00h, X E0h, 4 rows by 3 columns
	defw intro_cells_2_04
	defb 020h,0e0h,004h,003h			; Y 20h, X E0h, 4 rows by 3 columns
	defw intro_cells_2_04
	defb 0ffh
; 838Ch. Cell-grid records: Y, X, row count, column count, then the cell stream. FFh ends the list. cell_recs_draw draws them.
intro_cell_recs_3:
	defb 0a8h,000h,008h,00ah			; Y A8h, X 00h, 8 rows by 10 columns
	defw intro_cells_3_00
	defb 0d0h,050h,004h,008h			; Y D0h, X 50h, 4 rows by 8 columns
	defw intro_cells_3_01
	defb 098h,0c0h,001h,008h			; Y 98h, X C0h, 1 rows by 8 columns
	defw intro_cells_3_02
	defb 0a0h,0c8h,004h,006h			; Y A0h, X C8h, 4 rows by 6 columns
	defw intro_cells_3_03
	defb 0c0h,098h,002h,005h			; Y C0h, X 98h, 2 rows by 5 columns
	defw intro_cells_3_04
	defb 0e8h,030h,003h,001h			; Y E8h, X 30h, 3 rows by 1 columns
	defw intro_cells_3_05
	defb 0f0h,058h,002h,007h			; Y F0h, X 58h, 2 rows by 7 columns
	defw intro_cells_3_06
	defb 0a8h,050h,005h,009h			; Y A8h, X 50h, 5 rows by 9 columns
	defw intro_cells_3_07
	defb 0e8h,000h,003h,006h			; Y E8h, X 00h, 3 rows by 6 columns
	defw intro_cells_3_08
	defb 0a8h,098h,003h,006h			; Y A8h, X 98h, 3 rows by 6 columns
	defw intro_cells_3_09
	defb 0d0h,090h,006h,006h			; Y D0h, X 90h, 6 rows by 6 columns
	defw intro_cells_3_10
	defb 0c0h,0c0h,008h,008h			; Y C0h, X C0h, 8 rows by 8 columns
	defw intro_cells_3_11
	defb 0ffh
; 83D5h. Cell stream: 45 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_07:
	defb 000h,000h,046h,04bh,04ch,08ch,04dh,04eh,000h,047h,000h,04fh,087h,050h,051h,052h
	defb 088h,053h,054h,055h,056h,057h,058h,059h,05ah,089h,05bh,05ch,05dh,05eh,05fh,060h
	defb 061h,062h,063h,064h,0fah,000h,04ah,065h,086h,066h,067h,048h,0ffh
; 8402h. Cell stream: 19 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_08:
	defb 077h,049h,078h,08bh,079h,051h,07ah,07bh,07ch,07dh,07eh,07fh,080h,081h,082h,083h
	defb 084h,085h,0ffh
; 8415h. Cell stream: 19 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_09:
	defb 045h,068h,069h,08ah,06ah,051h,06bh,06ch,06dh,06eh,06fh,070h,071h,072h,073h,074h
	defb 075h,076h,0ffh
; 8428h. Cell stream: 36 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_10:
	defb 0fah,000h,001h,009h,003h,000h,00eh,017h,00ah,00bh,015h,016h,018h,019h,00ch,00fh
	defb 010h,011h,01bh,01ch,00dh,01ah,01eh,020h,024h,025h,012h,021h,01fh,002h,013h,01dh
	defb 014h,004h,026h,0ffh
; 844Ch. Cell stream: 65 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_11:
	defb 027h,028h,035h,022h,027h,028h,035h,022h,029h,02ah,040h,02bh,029h,005h,032h,02bh
	defb 036h,02ch,02dh,02eh,036h,033h,007h,02eh,023h,03bh,03ch,03fh,023h,03bh,03ch,03fh
	defb 027h,028h,037h,022h,027h,028h,039h,022h,029h,042h,043h,02bh,029h,041h,008h,02bh
	defb 038h,02fh,030h,031h,03ah,044h,006h,034h,023h,03bh,03dh,03fh,023h,03bh,03eh,03fh
	defb 0ffh
; 848Dh. Cell stream: 52 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_1_07:
	defb 04ch,0fbh,046h,047h,052h,0fah,046h,053h,04ah,0fbh,000h,04bh,0fbh,000h,054h,04ah
	defb 0fbh,000h,04bh,0fbh,000h,055h,04ah,0fbh,000h,04bh,0fbh,000h,04ah,04ah,0fbh,000h
	defb 04bh,0fbh,000h,04ah,04ah,0fbh,000h,04bh,0fbh,000h,04ah,04dh,0fch,04eh,04fh,050h
	defb 051h,048h,049h,0ffh
; 84C1h. Cell stream: 47 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_1_05:
	defb 000h,06ch,06dh,06eh,06fh,070h,071h,088h,096h,097h,08ch,072h,073h,089h,094h,08ah
	defb 098h,074h,075h,08dh,08bh,095h,099h,072h,077h,08eh,09ah,09bh,09ch,08fh,078h,079h
	defb 090h,091h,07ah,07bh,092h,093h,07ch,07dh,000h,000h,07eh,07fh,0fbh,000h,0ffh
; 84F0h. Cell stream: 13 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_1_06:
	defb 080h,081h,082h,083h,084h,085h,086h,087h,080h,081h,082h,083h,0ffh
; 84FDh. Cell stream: 15 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_1_03:
	defb 056h,05fh,060h,061h,058h,059h,000h,057h,06bh,062h,063h,064h,066h,05ah,0ffh
; 850Ch. Cell stream: 8 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_1_04:
	defb 069h,067h,068h,05ch,05dh,05eh,06ah,0ffh
; 8514h. Cell stream: 78 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_00:
	defb 000h,000h,0bah,0b4h,0e3h,0e4h,0e5h,0fah,000h,0c6h,09ah,0efh,09eh,09fh,0e9h,0eah
	defb 099h,0bbh,0b1h,08eh,08fh,090h,0a0h,0a1h,0b9h,0a2h,0bch,0c7h,0aeh,091h,0c8h,092h
	defb 0bdh,0cfh,0d0h,0beh,0a6h,0a8h,09dh,094h,0cdh,095h,0ach,0c2h,0c3h,0a3h,0b6h,0a9h
	defb 08dh,096h,0c9h,097h,0abh,0b8h,0d5h,0d6h,0a7h,0aah,09bh,0cbh,098h,093h,0b7h,0d4h
	defb 0a4h,0d1h,0c5h,0afh,09ch,000h,0adh,0cah,0b0h,0c4h,0b2h,0fbh,000h,0ffh
; 8562h. Cell stream: 32 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte. It has no FFh: cells_unpack runs on into intro_cells_3_02, and the 8 cells more are not drawn.
intro_cells_3_01:
	defb 0f0h,0f1h,0dah,0b5h,0d7h,0b3h,0dbh,0dch,09ah,0efh,09eh,0e6h,0e7h,0e8h,099h,0bbh
	defb 08fh,090h,0a0h,0a5h,0d3h,0d8h,0bch,0c7h,0c8h,092h,0bdh,0c0h,0d2h,0bfh,0a6h,0a8h
; 8582h. Cell stream: 9 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_02:
	defb 0f2h,0eeh,0d9h,09fh,0e9h,0eah,0dfh,0f5h,0ffh
; 858Bh. Cell stream: 25 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_03:
	defb 0b4h,0b5h,0d7h,0b3h,000h,000h,09eh,0e6h,0e7h,0e8h,099h,0bbh,0e1h,0a5h,0d3h,0d8h
	defb 0e2h,0c7h,0bdh,0c0h,0d2h,0bfh,0a6h,0a8h,0ffh
; 85A4h. Cell stream: 11 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_04:
	defb 0f3h,0c0h,0d2h,0bfh,0c1h,0ddh,0a5h,0d3h,0d8h,0e0h,0ffh
; 85AFh. Cell stream: 4 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_05:
	defb 0edh,0ech,0ceh,0ffh
; 85B3h. Cell stream: 15 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_3_06:
	defb 0ebh,090h,0deh,0a5h,0d3h,0d8h,0f4h,0cch,092h,0bdh,0c0h,0d2h,0bfh,0a6h,0ffh
; 85C2h. Cell stream: 286 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_2_00:
	defb 051h,039h,03ah,03bh,000h,000h,00eh,000h,000h,001h,00fh,0fch,000h,010h,03ch,03dh
	defb 03eh,03fh,000h,012h,011h,000h,013h,0fah,000h,040h,002h,000h,010h,014h,041h,042h
	defb 043h,009h,044h,045h,046h,015h,000h,000h,023h,047h,016h,000h,010h,017h,048h,049h
	defb 04ah,00ah,04bh,04ch,04dh,04eh,04fh,018h,050h,008h,000h,000h,010h,038h,052h,053h
	defb 054h,055h,056h,057h,058h,059h,05ah,05bh,008h,0fah,000h,026h,05ch,05dh,05eh,05fh
	defb 060h,061h,062h,063h,064h,065h,008h,0fbh,000h,066h,067h,068h,069h,06ah,06bh,06ch
	defb 06dh,06eh,06fh,070h,071h,072h,073h,027h,000h,003h,019h,004h,028h,074h,075h,076h
	defb 077h,078h,079h,07ah,07bh,07ch,07dh,07eh,0fah,000h,029h,07fh,0dfh,081h,082h,083h
	defb 084h,085h,086h,087h,088h,089h,08ah,0fah,000h,025h,08bh,08ch,08dh,08eh,08fh,090h
	defb 091h,092h,093h,094h,095h,02bh,0fbh,000h,096h,097h,098h,099h,09ah,09bh,09ch,09dh
	defb 09eh,09fh,01ah,0a0h,0fbh,000h,0a1h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,0a9h,0aah
	defb 0fdh,000h,0abh,0ach,0adh,0aeh,0afh,0b0h,0b1h,0b2h,0b3h,0b4h,0fdh,000h,0b5h,0b6h
	defb 0b7h,0b8h,0b9h,0bah,0bbh,0bch,0bdh,0beh,0fdh,000h,0bfh,0c0h,0c1h,02ch,0c2h,0c3h
	defb 00bh,0c4h,0c5h,0c6h,0fdh,000h,0c7h,0c8h,02dh,000h,02fh,031h,000h,02eh,033h,02ah
	defb 0fch,000h,034h,0c9h,0cah,00ch,0fbh,000h,00dh,0cbh,0cch,0fch,000h,0cdh,0ceh,0cfh
	defb 0d0h,0fbh,000h,024h,0d1h,0d2h,035h,000h,000h,004h,01bh,0d3h,0d4h,01ch,0fdh,000h
	defb 01dh,0d5h,0d6h,01eh,005h,01fh,0d7h,0d8h,0d9h,030h,0fdh,000h,020h,0dah,0dbh,0dch
	defb 021h,0ddh,006h,000h,036h,007h,0fdh,000h,032h,037h,000h,022h,0deh,0ffh
; 86E0h. Cell stream: 33 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_1_00:
	defb 000h,000h,0adh,0aeh,000h,0afh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0ach,0b6h,000h,0b7h
	defb 000h,000h,0b8h,0b9h,000h,0bah,0bbh,0bch,0bdh,0beh,0bfh,0c0h,0ach,0b6h,000h,0c1h
	defb 0ffh
; 8701h. Cell stream: 8 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_2_04:
	defb 053h,054h,000h,05eh,0feh,000h,075h,0ffh
; 8709h. Cell stream: 40 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte. It has no FFh: cells_unpack runs on into intro_cells_1_02, and the 20 cells more are not drawn.
intro_cells_1_01:
	defb 0c2h,0c3h,0c4h,0a0h,0c5h,0c6h,0c7h,0c8h,0c9h,0a5h,0cah,0aah,0cbh,0cch,0cdh,0abh
	defb 000h,0ceh,000h,09fh,0cfh,0d0h,0d1h,0a1h,0d2h,0d3h,0d4h,0d5h,0d6h,0a6h,0d7h,0a7h
	defb 0d8h,0d9h,0dah,0a7h,000h,0dbh,000h,0a2h
; 8731h. Cell stream: 21 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_1_02:
	defb 0dch,0ddh,0deh,0a3h,0a8h,0dfh,0e0h,0a4h,0e1h,0a9h,0e2h,09dh,0e3h,0e4h,0e5h,09dh
	defb 000h,0e6h,000h,09eh,0ffh
; 8746h. Cell stream: 4 bytes. Below F7h a cell code, F8h-FEh a run of that count less F7h of the next byte, FFh ends it. cells_unpack expands it.
intro_cells_2_01:
	defb 09eh,000h,01ah,0ffh
; 874Ah. 63 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_letters_01:
	defb %00110000			; tile 00h
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000
	defb %01111000
	defb %01111000
	defb %01001000
	defb %01001000			; tile 01h
	defb %01001000
	defb %11001100
	defb %11001100
	defb %11111100
	defb %11111100
	defb %11001100
	defb %11001100
	defb %11111000			; tile 02h
	defb %11111100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111000
	defb %11111100			; tile 03h
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %11111000
	defb %01111000			; tile 04h
	defb %11111100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000			; tile 05h
	defb %11000000
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %01111000
	defb %11111000			; tile 06h
	defb %11111100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100			; tile 07h
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %11111000
	defb %11111100			; tile 08h
	defb %11111100
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11111000
	defb %11111000
	defb %11000000			; tile 09h
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11111100
	defb %11111100
	defb %11000000			; tile 0Ah
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %01111000			; tile 0Bh
	defb %11111100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11000000
	defb %11000000
	defb %11011100
	defb %11011100			; tile 0Ch
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %01110100
	defb %11001100			; tile 0Dh
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %11111100
	defb %11001100			; tile 0Eh
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %00001100			; tile 0Fh
	defb %00001100
	defb %00001100
	defb %00001100
	defb %00001100
	defb %00001100
	defb %00001100
	defb %00001100
	defb %00001100			; tile 10h
	defb %00001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %01111000
	defb %11001100			; tile 11h
	defb %11001100
	defb %11011000
	defb %11011000
	defb %11110000
	defb %11110000
	defb %11100000
	defb %11110000
	defb %11110000			; tile 12h
	defb %11110000
	defb %11011000
	defb %11011000
	defb %11011000
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11000011			; tile 13h
	defb %11000011
	defb %11000011
	defb %11100111
	defb %11100111
	defb %11100111
	defb %11111111
	defb %11011011
	defb %11011011			; tile 14h
	defb %11011011
	defb %11011011
	defb %11000011
	defb %11000011
	defb %11000011
	defb %11000011
	defb %11000011
	defb %11001100			; tile 15h
	defb %11001100
	defb %11001100
	defb %11101100
	defb %11101100
	defb %11101100
	defb %11111100
	defb %11111100
	defb %11111100			; tile 16h
	defb %11011100
	defb %11011100
	defb %11011100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %01111000			; tile 17h
	defb %11111100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100			; tile 18h
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %01111000
	defb %11111000			; tile 19h
	defb %11111100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %11111000			; tile 1Ah
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11111000			; tile 1Bh
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %01111000			; tile 1Ch
	defb %11111100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11100000
	defb %01110000
	defb %00111000
	defb %00011100			; tile 1Dh
	defb %00001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11001100
	defb %11111100
	defb %01111000
	defb %11111100			; tile 1Eh
	defb %11111100
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000			; tile 1Fh
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000
	defb %00110000
	defb %11000011			; tile 20h
	defb %11000011
	defb %11000011
	defb %11000011
	defb %01100110
	defb %01100110
	defb %01100110
	defb %01100110
	defb %00111100			; tile 21h
	defb %00111100
	defb %00111100
	defb %00111100
	defb %00011000
	defb %00011000
	defb %00011000
	defb %00011000
	defb %11000011			; tile 22h
	defb %11000011
	defb %11000011
	defb %11000011
	defb %11000011
	defb %11011011
	defb %11011011
	defb %11011011
	defb %11011011			; tile 23h
	defb %11011011
	defb %01111110
	defb %01111110
	defb %01111110
	defb %01100110
	defb %01100110
	defb %01100110
	defb %11001100			; tile 24h
	defb %11001100
	defb %11001100
	defb %11001100
	defb %01111000
	defb %01111000
	defb %01111000
	defb %01111000
	defb %01000000			; tile 25h
	defb %01000000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %11100000
	defb %10100000
	defb %10100000
	defb %11000000			; tile 26h
	defb %10100000
	defb %10100000
	defb %11000000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %11000000
	defb %01000000			; tile 27h
	defb %10100000
	defb %10100000
	defb %10000000
	defb %10000000
	defb %10100000
	defb %10100000
	defb %01000000
	defb %11000000			; tile 28h
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %11000000
	defb %11100000			; tile 29h
	defb %10000000
	defb %10000000
	defb %11000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %11100000
	defb %11100000			; tile 2Ah
	defb %10000000
	defb %10000000
	defb %11000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %01000000			; tile 2Bh
	defb %10100000
	defb %10100000
	defb %10000000
	defb %11100000
	defb %10100000
	defb %10100000
	defb %01100000
	defb %10100000			; tile 2Ch
	defb %10100000
	defb %10100000
	defb %11100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10000000			; tile 2Dh
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000			; tile 2Eh
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %11100000
	defb %10001000			; tile 2Fh
	defb %10001000
	defb %11011000
	defb %11111000
	defb %10101000
	defb %10101000
	defb %10001000
	defb %10001000
	defb %10010000			; tile 30h
	defb %11010000
	defb %11010000
	defb %10110000
	defb %10110000
	defb %10010000
	defb %10010000
	defb %10010000
	defb %01000000			; tile 31h
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %01000000
	defb %11000000			; tile 32h
	defb %10100000
	defb %10100000
	defb %10100000
	defb %11000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %11000000			; tile 33h
	defb %10100000
	defb %10100000
	defb %10100000
	defb %11000000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %01000000			; tile 34h
	defb %10100000
	defb %10000000
	defb %01000000
	defb %00100000
	defb %10100000
	defb %10100000
	defb %01000000
	defb %11100000			; tile 35h
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %10100000			; tile 36h
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %01000000
	defb %10001000			; tile 37h
	defb %10001000
	defb %10101000
	defb %10101000
	defb %10101000
	defb %01110000
	defb %01010000
	defb %01010000
	defb %10100000			; tile 38h
	defb %10100000
	defb %10100000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %11000000			; tile 39h
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %11100000			; tile 3Ah
	defb %10100000
	defb %10100000
	defb %10100000
	defb %11100000
	defb %00100000
	defb %00100000
	defb %11100000
	defb %11100000			; tile 3Bh
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %10100000
	defb %11100000
	defb %10010000			; tile 3Ch
	defb %10100000
	defb %11000000
	defb %11000000
	defb %10100000
	defb %10100000
	defb %10010000
	defb %10010000
	defb %00100000			; tile 3Dh
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %10100000
	defb %10100000
	defb %01000000
	defb %11111100			; tile 3Eh
	defb %11111100
	defb %00001100
	defb %00001100
	defb %00011000
	defb %00011000
	defb %00011000
	defb %00110000
; 8942h. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_letters_40:
	defb %00110000			; tile 00h
	defb %01100000
	defb %01100000
	defb %01100000
	defb %11000000
	defb %11000000
	defb %11111100
	defb %11111100
	defb %11000110			; tile 01h
	defb %11000110
	defb %11000110
	defb %11000110
	defb %01101100
	defb %01101100
	defb %01101100
	defb %00111000
	defb %00111000			; tile 02h
	defb %01101100
	defb %01101100
	defb %01101100
	defb %11000110
	defb %11000110
	defb %11000110
	defb %11000110
	defb %00111100			; tile 03h
	defb %01000010
	defb %10011001
	defb %10100001
	defb %10100001
	defb %10011001
	defb %01000010
	defb %00111100
	defb %01000000			; tile 04h
	defb %10100000
	defb %10100000
	defb %00100000
	defb %01000000
	defb %10000000
	defb %10000000
	defb %11100000
; 896Ah. 1 tile of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_45:
	defb %00000000			; tile 00h
	defb %11000000
	defb %00000000
	defb %11000000
	defb %00000000
	defb %11000000
	defb %00000000
	defb %11000000
; 8972h. 12 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_46:
	defb %11111111			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11111111			; tile 01h
	defb %10000000
	defb %10111101
	defb %10111101
	defb %10000001
	defb %10001101
	defb %10000001
	defb %10001101
	defb %11111111			; tile 02h
	defb %00000000
	defb %00000000
	defb %10011010
	defb %10011010
	defb %10011010
	defb %00000000
	defb %11111111
	defb %11111111			; tile 03h
	defb %00000001
	defb %00000001
	defb %10110101
	defb %10010001
	defb %11010101
	defb %00000001
	defb %11111111
	defb %10000001			; tile 04h
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001			; tile 05h
	defb %10001101
	defb %10000001
	defb %10001101
	defb %10000001
	defb %10001101
	defb %10000001
	defb %10111101
	defb %11111111			; tile 06h
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000001
	defb %11111110			; tile 07h
	defb %10000000
	defb %10000000
	defb %10110100
	defb %10100100
	defb %10110110
	defb %10000000
	defb %11111111
	defb %11111111			; tile 08h
	defb %00000000
	defb %00000000
	defb %10000000
	defb %10101010
	defb %11111111
	defb %00000000
	defb %11111111
	defb %11111111			; tile 09h
	defb %00000000
	defb %00011110
	defb %10011110
	defb %10011110
	defb %10011110
	defb %00000000
	defb %11111111
	defb %11111111			; tile 0Ah
	defb %00000000
	defb %11101101
	defb %11101101
	defb %11101101
	defb %11101101
	defb %00000000
	defb %11111111
	defb %11111111			; tile 0Bh
	defb %00000000
	defb %01010000
	defb %01010010
	defb %01010000
	defb %01010010
	defb %00000000
	defb %11111111
; 89D2h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_52:
	defb 000h,0ffh,0c0h,000h,000h,000h,0c0h,000h			; tile 00h
	defb 000h,000h,0c0h,000h,000h,000h,0c0h,000h
	defb 000h,0ffh,000h,081h,05ah,081h,000h,081h			; tile 01h
	defb 05eh,081h,000h,081h,056h,081h,000h,081h
	defb 04ch,081h,000h,081h,04ch,081h,000h,081h			; tile 02h
	defb 04ch,081h,000h,081h,05ch,081h,000h,081h
	defb 05eh,081h,000h,081h,058h,081h,000h,081h			; tile 03h
	defb 058h,081h,000h,081h,05ch,081h,000h,081h
; 8A12h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_56:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00001111
	defb %00001111			; tile 01h
	defb %00001111
	defb %00001111
	defb %00001111
	defb %00001111
	defb %00001111
	defb %00000011
	defb %00000000
; 8A22h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_58:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11111111
	defb %11111111
	defb %11100000
	defb %00000000			; tile 01h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11110000
	defb %11110000
	defb %00000000
; 8A32h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_5a:
	defb %11111100			; tile 00h
	defb %11111100
	defb %00000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %00000000
	defb %00000000
	defb %00000000			; tile 01h
	defb %00000000
	defb %00000000
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000000
	defb %00000000
; 8A42h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_5c:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00001000
	defb %11111000
	defb %00001000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; tile 01h
	defb %00000000
	defb %10000000
	defb %11111111
	defb %10000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; tile 02h
	defb %00000000
	defb %00000100
	defb %11111100
	defb %00000100
	defb %00000000
	defb %00000000
	defb %00000000
; 8A5Ah. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_5f:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,07dh,07ch,07dh,07ch,0fdh,0fch
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,0ffh,000h,000h,0ffh,0ffh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,0ffh,000h,0c3h,03ch,0ffh,000h
; 8A8Ah. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_62:
	defb 087h,078h,085h,07ah,0b5h,000h,0ffh,078h			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0fch
	defb 077h,088h,055h,0aah,022h,000h,0ffh,088h			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h
; 8AAAh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_64:
	defb 0dfh,01fh,0bfh,03fh,000h,000h,080h,09fh			; tile 00h
	defb 080h,09fh,000h,03fh,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,0ffh			; tile 01h
	defb 000h,0ffh,000h,0ffh,000h,000h,000h,000h
	defb 0f8h,0f8h,0f8h,0f8h,000h,000h,000h,0ffh			; tile 02h
	defb 000h,0ffh,000h,0ffh,000h,000h,000h,000h
; 8ADAh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_67:
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h			; tile 00h
	defb 000h,000h,0c0h,0dah,0c0h,0d2h,0c0h,0c0h
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h			; tile 01h
	defb 000h,000h,000h,0beh,000h,0b4h,000h,000h
	defb 000h,000h,000h,000h,008h,000h,00fh,000h			; tile 02h
	defb 008h,000h,003h,003h,003h,003h,003h,003h
; 8B0Ah. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_1_6a:
	defb 0e7h,0e7h,000h,081h,081h,000h,006h,000h			; tile 00h
	defb 036h,000h,000h,000h,034h,000h,034h,081h
	defb 081h,000h,0e7h,0e7h,000h,000h,000h,000h
	defb 074h,089h,088h,026h,0d9h,0d8h,025h,0d8h			; tile 01h
	defb 0d8h,025h,0d9h,0d8h,001h,0fdh,0fch,001h
	defb 0fdh,0fch,001h,0fdh,0fch,001h,00dh,00ch
; 8B3Ah. 14 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_6c:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00011111
	defb %00000000			; tile 01h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000111
	defb %11111010
	defb %00000010
	defb %00000000			; tile 02h
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00111110
	defb %11000010
	defb %00000010
	defb %00000010
	defb %00000000			; tile 03h
	defb %00000000
	defb %00001111
	defb %11111000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00000000			; tile 04h
	defb %01111100
	defb %11000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %00000011			; tile 05h
	defb %00111100
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %01000100			; tile 06h
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %00100000			; tile 07h
	defb %00111111
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %01000100			; tile 08h
	defb %11111100
	defb %11100100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %00100000			; tile 09h
	defb %00100000
	defb %00100000
	defb %00100001
	defb %00111110
	defb %00100000
	defb %00100000
	defb %00100000
	defb %01000100			; tile 0Ah
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %01000100
	defb %00100000			; tile 0Bh
	defb %00100000
	defb %00100000
	defb %00111111
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000			; tile 0Ch
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00000100			; tile 0Dh
	defb %00000100
	defb %00000100
	defb %00000100
	defb %00000100
	defb %00000100
	defb %00000100
	defb %00000111
; 8BAAh. 6 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_7a:
	defb %00111000			; tile 00h
	defb %11000000
	defb %00000000
	defb %00000000
	defb %00000011
	defb %00001100
	defb %00110000
	defb %11000000
	defb %00000100			; tile 01h
	defb %00001100
	defb %00110000
	defb %11000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11000000			; tile 02h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000011
	defb %00001100
	defb %00110000
	defb %11000000
	defb %00000011			; tile 03h
	defb %00001100
	defb %00110000
	defb %11000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00100000			; tile 04h
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100011
	defb %00101100
	defb %00110000
	defb %00000000
	defb %00000011			; tile 05h
	defb %00001100
	defb %00110000
	defb %11000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
; 8BDAh. 8 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_80:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00100111
	defb %00100001
	defb %00100011
	defb %00100001
	defb %00100111
	defb %00000000
	defb %00000000			; tile 01h
	defb %00000000
	defb %01110111
	defb %01000001
	defb %01110001
	defb %01010001
	defb %01110001
	defb %00000000
	defb %00000000			; tile 02h
	defb %00000000
	defb %01110111
	defb %01000101
	defb %01110111
	defb %00010001
	defb %01110111
	defb %00000000
	defb %00000000			; tile 03h
	defb %00000000
	defb %01100111
	defb %01100101
	defb %01110001
	defb %00100010
	defb %00100111
	defb %00000000
	defb %00000000			; tile 04h
	defb %00000000
	defb %00100111
	defb %00100101
	defb %00100111
	defb %00100101
	defb %00100111
	defb %00000000
	defb %00000000			; tile 05h
	defb %00000000
	defb %01110111
	defb %00010101
	defb %00110101
	defb %00010101
	defb %01110111
	defb %00000000
	defb %00000000			; tile 06h
	defb %00000000
	defb %01110010
	defb %00010010
	defb %00110010
	defb %00010010
	defb %01110010
	defb %00000000
	defb %00000000			; tile 07h
	defb %00000000
	defb %01110111
	defb %01010101
	defb %01010101
	defb %01010101
	defb %01110111
	defb %00000000
; 8C1Ah. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_88:
	defb 0e4h,000h,004h,000h,004h,000h,004h,000h			; tile 00h
	defb 004h,000h,004h,000h,005h,001h,004h,001h
	defb 006h,003h,0feh,003h,006h,003h,006h,003h			; tile 01h
	defb 006h,002h,005h,001h,005h,001h,005h,001h
	defb 018h,01ah,0feh,005h,002h,002h,003h,001h			; tile 02h
	defb 003h,000h,00eh,000h,0f2h,000h,002h,000h
	defb 0bah,0c0h,082h,0a0h,042h,060h,042h,050h			; tile 03h
	defb 022h,028h,012h,014h,008h,00ah,006h,005h
; 8C5Ah. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_8c:
	defb 008h,000h,008h,000h,078h,070h,08eh,086h			; tile 00h
	defb 00ah,002h,009h,001h,009h,001h,009h,001h
	defb 005h,001h,007h,001h,03eh,002h,0c6h,002h			; tile 01h
	defb 004h,004h,004h,004h,004h,004h,00ch,008h
	defb 00ch,008h,00ch,008h,00ch,008h,0ffh,004h			; tile 02h
	defb 006h,006h,005h,001h,004h,000h,004h,000h
	defb 044h,000h,044h,000h,04ch,000h,0f0h,000h			; tile 03h
	defb 0c0h,00ch,000h,034h,000h,0c4h,000h,004h
	defb 002h,000h,002h,000h,002h,000h,003h,000h			; tile 04h
	defb 00eh,000h,030h,001h,0c0h,00eh,000h,030h
	defb 003h,000h,01ch,000h,060h,003h,080h,01ch			; tile 05h
	defb 000h,060h,000h,080h,000h,000h,000h,000h
	defb 020h,000h,020h,000h,023h,000h,02ch,000h			; tile 06h
	defb 030h,003h,000h,00ch,000h,030h,000h,020h
	defb 018h,000h,060h,007h,080h,018h,000h,060h			; tile 07h
	defb 000h,080h,000h,000h,000h,000h,000h,000h
; 8CDAh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_94:
	defb 000h,002h,0fbh,004h,002h,008h,002h,010h			; tile 00h
	defb 082h,0a0h,082h,0a0h,082h,0c0h,047h,0c0h
	defb 002h,000h,002h,000h,002h,000h,002h,000h			; tile 01h
	defb 002h,000h,002h,001h,000h,002h,082h,084h
; 8CFAh. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_1_96:
	defb 002h,000h,000h,002h,000h,000h,002h,000h			; tile 00h
	defb 000h,002h,000h,000h,03eh,03eh,000h,0ffh
	defb 0c1h,03ch,083h,080h,003h,002h,001h,000h
	defb 002h,000h,000h,002h,000h,000h,002h,000h			; tile 01h
	defb 000h,000h,003h,000h,002h,00ch,000h,0c2h
	defb 0f0h,000h,0b2h,070h,080h,06eh,08ch,060h
	defb 008h,001h,000h,0fdh,002h,000h,089h,082h			; tile 02h
	defb 000h,05ch,042h,000h,0e8h,024h,080h,068h
	defb 024h,040h,050h,018h,040h,030h,018h,020h
	defb 028h,018h,020h,018h,028h,010h,018h,028h			; tile 03h
	defb 010h,01ch,044h,010h,00ch,084h,008h,00ch
	defb 004h,008h,00ch,004h,008h,00ch,004h,008h
	defb 003h,000h,003h,002h,000h,000h,002h,000h			; tile 04h
	defb 000h,0fch,003h,000h,002h,01ch,000h,002h
	defb 0e0h,000h,002h,000h,000h,002h,000h,000h
	defb 062h,078h,000h,0deh,03ch,0c0h,03bh,0c3h			; tile 05h
	defb 038h,0ffh,000h,007h,002h,000h,000h,002h
	defb 000h,000h,002h,000h,000h,002h,000h,000h
	defb 008h,008h,000h,018h,018h,000h,0f8h,0e0h			; tile 06h
	defb 010h,0ffh,000h,0c0h,009h,000h,000h,00eh
	defb 000h,000h,038h,000h,001h,0c0h,000h,006h
; 8DA2h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_1_9d:
	defb %01000000			; tile 00h
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000			; tile 01h
	defb %01000000
	defb %11000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
; 8DB2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_9f:
	defb 090h,050h,010h,010h,070h,0f0h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; 8DC2h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_a0:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,0c0h,000h,070h,0f0h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,0c0h,000h,0e0h,0e0h
	defb 020h,0a0h,020h,020h,0e0h,0e0h,000h,000h			; tile 02h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 03h
	defb 000h,000h,000h,000h,080h,000h,0c0h,0c0h
	defb 040h,040h,000h,040h,000h,040h,000h,040h			; tile 04h
	defb 000h,040h,000h,040h,000h,040h,000h,040h
; 8E12h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_a5:
	defb 028h,020h,0ffh,020h,028h,020h,020h,0ffh			; tile 00h
	defb 068h,020h,03fh,020h,028h,020h,028h,020h
	defb 050h,040h,0ffh,040h,050h,040h,040h,0ffh			; tile 01h
	defb 0d0h,040h,07fh,040h,050h,040h,050h,040h
	defb 0a0h,020h,0a0h,020h,0a0h,020h,0a0h,020h			; tile 02h
	defb 0a0h,020h,0a0h,020h,0a0h,020h,0a0h,020h
	defb 0a0h,005h,03eh,041h,032h,045h,032h,085h			; tile 03h
	defb 03eh,081h,0a0h,005h,0a0h,005h,05ch,0a1h
	defb 0a0h,081h,0ffh,080h,0a0h,080h,0a0h,0dfh			; tile 04h
	defb 0a0h,080h,0ffh,080h,0a0h,080h,0a0h,080h
; 8E62h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_1_aa:
	defb 0c0h,090h,0c0h,090h,0c0h,090h,0c0h,090h			; tile 00h
	defb 0c0h,010h,0e0h,010h,0c0h,090h,0c0h,090h
	defb 0c0h,090h,0c0h,090h,0c0h,090h,0c0h,090h			; tile 01h
	defb 0c0h,090h,0c0h,090h,0c0h,090h,0c0h,090h
; 8E82h. 59 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_1_ac:
	defb 000h,003h,000h,000h,001h,000h,000h,004h			; tile 00h
	defb 000h,000h,00ah,000h,00ah,03fh,000h,000h
	defb 0c0h,000h,01fh,004h,01bh,060h,004h,060h
	defb 000h,002h,002h,000h,002h,002h,000h,002h			; tile 01h
	defb 002h,000h,002h,002h,000h,002h,002h,000h
	defb 002h,001h,040h,07ch,002h,0a8h,0bah,006h
	defb 014h,089h,080h,004h,091h,080h,004h,091h			; tile 02h
	defb 080h,004h,091h,080h,003h,0a4h,080h,002h
	defb 028h,0c8h,002h,0d8h,0b8h,022h,065h,095h
	defb 011h,0a5h,010h,012h,0e6h,050h,015h,0a5h			; tile 03h
	defb 010h,01ah,0aeh,010h,055h,0b5h,040h,07bh
	defb 0aeh,010h,056h,0fdh,001h,0ach,0aah,002h
	defb 050h,05ah,007h,0a0h,0aah,006h,070h,045h			; tile 04h
	defb 003h,098h,0e2h,061h,007h,0d0h,0d0h,01bh
	defb 0eeh,000h,001h,01ah,010h,001h,08ah,070h
	defb 022h,0a1h,0d1h,021h,060h,090h,001h,0dfh			; tile 05h
	defb 0beh,063h,060h,080h,0a5h,03ah,09ah,065h
	defb 020h,000h,068h,0a2h,002h,068h,0b7h,015h
	defb 055h,035h,080h,001h,07fh,080h,0dch,003h			; tile 06h
	defb 0cch,0f0h,003h,020h,051h,083h,080h,0c5h
	defb 013h,004h,009h,013h,008h,001h,0e3h,010h
	defb 058h,055h,004h,0b0h,0aeh,009h,060h,0cah			; tile 07h
	defb 009h,0c0h,092h,011h,000h,001h,070h,000h
	defb 007h,0cfh,000h,000h,0c8h,08fh,000h,070h
	defb 001h,002h,088h,041h,052h,024h,001h,002h			; tile 08h
	defb 056h,041h,050h,024h,001h,008h,096h,000h
	defb 090h,069h,040h,010h,049h,0f1h,008h,006h
	defb 0b0h,0a2h,002h,031h,063h,002h,068h,062h			; tile 09h
	defb 002h,028h,032h,002h,034h,033h,003h,024h
	defb 029h,001h,03ah,0adh,085h,032h,0a4h,080h
	defb 081h,080h,001h,0ffh,0ffh,000h,003h,008h			; tile 0Ah
	defb 000h,000h,00bh,000h,003h,0cfh,000h,000h
	defb 032h,000h,000h,00ah,000h,000h,0feh,0f8h
	defb 02dh,0b6h,092h,0e2h,0fah,000h,001h,0ffh			; tile 0Bh
	defb 0dah,000h,0c2h,098h,001h,0dah,0bch,042h
	defb 0c2h,080h,042h,0e7h,0bdh,066h,0dah,080h
	defb 000h,002h,002h,000h,002h,002h,000h,002h			; tile 0Ch
	defb 002h,000h,002h,002h,000h,002h,002h,000h
	defb 003h,002h,060h,07eh,001h,0a0h,0bch,002h
	defb 014h,089h,080h,004h,091h,080h,004h,091h			; tile 0Dh
	defb 080h,004h,091h,080h,003h,0a4h,080h,002h
	defb 008h,0e8h,022h,0e8h,098h,022h,0a5h,0cdh
	defb 011h,0a5h,010h,012h,0e6h,050h,015h,0a5h			; tile 0Eh
	defb 010h,01ah,0afh,010h,054h,0b6h,040h,079h
	defb 0adh,010h,052h,0fbh,001h,0a4h,0b6h,002h
	defb 048h,06ch,002h,090h,0d4h,002h,030h,0a2h			; tile 0Fh
	defb 001h,050h,061h,020h,08eh,0d1h,050h,014h
	defb 0fch,000h,000h,014h,000h,080h,044h,0b8h
	defb 002h,041h,0a9h,021h,0a0h,0c8h,021h,0efh			; tile 10h
	defb 09eh,013h,010h,0e0h,095h,01ah,00ah,055h
	defb 010h,000h,058h,092h,002h,058h,097h,005h
	defb 055h,035h,080h,001h,07fh,080h,0dch,003h			; tile 11h
	defb 0cch,0f0h,007h,020h,050h,086h,080h,0c2h
	defb 015h,002h,008h,015h,008h,000h,0e5h,010h
	defb 049h,06ch,005h,092h,09dh,00eh,022h,0a9h			; tile 12h
	defb 00ah,042h,071h,032h,081h,080h,039h,080h
	defb 083h,067h,080h,080h,064h,087h,080h,038h
	defb 000h,080h,044h,000h,00ch,092h,000h,004h			; tile 13h
	defb 0aah,000h,00ch,092h,000h,08ch,043h,080h
	defb 042h,0bch,040h,01ah,044h,0f0h,00ch,003h
	defb 0b0h,092h,002h,031h,053h,002h,058h,052h			; tile 14h
	defb 002h,018h,032h,002h,034h,033h,003h,014h
	defb 019h,081h,01ah,01dh,085h,012h,094h,080h
	defb 01dh,096h,082h,0f2h,0fah,000h,001h,0ffh			; tile 15h
	defb 0dah,000h,0c2h,098h,001h,0dah,0bch,042h
	defb 0c2h,080h,042h,0e7h,0bdh,066h,0dah,080h
	defb 000h,000h,000h,080h,000h,000h,0c0h,000h			; tile 16h
	defb 000h,07fh,010h,00fh,0b0h,00fh,010h,030h
	defb 00bh,010h,0b0h,009h,010h,0f0h,009h,010h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 17h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,000h,000h,0ffh,000h,007h,007h,038h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 18h
	defb 000h,0e0h,020h,0c0h,000h,0fch,000h,000h
	defb 0a3h,0a0h,000h,0ffh,000h,0ffh,0ffh,000h
	defb 0b0h,009h,010h,037h,048h,010h,034h,049h			; tile 19h
	defb 010h,034h,089h,010h,037h,088h,010h,0b0h
	defb 009h,010h,0b0h,009h,010h,05ch,0a1h,000h
	defb 000h,008h,028h,08fh,008h,020h,0a8h,020h			; tile 1Ah
	defb 000h,0a8h,021h,000h,0a8h,021h,000h,028h
	defb 021h,000h,028h,021h,000h,028h,020h,000h
	defb 000h,0a0h,0a0h,0ffh,000h,000h,000h,0e0h			; tile 1Bh
	defb 000h,078h,080h,078h,080h,034h,0a0h,080h
	defb 034h,0a0h,080h,064h,080h,000h,0a4h,020h
	defb 000h,040h,050h,0c0h,040h,010h,050h,090h			; tile 1Ch
	defb 080h,050h,090h,080h,050h,090h,080h,050h
	defb 090h,080h,050h,090h,080h,050h,090h,080h
	defb 0b0h,00bh,012h,080h,0bbh,044h,0beh,045h			; tile 1Dh
	defb 082h,024h,0dfh,09ah,0a4h,04fh,002h,088h
	defb 0bbh,044h,0b0h,009h,010h,0b0h,009h,010h
	defb 010h,0e8h,090h,0f6h,000h,006h,01eh,0a0h			; tile 1Eh
	defb 0b2h,01fh,0e0h,000h,012h,0a0h,0b2h,0ffh
	defb 000h,000h,01ah,0a0h,0bah,006h,0a0h,0a6h
	defb 0b0h,009h,000h,0b0h,009h,000h,0b0h,08fh			; tile 1Fh
	defb 006h,030h,09fh,006h,000h,0a9h,000h,000h
	defb 0a5h,000h,000h,0e3h,040h,000h,0a1h,000h
	defb 028h,020h,000h,028h,021h,000h,028h,0f7h			; tile 20h
	defb 0d6h,028h,0f7h,0d6h,028h,020h,000h,028h
	defb 020h,000h,028h,020h,000h,028h,0f7h,0d7h
	defb 000h,0e0h,000h,078h,080h,078h,080h,034h			; tile 21h
	defb 0a0h,080h,034h,0a0h,080h,064h,080h,000h
	defb 08ch,008h,000h,07bh,003h,000h,0ffh,0ffh
	defb 00fh,088h,020h,080h,040h,0a0h,003h,003h			; tile 22h
	defb 03ch,014h,0e0h,064h,012h,0c0h,042h,010h
	defb 0aah,028h,010h,0a6h,0a4h,000h,0e2h,010h
	defb 000h,000h,000h,080h,000h,000h,0c0h,000h			; tile 23h
	defb 000h,06fh,008h,007h,0a0h,00fh,000h,024h
	defb 00bh,004h,0a4h,009h,004h,0e4h,009h,004h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 24h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,000h,000h,0ffh,000h,00fh,00fh,070h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 25h
	defb 000h,0f0h,010h,0e0h,000h,0fch,000h,000h
	defb 023h,020h,000h,0ffh,000h,0ffh,0ffh,000h
	defb 0a4h,009h,004h,02fh,040h,000h,02dh,040h			; tile 26h
	defb 004h,02dh,080h,004h,02fh,080h,000h,0a4h
	defb 009h,004h,0a4h,009h,004h,05ch,0a1h,000h
	defb 000h,000h,040h,01fh,010h,040h,050h,040h			; tile 27h
	defb 000h,050h,041h,000h,051h,040h,001h,051h
	defb 040h,001h,051h,040h,001h,050h,041h,000h
	defb 000h,020h,020h,0ffh,000h,000h,000h,0e1h			; tile 28h
	defb 001h,0f0h,001h,0f1h,000h,039h,021h,000h
	defb 039h,021h,000h,0e9h,001h,000h,029h,021h
	defb 000h,040h,060h,080h,080h,020h,0a0h,020h			; tile 29h
	defb 000h,0a0h,020h,000h,0a0h,020h,000h,0a0h
	defb 020h,000h,0a0h,020h,000h,0a0h,020h,000h
	defb 0b4h,00bh,016h,080h,0bbh,044h,0beh,045h			; tile 2Ah
	defb 082h,024h,0dfh,09ah,0a4h,04fh,002h,088h
	defb 0bbh,044h,0a4h,009h,004h,0a4h,009h,004h
	defb 020h,0d1h,021h,0fch,001h,00dh,03ch,001h			; tile 2Bh
	defb 031h,03fh,0c0h,000h,024h,001h,025h,0ffh
	defb 000h,000h,034h,001h,035h,00ch,021h,02dh
	defb 0a4h,009h,004h,0a4h,009h,004h,0a4h,08bh			; tile 2Ch
	defb 006h,024h,08bh,006h,004h,0a9h,004h,004h
	defb 0a9h,004h,000h,0e5h,040h,000h,0a3h,000h
	defb 050h,040h,000h,050h,041h,000h,051h,0eeh			; tile 2Dh
	defb 0afh,051h,0eeh,0afh,051h,040h,001h,050h
	defb 041h,000h,050h,040h,000h,050h,0cfh,08fh
	defb 000h,0e1h,001h,0f0h,001h,0f1h,000h,0f9h			; tile 2Eh
	defb 0e1h,000h,0f9h,0e1h,000h,0e9h,001h,000h
	defb 00dh,005h,000h,0f3h,003h,000h,0ffh,0ffh
	defb 01fh,010h,040h,000h,080h,040h,007h,007h			; tile 2Fh
	defb 078h,014h,0e0h,064h,012h,0c0h,042h,010h
	defb 0aah,028h,010h,0a6h,0a4h,000h,0e2h,010h
	defb 000h,000h,000h,080h,000h,000h,0c0h,000h			; tile 30h
	defb 000h,067h,004h,003h,0a0h,007h,000h,020h
	defb 007h,000h,0a0h,005h,000h,0e0h,005h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 31h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,000h,000h,0ffh,000h,00fh,00fh,0f0h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 32h
	defb 000h,0fch,004h,0f8h,000h,0feh,000h,000h
	defb 009h,008h,000h,0ffh,000h,0ffh,0ffh,000h
	defb 080h,080h,000h,0bfh,0a0h,000h,0a0h,081h			; tile 33h
	defb 000h,0a0h,083h,000h,0a2h,080h,002h,0a2h
	defb 080h,002h,0a2h,081h,002h,0a0h,082h,000h
	defb 000h,008h,008h,0ffh,001h,000h,001h,0c8h			; tile 34h
	defb 008h,0c1h,028h,0c8h,001h,038h,008h,001h
	defb 038h,008h,001h,0f8h,028h,001h,038h,028h
	defb 0b4h,00bh,016h,080h,0bbh,044h,0beh,045h			; tile 35h
	defb 082h,024h,0dfh,09ah,0a4h,04fh,002h,080h
	defb 0bbh,044h,0a0h,005h,000h,0a0h,005h,000h
	defb 041h,0a8h,048h,0f9h,000h,018h,06dh,080h			; tile 36h
	defb 0e8h,0ffh,000h,000h,049h,0a0h,0e8h,0ffh
	defb 000h,000h,069h,080h,0e8h,019h,0a0h,0b8h
	defb 0a0h,005h,000h,0a0h,005h,000h,0a0h,087h			; tile 37h
	defb 002h,020h,087h,002h,000h,0a5h,000h,000h
	defb 0a5h,000h,000h,0e5h,040h,000h,0a5h,000h
	defb 0a0h,081h,000h,0a0h,083h,000h,0a2h,0dch			; tile 38h
	defb 05eh,0a2h,0dch,05eh,0a2h,081h,002h,0a0h
	defb 082h,000h,0a0h,0c1h,040h,0a0h,09fh,01fh
	defb 001h,0e8h,028h,0c1h,028h,0c8h,001h,0b8h			; tile 39h
	defb 088h,001h,0b8h,088h,001h,0f8h,028h,001h
	defb 0b4h,0a4h,001h,0e2h,002h,001h,0feh,0feh
	defb 0bfh,0a0h,000h,080h,080h,000h,087h,087h			; tile 3Ah
	defb 078h,014h,0e0h,064h,012h,0c0h,042h,010h
	defb 0aah,028h,010h,0a6h,0a4h,000h,0e2h,010h
; 940Ah. 1 tile of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_3_01:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00110000
	defb %11111000
; 9412h. 1 tile of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_3_02:
	defb %00000111			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
; 941Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_03:
	defb 000h,000h,000h,000h,000h,000h,060h,0f0h			; tile 00h
	defb 0e0h,0f8h,08ch,0f0h,03ch,0c0h,0fch,000h
; 942Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_04:
	defb 080h,018h,008h,018h,018h,018h,00ch,01ch			; tile 00h
	defb 006h,00eh,003h,007h,000h,003h,000h,000h
; 943Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_05:
	defb 0a0h,0c3h,040h,081h,0c1h,001h,080h,041h			; tile 00h
	defb 081h,063h,016h,0ffh,015h,09fh,00ah,09eh
; 944Ah. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_06:
	defb 055h,0fdh,0d5h,0d5h,03fh,0adh,0ffh,0cbh			; tile 00h
	defb 0feh,03bh,0fch,0e7h,079h,01eh,0e3h,0fdh
	defb 0aah,0abh,02ah,0ebh,0dch,0d5h,03ch,037h			; tile 01h
	defb 0fch,0cbh,0f8h,037h,0e1h,0deh,003h,0fch
	defb 000h,0f1h,0e1h,0fdh,018h,0feh,0e4h,0ffh			; tile 02h
	defb 03ah,0ffh,0dah,0ffh,02dh,0ffh,0d5h,0ffh
; 947Ah. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_09:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,001h,003h,000h,007h
	defb 00fh,000h,00eh,03dh,000h,068h,0ffh,010h
	defb 08ch,0f3h,08ch,0b3h,0cfh,0b0h,06fh,093h			; tile 01h
	defb 060h,0afh,07ch,090h,059h,0feh,020h,021h
	defb 0feh,0c0h,0efh,0d0h,028h,05fh,0e0h,004h
	defb 0a1h,0feh,040h,04fh,0f0h,088h,00fh,0f0h			; tile 02h
	defb 000h,03fh,0c0h,005h,07fh,080h,007h,0ffh
	defb 000h,08fh,0ffh,000h,09fh,0ffh,000h,0ffh
	defb 07fh,0c0h,004h,0bfh,040h,003h,0ffh,040h			; tile 03h
	defb 086h,0ffh,0c0h,09eh,0ffh,0c0h,09ch,0ffh
	defb 0c0h,09eh,0ffh,0d0h,09fh,0ffh,0d0h,0bfh
	defb 0ffh,0d0h,0bfh,0bfh,050h,0bfh,0bfh,040h			; tile 04h
	defb 0bfh,0ffh,040h,09fh,0ffh,040h,087h,0ffh
	defb 040h,00fh,0bfh,040h,00fh,03fh,0c0h,01fh
; 94F2h. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_0e:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,003h,003h,000h,00fh,008h,000h,01fh
	defb 000h,000h,031h,00ch,002h,074h,00eh,01dh
; 950Ah. 8 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_0f:
	defb 080h,0ffh,000h,081h,0f9h,000h,082h,0f3h			; tile 00h
	defb 000h,08ch,0efh,000h,090h,0ffh,000h,0e0h
	defb 0efh,000h,080h,09fh,000h,001h,0dfh,001h
	defb 040h,0ebh,000h,080h,0dbh,000h,000h,0dbh			; tile 01h
	defb 000h,000h,0fbh,000h,000h,0f2h,001h,000h
	defb 0f8h,003h,060h,098h,023h,0e0h,0d0h,0a3h
	defb 038h,005h,084h,079h,003h,000h,033h,006h			; tile 02h
	defb 080h,007h,00ch,0c0h,00ch,018h,0e0h,019h
	defb 010h,0e0h,03ch,020h,0c0h,030h,000h,0c0h
	defb 0c0h,01fh,000h,0c0h,00fh,000h,040h,01fh			; tile 03h
	defb 000h,040h,01fh,000h,040h,01fh,000h,0c0h
	defb 01fh,000h,0d2h,01fh,002h,0d6h,03fh,006h
	defb 003h,03eh,001h,001h,0ffh,000h,000h,01fh			; tile 04h
	defb 0e0h,000h,003h,0fch,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 056h,03fh,006h,056h,03fh,006h,0c4h,0bch			; tile 05h
	defb 007h,0c0h,098h,007h,0c0h,090h,00fh,000h
	defb 040h,03fh,000h,000h,0ffh,000h,000h,0ffh
	defb 000h,0a8h,003h,000h,039h,000h,000h,07bh			; tile 06h
	defb 010h,000h,0fbh,070h,000h,0fbh,0e0h,000h
	defb 0ffh,080h,008h,0fbh,000h,010h,0fbh,000h
	defb 000h,000h,0ffh,001h,000h,0feh,003h,000h			; tile 07h
	defb 0fch,002h,004h,0f8h,000h,00eh,0f0h,000h
	defb 007h,0e0h,00ch,003h,0c0h,016h,009h,088h
; 95CAh. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_17:
	defb 003h,000h,003h,001h,00eh,00fh,006h,039h			; tile 00h
	defb 03eh,098h,066h,0f9h,0e0h,0d9h,0e6h,041h
	defb 0a7h,058h,003h,0dfh,020h,01ah,0a1h,044h
; 95E2h. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_18:
	defb 024h,03ch,0dah,018h,019h,0e4h,000h,002h			; tile 00h
	defb 079h,001h,005h,033h,003h,008h,007h,006h
	defb 013h,00ch,00fh,0aeh,019h,04dh,0ceh,028h
; 95FAh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_19:
	defb 004h,087h,03ch,01ah,07fh,066h,011h,097h			; tile 00h
	defb 0ffh,0e8h,05bh,01fh,0c4h,0b5h,03fh,0bch
	defb 0c5h,0dfh,0d4h,0e4h,0ffh,0c5h,0e5h,0ffh
	defb 000h,0ffh,003h,002h,0ddh,00fh,00ch,0f3h			; tile 01h
	defb 01fh,000h,0fdh,07fh,002h,072h,07fh,084h
	defb 0c7h,0ffh,019h,0a0h,0e7h,006h,088h,0f9h
; 962Ah. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_1b:
	defb 0e7h,08fh,071h,083h,007h,0f0h,085h,006h			; tile 00h
	defb 0f0h,023h,003h,0f8h,00fh,001h,0f0h,003h
	defb 03ch,0cch,005h,07ah,090h,002h,0fdh,070h
; 9642h. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_1c:
	defb 0afh,06fh,01fh,09eh,09fh,0feh,03ch,03fh			; tile 00h
	defb 0fch,0f8h,0ffh,0f8h,0e0h,0ffh,0e0h,0c0h
	defb 0ffh,0cch,060h,07eh,0ech,020h,03ch,0ech
; 965Ah. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_1d:
	defb 0ffh,0f0h,0feh,0ffh,0e3h,0ffh,0fdh,004h			; tile 00h
	defb 0efh,0ffh,004h,0ddh,07fh,007h,04fh,00fh
	defb 000h,00fh,000h,000h,000h,000h,000h,000h
; 9672h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_1e:
	defb 0ech,0d0h,0e0h,0e4h,0d8h,0e0h,0e4h,018h			; tile 00h
	defb 0e0h,024h,018h,0e0h,0c0h,05ch,0e0h,0e0h
	defb 068h,0b0h,070h,0a0h,0d8h,03ch,0d4h,0ech
	defb 0fch,074h,0ech,0fch,07ch,0b4h,0fch,058h			; tile 01h
	defb 0bch,0f8h,048h,0b0h,0f8h,058h,0a8h,0f4h
	defb 0f4h,014h,01ah,09ah,08ah,00ch,08ch,084h
; 96A2h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_20:
	defb 07fh,000h,07fh,047h,00ch,073h,0b3h,03eh			; tile 00h
	defb 0c1h,0bbh,05eh,081h,0bbh,07eh,0f1h,0bbh
	defb 07eh,0c1h,047h,07ch,033h,01fh,018h,007h
	defb 080h,0feh,03dh,000h,0ffh,07eh,00ch,0ffh			; tile 01h
	defb 062h,00ch,0efh,072h,000h,0ffh,063h,081h
	defb 0ffh,03eh,007h,0ffh,079h,039h,0f9h,001h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,0c0h,000h,080h,0e0h,000h,040h
	defb 0f0h,080h,020h,0f8h,0c0h,090h,0fch,070h
	defb 001h,01fh,008h,004h,01eh,001h,002h,00fh			; tile 03h
	defb 000h,001h,007h,000h,000h,003h,000h,000h
	defb 001h,000h,000h,000h,000h,000h,000h,000h
; 9702h. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_24:
	defb 069h,0ebh,0b2h,0cdh,0dfh,06ah,0fdh,0dfh			; tile 00h
	defb 07ah,0f7h,0e7h,078h,0ffh,0ffh,0b1h,0ffh
	defb 0ffh,0c6h,0ffh,07fh,07dh,0feh,03eh,03ch
; 971Ah. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_25:
	defb 034h,0e8h,08dh,03ch,0e0h,08ch,078h,0f0h			; tile 00h
	defb 000h,09ch,0f8h,000h,06ch,0fch,060h,0beh
	defb 0fch,0b0h,0ceh,0fch,040h,0deh,0f8h,040h
; 9732h. 15 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_26:
	defb 080h,040h,07fh,040h,020h,0bfh,030h,000h			; tile 00h
	defb 0cfh,00ch,014h,0fch,01fh,020h,0efh,02ch
	defb 0cch,0d3h,0cch,004h,03fh,008h,000h,0fbh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 01h
	defb 0ffh,000h,000h,0feh,001h,001h,0fdh,003h
	defb 003h,0fah,005h,006h,0f7h,00fh,00ch,0ebh
	defb 000h,000h,0ffh,009h,009h,0f9h,01fh,01fh			; tile 02h
	defb 098h,05fh,079h,066h,07fh,0c0h,0bfh,0ffh
	defb 00fh,0f0h,0f0h,03fh,0c0h,0cfh,0f0h,000h
	defb 01fh,011h,0feh,01fh,011h,0deh,01eh,007h			; tile 03h
	defb 0dch,03eh,02fh,0fch,07dh,06eh,0f8h,07dh
	defb 05eh,0f8h,07dh,05eh,0f8h,07dh,05eh,0f8h
	defb 0a0h,0c3h,000h,040h,0c1h,040h,0c1h,000h			; tile 04h
	defb 000h,080h,041h,000h,081h,063h,000h,017h
	defb 0efh,000h,017h,08fh,000h,00eh,09eh,000h
	defb 0fch,0c4h,037h,07eh,0c6h,03fh,0beh,072h			; tile 05h
	defb 01fh,0beh,07ah,01fh,0dfh,03bh,00fh,05fh
	defb 0bdh,00fh,05fh,0bdh,00fh,05fh,0bdh,00fh
	defb 026h,0d6h,000h,02fh,0dfh,000h,036h,0cfh			; tile 06h
	defb 000h,007h,0ffh,010h,009h,0ffh,090h,000h
	defb 0ffh,08eh,000h,0ffh,0c3h,000h,0ffh,060h
	defb 07ah,05dh,000h,098h,0ffh,022h,090h,07fh			; tile 07h
	defb 046h,030h,0ffh,004h,0c8h,0ffh,00ch,000h
	defb 0fbh,038h,000h,0fdh,0e1h,001h,0ffh,003h
	defb 05fh,0fdh,00fh,01fh,0fdh,04fh,01fh,0fdh			; tile 08h
	defb 04fh,017h,0f5h,047h,01fh,0fbh,0cfh,02eh
	defb 0eah,08fh,02eh,0eah,08fh,05eh,0d6h,01fh
	defb 037h,0f7h,001h,037h,0dfh,000h,03ah,0cfh			; tile 09h
	defb 000h,00dh,0ffh,010h,006h,0ffh,098h,001h
	defb 0ffh,08eh,000h,0ffh,0c3h,040h,0ffh,020h
	defb 0d6h,0bfh,000h,09eh,075h,040h,03ah,0edh			; tile 0Ah
	defb 004h,0f8h,0cfh,004h,0f0h,03fh,00ch,0c0h
	defb 0ffh,038h,000h,07fh,061h,001h,07fh,002h
	defb 05fh,0bdh,00fh,01fh,0fdh,04fh,01fh,0fdh			; tile 0Bh
	defb 04fh,017h,0f5h,047h,01fh,0fbh,0cfh,02eh
	defb 0eah,08fh,02eh,0eah,08fh,05eh,0d6h,01fh
	defb 00eh,0f1h,000h,003h,0fdh,001h,0e3h,0deh			; tile 0Ch
	defb 002h,03ch,0f7h,004h,0cch,0fbh,000h,034h
	defb 0ffh,000h,0d6h,0fdh,000h,0eah,0ffh,000h
	defb 023h,0f7h,000h,02bh,0ffh,000h,035h,0dfh			; tile 0Dh
	defb 000h,016h,0ffh,000h,00fh,0f9h,090h,016h
	defb 0ffh,099h,021h,0ffh,0e2h,040h,0ffh,060h
	defb 0ffh,0fdh,0efh,01fh,0fdh,04fh,01fh,0fdh			; tile 0Eh
	defb 04fh,017h,0f5h,047h,01fh,0fbh,0cfh,02eh
	defb 0eah,08fh,02eh,0eah,08fh,05eh,0d6h,01fh
; 989Ah. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_35:
	defb 000h,000h,000h,0f8h,0f8h,0f8h,07fh,07fh			; tile 00h
	defb 08fh,0ffh,0c7h,081h,0ffh,001h,000h,0ffh
	defb 0f8h,000h,007h,0feh,000h,0f9h,087h,078h
	defb 07dh,05fh,058h,07ch,05fh,059h,074h,057h			; tile 01h
	defb 059h,074h,057h,059h,07ch,06fh,069h,03ah
	defb 02bh,02ch,03ah,02bh,02ch,03fh,037h,036h
	defb 000h,000h,000h,0f8h,0f8h,0f8h,07fh,07fh			; tile 02h
	defb 08fh,0ffh,0c7h,081h,0ffh,001h,000h,0ffh
	defb 0f8h,000h,087h,0feh,080h,0f9h,087h,0f8h
	defb 07dh,05eh,059h,07ch,05fh,059h,074h,057h			; tile 03h
	defb 059h,074h,057h,059h,07ch,06fh,069h,03ah
	defb 02bh,02ch,03ah,02bh,02ch,03fh,037h,036h
	defb 000h,000h,000h,0f8h,0f8h,0f8h,07fh,07fh			; tile 04h
	defb 08fh,0ffh,0c7h,081h,0ffh,001h,000h,0ffh
	defb 0f8h,000h,007h,0feh,000h,0f9h,007h,0f8h
	defb 07fh,05fh,05bh,07ch,05fh,059h,074h,057h			; tile 05h
	defb 059h,074h,057h,059h,07ch,06fh,069h,03ah
	defb 02bh,02ch,03ah,02bh,02ch,03fh,037h,036h
; 992Ah. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_3b:
	defb 0b8h,0ffh,038h,0cfh,0ffh,00fh,070h,03fh			; tile 00h
	defb 0c0h,0ffh,00fh,020h,0f8h,0c0h,007h,0ffh
	defb 038h,000h,07fh,007h,000h,00fh,000h,000h
	defb 00eh,0ffh,00eh,0f9h,0ffh,078h,007h,0feh			; tile 01h
	defb 001h,0ffh,0f8h,006h,03fh,001h,0f8h,0ffh
	defb 00eh,000h,0ffh,0f0h,000h,0f8h,000h,000h
	defb 08eh,07fh,00eh,0f9h,07fh,078h,087h,07eh			; tile 02h
	defb 001h,0ffh,0f8h,006h,03fh,001h,0f8h,0ffh
	defb 00eh,000h,0ffh,0f0h,000h,0f8h,000h,000h
	defb 00eh,0ffh,00eh,0f9h,0ffh,0f8h,007h,0feh			; tile 03h
	defb 001h,0ffh,0f8h,006h,03fh,001h,0f8h,0ffh
	defb 00eh,000h,0ffh,0f0h,000h,0f8h,000h,000h
	defb 0f8h,0cch,024h,0fch,090h,040h,0e8h,030h			; tile 04h
	defb 090h,0d0h,060h,020h,0e0h,080h,000h,040h
	defb 080h,080h,000h,000h,000h,000h,000h,000h
; 99A2h. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_40:
	defb 000h,0f1h,000h,000h,0fch,004h,000h,01eh			; tile 00h
	defb 002h,000h,0c7h,000h,0c8h,0fbh,000h,0f0h
	defb 0fbh,000h,0f0h,0f9h,000h,0d8h,07dh,080h
	defb 09ch,0c3h,01ch,07fh,0c1h,03eh,03eh,001h			; tile 01h
	defb 03eh,03fh,041h,03eh,03eh,063h,01ch,029h
	defb 0ffh,000h,07ah,09fh,060h,075h,09fh,0e1h
	defb 09ch,0c3h,01dh,07eh,0c1h,03eh,03eh,000h			; tile 02h
	defb 03eh,03fh,041h,03eh,01eh,063h,01ch,009h
	defb 0efh,000h,06bh,08fh,060h,077h,09eh,061h
	defb 080h,0f1h,0c0h,081h,07dh,080h,080h,01eh			; tile 03h
	defb 080h,0c0h,0c7h,000h,030h,0f3h,000h,0d8h
	defb 0fbh,000h,0e8h,0f9h,000h,0f4h,0fdh,080h
	defb 0ddh,0f7h,088h,055h,0ffh,080h,05ah,0ffh			; tile 04h
	defb 000h,02dh,0fdh,000h,0aeh,07eh,000h,093h
	defb 073h,000h,0cch,03ch,000h,063h,0dfh,000h
; 9A1Ah. 1 tile of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_3_45:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000001
; 9A22h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_46:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,001h,000h,001h,003h
; 9A32h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_47:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,00ch,038h
	defb 080h,000h,080h,000h,0c0h,000h,040h,0c0h			; tile 01h
	defb 080h,080h,000h,000h,000h,000h,000h,000h
; 9A52h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_49:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,0c0h,040h,060h,0bfh
	defb 03fh,024h,01fh,013h,00fh,00ch,003h,003h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; 9A72h. 60 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_4b:
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 00h
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,014h
	defb 01dh,0fch,0c2h,062h,0c2h,0e5h,0f7h,021h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 01h
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,0d9h
	defb 0d8h,0deh,001h,0edh,002h,011h,03dh,003h
	defb 000h,000h,0ffh,071h,0ddh,070h,070h,070h			; tile 02h
	defb 070h,000h,00fh,000h,009h,0f9h,000h,007h
	defb 0ffh,081h,0a3h,0dfh,0e1h,0f1h,0ffh,070h
	defb 000h,000h,0ffh,000h,000h,0ffh,080h,080h			; tile 03h
	defb 07fh,080h,080h,07fh,0a4h,0eeh,085h,04eh
	defb 0dfh,008h,04ah,0dfh,002h,05ah,0dfh,002h
	defb 003h,003h,0feh,001h,003h,0fch,000h,002h			; tile 04h
	defb 0fch,000h,001h,0feh,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,0e4h,0f4h,0e3h
	defb 0dah,0dah,000h,0ffh,0ffh,0feh,00fh,00fh			; tile 05h
	defb 000h,0dfh,0abh,0ffh,003h,003h,000h,0cfh
	defb 0b1h,0ffh,081h,0ffh,080h,07eh,0ffh,07eh
	defb 03dh,03dh,018h,0fdh,0ffh,038h,09dh,0ffh			; tile 06h
	defb 018h,0e7h,0ffh,084h,0fbh,0feh,063h,09dh
	defb 0ffh,099h,0eeh,0ffh,064h,07fh,0ffh,01ah
	defb 031h,0f1h,030h,0b1h,0f1h,0b0h,0a1h,0f1h			; tile 07h
	defb 0a0h,0e3h,0a3h,060h,0c3h,063h,0c0h,0c6h
	defb 0c6h,0c0h,085h,0c6h,081h,00ch,08fh,000h
	defb 0d0h,0f0h,04fh,0c8h,0f8h,047h,0cah,0feh			; tile 08h
	defb 083h,070h,0f2h,031h,036h,0b6h,001h,008h
	defb 0c8h,007h,010h,070h,00fh,0f8h,0f8h,01fh
	defb 059h,06dh,0f8h,07ah,03eh,0c8h,03ah,07eh			; tile 09h
	defb 0c8h,014h,034h,0f0h,000h,001h,0c0h,000h
	defb 01eh,0e0h,00dh,00dh,0fdh,005h,005h,0fdh
	defb 006h,0ffh,007h,0ffh,08dh,0feh,0fdh,0ffh			; tile 0Ah
	defb 0feh,08ch,08fh,08dh,060h,072h,060h,0f0h
	defb 0b9h,0e0h,0bbh,07fh,0d1h,0ebh,0efh,081h
	defb 0e2h,06ah,0c0h,0d2h,0f3h,040h,0d2h,0f2h			; tile 0Bh
	defb 040h,0a7h,0a7h,080h,004h,004h,003h,008h
	defb 0cbh,000h,091h,0d7h,081h,020h,0a0h,000h
	defb 000h,0ffh,000h,0c4h,0bbh,0ffh,000h,000h			; tile 0Ch
	defb 000h,0ffh,0ffh,000h,0beh,0f7h,01eh,000h
	defb 0feh,000h,0fch,0ffh,0fch,000h,000h,000h
	defb 011h,0f1h,010h,07ch,0beh,0f4h,008h,008h			; tile 0Dh
	defb 000h,0efh,0efh,000h,010h,073h,010h,018h
	defb 019h,008h,0cah,0efh,040h,08ah,08fh,000h
	defb 01fh,0ffh,00ah,097h,0ffh,005h,0abh,0efh			; tile 0Eh
	defb 001h,029h,06fh,000h,055h,0dfh,010h,0d5h
	defb 0dfh,090h,0e5h,0efh,0c0h,0e5h,0efh,0c0h
	defb 070h,0f0h,040h,0c0h,0cfh,000h,0cfh,0cfh			; tile 0Fh
	defb 000h,0deh,0dfh,08ch,065h,0ffh,001h,075h
	defb 0f7h,001h,07eh,0ffh,070h,07fh,0ffh,048h
	defb 0fch,0f8h,0afh,0fch,0fch,023h,0c0h,0e0h			; tile 10h
	defb 04fh,080h,0e0h,00fh,080h,0c0h,09fh,000h
	defb 0c0h,01fh,038h,078h,03fh,088h,080h,00fh
	defb 004h,006h,0fch,002h,003h,0feh,003h,003h			; tile 11h
	defb 0ffh,001h,001h,0ffh,000h,000h,0feh,001h
	defb 000h,0ffh,000h,001h,0ffh,000h,000h,0ffh
	defb 097h,09fh,081h,00eh,07eh,002h,0beh,0beh			; tile 12h
	defb 08eh,0fdh,0fdh,0fch,075h,0b5h,0e4h,0e9h
	defb 0f9h,020h,0e9h,0f9h,020h,053h,0d3h,0c0h
	defb 07fh,07fh,000h,0c0h,0c0h,03fh,080h,080h			; tile 13h
	defb 07fh,080h,080h,07fh,000h,07fh,000h,03fh
	defb 070h,03fh,000h,000h,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,000h,0ach,0b6h,00ch,0aeh,0b7h			; tile 14h
	defb 00eh,0afh,0bbh,00fh,000h,0ffh,000h,0ffh
	defb 033h,0ffh,000h,000h,000h,0ffh,0ffh,000h
	defb 0f6h,0ffh,000h,04dh,07fh,041h,033h,0bfh			; tile 15h
	defb 003h,00fh,0ffh,00fh,010h,01ch,000h,0cbh
	defb 0efh,040h,08ah,08eh,000h,0f2h,0feh,000h
	defb 0e5h,0efh,0c0h,0a5h,0efh,080h,0b5h,0fdh			; tile 16h
	defb 090h,059h,0d9h,010h,0aah,0bah,020h,052h
	defb 0f2h,040h,095h,0f5h,080h,07fh,0ffh,000h
	defb 015h,0ddh,000h,00bh,0fbh,000h,072h,077h			; tile 17h
	defb 000h,043h,05fh,001h,09dh,0bfh,019h,084h
	defb 0bdh,000h,008h,009h,000h,0f9h,0f9h,000h
	defb 000h,000h,000h,0ffh,0ffh,000h,020h,0bch			; tile 18h
	defb 020h,0d6h,0c7h,054h,0c6h,0d7h,044h,08fh
	defb 0afh,08eh,001h,041h,000h,07eh,07eh,000h
	defb 0f0h,0f8h,007h,080h,080h,07fh,020h,020h			; tile 19h
	defb 03fh,090h,0c0h,01fh,090h,0d0h,01fh,000h
	defb 0a0h,01fh,000h,040h,03fh,000h,080h,07fh
	defb 005h,08fh,000h,038h,039h,000h,0ffh,0ffh			; tile 1Ah
	defb 000h,000h,007h,000h,0c1h,0cdh,000h,029h
	defb 02dh,0e0h,021h,025h,0e0h,012h,01ah,0f1h
	defb 012h,0f2h,000h,0fch,0fch,070h,088h,0f8h			; tile 1Bh
	defb 000h,089h,0f9h,000h,08ah,08ah,000h,0fch
	defb 0fch,000h,0e1h,0e1h,005h,000h,000h,0ffh
	defb 06eh,0eeh,04ch,07fh,0ffh,07fh,080h,09ch			; tile 1Ch
	defb 000h,03fh,07fh,03fh,05fh,05fh,040h,08fh
	defb 08fh,081h,002h,0feh,003h,000h,000h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 1Dh
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,070h
	defb 070h,0f3h,05ah,09ah,0c8h,0edh,0fdh,024h
	defb 003h,003h,0feh,001h,003h,0fch,000h,002h			; tile 1Eh
	defb 0fch,000h,001h,0feh,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,0ffh,000h,078h,067h,07fh
	defb 0dah,0dah,000h,0ffh,0ffh,0feh,0ffh,0ffh			; tile 1Fh
	defb 000h,0dfh,0abh,0ffh,0ffh,0ffh,000h,0cfh
	defb 0b1h,0ffh,021h,0afh,000h,096h,0d7h,082h
	defb 001h,000h,0ffh,000h,000h,0feh,000h,001h			; tile 20h
	defb 0feh,001h,003h,0fdh,002h,003h,0feh,004h
	defb 006h,0fch,005h,005h,0fdh,00dh,00dh,0fdh
	defb 0e9h,0fdh,020h,0d1h,071h,0c0h,001h,0e3h			; tile 21h
	defb 000h,08eh,08eh,08eh,062h,073h,062h,0f1h
	defb 0b9h,0e1h,0bbh,07fh,0d1h,0ebh,0efh,081h
	defb 000h,000h,000h,0ffh,0ffh,000h,080h,080h			; tile 22h
	defb 07fh,080h,080h,07fh,0c0h,0c0h,03fh,040h
	defb 05fh,000h,021h,0afh,001h,0b0h,0b0h,080h
	defb 001h,001h,000h,0fdh,0fdh,000h,00eh,02bh			; tile 23h
	defb 08eh,01fh,053h,01fh,0beh,0f7h,01eh,000h
	defb 0feh,000h,0fch,0ffh,0fch,000h,000h,000h
	defb 017h,017h,003h,0e4h,0ech,000h,003h,09bh			; tile 24h
	defb 000h,002h,08fh,002h,011h,073h,011h,019h
	defb 019h,009h,0cah,0efh,040h,08ah,08fh,000h
	defb 09fh,0ffh,08ah,0dfh,0ffh,0cdh,06bh,07fh			; tile 25h
	defb 061h,0a9h,0bfh,020h,015h,0bfh,010h,095h
	defb 09fh,090h,0d5h,0dfh,090h,0d5h,0dfh,090h
	defb 01ch,01eh,0fch,028h,031h,0f8h,01ch,03eh			; tile 26h
	defb 0e4h,03dh,01fh,0e4h,01ah,02eh,0d8h,000h
	defb 008h,0c0h,000h,000h,0ffh,000h,000h,0ffh
	defb 096h,09fh,080h,00ch,07eh,000h,0bch,0bfh			; tile 27h
	defb 08dh,07dh,0ffh,07eh,007h,085h,006h,0fdh
	defb 0fch,001h,000h,000h,0ffh,000h,000h,0ffh
	defb 01fh,0dfh,000h,008h,068h,007h,0a4h,027h			; tile 28h
	defb 080h,0d5h,0f5h,041h,0d4h,0f4h,040h,0a7h
	defb 0e7h,080h,008h,008h,007h,000h,000h,0ffh
	defb 0ffh,0ffh,000h,0aeh,0b7h,00eh,000h,0ffh			; tile 29h
	defb 000h,0ffh,088h,0ffh,000h,000h,000h,0ffh
	defb 0ffh,000h,05bh,05bh,080h,04eh,04fh,080h
	defb 0f6h,0ffh,000h,04dh,07fh,041h,008h,0f8h			; tile 2Ah
	defb 008h,0feh,03fh,0fah,004h,004h,000h,0ffh
	defb 0ffh,000h,003h,003h,000h,07ch,07fh,000h
	defb 0d5h,0dfh,090h,0c5h,0dfh,080h,0a5h,0bdh			; tile 2Bh
	defb 000h,059h,059h,000h,04ah,04ah,000h,082h
	defb 0a2h,000h,015h,0d5h,000h,0ffh,0ffh,000h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 2Ch
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,00ch,00fh,0fch,014h,018h,0fch
	defb 003h,003h,0feh,001h,003h,0fch,000h,002h			; tile 2Dh
	defb 0fch,000h,001h,0feh,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,000h,0ffh,000h
	defb 0dah,0dah,000h,0ffh,0ffh,0feh,0ffh,0ffh			; tile 2Eh
	defb 000h,0dfh,0abh,0ffh,0ffh,0ffh,000h,04fh
	defb 031h,07fh,001h,03fh,000h,0c6h,0dfh,006h
	defb 01eh,00eh,0f2h,00eh,01eh,0f2h,017h,01fh			; tile 2Fh
	defb 0fch,000h,008h,0f0h,008h,00fh,0f8h,006h
	defb 006h,0feh,005h,005h,0fdh,005h,005h,0fdh
	defb 08fh,0ach,007h,086h,0b6h,000h,039h,07dh			; tile 30h
	defb 038h,00eh,08fh,00eh,063h,073h,063h,0f1h
	defb 0b9h,0e1h,0bbh,07fh,0d1h,0ebh,0efh,081h
	defb 00bh,0f4h,0ffh,000h,000h,000h,0ffh,0ffh			; tile 31h
	defb 000h,000h,000h,01fh,088h,0e8h,087h,022h
	defb 0cbh,060h,0fah,07eh,090h,07bh,0fbh,090h
	defb 0ffh,07fh,0f6h,009h,009h,000h,0feh,0feh			; tile 32h
	defb 000h,030h,079h,010h,0b8h,0f7h,018h,000h
	defb 0ffh,000h,0e1h,09eh,0ffh,000h,000h,000h
	defb 019h,05bh,001h,006h,07eh,000h,01ch,0ffh			; tile 33h
	defb 01ch,007h,08fh,007h,011h,073h,011h,002h
	defb 0ffh,002h,0bfh,047h,0feh,001h,001h,000h
	defb 09fh,0ffh,08ah,05fh,0ffh,04dh,02bh,07fh			; tile 34h
	defb 021h,0a9h,0bfh,020h,025h,03fh,000h,00dh
	defb 0cfh,000h,0e5h,0e7h,0c0h,025h,027h,000h
	defb 004h,006h,0fch,006h,007h,0feh,008h,00fh			; tile 35h
	defb 0f8h,014h,018h,0fch,01eh,00eh,0f2h,00eh
	defb 01eh,0f2h,005h,00dh,0ech,006h,006h,0f0h
	defb 097h,09fh,081h,00fh,07fh,003h,0bch,0bfh			; tile 36h
	defb 08ch,070h,0fch,070h,083h,0a3h,000h,08ch
	defb 0cch,000h,03fh,03fh,000h,040h,040h,03fh
	defb 037h,077h,060h,01ch,09ch,003h,070h,070h			; tile 37h
	defb 00fh,0c0h,0ffh,000h,03fh,070h,03fh,000h
	defb 000h,000h,0ffh,0ffh,000h,000h,000h,0ffh
	defb 0ffh,0ffh,000h,0a8h,0b6h,008h,0aah,0bfh			; tile 38h
	defb 00ah,008h,0ffh,008h,0ffh,09fh,0fbh,004h
	defb 004h,000h,0ffh,0ffh,000h,04bh,04bh,080h
	defb 0ffh,0ffh,000h,04ch,07eh,040h,031h,0bfh			; tile 39h
	defb 001h,007h,0ffh,007h,0beh,0bfh,03eh,091h
	defb 0bfh,010h,038h,079h,000h,022h,027h,002h
	defb 0cdh,0cfh,000h,035h,03fh,000h,045h,07dh			; tile 3Ah
	defb 000h,029h,079h,020h,0aah,0fah,020h,052h
	defb 0f2h,040h,095h,0f5h,080h,07fh,0ffh,000h
	defb 0a1h,0e1h,000h,040h,0dch,000h,08dh,0ffh			; tile 3Bh
	defb 010h,05dh,0e7h,000h,0d8h,0dch,000h,021h
	defb 021h,0c0h,01fh,01fh,0e0h,000h,000h,0ffh
; A012h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_87:
	defb 065h,0d6h,080h,0d5h,0f6h,0c0h,0d9h,0dah			; tile 00h
	defb 000h,030h,03ch,000h,003h,010h,0e1h,000h
	defb 00ch,0f0h,003h,000h,0e1h,000h,009h,0c0h
	defb 048h,0dbh,000h,046h,04eh,000h,0e1h,0e3h			; tile 01h
	defb 000h,0feh,0feh,000h,000h,03ah,000h,085h
	defb 085h,000h,0ffh,0ffh,060h,0ffh,0ffh,030h
	defb 03fh,030h,011h,07fh,0bfh,010h,0f0h,0f8h			; tile 02h
	defb 013h,0f8h,074h,011h,0f9h,0f5h,030h,0e1h
	defb 0fdh,060h,07eh,061h,000h,0c0h,0feh,000h
	defb 065h,0d6h,080h,0d5h,0f6h,0c0h,0d9h,0dah			; tile 03h
	defb 000h,030h,03ch,000h,003h,010h,0e1h,003h
	defb 00fh,0f0h,003h,0fch,000h,067h,099h,0feh
	defb 065h,0d6h,080h,0d5h,0f6h,0c0h,0d9h,0dah			; tile 04h
	defb 000h,030h,03ch,000h,003h,010h,0e1h,003h
	defb 00fh,0f0h,00ch,00eh,0e0h,013h,0efh,000h
	defb 000h,000h,0ffh,018h,006h,0e8h,07dh,07ah			; tile 05h
	defb 0f0h,0fch,0f8h,0c0h,0c0h,0d8h,0a0h,0deh
	defb 0ddh,0a3h,0c7h,0c0h,03ch,00fh,083h,030h
; A0A2h. 1 tile of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_3_8d:
	defb %11000000			; tile 00h
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %11000000
; A0AAh. 11 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_8e:
	defb 084h,03fh,084h,03fh,084h,01fh,084h,03fh			; tile 00h
	defb 085h,03fh,085h,03fh,085h,037h,085h,037h
	defb 000h,080h,03fh,080h,01ch,080h,0dbh,0c3h			; tile 01h
	defb 06dh,0e7h,06dh,0e7h,06dh,067h,0adh,0a5h
	defb 081h,03fh,081h,03dh,081h,07fh,083h,01bh			; tile 02h
	defb 083h,03fh,083h,03fh,083h,01fh,083h,03fh
	defb 084h,03eh,084h,037h,084h,03fh,084h,03fh			; tile 03h
	defb 084h,03fh,084h,01fh,084h,03fh,084h,03fh
	defb 083h,03fh,083h,03fh,081h,03fh,081h,03fh			; tile 04h
	defb 081h,03fh,081h,03fh,081h,03fh,081h,03fh
	defb 083h,03fh,083h,07fh,083h,05fh,083h,03fh			; tile 05h
	defb 083h,03fh,083h,03fh,083h,03fh,081h,03fh
	defb 085h,03fh,085h,03fh,085h,03fh,085h,03fh			; tile 06h
	defb 084h,03eh,084h,03fh,084h,03fh,084h,03fh
	defb 081h,03dh,081h,03fh,081h,03fh,081h,03fh			; tile 07h
	defb 081h,039h,081h,03dh,081h,03dh,081h,03fh
	defb 084h,03fh,084h,037h,084h,037h,085h,03fh			; tile 08h
	defb 085h,037h,085h,03fh,085h,03fh,084h,03eh
	defb 081h,03fh,081h,03fh,081h,03fh,081h,03fh			; tile 09h
	defb 081h,03fh,081h,01fh,081h,03fh,081h,03fh
	defb 01dh,005h,03eh,086h,03fh,083h,01bh,080h			; tile 0Ah
	defb 084h,080h,040h,0e0h,000h,0f8h,000h,0e6h
; A15Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_99:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,001h,000h,001h,0feh,0ffh,0feh
; A16Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_9a:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,0ffh,000h,0ffh,0ffh,000h,0ffh
; A17Ah. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_9b:
	defb 000h,0c0h,000h,0c0h,000h,0c0h,000h,0c0h			; tile 00h
	defb 000h,0c0h,080h,0c0h,000h,0c0h,000h,0c0h
	defb 040h,080h,040h,080h,000h,0c0h,000h,0c0h			; tile 01h
	defb 000h,0c0h,000h,000h,000h,000h,000h,000h
	defb 000h,0c0h,080h,0c0h,080h,040h,000h,0c0h			; tile 02h
	defb 000h,0c0h,000h,0c0h,000h,0c0h,000h,0c0h
; A1AAh. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_9e:
	defb 0bfh,0bfh,0beh,0bdh,0a6h,0bdh,0a6h,0a5h			; tile 00h
	defb 0beh,0bdh,0beh,0bdh,0beh,0bdh,0beh,0bdh
	defb 0f7h,0afh,056h,02eh,076h,02eh,0f6h,0aeh			; tile 01h
	defb 0d6h,0aeh,0f6h,0aeh,0f6h,0aeh,0d6h,0aeh
	defb 0feh,005h,006h,0fdh,006h,005h,0feh,0fdh			; tile 02h
	defb 006h,005h,0b6h,0b5h,006h,005h,0b6h,0b5h
	defb 0f6h,0aeh,0f7h,0afh,0d0h,0a8h,0f0h,0afh			; tile 03h
	defb 0f3h,0aeh,0d3h,0afh,0ach,093h,0f7h,0f7h
	defb 001h,007h,0f9h,0ffh,041h,047h,04dh,0dbh			; tile 04h
	defb 00dh,0ffh,003h,0ffh,0ffh,0ffh,085h,085h
	defb 0f0h,0f0h,000h,000h,0dbh,0ffh,048h,06fh			; tile 05h
	defb 04bh,06fh,049h,06dh,041h,07dh,059h,07dh
	defb 059h,09ah,053h,094h,057h,097h,055h,096h			; tile 06h
	defb 055h,096h,015h,0d6h,014h,0d7h,014h,0d4h
	defb 0f6h,0aeh,0f6h,0aeh,0d6h,0aeh,0f6h,0aeh			; tile 07h
	defb 0f7h,0afh,0d0h,0a8h,0f0h,0afh,0f3h,0aeh
; A22Ah. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_a6:
	defb 000h,0feh,06ch,0feh,000h,000h,0ffh,000h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0c0h
	defb 07fh,0c0h,07fh,0c0h,07fh,0c0h,07fh,0c0h			; tile 01h
	defb 07fh,0c0h,07fh,0c0h,07eh,0c0h,07eh,0c0h
; A24Ah. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_a8:
	defb 080h,0bfh,000h,03fh,000h,03fh,0c0h,07fh			; tile 00h
	defb 0c0h,07fh,0c0h,07fh,0e0h,07fh,0e0h,06fh
	defb 0c0h,05fh,0c0h,07fh,0c0h,07fh,0c0h,07fh			; tile 01h
	defb 0c0h,07fh,0c0h,07fh,0c0h,07fh,0c0h,07fh
	defb 040h,0ffh,040h,0dfh,040h,0dfh,0c0h,07fh			; tile 02h
	defb 0e1h,07fh,0e0h,07eh,0e0h,07fh,0e0h,07fh
; A27Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_ab:
	defb 000h,0feh,080h,07fh,080h,07fh,000h,0ffh			; tile 00h
	defb 000h,0ffh,080h,07fh,09dh,07fh,080h,07fh
; A28Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_ac:
	defb 07fh,000h,061h,01eh,061h,01eh,07fh,000h			; tile 00h
	defb 07fh,000h,07fh,000h,0ffh,000h,0ffh,001h
; A29Ah. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_ad:
	defb 0ffh,021h,02fh,010h,007h,008h,001h,006h			; tile 00h
	defb 000h,001h,000h,000h,000h,000h,000h,000h
	defb 0c0h,080h,0c0h,080h,0c0h,0c0h,0c0h,0c0h			; tile 01h
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h
; A2BAh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_af:
	defb 0e0h,07fh,0e0h,07fh,040h,0ffh,0c0h,07fh			; tile 00h
	defb 0c0h,07fh,0c0h,07ch,000h,000h,000h,000h
	defb 095h,07fh,080h,07fh,080h,07fh,000h,0f0h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,0c0h,000h,000h,0c0h,000h,0c0h
; A2EAh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_b2:
	defb 07fh,097h,0c0h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,061h,0dfh,061h,0dfh,061h,0dfh			; tile 01h
	defb 061h,0dfh,061h,0dfh,061h,0dfh,061h,0dfh
	defb 000h,000h,0ffh,0bfh,0e0h,0bfh,0ffh,0a0h			; tile 02h
	defb 0ffh,0bfh,0ffh,0bfh,0e0h,0bfh,0ffh,0a0h
; A31Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_b5:
	defb 000h,000h,0f0h,0afh,0f0h,0afh,0d0h,0afh			; tile 00h
	defb 0f0h,0afh,0f0h,0afh,0d0h,0afh,0f0h,0afh
; A32Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_b6:
	defb 0c0h,040h,0c0h,040h,0c0h,040h,0e0h,060h			; tile 00h
	defb 0c0h,060h,0e0h,060h,0c0h,040h,0c0h,040h
; A33Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_b7:
	defb 06ah,015h,07fh,000h,07fh,000h,07fh,000h			; tile 00h
	defb 07fh,015h,07fh,015h,07fh,015h,07fh,015h
; A34Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_b8:
	defb 01bh,015h,01bh,015h,01bh,015h,019h,015h			; tile 00h
	defb 019h,015h,01bh,015h,01bh,015h,01bh,015h
; A35Ah. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_3_b9:
	defb 000h,000h,0ffh,0ffh,040h,040h,046h,0dfh			; tile 00h
	defb 002h,0fbh,062h,09bh,003h,0fbh,0ech,0eeh
; A36Ah. 12 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_ba:
	defb 000h,000h,000h,0efh,04fh,0ffh,0f0h,05fh			; tile 00h
	defb 0ffh,0b0h,050h,0ffh,0efh,04fh,0ffh,0efh
	defb 04fh,0ffh,0b0h,05fh,0ffh,0f0h,050h,0ffh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h
	defb 03fh,000h,0ffh,0b2h,080h,0ffh,0bfh,080h
	defb 0ffh,000h,0feh,001h,0feh,0feh,001h,000h			; tile 02h
	defb 0feh,0ffh,0feh,0feh,001h,000h,0feh,06dh
	defb 06ch,0feh,001h,000h,0feh,06dh,06ch,0feh
	defb 006h,005h,0ffh,0b6h,0b5h,0ffh,006h,005h			; tile 03h
	defb 0ffh,0b4h,0b6h,0ffh,0ffh,000h,000h,0a7h
	defb 0ffh,000h,0ffh,0ffh,000h,07fh,0ffh,000h
	defb 001h,0fdh,0ffh,0fdh,001h,0ffh,0ffh,0f0h			; tile 04h
	defb 0f0h,0ffh,00fh,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,020h,0ffh,0dfh,000h,0ffh,0ffh,01fh
	defb 003h,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,080h			; tile 05h
	defb 0f0h,0ffh,00fh,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,020h,0ffh,0dfh,000h,0ffh,0ffh,01fh
	defb 0d3h,0afh,0ffh,0ach,093h,0ffh,0f7h,0f7h			; tile 06h
	defb 0ffh,03fh,03ch,0fch,0ffh,003h,000h,0bfh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h
	defb 001h,000h,0feh,0fbh,000h,0feh,0ffh,000h			; tile 07h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,0c0h
	defb 0ffh,0ffh,000h,0ffh,0ffh,01fh,0f0h,0f0h			; tile 08h
	defb 01fh,0f3h,0f3h,01fh,0f0h,0f7h,01fh,0f3h
	defb 0f7h,03fh,0f1h,0d5h,03fh,0f1h,0f5h,03fh
	defb 0ffh,0ffh,03fh,0c0h,0c0h,0ffh,037h,03fh			; tile 09h
	defb 0ffh,017h,01fh,0ffh,011h,0dah,0ffh,017h
	defb 0dfh,0ffh,001h,0fah,0ffh,007h,0ffh,0ffh
	defb 0f0h,0f7h,01fh,0e0h,0e0h,01fh,0e0h,0e0h			; tile 0Ah
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 07fh,07fh,0c0h,07fh,07fh,0e0h,07fh,05fh			; tile 0Bh
	defb 0e0h,07fh,07fh,0e0h,07fh,07fh,0c0h,07fh
	defb 07fh,0c0h,07fh,07fh,0c0h,000h,000h,000h
; A48Ah. 9 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_c6:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh
	defb 000h,000h,087h,03fh,040h,084h,03fh,040h
	defb 0c0h,0bfh,000h,0c0h,03fh,01fh,080h,0bfh			; tile 01h
	defb 040h,097h,0bfh,057h,080h,0bfh,040h,05eh
	defb 03fh,09eh,0c0h,0bfh,000h,080h,0bfh,040h
	defb 0ceh,0c6h,031h,01fh,003h,0e0h,02bh,090h			; tile 02h
	defb 054h,02ch,090h,053h,02eh,090h,051h,02eh
	defb 090h,051h,01eh,080h,061h,0dch,0c0h,023h
	defb 02ch,090h,053h,00eh,090h,071h,0deh,0c0h			; tile 03h
	defb 021h,068h,0e0h,017h,06bh,0e3h,014h,06dh
	defb 067h,090h,0adh,0a7h,050h,0cdh,0c7h,030h
	defb 081h,03dh,042h,081h,03dh,042h,081h,03fh			; tile 04h
	defb 040h,081h,01fh,060h,080h,038h,040h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 084h,03fh,040h,084h,03fh,040h,084h,03fh			; tile 05h
	defb 040h,08eh,03fh,040h,001h,01fh,060h,000h
	defb 007h,018h,000h,003h,004h,000h,000h,003h
	defb 0cfh,0c7h,030h,01fh,003h,0e0h,02bh,090h			; tile 06h
	defb 054h,02ch,090h,053h,02eh,090h,051h,02eh
	defb 090h,051h,01eh,080h,061h,0dch,0c0h,023h
	defb 06bh,0e3h,014h,06dh,0e7h,010h,06dh,067h			; tile 07h
	defb 090h,0adh,0a7h,050h,0cdh,0c5h,032h,01eh
	defb 006h,0e1h,02fh,093h,050h,02bh,090h,054h
	defb 01fh,006h,0e1h,03fh,087h,040h,03fh,083h			; tile 08h
	defb 040h,01bh,080h,064h,084h,080h,07bh,040h
	defb 0e0h,01fh,000h,0f8h,007h,000h,0e6h,019h
; A562h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_cf:
	defb 0ffh,02fh,0d8h,0f6h,0efh,0d7h,0ffh,0ffh			; tile 00h
	defb 0c0h,0fch,03ch,0c3h,003h,000h,0fch,09fh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 0fdh,0dfh,031h,07eh,0ffh,0f2h,0ffh,0ffh			; tile 01h
	defb 000h,000h,000h,0ffh,0ffh,000h,000h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 07fh,09dh,066h,03fh,0efh,034h,0ffh,0efh			; tile 02h
	defb 037h,03ch,0efh,037h,0bfh,0efh,037h,0bfh
	defb 0efh,037h,0ffh,0eeh,0f7h,0ffh,028h,0f7h
	defb 09fh,0fbh,0fdh,0ffh,0fbh,0fch,0ffh,0eeh			; tile 03h
	defb 013h,000h,000h,0ffh,0ffh,000h,000h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 0bfh,0ffh,0bfh,0a2h,0ffh,0bfh,0bfh,0ffh			; tile 04h
	defb 0bfh,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh
	defb 040h,0bfh,0ffh,0dfh,0b9h,0ffh,0fbh,0fdh
	defb 0ffh,015h,00eh,0ffh,015h,00eh,0ffh,015h			; tile 05h
	defb 00eh,0ffh,017h,00ch,0ffh,037h,00fh,0d8h
	defb 037h,00fh,0ffh,037h,00fh,0ffh,017h,00fh
; A5F2h. 14 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_d5:
	defb 0f6h,0fbh,030h,0b7h,0dfh,017h,0b7h,0d8h			; tile 00h
	defb 010h,0b7h,0dfh,017h,0b0h,0dfh,010h,0f8h
	defb 0dfh,013h,0ffh,0dfh,010h,0bfh,0d7h,017h
	defb 0ffh,06dh,049h,0ffh,06dh,049h,0ffh,06dh			; tile 01h
	defb 049h,0ffh,0adh,089h,03fh,0edh,009h,07fh
	defb 0edh,089h,0ffh,0edh,009h,0ffh,0edh,0e9h
	defb 000h,000h,000h,0ffh,0dfh,040h,0ffh,0dfh			; tile 02h
	defb 040h,0ffh,0dfh,040h,0ffh,0dfh,040h,0f0h
	defb 0dfh,04fh,0ffh,0dfh,040h,0ffh,0dfh,040h
	defb 0d7h,0ffh,021h,0f7h,0ffh,001h,0f7h,0ffh			; tile 03h
	defb 001h,0ffh,007h,001h,0ffh,0ffh,0f9h,0ffh
	defb 047h,041h,0fbh,0dfh,049h,0ffh,0ffh,00dh
	defb 0ffh,0bfh,0bfh,011h,0efh,000h,0f5h,00bh			; tile 04h
	defb 0f4h,0fdh,0f7h,000h,0fdh,00bh,008h,0fdh
	defb 013h,010h,0fdh,0ffh,0fch,0fdh,0bfh,0bch
	defb 000h,000h,000h,010h,0efh,000h,0f7h,008h			; tile 05h
	defb 0f7h,0ffh,0f7h,000h,0ffh,008h,008h,0ffh
	defb 010h,010h,0ffh,0ffh,0ffh,0ffh,0a7h,0a7h
	defb 000h,000h,000h,008h,0f7h,000h,0ffh,004h			; tile 06h
	defb 0fbh,0ffh,0ffh,004h,0ffh,004h,004h,0ffh
	defb 004h,004h,0ffh,0ffh,0ffh,000h,000h,000h
	defb 000h,000h,000h,000h,080h,000h,0c0h,040h			; tile 07h
	defb 080h,0c0h,0c0h,000h,0c0h,000h,000h,0c0h
	defb 000h,000h,080h,080h,080h,000h,000h,000h
	defb 005h,0ffh,004h,0fdh,0ffh,004h,0fdh,007h			; tile 08h
	defb 004h,035h,0cfh,004h,0e5h,01fh,0e4h,0fdh
	defb 0e7h,004h,0fdh,01fh,01ch,0fdh,037h,034h
	defb 005h,0ffh,004h,0fdh,0ffh,004h,0fdh,007h			; tile 09h
	defb 004h,0c5h,03fh,004h,095h,06fh,094h,0fdh
	defb 09fh,004h,0fdh,067h,064h,0fdh,0c7h,0c4h
	defb 000h,000h,000h,008h,0f7h,000h,0ffh,004h			; tile 0Ah
	defb 0fbh,0ffh,0ffh,004h,0ffh,004h,004h,0feh
	defb 004h,005h,0feh,0feh,0ffh,0feh,0feh,0ffh
	defb 000h,0feh,001h,0feh,0feh,001h,0feh,000h			; tile 0Bh
	defb 001h,008h,0f6h,001h,0feh,004h,0fbh,0feh
	defb 0feh,005h,0feh,004h,005h,0feh,004h,005h
	defb 0fdh,0ffh,004h,025h,0dfh,004h,0edh,017h			; tile 0Ch
	defb 0ech,0fdh,0efh,004h,0fdh,017h,014h,0fdh
	defb 027h,024h,0fdh,0ffh,0fch,0fdh,0b7h,0b4h
	defb 000h,0feh,001h,008h,0feh,009h,0feh,004h			; tile 0Dh
	defb 0fbh,0feh,0feh,005h,0feh,004h,005h,0feh
	defb 004h,005h,0feh,0feh,0ffh,0feh,06ch,06dh
; A742h. 8 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_e3:
	defb 000h,000h,000h,0f0h,0afh,0ffh,0f0h,0afh			; tile 00h
	defb 0ffh,0d0h,0afh,0ffh,0f0h,0afh,0ffh,0f7h
	defb 0afh,0feh,0d7h,0afh,0fch,0f7h,0afh,0fdh
	defb 000h,000h,000h,060h,0dfh,0dfh,060h,0d0h			; tile 01h
	defb 0dfh,060h,0dfh,0dfh,060h,0dfh,0dfh,0dfh
	defb 0ffh,07ch,0dfh,0ffh,0f8h,0ffh,0dfh,0d0h
	defb 000h,000h,000h,061h,0dfh,0dfh,061h,0dfh			; tile 02h
	defb 0dfh,061h,0dfh,0dfh,061h,0dfh,0dfh,0dfh
	defb 0ffh,07fh,0dfh,0ffh,07dh,0ffh,0dfh,0d9h
	defb 0f7h,0afh,0feh,0d7h,02fh,07ch,0f7h,02fh			; tile 03h
	defb 07dh,0f7h,0afh,0ffh,0d7h,0aeh,0feh,0f7h
	defb 0aeh,0feh,0f7h,0aeh,0feh,0d7h,0aeh,0feh
	defb 0dfh,0ffh,07ch,0dfh,0ffh,0f8h,0ffh,0dfh			; tile 04h
	defb 0d0h,0ffh,0dfh,0c1h,000h,0ffh,0ffh,07fh
	defb 080h,0ffh,040h,0bfh,0ffh,040h,0b8h,0efh
	defb 0dfh,0ffh,07fh,0dfh,0ffh,07dh,0ffh,0dfh			; tile 05h
	defb 0d9h,0ffh,0dfh,0d1h,007h,0ffh,0fbh,0ffh
	defb 007h,0ffh,00bh,0f7h,0ffh,00bh,0f7h,0dfh
	defb 0ffh,0dfh,0c1h,000h,0ffh,0ffh,07fh,080h			; tile 06h
	defb 0ffh,040h,0bfh,0ffh,040h,0b8h,0efh,040h
	defb 0bfh,0ffh,040h,0a2h,0ffh,040h,0bfh,0ffh
	defb 0ffh,0dfh,0d1h,007h,0ffh,0fbh,0ffh,007h			; tile 07h
	defb 0ffh,00bh,0f7h,0ffh,02bh,0f7h,0ffh,029h
	defb 0f7h,0ffh,009h,0f7h,0ffh,009h,0f7h,0ffh
; A802h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_eb:
	defb 07fh,000h,080h,040h,03fh,080h,063h,01ch			; tile 00h
	defb 080h,0e7h,0dbh,0c3h,075h,06dh,0a6h,075h
	defb 0efh,0a6h,0f7h,0aeh,065h,0f7h,0aeh,0e7h
	defb 053h,03ch,080h,071h,01eh,080h,0e1h,0deh			; tile 01h
	defb 0c0h,077h,068h,0a0h,077h,0ebh,0a3h,0f5h
	defb 0adh,066h,0f5h,0afh,0e6h,0f7h,0ceh,0c5h
	defb 077h,06bh,0a3h,075h,0edh,0a6h,0f5h,0afh			; tile 02h
	defb 066h,0f7h,0aeh,0e5h,0f7h,0ceh,0c7h,0e7h
	defb 01fh,007h,053h,03fh,083h,054h,03bh,080h
; A84Ah. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_ee:
	defb 0efh,0ffh,0b0h,0ffh,0ffh,0bfh,0dfh,070h			; tile 00h
	defb 09fh,08fh,0ffh,08fh,010h,0ffh,08fh,001h
	defb 001h,080h,07fh,001h,080h,063h,01dh,080h
	defb 0efh,0ffh,0b0h,0efh,0ffh,0b0h,0ffh,0ffh			; tile 01h
	defb 0afh,0f0h,0ffh,0afh,05fh,0ffh,0a0h,001h
	defb 001h,080h,07fh,001h,080h,063h,01dh,080h
; A87Ah. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_f0:
	defb 000h,000h,000h,000h,01fh,01fh,05fh,020h			; tile 00h
	defb 060h,060h,01fh,0ffh,0e0h,01fh,0e0h,060h
	defb 07fh,020h,01fh,03fh,01fh,000h,000h,000h
	defb 000h,000h,000h,040h,0ffh,0ffh,0efh,050h			; tile 01h
	defb 070h,030h,08fh,07fh,070h,08fh,070h,070h
	defb 0ffh,050h,0efh,0ffh,0efh,050h,0ffh,0f0h
; A8AAh. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_f2:
	defb 000h,000h,000h,000h,03fh,03fh,040h,03fh			; tile 00h
	defb 060h,0e0h,01fh,0ffh,0c0h,000h,0ffh,0ffh
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h
; A8C2h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_f3:
	defb 0feh,007h,002h,0feh,0efh,0eah,0feh,00fh			; tile 00h
	defb 0fah,00dh,0f6h,000h,000h,000h,0ffh,000h
	defb 058h,058h,000h,000h,000h,000h,080h,080h
	defb 0feh,0feh,0ffh,000h,0feh,001h,0feh,000h			; tile 01h
	defb 001h,0feh,0deh,0dfh,0eeh,010h,0efh,010h
	defb 0feh,001h,0feh,010h,001h,0feh,010h,001h
; A8F2h. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_3_f5:
	defb 000h,000h,000h,080h,080h,080h,0c0h,000h			; tile 00h
	defb 0c0h,0c0h,0c0h,0c0h,000h,0c0h,0c0h,03fh
	defb 000h,0c0h,080h,0bfh,040h,080h,0bfh,040h
; A90Ah. 1 tile of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_2_01:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00000001
; A912h. 7 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_2_02:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %10000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %00000001			; tile 01h
	defb %00000001
	defb %00000001
	defb %00000001
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; tile 02h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00000010
	defb %00000000			; tile 03h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %10000000
	defb %10000000			; tile 04h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %10100000			; tile 05h
	defb %10100000
	defb %11000000
	defb %01000000
	defb %10000000
	defb %10000000
	defb %00000000
	defb %00000000
	defb %01001000			; tile 06h
	defb %10010000
	defb %00100000
	defb %01000000
	defb %10000000
	defb %00000000
	defb %00000000
	defb %00000000
; A94Ah. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_intro_2_09:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00000010
	defb %00000010
	defb %00000010			; tile 01h
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000010
	defb %10000001			; tile 02h
	defb %00000001
	defb %00000000
	defb %00000000
	defb %00000011
	defb %00000010
	defb %00000001
	defb %00000001
	defb %10100000			; tile 03h
	defb %10100000
	defb %01000000
	defb %01000000
	defb %10000000
	defb %10000000
	defb %00000000
	defb %00000000
	defb %00001010			; tile 04h
	defb %00001010
	defb %00000101
	defb %00000101
	defb %00000010
	defb %00000010
	defb %00000001
	defb %00000001
; A972h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_0e:
	defb 000h,000h,000h,000h,000h,080h,000h,080h			; tile 00h
	defb 000h,040h,000h,040h,020h,000h,020h,000h
	defb 000h,000h,000h,000h,000h,040h,000h,040h			; tile 01h
	defb 000h,080h,000h,080h,000h,000h,000h,000h
; A992h. 19 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_10:
	defb 029h,020h,029h,020h,029h,020h,029h,020h			; tile 00h
	defb 029h,020h,029h,020h,029h,020h,029h,020h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,0fch,060h
	defb 000h,010h,000h,010h,000h,008h,000h,008h			; tile 02h
	defb 000h,004h,000h,004h,002h,000h,002h,001h
	defb 000h,002h,000h,002h,000h,004h,000h,004h			; tile 03h
	defb 000h,008h,000h,008h,010h,000h,010h,000h
	defb 020h,090h,020h,098h,021h,094h,020h,092h			; tile 04h
	defb 020h,092h,020h,092h,03ch,082h,022h,090h
	defb 020h,000h,020h,000h,040h,000h,040h,000h			; tile 05h
	defb 080h,080h,080h,080h,000h,000h,000h,000h
	defb 050h,010h,0a0h,040h,020h,000h,040h,000h			; tile 06h
	defb 080h,000h,000h,000h,000h,000h,000h,000h
	defb 041h,09ch,041h,094h,041h,0dch,022h,0b0h			; tile 07h
	defb 03ch,09ah,020h,092h,020h,092h,020h,092h
	defb 001h,000h,002h,000h,004h,001h,008h,002h			; tile 08h
	defb 010h,004h,021h,008h,042h,010h,084h,020h
	defb 010h,001h,078h,069h,010h,002h,0f0h,00ch			; tile 09h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,000h,000h			; tile 0Ah
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,03fh			; tile 0Bh
	defb 042h,020h,084h,010h,008h,004h,011h,00eh
	defb 080h,000h,000h,000h,000h,000h,000h,000h			; tile 0Ch
	defb 000h,0f8h,008h,004h,008h,004h,010h,082h
	defb 002h,000h,001h,000h,001h,000h,000h,000h			; tile 0Dh
	defb 001h,03fh,020h,041h,020h,041h,010h,082h
	defb 000h,000h,000h,000h,000h,000h,000h,0f8h			; tile 0Eh
	defb 084h,008h,042h,010h,021h,040h,010h,0e0h
	defb 004h,000h,008h,000h,008h,000h,010h,000h			; tile 0Fh
	defb 010h,001h,021h,002h,021h,004h,042h,008h
	defb 010h,082h,008h,0feh,048h,001h,044h,03fh			; tile 10h
	defb 024h,000h,024h,000h,014h,00fh,012h,000h
	defb 040h,000h,020h,000h,020h,000h,010h,000h			; tile 11h
	defb 010h,000h,008h,080h,008h,040h,084h,020h
	defb 002h,001h,001h,000h,000h,000h,000h,000h			; tile 12h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; AAC2h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_23:
	defb 000h,001h,000h,002h,001h,004h,002h,008h			; tile 00h
	defb 005h,011h,00ah,022h,015h,045h,02ah,08ah
	defb 000h,000h,003h,003h,006h,007h,008h,002h			; tile 01h
	defb 00ch,001h,002h,004h,000h,003h,000h,000h
	defb 001h,009h,001h,005h,000h,004h,000h,002h			; tile 02h
	defb 000h,001h,000h,000h,000h,000h,000h,000h
; AAF2h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_26:
	defb 009h,020h,009h,020h,009h,020h,009h,020h			; tile 00h
	defb 009h,020h,009h,020h,009h,020h,009h,020h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,0e0h,000h,038h,0f8h
; AB12h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_28:
	defb 000h,001h,000h,000h,004h,000h,00ah,000h			; tile 00h
	defb 035h,00ah,0c0h,000h,01bh,01fh,064h,060h
	defb 004h,000h,005h,001h,009h,001h,00ah,002h			; tile 01h
	defb 00ah,003h,01ah,003h,00ah,003h,00ah,002h
	defb 000h,080h,000h,040h,000h,040h,080h,020h			; tile 02h
	defb 080h,020h,040h,010h,0c0h,090h,0e0h,0c8h
; AB42h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_2b:
	defb 060h,048h,060h,048h,060h,048h,060h,048h			; tile 00h
	defb 060h,048h,060h,048h,060h,048h,0e0h,0c8h
; AB52h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_2c:
	defb 014h,00bh,00fh,000h,000h,000h,000h,000h			; tile 00h
	defb 080h,080h,080h,080h,000h,000h,000h,000h
; AB62h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_2d:
	defb 06ah,02ah,0cah,04ah,0d4h,054h,094h,094h			; tile 00h
	defb 0a8h,0a8h,028h,028h,050h,050h,050h,050h
	defb 0ach,0a9h,0a6h,0a5h,056h,054h,053h,052h			; tile 01h
	defb 02bh,02ah,029h,029h,015h,015h,014h,014h
	defb 060h,010h,040h,016h,046h,019h,049h,010h			; tile 02h
	defb 029h,006h,019h,000h,006h,000h,000h,000h
; AB92h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_30:
	defb 092h,000h,0dah,024h,024h,000h,0b0h,048h			; tile 00h
	defb 048h,000h,048h,000h,0a0h,050h,090h,000h
	defb 0e0h,080h,080h,0a0h,0a0h,080h,0a0h,080h			; tile 01h
	defb 040h,000h,080h,000h,000h,000h,000h,000h
	defb 00ah,000h,00ah,000h,006h,000h,005h,000h			; tile 02h
	defb 003h,000h,002h,001h,000h,000h,000h,000h
; ABC2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_33:
	defb 042h,024h,041h,03ch,021h,092h,020h,092h			; tile 00h
	defb 010h,049h,090h,049h,088h,024h,0c8h,0a7h
; ABD2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_34:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,001h,000h,000h,001h,001h,001h
; ABE2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_35:
	defb 000h,080h,080h,0c0h,000h,040h,080h,020h			; tile 00h
	defb 040h,020h,000h,0a0h,0a0h,040h,000h,000h
; ABF2h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_intro_2_36:
	defb 008h,020h,008h,020h,010h,020h,010h,041h			; tile 00h
	defb 020h,041h,041h,07fh,000h,000h,000h,000h
	defb 020h,008h,020h,008h,010h,008h,010h,004h			; tile 01h
	defb 008h,004h,004h,0fch,000h,000h,000h,000h
	defb 092h,020h,092h,021h,092h,020h,092h,020h			; tile 02h
	defb 092h,020h,082h,03ch,090h,022h,09eh,061h
; AC22h. 55 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_2_39:
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,0ffh			; tile 00h
	defb 000h,000h,000h,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,080h,040h,040h,080h,030h,030h
	defb 0fch,0fch,003h,000h,000h,000h,000h,0ffh			; tile 01h
	defb 000h,000h,000h,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,080h,000h,040h,080h,000h,020h			; tile 02h
	defb 080h,080h,0b0h,000h,080h,0c8h,020h,0c0h
	defb 0a4h,000h,0c0h,0a2h,000h,0c2h,0a1h,000h
	defb 080h,01ch,000h,080h,026h,004h,09ch,043h			; tile 03h
	defb 002h,094h,041h,000h,0dch,041h,000h,0a0h
	defb 022h,000h,098h,01ch,000h,080h,000h,000h
	defb 000h,00eh,000h,000h,011h,000h,00eh,020h			; tile 04h
	defb 000h,00ah,0a0h,080h,0bfh,060h,040h,0b0h
	defb 01fh,02eh,0ach,00eh,020h,0a0h,000h,020h
	defb 0c2h,0a0h,000h,0c2h,0a0h,000h,0c2h,0a0h			; tile 05h
	defb 000h,0c2h,0a0h,000h,0dfh,0a0h,000h,0c2h
	defb 0bdh,01dh,0c2h,0a0h,000h,0c2h,0a0h,000h
	defb 000h,080h,000h,000h,040h,000h,040h,020h			; tile 06h
	defb 000h,040h,010h,000h,0f0h,008h,010h,050h
	defb 0ach,0b8h,050h,004h,010h,050h,004h,010h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 07h
	defb 000h,000h,00fh,000h,000h,010h,000h,006h
	defb 028h,008h,011h,048h,008h,081h,0f4h,004h
	defb 0a0h,003h,023h,0a0h,004h,024h,020h,0c4h			; tile 08h
	defb 024h,0a0h,004h,024h,0a0h,003h,023h,0a0h
	defb 000h,020h,0a0h,00eh,020h,0a0h,011h,020h
	defb 0c0h,0bbh,005h,0d0h,0a7h,002h,0d0h,0a6h			; tile 09h
	defb 002h,0d0h,0a6h,002h,0d0h,0a5h,001h,0d0h
	defb 0a4h,000h,0d0h,0a4h,000h,0c0h,0beh,000h
	defb 050h,084h,090h,050h,024h,030h,050h,0a4h			; tile 0Ah
	defb 030h,010h,064h,030h,010h,0c4h,0f0h,010h
	defb 024h,010h,010h,024h,010h,010h,024h,010h
	defb 000h,00dh,000h,000h,011h,000h,013h,000h			; tile 0Bh
	defb 010h,00ch,000h,000h,010h,003h,002h,000h
	defb 0fdh,0ech,010h,005h,004h,000h,0fdh,0ech
	defb 000h,003h,000h,080h,070h,000h,07ch,080h			; tile 0Ch
	defb 000h,043h,0b0h,000h,040h,0fch,0b4h,040h
	defb 04bh,000h,066h,02eh,040h,06dh,029h,040h
	defb 000h,000h,000h,000h,080h,000h,080h,000h			; tile 0Dh
	defb 080h,000h,000h,000h,0e0h,000h,060h,090h
	defb 000h,010h,051h,081h,050h,051h,081h,050h
	defb 040h,00bh,003h,0b2h,004h,030h,050h,005h			; tile 0Eh
	defb 050h,0a8h,006h,0a0h,054h,004h,040h,0a0h
	defb 009h,080h,040h,012h,000h,080h,024h,000h
	defb 08eh,020h,000h,08ah,020h,000h,0aeh,021h			; tile 0Fh
	defb 001h,0b0h,015h,024h,0ach,00eh,020h,0a0h
	defb 004h,024h,0a0h,003h,023h,0a0h,000h,020h
	defb 0d0h,0a5h,000h,0d0h,0a4h,000h,0d0h,0a5h			; tile 10h
	defb 001h,0d0h,0a7h,002h,0d0h,0a7h,002h,0d0h
	defb 0a7h,002h,0d0h,0a5h,000h,0d0h,0a5h,000h
	defb 010h,0a4h,010h,010h,064h,010h,010h,0e4h			; tile 11h
	defb 0d0h,000h,0f6h,008h,030h,00dh,010h,0e0h
	defb 0f6h,009h,0b4h,0a9h,010h,0b4h,0a9h,010h
	defb 011h,080h,080h,011h,081h,080h,010h,083h			; tile 12h
	defb 080h,010h,085h,080h,010h,085h,080h,010h
	defb 085h,080h,014h,089h,080h,014h,089h,080h
	defb 040h,016h,069h,009h,0e9h,020h,07fh,009h			; tile 13h
	defb 040h,069h,01fh,036h,060h,01eh,030h,066h
	defb 019h,031h,040h,018h,010h,043h,0fbh,000h
	defb 010h,0feh,001h,090h,041h,051h,06fh,090h			; tile 14h
	defb 000h,096h,063h,070h,094h,045h,051h,090h
	defb 06fh,07bh,094h,043h,050h,0f0h,0f5h,001h
	defb 000h,000h,000h,000h,0c0h,000h,030h,02fh			; tile 15h
	defb 010h,080h,030h,000h,003h,0bch,014h,002h
	defb 0b8h,010h,08ah,034h,010h,08bh,034h,010h
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h			; tile 16h
	defb 000h,020h,060h,040h,0a0h,020h,000h,080h
	defb 020h,000h,080h,020h,000h,080h,020h,000h
	defb 00dh,060h,00ch,092h,050h,000h,004h,029h			; tile 17h
	defb 000h,018h,04ah,000h,010h,084h,000h,020h
	defb 009h,000h,040h,012h,000h,080h,024h,000h
	defb 007h,007h,038h,000h,010h,030h,000h,00fh			; tile 18h
	defb 020h,020h,02eh,006h,020h,028h,001h,020h
	defb 029h,000h,020h,029h,000h,020h,029h,000h
	defb 0a0h,000h,020h,020h,0c0h,020h,0a0h,000h			; tile 19h
	defb 020h,0a0h,000h,020h,0a0h,000h,020h,0a0h
	defb 00fh,021h,0a0h,015h,024h,08eh,020h,000h
	defb 0d0h,0a5h,000h,0d0h,0a5h,000h,0d0h,0a5h			; tile 1Ah
	defb 000h,0d0h,0a5h,000h,0d0h,0a5h,000h,0d0h
	defb 0a5h,000h,0d0h,0a6h,002h,0d0h,0a7h,000h
	defb 0b4h,0a9h,010h,0b4h,0a9h,010h,0a0h,0b6h			; tile 1Bh
	defb 008h,0e0h,0f4h,000h,020h,014h,000h,000h
	defb 0fch,000h,010h,024h,010h,010h,0a4h,010h
	defb 000h,002h,002h,000h,002h,002h,000h,002h			; tile 1Ch
	defb 002h,000h,002h,002h,000h,002h,002h,000h
	defb 000h,003h,040h,07ah,006h,0b0h,0b2h,00bh
	defb 014h,089h,080h,004h,091h,080h,004h,091h			; tile 1Dh
	defb 080h,004h,091h,080h,003h,0a4h,080h,002h
	defb 028h,088h,002h,0b8h,0d8h,002h,045h,025h
	defb 044h,01fh,01bh,036h,040h,03fh,048h,038h			; tile 1Eh
	defb 032h,068h,009h,023h,028h,0ddh,057h,028h
	defb 088h,002h,016h,0a0h,01fh,024h,0dfh,05bh
	defb 098h,06fh,077h,01bh,000h,0ffh,085h,044h			; tile 1Fh
	defb 051h,085h,044h,051h,085h,044h,050h,005h
	defb 0c4h,0d0h,01ah,001h,0feh,009h,0a8h,0a0h
	defb 008h,0a4h,000h,089h,022h,001h,088h,062h			; tile 20h
	defb 040h,088h,062h,040h,014h,041h,000h,014h
	defb 041h,000h,014h,041h,000h,012h,060h,020h
	defb 060h,021h,000h,0a0h,062h,080h,001h,004h			; tile 21h
	defb 060h,000h,06bh,090h,094h,092h,000h,088h
	defb 0a1h,010h,090h,0d2h,000h,0b0h,094h,000h
	defb 001h,068h,000h,092h,050h,000h,004h,029h			; tile 22h
	defb 000h,018h,04ah,000h,090h,084h,000h,020h
	defb 049h,000h,040h,052h,000h,080h,024h,000h
	defb 096h,061h,000h,0deh,061h,000h,0b0h,022h			; tile 23h
	defb 000h,09ah,03ch,000h,092h,020h,000h,090h
	defb 023h,003h,080h,07ch,07ch,000h,0ffh,000h
	defb 08ah,024h,004h,0aeh,021h,001h,0b0h,011h			; tile 24h
	defb 020h,0ach,00eh,020h,0bfh,000h,03fh,01fh
	defb 0e0h,0e0h,000h,020h,020h,000h,0ffh,000h
	defb 0d0h,0a6h,000h,0d0h,0a7h,000h,0d0h,0a6h			; tile 25h
	defb 000h,0d0h,0a6h,000h,0d8h,0a7h,008h,0d9h
	defb 0a6h,000h,0d0h,0a7h,000h,054h,035h,081h
	defb 011h,0a5h,010h,012h,0e6h,050h,014h,0a4h			; tile 26h
	defb 010h,019h,0adh,012h,052h,0beh,048h,075h
	defb 0ach,008h,04ah,0edh,011h,0b4h,092h,002h
	defb 020h,024h,00eh,040h,040h,009h,0b0h,080h			; tile 27h
	defb 004h,018h,0e0h,0e3h,007h,0d0h,0d0h,015h
	defb 0e7h,000h,000h,015h,010h,000h,015h,0f0h
	defb 002h,041h,0a1h,001h,040h,020h,001h,01fh			; tile 28h
	defb 05eh,043h,060h,0a0h,0c5h,05ah,09ah,045h
	defb 040h,000h,048h,062h,022h,048h,057h,015h
	defb 020h,083h,000h,020h,05fh,01fh,090h,06fh			; tile 29h
	defb 02ch,032h,045h,021h,012h,0edh,0a9h,03bh
	defb 044h,029h,0a2h,02dh,000h,0a3h,07ch,054h
	defb 001h,0f0h,000h,001h,0feh,0feh,002h,0f1h			; tile 2Ah
	defb 001h,013h,028h,021h,012h,0e9h,0e1h,037h
	defb 0c8h,025h,011h,06dh,040h,0f1h,005h,000h
	defb 012h,061h,021h,021h,086h,000h,065h,0ach			; tile 2Bh
	defb 000h,031h,086h,000h,029h,084h,004h,028h
	defb 095h,014h,044h,012h,010h,044h,011h,011h
	defb 0c1h,088h,010h,0f2h,060h,000h,064h,091h			; tile 2Ch
	defb 000h,048h,0f2h,020h,020h,0f4h,000h,0e0h
	defb 029h,000h,080h,072h,000h,0c0h,064h,000h
	defb 000h,019h,038h,007h,007h,038h,004h,000h			; tile 2Dh
	defb 000h,005h,000h,000h,005h,000h,000h,001h
	defb 004h,000h,000h,007h,003h,000h,007h,000h
	defb 0ffh,000h,000h,0ffh,0ffh,000h,07fh,000h			; tile 2Eh
	defb 07fh,0ffh,010h,000h,010h,07fh,06fh,0ffh
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h
	defb 0ffh,000h,000h,0fch,0fch,003h,0ffh,000h			; tile 2Fh
	defb 0ffh,0ffh,084h,000h,084h,0ffh,07bh,0ffh
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h
	defb 055h,035h,080h,001h,07fh,080h,0d8h,001h			; tile 30h
	defb 0c8h,0f1h,001h,020h,052h,082h,080h,0c6h
	defb 012h,004h,00ah,012h,008h,002h,0e2h,010h
	defb 028h,024h,005h,0d1h,04ch,00ah,0a1h,088h			; tile 31h
	defb 00bh,041h,010h,012h,000h,010h,071h,000h
	defb 00fh,09fh,000h,000h,090h,09fh,000h,060h
	defb 000h,005h,010h,080h,0a7h,048h,001h,002h			; tile 32h
	defb 0aah,001h,0a0h,048h,001h,000h,01ch,001h
	defb 000h,0f2h,041h,000h,052h,0f3h,000h,00ch
	defb 050h,042h,002h,051h,063h,002h,068h,062h			; tile 33h
	defb 002h,048h,052h,002h,074h,053h,003h,064h
	defb 049h,001h,05ah,0edh,0a5h,052h,0c4h,080h
	defb 0a0h,029h,000h,023h,0a8h,000h,002h,0a8h			; tile 34h
	defb 000h,077h,098h,0a1h,052h,0bdh,0a9h,052h
	defb 094h,080h,07bh,094h,0a9h,042h,014h,000h
	defb 001h,025h,000h,0f1h,005h,000h,010h,0c5h			; tile 35h
	defb 000h,0fbh,006h,0e1h,012h,0efh,0e5h,0d2h
	defb 00ah,0c0h,037h,00ah,025h,010h,00ah,000h
	defb 042h,010h,010h,022h,070h,010h,044h,011h			; tile 36h
	defb 010h,0c5h,011h,050h,088h,072h,030h,0cbh
	defb 002h,040h,091h,044h,080h,096h,004h,000h
; B14Ah. 63 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_2_70:
	defb 041h,098h,000h,0c2h,090h,000h,04ch,031h			; tile 00h
	defb 020h,08ch,073h,040h,0c2h,034h,020h,041h
	defb 03ch,020h,04ah,030h,020h,044h,030h,020h
	defb 000h,000h,000h,080h,000h,000h,0c0h,000h			; tile 01h
	defb 000h,07fh,020h,01fh,0a0h,00fh,020h,020h
	defb 00bh,020h,0a0h,008h,020h,0e0h,008h,020h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,000h,000h,0ffh,000h,003h,0e3h,05ch
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 03h
	defb 000h,0c0h,040h,080h,000h,0f8h,000h,000h
	defb 0a7h,0a0h,000h,0ffh,000h,0ffh,0ffh,000h
	defb 001h,000h,001h,0ffh,0ffh,000h,003h,008h			; tile 04h
	defb 000h,000h,00bh,000h,003h,0cfh,000h,000h
	defb 032h,000h,000h,00ah,000h,000h,0feh,0f8h
	defb 000h,010h,010h,0ffh,0ffh,000h,04ah,014h			; tile 05h
	defb 010h,04ah,014h,010h,042h,0fch,000h,00ah
	defb 0b0h,010h,014h,040h,000h,010h,040h,000h
	defb 04dh,0f6h,0b2h,0c2h,0dah,000h,001h,0ffh			; tile 06h
	defb 0dah,000h,0c2h,098h,001h,0dah,0bch,042h
	defb 0c2h,080h,042h,0e7h,0bdh,066h,0dah,080h
	defb 028h,0dfh,0d5h,0a8h,00ah,000h,068h,09fh			; tile 07h
	defb 094h,02ah,088h,000h,01fh,0e8h,0a0h,089h
	defb 028h,000h,041h,0beh,0a6h,029h,008h,000h
	defb 005h,0feh,0eah,005h,014h,000h,005h,0feh			; tile 08h
	defb 00ah,015h,004h,000h,0feh,004h,000h,024h
	defb 005h,000h,020h,0dfh,0d9h,0e5h,004h,000h
	defb 02ah,088h,080h,054h,090h,080h,0a8h,020h			; tile 09h
	defb 000h,011h,06eh,02eh,021h,088h,008h,041h
	defb 0a8h,0a8h,081h,028h,028h,002h,0a8h,0a8h
	defb 080h,020h,000h,081h,020h,000h,081h,020h			; tile 0Ah
	defb 000h,002h,078h,038h,002h,078h,008h,004h
	defb 06dh,020h,000h,005h,070h,080h,0a6h,028h
	defb 0a0h,009h,021h,023h,048h,020h,022h,049h			; tile 0Bh
	defb 021h,022h,089h,021h,023h,088h,020h,0a0h
	defb 008h,020h,0a0h,008h,020h,05ch,0a0h,000h
	defb 000h,088h,018h,0c7h,00ch,018h,054h,098h			; tile 0Ch
	defb 008h,054h,098h,008h,0d4h,030h,020h,014h
	defb 090h,000h,014h,090h,000h,014h,090h,000h
	defb 000h,0a0h,0a0h,0ffh,000h,000h,000h,0f0h			; tile 0Dh
	defb 080h,03ch,080h,03ch,040h,0aah,060h,042h
	defb 0a8h,062h,040h,0b2h,0c0h,000h,0e2h,0a0h
	defb 000h,040h,048h,0e0h,020h,008h,028h,048h			; tile 0Eh
	defb 040h,028h,048h,040h,028h,048h,040h,028h
	defb 048h,040h,028h,048h,040h,028h,048h,040h
	defb 080h,075h,0f1h,00fh,054h,050h,010h,046h			; tile 0Fh
	defb 042h,020h,052h,052h,09fh,09fh,060h,020h
	defb 052h,052h,0dfh,0dfh,020h,010h,040h,040h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 10h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 048h,030h,010h,048h,030h,010h,0cfh,074h			; tile 11h
	defb 010h,044h,010h,000h,0eeh,052h,000h,042h
	defb 018h,010h,042h,018h,010h,0f6h,049h,001h
	defb 042h,0ffh,0bdh,03ch,0feh,080h,03ch,0c3h			; tile 12h
	defb 0c3h,024h,080h,080h,03ch,0e7h,0c3h,080h
	defb 000h,000h,080h,00eh,000h,000h,0ffh,0f5h
	defb 013h,0ebh,0ech,00fh,000h,000h,010h,0efh			; tile 13h
	defb 0efh,010h,007h,000h,020h,0dfh,0d7h,023h
	defb 008h,000h,022h,010h,000h,044h,0bbh,0aah
	defb 0f2h,0f5h,00dh,0ech,000h,000h,010h,0efh			; tile 14h
	defb 0efh,010h,0c0h,000h,008h,0f7h,0d7h,088h
	defb 020h,000h,088h,011h,000h,044h,0bbh,0aah
	defb 05fh,0aah,000h,082h,028h,028h,05eh,0a9h			; tile 15h
	defb 000h,004h,0a9h,0a8h,004h,0bbh,0bah,004h
	defb 001h,000h,008h,0c2h,000h,009h,0f6h,0b4h
	defb 081h,0d4h,078h,081h,0b5h,038h,0fah,075h			; tile 16h
	defb 002h,020h,04dh,000h,000h,0fdh,0a8h,081h
	defb 065h,000h,080h,004h,070h,080h,0e4h,068h
	defb 0a0h,00ah,022h,080h,0bdh,042h,0bfh,042h			; tile 17h
	defb 085h,022h,0dfh,09dh,0a2h,04bh,001h,084h
	defb 0bdh,042h,0a0h,008h,020h,0a0h,008h,020h
	defb 014h,090h,000h,01fh,0f0h,0e0h,0d4h,018h			; tile 18h
	defb 0c8h,014h,0fbh,000h,0d4h,018h,008h,02fh
	defb 080h,010h,014h,0f0h,060h,014h,090h,000h
	defb 000h,0bch,080h,0ebh,000h,00bh,01dh,0a0h			; tile 19h
	defb 0a1h,003h,0fch,000h,009h,0a0h,0a9h,0ffh
	defb 000h,000h,00dh,0a0h,0adh,003h,0a0h,0a3h
	defb 028h,048h,040h,028h,048h,040h,028h,048h			; tile 1Ah
	defb 040h,0a8h,048h,040h,078h,008h,000h,0f0h
	defb 000h,008h,028h,048h,040h,028h,048h,040h
	defb 00fh,054h,050h,000h,054h,050h,080h,074h			; tile 1Bh
	defb 0f0h,060h,004h,060h,01fh,004h,01bh,000h
	defb 0c0h,000h,000h,03fh,000h,000h,000h,000h
	defb 01fh,001h,012h,010h,002h,010h,020h,002h			; tile 1Ch
	defb 020h,0c0h,006h,0c0h,000h,00ah,000h,000h
	defb 032h,000h,002h,0c3h,000h,000h,003h,000h
	defb 0dbh,065h,020h,049h,026h,022h,048h,006h			; tile 1Dh
	defb 004h,048h,002h,000h,04ah,081h,080h,00ah
	defb 0f1h,090h,002h,0fdh,000h,048h,01ah,010h
	defb 084h,004h,00ah,000h,0fah,0f0h,080h,00ah			; tile 1Eh
	defb 000h,08ah,01fh,011h,044h,019h,019h,040h
	defb 02ah,02ah,040h,0ffh,080h,000h,0b4h,014h
	defb 044h,012h,000h,044h,022h,000h,048h,0b7h			; tile 1Fh
	defb 095h,048h,0a2h,080h,04fh,0a2h,085h,049h
	defb 0a6h,084h,02ah,0e4h,004h,047h,0a7h,080h
	defb 044h,090h,001h,044h,089h,000h,024h,0dbh			; tile 20h
	defb 052h,025h,08bh,002h,0e4h,08bh,043h,024h
	defb 0cah,042h,0a8h,04fh,040h,0c6h,0c8h,000h
	defb 08dh,082h,040h,008h,056h,014h,011h,066h			; tile 21h
	defb 022h,051h,0c4h,000h,091h,004h,000h,021h
	defb 08bh,080h,008h,0fch,000h,020h,04ch,040h
	defb 080h,0d4h,078h,080h,085h,008h,070h,0f6h			; tile 22h
	defb 000h,004h,09eh,002h,084h,069h,000h,0f4h
	defb 012h,000h,010h,024h,000h,014h,058h,000h
	defb 0a0h,008h,000h,0a0h,008h,000h,0a0h,09fh			; tile 23h
	defb 017h,020h,0bfh,007h,000h,0a8h,000h,000h
	defb 0a4h,000h,000h,0e2h,040h,000h,0a1h,000h
	defb 014h,090h,000h,014h,090h,000h,014h,0fbh			; tile 24h
	defb 06bh,014h,0fbh,06bh,014h,090h,000h,014h
	defb 090h,000h,014h,090h,000h,014h,0fbh,06bh
	defb 000h,0f0h,080h,03ch,080h,03ch,040h,0aah			; tile 25h
	defb 060h,042h,0a8h,062h,040h,032h,040h,000h
	defb 04eh,00ch,000h,03fh,003h,000h,0ffh,0ffh
	defb 000h,000h,000h,00fh,010h,00fh,030h,000h			; tile 26h
	defb 020h,050h,00fh,04ch,090h,027h,0a5h,010h
	defb 0cbh,048h,011h,08ah,00bh,000h,08fh,010h
	defb 002h,002h,000h,0ffh,002h,0fdh,002h,003h			; tile 27h
	defb 000h,002h,0ffh,004h,003h,089h,080h,002h
	defb 0f9h,000h,062h,081h,0e0h,000h,0feh,001h
	defb 0f5h,000h,00ah,0cah,01ah,010h,0f5h,000h			; tile 28h
	defb 00ah,042h,0fah,0b0h,0deh,0dch,020h,01ah
	defb 090h,080h,00ah,098h,090h,006h,094h,090h
	defb 03fh,0a0h,000h,0c0h,064h,024h,0f8h,078h			; tile 29h
	defb 007h,040h,044h,004h,05bh,063h,024h,050h
	defb 065h,021h,050h,067h,020h,050h,064h,020h
	defb 0cch,068h,004h,010h,0b0h,083h,013h,010h			; tile 2Ah
	defb 0e7h,000h,090h,085h,0c0h,0d0h,024h,000h
	defb 0fch,0cfh,087h,0e8h,000h,000h,0a7h,080h
	defb 067h,02ah,040h,010h,01ah,082h,093h,013h			; tile 2Bh
	defb 0cch,000h,012h,042h,00dh,012h,040h,000h
	defb 07fh,0efh,0d8h,022h,002h,005h,0c2h,000h
	defb 0f0h,02ch,000h,018h,054h,040h,0f8h,0f4h			; tile 2Ch
	defb 000h,050h,05ch,008h,0d3h,07ch,028h,050h
	defb 05ch,008h,050h,05ch,008h,0d0h,05ch,008h
	defb 014h,0e9h,000h,015h,08ah,001h,010h,08dh			; tile 2Dh
	defb 000h,036h,09bh,000h,084h,0f5h,010h,008h
	defb 01bh,012h,010h,013h,002h,060h,072h,013h
	defb 000h,040h,000h,0ffh,000h,0ffh,000h,000h			; tile 2Eh
	defb 000h,000h,0ffh,0c0h,000h,023h,003h,080h
	defb 03fh,000h,08dh,002h,00fh,000h,0ffh,000h
	defb 007h,084h,010h,0e0h,000h,0f0h,003h,023h			; tile 2Fh
	defb 01ch,014h,0e0h,064h,012h,0c0h,042h,010h
	defb 0aah,028h,010h,0a6h,0a4h,000h,0e2h,010h
	defb 0e0h,020h,008h,000h,010h,018h,0c0h,0c0h			; tile 30h
	defb 038h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 011h,0aah,00bh,011h,0cah,00bh,000h,08fh			; tile 31h
	defb 010h,001h,0aah,00bh,001h,0cah,00bh,003h
	defb 00ah,009h,002h,00fh,008h,003h,01eh,001h
	defb 022h,081h,0a0h,02eh,081h,0ach,000h,0feh			; tile 32h
	defb 001h,02ah,090h,0a8h,02fh,080h,0adh,022h
	defb 080h,0a0h,000h,0ffh,000h,062h,080h,0e0h
	defb 002h,092h,090h,07fh,081h,0feh,000h,090h			; tile 33h
	defb 090h,000h,09fh,080h,068h,097h,0efh,080h
	defb 097h,003h,0afh,0c4h,03bh,0a4h,0d2h,022h
	defb 050h,064h,020h,0d0h,064h,0a0h,0d0h,0e3h			; tile 34h
	defb 024h,072h,0ech,000h,02bh,0e3h,0c4h,01ah
	defb 0f4h,0c4h,0e0h,030h,0dfh,020h,04eh,046h
	defb 007h,0a0h,080h,006h,0a0h,080h,088h,0e0h			; tile 35h
	defb 003h,011h,0a2h,087h,0c9h,0c2h,027h,0b1h
	defb 002h,00bh,003h,000h,0f3h,081h,0b6h,035h
	defb 0fch,002h,002h,005h,001h,002h,000h,002h			; tile 36h
	defb 0feh,000h,0c6h,0c6h,000h,0feh,000h,000h
	defb 0d6h,054h,083h,0feh,001h,010h,054h,0c2h
	defb 051h,05dh,008h,0ffh,0feh,001h,010h,048h			; tile 37h
	defb 058h,000h,07fh,040h,010h,06fh,05fh,000h
	defb 06fh,047h,08fh,058h,0f7h,008h,064h,044h
	defb 080h,093h,012h,0fch,003h,0feh,000h,012h			; tile 38h
	defb 013h,000h,0f2h,002h,02dh,0d2h,0efh,002h
	defb 0d2h,080h,0eah,047h,0b8h,04ah,096h,088h
	defb 089h,002h,00bh,0e9h,002h,06bh,000h,0ffh			; tile 39h
	defb 000h,0a9h,012h,02bh,0e9h,002h,06bh,089h
	defb 002h,00bh,000h,0ffh,000h,08dh,002h,00fh
	defb 010h,0aah,0a0h,010h,0a6h,0a0h,000h,0e2h			; tile 3Ah
	defb 010h,000h,0aah,0a0h,000h,0a6h,0a0h,080h
	defb 0a0h,020h,080h,0e0h,020h,080h,0f0h,000h
	defb 002h,01eh,008h,000h,017h,003h,038h,027h			; tile 3Bh
	defb 006h,020h,021h,000h,001h,03eh,006h,000h
	defb 00ah,00ah,014h,017h,008h,000h,00ah,00ah
	defb 002h,0b8h,080h,001h,0a8h,080h,0a8h,07fh			; tile 3Ch
	defb 057h,000h,07ah,042h,000h,0a2h,022h,022h
	defb 0ffh,000h,000h,0a2h,022h,01fh,044h,000h
	defb 0afh,084h,03bh,014h,052h,042h,014h,0f3h			; tile 3Dh
	defb 0e3h,014h,092h,002h,014h,092h,002h,014h
	defb 093h,003h,013h,054h,000h,010h,051h,001h
	defb 0f2h,024h,0deh,028h,04eh,044h,028h,0ceh			; tile 3Eh
	defb 0c4h,02bh,04eh,044h,02ah,04ah,040h,02bh
	defb 0cah,0c0h,0c8h,028h,002h,009h,008h,002h
; B732h. 49 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_intro_2_af:
	defb 0a1h,09eh,03dh,001h,0b6h,095h,000h,0b6h			; tile 00h
	defb 094h,060h,0b6h,014h,020h,0bch,01eh,07ch
	defb 0a0h,01eh,004h,091h,032h,049h,094h,0b6h
	defb 009h,044h,0d3h,064h,004h,0f2h,080h,002h			; tile 01h
	defb 07eh,080h,056h,052h,0f0h,002h,006h,090h
	defb 002h,006h,000h,0fah,006h,000h,072h,056h
	defb 09fh,048h,0f7h,028h,064h,044h,028h,067h			; tile 02h
	defb 047h,028h,0a4h,084h,028h,0a4h,084h,028h
	defb 0a7h,087h,027h,0a8h,080h,020h,0a1h,081h
	defb 0eah,042h,0b8h,051h,094h,084h,050h,09fh			; tile 03h
	defb 08fh,050h,092h,080h,050h,092h,080h,050h
	defb 093h,080h,090h,054h,000h,011h,014h,000h
	defb 080h,03ah,002h,000h,02bh,003h,02ah,0fdh			; tile 04h
	defb 0d4h,000h,0bdh,084h,001h,08ah,088h,088h
	defb 0feh,000h,000h,08bh,088h,0f0h,044h,000h
	defb 080h,0f0h,020h,000h,0d0h,080h,038h,0c8h			; tile 05h
	defb 0c0h,008h,008h,000h,000h,0f8h,0c0h,000h
	defb 0a0h,0a0h,050h,0d0h,020h,000h,0a0h,0a0h
	defb 014h,017h,008h,000h,00ah,00ah,014h,017h			; tile 06h
	defb 008h,000h,00ah,00ah,014h,017h,008h,000h
	defb 00ah,00ah,014h,017h,008h,000h,00ah,00ah
	defb 011h,044h,000h,011h,044h,000h,009h,024h			; tile 07h
	defb 000h,009h,022h,000h,009h,022h,000h,007h
	defb 01ah,008h,007h,03ah,028h,020h,057h,040h
	defb 00fh,04fh,010h,000h,0ffh,0bfh,000h,049h			; tile 08h
	defb 009h,034h,04dh,031h,020h,0c5h,0a1h,004h
	defb 061h,025h,026h,0e9h,08fh,042h,009h,00bh
	defb 0f1h,0f1h,00ah,001h,000h,003h,001h,000h			; tile 09h
	defb 003h,003h,002h,001h,001h,001h,000h,000h
	defb 000h,000h,00fh,000h,000h,014h,000h,000h
	defb 0c8h,0d4h,035h,0cfh,010h,0f0h,049h,014h			; tile 0Ah
	defb 074h,06fh,030h,0d6h,049h,050h,090h,049h
	defb 036h,0b6h,009h,054h,094h,00fh,04fh,010h
	defb 090h,093h,06bh,0c0h,03fh,01fh,01ah,063h			; tile 0Bh
	defb 049h,018h,062h,04ah,018h,0e3h,0cah,00ah
	defb 0f4h,0dch,01ah,0e0h,0c8h,00bh,060h,0c8h
	defb 01fh,01fh,020h,000h,001h,001h,0f0h,001h			; tile 0Ch
	defb 001h,010h,089h,089h,000h,0f9h,009h,000h
	defb 099h,081h,008h,091h,081h,0f0h,001h,001h
	defb 0e1h,0e4h,010h,001h,0feh,0fah,001h,024h			; tile 0Dh
	defb 020h,059h,064h,018h,009h,046h,00ah,041h
	defb 00ch,048h,0c9h,02eh,0e2h,084h,021h,0a0h
	defb 010h,0c5h,080h,010h,0c4h,080h,0e0h,049h			; tile 0Eh
	defb 000h,020h,088h,000h,020h,089h,000h,0c0h
	defb 0b0h,020h,0c0h,0b9h,028h,008h,0d4h,004h
	defb 050h,0d0h,020h,000h,0a0h,0a0h,050h,0d0h			; tile 0Fh
	defb 020h,000h,0a0h,0a0h,050h,0d0h,020h,000h
	defb 0a0h,0a0h,050h,0d0h,020h,000h,0a0h,0a0h
	defb 006h,039h,001h,020h,020h,000h,032h,03dh			; tile 10h
	defb 001h,072h,008h,070h,094h,01bh,083h,090h
	defb 03eh,082h,084h,00bh,082h,07eh,002h,07ch
	defb 040h,088h,0c0h,047h,088h,0c0h,040h,08dh			; tile 11h
	defb 0c9h,000h,04dh,009h,038h,007h,027h,012h
	defb 000h,012h,000h,0ffh,000h,024h,000h,024h
	defb 042h,011h,013h,0c4h,01bh,01fh,000h,0a4h			; tile 12h
	defb 020h,000h,0a4h,020h,068h,097h,097h,000h
	defb 054h,054h,068h,0d5h,015h,080h,065h,0a5h
	defb 0a9h,074h,094h,009h,096h,056h,00fh,050h			; tile 13h
	defb 016h,009h,052h,01bh,006h,070h,010h,000h
	defb 05fh,000h,000h,050h,010h,01fh,05fh,000h
	defb 04ah,0e1h,089h,00ah,0c0h,0e8h,01eh,0e8h			; tile 14h
	defb 0c0h,01ah,0a0h,098h,002h,0e0h,080h,01ch
	defb 0a0h,000h,000h,0a0h,080h,080h,0a0h,000h
	defb 084h,010h,090h,047h,0b0h,0f0h,000h,04bh			; tile 15h
	defb 009h,000h,04bh,009h,02ch,0d3h,0d3h,000h
	defb 054h,054h,02ch,057h,050h,002h,06ch,06ah
	defb 004h,023h,007h,0c4h,022h,006h,004h,063h			; tile 16h
	defb 027h,000h,064h,020h,038h,0c1h,0c1h,090h
	defb 003h,090h,000h,0ffh,000h,048h,000h,048h
	defb 0c0h,038h,000h,008h,008h,000h,098h,078h			; tile 17h
	defb 000h,09ch,020h,01ch,052h,0b0h,082h,012h
	defb 0f8h,082h,042h,0a0h,082h,0fch,080h,07ch
	defb 002h,002h,000h,004h,005h,000h,004h,005h			; tile 18h
	defb 000h,008h,00ah,000h,009h,00ah,001h,011h
	defb 014h,001h,012h,014h,002h,027h,028h,007h
	defb 049h,084h,049h,079h,004h,079h,092h,008h			; tile 19h
	defb 092h,092h,009h,092h,024h,011h,024h,024h
	defb 013h,025h,048h,023h,049h,0c8h,026h,0cah
	defb 024h,028h,004h,044h,050h,004h,049h,050h			; tile 1Ah
	defb 009h,089h,0a0h,009h,080h,0bfh,000h,012h
	defb 000h,012h,070h,0feh,001h,080h,000h,080h
	defb 090h,046h,092h,090h,04ch,094h,020h,08dh			; tile 1Bh
	defb 025h,020h,099h,029h,040h,01ah,04ah,058h
	defb 026h,046h,0a0h,055h,015h,038h,0c7h,007h
	defb 012h,0c4h,092h,012h,064h,052h,009h,062h			; tile 1Ch
	defb 049h,009h,032h,029h,004h,0b1h,0a4h,014h
	defb 0e8h,0e4h,002h,05ch,051h,010h,0eeh,0e0h
	defb 048h,028h,040h,044h,014h,040h,024h,014h			; tile 1Dh
	defb 020h,022h,00ah,020h,002h,0fah,000h,091h
	defb 001h,090h,01ch,0feh,001h,003h,000h,003h
	defb 003h,003h,000h,004h,005h,001h,004h,005h			; tile 1Eh
	defb 000h,008h,00bh,000h,008h,00dh,000h,00ah
	defb 00ah,001h,005h,00eh,000h,001h,000h,000h
	defb 077h,076h,089h,001h,0ffh,076h,003h,0dch			; tile 1Fh
	defb 0cfh,000h,0ffh,044h,000h,054h,044h,0efh
	defb 0ffh,000h,054h,0abh,000h,054h,022h,020h
	defb 0feh,000h,0feh,001h,0c0h,0c1h,0feh,081h			; tile 20h
	defb 07eh,000h,0b8h,040h,040h,047h,000h,040h
	defb 040h,000h,080h,0bfh,040h,000h,080h,000h
	defb 000h,000h,000h,080h,000h,080h,0c0h,000h			; tile 21h
	defb 0c0h,020h,080h,000h,060h,000h,000h,080h
	defb 040h,000h,080h,080h,000h,000h,000h,000h
	defb 0ffh,000h,0ffh,001h,007h,006h,0ffh,002h			; tile 22h
	defb 0fdh,000h,03bh,004h,004h,0c4h,000h,005h
	defb 005h,000h,002h,0fbh,004h,000h,002h,000h
	defb 0ddh,0ddh,022h,000h,0ffh,0ddh,080h,077h			; tile 23h
	defb 0e6h,000h,0ffh,044h,000h,055h,044h,0eeh
	defb 0eeh,011h,055h,0aah,000h,055h,088h,008h
	defb 000h,001h,006h,000h,003h,00ch,008h,00bh			; tile 24h
	defb 000h,00ch,01bh,004h,08ch,02bh,004h,048h
	defb 04bh,000h,045h,096h,019h,080h,020h,020h
	defb 0dch,002h,000h,000h,005h,000h,0f0h,005h			; tile 25h
	defb 0f0h,020h,00ah,020h,0d1h,00bh,0d2h,041h
	defb 012h,040h,0e1h,012h,0e0h,000h,024h,000h
	defb 076h,081h,000h,000h,041h,000h,01eh,041h			; tile 26h
	defb 01eh,008h,0a1h,008h,016h,0a1h,096h,004h
	defb 091h,004h,00fh,090h,00fh,000h,048h,000h
	defb 000h,000h,0c0h,000h,080h,060h,020h,0a0h			; tile 27h
	defb 000h,061h,0b0h,040h,062h,0a8h,040h,024h
	defb 0a4h,000h,044h,0d2h,030h,002h,009h,008h
	defb 013h,032h,001h,07eh,040h,002h,003h,041h			; tile 28h
	defb 002h,002h,086h,001h,0f1h,089h,000h,000h
	defb 011h,000h,000h,020h,000h,000h,040h,000h
	defb 0ffh,000h,0ffh,0c3h,0e3h,000h,045h,024h			; tile 29h
	defb 000h,041h,0bah,004h,045h,024h,000h,082h
	defb 0c7h,000h,000h,000h,000h,000h,000h,000h
	defb 0e0h,024h,0c0h,020h,088h,020h,021h,088h			; tile 2Ah
	defb 020h,021h,0f0h,000h,002h,090h,000h,002h
	defb 010h,000h,007h,010h,000h,004h,020h,000h
	defb 00fh,048h,007h,009h,023h,008h,009h,022h			; tile 2Bh
	defb 008h,009h,01eh,000h,081h,012h,000h,080h
	defb 011h,000h,0c0h,010h,000h,040h,008h,000h
	defb 0ffh,000h,0ffh,086h,08eh,000h,045h,049h			; tile 2Ch
	defb 000h,004h,0bah,041h,045h,049h,000h,082h
	defb 0c7h,000h,000h,000h,000h,000h,000h,000h
	defb 090h,098h,000h,0fch,004h,080h,080h,004h			; tile 2Dh
	defb 080h,080h,0c2h,000h,01fh,022h,000h,000h
	defb 011h,000h,000h,009h,000h,000h,004h,000h
	defb 01fh,042h,000h,020h,085h,000h,040h,086h			; tile 2Eh
	defb 000h,000h,078h,084h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0f0h,084h,000h,008h,042h,000h,004h,0c2h			; tile 2Fh
	defb 000h,000h,03ch,042h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 024h,002h,024h,030h,002h,010h,09fh,001h			; tile 30h
	defb 010h,058h,003h,00ah,0aeh,0a1h,050h,048h
	defb 003h,012h,0aah,0a5h,056h,006h,0f9h,0fah
; BBCAh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_intro:
	defb 089h			; copy 9
	defb 060h,024h,004h,00ch,03ch,00ch,004h,09ch
	defb 00ch
	defb 017h,000h			; 23 x 00h
	defb 0ach			; copy 44
	defb 002h,017h,03eh,07ah,0e0h,0d0h,000h,080h
	defb 0e0h,080h,0c0h,0e0h,062h,0f5h,01fh,005h
	defb 000h,0a8h,0d0h,03ch,02ch,00eh,006h,007h
	defb 006h,006h,00eh,00ch,014h,03ch,0f8h,0e0h
	defb 001h,005h,01fh,02fh,0ffh,07fh,01fh,07fh
	defb 03fh,01fh,01dh,00ah
	defb 004h,000h			; 4 x 00h
	defb 084h			; copy 4
	defb 020h,0c0h,0d0h,0f0h
	defb 004h,0f8h			; 4 x F8h
	defb 002h,0f0h			; 2 x F0h
	defb 082h			; copy 2
	defb 0e8h,0c0h
	defb 004h,000h			; 4 x 00h
	defb 08bh			; copy 11
	defb 060h,0c0h,080h,080h,082h,040h,040h,020h
	defb 000h,000h,004h
	defb 005h,000h			; 5 x 00h
	defb 082h			; copy 2
	defb 060h,080h
	defb 00eh,000h			; 14 x 00h
	defb 083h			; copy 3
	defb 0d8h,0f8h,0f8h
	defb 01dh,000h			; 29 x 00h
	defb 083h			; copy 3
	defb 0a0h,0b8h,0f8h
	defb 01dh,000h			; 29 x 00h
	defb 084h			; copy 4
	defb 010h,070h,0f0h,060h
	defb 01ch,000h			; 28 x 00h
	defb 084h			; copy 4
	defb 020h,010h,0f0h,020h
	defb 01ch,000h			; 28 x 00h
	defb 081h			; copy 1
	defb 060h
	defb 004h,0e0h			; 4 x E0h
	defb 01bh,000h			; 27 x 00h
	defb 081h			; copy 1
	defb 0e0h
	defb 003h,060h			; 3 x 60h
	defb 081h			; copy 1
	defb 0e0h
	defb 05bh,000h			; 91 x 00h
	defb 089h			; copy 9
	defb 0ffh,000h,00fh,000h,0deh,000h,0dch,000h
	defb 0fch
	defb 003h,000h			; 3 x 00h
	defb 081h			; copy 1
	defb 0ffh
	defb 003h,000h			; 3 x 00h
	defb 089h			; copy 9
	defb 0ffh,000h,0f0h,000h,09fh,000h,09eh,000h
	defb 09fh
	defb 003h,000h			; 3 x 00h
	defb 081h			; copy 1
	defb 0ffh
	defb 003h,000h			; 3 x 00h
	defb 0adh			; copy 45
	defb 0bdh,000h,0b7h,000h,0bbh,000h,000h,0ffh
	defb 000h,02ch,000h,038h,000h,034h,000h,000h
	defb 0deh,000h,0eeh,000h,03eh,03eh,000h,0ffh
	defb 000h,05eh,000h,078h,000h,06ch,000h,000h
	defb 020h,010h,008h,004h,002h,001h,000h,001h
	defb 001h,002h,002h,084h,0c4h
	defb 007h,000h			; 7 x 00h
	defb 086h			; copy 6
	defb 010h,060h,080h,040h,020h,010h
	defb 006h,000h			; 6 x 00h
	defb 005h,010h			; 5 x 10h
	defb 082h			; copy 2
	defb 07ch,083h
	defb 006h,000h			; 6 x 00h
	defb 002h,010h			; 2 x 10h
	defb 008h,000h			; 8 x 00h
	defb 090h			; copy 16
	defb 0c0h,020h,010h,010h,008h,008h,004h,004h
	defb 000h,0e7h,0c4h,084h,002h,002h,001h,001h
	defb 009h,000h			; 9 x 00h
	defb 081h			; copy 1
	defb 0f0h
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 080h,060h,010h
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 0ffh,010h,010h
	defb 006h,000h			; 6 x 00h
	defb 082h			; copy 2
	defb 083h,07ch
	defb 005h,010h			; 5 x 10h
	defb 08ah			; copy 10
	defb 0fch,004h,004h,008h,008h,090h,050h,020h
	defb 0d0h,008h
	defb 006h,000h			; 6 x 00h
	defb 084h			; copy 4
	defb 040h,0e0h,070h,020h
	defb 01ch,000h			; 28 x 00h
	defb 002h,0c0h			; 2 x C0h
	defb 002h,060h			; 2 x 60h
	defb 01ch,000h			; 28 x 00h
	defb 084h			; copy 4
	defb 0c0h,040h,060h,060h
	defb 01ch,000h			; 28 x 00h
	defb 083h			; copy 3
	defb 060h,0c0h,080h
	defb 01dh,000h			; 29 x 00h
	defb 084h			; copy 4
	defb 030h,020h,060h,0c0h
	defb 01ch,000h			; 28 x 00h
	defb 083h			; copy 3
	defb 0c0h,0f0h,030h
	defb 01dh,000h			; 29 x 00h
	defb 083h			; copy 3
	defb 0c0h,0f8h,070h
	defb 01eh,000h			; 30 x 00h
	defb 083h			; copy 3
	defb 002h,012h,012h
	defb 003h,092h			; 3 x 92h
	defb 082h			; copy 2
	defb 090h,080h
	defb 007h,000h			; 7 x 00h
	defb 006h,080h			; 6 x 80h
	defb 00bh,000h			; 11 x 00h
	defb 002h,002h			; 2 x 02h
	defb 004h,082h			; 4 x 82h
	defb 003h,080h			; 3 x 80h
	defb 006h,000h			; 6 x 00h
	defb 006h,080h			; 6 x 80h
	defb 00ah,000h			; 10 x 00h
	defb 007h,080h			; 7 x 80h
	defb 019h,000h			; 25 x 00h
	defb 081h			; copy 1
	defb 010h
	defb 005h,090h			; 5 x 90h
	defb 081h			; copy 1
	defb 080h
	defb 01ch,000h			; 28 x 00h
	defb 008h,080h			; 8 x 80h
	defb 005h,000h			; 5 x 00h
	defb 007h,080h			; 7 x 80h
	defb 009h,000h			; 9 x 00h
	defb 002h,008h			; 2 x 08h
	defb 004h,088h			; 4 x 88h
	defb 002h,080h			; 2 x 80h
	defb 01eh,000h			; 30 x 00h
	defb 008h,080h			; 8 x 80h
	defb 002h,000h			; 2 x 00h
	defb 007h,004h			; 7 x 04h
	defb 009h,000h			; 9 x 00h
	defb 010h,080h			; 16 x 80h
	defb 010h,000h			; 16 x 00h
	defb 083h			; copy 3
	defb 007h,003h,001h
	defb 00dh,000h			; 13 x 00h
	defb 084h			; copy 4
	defb 0f0h,0e0h,0c0h,080h
	defb 019h,000h			; 25 x 00h
	defb 083h			; copy 3
	defb 001h,003h,007h
	defb 00ch,000h			; 12 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,0e0h,0f0h,000h,000h,0aeh,0aah
	defb 0ach,04ah,000h,0ffh
	defb 00dh,000h			; 13 x 00h
	defb 088h			; copy 8
	defb 080h,000h,0e0h,010h,008h,004h,002h,001h
	defb 02ah,000h			; 42 x 00h
	defb 005h,002h			; 5 x 02h
	defb 084h			; copy 4
	defb 00fh,032h,022h,042h
	defb 00ch,000h			; 12 x 00h
	defb 086h			; copy 6
	defb 080h,060h,020h,010h,000h,001h
	defb 00fh,000h			; 15 x 00h
	defb 081h			; copy 1
	defb 0ffh
	defb 003h,018h			; 3 x 18h
	defb 002h,00ch			; 2 x 0Ch
	defb 084h			; copy 4
	defb 006h,007h,003h,001h
	defb 005h,000h			; 5 x 00h
	defb 08dh			; copy 13
	defb 042h,0ffh,042h,042h,022h,032h,00fh,002h
	defb 002h,082h,0e2h,07eh,01eh
	defb 003h,002h			; 3 x 02h
	defb 087h			; copy 7
	defb 010h,0ffh,01fh,010h,020h,060h,080h
	defb 00ah,000h			; 10 x 00h
	defb 084h			; copy 4
	defb 003h,00fh,03fh,0ffh
	defb 005h,000h			; 5 x 00h
	defb 086h			; copy 6
	defb 010h,031h,074h,035h,014h,000h
	defb 005h,080h			; 5 x 80h
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 0f8h,000h,0dfh
	defb 00ch,000h			; 12 x 00h
	defb 083h			; copy 3
	defb 001h,002h,0fch
	defb 007h,000h			; 7 x 00h
	defb 086h			; copy 6
	defb 007h,008h,010h,020h,040h,080h
	defb 008h,000h			; 8 x 00h
	defb 086h			; copy 6
	defb 057h,075h,057h,000h,0ffh,0ffh
	defb 00ah,000h			; 10 x 00h
	defb 002h,052h			; 2 x 52h
	defb 084h			; copy 4
	defb 022h,000h,0e9h,0edh
	defb 008h,000h			; 8 x 00h
	defb 000h				; end
; BDF7h. HIDEO KOJIMA. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_hideo_kojima:
	defb 00eh,00fh,00bh,00bh,084h,007h,008h,009h,00ah,018h,019h,090h,012h,013h,018h,019h
	defb 010h,011h,00bh,00bh,084h,014h,015h,08ah,001h,002h,0ffh
; BE12h. ISAO AKADA. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_isao_akada:
	defb 00bh,00bh,084h,01dh,01eh,001h,002h,018h,019h,090h,001h,002h,012h,013h,001h,002h
	defb 007h,008h,001h,002h,0ffh
; BE27h. TOSHINARI OKA. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_toshinari_oka:
	defb 01fh,020h,018h,019h,01dh,01eh,00eh,00fh,00bh,00bh,084h,016h,017h,001h,002h,01ah
	defb 01ch,00bh,00bh,08ch,018h,019h,012h,013h,001h,002h,0ffh
; BE42h. HIROYUKI FUKUI. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_hiroyuki_fukui:
	defb 00eh,00fh,00bh,00bh,084h,01ah,01ch,018h,019h,025h,020h,00fh,019h,012h,013h,00bh
	defb 00bh,08ch,009h,00bh,00fh,019h,012h,013h,00fh,019h,00bh,00bh,0ffh
; BE5Fh. SHUKO IWAMOTO. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_shuko_iwamoto:
	defb 01dh,01eh,00eh,00fh,00fh,019h,012h,013h,018h,019h,090h,00bh,00bh,084h,023h,024h
	defb 08ah,001h,002h,014h,015h,08ah,018h,019h,01fh,020h,018h,019h,0ffh
; BE7Ch. YOSHIHIKO OHTA. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_yoshihiko_ohta:
	defb 025h,020h,018h,019h,01dh,01eh,00eh,00fh,00bh,00bh,084h,00eh,00fh,00bh,00bh,084h
	defb 012h,013h,018h,019h,090h,018h,019h,00eh,00fh,01fh,020h,001h,002h,0ffh
; BE9Ah. TOMOHIRO NISHIO. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_tomohiro_nishio:
	defb 01fh,020h,018h,019h,014h,015h,08ah,018h,019h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,016h,017h,00bh,00bh,084h,01dh,01eh,00eh,00fh,00bh,00bh,084h,018h
	defb 019h,0ffh
; BEBCh. TAE YABU. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_tae_yabu:
	defb 01fh,020h,001h,002h,009h,00ah,090h,025h,020h,001h,002h,003h,004h,00fh,019h,0ffh
; BECCh. KAZUHIKO UEHARA. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_kazuhiko_uehara:
	defb 012h,013h,001h,002h,03fh,040h,00fh,019h,00eh,00fh,00bh,00bh,084h,012h,013h,018h
	defb 019h,090h,00fh,019h,009h,00ah,00eh,00fh,001h,002h,01ah,01ch,001h,002h,0ffh
; BEEBh. MASAHIRO IKARIKO. Glyph list of row 2: two glyph codes, then an optional step with bit 7 set; FFh ends it. credit_name_put draws it.
credit_masahiro_ikariko:
	defb 014h,015h,08ah,001h,002h,01dh,01eh,001h,002h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,00bh,00bh,084h,012h,013h,001h,002h,01ah,01ch,00bh,00bh,084h,012h
	defb 013h,018h,019h,0ffh
; BF0Fh. SOUND EFFECT. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_sound_effect:
	defb 035h,004h,032h,004h,037h,004h,031h,006h,029h,008h,02ah,004h,02bh,004h,02bh,004h
	defb 02ah,004h,028h,004h,036h,0ffh
; BF25h. SCENARIO. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_scenario:
	defb 035h,004h,028h,004h,02ah,004h,031h,006h,026h,004h,034h,004h,02eh,002h,032h,0ffh
; BF35h. GAME PROGRAMMING. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_game_programming:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF53h. DEMO PROGRAMMING. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_demo_programming:
	defb 029h,004h,02ah,004h,030h,006h,032h,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF71h. MUSIC COMPOSE. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_music_compose:
	defb 030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h,028h,004h,032h,004h,030h,006h
	defb 033h,004h,032h,004h,035h,004h,02ah,0ffh
; BF89h. CHARACTER DESIGN. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_character_design:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFA7h. CHARACTER SUPPORT. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_character_support:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,035h,004h,037h,004h,033h,004h,033h,004h,032h,004h,034h,004h,036h,0ffh
; BFC7h. GAME DESIGN. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_game_design:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,029h,004h,02ah,004h,035h,004h,02eh,002h
	defb 02ch,004h,031h,0ffh
; BFDBh. MECHANICAL DESIGN. Glyph list of row 1: glyph code, then the step added to X; the step FFh ends it. credit_job_put draws it.
credit_mechanical_design:
	defb 030h,006h,02ah,004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h
	defb 026h,004h,02fh,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFFBh. 5 bytes of FFh padding.
	defs 5,0ffh
