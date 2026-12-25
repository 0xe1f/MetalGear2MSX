; Banks 2Ch and 2Dh at 8000h and A000h. page_pair_2c maps them. gfx20_map selects them for pager_index 08h and 13h.
; From 92B8h on it holds the codec portraits: one tile list and grid per speaker, and the eye and mouth pieces that blink and talk.

; 8000h. Color-set table, 5 words: the tiles of zones zanzibar_b1, zanzibar_b3,
; prison_b1. A tile-list record's second byte indexes it. Each word points at the color
; nibbles draw_list copies to E800h.
color_sets_zanzibar_b3:
	defw tile_colors_zanzibar_b3_00,tile_colors_zanzibar_b3_01,tile_colors_zanzibar_b3_02,tile_colors_zanzibar_b3_03
	defw tile_colors_zanzibar_b3_04
; 800Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b3_00:
	defb 013h,06fh,045h,082h
; 800Eh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b3_01:
	defb 058h
; 800Fh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b3_02:
	defb 04fh
; 8010h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b3_03:
	defb 048h,0afh
; 8012h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b3_04:
	defb 048h,0adh
; 8014h. Tile list: slot 0 of zanzibar_b3; record 1 of zanzibar_b1; record 9 of
; prison_b1. 5-byte records (flags and tile count, color-set index, cell, tile pointer),
; FFh ends it. draw_list draws them.
tile_list_zanzibar_b3_slot_0:
	defb 006h,000h,001h			; 6 tiles, 1 bitplane, cell 0/1
	defw tiles_zanzibar_b3_001
	defb 04eh,000h,007h			; 14 tiles, 2 bitplanes, cell 0/7
	defw tiles_zanzibar_b3_007
	defb 04eh,001h,015h			; 14 tiles, 2 bitplanes, cell 0/21
	defw tiles_zanzibar_b3_015
	defb 097h,000h,023h			; 23 tiles, 3 bitplanes, cell 1/3
	defw tiles_zanzibar_b3_023
	defb 002h,002h,040h			; 2 tiles, 1 bitplane, cell 2/0
	defw tiles_zanzibar_b3_040
	defb 003h,003h,042h			; 3 tiles, 1 bitplane, cell 2/2
	defw tiles_zanzibar_b3_042
	defb 001h,001h,045h			; 1 tiles, 1 bitplane, cell 2/5
	defw tiles_zanzibar_b3_045
	defb 07ah,001h,046h			; 58 tiles, 2 bitplanes, cell 2/6
	defw tiles_zanzibar_b3_046
	defb 0ffh
; 803Dh. Tile list: slot 1 of zanzibar_b3; record 2 of zanzibar_b1; record 10 of
; prison_b1. 5-byte records (flags and tile count, color-set index, cell, tile pointer),
; FFh ends it. draw_list draws them.
tile_list_zanzibar_b3_slot_1:
	defb 05ah,001h,081h			; 26 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_b3_081
	defb 044h,000h,09bh			; 4 tiles, 2 bitplanes, cell 4/27
	defw tiles_zanzibar_b3_09b
	defb 0b6h,000h,09fh			; 54 tiles, 3 bitplanes, cell 4/31
	defw tiles_zanzibar_b3_09f
	defb 041h,003h,0d5h			; 1 tiles, 2 bitplanes, cell 6/21
	defw tiles_zanzibar_b3_0d5
	defb 041h,004h,0d6h			; 1 tiles, 2 bitplanes, cell 6/22
	defw tiles_zanzibar_b3_0d6
	defb 0ffh
; 8057h. 6 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b3_001:
	defb 0ffh,000h,000h,002h,000h,000h,000h,020h			; tile 00h
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h			; tile 01h
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 0ffh,0c8h,0b2h,0c0h,080h,080h,080h,080h			; tile 03h
	defb 0ffh,086h,083h,081h,0c0h,0e0h,0ffh,080h			; tile 04h
	defb 0ffh,006h,003h,081h,0c0h,060h,0ffh,000h			; tile 05h
; 8087h. 14 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b3_007:
	defb 0feh,001h,000h,002h,000h,006h,000h,003h			; tile 00h
	defb 000h,001h,000h,002h,000h,001h,000h,001h
	defb 0ffh,000h,080h,000h,080h,000h,080h,018h			; tile 01h
	defb 08ch,000h,080h,000h,080h,000h,080h,000h
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,000h,004h,002h,000h,000h,000h
	defb 0ffh,000h,080h,000h,080h,000h,042h,080h			; tile 03h
	defb 040h,080h,000h,0c0h,040h,080h,010h,080h
	defb 0bfh,080h,080h,040h,000h,040h,040h,080h			; tile 04h
	defb 040h,080h,040h,000h,040h,080h,000h,080h
	defb 09fh,0dfh,0bfh,080h,0bfh,0c0h,0beh,0c0h			; tile 05h
	defb 09fh,080h,0dfh,0a0h,09fh,080h,09fh,0a0h
	defb 0c3h,09bh,0cfh,0a0h,0dfh,080h,0dfh,0a0h			; tile 06h
	defb 0ddh,080h,0dfh,0a0h,09fh,0c0h,09fh,0a0h
	defb 0f0h,0fdh,0e3h,0f0h,0cfh,0a0h,09fh,0c0h			; tile 07h
	defb 09fh,080h,0dfh,0a0h,0bfh,0c0h,0bfh,080h
	defb 0feh,001h,00ch,002h,000h,006h,080h,003h			; tile 08h
	defb 0c0h,001h,060h,002h,0feh,000h,000h,001h
	defb 07fh,0ffh,0e4h,00ah,0bfh,040h,09fh,000h			; tile 09h
	defb 08fh,000h,087h,000h,083h,000h,081h,000h
	defb 0ffh,0ffh,010h,083h,043h,014h,0ffh,000h			; tile 0Ah
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,0ffh,008h,083h,0d3h,0a8h,0ffh,080h			; tile 0Bh
	defb 0ffh,080h,0ffh,080h,0ffh,080h,0ffh,080h
	defb 0ffh,000h,080h,000h,080h,000h,080h,000h			; tile 0Ch
	defb 080h,000h,080h,000h,000h,0c0h,080h,060h
	defb 09fh,0d0h,0a0h,080h,0b0h,0c0h,0b8h,0c0h			; tile 0Dh
	defb 09ch,080h,0deh,0a0h,09fh,080h,09fh,0a0h
; 8167h. 14 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b3_015:
	defb 0ffh,0ffh,000h,000h,0ffh,000h,0feh,001h			; tile 00h
	defb 0f9h,007h,0e7h,01fh,01dh,0f3h,021h,0ffh
	defb 0ffh,0ffh,000h,000h,0ffh,000h,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh
	defb 0ffh,0ffh,040h,080h,05fh,080h,05fh,080h			; tile 02h
	defb 05fh,080h,05fh,080h,05fh,080h,000h,0ffh
	defb 0ffh,0ffh,040h,080h,05fh,080h,05fh,080h			; tile 03h
	defb 03fh,0c0h,04fh,090h,017h,0c8h,000h,0ffh
	defb 0ffh,0ffh,010h,021h,0e6h,010h,0f3h,00ch			; tile 04h
	defb 0fch,003h,0f9h,004h,0f2h,009h,000h,0ffh
	defb 0ffh,0ffh,000h,000h,0ffh,000h,0ffh,000h			; tile 05h
	defb 0e7h,000h,0f3h,00ch,0ffh,000h,000h,0ffh
	defb 0ffh,0ffh,0bfh,0c0h,0a0h,0dfh,0a0h,0dfh			; tile 06h
	defb 0a0h,0dfh,0a0h,0dfh,0a0h,0dfh,080h,0ffh
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,000h,0ffh			; tile 07h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 0ffh,0ffh,040h,080h,059h,082h,05fh,080h			; tile 08h
	defb 03fh,0c0h,053h,084h,05fh,080h,000h,0ffh
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,001h,0ffh			; tile 09h
	defb 083h,0feh,06eh,0fdh,018h,0f7h,008h,0ffh
	defb 0ffh,0ffh,040h,080h,05fh,080h,051h,082h			; tile 0Ah
	defb 058h,087h,05fh,080h,05fh,080h,000h,0ffh
	defb 0ffh,0ffh,0bfh,0c0h,0c0h,0bfh,0e0h,09fh			; tile 0Bh
	defb 0d0h,08fh,0d8h,087h,0dch,083h,080h,0ffh
	defb 0ffh,0ffh,0bfh,0c0h,0a0h,0dfh,0a0h,0dfh			; tile 0Ch
	defb 0a8h,0dfh,0a0h,0dfh,0a2h,0dfh,080h,0ffh
	defb 0ffh,0ffh,080h,0c0h,0bfh,0c0h,0afh,0d0h			; tile 0Dh
	defb 0a7h,0d8h,0a3h,0dch,0a1h,0deh,080h,0ffh
; 8247h. 23 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b3_023:
	defb 0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 00h
	defb 0ffh,000h,0ffh,0f0h,000h,0f8h,0c0h,000h
	defb 0e0h,080h,000h,0c0h,080h,000h,090h,000h
	defb 0fch,0ffh,000h,000h,0feh,0e0h,000h,0f0h			; tile 01h
	defb 000h,000h,088h,000h,080h,000h,000h,080h
	defb 000h,000h,080h,000h,000h,080h,000h,000h
	defb 0ffh,000h,000h,080h,000h,000h,080h,000h			; tile 02h
	defb 000h,080h,000h,000h,080h,00eh,000h,080h
	defb 01fh,00eh,080h,03fh,01fh,000h,040h,03fh
	defb 0feh,001h,000h,000h,001h,000h,000h,003h			; tile 03h
	defb 000h,000h,003h,000h,000h,001h,000h,000h
	defb 087h,001h,000h,0cfh,083h,000h,000h,0c7h
	defb 0adh,0aah,050h,0b9h,0a4h,040h,0e7h,090h			; tile 04h
	defb 000h,09fh,080h,000h,0bfh,0c0h,000h,0bfh
	defb 0c0h,000h,0bfh,080h,000h,0bfh,080h,000h
	defb 0ffh,000h,000h,080h,004h,004h,088h,014h			; tile 05h
	defb 01ch,084h,016h,038h,088h,02ch,010h,086h
	defb 018h,000h,09ch,000h,000h,080h,000h,000h
	defb 0ffh,0bfh,000h,0bfh,080h,000h,0bfh,0c0h			; tile 06h
	defb 000h,0bfh,080h,000h,09fh,0a0h,000h,09fh
	defb 080h,000h,09fh,0c0h,040h,0cfh,0d0h,000h
	defb 0c6h,0c7h,038h,07ch,0feh,080h,0cbh,0c4h			; tile 07h
	defb 000h,03eh,038h,000h,0feh,0e0h,000h,0feh
	defb 000h,000h,0f8h,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,000h,000h,000h,0ffh,000h,000h			; tile 08h
	defb 0ffh,000h,03fh,0c0h,01fh,03bh,0c0h,01bh
	defb 03bh,0c0h,000h,024h,0c0h,01fh,03bh,0c0h
	defb 0ffh,0ffh,000h,000h,000h,0ffh,000h,000h			; tile 09h
	defb 0ffh,002h,0fdh,001h,0fah,069h,001h,06ah
	defb 069h,001h,002h,091h,001h,0fah,069h,001h
	defb 09bh,0bbh,040h,000h,024h,0c0h,01fh,03bh			; tile 0Ah
	defb 0c0h,01bh,03bh,0c0h,000h,024h,0c0h,03fh
	defb 000h,0c0h,03fh,03fh,0c0h,000h,07fh,0ffh
	defb 06ah,068h,001h,002h,091h,001h,0fah,069h			; tile 0Bh
	defb 001h,06ah,069h,001h,002h,091h,001h,0feh
	defb 001h,001h,0feh,0ffh,001h,000h,0ffh,0ffh
	defb 0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 0Ch
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h
	defb 0ffh,0f0h,000h,0ffh,0c0h,000h,0e4h,000h
	defb 0ffh,0ffh,000h,03fh,040h,0ffh,020h,05fh			; tile 0Dh
	defb 0ffh,020h,05fh,0ffh,020h,05fh,0ffh,020h
	defb 05fh,0ffh,000h,0ffh,007h,000h,01fh,000h
	defb 03fh,0ffh,000h,007h,038h,00fh,001h,00eh			; tile 0Eh
	defb 000h,000h,003h,000h,000h,001h,000h,001h
	defb 002h,000h,000h,001h,000h,000h,001h,000h
	defb 0ffh,0bfh,000h,0bfh,086h,000h,0bfh,0c3h			; tile 0Fh
	defb 000h,0bfh,081h,000h,09fh,0a0h,000h,09fh
	defb 080h,000h,09fh,0dfh,040h,0cfh,0d0h,000h
	defb 0f9h,0fdh,006h,014h,09ah,00fh,0a9h,0bdh			; tile 10h
	defb 016h,0c3h,003h,01ch,0d6h,036h,009h,0e3h
	defb 00bh,000h,0fch,005h,000h,0feh,000h,000h
	defb 0c0h,03ah,001h,001h,00dh,000h,000h,002h			; tile 11h
	defb 000h,000h,013h,000h,008h,001h,000h,000h
	defb 001h,000h,000h,001h,000h,000h,003h,000h
	defb 09fh,0bfh,040h,087h,0a8h,040h,081h,0deh			; tile 12h
	defb 060h,0c0h,0c3h,03ch,085h,094h,07bh,0b0h
	defb 0f1h,04fh,0a0h,0a4h,05fh,0e6h,0e6h,019h
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 13h
	defb 000h,000h,080h,000h,000h,0c0h,000h,000h
	defb 0f0h,080h,000h,0f8h,0e0h,040h,007h,0f8h
	defb 0ffh,000h,000h,080h,000h,000h,080h,000h			; tile 14h
	defb 000h,080h,000h,000h,080h,000h,000h,080h
	defb 007h,000h,080h,07fh,007h,000h,000h,07fh
	defb 0feh,000h,000h,001h,002h,001h,000h,007h			; tile 15h
	defb 003h,000h,03fh,007h,004h,0f9h,01fh,006h
	defb 0ffh,0f9h,040h,09fh,0ffh,000h,000h,0ffh
	defb 002h,003h,0fch,0fdh,0feh,000h,00bh,004h			; tile 16h
	defb 000h,0ffh,0e8h,000h,0ffh,000h,000h,0ffh
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; 846Fh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b3_040:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
; 847Fh. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b3_042:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh			; tile 01h
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 02h
; 8497h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b3_045:
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh			; tile 00h
; 849Fh. 58 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b3_046:
	defb 0ffh,0ffh,0ffh,0d0h,0d1h,0feh,0d1h,0feh			; tile 00h
	defb 0d1h,0feh,0d1h,0feh,0d1h,0feh,0d1h,0feh
	defb 0d1h,0feh,0d1h,0feh,0d1h,0feh,0d1h,0feh			; tile 01h
	defb 0d1h,0feh,0d1h,0feh,0d1h,0feh,0d1h,0feh
	defb 0ffh,0ffh,07fh,00bh,08bh,07fh,08bh,07fh			; tile 02h
	defb 08bh,07fh,08bh,07fh,08bh,07fh,08bh,07fh
	defb 08bh,07fh,08bh,07fh,08bh,07fh,08bh,07fh			; tile 03h
	defb 08bh,07fh,08bh,07fh,08bh,07fh,08bh,07fh
	defb 000h,0ffh,000h,0ffh,080h,0ffh,080h,0ffh			; tile 04h
	defb 0c0h,07fh,0c0h,07fh,0c0h,07fh,0c0h,07fh
	defb 060h,0bfh,060h,0bfh,060h,0bfh,060h,0bfh			; tile 05h
	defb 030h,0dfh,030h,0dfh,030h,0dfh,030h,0dfh
	defb 018h,0efh,018h,0efh,018h,0efh,018h,0efh			; tile 06h
	defb 00ch,0f7h,00ch,0f7h,00ch,0f7h,00ch,0f7h
	defb 006h,0fbh,006h,0fbh,006h,0fbh,006h,0fbh			; tile 07h
	defb 003h,0fdh,003h,0fdh,003h,0fdh,003h,0fdh
	defb 06eh,081h,06ch,083h,06dh,083h,06dh,083h			; tile 08h
	defb 06ah,086h,06ah,086h,06ah,086h,06ah,086h
	defb 074h,08ch,074h,08ch,074h,08ch,074h,08ch			; tile 09h
	defb 06ah,098h,06ah,098h,06ah,098h,06ah,098h
	defb 056h,0b0h,056h,0b0h,056h,0b0h,056h,0b0h			; tile 0Ah
	defb 02eh,0e0h,02eh,0e0h,02eh,0e0h,02eh,0e0h
	defb 04eh,0c0h,04eh,0c0h,04eh,0c0h,04eh,0c0h			; tile 0Bh
	defb 0aeh,080h,0aeh,080h,0aeh,080h,0aeh,080h
	defb 020h,0dfh,020h,0dfh,020h,0dfh,030h,0dfh			; tile 0Ch
	defb 030h,0dfh,030h,0dfh,030h,0dfh,034h,0dfh
	defb 034h,0dfh,034h,0dfh,034h,0dfh,036h,0dfh			; tile 0Dh
	defb 036h,0dfh,036h,0dfh,036h,0dfh,036h,0dfh
	defb 036h,0dfh,016h,0efh,016h,0efh,016h,0efh			; tile 0Eh
	defb 016h,0efh,00fh,0f7h,00eh,0f7h,00fh,0f7h
	defb 00fh,0f7h,007h,0fbh,007h,0fbh,007h,0fbh			; tile 0Fh
	defb 007h,0fbh,003h,0fdh,003h,0fdh,001h,0ffh
	defb 06eh,080h,06eh,080h,06eh,080h,066h,088h			; tile 10h
	defb 066h,088h,066h,088h,066h,088h,046h,0a8h
	defb 046h,0a8h,046h,0a8h,046h,0a8h,00eh,0e8h			; tile 11h
	defb 00eh,0e8h,02eh,0e8h,0eeh,0e8h,06eh,0e8h
	defb 06eh,0e8h,06eh,0e8h,06eh,0e8h,06eh,0e8h			; tile 12h
	defb 06eh,0e8h,06eh,0e8h,066h,0e0h,066h,0e0h
	defb 06eh,0e0h,0eeh,0e0h,04eh,0c0h,04eh,0c0h			; tile 13h
	defb 06eh,0c0h,06eh,0c0h,02eh,080h,02eh,080h
	defb 0c6h,0f9h,0a5h,0f8h,0a7h,0f8h,0a3h,0fch			; tile 14h
	defb 0a5h,0fah,0aeh,0ffh,0f6h,0f8h,0b1h,0eeh
	defb 0c1h,0feh,0a3h,0fch,0a6h,0ffh,0bfh,0ffh			; tile 15h
	defb 0e7h,0ffh,0f3h,0ffh,0fbh,0dfh,0ddh,0ffh
	defb 0d1h,0feh,0d1h,0feh,0d0h,0ffh,0d0h,0ffh			; tile 16h
	defb 0dfh,0ffh,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 08bh,07fh,08bh,07fh,00bh,0ffh,00bh,0ffh			; tile 17h
	defb 0fbh,0ffh,003h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,000h,0ffh,000h,080h,07fh,080h,07fh			; tile 18h
	defb 08fh,07fh,088h,07fh,08bh,07fh,08bh,07fh
	defb 000h,000h,0ffh,000h,001h,0feh,001h,0feh			; tile 19h
	defb 0f1h,0feh,011h,0feh,0d1h,0feh,0d1h,0feh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 1Ah
	defb 0ffh,0ffh,003h,0ffh,0fbh,0ffh,00bh,0ffh
	defb 08bh,07fh,08bh,07fh,08bh,07fh,08bh,07fh			; tile 1Bh
	defb 08bh,07fh,088h,07fh,08fh,07fh,000h,0ffh
	defb 0d1h,0feh,0d1h,0feh,0d1h,0feh,0d1h,0feh			; tile 1Ch
	defb 0d1h,0feh,011h,0feh,0f0h,0ffh,001h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,0ffh			; tile 1Dh
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0bfh,0dfh,09bh,0ech,08bh,0fch			; tile 1Eh
	defb 08bh,0fch,0aah,0fdh,08bh,0fch,088h,0ffh
	defb 0ddh,0a2h,0edh,0bah,0bdh,0fah,0adh,0fah			; tile 1Fh
	defb 0bdh,0eah,06dh,0fah,07dh,0fah,06dh,0bah
	defb 03ch,0ebh,02dh,0fah,03dh,0fah,02dh,0fah			; tile 20h
	defb 03dh,0eah,02dh,0fah,03dh,0fah,02dh,0fah
	defb 03dh,0eah,02dh,0fah,07dh,0fah,06dh,0fah			; tile 21h
	defb 07dh,0eah,0edh,0bah,0bdh,0fah,0aah,0ffh
	defb 07dh,083h,001h,0ffh,001h,0ffh,001h,0ffh			; tile 22h
	defb 003h,0feh,003h,0feh,002h,0feh,002h,0feh
	defb 004h,0feh,004h,0feh,004h,0feh,004h,0feh			; tile 23h
	defb 008h,0feh,00ah,0fch,00ah,0fch,00ah,0fch
	defb 012h,0fch,012h,0fch,016h,0f8h,016h,0f8h			; tile 24h
	defb 026h,0f8h,026h,0f8h,026h,0f8h,02eh,0f0h
	defb 04eh,0f0h,04eh,0f0h,04eh,0f0h,04eh,0f0h			; tile 25h
	defb 08eh,0f0h,09eh,0e0h,09eh,0e0h,09eh,0e0h
	defb 08eh,0e0h,08eh,0e0h,08eh,0e0h,086h,0e8h			; tile 26h
	defb 0a6h,0c8h,0a6h,0c8h,0a6h,0c8h,086h,0e8h
	defb 0f7h,008h,00ch,0fbh,000h,0ffh,018h,0f7h			; tile 27h
	defb 008h,0f7h,010h,0ffh,030h,0efh,060h,0dfh
	defb 0feh,021h,011h,0feh,031h,0eeh,031h,0eeh			; tile 28h
	defb 070h,0efh,020h,0ffh,018h,0f7h,010h,0ffh
	defb 0c1h,0feh,030h,0efh,020h,0ffh,018h,0f7h			; tile 29h
	defb 000h,0ffh,008h,0ffh,020h,0dfh,000h,0ffh
	defb 000h,0ffh,0f8h,00fh,008h,0ffh,008h,0ffh			; tile 2Ah
	defb 06ch,0dbh,068h,09fh,02ch,0dbh,06ch,0dbh
	defb 000h,0ffh,070h,0efh,000h,0ffh,077h,0e8h			; tile 2Bh
	defb 004h,0fbh,07fh,0ffh,06ah,0ffh,055h,0ffh
	defb 000h,0ffh,00eh,0fdh,000h,0ffh,00eh,0fdh			; tile 2Ch
	defb 040h,0ffh,0feh,0fdh,0aah,0fdh,05ah,0fdh
	defb 07fh,0eah,05dh,0f7h,07fh,0eah,07fh,0ffh			; tile 2Dh
	defb 071h,0ffh,064h,0ffh,03fh,0c2h,002h,0ffh
	defb 0fah,0adh,0dah,07dh,0fah,0adh,0fah,0fdh			; tile 2Eh
	defb 002h,0fdh,002h,0fdh,0fch,003h,000h,0ffh
	defb 068h,09fh,02eh,0ddh,06ch,0dfh,06bh,09eh			; tile 2Fh
	defb 02bh,0deh,068h,0dfh,069h,09fh,029h,0dfh
	defb 02eh,080h,02eh,080h,02eh,080h,02eh,080h			; tile 30h
	defb 02eh,080h,02eh,080h,02eh,080h,02eh,080h
	defb 02fh,080h,02fh,080h,02fh,080h,02fh,080h			; tile 31h
	defb 02eh,081h,02eh,081h,02eh,081h,02eh,081h
	defb 02ch,083h,02ch,083h,02ch,083h,02ch,083h			; tile 32h
	defb 028h,087h,028h,087h,028h,087h,028h,087h
	defb 030h,08fh,030h,08fh,031h,08eh,031h,08eh			; tile 33h
	defb 021h,09eh,022h,09dh,022h,09dh,022h,09dh
	defb 042h,0bdh,044h,0bbh,044h,0bbh,044h,0bbh			; tile 34h
	defb 004h,0ffh,003h,0ffh,002h,0fdh,080h,0ffh
	defb 0ffh,000h,000h,0ffh,007h,0ffh,005h,0ffh			; tile 35h
	defb 007h,0fdh,007h,0fdh,005h,0ffh,00fh,0fdh
	defb 0ffh,000h,000h,0ffh,0f0h,0ffh,050h,0ffh			; tile 36h
	defb 0f0h,05fh,0f0h,05fh,050h,0ffh,0f8h,05fh
	defb 0ffh,020h,012h,0ffh,01ah,0f5h,018h,0f7h			; tile 37h
	defb 02ch,0fbh,034h,0efh,006h,0fdh,002h,0ffh
	defb 003h,0feh,006h,0fdh,002h,0fdh,004h,0ffh			; tile 38h
	defb 004h,0ffh,002h,0fdh,002h,0ffh,000h,0ffh
	defb 000h,0ffh,0d5h,02ah,02ah,0ffh,02ah,0ffh			; tile 39h
	defb 000h,0ffh,000h,0ffh,015h,0ffh,0ffh,0f5h
