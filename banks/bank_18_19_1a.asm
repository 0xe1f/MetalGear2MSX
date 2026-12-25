; Banks 18h to 1Ah at 6000h, 8000h, and A000h. page_triplet_18 maps them together, and page_gfx18 then pages 1Bh/1Ch, 1Dh/1Eh, or 1Fh over 8000h or A000h for the pagers whose gfx18_map byte is not 0.
; They are the map data that load_map and room_tiles_load read: for each pager_index a list of 37-byte screen records, a tile-set table, and tile sets of 16-byte tiles (4 by 4 cell ids)
; that expand_map copies into the map at DD00h. The pagers with map byte 0 keep these three banks: 00h (Zanzibar exterior), 02h (Zanzibar 2F), 07h (Zanzibar rear), 09h (Tower exterior), 0Ah (Tower rear), and 11h (Prison escape).

; 6000h. One word per zone (pager_index, 20): the list of 37-byte screen records for that zone, in the banks that zone has mapped. load_map reads record B at the list plus B * 37. Ids are in banks/zone.inc.
screen_lists:
	defw screens_pager_00,bank_1b_1c.screens_pager_01,screens_pager_02,bank_1d_1e.screens_pager_03,bank_1b_1c.screens_pager_04
	defw bank_1d_1e.screens_pager_05,bank_1d_1e.screens_pager_06,screens_pager_07,bank_1f.screens_pager_08,screens_pager_09
	defw screens_pager_0a,bank_1f.screens_pager_0b,bank_1d_1e.screens_pager_0c,bank_1d_1e.screens_pager_0d,bank_1d_1e.screens_pager_0e
	defw bank_1d_1e.screens_pager_0f,bank_1d_1e.screens_pager_10,screens_pager_11,bank_1b_1c.screens_pager_12,bank_1f.screens_pager_13
; 6028h. One word per pager_index (20): that pager's tile-set table, a slice of tile_set_pool. load_map indexes it with the first byte of the screen record.
tile_set_lists:
	defw tile_sets_pager_00,tile_sets_pager_01,tile_sets_pager_02,tile_sets_pager_03,tile_sets_pager_04
	defw tile_sets_pager_05,tile_sets_pager_06,tile_sets_pager_07,tile_sets_pager_08,tile_sets_pager_09
	defw tile_sets_pager_0a,tile_sets_pager_0b,tile_sets_pager_0c,tile_sets_pager_0c,tile_sets_pager_0c
	defw tile_sets_pager_0c,tile_sets_pager_0c,tile_sets_pager_07,tile_sets_pager_12,tile_sets_pager_13
; 6050h. The words the tile-set tables are cut from. Each table is a slice starting at its label; each word is the base of a tile set in the banks that pager has mapped. The first word is not used by any pager.
tile_set_pool:
	defw 06096h
; 6052h. Tile-set table for pager_index 00h (Zanzibar exterior). 2 entries.
tile_sets_pager_00:
	defw tileset_zanzibar_exterior_0
	defw tileset_zanzibar_exterior_1
; 6056h. Tile-set table for pager_index 05h (Zanzibar B1). 2 entries.
tile_sets_pager_05:
	defw tileset_zanzibar_b1_0
	defw tileset_zanzibar_common
; 605Ah. Tile-set table for pager_index 01h (Zanzibar 1F). 4 entries.
tile_sets_pager_01:
	defw bank_1b_1c.tileset_zanzibar_1f_0
	defw bank_1b_1c.tileset_zanzibar_1f_1
	defw bank_1b_1c.tileset_zanzibar_1f_2
	defw tileset_zanzibar_common
; 6062h. Tile-set table for pager_index 02h (Zanzibar 2F). 2 entries.
tile_sets_pager_02:
	defw tileset_zanzibar_2f_0
	defw tileset_zanzibar_common
; 6066h. Tile-set table for pager_index 03h (Zanzibar 3F). 2 entries.
tile_sets_pager_03:
	defw bank_1d_1e.tileset_zanzibar_3f_0
	defw tileset_zanzibar_common
; 606Ah. Tile-set table for pager_index 04h (Zanzibar 4F). 3 entries.
tile_sets_pager_04:
	defw bank_1b_1c.tileset_zanzibar_4f_0
	defw tileset_zanzibar_common
	defw bank_1b_1c.tileset_zanzibar_4f_2
; 6070h. Tile-set table for pager_index 06h (Zanzibar B2). 4 entries.
tile_sets_pager_06:
	defw bank_1d_1e.tileset_zanzibar_b2_0
	defw bank_1d_1e.tileset_zanzibar_b2_1
	defw tileset_zanzibar_common
	defw bank_1d_1e.tileset_zanzibar_b2_3
; 6078h. Tile-set table for pager_index 07h (Zanzibar rear). Also pager_index 11h (Prison escape). 2 entries.
tile_sets_pager_07:
	defw tileset_zanzibar_rear_0
	defw tileset_forest_desert
; 607Ch. Tile-set table for pager_index 08h (Zanzibar B3). 1 entry.
tile_sets_pager_08:
	defw bank_1f.tileset_zanzibar_b3_0
; 607Eh. Tile-set table for pager_index 09h (Tower exterior). 2 entries.
tile_sets_pager_09:
	defw tileset_zanzibar_exterior_0
	defw tileset_zanzibar_exterior_1
; 6082h. Tile-set table for pager_index 0Ah (Tower rear). 4 entries.
tile_sets_pager_0a:
	defw tileset_tower_rear_0
	defw tileset_tower_rear_1
	defw tileset_forest_desert
	defw tileset_tower_rear_3
; 608Ah. Tile-set table for pager_index 0Bh (Tower floor 1). 1 entry.
tile_sets_pager_0b:
	defw bank_1f.tileset_tower_floor_1_0
; 608Ch. Tile-set table for pager_index 0Ch (Tower floor 10). Also tower floor 20, floor 30, the roof, and the stairs (0Dh-10h). 3 entries.
tile_sets_pager_0c:
	defw bank_1d_1e.tileset_tower_floor_10_0
	defw bank_1d_1e.tileset_tower_floor_10_1
	defw bank_1d_1e.tileset_tower_floor_10_2
; 6092h. Tile-set table for pager_index 12h (Prison B3). 1 entry.
tile_sets_pager_12:
	defw bank_1b_1c.tileset_prison_b3_0
; 6094h. Tile-set table for pager_index 13h (Prison B1). 2 entries.
tile_sets_pager_13:
	defw bank_1f.tileset_prison_b1_0
	defw tileset_zanzibar_common
; 6098h. Tile set base, also the last entry of several tile-set tables. 66 tiles of 16 bytes (4 by 4 cell ids) up to the stream table; the records that use it have ids up to 41h. Tile id I is at this address plus I * 16 (expand_map).
tileset_zanzibar_common:
	defb 0c4h,0c5h,0c5h,0c5h,0b0h,090h,090h,090h,0b1h,090h,090h,090h,0b2h,0b9h,0b9h,0b9h; tile 00h
	defb 0cah,0c5h,0c5h,0c5h,0b8h,090h,090h,090h,0b8h,090h,090h,090h,0bah,0b9h,0b9h,0b9h; tile 01h
	defb 0b3h,084h,081h,0cbh,0b4h,084h,081h,0cch,0b5h,084h,081h,0cdh,0bbh,084h,081h,0ceh; tile 02h
	defb 0cah,0c5h,0c5h,0c6h,0b8h,090h,090h,0c7h,0b8h,090h,090h,0c8h,0bah,0b9h,0b9h,0c9h; tile 03h
	defb 0beh,084h,084h,084h,0beh,084h,081h,081h,0beh,084h,081h,081h,0beh,084h,081h,081h; tile 04h
	defb 084h,084h,084h,084h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h; tile 05h
	defb 085h,084h,084h,084h,082h,081h,081h,081h,082h,081h,081h,081h,082h,081h,081h,081h; tile 06h
	defb 084h,084h,084h,094h,081h,081h,081h,094h,081h,081h,081h,094h,081h,081h,081h,094h; tile 07h
	defb 0c1h,084h,081h,087h,0c2h,084h,081h,081h,0beh,084h,081h,081h,0a0h,0a1h,0a1h,0a1h; tile 08h
	defb 084h,084h,084h,084h,081h,081h,081h,081h,081h,081h,081h,081h,0a1h,0a1h,0a1h,0a1h; tile 09h
	defb 085h,084h,084h,084h,082h,081h,081h,081h,082h,081h,081h,081h,0a1h,0a1h,0a1h,0a1h; tile 0Ah
	defb 084h,084h,081h,0cdh,081h,081h,081h,0ceh,081h,081h,081h,094h,0a1h,0a1h,0a1h,0a2h; tile 0Bh
	defb 0b3h,084h,081h,094h,0b4h,084h,081h,094h,0b5h,084h,081h,0cbh,0bbh,084h,081h,0cch; tile 0Ch
	defb 084h,084h,081h,094h,081h,081h,081h,094h,081h,081h,081h,094h,081h,081h,081h,094h; tile 0Dh
	defb 0c3h,081h,081h,091h,0beh,088h,081h,092h,0beh,084h,081h,093h,0beh,084h,081h,0bdh; tile 0Eh
	defb 0beh,084h,081h,087h,0beh,086h,083h,083h,0beh,084h,081h,081h,0beh,084h,081h,081h; tile 0Fh
	defb 0a0h,0a1h,0a1h,0a1h,0a6h,080h,080h,080h,0a6h,080h,080h,080h,0a6h,080h,080h,080h; tile 10h
	defb 0a1h,0a1h,0a1h,0a1h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 11h
	defb 0a1h,0a1h,0a1h,0a2h,080h,080h,080h,0a7h,080h,080h,080h,0a7h,080h,080h,080h,0a7h; tile 12h
	defb 0cah,0abh,0f4h,0f0h,0b8h,0b7h,0f5h,0f1h,0b8h,0b7h,0f5h,0f1h,0bah,0bch,0f6h,0f2h; tile 13h
	defb 0a6h,080h,080h,080h,0a6h,080h,080h,080h,0a6h,080h,080h,080h,0a3h,0a4h,0a4h,0a4h; tile 14h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0a4h,0a4h,0a4h,0a4h; tile 15h
	defb 080h,080h,080h,0a7h,080h,080h,080h,0a7h,080h,080h,080h,0a7h,0a4h,0a4h,0a4h,0a5h; tile 16h
	defb 0f0h,0f7h,0cah,0c5h,0fah,0f8h,0b8h,090h,0f3h,0f8h,0b8h,090h,0f2h,0f9h,0bah,0b9h; tile 17h
	defb 0c5h,0abh,0efh,0eeh,090h,0d9h,0d0h,0d1h,090h,0b7h,0d0h,0d1h,0b9h,0bch,0d3h,0d2h; tile 18h
	defb 0efh,0eeh,0cah,0c5h,0d0h,0d1h,0b8h,090h,0d0h,0d1h,0b8h,090h,0d3h,0d2h,0bah,0b9h; tile 19h
	defb 0c5h,0abh,0efh,0eeh,090h,0b7h,0d0h,0d1h,090h,0b7h,0d0h,0d1h,0b9h,0bch,0d3h,0d2h; tile 1Ah
	defb 0efh,0eeh,0cah,0c5h,0d0h,0d1h,0dah,090h,0d0h,0d1h,0b8h,090h,0d3h,0d2h,0bah,0b9h; tile 1Bh
	defb 0c5h,0abh,0efh,0eeh,090h,0d9h,0d0h,0d5h,090h,0b7h,0d0h,0d7h,0b9h,0bch,0d3h,0d2h; tile 1Ch
	defb 0efh,0eeh,0cah,0c5h,0d6h,0d1h,0b8h,090h,0d8h,0d1h,0b8h,090h,0d3h,0d2h,0bah,0b9h; tile 1Dh
	defb 0c5h,0abh,0efh,0eeh,090h,0b7h,0d0h,0d5h,090h,0b7h,0d0h,0d7h,0b9h,0bch,0d3h,0d2h; tile 1Eh
	defb 0efh,0eeh,0cah,0c5h,0d6h,0d1h,0dah,090h,0d8h,0d1h,0b8h,090h,0d3h,0d2h,0bah,0b9h; tile 1Fh
	defb 0c2h,084h,081h,094h,0beh,086h,083h,094h,0beh,084h,081h,094h,0beh,084h,081h,094h; tile 20h
	defb 0beh,084h,081h,091h,0beh,084h,081h,092h,0bfh,084h,081h,093h,0c0h,084h,081h,0bdh; tile 21h
	defb 0c3h,081h,081h,094h,0beh,088h,081h,0cbh,0beh,084h,081h,0cch,0beh,084h,081h,0cdh; tile 22h
	defb 0beh,084h,081h,0ceh,0beh,086h,083h,094h,0beh,084h,081h,094h,0beh,084h,081h,094h; tile 23h
	defb 0b3h,084h,081h,0cfh,0b4h,084h,081h,094h,0b5h,084h,081h,094h,0bbh,084h,081h,094h; tile 24h
	defb 0beh,084h,081h,0cfh,0bfh,084h,081h,094h,0c0h,084h,081h,094h,0c1h,084h,081h,094h; tile 25h
	defb 0f4h,0f0h,0f0h,0f7h,0f5h,0f1h,0fah,0f8h,0f5h,0f1h,0f3h,0f8h,0f6h,0f2h,0f2h,0f9h; tile 26h
	defb 084h,084h,084h,084h,081h,081h,081h,081h,081h,081h,081h,081h,0a9h,0a8h,0a8h,0aah; tile 27h
	defb 085h,084h,084h,084h,082h,081h,081h,081h,082h,081h,081h,081h,0a1h,0a1h,0a9h,0a8h; tile 28h
	defb 084h,084h,084h,084h,081h,081h,081h,081h,081h,081h,081h,081h,0a8h,0aah,0a1h,0a1h; tile 29h
	defb 084h,084h,081h,094h,081h,081h,081h,094h,081h,081h,081h,094h,0a1h,0a1h,0a1h,0a2h; tile 2Ah
	defb 085h,084h,084h,084h,082h,081h,081h,081h,082h,081h,081h,081h,0a9h,0a8h,0a8h,0aah; tile 2Bh
	defb 007h,008h,008h,009h,004h,005h,005h,006h,083h,083h,083h,083h,081h,081h,081h,081h; tile 2Ch
	defb 032h,081h,081h,094h,032h,081h,081h,094h,01eh,081h,081h,094h,01fh,081h,081h,094h; tile 2Dh
	defb 003h,081h,081h,091h,003h,081h,081h,092h,032h,081h,081h,093h,032h,081h,081h,0bdh; tile 2Eh
	defb 0b3h,084h,081h,040h,0b4h,084h,081h,040h,0b5h,084h,081h,040h,0bbh,084h,081h,040h; tile 2Fh
	defb 0beh,084h,081h,040h,0beh,084h,081h,040h,0beh,084h,081h,040h,0beh,084h,081h,040h; tile 30h
	defb 0c3h,081h,081h,002h,0beh,088h,081h,002h,0beh,084h,081h,040h,0beh,084h,081h,040h; tile 31h
	defb 032h,081h,081h,0cfh,032h,081h,081h,094h,032h,081h,081h,094h,032h,081h,081h,094h; tile 32h
	defb 001h,001h,001h,001h,010h,010h,010h,010h,083h,083h,083h,083h,081h,081h,081h,081h; tile 33h
	defb 009h,001h,001h,001h,010h,010h,010h,010h,083h,083h,083h,083h,081h,081h,081h,081h; tile 34h
	defb 001h,001h,001h,01bh,010h,010h,010h,02dh,083h,083h,083h,01ch,081h,081h,081h,01dh; tile 35h
	defb 032h,001h,001h,001h,032h,010h,010h,010h,032h,083h,083h,083h,032h,081h,081h,081h; tile 36h
	defb 003h,002h,002h,002h,002h,002h,002h,002h,083h,083h,083h,083h,081h,081h,081h,081h; tile 37h
	defb 032h,081h,081h,087h,032h,081h,081h,081h,043h,047h,047h,049h,02ah,023h,023h,038h; tile 38h
	defb 084h,084h,081h,040h,081h,081h,081h,040h,046h,047h,047h,044h,037h,023h,023h,02bh; tile 39h
	defb 084h,084h,084h,084h,081h,081h,081h,081h,047h,047h,047h,049h,023h,023h,023h,038h; tile 3Ah
	defb 084h,084h,084h,084h,081h,081h,081h,081h,046h,047h,047h,048h,037h,023h,023h,022h; tile 3Bh
	defb 084h,084h,084h,084h,081h,081h,081h,081h,002h,002h,002h,002h,002h,002h,002h,002h; tile 3Ch
	defb 080h,080h,080h,031h,080h,080h,080h,031h,04eh,02eh,03ah,03bh,04fh,024h,025h,027h; tile 3Dh
	defb 030h,080h,080h,080h,030h,080h,080h,080h,039h,02eh,03ah,02eh,03ch,024h,025h,024h; tile 3Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,02eh,02eh,02eh,03ah,026h,024h,024h,025h; tile 3Fh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,02eh,02eh,02eh,04ch,026h,024h,024h,04dh; tile 40h
	defb 003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h; tile 41h
; 64B8h. One word per gfx_id from 01h (room_tiles_load looks it up at 64B6h, so index 0 is the word before). Each points at an unpack stream whose output is the tile ids of one or more screens, 36 bytes each, that room_screen_expand reads from E780h + B * 36. gfx_id 39h points below the cartridge.
gfx_streams:
	defw ids_gfx_01,ids_gfx_02,ids_gfx_03,ids_gfx_04
	defw ids_gfx_05,ids_gfx_06,ids_gfx_07,ids_gfx_07
	defw ids_gfx_07,ids_gfx_07,ids_gfx_07,ids_gfx_0c
	defw ids_gfx_0d,ids_gfx_0e,ids_gfx_0f,ids_gfx_10
	defw ids_gfx_11,ids_gfx_12,ids_gfx_13,ids_gfx_14
	defw ids_gfx_15,ids_gfx_15,ids_gfx_15,ids_gfx_18
	defw ids_gfx_19,ids_gfx_19,ids_gfx_19,ids_gfx_19
	defw ids_gfx_05,ids_gfx_19,ids_gfx_19,ids_gfx_05
	defw ids_gfx_05,ids_gfx_19,ids_gfx_23,ids_gfx_19
	defw ids_gfx_05,ids_gfx_26,ids_gfx_27,ids_gfx_27
	defw ids_gfx_29,ids_gfx_2a,ids_gfx_2b,ids_gfx_2b
	defw ids_gfx_2d,ids_gfx_2e,ids_gfx_2b,ids_gfx_2b
	defw ids_gfx_31,ids_gfx_32,ids_gfx_07,ids_gfx_07
	defw ids_gfx_07,ids_gfx_07,ids_gfx_07,ids_gfx_38
	defw ids_gfx_39
; 652Ah. Unpack stream for gfx_id 02h. 38 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_02:
	defb 0a4h,000h,001h,002h,003h,010h,011h,004h,005h,006h,007h,014h,015h,008h,009h,00ah,00bh,018h,019h,00ch,00dh,00eh,00fh,01ch,01bh,00ch,009h,00ah,00bh,018h,017h,012h,013h,01dh,016h,016h,01ah ; copy 36
	defb 000h                      ; end
; 6550h. Unpack stream for gfx_id 03h. 28 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_03:
	defb 007h,02fh                 ; 7 x 02fh
	defb 096h,030h,020h,021h,01fh,02fh,02fh,024h,025h,025h,026h,02fh,02fh,028h,029h,029h,02ah,02fh,02fh,02ch,027h,02bh,02eh ; copy 22
	defb 007h,02fh                 ; 7 x 02fh
	defb 000h                      ; end
; 656Ch. Unpack stream for gfx_id 04h. 80 bytes, unpacks to 108 bytes (3 screens).
ids_gfx_04:
	defb 007h,02fh                 ; 7 x 02fh
	defb 096h,030h,01eh,01eh,01fh,02fh,02fh,024h,025h,025h,026h,02fh,02fh,028h,029h,029h,02ah,02fh,02fh,02ch,02dh,02dh,02eh ; copy 22
	defb 00eh,02fh                 ; 14 x 02fh
	defb 096h,030h,022h,023h,01fh,02fh,02fh,024h,025h,025h,026h,02fh,02fh,028h,029h,029h,02ah,02fh,02fh,02ch,027h,02bh,02eh ; copy 22
	defb 007h,02fh                 ; 7 x 02fh
; 65A0h. Stream start for gfx_id 01h; it starts inside the stream above.
ids_gfx_01:
	defb 007h,02fh                 ; 7 x 02fh
	defb 096h,030h,01eh,01eh,01fh,02fh,02fh,024h,025h,025h,026h,02fh,02fh,028h,029h,029h,02ah,02fh,02fh,02ch,02dh,02dh,02eh ; copy 22
	defb 007h,02fh                 ; 7 x 02fh
	defb 000h                      ; end
; 65BCh. Unpack stream for gfx_id 06h. 65 bytes, unpacks to 72 bytes (2 screens).
ids_gfx_06:
	defb 081h,014h ; copy 1
	defb 004h,015h                 ; 4 x 015h
	defb 099h,016h,01ah,000h,001h,001h,003h,01bh,01ah,006h,005h,005h,007h,01bh,01ah,008h,009h,009h,00bh,01bh,018h,00ch,012h,012h,00fh,017h ; copy 25
	defb 006h,019h                 ; 6 x 019h
	defb 081h,014h ; copy 1
	defb 004h,015h                 ; 4 x 015h
	defb 099h,016h,01ah,000h,001h,001h,003h,01bh,01ah,006h,005h,005h,007h,01bh,01ah,008h,009h,009h,00bh,01bh,018h,00ch,012h,012h,00fh,017h ; copy 25
	defb 006h,019h                 ; 6 x 019h
	defb 000h                      ; end
; 65FDh. Unpack stream for gfx_id 07h. Also gfx_id 08h, 09h, 0Ah, 0Bh, 33h, 34h, 35h, 36h, 37h. 28 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_07:
	defb 007h,005h                 ; 7 x 005h
	defb 096h,033h,09bh,09bh,09ch,005h,005h,018h,019h,019h,01ah,005h,005h,01eh,072h,072h,023h,005h,005h,055h,07ch,060h,024h ; copy 22
	defb 007h,005h                 ; 7 x 005h
	defb 000h                      ; end
; 6619h. Unpack stream for gfx_id 0Ch. 28 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_0c:
	defb 007h,005h                 ; 7 x 005h
	defb 096h,09dh,09eh,09fh,097h,005h,005h,018h,019h,019h,01ah,005h,005h,01eh,072h,072h,023h,005h,005h,055h,07ch,060h,082h ; copy 22
	defb 007h,005h                 ; 7 x 005h
	defb 000h                      ; end
; 6635h. Unpack stream for gfx_id 0Dh. 37 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_0d:
	defb 087h,078h,079h,057h,057h,079h,07bh,018h ; copy 7
	defb 004h,019h                 ; 4 x 019h
	defb 099h,01ah,049h,07fh,07eh,072h,07fh,048h,01eh,027h,007h,072h,027h,02ch,049h,07fh,07eh,072h,07fh,048h,055h,06fh,05eh,060h,06fh,003h ; copy 25
	defb 000h                      ; end
; 665Ah. Unpack stream for gfx_id 0Eh. 28 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_0e:
	defb 007h,005h                 ; 7 x 005h
	defb 096h,033h,09bh,09bh,09ch,005h,005h,018h,019h,019h,01ah,005h,005h,01eh,072h,072h,023h,005h,005h,055h,056h,056h,024h ; copy 22
	defb 007h,005h                 ; 7 x 005h
	defb 000h                      ; end
; 6676h. Unpack stream for gfx_id 0Fh. 38 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_0f:
	defb 0a4h,022h,02ah,02ah,023h,022h,023h,014h,015h,015h,016h,014h,016h,018h,019h,019h,01ah,018h,01ah,018h,019h,019h,01ah,018h,01ah,018h,019h,019h,01ah,018h,01ah,01ch,01dh,0edh,01eh,01ch,01eh ; copy 36
	defb 000h                      ; end
; 669Ch. Unpack stream for gfx_id 10h. 33 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_10:
	defb 081h,00eh ; copy 1
	defb 004h,009h                 ; 4 x 009h
	defb 099h,00fh,006h,020h,028h,028h,021h,004h,006h,0c0h,0c4h,0c4h,0d7h,004h,006h,0c2h,0a0h,0a0h,0dah,004h,006h,0bch,0bdh,0bdh,0ceh,004h ; copy 25
	defb 006h,005h                 ; 6 x 005h
	defb 000h                      ; end
; 66BDh. Unpack stream for gfx_id 11h. 28 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_11:
	defb 007h,000h                 ; 7 x 000h
	defb 096h,025h,026h,026h,027h,000h,000h,028h,029h,029h,02ah,000h,000h,02bh,02ch,02ch,02dh,000h,000h,02eh,02fh,02fh,030h ; copy 22
	defb 007h,000h                 ; 7 x 000h
	defb 000h                      ; end
; 66D9h. Unpack stream for gfx_id 12h. 33 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_12:
	defb 081h,00eh ; copy 1
	defb 004h,009h                 ; 4 x 009h
	defb 099h,00fh,006h,020h,028h,028h,021h,004h,006h,0c0h,0c4h,0c4h,0d7h,004h,006h,0c2h,0a0h,0a0h,0dah,004h,006h,0bch,0bdh,0eeh,0ceh,004h ; copy 25
	defb 006h,005h                 ; 6 x 005h
	defb 000h                      ; end
; 66FAh. Unpack stream for gfx_id 13h. 33 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_13:
	defb 081h,00eh ; copy 1
	defb 004h,009h                 ; 4 x 009h
	defb 099h,00fh,006h,03eh,0a1h,0a1h,0a4h,004h,006h,0efh,0a2h,0a2h,0a5h,004h,006h,0c2h,0a0h,0a0h,0dah,004h,006h,0bch,0bdh,0eeh,0ceh,004h ; copy 25
	defb 006h,005h                 ; 6 x 005h
	defb 000h                      ; end
; 671Bh. Unpack stream for gfx_id 14h. 33 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_14:
	defb 081h,00eh ; copy 1
	defb 004h,009h                 ; 4 x 009h
	defb 099h,00fh,006h,03eh,0a1h,0a1h,0a4h,004h,006h,0efh,0a2h,0a2h,0a5h,004h,006h,0c2h,0a0h,0a0h,0dah,004h,006h,0bch,0bdh,0eeh,0ceh,004h ; copy 25
	defb 006h,005h                 ; 6 x 005h
	defb 000h                      ; end
; 673Ch. Unpack stream for gfx_id 15h. Also gfx_id 16h, 17h. 21 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_15:
	defb 007h,000h                 ; 7 x 000h
	defb 083h,031h,032h,033h ; copy 3
	defb 003h,000h                 ; 3 x 000h
	defb 083h,034h,035h,036h ; copy 3
	defb 003h,000h                 ; 3 x 000h
	defb 083h,037h,038h,039h ; copy 3
	defb 00eh,000h                 ; 14 x 000h
	defb 000h                      ; end
; 6751h. Unpack stream for gfx_id 18h. 69 bytes, unpacks to 72 bytes (2 screens).
ids_gfx_18:
	defb 081h,001h ; copy 1
	defb 004h,002h                 ; 4 x 002h
	defb 082h,003h,004h ; copy 2
	defb 004h,005h                 ; 4 x 005h
	defb 082h,006h,007h ; copy 2
	defb 004h,008h                 ; 4 x 008h
	defb 082h,022h,007h ; copy 2
	defb 004h,00ch                 ; 4 x 00ch
	defb 083h,009h,007h,00ah ; copy 3
	defb 003h,00bh                 ; 3 x 00bh
	defb 088h,011h,00dh,00eh,00fh,010h,012h,013h,01bh ; copy 8
	defb 004h,01ch                 ; 4 x 01ch
	defb 089h,01dh,014h,015h,015h,023h,016h,017h,004h,00bh ; copy 9
	defb 003h,018h                 ; 3 x 018h
	defb 083h,020h,007h,024h ; copy 3
	defb 003h,019h                 ; 3 x 019h
	defb 08dh,021h,007h,024h,01ah,01eh,01eh,01fh,00dh,00eh,00fh,010h,012h,013h ; copy 13
	defb 000h                      ; end
; 6796h. Unpack stream for gfx_id 05h. Also gfx_id 1Dh, 20h, 21h, 25h. 33 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_05:
	defb 081h,014h ; copy 1
	defb 004h,015h                 ; 4 x 015h
	defb 099h,016h,01ah,000h,001h,001h,003h,01bh,01ah,006h,005h,005h,007h,01bh,01ah,008h,009h,009h,00bh,01bh,018h,00ch,012h,012h,00fh,017h ; copy 25
	defb 006h,019h                 ; 6 x 019h
	defb 000h                      ; end
; 67B7h. Unpack stream for gfx_id 19h. Also gfx_id 1Ah, 1Bh, 1Ch, 1Eh, 1Fh, 22h, 24h. 33 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_19:
	defb 081h,014h ; copy 1
	defb 004h,015h                 ; 4 x 015h
	defb 099h,016h,01ah,000h,001h,001h,003h,01bh,01ah,004h,005h,005h,01ch,01bh,01ah,008h,009h,009h,00bh,01bh,018h,00ch,00dh,00eh,00fh,017h ; copy 25
	defb 006h,019h                 ; 6 x 019h
	defb 000h                      ; end
; 67D8h. Unpack stream for gfx_id 23h. 33 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_23:
	defb 081h,014h ; copy 1
	defb 004h,015h                 ; 4 x 015h
	defb 099h,016h,01ah,000h,010h,011h,003h,01bh,01ah,006h,005h,005h,007h,01bh,01ah,008h,009h,009h,00bh,01bh,018h,00ch,012h,012h,00fh,017h ; copy 25
	defb 006h,019h                 ; 6 x 019h
	defb 000h                      ; end
; 67F9h. Unpack stream for gfx_id 26h. 97 bytes, unpacks to 108 bytes (3 screens).
ids_gfx_26:
	defb 087h,000h,010h,019h,01ah,001h,002h,004h ; copy 7
	defb 004h,005h                 ; 4 x 005h
	defb 082h,006h,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00ah,00ch ; copy 2
	defb 004h,00dh                 ; 4 x 00dh
	defb 082h,00eh,003h ; copy 2
	defb 004h,014h                 ; 4 x 014h
	defb 088h,00bh,007h,018h,011h,012h,018h,00fh,021h ; copy 8
	defb 004h,01fh                 ; 4 x 01fh
	defb 082h,020h,01ch ; copy 2
	defb 004h,01dh                 ; 4 x 01dh
	defb 088h,01eh,000h,010h,019h,01ah,01bh,002h,004h ; copy 8
	defb 004h,005h                 ; 4 x 005h
	defb 082h,006h,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 08eh,00ah,015h,016h,026h,027h,016h,017h,028h,019h,01ah,019h,010h,029h,004h ; copy 14
	defb 004h,005h                 ; 4 x 005h
	defb 082h,006h,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00ah,00ch ; copy 2
	defb 004h,00dh                 ; 4 x 00dh
	defb 082h,00eh,003h ; copy 2
	defb 004h,014h                 ; 4 x 014h
	defb 082h,00bh,007h ; copy 2
	defb 004h,018h                 ; 4 x 018h
	defb 081h,00fh ; copy 1
	defb 000h                      ; end
; 685Ah. Unpack stream for gfx_id 27h. Also gfx_id 28h. 33 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_27:
	defb 081h,024h ; copy 1
	defb 004h,01dh                 ; 4 x 01dh
	defb 099h,025h,020h,028h,01ah,01bh,002h,021h,020h,004h,005h,005h,006h,021h,020h,008h,009h,009h,00ah,021h,023h,015h,026h,027h,017h,022h ; copy 25
	defb 006h,01fh                 ; 6 x 01fh
	defb 000h                      ; end
; 687Bh. Unpack stream for gfx_id 29h. 212 bytes, unpacks to 216 bytes (6 screens).
ids_gfx_29:
	defb 0a5h,019h,01ah,020h,021h,01bh,019h,019h,01ah,004h,007h,01eh,015h,019h,01ah,008h,026h,002h,003h,019h,01ah,008h,031h,005h,01ch,019h,01ah,008h,009h,009h,00bh,019h,018h,00ch,00dh,00eh,00fh,000h ; copy 37
	defb 004h,001h                 ; 4 x 001h
	defb 082h,003h,006h ; copy 2
	defb 004h,005h                 ; 4 x 005h
	defb 082h,01ch,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00bh,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00bh,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00bh,00ch ; copy 2
	defb 004h,012h                 ; 4 x 012h
	defb 08eh,00fh,008h,009h,009h,026h,03ch,01bh,008h,009h,009h,031h,01ch,01eh,008h ; copy 14
	defb 003h,009h                 ; 3 x 009h
	defb 083h,026h,022h,008h ; copy 3
	defb 003h,009h                 ; 3 x 009h
	defb 083h,031h,005h,008h ; copy 3
	defb 003h,009h                 ; 3 x 009h
	defb 09ch,029h,035h,00ch,012h,00dh,00eh,00fh,017h,014h,015h,01fh,02eh,01eh,015h,01fh,02ah,024h,02dh,022h,02bh,024h,037h,005h,032h,005h,01ch,005h,033h ; copy 28
	defb 003h,009h                 ; 3 x 009h
	defb 083h,00bh,036h,028h ; copy 3
	defb 003h,009h                 ; 3 x 009h
	defb 083h,00bh,018h,00ch ; copy 3
	defb 003h,012h                 ; 3 x 012h
	defb 088h,00fh,02ah,025h,023h,025h,02bh,01bh,006h ; copy 8
	defb 003h,005h                 ; 3 x 005h
	defb 08fh,01ch,01eh,034h,038h,03bh,038h,026h,022h,004h,033h,039h,033h,031h,005h,008h ; copy 15
	defb 003h,009h                 ; 3 x 009h
	defb 090h,029h,035h,008h,009h,009h,01dh,030h,017h,01ah,02ah,023h,023h,025h,02bh,01fh,006h ; copy 16
	defb 003h,005h                 ; 3 x 005h
	defb 083h,007h,024h,027h ; copy 3
	defb 003h,009h                 ; 3 x 009h
	defb 083h,00bh,005h,033h ; copy 3
	defb 003h,009h                 ; 3 x 009h
	defb 083h,00bh,036h,028h ; copy 3
	defb 003h,009h                 ; 3 x 009h
	defb 087h,00bh,018h,00ch,03ah,02ch,013h,00fh ; copy 7
	defb 000h                      ; end
; 694Fh. Unpack stream for gfx_id 2Ah. 64 bytes, unpacks to 72 bytes (2 screens).
ids_gfx_2a:
	defb 081h,000h ; copy 1
	defb 004h,001h                 ; 4 x 001h
	defb 082h,003h,006h ; copy 2
	defb 004h,005h                 ; 4 x 005h
	defb 082h,007h,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00bh,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00bh,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 08eh,00bh,00ch,012h,00dh,00eh,012h,00fh,000h,001h,001h,03dh,001h,003h,006h ; copy 14
	defb 004h,005h                 ; 4 x 005h
	defb 082h,007h,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00bh,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00bh,008h ; copy 2
	defb 004h,009h                 ; 4 x 009h
	defb 082h,00bh,00ch ; copy 2
	defb 004h,012h                 ; 4 x 012h
	defb 081h,00fh ; copy 1
	defb 000h                      ; end
; 698Fh. Unpack stream for gfx_id 2Bh. Also gfx_id 2Ch, 2Fh, 30h. 28 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_2b:
	defb 007h,054h                 ; 7 x 054h
	defb 096h,008h,03dh,03dh,02ch,054h,054h,004h,00eh,00eh,021h,054h,054h,016h,00dh,00dh,00ah,054h,054h,018h,00fh,010h,014h ; copy 22
	defb 007h,054h                 ; 7 x 054h
	defb 000h                      ; end
; 69ABh. Unpack stream for gfx_id 2Dh. 74 bytes, unpacks to 72 bytes (2 screens).
ids_gfx_2d:
	defb 0c8h,03ah,02fh,016h,00ah,01ch,054h,03ah,02fh,016h,00ah,01ch,054h,03ah,02fh,016h,00ah,01ch,054h,03ah,030h,016h,00ah,01bh,03fh,040h,043h,007h,03bh,043h,02ch,039h,038h,035h,036h,038h,037h,031h,02fh,033h,05ah,03dh,02ch,032h,02fh,004h,00eh,00eh,021h,03ah,02fh,016h,041h,048h,049h,03ah,02fh,016h,00ah,01bh,047h,03ah,02fh,016h,03bh,04ah,01ch,03ah,02fh,016h,045h,059h,046h ; copy 72
	defb 000h                      ; end
; 69F5h. Unpack stream for gfx_id 2Eh. 36 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_2e:
	defb 087h,000h,001h,04bh,04ch,02dh,024h,004h ; copy 7
	defb 004h,00eh                 ; 4 x 00eh
	defb 082h,021h,04fh ; copy 2
	defb 003h,04dh                 ; 3 x 04dh
	defb 083h,050h,00ah,004h ; copy 3
	defb 004h,00eh                 ; 4 x 00eh
	defb 083h,00ah,016h,053h ; copy 3
	defb 003h,04dh                 ; 3 x 04dh
	defb 087h,04eh,018h,020h,052h,012h,038h,037h ; copy 7
	defb 000h                      ; end
; 6A19h. Unpack stream for gfx_id 31h. 136 bytes, unpacks to 144 bytes (4 screens).
ids_gfx_31:
	defb 0abh,019h,000h,00bh,00ch,002h,01ch,019h,004h,00eh,00eh,021h,01ch,019h,016h,009h,009h,01dh,01bh,01ah,016h,017h,00eh,044h,024h,023h,007h,009h,009h,022h,021h,03ch,051h,011h,012h,028h,014h,000h,058h,001h,02dh,057h,02bh,004h ; copy 43
	defb 005h,00eh                 ; 5 x 00eh
	defb 09eh,055h,005h,01fh,00dh,005h,027h,016h,017h,01eh,00dh,017h,025h,055h,005h,01fh,00dh,005h,056h,018h,020h,028h,013h,020h,006h,02bh,02bh,02dh,02eh,003h,02bh ; copy 30
	defb 006h,00eh                 ; 6 x 00eh
	defb 081h,008h ; copy 1
	defb 004h,029h                 ; 4 x 029h
	defb 082h,02ch,004h ; copy 2
	defb 004h,00eh                 ; 4 x 00eh
	defb 082h,021h,016h ; copy 2
	defb 004h,00dh                 ; 4 x 00dh
	defb 08dh,00ah,018h,013h,00fh,010h,013h,014h,02eh,058h,001h,02dh,057h,002h ; copy 13
	defb 005h,00eh                 ; 5 x 00eh
	defb 099h,021h,02ah,005h,01fh,00dh,005h,056h,016h,017h,01eh,00dh,017h,025h,055h,005h,01fh,00dh,005h,056h,018h,020h,028h,013h,020h,006h ; copy 25
	defb 000h                      ; end
; 6AA1h. Unpack stream for gfx_id 32h. 38 bytes, unpacks to 36 bytes (1 screen).
ids_gfx_32:
	defb 0a4h,03ch,06ch,039h,039h,05eh,03dh,070h,01eh,01dh,066h,071h,061h,06fh,077h,036h,067h,072h,074h,06fh,077h,036h,068h,073h,074h,06fh,025h,025h,06dh,025h,078h,06eh,069h,06ah,06bh,076h,075h ; copy 36
	defb 000h                      ; end
; 6AC7h. Unpack stream for gfx_id 38h. 74 bytes, unpacks to 72 bytes (2 screens).
ids_gfx_38:
	defb 0c8h,008h,047h,08bh,008h,047h,009h,010h,030h,08fh,010h,030h,011h,093h,013h,092h,093h,013h,092h,008h,073h,009h,008h,073h,009h,010h,030h,011h,010h,030h,011h,018h,08eh,019h,018h,08eh,019h,008h,047h,009h,08ch,047h,009h,010h,090h,011h,08dh,035h,011h,093h,094h,092h,093h,013h,092h,008h,036h,009h,008h,036h,009h,010h,030h,011h,010h,090h,011h,018h,08eh,019h,018h,091h,019h ; copy 72
	defb 000h                      ; end
; 6B11h. Unpack stream for gfx_id 39h. 64 bytes, unpacks to 72 bytes (2 screens).
ids_gfx_39:
	defb 007h,06eh                 ; 7 x 06eh
	defb 096h,070h,071h,072h,073h,06eh,06eh,074h,075h,076h,077h,06eh,06eh,078h,079h,07ah,07bh,06eh,06eh,07ch,07dh,07eh,07fh ; copy 22
	defb 008h,06eh                 ; 8 x 06eh
	defb 0a3h,080h,082h,082h,081h,06eh,06eh,084h,083h,083h,085h,06eh,06eh,086h,08eh,08fh,087h,06eh,06eh,08ah,08fh,08eh,08bh,06eh,06eh,086h,08eh,08eh,087h,06eh,06eh,088h,08ch,08dh,089h,06eh ; copy 35
	defb 000h                      ; end
; 6B51h. The tile set of Zanzibar 2F, B1, and the area behind the building (tile_sets).
; 62 tiles of 16 bytes, up to the tile set at 6F31h.
tileset_rooms_zanzibar:
	defb 058h,038h,03dh,038h,059h,03ah,039h,03ah,05ah,03ch,037h,03eh,05bh,040h,03fh,041h; tile 00h
	defb 03dh,038h,03dh,038h,039h,03ah,039h,03ah,03bh,03ch,037h,03eh,03fh,040h,03fh,041h; tile 01h
	defb 050h,038h,03dh,038h,051h,03ah,039h,03ah,052h,03ch,03bh,03eh,053h,041h,03fh,041h; tile 02h
	defb 03dh,038h,03dh,030h,039h,03ah,039h,031h,03bh,03ch,03bh,032h,03fh,040h,03fh,033h; tile 03h
	defb 05ch,001h,001h,001h,05ch,001h,002h,002h,05ch,001h,002h,002h,05ch,001h,002h,002h; tile 04h
	defb 001h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 05h
	defb 05ch,001h,001h,001h,05ch,001h,009h,00ah,05ch,001h,00bh,00ch,05ch,001h,002h,002h; tile 06h
	defb 001h,001h,001h,034h,002h,002h,002h,034h,002h,002h,002h,034h,002h,002h,002h,034h; tile 07h
	defb 05ch,007h,002h,002h,05ch,008h,002h,002h,05ch,007h,002h,002h,05ch,008h,002h,002h; tile 08h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 09h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h; tile 0Ah
	defb 002h,002h,005h,034h,002h,002h,006h,034h,002h,002h,005h,034h,002h,002h,006h,034h; tile 0Bh
	defb 05ch,007h,002h,002h,05ch,008h,002h,002h,05ch,007h,002h,002h,066h,066h,066h,066h; tile 0Ch
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,066h,066h,069h,068h; tile 0Dh
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,068h,06ah,066h,066h; tile 0Eh
	defb 002h,002h,005h,034h,002h,002h,006h,034h,002h,002h,005h,034h,066h,066h,066h,066h; tile 0Fh
	defb 03dh,038h,074h,070h,039h,03ah,075h,071h,03bh,03ch,075h,07ah,03fh,040h,076h,072h; tile 10h
	defb 070h,077h,03dh,038h,073h,078h,039h,03ah,073h,078h,037h,03eh,072h,079h,03fh,041h; tile 11h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,066h,066h,066h,066h; tile 12h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,07bh,066h,066h,066h; tile 13h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,060h; tile 14h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,061h,061h,061h,061h; tile 15h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,062h,080h,080h,080h; tile 16h
	defb 064h,080h,080h,080h,064h,080h,080h,080h,064h,080h,080h,080h,067h,080h,080h,080h; tile 17h
	defb 080h,080h,080h,063h,080h,080h,080h,063h,080h,080h,080h,063h,080h,080h,080h,065h; tile 18h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 19h
	defb 080h,080h,080h,063h,080h,080h,080h,063h,080h,080h,080h,063h,080h,080h,080h,063h; tile 1Ah
	defb 064h,080h,080h,080h,064h,080h,080h,080h,064h,080h,080h,080h,064h,080h,080h,080h; tile 1Bh
	defb 001h,001h,001h,034h,009h,00ah,002h,034h,00bh,00ch,002h,034h,002h,002h,002h,034h; tile 1Ch
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,02fh; tile 1Dh
	defb 064h,080h,080h,080h,064h,080h,080h,080h,064h,080h,080h,080h,05fh,061h,061h,061h; tile 1Eh
	defb 080h,080h,080h,063h,080h,080h,080h,063h,080h,080h,080h,063h,061h,061h,061h,05eh; tile 1Fh
	defb 058h,038h,074h,070h,059h,03ah,075h,071h,05ah,03ch,075h,07ah,05bh,040h,076h,072h; tile 20h
	defb 070h,077h,03dh,030h,073h,078h,039h,031h,073h,078h,03bh,032h,072h,079h,03fh,033h; tile 21h
	defb 050h,038h,03dh,038h,051h,03ah,039h,03ah,06fh,06dh,06bh,06dh,053h,040h,03fh,041h; tile 22h
	defb 03dh,038h,03dh,038h,039h,03ah,039h,03ah,06dh,06ch,06dh,06ch,03fh,040h,03fh,041h; tile 23h
	defb 03dh,038h,03dh,054h,039h,03ah,039h,055h,06dh,06ch,06bh,06eh,03fh,040h,03fh,053h; tile 24h
	defb 03dh,038h,03dh,038h,039h,03ah,039h,03ah,06ch,06eh,06fh,06bh,03fh,040h,03fh,041h; tile 25h
	defb 002h,002h,002h,026h,002h,002h,002h,027h,002h,002h,002h,028h,002h,002h,002h,029h; tile 26h
	defb 02ah,001h,002h,002h,02bh,001h,002h,002h,02ch,001h,002h,002h,02dh,001h,002h,002h; tile 27h
	defb 02eh,002h,002h,002h,05ch,004h,002h,002h,05ch,001h,002h,002h,05ch,001h,002h,002h; tile 28h
	defb 002h,002h,002h,02fh,002h,002h,002h,034h,002h,002h,002h,034h,002h,002h,002h,034h; tile 29h
	defb 058h,038h,03dh,038h,059h,03ah,039h,03ah,05ah,06fh,06bh,06ch,05bh,041h,03fh,041h; tile 2Ah
	defb 03dh,038h,03dh,030h,039h,03ah,039h,031h,06ch,06bh,06eh,032h,03fh,041h,03fh,033h; tile 2Bh
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,02eh,002h,002h,02fh; tile 2Ch
	defb 02ah,001h,002h,026h,02bh,001h,002h,027h,02ch,001h,002h,028h,02dh,001h,002h,029h; tile 2Dh
	defb 05ch,001h,002h,034h,05ch,001h,002h,034h,05ch,001h,002h,034h,05ch,001h,002h,034h; tile 2Eh
	defb 03dh,038h,03dh,054h,039h,03ah,039h,055h,03bh,03ch,03bh,052h,03fh,041h,03fh,053h; tile 2Fh
	defb 002h,002h,002h,034h,002h,002h,002h,034h,002h,002h,002h,034h,07bh,066h,066h,066h; tile 30h
	defb 002h,002h,002h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 31h
	defb 001h,001h,002h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 32h
	defb 001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 33h
	defb 05ch,043h,044h,045h,02ah,04ah,04bh,04bh,05ch,04dh,04dh,04eh,02ah,047h,047h,047h; tile 34h
	defb 07bh,066h,066h,066h,064h,080h,080h,080h,064h,080h,080h,080h,064h,080h,080h,080h; tile 35h
	defb 066h,066h,066h,07ch,080h,080h,080h,063h,080h,080h,080h,063h,080h,080h,080h,063h; tile 36h
	defb 02ah,001h,001h,001h,02bh,001h,002h,002h,02ch,001h,002h,002h,02dh,001h,002h,002h; tile 37h
	defb 046h,002h,002h,002h,04ch,002h,002h,002h,04fh,004h,002h,002h,049h,001h,002h,002h; tile 38h
	defb 002h,003h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 39h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,066h,066h,066h,07ch; tile 3Ah
	defb 002h,043h,044h,045h,002h,04ah,04bh,04bh,002h,04dh,04dh,04eh,002h,047h,047h,047h; tile 3Bh
	defb 050h,038h,03dh,030h,051h,03ah,039h,031h,06fh,06ch,06eh,032h,053h,040h,03fh,033h; tile 3Ch
	defb 07dh,07eh,07dh,07eh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 3Dh
; 6F31h. Tile set base. 89 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 58h.
tileset_zanzibar_b1_0:
	defb 049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h,061h,040h,040h,040h; tile 00h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,040h,040h,040h,040h; tile 01h
	defb 080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h,040h,040h,040h,062h; tile 02h
	defb 05eh,063h,063h,05fh,049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h; tile 03h
	defb 05eh,063h,063h,063h,049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h; tile 04h
	defb 063h,063h,063h,063h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 05h
	defb 063h,063h,063h,05fh,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h; tile 06h
	defb 049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h; tile 07h
	defb 080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h; tile 08h
	defb 063h,063h,063h,05fh,080h,080h,080h,047h,080h,080h,080h,047h,040h,040h,040h,062h; tile 09h
	defb 063h,063h,063h,063h,080h,080h,080h,080h,080h,080h,080h,080h,040h,040h,040h,040h; tile 0Ah
	defb 049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h,061h,040h,040h,062h; tile 0Bh
	defb 05eh,063h,063h,063h,049h,080h,080h,080h,049h,080h,080h,080h,05dh,080h,080h,080h; tile 0Ch
	defb 063h,063h,063h,05fh,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,05ch; tile 0Dh
	defb 049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h,05dh,080h,080h,05ch; tile 0Eh
	defb 016h,017h,01ah,017h,016h,01dh,016h,017h,016h,017h,016h,01dh,016h,017h,01ah,017h; tile 0Fh
	defb 04ah,01bh,01ch,021h,04bh,01bh,01ah,017h,04ch,01bh,016h,01dh,063h,063h,063h,063h; tile 10h
	defb 01ch,01bh,016h,04eh,016h,017h,016h,04fh,016h,017h,016h,050h,063h,063h,063h,063h; tile 11h
	defb 04ah,01bh,016h,020h,04bh,01bh,01ah,017h,04ch,01bh,016h,01dh,063h,063h,063h,063h; tile 12h
	defb 04ah,01bh,016h,04eh,04bh,01bh,016h,04fh,04ch,01bh,016h,050h,04dh,021h,016h,051h; tile 13h
	defb 04ah,01bh,016h,089h,04bh,01bh,019h,076h,04ch,01bh,019h,076h,04dh,021h,016h,076h; tile 14h
	defb 092h,018h,016h,04eh,041h,022h,016h,04fh,041h,01bh,01ah,050h,041h,021h,016h,051h; tile 15h
	defb 04ah,01bh,016h,017h,04bh,021h,01ah,017h,04ch,01bh,016h,018h,04dh,01bh,016h,017h; tile 16h
	defb 016h,017h,016h,04eh,016h,017h,016h,04fh,016h,017h,01ah,050h,016h,01dh,016h,051h; tile 17h
	defb 04ah,01bh,016h,077h,04bh,01bh,016h,078h,04ch,01bh,019h,079h,04dh,021h,016h,07ah; tile 18h
	defb 04ah,01bh,016h,04eh,04bh,01bh,016h,04fh,04ch,01bh,016h,050h,04dh,021h,01ah,051h; tile 19h
	defb 04ah,01bh,016h,04eh,04bh,01bh,016h,04fh,04ch,01bh,019h,050h,04dh,021h,016h,051h; tile 1Ah
	defb 04ah,01bh,01ch,021h,04bh,01bh,01ah,017h,04ch,01bh,016h,01dh,04dh,01bh,016h,018h; tile 1Bh
	defb 01ch,01bh,01ah,020h,016h,01dh,016h,017h,016h,017h,016h,01dh,016h,017h,01ah,017h; tile 1Ch
	defb 01ch,01bh,01ah,04eh,016h,01dh,016h,04fh,016h,017h,016h,050h,016h,017h,01ah,051h; tile 1Dh
	defb 04ah,01bh,016h,020h,04bh,021h,01ah,017h,04ch,01bh,016h,018h,04dh,01bh,016h,017h; tile 1Eh
	defb 01ch,01bh,01ah,017h,016h,01dh,016h,017h,016h,017h,016h,01dh,016h,017h,01ah,017h; tile 1Fh
	defb 01ch,01bh,01ch,01bh,016h,01dh,016h,017h,016h,017h,016h,01dh,016h,017h,01ah,017h; tile 20h
	defb 01ch,021h,01ch,01bh,016h,018h,016h,017h,019h,017h,016h,01dh,016h,017h,01ah,017h; tile 21h
	defb 01ch,01bh,016h,089h,016h,017h,016h,076h,016h,01dh,015h,076h,063h,063h,063h,063h; tile 22h
	defb 016h,017h,016h,089h,016h,017h,016h,076h,016h,017h,01ah,076h,016h,01dh,016h,076h; tile 23h
	defb 092h,017h,016h,077h,041h,022h,016h,078h,041h,01bh,019h,079h,041h,021h,016h,07ah; tile 24h
	defb 04ah,01bh,016h,020h,04bh,01bh,016h,017h,04ch,01bh,016h,017h,04dh,021h,01ah,017h; tile 25h
	defb 04ah,01bh,016h,089h,04bh,01bh,016h,076h,04ch,01bh,016h,076h,04dh,021h,01ah,076h; tile 26h
	defb 092h,017h,016h,017h,041h,022h,01ah,017h,041h,01bh,016h,01dh,063h,063h,063h,063h; tile 27h
	defb 01ch,021h,01ch,04eh,016h,017h,016h,04fh,016h,017h,01ah,050h,016h,01dh,016h,051h; tile 28h
	defb 016h,017h,016h,089h,016h,017h,016h,076h,016h,017h,01ah,076h,092h,01dh,016h,076h; tile 29h
	defb 092h,018h,016h,089h,041h,022h,016h,076h,041h,01bh,019h,076h,041h,021h,016h,076h; tile 2Ah
	defb 04ah,01bh,01ch,04eh,04bh,01bh,016h,04fh,04ch,01bh,016h,050h,041h,021h,01ah,051h; tile 2Bh
	defb 01ch,01bh,01ch,01bh,016h,01dh,016h,017h,016h,017h,016h,01dh,063h,063h,063h,063h; tile 2Ch
	defb 01ch,01bh,016h,017h,016h,01dh,016h,017h,016h,017h,016h,01dh,063h,063h,063h,063h; tile 2Dh
	defb 092h,018h,016h,020h,041h,022h,01ah,017h,041h,01bh,016h,018h,041h,01bh,016h,017h; tile 2Eh
	defb 01ch,01bh,01ch,04eh,016h,017h,016h,04fh,016h,017h,01ah,050h,092h,01dh,016h,051h; tile 2Fh
	defb 05eh,063h,0a0h,09bh,049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h; tile 30h
	defb 09bh,09fh,063h,063h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 31h
	defb 092h,017h,016h,017h,041h,022h,016h,017h,041h,01bh,019h,017h,041h,021h,016h,017h; tile 32h
	defb 016h,017h,016h,020h,016h,01dh,016h,017h,016h,017h,016h,01dh,063h,063h,063h,063h; tile 33h
	defb 07dh,084h,085h,06eh,07eh,086h,087h,041h,041h,041h,041h,041h,041h,0c0h,0c1h,088h; tile 34h
	defb 07bh,07ch,06dh,042h,0beh,0bfh,06fh,041h,041h,041h,071h,072h,0c0h,0c1h,073h,074h; tile 35h
	defb 090h,042h,06dh,06dh,04bh,041h,07eh,06fh,04ch,041h,041h,041h,04dh,088h,0c0h,0c1h; tile 36h
	defb 07bh,07ch,06dh,068h,0beh,0bfh,06fh,069h,041h,041h,041h,06ah,0c0h,0c1h,041h,06bh; tile 37h
	defb 090h,084h,085h,07dh,04bh,086h,087h,041h,04ch,071h,072h,07eh,04dh,073h,074h,088h; tile 38h
	defb 07bh,07ch,07dh,07bh,0beh,0bfh,07eh,0beh,041h,041h,041h,0c2h,0c0h,0c1h,0c4h,0c5h; tile 39h
	defb 07ch,084h,085h,068h,0bfh,086h,087h,069h,0c3h,041h,041h,06ah,0c6h,0c7h,088h,06bh; tile 3Ah
	defb 090h,065h,0b5h,0b6h,04bh,066h,0b8h,09dh,04ch,066h,0bah,09ch,04dh,067h,0bch,09eh; tile 3Bh
	defb 042h,065h,0b5h,0b6h,041h,066h,0b8h,09dh,041h,066h,0bah,09ch,041h,067h,0bch,09eh; tile 3Ch
	defb 0b6h,0b7h,065h,06dh,09ch,0b9h,066h,06fh,09dh,0bbh,066h,041h,09eh,0bdh,067h,088h; tile 3Dh
	defb 090h,065h,080h,080h,04bh,066h,080h,080h,04ch,066h,080h,080h,04dh,067h,080h,080h; tile 3Eh
	defb 080h,080h,065h,06dh,080h,080h,066h,06fh,080h,080h,066h,041h,080h,080h,067h,088h; tile 3Fh
	defb 080h,080h,080h,046h,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h; tile 40h
	defb 048h,080h,080h,046h,049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h; tile 41h
	defb 048h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h; tile 42h
	defb 04ah,01bh,016h,077h,04bh,01bh,016h,078h,04ch,01bh,019h,079h,04dh,021h,016h,07ah; tile 43h
	defb 04ah,01bh,016h,017h,04bh,021h,01ah,017h,04ch,01bh,016h,018h,04dh,01bh,016h,017h; tile 44h
	defb 090h,084h,085h,068h,04bh,086h,087h,069h,04ch,071h,072h,06ah,04dh,073h,074h,06bh; tile 45h
	defb 04ah,01bh,01ch,077h,04bh,01bh,016h,078h,04ch,01bh,019h,079h,04dh,021h,016h,07ah; tile 46h
	defb 04ah,01bh,01ch,01bh,04bh,021h,01ah,017h,04ch,01bh,016h,018h,04dh,01bh,016h,017h; tile 47h
	defb 05eh,063h,063h,063h,049h,080h,080h,080h,049h,080h,080h,080h,061h,040h,040h,040h; tile 48h
	defb 092h,017h,016h,020h,041h,022h,01ah,017h,041h,01bh,016h,01dh,063h,063h,063h,063h; tile 49h
	defb 01ch,01bh,01ah,077h,016h,01dh,016h,078h,016h,017h,016h,079h,016h,017h,01ah,07ah; tile 4Ah
	defb 01ch,01bh,016h,089h,016h,017h,016h,076h,016h,01dh,015h,076h,016h,017h,016h,076h; tile 4Bh
	defb 04ah,01bh,016h,020h,04bh,021h,01ah,017h,04ch,01bh,016h,018h,04dh,01bh,016h,017h; tile 4Ch
	defb 0b6h,0b7h,065h,068h,09ch,0b9h,066h,069h,09dh,0bbh,066h,06ah,09eh,0bdh,067h,06bh; tile 4Dh
	defb 04ah,01bh,016h,017h,04bh,01bh,01ah,017h,04ch,01bh,016h,01dh,063h,063h,063h,05fh; tile 4Eh
	defb 016h,017h,016h,04eh,016h,017h,016h,04fh,016h,017h,01ah,050h,092h,01dh,016h,051h; tile 4Fh
	defb 04ah,01bh,01ch,021h,04bh,021h,01ah,017h,04ch,01bh,016h,018h,04dh,01bh,016h,089h; tile 50h
	defb 01ch,01bh,016h,017h,016h,01dh,016h,017h,016h,017h,016h,01dh,063h,063h,063h,05fh; tile 51h
	defb 016h,017h,016h,089h,016h,017h,016h,076h,016h,017h,01ah,076h,092h,01dh,016h,076h; tile 52h
	defb 01ch,01bh,01ch,01bh,016h,01dh,016h,017h,016h,017h,016h,01dh,05eh,063h,063h,063h; tile 53h
	defb 016h,017h,01ah,077h,016h,01dh,016h,078h,016h,017h,016h,079h,016h,017h,01ah,07ah; tile 54h
	defb 01ch,01bh,01ch,077h,016h,01dh,016h,078h,016h,017h,016h,079h,016h,017h,01ah,07ah; tile 55h
	defb 04ah,01bh,01ch,04eh,04bh,01bh,016h,04fh,04ch,01bh,016h,050h,04dh,021h,016h,051h; tile 56h
	defb 042h,042h,06dh,042h,041h,041h,06fh,041h,041h,071h,072h,041h,041h,073h,074h,088h; tile 57h
	defb 01ch,01bh,01ch,01bh,016h,01dh,016h,017h,016h,017h,016h,01dh,063h,063h,063h,05fh; tile 58h
; 74C1h. Screen record list for pager_index 00h (Zanzibar exterior). 13 records of 37 bytes: a first byte that indexes tile_sets_pager_00, then 36 tile ids in rows of 6.
screens_pager_00:
	defb 000h                      ; screen 00h
	defb 004h,008h,008h,008h,008h,014h
	defb 006h,017h,008h,008h,008h,013h
	defb 00fh,016h,008h,008h,017h,012h
	defb 005h,008h,008h,008h,016h,015h
	defb 00ah,002h,00bh,001h,003h,00ch
	defb 000h,000h,009h,009h,009h,000h
	defb 000h                      ; screen 01h
	defb 03dh,042h,025h,02dh,02eh,041h
	defb 034h,038h,037h,02fh,030h,04bh
	defb 033h,021h,01bh,01bh,022h,023h
	defb 032h,008h,01fh,020h,021h,036h
	defb 019h,018h,002h,00eh,008h,008h
	defb 000h,000h,000h,019h,018h,003h
	defb 000h                      ; screen 02h
	defb 023h,03dh,042h,042h,03dh,025h
	defb 037h,03eh,031h,037h,03eh,031h
	defb 025h,029h,02ah,02bh,02ch,023h
	defb 037h,03ah,03bh,03bh,03bh,03ch
	defb 008h,01ch,01eh,022h,01ch,01dh
	defb 010h,01fh,020h,021h,01fh,039h
	defb 000h                      ; screen 03h
	defb 043h,035h,008h,008h,008h,011h
	defb 047h,035h,056h,057h,007h,00ch
	defb 025h,035h,05ah,05bh,014h,000h
	defb 037h,046h,05eh,05bh,012h,000h
	defb 01eh,022h,008h,00dh,00ch,000h
	defb 044h,045h,003h,00ch,000h,000h
	defb 000h                      ; screen 04h
	defb 03fh,059h,068h,068h,068h,024h
	defb 03fh,062h,06ch,06dh,06eh,031h
	defb 03fh,073h,024h,03dh,042h,058h
	defb 03fh,040h,05ch,03eh,031h,028h
	defb 03fh,063h,055h,042h,024h,048h
	defb 04eh,066h,064h,052h,053h,060h
	defb 000h                      ; screen 05h
	defb 042h,05fh,008h,029h,061h,042h
	defb 037h,072h,008h,09ah,065h,05ch
	defb 05fh,03fh,01ch,01eh,087h,055h
	defb 072h,03fh,01fh,020h,01ah,054h
	defb 03fh,023h,042h,026h,025h,054h
	defb 04eh,067h,069h,06ah,069h,064h
	defb 000h                      ; screen 06h
	defb 024h,024h,024h,058h,058h,015h
	defb 037h,037h,075h,028h,049h,011h
	defb 059h,042h,024h,025h,054h,014h
	defb 062h,076h,076h,037h,08bh,013h
	defb 073h,024h,042h,024h,027h,012h
	defb 040h,05ch,037h,037h,074h,011h
	defb 000h                      ; screen 07h
	defb 09eh,094h,095h,09eh,0a2h,0a4h
	defb 078h,098h,070h,078h,0a6h,0a8h
	defb 077h,071h,096h,077h,071h,096h
	defb 03fh,05fh,008h,03fh,008h,008h
	defb 03fh,072h,008h,03fh,008h,01ch
	defb 03fh,04eh,04fh,04eh,04fh,090h
	defb 000h                      ; screen 08h
	defb 0a5h,0aah,04ch,04dh,050h,0a4h
	defb 09fh,0a9h,0abh,0a0h,0a1h,0a8h
	defb 079h,079h,079h,079h,079h,096h
	defb 008h,008h,008h,008h,008h,008h
	defb 01dh,01eh,01bh,01ch,01eh,022h
	defb 08fh,05dh,079h,07bh,08fh,07ch
	defb 000h                      ; screen 09h
	defb 0a5h,0a2h,09eh,0a3h,09eh,0a2h
	defb 09fh,0a6h,097h,0a7h,097h,099h
	defb 088h,093h,092h,07ah,081h,083h
	defb 086h,08eh,08dh,07dh,082h,084h
	defb 085h,08ah,089h,07eh,080h,07fh
	defb 06bh,091h,06bh,08ch,091h,051h
	defb 001h                      ; screen 0Ah
	defb 019h,019h,00bh,009h,019h,019h
	defb 019h,019h,00ah,009h,019h,019h
	defb 019h,019h,00ch,009h,016h,00eh
	defb 019h,016h,013h,001h,018h,014h
	defb 019h,017h,014h,005h,005h,007h
	defb 019h,00ah,009h,019h,019h,019h
	defb 001h                      ; screen 0Bh
	defb 019h,019h,019h,019h,019h,019h
	defb 019h,019h,019h,016h,00eh,00dh
	defb 00fh,011h,012h,017h,014h,010h
	defb 010h,015h,009h,00ch,009h,019h
	defb 019h,000h,001h,002h,009h,019h
	defb 019h,004h,005h,006h,007h,019h
	defb 001h                      ; screen 0Ch
	defb 019h,00ah,009h,019h,019h,019h
	defb 00fh,002h,003h,019h,019h,019h
	defb 010h,015h,009h,019h,019h,019h
	defb 019h,000h,001h,011h,012h,019h
	defb 019h,004h,005h,015h,009h,019h
	defb 019h,019h,019h,00ch,009h,019h
; 76A2h. Screen record list for pager_index 02h (Zanzibar 2F). 9 records of 37 bytes: a first byte that indexes tile_sets_pager_02, then 36 tile ids in rows of 6.
screens_pager_02:
	defb 000h                      ; screen 00h
	defb 048h,049h,04ah,023h,07ah,07ah
	defb 06ch,04dh,033h,023h,07ah,07ah
	defb 068h,005h,042h,00eh,024h,024h
	defb 06ch,006h,042h,078h,066h,066h
	defb 067h,070h,015h,042h,06ah,06bh
	defb 06ch,04ch,040h,06bh,041h,011h
	defb 000h                      ; screen 01h
	defb 012h,020h,010h,012h,020h,010h
	defb 01bh,020h,023h,01bh,020h,023h
	defb 025h,020h,00eh,025h,020h,00eh
	defb 066h,043h,078h,066h,043h,078h
	defb 06bh,06bh,06bh,015h,042h,06ah
	defb 011h,011h,011h,073h,06bh,041h
	defb 000h                      ; screen 02h
	defb 07ah,07ah,01bh,020h,04fh,02ah
	defb 07ah,07ah,01bh,046h,04fh,02eh
	defb 024h,024h,025h,047h,04fh,02ah
	defb 066h,004h,004h,074h,04fh,02eh
	defb 06bh,079h,04bh,018h,045h,02dh
	defb 011h,011h,011h,044h,04eh,02eh
	defb 000h                      ; screen 03h
	defb 068h,03eh,00eh,00fh,07ah,07ah
	defb 06ch,03ch,078h,023h,07ah,07ah
	defb 034h,035h,031h,023h,07ah,07ah
	defb 034h,035h,032h,00eh,024h,024h
	defb 034h,035h,032h,071h,00bh,00bh
	defb 038h,039h,032h,010h,011h,011h
	defb 001h                      ; screen 04h
	defb 03dh,041h,03eh,03fh,03fh,040h
	defb 036h,037h,034h,033h,033h,035h
	defb 032h,010h,011h,011h,012h,031h
	defb 02dh,014h,015h,015h,016h,030h
	defb 02eh,018h,019h,01ah,01bh,02fh
	defb 038h,03ch,03bh,03ah,03ch,039h
	defb 000h                      ; screen 05h
	defb 07ah,07ah,01bh,01dh,036h,037h
	defb 024h,024h,025h,01dh,036h,037h
	defb 00bh,00bh,055h,01fh,036h,037h
	defb 011h,011h,012h,01dh,03ah,03bh
	defb 07ah,07ah,01bh,058h,059h,057h
	defb 07ah,07ah,01bh,01eh,05ah,02ah
	defb 000h                      ; screen 06h
	defb 060h,061h,062h,001h,000h,001h
	defb 064h,065h,066h,003h,003h,003h
	defb 063h,008h,009h,06ah,06bh,06bh
	defb 06ch,00ch,00dh,06eh,06fh,06fh
	defb 068h,03fh,06ah,076h,00bh,00bh
	defb 06ch,03eh,010h,011h,011h,011h
	defb 000h                      ; screen 07h
	defb 000h,001h,000h,001h,000h,001h
	defb 003h,003h,004h,004h,007h,066h
	defb 06bh,015h,02fh,017h,018h,06bh
	defb 06fh,014h,022h,010h,011h,011h
	defb 055h,077h,072h,021h,07ah,07ah
	defb 012h,022h,010h,05eh,07ah,07ah
	defb 000h                      ; screen 08h
	defb 000h,001h,000h,001h,026h,027h
	defb 066h,066h,004h,007h,075h,02bh
	defb 06bh,06bh,019h,043h,04fh,029h
	defb 011h,011h,012h,01ch,07bh,07ch
	defb 07ah,07ah,01bh,01ah,07bh,07ch
	defb 07ah,07ah,01bh,01ah,07bh,07ch
; 77EFh. Screen record list for pager_index 07h (Zanzibar rear). 21 records of 37 bytes: a first byte that indexes tile_sets_pager_07, then 36 tile ids in rows of 6. It runs on into 36 more tile ids with no first byte.
screens_pager_07:
	defb 001h                      ; screen 00h
	defb 01ah,012h,01bh,000h,00fh,001h
	defb 008h,01dh,016h,017h,018h,019h
	defb 01eh,01ch,013h,014h,012h,015h
	defb 000h,001h,00fh,021h,01fh,020h
	defb 006h,007h,00eh,007h,00ah,01ch
	defb 002h,0a6h,0a5h,003h,009h,00dh
	defb 001h                      ; screen 01h
	defb 000h,00bh,001h,00ch,00fh,000h
	defb 004h,011h,019h,000h,0a7h,019h
	defb 008h,00ch,00fh,001h,001h,00fh
	defb 008h,00bh,00fh,000h,00ch,00fh
	defb 023h,020h,00fh,001h,000h,00fh
	defb 022h,022h,025h,024h,024h,026h
	defb 001h                      ; screen 02h. North bank and west bank are the path.
	defb 056h,057h,058h,057h,058h,058h
	defb 059h,05bh,063h,05dh,060h,062h
	defb 05ah,05fh,05eh,05fh,060h,087h
	defb 086h,05dh,05fh,085h,087h,062h
	defb 086h,05fh,060h,05fh,060h,085h
	defb 084h,08eh,08dh,08eh,08ah,08eh
	defb 001h                      ; screen 03h. The path is the northwest corner.
	defb 088h,062h,085h,089h,05dh,062h
	defb 085h,060h,05eh,062h,085h,089h
	defb 05fh,062h,060h,087h,061h,05fh
	defb 089h,085h,060h,089h,05fh,062h
	defb 085h,05eh,05dh,060h,060h,085h
	defb 08dh,08ah,08eh,08dh,08ah,08eh
	defb 001h                      ; screen 04h. Path: the lip under the northeast trees, and the southeast grass.
	defb 060h,061h,062h,093h,001h,00bh
	defb 05dh,05eh,05fh,094h,095h,096h
	defb 061h,060h,089h,062h,05fh,092h
	defb 087h,085h,05dh,05fh,05eh,092h
	defb 062h,05fh,069h,06bh,06bh,08fh
	defb 08eh,08dh,06ah,0a2h,0a6h,090h
	defb 001h                      ; screen 05h
	defb 000h,008h,00bh,001h,00fh,00fh
	defb 004h,02ah,01ch,013h,02fh,00fh
	defb 008h,000h,000h,029h,012h,015h
	defb 01eh,027h,00ch,02ch,01dh,02bh
	defb 00ch,029h,012h,015h,001h,02dh
	defb 001h,021h,01dh,02eh,013h,02fh
	defb 001h                      ; screen 06h
	defb 01ah,012h,012h,01bh,001h,000h
	defb 008h,01dh,01dh,031h,01ch,011h
	defb 008h,000h,00ch,008h,000h,001h
	defb 008h,001h,00bh,01eh,01ch,019h
	defb 02ah,01ch,005h,000h,001h,00fh
	defb 00ch,001h,01eh,01ch,013h,018h
	defb 001h                      ; screen 07h
	defb 000h,00bh,032h,000h,00ch,001h
	defb 011h,011h,033h,001h,00bh,000h
	defb 001h,00ch,034h,036h,007h,007h
	defb 00bh,001h,032h,01dh,038h,01dh
	defb 001h,00bh,032h,00ch,037h,007h
	defb 011h,011h,035h,001h,021h,01dh
	defb 001h                      ; screen 08h. North bank, and the two west ledges between the bushes.
	defb 056h,058h,058h,058h,058h,057h
	defb 08bh,05bh,063h,061h,05eh,05fh
	defb 007h,070h,05dh,05eh,05fh,060h
	defb 071h,072h,089h,089h,05fh,061h
	defb 007h,070h,061h,05eh,060h,05fh
	defb 073h,072h,089h,062h,061h,05fh
	defb 001h                      ; screen 09h. Hut floor and the ground in front. The water on the west is swamp. Doorway is 96h-97h and 9Ch-A1h.
	defb 06fh,050h,03ch,03dh,03eh,048h
	defb 06dh,04ch,03fh,040h,041h,049h
	defb 0a4h,04dh,042h,043h,044h,04ah
	defb 06dh,067h,045h,066h,046h,047h
	defb 0a4h,06eh,04fh,04fh,051h,065h
	defb 06ch,068h,064h,01dh,01dh,020h
	defb 001h                      ; screen 0Ah
	defb 000h,00ch,001h,00fh,00ch,001h
	defb 001h,00ch,01ah,015h,00bh,000h
	defb 000h,001h,03bh,02bh,00ch,000h
	defb 00ch,00bh,00bh,00fh,001h,00ch
	defb 000h,001h,00ch,0a7h,019h,000h
	defb 001h,039h,000h,00ch,00fh,03ah
	defb 000h                      ; screen 0Bh
	defb 000h,001h,001h,002h,001h,003h
	defb 000h,002h,001h,002h,002h,003h
	defb 000h,002h,002h,001h,001h,003h
	defb 000h,002h,001h,002h,002h,003h
	defb 000h,001h,002h,001h,001h,003h
	defb 008h,004h,001h,005h,006h,020h
	defb 001h                      ; screen 0Ch
	defb 050h,03ch,03dh,03eh,048h,000h
	defb 04ch,03fh,040h,041h,049h,03ah
	defb 04dh,042h,043h,044h,04ah,00fh
	defb 04bh,046h,045h,045h,047h,00fh
	defb 04eh,051h,04fh,04fh,052h,054h
	defb 09ch,053h,053h,010h,055h,000h
	defb 000h                      ; screen 0Dh. Open floor. figures_draw blits the five figures.
	defb 000h,001h,001h,001h,001h,003h
	defb 000h,034h,034h,034h,034h,033h
	defb 028h,02ch,01fh,01fh,030h,023h
	defb 02eh,024h,034h,034h,031h,027h
	defb 02dh,01ch,01dh,01fh,032h,02bh
	defb 000h,001h,001h,001h,001h,003h
	defb 000h                      ; screen 0Eh
	defb 000h,002h,019h,019h,036h,037h
	defb 025h,026h,01dh,01fh,01eh,038h
	defb 029h,02ah,011h,012h,013h,035h
	defb 021h,022h,015h,016h,017h,039h
	defb 02eh,02fh,019h,01ah,01bh,03ah
	defb 02dh,01ch,01dh,01eh,01fh,038h
	defb 000h                      ; screen 0Fh
	defb 000h,002h,001h,001h,002h,003h
	defb 03bh,014h,011h,057h,059h,05fh
	defb 03dh,018h,015h,058h,05bh,05eh
	defb 03ch,010h,019h,03eh,05ch,05dh
	defb 02eh,02fh,040h,041h,044h,042h
	defb 02dh,01ch,015h,015h,045h,043h
	defb 000h                      ; screen 10h
	defb 000h,001h,002h,002h,001h,001h
	defb 000h,001h,001h,002h,002h,002h
	defb 000h,001h,046h,001h,001h,002h
	defb 000h,002h,03fh,001h,046h,001h
	defb 000h,001h,001h,001h,03fh,002h
	defb 000h,001h,002h,001h,002h,047h
	defb 000h                      ; screen 11h
	defb 001h,002h,001h,002h,001h,003h
	defb 001h,001h,002h,001h,001h,003h
	defb 001h,002h,001h,001h,002h,003h
	defb 001h,001h,001h,001h,002h,003h
	defb 001h,001h,001h,002h,001h,003h
	defb 00eh,00eh,00eh,00eh,00eh,00fh
	defb 000h                      ; screen 12h
	defb 000h,04ch,051h,051h,04fh,00ch
	defb 000h,050h,051h,051h,052h,007h
	defb 000h,04ch,053h,054h,04fh,001h
	defb 000h,055h,056h,056h,049h,002h
	defb 000h,001h,001h,001h,001h,001h
	defb 000h,001h,001h,001h,001h,002h
	defb 000h                      ; screen 13h
	defb 006h,006h,006h,006h,006h,00ah
	defb 00dh,00dh,00dh,00dh,00dh,00bh
	defb 002h,046h,002h,001h,002h,003h
	defb 001h,03fh,002h,001h,046h,003h
	defb 002h,001h,002h,001h,03fh,003h
	defb 001h,001h,002h,001h,002h,003h
	defb 000h                      ; screen 14h
	defb 000h,001h,001h,001h,001h,003h
	defb 000h,001h,001h,001h,001h,003h
	defb 000h,001h,001h,001h,001h,003h
	defb 000h,001h,001h,001h,001h,003h
	defb 000h,048h,04ah,04ah,04bh,003h
	defb 000h,04ch,04dh,04eh,04fh,003h
; 7AF8h. 36 tile ids, 6 by 6, with no first byte.
screen_forest_lost:
	defb 000h,001h,000h,00ch,00fh,00ch
	defb 00bh,03ah,00ch,01ah,015h,000h
	defb 000h,00fh,039h,03bh,020h,000h
	defb 001h,00fh,01eh,01ch,019h,03ah
	defb 011h,02fh,01ah,012h,015h,0a7h
	defb 000h,000h,03bh,01dh,02bh,00bh
; 7B1Ch. Screen record list for pager_index 09h (Tower exterior). 5 records of 37 bytes: a first byte that indexes tile_sets_pager_09, then 36 tile ids in rows of 6.
screens_pager_09:
	defb 000h                      ; screen 00h
	defb 0bdh,0bch,0bdh,0bch,0e1h,0bch
	defb 0ach,0c4h,0c5h,0c0h,0e0h,0c0h
	defb 0b0h,0c8h,0c9h,0c8h,0b1h,0dch
	defb 0b4h,0d4h,0d4h,0b2h,0b5h,0e2h
	defb 0b4h,0d8h,0d6h,0b6h,0aeh,03eh
	defb 0b8h,0b9h,0b9h,0bah,0b9h,0bah
	defb 000h                      ; screen 01h
	defb 0bdh,0cch,0cdh,0ceh,0cfh,0bch
	defb 0c1h,0d0h,0d1h,0d2h,0d3h,0c0h
	defb 0c9h,0c8h,0d6h,0d6h,0c9h,0c8h
	defb 0e2h,0d4h,0b2h,0adh,0d4h,0d4h
	defb 03eh,0e3h,0b6h,0adh,0d8h,0d6h
	defb 0d9h,0adh,0adh,0adh,0adh,0dah
	defb 000h                      ; screen 02h
	defb 0bdh,0bch,0bdh,0bch,0bdh,0bch
	defb 0c1h,0c0h,0c1h,0beh,0bfh,0ddh
	defb 0c9h,0c8h,0c9h,0c2h,0c3h,0deh
	defb 0d4h,0b2h,0b3h,0c6h,0c7h,0d7h
	defb 0d6h,0b6h,0b7h,0cah,0cbh,0d7h
	defb 0b9h,0bah,0bbh,0afh,0dfh,0dbh
	defb 001h                      ; screen 03h
	defb 019h,019h,019h,019h,019h,019h
	defb 019h,019h,019h,016h,00dh,00fh
	defb 019h,01bh,01eh,018h,014h,010h
	defb 019h,021h,01dh,005h,007h,019h
	defb 019h,020h,01fh,025h,024h,00eh
	defb 019h,01ch,01ah,022h,023h,010h
	defb 001h                      ; screen 04h
	defb 019h,019h,019h,019h,019h,019h
	defb 00eh,00dh,00eh,00fh,011h,012h
	defb 010h,010h,010h,010h,015h,009h
	defb 019h,019h,019h,019h,008h,009h
	defb 00fh,00eh,00dh,00eh,002h,009h
	defb 010h,010h,010h,010h,006h,007h
; 7BD5h. Screen record list for pager_index 0Ah (Tower rear). 25 records of 37 bytes: a first byte that indexes tile_sets_pager_0a, then 36 tile ids in rows of 6.
screens_pager_0a:
	defb 000h                      ; screen 00h
	defb 009h,00ah,00fh,00fh,00fh,000h
	defb 00dh,00eh,00fh,002h,003h,004h
	defb 008h,010h,003h,000h,015h,00fh
	defb 008h,090h,015h,004h,005h,00fh
	defb 008h,018h,019h,000h,000h,003h
	defb 001h,00ch,00bh,006h,011h,007h
	defb 000h                      ; screen 01h
	defb 056h,03ch,03ch,03ch,03ch,024h
	defb 017h,014h,014h,014h,014h,008h
	defb 017h,020h,012h,012h,012h,008h
	defb 017h,021h,00fh,00fh,00fh,008h
	defb 01ah,026h,01ch,027h,028h,01fh
	defb 01eh,01dh,01dh,01dh,01dh,01bh
	defb 000h                      ; screen 02h
	defb 022h,022h,022h,023h,043h,022h
	defb 00fh,000h,000h,003h,00fh,00fh
	defb 00fh,004h,016h,005h,00fh,000h
	defb 00fh,00fh,002h,003h,00fh,004h
	defb 00fh,000h,000h,015h,000h,003h
	defb 00ch,006h,011h,007h,006h,007h
	defb 000h                      ; screen 03h
	defb 022h,023h,043h,022h,022h,077h
	defb 00fh,069h,066h,067h,06ch,035h
	defb 000h,070h,06ah,06bh,072h,03bh
	defb 004h,071h,06eh,06fh,06dh,04ch
	defb 00fh,075h,016h,016h,040h,04ch
	defb 00ch,00ch,00ch,00ch,00ch,076h
	defb 000h                      ; screen 04h
	defb 04dh,00fh,00fh,00fh,00fh,035h
	defb 053h,037h,052h,029h,02ah,034h
	defb 092h,036h,036h,02dh,02eh,092h
	defb 092h,092h,092h,02dh,044h,092h
	defb 073h,023h,043h,02ch,02bh,048h
	defb 074h,00ah,00fh,00fh,00fh,002h
	defb 000h                      ; screen 05h
	defb 027h,028h,026h,01ch,027h,028h
	defb 062h,03ch,05fh,038h,038h,038h
	defb 063h,014h,015h,093h,064h,00fh
	defb 061h,065h,019h,045h,068h,03ah
	defb 060h,00fh,00fh,049h,015h,035h
	defb 053h,032h,052h,032h,052h,034h
	defb 000h                      ; screen 06h
	defb 028h,028h,028h,028h,028h,028h
	defb 038h,038h,000h,000h,05fh,038h
	defb 00fh,00fh,004h,016h,005h,03ah
	defb 033h,032h,033h,052h,037h,034h
	defb 092h,092h,092h,092h,036h,092h
	defb 092h,092h,092h,092h,092h,092h
	defb 000h                      ; screen 07h
	defb 028h,028h,028h,028h,028h,028h
	defb 038h,038h,038h,038h,038h,038h
	defb 039h,00fh,00fh,03eh,03fh,03ah
	defb 03dh,03eh,03fh,02fh,00eh,035h
	defb 04dh,02fh,00eh,00fh,00fh,04ch
	defb 03dh,00fh,00fh,00fh,00fh,03bh
	defb 000h                      ; screen 08h
	defb 028h,028h,028h,028h,028h,028h
	defb 038h,046h,047h,050h,047h,038h
	defb 039h,04ah,04bh,054h,04bh,03ah
	defb 03dh,04eh,04fh,04eh,04fh,04ch
	defb 031h,032h,033h,052h,037h,034h
	defb 092h,092h,092h,092h,036h,092h
	defb 000h                      ; screen 09h
	defb 028h,028h,028h,028h,028h,028h
	defb 038h,038h,038h,038h,042h,095h
	defb 039h,00fh,00fh,00fh,041h,094h
	defb 03dh,00fh,00fh,00fh,045h,099h
	defb 04dh,00fh,00fh,00fh,049h,015h
	defb 053h,032h,052h,032h,032h,032h
	defb 000h                      ; screen 0Ah
	defb 028h,026h,00fh,058h,057h,05bh
	defb 096h,038h,05dh,059h,05ah,05ch
	defb 098h,00fh,00fh,010h,003h,05eh
	defb 097h,00fh,00fh,090h,015h,05eh
	defb 00fh,00fh,00fh,018h,019h,01ah
	defb 032h,052h,033h,052h,032h,033h
	defb 000h                      ; screen 0Bh
	defb 07ch,07eh,07fh,07dh,07dh,002h
	defb 07ch,07eh,07fh,07eh,07fh,081h
	defb 07ch,084h,083h,07dh,07eh,07dh
	defb 07ch,002h,083h,07eh,07fh,07eh
	defb 07ch,081h,082h,07fh,07dh,088h
	defb 085h,086h,08dh,08eh,08fh,087h
	defb 000h                      ; screen 0Ch
	defb 002h,083h,07dh,07fh,07dh,08ah
	defb 081h,082h,07fh,084h,083h,08ah
	defb 07eh,07eh,07dh,081h,082h,08ah
	defb 07dh,07eh,084h,083h,07dh,08ah
	defb 088h,07fh,081h,082h,07eh,08ah
	defb 087h,08ch,086h,086h,086h,089h
	defb 001h                      ; screen 0Dh
	defb 022h,012h,019h,003h,008h,009h
	defb 022h,013h,019h,00dh,00eh,00eh
	defb 022h,019h,019h,010h,023h,023h
	defb 061h,051h,050h,050h,052h,031h
	defb 04bh,04dh,032h,009h,04eh,01ah
	defb 062h,068h,067h,067h,066h,060h
	defb 001h                      ; screen 0Eh
	defb 00ah,00bh,01dh,012h,003h,042h
	defb 017h,015h,01dh,013h,014h,016h
	defb 021h,020h,035h,019h,01eh,01fh
	defb 031h,044h,046h,019h,045h,031h
	defb 01ah,01ah,047h,019h,048h,01ah
	defb 060h,063h,019h,064h,05fh,05fh
	defb 001h                      ; screen 0Fh
	defb 032h,009h,00bh,01dh,022h,05ch
	defb 00eh,00eh,00fh,01dh,022h,05ch
	defb 023h,023h,018h,035h,022h,05ch
	defb 031h,036h,031h,036h,049h,05ch
	defb 01ah,01ah,01ah,01ah,053h,05ch
	defb 060h,05fh,05fh,060h,05fh,05eh
	defb 000h                      ; screen 10h
	defb 080h,078h,079h,07ah,07bh,078h
	defb 07ch,088h,088h,07dh,07dh,07eh
	defb 07ch,002h,002h,083h,07eh,07fh
	defb 07ch,081h,081h,082h,07fh,07dh
	defb 07ch,07dh,07eh,07dh,07fh,07eh
	defb 07ch,07dh,07fh,07eh,07dh,084h
	defb 000h                      ; screen 11h
	defb 078h,078h,078h,078h,078h,08bh
	defb 07fh,07eh,07fh,088h,088h,08ah
	defb 07eh,07dh,07fh,002h,002h,025h
	defb 07fh,07eh,07dh,081h,002h,025h
	defb 07dh,07fh,084h,083h,081h,08ah
	defb 084h,083h,081h,082h,07dh,08ah
	defb 001h                      ; screen 12h
	defb 022h,019h,003h,008h,009h,00ah
	defb 022h,019h,00dh,02dh,00eh,00eh
	defb 022h,019h,010h,03eh,023h,023h
	defb 022h,011h,019h,05dh,039h,03ah
	defb 022h,012h,019h,057h,000h,001h
	defb 022h,012h,019h,00ch,004h,005h
	defb 001h                      ; screen 13h
	defb 00bh,01dh,012h,019h,057h,004h
	defb 00fh,01dh,013h,019h,003h,02ch
	defb 018h,035h,019h,019h,00dh,00eh
	defb 03bh,01ch,04fh,019h,010h,023h
	defb 002h,055h,01dh,019h,03ch,039h
	defb 006h,007h,01dh,011h,057h,004h
	defb 001h                      ; screen 14h
	defb 005h,006h,055h,01dh,022h,05ch
	defb 032h,033h,00bh,01dh,022h,05ch
	defb 00eh,017h,015h,01dh,04ah,05ah
	defb 023h,021h,020h,035h,04bh,05bh
	defb 03ah,03bh,01ch,04fh,022h,05ch
	defb 005h,006h,055h,01dh,022h,05ch
	defb 002h                      ; screen 15h
	defb 050h,03ch,03dh,03eh,048h,000h
	defb 04ch,03fh,040h,041h,049h,03ah
	defb 04dh,042h,043h,044h,04ah,00fh
	defb 04bh,046h,045h,045h,047h,00fh
	defb 04eh,051h,04fh,04fh,0a3h,0a0h
	defb 09fh,09eh,0a8h,0aah,0a9h,0a1h
	defb 001h                      ; screen 16h
	defb 030h,025h,026h,024h,025h,026h
	defb 034h,00eh,028h,029h,037h,02ah
	defb 038h,023h,00ch,000h,001h,002h
	defb 022h,019h,00ch,000h,001h,002h
	defb 022h,019h,00ch,000h,001h,002h
	defb 022h,019h,00ch,004h,005h,006h
	defb 001h                      ; screen 17h
	defb 025h,026h,03fh,000h,001h,001h
	defb 058h,00eh,041h,004h,005h,005h
	defb 007h,043h,003h,008h,009h,02fh
	defb 056h,01dh,00dh,00eh,00eh,00eh
	defb 007h,01dh,010h,023h,023h,023h
	defb 007h,01dh,011h,019h,03ch,039h
	defb 001h                      ; screen 18h
	defb 002h,040h,025h,026h,054h,059h
	defb 006h,03dh,00eh,00eh,04bh,065h
	defb 00ah,00bh,043h,018h,022h,05ch
	defb 00eh,00fh,01dh,019h,04ah,05ah
	defb 023h,018h,035h,019h,04bh,05bh
	defb 03ah,03bh,01ch,04fh,022h,05ch
