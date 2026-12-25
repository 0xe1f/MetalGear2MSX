; Banks 2Eh and 2Fh at 8000h and A000h. page_pair_2e maps them; page_a000_2f maps bank 2Fh alone.
; Fixed-address data of banks 1 to 3 and the map draw: tile lists and color sets for draw_a0, draw_e0, draw_60, and draw_00, the grids grid_copy and its variants copy, the digit glyph words of digit_word, the glyph blocks of glyph_rows, the header streams and the unpack stream of truck_inside_draw.

; 8000h. Color-set table, 13 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_frame:
	defw tile_colors_frame_00,tile_colors_frame_01,tile_colors_frame_02,tile_colors_frame_03
	defw tile_colors_frame_04,tile_colors_frame_05,tile_colors_frame_06,tile_colors_frame_07
	defw tile_colors_frame_08,tile_colors_frame_09,tile_colors_frame_0a,tile_colors_frame_0b
	defw tile_colors_frame_0c
; 801Ah. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_00:
	defb 00ch
; 801Bh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_01:
	defb 09dh
; 801Ch. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_02:
	defb 00ah
; 801Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_03:
	defb 007h,0cah
; 801Fh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_04:
	defb 009h,0adh
; 8021h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_05:
	defb 079h,0ach
; 8023h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_06:
	defb 079h,0cdh
; 8025h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_07:
	defb 089h,0afh
; 8027h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_08:
	defb 007h,08fh,0abh,0cdh
; 802Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_09:
	defb 0a7h,08fh
; 802Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_0a:
	defb 01fh,045h,067h,089h
; 8031h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_0b:
	defb 01fh,046h
; 8033h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_frame_0c:
	defb 001h,045h,067h,0afh
; 8037h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_frame:
	defb 005h,000h,081h			; 5 tiles, 1 bitplane, cell 4/1
	defw tiles_frame_81
	defb 005h,001h,086h			; 5 tiles, 1 bitplane, cell 4/6
	defw tiles_frame_86
	defb 012h,002h,08bh			; 18 tiles, 1 bitplane, cell 4/11
	defw tiles_frame_8b
	defb 018h,003h,09fh			; 24 tiles, 1 bitplane, cell 4/31
	defw tiles_frame_9f
	defb 046h,004h,0b7h			; 6 tiles, 2 bitplanes, cell 5/23
	defw tiles_frame_b7
	defb 041h,005h,0bdh			; 1 tiles, 2 bitplanes, cell 5/29
	defw tiles_frame_bd
	defb 041h,006h,0beh			; 1 tiles, 2 bitplanes, cell 5/30
	defw tiles_frame_be
	defb 041h,003h,0bfh			; 1 tiles, 2 bitplanes, cell 5/31
	defw tiles_frame_bf
	defb 058h,007h,0c0h			; 24 tiles, 2 bitplanes, cell 6/0
	defw tiles_frame_c0
	defb 04ah,008h,0f0h			; 10 tiles, 2 bitplanes, cell 7/16
	defw tiles_frame_f0
	defb 042h,009h,0fah			; 2 tiles, 2 bitplanes, cell 7/26
	defw tiles_frame_fa
	defb 082h,008h,0fch			; 2 tiles, 3 bitplanes, cell 7/28
	defw tiles_frame_fc
	defb 001h,00ah,0e0h			; 1 tiles, 1 bitplane, cell 7/0
	defw tiles_frame_e0
	defb 042h,00ah,0e1h			; 2 tiles, 2 bitplanes, cell 7/1
	defw tiles_frame_e1
	defb 041h,00bh,0e3h			; 1 tiles, 2 bitplanes, cell 7/3
	defw tiles_frame_e3
	defb 083h,00ah,0e4h			; 3 tiles, 3 bitplanes, cell 7/4
	defw tiles_frame_e4
	defb 086h,00ch,0e7h			; 6 tiles, 3 bitplanes, cell 7/7
	defw tiles_frame_e7
	defb 0ffh
; 808Dh. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_frame_81:
	defb 000h,00fh,00fh,00fh,00eh,00ch,009h,003h			; tile 00h
	defb 000h,0cfh,09fh,03fh,07eh,0fch,0f9h,0f3h			; tile 01h
	defb 000h,0c0h,090h,030h,070h,0f0h,0f0h,0f0h			; tile 02h
	defb 017h,017h,017h,017h,017h,017h,017h,000h			; tile 03h
	defb 077h,077h,077h,077h,077h,077h,077h,000h			; tile 04h
; 80B5h. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_frame_86:
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 00h
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h			; tile 02h
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 04h
; 80DDh. 18 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_frame_8b:
	defb 000h,000h,02ah,02ah,02ah,02ah,02ah,000h			; tile 00h
	defb 000h,000h,0ffh,080h,080h,081h,081h,081h			; tile 01h
	defb 081h,081h,080h,080h,0ffh,000h,000h,000h			; tile 02h
	defb 000h,000h,0ffh,000h,0f1h,002h,002h,032h			; tile 03h
	defb 013h,012h,0f2h,000h,0ffh,000h,000h,000h			; tile 04h
	defb 000h,000h,0ffh,000h,0c3h,024h,024h,023h			; tile 05h
	defb 0e0h,020h,027h,000h,0ffh,000h,000h,000h			; tile 06h
	defb 000h,000h,0ffh,001h,0c1h,001h,001h,081h			; tile 07h
	defb 041h,041h,081h,001h,0ffh,000h,000h,000h			; tile 08h
	defb 000h,000h,0ffh,080h,08fh,090h,090h,090h			; tile 09h
	defb 090h,08fh,080h,0ffh,000h,000h,000h,000h			; tile 0Ah
	defb 000h,000h,0ffh,000h,01ch,022h,022h,022h			; tile 0Bh
	defb 03eh,022h,000h,0ffh,000h,000h,000h,000h			; tile 0Ch
	defb 000h,000h,0ffh,000h,040h,040h,040h,040h			; tile 0Dh
	defb 040h,03ch,000h,0ffh,000h,000h,000h,000h			; tile 0Eh
	defb 000h,000h,0ffh,001h,081h,081h,081h,081h			; tile 0Fh
	defb 081h,079h,001h,0ffh,000h,000h,000h,000h			; tile 10h
	defb 000h,000h,0ffh,081h,081h,081h,0ffh,000h			; tile 11h
; 816Dh. 24 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_frame_9f:
	defb 000h,000h,000h,070h,057h,051h,052h,077h			; tile 00h
	defb 000h,000h,000h,045h,045h,045h,045h,075h			; tile 01h
	defb 000h,000h,000h,0dch,010h,098h,010h,01ch			; tile 02h
	defb 000h,03ch,040h,040h,040h,040h,040h,03ch			; tile 03h
	defb 000h,03ch,042h,042h,042h,042h,042h,03ch			; tile 04h
	defb 000h,03ch,002h,002h,002h,002h,002h,03ch			; tile 05h
	defb 000h,042h,042h,042h,042h,042h,042h,03ch			; tile 06h
	defb 000h,03ch,002h,002h,002h,002h,002h,000h			; tile 07h
	defb 000h,002h,002h,002h,002h,002h,002h,000h			; tile 08h
	defb 000h,03ch,042h,042h,042h,042h,042h,000h			; tile 09h
	defb 042h,042h,042h,042h,042h,03ch,000h,000h			; tile 0Ah
	defb 002h,002h,002h,002h,002h,03ch,000h,000h			; tile 0Bh
	defb 040h,040h,040h,040h,040h,03ch,000h,000h			; tile 0Ch
	defb 002h,002h,002h,002h,002h,002h,000h,000h			; tile 0Dh
	defb 000h,03ch,024h,024h,024h,03ch,000h,000h			; tile 0Eh
	defb 000h,008h,008h,008h,008h,008h,000h,000h			; tile 0Fh
	defb 000h,03ch,004h,008h,010h,03ch,000h,000h			; tile 10h
	defb 000h,03ch,004h,01ch,004h,03ch,000h,000h			; tile 11h
	defb 000h,028h,028h,03ch,008h,008h,000h,000h			; tile 12h
	defb 000h,03ch,020h,03ch,004h,03ch,000h,000h			; tile 13h
	defb 000h,03ch,020h,03ch,024h,03ch,000h,000h			; tile 14h
	defb 000h,03ch,004h,004h,004h,004h,000h,000h			; tile 15h
	defb 000h,03ch,024h,03ch,024h,03ch,000h,000h			; tile 16h
	defb 000h,03ch,024h,03ch,004h,03ch,000h,000h			; tile 17h
; 822Dh. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_b7:
	defb 0f8h,087h,0ffh,080h,0f0h,08fh,0ffh,080h			; tile 00h
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h
	defb 083h,07ch,0ffh,000h,000h,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 02h
	defb 0ffh,000h,0ffh,001h,0feh,002h,0fch,005h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 03h
	defb 0ffh,000h,0ffh,0ffh,000h,000h,000h,0ffh
	defb 0f8h,00bh,0f0h,016h,000h,0fch,0c0h,040h			; tile 04h
	defb 080h,080h,000h,000h,000h,000h,000h,000h
	defb 0c3h,001h,0ffh,001h,0a3h,001h,0ffh,001h			; tile 05h
	defb 0ffh,001h,0ffh,0ffh,000h,000h,000h,0ffh
; 828Dh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_bd:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 00h
	defb 0e1h,0feh,0ffh,000h,0a3h,000h,0ffh,000h
; 829Dh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_be:
	defb 0ffh,0ffh,0ffh,080h,0ffh,080h,0c0h,0bfh			; tile 00h
	defb 0ffh,080h,0e5h,080h,0ffh,080h,0d4h,0abh
; 82ADh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_bf:
	defb 000h,000h,05ah,05ah,052h,052h,05bh,05bh			; tile 00h
	defb 000h,000h,000h,024h,000h,075h,000h,000h
; 82BDh. 24 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_c0:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 00h
	defb 0ffh,000h,0d9h,011h,0dbh,012h,0dbh,012h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,000h,052h,052h,056h,054h,056h,054h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00fh			; tile 02h
	defb 0ffh,00fh,0ffh,08fh,0ffh,08fh,0ffh,08fh
	defb 0d9h,011h,0dbh,012h,0dbh,012h,0c9h,009h			; tile 03h
	defb 0ffh,03fh,0ffh,003h,0feh,007h,0fch,007h
	defb 052h,052h,056h,054h,056h,054h,0b2h,0a2h			; tile 04h
	defb 0ffh,04fh,0ffh,0fch,007h,0feh,003h,0feh
	defb 0ffh,08fh,0ffh,08fh,0ffh,08fh,07fh,04fh			; tile 05h
	defb 0ffh,0cfh,0ffh,00fh,0ffh,00fh,0ffh,00fh
	defb 0fch,007h,0fch,007h,0fch,007h,0fch,007h			; tile 06h
	defb 0fch,007h,0feh,007h,0ffh,003h,0ffh,0ffh
	defb 003h,0feh,003h,0feh,003h,0feh,003h,0feh			; tile 07h
	defb 003h,0feh,007h,0feh,0ffh,0fch,0ffh,0ffh
	defb 0ffh,00fh,0ffh,00fh,0ffh,00fh,0ffh,00fh			; tile 08h
	defb 0ffh,00fh,0ffh,00fh,0ffh,00fh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,0f0h,0fdh,0f1h			; tile 09h
	defb 0fdh,0f1h,0fdh,0f1h,0fdh,0f1h,0fdh,0f1h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0e8h,008h			; tile 0Ah
	defb 0ebh,00bh,0ebh,00ah,0e8h,008h,0ebh,00bh
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,043h,000h			; tile 0Bh
	defb 0dfh,09ch,0dfh,010h,043h,000h,0dfh,09ch
	defb 0fdh,0f1h,0fch,0f0h,0ffh,0f3h,0ffh,0f0h			; tile 0Ch
	defb 0ffh,0f7h,0ffh,0f7h,0ffh,0f7h,0ffh,0f7h
	defb 0ebh,00ah,02bh,00ah,0ffh,0deh,0ffh,000h			; tile 0Dh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0dfh,010h,0c3h,000h,0ffh,03ch,0ffh,000h			; tile 0Eh
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,0ffh,0feh
	defb 0ffh,0f7h,0ffh,0f7h,0ffh,0f7h,0ffh,0f7h			; tile 0Fh
	defb 0ffh,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 10h
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,0ffh,0feh			; tile 11h
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,0f0h,0fch,0f0h			; tile 12h
	defb 0ffh,0f3h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,00bh,00ah			; tile 13h
	defb 069h,069h,06ah,04ah,06ah,04ah,06bh,04bh
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0a3h,0a0h			; tile 14h
	defb 02fh,02ch,0afh,0a0h,0a3h,0a0h,0afh,0ach
	defb 0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h			; tile 15h
	defb 0ffh,0f7h,0ffh,0f7h,0ffh,0f7h,0ffh,0f7h
	defb 06bh,04ah,06bh,04ah,0ffh,0deh,0ffh,000h			; tile 16h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0afh,020h,0a3h,020h,0ffh,07ch,0ffh,000h			; tile 17h
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,0ffh,0feh
; 843Dh. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_f0:
	defb 007h,007h,007h,005h,007h,005h,007h,005h			; tile 00h
	defb 00bh,00dh,00bh,00dh,00bh,00dh,00bh,00dh
	defb 0e0h,0e0h,0e0h,0a0h,0e0h,0a0h,0e0h,0a0h			; tile 01h
	defb 0d0h,0b0h,0d0h,0b0h,0d0h,0b0h,0d0h,0b0h
	defb 013h,01dh,013h,01dh,013h,01dh,013h,01dh			; tile 02h
	defb 02bh,035h,02bh,035h,02bh,035h,02bh,035h
	defb 0c8h,0b8h,0c8h,0b8h,0c8h,0b8h,0c8h,0b8h			; tile 03h
	defb 0d4h,0ach,0d4h,0ach,0d4h,0ach,0d4h,0ach
	defb 093h,0ffh,093h,0ffh,0a3h,0ffh,0a3h,0ffh			; tile 04h
	defb 0a6h,0feh,0a6h,0feh,086h,0feh,086h,0feh
	defb 0c9h,0ffh,0c9h,0ffh,0c5h,0ffh,0c5h,0ffh			; tile 05h
	defb 065h,07fh,065h,07fh,061h,07fh,061h,07fh
	defb 08ch,0fch,08ch,0fch,08ch,0fch,08ch,0fch			; tile 06h
	defb 098h,0f8h,098h,0f8h,098h,0f8h,098h,0f8h
	defb 031h,03fh,031h,03fh,031h,03fh,031h,03fh			; tile 07h
	defb 019h,01fh,019h,01fh,019h,01fh,019h,01fh
	defb 0b0h,0f0h,0b0h,0f0h,0b0h,0f0h,0b0h,0f0h			; tile 08h
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h
	defb 00dh,00fh,00dh,00fh,00dh,00fh,00dh,00fh			; tile 09h
	defb 007h,007h,007h,007h,007h,007h,007h,007h
; 84DDh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_fa:
	defb 08bh,0d5h,08bh,0d5h,08bh,0ddh,08bh,0fdh			; tile 00h
	defb 089h,0ffh,089h,0ffh,091h,0ffh,091h,0ffh
	defb 0d1h,0abh,0d1h,0abh,0d1h,0bbh,0d1h,0bfh			; tile 01h
	defb 091h,0ffh,091h,0ffh,089h,0ffh,089h,0ffh
; 84FDh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_frame_fc:
	defb 04bh,075h,000h,04bh,075h,000h,04bh,075h			; tile 00h
	defb 000h,04bh,075h,000h,08bh,0f5h,000h,08bh
	defb 0d5h,020h,08bh,0d5h,020h,08bh,0d5h,020h
	defb 0d2h,0aeh,000h,0d2h,0aeh,000h,0d2h,0aeh			; tile 01h
	defb 000h,0d2h,0aeh,000h,0d1h,0afh,000h,0d1h
	defb 0abh,004h,0d1h,0abh,004h,0d1h,0abh,004h
; 852Dh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_frame_e0:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
; 8535h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_e1:
	defb 000h,000h,000h,0ffh,000h,000h,0ffh,000h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,000h,0ffh,000h,0ffh,0ffh,000h
; 8555h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_frame_e3:
	defb 019h,00eh,0f9h,00eh,0f9h,00eh,0f9h,00eh			; tile 00h
	defb 0f9h,00eh,0f9h,00eh,0f9h,00eh,0f9h,00eh
; 8565h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_frame_e4:
	defb 000h,000h,000h,00bh,0e2h,00ch,00bh,002h			; tile 00h
	defb 00ch,0fbh,002h,00ch,0fbh,002h,00ch,0fbh
	defb 002h,00ch,0fbh,002h,00ch,0fbh,002h,00ch
	defb 0fbh,002h,00ch,0fbh,002h,00ch,0fbh,002h			; tile 01h
	defb 00ch,0fbh,002h,00ch,0ffh,002h,00ch,0f9h
	defb 006h,008h,0f1h,006h,008h,0f1h,006h,008h
	defb 0f1h,006h,008h,0f1h,006h,008h,0f1h,006h			; tile 02h
	defb 008h,0f1h,006h,008h,0f1h,0e6h,008h,011h
	defb 0e6h,008h,011h,0e8h,000h,0ffh,000h,000h
; 85ADh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_frame_e7:
	defb 000h,000h,000h,020h,000h,03fh,015h,013h			; tile 00h
	defb 02dh,01dh,013h,031h,01fh,01eh,02fh,01eh
	defb 016h,027h,01bh,01bh,02eh,017h,015h,029h
	defb 000h,000h,000h,000h,000h,0fch,0fch,0f0h			; tile 01h
	defb 080h,0feh,08ah,08ah,0ffh,073h,073h,0ffh
	defb 063h,063h,0ffh,063h,063h,0efh,0f3h,0c3h
	defb 01fh,00bh,033h,01fh,016h,026h,01fh,008h			; tile 02h
	defb 028h,01fh,003h,020h,000h,01fh,020h,03fh
	defb 007h,007h,01fh,01fh,01fh,00fh,00fh,00fh
	defb 0dfh,0dbh,0e3h,0dfh,05bh,063h,0e3h,0c6h			; tile 03h
	defb 03ah,0dfh,0e2h,002h,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0d7h,0dbh,0e3h,0ebh,06fh,073h,0f7h,017h			; tile 04h
	defb 01bh,0ffh,0fbh,00bh,003h,0ffh,003h,0ffh
	defb 0e3h,0e3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 03ch,03ch,03ch,07eh,06eh,0ffh,0f9h,0ffh			; tile 05h
	defb 0ffh,0e3h,0feh,07eh,0ffh,0fdh,0bdh,0f7h
	defb 0feh,066h,0dbh,0feh,05ah,0e7h,0feh,066h
; 863Dh. Color-set table, 21 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_hud:
	defw tile_colors_hud_00,tile_colors_hud_01,tile_colors_hud_02,tile_colors_hud_03
	defw tile_colors_hud_04,tile_colors_hud_05,tile_colors_hud_06,tile_colors_hud_07
	defw tile_colors_hud_08,tile_colors_hud_09,tile_colors_hud_0a,tile_colors_hud_0b
	defw tile_colors_hud_0c,tile_colors_hud_0d,tile_colors_hud_0e,tile_colors_hud_0f
	defw tile_colors_hud_10,tile_colors_hud_11,tile_colors_hud_12,tile_colors_hud_13
	defw tile_colors_hud_14
; 8667h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_00:
	defb 007h,08fh
; 8669h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_01:
	defb 008h,0cfh
; 866Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_02:
	defb 007h,08dh
; 866Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_03:
	defb 00dh,0efh
; 866Fh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_04:
	defb 00ch,0bfh
; 8671h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_05:
	defb 003h,0afh
; 8673h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_06:
	defb 007h,09ah
; 8675h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_07:
	defb 003h,078h,0abh,0cfh
; 8679h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_08:
	defb 007h,08bh,0cdh,0efh
; 867Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_09:
	defb 007h,089h,0abh,0cfh
; 8681h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_0a:
	defb 003h,078h,0cdh,0efh
; 8685h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_0b:
	defb 007h,089h,0cdh,0efh
; 8689h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_0c:
	defb 007h,0afh,008h,09bh
; 868Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_0d:
	defb 003h,079h,0abh,0cfh
; 8691h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_0e:
	defb 007h,0ach
; 8693h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_0f:
	defb 003h,07ah,0bch,0dfh
; 8697h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_10:
	defb 007h,0bch
; 8699h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_11:
	defb 003h,0bch
; 869Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_12:
	defb 00bh,0cfh
; 869Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_13:
	defb 045h,06fh
; 869Fh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_hud_14:
	defb 014h,05fh
; 86A1h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_hud:
	defb 070h,000h,001h			; 48 tiles, 2 bitplanes, cell 0/1
	defw tiles_hud_01
	defb 042h,001h,033h			; 2 tiles, 2 bitplanes, cell 1/19
	defw tiles_hud_33
	defb 041h,002h,035h			; 1 tiles, 2 bitplanes, cell 1/21
	defw tiles_hud_35
	defb 042h,003h,036h			; 2 tiles, 2 bitplanes, cell 1/22
	defw tiles_hud_36
	defb 042h,004h,038h			; 2 tiles, 2 bitplanes, cell 1/24
	defw tiles_hud_38
	defb 041h,005h,03ah			; 1 tiles, 2 bitplanes, cell 1/26
	defw tiles_hud_3a
	defb 041h,006h,03bh			; 1 tiles, 2 bitplanes, cell 1/27
	defw tiles_hud_3b
	defb 0bah,007h,03ch			; 58 tiles, 3 bitplanes, cell 1/28
	defw tiles_hud_3c
	defb 09fh,008h,078h			; 31 tiles, 3 bitplanes, cell 3/24
	defw tiles_hud_78
	defb 08bh,009h,097h			; 11 tiles, 3 bitplanes, cell 4/23
	defw tiles_hud_97
	defb 085h,00ah,0a2h			; 5 tiles, 3 bitplanes, cell 5/2
	defw tiles_hud_a2
	defb 082h,00bh,0a7h			; 2 tiles, 3 bitplanes, cell 5/7
	defw tiles_hud_a7
	defb 081h,00dh,0c5h			; 1 tiles, 3 bitplanes, cell 6/5
	defw tiles_hud_c5
	defb 042h,00eh,0c6h			; 2 tiles, 2 bitplanes, cell 6/6
	defw tiles_hud_c6
	defb 042h,00fh,0c8h			; 2 tiles, 2 bitplanes, cell 6/8
	defw tiles_hud_c8
	defb 044h,010h,0d2h			; 4 tiles, 2 bitplanes, cell 6/18
	defw tiles_hud_d2
	defb 041h,011h,0d6h			; 1 tiles, 2 bitplanes, cell 6/22
	defw tiles_hud_d6
	defb 041h,012h,0d7h			; 1 tiles, 2 bitplanes, cell 6/23
	defw tiles_hud_d7
	defb 086h,00fh,0d8h			; 6 tiles, 3 bitplanes, cell 6/24
	defw tiles_hud_d8
	defb 042h,013h,0f0h			; 2 tiles, 2 bitplanes, cell 7/16
	defw tiles_hud_f0
	defb 041h,014h,0f2h			; 1 tiles, 2 bitplanes, cell 7/18
	defw tiles_hud_f2
	defb 041h,013h,0f3h			; 1 tiles, 2 bitplanes, cell 7/19
	defw tiles_hud_f3
	defb 041h,014h,0f4h			; 1 tiles, 2 bitplanes, cell 7/20
	defw tiles_hud_f4
	defb 0ffh
; 8715h. 48 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_01:
	defb 01dh,01bh,03fh,029h,02fh,03eh,03dh,03bh			; tile 00h
	defb 00fh,00fh,00dh,00bh,007h,007h,000h,000h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 01h
	defb 001h,0ffh,0fdh,003h,0ffh,0fdh,003h,002h
	defb 03fh,03eh,060h,0ffh,0c1h,03fh,0ffh,0ffh			; tile 02h
	defb 0a8h,077h,06fh,0ffh,096h,0e9h,05dh,0fbh
	defb 002h,003h,002h,003h,006h,005h,003h,003h			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0feh,0ddh,0f7h,0bdh,00ah,0fbh,0f3h,0f2h			; tile 04h
	defb 003h,002h,003h,002h,003h,003h,005h,006h
	defb 010h,0f0h,028h,0d8h,018h,0e8h,014h,0ech			; tile 05h
	defb 044h,0fch,094h,06ch,0fch,0fch,014h,0fch
	defb 000h,000h,0a0h,0e0h,010h,0f0h,010h,0f0h			; tile 06h
	defb 010h,0f0h,060h,0a0h,040h,0c0h,080h,080h
	defb 000h,003h,001h,002h,003h,003h,00fh,00bh			; tile 07h
	defb 013h,01dh,03fh,020h,07fh,040h,080h,0ffh
	defb 0c9h,037h,091h,06fh,0fdh,0ffh,0bdh,07fh			; tile 08h
	defb 05fh,0bfh,0b8h,0e8h,0f0h,070h,060h,0a0h
	defb 0dfh,0e0h,0a0h,0ffh,0d7h,0b8h,068h,05fh			; tile 09h
	defb 035h,02fh,01ah,017h,00bh,00fh,006h,006h
	defb 0f0h,010h,030h,0f0h,050h,0f0h,0a0h,0e0h			; tile 0Ah
	defb 040h,0c0h,080h,080h,000h,000h,000h,000h
	defb 000h,000h,040h,0c0h,000h,0e0h,030h,0f0h			; tile 0Bh
	defb 0dbh,0ech,067h,0deh,064h,0ddh,0c4h,07dh
	defb 0b9h,07eh,047h,0ffh,060h,0dfh,0bdh,0f2h			; tile 0Ch
	defb 04fh,07fh,030h,03fh,00fh,00fh,000h,000h
	defb 0e4h,0fdh,014h,0fdh,019h,0feh,06fh,0ffh			; tile 0Dh
	defb 090h,0f0h,060h,0e0h,080h,080h,000h,000h
	defb 061h,040h,053h,060h,026h,039h,01fh,017h			; tile 0Eh
	defb 01eh,00fh,036h,01fh,009h,019h,000h,000h
	defb 0a0h,060h,040h,0c0h,080h,080h,000h,000h			; tile 0Fh
	defb 000h,000h,000h,080h,040h,080h,0c0h,0c0h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 10h
	defb 000h,000h,000h,000h,0ffh,000h,080h,07fh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 11h
	defb 000h,000h,07ch,000h,0bfh,042h,042h,0bfh
	defb 07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h			; tile 12h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0c3h,0bfh,0bbh,0ffh,03ch,07ch,000h,000h			; tile 13h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,007h,00ah			; tile 14h
	defb 016h,00fh,01bh,01fh,015h,00eh,03ah,00dh
	defb 000h,000h,000h,000h,040h,0a0h,0e0h,060h			; tile 15h
	defb 058h,0e0h,0f4h,0fah,08eh,0fch,0e6h,0ffh
	defb 0d2h,03fh,09ah,07fh,02bh,0ffh,052h,0feh			; tile 16h
	defb 0fch,0bch,0c0h,0c0h,000h,000h,000h,000h
	defb 001h,000h,001h,000h,001h,002h,064h,01fh			; tile 17h
	defb 07fh,07fh,003h,006h,002h,007h,007h,003h
	defb 0cdh,043h,02fh,0efh,0ffh,000h,000h,0ffh			; tile 18h
	defb 0ffh,0ffh,0bfh,0c0h,000h,0ffh,0ffh,0ffh
	defb 001h,002h,003h,003h,0ffh,001h,003h,0feh			; tile 19h
	defb 0ffh,0fch,0feh,001h,000h,0ffh,0ffh,0ffh
	defb 084h,07ch,0fah,0feh,0f2h,016h,092h,076h			; tile 1Ah
	defb 05eh,0feh,05eh,0b2h,013h,0fdh,0f7h,0fdh
	defb 006h,002h,006h,006h,000h,000h,000h,000h			; tile 1Bh
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 014h,01dh,015h,01ch,01fh,015h,00ch,00bh			; tile 1Ch
	defb 007h,007h,000h,000h,000h,000h,000h,000h
	defb 09fh,0bfh,0a5h,09fh,0e5h,0dfh,064h,0dfh			; tile 1Dh
	defb 0e4h,0dfh,024h,01fh,024h,01fh,034h,00fh
	defb 011h,01fh,00fh,00fh,000h,000h,080h,080h			; tile 1Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h
	defb 000h,000h,0e0h,0e0h,0f0h,010h,0f8h,008h			; tile 1Fh
	defb 0f4h,00ch,0e4h,01ch,0c4h,03ch,088h,078h
	defb 04eh,071h,030h,01fh,05fh,07fh,060h,020h			; tile 20h
	defb 000h,060h,030h,010h,016h,00fh,006h,009h
	defb 010h,0f0h,063h,0e3h,08bh,08ch,018h,014h			; tile 21h
	defb 030h,020h,0a0h,0c0h,080h,040h,000h,000h
	defb 00fh,00fh,03fh,030h,06fh,05fh,0fbh,0b4h			; tile 22h
	defb 0efh,0b0h,0c7h,0b8h,0f0h,08fh,0bfh,0c0h
	defb 0f0h,0f0h,0dch,02ch,0f6h,0fah,0cdh,03fh			; tile 23h
	defb 097h,06dh,0e3h,01dh,00dh,0f3h,0fdh,003h
	defb 00fh,00ch,01fh,010h,03fh,020h,03fh,020h			; tile 24h
	defb 07fh,040h,07fh,040h,07fh,040h,0ffh,080h
	defb 030h,0f0h,0c8h,038h,0e4h,01ch,0f4h,00ch			; tile 25h
	defb 0f2h,00eh,0fah,006h,0fah,006h,0f9h,007h
	defb 0ffh,080h,0bfh,0c0h,0bfh,0c0h,05fh,060h			; tile 26h
	defb 047h,078h,020h,03fh,010h,01fh,00ch,00fh
	defb 0f9h,007h,0f9h,007h,0f1h,00fh,0f2h,00eh			; tile 27h
	defb 0c2h,03eh,004h,0fch,008h,0f8h,030h,0f0h
	defb 00fh,00ch,01fh,014h,03dh,022h,03fh,022h			; tile 28h
	defb 07ah,047h,07fh,049h,075h,05eh,0ffh,0a0h
	defb 030h,0f0h,0c8h,038h,0e4h,01ch,0f4h,00ch			; tile 29h
	defb 0f2h,00eh,07ah,086h,0fah,086h,0f9h,047h
	defb 0b9h,047h,0d9h,027h,0d1h,02fh,0f2h,00eh			; tile 2Ah
	defb 0c2h,03eh,004h,0fch,008h,0f8h,030h,0f0h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 2Bh
	defb 00ch,004h,012h,00eh,011h,00fh,061h,05fh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 2Ch
	defb 000h,000h,000h,004h,056h,022h,0c6h,07ah
	defb 0a7h,0feh,0ffh,0bch,0fdh,09ah,069h,05eh			; tile 2Dh
	defb 077h,04ah,0eeh,0b1h,0d3h,0bch,06ch,06fh
	defb 0eeh,0fah,0fah,076h,0dah,036h,0f2h,00eh			; tile 2Eh
	defb 0e7h,01dh,0c5h,03bh,00fh,0fbh,03eh,0feh
	defb 0f0h,0f0h,00ch,0fch,0f2h,0feh,00dh,0ffh			; tile 2Fh
	defb 017h,0edh,0c3h,03dh,00fh,0f3h,0ffh,00fh
; 8A15h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_33:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,001h,000h,001h,003h,001h
	defb 0feh,0fch,0feh,000h,0feh,000h,0feh,0feh			; tile 01h
	defb 00eh,0fah,0feh,002h,000h,000h,000h,000h
; 8A35h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_35:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 001h,001h,003h,002h,006h,005h,00dh,00bh
; 8A45h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_36:
	defb 050h,0f0h,0a0h,0e0h,040h,0c0h,080h,080h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 001h,0ffh,0fdh,003h,0fdh,0ffh,001h,0ffh			; tile 01h
	defb 0fdh,003h,0fdh,0ffh,0ffh,0ffh,000h,000h
; 8A65h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_38:
	defb 07eh,0beh,082h,07eh,0fch,004h,0f8h,0f8h			; tile 00h
	defb 040h,0c0h,080h,080h,000h,000h,000h,000h
	defb 0a0h,060h,0a0h,060h,0c0h,0c0h,080h,080h			; tile 01h
	defb 0c0h,0c0h,020h,0e0h,0e0h,020h,0c0h,0c0h
; 8A85h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_3a:
	defb 068h,098h,0d0h,030h,0a0h,060h,040h,0c0h			; tile 00h
	defb 080h,080h,000h,000h,000h,000h,000h,000h
; 8A95h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_3b:
	defb 000h,000h,000h,000h,001h,000h,003h,000h			; tile 00h
	defb 006h,001h,00dh,002h,01bh,004h,037h,00ah
; 8AA5h. 58 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_hud_3c:
	defb 01ch,034h,03ch,066h,022h,066h,062h,026h			; tile 00h
	defb 066h,0f2h,056h,0d6h,0d4h,04ch,0cch,080h
	defb 080h,080h,080h,080h,080h,000h,000h,000h
	defb 000h,000h,000h,00fh,00fh,000h,010h,01fh			; tile 01h
	defb 000h,023h,03fh,000h,010h,03fh,027h,022h
	defb 03fh,034h,010h,02fh,004h,035h,02bh,001h
	defb 000h,000h,000h,0f0h,0f0h,000h,018h,0f8h			; tile 02h
	defb 000h,0c4h,0fch,000h,066h,0beh,080h,022h
	defb 0feh,060h,0a3h,0ffh,060h,06bh,0bfh,020h
	defb 036h,01dh,000h,03bh,03eh,000h,04dh,07fh			; tile 03h
	defb 004h,036h,07fh,002h,03fh,07fh,002h,077h
	defb 07fh,002h,07fh,07fh,044h,03fh,03fh,03fh
	defb 0ebh,0bfh,080h,0d7h,07fh,001h,0bfh,0ffh			; tile 04h
	defb 019h,0e6h,0feh,026h,0ceh,0feh,042h,0deh
	defb 0feh,042h,0ech,0fch,0a4h,0f8h,0f8h,0f8h
	defb 03ch,0fch,004h,0bch,07ch,094h,0bch,07ch			; tile 05h
	defb 094h,0bch,07ch,084h,03ch,0fch,014h,03ch
	defb 0fch,014h,0b8h,0f8h,008h,0f0h,0f0h,0f0h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 06h
	defb 000h,006h,007h,006h,003h,006h,003h,007h
	defb 006h,003h,003h,00eh,003h,00bh,016h,00bh
	defb 060h,060h,060h,020h,060h,020h,060h,0f8h			; tile 07h
	defb 020h,0bah,064h,0bah,0bdh,063h,0bfh,0a3h
	defb 07dh,0bdh,097h,069h,0f9h,0efh,011h,0f1h
	defb 03ah,007h,03bh,079h,006h,07fh,01fh,060h			; tile 08h
	defb 07fh,006h,079h,07fh,061h,01eh,01eh,079h
	defb 066h,066h,01fh,018h,018h,007h,007h,007h
	defb 01eh,0e2h,0e2h,0bch,044h,0c4h,078h,088h			; tile 09h
	defb 088h,0f0h,010h,010h,0e0h,020h,020h,0c0h
	defb 040h,040h,080h,080h,080h,000h,000h,000h
	defb 001h,001h,001h,002h,003h,002h,005h,006h			; tile 0Ah
	defb 005h,00bh,00dh,00bh,016h,019h,017h,02ch
	defb 033h,02fh,059h,06eh,05fh,0d3h,0ach,0ddh
	defb 080h,080h,080h,060h,0e0h,0e0h,0b8h,058h			; tile 0Bh
	defb 0d8h,036h,0ceh,0feh,07ah,086h,0beh,0f6h
	defb 00ah,0fah,0eeh,012h,0f2h,0deh,022h,0e2h
	defb 0cfh,0b0h,0f7h,0c3h,0bch,0ffh,0c1h,0beh			; tile 0Ch
	defb 0ffh,0c0h,0bfh,0ffh,0c0h,0ffh,0ffh,030h
	defb 03fh,03fh,00ch,00fh,00fh,003h,003h,003h
	defb 0beh,042h,0c2h,07eh,082h,082h,0fch,004h			; tile 0Dh
	defb 004h,0f8h,008h,008h,0f0h,010h,010h,0e0h
	defb 020h,020h,0c0h,040h,040h,080h,080h,080h
	defb 007h,007h,007h,00ch,00fh,008h,00fh,00fh			; tile 0Eh
	defb 008h,007h,007h,005h,00dh,00fh,00ch,014h
	defb 01fh,01ch,013h,01fh,017h,013h,01eh,010h
	defb 0e0h,0e0h,0e0h,030h,0f0h,010h,0f0h,0f0h			; tile 0Fh
	defb 030h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f8h
	defb 0f8h,058h,0d8h,0f8h,098h,0d8h,038h,018h
	defb 013h,01ch,010h,013h,01ch,013h,013h,01ch			; tile 10h
	defb 013h,013h,01ch,010h,013h,01ch,010h,01bh
	defb 01fh,013h,01dh,016h,012h,00fh,00fh,00fh
	defb 0f8h,038h,018h,0d8h,038h,0d8h,0f8h,038h			; tile 11h
	defb 0d8h,0f8h,018h,018h,0f8h,018h,018h,0f8h
	defb 0d8h,0d8h,0f8h,038h,038h,0f0h,0f0h,0f0h
	defb 023h,03fh,020h,05fh,07fh,04fh,0beh,0ffh			; tile 12h
	defb 090h,0bfh,0ffh,0afh,0bfh,0ffh,0bfh,0d7h
	defb 0ffh,093h,0ebh,0ffh,0ach,0ddh,0ffh,09fh
	defb 0f0h,0f0h,010h,0f8h,0f8h,0c8h,07ch,0fch			; tile 13h
	defb 024h,0bch,0fch,014h,0fch,0fch,094h,0fah
	defb 0feh,0eeh,07dh,0ffh,017h,0feh,0ffh,0f7h
	defb 0c6h,0ffh,083h,047h,07fh,041h,047h,07fh			; tile 14h
	defb 040h,067h,07fh,040h,073h,07fh,050h,06fh
	defb 07fh,04fh,033h,03fh,020h,01fh,01fh,01fh
	defb 07fh,0fch,036h,0ffh,079h,0bdh,0beh,0f2h			; tile 15h
	defb 0eah,05ch,0f4h,074h,078h,0f8h,038h,0f8h
	defb 0f8h,0c8h,070h,0f0h,030h,0e0h,0e0h,0e0h
	defb 00ah,00dh,00dh,01fh,01ch,01ch,02bh,036h			; tile 16h
	defb 036h,03dh,027h,02fh,07bh,064h,044h,0efh
	defb 0f1h,091h,0f9h,0c7h,08fh,0fch,093h,08bh
	defb 0a0h,060h,060h,0f0h,070h,070h,0a8h,0d8h			; tile 17h
	defb 0d8h,0d8h,068h,0e8h,0bch,04ch,044h,0eeh
	defb 01eh,012h,01eh,0e6h,0e2h,05eh,0b2h,0a2h
	defb 0ffh,0b0h,08fh,07fh,060h,04dh,07fh,040h			; tile 18h
	defb 04fh,07fh,050h,04fh,03fh,020h,027h,01ch
	defb 013h,017h,01ah,015h,015h,015h,01eh,01eh
	defb 09eh,07ah,0e2h,09ch,06ch,064h,09ch,064h			; tile 19h
	defb 0e4h,01ch,0f4h,0e4h,038h,0c8h,0c8h,030h
	defb 0d0h,0d0h,0b0h,050h,050h,050h,0f0h,0f0h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 1Ah
	defb 000h,00ah,00dh,00dh,01fh,01ch,01ch,06bh
	defb 076h,076h,0fdh,087h,08fh,0fbh,084h,084h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 1Bh
	defb 000h,0a0h,060h,060h,0f0h,070h,070h,0ach
	defb 0dch,0dch,0deh,062h,0e2h,0beh,042h,042h
	defb 0efh,0b1h,091h,0e9h,0f7h,09fh,0fch,0c3h			; tile 1Ch
	defb 08bh,07fh,040h,04fh,03fh,030h,02dh,01fh
	defb 010h,01fh,00bh,00ch,00fh,015h,01fh,01fh
	defb 0eeh,01ah,012h,00eh,0feh,0f2h,05eh,0a6h			; tile 1Dh
	defb 0a2h,09ch,064h,0e4h,098h,078h,068h,010h
	defb 0f0h,0f0h,020h,0e0h,0e0h,050h,0f0h,0f0h
	defb 001h,001h,001h,002h,003h,002h,005h,007h			; tile 1Eh
	defb 004h,00bh,00fh,008h,017h,01fh,011h,02bh
	defb 03fh,022h,067h,07fh,045h,0bfh,0feh,09ah
	defb 0c0h,0c0h,0c0h,0e0h,0e0h,060h,0f0h,0f0h			; tile 1Fh
	defb 050h,0f8h,0e8h,0a8h,0fch,0d4h,054h,0eeh
	defb 0feh,0eah,0ffh,0d7h,0d1h,0fdh,07fh,074h
	defb 0dfh,0fdh,085h,06eh,07bh,042h,037h,03dh			; tile 20h
	defb 021h,01bh,01eh,010h,00dh,00fh,008h,006h
	defb 007h,004h,003h,003h,002h,001h,001h,001h
	defb 07bh,0bfh,0a9h,0f6h,0beh,092h,0ech,07ch			; tile 21h
	defb 024h,0d8h,0f8h,048h,0b0h,0f0h,090h,060h
	defb 0e0h,020h,0c0h,0c0h,040h,080h,080h,080h
	defb 000h,000h,000h,001h,001h,001h,006h,007h			; tile 22h
	defb 006h,008h,00fh,008h,014h,01bh,018h,02dh
	defb 036h,032h,05bh,07dh,044h,046h,07fh,040h
	defb 07fh,07fh,01fh,03fh,07fh,000h,004h,07fh			; tile 23h
	defb 000h,07fh,07fh,07fh,078h,07fh,06fh,07fh
	defb 07fh,060h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,01fh,01fh			; tile 24h
	defb 01fh,02bh,034h,02bh,060h,05fh,07fh,07ch
	defb 07fh,07fh,006h,005h,007h,00dh,00bh,00fh
	defb 03ch,03ch,03ch,02ch,034h,02ch,0f4h,0ech			; tile 25h
	defb 0fch,0c8h,078h,0d8h,068h,0d8h,0f8h,0d0h
	defb 0b0h,0f0h,0d0h,0b0h,0f0h,0a0h,060h,0e0h
	defb 00dh,00bh,00fh,013h,01eh,017h,02eh,035h			; tile 26h
	defb 03fh,037h,02fh,03fh,04fh,070h,05fh,0e0h
	defb 09fh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,00fh,00fh			; tile 27h
	defb 00fh,017h,018h,017h,020h,03fh,02fh,01fh
	defb 01fh,01fh,003h,002h,003h,003h,002h,003h
	defb 030h,030h,030h,058h,068h,058h,0e8h,0d8h			; tile 28h
	defb 0f8h,090h,070h,0b0h,050h,0b0h,0f0h,020h
	defb 0e0h,0e0h,020h,0e0h,0e0h,060h,0e0h,0e0h
	defb 006h,005h,007h,006h,005h,007h,008h,00fh			; tile 29h
	defb 00bh,00dh,00bh,00fh,019h,016h,01fh,020h
	defb 03fh,02fh,03eh,03fh,03fh,001h,001h,001h
	defb 078h,078h,078h,094h,0ech,09ch,0c4h,0bch			; tile 2Ah
	defb 0fch,074h,06ch,07ch,044h,07ch,05ch,064h
	defb 05ch,07ch,034h,02ch,03ch,034h,02ch,03ch
	defb 034h,02ch,03ch,034h,02ch,03ch,034h,02ch			; tile 2Bh
	defb 03ch,062h,05eh,07eh,099h,0ffh,0bfh,0d9h
	defb 0bfh,0ffh,042h,07eh,07eh,03ch,03ch,03ch
	defb 018h,018h,018h,024h,03ch,02ch,046h,07ah			; tile 2Ch
	defb 05eh,072h,04eh,07eh,034h,02ch,03ch,056h
	defb 06ah,05eh,072h,04eh,07eh,054h,06ch,07ch
	defb 036h,02ah,03eh,034h,02ch,03ch,034h,02ch			; tile 2Dh
	defb 03ch,066h,05ah,07eh,083h,0fdh,0bfh,0d9h
	defb 0bfh,0ffh,042h,07eh,07eh,03ch,03ch,03ch
	defb 001h,001h,000h,007h,0f9h,0f9h,0c7h,038h			; tile 2Eh
	defb 038h,0f3h,00ch,00ch,073h,00ch,00ch,030h
	defb 00fh,00ch,002h,01dh,01ch,007h,019h,018h
	defb 000h,000h,000h,076h,08eh,00ah,0a6h,0dch			; tile 2Fh
	defb 094h,0dch,07ah,04ah,038h,0f6h,0e6h,018h
	defb 0feh,016h,0cah,0fch,058h,046h,0beh,01ch
	defb 007h,00bh,009h,003h,00eh,00ah,007h,00ch			; tile 30h
	defb 004h,00ch,00bh,00bh,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 09fh,063h,002h,0deh,020h,000h,0feh,000h			; tile 31h
	defb 000h,072h,08ch,08ch,000h,0feh,0feh,038h
	defb 006h,006h,01eh,000h,000h,00eh,000h,000h
	defb 0f0h,0f0h,0f0h,0e8h,0f8h,0c8h,0f8h,0f8h			; tile 32h
	defb 028h,078h,078h,0f8h,0dch,0fch,084h,038h
	defb 0f8h,018h,0a0h,0e0h,020h,0f0h,0f0h,010h
	defb 000h,000h,000h,000h,003h,003h,001h,014h			; tile 33h
	defb 016h,013h,019h,01dh,006h,01eh,00eh,00ch
	defb 03ch,006h,01ah,07ah,00ah,030h,0f0h,010h
	defb 01fh,07fh,00dh,072h,07fh,052h,03fh,07fh			; tile 34h
	defb 032h,01dh,01fh,07dh,070h,070h,073h,003h
	defb 003h,003h,000h,000h,000h,000h,000h,000h
	defb 059h,068h,05fh,056h,066h,05fh,059h,069h			; tile 35h
	defb 05fh,04eh,076h,04fh,067h,078h,047h,03ch
	defb 03fh,030h,00fh,00fh,00ch,003h,003h,003h
	defb 020h,02ch,033h,040h,058h,067h,0c1h,0b0h			; tile 36h
	defb 0ceh,0a3h,0c0h,0bch,056h,060h,059h,03dh
	defb 031h,02bh,01eh,01ah,016h,00ch,00ch,00ch
	defb 001h,003h,001h,01bh,01fh,001h,013h,03fh			; tile 37h
	defb 003h,03fh,07fh,006h,037h,077h,00ch,05fh
	defb 07fh,00ch,061h,07fh,040h,03fh,03fh,03fh
	defb 000h,000h,000h,010h,01fh,010h,00fh,03fh			; tile 38h
	defb 000h,07fh,07fh,067h,0bfh,0ffh,098h,079h
	defb 0fdh,013h,059h,0f9h,017h,05fh,0ffh,017h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 39h
	defb 000h,07fh,07fh,010h,030h,07fh,010h,070h
	defb 07fh,053h,030h,07fh,010h,070h,07eh,051h
; 9015h. 31 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_hud_78:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,004h,0fah,000h,03ch,006h,0c4h,0fch
	defb 006h,004h,09ch,006h,004h,07ch,006h,004h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,001h,000h,000h,003h,020h,001h
	defb 000h,000h,000h,00dh,003h,001h,01bh,007h			; tile 02h
	defb 003h,035h,00fh,005h,06ah,01eh,02ah,0f4h
	defb 01ch,074h,0e8h,038h,0f8h,0d0h,070h,0f0h
	defb 06fh,018h,00bh,03fh,049h,00fh,056h,07bh			; tile 03h
	defb 053h,02dh,037h,025h,03ah,05dh,018h,04bh
	defb 07ch,048h,03dh,03eh,03ch,000h,000h,000h
	defb 0a0h,0e0h,0e0h,040h,0c0h,0c0h,080h,080h			; tile 04h
	defb 080h,000h,000h,000h,080h,080h,080h,000h
	defb 080h,000h,080h,080h,080h,000h,000h,000h
	defb 030h,06fh,07fh,077h,008h,06fh,077h,00fh			; tile 05h
	defb 06fh,070h,00fh,07fh,077h,048h,07fh,037h
	defb 02fh,03fh,01fh,01fh,01fh,000h,000h,000h
	defb 003h,00ch,00bh,027h,01bh,017h,06fh,012h			; tile 06h
	defb 037h,02eh,053h,037h,067h,059h,07bh,061h
	defb 05eh,06dh,073h,04ch,075h,079h,047h,07bh
	defb 0a0h,058h,0f8h,0e0h,0fch,0ech,038h,0e6h			; tile 07h
	defb 0eeh,054h,0eeh,0deh,02ah,0deh,0beh,096h
	defb 0fah,0feh,0aeh,0f2h,0feh,06ah,0f6h,0feh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 08h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0a1h,07fh,0ffh,0bdh,067h,0efh,0adh,07fh			; tile 09h
	defb 0ffh,0a9h,077h,0efh,061h,0bfh,0efh,0fah
	defb 0ffh,0ffh,00ch,0feh,0feh,000h,0fch,0fch
	defb 000h,000h,000h,001h,006h,000h,007h,003h			; tile 0Ah
	defb 003h,001h,002h,000h,003h,002h,002h,003h
	defb 002h,003h,007h,008h,00fh,00fh,010h,01fh
	defb 002h,00eh,002h,0d9h,06bh,049h,0e9h,0d8h			; tile 0Bh
	defb 0c8h,0f1h,058h,050h,05bh,0edh,049h,02fh
	defb 0e3h,0e3h,099h,07bh,0f9h,0efh,01dh,0fdh
	defb 01fh,020h,039h,00fh,030h,03fh,01fh,020h			; tile 0Ch
	defb 03fh,01fh,020h,03fh,007h,018h,01fh,00fh
	defb 010h,01fh,003h,00ch,00fh,001h,003h,003h
	defb 0f7h,00dh,0fdh,04fh,0bdh,0fdh,0f5h,00fh			; tile 0Dh
	defb 0fdh,0f6h,00eh,0feh,0ach,05ch,0fch,0e4h
	defb 01ch,0fch,088h,078h,0f8h,0e0h,0e0h,0e0h
	defb 01ch,003h,01fh,01ch,003h,01fh,01ch,003h			; tile 0Eh
	defb 00fh,01ch,003h,000h,01ch,003h,010h,01ch
	defb 003h,01fh,008h,017h,01fh,003h,00fh,00fh
	defb 0a4h,0ech,0e4h,0ach,0e4h,0e4h,0a0h,0e0h			; tile 0Fh
	defb 0a0h,0a0h,0e0h,0a0h,0a0h,0e0h,0e0h,0a0h
	defb 0e0h,0e0h,0c0h,0e0h,0e0h,0c0h,0c0h,0c0h
	defb 000h,000h,000h,018h,018h,018h,034h,02ch			; tile 10h
	defb 03ch,03ch,03ch,03ch,035h,02dh,02dh,073h
	defb 04eh,07fh,075h,04fh,07fh,075h,04eh,06fh
	defb 000h,000h,000h,018h,018h,018h,034h,02ch			; tile 11h
	defb 03ch,03ch,03ch,03ch,0b4h,0ach,0ach,072h
	defb 0eeh,0feh,0b2h,0eeh,0feh,0b2h,0eeh,0eeh
	defb 075h,04eh,06eh,07dh,05fh,07fh,077h,06eh			; tile 12h
	defb 07eh,073h,04eh,06fh,07bh,05fh,07fh,03ch
	defb 024h,024h,018h,018h,018h,000h,000h,000h
	defb 0b2h,0eeh,0eeh,0bah,0feh,0feh,036h,0eeh			; tile 13h
	defb 0feh,0f2h,04eh,0eeh,0fah,0deh,0feh,03ch
	defb 024h,024h,018h,018h,018h,000h,000h,000h
	defb 004h,008h,000h,002h,004h,000h,05dh,026h			; tile 14h
	defb 04ch,0dah,027h,09eh,0b6h,04eh,03eh,06ah
	defb 09eh,07eh,0d4h,03ch,0fch,0a8h,078h,0f8h
	defb 000h,000h,000h,000h,000h,000h,07ah,00dh			; tile 15h
	defb 03dh,07fh,007h,05fh,07fh,000h,061h,030h
	defb 04fh,06fh,070h,028h,06fh,06fh,03fh,07fh
	defb 000h,000h,000h,000h,000h,000h,01ch,0e4h			; tile 16h
	defb 0bch,0feh,0f2h,0feh,0ffh,001h,07fh,001h
	defb 0ffh,0ffh,001h,0a7h,0ffh,0ffh,0ffh,0ffh
	defb 000h,000h,000h,050h,0b0h,010h,0d0h,0f0h			; tile 17h
	defb 0d0h,0e8h,0f8h,0e8h,0a4h,0ach,0e4h,064h
	defb 06ch,0e4h,0ech,0e4h,0e4h,0ach,0e4h,0e4h
	defb 00fh,00fh,00fh,030h,03fh,030h,06fh,05fh			; tile 18h
	defb 04fh,0f0h,0bfh,0b0h,0e8h,0b7h,0a0h,0c7h
	defb 0b8h,080h,0b0h,0cfh,0c0h,09fh,0e0h,0f0h
	defb 097h,07fh,0ffh,017h,07fh,0ffh,017h,07fh			; tile 19h
	defb 0ffh,017h,07fh,0ffh,096h,07eh,0feh,01ch
	defb 0fch,0fch,0f0h,0f0h,0f0h,000h,000h,000h
	defb 0afh,0d0h,0d0h,0aeh,0d1h,0d9h,09eh,0e1h			; tile 1Ah
	defb 0ebh,0beh,0c1h,08bh,05eh,061h,041h,037h
	defb 038h,030h,00fh,00fh,00fh,000h,000h,000h
	defb 0d9h,027h,001h,0c9h,037h,021h,049h,0b7h			; tile 1Bh
	defb 0a1h,007h,0fbh,0e3h,0beh,046h,006h,0fch
	defb 01ch,01ch,0f0h,0f0h,0f0h,000h,000h,000h
	defb 000h,000h,000h,006h,001h,000h,007h,007h			; tile 1Ch
	defb 007h,01ah,01dh,018h,017h,017h,00fh,00fh
	defb 01fh,010h,011h,00fh,01fh,01ch,003h,01fh
	defb 09fh,0d0h,0ebh,09fh,0dbh,0e0h,09fh,0dbh			; tile 1Dh
	defb 0e0h,09fh,0efh,0f0h,04fh,070h,07bh,034h
	defb 03bh,03fh,00fh,00fh,00fh,000h,000h,000h
	defb 000h,07fh,07bh,0b8h,04fh,0dah,099h,07eh			; tile 1Eh
	defb 0fah,095h,06ah,0deh,002h,0fdh,0dfh,02fh
	defb 0dfh,0ffh,058h,03fh,07fh,000h,03fh,03fh
; 92FDh. 11 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_hud_97:
	defb 000h,000h,000h,0c0h,0c0h,0c0h,0f8h,0f8h			; tile 00h
	defb 038h,0f4h,08ch,004h,004h,0fch,004h,0c4h
	defb 024h,01ch,004h,01ch,0e4h,0d4h,03ch,014h
	defb 03fh,03fh,03fh,05ch,063h,040h,067h,05bh			; tile 01h
	defb 040h,07fh,047h,040h,04eh,041h,070h,071h
	defb 040h,04eh,07eh,040h,041h,07fh,040h,04eh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,001h,001h,001h,002h,003h,002h,005h
	defb 006h,004h,00fh,00ch,008h,01fh,019h,010h
	defb 060h,000h,000h,0f0h,020h,000h,0f8h,040h			; tile 03h
	defb 000h,0fch,084h,000h,0feh,00eh,000h,0ffh
	defb 01eh,000h,0feh,03dh,000h,0fdh,03bh,001h
	defb 0fah,0b6h,002h,0f4h,0ach,004h,0e8h,098h			; tile 04h
	defb 008h,0d0h,0b0h,010h,0a0h,060h,020h,040h
	defb 0c0h,040h,080h,080h,080h,000h,000h,000h
	defb 07bh,010h,004h,0f7h,020h,008h,06bh,0c0h			; tile 05h
	defb 014h,037h,040h,008h,01fh,020h,000h,00fh
	defb 010h,000h,006h,009h,000h,001h,007h,001h
	defb 060h,000h,000h,0f0h,020h,000h,0f8h,040h			; tile 06h
	defb 000h,0f8h,080h,004h,0f0h,000h,00eh,0e1h
	defb 000h,01eh,0c2h,001h,03ch,0c5h,003h,039h
	defb 04ah,006h,0b2h,054h,00ch,0a4h,068h,018h			; tile 07h
	defb 088h,050h,030h,090h,0a0h,060h,020h,040h
	defb 0c0h,040h,080h,080h,080h,000h,000h,000h
	defb 004h,004h,004h,06eh,06ah,06ah,0bdh,0d3h			; tile 08h
	defb 0b1h,07ah,08eh,01ah,0d4h,02ch,00ch,082h
	defb 07eh,006h,0fah,0feh,01ah,0fch,0fch,034h
	defb 060h,000h,000h,0f0h,020h,000h,0f8h,040h			; tile 09h
	defb 000h,0fch,080h,004h,0f8h,006h,00eh,0f1h
	defb 00eh,01eh,0e2h,01dh,03ch,0c5h,03bh,039h
	defb 0cah,036h,0b2h,054h,0ach,0a4h,068h,098h			; tile 0Ah
	defb 088h,050h,0b0h,090h,0a0h,060h,020h,040h
	defb 0c0h,040h,080h,080h,080h,000h,000h,000h
; 9405h. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_hud_a2:
	defb 007h,00ch,013h,006h,011h,02fh,045h,023h			; tile 00h
	defb 05bh,0beh,061h,091h,077h,0cbh,0bbh,0aah
	defb 0deh,0feh,054h,07ch,07ch,038h,038h,038h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,001h,001h,000h,006h,001h,007h,005h
	defb 008h,00bh,016h,01fh,001h,027h,01fh,01eh
	defb 000h,000h,000h,078h,000h,018h,072h,088h			; tile 02h
	defb 0bch,06dh,0f3h,013h,073h,0fdh,0efh,019h
	defb 0ffh,0f7h,0fbh,01fh,097h,0deh,03eh,0feh
	defb 05dh,003h,07fh,0f6h,001h,0fbh,0eah,071h			; tile 03h
	defb 0fdh,0e1h,05eh,0feh,0ebh,0bch,0fch,0b9h
	defb 0efh,0ffh,0d3h,0ffh,0ffh,07eh,07eh,07eh
	defb 0bch,0dch,05ch,0d8h,0f8h,0b8h,0d0h,0f0h			; tile 04h
	defb 0b0h,0e0h,0e0h,0e0h,0c0h,0c0h,0c0h,080h
	defb 080h,080h,000h,000h,000h,000h,000h,000h
; 947Dh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_hud_a7:
	defb 060h,000h,000h,0f0h,020h,000h,0f8h,040h			; tile 00h
	defb 000h,0fch,080h,004h,0f8h,006h,00eh,0f1h
	defb 00eh,01eh,0e2h,01dh,03ch,0c5h,03bh,039h
	defb 0cah,036h,0b2h,054h,0ach,0a4h,068h,098h			; tile 01h
	defb 088h,050h,0b0h,090h,0a0h,060h,020h,040h
	defb 0c0h,040h,080h,080h,080h,000h,000h,000h
; 94ADh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_hud_c5:
	defb 090h,060h,06ch,068h,088h,0fah,05fh,08fh			; tile 00h
	defb 0e9h,079h,09fh,0f9h,01fh,0efh,0e9h,0ffh
	defb 00fh,009h,0ffh,00fh,00fh,0f8h,0f8h,0f8h
; 94C5h. 24 bytes that no traced consumer reaches.
unrefd_94c5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; 94DDh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_c6:
	defb 007h,000h,01fh,001h,03eh,003h,03eh,003h			; tile 00h
	defb 07eh,003h,07eh,003h,07eh,003h,07fh,001h
	defb 07fh,001h,07fh,000h,07fh,000h,03fh,001h			; tile 01h
	defb 03eh,001h,01eh,001h,007h,000h,000h,000h
; 94FDh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_c8:
	defb 000h,0e0h,0c0h,0b8h,0e0h,0dch,0e0h,0dch			; tile 00h
	defb 0e0h,0deh,0e0h,0deh,0e0h,0deh,0c0h,0beh
	defb 0c0h,0beh,080h,0feh,000h,0feh,0c0h,0bch			; tile 01h
	defb 0c0h,0bch,0c0h,038h,000h,0e0h,000h,000h
; 951Dh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_d2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,003h,003h,00ch,00fh,011h,01eh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,0c0h,0c0h,030h,0f0h,088h,078h
	defb 000h,000h,081h,081h,041h,041h,060h,061h			; tile 02h
	defb 033h,033h,02ah,03bh,036h,03fh,012h,01fh
	defb 001h,001h,002h,002h,004h,004h,00ch,00ch			; tile 03h
	defb 010h,018h,0b8h,0b8h,0e8h,0f8h,00ch,0fch
; 955Dh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_d6:
	defb 001h,001h,089h,081h,0c1h,080h,060h,040h			; tile 00h
	defb 020h,020h,008h,00ah,080h,000h,020h,020h
; 956Dh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_d7:
	defb 010h,011h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 020h,020h,000h,000h,000h,000h,000h,0c0h
; 957Dh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_hud_d8:
	defb 010h,007h,018h,020h,007h,038h,060h,00fh			; tile 00h
	defb 030h,060h,00fh,030h,070h,003h,03ch,03ch
	defb 000h,01fh,00fh,000h,000h,000h,000h,000h
	defb 008h,0e0h,018h,004h,0e0h,01ch,006h,0f0h			; tile 01h
	defb 00ch,006h,0f0h,00ch,00eh,0c0h,03ch,03ch
	defb 000h,0f8h,0f0h,000h,000h,000h,000h,000h
	defb 0f0h,000h,0ffh,040h,003h,07ch,020h,007h			; tile 02h
	defb 038h,060h,007h,078h,080h,00fh,0f0h,0c0h
	defb 007h,078h,070h,000h,03fh,03fh,000h,00fh
	defb 009h,000h,0f9h,00eh,0c0h,03eh,004h,0e0h			; tile 03h
	defb 01ch,006h,0e0h,01eh,002h,0f0h,00eh,003h
	defb 0e0h,01fh,00fh,000h,0fch,0fch,000h,0f8h
	defb 080h,000h,080h,044h,000h,054h,030h,000h			; tile 04h
	defb 030h,060h,000h,060h,040h,000h,040h,060h
	defb 000h,030h,074h,000h,01ah,03fh,010h,013h
	defb 021h,000h,031h,01eh,000h,006h,064h,000h			; tile 05h
	defb 008h,026h,004h,00ch,04eh,000h,004h,00eh
	defb 002h,01ah,03fh,002h,01bh,0fch,018h,018h
; 960Dh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_f0:
	defb 0bfh,0c0h,0abh,0c0h,0ffh,0ffh,096h,003h			; tile 00h
	defb 003h,002h,0ffh,0ffh,0c0h,080h,0ffh,0ffh
	defb 0bfh,0c1h,097h,0c1h,0feh,0ffh,0beh,003h			; tile 01h
	defb 002h,003h,0feh,0ffh,0c6h,087h,0fah,0fbh
; 962Dh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_f2:
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,05fh,05fh,05fh			; tile 00h
	defb 07fh,07fh,07fh,07fh,07fh,05fh,05fh,05fh
; 963Dh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_f3:
	defb 0fah,0fah,0fah,0fah,0fah,0fbh,0fah,0fbh			; tile 00h
	defb 0fah,0fbh,0fah,0fbh,0feh,0ffh,0feh,0ffh
; 964Dh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_hud_f4:
	defb 080h,0ffh,0aah,0d5h,07fh,07fh,042h,07fh			; tile 00h
	defb 07eh,043h,07fh,07fh,07fh,060h,07fh,05fh
; 965Dh. Grid of 2 rows by 3 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
hud_life_cells:
	defb 080h,0a0h,0a1h
	defb 08bh,080h,080h
; 9663h. Grid of 2 rows by 2 columns: one tile byte per cell, 4 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
o2_label_cells:
	defb 080h,09fh
	defb 08bh,080h
; 9667h. Grid of 2 rows by 8 columns: one tile byte per cell, 16 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
hud_stripes_cells:
	defb 081h,082h,082h,082h,082h,082h,082h,083h
	defb 080h,080h,080h,080h,080h,09eh,0bfh,080h
; 9677h. Grid of 6 rows by 6 columns: one tile byte per cell, 36 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
hud_box_cells:
	defb 0bfh,084h,085h,085h,085h,085h
	defb 0beh,087h,087h,087h,087h,088h
	defb 086h,08ah,08ah,08ah,08ah,089h
	defb 086h,0bdh,0b9h,0bah,0bah,0bch
	defb 0b7h,0b8h,0bbh,080h,080h,080h
	defb 080h,080h,080h,080h,080h,080h
; 969Bh. Grid of 2 rows by 4 columns: one tile byte per cell, 8 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
gas_mark_cells:
	defb 08ch,08eh,090h,092h
	defb 08dh,08fh,091h,093h
; 96A3h. Grid of 2 rows by 4 columns: one tile byte per cell, 8 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
call_mark_cells:
	defb 094h,096h,098h,09ah
	defb 095h,097h,099h,09bh
; 96ABh. 10 words, one per digit: the low byte and the high byte are the source X of the two 8 by 8 halves digit_word returns for glyph_pair.
digit_glyph_words:
	defb 040h,048h			; digit 0
	defb 038h,060h			; digit 1
	defb 020h,058h			; digit 2
	defb 020h,050h			; digit 3
	defb 028h,060h			; digit 4
	defb 010h,050h			; digit 5
	defb 010h,048h			; digit 6
	defb 030h,060h			; digit 7
	defb 018h,048h			; digit 8
	defb 018h,060h			; digit 9
; 96BFh. Stream for unpack (to RAM): 00h ends it, below 80h runs (count, value), above 80h copies that many bytes.
truck_map_stream:
	defb 035h,000h			; 53 x 00h
	defb 081h			; copy 1
	defb 020h
	defb 00ch,021h			; 12 x 21h
	defb 081h			; copy 1
	defb 022h
	defb 00ah,000h			; 10 x 00h
	defb 08eh			; copy 14
	defb 023h,028h,029h,029h,02ah,02bh,02ch,02dh
	defb 02bh,02eh,029h,029h,02fh,024h
	defb 00ah,000h			; 10 x 00h
	defb 08eh			; copy 14
	defb 023h,030h,025h,025h,031h,032h,033h,033h
	defb 034h,035h,025h,025h,036h,024h
	defb 00ah,000h			; 10 x 00h
	defb 08eh			; copy 14
	defb 023h,037h,025h,025h,038h,026h,039h,027h
	defb 026h,03ah,025h,025h,03bh,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,03ch,03dh
	defb 003h,03eh			; 3 x 3Eh
	defb 082h			; copy 2
	defb 03fh,040h
	defb 003h,03eh			; 3 x 3Eh
	defb 083h			; copy 3
	defb 041h,042h,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,043h,007h
	defb 008h,008h			; 8 x 08h
	defb 083h			; copy 3
	defb 00bh,044h,024h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 023h,043h,009h,00ah,00ah,002h
	defb 003h,003h			; 3 x 03h
	defb 085h			; copy 5
	defb 001h,00ah,00ch,044h,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,045h,009h
	defb 008h,00ah			; 8 x 0Ah
	defb 083h			; copy 3
	defb 00ch,046h,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,047h,009h
	defb 008h,00ah			; 8 x 0Ah
	defb 083h			; copy 3
	defb 00ch,048h,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,053h,009h
	defb 008h,00ah			; 8 x 0Ah
	defb 083h			; copy 3
	defb 00ch,049h,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,054h,009h
	defb 008h,00ah			; 8 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04ah,024h
	defb 00ah,000h			; 10 x 00h
	defb 085h			; copy 5
	defb 023h,054h,009h,00ah,00fh
	defb 006h,00ah			; 6 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04ah,024h
	defb 00ah,000h			; 10 x 00h
	defb 085h			; copy 5
	defb 023h,054h,009h,00ah,010h
	defb 006h,00ah			; 6 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04ah,024h
	defb 00ah,000h			; 10 x 00h
	defb 085h			; copy 5
	defb 023h,055h,009h,00ah,010h
	defb 006h,00ah			; 6 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04bh,024h
	defb 00ah,000h			; 10 x 00h
	defb 085h			; copy 5
	defb 023h,056h,009h,00ah,010h
	defb 006h,00ah			; 6 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04ch,024h
	defb 00ah,000h			; 10 x 00h
	defb 085h			; copy 5
	defb 023h,057h,009h,00ah,011h
	defb 006h,00ah			; 6 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04dh,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,04eh,009h
	defb 008h,00ah			; 8 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04fh,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,050h,009h
	defb 008h,00ah			; 8 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04fh,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,050h,009h
	defb 008h,00ah			; 8 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04fh,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,050h,009h
	defb 008h,00ah			; 8 x 0Ah
	defb 083h			; copy 3
	defb 00ch,04fh,024h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 023h,051h,004h
	defb 003h,005h			; 3 x 05h
	defb 082h			; copy 2
	defb 00dh,00eh
	defb 003h,005h			; 3 x 05h
	defb 083h			; copy 3
	defb 006h,052h,024h
	defb 01dh,000h			; 29 x 00h
	defb 000h
; 97E2h. 118 glyphs of 1 bitplane (8 bytes each), tiles 00h-75h. glyph_rows draws them at Y 0. 00h is blank, 01h-0Ah the digits, 0Bh-24h A-Z, 25h-75h hiragana.
glyphs_text:
	defb %00000000			; blank
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; 0
	defb %00111100
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %00111100
	defb %00000000			; 1
	defb %00001000
	defb %00011000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00000000			; 2
	defb %00111100
	defb %01000010
	defb %00000010
	defb %00011100
	defb %00100000
	defb %01000000
	defb %01111110
	defb %00000000			; 3
	defb %00111100
	defb %01000010
	defb %00000010
	defb %00011100
	defb %00000010
	defb %01000010
	defb %00111100
	defb %00000000			; 4
	defb %00001100
	defb %00010100
	defb %00100100
	defb %01000100
	defb %01111110
	defb %00000100
	defb %00000100
	defb %00000000			; 5
	defb %01111110
	defb %01000000
	defb %01111100
	defb %00000010
	defb %00000010
	defb %01000010
	defb %00111100
	defb %00000000			; 6
	defb %00111100
	defb %01000010
	defb %01000000
	defb %01111100
	defb %01000010
	defb %01000010
	defb %00111100
	defb %00000000			; 7
	defb %01111110
	defb %01000010
	defb %01000100
	defb %00001000
	defb %00010000
	defb %00010000
	defb %00010000
	defb %00000000			; 8
	defb %00111100
	defb %01000010
	defb %01000010
	defb %00111100
	defb %01000010
	defb %01000010
	defb %00111100
	defb %00000000			; 9
	defb %00111100
	defb %01000010
	defb %01000010
	defb %00111110
	defb %00000010
	defb %01000010
	defb %00111100
	defb %00000000			; A
	defb %00011000
	defb %00100100
	defb %01000010
	defb %01000010
	defb %01111110
	defb %01000010
	defb %01000010
	defb %00000000			; B
	defb %01111100
	defb %01000010
	defb %01000010
	defb %01111100
	defb %01000010
	defb %01000010
	defb %01111100
	defb %00000000			; C
	defb %00011100
	defb %00100010
	defb %01000000
	defb %01000000
	defb %01000000
	defb %00100010
	defb %00011100
	defb %00000000			; D
	defb %01111000
	defb %01000100
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000100
	defb %01111000
	defb %00000000			; E
	defb %01111110
	defb %01000000
	defb %01000000
	defb %01111100
	defb %01000000
	defb %01000000
	defb %01111110
	defb %00000000			; F
	defb %01111110
	defb %01000000
	defb %01000000
	defb %01111100
	defb %01000000
	defb %01000000
	defb %01000000
	defb %00000000			; G
	defb %00011100
	defb %00100010
	defb %01000000
	defb %01000110
	defb %01000010
	defb %00100010
	defb %00011100
	defb %00000000			; H
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01111110
	defb %01000010
	defb %01000010
	defb %01000010
	defb %00000000			; I
	defb %00111000
	defb %00010000
	defb %00010000
	defb %00010000
	defb %00010000
	defb %00010000
	defb %00111000
	defb %00000000			; J
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000010
	defb %01000010
	defb %00111100
	defb %00000000			; K
	defb %01000010
	defb %01000100
	defb %01001000
	defb %01110000
	defb %01001000
	defb %01000100
	defb %01000010
	defb %00000000			; L
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01111110
	defb %00000000			; M
	defb %01000001
	defb %01100011
	defb %01010101
	defb %01001001
	defb %01000001
	defb %01000001
	defb %01000001
	defb %00000000			; N
	defb %01000010
	defb %01100010
	defb %01010010
	defb %01001010
	defb %01000110
	defb %01000010
	defb %01000010
	defb %00000000			; O
	defb %00111100
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %00111100
	defb %00000000			; P
	defb %01111100
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01111100
	defb %01000000
	defb %01000000
	defb %00000000			; Q
	defb %00111100
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01001010
	defb %01000100
	defb %00111010
	defb %00000000			; R
	defb %01111100
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01111100
	defb %01000100
	defb %01000010
	defb %00000000			; S
	defb %00111100
	defb %01000010
	defb %01000000
	defb %00111100
	defb %00000010
	defb %01000010
	defb %00111100
	defb %00000000			; T
	defb %01111111
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00000000			; U
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %00111100
	defb %00000000			; V
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %00100100
	defb %00011000
	defb %00000000			; W
	defb %01001001
	defb %01001001
	defb %01001001
	defb %01001001
	defb %01001001
	defb %00110110
	defb %00100010
	defb %00000000			; X
	defb %01000010
	defb %01000010
	defb %00100100
	defb %00011000
	defb %00100100
	defb %01000010
	defb %01000010
	defb %00000000			; Y
	defb %01000001
	defb %01000001
	defb %00100010
	defb %00011100
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00000000			; Z
	defb %01111110
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00010000
	defb %00100000
	defb %01111110
	defb %00000000			; あ
	defb %00010000
	defb %01111000
	defb %00100000
	defb %00111100
	defb %01101010
	defb %10110010
	defb %01100100
	defb %00000000			; い
	defb %00000000
	defb %10000000
	defb %10000100
	defb %10000010
	defb %10000010
	defb %10100000
	defb %01000000
	defb %00100000			; う
	defb %00011100
	defb %00000000
	defb %00011100
	defb %01100010
	defb %00000010
	defb %00000100
	defb %00011000
	defb %00000000			; え
	defb %00111100
	defb %00000000
	defb %00011100
	defb %01100100
	defb %00001000
	defb %00011000
	defb %01101110
	defb %00000000			; お
	defb %00100100
	defb %01111010
	defb %00100000
	defb %00111100
	defb %01100010
	defb %10100010
	defb %01101100
	defb %00000000			; か
	defb %00001000
	defb %01000100
	defb %01110010
	defb %11001010
	defb %01001000
	defb %01001000
	defb %01010000
	defb %00000000			; き
	defb %00010000
	defb %01111100
	defb %00001000
	defb %01111110
	defb %00000100
	defb %01000000
	defb %00111100
	defb %00000000			; く
	defb %00001000
	defb %00010000
	defb %00100000
	defb %01000000
	defb %00100000
	defb %00010000
	defb %00001000
	defb %00000000			; け
	defb %10000100
	defb %10111110
	defb %10000100
	defb %10000100
	defb %10000100
	defb %10000100
	defb %01001000
	defb %00000000			; こ
	defb %01111000
	defb %00000100
	defb %00001000
	defb %00000000
	defb %00000000
	defb %01000000
	defb %00111100
	defb %00000000			; さ
	defb %00010000
	defb %01111100
	defb %00001000
	defb %00000100
	defb %00000000
	defb %01000000
	defb %00111100
	defb %00000000			; し
	defb %01000000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100010
	defb %00011100
	defb %00000000			; す
	defb %00001000
	defb %11111110
	defb %00011000
	defb %00101000
	defb %00011000
	defb %00001000
	defb %00110000
	defb %00000000			; せ
	defb %01001000
	defb %01001000
	defb %11111110
	defb %01001000
	defb %01001000
	defb %01000000
	defb %00111100
	defb %00000000			; そ
	defb %01001100
	defb %00110100
	defb %00001000
	defb %11111110
	defb %00010000
	defb %00100000
	defb %00011100
	defb %00000000			; た
	defb %01000000
	defb %01100000
	defb %11001110
	defb %01000000
	defb %01000000
	defb %01010000
	defb %10001110
	defb %00000000			; ち
	defb %00010000
	defb %01111110
	defb %00010000
	defb %00111100
	defb %01100010
	defb %00000010
	defb %00011100
	defb %00000000			; つ
	defb %00000000
	defb %00011100
	defb %11100010
	defb %00000010
	defb %00000010
	defb %00000100
	defb %00011000
	defb %00000000			; て
	defb %00000000
	defb %11111110
	defb %00001000
	defb %00010000
	defb %00100000
	defb %00100000
	defb %00011100
	defb %00000000			; と
	defb %01000000
	defb %00100110
	defb %00111000
	defb %00100000
	defb %01000000
	defb %01000000
	defb %00111110
	defb %00000000			; な
	defb %01000100
	defb %11110010
	defb %01000100
	defb %01000100
	defb %10011100
	defb %00100110
	defb %00011000
	defb %00000000			; に
	defb %01000000
	defb %01001110
	defb %01010000
	defb %01000000
	defb %01000000
	defb %01010000
	defb %01001110
	defb %00000000			; ぬ
	defb %01010000
	defb %01011100
	defb %01110010
	defb %01010010
	defb %11010110
	defb %10101010
	defb %01100100
	defb %00000000			; ね
	defb %00100000
	defb %00101100
	defb %11110010
	defb %00100010
	defb %01100110
	defb %01101010
	defb %10100100
	defb %00000000			; の
	defb %00111000
	defb %01010100
	defb %10010010
	defb %10010010
	defb %10100010
	defb %10100010
	defb %01000100
	defb %00000000			; は
	defb %10000100
	defb %10111110
	defb %10000100
	defb %10000100
	defb %10011100
	defb %10100110
	defb %01011000
	defb %00000000			; ひ
	defb %00000000
	defb %11100100
	defb %00100110
	defb %01000100
	defb %10000100
	defb %10001000
	defb %01110000
	defb %00000000			; ふ
	defb %00110000
	defb %00001000
	defb %00010000
	defb %01010100
	defb %10001010
	defb %10001010
	defb %00110000
	defb %00000000			; へ
	defb %00000000
	defb %00000000
	defb %01100000
	defb %01010000
	defb %10001000
	defb %00000110
	defb %00000000
	defb %00000000			; ほ
	defb %10111110
	defb %10000100
	defb %10111110
	defb %10000100
	defb %10011100
	defb %10100110
	defb %01011000
	defb %00001000			; ま
	defb %01111100
	defb %00001000
	defb %01111100
	defb %00001000
	defb %00111000
	defb %01001100
	defb %00110000
	defb %00000000			; み
	defb %01110000
	defb %00010100
	defb %00010100
	defb %01111110
	defb %10010100
	defb %10100100
	defb %01001000
	defb %00000000			; む
	defb %00100000
	defb %11110100
	defb %00100010
	defb %01100000
	defb %10100100
	defb %01000100
	defb %00111000
	defb %00000000			; め
	defb %01010000
	defb %01011100
	defb %01110010
	defb %01010010
	defb %11010010
	defb %10100010
	defb %01100100
	defb %00000000			; も
	defb %00100000
	defb %01111000
	defb %00100000
	defb %01111000
	defb %00100000
	defb %00100010
	defb %00011100
	defb %00000000			; や
	defb %00010000
	defb %01001100
	defb %01010010
	defb %11100010
	defb %00100100
	defb %00010000
	defb %00001000
	defb %00000000			; ゆ
	defb %00100000
	defb %10111100
	defb %11010010
	defb %10010010
	defb %10010010
	defb %10010100
	defb %00100000
	defb %00000000			; よ
	defb %00001000
	defb %00001110
	defb %00001000
	defb %00001000
	defb %00111000
	defb %01001100
	defb %00110010
	defb %00000000			; ら
	defb %00110000
	defb %00001100
	defb %01000000
	defb %01011100
	defb %01100010
	defb %00000010
	defb %00111100
	defb %00000000			; り
	defb %00100100
	defb %01000010
	defb %01000010
	defb %01010010
	defb %00100010
	defb %00000100
	defb %00111000
	defb %00000000			; る
	defb %00111100
	defb %00001000
	defb %00011100
	defb %01100010
	defb %00010010
	defb %00101010
	defb %00111100
	defb %00000000			; れ
	defb %00100100
	defb %00101100
	defb %11110100
	defb %00100100
	defb %01100100
	defb %01100100
	defb %10100010
	defb %00000000			; ろ
	defb %00111100
	defb %00001000
	defb %00010000
	defb %00111100
	defb %01000010
	defb %00000010
	defb %00111100
	defb %00000000			; わ
	defb %00100000
	defb %00101100
	defb %11110010
	defb %00100010
	defb %01100010
	defb %01100010
	defb %10100100
	defb %00000000			; を
	defb %00010000
	defb %01111100
	defb %00100000
	defb %00111100
	defb %01001000
	defb %01000000
	defb %00111100
	defb %00000000			; ん
	defb %00010000
	defb %00100000
	defb %00100000
	defb %01110000
	defb %01010010
	defb %10010010
	defb %10001100
	defb %00000001			; が
	defb %00001010
	defb %01000100
	defb %01110010
	defb %11001010
	defb %01001000
	defb %01001000
	defb %01010000
	defb %00000001			; ぎ
	defb %00010010
	defb %01111100
	defb %00001000
	defb %01111110
	defb %00000100
	defb %01000000
	defb %00111100
	defb %00000000			; ぐ
	defb %00010000
	defb %00100100
	defb %01001010
	defb %10000100
	defb %01000000
	defb %00100000
	defb %00010000
	defb %00000010			; げ
	defb %10000101
	defb %10111110
	defb %10000100
	defb %10000100
	defb %10000100
	defb %10000100
	defb %01001000
	defb %00000010			; ご
	defb %01110101
	defb %00001010
	defb %00000000
	defb %00000000
	defb %00000000
	defb %10000000
	defb %01111000
	defb %00000010			; ざ
	defb %00010101
	defb %01111110
	defb %00001000
	defb %00000100
	defb %00000000
	defb %01000000
	defb %00111100
	defb %00000010			; じ
	defb %01000101
	defb %00100010
	defb %00100000
	defb %00100000
	defb %00100000
	defb %00100010
	defb %00011100
	defb %00000010			; ず
	defb %00001001
	defb %11111110
	defb %00011000
	defb %00101000
	defb %00011000
	defb %00001000
	defb %00110000
	defb %00000010			; ぜ
	defb %01001001
	defb %01001000
	defb %11111110
	defb %01001000
	defb %01001000
	defb %01000000
	defb %00111100
	defb %00000010			; ぞ
	defb %01001101
	defb %00110100
	defb %00001000
	defb %11111110
	defb %00010000
	defb %00100000
	defb %00011100
	defb %00000010			; だ
	defb %01000101
	defb %01100010
	defb %11001110
	defb %01000000
	defb %01000000
	defb %01010000
	defb %10001110
	defb %00000010			; ぢ
	defb %00010001
	defb %01111110
	defb %00010000
	defb %00111100
	defb %01100010
	defb %00000010
	defb %00011100
	defb %00000010			; づ
	defb %00000101
	defb %00011110
	defb %11100010
	defb %00000010
	defb %00000010
	defb %00000100
	defb %00011000
	defb %00000010			; で
	defb %00000101
	defb %11111110
	defb %00001000
	defb %00010000
	defb %00100000
	defb %00100000
	defb %00011100
	defb %00000010			; ど
	defb %01000101
	defb %00100010
	defb %00100100
	defb %00111000
	defb %01000000
	defb %01000000
	defb %00111110
	defb %00000001			; ば
	defb %10001010
	defb %10111101
	defb %10001000
	defb %10001000
	defb %10011000
	defb %10101100
	defb %01010000
	defb %00000001			; び
	defb %00000010
	defb %11100100
	defb %00100110
	defb %01000100
	defb %10000100
	defb %10001000
	defb %01110000
	defb %00000000			; ぶ
	defb %00110001
	defb %00001010
	defb %00010000
	defb %01010100
	defb %10001010
	defb %10001010
	defb %00110000
	defb %00000000			; べ
	defb %00000010
	defb %00000001
	defb %01100100
	defb %01010010
	defb %10001000
	defb %00000110
	defb %00000000
	defb %00000010			; ぼ
	defb %10111101
	defb %10001000
	defb %10111100
	defb %10001000
	defb %10011000
	defb %10101100
	defb %01011000
	defb %00000010			; ぱ
	defb %10001101
	defb %10111110
	defb %10001000
	defb %10001000
	defb %10011000
	defb %10101100
	defb %01010000
	defb %00000010			; ぴ
	defb %00000101
	defb %11100010
	defb %00100110
	defb %01000100
	defb %10000100
	defb %10001000
	defb %01110000
	defb %00000010			; ぷ
	defb %00110101
	defb %00001010
	defb %00010000
	defb %01010100
	defb %10001010
	defb %10001010
	defb %00110000
	defb %00000000			; ぺ
	defb %00000100
	defb %00001010
	defb %01100100
	defb %01010000
	defb %10001000
	defb %00000110
	defb %00000000
	defb %00000010			; ぽ
	defb %10111101
	defb %10001010
	defb %10111100
	defb %10001000
	defb %10011000
	defb %10101100
	defb %01011000
	defb %00000000			; ぁ
	defb %00000000
	defb %00010000
	defb %00111100
	defb %00010000
	defb %00111100
	defb %01011010
	defb %00110100
	defb %00000000			; ぃ
	defb %00000000
	defb %00000000
	defb %00000000
	defb %01000100
	defb %01000010
	defb %01010010
	defb %00100000
	defb %00000000			; ぅ
	defb %00000000
	defb %00011000
	defb %00000000
	defb %00011000
	defb %00100100
	defb %00000100
	defb %00001000
	defb %00000000			; ぇ
	defb %00000000
	defb %00010000
	defb %00001000
	defb %00111110
	defb %00000100
	defb %00011100
	defb %00100110
	defb %00000000			; ぉ
	defb %00000000
	defb %00000000
	defb %00111010
	defb %00010000
	defb %00011100
	defb %00110010
	defb %01110110
	defb %00000000			; っ
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00011100
	defb %01100010
	defb %00000010
	defb %00001100
	defb %00000000			; ゃ
	defb %00000000
	defb %00000000
	defb %01001000
	defb %00101110
	defb %01110010
	defb %00010100
	defb %00001000
	defb %00000000			; ゅ
	defb %00000000
	defb %00000000
	defb %01010000
	defb %01011100
	defb %01101010
	defb %01001100
	defb %00010000
	defb %00000000			; ょ
	defb %00000000
	defb %00001000
	defb %00001110
	defb %00001000
	defb %00011000
	defb %00101110
	defb %00010000
	defb %00000000			; ゎ
	defb %00000000
	defb %00010000
	defb %00010100
	defb %01111010
	defb %00110010
	defb %01010010
	defb %00010100
; 9B92h. 84 glyphs of 1 bitplane (8 bytes each), tiles 80h-D3h. glyph_rows draws them at Y 20h. 80h-C7h are katakana and C8h-D3h the small katakana.
glyphs_katakana:
	defb %00000000			; ア
	defb %11111110
	defb %00010010
	defb %00010100
	defb %00010000
	defb %00010000
	defb %00100000
	defb %01000000
	defb %00000000			; イ
	defb %00000110
	defb %00011000
	defb %00110000
	defb %11010000
	defb %00010000
	defb %00010000
	defb %00010000
	defb %00000000			; ウ
	defb %00010000
	defb %11111110
	defb %10000010
	defb %10000010
	defb %00000010
	defb %00000100
	defb %00111000
	defb %00000000			; エ
	defb %00000000
	defb %11111110
	defb %00010000
	defb %00010000
	defb %00010000
	defb %00010000
	defb %11111110
	defb %00000000			; オ
	defb %00001000
	defb %11111110
	defb %00001000
	defb %00011000
	defb %00101000
	defb %01001000
	defb %10001000
	defb %00000000			; カ
	defb %00010000
	defb %01111110
	defb %00010010
	defb %00010010
	defb %00100010
	defb %00100010
	defb %01000100
	defb %00000000			; キ
	defb %00100000
	defb %11111100
	defb %00010000
	defb %00010000
	defb %01111110
	defb %00001000
	defb %00001000
	defb %00000000			; ク
	defb %00111110
	defb %01000010
	defb %10000010
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000000			; ケ
	defb %01000000
	defb %01111110
	defb %01000100
	defb %10000100
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000000			; コ
	defb %00000000
	defb %11111110
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000010
	defb %11111110
	defb %00000000			; サ
	defb %01000100
	defb %11111110
	defb %01000100
	defb %01000100
	defb %01000100
	defb %00001000
	defb %00110000
	defb %00000000			; シ
	defb %11000000
	defb %00100000
	defb %11000010
	defb %00100010
	defb %00000100
	defb %00011000
	defb %11100000
	defb %00000000			; ス
	defb %11111110
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00011000
	defb %00100100
	defb %11000010
	defb %00000000			; セ
	defb %01000000
	defb %11111110
	defb %01000010
	defb %01000100
	defb %01000100
	defb %01000000
	defb %00111110
	defb %00000000			; ソ
	defb %10000010
	defb %01000010
	defb %01000010
	defb %00100010
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000000			; タ
	defb %00111110
	defb %00100010
	defb %11100010
	defb %00010010
	defb %00001100
	defb %00001000
	defb %01110000
	defb %00000000			; チ
	defb %00001100
	defb %11110000
	defb %00010000
	defb %11111110
	defb %00010000
	defb %00010000
	defb %11100000
	defb %00000000			; ツ
	defb %10100010
	defb %10100010
	defb %10100010
	defb %01010010
	defb %00000100
	defb %00001000
	defb %01110000
	defb %00000000			; テ
	defb %01111100
	defb %00000000
	defb %11111110
	defb %00001000
	defb %00001000
	defb %00010000
	defb %01100000
	defb %00000000			; ト
	defb %01000000
	defb %01000000
	defb %01110000
	defb %01001000
	defb %01000100
	defb %01000000
	defb %01000000
	defb %00000000			; ナ
	defb %00001000
	defb %11111110
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00010000
	defb %01100000
	defb %00000000			; ニ
	defb %00000000
	defb %01111100
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11111110
	defb %00000000			; ヌ
	defb %11111110
	defb %00000010
	defb %00100010
	defb %00010100
	defb %00001000
	defb %00110100
	defb %11000010
	defb %00000000			; ネ
	defb %01111100
	defb %00000000
	defb %11111110
	defb %00000100
	defb %00111000
	defb %01010100
	defb %10010010
	defb %00000000			; ノ
	defb %00000100
	defb %00000100
	defb %00000100
	defb %00000100
	defb %00001000
	defb %00010000
	defb %11100000
	defb %00000000			; ハ
	defb %01001000
	defb %01001000
	defb %01000100
	defb %01000100
	defb %01000100
	defb %10000010
	defb %10000010
	defb %00000000			; ヒ
	defb %10000000
	defb %10000110
	defb %11111000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %01111110
	defb %00000000			; フ
	defb %11111110
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000000			; ヘ
	defb %00100000
	defb %01010000
	defb %01001000
	defb %10001000
	defb %00000100
	defb %00000010
	defb %00000010
	defb %00000000			; ホ
	defb %00010000
	defb %11111110
	defb %00010000
	defb %01010100
	defb %01010100
	defb %01010100
	defb %10010010
	defb %00000000			; マ
	defb %11111110
	defb %00000010
	defb %00000010
	defb %00000100
	defb %00101000
	defb %00010000
	defb %00001000
	defb %00000000			; ミ
	defb %01111000
	defb %00000110
	defb %01110000
	defb %00001100
	defb %00000000
	defb %01111000
	defb %00000110
	defb %00000000			; ム
	defb %00100000
	defb %00100000
	defb %01000000
	defb %01000100
	defb %10000100
	defb %10000010
	defb %11111110
	defb %00000000			; メ
	defb %00000100
	defb %01000100
	defb %00100100
	defb %00011000
	defb %00011000
	defb %00100100
	defb %11000000
	defb %00000000			; モ
	defb %11111110
	defb %00100000
	defb %00100000
	defb %11111110
	defb %00100000
	defb %00100000
	defb %00011110
	defb %00000000			; ヤ
	defb %01000000
	defb %11111110
	defb %01000010
	defb %01000100
	defb %00101000
	defb %00100000
	defb %00100000
	defb %00000000			; ユ
	defb %00000000
	defb %11111000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %00001000
	defb %11111110
	defb %00000000			; ヨ
	defb %00000000
	defb %11111110
	defb %00000010
	defb %11111110
	defb %00000010
	defb %00000010
	defb %11111110
	defb %00000000			; ラ
	defb %11111110
	defb %00000000
	defb %11111110
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000000			; リ
	defb %01000010
	defb %01000010
	defb %01000010
	defb %01000010
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00000000			; ル
	defb %00010000
	defb %01010000
	defb %01010000
	defb %01010010
	defb %01010010
	defb %10010100
	defb %10011000
	defb %00000000			; レ
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %10000100
	defb %10011000
	defb %11100000
	defb %00000000			; ロ
	defb %00000000
	defb %11111110
	defb %10000010
	defb %10000010
	defb %10000010
	defb %10000010
	defb %11111110
	defb %00000000			; ワ
	defb %11111110
	defb %10000010
	defb %10000010
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000000			; ヲ
	defb %11111110
	defb %00000010
	defb %11111110
	defb %00000010
	defb %00000100
	defb %00001000
	defb %01110000
	defb %00000000			; ン
	defb %11000000
	defb %00100010
	defb %00000010
	defb %00000010
	defb %00000100
	defb %00001000
	defb %11110000
	defb %00000001			; ガ
	defb %00010010
	defb %01111110
	defb %00010010
	defb %00010010
	defb %00100010
	defb %00100010
	defb %01000100
	defb %00000001			; ギ
	defb %00100010
	defb %11111100
	defb %00010000
	defb %00010000
	defb %01111110
	defb %00001000
	defb %00001000
	defb %00000001			; グ
	defb %00111110
	defb %01000100
	defb %10000100
	defb %00000100
	defb %00001000
	defb %00010000
	defb %01100000
	defb %00000001			; ゲ
	defb %01000010
	defb %01111110
	defb %01000100
	defb %10000100
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000001			; ゴ
	defb %00000010
	defb %11111100
	defb %00000100
	defb %00000100
	defb %00000100
	defb %00000100
	defb %11111100
	defb %00000001			; ザ
	defb %01000110
	defb %11111110
	defb %01000100
	defb %01000100
	defb %01000100
	defb %00001000
	defb %00110000
	defb %00000000			; ジ
	defb %11000101
	defb %00100000
	defb %11000010
	defb %00100010
	defb %00000100
	defb %00011000
	defb %11100000
	defb %00000101			; ズ
	defb %00000101
	defb %01111110
	defb %00000100
	defb %00001000
	defb %00011000
	defb %00100100
	defb %11000010
	defb %00000101			; ゼ
	defb %01000101
	defb %11111110
	defb %01000010
	defb %01000100
	defb %01000100
	defb %01000000
	defb %00111110
	defb %00000101			; ゾ
	defb %10000000
	defb %01000010
	defb %01000010
	defb %00100010
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000101			; ダ
	defb %00111110
	defb %00100010
	defb %11100010
	defb %00010010
	defb %00001100
	defb %00001000
	defb %01110000
	defb %00000101			; ヂ
	defb %00001100
	defb %11110000
	defb %00010000
	defb %11111110
	defb %00010000
	defb %00010000
	defb %11100000
	defb %00000000			; ヅ
	defb %10100101
	defb %10100000
	defb %10100010
	defb %01010010
	defb %00000100
	defb %00001000
	defb %01110000
	defb %00000101			; デ
	defb %01111100
	defb %00000000
	defb %11111110
	defb %00001000
	defb %00001000
	defb %00010000
	defb %01100000
	defb %00000000			; ド
	defb %01000101
	defb %01000101
	defb %01110000
	defb %01001000
	defb %01000100
	defb %01000000
	defb %01000000
	defb %00000101			; バ
	defb %01001101
	defb %01001000
	defb %01000100
	defb %01000100
	defb %01000100
	defb %10000010
	defb %10000010
	defb %00000101			; ビ
	defb %10000101
	defb %10000110
	defb %11111000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %01111110
	defb %00000101			; ブ
	defb %00000101
	defb %11111110
	defb %00000010
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000000			; ベ
	defb %00100101
	defb %01010101
	defb %01001000
	defb %10001000
	defb %00000100
	defb %00000010
	defb %00000010
	defb %00000101			; ボ
	defb %00010101
	defb %11111110
	defb %00010000
	defb %01010100
	defb %01010100
	defb %01010100
	defb %10010010
	defb %00000101			; ヴ
	defb %00010101
	defb %11111110
	defb %10000010
	defb %10000010
	defb %00000010
	defb %00000100
	defb %00111000
	defb %00000010			; パ
	defb %01001101
	defb %01001010
	defb %01000100
	defb %01000100
	defb %01000100
	defb %10000010
	defb %10000010
	defb %00000010			; ピ
	defb %10000101
	defb %10000110
	defb %11111000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %01111110
	defb %00000010			; プ
	defb %00000101
	defb %11111110
	defb %00000010
	defb %00000010
	defb %00000100
	defb %00001000
	defb %00110000
	defb %00000000			; ペ
	defb %00100010
	defb %01010101
	defb %01001010
	defb %10001000
	defb %00000100
	defb %00000010
	defb %00000010
	defb %00000010			; ポ
	defb %00010101
	defb %11111110
	defb %00010000
	defb %01010100
	defb %01010100
	defb %01010100
	defb %10010010
	defb %00000000			; ァ
	defb %00000000
	defb %00000000
	defb %00111110
	defb %00000010
	defb %00001100
	defb %00001000
	defb %00010000
	defb %00000000			; ィ
	defb %00000000
	defb %00000000
	defb %00000110
	defb %00001000
	defb %00111000
	defb %00001000
	defb %00001000
	defb %00000000			; ゥ
	defb %00000000
	defb %00000000
	defb %00001000
	defb %00111110
	defb %00100010
	defb %00000010
	defb %00011100
	defb %00000000			; ェ
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00111110
	defb %00001000
	defb %00001000
	defb %00111110
	defb %00000000			; ォ
	defb %00000000
	defb %00000000
	defb %00000100
	defb %00111110
	defb %00001100
	defb %00010100
	defb %00100100
	defb %00000000			; ヵ
	defb %00000000
	defb %00000000
	defb %00010000
	defb %01111100
	defb %00010100
	defb %00100100
	defb %01001000
	defb %00000000			; ヶ
	defb %00000000
	defb %00000000
	defb %00100000
	defb %00111110
	defb %01100100
	defb %00000100
	defb %00001000
	defb %00000000			; ッ
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00101010
	defb %00101010
	defb %00000010
	defb %00011100
	defb %00000000			; ャ
	defb %00000000
	defb %00000000
	defb %00100000
	defb %01111110
	defb %00010100
	defb %00001000
	defb %00001000
	defb %00000000			; ュ
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00111100
	defb %00000100
	defb %00000100
	defb %01111110
	defb %00000000			; ョ
	defb %00000000
	defb %00000000
	defb %01111100
	defb %00000100
	defb %01111100
	defb %00000100
	defb %01111100
	defb %00000000			; ヮ
	defb %00000000
	defb %00000000
	defb %01111100
	defb %01000100
	defb %00000100
	defb %00001000
	defb %00110000
