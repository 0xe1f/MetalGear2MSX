; Banks 28h and 29h at 8000h and A000h. page_pair_28 maps them. gfx20_map selects them for pager_index 03h, 04h, and 0Bh to 10h.
; Besides the tile_slots_load data, bank 29h holds the VRAM streams flames_load, gas_plume_load, glider_sprites_load, boss_burst_load, and heli_debris_load read, and the tile list hud_tiles_load draws.

; 8000h. Tile list: slot 0 of zanzibar_3f, zanzibar_4f; record 6 of tower_rear; record 1
; of tower_floor_1, tower_floor_10, tower_floor_20, tower_floor_30, tower_roof,
; tower_stairs. 5-byte records (flags and tile count, color-set index, cell, tile
; pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_3f_slot_0:
	defb 046h,03eh,001h			; 6 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_3f_001
	defb 044h,025h,007h			; 4 tiles, 2 bitplanes, cell 0/7
	defw tiles_zanzibar_3f_007
	defb 045h,003h,00bh			; 5 tiles, 2 bitplanes, cell 0/11
	defw tiles_zanzibar_3f_00b
	defb 043h,03eh,011h			; 3 tiles, 2 bitplanes, cell 0/17
	defw tiles_zanzibar_3f_011
	defb 081h,013h,017h			; 1 tiles, 3 bitplanes, cell 0/23
	defw tiles_zanzibar_3f_017
	defb 042h,003h,018h			; 2 tiles, 2 bitplanes, cell 0/24
	defw tiles_zanzibar_3f_018
	defb 042h,013h,01ah			; 2 tiles, 2 bitplanes, cell 0/26
	defw tiles_zanzibar_3f_01a
	defb 041h,008h,021h			; 1 tiles, 2 bitplanes, cell 1/1
	defw tiles_zanzibar_3f_021
	defb 082h,008h,022h			; 2 tiles, 3 bitplanes, cell 1/2
	defw tiles_zanzibar_3f_022
	defb 044h,012h,026h			; 4 tiles, 2 bitplanes, cell 1/6
	defw tiles_zanzibar_3f_026
	defb 081h,013h,02ah			; 1 tiles, 3 bitplanes, cell 1/10
	defw tiles_zanzibar_3f_02a
	defb 043h,00ah,02bh			; 3 tiles, 2 bitplanes, cell 1/11
	defw tiles_zanzibar_3f_02b
	defb 041h,008h,02eh			; 1 tiles, 2 bitplanes, cell 1/14
	defw tiles_zanzibar_3f_02e
	defb 081h,008h,02fh			; 1 tiles, 3 bitplanes, cell 1/15
	defw tiles_zanzibar_3f_02f
	defb 04eh,005h,030h			; 14 tiles, 2 bitplanes, cell 1/16
	defw tiles_zanzibar_3f_030
	defb 083h,008h,03eh			; 3 tiles, 3 bitplanes, cell 1/30
	defw tiles_zanzibar_3f_03e
	defb 041h,000h,041h			; 1 tiles, 2 bitplanes, cell 2/1
	defw tiles_zanzibar_3f_041
	defb 083h,013h,043h			; 3 tiles, 3 bitplanes, cell 2/3
	defw tiles_zanzibar_3f_043
	defb 042h,002h,046h			; 2 tiles, 2 bitplanes, cell 2/6
	defw tiles_zanzibar_3f_046
	defb 086h,013h,048h			; 6 tiles, 3 bitplanes, cell 2/8
	defw tiles_zanzibar_3f_048
	defb 086h,013h,050h			; 6 tiles, 3 bitplanes, cell 2/16
	defw tiles_zanzibar_3f_050
	defb 082h,003h,056h			; 2 tiles, 3 bitplanes, cell 2/22
	defw tiles_zanzibar_3f_056
	defb 083h,025h,058h			; 3 tiles, 3 bitplanes, cell 2/24
	defw tiles_zanzibar_3f_058
	defb 085h,00ah,05bh			; 5 tiles, 3 bitplanes, cell 2/27
	defw tiles_zanzibar_3f_05b
	defb 044h,020h,060h			; 4 tiles, 2 bitplanes, cell 3/0
	defw tiles_zanzibar_3f_060
	defb 087h,005h,064h			; 7 tiles, 3 bitplanes, cell 3/4
	defw tiles_zanzibar_3f_064
	defb 002h,014h,06bh			; 2 tiles, 1 bitplane, cell 3/11
	defw tiles_zanzibar_3f_06b
	defb 002h,015h,06dh			; 2 tiles, 1 bitplane, cell 3/13
	defw tiles_zanzibar_3f_06d
	defb 001h,016h,06fh			; 1 tiles, 1 bitplane, cell 3/15
	defw tiles_zanzibar_3f_06f
	defb 005h,003h,070h			; 5 tiles, 1 bitplane, cell 3/16
	defw tiles_zanzibar_3f_070
	defb 047h,032h,075h			; 7 tiles, 2 bitplanes, cell 3/21
	defw tiles_zanzibar_3f_075
	defb 081h,008h,07ch			; 1 tiles, 3 bitplanes, cell 3/28
	defw tiles_zanzibar_3f_07c
	defb 041h,00bh,07dh			; 1 tiles, 2 bitplanes, cell 3/29
	defw tiles_zanzibar_3f_07d
	defb 082h,002h,07eh			; 2 tiles, 3 bitplanes, cell 3/30
	defw tiles_zanzibar_3f_07e
	defb 041h,000h,04eh			; 1 tiles, 2 bitplanes, cell 2/14
	defw tiles_zanzibar_3f_04e
	defb 0ffh
; 80B0h. 6 bytes that no traced table reaches.
unrefd_80b0:
	defb 001h,003h,020h,086h,089h,0ffh
; 80B6h. Tile list: slot 1 of zanzibar_3f; record 7 of tower_rear. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_3f_slot_1:
	defb 005h,019h,081h			; 5 tiles, 1 bitplane, cell 4/1
	defw tiles_zanzibar_3f_081
	defb 001h,01ah,087h			; 1 tiles, 1 bitplane, cell 4/7
	defw tiles_zanzibar_3f_087
	defb 044h,032h,08ch			; 4 tiles, 2 bitplanes, cell 4/12
	defw tiles_zanzibar_3f_08c
	defb 043h,01ch,090h			; 3 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_3f_090
	defb 041h,028h,09dh			; 1 tiles, 2 bitplanes, cell 4/29
	defw tiles_zanzibar_3f_09d
	defb 042h,01fh,09eh			; 2 tiles, 2 bitplanes, cell 4/30
	defw tiles_zanzibar_3f_09e
	defb 043h,003h,0a3h			; 3 tiles, 2 bitplanes, cell 5/3
	defw tiles_zanzibar_3f_0a3
	defb 043h,00bh,0a6h			; 3 tiles, 2 bitplanes, cell 5/6
	defw tiles_zanzibar_3f_0a6
	defb 041h,010h,0aah			; 1 tiles, 2 bitplanes, cell 5/10
	defw tiles_zanzibar_3f_0aa
	defb 082h,016h,0b0h			; 2 tiles, 3 bitplanes, cell 5/16
	defw tiles_zanzibar_3f_0b0
	defb 081h,002h,0b2h			; 1 tiles, 3 bitplanes, cell 5/18
	defw tiles_zanzibar_3f_0b2
	defb 042h,003h,0b4h			; 2 tiles, 2 bitplanes, cell 5/20
	defw tiles_zanzibar_3f_0b4
	defb 084h,00eh,0b6h			; 4 tiles, 3 bitplanes, cell 5/22
	defw tiles_zanzibar_3f_0b6
	defb 041h,019h,0bah			; 1 tiles, 2 bitplanes, cell 5/26
	defw tiles_zanzibar_3f_0ba
	defb 081h,008h,0bbh			; 1 tiles, 3 bitplanes, cell 5/27
	defw tiles_zanzibar_3f_0bb
	defb 084h,002h,0bch			; 4 tiles, 3 bitplanes, cell 5/28
	defw tiles_zanzibar_3f_0bc
	defb 08fh,002h,0c0h			; 15 tiles, 3 bitplanes, cell 6/0
	defw tiles_zanzibar_3f_0c0
	defb 082h,00ch,0d0h			; 2 tiles, 3 bitplanes, cell 6/16
	defw tiles_zanzibar_3f_0d0
	defb 084h,00fh,0d2h			; 4 tiles, 3 bitplanes, cell 6/18
	defw tiles_zanzibar_3f_0d2
	defb 082h,013h,0dah			; 2 tiles, 3 bitplanes, cell 6/26
	defw tiles_zanzibar_3f_0da
	defb 085h,013h,0e0h			; 5 tiles, 3 bitplanes, cell 7/0
	defw tiles_zanzibar_3f_0e0
	defb 082h,020h,0e5h			; 2 tiles, 3 bitplanes, cell 7/5
	defw tiles_zanzibar_3f_0e5
	defb 081h,011h,0e7h			; 1 tiles, 3 bitplanes, cell 7/7
	defw tiles_zanzibar_3f_0e7
	defb 082h,002h,0e8h			; 2 tiles, 3 bitplanes, cell 7/8
	defw tiles_zanzibar_3f_0e8
	defb 0ffh
; 812Fh. Tile list: record 4 of zanzibar_b1, zanzibar_rear. 5-byte records (flags and
; tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_b1_record_4:
	defb 085h,014h,06bh			; 5 tiles, 3 bitplanes, cell 3/11
	defw tiles_zanzibar_3f_05b
	defb 0ffh
; 8135h. An unused tile list. No table names it. Its pointers are tile starts of the lists
; above, but its counts and bitplanes do not fit the tiles there, so it is a leftover.
unrefd_tile_list_28:
	defb 003h,00ch,001h			; 3 tiles, cell 0/1
	defw tiles_zanzibar_3f_001
	defb 001h,015h,004h			; 1 tiles, cell 0/4
	defw tiles_zanzibar_3f_007
	defb 003h,014h,005h			; 3 tiles, cell 0/5
	defw tiles_zanzibar_3f_00b
	defb 043h,014h,008h			; 3 tiles, cell 0/8
	defw tiles_zanzibar_3f_011
	defb 043h,000h,00ch			; 3 tiles, cell 0/12
	defw tiles_zanzibar_3f_017
	defb 041h,015h,00fh			; 1 tiles, cell 0/15
	defw tiles_zanzibar_3f_018
	defb 04ah,016h,010h			; 10 tiles, cell 0/16
	defw tiles_zanzibar_3f_01a
	defb 046h,017h,01ah			; 6 tiles, cell 0/26
	defw tiles_zanzibar_3f_021
	defb 0ffh
; 815Eh. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_001:
	defb 000h,0feh,07eh,080h,07eh,080h,000h,000h			; tile 00h
	defb 000h,0feh,07eh,080h,07eh,080h,000h,000h
	defb 0ffh,001h,081h,001h,081h,001h,0ffh,0ffh			; tile 01h
	defb 000h,0feh,0feh,000h,0ffh,07fh,0ffh,0ffh
	defb 0ffh,001h,001h,081h,041h,081h,01fh,01fh			; tile 02h
	defb 00fh,0f1h,079h,081h,07dh,081h,001h,001h
	defb 0ffh,001h,081h,001h,081h,001h,0ffh,0ffh			; tile 03h
	defb 0ffh,001h,081h,001h,081h,001h,0ffh,0ffh
	defb 010h,0eeh,04eh,090h,01eh,0a0h,0bdh,041h			; tile 04h
	defb 078h,082h,072h,084h,066h,088h,011h,011h
	defb 0efh,001h,0b1h,021h,0e1h,041h,043h,003h			; tile 05h
	defb 087h,005h,08dh,009h,099h,011h,0ffh,0ffh
; 81BEh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_007:
	defb 0efh,077h,088h,0eeh,088h,0eeh,088h,0eeh			; tile 00h
	defb 088h,0eeh,088h,0eeh,088h,0eeh,088h,0eeh
	defb 080h,0e8h,08eh,0e6h,088h,0eeh,088h,0eeh			; tile 01h
	defb 088h,0eeh,088h,0eeh,088h,0eeh,088h,0eeh
	defb 088h,0eeh,088h,0eeh,088h,0eeh,088h,0eeh			; tile 02h
	defb 088h,0eeh,088h,0eeh,088h,0eeh,088h,0eeh
	defb 088h,0eeh,088h,0eeh,088h,0eeh,088h,0eeh			; tile 03h
	defb 088h,0eeh,088h,0eeh,008h,08eh,0e8h,06eh
; 81FEh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_00b:
	defb 017h,068h,019h,068h,011h,066h,011h,066h			; tile 00h
	defb 011h,066h,011h,066h,011h,066h,011h,066h
	defb 011h,066h,011h,066h,011h,066h,011h,066h			; tile 01h
	defb 011h,066h,011h,066h,011h,066h,011h,066h
	defb 011h,066h,091h,0e6h,091h,0a6h,091h,086h			; tile 02h
	defb 081h,096h,089h,09eh,089h,09ah,089h,098h
	defb 008h,099h,008h,059h,008h,079h,018h,069h			; tile 03h
	defb 010h,061h,010h,065h,010h,067h,011h,066h
	defb 011h,066h,011h,066h,011h,066h,011h,066h			; tile 04h
	defb 011h,066h,011h,066h,071h,086h,091h,086h
; 824Eh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_011:
	defb 0efh,001h,011h,081h,021h,081h,0a3h,043h			; tile 00h
	defb 075h,087h,075h,081h,065h,089h,011h,011h
	defb 090h,06eh,02eh,010h,03eh,000h,0cfh,083h			; tile 01h
	defb 004h,006h,00eh,008h,018h,010h,0ffh,0ffh
	defb 000h,0feh,03eh,080h,01eh,080h,0f0h,0f0h			; tile 02h
	defb 0f8h,006h,082h,000h,080h,000h,0ffh,0ffh
; 827Eh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_017:
	defb 000h,000h,000h,080h,000h,022h,080h,022h			; tile 00h
	defb 066h,0a0h,044h,044h,0f0h,000h,000h,0f8h
	defb 040h,004h,0b8h,024h,006h,0dch,002h,002h
; 8296h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_018:
	defb 000h,0ffh,000h,0ddh,022h,099h,044h,0bbh			; tile 00h
	defb 000h,0ffh,000h,0bbh,044h,099h,022h,0ddh
	defb 000h,0ffh,000h,0bbh,044h,099h,022h,0ddh			; tile 01h
	defb 000h,0ffh,000h,0ddh,022h,099h,044h,0bbh
; 82B6h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_01a:
	defb 0ffh,000h,0ffh,022h,0ddh,044h,0bbh,000h			; tile 00h
	defb 0ffh,000h,0ffh,044h,0bbh,022h,0ddh,000h
	defb 0ffh,000h,0ffh,044h,0bbh,022h,0ddh,000h			; tile 01h
	defb 0ffh,000h,0ffh,022h,0ddh,044h,0bbh,000h
; 82D6h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_021:
	defb 008h,06eh,008h,0aeh,088h,04eh,0a8h,02eh			; tile 00h
	defb 090h,036h,098h,02ah,094h,024h,092h,026h
; 82E6h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_022:
	defb 07fh,000h,000h,01dh,080h,022h,099h,040h			; tile 00h
	defb 004h,0abh,020h,000h,097h,030h,000h,09bh
	defb 028h,000h,095h,024h,000h,092h,026h,000h
	defb 0feh,000h,000h,0b8h,000h,045h,099h,000h			; tile 01h
	defb 023h,0d3h,002h,005h,0e7h,002h,00dh,0cfh
	defb 002h,01dh,09fh,012h,02dh,03fh,012h,06dh
; 8316h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_026:
	defb 0ffh,000h,080h,07fh,0ffh,07fh,0ffh,000h			; tile 00h
	defb 0ffh,07fh,09ah,01ah,0aah,02ah,0aah,02ah
	defb 0ffh,000h,001h,0feh,0ffh,0feh,0ffh,000h			; tile 01h
	defb 0ffh,0feh,0d1h,0d0h,0bbh,0bah,09bh,09ah
	defb 0aah,02ah,09dh,01dh,0ffh,07fh,0ffh,07fh			; tile 02h
	defb 0f8h,078h,0fch,07ch,0feh,07eh,0ffh,07fh
	defb 0dbh,0dah,0bbh,0bah,0ffh,0feh,0ffh,0feh			; tile 03h
	defb 01fh,01eh,03fh,03eh,07fh,07eh,0ffh,0feh
; 8356h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_02a:
	defb 010h,06eh,000h,00eh,010h,080h,09eh,000h			; tile 00h
	defb 040h,08ch,021h,001h,080h,012h,020h,092h
	defb 008h,020h,090h,004h,020h,090h,002h,024h
; 836Eh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_02b:
	defb 000h,0ffh,0ffh,000h,0ffh,000h,0e3h,01ah			; tile 00h
	defb 0c1h,03dh,0c1h,03dh,0c5h,039h,0cdh,031h
	defb 0cdh,031h,0cdh,031h,08dh,031h,083h,041h			; tile 01h
	defb 09fh,061h,08dh,031h,0c1h,001h,0ddh,021h
	defb 0cdh,031h,0cdh,031h,0cdh,031h,0cdh,031h			; tile 02h
	defb 0edh,011h,0dbh,003h,0e7h,007h,0ffh,0ffh
; 839Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_02e:
	defb 07eh,07eh,03eh,080h,09eh,040h,0a0h,020h			; tile 00h
	defb 096h,036h,09ah,028h,094h,024h,092h,026h
; 83AEh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_02f:
	defb 0feh,0feh,000h,0fch,080h,001h,0f9h,080h			; tile 00h
	defb 003h,003h,002h,005h,0e7h,0e2h,00dh,0cfh
	defb 082h,01dh,09fh,092h,02dh,03fh,012h,06dh
; 83C6h. 14 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_030:
	defb 0ffh,000h,000h,000h,07ch,07dh,07ch,07dh			; tile 00h
	defb 000h,000h,000h,0fdh,07ch,07dh,07ch,07dh
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,000h,000h,0fdh,07ch,07dh,07ch,07dh			; tile 02h
	defb 000h,000h,000h,0fdh,07ch,07dh,07ch,07dh
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 03h
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 07fh,0d2h,07fh,0d2h,07fh,0d2h,07fh,0d2h			; tile 04h
	defb 07fh,0d2h,07fh,0d2h,07fh,0d2h,07fh,0d2h
	defb 07fh,0d2h,07fh,0d2h,07eh,0d2h,07eh,0d2h			; tile 05h
	defb 07ch,0d0h,07fh,0d1h,07dh,0d1h,07dh,0d1h
	defb 07ch,0d0h,07ch,0d3h,07bh,0d3h,07bh,0d3h			; tile 06h
	defb 070h,0d0h,078h,0d7h,077h,0d7h,077h,0d7h
	defb 060h,0c0h,070h,0cfh,06fh,0cfh,06fh,0cfh			; tile 07h
	defb 060h,0c0h,060h,0dfh,05fh,0dfh,05fh,0dfh
	defb 03eh,06ah,03eh,06bh,03eh,06bh,03eh,06bh			; tile 08h
	defb 03dh,06ah,03dh,06ah,03dh,06ah,03dh,06ah
	defb 03bh,06ah,03bh,06eh,03bh,06eh,03bh,06eh			; tile 09h
	defb 037h,06ah,037h,06ah,037h,06ah,037h,06ah
	defb 02fh,06ah,02fh,07ah,02fh,07ah,02fh,07ah			; tile 0Ah
	defb 01fh,06ah,01fh,06ah,01fh,06ah,01fh,06ah
	defb 0feh,000h,001h,001h,03eh,07fh,03eh,07fh			; tile 0Bh
	defb 000h,000h,001h,07eh,03dh,07eh,03dh,07eh
	defb 001h,000h,003h,07ch,03bh,07ch,03bh,07ch			; tile 0Ch
	defb 003h,000h,007h,07ah,037h,07ah,037h,07ah
	defb 007h,002h,02fh,072h,02fh,072h,02fh,072h			; tile 0Dh
	defb 01fh,002h,01fh,062h,01fh,062h,01fh,062h
; 84A6h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_03e:
	defb 03fh,052h,0adh,03fh,052h,0adh,03fh,052h			; tile 00h
	defb 0adh,03fh,052h,02dh,0ffh,052h,02dh,07fh
	defb 0d2h,02dh,07fh,0d2h,02dh,07fh,052h,02dh
	defb 0feh,0eeh,000h,0dch,090h,001h,0b9h,0a0h			; tile 01h
	defb 003h,0f3h,040h,007h,0e7h,082h,00dh,0cfh
	defb 082h,01dh,09fh,08ah,035h,03fh,00ah,075h
	defb 000h,001h,0feh,001h,07eh,080h,03eh,07eh			; tile 02h
	defb 080h,03eh,07eh,080h,000h,001h,0feh,001h
	defb 07eh,080h,03eh,07fh,080h,03dh,07eh,080h
; 84EEh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_041:
	defb 093h,025h,093h,025h,093h,025h,093h,025h			; tile 00h
	defb 093h,025h,093h,025h,093h,025h,093h,025h
; 84FEh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_043:
	defb 0f2h,0e1h,005h,032h,021h,0c5h,032h,0e1h			; tile 00h
	defb 005h,032h,0e1h,005h,0f2h,0f1h,005h,012h
	defb 011h,0e5h,012h,0f1h,005h,012h,0f1h,005h
	defb 0fah,0f9h,005h,00ah,009h,0f5h,00ah,0f9h			; tile 01h
	defb 005h,00ah,0f9h,005h,0feh,0fdh,001h,006h
	defb 005h,0f9h,006h,0fdh,001h,006h,0fdh,001h
	defb 092h,081h,025h,092h,081h,025h,092h,081h			; tile 02h
	defb 025h,092h,081h,025h,0d2h,0c1h,025h,052h
	defb 041h,0a5h,052h,0c1h,025h,052h,0c1h,025h
; 8546h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_046:
	defb 0a8h,089h,088h,089h,088h,089h,088h,089h			; tile 00h
	defb 0a8h,089h,0a8h,0a9h,0a8h,0a9h,0a8h,0a9h
	defb 0a8h,0a1h,0a0h,0a1h,0a0h,0a1h,0a0h,0a1h			; tile 01h
	defb 0a8h,0a1h,0a8h,0a9h,0a8h,0a9h,0a8h,0a9h
; 8566h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_048:
	defb 0ffh,03fh,000h,082h,002h,03dh,082h,03eh			; tile 00h
	defb 001h,082h,03eh,001h,0bfh,01fh,000h,0a2h
	defb 002h,01dh,0a2h,00eh,011h,0a2h,00eh,011h
	defb 09fh,00fh,020h,092h,002h,02dh,092h,006h			; tile 01h
	defb 021h,092h,006h,021h,097h,007h,020h,092h
	defb 002h,025h,092h,002h,025h,092h,002h,025h
	defb 096h,000h,021h,096h,000h,021h,096h,000h			; tile 02h
	defb 021h,096h,000h,021h,092h,001h,025h,092h
	defb 001h,025h,092h,001h,025h,092h,001h,025h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,000h			; tile 03h
	defb 0ffh,000h,000h,000h,0ffh,000h,000h,052h
	defb 000h,0adh,040h,000h,0bfh,000h,0ffh,0ffh
	defb 080h,0beh,040h,080h,0beh,040h,080h,080h			; tile 04h
	defb 07eh,000h,000h,000h,0feh,000h,000h,06ch
	defb 000h,092h,004h,000h,0fah,000h,0ffh,0ffh
	defb 002h,0ffh,001h,002h,0ffh,001h,002h,003h			; tile 05h
	defb 0fdh,000h,001h,001h,0feh,001h,001h,0aah
	defb 001h,055h,002h,001h,0fdh,000h,0ffh,0ffh
; 85F6h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_050:
	defb 082h,0feh,001h,082h,0feh,001h,002h,002h			; tile 00h
	defb 07dh,000h,000h,000h,07fh,000h,000h,02ah
	defb 000h,055h,008h,000h,077h,000h,07fh,07fh
	defb 0feh,000h,0ffh,0ffh,0feh,000h,080h,0beh			; tile 01h
	defb 040h,080h,0beh,040h,0feh,0feh,001h,081h
	defb 080h,07eh,080h,0beh,040h,080h,0beh,040h
	defb 040h,07fh,080h,040h,03fh,0c0h,000h,000h			; tile 02h
	defb 0ffh,000h,000h,080h,0ffh,000h,000h,0d3h
	defb 000h,02ch,080h,000h,07fh,080h,07fh,07fh
	defb 0feh,002h,0fch,080h,0feh,000h,080h,0feh			; tile 03h
	defb 000h,0b8h,0c2h,038h,080h,0c2h,038h,080h
	defb 0c2h,000h,080h,0feh,000h,000h,000h,000h
	defb 029h,052h,0a9h,029h,052h,0a9h,021h,052h			; tile 04h
	defb 0a1h,021h,052h,0a1h,021h,052h,0a1h,021h
	defb 052h,0a1h,025h,052h,0a5h,02dh,052h,0adh
	defb 0ffh,000h,0ffh,0ffh,0ffh,000h,082h,0feh			; tile 05h
	defb 001h,082h,0feh,001h,0ffh,07fh,000h,082h
	defb 002h,07dh,082h,07eh,001h,082h,07eh,001h
; 8686h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_056:
	defb 007h,000h,0f8h,00ch,003h,000h,0f9h,0f6h			; tile 00h
	defb 000h,0fbh,0f4h,001h,00ah,005h,0f1h,009h
	defb 000h,000h,0fch,0f0h,000h,0ffh,0f8h,000h
	defb 0e0h,000h,01fh,030h,0c0h,000h,09fh,06fh			; tile 01h
	defb 000h,05fh,0afh,080h,0d0h,020h,00fh,0d0h
	defb 020h,000h,03fh,04fh,000h,0ffh,01fh,000h
; 86B6h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_058:
	defb 0ffh,000h,000h,000h,0ffh,07fh,09fh,073h			; tile 00h
	defb 07fh,09fh,066h,07fh,080h,07fh,060h,07fh
	defb 080h,000h,0d6h,055h,000h,0feh,07dh,000h
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,033h			; tile 01h
	defb 0ffh,0ffh,066h,0ffh,000h,0ffh,000h,0ffh
	defb 000h,000h,055h,055h,000h,0ffh,0ffh,000h
	defb 0feh,001h,000h,000h,0ffh,0ffh,0feh,030h			; tile 02h
	defb 0fch,0feh,064h,0fch,002h,0fdh,000h,0feh
	defb 001h,001h,094h,055h,000h,0bch,07fh,001h
; 86FEh. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_05b:
	defb 000h,000h,000h,028h,0ffh,000h,038h,028h			; tile 00h
	defb 010h,0ffh,0ffh,000h,020h,08fh,020h,08fh
	defb 020h,08fh,070h,050h,020h,0ffh,0ffh,000h
	defb 000h,000h,000h,080h,07fh,000h,000h,000h			; tile 01h
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,0d7h
	defb 038h,0c7h,000h,000h,000h,0ffh,0ffh,000h
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h			; tile 02h
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,0d7h
	defb 038h,0c7h,000h,000h,000h,0ffh,0ffh,000h
	defb 00dh,00ch,000h,007h,0fah,004h,006h,006h			; tile 03h
	defb 000h,0fch,0feh,000h,000h,0feh,000h,0fch
	defb 000h,0fch,000h,000h,000h,0feh,0feh,000h
	defb 0b0h,030h,000h,0e0h,05fh,020h,060h,060h			; tile 04h
	defb 000h,03fh,07fh,000h,000h,07fh,000h,03fh
	defb 000h,03fh,000h,000h,000h,07fh,07fh,000h
; 8776h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_060:
	defb 0bfh,076h,0ffh,000h,0bfh,076h,0ffh,000h			; tile 00h
	defb 0bfh,076h,0ffh,000h,0bfh,076h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,000h,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,000h			; tile 02h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0dfh,004h,0dfh,004h,0dfh,004h,0dfh,004h			; tile 03h
	defb 0ffh,03ch,0ffh,000h,0ffh,000h,0ffh,000h
; 87B6h. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_064:
	defb 0f0h,01fh,00fh,002h,018h,00dh,0e3h,0f8h			; tile 00h
	defb 00ch,0e2h,0f8h,00dh,0e2h,0f8h,00dh,0e2h
	defb 0f8h,00dh,0e2h,0f8h,00dh,0e2h,0f8h,00dh
	defb 0e2h,0f8h,00dh,0e2h,0f8h,00dh,0e2h,0f8h			; tile 01h
	defb 00dh,0e2h,0f8h,00dh,0e2h,0f8h,00dh,0e2h
	defb 0f8h,00dh,0e2h,0f8h,00dh,0e2h,0f8h,00dh
	defb 0e2h,0f8h,00dh,0e2h,0f8h,00dh,0e2h,0f8h			; tile 02h
	defb 00dh,0e2h,0f8h,00dh,0e2h,0f8h,00dh,0e2h
	defb 0f8h,00dh,0e7h,0f8h,00fh,000h,0ffh,0ffh
	defb 006h,0f1h,0f0h,020h,011h,0f0h,0a6h,017h			; tile 03h
	defb 070h,026h,017h,0f0h,026h,017h,0f0h,0e6h
	defb 017h,010h,086h,017h,070h,0e6h,017h,0f0h
	defb 026h,017h,0f0h,026h,017h,0f0h,026h,017h			; tile 04h
	defb 0f0h,026h,017h,0f0h,026h,017h,0f0h,026h
	defb 017h,0f0h,026h,017h,0f0h,026h,017h,0f0h
	defb 0e6h,017h,010h,086h,017h,070h,0e6h,017h			; tile 05h
	defb 0f0h,026h,017h,0f0h,026h,017h,0f0h,027h
	defb 017h,0f0h,0e7h,017h,0f0h,000h,0ffh,0ffh
	defb 07ch,002h,083h,040h,002h,0bfh,058h,01ah			; tile 06h
	defb 0bfh,058h,002h,0bfh,040h,002h,0bfh,040h
	defb 01ah,0bfh,040h,002h,0bfh,000h,07eh,0ffh
; 885Eh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_3f_06b:
	defb 008h,01ch,008h,000h,008h,01ch,01ch,01ch			; tile 00h
	defb 03eh,008h,008h,008h,000h,000h,000h,000h			; tile 01h
; 886Eh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_3f_06d:
	defb 018h,03ch,018h,000h,03ch,03ch,03ch,03ch			; tile 00h
	defb 018h,018h,018h,018h,000h,000h,000h,000h			; tile 01h
; 887Eh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_3f_06f:
	defb 000h,018h,018h,07eh,07eh,018h,018h,000h			; tile 00h
; 8886h. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_3f_070:
	defb 0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,000h			; tile 00h
	defb 0e8h,0e8h,0e8h,0efh,0e0h,0ffh,0ffh,0ffh			; tile 01h
	defb 017h,017h,017h,0f7h,007h,0ffh,0ffh,0ffh			; tile 02h
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,0efh,0e8h,0e8h			; tile 03h
	defb 0ffh,0ffh,0ffh,0ffh,007h,0f7h,017h,017h			; tile 04h
; 88AEh. 7 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_075:
	defb 0ffh,000h,000h,080h,000h,080h,01fh,09fh			; tile 00h
	defb 010h,090h,017h,097h,017h,097h,017h,097h
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh			; tile 01h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,000h,001h,000h,001h,0f8h,0f9h			; tile 02h
	defb 008h,009h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h
	defb 017h,097h,017h,097h,017h,097h,017h,097h			; tile 03h
	defb 017h,097h,017h,097h,017h,097h,017h,097h
	defb 0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h			; tile 04h
	defb 0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h
	defb 017h,097h,017h,097h,017h,097h,017h,097h			; tile 05h
	defb 010h,090h,01fh,09fh,000h,080h,000h,080h
	defb 0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h			; tile 06h
	defb 008h,009h,0f8h,0f9h,000h,001h,000h,001h
; 891Eh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_07c:
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,055h			; tile 00h
	defb 000h,0ffh,055h,000h,000h,000h,0ffh,000h
	defb 081h,002h,081h,0bdh,002h,081h,081h,07eh
; 8936h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_07d:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 00h
	defb 0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh
; 8946h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_07e:
	defb 0f7h,000h,007h,010h,0f7h,007h,010h,0f4h			; tile 00h
	defb 007h,0d0h,034h,0c7h,050h,0b7h,047h,053h
	defb 0b4h,047h,050h,0b7h,047h,057h,0b0h,047h
	defb 0efh,000h,0e0h,008h,0efh,0e0h,008h,02fh			; tile 01h
	defb 0e0h,00bh,02ch,0e3h,00ah,0edh,0e2h,0cah
	defb 02dh,0e2h,00ah,0edh,0e2h,0eah,008h,0e2h
; 8976h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_04e:
	defb 093h,035h,093h,035h,09bh,03dh,09bh,03dh			; tile 00h
	defb 09bh,03dh,09bh,03dh,09bh,02dh,093h,025h
; 8986h. 8 bytes that no traced table reaches.
unrefd_8986:
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; 898Eh. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_3f_081:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 0ffh,000h,0ffh,080h,080h,080h,080h,080h			; tile 01h
	defb 087h,084h,09ch,094h,094h,094h,095h,096h			; tile 02h
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 04h
; 89B6h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_3f_087:
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh			; tile 00h
; 89BEh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_08c:
	defb 0f8h,0f6h,0f8h,0f6h,0f8h,0f6h,0f8h,0f6h			; tile 00h
	defb 0f8h,0f6h,0f8h,0f6h,0f8h,0f6h,0f8h,0f6h
	defb 00fh,0efh,00fh,0efh,00fh,0efh,00fh,0efh			; tile 01h
	defb 00fh,0efh,00fh,0efh,00fh,0efh,00fh,0efh
	defb 0f8h,0f6h,0f8h,0f6h,0f8h,0f6h,0f8h,0f6h			; tile 02h
	defb 0f8h,0f6h,0f8h,0f7h,0f8h,0f7h,0ffh,0ffh
	defb 00fh,0efh,00fh,0efh,00fh,0efh,00fh,0efh			; tile 03h
	defb 00fh,0efh,00fh,0efh,00fh,0efh,0ffh,0ffh
; 89FEh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_090:
	defb 0ffh,07fh,0c0h,0ffh,080h,0ffh,080h,0ffh			; tile 00h
	defb 080h,0ffh,080h,0ffh,080h,0ffh,080h,0ffh
	defb 0ffh,0fch,001h,0feh,0f1h,0feh,0a9h,096h			; tile 01h
	defb 009h,0f6h,029h,096h,009h,0f6h,029h,096h
	defb 0ffh,0fch,003h,0feh,001h,0feh,001h,0feh			; tile 02h
	defb 001h,0feh,001h,0feh,001h,0feh,001h,0feh
; 8A2Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_09d:
	defb 000h,0ffh,000h,0ffh,0ffh,000h,000h,000h			; tile 00h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
; 8A3Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_09e:
	defb 000h,0ffh,0ffh,000h,0ffh,000h,081h,07eh			; tile 00h
	defb 07fh,080h,061h,080h,07fh,09eh,07fh,09eh
	defb 07fh,080h,060h,080h,06eh,080h,06eh,080h			; tile 01h
	defb 066h,080h,06eh,080h,06eh,080h,060h,080h
; 8A5Eh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_0a3:
	defb 090h,006h,0f0h,086h,0c0h,0b6h,0c0h,036h			; tile 00h
	defb 000h,006h,000h,0feh,000h,0feh,000h,0feh
	defb 030h,0edh,030h,0edh,030h,0edh,030h,0edh			; tile 01h
	defb 0f0h,02dh,010h,001h,0f0h,009h,000h,0d9h
	defb 07ch,0fdh,0fch,0fdh,0fch,0fdh,0fch,0fdh			; tile 02h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,0ffh,000h
; 8A8Eh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_0a6:
	defb 0d0h,0c0h,0dfh,0c0h,0dfh,0cfh,0dfh,0cfh			; tile 00h
	defb 0dfh,0cfh,0ffh,0dfh,0dfh,0cfh,0ffh,0ffh
	defb 000h,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 017h,003h,0f7h,003h,0f7h,0f3h,0f7h,0f3h			; tile 02h
	defb 0f7h,0f3h,0ffh,0f7h,0f7h,0f3h,0ffh,0ffh
; 8ABEh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_0aa:
	defb 000h,000h,0ffh,000h,080h,07fh,000h,000h			; tile 00h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,000h,000h
; 8ACEh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0b0:
	defb 000h,000h,000h,000h,000h,0ffh,070h,078h			; tile 00h
	defb 0bfh,0d5h,0cch,04eh,0f5h,0cch,04eh,0cch
	defb 0fch,0bfh,079h,078h,0feh,000h,000h,0ffh
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h			; tile 01h
	defb 0ffh,0c0h,000h,03fh,0dah,000h,025h,000h
	defb 000h,0ffh,0afh,000h,050h,000h,000h,0ffh
; 8AFEh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0b2:
	defb 0cfh,000h,008h,000h,000h,000h,0ffh,000h			; tile 00h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,000h
	defb 000h,0ffh,0ffh,000h,000h,000h,000h,000h
; 8B16h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_0b4:
	defb 040h,001h,0f8h,0b9h,0f8h,0b9h,0f8h,0b9h			; tile 00h
	defb 0fah,0b9h,0feh,0b9h,0fch,001h,0f8h,001h
	defb 000h,001h,0fah,0e9h,0feh,0f9h,0bah,041h			; tile 01h
	defb 0a6h,081h,004h,0fbh,0fch,003h,000h,0ffh
; 8B36h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0b6:
	defb 0ffh,090h,067h,0f7h,038h,040h,0efh,0f0h			; tile 00h
	defb 000h,01dh,0e5h,000h,0ffh,00dh,002h,0fah
	defb 018h,000h,0ffh,0ffh,000h,000h,000h,000h
	defb 07fh,0c9h,032h,0ffh,04ch,020h,0ffh,047h			; tile 01h
	defb 020h,0f8h,047h,020h,0ffh,040h,020h,0ffh
	defb 0c0h,020h,0ffh,0ffh,000h,000h,000h,000h
	defb 077h,082h,035h,037h,0c2h,000h,037h,0c2h			; tile 02h
	defb 000h,037h,0c2h,000h,0b3h,0c2h,000h,0ffh
	defb 0c2h,000h,07fh,0ffh,000h,03fh,0ffh,000h
	defb 030h,0cfh,030h,037h,0c8h,000h,037h,0c9h			; tile 03h
	defb 000h,037h,0c9h,000h,037h,0c8h,000h,03fh
	defb 04fh,000h,07fh,07fh,000h,000h,000h,000h
; 8B96h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_3f_0ba:
	defb 07fh,000h,080h,000h,080h,000h,098h,038h			; tile 00h
	defb 080h,000h,098h,038h,080h,000h,098h,038h
; 8BA6h. 0 tiles of 3 bitplanes (24 bytes each) and 23 bytes after them up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0bb:
	defb 080h,000h,0ffh,098h,000h,0c6h,080h,000h			; tile 00h
	defb 0feh,080h,000h,0feh,080h,000h,0feh,0ffh
	defb 080h,07eh,000h,07eh,080h,080h,000h
; 8BBDh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0bc:
	defb 001h,003h,0fch,0fch,001h,002h,0feh,007h			; tile 00h
	defb 000h,0feh,001h,006h,0fch,001h,002h,0fch
	defb 001h,002h,0fch,001h,002h,0fch,001h,002h
	defb 0fch,001h,002h,07eh,007h,000h,07eh,001h			; tile 01h
	defb 006h,07ch,001h,002h,07ch,001h,002h,002h
	defb 003h,07ch,07eh,002h,000h,000h,000h,000h
	defb 001h,0feh,001h,0ffh,0feh,001h,0ffh,0f8h			; tile 02h
	defb 007h,0fch,0f0h,00ch,0f9h,070h,089h,0fah
	defb 0f0h,00bh,0fah,001h,0fbh,0fbh,004h,0fbh
	defb 000h,07fh,000h,07fh,07fh,000h,0ffh,01fh			; tile 03h
	defb 0e0h,03fh,00fh,030h,09fh,00eh,091h,05fh
	defb 08fh,0d0h,0dfh,000h,0dfh,0dfh,020h,0dfh
; 8C1Dh. 15 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0c0:
	defb 07fh,000h,080h,07fh,000h,080h,0ffh,000h			; tile 00h
	defb 0ffh,0ffh,000h,0ffh,0bfh,000h,0c0h,0c1h
	defb 000h,0beh,0e0h,03fh,080h,0e0h,03fh,080h
	defb 0f6h,009h,000h,0f6h,009h,000h,0f6h,009h			; tile 01h
	defb 0f0h,0f6h,009h,0f0h,0f6h,009h,010h,0f2h
	defb 029h,010h,010h,0e9h,010h,010h,0e9h,010h
	defb 07fh,001h,080h,02bh,054h,081h,07fh,000h			; tile 02h
	defb 080h,000h,07fh,080h,000h,000h,000h,0ffh
	defb 000h,000h,000h,001h,0feh,07eh,07fh,080h
	defb 0e1h,03eh,081h,0ffh,000h,0feh,001h,000h			; tile 03h
	defb 000h,001h,080h,001h,000h,07fh,000h,0c0h
	defb 000h,000h,0e0h,000h,000h,0f0h,000h,000h
	defb 01fh,000h,0e0h,0ffh,03ch,000h,0e1h,022h			; tile 04h
	defb 01ch,0fch,022h,000h,0fch,02eh,010h,0f4h
	defb 022h,010h,0f0h,022h,010h,0f0h,022h,010h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 05h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 06ch,004h,090h,06ch,004h,090h,06ch,004h			; tile 06h
	defb 090h,06ch,004h,090h,06fh,004h,093h,068h
	defb 007h,090h,06fh,000h,093h,06eh,002h,090h
	defb 06fh,002h,091h,06fh,002h,091h,06fh,002h			; tile 07h
	defb 091h,06eh,003h,090h,06fh,000h,090h,060h
	defb 01fh,080h,060h,000h,080h,07fh,000h,080h
	defb 07fh,000h,080h,07fh,000h,080h,0ffh,07fh			; tile 08h
	defb 000h,080h,000h,080h,080h,000h,080h,0feh
	defb 001h,0ffh,0cdh,012h,0ffh,0cbh,014h,0ffh
	defb 0feh,001h,000h,0feh,001h,000h,0fch,0ffh			; tile 09h
	defb 000h,001h,000h,001h,001h,000h,001h,07fh
	defb 080h,0ffh,0b3h,044h,0ffh,0d3h,024h,0ffh
	defb 000h,026h,000h,024h,05ah,018h,024h,05ah			; tile 0Ah
	defb 018h,024h,0dah,018h,0fch,002h,000h,000h
	defb 0feh,000h,000h,000h,000h,0ffh,000h,000h
	defb 000h,054h,054h,054h,000h,054h,000h,000h			; tile 0Bh
	defb 000h,0ffh,055h,000h,0ffh,000h,000h,000h
	defb 000h,000h,0ffh,000h,000h,0ffh,07fh,008h
	defb 0ffh,07fh,01ch,0ffh,07fh,000h,0ffh,07fh			; tile 0Ch
	defb 036h,0ffh,07fh,000h,000h,000h,000h,000h
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh
	defb 087h,0e9h,01eh,083h,0e4h,01fh,083h,0dch			; tile 0Dh
	defb 03fh,085h,0dah,03fh,017h,068h,03fh,0abh
	defb 054h,0ffh,02eh,0d1h,03eh,0ffh,000h,0ffh
	defb 0c4h,0f8h,01ch,08ch,0d0h,03ch,083h,0ddh			; tile 0Eh
	defb 03eh,023h,09dh,07eh,06ah,014h,07eh,0d5h
	defb 02ah,0ffh,0b7h,0c8h,03fh,0ffh,000h,0ffh
; 8D85h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0d0:
	defb 000h,0ffh,000h,000h,080h,07fh,007h,098h			; tile 00h
	defb 067h,021h,086h,079h,038h,081h,06fh,038h
	defb 086h,061h,021h,098h,067h,000h,0ffh,000h
	defb 001h,0feh,001h,001h,002h,0fdh,0e1h,01ah			; tile 01h
	defb 0e5h,085h,062h,09dh,01dh,082h,0f1h,01dh
	defb 062h,081h,085h,01ah,061h,001h,0feh,001h
; 8DB5h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0d2:
	defb 0ffh,000h,080h,0ffh,080h,07fh,0aah,080h			; tile 00h
	defb 02ah,0d5h,0aah,02ah,0d5h,0aah,02ah,0ffh
	defb 080h,02ah,0aah,080h,02ah,000h,000h,000h
	defb 0ffh,000h,000h,0ffh,000h,0feh,0abh,000h			; tile 01h
	defb 0aah,055h,0aah,0aah,055h,0aah,0aah,0ffh
	defb 000h,0aah,0abh,000h,0aah,000h,000h,000h
	defb 080h,080h,07fh,000h,000h,080h,0beh,080h			; tile 02h
	defb 03fh,0bdh,080h,003h,082h,0b8h,007h,095h
	defb 0a0h,01eh,08bh,0a0h,01eh,097h,080h,038h
	defb 006h,004h,0fah,00eh,004h,002h,0feh,004h			; tile 03h
	defb 0fah,0feh,004h,002h,006h,0fch,002h,07eh
	defb 084h,07ah,07eh,084h,07ah,0feh,004h,002h
; 8E15h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0da:
	defb 081h,0beh,000h,081h,0a0h,01eh,081h,0a0h			; tile 00h
	defb 01eh,0bfh,080h,000h,080h,080h,000h,080h
	defb 080h,07fh,000h,0ffh,0ffh,000h,000h,000h
	defb 004h,0fch,002h,004h,084h,07ah,004h,084h			; tile 01h
	defb 07ah,0fch,004h,002h,004h,004h,002h,000h
	defb 000h,0feh,000h,0ffh,0ffh,000h,001h,001h
; 8E45h. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0e0:
	defb 00ch,0f0h,00fh,018h,080h,07fh,031h,080h			; tile 00h
	defb 07fh,0eah,008h,077h,000h,000h,000h,000h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,000h,000h
	defb 045h,0bah,044h,089h,000h,0feh,011h,080h			; tile 01h
	defb 07eh,0ffh,000h,020h,000h,000h,000h,000h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,000h,000h
	defb 000h,001h,001h,000h,001h,015h,000h,001h			; tile 02h
	defb 001h,054h,0ffh,001h,0feh,0ffh,001h,000h
	defb 001h,001h,03ch,03ch,0c2h,000h,07ch,002h
	defb 0ffh,000h,0ffh,000h,000h,000h,001h,080h			; tile 03h
	defb 07eh,0ffh,000h,000h,001h,0feh,000h,000h
	defb 080h,07fh,003h,080h,07fh,0f6h,000h,00fh
	defb 0ffh,000h,0ffh,000h,000h,000h,001h,080h			; tile 04h
	defb 07eh,0ffh,000h,000h,005h,0fah,004h,009h
	defb 080h,07eh,011h,080h,07eh,0bfh,000h,060h
; 8EBDh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0e5:
	defb 01ch,07ch,0ffh,042h,07eh,043h,010h,0e6h			; tile 00h
	defb 089h,028h,0c6h,081h,098h,0c6h,081h,048h
	defb 044h,0c3h,088h,000h,0c7h,099h,000h,0c7h
	defb 00eh,03eh,0ffh,021h,03fh,0a1h,008h,073h			; tile 01h
	defb 0c4h,010h,063h,0c0h,04ch,063h,0c0h,024h
	defb 022h,0e1h,004h,000h,003h,0e8h,000h,0e7h
; 8EEDh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0e7:
	defb 0c0h,0c0h,000h,02fh,0e5h,02fh,0e0h,0e0h			; tile 00h
	defb 0e0h,000h,000h,0ffh,0ffh,000h,000h,000h
	defb 000h,0ffh,000h,000h,000h,0ffh,000h,000h
; 8F05h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_3f_0e8:
	defb 0f8h,001h,0f6h,0feh,001h,0f0h,0feh,007h			; tile 00h
	defb 0f0h,0feh,007h,0f0h,0feh,007h,0f0h,0feh
	defb 007h,0f0h,0feh,007h,0f0h,0feh,007h,0f0h
	defb 01fh,010h,0efh,0efh,010h,00fh,0efh,0f0h			; tile 01h
	defb 00fh,0efh,0f0h,00fh,0efh,0f0h,00fh,0efh
	defb 0f0h,00fh,0efh,0f0h,00fh,0efh,0f0h,00fh
; 8F35h. Tile list: slot 1 of zanzibar_4f; record 8 of prison_b1. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_4f_slot_1:
	defb 041h,000h,081h			; 1 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_4f_081
	defb 042h,003h,082h			; 2 tiles, 2 bitplanes, cell 4/2
	defw tiles_zanzibar_4f_082
	defb 001h,005h,084h			; 1 tiles, 1 bitplane, cell 4/4
	defw tiles_zanzibar_4f_084
	defb 041h,005h,085h			; 1 tiles, 2 bitplanes, cell 4/5
	defw tiles_zanzibar_4f_085
	defb 004h,005h,086h			; 4 tiles, 1 bitplane, cell 4/6
	defw tiles_zanzibar_4f_086
	defb 001h,006h,08ah			; 1 tiles, 1 bitplane, cell 4/10
	defw tiles_zanzibar_4f_08a
	defb 001h,01bh,08bh			; 1 tiles, 1 bitplane, cell 4/11
	defw tiles_zanzibar_4f_08b
	defb 043h,019h,08ch			; 3 tiles, 2 bitplanes, cell 4/12
	defw tiles_zanzibar_4f_08c
	defb 041h,001h,08fh			; 1 tiles, 2 bitplanes, cell 4/15
	defw tiles_zanzibar_4f_08f
	defb 042h,009h,090h			; 2 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_4f_090
	defb 081h,00eh,092h			; 1 tiles, 3 bitplanes, cell 4/18
	defw tiles_zanzibar_4f_092
	defb 041h,01bh,093h			; 1 tiles, 2 bitplanes, cell 4/19
	defw tiles_zanzibar_4f_093
	defb 081h,013h,094h			; 1 tiles, 3 bitplanes, cell 4/20
	defw tiles_zanzibar_4f_094
	defb 042h,00ch,095h			; 2 tiles, 2 bitplanes, cell 4/21
	defw tiles_zanzibar_4f_095
	defb 041h,005h,097h			; 1 tiles, 2 bitplanes, cell 4/23
	defw tiles_zanzibar_4f_097
	defb 041h,001h,09bh			; 1 tiles, 2 bitplanes, cell 4/27
	defw tiles_zanzibar_4f_09b
	defb 049h,003h,09ch			; 9 tiles, 2 bitplanes, cell 4/28
	defw tiles_zanzibar_4f_09c
	defb 003h,01eh,0a5h			; 3 tiles, 1 bitplane, cell 5/5
	defw tiles_zanzibar_4f_0a5
	defb 081h,029h,0a8h			; 1 tiles, 3 bitplanes, cell 5/8
	defw tiles_zanzibar_4f_0a8
	defb 043h,020h,0a9h			; 3 tiles, 2 bitplanes, cell 5/9
	defw tiles_zanzibar_4f_0a9
	defb 002h,021h,0ach			; 2 tiles, 1 bitplane, cell 5/12
	defw tiles_zanzibar_4f_0ac
	defb 042h,021h,0aeh			; 2 tiles, 2 bitplanes, cell 5/14
	defw tiles_zanzibar_4f_0ae
	defb 001h,020h,0b0h			; 1 tiles, 1 bitplane, cell 5/16
	defw tiles_zanzibar_4f_0b0
	defb 044h,022h,0b1h			; 4 tiles, 2 bitplanes, cell 5/17
	defw tiles_zanzibar_4f_0b1
	defb 082h,013h,0bah			; 2 tiles, 3 bitplanes, cell 5/26
	defw tiles_zanzibar_4f_0ba
	defb 043h,026h,0bch			; 3 tiles, 2 bitplanes, cell 5/28
	defw tiles_zanzibar_4f_0bc
	defb 081h,029h,0bfh			; 1 tiles, 3 bitplanes, cell 5/31
	defw tiles_zanzibar_4f_0bf
	defb 041h,027h,0c0h			; 1 tiles, 2 bitplanes, cell 6/0
	defw tiles_zanzibar_4f_0c0
	defb 083h,027h,0c1h			; 3 tiles, 3 bitplanes, cell 6/1
	defw tiles_zanzibar_4f_0c1
	defb 081h,00ah,0c4h			; 1 tiles, 3 bitplanes, cell 6/4
	defw tiles_zanzibar_4f_0c4
	defb 081h,033h,0c5h			; 1 tiles, 3 bitplanes, cell 6/5
	defw tiles_zanzibar_4f_0c5
	defb 041h,018h,0c6h			; 1 tiles, 2 bitplanes, cell 6/6
	defw tiles_zanzibar_4f_0c6
	defb 041h,02ch,0c7h			; 1 tiles, 2 bitplanes, cell 6/7
	defw tiles_zanzibar_4f_0c7
	defb 082h,024h,0cah			; 2 tiles, 3 bitplanes, cell 6/10
	defw tiles_zanzibar_4f_0ca
	defb 082h,029h,0cch			; 2 tiles, 3 bitplanes, cell 6/12
	defw tiles_zanzibar_4f_0cc
	defb 082h,00ah,0ceh			; 2 tiles, 3 bitplanes, cell 6/14
	defw tiles_zanzibar_4f_0ce
	defb 08ch,02bh,0d0h			; 12 tiles, 3 bitplanes, cell 6/16
	defw tiles_zanzibar_4f_0d0
	defb 084h,02dh,0dch			; 4 tiles, 3 bitplanes, cell 6/28
	defw tiles_zanzibar_4f_0dc
	defb 085h,011h,0e0h			; 5 tiles, 3 bitplanes, cell 7/0
	defw tiles_zanzibar_4f_0e0
	defb 042h,03fh,0e5h			; 2 tiles, 2 bitplanes, cell 7/5
	defw tiles_zanzibar_4f_0e5
	defb 085h,017h,0e7h			; 5 tiles, 3 bitplanes, cell 7/7
	defw tiles_zanzibar_4f_0e7
	defb 082h,02dh,0f0h			; 2 tiles, 3 bitplanes, cell 7/16
	defw tiles_zanzibar_4f_0f0
	defb 043h,02dh,0f2h			; 3 tiles, 2 bitplanes, cell 7/18
	defw tiles_zanzibar_4f_0f2
	defb 084h,020h,0f5h			; 4 tiles, 3 bitplanes, cell 7/21
	defw tiles_zanzibar_4f_0f5
	defb 085h,027h,0f9h			; 5 tiles, 3 bitplanes, cell 7/25
	defw tiles_zanzibar_4f_0f9
	defb 081h,004h,0feh			; 1 tiles, 3 bitplanes, cell 7/30
	defw tiles_zanzibar_4f_0fe
	defb 081h,021h,0ffh			; 1 tiles, 3 bitplanes, cell 7/31
	defw tiles_zanzibar_4f_0ff
	defb 082h,013h,098h			; 2 tiles, 3 bitplanes, cell 4/24
	defw tiles_zanzibar_4f_098
	defb 041h,025h,09ah			; 1 tiles, 2 bitplanes, cell 4/26
	defw tiles_zanzibar_4f_09a
	defb 0ffh
; 902Bh. Tile list: slot 2 of zanzibar_4f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_4f_slot_2:
	defb 003h,01dh,001h			; 3 tiles, 1 bitplane, cell 0/1
	defw tiles_zanzibar_4f_101
	defb 043h,040h,004h			; 3 tiles, 2 bitplanes, cell 0/4
	defw tiles_zanzibar_4f_104
	defb 045h,041h,007h			; 5 tiles, 2 bitplanes, cell 0/7
	defw tiles_zanzibar_4f_107
	defb 001h,022h,010h			; 1 tiles, 1 bitplane, cell 0/16
	defw tiles_zanzibar_4f_110
	defb 055h,025h,011h			; 21 tiles, 2 bitplanes, cell 0/17
	defw tiles_zanzibar_4f_111
	defb 049h,041h,026h			; 9 tiles, 2 bitplanes, cell 1/6
	defw tiles_zanzibar_4f_126
	defb 041h,028h,02fh			; 1 tiles, 2 bitplanes, cell 1/15
	defw tiles_zanzibar_4f_12f
	defb 042h,017h,030h			; 2 tiles, 2 bitplanes, cell 1/16
	defw tiles_zanzibar_4f_130
	defb 001h,040h,032h			; 1 tiles, 1 bitplane, cell 1/18
	defw tiles_zanzibar_4f_132
	defb 042h,03eh,033h			; 2 tiles, 2 bitplanes, cell 1/19
	defw tiles_zanzibar_4f_133
	defb 044h,03ah,040h			; 4 tiles, 2 bitplanes, cell 2/0
	defw tiles_zanzibar_4f_140
	defb 091h,041h,04fh			; 17 tiles, 3 bitplanes, cell 2/15
	defw tiles_zanzibar_4f_14f
	defb 0ffh
; 9068h. Tile list: slot 3 of zanzibar_4f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_4f_slot_3:
	defb 045h,033h,081h			; 5 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_4f_181
	defb 050h,034h,090h			; 16 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_4f_190
	defb 045h,035h,0a0h			; 5 tiles, 2 bitplanes, cell 5/0
	defw tiles_zanzibar_4f_1a0
	defb 045h,036h,0a5h			; 5 tiles, 2 bitplanes, cell 5/5
	defw tiles_zanzibar_4f_1a5
	defb 042h,035h,0aah			; 2 tiles, 2 bitplanes, cell 5/10
	defw tiles_zanzibar_4f_1aa
	defb 093h,034h,0b0h			; 19 tiles, 3 bitplanes, cell 5/16
	defw tiles_zanzibar_4f_1b0
	defb 086h,035h,0d0h			; 6 tiles, 3 bitplanes, cell 6/16
	defw tiles_zanzibar_4f_1d0
	defb 081h,036h,0d6h			; 1 tiles, 3 bitplanes, cell 6/22
	defw tiles_zanzibar_4f_1d6
	defb 088h,037h,0d7h			; 8 tiles, 3 bitplanes, cell 6/23
	defw tiles_zanzibar_4f_1d7
	defb 083h,038h,0e0h			; 3 tiles, 3 bitplanes, cell 7/0
	defw tiles_zanzibar_4f_1e0
	defb 081h,033h,0f0h			; 1 tiles, 3 bitplanes, cell 7/16
	defw tiles_zanzibar_4f_1f0
	defb 0ffh
; 90A0h. Tile list: slot 4 of zanzibar_4f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_4f_slot_4:
	defb 042h,025h,001h			; 2 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_4f_201
	defb 042h,017h,003h			; 2 tiles, 2 bitplanes, cell 0/3
	defw tiles_zanzibar_4f_203
	defb 081h,01ch,005h			; 1 tiles, 3 bitplanes, cell 0/5
	defw tiles_zanzibar_4f_205
	defb 002h,02bh,008h			; 2 tiles, 1 bitplane, cell 0/8
	defw tiles_zanzibar_4f_208
	defb 003h,019h,00ah			; 3 tiles, 1 bitplane, cell 0/10
	defw tiles_zanzibar_4f_20a
	defb 003h,018h,00dh			; 3 tiles, 1 bitplane, cell 0/13
	defw tiles_zanzibar_4f_20d
	defb 057h,017h,010h			; 23 tiles, 2 bitplanes, cell 0/16
	defw tiles_zanzibar_4f_210
	defb 048h,038h,028h			; 8 tiles, 2 bitplanes, cell 1/8
	defw tiles_zanzibar_4f_228
	defb 047h,025h,030h			; 7 tiles, 2 bitplanes, cell 1/16
	defw tiles_zanzibar_4f_230
	defb 045h,039h,038h			; 5 tiles, 2 bitplanes, cell 1/24
	defw tiles_zanzibar_4f_238
	defb 043h,01fh,03dh			; 3 tiles, 2 bitplanes, cell 1/29
	defw tiles_zanzibar_4f_23d
	defb 042h,01bh,040h			; 2 tiles, 2 bitplanes, cell 2/0
	defw tiles_zanzibar_4f_240
	defb 041h,032h,042h			; 1 tiles, 2 bitplanes, cell 2/2
	defw tiles_zanzibar_4f_242
	defb 041h,010h,043h			; 1 tiles, 2 bitplanes, cell 2/3
	defw tiles_zanzibar_4f_243
	defb 044h,020h,044h			; 4 tiles, 2 bitplanes, cell 2/4
	defw tiles_zanzibar_4f_244
	defb 083h,02bh,04dh			; 3 tiles, 3 bitplanes, cell 2/13
	defw tiles_zanzibar_4f_24d
	defb 09fh,01ch,050h			; 31 tiles, 3 bitplanes, cell 2/16
	defw tiles_zanzibar_4f_250
	defb 0ffh
; 90F6h. Tile list: slot 5 of zanzibar_4f; record 11 of prison_b1. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_4f_slot_5:
	defb 003h,01dh,081h			; 3 tiles, 1 bitplane, cell 4/1
	defw tiles_zanzibar_4f_281
	defb 001h,01ch,084h			; 1 tiles, 1 bitplane, cell 4/4
	defw tiles_zanzibar_4f_284
	defb 044h,01dh,085h			; 4 tiles, 2 bitplanes, cell 4/5
	defw tiles_zanzibar_4f_285
	defb 002h,01ch,0a0h			; 2 tiles, 1 bitplane, cell 5/0
	defw tiles_zanzibar_4f_2a0
	defb 044h,043h,0a2h			; 4 tiles, 2 bitplanes, cell 5/2
	defw tiles_zanzibar_4f_2a2
	defb 043h,01ch,0a6h			; 3 tiles, 2 bitplanes, cell 5/6
	defw tiles_zanzibar_4f_2a6
	defb 044h,038h,0a9h			; 4 tiles, 2 bitplanes, cell 5/9
	defw tiles_zanzibar_4f_2a9
	defb 044h,017h,0b0h			; 4 tiles, 2 bitplanes, cell 5/16
	defw tiles_zanzibar_4f_2b0
	defb 087h,01ch,0b8h			; 7 tiles, 3 bitplanes, cell 5/24
	defw tiles_zanzibar_4f_2b8
	defb 0ffh
; 9124h. Tile list: record 2 of zanzibar_4f. 5-byte records (flags and tile count,
; color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_4f_record_2:
	defb 005h,003h,070h			; 5 tiles, 1 bitplane, cell 3/16
	defw tiles_zanzibar_3f_070
	defb 047h,006h,075h			; 7 tiles, 2 bitplanes, cell 3/21
	defw tiles_zanzibar_3f_075
	defb 081h,006h,07ch			; 1 tiles, 3 bitplanes, cell 3/28
	defw tiles_zanzibar_3f_07c
	defb 041h,00bh,07dh			; 1 tiles, 2 bitplanes, cell 3/29
	defw tiles_zanzibar_3f_07d
	defb 082h,002h,07eh			; 2 tiles, 3 bitplanes, cell 3/30
	defw tiles_zanzibar_3f_07e
	defb 0ffh
; 913Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_081:
	defb 065h,002h,000h,000h,055h,0aah,0aah,000h			; tile 00h
	defb 055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
; 914Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_082:
	defb 000h,000h,03eh,03fh,020h,025h,020h,021h			; tile 00h
	defb 020h,021h,020h,025h,020h,021h,000h,03fh
	defb 001h,000h,001h,000h,001h,000h,006h,00fh			; tile 01h
	defb 001h,006h,001h,000h,001h,000h,001h,000h
; 916Eh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_084:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
; 9176h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_085:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,0ffh
; 9186h. 4 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_086:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh			; tile 02h
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 03h
; 91A6h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_08a:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 00h
; 91AEh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_08b:
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 00h
; 91B6h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_08c:
	defb 0ffh,080h,0e0h,080h,0c0h,080h,0c0h,080h			; tile 00h
	defb 0c0h,080h,0c0h,080h,0c0h,080h,0c0h,080h
	defb 0c0h,080h,0c0h,080h,0c0h,080h,0c0h,080h			; tile 01h
	defb 0c0h,080h,0c0h,080h,0c0h,080h,0c0h,080h
	defb 0c0h,080h,0c0h,080h,0c0h,080h,0c0h,080h			; tile 02h
	defb 0c0h,080h,0c0h,080h,0ffh,0ffh,0ffh,0ffh
; 91E6h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_08f:
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,0ffh,0feh			; tile 00h
	defb 0ffh,0feh,0ffh,0feh,001h,0feh,001h,0feh
; 91F6h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_090:
	defb 000h,000h,0ffh,07fh,080h,0ffh,080h,0ffh			; tile 00h
	defb 080h,0ffh,080h,0ffh,080h,0ffh,080h,0ffh
	defb 000h,000h,0ffh,0ffh,000h,0ffh,000h,0ffh			; tile 01h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
; 9216h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_092:
	defb 000h,000h,000h,006h,0f8h,0feh,002h,0fch			; tile 00h
	defb 002h,003h,0fdh,002h,003h,0fdh,002h,003h
	defb 0fdh,002h,003h,0fdh,002h,003h,0fdh,002h
; 922Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_093:
	defb 001h,002h,001h,002h,001h,002h,001h,002h			; tile 00h
	defb 001h,002h,0f9h,0fah,001h,0feh,001h,0feh
; 923Eh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_094:
	defb 0feh,001h,0ffh,0feh,0ffh,001h,0feh,0ffh			; tile 00h
	defb 001h,0feh,0ffh,001h,0feh,0ffh,001h,0feh
	defb 0ffh,001h,0feh,0ffh,001h,0feh,0ffh,001h
; 9256h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_095:
	defb 0ffh,080h,080h,07fh,000h,0ffh,000h,0ffh			; tile 00h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 0ffh,001h,001h,0feh,001h,0feh,001h,0feh			; tile 01h
	defb 001h,0feh,001h,0feh,001h,0feh,001h,0feh
; 9276h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_097:
	defb 080h,000h,080h,000h,080h,000h,080h,000h			; tile 00h
	defb 080h,000h,0ffh,000h,080h,0ffh,080h,0ffh
; 9286h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_09b:
	defb 000h,0ffh,00ah,0e0h,000h,0ffh,00ah,0e0h			; tile 00h
	defb 000h,0ffh,00ah,0e0h,000h,0ffh,00ah,0e0h
; 9296h. 9 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_09c:
	defb 040h,0c0h,04ah,0c6h,04ah,0c6h,04ah,0c6h			; tile 00h
	defb 04ah,0c6h,04ah,0c6h,042h,0ceh,040h,0c0h
	defb 040h,0c0h,040h,0c0h,054h,0d4h,01dh,09dh			; tile 01h
	defb 000h,0ffh,000h,000h,000h,0ffh,0ffh,000h
	defb 000h,000h,000h,000h,02ah,02ah,0bfh,0bfh			; tile 02h
	defb 000h,0ffh,000h,000h,000h,0ffh,0ffh,000h
	defb 001h,000h,009h,008h,029h,028h,0bdh,0beh			; tile 03h
	defb 001h,0feh,001h,002h,001h,0feh,0ffh,000h
	defb 0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0feh			; tile 04h
	defb 000h,0fch,000h,0f9h,000h,0f2h,0ffh,000h
	defb 0ffh,0ffh,000h,0f0h,000h,021h,000h,043h			; tile 05h
	defb 000h,086h,000h,00ch,000h,019h,0ffh,000h
	defb 0f1h,0f0h,011h,0f0h,019h,098h,009h,038h			; tile 06h
	defb 00dh,07ch,005h,0fch,007h,0beh,0ffh,000h
	defb 000h,032h,000h,03fh,000h,020h,000h,055h			; tile 07h
	defb 055h,0aah,083h,05ch,083h,04ch,0c7h,018h
	defb 001h,042h,001h,0f2h,001h,002h,003h,054h			; tile 08h
	defb 057h,0a8h,083h,05ch,083h,04ch,0c7h,018h
; 9326h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_0a5:
	defb 0c6h,0feh,0c6h,0feh,0feh,0feh,002h,002h			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 01h
	defb 0f2h,0f2h,0e2h,0e2h,0c2h,0c2h,042h,042h			; tile 02h
; 933Eh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0a8:
	defb 001h,001h,011h,023h,021h,06ch,043h,041h			; tile 00h
	defb 05ch,003h,001h,0bch,007h,005h,07ch,00bh
	defb 00dh,078h,013h,015h,070h,0fbh,0fdh,0f8h
; 9356h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0a9:
	defb 000h,000h,07fh,000h,07fh,03fh,07fh,03fh			; tile 00h
	defb 07fh,03fh,07fh,03fh,07fh,03fh,07fh,03fh
	defb 000h,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 001h,000h,0fdh,000h,0fdh,0fch,0fdh,0fch			; tile 02h
	defb 0fdh,0fch,0fdh,0fch,0fdh,0fch,0fdh,0fch
; 9386h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_0ac:
	defb 0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h,000h			; tile 00h
	defb 000h,001h,003h,007h,00fh,01fh,03fh,07fh			; tile 01h
; 9396h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0ae:
	defb 0ffh,0ffh,001h,000h,003h,000h,007h,000h			; tile 00h
	defb 00fh,000h,01fh,000h,03fh,000h,07fh,000h
	defb 001h,0ffh,0fch,000h,0f8h,000h,0f0h,000h			; tile 01h
	defb 0e0h,000h,0c0h,000h,080h,000h,000h,000h
; 93B6h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_0b0:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
; 93BEh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0b1:
	defb 047h,04fh,047h,04fh,04bh,04fh,04bh,04fh			; tile 00h
	defb 04dh,04fh,04dh,04fh,04eh,04eh,04eh,04eh
	defb 023h,043h,01fh,07fh,023h,043h,01fh,07fh			; tile 01h
	defb 01fh,07fh,03fh,07fh,040h,040h,040h,040h
	defb 000h,0fch,0fch,0feh,0c6h,0c6h,0feh,0feh			; tile 02h
	defb 0c6h,0c6h,0feh,0feh,0c6h,0c6h,0feh,0feh
	defb 000h,03fh,01fh,07fh,023h,063h,01fh,07fh			; tile 03h
	defb 023h,043h,01fh,07fh,023h,043h,01fh,07fh
; 93FEh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0ba:
	defb 091h,003h,020h,091h,003h,020h,091h,003h			; tile 00h
	defb 020h,091h,003h,020h,091h,003h,020h,091h
	defb 003h,020h,091h,003h,020h,091h,003h,020h
	defb 091h,003h,020h,090h,001h,022h,090h,001h			; tile 01h
	defb 022h,090h,001h,022h,090h,000h,023h,090h
	defb 000h,023h,090h,000h,023h,090h,000h,020h
; 942Eh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0bc:
	defb 0f0h,00eh,080h,00eh,0c0h,00eh,0b0h,00eh			; tile 00h
	defb 081h,00eh,0a9h,00eh,0cfh,007h,0ffh,000h
	defb 000h,000h,082h,000h,074h,000h,000h,000h			; tile 01h
	defb 083h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h
	defb 01fh,0f0h,01dh,0f0h,01fh,0f0h,01dh,0f0h			; tile 02h
	defb 01dh,0f0h,03dh,0f0h,0fdh,0f0h,0ffh,000h
; 945Eh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0bf:
	defb 0ffh,0ffh,0ffh,027h,037h,06fh,057h,04fh			; tile 00h
	defb 047h,017h,00fh,0a7h,017h,00fh,067h,017h
	defb 00fh,067h,017h,00fh,067h,0e7h,0f7h,0efh
; 9476h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0c0:
	defb 0ffh,0ffh,0f7h,0efh,0efh,0e7h,0efh,0e7h			; tile 00h
	defb 0efh,0e7h,0efh,0e7h,0efh,0e7h,0f7h,0efh
; 9486h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0c1:
	defb 02dh,025h,0c2h,02dh,067h,080h,059h,05fh			; tile 00h
	defb 0a0h,003h,0bfh,040h,005h,07dh,082h,009h
	defb 07bh,084h,011h,077h,088h,0ffh,0ffh,000h
	defb 000h,0ffh,000h,0ffh,0feh,0ffh,089h,0f6h			; tile 01h
	defb 0ffh,0adh,0d2h,0ffh,0f3h,08ch,0f3h,0ffh
	defb 080h,0ffh,0f3h,08ch,0f3h,0ffh,080h,0ffh
	defb 028h,04fh,0bfh,028h,04fh,0b0h,024h,04fh			; tile 02h
	defb 0b0h,024h,04fh,0b0h,026h,04bh,0b4h,026h
	defb 04bh,0b4h,025h,049h,0b6h,025h,049h,0b6h
; 94CEh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0c4:
	defb 0eeh,000h,010h,090h,003h,04dh,0a0h,003h			; tile 00h
	defb 01dh,040h,003h,0bdh,080h,003h,079h,084h
	defb 003h,075h,08ch,003h,065h,014h,013h,005h
; 94E6h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0c5:
	defb 097h,028h,00fh,096h,029h,00fh,094h,02bh			; tile 00h
	defb 00fh,090h,027h,007h,090h,027h,003h,090h
	defb 027h,003h,092h,025h,001h,092h,025h,001h
; 94FEh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0c6:
	defb 0f0h,0fdh,0f0h,0fdh,0e0h,0edh,0e0h,0edh			; tile 00h
	defb 0c0h,0edh,0c0h,0edh,080h,0adh,080h,0adh
; 950Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0c7:
	defb 00bh,000h,009h,000h,029h,000h,029h,000h			; tile 00h
	defb 0a9h,000h,0ffh,0feh,003h,0feh,003h,0feh
; 951Eh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0ca:
	defb 070h,053h,040h,060h,04fh,040h,060h,05fh			; tile 00h
	defb 040h,060h,05fh,040h,060h,05fh,040h,060h
	defb 05fh,040h,0e0h,0dfh,000h,0e0h,0dfh,000h
	defb 00dh,099h,001h,005h,0f9h,001h,005h,0f9h			; tile 01h
	defb 001h,005h,0f9h,001h,005h,0f9h,001h,005h
	defb 0f9h,001h,007h,0fbh,000h,007h,0fbh,000h
; 954Eh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0cc:
	defb 040h,07fh,05fh,040h,06fh,05fh,020h,060h			; tile 00h
	defb 03fh,030h,070h,0bfh,01fh,05fh,01fh,001h
	defb 059h,003h,011h,049h,007h,0f7h,0efh,0e7h
	defb 003h,0ffh,0fbh,003h,0f7h,0fbh,005h,005h			; tile 01h
	defb 0ffh,00fh,00fh,0ffh,0fdh,0fdh,0fdh,021h
	defb 039h,063h,011h,009h,067h,0f7h,0efh,0e7h
; 957Eh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0ce:
	defb 0eeh,000h,010h,010h,0c0h,00eh,020h,0c0h			; tile 00h
	defb 05eh,001h,0c1h,07ch,002h,0c0h,078h,024h
	defb 0c0h,072h,028h,0c0h,066h,031h,0d1h,060h
	defb 0efh,017h,008h,089h,011h,048h,0a1h,001h			; tile 01h
	defb 000h,043h,003h,0b0h,085h,005h,07ah,085h
	defb 001h,070h,089h,001h,066h,011h,011h,000h
; 95AEh. 12 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0d0:
	defb 000h,080h,080h,008h,080h,080h,02ah,080h			; tile 00h
	defb 080h,07fh,080h,080h,000h,000h,0ffh,080h
	defb 000h,000h,080h,000h,07fh,0ffh,0ffh,000h
	defb 000h,000h,0ffh,000h,07fh,0ffh,016h,040h			; tile 01h
	defb 0c0h,002h,040h,0c0h,040h,000h,080h,040h
	defb 01eh,08eh,040h,01eh,080h,040h,000h,09eh
	defb 040h,000h,080h,046h,018h,080h,040h,010h			; tile 02h
	defb 081h,05ch,00ch,08dh,05ch,000h,08dh,050h
	defb 000h,081h,040h,000h,09fh,040h,000h,080h
	defb 000h,007h,04ah,000h,000h,04fh,000h,000h			; tile 03h
	defb 04fh,000h,000h,04ch,000h,000h,04ch,001h
	defb 000h,04ch,001h,000h,04ch,002h,001h,04dh
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,000h			; tile 04h
	defb 0ffh,000h,000h,000h,088h,022h,077h,088h
	defb 066h,077h,088h,000h,077h,000h,0ffh,0afh
	defb 001h,0c1h,0f8h,001h,021h,0f8h,001h,011h			; tile 05h
	defb 0f8h,001h,011h,034h,081h,011h,034h,001h
	defb 011h,034h,081h,011h,036h,081h,011h,036h
	defb 081h,011h,034h,081h,011h,034h,001h,011h			; tile 06h
	defb 034h,081h,011h,034h,0c1h,011h,034h,081h
	defb 011h,034h,001h,011h,034h,081h,011h,034h
	defb 081h,011h,034h,081h,011h,034h,001h,011h			; tile 07h
	defb 034h,081h,011h,034h,0c1h,011h,034h,001h
	defb 011h,034h,081h,011h,034h,001h,021h,0e8h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,07fh,080h			; tile 08h
	defb 080h,07fh,080h,080h,000h,000h,0ffh,000h
	defb 000h,000h,07fh,080h,080h,0ffh,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,0ffh,000h			; tile 09h
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,000h
	defb 000h,000h,0ffh,000h,000h,0ffh,0ffh,000h
	defb 000h,0feh,000h,000h,0feh,0feh,0feh,000h			; tile 0Ah
	defb 000h,0feh,000h,000h,000h,000h,0ffh,000h
	defb 000h,000h,0feh,000h,000h,0feh,0feh,000h
	defb 000h,0ffh,0ffh,03fh,000h,0c0h,01fh,00ch			; tile 0Bh
	defb 0ech,013h,000h,0ech,013h,00ch,0e0h,033h
	defb 000h,0cch,0ffh,000h,000h,000h,000h,0ffh
; 96CEh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0dc:
	defb 04bh,000h,034h,080h,07fh,000h,000h,080h			; tile 00h
	defb 000h,04bh,0c0h,034h,04ch,0dfh,020h,060h
	defb 0dfh,000h,060h,0deh,007h,076h,0feh,00fh
	defb 0ffh,000h,000h,000h,0ffh,000h,000h,000h			; tile 01h
	defb 000h,0ffh,000h,000h,000h,0ffh,000h,000h
	defb 0ffh,000h,000h,000h,0ffh,0ffh,000h,0ffh
	defb 0f8h,002h,004h,002h,0fch,000h,002h,000h			; tile 02h
	defb 000h,0f6h,00ch,000h,066h,0f4h,000h,006h
	defb 0f4h,000h,006h,0f4h,0c0h,0feh,0fch,0e0h
	defb 000h,0ffh,000h,097h,000h,068h,000h,0ffh			; tile 03h
	defb 000h,000h,080h,000h,04fh,0c0h,030h,060h
	defb 0cfh,010h,060h,0cfh,010h,07ch,0cfh,000h
; 972Eh. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0e0:
	defb 0aeh,041h,071h,098h,020h,079h,0afh,033h			; tile 00h
	defb 07fh,0b7h,039h,07fh,0bah,03dh,07fh,0adh
	defb 03eh,07fh,0b5h,03eh,07fh,0bah,007h,07fh
	defb 07ch,003h,087h,018h,084h,0bch,067h,0dfh			; tile 01h
	defb 0ffh,0cch,0bfh,0ffh,0d3h,0bfh,0ffh,0b7h
	defb 0fch,0ffh,0eeh,0b9h,0ffh,0fbh,0f7h,0ffh
	defb 07fh,000h,080h,008h,000h,0fbh,0ffh,0fbh			; tile 02h
	defb 0ffh,0efh,099h,0ffh,0e7h,0fdh,0ffh,0f5h
	defb 07fh,0ffh,07ah,0bfh,0ffh,0dfh,0ffh,0ffh
	defb 0f5h,001h,01bh,061h,001h,0edh,0b9h,07fh			; tile 03h
	defb 0ffh,077h,0efh,0ffh,04fh,0ffh,0ffh,0ddh
	defb 0fdh,0fdh,0f9h,0f9h,0f9h,089h,0f9h,0f9h
	defb 09dh,07fh,07fh,03bh,07fh,0ffh,07dh,0f3h			; tile 04h
	defb 0ffh,07ah,0e7h,0ffh,075h,06fh,07fh,06ah
	defb 05fh,0ffh,0ffh,05dh,07fh,0fdh,05bh,07fh
; 97A6h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0e5:
	defb 0a9h,056h,012h,0e9h,041h,0bch,092h,04ch			; tile 00h
	defb 010h,0e6h,049h,0b6h,044h,03bh,025h,09ah
	defb 00ch,0e3h,090h,04eh,028h,0d7h,043h,0bch			; tile 01h
	defb 040h,0abh,004h,0c9h,000h,0ddh,048h,0b6h
; 97C6h. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0e7:
	defb 07dh,0ceh,0c8h,0fdh,0a6h,0a0h,0fdh,006h			; tile 00h
	defb 000h,0d9h,06eh,06eh,06dh,0b3h,0b3h,0bbh
	defb 055h,051h,0bdh,046h,040h,0d9h,02eh,02ch
	defb 0f7h,02dh,0adh,0f7h,028h,0a8h,0e8h,02ch			; tile 01h
	defb 0fah,00ch,03bh,048h,0ffh,000h,000h,000h
	defb 031h,04ah,000h,038h,044h,000h,036h,049h
	defb 0dfh,028h,028h,0dfh,024h,024h,020h,030h			; tile 02h
	defb 028h,030h,0efh,020h,0ffh,000h,000h,000h
	defb 028h,050h,000h,0c0h,027h,000h,006h,099h
	defb 0feh,051h,051h,0feh,001h,001h,001h,001h			; tile 03h
	defb 001h,000h,0ffh,000h,0ffh,000h,000h,000h
	defb 0a3h,044h,000h,004h,02ah,000h,038h,0c5h
	defb 0ddh,026h,026h,0fbh,006h,002h,003h,082h			; tile 04h
	defb 042h,001h,0feh,000h,0ffh,000h,000h,001h
	defb 012h,0a4h,001h,0a2h,054h,001h,072h,004h
; 983Eh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0f0:
	defb 000h,0ffh,000h,0ffh,000h,000h,000h,0ffh			; tile 00h
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0feh,001h,0feh,001h,000h,002h,0fch			; tile 01h
	defb 000h,002h,000h,000h,0f6h,00ch,000h,006h
	defb 0f4h,000h,006h,0f4h,000h,066h,0f4h,000h
; 986Eh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_0f2:
	defb 07fh,0ffh,000h,0bfh,000h,080h,03fh,0bfh			; tile 00h
	defb 03fh,0bfh,03fh,0bfh,07fh,07fh,03fh,0bfh
	defb 0ffh,0ffh,000h,0ffh,000h,000h,0ffh,0ffh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0feh,0fch,000h,0fah,000h,002h,0fch,0feh			; tile 02h
	defb 0fch,0feh,0fch,0feh,0fdh,0fdh,0fch,0feh
; 989Eh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0f5:
	defb 000h,07fh,07fh,040h,0ffh,0c0h,01fh,0ffh			; tile 00h
	defb 0bfh,037h,0f7h,0b7h,02fh,0e3h,0afh,02bh
	defb 0f7h,0abh,023h,0ebh,0a3h,023h,0f7h,0a3h
	defb 004h,0dch,0dch,038h,08eh,03ch,0a8h,0deh			; tile 01h
	defb 0adh,0d0h,0aeh,0d5h,0f0h,08eh,0f5h,098h
	defb 0deh,085h,088h,08eh,085h,088h,0deh,085h
	defb 023h,0ffh,0a3h,03fh,0ffh,0a1h,03fh,0ffh			; tile 02h
	defb 0b1h,03fh,0ffh,0bfh,05fh,0ffh,0dfh,000h
	defb 0ffh,0ffh,000h,07fh,000h,000h,000h,03fh
	defb 0d8h,0aeh,0d5h,0b8h,08eh,0b5h,0f0h,0deh			; tile 03h
	defb 0a5h,0f0h,0feh,085h,0f8h,0feh,0fdh,004h
	defb 0feh,0fdh,000h,0fch,003h,000h,000h,0feh
; 98FEh. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0f9:
	defb 05fh,020h,07fh,02fh,0d0h,07fh,017h,0e8h			; tile 00h
	defb 03fh,00bh,0f4h,01fh,085h,07ah,08fh,04fh
	defb 0b7h,048h,02fh,0dch,020h,01fh,0ebh,010h
	defb 00fh,0fbh,000h,00fh,0f8h,000h,00fh,0feh			; tile 01h
	defb 000h,009h,0f9h,000h,00bh,0f9h,000h,00bh
	defb 0f9h,000h,00bh,0f9h,000h,08bh,0f9h,080h
	defb 0dfh,003h,001h,0cfh,003h,001h,08fh,003h			; tile 02h
	defb 001h,087h,003h,001h,087h,003h,001h,087h
	defb 003h,031h,0c7h,003h,031h,09fh,007h,063h
	defb 07ah,0f1h,0f8h,009h,0f0h,0f8h,009h,0d0h			; tile 03h
	defb 0d8h,00fh,0f0h,0d8h,002h,0fdh,0f8h,0a0h
	defb 05fh,0fch,0f8h,007h,0ffh,000h,0ffh,000h
	defb 0c0h,0efh,0feh,020h,0f1h,03eh,010h,0f1h			; tile 04h
	defb 01eh,0d1h,03bh,0dch,010h,0ffh,0dah,018h
	defb 0f5h,0deh,018h,0f5h,0deh,01fh,0f1h,0deh
; 9976h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0fe:
	defb 001h,0feh,001h,0fch,0ffh,003h,0f8h,07fh			; tile 00h
	defb 007h,0f0h,07fh,00fh,0a0h,03fh,01fh,0a0h
	defb 03fh,01fh,090h,01fh,02fh,090h,01fh,02fh
; 998Eh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_0ff:
	defb 0ffh,0ffh,000h,001h,000h,000h,003h,001h			; tile 00h
	defb 001h,007h,001h,001h,00dh,003h,003h,01dh
	defb 003h,003h,03dh,007h,007h,07dh,007h,007h
; 99A6h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_098:
	defb 000h,000h,000h,0ffh,0ffh,000h,000h,0d6h			; tile 00h
	defb 029h,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 00ah,0eah,000h,000h,0ffh,000h,00ah,0eah
	defb 000h,001h,001h,0fch,0fdh,003h,000h,0a9h			; tile 01h
	defb 057h,000h,021h,0dfh,000h,001h,0ffh,000h
	defb 001h,0ffh,000h,001h,0ffh,000h,001h,0ffh
; 99D6h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_09a:
	defb 000h,000h,081h,07fh,000h,000h,081h,07fh			; tile 00h
	defb 000h,000h,081h,07fh,000h,000h,081h,07fh
; 99E6h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_101:
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0ffh			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh			; tile 01h
	defb 000h,00ch,000h,000h,00ch,000h,000h,0ffh			; tile 02h
; 99FEh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_104:
	defb 080h,03fh,080h,03fh,080h,03fh,080h,03fh			; tile 00h
	defb 080h,03fh,080h,03fh,080h,03fh,0ffh,000h
	defb 080h,03fh,098h,027h,080h,03fh,080h,03fh			; tile 01h
	defb 098h,027h,080h,03fh,080h,03fh,0ffh,000h
	defb 0ffh,03fh,0dfh,03fh,0cfh,03fh,0c7h,03fh			; tile 02h
	defb 0c3h,03fh,0c1h,03fh,0ffh,000h,0ffh,000h
; 9A2Eh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_107:
	defb 040h,07fh,058h,067h,040h,07fh,040h,07fh			; tile 00h
	defb 058h,067h,040h,07fh,07fh,000h,000h,000h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 01h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,000h,000h
	defb 000h,0ffh,00ch,0f3h,000h,0ffh,000h,0ffh			; tile 02h
	defb 00ch,0f3h,000h,0ffh,0ffh,000h,000h,000h
	defb 040h,07fh,040h,07fh,040h,07fh,040h,07fh			; tile 03h
	defb 040h,07fh,040h,07fh,07fh,000h,000h,000h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 04h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,000h,000h
; 9A7Eh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_110:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
; 9A86h. 21 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_111:
	defb 000h,0ffh,0efh,067h,0efh,067h,0efh,060h			; tile 00h
	defb 0e0h,06fh,0eeh,066h,0eeh,066h,0eeh,066h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 01h
	defb 000h,0ffh,0ffh,07fh,0ffh,07fh,0ffh,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 02h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h
	defb 00ch,0e6h,0ech,0e6h,0ech,0e6h,0ech,006h			; tile 03h
	defb 00ch,0e6h,0ech,0e6h,0ech,0e6h,0ech,006h
	defb 0eeh,066h,0eeh,066h,0eeh,066h,0eeh,066h			; tile 04h
	defb 0eeh,066h,0eeh,066h,0eeh,066h,0eeh,066h
	defb 000h,0ffh,0efh,067h,0efh,067h,0efh,060h			; tile 05h
	defb 0e0h,060h,0efh,06fh,0ebh,06fh,0e8h,06fh
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 06h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh
	defb 00ch,0e6h,0ech,0e6h,0ech,0e6h,0ech,006h			; tile 07h
	defb 00ch,006h,0fch,0feh,0fch,0feh,000h,0feh
	defb 0e8h,06eh,0e8h,06eh,0e8h,06eh,0e8h,06eh			; tile 08h
	defb 0e8h,06eh,0e8h,06eh,0e8h,06eh,0e8h,06eh
	defb 000h,0ffh,0ffh,07fh,0ffh,07fh,0ffh,000h			; tile 09h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h
	defb 0eeh,066h,0eeh,066h,0eeh,066h,0eeh,066h			; tile 0Ah
	defb 0e0h,06fh,0efh,067h,0efh,067h,0efh,060h
	defb 0e8h,06eh,0e8h,06fh,0ebh,06ch,0efh,06fh			; tile 0Bh
	defb 0e0h,060h,0efh,067h,0efh,067h,0efh,060h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Ch
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h
	defb 000h,000h,000h,0feh,0fch,006h,0fch,0f6h			; tile 0Dh
	defb 00ch,006h,0ech,0e6h,0ech,0e6h,0ech,006h
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h			; tile 0Eh
	defb 000h,000h,000h,0ffh,07fh,0ffh,07fh,0ffh
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h			; tile 0Fh
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 080h,000h,080h,03fh,0bfh,000h,0bfh,03fh			; tile 10h
	defb 080h,000h,0bfh,03fh,0bfh,03fh,0bfh,000h
	defb 001h,000h,003h,0fch,0ffh,000h,0ffh,0f6h			; tile 11h
	defb 003h,000h,0ffh,0fah,0ffh,0f4h,0ffh,000h
	defb 001h,000h,000h,0ffh,0ffh,000h,0ffh,0fch			; tile 12h
	defb 001h,000h,0ffh,0ffh,0ffh,0feh,0ffh,000h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,0fbh			; tile 13h
	defb 001h,000h,0ffh,0fdh,0ffh,0f9h,0ffh,000h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 14h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h
; 9BD6h. 9 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_126:
	defb 000h,000h,0bfh,0ffh,080h,0ffh,0bfh,0ffh			; tile 00h
	defb 080h,0bfh,080h,0bfh,09fh,0c0h,080h,0c0h
	defb 080h,0c0h,08fh,0dfh,080h,0dfh,08fh,0dfh			; tile 01h
	defb 080h,0cfh,080h,0cfh,097h,0c0h,090h,0c0h
	defb 080h,0d0h,083h,0d7h,080h,0d7h,083h,0d7h			; tile 02h
	defb 088h,0d3h,088h,0d3h,089h,0d0h,088h,0d0h
	defb 000h,000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh			; tile 03h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,000h,000h
	defb 000h,000h,0ffh,0ffh,000h,0ffh,0e7h,0e7h			; tile 04h
	defb 000h,0dbh,000h,0e7h,0ffh,000h,000h,000h
	defb 000h,000h,0f3h,0ffh,000h,0f3h,0f3h,0fbh			; tile 05h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,000h,000h
	defb 08ah,0d0h,08ah,0d0h,08ah,0d0h,08ah,0d0h			; tile 06h
	defb 08ah,0d0h,08ah,0d0h,08ah,0d0h,08ah,0d0h
	defb 07fh,0ffh,07fh,0ffh,07fh,0ffh,000h,000h			; tile 07h
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 08h
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h
; 9C66h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_12f:
	defb 097h,099h,097h,099h,097h,099h,097h,099h			; tile 00h
	defb 097h,099h,097h,099h,097h,099h,097h,099h
; 9C76h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_130:
	defb 0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh			; tile 00h
	defb 0ffh,000h,080h,080h,080h,080h,0ffh,0ffh
	defb 0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh			; tile 01h
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh
; 9C96h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_132:
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
; 9C9Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_133:
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,0bfh,0c3h			; tile 00h
	defb 0bfh,0c3h,0bfh,0c3h,0bfh,0c3h,0ffh,0ffh
	defb 0feh,000h,0feh,000h,0ffh,0ffh,0bfh,0c3h			; tile 01h
	defb 0bfh,0c3h,0bfh,0c3h,0bfh,0c3h,0ffh,0ffh
; 9CBEh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_140:
	defb 0ffh,0ffh,080h,080h,0bfh,080h,0bfh,080h			; tile 00h
	defb 0a2h,09dh,0a5h,09ah,0bfh,080h,0bfh,089h
	defb 0ffh,0ffh,001h,001h,0ffh,001h,0ffh,001h			; tile 01h
	defb 027h,0d9h,057h,0a9h,0ffh,001h,0ffh,051h
	defb 0bfh,080h,0bfh,08bh,0bfh,080h,0bfh,08dh			; tile 02h
	defb 0bfh,080h,0bfh,08dh,0bfh,080h,0ffh,0ffh
	defb 0ffh,001h,0ffh,061h,0ffh,001h,0ffh,051h			; tile 03h
	defb 0ffh,001h,0ffh,0b1h,0ffh,001h,0ffh,0ffh
; 9CFEh. 17 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_14f:
	defb 07fh,0ffh,000h,06fh,0dfh,030h,067h,0d7h			; tile 00h
	defb 030h,067h,0d7h,030h,067h,0d7h,030h,047h
	defb 0f7h,030h,047h,0c7h,000h,07fh,0ffh,000h
	defb 000h,000h,000h,03fh,03fh,040h,000h,07fh			; tile 01h
	defb 000h,03fh,03fh,040h,000h,07fh,000h,000h
	defb 07fh,000h,07fh,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,019h,011h,011h,019h,011h			; tile 02h
	defb 011h,019h,011h,011h,0f9h,0f1h,0f1h,011h
	defb 0f7h,019h,011h,0f7h,019h,0f5h,0f7h,019h
	defb 0ffh,0ffh,0ffh,018h,010h,010h,018h,010h			; tile 03h
	defb 010h,018h,010h,010h,01fh,01fh,01fh,017h
	defb 017h,019h,017h,017h,019h,017h,017h,019h
	defb 02eh,05ah,001h,02eh,05ah,001h,02eh,05ah			; tile 04h
	defb 001h,02eh,05ah,001h,02eh,05ah,001h,02eh
	defb 05ah,001h,02eh,05ah,001h,02eh,05ah,001h
	defb 000h,000h,000h,0fch,0feh,001h,000h,0feh			; tile 05h
	defb 001h,0fch,0feh,001h,000h,0fch,001h,000h
	defb 0fch,001h,0fch,000h,001h,000h,000h,001h
	defb 002h,002h,001h,0f2h,0fah,001h,002h,0fah			; tile 06h
	defb 001h,0f2h,0fah,001h,006h,0f2h,001h,006h
	defb 0f2h,001h,0f6h,002h,001h,006h,002h,001h
	defb 00eh,00ah,001h,0ceh,0eah,001h,00eh,0eah			; tile 07h
	defb 001h,0ceh,0eah,001h,00eh,0dah,001h,00eh
	defb 0dah,001h,0ceh,01ah,001h,00eh,01ah,001h
	defb 02eh,01ah,001h,02eh,09ah,001h,02eh,09ah			; tile 08h
	defb 001h,02eh,09ah,001h,02eh,05ah,001h,02eh
	defb 05ah,001h,02eh,05ah,001h,02eh,05ah,001h
	defb 000h,000h,000h,0e0h,0f7h,000h,017h,0e7h			; tile 09h
	defb 000h,0e4h,0f4h,003h,014h,0e4h,002h,014h
	defb 0e4h,002h,0e4h,004h,002h,004h,004h,002h
	defb 000h,000h,000h,015h,0e5h,002h,0f0h,0e7h			; tile 0Ah
	defb 000h,035h,025h,0c2h,030h,027h,040h,030h
	defb 027h,040h,037h,020h,040h,030h,020h,040h
	defb 004h,004h,002h,0e4h,0f4h,002h,014h,0e4h			; tile 0Bh
	defb 002h,0e4h,0f4h,002h,014h,0e4h,002h,014h
	defb 0e4h,002h,0e4h,004h,002h,004h,004h,002h
	defb 004h,004h,002h,0e4h,0f4h,002h,014h,0e4h			; tile 0Ch
	defb 002h,0e4h,0f4h,002h,014h,0e5h,002h,015h
	defb 0e5h,002h,0e7h,000h,000h,000h,000h,000h
	defb 030h,020h,040h,035h,025h,042h,030h,027h			; tile 0Dh
	defb 040h,035h,025h,042h,030h,027h,040h,030h
	defb 027h,040h,037h,020h,040h,030h,020h,040h
	defb 030h,020h,040h,035h,025h,042h,030h,027h			; tile 0Eh
	defb 040h,035h,025h,042h,030h,0a7h,040h,0b0h
	defb 0a7h,040h,0f7h,000h,000h,000h,000h,000h
	defb 07fh,0ffh,00fh,07eh,0ffh,01fh,07dh,0ffh			; tile 0Fh
	defb 01fh,07bh,0ffh,01fh,07eh,0ffh,01fh,07fh
	defb 0efh,00fh,06fh,0f0h,000h,070h,0ffh,000h
	defb 07fh,0ffh,0f0h,0cfh,0ffh,0f8h,09fh,0ffh			; tile 10h
	defb 0f8h,03fh,0ffh,0f8h,07fh,0ffh,0f8h,0ffh
	defb 0f7h,0f0h,0f7h,00fh,000h,00fh,0ffh,000h
; 9E96h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_181:
	defb 01fh,020h,01fh,024h,01bh,062h,01dh,0c0h			; tile 00h
	defb 03fh,0c0h,01fh,062h,00dh,054h,00bh,010h
	defb 00fh,000h,007h,00ah,005h,00ch,003h,018h			; tile 01h
	defb 00fh,070h,03fh,0c4h,03bh,0a2h,01dh,040h
	defb 07fh,000h,03fh,022h,01dh,044h,01bh,000h			; tile 02h
	defb 00fh,000h,00fh,044h,00bh,022h,005h,000h
	defb 01fh,020h,01fh,024h,01bh,062h,03dh,0c0h			; tile 03h
	defb 03fh,0c0h,01fh,062h,00dh,054h,00bh,010h
	defb 000h,080h,000h,080h,080h,060h,0c0h,020h			; tile 04h
	defb 0e0h,011h,0f0h,04fh,0bbh,022h,0ddh,000h
; 9EE6h. 16 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_190:
	defb 0fbh,01bh,0f7h,006h,0f3h,002h,0fdh,00ch			; tile 00h
	defb 0fbh,002h,0f7h,014h,0ffh,01eh,0f7h,014h
	defb 0ffh,020h,0ffh,0c8h,05fh,04ch,03bh,028h			; tile 01h
	defb 0ffh,068h,0d9h,040h,0ffh,0c0h,0ffh,040h
	defb 07bh,01bh,077h,046h,093h,082h,0fdh,00ch			; tile 02h
	defb 0fbh,002h,0f7h,014h,0ffh,01eh,0f7h,014h
	defb 0ffh,000h,0fdh,00ah,0ffh,00ch,0fbh,008h			; tile 03h
	defb 0ffh,008h,0f9h,000h,0ffh,000h,0ffh,000h
	defb 0fdh,038h,0b7h,090h,0ffh,0dah,06dh,000h			; tile 04h
	defb 0dfh,091h,09dh,000h,0ffh,003h,075h,051h
	defb 0f5h,061h,07fh,06ah,0ffh,049h,0efh,082h			; tile 05h
	defb 0dfh,09ah,0ebh,022h,0dfh,018h,0efh,008h
	defb 0fdh,038h,0b7h,090h,0ffh,0dah,06dh,000h			; tile 06h
	defb 0dfh,090h,09fh,000h,0ffh,000h,077h,050h
	defb 05bh,002h,0ffh,034h,0efh,020h,0efh,0e0h			; tile 07h
	defb 09fh,010h,0ffh,030h,0ffh,060h,0bfh,020h
	defb 0ffh,06ch,0d3h,002h,0fdh,004h,0dfh,04eh			; tile 08h
	defb 0d7h,040h,0fbh,040h,0dfh,004h,0fbh,002h
	defb 0f3h,003h,0fdh,005h,0feh,006h,0fah,000h			; tile 09h
	defb 0ffh,003h,0f7h,000h,0ffh,002h,0fdh,00dh
	defb 07fh,000h,07fh,040h,09fh,080h,0f1h,00eh			; tile 0Ah
	defb 0e0h,01fh,0c0h,03fh,000h,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,008h,0ffh,00ch,0fbh,008h			; tile 0Bh
	defb 0ffh,008h,079h,080h,01fh,0e0h,000h,0ffh
	defb 0b8h,047h,0f8h,017h,0bch,05bh,05eh,099h			; tile 0Ch
	defb 0feh,001h,0fch,003h,0f0h,00fh,080h,07fh
	defb 00dh,0f5h,007h,0fah,007h,0f9h,00fh,0f6h			; tile 0Dh
	defb 00bh,0f2h,00bh,0f2h,017h,0e4h,01fh,0e0h
	defb 0bdh,040h,0fdh,011h,0beh,05ah,05ch,094h			; tile 0Eh
	defb 0fbh,003h,0f9h,000h,0ffh,003h,089h,071h
	defb 0f0h,06fh,0d0h,00fh,0f0h,00fh,0d0h,04fh			; tile 0Fh
	defb 0d0h,04fh,0f0h,04fh,0d0h,00fh,060h,09fh
; 9FE6h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_1a0:
	defb 0dfh,0d8h,073h,030h,0efh,008h,03bh,004h			; tile 00h
	defb 0f3h,0c0h,0ffh,000h,0ffh,040h,0ffh,000h
	defb 06bh,02bh,0dah,012h,0fch,000h,0dfh,0b1h			; tile 01h
	defb 0dbh,020h,0edh,010h,0ffh,061h,0b7h,020h
	defb 0afh,0a8h,04fh,00ch,0f7h,0b4h,0ffh,090h			; tile 02h
	defb 0e7h,000h,03fh,0c0h,0bfh,004h,0fbh,082h
	defb 0ffh,000h,07eh,040h,0efh,051h,0e2h,09ch			; tile 03h
	defb 0d1h,080h,0efh,020h,0dfh,018h,0efh,009h
	defb 0cfh,0cbh,07fh,062h,0f7h,012h,0ffh,000h			; tile 04h
	defb 0ffh,000h,0cfh,014h,0ffh,006h,0f7h,004h
; A036h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_1a5:
	defb 0fbh,01bh,0f7h,004h,0f4h,003h,0fch,00bh			; tile 00h
	defb 0ffh,000h,0ffh,001h,0ffh,00ch,0f3h,033h
	defb 0fbh,01bh,0f7h,044h,0f4h,063h,0fch,06bh			; tile 01h
	defb 0ffh,060h,0ffh,041h,0ffh,04ch,0f3h,033h
	defb 0cfh,0cbh,07fh,060h,0f4h,013h,0fch,003h			; tile 02h
	defb 0ffh,000h,0dfh,001h,0ffh,00ch,0f3h,033h
	defb 0d3h,003h,0fdh,035h,02eh,0c6h,02ah,0c0h			; tile 03h
	defb 02fh,0c3h,077h,080h,0dfh,012h,0b5h,0b1h
	defb 0dfh,0d8h,073h,030h,0eeh,009h,03eh,001h			; tile 04h
	defb 0fch,0c3h,0fch,003h,0f7h,044h,0fdh,00dh
; A086h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_1aa:
	defb 0ech,024h,0cbh,003h,0ffh,024h,0efh,010h			; tile 00h
	defb 0c0h,01eh,0e1h,000h,0ffh,001h,0e4h,000h
	defb 0ech,024h,0cbh,083h,07fh,024h,06fh,010h			; tile 01h
	defb 0c0h,01eh,0e1h,040h,0ffh,0c1h,0e4h,040h
; A0A6h. 19 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_1b0:
	defb 0c8h,0cfh,000h,078h,067h,000h,0f0h,017h			; tile 00h
	defb 000h,0fch,003h,000h,0feh,001h,000h,0d8h
	defb 017h,010h,0f8h,007h,000h,0f0h,00fh,000h
	defb 0f0h,02fh,000h,0f0h,0cbh,004h,054h,049h			; tile 01h
	defb 002h,032h,02dh,000h,0f0h,06fh,000h,0d0h
	defb 04dh,002h,0e2h,0d9h,004h,0e4h,05bh,000h
	defb 060h,01fh,000h,060h,05dh,002h,092h,089h			; tile 02h
	defb 004h,0f4h,00bh,000h,0e0h,01fh,000h,0c0h
	defb 03bh,004h,044h,099h,022h,022h,0ddh,000h
	defb 0cch,0cbh,000h,07ch,063h,000h,0f4h,013h			; tile 03h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0d8h
	defb 017h,010h,0f8h,007h,000h,0f0h,00fh,000h
	defb 0f7h,000h,000h,0fbh,000h,000h,0feh,00dh			; tile 04h
	defb 001h,0eeh,011h,001h,0ech,013h,003h,0fch
	defb 003h,003h,0f7h,004h,000h,0fdh,00dh,000h
	defb 000h,0ffh,000h,003h,0ech,010h,014h,063h			; tile 05h
	defb 08bh,08ch,073h,003h,007h,0f8h,000h,01fh
	defb 061h,080h,0bfh,04ch,000h,033h,0f3h,000h
	defb 000h,0ffh,000h,0c0h,02eh,011h,031h,0c6h			; tile 06h
	defb 0c8h,098h,067h,0e0h,0e0h,01fh,000h,0f0h
	defb 0c7h,0c8h,0fch,0f2h,041h,0d7h,010h,000h
	defb 000h,0ffh,000h,000h,0bbh,044h,045h,098h			; tile 07h
	defb 022h,022h,0ddh,001h,002h,0fdh,001h,003h
	defb 0dch,020h,023h,099h,045h,0ffh,000h,000h
	defb 000h,0ffh,000h,000h,0ddh,022h,0e2h,019h			; tile 08h
	defb 004h,024h,0dbh,0c0h,010h,0efh,0e0h,01ch
	defb 0e3h,0e0h,0f2h,001h,000h,0cbh,0cah,000h
	defb 0fdh,038h,000h,0b7h,090h,000h,0ffh,0dah			; tile 09h
	defb 000h,06eh,001h,001h,0deh,091h,001h,09fh
	defb 000h,000h,0ffh,001h,001h,0ffh,000h,000h
	defb 0ffh,000h,000h,07eh,040h,000h,0ffh,011h			; tile 0Ah
	defb 010h,03eh,0dch,0dch,011h,0e0h,0e0h,01fh
	defb 0e0h,0e0h,0f3h,000h,000h,0cbh,0cah,000h
	defb 0f7h,060h,000h,07fh,068h,000h,0ffh,008h			; tile 0Bh
	defb 000h,02fh,0c0h,0c0h,01fh,0e8h,0e0h,01fh
	defb 0e0h,0e0h,0f3h,000h,000h,0cbh,0cah,000h
	defb 06bh,02bh,000h,0dah,012h,000h,07ch,080h			; tile 0Ch
	defb 080h,03fh,0d1h,0c0h,0bbh,040h,040h,07dh
	defb 010h,010h,0ffh,081h,000h,0dfh,058h,000h
	defb 0afh,0a8h,000h,04fh,00ch,000h,0f4h,0b3h			; tile 0Dh
	defb 003h,0feh,091h,003h,0efh,000h,000h,0f7h
	defb 0c3h,0c3h,0bfh,019h,001h,0efh,0ach,000h
	defb 000h,0ffh,000h,003h,0b8h,044h,044h,09bh			; tile 0Eh
	defb 023h,024h,0dbh,003h,007h,0f8h,000h,01fh
	defb 0c1h,020h,03fh,08ch,040h,073h,0b3h,000h
	defb 000h,0ffh,000h,0c0h,01dh,022h,022h,0d9h			; tile 0Fh
	defb 0c4h,094h,06bh,0e0h,0e0h,01fh,000h,0f0h
	defb 0cbh,0c4h,0fch,0f1h,042h,0d6h,011h,000h
	defb 0cfh,0c8h,000h,07fh,060h,000h,0f4h,013h			; tile 10h
	defb 003h,0fch,003h,003h,0ffh,000h,000h,0dfh
	defb 001h,000h,0ffh,00ch,000h,0f3h,033h,000h
	defb 0ech,024h,000h,0cbh,003h,000h,03fh,0c4h			; tile 11h
	defb 0c0h,09fh,060h,0e0h,0feh,01eh,01eh,0f1h
	defb 0c0h,0c0h,0ffh,0f1h,040h,0d4h,010h,000h
	defb 0f0h,02fh,000h,0f0h,00dh,002h,032h,0c9h			; tile 12h
	defb 0c4h,094h,06bh,0e0h,0f0h,00fh,000h,0f0h
	defb 0cbh,0c4h,0fch,0f1h,042h,0d6h,011h,000h
; A26Eh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_1d0:
	defb 0ech,024h,080h,0cbh,003h,080h,0ffh,024h			; tile 00h
	defb 080h,0efh,010h,080h,0c0h,01eh,080h,0e1h
	defb 000h,080h,0dfh,001h,0a0h,0a4h,000h,0c0h
	defb 0fbh,01bh,0c0h,0f7h,006h,0c0h,093h,042h			; tile 01h
	defb 0e0h,0bdh,00ch,0e0h,0fbh,002h,0e0h,0b7h
	defb 054h,0c0h,0bfh,01eh,0c0h,0f7h,014h,0c0h
	defb 0ffh,000h,0c0h,0bfh,048h,0c0h,0bfh,00ch			; tile 02h
	defb 0c0h,0fbh,008h,080h,0ffh,008h,000h,0f9h
	defb 000h,080h,09fh,040h,0e0h,0bbh,000h,0ffh
	defb 0ffh,000h,000h,0feh,000h,0c0h,0afh,051h			; tile 03h
	defb 0c0h,0a2h,01ch,0c0h,0f1h,000h,0e0h,0bfh
	defb 040h,0f0h,097h,020h,0e0h,0dfh,001h,0e0h
	defb 0fdh,000h,0f8h,0bdh,041h,0f8h,09eh,022h			; tile 04h
	defb 0f8h,0dch,004h,0f0h,0fbh,003h,0f0h,0d9h
	defb 020h,0f0h,09fh,043h,0f0h,0b9h,001h,0f0h
	defb 0fdh,005h,0f0h,0dfh,022h,0f8h,09fh,041h			; tile 05h
	defb 0f8h,0bfh,006h,0f0h,0fbh,002h,0f0h,0bbh
	defb 042h,0f0h,097h,024h,0e0h,0dfh,000h,0e0h
; A2FEh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_1d6:
	defb 000h,000h,0ffh,0d1h,000h,03fh,039h,0c0h			; tile 00h
	defb 00eh,098h,0e0h,087h,0f0h,000h,00fh,038h
	defb 0c0h,0cfh,0bdh,0f0h,043h,0d7h,010h,000h
; A316h. 8 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_1d7:
	defb 0e0h,03fh,024h,0f3h,03fh,03bh,0d4h,05ch			; tile 00h
	defb 01fh,0b4h,01ch,017h,0ffh,01fh,01fh,0deh
	defb 05fh,01eh,0b3h,03fh,033h,0c0h,07fh,04ch
	defb 0ffh,001h,001h,0ffh,041h,001h,0beh,022h			; tile 01h
	defb 003h,0deh,006h,007h,0fch,00ch,00fh,0fch
	defb 03ch,01fh,0d3h,05fh,01bh,0b0h,01fh,012h
	defb 0ffh,0c0h,0c0h,0ffh,0e2h,0e0h,03dh,034h			; tile 02h
	defb 0f0h,03bh,030h,0f0h,03fh,030h,0f0h,07fh
	defb 074h,0f0h,0cbh,0fah,0e8h,005h,0fch,04ch
	defb 0ffh,000h,000h,0ffh,044h,000h,0bbh,023h			; tile 03h
	defb 001h,0deh,002h,003h,0feh,002h,003h,0ffh
	defb 023h,003h,0dfh,046h,003h,0ffh,0ffh,0ffh
	defb 0ffh,000h,000h,0ffh,022h,000h,0ddh,0c4h			; tile 04h
	defb 0c0h,03bh,020h,0e0h,01fh,010h,0f0h,01fh
	defb 01ch,0fch,0f3h,0feh,0feh,001h,0ffh,035h
	defb 0ffh,0ffh,0ffh,0feh,03fh,03fh,0feh,06fh			; tile 05h
	defb 03eh,0beh,023h,03fh,0f1h,01fh,01fh,0ffh
	defb 04fh,00fh,0bfh,027h,007h,0deh,003h,002h
	defb 0fdh,007h,007h,0fch,047h,006h,0bdh,027h			; tile 06h
	defb 005h,0dah,00eh,00bh,0fah,00eh,00fh,0fbh
	defb 02fh,00fh,0dfh,04eh,00fh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0feh,03fh,03fh,0feh,0efh			; tile 07h
	defb 0feh,03eh,023h,0ffh,011h,01fh,0ffh,01fh
	defb 01fh,0ffh,0f3h,0ffh,0ffh,001h,0ffh,035h
; A3D6h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_1e0:
	defb 01fh,0a0h,000h,01fh,0a3h,003h,01ch,0a4h			; tile 00h
	defb 007h,01eh,0a6h,005h,03fh,08fh,00fh,037h
	defb 09ch,01fh,027h,0e6h,027h,063h,077h,077h
	defb 000h,0ffh,000h,003h,003h,003h,0fch,004h			; tile 01h
	defb 007h,0feh,006h,005h,00fh,0ffh,00fh,017h
	defb 01ch,01fh,0e7h,026h,027h,0e3h,077h,077h
	defb 000h,0ffh,000h,080h,080h,080h,07fh,060h			; tile 02h
	defb 0e0h,03fh,030h,0f0h,0b0h,0bfh,0f0h,078h
	defb 0f8h,0f8h,0dfh,0d8h,0d8h,09fh,0bch,0bch
; A41Eh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_1f0:
	defb 004h,039h,03fh,008h,033h,03fh,000h,01fh			; tile 00h
	defb 01fh,000h,00fh,00fh,000h,00fh,00fh,000h
	defb 007h,007h,000h,087h,001h,006h,0f9h,000h
; A436h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_201:
	defb 000h,07fh,07eh,001h,07eh,03fh,07eh,03fh			; tile 00h
	defb 07eh,03fh,07eh,03fh,07eh,03fh,000h,000h
	defb 000h,041h,040h,021h,060h,031h,070h,039h			; tile 01h
	defb 078h,03dh,07ch,03fh,07eh,03fh,000h,000h
; A456h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_203:
	defb 001h,0feh,001h,080h,001h,0beh,001h,0beh			; tile 00h
	defb 001h,0beh,001h,0beh,001h,0beh,0ffh,000h
	defb 001h,0feh,001h,080h,041h,0feh,061h,0feh			; tile 01h
	defb 071h,0feh,079h,0feh,07dh,0feh,001h,0feh
; A476h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_205:
	defb 07fh,000h,000h,041h,03eh,000h,041h,000h			; tile 00h
	defb 01eh,041h,000h,00eh,041h,000h,006h,041h
	defb 000h,002h,041h,000h,000h,0ffh,0ffh,0ffh
; A48Eh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_208:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 01h
; A49Eh. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_20a:
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,0ffh,04ch,098h,030h,060h,000h,000h			; tile 02h
; A4B6h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_20d:
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh			; tile 00h
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,000h			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 02h
; A4CEh. 23 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_210:
	defb 040h,0c0h,040h,0c0h,040h,0c0h,040h,0c0h			; tile 00h
	defb 040h,0c0h,040h,0c0h,040h,0c0h,040h,0c0h
	defb 001h,002h,001h,002h,001h,002h,001h,002h			; tile 01h
	defb 001h,002h,001h,002h,001h,002h,001h,002h
	defb 0d0h,0b0h,0d0h,0b0h,0d0h,0b0h,0d0h,0b0h			; tile 02h
	defb 0d0h,0b0h,0d4h,0b4h,0d5h,0b5h,0ffh,000h
	defb 000h,000h,000h,000h,000h,000h,055h,000h			; tile 03h
	defb 055h,000h,000h,055h,020h,020h,0ffh,000h
	defb 001h,002h,001h,002h,001h,002h,001h,002h			; tile 04h
	defb 001h,002h,041h,042h,0c9h,0cah,0ffh,000h
	defb 081h,082h,081h,0bah,081h,082h,081h,0bah			; tile 05h
	defb 081h,082h,081h,082h,081h,082h,0ffh,000h
	defb 0d0h,0b0h,0d0h,0b0h,0d0h,0b0h,0d0h,0b0h			; tile 06h
	defb 0d0h,0b0h,0d0h,0b0h,0d0h,0b0h,0d0h,0b0h
	defb 081h,082h,081h,0bah,081h,082h,081h,0bah			; tile 07h
	defb 081h,082h,081h,0bah,081h,082h,081h,0bah
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 08h
	defb 000h,080h,000h,0c0h,080h,060h,0c0h,020h
	defb 0e0h,010h,0e0h,010h,0e0h,010h,0e0h,010h			; tile 09h
	defb 0e0h,010h,0e0h,010h,0e0h,010h,0e0h,010h
	defb 0e0h,010h,0e0h,010h,0e0h,010h,0e0h,010h			; tile 0Ah
	defb 0e0h,010h,0e0h,010h,0e0h,010h,0efh,010h
	defb 0f1h,00eh,001h,0f0h,0f1h,00eh,0f1h,00eh			; tile 0Bh
	defb 0e1h,01eh,081h,07eh,001h,0feh,0ffh,000h
	defb 000h,0ffh,040h,0c0h,040h,0c0h,040h,0c0h			; tile 0Ch
	defb 040h,0c0h,040h,0e2h,040h,0f7h,07fh,080h
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h			; tile 0Dh
	defb 000h,000h,000h,044h,000h,0ddh,0ffh,000h
	defb 001h,0feh,001h,002h,001h,002h,001h,002h			; tile 0Eh
	defb 001h,002h,001h,046h,001h,076h,0ffh,000h
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 0Fh
	defb 080h,080h,080h,080h,080h,080h,0ffh,000h
	defb 001h,002h,001h,002h,001h,002h,001h,002h			; tile 10h
	defb 001h,002h,001h,002h,001h,002h,001h,002h
	defb 020h,040h,020h,040h,020h,040h,020h,040h			; tile 11h
	defb 010h,060h,010h,060h,010h,060h,010h,060h
	defb 00ah,074h,00ah,064h,00ah,064h,00ah,065h			; tile 12h
	defb 009h,066h,009h,066h,009h,066h,009h,076h
	defb 009h,076h,009h,066h,009h,066h,009h,066h			; tile 13h
	defb 009h,066h,009h,066h,009h,066h,009h,076h
	defb 000h,0ffh,0eeh,0ffh,000h,0ffh,000h,0ffh			; tile 14h
	defb 000h,011h,000h,0ffh,000h,0ffh,0ffh,000h
	defb 000h,0ffh,000h,0fch,000h,000h,0ffh,000h			; tile 15h
	defb 000h,0f0h,000h,0fch,001h,001h,003h,0e3h
	defb 001h,081h,01bh,01bh,0bdh,025h,0bdh,065h			; tile 16h
	defb 099h,079h,083h,063h,080h,078h,0ffh,0ffh
; A63Eh. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_228:
	defb 000h,000h,0ffh,0ffh,0c0h,0ffh,080h,0ffh			; tile 00h
	defb 080h,0ffh,080h,0ffh,080h,0ffh,080h,0ffh
	defb 000h,000h,0ffh,0ffh,000h,0ffh,000h,0ffh			; tile 01h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 0f0h,00fh,00fh,0ffh,0f0h,00fh,0f0h,00fh			; tile 02h
	defb 0f0h,00fh,0f0h,00fh,0f0h,00fh,0f0h,00fh
	defb 005h,003h,005h,003h,005h,003h,005h,003h			; tile 03h
	defb 009h,007h,009h,007h,009h,007h,009h,007h
	defb 071h,007h,079h,00fh,079h,00fh,079h,00fh			; tile 04h
	defb 0f9h,00fh,0f9h,00fh,0f9h,00fh,0f1h,007h
	defb 0f1h,007h,0f9h,00fh,0f9h,00fh,0f9h,00fh			; tile 05h
	defb 0f9h,00fh,0f9h,00fh,0f9h,00fh,0f1h,007h
	defb 0ffh,000h,000h,0ffh,000h,000h,000h,000h			; tile 06h
	defb 000h,000h,001h,001h,001h,001h,001h,001h
	defb 0ffh,000h,001h,0feh,001h,000h,001h,000h			; tile 07h
	defb 003h,001h,003h,001h,003h,001h,003h,001h
; A6BEh. 7 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_230:
	defb 007h,07ch,003h,000h,0ffh,000h,007h,07ch			; tile 00h
	defb 003h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,000h,000h			; tile 01h
	defb 0ffh,000h,065h,0ffh,020h,0ffh,000h,0ffh
	defb 06eh,06eh,06eh,000h,000h,06eh,000h,000h			; tile 02h
	defb 000h,000h,06eh,06eh,000h,06eh,000h,000h
	defb 0eeh,0eeh,0eeh,000h,000h,0eeh,000h,000h			; tile 03h
	defb 000h,000h,0eeh,0eeh,000h,0eeh,000h,000h
	defb 0ffh,0ffh,0ffh,000h,080h,0ffh,080h,0ffh			; tile 04h
	defb 080h,0ffh,080h,0ffh,080h,0ffh,080h,0ffh
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,000h,0ffh			; tile 05h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 0ffh,0ffh,07fh,000h,040h,07fh,040h,07fh			; tile 06h
	defb 040h,07fh,040h,07fh,040h,07fh,040h,07fh
; A72Eh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_238:
	defb 000h,0fch,0fah,0fch,002h,0fch,002h,0fch			; tile 00h
	defb 002h,0fch,002h,0fch,002h,0fch,002h,0fch
	defb 002h,0fch,002h,0fch,002h,0fch,002h,0fch			; tile 01h
	defb 002h,0fch,002h,0fch,002h,0fch,002h,0fch
	defb 002h,0fch,002h,0fch,002h,0fch,002h,0fch			; tile 02h
	defb 002h,0fch,002h,0fch,002h,0fch,0feh,000h
	defb 080h,0ffh,080h,0ffh,080h,0ffh,080h,0ffh			; tile 03h
	defb 080h,0ffh,0ffh,0ffh,07fh,080h,000h,000h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 04h
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h
; A77Eh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_23d:
	defb 0ffh,000h,000h,0ffh,0ffh,000h,0ffh,000h			; tile 00h
	defb 0f0h,000h,0e0h,007h,0c0h,01fh,083h,03fh
	defb 0ffh,000h,000h,0ffh,09fh,060h,03fh,0c0h			; tile 01h
	defb 000h,000h,000h,0ffh,000h,0ffh,0ffh,0ffh
	defb 0ffh,000h,000h,0ffh,0fbh,004h,0f7h,008h			; tile 02h
	defb 01fh,000h,00fh,0c0h,007h,0f0h,083h,0f8h
; A7AEh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_240:
	defb 001h,0feh,0fdh,0feh,005h,006h,005h,006h			; tile 00h
	defb 005h,006h,005h,006h,005h,006h,005h,006h
	defb 005h,006h,005h,006h,005h,006h,005h,006h			; tile 01h
	defb 005h,006h,005h,006h,005h,006h,005h,006h
; A7CEh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_242:
	defb 000h,07fh,07fh,000h,000h,000h,000h,000h			; tile 00h
	defb 040h,040h,040h,040h,040h,040h,040h,040h
; A7DEh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_243:
	defb 0ffh,0ffh,060h,0e0h,07fh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh
; A7EEh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_244:
	defb 0bfh,000h,0bfh,000h,0bfh,000h,0bfh,000h			; tile 00h
	defb 0bfh,000h,0bfh,000h,0bfh,000h,0bfh,000h
	defb 0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h			; tile 01h
	defb 0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h
	defb 0bfh,000h,0bfh,000h,0ffh,0bfh,000h,0bfh			; tile 02h
	defb 0ffh,0bfh,0bfh,000h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,001h,0ffh,001h,0ffh,0ffh,001h,0ffh			; tile 03h
	defb 0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,0ffh
; A82Eh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_24d:
	defb 0ffh,000h,000h,000h,0ffh,0ffh,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,0bfh
	defb 0bfh,000h,0bfh,0bfh,000h,000h,040h,000h
	defb 0ffh,000h,000h,000h,0ffh,0ffh,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,001h,000h,001h
	defb 010h,092h,05ah,010h,082h,05ah,000h,082h			; tile 02h
	defb 05ah,000h,082h,042h,000h,082h,07eh,000h
	defb 0feh,07eh,000h,000h,000h,0ffh,000h,000h
; A876h. 31 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_250:
	defb 0fdh,000h,001h,081h,000h,001h,07fh,000h			; tile 00h
	defb 03dh,0ffh,03ch,041h,0ffh,0bdh,041h,0ffh
	defb 09fh,060h,0f0h,0e7h,037h,0d8h,090h,058h
	defb 0ffh,080h,080h,083h,080h,080h,0ffh,082h			; tile 01h
	defb 0fah,0feh,0f8h,084h,0ffh,0fbh,085h,0ffh
	defb 0f3h,009h,017h,0c7h,0d1h,027h,003h,025h
	defb 0ffh,0bfh,07fh,0efh,0a0h,060h,0f8h,0a0h			; tile 02h
	defb 067h,0f0h,0a3h,06ch,0f0h,0a7h,068h,0f0h
	defb 0a7h,068h,0f0h,0a7h,068h,0f0h,0a7h,068h
	defb 0ffh,0fbh,0fdh,0e7h,003h,005h,017h,003h			; tile 03h
	defb 0e5h,007h,0c3h,035h,007h,0e3h,015h,007h
	defb 0e3h,015h,007h,0e3h,015h,007h,0e3h,015h
	defb 0f0h,0a7h,068h,0f0h,0a0h,06fh,0ffh,0a0h			; tile 04h
	defb 060h,0e1h,0a1h,063h,0e0h,0a0h,061h,0efh
	defb 080h,06fh,0ffh,0cfh,030h,0ffh,0f0h,08fh
	defb 007h,0e3h,015h,007h,003h,0f5h,0f7h,003h			; tile 05h
	defb 005h,007h,003h,085h,007h,003h,005h,0efh
	defb 003h,0edh,0ffh,0e7h,019h,0ffh,01fh,0e3h
	defb 0ffh,0ffh,0ffh,0ffh,006h,005h,007h,006h			; tile 06h
	defb 005h,003h,002h,003h,003h,003h,003h,001h
	defb 001h,001h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 03ch,0b4h,04ch,078h,068h,098h,070h,070h			; tile 07h
	defb 090h,063h,040h,0a0h,066h,042h,0a2h,06ch
	defb 044h,0a4h,068h,040h,0a0h,078h,048h,0a8h
	defb 03eh,019h,024h,09eh,00dh,050h,0aeh,00ch			; tile 08h
	defb 042h,026h,004h,0d2h,0a6h,084h,0d2h,046h
	defb 044h,0f2h,0a6h,024h,072h,0a6h,024h,072h
	defb 078h,048h,0a8h,07eh,04eh,0a8h,07eh,04ch			; tile 09h
	defb 0aah,07eh,04ch,0aah,07eh,04ch,0aah,07eh
	defb 04ch,0aah,07eh,024h,0d2h,00eh,004h,0f2h
	defb 026h,024h,0f2h,0a6h,024h,072h,0a6h,024h			; tile 0Ah
	defb 072h,0a6h,024h,072h,0aeh,024h,072h,0aeh
	defb 024h,062h,07eh,048h,0c6h,000h,000h,0ffh
	defb 088h,008h,00eh,098h,00eh,008h,09eh,008h			; tile 0Bh
	defb 008h,098h,008h,008h,09ch,00ch,00ch,09ch
	defb 00ch,00eh,09eh,00ch,00ch,08ch,00ch,00ch
	defb 0dfh,080h,040h,0dfh,080h,040h,0dfh,080h			; tile 0Ch
	defb 040h,0dfh,080h,040h,0efh,0a0h,060h,0efh
	defb 0a0h,060h,0efh,0a0h,060h,0efh,0a0h,060h
	defb 0f0h,0a0h,06eh,0e0h,0aeh,070h,0feh,0b0h			; tile 0Dh
	defb 070h,0f0h,0b0h,070h,0f8h,0b8h,078h,0fch
	defb 0a0h,062h,0e2h,0a0h,060h,0f8h,038h,0f8h
	defb 001h,00fh,0f0h,001h,0efh,010h,0e1h,00fh			; tile 0Eh
	defb 010h,001h,00fh,010h,011h,01fh,020h,011h
	defb 01fh,0e0h,0d1h,01fh,020h,011h,00fh,020h
	defb 0f7h,0b0h,070h,0f7h,0b0h,070h,0f7h,0b0h			; tile 0Fh
	defb 070h,0f7h,0b0h,070h,0fbh,0b8h,078h,0fbh
	defb 0b8h,078h,0fbh,0b8h,078h,0fbh,038h,0f8h
	defb 07dh,0bch,07ch,07dh,0bch,07ch,07dh,0bch			; tile 10h
	defb 07ch,07dh,0bch,07ch,07dh,0bch,07ch,07dh
	defb 0bch,07ch,07dh,0bch,07ch,07dh,0bdh,07dh
	defb 07fh,0bfh,07fh,061h,0a0h,060h,07eh,0beh			; tile 11h
	defb 07eh,07eh,0beh,07eh,07eh,0beh,07eh,07eh
	defb 0beh,07eh,07eh,0beh,07eh,0ffh,0ffh,0ffh
	defb 07ch,0bch,07ch,07ch,0b0h,072h,07ch,0bch			; tile 12h
	defb 07ch,07ch,0bch,07ch,07eh,0bch,07ch,07ch
	defb 0bch,07ch,07ch,0bch,07ch,07fh,0bfh,07fh
	defb 000h,000h,0ffh,0c0h,0ffh,000h,07fh,080h			; tile 13h
	defb 000h,040h,040h,0c0h,048h,05fh,0c0h,048h
	defb 050h,0c7h,04dh,040h,0d2h,04fh,040h,0d0h
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 14h
	defb 000h,001h,001h,001h,001h,0fdh,001h,045h
	defb 001h,0b9h,0edh,001h,011h,0fdh,001h,001h
	defb 001h,001h,0fdh,001h,0fdh,001h,0fdh,001h			; tile 15h
	defb 001h,045h,001h,081h,07dh,001h,081h,045h
	defb 001h,081h,07dh,001h,081h,045h,001h,081h
	defb 007h,0fdh,001h,007h,0fdh,001h,007h,0fdh			; tile 16h
	defb 001h,007h,0fdh,001h,007h,0fdh,001h,0ffh
	defb 0fdh,001h,003h,001h,0fdh,001h,001h,001h
	defb 04fh,040h,0d0h,04fh,040h,0d0h,049h,040h			; tile 17h
	defb 0d4h,049h,044h,0d0h,049h,040h,0d4h,049h
	defb 040h,0d4h,049h,040h,0d4h,049h,040h,0d0h
	defb 001h,001h,0edh,001h,0edh,001h,0edh,001h			; tile 18h
	defb 001h,001h,001h,001h,001h,001h,001h,001h
	defb 001h,0edh,0edh,001h,001h,001h,001h,001h
	defb 000h,000h,0ffh,000h,0fch,000h,0fdh,001h			; tile 19h
	defb 001h,0fdh,001h,001h,0fdh,001h,001h,0fdh
	defb 001h,001h,0fdh,001h,001h,0fdh,001h,001h
	defb 088h,008h,00fh,098h,00bh,00ch,098h,00ah			; tile 1Ah
	defb 00dh,098h,00ah,00dh,098h,00ah,00dh,098h
	defb 00ah,00dh,098h,00ah,00dh,088h,00ah,00dh
	defb 088h,00ah,00dh,098h,00ah,00dh,098h,00ah			; tile 1Bh
	defb 00dh,098h,00ah,00dh,098h,00ah,00dh,098h
	defb 00ah,00dh,098h,00ah,00dh,088h,00ah,00dh
	defb 0ffh,0feh,000h,081h,082h,000h,0bdh,082h			; tile 1Ch
	defb 000h,0bdh,082h,000h,0b5h,092h,000h,0b5h
	defb 082h,010h,0a5h,082h,000h,0bdh,082h,000h
	defb 036h,03eh,07fh,022h,03eh,07fh,000h,000h			; tile 1Dh
	defb 041h,03eh,000h,041h,03eh,03eh,07fh,022h
	defb 03eh,07fh,036h,03eh,07fh,000h,000h,041h
	defb 0ffh,000h,000h,0ffh,000h,000h,080h,055h			; tile 1Eh
	defb 055h,080h,000h,000h,0ffh,000h,000h,080h
	defb 040h,03eh,0beh,000h,040h,080h,000h,000h
; AB5Eh. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_281:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h			; tile 01h
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 02h
; AB76h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_284:
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh			; tile 00h
; AB7Eh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_285:
	defb 040h,080h,040h,080h,040h,080h,040h,080h			; tile 00h
	defb 040h,080h,040h,080h,040h,080h,040h,0bfh
	defb 040h,080h,040h,080h,040h,080h,040h,080h			; tile 01h
	defb 040h,080h,040h,080h,040h,080h,040h,080h
	defb 001h,000h,001h,000h,001h,000h,001h,000h			; tile 02h
	defb 001h,000h,001h,000h,001h,000h,001h,0feh
	defb 07fh,000h,07fh,080h,07fh,080h,07fh,080h			; tile 03h
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h
; ABBEh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_2a0:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 01h
; ABCEh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_2a2:
	defb 03fh,080h,03fh,080h,03fh,080h,03fh,080h			; tile 00h
	defb 03fh,080h,03fh,080h,03fh,080h,03fh,080h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh			; tile 01h
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 03fh,080h,03fh,080h,03fh,080h,080h,0ffh			; tile 02h
	defb 000h,080h,03fh,080h,03fh,080h,03fh,080h
	defb 03fh,080h,03fh,080h,03fh,080h,03fh,080h			; tile 03h
	defb 03fh,080h,03fh,080h,03fh,080h,000h,080h
; AC0Eh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_2a6:
	defb 084h,0c0h,084h,0c0h,084h,0c0h,084h,0c0h			; tile 00h
	defb 084h,0c0h,084h,0c0h,084h,0c0h,084h,0c0h
	defb 085h,0c0h,085h,0c0h,085h,0c0h,085h,0c0h			; tile 01h
	defb 084h,0c0h,084h,0c0h,084h,0c0h,084h,0c0h
	defb 09fh,0c0h,09fh,0c0h,09fh,0c0h,09fh,0c0h			; tile 02h
	defb 08fh,0c0h,08fh,0c0h,08fh,0c0h,08fh,0c0h
; AC3Eh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_2a9:
	defb 006h,003h,006h,003h,006h,003h,006h,003h			; tile 00h
	defb 00eh,003h,00eh,003h,00eh,003h,00eh,003h
	defb 01eh,023h,01eh,023h,01eh,023h,01eh,023h			; tile 01h
	defb 09eh,023h,09eh,023h,09eh,023h,09eh,023h
	defb 09eh,023h,09eh,023h,09eh,023h,09eh,023h			; tile 02h
	defb 09eh,023h,09eh,023h,09eh,023h,09eh,023h
	defb 09eh,023h,09eh,023h,09eh,023h,09eh,023h			; tile 03h
	defb 002h,003h,0feh,01fh,0e0h,01fh,0e0h,01fh
; AC7Eh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_4f_2b0:
	defb 000h,000h,000h,003h,001h,006h,003h,00ch			; tile 00h
	defb 003h,004h,003h,00ch,007h,008h,007h,0f8h
	defb 000h,0d3h,0d1h,02eh,0ffh,000h,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,072h,030h,0cfh,0feh,001h,0ffh,000h			; tile 02h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,000h,000h,080h,000h,080h,080h,040h			; tile 03h
	defb 080h,040h,080h,040h,080h,060h,0c0h,03fh
; ACBEh. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_2b8:
	defb 000h,000h,000h,07fh,07fh,000h,080h,0ffh			; tile 00h
	defb 000h,080h,0c0h,000h,080h,0c0h,03fh,0bfh
	defb 0c0h,000h,0bfh,0c0h,000h,0bfh,0c0h,000h
	defb 000h,000h,000h,0ffh,0ffh,000h,000h,0ffh			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 000h,000h,000h,0ffh,0ffh,000h,000h,0ffh			; tile 02h
	defb 000h,000h,000h,000h,000h,000h,0bfh,03fh
	defb 080h,000h,03fh,000h,080h,03fh,000h,080h
	defb 000h,000h,000h,0feh,0feh,000h,002h,0ffh			; tile 03h
	defb 000h,002h,003h,000h,002h,003h,0fch,0feh
	defb 003h,000h,0feh,003h,000h,0feh,003h,000h
	defb 087h,0c0h,000h,087h,0c0h,000h,087h,0c0h			; tile 04h
	defb 000h,080h,0c0h,007h,084h,0c0h,000h,087h
	defb 0c0h,000h,087h,0c0h,000h,087h,0c0h,000h
	defb 0e2h,003h,01ch,0e2h,003h,01ch,0e2h,003h			; tile 05h
	defb 01ch,002h,023h,0dch,002h,023h,01ch,0c2h
	defb 023h,01ch,0c2h,023h,01ch,0c2h,023h,01ch
	defb 084h,0c0h,000h,084h,0c0h,000h,084h,0c0h			; tile 06h
	defb 000h,084h,0c0h,000h,080h,0c0h,000h,0bfh
	defb 0f8h,000h,087h,0f8h,000h,087h,0f8h,000h
; AD66h. Tile list: slot 0 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_slot_0:
	defb 046h,00ch,003h			; 6 tiles, 2 bitplanes, cell 0/3
	defw tiles_tower_floor_1_003
	defb 042h,008h,010h			; 2 tiles, 2 bitplanes, cell 0/16
	defw tiles_tower_floor_1_010
	defb 043h,00ch,012h			; 3 tiles, 2 bitplanes, cell 0/18
	defw tiles_tower_floor_1_012
	defb 043h,008h,015h			; 3 tiles, 2 bitplanes, cell 0/21
	defw tiles_tower_floor_1_015
	defb 082h,002h,018h			; 2 tiles, 3 bitplanes, cell 0/24
	defw tiles_tower_floor_1_018
	defb 004h,000h,020h			; 4 tiles, 1 bitplane, cell 1/0
	defw tiles_tower_floor_1_020
	defb 042h,002h,024h			; 2 tiles, 2 bitplanes, cell 1/4
	defw tiles_tower_floor_1_024
	defb 043h,00ch,026h			; 3 tiles, 2 bitplanes, cell 1/6
	defw tiles_tower_floor_1_026
	defb 048h,00ch,032h			; 8 tiles, 2 bitplanes, cell 1/18
	defw tiles_tower_floor_1_032
	defb 081h,002h,03ah			; 1 tiles, 3 bitplanes, cell 1/26
	defw tiles_tower_floor_1_03a
	defb 042h,005h,043h			; 2 tiles, 2 bitplanes, cell 2/3
	defw tiles_tower_floor_1_043
	defb 083h,01bh,048h			; 3 tiles, 3 bitplanes, cell 2/8
	defw tiles_tower_floor_1_048
	defb 083h,008h,04bh			; 3 tiles, 3 bitplanes, cell 2/11
	defw tiles_tower_floor_1_04b
	defb 04ah,002h,04eh			; 10 tiles, 2 bitplanes, cell 2/14
	defw tiles_tower_floor_1_04e
	defb 045h,000h,059h			; 5 tiles, 2 bitplanes, cell 2/25
	defw tiles_tower_floor_1_059
	defb 093h,005h,05eh			; 19 tiles, 3 bitplanes, cell 2/30
	defw tiles_tower_floor_1_05e
	defb 082h,002h,072h			; 2 tiles, 3 bitplanes, cell 3/18
	defw tiles_tower_floor_1_072
	defb 0ffh
; ADBCh. Tile list: slot 1 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_slot_1:
	defb 04fh,007h,081h			; 15 tiles, 2 bitplanes, cell 4/1
	defw tiles_tower_floor_1_081
	defb 042h,002h,090h			; 2 tiles, 2 bitplanes, cell 4/16
	defw tiles_tower_floor_1_090
	defb 042h,005h,092h			; 2 tiles, 2 bitplanes, cell 4/18
	defw tiles_tower_floor_1_092
	defb 082h,007h,094h			; 2 tiles, 3 bitplanes, cell 4/20
	defw tiles_tower_floor_1_094
	defb 00fh,003h,0a0h			; 15 tiles, 1 bitplane, cell 5/0
	defw tiles_tower_floor_1_0a0
	defb 043h,005h,0b0h			; 3 tiles, 2 bitplanes, cell 5/16
	defw tiles_tower_floor_1_0b0
	defb 042h,007h,0b3h			; 2 tiles, 2 bitplanes, cell 5/19
	defw tiles_tower_floor_1_0b3
	defb 087h,007h,0b5h			; 7 tiles, 3 bitplanes, cell 5/21
	defw tiles_tower_floor_1_0b5
	defb 002h,004h,0c0h			; 2 tiles, 1 bitplane, cell 6/0
	defw tiles_tower_floor_1_0c0
	defb 042h,004h,0c2h			; 2 tiles, 2 bitplanes, cell 6/2
	defw tiles_tower_floor_1_0c2
	defb 087h,004h,0c4h			; 7 tiles, 3 bitplanes, cell 6/4
	defw tiles_tower_floor_1_0c4
	defb 047h,007h,0d0h			; 7 tiles, 2 bitplanes, cell 6/16
	defw tiles_tower_floor_1_0d0
	defb 085h,007h,0d7h			; 5 tiles, 3 bitplanes, cell 6/23
	defw tiles_tower_floor_1_0d7
	defb 0ffh
; ADFEh. Tile list: slot 5 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_slot_5:
	defb 082h,009h,0a6h			; 2 tiles, 3 bitplanes, cell 5/6
	defw tiles_tower_floor_1_2a6
	defb 046h,009h,0a8h			; 6 tiles, 2 bitplanes, cell 5/8
	defw tiles_tower_floor_1_2a8
	defb 041h,017h,0aeh			; 1 tiles, 2 bitplanes, cell 5/14
	defw tiles_tower_floor_1_2ae
	defb 041h,018h,0afh			; 1 tiles, 2 bitplanes, cell 5/15
	defw tiles_tower_floor_1_2af
	defb 043h,009h,09dh			; 3 tiles, 2 bitplanes, cell 4/29
	defw tiles_tower_floor_1_29d
	defb 0ffh
; AE18h. Tile list: record 3 of prison_b3; record 5 of prison_b1. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_prison_b3_record_3:
	defb 082h,000h,0a6h			; 2 tiles, 3 bitplanes, cell 5/6
	defw tiles_tower_floor_1_2a6
	defb 046h,000h,0a8h			; 6 tiles, 2 bitplanes, cell 5/8
	defw tiles_tower_floor_1_2a8
	defb 041h,01eh,0aeh			; 1 tiles, 2 bitplanes, cell 5/14
	defw tiles_tower_floor_1_2ae
	defb 041h,021h,0afh			; 1 tiles, 2 bitplanes, cell 5/15
	defw tiles_tower_floor_1_2af
	defb 0ffh
; AE2Dh. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_003:
	defb 0e5h,0e4h,0fah,0fah,0b9h,0b9h,0deh,0deh			; tile 00h
	defb 0afh,08eh,0d7h,0d7h,0abh,0a3h,0d7h,0d7h
	defb 055h,044h,0aah,0aah,055h,011h,0abh,0aah			; tile 01h
	defb 055h,044h,0aah,0aah,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,080h,0ffh,0c0h,0ffh,0e0h,0ffh,0f0h			; tile 02h
	defb 0bfh,0b8h,0dfh,0dch,0afh,0aeh,0d7h,0d7h
	defb 075h,074h,0bah,0bah,05dh,01dh,0aeh,0aeh			; tile 03h
	defb 057h,047h,0abh,0abh,0ffh,0ffh,0ffh,0ffh
	defb 0abh,08bh,0d7h,0d7h,0abh,0a3h,0d7h,0d7h			; tile 04h
	defb 0abh,08bh,0d7h,0d7h,0abh,0a3h,0d7h,0d7h
	defb 0abh,08bh,0d7h,0d7h,0ebh,0e3h,0f7h,0f7h			; tile 05h
	defb 0bbh,0bbh,0dfh,0dfh,0afh,0afh,0d7h,0d7h
; AE8Dh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_010:
	defb 0ffh,0ffh,0ffh,080h,0fdh,082h,0dfh,0a0h			; tile 00h
	defb 0fbh,084h,0feh,081h,0bfh,0c0h,000h,000h
	defb 0feh,0feh,07eh,080h,0fch,002h,0deh,020h			; tile 01h
	defb 0fah,004h,0feh,000h,0deh,020h,000h,000h
; AEADh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_012:
	defb 000h,0ffh,000h,080h,002h,080h,020h,080h			; tile 00h
	defb 004h,080h,001h,080h,040h,080h,0ffh,0ffh
	defb 001h,0ffh,081h,001h,003h,001h,021h,001h			; tile 01h
	defb 005h,001h,001h,001h,021h,001h,0ffh,0ffh
	defb 001h,0ffh,081h,001h,0c3h,001h,0e1h,001h			; tile 02h
	defb 0b5h,041h,0f9h,001h,0edh,011h,001h,001h
; AEDDh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_015:
	defb 0feh,0feh,07eh,080h,0fch,002h,0deh,020h			; tile 00h
	defb 0fah,024h,0deh,018h,016h,024h,000h,000h
	defb 0feh,0feh,07eh,080h,0dch,002h,0beh,020h			; tile 01h
	defb 0f2h,044h,0feh,008h,0deh,020h,000h,000h
	defb 0efh,08fh,09fh,010h,0fdh,0e2h,0cfh,0a0h			; tile 02h
	defb 0fbh,094h,0feh,081h,0afh,0d0h,000h,000h
; AF0Dh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_018:
	defb 07eh,0feh,000h,0beh,000h,000h,01ch,002h			; tile 00h
	defb 000h,02eh,000h,000h,002h,004h,000h,002h
	defb 000h,000h,020h,000h,000h,0ffh,0ffh,0ffh
	defb 000h,0ffh,000h,080h,080h,000h,0c2h,080h			; tile 01h
	defb 000h,0c0h,0a0h,000h,0f4h,080h,000h,0f9h
	defb 080h,000h,0bch,0c0h,000h,001h,001h,001h
; AF3Dh. 4 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_tower_floor_1_020:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0efh,0efh,0ffh,0efh,0ffh,0efh			; tile 01h
	defb 0efh,0efh,0ebh,0afh,0aah,0a8h,000h,000h			; tile 02h
	defb 0ffh,0ffh,0ffh,0dfh,0dfh,08bh,002h,000h			; tile 03h
; AF5Dh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_024:
	defb 0ffh,000h,07fh,000h,04ah,000h,000h,000h			; tile 00h
	defb 090h,0ffh,0d1h,000h,0fbh,000h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0bbh,000h,0a8h,000h			; tile 01h
	defb 084h,0ffh,095h,000h,0dfh,000h,0ffh,000h
; AF7Dh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_026:
	defb 0fdh,001h,0e9h,001h,0ffh,001h,0ffh,001h			; tile 00h
	defb 0f5h,001h,0ffh,001h,0fdh,001h,0f9h,001h
	defb 0fdh,001h,0ffh,001h,0f9h,001h,0ffh,001h			; tile 01h
	defb 0fdh,001h,0ffh,001h,0e9h,001h,0fdh,001h
	defb 0ffh,0ffh,000h,000h,0b6h,000h,0f7h,000h			; tile 02h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
; AFADh. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_032:
	defb 0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h			; tile 00h
	defb 0b1h,0a1h,0b1h,0a1h,0b1h,0a1h,0b1h,0a1h
	defb 031h,021h,031h,021h,031h,021h,031h,021h			; tile 01h
	defb 031h,0a1h,031h,0a1h,031h,0a1h,031h,0a1h
	defb 0eeh,0ffh,055h,0ffh,0bbh,0ffh,0ffh,000h			; tile 02h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0e1h,011h,0e1h,011h,0e1h,011h,0e1h,011h			; tile 03h
	defb 0f1h,009h,0f1h,009h,0f1h,009h,0f1h,009h
	defb 0f9h,005h,0f9h,005h,0f9h,005h,0e9h,005h			; tile 04h
	defb 0fdh,003h,0edh,003h,045h,003h,003h,001h
	defb 0ffh,0ffh,001h,000h,0b6h,001h,0f6h,001h			; tile 05h
	defb 0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 067h,0a0h,061h,0a0h,06fh,0a0h,067h,0a0h			; tile 06h
	defb 06fh,0a0h,067h,0a0h,06fh,0a0h,063h,0a0h
	defb 0f4h,007h,0e4h,007h,084h,007h,0e4h,007h			; tile 07h
	defb 0c4h,007h,0f4h,007h,0c4h,007h,0e4h,007h
; B02Dh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_03a:
	defb 0b1h,061h,021h,0b1h,061h,021h,0b1h,061h			; tile 00h
	defb 021h,031h,021h,021h,0c1h,0e1h,001h,0c1h
	defb 021h,001h,0c1h,021h,001h,0c1h,021h,001h
; B045h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_043:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,0eeh,0ffh,055h,0ffh,0bbh,0ffh,055h			; tile 01h
	defb 0ffh,0eeh,0ffh,055h,0ffh,0bbh,0ffh,055h
; B065h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_048:
	defb 000h,00ch,0ffh,07fh,07fh,0ffh,060h,0efh			; tile 00h
	defb 0ffh,000h,0ffh,0e0h,01fh,0ffh,01fh,07fh
	defb 0ffh,0f8h,07fh,0ffh,0ffh,000h,07fh,0ffh
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0feh			; tile 01h
	defb 0ffh,00fh,0ffh,01fh,0e0h,0f7h,0efh,0f0h
	defb 0ffh,070h,0ffh,0ffh,0ffh,000h,0ffh,0ffh
	defb 001h,0feh,0feh,0ffh,0feh,0feh,0ffh,03eh			; tile 02h
	defb 0feh,0f1h,07eh,0feh,001h,0feh,0f0h,00fh
	defb 0feh,00eh,0ffh,0feh,0feh,001h,0feh,0feh
; B0ADh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_04b:
	defb 080h,000h,0ffh,088h,008h,0ffh,020h,0a8h			; tile 00h
	defb 0ffh,008h,0a8h,0ffh,000h,088h,0ffh,080h
	defb 0ffh,000h,05fh,0b8h,018h,0ffh,0ffh,0ffh
	defb 000h,000h,0ffh,000h,07ch,0ffh,000h,07ch			; tile 01h
	defb 0ffh,000h,000h,0ffh,07eh,07eh,0abh,07eh
	defb 0fbh,03ah,0bfh,042h,002h,0ffh,0ffh,0ffh
	defb 001h,001h,0ffh,011h,011h,0ffh,005h,015h			; tile 02h
	defb 0ffh,011h,015h,0ffh,001h,011h,0ffh,001h
	defb 0ffh,001h,0dfh,039h,019h,0ffh,0ffh,0ffh
; B0F5h. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_04e:
	defb 000h,0ffh,000h,0ffh,000h,0e7h,020h,0fbh			; tile 00h
	defb 018h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 000h,0ffh,000h,0ffh,000h,0efh,010h,0dfh			; tile 01h
	defb 020h,0ffh,000h,0fbh,004h,0ffh,000h,0ffh
	defb 000h,0fdh,0fdh,0ffh,085h,0f8h,08dh,0f0h			; tile 02h
	defb 098h,0e0h,097h,0e0h,066h,081h,094h,0e3h
	defb 018h,0efh,0efh,0ffh,0e7h,008h,0e7h,008h			; tile 03h
	defb 000h,000h,0fdh,002h,090h,06fh,000h,0ffh
	defb 0c2h,07ch,042h,0fch,062h,03ch,072h,01ch			; tile 04h
	defb 032h,01ch,0d2h,01ch,0cch,010h,05ch,09eh
	defb 090h,0e7h,090h,0e7h,094h,0e3h,064h,083h			; tile 05h
	defb 0eeh,0f1h,098h,0e7h,094h,0e3h,090h,0e7h
	defb 052h,09ch,012h,0dch,052h,09ch,00ch,0d0h			; tile 06h
	defb 05dh,09eh,0d2h,01ch,052h,09ch,052h,09ch
	defb 006h,081h,0f2h,0f9h,080h,0fch,080h,0fdh			; tile 07h
	defb 0fdh,0fdh,0fdh,080h,0fdh,080h,000h,000h
	defb 008h,0f7h,0bdh,042h,000h,000h,018h,0efh			; tile 08h
	defb 0efh,0ffh,0e7h,008h,0e7h,008h,000h,000h
	defb 0cch,010h,0dch,01eh,003h,03ch,082h,07ch			; tile 09h
	defb 07eh,0fch,03eh,040h,03eh,040h,000h,000h
; B195h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_059:
	defb 00dh,07bh,00dh,07bh,00dh,07bh,00dh,07bh			; tile 00h
	defb 00dh,07bh,00dh,07bh,00dh,07bh,00dh,07bh
	defb 00ch,07bh,00ch,07bh,00ch,07bh,00ch,07bh			; tile 01h
	defb 00dh,07ah,00dh,07ah,00dh,07ah,00dh,07ah
	defb 00fh,078h,00fh,078h,00fh,078h,00ch,078h			; tile 02h
	defb 008h,07fh,007h,078h,007h,078h,007h,078h
	defb 00fh,070h,00fh,070h,00fh,070h,00fh,070h			; tile 03h
	defb 01fh,060h,01fh,060h,01fh,060h,01fh,060h
	defb 03fh,040h,03fh,040h,03fh,040h,03fh,040h			; tile 04h
	defb 06fh,000h,06fh,000h,042h,000h,000h,000h
; B1E5h. 19 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_05e:
	defb 000h,0feh,001h,000h,001h,002h,051h,002h			; tile 00h
	defb 005h,001h,002h,009h,089h,002h,019h,009h
	defb 012h,029h,009h,032h,049h,009h,072h,089h
	defb 080h,0ffh,000h,0c8h,0c0h,000h,0a0h,0a0h			; tile 01h
	defb 040h,0b5h,0b0h,040h,0a8h,0a8h,040h,0a4h
	defb 0a4h,048h,0a2h,0a2h,04ch,0a1h,0a1h,04eh
	defb 0fbh,008h,000h,03bh,028h,000h,0f8h,00fh			; tile 02h
	defb 000h,0f0h,010h,000h,03fh,03fh,080h,075h
	defb 0b5h,00ah,0ffh,07bh,000h,037h,0b5h,008h
	defb 07fh,000h,000h,055h,000h,02ah,0c0h,03fh			; tile 03h
	defb 040h,080h,080h,000h,0ffh,0ffh,000h,055h
	defb 055h,0aah,0ffh,0bbh,000h,0ffh,055h,000h
	defb 079h,002h,004h,059h,003h,004h,0c3h,038h			; tile 04h
	defb 042h,082h,083h,000h,0ffh,0ffh,000h,055h
	defb 055h,0aah,0ffh,0bbh,000h,0ffh,055h,000h
	defb 000h,000h,0ffh,054h,001h,080h,02ah,02bh			; tile 05h
	defb 080h,054h,001h,080h,02ah,02bh,080h,054h
	defb 001h,080h,02ah,02bh,080h,000h,0ffh,000h
	defb 029h,011h,0e6h,009h,031h,084h,009h,031h			; tile 06h
	defb 084h,001h,001h,084h,029h,011h,0e6h,009h
	defb 031h,084h,009h,031h,084h,001h,001h,084h
	defb 030h,000h,004h,068h,010h,0a3h,049h,031h			; tile 07h
	defb 000h,011h,021h,002h,001h,001h,08eh,019h
	defb 021h,0c6h,099h,0a1h,004h,081h,081h,004h
	defb 01ch,003h,000h,070h,00fh,010h,068h,013h			; tile 08h
	defb 029h,0c0h,033h,041h,0c0h,03fh,040h,0c0h
	defb 03fh,040h,0c0h,0bfh,040h,020h,05fh,020h
	defb 010h,0e0h,008h,000h,0f8h,044h,002h,0feh			; tile 09h
	defb 040h,003h,0fdh,040h,003h,0edh,040h,013h
	defb 0edh,010h,003h,07dh,000h,087h,079h,080h
	defb 0b0h,08fh,030h,06dh,052h,00dh,03fh,030h			; tile 0Ah
	defb 000h,04fh,08fh,050h,090h,060h,00fh,014h
	defb 06bh,014h,090h,020h,010h,091h,048h,010h
	defb 007h,0fbh,000h,01fh,0e7h,000h,0cdh,00dh			; tile 0Bh
	defb 030h,0f9h,0f9h,002h,021h,021h,0c6h,071h
	defb 0a1h,00eh,0b1h,0a1h,00eh,0b1h,021h,00eh
	defb 081h,06ch,000h,090h,060h,013h,090h,06fh			; tile 0Ch
	defb 010h,093h,07ch,010h,09fh,07fh,01fh,09fh
	defb 06fh,01fh,093h,06ch,010h,013h,06ch,010h
	defb 0a1h,021h,00eh,021h,021h,0c6h,071h,0a1h			; tile 0Dh
	defb 006h,0b1h,021h,006h,0b1h,021h,00eh,0b3h
	defb 023h,00ch,0bdh,02dh,000h,0b1h,031h,002h
	defb 093h,06ch,010h,013h,02ch,010h,013h,028h			; tile 0Eh
	defb 010h,0d3h,0ach,010h,043h,058h,080h,021h
	defb 020h,0c0h,010h,010h,06fh,0ffh,0ffh,000h
	defb 0b1h,021h,00eh,0b1h,021h,00eh,0b1h,021h			; tile 0Fh
	defb 00eh,0a1h,021h,00eh,0b2h,022h,00dh,0a4h
	defb 0a4h,00bh,028h,028h,0d6h,0ffh,0ffh,000h
	defb 03fh,0beh,000h,037h,0b5h,008h,03fh,0bbh			; tile 10h
	defb 000h,030h,0b0h,008h,030h,030h,04fh,03fh
	defb 03fh,040h,03fh,03fh,0c0h,0ffh,0ffh,000h
	defb 03fh,0bfh,000h,037h,0b5h,008h,03fh,0bbh			; tile 11h
	defb 000h,037h,0b5h,008h,03fh,0beh,000h,037h
	defb 0b5h,008h,03fh,0bbh,000h,037h,0b5h,008h
	defb 03fh,0beh,000h,037h,0b5h,008h,03fh,0bbh			; tile 12h
	defb 000h,037h,0b5h,008h,03fh,0beh,000h,037h
	defb 0b5h,008h,03fh,0bbh,000h,037h,0b5h,008h
; B3ADh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_072:
	defb 071h,0aeh,020h,07eh,0bfh,03eh,072h,0b3h			; tile 00h
	defb 03ah,06eh,0b3h,03eh,07eh,0b3h,03ah,07eh
	defb 0bfh,03eh,071h,0aeh,020h,06fh,0a0h,020h
	defb 08ch,077h,004h,07ch,0ffh,07ch,064h,0c7h			; tile 01h
	defb 054h,05ch,0e7h,07ch,074h,0c7h,054h,07ch
	defb 0ffh,07ch,08ch,077h,004h,0f4h,007h,004h
; B3DDh. 15 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_081:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 022h,022h,066h,044h,0cch,088h,044h,044h			; tile 01h
	defb 022h,022h,066h,044h,0cch,088h,000h,000h
	defb 0ffh,000h,022h,099h,044h,033h,000h,0bbh			; tile 02h
	defb 000h,0ddh,022h,099h,044h,0bbh,000h,0ffh
	defb 0ffh,000h,022h,099h,044h,0b3h,000h,0bbh			; tile 03h
	defb 002h,0dah,022h,090h,04ch,0bah,004h,0b5h
	defb 0ffh,000h,022h,099h,044h,033h,000h,0bbh			; tile 04h
	defb 022h,022h,066h,044h,044h,033h,000h,000h
	defb 000h,0f2h,026h,094h,04ch,0bah,004h,0b6h			; tile 05h
	defb 000h,0d0h,026h,094h,04ch,0bah,004h,0b6h
	defb 0ffh,000h,022h,019h,0c4h,0b3h,040h,05bh			; tile 06h
	defb 022h,02ah,062h,040h,044h,003h,000h,000h
	defb 022h,022h,066h,044h,0cch,088h,044h,044h			; tile 07h
	defb 022h,022h,066h,044h,000h,0ffh,0ffh,000h
	defb 000h,0d0h,026h,094h,04ch,03ah,004h,0b6h			; tile 08h
	defb 020h,028h,066h,044h,044h,032h,000h,000h
	defb 000h,080h,026h,084h,04ch,0a8h,004h,0bch			; tile 09h
	defb 000h,0d4h,026h,094h,04ch,0bah,004h,0b6h
	defb 0ffh,000h,022h,099h,044h,033h,000h,0bbh			; tile 0Ah
	defb 022h,02ah,062h,040h,044h,003h,000h,000h
	defb 0ffh,000h,022h,099h,044h,033h,000h,0bbh			; tile 0Bh
	defb 022h,022h,066h,044h,044h,000h,000h,000h
	defb 0ffh,000h,0ffh,000h,080h,07fh,080h,072h			; tile 0Ch
	defb 080h,072h,080h,072h,08dh,00dh,0f4h,00bh
	defb 0ffh,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 0Dh
	defb 000h,000h,000h,000h,0ffh,0ffh,044h,0bbh
	defb 0ffh,000h,0ffh,000h,000h,0ffh,000h,001h			; tile 0Eh
	defb 000h,001h,000h,001h,0feh,0ffh,044h,0bbh
; B4CDh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_090:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,000h			; tile 00h
	defb 000h,000h,0ffh,0ffh,0ffh,000h,0ffh,000h
	defb 0feh,000h,0feh,000h,0feh,000h,000h,000h			; tile 01h
	defb 000h,000h,0feh,0feh,0feh,000h,0feh,000h
; B4EDh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_092:
	defb 044h,000h,022h,000h,066h,022h,0cch,044h			; tile 00h
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h
	defb 044h,000h,022h,000h,066h,022h,0cch,044h			; tile 01h
	defb 000h,000h,000h,000h,000h,0feh,000h,000h
; B50Dh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_094:
	defb 080h,072h,000h,080h,072h,000h,080h,072h			; tile 00h
	defb 000h,080h,07fh,000h,0f2h,00dh,000h,00fh
	defb 082h,00dh,08dh,07fh,000h,080h,072h,000h
	defb 080h,040h,000h,080h,060h,000h,080h,070h			; tile 01h
	defb 000h,080h,07fh,000h,0f2h,00dh,000h,00fh
	defb 082h,00dh,08dh,07fh,000h,080h,072h,000h
; B53Dh. 15 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_tower_floor_1_0a0:
	defb 0ffh,0ffh,081h,081h,099h,099h,099h,099h			; tile 00h
	defb 0ffh,0ffh,0f1h,0f1h,0f9h,0f9h,0f9h,0f9h			; tile 01h
	defb 0ffh,0ffh,081h,081h,0f9h,0f9h,0f9h,0f9h			; tile 02h
	defb 099h,099h,099h,099h,099h,099h,081h,081h			; tile 03h
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h			; tile 04h
	defb 081h,081h,09fh,09fh,09fh,09fh,081h,081h			; tile 05h
	defb 081h,081h,0f9h,0f9h,0f9h,0f9h,081h,081h			; tile 06h
	defb 081h,081h,099h,099h,099h,099h,081h,081h			; tile 07h
	defb 081h,081h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h			; tile 08h
	defb 0ffh,0ffh,099h,099h,099h,099h,099h,099h			; tile 09h
	defb 0ffh,0ffh,081h,081h,09fh,09fh,09fh,09fh			; tile 0Ah
	defb 0ffh,0c3h,0c3h,0c3h,081h,0c3h,0e7h,0ffh			; tile 0Bh
	defb 0ffh,0e7h,0c3h,081h,0c3h,0c3h,0c3h,0ffh			; tile 0Ch
	defb 0ffh,0ffh,051h,056h,051h,057h,0b7h,0ffh			; tile 0Dh
	defb 0ffh,0edh,0eah,08ah,06ah,08ah,0ffh,0ffh			; tile 0Eh
; B5B5h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_0b0:
	defb 07fh,000h,07fh,03fh,04fh,010h,04fh,010h			; tile 00h
	defb 04fh,010h,04fh,010h,040h,000h,07fh,000h
	defb 0ffh,000h,0fdh,0feh,0f9h,002h,0f9h,002h			; tile 01h
	defb 0f9h,002h,0f9h,002h,001h,002h,0ffh,000h
	defb 03fh,000h,03fh,03fh,00fh,010h,00fh,010h			; tile 02h
	defb 04fh,000h,04fh,000h,040h,000h,067h,000h
; B5E5h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_0b3:
	defb 0f1h,0feh,0f5h,00ch,0f5h,0fch,0f5h,0fch			; tile 00h
	defb 0f5h,0fch,0f5h,0fch,005h,00ch,0f5h,0fch
	defb 00fh,0ffh,05fh,0c0h,05fh,0cfh,05fh,0cfh			; tile 01h
	defb 05fh,0cfh,05fh,0cfh,050h,0c0h,05fh,0cfh
; B605h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_0b5:
	defb 0f7h,0fah,004h,0f7h,00ah,004h,0f7h,0fah			; tile 00h
	defb 004h,0f7h,0fah,004h,0f7h,0fah,004h,0f7h
	defb 0fah,004h,007h,00ah,004h,0f7h,0fah,004h
	defb 05fh,08fh,040h,05fh,080h,040h,077h,0a7h			; tile 01h
	defb 040h,077h,0a7h,040h,073h,0a3h,040h,073h
	defb 0a3h,040h,070h,0a0h,040h,079h,0a9h,040h
	defb 0e7h,08dh,042h,0f7h,095h,042h,0e7h,08dh			; tile 02h
	defb 042h,0f7h,095h,042h,0e7h,08dh,042h,0f7h
	defb 095h,042h,0e7h,08dh,042h,0f7h,095h,042h
	defb 08eh,0b2h,004h,0beh,0b2h,004h,08eh,0b2h			; tile 03h
	defb 004h,0beh,0b2h,004h,08eh,0b2h,004h,0beh
	defb 0b2h,004h,08eh,0b2h,004h,0beh,0b2h,004h
; B665h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_tower_floor_1_0c0:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 01h
; B675h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_0c2:
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,000h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 07fh,082h,07fh,0bah,047h,082h,07fh,082h			; tile 01h
	defb 0ffh,0feh,0dfh,028h,0dfh,028h,0ffh,038h
; B695h. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_0c4:
	defb 00fh,08fh,060h,02fh,0a8h,040h,06fh,0e8h			; tile 00h
	defb 003h,06fh,0e8h,082h,07dh,0eah,080h,05dh
	defb 0cah,0a0h,01dh,08ah,0e0h,01dh,08ah,060h
	defb 00dh,08ah,060h,02dh,0aah,040h,06dh,0eah			; tile 01h
	defb 000h,06dh,0eah,080h,07dh,0eah,080h,05dh
	defb 0cah,0a0h,01dh,08ah,0e0h,01dh,08ah,060h
	defb 00dh,08ah,060h,02dh,0aah,040h,06dh,0eah			; tile 02h
	defb 000h,06dh,0eah,080h,07dh,0eah,080h,05dh
	defb 0cah,0a0h,01dh,08ah,0e0h,018h,088h,060h
	defb 0ffh,054h,000h,0ffh,054h,000h,0ffh,054h			; tile 03h
	defb 000h,0ffh,000h,000h,0c3h,03eh,0c0h,0ffh
	defb 002h,080h,07fh,0bah,038h,047h,082h,000h
	defb 0f0h,0f8h,006h,0f2h,01ah,004h,016h,0deh			; tile 04h
	defb 000h,0d6h,01eh,008h,0d7h,01eh,008h,0d5h
	defb 01ch,00ah,031h,0d8h,00eh,031h,038h,006h
	defb 0d0h,018h,006h,0d2h,01ah,004h,0d6h,01eh			; tile 05h
	defb 000h,0d6h,01eh,008h,0d7h,01eh,008h,0d5h
	defb 01ch,00ah,0d1h,018h,00eh,0d1h,018h,006h
	defb 0d0h,018h,006h,0d2h,01ah,004h,036h,0deh			; tile 06h
	defb 000h,036h,03eh,008h,0d7h,01eh,008h,0d5h
	defb 01ch,00ah,0d1h,018h,00eh,011h,018h,006h
; B73Dh. 7 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_0d0:
	defb 0a0h,0c4h,0a1h,0c1h,0a2h,0c3h,0a4h,0c6h			; tile 00h
	defb 090h,0e4h,090h,0e0h,090h,0e0h,094h,0e4h
	defb 088h,0e4h,089h,0e1h,08ah,0e3h,08ch,0e6h			; tile 01h
	defb 084h,0e8h,084h,0e8h,084h,0e8h,084h,0e8h
	defb 086h,0e8h,087h,0e9h,086h,0e9h,086h,0e8h			; tile 02h
	defb 085h,0e8h,085h,0e8h,085h,0e8h,085h,0e8h
	defb 084h,0e9h,004h,069h,004h,069h,004h,0e9h			; tile 03h
	defb 0c4h,029h,0c4h,029h,004h,069h,0c4h,029h
	defb 024h,0c9h,0e4h,009h,004h,029h,0e4h,009h			; tile 04h
	defb 004h,0e9h,0e4h,009h,004h,009h,0f4h,009h
	defb 004h,0f9h,0f4h,009h,004h,009h,0fch,001h			; tile 05h
	defb 004h,0f9h,0fch,001h,000h,005h,0fch,001h
	defb 000h,0fdh,0fch,001h,000h,001h,0feh,001h			; tile 06h
	defb 000h,0ffh,000h,001h,0ffh,000h,001h,0feh
; B7ADh. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_0d7:
	defb 000h,0ffh,001h,0fch,0ffh,001h,000h,003h			; tile 00h
	defb 001h,044h,047h,001h,002h,045h,003h,012h
	defb 011h,003h,022h,031h,003h,042h,061h,003h
	defb 006h,043h,005h,006h,003h,005h,006h,003h			; tile 01h
	defb 005h,046h,043h,005h,00ch,047h,009h,01ch
	defb 017h,009h,02ch,037h,009h,04ch,067h,009h
	defb 01ch,04fh,011h,01ch,00fh,011h,01ch,00fh			; tile 02h
	defb 011h,05ch,04fh,011h,03ch,057h,029h,03ch
	defb 017h,029h,03ch,017h,029h,03ch,017h,029h
	defb 06ch,037h,049h,06ch,037h,049h,06ch,037h			; tile 03h
	defb 049h,06ch,037h,049h,06ch,0f7h,009h,06ch
	defb 0f7h,009h,06ch,0f7h,009h,06ch,0f7h,009h
	defb 080h,07fh,000h,0ffh,07fh,000h,080h,000h			; tile 04h
	defb 000h,0c4h,046h,000h,0c0h,084h,000h,0d0h
	defb 090h,000h,0e0h,0b0h,000h,0c4h,0a4h,000h
; B825h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_floor_1_2a6:
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0ffh
	defb 040h,040h,0ffh,040h,040h,0bfh,07fh,07fh
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0ffh
	defb 000h,000h,0ffh,000h,000h,0ffh,0feh,0feh
; B855h. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_2a8:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 00h
	defb 0e0h,000h,0efh,000h,0e8h,000h,0e8h,000h
	defb 097h,080h,017h,000h,017h,000h,0f7h,000h			; tile 01h
	defb 007h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0a5h,0c8h,025h,048h,025h,048h,025h,0c8h			; tile 02h
	defb 065h,088h,0e5h,008h,0a5h,0c8h,0e5h,008h
	defb 025h,048h,0e5h,008h,045h,068h,0e5h,008h			; tile 03h
	defb 005h,028h,0e5h,008h,02dh,020h,0fdh,000h
	defb 00dh,090h,0fdh,000h,015h,010h,0fdh,000h			; tile 04h
	defb 005h,0c8h,0fdh,000h,009h,008h,0fdh,000h
	defb 001h,0e4h,0fdh,000h,005h,004h,0fdh,000h			; tile 05h
	defb 001h,0f0h,003h,002h,0ffh,000h,001h,0feh
; B8B5h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_2ae:
	defb 000h,000h,0ffh,0ffh,07eh,07eh,066h,07eh			; tile 00h
	defb 042h,07eh,07eh,07eh,07eh,07eh,07eh,000h
; B8C5h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_2af:
	defb 000h,000h,000h,000h,07eh,07eh,066h,07eh			; tile 00h
	defb 042h,07eh,07eh,07eh,07eh,07eh,07eh,000h
; B8D5h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_floor_1_29d:
	defb 080h,000h,0bfh,03fh,08fh,010h,08fh,010h			; tile 00h
	defb 08fh,010h,08fh,010h,08fh,010h,08fh,070h
	defb 000h,000h,0ffh,0ffh,0ffh,000h,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 001h,000h,0fdh,0fch,0f1h,008h,0f1h,008h			; tile 02h
	defb 0f1h,008h,0f1h,008h,0f1h,008h,0f1h,00eh
; B905h. Color-set table, 1 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_items:
	defw tile_colors_items_00
; B907h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_items_00:
	defb 007h,08fh
; B909h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_items:
	defb 050h,000h,0e0h			; 16 tiles, 2 bitplanes, cell 7/0
	defw tiles_items_e0
	defb 0ffh
; B90Fh. 16 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_items_e0:
	defb 007h,007h,00bh,00ch,018h,01fh,01fh,010h			; tile 00h
	defb 018h,01fh,038h,037h,038h,037h,018h,017h
	defb 0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0d0h,030h			; tile 01h
	defb 030h,0f0h,018h,0f8h,018h,0f8h,010h,0f0h
	defb 018h,017h,017h,01fh,038h,037h,037h,03fh			; tile 02h
	defb 033h,03fh,018h,01fh,010h,01fh,01fh,01fh
	defb 010h,0f0h,0f0h,0f0h,018h,0f8h,0f8h,0f8h			; tile 03h
	defb 098h,0f8h,030h,0f0h,010h,0f0h,0f0h,0f0h
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh			; tile 04h
	defb 0ffh,0a0h,0b0h,0ffh,0b0h,0ffh,0a0h,0ffh
	defb 000h,000h,000h,000h,000h,000h,0f0h,0f0h			; tile 05h
	defb 0f0h,050h,03dh,0dfh,03fh,0d5h,037h,0ddh
	defb 0a0h,0ffh,0ffh,0ffh,0a0h,0ffh,0a0h,0ffh			; tile 06h
	defb 0ffh,0ffh,003h,003h,003h,003h,003h,003h
	defb 055h,0ffh,0ffh,0ffh,01fh,0ffh,010h,0f0h			; tile 07h
	defb 0f0h,0f0h,040h,0c0h,040h,0c0h,040h,0c0h
	defb 01fh,01fh,01fh,010h,017h,01fh,03fh,033h			; tile 08h
	defb 038h,037h,038h,037h,018h,017h,018h,01fh
	defb 0f0h,0f0h,0d0h,030h,0f0h,0f0h,098h,0f8h			; tile 09h
	defb 018h,0f8h,018h,0f8h,010h,0f0h,030h,0f0h
	defb 038h,037h,03fh,03fh,014h,01fh,012h,01dh			; tile 0Ah
	defb 016h,01dh,01fh,01bh,00bh,00fh,006h,005h
	defb 018h,0f8h,0f8h,0f8h,050h,0f0h,0d0h,0f0h			; tile 0Bh
	defb 050h,0f0h,0f0h,0f0h,0e0h,0e0h,040h,0c0h
	defb 000h,000h,000h,000h,000h,000h,00fh,00fh			; tile 0Ch
	defb 00fh,00ah,0bch,0fbh,0fch,0abh,0ech,0bbh
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh			; tile 0Dh
	defb 0ffh,005h,00dh,0ffh,00dh,0ffh,005h,0ffh
	defb 0aah,0ffh,0ffh,0ffh,0f8h,0ffh,008h,00fh			; tile 0Eh
	defb 00fh,00fh,002h,003h,002h,003h,002h,003h
	defb 005h,0ffh,0ffh,0ffh,005h,0ffh,005h,0ffh			; tile 0Fh
	defb 0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h
; BA0Fh. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_glider:
	defb 000h,080h,0f8h			; page 00h, VRAM F880h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 001h,003h,00fh,01eh,0fdh,0ffh
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 001h,003h,00fh,01fh,03dh,0f3h,0efh,0dfh
	defb 03dh,039h,0feh,0ffh
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 001h,002h,00dh,013h,02eh,0dfh
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 001h,002h,00ch,012h,02eh,0dch,030h,0e0h
	defb 0c2h,0c6h,001h,0feh
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,0f0h,0f8h,0bch,08fh,087h,083h
	defb 098h,09eh,0bfh,0ffh
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 080h,0c0h,0f0h,078h,0bfh,0ffh
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,0b0h,0c8h,0f4h,0fbh,0fch,0ffh
	defb 0e7h,0e1h,0c0h,0ffh
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 080h,040h,0b0h,0c8h,075h,0fbh
	defb 006h,000h			; 6 x 00h
	defb 087h			; copy 7
	defb 001h,003h,007h,006h,002h,002h,001h
	defb 003h,000h			; 3 x 00h
	defb 090h			; copy 16
	defb 001h,003h,00fh,01eh,03ch,0f0h,0e0h,0c0h
	defb 007h,00fh,00fh,00eh,0deh,03ch,00dh,002h
	defb 006h,000h			; 6 x 00h
	defb 087h			; copy 7
	defb 001h,002h,005h,007h,003h,003h,001h
	defb 003h,000h			; 3 x 00h
	defb 096h			; copy 22
	defb 001h,002h,00dh,013h,02fh,0dfh,03fh,0ffh
	defb 0f8h,0f0h,0f0h,0f1h,0e1h,033h,00fh,002h
	defb 0e0h,0cch,01ch,01ch,01fh,01fh
	defb 005h,03fh			; 5 x 3Fh
	defb 09bh			; copy 27
	defb 07fh,078h,0c0h,000h,000h,030h,001h,001h
	defb 061h,0e1h,0e1h,0c1h,001h,001h,081h,0bfh
	defb 0cfh,00fh,00eh,00fh,007h,03fh,0f3h,0e3h
	defb 0e3h,0e0h,0e0h
	defb 005h,0c0h			; 5 x C0h
	defb 0adh			; copy 45
	defb 087h,0b8h,0c0h,000h,000h,0cfh,0feh,0feh
	defb 09eh,01eh,01eh,03eh,0feh,0feh,07eh,07eh
	defb 0ceh,00eh,00fh,00fh,007h,080h,08fh,09fh
	defb 09fh,0bfh,0bfh,0a3h,081h,080h,080h,07ch
	defb 073h,070h,070h,0e0h,0e0h,007h,0fbh,0fch
	defb 0feh,0fch,0e0h,0c0h,080h
	defb 003h,001h			; 3 x 01h
	defb 08dh			; copy 13
	defb 0e0h,01ch,003h,000h,000h,0ffh,0f0h,0e0h
	defb 0e0h,0c0h,0c0h,0dch,0feh
	defb 003h,0ffh			; 3 x FFh
	defb 08dh			; copy 13
	defb 0f3h,0f0h,0f0h,0e0h,0e0h,0fch,007h,003h
	defb 001h,003h,01fh,03fh,07fh
	defb 003h,0feh			; 3 x FEh
	defb 095h			; copy 21
	defb 0ffh,01fh,003h,000h,000h,080h,0c0h,0f0h
	defb 078h,03ch,00fh,037h,0fbh,0fch,0f0h,0f0h
	defb 0e0h,0e3h,0ech,0f0h,040h
	defb 006h,000h			; 6 x 00h
	defb 087h			; copy 7
	defb 080h,0c0h,0e0h,060h,040h,040h,080h
	defb 003h,000h			; 3 x 00h
	defb 090h			; copy 16
	defb 080h,040h,0b0h,0c8h,0f4h,0fbh,0cch,007h
	defb 003h,00fh,00fh,01fh,01fh,01ch,0b0h,040h
	defb 006h,000h			; 6 x 00h
	defb 087h			; copy 7
	defb 080h,040h,0a0h,0e0h,0c0h,0c0h,080h
	defb 003h,000h			; 3 x 00h
	defb 085h			; copy 5
	defb 004h,005h,004h,002h,002h
	defb 004h,003h			; 4 x 03h
	defb 007h,000h			; 7 x 00h
	defb 002h,0a0h			; 2 x A0h
	defb 002h,0e0h			; 2 x E0h
	defb 081h			; copy 1
	defb 0c0h
	defb 004h,080h			; 4 x 80h
	defb 007h,000h			; 7 x 00h
	defb 003h,007h			; 3 x 07h
	defb 003h,003h			; 3 x 03h
	defb 002h,002h			; 2 x 02h
	defb 081h			; copy 1
	defb 003h
	defb 007h,000h			; 7 x 00h
	defb 003h,0e0h			; 3 x E0h
	defb 082h			; copy 2
	defb 0a0h,0c0h
	defb 004h,080h			; 4 x 80h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 001h,003h,007h,00fh,01fh,03fh,07fh,0f1h
	defb 080h
	defb 008h,000h			; 8 x 00h
	defb 088h			; copy 8
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,01eh,002h
	defb 007h,000h			; 7 x 00h
	defb 000h
; BBA0h. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_flames:
	defb 000h,080h,0ffh			; page 00h, VRAM FF80h
	defb 0a0h			; copy 32
	defb 004h,005h,007h,00fh,00fh,00dh,01dh,01ch
	defb 018h,03ch,038h,030h,030h,018h,01ch,00fh
	defb 000h,020h,000h,040h,0c0h,0c0h,0e0h,0e0h
	defb 0f0h,070h,0b0h,030h,030h,060h,0e0h,0c0h
	defb 005h,000h			; 5 x 00h
	defb 002h,002h			; 2 x 02h
	defb 088h			; copy 8
	defb 003h,007h,003h,007h,00fh,00fh,007h,003h
	defb 00ah,000h			; 10 x 00h
	defb 085h			; copy 5
	defb 080h,040h,0c0h,0c0h,080h
	defb 007h,000h			; 7 x 00h
	defb 002h,002h			; 2 x 02h
	defb 084h			; copy 4
	defb 003h,007h,007h,006h
	defb 003h,00ch			; 3 x 0Ch
	defb 082h			; copy 2
	defb 006h,003h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 040h,0c0h,0c0h,0e0h,060h,030h,030h,060h
	defb 0c0h
	defb 00ah,000h			; 10 x 00h
	defb 081h			; copy 1
	defb 001h
	defb 003h,003h			; 3 x 03h
	defb 081h			; copy 1
	defb 001h
	defb 00ch,000h			; 12 x 00h
	defb 085h			; copy 5
	defb 080h,0c0h,0c0h,080h,000h
	defb 000h
; BC04h. Four words: the stream headers gas_plume_load picks with wind_dir - 1.
gas_plume_streams:
	defw gas_plume_north,gas_plume_south,gas_plume_west,gas_plume_east
; BC0Ch. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
gas_plume_north:
	defb 000h,080h,0f8h			; page 00h, VRAM F880h
	defb 086h			; copy 6
	defb 004h,00ah,011h,020h,040h,0f1h
	defb 004h,011h			; 4 x 11h
	defb 081h			; copy 1
	defb 01fh
	defb 008h,000h			; 8 x 00h
	defb 083h			; copy 3
	defb 080h,040h,0e0h
	defb 00ah,000h			; 10 x 00h
	defb 000h
; BC23h. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
gas_plume_south:
	defb 000h,080h,0f8h			; page 00h, VRAM F880h
	defb 081h			; copy 1
	defb 01fh
	defb 004h,011h			; 4 x 11h
	defb 086h			; copy 6
	defb 0f1h,040h,020h,011h,00ah,004h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 0e0h,040h,080h
	defb 008h,000h			; 8 x 00h
	defb 000h
; BC3Ah. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
gas_plume_west:
	defb 000h,080h,0f8h			; page 00h, VRAM F880h
	defb 08bh			; copy 11
	defb 004h,00ch,014h,027h,040h,080h,040h,027h
	defb 014h,00ch,004h
	defb 008h,000h			; 8 x 00h
	defb 081h			; copy 1
	defb 0e0h
	defb 003h,020h			; 3 x 20h
	defb 081h			; copy 1
	defb 0e0h
	defb 008h,000h			; 8 x 00h
	defb 000h
; BC54h. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
gas_plume_east:
	defb 000h,080h,0f8h			; page 00h, VRAM F880h
	defb 084h			; copy 4
	defb 004h,006h,005h,0fch
	defb 003h,080h			; 3 x 80h
	defb 084h			; copy 4
	defb 0fch,005h,006h,004h
	defb 008h,000h			; 8 x 00h
	defb 085h			; copy 5
	defb 080h,040h,020h,040h,080h
	defb 008h,000h			; 8 x 00h
	defb 000h
; BC6Eh. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_boss_burst:
	defb 0a0h			; copy 32
	defb 002h,000h,083h,06dh,03fh,061h,0ceh,099h
	defb 093h,0a8h,0d0h,0d5h,07fh,034h,05fh,008h
	defb 001h,006h,03ch,0e6h,013h,0cbh,06ah,026h
	defb 094h,0dfh,0eah,0dah,012h,026h,0cch,070h
	defb 005h,000h			; 5 x 00h
	defb 089h			; copy 9
	defb 01eh,031h,066h,06ch,057h,02fh,02ah,000h
	defb 00bh
	defb 005h,000h			; 5 x 00h
	defb 08ch			; copy 12
	defb 018h,0ech,034h,094h,0d8h,068h,020h,014h
	defb 024h,0ech,0d8h,030h
	defb 005h,000h			; 5 x 00h
	defb 002h,004h			; 2 x 04h
	defb 08ah			; copy 10
	defb 006h,00ah,049h,033h,065h,054h,0c0h,096h
	defb 0a9h,0b0h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 004h,008h,008h,010h,030h,0f0h,0b0h,008h
	defb 06fh,096h,01ch,00ch,09ch
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 004h,006h,00ch,01ah,02bh,03fh,069h,056h
	defb 04fh
	defb 009h,000h			; 9 x 00h
	defb 0e7h			; copy 103
	defb 040h,0f0h,090h,068h,0e0h,0f0h,060h,0ebh
	defb 051h,0d8h,0edh,0b7h,070h,049h,0d2h,0a7h
	defb 0b4h,0e0h,0c9h,0a0h,095h,04eh,038h,0b5h
	defb 086h,039h,0e4h,052h,01bh,08ah,04eh,054h
	defb 01eh,09ah,031h,075h,0adh,0d2h,07ch,014h
	defb 0aeh,027h,012h,048h,00fh,036h,02dh,058h
	defb 04bh,01fh,036h,05fh,06ah,030h,000h,048h
	defb 078h,0c6h,01bh,0adh,0e4h,074h,0b0h,0a8h
	defb 0e0h,064h,0ceh,08ah,052h,02ch,000h,000h
	defb 004h,000h,004h,004h,00bh,01ch,02bh,040h
	defb 050h,0a0h,0a4h,080h,020h,059h,040h,000h
	defb 000h,002h,004h,000h,088h,078h,09ch,052h
	defb 004h,071h,00ch,024h,015h,001h,002h
	defb 006h,000h			; 6 x 00h
	defb 084h			; copy 4
	defb 001h,010h,020h,020h
	defb 003h,000h			; 3 x 00h
	defb 083h			; copy 3
	defb 018h,020h,030h
	defb 006h,000h			; 6 x 00h
	defb 0aah			; copy 42
	defb 080h,060h,000h,000h,008h,030h,008h,000h
	defb 0e0h,030h,022h,000h,040h,0c8h,090h,084h
	defb 008h,000h,024h,090h,04ch,001h,036h,000h
	defb 04eh,038h,004h,006h,009h,034h,008h,044h
	defb 000h,015h,001h,086h,002h,007h,01dh,001h
	defb 002h,038h
	defb 004h,000h			; 4 x 00h
	defb 09ch			; copy 28
	defb 02ch,068h,050h,010h,000h,000h,020h,034h
	defb 009h,067h,030h,000h,030h,010h,002h,009h
	defb 006h,003h,007h,002h,004h,000h,004h,000h
	defb 002h,0c8h,01ch,0c0h
	defb 000h
; BD99h. VRAM stream for unpack_vram[_hdr]: a control byte of 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_heli_debris:
	defb 006h,000h			; 6 x 00h
	defb 098h			; copy 24
	defb 00bh,00eh,00bh,018h,020h,034h,012h,00bh
	defb 00fh,006h,000h,000h,030h,016h,026h,0bah
	defb 0f1h,073h,032h,04ch,008h,010h,070h,080h
	defb 008h,000h			; 8 x 00h
	defb 0a8h			; copy 40
	defb 01bh,007h,00eh,017h,03fh,02fh,01fh,00fh
	defb 00fh,006h,000h,000h,010h,036h,066h,0feh
	defb 0ffh,0afh,0eeh,0fch,0f8h,0f0h,0f0h,080h
	defb 000h,000h,008h,008h,004h,006h,002h,00eh
	defb 013h,009h,006h,001h,000h,000h,001h,002h
	defb 007h,000h			; 7 x 00h
	defb 099h			; copy 25
	defb 080h,000h,000h,0c0h,0a0h,0d0h,0c0h,028h
	defb 024h,018h,000h,008h,008h,004h,002h,006h
	defb 00fh,01fh,00fh,007h,001h,000h,000h,001h
	defb 002h
	defb 007h,000h			; 7 x 00h
	defb 08ah			; copy 10
	defb 080h,000h,000h,0c0h,060h,0b0h,0f0h,038h
	defb 03ch,018h
	defb 008h,000h			; 8 x 00h
	defb 090h			; copy 16
	defb 004h,034h,038h,064h,042h,055h,02eh,038h
	defb 000h,010h,02ch,062h,046h,056h,02ch,010h
	defb 010h,000h			; 16 x 00h
	defb 090h			; copy 16
	defb 004h,034h,028h,05ch,07eh,07fh,03eh,038h
	defb 000h,010h,03ch,05eh,07eh,07eh,03ch,010h
	defb 00ah,000h			; 10 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,062h,011h,019h,007h,00bh,001h
	defb 005h,007h,002h,007h
	defb 005h,000h			; 5 x 00h
	defb 002h,004h			; 2 x 04h
	defb 002h,008h			; 2 x 08h
	defb 092h			; copy 18
	defb 0b0h,0d8h,088h,09ch,0d4h,064h,038h,0f0h
	defb 070h,000h,000h,080h,040h,022h,031h,009h
	defb 00fh,00fh
	defb 005h,007h			; 5 x 07h
	defb 081h			; copy 1
	defb 003h
	defb 004h,000h			; 4 x 00h
	defb 002h,004h			; 2 x 04h
	defb 002h,008h			; 2 x 08h
	defb 0a3h			; copy 35
	defb 0b0h,078h,0f8h,07ch,0bch,0fch,0f8h,0f0h
	defb 0f0h,000h,000h,010h,010h,020h,020h,060h
	defb 010h,030h,008h,008h,004h,004h,003h,002h
	defb 004h,000h,000h,040h,02dh,043h,026h,094h
	defb 078h,010h,008h
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 080h
	defb 003h,000h			; 3 x 00h
	defb 002h,010h			; 2 x 10h
	defb 003h,020h			; 3 x 20h
	defb 093h			; copy 19
	defb 070h,010h,038h,018h,01ch,00ch,00fh,006h
	defb 004h,000h,000h,040h,01bh,03fh,0feh,0fch
	defb 078h,010h,008h
	defb 004h,000h			; 4 x 00h
	defb 083h			; copy 3
	defb 080h,000h,000h
	defb 000h
; BEA9h. Bank tail: the ends of banks 2Bh, 2Dh, 2Fh and 35h over one another (game-notes "Bank tails").
tail_bea9:
	defb 002h,080h,002h,040h,002h,000h,000h,02ah,029h,046h,084h,05fh,004h,0dfh,05fh,04eh
	defb 064h,09fh,0e7h,0a9h,0f6h,046h,079h,0cfh,0e9h,08fh,09eh,044h,01eh,0deh,05eh,05eh
	defb 072h,0bfh,008h,068h,009h,07eh,01ch,02ah,049h,018h,008h,07fh,041h,014h,07fh,024h
	defb 018h,036h,020h,0feh,0ffh,0ffh,05dh,009h,000h,082h,028h,07fh,003h,0ffh,082h,03fh
	defb 01ah,009h,000h,082h,002h,0d0h,004h,0ffh,081h,04fh,008h,000h,083h,004h,03fh,07fh
	defb 003h,0ffh,082h,07fh,017h,008h,000h,082h,080h,05ch,005h,0ffh,081h,0e4h,005h,000h
	defb 000h,001h,004h,020h,0e0h,002h,004h,030h,0f0h,000h,000h,080h,0f8h,00dh,000h,002h
	defb 001h,00dh,000h,002h,080h,082h,0c0h,080h,00ch,000h,002h,001h,00ch,000h,081h,080h
	defb 003h,0c0h,002h,080h,000h,004h,034h,004h,02eh,002h,032h,0ffh,02ch,004h,026h,004h
	defb 030h,006h,02ah,008h,033h,004h,034h,004h,032h,004h,02ch,004h,034h,004h,026h,004h
	defb 030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh,029h,004h,02ah,004h,030h,006h
	defb 032h,008h,033h,004h,034h,004h,032h,004h,02ch,004h,034h,004h,026h,004h,030h,006h
	defb 030h,006h,02eh,002h,031h,006h,02ch,0ffh,030h,006h,037h,004h,035h,004h,02eh,002h
	defb 028h,008h,028h,004h,032h,004h,030h,006h,033h,004h,032h,004h,035h,004h,02ah,0ffh
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,028h,004h
	defb 02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h,034h,008h
	defb 035h,004h,037h,004h,033h,004h,033h,004h,032h,004h,034h,004h,036h,0ffh,02ch,004h
	defb 026h,004h,030h,006h,02ah,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h
	defb 031h,0ffh,030h,006h,02ah,004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h
	defb 028h,004h,026h,004h,02fh,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h
	defb 031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