; 883Fh. 26 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b3_081:
	defb 000h,0ffh,060h,09fh,08ch,0fbh,088h,0f7h			; tile 00h
	defb 004h,0fbh,00ch,0fbh,06ch,0dbh,0ech,05bh
	defb 095h,0ffh,0f5h,01fh,03fh,0dfh,01fh,0e0h			; tile 01h
	defb 000h,0ffh,0ffh,0ffh,0f7h,00ch,00ch,0fbh
	defb 06ch,0dbh,06ch,0dbh,0e8h,0d7h,0e4h,01bh			; tile 02h
	defb 00ch,0fbh,0f4h,0fbh,058h,0a7h,030h,0efh
	defb 0ffh,000h,000h,0ffh,006h,0fbh,00bh,0fbh			; tile 03h
	defb 006h,0fbh,01dh,0c2h,009h,0c6h,02fh,0c0h
	defb 0ffh,000h,000h,0ffh,018h,0efh,0ech,0efh			; tile 04h
	defb 018h,0efh,0f4h,00bh,0e6h,01bh,0fbh,007h
	defb 027h,0c0h,031h,0c0h,030h,0cfh,02fh,0dfh			; tile 05h
	defb 01fh,0ffh,007h,0ffh,001h,0ffh,000h,0ffh
	defb 0fbh,007h,073h,00fh,003h,0ffh,0fbh,0ffh			; tile 06h
	defb 0ffh,0ffh,0feh,0ffh,0feh,0ffh,000h,0ffh
	defb 004h,0ffh,00ch,0fbh,000h,0ffh,00ch,0fbh			; tile 07h
	defb 00ch,0fbh,058h,0f7h,030h,0efh,020h,0ffh
	defb 0feh,0feh,040h,084h,052h,088h,046h,090h			; tile 08h
	defb 04eh,0a0h,00eh,0c0h,02eh,080h,02eh,080h
	defb 000h,000h,0bfh,000h,087h,007h,000h,07fh			; tile 09h
	defb 0ffh,0ffh,080h,07fh,080h,07fh,080h,07fh
	defb 000h,000h,0ffh,000h,077h,077h,000h,0ffh			; tile 0Ah
	defb 0ffh,0ffh,001h,0ffh,001h,0ffh,001h,0ffh
	defb 000h,000h,0ffh,000h,077h,077h,000h,0ffh			; tile 0Bh
	defb 0ffh,0ffh,080h,07fh,080h,07fh,080h,07fh
	defb 000h,000h,0ffh,000h,070h,070h,000h,0ffh			; tile 0Ch
	defb 0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 07fh,000h,07fh,000h,05fh,020h,07bh,004h			; tile 0Dh
	defb 053h,02ch,081h,0feh,0ffh,0ffh,006h,0fdh
	defb 0feh,001h,0deh,021h,0feh,001h,0deh,021h			; tile 0Eh
	defb 09ah,065h,000h,0ffh,0ffh,0ffh,000h,0ffh
	defb 07fh,080h,080h,0ffh,080h,0ffh,080h,0ffh			; tile 0Fh
	defb 0c0h,07fh,0c0h,07fh,0c0h,07fh,0c0h,07fh
	defb 0afh,0c0h,0afh,0c0h,0afh,0c0h,0afh,0c0h			; tile 10h
	defb 02eh,081h,02eh,081h,02eh,081h,02eh,081h
	defb 07fh,07fh,020h,000h,05fh,080h,02fh,0c0h			; tile 11h
	defb 017h,0e0h,00bh,0f0h,004h,0f9h,003h,0fdh
	defb 000h,0ffh,05fh,0e0h,0c0h,0ffh,0ffh,0ffh			; tile 12h
	defb 0cfh,07fh,0c7h,07fh,0c3h,07fh,0c1h,07fh
	defb 0e7h,0efh,0c3h,00ch,014h,0efh,0f7h,0efh			; tile 13h
	defb 0f7h,0efh,0f7h,0efh,0f7h,0efh,0f7h,0efh
	defb 0f7h,0efh,0f7h,0efh,0f7h,0efh,0f7h,0efh			; tile 14h
	defb 0f7h,0efh,0f7h,0efh,0f7h,0efh,0f7h,0efh
	defb 0ffh,0ffh,0fdh,003h,003h,0ffh,0ffh,0ffh			; tile 15h
	defb 0f2h,0feh,0eah,0f6h,0dah,0e6h,0bah,0c6h
	defb 040h,03fh,040h,0ffh,0b0h,06fh,090h,07fh			; tile 16h
	defb 098h,077h,08ch,07bh,09eh,075h,032h,0efh
	defb 0fdh,002h,082h,07fh,086h,07dh,08ch,07bh			; tile 17h
	defb 088h,07fh,09ch,077h,070h,0efh,080h,07fh
	defb 019h,0efh,01bh,0eeh,01ah,0efh,01eh,0edh			; tile 18h
	defb 00ch,0f7h,00ch,0f7h,00ch,0f7h,00ch,0f7h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 19h
	defb 0ffh,0ffh,0c0h,0ffh,0dfh,0ffh,0d0h,0ffh
; 89DFh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b3_09b:
	defb 0ffh,0ffh,000h,000h,000h,0ffh,000h,0ffh			; tile 00h
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,0ffh
	defb 000h,000h,000h,000h,000h,000h,008h,000h			; tile 01h
	defb 000h,004h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 018h,000h,020h,004h,020h,004h,000h,018h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 03h
	defb 008h,000h,020h,002h,031h,000h,0ffh,000h
; 8A1Fh. 54 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b3_09f:
	defb 0ffh,0f0h,00fh,010h,01fh,00fh,010h,0f8h			; tile 00h
	defb 00fh,010h,0f8h,00fh,013h,01bh,00ch,012h
	defb 01ah,00dh,0f2h,01ah,00dh,0f2h,0fah,00dh
	defb 0ffh,00fh,0f0h,008h,0f8h,0f0h,008h,01fh			; tile 01h
	defb 0f0h,008h,01fh,0f0h,0c8h,0d8h,030h,048h
	defb 058h,0b0h,04fh,058h,0b0h,04fh,05fh,0b0h
	defb 00fh,091h,0e0h,0a8h,0aah,050h,0f4h,0f4h			; tile 02h
	defb 008h,05ah,05ah,0a4h,0ebh,0eah,014h,0e7h
	defb 037h,018h,027h,096h,018h,007h,017h,018h
	defb 0aeh,0a8h,050h,092h,093h,06dh,0dch,05ch			; tile 03h
	defb 023h,0cfh,04fh,030h,035h,0b5h,04ah,05fh
	defb 09fh,020h,0bfh,04fh,000h,08ch,002h,000h
	defb 00fh,02eh,030h,00fh,0cfh,0f0h,03eh,03eh			; tile 04h
	defb 0c1h,0ffh,0ffh,000h,07dh,07fh,082h,0fah
	defb 0fbh,005h,0e1h,0e8h,01fh,094h,02fh,003h
	defb 0a1h,0aeh,047h,0e0h,0f1h,01fh,0c7h,0c7h			; tile 05h
	defb 03fh,0b0h,0b0h,050h,080h,083h,04fh,08eh
	defb 08eh,051h,0b1h,0b6h,00fh,0a0h,0b1h,01fh
	defb 0ffh,000h,0e0h,040h,0b8h,0f8h,0f0h,0f5h			; tile 06h
	defb 0fch,0ebh,0eah,0ech,005h,0f4h,0f6h,003h
	defb 012h,0f8h,0ebh,00ah,0f4h,057h,0aeh,0f8h
	defb 0cfh,080h,000h,083h,080h,07fh,0ffh,0ffh			; tile 07h
	defb 000h,0fch,0fch,003h,0feh,0feh,001h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h
	defb 003h,0f6h,0fch,043h,0b3h,0fch,061h,090h			; tile 08h
	defb 0feh,0c3h,032h,0fch,003h,0f2h,0fch,003h
	defb 012h,0fch,0ebh,00ah,0f4h,057h,0aeh,0f8h
	defb 043h,0b6h,0fch,003h,0f2h,0fch,0a1h,0b0h			; tile 09h
	defb 05eh,01bh,01ah,0e4h,007h,006h,0f8h,083h
	defb 082h,07ch,0a3h,0a2h,05ch,083h,082h,07ch
	defb 0a5h,0afh,05ah,0b6h,0b6h,049h,0cbh,0ddh			; tile 0Ah
	defb 034h,0e4h,0e2h,018h,093h,0d3h,060h,0d5h
	defb 0d2h,020h,0b5h,0aah,040h,0f3h,0ech,000h
	defb 087h,0a3h,040h,083h,0cch,070h,095h,09eh			; tile 0Bh
	defb 068h,0a6h,097h,078h,082h,0aah,07ch,0deh
	defb 0d7h,028h,0a2h,0abh,05ch,0d6h,0f0h,028h
	defb 0d0h,02ah,01fh,084h,06ah,03fh,020h,08ah			; tile 0Ch
	defb 07fh,049h,079h,036h,001h,0c5h,07eh,011h
	defb 099h,06eh,03ah,05ah,005h,01dh,02dh,002h
	defb 0ffh,000h,000h,043h,0bfh,0fch,0f8h,0fdh			; tile 0Dh
	defb 004h,003h,006h,0fch,003h,006h,0fch,003h
	defb 006h,0fch,083h,086h,07ch,0c3h,0c6h,03ch
	defb 0e3h,0e6h,01ch,0f3h,0f7h,00ch,043h,0c2h			; tile 0Eh
	defb 0bch,003h,0bah,0fch,003h,0bah,0fch,003h
	defb 0aah,0fch,003h,0bah,0fch,043h,042h,0bch
	defb 0ffh,0ffh,000h,080h,080h,07fh,080h,080h			; tile 0Fh
	defb 07fh,0c0h,080h,000h,0ffh,0c0h,000h,0a0h
	defb 0e0h,05fh,0f0h,0d8h,02fh,0afh,0ffh,050h
	defb 0ffh,0feh,000h,003h,002h,0fch,003h,002h			; tile 10h
	defb 0fch,007h,002h,000h,0ffh,002h,000h,003h
	defb 002h,0fch,003h,002h,0fch,0ffh,0feh,000h
	defb 0a5h,0afh,05ah,0b6h,0b6h,049h,0cbh,0ddh			; tile 11h
	defb 034h,0e4h,0e2h,018h,09bh,0d3h,060h,0d5h
	defb 0d2h,020h,0b5h,0aah,040h,0f3h,0ech,000h
	defb 0e0h,01eh,00fh,082h,072h,03dh,08fh,04fh			; tile 12h
	defb 070h,09fh,01fh,060h,01fh,09fh,0e0h,03fh
	defb 03ch,0c0h,03eh,038h,0c0h,02ch,029h,0d0h
	defb 000h,039h,000h,038h,0c6h,03ch,061h,09bh			; tile 13h
	defb 07eh,021h,059h,07eh,025h,05dh,07ah,031h
	defb 0d9h,07eh,021h,0d9h,06eh,021h,059h,07eh
	defb 031h,0d9h,07eh,021h,0d9h,06eh,021h,0d9h			; tile 14h
	defb 07eh,031h,0d9h,07eh,021h,055h,06eh,021h
	defb 0d1h,07eh,005h,0c5h,07ah,023h,09bh,07ch
	defb 041h,0bdh,07eh,001h,0e5h,07eh,019h,0d9h			; tile 15h
	defb 066h,03dh,0bdh,042h,05bh,0dah,024h,067h
	defb 0a4h,018h,03eh,0d9h,000h,080h,02dh,000h
	defb 000h,000h,0ffh,01fh,01fh,0e0h,0ffh,0f0h			; tile 16h
	defb 000h,019h,010h,0e0h,01ah,010h,0e0h,01ah
	defb 010h,0e0h,01ch,010h,0e0h,019h,010h,0e0h
	defb 000h,000h,0ffh,0ffh,0ffh,000h,0ffh,000h			; tile 17h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,0ffh,0f8h,0f8h,007h,0ffh,00fh			; tile 18h
	defb 000h,018h,008h,007h,098h,008h,007h,018h
	defb 008h,007h,01ch,00ch,003h,01ah,00ah,005h
	defb 018h,010h,0e0h,018h,010h,0e0h,018h,010h			; tile 19h
	defb 0e0h,018h,010h,0e0h,018h,010h,0e0h,018h
	defb 010h,0e0h,018h,010h,0e0h,018h,010h,0e0h
	defb 01ah,00eh,005h,01ah,00eh,005h,01ah,00ah			; tile 1Ah
	defb 005h,01ah,00ah,005h,01ah,00ah,005h,01ch
	defb 00ch,003h,018h,008h,007h,018h,008h,007h
	defb 01ah,012h,0e0h,01ah,011h,0e0h,01ah,011h			; tile 1Bh
	defb 0e0h,01ah,011h,0e0h,01ah,011h,0e0h,01ah
	defb 011h,0e0h,018h,012h,0e0h,018h,010h,0e0h
	defb 018h,008h,007h,018h,008h,007h,018h,008h			; tile 1Ch
	defb 007h,018h,008h,007h,018h,008h,007h,01ch
	defb 00ch,003h,01ah,00ah,005h,01ah,00eh,005h
	defb 018h,010h,0e0h,018h,010h,0e0h,018h,010h			; tile 1Dh
	defb 0e0h,018h,012h,0e0h,018h,011h,0e0h,01ah
	defb 010h,0e0h,01ah,010h,0e0h,01fh,010h,0e0h
	defb 01ah,00eh,005h,01ah,00ah,005h,01ah,04ah			; tile 1Eh
	defb 005h,01ah,00ah,005h,05ch,00ch,003h,018h
	defb 008h,007h,058h,008h,007h,0f8h,008h,007h
	defb 005h,00dh,0fah,005h,005h,0fah,00dh,00dh			; tile 1Fh
	defb 0f2h,000h,003h,0ffh,000h,000h,0ffh,005h
	defb 005h,0ffh,000h,000h,0fah,000h,000h,0ffh
	defb 050h,058h,0afh,050h,050h,0afh,058h,058h			; tile 20h
	defb 0a7h,000h,0f0h,0ffh,000h,000h,0ffh,050h
	defb 050h,0ffh,000h,000h,0afh,000h,000h,0ffh
	defb 000h,000h,0ffh,000h,01fh,0ffh,000h,020h			; tile 21h
	defb 0ffh,00ah,02ah,0fah,000h,020h,0ffh,01fh
	defb 01fh,0e0h,002h,003h,0fdh,004h,006h,0fbh
	defb 010h,010h,0efh,000h,0dch,0ffh,022h,032h			; tile 22h
	defb 0ddh,0aah,0aah,0adh,082h,0c2h,07dh,0fch
	defb 0fch,003h,004h,006h,0fbh,004h,004h,0fbh
	defb 010h,010h,0efh,008h,00ch,0f7h,004h,006h			; tile 23h
	defb 0fbh,004h,006h,0fbh,003h,003h,0fch,007h
	defb 00dh,0f8h,03fh,03fh,0c0h,067h,0c2h,080h
	defb 000h,000h,0ffh,000h,000h,0ffh,001h,001h			; tile 24h
	defb 0feh,0c2h,0c3h,03dh,0b2h,0f2h,04dh,0cch
	defb 05eh,033h,0feh,0feh,001h,03bh,013h,000h
	defb 008h,018h,0f7h,009h,009h,0f6h,005h,005h			; tile 25h
	defb 0fah,006h,004h,0f8h,003h,003h,0fch,016h
	defb 01ch,0e8h,00fh,00fh,0f0h,00ch,008h,0f0h
	defb 0ffh,0ffh,000h,0b1h,054h,000h,0ffh,0ffh			; tile 26h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,000h,0eah
	defb 0eah,015h,0ffh,0ffh,000h,080h,080h,07fh
	defb 0ffh,0ffh,000h,08ch,0a6h,000h,0ffh,0ffh			; tile 27h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,000h,0abh
	defb 0abh,054h,0ffh,0ffh,000h,081h,081h,07eh
	defb 0e0h,0e0h,01fh,090h,038h,06fh,0c8h,0cch			; tile 28h
	defb 037h,068h,0ach,017h,0f8h,0f8h,007h,070h
	defb 098h,00fh,0e0h,0f0h,01fh,038h,098h,007h
	defb 000h,000h,0ffh,000h,000h,0ffh,040h,040h			; tile 29h
	defb 0ffh,0e0h,0e0h,0ffh,000h,000h,0ffh,055h
	defb 055h,0d5h,000h,000h,0ffh,000h,000h,0ffh
	defb 0e7h,0f7h,018h,0e7h,0f7h,018h,0e7h,0f7h			; tile 2Ah
	defb 018h,0e7h,0f7h,018h,0e7h,0f6h,018h,0e7h
	defb 0f7h,018h,0e7h,0f4h,018h,0e7h,0f4h,018h
	defb 0e7h,0f7h,018h,0e7h,0d4h,018h,0e7h,0f7h			; tile 2Bh
	defb 018h,0e7h,0f7h,018h,0e7h,094h,018h,0e7h
	defb 0f7h,018h,0e7h,094h,018h,0e7h,094h,018h
	defb 0e7h,0f7h,018h,0e7h,014h,018h,0e7h,0f7h			; tile 2Ch
	defb 018h,0e7h,0f7h,018h,0e7h,014h,018h,0e7h
	defb 0f7h,018h,0e7h,014h,018h,0e7h,014h,018h
	defb 0e7h,0f7h,018h,0e7h,0f7h,018h,0e7h,0f7h			; tile 2Dh
	defb 018h,0e7h,0f7h,018h,0e7h,0f6h,018h,0e7h
	defb 0f4h,018h,0e7h,0f4h,018h,0e7h,0f4h,018h
	defb 0e7h,0f7h,018h,0e7h,0d4h,018h,0e4h,094h			; tile 2Eh
	defb 018h,0e4h,014h,018h,0e4h,014h,018h,0c4h
	defb 014h,018h,084h,014h,018h,004h,014h,018h
	defb 0e7h,0f7h,018h,0e7h,094h,018h,084h,014h			; tile 2Fh
	defb 018h,084h,014h,018h,084h,014h,018h,084h
	defb 014h,018h,084h,014h,018h,084h,014h,018h
	defb 0e7h,0f7h,018h,0e7h,014h,018h,004h,014h			; tile 30h
	defb 018h,004h,014h,018h,004h,014h,018h,004h
	defb 014h,018h,004h,014h,018h,004h,014h,018h
	defb 0e7h,0f7h,018h,0e7h,0d4h,018h,0f7h,084h			; tile 31h
	defb 018h,010h,0e1h,0ffh,000h,010h,0ffh,0e7h
	defb 0f7h,018h,0e5h,084h,018h,083h,0a8h,000h
	defb 0e7h,014h,018h,004h,014h,018h,014h,004h			; tile 32h
	defb 018h,014h,0e5h,0fbh,000h,010h,0ffh,0e7h
	defb 0f7h,018h,004h,006h,018h,000h,01ch,000h
	defb 0e7h,014h,018h,084h,014h,018h,094h,004h			; tile 33h
	defb 018h,014h,0e5h,0fbh,000h,010h,0ffh,0e7h
	defb 0f7h,018h,084h,006h,018h,080h,01ch,000h
	defb 0ffh,000h,080h,0c0h,000h,0c0h,020h,040h			; tile 34h
	defb 0e0h,010h,020h,0f0h,008h,010h,0f8h,004h
	defb 00ah,0fch,002h,005h,0feh,001h,003h,0feh
	defb 0ffh,002h,001h,083h,000h,007h,085h,002h			; tile 35h
	defb 00fh,089h,006h,01fh,019h,0c6h,03fh,029h
	defb 096h,07fh,049h,036h,0ffh,049h,036h,0ffh
; 8F2Fh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b3_0d5:
	defb 037h,03eh,023h,03eh,03fh,03eh,001h,000h			; tile 00h
	defb 03fh,03eh,023h,03eh,037h,03eh,03fh,000h
; 8F3Fh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b3_0d6:
	defb 037h,03eh,023h,03eh,03fh,03eh,001h,000h			; tile 00h
	defb 03fh,03eh,023h,03eh,037h,03eh,03fh,000h