; 9E32h. 14 glyphs of 1 bitplane (8 bytes each), tiles E0h-EDh. glyph_rows draws them at Y 38h. Punctuation.
glyphs_punctuation:
	defb %00011000			; ！
	defb %00011000
	defb %00011000
	defb %00011000
	defb %00011000
	defb %00000000
	defb %00011000
	defb %00000000
	defb %00000000			; ？
	defb %00111110
	defb %01100011
	defb %01100011
	defb %00001110
	defb %00001000
	defb %00000000
	defb %00001000
	defb %00000000			; 「
	defb %01111100
	defb %01000100
	defb %01011100
	defb %01010000
	defb %01010000
	defb %01010000
	defb %01110000
	defb %00000000			; 」
	defb %00001110
	defb %00001010
	defb %00001010
	defb %00001010
	defb %00111010
	defb %00100010
	defb %00111110
	defb %00000000			; 。
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00011000
	defb %00011000
	defb %00000000
	defb %00000000			; 、
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00100000
	defb %00010000
	defb %00000000			; ・
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %01100000
	defb %10010000
	defb %01100000
	defb %00000000			; glyph E7h
	defb %01100000
	defb %00100000
	defb %01000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; （
	defb %01110000
	defb %01100000
	defb %01000000
	defb %01000000
	defb %01000000
	defb %01100000
	defb %01110000
	defb %00000000			; ）
	defb %00001110
	defb %00000110
	defb %00000010
	defb %00000010
	defb %00000010
	defb %00000110
	defb %00001110
	defb %00000000			; glyph EAh
	defb %00001000
	defb %00001100
	defb %11111110
	defb %11111111
	defb %11111110
	defb %00001100
	defb %00001000
	defb %00000000			; ー
	defb %00000000
	defb %00000000
	defb %00000000
	defb %01111111
	defb %00000000
	defb %00000000
	defb %00000000
	defb %01111110			; glyph ECh
	defb %10000001
	defb %10000101
	defb %10010101
	defb %10111101
	defb %10010001
	defb %10000001
	defb %01111110
	defb %00000000			; glyph EDh
	defb %00010000
	defb %00011110
	defb %00100010
	defb %01010100
	defb %00001000
	defb %00000100
	defb %00000000
; 9EA2h. Color-set table, 3 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_radio:
	defw tile_colors_radio_00,tile_colors_radio_01,tile_colors_radio_02
; 9EA8h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_radio_00:
	defb 0dfh,0e0h
; 9EAAh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_radio_01:
	defb 05fh,018h,067h,0e0h
; 9EAEh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_radio_02:
	defb 067h,08fh,013h,05ah
; 9EB2h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_radio:
	defb 01ch,000h,001h			; 28 tiles, 1 bitplane, cell 0/1
	defw tiles_radio_01
	defb 04bh,000h,01dh			; 11 tiles, 2 bitplanes, cell 0/29
	defw tiles_radio_1d
	defb 04eh,001h,030h			; 14 tiles, 2 bitplanes, cell 1/16
	defw tiles_radio_30
	defb 042h,002h,03eh			; 2 tiles, 2 bitplanes, cell 1/30
	defw tiles_radio_3e
	defb 0b7h,001h,040h			; 55 tiles, 3 bitplanes, cell 2/0
	defw tiles_radio_40
	defb 086h,002h,07ah			; 6 tiles, 3 bitplanes, cell 3/26
	defw tiles_radio_7a
	defb 0ffh
; 9ED1h. 28 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_radio_01:
	defb 000h,000h,000h,006h,00fh,01fh,000h,07eh			; tile 00h
	defb 000h,000h,0f3h,073h,033h,000h,000h,000h			; tile 01h
	defb 000h,000h,09ch,09ch,09ch,000h,000h,000h			; tile 02h
	defb 000h,000h,0e7h,0e7h,0e7h,000h,000h,000h			; tile 03h
	defb 000h,000h,038h,038h,038h,000h,000h,000h			; tile 04h
	defb 000h,000h,0f0h,070h,030h,000h,000h,000h			; tile 05h
	defb 000h,000h,0e0h,0e0h,0e0h,000h,000h,000h			; tile 06h
	defb 000h,03ch,05ah,066h,066h,066h,066h,042h			; tile 07h
	defb 024h,066h,066h,066h,066h,05ah,03ch,000h			; tile 08h
	defb 000h,008h,018h,018h,018h,018h,018h,008h			; tile 09h
	defb 010h,018h,018h,018h,018h,018h,008h,000h			; tile 0Ah
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah			; tile 0Bh
	defb 05ch,060h,060h,060h,060h,05ch,03eh,000h			; tile 0Ch
	defb 000h,07ch,03ah,006h,006h,006h,006h,07ah			; tile 0Dh
	defb 03ch,006h,006h,006h,006h,03ah,07ch,000h			; tile 0Eh
	defb 000h,042h,066h,066h,066h,066h,066h,05ah			; tile 0Fh
	defb 03ch,006h,006h,006h,006h,006h,002h,000h			; tile 10h
	defb 000h,03eh,05ch,060h,060h,060h,060h,05ch			; tile 11h
	defb 03ah,006h,006h,006h,006h,03ah,07ch,000h			; tile 12h
	defb 000h,03eh,05ch,060h,060h,060h,060h,03ch			; tile 13h
	defb 05ah,066h,066h,066h,066h,05ah,03ch,000h			; tile 14h
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h			; tile 15h
	defb 004h,006h,006h,006h,006h,006h,002h,000h			; tile 16h
	defb 000h,03ch,05ah,066h,066h,066h,066h,05ah			; tile 17h
	defb 03ch,066h,066h,066h,066h,05ah,03ch,000h			; tile 18h
	defb 000h,000h,000h,000h,000h,018h,018h,000h			; tile 19h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 1Ah
	defb 000h,000h,000h,000h,000h,000h,000h,07eh			; tile 1Bh
; 9FB1h. 11 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_radio_1d:
	defb 000h,000h,001h,000h,000h,000h,007h,000h			; tile 00h
	defb 00fh,000h,01fh,000h,000h,000h,000h,0ffh
	defb 0fch,000h,0fch,000h,000h,000h,0f0h,000h			; tile 01h
	defb 0e0h,000h,0e0h,000h,000h,000h,000h,0ffh
	defb 0ffh,000h,0c4h,000h,0bdh,000h,0cch,000h			; tile 02h
	defb 0f5h,000h,08ch,000h,0ffh,000h,000h,0ffh
	defb 0ffh,000h,02dh,000h,0e5h,000h,069h,000h			; tile 03h
	defb 0edh,000h,02dh,000h,0ffh,000h,000h,0ffh
	defb 0f8h,000h,018h,000h,068h,000h,068h,000h			; tile 04h
	defb 068h,000h,018h,000h,0f8h,000h,000h,0ffh
	defb 000h,000h,000h,000h,000h,000h,007h,000h			; tile 05h
	defb 00fh,000h,01fh,000h,000h,000h,000h,0ffh
	defb 000h,000h,000h,000h,000h,000h,0f0h,000h			; tile 06h
	defb 0e0h,000h,0e0h,000h,000h,000h,000h,0ffh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 07h
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh
	defb 0ffh,000h,08ch,000h,0b5h,000h,08ch,000h			; tile 08h
	defb 0adh,000h,0a4h,000h,0ffh,000h,000h,0ffh
	defb 0ffh,000h,031h,000h,0efh,000h,06fh,000h			; tile 09h
	defb 0efh,000h,031h,000h,0ffh,000h,000h,0ffh
	defb 0fch,000h,074h,000h,074h,000h,0ach,000h			; tile 0Ah
	defb 0ach,000h,0dch,000h,0fch,000h,000h,0ffh
; A061h. 14 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_radio_30:
	defb 0dfh,0d0h,00fh,020h,00fh,020h,00fh,020h			; tile 00h
	defb 00fh,020h,00fh,020h,00fh,020h,00fh,020h
	defb 00fh,020h,00fh,020h,00fh,020h,00fh,020h			; tile 01h
	defb 00fh,020h,00fh,020h,00fh,020h,00fh,020h
	defb 00fh,020h,00fh,020h,00fh,0f0h,0e7h,0e0h			; tile 02h
	defb 087h,090h,087h,090h,087h,098h,087h,098h
	defb 001h,01eh,0ffh,0ffh,000h,000h,054h,000h			; tile 03h
	defb 000h,054h,000h,000h,000h,0ffh,0ffh,000h
	defb 0f8h,000h,0ffh,0ffh,000h,000h,000h,000h			; tile 04h
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,000h
	defb 001h,000h,0ffh,0ffh,000h,000h,000h,000h			; tile 05h
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,000h
	defb 0fch,003h,0ffh,0ffh,000h,000h,02ah,000h			; tile 06h
	defb 000h,02ah,000h,000h,000h,0ffh,0ffh,000h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,0aah,000h			; tile 07h
	defb 000h,0aah,000h,000h,000h,0ffh,0ffh,000h
	defb 013h,054h,013h,054h,013h,054h,013h,054h			; tile 08h
	defb 013h,054h,013h,054h,013h,054h,013h,054h
	defb 013h,054h,013h,054h,013h,054h,013h,054h			; tile 09h
	defb 013h,0d4h,013h,0d4h,013h,054h,013h,054h
	defb 080h,080h,000h,0ffh,0ffh,000h,0ffh,000h			; tile 0Ah
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,000h			; tile 0Bh
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 001h,001h,000h,0ffh,0ffh,000h,0ffh,000h			; tile 0Ch
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 013h,05ch,007h,0f8h,0ffh,000h,0ffh,000h			; tile 0Dh
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
; A141h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_radio_3e:
	defb 0f6h,0f8h,0f4h,0f8h,0f4h,0fah,0f4h,0fah			; tile 00h
	defb 0f4h,0fah,0f4h,0fah,0f4h,0fah,0f4h,0fah
	defb 0f4h,0fah,0f4h,0fah,0f4h,0fah,0f4h,0fah			; tile 01h
	defb 0f4h,0fah,0f4h,0fah,0f4h,0fah,0f4h,0fah
; A161h. 55 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_radio_40:
	defb 0feh,00ah,005h,0fah,00ah,005h,0f0h,00fh			; tile 00h
	defb 000h,0eeh,000h,01fh,0fdh,011h,00eh,0fdh
	defb 011h,00eh,0fdh,011h,00eh,0fdh,011h,00eh
	defb 0f9h,011h,00eh,0f1h,011h,00eh,0e0h,01fh			; tile 01h
	defb 000h,0cdh,000h,03fh,0c0h,03fh,000h,0beh
	defb 020h,05fh,0beh,020h,05fh,0bch,020h,05fh
	defb 087h,098h,000h,087h,0b8h,000h,01fh,0e0h			; tile 02h
	defb 000h,053h,050h,0a0h,003h,0fch,000h,071h
	defb 070h,080h,0c1h,0c4h,000h,0c1h,0c6h,000h
	defb 080h,07fh,000h,0e0h,000h,000h,0eeh,000h			; tile 03h
	defb 00fh,0ech,000h,00fh,0ech,01fh,000h,0deh
	defb 040h,01fh,09ch,07fh,000h,0feh,040h,03fh
	defb 00fh,0f0h,000h,007h,008h,000h,0c7h,0c8h			; tile 04h
	defb 000h,087h,088h,000h,003h,0fch,000h,029h
	defb 028h,0d0h,007h,0f8h,000h,031h,030h,0c0h
	defb 0ffh,001h,000h,0feh,000h,001h,0feh,000h			; tile 05h
	defb 001h,0feh,000h,001h,0feh,001h,000h,0fdh
	defb 000h,003h,0fdh,003h,000h,0fdh,000h,003h
	defb 055h,054h,0a0h,0a1h,02ah,080h,0a1h,02ah			; tile 06h
	defb 080h,0a1h,02ah,080h,081h,0feh,000h,012h
	defb 016h,0e0h,001h,0feh,000h,08ah,00ah,0f0h
	defb 0ffh,000h,000h,0f8h,00ch,003h,0fbh,015h			; tile 07h
	defb 00ah,0f8h,014h,00ah,0f8h,014h,00ah,0f2h
	defb 016h,008h,0e0h,007h,008h,0efh,010h,000h
	defb 080h,000h,000h,04fh,04fh,0b0h,000h,000h			; tile 08h
	defb 000h,055h,000h,000h,000h,055h,000h,000h
	defb 000h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 0ffh,000h,000h,017h,038h,080h,003h,024h			; tile 09h
	defb 050h,003h,024h,050h,043h,064h,010h,013h
	defb 034h,000h,007h,0e8h,000h,0ffh,000h,000h
	defb 0eeh,018h,007h,0feh,012h,00ch,0ech,004h			; tile 0Ah
	defb 018h,0ech,004h,018h,0ech,004h,018h,0ech
	defb 007h,018h,0edh,006h,018h,0efh,004h,018h
	defb 0ffh,07fh,080h,000h,000h,000h,000h,000h			; tile 0Bh
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,000h,0ffh,000h,000h,000h,0ffh,0ffh
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h			; tile 0Ch
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,000h,0ffh,000h,000h,000h,0ffh,0ffh
	defb 0fdh,0fdh,002h,000h,000h,000h,000h,000h			; tile 0Dh
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,000h,0ffh,000h,000h,000h,0ffh,0ffh
	defb 007h,008h,0e0h,063h,064h,010h,023h,024h			; tile 0Eh
	defb 010h,003h,004h,010h,013h,014h,000h,013h
	defb 0d4h,000h,093h,054h,000h,0d3h,014h,000h
	defb 0eeh,005h,019h,0eeh,005h,019h,0eeh,005h			; tile 0Fh
	defb 019h,0eeh,005h,019h,0eeh,005h,019h,0eeh
	defb 005h,019h,0eeh,005h,019h,0eeh,005h,019h
	defb 053h,094h,080h,053h,094h,080h,053h,094h			; tile 10h
	defb 080h,053h,094h,080h,053h,094h,080h,053h
	defb 094h,080h,053h,094h,080h,053h,094h,080h
	defb 0efh,004h,018h,0efh,004h,018h,0ech,007h			; tile 11h
	defb 018h,0edh,006h,019h,0edh,006h,019h,0ech
	defb 006h,019h,0ech,007h,018h,0efh,004h,018h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh			; tile 12h
	defb 000h,0cbh,003h,0fch,000h,000h,000h,000h
	defb 000h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh			; tile 13h
	defb 000h,0ffh,0ffh,000h,000h,000h,000h,000h
	defb 000h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh			; tile 14h
	defb 000h,0ffh,0feh,001h,001h,001h,000h,001h
	defb 001h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 0d3h,014h,000h,0d3h,014h,000h,013h,0d4h			; tile 15h
	defb 000h,013h,054h,080h,013h,054h,080h,013h
	defb 054h,080h,013h,0d4h,000h,0d3h,014h,000h
	defb 0ech,004h,019h,0ech,004h,019h,0ech,004h			; tile 16h
	defb 019h,0ech,004h,019h,0ech,004h,019h,0ech
	defb 004h,019h,0ech,004h,019h,0ech,004h,019h
	defb 0ech,004h,019h,0ech,004h,019h,0ech,004h			; tile 17h
	defb 019h,0ech,004h,019h,0ech,007h,018h,0ech
	defb 007h,018h,0ech,004h,019h,0ech,004h,019h
	defb 0c9h,061h,086h,0cfh,060h,080h,0c0h,060h			; tile 18h
	defb 080h,01fh,01fh,080h,000h,0ffh,000h,07fh
	defb 080h,000h,0d7h,007h,0f8h,0c0h,040h,080h
	defb 0fdh,00ch,0f0h,0ffh,000h,000h,000h,000h			; tile 19h
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,0ffh,000h,000h,000h,000h
	defb 0a7h,087h,018h,0bfh,080h,000h,000h,000h			; tile 1Ah
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,0ffh,000h,000h,000h,000h
	defb 0f6h,0f2h,000h,0feh,002h,000h,000h,000h			; tile 1Bh
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,0ffh,000h,000h,000h,000h
	defb 09fh,01fh,060h,0ffh,000h,000h,000h,000h			; tile 1Ch
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,0ffh,000h,000h,000h,000h
	defb 0dah,0ceh,001h,0fah,00eh,001h,002h,006h			; tile 1Dh
	defb 001h,0f9h,0f9h,000h,000h,0ffh,000h,0fch
	defb 003h,000h,0f8h,0f8h,007h,002h,002h,001h
	defb 0e5h,005h,008h,0e0h,01fh,000h,0ffh,000h			; tile 1Eh
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 0cfh,060h,080h,0c0h,060h,080h,0cfh,060h			; tile 1Fh
	defb 080h,0c8h,060h,087h,0c9h,061h,086h,0c9h
	defb 061h,086h,0c9h,061h,086h,0c9h,061h,086h
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,000h			; tile 20h
	defb 000h,003h,002h,0fch,0fdh,00ch,0f0h,0fdh
	defb 06ch,090h,0fdh,06ch,090h,0fdh,06ch,090h
	defb 0bfh,080h,000h,000h,000h,000h,03fh,000h			; tile 21h
	defb 000h,0a0h,080h,01fh,0a7h,087h,018h,0a7h
	defb 087h,018h,0a7h,084h,01bh,0a7h,087h,018h
	defb 0feh,002h,000h,000h,000h,000h,0fch,000h			; tile 22h
	defb 000h,00eh,00ah,0f0h,0f6h,0f2h,000h,0f6h
	defb 072h,080h,0f6h,012h,0e0h,0f6h,072h,080h
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,000h			; tile 23h
	defb 000h,080h,000h,07fh,09fh,01fh,060h,09fh
	defb 01fh,060h,09fh,010h,06fh,09fh,01fh,060h
	defb 0fah,00eh,001h,002h,006h,001h,0f2h,006h			; tile 24h
	defb 001h,03ah,02eh,0c1h,0dah,0ceh,001h,0dah
	defb 0ceh,001h,0dah,04eh,081h,0dah,0ceh,001h
	defb 0c8h,060h,087h,0c9h,061h,086h,0c9h,061h			; tile 25h
	defb 086h,0c9h,061h,086h,0c9h,061h,086h,0c9h
	defb 061h,086h,0cfh,060h,080h,0c0h,060h,080h
	defb 003h,002h,0fch,0fdh,00ch,0f0h,0fdh,06ch			; tile 26h
	defb 090h,0fdh,0ech,010h,0fdh,0ech,010h,0fdh
	defb 0ech,010h,0ffh,000h,000h,000h,000h,000h
	defb 0a0h,080h,01fh,0a7h,084h,01bh,0a7h,085h			; tile 27h
	defb 01ah,0a7h,084h,01bh,0a7h,085h,01ah,0a7h
	defb 084h,01bh,0bfh,080h,000h,000h,000h,000h
	defb 00eh,00ah,0f0h,0f6h,032h,0c0h,0f6h,0b2h			; tile 28h
	defb 040h,0f6h,032h,0c0h,0f6h,0b2h,040h,0f6h
	defb 032h,0c0h,0feh,002h,000h,000h,000h,000h
	defb 080h,000h,07fh,09fh,010h,06fh,09fh,016h			; tile 29h
	defb 069h,09fh,010h,06fh,09fh,01eh,061h,09fh
	defb 01eh,061h,0ffh,000h,000h,000h,000h,000h
	defb 03ah,02eh,0c1h,0dah,0ceh,001h,0dah,0ceh			; tile 2Ah
	defb 001h,0dah,0ceh,001h,0dah,0ceh,001h,0dah
	defb 0ceh,001h,0fah,00eh,001h,002h,006h,001h
	defb 0cfh,060h,080h,0c8h,060h,087h,0c9h,061h			; tile 2Bh
	defb 086h,0c9h,061h,086h,0c9h,061h,086h,0c9h
	defb 061h,086h,0c9h,061h,086h,0cfh,060h,080h
	defb 0ffh,000h,000h,003h,002h,0fch,0fdh,05ch			; tile 2Ch
	defb 0a0h,0fdh,05ch,0a0h,0fdh,05ch,0a0h,0fdh
	defb 00ch,0f0h,0fdh,0dch,020h,0ffh,000h,000h
	defb 03fh,000h,000h,0a0h,080h,01fh,0a7h,084h			; tile 2Dh
	defb 01bh,0a7h,085h,01ah,0a7h,084h,01bh,0a7h
	defb 087h,018h,0a7h,084h,01bh,0bfh,080h,000h
	defb 0fch,000h,000h,00eh,00ah,0f0h,0f6h,032h			; tile 2Eh
	defb 0c0h,0f6h,0f2h,000h,0f6h,032h,0c0h,0f6h
	defb 0b2h,040h,0f6h,032h,0c0h,0feh,002h,000h
	defb 0ffh,000h,000h,080h,000h,07fh,09fh,010h			; tile 2Fh
	defb 06fh,09fh,017h,068h,09fh,010h,06fh,09fh
	defb 016h,069h,09fh,010h,06fh,0ffh,000h,000h
	defb 0f2h,006h,001h,03ah,02eh,0c1h,0dah,0ceh			; tile 30h
	defb 001h,0dah,0ceh,001h,0dah,0ceh,001h,0dah
	defb 0ceh,001h,0dah,0ceh,001h,0fah,00eh,001h
	defb 0c0h,060h,080h,0cfh,060h,080h,0c8h,060h			; tile 31h
	defb 087h,0c9h,061h,086h,0c9h,061h,086h,0c9h
	defb 061h,086h,0c9h,061h,086h,0c9h,061h,086h
	defb 000h,000h,000h,0ffh,000h,000h,003h,002h			; tile 32h
	defb 0fch,0fdh,09ch,060h,0fdh,0dch,020h,0fdh
	defb 0dch,020h,0fdh,0dch,020h,0fdh,0dch,020h
	defb 000h,000h,000h,03fh,000h,000h,0a0h,080h			; tile 33h
	defb 01fh,0a7h,084h,01bh,0a7h,087h,018h,0a7h
	defb 084h,01bh,0a7h,085h,01ah,0a7h,084h,01bh
	defb 000h,000h,000h,0fch,000h,000h,00eh,00ah			; tile 34h
	defb 0f0h,0f6h,032h,0c0h,0f6h,0b2h,040h,0f6h
	defb 032h,0c0h,0f6h,0f2h,000h,0f6h,032h,0c0h
	defb 000h,000h,000h,0ffh,000h,000h,080h,000h			; tile 35h
	defb 07fh,09fh,010h,06fh,09fh,01eh,061h,09fh
	defb 010h,06fh,09fh,01eh,061h,09fh,010h,06fh
	defb 002h,006h,001h,0f2h,006h,001h,03ah,02eh			; tile 36h
	defb 0c1h,0dah,0ceh,001h,0dah,0ceh,001h,0dah
	defb 0ceh,001h,0dah,0ceh,001h,0dah,0ceh,001h
; A689h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_radio_7a:
	defb 0e4h,01bh,000h,0c0h,03fh,03fh,08fh,05fh			; tile 00h
	defb 030h,08fh,05bh,037h,08fh,058h,037h,08fh
	defb 05fh,030h,080h,05fh,03fh,08fh,05fh,030h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 000h,0ffh,0fdh,0feh,0ffh,001h,0feh,0ffh
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,03fh,0ffh			; tile 02h
	defb 0c0h,03fh,0efh,05fh,03fh,0e0h,05fh,03fh
	defb 0ffh,040h,000h,0ffh,0ffh,03fh,0ffh,0c0h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,0fch,0ffh			; tile 03h
	defb 003h,0fch,0f7h,0f9h,0fch,007h,0f9h,0fch
	defb 0ffh,001h,000h,0ffh,0ffh,0fch,0ffh,003h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh			; tile 04h
	defb 000h,0ffh,0bfh,07fh,0ffh,080h,07fh,0ffh
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,000h
	defb 002h,0fch,000h,000h,0feh,0fch,0f0h,0fah			; tile 05h
	defb 00ch,0f0h,0dah,0e4h,0f0h,01ah,0e4h,0f0h
	defb 0fah,004h,000h,0fah,0fch,0f0h,0fah,00ch
; A719h. Grid of 19 rows by 8 columns: one tile byte per cell, 152 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
radio_cells:
	defb 000h,03eh,030h,000h,000h,000h,000h,000h
	defb 000h,03fh,031h,000h,000h,000h,000h,000h
	defb 000h,040h,032h,000h,000h,000h,000h,000h
	defb 000h,041h,042h,000h,000h,000h,000h,000h
	defb 000h,043h,044h,045h,046h,045h,046h,000h
	defb 047h,048h,033h,034h,035h,036h,037h,049h
	defb 04ah,04bh,04ch,04ch,04ch,04ch,04dh,04eh
	defb 04fh,01bh,01bh,01bh,01bh,01bh,01bh,050h
	defb 04fh,024h,024h,024h,01fh,020h,021h,050h
	defb 04fh,01bh,01bh,01bh,01bh,01bh,01bh,050h
	defb 04fh,01bh,01bh,01bh,01ah,01bh,01bh,050h
	defb 051h,052h,053h,053h,053h,053h,054h,055h
	defb 056h,07ah,07bh,07ch,07dh,07eh,07fh,038h
	defb 056h,065h,066h,067h,068h,069h,06ah,038h
	defb 056h,06bh,06ch,06dh,06eh,06fh,070h,038h
	defb 056h,071h,072h,073h,074h,075h,076h,038h
	defb 056h,05fh,060h,061h,062h,063h,064h,038h
	defb 057h,058h,059h,05ah,05bh,05ch,05dh,039h
	defb 05eh,03ah,03bh,03bh,03bh,03bh,03ch,03dh
; A7B1h. 10 words, each the address of a grid of 1 row by 6 columns (meter_draw_a picks one with A).
meter_grids_top:
	defw meter_top_0,meter_top_0,meter_top_2,meter_top_3,meter_top_4
	defw meter_top_5,meter_top_6,meter_top_7,meter_top_8,meter_top_9
; A7C5h. 10 words, each the address of a grid of 1 row by 2 columns (meter_draw_a picks one with A).
meter_grids_bottom:
	defw meter_bottom_0,meter_bottom_1,meter_bottom_2,meter_bottom_2,meter_bottom_2
	defw meter_bottom_2,meter_bottom_2,meter_bottom_2,meter_bottom_2,meter_bottom_2
; A7D9h. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_0:
	defb 01bh,01bh,01bh,01bh,01bh,01bh
; A7DFh. Grid of 1 row by 2 columns: one tile byte per cell, 2 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_bottom_0:
	defb 024h,024h
; A7E1h. Grid of 1 row by 2 columns: one tile byte per cell, 2 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_bottom_1:
	defb 022h,023h
; A7E3h. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_2:
	defb 01bh,01ch,01bh,01bh,01bh,01bh
; A7E9h. Grid of 1 row by 2 columns: one tile byte per cell, 2 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_bottom_2:
	defb 01dh,01eh
; A7EBh. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_3:
	defb 01bh,001h,01bh,01bh,01bh,01bh
; A7F1h. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_4:
	defb 01bh,001h,006h,01bh,01bh,01bh
; A7F7h. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_5:
	defb 01bh,001h,002h,01bh,01bh,01bh
; A7FDh. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_6:
	defb 01bh,001h,002h,003h,01bh,01bh
; A803h. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_7:
	defb 01bh,001h,002h,003h,007h,01bh
; A809h. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_8:
	defb 01bh,001h,002h,003h,004h,01bh
; A80Fh. Grid of 1 row by 6 columns: one tile byte per cell, 6 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
meter_top_9:
	defb 01bh,001h,002h,003h,004h,005h
; A815h. Grid of 1 row by 3 columns: one tile byte per cell, 3 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
codec_send_on_cells:
	defb 01fh,020h,021h
; A818h. Grid of 1 row by 3 columns: one tile byte per cell, 3 bytes. grid_copy and its variants copy the 8 by 8 tiles from page 2.
codec_send_off_cells:
	defb 025h,026h,027h
; A81Bh. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_blast:
	defb 000h,0c0h,0fbh			; page 00h, VRAM FBC0h
	defb 010h,000h			; 16 x 00h
	defb 082h			; copy 2
	defb 002h,001h
	defb 003h,000h			; 3 x 00h
	defb 002h,001h			; 2 x 01h
	defb 082h			; copy 2
	defb 007h,003h
	defb 004h,001h			; 4 x 01h
	defb 0b1h			; copy 49
	defb 003h,000h,000h,007h,09fh,0fch,0f0h,0e0h
	defb 0c0h,080h,000h,080h,0c0h,080h,0c0h,0e0h
	defb 0dch,03fh,047h,0c8h,0fah,07ch,014h,00eh
	defb 006h,00bh,007h,003h,006h,00dh,016h,01eh
	defb 079h,0f8h,0c0h,000h,000h,003h,00fh,01fh
	defb 03fh,07fh,0ffh,07fh,03fh,07fh,03fh,01fh
	defb 023h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0e8h,0f0h,0f8h,0f4h,0f8h,0fch,0f8h
	defb 0f0h,0e8h,0e0h,080h
	defb 004h,000h			; 4 x 00h
	defb 0b4h			; copy 52
	defb 0f0h,018h,00ch,007h,00fh,00fh,00eh,01eh
	defb 03ch,03dh,03dh,01fh,01eh,01eh,000h,010h
	defb 018h,038h,0fdh,0e7h,081h,020h,010h,020h
	defb 0e7h,0fch,0cah,003h,021h,009h,000h,000h
	defb 01fh,03fh,0ffh,0ffh,0cfh,0f3h,06bh,07ch
	defb 079h,0f8h,0d2h,0c6h,018h,0c0h,000h,003h
	defb 00eh,0f8h,0f0h,0e0h
	defb 003h,0f0h			; 3 x F0h
	defb 0a4h			; copy 36
	defb 0b8h,0d8h,058h,038h,070h,030h,020h,027h
	defb 069h,0fah,0f2h,0d3h,049h,02ch,030h,018h
	defb 01fh,01fh,033h,020h,040h,000h,000h,0a3h
	defb 060h,081h,0c9h,079h,0f3h,07fh,005h,03ch
	defb 0ech,0feh,0f3h,001h
	defb 003h,000h			; 3 x 00h
	defb 002h,0e1h			; 2 x E1h
	defb 099h			; copy 25
	defb 080h,008h,03ch,07dh,0bbh,0ffh,0fbh,07fh
	defb 0ffh,0ffh,0fch,078h,000h,000h,0c0h,0c0h
	defb 0e0h,060h,070h,038h,03ch,0b4h,072h,0e1h
	defb 0c1h
	defb 006h,000h			; 6 x 00h
	defb 0a8h			; copy 40
	defb 006h,01fh,037h,07bh,077h,0c6h,080h,08dh
	defb 03fh,077h,07dh,017h,0a7h,05fh,04dh,000h
	defb 000h,08ch,0c3h,0e5h,0e0h,021h,0c1h,04bh
	defb 00eh,0b9h,08fh,007h,0c7h,09fh,0bdh,060h
	defb 050h,010h,030h,0b2h,0d8h,04eh,03fh,01fh
	defb 00bh,000h			; 11 x 00h
	defb 087h			; copy 7
	defb 01bh,032h,001h,0e8h,00ch,04eh,004h
	defb 005h,000h			; 5 x 00h
	defb 089h			; copy 9
	defb 003h,002h,003h,001h,001h,003h,003h,002h
	defb 002h
	defb 003h,003h			; 3 x 03h
	defb 08bh			; copy 11
	defb 002h,004h,000h,004h,040h,020h,0a0h,0c0h
	defb 080h,0c0h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 002h,080h			; 2 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 082h			; copy 2
	defb 040h,080h
	defb 007h,000h			; 7 x 00h
	defb 082h			; copy 2
	defb 001h,003h
	defb 003h,007h			; 3 x 07h
	defb 084h			; copy 4
	defb 00fh,01fh,03fh,03fh
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 003h,03dh,0c7h,0f9h,09ch,027h,04fh,0d8h
	defb 0beh,0f8h,0e9h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 07ch,0ffh,08dh,036h,0fah,08dh,0d3h,0e4h
	defb 0f2h,03ah,0efh,0f5h
	defb 006h,000h			; 6 x 00h
	defb 002h,080h			; 2 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 005h,0e0h			; 5 x E0h
	defb 08ah			; copy 10
	defb 0c0h,02fh,025h,026h,016h,017h,009h,004h
	defb 006h,007h
	defb 007h,000h			; 7 x 00h
	defb 08ah			; copy 10
	defb 06ch,03eh,0f7h,073h,0f4h,0dbh,0e6h,07eh
	defb 0dfh,0fch
	defb 006h,000h			; 6 x 00h
	defb 08bh			; copy 11
	defb 0fch,03eh,0edh,09fh,0ffh,0f7h,0ceh,0fch
	defb 0f0h,0c7h,03ch
	defb 005h,000h			; 5 x 00h
	defb 082h			; copy 2
	defb 0c0h,080h
	defb 006h,040h			; 6 x 40h
	defb 002h,080h			; 2 x 80h
	defb 006h,000h			; 6 x 00h
	defb 088h			; copy 8
	defb 010h,01ah,01bh,00fh,00eh,007h,003h,001h
	defb 008h,000h			; 8 x 00h
	defb 089h			; copy 9
	defb 0bfh,0c7h,00fh,08fh,00fh,027h,019h,081h
	defb 020h
	defb 007h,000h			; 7 x 00h
	defb 08ah			; copy 10
	defb 0e3h,0c3h,0f3h,0e1h,000h,08bh,033h,007h
	defb 00fh,038h
	defb 008h,000h			; 8 x 00h
	defb 006h,080h			; 6 x 80h
	defb 00eh,000h			; 14 x 00h
	defb 08ah			; copy 10
	defb 002h,038h,006h,063h,0ffh,0ffh,03fh,041h
	defb 007h,01fh
	defb 006h,000h			; 6 x 00h
	defb 0aah			; copy 42
	defb 072h,0f9h,01dh,076h,02eh,0bbh,0bdh,0fdh
	defb 078h,0eeh,018h,030h,070h,0d0h,0efh,0bch
	defb 0b8h,0d9h,0cbh,06eh,072h,05fh,024h,033h
	defb 01ch,007h,026h,002h,002h,0f8h,044h,000h
	defb 000h,081h,000h,000h,003h,000h,093h,091h
	defb 03fh,0e6h
	defb 006h,000h			; 6 x 00h
	defb 084h			; copy 4
	defb 01dh,07fh,0f9h,09ch
	defb 00ah,000h			; 10 x 00h
	defb 087h			; copy 7
	defb 07ch,0feh,0ffh,09fh,0e3h,089h,011h
	defb 005h,000h			; 5 x 00h
	defb 097h			; copy 23
	defb 004h,002h,01fh,007h,011h,01ch,01eh,00ch
	defb 00fh,01fh,01ch,01ch,018h,011h,007h,01ch
	defb 0a0h,0a0h,060h,0e0h,0c0h,040h,080h
	defb 005h,040h			; 5 x 40h
	defb 083h			; copy 3
	defb 0c0h,080h,080h
	defb 005h,000h			; 5 x 00h
	defb 08ch			; copy 12
	defb 040h,021h,086h,080h,040h,061h,023h,01bh
	defb 041h,036h,018h,007h
	defb 004h,000h			; 4 x 00h
	defb 091h			; copy 17
	defb 001h,000h,000h,003h,088h,000h,000h,009h
	defb 086h,048h,0cch,080h,000h,007h,008h,000h
	defb 006h
	defb 00ch,000h			; 12 x 00h
	defb 085h			; copy 5
	defb 080h,0c0h,000h,010h,080h
	defb 003h,000h			; 3 x 00h
	defb 085h			; copy 5
	defb 0c0h,060h,010h,080h,088h
	defb 008h,000h			; 8 x 00h
	defb 08ah			; copy 10
	defb 003h,005h,00fh,009h,00ch,00fh,007h,000h
	defb 000h,001h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 07ch,0bah,0e9h,08fh,06bh,0adh,0fch,03eh
	defb 0f2h,01ch,0fch,0c4h,0e8h
	defb 006h,000h			; 6 x 00h
	defb 08ah			; copy 10
	defb 003h,006h,00bh,00fh,00fh,00ah,007h,000h
	defb 000h,001h
	defb 003h,000h			; 3 x 00h
	defb 0a6h			; copy 38
	defb 07ch,0c6h,097h,0f9h,09dh,0dbh,0f4h,0eah
	defb 03eh,0f4h,0fch,0bch,0d8h,002h,00dh,013h
	defb 027h,026h,05eh,059h,075h,07eh,057h,0b7h
	defb 0e5h,00bh,00eh,00ch,000h,0f8h,0d8h,038h
	defb 070h,030h,0e0h,0c0h,080h,080h
	defb 007h,000h			; 7 x 00h
	defb 099h			; copy 25
	defb 003h,00eh,01dh,039h,03bh,06fh,06ah,076h
	defb 04dh,075h,0d7h,0e7h,00dh,00ah,00ch,000h
	defb 078h,028h,0c8h,090h,0d0h,020h,040h,080h
	defb 080h
	defb 007h,000h			; 7 x 00h
	defb 000h
; AAD9h. Color-set table, 3 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_title:
	defw tile_colors_title_00,tile_colors_title_01,tile_colors_title_02
; AADFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_title_00:
	defb 001h,024h,035h,067h
; AAE3h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_title_01:
	defb 013h,056h
; AAE5h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_title_02:
	defb 013h,046h
; AAE7h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_title:
	defb 002h,000h,001h			; 2 tiles, 1 bitplane, cell 0/1
	defw tiles_title_01
	defb 04bh,000h,010h			; 11 tiles, 2 bitplanes, cell 0/16
	defw tiles_title_10
	defb 050h,001h,020h			; 16 tiles, 2 bitplanes, cell 1/0
	defw tiles_title_20
	defb 041h,002h,030h			; 1 tiles, 2 bitplanes, cell 1/16
	defw tiles_title_30
	defb 0bfh,000h,040h			; 63 tiles, 3 bitplanes, cell 2/0
	defw tiles_title_40
	defb 0adh,000h,081h			; 45 tiles, 3 bitplanes, cell 4/1
	defw tiles_title_81
	defb 0a0h,000h,0b0h			; 32 tiles, 3 bitplanes, cell 5/16
	defw tiles_title_b0
	defb 0a3h,000h,0d0h			; 35 tiles, 3 bitplanes, cell 6/16
	defw tiles_title_d0
	defb 0ffh
; AB10h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_title_01:
	defb 080h,080h,080h,000h,000h,000h,080h,080h			; tile 00h
	defb 000h,000h,080h,080h,080h,080h,080h,080h			; tile 01h
; AB20h. 11 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_title_10:
	defb 044h,083h,045h,083h,045h,083h,045h,083h			; tile 00h
	defb 045h,083h,045h,083h,045h,083h,045h,083h
	defb 045h,083h,0a5h,0c3h,0a5h,0c3h,0a5h,0c3h			; tile 01h
	defb 0a5h,0c3h,0a5h,0c3h,0a5h,0c3h,0a5h,0c3h
	defb 000h,000h,0e0h,000h,020h,0c0h,0a0h,0c0h			; tile 02h
	defb 0a0h,0c0h,0a0h,0c0h,0a0h,0c0h,0a0h,0c0h
	defb 0a0h,0c0h,020h,0c0h,000h,000h,080h,000h			; tile 03h
	defb 0c0h,000h,060h,080h,060h,080h,030h,0c0h
	defb 0b0h,0c0h,0b0h,0c0h,0b0h,0c0h,0b0h,0c0h			; tile 04h
	defb 0b0h,0c0h,0b0h,0c0h,0b0h,0c0h,0b0h,0c0h
	defb 0b0h,0c0h,0b0h,0c0h,030h,0c0h,060h,080h			; tile 05h
	defb 060h,080h,0c0h,000h,080h,000h,000h,000h
	defb 040h,080h,040h,080h,040h,080h,040h,080h			; tile 06h
	defb 040h,080h,040h,080h,040h,080h,040h,080h
	defb 080h,000h,040h,080h,041h,080h,041h,080h			; tile 07h
	defb 041h,080h,041h,080h,041h,080h,041h,080h
	defb 041h,080h,082h,001h,042h,081h,042h,081h			; tile 08h
	defb 042h,081h,042h,081h,042h,081h,042h,081h
	defb 080h,000h,080h,000h,080h,000h,080h,000h			; tile 09h
	defb 040h,080h,040h,080h,040h,080h,040h,080h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 0Ah
	defb 000h,000h,000h,000h,0f8h,000h,018h,0e0h
; ABD0h. 16 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_title_20:
	defb 0bfh,0c1h,0bdh,0c3h,0bdh,0c3h,0bdh,0c3h			; tile 00h
	defb 0bdh,0c3h,0bdh,0c3h,0bdh,0c3h,0bdh,0c3h
	defb 07dh,083h,07dh,083h,07dh,083h,0bdh,0c3h			; tile 01h
	defb 0bdh,0c3h,0beh,0c1h,0beh,0c1h,0beh,0c1h
	defb 0f5h,00eh,0f5h,00eh,0f3h,00ch,0f3h,00ch			; tile 02h
	defb 0f3h,00ch,0f7h,008h,0f7h,008h,0f7h,008h
	defb 07bh,084h,079h,086h,079h,086h,079h,086h			; tile 03h
	defb 079h,086h,078h,085h,07ah,087h,07ah,087h
	defb 0bdh,0c3h,07dh,083h,07dh,083h,07ah,087h			; tile 04h
	defb 07ah,087h,07ah,087h,07ah,087h,07ah,087h
	defb 0beh,0c1h,0beh,0c1h,0beh,0c1h,0deh,061h			; tile 05h
	defb 0deh,061h,0dfh,060h,0dfh,060h,0dfh,060h
	defb 0f7h,008h,0f3h,00ch,0f3h,00ch,0f3h,00ch			; tile 06h
	defb 0f3h,00ch,0f5h,00eh,0f5h,00eh,0f5h,00eh
	defb 0f5h,00eh,0f6h,00fh,0f6h,00fh,0f6h,00fh			; tile 07h
	defb 0f6h,00fh,0f5h,00dh,0f5h,00dh,0f5h,00dh
	defb 07eh,081h,07fh,080h,07fh,080h,07fh,080h			; tile 08h
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h			; tile 09h
	defb 07fh,080h,07bh,084h,07bh,084h,07bh,084h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 0Ah
	defb 0ffh,000h,0ffh,000h,0f7h,008h,0f7h,008h
	defb 0fdh,003h,0fdh,003h,0fdh,003h,07dh,083h			; tile 0Bh
	defb 07dh,083h,07dh,083h,07dh,083h,07dh,083h
	defb 07dh,083h,07dh,083h,07dh,083h,07dh,083h			; tile 0Ch
	defb 07dh,083h,07dh,083h,07dh,083h,07dh,083h
	defb 05fh,060h,05fh,060h,05fh,060h,05fh,060h			; tile 0Dh
	defb 05fh,060h,05fh,060h,05fh,060h,05fh,060h
	defb 0f5h,00dh,0f5h,00dh,0f5h,00dh,0f5h,00dh			; tile 0Eh
	defb 0f5h,00dh,0f5h,00dh,0f5h,00dh,0f5h,00dh
	defb 07dh,083h,07dh,083h,07dh,083h,07dh,083h			; tile 0Fh
	defb 07dh,083h,07dh,083h,07dh,083h,0fdh,003h
; ACD0h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_title_30:
	defb 0feh,023h,0ffh,021h,0ffh,031h,0ffh,031h			; tile 00h
	defb 0ffh,031h,0ffh,031h,0ffh,031h,0ffh,001h
