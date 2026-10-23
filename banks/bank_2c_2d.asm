; Banks 2Ch and 2Dh at 8000h and A000h. page_pair_2c maps them. gfx20_map selects them for pager_index 08h and 13h.
; Other code in banks 1 to 3 pages this pair too, with fixed addresses (list_93e5, list_b9b2, add_2c, the glyph and grid draws). Those data are not traced yet and stay as unrefd blocks.

; 8000h. Color-set table, 5 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_8000:
	defw colors_800a,colors_800e,colors_800f,colors_8010
	defw colors_8012
; 800Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_800a:
	defb 013h,06fh,045h,082h
; 800Eh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_800e:
	defb 058h
; 800Fh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_800f:
	defb 04fh
; 8010h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_8010:
	defb 048h,0afh
; 8012h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_8012:
	defb 048h,0adh
; 8014h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_8014:
	defb 006h,000h,001h			; 6 tiles, 1 bitplane, cell 0/1
	defw tiles_1bpp_8057
	defb 04eh,000h,007h			; 14 tiles, 2 bitplanes, cell 0/7
	defw tiles_2bpp_8087
	defb 04eh,001h,015h			; 14 tiles, 2 bitplanes, cell 0/21
	defw tiles_2bpp_8167
	defb 097h,000h,023h			; 23 tiles, 3 bitplanes, cell 1/3
	defw tiles_3bpp_8247
	defb 002h,002h,040h			; 2 tiles, 1 bitplane, cell 2/0
	defw tiles_1bpp_846f
	defb 003h,003h,042h			; 3 tiles, 1 bitplane, cell 2/2
	defw tiles_1bpp_847f
	defb 001h,001h,045h			; 1 tiles, 1 bitplane, cell 2/5
	defw tiles_1bpp_8497
	defb 07ah,001h,046h			; 58 tiles, 2 bitplanes, cell 2/6
	defw tiles_2bpp_849f
	defb 0ffh
; 803Dh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_803d:
	defb 05ah,001h,081h			; 26 tiles, 2 bitplanes, cell 4/1
	defw tiles_2bpp_883f
	defb 044h,000h,09bh			; 4 tiles, 2 bitplanes, cell 4/27
	defw tiles_2bpp_89df
	defb 0b6h,000h,09fh			; 54 tiles, 3 bitplanes, cell 4/31
	defw tiles_3bpp_8a1f
	defb 041h,003h,0d5h			; 1 tiles, 2 bitplanes, cell 6/21
	defw tiles_2bpp_8f2f
	defb 041h,004h,0d6h			; 1 tiles, 2 bitplanes, cell 6/22
	defw tiles_2bpp_8f3f
	defb 0ffh
; 8057h. 6 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_8057:
	defb 0ffh,000h,000h,002h,000h,000h,000h,020h			; tile 00h
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h			; tile 01h
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 0ffh,0c8h,0b2h,0c0h,080h,080h,080h,080h			; tile 03h
	defb 0ffh,086h,083h,081h,0c0h,0e0h,0ffh,080h			; tile 04h
	defb 0ffh,006h,003h,081h,0c0h,060h,0ffh,000h			; tile 05h
; 8087h. 14 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_8087:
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
tiles_2bpp_8167:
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
tiles_3bpp_8247:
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
tiles_1bpp_846f:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
; 847Fh. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_847f:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh			; tile 01h
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 02h
; 8497h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_8497:
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh			; tile 00h
; 849Fh. 58 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_849f:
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
tiles_2bpp_883f:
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
tiles_2bpp_89df:
	defb 0ffh,0ffh,000h,000h,000h,0ffh,000h,0ffh			; tile 00h
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,0ffh
	defb 000h,000h,000h,000h,000h,000h,008h,000h			; tile 01h
	defb 000h,004h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 018h,000h,020h,004h,020h,004h,000h,018h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 03h
	defb 008h,000h,020h,002h,031h,000h,0ffh,000h
; 8A1Fh. 54 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_8a1f:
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
tiles_2bpp_8f2f:
	defb 037h,03eh,023h,03eh,03fh,03eh,001h,000h			; tile 00h
	defb 03fh,03eh,023h,03eh,037h,03eh,03fh,000h
; 8F3Fh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_8f3f:
	defb 037h,03eh,023h,03eh,03fh,03eh,001h,000h			; tile 00h
	defb 03fh,03eh,023h,03eh,037h,03eh,03fh,000h
; 8F4Fh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_8f4f:
	defb 043h,005h,050h			; 3 tiles, 2 bitplanes, cell 2/16
	defw tiles_2bpp_8f88
	defb 042h,00eh,053h			; 2 tiles, 2 bitplanes, cell 2/19
	defw tiles_2bpp_8fb8
	defb 042h,00ah,055h			; 2 tiles, 2 bitplanes, cell 2/21
	defw tiles_2bpp_8fd8
	defb 084h,00ah,057h			; 4 tiles, 3 bitplanes, cell 2/23
	defw tiles_3bpp_8ff8
	defb 049h,005h,060h			; 9 tiles, 2 bitplanes, cell 3/0
	defw tiles_2bpp_9058
	defb 086h,00ah,070h			; 6 tiles, 3 bitplanes, cell 3/16
	defw tiles_3bpp_90e8
	defb 0ffh
; 8F6Eh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_8f6e:
	defb 042h,008h,001h			; 2 tiles, 2 bitplanes, cell 0/1
	defw tiles_2bpp_9178
	defb 042h,009h,003h			; 2 tiles, 2 bitplanes, cell 0/3
	defw tiles_2bpp_9198
	defb 084h,008h,005h			; 4 tiles, 3 bitplanes, cell 0/5
	defw tiles_3bpp_91b8
	defb 044h,008h,009h			; 4 tiles, 2 bitplanes, cell 0/9
	defw tiles_2bpp_9218
	defb 084h,008h,00dh			; 4 tiles, 3 bitplanes, cell 0/13
	defw tiles_3bpp_9258
	defb 0ffh
; 8F88h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_8f88:
	defb 030h,0dfh,030h,0dfh,030h,0dfh,0ffh,000h			; tile 00h
	defb 006h,0fbh,006h,0fbh,006h,0fbh,0ffh,000h
	defb 0ffh,0ffh,000h,0bfh,080h,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,000h,0bfh,080h,0ffh,0ffh,000h
	defb 0feh,0ffh,001h,0fch,001h,0feh,0ffh,000h			; tile 02h
	defb 0feh,0ffh,001h,0fch,001h,0feh,0feh,000h
; 8FB8h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_8fb8:
	defb 040h,07fh,03fh,040h,03fh,040h,000h,000h			; tile 00h
	defb 042h,07bh,039h,042h,039h,042h,000h,000h
	defb 010h,0dfh,0cfh,010h,0cfh,010h,000h,000h			; tile 01h
	defb 002h,0fbh,0f9h,002h,0f9h,002h,000h,000h
; 8FD8h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_8fd8:
	defb 0ffh,0ffh,080h,03fh,080h,0ffh,000h,000h			; tile 00h
	defb 0ffh,0ffh,080h,03fh,080h,0ffh,000h,000h
	defb 0feh,0ffh,002h,0fch,000h,0feh,000h,000h			; tile 01h
	defb 0feh,0ffh,002h,0fch,000h,0feh,000h,000h
; 8FF8h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_8ff8:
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
tiles_2bpp_9058:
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
tiles_3bpp_90e8:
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
tiles_2bpp_9178:
	defb 09bh,0e4h,044h,07bh,022h,03dh,012h,01dh			; tile 00h
	defb 012h,01dh,012h,01dh,012h,01dh,027h,038h
	defb 099h,067h,0d2h,02eh,086h,07eh,0cch,03ch			; tile 01h
	defb 0d8h,038h,058h,0b8h,0e8h,018h,0e4h,01ch
; 9198h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_9198:
	defb 017h,01bh,017h,01bh,00fh,00fh,00bh,00dh			; tile 00h
	defb 00bh,00fh,00fh,009h,007h,007h,000h,000h
	defb 03eh,036h,04ch,07ch,0dch,0ech,0fch,0ech			; tile 01h
	defb 0bch,0bch,09ch,09ch,000h,000h,000h,000h
; 91B8h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_91b8:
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
tiles_2bpp_9218:
	defb 000h,000h,000h,000h,000h,000h,001h,001h			; tile 00h
	defb 003h,002h,006h,005h,006h,005h,00ch,00bh
	defb 000h,000h,000h,000h,000h,000h,0e0h,0e0h			; tile 01h
	defb 0c8h,038h,012h,0eeh,041h,0ffh,0fch,0ffh
	defb 0fch,0e3h,061h,09fh,002h,0ffh,07dh,0feh			; tile 02h
	defb 0fbh,0fch,0f9h,0ffh,03fh,03fh,000h,000h
	defb 0deh,03eh,07eh,09eh,05ch,0bch,090h,070h			; tile 03h
	defb 0b0h,070h,060h,0e0h,0c0h,0c0h,080h,080h
; 9258h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_9258:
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
; 92B8h. 10275 bytes that no traced table reaches.
unrefd_92b8:
	defb 0d6h,092h,0dah,092h,0deh,092h,0e2h,092h,0e6h,092h,0e8h,092h,0eah,092h,0ech,092h
	defb 0f0h,092h,0f4h,092h,0f6h,092h,0f8h,092h,0fch,092h,0feh,092h,000h,093h,002h,034h
	defb 078h,0bch,002h,037h,08ch,0deh,002h,034h,0bch,0deh,002h,034h,07bh,0ceh,002h,03ch
	defb 024h,0bch,047h,028h,003h,047h,0bch,0deh,003h,0bch,024h,078h,023h,0bch,047h,08bh
	defb 002h,034h,0abh,0cdh,004h,08dh,004h,078h,007h,08dh,001h,000h,0c0h,0aah,097h,0a2h
	defb 000h,0c1h,07ah,0ach,0ffh,001h,000h,080h,0aah,097h,087h,001h,081h,062h,097h,084h
	defb 002h,088h,00ah,098h,09ah,000h,08ch,06ah,098h,0ffh,001h,000h,0c0h,0aah,097h,085h
	defb 003h,0c1h,0dah,09ah,09ch,000h,0c6h,052h,09bh,0ffh,001h,000h,0c0h,0aah,097h,001h
	defb 006h,0c1h,0f2h,09dh,001h,007h,0c2h,0fah,09dh,041h,006h,0c3h,002h,09eh,09dh,000h
	defb 0c4h,012h,09eh,0ffh,001h,000h,0c0h,0aah,097h,042h,00ah,0c1h,0cah,0a0h,084h,003h
	defb 0c3h,0eah,0a0h,082h,007h,0c7h,04ah,0a1h,098h,000h,0c9h,07ah,0a1h,0ffh,001h,000h
	defb 0c0h,0aah,097h,042h,008h,0c1h,0bah,0a3h,09fh,008h,0c3h,0dah,0a3h,0ffh,001h,000h
	defb 0c0h,0aah,097h,041h,004h,0c1h,0c2h,0a6h,041h,005h,0c2h,0d2h,0a6h,044h,009h,0c3h
	defb 0e2h,0a6h,098h,000h,0c7h,022h,0a7h,0ffh,001h,000h,0c0h,0aah,097h,0a1h,000h,0c1h
	defb 062h,0a9h,0ffh,001h,000h,0c0h,0aah,097h,0afh,000h,0c1h,0aah,0afh,0ffh,001h,000h
	defb 080h,0aah,097h,0a6h,000h,081h,0aah,0afh,0ffh,001h,000h,0c0h,0aah,097h,043h,004h
	defb 0c1h,0b2h,0b6h,083h,00bh,0c4h,0e2h,0b6h,082h,002h,0c7h,02ah,0b7h,099h,000h,0c9h
	defb 05ah,0b7h,0ffh,001h,000h,0c0h,0aah,097h,041h,00ch,0c1h,012h,0b4h,041h,00dh,0c2h
	defb 022h,0b4h,041h,00eh,0c3h,032h,0b4h,09ah,000h,0c4h,042h,0b4h,0ffh,00dh,093h,022h
	defb 093h,002h,093h,076h,093h,04ch,093h,066h,093h,090h,093h,032h,093h,0b1h,093h,09bh
	defb 093h,0cbh,093h,0a6h,093h,015h,094h,045h,094h,0bdh,094h,05dh,094h,08dh,094h,0a5h
	defb 094h,02dh,094h,075h,094h,005h,095h,0d5h,094h,01dh,095h,0edh,094h,081h,082h,083h
	defb 084h,088h,089h,08ah,08bh,08ch,08dh,08eh,08fh,090h,091h,092h,093h,094h,095h,096h
	defb 087h,085h,097h,098h,086h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh
	defb 0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0c1h,0d7h,0d8h,0c2h,0c1h,0c2h,0c3h
	defb 0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h
	defb 0d4h,0c0h,0d5h,0d6h,0d7h,0c1h,0c2h,0c3h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh
	defb 0c4h,0cfh,0d0h,0d1h,0c5h,0d2h,0d3h,0d4h,0c6h,000h,0d5h,0d6h,0d7h,0c4h,0c5h,0c1h
	defb 0c6h,0c7h,0c8h,0c3h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0c2h,0d2h,0d3h
	defb 0d4h,0d5h,0d6h,0d7h,0d8h,0c3h,0c7h,0c4h,0c9h,0c5h,0c8h,0c6h,0cah,0cbh,0cch,0cdh
	defb 0ceh,0c1h,0c2h,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,0d8h,0c1h,0c3h,0c4h
	defb 0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h
	defb 0d5h,0c2h,0d6h,0d7h,0d8h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh
	defb 0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,0d8h,0c1h,0c2h,0c3h
	defb 0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h
	defb 0d4h,0d5h,0d6h,0d7h,0d8h,081h,082h,083h,084h,085h,086h,087h,088h,089h,08ah,08bh
	defb 08ch,08dh,08eh,08fh,090h,091h,092h,093h,094h,095h,096h,097h,098h,0c4h,0c5h,0c6h
	defb 0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,0c1h
	defb 0c2h,0c7h,0d8h,0c3h,0c8h,0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh
	defb 0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,0c1h,0d8h,0c2h,0c3h,04dh,095h,053h
	defb 095h,059h,095h,05fh,095h,065h,095h,06bh,095h,071h,095h,077h,095h,07dh,095h,083h
	defb 095h,089h,095h,08fh,095h,020h,008h,002h,002h,095h,095h,020h,008h,001h,002h,09dh
	defb 095h,020h,008h,002h,002h,0a1h,095h,020h,008h,001h,002h,0a5h,095h,020h,010h,002h
	defb 001h,0a9h,095h,020h,008h,002h,002h,0adh,095h,020h,008h,001h,002h,0b1h,095h,020h
	defb 008h,002h,002h,0b5h,095h,020h,000h,001h,002h,0c1h,095h,020h,008h,001h,002h,0b9h
	defb 095h,020h,008h,001h,002h,0c5h,095h,020h,008h,001h,002h,0bdh,095h,0c9h,095h,0cdh
	defb 095h,0d1h,095h,0d5h,095h,0d9h,095h,0dbh,095h,0ddh,095h,0e1h,095h,0e5h,095h,0e7h
	defb 095h,0e9h,095h,0ebh,095h,0edh,095h,0f1h,095h,0f5h,095h,0f7h,095h,0f9h,095h,0fdh
	defb 095h,001h,096h,003h,096h,005h,096h,007h,096h,009h,096h,00bh,096h,00dh,096h,00fh
	defb 096h,095h,096h,097h,098h,09eh,09fh,097h,098h,0a0h,0a1h,097h,0a2h,0a3h,0a4h,097h
	defb 0a5h,0d2h,0d3h,0e0h,0e1h,0d2h,0d3h,0d6h,0d7h,0dfh,0e0h,0e1h,0e2h,0d3h,0d4h,0ddh
	defb 0deh,0d3h,0d7h,0dfh,0e0h,0d3h,0d4h,0d6h,0d7h,0deh,0dfh,0e0h,0e1h,0d4h,0d5h,0e0h
	defb 0e1h,0d2h,0d3h,0d6h,0d7h,0deh,0dfh,0e0h,0d7h,0d2h,0d3h,0e5h,0e6h,092h,093h,0a5h
	defb 0a6h,0d6h,0d7h,0e0h,0e1h,0d5h,0d6h,0dch,0ddh,029h,096h,02fh,096h,035h,096h,03bh
	defb 096h,041h,096h,047h,096h,04dh,096h,053h,096h,059h,096h,05fh,096h,065h,096h,06bh
	defb 096h,010h,000h,001h,003h,071h,096h,008h,000h,002h,003h,077h,096h,010h,000h,001h
	defb 003h,07dh,096h,010h,000h,001h,003h,083h,096h,010h,008h,001h,003h,089h,096h,010h
	defb 000h,001h,003h,08fh,096h,010h,000h,001h,004h,095h,096h,010h,000h,002h,003h,09bh
	defb 096h,008h,000h,002h,003h,0b1h,096h,008h,000h,002h,003h,0a1h,096h,008h,010h,002h
	defb 001h,0b7h,096h,008h,000h,002h,003h,0abh,096h,0bdh,096h,0c0h,096h,0c3h,096h,0c6h
	defb 096h,0cch,096h,0d2h,096h,0d8h,096h,0dbh,096h,0deh,096h,0e1h,096h,0e4h,096h,0e7h
	defb 096h,0eah,096h,0edh,096h,0f0h,096h,0f3h,096h,0f6h,096h,0f9h,096h,0fch,096h,000h
	defb 097h,004h,097h,008h,097h,00eh,097h,014h,097h,01ah,097h,020h,097h,026h,097h,02ch
	defb 097h,032h,097h,038h,097h,03eh,097h,044h,097h,04ah,097h,050h,097h,056h,097h,05ch
	defb 097h,05eh,097h,060h,097h,08ch,08dh,08eh,099h,09ah,09bh,09ch,09ah,09dh,0c5h,0c6h
	defb 0c7h,0c9h,0cah,0cbh,0c5h,0c6h,0d8h,0d9h,0dah,0dbh,0c5h,0c6h,0dch,0ddh,0deh,0dfh
	defb 0c9h,0cah,0cbh,0d9h,0dah,0dbh,0dch,0ddh,0deh,0cch,0cdh,0ceh,0d8h,0cdh,0d9h,0dah
	defb 0dbh,0dch,0cch,0cdh,0ceh,0d9h,0dah,0dbh,0dch,0ddh,0deh,0cah,0cbh,0cch,0d9h,0dah
	defb 0dbh,0cah,0dch,0ddh,0cbh,0cch,0cdh,0ceh,0d9h,0dah,0dbh,0dch,0cbh,0ddh,0deh,0dfh
	defb 0cah,0cbh,0cch,0ceh,0cfh,0d0h,0d9h,0cbh,0dah,0ceh,0cfh,0dbh,0dch,0cbh,0ddh,0ceh
	defb 0cfh,0d0h,0c5h,0c6h,0c7h,0c9h,0cah,0cbh,0d9h,0dah,0dbh,0dch,0ddh,0deh,0dfh,0e0h
	defb 0e1h,0e2h,0e3h,0e4h,0e7h,0c6h,0e9h,0e8h,0e3h,0eah,0c5h,0ebh,0ech,0edh,0eeh,0efh
	defb 085h,086h,087h,089h,08ah,08bh,099h,09ah,09bh,09ch,09dh,09eh,09fh,0a0h,0a1h,0a2h
	defb 0a3h,0a4h,0cah,0cbh,0cch,0ceh,0cfh,0d0h,0d9h,0cbh,0dah,0dbh,0dch,0ddh,0cah,0cbh
	defb 0deh,0dfh,0cfh,0d0h,0cah,0ceh,0d9h,0dah,0dbh,0ceh,041h,006h,040h,060h,087h,060h
	defb 030h,041h,030h,000h,000h,000h,083h,007h,083h,087h,00fh,087h,00fh,09fh,00fh,01fh
	defb 03fh,01fh,08ch,062h,08ch,0e0h,006h,060h,011h,0e2h,011h,000h,009h,000h,0ffh,0ffh
	defb 0ffh,0ech,0ffh,0ffh,0c8h,0ffh,0ffh,0fah,0ffh,0fdh,000h,061h,000h,020h,040h,020h
	defb 080h,040h,080h,004h,008h,004h,0fch,0feh,0fch,0d6h,0ffh,0feh,07eh,0feh,0feh,02eh
	defb 0feh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,002h,004h,00bh
	defb 004h,002h,07ch,002h,008h,094h,008h,080h,087h,080h,008h,008h,004h,020h,022h,021h
	defb 014h,035h,034h,019h,078h,078h,0a9h,0e8h,0e8h,059h,0d8h,0d9h,058h,0d9h,0d8h,058h
	defb 0d8h,0d8h,0d1h,02dh,0d1h,021h,0ddh,021h,081h,07dh,081h,001h,0fdh,001h,001h,0fdh
	defb 001h,001h,0f9h,001h,003h,0fbh,003h,006h,0f7h,007h,0fch,002h,0ech,0fch,002h,0cch
	defb 0fch,002h,0d4h,0f8h,004h,098h,0f0h,00ch,0b0h,0e0h,018h,0e0h,0e4h,018h,0e4h,0e9h
	defb 015h,029h,01fh,05fh,01fh,03ch,03fh,03fh,037h,038h,03ch,033h,0a1h,03ch,078h,0c0h
	defb 077h,098h,040h,0b7h,0ach,044h,09bh,09ch,06bh,084h,000h,0ffh,0ffh,0fdh,00dh,082h
	defb 0f6h,016h,009h,0c3h,000h,03dh,09dh,080h,07ah,0d6h,018h,025h,068h,00fh,0b0h,072h
	defb 085h,06ah,0a7h,07fh,07fh,06bh,017h,08bh,0f8h,007h,0c8h,0c7h,000h,03bh,080h,000h
	defb 07fh,0feh,0dch,001h,02fh,090h,02eh,005h,00ah,005h,006h,018h,004h,080h,080h,080h
	defb 040h,0c1h,040h,001h,0c6h,001h,082h,045h,080h,060h,002h,0e0h,060h,001h,0a0h,0b0h
	defb 023h,040h,0b0h,0e8h,0a0h,0a0h,0d4h,080h,048h,068h,048h,052h,074h,052h,000h,07ah
	defb 004h,017h,07bh,013h,084h,0ffh,084h,0a3h,0ffh,0a3h,018h,07eh,018h,008h,035h,000h
	defb 004h,058h,008h,01ch,01ch,014h,007h,0bfh,01dh,03fh,0ebh,022h,076h,0e5h,02dh,0fbh
	defb 0ach,024h,000h,083h,000h,020h,021h,020h,010h,045h,030h,031h,06fh,02bh,007h,039h
	defb 000h,0afh,073h,010h,04eh,0cfh,0b1h,054h,0dfh,0abh,0d0h,0b1h,0a0h,060h,0f8h,078h
	defb 058h,0e0h,060h,090h,0e9h,0e8h,0d9h,0e1h,021h,099h,0e1h,061h,010h,0eah,0e8h,0fch
	defb 006h,004h,01ch,0e7h,003h,038h,0cfh,007h,0b8h,0e7h,0a7h,09ch,073h,013h,08ch,0fbh
	defb 08bh,046h,07dh,045h,002h,0bdh,001h,023h,0beh,0a2h,057h,0a1h,089h,0b2h,065h,02dh
	defb 0dah,06dh,045h,0dch,07bh,058h,044h,08ch,084h,081h,066h,000h,0c2h,043h,043h,0c3h
	defb 0e6h,0c2h,0f9h,03eh,006h,069h,0deh,056h,0b5h,06eh,02ah,0dbh,0e4h,084h,069h,0f6h
	defb 006h,03dh,0fah,0cah,084h,07bh,07bh,0e3h,01eh,01eh,0fch,036h,034h,0fch,076h,074h
	defb 0f4h,07bh,078h,0fdh,0fbh,0f9h,0fdh,0fbh,0f9h,0fch,0ffh,0fch,0fch,0ffh,0fch,0fch
	defb 0feh,0fch,0a3h,0feh,0a2h,0d1h,07eh,050h,061h,03eh,020h,029h,01fh,009h,098h,01fh
	defb 098h,048h,00fh,048h,020h,00fh,020h,011h,002h,011h,0e7h,0fdh,0e1h,0f0h,0ffh,0f0h
	defb 0c0h,060h,040h,087h,04fh,007h,08fh,035h,000h,098h,07ch,018h,080h,0f0h,080h,020h
	defb 01ch,020h,0b9h,0c6h,0c6h,01dh,0e2h,002h,00dh,04ah,00ah,07fh,0b9h,0b9h,06fh,09dh
	defb 09dh,06fh,0f5h,075h,01fh,037h,017h,03fh,077h,037h,053h,00ch,0cch,029h,017h,026h
	defb 01eh,0f9h,019h,04fh,0fch,04ch,027h,0ffh,027h,080h,0ffh,080h,093h,0ffh,093h,008h
	defb 0ffh,008h,02fh,0fbh,0dbh,0afh,0b7h,057h,0deh,0e7h,026h,0f1h,03fh,031h,0c4h,0ffh
	defb 0c4h,018h,0ffh,018h,0e0h,0ffh,0e0h,000h,0ffh,000h,0b0h,0e8h,0a0h,0a0h,0d4h,080h
	defb 048h,068h,048h,053h,072h,052h,000h,077h,000h,010h,078h,010h,084h,0ffh,084h,0a3h
	defb 0ffh,0a3h,018h,07eh,018h,008h,035h,000h,004h,058h,008h,01ch,09ch,014h,007h,03fh
	defb 01dh,03fh,0ebh,022h,076h,0e5h,02dh,0fbh,0ach,024h,000h,083h,000h,018h,03dh,018h
	defb 030h,02dh,020h,001h,003h,003h,007h,019h,000h,0afh,073h,010h,04eh,0cfh,0b1h,054h
	defb 0dfh,0abh,0b0h,0e8h,0a0h,0a0h,0d4h,080h,048h,068h,048h,051h,071h,050h,001h,07bh
	defb 001h,017h,07bh,013h,084h,0ffh,084h,0a3h,0ffh,0a3h,000h,083h,000h,010h,009h,010h
	defb 000h,055h,008h,031h,06fh,02bh,007h,039h,000h,0afh,073h,010h,04eh,0cfh,0b1h,054h
	defb 0dfh,0abh,0e7h,0fdh,0e1h,0f0h,0ffh,0f0h,0c4h,060h,047h,080h,050h,000h,08fh,037h
	defb 007h,08fh,077h,002h,080h,0ech,080h,020h,010h,020h,0b9h,0c6h,0c6h,01dh,0e2h,002h
	defb 08dh,00ah,08ah,03fh,079h,039h,0efh,09dh,09dh,06fh,095h,095h,01fh,0f7h,017h,03fh
	defb 037h,037h,0e7h,0fdh,0e1h,0f0h,0ffh,0f0h,0c1h,061h,041h,087h,04fh,007h,08fh,035h
	defb 000h,098h,07ch,018h,080h,0f0h,080h,020h,01ch,020h,0b9h,0c6h,0c6h,01dh,0e2h,002h
	defb 08dh,08ah,0cah,09fh,019h,0f9h,04fh,08dh,0fdh,067h,0c5h,07dh,013h,023h,01fh,039h
	defb 071h,03fh,02dh,0f8h,09fh,08eh,0f4h,016h,09eh,0e7h,046h,0d1h,03fh,011h,0c4h,0ffh
	defb 0c4h,018h,0ffh,018h,0e0h,0ffh,0e0h,000h,0ffh,000h,0e7h,0fdh,0e1h,0f0h,0ffh,0f0h
	defb 0c0h,061h,040h,080h,04fh,000h,08dh,037h,002h,09fh,07fh,01fh,080h,0f4h,080h,020h
	defb 018h,020h,0b9h,0c6h,0c6h,01dh,0e2h,002h,00dh,0cah,00ah,0bfh,039h,0f9h,08fh,01dh
	defb 0fdh,04fh,095h,075h,00fh,087h,037h,027h,047h,03fh,027h,0e3h,0bbh,093h,0e3h,01fh
	defb 098h,0f1h,01eh,0c5h,039h,005h,0c4h,0ffh,0c4h,018h,0ffh,018h,0e0h,0ffh,0e0h,000h
	defb 0ffh,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,003h,003h,003h,003h,003h
	defb 003h,007h,007h,007h,004h,004h,004h,01bh,018h,019h,0f9h,0f9h,0f6h,0fdh,0fdh,0fah
	defb 0ffh,0ffh,0ffh,0e0h,0efh,0e7h,0dfh,0ech,0c3h,03fh,04bh,074h,0ffh,020h,052h,0ffh
	defb 009h,0b6h,0ffh,0bfh,03fh,0ffh,07fh,07fh,0ffh,0ffh,0ffh,0fch,003h,003h,0ffh,004h
	defb 0fah,0ffh,0f4h,008h,0ffh,004h,078h,0ffh,0f4h,008h,0fch,0fch,0fch,0feh,0feh,0feh
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0ffh,083h,077h,043h,0c0h,031h,040h,0c4h,03bh,063h,0c2h
	defb 03dh,061h,02fh,024h,023h,05fh,048h,047h,07fh,056h,049h,0bfh,0afh,090h,07bh,024h
	defb 044h,060h,094h,054h,040h,0eah,028h,0cfh,034h,0e2h,03ch,0efh,0c3h,0fbh,03fh,014h
	defb 079h,097h,086h,03bh,0d4h,0d4h,08eh,07bh,05ah,02ch,07ch,03ch,03ch,012h,000h,099h
	defb 0eeh,084h,07dh,0feh,082h,0f2h,0f3h,00dh,082h,0fbh,07dh,0a2h,07fh,025h,003h,00fh
	defb 002h,001h,023h,001h,0f2h,08fh,08eh,043h,0d1h,041h,0a1h,077h,060h,080h,071h,060h
	defb 080h,070h,060h,010h,0e8h,0e0h,000h,0fch,0f8h,080h,0fdh,078h,07bh,087h,083h,0bah
	defb 057h,052h,0b0h,0ddh,058h,092h,0e8h,062h,041h,0f6h,026h,063h,0cdh,00dh,05fh,0ebh
	defb 02bh,046h,07fh,039h,008h,077h,037h,027h,07bh,018h,05eh,07eh,042h,02eh,0ddh,010h
	defb 0cah,07dh,074h,0abh,0feh,0f6h,02bh,0deh,0d6h,007h,0fah,0fah,04bh,0fdh,0b5h,0b9h
	defb 0deh,046h,094h,0ddh,0b5h,064h,0bbh,0b8h,0bfh,047h,044h,0ceh,07fh,071h,0fdh,03fh
	defb 03ah,07fh,083h,080h,09eh,067h,061h,080h,07fh,07fh,0f9h,016h,010h,071h,0bfh,0b8h
	defb 0b0h,0fbh,0fbh,0bah,0fdh,07dh,02fh,058h,0c8h,05fh,0b8h,098h,05fh,0f0h,0d0h,0dfh
	defb 060h,040h,037h,05fh,008h,07ah,017h,015h,03bh,00eh,00ch,03dh,02ah,02ah,0bch,023h
	defb 0a2h,096h,02bh,08ah,096h,02bh,08ah,053h,01fh,05fh,042h,0adh,0bdh,0efh,051h,050h
	defb 0bdh,0efh,0edh,050h,0dch,050h,082h,07dh,050h,0f3h,003h,003h,04fh,0b8h,0b0h,048h
	defb 0bfh,0b7h,0c1h,0beh,0beh,0e3h,05dh,05dh,033h,0cdh,08dh,0dbh,065h,045h,06bh,0b4h
	defb 024h,0fdh,052h,052h,0e5h,09ah,092h,02fh,0f2h,0f0h,0efh,0f1h,0f1h,0cfh,0f1h,0f1h
	defb 09fh,0e3h,0e3h,09fh,063h,063h,09fh,0e3h,0e3h,0bfh,0c7h,0c7h,0feh,087h,086h,0beh
	defb 04fh,04eh,059h,017h,057h,048h,017h,047h,04dh,00ah,04ah,027h,00ch,024h,023h,006h
	defb 022h,011h,003h,011h,002h,000h,003h,000h,001h,000h,031h,0ffh,0d5h,0eeh,06fh,02eh
	defb 098h,06fh,007h,09fh,0e6h,0e6h,09fh,078h,078h,0efh,090h,090h,0b3h,02ch,0ach,030h
	defb 02fh,02fh,0f6h,0efh,0edh,068h,057h,043h,01dh,0f2h,0e2h,0edh,01ah,01ah,0cdh,036h
	defb 036h,097h,078h,068h,03bh,0f4h,0c4h,027h,0f9h,0d9h,07ch,09fh,09ch,0f8h,03fh,038h
	defb 0b1h,07fh,031h,073h,0deh,052h,0e3h,0deh,0c2h,0e7h,074h,064h,0c7h,0edh,0c5h,00ch
	defb 0cah,008h,0e1h,09eh,09eh,06fh,073h,053h,03eh,02fh,02eh,000h,03fh,000h,000h,000h
	defb 000h,000h,000h,000h,000h,010h,000h,020h,00eh,020h,0deh,033h,022h,0fch,0aeh,08ch
	defb 068h,0fch,068h,000h,0f8h,000h,000h,000h,000h,000h,001h,000h,000h,003h,000h,000h
	defb 01fh,000h,019h,00ch,009h,012h,038h,013h,014h,078h,017h,020h,050h,007h,070h,0a0h
	defb 03fh,041h,0e0h,05fh,0a2h,040h,03eh,004h,080h,07ch,07dh,0feh,082h,0f2h,0f3h,00dh
	defb 082h,0fbh,07dh,0a2h,07fh,025h,003h,00fh,002h,001h,023h,001h,0f2h,08fh,08eh,05bh
	defb 0fdh,059h,0b3h,0dfh,05bh,097h,0ech,064h,040h,0f3h,020h,063h,0cdh,00dh,05fh,0ebh
	defb 02bh,046h,07fh,039h,008h,077h,037h,027h,07bh,018h,05eh,0feh,042h,0aeh,0ddh,090h
	defb 04ah,07dh,074h,0abh,0feh,0f6h,02bh,0deh,0d6h,007h,0fah,0fah,04bh,0fdh,0b5h,0b9h
	defb 0deh,046h,0bch,0e5h,0a5h,040h,09bh,080h,0bfh,047h,044h,0ceh,07fh,071h,0fdh,03fh
	defb 03ah,07fh,083h,080h,09eh,067h,061h,080h,07fh,07fh,07dh,0feh,082h,0f2h,0f3h,00dh
	defb 082h,0fbh,07dh,0a2h,07fh,025h,003h,00fh,002h,001h,023h,001h,0f2h,08fh,08eh,003h
	defb 0e1h,001h,0b0h,0deh,058h,092h,0ebh,062h,041h,0f6h,026h,063h,0cdh,00dh,05fh,0ebh
	defb 02bh,046h,07fh,039h,008h,077h,037h,027h,07bh,018h,05eh,07eh,042h,02eh,05dh,090h
	defb 0cah,07dh,074h,0abh,0feh,0f6h,02bh,0deh,0d6h,007h,0fah,0fah,04bh,0fdh,0b5h,0b9h
	defb 0deh,046h,094h,0b5h,09dh,064h,0bbh,0b8h,0bfh,047h,044h,0ceh,07fh,071h,0fdh,03fh
	defb 03ah,07fh,083h,080h,09eh,067h,061h,080h,07fh,07fh,031h,0ffh,0d5h,0e0h,064h,020h
	defb 080h,079h,000h,098h,0efh,0e7h,09fh,077h,077h,0efh,090h,090h,0b7h,028h,0a8h,030h
	defb 02fh,02fh,0f6h,0efh,0edh,028h,057h,003h,0ddh,0b2h,0a2h,02dh,0dah,0dah,0cdh,036h
	defb 036h,097h,078h,068h,03bh,0f4h,0c4h,027h,0f9h,0d9h,0f8h,0fch,0feh,0feh,0ffh,0ffh
	defb 0ffh,0ffh,000h,000h,008h,008h,004h,000h,002h,001h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0feh,000h,0feh,000h,0f8h,000h,0e0h,000h,000h,00ch,001h,009h,001h,000h,060h,000h
	defb 000h,0c1h,000h,001h,083h,001h,003h,007h,003h,002h,007h,003h,000h,00fh,001h,007h
	defb 00dh,004h,030h,0f0h,02fh,024h,0c4h,01bh,0c0h,0a2h,0bfh,0aah,06eh,055h,07eh,0feh
	defb 081h,0f7h,0ffh,008h,06eh,0feh,091h,0dah,0eeh,025h,0f0h,0dfh,010h,0f0h,0efh,000h
	defb 0f8h,0efh,008h,0fch,0e7h,004h,0e8h,0f7h,010h,0d8h,0e7h,020h,0c8h,0f7h,030h,0c8h
	defb 0ffh,038h,005h,00fh,006h,006h,01fh,007h,001h,01dh,002h,007h,015h,004h,007h,005h
	defb 004h,002h,005h,001h,008h,01eh,009h,01fh,038h,018h,0b4h,0ech,04bh,0b2h,0eah,04dh
	defb 082h,0fah,07dh,044h,0beh,0bbh,0ech,0d2h,013h,0aah,0d6h,055h,0bah,0c6h,045h,07bh
	defb 0efh,0ach,080h,0ffh,070h,092h,0f9h,070h,081h,0eeh,060h,0a2h,0dfh,042h,0a2h,0cfh
	defb 042h,021h,0c7h,0c1h,003h,0e4h,0e0h,080h,0f2h,070h,005h,01fh,005h,000h,004h,000h
	defb 010h,000h,03eh,01ch,01ch,05dh,000h,010h,000h,082h,024h,082h,088h,00ah,089h,086h
	defb 00ch,084h,0abh,03fh,07ch,058h,0ffh,04fh,04ah,076h,066h,004h,05dh,034h,0a8h,022h
	defb 090h,048h,00ah,058h,064h,024h,050h,016h,01bh,026h,007h,0f8h,0f8h,0afh,029h,028h
	defb 053h,058h,04ch,009h,03ch,00eh,002h,001h,002h,011h,057h,010h,044h,075h,04ch,01ah
	defb 070h,038h,0d0h,0e0h,020h,0cch,0f4h,034h,018h,0f0h,0e0h,0f0h,0b0h,080h,064h,0ceh
	defb 04ah,018h,01eh,006h,02ah,0beh,076h,08ah,0f7h,0f7h,000h,006h,000h,046h,00ch,044h
	defb 020h,007h,020h,01eh,002h,01eh,000h,028h,000h,004h,02ch,004h,000h,00fh,000h,001h
	defb 015h,001h,014h,01ah,02ch,016h,095h,02eh,013h,056h,02fh,059h,05bh,067h,00eh,0cfh
	defb 071h,08bh,0cbh,0f5h,042h,003h,0bdh,012h,09fh,0edh,06ch,05eh,052h,038h,064h,026h
	defb 019h,0b9h,094h,0e7h,063h,084h,0fch,07ch,073h,0fbh,0efh,00ch,02fh,0f4h,054h,093h
	defb 0ffh,0afh,016h,0edh,0edh,0deh,0e5h,025h,0deh,0e9h,029h,01bh,07dh,0fdh,0bbh,0d5h
	defb 055h,073h,0adh,0adh,0f6h,06bh,06bh,0f6h,0ebh,0ebh,0f2h,0e2h,083h,049h,03bh,02eh
	defb 017h,00bh,002h,000h,07fh,000h,022h,0fdh,030h,000h,0a8h,000h,029h,01bh,016h,05ah
	defb 05fh,05bh,0fdh,0deh,042h,0cch,0ffh,013h,0a6h,0ffh,0c9h,01ah,0f7h,035h,038h,07fh
	defb 02fh,01eh,0adh,005h,05fh,0d8h,0b0h,0dbh,0ech,02ch,0feh,0c7h,0c7h,0fch,00eh,00eh
	defb 07ch,08eh,08eh,03ch,0ceh,0ceh,078h,09ch,09ch,0f8h,01ch,018h,0b8h,058h,058h,073h
	defb 0bbh,0b0h,000h,001h,000h,00eh,006h,00eh,014h,007h,01ch,028h,00eh,038h,058h,01eh
	defb 078h,030h,01ch,070h,071h,03ch,071h,061h,038h,061h,001h,030h,000h,006h,00fh,007h
	defb 00dh,00bh,00ah,00dh,015h,006h,00dh,097h,006h,002h,08fh,003h,005h,047h,005h,00ch
	defb 03fh,08ch,0bah,0d5h,055h,06fh,090h,090h,09fh,0efh,06fh,0beh,0cfh,04eh,07ch,09fh
	defb 09ch,0f8h,00eh,008h,0f0h,09dh,090h,001h,0ffh,001h,0e7h,074h,067h,0c3h,0f6h,0c3h
	defb 081h,0c3h,081h,000h,0b1h,000h,039h,079h,039h,070h,0e8h,064h,0e0h,0d0h,0c4h,0c4h
	defb 0a2h,08ch,005h,01fh,005h,000h,004h,000h,010h,000h,03eh,01ch,01ch,05dh,000h,010h
	defb 000h,080h,026h,080h,086h,00fh,086h,080h,000h,080h,007h,0f8h,0f8h,0afh,029h,028h
	defb 053h,058h,04ch,009h,03ch,00eh,002h,001h,002h,031h,07fh,030h,078h,049h,048h,002h
	defb 004h,000h,044h,07ah,042h,038h,064h,026h,019h,0b9h,094h,0e7h,063h,084h,0fch,07ch
	defb 073h,0fbh,0efh,00ch,02fh,0f4h,054h,093h,0ffh,0afh,005h,01fh,005h,000h,004h,000h
	defb 010h,000h,03eh,01ch,01ch,05dh,000h,010h,000h,085h,022h,081h,084h,001h,08ch,086h
	defb 00ch,084h,007h,0f8h,0f8h,0afh,029h,028h,053h,058h,04ch,009h,03ch,00eh,002h,001h
	defb 002h,069h,017h,040h,054h,01dh,074h,01ah,070h,038h,0f2h,0e2h,083h,049h,03bh,02eh
	defb 017h,00bh,002h,000h,07fh,000h,022h,0fdh,030h,000h,0a8h,000h,02fh,011h,00fh,04ch
	defb 05fh,053h,0fdh,0deh,042h,0cch,0ffh,013h,0a6h,0ffh,0c9h,01ah,0f7h,035h,038h,07fh
	defb 02fh,01eh,0adh,005h,09fh,058h,070h,05bh,0ech,0ach,00bh,03eh,00ah,000h,001h,001h
	defb 00dh,00bh,00ah,00dh,015h,006h,00dh,097h,006h,002h,08fh,003h,005h,047h,005h,00ch
	defb 03fh,08ch,07fh,000h,0bfh,000h,0bfh,000h,09fh,000h,08fh,000h,00fh,000h,087h,080h
	defb 003h,080h,002h,002h,00ch,00ch,000h,000h,083h,000h,0c7h,000h,0feh,000h,0fch,000h
	defb 0f9h,000h,09fh,060h,067h,00fh,0f3h,0f0h,09eh,06eh,061h,03fh,0d9h,0c7h,02fh,0dfh
	defb 0dfh,05dh,0bdh,0bfh,09dh,05dh,05fh,03bh,0fbh,0bfh,07bh,0b9h,0c4h,035h,0dch,0eah
	defb 0dah,02ch,035h,0f5h,08eh,0aah,0fah,087h,0f5h,0dbh,086h,0d4h,0e8h,0a7h,0efh,0eeh
	defb 0b1h,0abh,03bh,0bbh,03fh,03dh,0bdh,03fh,074h,077h,077h,000h,040h,00fh,011h,031h
	defb 02eh,027h,0e7h,058h,0cfh,04ch,032h,08fh,088h,075h,0f7h,0b0h,0b2h,0b7h,0f8h,0f2h
	defb 00fh,0f0h,04ah,0d9h,0eeh,034h,0ech,0dbh,016h,0fah,0fdh,007h,0fdh,0feh,003h,03eh
	defb 0bbh,041h,081h,07ch,083h,021h,0feh,001h,0f0h,0ffh,000h,07fh,0ffh,0ffh,03fh,0ffh
	defb 0ffh,07eh,0ffh,0ffh,03ch,0ffh,0ffh,011h,0ffh,0ffh,081h,0ffh,0ffh,0f3h,0ffh,0ffh
	defb 070h,0f8h,007h,0fch,0ffh,000h,080h,0ffh,000h,03ch,0ffh,000h,072h,000h,0e1h,0c8h
	defb 0e0h,018h,08ch,0ffh,08ch,0e6h,07fh,026h,0e6h,039h,000h,0d3h,09ch,030h,0abh,04eh
	defb 05ah,0f8h,08fh,081h,0f9h,057h,050h,0a1h,0f7h,0e0h,0a9h,0fbh,0e9h,0a4h,0fdh,0a4h
	defb 094h,0edh,0a4h,0a8h,055h,010h,098h,0edh,0c8h,0cch,075h,064h,070h,09bh,010h,080h
	defb 0ebh,080h,01eh,01eh,0e1h,033h,03fh,0cch,03ah,03fh,0c5h,01dh,01fh,0e3h,00dh,00eh
	defb 0f2h,001h,001h,0feh,000h,000h,0ffh,080h,080h,07fh,05ah,07fh,0aah,045h,0c2h,0c0h
	defb 0a2h,08bh,0a2h,000h,057h,00dh,014h,067h,04bh,05ch,0fah,0fbh,062h,07dh,09dh,044h
	defb 07ah,0bbh,0b2h,07fh,04eh,030h,0fch,0c8h,0a9h,0e0h,0d1h,0a8h,062h,050h,028h,062h
	defb 0d1h,062h,06fh,099h,063h,06dh,098h,062h,066h,09bh,003h,012h,002h,003h,013h,003h
	defb 042h,0abh,042h,0abh,0afh,0ebh,069h,0b4h,0a0h,0d5h,07fh,03dh,035h,0ebh,0e9h,088h
	defb 0ffh,074h,075h,073h,088h,0f0h,0f7h,00dh,05ah,05bh,0a6h,04eh,04ch,0b0h,0c4h,0c6h
	defb 03ah,026h,022h,0dah,004h,03dh,0ech,088h,0f4h,050h,068h,06eh,094h,014h,01ah,0e8h
	defb 0d4h,0dah,028h,07ch,0f6h,084h,02ch,0f6h,054h,018h,06eh,028h,03ah,04eh,00ah,030h
	defb 0ech,020h,0beh,07eh,0c1h,05fh,03fh,060h,0afh,09fh,0b0h,0d7h,0cfh,0d8h,06bh,0e7h
	defb 07ch,0b5h,0f3h,0beh,0dbh,0f8h,0dbh,0efh,07eh,06eh,004h,004h,0fbh,0c8h,0c8h,037h
	defb 0f8h,0f8h,007h,0f0h,0f0h,00fh,0e6h,0e7h,01ah,0f2h,0e0h,012h,045h,001h,04ch,0f2h
	defb 000h,013h,0d7h,0fah,02ah,07eh,077h,083h,00dh,00eh,0fah,054h,0fah,0d8h,008h,078h
	defb 008h,0bbh,0f5h,0c5h,07eh,0e7h,0e6h,080h,0f3h,040h,0f0h,05ch,050h,060h,0bch,0a0h
	defb 0c4h,07ch,044h,080h,0f9h,080h,008h,0f9h,008h,000h,0f1h,000h,051h,0f2h,050h,084h
	defb 0e6h,086h,076h,0bfh,0b7h,03bh,05fh,0dbh,0deh,0e5h,0a4h,0efh,0f2h,0d2h,0d1h,0ffh
	defb 0dfh,0efh,07eh,06eh,071h,09fh,091h,09ch,0efh,06ch,07eh,0e7h,087h,063h,0e3h,09ch
	defb 0b8h,0f8h,0c7h,02eh,0feh,031h,003h,0c7h,004h,0c0h,021h,001h,0f0h,098h,090h,038h
	defb 0dch,018h,031h,0dfh,0d1h,07ch,09fh,083h,0c3h,0c3h,03ch,0bch,0bdh,043h,0fdh,0efh
	defb 003h,005h,0fdh,0fdh,003h,003h,003h,002h,003h,002h,0c0h,085h,085h,081h,041h,001h
	defb 081h,001h,000h,000h,001h,001h,001h,003h,001h,082h,087h,080h,004h,09ah,000h,01ch
	defb 015h,014h,05ah,07fh,0aah,045h,0fah,0c0h,0bah,0ffh,0bah,064h,0dfh,05dh,06ch,0d7h
	defb 055h,042h,0feh,0c3h,07eh,07dh,0bdh,044h,07ah,0bbh,0b2h,07fh,04eh,030h,0fdh,0c8h
	defb 0a8h,0e3h,0d0h,0a9h,063h,051h,028h,063h,0d0h,063h,06fh,099h,063h,06dh,098h,062h
	defb 066h,09bh,003h,012h,002h,003h,0f3h,003h,0c2h,0ebh,0c2h,0cbh,06fh,04bh,019h,0fch
	defb 018h,0f5h,0ffh,0fdh,035h,0ebh,0e9h,088h,0ffh,074h,05ah,07fh,0aah,045h,0c2h,0c0h
	defb 0aah,0b3h,0aah,044h,057h,025h,004h,05fh,073h,05ch,0fah,0fbh,062h,07dh,09dh,044h
	defb 07ah,0bbh,0b2h,07fh,04eh,030h,0fch,0c8h,0a9h,0e0h,0d1h,0a8h,062h,053h,029h,063h
	defb 0d0h,062h,06fh,099h,063h,06dh,098h,062h,066h,09bh,003h,012h,002h,003h,013h,003h
	defb 042h,02bh,042h,0abh,0efh,0abh,069h,034h,0a0h,0d5h,07fh,03dh,035h,0ebh,0e9h,088h
	defb 0ffh,074h,0d7h,0fah,02ah,07eh,077h,083h,00dh,00eh,0fah,054h,0fah,0d8h,064h,002h
	defb 07ch,0b9h,0c7h,0b9h,0ffh,0f7h,0c7h,0feh,0f7h,076h,001h,0f3h,0c1h,07ch,09fh,083h
	defb 0c3h,0c3h,03ch,0bch,0bdh,043h,0fdh,0efh,003h,005h,0fdh,0fdh,003h,003h,003h,002h
	defb 003h,002h,000h,000h,008h,000h,010h,000h,001h,000h,005h,000h,041h,040h,0c0h,080h
	defb 0c0h,080h,002h,002h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,011h,000h,000h,003h,000h,000h,05bh,000h,000h,08fh,000h
	defb 000h,000h,000h,000h,0bch,00ch,003h,02eh,000h,001h,0f8h,000h,000h,01ch,000h,0e0h
	defb 047h,040h,0b8h,0ffh,078h,000h,0ffh,07eh,000h,07fh,000h,000h,040h,040h,080h,0ffh
	defb 07fh,000h,0c0h,000h,000h,0e0h,000h,008h,0f0h,020h,00ch,0f8h,060h,004h,0fch,0f0h
	defb 002h,0ech,060h,012h,066h,004h,012h,0f4h,0c4h,062h,0c0h,080h,000h,0c0h,080h,000h
	defb 0c0h,080h,000h,0c0h,080h,000h,0c0h,080h,000h,0e0h,080h,060h,038h,008h,030h,003h
	defb 030h,0b0h,023h,001h,000h,001h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,0c7h,0c8h,037h,0ffh,090h,000h,0e3h,01ch,01eh
	defb 0fbh,017h,007h,0f6h,00dh,00dh,00eh,018h,039h,003h,01eh,01eh,000h,000h,000h,0b4h
	defb 043h,0bfh,0b4h,074h,062h,07eh,0ceh,0c0h,07eh,08ch,080h,03eh,0e0h,0e0h,070h,070h
	defb 08ch,0fch,008h,000h,000h,000h,002h,09dh,0f1h,006h,017h,021h,0b0h,033h,003h,0a0h
	defb 090h,030h,0a1h,092h,020h,0a0h,005h,0a2h,0a1h,009h,0a1h,0a2h,05eh,024h,061h,05bh
	defb 02eh,060h,0e3h,0e4h,01bh,0f0h,0f0h,00fh,079h,059h,086h,01fh,006h,060h,00fh,001h
	defb 010h,0afh,060h,080h,0d6h,0e4h,002h,0fbh,0d0h,026h,00dh,01eh,0f1h,01eh,011h,0e0h
	defb 0e1h,0c0h,000h,0c8h,0c8h,008h,096h,032h,024h,032h,029h,015h,0ffh,082h,001h,05bh
	defb 0c8h,007h,05fh,0d1h,026h,057h,041h,0a6h,073h,001h,006h,023h,001h,006h,0e1h,003h
	defb 004h,049h,003h,084h,015h,0c7h,008h,0b7h,051h,08eh,01ch,02eh,021h,00ch,027h,020h
	defb 006h,027h,020h,026h,013h,030h,027h,013h,030h,003h,011h,010h,00bh,011h,018h,00bh
	defb 011h,018h,05bh,001h,0e6h,02ah,0a8h,047h,06bh,0e9h,006h,07bh,06dh,086h,02eh,0a8h
	defb 047h,03ah,01ch,0c7h,073h,014h,08fh,0d0h,087h,00eh,075h,02ah,0c5h,0ebh,08ch,073h
	defb 086h,0b3h,04ch,0cfh,041h,03ch,0e3h,0a1h,01ch,076h,0b5h,008h,0feh,03dh,080h,0eeh
	defb 06dh,090h,097h,051h,0eeh,067h,0b9h,0c6h,0a6h,030h,0ceh,0c6h,072h,08ch,004h,0b4h
	defb 048h,042h,0a0h,018h,022h,000h,098h,082h,000h,098h,011h,009h,018h,01dh,004h,018h
	defb 00dh,004h,018h,00ah,000h,01eh,003h,000h,00eh,00dh,00ch,002h,007h,006h,000h,003h
	defb 002h,000h,0cbh,082h,004h,0a7h,085h,040h,087h,086h,079h,00ch,091h,06fh,035h,0b3h
	defb 04ch,01fh,08dh,040h,006h,086h,079h,0a7h,040h,01dh,08eh,0edh,010h,0ceh,02bh,0d0h
	defb 0e5h,010h,0ebh,075h,08eh,0f1h,098h,0e4h,00ah,0dbh,014h,00ah,057h,0a2h,05ch,0abh
	defb 02ah,0d4h,08bh,008h,090h,099h,018h,080h,0b9h,018h,000h,079h,030h,000h,0f8h,030h
	defb 000h,0f8h,060h,000h,0d4h,0d8h,000h,0eah,090h,00ch,0fdh,060h,000h,07bh,079h,004h
	defb 058h,03bh,007h,0a6h,03fh,000h,03fh,019h,000h,009h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,0cfh,0edh,010h,027h,054h,0a8h,0efh,008h,0f0h,0deh,012h,0a1h,0feh,026h
	defb 001h,0f7h,007h,000h,01fh,00fh,000h,07bh,01bh,004h,0d8h,024h,01ah,0bch,042h,03ch
	defb 03eh,040h,0beh,02fh,052h,0bch,025h,05bh,0bch,039h,045h,0bah,039h,041h,0beh,030h
	defb 008h,0f7h,017h,021h,0b0h,033h,003h,0a0h,090h,030h,0a1h,092h,020h,0a0h,004h,0a0h
	defb 0a1h,00bh,0a2h,0a0h,05fh,025h,060h,05bh,02eh,060h,0e3h,0e4h,01bh,0f0h,0f0h,00fh
	defb 079h,059h,086h,01fh,006h,060h,0cfh,081h,010h,08fh,000h,000h,0d6h,0e4h,002h,0fbh
	defb 0d0h,026h,00dh,01eh,0f1h,01eh,011h,0e0h,0e1h,0c0h,000h,0d4h,0cch,000h,080h,000h
	defb 000h,032h,029h,015h,0ffh,082h,001h,05bh,0c8h,007h,0e3h,0e4h,01bh,0f0h,0f0h,00fh
	defb 079h,059h,086h,01fh,006h,060h,00fh,081h,090h,04fh,080h,0c0h,0d6h,0e4h,002h,0fbh
	defb 0d0h,026h,00dh,01eh,0f1h,01eh,011h,0e0h,0e1h,0c0h,000h,0d4h,0d4h,014h,08ah,032h
	defb 038h,032h,029h,015h,0ffh,082h,001h,05bh,0c8h,007h,0cbh,082h,004h,0a7h,085h,040h
	defb 087h,086h,079h,00ch,091h,06fh,035h,0b3h,04ch,01fh,08dh,040h,014h,080h,060h,0a7h
	defb 047h,018h,08eh,0edh,010h,0ceh,02bh,0d0h,0e5h,010h,0ebh,075h,08eh,0f1h,098h,0e4h
	defb 00ah,0dbh,014h,00ah,077h,022h,01ch,02bh,0aah,054h,0f7h,060h,00dh,07dh,070h,000h
	defb 058h,03bh,007h,0a6h,03fh,000h,03fh,019h,000h,009h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,04fh,06dh,090h,0e7h,054h,028h,0efh,008h,0f0h,0deh,012h,0a1h,0feh,026h
	defb 001h,0f7h,007h,000h,01fh,00fh,000h,07bh,01bh,004h,000h,007h,003h,00fh,007h,01fh
	defb 00fh,03fh,01fh,07eh,01fh,07ch,01fh,0fch,03fh,0f9h,0ffh,0ffh,0feh,0feh,0f8h,0f8h
	defb 0f0h,0f0h,060h,06ch,0c0h,0dch,084h,0bah,084h,0bbh,0ffh,0ffh,001h,001h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h,000h,0f0h,003h,086h,003h,003h,023h,023h
	defb 071h,071h,024h,024h,004h,004h,00ch,08ch,00ch,08ch,01ch,0dch,018h,098h,010h,0d0h
	defb 000h,0c0h,000h,080h,000h,098h,000h,038h,000h,0b8h,000h,098h,000h,000h,021h,021h
	defb 071h,071h,063h,043h,0c6h,096h,080h,0b0h,0c1h,0e1h,0d0h,0f8h,0d0h,0f8h,0e8h,0e8h
	defb 0f0h,06ch,060h,0e0h,05eh,050h,0e8h,01eh,018h,0dch,03eh,03ch,0dch,03eh,03ch,0dch
	defb 03fh,03ch,03fh,0fbh,03bh,03ch,0f3h,033h,07ch,0f3h,073h,05eh,0f1h,051h,02fh,0f4h
	defb 024h,02fh,0feh,02eh,01fh,0f6h,016h,01fh,0f2h,012h,0ffh,04fh,040h,06fh,09fh,090h
	defb 062h,09eh,09dh,00bh,0f7h,0f4h,018h,0f7h,0e7h,09bh,077h,064h,0dch,03bh,02bh,0ffh
	defb 029h,009h,083h,0fch,07ch,0e0h,0ffh,01fh,03eh,03fh,0c1h,0beh,0bfh,041h,0ffh,0ffh
	defb 000h,006h,0ffh,0f9h,078h,087h,087h,01ch,0fbh,01bh,06ch,09fh,09ch,036h,0cfh,0ceh
	defb 016h,0efh,0eeh,014h,0efh,0ech,038h,0c7h,0c4h,038h,0c6h,0c4h,0f8h,006h,006h,0fah
	defb 006h,006h,03dh,0f6h,032h,07dh,0eeh,06ah,002h,0e7h,001h,000h,043h,000h,008h,010h
	defb 000h,011h,024h,001h,002h,006h,006h,010h,01fh,011h,0ech,057h,054h,078h,0ach,088h
	defb 0d0h,074h,070h,074h,0deh,054h,03eh,059h,008h,03eh,0bfh,027h,007h,094h,01ch,09fh
	defb 04eh,006h,001h,04eh,000h,067h,0f9h,079h,001h,00eh,006h,028h,057h,0a3h,0d7h,038h
	defb 0a8h,099h,0e6h,0e6h,01ch,0fbh,09bh,0feh,07dh,07dh,007h,028h,008h,02eh,03bh,03ah
	defb 035h,06bh,02bh,021h,07eh,03eh,031h,06eh,02eh,033h,02ch,02ch,01bh,034h,014h,01ah
	defb 035h,014h,096h,0e9h,089h,006h,0b9h,019h,007h,0d8h,018h,083h,01dh,01dh,09eh,025h
	defb 001h,0aah,0f1h,0b5h,025h,0feh,03ah,01eh,003h,002h,07fh,0bbh,0b8h,079h,0b5h,0b6h
	defb 0b2h,0dbh,09dh,0deh,067h,041h,068h,0f7h,0e7h,0d6h,079h,071h,02ah,0f5h,051h,0c4h
	defb 0bah,0b8h,00ch,013h,000h,006h,00ah,002h,005h,00fh,003h,002h,007h,001h,009h,00bh
	defb 008h,005h,004h,004h,002h,003h,002h,000h,001h,000h,00ah,089h,009h,001h,0e3h,001h
	defb 03dh,0b2h,032h,002h,04fh,002h,08fh,015h,004h,008h,0cfh,08fh,084h,066h,004h,088h
	defb 0bch,088h,0fbh,005h,005h,071h,09eh,090h,0abh,07dh,02dh,06ah,0d7h,057h,056h,0abh
	defb 0abh,0d4h,06fh,04fh,02dh,0d6h,016h,06fh,098h,018h,0dfh,0deh,0deh,00dh,06ah,008h
	defb 004h,02fh,005h,003h,01eh,002h,003h,00fh,003h,001h,007h,001h,000h,003h,000h,000h
	defb 000h,000h,09bh,0e5h,0e5h,0d7h,029h,029h,0e7h,0dah,0dah,0efh,017h,017h,01eh,0ffh
	defb 0feh,0fch,0feh,0fch,000h,0f9h,000h,002h,003h,003h,0ffh,083h,083h,0ffh,082h,082h
	defb 0ffh,084h,084h,0ffh,049h,049h,07fh,0f1h,071h,03fh,0e3h,023h,03eh,0ceh,04eh,078h
	defb 098h,098h,03dh,0f6h,032h,07dh,0eeh,06ah,002h,0e7h,001h,000h,043h,000h,008h,013h
	defb 000h,013h,027h,003h,006h,004h,004h,011h,019h,011h,001h,04eh,000h,067h,0f9h,079h
	defb 001h,0feh,006h,060h,0b7h,023h,017h,018h,018h,099h,0e6h,0e6h,01ch,0fbh,09bh,0feh
	defb 07dh,07dh,03dh,0f6h,032h,07dh,0eeh,06ah,002h,0e7h,001h,000h,043h,000h,008h,010h
	defb 000h,014h,022h,005h,003h,005h,001h,010h,01fh,011h,0ech,057h,054h,078h,0ach,088h
	defb 0d0h,074h,070h,074h,0deh,054h,03eh,059h,008h,0beh,03fh,027h,007h,094h,01ch,09fh
	defb 04eh,006h,001h,04eh,000h,067h,0f9h,079h,001h,00eh,006h,068h,027h,073h,0d7h,078h
	defb 0e8h,099h,0e6h,0e6h,01ch,0fbh,09bh,0feh,07dh,07dh,00ah,089h,009h,001h,0e3h,001h
	defb 03dh,0b2h,032h,002h,04fh,002h,083h,018h,003h,00fh,0c9h,088h,080h,067h,007h,088h
	defb 0bch,088h,0fbh,005h,005h,071h,09eh,090h,083h,075h,005h,04ah,097h,047h,0eeh,053h
	defb 0d3h,0f4h,03fh,03fh,06dh,0b6h,0b6h,02fh,0d8h,018h,081h,000h,087h,080h,000h,083h
	defb 002h,000h,003h,002h,000h,003h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,02bh,000h,03bh,013h,000h,033h,021h,000h,061h,021h,000h,061h,040h,000h
	defb 0c0h,080h,000h,080h,080h,000h,080h,000h,000h,000h,006h,001h,0ffh,005h,003h,0feh
	defb 002h,007h,0fdh,009h,007h,0fah,00ah,007h,0fbh,019h,002h,0f2h,019h,00bh,0f8h,011h
	defb 00ch,0f0h,0f7h,0f8h,00fh,03fh,0ffh,0c0h,087h,087h,078h,0e0h,080h,01fh,0c8h,05ch
	defb 037h,0c0h,0e0h,03fh,0c9h,07eh,076h,043h,0c3h,0bch,0f7h,00fh,0f8h,0ffh,0ffh,000h
	defb 0f0h,0f0h,00fh,001h,001h,0feh,01fh,01fh,0e0h,077h,058h,088h,0f8h,078h,007h,0f7h
	defb 0fah,008h,080h,0c0h,07fh,0f0h,0c0h,03fh,0e0h,0f0h,01fh,0f0h,0f0h,00fh,0f0h,0f0h
	defb 00fh,038h,0f0h,0cfh,0f8h,0d0h,007h,078h,0f0h,087h,001h,00fh,0f1h,011h,00ch,0f0h
	defb 011h,008h,0f0h,012h,008h,0f0h,012h,005h,0f0h,035h,003h,0f0h,055h,005h,0f4h,0a0h
	defb 01fh,0e2h,0c3h,0bfh,03ch,0c6h,047h,039h,0e7h,0fbh,0f8h,063h,0e1h,09dh,089h,0f8h
	defb 076h,064h,0fdh,0fbh,082h,0efh,085h,001h,006h,002h,0e8h,0f8h,017h,0f0h,037h,00fh
	defb 0e4h,0f8h,01bh,003h,0f3h,0fch,0dch,0fch,023h,0dfh,0f1h,020h,0efh,0fbh,01bh,0d0h
	defb 0ffh,030h,05ch,070h,0a7h,06ch,0f0h,097h,0a4h,0d8h,05bh,0e4h,0f8h,01bh,0f4h,0f8h
	defb 00bh,07ch,0f8h,08bh,0dch,0f4h,0e7h,03ch,0f8h,023h,06ch,006h,0e4h,0ach,01ch,0ech
	defb 048h,015h,040h,05ch,01ah,058h,01ch,02ch,00ch,00ch,075h,045h,04fh,073h,023h,01dh
	defb 03ah,03ah,000h,003h,001h,040h,061h,040h,000h,045h,000h,001h,001h,001h,004h,011h
	defb 04ch,033h,0fbh,04bh,087h,0cfh,08dh,0e7h,0e6h,0e2h,0a0h,0f0h,060h,041h,081h,081h
	defb 040h,0e0h,0c0h,0c0h,080h,080h,09ch,0d2h,04ch,0c7h,0fbh,0a0h,0d0h,0c1h,020h,069h
	defb 06ah,098h,01ah,03eh,017h,00ah,09ch,085h,05eh,05ch,048h,00ah,00eh,004h,046h,01ah
	defb 0d8h,00ch,0f8h,082h,05ch,0f1h,063h,0cdh,0f4h,036h,0bch,0bfh,09fh,036h,0afh,007h
	defb 023h,03eh,012h,0a9h,037h,091h,0cbh,054h,0d0h,091h,01eh,08ah,016h,05fh,00fh,007h
	defb 04bh,00ah,0cbh,03eh,006h,09fh,0f7h,083h,0e8h,0bfh,091h,0b0h,07bh,049h,0e1h,076h
	defb 012h,0d1h,0f7h,033h,0e3h,0e4h,028h,048h,099h,094h,074h,075h,08ch,0efh,0fdh,011h
	defb 0ffh,0feh,000h,03fh,037h,0c0h,033h,03fh,0c8h,090h,09ah,069h,0a4h,039h,059h,0ach
	defb 0c7h,0cah,03ah,0e9h,06dh,0f2h,0c9h,0cdh,0b2h,0f8h,0bch,014h,0eeh,08ah,094h,0ech
	defb 048h,0b4h,0dch,049h,0f0h,0d8h,009h,07bh,068h,083h,003h,00dh,008h,003h,00eh,02ah
	defb 031h,007h,071h,030h,004h,0f0h,070h,002h,0f0h,0f4h,001h,0f4h,0e4h,000h,0e4h,0c2h
	defb 000h,0c6h,08ch,07eh,010h,0beh,0f1h,08eh,0deh,0c0h,0bfh,0ffh,080h,0ffh,001h,028h
	defb 003h,001h,003h,001h,000h,000h,000h,000h,028h,000h,018h,008h,006h,020h,020h,03fh
	defb 0e1h,081h,0beh,040h,000h,0ffh,066h,042h,0feh,0b0h,0dah,0b0h,002h,007h,002h,007h
	defb 00ch,004h,038h,0a8h,0c0h,028h,078h,050h,020h,070h,090h,0b0h,010h,094h,024h,000h
	defb 006h,012h,060h,013h,052h,040h,053h,022h,000h,033h,004h,01ch,004h,08eh,01dh,08dh
	defb 007h,00dh,084h,043h,006h,0c2h,020h,000h,0e0h,0d8h,000h,0f8h,028h,000h,038h,008h
	defb 000h,008h,005h,07eh,000h,00eh,0ffh,0f1h,044h,066h,0bah,088h,0fch,08ch,000h,000h
	defb 000h,000h,000h,001h,001h,000h,001h,001h,000h,001h,06ch,006h,0e4h,0ach,01ch,0ech
	defb 048h,015h,040h,05ch,01ah,058h,01ch,02ch,00ch,00dh,075h,045h,04fh,073h,023h,01dh
	defb 03ah,03ah,000h,003h,001h,040h,061h,040h,000h,045h,000h,021h,031h,021h,000h,001h
	defb 000h,07bh,0dbh,05bh,087h,0cfh,08dh,0e7h,0e6h,0e2h,0a0h,0f0h,060h,041h,081h,081h
	defb 040h,0e0h,0c0h,0c1h,083h,081h,090h,0d0h,040h,0c7h,0fdh,0a5h,0d0h,0c1h,020h,069h
	defb 06ah,098h,01ah,03eh,017h,00ah,09ch,085h,05eh,05ch,048h,00ah,00eh,004h,006h,01ah
	defb 018h,08ch,0f8h,082h,05ch,0f1h,063h,0cdh,0f4h,036h,000h,003h,001h,040h,061h,040h
	defb 000h,045h,000h,001h,001h,001h,004h,011h,064h,033h,0fbh,04bh,087h,0cfh,08dh,0e7h
	defb 0e6h,0e2h,0a0h,0f0h,060h,041h,081h,081h,040h,0e0h,0c0h,0c0h,080h,080h,09dh,0d1h
	defb 04fh,0c7h,0fbh,000h,0d0h,0c1h,020h,069h,06ah,098h,01ah,03eh,017h,00ah,09ch,085h
	defb 05eh,05ch,048h,00ah,00eh,004h,046h,01ah,058h,00ch,0f8h,082h,05ch,0f1h,063h,0cdh
	defb 0f4h,036h,08eh,070h,01eh,0beh,0c0h,0bfh,0f5h,0c0h,0dfh,0c1h,0ebh,0c1h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,028h,000h,001h,001h,01fh,0c1h,081h,0beh
	defb 06fh,000h,0ffh,0fch,046h,0fch,000h,0f2h,000h,000h,002h,000h,002h,007h,002h,007h
	defb 00ch,004h,000h,000h,000h,000h,000h,000h,007h,000h,000h,03ch,03bh,03bh,07ch,05fh
	defb 05fh,07eh,05bh,059h,07fh,059h,058h,07fh,058h,058h,000h,000h,000h,000h,000h,000h
	defb 083h,082h,082h,07eh,081h,081h,02eh,0d1h,0d1h,01ch,0e3h,0e3h,03ch,0c3h,0c3h,0fch
	defb 003h,003h,000h,000h,000h,0feh,080h,080h,09fh,078h,078h,03fh,0dch,0dch,03fh,0dch
	defb 0dch,03fh,0ceh,0ceh,01fh,0eeh,0eeh,01fh,0eeh,0eeh,000h,000h,004h,004h,000h,006h
	defb 082h,080h,082h,083h,080h,083h,0c1h,0c2h,0c1h,0c1h,040h,041h,0c1h,040h,041h,0c1h
	defb 040h,041h,07fh,058h,058h,07fh,04ch,04ch,07fh,06ch,06ch,07fh,07ch,07ch,07fh,076h
	defb 076h,0ffh,0d0h,0d0h,0f0h,0cfh,0cfh,078h,0c7h,047h,0feh,001h,001h,0ffh,000h,000h
	defb 0ffh,000h,000h,0deh,021h,021h,084h,07bh,07bh,0c0h,03fh,03fh,0f0h,03fh,00fh,07dh
	defb 09fh,082h,01eh,0e7h,0e7h,09fh,066h,066h,00fh,0f6h,0f6h,00fh,0f6h,0f6h,00fh,0f4h
	defb 0f4h,04fh,0f0h,0b0h,0dfh,0e0h,020h,01fh,06eh,0eeh,0c1h,041h,041h,0c0h,041h,040h
	defb 040h,0e0h,0e0h,0a0h,050h,050h,091h,060h,061h,0d1h,028h,029h,0d3h,078h,07bh,092h
	defb 0f8h,0fbh,05fh,0e0h,060h,0b0h,0d7h,0d0h,040h,0a0h,000h,000h,0c0h,000h,00bh,08eh
	defb 00ch,000h,0d8h,040h,000h,061h,020h,06ch,008h,00ch,03ch,0c7h,0c7h,0ffh,082h,082h
	defb 03ch,0e3h,020h,01eh,032h,012h,01eh,0b3h,012h,05fh,05bh,05bh,02fh,037h,023h,027h
	defb 03dh,0a9h,0a1h,0e1h,061h,080h,0c0h,080h,014h,018h,008h,023h,021h,021h,040h,049h
	defb 040h,007h,083h,0a6h,05dh,0ffh,044h,0e6h,0dfh,005h,03ah,0d8h,0dbh,0fah,008h,00bh
	defb 07ah,08ch,00bh,0fah,08ch,08bh,078h,09ch,099h,0f8h,01ch,019h,0e9h,01ch,009h,0e9h
	defb 01eh,009h,06fh,01bh,018h,07ch,097h,004h,06fh,0f9h,071h,036h,0ffh,03ah,03bh,03fh
	defb 03ch,01fh,01bh,018h,00eh,04dh,00dh,04fh,06ch,04ch,057h,0fch,0b8h,0f7h,0ach,088h
	defb 0ffh,0cch,088h,0fbh,0c6h,004h,0aah,0d7h,045h,009h,0fch,0ceh,049h,0b4h,096h,0fdh
	defb 068h,06ah,05eh,0f3h,091h,024h,0ffh,0c7h,01dh,0ffh,0e2h,043h,0bch,0bch,037h,0c8h
	defb 0c8h,0dfh,060h,060h,079h,0b7h,0b7h,07fh,093h,093h,06dh,09eh,08dh,0ech,0beh,02ch
	defb 0c8h,06eh,048h,08ch,06eh,00ch,08ch,0deh,08ch,01ch,0beh,01ch,03ch,0feh,03ch,0fch
	defb 0feh,0fch,047h,074h,044h,007h,03ch,004h,027h,01ch,004h,027h,03eh,026h,017h,00eh
	defb 006h,013h,00fh,003h,003h,00fh,003h,001h,007h,001h,0e6h,0feh,0e6h,0e0h,0a2h,0a0h
	defb 0e1h,0b1h,081h,0c3h,07eh,032h,0beh,06bh,069h,0f2h,05fh,05dh,0cch,057h,044h,0c0h
	defb 068h,040h,07bh,06dh,04dh,0dbh,07ch,02ch,00dh,0feh,0f6h,0e5h,0deh,0deh,0f7h,06ah
	defb 06ah,097h,0fah,072h,007h,08bh,003h,028h,03eh,039h,0fdh,0feh,0fdh,0f9h,0fch,0f9h
	defb 0fah,0fch,0fah,0f2h,0f8h,0f2h,0e4h,070h,064h,0c9h,060h,049h,000h,0c4h,011h,060h
	defb 00eh,0e1h,000h,003h,000h,000h,001h,000h,000h,000h,000h,001h,000h,001h,001h,000h
	defb 003h,002h,000h,006h,002h,000h,006h,001h,000h,00fh,0f7h,0cbh,0cbh,064h,0dfh,043h
	defb 030h,0fch,030h,00ch,077h,014h,03fh,06fh,020h,01dh,036h,012h,00fh,01fh,00fh,000h
	defb 000h,000h,0deh,0afh,0a6h,043h,0fdh,0cdh,017h,02bh,00bh,07eh,0e3h,042h,08ch,0f2h
	defb 070h,0fch,004h,004h,0e0h,0f8h,0e0h,000h,000h,000h,004h,0ceh,005h,00eh,098h,00bh
	defb 00ch,018h,00fh,01ch,030h,017h,019h,030h,01fh,039h,020h,02fh,033h,060h,03fh,073h
	defb 0e0h,07fh,05fh,0e0h,060h,0b0h,0d7h,0d0h,040h,0a0h,000h,000h,0c0h,000h,00bh,08eh
	defb 00ch,006h,0d9h,041h,007h,067h,027h,068h,008h,008h,03ch,0c7h,0c7h,0ffh,082h,082h
	defb 03ch,0e3h,020h,01eh,032h,012h,01eh,0b3h,012h,05fh,05bh,05bh,0afh,0b7h,0a3h,027h
	defb 03dh,029h,0a1h,0e1h,061h,080h,0c0h,080h,014h,018h,008h,037h,039h,009h,044h,07dh
	defb 07ch,003h,0a3h,082h,05dh,0dfh,044h,0e6h,0dfh,005h,05fh,0e0h,060h,0b0h,0d7h,0d0h
	defb 040h,0a0h,000h,000h,0c0h,000h,00bh,08eh,00ch,000h,0d8h,040h,000h,060h,022h,06eh
	defb 008h,00eh,03ch,0c7h,0c7h,0ffh,082h,082h,03ch,0e3h,020h,01eh,032h,012h,01eh,0b3h
	defb 012h,05fh,05bh,05bh,02fh,0b7h,023h,027h,03dh,029h,0a1h,0e1h,061h,080h,0c0h,080h
	defb 014h,018h,008h,023h,021h,021h,040h,045h,050h,013h,08bh,0b2h,05dh,0ffh,044h,0e6h
	defb 0dfh,005h,0e6h,0feh,0e6h,0e0h,0a2h,0a0h,0e1h,0b1h,081h,0c3h,07eh,032h,0beh,06bh
	defb 069h,0f0h,05fh,05fh,0c8h,05ch,048h,0c0h,060h,040h,07bh,06dh,04dh,0dbh,07ch,02ch
	defb 00dh,0feh,0f6h,0e5h,0deh,0deh,0f7h,06ah,06ah,017h,0fah,0f2h,007h,00bh,003h,018h
	defb 01eh,019h,0f3h,0d8h,0d3h,067h,0dbh,043h,036h,0ffh,035h,008h,074h,010h,03fh,06fh
	defb 020h,01dh,036h,012h,00fh,01fh,00fh,000h,000h,000h,0beh,06fh,0a6h,0abh,055h,045h
	defb 05fh,0bbh,09bh,01eh,033h,012h,08ch,0f2h,070h,0fch,004h,004h,0e0h,0f8h,0e0h,000h
	defb 000h,000h,030h,058h,010h,023h,0b4h,020h,047h,0ebh,040h,00fh,0d7h,000h,01fh,0a7h
	defb 000h,02eh,09eh,011h,02ch,09ch,013h,028h,038h,037h,000h,000h,000h,0ffh,0efh,00fh
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,00fh,00fh,0f0h,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,007h,005h,005h,0f3h,00ch,00ch,0fch,0ffh,003h,0feh,0ffh,001h,0ffh,0ffh
	defb 000h,07fh,07fh,080h,003h,003h,0fch,00fh,00fh,0f0h,030h,02fh,020h,0c1h,05ah,040h
	defb 0e6h,025h,024h,021h,0c7h,0c1h,0b6h,0d7h,056h,095h,0e7h,065h,0c6h,0f6h,036h,0c0h
	defb 0f1h,030h,00fh,07fh,030h,050h,07fh,06fh,040h,07bh,070h,052h,07eh,07eh,076h,02fh
	defb 029h,070h,038h,030h,071h,010h,011h,040h,035h,020h,080h,080h,07fh,0e0h,0e0h,01fh
	defb 07fh,0ffh,080h,03fh,03fh,000h,01fh,09fh,000h,02fh,07fh,030h,01fh,03fh,010h,00fh
	defb 05fh,080h,03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh,022h,08fh,0cbh,008h,090h,0b5h
	defb 010h,060h,0a0h,0a0h,0c4h,040h,044h,0d0h,058h,043h,080h,0f3h,070h,008h,0f1h,0f0h
	defb 08ch,0f1h,0b0h,0bch,0e0h,060h,078h,094h,094h,072h,0feh,07eh,072h,06eh,06eh,034h
	defb 02ah,028h,044h,024h,023h,051h,03ah,020h,037h,07dh,04dh,0f9h,07eh,006h,0ach,0efh
	defb 053h,0a7h,0e7h,058h,0b3h,073h,04ch,0d0h,070h,02fh,066h,05fh,0a9h,0d6h,0dfh,069h
	defb 042h,0bbh,03dh,092h,07bh,06dh,022h,0fbh,0ddh,0c6h,0ffh,039h,0c2h,0ffh,03dh,047h
	defb 07fh,0b8h,0e2h,022h,01ch,09bh,05dh,069h,017h,098h,0e8h,044h,0cbh,0bbh,079h,0ffh
	defb 086h,07fh,0ffh,080h,070h,0f0h,08fh,030h,0f0h,0cfh,064h,09ah,018h,086h,07ah,07ah
	defb 032h,0feh,0ceh,0fah,0ffh,006h,09ah,09eh,066h,01ah,01eh,0e6h,030h,03ch,0cch,075h
	defb 07bh,089h,058h,0f8h,027h,069h,0b9h,016h,06dh,09dh,012h,076h,08eh,009h,033h,04fh
	defb 00ch,03bh,017h,014h,039h,01fh,01eh,01dh,00bh,00ah,0c2h,0fah,03dh,0c1h,0f9h,03eh
	defb 0dfh,0f2h,020h,0d7h,0e4h,024h,0f1h,0feh,010h,0fbh,0feh,00ah,0fdh,0ffh,003h,0eeh
	defb 0e7h,011h,038h,0f8h,0c7h,038h,0f8h,0c7h,0ddh,03dh,022h,03fh,05fh,040h,06fh,09fh
	defb 090h,0ffh,00fh,000h,0ffh,00fh,000h,0dfh,03fh,020h,065h,07bh,099h,0edh,0f3h,011h
	defb 0cdh,0f6h,034h,0ddh,0eah,028h,09ch,0eah,068h,03ch,0dah,0d8h,038h,0deh,0d8h,038h
	defb 0d4h,0d0h,01eh,00dh,00dh,01eh,045h,005h,08eh,0c1h,081h,006h,0c9h,009h,082h,095h
	defb 085h,006h,033h,003h,007h,032h,006h,02bh,033h,02bh,0dfh,0cch,02ch,0a3h,0e8h,062h
	defb 038h,0dfh,0c7h,017h,0efh,0e8h,01fh,0f0h,0f0h,08fh,0ffh,07fh,044h,0fbh,0b8h,0a4h
	defb 07ch,05bh,0f6h,0cfh,0c9h,01ah,037h,095h,0d0h,0efh,02fh,024h,0dfh,0dbh,0edh,07eh
	defb 072h,0d9h,0feh,0e6h,0c0h,0bfh,0bfh,001h,03eh,0feh,038h,0d0h,0d0h,030h,0c8h,0c0h
	defb 072h,08ah,082h,0e1h,010h,000h,0e0h,030h,020h,0c2h,071h,040h,0a4h,077h,024h,066h
	defb 0f3h,062h,0c9h,00dh,0c9h,0bch,032h,0bch,094h,0e2h,09ch,0e4h,0c0h,0fch,08ch,040h
	defb 03ch,0c4h,000h,07ch,0e7h,001h,07fh,0c1h,0c0h,0dfh,0c7h,0b7h,0b8h,0e8h,0d8h,0d7h
	defb 038h,027h,027h,01fh,013h,013h,000h,01fh,000h,000h,00ch,000h,000h,027h,000h,087h
	defb 097h,087h,0e6h,0f9h,018h,0cdh,0f3h,031h,01bh,0e6h,0e2h,0f5h,08eh,084h,00bh,0fdh
	defb 009h,036h,0ffh,036h,0ech,0feh,0ech,0fdh,0f0h,0f1h,0ech,0afh,0ach,0cch,02bh,008h
	defb 0deh,063h,052h,087h,0cfh,08fh,0c6h,08bh,0eah,04bh,017h,067h,08bh,01dh,0cdh,089h
	defb 00fh,0cfh,00fh,07fh,030h,050h,07fh,06fh,040h,07bh,070h,052h,07eh,07eh,076h,02fh
	defb 029h,070h,038h,030h,071h,012h,010h,043h,034h,020h,080h,080h,07fh,0e0h,0e0h,01fh
	defb 07fh,0ffh,080h,03fh,03fh,000h,01fh,09fh,000h,02fh,07fh,030h,01fh,03fh,010h,08fh
	defb 09fh,080h,03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh,022h,08fh,0cbh,008h,090h,0b5h
	defb 010h,060h,0a0h,0a0h,0c8h,05eh,04ch,0cah,047h,046h,040h,020h,020h,051h,03ah,020h
	defb 037h,07dh,04dh,0f9h,07eh,006h,0ach,0efh,053h,0a7h,0e7h,058h,0b3h,073h,04ch,0d0h
	defb 070h,02fh,006h,01fh,009h,0d6h,0dfh,069h,042h,0bbh,03dh,092h,07bh,06dh,022h,0fbh
	defb 0ddh,0c6h,0ffh,039h,0c2h,0ffh,03dh,047h,07fh,0b8h,0e0h,020h,000h,09bh,05dh,069h
	defb 017h,098h,0e8h,044h,0cbh,0bbh,079h,0ffh,086h,07fh,0ffh,080h,070h,0f0h,08fh,030h
	defb 0f0h,0cfh,00fh,07fh,030h,050h,07fh,06fh,040h,07bh,070h,052h,07eh,07eh,076h,02fh
	defb 029h,070h,038h,030h,070h,010h,010h,040h,034h,022h,080h,080h,07fh,0e0h,0e0h,01fh
	defb 07fh,0ffh,080h,03fh,03fh,000h,01fh,09fh,000h,02fh,07fh,030h,01fh,03fh,010h,08fh
	defb 05fh,080h,03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh,022h,08fh,0cbh,008h,090h,0b5h
	defb 010h,060h,0a0h,0a0h,0c0h,040h,040h,0c2h,040h,05ah,044h,025h,022h,051h,03ah,020h
	defb 037h,07dh,04dh,0f9h,07eh,006h,0ach,0efh,053h,0a7h,0e7h,058h,0b3h,073h,04ch,0d0h
	defb 070h,02fh,066h,05fh,029h,0d6h,0dfh,069h,042h,0bbh,03dh,092h,07bh,06dh,022h,0fbh
	defb 0ddh,0c6h,0ffh,039h,0c2h,0ffh,03dh,047h,07fh,0b8h,0ech,02eh,014h,09bh,05dh,069h
	defb 017h,098h,0e8h,044h,0cbh,0bbh,079h,0ffh,086h,07fh,0ffh,080h,070h,0f0h,08fh,030h
	defb 0f0h,0cfh,0dfh,0cch,02ch,0a4h,0e0h,067h,030h,0c8h,0c0h,01fh,0e7h,0e7h,017h,0efh
	defb 0e8h,09ch,0fbh,07bh,047h,0ffh,0b7h,0a0h,07fh,058h,0f6h,0cfh,0c9h,09ah,037h,095h
	defb 050h,06fh,06fh,0a4h,0ffh,0dbh,0adh,0deh,052h,079h,0beh,0a6h,0e0h,0dfh,0dfh,0c1h
	defb 03eh,03eh,00fh,07fh,030h,050h,07fh,06fh,040h,07bh,070h,052h,07eh,07eh,076h,02fh
	defb 029h,070h,038h,030h,070h,010h,010h,042h,034h,020h,046h,025h,020h,051h,03ah,020h
	defb 037h,07dh,04dh,0f9h,07eh,006h,0ach,0efh,053h,0a7h,0e7h,058h,0b3h,073h,04ch,0d0h
	defb 070h,02fh,03fh,03fh,0c0h,0e0h,0efh,01fh,0c2h,0cfh,022h,08fh,0cbh,008h,090h,0b5h
	defb 010h,060h,0a0h,0a0h,0c0h,040h,040h,0dah,040h,042h,0fch,02eh,004h,09bh,05dh,069h
	defb 017h,098h,0e8h,044h,0cbh,0bbh,079h,0ffh,086h,07fh,0ffh,080h,070h,0f0h,08fh,030h
	defb 0f0h,0cfh,080h,080h,07fh,0e0h,0e0h,01fh,07fh,0ffh,080h,03fh,03fh,000h,01fh,09fh
	defb 000h,02fh,07fh,030h,01fh,03fh,010h,08fh,05fh,000h,03fh,03fh,0c0h,0e0h,0efh,01fh
	defb 0c2h,0cfh,022h,08fh,0cbh,008h,090h,0b5h,010h,060h,0a0h,0a0h,0c4h,040h,044h,0d3h
	defb 058h,040h,047h,024h,020h,051h,03ah,020h,037h,07dh,04dh,0f9h,07eh,006h,0ach,0efh
	defb 053h,0a7h,0e7h,058h,0b3h,073h,04ch,0d0h,070h,02fh,0e6h,05fh,029h,0d6h,0dfh,069h
	defb 042h,0bbh,03dh,092h,07bh,06dh,022h,0fbh,0ddh,0c6h,0ffh,039h,0c2h,0ffh,03dh,047h
	defb 07fh,0b8h,0feh,022h,000h,09bh,05dh,069h,017h,098h,0e8h,044h,0cbh,0bbh,079h,0ffh
	defb 086h,07fh,0ffh,080h,070h,0f0h,08fh,030h,0f0h,0cfh,002h,001h,001h,000h,000h,000h
	defb 000h,000h,001h,001h,002h,002h,004h,004h,008h,008h,0e9h,016h,040h,0bfh,000h,0ffh
	defb 003h,0ffh,08fh,07fh,0beh,0beh,0f0h,0f0h,000h,000h,080h,058h,080h,000h,001h,061h
	defb 001h,0c1h,003h,003h,007h,007h,00eh,00eh,01ch,01ch,06fh,057h,050h,05fh,032h,032h
	defb 0aeh,0ffh,0f1h,08dh,07fh,072h,0b5h,06eh,06ah,00fh,0f8h,008h,05fh,0feh,062h,0e2h
	defb 09fh,09dh,0aeh,0f3h,052h,0b8h,0c6h,045h,03ah,0ceh,0c1h,074h,093h,083h,0c7h,0a8h
	defb 028h,0dch,034h,013h,069h,0bah,0b6h,09bh,07dh,024h,0fch,07fh,003h,04ch,07fh,0b3h
	defb 07fh,0a0h,0a0h,0fdh,07eh,042h,04eh,07fh,0b1h,0a0h,0d1h,041h,0e0h,008h,000h,040h
	defb 042h,080h,0deh,023h,022h,0fah,005h,004h,0e5h,01bh,01bh,0ffh,0c1h,0c1h,0ffh,062h
	defb 062h,07fh,0afh,0afh,0bdh,0d7h,0d5h,0beh,0c7h,0c6h,04eh,0fbh,04bh,073h,09dh,00dh
	defb 04dh,0f6h,072h,01eh,012h,010h,005h,000h,000h,001h,071h,001h,040h,081h,000h,080h
	defb 081h,080h,0ceh,0f2h,071h,07ch,08ch,002h,0f0h,0d8h,0c8h,021h,079h,091h,0f3h,0dfh
	defb 053h,0aeh,07fh,06eh,0e8h,0b6h,0a0h,0fch,0dbh,0d8h,00bh,005h,005h,033h,02eh,02ch
	defb 07dh,07bh,07ah,08fh,0d4h,094h,001h,003h,001h,001h,025h,009h,096h,05bh,076h,0ceh
	defb 083h,03bh,05ah,0e7h,026h,063h,0ffh,0dfh,013h,0fdh,0edh,0abh,0efh,057h,083h,065h
	defb 07dh,0c5h,0f6h,0fah,0ach,07fh,073h,035h,04eh,0cah,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,001h,000h,001h,002h,000h,007h,04dh,005h,033h,05fh,00fh,07bh
	defb 06dh,065h,0fbh,0ddh,0ddh,05fh,0efh,069h,06ch,0ffh,05eh,06fh,0fah,05ah,06eh,0f9h
	defb 059h,0deh,0a1h,0a1h,0dfh,023h,023h,0e7h,079h,019h,036h,0fch,039h,09ch,0fah,09bh
	defb 051h,0b3h,02eh,07ah,0cfh,045h,03ch,0e6h,0e3h,098h,0bch,07fh,027h,0bfh,0d9h,097h
	defb 0ddh,0e9h,075h,01eh,09ah,0b5h,0eeh,06ah,0b8h,0eah,067h,068h,01ah,097h,056h,074h
	defb 0e9h,0cah,0ech,0f5h,0e4h,09ah,09bh,0fbh,057h,014h,077h,069h,069h,03dh,063h,023h
	defb 03fh,033h,031h,01eh,033h,010h,01ah,01fh,01ch,009h,01fh,00fh,00dh,01bh,00ah,006h
	defb 01bh,001h,02dh,0beh,0d2h,013h,09ch,0ech,089h,079h,079h,073h,057h,055h,003h,09fh
	defb 007h,006h,0bdh,009h,080h,0f7h,0a4h,0c0h,026h,000h,0ebh,0ach,094h,093h,0fch,0ach
	defb 08bh,0fdh,0d5h,027h,0fch,068h,05ah,097h,0b5h,06dh,0eah,09ah,07fh,05dh,00ch,01eh
	defb 0cch,045h,0bch,0d4h,053h,0f2h,02ah,02dh,0f8h,008h,007h,0e4h,0b4h,0bbh,0f0h,0d0h
	defb 0cfh,0e8h,068h,057h,024h,0a4h,0dbh,0d0h,0d0h,02fh,005h,00eh,006h,007h,00ch,005h
	defb 006h,00ch,004h,001h,004h,005h,006h,004h,002h,006h,006h,000h,002h,000h,006h,001h
	defb 000h,003h,080h,048h,080h,02fh,03eh,036h,000h,066h,000h,00ah,01dh,015h,01eh,02fh
	defb 00fh,004h,069h,000h,0c0h,0ffh,04ah,0fbh,0f2h,032h,01dh,045h,016h,04eh,086h,08dh
	defb 002h,066h,005h,0abh,0b9h,058h,07eh,03eh,0b5h,025h,0deh,01bh,04ah,0beh,035h,03ah
	defb 0fah,0c5h,020h,0a0h,0dfh,080h,080h,07fh,000h,000h,0ffh,000h,000h,0ffh,001h,000h
	defb 0ffh,001h,000h,0ffh,082h,000h,0beh,06ch,000h,0fch,079h,040h,080h,0b3h,02dh,0dah
	defb 0ffh,071h,08eh,0eeh,02ah,0d5h,065h,020h,05fh,079h,000h,07fh,03fh,000h,03fh,000h
	defb 000h,000h,00bh,005h,005h,033h,02eh,02ch,07dh,07bh,07ah,08fh,0d4h,094h,001h,003h
	defb 001h,019h,03dh,019h,02ch,0d7h,014h,010h,07bh,011h,006h,084h,001h,09ch,0fah,09bh
	defb 051h,0b3h,02eh,07ah,0cfh,045h,03ch,0e6h,0e3h,098h,0bch,07fh,027h,0bfh,0d9h,097h
	defb 0ddh,0e9h,00bh,005h,005h,033h,02eh,02ch,07dh,07bh,07ah,08fh,0d4h,094h,001h,003h
	defb 001h,005h,011h,02dh,0d6h,067h,04ah,0eeh,08bh,033h,080h,048h,080h,02fh,03eh,036h
	defb 000h,060h,000h,000h,010h,000h,03ah,02eh,025h,01dh,07bh,01ah,0c0h,0f1h,040h,0fbh
	defb 0f2h,032h,01dh,045h,016h,04eh,086h,08dh,002h,066h,005h,06bh,0b9h,018h,0feh,0beh
	defb 035h,0a5h,05eh,01bh,04ah,0beh,035h,03ah,0fah,0c5h,0feh,0fbh,07fh,0fbh,03fh,03dh
	defb 0cfh,07dh,0efh,07dh,0dfh,0fdh,0bdh,0fah,0fch,0ebh,0d8h,0fch,0c0h,0fch,0e0h,078h
	defb 0e0h,070h,0c0h,061h,080h,043h,081h,0c3h,001h,083h,0fch,05eh,0e8h,0fch,000h,0f8h
	defb 000h,0f0h,000h,000h,000h,000h,000h,011h,000h,023h,000h,070h,030h,041h,084h,000h
	defb 000h,099h,018h,000h,00bh,001h,020h,057h,001h,040h,0b1h,02fh,000h,0d1h,03fh,030h
	defb 0d1h,06eh,080h,047h,001h,004h,011h,000h,024h,010h,010h,024h,041h,001h,024h,00bh
	defb 0d0h,002h,021h,0fch,000h,020h,0dfh,000h,017h,0ech,000h,030h,000h,000h,091h,000h
	defb 000h,043h,000h,000h,0b0h,010h,000h,0cch,084h,000h,07bh,0c2h,000h,0e5h,019h,0d0h
	defb 02fh,02eh,001h,000h,000h,001h,000h,000h,000h,001h,000h,003h,003h,003h,004h,006h
	defb 006h,00ah,00eh,00eh,014h,01ch,01ch,03ch,03ch,03ch,002h,005h,003h,005h,00bh,007h
	defb 00bh,013h,00fh,01bh,007h,017h,016h,02eh,01eh,00ch,05ch,01ch,019h,0b9h,039h,031h
	defb 073h,073h,020h,07ch,020h,011h,07fh,011h,081h,0a5h,081h,0c6h,05eh,046h,06ch,0bch
	defb 02ch,001h,062h,000h,002h,09ch,000h,011h,093h,011h,019h,0dfh,065h,0beh,0afh,0c6h
	defb 06fh,07fh,0afh,0c7h,0e2h,042h,003h,085h,001h,000h,013h,000h,000h,001h,000h,080h
	defb 090h,080h,0fbh,09fh,09bh,077h,0ffh,077h,0bch,0ffh,0bch,070h,0fch,070h,060h,0f8h
	defb 060h,000h,0e2h,000h,040h,0c0h,040h,0e0h,030h,020h,0fbh,0eeh,0e4h,0c5h,0bfh,0bah
	defb 008h,0f4h,007h,000h,00fh,003h,003h,006h,002h,005h,01eh,004h,007h,0a6h,006h,030h
	defb 063h,0b1h,08ch,05dh,00ch,048h,094h,080h,084h,0cah,040h,060h,064h,0a0h,0a1h,0b5h
	defb 041h,083h,092h,062h,033h,0f1h,0d1h,055h,067h,0a2h,000h,048h,010h,06ch,0b6h,014h
	defb 0e0h,055h,000h,01eh,0adh,0ech,02fh,037h,0d6h,02eh,0beh,0ddh,0feh,032h,001h,0e8h
	defb 0b6h,097h,0e8h,07bh,068h,0f4h,0fdh,074h,0feh,0efh,06eh,0bfh,0e7h,027h,0ffh,062h
	defb 062h,053h,0feh,06eh,0cbh,0efh,0f7h,0dbh,0fdh,0e9h,0fbh,0cfh,0cbh,01eh,071h,011h
	defb 0ebh,095h,094h,032h,0fch,03dh,0bdh,0e1h,0a2h,0ffh,0dfh,0d9h,09fh,07fh,01fh,086h
	defb 07fh,006h,07fh,0d4h,090h,0bch,09fh,05ah,0bdh,0fah,07ah,0fdh,0bah,03ah,0fdh,0f2h
	defb 0f2h,0fbh,0f4h,0f4h,073h,0edh,06dh,0f7h,0e9h,0e9h,0f5h,0dfh,0dah,067h,076h,07ah
	defb 034h,02fh,02ch,01ch,026h,004h,015h,02fh,004h,023h,03fh,020h,010h,01ch,017h,015h
	defb 01dh,013h,0fdh,047h,045h,071h,0adh,0adh,0c4h,0f2h,0c0h,002h,0c7h,002h,01eh,005h
	defb 005h,01fh,0beh,09eh,0bfh,0efh,0afh,045h,0bbh,021h,0c0h,0bfh,080h,0e0h,0d7h,0c0h
	defb 0f9h,0ebh,0e9h,07ch,0f5h,074h,07eh,0f3h,072h,03eh,0fbh,0bah,0beh,07bh,07ah,0feh
	defb 07bh,07ah,077h,089h,009h,0e7h,099h,099h,0c7h,079h,079h,0c6h,07bh,07ah,0eeh,093h
	defb 092h,06ch,0b7h,034h,07ch,0e6h,064h,09ch,0f6h,094h,00ah,007h,002h,00ch,006h,004h
	defb 005h,007h,005h,000h,007h,001h,004h,007h,004h,002h,002h,002h,002h,003h,002h,002h
	defb 003h,002h,002h,065h,000h,001h,003h,001h,0beh,0cfh,04eh,0e1h,0ffh,061h,001h,001h
	defb 001h,000h,000h,000h,000h,0f3h,000h,0afh,0b3h,0d3h,047h,078h,0b8h,023h,07fh,0e3h
	defb 0c0h,061h,040h,000h,040h,000h,000h,000h,000h,000h,004h,000h,000h,002h,000h,000h
	defb 001h,000h,019h,0dfh,065h,0beh,0afh,0c6h,06fh,07fh,0afh,0c7h,0e2h,042h,003h,085h
	defb 001h,000h,013h,000h,000h,001h,000h,088h,098h,088h,0fbh,0eeh,0e4h,0c5h,0bfh,0bah
	defb 008h,0f4h,007h,000h,00fh,003h,003h,006h,002h,005h,01eh,004h,067h,0f6h,066h,0b0h
	defb 0dbh,0d1h,018h,04ch,008h,060h,0b0h,020h,0e0h,055h,000h,01eh,0adh,0ech,02fh,037h
	defb 0d6h,02eh,0beh,0ddh,0feh,032h,001h,0e8h,0b6h,097h,0e8h,07ah,068h,0f4h,0fdh,074h
	defb 0feh,0efh,06eh,0bfh,0e7h,027h,0ffh,062h,062h,053h,0feh,06eh,0cbh,0efh,0f7h,0dbh
	defb 0fdh,0e9h,003h,01fh,003h,01eh,071h,011h,0ebh,095h,094h,032h,0fch,03dh,0bdh,0e1h
	defb 0a2h,0ffh,0dfh,0d9h,09fh,07fh,01fh,086h,07fh,006h,0fbh,0eeh,0e4h,0c5h,0bfh,0bah
	defb 008h,0f4h,007h,000h,00fh,003h,003h,006h,002h,005h,01eh,004h,027h,046h,026h,010h
	defb 083h,071h,004h,050h,00ch,06ch,0b6h,014h,0e0h,055h,000h,01eh,0adh,0ech,02fh,037h
	defb 0d6h,02eh,0beh,0ddh,0feh,032h,001h,0e8h,0b6h,097h,00ah,007h,002h,00ch,004h,004h
	defb 004h,007h,004h,000h,007h,001h,004h,006h,004h,002h,002h,002h,002h,003h,002h,002h
	defb 003h,002h,002h,065h,000h,039h,003h,039h,000h,000h,000h,079h,0dfh,099h,0c0h,0bfh
	defb 080h,000h,000h,000h,000h,083h,000h,0afh,0b3h,0d3h,0bah,0b9h,0bch,0b9h,0c0h,0b9h
	defb 0c4h,0b9h,003h,0cfh,002h,037h,08bh,0cfh,002h,038h,0bch,0efh,003h,078h,0bch,0efh
	defb 043h,000h,01bh,0ebh,0b9h,083h,001h,01eh,01bh,0bah,081h,002h,021h,063h,0bah,0ffh
	defb 000h,01eh,021h,01bh,01fh,020h,01ch,01dh,000h,084h,003h,001h,07bh,0bah,0ffh,001h
	defb 002h,003h,004h,000h,000h,000h,000h,000h,000h,001h,001h,002h,003h,005h,006h,006h
	defb 005h,00bh,00dh,00fh,00bh,01fh,01fh,02fh,037h,03dh,02dh,01bh,01ah,002h,003h,006h
	defb 005h,007h,007h,0ech,09ch,078h,098h,0b0h,070h,0e0h,0e0h,040h,0c0h,0c0h,040h,080h
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c1h,0c1h,0c1h,0a1h
	defb 061h,0e1h,06ch,0adh,0ech,0a0h,0dah,0f7h,053h,06bh,07ch,022h,03dh,037h,011h,016h
	defb 01fh,065h,07eh,077h,082h,0ffh,0d3h,001h,0ffh,089h,061h,0ffh,065h,0c3h,0ffh,0dbh
	defb 086h,0feh,0a6h,046h,05ah,0beh,0c6h,0c8h,0bah,0ceh,050h,0eah,09fh,070h,0ddh,03fh
	defb 0f2h,03fh,0dfh,0cah,0dfh,00ch,008h,00ch,008h,000h,008h,000h,000h,000h,070h,070h
	defb 070h,0b8h,088h,0d8h,038h,0c8h,0c8h,018h,028h,0e8h,058h,0a8h,058h,03ch,0c4h,03ch
	defb 0e4h,0d4h,02ch,000h,000h,000h,001h,001h,001h,002h,003h,003h,003h,003h,003h,007h
	defb 007h,005h,00fh,00dh,009h,013h,011h,01fh,00eh,00ch,00fh,0e0h,0e0h,0e0h,030h,010h
	defb 0f0h,010h,0d0h,0f0h,028h,008h,0d8h,0fch,02ch,0b4h,0eeh,0deh,0e2h,0dah,03eh,04ah
	defb 03fh,01fh,0d1h,01fh,01bh,01bh,01fh,012h,012h,01fh,012h,01bh,01fh,016h,017h,02fh
	defb 026h,036h,07dh,04ch,06eh,07fh,079h,07dh,00fh,00fh,00fh,0ffh,0e7h,0e5h,0ffh,043h
	defb 05bh,0ffh,061h,06dh,0ffh,073h,073h,0ffh,07fh,07fh,0feh,0feh,0feh,0e0h,0e0h,0e0h
	defb 080h,080h,080h
; BADBh. 128 kanji of 1 bitplane (8 bytes each). glyphs_y40 draws them at Y 40h.
; An F8h text byte takes the next byte as the index. The character is the comment.
glyphs_badb:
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
; BEDBh. 293 bytes that no traced table reaches.
unrefd_bedb:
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