; 7F72h. Screen record list for pager_index 11h (Prison escape). 6 records of 37 bytes: a first byte that indexes tile_sets_pager_07, then 36 tile ids in rows of 6. It runs on into 36 more tile ids with no first byte.
screens_pager_11:
	defb 001h                      ; screen 00h
	defb 076h,03ch,03dh,03eh,079h,00ch
	defb 076h,03fh,040h,041h,097h,001h
	defb 077h,042h,074h,044h,078h,00bh
	defb 099h,075h,075h,075h,098h,007h
	defb 09bh,003h,003h,003h,09dh,01dh
	defb 001h,016h,053h,053h,055h,000h
	defb 001h                      ; screen 01h
	defb 000h,00ch,032h,00ch,001h,00bh
	defb 001h,000h,032h,001h,00ch,001h
	defb 00bh,001h,032h,00bh,000h,001h
	defb 007h,007h,07bh,000h,00bh,001h
	defb 01dh,01dh,01dh,00bh,001h,00ch
	defb 00bh,001h,00ch,000h,001h,001h
	defb 001h                      ; screen 02h
	defb 00ch,001h,00bh,032h,001h,000h
	defb 001h,000h,00ch,032h,00ch,00bh
	defb 000h,00ch,000h,032h,001h,000h
	defb 00ch,001h,07dh,07bh,000h,00ch
	defb 001h,00ch,032h,01dh,00bh,000h
	defb 000h,001h,032h,001h,000h,000h
	defb 001h                      ; screen 03h
	defb 00ch,000h,00ch,032h,001h,000h
	defb 000h,00ch,00bh,032h,000h,00ch
	defb 001h,000h,000h,034h,07ch,000h
	defb 00ch,00bh,000h,021h,07eh,001h
	defb 00bh,00ch,000h,07dh,07bh,00ch
	defb 000h,000h,000h,032h,01dh,001h
	defb 001h                      ; screen 04h
	defb 00ch,00bh,032h,00bh,000h,00ch
	defb 001h,000h,032h,001h,00ch,000h
	defb 001h,00bh,032h,00bh,001h,001h
	defb 00bh,00ch,032h,000h,001h,00bh
	defb 000h,001h,034h,07ch,00ch,000h
	defb 001h,000h,021h,07eh,001h,000h
	defb 001h                      ; screen 05h
	defb 001h,000h,00bh,001h,00bh,000h
	defb 00ch,083h,007h,007h,07fh,00ch
	defb 000h,09ah,003h,003h,07ah,00bh
	defb 001h,09ah,003h,003h,07ah,000h
	defb 00bh,09ch,080h,053h,055h,00bh
	defb 00ch,000h,032h,000h,00ch,001h
; 8050h. 36 tile ids, 6 by 6, with no first byte.
screen_slide:
	defb 019h,019h,020h,01fh,019h,019h
	defb 019h,019h,020h,01fh,019h,019h
	defb 019h,019h,020h,01fh,019h,019h
	defb 019h,019h,020h,01fh,019h,019h
	defb 019h,019h,020h,01fh,019h,019h
	defb 019h,019h,020h,01fh,019h,019h
; 8074h. Tile set base. 228 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to E3h.
tileset_zanzibar_exterior_0:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 00h
	defb 003h,002h,001h,003h,002h,003h,04eh,015h,04eh,03ah,02bh,02eh,02bh,02ch,02dh,02eh; tile 01h
	defb 001h,002h,003h,002h,04eh,03ah,04dh,04fh,02bh,02ch,02dh,02eh,030h,031h,032h,080h; tile 02h
	defb 003h,002h,001h,003h,002h,003h,002h,003h,04eh,03ah,04dh,02fh,02bh,02ch,02dh,02eh; tile 03h
	defb 080h,080h,048h,012h,080h,080h,03eh,049h,080h,080h,03bh,052h,080h,080h,03dh,011h; tile 04h
	defb 080h,048h,049h,012h,080h,080h,03eh,00bh,080h,080h,03bh,013h,080h,080h,03dh,011h; tile 05h
	defb 080h,080h,048h,011h,080h,080h,052h,002h,080h,03ch,00bh,001h,080h,03dh,011h,002h; tile 06h
	defb 002h,003h,003h,002h,001h,002h,001h,003h,00fh,039h,04dh,04fh,010h,037h,042h,080h; tile 07h
	defb 003h,002h,003h,002h,002h,003h,002h,001h,003h,002h,002h,003h,001h,003h,002h,002h; tile 08h
	defb 030h,031h,032h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 09h
	defb 080h,080h,03eh,00bh,080h,080h,03fh,015h,080h,080h,03fh,040h,080h,080h,041h,02eh; tile 0Ah
	defb 003h,002h,001h,003h,04eh,003h,002h,003h,02bh,04dh,03ah,02fh,02bh,02ch,02dh,02eh; tile 0Bh
	defb 00fh,036h,080h,080h,050h,037h,080h,080h,02bh,038h,080h,080h,02dh,080h,080h,080h; tile 0Ch
	defb 002h,001h,003h,002h,001h,002h,002h,039h,00fh,039h,04eh,037h,010h,037h,042h,036h; tile 0Dh
	defb 003h,001h,009h,003h,04eh,03ah,049h,012h,02bh,02ch,03eh,013h,030h,031h,03dh,011h; tile 0Eh
	defb 080h,048h,012h,002h,080h,03eh,00bh,003h,080h,03bh,013h,002h,080h,03dh,011h,001h; tile 0Fh
	defb 002h,002h,003h,001h,001h,002h,003h,002h,04eh,03ah,051h,002h,02bh,02ch,03bh,00bh; tile 10h
	defb 00eh,033h,080h,080h,010h,035h,080h,080h,00fh,036h,080h,080h,010h,037h,080h,080h; tile 11h
	defb 001h,046h,037h,080h,010h,035h,036h,080h,00fh,036h,080h,080h,010h,037h,080h,080h; tile 12h
	defb 002h,00eh,033h,080h,003h,010h,035h,080h,001h,00fh,036h,080h,002h,010h,037h,080h; tile 13h
	defb 002h,045h,080h,080h,003h,010h,036h,080h,001h,00fh,036h,080h,002h,010h,037h,080h; tile 14h
	defb 00eh,033h,080h,080h,046h,035h,080h,080h,045h,036h,080h,080h,010h,036h,080h,080h; tile 15h
	defb 002h,076h,077h,028h,003h,076h,077h,028h,003h,078h,079h,028h,002h,025h,026h,027h; tile 16h
	defb 002h,003h,002h,003h,001h,076h,077h,009h,003h,076h,077h,028h,002h,076h,077h,028h; tile 17h
	defb 003h,002h,001h,003h,051h,003h,002h,003h,03fh,04dh,04eh,02fh,02bh,02ch,02dh,02eh; tile 18h
	defb 080h,080h,03fh,015h,080h,080h,03fh,040h,080h,080h,041h,02eh,080h,080h,080h,080h; tile 19h
	defb 005h,003h,002h,096h,003h,002h,002h,096h,002h,001h,003h,096h,003h,002h,003h,096h; tile 1Ah
	defb 0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0cbh,0c8h,0cdh,0d2h,0d3h,0c9h,0cch,0ceh,0d4h; tile 1Bh
	defb 0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0cbh,0c8h,0cdh,0c7h,0d0h,0c9h,0cch,0ceh,0d4h; tile 1Ch
	defb 0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0cbh,0c6h,0d1h,0c7h,0d0h,0c9h,0cch,0ceh,0d4h; tile 1Dh
	defb 0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0cbh,0c6h,0d1h,0d2h,0d3h,0c9h,0cch,0ceh,0d4h; tile 1Eh
	defb 007h,005h,004h,006h,003h,001h,003h,002h,003h,002h,002h,003h,002h,003h,003h,002h; tile 1Fh
	defb 005h,005h,004h,006h,001h,002h,003h,002h,003h,002h,001h,003h,002h,003h,003h,002h; tile 20h
	defb 005h,002h,002h,001h,002h,003h,002h,002h,003h,002h,002h,003h,002h,001h,003h,002h; tile 21h
	defb 003h,003h,002h,003h,001h,002h,003h,002h,008h,003h,002h,001h,004h,002h,003h,002h; tile 22h
	defb 09ah,097h,097h,097h,09bh,091h,091h,091h,09bh,091h,091h,091h,092h,091h,091h,091h; tile 23h
	defb 098h,097h,097h,097h,090h,091h,091h,091h,090h,091h,091h,091h,090h,091h,091h,091h; tile 24h
	defb 098h,097h,097h,099h,090h,091h,091h,09bh,090h,091h,091h,09bh,090h,091h,091h,092h; tile 25h
	defb 098h,097h,097h,097h,090h,091h,091h,091h,090h,09ch,09dh,091h,090h,09eh,09eh,091h; tile 26h
	defb 098h,097h,097h,099h,090h,091h,091h,09bh,090h,09ch,09dh,09bh,090h,09eh,09eh,092h; tile 27h
	defb 081h,081h,081h,096h,003h,002h,002h,096h,002h,001h,003h,096h,003h,002h,003h,096h; tile 28h
	defb 06eh,06fh,06fh,06fh,070h,071h,071h,071h,072h,073h,073h,073h,074h,075h,075h,075h; tile 29h
	defb 06fh,06fh,06fh,06fh,071h,071h,071h,071h,073h,07ah,07bh,07bh,075h,075h,075h,075h; tile 2Ah
	defb 06fh,06fh,06fh,06fh,071h,071h,071h,071h,07bh,07bh,07ch,073h,075h,075h,075h,075h; tile 2Bh
	defb 06fh,06fh,06fh,06fh,071h,071h,071h,071h,073h,073h,073h,073h,075h,075h,075h,075h; tile 2Ch
	defb 082h,003h,0dfh,0e0h,082h,001h,0e3h,0e4h,082h,002h,0e7h,0e8h,082h,003h,0ebh,0ech; tile 2Dh
	defb 0e1h,0e2h,002h,003h,0e5h,0e6h,003h,002h,0e9h,0eah,008h,002h,0edh,0eeh,004h,001h; tile 2Eh
	defb 085h,002h,007h,005h,001h,003h,002h,003h,003h,002h,003h,001h,003h,002h,003h,002h; tile 2Fh
	defb 004h,005h,006h,002h,002h,003h,002h,001h,003h,002h,002h,003h,001h,003h,002h,002h; tile 30h
	defb 083h,081h,081h,081h,006h,003h,002h,002h,005h,002h,002h,003h,002h,001h,003h,002h; tile 31h
	defb 078h,079h,028h,003h,03eh,02fh,049h,012h,02bh,02ch,03eh,013h,030h,031h,03dh,011h; tile 32h
	defb 076h,077h,006h,005h,076h,077h,028h,002h,076h,077h,028h,003h,076h,077h,028h,001h; tile 33h
	defb 0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah,076h,077h,0edh,0eeh; tile 34h
	defb 082h,002h,003h,002h,082h,003h,001h,003h,082h,002h,002h,002h,082h,003h,002h,003h; tile 35h
	defb 088h,084h,081h,081h,001h,002h,003h,002h,002h,003h,002h,003h,003h,001h,002h,003h; tile 36h
	defb 081h,081h,081h,081h,002h,003h,002h,003h,003h,001h,002h,002h,002h,003h,002h,003h; tile 37h
	defb 083h,081h,081h,081h,006h,003h,002h,002h,005h,002h,002h,003h,006h,001h,003h,002h; tile 38h
	defb 005h,004h,005h,006h,001h,002h,001h,003h,00fh,039h,04dh,04fh,010h,037h,042h,080h; tile 39h
	defb 022h,023h,023h,023h,002h,003h,002h,003h,003h,001h,002h,002h,002h,003h,002h,003h; tile 3Ah
	defb 023h,023h,023h,023h,002h,003h,002h,003h,003h,001h,002h,002h,002h,003h,002h,003h; tile 3Bh
	defb 024h,084h,081h,081h,002h,003h,002h,003h,003h,001h,002h,002h,002h,003h,002h,003h; tile 3Ch
	defb 098h,097h,097h,097h,090h,091h,091h,091h,0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h; tile 3Dh
	defb 0e7h,0e8h,0e9h,0eah,0ebh,0ech,0edh,0eeh,007h,004h,005h,006h,002h,003h,002h,003h; tile 3Eh
	defb 095h,082h,002h,001h,095h,082h,003h,002h,095h,082h,001h,003h,095h,082h,002h,003h; tile 3Fh
	defb 095h,082h,002h,096h,095h,082h,003h,096h,095h,082h,001h,096h,095h,082h,002h,096h; tile 40h
	defb 095h,082h,002h,09ah,095h,082h,003h,09bh,095h,082h,001h,09bh,095h,082h,002h,092h; tile 41h
	defb 098h,097h,097h,097h,090h,091h,09fh,0a0h,090h,091h,0aah,0abh,090h,091h,091h,091h; tile 42h
	defb 099h,082h,001h,095h,09bh,082h,002h,095h,09bh,082h,003h,095h,092h,082h,003h,095h; tile 43h
	defb 004h,005h,006h,005h,002h,003h,002h,003h,04eh,03ah,04dh,02fh,02bh,02ch,02dh,02eh; tile 44h
	defb 006h,002h,001h,003h,002h,003h,04eh,015h,04eh,03ah,02bh,02eh,02bh,02ch,02dh,02eh; tile 45h
	defb 085h,002h,003h,002h,002h,003h,002h,001h,003h,002h,002h,003h,001h,003h,002h,002h; tile 46h
	defb 081h,085h,001h,095h,003h,002h,002h,095h,001h,003h,003h,095h,003h,002h,003h,095h; tile 47h
	defb 093h,003h,002h,096h,095h,001h,003h,096h,095h,002h,001h,096h,095h,003h,002h,096h; tile 48h
	defb 083h,081h,081h,096h,082h,002h,002h,096h,082h,001h,003h,096h,082h,002h,003h,096h; tile 49h
	defb 0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah,0ebh,0ech,0edh,0eeh; tile 4Ah
	defb 095h,082h,002h,088h,095h,082h,002h,003h,095h,082h,003h,002h,095h,082h,002h,003h; tile 4Bh
	defb 02fh,02eh,03ch,03fh,064h,03dh,03eh,03fh,044h,049h,049h,032h,03ah,067h,045h,046h; tile 4Ch
	defb 031h,02ch,02dh,02fh,031h,037h,030h,064h,033h,049h,049h,051h,047h,048h,067h,01ch; tile 4Dh
	defb 095h,082h,003h,002h,095h,082h,002h,003h,095h,082h,003h,003h,094h,097h,097h,097h; tile 4Eh
	defb 002h,003h,001h,003h,003h,002h,003h,002h,003h,002h,003h,003h,097h,097h,097h,097h; tile 4Fh
	defb 02eh,03ch,02bh,02eh,03dh,03eh,010h,03bh,052h,053h,043h,040h,01dh,01eh,038h,041h; tile 50h
	defb 002h,003h,003h,096h,003h,002h,003h,096h,003h,002h,003h,096h,097h,097h,097h,094h; tile 51h
	defb 083h,081h,081h,081h,082h,001h,002h,003h,082h,002h,0dfh,0e0h,082h,002h,0e3h,0e4h; tile 52h
	defb 081h,081h,081h,081h,003h,002h,001h,002h,0e1h,0e2h,003h,003h,0e5h,0e6h,002h,001h; tile 53h
	defb 082h,003h,002h,096h,082h,003h,003h,096h,082h,001h,002h,096h,082h,002h,003h,096h; tile 54h
	defb 082h,002h,002h,094h,082h,001h,003h,096h,082h,003h,002h,096h,082h,002h,003h,096h; tile 55h
	defb 001h,003h,002h,003h,002h,003h,002h,002h,0a1h,0ach,0adh,0a2h,0a5h,0a6h,0b0h,0b1h; tile 56h
	defb 002h,002h,003h,002h,003h,001h,002h,002h,08eh,002h,003h,002h,08bh,002h,002h,003h; tile 57h
	defb 098h,097h,097h,094h,090h,091h,091h,096h,090h,091h,091h,096h,090h,091h,091h,096h; tile 58h
	defb 093h,097h,097h,097h,095h,091h,091h,091h,095h,091h,091h,091h,095h,091h,091h,091h; tile 59h
	defb 0b2h,0b3h,0b6h,0a9h,0b8h,0b7h,0b6h,0b9h,0a8h,0b7h,0b6h,0b9h,0bah,0bbh,0a7h,0bch; tile 5Ah
	defb 005h,003h,002h,003h,006h,002h,003h,002h,005h,002h,001h,002h,004h,003h,002h,002h; tile 5Bh
	defb 083h,081h,081h,081h,082h,003h,002h,003h,082h,002h,001h,003h,082h,003h,003h,002h; tile 5Ch
	defb 005h,006h,004h,006h,002h,003h,002h,002h,003h,002h,002h,003h,093h,002h,003h,002h; tile 5Dh
	defb 0b4h,080h,080h,0b5h,0aeh,0bdh,0bdh,0afh,0a3h,0beh,0beh,0a4h,007h,004h,006h,006h; tile 5Eh
	defb 093h,003h,002h,002h,095h,001h,003h,003h,095h,002h,001h,002h,095h,003h,002h,003h; tile 5Fh
	defb 095h,089h,002h,096h,095h,082h,003h,096h,095h,082h,001h,096h,095h,082h,002h,096h; tile 60h
	defb 06fh,06fh,06fh,096h,071h,071h,071h,096h,073h,073h,073h,096h,075h,075h,075h,096h; tile 61h
	defb 095h,083h,081h,081h,095h,082h,003h,002h,095h,082h,001h,003h,095h,082h,002h,003h; tile 62h
	defb 09ah,097h,097h,099h,09bh,091h,091h,09bh,09bh,09ch,09dh,09bh,092h,09eh,09eh,092h; tile 63h
	defb 085h,003h,001h,096h,003h,002h,003h,096h,003h,002h,003h,096h,097h,097h,097h,094h; tile 64h
	defb 023h,023h,023h,096h,002h,003h,002h,096h,003h,001h,002h,096h,002h,003h,002h,096h; tile 65h
	defb 088h,086h,087h,081h,003h,002h,003h,002h,003h,002h,003h,003h,097h,097h,097h,097h; tile 66h
	defb 088h,084h,081h,081h,003h,002h,003h,002h,003h,002h,003h,003h,097h,097h,097h,097h; tile 67h
	defb 098h,097h,097h,097h,090h,091h,091h,091h,0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0cbh; tile 68h
	defb 081h,081h,081h,081h,003h,002h,003h,002h,003h,002h,003h,003h,097h,097h,097h,097h; tile 69h
	defb 081h,086h,087h,081h,003h,002h,003h,002h,003h,002h,003h,003h,097h,097h,097h,097h; tile 6Ah
	defb 002h,003h,002h,08ch,002h,002h,003h,002h,003h,001h,002h,002h,097h,097h,097h,097h; tile 6Bh
	defb 0c8h,0cdh,0c7h,0d0h,0c9h,0cch,0ceh,0d4h,007h,004h,005h,006h,002h,003h,002h,003h; tile 6Ch
	defb 0c6h,0d1h,0c7h,0d0h,0c9h,0cch,0ceh,0d4h,006h,004h,005h,006h,002h,003h,002h,003h; tile 6Dh
	defb 0c6h,0d1h,0d2h,0d3h,0c9h,0cch,0ceh,0d4h,006h,005h,005h,004h,002h,003h,002h,003h; tile 6Eh
	defb 002h,003h,002h,096h,003h,002h,002h,096h,002h,001h,003h,096h,003h,002h,003h,096h; tile 6Fh
	defb 011h,059h,028h,029h,011h,05ah,028h,029h,011h,05bh,026h,013h,011h,05bh,06eh,02bh; tile 70h
	defb 004h,006h,005h,006h,006h,003h,002h,003h,003h,003h,002h,003h,002h,003h,001h,002h; tile 71h
	defb 095h,089h,002h,001h,095h,082h,003h,002h,095h,082h,001h,003h,095h,082h,002h,003h; tile 72h
	defb 095h,082h,002h,094h,095h,082h,003h,096h,095h,082h,001h,096h,095h,082h,002h,096h; tile 73h
	defb 081h,086h,087h,081h,003h,002h,003h,002h,003h,002h,003h,003h,002h,001h,003h,002h; tile 74h
	defb 081h,081h,081h,081h,003h,002h,003h,003h,0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h; tile 75h
	defb 081h,081h,081h,081h,002h,003h,001h,002h,0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0cbh; tile 76h
	defb 095h,083h,019h,01ah,095h,082h,007h,006h,095h,082h,003h,003h,095h,082h,001h,002h; tile 77h
	defb 093h,05eh,02ah,016h,095h,05eh,017h,018h,095h,05eh,02ah,016h,095h,05eh,017h,018h; tile 78h
	defb 004h,006h,005h,006h,002h,003h,002h,003h,003h,001h,002h,003h,003h,003h,002h,002h; tile 79h
	defb 005h,006h,006h,005h,006h,002h,003h,002h,002h,003h,001h,002h,0c4h,0bfh,0c3h,0d8h; tile 7Ah
	defb 005h,006h,005h,006h,003h,002h,003h,003h,003h,003h,001h,002h,09ah,097h,097h,097h; tile 7Bh
	defb 006h,003h,002h,002h,002h,003h,002h,003h,002h,002h,003h,002h,097h,097h,097h,097h; tile 7Ch
	defb 0c5h,0bfh,0b9h,0b8h,0c5h,0dah,0ddh,0d9h,0dch,0c6h,0c7h,0dbh,0c9h,0cah,0c0h,0c8h; tile 7Dh
	defb 0deh,0cch,0cbh,0cdh,0d4h,0d5h,0d3h,0ceh,0d6h,0d7h,0d2h,0cfh,0c1h,0c2h,0d1h,0d0h; tile 7Eh
	defb 080h,080h,0b5h,096h,0bdh,0bdh,0afh,096h,0beh,0beh,0a4h,096h,006h,005h,006h,096h; tile 7Fh
	defb 0deh,0cch,0cbh,0b4h,0d4h,0d5h,0d3h,0aeh,0d6h,0d7h,0d2h,0a3h,0c1h,0c2h,0d1h,006h; tile 80h
	defb 004h,005h,019h,01ah,003h,002h,007h,005h,002h,002h,003h,0a1h,0c4h,0bfh,0c3h,0a5h; tile 81h
	defb 0c5h,0bfh,0b9h,0b2h,0c5h,0dah,0ddh,0b8h,0dch,0c6h,0c7h,0a8h,0c9h,0cah,0c0h,0bah; tile 82h
	defb 005h,006h,005h,096h,006h,001h,002h,096h,0ach,0adh,0a2h,096h,0a6h,0b0h,0b1h,096h; tile 83h
	defb 0b3h,0b6h,0a9h,096h,0b7h,0b6h,0b9h,096h,0b7h,0b6h,0b9h,096h,0bbh,0a7h,0bch,096h; tile 84h
	defb 003h,003h,003h,0cdh,002h,003h,003h,0ceh,003h,002h,002h,0cfh,002h,001h,003h,0d0h; tile 85h
	defb 003h,002h,002h,0b8h,002h,001h,003h,0d9h,002h,003h,002h,0dbh,002h,003h,002h,0c8h; tile 86h
	defb 002h,003h,002h,096h,003h,002h,002h,096h,008h,001h,003h,096h,006h,002h,003h,096h; tile 87h
	defb 03bh,00eh,005h,006h,006h,005h,003h,002h,003h,001h,002h,002h,002h,002h,003h,0d8h; tile 88h
	defb 0d4h,0d5h,0d3h,0cdh,0d6h,0d7h,0d2h,0ceh,0c1h,0c2h,0d1h,0cfh,08dh,002h,08ch,0d0h; tile 89h
	defb 0deh,0cch,0cbh,0ceh,0d4h,0d5h,0d3h,0cfh,0d6h,0d7h,0d2h,0d0h,0c1h,0c2h,0d1h,004h; tile 8Ah
	defb 085h,003h,001h,096h,003h,002h,002h,096h,001h,003h,003h,096h,003h,002h,003h,096h; tile 8Bh
	defb 08dh,002h,08ch,00fh,002h,003h,002h,001h,003h,002h,002h,003h,097h,097h,097h,097h; tile 8Ch
	defb 07ah,07bh,078h,0b8h,07ah,07bh,079h,0d9h,0c9h,0cah,0c0h,0dbh,0deh,0cch,0cbh,0c8h; tile 8Dh
	defb 0c5h,0bfh,0b9h,076h,0c5h,0dah,0ddh,079h,0dch,0c6h,0c7h,0c8h,0c9h,0cah,0c0h,0cdh; tile 8Eh
	defb 005h,006h,004h,006h,003h,002h,003h,002h,003h,002h,003h,003h,097h,097h,097h,097h; tile 8Fh
	defb 007h,006h,004h,005h,003h,002h,003h,002h,003h,002h,003h,003h,097h,097h,097h,097h; tile 90h
	defb 08dh,002h,08ch,08dh,002h,003h,002h,001h,003h,002h,002h,003h,097h,097h,097h,097h; tile 91h
	defb 006h,006h,019h,01ah,002h,001h,007h,006h,003h,002h,003h,002h,002h,002h,075h,0d8h; tile 92h
	defb 006h,005h,006h,005h,003h,002h,003h,002h,002h,003h,001h,002h,0c4h,0bfh,0c3h,074h; tile 93h
	defb 059h,06fh,070h,070h,05ah,061h,062h,062h,058h,040h,040h,05ch,05bh,022h,023h,035h; tile 94h
	defb 071h,059h,02bh,02eh,063h,05ah,010h,03bh,05dh,058h,040h,040h,011h,05bh,024h,025h; tile 95h
	defb 00ch,00dh,06eh,010h,003h,007h,005h,005h,002h,001h,002h,003h,003h,003h,002h,002h; tile 96h
	defb 059h,05eh,02ah,016h,05ah,05eh,017h,018h,05bh,05eh,02ah,016h,05bh,05eh,017h,018h; tile 97h
	defb 059h,034h,042h,035h,05ah,065h,066h,035h,05bh,065h,066h,035h,05bh,065h,066h,035h; tile 98h
	defb 059h,022h,023h,094h,05ah,024h,057h,096h,05bh,028h,05fh,096h,05bh,028h,05fh,096h; tile 99h
	defb 029h,023h,023h,023h,003h,003h,002h,003h,002h,003h,002h,002h,003h,002h,001h,003h; tile 9Ah
	defb 003h,002h,003h,002h,0efh,0f0h,0f1h,001h,0f2h,0f3h,0f4h,008h,0f2h,0f3h,0f4h,006h; tile 9Bh
	defb 0f2h,0f3h,0f4h,005h,0f5h,0f6h,0f7h,006h,0f8h,0f9h,0fah,005h,083h,006h,005h,004h; tile 9Ch
	defb 0efh,0f0h,0f1h,096h,0f2h,0f3h,0f4h,096h,0f2h,0f3h,0f4h,096h,0f2h,0f3h,0f4h,096h; tile 9Dh
	defb 059h,05dh,02ah,016h,05ah,064h,017h,018h,058h,056h,02ah,016h,05bh,05eh,017h,018h; tile 9Eh
	defb 029h,059h,022h,023h,029h,05ah,022h,023h,012h,05bh,040h,040h,02eh,05bh,027h,027h; tile 9Fh
	defb 04bh,04ch,068h,055h,04fh,050h,068h,055h,06bh,06ch,06dh,055h,005h,006h,006h,00bh; tile A0h
	defb 01fh,020h,034h,042h,01fh,020h,065h,066h,01fh,020h,065h,066h,01fh,020h,065h,066h; tile A1h
	defb 059h,022h,07ch,07ch,05ah,022h,023h,014h,058h,040h,040h,056h,05bh,022h,023h,05eh; tile A2h
	defb 023h,05eh,041h,035h,015h,015h,015h,035h,040h,040h,040h,058h,022h,07ch,023h,035h; tile A3h
	defb 011h,059h,02dh,02fh,011h,05ah,030h,064h,05dh,058h,040h,040h,011h,05bh,024h,057h; tile A4h
	defb 02eh,059h,021h,020h,03dh,05ah,021h,020h,040h,058h,040h,040h,025h,05bh,022h,023h; tile A5h
	defb 059h,022h,023h,05eh,05ah,024h,057h,025h,05bh,028h,05fh,029h,05bh,028h,05fh,029h; tile A6h
	defb 022h,07ch,023h,035h,015h,015h,015h,035h,06fh,070h,070h,071h,072h,060h,060h,073h; tile A7h
	defb 011h,059h,028h,05fh,011h,05ah,028h,05fh,011h,05bh,026h,013h,011h,05bh,06eh,02bh; tile A8h
	defb 034h,042h,036h,011h,065h,066h,035h,011h,065h,066h,035h,011h,065h,066h,035h,011h; tile A9h
	defb 02bh,02eh,02ch,02dh,010h,03bh,037h,030h,040h,043h,040h,040h,041h,038h,041h,039h; tile AAh
	defb 054h,068h,04ah,01bh,054h,068h,04dh,04eh,054h,069h,06ah,06bh,009h,004h,005h,006h; tile ABh
	defb 094h,05eh,02ah,016h,096h,05eh,017h,018h,096h,064h,02ah,016h,096h,05eh,017h,018h; tile ACh
	defb 002h,002h,001h,002h,001h,003h,002h,002h,003h,002h,002h,001h,002h,001h,002h,002h; tile ADh
	defb 08ch,08dh,003h,08ch,002h,001h,003h,002h,003h,002h,001h,002h,001h,003h,003h,003h; tile AEh
	defb 005h,002h,0d0h,0c1h,08dh,002h,08ch,08dh,003h,001h,002h,003h,097h,097h,097h,097h; tile AFh
	defb 096h,083h,02ah,016h,096h,082h,019h,01ah,096h,082h,007h,005h,096h,082h,003h,002h; tile B0h
	defb 0b8h,0c5h,0bfh,0b9h,0d9h,0c5h,0dah,0ddh,0dbh,0dch,0c6h,0c7h,0c8h,0c9h,0cah,0c0h; tile B1h
	defb 003h,002h,002h,003h,002h,002h,001h,002h,008h,003h,002h,002h,005h,002h,002h,001h; tile B2h
	defb 0a1h,0ach,0adh,0a2h,0a5h,0a6h,0b0h,0b1h,0b2h,0b3h,0b6h,0a9h,0b8h,0b7h,0b6h,0b9h; tile B3h
	defb 096h,082h,001h,002h,096h,082h,002h,002h,096h,082h,003h,001h,096h,082h,002h,002h; tile B4h
	defb 0cdh,0deh,0cch,0cbh,0ceh,0d4h,0d5h,0d3h,0cfh,0d6h,0d7h,0d2h,0d0h,0c1h,0c2h,0d1h; tile B5h
	defb 006h,002h,002h,001h,002h,003h,003h,002h,002h,001h,003h,002h,003h,002h,002h,003h; tile B6h
	defb 0a8h,0b7h,0b6h,0b9h,0bah,0bbh,0a7h,0bch,0b4h,080h,080h,0b5h,0aeh,0bdh,0bdh,0afh; tile B7h
	defb 096h,082h,003h,002h,096h,082h,001h,003h,096h,082h,002h,001h,098h,097h,097h,097h; tile B8h
	defb 003h,002h,002h,001h,002h,001h,002h,003h,003h,002h,001h,002h,097h,097h,097h,097h; tile B9h
	defb 002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,097h,097h,097h,097h; tile BAh
	defb 0d0h,0c1h,0c2h,0d1h,08ch,08dh,003h,08ch,002h,001h,003h,002h,097h,097h,097h,097h; tile BBh
	defb 02ah,016h,056h,05ch,017h,018h,05eh,035h,02ah,016h,064h,036h,017h,018h,05eh,035h; tile BCh
	defb 05ch,056h,02ah,016h,035h,05eh,017h,018h,036h,064h,02ah,016h,035h,05eh,017h,018h; tile BDh
	defb 02ah,016h,070h,070h,017h,018h,080h,080h,02ah,016h,056h,0fch,017h,018h,05eh,0fch; tile BEh
	defb 070h,070h,02ah,016h,080h,080h,017h,018h,0fdh,056h,02ah,016h,0fdh,05bh,017h,018h; tile BFh
	defb 02ah,016h,05eh,035h,017h,018h,05eh,035h,02ah,016h,064h,036h,017h,018h,05eh,035h; tile C0h
	defb 035h,05eh,02ah,016h,035h,05eh,017h,018h,036h,064h,02ah,016h,035h,05eh,017h,018h; tile C1h
	defb 02ah,016h,006h,0fch,019h,01ah,004h,0fch,005h,006h,005h,0fch,001h,002h,003h,0fch; tile C2h
	defb 0fdh,006h,02ah,016h,0fdh,005h,019h,01ah,0fdh,005h,007h,005h,0fdh,005h,002h,001h; tile C3h
	defb 02ah,016h,05eh,035h,017h,018h,022h,023h,02ah,016h,06fh,070h,017h,018h,072h,060h; tile C4h
	defb 035h,05eh,02ah,016h,022h,023h,017h,018h,070h,071h,02ah,016h,060h,073h,017h,018h; tile C5h
	defb 001h,003h,0d8h,0c4h,003h,002h,0b8h,0c5h,008h,001h,0d9h,0c5h,006h,002h,0dbh,0dch; tile C6h
	defb 0bfh,0c3h,002h,002h,0bfh,0b9h,002h,002h,0dah,0ddh,008h,001h,0c6h,0c7h,004h,002h; tile C7h
	defb 02ah,016h,006h,006h,019h,01ah,005h,002h,005h,006h,004h,003h,001h,003h,002h,002h; tile C8h
	defb 006h,006h,02ah,016h,001h,002h,019h,01ah,002h,003h,007h,006h,001h,002h,002h,001h; tile C9h
	defb 004h,003h,0c8h,0c9h,005h,002h,0cdh,0deh,004h,002h,0ceh,0d4h,006h,001h,0cfh,0d6h; tile CAh
	defb 0cah,0c0h,006h,002h,0cch,0cbh,006h,001h,0d5h,0d3h,006h,003h,0d7h,0d2h,006h,001h; tile CBh
	defb 02ah,016h,059h,035h,017h,018h,05ah,035h,02ah,016h,059h,058h,017h,018h,05ah,05bh; tile CCh
	defb 02dh,02fh,02eh,03fh,030h,064h,03dh,03fh,049h,049h,049h,032h,043h,067h,045h,046h; tile CDh
	defb 031h,02dh,02fh,02eh,031h,030h,064h,03dh,033h,049h,049h,049h,047h,048h,067h,043h; tile CEh
	defb 035h,059h,02ah,016h,035h,05ah,017h,018h,058h,059h,02ah,016h,05bh,05ah,017h,018h; tile CFh
	defb 02ah,016h,059h,05bh,017h,018h,05ah,05bh,02ah,016h,059h,05bh,017h,018h,05ah,05bh; tile D0h
	defb 054h,068h,04ah,01bh,054h,068h,04dh,04eh,054h,069h,06ah,06bh,009h,006h,005h,006h; tile D1h
	defb 04bh,04ch,068h,055h,04fh,050h,068h,055h,06bh,06ch,06dh,055h,006h,004h,006h,00bh; tile D2h
	defb 05bh,059h,02ah,016h,05bh,05ah,017h,018h,05bh,059h,02ah,016h,05bh,05ah,017h,018h; tile D3h
	defb 0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah,0ebh,0ech,0edh,0eeh; tile D4h
	defb 004h,006h,005h,006h,08dh,002h,003h,002h,003h,001h,002h,001h,002h,002h,003h,002h; tile D5h
	defb 006h,005h,004h,005h,001h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h; tile D6h
	defb 001h,002h,003h,095h,002h,003h,002h,095h,003h,002h,001h,095h,001h,002h,003h,095h; tile D7h
	defb 007h,005h,006h,004h,003h,002h,002h,001h,002h,001h,002h,003h,002h,002h,001h,002h; tile D8h
	defb 001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,099h,002h,001h,002h; tile D9h
	defb 002h,002h,002h,002h,002h,001h,002h,001h,002h,002h,002h,002h,001h,002h,002h,09ah; tile DAh
	defb 002h,003h,002h,095h,001h,002h,002h,095h,003h,002h,001h,095h,097h,097h,097h,098h; tile DBh
	defb 02ah,016h,004h,006h,019h,01ah,006h,002h,004h,006h,005h,002h,006h,002h,002h,001h; tile DCh
	defb 02ah,016h,05eh,093h,017h,018h,05eh,095h,02ah,016h,064h,095h,017h,018h,05eh,095h; tile DDh
	defb 02ah,016h,006h,095h,019h,01ah,005h,095h,006h,004h,006h,095h,002h,001h,002h,095h; tile DEh
	defb 0c2h,0d1h,006h,001h,003h,08ch,08dh,003h,001h,002h,003h,002h,097h,097h,097h,097h; tile DFh
	defb 05eh,035h,035h,05eh,022h,023h,022h,023h,06fh,070h,070h,071h,0d8h,0c4h,0bfh,0c3h; tile E0h
	defb 056h,05ch,05ch,056h,05eh,035h,035h,05eh,064h,036h,036h,064h,05eh,035h,035h,05eh; tile E1h
	defb 0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h; tile E2h
	defb 006h,005h,004h,005h,005h,002h,002h,002h,006h,001h,001h,002h,002h,002h,002h,001h; tile E3h
; 8EB4h. Tile set base. 38 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 25h.
tileset_zanzibar_exterior_1:
	defb 05fh,00bh,00dh,00eh,05fh,00ch,025h,028h,060h,032h,026h,027h,05fh,014h,039h,033h; tile 00h
	defb 06bh,06ch,074h,075h,072h,06ah,054h,071h,00fh,002h,03dh,002h,00dh,00dh,031h,00dh; tile 01h
	defb 05eh,00bh,00dh,00eh,053h,00bh,00dh,00eh,002h,02ch,026h,041h,00dh,037h,039h,03ah; tile 02h
	defb 067h,080h,080h,080h,067h,080h,080h,080h,067h,080h,080h,080h,067h,080h,080h,080h; tile 03h
	defb 07ah,062h,062h,062h,055h,058h,058h,058h,080h,080h,080h,080h,080h,080h,080h,080h; tile 04h
	defb 062h,062h,061h,062h,058h,058h,057h,058h,080h,080h,080h,080h,080h,080h,080h,080h; tile 05h
	defb 062h,062h,062h,062h,058h,058h,058h,058h,080h,080h,080h,080h,080h,080h,080h,080h; tile 06h
	defb 07bh,080h,080h,080h,059h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 07h
	defb 05fh,00bh,00dh,00eh,05fh,00bh,00dh,00eh,060h,00bh,00dh,00eh,05fh,040h,01fh,020h; tile 08h
	defb 067h,080h,080h,080h,067h,080h,080h,080h,066h,080h,080h,080h,067h,080h,080h,080h; tile 09h
	defb 05fh,018h,00dh,03fh,05fh,03eh,024h,023h,060h,013h,01eh,02dh,05fh,040h,01fh,020h; tile 0Ah
	defb 05fh,00bh,00dh,00eh,05fh,00ch,025h,028h,060h,00bh,00dh,00eh,05fh,040h,01fh,020h; tile 0Bh
	defb 05fh,005h,009h,00ah,05fh,006h,01ch,01dh,060h,00bh,00dh,00eh,05fh,040h,01fh,020h; tile 0Ch
	defb 075h,076h,077h,078h,071h,070h,064h,063h,015h,016h,017h,030h,029h,022h,021h,02fh; tile 0Dh
	defb 065h,065h,06ch,078h,052h,056h,06ah,054h,002h,004h,002h,03dh,00dh,02eh,00dh,031h; tile 0Eh
	defb 065h,06eh,065h,074h,063h,053h,072h,054h,002h,002h,002h,03dh,00dh,00dh,00dh,031h; tile 0Fh
	defb 062h,062h,062h,061h,058h,058h,058h,057h,080h,080h,080h,080h,080h,080h,080h,080h; tile 10h
	defb 079h,06ch,06dh,06eh,056h,06ah,052h,053h,002h,038h,008h,03bh,00dh,037h,039h,03ah; tile 11h
	defb 06fh,080h,080h,080h,067h,080h,080h,080h,067h,080h,080h,080h,067h,080h,080h,080h; tile 12h
	defb 05eh,00bh,00dh,00eh,053h,00ch,025h,028h,002h,001h,012h,00dh,00dh,01ah,019h,00dh; tile 13h
	defb 05ch,062h,062h,061h,05dh,058h,058h,057h,066h,080h,080h,080h,067h,080h,080h,080h; tile 14h
	defb 069h,036h,035h,034h,068h,010h,00dh,00eh,060h,00ch,025h,028h,05fh,040h,01fh,020h; tile 15h
	defb 05bh,073h,06ch,074h,05fh,072h,06ah,054h,05fh,007h,008h,01bh,05fh,014h,039h,033h; tile 16h
	defb 05fh,02ah,035h,02bh,05fh,00bh,00dh,00eh,060h,00ch,025h,028h,05fh,040h,01fh,020h; tile 17h
	defb 05eh,02ah,035h,034h,053h,00bh,00dh,00eh,002h,02ch,026h,041h,00dh,037h,039h,03ah; tile 18h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 19h
	defb 009h,00ah,067h,080h,01ch,01dh,067h,080h,00dh,00eh,066h,080h,01fh,020h,067h,080h; tile 1Ah
	defb 080h,080h,05bh,079h,080h,080h,05fh,056h,080h,080h,05fh,007h,080h,080h,05fh,014h; tile 1Bh
	defb 080h,080h,05fh,005h,080h,080h,05fh,006h,080h,080h,060h,00bh,080h,080h,05fh,040h; tile 1Ch
	defb 035h,02bh,05ch,062h,00dh,00eh,05dh,058h,025h,028h,066h,080h,01fh,020h,067h,080h; tile 1Dh
	defb 06ch,074h,079h,079h,06ah,054h,052h,06ah,008h,01bh,002h,002h,039h,033h,00dh,00dh; tile 1Eh
	defb 00dh,00eh,067h,080h,00dh,00eh,067h,080h,00dh,00eh,066h,080h,01fh,020h,067h,080h; tile 1Fh
	defb 080h,080h,05fh,00bh,080h,080h,05fh,00bh,080h,080h,060h,00bh,080h,080h,05fh,040h; tile 20h
	defb 080h,080h,05fh,02ah,080h,080h,05fh,00bh,080h,080h,060h,00ch,080h,080h,05fh,040h; tile 21h
	defb 080h,080h,080h,05fh,080h,080h,080h,05fh,080h,080h,080h,060h,080h,080h,080h,05fh; tile 22h
	defb 02ah,035h,034h,05ch,00bh,00dh,00eh,05dh,00ch,025h,028h,066h,040h,01fh,020h,067h; tile 23h
	defb 073h,06ch,074h,06ch,072h,06ah,054h,052h,007h,008h,01bh,002h,014h,039h,033h,00dh; tile 24h
	defb 080h,080h,080h,05bh,080h,080h,080h,05fh,080h,080h,080h,05fh,080h,080h,080h,05fh; tile 25h
; 9114h. Tile set base. 125 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 7Ch.
tileset_zanzibar_2f_0:
	defb 093h,094h,094h,094h,098h,099h,090h,090h,0aah,0abh,0ach,0a9h,09fh,09dh,0a4h,09eh; tile 00h
	defb 094h,094h,094h,092h,090h,090h,097h,095h,0a6h,0a7h,0a8h,0a9h,09bh,0a3h,09dh,09eh; tile 01h
	defb 081h,082h,082h,082h,084h,086h,086h,086h,010h,010h,010h,010h,002h,002h,002h,002h; tile 02h
	defb 081h,082h,082h,082h,085h,086h,086h,086h,010h,010h,010h,010h,002h,002h,002h,002h; tile 03h
	defb 054h,055h,054h,055h,056h,057h,056h,057h,050h,051h,050h,051h,050h,051h,050h,051h; tile 04h
	defb 032h,054h,055h,002h,032h,056h,057h,002h,041h,054h,055h,005h,032h,056h,057h,003h; tile 05h
	defb 032h,050h,051h,003h,032h,050h,051h,003h,041h,014h,003h,003h,032h,00eh,002h,002h; tile 06h
	defb 003h,001h,001h,001h,013h,010h,010h,010h,003h,002h,002h,002h,003h,002h,002h,002h; tile 07h
	defb 06ch,062h,062h,067h,06dh,061h,061h,067h,06dh,061h,061h,067h,06dh,061h,061h,067h; tile 08h
	defb 002h,002h,002h,002h,005h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h; tile 09h
	defb 032h,001h,001h,001h,032h,002h,002h,002h,043h,047h,047h,047h,02ah,023h,023h,022h; tile 0Ah
	defb 001h,001h,001h,001h,002h,002h,002h,002h,047h,047h,047h,048h,023h,023h,023h,022h; tile 0Bh
	defb 06eh,063h,063h,069h,06fh,080h,080h,06ah,041h,003h,003h,003h,032h,002h,002h,002h; tile 0Ch
	defb 003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,002h,002h,002h,002h; tile 0Dh
	defb 030h,080h,080h,080h,030h,080h,080h,080h,039h,02eh,03ah,02eh,03ch,024h,025h,024h; tile 0Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,02fh,080h,080h,080h,030h,080h,080h,080h; tile 0Fh
	defb 05ch,058h,058h,058h,030h,080h,080h,080h,030h,080h,080h,080h,030h,080h,080h,080h; tile 10h
	defb 058h,058h,058h,058h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 11h
	defb 058h,058h,058h,05bh,080h,080h,080h,031h,080h,080h,080h,031h,080h,080h,080h,031h; tile 12h
	defb 05ch,058h,058h,05ah,030h,080h,080h,080h,030h,080h,080h,080h,030h,080h,080h,080h; tile 13h
	defb 058h,058h,058h,05bh,080h,080h,080h,031h,02eh,02eh,03ah,03bh,026h,024h,025h,027h; tile 14h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,047h,047h,047h,049h,023h,023h,023h,038h; tile 15h
	defb 003h,003h,003h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 16h
	defb 003h,003h,003h,003h,002h,002h,002h,002h,046h,047h,047h,048h,037h,023h,023h,022h; tile 17h
	defb 003h,002h,002h,002h,002h,002h,002h,002h,047h,047h,047h,048h,023h,023h,023h,022h; tile 18h
	defb 004h,003h,003h,003h,002h,002h,002h,002h,047h,047h,047h,049h,023h,023h,023h,038h; tile 19h
	defb 003h,081h,083h,0e1h,003h,085h,086h,0e1h,003h,085h,086h,0e1h,003h,081h,083h,0e1h; tile 1Ah
	defb 080h,080h,080h,031h,080h,080h,080h,031h,080h,080h,080h,031h,080h,080h,080h,031h; tile 1Bh
	defb 005h,002h,002h,0e2h,003h,082h,084h,0e1h,003h,085h,086h,0e1h,003h,085h,086h,0e1h; tile 1Ch
	defb 003h,087h,088h,0ach,003h,089h,08ah,0ach,003h,089h,08ah,0ach,003h,087h,088h,0ach; tile 1Dh
	defb 003h,087h,088h,083h,003h,089h,08ah,08ah,003h,084h,085h,085h,003h,002h,002h,002h; tile 1Eh
	defb 003h,087h,088h,0ach,002h,089h,08ah,0ach,002h,089h,08ah,0ach,002h,087h,088h,0ach; tile 1Fh
	defb 003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h; tile 20h
	defb 030h,080h,080h,080h,030h,080h,080h,080h,03fh,080h,080h,080h,029h,080h,080h,080h; tile 21h
	defb 005h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h; tile 22h
	defb 030h,080h,080h,080h,030h,080h,080h,080h,030h,080h,080h,080h,030h,080h,080h,080h; tile 23h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,02eh,02eh,02eh,03ah,026h,024h,024h,025h; tile 24h
	defb 080h,080h,080h,031h,080h,080h,080h,031h,02eh,02eh,02eh,03bh,026h,024h,024h,027h; tile 25h
	defb 093h,094h,094h,094h,098h,099h,090h,090h,0aah,0abh,0ach,0adh,09fh,09dh,0a0h,0a5h; tile 26h
	defb 094h,0c4h,0c5h,0c6h,090h,09ah,0c8h,0c9h,09ah,0cah,0d2h,0d5h,0a2h,0cbh,0d1h,0cch; tile 27h
	defb 094h,094h,0b0h,0b1h,090h,090h,0b2h,0b3h,0a6h,0a7h,0b8h,0bfh,09bh,0a3h,0bdh,0beh; tile 28h
	defb 0b4h,0b5h,0b5h,0b5h,0b6h,0b7h,0b7h,0b7h,0cdh,0ech,0f4h,0f1h,0ceh,0ech,0fbh,0fch; tile 29h
	defb 0e5h,0e6h,0f7h,0efh,0e7h,0e8h,0edh,0f0h,0e9h,0eah,0eeh,0f1h,0ebh,0ech,0fbh,0fch; tile 2Ah
	defb 0cfh,0c1h,0d4h,0cch,0d0h,0d2h,0d3h,0cch,0cbh,0c6h,0c0h,0c2h,0c1h,0c3h,0edh,0c2h; tile 2Bh
	defb 058h,058h,058h,058h,0b0h,0b1h,080h,080h,0b2h,0b3h,080h,080h,0b2h,0b3h,080h,080h; tile 2Ch
	defb 0b4h,0b5h,0b5h,0b5h,0b6h,0b7h,0b7h,0b7h,0e9h,0eah,0eeh,0f1h,0ebh,0ech,0fbh,0fch; tile 2Dh
	defb 0f2h,0ech,0fdh,0f9h,0f3h,0f4h,0feh,0f9h,0f3h,0f5h,0ffh,0fah,0f3h,0f6h,0f7h,0f9h; tile 2Eh
	defb 004h,003h,003h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 2Fh
	defb 002h,002h,002h,00fh,002h,002h,002h,00fh,002h,002h,002h,00fh,002h,002h,002h,00fh; tile 30h
	defb 0adh,002h,002h,002h,0aeh,08ch,098h,002h,0aeh,099h,090h,002h,0aeh,099h,090h,002h; tile 31h
	defb 0aeh,082h,090h,002h,0aeh,082h,090h,002h,0aeh,099h,090h,002h,0aeh,099h,090h,002h; tile 32h
	defb 082h,082h,090h,002h,08ah,08ah,090h,002h,08ah,08ah,090h,002h,085h,085h,08dh,002h; tile 33h
	defb 0c8h,0c0h,0c1h,0c0h,0c8h,0c0h,0c1h,0c0h,0c8h,0c0h,0c1h,0c0h,0c8h,0c0h,0c1h,0c0h; tile 34h
	defb 0c1h,0c0h,0c1h,0c7h,0c1h,0c0h,0c1h,0c7h,0c1h,0c0h,0c1h,0c7h,0c1h,0c0h,0c1h,0c7h; tile 35h
	defb 0c6h,0c2h,0c0h,0c2h,0c6h,0c2h,0c0h,0c2h,0c6h,0c2h,0c0h,0c2h,0c6h,0c2h,0c0h,0c2h; tile 36h
	defb 0c0h,0c2h,0c0h,0c5h,0c0h,0c2h,0c0h,0c5h,0c0h,0c2h,0c0h,0c5h,0c0h,0c2h,0c0h,0c5h; tile 37h
	defb 0c8h,0c0h,0c1h,0c0h,0c8h,0c0h,0c1h,0c0h,0c8h,0c0h,0c1h,0c0h,0c4h,0c3h,0c3h,0c3h; tile 38h
	defb 0c1h,0c0h,0c1h,0c7h,0c1h,0c0h,0c1h,0c7h,0c1h,0c0h,0c1h,0c7h,0c3h,0c3h,0c3h,0c9h; tile 39h
	defb 0c6h,0c2h,0c0h,0c2h,0c6h,0c2h,0c0h,0c2h,0c6h,0c2h,0c0h,0c2h,0c4h,0c3h,0c3h,0c3h; tile 3Ah
	defb 0c0h,0c2h,0c0h,0c5h,0c0h,0c2h,0c0h,0c5h,0c0h,0c2h,0c0h,0c5h,0c3h,0c3h,0c3h,0c9h; tile 3Bh
	defb 032h,002h,002h,00fh,032h,002h,002h,012h,032h,002h,002h,002h,032h,002h,002h,002h; tile 3Ch
	defb 005h,002h,002h,002h,003h,002h,002h,002h,047h,047h,047h,048h,023h,023h,023h,022h; tile 3Dh
	defb 032h,002h,002h,00fh,032h,002h,002h,00fh,032h,002h,002h,00fh,032h,002h,002h,00fh; tile 3Eh
	defb 032h,002h,002h,002h,032h,002h,002h,002h,032h,002h,002h,00ch,032h,002h,002h,00fh; tile 3Fh
	defb 058h,058h,058h,05bh,0d0h,0d1h,080h,031h,0d2h,0d3h,080h,03eh,0d2h,0d3h,080h,028h; tile 40h
	defb 05ch,058h,058h,058h,030h,080h,080h,080h,03fh,080h,080h,080h,029h,080h,080h,080h; tile 41h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 42h
	defb 003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 43h
	defb 058h,058h,058h,058h,080h,080h,0b0h,0b1h,080h,080h,0b2h,0b3h,080h,080h,0b2h,0b3h; tile 44h
	defb 002h,002h,00fh,040h,002h,002h,00fh,040h,047h,047h,048h,044h,023h,023h,022h,02bh; tile 45h
	defb 003h,054h,055h,002h,003h,056h,057h,002h,003h,054h,055h,005h,003h,056h,057h,003h; tile 46h
	defb 003h,054h,055h,003h,003h,056h,057h,003h,003h,050h,051h,003h,003h,050h,051h,003h; tile 47h
	defb 0a9h,0a7h,0a7h,0a7h,0aah,0a1h,0a1h,0a1h,0f4h,0a2h,0a3h,0a3h,0f4h,0a4h,0a5h,0a5h; tile 48h
	defb 0a7h,0a7h,0a7h,0a7h,0a1h,0a1h,0a1h,0a1h,0b1h,0a3h,0a3h,0a3h,0b0h,0a5h,0a5h,0a5h; tile 49h
	defb 0ach,082h,08fh,002h,0abh,099h,090h,002h,0a8h,099h,090h,002h,0a6h,082h,08fh,002h; tile 4Ah
	defb 003h,003h,003h,003h,002h,002h,002h,002h,047h,047h,047h,048h,023h,023h,023h,022h; tile 4Bh
	defb 060h,058h,058h,058h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 4Ch
	defb 032h,082h,082h,082h,041h,089h,08ah,08ah,032h,089h,08ah,08ah,032h,084h,085h,085h; tile 4Dh
	defb 058h,058h,058h,05ah,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 4Eh
	defb 002h,002h,00fh,040h,002h,002h,00fh,040h,002h,002h,00fh,040h,002h,002h,00fh,040h; tile 4Fh
	defb 014h,002h,002h,002h,014h,002h,002h,002h,014h,002h,002h,002h,014h,002h,002h,002h; tile 50h
	defb 002h,002h,002h,040h,002h,002h,002h,040h,046h,047h,047h,044h,037h,023h,023h,02bh; tile 51h
	defb 080h,080h,080h,031h,080h,080h,080h,031h,04eh,02eh,03ah,03bh,04fh,024h,025h,027h; tile 52h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,04eh,02eh,03ah,02eh,04fh,024h,025h,024h; tile 53h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,02eh,02eh,02eh,04ch,026h,024h,024h,04dh; tile 54h
	defb 001h,001h,001h,001h,002h,002h,002h,002h,047h,047h,047h,049h,023h,023h,023h,038h; tile 55h
	defb 080h,080h,080h,031h,080h,080h,080h,031h,02eh,02eh,03ah,03bh,024h,024h,025h,027h; tile 56h
	defb 0a6h,0a6h,0a6h,0a5h,0a0h,0a0h,0a0h,0b0h,0a1h,0a1h,0a3h,0f8h,0a2h,0a2h,0a4h,0f9h; tile 57h
	defb 003h,087h,088h,0abh,003h,089h,08ah,0b3h,003h,089h,08ah,0b2h,003h,089h,08ah,0a8h; tile 58h
	defb 0a6h,0a6h,0a6h,0a6h,0a0h,0a0h,0a0h,0a0h,0a1h,0a1h,0a1h,0a9h,0a2h,0a2h,0a2h,0aah; tile 59h
	defb 082h,082h,00fh,040h,08ah,08ah,00fh,040h,085h,085h,00fh,040h,002h,002h,00fh,040h; tile 5Ah
	defb 003h,087h,088h,088h,003h,089h,08ah,08ah,003h,089h,08ah,08ah,003h,084h,085h,085h; tile 5Bh
	defb 003h,003h,003h,040h,002h,002h,002h,040h,002h,002h,002h,040h,002h,002h,002h,040h; tile 5Ch
	defb 002h,002h,002h,002h,002h,002h,002h,002h,047h,052h,053h,048h,023h,023h,023h,022h; tile 5Dh
	defb 059h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 5Eh
	defb 088h,088h,00fh,040h,08ah,08ah,00fh,040h,08ah,08ah,00fh,040h,085h,085h,00fh,040h; tile 5Fh
	defb 0c0h,0c3h,0c4h,094h,0c1h,0ceh,0c5h,090h,0d2h,0d5h,0c6h,096h,0c2h,0d1h,0c7h,0a1h; tile 60h
	defb 094h,094h,094h,092h,090h,090h,097h,095h,0aeh,0a7h,0a8h,0a9h,0afh,09ch,09dh,09eh; tile 61h
	defb 0b0h,0b1h,094h,094h,0b2h,0b3h,090h,090h,0b8h,0b9h,0ach,0a9h,0bbh,0bch,0a4h,09eh; tile 62h
	defb 0b4h,0b5h,0b5h,0b5h,0b6h,0b7h,0b7h,0b7h,0e8h,0e9h,0f0h,0cbh,0fah,0fbh,0f0h,0cah; tile 63h
	defb 0c2h,0d3h,0cdh,0cfh,0c8h,0d4h,0d5h,0d0h,0c8h,0c9h,0f7h,0c7h,0f3h,0e7h,0eah,0cdh; tile 64h
	defb 032h,001h,001h,001h,032h,010h,010h,010h,032h,002h,002h,002h,032h,002h,002h,002h; tile 65h
	defb 001h,001h,001h,001h,010h,010h,010h,010h,002h,002h,002h,002h,002h,002h,002h,002h; tile 66h
	defb 0d4h,0d5h,0d5h,0d5h,0d6h,0d7h,0d7h,0d7h,0e8h,0e9h,0eeh,0efh,0fah,0fbh,0f0h,0f9h; tile 67h
	defb 0e5h,0e7h,0eah,0ebh,0e6h,0e7h,0ech,0edh,0e8h,0e9h,0eeh,0efh,0fah,0fbh,0f0h,0f9h; tile 68h
	defb 032h,00eh,002h,002h,032h,00eh,002h,002h,041h,00eh,002h,002h,032h,00eh,002h,002h; tile 69h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,046h,047h,047h,048h,037h,023h,023h,022h; tile 6Ah
	defb 002h,002h,002h,002h,002h,002h,002h,002h,047h,047h,047h,048h,023h,023h,023h,022h; tile 6Bh
	defb 0f2h,0fch,0f0h,0f8h,0f3h,0fdh,0f5h,0f8h,0f4h,0feh,0f6h,0f8h,0f3h,0eeh,0f7h,0f8h; tile 6Ch
	defb 001h,001h,001h,001h,002h,002h,002h,002h,00dh,002h,002h,00ch,00eh,002h,002h,00fh; tile 6Dh
	defb 05ch,058h,058h,058h,030h,080h,080h,080h,039h,02eh,02eh,03ah,03ch,024h,024h,025h; tile 6Eh
	defb 058h,058h,058h,058h,080h,080h,080h,080h,02eh,02eh,02eh,03ah,026h,024h,024h,025h; tile 6Fh
	defb 032h,00eh,002h,002h,032h,00eh,002h,002h,043h,047h,047h,048h,02ah,023h,023h,022h; tile 70h
	defb 001h,001h,001h,001h,002h,002h,002h,002h,046h,047h,047h,048h,037h,023h,023h,022h; tile 71h
	defb 003h,002h,002h,002h,002h,002h,002h,002h,046h,047h,047h,048h,037h,023h,023h,022h; tile 72h
	defb 058h,058h,058h,05bh,080h,080h,080h,031h,080h,080h,080h,03eh,080h,080h,080h,028h; tile 73h
	defb 003h,003h,003h,003h,003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h; tile 74h
	defb 001h,001h,001h,040h,010h,010h,00bh,040h,002h,002h,00fh,040h,002h,002h,00fh,040h; tile 75h
	defb 009h,001h,001h,001h,002h,002h,002h,002h,047h,047h,047h,048h,023h,023h,023h,022h; tile 76h
	defb 001h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 77h
	defb 009h,001h,001h,001h,010h,010h,010h,010h,002h,002h,002h,002h,002h,002h,002h,002h; tile 78h
	defb 004h,003h,003h,003h,002h,002h,002h,002h,047h,047h,047h,048h,023h,023h,023h,022h; tile 79h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 7Ah
	defb 0dch,0d8h,0d6h,0d8h,0dch,0d8h,0d6h,0d8h,0dch,0d8h,0d6h,0d8h,0dch,0d8h,0d6h,0d8h; tile 7Bh
	defb 0d6h,0d8h,0d6h,0dbh,0d6h,0d8h,0d6h,0dbh,0d6h,0d8h,0d6h,0dbh,0d6h,0d8h,0d6h,0dbh; tile 7Ch
; 98E4h. Tile set base. 96 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 5Fh.
tileset_zanzibar_rear_0:
	defb 053h,020h,01bh,01bh,038h,020h,01bh,01dh,053h,020h,01dh,01ah,038h,020h,01dh,01ch; tile 00h
	defb 01bh,01dh,01bh,01ah,01bh,01bh,01ch,01bh,01bh,01dh,01bh,01bh,01bh,01dh,01bh,01ch; tile 01h
	defb 01bh,01bh,01ch,01dh,01dh,01ah,01dh,01bh,01dh,01ch,01dh,01ah,01ah,01bh,01ah,01bh; tile 02h
	defb 01ah,01bh,01dh,052h,01dh,01ch,01dh,040h,01bh,01ah,01bh,052h,01ah,01bh,01ah,040h; tile 03h
	defb 046h,042h,042h,056h,03bh,03ch,03ch,04bh,03bh,03ch,03ch,04bh,03bh,03ch,03ch,049h; tile 04h
	defb 055h,044h,046h,042h,04ch,048h,03bh,03ch,04ch,048h,03bh,03ch,04ah,045h,03dh,03ch; tile 05h
	defb 043h,044h,046h,042h,03ch,048h,03bh,03ch,03ch,048h,03bh,03ch,03ch,045h,03dh,03ch; tile 06h
	defb 01bh,01bh,01bh,02ch,01bh,01ch,01dh,01dh,01ah,01bh,01ch,01bh,01dh,01bh,01bh,01bh; tile 07h
	defb 039h,042h,042h,044h,038h,03ah,03ch,048h,038h,03ah,03ch,048h,054h,03ah,03ch,045h; tile 08h
	defb 053h,021h,022h,022h,038h,020h,01bh,01ch,053h,020h,01ch,01bh,038h,020h,01bh,01dh; tile 09h
	defb 043h,044h,046h,04dh,03ch,048h,03bh,051h,03ch,048h,03bh,050h,03ch,045h,03dh,051h; tile 0Ah
	defb 022h,022h,022h,04fh,01ah,01ah,01dh,040h,01dh,01ch,01ah,052h,01ah,01ah,01dh,040h; tile 0Bh
	defb 01bh,01ah,01dh,055h,01dh,01ah,01ch,04ch,01ch,01ah,01dh,04ch,01bh,01dh,01dh,04ah; tile 0Ch
	defb 022h,022h,022h,022h,01ah,01ah,01bh,01ch,01bh,01ch,01dh,01bh,01ah,01dh,01bh,01ah; tile 0Dh
	defb 01bh,01ch,01dh,01bh,01ch,01bh,01bh,01dh,01ah,01dh,01ch,01bh,043h,044h,046h,042h; tile 0Eh
	defb 01bh,01bh,01dh,052h,01ch,01ch,01bh,040h,01ah,01dh,01bh,052h,043h,044h,046h,057h; tile 0Fh
	defb 0b2h,0c1h,081h,01ah,081h,081h,081h,01ah,01ah,01ah,01dh,01ah,01bh,01ch,01ah,01ch; tile 10h
	defb 01dh,01ah,01dh,01bh,01dh,01ch,01dh,01ah,01bh,01ah,01dh,01ch,0c8h,0b4h,0afh,0b3h; tile 11h
	defb 01bh,01ah,01ch,01bh,01ah,01bh,01ah,01ah,01dh,01dh,01dh,01bh,01bh,01dh,0c8h,0b4h; tile 12h
	defb 01dh,01ah,01ah,01ch,01dh,01ch,01dh,01ah,01ah,01bh,01dh,01dh,0afh,0b3h,0c8h,0b4h; tile 13h
	defb 0afh,0b3h,01ah,01ah,0afh,0a9h,082h,01ah,0cah,0cdh,081h,01ah,0b6h,0b7h,081h,01ah; tile 14h
	defb 0a8h,0b5h,0afh,0a9h,0c9h,0b5h,0cah,0cdh,0cbh,0cch,0b6h,0b7h,0b8h,0b9h,0bah,0b0h; tile 15h
	defb 082h,01ch,0a8h,0b5h,081h,01dh,0c9h,0b5h,081h,01bh,0cbh,0cch,081h,01ah,0b8h,0b9h; tile 16h
	defb 0afh,0a9h,0a8h,0b5h,0cah,0cdh,0c9h,0b5h,0b6h,0b7h,0cbh,0cch,0bah,0b0h,0b8h,0b9h; tile 17h
	defb 0bah,0b0h,081h,01ah,0bch,0bbh,081h,01ah,0c5h,0c3h,081h,01ah,0c7h,0c2h,081h,01ah; tile 18h
	defb 0bdh,0ceh,0bch,0bbh,0beh,0c4h,0c5h,0c3h,0bfh,0c6h,0c7h,0c2h,0c0h,0b1h,0b2h,0c1h; tile 19h
	defb 081h,01bh,0bdh,0ceh,081h,01ch,0beh,0c4h,081h,01bh,0bfh,0c6h,081h,01ah,0c0h,0b1h; tile 1Ah
	defb 0bch,0bbh,0bdh,0ceh,0c5h,0c3h,0beh,0c4h,0c7h,0c2h,0bfh,0c6h,0b2h,0c1h,0c0h,0b1h; tile 1Bh
	defb 081h,081h,081h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah; tile 1Ch
	defb 083h,081h,081h,081h,01ch,01ah,01ah,01bh,01ah,01dh,01bh,01ah,01ah,01bh,01ch,01ah; tile 1Dh
	defb 081h,01dh,083h,081h,01ah,01ah,01bh,01bh,01ah,01dh,01ch,01ah,01ah,01bh,01ah,01ah; tile 1Eh
	defb 081h,081h,081h,081h,01ch,01bh,01bh,01dh,01dh,01bh,01bh,01bh,01ch,01bh,01ch,01bh; tile 1Fh
	defb 042h,044h,046h,057h,03ch,048h,03bh,040h,03ch,048h,03bh,040h,03ch,045h,03dh,041h; tile 20h
	defb 053h,020h,0f3h,0aeh,038h,020h,083h,081h,053h,020h,01dh,01ah,038h,020h,01ah,01dh; tile 21h
	defb 0aeh,0f4h,081h,01dh,081h,081h,081h,01bh,01bh,01dh,01bh,01bh,01ah,01dh,01bh,01ch; tile 22h
	defb 081h,01bh,01dh,052h,01dh,01ch,01dh,040h,0d2h,0d2h,0d3h,052h,0d5h,0d6h,0d7h,040h; tile 23h
	defb 0d2h,0d3h,082h,01bh,0d6h,0d7h,081h,01ch,0dah,0dbh,081h,01bh,0deh,0dfh,081h,01dh; tile 24h
	defb 053h,020h,0f1h,09ch,038h,020h,095h,096h,053h,020h,0a2h,0a3h,038h,020h,0a8h,0a7h; tile 25h
	defb 09dh,0f2h,01bh,01bh,0a0h,0a1h,082h,01bh,0a6h,099h,081h,01bh,0a6h,0a9h,081h,01bh; tile 26h
	defb 0d2h,0d2h,0d3h,052h,0d5h,0d6h,0d7h,040h,0d9h,0dah,0dbh,052h,0ddh,0deh,0dfh,040h; tile 27h
	defb 053h,020h,01dh,01bh,038h,020h,01dh,01ah,053h,020h,0d0h,0d1h,038h,020h,0d4h,0d5h; tile 28h
	defb 053h,020h,098h,0a7h,038h,020h,0aah,0abh,053h,020h,0a4h,080h,038h,020h,09eh,0adh; tile 29h
	defb 0a6h,0a9h,081h,01bh,097h,0ach,081h,01bh,080h,0a5h,081h,01bh,0adh,09fh,081h,01bh; tile 2Ah
	defb 081h,081h,081h,052h,01ah,01bh,01ch,040h,01bh,01ch,01bh,052h,01dh,01bh,01dh,040h; tile 2Bh
	defb 083h,081h,081h,081h,01dh,01ah,01dh,01bh,0d2h,0d3h,01dh,01ah,0d6h,0d7h,01ah,01bh; tile 2Ch
	defb 053h,020h,083h,081h,038h,020h,01bh,01dh,053h,020h,01ch,01bh,038h,020h,01bh,01dh; tile 2Dh
	defb 053h,020h,0d0h,0d1h,038h,020h,0d4h,0d5h,053h,020h,0d8h,0d9h,038h,020h,0dch,0ddh; tile 2Eh
	defb 0d2h,0d3h,01bh,01bh,0d6h,0d7h,01bh,01ch,0dah,0dbh,082h,01bh,0deh,0dfh,081h,01dh; tile 2Fh
	defb 081h,081h,081h,081h,01bh,01bh,01ch,01bh,01bh,01dh,01bh,0d0h,01bh,01dh,01bh,0d4h; tile 30h
	defb 01bh,01bh,01ch,0d0h,01dh,01ah,01dh,0d4h,082h,01ch,01dh,0d8h,081h,01bh,01ah,0dch; tile 31h
	defb 081h,01bh,01ch,083h,01dh,01ah,01dh,01bh,01dh,01ch,01dh,01ah,01ah,01bh,01ah,01bh; tile 32h
	defb 01bh,01ah,01dh,052h,01dh,01ch,01bh,040h,082h,01ah,01dh,052h,081h,01dh,01ch,040h; tile 33h
	defb 0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,0d8h,0d9h,0dah,0dbh,0dch,0ddh,0deh,0dfh; tile 34h
	defb 01ah,01ah,01ah,052h,01ah,01ah,01ah,040h,01ah,01ah,01ah,052h,0afh,0b3h,01ah,040h; tile 35h
	defb 081h,01dh,0aah,0abh,081h,01ch,0a4h,080h,081h,01bh,09eh,0adh,081h,01dh,0f3h,0aeh; tile 36h
	defb 097h,0ach,081h,052h,080h,0a5h,081h,040h,0adh,09fh,081h,052h,0aeh,0f4h,081h,040h; tile 37h
	defb 081h,081h,081h,052h,01ah,01ah,01ah,040h,01ah,01ah,01ah,052h,01ah,01ah,01ah,040h; tile 38h
	defb 0afh,0a9h,082h,052h,0cah,0cdh,081h,040h,0b6h,0b7h,081h,052h,0bah,0b0h,081h,040h; tile 39h
	defb 0bch,0bbh,081h,052h,0c5h,0c3h,081h,040h,0c7h,0c2h,081h,052h,0b2h,0c1h,081h,040h; tile 3Ah
	defb 053h,020h,0c8h,0b4h,038h,020h,0a8h,0b5h,053h,020h,0c9h,0b5h,038h,020h,0cbh,0cch; tile 3Bh
	defb 053h,020h,0c0h,0b1h,038h,020h,083h,081h,053h,020h,01dh,01ah,038h,020h,01ah,01dh; tile 3Ch
	defb 053h,020h,0b8h,0b9h,038h,020h,0bdh,0ceh,053h,020h,0beh,0c4h,038h,020h,0bfh,0c6h; tile 3Dh
	defb 0c0h,0b1h,0b2h,0c1h,081h,081h,081h,081h,081h,01dh,01dh,01dh,081h,01ah,01dh,01ch; tile 3Eh
	defb 032h,030h,030h,023h,058h,035h,035h,023h,037h,031h,036h,023h,026h,025h,025h,024h; tile 3Fh
	defb 083h,081h,081h,081h,01dh,01ch,01dh,01ah,01bh,01ah,01dh,01ch,0c8h,0b4h,0afh,0b3h; tile 40h
	defb 081h,01ah,01dh,01bh,01dh,01ch,01dh,01ah,01bh,01ah,01dh,01ch,0c8h,0b4h,0afh,0b3h; tile 41h
	defb 01ah,01bh,01dh,052h,01dh,01ch,01dh,040h,01bh,01ah,01bh,052h,09dh,0f2h,01ah,040h; tile 42h
	defb 0a0h,0a1h,082h,052h,0a6h,099h,081h,040h,0a6h,0a9h,081h,052h,0a6h,0a9h,081h,040h; tile 43h
	defb 01bh,01bh,01bh,01bh,01bh,01dh,01bh,01dh,01dh,01ah,01dh,01ah,01bh,01ch,0f1h,09ch; tile 44h
	defb 082h,01bh,095h,096h,081h,01ch,0a2h,0a3h,081h,01bh,0a8h,0a7h,081h,01ah,098h,0a7h; tile 45h
	defb 034h,033h,033h,01bh,032h,030h,030h,02bh,032h,030h,030h,023h,032h,030h,030h,023h; tile 46h
	defb 01bh,01dh,01bh,01ah,01bh,01bh,01dh,01ch,01bh,01ch,01bh,01bh,01bh,01dh,01bh,055h; tile 47h
	defb 010h,012h,019h,012h,00fh,00ah,007h,007h,018h,028h,00ch,00bh,010h,027h,00bh,00ch; tile 48h
	defb 00bh,00ch,029h,014h,00ch,00bh,02ah,00dh,008h,008h,004h,014h,016h,017h,017h,011h; tile 49h
	defb 00eh,019h,012h,00eh,007h,007h,007h,00ah,00ch,00bh,00ch,00bh,00bh,00ch,00bh,00ch; tile 4Ah
	defb 019h,019h,013h,01ch,007h,007h,007h,013h,00ch,00bh,02ah,015h,00bh,00ch,029h,014h; tile 4Bh
	defb 00fh,006h,081h,081h,018h,006h,081h,081h,010h,006h,02dh,081h,00fh,001h,081h,081h; tile 4Ch
	defb 081h,081h,081h,009h,081h,081h,081h,002h,081h,081h,081h,009h,081h,081h,081h,081h; tile 4Dh
	defb 006h,081h,081h,081h,006h,081h,081h,081h,001h,081h,081h,081h,081h,081h,081h,081h; tile 4Eh
	defb 081h,081h,009h,015h,081h,081h,009h,014h,081h,02dh,002h,00dh,081h,081h,009h,015h; tile 4Fh
	defb 00fh,005h,005h,003h,010h,001h,081h,081h,010h,006h,02dh,081h,00fh,006h,081h,081h; tile 50h
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h; tile 51h
	defb 005h,003h,005h,015h,081h,081h,009h,015h,081h,02dh,009h,014h,081h,081h,009h,00dh; tile 52h
	defb 081h,081h,081h,081h,081h,081h,081h,009h,081h,081h,081h,002h,081h,081h,081h,009h; tile 53h
	defb 081h,081h,081h,081h,001h,081h,081h,081h,006h,081h,081h,081h,006h,081h,081h,081h; tile 54h
	defb 00fh,027h,00bh,00ch,018h,028h,00ch,00bh,01eh,008h,008h,008h,01ch,01eh,011h,016h; tile 55h
	defb 00bh,00ch,00bh,00ch,00ch,00bh,00ch,00bh,008h,008h,004h,008h,017h,011h,016h,017h; tile 56h
	defb 0c8h,0b4h,0afh,0b3h,0a8h,0b5h,0afh,0a9h,0c9h,0b5h,0cah,0cdh,0cbh,0cch,0b6h,0b7h; tile 57h
	defb 0b8h,0b9h,0bah,0b0h,0bdh,0ceh,0bch,0bbh,0beh,0c4h,0c5h,0c3h,0bfh,0c6h,0c7h,0c2h; tile 58h
	defb 01bh,01ch,0c8h,0b4h,082h,01dh,0a8h,0b5h,081h,01bh,0c9h,0b5h,081h,01ah,0cbh,0cch; tile 59h
	defb 00bh,00ch,00bh,00ch,00ch,00bh,00ch,00bh,008h,008h,004h,008h,017h,011h,016h,017h; tile 5Ah
	defb 081h,01ah,0b8h,0b9h,081h,01bh,0bdh,0ceh,081h,01dh,0beh,0c4h,081h,01ch,0bfh,0c6h; tile 5Bh
	defb 081h,01dh,0c0h,0b1h,081h,01ah,083h,081h,01ah,01ch,01dh,01bh,01bh,01ah,01ch,01dh; tile 5Ch
	defb 0b2h,0c1h,081h,052h,081h,081h,081h,040h,01ah,01ch,01bh,052h,01ch,01bh,01ah,040h; tile 5Dh
	defb 0bah,0b0h,081h,052h,0bch,0bbh,081h,040h,0c5h,0c3h,081h,052h,0c7h,0c2h,081h,040h; tile 5Eh
	defb 0afh,0b3h,01ch,052h,0afh,0a9h,082h,040h,0cah,0cdh,081h,052h,0b6h,0b7h,081h,040h; tile 5Fh
; 9EE4h. Tile set base. 171 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to AAh.
tileset_forest_desert:
	defb 057h,058h,070h,055h,05bh,05eh,05ch,051h,060h,057h,058h,060h,061h,05bh,05eh,061h; tile 00h
	defb 05ah,071h,070h,055h,070h,06fh,05ch,051h,057h,058h,060h,052h,05bh,05eh,061h,053h; tile 01h
	defb 057h,058h,03ch,004h,05bh,05eh,03dh,005h,059h,05dh,03ch,016h,062h,062h,062h,062h; tile 02h
	defb 004h,016h,004h,005h,004h,005h,004h,016h,016h,004h,016h,004h,004h,005h,004h,004h; tile 03h
	defb 057h,058h,037h,03fh,05bh,05eh,03ah,015h,059h,05dh,03ch,005h,05bh,05eh,03dh,040h; tile 04h
	defb 03fh,03eh,03eh,038h,014h,015h,014h,03bh,06bh,06ch,005h,040h,056h,05fh,042h,041h; tile 05h
	defb 057h,058h,037h,03fh,05bh,05eh,03ah,015h,059h,05dh,03ch,005h,05bh,05eh,03dh,004h; tile 06h
	defb 03fh,03eh,03fh,03eh,014h,015h,014h,015h,016h,004h,005h,005h,004h,005h,016h,004h; tile 07h
	defb 057h,058h,03ch,040h,05bh,05eh,03dh,041h,060h,052h,03ch,040h,061h,053h,03dh,041h; tile 08h
	defb 016h,004h,005h,040h,005h,016h,005h,041h,016h,005h,016h,040h,005h,005h,016h,064h; tile 09h
	defb 03fh,03eh,013h,005h,015h,014h,015h,004h,004h,005h,005h,016h,004h,016h,005h,040h; tile 0Ah
	defb 059h,05dh,057h,058h,056h,05fh,05bh,05eh,061h,053h,060h,052h,057h,058h,061h,053h; tile 0Bh
	defb 061h,053h,05bh,05dh,057h,058h,056h,05fh,05ah,071h,070h,055h,070h,06fh,05ch,051h; tile 0Ch
	defb 05ah,071h,070h,055h,070h,06fh,05ch,051h,057h,058h,060h,052h,062h,062h,062h,062h; tile 0Dh
	defb 013h,016h,039h,03eh,015h,005h,004h,014h,016h,004h,016h,004h,004h,005h,004h,004h; tile 0Eh
	defb 03ch,040h,057h,058h,03dh,041h,05bh,05eh,03ch,040h,060h,052h,03dh,041h,061h,053h; tile 0Fh
	defb 004h,016h,004h,005h,004h,005h,004h,016h,016h,004h,06bh,06ch,042h,040h,056h,05fh; tile 10h
	defb 03eh,03fh,03eh,03fh,014h,015h,014h,015h,06dh,06eh,06bh,06ch,05bh,05eh,056h,05fh; tile 11h
	defb 057h,058h,060h,052h,05bh,05eh,061h,053h,03eh,03fh,03eh,03fh,015h,014h,015h,014h; tile 12h
	defb 03eh,03fh,03eh,03fh,004h,014h,015h,014h,016h,016h,06dh,06eh,042h,040h,05bh,05eh; tile 13h
	defb 013h,040h,057h,058h,015h,041h,05bh,05eh,005h,016h,039h,03fh,042h,005h,016h,014h; tile 14h
	defb 03dh,040h,057h,058h,03ch,041h,05bh,05eh,013h,040h,059h,05dh,015h,041h,057h,058h; tile 15h
	defb 06dh,06eh,004h,016h,05bh,05eh,042h,005h,059h,05dh,057h,06eh,056h,05fh,05bh,05eh; tile 16h
	defb 039h,03fh,03eh,03fh,004h,014h,015h,014h,016h,004h,06dh,06eh,042h,040h,056h,05fh; tile 17h
	defb 013h,016h,039h,03fh,015h,004h,004h,014h,06dh,06eh,06bh,06ch,05bh,05eh,057h,058h; tile 18h
	defb 03eh,038h,057h,058h,014h,03bh,059h,05dh,005h,040h,056h,05fh,042h,041h,057h,060h; tile 19h
	defb 060h,057h,058h,060h,061h,05bh,05eh,061h,057h,058h,037h,03fh,05bh,05eh,03ah,015h; tile 1Ah
	defb 061h,059h,05dh,061h,057h,058h,057h,058h,03eh,03fh,03eh,038h,014h,015h,014h,03bh; tile 1Bh
	defb 039h,03fh,03eh,03fh,016h,014h,014h,015h,06dh,06eh,06bh,06ch,05bh,05eh,057h,058h; tile 1Ch
	defb 06bh,06ch,06dh,06eh,057h,058h,05bh,05eh,060h,052h,061h,05bh,061h,053h,057h,058h; tile 1Dh
	defb 057h,058h,03ch,016h,05bh,05eh,03dh,005h,059h,05dh,057h,06eh,056h,05fh,05bh,05eh; tile 1Eh
	defb 06bh,06ch,005h,016h,056h,05fh,042h,040h,060h,052h,03ch,041h,061h,053h,03dh,040h; tile 1Fh
	defb 06dh,058h,070h,055h,05bh,05eh,05ch,051h,060h,057h,058h,060h,061h,05bh,05eh,061h; tile 20h
	defb 059h,06ch,06dh,06eh,057h,058h,05bh,05eh,059h,05dh,061h,05bh,056h,05fh,057h,058h; tile 21h
	defb 057h,058h,070h,055h,05bh,05eh,05ch,051h,060h,057h,058h,060h,062h,062h,062h,062h; tile 22h
	defb 03eh,03fh,013h,041h,015h,014h,014h,040h,06dh,06eh,06bh,05dh,05bh,05eh,056h,05fh; tile 23h
	defb 03eh,03fh,03eh,03fh,014h,015h,014h,015h,06dh,06eh,06bh,06ch,062h,062h,062h,062h; tile 24h
	defb 03ch,004h,039h,03fh,03dh,004h,005h,014h,057h,06eh,06bh,06ch,062h,062h,062h,062h; tile 25h
	defb 013h,041h,057h,058h,014h,040h,05bh,05eh,06dh,058h,060h,052h,062h,062h,062h,062h; tile 26h
	defb 039h,038h,057h,058h,005h,03bh,059h,05dh,005h,040h,056h,05fh,042h,041h,057h,060h; tile 27h
	defb 039h,03eh,03fh,03eh,005h,014h,014h,015h,06bh,06ch,005h,005h,056h,05fh,042h,041h; tile 28h
	defb 03ch,040h,057h,058h,03dh,041h,05bh,05eh,03ch,016h,039h,03fh,03dh,005h,016h,014h; tile 29h
	defb 03eh,03fh,013h,004h,014h,015h,014h,016h,06dh,06eh,06bh,06ch,05bh,05eh,057h,058h; tile 2Ah
	defb 005h,040h,057h,058h,042h,041h,05bh,05eh,03dh,040h,060h,052h,03ch,041h,061h,053h; tile 2Bh
	defb 03ch,005h,06dh,06eh,03dh,041h,059h,05dh,03ch,040h,056h,05fh,03dh,041h,057h,060h; tile 2Ch
	defb 03ch,005h,039h,03fh,03dh,005h,016h,014h,03ch,016h,06dh,06eh,03dh,040h,05bh,05eh; tile 2Dh
	defb 005h,004h,039h,03eh,042h,005h,004h,014h,059h,06ch,06dh,06eh,057h,058h,05bh,05eh; tile 2Eh
	defb 013h,040h,057h,058h,014h,041h,05bh,05eh,06dh,058h,059h,05dh,05bh,05eh,057h,058h; tile 2Fh
	defb 013h,040h,057h,058h,015h,041h,05bh,05eh,005h,040h,060h,052h,042h,041h,061h,053h; tile 30h
	defb 06bh,06ch,005h,016h,056h,05fh,042h,005h,060h,052h,03ch,005h,061h,053h,03dh,040h; tile 31h
	defb 03ch,016h,004h,041h,03dh,005h,004h,040h,03ch,004h,016h,041h,03dh,005h,004h,040h; tile 32h
	defb 013h,016h,004h,041h,015h,005h,004h,040h,004h,004h,016h,041h,042h,005h,004h,040h; tile 33h
	defb 03ch,004h,004h,016h,03dh,005h,005h,005h,03ch,005h,004h,004h,03dh,016h,004h,005h; tile 34h
	defb 013h,004h,016h,041h,015h,004h,004h,040h,06dh,06eh,06bh,05dh,05bh,05eh,057h,058h; tile 35h
	defb 039h,03eh,03fh,03eh,005h,014h,014h,015h,005h,004h,005h,005h,004h,005h,016h,004h; tile 36h
	defb 03ch,004h,039h,03eh,03dh,005h,005h,014h,03ch,005h,004h,004h,03dh,016h,004h,005h; tile 37h
	defb 005h,005h,06dh,06eh,042h,041h,059h,05dh,03ch,040h,056h,05fh,03dh,041h,057h,060h; tile 38h
	defb 057h,058h,037h,038h,05bh,05eh,03ah,03bh,060h,052h,03ch,040h,061h,053h,03dh,041h; tile 39h
	defb 037h,038h,057h,058h,03ah,03bh,05bh,05eh,03ch,040h,060h,052h,03dh,041h,057h,058h; tile 3Ah
	defb 059h,05dh,057h,06eh,057h,058h,05bh,05eh,059h,05dh,061h,05bh,056h,05fh,057h,058h; tile 3Bh
	defb 0d6h,0d7h,0d8h,0d5h,0d6h,0d7h,0d8h,0d5h,0d6h,0d7h,0d8h,0d5h,0d6h,0d7h,0d8h,0d5h; tile 3Ch
	defb 0cah,0cbh,0cbh,0cch,0cbh,0cbh,0cah,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh; tile 3Dh
	defb 0d4h,0d3h,0d2h,0d1h,0d4h,0ceh,0d2h,0d1h,0d4h,0d3h,0d2h,0d1h,0d4h,0d3h,0d2h,0d1h; tile 3Eh
	defb 0d6h,0dah,0d8h,0d5h,0d6h,0d7h,0d8h,0d5h,0d6h,0d9h,0f4h,0f2h,0f1h,0f3h,0a9h,0a8h; tile 3Fh
	defb 0cbh,0cch,0cbh,0cah,0cdh,0cdh,0cdh,0cdh,0abh,0abh,0abh,0abh,0bfh,0c0h,0c0h,0c1h; tile 40h
	defb 0d4h,0ceh,0d2h,0d1h,0d4h,0d3h,0d2h,0d1h,0b5h,0d0h,0d2h,0d1h,0a8h,0b4h,0b6h,0cfh; tile 41h
	defb 0ach,0a5h,0adh,0a5h,0a8h,0a8h,0fbh,0a8h,0dbh,0adh,0a5h,0a5h,0f7h,0fbh,0f8h,0fah; tile 42h
	defb 0ebh,0ech,0ech,0edh,0eeh,0b8h,0b8h,0b9h,0efh,0bah,0bbh,0bch,0f0h,0bdh,0bdh,0beh; tile 43h
	defb 0dbh,0adh,0a5h,0b7h,0a8h,0b1h,0a8h,0a8h,0a5h,0a5h,0dbh,0adh,0f8h,0fah,0f7h,0fbh; tile 44h
	defb 086h,085h,085h,085h,088h,087h,088h,087h,0e3h,0e3h,0e3h,0e3h,0c5h,0c5h,0c5h,0c5h; tile 45h
	defb 086h,085h,085h,086h,087h,087h,088h,087h,087h,088h,087h,0e9h,0a0h,097h,0a1h,0c5h; tile 46h
	defb 085h,084h,08ch,0e1h,087h,088h,089h,0e2h,0e3h,0e3h,0e3h,0e8h,0c5h,0c5h,0c5h,0c5h; tile 47h
	defb 0eah,0e3h,0e3h,0e5h,0aah,0feh,0ffh,0c3h,0aah,083h,08ch,0e1h,0aah,082h,08bh,0e2h; tile 48h
	defb 0aah,083h,08bh,0e2h,0aah,082h,08ch,0e1h,0aah,083h,08bh,0e2h,0aah,082h,08ch,0e1h; tile 49h
	defb 0b2h,082h,08ch,0e1h,0b3h,083h,08bh,0e2h,0b0h,082h,08ch,0e1h,0aeh,083h,08bh,0e2h; tile 4Ah
	defb 0c2h,09ah,08eh,08ah,0c2h,08dh,087h,088h,0e6h,0e3h,0e3h,0e8h,0e0h,0c5h,0c5h,0c5h; tile 4Bh
	defb 0c2h,09ah,08bh,0c9h,0c2h,09bh,08ch,0c9h,0c2h,09ah,08bh,0c9h,0c2h,09bh,08ch,0c9h; tile 4Ch
	defb 0c2h,09ah,08bh,0a6h,0c2h,09bh,08ch,0afh,0c2h,09ah,08bh,0a7h,0c2h,09bh,08ch,0f9h; tile 4Dh
	defb 0c4h,0a4h,0c7h,0c8h,058h,092h,092h,092h,058h,042h,005h,004h,058h,03ch,004h,005h; tile 4Eh
	defb 0c8h,0c7h,0c8h,0c7h,092h,092h,092h,092h,016h,005h,004h,005h,005h,004h,005h,016h; tile 4Fh
	defb 0e4h,0e3h,0e3h,0f6h,0c2h,0feh,0feh,0c9h,0c2h,09bh,08ch,0c9h,0c2h,09ah,08bh,0c9h; tile 50h
	defb 096h,097h,09ch,0a4h,09dh,09eh,09fh,092h,016h,005h,004h,005h,005h,004h,005h,016h; tile 51h
	defb 0c8h,0c7h,0c8h,0c4h,092h,092h,092h,092h,016h,005h,004h,005h,005h,004h,005h,040h; tile 52h
	defb 004h,005h,016h,004h,06dh,06eh,016h,016h,059h,05dh,06bh,06ch,056h,05fh,05bh,05eh; tile 53h
	defb 012h,040h,057h,058h,092h,041h,05bh,05eh,005h,040h,059h,05dh,06bh,05dh,057h,058h; tile 54h
	defb 016h,005h,06dh,058h,004h,040h,059h,05dh,06dh,058h,056h,05fh,05bh,05eh,057h,060h; tile 55h
	defb 070h,055h,056h,05fh,05ch,051h,061h,058h,060h,052h,057h,058h,061h,053h,01eh,022h; tile 56h
	defb 056h,05fh,05eh,056h,057h,058h,057h,058h,021h,020h,021h,020h,002h,007h,006h,00ah; tile 57h
	defb 061h,057h,058h,05eh,058h,057h,058h,057h,021h,028h,021h,020h,007h,006h,007h,008h; tile 58h
	defb 058h,01eh,023h,002h,055h,029h,008h,006h,052h,025h,006h,006h,052h,024h,006h,006h; tile 59h
	defb 061h,025h,006h,006h,058h,024h,007h,009h,06fh,025h,008h,001h,060h,024h,008h,009h; tile 5Ah
	defb 006h,006h,006h,007h,007h,007h,006h,006h,006h,007h,007h,007h,006h,006h,007h,008h; tile 5Bh
	defb 007h,00ah,001h,001h,007h,008h,001h,008h,009h,001h,009h,001h,003h,002h,003h,001h; tile 5Ch
	defb 00ah,00ah,008h,002h,008h,001h,001h,001h,001h,008h,00ah,009h,00ah,009h,008h,00ah; tile 5Dh
	defb 003h,001h,001h,001h,001h,008h,009h,008h,00ah,008h,009h,00ah,009h,009h,008h,001h; tile 5Eh
	defb 008h,009h,008h,001h,008h,001h,001h,001h,009h,008h,001h,001h,001h,00ah,009h,008h; tile 5Fh
	defb 001h,001h,003h,003h,008h,008h,001h,003h,008h,002h,003h,001h,001h,001h,001h,001h; tile 60h
	defb 001h,001h,001h,001h,001h,008h,009h,00ah,008h,001h,008h,009h,001h,001h,001h,001h; tile 61h
	defb 001h,002h,009h,002h,008h,001h,008h,00ah,008h,00ah,001h,001h,008h,009h,008h,001h; tile 62h
	defb 006h,007h,006h,008h,006h,006h,001h,001h,007h,00ah,001h,001h,001h,001h,001h,001h; tile 63h
	defb 004h,016h,005h,004h,043h,005h,004h,041h,036h,004h,004h,040h,045h,047h,046h,047h; tile 64h
	defb 0c8h,0c7h,0c8h,0c4h,092h,092h,092h,06dh,016h,005h,040h,057h,005h,06bh,05dh,059h; tile 65h
	defb 086h,085h,085h,085h,088h,087h,088h,087h,0e3h,0e3h,0e3h,0e8h,0c5h,0c5h,0c5h,0c5h; tile 66h
	defb 0c2h,09ah,08eh,08ah,0c2h,08dh,087h,088h,0e6h,0e3h,0e3h,0e3h,0e0h,0c5h,0c5h,0c5h; tile 67h
	defb 004h,004h,004h,016h,046h,047h,046h,047h,009h,009h,00ah,006h,001h,003h,009h,00ah; tile 68h
	defb 044h,030h,031h,031h,033h,016h,004h,004h,034h,004h,004h,016h,036h,016h,004h,004h; tile 69h
	defb 033h,004h,005h,005h,034h,005h,004h,016h,036h,016h,004h,005h,062h,062h,062h,062h; tile 6Ah
	defb 030h,031h,032h,032h,016h,005h,004h,005h,004h,005h,004h,016h,005h,016h,005h,004h; tile 6Bh
	defb 001h,001h,00ah,036h,001h,001h,008h,045h,001h,001h,003h,00ah,001h,001h,001h,001h; tile 6Ch
	defb 001h,00ah,009h,033h,001h,009h,009h,034h,003h,001h,00ah,036h,001h,003h,00ah,034h; tile 6Dh
	defb 0c4h,0a4h,0c7h,0c8h,093h,092h,092h,092h,004h,005h,005h,004h,016h,004h,005h,005h; tile 6Eh
	defb 061h,057h,058h,05eh,058h,057h,058h,057h,021h,028h,021h,020h,00ah,009h,008h,044h; tile 6Fh
	defb 02ah,008h,00ah,001h,048h,006h,00ah,002h,049h,007h,009h,001h,04ah,006h,001h,001h; tile 70h
	defb 06bh,06ch,06dh,06eh,057h,058h,057h,01eh,060h,052h,057h,058h,061h,053h,05bh,05eh; tile 71h
	defb 058h,008h,001h,001h,022h,008h,002h,001h,008h,002h,001h,001h,009h,001h,001h,001h; tile 72h
	defb 06bh,06ch,06dh,06eh,057h,058h,058h,01eh,070h,058h,01eh,023h,05ch,058h,029h,01fh; tile 73h
	defb 068h,06ah,068h,06ah,065h,066h,065h,066h,065h,066h,065h,066h,069h,067h,069h,067h; tile 74h
	defb 012h,012h,012h,012h,004h,005h,004h,016h,016h,004h,016h,004h,004h,005h,004h,004h; tile 75h
	defb 057h,058h,03ch,0c9h,05bh,05eh,03dh,0c9h,060h,052h,03ch,0c9h,061h,053h,03dh,0c9h; tile 76h
	defb 059h,05dh,03ch,0a6h,056h,05fh,03dh,0afh,061h,053h,03ch,0a7h,057h,058h,03dh,0f9h; tile 77h
	defb 0b2h,012h,040h,058h,0b3h,012h,041h,05dh,0b0h,012h,040h,05fh,0aeh,012h,041h,058h; tile 78h
	defb 0aah,059h,05dh,058h,0aah,057h,058h,059h,0aah,059h,05dh,052h,0aah,057h,058h,053h; tile 79h
	defb 004h,016h,004h,06dh,004h,005h,004h,040h,016h,004h,016h,041h,004h,005h,004h,06dh; tile 7Ah
	defb 013h,016h,004h,041h,015h,005h,004h,040h,004h,004h,016h,041h,016h,005h,004h,040h; tile 7Bh
	defb 039h,03eh,03fh,038h,005h,014h,014h,03bh,005h,004h,005h,040h,004h,005h,016h,040h; tile 7Ch
	defb 037h,03eh,03fh,03eh,03ah,015h,014h,015h,03ch,004h,005h,005h,03dh,005h,016h,004h; tile 7Dh
	defb 004h,016h,004h,041h,042h,005h,016h,040h,03ch,004h,004h,041h,03dh,005h,004h,040h; tile 7Eh
	defb 03fh,057h,057h,058h,014h,039h,038h,057h,005h,004h,03bh,057h,004h,005h,016h,040h; tile 7Fh
	defb 004h,016h,004h,004h,004h,005h,016h,005h,004h,004h,004h,041h,042h,005h,004h,040h; tile 80h
	defb 057h,058h,058h,058h,05bh,05eh,058h,037h,059h,05dh,03ch,014h,05bh,05eh,03dh,004h; tile 81h
	defb 057h,058h,03ch,004h,05bh,05eh,03dh,005h,060h,052h,03ch,016h,061h,053h,03dh,005h; tile 82h
	defb 057h,058h,037h,03fh,05bh,058h,015h,015h,058h,015h,016h,005h,03ch,005h,004h,004h; tile 83h
	defb 061h,025h,00ah,008h,058h,024h,007h,008h,06fh,025h,006h,007h,062h,062h,062h,062h; tile 84h
	defb 001h,001h,001h,002h,003h,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,003h; tile 85h
	defb 061h,025h,008h,001h,058h,024h,009h,001h,06fh,025h,008h,001h,060h,024h,008h,009h; tile 86h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 87h
	defb 056h,05fh,024h,008h,057h,058h,025h,008h,020h,021h,022h,009h,008h,008h,009h,001h; tile 88h
	defb 001h,008h,002h,001h,003h,001h,008h,009h,001h,001h,00ah,001h,001h,003h,001h,001h; tile 89h
	defb 003h,001h,001h,001h,001h,001h,001h,001h,008h,001h,001h,008h,062h,062h,062h,062h; tile 8Ah
	defb 058h,01eh,023h,006h,055h,058h,02ah,007h,052h,057h,058h,00ah,052h,05bh,05eh,058h; tile 8Bh
	defb 004h,016h,004h,005h,004h,005h,004h,016h,016h,004h,016h,004h,064h,062h,062h,062h; tile 8Ch
	defb 001h,001h,001h,001h,001h,001h,008h,001h,008h,00ah,008h,009h,062h,062h,062h,062h; tile 8Dh
	defb 001h,001h,002h,001h,003h,00ah,001h,008h,008h,00ah,009h,009h,062h,062h,062h,062h; tile 8Eh
	defb 031h,032h,057h,053h,005h,040h,05ah,071h,016h,041h,059h,06fh,005h,040h,057h,058h; tile 8Fh
	defb 016h,041h,05bh,05eh,004h,040h,057h,05dh,005h,041h,05bh,05eh,062h,062h,062h,062h; tile 90h
	defb 001h,008h,057h,058h,001h,00ah,05bh,05eh,001h,007h,057h,05dh,001h,008h,056h,05eh; tile 91h
	defb 001h,009h,057h,058h,001h,00ah,05bh,05eh,009h,009h,057h,056h,001h,00ah,057h,058h; tile 92h
	defb 059h,05dh,057h,071h,057h,057h,05bh,06fh,057h,057h,058h,05dh,059h,05dh,059h,057h; tile 93h
	defb 027h,020h,021h,020h,001h,001h,002h,00ah,001h,001h,001h,001h,001h,001h,001h,001h; tile 94h
	defb 021h,020h,021h,020h,008h,007h,006h,007h,001h,009h,007h,00ah,001h,003h,001h,001h; tile 95h
	defb 021h,020h,057h,058h,006h,006h,05bh,05eh,007h,006h,057h,058h,00ah,007h,05bh,05eh; tile 96h
	defb 0aah,057h,058h,057h,0aah,03fh,038h,059h,0aah,012h,03bh,052h,0aah,012h,041h,053h; tile 97h
	defb 012h,012h,004h,039h,004h,005h,004h,005h,005h,004h,005h,005h,005h,004h,005h,004h; tile 98h
	defb 057h,058h,03ch,011h,05bh,05eh,03dh,016h,059h,05dh,03ch,005h,05bh,05eh,03dh,005h; tile 99h
	defb 06eh,004h,004h,016h,037h,005h,005h,005h,03ch,005h,004h,004h,06eh,016h,004h,005h; tile 9Ah
	defb 057h,058h,03ch,016h,05bh,05eh,03dh,005h,059h,05dh,03ch,005h,056h,05fh,057h,06eh; tile 9Bh
	defb 057h,06eh,004h,016h,05bh,05eh,042h,005h,059h,05dh,057h,06eh,056h,05fh,05bh,05eh; tile 9Ch
	defb 016h,004h,005h,005h,005h,016h,005h,041h,016h,005h,016h,040h,005h,005h,016h,041h; tile 9Dh
	defb 005h,016h,004h,004h,004h,005h,016h,004h,005h,005h,004h,005h,075h,075h,076h,075h; tile 9Eh
	defb 057h,06eh,004h,016h,05bh,05eh,042h,005h,059h,05dh,03ch,005h,075h,076h,075h,075h; tile 9Fh
	defb 012h,040h,057h,058h,092h,041h,05bh,05eh,004h,040h,060h,052h,004h,041h,061h,060h; tile A0h
	defb 005h,040h,057h,058h,004h,041h,05bh,05eh,005h,040h,059h,05dh,076h,075h,075h,075h; tile A1h
	defb 004h,005h,004h,016h,005h,016h,005h,004h,005h,004h,016h,005h,078h,077h,077h,079h; tile A2h
	defb 0c8h,0c7h,0c8h,0c4h,092h,092h,092h,092h,016h,005h,004h,005h,005h,004h,005h,016h; tile A3h
	defb 001h,001h,00ah,033h,001h,009h,008h,034h,001h,001h,00ah,036h,003h,001h,009h,034h; tile A4h
	defb 005h,004h,016h,004h,016h,004h,005h,004h,004h,005h,016h,004h,062h,063h,004h,005h; tile A5h
	defb 004h,016h,004h,005h,004h,005h,016h,004h,016h,004h,004h,005h,062h,062h,062h,062h; tile A6h
	defb 03ch,004h,039h,03eh,03dh,005h,004h,014h,059h,06ch,06dh,06eh,057h,058h,05bh,05eh; tile A7h
	defb 016h,005h,004h,005h,004h,004h,016h,004h,005h,016h,004h,005h,076h,075h,075h,04fh; tile A8h
	defb 004h,004h,004h,005h,004h,016h,005h,004h,005h,004h,004h,016h,04eh,075h,075h,075h; tile A9h
	defb 005h,004h,005h,005h,004h,005h,016h,005h,016h,004h,005h,004h,077h,077h,07ah,077h; tile AAh
; A994h. Tile set base. 154 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 99h.
tileset_tower_rear_0:
	defb 0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah,0ebh,0ech,0edh,0eeh; tile 00h
	defb 096h,082h,003h,003h,096h,082h,001h,002h,096h,082h,002h,003h,0fdh,0fdh,0fdh,0fdh; tile 01h
	defb 0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h; tile 02h
	defb 001h,002h,001h,003h,003h,003h,002h,002h,008h,002h,003h,001h,005h,001h,003h,002h; tile 03h
	defb 007h,005h,005h,006h,002h,003h,003h,001h,001h,003h,001h,003h,002h,003h,003h,003h; tile 04h
	defb 006h,001h,002h,003h,002h,003h,002h,001h,003h,002h,003h,003h,003h,001h,003h,002h; tile 05h
	defb 007h,006h,005h,006h,001h,002h,003h,001h,002h,003h,002h,001h,0fdh,0fdh,0fdh,0fdh; tile 06h
	defb 005h,002h,001h,002h,001h,003h,002h,001h,003h,001h,003h,002h,0fdh,0fdh,0fdh,0fdh; tile 07h
	defb 096h,082h,003h,001h,096h,082h,001h,003h,096h,082h,002h,003h,096h,082h,003h,001h; tile 08h
	defb 096h,082h,0dfh,0e0h,096h,082h,0e3h,0e4h,096h,082h,0e7h,0e8h,096h,082h,0ebh,0ech; tile 09h
	defb 0e1h,0e2h,001h,002h,0e5h,0e6h,002h,003h,0e9h,0eah,008h,001h,0edh,0eeh,006h,002h; tile 0Ah
	defb 002h,001h,003h,002h,003h,002h,001h,003h,001h,003h,003h,002h,0fah,0fbh,0fbh,0fch; tile 0Bh
	defb 002h,003h,003h,001h,003h,001h,002h,003h,002h,003h,001h,002h,0fdh,0fdh,0fdh,0fdh; tile 0Ch
	defb 096h,082h,007h,006h,096h,082h,002h,001h,096h,082h,001h,002h,096h,082h,002h,003h; tile 0Dh
	defb 005h,006h,005h,002h,002h,003h,002h,001h,001h,002h,002h,003h,002h,001h,003h,001h; tile 0Eh
	defb 003h,003h,001h,002h,003h,002h,003h,003h,002h,001h,002h,002h,003h,002h,003h,001h; tile 0Fh
	defb 0a1h,0ach,0adh,0a2h,0a5h,0a6h,0b0h,0b1h,0b2h,0b3h,0b6h,0a9h,0b8h,0b7h,0b6h,0b9h; tile 10h
	defb 004h,005h,006h,005h,003h,002h,001h,003h,002h,001h,003h,002h,0fdh,0fdh,0fdh,0fdh; tile 11h
	defb 0aeh,0bdh,0bdh,0afh,0a3h,0beh,0beh,0a4h,006h,005h,006h,005h,002h,003h,001h,002h; tile 12h
	defb 006h,005h,006h,096h,001h,003h,002h,096h,003h,002h,001h,096h,002h,001h,003h,096h; tile 13h
	defb 0b8h,0b7h,0b6h,0b9h,0a8h,0b7h,0b6h,0b9h,0bah,0bbh,0a7h,0bch,0b4h,080h,080h,0b5h; tile 14h
	defb 005h,003h,003h,001h,006h,002h,003h,003h,005h,001h,002h,003h,006h,002h,001h,002h; tile 15h
	defb 006h,005h,004h,005h,001h,003h,002h,003h,003h,001h,003h,003h,002h,003h,003h,001h; tile 16h
	defb 002h,003h,001h,096h,003h,003h,002h,096h,001h,002h,001h,096h,002h,001h,002h,096h; tile 17h
	defb 0a3h,0beh,0beh,0a4h,007h,005h,006h,005h,001h,003h,001h,003h,003h,001h,002h,003h; tile 18h
	defb 005h,001h,003h,001h,006h,003h,002h,003h,003h,003h,003h,001h,003h,001h,003h,003h; tile 19h
	defb 003h,001h,002h,09ah,003h,002h,003h,09bh,001h,003h,001h,09bh,003h,003h,002h,092h; tile 1Ah
	defb 084h,085h,002h,001h,003h,002h,001h,003h,001h,003h,002h,001h,0fdh,0fdh,0fdh,0fdh; tile 1Bh
	defb 0efh,0f0h,0f1h,0efh,091h,0f2h,0f3h,091h,091h,0f2h,0f4h,091h,0f5h,0f7h,0f6h,0f5h; tile 1Ch
	defb 081h,081h,081h,081h,002h,003h,001h,003h,001h,002h,003h,001h,0fdh,0fdh,0fdh,0fdh; tile 1Dh
	defb 003h,001h,002h,088h,001h,002h,003h,001h,002h,003h,001h,003h,0fdh,0fdh,0fdh,0fdh; tile 1Eh
	defb 09ah,082h,003h,002h,09bh,082h,002h,001h,09bh,082h,003h,002h,092h,082h,001h,003h; tile 1Fh
	defb 0aeh,0bdh,0bdh,0afh,0a3h,0beh,0beh,0a4h,082h,005h,006h,005h,082h,001h,002h,003h; tile 20h
	defb 082h,002h,001h,003h,082h,003h,002h,001h,082h,001h,003h,002h,082h,003h,002h,001h; tile 21h
	defb 080h,080h,080h,080h,05dh,05eh,05fh,04ah,001h,001h,003h,003h,001h,003h,001h,003h; tile 22h
	defb 080h,05dh,05fh,04ah,060h,002h,001h,002h,002h,001h,001h,002h,001h,003h,002h,001h; tile 23h
	defb 096h,080h,080h,080h,096h,05dh,05fh,04ah,096h,082h,003h,001h,096h,082h,003h,003h; tile 24h
	defb 025h,020h,023h,095h,026h,022h,024h,095h,025h,024h,021h,095h,026h,021h,024h,095h; tile 25h
	defb 097h,097h,097h,09ah,091h,091h,091h,09bh,091h,091h,091h,09bh,091h,091h,091h,092h; tile 26h
	defb 09ah,097h,097h,097h,09bh,091h,09fh,0a0h,09bh,091h,0aah,0abh,092h,091h,091h,091h; tile 27h
	defb 098h,097h,097h,097h,090h,091h,091h,091h,090h,091h,091h,091h,090h,091h,091h,091h; tile 28h
	defb 001h,003h,002h,001h,003h,002h,001h,002h,066h,017h,018h,018h,067h,019h,01ch,01ch; tile 29h
	defb 001h,002h,003h,001h,002h,001h,001h,003h,06ah,02fh,04ch,03ah,06bh,02eh,02bh,02eh; tile 2Ah
	defb 058h,080h,080h,080h,059h,04ah,05dh,05eh,021h,002h,003h,001h,002h,001h,002h,003h; tile 2Bh
	defb 056h,019h,01ch,01ch,057h,01dh,01eh,01eh,00ah,001h,003h,001h,003h,002h,001h,003h; tile 2Ch
	defb 069h,019h,01ch,01ch,069h,019h,01ch,01ch,069h,016h,01eh,01eh,069h,019h,01ch,01ch; tile 2Dh
	defb 06ch,080h,02dh,031h,06dh,080h,080h,080h,06dh,080h,080h,080h,06dh,080h,080h,080h; tile 2Eh
	defb 003h,002h,007h,005h,002h,001h,003h,001h,003h,002h,001h,002h,001h,003h,002h,001h; tile 2Fh
	defb 080h,080h,03bh,011h,080h,080h,047h,011h,080h,080h,048h,012h,080h,080h,03eh,011h; tile 30h
	defb 080h,080h,03fh,015h,080h,080h,03fh,040h,080h,080h,041h,02eh,080h,080h,080h,080h; tile 31h
	defb 003h,001h,003h,003h,04eh,044h,04dh,02fh,02bh,02ch,030h,02eh,02dh,031h,032h,080h; tile 32h
	defb 04eh,03ah,04dh,04fh,02bh,02ch,02dh,02eh,02dh,031h,032h,080h,080h,080h,080h,080h; tile 33h
	defb 00fh,036h,080h,080h,04eh,037h,080h,080h,02bh,038h,080h,080h,030h,080h,080h,080h; tile 34h
	defb 002h,00fh,034h,080h,003h,046h,037h,080h,00eh,033h,034h,080h,010h,035h,080h,080h; tile 35h
	defb 032h,080h,02dh,031h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 36h
	defb 003h,003h,003h,003h,003h,001h,003h,003h,04dh,02fh,04ch,03ah,030h,02eh,02bh,02ch; tile 37h
	defb 081h,081h,081h,081h,001h,003h,002h,001h,002h,001h,003h,002h,002h,003h,001h,003h; tile 38h
	defb 04eh,03ah,051h,002h,02bh,02ch,03bh,009h,030h,031h,052h,003h,080h,03ch,003h,003h; tile 39h
	defb 002h,039h,04dh,02fh,010h,037h,030h,02bh,00eh,033h,032h,080h,003h,045h,080h,080h; tile 3Ah
	defb 00eh,033h,080h,080h,010h,035h,080h,080h,00fh,036h,080h,080h,010h,037h,080h,080h; tile 3Bh
	defb 081h,081h,081h,081h,0a1h,0ach,0adh,0a2h,0a5h,0a6h,0b0h,0b1h,0b2h,0b3h,0b6h,0a9h; tile 3Ch
	defb 080h,047h,009h,002h,080h,048h,049h,012h,080h,080h,03bh,00bh,080h,080h,03dh,011h; tile 3Dh
	defb 003h,002h,0dfh,0e0h,001h,003h,0e3h,0e4h,002h,001h,0e7h,0e8h,003h,002h,0ebh,0ech; tile 3Eh
	defb 0e1h,0e2h,001h,002h,0e5h,0e6h,002h,001h,0e9h,0eah,008h,003h,0edh,0eeh,005h,002h; tile 3Fh
	defb 004h,005h,002h,003h,002h,003h,002h,001h,003h,001h,002h,003h,002h,002h,003h,001h; tile 40h
	defb 003h,07ah,07bh,006h,003h,07ah,07bh,006h,0d8h,0c4h,0bfh,0c3h,0b8h,0c5h,0bfh,0b9h; tile 41h
	defb 081h,081h,081h,081h,001h,001h,002h,002h,002h,07ah,07bh,008h,003h,07ah,07bh,006h; tile 42h
	defb 080h,080h,080h,080h,062h,05eh,05fh,04ah,003h,002h,002h,003h,001h,003h,001h,003h; tile 43h
	defb 06dh,080h,080h,080h,06dh,080h,080h,080h,06dh,080h,080h,080h,06dh,080h,080h,080h; tile 44h
	defb 0d9h,0c5h,0dah,0ddh,0dbh,0dch,0c6h,0c7h,0c8h,0cah,0d5h,0c0h,0cdh,0deh,0cch,0cbh; tile 45h
	defb 081h,081h,0a1h,0ach,003h,002h,0a5h,0a6h,001h,002h,0b2h,0b3h,001h,003h,0b8h,0b7h; tile 46h
	defb 0adh,0a2h,081h,081h,0b0h,0b1h,002h,001h,0b6h,0a9h,008h,003h,0b6h,0b9h,004h,002h; tile 47h
	defb 080h,080h,080h,080h,05dh,04ah,080h,080h,002h,002h,062h,080h,001h,003h,003h,062h; tile 48h
	defb 0ceh,0d4h,0d5h,0d3h,0cfh,0d6h,0d7h,0d2h,0d0h,0c1h,0c2h,0d1h,007h,005h,006h,005h; tile 49h
	defb 003h,003h,0a8h,0b7h,003h,001h,0bah,0bbh,002h,003h,0b4h,000h,001h,002h,0aeh,0bdh; tile 4Ah
	defb 0b6h,0b9h,006h,001h,0a7h,0bch,005h,003h,000h,0b5h,006h,002h,0bdh,0afh,006h,001h; tile 4Bh
	defb 00eh,033h,080h,080h,046h,035h,080h,080h,045h,036h,080h,080h,010h,036h,080h,080h; tile 4Ch
	defb 080h,080h,048h,011h,080h,080h,052h,003h,080h,03ch,00bh,001h,080h,03dh,011h,001h; tile 4Dh
	defb 003h,003h,0a3h,0beh,002h,003h,007h,005h,003h,001h,003h,003h,003h,002h,002h,002h; tile 4Eh
	defb 0beh,0a4h,005h,003h,006h,005h,004h,001h,003h,002h,003h,002h,002h,001h,002h,001h; tile 4Fh
	defb 076h,077h,0a1h,0ach,076h,077h,0a5h,0a6h,076h,077h,0b2h,0b3h,076h,077h,0b8h,0b7h; tile 50h
	defb 003h,002h,003h,003h,001h,003h,04eh,051h,04eh,03ah,02bh,02eh,02bh,02ch,02dh,02eh; tile 51h
	defb 002h,002h,04eh,051h,04eh,03ah,02bh,02eh,02bh,02ch,02dh,02eh,032h,080h,02dh,031h; tile 52h
	defb 080h,047h,009h,002h,080h,048h,049h,012h,080h,080h,03dh,040h,080h,080h,041h,02eh; tile 53h
	defb 076h,077h,0a8h,0b7h,076h,077h,0bah,0bbh,078h,079h,0b4h,000h,025h,026h,0aeh,0bdh; tile 54h
	defb 003h,003h,001h,003h,002h,002h,003h,001h,003h,001h,002h,003h,008h,002h,003h,001h; tile 55h
	defb 080h,080h,080h,096h,080h,080h,080h,096h,080h,080h,080h,096h,05dh,05dh,05fh,096h; tile 56h
	defb 06fh,06fh,06fh,06fh,071h,071h,071h,071h,073h,073h,073h,073h,075h,075h,075h,075h; tile 57h
	defb 06eh,06fh,06fh,06fh,070h,071h,071h,071h,072h,073h,073h,073h,074h,075h,075h,075h; tile 58h
	defb 029h,023h,023h,023h,001h,003h,002h,001h,002h,001h,002h,003h,003h,002h,001h,002h; tile 59h
	defb 023h,023h,023h,023h,001h,003h,002h,001h,003h,002h,001h,003h,002h,001h,002h,001h; tile 5Ah
	defb 09ah,097h,097h,093h,09bh,091h,091h,095h,09bh,091h,091h,095h,092h,091h,091h,095h; tile 5Bh
	defb 024h,081h,081h,095h,002h,003h,001h,095h,003h,001h,002h,095h,001h,002h,001h,095h; tile 5Ch
	defb 08ah,003h,002h,003h,003h,001h,003h,002h,001h,002h,003h,001h,003h,003h,001h,003h; tile 5Dh
	defb 003h,002h,001h,095h,003h,001h,003h,095h,002h,003h,002h,095h,003h,001h,001h,095h; tile 5Eh
	defb 081h,081h,081h,081h,001h,003h,002h,001h,008h,001h,003h,002h,004h,003h,001h,003h; tile 5Fh
	defb 080h,03bh,011h,001h,080h,047h,011h,003h,080h,048h,012h,001h,080h,03eh,011h,001h; tile 60h
	defb 047h,009h,001h,003h,048h,049h,012h,002h,080h,03bh,00bh,001h,080h,03dh,011h,002h; tile 61h
	defb 047h,081h,081h,081h,048h,049h,012h,002h,080h,03bh,00bh,001h,080h,03dh,011h,002h; tile 62h
	defb 080h,048h,011h,001h,080h,052h,003h,003h,03ch,00bh,001h,003h,03dh,011h,001h,001h; tile 63h
	defb 003h,002h,001h,002h,076h,077h,002h,001h,076h,077h,08eh,002h,076h,077h,028h,001h; tile 64h
	defb 0aeh,07ah,07bh,0afh,0a3h,07ah,07bh,0a4h,007h,07ah,07bh,005h,002h,07ah,07bh,006h; tile 65h
	defb 09bh,09ch,09dh,09dh,096h,097h,098h,099h,096h,099h,099h,097h,096h,097h,099h,099h; tile 66h
	defb 09dh,09dh,09ch,09eh,099h,099h,099h,09ah,099h,097h,098h,09ah,099h,099h,099h,09ah; tile 67h
	defb 076h,077h,028h,003h,076h,077h,028h,002h,078h,079h,028h,002h,006h,026h,027h,001h; tile 68h
	defb 002h,003h,001h,094h,001h,001h,003h,095h,003h,002h,001h,095h,001h,003h,002h,095h; tile 69h
	defb 096h,099h,099h,099h,096h,098h,099h,099h,096h,099h,097h,099h,09fh,0a0h,0a1h,0a1h; tile 6Ah
	defb 099h,099h,099h,09ah,099h,097h,099h,09ah,099h,098h,097h,09ah,0a1h,0a1h,0a0h,0a2h; tile 6Bh
	defb 0a4h,001h,002h,003h,090h,008h,003h,001h,090h,005h,002h,003h,090h,006h,001h,002h; tile 6Ch
	defb 0b1h,005h,003h,001h,0b3h,004h,002h,002h,0b2h,005h,001h,003h,0b0h,006h,003h,002h; tile 6Dh
	defb 0a6h,0a7h,0bch,0bah,0a7h,0adh,091h,092h,0abh,0a8h,091h,092h,0b4h,0a6h,0b7h,0ach; tile 6Eh
	defb 0bdh,0bbh,0a7h,0a7h,091h,092h,0abh,0a7h,091h,092h,0b4h,0abh,0b7h,0ach,0a7h,0a8h; tile 6Fh
	defb 002h,001h,003h,095h,003h,001h,002h,095h,008h,002h,001h,095h,006h,003h,001h,095h; tile 70h
	defb 005h,003h,003h,0a5h,003h,003h,001h,0a9h,003h,002h,003h,0aah,001h,003h,002h,0b5h; tile 71h
	defb 090h,006h,003h,001h,090h,005h,001h,003h,090h,006h,002h,001h,090h,005h,003h,002h; tile 72h
	defb 080h,080h,080h,080h,05dh,05eh,05fh,04ah,094h,001h,003h,003h,096h,003h,001h,003h; tile 73h
	defb 096h,003h,0dfh,0e0h,096h,003h,0e3h,0e4h,096h,089h,0e7h,0e8h,096h,082h,0ebh,0ech; tile 74h
	defb 003h,002h,003h,007h,001h,003h,001h,003h,002h,002h,002h,002h,003h,001h,003h,001h; tile 75h
	defb 00eh,033h,080h,080h,010h,035h,080h,080h,00fh,036h,080h,080h,0fdh,0fdh,0fdh,0fdh; tile 76h
	defb 080h,080h,080h,080h,000h,080h,080h,080h,062h,080h,080h,080h,002h,062h,080h,080h; tile 77h
	defb 090h,091h,091h,091h,090h,091h,091h,091h,028h,027h,028h,027h,022h,020h,022h,021h; tile 78h
	defb 090h,091h,091h,09bh,090h,091h,091h,09bh,028h,027h,028h,027h,022h,024h,020h,021h; tile 79h
	defb 0efh,0f0h,0f1h,0efh,091h,0f2h,0f3h,091h,027h,028h,027h,028h,021h,023h,021h,022h; tile 7Ah
	defb 09bh,091h,091h,091h,09bh,091h,091h,091h,027h,028h,027h,028h,024h,022h,023h,022h; tile 7Bh
	defb 096h,025h,020h,021h,096h,026h,023h,024h,096h,025h,024h,022h,096h,026h,021h,020h; tile 7Ch
	defb 020h,021h,020h,021h,022h,023h,021h,022h,021h,024h,022h,023h,020h,021h,020h,023h; tile 7Dh
	defb 021h,022h,020h,021h,020h,020h,021h,022h,022h,023h,021h,024h,020h,023h,020h,021h; tile 7Eh
	defb 020h,021h,020h,020h,022h,023h,022h,021h,020h,022h,021h,022h,023h,020h,024h,021h; tile 7Fh
	defb 096h,091h,091h,091h,096h,091h,091h,091h,096h,025h,028h,027h,096h,026h,024h,021h; tile 80h
	defb 019h,01ah,01bh,01ch,022h,020h,024h,020h,021h,023h,021h,022h,024h,020h,022h,023h; tile 81h
	defb 025h,021h,022h,023h,020h,024h,023h,020h,020h,020h,021h,021h,021h,023h,020h,022h; tile 82h
	defb 024h,022h,020h,021h,026h,020h,021h,022h,025h,023h,021h,024h,026h,023h,020h,021h; tile 83h
	defb 060h,0e0h,0e1h,061h,0e3h,0e4h,0e5h,0e6h,0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h; tile 84h
	defb 096h,026h,022h,023h,096h,025h,020h,021h,096h,026h,024h,022h,094h,097h,097h,097h; tile 85h
	defb 023h,021h,020h,023h,022h,024h,022h,021h,021h,021h,020h,024h,097h,097h,097h,097h; tile 86h
	defb 0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah,097h,097h,097h,097h; tile 87h
	defb 022h,020h,024h,023h,020h,022h,021h,024h,060h,0e0h,0e1h,061h,0e3h,0e4h,0e5h,0e6h; tile 88h
	defb 024h,020h,021h,095h,020h,021h,024h,095h,023h,022h,023h,095h,097h,097h,097h,094h; tile 89h
	defb 021h,020h,022h,095h,020h,021h,023h,095h,022h,024h,021h,095h,020h,021h,024h,095h; tile 8Ah
	defb 090h,091h,091h,095h,090h,091h,091h,095h,028h,027h,028h,095h,022h,020h,022h,095h; tile 8Bh
	defb 020h,021h,020h,021h,023h,020h,022h,021h,022h,020h,023h,022h,097h,097h,097h,097h; tile 8Ch
	defb 023h,020h,023h,021h,020h,024h,021h,020h,021h,023h,022h,021h,097h,097h,097h,094h; tile 8Dh
	defb 024h,020h,023h,021h,024h,021h,020h,021h,020h,021h,022h,022h,0efh,0f0h,0f1h,0efh; tile 8Eh
	defb 023h,020h,023h,022h,022h,024h,020h,021h,021h,020h,022h,022h,094h,097h,097h,097h; tile 8Fh
	defb 0a8h,0b7h,0b6h,0b9h,0bah,0bbh,0a7h,0bch,0b4h,080h,080h,0b5h,0aeh,0bdh,0bdh,0afh; tile 90h
	defb 001h,003h,002h,001h,008h,002h,001h,003h,006h,003h,003h,001h,005h,001h,002h,003h; tile 91h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 92h
	defb 003h,003h,002h,001h,001h,002h,003h,002h,0d8h,0c4h,0bfh,0c3h,0b8h,0c5h,0bfh,0b9h; tile 93h
	defb 003h,003h,076h,077h,002h,002h,076h,077h,003h,001h,076h,077h,008h,002h,076h,077h; tile 94h
	defb 081h,081h,076h,077h,001h,003h,076h,077h,002h,001h,076h,077h,002h,003h,076h,077h; tile 95h
	defb 076h,077h,081h,081h,076h,077h,08eh,001h,076h,077h,028h,002h,076h,077h,028h,003h; tile 96h
	defb 076h,077h,028h,003h,076h,077h,028h,003h,076h,077h,028h,002h,08ch,026h,027h,001h; tile 97h
	defb 076h,077h,028h,002h,076h,077h,028h,003h,076h,077h,028h,002h,076h,077h,028h,001h; tile 98h
	defb 006h,003h,076h,077h,005h,002h,076h,077h,006h,003h,076h,077h,005h,001h,08ch,026h; tile 99h
; B334h. Tile set base. 105 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 68h.
tileset_tower_rear_1:
	defb 0d6h,0d5h,0cbh,0cbh,0d6h,0d5h,0cbh,0cbh,0d6h,0dah,0cch,0cbh,0d6h,0d5h,0cbh,0cbh; tile 00h
	defb 0cah,0cbh,0cbh,0cch,0cbh,0cbh,0cah,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh; tile 01h
	defb 0cbh,0cah,0d4h,0d1h,0cbh,0cbh,0d4h,0ceh,0cbh,0cbh,0d4h,0d1h,0cbh,0cbh,0d4h,0d1h; tile 02h
	defb 0c2h,09ah,08bh,0a6h,0c2h,09bh,08ch,0afh,0c2h,09ah,08ch,0a7h,0c2h,09bh,08bh,0f9h; tile 03h
	defb 0d6h,0d5h,0cah,0cbh,0d6h,0dah,0cbh,0cbh,0d6h,0d5h,0cdh,0cdh,0f1h,0f3h,05dh,05dh; tile 04h
	defb 0cbh,0cch,0cbh,0cah,0cbh,0cbh,0cbh,0cbh,0cdh,0cdh,0cdh,0cdh,05dh,05dh,05dh,05dh; tile 05h
	defb 0cbh,0cbh,0d4h,0d1h,0cbh,0cah,0d4h,0d1h,0cdh,0cdh,0d4h,0ceh,05dh,05dh,0b6h,0cfh; tile 06h
	defb 0aah,083h,08ch,0e1h,0aah,082h,08bh,0e2h,0aah,083h,08ch,0e1h,0aah,082h,08bh,0e2h; tile 07h
	defb 0ach,0a5h,0ebh,0ech,0a8h,0a8h,0eeh,0b8h,0dbh,0adh,0efh,0bah,0f7h,0fbh,0f0h,0bdh; tile 08h
	defb 0ech,0edh,0a5h,0a5h,0b8h,0b9h,0a8h,0a8h,0bbh,0bch,0a5h,0adh,0bdh,0beh,0f7h,0fbh; tile 09h
	defb 0dbh,0adh,0a5h,0b7h,0a8h,0b1h,0a8h,0a8h,0a5h,0a5h,0dbh,0adh,0f8h,0fah,0f7h,0fbh; tile 0Ah
	defb 0b2h,082h,08ch,0e1h,0b3h,083h,08bh,0e2h,0b0h,082h,08ch,0e1h,0aeh,083h,08bh,0e2h; tile 0Bh
	defb 0c2h,09ah,08bh,0c9h,0c2h,09bh,08ch,0c9h,0c2h,09ah,08bh,0c9h,0c2h,09bh,08ch,0c9h; tile 0Ch
	defb 0c2h,09bh,08eh,08ah,0c2h,08dh,087h,088h,0e6h,0e3h,0e3h,0e3h,0e0h,0c5h,0c5h,0c5h; tile 0Dh
	defb 085h,085h,086h,085h,087h,088h,087h,087h,0e3h,0e3h,0e3h,0e3h,0c5h,0c5h,0c5h,0c5h; tile 0Eh
	defb 085h,084h,08ch,0e1h,087h,088h,089h,0e2h,0e3h,0e3h,0e3h,0e7h,0c5h,0c5h,0c5h,0c5h; tile 0Fh
	defb 0c4h,0a4h,0c7h,0c8h,093h,092h,092h,092h,004h,005h,004h,005h,005h,004h,005h,005h; tile 10h
	defb 011h,015h,015h,012h,017h,001h,002h,018h,017h,001h,001h,018h,017h,002h,001h,018h; tile 11h
	defb 017h,002h,001h,018h,017h,001h,002h,018h,017h,001h,001h,018h,017h,001h,001h,018h; tile 12h
	defb 017h,001h,001h,018h,017h,002h,001h,018h,017h,001h,002h,018h,013h,016h,016h,014h; tile 13h
	defb 0c2h,09bh,08eh,08ah,0c2h,08dh,087h,088h,0e6h,0e8h,087h,088h,0e0h,0c5h,0a0h,097h; tile 14h
	defb 085h,084h,08ch,0e1h,087h,088h,089h,0e2h,088h,087h,0e9h,0e7h,097h,0a1h,0c5h,0c5h; tile 15h
	defb 085h,085h,086h,085h,087h,088h,087h,087h,087h,0e9h,0e3h,0e3h,0a1h,0c5h,0c5h,0c5h; tile 16h
	defb 085h,085h,086h,085h,087h,088h,087h,087h,0e3h,0e3h,0e8h,088h,0c5h,0c5h,0c5h,0a0h; tile 17h
	defb 0c8h,0c7h,0c8h,0c4h,092h,092h,092h,092h,003h,005h,004h,005h,004h,005h,003h,005h; tile 18h
	defb 004h,005h,005h,004h,005h,003h,005h,005h,005h,004h,005h,005h,003h,005h,005h,004h; tile 19h
	defb 006h,007h,006h,007h,005h,005h,004h,005h,003h,004h,005h,005h,005h,005h,003h,004h; tile 1Ah
	defb 0e3h,0e3h,0e3h,0e3h,098h,099h,098h,099h,088h,087h,088h,087h,088h,087h,088h,087h; tile 1Bh
	defb 0e3h,0e3h,0e3h,0e5h,098h,098h,00ch,0c3h,087h,095h,08ch,0e2h,095h,08bh,08ch,0e1h; tile 1Ch
	defb 006h,090h,005h,004h,007h,090h,005h,005h,006h,090h,005h,004h,007h,090h,003h,005h; tile 1Dh
	defb 0c4h,0a4h,096h,097h,093h,092h,09dh,09eh,003h,004h,005h,004h,004h,005h,005h,003h; tile 1Eh
	defb 09ch,0c8h,0c7h,0c8h,09fh,092h,092h,092h,003h,004h,005h,004h,004h,005h,005h,003h; tile 1Fh
	defb 097h,09ch,0c7h,0c4h,09eh,09fh,092h,092h,003h,004h,005h,004h,004h,005h,005h,003h; tile 20h
	defb 0c7h,0c8h,0c7h,096h,092h,092h,092h,09dh,005h,005h,003h,005h,004h,005h,005h,005h; tile 21h
	defb 040h,006h,005h,003h,040h,006h,004h,004h,040h,007h,005h,005h,040h,006h,003h,004h; tile 22h
	defb 0c7h,0c8h,0c7h,0c8h,092h,092h,092h,092h,003h,005h,004h,005h,004h,005h,005h,003h; tile 23h
	defb 039h,030h,034h,030h,030h,039h,030h,037h,039h,030h,037h,030h,033h,035h,058h,033h; tile 24h
	defb 030h,034h,030h,030h,039h,036h,037h,030h,037h,039h,030h,039h,035h,033h,038h,033h; tile 25h
	defb 030h,039h,034h,030h,030h,030h,037h,030h,037h,030h,030h,039h,038h,033h,035h,033h; tile 26h
	defb 006h,005h,004h,004h,007h,004h,003h,005h,006h,004h,005h,004h,007h,005h,004h,003h; tile 27h
	defb 085h,086h,085h,086h,088h,087h,087h,088h,050h,087h,088h,087h,0c2h,010h,08ch,059h; tile 28h
	defb 085h,085h,04bh,085h,087h,087h,0c2h,087h,053h,052h,0cbh,0cah,0d6h,0d5h,0cah,0cbh; tile 29h
	defb 085h,086h,085h,085h,088h,087h,087h,088h,0cbh,0cbh,057h,056h,0cch,0cah,0d2h,0d1h; tile 2Ah
	defb 085h,086h,081h,085h,087h,095h,08ch,08ch,095h,08bh,08bh,0e2h,055h,08ch,08ch,0e1h; tile 2Bh
	defb 0ach,0a5h,0adh,0a5h,0a8h,0a8h,0fbh,0a8h,0dbh,0adh,0a5h,0a5h,0f7h,0fbh,0f8h,0fah; tile 2Ch
	defb 085h,086h,085h,086h,088h,087h,087h,088h,050h,087h,088h,051h,0c2h,010h,08ch,0e1h; tile 2Dh
	defb 0dbh,0adh,0a5h,0b7h,0a8h,0b1h,0a8h,0a8h,0a5h,0a5h,0dbh,0adh,0f8h,0fah,0f7h,0fbh; tile 2Eh
	defb 0a5h,0a5h,0adh,0a5h,0a8h,0a8h,0fbh,0a8h,0dbh,0adh,0a5h,0a5h,0f7h,0fbh,0f8h,0fah; tile 2Fh
	defb 040h,030h,039h,034h,040h,039h,030h,030h,040h,030h,030h,037h,040h,038h,033h,035h; tile 30h
	defb 03fh,03eh,03eh,03eh,030h,037h,034h,039h,039h,030h,036h,030h,033h,035h,033h,033h; tile 31h
	defb 0a5h,0a5h,0ebh,0ech,0a8h,0a8h,0eeh,0b8h,0dbh,0adh,0efh,0bah,0f7h,0fbh,0f0h,0bdh; tile 32h
	defb 0ech,0edh,0a5h,0b7h,0b8h,0b9h,0a8h,0a8h,0bbh,0bch,0a5h,0adh,0bdh,0beh,0f7h,0fbh; tile 33h
	defb 040h,085h,086h,085h,040h,087h,088h,087h,040h,0e3h,0e3h,0e3h,040h,0c5h,0c5h,0c5h; tile 34h
	defb 006h,090h,005h,004h,092h,091h,005h,005h,005h,004h,005h,005h,003h,005h,005h,004h; tile 35h
	defb 03eh,03fh,03eh,03eh,039h,034h,037h,030h,030h,030h,039h,037h,035h,035h,038h,035h; tile 36h
	defb 085h,086h,085h,086h,088h,087h,087h,088h,048h,049h,049h,04ah,0cbh,0cah,0cbh,0cah; tile 37h
	defb 040h,0c4h,0a4h,0c8h,040h,006h,092h,092h,040h,007h,004h,005h,040h,006h,005h,004h; tile 38h
	defb 0e3h,0e3h,0e3h,0e3h,099h,098h,099h,098h,088h,087h,088h,087h,053h,052h,0cbh,0cah; tile 39h
	defb 0e3h,0e3h,0e3h,0e3h,099h,098h,099h,098h,088h,087h,088h,087h,0cbh,0cch,0cbh,0cbh; tile 3Ah
	defb 0e3h,0e3h,0e3h,0e3h,099h,098h,099h,098h,088h,087h,088h,087h,0cah,0cbh,057h,056h; tile 3Bh
	defb 0e4h,0e3h,0e3h,0e3h,0c2h,00dh,099h,098h,0c2h,09ah,094h,087h,0c2h,09bh,08bh,094h; tile 3Ch
	defb 0aah,085h,086h,085h,0aah,085h,087h,087h,0aah,083h,08ch,0e1h,0aah,083h,08bh,0e2h; tile 3Dh
	defb 0c2h,09bh,08ch,0e1h,0c2h,09ah,08bh,0e2h,0c2h,09bh,08ch,0e1h,0c2h,09ah,08bh,0e2h; tile 3Eh
	defb 034h,030h,039h,042h,036h,039h,030h,043h,037h,030h,037h,044h,033h,035h,038h,045h; tile 3Fh
	defb 031h,037h,039h,034h,032h,039h,037h,030h,046h,039h,030h,037h,047h,038h,035h,033h; tile 40h
	defb 085h,086h,085h,0c9h,088h,087h,087h,0c9h,050h,087h,088h,0c9h,0c2h,010h,08ch,0c9h; tile 41h
	defb 0ach,0a5h,0adh,0a5h,0a8h,0fch,0fbh,0a8h,0a5h,0fdh,0a5h,0a5h,0f7h,0fbh,0f8h,0fah; tile 42h
	defb 0c7h,0c8h,0c7h,0c8h,006h,009h,092h,092h,006h,090h,004h,005h,007h,090h,005h,003h; tile 43h
	defb 03eh,03fh,03eh,04dh,034h,039h,037h,04eh,036h,037h,039h,04eh,038h,033h,035h,04eh; tile 44h
	defb 04ch,03fh,03eh,03eh,04fh,039h,034h,039h,04fh,030h,037h,030h,04fh,038h,033h,035h; tile 45h
	defb 004h,005h,005h,004h,005h,005h,004h,005h,004h,004h,005h,004h,00ah,005h,004h,005h; tile 46h
	defb 006h,005h,005h,005h,005h,005h,004h,004h,004h,004h,005h,004h,005h,005h,004h,005h; tile 47h
	defb 00bh,006h,007h,006h,005h,005h,004h,005h,005h,004h,005h,005h,004h,005h,004h,005h; tile 48h
	defb 041h,006h,005h,004h,03ah,007h,005h,005h,03bh,006h,004h,005h,03ch,006h,005h,004h; tile 49h
	defb 040h,03fh,03eh,04dh,040h,039h,030h,03ah,040h,030h,039h,03bh,040h,038h,033h,03ch; tile 4Ah
	defb 040h,006h,007h,006h,040h,006h,005h,004h,040h,007h,004h,005h,040h,006h,005h,004h; tile 4Bh
	defb 004h,005h,004h,00bh,005h,004h,004h,005h,005h,005h,004h,005h,004h,005h,005h,004h; tile 4Ch
	defb 006h,007h,006h,0a6h,005h,004h,005h,0afh,005h,004h,005h,0a7h,004h,005h,004h,0f9h; tile 4Dh
	defb 0b2h,006h,006h,007h,0b3h,007h,005h,004h,0b0h,006h,004h,005h,0aeh,006h,005h,004h; tile 4Eh
	defb 005h,005h,005h,004h,005h,005h,003h,005h,00ah,004h,005h,004h,007h,008h,004h,005h; tile 4Fh
	defb 03eh,03fh,03eh,03eh,0cah,0cbh,0cbh,0cbh,0cbh,0cbh,0cch,0cah,0cdh,0cdh,0cdh,0cdh; tile 50h
	defb 03eh,03fh,03eh,03eh,039h,034h,037h,043h,037h,036h,030h,044h,033h,035h,038h,045h; tile 51h
	defb 03eh,03eh,03eh,03fh,032h,039h,034h,037h,046h,030h,037h,039h,047h,033h,038h,035h; tile 52h
	defb 006h,007h,005h,004h,005h,005h,004h,005h,004h,005h,005h,004h,005h,004h,005h,005h; tile 53h
	defb 040h,034h,037h,030h,040h,036h,030h,039h,040h,030h,039h,030h,040h,038h,035h,033h; tile 54h
	defb 055h,08ch,08ch,0e1h,0aah,08fh,08bh,0e2h,0aah,083h,08ch,0e1h,0aah,083h,08bh,0e2h; tile 55h
	defb 054h,0e3h,0e3h,0e5h,0aah,099h,098h,0c3h,0aah,083h,08ch,0e1h,0aah,082h,08ch,0e2h; tile 56h
	defb 0c2h,09ah,08bh,059h,0c2h,09bh,08ch,0c9h,0c2h,09ah,08bh,0c9h,0c2h,09bh,08ch,0c9h; tile 57h
	defb 086h,085h,086h,085h,088h,087h,088h,087h,055h,08ch,08ch,0e1h,0aah,08fh,08bh,0e1h; tile 58h
	defb 034h,037h,030h,040h,036h,039h,030h,040h,037h,030h,039h,040h,035h,033h,033h,040h; tile 59h
	defb 003h,005h,005h,040h,004h,003h,005h,040h,005h,004h,004h,040h,00ah,005h,004h,040h; tile 5Ah
	defb 006h,005h,003h,040h,005h,004h,005h,040h,005h,005h,004h,040h,005h,004h,005h,040h; tile 5Bh
	defb 004h,005h,004h,040h,005h,003h,005h,040h,003h,004h,005h,040h,004h,005h,005h,040h; tile 5Ch
	defb 0c2h,09bh,08ch,00eh,0c2h,09ah,08bh,00fh,0c2h,09bh,08ch,08ch,0c2h,09ah,08bh,08bh; tile 5Dh
	defb 003h,005h,004h,040h,005h,004h,005h,040h,005h,005h,003h,040h,03eh,03fh,03eh,041h; tile 5Eh
	defb 005h,004h,003h,004h,005h,003h,005h,005h,004h,004h,005h,004h,03eh,03fh,03eh,03eh; tile 5Fh
	defb 004h,003h,005h,004h,005h,004h,003h,004h,004h,005h,004h,005h,03fh,03eh,03eh,03fh; tile 60h
	defb 040h,03eh,03eh,03eh,040h,037h,034h,039h,040h,030h,036h,030h,040h,035h,033h,033h; tile 61h
	defb 040h,006h,005h,004h,040h,007h,005h,005h,040h,006h,004h,003h,03dh,03fh,03eh,03eh; tile 62h
	defb 005h,004h,005h,003h,004h,005h,005h,004h,005h,003h,004h,005h,03eh,03fh,03fh,04dh; tile 63h
	defb 003h,005h,004h,005h,005h,003h,005h,003h,004h,005h,004h,004h,04ch,03fh,03eh,03fh; tile 64h
	defb 006h,007h,006h,040h,003h,005h,004h,040h,004h,005h,005h,040h,005h,005h,003h,040h; tile 65h
	defb 006h,007h,005h,004h,005h,005h,004h,005h,004h,005h,005h,004h,03eh,03fh,03fh,03eh; tile 66h
	defb 006h,007h,006h,007h,005h,005h,004h,005h,003h,004h,005h,005h,03eh,03eh,03eh,03fh; tile 67h
	defb 004h,005h,004h,00bh,005h,004h,004h,005h,005h,005h,004h,005h,03fh,03eh,03eh,03eh; tile 68h
; B9C4h. Tile set base. 99 tiles of 16 bytes and 12 bytes after them up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map).
tileset_tower_rear_3:
	defb 055h,031h,031h,051h,048h,033h,033h,040h,049h,05fh,05bh,05ch,04ah,04bh,04bh,04ch; tile 00h
	defb 030h,031h,031h,051h,032h,033h,033h,040h,05fh,05bh,05dh,05ch,050h,04bh,04bh,04ch; tile 01h
	defb 030h,031h,031h,03bh,032h,033h,033h,03ch,05ch,05bh,05eh,03dh,050h,04bh,04bh,03eh; tile 02h
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,05ch,05ch,05dh,05ch,050h,04bh,04bh,04ch; tile 03h
	defb 041h,004h,004h,004h,041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 04h
	defb 0bah,0b0h,0b1h,0bch,0bbh,0b2h,0b2h,0bdh,0b8h,0beh,0bfh,0b4h,0b9h,0b7h,0b6h,0b5h; tile 05h
	defb 004h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,077h; tile 06h
	defb 045h,004h,001h,001h,043h,004h,001h,001h,044h,004h,001h,001h,04dh,004h,001h,001h; tile 07h
	defb 055h,031h,031h,051h,048h,07ch,07ch,040h,049h,033h,033h,040h,04ah,04bh,04bh,04ch; tile 08h
	defb 090h,081h,081h,092h,084h,085h,085h,087h,0c8h,09dh,09dh,0c9h,0a6h,0a7h,0a7h,0a8h; tile 09h
	defb 001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 0Ah
	defb 031h,051h,064h,062h,033h,040h,065h,060h,05dh,05eh,065h,060h,04bh,04ch,066h,061h; tile 0Bh
	defb 062h,067h,030h,031h,06ah,068h,032h,033h,063h,068h,05fh,05dh,061h,069h,052h,04bh; tile 0Ch
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 0Dh
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 0Eh
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,07eh,07dh; tile 0Fh
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,07dh,07fh,076h,076h; tile 10h
	defb 003h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,07eh,07dh; tile 11h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,07dh,07fh,076h,076h; tile 12h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 13h
	defb 001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,077h; tile 14h
	defb 004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 15h
	defb 041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 16h
	defb 003h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 17h
	defb 041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h,075h,076h,076h,076h; tile 18h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h; tile 19h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,070h,070h,070h,07bh; tile 1Ah
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,07ah,070h,070h,070h; tile 1Bh
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 1Ch
	defb 001h,001h,001h,034h,001h,001h,001h,034h,013h,001h,001h,034h,004h,001h,001h,034h; tile 1Dh
	defb 004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 1Eh
	defb 001h,001h,001h,001h,001h,001h,001h,001h,013h,001h,001h,001h,004h,001h,001h,001h; tile 1Fh
	defb 003h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 20h
	defb 004h,004h,004h,034h,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 21h
	defb 001h,001h,001h,003h,001h,001h,001h,001h,013h,001h,001h,001h,004h,001h,001h,001h; tile 22h
	defb 055h,031h,031h,031h,048h,07ch,07ch,033h,049h,05fh,05ch,05eh,04ah,04bh,04bh,04bh; tile 23h
	defb 031h,031h,031h,03bh,033h,07ch,07ch,03ch,05fh,05ch,05eh,03dh,04bh,04bh,04bh,03eh; tile 24h
	defb 004h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 25h
	defb 001h,001h,001h,034h,001h,001h,001h,034h,013h,001h,001h,034h,004h,001h,001h,034h; tile 26h
	defb 001h,001h,001h,02fh,001h,001h,001h,054h,013h,001h,001h,034h,004h,001h,001h,034h; tile 27h
	defb 004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 28h
	defb 0d4h,0e3h,0e4h,0d5h,0dah,0e0h,0e1h,0dbh,0cbh,0e5h,0e6h,0e2h,0cch,0cdh,0ceh,0a5h; tile 29h
	defb 02eh,001h,001h,001h,04eh,013h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 2Ah
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,05ch,05eh,05fh,05bh,050h,04bh,04bh,04ch; tile 2Bh
	defb 030h,031h,031h,03bh,032h,07ch,07ch,03ch,032h,033h,033h,03dh,050h,04bh,04bh,03eh; tile 2Ch
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,05ch,05ch,05dh,05eh,050h,04bh,04bh,04ch; tile 2Dh
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,05fh,05ch,05dh,05bh,050h,04bh,04bh,04ch; tile 2Eh
	defb 078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h; tile 2Fh
	defb 078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h,07ah,070h,070h,07bh; tile 30h
	defb 055h,031h,031h,03bh,048h,07ch,07ch,03ch,049h,033h,033h,03dh,04ah,04bh,04bh,03eh; tile 31h
	defb 041h,004h,004h,034h,041h,004h,001h,034h,041h,004h,001h,034h,041h,004h,001h,034h; tile 32h
	defb 055h,051h,064h,062h,048h,040h,065h,060h,049h,040h,065h,060h,04ah,04ch,066h,061h; tile 33h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,071h; tile 34h
	defb 004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,07eh,07dh; tile 35h
	defb 001h,001h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,07dh,07fh,076h,076h; tile 36h
	defb 004h,004h,004h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,076h; tile 37h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 38h
	defb 041h,004h,001h,003h,041h,004h,001h,001h,041h,004h,001h,001h,076h,076h,076h,076h; tile 39h
	defb 041h,004h,001h,034h,041h,004h,001h,034h,041h,004h,001h,034h,041h,004h,001h,034h; tile 3Ah
	defb 001h,001h,001h,035h,001h,001h,001h,036h,001h,001h,001h,037h,001h,001h,001h,052h; tile 3Bh
	defb 041h,004h,004h,004h,041h,004h,001h,001h,041h,004h,001h,001h,075h,076h,076h,076h; tile 3Ch
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,032h,033h,033h,040h,050h,04bh,04bh,04ch; tile 3Dh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,073h; tile 3Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,070h; tile 3Fh
	defb 041h,004h,001h,035h,041h,004h,001h,036h,041h,004h,001h,037h,041h,004h,001h,052h; tile 40h
	defb 001h,001h,001h,02fh,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 41h
	defb 031h,031h,031h,051h,033h,07ch,07ch,040h,033h,033h,033h,040h,04bh,04bh,04bh,04ch; tile 42h
	defb 031h,031h,031h,031h,033h,07ch,07ch,033h,033h,033h,033h,033h,04bh,04bh,04bh,04bh; tile 43h
	defb 004h,001h,001h,035h,001h,001h,001h,036h,001h,001h,001h,037h,001h,001h,001h,052h; tile 44h
	defb 001h,001h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,02fh; tile 45h
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,072h,080h,080h,080h; tile 46h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,074h,080h,080h,080h; tile 47h
	defb 075h,076h,076h,076h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 48h
	defb 076h,076h,076h,076h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 49h
	defb 031h,031h,031h,03bh,033h,07ch,07ch,03ch,033h,033h,033h,03dh,04bh,04bh,04bh,03eh; tile 4Ah
	defb 030h,051h,0eah,0ebh,032h,040h,0dch,0ddh,05eh,040h,0dch,0ddh,050h,04ch,0dfh,0deh; tile 4Bh
	defb 0ech,0edh,030h,051h,0dch,0ddh,0eeh,040h,0dch,0ddh,032h,05fh,0dfh,0deh,04bh,04ch; tile 4Ch
	defb 0f4h,0f5h,0f6h,0f3h,0fbh,0fbh,0fch,0fah,0feh,0feh,0ffh,0fdh,0f8h,0f8h,0f9h,0f7h; tile 4Dh
	defb 0f4h,0f5h,0f6h,034h,0fbh,0fbh,0fch,034h,0feh,0feh,0ffh,034h,0f8h,0f8h,0f9h,034h; tile 4Eh
	defb 041h,0f3h,0f6h,0f3h,041h,0fah,0fch,0fah,041h,0fdh,0ffh,0fdh,041h,0f7h,0f9h,0f7h; tile 4Fh
	defb 0f4h,0f5h,0f6h,001h,0fbh,0fbh,0fch,001h,0feh,0feh,0ffh,013h,0f8h,0f8h,0f9h,004h; tile 50h
	defb 004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 51h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,07eh,07dh; tile 52h
	defb 0f3h,0f5h,0f6h,0f3h,0fah,0fbh,0fch,0fah,0fdh,0feh,0ffh,0fdh,0f7h,0f8h,0f9h,0f7h; tile 53h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 54h
	defb 041h,004h,001h,001h,04eh,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 55h
	defb 001h,001h,001h,034h,001h,001h,001h,054h,013h,001h,001h,034h,004h,001h,001h,034h; tile 56h
	defb 030h,031h,031h,051h,032h,056h,057h,040h,05fh,05bh,05dh,05ch,050h,04bh,04bh,04ch; tile 57h
	defb 030h,031h,031h,051h,032h,056h,057h,040h,05ch,05ch,05dh,05eh,050h,04bh,04bh,04ch; tile 58h
	defb 004h,004h,004h,034h,001h,001h,001h,034h,001h,001h,001h,034h,075h,076h,076h,076h; tile 59h
	defb 062h,067h,030h,051h,06ah,068h,032h,040h,063h,068h,032h,040h,061h,069h,050h,04ch; tile 5Ah
	defb 0c0h,0f0h,0f7h,00ch,0f8h,00fh,00ch,000h,0f9h,0f8h,000h,060h,041h,086h,063h,040h; tile 5Bh
	defb 08fh,066h,021h,04fh,070h,023h,047h,072h,021h,047h,0b1h,013h,026h,0bbh,013h,020h; tile 5Ch
	defb 038h,090h,022h,081h,001h,07eh,080h,000h,07eh,080h,001h,07fh,080h,001h,07fh,080h; tile 5Dh
	defb 001h,07eh,080h,081h,0feh,0c0h,0c1h,040h,0c0h,0c5h,0c0h,001h,003h,0ffh,001h,003h; tile 5Eh
	defb 0ffh,003h,003h,0fdh,003h,003h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh; tile 5Fh
	defb 000h,000h,0ffh,038h,039h,040h,010h,011h,002h,010h,031h,026h,010h,031h,026h,090h; tile 60h
	defb 0b0h,027h,0d0h,0f7h,020h,0d3h,0f7h,023h,0d0h,0f7h,020h,07ah,05eh,0b0h,07eh,076h; tile 61h
	defb 0a0h,03ch,02ch,080h,000h,0c0h,000h,001h,0f1h,000h,007h,0c7h,000h,03fh,0bfh,000h; tile 62h
	defb 036h,0b6h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