; ACE0h. 63 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_title_40:
	defb 040h,03fh,000h,05fh,03fh,000h,05fh,03fh			; tile 00h
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,050h,038h,00fh
	defb 008h,0f7h,000h,0f7h,0ffh,000h,0d7h,0ffh			; tile 01h
	defb 0e3h,014h,07fh,0a2h,014h,07fh,0a2h,014h
	defb 07fh,0a2h,008h,03eh,0d5h,008h,03eh,0d5h
	defb 001h,0feh,000h,0fdh,0feh,000h,0f5h,0feh			; tile 02h
	defb 0f8h,005h,00eh,0f8h,005h,00eh,0f8h,005h
	defb 00eh,0f8h,005h,00eh,0f8h,005h,00eh,0f8h
	defb 040h,03fh,000h,05fh,03fh,000h,05fh,03fh			; tile 03h
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,050h,038h,00fh
	defb 002h,0fch,000h,0fah,0fch,000h,0eah,0fch			; tile 04h
	defb 0f0h,00ah,01ch,0f0h,00ah,01ch,0f0h,00ah
	defb 0fch,0f0h,07ah,0fch,080h,042h,0fch,080h
	defb 020h,01fh,000h,02fh,01fh,000h,02fh,01fh			; tile 05h
	defb 007h,028h,01ch,007h,028h,01ch,007h,028h
	defb 01fh,007h,02eh,01fh,001h,022h,01fh,001h
	defb 000h,0ffh,000h,0feh,0ffh,000h,0fah,0ffh			; tile 06h
	defb 0fch,002h,007h,0fch,002h,007h,0fch,002h
	defb 01fh,0fch,00eh,01fh,0f0h,008h,01fh,0f0h
	defb 088h,007h,000h,08bh,007h,000h,08bh,007h			; tile 07h
	defb 001h,08ah,007h,001h,08ah,007h,001h,08ah
	defb 007h,001h,08ah,007h,001h,08ah,007h,001h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,0fdh,0ffh			; tile 08h
	defb 0feh,001h,003h,0feh,001h,003h,0feh,001h
	defb 003h,0feh,001h,023h,0feh,001h,023h,0feh
	defb 001h,0feh,000h,0fdh,0feh,000h,0f5h,0feh			; tile 09h
	defb 0f8h,005h,08eh,0f8h,005h,08eh,0f8h,005h
	defb 08eh,0f8h,005h,08eh,0f8h,005h,08eh,0f8h
	defb 030h,00fh,000h,047h,03fh,000h,05fh,03fh			; tile 0Ah
	defb 007h,098h,078h,00fh,0a0h,070h,01fh,0a0h
	defb 070h,01fh,0a0h,071h,01fh,0a0h,071h,01fh
	defb 006h,0f8h,000h,0f1h,0feh,000h,0fdh,0feh			; tile 0Bh
	defb 0f0h,00ch,00fh,0f8h,002h,007h,0fch,002h
	defb 007h,0fch,002h,0c7h,0fch,082h,0c7h,07ch
	defb 008h,007h,000h,00bh,007h,000h,00bh,007h			; tile 0Ch
	defb 001h,08ah,007h,001h,08ah,007h,001h,08ah
	defb 007h,001h,08ah,007h,001h,08ah,007h,001h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,0fdh,0ffh			; tile 0Dh
	defb 0feh,001h,003h,0feh,001h,003h,0feh,001h
	defb 01fh,0feh,00fh,01fh,0f0h,008h,01fh,0f0h
	defb 080h,07fh,000h,0bfh,07fh,000h,0bfh,07fh			; tile 0Eh
	defb 01fh,0a0h,070h,01fh,0a0h,070h,01fh,0a0h
	defb 070h,01fh,0a0h,072h,01fh,0a0h,072h,01fh
	defb 004h,0f8h,000h,0f4h,0f8h,000h,0d4h,0f8h			; tile 0Fh
	defb 0e0h,014h,038h,0e0h,014h,038h,0e0h,014h
	defb 038h,0e0h,014h,038h,0e0h,014h,038h,0e0h
	defb 040h,03fh,000h,05fh,03fh,000h,05fh,03fh			; tile 10h
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,050h,038h,00fh
	defb 006h,0f8h,000h,0f1h,0feh,000h,0fdh,0feh			; tile 11h
	defb 0f0h,00ch,00fh,0f8h,002h,007h,0fch,002h
	defb 007h,0fch,002h,0c7h,0fch,002h,0c7h,0fch
	defb 003h,000h,000h,004h,003h,000h,00dh,003h			; tile 12h
	defb 000h,009h,007h,000h,00ah,007h,001h,00ah
	defb 007h,001h,00ah,007h,001h,00ah,007h,001h
	defb 000h,0ffh,000h,07eh,0ffh,000h,0ffh,0ffh			; tile 13h
	defb 07eh,081h,081h,0ffh,000h,000h,0ffh,000h
	defb 018h,0ffh,000h,018h,0ffh,000h,018h,0ffh
	defb 0c0h,000h,000h,020h,0c0h,000h,0b0h,0c0h			; tile 14h
	defb 000h,090h,0e0h,000h,050h,0e0h,080h,050h
	defb 0e0h,080h,050h,0e0h,080h,050h,0e0h,080h
	defb 050h,038h,00fh,050h,038h,00fh,050h,038h			; tile 15h
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,050h,038h,00fh
	defb 008h,03eh,0d5h,008h,0beh,0d5h,000h,09ch			; tile 16h
	defb 0ebh,000h,09ch,0ebh,000h,09ch,0ebh,000h
	defb 0ddh,0ebh,000h,0c9h,0f7h,000h,0c9h,0f7h
	defb 005h,00eh,0f8h,005h,08eh,0f8h,005h,08eh			; tile 17h
	defb 0f8h,005h,08eh,0f8h,005h,08eh,0f8h,005h
	defb 08eh,0f8h,005h,08eh,0f8h,005h,08eh,0f8h
	defb 050h,038h,00fh,050h,038h,00fh,050h,038h			; tile 18h
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,050h,038h,00fh
	defb 05ch,0e0h,080h,042h,0fch,080h,07ah,0fch			; tile 19h
	defb 080h,01ah,0fch,0f0h,00ah,01ch,0f0h,00ah
	defb 01ch,0f0h,00ah,0fch,0f0h,07ah,0fch,080h
	defb 01ah,007h,001h,00ah,007h,001h,00ah,007h			; tile 1Ah
	defb 001h,00ah,007h,001h,00ah,007h,001h,00ah
	defb 007h,001h,00ah,007h,001h,00ah,007h,001h
	defb 00bh,01ch,0f0h,00ah,01ch,0f0h,00ah,01ch			; tile 1Bh
	defb 0f0h,00ah,01ch,0f0h,00ah,01ch,0f0h,00ah
	defb 01ch,0f0h,00ah,01ch,0f0h,00ah,01ch,0f0h
	defb 00ah,007h,001h,00ah,007h,001h,014h,00eh			; tile 1Ch
	defb 003h,014h,00eh,003h,014h,00eh,003h,014h
	defb 00eh,003h,014h,00eh,003h,014h,00eh,003h
	defb 005h,08eh,0f8h,005h,08eh,0f8h,005h,08eh			; tile 1Dh
	defb 0f8h,005h,08eh,0f8h,005h,08eh,0f8h,005h
	defb 08eh,0f8h,005h,08eh,0f8h,005h,08eh,0f8h
	defb 0a0h,071h,01fh,0a0h,071h,01fh,0a0h,071h			; tile 1Eh
	defb 01fh,0a0h,071h,01fh,0a0h,071h,01fh,0a0h
	defb 071h,01fh,0a0h,071h,01fh,0a0h,071h,01fh
	defb 082h,0c7h,07ch,082h,0ffh,07ch,0feh,0ffh			; tile 1Fh
	defb 000h,0feh,0ffh,000h,0d6h,0ffh,0fch,002h
	defb 087h,0fch,002h,087h,0fch,002h,0c7h,0fch
	defb 08ah,007h,001h,08ah,007h,001h,08ah,007h			; tile 20h
	defb 001h,08ah,007h,001h,08ah,007h,001h,08ah
	defb 007h,001h,08ah,007h,001h,08ah,007h,001h
	defb 00bh,01ch,0f0h,008h,01fh,0f0h,00fh,01fh			; tile 21h
	defb 0f0h,003h,01fh,0feh,001h,003h,0feh,001h
	defb 003h,0feh,001h,01fh,0feh,00fh,01fh,0f0h
	defb 0a0h,072h,01fh,0a0h,072h,01fh,040h,0e3h			; tile 22h
	defb 03fh,040h,0e3h,03fh,040h,0e3h,03fh,040h
	defb 0e3h,03fh,040h,0e3h,03fh,040h,0e0h,03fh
	defb 014h,038h,0e0h,00ah,01ch,0f0h,00ah,01ch			; tile 23h
	defb 0f0h,00ah,01ch,0f0h,00ah,01ch,0f0h,00ah
	defb 01ch,0f0h,00ah,01ch,0f0h,00ah,01ch,0f0h
	defb 050h,038h,00fh,050h,038h,00fh,050h,038h			; tile 24h
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,050h,038h,00fh
	defb 002h,0c7h,0fch,002h,0c7h,0fch,002h,0c7h			; tile 25h
	defb 0fch,005h,00eh,0f8h,00ah,01ch,0f0h,005h
	defb 00eh,0f8h,002h,0c7h,0fch,002h,0c7h,0fch
	defb 00ah,007h,001h,00ah,007h,001h,00bh,007h			; tile 26h
	defb 000h,008h,007h,000h,007h,000h,000h,001h
	defb 000h,000h,002h,001h,000h,002h,001h,000h
	defb 000h,018h,0ffh,000h,0f8h,0ffh,0e0h,0f0h			; tile 27h
	defb 01fh,020h,0f1h,01fh,040h,0e1h,03fh,041h
	defb 0e3h,03eh,081h,0c3h,07eh,082h,0c7h,07ch
	defb 050h,0e0h,080h,050h,0e0h,080h,050h,0e0h			; tile 28h
	defb 080h,090h,0e0h,000h,0a0h,0c0h,000h,020h
	defb 0c0h,000h,040h,080h,000h,040h,080h,000h
	defb 050h,038h,00fh,050h,038h,00fh,050h,038h			; tile 29h
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,05fh,03fh,00fh
	defb 041h,0e3h,0beh,041h,0e3h,0beh,041h,0e3h			; tile 2Ah
	defb 0beh,041h,0e3h,0beh,041h,0e3h,0beh,041h
	defb 0e3h,0beh,041h,0e3h,0beh,07dh,0ffh,0beh
	defb 005h,08eh,0f8h,005h,08eh,0f8h,005h,08eh			; tile 2Bh
	defb 0f8h,005h,08eh,0f8h,005h,08eh,0f8h,005h
	defb 08eh,0f8h,005h,08eh,0f8h,0f5h,0feh,0f8h
	defb 050h,038h,00fh,050h,038h,00fh,050h,038h			; tile 2Ch
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,05fh,03fh,00fh
	defb 042h,0fch,080h,05ch,0e0h,080h,042h,0fch			; tile 2Dh
	defb 080h,07ah,0fch,080h,01ah,0fch,0f0h,00ah
	defb 01ch,0f0h,00ah,01ch,0f0h,0eah,0fch,0f0h
	defb 00ah,007h,001h,00ah,007h,001h,00ah,007h			; tile 2Eh
	defb 001h,00ah,007h,001h,00ah,007h,001h,00ah
	defb 007h,001h,00ah,007h,001h,00bh,007h,001h
	defb 00ah,01ch,0f0h,00ah,01ch,0f0h,00ah,01ch			; tile 2Fh
	defb 0f0h,00ah,01ch,0f0h,00ah,01ch,0f0h,00ah
	defb 01ch,0f0h,00ah,01ch,0f0h,0eah,0fch,0f0h
	defb 0a0h,071h,01fh,0a0h,071h,01fh,0a0h,071h			; tile 30h
	defb 01fh,0a0h,071h,01fh,0a0h,070h,01fh,0a0h
	defb 070h,01fh,0b0h,078h,01fh,09fh,07fh,00fh
	defb 082h,0c7h,07ch,082h,0c7h,07ch,082h,0c7h			; tile 31h
	defb 07ch,002h,0c7h,0fch,002h,007h,0fch,002h
	defb 007h,0fch,022h,027h,0fch,0fah,0ffh,0dch
	defb 08ah,007h,001h,08ah,007h,001h,08ah,007h			; tile 32h
	defb 001h,08ah,007h,001h,08ah,007h,001h,08ah
	defb 007h,001h,08ah,007h,001h,08bh,007h,001h
	defb 008h,01fh,0f0h,00bh,01ch,0f0h,008h,01fh			; tile 33h
	defb 0f0h,00fh,01fh,0f0h,003h,01fh,0feh,001h
	defb 003h,0feh,001h,003h,0feh,0fdh,0ffh,0feh
	defb 040h,0e0h,03fh,080h,0c0h,07fh,080h,0c7h			; tile 34h
	defb 07fh,083h,0c7h,07ch,083h,0c7h,07ch,083h
	defb 0c7h,07ch,083h,0c7h,07ch,0fbh,0ffh,07ch
	defb 00ah,01ch,0f0h,005h,00eh,0f8h,005h,08eh			; tile 35h
	defb 0f8h,005h,08eh,0f8h,005h,08eh,0f8h,005h
	defb 08eh,0f8h,005h,08eh,0f8h,0f5h,0feh,0f8h
	defb 050h,038h,00fh,050h,038h,00fh,050h,038h			; tile 36h
	defb 00fh,050h,038h,00fh,050h,038h,00fh,050h
	defb 038h,00fh,050h,038h,00fh,05fh,03fh,00fh
	defb 002h,0c7h,0fch,002h,0c7h,0fch,002h,0c7h			; tile 37h
	defb 0fch,002h,0c7h,0fch,003h,0c7h,0fch,001h
	defb 0c7h,0feh,001h,0c3h,0feh,0fdh,0ffh,0feh
	defb 005h,003h,000h,005h,003h,000h,00ah,007h			; tile 38h
	defb 001h,00ah,007h,001h,00ah,007h,001h,00ah
	defb 007h,001h,00ah,007h,001h,00bh,007h,001h
	defb 002h,087h,0fch,004h,08fh,0f8h,004h,00fh			; tile 39h
	defb 0f8h,00fh,01fh,0f0h,000h,01fh,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh
	defb 080h,000h,000h,0f0h,000h,000h,010h,0e0h			; tile 3Ah
	defb 000h,0d0h,0e0h,000h,050h,0e0h,080h,050h
	defb 0e0h,080h,050h,0e0h,080h,050h,0e0h,080h
	defb 014h,00eh,003h,028h,01ch,007h,028h,01ch			; tile 3Bh
	defb 007h,028h,01ch,007h,028h,01ch,007h,028h
	defb 01ch,007h,028h,01ch,007h,02fh,01fh,007h
	defb 000h,001h,0ffh,000h,000h,0ffh,000h,078h			; tile 3Ch
	defb 0ffh,030h,078h,0cfh,030h,078h,0cfh,030h
	defb 078h,0cfh,030h,078h,0cfh,0bfh,0ffh,0cfh
	defb 0a5h,0c3h,000h,055h,0e3h,080h,055h,0e3h			; tile 3Dh
	defb 080h,055h,0e3h,080h,055h,0e3h,080h,055h
	defb 0e3h,080h,055h,0e3h,080h,055h,0e3h,080h
	defb 005h,08eh,0f8h,005h,08eh,0f8h,004h,08fh			; tile 3Eh
	defb 0f8h,007h,08fh,0f8h,000h,08fh,0ffh,000h
	defb 081h,0ffh,000h,081h,0ffh,0feh,0ffh,0ffh
; B2C8h. 45 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_title_81:
	defb 05fh,03fh,000h,040h,03fh,000h,00ch,003h			; tile 00h
	defb 000h,011h,00fh,000h,025h,01fh,003h,04fh
	defb 03fh,006h,05eh,03eh,009h,0a4h,07ch,01bh
	defb 0beh,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 01h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,000h,000h,0ffh,000h,000h,0ffh
	defb 0fdh,0feh,000h,001h,0feh,000h,018h,0e0h			; tile 02h
	defb 000h,0c5h,0f8h,000h,0d2h,0fdh,0e0h,0f8h
	defb 0ffh,030h,03dh,03fh,0c8h,012h,01fh,0edh
	defb 05fh,03fh,000h,040h,03fh,000h,0c0h,03fh			; tile 03h
	defb 000h,01fh,0ffh,000h,05fh,0ffh,03fh,0ffh
	defb 0ffh,060h,0e0h,0e0h,09fh,040h,0c0h,0bfh
	defb 0fah,0fch,000h,002h,0fch,000h,001h,0feh			; tile 04h
	defb 000h,0fch,0ffh,000h,0fdh,0ffh,0feh,0ffh
	defb 0ffh,003h,003h,003h,0fch,001h,001h,0feh
	defb 00bh,007h,000h,008h,007h,000h,080h,07fh			; tile 05h
	defb 000h,03fh,0ffh,000h,03fh,0ffh,01fh,0afh
	defb 0ffh,010h,0e8h,0f0h,09fh,028h,0f0h,0dfh
	defb 0fah,0fch,000h,002h,0fch,000h,002h,0fch			; tile 06h
	defb 000h,0fah,0fch,000h,0fah,0fch,0f0h,0eah
	defb 0fch,010h,02ah,01ch,0f0h,02ah,01ch,0f0h
	defb 02fh,01fh,000h,020h,01fh,000h,080h,07fh			; tile 07h
	defb 000h,0bfh,07fh,000h,0bfh,07fh,01fh,0afh
	defb 07fh,010h,0a8h,070h,01fh,0a8h,070h,01fh
	defb 0cfh,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 08h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,0f7h,0ebh
	defb 0ffh,014h,02ah,01ch,0f7h,02ah,01ch,0f7h
	defb 0d5h,0e3h,000h,014h,0e3h,000h,000h,0ffh			; tile 09h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,000h,000h,0ffh,000h,000h,0ffh
	defb 0ffh,0ffh,000h,000h,0ffh,000h,006h,0f8h			; tile 0Ah
	defb 000h,0f1h,0feh,000h,0f4h,0ffh,0f8h,0feh
	defb 0ffh,00ch,00fh,00fh,0f2h,004h,007h,0fbh
	defb 000h,000h,000h,000h,000h,000h,00ch,003h			; tile 0Bh
	defb 000h,011h,00fh,000h,025h,01fh,003h,04fh
	defb 03fh,006h,05eh,03eh,009h,084h,07ch,01bh
	defb 0a8h,070h,01fh,0a8h,070h,01fh,0a8h,070h			; tile 0Ch
	defb 01fh,0a8h,070h,01fh,0a8h,070h,01fh,0a8h
	defb 070h,01fh,0a8h,070h,01fh,0a8h,070h,01fh
	defb 000h,000h,0ffh,000h,000h,0ffh,01ch,000h			; tile 0Dh
	defb 0ffh,02ah,01ch,0ffh,03eh,014h,0f7h,02ah
	defb 014h,0f7h,02ah,014h,0f7h,02ah,014h,0f7h
	defb 00ah,007h,0fdh,00ah,007h,0fdh,00ah,007h			; tile 0Eh
	defb 0fdh,00ah,007h,0fdh,00ah,007h,0fdh,00ah
	defb 007h,0fdh,00ah,007h,0fdh,00ah,007h,0fdh
	defb 080h,000h,0ffh,080h,000h,0ffh,081h,000h			; tile 0Fh
	defb 0ffh,082h,001h,0ffh,083h,001h,0ffh,082h
	defb 001h,0ffh,082h,001h,0ffh,082h,001h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,0c0h,000h			; tile 10h
	defb 0ffh,0a0h,0c0h,0ffh,0e0h,040h,07fh,0a0h
	defb 040h,07fh,0a0h,040h,07fh,0a0h,040h,07fh
	defb 0a8h,070h,0dfh,0a8h,070h,0dfh,0a8h,070h			; tile 11h
	defb 0dfh,0a8h,070h,0dfh,0a8h,070h,0dfh,0a8h
	defb 070h,0dfh,0a8h,070h,0dfh,0a8h,070h,0dfh
	defb 02ah,01ch,0f0h,02ah,01ch,0f0h,02ah,01ch			; tile 12h
	defb 0f0h,02ah,01ch,0f0h,02ah,01ch,0f0h,02ah
	defb 01ch,0f0h,02ah,01ch,0f0h,02ah,01ch,0f0h
	defb 02ah,01ch,0f7h,02ah,01ch,0f7h,02ah,01ch			; tile 13h
	defb 0f7h,02ah,01ch,0f7h,02ah,01ch,0f7h,02ah
	defb 01ch,0f7h,02ah,01ch,0f7h,02ah,01ch,0f7h
	defb 000h,000h,0ffh,000h,000h,0ffh,00fh,000h			; tile 14h
	defb 0ffh,00bh,006h,0ffh,00fh,005h,0fdh,00ah
	defb 005h,0fdh,00ah,005h,0fdh,00ah,005h,0fdh
	defb 02ah,014h,0f7h,02ah,014h,0f7h,02ah,014h			; tile 15h
	defb 0f7h,02ah,014h,0f7h,02bh,014h,0f7h,034h
	defb 00fh,0fbh,017h,00fh,0f8h,00ah,007h,0fch
	defb 00ah,007h,0fdh,00ah,007h,0fdh,00ah,007h			; tile 16h
	defb 0fdh,00ah,007h,0fdh,0fah,007h,0fdh,002h
	defb 0ffh,0fdh,0feh,0ffh,001h,002h,0ffh,001h
	defb 0d4h,038h,00fh,0d4h,038h,00fh,0eah,01ch			; tile 17h
	defb 007h,075h,00eh,003h,03ah,007h,001h,01dh
	defb 003h,000h,0feh,001h,000h,0ffh,000h,000h
	defb 005h,003h,0feh,002h,001h,0ffh,001h,000h			; tile 18h
	defb 0ffh,000h,000h,0ffh,080h,000h,0ffh,040h
	defb 080h,0ffh,0a0h,0c0h,07fh,050h,0e0h,03fh
	defb 03ah,0c7h,001h,09ah,0e7h,001h,04ah,0f7h			; tile 19h
	defb 081h,0a2h,07fh,0c1h,052h,03fh,0e1h,02ah
	defb 01fh,0f1h,016h,00fh,0f9h,016h,00fh,0f9h
	defb 080h,07fh,000h,0bfh,07fh,000h,0afh,07fh			; tile 1Ah
	defb 01fh,0afh,07fh,010h,0a8h,070h,01fh,0a8h
	defb 070h,01fh,0a8h,070h,01fh,0a8h,070h,01fh
	defb 028h,0f0h,01fh,0f4h,0f8h,00fh,0eah,0f4h			; tile 1Bh
	defb 0f7h,0eah,0f4h,017h,02ah,014h,0f7h,02ah
	defb 014h,0f7h,02ah,014h,0f7h,02ah,014h,0f7h
	defb 02ah,014h,0f7h,02ah,014h,0f7h,02ah,014h			; tile 1Ch
	defb 0f7h,02ah,014h,0f7h,02ah,014h,0f7h,03eh
	defb 014h,0f7h,02ah,01ch,0ffh,01ch,000h,0ffh
	defb 082h,001h,0ffh,082h,001h,0ffh,082h,001h			; tile 1Dh
	defb 0ffh,082h,001h,0ffh,082h,001h,0ffh,083h
	defb 001h,0ffh,082h,001h,0ffh,081h,000h,0ffh
	defb 0a0h,040h,07fh,0a0h,040h,07fh,0a0h,040h			; tile 1Eh
	defb 07fh,0a0h,040h,07fh,0a0h,040h,07fh,0e0h
	defb 040h,07fh,0a0h,0c0h,0ffh,0c0h,000h,0ffh
	defb 02ah,01ch,0f0h,02ah,01ch,0f0h,02bh,01ch			; tile 1Fh
	defb 0f0h,02bh,01ch,0f0h,028h,01fh,0f0h,02fh
	defb 01fh,0f0h,02fh,01fh,0ffh,03fh,000h,0ffh
	defb 0a8h,070h,01fh,0a8h,070h,01fh,0a8h,070h			; tile 20h
	defb 01fh,0a8h,070h,01fh,028h,0f0h,01fh,0e8h
	defb 0f0h,01fh,0a8h,0f0h,0dfh,0a8h,070h,0dfh
	defb 00ah,005h,0fdh,00ah,005h,0fdh,00ah,005h			; tile 21h
	defb 0fdh,00ah,005h,0fdh,00ah,005h,0fdh,00fh
	defb 005h,0fdh,00bh,006h,0ffh,00fh,000h,0ffh
	defb 0a8h,070h,01fh,0a8h,070h,01fh,0a4h,078h			; tile 22h
	defb 01fh,0deh,038h,00fh,04fh,03eh,007h,065h
	defb 01fh,003h,031h,00fh,000h,01ch,003h,000h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 23h
	defb 0ffh,000h,000h,0ffh,0ffh,000h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 00ah,007h,0fdh,00ah,007h,0fdh,012h,00fh			; tile 24h
	defb 0fdh,03dh,00fh,0f8h,0f8h,03fh,0f0h,0d2h
	defb 0fdh,0e0h,0c5h,0f8h,000h,018h,0e0h,000h
	defb 080h,000h,0ffh,080h,000h,0ffh,040h,080h			; tile 25h
	defb 0ffh,0e0h,080h,0ffh,0ffh,0e0h,07fh,05fh
	defb 0ffh,03fh,01fh,0ffh,000h,0c0h,03fh,000h
	defb 000h,000h,0ffh,000h,000h,0ffh,001h,000h			; tile 26h
	defb 0ffh,003h,000h,0ffh,0ffh,003h,0ffh,0fdh
	defb 0ffh,0feh,0fch,0ffh,000h,001h,0feh,000h
	defb 0a8h,070h,0dfh,0a8h,070h,0dfh,028h,0f0h			; tile 27h
	defb 0dfh,0e8h,0f0h,09fh,0afh,0f0h,01fh,02fh
	defb 0ffh,01fh,0bfh,07fh,000h,080h,07fh,000h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 28h
	defb 0ffh,000h,000h,0ffh,0ffh,000h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 0a8h,070h,0dfh,0a8h,070h,0dfh,0a8h,070h			; tile 29h
	defb 0dfh,0a8h,070h,0dfh,0afh,070h,0dfh,0afh
	defb 0ffh,0dfh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 02ah,01ch,0f7h,02ah,01ch,0f7h,02ah,01ch			; tile 2Ah
	defb 0f7h,02ah,01ch,0f7h,0ebh,01ch,0f7h,0ebh
	defb 0ffh,0f7h,0ffh,0ffh,000h,000h,0ffh,000h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 2Bh
	defb 0ffh,000h,000h,0ffh,0ffh,000h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 002h,001h,0ffh,006h,003h,0fdh,004h,003h			; tile 2Ch
	defb 0ffh,01fh,007h,0fah,0feh,01fh,0ech,0f4h
	defb 0ffh,0f8h,0f1h,0feh,000h,007h,0f8h,000h
; B700h. 32 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_title_b0:
	defb 00fh,03fh,0c0h,060h,01fh,000h,000h,0ffh			; tile 00h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,000h,000h,0ffh,000h,000h,0ffh
	defb 0feh,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 01h
	defb 000h,0c3h,0ffh,000h,0d2h,0ffh,0e1h,0fah
	defb 0ffh,031h,03eh,03fh,0c9h,012h,01fh,0edh
	defb 08bh,007h,000h,088h,007h,000h,000h,0ffh			; tile 02h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,081h,000h,0ffh,081h,000h,0ffh
	defb 0ffh,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 03h
	defb 000h,0cfh,0ffh,000h,04bh,0ffh,087h,04bh
	defb 0ffh,084h,04ah,0fch,087h,04ah,0fch,087h
	defb 042h,081h,000h,042h,081h,000h,000h,0ffh			; tile 04h
	defb 000h,0fch,0ffh,000h,0f4h,0ffh,0f8h,0f4h
	defb 0ffh,008h,014h,00fh,0f8h,014h,00fh,0f8h
	defb 0ffh,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 05h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,07fh,0bfh
	defb 0ffh,040h,0a0h,0c0h,07fh,0a0h,0c0h,07fh
	defb 0fdh,0feh,000h,001h,0feh,000h,000h,0ffh			; tile 06h
	defb 000h,0ffh,0ffh,000h,0fdh,0ffh,0feh,0fdh
	defb 0ffh,002h,005h,003h,0feh,005h,003h,0feh
	defb 05fh,03fh,000h,040h,03fh,000h,060h,09fh			; tile 07h
	defb 000h,06fh,09fh,000h,06fh,09fh,007h,06bh
	defb 09fh,004h,06ah,09ch,007h,06ah,09ch,007h
	defb 0ffh,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 08h
	defb 000h,0ffh,0ffh,000h,0fbh,0ffh,0fch,0fbh
	defb 0ffh,004h,00bh,007h,0fch,00bh,007h,0fch
	defb 040h,080h,000h,040h,080h,000h,000h,0ffh			; tile 09h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,07fh
	defb 0ffh,080h,041h,080h,0ffh,041h,080h,0ffh
	defb 00bh,007h,000h,008h,007h,000h,000h,0ffh			; tile 0Ah
	defb 000h,0ffh,0ffh,000h,07fh,0ffh,0bfh,05fh
	defb 0ffh,0a0h,050h,0e0h,0bfh,050h,0e0h,0bfh
	defb 0ffh,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 0Bh
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,001h,000h,0ffh,001h,000h,0ffh
	defb 0d0h,0e0h,000h,010h,0e0h,000h,018h,0e0h			; tile 0Ch
	defb 000h,0d8h,0e0h,000h,058h,0e0h,080h,058h
	defb 0e0h,080h,058h,0e0h,080h,058h,0e0h,080h
	defb 04ah,0fch,087h,0aah,07ch,0c7h,0aah,07ch			; tile 0Dh
	defb 0c7h,0aah,07ch,0c7h,0aah,07ch,0c7h,05ah
	defb 03ch,0e7h,05ah,03ch,0e7h,05ah,03ch,0e7h
	defb 014h,00fh,0f8h,014h,00fh,0f8h,014h,00fh			; tile 0Eh
	defb 0f8h,014h,00fh,0f8h,014h,00fh,0f8h,014h
	defb 00fh,0f8h,014h,00fh,0f8h,015h,00fh,0f8h
	defb 0a0h,0c0h,07fh,0a0h,0c0h,07fh,0a0h,0c0h			; tile 0Fh
	defb 07fh,0a1h,0c0h,07fh,0a0h,0c1h,07fh,0a0h
	defb 0c1h,07fh,0a0h,0c1h,07fh,040h,081h,0ffh
	defb 005h,003h,0feh,005h,003h,0feh,005h,003h			; tile 10h
	defb 0feh,005h,003h,0feh,005h,003h,0feh,002h
	defb 001h,0ffh,082h,001h,0ffh,082h,001h,0ffh
	defb 06ah,09ch,007h,06ah,09ch,007h,06ah,09ch			; tile 11h
	defb 007h,06ah,09ch,007h,06ah,09ch,007h,0aah
	defb 0dch,007h,0aah,0dch,007h,0aah,0dch,007h
	defb 00bh,007h,0fch,00ah,007h,0fdh,00ah,007h			; tile 12h
	defb 0fdh,00ah,007h,0fdh,009h,006h,0ffh,009h
	defb 006h,0ffh,009h,006h,0ffh,00ah,004h,0ffh
	defb 042h,081h,0ffh,082h,001h,0ffh,082h,001h			; tile 13h
	defb 0ffh,085h,003h,0feh,005h,003h,0feh,005h
	defb 003h,0feh,00ah,007h,0fch,00ah,007h,0fch
	defb 0d0h,0e0h,03fh,0d0h,0e0h,03fh,0d0h,0e0h			; tile 14h
	defb 03fh,050h,0e0h,03fh,050h,0e0h,03fh,050h
	defb 0e0h,03fh,050h,0e0h,03fh,050h,0e0h,03fh
	defb 001h,000h,0ffh,001h,000h,0ffh,07fh,000h			; tile 15h
	defb 0ffh,040h,03fh,0ffh,05fh,03fh,0e0h,050h
	defb 03fh,0e0h,057h,038h,0e0h,056h,038h,0e0h
	defb 058h,0e0h,080h,058h,0e0h,080h,058h,0e0h			; tile 16h
	defb 080h,058h,0e0h,080h,0d8h,0e0h,000h,038h
	defb 0c0h,000h,0f8h,000h,000h,000h,000h,000h
	defb 05ah,03ch,0e7h,02ah,01ch,0f7h,02ah,01ch			; tile 17h
	defb 0f7h,02ah,01ch,0f7h,02ah,01ch,0f7h,012h
	defb 00ch,0ffh,012h,00ch,0ffh,012h,00ch,0ffh
	defb 015h,00fh,0f8h,015h,00fh,0f8h,015h,00fh			; tile 18h
	defb 0f8h,015h,00fh,0f8h,015h,00fh,0f8h,015h
	defb 00fh,0f8h,015h,00fh,0f8h,015h,00fh,0f8h
	defb 0aah,0dch,007h,0aah,0dch,007h,0aah,0dch			; tile 19h
	defb 007h,0aah,0dch,007h,0aah,0dch,007h,05ah
	defb 0ech,087h,05ah,0ech,087h,05ah,0ech,087h
	defb 00ah,007h,0fch,015h,00eh,0f8h,015h,00eh			; tile 1Ah
	defb 0f8h,015h,00eh,0f8h,02ah,01ch,0f0h,02ah
	defb 01ch,0f0h,02ah,01ch,0f0h,054h,038h,0e0h
	defb 050h,0e0h,03fh,050h,0e0h,03fh,050h,0e0h			; tile 1Bh
	defb 03fh,050h,0e0h,03fh,050h,0e0h,03fh,050h
	defb 0e0h,03fh,050h,0e0h,03fh,050h,0e0h,03fh
	defb 056h,038h,0e0h,056h,038h,0e0h,056h,038h			; tile 1Ch
	defb 0e0h,056h,038h,0e0h,056h,038h,0e0h,056h
	defb 038h,0e0h,057h,038h,0e0h,050h,03fh,0e0h
	defb 015h,00fh,0f8h,016h,00fh,0f9h,016h,00fh			; tile 1Dh
	defb 0f9h,016h,00fh,0f9h,016h,00fh,0f9h,016h
	defb 00fh,0f9h,016h,00fh,0f9h,016h,00fh,0f9h
	defb 05ah,0ech,087h,05ah,0ech,087h,05ah,0ech			; tile 1Eh
	defb 087h,05ah,0ech,087h,05ah,0ech,087h,0aah
	defb 07ch,0c7h,0aah,07ch,0c7h,0aah,07ch,0c7h
	defb 054h,038h,0e0h,054h,038h,0e0h,054h,038h			; tile 1Fh
	defb 0e0h,054h,038h,0e0h,054h,038h,0e0h,02ah
	defb 01ch,0f0h,02ah,01ch,0f0h,02ah,01ch,0f0h
; BA00h. 35 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_title_d0:
	defb 05fh,03fh,0e0h,05fh,03fh,0ffh,07fh,000h			; tile 00h
	defb 0ffh,001h,000h,0ffh,001h,000h,0ffh,001h
	defb 000h,0ffh,001h,000h,0ffh,07fh,000h,0ffh
	defb 0d8h,0e0h,000h,058h,0e0h,080h,058h,0e0h			; tile 01h
	defb 080h,058h,0e0h,080h,058h,0e0h,080h,058h
	defb 0e0h,080h,058h,0e0h,080h,058h,0e0h,080h
	defb 085h,002h,0ffh,085h,003h,0feh,084h,003h			; tile 02h
	defb 0ffh,084h,003h,0ffh,084h,003h,0ffh,084h
	defb 003h,0ffh,085h,003h,0feh,085h,003h,0feh
	defb 012h,00ch,0ffh,00ah,004h,0ffh,00ah,004h			; tile 03h
	defb 0ffh,00ah,004h,0ffh,00ah,004h,0ffh,006h
	defb 004h,0fbh,006h,000h,0ffh,006h,000h,0ffh
	defb 006h,000h,0ffh,082h,000h,0ffh,082h,000h			; tile 04h
	defb 0ffh,082h,000h,0ffh,082h,000h,0ffh,0c0h
	defb 080h,07fh,040h,080h,0ffh,040h,080h,0ffh
	defb 016h,00fh,0f9h,016h,00fh,0f9h,016h,00fh			; tile 05h
	defb 0f9h,015h,00eh,0fbh,015h,00eh,0fbh,015h
	defb 00eh,0fbh,015h,00eh,0fbh,015h,00eh,0fbh
	defb 085h,002h,0ffh,085h,002h,0ffh,087h,003h			; tile 06h
	defb 0ffh,007h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 020h,040h,0ffh,020h,040h,0ffh,0a0h,0c0h			; tile 07h
	defb 0ffh,0e0h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 0aah,07ch,0c7h,0aah,07ch,0c7h,0aah,07ch			; tile 08h
	defb 0c7h,0aah,07ch,0c7h,0aah,07ch,0c7h,052h
	defb 03ch,0e7h,052h,03ch,0e7h,052h,03ch,0e7h
	defb 02ah,01ch,0f0h,015h,00eh,0f8h,015h,00eh			; tile 09h
	defb 0f8h,015h,00eh,0f8h,015h,00eh,0f8h,00ah
	defb 007h,0fch,00ah,007h,0fch,00ah,007h,0fch
	defb 040h,03fh,0ffh,05fh,03fh,0e0h,050h,03fh			; tile 0Ah
	defb 0e0h,057h,038h,0e0h,056h,038h,0e0h,056h
	defb 038h,0e0h,056h,038h,0e0h,056h,038h,0e0h
	defb 058h,0e0h,080h,0d8h,0e0h,000h,018h,0e0h			; tile 0Bh
	defb 000h,0f8h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 085h,003h,0feh,085h,003h,0feh,085h,003h			; tile 0Ch
	defb 0feh,085h,003h,0feh,085h,003h,0feh,085h
	defb 003h,0feh,085h,003h,0feh,085h,003h,0feh
	defb 040h,080h,0ffh,060h,0c0h,0bfh,0a0h,0c0h			; tile 0Dh
	defb 07fh,0a0h,0c0h,07fh,0a0h,0c0h,07fh,0b0h
	defb 0e0h,05fh,050h,0e0h,03fh,050h,0e0h,03fh
	defb 015h,00eh,0fbh,015h,00eh,0fbh,015h,00eh			; tile 0Eh
	defb 0fbh,015h,00eh,0fbh,015h,00eh,0fbh,012h
	defb 00ch,0ffh,012h,00ch,0ffh,012h,00ch,0ffh
	defb 00fh,000h,0ffh,008h,007h,0ffh,00bh,007h			; tile 0Fh
	defb 0fch,00ah,007h,0fch,00ah,007h,0fch,00ah
	defb 007h,0fch,00ah,007h,0fch,015h,00eh,0f8h
	defb 0f0h,000h,0ffh,010h,0e0h,0ffh,0d0h,0e0h			; tile 10h
	defb 03fh,050h,0e0h,03fh,0d0h,060h,03fh,0d0h
	defb 060h,03fh,0d0h,060h,03fh,0a8h,070h,01fh
	defb 052h,03ch,0e7h,052h,03ch,0e7h,052h,03ch			; tile 11h
	defb 0e7h,052h,03ch,0e7h,052h,03ch,0e7h,02ah
	defb 01ch,0f7h,02ah,01ch,0f7h,02ah,01ch,0f7h
	defb 00ah,007h,0fch,005h,003h,0feh,005h,003h			; tile 12h
	defb 0feh,005h,003h,0feh,005h,003h,0feh,082h
	defb 001h,0ffh,082h,001h,0ffh,082h,001h,0ffh
	defb 050h,0e0h,03fh,050h,0e0h,03fh,050h,0e0h			; tile 13h
	defb 03fh,050h,0e0h,03fh,050h,0e0h,03fh,0d0h
	defb 0e0h,03fh,0d0h,0e0h,03fh,0d0h,0e0h,03fh
	defb 056h,038h,0e0h,056h,038h,0e0h,056h,038h			; tile 14h
	defb 0e0h,057h,038h,0e0h,050h,03fh,0e0h,05fh
	defb 03fh,0e0h,05fh,03fh,0ffh,07fh,000h,0ffh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 15h
	defb 000h,0ffh,000h,000h,000h,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,0bfh,040h,0e0h,0bfh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 16h
	defb 000h,0dfh,000h,000h,070h,08fh,000h,0aeh
	defb 0dfh,000h,0deh,0ffh,08ch,022h,077h,0dch
	defb 00ah,007h,0fdh,00ah,007h,0fdh,012h,00fh			; tile 17h
	defb 0fdh,03eh,00fh,0f9h,0fah,03fh,0f1h,0d2h
	defb 0ffh,0e1h,0cbh,0f7h,000h,018h,0e7h,000h
	defb 085h,003h,0feh,085h,003h,0feh,085h,003h			; tile 18h
	defb 0feh,085h,003h,0feh,0fdh,003h,0feh,0fdh
	defb 0ffh,0feh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 050h,0e0h,03fh,058h,0f0h,02fh,028h,0f0h			; tile 19h
	defb 01fh,028h,0f0h,01fh,02fh,0f0h,01fh,02fh
	defb 0ffh,01fh,03fh,0ffh,000h,000h,0ffh,000h
	defb 012h,00ch,0ffh,012h,00ch,0ffh,012h,00ch			; tile 1Ah
	defb 0ffh,012h,00ch,0ffh,0f3h,00ch,0ffh,0f3h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 015h,00eh,0f8h,015h,00eh,0f8h,015h,00eh			; tile 1Bh
	defb 0f8h,015h,00eh,0f8h,0f5h,00eh,0f8h,0f5h
	defb 0feh,0f8h,0fdh,0feh,000h,001h,0feh,000h
	defb 0a8h,070h,01fh,0a8h,070h,01fh,0a8h,070h			; tile 1Ch
	defb 01fh,0a8h,070h,01fh,0afh,070h,01fh,0afh
	defb 07fh,01fh,0bfh,07fh,000h,080h,07fh,000h
	defb 00ah,007h,0fdh,00ah,007h,0fdh,00bh,007h			; tile 1Dh
	defb 0fch,00bh,007h,0fch,0fbh,007h,0fch,0fbh
	defb 0ffh,0fch,0ffh,0ffh,000h,000h,0ffh,000h
	defb 082h,001h,0ffh,041h,080h,0ffh,041h,080h			; tile 1Eh
	defb 0ffh,041h,080h,0ffh,07fh,080h,0ffh,07fh
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 0d0h,0e0h,03fh,050h,0e0h,0bfh,050h,0e0h			; tile 1Fh
	defb 0bfh,050h,0e0h,0bfh,05fh,0e0h,0bfh,05fh
	defb 0ffh,0bfh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 001h,000h,0ffh,001h,000h,0ffh,001h,000h			; tile 20h
	defb 0ffh,001h,000h,0ffh,0ffh,000h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 040h,0fbh,0bfh,070h,0fbh,08fh,050h,0fbh			; tile 21h
	defb 08fh,050h,0fbh,08fh,050h,0fbh,08fh,05dh
	defb 0ffh,08fh,0dfh,0ffh,000h,000h,0ffh,000h
	defb 002h,027h,0fch,002h,057h,0fch,002h,057h			; tile 22h
	defb 0fch,002h,077h,0fch,022h,077h,0dch,0bah
	defb 0ffh,0dch,0deh,0ffh,000h,000h,0ffh,000h
; BD48h. Cell codes of the 0Ah by 1Bh title grid. blit_rows draws it.
title_cells:
	defb 040h,041h,042h,043h,044h,045h,046h,047h,048h,010h,049h,000h,000h,04ah,04bh,04ch,04dh,016h,04eh,04fh,050h,051h,002h,052h,053h,054h,000h
	defb 055h,056h,057h,058h,059h,05ah,05bh,05ch,030h,011h,05dh,000h,000h,05eh,05fh,060h,061h,017h,062h,063h,064h,065h,001h,066h,067h,068h,000h
	defb 069h,06ah,06bh,06ch,06dh,06eh,06fh,07bh,07ch,07dh,07eh,012h,000h,070h,071h,072h,073h,018h,074h,075h,076h,077h,019h,078h,079h,07ah,000h
	defb 081h,082h,083h,084h,085h,086h,087h,088h,089h,08ah,08bh,013h,08ch,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,0bah,0bbh,0bch,000h
	defb 08dh,08eh,08fh,090h,091h,092h,093h,08dh,094h,095h,02bh,014h,08dh,08eh,08fh,028h,0bdh,0beh,0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,000h
	defb 08dh,096h,097h,02ch,02dh,092h,093h,08dh,094h,02eh,02ch,014h,08dh,096h,097h,029h,0c7h,0c8h,020h,021h,0c9h,022h,0cah,0cbh,0cch,01ah,000h
	defb 098h,099h,09ah,02ch,02dh,092h,093h,08dh,094h,02eh,02ch,014h,098h,099h,09ah,023h,0d3h,0cdh,024h,025h,0ceh,02ah,0cfh,0cbh,0d0h,0d1h,000h
	defb 09bh,09ch,08fh,02ch,02dh,092h,093h,08dh,094h,02eh,02ch,014h,09bh,09ch,08fh,0d2h,0d4h,0d5h,0d6h,0d7h,0d8h,026h,0d9h,0cbh,0dah,0dbh,000h
	defb 08dh,09dh,08fh,09eh,09fh,092h,0a0h,0a1h,094h,0a2h,02fh,014h,08dh,09dh,08fh,0dch,0ddh,0deh,0dfh,0e0h,0e1h,027h,0e2h,0e3h,0e4h,0e5h,0e6h
	defb 0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,0a9h,0aah,0abh,0ach,0adh,015h,0a3h,0a4h,0e7h,0e8h,0e9h,0eah,0ebh,0ech,0abh,0edh,0eeh,0efh,0f0h,0f1h,0f2h
; BE56h. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_spray_flame:
	defb 000h,000h,0f9h			; page 00h, VRAM F900h
	defb 081h			; copy 1
	defb 000h
	defb 004h,001h			; 4 x 01h
	defb 085h			; copy 5
	defb 000h,001h,001h,000h,001h
	defb 006h,000h			; 6 x 00h
	defb 084h			; copy 4
	defb 080h,0c0h,0c0h,080h
	defb 006h,0c0h			; 6 x C0h
	defb 082h			; copy 2
	defb 080h,0c0h
	defb 004h,080h			; 4 x 80h
	defb 002h,001h			; 2 x 01h
	defb 004h,003h			; 4 x 03h
	defb 004h,001h			; 4 x 01h
	defb 002h,003h			; 2 x 03h
	defb 003h,001h			; 3 x 01h
	defb 085h			; copy 5
	defb 000h,0c0h,0e0h,0c0h,0e0h
	defb 005h,0c0h			; 5 x C0h
	defb 082h			; copy 2
	defb 0e0h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 087h			; copy 7
	defb 0c0h,0e0h,003h,007h,00fh,007h,00fh
	defb 005h,007h			; 5 x 07h
	defb 092h			; copy 18
	defb 003h,007h,003h,003h,00bh,003h,080h,080h
	defb 0c0h,0e0h,0e0h,0c0h,0e0h,0c0h,0c0h,0e0h
	defb 0c0h,0c0h
	defb 004h,0e0h			; 4 x E0h
	defb 082h			; copy 2
	defb 003h,007h
	defb 003h,00fh			; 3 x 0Fh
	defb 086h			; copy 6
	defb 01fh,00fh,00fh,017h,00fh,007h
	defb 003h,00fh			; 3 x 0Fh
	defb 002h,007h			; 2 x 07h
	defb 085h			; copy 5
	defb 080h,0c0h,0c0h,0e0h,0c0h
	defb 006h,0e0h			; 6 x E0h
	defb 002h,0c0h			; 2 x C0h
	defb 083h			; copy 3
	defb 0e0h,0c0h,0c0h
	defb 007h,000h			; 7 x 00h
	defb 083h			; copy 3
	defb 07bh,0ffh,07fh
	defb 00eh,000h			; 14 x 00h
	defb 082h			; copy 2
	defb 0a0h,0feh
	defb 00ch,000h			; 12 x 00h
	defb 081h			; copy 1
	defb 03ch
	defb 003h,0ffh			; 3 x FFh
	defb 081h			; copy 1
	defb 050h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 020h,0feh,0ffh,0ffh,05dh
	defb 009h,000h			; 9 x 00h
	defb 082h			; copy 2
	defb 028h,07fh
	defb 003h,0ffh			; 3 x FFh
	defb 082h			; copy 2
	defb 03fh,01ah
	defb 009h,000h			; 9 x 00h
	defb 082h			; copy 2
	defb 002h,0d0h
	defb 004h,0ffh			; 4 x FFh
	defb 081h			; copy 1
	defb 04fh
	defb 008h,000h			; 8 x 00h
	defb 083h			; copy 3
	defb 004h,03fh,07fh
	defb 003h,0ffh			; 3 x FFh
	defb 082h			; copy 2
	defb 07fh,017h
	defb 008h,000h			; 8 x 00h
	defb 082h			; copy 2
	defb 080h,05ch
	defb 005h,0ffh			; 5 x FFh
	defb 081h			; copy 1
	defb 0e4h
	defb 005h,000h			; 5 x 00h
	defb 000h
; BF0Ah. sprite_copy list for big_boss_flame_load: 4-byte records kind, count, idx_a, idx_b, ended by a kind of 0. sprite_copies_make runs it.
spray_flame_mirrors:
	defb 001h,004h,020h,0e0h	; copy 4 rows, tile 20h to E0h
	defb 002h,004h,030h,0f0h	; reverse 4 rows, tile 30h to F0h
	defb 000h				; end
; BF13h. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_lighter_flame:
	defb 000h,080h,0f8h			; page 00h, VRAM F880h
	defb 00dh,000h			; 13 x 00h
	defb 002h,001h			; 2 x 01h
	defb 00dh,000h			; 13 x 00h
	defb 002h,080h			; 2 x 80h
	defb 082h			; copy 2
	defb 0c0h,080h
	defb 00ch,000h			; 12 x 00h
	defb 002h,001h			; 2 x 01h
	defb 00ch,000h			; 12 x 00h
	defb 081h			; copy 1
	defb 080h
	defb 003h,0c0h			; 3 x C0h
	defb 002h,080h			; 2 x 80h
	defb 000h
; BF2Eh. Bank tail: the end of bank 35h, from inside its row 1 glyph lists (game-notes "Bank tails").
tail_bf2e:
	defb 004h,034h,004h,02eh,002h,032h,0ffh,02ch,004h,026h,004h,030h,006h,02ah,008h,033h
	defb 004h,034h,004h,032h,004h,02ch,004h,034h,004h,026h,004h,030h,006h,030h,006h,02eh
	defb 002h,031h,006h,02ch,0ffh,029h,004h,02ah,004h,030h,006h,032h,008h,033h,004h,034h
	defb 004h,032h,004h,02ch,004h,034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h
	defb 006h,02ch,0ffh,030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h,028h,004h,032h
	defb 004h,030h,006h,033h,004h,032h,004h,035h,004h,02ah,0ffh,028h,004h,02dh,004h,026h
	defb 004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h,034h,008h,029h,004h,02ah
	defb 004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,028h,004h,02dh,004h,026h,004h,034h
	defb 004h,026h,004h,028h,004h,036h,004h,02ah,004h,034h,008h,035h,004h,037h,004h,033h
	defb 004h,033h,004h,032h,004h,034h,004h,036h,0ffh,02ch,004h,026h,004h,030h,006h,02ah
	defb 008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,030h,006h,02ah
	defb 004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h,026h,004h,02fh
	defb 008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh
