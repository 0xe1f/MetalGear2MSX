; Banks 2Ah and 2Bh at 8000h and A000h. page_pair_2a maps them. gfx20_map selects them for pager_index 05h to 07h and 11h.
; Bank 2Bh also holds the stream grey_fox_talk_sprites_load reads and the tile list cast_heli_tiles_load draws.

; 8000h. Tile list: slot 2 of zanzibar_b1; record 1 of zanzibar_2f; record 2 of
; zanzibar_rear; record 7 of prison_b1. 5-byte records (flags and tile count, color-set
; index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_b1_slot_2:
	defb 001h,00ch,001h			; 1 tiles, 1 bitplane, cell 0/1
	defw tiles_zanzibar_b1_101
	defb 043h,00ch,002h			; 3 tiles, 2 bitplanes, cell 0/2
	defw tiles_zanzibar_b1_102
	defb 042h,004h,005h			; 2 tiles, 2 bitplanes, cell 0/5
	defw tiles_zanzibar_b1_105
	defb 042h,008h,007h			; 2 tiles, 2 bitplanes, cell 0/7
	defw tiles_zanzibar_b1_107
	defb 042h,004h,009h			; 2 tiles, 2 bitplanes, cell 0/9
	defw tiles_zanzibar_b1_109
	defb 042h,007h,00bh			; 2 tiles, 2 bitplanes, cell 0/11
	defw tiles_zanzibar_b1_10b
	defb 041h,005h,020h			; 1 tiles, 2 bitplanes, cell 1/0
	defw tiles_zanzibar_b1_120
	defb 042h,004h,021h			; 2 tiles, 2 bitplanes, cell 1/1
	defw tiles_zanzibar_b1_121
	defb 0a3h,00ah,023h			; 35 tiles, 3 bitplanes, cell 1/3
	defw tiles_zanzibar_b1_123
	defb 048h,012h,026h			; 8 tiles, 2 bitplanes, cell 1/6
	defw tiles_zanzibar_b1_126
	defb 082h,00ah,02eh			; 2 tiles, 3 bitplanes, cell 1/14
	defw tiles_zanzibar_b1_12e
	defb 044h,012h,030h			; 4 tiles, 2 bitplanes, cell 1/16
	defw tiles_zanzibar_b1_130
	defb 001h,012h,034h			; 1 tiles, 1 bitplane, cell 1/20
	defw tiles_zanzibar_b1_134
	defb 041h,012h,035h			; 1 tiles, 2 bitplanes, cell 1/21
	defw tiles_zanzibar_b1_135
	defb 041h,007h,036h			; 1 tiles, 2 bitplanes, cell 1/22
	defw tiles_zanzibar_b1_136
	defb 001h,012h,037h			; 1 tiles, 1 bitplane, cell 1/23
	defw tiles_zanzibar_b1_137
	defb 04ah,012h,038h			; 10 tiles, 2 bitplanes, cell 1/24
	defw tiles_zanzibar_b1_138
	defb 042h,012h,050h			; 2 tiles, 2 bitplanes, cell 2/16
	defw tiles_zanzibar_b1_150
	defb 001h,007h,052h			; 1 tiles, 1 bitplane, cell 2/18
	defw tiles_zanzibar_b1_152
	defb 043h,012h,053h			; 3 tiles, 2 bitplanes, cell 2/19
	defw tiles_zanzibar_b1_153
	defb 045h,012h,058h			; 5 tiles, 2 bitplanes, cell 2/24
	defw tiles_zanzibar_b1_158
	defb 042h,00ch,05eh			; 2 tiles, 2 bitplanes, cell 2/30
	defw tiles_zanzibar_b1_15e
	defb 003h,00ch,060h			; 3 tiles, 1 bitplane, cell 3/0
	defw tiles_zanzibar_b1_160
	defb 045h,00ch,063h			; 5 tiles, 2 bitplanes, cell 3/3
	defw tiles_zanzibar_b1_163
	defb 041h,00ah,068h			; 1 tiles, 2 bitplanes, cell 3/8
	defw tiles_zanzibar_b1_168
	defb 082h,00ah,069h			; 2 tiles, 3 bitplanes, cell 3/9
	defw tiles_zanzibar_b1_169
	defb 044h,00ah,070h			; 4 tiles, 2 bitplanes, cell 3/16
	defw tiles_zanzibar_b1_170
	defb 087h,00bh,074h			; 7 tiles, 3 bitplanes, cell 3/20
	defw tiles_zanzibar_b1_174
	defb 042h,00ch,07bh			; 2 tiles, 2 bitplanes, cell 3/27
	defw tiles_zanzibar_b1_17b
	defb 042h,008h,07dh			; 2 tiles, 2 bitplanes, cell 3/29
	defw tiles_zanzibar_b1_17d
	defb 0ffh
; 8097h. An unused tile list. No table names it. Its pointers are tile starts of the lists
; above, but its counts and bitplanes do not fit the tiles there, so it is a leftover.
unrefd_tile_list_2a:
	defb 053h,00ah,030h			; 19 tiles, cell 1/16
	defw tiles_zanzibar_b1_135
	defb 04fh,019h,050h			; 15 tiles, cell 2/16
	defw tiles_zanzibar_b1_136
	defb 003h,000h,060h			; 3 tiles, cell 3/0
	defw tiles_zanzibar_b1_137
	defb 045h,01ah,063h			; 5 tiles, cell 3/3
	defw tiles_zanzibar_b1_138
	defb 041h,01bh,068h			; 1 tiles, cell 3/8
	defw tiles_zanzibar_b1_150
	defb 082h,01bh,069h			; 2 tiles, cell 3/9
	defw tiles_zanzibar_b1_152
	defb 0ffh
; 80B6h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b1_101:
	defb 001h,07fh,07fh,0ffh,001h,07fh,07fh,0ffh			; tile 00h
; 80BEh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_102:
	defb 0feh,0feh,080h,0feh,080h,0feh,000h,000h			; tile 00h
	defb 0feh,0feh,080h,0feh,080h,0feh,000h,000h
	defb 001h,000h,0ffh,080h,0bfh,0c0h,01fh,000h			; tile 01h
	defb 0f1h,0f0h,087h,0f8h,083h,0fch,001h,000h
	defb 07eh,07eh,040h,03eh,060h,01eh,0f0h,000h			; tile 02h
	defb 006h,006h,07ch,002h,07eh,000h,0ffh,000h
; 80EEh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_105:
	defb 000h,000h,0fch,0feh,0fch,082h,08ch,08eh			; tile 00h
	defb 0fch,082h,08ch,08eh,0fch,082h,08ch,08eh
	defb 0fch,082h,08ch,08eh,0fch,082h,08ch,08eh			; tile 01h
	defb 0fch,082h,08ch,08eh,0fch,082h,001h,0ffh
; 810Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_107:
	defb 0fch,0feh,0fch,0feh,080h,082h,0fch,0feh			; tile 00h
	defb 080h,082h,0fch,0feh,080h,082h,0fch,0feh
	defb 080h,082h,0fch,0feh,080h,082h,0fch,0feh			; tile 01h
	defb 080h,082h,0fch,0feh,080h,082h,001h,0ffh
; 812Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_109:
	defb 000h,0ffh,07fh,080h,047h,083h,05fh,082h			; tile 00h
	defb 01fh,040h,017h,000h,04bh,084h,057h,088h
	defb 000h,0feh,0feh,000h,0e2h,0c4h,0fah,044h			; tile 01h
	defb 0fah,004h,0fah,000h,0fah,004h,05ah,004h
; 814Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_10b:
	defb 082h,0ddh,090h,0cfh,092h,08dh,0dbh,0c4h			; tile 00h
	defb 09fh,0c0h,0bfh,0ffh,080h,0ffh,000h,000h
	defb 08ch,0f6h,02ch,0d6h,00ch,0f6h,05ch,0a6h			; tile 01h
	defb 0fch,006h,0dch,0feh,000h,0aeh,000h,000h
; 816Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_120:
	defb 0e0h,07fh,0e0h,07fh,0c0h,07fh,0c0h,07fh			; tile 00h
	defb 0c0h,07fh,0c0h,07fh,0e0h,07fh,0c0h,07fh
; 817Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_121:
	defb 000h,0feh,000h,0feh,002h,0fch,006h,0f8h			; tile 00h
	defb 002h,0fch,000h,0feh,002h,0fch,000h,0feh
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh			; tile 01h
	defb 05ah,0a4h,000h,000h,0ffh,0ffh,0ffh,0ffh
; 819Eh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b1_123:
	defb 0c0h,07fh,03fh,0c0h,07fh,03fh,0c0h,07fh			; tile 00h
	defb 03fh,0c0h,07fh,03fh,0cah,075h,03fh,0ffh
	defb 07fh,07fh,0ffh,000h,000h,0ffh,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,000h,000h,0ffh,0ffh,000h,000h,001h
	defb 001h,0ffh,001h,0ffh,0ffh,001h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h			; tile 02h
	defb 0ffh,001h,001h,0ffh,0ffh,000h,000h,080h
	defb 040h,07fh,0c0h,07fh,03fh,0c0h,07fh,03fh
; 81E6h. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_126:
	defb 056h,000h,056h,000h,056h,000h,056h,000h			; tile 00h
	defb 054h,002h,054h,002h,054h,002h,054h,002h
	defb 050h,004h,050h,004h,050h,005h,050h,004h			; tile 01h
	defb 052h,008h,051h,008h,050h,008h,050h,008h
	defb 040h,010h,040h,010h,040h,010h,040h,010h			; tile 02h
	defb 040h,020h,040h,020h,04fh,02eh,049h,028h
	defb 00fh,040h,000h,040h,006h,04eh,000h,058h			; tile 03h
	defb 006h,0dfh,000h,0fdh,000h,0fbh,0ffh,0ffh
	defb 014h,0ffh,014h,0ffh,014h,0ffh,014h,0ffh			; tile 04h
	defb 014h,07fh,014h,07fh,014h,07fh,014h,07fh
	defb 014h,03fh,014h,03fh,014h,03fh,034h,0ffh			; tile 05h
	defb 044h,01fh,084h,01fh,004h,01fh,004h,01fh
	defb 004h,00fh,004h,00fh,004h,00fh,004h,00fh			; tile 06h
	defb 004h,007h,004h,007h,004h,007h,064h,067h
	defb 000h,003h,060h,063h,000h,003h,060h,063h			; tile 07h
	defb 000h,055h,000h,0dfh,000h,0ffh,0ffh,0ffh
; 8266h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b1_12e:
	defb 000h,0feh,0ffh,03eh,040h,0ffh,05eh,060h			; tile 00h
	defb 0ffh,070h,060h,0ffh,070h,06eh,0efh,07ah
	defb 06ch,0efh,07eh,068h,0ebh,07eh,06bh,0ebh
	defb 000h,0ffh,0feh,07ch,082h,0fdh,078h,086h			; tile 01h
	defb 0fbh,000h,00eh,0ffh,000h,0f6h,0efh,040h
	defb 0b6h,0ffh,000h,0d6h,0bfh,080h,0d6h,0ffh
; 8296h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_130:
	defb 001h,0ffh,001h,033h,001h,003h,0ddh,003h			; tile 00h
	defb 070h,072h,000h,002h,071h,072h,001h,002h
	defb 070h,074h,000h,004h,006h,004h,042h,0fch			; tile 01h
	defb 002h,068h,0b2h,048h,006h,048h,006h,058h
	defb 006h,010h,006h,010h,006h,010h,006h,030h			; tile 02h
	defb 006h,020h,006h,020h,006h,020h,016h,060h
	defb 016h,040h,016h,040h,016h,040h,016h,0c0h			; tile 03h
	defb 016h,080h,016h,080h,056h,080h,0d6h,080h
; 82D6h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b1_134:
	defb 056h,056h,056h,056h,056h,056h,056h,056h			; tile 00h
; 82DEh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_135:
	defb 000h,003h,060h,063h,000h,003h,060h,063h			; tile 00h
	defb 000h,055h,000h,0dfh,000h,0ffh,0ffh,0ffh
; 82EEh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_136:
	defb 07bh,015h,07bh,015h,07bh,015h,07bh,015h			; tile 00h
	defb 05fh,033h,05fh,033h,05fh,033h,05fh,033h
; 82FEh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b1_137:
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 00h
; 8306h. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_138:
	defb 000h,0ffh,000h,033h,001h,003h,0fdh,003h			; tile 00h
	defb 001h,023h,001h,00bh,001h,023h,001h,003h
	defb 080h,000h,080h,000h,000h,000h,000h,0ffh			; tile 01h
	defb 080h,000h,0cbh,010h,090h,030h,080h,010h
	defb 003h,003h,001h,003h,003h,003h,041h,0ffh			; tile 02h
	defb 001h,067h,0bdh,043h,001h,043h,001h,043h
	defb 080h,010h,080h,000h,080h,010h,080h,010h			; tile 03h
	defb 080h,000h,080h,000h,080h,000h,080h,010h
	defb 001h,043h,001h,00bh,001h,003h,011h,013h			; tile 04h
	defb 001h,013h,001h,003h,001h,023h,001h,007h
	defb 000h,0ffh,000h,010h,080h,000h,0ffh,000h			; tile 05h
	defb 080h,000h,080h,000h,080h,020h,080h,000h
	defb 001h,003h,001h,013h,001h,003h,001h,003h			; tile 06h
	defb 001h,003h,001h,023h,001h,003h,001h,003h
	defb 080h,000h,080h,000h,080h,011h,080h,010h			; tile 07h
	defb 080h,019h,080h,03bh,020h,07fh,0ffh,0ffh
	defb 001h,023h,001h,023h,001h,023h,001h,023h			; tile 08h
	defb 001h,033h,001h,077h,021h,0ffh,0ffh,0ffh
	defb 001h,003h,001h,003h,001h,003h,001h,003h			; tile 09h
	defb 001h,003h,001h,067h,001h,0ffh,0ffh,0ffh
; 83A6h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_150:
	defb 000h,0ffh,000h,010h,080h,000h,0ffh,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,020h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh			; tile 01h
	defb 000h,000h,08bh,010h,010h,030h,000h,010h
; 83C6h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b1_152:
	defb 0efh,0ffh,0efh,0efh,0ffh,0ffh,0ffh,0efh			; tile 00h
; 83CEh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_153:
	defb 000h,000h,000h,000h,000h,000h,000h,002h			; tile 00h
	defb 000h,002h,000h,066h,000h,0ffh,0ffh,0ffh
	defb 000h,0ffh,000h,032h,000h,002h,0fdh,002h			; tile 01h
	defb 000h,020h,000h,008h,000h,020h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,041h,0ffh			; tile 02h
	defb 000h,061h,0beh,041h,000h,041h,000h,040h
; 83FEh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_158:
	defb 000h,0ffh,000h,010h,080h,000h,0ffh,000h			; tile 00h
	defb 080h,080h,080h,080h,080h,0a0h,080h,080h
	defb 040h,040h,040h,040h,040h,040h,040h,07fh			; tile 01h
	defb 020h,060h,03bh,060h,020h,060h,020h,060h
	defb 010h,070h,010h,070h,010h,070h,010h,070h			; tile 02h
	defb 018h,078h,018h,078h,018h,078h,018h,078h
	defb 014h,07ch,014h,07ch,014h,07dh,014h,07ch			; tile 03h
	defb 016h,07fh,016h,07fh,016h,07fh,017h,07fh
	defb 014h,07fh,014h,07fh,014h,07fh,014h,07fh			; tile 04h
	defb 014h,07fh,014h,07fh,014h,07fh,014h,07fh
; 844Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_15e:
	defb 0d0h,001h,0d0h,001h,0d0h,001h,0d0h,001h			; tile 00h
	defb 0d0h,001h,010h,001h,0f0h,001h,000h,001h
	defb 08bh,0c0h,08bh,0c0h,08bh,0c0h,08bh,0c0h			; tile 01h
	defb 08bh,0c0h,088h,0c0h,08fh,0c0h,080h,0c0h
; 846Eh. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b1_160:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0dfh,0d0h			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,003h,0fbh,00bh			; tile 02h
; 8486h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_163:
	defb 0d0h,001h,0d0h,001h,0d0h,001h,0d0h,001h			; tile 00h
	defb 0d0h,001h,0d0h,001h,0d0h,001h,0d0h,001h
	defb 08bh,0c0h,08bh,0c0h,08bh,0c0h,08bh,0c0h			; tile 01h
	defb 08bh,0c0h,08bh,0c0h,08bh,0c0h,08bh,0c0h
	defb 0d0h,001h,0d0h,001h,0d0h,000h,0d0h,000h			; tile 02h
	defb 0dfh,000h,0c0h,000h,0ffh,000h,0ffh,000h
	defb 0ffh,0ffh,000h,0ffh,000h,000h,000h,000h			; tile 03h
	defb 0ffh,000h,000h,000h,0ffh,000h,0ffh,000h
	defb 08bh,0c0h,00bh,0c0h,00bh,000h,00bh,000h			; tile 04h
	defb 0fbh,000h,003h,000h,0ffh,000h,0ffh,000h
; 84D6h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_168:
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h
; 84E6h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b1_169:
	defb 01fh,0e0h,0f0h,0ffh,007h,0f0h,01ch,007h			; tile 00h
	defb 0f0h,01ch,007h,0f0h,0dfh,007h,030h,05fh
	defb 004h,0b0h,05fh,007h,0b0h,05fh,000h,0b0h
	defb 0f8h,007h,00fh,0ffh,0e0h,00fh,038h,0e0h			; tile 01h
	defb 00fh,038h,0e0h,00fh,0fbh,0e0h,00ch,0fah
	defb 020h,00dh,0fah,0e0h,00dh,0fah,000h,00dh
; 8516h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_170:
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0b7h,093h,0ffh,0ffh,0b7h,093h,0ffh,0ffh			; tile 01h
	defb 0b7h,093h,0ffh,0ffh,0b7h,093h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 02h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 0fbh,0fdh,0ffh,0f9h,0ffh,0ffh,0ffh,0ffh			; tile 03h
	defb 0fbh,0fdh,0ffh,0f9h,0ffh,0ffh,0ffh,0ffh
; 8556h. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b1_174:
	defb 08fh,060h,0e0h,08dh,067h,0e0h,0ach,047h			; tile 00h
	defb 0c0h,0edh,007h,080h,0edh,087h,000h,0edh
	defb 087h,000h,0cdh,0a7h,020h,08dh,0e7h,060h
	defb 08dh,067h,0e0h,08dh,067h,0e0h,0adh,047h			; tile 01h
	defb 0c0h,0edh,007h,080h,0edh,087h,000h,0edh
	defb 087h,000h,0cdh,0a7h,020h,08dh,0e7h,060h
	defb 08dh,067h,0e0h,08dh,067h,0e0h,0adh,047h			; tile 02h
	defb 0c0h,0edh,007h,080h,0edh,087h,000h,0edh
	defb 087h,000h,0e8h,080h,000h,0ffh,000h,000h
	defb 0f9h,006h,00eh,0d9h,0c6h,00eh,01bh,0c4h			; tile 03h
	defb 00ch,0dfh,0c0h,008h,0dfh,0c8h,000h,01fh
	defb 0e8h,000h,07dh,0eah,002h,0f9h,00eh,006h
	defb 0d9h,0c6h,00eh,0d9h,0c6h,00eh,0dbh,0c4h			; tile 04h
	defb 00ch,0dfh,0c0h,008h,0dfh,0c8h,000h,0dfh
	defb 0c8h,000h,0ddh,0cah,002h,0d9h,0ceh,006h
	defb 0d9h,0c6h,00eh,0d9h,0c6h,00eh,01bh,0e4h			; tile 05h
	defb 00ch,07fh,0e0h,008h,0ffh,008h,000h,0dfh
	defb 0c8h,000h,01fh,008h,000h,0ffh,000h,000h
	defb 083h,0fdh,000h,0bfh,0fdh,000h,0a7h,0e5h			; tile 06h
	defb 018h,0a7h,0e5h,000h,0bfh,0fdh,000h,0bfh
	defb 0e5h,000h,0bfh,0fdh,000h,0ffh,081h,000h
; 85FEh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_17b:
	defb 0ffh,0ffh,080h,0ffh,080h,0c0h,080h,0c0h			; tile 00h
	defb 08fh,0c0h,088h,0c0h,08bh,0c0h,08bh,0c0h
	defb 0ffh,0ffh,000h,0ffh,000h,001h,000h,001h			; tile 01h
	defb 0f0h,001h,010h,001h,0d0h,001h,0d0h,001h
; 861Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b1_17d:
	defb 000h,000h,000h,000h,0ffh,000h,000h,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,000h,000h,000h,0feh,000h,000h,0feh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
; 863Eh. Color-set table, 45 words: the tiles of zone zanzibar_b2. A tile-list record's
; second byte indexes it. Each word points at the color nibbles draw_list copies to
; E800h.
color_sets_zanzibar_b2:
	defw tile_colors_zanzibar_b2_00,tile_colors_zanzibar_b2_01,tile_colors_zanzibar_b2_02,tile_colors_zanzibar_b2_03
	defw tile_colors_zanzibar_b2_04,tile_colors_zanzibar_b2_05,tile_colors_zanzibar_b2_06,tile_colors_zanzibar_b2_07
	defw tile_colors_zanzibar_b2_08,tile_colors_zanzibar_b2_09,tile_colors_zanzibar_b2_0a,tile_colors_zanzibar_b2_0b
	defw tile_colors_zanzibar_b2_0c,tile_colors_zanzibar_b2_0d,tile_colors_zanzibar_b2_0e,tile_colors_zanzibar_b2_0f
	defw tile_colors_zanzibar_b2_10,tile_colors_zanzibar_b2_11,tile_colors_zanzibar_b2_12,tile_colors_zanzibar_b2_13
	defw tile_colors_zanzibar_b2_14,tile_colors_zanzibar_b2_14,tile_colors_zanzibar_b2_16,tile_colors_zanzibar_b2_17
	defw tile_colors_zanzibar_b2_18,tile_colors_zanzibar_b2_19,tile_colors_zanzibar_b2_1a,tile_colors_zanzibar_b2_1b
	defw tile_colors_zanzibar_b2_1c,tile_colors_zanzibar_b2_1c,tile_colors_zanzibar_b2_1e,tile_colors_zanzibar_b2_1f
	defw tile_colors_zanzibar_b2_20,tile_colors_zanzibar_b2_21,tile_colors_zanzibar_b2_22,tile_colors_zanzibar_b2_23
	defw tile_colors_zanzibar_b2_24,tile_colors_zanzibar_b2_25,tile_colors_zanzibar_b2_26,tile_colors_zanzibar_b2_26
	defw tile_colors_zanzibar_b2_28,tile_colors_zanzibar_b2_29,tile_colors_zanzibar_b2_2a,tile_colors_zanzibar_b2_2b
	defw tile_colors_zanzibar_b2_2c
; 8698h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_00:
	defb 012h,0cfh
; 869Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_01:
	defb 014h,05fh,026h,078h
; 869Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_02:
	defb 014h,058h
; 86A0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_03:
	defb 014h,06fh,057h,08ch
; 86A4h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_04:
	defb 015h,08fh
; 86A6h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_05:
	defb 015h,0cfh,046h,038h
; 86AAh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_06:
	defb 015h,067h,04ah,03fh
; 86AEh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_07:
	defb 014h,078h
; 86B0h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_08:
	defb 034h,05ch
; 86B2h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_09:
	defb 03ch,0bfh,078h,014h
; 86B6h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_0a:
	defb 034h,0cfh,012h,078h
; 86BAh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_0b:
	defb 045h,0cfh,067h,0abh
; 86BEh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_0c:
	defb 04fh,078h
; 86C0h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_0d:
	defb 014h,056h
; 86C2h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_0e:
	defb 04fh,056h
; 86C4h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_0f:
	defb 012h,08eh
; 86C6h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_10:
	defb 012h,048h
; 86C8h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_11:
	defb 012h,045h
; 86CAh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_12:
	defb 014h,028h
; 86CCh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_13:
	defb 018h,0efh
; 86CEh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_14:
	defb 01fh,048h
; 86D0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_16:
	defb 012h,08fh,04eh,0bch
; 86D4h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_17:
	defb 01fh,025h,084h,0bch
; 86D8h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_18:
	defb 02eh
; 86D9h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_19:
	defb 028h,047h,056h,0f1h
; 86DDh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_1a:
	defb 037h,08fh,0bch,045h
; 86E1h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_1b:
	defb 04fh,025h
; 86E3h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_1c:
	defb 045h,0afh
; 86E5h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_1e:
	defb 045h,06fh,07ah,01dh
; 86E9h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_1f:
	defb 048h,0efh
; 86EBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_20:
	defb 045h,067h,018h,0cfh
; 86EFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_21:
	defb 04ch,013h,05fh,08bh
; 86F3h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_22:
	defb 058h,047h
; 86F5h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_23:
	defb 058h,024h
; 86F7h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_24:
	defb 078h,0afh
; 86F9h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_25:
	defb 08eh,027h
; 86FBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_26:
	defb 045h,067h,0adh,0efh
; 86FFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_28:
	defb 078h,03fh,014h,056h
; 8703h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_29:
	defb 08fh
; 8704h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_2a:
	defb 056h,07fh
; 8706h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_2b:
	defb 015h,06fh
; 8708h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b2_2c:
	defb 014h,0ach
; 870Ah. Tile list: slot 0 of zanzibar_b2; slot 4 of zanzibar_b2. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_b2_slot_0:
	defb 002h,00bh,001h			; 2 tiles, 1 bitplane, cell 0/1
	defw tiles_zanzibar_b2_001
	defb 002h,001h,003h			; 2 tiles, 1 bitplane, cell 0/3
	defw tiles_zanzibar_b2_003
	defb 04ah,001h,005h			; 10 tiles, 2 bitplanes, cell 0/5
	defw tiles_zanzibar_b2_005
	defb 045h,00eh,00fh			; 5 tiles, 2 bitplanes, cell 0/15
	defw tiles_zanzibar_b2_00f
	defb 042h,02bh,014h			; 2 tiles, 2 bitplanes, cell 0/20
	defw tiles_zanzibar_b2_014
	defb 082h,001h,016h			; 2 tiles, 3 bitplanes, cell 0/22
	defw tiles_zanzibar_b2_016
	defb 086h,001h,018h			; 6 tiles, 3 bitplanes, cell 0/24
	defw tiles_zanzibar_b2_018
	defb 001h,00bh,01eh			; 1 tiles, 1 bitplane, cell 0/30
	defw tiles_zanzibar_b2_01e
	defb 041h,001h,01fh			; 1 tiles, 2 bitplanes, cell 0/31
	defw tiles_zanzibar_b2_01f
	defb 083h,001h,020h			; 3 tiles, 3 bitplanes, cell 1/0
	defw tiles_zanzibar_b2_020
	defb 003h,008h,027h			; 3 tiles, 1 bitplane, cell 1/7
	defw tiles_zanzibar_b2_027
	defb 001h,015h,02ah			; 1 tiles, 1 bitplane, cell 1/10
	defw tiles_zanzibar_b2_02a
	defb 001h,001h,02bh			; 1 tiles, 1 bitplane, cell 1/11
	defw tiles_zanzibar_b2_02b
	defb 062h,001h,02ch			; 34 tiles, 2 bitplanes, cell 1/12
	defw tiles_zanzibar_b2_02c
	defb 042h,00dh,04eh			; 2 tiles, 2 bitplanes, cell 2/14
	defw tiles_zanzibar_b2_04e
	defb 081h,001h,050h			; 1 tiles, 3 bitplanes, cell 2/16
	defw tiles_zanzibar_b2_050
	defb 047h,00dh,051h			; 7 tiles, 2 bitplanes, cell 2/17
	defw tiles_zanzibar_b2_051
	defb 083h,001h,058h			; 3 tiles, 3 bitplanes, cell 2/24
	defw tiles_zanzibar_b2_058
	defb 049h,027h,05bh			; 9 tiles, 2 bitplanes, cell 2/27
	defw tiles_zanzibar_b2_05b
	defb 044h,01ah,064h			; 4 tiles, 2 bitplanes, cell 3/4
	defw tiles_zanzibar_b2_064
	defb 041h,024h,068h			; 1 tiles, 2 bitplanes, cell 3/8
	defw tiles_zanzibar_b2_068
	defb 086h,01ah,069h			; 6 tiles, 3 bitplanes, cell 3/9
	defw tiles_zanzibar_b2_069
	defb 001h,00ch,06fh			; 1 tiles, 1 bitplane, cell 3/15
	defw tiles_zanzibar_b2_06f
	defb 082h,001h,070h			; 2 tiles, 3 bitplanes, cell 3/16
	defw tiles_zanzibar_b2_070
	defb 042h,00dh,072h			; 2 tiles, 2 bitplanes, cell 3/18
	defw tiles_zanzibar_b2_072
	defb 04ch,02ah,074h			; 12 tiles, 2 bitplanes, cell 3/20
	defw tiles_zanzibar_b2_074
	defb 042h,020h,023h			; 2 tiles, 2 bitplanes, cell 1/3
	defw tiles_zanzibar_b2_023
	defb 082h,001h,025h			; 2 tiles, 3 bitplanes, cell 1/5
	defw tiles_zanzibar_b2_025
	defb 0ffh
; 8797h. Tile list: slot 1 of zanzibar_b2. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_b2_slot_1:
	defb 007h,019h,090h			; 7 tiles, 1 bitplane, cell 4/16
	defw tiles_zanzibar_b2_090
	defb 04ah,012h,097h			; 10 tiles, 2 bitplanes, cell 4/23
	defw tiles_zanzibar_b2_097
	defb 093h,019h,0a1h			; 19 tiles, 3 bitplanes, cell 5/1
	defw tiles_zanzibar_b2_0a1
	defb 041h,003h,0b5h			; 1 tiles, 2 bitplanes, cell 5/21
	defw tiles_zanzibar_b2_0b5
	defb 041h,005h,0b6h			; 1 tiles, 2 bitplanes, cell 5/22
	defw tiles_zanzibar_b2_0b6
	defb 005h,018h,0b8h			; 5 tiles, 1 bitplane, cell 5/24
	defw tiles_zanzibar_b2_0b8
	defb 002h,025h,0bdh			; 2 tiles, 1 bitplane, cell 5/29
	defw tiles_zanzibar_b2_0bd
	defb 045h,025h,0bfh			; 5 tiles, 2 bitplanes, cell 5/31
	defw tiles_zanzibar_b2_0bf
	defb 058h,015h,0c4h			; 24 tiles, 2 bitplanes, cell 6/4
	defw tiles_zanzibar_b2_0c4
	defb 001h,008h,0dfh			; 1 tiles, 1 bitplane, cell 6/31
	defw tiles_zanzibar_b2_0df
	defb 003h,00ch,0e0h			; 3 tiles, 1 bitplane, cell 7/0
	defw tiles_zanzibar_b2_0e0
	defb 041h,00ah,0e3h			; 1 tiles, 2 bitplanes, cell 7/3
	defw tiles_zanzibar_b2_0e3
	defb 041h,028h,0e4h			; 1 tiles, 2 bitplanes, cell 7/4
	defw tiles_zanzibar_b2_0e4
	defb 086h,028h,0e5h			; 6 tiles, 3 bitplanes, cell 7/5
	defw tiles_zanzibar_b2_0e5
	defb 001h,028h,0ebh			; 1 tiles, 1 bitplane, cell 7/11
	defw tiles_zanzibar_b2_0eb
	defb 001h,029h,0ech			; 1 tiles, 1 bitplane, cell 7/12
	defw tiles_zanzibar_b2_0ec
	defb 042h,028h,0edh			; 2 tiles, 2 bitplanes, cell 7/13
	defw tiles_zanzibar_b2_0ed
	defb 081h,027h,0efh			; 1 tiles, 3 bitplanes, cell 7/15
	defw tiles_zanzibar_b2_0ef
	defb 042h,00dh,0f0h			; 2 tiles, 2 bitplanes, cell 7/16
	defw tiles_zanzibar_b2_0f0
	defb 042h,027h,0f2h			; 2 tiles, 2 bitplanes, cell 7/18
	defw tiles_zanzibar_b2_0f2
	defb 04ah,001h,0f4h			; 10 tiles, 2 bitplanes, cell 7/20
	defw tiles_zanzibar_b2_0f4
	defb 081h,001h,0feh			; 1 tiles, 3 bitplanes, cell 7/30
	defw tiles_zanzibar_b2_0fe
	defb 081h,027h,0ffh			; 1 tiles, 3 bitplanes, cell 7/31
	defw tiles_zanzibar_b2_0ff
	defb 0ffh
; 880Bh. Tile list: slot 3 of zanzibar_b2. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_b2_slot_3:
	defb 04ch,001h,081h			; 12 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_b2_181
	defb 043h,00ah,08dh			; 3 tiles, 2 bitplanes, cell 4/13
	defw tiles_zanzibar_b2_18d
	defb 047h,00bh,090h			; 7 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_b2_190
	defb 041h,000h,097h			; 1 tiles, 2 bitplanes, cell 4/23
	defw tiles_zanzibar_b2_197
	defb 083h,00ah,098h			; 3 tiles, 3 bitplanes, cell 4/24
	defw tiles_zanzibar_b2_198
	defb 082h,003h,09bh			; 2 tiles, 3 bitplanes, cell 4/27
	defw tiles_zanzibar_b2_19b
	defb 002h,00ch,0a0h			; 2 tiles, 1 bitplane, cell 5/0
	defw tiles_zanzibar_b2_1a0
	defb 04ch,00eh,0a2h			; 12 tiles, 2 bitplanes, cell 5/2
	defw tiles_zanzibar_b2_1a2
	defb 001h,005h,0b0h			; 1 tiles, 1 bitplane, cell 5/16
	defw tiles_zanzibar_b2_1b0
	defb 001h,00ch,0b1h			; 1 tiles, 1 bitplane, cell 5/17
	defw tiles_zanzibar_b2_1b1
	defb 001h,007h,0b2h			; 1 tiles, 1 bitplane, cell 5/18
	defw tiles_zanzibar_b2_1b2
	defb 049h,001h,0b3h			; 9 tiles, 2 bitplanes, cell 5/19
	defw tiles_zanzibar_b2_1b3
	defb 043h,00ch,0bch			; 3 tiles, 2 bitplanes, cell 5/28
	defw tiles_zanzibar_b2_1bc
	defb 001h,003h,0bfh			; 1 tiles, 1 bitplane, cell 5/31
	defw tiles_zanzibar_b2_1bf
	defb 046h,02ah,0c0h			; 6 tiles, 2 bitplanes, cell 6/0
	defw tiles_zanzibar_b2_1c0
	defb 042h,004h,0c6h			; 2 tiles, 2 bitplanes, cell 6/6
	defw tiles_zanzibar_b2_1c6
	defb 041h,002h,0c8h			; 1 tiles, 2 bitplanes, cell 6/8
	defw tiles_zanzibar_b2_1c8
	defb 041h,005h,0c9h			; 1 tiles, 2 bitplanes, cell 6/9
	defw tiles_zanzibar_b2_1c9
	defb 041h,008h,0cah			; 1 tiles, 2 bitplanes, cell 6/10
	defw tiles_zanzibar_b2_1ca
	defb 041h,006h,0cbh			; 1 tiles, 2 bitplanes, cell 6/11
	defw tiles_zanzibar_b2_1cb
	defb 041h,003h,0cch			; 1 tiles, 2 bitplanes, cell 6/12
	defw tiles_zanzibar_b2_1cc
	defb 041h,007h,0cdh			; 1 tiles, 2 bitplanes, cell 6/13
	defw tiles_zanzibar_b2_1cd
	defb 091h,003h,0d0h			; 17 tiles, 3 bitplanes, cell 6/16
	defw tiles_zanzibar_b2_1d0
	defb 088h,005h,0e1h			; 8 tiles, 3 bitplanes, cell 7/1
	defw tiles_zanzibar_b2_1e1
	defb 083h,009h,0ebh			; 3 tiles, 3 bitplanes, cell 7/11
	defw tiles_zanzibar_b2_1eb
	defb 081h,006h,0eeh			; 1 tiles, 3 bitplanes, cell 7/14
	defw tiles_zanzibar_b2_1ee
	defb 082h,003h,0e9h			; 2 tiles, 3 bitplanes, cell 7/9
	defw tiles_zanzibar_b2_1e9
	defb 001h,001h,0f0h			; 1 tiles, 1 bitplane, cell 7/16
	defw tiles_zanzibar_b2_1f0
	defb 001h,00bh,0f1h			; 1 tiles, 1 bitplane, cell 7/17
	defw tiles_zanzibar_b2_1f1
	defb 043h,003h,0f2h			; 3 tiles, 2 bitplanes, cell 7/18
	defw tiles_zanzibar_b2_1f2
	defb 041h,00dh,0f5h			; 1 tiles, 2 bitplanes, cell 7/21
	defw tiles_zanzibar_b2_1f5
	defb 041h,028h,0f6h			; 1 tiles, 2 bitplanes, cell 7/22
	defw tiles_zanzibar_b2_1f6
	defb 0ffh
; 88ACh. Tile list: slot 5 of zanzibar_b2. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_b2_slot_5:
	defb 003h,023h,081h			; 3 tiles, 1 bitplane, cell 4/1
	defw tiles_zanzibar_b2_281
	defb 042h,027h,084h			; 2 tiles, 2 bitplanes, cell 4/4
	defw tiles_zanzibar_b2_284
	defb 043h,022h,086h			; 3 tiles, 2 bitplanes, cell 4/6
	defw tiles_zanzibar_b2_286
	defb 041h,015h,089h			; 1 tiles, 2 bitplanes, cell 4/9
	defw tiles_zanzibar_b2_289
	defb 001h,023h,08ah			; 1 tiles, 1 bitplane, cell 4/10
	defw tiles_zanzibar_b2_28a
	defb 041h,024h,090h			; 1 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_b2_290
	defb 082h,020h,091h			; 2 tiles, 3 bitplanes, cell 4/17
	defw tiles_zanzibar_b2_291
	defb 041h,002h,0f0h			; 1 tiles, 2 bitplanes, cell 7/16
	defw tiles_zanzibar_b2_2f0
	defb 081h,020h,0f1h			; 1 tiles, 3 bitplanes, cell 7/17
	defw tiles_zanzibar_b2_2f1
	defb 041h,020h,0f2h			; 1 tiles, 2 bitplanes, cell 7/18
	defw tiles_zanzibar_b2_2f2
	defb 001h,00bh,0eeh			; 1 tiles, 1 bitplane, cell 7/14
	defw tiles_zanzibar_b2_2ee
	defb 041h,001h,0efh			; 1 tiles, 2 bitplanes, cell 7/15
	defw tiles_zanzibar_b2_2ef
	defb 04ch,001h,0f3h			; 12 tiles, 2 bitplanes, cell 7/19
	defw tiles_zanzibar_b2_2f3
	defb 041h,02ch,0ffh			; 1 tiles, 2 bitplanes, cell 7/31
	defw tiles_zanzibar_b2_2ff
	defb 0ffh
; 88F3h. Tile list: record 7 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_record_7:
	defb 044h,013h,0d4h			; 4 tiles, 2 bitplanes, cell 6/20
	defw tiles_zanzibar_b2_064
	defb 041h,014h,0d8h			; 1 tiles, 2 bitplanes, cell 6/24
	defw tiles_zanzibar_b2_068
	defb 086h,013h,0d9h			; 6 tiles, 3 bitplanes, cell 6/25
	defw tiles_zanzibar_b2_069
	defb 0ffh
; 8903h. Tile list: record 2 of prison_b3; record 4 of prison_b1. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_prison_b3_record_2:
	defb 044h,020h,0d4h			; 4 tiles, 2 bitplanes, cell 6/20
	defw tiles_zanzibar_b2_064
	defb 041h,01fh,0d8h			; 1 tiles, 2 bitplanes, cell 6/24
	defw tiles_zanzibar_b2_068
	defb 086h,020h,0d9h			; 6 tiles, 3 bitplanes, cell 6/25
	defw tiles_zanzibar_b2_069
	defb 0ffh
; 8913h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_001:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
; 8923h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_003:
	defb 0ffh,046h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh			; tile 01h
; 8933h. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_005:
	defb 00eh,006h,004h,002h,000h,000h,000h,000h			; tile 00h
	defb 0ffh,000h,01fh,020h,03fh,0c0h,0ffh,000h
	defb 00fh,000h,006h,000h,000h,000h,015h,015h			; tile 01h
	defb 015h,015h,015h,015h,015h,015h,015h,000h
	defb 0c1h,000h,000h,000h,000h,000h,055h,055h			; tile 02h
	defb 055h,055h,055h,055h,055h,055h,055h,000h
	defb 02eh,004h,006h,004h,006h,004h,006h,004h			; tile 03h
	defb 006h,004h,006h,004h,006h,004h,006h,004h
	defb 006h,004h,006h,004h,006h,004h,006h,004h			; tile 04h
	defb 0fdh,006h,0fdh,006h,0fdh,006h,0fdh,006h
	defb 076h,004h,076h,004h,076h,004h,076h,004h			; tile 05h
	defb 076h,004h,076h,004h,076h,004h,076h,004h
	defb 076h,004h,076h,004h,076h,004h,076h,004h			; tile 06h
	defb 08dh,076h,08dh,076h,08dh,076h,08dh,076h
	defb 057h,040h,057h,040h,056h,040h,057h,040h			; tile 07h
	defb 054h,040h,054h,040h,056h,040h,056h,040h
	defb 057h,040h,057h,040h,057h,040h,057h,040h			; tile 08h
	defb 0e8h,057h,0e8h,057h,0e8h,057h,0e8h,057h
	defb 0ffh,000h,0efh,000h,0d7h,008h,0edh,010h			; tile 09h
	defb 0fdh,002h,0bfh,000h,0bfh,040h,0ffh,000h
; 89D3h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_00f:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 00h
	defb 000h,0ffh,000h,0ffh,000h,0f7h,008h,0ffh
	defb 006h,0f3h,00eh,0e3h,00ch,0e9h,024h,0dbh			; tile 01h
	defb 014h,0dah,004h,0d9h,016h,0ebh,006h,0f3h
	defb 000h,0ffh,000h,0dfh,040h,0cfh,030h,0ffh			; tile 02h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 080h,000h,0ffh,000h,000h,0dfh,0eeh,0eeh			; tile 03h
	defb 080h,000h,0ffh,000h,000h,0ffh,0ffh,0ffh
	defb 001h,000h,0ffh,000h,001h,0feh,0ffh,0feh			; tile 04h
	defb 001h,000h,0ffh,000h,001h,0feh,0dfh,0deh
; 8A23h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_014:
	defb 0fdh,006h,0f5h,006h,0e5h,006h,0f5h,00eh			; tile 00h
	defb 0fdh,006h,0fdh,006h,0fdh,006h,0fdh,006h
	defb 0fdh,006h,0fdh,006h,0fdh,006h,0fdh,006h			; tile 01h
	defb 0fdh,006h,0fdh,006h,0fdh,006h,0fdh,006h
; 8A43h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_016:
	defb 0f0h,04fh,097h,0f0h,04fh,096h,0f0h,04fh			; tile 00h
	defb 096h,0f0h,04fh,094h,0f0h,04fh,095h,0f0h
	defb 04fh,096h,0f0h,04fh,092h,0f0h,04fh,097h
	defb 0f0h,04fh,097h,0f0h,04fh,097h,0f0h,04fh			; tile 01h
	defb 097h,0f0h,04fh,097h,0f0h,04fh,097h,0f0h
	defb 04fh,097h,0f0h,04fh,097h,0f0h,04fh,097h
; 8A73h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_018:
	defb 000h,0ffh,0f7h,000h,0ffh,0dfh,000h,0ffh			; tile 00h
	defb 00fh,000h,0ffh,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh			; tile 01h
	defb 0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,000h
	defb 006h,0fdh,0f2h,006h,0fdh,0f2h,006h,0fdh			; tile 02h
	defb 0f2h,006h,0fdh,002h,006h,0fdh,002h,0fdh
	defb 006h,000h,0ffh,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,097h,000h,0ffh,0bfh,000h,0ffh			; tile 03h
	defb 0ffh,000h,0ffh,007h,000h,0ffh,007h,0f0h
	defb 00fh,017h,0f0h,0cfh,017h,0f0h,04fh,097h
	defb 0f0h,00fh,097h,010h,0efh,017h,0f0h,00fh			; tile 04h
	defb 0f7h,000h,0ffh,007h,000h,0ffh,007h,000h
	defb 0ffh,0afh,000h,0ffh,0f7h,000h,0ffh,0ffh
	defb 000h,0fbh,053h,000h,0fbh,073h,000h,0fbh			; tile 05h
	defb 033h,006h,0fdh,012h,006h,0fdh,072h,006h
	defb 0fdh,052h,006h,0fdh,072h,006h,0fdh,072h
; 8B03h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_01e:
	defb 07fh,03fh,01fh,00fh,007h,003h,001h,000h			; tile 00h
; 8B0Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_01f:
	defb 0c7h,005h,067h,085h,037h,0c5h,01fh,0e5h			; tile 00h
	defb 00bh,0f1h,003h,0f9h,007h,0fdh,005h,0ffh
; 8B1Bh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_020:
	defb 006h,0fdh,072h,006h,0fdh,072h,006h,0fdh			; tile 00h
	defb 062h,006h,0fdh,072h,006h,0fdh,032h,006h
	defb 0fdh,012h,006h,0fdh,072h,006h,0fdh,072h
	defb 0f0h,04fh,097h,0f0h,04fh,097h,0f0h,04fh			; tile 01h
	defb 097h,0f0h,04fh,090h,0f0h,04fh,090h,0ffh
	defb 040h,080h,07fh,0ffh,000h,080h,0ffh,000h
	defb 006h,0fdh,072h,006h,0fdh,072h,006h,0fdh			; tile 02h
	defb 072h,006h,0fdh,072h,006h,0fdh,072h,006h
	defb 0fdh,072h,006h,0fdh,072h,006h,0fdh,072h
; 8B63h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_027:
	defb 0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0fbh,071h			; tile 00h
	defb 008h,09dh,0bfh,0ffh,0bfh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 02h
; 8B7Bh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_02a:
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 00h
; 8B83h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_02b:
	defb 0ffh,0feh,0fch,0fch,0feh,0feh,0ffh,0ffh			; tile 00h
; 8B8Bh. 34 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_02c:
	defb 0bfh,0c0h,0bfh,0c0h,0bfh,0c0h,09fh,0c0h			; tile 00h
	defb 09fh,0c0h,08fh,0c0h,082h,0c0h,0ffh,0ffh
	defb 0ffh,000h,0ffh,000h,0fbh,000h,0f1h,008h			; tile 01h
	defb 0f9h,006h,0ffh,000h,0ffh,000h,0ffh,0ffh
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 02h
	defb 0ffh,000h,0fbh,000h,0e0h,000h,0ffh,0ffh
	defb 000h,0ffh,0ffh,080h,0ffh,080h,0ffh,080h			; tile 03h
	defb 0ffh,040h,0ffh,040h,0ffh,040h,0ffh,040h
	defb 07fh,080h,07fh,080h,07fh,0c0h,07fh,0c0h			; tile 04h
	defb 03fh,0a0h,03fh,0a0h,01fh,090h,01fh,090h
	defb 00fh,088h,00fh,088h,007h,084h,007h,084h			; tile 05h
	defb 003h,082h,003h,082h,001h,081h,001h,081h
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h			; tile 06h
	defb 03fh,010h,03fh,010h,03fh,010h,03fh,010h
	defb 0f8h,00ch,0f8h,00ch,0fch,006h,0fch,006h			; tile 07h
	defb 0feh,003h,0feh,003h,0ffh,001h,0ffh,001h
	defb 0fch,002h,0fch,002h,0f8h,005h,0f8h,005h			; tile 08h
	defb 0f2h,009h,0f2h,009h,0e6h,011h,0e6h,011h
	defb 0ceh,021h,0ceh,021h,09eh,041h,09eh,041h			; tile 09h
	defb 03eh,081h,03eh,081h,07eh,001h,07eh,001h
	defb 0fdh,003h,0fdh,003h,0fbh,006h,0fbh,006h			; tile 0Ah
	defb 0f7h,00ch,0f7h,00ch,0efh,018h,0efh,018h
	defb 0dfh,030h,0dfh,030h,0bfh,060h,0bfh,060h			; tile 0Bh
	defb 07fh,0c0h,07fh,0c0h,0ffh,080h,0ffh,080h
	defb 000h,080h,000h,080h,000h,080h,000h,080h			; tile 0Ch
	defb 000h,080h,000h,080h,000h,080h,000h,080h
	defb 080h,0ffh,087h,0c0h,08fh,080h,09fh,095h			; tile 0Dh
	defb 09fh,0d5h,0bfh,0d5h,0bfh,0d5h,0aah,0d5h
	defb 000h,0ffh,0c2h,000h,0e7h,000h,0ffh,000h			; tile 0Eh
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,0c0h,000h,0c0h,040h,0e0h,040h,0e0h			; tile 0Fh
	defb 020h,0b0h,020h,0b0h,010h,098h,010h,098h
	defb 008h,08ch,008h,08ch,004h,086h,004h,086h			; tile 10h
	defb 002h,083h,002h,083h,001h,081h,001h,081h
	defb 0feh,001h,0feh,001h,0feh,001h,0feh,001h			; tile 11h
	defb 0feh,001h,0feh,001h,0feh,001h,0feh,001h
	defb 0fch,003h,0fch,003h,0f8h,005h,0f8h,005h			; tile 12h
	defb 0f2h,009h,0f2h,009h,0e6h,011h,0e6h,011h
	defb 0ceh,021h,0ceh,021h,09eh,041h,09eh,041h			; tile 13h
	defb 03eh,081h,03eh,081h,07eh,001h,07eh,001h
	defb 060h,0c8h,060h,0c8h,060h,0c8h,060h,0c8h			; tile 14h
	defb 060h,0c8h,060h,0c8h,077h,0c8h,077h,0c8h
	defb 00bh,002h,00bh,002h,00bh,002h,00bh,002h			; tile 15h
	defb 00bh,002h,00bh,002h,0fbh,002h,0fbh,002h
	defb 080h,0c0h,080h,0c0h,0c0h,060h,0c0h,060h			; tile 16h
	defb 0e0h,030h,0e0h,030h,0f0h,018h,0f0h,018h
	defb 01fh,008h,01fh,008h,01fh,008h,01fh,009h			; tile 17h
	defb 00eh,007h,00dh,006h,00fh,004h,00fh,004h
	defb 007h,002h,007h,002h,007h,002h,007h,002h			; tile 18h
	defb 003h,001h,003h,001h,003h,001h,003h,001h
	defb 001h,081h,001h,081h,001h,081h,001h,081h			; tile 19h
	defb 081h,0c1h,081h,0c1h,081h,0c1h,081h,0c1h
	defb 041h,061h,041h,061h,041h,061h,041h,061h			; tile 1Ah
	defb 021h,031h,021h,031h,021h,031h,021h,031h
	defb 011h,019h,011h,019h,011h,019h,011h,019h			; tile 1Bh
	defb 009h,00dh,009h,00dh,009h,00dh,009h,00dh
	defb 005h,007h,005h,007h,005h,007h,005h,007h			; tile 1Ch
	defb 002h,003h,002h,003h,002h,003h,002h,003h
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 1Dh
	defb 001h,081h,001h,081h,001h,081h,001h,081h
	defb 081h,041h,081h,041h,081h,041h,081h,041h			; tile 1Eh
	defb 0e1h,0e1h,001h,0e1h,0c1h,021h,0c1h,021h
	defb 0e1h,011h,0e1h,011h,0e1h,011h,0e1h,011h			; tile 1Fh
	defb 0f1h,009h,0f1h,009h,0f1h,009h,0f1h,009h
	defb 0f9h,005h,0e9h,005h,0e9h,015h,0f9h,005h			; tile 20h
	defb 0f5h,003h,0f5h,00bh,0fdh,003h,0ffh,0ffh
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h			; tile 21h
	defb 03fh,010h,03fh,010h,03fh,010h,03fh,01fh
; 8DABh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_04e:
	defb 0e1h,017h,0e1h,017h,0e1h,017h,0e1h,017h			; tile 00h
	defb 0c1h,02fh,0c1h,02fh,0c1h,02fh,0c1h,02fh
	defb 081h,05fh,081h,05fh,081h,05fh,081h,05fh			; tile 01h
	defb 001h,0bfh,001h,0bfh,001h,0bfh,001h,0bfh
; 8DCBh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_050:
	defb 0f9h,004h,001h,0f9h,004h,001h,0f9h,004h			; tile 00h
	defb 001h,0f9h,004h,001h,0f1h,00ah,001h,0f1h
	defb 00ah,001h,0f1h,00ah,001h,0f1h,0fah,001h
; 8DE3h. 7 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_051:
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh			; tile 00h
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh
	defb 002h,07eh,002h,07eh,002h,07eh,002h,07eh			; tile 01h
	defb 005h,07dh,005h,07dh,005h,07dh,005h,07dh
	defb 009h,07bh,009h,07bh,009h,07bh,009h,07bh			; tile 02h
	defb 011h,077h,011h,077h,011h,077h,011h,077h
	defb 021h,06fh,021h,06fh,021h,06fh,021h,06fh			; tile 03h
	defb 041h,05fh,041h,05fh,041h,05fh,041h,05fh
	defb 001h,03fh,001h,03fh,001h,03fh,001h,03fh			; tile 04h
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh
	defb 0ffh,07fh,0ffh,07fh,0ffh,07fh,0ffh,07fh			; tile 05h
	defb 0feh,07fh,0feh,07fh,0feh,07fh,0feh,07fh
	defb 0fdh,07eh,0fdh,07eh,0fdh,07eh,0fdh,07eh			; tile 06h
	defb 0fbh,07ch,0fbh,07ch,0fbh,07ch,0fbh,07ch
; 8E53h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_058:
	defb 0f7h,008h,070h,0f7h,008h,070h,0f7h,008h			; tile 00h
	defb 070h,0ffh,007h,070h,0e0h,01fh,060h,0e1h
	defb 010h,060h,0ebh,010h,060h,0ffh,000h,060h
	defb 0dfh,020h,040h,0dfh,020h,040h,0dfh,020h			; tile 01h
	defb 040h,0dfh,020h,040h,0bfh,040h,000h,0bfh
	defb 040h,000h,0bfh,040h,000h,0ffh,0ffh,000h
	defb 0fch,003h,005h,0fch,003h,005h,0fch,003h			; tile 02h
	defb 005h,0fch,003h,005h,0fah,0f5h,00bh,00ah
	defb 0f5h,00bh,0fah,005h,00bh,0fah,005h,00bh
; 8E9Bh. 9 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_05b:
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h			; tile 00h
	defb 001h,003h,001h,003h,001h,003h,001h,003h
	defb 009h,017h,009h,017h,009h,017h,009h,017h			; tile 01h
	defb 011h,02fh,011h,02fh,011h,02fh,011h,02fh
	defb 021h,05fh,021h,05fh,021h,05fh,021h,05fh			; tile 02h
	defb 041h,0bfh,041h,0bfh,041h,0bfh,041h,0bfh
	defb 002h,07eh,002h,07eh,002h,07eh,002h,07eh			; tile 03h
	defb 005h,07dh,005h,07dh,005h,07dh,005h,07dh
	defb 009h,07bh,009h,07bh,009h,07bh,009h,07bh			; tile 04h
	defb 011h,077h,011h,077h,011h,077h,011h,077h
	defb 021h,06fh,021h,06fh,021h,06fh,021h,06fh			; tile 05h
	defb 041h,05fh,041h,05fh,041h,05fh,041h,05fh
	defb 081h,0bfh,081h,0bfh,081h,0bfh,081h,0bfh			; tile 06h
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh			; tile 07h
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh
	defb 0ffh,003h,0ffh,003h,0ffh,003h,0ffh,003h			; tile 08h
	defb 0fdh,005h,0fdh,005h,0fdh,005h,005h,005h
; 8F2Bh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_064:
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,000h,0ffh			; tile 00h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 0c8h,0dbh,000h,0ffh,0c8h,0dbh,000h,0ffh			; tile 01h
	defb 0c8h,0dbh,000h,0ffh,0c8h,0dbh,000h,0ffh
	defb 0bdh,07fh,0bdh,047h,0bdh,07fh,081h,07fh			; tile 02h
	defb 0f7h,0efh,014h,0efh,014h,0efh,01ch,0ffh
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 03h
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,0ffh
; 8F6Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_068:
	defb 0ffh,000h,0ffh,000h,001h,001h,07fh,001h			; tile 00h
	defb 047h,03dh,07fh,03dh,07fh,001h,047h,005h
; 8F7Bh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_069:
	defb 0ffh,00fh,010h,0fah,00dh,010h,00bh,00ch			; tile 00h
	defb 0e0h,06ah,00dh,0e0h,06ah,02dh,0c0h,06ah
	defb 06dh,080h,06ah,0edh,000h,06ah,0edh,000h
	defb 0ffh,0f0h,001h,05fh,090h,001h,0d0h,010h			; tile 01h
	defb 00eh,016h,0d0h,00eh,016h,0d2h,00ch,016h
	defb 0d6h,008h,0d6h,03eh,000h,036h,03eh,000h
	defb 06ah,0cdh,020h,06ah,08dh,060h,06ah,00dh			; tile 02h
	defb 0e0h,06ah,00dh,0e0h,06ah,02dh,0c0h,06ah
	defb 06dh,080h,06ah,0edh,000h,06ah,0edh,000h
	defb 016h,0dch,002h,016h,0d8h,006h,016h,0d0h			; tile 03h
	defb 00eh,016h,0d0h,00eh,016h,0d2h,00ch,016h
	defb 0d6h,008h,016h,0deh,000h,016h,0deh,000h
	defb 06ah,0cdh,020h,06ah,08dh,060h,06ah,00dh			; tile 04h
	defb 0e0h,06ah,00dh,0e0h,06ah,02dh,0c0h,06ah
	defb 06dh,080h,008h,088h,000h,0ffh,0ffh,000h
	defb 0d6h,03ch,002h,036h,038h,006h,016h,0d0h			; tile 05h
	defb 00eh,016h,0d0h,00eh,016h,0d2h,00ch,016h
	defb 0d6h,008h,010h,018h,000h,0ffh,0ffh,000h
; 900Bh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_06f:
	defb 080h,080h,080h,080h,040h,040h,040h,040h			; tile 00h
; 9013h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_070:
	defb 000h,080h,07fh,004h,0c4h,03fh,040h,0e0h			; tile 00h
	defb 01fh,021h,0b1h,00fh,010h,098h,007h,008h
	defb 08ch,003h,004h,086h,001h,002h,083h,000h
	defb 050h,051h,0feh,020h,023h,0fch,002h,007h			; tile 01h
	defb 0f8h,006h,00dh,0f0h,04eh,059h,0e0h,01eh
	defb 031h,0c0h,03eh,061h,080h,07eh,0c1h,000h
; 9043h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_072:
	defb 0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h			; tile 00h
	defb 0fdh,003h,0fdh,003h,0fdh,003h,0fdh,003h
	defb 0f9h,005h,0f9h,005h,0f9h,005h,0f9h,005h			; tile 01h
	defb 0f1h,00bh,0f1h,00bh,0f1h,00bh,0f1h,00bh
; 9063h. 12 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_074:
	defb 07fh,080h,000h,080h,000h,080h,01fh,09fh			; tile 00h
	defb 010h,090h,017h,097h,017h,097h,017h,097h
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh			; tile 01h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,001h,000h,001h,000h,0f9h,0f8h			; tile 02h
	defb 009h,008h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h
	defb 017h,097h,017h,097h,017h,097h,017h,097h			; tile 03h
	defb 017h,097h,017h,097h,017h,097h,017h,097h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h			; tile 04h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h
	defb 017h,097h,017h,097h,017h,097h,010h,090h			; tile 05h
	defb 01fh,09fh,000h,080h,000h,080h,07fh,080h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 06h
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,000h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,009h,008h			; tile 07h
	defb 0f9h,0f8h,001h,000h,001h,000h,0ffh,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h			; tile 08h
	defb 0efh,0efh,0e8h,0e8h,0e8h,0e8h,0e9h,0e8h
	defb 0e9h,0e8h,0e8h,0e8h,0e8h,0e8h,0efh,0efh			; tile 09h
	defb 0e0h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 097h,017h,017h,017h,017h,017h,0f7h,0f7h			; tile 0Ah
	defb 007h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,007h,007h			; tile 0Bh
	defb 0f7h,0f7h,017h,017h,017h,017h,097h,017h
; 9123h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_023:
	defb 000h,000h,0ffh,000h,000h,0ffh,0ffh,000h			; tile 00h
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,0f9h,0ffh,0fdh,0ffh,0dfh
; 9143h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_025:
	defb 0ffh,000h,000h,006h,0fdh,002h,0f6h,00dh			; tile 00h
	defb 0f2h,016h,0edh,012h,016h,0edh,012h,006h
	defb 0fdh,032h,006h,0fdh,0b2h,006h,0fdh,0f2h
	defb 0ffh,000h,000h,060h,0dfh,000h,0ffh,040h			; tile 01h
	defb 09fh,0f0h,04fh,090h,0f0h,04fh,090h,0f0h
	defb 04fh,097h,0f0h,04fh,097h,0f0h,04fh,097h
; 9173h. 7 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_090:
	defb 000h,000h,000h,010h,028h,010h,000h,001h			; tile 00h
	defb 000h,002h,000h,000h,028h,075h,020h,008h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,000h,010h,000h,002h,000h,040h			; tile 03h
	defb 000h,000h,020h,000h,000h,004h,000h,000h			; tile 04h
	defb 0c0h,0fah,020h,000h,000h,002h,0f0h,000h			; tile 05h
	defb 000h,000h,000h,000h,000h,006h,002h,000h			; tile 06h
; 91ABh. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_097:
	defb 000h,0ffh,000h,0ffh,010h,0ffh,000h,0ffh			; tile 00h
	defb 000h,0ffh,004h,0ffh,006h,0ffh,0ffh,000h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 01h
	defb 000h,0ffh,040h,0ffh,004h,0ffh,099h,06eh
	defb 010h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 02h
	defb 001h,0ffh,000h,0ffh,000h,0ffh,0b5h,04eh
	defb 000h,0ffh,000h,0ffh,020h,0efh,000h,0cfh			; tile 03h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 000h,0ffh,000h,0ffh,008h,0fbh,000h,0f3h			; tile 04h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 05h
	defb 020h,0efh,000h,0cfh,000h,0ffh,0ffh,000h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 06h
	defb 008h,0fbh,000h,0f3h,000h,0ffh,0ffh,000h
	defb 002h,0ffh,000h,0ffh,020h,0ffh,000h,0ffh			; tile 07h
	defb 008h,0ffh,00ch,0ffh,040h,0ffh,0ffh,000h
	defb 000h,0ffh,000h,0ffh,002h,0ffh,000h,0ffh			; tile 08h
	defb 000h,0ffh,018h,0ffh,020h,0ffh,0ffh,000h
	defb 001h,0ffh,000h,0ffh,000h,0ffh,020h,0ffh			; tile 09h
	defb 000h,0ffh,000h,0ffh,004h,0ffh,0ffh,000h
; 924Bh. 19 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_0a1:
	defb 000h,001h,001h,000h,003h,001h,004h,003h			; tile 00h
	defb 001h,00ch,007h,001h,008h,00bh,001h,018h
	defb 001h,001h,018h,013h,001h,008h,00bh,001h
	defb 038h,027h,001h,038h,023h,001h,030h,023h			; tile 01h
	defb 001h,070h,043h,001h,078h,041h,001h,070h
	defb 061h,001h,030h,021h,001h,038h,003h,001h
	defb 010h,013h,001h,018h,013h,001h,018h,017h			; tile 02h
	defb 001h,03ch,023h,001h,078h,061h,001h,030h
	defb 021h,001h,030h,011h,001h,038h,013h,001h
	defb 010h,013h,001h,034h,033h,001h,038h,013h			; tile 03h
	defb 001h,038h,033h,001h,030h,023h,001h,070h
	defb 061h,001h,078h,063h,001h,030h,023h,001h
	defb 030h,037h,001h,030h,013h,001h,038h,013h			; tile 04h
	defb 001h,038h,011h,001h,074h,021h,001h,070h
	defb 021h,001h,038h,013h,001h,038h,0d7h,001h
	defb 01ch,00bh,000h,01ch,00bh,000h,01eh,00dh			; tile 05h
	defb 000h,00fh,002h,000h,00ah,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,080h,000h,000h,0c0h,080h,040h,0a0h			; tile 06h
	defb 080h,040h,0f0h,0c0h,060h,0d8h,0c0h,070h
	defb 0ech,0e0h,060h,0deh,0c0h,050h,0efh,0c0h
	defb 044h,0e3h,0d8h,044h,0e3h,0d8h,064h,0f3h			; tile 07h
	defb 0e8h,062h,0f1h,0ech,042h,0e1h,0dch,066h
	defb 0f1h,0e8h,064h,0f3h,0e8h,040h,0e3h,0dch
	defb 068h,0f7h,0e0h,048h,0e7h,0d0h,048h,0e7h			; tile 08h
	defb 0d0h,004h,0c3h,0b8h,046h,0e1h,0d8h,064h
	defb 0f3h,0e8h,068h,0f3h,0e4h,068h,0e3h,0f4h
	defb 048h,0f7h,0c0h,00ch,0d3h,0a0h,048h,0e3h			; tile 09h
	defb 0d4h,04ch,0e3h,0d0h,064h,0f3h,0e8h,066h
	defb 0f1h,0e8h,046h,0e1h,0d8h,064h,0f3h,0e8h
	defb 06ch,0f3h,0e0h,068h,0f3h,0e4h,048h,0e3h			; tile 0Ah
	defb 0d4h,048h,0e3h,0d4h,004h,0d1h,0aah,064h
	defb 0f1h,0eah,048h,0e3h,0d4h,048h,0e3h,0d4h
	defb 07ch,0fbh,0f8h,0ech,0e3h,0f0h,066h,071h			; tile 0Bh
	defb 0e8h,088h,027h,050h,068h,087h,010h,010h
	defb 0efh,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,07dh,07dh			; tile 0Ch
	defb 0ffh,098h,018h,07fh,0e7h,000h,018h,01ch
	defb 003h,000h,008h,007h,000h,000h,007h,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,0f5h			; tile 0Dh
	defb 0ffh,065h,060h,0fah,01ah,005h,0e0h,090h
	defb 00fh,060h,060h,09fh,000h,000h,0ffh,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,05ah,05ah			; tile 0Eh
	defb 0ffh,094h,010h,07bh,06bh,084h,010h,011h
	defb 0eeh,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,0f6h			; tile 0Fh
	defb 0ffh,041h,050h,0eeh,02fh,000h,0d0h,0b9h
	defb 046h,000h,010h,0efh,000h,000h,0ffh,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,07dh,07dh			; tile 10h
	defb 0ffh,098h,018h,07fh,0e7h,000h,018h,01ch
	defb 0e3h,000h,008h,0f7h,000h,000h,0ffh,000h
	defb 000h,0ffh,0ffh,07fh,0ffh,0ffh,045h,0e9h			; tile 11h
	defb 0d3h,00bh,0d0h,0a4h,046h,0e1h,0d8h,066h
	defb 0f1h,0e8h,068h,0f3h,0e4h,06ah,0e1h,0f4h
	defb 000h,0ffh,0ffh,0feh,0ffh,0ffh,092h,04fh			; tile 12h
	defb 003h,0e0h,05bh,001h,0f8h,0a3h,001h,070h
	defb 0a3h,001h,030h,057h,001h,078h,061h,001h
; 9413h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0b5:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h			; tile 00h
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h
; 9423h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0b6:
	defb 0ffh,000h,004h,0fbh,06ah,0ffh,000h,0ffh			; tile 00h
	defb 076h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h
; 9433h. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_0b8:
	defb 0ffh,0ffh,0dfh,0fbh,0ffh,0ffh,0feh,0dfh			; tile 00h
	defb 0ffh,0dfh,0ffh,0fdh,0ffh,0ffh,0dfh,0ffh			; tile 01h
	defb 0ffh,0dfh,0ffh,0f9h,0f9h,0ffh,0bfh,0ffh			; tile 02h
	defb 0ffh,0bfh,0ffh,0f7h,0f7h,0ffh,0beh,0ffh			; tile 03h
	defb 0ffh,0feh,0ffh,0ffh,0fbh,0cfh,0dfh,0ffh			; tile 04h
; 945Bh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_0bd:
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,0efh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 01h
; 946Bh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0bf:
	defb 0ffh,000h,0feh,001h,0ffh,000h,0ffh,000h			; tile 00h
	defb 08bh,054h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,000h,0fdh,002h,0ffh,000h,0ffh,000h			; tile 01h
	defb 0f7h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,000h,0f9h,006h,0f9h,006h,0f7h,008h			; tile 02h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0bfh,000h
	defb 0ffh,000h,0efh,010h,0d7h,028h,0efh,010h			; tile 03h
	defb 0ffh,000h,0feh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0e7h,000h,09bh,024h			; tile 04h
	defb 0f7h,008h,0f9h,006h,0bfh,040h,0ffh,000h
; 94BBh. 24 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0c4:
	defb 0c3h,0d0h,0c3h,0d0h,093h,090h,08bh,099h			; tile 00h
	defb 083h,090h,0c3h,0d0h,053h,0d0h,083h,090h
	defb 043h,0d0h,083h,090h,083h,092h,0c7h,0d4h			; tile 01h
	defb 043h,0d0h,0e3h,0f0h,0a3h,0b0h,083h,090h
	defb 0c3h,0d0h,043h,0d0h,067h,0f4h,0e3h,0f0h			; tile 02h
	defb 043h,0d0h,093h,090h,083h,091h,003h,090h
	defb 043h,0d0h,0a3h,0b1h,083h,090h,083h,090h			; tile 03h
	defb 0c3h,0d0h,0c3h,0d0h,0a3h,0b0h,083h,090h
	defb 0c0h,009h,0c1h,089h,0c9h,009h,0c2h,00bh			; tile 04h
	defb 0c7h,00fh,0e6h,02fh,0c2h,00bh,0c3h,00bh
	defb 0c1h,009h,0cah,00bh,0c3h,00bh,0c1h,009h			; tile 05h
	defb 0d1h,099h,0d9h,019h,0c3h,00bh,0c3h,00bh
	defb 0c1h,009h,0c5h,00dh,0c3h,00bh,0c3h,00bh			; tile 06h
	defb 0c1h,009h,0c1h,009h,0c5h,08dh,0c2h,00bh
	defb 0c1h,009h,0c5h,00dh,0c7h,00fh,0c2h,00bh			; tile 07h
	defb 0e3h,02bh,0e1h,069h,0c1h,009h,0c2h,00bh
	defb 0c0h,00bh,0c2h,00dh,0c6h,009h,0c4h,019h			; tile 08h
	defb 0d0h,029h,0f0h,009h,0e0h,009h,0c0h,009h
	defb 003h,0d0h,043h,0b0h,063h,090h,023h,098h			; tile 09h
	defb 00bh,094h,00fh,090h,007h,090h,003h,090h
	defb 04ch,0ffh,070h,0f0h,0e4h,0f4h,060h,0dfh			; tile 0Ah
	defb 048h,0d4h,0eeh,0f0h,087h,090h,0c3h,0d0h
	defb 050h,0ffh,05eh,05dh,03eh,03fh,00fh,0fbh			; tile 0Bh
	defb 055h,06dh,070h,009h,0e8h,009h,0c0h,009h
	defb 0c0h,009h,0c0h,009h,0c0h,009h,0c0h,009h			; tile 0Ch
	defb 0c0h,009h,0c0h,009h,0c0h,009h,0c0h,009h
	defb 003h,090h,003h,090h,003h,090h,003h,090h			; tile 0Dh
	defb 003h,090h,003h,090h,003h,090h,003h,090h
	defb 001h,0ffh,020h,020h,000h,000h,000h,0ffh			; tile 0Eh
	defb 008h,008h,000h,000h,0ffh,010h,0ffh,000h
	defb 000h,0ffh,000h,000h,010h,010h,000h,0ffh			; tile 0Fh
	defb 002h,002h,000h,000h,0ffh,020h,0ffh,000h
	defb 0c0h,009h,0c0h,009h,0e0h,029h,0c0h,009h			; tile 10h
	defb 0c0h,009h,0c4h,00dh,0c0h,009h,0c0h,009h
	defb 0c0h,009h,0c4h,00dh,0c0h,009h,0c2h,00bh			; tile 11h
	defb 0c0h,009h,0c0h,009h,0c0h,049h,0c0h,009h
	defb 0c0h,009h,0c0h,009h,0d0h,019h,0c0h,009h			; tile 12h
	defb 0c0h,009h,0e0h,069h,0c0h,009h,0c2h,00bh
	defb 0c0h,009h,0c0h,009h,0c0h,009h,0c0h,089h			; tile 13h
	defb 0c0h,009h,0c0h,009h,0c8h,009h,0c0h,009h
	defb 003h,090h,013h,090h,003h,090h,003h,090h			; tile 14h
	defb 003h,091h,003h,090h,043h,0d0h,003h,090h
	defb 003h,090h,023h,0b0h,003h,090h,003h,090h			; tile 15h
	defb 007h,094h,003h,090h,003h,090h,003h,090h
	defb 003h,090h,013h,090h,003h,090h,003h,090h			; tile 16h
	defb 00bh,099h,013h,090h,003h,090h,003h,090h
	defb 003h,090h,003h,090h,003h,090h,043h,0d0h			; tile 17h
	defb 003h,090h,003h,090h,003h,091h,003h,090h
; 963Bh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_0df:
	defb 0c3h,0e3h,0c7h,0e7h,0e7h,0f7h,0d7h,0f7h			; tile 00h
; 9643h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_0e0:
	defb 080h,080h,080h,080h,040h,040h,040h,040h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh			; tile 01h
	defb 000h,000h,000h,000h,080h,080h,080h,080h			; tile 02h
; 965Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0e3:
	defb 0ffh,0c0h,0ffh,0c0h,0ffh,0c0h,0ffh,0c0h			; tile 00h
	defb 0f7h,0e0h,0ffh,0e0h,0fbh,0e0h,0f1h,0e0h
; 966Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0e4:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 00h
	defb 0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh
; 967Bh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_0e5:
	defb 0f7h,0f7h,0f8h,017h,0e0h,0f8h,014h,0e0h			; tile 00h
	defb 0f8h,0d4h,0e0h,038h,057h,0e0h,0b8h,057h
	defb 0e3h,0b8h,057h,0e0h,0b8h,057h,0e7h,0b8h
	defb 0efh,0efh,01fh,0e0h,00fh,01fh,020h,00fh			; tile 01h
	defb 01fh,023h,00fh,01ch,0e2h,00fh,01dh,0e2h
	defb 0cfh,01dh,0e2h,00fh,01dh,0e2h,0efh,01dh
	defb 0ffh,0ffh,0ffh,080h,0ffh,0ffh,080h,0ffh			; tile 02h
	defb 0ffh,07fh,080h,0ffh,0ffh,0ffh,000h,0ffh
	defb 0bfh,000h,0ffh,0bfh,000h,0bfh,080h,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh			; tile 03h
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,001h,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh			; tile 04h
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh
	defb 0bfh,000h,0ffh,0bfh,000h,0bfh,080h,000h
	defb 0feh,0feh,0ffh,000h,0feh,0ffh,000h,0feh			; tile 05h
	defb 0ffh,0feh,000h,0ffh,0feh,0feh,001h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,001h,000h
; 970Bh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_0eb:
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh			; tile 00h
; 9713h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_0ec:
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 00h
; 971Bh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0ed:
	defb 0ffh,001h,0ffh,0ffh,001h,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,001h,0ffh,001h,0ffh,0ffh,0ffh,0ffh
	defb 0bfh,000h,0ffh,0ffh,040h,0bfh,0ffh,0ffh			; tile 01h
	defb 0bfh,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh
; 973Bh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_0ef:
	defb 06eh,06ch,07ch,046h,044h,07ch,07eh,07ch			; tile 00h
	defb 07ch,002h,000h,000h,07eh,07ch,07ch,046h
	defb 044h,07ch,06eh,06ch,07ch,002h,000h,000h
; 9753h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0f0:
	defb 080h,07fh,0c0h,03fh,060h,01fh,030h,00fh			; tile 00h
	defb 018h,007h,00ch,003h,006h,001h,003h,000h
	defb 0ffh,000h,0c0h,03fh,06fh,01fh,030h,00fh			; tile 01h
	defb 018h,007h,00ch,003h,006h,001h,003h,000h
; 9773h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0f2:
	defb 001h,001h,0ffh,003h,005h,0fdh,0f9h,00bh			; tile 00h
	defb 0f1h,017h,0e1h,02fh,0c1h,05fh,001h,03fh
	defb 0ffh,001h,0ffh,003h,0fdh,005h,0f9h,00bh			; tile 01h
	defb 0f1h,017h,0e1h,02fh,0c1h,05fh,001h,03fh
; 9793h. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_0f4:
	defb 0ffh,000h,0bbh,033h,0ffh,000h,0bbh,033h			; tile 00h
	defb 0ffh,000h,0bbh,033h,0ffh,000h,0bbh,033h
	defb 000h,0ffh,0ffh,000h,0efh,000h,0e7h,008h			; tile 01h
	defb 0cfh,030h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,002h,0fdh,002h,0ffh,000h,0ffh,010h			; tile 02h
	defb 0dfh,020h,0efh,010h,0ffh,000h,0ffh,000h
	defb 0bfh,0c0h,0bfh,0c0h,0bfh,0c0h,0bfh,0c0h			; tile 03h
	defb 0bfh,0c0h,0bfh,0c0h,0bfh,0c0h,0bfh,0c0h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 04h
	defb 0ffh,003h,0fch,007h,0f8h,00ch,0f1h,018h
	defb 0ffh,000h,0ffh,000h,0fdh,000h,0d8h,000h			; tile 05h
	defb 0ffh,0ffh,000h,0ffh,083h,000h,0cfh,000h
	defb 09fh,0c0h,08fh,0c0h,082h,0c0h,0ffh,0ffh			; tile 06h
	defb 080h,0ffh,0a3h,0c0h,0b7h,0c0h,0bfh,0c0h
	defb 0e7h,030h,0c7h,060h,087h,0c0h,06fh,080h			; tile 07h
	defb 0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0feh,0ffh,080h,081h,086h,0bdh,0beh,0bdh			; tile 08h
	defb 0beh,081h,0beh,081h,0beh,081h,000h,0ffh
	defb 000h,0ffh,0feh,001h,0eeh,001h,0e6h,009h			; tile 09h
	defb 0cfh,030h,0ffh,000h,0ffh,000h,0ffh,000h
; 9833h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_0fe:
	defb 0c7h,000h,000h,0bbh,000h,038h,079h,03ch			; tile 00h
	defb 040h,07ch,0feh,000h,07ch,0feh,000h,07ch
	defb 0d6h,000h,039h,044h,000h,09bh,020h,018h
; 984Bh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_0ff:
	defb 06eh,000h,07ch,046h,000h,07ch,07eh,000h			; tile 00h
	defb 07ch,002h,000h,000h,07eh,000h,07ch,046h
	defb 000h,07ch,06eh,000h,07ch,002h,000h,000h
; 9863h. 12 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_181:
	defb 0a2h,080h,0e6h,0a2h,0cch,0c4h,0c4h,080h			; tile 00h
	defb 0a2h,080h,0e6h,0a2h,0cch,0c4h,080h,080h
	defb 022h,000h,066h,022h,0cch,044h,044h,000h			; tile 01h
	defb 022h,000h,066h,022h,0cch,044h,000h,000h
	defb 022h,0ddh,066h,022h,0cch,044h,044h,000h			; tile 02h
	defb 022h,000h,066h,022h,0cch,044h,000h,000h
	defb 0a2h,0ddh,0e6h,0a2h,0cch,0c4h,0c4h,080h			; tile 03h
	defb 0a2h,080h,0e6h,0a2h,0cch,0c4h,080h,080h
	defb 0ffh,0ffh,066h,022h,0cch,044h,044h,000h			; tile 04h
	defb 022h,000h,066h,022h,0cch,044h,0ffh,000h
	defb 021h,003h,062h,026h,0c5h,04ch,04bh,018h			; tile 05h
	defb 015h,032h,02bh,066h,057h,0cch,0bfh,080h
	defb 0ddh,023h,0bah,066h,075h,0cch,0ebh,018h			; tile 06h
	defb 0d5h,032h,0abh,066h,057h,0cch,0bfh,080h
	defb 0dch,023h,0bah,067h,076h,0cdh,0bah,045h			; tile 07h
	defb 0dch,023h,0bah,067h,076h,0cdh,0feh,001h
	defb 0dch,022h,0bah,066h,076h,0cch,0bah,044h			; tile 08h
	defb 0dch,022h,0bah,066h,076h,0cch,0feh,000h
	defb 0dch,022h,0bah,066h,076h,0cch,0bah,044h			; tile 09h
	defb 0dch,022h,0bah,066h,0bah,000h,0feh,0dch
	defb 0ddh,022h,0bbh,066h,077h,0cch,0bbh,044h			; tile 0Ah
	defb 0ddh,022h,0bbh,066h,0bbh,000h,0ffh,0ddh
	defb 0ddh,022h,0bbh,066h,077h,0cch,0bbh,044h			; tile 0Bh
	defb 0ddh,022h,0bbh,066h,077h,0cch,0ffh,000h
; 9923h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_18d:
	defb 0ffh,0ffh,00fh,00fh,01eh,0ffh,03ch,0ffh			; tile 00h
	defb 078h,0ffh,0f0h,0ffh,0e1h,0ffh,0ffh,000h
	defb 0ffh,0ffh,00fh,00fh,01eh,0ffh,03ch,0ffh			; tile 01h
	defb 078h,0ffh,0f0h,0ffh,0e1h,0ffh,0c3h,0ffh
	defb 0ffh,0ffh,00fh,00fh,01fh,0ffh,03dh,0ffh			; tile 02h
	defb 079h,0ffh,0f1h,0ffh,0e1h,0ffh,0c3h,0ffh
; 9953h. 7 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_190:
	defb 022h,01ch,066h,02ah,0cch,054h,044h,008h			; tile 00h
	defb 022h,00ch,066h,02ah,0cch,044h,000h,011h
	defb 022h,000h,066h,022h,0cch,064h,044h,018h			; tile 01h
	defb 022h,095h,066h,032h,0cch,064h,000h,010h
	defb 022h,000h,066h,033h,0cch,066h,044h,003h			; tile 02h
	defb 022h,004h,066h,02ah,040h,07dh,0ddh,0ffh
	defb 022h,09ch,066h,02ah,0cch,054h,044h,088h			; tile 03h
	defb 022h,04ch,066h,02ah,0cch,044h,000h,051h
	defb 022h,000h,066h,022h,0cch,044h,044h,080h			; tile 04h
	defb 022h,0c8h,066h,03ah,0cch,074h,000h,020h
	defb 023h,000h,067h,022h,0cdh,076h,045h,01ah			; tile 05h
	defb 023h,00ch,066h,033h,0cch,075h,001h,068h
	defb 022h,0dch,066h,032h,0cch,054h,044h,018h			; tile 06h
	defb 022h,00ch,066h,02ah,0cch,044h,000h,01fh
; 99C3h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_197:
	defb 0ffh,087h,0ffh,00fh,0ffh,01fh,0fdh,03fh			; tile 00h
	defb 0fdh,07bh,0fdh,0f3h,0fdh,0e3h,0ffh,0c3h
; 99D3h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_198:
	defb 0f2h,0f2h,000h,066h,03bh,080h,0cch,077h			; tile 00h
	defb 000h,044h,009h,0b2h,022h,004h,0d9h,066h
	defb 022h,099h,0cch,066h,011h,0ffh,000h,000h
	defb 0f3h,0f3h,000h,066h,0bah,001h,0cch,076h			; tile 01h
	defb 001h,044h,028h,093h,022h,004h,0d9h,066h
	defb 022h,099h,0cch,064h,013h,0ffh,000h,000h
	defb 07fh,047h,0f8h,07fh,04fh,0f0h,07fh,05eh			; tile 02h
	defb 0e1h,07fh,07ch,0c3h,07fh,038h,087h,07fh
	defb 030h,08fh,07fh,021h,09eh,07fh,003h,0bch
; 9A1Bh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_19b:
	defb 021h,017h,0c8h,062h,022h,004h,0c5h,044h			; tile 00h
	defb 008h,04ah,009h,010h,014h,010h,023h,02ah
	defb 022h,045h,056h,044h,089h,0beh,080h,001h
	defb 0ddh,001h,022h,0bah,022h,044h,075h,044h			; tile 01h
	defb 088h,0eah,009h,010h,0d4h,010h,023h,0aah
	defb 022h,045h,056h,044h,089h,0beh,080h,001h
; 9A4Bh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_1a0:
	defb 0ffh,07fh,07fh,07fh,07fh,07fh,07fh,07fh			; tile 00h
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh			; tile 01h
; 9A5Bh. 12 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1a2:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 00h
	defb 0ffh,000h,0fdh,002h,0f8h,002h,0fah,002h
	defb 0fah,007h,0fah,007h,0fah,007h,0fah,007h			; tile 01h
	defb 0fah,007h,0fah,007h,0fbh,007h,0fbh,007h
	defb 07fh,000h,07fh,000h,07fh,018h,07fh,038h			; tile 02h
	defb 047h,070h,08fh,0e0h,01fh,0c0h,03fh,080h
	defb 0fah,007h,0f2h,00fh,0e2h,017h,0c2h,027h			; tile 03h
	defb 0cah,007h,0fah,007h,0fah,007h,0fah,007h
	defb 0fah,007h,0f2h,00fh,0e2h,017h,0c2h,027h			; tile 04h
	defb 0cah,007h,0fah,007h,0fbh,007h,0fbh,007h
	defb 0fah,007h,0fah,007h,0fah,007h,0fah,007h			; tile 05h
	defb 0fah,007h,0fah,007h,0fah,007h,0fah,007h
	defb 0fah,007h,0fah,007h,0f8h,003h,0feh,007h			; tile 06h
	defb 0feh,007h,0f9h,006h,0ffh,000h,0fah,007h
	defb 0fah,007h,0fah,007h,0fah,067h,0fah,077h			; tile 07h
	defb 08ah,03bh,0c6h,01fh,0e2h,00fh,0f2h,007h
	defb 0feh,003h,0fah,007h,0fah,007h,0fah,007h			; tile 08h
	defb 0fah,007h,0fah,007h,0fah,007h,0fah,007h
	defb 07fh,000h,03fh,040h,01fh,020h,00fh,010h			; tile 09h
	defb 04fh,000h,07fh,000h,07fh,000h,07fh,000h
	defb 0fah,007h,0fah,007h,0fah,007h,0fah,007h			; tile 0Ah
	defb 0fah,007h,0fah,007h,0fah,0ffh,002h,0ffh
	defb 07fh,000h,07fh,000h,07fh,000h,07fh,000h			; tile 0Bh
	defb 07fh,000h,07fh,000h,07eh,07fh,000h,07eh
; 9B1Bh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_1b0:
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 00h
; 9B23h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_1b1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
; 9B2Bh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_1b2:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
; 9B33h. 9 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1b3:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,000h
	defb 0ffh,000h,0b7h,048h,0fbh,004h,0afh,050h			; tile 01h
	defb 0e7h,018h,0efh,010h,0c6h,039h,000h,000h
	defb 0bfh,040h,0d7h,028h,0f7h,008h,0e5h,01ah			; tile 02h
	defb 0dbh,024h,0efh,010h,0dfh,020h,000h,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0dfh,020h			; tile 03h
	defb 0efh,010h,0e6h,019h,09dh,062h,000h,000h
	defb 0ffh,000h,0ffh,018h,0ffh,03ch,0dbh,03ch			; tile 04h
	defb 0e7h,018h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh			; tile 05h
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh
	defb 0d7h,03ch,0d7h,03ch,0d7h,03ch,0d7h,03ch			; tile 06h
	defb 0d7h,03ch,0d7h,03ch,0ffh,03ch,0ffh,000h
	defb 0d7h,03ch,0d7h,03ch,0d7h,03ch,0d7h,03ch			; tile 07h
	defb 0d7h,03ch,0d7h,03ch,0ffh,03ch,000h,000h
	defb 07fh,081h,07fh,081h,0ffh,0ffh,0ffh,07eh			; tile 08h
	defb 0bfh,042h,0bfh,042h,0ffh,03ch,0d7h,03ch
; 9BC3h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1bc:
	defb 002h,000h,002h,000h,002h,000h,002h,000h			; tile 00h
	defb 001h,000h,001h,000h,001h,000h,001h,000h
	defb 000h,003h,001h,003h,001h,003h,001h,003h			; tile 01h
	defb 001h,003h,001h,003h,001h,003h,001h,003h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,0ffh,000h			; tile 02h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
; 9BF3h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_1bf:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
; 9BFBh. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1c0:
	defb 097h,017h,097h,017h,097h,017h,097h,017h			; tile 00h
	defb 097h,017h,097h,017h,097h,017h,097h,017h
	defb 097h,017h,097h,017h,097h,017h,090h,010h			; tile 01h
	defb 09fh,01fh,080h,000h,080h,000h,0ffh,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 02h
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,000h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,009h,008h			; tile 03h
	defb 0f9h,0f8h,001h,000h,001h,000h,0ffh,000h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h			; tile 04h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,0ffh			; tile 05h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
; 9C5Bh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1c6:
	defb 080h,000h,080h,000h,080h,002h,082h,002h			; tile 00h
	defb 080h,000h,080h,000h,080h,000h,080h,000h
	defb 081h,001h,081h,001h,081h,001h,081h,001h			; tile 01h
	defb 080h,000h,080h,000h,080h,000h,080h,000h
; 9C7Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1c8:
	defb 0d1h,0ceh,0ceh,0d1h,0ddh,0c2h,0dfh,0c0h			; tile 00h
	defb 03eh,001h,01bh,004h,0f3h,00ch,000h,000h
; 9C8Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1c9:
	defb 080h,000h,080h,000h,0c0h,040h,0c0h,040h			; tile 00h
	defb 0a0h,060h,0a0h,060h,090h,070h,090h,070h
; 9C9Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1ca:
	defb 05fh,0c0h,05fh,0c0h,05fh,0c0h,05fh,0c0h			; tile 00h
	defb 06fh,0e0h,06fh,0e0h,06fh,0e0h,06fh,0e0h
; 9CABh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1cb:
	defb 081h,07fh,081h,07fh,081h,07fh,081h,07fh			; tile 00h
	defb 081h,07fh,081h,07fh,081h,07fh,081h,07fh
; 9CBBh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1cc:
	defb 0ffh,0ffh,0ffh,001h,0f7h,009h,0f7h,001h			; tile 00h
	defb 0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h
; 9CCBh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1cd:
	defb 05fh,0c0h,0dfh,0c0h,0dfh,0c0h,0dfh,0c0h			; tile 00h
	defb 0dfh,0c0h,0dfh,0c0h,0dfh,0c0h,0dfh,0c0h
; 9CDBh. 17 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_1d0:
	defb 0ffh,0ffh,000h,0fch,000h,001h,0f5h,008h			; tile 00h
	defb 001h,0f5h,000h,001h,0f9h,000h,003h,0f9h
	defb 000h,003h,0f9h,000h,003h,0f9h,000h,003h
	defb 0f1h,002h,005h,0f1h,002h,005h,0f1h,002h			; tile 01h
	defb 005h,0f1h,002h,005h,0e1h,006h,009h,0e1h
	defb 006h,009h,0e1h,006h,009h,0e1h,006h,009h
	defb 0c1h,00eh,011h,0c1h,00eh,011h,0c1h,00eh			; tile 02h
	defb 011h,0c1h,00eh,011h,081h,01eh,021h,081h
	defb 01eh,021h,081h,01eh,021h,081h,01eh,021h
	defb 001h,03eh,041h,001h,03eh,041h,001h,03eh			; tile 03h
	defb 041h,001h,03eh,041h,001h,07eh,081h,001h
	defb 07eh,081h,001h,07eh,081h,001h,07eh,081h
	defb 015h,00ah,0d5h,015h,00ah,0d1h,001h,01eh			; tile 04h
	defb 081h,001h,01eh,081h,021h,01eh,0a1h,021h
	defb 01eh,0a1h,081h,03eh,001h,001h,03eh,001h
	defb 041h,03eh,081h,041h,03eh,0c1h,001h,07eh			; tile 05h
	defb 081h,001h,07eh,081h,001h,07eh,001h,001h
	defb 07eh,001h,0c1h,03eh,041h,0c1h,03eh,041h
	defb 005h,07ah,085h,005h,07ah,081h,001h,07eh			; tile 06h
	defb 081h,001h,07eh,081h,001h,07eh,081h,000h
	defb 07ch,083h,000h,078h,084h,000h,078h,084h
	defb 001h,078h,085h,001h,078h,085h,001h,070h			; tile 07h
	defb 089h,001h,070h,089h,003h,070h,08bh,003h
	defb 070h,08bh,001h,062h,091h,001h,062h,091h
	defb 005h,062h,095h,005h,062h,095h,041h,006h			; tile 08h
	defb 0e1h,041h,006h,0a1h,009h,046h,0a9h,009h
	defb 046h,0a9h,001h,00eh,0c1h,001h,00eh,0c1h
	defb 0ffh,0ffh,000h,0bfh,040h,000h,0afh,010h			; tile 09h
	defb 040h,0afh,000h,040h,0bfh,000h,040h,0bfh
	defb 000h,040h,0bfh,000h,040h,0ffh,000h,000h
	defb 0feh,001h,003h,0beh,001h,043h,0feh,001h			; tile 0Ah
	defb 003h,0d4h,003h,02bh,0fch,000h,000h,0eah
	defb 000h,014h,093h,000h,06ch,000h,000h,000h
	defb 0ffh,000h,000h,0c3h,022h,01ch,0e3h,012h			; tile 0Bh
	defb 02ch,05eh,062h,081h,0dfh,0c3h,020h,0dfh
	defb 002h,020h,05eh,042h,0a1h,0ffh,0ffh,000h
	defb 0dfh,05fh,020h,0d5h,040h,03fh,0eah,040h			; tile 0Ch
	defb 015h,0ffh,027h,000h,0e7h,064h,018h,0c0h
	defb 055h,02ah,0ffh,03fh,000h,0c0h,000h,000h
	defb 0ffh,0ffh,000h,055h,000h,0ffh,0aah,000h			; tile 0Dh
	defb 055h,0ffh,0e7h,000h,0e7h,024h,018h,000h
	defb 055h,0aah,0ffh,0ffh,000h,000h,000h,000h
	defb 0ffh,0ffh,000h,055h,000h,0ffh,0aah,000h			; tile 0Eh
	defb 055h,0ffh,0e7h,000h,0e7h,024h,018h,000h
	defb 055h,0aah,0ffh,0ffh,000h,001h,001h,000h
	defb 0ffh,0ffh,000h,055h,000h,0ffh,0aah,000h			; tile 0Fh
	defb 055h,0ffh,0e7h,000h,0e7h,024h,018h,000h
	defb 055h,0aah,0ffh,0ffh,000h,040h,000h,000h
	defb 0fdh,0fdh,002h,055h,001h,0feh,0abh,001h			; tile 10h
	defb 054h,0ffh,0e7h,000h,0e5h,025h,01ah,001h
	defb 055h,0aah,0feh,0feh,000h,000h,000h,000h
; 9E73h. 8 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_1e1:
	defb 0ffh,0ffh,000h,080h,000h,07fh,090h,000h			; tile 00h
	defb 07fh,080h,000h,06fh,080h,040h,07fh,080h
	defb 040h,07fh,080h,040h,07fh,080h,040h,07fh
	defb 0c0h,078h,00fh,0c0h,078h,00fh,0c0h,078h			; tile 01h
	defb 00fh,0c0h,078h,00fh,0a0h,03ch,007h,0a0h
	defb 03ch,007h,0a0h,03ch,007h,0a0h,03ch,007h
	defb 090h,01eh,003h,090h,01eh,003h,090h,01eh			; tile 02h
	defb 003h,090h,01eh,003h,088h,00fh,001h,088h
	defb 00fh,001h,088h,00fh,001h,088h,00fh,001h
	defb 084h,007h,001h,084h,007h,001h,084h,007h			; tile 03h
	defb 001h,084h,007h,001h,082h,003h,001h,082h
	defb 003h,001h,082h,003h,001h,082h,003h,001h
	defb 090h,010h,010h,090h,010h,000h,080h,000h			; tile 04h
	defb 000h,080h,000h,000h,0c0h,040h,020h,0c0h
	defb 040h,020h,0c0h,040h,020h,0c0h,040h,020h
	defb 0a0h,020h,010h,0a0h,020h,010h,0a0h,020h			; tile 05h
	defb 010h,0a0h,020h,010h,092h,012h,00ah,092h
	defb 012h,008h,090h,010h,008h,090h,010h,008h
	defb 088h,008h,004h,088h,008h,004h,088h,008h			; tile 06h
	defb 004h,088h,008h,004h,084h,004h,002h,084h
	defb 004h,002h,094h,014h,012h,094h,014h,002h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,000h			; tile 07h
	defb 000h,0ffh,0f3h,0f3h,000h,000h,000h,000h
	defb 000h,000h,000h,02ch,0d3h,000h,028h,028h
; 9F33h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_1eb:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,087h,0cfh,0ffh			; tile 00h
	defb 003h,08fh,0b7h,043h,08bh,0b7h,047h,08bh
	defb 0b7h,0c7h,089h,0b7h,0c7h,089h,087h,0f7h
	defb 088h,097h,0e7h,088h,097h,0e7h,088h,097h			; tile 01h
	defb 0e7h,00ch,013h,0e3h,004h,01bh,0e3h,088h
	defb 087h,0f7h,0f8h,087h,087h,008h,0b7h,0c7h
	defb 08fh,0b7h,040h,08fh,0b7h,040h,0cfh,016h			; tile 02h
	defb 020h,0ffh,00ch,000h,0ffh,078h,000h,0ffh
	defb 0f0h,000h,0ffh,0e1h,000h,0ffh,0ffh,0ffh
; 9F7Bh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_1ee:
	defb 000h,000h,0ffh,07fh,080h,000h,0bfh,0c1h			; tile 00h
	defb 001h,001h,081h,07fh,081h,001h,07fh,0a9h
	defb 001h,07fh,081h,029h,07fh,081h,001h,07fh
; 9F93h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_1e9:
	defb 0ffh,00fh,0f0h,008h,01fh,0e7h,00bh,01ch			; tile 00h
	defb 0e7h,08bh,09ch,067h,088h,09fh,067h,08bh
	defb 09ch,067h,088h,09fh,067h,08fh,09fh,060h
	defb 0ffh,0f0h,00fh,010h,0f8h,0e7h,0d0h,038h			; tile 01h
	defb 0e7h,0d1h,039h,0e6h,011h,0f9h,0e6h,0d1h
	defb 039h,0e6h,011h,0f9h,0e6h,0f1h,0f9h,006h
; 9FC3h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_1f0:
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh			; tile 00h
; 9FCBh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_1f1:
	defb 040h,040h,040h,040h,040h,040h,040h,040h			; tile 00h
; 9FD3h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1f2:
	defb 0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h			; tile 00h
	defb 0ffh,001h,0f7h,009h,0f7h,001h,001h,001h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 01h
	defb 0feh,000h,0fah,004h,0fah,000h,000h,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 02h
	defb 0ffh,000h,0dfh,020h,0dfh,000h,000h,000h
; A003h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1f5:
	defb 0bfh,040h,0bfh,040h,0bfh,040h,0bfh,040h			; tile 00h
	defb 0bfh,040h,0bfh,050h,0afh,040h,000h,000h
; A013h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_1f6:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 00h
	defb 0ffh,000h,000h,000h,0ffh,000h,0ffh,0ffh
; A023h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_281:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 0ffh,07fh,03fh,01fh,00fh,007h,003h,001h			; tile 02h
; A03Bh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_284:
	defb 03fh,040h,03fh,040h,03fh,040h,03fh,040h			; tile 00h
	defb 03fh,040h,03fh,040h,03fh,040h,03fh,040h
	defb 080h,000h,080h,07fh,0ffh,000h,0ffh,000h			; tile 01h
	defb 080h,000h,080h,07fh,0ffh,000h,0ffh,000h
; A05Bh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_286:
	defb 07fh,040h,07fh,040h,07fh,040h,07fh,040h			; tile 00h
	defb 07fh,040h,07fh,040h,07fh,040h,07fh,040h
	defb 000h,07fh,07fh,07fh,07fh,040h,07fh,040h			; tile 01h
	defb 000h,07fh,07fh,07fh,07fh,040h,07fh,040h
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h			; tile 02h
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h
; A08Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_289:
	defb 0ffh,0ffh,0dbh,0b6h,0ffh,0ffh,0dbh,0b6h			; tile 00h
	defb 0ffh,0ffh,0dbh,0b6h,0ffh,0ffh,0dbh,0b6h
; A09Bh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_28a:
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh,0ffh			; tile 00h
; A0A3h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_290:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,0ffh,000h,000h,000h,0ffh,0ffh
; A0B3h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_291:
	defb 00fh,0ffh,00fh,0ffh,008h,00fh,0ffh,00bh			; tile 00h
	defb 00ch,0ffh,0cbh,0cch,0ffh,04bh,04ch,0ffh
	defb 048h,04fh,0ffh,04bh,04ch,0ffh,04fh,04fh
	defb 0f0h,0ffh,0f0h,0f7h,018h,0f0h,0f7h,0f8h			; tile 01h
	defb 010h,0f7h,0fbh,013h,0f7h,0fah,012h,0f7h
	defb 01ah,0f2h,0f7h,0fah,012h,0f7h,0fah,0f2h
; A0E3h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_2f0:
	defb 07fh,07fh,03fh,03fh,01fh,01fh,04fh,00fh			; tile 00h
	defb 067h,007h,073h,003h,079h,001h,07ch,001h
; A0F3h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_b2_2f1:
	defb 0ffh,001h,0feh,0ffh,003h,0fch,0ffh,005h			; tile 00h
	defb 0f8h,0fdh,00bh,0f0h,0f9h,017h,0e0h,0f1h
	defb 02fh,0c0h,0e1h,05fh,080h,041h,03fh,000h
; A10Bh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_2f2:
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 00h
	defb 001h,003h,001h,003h,001h,003h,001h,003h
; A11Bh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_b2_2ee:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 00h
; A123h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_2ef:
	defb 0ffh,000h,0ffh,000h,0ffh,020h,0dfh,020h			; tile 00h
	defb 0ffh,000h,0fdh,004h,0f9h,002h,0ffh,000h
; A133h. 12 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_2f3:
	defb 080h,0ffh,083h,0c0h,08fh,0c0h,09fh,0c0h			; tile 00h
	defb 09fh,0c0h,0bfh,0c0h,09fh,0c0h,0bfh,0c0h
	defb 0bfh,0c0h,0bfh,0c0h,0bfh,0c0h,0bfh,0c0h			; tile 01h
	defb 0bfh,0c0h,0bfh,0c0h,0bfh,0c0h,0bfh,0c0h
	defb 09fh,0c0h,08fh,0c0h,082h,0c0h,0ffh,0ffh			; tile 02h
	defb 080h,0ffh,0a3h,0c0h,0b7h,0c0h,0bfh,0c0h
	defb 0e7h,030h,0c7h,060h,087h,0c0h,06fh,080h			; tile 03h
	defb 0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0fdh,000h,0d8h,000h			; tile 04h
	defb 0ffh,0ffh,000h,0ffh,083h,000h,0dfh,000h
	defb 000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 05h
	defb 0ffh,002h,0fdh,022h,0efh,050h,0dfh,020h
	defb 0ffh,000h,0c3h,000h,0b9h,03ch,0c7h,04ah			; tile 06h
	defb 0cdh,054h,099h,028h,0b1h,052h,0c3h,03ch
	defb 0bfh,0c0h,0bfh,0c0h,0b7h,0c0h,0a5h,0c0h			; tile 07h
	defb 0ffh,0ffh,0c0h,080h,0bfh,0c0h,0ffh,0ffh
	defb 0ffh,000h,0fbh,000h,0fbh,000h,0d3h,000h			; tile 08h
	defb 0ffh,0ffh,000h,000h,0ffh,000h,0ffh,0ffh
	defb 0ffh,000h,0ffh,000h,07dh,000h,055h,000h			; tile 09h
	defb 0ffh,0ffh,000h,000h,0ffh,000h,0ffh,0ffh
	defb 01fh,008h,01fh,008h,01fh,008h,01fh,00fh			; tile 0Ah
	defb 00ch,007h,00fh,004h,00fh,004h,00fh,004h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 0Bh
	defb 0ffh,003h,0fch,007h,0f8h,00ch,0f1h,018h
; A1F3h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_b2_2ff:
	defb 0ffh,000h,0dfh,020h,09fh,060h,001h,0feh			; tile 00h
	defb 0ffh,000h,0ffh,0eah,0ffh,000h,0ffh,0f6h
; A203h. Tile list: slot 0 of zanzibar_rear, prison_escape; record 4 of tower_rear.
; 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends
; it. draw_list draws them.
tile_list_zanzibar_rear_slot_0:
	defb 001h,00bh,001h			; 1 tiles, 1 bitplane, cell 0/1
	defw tiles_zanzibar_rear_001
	defb 002h,016h,004h			; 2 tiles, 1 bitplane, cell 0/4
	defw tiles_zanzibar_rear_004
	defb 045h,00bh,006h			; 5 tiles, 2 bitplanes, cell 0/6
	defw tiles_zanzibar_rear_006
	defb 003h,010h,011h			; 3 tiles, 1 bitplane, cell 0/17
	defw tiles_zanzibar_rear_011
	defb 043h,010h,014h			; 3 tiles, 2 bitplanes, cell 0/20
	defw tiles_zanzibar_rear_014
	defb 042h,00bh,01eh			; 2 tiles, 2 bitplanes, cell 0/30
	defw tiles_zanzibar_rear_01e
	defb 04bh,000h,020h			; 11 tiles, 2 bitplanes, cell 1/0
	defw tiles_zanzibar_rear_020
	defb 043h,016h,030h			; 3 tiles, 2 bitplanes, cell 1/16
	defw tiles_zanzibar_rear_030
	defb 044h,001h,033h			; 4 tiles, 2 bitplanes, cell 1/19
	defw tiles_zanzibar_rear_033
	defb 042h,000h,037h			; 2 tiles, 2 bitplanes, cell 1/23
	defw tiles_zanzibar_rear_037
	defb 092h,010h,039h			; 18 tiles, 3 bitplanes, cell 1/25
	defw tiles_zanzibar_rear_039
	defb 045h,00bh,051h			; 5 tiles, 2 bitplanes, cell 2/17
	defw tiles_zanzibar_rear_051
	defb 046h,002h,056h			; 6 tiles, 2 bitplanes, cell 2/22
	defw tiles_zanzibar_rear_056
	defb 046h,000h,05ch			; 6 tiles, 2 bitplanes, cell 2/28
	defw tiles_zanzibar_rear_05c
	defb 043h,011h,062h			; 3 tiles, 2 bitplanes, cell 3/2
	defw tiles_zanzibar_rear_062
	defb 046h,003h,065h			; 6 tiles, 2 bitplanes, cell 3/5
	defw tiles_zanzibar_rear_065
	defb 089h,00bh,06bh			; 9 tiles, 3 bitplanes, cell 3/11
	defw tiles_zanzibar_rear_06b
	defb 042h,004h,075h			; 2 tiles, 2 bitplanes, cell 3/21
	defw tiles_zanzibar_rear_075
	defb 041h,00dh,077h			; 1 tiles, 2 bitplanes, cell 3/23
	defw tiles_zanzibar_rear_077
	defb 044h,00bh,07bh			; 4 tiles, 2 bitplanes, cell 3/27
	defw tiles_zanzibar_rear_07b
	defb 082h,00fh,078h			; 2 tiles, 3 bitplanes, cell 3/24
	defw tiles_zanzibar_rear_078
	defb 042h,004h,04eh			; 2 tiles, 2 bitplanes, cell 2/14
	defw tiles_zanzibar_rear_04e
	defb 042h,001h,002h			; 2 tiles, 2 bitplanes, cell 0/2
	defw tiles_zanzibar_rear_002
	defb 041h,00dh,07ah			; 1 tiles, 2 bitplanes, cell 3/26
	defw tiles_zanzibar_rear_07a
	defb 0ffh
; A27Ch. Tile list: slot 1 of zanzibar_rear, prison_escape; record 1 of tower_rear.
; 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends
; it. draw_list draws them.
tile_list_zanzibar_rear_slot_1:
	defb 006h,015h,081h			; 6 tiles, 1 bitplane, cell 4/1
	defw tiles_zanzibar_rear_081
	defb 04fh,015h,087h			; 15 tiles, 2 bitplanes, cell 4/7
	defw tiles_zanzibar_rear_087
	defb 044h,011h,096h			; 4 tiles, 2 bitplanes, cell 4/22
	defw tiles_zanzibar_rear_096
	defb 042h,015h,09ah			; 2 tiles, 2 bitplanes, cell 4/26
	defw tiles_zanzibar_rear_09a
	defb 086h,015h,09ch			; 6 tiles, 3 bitplanes, cell 4/28
	defw tiles_zanzibar_rear_09c
	defb 001h,015h,0a4h			; 1 tiles, 1 bitplane, cell 5/4
	defw tiles_zanzibar_rear_0a4
	defb 003h,00dh,0a5h			; 3 tiles, 1 bitplane, cell 5/5
	defw tiles_zanzibar_rear_0a5
	defb 002h,003h,0a8h			; 2 tiles, 1 bitplane, cell 5/8
	defw tiles_zanzibar_rear_0a8
	defb 001h,00bh,0aah			; 1 tiles, 1 bitplane, cell 5/10
	defw tiles_zanzibar_rear_0aa
	defb 057h,003h,0abh			; 23 tiles, 2 bitplanes, cell 5/11
	defw tiles_zanzibar_rear_0ab
	defb 045h,011h,0c2h			; 5 tiles, 2 bitplanes, cell 6/2
	defw tiles_zanzibar_rear_0c2
	defb 042h,015h,0c7h			; 2 tiles, 2 bitplanes, cell 6/7
	defw tiles_zanzibar_rear_0c7
	defb 041h,00dh,0c9h			; 1 tiles, 2 bitplanes, cell 6/9
	defw tiles_zanzibar_rear_0c9
	defb 051h,002h,0cah			; 17 tiles, 2 bitplanes, cell 6/10
	defw tiles_zanzibar_rear_0ca
	defb 046h,009h,0d5h			; 6 tiles, 2 bitplanes, cell 6/21
	defw tiles_zanzibar_rear_0d5
	defb 041h,00fh,0dbh			; 1 tiles, 2 bitplanes, cell 6/27
	defw tiles_zanzibar_rear_0db
	defb 08ah,011h,0e1h			; 10 tiles, 3 bitplanes, cell 7/1
	defw tiles_zanzibar_rear_0e1
	defb 08ah,00dh,0ebh			; 10 tiles, 3 bitplanes, cell 7/11
	defw tiles_zanzibar_rear_0eb
	defb 086h,00fh,0f6h			; 6 tiles, 3 bitplanes, cell 7/22
	defw tiles_zanzibar_rear_0f6
	defb 082h,003h,0fch			; 2 tiles, 3 bitplanes, cell 7/28
	defw tiles_zanzibar_rear_0fc
	defb 041h,015h,0e0h			; 1 tiles, 2 bitplanes, cell 7/0
	defw tiles_zanzibar_rear_0e0
	defb 042h,011h,0feh			; 2 tiles, 2 bitplanes, cell 7/30
	defw tiles_zanzibar_rear_0fe
	defb 0ffh
; A2EBh. Tile list: slot 2 of zanzibar_rear, prison_escape. 5-byte records (flags and
; tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_rear_slot_2:
	defb 00ah,019h,001h			; 10 tiles, 1 bitplane, cell 0/1
	defw tiles_zanzibar_rear_101
	defb 002h,00eh,00bh			; 2 tiles, 1 bitplane, cell 0/11
	defw tiles_zanzibar_rear_10b
	defb 04dh,00fh,00dh			; 13 tiles, 2 bitplanes, cell 0/13
	defw tiles_zanzibar_rear_10d
	defb 044h,00ch,01ah			; 4 tiles, 2 bitplanes, cell 0/26
	defw tiles_zanzibar_rear_11a
	defb 041h,00fh,01eh			; 1 tiles, 2 bitplanes, cell 0/30
	defw tiles_zanzibar_rear_11e
	defb 044h,005h,020h			; 4 tiles, 2 bitplanes, cell 1/0
	defw tiles_zanzibar_rear_120
	defb 043h,013h,024h			; 3 tiles, 2 bitplanes, cell 1/4
	defw tiles_zanzibar_rear_124
	defb 044h,00dh,027h			; 4 tiles, 2 bitplanes, cell 1/7
	defw tiles_zanzibar_rear_127
	defb 041h,014h,02bh			; 1 tiles, 2 bitplanes, cell 1/11
	defw tiles_zanzibar_rear_12b
	defb 082h,014h,02ch			; 2 tiles, 3 bitplanes, cell 1/12
	defw tiles_zanzibar_rear_12c
	defb 001h,00dh,030h			; 1 tiles, 1 bitplane, cell 1/16
	defw tiles_zanzibar_rear_130
	defb 001h,015h,031h			; 1 tiles, 1 bitplane, cell 1/17
	defw tiles_zanzibar_rear_131
	defb 043h,019h,032h			; 3 tiles, 2 bitplanes, cell 1/18
	defw tiles_zanzibar_rear_132
	defb 041h,00eh,035h			; 1 tiles, 2 bitplanes, cell 1/21
	defw tiles_zanzibar_rear_135
	defb 042h,006h,036h			; 2 tiles, 2 bitplanes, cell 1/22
	defw tiles_zanzibar_rear_136
	defb 042h,007h,038h			; 2 tiles, 2 bitplanes, cell 1/24
	defw tiles_zanzibar_rear_138
	defb 044h,008h,03ah			; 4 tiles, 2 bitplanes, cell 1/26
	defw tiles_zanzibar_rear_13a
	defb 098h,006h,040h			; 24 tiles, 3 bitplanes, cell 2/0
	defw tiles_zanzibar_rear_140
	defb 081h,00eh,058h			; 1 tiles, 3 bitplanes, cell 2/24
	defw tiles_zanzibar_rear_158
	defb 0ffh
; A34Bh. Tile list: slot 3 of zanzibar_rear, prison_escape. 5-byte records (flags and
; tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_rear_slot_3:
	defb 00bh,01bh,081h			; 11 tiles, 1 bitplane, cell 4/1
	defw tiles_zanzibar_rear_181
	defb 001h,017h,08ch			; 1 tiles, 1 bitplane, cell 4/12
	defw tiles_zanzibar_rear_18c
	defb 001h,00bh,08dh			; 1 tiles, 1 bitplane, cell 4/13
	defw tiles_zanzibar_rear_18d
	defb 043h,008h,090h			; 3 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_rear_190
	defb 042h,01bh,093h			; 2 tiles, 2 bitplanes, cell 4/19
	defw tiles_zanzibar_rear_193
	defb 082h,008h,095h			; 2 tiles, 3 bitplanes, cell 4/21
	defw tiles_zanzibar_rear_195
	defb 001h,01bh,0a3h			; 1 tiles, 1 bitplane, cell 5/3
	defw tiles_zanzibar_rear_1a3
	defb 045h,008h,0a4h			; 5 tiles, 2 bitplanes, cell 5/4
	defw tiles_zanzibar_rear_1a4
	defb 041h,00ah,0a9h			; 1 tiles, 2 bitplanes, cell 5/9
	defw tiles_zanzibar_rear_1a9
	defb 041h,017h,0aah			; 1 tiles, 2 bitplanes, cell 5/10
	defw tiles_zanzibar_rear_1aa
	defb 041h,01ah,0abh			; 1 tiles, 2 bitplanes, cell 5/11
	defw tiles_zanzibar_rear_1ab
	defb 098h,01ah,0ach			; 24 tiles, 3 bitplanes, cell 5/12
	defw tiles_zanzibar_rear_1ac
	defb 08ah,007h,0c4h			; 10 tiles, 3 bitplanes, cell 6/4
	defw tiles_zanzibar_rear_1c4
	defb 0ffh
; A38Dh. Tile list: slot 4 of zanzibar_rear, prison_escape. 5-byte records (flags and
; tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_rear_slot_4:
	defb 001h,007h,001h			; 1 tiles, 1 bitplane, cell 0/1
	defw tiles_zanzibar_rear_201
	defb 042h,007h,002h			; 2 tiles, 2 bitplanes, cell 0/2
	defw tiles_zanzibar_rear_202
	defb 0ffh
; A398h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_001:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
; A3A0h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_004:
	defb 002h,010h,000h,045h,000h,020h,002h,040h			; tile 00h
	defb 000h,020h,008h,000h,004h,020h,000h,000h			; tile 01h
; A3B0h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_006:
	defb 000h,054h,054h,05eh,01eh,0beh,02ah,0abh			; tile 00h
	defb 0a3h,0f7h,055h,05dh,054h,0feh,0bah,0bah
	defb 000h,054h,054h,05eh,01ah,0bah,028h,0a8h			; tile 01h
	defb 0a0h,0f4h,054h,05ch,008h,008h,000h,000h
	defb 000h,000h,000h,000h,004h,00ch,042h,0c2h			; tile 02h
	defb 000h,010h,041h,043h,008h,018h,000h,000h
	defb 0a5h,0a7h,000h,000h,012h,012h,0c0h,0c0h			; tile 03h
	defb 010h,010h,028h,03ah,002h,002h,060h,060h
	defb 000h,000h,010h,030h,086h,086h,020h,030h			; tile 04h
	defb 009h,00bh,030h,070h,006h,006h,000h,000h
; A400h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_011:
	defb 000h,0a2h,0c0h,0e4h,0f0h,0f9h,0fch,0feh			; tile 00h
	defb 000h,010h,000h,042h,000h,000h,004h,000h			; tile 01h
	defb 009h,001h,02bh,081h,001h,000h,004h,080h			; tile 02h
; A418h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_014:
	defb 000h,000h,000h,000h,0d3h,000h,0ffh,002h			; tile 00h
	defb 0ffh,000h,0ffh,040h,0ffh,001h,0ffh,000h
	defb 002h,000h,020h,000h,001h,000h,0e3h,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,020h,0ffh,004h
	defb 0ffh,000h,0ffh,008h,0ffh,000h,0ffh,001h			; tile 02h
	defb 0ffh,040h,0bfh,000h,0ffh,002h,0ffh,000h
; A448h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_01e:
	defb 07fh,044h,03fh,032h,0efh,009h,07fh,08ch			; tile 00h
	defb 0bfh,0c4h,0ffh,022h,07fh,092h,0bfh,040h
	defb 040h,000h,0c2h,002h,084h,004h,000h,000h			; tile 01h
	defb 080h,000h,088h,008h,090h,010h,010h,090h
; A468h. 11 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_020:
	defb 0e8h,0c8h,093h,093h,0b7h,0b7h,0f7h,0f7h			; tile 00h
	defb 0ffh,0ffh,0efh,0ffh,043h,0cfh,008h,041h
	defb 067h,023h,039h,039h,09dh,09dh,0dfh,0dfh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ddh,0ffh,00ch,0c9h
	defb 023h,023h,039h,039h,09fh,09dh,0feh,0deh			; tile 02h
	defb 0fch,0feh,0f4h,0fch,0d4h,0e4h,080h,0c0h
	defb 0ffh,0ffh,0feh,0ffh,0feh,0ffh,0fah,0feh			; tile 03h
	defb 0fdh,0f8h,0f4h,0f8h,0f0h,0f8h,0e8h,0f0h
	defb 0fah,0fbh,07eh,01eh,0fch,07ch,0feh,083h			; tile 04h
	defb 09eh,01fh,03eh,03eh,07eh,07fh,07dh,07eh
	defb 0feh,0ffh,07eh,01eh,0fch,07eh,0f8h,0fch			; tile 05h
	defb 0f8h,03ch,07eh,00ch,0fch,03fh,0fch,0feh
	defb 078h,07ch,03ch,03ch,0fch,0beh,0feh,0feh			; tile 06h
	defb 0fch,0feh,0f0h,0f8h,0f0h,0f8h,0c0h,0e0h
	defb 023h,023h,039h,039h,00fh,01dh,00fh,00fh			; tile 07h
	defb 007h,00fh,007h,007h,001h,003h,000h,001h
	defb 0e9h,0c9h,09dh,09dh,0bdh,0bdh,0ffh,0ffh			; tile 08h
	defb 0f3h,0f7h,0e1h,0f2h,0a0h,0c0h,080h,080h
	defb 0ffh,0ffh,07fh,01fh,0ffh,07eh,0feh,0ffh			; tile 09h
	defb 0feh,03eh,07fh,00fh,0feh,03fh,0feh,0feh
	defb 000h,000h,000h,000h,008h,000h,040h,000h			; tile 0Ah
	defb 028h,000h,020h,080h,020h,080h,000h,0c0h
; A518h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_030:
	defb 000h,0ffh,007h,0fch,010h,0f0h,0e2h,020h			; tile 00h
	defb 000h,000h,040h,000h,004h,000h,000h,000h
	defb 000h,0ffh,080h,0ffh,031h,00ch,008h,000h			; tile 01h
	defb 000h,000h,040h,000h,002h,000h,000h,000h
	defb 000h,0ffh,000h,0ffh,0c0h,07fh,019h,006h			; tile 02h
	defb 002h,000h,008h,000h,040h,000h,000h,000h
; A548h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_033:
	defb 060h,03fh,068h,03fh,040h,03fh,010h,07fh			; tile 00h
	defb 010h,07fh,0d8h,07fh,088h,07fh,0a0h,07fh
	defb 060h,01fh,024h,01bh,020h,01fh,02ah,017h			; tile 01h
	defb 010h,00fh,01ch,00fh,020h,01fh,022h,01dh
	defb 0c2h,07fh,080h,07fh,0c0h,03fh,0c0h,03fh			; tile 02h
	defb 041h,03fh,060h,01fh,030h,00fh,030h,00fh
	defb 040h,03fh,04ch,033h,03ah,017h,038h,007h			; tile 03h
	defb 035h,00bh,010h,00fh,000h,01fh,010h,01fh
; A588h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_037:
	defb 0eeh,0cch,0bbh,08eh,008h,006h,074h,073h			; tile 00h
	defb 0feh,01dh,012h,00fh,0e9h,0e7h,018h,0f7h
	defb 079h,000h,0f8h,098h,078h,0b0h,030h,0e0h			; tile 01h
	defb 07bh,0e3h,0f7h,046h,0ebh,0cch,052h,09ch
; A5A8h. 18 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_039:
	defb 0cch,0cch,0ffh,0cah,0dbh,0fbh,020h,020h			; tile 00h
	defb 031h,081h,001h,011h,0c4h,000h,000h,0e1h
	defb 000h,000h,0f0h,000h,000h,0fch,000h,000h
	defb 008h,008h,0ech,065h,064h,0f4h,0c0h,0c0h			; tile 01h
	defb 0cah,000h,080h,0c2h,080h,0b0h,0b8h,010h
	defb 090h,0f0h,0e9h,0e0h,0e0h,081h,080h,0c0h
	defb 0a4h,060h,066h,021h,060h,067h,009h,040h			; tile 02h
	defb 04dh,082h,040h,04bh,0c0h,040h,04ah,0e8h
	defb 008h,00ch,0ffh,000h,003h,0feh,000h,000h
	defb 001h,0a0h,0e0h,064h,060h,0e0h,050h,040h			; tile 03h
	defb 0c0h,000h,080h,0c0h,001h,078h,078h,001h
	defb 084h,0fch,0c1h,0c2h,0c2h,093h,080h,080h
	defb 001h,0e0h,0e0h,040h,0c0h,0d0h,085h,080h			; tile 04h
	defb 080h,001h,080h,0c0h,080h,0e0h,0feh,000h
	defb 080h,0e0h,008h,000h,0c0h,080h,080h,080h
	defb 01ch,03fh,0ffh,019h,03fh,07fh,008h,000h			; tile 05h
	defb 02eh,000h,008h,02ch,024h,024h,02ch,002h
	defb 000h,008h,000h,000h,008h,048h,008h,008h
	defb 00ch,00ch,0ffh,009h,04bh,0efh,000h,000h			; tile 06h
	defb 067h,009h,001h,023h,020h,020h,022h,080h
	defb 000h,002h,012h,002h,002h,000h,000h,000h
	defb 0feh,001h,001h,0feh,000h,01eh,0e0h,003h			; tile 07h
	defb 03fh,0f8h,001h,047h,0e4h,000h,003h,0d9h
	defb 003h,003h,0fdh,001h,00fh,0f0h,007h,00fh
	defb 0feh,001h,001h,0feh,000h,000h,0feh,001h			; tile 08h
	defb 00fh,0f8h,001h,007h,0f0h,000h,001h,0fch
	defb 000h,000h,0ffh,001h,001h,0f0h,007h,00fh
	defb 03fh,000h,0c0h,0bfh,0c0h,0c0h,0ffh,080h			; tile 09h
	defb 080h,0c7h,0d0h,0f8h,0bfh,0a0h,0e0h,04fh
	defb 040h,0c0h,083h,0c0h,0c0h,061h,060h,0e0h
	defb 0ffh,000h,000h,0fbh,000h,000h,0cbh,005h			; tile 0Ah
	defb 000h,02fh,020h,020h,09fh,086h,0c0h,02fh
	defb 014h,080h,01fh,028h,080h,01fh,028h,080h
	defb 000h,000h,0ffh,01eh,028h,080h,03bh,040h			; tile 0Bh
	defb 080h,07eh,018h,000h,03fh,050h,000h,031h
	defb 01ch,080h,031h,010h,080h,01fh,000h,0e0h
	defb 01fh,008h,0c0h,03fh,018h,080h,01fh,00dh			; tile 0Ch
	defb 080h,05fh,044h,0c0h,01eh,002h,0c2h,001h
	defb 002h,0c0h,007h,007h,0e7h,008h,008h,0ffh
	defb 0ffh,040h,000h,0beh,001h,000h,05eh,034h			; tile 0Dh
	defb 000h,0afh,098h,080h,01bh,000h,080h,003h
	defb 000h,0c0h,001h,001h,0f5h,003h,003h,0ffh
	defb 0ffh,000h,000h,0ffh,000h,000h,0efh,040h			; tile 0Eh
	defb 000h,08ch,088h,000h,093h,013h,013h,0feh
	defb 0feh,0ffh,0a4h,0a4h,0ffh,000h,000h,0ffh
	defb 080h,088h,03fh,080h,0a4h,03fh,0c0h,052h			; tile 0Fh
	defb 01fh,0e0h,008h,00fh,0f0h,004h,007h,0b0h
	defb 004h,007h,0e0h,004h,007h,0c0h,000h,007h
	defb 0f0h,000h,007h,0f8h,00ah,007h,0f8h,00ah			; tile 10h
	defb 003h,0f8h,00ah,003h,0f8h,00ah,003h,0f8h
	defb 008h,003h,0f8h,012h,003h,0f8h,014h,007h
	defb 0f0h,004h,007h,0f0h,000h,007h,0e6h,000h			; tile 11h
	defb 00fh,0d0h,008h,01fh,0a0h,010h,03fh,084h
	defb 020h,03fh,000h,062h,07fh,01ch,07fh,07fh
; A758h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_051:
	defb 07fh,07fh,06eh,06eh,054h,054h,05dh,05ch			; tile 00h
	defb 059h,058h,057h,052h,004h,004h,0d4h,050h
	defb 0cbh,0c8h,065h,060h,03eh,028h,08ah,008h			; tile 01h
	defb 0d2h,000h,0d6h,000h,0cch,080h,0e4h,080h
	defb 0f9h,001h,0f4h,080h,024h,000h,0b9h,081h			; tile 02h
	defb 0e1h,0c1h,0e0h,040h,06ah,002h,034h,004h
	defb 0f2h,0f8h,09bh,0d8h,005h,050h,06bh,072h			; tile 03h
	defb 049h,050h,0c9h,040h,0cfh,000h,0fbh,008h
	defb 06ch,04ah,0b6h,012h,0a4h,002h,0f6h,012h			; tile 04h
	defb 0aeh,0c2h,07ch,0c0h,046h,0fah,091h,0fch
; A7A8h. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_056:
	defb 000h,0dch,004h,0e7h,040h,0b4h,020h,0d8h			; tile 00h
	defb 020h,0ddh,009h,055h,000h,01bh,00ah,00bh
	defb 024h,022h,018h,017h,002h,00dh,020h,01dh			; tile 01h
	defb 044h,037h,008h,047h,014h,0afh,000h,037h
	defb 000h,000h,032h,08eh,001h,07fh,020h,06bh			; tile 02h
	defb 08ch,0b4h,043h,0cfh,001h,0b3h,001h,059h
	defb 002h,003h,000h,00bh,094h,09fh,0a3h,0bch			; tile 03h
	defb 024h,01bh,000h,0ffh,050h,06dh,028h,034h
	defb 000h,020h,001h,00ah,040h,047h,0b8h,0bbh			; tile 04h
	defb 078h,067h,060h,05dh,092h,0efh,081h,0bah
	defb 000h,0c6h,002h,08eh,001h,089h,003h,00bh			; tile 05h
	defb 020h,05dh,009h,055h,000h,01bh,00ah,00bh
; A808h. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_05c:
	defb 0f1h,000h,0fdh,001h,0ddh,049h,04fh,06fh			; tile 00h
	defb 05ah,078h,0e9h,0f8h,0cch,0dch,0a2h,0a2h
	defb 0c0h,000h,0f8h,008h,05ch,000h,0aeh,002h			; tile 01h
	defb 0dah,000h,0a6h,020h,004h,0c0h,03fh,060h
	defb 0efh,003h,0b6h,092h,012h,0c2h,028h,0e0h			; tile 02h
	defb 0fdh,0f8h,02eh,0e0h,0efh,0e1h,08bh,061h
	defb 02eh,0e0h,07bh,0e2h,0c7h,0c4h,05eh,0d5h			; tile 03h
	defb 00ah,094h,06eh,034h,0c7h,025h,09bh,011h
	defb 0a4h,080h,022h,020h,053h,041h,057h,044h			; tile 04h
	defb 0dbh,0ceh,0dbh,0ceh,0fbh,0eeh,036h,01eh
	defb 037h,01eh,0f7h,0deh,0f7h,0dfh,0f6h,0dfh			; tile 05h
	defb 076h,0dfh,055h,0ffh,055h,0ffh,0d5h,0f7h
; A868h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_062:
	defb 0ffh,000h,000h,0ffh,000h,0ffh,000h,000h			; tile 00h
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h
	defb 0feh,000h,000h,0feh,000h,0feh,000h,006h			; tile 01h
	defb 000h,0f6h,000h,016h,000h,016h,000h,016h
	defb 0ffh,000h,080h,07fh,080h,07fh,080h,060h			; tile 02h
	defb 080h,06fh,080h,068h,080h,068h,080h,068h
; A898h. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_065:
	defb 0e0h,09fh,0e0h,09fh,0c0h,0bfh,0c0h,0bfh			; tile 00h
	defb 0c0h,0bfh,0c0h,0bfh,0e0h,09fh,0c0h,0bfh
	defb 000h,0feh,008h,0f6h,002h,0fch,006h,0f8h			; tile 01h
	defb 002h,0fch,000h,0feh,002h,0fch,000h,0feh
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0a4h			; tile 02h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 03h
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,080h,0ffh
	defb 0e0h,09fh,0c0h,0bfh,0e0h,09fh,0c0h,0b5h			; tile 04h
	defb 080h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,07fh,03fh,040h,03fh,040h,03fh,040h			; tile 05h
	defb 03fh,040h,03fh,040h,0ffh,0ffh,001h,0feh
; A8F8h. 9 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_06b:
	defb 0e7h,019h,0feh,0a7h,07fh,0c0h,0adh,07fh			; tile 00h
	defb 0c0h,010h,0dfh,083h,03dh,0ffh,080h,096h
	defb 0f7h,000h,0edh,0fdh,010h,0f4h,05ch,088h
	defb 067h,0e0h,007h,07dh,07ch,001h,0ddh,0dch			; tile 01h
	defb 001h,0aeh,0aeh,000h,05bh,0dbh,000h,024h
	defb 084h,000h,000h,000h,0c0h,07bh,05fh,040h
	defb 0f0h,01fh,0e4h,0e2h,062h,080h,09fh,00fh			; tile 02h
	defb 000h,0d0h,030h,0e0h,0a3h,063h,0c0h,0c4h
	defb 04ch,088h,0aah,09bh,030h,055h,037h,040h
	defb 0c3h,000h,0c3h,081h,0bch,021h,07ch,07eh			; tile 03h
	defb 000h,069h,049h,000h,0a2h,03ch,002h,0cdh
	defb 08eh,001h,0a2h,0b3h,000h,050h,058h,000h
	defb 013h,0fch,089h,0a2h,0fch,049h,0a2h,064h			; tile 04h
	defb 045h,008h,044h,041h,053h,047h,004h,043h
	defb 047h,020h,009h,039h,020h,00ah,06ah,000h
	defb 07bh,072h,000h,007h,0feh,060h,082h,0ffh			; tile 05h
	defb 018h,021h,0ffh,054h,0edh,0ffh,000h,025h
	defb 0efh,00ah,013h,0ffh,000h,0d1h,0d7h,000h
	defb 0c9h,0f8h,000h,002h,0feh,070h,000h,0ffh			; tile 06h
	defb 0eah,005h,0ffh,090h,08ch,0fdh,042h,0bch
	defb 0f9h,003h,05fh,0fdh,002h,012h,0f0h,0a1h
	defb 0efh,0ech,003h,0b7h,024h,013h,017h,010h			; tile 07h
	defb 0c7h,0a9h,008h,0c1h,0f9h,001h,000h,0a4h
	defb 004h,0c0h,0efh,00eh,000h,0cbh,08ah,060h
	defb 04eh,0a4h,001h,05ah,0c0h,001h,0b2h,0e0h			; tile 08h
	defb 009h,016h,0a0h,009h,043h,010h,008h,066h
	defb 008h,000h,077h,006h,000h,039h,001h,000h
; A9D0h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_075:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 00h
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,000h
	defb 020h,09fh,0bfh,0ffh,0ffh,0ffh,000h,000h			; tile 01h
	defb 0ffh,000h,0f3h,0f7h,0edh,0edh,000h,000h
; A9F0h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_077:
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,000h,0ffh			; tile 00h
	defb 0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh
; AA00h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_07b:
	defb 000h,000h,000h,000h,000h,000h,008h,008h			; tile 00h
	defb 01ch,01ch,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,004h,01ch,006h,03eh			; tile 01h
	defb 02eh,03eh,000h,000h,000h,000h,000h,000h
	defb 000h,000h,00ch,01ch,006h,03eh,047h,07fh			; tile 02h
	defb 069h,079h,03eh,03eh,000h,000h,000h,000h
	defb 000h,000h,000h,021h,032h,002h,063h,0c3h			; tile 03h
	defb 069h,069h,02ah,02ah,000h,000h,000h,000h
; AA40h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_078:
	defb 00fh,0ffh,0f0h,0f8h,0ffh,0f0h,0ffh,0f8h			; tile 00h
	defb 0f7h,07fh,078h,0f7h,078h,07fh,0f0h,07fh
	defb 07fh,0f0h,078h,07fh,0f0h,07fh,07fh,0f0h
	defb 0f0h,0ffh,00fh,017h,0ffh,00fh,0f7h,01fh			; tile 01h
	defb 0efh,0f6h,01eh,0efh,016h,0feh,00fh,0f6h
	defb 0feh,00fh,016h,0feh,00fh,0f6h,0feh,00fh
; AA70h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_04e:
	defb 000h,07fh,03fh,07fh,03fh,07fh,040h,000h			; tile 00h
	defb 07fh,040h,03fh,07fh,03fh,07fh,000h,000h
	defb 000h,0feh,0fch,0feh,0fch,0feh,002h,000h			; tile 01h
	defb 0feh,002h,0fch,0feh,0fch,0feh,000h,000h
; AA90h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_002:
	defb 004h,008h,020h,040h,018h,001h,002h,088h			; tile 00h
	defb 010h,020h,001h,000h,04ch,010h,000h,000h
	defb 000h,000h,040h,000h,000h,000h,000h,002h			; tile 01h
	defb 000h,000h,010h,020h,002h,004h,000h,000h
; AAB0h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_07a:
	defb 0ffh,0ffh,0bfh,0c0h,080h,0ffh,080h,0ffh			; tile 00h
	defb 0bfh,0c0h,0ffh,0bfh,0ffh,080h,0ffh,0ffh
; AAC0h. 6 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_081:
	defb 003h,005h,009h,0f1h,031h,051h,091h,011h			; tile 00h
	defb 0f1h,011h,011h,011h,011h,011h,011h,01fh			; tile 01h
	defb 011h,011h,011h,011h,011h,011h,011h,011h			; tile 02h
	defb 091h,051h,031h,0f1h,009h,005h,003h,0ffh			; tile 03h
	defb 000h,000h,000h,0ffh,000h,000h,000h,0ffh			; tile 04h
	defb 080h,080h,080h,0ffh,001h,001h,001h,0ffh			; tile 05h
; AAF0h. 15 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_087:
	defb 0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,000h			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,000h
	defb 07fh,0ffh,07fh,0ffh,000h,07fh,000h,000h			; tile 01h
	defb 0feh,0ffh,0feh,0ffh,000h,0feh,000h,000h
	defb 0cch,06eh,0cch,0aeh,02ch,0ceh,01ch,00eh			; tile 02h
	defb 0fch,0f6h,0fch,0fah,002h,0fch,001h,000h
	defb 000h,000h,080h,080h,000h,0c0h,01fh,000h			; tile 03h
	defb 0f0h,0f0h,0f8h,0f8h,000h,0fch,003h,000h
	defb 0c0h,0ech,0cch,0eeh,0cch,0eeh,0cch,0eeh			; tile 04h
	defb 0cch,0eeh,0cch,0eeh,0cch,0eeh,00ch,08eh
	defb 0cch,0eeh,0cch,0eeh,0cch,0eeh,0cch,0eeh			; tile 05h
	defb 0cch,0eeh,0cch,0eeh,0cch,0eeh,0cch,0eeh
	defb 01ch,08eh,01ch,08dh,018h,08bh,010h,080h			; tile 06h
	defb 01fh,08fh,02fh,08fh,0c0h,00fh,080h,000h
	defb 0cch,0eeh,0cch,0ech,0c8h,0e9h,0c0h,0e0h			; tile 07h
	defb 0cfh,0efh,0dfh,0dfh,080h,0bfh,000h,000h
	defb 04ch,06eh,00ch,02eh,00ch,00eh,01ch,00eh			; tile 08h
	defb 014h,006h,010h,002h,010h,000h,011h,000h
	defb 001h,0cfh,000h,06fh,000h,02fh,000h,08fh			; tile 09h
	defb 000h,0cfh,000h,06fh,004h,02fh,000h,08fh
	defb 000h,0cfh,000h,06fh,000h,02fh,002h,00fh			; tile 0Ah
	defb 000h,0ffh,000h,0ffh,000h,0ffh,020h,0ffh
	defb 000h,0cch,000h,066h,000h,033h,000h,000h			; tile 0Bh
	defb 000h,0ffh,040h,0ffh,002h,0ffh,000h,0ffh
	defb 000h,019h,000h,08ch,000h,0c6h,000h,0e0h			; tile 0Ch
	defb 000h,0ffh,002h,0ffh,012h,0ffh,040h,0ffh
	defb 07eh,07eh,0beh,0beh,0c0h,0deh,0c0h,0e0h			; tile 0Dh
	defb 0c6h,0e6h,0c8h,0eah,0cch,0ech,0cch,0eeh
	defb 0fch,0fch,0f8h,0fah,004h,0f6h,00ch,00eh			; tile 0Eh
	defb 0cch,0ceh,08ch,0aeh,04ch,06eh,0cch,0eeh
; ABE0h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_096:
	defb 0dfh,080h,0c0h,09fh,0c0h,080h,0dfh,09fh			; tile 00h
	defb 0dfh,080h,0c0h,09fh,0c0h,080h,09fh,0dfh
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,0ffh			; tile 01h
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,0ffh
; AC00h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0fe:
	defb 022h,033h,022h,022h,0eeh,0eeh,000h,000h			; tile 00h
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh
	defb 022h,033h,022h,022h,0eeh,0eeh,000h,000h			; tile 01h
	defb 0ffh,0ffh,004h,004h,004h,004h,0ffh,0ffh
; AC20h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_09a:
	defb 010h,08ch,01ch,08eh,01ch,08eh,01ch,08eh			; tile 00h
	defb 01ch,08eh,01ch,08eh,01ch,08eh,07ch,00eh
	defb 01ch,08eh,01ch,08eh,01ch,08eh,01ch,08eh			; tile 01h
	defb 01ch,08eh,01ch,08eh,01ch,08eh,01ch,08eh
; AC40h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_09c:
	defb 0f7h,0fah,0e2h,0f7h,0fah,002h,00fh,002h			; tile 00h
	defb 002h,0efh,002h,002h,0f7h,0fah,0e2h,0f7h
	defb 0fah,002h,00fh,002h,002h,0efh,002h,000h
	defb 0efh,05fh,007h,0efh,05fh,000h,0ffh,040h			; tile 01h
	defb 000h,040h,040h,000h,000h,08fh,000h,082h
	defb 0ffh,000h,012h,0ffh,000h,040h,0ffh,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h			; tile 02h
	defb 000h,000h,000h,000h,000h,0ffh,000h,024h
	defb 07fh,000h,000h,0ffh,000h,004h,0ffh,000h
	defb 0fbh,0fah,0f8h,0fbh,0fah,000h,0fbh,002h			; tile 03h
	defb 000h,007h,002h,000h,012h,0f8h,000h,040h
	defb 0ffh,000h,092h,0dfh,000h,020h,0ffh,000h
	defb 0dfh,05fh,05fh,09fh,05fh,040h,0c0h,040h			; tile 04h
	defb 040h,0dfh,040h,040h,0dfh,05fh,05fh,0dfh
	defb 05fh,040h,0c0h,040h,040h,0dfh,040h,040h
	defb 0f7h,0fah,0e2h,0f5h,0fah,002h,00fh,002h			; tile 05h
	defb 002h,0efh,002h,002h,0f7h,0fah,0e2h,0f7h
	defb 0fah,002h,00fh,002h,002h,0efh,002h,002h
; ACD0h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_0a4:
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0c0h,000h			; tile 00h
; ACD8h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_0a5:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 0f7h,0f7h,0f7h,0f7h,0f6h,0f6h,0f6h,0f6h			; tile 01h
	defb 0f7h,0f4h,0f4h,0f4h,0e8h,0e8h,0eah,0e0h			; tile 02h
; ACF0h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_0a8:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 00h
	defb 007h,01fh,07fh,0ffh,0ffh,0ffh,0ffh,000h			; tile 01h
; AD00h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_0aa:
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh			; tile 00h
; AD08h. 23 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0ab:
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,000h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 002h,001h,00fh,000h,03fh,000h,0ffh,000h			; tile 01h
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h
	defb 078h,06fh,03bh,07ch,03bh,04ch,03fh,044h			; tile 02h
	defb 03bh,044h,03fh,042h,037h,04ch,03fh,044h
	defb 0fdh,001h,0ffh,003h,0fbh,007h,0f7h,04fh			; tile 03h
	defb 0f7h,01dh,0efh,01fh,0ffh,031h,0ffh,0ffh
	defb 00ah,0f5h,00ah,0f5h,00ah,0f5h,00ah,0f5h			; tile 04h
	defb 00dh,0f2h,00dh,0f2h,00dh,0f2h,008h,0f0h
	defb 00fh,0ffh,0ffh,00fh,0ffh,00fh,0ffh,00fh			; tile 05h
	defb 0ffh,007h,0ffh,007h,0ffh,007h,0ffh,007h
	defb 03fh,040h,03fh,048h,03fh,050h,03fh,040h			; tile 06h
	defb 03fh,040h,03fh,040h,03fh,040h,000h,000h
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh			; tile 07h
	defb 0efh,06fh,0efh,06fh,0efh,06fh,0efh,06fh
	defb 0efh,02fh,0efh,02fh,0efh,02fh,0efh,02fh			; tile 08h
	defb 0efh,00fh,0efh,00fh,0efh,00fh,00fh,00fh
	defb 0c3h,003h,0f0h,000h,0fch,000h,0ffh,000h			; tile 09h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,000h
	defb 0c0h,0c0h,0f0h,0f0h,03ch,03ch,00fh,00fh			; tile 0Ah
	defb 0c3h,003h,0f0h,000h,0fch,000h,0ffh,000h
	defb 0c0h,0c0h,0f0h,0f0h,0bch,0bch,08fh,08fh			; tile 0Bh
	defb 003h,043h,030h,040h,03ch,040h,000h,000h
	defb 003h,0c3h,0f0h,000h,0fch,000h,0ffh,000h			; tile 0Ch
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,055h,0aah,000h,0aah,000h,0aah,000h			; tile 0Dh
	defb 0aah,000h,0ffh,055h,0ffh,055h,0ffh,055h
	defb 0d1h,01fh,0d3h,01dh,0d3h,01dh,0d7h,019h			; tile 0Eh
	defb 0d3h,01dh,0d3h,01dh,0d1h,01fh,0d3h,01dh
	defb 000h,00fh,017h,0f8h,0f7h,01fh,0f7h,018h			; tile 0Fh
	defb 0ffh,0ffh,055h,055h,0ffh,055h,0aah,000h
	defb 020h,0c0h,0d0h,01fh,0dfh,090h,0dfh,010h			; tile 10h
	defb 0ffh,0ffh,055h,055h,0ffh,055h,0aah,000h
	defb 031h,03fh,013h,0ddh,0d3h,01dh,0dfh,011h			; tile 11h
	defb 0f3h,0fdh,013h,01dh,0d1h,01fh,0d1h,01fh
	defb 0aah,000h,0aah,000h,0ffh,055h,0ffh,055h			; tile 12h
	defb 0aah,000h,0ffh,000h,000h,000h,0ffh,0ffh
	defb 0d7h,019h,0d3h,01dh,0d1h,01fh,0d3h,01dh			; tile 13h
	defb 0d7h,019h,0d3h,01dh,01fh,011h,0ffh,0ffh
	defb 000h,000h,055h,055h,07fh,055h,07fh,055h			; tile 14h
	defb 040h,06ah,07fh,07fh,0ffh,000h,000h,000h
	defb 000h,000h,055h,055h,0ffh,055h,0ffh,055h			; tile 15h
	defb 000h,0aah,0ffh,0ffh,0ffh,000h,000h,000h
	defb 000h,001h,056h,057h,0feh,057h,0feh,057h			; tile 16h
	defb 002h,0abh,0feh,0ffh,0ffh,000h,000h,000h
; AE78h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0c2:
	defb 089h,06dh,089h,06bh,08dh,06dh,08bh,06bh			; tile 00h
	defb 089h,06dh,089h,06bh,089h,069h,089h,069h
	defb 018h,016h,018h,016h,0f8h,0f6h,018h,016h			; tile 01h
	defb 018h,016h,018h,016h,018h,016h,018h,016h
	defb 0a5h,0e5h,0a5h,0e5h,0a5h,0e5h,0a5h,0e5h			; tile 02h
	defb 0a5h,0e5h,0a5h,0e5h,0e5h,0e5h,07eh,07eh
	defb 022h,033h,022h,022h,066h,066h,000h,000h			; tile 03h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh
	defb 027h,037h,027h,027h,067h,067h,007h,007h			; tile 04h
	defb 0ffh,0ffh,0ffh,0ffh,00fh,00fh,0ffh,0ffh
; AEC8h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0c7:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,000h			; tile 00h
	defb 000h,004h,000h,000h,000h,020h,000h,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,000h			; tile 01h
	defb 000h,010h,000h,001h,000h,000h,000h,000h
; AEE8h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0c9:
	defb 0f7h,000h,0f7h,000h,0f7h,000h,0f3h,004h			; tile 00h
	defb 0f7h,000h,0f7h,000h,0f7h,000h,0f7h,000h
; AEF8h. 11 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0ca:
	defb 000h,000h,0ffh,000h,000h,0ffh,040h,09fh			; tile 00h
	defb 000h,0ffh,000h,0ffh,000h,0fdh,000h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,0ffh			; tile 01h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 000h,000h,083h,014h,002h,03dh,004h,09bh			; tile 02h
	defb 000h,0ffh,000h,0bfh,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,0ffh			; tile 03h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,003h,000h,000h,000h,000h,010h,010h			; tile 04h
	defb 0f8h,0f8h,030h,0f4h,01ch,03eh,003h,013h
	defb 000h,003h,002h,002h,000h,000h,000h,000h			; tile 05h
	defb 0c0h,0c0h,0f2h,0f2h,03ch,03ch,0ffh,0ffh
	defb 000h,003h,000h,000h,000h,000h,000h,000h			; tile 06h
	defb 0c0h,0c0h,0f0h,0f0h,03ch,03ch,00fh,00fh
	defb 000h,003h,002h,002h,000h,000h,000h,000h			; tile 07h
	defb 0c0h,0c0h,032h,0f2h,00ch,03ch,003h,00fh
	defb 0c0h,0c0h,030h,0f0h,00ch,03ch,003h,00fh			; tile 08h
	defb 000h,003h,000h,000h,000h,000h,000h,000h
	defb 000h,003h,000h,000h,000h,000h,000h,000h			; tile 09h
	defb 0c0h,0c0h,030h,0f0h,00ch,03ch,003h,00fh
	defb 0c0h,0c0h,030h,0f0h,04ch,0fch,003h,08fh			; tile 0Ah
	defb 000h,083h,000h,080h,040h,0c0h,000h,000h
; AFA8h. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0d5:
	defb 0ffh,003h,0fdh,00eh,0f5h,038h,0dfh,0e0h			; tile 00h
	defb 07fh,080h,0fdh,002h,0fdh,000h,0ffh,000h
	defb 07fh,080h,0bfh,000h,0ffh,000h,0ffh,000h			; tile 01h
	defb 0ffh,003h,0bdh,00eh,0f7h,038h,0dfh,0e0h
	defb 0ffh,003h,0fdh,00eh,0f7h,038h,0dfh,0e0h			; tile 02h
	defb 07fh,080h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 07fh,080h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 03h
	defb 0ffh,003h,0fdh,00eh,0f7h,038h,0dfh,0e0h
	defb 0ffh,003h,0fdh,00eh,0f7h,038h,0dfh,0e0h			; tile 04h
	defb 07fh,080h,0ffh,000h,0ffh,000h,0ffh,003h
	defb 0ffh,003h,0f9h,00ah,0efh,068h,0dbh,044h			; tile 05h
	defb 0f7h,0c8h,07fh,0a0h,0ffh,000h,0ffh,000h
; B008h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0db:
	defb 00fh,0fah,00fh,01fh,007h,00eh,009h,00fh			; tile 00h
	defb 000h,001h,000h,000h,000h,000h,000h,000h
; B018h. 10 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_0e1:
	defb 038h,0d6h,020h,038h,0d6h,020h,038h,0d6h			; tile 00h
	defb 020h,038h,0d6h,020h,038h,0d6h,020h,038h
	defb 0d6h,020h,038h,0d6h,020h,038h,0d6h,020h
	defb 038h,0d6h,020h,038h,0d6h,020h,038h,0d6h			; tile 01h
	defb 020h,038h,0d6h,020h,038h,0d6h,020h,038h
	defb 0d6h,020h,038h,0d6h,020h,0d8h,016h,0c0h
	defb 0ffh,000h,000h,000h,0ffh,000h,000h,000h			; tile 02h
	defb 000h,066h,066h,000h,033h,022h,000h,0aah
	defb 033h,088h,0bbh,022h,099h,0aah,022h,088h
	defb 0ffh,000h,000h,080h,07fh,000h,080h,060h			; tile 03h
	defb 000h,086h,066h,000h,082h,062h,000h,08ah
	defb 062h,008h,08ah,062h,008h,08ah,062h,008h
	defb 0feh,000h,000h,000h,0feh,000h,008h,006h			; tile 04h
	defb 000h,078h,076h,000h,038h,036h,000h,0b8h
	defb 036h,080h,0b8h,036h,080h,0b8h,036h,080h
	defb 0ffh,000h,000h,000h,0ffh,000h,080h,000h			; tile 05h
	defb 080h,0a6h,026h,080h,0b3h,022h,080h,0aah
	defb 033h,088h,0bbh,022h,099h,0aah,022h,088h
	defb 0e8h,016h,010h,000h,0feh,000h,000h,000h			; tile 06h
	defb 000h,063h,063h,000h,033h,023h,000h,0abh
	defb 033h,088h,0bbh,023h,098h,0abh,023h,088h
	defb 0fdh,003h,002h,002h,0fch,000h,000h,000h			; tile 07h
	defb 000h,06dh,06dh,000h,036h,024h,002h,0aeh
	defb 034h,08ah,0beh,024h,09ah,0beh,024h,09ah
	defb 07fh,080h,080h,080h,07fh,000h,000h,000h			; tile 08h
	defb 000h,066h,066h,000h,033h,022h,000h,0aah
	defb 033h,088h,0bbh,022h,099h,0aah,022h,088h
	defb 0ffh,000h,000h,080h,0ffh,000h,0c0h,0c0h			; tile 09h
	defb 000h,0e6h,0e6h,000h,0e3h,0e2h,010h,0eah
	defb 0ebh,010h,0edh,0ech,011h,0efh,0eeh,011h
; B108h. 10 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_0eb:
	defb 000h,0ffh,000h,01fh,080h,000h,030h,080h			; tile 00h
	defb 00fh,03fh,088h,000h,01ch,088h,000h,01ch
	defb 088h,001h,03dh,089h,000h,03dh,089h,000h
	defb 000h,0ffh,000h,0dbh,000h,000h,000h,000h			; tile 01h
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h
	defb 000h,055h,055h,055h,000h,055h,055h,000h
	defb 001h,0ffh,000h,0fdh,001h,000h,01dh,011h			; tile 02h
	defb 0e0h,0d9h,011h,020h,01dh,011h,020h,01dh
	defb 011h,020h,019h,011h,020h,01dh,011h,020h
	defb 07dh,089h,000h,03ch,088h,001h,07ch,088h			; tile 03h
	defb 001h,03ch,088h,001h,01ch,088h,001h,03dh
	defb 089h,000h,07dh,089h,000h,01dh,089h,000h
	defb 03ch,08ch,003h,03fh,088h,000h,03ch,088h			; tile 04h
	defb 000h,01ch,088h,000h,03fh,08fh,000h,039h
	defb 089h,002h,03dh,089h,000h,07ch,088h,001h
	defb 07ch,088h,001h,03ch,088h,001h,01dh,089h			; tile 05h
	defb 000h,03dh,089h,000h,03ch,088h,001h,03ch
	defb 088h,000h,008h,088h,007h,0ffh,0ffh,000h
	defb 000h,0ffh,07fh,040h,0ffh,0bfh,000h,0ffh			; tile 06h
	defb 0ffh,003h,0ffh,0ffh,04fh,0ffh,0bch,03ch
	defb 0fch,0f3h,0f0h,0f0h,0cfh,0c0h,0c0h,03fh
	defb 00fh,0ffh,0fch,03ch,0fch,0f3h,0f0h,0f0h			; tile 07h
	defb 0cfh,0c0h,0c0h,03eh,000h,000h,0f8h,000h
	defb 000h,0e0h,000h,000h,080h,000h,000h,000h
	defb 00fh,0ffh,0fch,03ch,0fch,0f3h,0f0h,0f0h			; tile 08h
	defb 0cfh,0c0h,0c0h,03eh,000h,000h,0f8h,000h
	defb 000h,0e0h,000h,000h,080h,000h,000h,0ffh
	defb 000h,0ffh,07fh,000h,0ffh,0ffh,000h,0ffh			; tile 09h
	defb 0ffh,003h,0ffh,0ffh,00fh,0ffh,0fch,03ch
	defb 0fch,0f3h,0f0h,0f0h,0cfh,0c0h,0c0h,03eh
; B1F8h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_0f6:
	defb 000h,0ffh,0ffh,0feh,0ffh,0feh,002h,001h			; tile 00h
	defb 0feh,060h,067h,098h,028h,027h,0d8h,080h
	defb 017h,060h,0a8h,017h,068h,080h,077h,000h
	defb 093h,0dbh,000h,080h,090h,04fh,09fh,094h			; tile 01h
	defb 0e4h,050h,050h,0afh,07bh,030h,094h,014h
	defb 054h,08bh,01fh,014h,004h,0ffh,0ffh,000h
	defb 000h,000h,000h,008h,00eh,001h,00eh,030h			; tile 02h
	defb 001h,010h,050h,02fh,07bh,0a0h,024h,004h
	defb 084h,07bh,0efh,084h,094h,0ffh,0ffh,000h
	defb 000h,0c1h,000h,000h,0c2h,001h,003h,0dch			; tile 03h
	defb 010h,010h,0c0h,00fh,01bh,0a0h,024h,021h
	defb 081h,01eh,00eh,0a7h,034h,07fh,0ffh,000h
	defb 008h,098h,006h,094h,0b4h,00bh,08fh,084h			; tile 04h
	defb 0f4h,010h,010h,0efh,07bh,020h,0a4h,084h
	defb 084h,07bh,0efh,0e4h,0f4h,0ffh,0ffh,000h
	defb 000h,040h,080h,000h,060h,080h,000h,020h			; tile 05h
	defb 0c0h,000h,010h,0e0h,060h,030h,0a0h,000h
	defb 00ch,0f0h,06eh,045h,0d4h,0ffh,0ffh,000h
; B288h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_0fc:
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,000h			; tile 00h
	defb 000h,000h,000h,0feh,024h,066h,080h,000h
	defb 07eh,080h,034h,07eh,098h,024h,07eh,098h
	defb 018h,066h,098h,000h,07eh,080h,07eh,07eh			; tile 01h
	defb 0c8h,07eh,07eh,092h,000h,000h,000h,03fh
	defb 040h,000h,03fh,040h,000h,03fh,040h,000h
; B2B8h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_0e0:
	defb 033h,091h,022h,080h,066h,080h,000h,080h			; tile 00h
	defb 07fh,080h,07fh,080h,000h,080h,07fh,080h
; B2C8h. 10 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_101:
	defb 00fh,01fh,00fh,00fh,01fh,01fh,03fh,00fh			; tile 00h
	defb 0f0h,0f8h,0f0h,0f0h,0f8h,0f8h,0f1h,0f0h			; tile 01h
	defb 000h,000h,000h,000h,000h,004h,010h,01ch			; tile 02h
	defb 000h,000h,010h,024h,0ffh,0ffh,0ffh,0ffh			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 04h
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh			; tile 05h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h			; tile 06h
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh			; tile 07h
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h			; tile 08h
	defb 0ffh,0ffh,0ffh,0ffh,030h,020h,020h,004h			; tile 09h
; B318h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_10b:
	defb 0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h			; tile 00h
	defb 001h,003h,007h,00fh,01fh,03fh,07fh,0ffh			; tile 01h
; B328h. 13 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_10d:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,001h,0feh			; tile 00h
	defb 005h,0fah,000h,0ffh,004h,0fah,013h,0ech
	defb 0d6h,009h,0a0h,05fh,0d2h,02dh,020h,0dfh			; tile 01h
	defb 008h,0f7h,000h,0ffh,000h,0ffh,000h,0ffh
	defb 000h,0ffh,000h,0ffh,000h,0ffh,080h,07fh			; tile 02h
	defb 088h,077h,000h,0ffh,020h,05fh,0c0h,03fh
	defb 050h,0afh,080h,07fh,040h,03fh,050h,0afh			; tile 03h
	defb 080h,07fh,0a0h,05fh,000h,0ffh,080h,07fh
	defb 000h,0ffh,000h,0ffh,008h,0f7h,020h,0dfh			; tile 04h
	defb 012h,0edh,058h,0a7h,043h,0b8h,09dh,042h
	defb 09dh,022h,0f3h,004h,0a4h,05bh,035h,0cah			; tile 05h
	defb 040h,0bfh,010h,0efh,008h,0f7h,000h,0ffh
	defb 0f5h,002h,0ffh,000h,0afh,050h,03dh,0c2h			; tile 06h
	defb 046h,0b8h,017h,0e8h,005h,0fah,042h,0bdh
	defb 00bh,0f4h,001h,0feh,001h,0fch,00bh,0f4h			; tile 07h
	defb 001h,0feh,001h,0feh,000h,0ffh,001h,0feh
	defb 003h,0fch,012h,0edh,009h,0f2h,013h,0ech			; tile 08h
	defb 045h,0bah,016h,0e8h,002h,0fdh,007h,0f8h
	defb 000h,0ffh,042h,0bdh,010h,0efh,048h,0b7h			; tile 09h
	defb 024h,0dah,09eh,041h,06bh,094h,0fah,001h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,010h,0efh			; tile 0Ah
	defb 000h,0ffh,0dah,025h,090h,04fh,0eeh,011h
	defb 0e0h,01fh,050h,0afh,068h,017h,0a0h,05fh			; tile 0Bh
	defb 0f0h,00fh,060h,09fh,088h,037h,0c0h,03fh
	defb 0edh,002h,007h,0f8h,008h,0f7h,000h,0fdh			; tile 0Ch
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
; B3F8h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_11a:
	defb 0ffh,000h,0feh,000h,0f7h,008h,0bfh,000h			; tile 00h
	defb 0ffh,008h,0fdh,002h,0ffh,000h,0bfh,040h
	defb 0ffh,000h,0bfh,042h,0ffh,000h,0efh,000h			; tile 01h
	defb 0ffh,000h,0fbh,004h,0ffh,040h,0f7h,000h
	defb 0ffh,000h,0f7h,008h,0ffh,000h,0bdh,000h			; tile 02h
	defb 0ffh,040h,0ffh,010h,0ffh,001h,0dfh,000h
	defb 0ffh,000h,07fh,082h,0ffh,000h,0ffh,000h			; tile 03h
	defb 0dfh,004h,0ffh,000h,0fdh,000h,0f7h,008h
; B438h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_11e:
	defb 098h,067h,0f1h,00ah,0aah,015h,0fch,003h			; tile 00h
	defb 0eah,015h,0fbh,004h,0b7h,000h,0ffh,000h
; B448h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_120:
	defb 0e9h,090h,0e3h,084h,0c9h,090h,0e3h,084h			; tile 00h
	defb 0c9h,090h,0e3h,084h,0c9h,090h,0e3h,084h
	defb 0aah,0aah,0c4h,088h,0e1h,082h,0f4h,088h			; tile 01h
	defb 0d9h,082h,0ech,080h,0c7h,090h,0e3h,080h
	defb 0aah,0aah,044h,088h,011h,022h,044h,088h			; tile 02h
	defb 011h,022h,044h,088h,0ffh,000h,000h,000h
	defb 0feh,081h,0deh,0a1h,0fah,085h,0feh,081h			; tile 03h
	defb 0deh,0a1h,0feh,081h,0f6h,089h,0feh,081h
; B488h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_124:
	defb 001h,000h,021h,000h,001h,000h,005h,000h			; tile 00h
	defb 041h,000h,001h,000h,0ffh,000h,0ffh,000h
	defb 002h,000h,020h,000h,000h,000h,004h,000h			; tile 01h
	defb 040h,000h,000h,000h,0ffh,000h,0ffh,000h
	defb 080h,000h,0c0h,000h,0e4h,000h,0f0h,000h			; tile 02h
	defb 0f8h,000h,0dch,000h,0feh,001h,0fbh,004h
; B4B8h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_127:
	defb 001h,0f1h,013h,0e3h,087h,077h,00fh,0ffh			; tile 00h
	defb 03fh,0cfh,01fh,0efh,00fh,0ffh,00fh,0ffh
	defb 00fh,0ffh,00eh,0feh,08ch,07ch,088h,078h			; tile 01h
	defb 0e0h,010h,0c0h,030h,000h,0f0h,000h,0f0h
	defb 0f0h,0ffh,0f1h,0feh,0f0h,0ffh,0f1h,0feh			; tile 02h
	defb 0f9h,0f6h,0e0h,0efh,0c0h,0cfh,080h,08fh
	defb 000h,00fh,000h,00fh,000h,00fh,001h,00eh			; tile 03h
	defb 013h,01ch,031h,03eh,070h,07fh,0f1h,0feh
; B4F8h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_12b:
	defb 0ffh,080h,0afh,080h,09fh,080h,0cdh,080h			; tile 00h
	defb 087h,080h,083h,080h,089h,080h,080h,080h
; B508h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_12c:
	defb 0aah,0aah,055h,088h,000h,033h,042h,080h			; tile 00h
	defb 01ch,0e8h,000h,003h,0f2h,000h,004h,0b8h
	defb 000h,003h,0fch,000h,000h,0eeh,000h,000h
	defb 000h,0ffh,0ffh,024h,0e7h,0c3h,05ah,0dbh			; tile 01h
	defb 081h,03eh,0adh,099h,03eh,0bdh,099h,05eh
	defb 0dbh,081h,03ch,0e7h,0c3h,000h,0ffh,0ffh
; B538h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_130:
	defb 00fh,03ch,0f0h,0c3h,00fh,03ch,0f0h,0c3h			; tile 00h
; B540h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_131:
	defb 0ffh,0ffh,0ffh,0ffh,0aah,055h,000h,000h			; tile 00h
; B548h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_132:
	defb 08fh,0f0h,0bch,0c3h,0b0h,00fh,083h,03ch			; tile 00h
	defb 08fh,0f0h,0bch,0c3h,0b0h,00fh,083h,03ch
	defb 00fh,0f0h,000h,0c3h,0f0h,00fh,0c3h,03ch			; tile 01h
	defb 00fh,0f0h,03ch,0c3h,0f0h,00fh,0c3h,03ch
	defb 0cfh,0b0h,080h,0c3h,0b0h,00fh,083h,03ch			; tile 02h
	defb 08fh,0f0h,0bch,0c3h,0b0h,00fh,083h,03ch
; B578h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_135:
	defb 000h,00fh,000h,03ch,000h,0f0h,000h,0c3h			; tile 00h
	defb 000h,00fh,0ffh,0c3h,000h,0ffh,000h,0ffh
; B588h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_136:
	defb 0f8h,0ffh,0f8h,0ffh,0f8h,0ffh,0f8h,0ffh			; tile 00h
	defb 0f8h,0afh,0f8h,05fh,0f8h,007h,0fbh,007h
	defb 01fh,0ffh,01fh,0ffh,01fh,0ffh,01fh,0ffh			; tile 01h
	defb 01fh,0feh,01fh,0fdh,01fh,0fah,07fh,0f0h
; B5A8h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_138:
	defb 0f5h,00ch,0b5h,04ch,0f5h,00ch,0f5h,00ch			; tile 00h
	defb 0f5h,00ch,0d5h,02ch,0f5h,08ch,0f5h,00ch
	defb 0f0h,00fh,0f7h,00bh,0d5h,02ch,0f4h,00ch			; tile 01h
	defb 0f5h,00ch,0f5h,00ch,0f5h,04ch,0f5h,00ch
; B5C8h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_13a:
	defb 0cch,099h,0d5h,0ffh,0b3h,0e6h,0d5h,0ffh			; tile 00h
	defb 0cch,099h,0d5h,0ffh,0b3h,0e6h,0d5h,0ffh
	defb 0cch,059h,0d5h,07fh,0f3h,066h,0d5h,07fh			; tile 01h
	defb 0cch,059h,0d5h,07fh,0f3h,066h,0d5h,07fh
	defb 0cch,099h,055h,0ffh,033h,066h,055h,0ffh			; tile 02h
	defb 0cch,099h,055h,0ffh,033h,066h,055h,0ffh
	defb 0cch,059h,0d5h,07fh,0f3h,066h,095h,03fh			; tile 03h
	defb 04ch,059h,0d5h,07fh,0f3h,066h,0d5h,0ffh
; B608h. 24 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_140:
	defb 08ch,048h,0d1h,08eh,048h,0d0h,08ch,048h			; tile 00h
	defb 0d1h,08eh,048h,0d0h,08ch,048h,0d1h,08eh
	defb 048h,0d0h,08ch,048h,0d1h,08eh,048h,0d0h
	defb 08ch,048h,0d1h,08eh,048h,0d0h,08ch,048h			; tile 01h
	defb 0d1h,00eh,048h,060h,08ch,008h,0d1h,08eh
	defb 048h,0d0h,08ch,048h,0f1h,00eh,008h,060h
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,000h			; tile 02h
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,000h,055h
	defb 055h,02ah,066h,022h,044h,0ffh,055h,0aah
	defb 07fh,000h,0ffh,080h,07fh,0ffh,000h,000h			; tile 03h
	defb 07fh,000h,000h,07fh,0ffh,0ffh,000h,055h
	defb 055h,02ah,066h,022h,044h,0ffh,055h,0aah
	defb 0fbh,000h,0ffh,004h,0fbh,0ffh,000h,000h			; tile 04h
	defb 0fbh,000h,000h,0fbh,0ffh,0ffh,000h,054h
	defb 055h,02bh,064h,021h,045h,0feh,055h,0abh
	defb 098h,089h,055h,0feh,055h,0abh,066h,023h			; tile 05h
	defb 055h,0feh,055h,0abh,098h,088h,055h,0feh
	defb 055h,0abh,066h,023h,055h,0feh,054h,0aah
	defb 0dfh,000h,0ffh,020h,0dfh,0ffh,000h,000h			; tile 06h
	defb 0dfh,000h,000h,0dfh,0ffh,0ffh,000h,055h
	defb 055h,0aah,066h,062h,084h,07fh,055h,0aah
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,000h			; tile 07h
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,000h,0d5h
	defb 0d5h,02ah,0e6h,0a2h,044h,0ffh,0d5h,02ah
	defb 098h,089h,055h,0feh,055h,0abh,066h,023h			; tile 08h
	defb 055h,0feh,055h,0abh,098h,089h,055h,0feh
	defb 055h,0abh,066h,023h,055h,0feh,055h,0abh
	defb 098h,084h,05dh,0f8h,054h,0adh,068h,024h			; tile 09h
	defb 05dh,0f0h,054h,0a6h,098h,080h,05dh,0f8h
	defb 054h,0adh,060h,024h,05dh,0f0h,050h,0a6h
	defb 089h,048h,0d5h,08fh,04dh,0d2h,08eh,04ah			; tile 0Ah
	defb 0d5h,00fh,04dh,062h,089h,008h,0d5h,08fh
	defb 04dh,0d2h,00eh,04ah,0d5h,00fh,00dh,062h
	defb 098h,084h,05dh,0f8h,054h,0adh,068h,024h			; tile 0Bh
	defb 05dh,0f8h,054h,0adh,098h,084h,05dh,0f8h
	defb 054h,0adh,068h,024h,05dh,0f8h,054h,0adh
	defb 089h,048h,0d5h,08fh,04dh,0d2h,08eh,04ah			; tile 0Ch
	defb 0d5h,08fh,04dh,0d2h,089h,048h,0d5h,08fh
	defb 04dh,0d2h,08eh,04ah,0d5h,08fh,04dh,0d2h
	defb 0e8h,008h,0e7h,008h,0c8h,0d7h,088h,04ah			; tile 0Dh
	defb 057h,088h,048h,0d7h,088h,048h,0d7h,089h
	defb 048h,0d7h,088h,048h,0d7h,08ch,048h,0d7h
	defb 08ch,048h,0d1h,08eh,048h,0d0h,08ch,048h			; tile 0Eh
	defb 0d1h,08eh,048h,0d0h,08ch,048h,0d1h,00eh
	defb 088h,090h,00ch,008h,0d1h,00eh,008h,0e0h
	defb 088h,008h,0d7h,00ah,048h,067h,088h,048h			; tile 0Fh
	defb 0d7h,088h,048h,0d3h,088h,048h,0d1h,08ch
	defb 048h,0d0h,08ch,048h,0d1h,08eh,048h,0d0h
	defb 088h,008h,0d7h,00ah,048h,067h,088h,048h			; tile 10h
	defb 0d7h,088h,048h,0d7h,089h,048h,0d7h,088h
	defb 048h,0d7h,08ah,048h,0d7h,088h,048h,0d7h
	defb 088h,048h,0d7h,08ah,048h,0d7h,088h,048h			; tile 11h
	defb 0d7h,089h,048h,0d7h,088h,048h,0d7h,088h
	defb 048h,0d7h,088h,04ah,0d7h,088h,048h,0d7h
	defb 08eh,008h,0d1h,00eh,048h,060h,08ch,048h			; tile 12h
	defb 0d1h,08eh,048h,0d0h,08ch,048h,0d1h,08eh
	defb 048h,0d0h,08ch,048h,0d1h,08eh,048h,0d0h
	defb 008h,000h,0fdh,000h,004h,0f6h,028h,004h			; tile 13h
	defb 0fdh,008h,004h,0fdh,008h,004h,0fdh,008h
	defb 004h,0fdh,008h,024h,0fdh,008h,004h,0fdh
	defb 008h,004h,0fdh,008h,004h,0fdh,048h,004h			; tile 14h
	defb 0fdh,000h,004h,0f6h,008h,000h,0fdh,048h
	defb 004h,0fdh,008h,004h,0ffh,000h,000h,0f6h
	defb 0ffh,000h,0ffh,080h,07fh,0ffh,080h,040h			; tile 15h
	defb 0ffh,080h,040h,0dfh,08fh,04fh,0d0h,08dh
	defb 04dh,0d2h,08eh,04ah,0d4h,08fh,04dh,0d2h
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,000h			; tile 16h
	defb 0fdh,000h,004h,0fdh,0f8h,0f4h,00dh,058h
	defb 054h,02dh,068h,024h,04dh,0f8h,054h,0adh
	defb 08ch,048h,0d1h,00eh,0c8h,0d0h,00ch,008h			; tile 17h
	defb 0f1h,00eh,008h,0d0h,00ch,048h,0d1h,08eh
	defb 048h,0d0h,08ch,048h,0d1h,08eh,048h,0d0h
; B848h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_158:
	defb 080h,08fh,000h,080h,0bch,000h,000h,0b0h			; tile 00h
	defb 040h,000h,083h,040h,080h,08fh,000h,0ffh
	defb 0c3h,000h,000h,0ffh,000h,000h,0ffh,000h
; B860h. 11 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_181:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh			; tile 01h
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0fch			; tile 02h
	defb 0fch,0fch,0f8h,0f8h,0f0h,0e0h,0e0h,0e0h			; tile 03h
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h			; tile 04h
	defb 0c0h,0c0h,080h,080h,080h,080h,080h,080h			; tile 05h
	defb 0fch,0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,0e0h			; tile 06h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f8h,000h			; tile 07h
	defb 01fh,01fh,00fh,000h,000h,000h,000h,000h			; tile 08h
	defb 0e0h,0c0h,0c0h,080h,000h,000h,000h,000h			; tile 09h
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h			; tile 0Ah
; B8B8h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_18c:
	defb 07fh,07fh,07fh,07fh,07fh,0ffh,0ffh,0bfh			; tile 00h
; B8C0h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_18d:
	defb 077h,077h,077h,0f7h,0f7h,077h,0e7h,0e7h			; tile 00h
; B8C8h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_190:
	defb 09fh,09fh,05fh,05fh,0dfh,05fh,0bfh,03fh			; tile 00h
	defb 0bfh,03fh,0bfh,03fh,0bfh,03fh,0bfh,03fh
	defb 0ffh,03fh,0ffh,03fh,07fh,03fh,07fh,03fh			; tile 01h
	defb 07fh,03fh,07fh,03fh,07fh,03fh,0ffh,03fh
	defb 01fh,01fh,03fh,01fh,03fh,01fh,07fh,01fh			; tile 02h
	defb 0ffh,01fh,07fh,09fh,05fh,09fh,01fh,01fh
; B8F8h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_193:
	defb 01bh,010h,01bh,000h,01bh,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 09eh,060h,0deh,020h,0deh,020h,0deh,000h			; tile 01h
	defb 0deh,000h,0fch,000h,0fch,000h,0fch,000h
; B918h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_195:
	defb 002h,0f8h,0f9h,002h,0f8h,0f9h,002h,0f9h			; tile 00h
	defb 0f8h,002h,0f9h,0f8h,003h,0f8h,0f8h,002h
	defb 0f8h,0f8h,000h,0fch,0fch,001h,0fdh,0feh
	defb 001h,0fbh,0fch,001h,0fbh,0fch,002h,0feh			; tile 01h
	defb 0fch,006h,0fah,0fch,006h,0fbh,0fdh,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,001h,0feh,0ffh
; B948h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_1a3:
	defb 0bfh,0bfh,0f7h,0e7h,0ffh,0efh,0e7h,0ffh			; tile 00h
; B950h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_1a4:
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0cfh,0cfh			; tile 00h
	defb 0cfh,0cfh,04fh,04fh,08fh,00bh,08fh,00bh
	defb 08fh,00bh,04bh,04bh,04fh,04fh,0cfh,0cfh			; tile 01h
	defb 04fh,04fh,02fh,02fh,03fh,03fh,01fh,01fh
	defb 0e7h,0e7h,0e7h,0e7h,0d7h,0d7h,077h,0d5h			; tile 02h
	defb 0d7h,0f5h,097h,0b5h,0fdh,0bdh,0efh,0efh
	defb 0b7h,0d7h,0b7h,0d7h,06fh,0afh,0efh,0eeh			; tile 03h
	defb 05fh,05eh,03dh,03ch,0ddh,0dch,0fch,0fch
	defb 0cbh,01dh,0cbh,01dh,085h,00eh,086h,00fh			; tile 04h
	defb 083h,006h,087h,004h,046h,003h,046h,00fh
; B9A0h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_1a9:
	defb 0fch,0bch,09eh,0feh,0feh,0deh,0ffh,0dfh			; tile 00h
	defb 0ffh,0dfh,09fh,0ffh,0bbh,0dbh,0bbh,0dbh
; B9B0h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_1aa:
	defb 03ch,040h,03ch,0c2h,07eh,081h,0fbh,004h			; tile 00h
	defb 0c0h,033h,000h,081h,07fh,000h,0ffh,07eh
; B9C0h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_1ab:
	defb 07eh,0bdh,07fh,02fh,0ffh,02fh,0efh,0efh			; tile 00h
	defb 0efh,02fh,0ffh,00fh,0ffh,01fh,0ffh,00bh
; B9D0h. 24 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_1ac:
	defb 0cfh,0f0h,0ffh,0bfh,0c0h,0ffh,040h,080h			; tile 00h
	defb 0ffh,00ch,030h,0ffh,0cch,070h,0ffh,04ch
	defb 0fch,0fbh,04ch,0fch,0fbh,03bh,0b3h,08ch
	defb 0e7h,000h,0ffh,0c3h,000h,0ffh,099h,018h			; tile 01h
	defb 0e7h,01ch,01ch,0e3h,05fh,05dh,0a3h,03dh
	defb 03fh,0c3h,03ch,03ah,0c6h,0bdh,0bbh,046h
	defb 04eh,0f0h,0ffh,04eh,0f0h,0ffh,002h,000h			; tile 02h
	defb 0ffh,030h,0c0h,0ffh,030h,0c0h,0ffh,031h
	defb 0f1h,0eeh,031h,0f1h,0eeh,0edh,0cdh,032h
	defb 0b9h,010h,07fh,0b9h,010h,07fh,0aah,016h			; tile 03h
	defb 07dh,02bh,097h,0fch,02bh,093h,0f8h,02fh
	defb 091h,0feh,09dh,013h,0feh,0d4h,018h,03fh
	defb 073h,0f3h,084h,0c4h,0cch,03bh,0bfh,08ch			; tile 04h
	defb 073h,061h,01eh,0ffh,0d8h,03fh,0ffh,08ch
	defb 04fh,0cfh,090h,05fh,0dfh,0a0h,07fh,0ffh
	defb 0ffh,0fbh,004h,07eh,07eh,081h,03dh,03ch			; tile 05h
	defb 0c3h,09bh,018h,0e7h,09ah,019h,0e7h,0ffh
	defb 03dh,0c3h,05fh,0bdh,0e7h,01ah,099h,0e7h
	defb 0cfh,0cfh,010h,013h,033h,0ech,0f9h,031h			; tile 06h
	defb 0ceh,00ch,0f0h,0ffh,0e4h,0f8h,0ffh,036h
	defb 038h,03fh,012h,07ch,07fh,080h,0fch,0ffh
	defb 0d0h,018h,03fh,0c4h,010h,03fh,0c6h,008h			; tile 07h
	defb 03fh,0c6h,008h,03fh,0c6h,008h,03fh,0dah
	defb 00ch,03fh,093h,044h,077h,093h,044h,077h
	defb 00ch,07fh,0f7h,045h,032h,0ffh,0beh,080h			; tile 08h
	defb 07fh,060h,060h,09fh,03fh,03fh,0c0h,01fh
	defb 01ch,0e3h,01eh,059h,0e7h,01ch,017h,0ebh
	defb 065h,0f9h,0beh,029h,091h,0feh,0f3h,003h			; tile 09h
	defb 0fch,007h,007h,0f8h,0ffh,0ffh,000h,07fh
	defb 07fh,080h,0feh,0feh,001h,0f9h,0f8h,007h
	defb 093h,044h,077h,0d8h,00eh,07fh,0d0h,00ch			; tile 0Ah
	defb 03fh,0d0h,00ch,03fh,0dah,00ah,03fh,0d0h
	defb 002h,037h,0d0h,000h,037h,0d9h,00ah,03fh
	defb 0ebh,01ch,017h,0f1h,032h,02fh,0b1h,062h			; tile 0Bh
	defb 04fh,0d3h,042h,03fh,0f3h,032h,04fh,0b6h
	defb 043h,04fh,0c4h,063h,07fh,0f6h,071h,00fh
	defb 0b4h,019h,07fh,0b4h,019h,07fh,0a4h,019h			; tile 0Ch
	defb 07fh,0a5h,018h,07fh,0b4h,018h,07fh,0a6h
	defb 008h,06fh,0a5h,008h,06fh,0b5h,018h,07fh
	defb 046h,04dh,0fbh,09eh,04bh,0f1h,08fh,01fh			; tile 0Dh
	defb 0f1h,0eeh,017h,0f1h,0d7h,037h,0e1h,0ddh
	defb 037h,0e3h,09ch,03fh,0e7h,0bah,01fh,0edh
	defb 0d9h,00ah,03fh,0d9h,00ah,03fh,0e9h,00ah			; tile 0Eh
	defb 01fh,0e9h,00ah,01fh,0e9h,00ah,01fh,0e8h
	defb 00bh,01eh,0e0h,00bh,01eh,0e1h,00ah,01fh
	defb 0e2h,008h,01fh,0e0h,009h,01fh,0e9h,002h			; tile 0Fh
	defb 01fh,0ebh,002h,01fh,0e5h,000h,01dh,0e3h
	defb 006h,01fh,0e1h,006h,01fh,0f0h,00eh,00fh
	defb 04fh,007h,0f9h,00ch,01bh,0f3h,04dh,01eh			; tile 10h
	defb 0f3h,01fh,03eh,0e3h,01fh,036h,0e3h,03fh
	defb 01eh,0e3h,03fh,016h,0e3h,015h,036h,0e3h
	defb 014h,037h,0e3h,01fh,035h,0e3h,016h,037h			; tile 11h
	defb 0e1h,09fh,037h,0e1h,01ch,037h,0e3h,099h
	defb 038h,0e3h,02ch,089h,0f3h,0cah,09dh,0f7h
	defb 08eh,05dh,0f7h,0ceh,01dh,0f7h,05eh,00dh			; tile 12h
	defb 0f7h,0c6h,00fh,07bh,06ch,007h,0bbh,0deh
	defb 083h,01dh,0eeh,0c3h,005h,0feh,063h,001h
	defb 0feh,0feh,000h,0f4h,0f4h,000h,0ffh,0ffh			; tile 13h
	defb 000h,0b1h,081h,07eh,0c0h,0c0h,03fh,0ffh
	defb 0c1h,000h,0cbh,0c0h,000h,0fdh,082h,040h
	defb 0d6h,0d6h,069h,0d7h,0d5h,06ah,095h,0d5h			; tile 14h
	defb 06ah,0afh,0afh,050h,06bh,06bh,094h,09fh
	defb 09fh,060h,0ffh,0efh,000h,0ffh,09fh,000h
	defb 0feh,073h,001h,0ffh,0fbh,001h,0ffh,04fh			; tile 15h
	defb 001h,0deh,04eh,001h,0ffh,07fh,001h,0feh
	defb 04eh,000h,0dfh,04fh,001h,0ffh,03fh,000h
	defb 0c5h,0c0h,03eh,0fdh,0c0h,000h,0fdh,0beh			; tile 16h
	defb 040h,0cfh,0cfh,030h,0ffh,0c3h,000h,0ffh
	defb 0ffh,000h,0ffh,0feh,000h,0ffh,0bdh,000h
	defb 0deh,05eh,000h,0fch,0e4h,000h,0ffh,0ffh			; tile 17h
	defb 000h,081h,066h,0ffh,070h,080h,0ffh,07fh
	defb 0ffh,080h,0ffh,07fh,080h,0ffh,001h,080h
; BC10h. 10 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_rear_1c4:
	defb 0fbh,0a2h,0e3h,0e1h,051h,041h,0e5h,059h			; tile 00h
	defb 041h,0e1h,041h,041h,0f9h,05dh,041h,0e7h
	defb 07ah,063h,0deh,05eh,05eh,0c8h,0dch,05ch
	defb 0a4h,01fh,006h,0bch,01fh,00eh,09dh,027h			; tile 01h
	defb 00eh,096h,033h,01ch,095h,036h,01ch,09dh
	defb 03fh,019h,09fh,03dh,019h,01fh,02dh,009h
	defb 00bh,0ebh,0fbh,00bh,0ebh,0fbh,09bh,06bh			; tile 02h
	defb 07bh,0dbh,0abh,03bh,01bh,0fbh,03bh,0fbh
	defb 0dbh,09bh,0fbh,0dbh,09bh,0f7h,0d7h,097h
	defb 0f7h,004h,047h,0c3h,0a2h,083h,0cbh,0b2h			; tile 03h
	defb 083h,0c3h,082h,083h,0f3h,0bbh,083h,0cch
	defb 0f4h,0c4h,0bfh,0bch,0bch,0dbh,0bch,0bch
	defb 082h,0bch,0bch,000h,098h,018h,0c8h,0ffh			; tile 04h
	defb 000h,071h,003h,000h,0ffh,07eh,07eh,091h
	defb 08bh,0fbh,081h,087h,0c7h,0ffh,081h,0ffh
	defb 07bh,09bh,0fbh,03bh,0dbh,0fbh,07bh,0bbh			; tile 05h
	defb 03bh,05bh,07bh,05bh,0abh,0abh,02bh,0b3h
	defb 0b3h,033h,0b2h,072h,032h,0deh,0deh,09eh
	defb 0f3h,0a2h,0e3h,0e9h,051h,041h,0cdh,071h			; tile 06h
	defb 041h,0c1h,041h,041h,0d1h,079h,041h,0ebh
	defb 072h,063h,0deh,05eh,05eh,0d8h,0dch,05ch
	defb 0e7h,004h,047h,0d3h,0a2h,083h,0bbh,0c2h			; tile 07h
	defb 083h,0e3h,0e2h,0e3h,0c3h,0e3h,083h,0a4h
	defb 0c4h,084h,0bfh,0bch,0bch,0fbh,0bch,0bch
	defb 0c0h,0dch,05ch,0ebh,0ffh,001h,001h,0c3h			; tile 08h
	defb 000h,07eh,0ffh,07eh,0c9h,081h,0f9h,019h
	defb 0bfh,0ffh,025h,07fh,0ffh,0dfh,0dfh,0ffh
	defb 0bch,0bch,0fch,0fch,07ch,0fch,0deh,05eh			; tile 09h
	defb 0feh,0dch,04ch,0fch,0feh,06eh,0feh,0eeh
	defb 0eeh,0feh,06fh,0efh,0ffh,02bh,0ebh,0fbh
; BD00h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_rear_201:
	defb 000h,048h,000h,002h,040h,000h,000h,008h			; tile 00h
; BD08h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_rear_202:
	defb 07fh,000h,02dh,002h,01fh,000h,00fh,000h			; tile 00h
	defb 045h,002h,003h,000h,001h,000h,008h,000h
	defb 080h,000h,0c4h,000h,0e0h,000h,0f0h,040h			; tile 01h
	defb 0f9h,000h,0f4h,008h,0feh,000h,0bfh,040h
; BD28h. Color-set table, 1 word: the tiles of zones zanzibar_1f, zanzibar_4f. A tile-
; list record's second byte indexes it. Each word points at the color nibbles draw_list
; copies to E800h.
color_sets_zanzibar_1f_record_2:
	defw tile_colors_zanzibar_1f_record_2_00
; BD2Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_2_00:
	defb 003h,0cfh,07ah,0bdh
; BD2Eh. Tile list: record 2 of zanzibar_1f; record 1 of zanzibar_4f. 5-byte records
; (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list
; draws them.
tile_list_zanzibar_1f_record_2:
	defb 048h,000h,060h			; 8 tiles, 2 bitplanes, cell 3/0
	defw tiles_zanzibar_1f_360
	defb 088h,000h,068h			; 8 tiles, 3 bitplanes, cell 3/8
	defw tiles_zanzibar_1f_368
	defb 0ffh
; BD39h. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_360:
	defb 013h,01dh,017h,019h,01bh,01dh,013h,01dh			; tile 00h
	defb 00fh,003h,00fh,00bh,00fh,00fh,00fh,00bh
	defb 0d8h,0e0h,0c8h,0b8h,098h,068h,0a8h,058h			; tile 01h
	defb 0f8h,088h,0d8h,0e8h,0d0h,0b0h,0b0h,0d0h
	defb 01fh,019h,01fh,019h,01fh,01fh,00fh,00fh			; tile 02h
	defb 003h,003h,001h,001h,000h,000h,000h,000h
	defb 0f0h,090h,0d0h,0f0h,0f0h,0b0h,0f8h,098h			; tile 03h
	defb 0d8h,0b8h,098h,0f8h,0f0h,0f0h,060h,060h
	defb 009h,006h,00bh,00ch,00eh,009h,00ah,00dh			; tile 04h
	defb 009h,00eh,00dh,00bh,01fh,011h,01bh,015h
	defb 0f8h,0d8h,0f8h,088h,0c8h,0b8h,0d8h,0a8h			; tile 05h
	defb 0e8h,098h,0f0h,090h,0f0h,0d0h,0f0h,0b0h
	defb 01fh,017h,017h,01bh,013h,01fh,01fh,013h			; tile 06h
	defb 01fh,019h,00fh,00fh,007h,007h,000h,000h
	defb 0b0h,0d0h,0b8h,0d8h,0fch,0cch,0fch,0fch			; tile 07h
	defb 0f8h,0f8h,0c0h,0c0h,000h,000h,000h,000h
; BDB9h. 8 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_368:
	defb 003h,003h,000h,007h,004h,003h,005h,004h			; tile 00h
	defb 003h,00fh,00fh,000h,014h,01fh,003h,026h
	defb 03fh,001h,02fh,033h,000h,06bh,054h,000h
	defb 080h,080h,000h,0c0h,040h,080h,0e0h,020h			; tile 01h
	defb 0c0h,0e0h,0a0h,040h,060h,0e0h,000h,0d8h
	defb 0f8h,000h,0dch,0a4h,000h,0ach,054h,000h
	defb 05dh,06ah,000h,07eh,07dh,000h,04eh,07fh			; tile 02h
	defb 000h,05fh,07fh,020h,027h,03fh,008h,01fh
	defb 01bh,000h,01fh,013h,000h,017h,019h,000h
	defb 04ch,0f4h,000h,0f4h,04ch,000h,07ch,0fch			; tile 03h
	defb 000h,0c4h,0fch,030h,008h,0f8h,060h,0f0h
	defb 0f0h,000h,070h,0d0h,000h,0f0h,0c0h,000h
	defb 001h,001h,000h,003h,002h,001h,007h,004h			; tile 04h
	defb 003h,007h,007h,000h,01eh,01fh,000h,023h
	defb 03fh,000h,049h,076h,000h,05ch,06bh,000h
	defb 0c0h,0c0h,000h,0e0h,020h,0c0h,060h,020h			; tile 05h
	defb 0c0h,0e0h,0e0h,000h,020h,0e0h,0c0h,030h
	defb 0f0h,040h,0d8h,0e8h,000h,0c8h,038h,000h
	defb 07bh,04ch,000h,07fh,05bh,000h,06fh,07fh			; tile 06h
	defb 010h,040h,07fh,01eh,020h,03fh,002h,01fh
	defb 01fh,000h,017h,01fh,000h,013h,01dh,000h
	defb 078h,098h,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 07h
	defb 000h,0f8h,0f8h,000h,0c8h,0f8h,010h,0f0h
	defb 0f0h,000h,0f0h,0f0h,000h,0d0h,0b0h,000h
; BE79h. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_grey_fox_talk:
	defb 000h,0c0h,0ffh			; page 00h, VRAM FFC0h
	defb 084h			; copy 4
	defb 014h,018h,008h,004h
	defb 005h,000h			; 5 x 00h
	defb 083h			; copy 3
	defb 002h,001h,001h
	defb 004h,000h			; 4 x 00h
	defb 002h,0a0h			; 2 x A0h
	defb 093h			; copy 19
	defb 090h,050h,008h,008h,004h,000h,000h,004h
	defb 00ch,088h,088h,0f0h,040h,040h,020h,030h
	defb 008h,00ch,004h
	defb 003h,002h			; 3 x 02h
	defb 081h			; copy 1
	defb 003h
	defb 006h,001h			; 6 x 01h
	defb 081h			; copy 1
	defb 002h
	defb 00ah,000h			; 10 x 00h
	defb 002h,080h			; 2 x 80h
	defb 002h,040h			; 2 x 40h
	defb 002h,000h			; 2 x 00h
	defb 000h
; BEB0h. Bank tail: the ends of banks 2Dh, 2Fh and 35h over one another (game-notes "Bank tails").
tail_beb0:
	defb 02ah,029h,046h,084h,05fh,004h,0dfh,05fh,04eh,064h,09fh,0e7h,0a9h,0f6h,046h,079h
	defb 0cfh,0e9h,08fh,09eh,044h,01eh,0deh,05eh,05eh,072h,0bfh,008h,068h,009h,07eh,01ch
	defb 02ah,049h,018h,008h,07fh,041h,014h,07fh,024h,018h,036h,020h,0feh,0ffh,0ffh,05dh
	defb 009h,000h,082h,028h,07fh,003h,0ffh,082h,03fh,01ah,009h,000h,082h,002h,0d0h,004h
	defb 0ffh,081h,04fh,008h,000h,083h,004h,03fh,07fh,003h,0ffh,082h,07fh,017h,008h,000h
	defb 082h,080h,05ch,005h,0ffh,081h,0e4h,005h,000h,000h,001h,004h,020h,0e0h,002h,004h
	defb 030h,0f0h,000h,000h,080h,0f8h,00dh,000h,002h,001h,00dh,000h,002h,080h,082h,0c0h
	defb 080h,00ch,000h,002h,001h,00ch,000h,081h,080h,003h,0c0h,002h,080h,000h,004h,034h
	defb 004h,02eh,002h,032h,0ffh,02ch,004h,026h,004h,030h,006h,02ah,008h,033h,004h,034h
	defb 004h,032h,004h,02ch,004h,034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h
	defb 006h,02ch,0ffh,029h,004h,02ah,004h,030h,006h,032h,008h,033h,004h,034h,004h,032h
	defb 004h,02ch,004h,034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch
	defb 0ffh,030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h,028h,004h,032h,004h,030h
	defb 006h,033h,004h,032h,004h,035h,004h,02ah,0ffh,028h,004h,02dh,004h,026h,004h,034h
	defb 004h,026h,004h,028h,004h,036h,004h,02ah,004h,034h,008h,029h,004h,02ah,004h,035h
	defb 004h,02eh,002h,02ch,004h,031h,0ffh,028h,004h,02dh,004h,026h,004h,034h,004h,026h
	defb 004h,028h,004h,036h,004h,02ah,004h,034h,008h,035h,004h,037h,004h,033h,004h,033h
	defb 004h,032h,004h,034h,004h,036h,0ffh,02ch,004h,026h,004h,030h,006h,02ah,008h,029h
	defb 004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,030h,006h,02ah,004h,028h
	defb 004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h,026h,004h,02fh,008h,029h
	defb 004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