; 8F4Fh. Tile list: slot 0 of prison_b1. 5-byte records (flags and tile count, color-set
; index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_prison_b1_slot_0:
	defb 043h,005h,050h			; 3 tiles, 2 bitplanes, cell 2/16
	defw tiles_prison_b1_050
	defb 042h,00eh,053h			; 2 tiles, 2 bitplanes, cell 2/19
	defw tiles_prison_b1_053
	defb 042h,00ah,055h			; 2 tiles, 2 bitplanes, cell 2/21
	defw tiles_prison_b1_055
	defb 084h,00ah,057h			; 4 tiles, 3 bitplanes, cell 2/23
	defw tiles_prison_b1_057
	defb 049h,005h,060h			; 9 tiles, 2 bitplanes, cell 3/0
	defw tiles_prison_b1_060
	defb 086h,00ah,070h			; 6 tiles, 3 bitplanes, cell 3/16
	defw tiles_prison_b1_070
	defb 0ffh
; 8F6Eh. Tile list: slot 6 of prison_b1. 5-byte records (flags and tile count, color-set
; index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_prison_b1_slot_6:
	defb 042h,008h,001h			; 2 tiles, 2 bitplanes, cell 0/1
	defw tiles_prison_b1_301
	defb 042h,009h,003h			; 2 tiles, 2 bitplanes, cell 0/3
	defw tiles_prison_b1_303
	defb 084h,008h,005h			; 4 tiles, 3 bitplanes, cell 0/5
	defw tiles_prison_b1_305
	defb 044h,008h,009h			; 4 tiles, 2 bitplanes, cell 0/9
	defw tiles_prison_b1_309
	defb 084h,008h,00dh			; 4 tiles, 3 bitplanes, cell 0/13
	defw tiles_prison_b1_30d
	defb 0ffh
; 8F88h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b1_050:
	defb 030h,0dfh,030h,0dfh,030h,0dfh,0ffh,000h			; tile 00h
	defb 006h,0fbh,006h,0fbh,006h,0fbh,0ffh,000h
	defb 0ffh,0ffh,000h,0bfh,080h,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,000h,0bfh,080h,0ffh,0ffh,000h
	defb 0feh,0ffh,001h,0fch,001h,0feh,0ffh,000h			; tile 02h
	defb 0feh,0ffh,001h,0fch,001h,0feh,0feh,000h
; 8FB8h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b1_053:
	defb 040h,07fh,03fh,040h,03fh,040h,000h,000h			; tile 00h
	defb 042h,07bh,039h,042h,039h,042h,000h,000h
	defb 010h,0dfh,0cfh,010h,0cfh,010h,000h,000h			; tile 01h
	defb 002h,0fbh,0f9h,002h,0f9h,002h,000h,000h
; 8FD8h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b1_055:
	defb 0ffh,0ffh,080h,03fh,080h,0ffh,000h,000h			; tile 00h
	defb 0ffh,0ffh,080h,03fh,080h,0ffh,000h,000h
	defb 0feh,0ffh,002h,0fch,000h,0feh,000h,000h			; tile 01h
	defb 0feh,0ffh,002h,0fch,000h,0feh,000h,000h
; 8FF8h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b1_057:
	defb 0efh,030h,020h,06fh,0b0h,020h,02fh,0f0h			; tile 00h
	defb 020h,01fh,01fh,01fh,0fdh,0f6h,004h,005h
	defb 0feh,004h,001h,0fah,000h,001h,001h,001h
	defb 0cfh,04fh,010h,0d0h,01fh,000h,0f0h,03fh			; tile 01h
	defb 020h,0f0h,0f0h,0f0h,0f9h,001h,002h,0feh
	defb 007h,004h,0fch,007h,004h,0ffh,0ffh,0ffh
	defb 001h,0feh,000h,07dh,081h,001h,03fh,0c1h			; tile 02h
	defb 001h,01fh,01fh,01fh,0f1h,0feh,000h,005h
	defb 0f9h,001h,003h,0fdh,001h,000h,000h,000h
	defb 07fh,0ffh,000h,080h,03fh,000h,060h,09fh			; tile 03h
	defb 000h,000h,000h,000h,007h,0ffh,000h,0bch
	defb 003h,000h,07eh,081h,000h,000h,000h,000h
; 9058h. 9 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b1_060:
	defb 080h,000h,0ffh,07fh,0c0h,07fh,0d2h,07fh			; tile 00h
	defb 0c0h,06dh,0c0h,07fh,0d0h,07fh,0c0h,06fh
	defb 000h,000h,0ffh,0ffh,000h,0ffh,024h,0ffh			; tile 01h
	defb 000h,0dbh,000h,0ffh,004h,0ffh,000h,0fbh
	defb 0c0h,07fh,0d0h,07fh,0c0h,06fh,0c0h,07fh			; tile 02h
	defb 0d2h,07fh,0c0h,06dh,0c0h,07fh,0c0h,07fh
	defb 000h,0ffh,004h,0ffh,000h,0fbh,000h,0ffh			; tile 03h
	defb 024h,0ffh,000h,0dbh,000h,0ffh,000h,0ffh
	defb 0ffh,000h,0c0h,07fh,0c0h,060h,0d0h,072h			; tile 04h
	defb 0c2h,068h,0c0h,07ch,0d0h,07eh,0c0h,06fh
	defb 0ffh,000h,080h,07fh,080h,040h,080h,052h			; tile 05h
	defb 092h,040h,080h,040h,080h,050h,090h,040h
	defb 0ffh,000h,000h,0ffh,000h,000h,000h,024h			; tile 06h
	defb 024h,000h,000h,000h,000h,004h,004h,000h
	defb 080h,040h,080h,050h,090h,040h,080h,040h			; tile 07h
	defb 080h,052h,092h,040h,080h,040h,080h,040h
	defb 0c0h,07fh,090h,07fh,080h,04fh,080h,04fh			; tile 08h
	defb 092h,057h,090h,041h,080h,041h,080h,040h
; 90E8h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b1_070:
	defb 07fh,0ffh,040h,020h,0bfh,020h,050h,09fh			; tile 00h
	defb 010h,028h,088h,008h,037h,0a7h,024h,03ah
	defb 0a3h,022h,035h,0a1h,021h,036h,0a4h,024h
	defb 0cfh,04fh,050h,030h,0bfh,020h,050h,09fh			; tile 01h
	defb 010h,028h,088h,008h,035h,0a5h,026h,03ah
	defb 0a3h,022h,035h,0a1h,021h,036h,0a4h,024h
	defb 07fh,0ffh,07fh,000h,0bfh,000h,05fh,080h			; tile 02h
	defb 000h,02bh,084h,000h,033h,0a0h,020h,03bh
	defb 0a0h,020h,035h,0a0h,020h,036h,0a4h,024h
	defb 0fch,0fch,001h,002h,0fah,001h,006h,0f4h			; tile 03h
	defb 001h,00ch,008h,001h,0d8h,0dch,001h,038h
	defb 0ach,001h,068h,04ch,001h,048h,06ch,001h
	defb 080h,080h,081h,082h,0fah,081h,0b6h,0c4h			; tile 04h
	defb 081h,0ach,0c8h,081h,098h,0dch,081h,0b8h
	defb 0ach,081h,068h,04ch,001h,048h,06ch,001h
	defb 0fch,0fch,0fdh,0fah,002h,001h,0d6h,094h			; tile 05h
	defb 091h,04ch,088h,001h,0d8h,09ch,081h,0b8h
	defb 0ach,081h,068h,04ch,001h,048h,06ch,001h
; 9178h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b1_301:
	defb 09bh,0e4h,044h,07bh,022h,03dh,012h,01dh			; tile 00h
	defb 012h,01dh,012h,01dh,012h,01dh,027h,038h
	defb 099h,067h,0d2h,02eh,086h,07eh,0cch,03ch			; tile 01h
	defb 0d8h,038h,058h,0b8h,0e8h,018h,0e4h,01ch
; 9198h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b1_303:
	defb 017h,01bh,017h,01bh,00fh,00fh,00bh,00dh			; tile 00h
	defb 00bh,00fh,00fh,009h,007h,007h,000h,000h
	defb 03eh,036h,04ch,07ch,0dch,0ech,0fch,0ech			; tile 01h
	defb 0bch,0bch,09ch,09ch,000h,000h,000h,000h
; 91B8h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b1_305:
	defb 000h,000h,000h,000h,000h,000h,00fh,00fh			; tile 00h
	defb 000h,017h,01bh,00ch,023h,037h,00ch,045h
	defb 07ch,003h,09ch,0ech,003h,0aeh,0dfh,001h
	defb 000h,000h,000h,000h,000h,000h,038h,038h			; tile 01h
	defb 000h,034h,02ch,018h,0e2h,0f6h,018h,031h
	defb 0bfh,0c0h,03dh,03bh,0c0h,065h,07bh,080h
	defb 02eh,031h,000h,02eh,031h,000h,02eh,031h			; tile 02h
	defb 000h,02ch,033h,000h,025h,03bh,000h,025h
	defb 03bh,000h,033h,03fh,000h,01dh,01dh,002h
	defb 074h,08ch,000h,074h,08ch,000h,072h,08eh			; tile 03h
	defb 000h,092h,0eeh,000h,0e6h,0feh,000h,07ah
	defb 07ah,004h,022h,02ah,01ch,026h,036h,018h
; 9218h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b1_309:
	defb 000h,000h,000h,000h,000h,000h,001h,001h			; tile 00h
	defb 003h,002h,006h,005h,006h,005h,00ch,00bh
	defb 000h,000h,000h,000h,000h,000h,0e0h,0e0h			; tile 01h
	defb 0c8h,038h,012h,0eeh,041h,0ffh,0fch,0ffh
	defb 0fch,0e3h,061h,09fh,002h,0ffh,07dh,0feh			; tile 02h
	defb 0fbh,0fch,0f9h,0ffh,03fh,03fh,000h,000h
	defb 0deh,03eh,07eh,09eh,05ch,0bch,090h,070h			; tile 03h
	defb 0b0h,070h,060h,0e0h,0c0h,0c0h,080h,080h
; 9258h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b1_30d:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,050h,03ch,060h,0f9h
	defb 0feh,000h,0d7h,0efh,000h,070h,0ffh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,028h,054h,07ch,0ach
	defb 090h,07ch,0d4h,0c8h,02ch,028h,0f0h,004h
	defb 009h,00fh,000h,076h,07fh,008h,09dh,0deh			; tile 02h
	defb 060h,084h,0b7h,078h,0cfh,0cfh,030h,07fh
	defb 07fh,000h,03eh,03eh,000h,000h,000h,000h
	defb 0deh,0e1h,000h,035h,0cbh,000h,0a1h,05fh			; tile 03h
	defb 000h,09eh,07fh,000h,035h,0f6h,008h,0f8h
	defb 0e3h,01ch,0ffh,0ffh,000h,07fh,07fh,000h
; 92B8h. Color-set table of the portrait tile lists, 15 words. face_load passes it to draw_60.
color_sets_faces:
	defw tile_colors_faces_00, tile_colors_faces_01, tile_colors_faces_02, tile_colors_faces_03
	defw tile_colors_faces_04, tile_colors_faces_05, tile_colors_faces_06, tile_colors_faces_07
	defw tile_colors_faces_08, tile_colors_faces_09, tile_colors_faces_0a, tile_colors_faces_0b
	defw tile_colors_faces_0c, tile_colors_faces_0d, tile_colors_faces_0e
; 92D6h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_00:
	defb 002h,034h,078h,0bch
; 92DAh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_01:
	defb 002h,037h,08ch,0deh
; 92DEh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_02:
	defb 002h,034h,0bch,0deh
; 92E2h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_03:
	defb 002h,034h,07bh,0ceh
; 92E6h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_04:
	defb 002h,03ch
; 92E8h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_05:
	defb 024h,0bch
; 92EAh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_06:
	defb 047h,028h
; 92ECh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_07:
	defb 003h,047h,0bch,0deh
; 92F0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_08:
	defb 003h,0bch,024h,078h
; 92F4h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_09:
	defb 023h,0bch
; 92F6h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_0a:
	defb 047h,08bh
; 92F8h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_0b:
	defb 002h,034h,0abh,0cdh
; 92FCh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_0c:
	defb 004h,08dh
; 92FEh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_0d:
	defb 004h,078h
; 9300h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_faces_0e:
	defb 007h,08dh
; 9302h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Miller.
tile_list_face_miller:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 0a2h,000h,0c1h			; 34 tiles, 3 bitplanes, cell 6/1
	defw tiles_face_miller_c1
	defb 0ffh
; 930Dh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of SNAKE.
tile_list_face_snake:
	defb 001h,000h,080h			; 1 tile, 1 bitplane, cell 4/0
	defw tiles_face_miller_c0
	defb 087h,001h,081h			; 7 tiles, 3 bitplanes, cell 4/1
	defw tiles_face_snake_81
	defb 084h,002h,088h			; 4 tiles, 3 bitplanes, cell 4/8
	defw tiles_face_snake_88
	defb 09ah,000h,08ch			; 26 tiles, 3 bitplanes, cell 4/12
	defw tiles_face_snake_8c
	defb 0ffh
; 9322h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Campbell.
tile_list_face_campbell:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 085h,003h,0c1h			; 5 tiles, 3 bitplanes, cell 6/1
	defw tiles_face_campbell_c1
	defb 09ch,000h,0c6h			; 28 tiles, 3 bitplanes, cell 6/6
	defw tiles_face_campbell_c6
	defb 0ffh
; 9332h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Marv.
tile_list_face_marv:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 001h,006h,0c1h			; 1 tile, 1 bitplane, cell 6/1
	defw tiles_face_marv_c1
	defb 001h,007h,0c2h			; 1 tile, 1 bitplane, cell 6/2
	defw tiles_face_marv_c2
	defb 041h,006h,0c3h			; 1 tile, 2 bitplanes, cell 6/3
	defw tiles_face_marv_c3
	defb 09dh,000h,0c4h			; 29 tiles, 3 bitplanes, cell 6/4
	defw tiles_face_marv_c4
	defb 0ffh
; 934Ch. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Holly.
tile_list_face_holly:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 042h,00ah,0c1h			; 2 tiles, 2 bitplanes, cell 6/1
	defw tiles_face_holly_c1
	defb 084h,003h,0c3h			; 4 tiles, 3 bitplanes, cell 6/3
	defw tiles_face_holly_c3
	defb 082h,007h,0c7h			; 2 tiles, 3 bitplanes, cell 6/7
	defw tiles_face_holly_c7
	defb 098h,000h,0c9h			; 24 tiles, 3 bitplanes, cell 6/9
	defw tiles_face_holly_c9
	defb 0ffh
; 9366h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Kessler.
tile_list_face_kessler:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 042h,008h,0c1h			; 2 tiles, 2 bitplanes, cell 6/1
	defw tiles_face_kessler_c1
	defb 09fh,008h,0c3h			; 31 tiles, 3 bitplanes, cell 6/3
	defw tiles_face_kessler_c3
	defb 0ffh
; 9376h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Norden.
tile_list_face_norden:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 041h,004h,0c1h			; 1 tile, 2 bitplanes, cell 6/1
	defw tiles_face_norden_c1
	defb 041h,005h,0c2h			; 1 tile, 2 bitplanes, cell 6/2
	defw tiles_face_norden_c2
	defb 044h,009h,0c3h			; 4 tiles, 2 bitplanes, cell 6/3
	defw tiles_face_norden_c3
	defb 098h,000h,0c7h			; 24 tiles, 3 bitplanes, cell 6/7
	defw tiles_face_norden_c7
	defb 0ffh
; 9390h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Dr. Pettrovich.
tile_list_face_pettrovich:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 0a1h,000h,0c1h			; 33 tiles, 3 bitplanes, cell 6/1
	defw tiles_face_pettrovich_c1
	defb 0ffh
; 939Bh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Natasha.
tile_list_face_natasha:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 0afh,000h,0c1h			; 47 tiles, 3 bitplanes, cell 6/1
	defw tiles_face_natasha_c1
	defb 0ffh
; 93A6h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Natasha for face 0Bh: she holds the radio in scene 3, and the cast at the end shows this one.
tile_list_face_natasha_0b:
	defb 001h,000h,080h			; 1 tile, 1 bitplane, cell 4/0
	defw tiles_face_miller_c0
	defb 0a6h,000h,081h			; 38 tiles, 3 bitplanes, cell 4/1
	defw tiles_face_natasha_c1
	defb 0ffh
; 93B1h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Grey Fox.
tile_list_face_grey_fox:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 043h,004h,0c1h			; 3 tiles, 2 bitplanes, cell 6/1
	defw tiles_face_grey_fox_c1
	defb 083h,00bh,0c4h			; 3 tiles, 3 bitplanes, cell 6/4
	defw tiles_face_grey_fox_c4
	defb 082h,002h,0c7h			; 2 tiles, 3 bitplanes, cell 6/7
	defw tiles_face_grey_fox_c7
	defb 099h,000h,0c9h			; 25 tiles, 3 bitplanes, cell 6/9
	defw tiles_face_grey_fox_c9
	defb 0ffh
; 93CBh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. The portrait tiles of Big Boss.
tile_list_face_big_boss:
	defb 001h,000h,0c0h			; 1 tile, 1 bitplane, cell 6/0
	defw tiles_face_miller_c0
	defb 041h,00ch,0c1h			; 1 tile, 2 bitplanes, cell 6/1
	defw tiles_face_big_boss_c1
	defb 041h,00dh,0c2h			; 1 tile, 2 bitplanes, cell 6/2
	defw tiles_face_big_boss_c2
	defb 041h,00eh,0c3h			; 1 tile, 2 bitplanes, cell 6/3
	defw tiles_face_big_boss_c3
	defb 09ah,000h,0c4h			; 26 tiles, 3 bitplanes, cell 6/4
	defw tiles_face_big_boss_c4
	defb 0ffh
; 93E5h. One tile list per portrait, in the order of portrait_ids. face_load draws the one A selects to VRAM page 3.
face_tile_lists:
	defw tile_list_face_snake			; SNAKE
	defw tile_list_face_campbell			; Campbell
	defw tile_list_face_miller			; Miller
	defw tile_list_face_norden			; Norden
	defw tile_list_face_holly			; Holly
	defw tile_list_face_kessler			; Kessler
	defw tile_list_face_pettrovich			; Dr. Pettrovich
	defw tile_list_face_marv			; Marv
	defw tile_list_face_grey_fox			; Grey Fox
	defw tile_list_face_natasha			; Natasha
	defw tile_list_face_big_boss			; Big Boss
	defw tile_list_face_natasha_0b			; Natasha, face 0Bh
; 93FDh. One 6 by 4 cell grid per portrait, in the same order. face_put draws it.
face_grids:
	defw face_grid_snake			; SNAKE
	defw face_grid_campbell			; Campbell
	defw face_grid_miller			; Miller
	defw face_grid_norden			; Norden
	defw face_grid_holly			; Holly
	defw face_grid_kessler			; Kessler
	defw face_grid_pettrovich			; Dr. Pettrovich
	defw face_grid_marv			; Marv
	defw face_grid_grey_fox			; Grey Fox
	defw face_grid_natasha			; Natasha
	defw face_grid_big_boss			; Big Boss
	defw face_grid_natasha_0b			; Natasha, face 0Bh
; 9415h. SNAKE, 6 rows of 4 tiles.
face_grid_snake:
	defb 081h,082h,083h,084h
	defb 088h,089h,08ah,08bh
	defb 08ch,08dh,08eh,08fh
	defb 090h,091h,092h,093h
	defb 094h,095h,096h,087h
	defb 085h,097h,098h,086h
; 942Dh. Dr. Pettrovich, 6 rows of 4 tiles.
face_grid_pettrovich:
	defb 0c3h,0c4h,0c5h,0c6h
	defb 0c7h,0c8h,0c9h,0cah
	defb 0cbh,0cch,0cdh,0ceh
	defb 0cfh,0d0h,0d1h,0d2h
	defb 0d3h,0d4h,0d5h,0d6h
	defb 0c1h,0d7h,0d8h,0c2h
; 9445h. Campbell, 6 rows of 4 tiles.
face_grid_campbell:
	defb 0c1h,0c2h,0c3h,0c4h
	defb 0c5h,0c6h,0c7h,0c8h
	defb 0c9h,0cah,0cbh,0cch
	defb 0cdh,0ceh,0cfh,0d0h
	defb 0d1h,0d2h,0d3h,0d4h
	defb 0c0h,0d5h,0d6h,0d7h
; 945Dh. Norden, 6 rows of 4 tiles.
face_grid_norden:
	defb 0c1h,0c2h,0c3h,0c7h
	defb 0c8h,0c9h,0cah,0cbh
	defb 0cch,0cdh,0ceh,0c4h
	defb 0cfh,0d0h,0d1h,0c5h
	defb 0d2h,0d3h,0d4h,0c6h
	defb 000h,0d5h,0d6h,0d7h
; 9475h. Marv, 6 rows of 4 tiles.
face_grid_marv:
	defb 0c4h,0c5h,0c1h,0c6h
	defb 0c7h,0c8h,0c3h,0c9h
	defb 0cah,0cbh,0cch,0cdh
	defb 0ceh,0cfh,0d0h,0d1h
	defb 0c2h,0d2h,0d3h,0d4h
	defb 0d5h,0d6h,0d7h,0d8h
; 948Dh. Holly, 6 rows of 4 tiles.
face_grid_holly:
	defb 0c3h,0c7h,0c4h,0c9h
	defb 0c5h,0c8h,0c6h,0cah
	defb 0cbh,0cch,0cdh,0ceh
	defb 0c1h,0c2h,0cfh,0d0h
	defb 0d1h,0d2h,0d3h,0d4h
	defb 0d5h,0d6h,0d7h,0d8h
; 94A5h. Kessler, 6 rows of 4 tiles.
face_grid_kessler:
	defb 0c1h,0c3h,0c4h,0c5h
	defb 0c6h,0c7h,0c8h,0c9h
	defb 0cah,0cbh,0cch,0cdh
	defb 0ceh,0cfh,0d0h,0d1h
	defb 0d2h,0d3h,0d4h,0d5h
	defb 0c2h,0d6h,0d7h,0d8h
; 94BDh. Miller, 6 rows of 4 tiles.
face_grid_miller:
	defb 0c1h,0c2h,0c3h,0c4h
	defb 0c5h,0c6h,0c7h,0c8h
	defb 0c9h,0cah,0cbh,0cch
	defb 0cdh,0ceh,0cfh,0d0h
	defb 0d1h,0d2h,0d3h,0d4h
	defb 0d5h,0d6h,0d7h,0d8h
; 94D5h. Natasha, 6 rows of 4 tiles.
face_grid_natasha:
	defb 0c1h,0c2h,0c3h,0c4h
	defb 0c5h,0c6h,0c7h,0c8h
	defb 0c9h,0cah,0cbh,0cch
	defb 0cdh,0ceh,0cfh,0d0h
	defb 0d1h,0d2h,0d3h,0d4h
	defb 0d5h,0d6h,0d7h,0d8h
; 94EDh. Natasha, face 0Bh, 6 rows of 4 tiles.
face_grid_natasha_0b:
	defb 081h,082h,083h,084h
	defb 085h,086h,087h,088h
	defb 089h,08ah,08bh,08ch
	defb 08dh,08eh,08fh,090h
	defb 091h,092h,093h,094h
	defb 095h,096h,097h,098h
; 9505h. Grey Fox, 6 rows of 4 tiles.
face_grid_grey_fox:
	defb 0c4h,0c5h,0c6h,0c9h
	defb 0cah,0cbh,0cch,0cdh
	defb 0ceh,0cfh,0d0h,0d1h
	defb 0d2h,0d3h,0d4h,0d5h
	defb 0d6h,0d7h,0c1h,0c2h
	defb 0c7h,0d8h,0c3h,0c8h
; 951Dh. Big Boss, 6 rows of 4 tiles.
face_grid_big_boss:
	defb 0c4h,0c5h,0c6h,0c7h
	defb 0c8h,0c9h,0cah,0cbh
	defb 0cch,0cdh,0ceh,0cfh
	defb 0d0h,0d1h,0d2h,0d3h
	defb 0d4h,0d5h,0d6h,0d7h
	defb 0c1h,0d8h,0c2h,0c3h
; 9535h. Mouths, one record per portrait. portrait_mouth picks the frame: 0 closed, 1 open, and 2 and 3 are Snake with a cigarette.
mouth_recs:
	defw mouth_at_snake			; SNAKE
	defw mouth_at_campbell			; Campbell
	defw mouth_at_miller			; Miller
	defw mouth_at_norden			; Norden
	defw mouth_at_holly			; Holly
	defw mouth_at_kessler			; Kessler
	defw mouth_at_pettrovich			; Dr. Pettrovich
	defw mouth_at_marv			; Marv
	defw mouth_at_grey_fox			; Grey Fox
	defw mouth_at_natasha			; Natasha
	defw mouth_at_big_boss			; Big Boss
	defw mouth_at_natasha_0b			; Natasha, face 0Bh
; 954Dh. SNAKE. Offsets Y and X, rows, columns, and the frame list.
mouth_at_snake:
	defb 020h,008h,002h,002h
	defw mouth_frames_snake
; 9553h. Campbell. Offsets Y and X, rows, columns, and the frame list.
mouth_at_campbell:
	defb 020h,008h,001h,002h
	defw mouth_frames_campbell
; 9559h. Miller. Offsets Y and X, rows, columns, and the frame list.
mouth_at_miller:
	defb 020h,008h,002h,002h
	defw mouth_frames_miller
; 955Fh. Norden. Offsets Y and X, rows, columns, and the frame list.
mouth_at_norden:
	defb 020h,008h,001h,002h
	defw mouth_frames_norden
; 9565h. Holly. Offsets Y and X, rows, columns, and the frame list.
mouth_at_holly:
	defb 020h,010h,002h,001h
	defw mouth_frames_holly
; 956Bh. Kessler. Offsets Y and X, rows, columns, and the frame list.
mouth_at_kessler:
	defb 020h,008h,002h,002h
	defw mouth_frames_kessler
; 9571h. Dr. Pettrovich. Offsets Y and X, rows, columns, and the frame list.
mouth_at_pettrovich:
	defb 020h,008h,001h,002h
	defw mouth_frames_pettrovich
; 9577h. Marv. Offsets Y and X, rows, columns, and the frame list.
mouth_at_marv:
	defb 020h,008h,002h,002h
	defw mouth_frames_marv
; 957Dh. Grey Fox. Offsets Y and X, rows, columns, and the frame list.
mouth_at_grey_fox:
	defb 020h,000h,001h,002h
	defw mouth_frames_grey_fox
; 9583h. Natasha. Offsets Y and X, rows, columns, and the frame list.
mouth_at_natasha:
	defb 020h,008h,001h,002h
	defw mouth_frames_natasha
; 9589h. Big Boss. Offsets Y and X, rows, columns, and the frame list.
mouth_at_big_boss:
	defb 020h,008h,001h,002h
	defw mouth_frames_big_boss
; 958Fh. Natasha, face 0Bh. Offsets Y and X, rows, columns, and the frame list.
mouth_at_natasha_0b:
	defb 020h,008h,001h,002h
	defw mouth_frames_natasha_0b
; 9595h. SNAKE. 4 frames.
mouth_frames_snake:
	defw mouth_snake_0, mouth_snake_1, mouth_snake_2, mouth_snake_3
; 959Dh. Campbell. 2 frames.
mouth_frames_campbell:
	defw mouth_campbell_0, mouth_campbell_1
; 95A1h. Miller. 2 frames.
mouth_frames_miller:
	defw mouth_miller_0, mouth_miller_1
; 95A5h. Norden. 2 frames.
mouth_frames_norden:
	defw mouth_norden_0, mouth_norden_1
; 95A9h. Holly. 2 frames.
mouth_frames_holly:
	defw mouth_holly_0, mouth_holly_1
; 95ADh. Kessler. 2 frames.
mouth_frames_kessler:
	defw mouth_kessler_0, mouth_kessler_1
; 95B1h. Dr. Pettrovich. 2 frames.
mouth_frames_pettrovich:
	defw mouth_pettrovich_0, mouth_pettrovich_1
; 95B5h. Marv. 2 frames.
mouth_frames_marv:
	defw mouth_marv_0, mouth_marv_1
; 95B9h. Natasha. 2 frames.
mouth_frames_natasha:
	defw mouth_natasha_0, mouth_natasha_1
; 95BDh. Natasha, face 0Bh. 2 frames.
mouth_frames_natasha_0b:
	defw mouth_natasha_0b_0, mouth_natasha_0b_1
; 95C1h. Grey Fox. 2 frames.
mouth_frames_grey_fox:
	defw mouth_grey_fox_0, mouth_grey_fox_1
; 95C5h. Big Boss. 2 frames.
mouth_frames_big_boss:
	defw mouth_big_boss_0, mouth_big_boss_1
mouth_snake_0:
	defb 095h,096h
	defb 097h,098h
mouth_snake_1:
	defb 09eh,09fh
	defb 097h,098h
mouth_snake_2:
	defb 0a0h,0a1h
	defb 097h,0a2h
mouth_snake_3:
	defb 0a3h,0a4h
	defb 097h,0a5h
mouth_campbell_0:
	defb 0d2h,0d3h
mouth_campbell_1:
	defb 0e0h,0e1h
mouth_miller_0:
	defb 0d2h,0d3h
	defb 0d6h,0d7h
mouth_miller_1:
	defb 0dfh,0e0h
	defb 0e1h,0e2h
mouth_norden_0:
	defb 0d3h,0d4h
mouth_norden_1:
	defb 0ddh,0deh
mouth_holly_0:
	defb 0d3h
	defb 0d7h
mouth_holly_1:
	defb 0dfh
	defb 0e0h
mouth_kessler_0:
	defb 0d3h,0d4h
	defb 0d6h,0d7h
mouth_kessler_1:
	defb 0deh,0dfh
	defb 0e0h,0e1h
mouth_pettrovich_0:
	defb 0d4h,0d5h
mouth_pettrovich_1:
	defb 0e0h,0e1h
mouth_marv_0:
	defb 0d2h,0d3h
	defb 0d6h,0d7h
mouth_marv_1:
	defb 0deh,0dfh
	defb 0e0h,0d7h
mouth_natasha_0:
	defb 0d2h,0d3h
mouth_natasha_1:
	defb 0e5h,0e6h
mouth_natasha_0b_0:
	defb 092h,093h
mouth_natasha_0b_1:
	defb 0a5h,0a6h
mouth_grey_fox_0:
	defb 0d6h,0d7h
mouth_grey_fox_1:
	defb 0e0h,0e1h
mouth_big_boss_0:
	defb 0d5h,0d6h
mouth_big_boss_1:
	defb 0dch,0ddh
; 9611h. Eyes, one record per portrait. portrait_eyes picks the frame with eye_frame_far.
eye_recs:
	defw eyes_at_snake			; SNAKE
	defw eyes_at_campbell			; Campbell
	defw eyes_at_miller			; Miller
	defw eyes_at_norden			; Norden
	defw eyes_at_holly			; Holly
	defw eyes_at_kessler			; Kessler
	defw eyes_at_pettrovich			; Dr. Pettrovich
	defw eyes_at_marv			; Marv
	defw eyes_at_grey_fox			; Grey Fox
	defw eyes_at_natasha			; Natasha
	defw eyes_at_big_boss			; Big Boss
	defw eyes_at_natasha_0b			; Natasha, face 0Bh
; 9629h. SNAKE. Offsets Y and X, rows, columns, and the frame list.
eyes_at_snake:
	defb 010h,000h,001h,003h
	defw eyes_frames_snake
; 962Fh. Campbell. Offsets Y and X, rows, columns, and the frame list.
eyes_at_campbell:
	defb 008h,000h,002h,003h
	defw eyes_frames_campbell
; 9635h. Miller. Offsets Y and X, rows, columns, and the frame list.
eyes_at_miller:
	defb 010h,000h,001h,003h
	defw eyes_frames_miller
; 963Bh. Norden. Offsets Y and X, rows, columns, and the frame list.
eyes_at_norden:
	defb 010h,000h,001h,003h
	defw eyes_frames_norden
; 9641h. Holly. Offsets Y and X, rows, columns, and the frame list.
eyes_at_holly:
	defb 010h,008h,001h,003h
	defw eyes_frames_holly
; 9647h. Kessler. Offsets Y and X, rows, columns, and the frame list.
eyes_at_kessler:
	defb 010h,000h,001h,003h
	defw eyes_frames_kessler
; 964Dh. Dr. Pettrovich. Offsets Y and X, rows, columns, and the frame list.
eyes_at_pettrovich:
	defb 010h,000h,001h,004h
	defw eyes_frames_pettrovich
; 9653h. Marv. Offsets Y and X, rows, columns, and the frame list.
eyes_at_marv:
	defb 010h,000h,002h,003h
	defw eyes_frames_marv
; 9659h. Grey Fox. Offsets Y and X, rows, columns, and the frame list.
eyes_at_grey_fox:
	defb 008h,000h,002h,003h
	defw eyes_frames_grey_fox
; 965Fh. Natasha. Offsets Y and X, rows, columns, and the frame list.
eyes_at_natasha:
	defb 008h,000h,002h,003h
	defw eyes_frames_natasha
; 9665h. Big Boss. Offsets Y and X, rows, columns, and the frame list.
eyes_at_big_boss:
	defb 008h,010h,002h,001h
	defw eyes_frames_big_boss
; 966Bh. Natasha, face 0Bh. Offsets Y and X, rows, columns, and the frame list.
eyes_at_natasha_0b:
	defb 008h,000h,002h,003h
	defw eyes_frames_natasha_0b
; 9671h. SNAKE. 3 frames.
eyes_frames_snake:
	defw eyes_snake_0, eyes_snake_1, eyes_snake_2
; 9677h. Campbell. 3 frames.
eyes_frames_campbell:
	defw eyes_campbell_0, eyes_campbell_1, eyes_campbell_2
; 967Dh. Miller. 3 frames.
eyes_frames_miller:
	defw eyes_miller_0, eyes_miller_1, eyes_miller_2
; 9683h. Norden. 3 frames.
eyes_frames_norden:
	defw eyes_norden_0, eyes_norden_1, eyes_norden_2
; 9689h. Holly. 3 frames.
eyes_frames_holly:
	defw eyes_holly_0, eyes_holly_1, eyes_holly_2
; 968Fh. Kessler. 3 frames.
eyes_frames_kessler:
	defw eyes_kessler_0, eyes_kessler_1, eyes_kessler_2
; 9695h. Dr. Pettrovich. 3 frames.
eyes_frames_pettrovich:
	defw eyes_pettrovich_0, eyes_pettrovich_1, eyes_pettrovich_2
; 969Bh. Marv. 3 frames.
eyes_frames_marv:
	defw eyes_marv_0, eyes_marv_1, eyes_marv_2
; 96A1h. Natasha. 5 frames.
eyes_frames_natasha:
	defw eyes_natasha_0, eyes_natasha_1, eyes_natasha_2, eyes_natasha_3
	defw eyes_natasha_4
; 96ABh. Natasha, face 0Bh. 3 frames.
eyes_frames_natasha_0b:
	defw eyes_natasha_0b_0, eyes_natasha_0b_1, eyes_natasha_0b_2
; 96B1h. Grey Fox. 3 frames.
eyes_frames_grey_fox:
	defw eyes_grey_fox_0, eyes_grey_fox_1, eyes_grey_fox_2
; 96B7h. Big Boss. 3 frames.
eyes_frames_big_boss:
	defw eyes_big_boss_0, eyes_big_boss_1, eyes_big_boss_2
eyes_snake_0:
	defb 08ch,08dh,08eh
eyes_snake_1:
	defb 099h,09ah,09bh
eyes_snake_2:
	defb 09ch,09ah,09dh
eyes_campbell_0:
	defb 0c5h,0c6h,0c7h
	defb 0c9h,0cah,0cbh
eyes_campbell_1:
	defb 0c5h,0c6h,0d8h
	defb 0d9h,0dah,0dbh
eyes_campbell_2:
	defb 0c5h,0c6h,0dch
	defb 0ddh,0deh,0dfh
eyes_miller_0:
	defb 0c9h,0cah,0cbh
eyes_miller_1:
	defb 0d9h,0dah,0dbh
eyes_miller_2:
	defb 0dch,0ddh,0deh
eyes_norden_0:
	defb 0cch,0cdh,0ceh
eyes_norden_1:
	defb 0d8h,0cdh,0d9h
eyes_norden_2:
	defb 0dah,0dbh,0dch
eyes_holly_0:
	defb 0cch,0cdh,0ceh
eyes_holly_1:
	defb 0d9h,0dah,0dbh
eyes_holly_2:
	defb 0dch,0ddh,0deh
eyes_kessler_0:
	defb 0cah,0cbh,0cch
eyes_kessler_1:
	defb 0d9h,0dah,0dbh
eyes_kessler_2:
	defb 0cah,0dch,0ddh
eyes_pettrovich_0:
	defb 0cbh,0cch,0cdh,0ceh
eyes_pettrovich_1:
	defb 0d9h,0dah,0dbh,0dch
eyes_pettrovich_2:
	defb 0cbh,0ddh,0deh,0dfh
eyes_marv_0:
	defb 0cah,0cbh,0cch
	defb 0ceh,0cfh,0d0h
eyes_marv_1:
	defb 0d9h,0cbh,0dah
	defb 0ceh,0cfh,0dbh
eyes_marv_2:
	defb 0dch,0cbh,0ddh
	defb 0ceh,0cfh,0d0h
eyes_natasha_0:
	defb 0c5h,0c6h,0c7h
	defb 0c9h,0cah,0cbh
eyes_natasha_1:
	defb 0d9h,0dah,0dbh
	defb 0dch,0ddh,0deh
eyes_natasha_2:
	defb 0dfh,0e0h,0e1h
	defb 0e2h,0e3h,0e4h
eyes_natasha_3:
	defb 0e7h,0c6h,0e9h
	defb 0e8h,0e3h,0eah
eyes_natasha_4:
	defb 0c5h,0ebh,0ech
	defb 0edh,0eeh,0efh
eyes_natasha_0b_0:
	defb 085h,086h,087h
	defb 089h,08ah,08bh
eyes_natasha_0b_1:
	defb 099h,09ah,09bh
	defb 09ch,09dh,09eh
eyes_natasha_0b_2:
	defb 09fh,0a0h,0a1h
	defb 0a2h,0a3h,0a4h
eyes_grey_fox_0:
	defb 0cah,0cbh,0cch
	defb 0ceh,0cfh,0d0h
eyes_grey_fox_1:
	defb 0d9h,0cbh,0dah
	defb 0dbh,0dch,0ddh
eyes_grey_fox_2:
	defb 0cah,0cbh,0deh
	defb 0dfh,0cfh,0d0h
eyes_big_boss_0:
	defb 0cah
	defb 0ceh
eyes_big_boss_1:
	defb 0d9h
	defb 0dah
eyes_big_boss_2:
	defb 0dbh
	defb 0ceh
; 9762h. 7 tiles of 3 bitplanes, 24 bytes each. The run goes on through the next label. draw_list expands them with expand_3bpp.
tiles_face_snake_81:
	defb 041h,006h,040h,060h,087h,060h,030h,041h			; tile 00h
	defb 030h,000h,000h,000h,083h,007h,083h,087h
	defb 00fh,087h,00fh,09fh,00fh,01fh,03fh,01fh
	defb 08ch,062h,08ch,0e0h,006h,060h,011h,0e2h			; tile 01h
	defb 011h,000h,009h,000h,0ffh,0ffh,0ffh,0ech
	defb 0ffh,0ffh,0c8h,0ffh,0ffh,0fah,0ffh,0fdh
	defb 000h,061h,000h,020h,040h,020h,080h,040h			; tile 02h
	defb 080h,004h,008h,004h,0fch,0feh,0fch,0d6h
	defb 0ffh,0feh,07eh,0feh,0feh,02eh,0feh,0feh
; 97AAh. Tiles 3 to 6 of the run above. Eight zero bytes lead it, and every portrait list also takes them as its blank 1-bitplane tile.
tiles_face_miller_c0:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,002h,000h,002h,004h,00bh,004h,002h
	defb 07ch,002h,008h,094h,008h,080h,087h,080h
	defb 008h,008h,004h,020h,022h,021h,014h,035h			; tile 01h
	defb 034h,019h,078h,078h,0a9h,0e8h,0e8h,059h
	defb 0d8h,0d9h,058h,0d9h,0d8h,058h,0d8h,0d8h
	defb 0d1h,02dh,0d1h,021h,0ddh,021h,081h,07dh			; tile 02h
	defb 081h,001h,0fdh,001h,001h,0fdh,001h,001h
	defb 0f9h,001h,003h,0fbh,003h,006h,0f7h,007h
	defb 0fch,002h,0ech,0fch,002h,0cch,0fch,002h			; tile 03h
	defb 0d4h,0f8h,004h,098h,0f0h,00ch,0b0h,0e0h
	defb 018h,0e0h,0e4h,018h,0e4h,0e9h,015h,029h
; 980Ah. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_snake_88:
	defb 01fh,05fh,01fh,03ch,03fh,03fh,037h,038h			; tile 00h
	defb 03ch,033h,0a1h,03ch,078h,0c0h,077h,098h
	defb 040h,0b7h,0ach,044h,09bh,09ch,06bh,084h
	defb 000h,0ffh,0ffh,0fdh,00dh,082h,0f6h,016h			; tile 01h
	defb 009h,0c3h,000h,03dh,09dh,080h,07ah,0d6h
	defb 018h,025h,068h,00fh,0b0h,072h,085h,06ah
	defb 0a7h,07fh,07fh,06bh,017h,08bh,0f8h,007h			; tile 02h
	defb 0c8h,0c7h,000h,03bh,080h,000h,07fh,0feh
	defb 0dch,001h,02fh,090h,02eh,005h,00ah,005h
	defb 006h,018h,004h,080h,080h,080h,040h,0c1h			; tile 03h
	defb 040h,001h,0c6h,001h,082h,045h,080h,060h
	defb 002h,0e0h,060h,001h,0a0h,0b0h,023h,040h
; 986Ah. 26 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_snake_8c:
	defb 0b0h,0e8h,0a0h,0a0h,0d4h,080h,048h,068h			; tile 00h
	defb 048h,052h,074h,052h,000h,07ah,004h,017h
	defb 07bh,013h,084h,0ffh,084h,0a3h,0ffh,0a3h
	defb 018h,07eh,018h,008h,035h,000h,004h,058h			; tile 01h
	defb 008h,01ch,01ch,014h,007h,0bfh,01dh,03fh
	defb 0ebh,022h,076h,0e5h,02dh,0fbh,0ach,024h
	defb 000h,083h,000h,020h,021h,020h,010h,045h			; tile 02h
	defb 030h,031h,06fh,02bh,007h,039h,000h,0afh
	defb 073h,010h,04eh,0cfh,0b1h,054h,0dfh,0abh
	defb 0d0h,0b1h,0a0h,060h,0f8h,078h,058h,0e0h			; tile 03h
	defb 060h,090h,0e9h,0e8h,0d9h,0e1h,021h,099h
	defb 0e1h,061h,010h,0eah,0e8h,0fch,006h,004h
	defb 01ch,0e7h,003h,038h,0cfh,007h,0b8h,0e7h			; tile 04h
	defb 0a7h,09ch,073h,013h,08ch,0fbh,08bh,046h
	defb 07dh,045h,002h,0bdh,001h,023h,0beh,0a2h
	defb 057h,0a1h,089h,0b2h,065h,02dh,0dah,06dh			; tile 05h
	defb 045h,0dch,07bh,058h,044h,08ch,084h,081h
	defb 066h,000h,0c2h,043h,043h,0c3h,0e6h,0c2h
	defb 0f9h,03eh,006h,069h,0deh,056h,0b5h,06eh			; tile 06h
	defb 02ah,0dbh,0e4h,084h,069h,0f6h,006h,03dh
	defb 0fah,0cah,084h,07bh,07bh,0e3h,01eh,01eh
	defb 0fch,036h,034h,0fch,076h,074h,0f4h,07bh			; tile 07h
	defb 078h,0fdh,0fbh,0f9h,0fdh,0fbh,0f9h,0fch
	defb 0ffh,0fch,0fch,0ffh,0fch,0fch,0feh,0fch
	defb 0a3h,0feh,0a2h,0d1h,07eh,050h,061h,03eh			; tile 08h
	defb 020h,029h,01fh,009h,098h,01fh,098h,048h
	defb 00fh,048h,020h,00fh,020h,011h,002h,011h
	defb 0e7h,0fdh,0e1h,0f0h,0ffh,0f0h,0c0h,060h			; tile 09h
	defb 040h,087h,04fh,007h,08fh,035h,000h,098h
	defb 07ch,018h,080h,0f0h,080h,020h,01ch,020h
	defb 0b9h,0c6h,0c6h,01dh,0e2h,002h,00dh,04ah			; tile 0Ah
	defb 00ah,07fh,0b9h,0b9h,06fh,09dh,09dh,06fh
	defb 0f5h,075h,01fh,037h,017h,03fh,077h,037h
	defb 053h,00ch,0cch,029h,017h,026h,01eh,0f9h			; tile 0Bh
	defb 019h,04fh,0fch,04ch,027h,0ffh,027h,080h
	defb 0ffh,080h,093h,0ffh,093h,008h,0ffh,008h
	defb 02fh,0fbh,0dbh,0afh,0b7h,057h,0deh,0e7h			; tile 0Ch
	defb 026h,0f1h,03fh,031h,0c4h,0ffh,0c4h,018h
	defb 0ffh,018h,0e0h,0ffh,0e0h,000h,0ffh,000h
	defb 0b0h,0e8h,0a0h,0a0h,0d4h,080h,048h,068h			; tile 0Dh
	defb 048h,053h,072h,052h,000h,077h,000h,010h
	defb 078h,010h,084h,0ffh,084h,0a3h,0ffh,0a3h
	defb 018h,07eh,018h,008h,035h,000h,004h,058h			; tile 0Eh
	defb 008h,01ch,09ch,014h,007h,03fh,01dh,03fh
	defb 0ebh,022h,076h,0e5h,02dh,0fbh,0ach,024h
	defb 000h,083h,000h,018h,03dh,018h,030h,02dh			; tile 0Fh
	defb 020h,001h,003h,003h,007h,019h,000h,0afh
	defb 073h,010h,04eh,0cfh,0b1h,054h,0dfh,0abh
	defb 0b0h,0e8h,0a0h,0a0h,0d4h,080h,048h,068h			; tile 10h
	defb 048h,051h,071h,050h,001h,07bh,001h,017h
	defb 07bh,013h,084h,0ffh,084h,0a3h,0ffh,0a3h
	defb 000h,083h,000h,010h,009h,010h,000h,055h			; tile 11h
	defb 008h,031h,06fh,02bh,007h,039h,000h,0afh
	defb 073h,010h,04eh,0cfh,0b1h,054h,0dfh,0abh
	defb 0e7h,0fdh,0e1h,0f0h,0ffh,0f0h,0c4h,060h			; tile 12h
	defb 047h,080h,050h,000h,08fh,037h,007h,08fh
	defb 077h,002h,080h,0ech,080h,020h,010h,020h
	defb 0b9h,0c6h,0c6h,01dh,0e2h,002h,08dh,00ah			; tile 13h
	defb 08ah,03fh,079h,039h,0efh,09dh,09dh,06fh
	defb 095h,095h,01fh,0f7h,017h,03fh,037h,037h
	defb 0e7h,0fdh,0e1h,0f0h,0ffh,0f0h,0c1h,061h			; tile 14h
	defb 041h,087h,04fh,007h,08fh,035h,000h,098h
	defb 07ch,018h,080h,0f0h,080h,020h,01ch,020h
	defb 0b9h,0c6h,0c6h,01dh,0e2h,002h,08dh,08ah			; tile 15h
	defb 0cah,09fh,019h,0f9h,04fh,08dh,0fdh,067h
	defb 0c5h,07dh,013h,023h,01fh,039h,071h,03fh
	defb 02dh,0f8h,09fh,08eh,0f4h,016h,09eh,0e7h			; tile 16h
	defb 046h,0d1h,03fh,011h,0c4h,0ffh,0c4h,018h
	defb 0ffh,018h,0e0h,0ffh,0e0h,000h,0ffh,000h
	defb 0e7h,0fdh,0e1h,0f0h,0ffh,0f0h,0c0h,061h			; tile 17h
	defb 040h,080h,04fh,000h,08dh,037h,002h,09fh
	defb 07fh,01fh,080h,0f4h,080h,020h,018h,020h
	defb 0b9h,0c6h,0c6h,01dh,0e2h,002h,00dh,0cah			; tile 18h
	defb 00ah,0bfh,039h,0f9h,08fh,01dh,0fdh,04fh
	defb 095h,075h,00fh,087h,037h,027h,047h,03fh
	defb 027h,0e3h,0bbh,093h,0e3h,01fh,098h,0f1h			; tile 19h
	defb 01eh,0c5h,039h,005h,0c4h,0ffh,0c4h,018h
	defb 0ffh,018h,0e0h,0ffh,0e0h,000h,0ffh,000h
; 9ADAh. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_campbell_c1:
	defb 000h,000h,000h,001h,001h,001h,001h,001h			; tile 00h
	defb 001h,003h,003h,003h,003h,003h,003h,007h
	defb 007h,007h,004h,004h,004h,01bh,018h,019h
	defb 0f9h,0f9h,0f6h,0fdh,0fdh,0fah,0ffh,0ffh			; tile 01h
	defb 0ffh,0e0h,0efh,0e7h,0dfh,0ech,0c3h,03fh
	defb 04bh,074h,0ffh,020h,052h,0ffh,009h,0b6h
	defb 0ffh,0bfh,03fh,0ffh,07fh,07fh,0ffh,0ffh			; tile 02h
	defb 0ffh,0fch,003h,003h,0ffh,004h,0fah,0ffh
	defb 0f4h,008h,0ffh,004h,078h,0ffh,0f4h,008h
	defb 0fch,0fch,0fch,0feh,0feh,0feh,0ffh,0ffh			; tile 03h
	defb 0ffh,07fh,0ffh,0ffh,083h,077h,043h,0c0h
	defb 031h,040h,0c4h,03bh,063h,0c2h,03dh,061h
	defb 02fh,024h,023h,05fh,048h,047h,07fh,056h			; tile 04h
	defb 049h,0bfh,0afh,090h,07bh,024h,044h,060h
	defb 094h,054h,040h,0eah,028h,0cfh,034h,0e2h
; 9B52h. 28 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_campbell_c6:
	defb 03ch,0efh,0c3h,0fbh,03fh,014h,079h,097h			; tile 00h
	defb 086h,03bh,0d4h,0d4h,08eh,07bh,05ah,02ch
	defb 07ch,03ch,03ch,012h,000h,099h,0eeh,084h
	defb 07dh,0feh,082h,0f2h,0f3h,00dh,082h,0fbh			; tile 01h
	defb 07dh,0a2h,07fh,025h,003h,00fh,002h,001h
	defb 023h,001h,0f2h,08fh,08eh,043h,0d1h,041h
	defb 0a1h,077h,060h,080h,071h,060h,080h,070h			; tile 02h
	defb 060h,010h,0e8h,0e0h,000h,0fch,0f8h,080h
	defb 0fdh,078h,07bh,087h,083h,0bah,057h,052h
	defb 0b0h,0ddh,058h,092h,0e8h,062h,041h,0f6h			; tile 03h
	defb 026h,063h,0cdh,00dh,05fh,0ebh,02bh,046h
	defb 07fh,039h,008h,077h,037h,027h,07bh,018h
	defb 05eh,07eh,042h,02eh,0ddh,010h,0cah,07dh			; tile 04h
	defb 074h,0abh,0feh,0f6h,02bh,0deh,0d6h,007h
	defb 0fah,0fah,04bh,0fdh,0b5h,0b9h,0deh,046h
	defb 094h,0ddh,0b5h,064h,0bbh,0b8h,0bfh,047h			; tile 05h
	defb 044h,0ceh,07fh,071h,0fdh,03fh,03ah,07fh
	defb 083h,080h,09eh,067h,061h,080h,07fh,07fh
	defb 0f9h,016h,010h,071h,0bfh,0b8h,0b0h,0fbh			; tile 06h
	defb 0fbh,0bah,0fdh,07dh,02fh,058h,0c8h,05fh
	defb 0b8h,098h,05fh,0f0h,0d0h,0dfh,060h,040h
	defb 037h,05fh,008h,07ah,017h,015h,03bh,00eh			; tile 07h
	defb 00ch,03dh,02ah,02ah,0bch,023h,0a2h,096h
	defb 02bh,08ah,096h,02bh,08ah,053h,01fh,05fh
	defb 042h,0adh,0bdh,0efh,051h,050h,0bdh,0efh			; tile 08h
	defb 0edh,050h,0dch,050h,082h,07dh,050h,0f3h
	defb 003h,003h,04fh,0b8h,0b0h,048h,0bfh,0b7h
	defb 0c1h,0beh,0beh,0e3h,05dh,05dh,033h,0cdh			; tile 09h
	defb 08dh,0dbh,065h,045h,06bh,0b4h,024h,0fdh
	defb 052h,052h,0e5h,09ah,092h,02fh,0f2h,0f0h
	defb 0efh,0f1h,0f1h,0cfh,0f1h,0f1h,09fh,0e3h			; tile 0Ah
	defb 0e3h,09fh,063h,063h,09fh,0e3h,0e3h,0bfh
	defb 0c7h,0c7h,0feh,087h,086h,0beh,04fh,04eh
	defb 059h,017h,057h,048h,017h,047h,04dh,00ah			; tile 0Bh
	defb 04ah,027h,00ch,024h,023h,006h,022h,011h
	defb 003h,011h,002h,000h,003h,000h,001h,000h
	defb 031h,0ffh,0d5h,0eeh,06fh,02eh,098h,06fh			; tile 0Ch
	defb 007h,09fh,0e6h,0e6h,09fh,078h,078h,0efh
	defb 090h,090h,0b3h,02ch,0ach,030h,02fh,02fh
	defb 0f6h,0efh,0edh,068h,057h,043h,01dh,0f2h			; tile 0Dh
	defb 0e2h,0edh,01ah,01ah,0cdh,036h,036h,097h
	defb 078h,068h,03bh,0f4h,0c4h,027h,0f9h,0d9h
	defb 07ch,09fh,09ch,0f8h,03fh,038h,0b1h,07fh			; tile 0Eh
	defb 031h,073h,0deh,052h,0e3h,0deh,0c2h,0e7h
	defb 074h,064h,0c7h,0edh,0c5h,00ch,0cah,008h
	defb 0e1h,09eh,09eh,06fh,073h,053h,03eh,02fh			; tile 0Fh
	defb 02eh,000h,03fh,000h,000h,000h,000h,000h
	defb 000h,000h,000h,010h,000h,020h,00eh,020h
	defb 0deh,033h,022h,0fch,0aeh,08ch,068h,0fch			; tile 10h
	defb 068h,000h,0f8h,000h,000h,000h,000h,000h
	defb 001h,000h,000h,003h,000h,000h,01fh,000h
	defb 019h,00ch,009h,012h,038h,013h,014h,078h			; tile 11h
	defb 017h,020h,050h,007h,070h,0a0h,03fh,041h
	defb 0e0h,05fh,0a2h,040h,03eh,004h,080h,07ch
	defb 07dh,0feh,082h,0f2h,0f3h,00dh,082h,0fbh			; tile 12h
	defb 07dh,0a2h,07fh,025h,003h,00fh,002h,001h
	defb 023h,001h,0f2h,08fh,08eh,05bh,0fdh,059h
	defb 0b3h,0dfh,05bh,097h,0ech,064h,040h,0f3h			; tile 13h
	defb 020h,063h,0cdh,00dh,05fh,0ebh,02bh,046h
	defb 07fh,039h,008h,077h,037h,027h,07bh,018h
	defb 05eh,0feh,042h,0aeh,0ddh,090h,04ah,07dh			; tile 14h
	defb 074h,0abh,0feh,0f6h,02bh,0deh,0d6h,007h
	defb 0fah,0fah,04bh,0fdh,0b5h,0b9h,0deh,046h
	defb 0bch,0e5h,0a5h,040h,09bh,080h,0bfh,047h			; tile 15h
	defb 044h,0ceh,07fh,071h,0fdh,03fh,03ah,07fh
	defb 083h,080h,09eh,067h,061h,080h,07fh,07fh
	defb 07dh,0feh,082h,0f2h,0f3h,00dh,082h,0fbh			; tile 16h
	defb 07dh,0a2h,07fh,025h,003h,00fh,002h,001h
	defb 023h,001h,0f2h,08fh,08eh,003h,0e1h,001h
	defb 0b0h,0deh,058h,092h,0ebh,062h,041h,0f6h			; tile 17h
	defb 026h,063h,0cdh,00dh,05fh,0ebh,02bh,046h
	defb 07fh,039h,008h,077h,037h,027h,07bh,018h
	defb 05eh,07eh,042h,02eh,05dh,090h,0cah,07dh			; tile 18h
	defb 074h,0abh,0feh,0f6h,02bh,0deh,0d6h,007h
	defb 0fah,0fah,04bh,0fdh,0b5h,0b9h,0deh,046h
	defb 094h,0b5h,09dh,064h,0bbh,0b8h,0bfh,047h			; tile 19h
	defb 044h,0ceh,07fh,071h,0fdh,03fh,03ah,07fh
	defb 083h,080h,09eh,067h,061h,080h,07fh,07fh
	defb 031h,0ffh,0d5h,0e0h,064h,020h,080h,079h			; tile 1Ah
	defb 000h,098h,0efh,0e7h,09fh,077h,077h,0efh
	defb 090h,090h,0b7h,028h,0a8h,030h,02fh,02fh
	defb 0f6h,0efh,0edh,028h,057h,003h,0ddh,0b2h			; tile 1Bh
	defb 0a2h,02dh,0dah,0dah,0cdh,036h,036h,097h
	defb 078h,068h,03bh,0f4h,0c4h,027h,0f9h,0d9h
; 9DF2h. 1 tile of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_face_marv_c1:
	defb 0f8h,0fch,0feh,0feh,0ffh,0ffh,0ffh,0ffh			; tile 00h
; 9DFAh. 1 tile of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_face_marv_c2:
	defb 000h,000h,008h,008h,004h,000h,002h,001h			; tile 00h
; 9E02h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_marv_c3:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h			; tile 00h
	defb 0feh,000h,0f8h,000h,0e0h,000h,000h,00ch
; 9E12h. 29 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_marv_c4:
	defb 001h,009h,001h,000h,060h,000h,000h,0c1h			; tile 00h
	defb 000h,001h,083h,001h,003h,007h,003h,002h
	defb 007h,003h,000h,00fh,001h,007h,00dh,004h
	defb 030h,0f0h,02fh,024h,0c4h,01bh,0c0h,0a2h			; tile 01h
	defb 0bfh,0aah,06eh,055h,07eh,0feh,081h,0f7h
	defb 0ffh,008h,06eh,0feh,091h,0dah,0eeh,025h
	defb 0f0h,0dfh,010h,0f0h,0efh,000h,0f8h,0efh			; tile 02h
	defb 008h,0fch,0e7h,004h,0e8h,0f7h,010h,0d8h
	defb 0e7h,020h,0c8h,0f7h,030h,0c8h,0ffh,038h
	defb 005h,00fh,006h,006h,01fh,007h,001h,01dh			; tile 03h
	defb 002h,007h,015h,004h,007h,005h,004h,002h
	defb 005h,001h,008h,01eh,009h,01fh,038h,018h
	defb 0b4h,0ech,04bh,0b2h,0eah,04dh,082h,0fah			; tile 04h
	defb 07dh,044h,0beh,0bbh,0ech,0d2h,013h,0aah
	defb 0d6h,055h,0bah,0c6h,045h,07bh,0efh,0ach
	defb 080h,0ffh,070h,092h,0f9h,070h,081h,0eeh			; tile 05h
	defb 060h,0a2h,0dfh,042h,0a2h,0cfh,042h,021h
	defb 0c7h,0c1h,003h,0e4h,0e0h,080h,0f2h,070h
	defb 005h,01fh,005h,000h,004h,000h,010h,000h			; tile 06h
	defb 03eh,01ch,01ch,05dh,000h,010h,000h,082h
	defb 024h,082h,088h,00ah,089h,086h,00ch,084h
	defb 0abh,03fh,07ch,058h,0ffh,04fh,04ah,076h			; tile 07h
	defb 066h,004h,05dh,034h,0a8h,022h,090h,048h
	defb 00ah,058h,064h,024h,050h,016h,01bh,026h
	defb 007h,0f8h,0f8h,0afh,029h,028h,053h,058h			; tile 08h
	defb 04ch,009h,03ch,00eh,002h,001h,002h,011h
	defb 057h,010h,044h,075h,04ch,01ah,070h,038h
	defb 0d0h,0e0h,020h,0cch,0f4h,034h,018h,0f0h			; tile 09h
	defb 0e0h,0f0h,0b0h,080h,064h,0ceh,04ah,018h
	defb 01eh,006h,02ah,0beh,076h,08ah,0f7h,0f7h
	defb 000h,006h,000h,046h,00ch,044h,020h,007h			; tile 0Ah
	defb 020h,01eh,002h,01eh,000h,028h,000h,004h
	defb 02ch,004h,000h,00fh,000h,001h,015h,001h
	defb 014h,01ah,02ch,016h,095h,02eh,013h,056h			; tile 0Bh
	defb 02fh,059h,05bh,067h,00eh,0cfh,071h,08bh
	defb 0cbh,0f5h,042h,003h,0bdh,012h,09fh,0edh
	defb 06ch,05eh,052h,038h,064h,026h,019h,0b9h			; tile 0Ch
	defb 094h,0e7h,063h,084h,0fch,07ch,073h,0fbh
	defb 0efh,00ch,02fh,0f4h,054h,093h,0ffh,0afh
	defb 016h,0edh,0edh,0deh,0e5h,025h,0deh,0e9h			; tile 0Dh
	defb 029h,01bh,07dh,0fdh,0bbh,0d5h,055h,073h
	defb 0adh,0adh,0f6h,06bh,06bh,0f6h,0ebh,0ebh
	defb 0f2h,0e2h,083h,049h,03bh,02eh,017h,00bh			; tile 0Eh
	defb 002h,000h,07fh,000h,022h,0fdh,030h,000h
	defb 0a8h,000h,029h,01bh,016h,05ah,05fh,05bh
	defb 0fdh,0deh,042h,0cch,0ffh,013h,0a6h,0ffh			; tile 0Fh
	defb 0c9h,01ah,0f7h,035h,038h,07fh,02fh,01eh
	defb 0adh,005h,05fh,0d8h,0b0h,0dbh,0ech,02ch
	defb 0feh,0c7h,0c7h,0fch,00eh,00eh,07ch,08eh			; tile 10h
	defb 08eh,03ch,0ceh,0ceh,078h,09ch,09ch,0f8h
	defb 01ch,018h,0b8h,058h,058h,073h,0bbh,0b0h
	defb 000h,001h,000h,00eh,006h,00eh,014h,007h			; tile 11h
	defb 01ch,028h,00eh,038h,058h,01eh,078h,030h
	defb 01ch,070h,071h,03ch,071h,061h,038h,061h
	defb 001h,030h,000h,006h,00fh,007h,00dh,00bh			; tile 12h
	defb 00ah,00dh,015h,006h,00dh,097h,006h,002h
	defb 08fh,003h,005h,047h,005h,00ch,03fh,08ch
	defb 0bah,0d5h,055h,06fh,090h,090h,09fh,0efh			; tile 13h
	defb 06fh,0beh,0cfh,04eh,07ch,09fh,09ch,0f8h
	defb 00eh,008h,0f0h,09dh,090h,001h,0ffh,001h
	defb 0e7h,074h,067h,0c3h,0f6h,0c3h,081h,0c3h			; tile 14h
	defb 081h,000h,0b1h,000h,039h,079h,039h,070h
	defb 0e8h,064h,0e0h,0d0h,0c4h,0c4h,0a2h,08ch
	defb 005h,01fh,005h,000h,004h,000h,010h,000h			; tile 15h
	defb 03eh,01ch,01ch,05dh,000h,010h,000h,080h
	defb 026h,080h,086h,00fh,086h,080h,000h,080h
	defb 007h,0f8h,0f8h,0afh,029h,028h,053h,058h			; tile 16h
	defb 04ch,009h,03ch,00eh,002h,001h,002h,031h
	defb 07fh,030h,078h,049h,048h,002h,004h,000h
	defb 044h,07ah,042h,038h,064h,026h,019h,0b9h			; tile 17h
	defb 094h,0e7h,063h,084h,0fch,07ch,073h,0fbh
	defb 0efh,00ch,02fh,0f4h,054h,093h,0ffh,0afh
	defb 005h,01fh,005h,000h,004h,000h,010h,000h			; tile 18h
	defb 03eh,01ch,01ch,05dh,000h,010h,000h,085h
	defb 022h,081h,084h,001h,08ch,086h,00ch,084h
	defb 007h,0f8h,0f8h,0afh,029h,028h,053h,058h			; tile 19h
	defb 04ch,009h,03ch,00eh,002h,001h,002h,069h
	defb 017h,040h,054h,01dh,074h,01ah,070h,038h
	defb 0f2h,0e2h,083h,049h,03bh,02eh,017h,00bh			; tile 1Ah
	defb 002h,000h,07fh,000h,022h,0fdh,030h,000h
	defb 0a8h,000h,02fh,011h,00fh,04ch,05fh,053h
	defb 0fdh,0deh,042h,0cch,0ffh,013h,0a6h,0ffh			; tile 1Bh
	defb 0c9h,01ah,0f7h,035h,038h,07fh,02fh,01eh
	defb 0adh,005h,09fh,058h,070h,05bh,0ech,0ach
	defb 00bh,03eh,00ah,000h,001h,001h,00dh,00bh			; tile 1Ch
	defb 00ah,00dh,015h,006h,00dh,097h,006h,002h
	defb 08fh,003h,005h,047h,005h,00ch,03fh,08ch
; A0CAh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_holly_c1:
	defb 07fh,000h,0bfh,000h,0bfh,000h,09fh,000h			; tile 00h
	defb 08fh,000h,00fh,000h,087h,080h,003h,080h
	defb 002h,002h,00ch,00ch,000h,000h,083h,000h			; tile 01h
	defb 0c7h,000h,0feh,000h,0fch,000h,0f9h,000h
; A0EAh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_holly_c3:
	defb 09fh,060h,067h,00fh,0f3h,0f0h,09eh,06eh			; tile 00h
	defb 061h,03fh,0d9h,0c7h,02fh,0dfh,0dfh,05dh
	defb 0bdh,0bfh,09dh,05dh,05fh,03bh,0fbh,0bfh
	defb 07bh,0b9h,0c4h,035h,0dch,0eah,0dah,02ch			; tile 01h
	defb 035h,0f5h,08eh,0aah,0fah,087h,0f5h,0dbh
	defb 086h,0d4h,0e8h,0a7h,0efh,0eeh,0b1h,0abh
	defb 03bh,0bbh,03fh,03dh,0bdh,03fh,074h,077h			; tile 02h
	defb 077h,000h,040h,00fh,011h,031h,02eh,027h
	defb 0e7h,058h,0cfh,04ch,032h,08fh,088h,075h
	defb 0f7h,0b0h,0b2h,0b7h,0f8h,0f2h,00fh,0f0h			; tile 03h
	defb 04ah,0d9h,0eeh,034h,0ech,0dbh,016h,0fah
	defb 0fdh,007h,0fdh,0feh,003h,03eh,0bbh,041h
; A14Ah. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_holly_c7:
	defb 081h,07ch,083h,021h,0feh,001h,0f0h,0ffh			; tile 00h
	defb 000h,07fh,0ffh,0ffh,03fh,0ffh,0ffh,07eh
	defb 0ffh,0ffh,03ch,0ffh,0ffh,011h,0ffh,0ffh
	defb 081h,0ffh,0ffh,0f3h,0ffh,0ffh,070h,0f8h			; tile 01h
	defb 007h,0fch,0ffh,000h,080h,0ffh,000h,03ch
	defb 0ffh,000h,072h,000h,0e1h,0c8h,0e0h,018h
; A17Ah. 24 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_holly_c9:
	defb 08ch,0ffh,08ch,0e6h,07fh,026h,0e6h,039h			; tile 00h
	defb 000h,0d3h,09ch,030h,0abh,04eh,05ah,0f8h
	defb 08fh,081h,0f9h,057h,050h,0a1h,0f7h,0e0h
	defb 0a9h,0fbh,0e9h,0a4h,0fdh,0a4h,094h,0edh			; tile 01h
	defb 0a4h,0a8h,055h,010h,098h,0edh,0c8h,0cch
	defb 075h,064h,070h,09bh,010h,080h,0ebh,080h
	defb 01eh,01eh,0e1h,033h,03fh,0cch,03ah,03fh			; tile 02h
	defb 0c5h,01dh,01fh,0e3h,00dh,00eh,0f2h,001h
	defb 001h,0feh,000h,000h,0ffh,080h,080h,07fh
	defb 05ah,07fh,0aah,045h,0c2h,0c0h,0a2h,08bh			; tile 03h
	defb 0a2h,000h,057h,00dh,014h,067h,04bh,05ch
	defb 0fah,0fbh,062h,07dh,09dh,044h,07ah,0bbh
	defb 0b2h,07fh,04eh,030h,0fch,0c8h,0a9h,0e0h			; tile 04h
	defb 0d1h,0a8h,062h,050h,028h,062h,0d1h,062h
	defb 06fh,099h,063h,06dh,098h,062h,066h,09bh
	defb 003h,012h,002h,003h,013h,003h,042h,0abh			; tile 05h
	defb 042h,0abh,0afh,0ebh,069h,0b4h,0a0h,0d5h
	defb 07fh,03dh,035h,0ebh,0e9h,088h,0ffh,074h
	defb 075h,073h,088h,0f0h,0f7h,00dh,05ah,05bh			; tile 06h
	defb 0a6h,04eh,04ch,0b0h,0c4h,0c6h,03ah,026h
	defb 022h,0dah,004h,03dh,0ech,088h,0f4h,050h
	defb 068h,06eh,094h,014h,01ah,0e8h,0d4h,0dah			; tile 07h
	defb 028h,07ch,0f6h,084h,02ch,0f6h,054h,018h
	defb 06eh,028h,03ah,04eh,00ah,030h,0ech,020h
	defb 0beh,07eh,0c1h,05fh,03fh,060h,0afh,09fh			; tile 08h
	defb 0b0h,0d7h,0cfh,0d8h,06bh,0e7h,07ch,0b5h
	defb 0f3h,0beh,0dbh,0f8h,0dbh,0efh,07eh,06eh
	defb 004h,004h,0fbh,0c8h,0c8h,037h,0f8h,0f8h			; tile 09h
	defb 007h,0f0h,0f0h,00fh,0e6h,0e7h,01ah,0f2h
	defb 0e0h,012h,045h,001h,04ch,0f2h,000h,013h
	defb 0d7h,0fah,02ah,07eh,077h,083h,00dh,00eh			; tile 0Ah
	defb 0fah,054h,0fah,0d8h,008h,078h,008h,0bbh
	defb 0f5h,0c5h,07eh,0e7h,0e6h,080h,0f3h,040h
	defb 0f0h,05ch,050h,060h,0bch,0a0h,0c4h,07ch			; tile 0Bh
	defb 044h,080h,0f9h,080h,008h,0f9h,008h,000h
	defb 0f1h,000h,051h,0f2h,050h,084h,0e6h,086h
	defb 076h,0bfh,0b7h,03bh,05fh,0dbh,0deh,0e5h			; tile 0Ch
	defb 0a4h,0efh,0f2h,0d2h,0d1h,0ffh,0dfh,0efh
	defb 07eh,06eh,071h,09fh,091h,09ch,0efh,06ch
	defb 07eh,0e7h,087h,063h,0e3h,09ch,0b8h,0f8h			; tile 0Dh
	defb 0c7h,02eh,0feh,031h,003h,0c7h,004h,0c0h
	defb 021h,001h,0f0h,098h,090h,038h,0dch,018h
	defb 031h,0dfh,0d1h,07ch,09fh,083h,0c3h,0c3h			; tile 0Eh
	defb 03ch,0bch,0bdh,043h,0fdh,0efh,003h,005h
	defb 0fdh,0fdh,003h,003h,003h,002h,003h,002h
	defb 0c0h,085h,085h,081h,041h,001h,081h,001h			; tile 0Fh
	defb 000h,000h,001h,001h,001h,003h,001h,082h
	defb 087h,080h,004h,09ah,000h,01ch,015h,014h
	defb 05ah,07fh,0aah,045h,0fah,0c0h,0bah,0ffh			; tile 10h
	defb 0bah,064h,0dfh,05dh,06ch,0d7h,055h,042h
	defb 0feh,0c3h,07eh,07dh,0bdh,044h,07ah,0bbh
	defb 0b2h,07fh,04eh,030h,0fdh,0c8h,0a8h,0e3h			; tile 11h
	defb 0d0h,0a9h,063h,051h,028h,063h,0d0h,063h
	defb 06fh,099h,063h,06dh,098h,062h,066h,09bh
	defb 003h,012h,002h,003h,0f3h,003h,0c2h,0ebh			; tile 12h
	defb 0c2h,0cbh,06fh,04bh,019h,0fch,018h,0f5h
	defb 0ffh,0fdh,035h,0ebh,0e9h,088h,0ffh,074h
	defb 05ah,07fh,0aah,045h,0c2h,0c0h,0aah,0b3h			; tile 13h
	defb 0aah,044h,057h,025h,004h,05fh,073h,05ch
	defb 0fah,0fbh,062h,07dh,09dh,044h,07ah,0bbh
	defb 0b2h,07fh,04eh,030h,0fch,0c8h,0a9h,0e0h			; tile 14h
	defb 0d1h,0a8h,062h,053h,029h,063h,0d0h,062h
	defb 06fh,099h,063h,06dh,098h,062h,066h,09bh
	defb 003h,012h,002h,003h,013h,003h,042h,02bh			; tile 15h
	defb 042h,0abh,0efh,0abh,069h,034h,0a0h,0d5h
	defb 07fh,03dh,035h,0ebh,0e9h,088h,0ffh,074h
	defb 0d7h,0fah,02ah,07eh,077h,083h,00dh,00eh			; tile 16h
	defb 0fah,054h,0fah,0d8h,064h,002h,07ch,0b9h
	defb 0c7h,0b9h,0ffh,0f7h,0c7h,0feh,0f7h,076h
	defb 001h,0f3h,0c1h,07ch,09fh,083h,0c3h,0c3h			; tile 17h
	defb 03ch,0bch,0bdh,043h,0fdh,0efh,003h,005h
	defb 0fdh,0fdh,003h,003h,003h,002h,003h,002h
; A3BAh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_kessler_c1:
	defb 000h,000h,008h,000h,010h,000h,001h,000h			; tile 00h
	defb 005h,000h,041h,040h,0c0h,080h,0c0h,080h
	defb 002h,002h,001h,000h,001h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; A3DAh. 31 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_kessler_c3:
	defb 000h,000h,000h,011h,000h,000h,003h,000h			; tile 00h
	defb 000h,05bh,000h,000h,08fh,000h,000h,000h
	defb 000h,000h,0bch,00ch,003h,02eh,000h,001h
	defb 0f8h,000h,000h,01ch,000h,0e0h,047h,040h			; tile 01h
	defb 0b8h,0ffh,078h,000h,0ffh,07eh,000h,07fh
	defb 000h,000h,040h,040h,080h,0ffh,07fh,000h
	defb 0c0h,000h,000h,0e0h,000h,008h,0f0h,020h			; tile 02h
	defb 00ch,0f8h,060h,004h,0fch,0f0h,002h,0ech
	defb 060h,012h,066h,004h,012h,0f4h,0c4h,062h
	defb 0c0h,080h,000h,0c0h,080h,000h,0c0h,080h			; tile 03h
	defb 000h,0c0h,080h,000h,0c0h,080h,000h,0e0h
	defb 080h,060h,038h,008h,030h,003h,030h,0b0h
	defb 023h,001h,000h,001h,000h,000h,004h,000h			; tile 04h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,0c7h,0c8h,037h
	defb 0ffh,090h,000h,0e3h,01ch,01eh,0fbh,017h			; tile 05h
	defb 007h,0f6h,00dh,00dh,00eh,018h,039h,003h
	defb 01eh,01eh,000h,000h,000h,0b4h,043h,0bfh
	defb 0b4h,074h,062h,07eh,0ceh,0c0h,07eh,08ch			; tile 06h
	defb 080h,03eh,0e0h,0e0h,070h,070h,08ch,0fch
	defb 008h,000h,000h,000h,002h,09dh,0f1h,006h
	defb 017h,021h,0b0h,033h,003h,0a0h,090h,030h			; tile 07h
	defb 0a1h,092h,020h,0a0h,005h,0a2h,0a1h,009h
	defb 0a1h,0a2h,05eh,024h,061h,05bh,02eh,060h
	defb 0e3h,0e4h,01bh,0f0h,0f0h,00fh,079h,059h			; tile 08h
	defb 086h,01fh,006h,060h,00fh,001h,010h,0afh
	defb 060h,080h,0d6h,0e4h,002h,0fbh,0d0h,026h
	defb 00dh,01eh,0f1h,01eh,011h,0e0h,0e1h,0c0h			; tile 09h
	defb 000h,0c8h,0c8h,008h,096h,032h,024h,032h
	defb 029h,015h,0ffh,082h,001h,05bh,0c8h,007h
	defb 05fh,0d1h,026h,057h,041h,0a6h,073h,001h			; tile 0Ah
	defb 006h,023h,001h,006h,0e1h,003h,004h,049h
	defb 003h,084h,015h,0c7h,008h,0b7h,051h,08eh
	defb 01ch,02eh,021h,00ch,027h,020h,006h,027h			; tile 0Bh
	defb 020h,026h,013h,030h,027h,013h,030h,003h
	defb 011h,010h,00bh,011h,018h,00bh,011h,018h
	defb 05bh,001h,0e6h,02ah,0a8h,047h,06bh,0e9h			; tile 0Ch
	defb 006h,07bh,06dh,086h,02eh,0a8h,047h,03ah
	defb 01ch,0c7h,073h,014h,08fh,0d0h,087h,00eh
	defb 075h,02ah,0c5h,0ebh,08ch,073h,086h,0b3h			; tile 0Dh
	defb 04ch,0cfh,041h,03ch,0e3h,0a1h,01ch,076h
	defb 0b5h,008h,0feh,03dh,080h,0eeh,06dh,090h
	defb 097h,051h,0eeh,067h,0b9h,0c6h,0a6h,030h			; tile 0Eh
	defb 0ceh,0c6h,072h,08ch,004h,0b4h,048h,042h
	defb 0a0h,018h,022h,000h,098h,082h,000h,098h
	defb 011h,009h,018h,01dh,004h,018h,00dh,004h			; tile 0Fh
	defb 018h,00ah,000h,01eh,003h,000h,00eh,00dh
	defb 00ch,002h,007h,006h,000h,003h,002h,000h
	defb 0cbh,082h,004h,0a7h,085h,040h,087h,086h			; tile 10h
	defb 079h,00ch,091h,06fh,035h,0b3h,04ch,01fh
	defb 08dh,040h,006h,086h,079h,0a7h,040h,01dh
	defb 08eh,0edh,010h,0ceh,02bh,0d0h,0e5h,010h			; tile 11h
	defb 0ebh,075h,08eh,0f1h,098h,0e4h,00ah,0dbh
	defb 014h,00ah,057h,0a2h,05ch,0abh,02ah,0d4h
	defb 08bh,008h,090h,099h,018h,080h,0b9h,018h			; tile 12h
	defb 000h,079h,030h,000h,0f8h,030h,000h,0f8h
	defb 060h,000h,0d4h,0d8h,000h,0eah,090h,00ch
	defb 0fdh,060h,000h,07bh,079h,004h,058h,03bh			; tile 13h
	defb 007h,0a6h,03fh,000h,03fh,019h,000h,009h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0cfh,0edh,010h,027h,054h,0a8h,0efh,008h			; tile 14h
	defb 0f0h,0deh,012h,0a1h,0feh,026h,001h,0f7h
	defb 007h,000h,01fh,00fh,000h,07bh,01bh,004h
	defb 0d8h,024h,01ah,0bch,042h,03ch,03eh,040h			; tile 15h
	defb 0beh,02fh,052h,0bch,025h,05bh,0bch,039h
	defb 045h,0bah,039h,041h,0beh,030h,008h,0f7h
	defb 017h,021h,0b0h,033h,003h,0a0h,090h,030h			; tile 16h
	defb 0a1h,092h,020h,0a0h,004h,0a0h,0a1h,00bh
	defb 0a2h,0a0h,05fh,025h,060h,05bh,02eh,060h
	defb 0e3h,0e4h,01bh,0f0h,0f0h,00fh,079h,059h			; tile 17h
	defb 086h,01fh,006h,060h,0cfh,081h,010h,08fh
	defb 000h,000h,0d6h,0e4h,002h,0fbh,0d0h,026h
	defb 00dh,01eh,0f1h,01eh,011h,0e0h,0e1h,0c0h			; tile 18h
	defb 000h,0d4h,0cch,000h,080h,000h,000h,032h
	defb 029h,015h,0ffh,082h,001h,05bh,0c8h,007h
	defb 0e3h,0e4h,01bh,0f0h,0f0h,00fh,079h,059h			; tile 19h
	defb 086h,01fh,006h,060h,00fh,081h,090h,04fh
	defb 080h,0c0h,0d6h,0e4h,002h,0fbh,0d0h,026h
	defb 00dh,01eh,0f1h,01eh,011h,0e0h,0e1h,0c0h			; tile 1Ah
	defb 000h,0d4h,0d4h,014h,08ah,032h,038h,032h
	defb 029h,015h,0ffh,082h,001h,05bh,0c8h,007h
	defb 0cbh,082h,004h,0a7h,085h,040h,087h,086h			; tile 1Bh
	defb 079h,00ch,091h,06fh,035h,0b3h,04ch,01fh
	defb 08dh,040h,014h,080h,060h,0a7h,047h,018h
	defb 08eh,0edh,010h,0ceh,02bh,0d0h,0e5h,010h			; tile 1Ch
	defb 0ebh,075h,08eh,0f1h,098h,0e4h,00ah,0dbh
	defb 014h,00ah,077h,022h,01ch,02bh,0aah,054h
	defb 0f7h,060h,00dh,07dh,070h,000h,058h,03bh			; tile 1Dh
	defb 007h,0a6h,03fh,000h,03fh,019h,000h,009h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 04fh,06dh,090h,0e7h,054h,028h,0efh,008h			; tile 1Eh
	defb 0f0h,0deh,012h,0a1h,0feh,026h,001h,0f7h
	defb 007h,000h,01fh,00fh,000h,07bh,01bh,004h
; A6C2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_norden_c1:
	defb 000h,007h,003h,00fh,007h,01fh,00fh,03fh			; tile 00h
	defb 01fh,07eh,01fh,07ch,01fh,0fch,03fh,0f9h
; A6D2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_norden_c2:
	defb 0ffh,0ffh,0feh,0feh,0f8h,0f8h,0f0h,0f0h			; tile 00h
	defb 060h,06ch,0c0h,0dch,084h,0bah,084h,0bbh
; A6E2h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_norden_c3:
	defb 0ffh,0ffh,001h,001h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,0e0h,000h,0f0h
	defb 003h,086h,003h,003h,023h,023h,071h,071h			; tile 01h
	defb 024h,024h,004h,004h,00ch,08ch,00ch,08ch
	defb 01ch,0dch,018h,098h,010h,0d0h,000h,0c0h			; tile 02h
	defb 000h,080h,000h,098h,000h,038h,000h,0b8h
	defb 000h,098h,000h,000h,021h,021h,071h,071h			; tile 03h
	defb 063h,043h,0c6h,096h,080h,0b0h,0c1h,0e1h
; A722h. 24 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_norden_c7:
	defb 0d0h,0f8h,0d0h,0f8h,0e8h,0e8h,0f0h,06ch			; tile 00h
	defb 060h,0e0h,05eh,050h,0e8h,01eh,018h,0dch
	defb 03eh,03ch,0dch,03eh,03ch,0dch,03fh,03ch
	defb 03fh,0fbh,03bh,03ch,0f3h,033h,07ch,0f3h			; tile 01h
	defb 073h,05eh,0f1h,051h,02fh,0f4h,024h,02fh
	defb 0feh,02eh,01fh,0f6h,016h,01fh,0f2h,012h
	defb 0ffh,04fh,040h,06fh,09fh,090h,062h,09eh			; tile 02h
	defb 09dh,00bh,0f7h,0f4h,018h,0f7h,0e7h,09bh
	defb 077h,064h,0dch,03bh,02bh,0ffh,029h,009h
	defb 083h,0fch,07ch,0e0h,0ffh,01fh,03eh,03fh			; tile 03h
	defb 0c1h,0beh,0bfh,041h,0ffh,0ffh,000h,006h
	defb 0ffh,0f9h,078h,087h,087h,01ch,0fbh,01bh
	defb 06ch,09fh,09ch,036h,0cfh,0ceh,016h,0efh			; tile 04h
	defb 0eeh,014h,0efh,0ech,038h,0c7h,0c4h,038h
	defb 0c6h,0c4h,0f8h,006h,006h,0fah,006h,006h
	defb 03dh,0f6h,032h,07dh,0eeh,06ah,002h,0e7h			; tile 05h
	defb 001h,000h,043h,000h,008h,010h,000h,011h
	defb 024h,001h,002h,006h,006h,010h,01fh,011h
	defb 0ech,057h,054h,078h,0ach,088h,0d0h,074h			; tile 06h
	defb 070h,074h,0deh,054h,03eh,059h,008h,03eh
	defb 0bfh,027h,007h,094h,01ch,09fh,04eh,006h
	defb 001h,04eh,000h,067h,0f9h,079h,001h,00eh			; tile 07h
	defb 006h,028h,057h,0a3h,0d7h,038h,0a8h,099h
	defb 0e6h,0e6h,01ch,0fbh,09bh,0feh,07dh,07dh
	defb 007h,028h,008h,02eh,03bh,03ah,035h,06bh			; tile 08h
	defb 02bh,021h,07eh,03eh,031h,06eh,02eh,033h
	defb 02ch,02ch,01bh,034h,014h,01ah,035h,014h
	defb 096h,0e9h,089h,006h,0b9h,019h,007h,0d8h			; tile 09h
	defb 018h,083h,01dh,01dh,09eh,025h,001h,0aah
	defb 0f1h,0b5h,025h,0feh,03ah,01eh,003h,002h
	defb 07fh,0bbh,0b8h,079h,0b5h,0b6h,0b2h,0dbh			; tile 0Ah
	defb 09dh,0deh,067h,041h,068h,0f7h,0e7h,0d6h
	defb 079h,071h,02ah,0f5h,051h,0c4h,0bah,0b8h
	defb 00ch,013h,000h,006h,00ah,002h,005h,00fh			; tile 0Bh
	defb 003h,002h,007h,001h,009h,00bh,008h,005h
	defb 004h,004h,002h,003h,002h,000h,001h,000h
	defb 00ah,089h,009h,001h,0e3h,001h,03dh,0b2h			; tile 0Ch
	defb 032h,002h,04fh,002h,08fh,015h,004h,008h
	defb 0cfh,08fh,084h,066h,004h,088h,0bch,088h
	defb 0fbh,005h,005h,071h,09eh,090h,0abh,07dh			; tile 0Dh
	defb 02dh,06ah,0d7h,057h,056h,0abh,0abh,0d4h
	defb 06fh,04fh,02dh,0d6h,016h,06fh,098h,018h
	defb 0dfh,0deh,0deh,00dh,06ah,008h,004h,02fh			; tile 0Eh
	defb 005h,003h,01eh,002h,003h,00fh,003h,001h
	defb 007h,001h,000h,003h,000h,000h,000h,000h
	defb 09bh,0e5h,0e5h,0d7h,029h,029h,0e7h,0dah			; tile 0Fh
	defb 0dah,0efh,017h,017h,01eh,0ffh,0feh,0fch
	defb 0feh,0fch,000h,0f9h,000h,002h,003h,003h
	defb 0ffh,083h,083h,0ffh,082h,082h,0ffh,084h			; tile 10h
	defb 084h,0ffh,049h,049h,07fh,0f1h,071h,03fh
	defb 0e3h,023h,03eh,0ceh,04eh,078h,098h,098h
	defb 03dh,0f6h,032h,07dh,0eeh,06ah,002h,0e7h			; tile 11h
	defb 001h,000h,043h,000h,008h,013h,000h,013h
	defb 027h,003h,006h,004h,004h,011h,019h,011h
	defb 001h,04eh,000h,067h,0f9h,079h,001h,0feh			; tile 12h
	defb 006h,060h,0b7h,023h,017h,018h,018h,099h
	defb 0e6h,0e6h,01ch,0fbh,09bh,0feh,07dh,07dh
	defb 03dh,0f6h,032h,07dh,0eeh,06ah,002h,0e7h			; tile 13h
	defb 001h,000h,043h,000h,008h,010h,000h,014h
	defb 022h,005h,003h,005h,001h,010h,01fh,011h
	defb 0ech,057h,054h,078h,0ach,088h,0d0h,074h			; tile 14h
	defb 070h,074h,0deh,054h,03eh,059h,008h,0beh
	defb 03fh,027h,007h,094h,01ch,09fh,04eh,006h
	defb 001h,04eh,000h,067h,0f9h,079h,001h,00eh			; tile 15h
	defb 006h,068h,027h,073h,0d7h,078h,0e8h,099h
	defb 0e6h,0e6h,01ch,0fbh,09bh,0feh,07dh,07dh
	defb 00ah,089h,009h,001h,0e3h,001h,03dh,0b2h			; tile 16h
	defb 032h,002h,04fh,002h,083h,018h,003h,00fh
	defb 0c9h,088h,080h,067h,007h,088h,0bch,088h
	defb 0fbh,005h,005h,071h,09eh,090h,083h,075h			; tile 17h
	defb 005h,04ah,097h,047h,0eeh,053h,0d3h,0f4h
	defb 03fh,03fh,06dh,0b6h,0b6h,02fh,0d8h,018h
; A962h. 33 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_pettrovich_c1:
	defb 081h,000h,087h,080h,000h,083h,002h,000h			; tile 00h
	defb 003h,002h,000h,003h,001h,000h,001h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 02bh,000h,03bh,013h,000h,033h,021h,000h			; tile 01h
	defb 061h,021h,000h,061h,040h,000h,0c0h,080h
	defb 000h,080h,080h,000h,080h,000h,000h,000h
	defb 006h,001h,0ffh,005h,003h,0feh,002h,007h			; tile 02h
	defb 0fdh,009h,007h,0fah,00ah,007h,0fbh,019h
	defb 002h,0f2h,019h,00bh,0f8h,011h,00ch,0f0h
	defb 0f7h,0f8h,00fh,03fh,0ffh,0c0h,087h,087h			; tile 03h
	defb 078h,0e0h,080h,01fh,0c8h,05ch,037h,0c0h
	defb 0e0h,03fh,0c9h,07eh,076h,043h,0c3h,0bch
	defb 0f7h,00fh,0f8h,0ffh,0ffh,000h,0f0h,0f0h			; tile 04h
	defb 00fh,001h,001h,0feh,01fh,01fh,0e0h,077h
	defb 058h,088h,0f8h,078h,007h,0f7h,0fah,008h
	defb 080h,0c0h,07fh,0f0h,0c0h,03fh,0e0h,0f0h			; tile 05h
	defb 01fh,0f0h,0f0h,00fh,0f0h,0f0h,00fh,038h
	defb 0f0h,0cfh,0f8h,0d0h,007h,078h,0f0h,087h
	defb 001h,00fh,0f1h,011h,00ch,0f0h,011h,008h			; tile 06h
	defb 0f0h,012h,008h,0f0h,012h,005h,0f0h,035h
	defb 003h,0f0h,055h,005h,0f4h,0a0h,01fh,0e2h
	defb 0c3h,0bfh,03ch,0c6h,047h,039h,0e7h,0fbh			; tile 07h
	defb 0f8h,063h,0e1h,09dh,089h,0f8h,076h,064h
	defb 0fdh,0fbh,082h,0efh,085h,001h,006h,002h
	defb 0e8h,0f8h,017h,0f0h,037h,00fh,0e4h,0f8h			; tile 08h
	defb 01bh,003h,0f3h,0fch,0dch,0fch,023h,0dfh
	defb 0f1h,020h,0efh,0fbh,01bh,0d0h,0ffh,030h
	defb 05ch,070h,0a7h,06ch,0f0h,097h,0a4h,0d8h			; tile 09h
	defb 05bh,0e4h,0f8h,01bh,0f4h,0f8h,00bh,07ch
	defb 0f8h,08bh,0dch,0f4h,0e7h,03ch,0f8h,023h
	defb 06ch,006h,0e4h,0ach,01ch,0ech,048h,015h			; tile 0Ah
	defb 040h,05ch,01ah,058h,01ch,02ch,00ch,00ch
	defb 075h,045h,04fh,073h,023h,01dh,03ah,03ah
	defb 000h,003h,001h,040h,061h,040h,000h,045h			; tile 0Bh
	defb 000h,001h,001h,001h,004h,011h,04ch,033h
	defb 0fbh,04bh,087h,0cfh,08dh,0e7h,0e6h,0e2h
	defb 0a0h,0f0h,060h,041h,081h,081h,040h,0e0h			; tile 0Ch
	defb 0c0h,0c0h,080h,080h,09ch,0d2h,04ch,0c7h
	defb 0fbh,0a0h,0d0h,0c1h,020h,069h,06ah,098h
	defb 01ah,03eh,017h,00ah,09ch,085h,05eh,05ch			; tile 0Dh
	defb 048h,00ah,00eh,004h,046h,01ah,0d8h,00ch
	defb 0f8h,082h,05ch,0f1h,063h,0cdh,0f4h,036h
	defb 0bch,0bfh,09fh,036h,0afh,007h,023h,03eh			; tile 0Eh
	defb 012h,0a9h,037h,091h,0cbh,054h,0d0h,091h
	defb 01eh,08ah,016h,05fh,00fh,007h,04bh,00ah
	defb 0cbh,03eh,006h,09fh,0f7h,083h,0e8h,0bfh			; tile 0Fh
	defb 091h,0b0h,07bh,049h,0e1h,076h,012h,0d1h
	defb 0f7h,033h,0e3h,0e4h,028h,048h,099h,094h
	defb 074h,075h,08ch,0efh,0fdh,011h,0ffh,0feh			; tile 10h
	defb 000h,03fh,037h,0c0h,033h,03fh,0c8h,090h
	defb 09ah,069h,0a4h,039h,059h,0ach,0c7h,0cah
	defb 03ah,0e9h,06dh,0f2h,0c9h,0cdh,0b2h,0f8h			; tile 11h
	defb 0bch,014h,0eeh,08ah,094h,0ech,048h,0b4h
	defb 0dch,049h,0f0h,0d8h,009h,07bh,068h,083h
	defb 003h,00dh,008h,003h,00eh,02ah,031h,007h			; tile 12h
	defb 071h,030h,004h,0f0h,070h,002h,0f0h,0f4h
	defb 001h,0f4h,0e4h,000h,0e4h,0c2h,000h,0c6h
	defb 08ch,07eh,010h,0beh,0f1h,08eh,0deh,0c0h			; tile 13h
	defb 0bfh,0ffh,080h,0ffh,001h,028h,003h,001h
	defb 003h,001h,000h,000h,000h,000h,028h,000h
	defb 018h,008h,006h,020h,020h,03fh,0e1h,081h			; tile 14h
	defb 0beh,040h,000h,0ffh,066h,042h,0feh,0b0h
	defb 0dah,0b0h,002h,007h,002h,007h,00ch,004h
	defb 038h,0a8h,0c0h,028h,078h,050h,020h,070h			; tile 15h
	defb 090h,0b0h,010h,094h,024h,000h,006h,012h
	defb 060h,013h,052h,040h,053h,022h,000h,033h
	defb 004h,01ch,004h,08eh,01dh,08dh,007h,00dh			; tile 16h
	defb 084h,043h,006h,0c2h,020h,000h,0e0h,0d8h
	defb 000h,0f8h,028h,000h,038h,008h,000h,008h
	defb 005h,07eh,000h,00eh,0ffh,0f1h,044h,066h			; tile 17h
	defb 0bah,088h,0fch,08ch,000h,000h,000h,000h
	defb 000h,001h,001h,000h,001h,001h,000h,001h
	defb 06ch,006h,0e4h,0ach,01ch,0ech,048h,015h			; tile 18h
	defb 040h,05ch,01ah,058h,01ch,02ch,00ch,00dh
	defb 075h,045h,04fh,073h,023h,01dh,03ah,03ah
	defb 000h,003h,001h,040h,061h,040h,000h,045h			; tile 19h
	defb 000h,021h,031h,021h,000h,001h,000h,07bh
	defb 0dbh,05bh,087h,0cfh,08dh,0e7h,0e6h,0e2h
	defb 0a0h,0f0h,060h,041h,081h,081h,040h,0e0h			; tile 1Ah
	defb 0c0h,0c1h,083h,081h,090h,0d0h,040h,0c7h
	defb 0fdh,0a5h,0d0h,0c1h,020h,069h,06ah,098h
	defb 01ah,03eh,017h,00ah,09ch,085h,05eh,05ch			; tile 1Bh
	defb 048h,00ah,00eh,004h,006h,01ah,018h,08ch
	defb 0f8h,082h,05ch,0f1h,063h,0cdh,0f4h,036h
	defb 000h,003h,001h,040h,061h,040h,000h,045h			; tile 1Ch
	defb 000h,001h,001h,001h,004h,011h,064h,033h
	defb 0fbh,04bh,087h,0cfh,08dh,0e7h,0e6h,0e2h
	defb 0a0h,0f0h,060h,041h,081h,081h,040h,0e0h			; tile 1Dh
	defb 0c0h,0c0h,080h,080h,09dh,0d1h,04fh,0c7h
	defb 0fbh,000h,0d0h,0c1h,020h,069h,06ah,098h
	defb 01ah,03eh,017h,00ah,09ch,085h,05eh,05ch			; tile 1Eh
	defb 048h,00ah,00eh,004h,046h,01ah,058h,00ch
	defb 0f8h,082h,05ch,0f1h,063h,0cdh,0f4h,036h
	defb 08eh,070h,01eh,0beh,0c0h,0bfh,0f5h,0c0h			; tile 1Fh
	defb 0dfh,0c1h,0ebh,0c1h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,028h,000h
	defb 001h,001h,01fh,0c1h,081h,0beh,06fh,000h			; tile 20h
	defb 0ffh,0fch,046h,0fch,000h,0f2h,000h,000h
	defb 002h,000h,002h,007h,002h,007h,00ch,004h
; AC7Ah. 34 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_miller_c1:
	defb 000h,000h,000h,000h,000h,000h,007h,000h			; tile 00h
	defb 000h,03ch,03bh,03bh,07ch,05fh,05fh,07eh
	defb 05bh,059h,07fh,059h,058h,07fh,058h,058h
	defb 000h,000h,000h,000h,000h,000h,083h,082h			; tile 01h
	defb 082h,07eh,081h,081h,02eh,0d1h,0d1h,01ch
	defb 0e3h,0e3h,03ch,0c3h,0c3h,0fch,003h,003h
	defb 000h,000h,000h,0feh,080h,080h,09fh,078h			; tile 02h
	defb 078h,03fh,0dch,0dch,03fh,0dch,0dch,03fh
	defb 0ceh,0ceh,01fh,0eeh,0eeh,01fh,0eeh,0eeh
	defb 000h,000h,004h,004h,000h,006h,082h,080h			; tile 03h
	defb 082h,083h,080h,083h,0c1h,0c2h,0c1h,0c1h
	defb 040h,041h,0c1h,040h,041h,0c1h,040h,041h
	defb 07fh,058h,058h,07fh,04ch,04ch,07fh,06ch			; tile 04h
	defb 06ch,07fh,07ch,07ch,07fh,076h,076h,0ffh
	defb 0d0h,0d0h,0f0h,0cfh,0cfh,078h,0c7h,047h
	defb 0feh,001h,001h,0ffh,000h,000h,0ffh,000h			; tile 05h
	defb 000h,0deh,021h,021h,084h,07bh,07bh,0c0h
	defb 03fh,03fh,0f0h,03fh,00fh,07dh,09fh,082h
	defb 01eh,0e7h,0e7h,09fh,066h,066h,00fh,0f6h			; tile 06h
	defb 0f6h,00fh,0f6h,0f6h,00fh,0f4h,0f4h,04fh
	defb 0f0h,0b0h,0dfh,0e0h,020h,01fh,06eh,0eeh
	defb 0c1h,041h,041h,0c0h,041h,040h,040h,0e0h			; tile 07h
	defb 0e0h,0a0h,050h,050h,091h,060h,061h,0d1h
	defb 028h,029h,0d3h,078h,07bh,092h,0f8h,0fbh
	defb 05fh,0e0h,060h,0b0h,0d7h,0d0h,040h,0a0h			; tile 08h
	defb 000h,000h,0c0h,000h,00bh,08eh,00ch,000h
	defb 0d8h,040h,000h,061h,020h,06ch,008h,00ch
	defb 03ch,0c7h,0c7h,0ffh,082h,082h,03ch,0e3h			; tile 09h
	defb 020h,01eh,032h,012h,01eh,0b3h,012h,05fh
	defb 05bh,05bh,02fh,037h,023h,027h,03dh,0a9h
	defb 0a1h,0e1h,061h,080h,0c0h,080h,014h,018h			; tile 0Ah
	defb 008h,023h,021h,021h,040h,049h,040h,007h
	defb 083h,0a6h,05dh,0ffh,044h,0e6h,0dfh,005h
	defb 03ah,0d8h,0dbh,0fah,008h,00bh,07ah,08ch			; tile 0Bh
	defb 00bh,0fah,08ch,08bh,078h,09ch,099h,0f8h
	defb 01ch,019h,0e9h,01ch,009h,0e9h,01eh,009h
	defb 06fh,01bh,018h,07ch,097h,004h,06fh,0f9h			; tile 0Ch
	defb 071h,036h,0ffh,03ah,03bh,03fh,03ch,01fh
	defb 01bh,018h,00eh,04dh,00dh,04fh,06ch,04ch
	defb 057h,0fch,0b8h,0f7h,0ach,088h,0ffh,0cch			; tile 0Dh
	defb 088h,0fbh,0c6h,004h,0aah,0d7h,045h,009h
	defb 0fch,0ceh,049h,0b4h,096h,0fdh,068h,06ah
	defb 05eh,0f3h,091h,024h,0ffh,0c7h,01dh,0ffh			; tile 0Eh
	defb 0e2h,043h,0bch,0bch,037h,0c8h,0c8h,0dfh
	defb 060h,060h,079h,0b7h,0b7h,07fh,093h,093h
	defb 06dh,09eh,08dh,0ech,0beh,02ch,0c8h,06eh			; tile 0Fh
	defb 048h,08ch,06eh,00ch,08ch,0deh,08ch,01ch
	defb 0beh,01ch,03ch,0feh,03ch,0fch,0feh,0fch
	defb 047h,074h,044h,007h,03ch,004h,027h,01ch			; tile 10h
	defb 004h,027h,03eh,026h,017h,00eh,006h,013h
	defb 00fh,003h,003h,00fh,003h,001h,007h,001h
	defb 0e6h,0feh,0e6h,0e0h,0a2h,0a0h,0e1h,0b1h			; tile 11h
	defb 081h,0c3h,07eh,032h,0beh,06bh,069h,0f2h
	defb 05fh,05dh,0cch,057h,044h,0c0h,068h,040h
	defb 07bh,06dh,04dh,0dbh,07ch,02ch,00dh,0feh			; tile 12h
	defb 0f6h,0e5h,0deh,0deh,0f7h,06ah,06ah,097h
	defb 0fah,072h,007h,08bh,003h,028h,03eh,039h
	defb 0fdh,0feh,0fdh,0f9h,0fch,0f9h,0fah,0fch			; tile 13h
	defb 0fah,0f2h,0f8h,0f2h,0e4h,070h,064h,0c9h
	defb 060h,049h,000h,0c4h,011h,060h,00eh,0e1h
	defb 000h,003h,000h,000h,001h,000h,000h,000h			; tile 14h
	defb 000h,001h,000h,001h,001h,000h,003h,002h
	defb 000h,006h,002h,000h,006h,001h,000h,00fh
	defb 0f7h,0cbh,0cbh,064h,0dfh,043h,030h,0fch			; tile 15h
	defb 030h,00ch,077h,014h,03fh,06fh,020h,01dh
	defb 036h,012h,00fh,01fh,00fh,000h,000h,000h
	defb 0deh,0afh,0a6h,043h,0fdh,0cdh,017h,02bh			; tile 16h
	defb 00bh,07eh,0e3h,042h,08ch,0f2h,070h,0fch
	defb 004h,004h,0e0h,0f8h,0e0h,000h,000h,000h
	defb 004h,0ceh,005h,00eh,098h,00bh,00ch,018h			; tile 17h
	defb 00fh,01ch,030h,017h,019h,030h,01fh,039h
	defb 020h,02fh,033h,060h,03fh,073h,0e0h,07fh
	defb 05fh,0e0h,060h,0b0h,0d7h,0d0h,040h,0a0h			; tile 18h
	defb 000h,000h,0c0h,000h,00bh,08eh,00ch,006h
	defb 0d9h,041h,007h,067h,027h,068h,008h,008h
	defb 03ch,0c7h,0c7h,0ffh,082h,082h,03ch,0e3h			; tile 19h
	defb 020h,01eh,032h,012h,01eh,0b3h,012h,05fh
	defb 05bh,05bh,0afh,0b7h,0a3h,027h,03dh,029h
	defb 0a1h,0e1h,061h,080h,0c0h,080h,014h,018h			; tile 1Ah
	defb 008h,037h,039h,009h,044h,07dh,07ch,003h
	defb 0a3h,082h,05dh,0dfh,044h,0e6h,0dfh,005h
	defb 05fh,0e0h,060h,0b0h,0d7h,0d0h,040h,0a0h			; tile 1Bh
	defb 000h,000h,0c0h,000h,00bh,08eh,00ch,000h
	defb 0d8h,040h,000h,060h,022h,06eh,008h,00eh
	defb 03ch,0c7h,0c7h,0ffh,082h,082h,03ch,0e3h			; tile 1Ch
	defb 020h,01eh,032h,012h,01eh,0b3h,012h,05fh
	defb 05bh,05bh,02fh,0b7h,023h,027h,03dh,029h
	defb 0a1h,0e1h,061h,080h,0c0h,080h,014h,018h			; tile 1Dh
	defb 008h,023h,021h,021h,040h,045h,050h,013h
	defb 08bh,0b2h,05dh,0ffh,044h,0e6h,0dfh,005h
	defb 0e6h,0feh,0e6h,0e0h,0a2h,0a0h,0e1h,0b1h			; tile 1Eh
	defb 081h,0c3h,07eh,032h,0beh,06bh,069h,0f0h
	defb 05fh,05fh,0c8h,05ch,048h,0c0h,060h,040h
	defb 07bh,06dh,04dh,0dbh,07ch,02ch,00dh,0feh			; tile 1Fh
	defb 0f6h,0e5h,0deh,0deh,0f7h,06ah,06ah,017h
	defb 0fah,0f2h,007h,00bh,003h,018h,01eh,019h
	defb 0f3h,0d8h,0d3h,067h,0dbh,043h,036h,0ffh			; tile 20h
	defb 035h,008h,074h,010h,03fh,06fh,020h,01dh
	defb 036h,012h,00fh,01fh,00fh,000h,000h,000h
	defb 0beh,06fh,0a6h,0abh,055h,045h,05fh,0bbh			; tile 21h
	defb 09bh,01eh,033h,012h,08ch,0f2h,070h,0fch
	defb 004h,004h,0e0h,0f8h,0e0h,000h,000h,000h
; AFAAh. 47 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_natasha_c1:
	defb 030h,058h,010h,023h,0b4h,020h,047h,0ebh			; tile 00h
	defb 040h,00fh,0d7h,000h,01fh,0a7h,000h,02eh
	defb 09eh,011h,02ch,09ch,013h,028h,038h,037h
	defb 000h,000h,000h,0ffh,0efh,00fh,0ffh,0ffh			; tile 01h
	defb 000h,0ffh,0ffh,000h,00fh,00fh,0f0h,000h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 007h,005h,005h,0f3h,00ch,00ch,0fch,0ffh			; tile 02h
	defb 003h,0feh,0ffh,001h,0ffh,0ffh,000h,07fh
	defb 07fh,080h,003h,003h,0fch,00fh,00fh,0f0h
	defb 030h,02fh,020h,0c1h,05ah,040h,0e6h,025h			; tile 03h
	defb 024h,021h,0c7h,0c1h,0b6h,0d7h,056h,095h
	defb 0e7h,065h,0c6h,0f6h,036h,0c0h,0f1h,030h
	defb 00fh,07fh,030h,050h,07fh,06fh,040h,07bh			; tile 04h
	defb 070h,052h,07eh,07eh,076h,02fh,029h,070h
	defb 038h,030h,071h,010h,011h,040h,035h,020h
	defb 080h,080h,07fh,0e0h,0e0h,01fh,07fh,0ffh			; tile 05h
	defb 080h,03fh,03fh,000h,01fh,09fh,000h,02fh
	defb 07fh,030h,01fh,03fh,010h,00fh,05fh,080h
	defb 03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh			; tile 06h
	defb 022h,08fh,0cbh,008h,090h,0b5h,010h,060h
	defb 0a0h,0a0h,0c4h,040h,044h,0d0h,058h,043h
	defb 080h,0f3h,070h,008h,0f1h,0f0h,08ch,0f1h			; tile 07h
	defb 0b0h,0bch,0e0h,060h,078h,094h,094h,072h
	defb 0feh,07eh,072h,06eh,06eh,034h,02ah,028h
	defb 044h,024h,023h,051h,03ah,020h,037h,07dh			; tile 08h
	defb 04dh,0f9h,07eh,006h,0ach,0efh,053h,0a7h
	defb 0e7h,058h,0b3h,073h,04ch,0d0h,070h,02fh
	defb 066h,05fh,0a9h,0d6h,0dfh,069h,042h,0bbh			; tile 09h
	defb 03dh,092h,07bh,06dh,022h,0fbh,0ddh,0c6h
	defb 0ffh,039h,0c2h,0ffh,03dh,047h,07fh,0b8h
	defb 0e2h,022h,01ch,09bh,05dh,069h,017h,098h			; tile 0Ah
	defb 0e8h,044h,0cbh,0bbh,079h,0ffh,086h,07fh
	defb 0ffh,080h,070h,0f0h,08fh,030h,0f0h,0cfh
	defb 064h,09ah,018h,086h,07ah,07ah,032h,0feh			; tile 0Bh
	defb 0ceh,0fah,0ffh,006h,09ah,09eh,066h,01ah
	defb 01eh,0e6h,030h,03ch,0cch,075h,07bh,089h
	defb 058h,0f8h,027h,069h,0b9h,016h,06dh,09dh			; tile 0Ch
	defb 012h,076h,08eh,009h,033h,04fh,00ch,03bh
	defb 017h,014h,039h,01fh,01eh,01dh,00bh,00ah
	defb 0c2h,0fah,03dh,0c1h,0f9h,03eh,0dfh,0f2h			; tile 0Dh
	defb 020h,0d7h,0e4h,024h,0f1h,0feh,010h,0fbh
	defb 0feh,00ah,0fdh,0ffh,003h,0eeh,0e7h,011h
	defb 038h,0f8h,0c7h,038h,0f8h,0c7h,0ddh,03dh			; tile 0Eh
	defb 022h,03fh,05fh,040h,06fh,09fh,090h,0ffh
	defb 00fh,000h,0ffh,00fh,000h,0dfh,03fh,020h
	defb 065h,07bh,099h,0edh,0f3h,011h,0cdh,0f6h			; tile 0Fh
	defb 034h,0ddh,0eah,028h,09ch,0eah,068h,03ch
	defb 0dah,0d8h,038h,0deh,0d8h,038h,0d4h,0d0h
	defb 01eh,00dh,00dh,01eh,045h,005h,08eh,0c1h			; tile 10h
	defb 081h,006h,0c9h,009h,082h,095h,085h,006h
	defb 033h,003h,007h,032h,006h,02bh,033h,02bh
	defb 0dfh,0cch,02ch,0a3h,0e8h,062h,038h,0dfh			; tile 11h
	defb 0c7h,017h,0efh,0e8h,01fh,0f0h,0f0h,08fh
	defb 0ffh,07fh,044h,0fbh,0b8h,0a4h,07ch,05bh
	defb 0f6h,0cfh,0c9h,01ah,037h,095h,0d0h,0efh			; tile 12h
	defb 02fh,024h,0dfh,0dbh,0edh,07eh,072h,0d9h
	defb 0feh,0e6h,0c0h,0bfh,0bfh,001h,03eh,0feh
	defb 038h,0d0h,0d0h,030h,0c8h,0c0h,072h,08ah			; tile 13h
	defb 082h,0e1h,010h,000h,0e0h,030h,020h,0c2h
	defb 071h,040h,0a4h,077h,024h,066h,0f3h,062h
	defb 0c9h,00dh,0c9h,0bch,032h,0bch,094h,0e2h			; tile 14h
	defb 09ch,0e4h,0c0h,0fch,08ch,040h,03ch,0c4h
	defb 000h,07ch,0e7h,001h,07fh,0c1h,0c0h,0dfh
	defb 0c7h,0b7h,0b8h,0e8h,0d8h,0d7h,038h,027h			; tile 15h
	defb 027h,01fh,013h,013h,000h,01fh,000h,000h
	defb 00ch,000h,000h,027h,000h,087h,097h,087h
	defb 0e6h,0f9h,018h,0cdh,0f3h,031h,01bh,0e6h			; tile 16h
	defb 0e2h,0f5h,08eh,084h,00bh,0fdh,009h,036h
	defb 0ffh,036h,0ech,0feh,0ech,0fdh,0f0h,0f1h
	defb 0ech,0afh,0ach,0cch,02bh,008h,0deh,063h			; tile 17h
	defb 052h,087h,0cfh,08fh,0c6h,08bh,0eah,04bh
	defb 017h,067h,08bh,01dh,0cdh,089h,00fh,0cfh
	defb 00fh,07fh,030h,050h,07fh,06fh,040h,07bh			; tile 18h
	defb 070h,052h,07eh,07eh,076h,02fh,029h,070h
	defb 038h,030h,071h,012h,010h,043h,034h,020h
	defb 080h,080h,07fh,0e0h,0e0h,01fh,07fh,0ffh			; tile 19h
	defb 080h,03fh,03fh,000h,01fh,09fh,000h,02fh
	defb 07fh,030h,01fh,03fh,010h,08fh,09fh,080h
	defb 03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh			; tile 1Ah
	defb 022h,08fh,0cbh,008h,090h,0b5h,010h,060h
	defb 0a0h,0a0h,0c8h,05eh,04ch,0cah,047h,046h
	defb 040h,020h,020h,051h,03ah,020h,037h,07dh			; tile 1Bh
	defb 04dh,0f9h,07eh,006h,0ach,0efh,053h,0a7h
	defb 0e7h,058h,0b3h,073h,04ch,0d0h,070h,02fh
	defb 006h,01fh,009h,0d6h,0dfh,069h,042h,0bbh			; tile 1Ch
	defb 03dh,092h,07bh,06dh,022h,0fbh,0ddh,0c6h
	defb 0ffh,039h,0c2h,0ffh,03dh,047h,07fh,0b8h
	defb 0e0h,020h,000h,09bh,05dh,069h,017h,098h			; tile 1Dh
	defb 0e8h,044h,0cbh,0bbh,079h,0ffh,086h,07fh
	defb 0ffh,080h,070h,0f0h,08fh,030h,0f0h,0cfh
	defb 00fh,07fh,030h,050h,07fh,06fh,040h,07bh			; tile 1Eh
	defb 070h,052h,07eh,07eh,076h,02fh,029h,070h
	defb 038h,030h,070h,010h,010h,040h,034h,022h
	defb 080h,080h,07fh,0e0h,0e0h,01fh,07fh,0ffh			; tile 1Fh
	defb 080h,03fh,03fh,000h,01fh,09fh,000h,02fh
	defb 07fh,030h,01fh,03fh,010h,08fh,05fh,080h
	defb 03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh			; tile 20h
	defb 022h,08fh,0cbh,008h,090h,0b5h,010h,060h
	defb 0a0h,0a0h,0c0h,040h,040h,0c2h,040h,05ah
	defb 044h,025h,022h,051h,03ah,020h,037h,07dh			; tile 21h
	defb 04dh,0f9h,07eh,006h,0ach,0efh,053h,0a7h
	defb 0e7h,058h,0b3h,073h,04ch,0d0h,070h,02fh
	defb 066h,05fh,029h,0d6h,0dfh,069h,042h,0bbh			; tile 22h
	defb 03dh,092h,07bh,06dh,022h,0fbh,0ddh,0c6h
	defb 0ffh,039h,0c2h,0ffh,03dh,047h,07fh,0b8h
	defb 0ech,02eh,014h,09bh,05dh,069h,017h,098h			; tile 23h
	defb 0e8h,044h,0cbh,0bbh,079h,0ffh,086h,07fh
	defb 0ffh,080h,070h,0f0h,08fh,030h,0f0h,0cfh
	defb 0dfh,0cch,02ch,0a4h,0e0h,067h,030h,0c8h			; tile 24h
	defb 0c0h,01fh,0e7h,0e7h,017h,0efh,0e8h,09ch
	defb 0fbh,07bh,047h,0ffh,0b7h,0a0h,07fh,058h
	defb 0f6h,0cfh,0c9h,09ah,037h,095h,050h,06fh			; tile 25h
	defb 06fh,0a4h,0ffh,0dbh,0adh,0deh,052h,079h
	defb 0beh,0a6h,0e0h,0dfh,0dfh,0c1h,03eh,03eh
	defb 00fh,07fh,030h,050h,07fh,06fh,040h,07bh			; tile 26h
	defb 070h,052h,07eh,07eh,076h,02fh,029h,070h
	defb 038h,030h,070h,010h,010h,042h,034h,020h
	defb 046h,025h,020h,051h,03ah,020h,037h,07dh			; tile 27h
	defb 04dh,0f9h,07eh,006h,0ach,0efh,053h,0a7h
	defb 0e7h,058h,0b3h,073h,04ch,0d0h,070h,02fh
	defb 03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh			; tile 28h
	defb 022h,08fh,0cbh,008h,090h,0b5h,010h,060h
	defb 0a0h,0a0h,0c0h,040h,040h,0dah,040h,042h
	defb 0fch,02eh,004h,09bh,05dh,069h,017h,098h			; tile 29h
	defb 0e8h,044h,0cbh,0bbh,079h,0ffh,086h,07fh
	defb 0ffh,080h,070h,0f0h,08fh,030h,0f0h,0cfh
	defb 080h,080h,07fh,0e0h,0e0h,01fh,07fh,0ffh			; tile 2Ah
	defb 080h,03fh,03fh,000h,01fh,09fh,000h,02fh
	defb 07fh,030h,01fh,03fh,010h,08fh,05fh,000h
	defb 03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh			; tile 2Bh
	defb 022h,08fh,0cbh,008h,090h,0b5h,010h,060h
	defb 0a0h,0a0h,0c4h,040h,044h,0d3h,058h,040h
	defb 047h,024h,020h,051h,03ah,020h,037h,07dh			; tile 2Ch
	defb 04dh,0f9h,07eh,006h,0ach,0efh,053h,0a7h
	defb 0e7h,058h,0b3h,073h,04ch,0d0h,070h,02fh
	defb 0e6h,05fh,029h,0d6h,0dfh,069h,042h,0bbh			; tile 2Dh
	defb 03dh,092h,07bh,06dh,022h,0fbh,0ddh,0c6h
	defb 0ffh,039h,0c2h,0ffh,03dh,047h,07fh,0b8h
	defb 0feh,022h,000h,09bh,05dh,069h,017h,098h			; tile 2Eh
	defb 0e8h,044h,0cbh,0bbh,079h,0ffh,086h,07fh
	defb 0ffh,080h,070h,0f0h,08fh,030h,0f0h,0cfh
; B412h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_big_boss_c1:
	defb 002h,001h,001h,000h,000h,000h,000h,000h			; tile 00h
	defb 001h,001h,002h,002h,004h,004h,008h,008h
; B422h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_big_boss_c2:
	defb 0e9h,016h,040h,0bfh,000h,0ffh,003h,0ffh			; tile 00h
	defb 08fh,07fh,0beh,0beh,0f0h,0f0h,000h,000h
; B432h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_big_boss_c3:
	defb 080h,058h,080h,000h,001h,061h,001h,0c1h			; tile 00h
	defb 003h,003h,007h,007h,00eh,00eh,01ch,01ch
; B442h. 26 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_big_boss_c4:
	defb 06fh,057h,050h,05fh,032h,032h,0aeh,0ffh			; tile 00h
	defb 0f1h,08dh,07fh,072h,0b5h,06eh,06ah,00fh
	defb 0f8h,008h,05fh,0feh,062h,0e2h,09fh,09dh
	defb 0aeh,0f3h,052h,0b8h,0c6h,045h,03ah,0ceh			; tile 01h
	defb 0c1h,074h,093h,083h,0c7h,0a8h,028h,0dch
	defb 034h,013h,069h,0bah,0b6h,09bh,07dh,024h
	defb 0fch,07fh,003h,04ch,07fh,0b3h,07fh,0a0h			; tile 02h
	defb 0a0h,0fdh,07eh,042h,04eh,07fh,0b1h,0a0h
	defb 0d1h,041h,0e0h,008h,000h,040h,042h,080h
	defb 0deh,023h,022h,0fah,005h,004h,0e5h,01bh			; tile 03h
	defb 01bh,0ffh,0c1h,0c1h,0ffh,062h,062h,07fh
	defb 0afh,0afh,0bdh,0d7h,0d5h,0beh,0c7h,0c6h
	defb 04eh,0fbh,04bh,073h,09dh,00dh,04dh,0f6h			; tile 04h
	defb 072h,01eh,012h,010h,005h,000h,000h,001h
	defb 071h,001h,040h,081h,000h,080h,081h,080h
	defb 0ceh,0f2h,071h,07ch,08ch,002h,0f0h,0d8h			; tile 05h
	defb 0c8h,021h,079h,091h,0f3h,0dfh,053h,0aeh
	defb 07fh,06eh,0e8h,0b6h,0a0h,0fch,0dbh,0d8h
	defb 00bh,005h,005h,033h,02eh,02ch,07dh,07bh			; tile 06h
	defb 07ah,08fh,0d4h,094h,001h,003h,001h,001h
	defb 025h,009h,096h,05bh,076h,0ceh,083h,03bh
	defb 05ah,0e7h,026h,063h,0ffh,0dfh,013h,0fdh			; tile 07h
	defb 0edh,0abh,0efh,057h,083h,065h,07dh,0c5h
	defb 0f6h,0fah,0ach,07fh,073h,035h,04eh,0cah
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 08h
	defb 000h,000h,001h,000h,001h,002h,000h,007h
	defb 04dh,005h,033h,05fh,00fh,07bh,06dh,065h
	defb 0fbh,0ddh,0ddh,05fh,0efh,069h,06ch,0ffh			; tile 09h
	defb 05eh,06fh,0fah,05ah,06eh,0f9h,059h,0deh
	defb 0a1h,0a1h,0dfh,023h,023h,0e7h,079h,019h
	defb 036h,0fch,039h,09ch,0fah,09bh,051h,0b3h			; tile 0Ah
	defb 02eh,07ah,0cfh,045h,03ch,0e6h,0e3h,098h
	defb 0bch,07fh,027h,0bfh,0d9h,097h,0ddh,0e9h
	defb 075h,01eh,09ah,0b5h,0eeh,06ah,0b8h,0eah			; tile 0Bh
	defb 067h,068h,01ah,097h,056h,074h,0e9h,0cah
	defb 0ech,0f5h,0e4h,09ah,09bh,0fbh,057h,014h
	defb 077h,069h,069h,03dh,063h,023h,03fh,033h			; tile 0Ch
	defb 031h,01eh,033h,010h,01ah,01fh,01ch,009h
	defb 01fh,00fh,00dh,01bh,00ah,006h,01bh,001h
	defb 02dh,0beh,0d2h,013h,09ch,0ech,089h,079h			; tile 0Dh
	defb 079h,073h,057h,055h,003h,09fh,007h,006h
	defb 0bdh,009h,080h,0f7h,0a4h,0c0h,026h,000h
	defb 0ebh,0ach,094h,093h,0fch,0ach,08bh,0fdh			; tile 0Eh
	defb 0d5h,027h,0fch,068h,05ah,097h,0b5h,06dh
	defb 0eah,09ah,07fh,05dh,00ch,01eh,0cch,045h
	defb 0bch,0d4h,053h,0f2h,02ah,02dh,0f8h,008h			; tile 0Fh
	defb 007h,0e4h,0b4h,0bbh,0f0h,0d0h,0cfh,0e8h
	defb 068h,057h,024h,0a4h,0dbh,0d0h,0d0h,02fh
	defb 005h,00eh,006h,007h,00ch,005h,006h,00ch			; tile 10h
	defb 004h,001h,004h,005h,006h,004h,002h,006h
	defb 006h,000h,002h,000h,006h,001h,000h,003h
	defb 080h,048h,080h,02fh,03eh,036h,000h,066h			; tile 11h
	defb 000h,00ah,01dh,015h,01eh,02fh,00fh,004h
	defb 069h,000h,0c0h,0ffh,04ah,0fbh,0f2h,032h
	defb 01dh,045h,016h,04eh,086h,08dh,002h,066h			; tile 12h
	defb 005h,0abh,0b9h,058h,07eh,03eh,0b5h,025h
	defb 0deh,01bh,04ah,0beh,035h,03ah,0fah,0c5h
	defb 020h,0a0h,0dfh,080h,080h,07fh,000h,000h			; tile 13h
	defb 0ffh,000h,000h,0ffh,001h,000h,0ffh,001h
	defb 000h,0ffh,082h,000h,0beh,06ch,000h,0fch
	defb 079h,040h,080h,0b3h,02dh,0dah,0ffh,071h			; tile 14h
	defb 08eh,0eeh,02ah,0d5h,065h,020h,05fh,079h
	defb 000h,07fh,03fh,000h,03fh,000h,000h,000h
	defb 00bh,005h,005h,033h,02eh,02ch,07dh,07bh			; tile 15h
	defb 07ah,08fh,0d4h,094h,001h,003h,001h,019h
	defb 03dh,019h,02ch,0d7h,014h,010h,07bh,011h
	defb 006h,084h,001h,09ch,0fah,09bh,051h,0b3h			; tile 16h
	defb 02eh,07ah,0cfh,045h,03ch,0e6h,0e3h,098h
	defb 0bch,07fh,027h,0bfh,0d9h,097h,0ddh,0e9h
	defb 00bh,005h,005h,033h,02eh,02ch,07dh,07bh			; tile 17h
	defb 07ah,08fh,0d4h,094h,001h,003h,001h,005h
	defb 011h,02dh,0d6h,067h,04ah,0eeh,08bh,033h
	defb 080h,048h,080h,02fh,03eh,036h,000h,060h			; tile 18h
	defb 000h,000h,010h,000h,03ah,02eh,025h,01dh
	defb 07bh,01ah,0c0h,0f1h,040h,0fbh,0f2h,032h
	defb 01dh,045h,016h,04eh,086h,08dh,002h,066h			; tile 19h
	defb 005h,06bh,0b9h,018h,0feh,0beh,035h,0a5h
	defb 05eh,01bh,04ah,0beh,035h,03ah,0fah,0c5h
; B6B2h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_face_grey_fox_c1:
	defb 0feh,0fbh,07fh,0fbh,03fh,03dh,0cfh,07dh			; tile 00h
	defb 0efh,07dh,0dfh,0fdh,0bdh,0fah,0fch,0ebh
	defb 0d8h,0fch,0c0h,0fch,0e0h,078h,0e0h,070h			; tile 01h
	defb 0c0h,061h,080h,043h,081h,0c3h,001h,083h
	defb 0fch,05eh,0e8h,0fch,000h,0f8h,000h,0f0h			; tile 02h
	defb 000h,000h,000h,000h,000h,011h,000h,023h
; B6E2h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_grey_fox_c4:
	defb 000h,070h,030h,041h,084h,000h,000h,099h			; tile 00h
	defb 018h,000h,00bh,001h,020h,057h,001h,040h
	defb 0b1h,02fh,000h,0d1h,03fh,030h,0d1h,06eh
	defb 080h,047h,001h,004h,011h,000h,024h,010h			; tile 01h
	defb 010h,024h,041h,001h,024h,00bh,0d0h,002h
	defb 021h,0fch,000h,020h,0dfh,000h,017h,0ech
	defb 000h,030h,000h,000h,091h,000h,000h,043h			; tile 02h
	defb 000h,000h,0b0h,010h,000h,0cch,084h,000h
	defb 07bh,0c2h,000h,0e5h,019h,0d0h,02fh,02eh
; B72Ah. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_grey_fox_c7:
	defb 001h,000h,000h,001h,000h,000h,000h,001h			; tile 00h
	defb 000h,003h,003h,003h,004h,006h,006h,00ah
	defb 00eh,00eh,014h,01ch,01ch,03ch,03ch,03ch
	defb 002h,005h,003h,005h,00bh,007h,00bh,013h			; tile 01h
	defb 00fh,01bh,007h,017h,016h,02eh,01eh,00ch
	defb 05ch,01ch,019h,0b9h,039h,031h,073h,073h
; B75Ah. 25 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_face_grey_fox_c9:
	defb 020h,07ch,020h,011h,07fh,011h,081h,0a5h			; tile 00h
	defb 081h,0c6h,05eh,046h,06ch,0bch,02ch,001h
	defb 062h,000h,002h,09ch,000h,011h,093h,011h
	defb 019h,0dfh,065h,0beh,0afh,0c6h,06fh,07fh			; tile 01h
	defb 0afh,0c7h,0e2h,042h,003h,085h,001h,000h
	defb 013h,000h,000h,001h,000h,080h,090h,080h
	defb 0fbh,09fh,09bh,077h,0ffh,077h,0bch,0ffh			; tile 02h
	defb 0bch,070h,0fch,070h,060h,0f8h,060h,000h
	defb 0e2h,000h,040h,0c0h,040h,0e0h,030h,020h
	defb 0fbh,0eeh,0e4h,0c5h,0bfh,0bah,008h,0f4h			; tile 03h
	defb 007h,000h,00fh,003h,003h,006h,002h,005h
	defb 01eh,004h,007h,0a6h,006h,030h,063h,0b1h
	defb 08ch,05dh,00ch,048h,094h,080h,084h,0cah			; tile 04h
	defb 040h,060h,064h,0a0h,0a1h,0b5h,041h,083h
	defb 092h,062h,033h,0f1h,0d1h,055h,067h,0a2h
	defb 000h,048h,010h,06ch,0b6h,014h,0e0h,055h			; tile 05h
	defb 000h,01eh,0adh,0ech,02fh,037h,0d6h,02eh
	defb 0beh,0ddh,0feh,032h,001h,0e8h,0b6h,097h
	defb 0e8h,07bh,068h,0f4h,0fdh,074h,0feh,0efh			; tile 06h
	defb 06eh,0bfh,0e7h,027h,0ffh,062h,062h,053h
	defb 0feh,06eh,0cbh,0efh,0f7h,0dbh,0fdh,0e9h
	defb 0fbh,0cfh,0cbh,01eh,071h,011h,0ebh,095h			; tile 07h
	defb 094h,032h,0fch,03dh,0bdh,0e1h,0a2h,0ffh
	defb 0dfh,0d9h,09fh,07fh,01fh,086h,07fh,006h
	defb 07fh,0d4h,090h,0bch,09fh,05ah,0bdh,0fah			; tile 08h
	defb 07ah,0fdh,0bah,03ah,0fdh,0f2h,0f2h,0fbh
	defb 0f4h,0f4h,073h,0edh,06dh,0f7h,0e9h,0e9h
	defb 0f5h,0dfh,0dah,067h,076h,07ah,034h,02fh			; tile 09h
	defb 02ch,01ch,026h,004h,015h,02fh,004h,023h
	defb 03fh,020h,010h,01ch,017h,015h,01dh,013h
	defb 0fdh,047h,045h,071h,0adh,0adh,0c4h,0f2h			; tile 0Ah
	defb 0c0h,002h,0c7h,002h,01eh,005h,005h,01fh
	defb 0beh,09eh,0bfh,0efh,0afh,045h,0bbh,021h
	defb 0c0h,0bfh,080h,0e0h,0d7h,0c0h,0f9h,0ebh			; tile 0Bh
	defb 0e9h,07ch,0f5h,074h,07eh,0f3h,072h,03eh
	defb 0fbh,0bah,0beh,07bh,07ah,0feh,07bh,07ah
	defb 077h,089h,009h,0e7h,099h,099h,0c7h,079h			; tile 0Ch
	defb 079h,0c6h,07bh,07ah,0eeh,093h,092h,06ch
	defb 0b7h,034h,07ch,0e6h,064h,09ch,0f6h,094h
	defb 00ah,007h,002h,00ch,006h,004h,005h,007h			; tile 0Dh
	defb 005h,000h,007h,001h,004h,007h,004h,002h
	defb 002h,002h,002h,003h,002h,002h,003h,002h
	defb 002h,065h,000h,001h,003h,001h,0beh,0cfh			; tile 0Eh
	defb 04eh,0e1h,0ffh,061h,001h,001h,001h,000h
	defb 000h,000h,000h,0f3h,000h,0afh,0b3h,0d3h
	defb 047h,078h,0b8h,023h,07fh,0e3h,0c0h,061h			; tile 0Fh
	defb 040h,000h,040h,000h,000h,000h,000h,000h
	defb 004h,000h,000h,002h,000h,000h,001h,000h
	defb 019h,0dfh,065h,0beh,0afh,0c6h,06fh,07fh			; tile 10h
	defb 0afh,0c7h,0e2h,042h,003h,085h,001h,000h
	defb 013h,000h,000h,001h,000h,088h,098h,088h
	defb 0fbh,0eeh,0e4h,0c5h,0bfh,0bah,008h,0f4h			; tile 11h
	defb 007h,000h,00fh,003h,003h,006h,002h,005h
	defb 01eh,004h,067h,0f6h,066h,0b0h,0dbh,0d1h
	defb 018h,04ch,008h,060h,0b0h,020h,0e0h,055h			; tile 12h
	defb 000h,01eh,0adh,0ech,02fh,037h,0d6h,02eh
	defb 0beh,0ddh,0feh,032h,001h,0e8h,0b6h,097h
	defb 0e8h,07ah,068h,0f4h,0fdh,074h,0feh,0efh			; tile 13h
	defb 06eh,0bfh,0e7h,027h,0ffh,062h,062h,053h
	defb 0feh,06eh,0cbh,0efh,0f7h,0dbh,0fdh,0e9h
	defb 003h,01fh,003h,01eh,071h,011h,0ebh,095h			; tile 14h
	defb 094h,032h,0fch,03dh,0bdh,0e1h,0a2h,0ffh
	defb 0dfh,0d9h,09fh,07fh,01fh,086h,07fh,006h
	defb 0fbh,0eeh,0e4h,0c5h,0bfh,0bah,008h,0f4h			; tile 15h
	defb 007h,000h,00fh,003h,003h,006h,002h,005h
	defb 01eh,004h,027h,046h,026h,010h,083h,071h
	defb 004h,050h,00ch,06ch,0b6h,014h,0e0h,055h			; tile 16h
	defb 000h,01eh,0adh,0ech,02fh,037h,0d6h,02eh
	defb 0beh,0ddh,0feh,032h,001h,0e8h,0b6h,097h
	defb 00ah,007h,002h,00ch,004h,004h,004h,007h			; tile 17h
	defb 004h,000h,007h,001h,004h,006h,004h,002h
	defb 002h,002h,002h,003h,002h,002h,003h,002h
	defb 002h,065h,000h,039h,003h,039h,000h,000h			; tile 18h
	defb 000h,079h,0dfh,099h,0c0h,0bfh,080h,000h
	defb 000h,000h,000h,083h,000h,0afh,0b3h,0d3h
; B9B2h. Color-set table of the two lists below.
color_sets_natasha:
	defw tile_colors_natasha_00, tile_colors_natasha_01, tile_colors_natasha_02, tile_colors_natasha_03
; B9BAh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_natasha_00:
	defb 003h,0cfh
; B9BCh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_natasha_01:
	defb 002h,037h,08bh,0cfh
; B9C0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_natasha_02:
	defb 002h,038h,0bch,0efh
; B9C4h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_natasha_03:
	defb 003h,078h,0bch,0efh
; B9C8h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. natasha_lies_load draws it.
tile_list_natasha_lies:
	defb 043h,000h,01bh			; 3 tiles, 2 bitplanes, cell 0/27
	defw tiles_natasha_lies_1b
	defb 083h,001h,01eh			; 3 tiles, 3 bitplanes, cell 0/30
	defw tiles_natasha_lies_1e
	defb 081h,002h,021h			; 1 tile, 3 bitplanes, cell 1/1
	defw tiles_natasha_lies_21
	defb 0ffh
; B9D8h. Cell codes of a 3 by 3 grid. natasha_lies_grid places it at (88h, 94h).
natasha_lies_cells:
	defb 000h,01eh,021h
	defb 01bh,01fh,020h
	defb 01ch,01dh,000h
; B9E1h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. natasha_sits_load draws it.
tile_list_natasha_sits:
	defb 084h,003h,001h			; 4 tiles, 3 bitplanes, cell 0/1
	defw tiles_natasha_sits_01
	defb 0ffh
; B9E7h. Cell codes of a 2 by 2 grid. natasha_sits_cells draws it at (68h, 37h).
natasha_sits_cells:
	defb 001h,002h
	defb 003h,004h
; B9EBh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_natasha_lies_1b:
	defb 000h,000h,000h,000h,000h,000h,001h,001h			; tile 00h
	defb 002h,003h,005h,006h,006h,005h,00bh,00dh
	defb 00fh,00bh,01fh,01fh,02fh,037h,03dh,02dh			; tile 01h
	defb 01bh,01ah,002h,003h,006h,005h,007h,007h
	defb 0ech,09ch,078h,098h,0b0h,070h,0e0h,0e0h			; tile 02h
	defb 040h,0c0h,0c0h,040h,080h,080h,000h,000h
; BA1Bh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_natasha_lies_1e:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,0c1h,0c1h,0c1h,0a1h,061h,0e1h,06ch
	defb 0adh,0ech,0a0h,0dah,0f7h,053h,06bh,07ch
	defb 022h,03dh,037h,011h,016h,01fh,065h,07eh			; tile 01h
	defb 077h,082h,0ffh,0d3h,001h,0ffh,089h,061h
	defb 0ffh,065h,0c3h,0ffh,0dbh,086h,0feh,0a6h
	defb 046h,05ah,0beh,0c6h,0c8h,0bah,0ceh,050h			; tile 02h
	defb 0eah,09fh,070h,0ddh,03fh,0f2h,03fh,0dfh
	defb 0cah,0dfh,00ch,008h,00ch,008h,000h,008h
; BA63h. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_natasha_lies_21:
	defb 000h,000h,000h,070h,070h,070h,0b8h,088h			; tile 00h
	defb 0d8h,038h,0c8h,0c8h,018h,028h,0e8h,058h
	defb 0a8h,058h,03ch,0c4h,03ch,0e4h,0d4h,02ch
; BA7Bh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_natasha_sits_01:
	defb 000h,000h,000h,001h,001h,001h,002h,003h			; tile 00h
	defb 003h,003h,003h,003h,007h,007h,005h,00fh
	defb 00dh,009h,013h,011h,01fh,00eh,00ch,00fh
	defb 0e0h,0e0h,0e0h,030h,010h,0f0h,010h,0d0h			; tile 01h
	defb 0f0h,028h,008h,0d8h,0fch,02ch,0b4h,0eeh
	defb 0deh,0e2h,0dah,03eh,04ah,03fh,01fh,0d1h
	defb 01fh,01bh,01bh,01fh,012h,012h,01fh,012h			; tile 02h
	defb 01bh,01fh,016h,017h,02fh,026h,036h,07dh
	defb 04ch,06eh,07fh,079h,07dh,00fh,00fh,00fh
	defb 0ffh,0e7h,0e5h,0ffh,043h,05bh,0ffh,061h			; tile 03h
	defb 06dh,0ffh,073h,073h,0ffh,07fh,07fh,0feh
	defb 0feh,0feh,0e0h,0e0h,0e0h,080h,080h,080h
; BADBh. 128 kanji of 1 bitplane (8 bytes each). glyphs_y40 draws them at Y 40h.
; An F8h text byte takes the next byte as the index. The character is the comment.
glyphs_kanji:
	defb %00010000			; 左
	defb %00010000
	defb %01111111
	defb %00010000
	defb %00101110
	defb %00100100
	defb %01000100
	defb %01011111
	defb %00101010			; 供
	defb %00101010
	defb %01011111
	defb %11001010
	defb %01011111
	defb %01001000
	defb %01001010
	defb %01010001
	defb %00001000			; 意
	defb %00111110
	defb %00010100
	defb %01111111
	defb %00011100
	defb %00011101
	defb %01010000
	defb %01001111
	defb %00000000			; 以
	defb %01000100
	defb %01010100
	defb %01001100
	defb %01100100
	defb %01001100
	defb %10010010
	defb %00100001
	defb %00010000			; 右
	defb %00010000
	defb %01111111
	defb %00010000
	defb %00111111
	defb %00110001
	defb %01010001
	defb %01011111
	defb %00001000			; 央
	defb %00001000
	defb %00111110
	defb %00101010
	defb %01111111
	defb %00010100
	defb %00100010
	defb %01000001
	defb %00001000			; 音
	defb %00111110
	defb %00010100
	defb %01111111
	defb %00100010
	defb %00111110
	defb %00100010
	defb %00111110
	defb %00000000			; 下
	defb %01111111
	defb %00001000
	defb %00001100
	defb %00001010
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00000000			; 化
	defb %00101000
	defb %00101011
	defb %01001110
	defb %10101000
	defb %00101000
	defb %00101001
	defb %00100111
	defb %00001000			; 火
	defb %01001001
	defb %00101010
	defb %00001000
	defb %00001000
	defb %00010100
	defb %00100010
	defb %01000001
	defb %01111110			; 画
	defb %00001000
	defb %10111101
	defb %10111101
	defb %10111101
	defb %10111101
	defb %10000001
	defb %11111111
	defb %00001000			; 会
	defb %00010100
	defb %00111110
	defb %01000001
	defb %00111110
	defb %00010000
	defb %00100010
	defb %00111110
	defb %00111110			; 界
	defb %00111110
	defb %00111110
	defb %00011100
	defb %00110110
	defb %01010101
	defb %00010100
	defb %00101100
	defb %00100100			; 外
	defb %00111100
	defb %01001100
	defb %00110110
	defb %00010101
	defb %00100100
	defb %00100100
	defb %01000100
	defb %00111100			; 各
	defb %00100100
	defb %01101000
	defb %00011000
	defb %01100110
	defb %10111101
	defb %00100100
	defb %00111100
	defb %00101010			; 学
	defb %01111111
	defb %01000001
	defb %00111110
	defb %00001100
	defb %01111111
	defb %00001000
	defb %00011000
	defb %00000000			; 分
	defb %00011000
	defb %00100100
	defb %01000010
	defb %10111101
	defb %00010100
	defb %00100100
	defb %01001100
	defb %00011100			; 危
	defb %00100100
	defb %01111111
	defb %01011110
	defb %01010010
	defb %01010100
	defb %01010001
	defb %10001111
	defb %00001000			; 兵
	defb %00010000
	defb %00111110
	defb %00100100
	defb %00100100
	defb %01111111
	defb %00010100
	defb %00100010
	defb %00100000			; 気
	defb %00111110
	defb %01000000
	defb %00111110
	defb %00000010
	defb %00101010
	defb %00010010
	defb %01101001
	defb %01001000			; 救
	defb %01011111
	defb %11110010
	defb %01101010
	defb %11011010
	defb %01100100
	defb %11010110
	defb %01001001
	defb %00010100			; 基
	defb %00111110
	defb %00011100
	defb %00011100
	defb %01111111
	defb %00101010
	defb %01011101
	defb %00111110
	defb %01111111			; 軍
	defb %01001001
	defb %01111111
	defb %00111110
	defb %00111110
	defb %00001000
	defb %01111111
	defb %00001000
	defb %00100010			; 計
	defb %00000010
	defb %01110010
	defb %00100111
	defb %01100010
	defb %00000010
	defb %01110010
	defb %01110010
	defb %00111110			; 見
	defb %00100010
	defb %00111110
	defb %00100010
	defb %00111110
	defb %00111110
	defb %00010101
	defb %01100111
	defb %00001000			; 言
	defb %01111111
	defb %00011100
	defb %00011100
	defb %00000000
	defb %00111110
	defb %00100010
	defb %00111110
	defb %00001001			; 者
	defb %00111110
	defb %00001100
	defb %01111111
	defb %00011000
	defb %00101110
	defb %01001110
	defb %00001110
	defb %00011000			; 合
	defb %00100100
	defb %01000010
	defb %10111101
	defb %00000000
	defb %01111110
	defb %01000010
	defb %01111110
	defb %00011000			; 今
	defb %00100100
	defb %01011010
	defb %10000001
	defb %01111110
	defb %00000010
	defb %00000100
	defb %00111000
	defb %01111111			; 園
	defb %01001001
	defb %01111111
	defb %01001001
	defb %01011101
	defb %01101011
	defb %01001001
	defb %01111111
	defb %00001000			; 空
	defb %01111111
	defb %01010101
	defb %00100100
	defb %01000011
	defb %00111110
	defb %00001000
	defb %01111111
	defb %00101000			; 作
	defb %00101000
	defb %01011111
	defb %11100100
	defb %01000110
	defb %01000100
	defb %01000110
	defb %01000100
	defb %00000000			; 止
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00101110
	defb %00101000
	defb %00101000
	defb %01111111
	defb %00000000			; 私
	defb %01110100
	defb %00100100
	defb %11110100
	defb %00101000
	defb %01111010
	defb %10101001
	defb %00101111
	defb %00101000			; 司
	defb %00101111
	defb %01111000
	defb %00101111
	defb %00110000
	defb %01101111
	defb %00101111
	defb %00101111
	defb %00000000			; 士
	defb %00001000
	defb %00001000
	defb %01111111
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00111110
	defb %00000000			; 死
	defb %01111111
	defb %00010100
	defb %00111101
	defb %01101110
	defb %00010100
	defb %00100101
	defb %01000011
	defb %00000000			; 次
	defb %00001000
	defb %01001111
	defb %00010101
	defb %00000100
	defb %00101100
	defb %01001010
	defb %00010001
	defb %00001000			; 事
	defb %01111111
	defb %00101010
	defb %00111110
	defb %01111111
	defb %00111110
	defb %00001000
	defb %00011000
	defb %00001000			; 自
	defb %00111110
	defb %00100010
	defb %00111110
	defb %00100010
	defb %00111110
	defb %00100010
	defb %00111110
	defb %00000100			; 時
	defb %11111111
	defb %10100100
	defb %11111111
	defb %10100010
	defb %10111111
	defb %11101010
	defb %00000110
	defb %10000100			; 治
	defb %01001000
	defb %00010001
	defb %11011111
	defb %00000000
	defb %00011110
	defb %01010010
	defb %10011110
	defb %00001000			; 室
	defb %01111111
	defb %01011101
	defb %00010000
	defb %00111110
	defb %00111110
	defb %00001000
	defb %01111111
	defb %00100010			; 社
	defb %01110010
	defb %00010010
	defb %00100111
	defb %01110010
	defb %00100010
	defb %00100010
	defb %00101111
	defb %00101110			; 収
	defb %10100010
	defb %10101010
	defb %10101010
	defb %11101010
	defb %10100100
	defb %00101010
	defb %00110001
	defb %01110010			; 所
	defb %00000100
	defb %01111111
	defb %01111010
	defb %01001010
	defb %01001010
	defb %01001010
	defb %10010010
	defb %00001000			; 上
	defb %00001000
	defb %00001000
	defb %00001110
	defb %00001000
	defb %00001000
	defb %00001000
	defb %01111111
	defb %00001110			; 場
	defb %01001110
	defb %11111111
	defb %01101000
	defb %01011111
	defb %10001011
	defb %00010101
	defb %00101011
	defb %00001000			; 出
	defb %00101010
	defb %00101010
	defb %00111110
	defb %00001000
	defb %01001001
	defb %01001001
	defb %01111111
	defb %00000000			; 心
	defb %00010000
	defb %00011010
	defb %01010101
	defb %01010000
	defb %01010000
	defb %10010001
	defb %00001110
	defb %00001000			; 真
	defb %01111111
	defb %00111110
	defb %00111110
	defb %00111110
	defb %00000000
	defb %01111111
	defb %00100010
	defb %00001000			; 身
	defb %00111100
	defb %00100101
	defb %00111110
	defb %00100100
	defb %01111111
	defb %00010100
	defb %01101100
	defb %00001000			; 水
	defb %00001000
	defb %00001001
	defb %01111110
	defb %00011100
	defb %00101010
	defb %01001001
	defb %00011000
	defb %00000000			; 世
	defb %00101010
	defb %00101010
	defb %01111111
	defb %00101010
	defb %00101110
	defb %00100000
	defb %00111111
	defb %00000000			; 西
	defb %00111110
	defb %00010100
	defb %01111111
	defb %01010101
	defb %01100111
	defb %01000001
	defb %01111111
	defb %10100001			; 制
	defb %11111001
	defb %10100101
	defb %01110101
	defb %00100101
	defb %11111101
	defb %10101001
	defb %10101011
	defb %00101000			; 生
	defb %00111110
	defb %01001000
	defb %00001000
	defb %00111110
	defb %00001000
	defb %00001000
	defb %01111111
	defb %11111000			; 政
	defb %01001111
	defb %01011010
	defb %01101010
	defb %11001010
	defb %11010100
	defb %11100110
	defb %10001001
	defb %01010101			; 戦
	defb %00100100
	defb %01111111
	defb %01110100
	defb %01110101
	defb %00100010
	defb %01110010
	defb %00100101
	defb %10001010			; 潜
	defb %01011111
	defb %00011111
	defb %11010010
	defb %00101101
	defb %01011110
	defb %10010010
	defb %10011110
	defb %00001000			; 専
	defb %00111110
	defb %00001000
	defb %00111110
	defb %00111110
	defb %00000100
	defb %01111111
	defb %00010100
	defb %00111110			; 子
	defb %00000100
	defb %00001000
	defb %01111111
	defb %00001000
	defb %00001000
	defb %00011000
	defb %00001000
	defb %00100010			; 前
	defb %01111111
	defb %00000000
	defb %01110101
	defb %01110101
	defb %01110101
	defb %01110101
	defb %01010011
	defb %00001000			; 全
	defb %00010100
	defb %00100010
	defb %01111111
	defb %00001000
	defb %00111110
	defb %00001000
	defb %01111111
	defb %00000000			; 狙
	defb %01011110
	defb %01101010
	defb %10101110
	defb %01101010
	defb %10101110
	defb %00101010
	defb %11011111
	defb %00111110			; 足
	defb %00100010
	defb %00111110
	defb %00001000
	defb %00101110
	defb %00101000
	defb %01011000
	defb %01000111
	defb %00011100			; 多
	defb %00100100
	defb %01101000
	defb %00010111
	defb %01101001
	defb %00011010
	defb %00000100
	defb %00111000
	defb %00100100			; 体
	defb %00100100
	defb %01011111
	defb %11000100
	defb %01001110
	defb %01010101
	defb %01001110
	defb %01000100
	defb %00000000			; 大
	defb %00001000
	defb %00001000
	defb %01111111
	defb %00001000
	defb %00010100
	defb %00100010
	defb %01000001
	defb %00000000			; 地
	defb %00000100
	defb %01010111
	defb %11111101
	defb %01010101
	defb %01110110
	defb %01010001
	defb %10001111
	defb %00000000			; 中
	defb %00001000
	defb %01111111
	defb %01001001
	defb %01111111
	defb %00001000
	defb %00001000
	defb %00001000
	defb %10000100			; 注
	defb %01011111
	defb %00000100
	defb %11000100
	defb %00001110
	defb %00000100
	defb %01000100
	defb %10011111
	defb %00001000			; 的
	defb %00101000
	defb %01111111
	defb %01010001
	defb %01110101
	defb %01010011
	defb %01110001
	defb %00000110
	defb %00000000			; 入
	defb %00111000
	defb %00001000
	defb %00001000
	defb %00010100
	defb %00010100
	defb %00100010
	defb %01000001
	defb %00001000			; 東
	defb %01111111
	defb %00111110
	defb %00111110
	defb %00111110
	defb %00011100
	defb %00101010
	defb %01001001
	defb %10001010			; 道
	defb %01011111
	defb %00000100
	defb %11001110
	defb %01001110
	defb %01001110
	defb %01100000
	defb %10011111
	defb %01000100			; 将
	defb %01101110
	defb %01110100
	defb %10101111
	defb %00100010
	defb %01101111
	defb %10101010
	defb %00100110
	defb %00101110			; 得
	defb %01001110
	defb %10111111
	defb %01000010
	defb %10111111
	defb %00110010
	defb %00101010
	defb %00100110
	defb %00001000			; 内
	defb %01111111
	defb %01001001
	defb %01010101
	defb %01100011
	defb %01000001
	defb %01000001
	defb %01000011
	defb %00111110			; 男
	defb %00101010
	defb %00111110
	defb %00101010
	defb %01111111
	defb %00010001
	defb %00100001
	defb %01001110
	defb %00001000			; 南
	defb %01111111
	defb %00001000
	defb %01111111
	defb %01010101
	defb %01011101
	defb %01011101
	defb %01001011
	defb %00010000			; 女
	defb %00010000
	defb %01111111
	defb %00010100
	defb %00100100
	defb %01111100
	defb %00001110
	defb %00110010
	defb %00000000			; 人
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00010100
	defb %00100010
	defb %01000001
	defb %00100000			; 年
	defb %00111110
	defb %01001000
	defb %00111110
	defb %00101000
	defb %01111111
	defb %00001000
	defb %00001000
	defb %01000101			; 博
	defb %01011111
	defb %11100100
	defb %01011111
	defb %01011111
	defb %01011111
	defb %01001010
	defb %01000110
	defb %00000000			; 小
	defb %00001000
	defb %00001000
	defb %00101010
	defb %00101010
	defb %01001001
	defb %00001000
	defb %00011000
	defb %01111010			; 発
	defb %00101101
	defb %00110110
	defb %01100011
	defb %00011100
	defb %00111110
	defb %00010101
	defb %01100111
	defb %00010000			; 動
	defb %01100100
	defb %11111111
	defb %01110101
	defb %01110101
	defb %01110101
	defb %00101001
	defb %01110010
	defb %00001000			; 表
	defb %01111111
	defb %00011100
	defb %01111111
	defb %00101001
	defb %01100110
	defb %00101010
	defb %00110001
	defb %00000000			; 同
	defb %01111111
	defb %01011101
	defb %01000001
	defb %01011101
	defb %01010101
	defb %01011101
	defb %01000011
	defb %01110101			; 武
	defb %00000100
	defb %11111111
	defb %00100100
	defb %00110100
	defb %10100101
	defb %10110011
	defb %11000001
	defb %00100000			; 部
	defb %01110111
	defb %01010101
	defb %11111110
	defb %00000101
	defb %01110101
	defb %01010111
	defb %01110100
	defb %01001000			; 物
	defb %01111111
	defb %10101101
	defb %00100101
	defb %01110111
	defb %11101011
	defb %00100101
	defb %00100010
	defb %00000000			; 文
	defb %00001000
	defb %01111111
	defb %00010100
	defb %00010100
	defb %00001000
	defb %00010100
	defb %01100011
	defb %00001000			; 歩
	defb %00101110
	defb %00101000
	defb %01111111
	defb %00101010
	defb %01001001
	defb %00000110
	defb %00111000
	defb %00101110			; 保
	defb %00101010
	defb %01001110
	defb %11000100
	defb %01011111
	defb %01001110
	defb %01010101
	defb %01010101
	defb %00001000			; 方
	defb %01111111
	defb %00010000
	defb %00011110
	defb %00010010
	defb %00010010
	defb %00101010
	defb %01000100
	defb %10000100			; 法
	defb %01011111
	defb %00000100
	defb %11011111
	defb %00000100
	defb %00001010
	defb %01010011
	defb %10011101
	defb %00010100			; 北
	defb %00010100
	defb %00010101
	defb %01110110
	defb %00010100
	defb %00010100
	defb %00110101
	defb %01010111
	defb %00001000			; 味
	defb %11111110
	defb %11001000
	defb %11111111
	defb %11001000
	defb %11011100
	defb %00101010
	defb %01001001
	defb %01111110			; 民
	defb %01000010
	defb %01111110
	defb %01001000
	defb %01111110
	defb %01000100
	defb %01010101
	defb %01100010
	defb %00011000			; 命
	defb %00100100
	defb %01111110
	defb %10000001
	defb %01111110
	defb %01011010
	defb %01101010
	defb %00001000
	defb %00001111			; 名
	defb %00010001
	defb %00101010
	defb %00000100
	defb %00011111
	defb %01110001
	defb %00010001
	defb %00011111
	defb %00000000			; 目
	defb %01111110
	defb %01000010
	defb %01111110
	defb %01000010
	defb %01111110
	defb %01000010
	defb %01111110
	defb %00001000			; 直
	defb %01111111
	defb %00100000
	defb %00111110
	defb %00100010
	defb %00111110
	defb %00111110
	defb %00111110
	defb %00001000			; 間
	defb %01111111
	defb %01001001
	defb %01011101
	defb %01010101
	defb %01011101
	defb %01011101
	defb %01000011
	defb %01110111			; 門
	defb %01010101
	defb %01110111
	defb %01000001
	defb %01000001
	defb %01000001
	defb %01000001
	defb %01000011
	defb %00010000			; 夜
	defb %11111111
	defb %00101000
	defb %01001110
	defb %11010110
	defb %01001010
	defb %01000100
	defb %01011011
	defb %01111111			; 野
	defb %01010101
	defb %01010010
	defb %01111111
	defb %00100011
	defb %01110010
	defb %00100010
	defb %01110110
	defb %00100000			; 有
	defb %11111110
	defb %00100000
	defb %00111100
	defb %01111100
	defb %10111100
	defb %00100100
	defb %00101100
	defb %00001000			; 容
	defb %01111111
	defb %01000001
	defb %00101010
	defb %00010100
	defb %00111110
	defb %01010101
	defb %00011100
	defb %00111111			; 用
	defb %00101001
	defb %00111111
	defb %00101001
	defb %00111111
	defb %00101001
	defb %00101001
	defb %01001011
	defb %00001000			; 来
	defb %01111111
	defb %00101010
	defb %00101010
	defb %01111111
	defb %00011100
	defb %00101010
	defb %01001001
	defb %01000110			; 絡
	defb %10101010
	defb %01010100
	defb %10101010
	defb %11110001
	defb %01001110
	defb %11101010
	defb %11101110
	defb %00000000			; 本
	defb %00001000
	defb %01111111
	defb %00001000
	defb %00011100
	defb %00101010
	defb %01011101
	defb %00001000
	defb %00001110			; 理
	defb %11101110
	defb %01001110
	defb %11101110
	defb %01000100
	defb %01101110
	defb %10000100
	defb %00011111
	defb %00010000			; 力
	defb %00010000
	defb %01111111
	defb %00010001
	defb %00010001
	defb %00100001
	defb %00100001
	defb %01000110
	defb %00001000			; 当
	defb %00101010
	defb %00011100
	defb %00111111
	defb %00000001
	defb %00111111
	defb %00000001
	defb %00111111
	defb %00001000			; 立
	defb %01111111
	defb %00100010
	defb %00100010
	defb %00100010
	defb %00100010
	defb %00100100
	defb %01111111
	defb %00001110			; 略
	defb %11101010
	defb %11111110
	defb %11100100
	defb %11101010
	defb %11111111
	defb %11101010
	defb %00001110
	defb %00001000			; 令
	defb %00010100
	defb %00111110
	defb %01000001
	defb %00111110
	defb %00001010
	defb %00001100
	defb %00001000
	defb %00000100			; 冷
	defb %01001010
	defb %00011111
	defb %00000000
	defb %00011111
	defb %00100101
	defb %01000110
	defb %00000100
	defb %00001000			; 恋
	defb %00111110
	defb %00010100
	defb %01010101
	defb %00000000
	defb %00101010
	defb %00101001
	defb %01000110
	defb %10000100			; 連
	defb %01011111
	defb %00000100
	defb %11011111
	defb %01011111
	defb %01001110
	defb %01100100
	defb %10011111
	defb %11100111			; 路
	defb %10101001
	defb %11110110
	defb %01000110
	defb %01111001
	defb %11001111
	defb %11101001
	defb %10001111
	defb %10011110			; 通
	defb %01000100
	defb %00011110
	defb %11011110
	defb %01011110
	defb %01011110
	defb %01110010
	defb %10111111
	defb %00001000			; 氷
	defb %01101000
	defb %00001001
	defb %01111110
	defb %00011100
	defb %00101010
	defb %01001001
	defb %00011000
	defb %00001000			; 安
	defb %01111111
	defb %01000001
	defb %00010100
	defb %01111111
	defb %00100100
	defb %00011000
	defb %00110110
; BEDBh. Bank tail: the ends of banks 2Fh and 35h over one another (game-notes "Bank tails").
tail_bedb:
	defb 020h,0feh,0ffh,0ffh,05dh,009h,000h,082h,028h,07fh,003h,0ffh,082h,03fh,01ah,009h
	defb 000h,082h,002h,0d0h,004h,0ffh,081h,04fh,008h,000h,083h,004h,03fh,07fh,003h,0ffh
	defb 082h,07fh,017h,008h,000h,082h,080h,05ch,005h,0ffh,081h,0e4h,005h,000h,000h,001h
	defb 004h,020h,0e0h,002h,004h,030h,0f0h,000h,000h,080h,0f8h,00dh,000h,002h,001h,00dh
	defb 000h,002h,080h,082h,0c0h,080h,00ch,000h,002h,001h,00ch,000h,081h,080h,003h,0c0h
	defb 002h,080h,000h,004h,034h,004h,02eh,002h,032h,0ffh,02ch,004h,026h,004h,030h,006h
	defb 02ah,008h,033h,004h,034h,004h,032h,004h,02ch,004h,034h,004h,026h,004h,030h,006h
	defb 030h,006h,02eh,002h,031h,006h,02ch,0ffh,029h,004h,02ah,004h,030h,006h,032h,008h
	defb 033h,004h,034h,004h,032h,004h,02ch,004h,034h,004h,026h,004h,030h,006h,030h,006h
	defb 02eh,002h,031h,006h,02ch,0ffh,030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h
	defb 028h,004h,032h,004h,030h,006h,033h,004h,032h,004h,035h,004h,02ah,0ffh,028h,004h
	defb 02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h,034h,008h
	defb 029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,028h,004h,02dh,004h
	defb 026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h,034h,008h,035h,004h
	defb 037h,004h,033h,004h,033h,004h,032h,004h,034h,004h,036h,0ffh,02ch,004h,026h,004h
	defb 030h,006h,02ah,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
	defb 030h,006h,02ah,004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h
	defb 026h,004h,02fh,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh
