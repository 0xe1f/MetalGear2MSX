; Banks 26h and 27h at 8000h and A000h. page_pair_26 maps them. gfx20_map selects them for pager_index 01h and 02h.
; The tables at 6000h in bank 20h point here: tile lists, color sets, and tiles for those pagers.

; 8000h. Tile list: slot 0 of zanzibar_1f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_1f_slot_0:
	defb 063h,000h,001h			; 35 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_1f_001
	defb 048h,001h,024h			; 8 tiles, 2 bitplanes, cell 1/4
	defw tiles_zanzibar_1f_024
	defb 086h,002h,02ch			; 6 tiles, 3 bitplanes, cell 1/12
	defw tiles_zanzibar_1f_02c
	defb 001h,003h,05dh			; 1 tiles, 1 bitplane, cell 2/29
	defw tiles_zanzibar_1f_05d
	defb 041h,003h,05fh			; 1 tiles, 2 bitplanes, cell 2/31
	defw tiles_zanzibar_1f_05f
	defb 042h,003h,035h			; 2 tiles, 2 bitplanes, cell 1/21
	defw tiles_zanzibar_1f_035
	defb 041h,003h,05eh			; 1 tiles, 2 bitplanes, cell 2/30
	defw tiles_zanzibar_1f_05e
	defb 041h,004h,037h			; 1 tiles, 2 bitplanes, cell 1/23
	defw tiles_zanzibar_1f_037
	defb 087h,003h,038h			; 7 tiles, 3 bitplanes, cell 1/24
	defw tiles_zanzibar_1f_038
	defb 085h,002h,03fh			; 5 tiles, 3 bitplanes, cell 1/31
	defw tiles_zanzibar_1f_03f
	defb 042h,006h,044h			; 2 tiles, 2 bitplanes, cell 2/4
	defw tiles_zanzibar_1f_044
	defb 043h,001h,046h			; 3 tiles, 2 bitplanes, cell 2/6
	defw tiles_zanzibar_1f_046
	defb 094h,001h,049h			; 20 tiles, 3 bitplanes, cell 2/9
	defw tiles_zanzibar_1f_049
	defb 090h,001h,060h			; 16 tiles, 3 bitplanes, cell 3/0
	defw tiles_zanzibar_1f_060
	defb 089h,001h,072h			; 9 tiles, 3 bitplanes, cell 3/18
	defw tiles_zanzibar_1f_072
	defb 044h,007h,07ch			; 4 tiles, 2 bitplanes, cell 3/28
	defw tiles_zanzibar_1f_07c
	defb 083h,001h,032h			; 3 tiles, 3 bitplanes, cell 1/18
	defw tiles_zanzibar_1f_032
	defb 0ffh
; 8056h. Tile list: slot 1 of zanzibar_1f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_1f_slot_1:
	defb 04ch,001h,081h			; 12 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_1f_081
	defb 001h,002h,090h			; 1 tiles, 1 bitplane, cell 4/16
	defw tiles_zanzibar_1f_090
	defb 045h,005h,091h			; 5 tiles, 2 bitplanes, cell 4/17
	defw tiles_zanzibar_1f_091
	defb 041h,000h,096h			; 1 tiles, 2 bitplanes, cell 4/22
	defw tiles_zanzibar_1f_096
	defb 084h,001h,097h			; 4 tiles, 3 bitplanes, cell 4/23
	defw tiles_zanzibar_1f_097
	defb 090h,000h,0a0h			; 16 tiles, 3 bitplanes, cell 5/0
	defw tiles_zanzibar_1f_0a0
	defb 001h,008h,0c0h			; 1 tiles, 1 bitplane, cell 6/0
	defw tiles_zanzibar_1f_0c0
	defb 041h,008h,0c1h			; 1 tiles, 2 bitplanes, cell 6/1
	defw tiles_zanzibar_1f_0c1
	defb 084h,008h,0c2h			; 4 tiles, 3 bitplanes, cell 6/2
	defw tiles_zanzibar_1f_0c2
	defb 084h,009h,0c6h			; 4 tiles, 3 bitplanes, cell 6/6
	defw tiles_zanzibar_1f_0c6
	defb 083h,011h,0cah			; 3 tiles, 3 bitplanes, cell 6/10
	defw tiles_zanzibar_1f_0ca
	defb 042h,001h,0d0h			; 2 tiles, 2 bitplanes, cell 6/16
	defw tiles_zanzibar_1f_0d0
	defb 041h,00ah,0d2h			; 1 tiles, 2 bitplanes, cell 6/18
	defw tiles_zanzibar_1f_0d2
	defb 084h,004h,0d3h			; 4 tiles, 3 bitplanes, cell 6/19
	defw tiles_zanzibar_1f_0d3
	defb 084h,006h,0d7h			; 4 tiles, 3 bitplanes, cell 6/23
	defw tiles_zanzibar_1f_0d7
	defb 041h,00bh,0e0h			; 1 tiles, 2 bitplanes, cell 7/0
	defw tiles_zanzibar_1f_0e0
	defb 083h,01ah,0e1h			; 3 tiles, 3 bitplanes, cell 7/1
	defw tiles_zanzibar_1f_0e1
	defb 043h,00ch,0e4h			; 3 tiles, 2 bitplanes, cell 7/4
	defw tiles_zanzibar_1f_0e4
	defb 042h,00bh,0e7h			; 2 tiles, 2 bitplanes, cell 7/7
	defw tiles_zanzibar_1f_0e7
	defb 001h,001h,0f0h			; 1 tiles, 1 bitplane, cell 7/16
	defw tiles_zanzibar_1f_0f0
	defb 049h,00dh,0f1h			; 9 tiles, 2 bitplanes, cell 7/17
	defw tiles_zanzibar_1f_0f1
	defb 082h,00dh,0fah			; 2 tiles, 3 bitplanes, cell 7/26
	defw tiles_zanzibar_1f_0fa
	defb 043h,007h,0fch			; 3 tiles, 2 bitplanes, cell 7/28
	defw tiles_zanzibar_1f_0fc
	defb 081h,01ah,0e9h			; 1 tiles, 3 bitplanes, cell 7/9
	defw tiles_zanzibar_1f_0e9
	defb 083h,010h,0eah			; 3 tiles, 3 bitplanes, cell 7/10
	defw tiles_zanzibar_1f_0ea
	defb 0ffh
; 80D4h. Tile list: slot 2 of zanzibar_1f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_1f_slot_2:
	defb 050h,001h,001h			; 16 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_1f_101
	defb 042h,00eh,011h			; 2 tiles, 2 bitplanes, cell 0/17
	defw tiles_zanzibar_1f_111
	defb 09ah,00fh,013h			; 26 tiles, 3 bitplanes, cell 0/19
	defw tiles_zanzibar_1f_113
	defb 082h,00ch,02dh			; 2 tiles, 3 bitplanes, cell 1/13
	defw tiles_zanzibar_1f_12d
	defb 081h,00eh,02fh			; 1 tiles, 3 bitplanes, cell 1/15
	defw tiles_zanzibar_1f_12f
	defb 041h,001h,030h			; 1 tiles, 2 bitplanes, cell 1/16
	defw tiles_zanzibar_1f_130
	defb 084h,001h,034h			; 4 tiles, 3 bitplanes, cell 1/20
	defw tiles_zanzibar_1f_134
	defb 001h,000h,050h			; 1 tiles, 1 bitplane, cell 2/16
	defw tiles_zanzibar_1f_150
	defb 001h,00ah,051h			; 1 tiles, 1 bitplane, cell 2/17
	defw tiles_zanzibar_1f_151
	defb 04fh,001h,052h			; 15 tiles, 2 bitplanes, cell 2/18
	defw tiles_zanzibar_1f_152
	defb 087h,005h,061h			; 7 tiles, 3 bitplanes, cell 3/1
	defw tiles_zanzibar_1f_161
	defb 081h,009h,068h			; 1 tiles, 3 bitplanes, cell 3/8
	defw tiles_zanzibar_1f_168
	defb 085h,007h,069h			; 5 tiles, 3 bitplanes, cell 3/9
	defw tiles_zanzibar_1f_169
	defb 001h,008h,040h			; 1 tiles, 1 bitplane, cell 2/0
	defw tiles_zanzibar_1f_0c0
	defb 041h,008h,041h			; 1 tiles, 2 bitplanes, cell 2/1
	defw tiles_zanzibar_1f_0c1
	defb 084h,008h,042h			; 4 tiles, 3 bitplanes, cell 2/2
	defw tiles_zanzibar_1f_0c2
	defb 084h,009h,046h			; 4 tiles, 3 bitplanes, cell 2/6
	defw tiles_zanzibar_1f_0c6
	defb 083h,011h,04ah			; 3 tiles, 3 bitplanes, cell 2/10
	defw tiles_zanzibar_1f_0ca
	defb 042h,001h,04dh			; 2 tiles, 2 bitplanes, cell 2/13
	defw tiles_zanzibar_1f_0d0
	defb 041h,00ah,04fh			; 1 tiles, 2 bitplanes, cell 2/15
	defw tiles_zanzibar_1f_0d2
	defb 084h,004h,038h			; 4 tiles, 3 bitplanes, cell 1/24
	defw tiles_zanzibar_1f_0d3
	defb 084h,006h,03ch			; 4 tiles, 3 bitplanes, cell 1/28
	defw tiles_zanzibar_1f_0d7
	defb 001h,001h,070h			; 1 tiles, 1 bitplane, cell 3/16
	defw tiles_zanzibar_1f_0f0
	defb 049h,00dh,071h			; 9 tiles, 2 bitplanes, cell 3/17
	defw tiles_zanzibar_1f_0f1
	defb 082h,00dh,07ah			; 2 tiles, 3 bitplanes, cell 3/26
	defw tiles_zanzibar_1f_0fa
	defb 043h,007h,07ch			; 3 tiles, 2 bitplanes, cell 3/28
	defw tiles_zanzibar_1f_0fc
	defb 0ffh
; 8157h. Tile list: slot 3 of zanzibar_1f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_1f_slot_3:
	defb 042h,001h,0d0h			; 2 tiles, 2 bitplanes, cell 6/16
	defw tiles_zanzibar_1f_0d0
	defb 041h,00ah,0d2h			; 1 tiles, 2 bitplanes, cell 6/18
	defw tiles_zanzibar_1f_0d2
	defb 084h,004h,0d3h			; 4 tiles, 3 bitplanes, cell 6/19
	defw tiles_zanzibar_1f_0d3
	defb 084h,006h,0d7h			; 4 tiles, 3 bitplanes, cell 6/23
	defw tiles_zanzibar_1f_0d7
	defb 041h,00bh,0dfh			; 1 tiles, 2 bitplanes, cell 6/31
	defw tiles_zanzibar_1f_0e0
	defb 083h,01ah,0e0h			; 3 tiles, 3 bitplanes, cell 7/0
	defw tiles_zanzibar_1f_0e1
	defb 043h,00ch,0e3h			; 3 tiles, 2 bitplanes, cell 7/3
	defw tiles_zanzibar_1f_0e4
	defb 042h,00bh,0e6h			; 2 tiles, 2 bitplanes, cell 7/6
	defw tiles_zanzibar_1f_0e7
	defb 081h,01ah,0e8h			; 1 tiles, 3 bitplanes, cell 7/8
	defw tiles_zanzibar_1f_0e9
	defb 083h,010h,0e9h			; 3 tiles, 3 bitplanes, cell 7/9
	defw tiles_zanzibar_1f_0ea
	defb 001h,001h,0f0h			; 1 tiles, 1 bitplane, cell 7/16
	defw tiles_zanzibar_1f_0f0
	defb 049h,00dh,0f1h			; 9 tiles, 2 bitplanes, cell 7/17
	defw tiles_zanzibar_1f_0f1
	defb 082h,00dh,0fah			; 2 tiles, 3 bitplanes, cell 7/26
	defw tiles_zanzibar_1f_0fa
	defb 043h,007h,0fch			; 3 tiles, 2 bitplanes, cell 7/28
	defw tiles_zanzibar_1f_0fc
	defb 0ffh
; 819Eh. Tile list: slot 4 of zanzibar_1f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_1f_slot_4:
	defb 04fh,001h,031h			; 15 tiles, 2 bitplanes, cell 1/17
	defw tiles_zanzibar_1f_231
	defb 091h,005h,040h			; 17 tiles, 3 bitplanes, cell 2/0
	defw tiles_zanzibar_1f_240
	defb 081h,003h,051h			; 1 tiles, 3 bitplanes, cell 2/17
	defw tiles_zanzibar_1f_251
	defb 041h,001h,052h			; 1 tiles, 2 bitplanes, cell 2/18
	defw tiles_zanzibar_1f_252
	defb 050h,001h,001h			; 16 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_1f_101
	defb 042h,00eh,011h			; 2 tiles, 2 bitplanes, cell 0/17
	defw tiles_zanzibar_1f_111
	defb 09ah,00fh,013h			; 26 tiles, 3 bitplanes, cell 0/19
	defw tiles_zanzibar_1f_113
	defb 082h,00ch,02dh			; 2 tiles, 3 bitplanes, cell 1/13
	defw tiles_zanzibar_1f_12d
	defb 081h,00eh,02fh			; 1 tiles, 3 bitplanes, cell 1/15
	defw tiles_zanzibar_1f_12f
	defb 041h,001h,030h			; 1 tiles, 2 bitplanes, cell 1/16
	defw tiles_zanzibar_1f_130
	defb 042h,001h,054h			; 2 tiles, 2 bitplanes, cell 2/20
	defw tiles_zanzibar_1f_0d0
	defb 041h,00ah,056h			; 1 tiles, 2 bitplanes, cell 2/22
	defw tiles_zanzibar_1f_0d2
	defb 084h,004h,057h			; 4 tiles, 3 bitplanes, cell 2/23
	defw tiles_zanzibar_1f_0d3
	defb 084h,006h,05bh			; 4 tiles, 3 bitplanes, cell 2/27
	defw tiles_zanzibar_1f_0d7
	defb 041h,00bh,05fh			; 1 tiles, 2 bitplanes, cell 2/31
	defw tiles_zanzibar_1f_0e0
	defb 083h,01ah,060h			; 3 tiles, 3 bitplanes, cell 3/0
	defw tiles_zanzibar_1f_0e1
	defb 043h,00ch,063h			; 3 tiles, 2 bitplanes, cell 3/3
	defw tiles_zanzibar_1f_0e4
	defb 042h,00bh,066h			; 2 tiles, 2 bitplanes, cell 3/6
	defw tiles_zanzibar_1f_0e7
	defb 081h,01ah,068h			; 1 tiles, 3 bitplanes, cell 3/8
	defw tiles_zanzibar_1f_0e9
	defb 083h,010h,069h			; 3 tiles, 3 bitplanes, cell 3/9
	defw tiles_zanzibar_1f_0ea
	defb 001h,001h,070h			; 1 tiles, 1 bitplane, cell 3/16
	defw tiles_zanzibar_1f_0f0
	defb 049h,00dh,071h			; 9 tiles, 2 bitplanes, cell 3/17
	defw tiles_zanzibar_1f_0f1
	defb 082h,00dh,07ah			; 2 tiles, 3 bitplanes, cell 3/26
	defw tiles_zanzibar_1f_0fa
	defb 043h,007h,07ch			; 3 tiles, 2 bitplanes, cell 3/28
	defw tiles_zanzibar_1f_0fc
	defb 0ffh
; 8217h. Tile list: slot 5 of zanzibar_1f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_1f_slot_5:
	defb 044h,001h,081h			; 4 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_1f_281
	defb 002h,021h,092h			; 2 tiles, 1 bitplane, cell 4/18
	defw tiles_zanzibar_1f_292
	defb 013h,022h,094h			; 19 tiles, 1 bitplane, cell 4/20
	defw tiles_zanzibar_1f_294
	defb 001h,013h,0a7h			; 1 tiles, 1 bitplane, cell 5/7
	defw tiles_zanzibar_1f_2a7
	defb 005h,001h,0a8h			; 5 tiles, 1 bitplane, cell 5/8
	defw tiles_zanzibar_1f_2a8
	defb 003h,021h,0adh			; 3 tiles, 1 bitplane, cell 5/13
	defw tiles_zanzibar_1f_2ad
	defb 003h,005h,0b0h			; 3 tiles, 1 bitplane, cell 5/16
	defw tiles_zanzibar_1f_2b0
	defb 05dh,00dh,0b3h			; 29 tiles, 2 bitplanes, cell 5/19
	defw tiles_zanzibar_1f_2b3
	defb 048h,001h,0d0h			; 8 tiles, 2 bitplanes, cell 6/16
	defw tiles_zanzibar_1f_2d0
	defb 042h,025h,0d8h			; 2 tiles, 2 bitplanes, cell 6/24
	defw tiles_zanzibar_1f_2d8
	defb 041h,013h,0dah			; 1 tiles, 2 bitplanes, cell 6/26
	defw tiles_zanzibar_1f_2da
	defb 041h,024h,0dbh			; 1 tiles, 2 bitplanes, cell 6/27
	defw tiles_zanzibar_1f_2db
	defb 041h,021h,0dch			; 1 tiles, 2 bitplanes, cell 6/28
	defw tiles_zanzibar_1f_2dc
	defb 088h,022h,0ddh			; 8 tiles, 3 bitplanes, cell 6/29
	defw tiles_zanzibar_1f_2dd
	defb 042h,001h,0e5h			; 2 tiles, 2 bitplanes, cell 7/5
	defw tiles_zanzibar_1f_0d0
	defb 041h,00ah,0e7h			; 1 tiles, 2 bitplanes, cell 7/7
	defw tiles_zanzibar_1f_0d2
	defb 084h,004h,0e8h			; 4 tiles, 3 bitplanes, cell 7/8
	defw tiles_zanzibar_1f_0d3
	defb 084h,006h,0ech			; 4 tiles, 3 bitplanes, cell 7/12
	defw tiles_zanzibar_1f_0d7
	defb 001h,001h,0f0h			; 1 tiles, 1 bitplane, cell 7/16
	defw tiles_zanzibar_1f_0f0
	defb 049h,00dh,0f1h			; 9 tiles, 2 bitplanes, cell 7/17
	defw tiles_zanzibar_1f_0f1
	defb 082h,00dh,0fah			; 2 tiles, 3 bitplanes, cell 7/26
	defw tiles_zanzibar_1f_0fa
	defb 043h,007h,0fch			; 3 tiles, 2 bitplanes, cell 7/28
	defw tiles_zanzibar_1f_0fc
	defb 0ffh
; 8286h. Tile list: slot 6 of zanzibar_1f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_1f_slot_6:
	defb 04ch,001h,001h			; 12 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_1f_081
	defb 0ffh
; 828Ch. Tile list: record 3 of zanzibar_b1, zanzibar_rear. 5-byte records (flags and
; tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_b1_record_3:
	defb 041h,00dh,043h			; 1 tiles, 2 bitplanes, cell 2/3
	defw tiles_zanzibar_1f_0e0
	defb 083h,013h,044h			; 3 tiles, 3 bitplanes, cell 2/4
	defw tiles_zanzibar_1f_0e1
	defb 043h,00eh,047h			; 3 tiles, 2 bitplanes, cell 2/7
	defw tiles_zanzibar_1f_0e4
	defb 042h,00dh,04ah			; 2 tiles, 2 bitplanes, cell 2/10
	defw tiles_zanzibar_1f_0e7
	defb 081h,013h,04ch			; 1 tiles, 3 bitplanes, cell 2/12
	defw tiles_zanzibar_1f_0e9
	defb 083h,00fh,04dh			; 3 tiles, 3 bitplanes, cell 2/13
	defw tiles_zanzibar_1f_0ea
	defb 0ffh
; 82ABh. Tile list: record 1 of prison_b3. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_prison_b3_record_1:
	defb 063h,00ah,001h			; 35 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_1f_001
	defb 048h,000h,024h			; 8 tiles, 2 bitplanes, cell 1/4
	defw tiles_zanzibar_1f_024
	defb 001h,00ah,060h			; 1 tiles, 1 bitplane, cell 3/0
	defw tiles_zanzibar_1f_150
	defb 001h,00bh,061h			; 1 tiles, 1 bitplane, cell 3/1
	defw tiles_zanzibar_1f_151
	defb 04fh,000h,062h			; 15 tiles, 2 bitplanes, cell 3/2
	defw tiles_zanzibar_1f_152
	defb 087h,00bh,071h			; 7 tiles, 3 bitplanes, cell 3/17
	defw tiles_zanzibar_1f_161
	defb 081h,00ch,078h			; 1 tiles, 3 bitplanes, cell 3/24
	defw tiles_zanzibar_1f_168
	defb 085h,00dh,079h			; 5 tiles, 3 bitplanes, cell 3/25
	defw tiles_zanzibar_1f_169
; 82D3h. Tile list: record 3 of prison_b1. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_prison_b1_record_3:
	defb 04ch,000h,081h			; 12 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_1f_081
	defb 041h,00eh,0e0h			; 1 tiles, 2 bitplanes, cell 7/0
	defw tiles_zanzibar_1f_0e0
	defb 083h,02fh,0e1h			; 3 tiles, 3 bitplanes, cell 7/1
	defw tiles_zanzibar_1f_0e1
	defb 043h,00fh,0e4h			; 3 tiles, 2 bitplanes, cell 7/4
	defw tiles_zanzibar_1f_0e4
	defb 042h,00eh,0e7h			; 2 tiles, 2 bitplanes, cell 7/7
	defw tiles_zanzibar_1f_0e7
	defb 081h,02fh,0e9h			; 1 tiles, 3 bitplanes, cell 7/9
	defw tiles_zanzibar_1f_0e9
	defb 083h,010h,0eah			; 3 tiles, 3 bitplanes, cell 7/10
	defw tiles_zanzibar_1f_0ea
	defb 001h,000h,0f0h			; 1 tiles, 1 bitplane, cell 7/16
	defw tiles_zanzibar_1f_0f0
	defb 049h,011h,0f1h			; 9 tiles, 2 bitplanes, cell 7/17
	defw tiles_zanzibar_1f_0f1
	defb 082h,011h,0fah			; 2 tiles, 3 bitplanes, cell 7/26
	defw tiles_zanzibar_1f_0fa
	defb 043h,00dh,0fch			; 3 tiles, 2 bitplanes, cell 7/28
	defw tiles_zanzibar_1f_0fc
	defb 04fh,000h,0b1h			; 15 tiles, 2 bitplanes, cell 5/17
	defw tiles_zanzibar_1f_231
	defb 091h,00bh,0c0h			; 17 tiles, 3 bitplanes, cell 6/0
	defw tiles_zanzibar_1f_240
	defb 081h,012h,0d1h			; 1 tiles, 3 bitplanes, cell 6/17
	defw tiles_zanzibar_1f_251
	defb 041h,000h,0d2h			; 1 tiles, 2 bitplanes, cell 6/18
	defw tiles_zanzibar_1f_252
	defb 0ffh
; 831Fh. Tile list: record 1 of prison_b1. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_prison_b1_record_1:
	defb 049h,00ah,001h			; 9 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_1f_001
	defb 048h,000h,024h			; 8 tiles, 2 bitplanes, cell 1/4
	defw tiles_zanzibar_1f_024
	defb 0ffh
; 832Ah. 35 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_001:
	defb 000h,000h,000h,0ffh,0ffh,000h,0b9h,044h			; tile 00h
	defb 0bbh,000h,0efh,010h,0cfh,020h,09bh,044h
	defb 0bbh,000h,0feh,001h,0fch,002h,0b9h,044h			; tile 01h
	defb 0bbh,000h,0efh,010h,0cfh,020h,09bh,044h
	defb 001h,000h,001h,0fch,0fdh,000h,0b9h,044h			; tile 02h
	defb 0b9h,000h,0edh,010h,0cdh,020h,099h,044h
	defb 0b9h,000h,0fdh,000h,0fdh,000h,0b9h,044h			; tile 03h
	defb 0b9h,000h,0edh,010h,0cdh,020h,099h,044h
	defb 000h,000h,00bh,0efh,0e1h,002h,0a1h,05ah			; tile 04h
	defb 0b9h,002h,0f9h,002h,0e1h,002h,0a1h,04eh
	defb 0a7h,008h,0e7h,008h,0e1h,002h,0a1h,05ah			; tile 05h
	defb 0b9h,002h,0f9h,002h,0e1h,002h,0a1h,04eh
	defb 000h,000h,058h,0a7h,040h,000h,0a8h,044h			; tile 06h
	defb 0bah,000h,0eeh,010h,0c3h,020h,082h,044h
	defb 08bh,000h,0deh,001h,0fch,002h,099h,044h			; tile 07h
	defb 09bh,000h,0a5h,010h,083h,020h,083h,044h
	defb 0b9h,000h,0d2h,001h,0e4h,002h,0a9h,044h			; tile 08h
	defb 0a3h,000h,0e7h,010h,0c7h,020h,08bh,044h
	defb 0ffh,000h,0ffh,07fh,0c0h,07fh,0d2h,07fh			; tile 09h
	defb 0d2h,06dh,0c0h,07fh,0d0h,07fh,0d0h,06fh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,024h,0ffh			; tile 0Ah
	defb 024h,0dbh,000h,0ffh,004h,0ffh,004h,0fbh
	defb 0c0h,07fh,0d0h,07fh,0d0h,06fh,0c0h,07fh			; tile 0Bh
	defb 0d2h,07fh,0d2h,06dh,0c0h,07fh,0c0h,07fh
	defb 000h,0ffh,004h,0ffh,004h,0fbh,000h,0ffh			; tile 0Ch
	defb 024h,0ffh,024h,0dbh,000h,0ffh,000h,0ffh
	defb 000h,000h,03fh,040h,03fh,040h,02dh,052h			; tile 0Dh
	defb 02dh,040h,03fh,040h,02fh,050h,02fh,040h
	defb 000h,000h,0ffh,000h,0ffh,000h,0dbh,024h			; tile 0Eh
	defb 0dbh,000h,0ffh,000h,0fbh,004h,0fbh,000h
	defb 03fh,040h,02fh,050h,02fh,040h,03fh,040h			; tile 0Fh
	defb 02dh,052h,02dh,040h,03fh,040h,03fh,040h
	defb 0ffh,000h,0fbh,004h,0fbh,000h,0ffh,000h			; tile 10h
	defb 0dbh,024h,0dbh,000h,0ffh,000h,0ffh,000h
	defb 000h,000h,0ffh,040h,0dfh,060h,0cdh,072h			; tile 11h
	defb 0ddh,060h,0c7h,078h,0d3h,07ch,0d1h,06eh
	defb 000h,000h,07fh,080h,03fh,0c0h,03bh,0e4h			; tile 12h
	defb 02bh,0d0h,007h,0f8h,007h,0fch,005h,0fah
	defb 000h,07fh,010h,07fh,010h,06fh,020h,05fh			; tile 13h
	defb 032h,05fh,02ah,045h,03ch,043h,03eh,041h
	defb 0ffh,000h,0ffh,07fh,0c0h,03fh,0e4h,03fh			; tile 14h
	defb 0d0h,00bh,0f8h,007h,0fch,007h,0fah,001h
	defb 000h,03fh,000h,01fh,080h,00fh,0c0h,040h			; tile 15h
	defb 0d2h,060h,0c2h,065h,0c0h,067h,0c0h,067h
	defb 000h,0ffh,004h,0ffh,004h,0fbh,000h,000h			; tile 16h
	defb 024h,000h,024h,0dbh,000h,0ffh,000h,0ffh
	defb 0c0h,07fh,0d0h,07fh,0d0h,06fh,040h,000h			; tile 17h
	defb 052h,000h,0d2h,06dh,0c0h,07fh,0c0h,07fh
	defb 0ffh,000h,0ffh,07fh,0c0h,07fh,052h,007h			; tile 18h
	defb 042h,005h,0c0h,067h,0d0h,067h,0c0h,067h
	defb 0c0h,067h,0d0h,067h,0c0h,067h,0c0h,067h			; tile 19h
	defb 0d2h,067h,0c2h,065h,0c0h,067h,0c0h,067h
	defb 0f7h,000h,0e3h,067h,0c0h,067h,0d2h,067h			; tile 1Ah
	defb 0c2h,065h,0c0h,067h,0d0h,067h,0c0h,067h
	defb 0f7h,000h,0e7h,067h,0c0h,067h,0d2h,067h			; tile 1Bh
	defb 0c2h,065h,0c0h,067h,0d0h,067h,0c0h,067h
	defb 0c0h,067h,0d0h,067h,0d0h,067h,000h,007h			; tile 1Ch
	defb 052h,007h,0d2h,06dh,0c0h,07fh,0c0h,07fh
	defb 0c0h,07ch,0d0h,07ch,0d0h,06ch,0c0h,07ch			; tile 1Dh
	defb 0d2h,07ch,0d2h,06dh,0c0h,07fh,0c0h,07fh
	defb 000h,0ffh,004h,0ffh,004h,0fbh,000h,000h			; tile 1Eh
	defb 0a4h,000h,024h,0dbh,000h,0ffh,000h,0ffh
	defb 080h,00fh,080h,047h,080h,063h,000h,000h			; tile 1Fh
	defb 012h,000h,0d2h,06dh,0c0h,07fh,0c0h,07fh
	defb 033h,040h,029h,050h,02ch,040h,03eh,040h			; tile 20h
	defb 02dh,052h,02dh,040h,03fh,040h,03fh,040h
	defb 000h,000h,027h,040h,027h,040h,035h,042h			; tile 21h
	defb 025h,040h,027h,040h,037h,040h,027h,040h
	defb 000h,000h,0e7h,000h,0e7h,040h,0d5h,062h			; tile 22h
	defb 0c7h,060h,0c3h,064h,0d1h,066h,0c0h,067h
; 855Ah. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_024:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,002h,0b9h			; tile 00h
	defb 044h,0bbh,000h,0efh,010h,0cfh,020h,09bh
	defb 0ffh,000h,000h,0ffh,000h,0ffh,002h,0b9h			; tile 01h
	defb 044h,0bbh,000h,0efh,010h,0cfh,020h,09bh
	defb 002h,0fdh,002h,0fdh,002h,0fdh,002h,0b9h			; tile 02h
	defb 046h,0b9h,002h,0edh,012h,0cdh,022h,099h
	defb 010h,0edh,010h,0e5h,01ch,0e1h,004h,0b1h			; tile 03h
	defb 044h,0b9h,004h,0f9h,01ch,0e1h,010h,0a5h
	defb 000h,0ffh,000h,07fh,000h,03fh,042h,059h			; tile 04h
	defb 004h,04bh,010h,017h,020h,033h,044h,065h
	defb 002h,0fdh,002h,0fdh,002h,07dh,042h,079h			; tile 05h
	defb 006h,059h,012h,01dh,022h,035h,046h,065h
	defb 000h,084h,001h,0c1h,002h,0e3h,004h,0b6h			; tile 06h
	defb 040h,0b8h,000h,0ech,010h,0ceh,020h,09bh
	defb 008h,0d8h,008h,0d8h,002h,0feh,00ah,0beh			; tile 07h
	defb 042h,0beh,002h,0feh,01eh,0e2h,010h,0a1h
; 85DAh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_02c:
	defb 0c3h,03ch,0c3h,0ffh,0f1h,071h,0ffh,0e3h			; tile 00h
	defb 063h,09ch,080h,080h,080h,000h,0ffh,080h
	defb 000h,0ffh,07fh,080h,0ffh,0ffh,0f1h,071h
	defb 0c3h,03ch,0c3h,0ffh,0c7h,0c7h,0ffh,08eh			; tile 01h
	defb 08eh,071h,000h,000h,000h,000h,0ffh,000h
	defb 000h,0ffh,0feh,000h,0ffh,0ffh,0c7h,0c7h
	defb 0ffh,0e3h,063h,09ch,080h,080h,080h,000h			; tile 02h
	defb 0ffh,080h,000h,0ffh,07fh,080h,0ffh,0ffh
	defb 0f1h,071h,0ffh,0e3h,063h,09ch,080h,080h
	defb 0ffh,08eh,08eh,071h,000h,000h,000h,000h			; tile 03h
	defb 0ffh,000h,000h,0ffh,0feh,000h,0ffh,0ffh
	defb 0c7h,0c7h,0ffh,08eh,08eh,071h,000h,000h
	defb 080h,000h,0ffh,07fh,080h,0ffh,07fh,080h			; tile 04h
	defb 0ffh,0ffh,0f1h,071h,0ffh,0e3h,063h,09ch
	defb 080h,080h,010h,0cfh,020h,020h,09bh,044h
	defb 000h,000h,0ffh,0feh,000h,0ffh,0feh,000h			; tile 05h
	defb 0ffh,0ffh,0c7h,0c7h,0ffh,08eh,08eh,071h
	defb 000h,000h,010h,0cfh,020h,020h,09bh,044h
; 866Ah. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_032:
	defb 07fh,03fh,040h,07fh,02fh,050h,06fh,02fh			; tile 00h
	defb 040h,07fh,03fh,040h,07fh,02dh,052h,0c3h
	defb 000h,03ch,0e1h,000h,01eh,0f0h,000h,00fh
	defb 0ffh,0ffh,000h,0ffh,0fbh,004h,0fbh,0fbh			; tile 01h
	defb 000h,0ffh,0ffh,000h,0ffh,0fbh,004h,0c3h
	defb 000h,03ch,0e1h,000h,01eh,0f0h,000h,00fh
	defb 077h,02fh,040h,067h,03fh,040h,067h,03fh			; tile 02h
	defb 040h,067h,03fh,040h,067h,03fh,040h,0c3h
	defb 000h,024h,0e1h,000h,006h,0f0h,000h,007h
; 86B2h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_035:
	defb 07fh,043h,07fh,007h,03fh,00fh,0bfh,01eh			; tile 00h
	defb 0dfh,01ch,0dfh,018h,08fh,000h,00fh,001h
	defb 017h,003h,037h,007h,07bh,003h,0f3h,002h			; tile 01h
	defb 0e1h,000h,0c1h,000h,086h,000h,00eh,000h
; 86D2h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_037:
	defb 0c3h,0ffh,03ch,000h,078h,000h,0f0h,000h			; tile 00h
	defb 0e1h,000h,0c3h,000h,087h,000h,00fh,000h
; 86E2h. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_038:
	defb 000h,0fch,003h,03ch,080h,000h,078h,080h			; tile 00h
	defb 000h,070h,080h,000h,061h,080h,000h,063h
	defb 0a0h,000h,077h,0f0h,000h,07fh,0f0h,000h
	defb 01eh,001h,00fh,03eh,001h,00fh,07eh,001h			; tile 01h
	defb 007h,0feh,000h,003h,0feh,000h,021h,0feh
	defb 000h,031h,0feh,000h,079h,0feh,001h,03dh
	defb 0feh,001h,01fh,0feh,001h,00fh,07eh,001h			; tile 02h
	defb 007h,07eh,000h,043h,07eh,000h,061h,07eh
	defb 000h,071h,0feh,000h,079h,0feh,001h,03dh
	defb 000h,03ch,0c3h,03ch,001h,001h,07ah,001h			; tile 03h
	defb 001h,0f2h,001h,001h,0e6h,000h,001h,0c6h
	defb 000h,001h,08eh,000h,001h,00eh,001h,005h
	defb 000h,001h,0ffh,0feh,0feh,0ffh,0ffh,000h			; tile 04h
	defb 000h,00fh,080h,000h,01eh,080h,000h,000h
	defb 0ffh,000h,00fh,0ffh,00fh,067h,0ffh,067h
	defb 000h,0fdh,006h,038h,01dh,01eh,018h,01dh			; tile 05h
	defb 01eh,018h,01dh,01eh,098h,01dh,01eh,0d8h
	defb 01dh,01eh,0f8h,01dh,01eh,0f8h,01dh,01eh
	defb 080h,0dfh,0e0h,08ch,0d8h,0e8h,08eh,0d8h			; tile 06h
	defb 0e8h,08fh,0d8h,0e8h,08fh,0d8h,0e8h,08bh
	defb 0d8h,0e8h,089h,0d8h,0e8h,088h,0d8h,0e8h
; 878Ah. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_03f:
	defb 080h,055h,02ah,0aah,055h,02ah,040h,095h			; tile 00h
	defb 02ah,040h,095h,02ah,060h,095h,00ah,020h
	defb 095h,00ah,010h,005h,00ah,010h,005h,00ah
	defb 038h,005h,002h,078h,005h,002h,074h,081h			; tile 01h
	defb 002h,064h,081h,002h,042h,081h,000h,006h
	defb 081h,000h,00fh,000h,000h,01fh,000h,000h
	defb 0ffh,011h,001h,0ffh,013h,003h,0ffh,0a7h			; tile 02h
	defb 007h,0ffh,0efh,00fh,0ffh,0deh,01eh,0ffh
	defb 0fch,03ch,0ffh,0f8h,078h,0ffh,0f0h,0f0h
	defb 0feh,01fh,001h,0ffh,00fh,000h,0ffh,086h			; tile 03h
	defb 000h,0ffh,0c3h,001h,0ffh,0e6h,002h,0ffh
	defb 0f4h,000h,0ffh,078h,000h,0ffh,038h,000h
	defb 000h,0ffh,000h,07fh,080h,03fh,060h,080h			; tile 04h
	defb 01fh,074h,082h,00dh,060h,080h,007h,040h
	defb 080h,003h,006h,080h,001h,00fh,080h,000h
; 8802h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_044:
	defb 007h,0a7h,005h,0a3h,005h,0a3h,005h,0a3h			; tile 00h
	defb 005h,0a3h,055h,053h,005h,0f3h,0f5h,0f3h
	defb 070h,07ah,050h,03ah,050h,03ah,050h,03ah			; tile 01h
	defb 050h,03ah,055h,035h,050h,03fh,0dfh,0bfh
; 8822h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_046:
	defb 000h,055h,0aah,0ffh,000h,055h,000h,055h			; tile 00h
	defb 000h,055h,000h,0aah,000h,000h,000h,055h
	defb 000h,055h,0aah,0ffh,000h,055h,000h,055h			; tile 01h
	defb 000h,055h,000h,055h,000h,055h,000h,055h
	defb 000h,055h,000h,055h,000h,055h,000h,055h			; tile 02h
	defb 000h,055h,055h,0aah,000h,000h,0ffh,000h
; 8852h. 20 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_049:
	defb 0cbh,06fh,083h,0c8h,06ch,080h,0cbh,06ch			; tile 00h
	defb 080h,0cah,06fh,080h,0cah,06fh,080h,0cah
	defb 06fh,080h,0cah,06fh,080h,0cah,06fh,080h
	defb 0cah,06fh,080h,0cah,06fh,080h,0cah,06fh			; tile 01h
	defb 080h,0cah,06fh,080h,0cah,06fh,080h,0cah
	defb 06fh,080h,0cah,06fh,080h,0cah,06fh,080h
	defb 059h,0aeh,053h,059h,0aeh,053h,059h,0aeh			; tile 02h
	defb 053h,059h,0aeh,053h,059h,0aeh,053h,059h
	defb 0aeh,053h,059h,0aeh,053h,059h,0aeh,053h
	defb 0ffh,000h,0ffh,080h,000h,080h,0ffh,000h			; tile 03h
	defb 080h,0ffh,07fh,080h,0ffh,040h,0bfh,0c0h
	defb 040h,080h,0c0h,07fh,080h,0ffh,040h,080h
	defb 0e0h,055h,080h,0eah,05fh,080h,0e0h,055h			; tile 04h
	defb 080h,0e0h,055h,080h,0e0h,055h,080h,0e0h
	defb 04ah,080h,0e0h,040h,080h,0e0h,055h,080h
	defb 0c0h,07fh,080h,0c0h,070h,080h,0ceh,061h			; tile 05h
	defb 08eh,0ceh,067h,088h,0c8h,069h,080h,0cfh
	defb 068h,080h,0c8h,06dh,080h,0cah,06fh,080h
	defb 0c8h,06dh,080h,0c8h,06dh,080h,0c8h,06dh			; tile 06h
	defb 080h,0c8h,06dh,080h,0c8h,06dh,080h,0cdh
	defb 06ah,080h,0c8h,06ch,080h,0cfh,06ah,080h
	defb 0ffh,000h,0ffh,001h,000h,001h,0ffh,000h			; tile 07h
	defb 001h,0ffh,0feh,001h,0ffh,000h,0ffh,003h
	defb 000h,003h,003h,0fch,003h,0fdh,002h,003h
	defb 001h,056h,003h,0adh,0fah,003h,005h,052h			; tile 08h
	defb 003h,005h,052h,003h,005h,052h,003h,005h
	defb 0aah,003h,005h,002h,003h,005h,052h,003h
	defb 001h,0feh,003h,001h,006h,003h,079h,096h			; tile 09h
	defb 063h,079h,0eeh,013h,019h,08eh,013h,0f9h
	defb 00eh,013h,019h,06eh,013h,099h,0eeh,013h
	defb 019h,06eh,013h,019h,06eh,013h,019h,06eh			; tile 0Ah
	defb 013h,019h,06eh,013h,019h,06eh,013h,059h
	defb 02eh,013h,019h,02eh,013h,0d9h,02eh,053h
	defb 0edh,048h,080h,0edh,048h,080h,0edh,048h			; tile 0Bh
	defb 080h,0edh,048h,080h,0edh,048h,080h,0edh
	defb 048h,080h,0edh,048h,080h,0edh,048h,080h
	defb 059h,0eeh,013h,059h,0eeh,013h,059h,0eeh			; tile 0Ch
	defb 013h,059h,0eeh,013h,059h,0eeh,013h,059h
	defb 0eeh,013h,059h,0eeh,013h,059h,0eeh,013h
	defb 0ffh,000h,0ffh,000h,000h,000h,0ffh,000h			; tile 0Dh
	defb 000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 0ffh,000h,0ffh,000h,000h,000h,0ffh,010h			; tile 0Eh
	defb 000h,0d7h,0efh,010h,0d7h,038h,0c7h,010h
	defb 038h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,0c7h,000h,03ah,08dh,032h,03ah,087h			; tile 0Fh
	defb 038h,03ah,0bfh,000h,000h,0c5h,000h,0ffh
	defb 000h,000h,000h,055h,000h,0aah,0ffh,000h
	defb 000h,0ffh,000h,04ch,0a5h,048h,05ch,0e5h			; tile 10h
	defb 018h,05ch,0fdh,000h,000h,0a3h,000h,0ffh
	defb 000h,000h,000h,055h,000h,0aah,0ffh,000h
	defb 000h,0ffh,000h,004h,00ah,004h,0f5h,00eh			; tile 11h
	defb 0f1h,0f5h,0ffh,000h,000h,00ah,000h,0fdh
	defb 002h,000h,000h,055h,000h,0aah,0ffh,000h
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,000h			; tile 12h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh
	defb 000h,000h,000h,055h,000h,0aah,0ffh,000h
	defb 000h,080h,000h,09fh,040h,09fh,08fh,02fh			; tile 13h
	defb 080h,0c7h,073h,084h,0c3h,06bh,080h,0c1h
	defb 065h,080h,0c8h,06eh,080h,0c8h,06dh,080h
; 8A32h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_05d:
	defb 01eh,03ch,078h,0f0h,0e1h,0c3h,087h,00fh			; tile 00h
; 8A3Ah. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_05e:
	defb 07fh,0e1h,07fh,0c3h,07fh,087h,07fh,08fh			; tile 00h
	defb 07fh,09eh,07fh,0bch,07fh,0f8h,07fh,0f0h
; 8A4Ah. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_05f:
	defb 07eh,0e0h,07ch,0c0h,07ch,084h,07ch,08ch			; tile 00h
	defb 07fh,09eh,07fh,0bch,07fh,0f8h,07fh,0f0h
; 8A5Ah. 16 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_060:
	defb 078h,0ffh,0ffh,03bh,007h,0c7h,01bh,006h			; tile 00h
	defb 0e6h,00bh,006h,0f6h,083h,006h,07eh,0c3h
	defb 006h,026h,0fbh,01eh,006h,0fbh,01eh,006h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh			; tile 01h
	defb 000h,00fh,000h,0f0h,01eh,000h,0e1h,000h
	defb 000h,000h,07fh,02fh,050h,06fh,02fh,040h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh			; tile 02h
	defb 000h,00fh,000h,0f0h,01eh,000h,0e1h,000h
	defb 000h,000h,0ffh,0fbh,004h,0fbh,0fbh,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0bfh			; tile 03h
	defb 080h,0efh,040h,0d0h,0feh,040h,0c1h,0e0h
	defb 040h,0c0h,0ffh,05fh,0c0h,0dfh,03fh,000h
	defb 038h,0efh,0efh,0bch,0e0h,0e3h,0beh,060h			; tile 04h
	defb 061h,03fh,060h,0e0h,03fh,060h,0e0h,03bh
	defb 068h,064h,039h,068h,066h,028h,078h,067h
	defb 07ah,01fh,086h,03ah,01fh,0c6h,01ah,01fh			; tile 05h
	defb 0e6h,01ah,01fh,0e6h,09ah,01fh,066h,0dah
	defb 01fh,026h,0fah,01fh,006h,0fah,01fh,006h
	defb 028h,078h,067h,02ch,078h,063h,02eh,078h			; tile 06h
	defb 061h,027h,0f8h,060h,027h,0f8h,060h,02bh
	defb 078h,064h,029h,078h,066h,028h,078h,067h
	defb 028h,078h,067h,02ch,078h,063h,02eh,078h			; tile 07h
	defb 061h,02fh,078h,060h,02fh,078h,060h,02bh
	defb 078h,064h,029h,078h,066h,028h,078h,067h
	defb 078h,01fh,087h,03fh,01fh,0c7h,01ah,01fh			; tile 08h
	defb 0e2h,01fh,01ch,0e2h,09fh,01ch,062h,0c3h
	defb 000h,03eh,0e3h,000h,01eh,0f3h,000h,00ch
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 09h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,000h,0c3h
	defb 000h,03ch,0e1h,000h,01eh,0f0h,000h,00fh
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 0Ah
	defb 000h,07fh,03fh,040h,07fh,03fh,040h,0c3h
	defb 000h,03ch,0e1h,000h,01eh,0f0h,000h,00fh
	defb 02ch,0f8h,0e3h,0eeh,0f8h,0e1h,0cfh,0b8h			; tile 0Bh
	defb 080h,0dfh,078h,0c0h,0dbh,078h,0c4h,0e1h
	defb 040h,0deh,0f0h,040h,0cfh,0f8h,000h,007h
	defb 000h,0ffh,0feh,0feh,0ffh,0feh,006h,0fbh			; tile 0Ch
	defb 006h,0feh,0fbh,006h,0feh,0fbh,006h,0c7h
	defb 002h,03eh,0e7h,002h,01eh,0f7h,000h,008h
	defb 000h,0ffh,0ffh,0ffh,07fh,0ffh,0c0h,07fh			; tile 0Dh
	defb 0c0h,0dfh,07fh,0c0h,0dfh,07fh,0c0h,0e3h
	defb 040h,0dch,0e1h,040h,0deh,0f0h,000h,00fh
	defb 000h,07fh,07fh,03fh,07fh,07fh,020h,07fh			; tile 0Eh
	defb 060h,02fh,07fh,060h,02fh,07fh,060h,02bh
	defb 078h,064h,029h,078h,066h,028h,078h,067h
	defb 002h,0ffh,0feh,0fah,0ffh,0feh,002h,0ffh			; tile 0Fh
	defb 006h,0fah,0ffh,006h,0fah,0ffh,006h,0fah
	defb 01fh,006h,0fah,01fh,006h,0fah,01fh,006h
; 8BDAh. 9 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_072:
	defb 088h,0f8h,067h,0ech,0f8h,063h,0eeh,0b8h			; tile 00h
	defb 061h,0efh,0b8h,060h,0efh,0b8h,060h,0ebh
	defb 030h,064h,0e9h,030h,066h,0f8h,000h,007h
	defb 002h,0ffh,0feh,0feh,0ffh,0feh,000h,0ffh			; tile 01h
	defb 000h,01fh,01bh,0e4h,01bh,01bh,0e0h,01fh
	defb 01fh,000h,0ffh,0fbh,004h,0fbh,0fbh,000h
	defb 062h,007h,086h,03ah,007h,0deh,01ah,01fh			; tile 02h
	defb 0e6h,002h,01fh,006h,082h,01fh,006h,0dah
	defb 01fh,026h,0fah,01fh,006h,0fah,01fh,006h
	defb 010h,041h,00fh,010h,041h,00fh,038h,041h			; tile 03h
	defb 007h,03dh,041h,003h,05fh,001h,021h,0cfh
	defb 001h,031h,087h,001h,079h,0c2h,001h,03dh
	defb 079h,01eh,086h,03eh,01bh,0c6h,01eh,01bh			; tile 04h
	defb 0e6h,01eh,01bh,0e6h,09eh,01bh,066h,0c6h
	defb 003h,03eh,0e6h,003h,01eh,0f6h,000h,009h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 05h
	defb 000h,067h,03fh,040h,067h,03fh,040h,0c3h
	defb 000h,024h,0e1h,000h,006h,0f0h,000h,007h
	defb 000h,0ffh,001h,0fch,0ffh,003h,001h,005h			; tile 06h
	defb 007h,04dh,0c9h,00bh,01fh,051h,011h,00fh
	defb 021h,031h,007h,041h,079h,0c2h,081h,0bdh
	defb 000h,07fh,07fh,07fh,07fh,07fh,000h,07fh			; tile 07h
	defb 000h,07fh,028h,050h,06eh,028h,040h,078h
	defb 038h,040h,07ch,02fh,050h,06ch,02fh,040h
	defb 001h,055h,001h,0a9h,0fdh,001h,003h,055h			; tile 08h
	defb 001h,003h,055h,001h,007h,051h,001h,007h
	defb 051h,001h,00fh,051h,001h,00bh,051h,005h
; 8CB2h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_07c:
	defb 0aah,0d5h,0aah,0d5h,09dh,0e2h,0ffh,080h			; tile 00h
	defb 0f8h,087h,0fch,083h,0feh,081h,0ffh,080h
	defb 0dbh,025h,0dbh,025h,0bbh,045h,0ffh,001h			; tile 01h
	defb 01fh,0e1h,03fh,0c1h,07fh,081h,0ffh,001h
	defb 0ffh,0ffh,0ffh,080h,080h,080h,0ffh,080h			; tile 02h
	defb 0ffh,0ffh,0ffh,080h,09ah,0e5h,0aah,0d5h
	defb 0ffh,0ffh,0ffh,001h,001h,001h,0ffh,001h			; tile 03h
	defb 0ffh,0ffh,0ffh,001h,0d1h,02fh,0bbh,045h
; 8CF2h. 12 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_081:
	defb 0ffh,000h,0e0h,060h,0d9h,062h,0d8h,061h			; tile 00h
	defb 0d9h,062h,0c9h,05ah,0d9h,062h,0d8h,061h
	defb 0ffh,000h,000h,000h,099h,022h,098h,0a1h			; tile 01h
	defb 099h,022h,089h,01ah,099h,022h,098h,0a1h
	defb 0ffh,000h,001h,000h,099h,020h,099h,0a0h			; tile 02h
	defb 099h,020h,089h,018h,099h,020h,099h,0a0h
	defb 0d9h,062h,0c9h,05ah,0d9h,062h,0d8h,061h			; tile 03h
	defb 0d9h,062h,0c9h,05ah,0d9h,062h,0c0h,040h
	defb 099h,022h,089h,01ah,099h,022h,098h,0a1h			; tile 04h
	defb 099h,022h,089h,01ah,099h,022h,000h,000h
	defb 099h,020h,089h,018h,099h,020h,099h,0a0h			; tile 05h
	defb 099h,020h,089h,018h,099h,020h,001h,000h
	defb 0ffh,000h,080h,01fh,0bbh,004h,0b9h,006h			; tile 06h
	defb 0bbh,004h,093h,024h,0bbh,004h,0b9h,006h
	defb 0ffh,000h,000h,0ffh,0bbh,044h,039h,046h			; tile 07h
	defb 0bbh,044h,093h,064h,0bbh,044h,039h,046h
	defb 0ffh,000h,001h,0feh,0b9h,046h,039h,046h			; tile 08h
	defb 0b9h,046h,091h,066h,0b9h,046h,039h,046h
	defb 0bbh,004h,093h,024h,0bbh,004h,0b9h,006h			; tile 09h
	defb 0bbh,004h,093h,024h,0bbh,004h,080h,03fh
	defb 0bbh,044h,093h,064h,0bbh,044h,039h,046h			; tile 0Ah
	defb 0bbh,044h,093h,064h,0bbh,044h,000h,0ffh
	defb 0b9h,046h,091h,066h,0b9h,046h,039h,046h			; tile 0Bh
	defb 0b9h,046h,091h,066h,0b9h,046h,001h,0feh
; 8DB2h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_090:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
; 8DBAh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_091:
	defb 0c2h,098h,0c5h,09ah,0c2h,098h,0c2h,098h			; tile 00h
	defb 0cah,090h,0cah,090h,0cah,090h,0cah,090h
	defb 0ach,006h,054h,0aeh,0ach,006h,0ach,006h			; tile 01h
	defb 0a4h,00eh,0a4h,00eh,0a4h,00eh,0a4h,00eh
	defb 004h,016h,0c4h,096h,0c4h,096h,0c4h,096h			; tile 02h
	defb 0c4h,096h,0c4h,096h,0c4h,096h,0c4h,096h
	defb 0aah,000h,055h,0aah,0aah,000h,0aah,000h			; tile 03h
	defb 0aah,000h,0aah,000h,0aah,000h,0aah,000h
	defb 0c4h,096h,0c4h,096h,0c4h,096h,0c4h,096h			; tile 04h
	defb 0c4h,096h,0c4h,096h,0c4h,096h,0c4h,096h
; 8E0Ah. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_096:
	defb 055h,0aah,066h,0aah,044h,088h,055h,0aah			; tile 00h
	defb 055h,0aah,055h,0aah,000h,0aah,000h,000h
; 8E1Ah. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_097:
	defb 07fh,000h,000h,040h,000h,000h,05fh,000h			; tile 00h
	defb 000h,05fh,000h,000h,05fh,001h,001h,05fh
	defb 002h,002h,05fh,004h,004h,05fh,008h,008h
	defb 0ffh,000h,001h,007h,004h,001h,0ffh,004h			; tile 01h
	defb 001h,0ffh,084h,081h,0ffh,014h,011h,0ffh
	defb 034h,031h,0ffh,074h,071h,0ffh,0e4h,0e1h
	defb 05fh,001h,001h,05fh,003h,003h,05fh,007h			; tile 02h
	defb 007h,05fh,00eh,00eh,05fh,00ch,00ch,040h
	defb 01fh,000h,05fh,01fh,000h,07fh,080h,000h
	defb 0ffh,0c4h,0c1h,0ffh,084h,081h,0ffh,004h			; tile 03h
	defb 001h,0ffh,004h,001h,0ffh,014h,011h,007h
	defb 0fch,001h,0ffh,0fch,001h,0feh,001h,000h
; 8E7Ah. 16 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0a0:
	defb 0feh,000h,000h,0f9h,078h,006h,0c3h,07ah			; tile 00h
	defb 004h,0c3h,072h,004h,0cbh,062h,004h,0dbh
	defb 042h,004h,03bh,012h,0c4h,07bh,012h,084h
	defb 03bh,052h,084h,03bh,052h,084h,03ah,052h			; tile 01h
	defb 084h,03bh,053h,084h,03ch,057h,080h,03bh
	defb 054h,080h,038h,050h,080h,038h,05ch,080h
	defb 0ffh,0ffh,000h,0ffh,000h,000h,001h,000h			; tile 02h
	defb 000h,0ffh,0feh,000h,003h,0fah,004h,0fbh
	defb 002h,004h,0fbh,0fah,0fch,003h,002h,004h
	defb 035h,06ah,080h,036h,06ah,080h,034h,068h			; tile 03h
	defb 080h,035h,06ah,080h,015h,06ah,080h,015h
	defb 06ah,080h,015h,06ah,080h,000h,040h,080h
	defb 05bh,0b2h,004h,05bh,0b2h,004h,05bh,0b2h			; tile 04h
	defb 004h,05bh,0b2h,004h,07bh,0b2h,004h,07bh
	defb 0b2h,004h,07bh,0b2h,004h,0fbh,0f2h,0c4h
	defb 07fh,000h,000h,05fh,07fh,000h,040h,07fh			; tile 05h
	defb 000h,044h,07fh,000h,040h,06fh,000h,046h
	defb 067h,000h,046h,067h,004h,046h,067h,004h
	defb 046h,067h,004h,046h,067h,004h,046h,067h			; tile 06h
	defb 004h,0c6h,0e7h,004h,006h,0e7h,004h,0e6h
	defb 007h,004h,006h,007h,004h,006h,007h,004h
	defb 046h,0a7h,004h,0a6h,0e7h,004h,046h,0a7h			; tile 07h
	defb 004h,046h,0a7h,004h,056h,0a7h,004h,056h
	defb 0a7h,004h,056h,0a7h,004h,056h,0a7h,004h
	defb 056h,0afh,004h,066h,0afh,004h,046h,08fh			; tile 08h
	defb 004h,056h,0afh,004h,056h,0abh,000h,056h
	defb 0abh,000h,002h,0abh,000h,002h,003h,000h
	defb 0ffh,0ffh,000h,0ffh,000h,000h,000h,000h			; tile 09h
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,0ffh
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h
	defb 046h,067h,004h,046h,067h,004h,046h,067h			; tile 0Ah
	defb 004h,046h,067h,004h,046h,067h,004h,046h
	defb 067h,004h,046h,067h,004h,046h,067h,004h
	defb 0ffh,0ffh,000h,0bdh,000h,000h,042h,042h			; tile 0Bh
	defb 000h,05ah,0ffh,000h,0a5h,05ah,000h,05ah
	defb 000h,000h,0bdh,0bdh,0bdh,000h,000h,000h
	defb 03fh,040h,080h,03fh,03fh,0c0h,000h,0ffh			; tile 0Ch
	defb 000h,000h,000h,000h,080h,07fh,0ffh,080h
	defb 07fh,0ffh,080h,07fh,0ffh,080h,07fh,0ffh
	defb 0feh,003h,000h,0feh,0ffh,000h,000h,0ffh			; tile 0Dh
	defb 000h,000h,000h,000h,000h,0feh,0feh,000h
	defb 0feh,0feh,000h,0feh,0feh,000h,0feh,0feh
	defb 0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh			; tile 0Eh
	defb 000h,000h,000h,000h,018h,0efh,0ffh,018h
	defb 0efh,0ffh,018h,0efh,0ffh,018h,0efh,0ffh
	defb 0efh,000h,010h,0e7h,0e7h,010h,010h,0f7h			; tile 0Fh
	defb 000h,000h,010h,000h,000h,0e7h,0e7h,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh
; 8FFAh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_0c0:
	defb 01eh,03ch,078h,0f0h,0e1h,0c3h,087h,00fh			; tile 00h
; 9002h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_0c1:
	defb 0e1h,0ffh,03ch,000h,078h,000h,0f0h,000h			; tile 00h
	defb 0e1h,000h,0c3h,000h,087h,000h,00fh,000h
; 9012h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0c2:
	defb 061h,07fh,080h,07ch,040h,080h,038h,040h			; tile 00h
	defb 080h,030h,040h,080h,021h,040h,080h,003h
	defb 040h,080h,047h,040h,080h,04fh,040h,080h
	defb 05eh,040h,080h,07ch,040h,080h,038h,040h			; tile 01h
	defb 080h,030h,040h,080h,021h,040h,080h,003h
	defb 040h,080h,047h,040h,080h,04fh,040h,080h
	defb 067h,079h,080h,03ah,000h,086h,07eh,000h			; tile 02h
	defb 086h,076h,000h,086h,067h,000h,086h,045h
	defb 000h,086h,001h,000h,086h,009h,000h,086h
	defb 018h,000h,086h,03ah,000h,086h,07eh,000h			; tile 03h
	defb 086h,076h,000h,086h,067h,000h,086h,045h
	defb 000h,086h,001h,000h,086h,009h,000h,086h
; 9072h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0c6:
	defb 0ffh,01fh,0e0h,0cbh,02bh,004h,0cbh,06fh			; tile 00h
	defb 040h,0cfh,0efh,0c0h,0cbh,0ebh,044h,0cbh
	defb 0efh,0e0h,0cfh,0afh,0a0h,0cfh,02fh,020h
	defb 0c0h,02fh,020h,0c0h,028h,007h,0c3h,06fh			; tile 01h
	defb 040h,0c5h,0efh,0c0h,0c0h,0ebh,0c0h,0c0h
	defb 0efh,0e0h,0c4h,0afh,0a0h,0c0h,02bh,020h
	defb 0c0h,02fh,020h,0c4h,02fh,000h,0c0h,06bh			; tile 02h
	defb 040h,0c0h,0efh,0c0h,0c4h,0efh,0c0h,0c0h
	defb 0ebh,0e0h,0c0h,0afh,0a0h,0c0h,02fh,020h
	defb 0c0h,020h,020h,0c0h,02fh,000h,0c0h,06fh			; tile 03h
	defb 040h,0c4h,0efh,0c0h,0c0h,0ebh,0c0h,0c0h
	defb 0efh,0e0h,0c4h,0afh,0a0h,0c0h,02bh,020h
; 90D2h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0ca:
	defb 000h,0ffh,070h,07fh,080h,07fh,03fh,080h			; tile 00h
	defb 07fh,020h,08fh,060h,02fh,08fh,06fh,02fh
	defb 08fh,06fh,02fh,08fh,06fh,02fh,08fh,06fh
	defb 000h,0ffh,0f0h,0ffh,000h,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,0f0h,0e0h,0c4h,010h,0c0h,0c0h,014h			; tile 02h
	defb 0c0h,0c0h,010h,0c0h,0c4h,010h,0c0h,0c0h
	defb 014h,0c0h,0c0h,010h,0c0h,0c0h,010h,0c0h
; 911Ah. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_0d0:
	defb 003h,002h,003h,002h,003h,002h,003h,002h			; tile 00h
	defb 003h,002h,003h,002h,0feh,0ffh,0fdh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,000h
; 913Ah. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_0d2:
	defb 07fh,001h,041h,001h,049h,01dh,05dh,01dh			; tile 00h
	defb 041h,001h,055h,015h,041h,001h,0ffh,0ffh
; 914Ah. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0d3:
	defb 000h,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh			; tile 00h
	defb 01eh,0c3h,080h,000h,087h,080h,000h,08fh
	defb 080h,080h,09fh,080h,081h,0beh,081h,082h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh			; tile 01h
	defb 01eh,0c3h,000h,000h,087h,000h,000h,0ffh
	defb 000h,000h,0ffh,000h,0feh,003h,0fch,002h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh			; tile 02h
	defb 01eh,0c3h,000h,000h,087h,000h,000h,0feh
	defb 001h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh			; tile 03h
	defb 01eh,0c3h,000h,000h,087h,000h,000h,00fh
	defb 000h,080h,01eh,080h,041h,0bch,040h,081h
; 91AAh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0d7:
	defb 07ch,0f8h,084h,0f8h,071h,008h,0e8h,063h			; tile 00h
	defb 018h,0e8h,063h,038h,0e8h,063h,078h,068h
	defb 0e3h,0f8h,07bh,0f0h,0ebh,07bh,0f3h,0c8h
	defb 05eh,01eh,047h,026h,08eh,02fh,027h,08fh			; tile 01h
	defb 02eh,027h,08fh,02ch,027h,08fh,028h,02fh
	defb 087h,020h,0aeh,006h,0a1h,0aeh,086h,023h
	defb 078h,0f3h,088h,0f8h,073h,008h,0e8h,063h			; tile 02h
	defb 018h,0e8h,063h,038h,0e8h,063h,078h,068h
	defb 0e3h,0f8h,07bh,0f0h,0ebh,07bh,0f3h,0c8h
	defb 02eh,086h,027h,026h,08eh,02fh,027h,08fh			; tile 03h
	defb 02eh,027h,08fh,02ch,027h,08fh,028h,02fh
	defb 087h,020h,0aeh,006h,0a1h,0aeh,086h,023h
; 920Ah. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_0e0:
	defb 07fh,0ffh,0c8h,0f8h,08fh,094h,0a7h,08ah			; tile 00h
	defb 0b1h,087h,0a8h,093h,0a4h,09bh,0a4h,09bh
; 921Ah. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0e1:
	defb 0ffh,000h,0ffh,0aah,055h,0aah,0ffh,055h			; tile 00h
	defb 0aah,055h,055h,0aah,0ffh,000h,0ffh,000h
	defb 000h,0ffh,0f4h,0f4h,0ffh,060h,060h,0ffh
	defb 0ffh,000h,0ffh,0aah,055h,0aah,0feh,055h			; tile 01h
	defb 0aah,055h,055h,0aah,0ffh,000h,0ffh,000h
	defb 000h,0ffh,0aah,0aah,0ffh,000h,000h,0ffh
	defb 0fdh,001h,0fch,026h,0c0h,03eh,0e2h,0ach			; tile 02h
	defb 052h,0ceh,05ch,0a2h,012h,030h,0ceh,022h
	defb 060h,09eh,022h,060h,09eh,022h,060h,09eh
; 9262h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_0e4:
	defb 025h,07bh,025h,07bh,025h,07bh,025h,07bh			; tile 00h
	defb 025h,07bh,03dh,07bh,000h,0ffh,0ffh,0ffh
	defb 0a5h,07bh,0a5h,07bh,0a5h,07bh,0a5h,07bh			; tile 01h
	defb 0a5h,07bh,0bdh,07bh,000h,0ffh,0ffh,0ffh
	defb 0a5h,07bh,0a5h,07bh,0a5h,07bh,0a5h,07bh			; tile 02h
	defb 0a5h,07bh,0bdh,07bh,001h,0ffh,0ffh,0ffh
; 9292h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_0e7:
	defb 0ach,097h,0bdh,08bh,0b8h,096h,0b1h,0ach			; tile 00h
	defb 0c2h,0f9h,08fh,07fh,000h,07fh,080h,000h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,0aah,0aah			; tile 01h
	defb 0ffh,0aah,0ffh,0ffh,000h,0ffh,000h,000h
; 92B2h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_0f0:
	defb 0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,000h			; tile 00h
; 92BAh. 9 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_0f1:
	defb 000h,0ffh,080h,000h,080h,000h,09fh,01fh			; tile 00h
	defb 090h,010h,097h,017h,097h,017h,097h,017h
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,0ffh			; tile 01h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,0ffh,001h,000h,001h,000h,0f9h,0f8h			; tile 02h
	defb 009h,008h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h
	defb 097h,017h,097h,017h,097h,017h,097h,017h			; tile 03h
	defb 097h,017h,097h,017h,097h,017h,097h,017h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h			; tile 04h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h
	defb 097h,017h,097h,017h,097h,017h,097h,017h			; tile 05h
	defb 090h,010h,09fh,01fh,080h,000h,080h,000h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h			; tile 06h
	defb 009h,008h,0f9h,0f8h,001h,000h,001h,000h
	defb 0e9h,0e8h,0e8h,0e8h,0e8h,0e8h,0efh,0efh			; tile 07h
	defb 0e0h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 08h
	defb 007h,007h,0f7h,0f7h,017h,017h,017h,017h
; 934Ah. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0fa:
	defb 00fh,0ffh,000h,01fh,008h,007h,01ch,008h			; tile 00h
	defb 007h,0dch,0c8h,007h,05fh,048h,007h,05fh
	defb 04bh,004h,05fh,048h,007h,05fh,04fh,000h
	defb 0f0h,0ffh,000h,0f8h,010h,0e0h,038h,010h			; tile 01h
	defb 0e0h,03bh,013h,0e0h,0fah,012h,0e0h,0fah
	defb 0d2h,020h,0fah,012h,0e0h,0fah,0f2h,000h
; 937Ah. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_0fc:
	defb 0ffh,0ffh,0ffh,080h,0c0h,080h,0c0h,080h			; tile 00h
	defb 0ffh,080h,0ffh,0bfh,0ffh,080h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 01h
	defb 0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,001h,003h,001h,003h,001h			; tile 02h
	defb 0ffh,001h,0ffh,0fdh,0ffh,001h,0ffh,0ffh
; 93AAh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0e9:
	defb 062h,020h,0deh,072h,050h,0aeh,0bah,028h			; tile 00h
	defb 0d6h,05eh,094h,06ah,026h,040h,0beh,0f2h
	defb 002h,0fch,002h,003h,0fch,000h,0feh,000h
; 93C2h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_0ea:
	defb 07fh,080h,000h,0ffh,0ffh,0ffh,000h,0ffh			; tile 00h
	defb 07fh,038h,0ffh,07fh,025h,0fbh,07fh,0a5h
	defb 0a5h,039h,0a5h,0a5h,039h,025h,0fbh,07fh
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,000h,0ffh			; tile 01h
	defb 0ffh,038h,0ffh,0ffh,0a5h,07bh,0ffh,0a5h
	defb 0a5h,039h,0a5h,0a5h,039h,0a5h,07bh,0ffh
	defb 0ffh,001h,001h,0ffh,0ffh,0ffh,001h,0ffh			; tile 02h
	defb 0ffh,039h,0ffh,0ffh,0a5h,07bh,0ffh,0a5h
	defb 0a5h,039h,0a5h,0a5h,039h,0a5h,07bh,0ffh
; 940Ah. 16 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_101:
	defb 0edh,012h,0feh,001h,0e9h,004h,0feh,001h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0c2h,0f5h,0b3h,0a4h,00bh,004h,08fh,090h			; tile 01h
	defb 08fh,0b0h,08fh,070h,05fh,0a0h,07fh,000h
	defb 001h,0fch,03dh,0bah,045h,0c0h,045h,0c8h			; tile 02h
	defb 04dh,0c0h,04dh,0c0h,045h,0c0h,045h,0c0h
	defb 0b3h,054h,069h,08eh,0e9h,01eh,0b2h,001h			; tile 03h
	defb 0f2h,000h,062h,098h,0aah,055h,027h,0d8h
	defb 0f9h,082h,00ch,03dh,000h,0ddh,0deh,021h			; tile 04h
	defb 073h,08ch,021h,0d6h,0a1h,0d2h,0a5h,00ah
	defb 03bh,044h,087h,068h,086h,049h,04eh,091h			; tile 05h
	defb 04ch,093h,05ch,0a3h,0fch,002h,0fch,002h
	defb 038h,046h,038h,047h,03fh,040h,038h,047h			; tile 06h
	defb 038h,046h,0f8h,086h,078h,006h,0f8h,007h
	defb 021h,01eh,020h,017h,020h,053h,060h,010h			; tile 07h
	defb 060h,019h,020h,019h,031h,008h,030h,009h
	defb 0fch,002h,0fch,002h,0f6h,009h,0c6h,039h			; tile 08h
	defb 046h,031h,044h,0a2h,0c4h,022h,004h,0e2h
	defb 073h,042h,0ffh,000h,031h,021h,080h,0ffh			; tile 09h
	defb 0b1h,0efh,0b1h,0efh,010h,000h,0ffh,000h
	defb 0fbh,003h,078h,087h,0f1h,00eh,0feh,000h			; tile 0Ah
	defb 006h,0e0h,005h,0f8h,0feh,000h,0ffh,000h
	defb 005h,003h,007h,0f8h,084h,07ah,07ch,083h			; tile 0Bh
	defb 064h,083h,0bch,043h,07ch,082h,0ffh,000h
	defb 0ceh,008h,0ffh,000h,0c6h,084h,002h,0fdh			; tile 0Ch
	defb 0c6h,0bdh,0c6h,0bdh,042h,000h,0ffh,000h
	defb 0dbh,024h,03fh,0c0h,0cbh,034h,03fh,0c0h			; tile 0Dh
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0efh,010h,0feh,00eh,06fh,000h,070h,048h			; tile 0Eh
	defb 01fh,040h,01fh,010h,027h,030h,047h,064h
	defb 0efh,010h,0feh,00eh,0efh,000h,0f0h,008h			; tile 0Fh
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
; 950Ah. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_111:
	defb 01ch,0a2h,01dh,083h,00ch,0d3h,08fh,050h			; tile 00h
	defb 0c7h,028h,0c7h,028h,0e6h,009h,0e2h,015h
	defb 00fh,010h,0afh,070h,00dh,0f2h,0f5h,008h			; tile 01h
	defb 0f5h,008h,0f5h,008h,005h,0f8h,005h,080h
; 952Ah. 26 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_113:
	defb 0d8h,060h,00fh,0a1h,041h,00ch,0b0h,041h			; tile 00h
	defb 01ch,0a4h,059h,020h,09ch,020h,086h,02ah
	defb 041h,006h,0d3h,001h,01ah,077h,000h,03ah
	defb 000h,000h,0ffh,0abh,000h,038h,0afh,000h			; tile 01h
	defb 03fh,0aeh,001h,038h,0c0h,000h,0f8h,0a8h
	defb 000h,03fh,069h,080h,03bh,02ch,000h,0fbh
	defb 000h,000h,0ffh,0b2h,000h,003h,0feh,000h			; tile 02h
	defb 0ffh,02fh,0d0h,000h,000h,000h,000h,000h
	defb 000h,0ffh,0ffh,000h,0ffh,000h,000h,0ffh
	defb 019h,00ch,0e1h,012h,008h,0e3h,012h,000h			; tile 03h
	defb 0e3h,0c0h,000h,01fh,041h,000h,0d7h,0c4h
	defb 000h,0d7h,0c6h,000h,0d7h,0c6h,000h,0d7h
	defb 00dh,040h,08fh,092h,060h,003h,022h,070h			; tile 04h
	defb 003h,032h,060h,003h,016h,020h,007h,0b0h
	defb 020h,083h,092h,020h,083h,092h,020h,083h
	defb 0e2h,004h,0b2h,0e3h,004h,0b2h,026h,000h			; tile 05h
	defb 0bah,02ah,000h,0bah,042h,000h,0f7h,052h
	defb 000h,0f3h,011h,002h,0f1h,034h,001h,0f0h
	defb 0feh,000h,0ffh,021h,000h,001h,0bdh,000h			; tile 06h
	defb 03dh,05ch,030h,042h,0e6h,038h,082h,00eh
	defb 070h,082h,0f6h,040h,087h,054h,020h,047h
	defb 092h,020h,083h,096h,020h,087h,090h,020h			; tile 07h
	defb 083h,08ah,030h,083h,0eeh,000h,08fh,0c2h
	defb 000h,0bfh,098h,000h,0bfh,054h,000h,077h
	defb 0a6h,000h,0e0h,0afh,000h,0e0h,06ch,002h			; tile 08h
	defb 0e0h,048h,004h,0c1h,05bh,000h,0c1h,053h
	defb 004h,0c1h,056h,00ch,0d0h,043h,00ch,0c0h
	defb 0f5h,000h,0f7h,002h,004h,009h,01dh,000h			; tile 09h
	defb 0cfh,0c8h,000h,0e0h,097h,0c0h,030h,0cbh
	defb 000h,028h,02dh,000h,0ech,009h,000h,00ch
	defb 05ah,040h,01fh,016h,060h,007h,036h,040h			; tile 0Ah
	defb 007h,066h,000h,007h,074h,000h,047h,060h
	defb 000h,07fh,0b8h,000h,03fh,0ceh,000h,00fh
	defb 065h,010h,027h,065h,010h,027h,075h,010h			; tile 0Bh
	defb 027h,075h,000h,027h,045h,010h,067h,095h
	defb 0e0h,007h,005h,000h,007h,003h,000h,07fh
	defb 02bh,074h,080h,0c0h,000h,080h,0ffh,000h			; tile 0Ch
	defb 0ffh,0abh,074h,080h,0c0h,000h,080h,0ffh
	defb 000h,0ffh,000h,000h,07fh,07fh,000h,07fh
	defb 008h,003h,0f8h,014h,000h,0f0h,0d3h,000h			; tile 0Dh
	defb 093h,094h,000h,077h,0abh,000h,0bfh,0c6h
	defb 000h,09eh,0c5h,001h,09ch,0e5h,042h,09dh
	defb 0c7h,000h,0feh,006h,001h,0fch,096h,001h			; tile 0Eh
	defb 0fch,0feh,001h,0fch,0b6h,041h,004h,006h
	defb 001h,004h,006h,001h,0fch,0feh,001h,0fch
	defb 018h,000h,073h,046h,008h,063h,04eh,000h			; tile 0Fh
	defb 06fh,052h,000h,07fh,04ch,000h,07eh,041h
	defb 000h,07fh,040h,000h,07fh,041h,000h,07fh
	defb 000h,000h,07fh,03ch,000h,07fh,026h,018h			; tile 10h
	defb 043h,0bch,000h,07fh,0a6h,018h,043h,0bch
	defb 000h,07fh,0a6h,018h,043h,03ch,000h,07fh
	defb 026h,018h,043h,03ch,000h,07fh,0a6h,018h			; tile 11h
	defb 043h,0bch,000h,07fh,026h,018h,043h,000h
	defb 000h,07fh,07fh,000h,000h,000h,000h,000h
	defb 0b6h,041h,004h,086h,001h,084h,006h,001h			; tile 12h
	defb 0fch,0feh,001h,0fch,0c7h,001h,0c4h,084h
	defb 003h,084h,004h,002h,004h,000h,000h,005h
	defb 006h,001h,0b0h,00fh,000h,0ffh,00fh,000h			; tile 13h
	defb 0bfh,0c0h,000h,0ffh,040h,000h,0f3h,041h
	defb 000h,0feh,000h,000h,0bfh,000h,000h,0ffh
	defb 03ah,0c0h,00fh,0fdh,000h,0ffh,03eh,000h			; tile 14h
	defb 0ffh,040h,000h,07fh,040h,000h,070h,02fh
	defb 000h,0ffh,0c0h,000h,07fh,000h,000h,0ffh
	defb 0c2h,003h,0d4h,003h,002h,0fch,001h,06ah			; tile 15h
	defb 094h,069h,002h,094h,069h,002h,0fch,0abh
	defb 000h,0fdh,042h,000h,07eh,023h,001h,03fh
	defb 0f0h,000h,01fh,014h,000h,01fh,010h,000h			; tile 16h
	defb 01bh,014h,000h,01bh,0e4h,000h,00bh,0f0h
	defb 000h,0fbh,014h,000h,01fh,030h,020h,0bfh
	defb 00fh,000h,03fh,049h,000h,07fh,002h,004h			; tile 17h
	defb 079h,002h,006h,07fh,006h,006h,03fh,009h
	defb 000h,03fh,00ch,000h,03ch,00fh,000h,03fh
	defb 03ah,000h,07eh,089h,000h,0ffh,001h,020h			; tile 18h
	defb 0cfh,091h,030h,0ffh,032h,030h,07eh,04ah
	defb 000h,07eh,03ah,000h,03eh,0f2h,000h,0f6h
	defb 08eh,001h,00ch,07ch,003h,078h,06ch,003h			; tile 19h
	defb 058h,0c7h,000h,08ch,0c3h,000h,08fh,0d5h
	defb 060h,08dh,040h,000h,0beh,086h,020h,0ffh
; 979Ah. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_12d:
	defb 066h,064h,09ah,0aah,028h,0d6h,05ah,018h			; tile 00h
	defb 066h,012h,010h,02eh,094h,090h,04ch,09fh
	defb 050h,02fh,0ffh,03fh,000h,0f0h,070h,00fh
	defb 0bch,088h,07fh,090h,080h,054h,088h,083h			; tile 01h
	defb 05bh,083h,083h,04bh,08ch,084h,04fh,0a9h
	defb 082h,06ch,0a7h,084h,068h,0e7h,0e6h,008h
; 97CAh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_12f:
	defb 0d5h,0a8h,004h,055h,0a8h,084h,0d3h,0a8h			; tile 00h
	defb 004h,0d2h,029h,000h,034h,0cbh,000h,0e8h
	defb 016h,000h,0c1h,02ch,001h,000h,018h,0c3h
; 97E2h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_130:
	defb 0fbh,004h,0c7h,0c8h,0fbh,004h,007h,018h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
; 97F2h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_134:
	defb 0cah,06fh,000h,0cah,06fh,000h,0cah,06fh			; tile 00h
	defb 000h,0cah,0efh,000h,0cah,02fh,0c0h,00ah
	defb 02fh,000h,00ah,0efh,000h,0cah,02fh,000h
	defb 00ah,04fh,000h,0aah,0efh,000h,00ah,04fh			; tile 01h
	defb 000h,00ah,04fh,000h,00ah,05fh,000h,00ah
	defb 0bfh,000h,00ah,01fh,000h,04ah,01fh,000h
	defb 0fah,007h,000h,002h,003h,000h,0feh,003h			; tile 02h
	defb 0fch,0feh,0ffh,000h,000h,001h,000h,0feh
	defb 001h,000h,000h,055h,000h,0a8h,0fdh,000h
	defb 000h,055h,000h,000h,055h,000h,000h,055h			; tile 03h
	defb 000h,000h,055h,000h,000h,055h,000h,054h
	defb 0a9h,000h,000h,001h,000h,0ffh,000h,000h
; 9852h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_150:
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh			; tile 00h
; 985Ah. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_151:
	defb 040h,040h,040h,040h,040h,040h,040h,040h			; tile 00h
; 9862h. 15 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_152:
	defb 0ffh,000h,080h,07fh,080h,040h,080h,05fh			; tile 00h
	defb 080h,05fh,0a0h,020h,0a0h,020h,0a0h,020h
	defb 0ffh,000h,080h,07fh,080h,000h,080h,03fh			; tile 01h
	defb 040h,09fh,030h,010h,008h,018h,004h,00ch
	defb 0ffh,000h,001h,0feh,001h,000h,001h,0feh			; tile 02h
	defb 001h,0feh,001h,000h,000h,001h,000h,001h
	defb 0ffh,000h,000h,0ffh,000h,080h,000h,0bfh			; tile 03h
	defb 000h,0bfh,040h,040h,040h,040h,040h,040h
	defb 0ffh,000h,001h,0feh,001h,000h,001h,0feh			; tile 04h
	defb 002h,0fch,006h,002h,004h,00ch,008h,018h
	defb 0ffh,000h,003h,0fch,003h,000h,003h,07ch			; tile 05h
	defb 003h,0fch,003h,000h,001h,002h,001h,002h
	defb 004h,00ch,004h,00ch,004h,00ch,004h,00ch			; tile 06h
	defb 004h,00ch,004h,00ch,004h,00ch,004h,00ch
	defb 008h,018h,008h,018h,008h,018h,008h,018h			; tile 07h
	defb 008h,018h,008h,018h,008h,018h,008h,018h
	defb 004h,00ch,008h,018h,010h,030h,020h,060h			; tile 08h
	defb 040h,0c0h,040h,0c0h,040h,0c0h,0ffh,000h
	defb 000h,001h,000h,001h,000h,001h,000h,001h			; tile 09h
	defb 000h,001h,000h,001h,000h,001h,0ffh,000h
	defb 040h,040h,040h,040h,040h,040h,040h,040h			; tile 0Ah
	defb 040h,040h,040h,040h,040h,040h,0ffh,000h
	defb 008h,018h,004h,00ch,002h,006h,001h,003h			; tile 0Bh
	defb 000h,001h,000h,001h,000h,001h,0ffh,000h
	defb 040h,0f5h,040h,0f5h,040h,0f5h,040h,0f5h			; tile 0Ch
	defb 040h,0f5h,055h,0eah,040h,0e0h,05fh,0e0h
	defb 040h,0f5h,04ah,0ffh,040h,0f5h,040h,0f5h			; tile 0Dh
	defb 040h,0f5h,040h,0f5h,040h,0f5h,040h,0f5h
	defb 040h,0f5h,040h,0f5h,040h,0f5h,040h,0f5h			; tile 0Eh
	defb 040h,0f5h,055h,0eah,000h,080h,0ffh,000h
; 9952h. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_161:
	defb 000h,000h,000h,000h,070h,008h,000h,000h			; tile 00h
	defb 038h,000h,000h,0f8h,0a0h,080h,080h,0a0h
	defb 080h,080h,0a0h,080h,080h,0a0h,080h,080h
	defb 000h,000h,001h,002h,01ch,001h,000h,000h			; tile 01h
	defb 019h,001h,001h,01fh,001h,001h,003h,001h
	defb 001h,003h,001h,001h,003h,001h,001h,003h
	defb 000h,000h,000h,000h,070h,008h,000h,000h			; tile 02h
	defb 038h,000h,000h,0f8h,0a0h,080h,080h,0a0h
	defb 080h,080h,0a0h,080h,080h,0ffh,0ffh,0ffh
	defb 000h,000h,001h,002h,01ch,001h,000h,000h			; tile 03h
	defb 019h,001h,001h,01fh,081h,001h,003h,081h
	defb 001h,003h,081h,001h,003h,0ffh,0ffh,0ffh
	defb 04ah,013h,0a4h,04ah,013h,0a4h,04ah,013h			; tile 04h
	defb 0a4h,04ah,013h,0a4h,048h,013h,0a4h,048h
	defb 010h,0a4h,048h,010h,0a7h,04bh,013h,0a7h
	defb 048h,010h,0a7h,048h,010h,0a0h,040h,01fh			; tile 05h
	defb 0a0h,05fh,000h,0a0h,040h,000h,0a0h,04fh
	defb 00fh,0bfh,040h,000h,0b5h,04ah,000h,0b5h
	defb 048h,010h,0a5h,04ah,010h,0a5h,048h,010h			; tile 06h
	defb 0a5h,048h,010h,0a5h,048h,010h,0a5h,048h
	defb 010h,0a2h,048h,010h,0a0h,048h,010h,0a5h
; 99FAh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_168:
	defb 000h,080h,07eh,01ch,0a2h,040h,000h,0beh			; tile 00h
	defb 05ch,000h,080h,000h,000h,0a2h,044h,000h
	defb 0a2h,044h,000h,0a2h,044h,000h,080h,000h
; 9A12h. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_169:
	defb 0ffh,080h,000h,0b8h,080h,007h,09fh,09ch			; tile 00h
	defb 063h,0afh,0aeh,051h,0b7h,097h,068h,0bbh
	defb 08bh,074h,0fdh,085h,03ah,0fdh,0a3h,01ch
	defb 0ffh,000h,000h,078h,000h,087h,0ffh,03ch			; tile 01h
	defb 0c3h,0ffh,01eh,0e1h,0ffh,00fh,0f0h,0ffh
	defb 087h,078h,0c3h,0ffh,000h,0ffh,0ffh,000h
	defb 0ffh,001h,000h,079h,001h,086h,0f9h,03bh			; tile 02h
	defb 0c4h,0f7h,017h,0e8h,0efh,00fh,0f0h,0dfh
	defb 097h,068h,0ffh,0a3h,05ch,0fdh,0e3h,01ch
	defb 0fdh,0b3h,00ch,0fdh,0bbh,004h,0bdh,0bfh			; tile 03h
	defb 040h,0bfh,09fh,060h,0bfh,08fh,070h,0bfh
	defb 087h,078h,0ffh,083h,03ch,0fdh,0a3h,01ch
	defb 0fdh,0b3h,00ch,0fdh,0bbh,004h,0bdh,0bfh			; tile 04h
	defb 040h,0bfh,09fh,060h,0bfh,08fh,070h,0bfh
	defb 087h,078h,0ffh,083h,03ch,0ffh,0ffh,000h
; 9A8Ah. 15 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_231:
	defb 0a5h,0f8h,0a5h,0f8h,085h,0d8h,085h,0d8h			; tile 00h
	defb 0b5h,0d8h,0b5h,0d8h,0a5h,0c8h,0a5h,0c8h
	defb 0bdh,0c8h,0bdh,0c8h,0b5h,0c0h,0b5h,0c0h			; tile 01h
	defb 0adh,0c4h,0adh,0c4h,0a9h,0c0h,0a9h,0c0h
	defb 0a5h,0c8h,0a5h,0c8h,0a5h,0c8h,0a5h,0c8h			; tile 02h
	defb 0a5h,0c8h,0a5h,0c8h,0a5h,0c8h,0a5h,0c8h
	defb 0a0h,0dfh,0bfh,0c0h,0a0h,0c0h,0bfh,0c0h			; tile 03h
	defb 0b0h,0cfh,0bfh,0c0h,0b0h,0c0h,0bfh,0c0h
	defb 0a8h,0c7h,0afh,0c0h,0a8h,0c0h,0afh,0c0h			; tile 04h
	defb 0a4h,0cbh,0a7h,0c8h,0a4h,0c8h,0a7h,0c8h
	defb 0a6h,0c9h,0a7h,0c8h,0a6h,0c8h,0a6h,0c9h			; tile 05h
	defb 0a5h,0c8h,0a5h,0c8h,0a5h,0c8h,0a5h,0c8h
	defb 0a5h,0c8h,025h,048h,025h,048h,025h,0c8h			; tile 06h
	defb 0e5h,008h,0e5h,008h,005h,068h,0c5h,028h
	defb 025h,0c8h,0e5h,008h,005h,028h,0e5h,008h			; tile 07h
	defb 005h,0e8h,0e5h,008h,005h,008h,0f5h,008h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h			; tile 08h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 0d1h,042h,0d1h,042h,0d1h,042h,0d1h,042h			; tile 09h
	defb 0d1h,042h,0d1h,042h,0d1h,042h,0d1h,042h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h			; tile 0Ah
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 00dh,058h,0adh,0f8h,00dh,058h,00dh,058h			; tile 0Bh
	defb 00dh,058h,00dh,0b8h,00dh,018h,04dh,018h
	defb 001h,054h,001h,054h,001h,054h,001h,054h			; tile 0Ch
	defb 001h,054h,055h,0a8h,001h,000h,0fdh,000h
	defb 001h,054h,0a9h,0fch,001h,054h,001h,054h			; tile 0Dh
	defb 001h,054h,001h,054h,001h,054h,001h,054h
	defb 001h,054h,001h,054h,001h,054h,001h,054h			; tile 0Eh
	defb 001h,054h,055h,0a8h,001h,000h,0ffh,000h
; 9B7Ah. 17 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_240:
	defb 000h,0ffh,000h,080h,000h,000h,080h,000h			; tile 00h
	defb 000h,080h,000h,07fh,0ffh,07fh,07fh,0c0h
	defb 040h,07fh,0c0h,040h,040h,0dfh,05fh,07fh
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0d1h
	defb 091h,093h,0d1h,091h,093h,0d1h,091h,093h
	defb 06dh,0a5h,025h,06dh,0a5h,025h,06dh,0a5h			; tile 03h
	defb 025h,06dh,0a5h,025h,06dh,0a5h,025h,02dh
	defb 025h,025h,02dh,025h,0e5h,0edh,0e5h,0e5h
	defb 0fdh,0f5h,0f5h,00dh,005h,005h,005h,0fdh			; tile 04h
	defb 005h,0fdh,005h,005h,005h,005h,005h,0fdh
	defb 0fdh,0fdh,001h,001h,055h,0a9h,001h,055h
	defb 001h,001h,0feh,0f9h,003h,004h,001h,005h			; tile 05h
	defb 008h,001h,009h,012h,005h,019h,022h,005h
	defb 029h,042h,005h,049h,092h,025h,049h,092h
	defb 027h,047h,082h,027h,047h,082h,023h,047h			; tile 06h
	defb 082h,023h,047h,082h,02bh,04bh,082h,02bh
	defb 04bh,082h,023h,04bh,082h,023h,04bh,082h
	defb 017h,053h,082h,017h,053h,082h,007h,053h			; tile 07h
	defb 082h,007h,053h,082h,027h,06bh,082h,027h
	defb 06bh,082h,007h,06bh,082h,007h,06bh,082h
	defb 025h,049h,092h,025h,049h,092h,025h,049h			; tile 08h
	defb 092h,025h,049h,092h,025h,049h,092h,025h
	defb 049h,092h,025h,049h,092h,025h,049h,092h
	defb 0a4h,0c9h,092h,024h,049h,092h,024h,049h			; tile 09h
	defb 092h,024h,048h,093h,025h,049h,093h,025h
	defb 049h,093h,024h,049h,092h,025h,049h,093h
	defb 026h,04ah,092h,027h,04bh,093h,024h,04ah			; tile 0Ah
	defb 090h,027h,04bh,093h,025h,04ch,094h,027h
	defb 04fh,097h,020h,04ch,090h,027h,04fh,097h
	defb 02ah,048h,099h,02fh,04fh,09fh,020h,048h			; tile 0Bh
	defb 090h,02fh,04fh,09fh,034h,050h,093h,03fh
	defb 05fh,09fh,020h,050h,080h,03fh,05fh,09fh
	defb 028h,060h,0a7h,03fh,07fh,0bfh,000h,060h			; tile 0Ch
	defb 080h,03fh,07fh,0bfh,050h,040h,0cfh,000h
	defb 040h,080h,07fh,07fh,0ffh,000h,000h,0ffh
	defb 000h,0ffh,000h,001h,001h,000h,001h,001h			; tile 0Dh
	defb 000h,001h,001h,0feh,0ffh,0ffh,0feh,003h
	defb 003h,0feh,003h,003h,002h,0ffh,0ffh,0feh
	defb 007h,005h,0fch,0ffh,0fdh,0fch,007h,005h			; tile 0Eh
	defb 004h,007h,005h,0fch,00dh,009h,0fah,0fdh
	defb 0f9h,0fah,00dh,009h,00ah,00dh,009h,0fah
	defb 01dh,011h,0f2h,0fdh,0f1h,0f2h,01dh,011h			; tile 0Fh
	defb 012h,00dh,001h,0f2h,035h,029h,0e2h,0f5h
	defb 0e9h,0e2h,035h,029h,022h,035h,029h,0e2h
	defb 065h,049h,0d2h,0e5h,0c9h,0d2h,065h,049h			; tile 10h
	defb 052h,0e5h,0c9h,0d2h,0e5h,089h,092h,0e5h
	defb 089h,092h,0e5h,089h,092h,0e5h,089h,092h
; 9D12h. 24 bytes that no traced table reaches.
unrefd_9d12:
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,056h,042h,056h,000h
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,0ffh
; 9D2Ah. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_251:
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,000h,000h,0d7h,081h,095h,0ffh
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,000h
; 9D42h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_252:
	defb 080h,0ffh,0bfh,0ffh,080h,0a0h,084h,0d6h			; tile 00h
	defb 0a0h,0c8h,0a0h,0c4h,0a0h,0cah,0a4h,0c9h
; 9D52h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_281:
	defb 0feh,0ffh,080h,081h,080h,081h,000h,0ffh			; tile 00h
	defb 0feh,0ffh,080h,081h,080h,081h,000h,0ffh
	defb 001h,000h,001h,07eh,001h,07eh,0ffh,000h			; tile 01h
	defb 001h,000h,001h,07eh,001h,07eh,0ffh,000h
	defb 0feh,0ffh,080h,081h,080h,0c1h,0e0h,01fh			; tile 02h
	defb 00eh,00fh,000h,079h,000h,07dh,0feh,001h
	defb 001h,000h,081h,0feh,081h,0beh,01fh,0e0h			; tile 03h
	defb 0f1h,0f0h,081h,086h,081h,082h,001h,0feh
; 9D92h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_292:
	defb 089h,0ffh,0a2h,0ffh,0c1h,0ffh,089h,0ffh			; tile 00h
	defb 021h,0ffh,00bh,0ffh,003h,0ffh,085h,0ffh			; tile 01h
; 9DA2h. 19 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_294:
	defb 000h,06eh,06eh,06eh,000h,06eh,06eh,06eh			; tile 00h
	defb 000h,0beh,0b2h,0b2h,080h,0beh,0b2h,0b2h			; tile 01h
	defb 000h,06eh,06eh,000h,06eh,06eh,000h,0ffh			; tile 02h
	defb 000h,0beh,0beh,080h,0beh,0beh,000h,0ffh			; tile 03h
	defb 0feh,0fdh,0fdh,0fbh,0fbh,0fbh,0f7h,0ffh			; tile 04h
	defb 000h,0ffh,0ffh,0ffh,000h,07fh,000h,0ffh			; tile 05h
	defb 0ffh,0ffh,0ffh,0ffh,0dfh,0cbh,0b4h,07fh			; tile 06h
	defb 0ffh,0ffh,0ffh,0dfh,0abh,075h,0fdh,0feh			; tile 07h
	defb 0ffh,0ffh,0dfh,0dfh,081h,03ch,000h,06fh			; tile 08h
	defb 0ffh,0fbh,0fbh,0fbh,0e3h,008h,000h,056h			; tile 09h
	defb 000h,06fh,000h,06fh,000h,06fh,000h,06fh			; tile 0Ah
	defb 040h,056h,040h,056h,040h,056h,040h,056h			; tile 0Bh
	defb 000h,06fh,000h,06fh,000h,06fh,000h,0ffh			; tile 0Ch
	defb 000h,056h,040h,056h,040h,056h,000h,0ffh			; tile 0Dh
	defb 07fh,080h,0dfh,0dfh,0efh,0efh,0efh,0ffh			; tile 0Eh
	defb 0f0h,00fh,0efh,0dfh,0dfh,0bfh,0bfh,0ffh			; tile 0Fh
	defb 0ffh,0ffh,0ffh,0ffh,083h,07dh,07dh,07dh			; tile 10h
	defb 07fh,0bfh,0dfh,0dfh,0efh,0efh,0f7h,0ffh			; tile 11h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 12h
; 9E3Ah. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_2a7:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0dfh,0bfh			; tile 00h
; 9E42h. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_2a8:
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 00h
	defb 001h,001h,001h,001h,001h,001h,001h,0ffh			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh			; tile 02h
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 04h
; 9E6Ah. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_2ad:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 01h
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 02h
; 9E82h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_2b0:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 07fh,07fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 02h
; 9E9Ah. 29 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_2b3:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh
	defb 07fh,080h,07fh,080h,000h,0ffh,000h,080h			; tile 01h
	defb 000h,080h,000h,080h,000h,080h,000h,080h
	defb 0ffh,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 02h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 070h,050h,070h,050h,070h,050h,070h,050h			; tile 03h
	defb 03fh,02fh,03fh,028h,038h,028h,038h,028h
	defb 000h,080h,000h,080h,000h,080h,000h,080h			; tile 04h
	defb 000h,080h,000h,080h,000h,080h,000h,080h
	defb 000h,080h,000h,080h,000h,080h,000h,080h			; tile 05h
	defb 000h,080h,000h,080h,000h,080h,0ffh,0ffh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 06h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h
	defb 01ch,014h,01ch,014h,01ch,014h,01ch,014h			; tile 07h
	defb 00eh,00ah,00eh,00ah,00eh,00ah,00fh,00bh
	defb 007h,005h,007h,005h,007h,005h,007h,005h			; tile 08h
	defb 003h,003h,003h,003h,003h,003h,003h,003h
	defb 000h,0ffh,000h,0ffh,055h,0d5h,07fh,0d5h			; tile 09h
	defb 07fh,0d5h,055h,0d5h,000h,080h,000h,0ffh
	defb 000h,0ffh,000h,0ffh,054h,057h,0fch,057h			; tile 0Ah
	defb 0fch,057h,054h,057h,000h,003h,000h,0ffh
	defb 000h,0ffh,000h,000h,0ffh,0ffh,071h,073h			; tile 0Bh
	defb 003h,003h,070h,070h,000h,000h,000h,000h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,080h,000h			; tile 0Ch
	defb 0a2h,03eh,0beh,03eh,080h,000h,080h,000h
	defb 080h,0ffh,0c0h,080h,0ffh,0ffh,0c0h,080h			; tile 0Dh
	defb 0c2h,082h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h
	defb 0bfh,0c0h,0bfh,0c0h,0bfh,0c0h,0bfh,0c0h			; tile 0Eh
	defb 080h,0ffh,080h,080h,0bfh,0ffh,0c0h,0bfh
	defb 0ffh,07fh,0c6h,07fh,0ffh,07fh,0ffh,000h			; tile 0Fh
	defb 000h,0ffh,000h,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,0ffh,009h,0ffh,0ffh,0ffh,0ffh,000h			; tile 10h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,01eh,0ffh,000h,0ffh,000h			; tile 11h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,080h,000h,080h,000h,09fh,01fh			; tile 12h
	defb 090h,010h,097h,017h,097h,017h,097h,017h
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh			; tile 13h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,001h,000h,001h,000h,0f9h,0f8h			; tile 14h
	defb 009h,008h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h
	defb 001h,0ffh,001h,001h,0ffh,0ffh,081h,001h			; tile 15h
	defb 081h,001h,081h,001h,081h,001h,081h,001h
	defb 0ffh,0ffh,01bh,013h,01bh,013h,0fbh,0f3h			; tile 16h
	defb 0fbh,0f3h,0ffh,0ffh,0fbh,0f3h,0ffh,0ffh
	defb 0feh,003h,002h,003h,002h,003h,002h,003h			; tile 17h
	defb 004h,006h,004h,006h,004h,006h,004h,006h
	defb 009h,00ch,009h,00ch,009h,00ch,009h,00ch			; tile 18h
	defb 0f3h,0f8h,0f3h,018h,013h,018h,033h,038h
	defb 027h,030h,027h,030h,027h,030h,027h,030h			; tile 19h
	defb 04fh,060h,04fh,060h,04fh,060h,0cfh,0e0h
	defb 09fh,0c0h,09fh,0c0h,09fh,0c0h,09fh,0c0h			; tile 1Ah
	defb 0bfh,000h,0bfh,000h,0bfh,000h,0bfh,000h
	defb 0fdh,009h,0fdh,009h,0fdh,009h,0fdh,009h			; tile 1Bh
	defb 009h,0f5h,009h,009h,0ffh,0ffh,001h,0fdh
	defb 0ffh,000h,0ffh,000h,000h,0ffh,000h,000h			; tile 1Ch
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh
; A06Ah. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_2d0:
	defb 07fh,080h,058h,0c0h,058h,0c0h,05fh,0c0h			; tile 00h
	defb 05fh,0c0h,07fh,080h,05fh,0c0h,07fh,080h
	defb 0c0h,03fh,0ffh,000h,080h,000h,0ffh,000h			; tile 01h
	defb 040h,0bfh,040h,0bfh,0bfh,0ffh,080h,0ffh
	defb 001h,002h,001h,002h,001h,000h,001h,002h			; tile 02h
	defb 001h,002h,001h,002h,001h,002h,001h,002h
	defb 001h,002h,001h,002h,001h,002h,001h,002h			; tile 03h
	defb 001h,002h,001h,002h,001h,002h,0ffh,000h
	defb 0a0h,000h,0c2h,040h,0c0h,040h,0ffh,000h			; tile 04h
	defb 0c0h,07fh,0e0h,063h,0ffh,07fh,0ffh,07fh
	defb 081h,080h,081h,080h,081h,080h,0ffh,000h			; tile 05h
	defb 001h,0feh,001h,0feh,0fdh,0fch,001h,0feh
	defb 0ffh,0bfh,0c0h,080h,0c0h,080h,0c0h,080h			; tile 06h
	defb 0e0h,040h,0e0h,040h,0e0h,040h,0e0h,040h
	defb 0aah,080h,0aah,080h,080h,080h,0ffh,000h			; tile 07h
	defb 002h,0fdh,002h,0fdh,0fdh,0ffh,001h,0ffh
; A0EAh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_2d8:
	defb 004h,0ffh,004h,0ffh,004h,0ffh,004h,0ffh			; tile 00h
	defb 004h,0ffh,004h,0ffh,0fbh,000h,0ffh,0ffh
	defb 003h,003h,0ffh,0feh,0ffh,000h,0ffh,0ffh			; tile 01h
	defb 0c3h,0c3h,000h,000h,0ffh,0ffh,045h,0ffh
; A10Ah. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_2da:
	defb 0ffh,0ffh,000h,0ffh,07eh,081h,002h,081h			; tile 00h
	defb 002h,081h,000h,0ffh,000h,0ffh,0ffh,000h
; A11Ah. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_2db:
	defb 000h,0ffh,07eh,081h,042h,0bdh,042h,0a5h			; tile 00h
	defb 042h,0bdh,042h,0bdh,042h,0bdh,07eh,081h
; A12Ah. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_2dc:
	defb 0c0h,03fh,0c0h,03fh,0e2h,001h,0feh,001h			; tile 00h
	defb 0c0h,03fh,0dbh,034h,0d8h,037h,0dbh,024h
; A13Ah. 8 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_2dd:
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h			; tile 00h
	defb 000h,0ffh,000h,000h,081h,001h,000h,081h
	defb 001h,000h,0b8h,038h,000h,081h,001h,040h
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h			; tile 01h
	defb 000h,0ffh,000h,000h,001h,000h,000h,001h
	defb 000h,000h,039h,038h,000h,001h,000h,002h
	defb 080h,07fh,000h,07fh,000h,080h,000h,000h			; tile 02h
	defb 0ffh,0ffh,000h,000h,000h,0ffh,000h,078h
	defb 0b7h,000h,0ffh,000h,086h,0ffh,000h,0fch
	defb 000h,000h,0ffh,05eh,05eh,0a1h,000h,000h			; tile 03h
	defb 0ffh,0ffh,000h,000h,000h,0ffh,000h,07fh
	defb 080h,000h,0ffh,02ah,080h,0ffh,000h,080h
	defb 0f5h,02ah,08ah,0ffh,000h,080h,0d7h,02ah			; tile 04h
	defb 0a8h,0ffh,000h,080h,000h,0ffh,0ffh,000h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,0ffh
	defb 0ffh,000h,000h,0f2h,0edh,0edh,0ffh,000h			; tile 05h
	defb 000h,0e0h,0dfh,0dfh,0ffh,000h,000h,0ffh
	defb 0ffh,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 0fdh,000h,0feh,0fdh,000h,0feh,005h,0f8h			; tile 06h
	defb 0feh,001h,000h,0feh,001h,000h,0feh,001h
	defb 000h,0feh,001h,000h,0feh,001h,000h,0feh
	defb 0f7h,008h,0f7h,0f7h,008h,0f7h,0f7h,008h			; tile 07h
	defb 0f7h,0f7h,008h,0f7h,008h,0f7h,0ffh,008h
	defb 000h,0f7h,0ffh,000h,000h,000h,0ffh,0ffh
; A1FAh. Tile list: slot 0 of zanzibar_2f; record 2 of tower_floor_1, tower_floor_10,
; tower_floor_20, tower_floor_30, tower_roof, tower_stairs; record 9 of tower_floor_1,
; tower_floor_10, tower_floor_20, tower_floor_30, tower_roof, tower_stairs. 5-byte
; records (flags and tile count, color-set index, cell, tile pointer), FFh ends it.
; draw_list draws them.
tile_list_zanzibar_2f_slot_0:
	defb 045h,000h,001h			; 5 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_2f_001
	defb 041h,000h,009h			; 1 tiles, 2 bitplanes, cell 0/9
	defw tiles_zanzibar_2f_009
	defb 08dh,001h,00ah			; 13 tiles, 3 bitplanes, cell 0/10
	defw tiles_zanzibar_2f_00a
	defb 084h,001h,01bh			; 4 tiles, 3 bitplanes, cell 0/27
	defw tiles_zanzibar_2f_01b
	defb 04eh,001h,01fh			; 14 tiles, 2 bitplanes, cell 0/31
	defw tiles_zanzibar_2f_01f
	defb 081h,001h,02dh			; 1 tiles, 3 bitplanes, cell 1/13
	defw tiles_zanzibar_2f_02d
	defb 042h,00eh,02eh			; 2 tiles, 2 bitplanes, cell 1/14
	defw tiles_zanzibar_2f_02e
	defb 042h,002h,030h			; 2 tiles, 2 bitplanes, cell 1/16
	defw tiles_zanzibar_2f_030
	defb 09ch,001h,032h			; 28 tiles, 3 bitplanes, cell 1/18
	defw tiles_zanzibar_2f_032
	defb 041h,00eh,04eh			; 1 tiles, 2 bitplanes, cell 2/14
	defw tiles_zanzibar_2f_04e
	defb 081h,001h,04fh			; 1 tiles, 3 bitplanes, cell 2/15
	defw tiles_zanzibar_2f_04f
	defb 042h,017h,050h			; 2 tiles, 2 bitplanes, cell 2/16
	defw tiles_zanzibar_2f_050
	defb 042h,00dh,052h			; 2 tiles, 2 bitplanes, cell 2/18
	defw tiles_zanzibar_2f_052
	defb 084h,004h,054h			; 4 tiles, 3 bitplanes, cell 2/20
	defw tiles_zanzibar_2f_054
	defb 043h,004h,058h			; 3 tiles, 2 bitplanes, cell 2/24
	defw tiles_zanzibar_2f_058
	defb 084h,004h,05dh			; 4 tiles, 3 bitplanes, cell 2/29
	defw tiles_zanzibar_2f_05d
	defb 001h,00ah,061h			; 1 tiles, 1 bitplane, cell 3/1
	defw tiles_zanzibar_2f_061
	defb 041h,00ah,062h			; 1 tiles, 2 bitplanes, cell 3/2
	defw tiles_zanzibar_2f_062
	defb 041h,00bh,063h			; 1 tiles, 2 bitplanes, cell 3/3
	defw tiles_zanzibar_2f_063
	defb 083h,00bh,064h			; 3 tiles, 3 bitplanes, cell 3/4
	defw tiles_zanzibar_2f_064
	defb 041h,005h,067h			; 1 tiles, 2 bitplanes, cell 3/7
	defw tiles_zanzibar_2f_067
	defb 082h,00ch,068h			; 2 tiles, 3 bitplanes, cell 3/8
	defw tiles_zanzibar_2f_068
	defb 086h,000h,06ah			; 6 tiles, 3 bitplanes, cell 3/10
	defw tiles_zanzibar_2f_06a
	defb 042h,001h,018h			; 2 tiles, 2 bitplanes, cell 0/24
	defw tiles_zanzibar_2f_018
	defb 081h,010h,01ah			; 1 tiles, 3 bitplanes, cell 0/26
	defw tiles_zanzibar_2f_01a
	defb 086h,002h,079h			; 6 tiles, 3 bitplanes, cell 3/25
	defw tiles_zanzibar_2f_079
	defb 082h,001h,05bh			; 2 tiles, 3 bitplanes, cell 2/27
	defw tiles_zanzibar_2f_05b
	defb 0ffh
; A282h. Tile list: slot 1 of zanzibar_2f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_2f_slot_1:
	defb 047h,001h,081h			; 7 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_2f_081
	defb 001h,000h,090h			; 1 tiles, 1 bitplane, cell 4/16
	defw tiles_zanzibar_2f_090
	defb 054h,001h,091h			; 20 tiles, 2 bitplanes, cell 4/17
	defw tiles_zanzibar_2f_091
	defb 092h,00dh,0a5h			; 18 tiles, 3 bitplanes, cell 5/5
	defw tiles_zanzibar_2f_0a5
	defb 041h,006h,0b7h			; 1 tiles, 2 bitplanes, cell 5/23
	defw tiles_zanzibar_2f_0b7
	defb 084h,00dh,0b8h			; 4 tiles, 3 bitplanes, cell 5/24
	defw tiles_zanzibar_2f_0b8
	defb 041h,007h,0bch			; 1 tiles, 2 bitplanes, cell 5/28
	defw tiles_zanzibar_2f_0bc
	defb 083h,00dh,0bdh			; 3 tiles, 3 bitplanes, cell 5/29
	defw tiles_zanzibar_2f_0bd
	defb 051h,001h,0c0h			; 17 tiles, 2 bitplanes, cell 6/0
	defw tiles_zanzibar_2f_0c0
	defb 045h,004h,0d1h			; 5 tiles, 2 bitplanes, cell 6/17
	defw tiles_zanzibar_2f_0d1
	defb 055h,001h,0e5h			; 21 tiles, 2 bitplanes, cell 7/5
	defw tiles_zanzibar_2f_0e5
	defb 045h,004h,0fah			; 5 tiles, 2 bitplanes, cell 7/26
	defw tiles_zanzibar_2f_0fa
	defb 0ffh
; A2BFh. Tile list: slot 2 of zanzibar_2f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_2f_slot_2:
	defb 051h,001h,040h			; 17 tiles, 2 bitplanes, cell 2/0
	defw tiles_zanzibar_2f_140
	defb 044h,00fh,051h			; 4 tiles, 2 bitplanes, cell 2/17
	defw tiles_zanzibar_2f_151
	defb 081h,00fh,055h			; 1 tiles, 3 bitplanes, cell 2/21
	defw tiles_zanzibar_2f_155
	defb 056h,001h,065h			; 22 tiles, 2 bitplanes, cell 3/5
	defw tiles_zanzibar_2f_165
	defb 044h,00fh,07bh			; 4 tiles, 2 bitplanes, cell 3/27
	defw tiles_zanzibar_2f_17b
	defb 081h,00fh,07fh			; 1 tiles, 3 bitplanes, cell 3/31
	defw tiles_zanzibar_2f_17f
	defb 047h,001h,001h			; 7 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_2f_081
	defb 001h,000h,010h			; 1 tiles, 1 bitplane, cell 0/16
	defw tiles_zanzibar_2f_090
	defb 054h,001h,011h			; 20 tiles, 2 bitplanes, cell 0/17
	defw tiles_zanzibar_2f_091
	defb 092h,00dh,025h			; 18 tiles, 3 bitplanes, cell 1/5
	defw tiles_zanzibar_2f_0a5
	defb 041h,006h,037h			; 1 tiles, 2 bitplanes, cell 1/23
	defw tiles_zanzibar_2f_0b7
	defb 084h,00dh,038h			; 4 tiles, 3 bitplanes, cell 1/24
	defw tiles_zanzibar_2f_0b8
	defb 041h,007h,03ch			; 1 tiles, 2 bitplanes, cell 1/28
	defw tiles_zanzibar_2f_0bc
	defb 083h,00dh,03dh			; 3 tiles, 3 bitplanes, cell 1/29
	defw tiles_zanzibar_2f_0bd
	defb 0ffh
; A306h. Tile list: slot 3 of zanzibar_2f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_2f_slot_3:
	defb 056h,001h,081h			; 22 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_2f_181
	defb 041h,008h,097h			; 1 tiles, 2 bitplanes, cell 4/23
	defw tiles_zanzibar_2f_197
	defb 081h,001h,098h			; 1 tiles, 3 bitplanes, cell 4/24
	defw tiles_zanzibar_2f_198
	defb 041h,001h,099h			; 1 tiles, 2 bitplanes, cell 4/25
	defw tiles_zanzibar_2f_199
	defb 001h,005h,0a0h			; 1 tiles, 1 bitplane, cell 5/0
	defw tiles_zanzibar_2f_1a0
	defb 006h,017h,0a1h			; 6 tiles, 1 bitplane, cell 5/1
	defw tiles_zanzibar_2f_1a1
	defb 048h,004h,0a7h			; 8 tiles, 2 bitplanes, cell 5/7
	defw tiles_zanzibar_2f_1a7
	defb 083h,001h,0b0h			; 3 tiles, 3 bitplanes, cell 5/16
	defw tiles_zanzibar_2f_1b0
	defb 044h,00eh,0c0h			; 4 tiles, 2 bitplanes, cell 6/0
	defw tiles_zanzibar_2f_1c0
	defb 086h,010h,0c4h			; 6 tiles, 3 bitplanes, cell 6/4
	defw tiles_zanzibar_2f_1c4
	defb 090h,00dh,0d0h			; 16 tiles, 3 bitplanes, cell 6/16
	defw tiles_zanzibar_2f_1d0
	defb 055h,001h,0e5h			; 21 tiles, 2 bitplanes, cell 7/5
	defw tiles_zanzibar_2f_0e5
	defb 045h,004h,0fah			; 5 tiles, 2 bitplanes, cell 7/26
	defw tiles_zanzibar_2f_0fa
	defb 0ffh
; A348h. Tile list: slot 4 of zanzibar_2f. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_2f_slot_4:
	defb 006h,017h,020h			; 6 tiles, 1 bitplane, cell 1/0
	defw tiles_zanzibar_2f_220
	defb 042h,004h,026h			; 2 tiles, 2 bitplanes, cell 1/6
	defw tiles_zanzibar_2f_226
	defb 041h,009h,028h			; 1 tiles, 2 bitplanes, cell 1/8
	defw tiles_zanzibar_2f_228
	defb 042h,013h,029h			; 2 tiles, 2 bitplanes, cell 1/9
	defw tiles_zanzibar_2f_229
	defb 042h,008h,02bh			; 2 tiles, 2 bitplanes, cell 1/11
	defw tiles_zanzibar_2f_22b
	defb 085h,001h,030h			; 5 tiles, 3 bitplanes, cell 1/16
	defw tiles_zanzibar_2f_230
	defb 056h,001h,001h			; 22 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_2f_181
	defb 041h,008h,017h			; 1 tiles, 2 bitplanes, cell 0/23
	defw tiles_zanzibar_2f_197
	defb 081h,001h,018h			; 1 tiles, 3 bitplanes, cell 0/24
	defw tiles_zanzibar_2f_198
	defb 041h,001h,019h			; 1 tiles, 2 bitplanes, cell 0/25
	defw tiles_zanzibar_2f_199
	defb 056h,001h,065h			; 22 tiles, 2 bitplanes, cell 3/5
	defw tiles_zanzibar_2f_165
	defb 044h,00fh,07bh			; 4 tiles, 2 bitplanes, cell 3/27
	defw tiles_zanzibar_2f_17b
	defb 081h,00fh,07fh			; 1 tiles, 3 bitplanes, cell 3/31
	defw tiles_zanzibar_2f_17f
	defb 044h,00eh,040h			; 4 tiles, 2 bitplanes, cell 2/0
	defw tiles_zanzibar_2f_1c0
	defb 086h,010h,044h			; 6 tiles, 3 bitplanes, cell 2/4
	defw tiles_zanzibar_2f_1c4
	defb 090h,00dh,050h			; 16 tiles, 3 bitplanes, cell 2/16
	defw tiles_zanzibar_2f_1d0
	defb 081h,001h,0e2h			; 1 tiles, 3 bitplanes, cell 7/2
	defw tiles_zanzibar_2f_2e2
	defb 044h,008h,081h			; 4 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_2f_281
	defb 042h,001h,085h			; 2 tiles, 2 bitplanes, cell 4/5
	defw tiles_zanzibar_2f_285
	defb 001h,000h,090h			; 1 tiles, 1 bitplane, cell 4/16
	defw tiles_zanzibar_2f_090
	defb 054h,001h,091h			; 20 tiles, 2 bitplanes, cell 4/17
	defw tiles_zanzibar_2f_091
	defb 092h,00dh,0a5h			; 18 tiles, 3 bitplanes, cell 5/5
	defw tiles_zanzibar_2f_0a5
	defb 041h,006h,0b7h			; 1 tiles, 2 bitplanes, cell 5/23
	defw tiles_zanzibar_2f_0b7
	defb 084h,00dh,0b8h			; 4 tiles, 3 bitplanes, cell 5/24
	defw tiles_zanzibar_2f_0b8
	defb 041h,007h,0bch			; 1 tiles, 2 bitplanes, cell 5/28
	defw tiles_zanzibar_2f_0bc
	defb 083h,00dh,0bdh			; 3 tiles, 3 bitplanes, cell 5/29
	defw tiles_zanzibar_2f_0bd
	defb 051h,001h,0c0h			; 17 tiles, 2 bitplanes, cell 6/0
	defw tiles_zanzibar_2f_140
	defb 044h,00fh,0d1h			; 4 tiles, 2 bitplanes, cell 6/17
	defw tiles_zanzibar_2f_151
	defb 081h,00fh,0d5h			; 1 tiles, 3 bitplanes, cell 6/21
	defw tiles_zanzibar_2f_155
	defb 056h,001h,0e5h			; 22 tiles, 2 bitplanes, cell 7/5
	defw tiles_zanzibar_2f_165
	defb 044h,00fh,0fbh			; 4 tiles, 2 bitplanes, cell 7/27
	defw tiles_zanzibar_2f_17b
	defb 081h,00fh,0ffh			; 1 tiles, 3 bitplanes, cell 7/31
	defw tiles_zanzibar_2f_17f
	defb 044h,00eh,0d6h			; 4 tiles, 2 bitplanes, cell 6/22
	defw tiles_zanzibar_2f_1c0
	defb 086h,010h,0dah			; 6 tiles, 3 bitplanes, cell 6/26
	defw tiles_zanzibar_2f_1c4
	defb 042h,008h,0e0h			; 2 tiles, 2 bitplanes, cell 7/0
	defw tiles_zanzibar_2f_22b
	defb 0ffh
; A3F8h. Tile list: record 10 of tower_rear. 5-byte records (flags and tile count,
; color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_record_10:
	defb 086h,042h,0eah			; 6 tiles, 3 bitplanes, cell 7/10
	defw tiles_zanzibar_2f_079
	defb 0ffh
; A3FEh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_001:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ddh,099h			; tile 00h
	defb 0ffh,0ffh,0ddh,099h,0ddh,099h,0ffh,0ffh
	defb 0ddh,099h,0cch,000h,0ddh,099h,0ddh,099h			; tile 01h
	defb 0ddh,099h,0ddh,099h,0ddh,099h,0ddh,099h
	defb 0bbh,0bbh,055h,011h,0bbh,0bbh,0bbh,0bbh			; tile 02h
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh
	defb 0b9h,0b9h,0b0h,030h,0f9h,0b9h,0d9h,099h			; tile 03h
	defb 0d9h,099h,0d9h,099h,0ddh,099h,0ddh,099h
	defb 0ddh,099h,00ch,000h,09dh,099h,0bdh,0b9h			; tile 04h
	defb 0bdh,0b9h,0b9h,0b9h,0bbh,0bbh,0bbh,0bbh
; A44Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_009:
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0bfh,0ddh,099h			; tile 00h
	defb 0dfh,09fh,0ddh,099h,0ddh,099h,0ddh,099h
; A45Eh. 13 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_00a:
	defb 0ddh,099h,000h,0cch,000h,000h,0ddh,099h			; tile 00h
	defb 000h,099h,0bbh,066h,099h,0bbh,066h,099h
	defb 0bbh,066h,09dh,0b9h,060h,09dh,0b9h,060h
	defb 0ddh,099h,000h,0cch,000h,000h,0ddh,099h			; tile 01h
	defb 000h,099h,0bbh,066h,099h,0bbh,066h,099h
	defb 0bbh,066h,0d9h,09bh,006h,0d9h,09bh,006h
	defb 0ddh,099h,000h,0cch,000h,000h,0ddh,099h			; tile 02h
	defb 000h,0d9h,09bh,006h,0d9h,09bh,006h,0d9h
	defb 09bh,006h,0d9h,09bh,006h,0d9h,09bh,006h
	defb 0ddh,099h,000h,0cch,000h,000h,0ddh,099h			; tile 03h
	defb 000h,09dh,0b9h,060h,09dh,0b9h,060h,09dh
	defb 0b9h,060h,09dh,0b9h,060h,09dh,0b9h,060h
	defb 09dh,0b9h,060h,08ch,020h,060h,09dh,0b9h			; tile 04h
	defb 060h,09dh,0b9h,060h,09dh,0b9h,060h,09dh
	defb 0b9h,060h,09dh,0b9h,060h,09dh,0b9h,060h
	defb 0d9h,09bh,006h,0c0h,002h,006h,0d9h,09bh			; tile 05h
	defb 006h,0d9h,09bh,006h,0d9h,09bh,006h,0d9h
	defb 09bh,006h,0d9h,09bh,006h,0d9h,09bh,006h
	defb 0ddh,099h,000h,0cch,000h,000h,0ddh,099h			; tile 06h
	defb 000h,099h,0bbh,066h,099h,0bbh,066h,099h
	defb 0bbh,066h,0ddh,099h,000h,0ddh,099h,000h
	defb 09dh,0b9h,060h,08ch,020h,060h,09dh,0b9h			; tile 07h
	defb 060h,09dh,0b9h,060h,09dh,0b9h,060h,09dh
	defb 0b9h,060h,0ddh,099h,000h,0ddh,099h,000h
	defb 0d9h,09bh,006h,0c0h,002h,006h,0d9h,09bh			; tile 08h
	defb 006h,0d9h,09bh,006h,0d9h,09bh,006h,0d9h
	defb 09bh,006h,0ddh,099h,000h,0ddh,099h,000h
	defb 0bbh,0bbh,000h,011h,011h,000h,0bbh,0bbh			; tile 09h
	defb 000h,0bbh,0ddh,066h,0bbh,0ddh,066h,0bbh
	defb 0ddh,066h,0bbh,0bbh,000h,0bbh,0bbh,000h
	defb 0bbh,0dbh,060h,033h,053h,060h,0bbh,0dbh			; tile 0Ah
	defb 060h,0bbh,0dbh,060h,0bbh,0dbh,060h,0bbh
	defb 0dbh,060h,0bbh,0dbh,060h,0bbh,0dbh,060h
	defb 0d9h,09bh,006h,0c8h,002h,006h,0d9h,09bh			; tile 0Bh
	defb 006h,099h,0bbh,066h,099h,0bbh,066h,099h
	defb 0bbh,066h,0ddh,099h,000h,0ddh,099h,000h
	defb 09dh,0b9h,060h,08ch,020h,060h,09dh,0b9h			; tile 0Ch
	defb 060h,099h,0bbh,066h,099h,0bbh,066h,099h
	defb 0bbh,066h,0ddh,099h,000h,0ddh,099h,000h
; A596h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_01b:
	defb 0f5h,0f7h,004h,0f5h,0f7h,004h,0f5h,0f7h			; tile 00h
	defb 004h,0d5h,097h,004h,0f5h,0f7h,004h,0d5h
	defb 097h,004h,0d5h,097h,004h,0f5h,0f7h,004h
	defb 0d7h,097h,007h,0c4h,007h,004h,0d3h,094h			; tile 01h
	defb 000h,0d9h,099h,000h,0d9h,099h,000h,0dfh
	defb 099h,000h,0dfh,099h,000h,0dbh,09dh,000h
	defb 0d8h,09fh,000h,0cfh,00fh,000h,0dfh,09fh			; tile 02h
	defb 000h,0dfh,09bh,000h,0dfh,09bh,000h,0dfh
	defb 09ah,002h,0d8h,099h,000h,0d9h,099h,000h
	defb 0dbh,0fbh,0c0h,015h,0f1h,000h,0fbh,01bh			; tile 03h
	defb 000h,0fbh,0fbh,000h,0dbh,09bh,000h,0dbh
	defb 09bh,000h,0dbh,09bh,000h,09bh,0dbh,000h
; A5F6h. 14 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_01f:
	defb 03bh,0dbh,0f5h,0f1h,0fbh,0dbh,0fbh,0dbh			; tile 00h
	defb 0fbh,0dbh,0fbh,01bh,01bh,09bh,09bh,09bh
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,099h,099h			; tile 01h
	defb 0ffh,0ffh,0ffh,000h,000h,040h,040h,040h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ddh,099h			; tile 02h
	defb 0ffh,0ffh,0ffh,000h,000h,040h,040h,040h
	defb 000h,0ffh,0ffh,0ffh,0fbh,0fdh,0dbh,09dh			; tile 03h
	defb 0fdh,0f9h,0ffh,000h,000h,044h,044h,044h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ddh,099h			; tile 04h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 05h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h
	defb 008h,0f4h,0f9h,0fdh,0f9h,0fdh,0f9h,0fdh			; tile 06h
	defb 0f9h,0fdh,0f9h,004h,000h,044h,040h,044h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 07h
	defb 0ffh,0ffh,0ffh,000h,000h,040h,040h,040h
	defb 001h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh			; tile 08h
	defb 0ffh,0fdh,0ffh,001h,001h,009h,009h,009h
	defb 0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh			; tile 09h
	defb 0ffh,0fbh,0ffh,0f8h,0f8h,0f9h,0f9h,0f9h
	defb 03fh,0dfh,0ffh,0ffh,0ffh,0dfh,0ffh,0dfh			; tile 0Ah
	defb 0ffh,0dfh,0ffh,01fh,01fh,09fh,09fh,09fh
	defb 080h,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0b9h			; tile 0Bh
	defb 0ffh,0bfh,0ffh,080h,080h,090h,090h,090h
	defb 003h,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,09fh			; tile 0Ch
	defb 0ffh,0ffh,0ffh,003h,003h,013h,013h,013h
	defb 0d7h,09bh,037h,03bh,0b7h,0bbh,0b7h,0bbh			; tile 0Dh
	defb 0b7h,0bbh,0b7h,0bbh,0b7h,0bbh,0b7h,0bbh
; A6D6h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_02d:
	defb 0d5h,097h,004h,0c5h,007h,004h,0d5h,097h			; tile 00h
	defb 004h,0d5h,097h,004h,0d5h,097h,004h,0d5h
	defb 097h,004h,0d5h,097h,004h,0d5h,097h,004h
; A6EEh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_02e:
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 03fh,0dfh,0bfh,05fh,03fh,05fh,0bfh,0dfh			; tile 01h
	defb 0bfh,0dfh,0bfh,0dfh,0bfh,0dfh,0bfh,0dfh
; A70Eh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_030:
	defb 03fh,05fh,03fh,05fh,03fh,05fh,03fh,05fh			; tile 00h
	defb 03fh,05fh,03fh,05fh,03fh,05fh,03fh,05fh
	defb 0f3h,0f5h,0f3h,0f5h,0f3h,0f5h,0f3h,0f5h			; tile 01h
	defb 0f3h,0f5h,0f3h,0f5h,0f3h,0f5h,0f3h,0f5h
; A72Eh. 28 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_032:
	defb 05bh,07bh,040h,055h,071h,040h,05bh,07bh			; tile 00h
	defb 040h,05bh,07bh,040h,05bh,07bh,040h,05bh
	defb 07bh,040h,05bh,07bh,040h,05bh,07bh,040h
	defb 07fh,07fh,07fh,040h,07fh,040h,05fh,060h			; tile 01h
	defb 040h,05fh,07fh,040h,05eh,07ah,040h,05eh
	defb 07ah,040h,05eh,07ah,040h,05fh,07fh,040h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 02h
	defb 000h,0ffh,0ffh,000h,0ddh,099h,000h,0ddh
	defb 099h,000h,0ddh,099h,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 03h
	defb 000h,0f9h,0f9h,000h,0dbh,09dh,000h,0dbh
	defb 09dh,000h,0dbh,09dh,000h,0ffh,0f9h,000h
	defb 0fdh,0ffh,0fch,005h,0ffh,004h,0fdh,007h			; tile 04h
	defb 004h,0f5h,0f7h,004h,0d5h,097h,004h,0d5h
	defb 097h,004h,0d5h,097h,004h,0f5h,0f7h,004h
	defb 058h,077h,040h,05fh,07fh,040h,05fh,07fh			; tile 05h
	defb 040h,05eh,07ah,040h,05fh,07fh,040h,05fh
	defb 070h,040h,050h,074h,040h,054h,074h,040h
	defb 005h,0f7h,004h,0f5h,0f7h,004h,0f5h,0f7h			; tile 06h
	defb 004h,0d5h,097h,004h,0f5h,0f7h,004h,0e5h
	defb 007h,004h,005h,007h,004h,005h,007h,004h
	defb 0ffh,0ffh,07fh,0c0h,0ffh,040h,0bfh,0c0h			; tile 07h
	defb 000h,09fh,09fh,000h,09fh,09fh,000h,0bfh
	defb 0dfh,000h,0bfh,0dfh,000h,0ffh,0dfh,040h
	defb 0ffh,0ffh,0ffh,004h,0f5h,004h,0f1h,004h			; tile 08h
	defb 000h,0f9h,0fdh,000h,0f9h,0fdh,000h,0f9h
	defb 0fdh,000h,0f9h,0fdh,000h,0f9h,0fdh,000h
	defb 0fdh,0ffh,0fch,001h,0ffh,000h,0ffh,001h			; tile 09h
	defb 000h,0ffh,0ffh,000h,0fdh,0f9h,000h,0fdh
	defb 0f9h,000h,0fdh,0f9h,000h,0f9h,0fdh,000h
	defb 0c0h,0ffh,040h,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Ah
	defb 000h,09fh,0dfh,000h,09fh,0dfh,000h,0ffh
	defb 0c0h,040h,0c0h,090h,000h,0d0h,090h,000h
	defb 0f7h,0f7h,007h,0f4h,0f7h,004h,0f5h,0f6h			; tile 0Bh
	defb 004h,0f5h,0f7h,004h,0f5h,0f7h,004h,0f5h
	defb 0f7h,004h,0f5h,0f7h,004h,0f5h,0f7h,004h
	defb 0f7h,0f7h,007h,0f4h,0f7h,004h,0f3h,0f4h			; tile 0Ch
	defb 000h,0f9h,0f9h,000h,0f9h,0f9h,000h,0ffh
	defb 0f9h,000h,0ffh,0f9h,000h,0fbh,0fdh,000h
	defb 0dfh,0ffh,0c0h,01fh,0ffh,000h,0ffh,01fh			; tile 0Dh
	defb 000h,0ffh,0ffh,000h,0dfh,09fh,000h,0dfh
	defb 09fh,000h,0dfh,09fh,000h,09fh,0dfh,000h
	defb 05bh,01fh,008h,0dbh,01fh,008h,05bh,01fh			; tile 0Eh
	defb 008h,05bh,01fh,008h,0dbh,09fh,008h,0dbh
	defb 09fh,008h,0dbh,09fh,008h,0dbh,09fh,008h
	defb 05bh,07bh,050h,055h,061h,040h,05bh,07bh			; tile 0Fh
	defb 040h,05bh,07bh,040h,05bh,07bh,040h,05bh
	defb 07bh,040h,05bh,07bh,040h,05bh,07bh,040h
	defb 05bh,01fh,018h,0cbh,01fh,008h,05bh,01fh			; tile 10h
	defb 008h,05bh,01fh,008h,0dbh,09fh,008h,0dbh
	defb 09fh,008h,0dbh,09fh,008h,0dbh,09fh,008h
	defb 0ffh,0ffh,07fh,0c0h,0ffh,040h,0bfh,0c0h			; tile 11h
	defb 000h,09fh,09fh,000h,09bh,09bh,000h,0fbh
	defb 09bh,000h,0fbh,09bh,000h,0bfh,0dfh,000h
	defb 0fbh,0ffh,0f8h,003h,0ffh,000h,0ffh,003h			; tile 12h
	defb 000h,0ffh,0ffh,000h,0dfh,09bh,000h,0dfh
	defb 09bh,000h,0dfh,09bh,000h,0fbh,0ffh,000h
	defb 0b7h,0bbh,000h,037h,03bh,000h,0b7h,0bbh			; tile 13h
	defb 000h,0b7h,0bbh,000h,0dbh,09fh,008h,0dbh
	defb 09fh,008h,0dbh,09fh,008h,0dbh,09fh,008h
	defb 07fh,07fh,07fh,040h,07fh,040h,05fh,060h			; tile 14h
	defb 040h,05fh,07fh,040h,05ch,07eh,042h,05ch
	defb 07eh,042h,05eh,07ch,040h,05fh,07fh,040h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 15h
	defb 000h,0ffh,0ffh,000h,099h,0ddh,044h,099h
	defb 0ddh,044h,0ddh,099h,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 16h
	defb 000h,0f9h,0f9h,000h,09bh,0ddh,040h,09bh
	defb 0ddh,040h,0dbh,09dh,000h,0ffh,0f9h,000h
	defb 0fdh,0ffh,0fch,005h,0ffh,004h,0fdh,007h			; tile 17h
	defb 004h,0fdh,0ffh,004h,09dh,0dfh,044h,09dh
	defb 0dfh,044h,0ddh,09fh,004h,0fdh,0ffh,004h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 18h
	defb 000h,0ffh,0ffh,000h,0bbh,0bbh,000h,0bbh
	defb 0bbh,000h,0bbh,0bbh,000h,0ffh,0ffh,000h
	defb 0fch,0ffh,004h,0ffh,0ffh,000h,0ffh,0ffh			; tile 19h
	defb 000h,0ffh,0fbh,000h,0fbh,0ffh,000h,0ffh
	defb 0fch,004h,0f8h,0f9h,000h,0f9h,0f9h,000h
	defb 0fdh,0ffh,0fch,005h,0ffh,004h,0fdh,007h			; tile 1Ah
	defb 004h,0f5h,0f7h,004h,0f5h,0f7h,004h,0f5h
	defb 0f7h,004h,0f5h,0f7h,004h,0f5h,0f7h,004h
	defb 005h,0f7h,004h,0f5h,0f7h,004h,0f5h,0f7h			; tile 1Bh
	defb 004h,0f5h,0f7h,004h,0f5h,0f7h,004h,0f5h
	defb 007h,004h,005h,047h,004h,045h,047h,004h
; A9CEh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_04e:
	defb 000h,07fh,03fh,040h,020h,040h,03fh,05fh			; tile 00h
	defb 03fh,05fh,03fh,05fh,03fh,05fh,03fh,05fh
; A9DEh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_04f:
	defb 0c0h,07fh,040h,0dfh,07fh,040h,0dfh,07fh			; tile 00h
	defb 040h,0dfh,07fh,040h,0dfh,07fh,040h,0dfh
	defb 060h,040h,0c0h,060h,040h,0c0h,060h,040h
; A9F6h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_050:
	defb 07fh,07fh,07fh,07fh,07fh,07ch,07ch,07fh			; tile 00h
	defb 07fh,07fh,07fh,07fh,07fh,07fh,0ffh,000h
	defb 0ffh,0feh,0ffh,0feh,0ffh,07eh,07fh,0feh			; tile 01h
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,0ffh,000h
; AA16h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_052:
	defb 07fh,000h,000h,07fh,000h,000h,0ffh,0ffh			; tile 00h
	defb 0aah,0aah,080h,080h,080h,080h,0ffh,0ffh
	defb 0fch,000h,000h,0fch,001h,001h,0ffh,0ffh			; tile 01h
	defb 0aah,0aah,002h,002h,002h,002h,0ffh,0ffh
; AA36h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_054:
	defb 0ffh,037h,0feh,080h,07eh,083h,080h,0feh			; tile 00h
	defb 083h,080h,07eh,083h,080h,0feh,083h,080h
	defb 0feh,083h,080h,0feh,083h,080h,0feh,083h
	defb 0ffh,07fh,0feh,001h,0ffh,080h,001h,0ffh			; tile 01h
	defb 080h,001h,0c7h,0b8h,001h,0ffh,080h,001h
	defb 0d7h,0a8h,001h,0d7h,0a8h,001h,0ffh,080h
	defb 080h,0feh,083h,080h,0feh,083h,080h,0feh			; tile 02h
	defb 083h,080h,0feh,083h,080h,0feh,083h,080h
	defb 0feh,083h,080h,0feh,083h,002h,000h,0fdh
	defb 001h,0ffh,080h,001h,0ffh,080h,001h,0ffh			; tile 03h
	defb 080h,001h,0ffh,080h,001h,0ffh,080h,001h
	defb 0ffh,080h,001h,0ffh,080h,081h,001h,07eh
; AA96h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_058:
	defb 0ffh,0ffh,00fh,0ffh,01eh,0ffh,03ch,0ffh			; tile 00h
	defb 078h,0ffh,0ffh,000h,000h,000h,0ffh,0ffh
	defb 0ffh,0ffh,01fh,0ffh,01fh,0ffh,03fh,0ffh			; tile 01h
	defb 07fh,0ffh,0ffh,01fh,01fh,01fh,0ffh,0ffh
	defb 0ffh,0ffh,00fh,0ffh,01fh,0ffh,03fh,0ffh			; tile 02h
	defb 07bh,0ffh,0ffh,003h,003h,003h,0ffh,0ffh
; AAC6h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_05d:
	defb 0ffh,0ffh,000h,0fbh,0ffh,004h,0fah,0ffh			; tile 00h
	defb 004h,0f8h,0ffh,004h,0fch,0ffh,004h,0ffh
	defb 0f8h,000h,0f8h,0f8h,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,000h,040h,0ffh,03fh,040h,0ffh			; tile 01h
	defb 03fh,07fh,0ffh,000h,078h,0ffh,000h,0ffh
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,000h,003h,0ffh,0fch,002h,0ffh			; tile 02h
	defb 0fch,0feh,0ffh,000h,078h,0ffh,000h,0ffh
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,000h,0cfh,0ffh,040h,0deh,0ffh			; tile 03h
	defb 040h,0fch,0ffh,040h,0b8h,0ffh,040h,0ffh
	defb 080h,000h,080h,080h,000h,0ffh,0ffh,000h
; AB26h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_2f_061:
	defb 087h,0c3h,0e1h,0f0h,078h,03ch,01eh,00fh			; tile 00h
; AB2Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_062:
	defb 087h,0ffh,0c3h,000h,0e1h,000h,0f0h,000h			; tile 00h
	defb 078h,000h,03ch,000h,01eh,000h,00fh,000h
; AB3Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_063:
	defb 087h,000h,0c3h,000h,0ffh,01eh,000h,0ffh			; tile 00h
	defb 000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h
; AB4Eh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_064:
	defb 0a0h,01fh,058h,083h,010h,070h,0a1h,010h			; tile 00h
	defb 050h,0a0h,010h,050h,0a8h,010h,040h,0ach
	defb 010h,040h,0aeh,010h,040h,0afh,010h,040h
	defb 003h,0f8h,074h,0c9h,008h,00eh,0ebh,008h			; tile 01h
	defb 00ch,0fbh,008h,00ch,07bh,000h,004h,03bh
	defb 000h,004h,01bh,000h,004h,00bh,000h,004h
	defb 0a7h,010h,050h,083h,010h,070h,0a1h,010h			; tile 02h
	defb 050h,0a0h,010h,050h,0a8h,010h,040h,0ach
	defb 010h,040h,0aeh,010h,040h,0afh,010h,040h
; AB96h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_067:
	defb 08bh,078h,0c9h,038h,0ebh,018h,0fbh,008h			; tile 00h
	defb 07bh,080h,03bh,0c0h,01bh,0e0h,00bh,0f0h
; ABA6h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_068:
	defb 0a7h,0e7h,0b7h,083h,0e3h,093h,0a1h,0e1h			; tile 00h
	defb 0b1h,0bfh,0f0h,0afh,0bfh,0f0h,0afh,0bfh
	defb 0f0h,0afh,0bfh,0f0h,0aeh,0bfh,071h,02dh
	defb 083h,08fh,08bh,0c1h,0cfh,0c9h,0e3h,0efh			; tile 01h
	defb 0ebh,0fbh,007h,0f3h,0fbh,007h,0f3h,0fbh
	defb 007h,0f3h,0fbh,007h,073h,0fbh,087h,0b3h
; ABD6h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_06a:
	defb 0cbh,0b3h,070h,0c9h,0b1h,070h,0cbh,0b3h			; tile 00h
	defb 070h,0cbh,0b3h,070h,0cbh,0b3h,070h,0cbh
	defb 0b3h,070h,0cbh,0b3h,070h,0fbh,0fbh,000h
	defb 0a3h,0bdh,00ch,083h,09dh,00ch,0a3h,0bdh			; tile 01h
	defb 00ch,0a3h,0bdh,00ch,0a3h,0bdh,00ch,0a3h
	defb 0bdh,00ch,0a3h,0bdh,00ch,0bfh,0bfh,000h
	defb 03ch,05fh,02bh,03fh,05fh,02ch,03dh,05dh			; tile 02h
	defb 02eh,03ch,05ch,02fh,03ch,05ch,027h,03ch
	defb 05ch,023h,03eh,05eh,021h,03fh,05fh,020h
	defb 03fh,05fh,028h,03fh,05fh,02ch,03dh,05dh			; tile 03h
	defb 02eh,03ch,05ch,02fh,03ch,05ch,027h,03ch
	defb 05ch,023h,03eh,05eh,021h,03fh,05fh,020h
	defb 03fh,05fh,028h,03fh,05fh,02ch,03dh,05dh			; tile 04h
	defb 02eh,030h,05fh,02fh,030h,05fh,02fh,030h
	defb 05fh,02fh,030h,05fh,02fh,031h,05eh,02eh
	defb 021h,05eh,02eh,031h,04eh,02eh,031h,05eh			; tile 05h
	defb 02eh,031h,05eh,02eh,031h,05eh,02eh,031h
	defb 05eh,02eh,031h,05eh,02eh,03fh,05fh,020h
; AC66h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_018:
	defb 05dh,019h,00ch,080h,01dh,0d9h,04dh,0a9h			; tile 00h
	defb 005h,0b1h,011h,0a9h,001h,0adh,004h,0aah
	defb 03bh,03bh,015h,091h,01bh,0dbh,04bh,0abh			; tile 01h
	defb 003h,0b3h,013h,0abh,001h,0adh,004h,0aah
; AC86h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_01a:
	defb 098h,098h,023h,001h,000h,033h,09ah,099h			; tile 00h
	defb 027h,094h,093h,02fh,08ah,085h,03dh,092h
	defb 08dh,03dh,0aah,095h,075h,04ah,035h,0f5h
; AC9Eh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_079:
	defb 000h,0a0h,05fh,000h,07fh,080h,07fh,080h			; tile 00h
	defb 000h,07fh,080h,000h,0ffh,0ffh,000h,0ffh
	defb 07fh,080h,0ffh,07fh,080h,07fh,000h,0ffh
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 01h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,001h,0feh
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 02h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,000h,0ffh
	defb 07fh,080h,0ffh,07fh,080h,07fh,000h,0ffh
	defb 000h,000h,0feh,000h,0feh,000h,0feh,000h			; tile 03h
	defb 000h,0feh,000h,000h,0feh,0feh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,001h,0feh
	defb 0eeh,07eh,010h,0c6h,07eh,038h,0feh,07eh			; tile 04h
	defb 000h,080h,000h,000h,0feh,07eh,000h,0c6h
	defb 07eh,038h,0eeh,07eh,010h,000h,000h,000h
	defb 0eeh,07eh,07eh,0c6h,07eh,07eh,0feh,07eh			; tile 05h
	defb 07eh,080h,000h,000h,0feh,07eh,07eh,0c6h
	defb 07eh,07eh,0eeh,07eh,07eh,000h,000h,000h
; AD2Eh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_05b:
	defb 0f5h,0f7h,004h,015h,0f7h,0e4h,035h,0f7h			; tile 00h
	defb 0c4h,075h,0f7h,084h,0f5h,0f7h,004h,0f5h
	defb 007h,004h,005h,007h,004h,0f5h,0f7h,004h
	defb 0dfh,0ffh,040h,0dfh,0ffh,040h,0deh,0ffh			; tile 01h
	defb 041h,0dch,0ffh,043h,0d8h,0ffh,047h,0dfh
	defb 0f0h,040h,0d0h,0f0h,040h,0dfh,0ffh,040h
; AD5Eh. 7 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_081:
	defb 0ffh,0ffh,098h,008h,098h,018h,07fh,080h			; tile 00h
	defb 080h,000h,067h,090h,067h,080h,080h,000h
	defb 0ffh,0ffh,066h,022h,0cch,044h,0bbh,044h			; tile 01h
	defb 022h,000h,0bbh,066h,077h,0cch,044h,000h
	defb 0ffh,0ffh,018h,008h,018h,018h,0ffh,000h			; tile 02h
	defb 000h,000h,0e7h,010h,0e7h,000h,000h,000h
	defb 07fh,080h,067h,090h,067h,080h,07fh,080h			; tile 03h
	defb 07fh,080h,067h,090h,067h,080h,07fh,080h
	defb 0ffh,000h,0e7h,010h,0e7h,000h,0ffh,000h			; tile 04h
	defb 0ffh,000h,0e7h,010h,0e7h,000h,0ffh,000h
	defb 0ddh,022h,0bbh,066h,077h,0cch,0bbh,044h			; tile 05h
	defb 0ddh,022h,0bbh,066h,077h,0cch,0ffh,000h
	defb 0ddh,022h,0bbh,066h,077h,0cch,0bbh,044h			; tile 06h
	defb 0ddh,022h,0bbh,066h,077h,0cch,0ffh,0ffh
; ADCEh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_2f_090:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
; ADD6h. 20 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_091:
	defb 008h,0f4h,0f9h,0fdh,0f9h,0fdh,089h,00dh			; tile 00h
	defb 0f9h,0fdh,0f8h,004h,001h,045h,041h,045h
	defb 03bh,025h,03bh,001h,0ffh,001h,0fbh,0c5h			; tile 01h
	defb 0fbh,0e1h,01fh,011h,01fh,001h,03fh,009h
	defb 0b8h,048h,0bfh,007h,0ffh,000h,0bfh,047h			; tile 02h
	defb 0bfh,00fh,0f0h,010h,0f0h,000h,0f8h,020h
	defb 000h,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 03h
	defb 0ffh,0ffh,000h,000h,022h,000h,022h,022h
	defb 07fh,01dh,0f7h,035h,0e7h,065h,0c7h,0c5h			; tile 04h
	defb 087h,085h,007h,005h,007h,005h,007h,007h
	defb 000h,000h,080h,000h,0c0h,000h,0e0h,080h			; tile 05h
	defb 0f0h,0c0h,078h,060h,03ch,030h,01eh,018h
	defb 000h,000h,000h,000h,001h,000h,003h,000h			; tile 06h
	defb 007h,001h,00fh,003h,01eh,006h,03ch,00ch
	defb 0fch,070h,0feh,078h,0efh,06ch,0e7h,066h			; tile 07h
	defb 0e3h,063h,0e1h,061h,0e0h,060h,0e0h,0e0h
	defb 000h,000h,000h,000h,000h,000h,080h,000h			; tile 08h
	defb 0c0h,000h,0e0h,080h,0f0h,0c0h,078h,060h
	defb 000h,000h,001h,000h,003h,000h,007h,001h			; tile 09h
	defb 00fh,003h,01eh,006h,03ch,00ch,078h,018h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,003h,000h			; tile 0Ah
	defb 0ffh,0ffh,0ffh,000h,000h,040h,040h,040h
	defb 000h,0ffh,0ffh,0ffh,0bfh,03fh,060h,060h			; tile 0Bh
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 0Ch
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h
	defb 008h,0f4h,0f9h,0fdh,0f9h,0fdh,009h,00dh			; tile 0Dh
	defb 0f9h,0fdh,0f8h,004h,001h,045h,041h,045h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,040h			; tile 0Eh
	defb 0ffh,0ffh,0ffh,000h,000h,040h,040h,040h
	defb 000h,0ffh,0ffh,0ffh,0fdh,0fch,006h,006h			; tile 0Fh
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h
	defb 00fh,00ch,007h,006h,003h,003h,001h,001h			; tile 10h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0f0h,030h,0e0h,060h,0c0h,0c0h,080h,080h			; tile 11h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,060h,060h			; tile 12h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,00dh,00ch			; tile 13h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h
; AF16h. 18 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_0a5:
	defb 01bh,0ffh,0ech,0fbh,0ffh,00ch,09bh,01fh			; tile 00h
	defb 0ech,0dbh,01fh,0ech,0fbh,0ffh,00ch,0fbh
	defb 01fh,0ech,01bh,01fh,0ech,01bh,01fh,0ech
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 02h
	defb 0ffh,0ffh,0ffh,000h,006h,000h,0ffh,00dh
	defb 001h,0feh,01bh,003h,0fch,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 03h
	defb 0ffh,0ffh,0ffh,000h,0c0h,0c0h,03fh,080h
	defb 080h,07fh,000h,000h,0ffh,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,004h,0f5h,0ffh,0f1h,004h			; tile 04h
	defb 0ffh,0f9h,0fdh,006h,009h,00dh,0f6h,009h
	defb 00dh,0f6h,009h,00dh,0f6h,0f9h,0fdh,006h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 05h
	defb 0ffh,0ffh,0ffh,000h,0c0h,040h,0bfh,0c0h
	defb 040h,0bfh,0c0h,040h,0bfh,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 06h
	defb 0ffh,0ffh,0ffh,000h,006h,006h,0f9h,003h
	defb 003h,0fch,001h,001h,0feh,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 07h
	defb 0ffh,0ffh,0ffh,000h,0c0h,000h,0ffh,060h
	defb 000h,0ffh,0b0h,080h,07fh,0ffh,0ffh,000h
	defb 0fbh,0ffh,0fch,00bh,0ffh,0fch,0fbh,00fh			; tile 08h
	defb 0fch,0fbh,0ffh,00ch,01bh,01fh,0ech,01bh
	defb 01fh,0ech,01bh,01fh,0ech,0fbh,0ffh,00ch
	defb 07fh,07fh,0ffh,040h,07fh,0ffh,05fh,060h			; tile 09h
	defb 0ffh,05fh,07fh,0e0h,050h,070h,0efh,050h
	defb 070h,0efh,050h,070h,0efh,05fh,07fh,0e0h
	defb 050h,07fh,0efh,05fh,07fh,0e0h,051h,070h			; tile 0Ah
	defb 0efh,053h,070h,0efh,05fh,07fh,0e0h,057h
	defb 070h,0efh,058h,078h,0e7h,05ch,07ch,0e3h
	defb 007h,087h,000h,003h,083h,000h,001h,081h			; tile 0Bh
	defb 000h,006h,086h,000h,085h,076h,000h,081h
	defb 077h,000h,0a3h,057h,000h,087h,057h,020h
	defb 0e1h,0e1h,000h,0a1h,0a9h,000h,021h,021h			; tile 0Ch
	defb 008h,061h,061h,000h,0e1h,0fdh,000h,061h
	defb 0fdh,000h,0a1h,0fdh,000h,0e1h,0fdh,000h
	defb 087h,077h,000h,083h,077h,000h,081h,077h			; tile 0Dh
	defb 000h,086h,077h,000h,085h,076h,000h,081h
	defb 077h,000h,0a3h,057h,000h,087h,057h,020h
	defb 0e1h,0fdh,000h,0a9h,0f5h,000h,021h,0f5h			; tile 0Eh
	defb 008h,061h,0fdh,000h,0e1h,0fdh,000h,061h
	defb 0fdh,000h,0a1h,0fdh,000h,0e1h,0fdh,000h
	defb 00fh,0f0h,000h,000h,04fh,000h,000h,00fh			; tile 0Fh
	defb 040h,000h,000h,000h,099h,09fh,000h,0c3h
	defb 0cfh,000h,0efh,0e7h,000h,0f3h,0ffh,000h
	defb 0ffh,000h,000h,040h,0bfh,000h,000h,0bfh			; tile 10h
	defb 040h,000h,000h,000h,099h,0ffh,000h,0c3h
	defb 0ffh,000h,0efh,0f7h,000h,0f3h,0ffh,000h
	defb 099h,09fh,000h,0ffh,0ffh,000h,004h,00bh			; tile 11h
	defb 000h,000h,00bh,004h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h
; B0C6h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_0b7:
	defb 099h,0ffh,0ffh,0ffh,004h,0fbh,000h,0fbh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
; B0D6h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_0b8:
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 00h
	defb 0ffh,0ffh,0ffh,000h,004h,085h,000h,081h
	defb 077h,000h,083h,077h,000h,087h,087h,020h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,0ffh,000h,0e1h,0e1h,000h,061h
	defb 0fdh,000h,0a1h,0fdh,000h,0e1h,0e1h,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 02h
	defb 0ffh,0ffh,0ffh,000h,004h,085h,000h,081h
	defb 077h,000h,083h,077h,000h,087h,087h,020h
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 03h
	defb 000h,006h,086h,000h,0ffh,0ffh,000h,0ffh
	defb 000h,0ffh,000h,040h,0ffh,040h,040h,0bfh
; B136h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_0bc:
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,061h			; tile 00h
	defb 0ffh,0ffh,000h,0ffh,000h,000h,000h,000h
; B146h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_0bd:
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 00h
	defb 000h,006h,086h,000h,0ffh,0ffh,000h,0ffh
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 008h,0f4h,0ffh,0f9h,0fdh,006h,0f9h,0fdh			; tile 01h
	defb 006h,061h,065h,006h,0f9h,0fdh,006h,0f8h
	defb 004h,0ffh,001h,045h,0feh,041h,045h,0beh
	defb 0fbh,0fbh,0fbh,004h,0f5h,0ffh,0f1h,004h			; tile 02h
	defb 0ffh,0f9h,0fdh,006h,0e1h,0e5h,006h,061h
	defb 0fdh,006h,0a1h,0fdh,006h,0e1h,0e5h,006h
; B18Eh. 17 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_0c0:
	defb 01fh,006h,01fh,006h,01fh,006h,08fh,083h			; tile 00h
	defb 08fh,083h,08fh,083h,0c7h,0c1h,0c7h,0c1h
	defb 0c7h,0c1h,0e3h,0e0h,0e3h,0e0h,0e3h,0e0h			; tile 01h
	defb 091h,090h,091h,090h,011h,010h,0d8h,0c8h
	defb 0dfh,0c7h,05fh,047h,01fh,007h,01fh,007h			; tile 02h
	defb 05fh,047h,0dfh,0c7h,0dfh,0c7h,0dfh,0c7h
	defb 0efh,053h,0efh,041h,0ffh,040h,0f7h,028h			; tile 03h
	defb 0f7h,021h,0ffh,023h,0ffh,093h,0ffh,091h
	defb 000h,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 04h
	defb 0ffh,0ffh,0c0h,0c0h,080h,080h,000h,000h
	defb 000h,000h,080h,000h,0c0h,000h,0e0h,080h			; tile 05h
	defb 0f0h,0c0h,0f8h,0e0h,0bch,0b0h,0deh,0d8h
	defb 0cfh,0cch,0c7h,0c6h,0e3h,063h,0e1h,061h			; tile 06h
	defb 0e0h,060h,0f0h,0b0h,0f0h,0b0h,0f0h,0b0h
	defb 0f8h,058h,0f8h,058h,0f8h,058h,0fch,02ch			; tile 07h
	defb 0fch,02ch,0fch,02ch,0feh,096h,0feh,096h
	defb 0dfh,0c7h,0dfh,0c7h,0dfh,0c7h,05fh,047h			; tile 08h
	defb 01dh,005h,01ch,004h,05ch,044h,0deh,0c6h
	defb 0fbh,0f9h,08bh,089h,0c3h,0c1h,0e3h,0e0h			; tile 09h
	defb 0cbh,0c8h,09bh,098h,03bh,038h,03bh,038h
	defb 0cch,0cch,08ch,08ch,0ech,0e4h,0aeh,0a6h			; tile 0Ah
	defb 08eh,086h,0ceh,0c6h,0afh,0a7h,0efh,0e7h
	defb 0e7h,0e1h,0e7h,0e1h,0f3h,0f0h,0f3h,0f0h			; tile 0Bh
	defb 0d3h,0d0h,0d9h,0d8h,0d9h,0d8h,0c9h,0c8h
	defb 0c7h,0c1h,0e3h,0e0h,0e3h,0e0h,0e3h,0e0h			; tile 0Ch
	defb 0f1h,0f0h,0f1h,0f0h,0f1h,0f0h,0f8h,0f8h
	defb 0feh,096h,0ffh,0cbh,0ffh,0cbh,0ffh,0cbh			; tile 0Dh
	defb 0ffh,065h,0ffh,065h,0ffh,065h,0ffh,032h
	defb 0ffh,094h,0ffh,0cah,0ffh,0cbh,0ffh,0cbh			; tile 0Eh
	defb 0ffh,065h,0ffh,065h,0ffh,065h,0ffh,032h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 0Fh
	defb 080h,080h,081h,080h,081h,080h,0c3h,0c0h
	defb 0c3h,0c1h,0c7h,0c1h,0e7h,063h,0efh,063h			; tile 10h
	defb 0eeh,066h,0feh,0a6h,0fch,0ach,0fch,0ach
; B29Eh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_0d1:
	defb 09fh,0e6h,03fh,0e6h,07fh,0e6h,0cfh,0f3h			; tile 00h
	defb 09fh,0f3h,0bfh,0f3h,0e7h,0f9h,0cfh,0f9h
	defb 0d8h,0c8h,058h,048h,01eh,007h,01ch,007h			; tile 01h
	defb 05dh,047h,0dfh,0c7h,0deh,0c7h,0deh,0c7h
	defb 0dfh,0f9h,0f3h,0fch,0e7h,0fch,0efh,0fch			; tile 02h
	defb 0f9h,0feh,0f3h,0feh,0f7h,0feh,0fch,0ffh
	defb 0f9h,0ffh,0fbh,0ffh,0f6h,0f7h,0f4h,0f7h			; tile 03h
	defb 0f5h,0f7h,0f3h,0f3h,0f2h,0f3h,003h,003h
	defb 0ffh,032h,0ffh,032h,07fh,099h,0ffh,099h			; tile 04h
	defb 0ffh,099h,03fh,0cch,07fh,0cch,0ffh,0cch
; B2EEh. 21 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_0e5:
	defb 0fch,024h,0fdh,025h,0ffh,027h,07fh,017h			; tile 00h
	defb 07dh,015h,07ch,014h,03ch,00ch,03eh,00eh
	defb 03ch,00ch,09dh,085h,09fh,087h,09fh,087h			; tile 01h
	defb 04fh,043h,04eh,042h,04eh,042h,0e7h,0e1h
	defb 01bh,018h,08bh,088h,0c3h,0c0h,0e3h,0e0h			; tile 02h
	defb 0cbh,0c8h,09bh,098h,03bh,038h,03bh,038h
	defb 0e7h,0e1h,0e7h,0e1h,093h,090h,093h,090h			; tile 03h
	defb 013h,010h,099h,088h,019h,008h,0d9h,0c8h
	defb 01bh,018h,08bh,088h,0c3h,0c0h,0e3h,0e0h			; tile 04h
	defb 0cbh,0c8h,0dbh,058h,0fbh,078h,0fbh,078h
	defb 0a7h,0a1h,0a7h,0a1h,0d3h,0d0h,0f3h,0f0h			; tile 05h
	defb 0d3h,0d0h,099h,098h,0b9h,0b8h,0b9h,0b8h
	defb 0efh,0e7h,0efh,0e7h,0afh,0a7h,08fh,087h			; tile 06h
	defb 0cfh,0c7h,0efh,067h,0efh,067h,0efh,067h
	defb 09ch,09ch,08ch,08ch,0c4h,0c4h,082h,082h			; tile 07h
	defb 0f2h,0f2h,082h,082h,0bbh,0b9h,0bbh,0b9h
	defb 0efh,027h,0efh,027h,0efh,027h,07fh,017h			; tile 08h
	defb 07fh,017h,07fh,017h,03fh,00fh,03fh,00fh
	defb 09bh,099h,08bh,088h,0c3h,0c0h,0e3h,0e0h			; tile 09h
	defb 0cbh,0c8h,09bh,098h,0bbh,0b8h,0bbh,0b8h
	defb 03fh,00fh,09fh,087h,09fh,087h,09fh,087h			; tile 0Ah
	defb 0cfh,0c3h,0cfh,0c3h,0cfh,0c3h,0e7h,0e1h
	defb 09bh,098h,08bh,088h,0c3h,0c0h,0e3h,0e0h			; tile 0Bh
	defb 0cbh,0c8h,09bh,098h,0bbh,0b8h,0bbh,0b8h
	defb 01bh,019h,08bh,088h,0c3h,0c0h,0e3h,0e0h			; tile 0Ch
	defb 0cbh,0c8h,09bh,098h,03bh,038h,03bh,038h
	defb 0ddh,0c5h,0ddh,0c5h,0dfh,0c7h,0dfh,0c7h			; tile 0Dh
	defb 05dh,045h,01ch,004h,01ch,004h,0deh,0c6h
	defb 0dch,0c4h,0ddh,0c5h,0dfh,0c7h,0dfh,0c7h			; tile 0Eh
	defb 05dh,045h,01ch,004h,01ch,004h,0deh,0c6h
	defb 0dch,0c4h,0ddh,0c5h,0dfh,0c7h,0dfh,0c7h			; tile 0Fh
	defb 05dh,045h,01ch,004h,01fh,007h,0dch,0c4h
	defb 09bh,098h,08bh,088h,0c3h,0c0h,0e3h,0e0h			; tile 10h
	defb 0cbh,0c8h,0dbh,058h,0fbh,078h,0fbh,078h
	defb 0fbh,038h,0ebh,028h,0e3h,020h,073h,010h			; tile 11h
	defb 07bh,018h,07bh,018h,03bh,008h,03bh,008h
	defb 03bh,008h,09fh,084h,09fh,084h,09fh,084h			; tile 12h
	defb 0cfh,0c2h,0cfh,0c2h,0cfh,0c2h,0a7h,0a1h
	defb 0efh,0e7h,0efh,0e7h,0afh,0a7h,08fh,087h			; tile 13h
	defb 0cfh,0c7h,0afh,0a7h,0efh,0e7h,0efh,0e7h
	defb 0e7h,0e1h,0a7h,0a1h,0f3h,0f0h,0b3h,0b0h			; tile 14h
	defb 093h,090h,0c8h,0c8h,0a8h,0a8h,0e8h,0e8h
; B43Eh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_0fa:
	defb 0deh,0c7h,0dch,0c7h,0ddh,0c7h,0dfh,0c7h			; tile 00h
	defb 05eh,047h,01eh,007h,01dh,005h,0dfh,0c7h
	defb 0fbh,038h,0ebh,028h,0e3h,020h,073h,090h			; tile 01h
	defb 07bh,098h,0fbh,098h,0bbh,0c8h,03bh,0c8h
	defb 07bh,0c8h,0dfh,0e4h,09fh,0e4h,0bfh,0e4h			; tile 02h
	defb 0efh,0f2h,0cfh,0f2h,05fh,072h,037h,039h
	defb 027h,039h,0afh,0b9h,0dbh,0dch,0f3h,0fch			; tile 03h
	defb 0d7h,0dch,09dh,09eh,039h,03eh,03bh,03eh
	defb 01eh,01fh,08ch,08fh,0c5h,0c7h,0e3h,0e3h			; tile 04h
	defb 0f2h,0f2h,002h,002h,0fbh,0f9h,003h,001h
; B48Eh. 17 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_140:
	defb 0bfh,0dfh,0bfh,0d1h,0bfh,0c3h,03fh,0c7h			; tile 00h
	defb 03fh,0d3h,03fh,0d9h,03fh,0dch,03fh,0dch
	defb 079h,06fh,0f3h,0dfh,0f3h,0dfh,0f3h,0dfh			; tile 01h
	defb 0e6h,0bfh,0e6h,0bfh,0e6h,0bfh,0cch,07fh
	defb 0e7h,0fbh,0e7h,0fbh,0e7h,0fbh,0e7h,0fah			; tile 02h
	defb 0e7h,0b8h,0e7h,038h,0e7h,03ah,0e7h,07bh
	defb 083h,0e3h,007h,0c7h,007h,0c7h,007h,0c7h			; tile 03h
	defb 00fh,08fh,00fh,08fh,00fh,08fh,01fh,01fh
	defb 000h,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 04h
	defb 0ffh,0ffh,003h,003h,001h,001h,000h,000h
	defb 0f6h,0cbh,0f6h,083h,0feh,003h,0ech,017h			; tile 05h
	defb 0ech,087h,0fch,0c7h,0f9h,0cfh,0f9h,08fh
	defb 060h,0f8h,060h,0f8h,060h,0f8h,0c1h,0f1h			; tile 06h
	defb 0c1h,0f1h,0c1h,0f1h,083h,0e3h,083h,0e3h
	defb 000h,000h,001h,000h,003h,000h,007h,001h			; tile 07h
	defb 00fh,003h,01fh,007h,03dh,00dh,07bh,01bh
	defb 0f9h,02fh,0f3h,05fh,0f3h,0dfh,0f3h,0dfh			; tile 08h
	defb 0e6h,0bfh,0e6h,0bfh,0e6h,0bfh,0cch,07fh
	defb 083h,0e3h,007h,0c7h,007h,0c7h,007h,0c7h			; tile 09h
	defb 00fh,089h,00fh,089h,00fh,088h,01fh,013h
	defb 0f3h,033h,0e3h,063h,0c7h,0c6h,087h,086h			; tile 0Ah
	defb 007h,006h,00fh,00dh,00fh,00dh,00fh,00dh
	defb 01eh,01bh,01eh,01bh,01eh,01bh,03ch,037h			; tile 0Bh
	defb 03ch,037h,03ch,037h,079h,06fh,079h,06fh
	defb 0e7h,0fbh,0e7h,0fah,0e7h,0f8h,0e7h,0f8h			; tile 0Ch
	defb 0e7h,0fah,0e7h,0fbh,0e7h,0fbh,0e7h,0fbh
	defb 083h,0e3h,007h,0c7h,007h,0c7h,007h,0c7h			; tile 0Dh
	defb 00fh,08bh,00fh,08bh,00fh,00bh,01fh,013h
	defb 01fh,013h,01fh,011h,02fh,037h,02fh,035h			; tile 0Eh
	defb 02fh,031h,06fh,073h,06dh,075h,06fh,077h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 0Fh
	defb 001h,001h,081h,001h,081h,001h,0c3h,003h
	defb 0c3h,083h,0e3h,083h,0e7h,0c6h,0f7h,0c6h			; tile 10h
	defb 077h,066h,07fh,065h,03fh,035h,03fh,035h
; B59Eh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_151:
	defb 0f9h,067h,0fch,067h,0feh,067h,0f3h,0cfh			; tile 00h
	defb 0f9h,0cfh,0fdh,0cfh,0e7h,09fh,0f3h,09fh
	defb 07fh,04ch,07fh,04ch,0feh,099h,0ffh,099h			; tile 01h
	defb 0ffh,099h,0fch,033h,0feh,033h,0ffh,033h
	defb 09fh,0ffh,0dfh,0ffh,06fh,0efh,02fh,0efh			; tile 02h
	defb 0afh,0efh,0cfh,0cfh,04fh,0cfh,0c0h,0c0h
	defb 0fbh,09fh,0cfh,03fh,0e7h,03fh,0f7h,03fh			; tile 03h
	defb 09fh,07fh,0cfh,07fh,0efh,07fh,03fh,0ffh
; B5DEh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_155:
	defb 01bh,013h,0e0h,01ah,012h,0e0h,078h,0e0h			; tile 00h
	defb 000h,038h,0e0h,000h,0bah,0e2h,000h,0fbh
	defb 0e3h,000h,07bh,0e3h,000h,07bh,0e3h,000h
; B5F6h. 22 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_165:
	defb 0efh,0f7h,0efh,0f7h,0efh,0f5h,0efh,0f1h			; tile 00h
	defb 0efh,0f3h,0eeh,0f7h,0eeh,0f7h,0eeh,0f7h
	defb 087h,0e5h,087h,0e5h,00fh,0cbh,00fh,0cfh			; tile 01h
	defb 00fh,0cbh,01fh,099h,01fh,09dh,01fh,09dh
	defb 0ech,0f7h,0ech,0f7h,0ech,0f7h,0e8h,0feh			; tile 02h
	defb 0e8h,0feh,0e8h,0feh,0f0h,0fch,0f0h,0fch
	defb 03fh,039h,03fh,031h,03fh,023h,07fh,041h			; tile 03h
	defb 07fh,04fh,07fh,041h,0bfh,0ddh,0bfh,0ddh
	defb 0f0h,0fch,0e1h,0f9h,0e1h,0f9h,0e1h,0f9h			; tile 04h
	defb 0c3h,0f3h,0c3h,0f3h,0c3h,0f3h,087h,0e7h
	defb 0bfh,0d9h,03fh,0d1h,03fh,0c3h,03fh,0c7h			; tile 05h
	defb 03fh,0d3h,03fh,0d9h,03fh,0ddh,03fh,0ddh
	defb 087h,0e7h,087h,0e7h,00fh,0cfh,00fh,0cfh			; tile 06h
	defb 00fh,0cbh,01fh,09bh,01fh,09bh,01fh,093h
	defb 03fh,0d9h,03fh,0d1h,03fh,0c3h,03fh,0c7h			; tile 07h
	defb 03fh,0d3h,03fh,0d9h,03fh,0ddh,03fh,0ddh
	defb 03fh,0d8h,03fh,0d1h,03fh,0c3h,03fh,0c7h			; tile 08h
	defb 03fh,0d3h,03fh,0d9h,03fh,0dch,03fh,0dch
	defb 03fh,0d8h,03fh,0d1h,03fh,0c3h,03fh,0c7h			; tile 09h
	defb 03fh,0d3h,03eh,0dbh,03eh,0dfh,03eh,0dfh
	defb 0e4h,03fh,0e4h,0bfh,0e4h,0ffh,0e8h,0feh			; tile 0Ah
	defb 0e8h,0beh,0e8h,03eh,0f0h,03ch,0f0h,07ch
	defb 0f0h,03ch,0e1h,0b9h,0e1h,0f9h,0e1h,0f9h			; tile 0Bh
	defb 0c3h,0f2h,0c3h,072h,0c3h,072h,087h,0e7h
	defb 087h,0e7h,087h,0e7h,00fh,0c9h,00fh,0c9h			; tile 0Ch
	defb 00fh,0c8h,017h,099h,017h,098h,017h,09bh
	defb 03fh,033h,03fh,031h,02fh,037h,06fh,075h			; tile 0Dh
	defb 06fh,071h,06fh,073h,0edh,0f5h,0efh,0f7h
	defb 0efh,0f7h,0efh,0f7h,0efh,0f5h,0efh,0f1h			; tile 0Eh
	defb 0efh,0f3h,0efh,0f5h,0efh,0f7h,0efh,0f7h
	defb 03fh,0d9h,03fh,0d1h,03fh,0c3h,03fh,0c7h			; tile 0Fh
	defb 03fh,0d3h,03eh,0dbh,03eh,0dfh,03eh,0dfh
	defb 03ch,0dfh,03ch,0d7h,03ch,0c7h,038h,0ceh			; tile 10h
	defb 038h,0deh,038h,0deh,030h,0dch,030h,0dch
	defb 030h,0dch,021h,0f9h,021h,0f9h,021h,0f9h			; tile 11h
	defb 043h,0f3h,043h,0f3h,043h,0f3h,087h,0e5h
	defb 0bfh,0d8h,03fh,0d1h,03fh,0c3h,03fh,0c7h			; tile 12h
	defb 03fh,0d3h,03fh,0d9h,03fh,0dch,03fh,0dch
	defb 0e7h,0bbh,0e7h,0bbh,0e7h,0fbh,0e7h,0fbh			; tile 13h
	defb 0e7h,0bah,0e7h,038h,0e7h,038h,0e7h,07bh
	defb 0e7h,03bh,0e7h,0bbh,0e7h,0fbh,0e7h,0fbh			; tile 14h
	defb 0e7h,0bah,0e7h,038h,0e7h,038h,0e7h,07bh
	defb 0e7h,03bh,0e7h,0bbh,0e7h,0fbh,0e7h,0fbh			; tile 15h
	defb 0e7h,0bah,0e7h,038h,0e7h,0f8h,0e7h,03bh
; B756h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_17b:
	defb 0dfh,01ch,0d7h,014h,0c7h,004h,0ceh,009h			; tile 00h
	defb 0deh,019h,0dfh,019h,0ddh,013h,0dch,013h
	defb 07bh,0e3h,03bh,0e3h,0bbh,0e3h,0fbh,0e3h			; tile 01h
	defb 07ah,0e2h,078h,0e0h,0b8h,0a0h,0fbh,0e3h
	defb 0deh,013h,0fbh,027h,0f9h,027h,0fdh,027h			; tile 02h
	defb 0f7h,04fh,0f3h,04fh,0fah,04eh,0ech,09ch
	defb 0e4h,09ch,0f5h,09dh,0dbh,03bh,0cfh,03fh			; tile 03h
	defb 0ebh,03bh,0b9h,079h,09ch,07ch,0dch,07ch
; B796h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_17f:
	defb 078h,0f8h,000h,031h,0f1h,000h,0a3h,0e3h			; tile 00h
	defb 000h,0c7h,0c7h,000h,04fh,04fh,080h,040h
	defb 040h,080h,0dfh,09fh,000h,0c0h,080h,000h
; B7AEh. 22 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_181:
	defb 000h,000h,000h,000h,000h,000h,066h,022h			; tile 00h
	defb 066h,066h,000h,000h,000h,000h,0ffh,0ffh
	defb 000h,000h,000h,000h,000h,000h,066h,022h			; tile 01h
	defb 066h,066h,000h,000h,000h,000h,000h,000h
	defb 080h,000h,0c0h,000h,0e0h,000h,0b6h,062h			; tile 02h
	defb 0feh,066h,0fch,000h,0feh,000h,0ffh,000h
	defb 07fh,080h,07fh,080h,07fh,080h,019h,0c4h			; tile 03h
	defb 019h,080h,07fh,080h,07fh,080h,0ffh,0ffh
	defb 0ffh,000h,0ffh,000h,0ffh,000h,099h,044h			; tile 04h
	defb 099h,000h,0ffh,000h,0ffh,000h,0ffh,0ffh
	defb 0ffh,000h,000h,000h,000h,000h,066h,022h			; tile 05h
	defb 066h,066h,000h,000h,000h,000h,000h,000h
	defb 07fh,080h,07fh,080h,07fh,080h,019h,0c4h			; tile 06h
	defb 019h,080h,07fh,080h,07fh,080h,07fh,080h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,099h,044h			; tile 07h
	defb 099h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 07fh,080h,03bh,0e6h,077h,0cch,03bh,0c4h			; tile 08h
	defb 05dh,0a2h,03bh,0e6h,077h,0cch,03bh,0c4h
	defb 0ffh,000h,0bbh,066h,077h,0cch,0bbh,044h			; tile 09h
	defb 0ddh,022h,0bbh,066h,077h,0cch,0bbh,044h
	defb 000h,0ffh,0ffh,000h,0ffh,000h,099h,044h			; tile 0Ah
	defb 099h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 080h,07fh,03fh,000h,01fh,000h,06bh,026h			; tile 0Bh
	defb 067h,066h,003h,000h,001h,000h,000h,000h
	defb 0ffh,001h,0ffh,001h,0ffh,001h,099h,045h			; tile 0Ch
	defb 099h,001h,0ffh,001h,0ffh,001h,0ffh,0ffh
	defb 00fh,000h,00fh,000h,00fh,000h,029h,064h			; tile 0Dh
	defb 069h,060h,00fh,000h,00fh,000h,00fh,000h
	defb 0ffh,001h,0ffh,001h,0ffh,001h,099h,045h			; tile 0Eh
	defb 099h,001h,0ffh,001h,0ffh,001h,0ffh,001h
	defb 0ffh,001h,0bbh,067h,077h,0cdh,0bbh,045h			; tile 0Fh
	defb 0ddh,023h,0bbh,067h,077h,0cdh,0bbh,045h
	defb 0ffh,0ffh,066h,022h,0cch,044h,0bbh,044h			; tile 10h
	defb 022h,000h,0bbh,066h,077h,0cch,044h,000h
	defb 0ddh,022h,0bbh,066h,077h,0cch,0bbh,044h			; tile 11h
	defb 0ddh,022h,0bbh,066h,077h,0cch,0ffh,000h
	defb 0ffh,0ffh,066h,022h,0cch,044h,04bh,004h			; tile 12h
	defb 022h,000h,06bh,026h,0c7h,04ch,044h,000h
	defb 00fh,000h,06bh,026h,0c7h,04ch,04bh,004h			; tile 13h
	defb 02dh,002h,06bh,026h,0c7h,04ch,04bh,004h
	defb 0ffh,0ffh,098h,008h,098h,018h,07fh,080h			; tile 14h
	defb 080h,000h,067h,090h,067h,080h,080h,000h
	defb 0ffh,0ffh,018h,008h,018h,018h,0ffh,000h			; tile 15h
	defb 000h,000h,0e7h,010h,0e7h,000h,000h,000h
; B90Eh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_197:
	defb 0c0h,0ffh,0ffh,080h,07fh,080h,099h,0c4h			; tile 00h
	defb 019h,080h,07fh,080h,07fh,080h,07fh,080h
; B91Eh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_198:
	defb 007h,0ffh,006h,0ffh,001h,000h,0ffh,001h			; tile 00h
	defb 000h,099h,045h,000h,099h,001h,000h,0ffh
	defb 001h,000h,0ffh,001h,000h,0ffh,001h,000h
; B936h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_199:
	defb 000h,000h,066h,022h,0cch,044h,044h,000h			; tile 00h
	defb 022h,000h,066h,022h,0cch,044h,044h,000h
; B946h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_2f_1a0:
	defb 018h,088h,0c8h,0e8h,0c8h,098h,038h,03fh			; tile 00h
; B94Eh. 6 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_2f_1a1:
	defb 01eh,01eh,03ch,03ch,078h,078h,0f0h,0f0h			; tile 00h
	defb 0f0h,078h,03ch,09eh,08fh,087h,0c3h,0e1h			; tile 01h
	defb 0f0h,078h,03ch,01eh,00fh,087h,0c3h,0e1h			; tile 02h
	defb 0f0h,0f8h,0fch,0feh,0ffh,0f7h,0f3h,0ffh			; tile 03h
	defb 0f0h,078h,03ch,01eh,00fh,087h,0c3h,0ffh			; tile 04h
	defb 0f3h,07bh,03fh,01fh,00fh,087h,0c3h,0ffh			; tile 05h
; B97Eh. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_1a7:
	defb 000h,000h,0e1h,0ffh,0c3h,0ffh,0c3h,0ffh			; tile 00h
	defb 087h,0ffh,087h,0ffh,00fh,0ffh,00fh,0ffh
	defb 0f1h,0f1h,071h,0f1h,031h,0f1h,011h,0f1h			; tile 01h
	defb 009h,0f9h,081h,0f9h,0c1h,0f9h,0e1h,0f9h
	defb 080h,080h,0e1h,0ffh,0c3h,0ffh,0c3h,0ffh			; tile 02h
	defb 0e7h,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0feh,0ffh,0feh,0ffh,0fch,0ffh,0fch,0ffh			; tile 03h
	defb 0fch,0ffh,0feh,0ffh,0deh,0c7h,0deh,0c7h
	defb 019h,0d1h,019h,0d1h,019h,0d1h,019h,0d1h			; tile 04h
	defb 069h,0e1h,069h,0e1h,0e9h,0e1h,0e9h,0e1h
	defb 019h,011h,019h,011h,019h,011h,019h,011h			; tile 05h
	defb 099h,091h,099h,091h,019h,091h,019h,091h
	defb 09dh,099h,0cch,040h,0fdh,039h,0bdh,019h			; tile 06h
	defb 08dh,009h,08dh,005h,09fh,013h,09bh,011h
	defb 099h,011h,099h,011h,099h,011h,099h,011h			; tile 07h
	defb 099h,011h,099h,011h,099h,011h,099h,011h
; B9FEh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_1b0:
	defb 0d0h,0ffh,04fh,0d8h,0ffh,047h,0dch,0ffh			; tile 00h
	defb 043h,0deh,0ffh,041h,0dfh,0ffh,040h,0d7h
	defb 0ffh,048h,0d3h,0ffh,04ch,0dfh,0ffh,040h
	defb 0f0h,0ffh,00fh,0d8h,0ffh,047h,0dch,0ffh			; tile 01h
	defb 043h,0deh,0ffh,041h,0dfh,0ffh,040h,0d7h
	defb 0ffh,048h,0d3h,0ffh,04ch,0d1h,0ffh,04eh
	defb 058h,078h,040h,058h,078h,040h,058h,078h			; tile 02h
	defb 040h,05ah,07eh,040h,05fh,07eh,040h,059h
	defb 078h,040h,059h,078h,040h,05fh,07fh,040h
; BA46h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_1c0:
	defb 0ffh,000h,000h,0ffh,000h,0ffh,0ffh,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh
	defb 0ffh,000h,000h,0ffh,000h,0ffh,0ffh,000h			; tile 01h
	defb 000h,000h,00ch,00ch,016h,01ah,0f3h,0f3h
	defb 0ffh,000h,000h,0ffh,000h,0ffh,0ffh,000h			; tile 02h
	defb 000h,000h,030h,030h,058h,068h,0cfh,0cfh
	defb 0ffh,000h,000h,0ffh,000h,0ffh,0ffh,000h			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; BA86h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_1c4:
	defb 0bfh,0c0h,000h,0bfh,0c0h,07fh,0bfh,0c0h			; tile 00h
	defb 07fh,0bfh,0c0h,000h,080h,0c0h,000h,080h
	defb 0c0h,000h,080h,0c0h,000h,080h,080h,000h
	defb 0fdh,003h,000h,0fdh,003h,0feh,0fdh,003h			; tile 01h
	defb 0feh,0fdh,003h,000h,001h,003h,000h,031h
	defb 033h,000h,079h,04bh,020h,0ffh,0ffh,000h
	defb 0bfh,040h,000h,0bfh,040h,07fh,0bfh,040h			; tile 02h
	defb 07fh,0bfh,040h,000h,080h,040h,000h,080h
	defb 040h,000h,080h,040h,000h,0ffh,0ffh,000h
	defb 0fdh,003h,000h,0fdh,003h,0feh,0fdh,003h			; tile 03h
	defb 0feh,0fdh,003h,000h,001h,003h,000h,001h
	defb 003h,000h,001h,003h,000h,0ffh,0ffh,000h
	defb 0bfh,0c0h,000h,0bfh,0c0h,07fh,0bfh,0c0h			; tile 04h
	defb 07fh,0bfh,0c0h,000h,080h,0c0h,000h,08ch
	defb 0cch,000h,09eh,0d2h,008h,0f3h,0f3h,000h
	defb 0fdh,003h,000h,0fdh,003h,0feh,0fdh,003h			; tile 05h
	defb 0feh,0fdh,003h,000h,001h,003h,000h,001h
	defb 003h,000h,001h,003h,000h,001h,003h,000h
; BB16h. 16 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_1d0:
	defb 007h,087h,000h,003h,083h,000h,001h,081h			; tile 00h
	defb 000h,006h,086h,000h,085h,076h,000h,081h
	defb 077h,000h,0a3h,057h,000h,087h,057h,020h
	defb 0e1h,0e1h,000h,0a1h,0a9h,000h,021h,021h			; tile 01h
	defb 008h,061h,061h,000h,0e1h,0fdh,000h,061h
	defb 0fdh,000h,0a1h,0fdh,000h,0e1h,0fdh,000h
	defb 087h,077h,000h,083h,077h,000h,081h,077h			; tile 02h
	defb 000h,086h,077h,000h,085h,076h,000h,081h
	defb 077h,000h,0a3h,057h,000h,087h,057h,020h
	defb 0e1h,0fdh,000h,0a9h,0f5h,000h,021h,0f5h			; tile 03h
	defb 008h,061h,0fdh,000h,0e1h,0fdh,000h,061h
	defb 0fdh,000h,0a1h,0fdh,000h,0e1h,0fdh,000h
	defb 00fh,0f0h,000h,000h,04fh,000h,000h,00fh			; tile 04h
	defb 040h,000h,000h,000h,099h,09fh,000h,0c3h
	defb 0cfh,000h,0efh,0e7h,000h,0f3h,0ffh,000h
	defb 0ffh,000h,000h,040h,0bfh,000h,000h,0bfh			; tile 05h
	defb 040h,000h,000h,000h,099h,0ffh,000h,0c3h
	defb 0ffh,000h,0efh,0f7h,000h,0f3h,0ffh,000h
	defb 099h,09fh,000h,0ffh,0ffh,000h,004h,00bh			; tile 06h
	defb 000h,000h,00bh,004h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h
	defb 099h,0ffh,000h,0ffh,0ffh,000h,004h,0fbh			; tile 07h
	defb 000h,000h,0fbh,004h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 08h
	defb 0ffh,0ffh,0ffh,000h,004h,085h,000h,081h
	defb 077h,000h,083h,077h,000h,087h,087h,020h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 09h
	defb 0ffh,0ffh,0ffh,000h,0e1h,0e1h,000h,061h
	defb 0fdh,000h,0a1h,0fdh,000h,0e1h,0e1h,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,000h			; tile 0Ah
	defb 0ffh,0ffh,0ffh,000h,004h,085h,000h,081h
	defb 077h,000h,083h,077h,000h,087h,087h,020h
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Bh
	defb 000h,006h,086h,000h,0ffh,0ffh,000h,0ffh
	defb 000h,0ffh,000h,040h,0ffh,040h,040h,0bfh
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Ch
	defb 000h,061h,061h,000h,0ffh,0ffh,000h,0ffh
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Dh
	defb 000h,006h,086h,000h,0ffh,0ffh,000h,0ffh
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 008h,0f4h,0ffh,0f9h,0fdh,006h,0f9h,0fdh			; tile 0Eh
	defb 006h,061h,065h,006h,0f9h,0fdh,006h,0f8h
	defb 004h,0ffh,001h,045h,0feh,041h,045h,0beh
	defb 0fbh,0fbh,0fbh,004h,0f5h,0ffh,0f1h,004h			; tile 0Fh
	defb 0ffh,0f9h,0fdh,006h,0e1h,0e5h,006h,061h
	defb 0fdh,006h,0a1h,0fdh,006h,0e1h,0e5h,006h
; BC96h. 6 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_2f_220:
	defb 078h,078h,03ch,03ch,01eh,01eh,00fh,00fh			; tile 00h
	defb 00fh,01eh,03ch,078h,0f0h,0e1h,0c3h,087h			; tile 01h
	defb 00fh,01eh,03ch,078h,0f0h,0e1h,0c3h,0ffh			; tile 02h
	defb 00fh,01eh,03ch,079h,0f1h,0e1h,0c3h,087h			; tile 03h
	defb 00fh,01fh,03fh,07fh,0ffh,0efh,0cfh,0ffh			; tile 04h
	defb 001h,08fh,0c7h,0c7h,0efh,0efh,0ffh,0ffh			; tile 05h
; BCC6h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_226:
	defb 000h,000h,087h,0ffh,0c3h,0ffh,0c3h,0ffh			; tile 00h
	defb 0e1h,0ffh,0e1h,0ffh,0f0h,0ffh,0f0h,0ffh
	defb 01fh,018h,01fh,011h,01fh,013h,01fh,017h			; tile 01h
	defb 01fh,013h,01fh,019h,01fh,01ch,0ffh,0fch
; BCE6h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_228:
	defb 04fh,01fh,05eh,01fh,05ch,01fh,058h,01fh			; tile 00h
	defb 030h,03fh,021h,03fh,003h,03fh,07fh,07fh
; BCF6h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_229:
	defb 01bh,0f3h,01ah,0f3h,03ah,0f3h,07ah,0f3h			; tile 00h
	defb 0fah,0f3h,0fbh,0f3h,0dbh,0f3h,09bh,0f3h
	defb 01bh,0f3h,01ah,0f3h,03ah,0f3h,07ah,0f3h			; tile 01h
	defb 0fah,0f3h,0fbh,0f3h,0dbh,0f3h,0fbh,0f3h
; BD16h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_22b:
	defb 018h,077h,018h,077h,018h,077h,018h,077h			; tile 00h
	defb 018h,076h,018h,076h,018h,076h,018h,076h
	defb 019h,077h,019h,077h,019h,077h,019h,077h			; tile 01h
	defb 019h,077h,019h,077h,019h,077h,019h,077h
; BD36h. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_230:
	defb 07fh,0ffh,080h,07fh,0ffh,080h,03fh,0ffh			; tile 00h
	defb 0c0h,03fh,0ffh,0c0h,03fh,0ffh,0c0h,07fh
	defb 0ffh,080h,073h,0ebh,080h,073h,0ebh,080h
	defb 01ah,01eh,008h,01ah,01eh,008h,01ah,01eh			; tile 01h
	defb 008h,07ah,03eh,008h,07ah,07eh,008h,01ah
	defb 01eh,008h,01ah,01eh,008h,0fbh,0ffh,008h
	defb 017h,077h,010h,016h,077h,011h,014h,077h			; tile 02h
	defb 013h,010h,077h,017h,000h,06fh,00fh,001h
	defb 06fh,00eh,003h,06fh,00ch,007h,06fh,008h
	defb 018h,075h,011h,018h,075h,011h,018h,075h			; tile 03h
	defb 011h,018h,075h,011h,01ah,073h,011h,01ah
	defb 073h,011h,01bh,073h,010h,01bh,073h,010h
	defb 0ddh,099h,000h,0cfh,003h,001h,0dfh,09fh			; tile 04h
	defb 003h,0ddh,09fh,005h,0d1h,09fh,001h,0f9h
	defb 0b7h,011h,0f9h,0f7h,031h,0d9h,0f7h,051h
; BDAEh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_2f_2e2:
	defb 0ddh,099h,000h,0cfh,003h,001h,0dfh,09fh			; tile 00h
	defb 003h,0ddh,09fh,005h,0d1h,09fh,001h,0f9h
	defb 0b7h,011h,0f9h,0f7h,031h,0d9h,0f7h,051h
; BDC6h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_281:
	defb 07fh,080h,07fh,080h,07fh,080h,019h,0c4h			; tile 00h
	defb 019h,080h,07fh,080h,07fh,080h,07fh,080h
	defb 0c0h,0ffh,0ffh,080h,07fh,080h,099h,0c4h			; tile 01h
	defb 019h,080h,07fh,080h,07fh,080h,07fh,080h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,099h,044h			; tile 02h
	defb 099h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,0ffh,0ffh,000h,0ffh,000h,099h,044h			; tile 03h
	defb 099h,000h,0ffh,000h,0ffh,000h,0ffh,000h
; BE06h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_2f_285:
	defb 07fh,080h,03bh,0e6h,077h,0cch,03bh,0c4h			; tile 00h
	defb 05dh,0a2h,03bh,0e6h,077h,0cch,03bh,0c4h
	defb 0ffh,000h,0bbh,066h,077h,0cch,0bbh,044h			; tile 01h
	defb 0ddh,022h,0bbh,066h,077h,0cch,0bbh,044h
; BE26h. Color-set table, 2 words: the tiles of zone zanzibar_4f. A tile-list record's
; second byte indexes it. Each word points at the color nibbles draw_list copies to
; E800h.
color_sets_zanzibar_4f_record_4:
	defw tile_colors_zanzibar_4f_record_4_00,tile_colors_zanzibar_4f_record_4_01
; BE2Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_4f_record_4_00:
	defb 078h,036h,0abh,0cfh
; BE2Eh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_4f_record_4_01:
	defb 036h,078h,0bch,0efh
; BE32h. Tile list: record 4 of zanzibar_4f. 5-byte records (flags and tile count,
; color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_4f_record_4:
	defb 009h,000h,001h			; 9 tiles, 1 bitplane, cell 0/1
	defw tiles_zanzibar_4f_301
	defb 087h,001h,00ah			; 7 tiles, 3 bitplanes, cell 0/10
	defw tiles_zanzibar_4f_30a
	defb 084h,000h,011h			; 4 tiles, 3 bitplanes, cell 0/17
	defw tiles_zanzibar_4f_311
	defb 0ffh
; BE42h. 9 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_4f_301:
	defb 0b8h,0e2h,098h,0e0h,080h,08ch,0e0h,0c1h			; tile 00h
	defb 03eh,007h,01fh,003h,001h,00eh,0c5h,003h			; tile 01h
	defb 08fh,0c1h,0a9h,0c7h,0f3h,0c9h,0efh,0f1h			; tile 02h
	defb 080h,084h,099h,0e0h,081h,082h,098h,0c2h			; tile 03h
	defb 00fh,067h,019h,056h,063h,0f1h,063h,031h			; tile 04h
	defb 0a9h,0c3h,081h,087h,099h,081h,04dh,083h			; tile 05h
	defb 08ch,099h,081h,0c1h,080h,08ah,0a9h,0c3h			; tile 06h
	defb 067h,033h,071h,03ah,03bh,0e3h,0e1h,009h			; tile 07h
	defb 0e1h,09dh,0c3h,031h,001h,0c1h,037h,081h			; tile 08h
; BE8Ah. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_30a:
	defb 085h,0fch,005h,086h,0fch,006h,0ffh,0ffh			; tile 00h
	defb 007h,0ffh,0ffh,001h,0c1h,0ffh,000h,0f0h
	defb 0ffh,000h,0bfh,0ffh,000h,09fh,0ffh,000h
	defb 044h,000h,044h,0afh,084h,0afh,082h,082h			; tile 01h
	defb 082h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h
	defb 0ffh,000h,0f8h,0ffh,000h,0ffh,0ffh,000h
	defb 079h,07fh,040h,041h,07fh,040h,0fdh,07fh			; tile 02h
	defb 0c0h,0ffh,0ffh,080h,083h,0ffh,000h,00fh
	defb 0ffh,000h,079h,0ffh,000h,0f1h,0ffh,000h
	defb 0f0h,0ffh,00eh,080h,0ffh,00eh,0c0h,0ffh			; tile 03h
	defb 00eh,0b0h,0ffh,00eh,081h,0ffh,00eh,0a9h
	defb 0ffh,00fh,0cfh,0feh,007h,087h,0feh,003h
	defb 01fh,0ffh,0f0h,01dh,0ffh,0f0h,01fh,0ffh			; tile 04h
	defb 0f0h,01dh,0ffh,0f0h,01dh,0ffh,0f0h,03dh
	defb 0ffh,0f0h,0fdh,0ffh,0f0h,07dh,07fh,040h
	defb 0f0h,0ffh,00eh,080h,0ffh,00eh,0c0h,0ffh			; tile 05h
	defb 00eh,0b0h,0ffh,00eh,081h,0ffh,00eh,0a9h
	defb 0ffh,00eh,0cfh,0ffh,004h,08eh,0ffh,000h
	defb 01fh,0ffh,0f0h,01dh,0ffh,0f0h,01fh,0ffh			; tile 06h
	defb 0f0h,01dh,0ffh,0f0h,01dh,0ffh,0f0h,03dh
	defb 0ffh,0f0h,0fdh,0ffh,070h,0fdh,0ffh,000h
; BF32h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_4f_311:
	defb 03ch,038h,038h,0c4h,044h,05ch,07ah,07ah			; tile 00h
	defb 07eh,076h,04eh,07eh,0ffh,06ch,07ch,0cfh
	defb 0feh,0ceh,0ffh,000h,000h,001h,000h,000h
	defb 00ch,000h,000h,0b8h,038h,038h,044h,044h			; tile 01h
	defb 07ch,042h,042h,05eh,0fbh,0fah,0feh,077h
	defb 0ceh,0feh,07dh,0efh,0ffh,038h,0ffh,03ah
	defb 00ch,000h,000h,0b8h,038h,038h,044h,044h			; tile 02h
	defb 07ch,042h,042h,06eh,0ffh,0feh,0feh,05fh
	defb 0e6h,0feh,06dh,0f7h,0ffh,038h,0ffh,03ah
	defb 00ch,000h,000h,0b8h,038h,038h,044h,044h			; tile 03h
	defb 07ch,042h,042h,07eh,0f3h,0f2h,0feh,077h
	defb 0ceh,0feh,06dh,0dfh,0ffh,038h,0ffh,03ah
; BF92h. Bank tail: the end of bank 35h, from inside its row 1 glyph lists (game-notes "Bank tails").
tail_bf92:
	defb 004h,028h,004h,036h,004h,02ah,004h,034h,008h,029h,004h,02ah,004h,035h,004h,02eh
	defb 002h,02ch,004h,031h,0ffh,028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h
	defb 004h,036h,004h,02ah,004h,034h,008h,035h,004h,037h,004h,033h,004h,033h,004h,032h
	defb 004h,034h,004h,036h,0ffh,02ch,004h,026h,004h,030h,006h,02ah,008h,029h,004h,02ah
	defb 004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,030h,006h,02ah,004h,028h,004h,02dh
	defb 004h,026h,004h,031h,006h,02eh,002h,028h,004h,026h,004h,02fh,008h,029h,004h,02ah
	defb 004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
