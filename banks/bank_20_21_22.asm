; Banks 20h to 22h at 6000h, 8000h, and A000h. page_triplet_20 maps them together. Bank 20h stays at 6000h for every pager; page_gfx20 then swaps 8000h and A000h for the pair gfx20_map selects (26h/27h, 28h/29h, 2Ah/2Bh, or 2Ch/2Dh).
; The tables here drive tile_slots_load and tile_records_load: slot_heads and record_heads give per pager_index a slot head or a record list, color-set tables, tile lists of 5-byte records, and the tiles those records expand to VRAM.
; The pagers with gfx20_map 0 (00h, 09h, 0Ah, 12h) read 8000h and A000h from banks 21h and 22h.

; 6000h. One word per pager_index (20): the slot head of that pager. tile_slots_load reads it with lookup_word.
slot_heads:
	defw slots_pager_00,slots_pager_01,slots_pager_02,slots_pager_03,slots_pager_04
	defw slots_pager_05,slots_pager_06,slots_pager_07,slots_pager_08,slots_pager_00
	defw slots_pager_0a,slots_pager_0b,slots_pager_0b,slots_pager_0b,slots_pager_0b
	defw slots_pager_0b,slots_pager_0b,slots_pager_07,slots_pager_12,slots_pager_13
; 6028h. Slot head for pager_index 00h, 09h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_00:
	defw color_sets_zanzibar_exterior
	defw tile_list_zanzibar_exterior_slot_0,tile_list_zanzibar_exterior_slot_1,tile_list_zanzibar_exterior_slot_2,tile_list_zanzibar_exterior_slot_3
	defw tile_list_zanzibar_exterior_slot_4,0,tile_list_truck,tile_list_zanzibar_exterior_slot_7
; 603Ah. Slot head for pager_index 01h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_01:
	defw color_sets_zanzibar_1f
	defw bank_26_27.tile_list_zanzibar_1f_slot_0,bank_26_27.tile_list_zanzibar_1f_slot_1,bank_26_27.tile_list_zanzibar_1f_slot_2,bank_26_27.tile_list_zanzibar_1f_slot_3
	defw bank_26_27.tile_list_zanzibar_1f_slot_4,bank_26_27.tile_list_zanzibar_1f_slot_5,bank_26_27.tile_list_zanzibar_1f_slot_6,0
; 604Ch. Slot head for pager_index 02h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_02:
	defw color_sets_zanzibar_2f
	defw bank_26_27.tile_list_zanzibar_2f_slot_0,bank_26_27.tile_list_zanzibar_2f_slot_1,bank_26_27.tile_list_zanzibar_2f_slot_2,bank_26_27.tile_list_zanzibar_2f_slot_3
	defw bank_26_27.tile_list_zanzibar_2f_slot_4,0,0,0
; 605Eh. Slot head for pager_index 03h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_03:
	defw color_sets_zanzibar_3f
	defw bank_28_29.tile_list_zanzibar_3f_slot_0,bank_28_29.tile_list_zanzibar_3f_slot_1,0,0
	defw 0,0,0,0
; 6070h. Slot head for pager_index 04h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_04:
	defw color_sets_zanzibar_3f
	defw bank_28_29.tile_list_zanzibar_3f_slot_0,bank_28_29.tile_list_zanzibar_4f_slot_1,bank_28_29.tile_list_zanzibar_4f_slot_2,bank_28_29.tile_list_zanzibar_4f_slot_3
	defw bank_28_29.tile_list_zanzibar_4f_slot_4,bank_28_29.tile_list_zanzibar_4f_slot_5,0,0
; 6082h. Slot head for pager_index 05h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_05:
	defw color_sets_zanzibar_b1
	defw 0,0,bank_2a_2b.tile_list_zanzibar_b1_slot_2,0
	defw 0,0,0,0
; 6094h. Slot head for pager_index 06h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_06:
	defw bank_2a_2b.color_sets_zanzibar_b2
	defw bank_2a_2b.tile_list_zanzibar_b2_slot_0,bank_2a_2b.tile_list_zanzibar_b2_slot_1,0,bank_2a_2b.tile_list_zanzibar_b2_slot_3
	defw bank_2a_2b.tile_list_zanzibar_b2_slot_0,bank_2a_2b.tile_list_zanzibar_b2_slot_5,0,0
; 60A6h. Slot head for pager_index 07h, 11h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_07:
	defw color_sets_zanzibar_rear
	defw bank_2a_2b.tile_list_zanzibar_rear_slot_0,bank_2a_2b.tile_list_zanzibar_rear_slot_1,bank_2a_2b.tile_list_zanzibar_rear_slot_2,bank_2a_2b.tile_list_zanzibar_rear_slot_3
	defw bank_2a_2b.tile_list_zanzibar_rear_slot_4,0,0,0
; 60B8h. Slot head for pager_index 08h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_08:
	defw bank_2c_2d.color_sets_zanzibar_b3
	defw bank_2c_2d.tile_list_zanzibar_b3_slot_0,bank_2c_2d.tile_list_zanzibar_b3_slot_1,0,0
	defw 0,0,0,0
; 60CAh. Slot head for pager_index 0Ah: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_0a:
	defw color_sets_tower_rear
	defw tile_list_tower_rear_slot_0,0,0,tile_list_tower_rear_slot_3
	defw 0,tile_list_tower_rear_slot_5,0,0
; 60DCh. Slot head for pager_index 0Bh, 0Ch, 0Dh, 0Eh, 0Fh, 10h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_0b:
	defw color_sets_tower_floor_1
	defw bank_28_29.tile_list_tower_floor_1_slot_0,bank_28_29.tile_list_tower_floor_1_slot_1,0,0
	defw 0,bank_28_29.tile_list_tower_floor_1_slot_5,0,0
; 60EEh. Slot head for pager_index 12h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_12:
	defw color_sets_prison_b3
	defw tile_list_prison_b3_slot_0,0,tile_list_prison_b3_slot_2,0
	defw 0,0,0,0
; 6100h. Slot head for pager_index 13h: the color-set table, then eight tile-list pointers for the slots 0 to 7 (0 for none). tile_slots_draw reads it; slots 0 and 1 draw at VRAM 00xxh, 2 and 3 at 20xxh, 4 and 5 at 40xxh, and 6 and 7 at 60xxh.
slots_pager_13:
	defw color_sets_prison_b3
	defw bank_2c_2d.tile_list_prison_b1_slot_0,0,0,0
	defw 0,0,bank_2c_2d.tile_list_prison_b1_slot_6,0
; 6112h. Color-set table, 30 words: the tiles of zones zanzibar_exterior,
; tower_exterior. A tile-list record's second byte indexes it. Each word points at the
; color nibbles draw_list copies to E800h.
color_sets_zanzibar_exterior:
	defw tile_colors_zanzibar_exterior_00,tile_colors_zanzibar_exterior_01,tile_colors_zanzibar_exterior_02,tile_colors_zanzibar_exterior_03
	defw tile_colors_zanzibar_exterior_04,tile_colors_zanzibar_exterior_05,tile_colors_zanzibar_exterior_06,tile_colors_zanzibar_exterior_02
	defw tile_colors_zanzibar_exterior_08,tile_colors_zanzibar_exterior_09,tile_colors_zanzibar_exterior_01,tile_colors_zanzibar_exterior_00
	defw tile_colors_zanzibar_exterior_0c,tile_colors_zanzibar_exterior_0d,tile_colors_zanzibar_exterior_0e,tile_colors_zanzibar_exterior_0f
	defw tile_colors_zanzibar_exterior_00,tile_colors_zanzibar_exterior_11,tile_colors_zanzibar_exterior_12,tile_colors_zanzibar_exterior_13
	defw tile_colors_zanzibar_exterior_14,tile_colors_zanzibar_exterior_15,tile_colors_zanzibar_exterior_16,tile_colors_zanzibar_exterior_17
	defw tile_colors_zanzibar_exterior_18,tile_colors_zanzibar_exterior_19,tile_colors_zanzibar_exterior_1a,tile_colors_zanzibar_exterior_1b
	defw tile_colors_zanzibar_exterior_1c,tile_colors_zanzibar_exterior_1d
; 614Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_00:
	defb 014h,058h
; 6150h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_01:
	defb 014h,080h
; 6152h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_02:
	defb 014h,056h,078h,080h
; 6156h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_03:
	defb 014h,050h
; 6158h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_04:
	defb 027h,080h
; 615Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_05:
	defb 012h,045h,067h,08fh
; 615Eh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_06:
	defb 012h,045h,067h,0cfh
; 6162h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_08:
	defb 012h,034h,056h,0cfh
; 6166h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_09:
	defb 012h,045h,078h,0cfh
; 616Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_0c:
	defb 012h,05fh
; 616Ch. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_0d:
	defb 012h,034h,078h,0cfh
; 6170h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_0e:
	defb 045h,08fh,061h,079h
; 6174h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_0f:
	defb 023h,045h,067h,08fh
; 6178h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_11:
	defb 014h,05fh,026h,078h
; 617Ch. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_12:
	defb 045h
; 617Dh. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_15:
	defb 06fh,017h,0c0h
; 6180h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_13:
	defb 015h,06fh,07ch,0deh
; 6184h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_14:
	defb 056h,07fh
; 6186h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_16:
	defb 01fh,048h
; 6188h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_17:
	defb 056h,04fh,017h,08ch
; 618Ch. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_18:
	defb 01fh,046h
; 618Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_19:
	defb 078h,0cfh
; 6190h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_1a:
	defb 057h,08fh,0a3h,0c0h
; 6194h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_1b:
	defb 056h,0cfh
; 6196h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_1c:
	defb 047h,08fh
; 6198h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_exterior_1d:
	defb 045h,068h
; 619Ah. Color-set table, 38 words: the tiles of zone zanzibar_1f. A tile-list record's
; second byte indexes it. Each word points at the color nibbles draw_list copies to
; E800h.
color_sets_zanzibar_1f:
	defw tile_colors_zanzibar_1f_00,tile_colors_zanzibar_1f_01,tile_colors_zanzibar_1f_02,tile_colors_zanzibar_1f_03
	defw tile_colors_zanzibar_1f_04,tile_colors_zanzibar_1f_05,tile_colors_zanzibar_1f_06,tile_colors_zanzibar_1f_07
	defw tile_colors_zanzibar_1f_08,tile_colors_zanzibar_1f_09,tile_colors_zanzibar_1f_0a,tile_colors_zanzibar_1f_0b
	defw tile_colors_zanzibar_1f_0c,tile_colors_zanzibar_1f_0d,tile_colors_zanzibar_1f_0e,tile_colors_zanzibar_1f_0f
	defw tile_colors_zanzibar_1f_10,tile_colors_zanzibar_1f_11,tile_colors_zanzibar_1f_12,tile_colors_zanzibar_1f_13
	defw tile_colors_zanzibar_1f_14,tile_colors_zanzibar_1f_15,tile_colors_zanzibar_1f_16,tile_colors_zanzibar_1f_17
	defw tile_colors_zanzibar_1f_18,tile_colors_zanzibar_1f_19,tile_colors_zanzibar_1f_1a,tile_colors_zanzibar_1f_1b
	defw tile_colors_zanzibar_1f_1c,tile_colors_zanzibar_1f_1d,tile_colors_zanzibar_1f_1e,tile_colors_zanzibar_1f_1f
	defw tile_colors_zanzibar_1f_20,tile_colors_zanzibar_1f_21,tile_colors_zanzibar_1f_22,tile_colors_zanzibar_1f_00
	defw tile_colors_zanzibar_1f_24,tile_colors_zanzibar_1f_25
; 61E6h. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_00:
	defb 014h,056h,07dh
; 61E9h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_15:
	defb 0efh
; 61EAh. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_01:
	defb 04fh,015h,026h
; 61EDh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_07:
	defb 078h,03fh,0bch,0deh
; 61F1h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_02:
	defb 03fh,012h,045h,07ch
; 61F5h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_04:
	defb 0cfh,018h,035h,06bh
; 61F9h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_05:
	defb 045h,067h,012h,03fh
; 61FDh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_06:
	defb 018h,04fh,035h,0bch
; 6201h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_08:
	defb 028h,07bh,01ch,045h
; 6205h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_21:
	defb 06fh
; 6206h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_09:
	defb 012h,045h,06bh,0c8h
; 620Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_0a:
	defb 045h,0afh
; 620Ch. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_0b:
	defb 015h,067h,04fh,0bch
; 6210h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_0c:
	defb 05dh,0efh,014h,076h
; 6214h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_0d:
	defb 045h,06fh,078h,0bch
; 6218h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_0e:
	defb 04fh,013h,056h,0abh
; 621Ch. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_0f:
	defb 045h,067h,0f1h,0bch
; 6220h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_10:
	defb 024h,05bh,0cdh,0efh
; 6224h. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_11:
	defb 045h,016h,078h
; 6227h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_03:
	defb 0cfh,013h,082h,074h
; 622Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_12:
	defb 0afh,09eh
; 622Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_13:
	defb 02fh,045h,067h,089h
; 6231h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_14:
	defb 09fh
; 6232h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_16:
	defb 07fh,08dh
; 6234h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_18:
	defb 07fh,056h,014h,08dh
; 6238h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_19:
	defb 015h,089h
; 623Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_1a:
	defb 04fh,015h,067h,08ah
; 623Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_1b:
	defb 014h,050h
; 6240h. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_1c:
	defb 012h,045h,067h
; 6243h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_17:
	defb 08fh
; 6244h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_1d:
	defb 012h,045h,067h,0cfh
; 6248h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_1e:
	defb 047h,08fh
; 624Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_1f:
	defb 01fh,045h,067h,0deh
; 624Eh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_20:
	defb 00fh,014h,056h,07dh
; 6252h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_22:
	defb 0dfh,012h,045h,069h
; 6256h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_24:
	defb 025h,06fh
; 6258h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_25:
	defb 014h,06fh
; 625Ah. Color-set table, 24 words: the tiles of zones zanzibar_2f, tower_floor_1,
; tower_floor_10, tower_floor_20, tower_floor_30, tower_roof, tower_stairs. A tile-list
; record's second byte indexes it. Each word points at the color nibbles draw_list
; copies to E800h.
color_sets_zanzibar_2f:
	defw tile_colors_zanzibar_2f_00,tile_colors_zanzibar_2f_01,tile_colors_zanzibar_2f_02,tile_colors_zanzibar_2f_03
	defw tile_colors_zanzibar_2f_04,tile_colors_zanzibar_2f_05,tile_colors_zanzibar_2f_06,tile_colors_zanzibar_2f_07
	defw tile_colors_zanzibar_2f_08,tile_colors_zanzibar_2f_09,tile_colors_zanzibar_2f_0a,tile_colors_zanzibar_2f_0b
	defw tile_colors_zanzibar_2f_0c,tile_colors_zanzibar_2f_0d,tile_colors_zanzibar_2f_0e,tile_colors_zanzibar_2f_0f
	defw tile_colors_zanzibar_2f_10,tile_colors_zanzibar_2f_11,tile_colors_zanzibar_2f_12,tile_colors_zanzibar_2f_13
	defw tile_colors_zanzibar_2f_14,tile_colors_zanzibar_2f_15,tile_colors_zanzibar_2f_16,tile_colors_zanzibar_2f_17
; 628Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_00:
	defb 014h,06fh,025h,08ch
; 628Eh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_01:
	defb 014h,05fh,023h,0c6h
; 6292h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_02:
	defb 015h,06fh,078h,0adh
; 6296h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_03:
	defb 013h,046h,078h,0cfh
; 629Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_04:
	defb 014h,0cfh,037h,08bh
; 629Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_05:
	defb 01fh,02ch
; 62A0h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_06:
	defb 01bh
; 62A1h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_17:
	defb 0cfh
; 62A2h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_07:
	defb 013h,04fh
; 62A4h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_08:
	defb 014h,056h
; 62A6h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_09:
	defb 015h,0cfh
; 62A8h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_0a:
	defb 02fh,078h
; 62AAh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_0b:
	defb 02fh,08bh,014h,07ch
; 62AEh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_0c:
	defb 024h,016h,078h,0cfh
; 62B2h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_0d:
	defb 03bh,0cfh,014h,056h
; 62B6h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_0e:
	defb 045h,06fh
; 62B8h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_0f:
	defb 045h,0cfh,016h,08bh
; 62BCh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_10:
	defb 045h,08fh,016h,07ch
; 62C0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_11:
	defb 045h,01fh,07ah,0cdh
; 62C4h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_12:
	defb 047h,056h,018h,0afh
; 62C8h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_13:
	defb 056h,0cfh
; 62CAh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_14:
	defb 056h
; 62CBh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_16:
	defb 08fh,07ah
; 62CDh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_2f_15:
	defb 078h
; 62CEh. 3 bytes that no traced table reaches.
unrefd_62ce:
	defb 03fh,0abh,0cdh
; 62D1h. Color-set table, 68 words: the tiles of zones zanzibar_3f, zanzibar_4f,
; tower_rear, tower_floor_1, tower_floor_10, tower_floor_20, tower_floor_30, tower_roof,
; tower_stairs, prison_b1. A tile-list record's second byte indexes it. Each word points
; at the color nibbles draw_list copies to E800h.
color_sets_zanzibar_3f:
	defw tile_colors_zanzibar_3f_00,tile_colors_zanzibar_3f_01,tile_colors_zanzibar_3f_02,tile_colors_zanzibar_3f_03
	defw tile_colors_zanzibar_3f_04,tile_colors_zanzibar_3f_05,tile_colors_zanzibar_3f_06,tile_colors_zanzibar_3f_07
	defw tile_colors_zanzibar_3f_08,tile_colors_zanzibar_3f_09,tile_colors_zanzibar_3f_0a,tile_colors_zanzibar_3f_0b
	defw tile_colors_zanzibar_3f_0c,tile_colors_zanzibar_3f_0d,tile_colors_zanzibar_3f_0e,tile_colors_zanzibar_3f_0f
	defw tile_colors_zanzibar_3f_10,tile_colors_zanzibar_3f_11,tile_colors_zanzibar_3f_12,tile_colors_zanzibar_3f_13
	defw tile_colors_zanzibar_3f_14,tile_colors_zanzibar_3f_15,tile_colors_zanzibar_3f_16,tile_colors_zanzibar_3f_17
	defw tile_colors_zanzibar_3f_18,tile_colors_zanzibar_3f_19,tile_colors_zanzibar_3f_1a,tile_colors_zanzibar_3f_1b
	defw tile_colors_zanzibar_3f_1c,tile_colors_zanzibar_3f_1d,tile_colors_zanzibar_3f_1e,tile_colors_zanzibar_3f_1f
	defw tile_colors_zanzibar_3f_20,tile_colors_zanzibar_3f_21,tile_colors_zanzibar_3f_22,tile_colors_zanzibar_3f_23
	defw tile_colors_zanzibar_3f_24,tile_colors_zanzibar_3f_25,tile_colors_zanzibar_3f_26,tile_colors_zanzibar_3f_27
	defw tile_colors_zanzibar_3f_28,tile_colors_zanzibar_3f_29,tile_colors_zanzibar_3f_2a,tile_colors_zanzibar_3f_2b
	defw tile_colors_zanzibar_3f_2c,tile_colors_zanzibar_3f_2d,tile_colors_zanzibar_3f_2e,tile_colors_zanzibar_3f_2f
	defw tile_colors_zanzibar_3f_30,tile_colors_zanzibar_3f_31,tile_colors_zanzibar_3f_32,tile_colors_zanzibar_3f_33
	defw tile_colors_zanzibar_3f_34,tile_colors_zanzibar_3f_35,tile_colors_zanzibar_3f_36,tile_colors_zanzibar_3f_37
	defw tile_colors_zanzibar_3f_38,tile_colors_zanzibar_3f_39,tile_colors_zanzibar_3f_3a,tile_colors_zanzibar_3f_3b
	defw tile_colors_zanzibar_3f_3c,tile_colors_zanzibar_3f_3d,tile_colors_zanzibar_3f_3e,tile_colors_zanzibar_3f_3f
	defw tile_colors_zanzibar_3f_40,tile_colors_zanzibar_3f_41,tile_colors_zanzibar_3f_42,tile_colors_zanzibar_3f_43
; 6359h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_00:
	defb 012h,04fh
; 635Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_01:
	defb 01fh,046h
; 635Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_02:
	defb 016h,045h,07fh,083h
; 6361h. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_03:
	defb 04fh,015h,067h
; 6364h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_14:
	defb 08ah
; 6365h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_04:
	defb 012h,08fh,04bh,0c5h
; 6369h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_05:
	defb 067h,045h,083h,0fah
; 636Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_06:
	defb 046h,05fh,0c3h,07bh
; 6371h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_07:
	defb 034h,057h,08bh,0cfh
; 6375h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_08:
	defb 012h,045h,067h,0ceh
; 6379h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_09:
	defb 014h,067h,0cfh,053h
; 637Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_0a:
	defb 015h,07fh,028h,0b6h
; 6381h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_0b:
	defb 078h,03fh
; 6383h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_0c:
	defb 056h,078h,024h,0ceh
; 6387h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_0d:
	defb 015h,067h,023h,04ch
; 638Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_0e:
	defb 015h,06fh,034h,07ch
; 638Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_0f:
	defb 012h,056h,074h,0c8h
; 6393h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_10:
	defb 014h,08fh,056h,0ceh
; 6397h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_11:
	defb 016h,07ah,04dh,0efh
; 639Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_12:
	defb 034h,078h,015h,06ch
; 639Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_13:
	defb 012h,056h,047h,0f0h
; 63A3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_16:
	defb 07ah,015h,062h,04fh
; 63A7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_17:
	defb 04fh,015h,026h,0deh
; 63ABh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_18:
	defb 056h,07fh
; 63ADh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_19:
	defb 067h,024h
; 63AFh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_1a:
	defb 046h,02fh
; 63B1h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_1b:
	defb 06fh,047h
; 63B3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_1c:
	defb 014h,067h,058h,0afh
; 63B7h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_1d:
	defb 01fh,046h
; 63B9h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_1e:
	defb 018h,047h,0bfh,056h
; 63BDh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_1f:
	defb 056h,078h
; 63BFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_20:
	defb 078h,03fh,015h,0bch
; 63C3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_21:
	defb 0cfh,08bh,014h,057h
; 63C7h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_22:
	defb 015h,078h
; 63C9h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_23:
	defb 0cfh,03bh
; 63CBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_24:
	defb 078h,09fh,046h,05bh
; 63CFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_25:
	defb 016h,045h,08fh,02ch
; 63D3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_26:
	defb 078h,0efh,0bch,0d0h
; 63D7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_27:
	defb 078h,01fh,024h,056h
; 63DBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_28:
	defb 015h,06fh,034h,08ah
; 63DFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_29:
	defb 027h,08bh,014h,09fh
; 63E3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_2a:
	defb 015h,0cfh,047h,08eh
; 63E7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_2b:
	defb 045h,07fh,013h,06ah
; 63EBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_2c:
	defb 046h,08fh,01bh,0ceh
; 63EFh. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_2d:
	defb 03bh,0cfh,067h
; 63F2h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_3f:
	defb 0deh,0fch
; 63F4h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_2e:
	defb 05dh,0efh
; 63F6h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_2f:
	defb 034h,056h,07dh,0efh
; 63FAh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_30:
	defb 024h,05bh,0cdh,0efh
; 63FEh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_31:
	defb 037h
; 63FFh. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_15:
	defb 089h,0ach,0efh
; 6402h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_32:
	defb 046h,05fh
; 6404h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_33:
	defb 012h,046h,03ch,0f0h
; 6408h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_34:
	defb 0cfh,013h,047h,0abh
; 640Ch. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_35:
	defb 0cfh,0b3h,012h,06ah
; 6410h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_36:
	defb 0cfh,0a3h,026h,0b7h
; 6414h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_37:
	defb 012h,036h,0abh,0cfh
; 6418h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_38:
	defb 045h,067h,0abh,0cfh
; 641Ch. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_39:
	defb 015h,067h
; 641Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_3a:
	defb 078h,0afh
; 6420h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_3b:
	defb 08fh,07ah
; 6422h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_3c:
	defb 014h,057h
; 6424h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_3d:
	defb 014h,0afh
; 6426h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_3e:
	defb 012h,05fh
; 6428h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_40:
	defb 02fh
; 6429h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_43:
	defb 014h,056h
; 642Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_41:
	defb 012h,045h,067h,08fh
; 642Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_3f_42:
	defb 015h,06fh,078h,0adh
; 6433h. Color-set table, 21 words: the tiles of zones zanzibar_2f, zanzibar_b1,
; zanzibar_rear, prison_b1. A tile-list record's second byte indexes it. Each word
; points at the color nibbles draw_list copies to E800h.
color_sets_zanzibar_b1:
	defw tile_colors_zanzibar_b1_00,tile_colors_zanzibar_b1_01,tile_colors_zanzibar_b1_02,tile_colors_zanzibar_b1_03
	defw tile_colors_zanzibar_b1_04,tile_colors_zanzibar_b1_05,tile_colors_zanzibar_b1_06,tile_colors_zanzibar_b1_07
	defw tile_colors_zanzibar_b1_08,tile_colors_zanzibar_b1_09,tile_colors_zanzibar_b1_0a,tile_colors_zanzibar_b1_0b
	defw tile_colors_zanzibar_b1_0c,tile_colors_zanzibar_b1_0d,tile_colors_zanzibar_b1_0e,tile_colors_zanzibar_b1_0f
	defw tile_colors_zanzibar_b1_10,tile_colors_zanzibar_b1_11,tile_colors_zanzibar_b1_12,tile_colors_zanzibar_b1_13
	defw tile_colors_zanzibar_b1_14
; 645Dh. 2 bytes that no traced table reaches.
unrefd_645d:
	defb 098h,064h
; 645Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_00:
	defb 013h,06fh,045h,022h
; 6463h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_01:
	defb 052h
; 6464h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_02:
	defb 04fh
; 6465h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_03:
	defb 042h,0afh
; 6467h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_04:
	defb 015h,06fh
; 6469h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_05:
	defb 01fh,068h
; 646Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_07:
	defb 014h,056h
; 646Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_08:
	defb 015h,04fh
; 646Fh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_09:
	defb 02fh
; 6470h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_0a:
	defb 03fh,078h,045h,061h
; 6474h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_0b:
	defb 03fh,078h,0abh,0cdh
; 6478h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_0c:
	defb 04fh,056h
; 647Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_0d:
	defb 015h,067h,04fh,0bch
; 647Eh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_0e:
	defb 05dh,0efh,014h,076h
; 6482h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_0f:
	defb 024h,05bh,0cdh,0efh
; 6486h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_10:
	defb 034h,057h,08bh,0cfh
; 648Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_11:
	defb 046h,05fh,0c3h,07bh
; 648Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_12:
	defb 046h,01fh
; 6490h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_13:
	defb 04fh,015h,067h,08ah
; 6494h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_14:
	defb 015h,07fh,028h,0b6h
; 6498h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_b1_06:
	defb 012h
; 6499h. 3 bytes that no traced table reaches.
unrefd_6499:
	defb 045h,067h,0cfh
; 649Ch. Color-set table, 31 words: the tiles of zones zanzibar_rear, tower_rear,
; prison_escape. A tile-list record's second byte indexes it. Each word points at the
; color nibbles draw_list copies to E800h.
color_sets_zanzibar_rear:
	defw tile_colors_zanzibar_rear_00,tile_colors_zanzibar_rear_01,tile_colors_zanzibar_rear_02,tile_colors_zanzibar_rear_03
	defw tile_colors_zanzibar_rear_04,tile_colors_zanzibar_rear_05,tile_colors_zanzibar_rear_06,tile_colors_zanzibar_rear_07
	defw tile_colors_zanzibar_rear_08,tile_colors_zanzibar_rear_09,tile_colors_zanzibar_rear_0a,tile_colors_zanzibar_rear_0b
	defw tile_colors_zanzibar_rear_0c,tile_colors_zanzibar_rear_0d,tile_colors_zanzibar_rear_0e,tile_colors_zanzibar_rear_0f
	defw tile_colors_zanzibar_rear_10,tile_colors_zanzibar_rear_11,tile_colors_zanzibar_rear_12,tile_colors_zanzibar_rear_13
	defw tile_colors_zanzibar_rear_14,tile_colors_zanzibar_rear_15,tile_colors_zanzibar_rear_16,tile_colors_zanzibar_rear_17
	defw tile_colors_zanzibar_rear_18,tile_colors_zanzibar_rear_19,tile_colors_zanzibar_rear_1a,tile_colors_zanzibar_rear_1b
	defw tile_colors_zanzibar_rear_1c,tile_colors_zanzibar_rear_1d,tile_colors_zanzibar_rear_1e
; 64DAh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_00:
	defb 01eh,03fh
; 64DCh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_01:
	defb 013h,04ch
; 64DEh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_02:
	defb 016h,0efh
; 64E0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_03:
	defb 012h,08fh,073h,0abh
; 64E4h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_04:
	defb 012h
; 64E5h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_19:
	defb 078h,02ch
; 64E7h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_05:
	defb 013h
; 64E8h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_17:
	defb 04fh,018h
; 64EAh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_06:
	defb 013h,08fh,045h,067h
; 64EEh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_07:
	defb 014h,056h,078h,0efh
; 64F2h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_08:
	defb 014h,05fh,067h,089h
; 64F6h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_09:
	defb 016h,07eh
; 64F8h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_0a:
	defb 017h
; 64F9h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_1b:
	defb 08fh,047h
; 64FBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_0b:
	defb 01fh,05eh,034h,06ch
; 64FFh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_0c:
	defb 024h,056h
; 6501h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_0d:
	defb 028h,07fh,015h,06eh
; 6505h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_0e:
	defb 02fh,08ch,073h,0bch
; 6509h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_0f:
	defb 024h,08fh,037h,0bch
; 650Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_10:
	defb 034h,0bch,015h,0efh
; 6511h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_11:
	defb 03bh,0cfh,014h,07eh
; 6515h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_12:
	defb 034h,07ch
; 6517h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_13:
	defb 034h,056h
; 6519h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_14:
	defb 034h,06fh,017h,08ah
; 651Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_15:
	defb 03fh,04ch,012h,07bh
; 6521h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_16:
	defb 04ch,01bh,023h,05fh
; 6525h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_18:
	defb 068h,025h
; 6527h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_1a:
	defb 078h,0afh,014h,056h
; 652Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_1c:
	defb 014h,050h
; 652Dh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_1d:
	defb 012h,045h,067h,08fh
; 6531h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_rear_1e:
	defb 012h,045h,067h,0cfh
; 6535h. Color-set table, 27 words: the tiles of zone tower_rear. A tile-list record's
; second byte indexes it. Each word points at the color nibbles draw_list copies to
; E800h.
color_sets_tower_rear:
	defw tile_colors_tower_rear_00,tile_colors_tower_rear_01,tile_colors_tower_rear_02,tile_colors_tower_rear_03
	defw tile_colors_tower_rear_04,tile_colors_tower_rear_05,tile_colors_tower_rear_06,tile_colors_tower_rear_07
	defw tile_colors_tower_rear_08,tile_colors_tower_rear_09,tile_colors_tower_rear_0a,tile_colors_tower_rear_0b
	defw tile_colors_tower_rear_0c,tile_colors_tower_rear_0d,tile_colors_tower_rear_0e,tile_colors_tower_rear_0f
	defw tile_colors_tower_rear_10,tile_colors_tower_rear_11,tile_colors_tower_rear_12,tile_colors_tower_rear_13
	defw tile_colors_tower_rear_14,tile_colors_tower_rear_15,tile_colors_tower_rear_10,tile_colors_tower_rear_17
	defw tile_colors_tower_rear_18,tile_colors_tower_rear_19,tile_colors_tower_rear_1a
; 656Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_00:
	defb 012h,048h,035h,06fh
; 656Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_01:
	defb 012h,078h,04ah,0f5h
; 6573h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_02:
	defb 012h,08fh
; 6575h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_03:
	defb 013h,046h,07bh,0cfh
; 6579h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_04:
	defb 014h,056h,08bh,0cfh
; 657Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_05:
	defb 014h,058h
; 657Fh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_06:
	defb 014h,05fh
; 6581h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_07:
	defb 012h,034h,0bch,0efh
; 6585h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_08:
	defb 02fh
; 6586h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_09:
	defb 023h,05bh,0f1h,04ch
; 658Ah. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_0a:
	defb 034h,0bch,012h,05fh
; 658Eh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_0b:
	defb 034h,0cfh,016h,07eh
; 6592h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_0c:
	defb 034h,07ch,028h,0abh
; 6596h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_0d:
	defb 03bh,0cfh
; 6598h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_0e:
	defb 047h,08fh
; 659Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_0f:
	defb 048h,056h
; 659Ch. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_10:
	defb 068h
; 659Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_11:
	defb 014h,080h
; 659Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_12:
	defb 014h,056h,078h,080h
; 65A3h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_13:
	defb 014h,050h
; 65A5h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_14:
	defb 012h,045h,067h,0cfh
; 65A9h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_15:
	defb 012h,05fh
; 65ABh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_17:
	defb 012h,045h,067h,08fh
; 65AFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_18:
	defb 012h,034h,056h,0afh
; 65B3h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_19:
	defb 014h,058h
; 65B5h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_rear_1a:
	defb 023h,045h
; 65B7h. Color-set table, 29 words: the tiles of zones tower_floor_1, tower_floor_10,
; tower_floor_20, tower_floor_30, tower_roof, tower_stairs. A tile-list record's second
; byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_tower_floor_1:
	defw tile_colors_tower_floor_1_00,tile_colors_tower_floor_1_01,tile_colors_tower_floor_1_02,tile_colors_tower_floor_1_03
	defw tile_colors_tower_floor_1_04,tile_colors_tower_floor_1_05,tile_colors_tower_floor_1_06,tile_colors_tower_floor_1_07
	defw tile_colors_tower_floor_1_08,tile_colors_tower_floor_1_09,tile_colors_tower_floor_1_0a,tile_colors_tower_floor_1_0b
	defw tile_colors_tower_floor_1_0c,tile_colors_tower_floor_1_0d,tile_colors_tower_floor_1_0e,tile_colors_tower_floor_1_0f
	defw tile_colors_tower_floor_1_03,tile_colors_tower_floor_1_11,tile_colors_tower_floor_1_12,tile_colors_tower_floor_1_13
	defw tile_colors_tower_floor_1_14,tile_colors_tower_floor_1_15,tile_colors_tower_floor_1_16,tile_colors_tower_floor_1_17
	defw tile_colors_tower_floor_1_18,tile_colors_tower_floor_1_19,tile_colors_tower_floor_1_1a,tile_colors_tower_floor_1_1b
	defw tile_colors_tower_floor_1_1c
; 65F1h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_00:
	defb 014h,067h
; 65F3h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_01:
	defb 015h,067h
; 65F5h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_02:
	defb 014h,056h,07ah,0bfh
; 65F9h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_04:
	defb 03ch,0bfh,027h,08ah
; 65FDh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_05:
	defb 045h,06fh,017h,0ach
; 6601h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_06:
	defb 045h,0bfh
; 6603h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_07:
	defb 04fh,015h,026h,07bh
; 6607h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_08:
	defb 014h,056h,03bh,0cfh
; 660Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_09:
	defb 04fh,015h,026h,078h
; 660Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_0a:
	defb 012h,045h,067h,0cfh
; 6613h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_0b:
	defb 047h
; 6614h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_19:
	defb 08fh,07ah
; 6616h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_0c:
	defb 014h,05fh
; 6618h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_0d:
	defb 012h,045h,067h,08fh
; 661Ch. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_0e:
	defb 015h,067h,04fh,0bch
; 6620h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_0f:
	defb 05dh,0efh
; 6622h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_03:
	defb 024h,05bh,0cdh,0efh
; 6626h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_11:
	defb 045h,06fh,078h,0bch
; 662Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_12:
	defb 078h,03fh
; 662Ch. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_13:
	defb 037h,08fh,0bch,045h
; 6630h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_14:
	defb 078h,0afh
; 6632h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_15:
	defb 045h,067h,012h,03fh
; 6636h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_16:
	defb 0cfh,013h,082h,074h
; 663Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_17:
	defb 014h,0afh
; 663Ch. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_18:
	defb 014h,0adh
; 663Eh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_1a:
	defb 014h,050h
; 6640h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_1b:
	defb 01fh,036h,07ah,0bch
; 6644h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_tower_floor_1_1c:
	defb 04fh,015h,067h,08ah
; 6648h. Color-set table, 48 words: the tiles of zones prison_b3, prison_b1. A tile-list
; record's second byte indexes it. Each word points at the color nibbles draw_list
; copies to E800h.
color_sets_prison_b3:
	defw tile_colors_prison_b3_00,tile_colors_prison_b3_01,tile_colors_prison_b3_02,tile_colors_prison_b3_03
	defw tile_colors_prison_b3_04,tile_colors_prison_b3_05,tile_colors_prison_b3_06,tile_colors_prison_b3_07
	defw tile_colors_prison_b3_08,tile_colors_prison_b3_09,tile_colors_prison_b3_0a,tile_colors_prison_b3_0b
	defw tile_colors_prison_b3_0c,tile_colors_prison_b3_0d,tile_colors_prison_b3_0e,tile_colors_prison_b3_0f
	defw tile_colors_prison_b3_10,tile_colors_prison_b3_11,tile_colors_prison_b3_12,tile_colors_prison_b3_13
	defw tile_colors_prison_b3_14,tile_colors_prison_b3_15,tile_colors_prison_b3_16,tile_colors_prison_b3_17
	defw tile_colors_prison_b3_18,tile_colors_prison_b3_19,tile_colors_prison_b3_1a,tile_colors_prison_b3_1b
	defw tile_colors_prison_b3_1c,tile_colors_prison_b3_1d,tile_colors_prison_b3_1e,tile_colors_prison_b3_1f
	defw tile_colors_prison_b3_20,tile_colors_prison_b3_21,tile_colors_prison_b3_22,tile_colors_prison_b3_23
	defw tile_colors_prison_b3_24,tile_colors_prison_b3_25,tile_colors_prison_b3_26,tile_colors_prison_b3_27
	defw tile_colors_prison_b3_09,tile_colors_prison_b3_29,tile_colors_prison_b3_2a,tile_colors_prison_b3_2b
	defw tile_colors_prison_b3_2c,tile_colors_prison_b3_2d,tile_colors_prison_b3_2e,tile_colors_prison_b3_2f
; 66A8h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_03:
	defb 013h
; 66A9h. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_00:
	defb 04fh,015h,026h
; 66ACh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_0d:
	defb 078h,03fh,0bch,0deh
; 66B0h. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_01:
	defb 027h,0bch,014h
; 66B3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_22:
	defb 056h,00fh,014h,07ch
; 66B7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_02:
	defb 013h,045h,02bh,0cfh
; 66BBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_04:
	defb 028h,07bh,01ch,04fh
; 66BFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_05:
	defb 01fh,045h,067h,08ah
; 66C3h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_17:
	defb 012h
; 66C4h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_06:
	defb 08fh,037h
; 66C6h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_09:
	defb 003h
; 66C7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_07:
	defb 0cfh,013h,045h,067h
; 66CBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_08:
	defb 007h,08fh,03bh,0ceh
; 66CFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_0a:
	defb 014h,056h,078h,09fh
; 66D3h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_0b:
	defb 045h,067h,012h,03fh
; 66D7h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_0c:
	defb 012h,045h,06bh,0c8h
; 66DBh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_0e:
	defb 015h,067h,04fh,0bch
; 66DFh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_0f:
	defb 05dh,0efh
; 66E1h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_10:
	defb 024h,05bh,0cdh,0efh
; 66E5h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_11:
	defb 045h,06fh,078h,0bch
; 66E9h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_12:
	defb 0cfh,013h,082h,074h
; 66EDh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_14:
	defb 016h
; 66EEh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_13:
	defb 045h,0cfh,067h,0abh
; 66F2h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_15:
	defb 01fh,046h
; 66F4h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_16:
	defb 012h,04fh
; 66F6h. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_20:
	defb 037h,08fh,0bch
; 66F9h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_18:
	defb 045h,061h
; 66FBh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_19:
	defb 015h
; 66FCh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_1a:
	defb 04fh
; 66FDh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_1c:
	defb 056h,07fh
; 66FFh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_1b:
	defb 03fh,078h,045h,061h
; 6703h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_1d:
	defb 014h,067h,058h,0afh
; 6707h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_1e:
	defb 014h,0afh
; 6709h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_1f:
	defb 078h,0afh
; 670Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_21:
	defb 014h,0adh
; 670Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_23:
	defb 010h,05fh
; 670Fh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_24:
	defb 014h,05fh
; 6711h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_25:
	defb 010h,056h,047h,08fh
; 6715h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_27:
	defb 010h,045h,067h,0afh
; 6719h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_29:
	defb 010h,03ah
; 671Bh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_2a:
	defb 015h,067h,008h,0afh
; 671Fh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_2b:
	defb 015h,06ch
; 6721h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_2c:
	defb 010h,03fh,045h,06ch
; 6725h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_2d:
	defb 004h,05fh
; 6727h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_2e:
	defb 013h,04fh,057h,08ch
; 672Bh. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_26:
	defb 010h
; 672Ch. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_prison_b3_2f:
	defb 04fh,015h,067h,08ah
; 6730h. Tile list: record 9 of tower_rear. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_record_9:
	defb 001h,020h,0dch			; 1 tiles, 1 bitplane, cell 6/28
	defw tiles_zanzibar_1f_3d0
	defb 001h,03bh,0ddh			; 1 tiles, 1 bitplane, cell 6/29
	defw tiles_zanzibar_1f_3d1
	defb 042h,020h,0deh			; 2 tiles, 2 bitplanes, cell 6/30
	defw tiles_zanzibar_1f_3d2
	defb 0ffh
; 6740h. Tile list: record 8 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_record_8:
	defb 001h,012h,0a0h			; 1 tiles, 1 bitplane, cell 5/0
	defw tiles_zanzibar_1f_3d0
	defb 001h,019h,0a1h			; 1 tiles, 1 bitplane, cell 5/1
	defw tiles_zanzibar_1f_3d1
	defb 042h,012h,0a2h			; 2 tiles, 2 bitplanes, cell 5/2
	defw tiles_zanzibar_1f_3d2
	defb 0ffh
; 6750h. Tile list: record 3 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_record_3:
	defb 001h,012h,0f0h			; 1 tiles, 1 bitplane, cell 7/16
	defw tiles_zanzibar_1f_3d0
	defb 001h,019h,0f1h			; 1 tiles, 1 bitplane, cell 7/17
	defw tiles_zanzibar_1f_3d1
	defb 042h,012h,0f2h			; 2 tiles, 2 bitplanes, cell 7/18
	defw tiles_zanzibar_1f_3d2
	defb 044h,019h,0f5h			; 4 tiles, 2 bitplanes, cell 7/21
	defw tiles_zanzibar_1f_3d5
	defb 0ffh
; 6765h. Tile list: record 4 of prison_b3; record 6 of prison_b1. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_prison_b3_record_4:
	defb 001h,00dh,0a0h			; 1 tiles, 1 bitplane, cell 5/0
	defw tiles_zanzibar_1f_3d0
	defb 001h,006h,0a1h			; 1 tiles, 1 bitplane, cell 5/1
	defw tiles_zanzibar_1f_3d1
	defb 042h,00dh,0a2h			; 2 tiles, 2 bitplanes, cell 5/2
	defw tiles_zanzibar_1f_3d2
	defb 0ffh
; 6775h. Color-set table, 8 words: the tiles of zones zanzibar_1f, zanzibar_2f,
; zanzibar_3f, zanzibar_4f, zanzibar_b1, zanzibar_b2. A tile-list record's second byte
; indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_zanzibar_1f_record_3:
	defw tile_colors_zanzibar_1f_record_3_00,tile_colors_zanzibar_1f_record_3_01,tile_colors_zanzibar_1f_record_3_02,tile_colors_zanzibar_1f_record_3_03
	defw tile_colors_zanzibar_1f_record_3_04,tile_colors_zanzibar_1f_record_3_05,tile_colors_zanzibar_1f_record_3_06,tile_colors_zanzibar_1f_record_3_07
; 6785h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_3_00:
	defb 045h
; 6786h. 3 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_3_06:
	defb 01fh,07ah,0cdh
; 6789h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_3_01:
	defb 056h
; 678Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_3_05:
	defb 08fh,07ah
; 678Ch. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_3_02:
	defb 047h,056h,018h,0afh
; 6790h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_3_03:
	defb 078h,03fh,0abh,0cdh
; 6794h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_3_04:
	defb 014h,056h
; 6796h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
tile_colors_zanzibar_1f_record_3_07:
	defb 045h,06fh,017h,08ah
; 679Ah. Tile list: record 3 of zanzibar_1f, zanzibar_4f; record 2 of zanzibar_2f;
; record 1 of zanzibar_3f, zanzibar_b2; record 5 of zanzibar_b1. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_1f_record_3:
	defb 048h,000h,081h			; 8 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_1f_381
	defb 004h,000h,090h			; 4 tiles, 1 bitplane, cell 4/16
	defw tiles_zanzibar_1f_390
	defb 001h,001h,094h			; 1 tiles, 1 bitplane, cell 4/20
	defw tiles_zanzibar_1f_394
	defb 006h,002h,095h			; 6 tiles, 1 bitplane, cell 4/21
	defw tiles_zanzibar_1f_395
	defb 048h,007h,0a0h			; 8 tiles, 2 bitplanes, cell 5/0
	defw tiles_zanzibar_1f_3a0
	defb 041h,003h,0a8h			; 1 tiles, 2 bitplanes, cell 5/8
	defw tiles_zanzibar_1f_3a8
	defb 054h,000h,0b0h			; 20 tiles, 2 bitplanes, cell 5/16
	defw tiles_zanzibar_1f_3b0
	defb 04ch,004h,0c4h			; 12 tiles, 2 bitplanes, cell 6/4
	defw tiles_zanzibar_1f_3c4
	defb 001h,003h,0d0h			; 1 tiles, 1 bitplane, cell 6/16
	defw tiles_zanzibar_1f_3d0
	defb 001h,005h,0d1h			; 1 tiles, 1 bitplane, cell 6/17
	defw tiles_zanzibar_1f_3d1
	defb 042h,003h,0d2h			; 2 tiles, 2 bitplanes, cell 6/18
	defw tiles_zanzibar_1f_3d2
	defb 044h,005h,0d5h			; 4 tiles, 2 bitplanes, cell 6/21
	defw tiles_zanzibar_1f_3d5
	defb 084h,000h,0d9h			; 4 tiles, 3 bitplanes, cell 6/25
	defw tiles_zanzibar_1f_3d9
	defb 089h,002h,0e0h			; 9 tiles, 3 bitplanes, cell 7/0
	defw tiles_zanzibar_1f_3e0
	defb 045h,003h,0efh			; 5 tiles, 2 bitplanes, cell 7/15
	defw tiles_zanzibar_1f_3ef
	defb 087h,003h,0f4h			; 7 tiles, 3 bitplanes, cell 7/20
	defw tiles_zanzibar_1f_3f4
	defb 083h,007h,0a9h			; 3 tiles, 3 bitplanes, cell 5/9
	defw tiles_zanzibar_1f_3a9
	defb 001h,005h,0eeh			; 1 tiles, 1 bitplane, cell 7/14
	defw tiles_zanzibar_1f_3ee
	defb 0ffh
; 67F5h. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_381:
	defb 022h,000h,066h,022h,0cch,044h,044h,000h			; tile 00h
	defb 022h,000h,066h,022h,0cch,044h,000h,000h
	defb 062h,080h,066h,0a2h,04ch,084h,044h,080h			; tile 01h
	defb 062h,080h,066h,0a2h,04ch,084h,040h,080h
	defb 000h,0ffh,0ffh,000h,0cch,044h,044h,000h			; tile 02h
	defb 022h,000h,066h,022h,0cch,044h,000h,000h
	defb 000h,0ddh,022h,0bbh,044h,077h,000h,0bbh			; tile 03h
	defb 000h,0ddh,022h,0bbh,044h,077h,000h,0ffh
	defb 080h,09dh,0a2h,0bbh,084h,0b7h,080h,0bbh			; tile 04h
	defb 080h,09dh,0a2h,0bbh,084h,0b7h,080h,0bfh
	defb 0ffh,0ffh,000h,000h,044h,077h,000h,0bbh			; tile 05h
	defb 000h,0ddh,022h,0bbh,044h,077h,000h,0ffh
	defb 000h,0ddh,022h,03bh,0c4h,077h,040h,01bh			; tile 06h
	defb 020h,00dh,066h,023h,0cch,047h,000h,001h
	defb 022h,080h,066h,0a2h,04ch,064h,004h,0b0h			; tile 07h
	defb 002h,0d8h,022h,0bah,044h,076h,000h,0ffh
; 6875h. 4 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_390:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh			; tile 01h
	defb 0fch,0fch,0fch,0fch,0f8h,0f8h,0f8h,0f8h			; tile 02h
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h			; tile 03h
; 6895h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_394:
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 00h
; 689Dh. 6 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_395:
	defb 000h,0eeh,060h,060h,06ch,060h,060h,0f0h			; tile 00h
	defb 000h,0ech,046h,046h,06ch,046h,046h,0ech			; tile 01h
	defb 000h,00ch,02ch,00ch,00ch,00ch,00ch,02eh			; tile 02h
	defb 000h,02ch,066h,006h,00ch,020h,060h,06eh			; tile 03h
	defb 000h,02ch,066h,006h,00ch,006h,066h,02ch			; tile 04h
	defb 000h,00ch,00ch,02ch,06ch,06ch,06eh,00ch			; tile 05h
; 68CDh. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_3a0:
	defb 000h,0ffh,080h,000h,080h,000h,09fh,01fh			; tile 00h
	defb 090h,010h,097h,017h,097h,017h,097h,017h
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,0ffh			; tile 01h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,0ffh,001h,000h,001h,000h,0f9h,0f8h			; tile 02h
	defb 009h,008h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h
	defb 097h,017h,097h,017h,097h,017h,090h,010h			; tile 03h
	defb 09fh,01fh,080h,000h,080h,000h,0ffh,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 04h
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,000h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,009h,008h			; tile 05h
	defb 0f9h,0f8h,001h,000h,001h,000h,0ffh,000h
	defb 097h,017h,097h,017h,097h,017h,097h,017h			; tile 06h
	defb 097h,017h,097h,017h,097h,017h,097h,017h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h			; tile 07h
	defb 0e9h,0e8h,0e9h,0e8h,0e9h,0e8h,0e9h,0e8h
; 694Dh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_3a8:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 00h
	defb 0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh
; 695Dh. 20 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_3b0:
	defb 060h,040h,060h,040h,060h,040h,060h,040h			; tile 00h
	defb 030h,060h,030h,060h,030h,060h,030h,060h
	defb 018h,070h,018h,070h,018h,070h,018h,070h			; tile 01h
	defb 00ch,078h,00ch,078h,00ch,078h,00ch,078h
	defb 006h,07ch,006h,07ch,006h,07ch,006h,07ch			; tile 02h
	defb 003h,07eh,003h,07eh,002h,07fh,003h,07fh
	defb 001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh			; tile 03h
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh
	defb 001h,03fh,001h,03fh,001h,03fh,001h,03fh			; tile 04h
	defb 001h,01fh,001h,01fh,001h,01fh,001h,01fh
	defb 001h,00fh,001h,00fh,001h,00fh,001h,00fh			; tile 05h
	defb 001h,007h,001h,007h,001h,007h,001h,007h
	defb 001h,001h,0fdh,003h,001h,003h,001h,003h			; tile 06h
	defb 001h,01bh,009h,013h,001h,003h,001h,003h
	defb 001h,003h,001h,003h,001h,003h,001h,003h			; tile 07h
	defb 001h,003h,001h,003h,001h,003h,001h,003h
	defb 040h,080h,040h,080h,040h,080h,040h,080h			; tile 08h
	defb 040h,080h,040h,080h,040h,080h,040h,080h
	defb 000h,000h,000h,000h,000h,018h,008h,010h			; tile 09h
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 040h,080h,040h,080h,040h,098h,048h,090h			; tile 0Ah
	defb 040h,080h,040h,080h,000h,0ffh,0ffh,0ffh
	defb 001h,003h,001h,003h,001h,01bh,009h,013h			; tile 0Bh
	defb 001h,001h,001h,001h,001h,0ffh,0ffh,0ffh
	defb 001h,003h,001h,003h,001h,01bh,009h,013h			; tile 0Ch
	defb 001h,003h,001h,003h,001h,0ffh,0ffh,0ffh
	defb 0c0h,000h,0c0h,000h,0c0h,018h,0c8h,010h			; tile 0Dh
	defb 080h,000h,080h,000h,000h,0ffh,0ffh,0ffh
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh			; tile 0Eh
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh			; tile 0Fh
	defb 081h,0bfh,081h,0bfh,081h,0bfh,081h,0bfh
	defb 041h,05fh,041h,05fh,041h,05fh,041h,05fh			; tile 10h
	defb 021h,06fh,021h,06fh,021h,06fh,021h,06fh
	defb 011h,077h,011h,077h,011h,077h,011h,073h			; tile 11h
	defb 009h,07bh,009h,07bh,009h,07bh,009h,07bh
	defb 005h,07dh,005h,07dh,005h,07dh,005h,07dh			; tile 12h
	defb 002h,07eh,002h,07eh,002h,07eh,002h,07eh
	defb 062h,040h,026h,022h,01ch,054h,00ch,068h			; tile 13h
	defb 006h,074h,002h,07ah,001h,07dh,001h,07fh
; 6A9Dh. 12 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_3c4:
	defb 0ffh,0ffh,000h,0ffh,07fh,080h,07fh,080h			; tile 00h
	defb 0a7h,040h,0a7h,048h,0bfh,040h,0bfh,040h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,000h			; tile 01h
	defb 0e7h,000h,0e7h,008h,0ffh,000h,0ffh,000h
	defb 0ffh,0ffh,001h,0ffh,0ffh,001h,0ffh,001h			; tile 02h
	defb 0e5h,001h,0e5h,009h,0fdh,001h,0fdh,001h
	defb 0f9h,003h,0f9h,003h,0f9h,003h,0f9h,003h			; tile 03h
	defb 0f1h,007h,0f1h,007h,0f1h,007h,0f1h,007h
	defb 0e1h,00fh,0e1h,00fh,0e1h,00fh,0e1h,00fh			; tile 04h
	defb 0c1h,01fh,0c1h,01fh,0c1h,01fh,0c1h,01fh
	defb 081h,03fh,081h,03fh,081h,03fh,081h,03fh			; tile 05h
	defb 001h,07fh,001h,07fh,001h,07fh,001h,07fh
	defb 07fh,07fh,000h,07fh,03fh,040h,03fh,040h			; tile 06h
	defb 027h,040h,027h,048h,03fh,040h,03fh,040h
	defb 002h,0ffh,002h,0ffh,002h,0ffh,002h,0ffh			; tile 07h
	defb 007h,0fdh,007h,0fdh,007h,0fdh,007h,0fdh
	defb 00dh,0fbh,00dh,0fbh,00dh,0fbh,00dh,0fbh			; tile 08h
	defb 019h,0f7h,019h,0f7h,019h,0f7h,019h,0f7h
	defb 031h,0efh,031h,0efh,031h,0efh,031h,0efh			; tile 09h
	defb 061h,0dfh,061h,0dfh,061h,0dfh,061h,0dfh
	defb 0c1h,0bfh,0c1h,0bfh,0c1h,0bfh,0c1h,0bfh			; tile 0Ah
	defb 081h,07fh,081h,07fh,081h,07fh,081h,07fh
	defb 0ddh,021h,09bh,043h,035h,087h,0a9h,04fh			; tile 0Bh
	defb 0d1h,01fh,0a1h,03fh,041h,07fh,081h,0ffh
; 6B5Dh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_3d0:
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh			; tile 00h
; 6B65h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_3d1:
	defb 001h,001h,001h,001h,001h,001h,001h,001h			; tile 00h
; 6B6Dh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_3d2:
	defb 0ffh,001h,0ffh,001h,0ffh,0ffh,001h,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,0ffh
	defb 0bfh,000h,0bfh,000h,0ffh,0bfh,040h,0bfh			; tile 01h
	defb 0ffh,0bfh,0bfh,000h,0ffh,0ffh,0ffh,0ffh
; 6B8Dh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_3d5:
	defb 001h,000h,07fh,07fh,052h,07fh,064h,07fh			; tile 00h
	defb 049h,07fh,052h,07fh,06fh,070h,048h,070h
	defb 000h,040h,0fch,0fch,04ch,0fch,096h,0fch			; tile 01h
	defb 026h,0fch,04eh,0fch,0f6h,01ch,006h,01ch
	defb 058h,077h,068h,070h,049h,07fh,052h,07fh			; tile 02h
	defb 064h,07fh,07fh,07fh,03fh,000h,001h,000h
	defb 00eh,0dch,016h,01ch,026h,0fch,04eh,0fch			; tile 03h
	defb 096h,0fch,0feh,0fch,0feh,000h,000h,040h
; 6BCDh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_3d9:
	defb 0f9h,0dbh,020h,0f9h,08bh,070h,0f9h,0fbh			; tile 00h
	defb 000h,001h,003h,000h,0f9h,0fbh,000h,0f9h
	defb 08bh,070h,0f9h,0dbh,020h,001h,0fbh,000h
	defb 07eh,0b6h,008h,07eh,0a2h,01ch,07eh,0beh			; tile 01h
	defb 000h,040h,080h,000h,07eh,0beh,000h,07eh
	defb 0a2h,01ch,07eh,0b6h,008h,040h,0beh,000h
	defb 0f9h,0dbh,0f8h,0f9h,08bh,0f8h,0f9h,0fbh			; tile 02h
	defb 0f8h,001h,003h,000h,0f9h,0fbh,0f8h,0f9h
	defb 08bh,0f8h,0f9h,0dbh,0f8h,001h,0fbh,000h
	defb 07eh,0b6h,03eh,07eh,0a2h,03eh,07eh,0beh			; tile 03h
	defb 03eh,040h,080h,000h,07eh,0beh,03eh,07eh
	defb 0a2h,03eh,07eh,0b6h,03eh,040h,0beh,000h
; 6C2Dh. 9 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_3e0:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0ffh
	defb 07fh,00eh,08eh,0ffh,00eh,000h,080h,000h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0ffh
	defb 0ffh,0eeh,0eeh,0ffh,0eeh,000h,000h,000h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,0ffh,000h,0feh,000h,001h,0feh
	defb 0feh,0e1h,0e0h,0feh,0e1h,000h,000h,001h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 03h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0fbh
	defb 07fh,00eh,08ah,0ffh,00eh,000h,080h,000h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 04h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0bfh
	defb 0ffh,0eeh,0aeh,0ffh,0eeh,000h,000h,000h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 05h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0fbh
	defb 0ffh,0eeh,0eah,0ffh,0eeh,000h,000h,000h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 06h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0bfh
	defb 0ffh,0eeh,0aeh,0ffh,0eeh,000h,000h,000h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 07h
	defb 000h,000h,0ffh,000h,0ffh,000h,000h,0fbh
	defb 0ffh,0eeh,0eah,0ffh,0eeh,000h,000h,000h
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h			; tile 08h
	defb 000h,000h,0ffh,000h,0feh,000h,001h,0beh
	defb 0feh,0e1h,0a0h,0feh,0e1h,000h,000h,001h
; 6D05h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_1f_3ef:
	defb 0ffh,0bfh,0ffh,0bfh,0ffh,0bfh,0ffh,0bfh			; tile 00h
	defb 0ffh,0bfh,0ffh,0bfh,0ffh,0bfh,0bfh,000h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0bfh,076h,0ffh,000h,0bfh,076h,0ffh,000h			; tile 02h
	defb 0bfh,076h,0ffh,000h,0bfh,076h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 03h
	defb 0ffh,000h,0ffh,000h,000h,0ffh,0ffh,0ffh
	defb 0bfh,001h,0ffh,07fh,0efh,004h,0efh,004h			; tile 04h
	defb 0efh,004h,0ffh,01ch,0ffh,000h,0ffh,000h
; 6D55h. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_3f4:
	defb 08fh,07fh,0e0h,08dh,078h,0e0h,0ach,078h			; tile 00h
	defb 0c0h,0edh,078h,080h,0edh,078h,000h,0edh
	defb 078h,000h,0cdh,078h,020h,08dh,078h,060h
	defb 08dh,078h,0e0h,08dh,078h,0e0h,0adh,078h			; tile 01h
	defb 0c0h,0edh,078h,080h,0edh,078h,000h,0edh
	defb 078h,000h,0cdh,078h,020h,08dh,078h,060h
	defb 08dh,078h,0e0h,08dh,078h,0e0h,0adh,078h			; tile 02h
	defb 0c0h,0edh,078h,080h,0edh,078h,000h,0edh
	defb 078h,000h,0e8h,07fh,000h,0ffh,0ffh,000h
	defb 0f9h,0f7h,00eh,0d9h,037h,00eh,01bh,037h			; tile 03h
	defb 00ch,0dfh,037h,008h,0dfh,037h,000h,01fh
	defb 017h,000h,07dh,017h,002h,0f9h,0f7h,006h
	defb 0d9h,037h,00eh,0d9h,037h,00eh,0dbh,037h			; tile 04h
	defb 00ch,0dfh,037h,008h,0dfh,037h,000h,0dfh
	defb 037h,000h,0ddh,037h,002h,0d9h,037h,006h
	defb 0d9h,037h,00eh,0d9h,037h,00eh,01bh,017h			; tile 05h
	defb 00ch,07fh,017h,008h,0ffh,0f7h,000h,0dfh
	defb 037h,000h,01fh,0f7h,000h,0ffh,0ffh,000h
	defb 081h,001h,000h,0bfh,001h,000h,083h,001h			; tile 06h
	defb 03ch,083h,03dh,000h,0bfh,001h,000h,0bfh
	defb 03dh,000h,0bfh,001h,000h,0bfh,03dh,000h
; 6DFDh. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_1f_3a9:
	defb 007h,0f7h,008h,010h,007h,00fh,013h,004h			; tile 00h
	defb 00fh,0d3h,0c4h,00fh,050h,047h,00fh,053h
	defb 047h,00ch,050h,047h,00fh,057h,047h,008h
	defb 0e0h,0efh,010h,008h,0e0h,0f0h,0c8h,020h			; tile 01h
	defb 0f0h,0cbh,023h,0f0h,00ah,0e2h,0f0h,0cah
	defb 0e2h,030h,00ah,0e2h,0f0h,0eah,0e2h,015h
	defb 001h,0fdh,000h,0fdh,001h,002h,001h,001h			; tile 02h
	defb 002h,001h,001h,002h,001h,001h,01ah,009h
	defb 001h,012h,001h,001h,002h,001h,001h,002h
; 6E45h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_1f_3ee:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h			; tile 00h
; 6E4Dh. One word per pager_index (20): the record list of that pager. tile_records_load reads it with lookup_word.
record_heads:
	defw records_pager_00,records_pager_01,records_pager_02,records_pager_03,records_pager_04
	defw records_pager_05,records_pager_03,records_pager_07,records_pager_08,records_pager_08
	defw records_pager_0a,records_pager_0b,records_pager_0b,records_pager_0b,records_pager_0b
	defw records_pager_0b,records_pager_0b,records_pager_08,records_pager_12,records_pager_13
; 6E75h. Record list for pager_index 00h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_00:
	defb 0ffh
; 6E76h. Record list for pager_index 01h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_01:
	defb 000h
	defw color_sets_zanzibar_1f,tile_list_zanzibar_1f_record_1
	defb 001h
	defb 004h
	defw bank_2a_2b.color_sets_zanzibar_1f_record_2,bank_2a_2b.tile_list_zanzibar_1f_record_2
	defb 003h
; 6E82h. Record list for pager_index 03h, 06h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_03:
	defb 000h
	defw color_sets_zanzibar_1f_record_3,tile_list_zanzibar_1f_record_3
	defb 003h
; 6E88h. Record list for pager_index 08h, 09h, 11h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_08:
	defb 0ffh
; 6E89h. Record list for pager_index 02h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_02:
	defb 004h
	defw color_sets_zanzibar_b1,bank_2a_2b.tile_list_zanzibar_b1_slot_2
	defb 003h
	defb 000h
	defw color_sets_zanzibar_1f_record_3,tile_list_zanzibar_1f_record_3
	defb 003h
	defb 0ffh
; 6E96h. Record list for pager_index 04h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_04:
	defb 004h
	defw bank_2a_2b.color_sets_zanzibar_1f_record_2,bank_2a_2b.tile_list_zanzibar_1f_record_2
	defb 001h
	defb 003h
	defw color_sets_zanzibar_3f,bank_28_29.tile_list_zanzibar_4f_record_2
	defb 002h
	defb 000h
	defw color_sets_zanzibar_1f_record_3,tile_list_zanzibar_1f_record_3
	defb 003h
	defb 002h
	defw bank_26_27.color_sets_zanzibar_4f_record_4,bank_26_27.tile_list_zanzibar_4f_record_4
	defb 003h
	defb 0ffh
; 6EAFh. Record list for pager_index 05h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_05:
	defb 005h
	defw bank_2c_2d.color_sets_zanzibar_b3,bank_2c_2d.tile_list_zanzibar_b3_slot_0
	defb 000h
	defb 005h
	defw bank_2c_2d.color_sets_zanzibar_b3,bank_2c_2d.tile_list_zanzibar_b3_slot_1
	defb 000h
	defb 002h
	defw color_sets_zanzibar_b1,bank_26_27.tile_list_zanzibar_b1_record_3
	defb 001h
	defb 003h
	defw color_sets_zanzibar_b1,bank_28_29.tile_list_zanzibar_b1_record_4
	defb 001h
	defb 000h
	defw color_sets_zanzibar_1f_record_3,tile_list_zanzibar_1f_record_3
	defb 003h
	defb 0ffh
; 6ECEh. Record list for pager_index 07h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_07:
	defb 000h
	defw color_sets_zanzibar_rear,tile_list_zanzibar_rear_record_1
	defb 002h
	defb 004h
	defw color_sets_zanzibar_b1,bank_2a_2b.tile_list_zanzibar_b1_slot_2
	defb 003h
	defb 002h
	defw color_sets_zanzibar_b1,bank_26_27.tile_list_zanzibar_b1_record_3
	defb 003h
	defb 003h
	defw color_sets_zanzibar_b1,bank_28_29.tile_list_zanzibar_b1_record_4
	defb 003h
	defb 0ffh
; 6EE7h. Record list for pager_index 0Ah: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_0a:
	defb 004h
	defw color_sets_zanzibar_rear,bank_2a_2b.tile_list_zanzibar_rear_slot_1
	defb 000h
	defb 000h
	defw color_sets_tower_rear,tile_list_tower_rear_record_2
	defb 001h
	defb 000h
	defw color_sets_tower_rear,tile_list_tower_rear_record_3
	defb 001h
	defb 004h
	defw color_sets_zanzibar_rear,bank_2a_2b.tile_list_zanzibar_rear_slot_0
	defb 002h
	defb 000h
	defw color_sets_tower_rear,tile_list_tower_rear_record_5
	defb 002h
	defb 003h
	defw color_sets_zanzibar_3f,bank_28_29.tile_list_zanzibar_3f_slot_0
	defb 003h
	defb 003h
	defw color_sets_zanzibar_3f,bank_28_29.tile_list_zanzibar_3f_slot_1
	defb 003h
	defb 002h
	defw color_sets_zanzibar_3f,tile_list_tower_rear_record_8
	defb 003h
	defb 000h
	defw color_sets_zanzibar_3f,tile_list_tower_rear_record_9
	defb 003h
	defb 002h
	defw color_sets_zanzibar_3f,bank_26_27.tile_list_tower_rear_record_10
	defb 003h
	defb 0ffh
; 6F24h. Record list for pager_index 0Bh, 0Ch, 0Dh, 0Eh, 0Fh, 10h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_0b:
	defb 003h
	defw color_sets_zanzibar_3f,bank_28_29.tile_list_zanzibar_3f_slot_0
	defb 001h
	defb 002h
	defw color_sets_zanzibar_2f,bank_26_27.tile_list_zanzibar_2f_slot_0
	defb 081h
	defb 000h
	defw color_sets_tower_floor_1,tile_list_tower_floor_1_record_3
	defb 001h
	defb 000h
	defw color_sets_tower_floor_1,tile_list_tower_floor_1_record_4
	defb 002h
	defb 002h
	defw color_sets_tower_floor_1,tile_list_tower_floor_1_record_5
	defb 002h
	defb 002h
	defw color_sets_tower_floor_1,tile_list_tower_floor_1_record_6
	defb 002h
	defb 004h
	defw color_sets_tower_floor_1,bank_2a_2b.tile_list_tower_floor_1_record_7
	defb 002h
	defb 000h
	defw color_sets_tower_floor_1,tile_list_tower_floor_1_record_8
	defb 002h
	defb 002h
	defw color_sets_zanzibar_2f,bank_26_27.tile_list_zanzibar_2f_slot_0
	defb 003h
	defb 0ffh
; 6F5Bh. Record list for pager_index 12h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_12:
	defb 002h
	defw color_sets_prison_b3,bank_26_27.tile_list_prison_b3_record_1
	defb 000h
	defb 004h
	defw color_sets_prison_b3,bank_2a_2b.tile_list_prison_b3_record_2
	defb 000h
	defb 003h
	defw color_sets_prison_b3,bank_28_29.tile_list_prison_b3_record_3
	defb 000h
	defb 000h
	defw color_sets_prison_b3,tile_list_prison_b3_record_4
	defb 000h
	defb 0ffh
; 6F74h. Record list for pager_index 13h: 6-byte records of the gfx20 pager (gfx20_pager index), the color-set table, the tile list, and the VRAM base byte for tile_record_place. FFh ends it. tile_record_load reads them.
records_pager_13:
	defb 002h
	defw color_sets_prison_b3,bank_26_27.tile_list_prison_b1_record_1
	defb 000h
	defb 000h
	defw color_sets_prison_b3,tile_list_prison_b1_record_2
	defb 000h
	defb 002h
	defw color_sets_prison_b3,bank_26_27.tile_list_prison_b1_record_3
	defb 000h
	defb 004h
	defw color_sets_prison_b3,bank_2a_2b.tile_list_prison_b3_record_2
	defb 000h
	defb 003h
	defw color_sets_prison_b3,bank_28_29.tile_list_prison_b3_record_3
	defb 000h
	defb 000h
	defw color_sets_prison_b3,tile_list_prison_b3_record_4
	defb 000h
	defb 004h
	defw color_sets_zanzibar_b1,bank_2a_2b.tile_list_zanzibar_b1_slot_2
	defb 001h
	defb 003h
	defw color_sets_zanzibar_3f,bank_28_29.tile_list_zanzibar_4f_slot_1
	defb 001h
	defb 005h
	defw bank_2c_2d.color_sets_zanzibar_b3,bank_2c_2d.tile_list_zanzibar_b3_slot_0
	defb 002h
	defb 005h
	defw bank_2c_2d.color_sets_zanzibar_b3,bank_2c_2d.tile_list_zanzibar_b3_slot_1
	defb 002h
	defb 003h
	defw color_sets_zanzibar_3f,bank_28_29.tile_list_zanzibar_4f_slot_5
	defb 003h
	defb 0ffh
; 6FB7h. Tile list: record 8 of tower_rear. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_record_8:
	defb 041h,00dh,0f3h			; 1 tiles, 2 bitplanes, cell 7/19
	defw bank_26_27.tiles_zanzibar_1f_0e0
	defb 083h,003h,0f4h			; 3 tiles, 3 bitplanes, cell 7/20
	defw bank_26_27.tiles_zanzibar_1f_0e1
	defb 043h,02eh,0f7h			; 3 tiles, 2 bitplanes, cell 7/23
	defw bank_26_27.tiles_zanzibar_1f_0e4
	defb 042h,00dh,0fah			; 2 tiles, 2 bitplanes, cell 7/26
	defw bank_26_27.tiles_zanzibar_1f_0e7
	defb 081h,003h,0fch			; 1 tiles, 3 bitplanes, cell 7/28
	defw bank_26_27.tiles_zanzibar_1f_0e9
	defb 083h,030h,0fdh			; 3 tiles, 3 bitplanes, cell 7/29
	defw bank_26_27.tiles_zanzibar_1f_0ea
	defb 0ffh
; 6FD6h. Tile list: record 5 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_record_5:
	defb 063h,008h,001h			; 35 tiles, 2 bitplanes, cell 0/1
	defw bank_26_27.tiles_zanzibar_1f_001
	defb 048h,009h,024h			; 8 tiles, 2 bitplanes, cell 1/4
	defw bank_26_27.tiles_zanzibar_1f_024
	defb 0ffh
; 6FE1h. Tile list: record 6 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_record_6:
	defb 04ch,009h,081h			; 12 tiles, 2 bitplanes, cell 4/1
	defw bank_26_27.tiles_zanzibar_1f_081
	defb 041h,001h,0e0h			; 1 tiles, 2 bitplanes, cell 7/0
	defw bank_26_27.tiles_zanzibar_1f_0e0
	defb 083h,01ch,0e1h			; 3 tiles, 3 bitplanes, cell 7/1
	defw bank_26_27.tiles_zanzibar_1f_0e1
	defb 043h,00fh,0e4h			; 3 tiles, 2 bitplanes, cell 7/4
	defw bank_26_27.tiles_zanzibar_1f_0e4
	defb 042h,001h,0e7h			; 2 tiles, 2 bitplanes, cell 7/7
	defw bank_26_27.tiles_zanzibar_1f_0e7
	defb 081h,01ch,0e9h			; 1 tiles, 3 bitplanes, cell 7/9
	defw bank_26_27.tiles_zanzibar_1f_0e9
	defb 083h,010h,0eah			; 3 tiles, 3 bitplanes, cell 7/10
	defw bank_26_27.tiles_zanzibar_1f_0ea
	defb 001h,009h,0f0h			; 1 tiles, 1 bitplane, cell 7/16
	defw bank_26_27.tiles_zanzibar_1f_0f0
	defb 049h,011h,0f1h			; 9 tiles, 2 bitplanes, cell 7/17
	defw bank_26_27.tiles_zanzibar_1f_0f1
	defb 082h,011h,0fah			; 2 tiles, 3 bitplanes, cell 7/26
	defw bank_26_27.tiles_zanzibar_1f_0fa
	defb 043h,012h,0fch			; 3 tiles, 2 bitplanes, cell 7/28
	defw bank_26_27.tiles_zanzibar_1f_0fc
	defb 04fh,009h,0b1h			; 15 tiles, 2 bitplanes, cell 5/17
	defw bank_26_27.tiles_zanzibar_1f_231
	defb 091h,015h,0c0h			; 17 tiles, 3 bitplanes, cell 6/0
	defw bank_26_27.tiles_zanzibar_1f_240
	defb 081h,016h,0d1h			; 1 tiles, 3 bitplanes, cell 6/17
	defw bank_26_27.tiles_zanzibar_1f_251
	defb 041h,009h,0d2h			; 1 tiles, 2 bitplanes, cell 6/18
	defw bank_26_27.tiles_zanzibar_1f_252
	defb 0ffh
; 702Dh. Tile list: slot 0 of zanzibar_exterior, tower_exterior. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_exterior_slot_0:
	defb 043h,000h,001h			; 3 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_exterior_001
	defb 043h,001h,004h			; 3 tiles, 2 bitplanes, cell 0/4
	defw tiles_zanzibar_exterior_004
	defb 045h,000h,007h			; 5 tiles, 2 bitplanes, cell 0/7
	defw tiles_zanzibar_exterior_007
	defb 099h,002h,00ch			; 25 tiles, 3 bitplanes, cell 0/12
	defw tiles_zanzibar_exterior_00c
	defb 045h,000h,025h			; 5 tiles, 2 bitplanes, cell 1/5
	defw tiles_zanzibar_exterior_025
	defb 05ah,001h,02bh			; 26 tiles, 2 bitplanes, cell 1/11
	defw tiles_zanzibar_exterior_02b
	defb 045h,003h,045h			; 5 tiles, 2 bitplanes, cell 2/5
	defw tiles_zanzibar_exterior_045
	defb 0b0h,002h,04ah			; 48 tiles, 3 bitplanes, cell 2/10
	defw tiles_zanzibar_exterior_04a
	defb 043h,004h,07ah			; 3 tiles, 2 bitplanes, cell 3/26
	defw tiles_zanzibar_exterior_07a
	defb 0ffh
; 705Bh. Tile list: slot 1 of zanzibar_exterior, tower_exterior. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_exterior_slot_1:
	defb 04ah,00ah,081h			; 10 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_exterior_081
	defb 044h,00bh,08bh			; 4 tiles, 2 bitplanes, cell 4/11
	defw tiles_zanzibar_exterior_08b
	defb 043h,00ch,090h			; 3 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_exterior_090
	defb 092h,005h,093h			; 18 tiles, 3 bitplanes, cell 4/19
	defw tiles_zanzibar_exterior_093
	defb 084h,005h,0a1h			; 4 tiles, 3 bitplanes, cell 5/1
	defw tiles_zanzibar_exterior_0a1
	defb 0b0h,006h,0a5h			; 48 tiles, 3 bitplanes, cell 5/5
	defw tiles_zanzibar_exterior_0a5
	defb 090h,006h,0dfh			; 16 tiles, 3 bitplanes, cell 6/31
	defw tiles_zanzibar_exterior_0df
	defb 08ch,00dh,0efh			; 12 tiles, 3 bitplanes, cell 7/15
	defw tiles_zanzibar_exterior_0ef
	defb 044h,01ch,0fch			; 4 tiles, 2 bitplanes, cell 7/28
	defw tiles_zanzibar_exterior_0fc
	defb 045h,003h,0bfh			; 5 tiles, 2 bitplanes, cell 5/31
	defw tiles_zanzibar_exterior_0bf
	defb 091h,005h,0c4h			; 17 tiles, 3 bitplanes, cell 6/4
	defw tiles_zanzibar_exterior_0c4
	defb 08bh,006h,0d4h			; 11 tiles, 3 bitplanes, cell 6/20
	defw tiles_zanzibar_exterior_0d4
	defb 0ffh
; 7098h. Tile list: slot 2 of zanzibar_exterior, tower_exterior. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_exterior_slot_2:
	defb 043h,000h,001h			; 3 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_exterior_001
	defb 043h,001h,004h			; 3 tiles, 2 bitplanes, cell 0/4
	defw tiles_zanzibar_exterior_004
	defb 045h,000h,007h			; 5 tiles, 2 bitplanes, cell 0/7
	defw tiles_zanzibar_exterior_007
	defb 087h,002h,009h			; 7 tiles, 3 bitplanes, cell 0/9
	defw tiles_zanzibar_exterior_109
	defb 046h,007h,010h			; 6 tiles, 2 bitplanes, cell 0/16
	defw tiles_zanzibar_exterior_110
	defb 0a4h,002h,016h			; 36 tiles, 3 bitplanes, cell 0/22
	defw tiles_zanzibar_exterior_116
	defb 067h,003h,03ah			; 39 tiles, 2 bitplanes, cell 1/26
	defw tiles_zanzibar_exterior_13a
	defb 085h,006h,061h			; 5 tiles, 3 bitplanes, cell 3/1
	defw tiles_zanzibar_exterior_161
	defb 082h,008h,066h			; 2 tiles, 3 bitplanes, cell 3/6
	defw tiles_zanzibar_exterior_166
	defb 097h,009h,068h			; 23 tiles, 3 bitplanes, cell 3/8
	defw tiles_zanzibar_exterior_168
	defb 0ffh
; 70CBh. Tile list: slot 3 of zanzibar_exterior, tower_exterior. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_exterior_slot_3:
	defb 04ah,00ah,081h			; 10 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_exterior_081
	defb 044h,00bh,08bh			; 4 tiles, 2 bitplanes, cell 4/11
	defw tiles_zanzibar_exterior_08b
	defb 043h,00ch,090h			; 3 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_exterior_090
	defb 08eh,005h,093h			; 14 tiles, 3 bitplanes, cell 4/19
	defw tiles_zanzibar_exterior_093
	defb 084h,005h,0a1h			; 4 tiles, 3 bitplanes, cell 5/1
	defw tiles_zanzibar_exterior_0a1
	defb 0b0h,006h,0a5h			; 48 tiles, 3 bitplanes, cell 5/5
	defw tiles_zanzibar_exterior_0a5
	defb 090h,006h,0dfh			; 16 tiles, 3 bitplanes, cell 6/31
	defw tiles_zanzibar_exterior_0df
	defb 08ch,00dh,0efh			; 12 tiles, 3 bitplanes, cell 7/15
	defw tiles_zanzibar_exterior_0ef
	defb 044h,01ch,0fch			; 4 tiles, 2 bitplanes, cell 7/28
	defw tiles_zanzibar_exterior_0fc
	defb 0ffh
; 70F9h. Tile list: slot 4 of zanzibar_exterior, tower_exterior. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_exterior_slot_4:
	defb 058h,00eh,001h			; 24 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_exterior_201
	defb 051h,01dh,019h			; 17 tiles, 2 bitplanes, cell 0/25
	defw tiles_zanzibar_exterior_219
	defb 098h,00eh,02ah			; 24 tiles, 3 bitplanes, cell 1/10
	defw tiles_zanzibar_exterior_22a
	defb 04bh,00eh,050h			; 11 tiles, 2 bitplanes, cell 2/16
	defw tiles_zanzibar_exterior_250
	defb 046h,012h,05bh			; 6 tiles, 2 bitplanes, cell 2/27
	defw tiles_zanzibar_exterior_25b
	defb 09bh,00eh,061h			; 27 tiles, 3 bitplanes, cell 3/1
	defw tiles_zanzibar_exterior_261
	defb 0ffh
; 7118h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_truck:
	defb 043h,013h,001h			; 3 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_exterior_301
	defb 043h,012h,004h			; 3 tiles, 2 bitplanes, cell 0/4
	defw tiles_zanzibar_exterior_304
	defb 046h,011h,007h			; 6 tiles, 2 bitplanes, cell 0/7
	defw tiles_zanzibar_exterior_307
	defb 042h,014h,00dh			; 2 tiles, 2 bitplanes, cell 0/13
	defw tiles_zanzibar_exterior_30d
	defb 083h,013h,00fh			; 3 tiles, 3 bitplanes, cell 0/15
	defw tiles_zanzibar_exterior_30f
	defb 005h,015h,020h			; 5 tiles, 1 bitplane, cell 1/0
	defw tiles_zanzibar_exterior_320
	defb 003h,01bh,025h			; 3 tiles, 1 bitplane, cell 1/5
	defw tiles_zanzibar_exterior_325
	defb 06bh,017h,028h			; 43 tiles, 2 bitplanes, cell 1/8
	defw tiles_zanzibar_exterior_328
	defb 085h,017h,053h			; 5 tiles, 3 bitplanes, cell 2/19
	defw tiles_zanzibar_exterior_353
	defb 0ffh
; 7146h. Tile list: slot 7 of zanzibar_exterior, tower_exterior. 5-byte records (flags
; and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws
; them.
tile_list_zanzibar_exterior_slot_7:
	defb 003h,016h,081h			; 3 tiles, 1 bitplane, cell 4/1
	defw tiles_zanzibar_exterior_381
	defb 002h,011h,084h			; 2 tiles, 1 bitplane, cell 4/4
	defw tiles_zanzibar_exterior_384
	defb 058h,010h,086h			; 24 tiles, 2 bitplanes, cell 4/6
	defw tiles_zanzibar_exterior_386
	defb 048h,012h,0a0h			; 8 tiles, 2 bitplanes, cell 5/0
	defw tiles_zanzibar_exterior_3a0
	defb 044h,018h,0a8h			; 4 tiles, 2 bitplanes, cell 5/8
	defw tiles_zanzibar_exterior_3a8
	defb 042h,019h,0b0h			; 2 tiles, 2 bitplanes, cell 5/16
	defw tiles_zanzibar_exterior_3b0
	defb 04dh,01ah,0b2h			; 13 tiles, 2 bitplanes, cell 5/18
	defw tiles_zanzibar_exterior_3b2
	defb 081h,01ah,0bfh			; 1 tiles, 3 bitplanes, cell 5/31
	defw tiles_zanzibar_exterior_3bf
	defb 0ffh
; 716Fh. Tile list: record 1 of zanzibar_1f. 5-byte records (flags and tile count,
; color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_1f_record_1:
	defb 045h,01bh,09fh			; 5 tiles, 2 bitplanes, cell 4/31
	defw tiles_zanzibar_exterior_0bf
	defb 091h,01ch,0a4h			; 17 tiles, 3 bitplanes, cell 5/4
	defw tiles_zanzibar_exterior_0c4
	defb 08bh,01dh,0b4h			; 11 tiles, 3 bitplanes, cell 5/20
	defw tiles_zanzibar_exterior_0d4
	defb 084h,01ch,081h			; 4 tiles, 3 bitplanes, cell 4/1
	defw tiles_zanzibar_exterior_0a1
	defb 044h,01eh,0c0h			; 4 tiles, 2 bitplanes, cell 6/0
	defw tiles_zanzibar_exterior_0fc
	defb 09ah,01dh,085h			; 26 tiles, 3 bitplanes, cell 4/5
	defw tiles_zanzibar_exterior_0a5
	defb 0ffh
; 718Eh. Tile list: record 1 of zanzibar_rear. 5-byte records (flags and tile count,
; color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_zanzibar_rear_record_1:
	defb 045h,008h,02fh			; 5 tiles, 2 bitplanes, cell 1/15
	defw tiles_zanzibar_exterior_0bf
	defb 091h,01dh,034h			; 17 tiles, 3 bitplanes, cell 1/20
	defw tiles_zanzibar_exterior_0c4
	defb 08bh,01eh,044h			; 11 tiles, 3 bitplanes, cell 2/4
	defw tiles_zanzibar_exterior_0d4
	defb 084h,01dh,071h			; 4 tiles, 3 bitplanes, cell 3/17
	defw tiles_zanzibar_exterior_0a1
	defb 09ah,01eh,015h			; 26 tiles, 3 bitplanes, cell 0/21
	defw tiles_zanzibar_exterior_0a5
	defb 090h,01eh,050h			; 16 tiles, 3 bitplanes, cell 2/16
	defw tiles_zanzibar_exterior_0df
	defb 0ffh
; 71ADh. Tile list: record 4 of tower_floor_1, tower_floor_10, tower_floor_20,
; tower_floor_30, tower_roof, tower_stairs. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_floor_1_record_4:
	defb 045h,00ch,04fh			; 5 tiles, 2 bitplanes, cell 2/15
	defw tiles_zanzibar_exterior_0bf
	defb 091h,00dh,054h			; 17 tiles, 3 bitplanes, cell 2/20
	defw tiles_zanzibar_exterior_0c4
	defb 08bh,00ah,064h			; 11 tiles, 3 bitplanes, cell 3/4
	defw tiles_zanzibar_exterior_0d4
	defb 084h,00dh,031h			; 4 tiles, 3 bitplanes, cell 1/17
	defw tiles_zanzibar_exterior_0a1
	defb 044h,00bh,070h			; 4 tiles, 2 bitplanes, cell 3/16
	defw tiles_zanzibar_exterior_0fc
	defb 09ah,00ah,035h			; 26 tiles, 3 bitplanes, cell 1/21
	defw tiles_zanzibar_exterior_0a5
	defb 0ffh
; 71CCh. Tile list: record 2 of tower_rear. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_record_2:
	defb 043h,005h,001h			; 3 tiles, 2 bitplanes, cell 0/1
	defw tiles_zanzibar_exterior_001
	defb 043h,011h,004h			; 3 tiles, 2 bitplanes, cell 0/4
	defw tiles_zanzibar_exterior_004
	defb 045h,005h,007h			; 5 tiles, 2 bitplanes, cell 0/7
	defw tiles_zanzibar_exterior_007
	defb 099h,012h,00ch			; 25 tiles, 3 bitplanes, cell 0/12
	defw tiles_zanzibar_exterior_00c
	defb 045h,005h,025h			; 5 tiles, 2 bitplanes, cell 1/5
	defw tiles_zanzibar_exterior_025
	defb 05ah,011h,02bh			; 26 tiles, 2 bitplanes, cell 1/11
	defw tiles_zanzibar_exterior_02b
	defb 045h,013h,045h			; 5 tiles, 2 bitplanes, cell 2/5
	defw tiles_zanzibar_exterior_045
	defb 0b0h,012h,04ah			; 48 tiles, 3 bitplanes, cell 2/10
	defw tiles_zanzibar_exterior_04a
	defb 044h,00eh,07ah			; 4 tiles, 2 bitplanes, cell 3/26
	defw tiles_zanzibar_exterior_0fc
	defb 0ffh
; 71FAh. Tile list: record 3 of tower_rear. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_record_3:
	defb 090h,014h,0dfh			; 16 tiles, 3 bitplanes, cell 6/31
	defw tiles_zanzibar_exterior_0df
	defb 0ffh
; 7200h. Tile list: record 5 of tower_rear. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_record_5:
	defb 04ah,011h,081h			; 10 tiles, 2 bitplanes, cell 4/1
	defw tiles_zanzibar_exterior_081
	defb 044h,005h,08bh			; 4 tiles, 2 bitplanes, cell 4/11
	defw tiles_zanzibar_exterior_08b
	defb 043h,015h,090h			; 3 tiles, 2 bitplanes, cell 4/16
	defw tiles_zanzibar_exterior_090
	defb 092h,017h,093h			; 18 tiles, 3 bitplanes, cell 4/19
	defw tiles_zanzibar_exterior_093
	defb 084h,017h,0a1h			; 4 tiles, 3 bitplanes, cell 5/1
	defw tiles_zanzibar_exterior_0a1
	defb 0b0h,014h,0a5h			; 48 tiles, 3 bitplanes, cell 5/5
	defw tiles_zanzibar_exterior_0a5
	defb 090h,014h,0dfh			; 16 tiles, 3 bitplanes, cell 6/31
	defw tiles_zanzibar_exterior_0df
	defb 045h,013h,0bfh			; 5 tiles, 2 bitplanes, cell 5/31
	defw tiles_zanzibar_exterior_0bf
	defb 091h,017h,0c4h			; 17 tiles, 3 bitplanes, cell 6/4
	defw tiles_zanzibar_exterior_0c4
	defb 08bh,014h,0d4h			; 11 tiles, 3 bitplanes, cell 6/20
	defw tiles_zanzibar_exterior_0d4
	defb 0ffh
; 7233h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_001:
	defb 0ffh,002h,0f7h,008h,0ffh,000h,0cfh,030h			; tile 00h
	defb 0ceh,041h,0ffh,000h,0efh,010h,0fdh,002h
	defb 0ffh,000h,0bdh,042h,0ffh,000h,0ffh,000h			; tile 01h
	defb 0dfh,020h,0feh,001h,0ffh,000h,0ffh,008h
	defb 0ffh,000h,0f7h,008h,0ffh,000h,0fbh,044h			; tile 02h
	defb 0ffh,000h,0ffh,000h,0dfh,022h,0ffh,000h
; 7263h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_004:
	defb 002h,000h,040h,008h,000h,000h,012h,020h			; tile 00h
	defb 040h,000h,000h,000h,010h,002h,080h,000h
	defb 000h,000h,040h,000h,000h,000h,00ah,000h			; tile 01h
	defb 040h,020h,004h,000h,000h,000h,008h,000h
	defb 000h,000h,022h,008h,000h,000h,044h,000h			; tile 02h
	defb 000h,000h,008h,000h,022h,000h,000h,000h
; 7293h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_007:
	defb 080h,000h,080h,048h,0e0h,000h,0fah,000h			; tile 00h
	defb 0f8h,040h,0fch,004h,0feh,000h,0ffh,008h
	defb 07fh,000h,077h,008h,01fh,000h,00fh,00ah			; tile 01h
	defb 047h,000h,007h,000h,001h,000h,008h,000h
	defb 0ffh,000h,0ffh,040h,0efh,010h,0ffh,00ah			; tile 02h
	defb 0ffh,040h,0ffh,064h,0ffh,020h,03fh,008h
	defb 0fah,004h,0fch,040h,0fch,000h,0fch,008h			; tile 03h
	defb 0dch,060h,0ffh,004h,0ffh,000h,0ffh,008h
	defb 03fh,040h,077h,048h,07fh,000h,07fh,00ah			; tile 04h
	defb 0ffh,040h,0efh,014h,07fh,000h,03fh,008h
; 72E3h. 25 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_00c:
	defb 0ffh,000h,000h,0ffh,000h,040h,0efh,010h			; tile 00h
	defb 000h,0f7h,000h,002h,0feh,000h,040h,0fbh
	defb 002h,002h,0fch,004h,004h,0fdh,004h,00ch
	defb 0ffh,000h,000h,0ffh,000h,040h,0ffh,000h			; tile 01h
	defb 000h,0ffh,000h,0cah,0bfh,080h,088h,047h
	defb 000h,005h,0fch,000h,000h,0ffh,000h,009h
	defb 0fch,000h,000h,0f6h,008h,040h,0ffh,001h			; tile 02h
	defb 001h,0fch,000h,008h,0d3h,020h,000h,0fbh
	defb 000h,000h,0b8h,040h,000h,0feh,002h,012h
	defb 0fdh,000h,000h,0ffh,000h,040h,0feh,000h			; tile 03h
	defb 000h,0f6h,008h,002h,0feh,000h,040h,0eah
	defb 014h,000h,0fdh,001h,001h,0fch,000h,008h
	defb 0fdh,001h,001h,0ffh,001h,041h,0feh,000h			; tile 04h
	defb 000h,0fdh,000h,008h,0dch,020h,000h,0beh
	defb 040h,000h,0ffh,000h,000h,0fah,004h,010h
	defb 09fh,0a0h,080h,07fh,000h,020h,0ffh,000h			; tile 05h
	defb 020h,07fh,000h,04ah,05fh,020h,000h,0bfh
	defb 000h,004h,09fh,020h,000h,03fh,000h,008h
	defb 03fh,040h,000h,0ffh,080h,080h,0ffh,000h			; tile 06h
	defb 000h,07fh,080h,00ah,05fh,080h,000h,0ffh
	defb 020h,0a4h,05fh,040h,040h,09fh,0a0h,088h
	defb 0ffh,000h,080h,0fdh,002h,040h,0ffh,000h			; tile 07h
	defb 080h,0ffh,000h,08ah,0dfh,020h,0c0h,0ffh
	defb 000h,004h,03fh,040h,000h,0ffh,080h,088h
	defb 0ffh,000h,0b0h,07bh,004h,022h,05fh,020h			; tile 08h
	defb 011h,06fh,050h,048h,09fh,080h,082h,0bfh
	defb 080h,0a0h,097h,0a0h,082h,0dbh,080h,092h
	defb 03fh,000h,000h,07fh,000h,000h,03fh,000h			; tile 09h
	defb 000h,06fh,040h,04ah,097h,080h,080h,0cbh
	defb 090h,080h,067h,000h,000h,003h,000h,000h
	defb 05ch,0eeh,044h,029h,045h,001h,031h,0bbh			; tile 0Ah
	defb 011h,054h,055h,044h,04ch,0eeh,044h,0ffh
	defb 0ffh,0ffh,0cfh,030h,000h,018h,000h,000h
	defb 000h,0ffh,000h,0ffh,000h,000h,07fh,0bbh			; tile 0Bh
	defb 011h,0bbh,011h,000h,05fh,0eeh,044h,08eh
	defb 044h,000h,017h,0bbh,011h,023h,011h,000h
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,0bbh			; tile 0Ch
	defb 011h,0bbh,011h,000h,0ffh,0eeh,044h,0eeh
	defb 044h,000h,0ffh,0bbh,011h,0bbh,011h,000h
	defb 044h,0eeh,044h,001h,045h,001h,031h,0bbh			; tile 0Dh
	defb 011h,054h,055h,044h,04ch,0eeh,044h,091h
	defb 055h,011h,031h,0bbh,011h,054h,055h,044h
	defb 05ch,0eeh,044h,029h,045h,001h,031h,0bbh			; tile 0Eh
	defb 011h,054h,055h,044h,08ch,0aeh,084h,0d1h
	defb 095h,091h,0dbh,09bh,09bh,0ffh,0bfh,0bfh
	defb 0ffh,0eeh,044h,0eeh,044h,000h,0ffh,0bbh			; tile 0Fh
	defb 011h,0bbh,011h,000h,0f7h,0eeh,044h,0bah
	defb 054h,010h,0b7h,0bbh,0a3h,0f7h,0f7h,0f7h
	defb 0ffh,0eeh,044h,0eeh,044h,000h,0ffh,0bbh			; tile 10h
	defb 011h,0bbh,011h,000h,0ffh,0eeh,044h,0eeh
	defb 044h,000h,0ffh,0bbh,011h,0bbh,011h,000h
	defb 044h,0eeh,044h,010h,054h,010h,013h,0bbh			; tile 11h
	defb 011h,043h,051h,040h,04fh,0eeh,044h,000h
	defb 000h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 0ffh,0eeh,044h,0eeh,044h,000h,0ffh,0bbh			; tile 12h
	defb 011h,0bbh,011h,000h,0ffh,0eeh,044h,000h
	defb 000h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 07fh,0ffh,07fh,0f8h,07ah,038h,0f7h,0bbh			; tile 13h
	defb 011h,0bbh,011h,000h,0ffh,0eeh,044h,0eeh
	defb 044h,000h,0ffh,0bbh,011h,0bbh,011h,000h
	defb 0dfh,09fh,09fh,0ddh,091h,091h,0bfh,0bdh			; tile 14h
	defb 0bdh,0b4h,0b5h,0b4h,0ach,086h,084h,091h
	defb 055h,011h,031h,0bbh,011h,054h,055h,044h
	defb 0a1h,040h,000h,083h,000h,000h,087h,000h			; tile 15h
	defb 000h,08fh,000h,00ah,0ffh,060h,060h,0ffh
	defb 000h,004h,0ffh,000h,000h,0ffh,000h,008h
	defb 000h,000h,000h,0c6h,040h,040h,013h,010h			; tile 16h
	defb 010h,0c1h,040h,040h,030h,010h,010h,0cch
	defb 044h,044h,030h,010h,010h,000h,000h,000h
	defb 000h,000h,000h,026h,000h,000h,013h,000h			; tile 17h
	defb 000h,081h,008h,000h,044h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,0f7h,008h,000h
	defb 012h,010h,010h,029h,009h,009h,014h,004h			; tile 18h
	defb 004h,082h,00ah,002h,045h,001h,001h,000h
	defb 000h,000h,000h,000h,000h,0f7h,008h,000h
; 753Bh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_025:
	defb 080h,000h,0c0h,048h,0e0h,000h,0fah,000h			; tile 00h
	defb 0ffh,040h,0efh,014h,0ffh,000h,0ffh,008h
	defb 000h,000h,040h,000h,000h,004h,00ah,000h			; tile 01h
	defb 040h,000h,0ffh,000h,0ffh,004h,0bfh,040h
	defb 007h,000h,04fh,000h,007h,000h,00fh,002h			; tile 02h
	defb 05fh,000h,0fbh,004h,0ffh,048h,0ffh,002h
	defb 007h,000h,047h,008h,007h,000h,00fh,000h			; tile 03h
	defb 047h,001h,007h,000h,007h,000h,003h,004h
	defb 080h,000h,0c6h,000h,0e3h,000h,0f1h,080h			; tile 04h
	defb 0f8h,010h,0bch,040h,09eh,008h,0ffh,000h
; 758Bh. 26 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_02b:
	defb 09dh,01dh,0dbh,09bh,037h,037h,067h,063h			; tile 00h
	defb 0edh,0e1h,0d3h,0c3h,0b9h,081h,01bh,003h
	defb 01ah,01ah,09eh,09eh,0feh,0feh,0fdh,0fdh			; tile 01h
	defb 0ffh,0ffh,0fbh,0f9h,0f5h,0f1h,0feh,0feh
	defb 0cbh,083h,0b2h,0d2h,03fh,00fh,097h,087h			; tile 02h
	defb 0adh,08dh,0cbh,0cbh,0efh,0efh,0fdh,0fdh
	defb 079h,079h,0feh,0fch,0e5h,0e4h,0dch,0dch			; tile 03h
	defb 0feh,0feh,0f6h,0f6h,0afh,0afh,07fh,07fh
	defb 00eh,0b2h,0c9h,001h,03bh,03bh,07dh,07dh			; tile 04h
	defb 0dfh,0dfh,09fh,09fh,058h,018h,0bch,03ch
	defb 0cbh,083h,0b2h,0d2h,03fh,00fh,097h,087h			; tile 05h
	defb 0aeh,08eh,0c9h,0c9h,0efh,0efh,0fdh,0fdh
	defb 0feh,0fch,0f5h,0f1h,0e3h,0e3h,0f7h,0f7h			; tile 06h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0afh,08fh,0deh,0ceh,0c7h,0c7h,0f7h,0e7h			; tile 07h
	defb 0e7h,0e7h,0f7h,0f7h,0ebh,0ebh,0f7h,0f7h
	defb 091h,091h,0fbh,0dbh,0afh,0afh,0d6h,0d6h			; tile 08h
	defb 05bh,05bh,079h,079h,07ch,07ch,07ah,07ah
	defb 07fh,07fh,07fh,03fh,01fh,01fh,0d7h,0d7h			; tile 09h
	defb 067h,067h,02bh,02bh,03dh,03dh,09eh,09eh
	defb 0bdh,0bdh,02eh,026h,0d7h,0d7h,07fh,07fh			; tile 0Ah
	defb 067h,067h,037h,037h,09bh,09bh,06bh,06bh
	defb 01dh,01dh,04fh,00fh,00fh,00fh,0d3h,0d3h			; tile 0Bh
	defb 063h,063h,029h,029h,03ch,03ch,09eh,09eh
	defb 017h,017h,0dbh,05bh,049h,049h,0a9h,0a9h			; tile 0Ch
	defb 01ch,01ch,0c6h,0c6h,027h,027h,093h,093h
	defb 011h,011h,09eh,09eh,0ceh,0ceh,0efh,0efh			; tile 0Dh
	defb 0b7h,0b7h,0b7h,0b7h,0dbh,0dbh,0efh,0efh
	defb 0feh,000h,0bdh,041h,0ebh,002h,0d4h,004h			; tile 0Eh
	defb 088h,008h,08ch,00ch,0f3h,073h,09dh,09dh
	defb 0f2h,000h,0a5h,041h,092h,012h,09ch,09ch			; tile 0Fh
	defb 029h,009h,08fh,08fh,073h,073h,09dh,09dh
	defb 0dch,0dch,0d8h,098h,0b8h,0b8h,031h,031h			; tile 10h
	defb 06ah,06ah,07ch,06ch,0f4h,0e4h,0cah,0c2h
	defb 0ffh,0ffh,0feh,0feh,0fdh,0fch,0f8h,0f8h			; tile 11h
	defb 0f4h,0f0h,0f3h,0f2h,0f2h,0e0h,0d5h,0c4h
	defb 0c5h,0c5h,0cbh,0cbh,09eh,09eh,0bdh,0bch			; tile 12h
	defb 07eh,07ch,07ch,078h,0eah,0eah,0e9h,0e9h
	defb 0f5h,0f1h,0f9h,0f9h,0fbh,0fbh,0dah,0dah			; tile 13h
	defb 0f1h,0f1h,0fbh,0fbh,0f6h,0e6h,0d5h,0c4h
	defb 0dfh,0deh,0dah,0d8h,0bbh,0b8h,099h,098h			; tile 14h
	defb 054h,050h,0bah,0bah,03bh,02bh,075h,075h
	defb 09eh,09eh,0b9h,0b9h,07bh,07bh,0bdh,03dh			; tile 15h
	defb 05fh,05fh,09fh,09fh,058h,018h,0bch,03ch
	defb 0f7h,0e7h,0f7h,0c7h,0cfh,0cfh,0dfh,0dfh			; tile 16h
	defb 0bfh,0bfh,0bfh,0bfh,07fh,07fh,0ffh,0ffh
	defb 0afh,08fh,0d2h,0c2h,0c7h,0c7h,0e7h,0e7h			; tile 17h
	defb 0e7h,0e7h,0f7h,0f7h,0ebh,0ebh,0f7h,0f7h
	defb 0dbh,0c3h,0e3h,0e3h,0f7h,0f7h,0bbh,0bbh			; tile 18h
	defb 0afh,0afh,04dh,00dh,057h,007h,0afh,08fh
	defb 0f2h,000h,0e5h,001h,092h,012h,09ch,09ch			; tile 19h
	defb 029h,009h,08fh,08fh,073h,073h,09dh,09dh
; 772Bh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_045:
	defb 0bdh,0bdh,02eh,026h,097h,017h,0cfh,00fh			; tile 00h
	defb 095h,025h,0f2h,002h,0c9h,001h,0f4h,000h
	defb 0dbh,001h,0b7h,00bh,0adh,011h,033h,023h			; tile 01h
	defb 07ch,018h,096h,004h,0a7h,027h,093h,093h
	defb 0c5h,0c5h,0cbh,0cbh,09eh,09eh,03dh,03ch			; tile 02h
	defb 07eh,07ch,07ch,078h,0eah,0eah,0e9h,0e9h
	defb 0d5h,0d5h,0dbh,0dbh,0ffh,0f7h,0bbh,0b2h			; tile 03h
	defb 0a4h,0a5h,0efh,0ech,0fah,0f8h,0fdh,0f9h
	defb 03eh,000h,0ebh,084h,0a6h,029h,03fh,020h			; tile 04h
	defb 067h,040h,0e3h,0c0h,082h,080h,0a4h,0a0h
; 777Bh. 48 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_04a:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,087h,047h,047h,040h,0b0h,0b0h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,0feh,0fch,0fch,0fdh,0f9h,0f9h,0fah
	defb 0f2h,0f2h,0fdh,0f5h,0f5h,0f7h,0e7h,0e7h
	defb 00bh,004h,000h,0c4h,0c3h,0c2h,022h,021h			; tile 02h
	defb 021h,07bh,042h,042h,053h,04dh,045h,0a8h
	defb 020h,020h,0d1h,011h,011h,02fh,00fh,00fh
	defb 09fh,060h,020h,0a6h,019h,008h,0d4h,000h			; tile 03h
	defb 000h,0a0h,040h,000h,078h,008h,008h,026h
	defb 006h,006h,08bh,00bh,00bh,065h,005h,005h
	defb 0fbh,004h,004h,0efh,010h,010h,042h,081h			; tile 04h
	defb 001h,0bbh,002h,002h,033h,00dh,005h,098h
	defb 000h,000h,0c1h,001h,001h,02bh,00bh,00bh
	defb 00fh,0b0h,0b0h,0c9h,006h,002h,032h,031h			; tile 05h
	defb 031h,074h,070h,070h,0d7h,0d0h,0d0h,09bh
	defb 098h,098h,058h,018h,018h,0bch,03ch,03ch
	defb 0f1h,000h,000h,0e3h,010h,010h,044h,080h			; tile 06h
	defb 000h,0bah,002h,002h,033h,00dh,005h,098h
	defb 000h,000h,081h,001h,001h,02bh,00bh,00bh
	defb 03fh,000h,000h,02fh,010h,010h,09fh,0e0h			; tile 07h
	defb 0a0h,0bfh,0c0h,0c0h,013h,004h,004h,019h
	defb 01ah,01ah,034h,031h,031h,02ah,028h,028h
	defb 0dch,0dch,0dch,0d8h,098h,098h,0b1h,0b0h			; tile 08h
	defb 0b0h,031h,030h,030h,06ah,069h,069h,0c9h
	defb 0ceh,0cah,0a3h,0ach,0a4h,0c7h,0d8h,0d8h
	defb 09fh,060h,020h,0a6h,019h,008h,0d2h,000h			; tile 09h
	defb 000h,0a0h,040h,000h,078h,008h,008h,026h
	defb 006h,006h,08bh,00bh,00bh,065h,005h,005h
	defb 0c8h,08bh,08bh,026h,005h,004h,075h,004h			; tile 0Ah
	defb 004h,094h,084h,084h,0aah,082h,082h,0c6h
	defb 0c6h,0c6h,0c9h,0c9h,0c9h,0bdh,0b9h,0b9h
	defb 0feh,0fch,0fch,0fch,0f8h,0f8h,0fch,0f8h			; tile 0Bh
	defb 0f8h,0fbh,0f3h,0f3h,0f3h,0fbh,0f3h,0fbh
	defb 0f3h,0f3h,0fdh,0f9h,0f9h,0ffh,0ffh,0ffh
	defb 0fah,0fch,0f8h,0fah,0fch,0f8h,0fah,0fch			; tile 0Ch
	defb 0f8h,0fah,0fch,0f8h,0fah,0fch,0f8h,0fah
	defb 0fch,0f8h,0fah,0fch,0f8h,0fah,0fch,0f8h
	defb 0fah,0fch,0f8h,0fah,0fch,0f8h,0fah,0fch			; tile 0Dh
	defb 0f8h,0fah,0fch,0f8h,0fah,0fch,0f8h,0fah
	defb 0fch,0f8h,022h,01ch,000h,00ah,0f4h,030h
	defb 0bfh,05fh,01fh,0bfh,05fh,01fh,0bfh,05fh			; tile 0Eh
	defb 01fh,0bfh,05fh,01fh,0bfh,05fh,01fh,0bfh
	defb 05fh,01fh,0bfh,05fh,01fh,0bfh,05fh,01fh
	defb 0bfh,05fh,01fh,0bfh,05fh,01fh,0bfh,05fh			; tile 0Fh
	defb 01fh,0bfh,05fh,01fh,0bfh,05fh,01fh,0b8h
	defb 058h,018h,0a0h,040h,000h,0a0h,040h,000h
	defb 0efh,0cfh,0cfh,0efh,0cfh,0cfh,09fh,0dfh			; tile 10h
	defb 09fh,03fh,0bfh,03fh,07fh,07fh,07fh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0e7h			; tile 11h
	defb 0e7h,0fbh,0e3h,0e3h,0fdh,0f9h,0f9h,0feh
	defb 0fch,0fch,0fah,0fch,0f0h,0fch,0feh,0f8h
	defb 0ffh,0ffh,0ffh,0fdh,0f9h,0f9h,0fbh,0f3h			; tile 12h
	defb 0f3h,0f3h,0fbh,0f3h,0fbh,0f3h,0f3h,0e7h
	defb 0f7h,0e7h,0c7h,0e7h,0c7h,0efh,0cfh,0cfh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 13h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0c1h,0c6h,0c0h,060h,014h,004h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 14h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,000h,007h,004h,045h,0bah,032h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 15h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h
	defb 0f8h,0f8h,020h,01fh,004h,00dh,0f2h,032h
	defb 09bh,082h,082h,063h,000h,000h,025h,018h			; tile 16h
	defb 000h,055h,028h,000h,01dh,060h,040h,0bbh
	defb 080h,080h,0c7h,0c0h,0c0h,077h,008h,008h
	defb 0efh,0cdh,0cdh,0dfh,0ddh,0ddh,0fdh,0f9h			; tile 17h
	defb 0f9h,0fah,0b2h,0b2h,06dh,06ch,06ch,0f2h
	defb 0f1h,0f0h,091h,086h,080h,097h,068h,008h
	defb 07fh,07fh,07fh,07fh,0ffh,07fh,0bfh,03fh			; tile 18h
	defb 03fh,0bfh,03fh,03fh,09fh,05fh,05fh,0dfh
	defb 01fh,01fh,043h,023h,003h,0f4h,008h,008h
	defb 09fh,09fh,09fh,08fh,00fh,00fh,037h,0b7h			; tile 19h
	defb 037h,0c9h,009h,009h,0a7h,047h,007h,0f9h
	defb 001h,001h,0a5h,05ah,040h,07dh,082h,002h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 1Ah
	defb 0efh,0ffh,0ffh,0efh,0efh,0ffh,0cfh,0dfh
	defb 0ffh,09fh,0dfh,0ffh,09fh,0dfh,07fh,01fh
	defb 0fch,0feh,0f8h,0fch,0feh,0f8h,0fch,0feh			; tile 1Bh
	defb 0f8h,0fch,0feh,0f8h,0fch,0feh,0f8h,0fdh
	defb 0fdh,0f9h,0f9h,0fdh,0f1h,0f1h,0f9h,0e1h
	defb 09eh,066h,020h,0a6h,01eh,008h,0d4h,006h			; tile 1Ch
	defb 000h,0a4h,046h,000h,07ch,00eh,008h,024h
	defb 006h,000h,08ch,00eh,008h,064h,006h,000h
	defb 0cch,086h,080h,0b4h,0d6h,0d0h,03ch,00eh			; tile 1Dh
	defb 008h,094h,086h,080h,0ach,08eh,088h,0cch
	defb 0ceh,0c8h,0ech,0eeh,0e8h,0fch,0feh,0f8h
	defb 08ch,08eh,088h,0d4h,0c6h,0c0h,0c4h,0c6h			; tile 1Eh
	defb 0c0h,0e4h,0e6h,0e0h,0e4h,0e6h,0e0h,0f4h
	defb 0f6h,0f0h,0ech,0eeh,0e8h,0f4h,0f6h,0f0h
	defb 0fch,0feh,0f8h,0fch,0feh,0f8h,0fch,0feh			; tile 1Fh
	defb 0f8h,0fch,0feh,0f8h,0fch,0feh,0f8h,0fch
	defb 0feh,0f8h,0fch,0feh,0f8h,0fch,0feh,0f8h
	defb 0ffh,060h,000h,0e6h,079h,008h,0d4h,060h			; tile 20h
	defb 000h,0c0h,060h,000h,0d8h,068h,008h,0c6h
	defb 066h,006h,0cbh,06bh,00bh,0c5h,065h,005h
	defb 0cbh,063h,003h,0d2h,072h,012h,0dfh,06fh			; tile 21h
	defb 00fh,0d7h,067h,007h,0cdh,06dh,00dh,0cbh
	defb 06bh,00bh,0cfh,06fh,00fh,0ddh,07dh,01dh
	defb 0cfh,06fh,00fh,0d2h,062h,002h,0c7h,067h			; tile 22h
	defb 007h,0c7h,067h,007h,0c7h,067h,007h,0d7h
	defb 077h,017h,0cbh,06bh,00bh,0d7h,077h,017h
	defb 0dfh,07fh,01fh,0dfh,07fh,01fh,0dfh,07fh			; tile 23h
	defb 01fh,0dfh,07fh,01fh,0dfh,07fh,01fh,0dfh
	defb 07fh,01fh,0dfh,07fh,01fh,0dfh,07fh,01fh
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh			; tile 24h
	defb 000h,080h,0ffh,000h,0b0h,0f0h,030h,080h
	defb 0ffh,000h,0bfh,0c0h,000h,0b0h,0f0h,030h
	defb 0ffh,000h,000h,000h,000h,000h,0ffh,0ffh			; tile 25h
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h
	defb 080h,0ffh,000h,0bfh,0c0h,000h,080h,0c0h			; tile 26h
	defb 000h,01bh,0c3h,003h,08ah,0d0h,000h,04bh
	defb 090h,000h,05ah,091h,000h,04ah,091h,000h
	defb 000h,0ffh,000h,0ffh,000h,000h,000h,000h			; tile 27h
	defb 000h,0fbh,0e3h,0e3h,02ah,010h,000h,0abh
	defb 010h,000h,0bah,011h,000h,0aah,011h,000h
	defb 04ah,091h,000h,04ah,091h,000h,04ah,091h			; tile 28h
	defb 000h,048h,093h,002h,048h,091h,000h,04bh
	defb 094h,000h,06eh,0b0h,020h,06bh,0b0h,020h
	defb 0aah,011h,000h,0aah,011h,000h,0aah,011h			; tile 29h
	defb 000h,0a8h,013h,002h,088h,011h,000h,08fh
	defb 010h,000h,00ch,012h,000h,08bh,090h,080h
	defb 048h,090h,000h,04ah,092h,002h,049h,091h			; tile 2Ah
	defb 001h,059h,082h,002h,000h,0ffh,000h,0ffh
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 088h,010h,000h,08ah,052h,002h,049h,011h			; tile 2Bh
	defb 001h,059h,082h,002h,000h,0ffh,000h,0ffh
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 0a0h,05fh,000h,05fh,0ffh,000h,028h,0ffh			; tile 2Ch
	defb 000h,040h,0ffh,000h,000h,0ffh,000h,042h
	defb 0bdh,000h,0bfh,040h,000h,0b8h,000h,000h
	defb 015h,0e8h,000h,052h,0fch,000h,002h,0fch			; tile 2Dh
	defb 000h,002h,0fch,000h,006h,0f8h,000h,099h
	defb 065h,001h,0fah,002h,002h,0adh,009h,009h
	defb 04fh,040h,040h,0bfh,0bfh,0bfh,068h,000h			; tile 2Eh
	defb 000h,0bfh,040h,000h,054h,020h,000h,07fh
	defb 040h,040h,01fh,01fh,01fh,080h,000h,000h
	defb 05bh,003h,003h,0feh,0feh,0feh,005h,001h			; tile 2Fh
	defb 001h,0fbh,002h,002h,085h,001h,001h,06bh
	defb 003h,003h,0feh,0feh,0feh,000h,000h,000h
; 7BFBh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_07a:
	defb 0ffh,000h,080h,07fh,01ch,0ddh,008h,0c9h			; tile 00h
	defb 036h,0f7h,014h,0f7h,000h,0ffh,000h,0ffh
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,000h,0ffh			; tile 01h
	defb 000h,0cah,000h,0ffh,055h,0ffh,000h,0ffh
	defb 0ffh,000h,000h,0ffh,0fch,0ffh,000h,0ffh			; tile 02h
	defb 000h,0bfh,000h,0ffh,0a0h,0ffh,000h,0ffh
; 7C2Bh. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_0bf:
	defb 000h,0ffh,018h,0f8h,000h,0ffh,018h,0f8h			; tile 00h
	defb 000h,0ffh,018h,0f8h,000h,0ffh,018h,0f8h
	defb 02eh,0c4h,02eh,0c4h,016h,0e4h,098h,060h			; tile 01h
	defb 0c8h,0a0h,076h,00ah,0eeh,042h,0f6h,04ah
	defb 0b5h,0e1h,03eh,00ch,0ffh,0ffh,0aah,0aah			; tile 02h
	defb 000h,000h,000h,000h,000h,000h,025h,000h
	defb 0bdh,097h,07ch,030h,0ffh,0ffh,0aah,0aah			; tile 03h
	defb 000h,000h,000h,000h,020h,000h,005h,000h
	defb 00ch,0f0h,06ch,010h,00ah,0f4h,06ah,014h			; tile 04h
	defb 00ah,0f4h,06ah,014h,00ah,0f4h,06ah,014h
; 7C7Bh. 16 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_0c4:
	defb 087h,0ffh,000h,0bdh,0f9h,006h,0bbh,0fbh			; tile 00h
	defb 014h,0abh,0ebh,004h,0abh,0fbh,004h,0abh
	defb 0fbh,004h,0bbh,0fbh,004h,0bbh,0fbh,004h
	defb 083h,083h,004h,0bbh,0fbh,004h,0bbh,0fbh			; tile 01h
	defb 014h,0abh,0ebh,004h,0abh,0fbh,004h,0abh
	defb 0fbh,004h,0bbh,0fbh,004h,0bbh,0fbh,004h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,000h,0ffh			; tile 02h
	defb 000h,055h,055h,0aah,0aah,0ffh,000h,000h
	defb 0aah,000h,0ffh,0ffh,0ffh,0dfh,0dfh,080h
	defb 0f4h,0feh,000h,0f4h,0feh,000h,004h,0feh			; tile 03h
	defb 000h,050h,056h,0a8h,0a8h,0feh,000h,000h
	defb 0aah,000h,0f8h,0feh,0f8h,06ch,0feh,00ch
	defb 057h,0ffh,000h,041h,0d7h,001h,06ah,0ebh			; tile 04h
	defb 002h,042h,0ebh,002h,06ah,0ffh,002h,002h
	defb 0d7h,02ah,02ah,0ffh,002h,028h,0d7h,028h
	defb 0fdh,0ffh,001h,0ffh,0ffh,0ffh,07ah,07bh			; tile 05h
	defb 082h,07ah,07bh,082h,07ah,07bh,082h,082h
	defb 003h,0fah,0c2h,0fbh,002h,0bah,0bbh,042h
	defb 0a0h,0a7h,040h,0bfh,0bfh,040h,0d2h,092h			; tile 06h
	defb 06dh,080h,0bfh,040h,000h,052h,080h,01ah
	defb 063h,09ch,0beh,0e7h,018h,09dh,0ffh,000h
	defb 0c2h,0eeh,042h,0cah,0feh,0c2h,042h,0eeh			; tile 07h
	defb 042h,04ah,0feh,042h,0c2h,0eeh,042h,04ah
	defb 0feh,042h,0c2h,0eeh,042h,04ah,07eh,0c2h
	defb 082h,0beh,001h,0c1h,0c1h,040h,0cch,0deh			; tile 08h
	defb 040h,0e1h,0e1h,061h,0cch,0deh,040h,0c1h
	defb 0cdh,041h,0ceh,0deh,04eh,0d0h,0d1h,050h
	defb 002h,0d7h,02ah,042h,0d7h,028h,040h,0d7h			; tile 09h
	defb 028h,042h,0cbh,024h,040h,0d7h,020h,048h
	defb 0c9h,010h,062h,0e3h,00ch,000h,0ffh,000h
	defb 000h,0d5h,000h,054h,0fdh,000h,000h,095h			; tile 0Ah
	defb 000h,03eh,0ffh,03eh,06bh,0ffh,07fh,0d5h
	defb 0ffh,0ffh,041h,0ffh,07fh,069h,057h,0ffh
	defb 0d5h,0ffh,07fh,055h,0ffh,07fh,0dfh,0ffh			; tile 0Bh
	defb 0ffh,0ffh,0ffh,0ffh,06bh,0ffh,07fh,055h
	defb 0ffh,07fh,0c1h,0ffh,0ffh,069h,0d7h,07fh
	defb 0e1h,0dfh,07fh,055h,07fh,0ffh,0d5h,0ffh			; tile 0Ch
	defb 07fh,055h,0ffh,07fh,07fh,0ffh,07fh,0dfh
	defb 0ffh,0ffh,07fh,0ffh,07fh,03eh,0beh,03eh
	defb 0c3h,0bfh,0feh,0aah,0feh,0ffh,0abh,0ffh			; tile 0Dh
	defb 0feh,0aah,0ffh,0feh,0feh,0ffh,0feh,0bfh
	defb 0ffh,0ffh,0feh,0feh,0feh,07eh,07eh,07eh
	defb 0abh,0ffh,0feh,0aah,0ffh,0feh,0beh,0ffh			; tile 0Eh
	defb 0feh,0ffh,0ffh,0ffh,056h,07eh,07eh,0aah
	defb 0feh,0feh,083h,0ffh,0ffh,0d2h,0afh,0feh
	defb 0c2h,0eeh,042h,0cah,0eeh,082h,086h,0eeh			; tile 0Fh
	defb 006h,07eh,0feh,07eh,0d6h,0feh,0feh,0abh
	defb 0ffh,0ffh,082h,0ffh,0feh,0d3h,0afh,0feh
; 7DFBh. 11 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_0d4:
	defb 06ah,07bh,082h,082h,0fbh,002h,083h,0fbh			; tile 00h
	defb 003h,082h,0fah,002h,08bh,0fbh,002h,072h
	defb 0fbh,002h,086h,0f6h,086h,089h,089h,089h
	defb 0e2h,0eeh,061h,07fh,0ffh,03fh,03fh,0ffh			; tile 01h
	defb 000h,080h,0ffh,080h,07fh,07fh,07fh,0c0h
	defb 0c0h,000h,02eh,0eeh,010h,09fh,09fh,09fh
	defb 024h,02fh,020h,026h,0efh,020h,0e3h,0fbh			; tile 02h
	defb 0a4h,042h,06bh,004h,002h,02bh,044h,065h
	defb 06fh,021h,022h,067h,020h,045h,06fh,041h
	defb 044h,074h,004h,064h,0f7h,004h,0a7h,0bfh			; tile 03h
	defb 045h,022h,0b6h,040h,020h,0b4h,042h,026h
	defb 076h,004h,044h,0e6h,004h,022h,076h,002h
	defb 03fh,0ffh,000h,072h,0e2h,01dh,077h,0d7h			; tile 04h
	defb 028h,057h,0d7h,028h,057h,0d7h,028h,057h
	defb 0d7h,028h,057h,0d7h,028h,057h,0d7h,028h
	defb 057h,0d7h,028h,057h,0d7h,028h,041h,0dfh			; tile 05h
	defb 020h,061h,0e0h,01fh,01eh,0deh,021h,040h
	defb 0deh,021h,060h,0e0h,01fh,017h,0d7h,028h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,000h,000h			; tile 06h
	defb 002h,044h,085h,07ah,03ch,0bdh,042h,000h
	defb 0fdh,002h,040h,000h,0ffh,0ebh,0d5h,014h
	defb 057h,0d7h,028h,057h,0d7h,028h,057h,0d7h			; tile 07h
	defb 028h,057h,0d7h,028h,05fh,099h,03dh,07fh
	defb 0b3h,03bh,07fh,0e6h,066h,04ch,0ffh,07fh
	defb 0bbh,0fbh,004h,083h,0c3h,03ch,0feh,0ffh			; tile 08h
	defb 000h,0feh,0ffh,000h,0feh,09bh,0dch,0feh
	defb 033h,0b8h,0feh,067h,064h,0ceh,0ffh,0fch
	defb 0f4h,0feh,000h,0f4h,0feh,000h,004h,006h			; tile 09h
	defb 004h,086h,006h,0fah,0fah,0feh,000h,004h
	defb 0feh,004h,006h,006h,0fah,0f6h,03eh,000h
	defb 0bah,0bbh,042h,082h,083h,07ah,07ah,07bh			; tile 0Ah
	defb 082h,07ah,05bh,092h,05ah,07bh,0b2h,07ah
	defb 07bh,0b2h,07ah,07bh,082h,082h,0fbh,002h
; 7F03h. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_109:
	defb 09fh,09fh,09fh,090h,090h,090h,0a0h,0a0h			; tile 00h
	defb 0a0h,0e4h,0e0h,0e0h,0c0h,0c0h,0c0h,0d0h
	defb 0c0h,0c0h,082h,080h,080h,080h,080h,080h
	defb 000h,000h,000h,023h,008h,008h,003h,000h			; tile 01h
	defb 000h,043h,004h,004h,00fh,000h,000h,017h
	defb 008h,008h,01dh,022h,022h,07fh,000h,000h
	defb 0fdh,0feh,0fch,00dh,00eh,00ch,025h,006h			; tile 02h
	defb 004h,007h,004h,004h,003h,002h,002h,043h
	defb 002h,002h,009h,001h,001h,001h,001h,001h
	defb 000h,000h,000h,004h,000h,000h,041h,001h			; tile 03h
	defb 000h,001h,003h,001h,010h,002h,000h,042h
	defb 003h,002h,005h,021h,021h,000h,000h,000h
	defb 028h,008h,000h,008h,05ch,008h,054h,0f7h			; tile 04h
	defb 054h,083h,0a3h,083h,020h,03fh,020h,01fh
	defb 0dfh,01fh,0c0h,0ffh,0c0h,03eh,03eh,03eh
	defb 0fah,0deh,0dah,07bh,06fh,06bh,01bh,00ah			; tile 05h
	defb 008h,0f0h,092h,090h,0e1h,0e2h,0e0h,002h
	defb 006h,002h,0c6h,0bfh,087h,078h,078h,078h
	defb 000h,000h,000h,080h,000h,000h,000h,000h			; tile 06h
	defb 000h,03ah,000h,000h,0bfh,040h,040h,0fbh
	defb 004h,004h,0bfh,040h,000h,0f7h,008h,008h
; 7FABh. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_110:
	defb 0fbh,0fdh,083h,0fdh,083h,0fdh,083h,0fdh			; tile 00h
	defb 083h,0fdh,083h,0fdh,002h,0fdh,0ffh,000h
	defb 012h,03ch,052h,0bch,092h,03ch,052h,0bch			; tile 01h
	defb 092h,03ch,052h,0bch,092h,03ch,052h,0bch
	defb 0ffh,000h,0fdh,0feh,0fdh,0feh,0f9h,0feh			; tile 02h
	defb 002h,0fch,002h,0fch,002h,0fch,0feh,000h
	defb 0ffh,000h,0ffh,07fh,0ffh,07fh,0ffh,07fh			; tile 03h
	defb 000h,06ah,000h,06ah,000h,07fh,07fh,000h
	defb 080h,0ffh,080h,0ffh,080h,0d4h,083h,0d5h			; tile 04h
	defb 0aah,0d5h,0abh,0d4h,080h,0ffh,0ffh,000h
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,0ffh			; tile 05h
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h
; 800Bh. 36 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_116:
	defb 0cbh,09dh,081h,0abh,03dh,021h,06bh,07dh			; tile 00h
	defb 061h,06bh,0fdh,061h,02bh,0ddh,001h,0cbh
	defb 03dh,001h,02bh,07dh,001h,02bh,05dh,001h
	defb 0afh,0dbh,00bh,0abh,0d9h,009h,0ach,0ddh			; tile 01h
	defb 00ch,0ach,0dfh,00ch,0a5h,0dah,000h,0aah
	defb 0dch,000h,0a9h,0d5h,001h,0a3h,0d7h,003h
	defb 00bh,05dh,001h,08bh,03dh,001h,06bh,0bdh			; tile 02h
	defb 021h,0ebh,07dh,061h,06bh,03dh,021h,0abh
	defb 09dh,081h,0cbh,0ddh,0c1h,0ebh,0fdh,0e1h
	defb 0ffh,000h,000h,0b8h,0b7h,040h,0e8h,097h			; tile 03h
	defb 000h,088h,0f7h,000h,0a8h,0b7h,040h,0efh
	defb 0f0h,060h,0ffh,007h,007h,0ffh,0ffh,0ffh
	defb 0ffh,001h,001h,04bh,0adh,011h,05bh,0a5h			; tile 04h
	defb 001h,043h,0bdh,001h,04bh,0adh,011h,0dbh
	defb 03dh,019h,0ffh,081h,081h,0ffh,0ffh,0ffh
	defb 0d6h,023h,000h,0dfh,02fh,00fh,0deh,020h			; tile 05h
	defb 000h,0deh,02eh,00eh,0d7h,020h,000h,037h
	defb 000h,000h,0c7h,000h,000h,0c0h,000h,000h
	defb 0a2h,0fch,080h,0d1h,0feh,0c0h,0e8h,0ffh			; tile 06h
	defb 0e0h,0b4h,0bfh,0b0h,09ah,09fh,098h,09dh
	defb 09fh,09ch,096h,097h,096h,095h,095h,095h
	defb 0a0h,0f0h,080h,050h,07fh,040h,0abh,03fh			; tile 07h
	defb 023h,054h,09ch,010h,02ah,0cfh,008h,017h
	defb 0e4h,004h,08ah,0f2h,002h,04bh,0f3h,002h
	defb 0fdh,00eh,008h,01dh,0eeh,008h,0fdh,0eeh			; tile 08h
	defb 0e8h,07dh,00eh,008h,01dh,0eeh,008h,0fdh
	defb 00eh,008h,00dh,00eh,008h,04dh,0beh,008h
	defb 04bh,0f3h,002h,04bh,0f3h,002h,04bh,0f3h			; tile 09h
	defb 002h,04bh,0f3h,002h,04bh,0f3h,002h,04bh
	defb 0f3h,002h,04bh,0f3h,002h,04bh,0f3h,002h
	defb 04dh,08eh,008h,04dh,0beh,008h,04dh,08eh			; tile 0Ah
	defb 008h,04dh,0beh,008h,04dh,08eh,008h,04dh
	defb 0beh,008h,04dh,08eh,008h,04dh,0beh,008h
	defb 072h,0e7h,020h,06ah,0f7h,020h,072h,0e7h			; tile 0Bh
	defb 020h,06ah,0f7h,020h,072h,0e7h,020h,06ah
	defb 0f7h,020h,072h,0e7h,020h,06ah,0f7h,020h
	defb 080h,07fh,000h,0bfh,07fh,03fh,0b0h,05fh			; tile 0Ch
	defb 000h,0b0h,05fh,000h,0b0h,05fh,000h,0b0h
	defb 05fh,000h,0bfh,040h,000h,080h,07fh,000h
	defb 000h,0ffh,000h,0feh,0ffh,0fch,006h,0fbh			; tile 0Dh
	defb 000h,006h,0fbh,000h,006h,0fbh,000h,006h
	defb 0fbh,000h,0feh,003h,000h,000h,0ffh,000h
	defb 080h,0ffh,000h,0bfh,0c0h,000h,0a0h,0c0h			; tile 0Eh
	defb 000h,0afh,0cfh,00fh,0afh,0c0h,000h,0a8h
	defb 0c7h,000h,0abh,0c7h,003h,0aah,0c7h,002h
	defb 000h,0ffh,000h,0fch,003h,000h,00ah,007h			; tile 0Fh
	defb 000h,0f6h,0efh,0e0h,0f6h,00fh,000h,016h
	defb 0efh,000h,096h,0efh,080h,096h,0efh,080h
	defb 0ffh,000h,000h,07fh,0ffh,000h,07fh,0ffh			; tile 10h
	defb 000h,03fh,0ffh,000h,080h,0ffh,000h,080h
	defb 0ffh,000h,080h,0ffh,000h,0beh,0c1h,000h
	defb 0c0h,03fh,000h,0c0h,021h,000h,0c8h,02dh			; tile 11h
	defb 000h,0c0h,02dh,000h,0c0h,02dh,000h,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,080h
	defb 0aah,0c7h,002h,0aah,0c7h,002h,0aah,0c7h			; tile 12h
	defb 002h,0aah,0c7h,002h,0aah,0c7h,002h,0aah
	defb 0c7h,002h,0aah,0c7h,002h,0aah,0c7h,002h
	defb 096h,0efh,080h,096h,0efh,080h,096h,0efh			; tile 13h
	defb 080h,096h,0efh,080h,096h,0efh,080h,096h
	defb 0efh,080h,096h,0efh,080h,096h,0efh,080h
	defb 0a3h,0dfh,003h,0a1h,0dfh,001h,0ach,0dbh			; tile 14h
	defb 008h,0aeh,0ddh,00ch,0adh,0d8h,008h,0abh
	defb 0dbh,00bh,0afh,0dfh,00fh,0afh,0dfh,00fh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,080h,0ffh			; tile 15h
	defb 000h,080h,0ffh,000h,080h,0ffh,000h,080h
	defb 0ffh,000h,0ffh,001h,000h,003h,001h,000h
	defb 0ffh,0ffh,0ffh,04fh,0cfh,030h,058h,0dfh			; tile 16h
	defb 020h,058h,0dfh,020h,058h,0dfh,020h,078h
	defb 0ffh,000h,086h,078h,000h,04eh,0cfh,030h
	defb 0ffh,0ffh,0ffh,06fh,04fh,010h,070h,01fh			; tile 17h
	defb 000h,030h,05fh,000h,070h,01fh,000h,030h
	defb 05fh,000h,070h,01fh,000h,030h,05fh,000h
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,001h,003h,0fdh			; tile 18h
	defb 001h,003h,0fdh,001h,003h,0fdh,001h,003h
	defb 0fdh,001h,003h,0fdh,001h,003h,0fdh,001h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh			; tile 19h
	defb 000h,0fch,0e3h,0e0h,000h,0ffh,000h,0fch
	defb 0e3h,0e0h,000h,0ffh,000h,000h,0ffh,000h
	defb 070h,01fh,000h,030h,05fh,000h,070h,01fh			; tile 1Ah
	defb 000h,030h,05fh,000h,070h,01fh,000h,020h
	defb 05fh,000h,05fh,000h,000h,0a0h,0a0h,0a0h
	defb 065h,08eh,000h,0f5h,0feh,0f0h,065h,08eh			; tile 1Bh
	defb 000h,0f5h,0feh,0f0h,065h,08eh,000h,0f5h
	defb 0feh,0f0h,065h,08eh,000h,0f5h,0feh,0f0h
	defb 0d0h,0a7h,080h,0dfh,0afh,08fh,0c0h,087h			; tile 1Ch
	defb 080h,09fh,0efh,08fh,097h,0ffh,080h,080h
	defb 07fh,000h,0ffh,000h,000h,0ffh,0ffh,0ffh
	defb 065h,08eh,000h,0f5h,0feh,0f0h,06ch,080h			; tile 1Dh
	defb 000h,0f5h,0feh,0f0h,0fdh,0feh,000h,001h
	defb 0feh,000h,0ffh,000h,000h,0ffh,0ffh,0ffh
	defb 082h,07ch,000h,085h,079h,000h,08bh,073h			; tile 1Eh
	defb 000h,094h,067h,000h,0abh,04fh,003h,0d3h
	defb 01fh,000h,0a3h,03fh,003h,043h,07fh,000h
	defb 0d1h,07fh,041h,0cdh,041h,041h,0d1h,07fh			; tile 1Fh
	defb 041h,0cdh,041h,041h,0d1h,07fh,041h,0cdh
	defb 041h,041h,0d1h,07fh,041h,0cdh,041h,041h
	defb 000h,080h,000h,05dh,0bfh,001h,051h,0bfh			; tile 20h
	defb 001h,051h,0bfh,001h,041h,0bfh,001h,0cdh
	defb 041h,041h,0d1h,07fh,041h,0cdh,041h,041h
	defb 058h,0dfh,020h,058h,0dfh,020h,058h,0dfh			; tile 21h
	defb 020h,058h,0dfh,020h,078h,0ffh,000h,000h
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h
	defb 0d5h,07fh,054h,0ddh,07fh,05ch,0d5h,07fh			; tile 22h
	defb 054h,0ddh,07fh,05ch,0c1h,07fh,040h,0ffh
	defb 07fh,040h,0bfh,07fh,000h,0ffh,000h,000h
	defb 001h,0feh,000h,002h,0fdh,000h,07dh,0fbh			; tile 23h
	defb 078h,06ah,0b7h,000h,054h,0afh,000h,068h
	defb 09fh,000h,051h,0beh,000h,052h,0bch,000h
; 836Bh. 39 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_13a:
	defb 005h,0b9h,00bh,073h,017h,0e7h,02fh,0cfh			; tile 00h
	defb 05dh,09dh,0bdh,03dh,075h,075h,0f5h,0f5h
	defb 002h,0fch,002h,0fch,012h,0f4h,002h,0fch			; tile 01h
	defb 012h,0f4h,002h,0fch,002h,0fch,0feh,000h
	defb 0ffh,0ffh,000h,0feh,0feh,000h,0ffh,07fh			; tile 02h
	defb 0eah,040h,0ffh,07fh,080h,07eh,0feh,000h
	defb 003h,0fdh,003h,0fdh,003h,0fdh,003h,0fdh			; tile 03h
	defb 003h,0fdh,003h,0fdh,0ffh,001h,001h,001h
	defb 0feh,000h,0feh,000h,0feh,004h,0feh,014h			; tile 04h
	defb 0eah,000h,0eah,000h,0feh,000h,000h,000h
	defb 0d0h,0a7h,0dfh,0afh,0d0h,0a7h,0dfh,0afh			; tile 05h
	defb 0d0h,0a7h,0dfh,0afh,0d0h,0a7h,0dfh,0afh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 06h
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0b8h,077h,080h,07fh,0b8h,077h,080h,07fh			; tile 07h
	defb 080h,07fh,080h,07fh,080h,07fh,080h,07fh
	defb 080h,0ffh,0c0h,07fh,060h,0bfh,030h,0dfh			; tile 08h
	defb 018h,02fh,00ch,0f7h,006h,03bh,003h,0fdh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dch,0dch			; tile 09h
	defb 0d4h,0d4h,05ch,05ch,07fh,054h,077h,054h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,008h,008h			; tile 0Ah
	defb 014h,010h,0f7h,029h,0efh,051h,0dfh,0a1h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09dh,081h			; tile 0Bh
	defb 080h,080h,09dh,080h,0a1h,080h,0a1h,080h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cdh,0cah			; tile 0Ch
	defb 02fh,00fh,021h,001h,020h,000h,02fh,00fh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a7h,027h			; tile 0Dh
	defb 0f4h,0e4h,014h,004h,014h,004h,0f4h,0e4h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0c1h			; tile 0Eh
	defb 041h,041h,079h,041h,041h,041h,041h,041h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 0Fh
	defb 0ffh,0ffh,07fh,081h,001h,001h,0ffh,0ffh
	defb 0dch,0a3h,0dch,0a3h,0dch,0a3h,0dch,0a3h			; tile 10h
	defb 0dch,0a3h,0deh,0a0h,0dfh,0a0h,0d5h,0a8h
	defb 05fh,084h,0fbh,0e0h,07bh,080h,0ebh,0f0h			; tile 11h
	defb 0ebh,010h,0efh,017h,0e7h,004h,01fh,01ch
	defb 079h,041h,079h,041h,079h,041h,079h,041h			; tile 12h
	defb 079h,041h,0f9h,081h,0f9h,001h,0a9h,041h
	defb 0d5h,0a8h,0d5h,0a8h,0d5h,0a8h,0dfh,0adh			; tile 13h
	defb 0deh,0a0h,0deh,0a0h,0deh,0a0h,0deh,0a0h
	defb 0e5h,005h,0ffh,000h,0ffh,000h,0ffh,0ffh			; tile 14h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,0f8h,0ffh,000h,0ffh,000h,0ffh,0ffh			; tile 15h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0a9h,041h,0a9h,041h,0a9h,041h,0f9h,061h			; tile 16h
	defb 079h,081h,079h,081h,079h,081h,079h,081h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,010h,010h			; tile 17h
	defb 0fah,0f8h,074h,085h,07bh,082h,0fdh,001h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 18h
	defb 000h,000h,0ffh,000h,07fh,080h,0bfh,04fh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,008h,008h			; tile 19h
	defb 008h,008h,0ffh,008h,0fbh,00ch,0fbh,0ech
	defb 09dh,096h,09fh,094h,09fh,094h,09fh,094h			; tile 1Ah
	defb 09fh,094h,09fh,094h,09fh,094h,09fh,09fh
	defb 09dh,0f6h,0fdh,096h,0fdh,096h,0fdh,096h			; tile 1Bh
	defb 0fdh,096h,0fdh,096h,0fdh,096h,0fdh,0f6h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 1Ch
	defb 000h,000h,0ffh,000h,0dfh,04ah,0dfh,04ah
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,0ffh			; tile 1Dh
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,000h,0ffh
	defb 0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,057h,057h			; tile 1Eh
	defb 057h,057h,06bh,043h,06bh,06bh,06bh,043h
	defb 055h,041h,051h,045h,051h,045h,061h,045h			; tile 1Fh
	defb 065h,041h,063h,04bh,06bh,043h,063h,04bh
	defb 065h,041h,061h,045h,061h,045h,063h,04bh			; tile 20h
	defb 063h,04bh,063h,04bh,063h,04bh,06bh,043h
	defb 063h,04bh,063h,04bh,063h,04bh,063h,04bh			; tile 21h
	defb 063h,04bh,063h,04bh,063h,04bh,063h,04bh
	defb 0ffh,0ffh,0ffh,0ffh,0c1h,0c1h,0ffh,0ffh			; tile 22h
	defb 0d1h,0c1h,0ffh,0ffh,0efh,0d1h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c3h,0c3h			; tile 23h
	defb 0d3h,0c3h,02ch,010h,0ach,010h,02ch,010h
	defb 06ah,0d5h,06ah,0d5h,06ah,0d5h,06ah,0d5h			; tile 24h
	defb 06ah,0d5h,06ah,0d5h,06ah,0d5h,06ah,0d5h
	defb 0aah,0ffh,0aah,0ffh,0aah,0ffh,0aah,0ffh			; tile 25h
	defb 0aah,0ffh,000h,055h,000h,055h,000h,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0aah,0aah,0ffh,0ffh			; tile 26h
	defb 000h,000h,0ffh,0ffh,004h,000h,080h,000h
; 85DBh. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_161:
	defb 095h,0d7h,017h,095h,0d3h,013h,09fh,0d3h			; tile 00h
	defb 013h,09fh,0d7h,017h,095h,0d7h,017h,095h
	defb 0d3h,013h,090h,0dch,01ch,016h,0dfh,01fh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,0aah,0aah,0aah,000h,000h,000h,0ffh
	defb 0ffh,0ffh,0cch,000h,000h,066h,0ffh,0ffh
	defb 0ach,09eh,098h,0fch,09eh,098h,0fch,0beh			; tile 02h
	defb 0b8h,0ach,0beh,0b8h,0ach,09eh,098h,0fch
	defb 09eh,098h,0fch,03eh,038h,0fch,06eh,068h
	defb 000h,0ffh,000h,002h,082h,001h,07ch,0fch			; tile 03h
	defb 07fh,078h,0e4h,067h,07ch,0fch,07fh,07eh
	defb 0ffh,040h,000h,0ffh,000h,000h,000h,000h
	defb 05fh,07fh,01fh,057h,078h,019h,05fh,07fh			; tile 04h
	defb 01fh,057h,078h,019h,05fh,07fh,01fh,057h
	defb 078h,019h,05fh,07fh,01fh,057h,078h,019h
; 8653h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_166:
	defb 0fbh,0fbh,0fdh,0cbh,03bh,02dh,0fbh,0fbh			; tile 00h
	defb 0fdh,0cbh,03bh,02dh,0fbh,0fbh,0fdh,0cbh
	defb 03bh,02dh,0fbh,0fbh,0fdh,0cbh,03bh,02dh
	defb 09eh,0ffh,09eh,03ch,0ffh,03ch,078h,0ffh			; tile 01h
	defb 078h,0f0h,0ffh,0f0h,0e1h,0ffh,0e1h,0c3h
	defb 0ffh,0ffh,0c7h,0bfh,0bfh,04fh,0bfh,0bfh
; 8683h. 23 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_168:
	defb 0beh,01fh,05fh,0feh,01dh,03dh,0feh,019h			; tile 00h
	defb 079h,0feh,091h,0f1h,0ffh,081h,0e1h,0dfh
	defb 083h,0e3h,0bfh,087h,0c7h,0bfh,00fh,04fh
	defb 0beh,01fh,05fh,0feh,01dh,03dh,0feh,019h			; tile 01h
	defb 079h,0feh,091h,0f1h,0ffh,081h,0e1h,0dfh
	defb 083h,0e3h,06fh,0c0h,057h,0efh,0ffh,0ffh
	defb 0a0h,0ffh,080h,0a1h,0ffh,080h,090h,0bfh			; tile 02h
	defb 080h,088h,0dfh,080h,0c0h,0c0h,0c0h,0ffh
	defb 0ffh,0ffh,0ffh,000h,087h,00fh,0ffh,0ffh
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,000h,0ffh			; tile 03h
	defb 000h,000h,0ffh,000h,000h,000h,000h,0ffh
	defb 0ffh,0ffh,0ffh,000h,087h,00fh,0ffh,0ffh
	defb 081h,0f9h,001h,081h,0f9h,001h,001h,0f1h			; tile 04h
	defb 001h,003h,0ebh,003h,007h,007h,007h,0ffh
	defb 0ffh,0ffh,0ffh,000h,087h,00fh,0ffh,0ffh
	defb 0beh,01fh,05fh,0feh,01dh,03dh,0feh,019h			; tile 05h
	defb 079h,0feh,091h,0f1h,0ffh,081h,0e1h,0dfh
	defb 083h,0e3h,0bfh,007h,0c7h,00fh,0ffh,0ffh
	defb 05dh,07dh,09eh,05dh,075h,096h,05dh,075h			; tile 06h
	defb 096h,05dh,075h,096h,05dh,075h,096h,055h
	defb 07dh,09eh,055h,07dh,09eh,05dh,07dh,09eh
	defb 0ffh,0ffh,000h,0f8h,0ffh,000h,0f0h,0f8h			; tile 07h
	defb 000h,0e7h,0f7h,007h,0cch,0efh,00fh,09fh
	defb 0d0h,019h,09fh,0d3h,013h,09eh,0d7h,017h
	defb 0ffh,0ffh,000h,000h,0ffh,000h,000h,000h			; tile 08h
	defb 000h,0ffh,0ffh,0ffh,0cch,0ffh,0ffh,0ffh
	defb 000h,099h,033h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0feh,0ffh,000h,03eh,0ffh,000h,01eh,01fh			; tile 09h
	defb 000h,0eeh,0efh,0e0h,0f6h,0f7h,0f0h,0cah
	defb 03bh,0a8h,0f6h,03fh,034h,066h,0bfh,0f4h
	defb 09dh,0d7h,01fh,09dh,0d3h,01bh,09fh,0d3h			; tile 0Ah
	defb 013h,09fh,0d7h,017h,09dh,0d7h,01fh,09dh
	defb 0d3h,01bh,09fh,0dfh,01fh,090h,0d4h,010h
	defb 0e6h,09fh,0d4h,0f6h,09fh,094h,0f6h,0bfh			; tile 0Bh
	defb 0b4h,0e6h,0bfh,0f4h,0e6h,09fh,0d4h,0f6h
	defb 09fh,094h,07eh,07fh,07ch,006h,027h,004h
	defb 000h,0ffh,000h,030h,0cfh,008h,04ch,08eh			; tile 0Ch
	defb 030h,040h,0c0h,000h,03eh,0aah,03eh,0bfh
	defb 095h,0bfh,055h,0c1h,07fh,05fh,041h,0ffh
	defb 000h,0ffh,000h,01ch,0e3h,000h,078h,07fh			; tile 0Dh
	defb 082h,000h,002h,000h,07ch,054h,07ch,0ffh
	defb 0abh,0ffh,0aah,083h,0feh,0beh,082h,0ffh
	defb 0ffh,0d5h,07fh,07fh,0d5h,07fh,0ffh,0dfh			; tile 0Eh
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ebh,07fh,07fh
	defb 0d5h,07fh,0ffh,0c1h,0ffh,057h,0c1h,07fh
	defb 0dfh,0c1h,07fh,07fh,055h,0ffh,0ffh,0d5h			; tile 0Fh
	defb 07fh,07fh,0dfh,07fh,07fh,0ffh,07fh,0ffh
	defb 0dfh,0ffh,070h,070h,070h,000h,017h,000h
	defb 0ffh,0abh,0feh,0feh,0abh,0feh,0feh,0bfh			; tile 10h
	defb 0feh,0ffh,0ffh,0ffh,07eh,056h,07eh,0feh
	defb 0aah,0feh,0ffh,083h,0ffh,0aeh,083h,0feh
	defb 0bfh,083h,0feh,0feh,0aah,0ffh,0ffh,0abh			; tile 11h
	defb 0feh,0feh,0bfh,0feh,0feh,0ffh,0feh,0ffh
	defb 0bfh,0ffh,01eh,01eh,01eh,00eh,0deh,00eh
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,000h,080h			; tile 12h
	defb 000h,028h,06ah,008h,02ch,06ch,00ch,08bh
	defb 0ebh,08ch,003h,003h,003h,07fh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,000h,001h			; tile 13h
	defb 000h,004h,04ch,000h,025h,02dh,021h,011h
	defb 0fdh,011h,0c0h,0c0h,0c0h,0feh,0ffh,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 14h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,000h,0ffh,000h,0ffh,0ffh,000h
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h			; tile 15h
	defb 000h,07fh,07fh,000h,070h,070h,030h,07fh
	defb 07fh,000h,040h,07fh,000h,070h,070h,030h
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h			; tile 16h
	defb 000h,0ffh,0ffh,000h,000h,000h,000h,0ffh
	defb 0ffh,000h,000h,0ffh,000h,000h,000h,000h
; 88ABh. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_081:
	defb 0aah,0aah,0cch,044h,033h,011h,0cch,044h			; tile 00h
	defb 033h,011h,0cch,044h,0ffh,0ffh,000h,000h
	defb 032h,012h,0ceh,046h,032h,012h,0ceh,046h			; tile 01h
	defb 032h,012h,0ceh,046h,032h,012h,0ceh,046h
	defb 0eah,0eah,0ech,064h,033h,031h,0d8h,058h			; tile 02h
	defb 02fh,00dh,0ceh,046h,033h,013h,0ceh,046h
	defb 0aah,0aah,0cch,044h,033h,011h,0cch,044h			; tile 03h
	defb 033h,011h,08ch,084h,07fh,07fh,0a0h,020h
	defb 0b2h,092h,0ceh,0c6h,072h,072h,0feh,076h			; tile 04h
	defb 03ah,01ah,0ceh,04eh,0feh,0feh,000h,000h
	defb 02fh,010h,0cdh,042h,03fh,010h,0cdh,044h			; tile 05h
	defb 033h,011h,0cch,044h,0ffh,0ffh,000h,000h
	defb 07dh,082h,0efh,010h,06fh,001h,0dch,044h			; tile 06h
	defb 033h,011h,0cch,044h,0ffh,0ffh,000h,000h
	defb 0d2h,010h,0a9h,049h,0f4h,004h,0f2h,00ah			; tile 07h
	defb 0bdh,041h,0eeh,010h,0fdh,002h,0efh,010h
	defb 07dh,002h,0afh,090h,05fh,040h,0a5h,02ah			; tile 08h
	defb 017h,010h,0cah,049h,035h,014h,0cah,042h
	defb 07dh,002h,0afh,090h,05fh,040h,0a5h,02ah			; tile 09h
	defb 017h,010h,0cah,049h,0f9h,0f8h,000h,000h
; 894Bh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_08b:
	defb 007h,000h,047h,000h,00fh,000h,00fh,000h			; tile 00h
	defb 047h,000h,003h,000h,001h,000h,008h,000h
	defb 080h,000h,0c0h,040h,0e0h,000h,0fah,000h			; tile 01h
	defb 0ffh,040h,0ffh,004h,0ffh,000h,0ffh,008h
	defb 00fh,000h,08fh,000h,01fh,000h,03fh,00ah			; tile 02h
	defb 0ffh,000h,0ffh,004h,0ffh,000h,0ffh,008h
	defb 07fh,000h,077h,008h,01fh,000h,00fh,00ah			; tile 03h
	defb 04fh,000h,007h,000h,007h,000h,007h,000h
; 898Bh. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_090:
	defb 080h,091h,045h,0d7h,002h,056h,045h,0d7h			; tile 00h
	defb 080h,091h,005h,097h,002h,056h,045h,0d7h
	defb 088h,099h,055h,0ffh,022h,066h,055h,0ffh			; tile 01h
	defb 088h,099h,015h,0bfh,022h,066h,055h,0ffh
	defb 001h,031h,003h,033h,005h,005h,003h,003h			; tile 02h
	defb 005h,025h,001h,001h,083h,0a3h,0c7h,0c7h
; 89BBh. 14 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_093:
	defb 018h,0fdh,000h,06ch,06eh,010h,064h,0e6h			; tile 00h
	defb 018h,029h,0edh,011h,001h,0b9h,001h,01dh
	defb 09dh,001h,05dh,0dfh,001h,041h,0dfh,001h
	defb 030h,0fbh,000h,058h,05ch,020h,049h,0cfh			; tile 01h
	defb 031h,011h,0ddh,021h,001h,071h,001h,019h
	defb 019h,021h,099h,0dbh,0a1h,081h,0fbh,081h
	defb 00dh,08dh,011h,04dh,0cfh,011h,04dh,0cfh			; tile 02h
	defb 011h,041h,0dfh,001h,00dh,08dh,011h,04dh
	defb 0cfh,011h,04dh,0cfh,011h,041h,0dfh,001h
	defb 019h,019h,021h,019h,05bh,021h,019h,05bh			; tile 03h
	defb 021h,001h,07bh,001h,019h,019h,021h,019h
	defb 05bh,021h,019h,05bh,021h,001h,07bh,001h
	defb 0feh,0feh,000h,000h,001h,0feh,001h,0ffh			; tile 04h
	defb 000h,000h,0feh,000h,0ffh,0ffh,0ffh,055h
	defb 07fh,055h,066h,066h,022h,0ffh,0ffh,055h
	defb 07ch,07dh,000h,000h,001h,07ch,07ch,07dh			; tile 05h
	defb 000h,039h,07dh,001h,092h,0bbh,082h,044h
	defb 044h,044h,012h,077h,002h,0d7h,0f7h,045h
	defb 019h,03dh,001h,06dh,0efh,011h,065h,0e7h			; tile 06h
	defb 019h,029h,0edh,011h,001h,079h,001h,011h
	defb 019h,021h,083h,0b3h,083h,093h,09bh,0a3h
	defb 031h,039h,001h,051h,0dfh,021h,049h,0cfh			; tile 07h
	defb 031h,011h,0ddh,021h,001h,071h,001h,011h
	defb 019h,021h,083h,0b3h,083h,093h,09bh,0a3h
	defb 011h,059h,021h,041h,075h,001h,051h,05dh			; tile 08h
	defb 021h,051h,05dh,021h,051h,05dh,021h,051h
	defb 05dh,021h,0b3h,0bbh,083h,041h,045h,001h
	defb 099h,0ddh,088h,0ffh,0ffh,055h,0dbh,0fbh			; tile 09h
	defb 089h,0fch,0fdh,054h,0b6h,0b6h,092h,09bh
	defb 0dbh,009h,059h,0fbh,048h,0e5h,0e7h,0ach
	defb 099h,0ddh,088h,0ffh,0ffh,055h,056h,057h			; tile 0Ah
	defb 012h,0cfh,0efh,045h,079h,0fdh,028h,0fbh
	defb 0fbh,051h,0e3h,0e3h,0a9h,0b6h,0bfh,092h
	defb 060h,0feh,021h,008h,0bfh,000h,000h,0ffh			; tile 0Bh
	defb 000h,000h,0f5h,000h,000h,0bfh,000h,000h
	defb 0fbh,000h,000h,0ffh,000h,000h,020h,000h
	defb 099h,0ddh,088h,0bfh,0bfh,015h,066h,077h			; tile 0Ch
	defb 022h,0ffh,0ffh,055h,0ffh,000h,0ffh,080h
	defb 07fh,0ffh,0aah,07fh,0ffh,0aah,07fh,0ffh
	defb 099h,0ddh,088h,0bfh,0bfh,015h,066h,077h			; tile 0Dh
	defb 022h,0ffh,0ffh,055h,0ffh,003h,0feh,003h
	defb 0ffh,0ffh,052h,0feh,0feh,053h,0ffh,0ffh
; 8B0Bh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_0a1:
	defb 03fh,0ffh,03fh,055h,0ffh,07fh,0e1h,0dfh			; tile 00h
	defb 0ffh,06bh,0d5h,07fh,0c1h,0ffh,07fh,055h
	defb 07fh,0ffh,0dfh,0ffh,07fh,064h,0fch,063h
	defb 07eh,07eh,07eh,0aah,0feh,0feh,0c3h,0bfh			; tile 01h
	defb 0ffh,0d6h,0abh,0feh,083h,0ffh,0feh,0aah
	defb 0feh,0ffh,0bfh,0ffh,0feh,0d6h,0ffh,0d6h
	defb 069h,057h,0ffh,0d5h,0ffh,07fh,055h,0ffh			; tile 02h
	defb 07fh,05fh,07fh,07fh,0d7h,0ffh,0ffh,07fh
	defb 0ffh,07fh,07fh,0ffh,07fh,03eh,03eh,03eh
	defb 0d2h,0aeh,0ffh,0abh,0ffh,0feh,0aah,0ffh			; tile 03h
	defb 0feh,0beh,0feh,0feh,0afh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0feh,0feh,0feh,07eh,07eh,07eh
; 8B6Bh. 48 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_0a5:
	defb 044h,0e5h,058h,01bh,0fbh,000h,040h,0fbh			; tile 00h
	defb 000h,040h,0eah,000h,000h,0d5h,000h,01ah
	defb 0aah,015h,015h,0ffh,000h,03ch,0d0h,02fh
	defb 01ch,07eh,000h,0ech,0feh,000h,000h,0feh			; tile 01h
	defb 000h,000h,0aah,000h,000h,054h,000h,0aah
	defb 0aah,055h,055h,0ffh,000h,007h,007h,0f8h
	defb 0ddh,0fdh,002h,01ch,0ffh,000h,000h,03eh			; tile 02h
	defb 000h,0c1h,0c1h,0c1h,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 057h,0d7h,028h,056h,0d6h,02eh,057h,0d7h			; tile 03h
	defb 028h,056h,0d6h,02eh,057h,0d7h,028h,056h
	defb 0d6h,02eh,057h,0d7h,028h,056h,0d6h,02eh
	defb 0f4h,0feh,000h,0f4h,0feh,000h,0f4h,0feh			; tile 04h
	defb 000h,004h,0e6h,004h,046h,086h,07ah,076h
	defb 0feh,000h,004h,0e6h,004h,086h,006h,0fah
	defb 080h,000h,080h,0aah,000h,080h,080h,000h			; tile 05h
	defb 080h,06eh,008h,008h,0ddh,011h,011h,0e6h
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0d5h,0ffh,055h
	defb 002h,003h,002h,0abh,003h,003h,002h,002h			; tile 06h
	defb 002h,0efh,08bh,08bh,0deh,013h,012h,067h
	defb 0ffh,0ffh,0feh,0feh,0feh,055h,0ffh,055h
	defb 0c0h,0d2h,0c4h,030h,032h,034h,0c6h,0e7h			; tile 07h
	defb 0c2h,002h,02bh,004h,013h,09bh,014h,043h
	defb 0cbh,004h,004h,0efh,000h,0f0h,0f4h,000h
	defb 003h,0abh,043h,00ch,0ach,04ch,003h,027h			; tile 08h
	defb 003h,0a0h,0b4h,040h,0a8h,0b9h,048h,0a2h
	defb 0b3h,040h,040h,0f7h,000h,042h,003h,07ch
	defb 000h,0f1h,000h,07dh,0ffh,001h,041h,0ffh			; tile 09h
	defb 001h,07dh,0ffh,001h,041h,0ffh,001h,001h
	defb 001h,001h,0ffh,0ffh,0ffh,0d5h,0d5h,055h
	defb 000h,0b8h,000h,0fch,0feh,080h,0c0h,0feh			; tile 0Ah
	defb 080h,0fch,0feh,080h,0c0h,0feh,080h,080h
	defb 080h,080h,0ffh,0ffh,0ffh,0abh,0abh,0aah
	defb 0ffh,0ffh,0ffh,0bfh,0b3h,0fbh,0bfh,0a6h			; tile 0Bh
	defb 0f7h,0bfh,08ch,0cch,099h,0bfh,0ffh,080h
	defb 080h,0ffh,0bfh,0bfh,0c0h,0ffh,0ffh,000h
	defb 0feh,0feh,0feh,0feh,032h,0bah,0feh,066h			; tile 0Ch
	defb 076h,0fch,0ceh,0ceh,098h,0feh,0feh,014h
	defb 01eh,0e0h,0f4h,0feh,000h,0f4h,0feh,000h
	defb 057h,0d7h,028h,057h,0d4h,028h,057h,0d7h			; tile 0Dh
	defb 028h,040h,0c0h,000h,020h,080h,03fh,057h
	defb 0d7h,028h,040h,0dfh,000h,030h,0a0h,01fh
	defb 0ffh,0ffh,000h,0d7h,0abh,028h,0ffh,0ffh			; tile 0Eh
	defb 000h,040h,040h,081h,050h,060h,09fh,05eh
	defb 07eh,081h,040h,07eh,081h,060h,040h,0bfh
	defb 052h,0fah,012h,002h,0cah,002h,002h,0f2h			; tile 0Fh
	defb 002h,072h,08ah,022h,072h,08ah,022h,079h
	defb 085h,021h,001h,0fdh,079h,000h,0fch,078h
	defb 04ch,06eh,048h,042h,066h,042h,040h,06eh			; tile 10h
	defb 040h,04eh,050h,044h,04eh,050h,044h,09eh
	defb 0a0h,088h,080h,0beh,09eh,000h,03eh,01eh
	defb 0c1h,0c1h,002h,0ddh,0fdh,002h,0ddh,0fdh			; tile 11h
	defb 002h,0ddh,0fdh,00ah,0d5h,0f5h,002h,0d5h
	defb 0fdh,002h,0d5h,0fdh,002h,0ddh,0fdh,002h
	defb 0ffh,0ffh,000h,007h,01fh,000h,0ffh,0ffh			; tile 12h
	defb 000h,007h,01fh,000h,0ffh,0ffh,000h,007h
	defb 01fh,000h,0ffh,0ffh,000h,007h,01fh,000h
	defb 057h,0d7h,028h,057h,0d7h,028h,057h,0d7h			; tile 13h
	defb 028h,057h,0d7h,028h,057h,0d7h,028h,057h
	defb 0d7h,028h,057h,0d7h,028h,057h,0d7h,028h
	defb 0f4h,0feh,000h,0f4h,0feh,000h,0f4h,0feh			; tile 14h
	defb 000h,0f4h,0feh,000h,0f4h,0feh,000h,0f4h
	defb 0feh,000h,0f4h,0feh,000h,0f4h,0feh,000h
	defb 07fh,0ffh,000h,040h,0ffh,000h,040h,0e0h			; tile 15h
	defb 000h,05fh,0ffh,01fh,053h,0f3h,013h,053h
	defb 0f3h,013h,052h,0f2h,012h,052h,0fah,012h
	defb 0ffh,0ffh,000h,000h,0ffh,000h,000h,000h			; tile 16h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0f4h,0feh,000h,004h,0feh,000h,004h,006h			; tile 17h
	defb 000h,0fch,0feh,0f8h,0cch,0ceh,0c8h,0cch
	defb 0ceh,0c8h,0cch,0ceh,0c8h,04ch,06eh,048h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh			; tile 18h
	defb 000h,0ffh,0ffh,000h,000h,0ffh,000h,000h
	defb 000h,000h,0ffh,0ffh,0ffh,019h,019h,001h
	defb 031h,035h,011h,001h,019h,001h,03dh,03dh			; tile 19h
	defb 03dh,0ffh,0ffh,0ffh,0aah,0aah,0aah,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 020h,0cfh,030h,010h,0b1h,04eh,046h,0eeh			; tile 1Ah
	defb 001h,048h,0e9h,008h,041h,0efh,001h,04eh
	defb 0efh,000h,04bh,0ebh,004h,051h,0f9h,006h
	defb 083h,030h,0c7h,0c7h,0c7h,038h,019h,039h			; tile 1Bh
	defb 0c6h,0c4h,0cdh,032h,020h,029h,010h,021h
	defb 0efh,020h,0c6h,0ffh,000h,0feh,0ffh,000h
	defb 000h,007h,0f0h,0f2h,0f2h,00dh,0ffh,0ffh			; tile 1Ch
	defb 000h,0ffh,0ffh,000h,0e0h,0ffh,000h,000h
	defb 0e0h,000h,01fh,000h,000h,070h,00fh,00fh
	defb 000h,0ffh,000h,0e2h,0e3h,01ch,080h,09ch			; tile 1Dh
	defb 042h,0e2h,0e6h,000h,032h,0f2h,000h,032h
	defb 032h,000h,032h,0f2h,080h,02ah,0eah,000h
	defb 046h,0eeh,011h,048h,0efh,010h,057h,0f7h			; tile 1Eh
	defb 008h,051h,0f9h,006h,040h,0ffh,000h,050h
	defb 0f7h,000h,058h,0f8h,000h,056h,0ffh,000h
	defb 0feh,0ffh,000h,0deh,0dfh,020h,00fh,0ffh			; tile 1Fh
	defb 000h,0e0h,0ffh,000h,0c0h,0ffh,000h,015h
	defb 0ffh,010h,010h,0ffh,010h,010h,01fh,010h
	defb 000h,07fh,070h,00fh,07fh,000h,0f0h,0f0h			; tile 20h
	defb 000h,000h,00fh,000h,00fh,0ffh,000h,0f0h
	defb 0ffh,000h,000h,0fch,000h,000h,0f4h,000h
	defb 050h,0ffh,000h,0d4h,0f7h,008h,0ffh,0ffh			; tile 21h
	defb 000h,000h,0ffh,000h,000h,000h,000h,0fah
	defb 0ffh,0f8h,0fch,0ffh,000h,000h,0feh,000h
	defb 008h,0cch,008h,034h,0bch,004h,012h,0b2h			; tile 22h
	defb 00dh,000h,0bfh,000h,020h,0e0h,020h,01fh
	defb 0ffh,01fh,000h,0f4h,000h,000h,0f4h,000h
	defb 050h,0dfh,000h,0d0h,0dfh,000h,0c0h,0dfh			; tile 23h
	defb 000h,0c0h,0d7h,008h,084h,0cfh,014h,0dch
	defb 0cfh,014h,0cch,0cfh,014h,0cch,0efh,014h
	defb 0cch,0efh,014h,0ech,0efh,014h,0e8h,0e8h			; tile 24h
	defb 010h,0e0h,0f2h,000h,0b8h,0ffh,000h,0fch
	defb 0ffh,000h,000h,080h,000h,0ffh,0ffh,0ffh
	defb 000h,001h,000h,0ech,0efh,014h,0e8h,0e8h			; tile 25h
	defb 010h,0e0h,0f2h,000h,0b8h,0ffh,000h,0fch
	defb 0ffh,000h,000h,080h,000h,0ffh,0ffh,0ffh
	defb 0eah,0eah,000h,012h,01ah,000h,022h,0f2h			; tile 26h
	defb 000h,0c6h,0e6h,004h,006h,0c6h,004h,006h
	defb 086h,004h,006h,086h,004h,006h,086h,004h
	defb 040h,06fh,000h,040h,06fh,000h,000h,06fh			; tile 27h
	defb 000h,000h,00fh,000h,000h,000h,000h,03fh
	defb 0ffh,03fh,00fh,00fh,00fh,0ffh,0ffh,0ffh
	defb 0c4h,0fdh,004h,000h,0ffh,000h,004h,03dh			; tile 28h
	defb 004h,040h,04fh,000h,044h,06dh,004h,040h
	defb 06fh,000h,040h,06fh,000h,040h,06fh,000h
	defb 000h,0f4h,000h,000h,0f4h,000h,000h,0f4h			; tile 29h
	defb 000h,000h,0e0h,000h,00fh,00fh,00fh,0f0h
	defb 0f0h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 080h,080h,080h,0ffh,0ffh,0ffh,011h,011h			; tile 2Ah
	defb 011h,0e1h,0e1h,0e1h,001h,001h,001h,001h
	defb 001h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 007h,087h,005h,005h,087h,005h,0ffh,0ffh			; tile 2Bh
	defb 000h,000h,0ffh,000h,000h,000h,000h,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 004h,0f5h,004h,008h,00eh,000h,0f8h,0feh			; tile 2Ch
	defb 000h,000h,0fch,000h,000h,001h,000h,040h
	defb 06fh,000h,040h,06fh,000h,040h,06fh,000h
	defb 000h,0f4h,000h,000h,0f4h,000h,000h,0f4h			; tile 2Dh
	defb 000h,000h,0f4h,000h,000h,0f4h,000h,000h
	defb 0f4h,000h,000h,0f4h,000h,000h,0f4h,000h
	defb 007h,087h,005h,005h,087h,005h,005h,087h			; tile 2Eh
	defb 005h,005h,087h,005h,005h,087h,005h,005h
	defb 087h,005h,005h,085h,005h,005h,085h,005h
	defb 009h,089h,009h,009h,089h,009h,011h,011h			; tile 2Fh
	defb 011h,0e1h,0e1h,0e1h,001h,001h,001h,001h
	defb 001h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
; 8FEBh. 16 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_0df:
	defb 004h,0f0h,00fh,00fh,0cfh,030h,0bfh,0b5h			; tile 00h
	defb 040h,0ffh,0ffh,000h,080h,0bfh,000h,080h
	defb 0c0h,000h,095h,0d5h,000h,095h,0dfh,000h
	defb 024h,030h,0cfh,0f0h,0feh,000h,0ffh,07fh			; tile 01h
	defb 000h,0ffh,0ffh,000h,03fh,0c0h,000h,000h
	defb 00eh,00eh,0ffh,0e3h,000h,0ffh,0c6h,000h
	defb 032h,030h,0c7h,00fh,08fh,000h,0ffh,0ffh			; tile 02h
	defb 000h,0ffh,0e3h,000h,038h,0c7h,000h,000h
	defb 070h,070h,0ffh,01fh,000h,0ffh,003h,000h
	defb 020h,03fh,0c0h,0f8h,0ffh,000h,0feh,0ffh			; tile 03h
	defb 000h,0feh,0ffh,000h,002h,0fbh,000h,002h
	defb 007h,000h,0aah,0afh,000h,0aah,0ffh,000h
	defb 080h,0dfh,000h,0c0h,0c0h,03fh,0ffh,0ffh			; tile 04h
	defb 000h,03fh,0ffh,000h,00fh,0bfh,000h,000h
	defb 08fh,000h,080h,0a0h,000h,082h,0b7h,002h
	defb 000h,0ffh,070h,0ffh,000h,000h,0ffh,0ffh			; tile 05h
	defb 000h,0f0h,0feh,000h,0e9h,0f9h,006h,008h
	defb 0efh,000h,00bh,00fh,003h,0a8h,0fch,0a0h
	defb 000h,0ffh,000h,000h,000h,0ffh,0ffh,0ffh			; tile 06h
	defb 000h,007h,087h,000h,073h,07bh,080h,000h
	defb 0f3h,000h,0e4h,0f4h,0e4h,002h,017h,002h
	defb 002h,0ffh,000h,002h,003h,0fch,0feh,0ffh			; tile 07h
	defb 000h,0f9h,0fdh,001h,0e1h,0f9h,001h,001h
	defb 0e5h,001h,009h,00dh,009h,0a1h,0f5h,0a1h
	defb 090h,0b5h,000h,015h,0f5h,000h,045h,0b5h			; tile 08h
	defb 080h,010h,025h,0a0h,085h,0aah,01ah,090h
	defb 0b0h,005h,095h,0b5h,000h,095h,0b5h,000h
	defb 008h,05fh,000h,048h,05fh,000h,04ah,05eh			; tile 09h
	defb 000h,008h,05ch,002h,05ah,0aeh,0a0h,00ah
	defb 01eh,040h,049h,05dh,001h,048h,05eh,000h
	defb 000h,0f5h,000h,005h,0f5h,000h,045h,0d5h			; tile 0Ah
	defb 000h,002h,097h,042h,045h,0d2h,002h,042h
	defb 0d2h,007h,025h,0b5h,020h,005h,0d5h,000h
	defb 001h,055h,001h,041h,055h,001h,041h,057h			; tile 0Bh
	defb 003h,0abh,0ffh,0afh,055h,0adh,0a9h,0b9h
	defb 0bdh,0e9h,041h,055h,001h,041h,055h,001h
	defb 015h,0b5h,000h,005h,035h,000h,0c0h,0c5h			; tile 0Ch
	defb 000h,030h,0f0h,000h,00fh,03fh,000h,0c0h
	defb 0cfh,0c0h,030h,030h,030h,00ch,08fh,00ch
	defb 048h,05fh,000h,040h,050h,000h,008h,05fh			; tile 0Dh
	defb 000h,00bh,00fh,003h,0c8h,0ech,000h,000h
	defb 0efh,000h,000h,000h,000h,01fh,01fh,01fh
	defb 005h,0f5h,000h,00dh,00dh,008h,000h,0f5h			; tile 0Eh
	defb 000h,0e4h,0f4h,0e4h,001h,013h,000h,000h
	defb 0f3h,000h,004h,004h,004h,0fch,0ffh,0fch
	defb 041h,055h,001h,041h,051h,001h,001h,047h			; tile 0Fh
	defb 001h,000h,01eh,000h,0e0h,0feh,000h,003h
	defb 0fbh,003h,00ch,00ch,00ch,030h,030h,030h
; 916Bh. 12 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_0ef:
	defb 070h,000h,08fh,0ffh,000h,03ch,07fh,000h			; tile 00h
	defb 0f0h,07fh,000h,0c3h,0ffh,000h,00fh,0ffh
	defb 000h,03ch,07fh,000h,0f0h,07fh,000h,0c3h
	defb 0f0h,000h,00fh,0ffh,000h,03ch,0ffh,000h			; tile 01h
	defb 0f0h,0ffh,000h,0c3h,0ffh,000h,00fh,0ffh
	defb 000h,03ch,0ffh,000h,0f0h,0ffh,000h,0c3h
	defb 0f1h,000h,00fh,0feh,001h,03dh,0feh,001h			; tile 02h
	defb 0f1h,0ffh,001h,0c3h,0ffh,001h,00fh,0feh
	defb 001h,03dh,0feh,001h,0f1h,0ffh,001h,0c3h
	defb 0ffh,000h,00fh,0ffh,000h,03ch,07fh,000h			; tile 03h
	defb 0f0h,07fh,000h,0c3h,0ffh,000h,00fh,0ffh
	defb 000h,03ch,07fh,000h,0f0h,07fh,000h,0c3h
	defb 0ffh,000h,00fh,0ffh,000h,03ch,0ffh,000h			; tile 04h
	defb 0f0h,0ffh,000h,0c3h,0ffh,000h,00fh,0ffh
	defb 000h,03ch,0ffh,000h,0f0h,0ffh,000h,0c3h
	defb 0ffh,001h,00fh,0feh,001h,03dh,0feh,001h			; tile 05h
	defb 0f1h,0ffh,001h,0c3h,0ffh,001h,00fh,0feh
	defb 001h,03dh,0feh,001h,0f1h,0ffh,001h,0c3h
	defb 0ffh,000h,00fh,0ffh,000h,03ch,07fh,000h			; tile 06h
	defb 0f0h,07fh,000h,0c3h,0ffh,000h,00fh,03ch
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,000h,00fh,0ffh,000h,03ch,0ffh,000h			; tile 07h
	defb 0f0h,0ffh,000h,0c3h,0ffh,000h,00fh,03ch
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,001h,00fh,0feh,001h,03dh,0feh,001h			; tile 08h
	defb 0f1h,0ffh,001h,0c3h,0ffh,001h,00fh,03ch
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh
	defb 0ffh,01fh,0ffh,0ffh,01fh,0ffh,0ffh,01fh			; tile 09h
	defb 0ffh,0ffh,01fh,0ffh,0feh,01eh,0feh,0fdh
	defb 01dh,0fdh,0fah,01ah,0fah,0f0h,070h,0f0h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 0Ah
	defb 0ffh,0ffh,0ffh,0ffh,0aah,0aah,0aah,055h
	defb 055h,055h,000h,000h,000h,000h,000h,000h
	defb 0ffh,0f8h,0ffh,0ffh,0f8h,0ffh,0ffh,0f8h			; tile 0Bh
	defb 0ffh,0ffh,0f8h,0ffh,0afh,0a8h,0afh,05fh
	defb 058h,05fh,007h,000h,007h,007h,003h,007h
; 928Bh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_0fc:
	defb 084h,07ch,080h,07fh,080h,07fh,0ffh,0ffh			; tile 00h
	defb 084h,07ch,080h,07fh,080h,07fh,0ffh,0ffh
	defb 020h,03fh,000h,0ffh,000h,0ffh,0ffh,0ffh			; tile 01h
	defb 020h,03fh,000h,0ffh,000h,0ffh,0ffh,0ffh
	defb 080h,07fh,0ffh,0ffh,084h,07ch,080h,07fh			; tile 02h
	defb 080h,07fh,0ffh,0ffh,084h,07ch,080h,07fh
	defb 000h,0ffh,0ffh,0ffh,020h,03fh,000h,0ffh			; tile 03h
	defb 000h,0ffh,0ffh,0ffh,020h,03fh,000h,0ffh
; 92CBh. 24 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_201:
	defb 003h,000h,003h,000h,003h,000h,003h,000h			; tile 00h
	defb 003h,000h,0ffh,000h,000h,000h,03fh,040h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 000h,000h,003h,000h,003h,003h,000h,000h			; tile 03h
	defb 000h,000h,0ffh,000h,0ffh,000h,0fch,003h
	defb 083h,080h,083h,080h,083h,080h,083h,080h			; tile 04h
	defb 083h,080h,083h,080h,083h,080h,09ch,09ch
	defb 093h,090h,093h,090h,09ch,093h,083h,080h			; tile 05h
	defb 09ch,09ch,093h,090h,093h,090h,09ch,093h
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 06h
	defb 080h,080h,083h,080h,080h,0bfh,090h,0b0h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 07h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 08h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h
	defb 002h,0fch,002h,0fch,002h,0fch,002h,0fch			; tile 09h
	defb 002h,0fch,002h,0fch,002h,0fch,002h,00ch
	defb 083h,080h,083h,080h,083h,080h,083h,080h			; tile 0Ah
	defb 083h,080h,083h,080h,083h,080h,083h,080h
	defb 083h,080h,083h,080h,083h,080h,083h,080h			; tile 0Bh
	defb 083h,080h,0b3h,080h,0b3h,0b0h,083h,080h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 0Ch
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 002h,0fch,002h,0fch,002h,0fch,002h,0fch			; tile 0Dh
	defb 002h,0fch,002h,0fch,002h,0fch,002h,0fch
	defb 000h,000h,080h,000h,040h,080h,020h,0c0h			; tile 0Eh
	defb 010h,0e0h,00fh,0f0h,007h,0f8h,003h,0fch
	defb 000h,0ffh,080h,07fh,0c0h,03fh,060h,01fh			; tile 0Fh
	defb 0b0h,08fh,098h,087h,08ch,083h,086h,081h
	defb 080h,000h,040h,080h,020h,0c0h,010h,0e0h			; tile 10h
	defb 008h,0f0h,007h,0f8h,003h,0fch,001h,0feh
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 11h
	defb 000h,0ffh,0ffh,000h,000h,001h,0fch,001h
	defb 08ch,08ch,08ch,083h,083h,080h,08dh,08ch			; tile 12h
	defb 085h,082h,08dh,08ch,085h,082h,083h,080h
	defb 09fh,0afh,094h,0a6h,095h,0a1h,091h,0a3h			; tile 13h
	defb 094h,0a5h,094h,0a6h,095h,0a1h,091h,0a3h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 14h
	defb 000h,000h,0ffh,000h,0c0h,000h,0dfh,000h
	defb 07fh,07fh,03fh,03fh,000h,000h,000h,000h			; tile 15h
	defb 000h,000h,0ffh,000h,000h,000h,0ffh,000h
	defb 0ffh,0ffh,0feh,0feh,000h,000h,000h,000h			; tile 16h
	defb 000h,000h,0ffh,000h,000h,000h,0ffh,000h
	defb 083h,080h,083h,080h,083h,080h,083h,080h			; tile 17h
	defb 08dh,08ch,085h,082h,08dh,08ch,085h,082h
; 944Bh. 17 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_219:
	defb 004h,005h,0fch,0fdh,004h,005h,0fch,0fdh			; tile 00h
	defb 004h,005h,0fch,0fdh,004h,005h,0fch,0fdh
	defb 000h,040h,03fh,07fh,000h,040h,03fh,07fh			; tile 01h
	defb 000h,040h,03fh,07fh,000h,040h,03fh,07fh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,0ffh,000h,0ffh,0f0h,00fh,010h
	defb 0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh			; tile 03h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh
	defb 0eeh,0fch,0eeh,0fch,00eh,0fch,0feh,0fch			; tile 04h
	defb 00eh,00ch,0eeh,0fch,0eeh,0fch,00eh,0fch
	defb 03fh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 05h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,067h,0ffh			; tile 06h
	defb 020h,003h,0ffh,010h,0ffh,0ffh,0ffh,0ffh
	defb 0feh,0fch,0feh,0fch,0feh,0fch,022h,0fch			; tile 07h
	defb 000h,000h,0fch,0f8h,0feh,0fch,0feh,0fch
	defb 0ffh,0ffh,030h,0ffh,0f7h,0beh,0f7h,0beh			; tile 08h
	defb 0f7h,0b8h,0ffh,0bfh,0f1h,0beh,0f7h,0beh
	defb 0ffh,0ffh,030h,0ffh,0f7h,0bfh,0f7h,0bfh			; tile 09h
	defb 0f7h,03fh,0f7h,0ffh,037h,0ffh,0f7h,0bfh
	defb 02eh,01ch,02eh,0dch,0eeh,0dch,0eeh,0dch			; tile 0Ah
	defb 0eeh,05ch,06eh,05ch,06eh,05ch,0eeh,0dch
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0feh,0ffh			; tile 0Bh
	defb 0feh,07fh,07fh,03fh,07eh,03eh,0ffh,03fh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 0Ch
	defb 0ffh,0ffh,03ch,0ffh,03ch,03ch,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 0Dh
	defb 0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 0Eh
	defb 0ffh,0ffh,0ffh,0ffh,00fh,0ffh,00fh,017h
	defb 0feh,0fch,0feh,0fch,0feh,0fch,0feh,0fch			; tile 0Fh
	defb 0feh,0fch,0f2h,0fch,0f2h,0f0h,0feh,0fch
	defb 0cfh,0dfh,0cch,0dfh,0cdh,0dfh,0cdh,0dfh			; tile 10h
	defb 0cdh,0deh,0cfh,0dfh,0cch,0dfh,0cdh,0dfh
; 955Bh. 24 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_22a:
	defb 094h,0a4h,001h,094h,0a6h,000h,095h,0a1h			; tile 00h
	defb 000h,080h,0bch,003h,0bch,083h,000h,080h
	defb 080h,000h,083h,080h,000h,083h,080h,000h
	defb 048h,067h,010h,048h,066h,090h,008h,026h			; tile 01h
	defb 050h,008h,006h,0f0h,008h,0f6h,000h,000h
	defb 006h,000h,000h,0feh,000h,000h,0feh,000h
	defb 003h,000h,000h,003h,000h,000h,003h,000h			; tile 02h
	defb 000h,003h,000h,000h,003h,000h,000h,0ffh
	defb 000h,000h,0c0h,03fh,000h,0d0h,010h,020h
	defb 0e2h,00ch,010h,002h,00ch,0f0h,002h,0fch			; tile 03h
	defb 000h,0e2h,0dch,000h,002h,09ch,060h,0e2h
	defb 0dch,000h,002h,09ch,060h,002h,0fch,000h
	defb 003h,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 04h
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h
	defb 0fch,003h,003h,0ffh,000h,000h,0ffh,000h
	defb 020h,0c9h,014h,020h,0c9h,014h,022h,0cdh			; tile 05h
	defb 010h,022h,0cbh,014h,022h,0c9h,014h,020h
	defb 0cdh,012h,020h,0cdh,012h,020h,0cdh,012h
	defb 001h,001h,000h,003h,001h,000h,006h,002h			; tile 06h
	defb 000h,006h,002h,000h,002h,002h,000h,0fch
	defb 002h,000h,01dh,002h,000h,0c9h,014h,000h
	defb 000h,0f9h,004h,002h,0ffh,000h,002h,0f9h			; tile 07h
	defb 004h,002h,0f9h,004h,000h,0fdh,002h,000h
	defb 0fdh,002h,000h,0fdh,000h,002h,0fbh,004h
	defb 083h,080h,000h,083h,080h,000h,083h,080h			; tile 08h
	defb 000h,083h,080h,000h,083h,080h,000h,083h
	defb 080h,000h,080h,0bch,003h,090h,0b0h,000h
	defb 0c8h,0e7h,010h,008h,027h,090h,008h,027h			; tile 09h
	defb 050h,008h,027h,090h,048h,067h,010h,048h
	defb 067h,090h,008h,027h,050h,008h,027h,090h
	defb 042h,068h,010h,042h,068h,090h,002h,028h			; tile 0Ah
	defb 050h,002h,008h,0f0h,002h,0f8h,000h,002h
	defb 000h,000h,002h,0fch,000h,002h,0fch,000h
	defb 044h,044h,011h,044h,044h,0aah,011h,011h			; tile 0Bh
	defb 044h,000h,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 014h,0c4h,021h,014h,0c4h,022h,011h,0c1h			; tile 0Ch
	defb 024h,000h,0c0h,03fh,000h,0ffh,000h,000h
	defb 0e0h,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 01fh,0cfh,020h,014h,0c4h,022h,011h,0c1h			; tile 0Dh
	defb 024h,011h,0c1h,022h,014h,0c4h,021h,014h
	defb 0c4h,022h,011h,0c1h,024h,011h,0c1h,022h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 0Eh
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh
	defb 000h,000h,0c0h,03fh,000h,0d0h,010h,020h
	defb 0ffh,0ffh,000h,044h,044h,0aah,011h,011h			; tile 0Fh
	defb 044h,011h,011h,0aah,044h,044h,011h,044h
	defb 044h,0aah,011h,011h,044h,011h,011h,0aah
	defb 0c2h,0e8h,010h,002h,028h,090h,002h,028h			; tile 10h
	defb 050h,002h,028h,090h,042h,068h,010h,042h
	defb 068h,090h,002h,028h,050h,002h,028h,090h
	defb 001h,001h,000h,001h,001h,000h,001h,001h			; tile 11h
	defb 000h,001h,001h,000h,001h,001h,000h,0feh
	defb 000h,000h,00eh,0f0h,000h,00eh,000h,010h
	defb 001h,0fdh,000h,002h,0f9h,004h,000h,0fch			; tile 12h
	defb 002h,000h,0fch,002h,000h,0fch,002h,000h
	defb 0feh,000h,001h,0fch,002h,001h,0fch,000h
	defb 003h,001h,000h,003h,001h,000h,006h,002h			; tile 13h
	defb 000h,006h,002h,000h,002h,002h,000h,0fch
	defb 002h,000h,0fdh,002h,000h,0f9h,004h,000h
	defb 08ch,08ch,000h,08ch,08bh,000h,08fh,088h			; tile 14h
	defb 000h,08eh,088h,001h,08eh,088h,001h,08eh
	defb 089h,000h,08fh,089h,000h,08fh,088h,000h
	defb 002h,0fch,000h,002h,0fch,000h,002h,0fch			; tile 15h
	defb 000h,002h,0fch,000h,0e2h,0dch,000h,002h
	defb 09ch,060h,0e2h,0dch,000h,002h,09ch,060h
	defb 083h,080h,000h,083h,080h,000h,0c3h,0c0h			; tile 16h
	defb 000h,0c0h,09bh,000h,0fch,0dch,000h,0e3h
	defb 0e0h,000h,083h,080h,000h,083h,080h,000h
	defb 002h,0fch,000h,002h,0fch,000h,002h,0fch			; tile 17h
	defb 000h,002h,0fch,000h,002h,0fch,000h,002h
	defb 0fch,000h,002h,00ch,0f0h,00ah,004h,010h
; 979Bh. 11 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_250:
	defb 0ffh,07fh,0bfh,0bfh,03fh,03fh,03fh,03fh			; tile 00h
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh
	defb 03fh,03fh,03fh,03fh,0ffh,0ffh,03fh,03fh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 097h,068h,0ffh,0ffh,054h,054h,097h,068h			; tile 02h
	defb 0ffh,0ffh,054h,054h,054h,054h,0ffh,0ffh
	defb 0f8h,010h,0f8h,0f0h,058h,050h,0f8h,010h			; tile 03h
	defb 0f8h,0f0h,070h,000h,000h,000h,0ffh,0ffh
	defb 0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh			; tile 04h
	defb 003h,002h,003h,002h,003h,002h,0ffh,0ffh
	defb 0f8h,0f8h,0f8h,0f8h,0ffh,0ffh,0fch,0fch			; tile 05h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0bfh,000h,0ffh,07fh,000h,000h,007h,000h			; tile 06h
	defb 0ffh,007h,0f8h,0f8h,000h,000h,0ffh,0ffh
	defb 004h,006h,004h,006h,0fdh,0fdh,006h,004h			; tile 07h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,000h			; tile 08h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 01fh,01fh,01fh,01fh,0ffh,0ffh,03fh,03fh			; tile 09h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 089h,08eh,08fh,08fh,089h,08eh,08fh,08fh			; tile 0Ah
	defb 08eh,08ch,08eh,080h,080h,080h,0ffh,0ffh
; 984Bh. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_25b:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0fch,0ffh,0f9h,0fah,0f9h,0fah,0f9h,0fah
	defb 000h,0ffh,03fh,0bfh,050h,090h,050h,090h			; tile 01h
	defb 050h,090h,050h,090h,050h,090h,050h,090h
	defb 050h,090h,050h,090h,05fh,09fh,050h,090h			; tile 02h
	defb 05fh,09fh,05fh,09fh,05fh,09fh,05fh,09fh
	defb 0f9h,0fah,0f9h,0fah,0f9h,0fah,0f9h,0fah			; tile 03h
	defb 001h,0feh,000h,000h,000h,000h,058h,050h
	defb 0f9h,0fah,0f9h,0fah,0f9h,0fah,0f9h,0fah			; tile 04h
	defb 0f9h,0fah,0f9h,0fah,0f9h,0fah,0f9h,0fah
	defb 0ffh,0fch,0f9h,0fah,0f9h,0fah,0f9h,0fah			; tile 05h
	defb 0f9h,0fah,0f9h,0fah,0f9h,0fah,0f9h,0fah
; 98ABh. 27 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_261:
	defb 000h,004h,0fbh,0ffh,0ffh,000h,006h,004h			; tile 00h
	defb 000h,004h,006h,000h,004h,006h,000h,004h
	defb 006h,000h,004h,006h,000h,004h,006h,000h
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0afh,011h,000h,07fh,0feh,000h,0afh,010h			; tile 02h
	defb 000h,07fh,0ffh,000h,0afh,010h,000h,0ffh
	defb 0ffh,000h,0e1h,0e1h,000h,0ffh,0ffh,000h
	defb 001h,001h,0beh,001h,0bfh,000h,0b5h,001h			; tile 03h
	defb 002h,049h,049h,002h,0b7h,0b5h,048h,0ffh
	defb 0b5h,000h,04bh,049h,000h,0ffh,003h,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 04h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 09fh,01fh,000h,05fh,01fh,080h,05fh,01fh			; tile 05h
	defb 080h,05fh,01fh,080h,05fh,01fh,080h,05fh
	defb 01fh,080h,05fh,01fh,080h,05fh,01fh,080h
	defb 05fh,01fh,080h,05fh,01fh,080h,05fh,01fh			; tile 06h
	defb 080h,05fh,01fh,080h,05fh,01fh,080h,05fh
	defb 01fh,080h,05fh,01fh,080h,05fh,01fh,080h
	defb 001h,000h,002h,001h,000h,002h,0f9h,0f8h			; tile 07h
	defb 002h,001h,000h,002h,0f9h,0f8h,002h,0f9h
	defb 0f8h,002h,0f9h,0f8h,002h,0f9h,0f8h,002h
	defb 001h,000h,0feh,0fdh,0fch,002h,001h,000h			; tile 08h
	defb 002h,001h,000h,002h,001h,000h,002h,001h
	defb 000h,002h,001h,000h,002h,001h,000h,002h
	defb 07fh,030h,000h,08fh,08fh,000h,030h,000h			; tile 09h
	defb 040h,0ffh,030h,000h,08fh,08fh,000h,070h
	defb 070h,000h,000h,000h,000h,0ffh,0ffh,000h
	defb 05fh,01fh,080h,05fh,01fh,080h,05fh,01fh			; tile 0Ah
	defb 080h,05fh,01fh,080h,000h,000h,0ffh,000h
	defb 000h,000h,00eh,00ch,000h,00eh,00eh,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Bh
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 000h,000h,060h,060h,000h,030h,000h,040h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Ch
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 000h,000h,000h,000h,000h,054h,054h,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Dh
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 000h,000h,000h,000h,000h,058h,050h,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 0Eh
	defb 000h,0ffh,0ffh,000h,07fh,03fh,080h,05fh
	defb 01fh,080h,05fh,01fh,080h,05fh,01fh,080h
	defb 000h,000h,07dh,080h,07dh,000h,02dh,000h			; tile 0Fh
	defb 040h,092h,012h,040h,02fh,06dh,010h,03dh
	defb 06dh,002h,012h,052h,000h,0ffh,0c0h,000h
	defb 0ffh,000h,000h,0feh,0feh,001h,0ffh,000h			; tile 10h
	defb 000h,0feh,0feh,001h,09fh,080h,000h,07eh
	defb 07eh,000h,000h,000h,000h,0ffh,0ffh,000h
	defb 009h,00eh,000h,00fh,00fh,000h,009h,00eh			; tile 11h
	defb 000h,00fh,00fh,000h,00eh,00ch,000h,00eh
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 12h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 000h,000h,00eh,00ch,000h,00eh,00eh,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 13h
	defb 000h,0ffh,0ffh,000h,000h,002h,0fdh,003h
	defb 002h,000h,003h,002h,000h,003h,002h,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 14h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,001h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 15h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,007h
	defb 000h,000h,074h,000h,000h,080h,005h,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 16h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,0e0h
	defb 000h,000h,02eh,000h,000h,000h,0a0h,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 17h
	defb 000h,0ffh,0ffh,000h,000h,001h,0feh,001h
	defb 001h,000h,001h,001h,000h,001h,081h,000h
	defb 0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 18h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 000h,000h,07eh,002h,000h,0fch,03ch,000h
	defb 0f8h,0f8h,003h,0fbh,0fbh,000h,0f8h,0f8h			; tile 19h
	defb 000h,0f8h,0f8h,000h,0f8h,0f8h,000h,0f8h
	defb 0f8h,000h,0f8h,0f8h,000h,0f8h,0f8h,000h
	defb 01fh,01fh,0c0h,0dfh,0dfh,000h,01fh,01fh			; tile 1Ah
	defb 000h,01fh,01fh,000h,01fh,01fh,000h,01fh
	defb 01fh,000h,01fh,01fh,000h,01fh,01fh,000h
; 9B33h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_301:
	defb 07fh,080h,0c0h,000h,0c0h,000h,0ffh,0ffh			; tile 00h
	defb 01fh,0e0h,0f0h,000h,0f0h,000h,0ffh,0ffh
	defb 0c0h,03fh,01fh,000h,01fh,000h,0ffh,0ffh			; tile 01h
	defb 0f0h,00fh,007h,000h,007h,000h,0ffh,0ffh
	defb 000h,0ffh,0ffh,000h,0ffh,000h,0ffh,0ffh			; tile 02h
	defb 000h,0ffh,0ffh,000h,0ffh,000h,0ffh,0ffh
; 9B63h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_304:
	defb 0fch,003h,003h,000h,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh
	defb 001h,0ffh,0ffh,001h,0ffh,0ffh,0ffh,0ffh			; tile 02h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh
; 9B93h. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_307:
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0fch,003h,0f8h,0f8h,0f8h,0f8h,0ffh,0ffh
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,0ffh
	defb 0fch,003h,0f8h,0f8h,0f8h,0f8h,0ffh,0ffh			; tile 02h
	defb 0fch,003h,0f8h,0f8h,0f8h,0f8h,0ffh,0ffh
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,0ffh			; tile 03h
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,0ffh
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 04h
	defb 000h,0feh,000h,000h,000h,000h,0ffh,0ffh
	defb 000h,0feh,000h,000h,000h,000h,0ffh,0ffh			; tile 05h
	defb 000h,0feh,000h,000h,000h,000h,0ffh,0ffh
; 9BF3h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_30d:
	defb 0ebh,038h,028h,028h,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
	defb 0d7h,01ch,014h,014h,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,000h
; 9C13h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_30f:
	defb 0ffh,000h,000h,000h,000h,000h,040h,000h			; tile 00h
	defb 000h,0ffh,0ffh,000h,08fh,050h,020h,078h
	defb 000h,000h,07ch,000h,000h,0ffh,0ffh,000h
	defb 080h,043h,03ch,07fh,000h,000h,07fh,000h			; tile 01h
	defb 000h,0ffh,0ffh,000h,080h,043h,03ch,07fh
	defb 000h,000h,07fh,000h,000h,0ffh,0ffh,000h
	defb 080h,043h,03ch,07fh,000h,000h,03fh,000h			; tile 02h
	defb 000h,0ffh,0ffh,000h,0f0h,00bh,000h,007h
	defb 000h,000h,003h,000h,000h,0ffh,0ffh,000h
; 9C5Bh. 5 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_exterior_320:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0fch			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,03fh			; tile 02h
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch			; tile 03h
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh			; tile 04h
; 9C83h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_exterior_325:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,0ffh,080h,080h,080h,080h,080h,080h			; tile 02h
; 9C9Bh. 43 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_328:
	defb 0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c0h			; tile 00h
	defb 0a0h,0e0h,0a6h,0e1h,0a0h,0e1h,0e0h,0a7h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,000h,000h,000h,000h,018h,009h
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh
	defb 0ffh,0ffh,0fdh,001h,000h,001h,000h,001h			; tile 04h
	defb 000h,001h,000h,001h,000h,001h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,000h,080h,000h,080h,000h			; tile 05h
	defb 080h,000h,080h,000h,080h,000h,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 06h
	defb 000h,000h,000h,000h,000h,000h,098h,008h
	defb 0ffh,0ffh,0fbh,007h,003h,007h,003h,007h			; tile 07h
	defb 007h,00dh,0c7h,02dh,007h,02dh,007h,0edh
	defb 0d0h,0b0h,0d0h,0b0h,0d0h,0b0h,0d0h,0b0h			; tile 08h
	defb 0c8h,098h,0c8h,098h,0c8h,098h,0c8h,098h
	defb 000h,019h,000h,001h,000h,001h,000h,001h			; tile 09h
	defb 018h,009h,000h,019h,000h,001h,000h,001h
	defb 0ffh,0ffh,0ffh,080h,080h,0ffh,0ffh,0ffh			; tile 0Ah
	defb 0ffh,080h,080h,0ffh,0ffh,0ffh,000h,000h
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh			; tile 0Bh
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,000h,000h
	defb 0ffh,0ffh,0fdh,003h,001h,0ffh,0ffh,0ffh			; tile 0Ch
	defb 0fdh,003h,001h,0ffh,0ffh,0ffh,000h,000h
	defb 080h,018h,080h,000h,080h,000h,080h,000h			; tile 0Dh
	defb 098h,008h,080h,018h,080h,000h,080h,000h
	defb 00fh,019h,00fh,019h,00fh,019h,00fh,019h			; tile 0Eh
	defb 01bh,031h,01bh,031h,01bh,031h,01bh,031h
	defb 0c4h,08ch,0c4h,08ch,0c4h,08ch,0c4h,08ch			; tile 0Fh
	defb 0c2h,086h,0c2h,086h,0c2h,086h,0c2h,086h
	defb 000h,001h,018h,009h,000h,018h,000h,000h			; tile 10h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,0feh,000h,000h,001h,000h,001h			; tile 11h
	defb 000h,001h,000h,001h,000h,001h,000h,001h
	defb 080h,000h,098h,008h,000h,018h,000h,000h			; tile 12h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 033h,061h,033h,061h,033h,061h,033h,061h			; tile 13h
	defb 063h,0c1h,063h,0c1h,063h,0c1h,063h,0c1h
	defb 0c1h,083h,0c1h,083h,0c1h,083h,0c1h,083h			; tile 14h
	defb 0c0h,081h,0c0h,081h,0c0h,081h,0c0h,081h
	defb 000h,000h,000h,000h,018h,004h,000h,004h			; tile 15h
	defb 080h,09ch,080h,080h,080h,0ffh,0ffh,0ffh
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 16h
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 000h,001h,000h,001h,000h,001h,000h,001h			; tile 17h
	defb 000h,001h,000h,001h,000h,0ffh,0ffh,0ffh
	defb 080h,000h,080h,000h,080h,000h,080h,000h			; tile 18h
	defb 080h,000h,080h,000h,000h,0ffh,0ffh,0ffh
	defb 000h,001h,000h,001h,030h,009h,000h,009h			; tile 19h
	defb 001h,03bh,001h,003h,001h,0ffh,0ffh,0ffh
	defb 0c3h,081h,0c3h,081h,0c3h,081h,0c3h,081h			; tile 1Ah
	defb 083h,081h,083h,081h,083h,081h,083h,081h
	defb 0c1h,081h,0c1h,081h,0c1h,081h,0c1h,081h			; tile 1Bh
	defb 0c1h,081h,0c1h,081h,0c1h,081h,0c1h,081h
	defb 083h,081h,083h,081h,083h,081h,083h,081h			; tile 1Ch
	defb 083h,081h,083h,081h,083h,081h,083h,081h
	defb 081h,081h,091h,081h,0c1h,0d9h,0c1h,0c1h			; tile 1Dh
	defb 0e1h,0e1h,0e5h,0e1h,0b1h,095h,0b1h,091h
	defb 083h,081h,08bh,081h,083h,09bh,083h,083h			; tile 1Eh
	defb 087h,087h,0a7h,087h,08dh,0a9h,08dh,089h
	defb 0a9h,089h,0a9h,089h,0a5h,085h,0a5h,085h			; tile 1Fh
	defb 0a3h,083h,0f3h,0e3h,0f1h,0e1h,0f9h,0f1h
	defb 095h,091h,095h,091h,0a5h,0a1h,0a5h,0a1h			; tile 20h
	defb 0c5h,0c1h,0cfh,0c7h,08fh,087h,09fh,08fh
	defb 01fh,00fh,039h,019h,039h,019h,03dh,039h			; tile 21h
	defb 03dh,039h,02dh,029h,02dh,029h,03dh,029h
	defb 03dh,029h,03dh,029h,03dh,029h,03dh,029h			; tile 22h
	defb 03dh,029h,03dh,029h,03dh,029h,03dh,029h
	defb 039h,029h,03bh,02bh,02fh,02fh,02dh,029h			; tile 23h
	defb 035h,031h,025h,021h,005h,001h,005h,001h
	defb 005h,001h,009h,007h,013h,00fh,027h,01fh			; tile 24h
	defb 04fh,03fh,09fh,07fh,03fh,0f1h,077h,0e1h
	defb 0e7h,0c1h,0cfh,08fh,091h,01fh,025h,031h			; tile 25h
	defb 045h,061h,085h,0c1h,015h,081h,005h,011h
	defb 0a0h,085h,0a0h,081h,0a8h,081h,0a0h,089h			; tile 26h
	defb 0a0h,081h,0a0h,081h,0a8h,081h,0a0h,089h
	defb 005h,001h,005h,001h,015h,001h,005h,011h			; tile 27h
	defb 005h,001h,005h,001h,015h,001h,005h,011h
	defb 0a0h,081h,0a0h,081h,0a8h,081h,0a0h,089h			; tile 28h
	defb 0a0h,081h,0a0h,081h,0a8h,081h,0a0h,089h
	defb 0a0h,081h,0a0h,083h,0a1h,085h,0a1h,08bh			; tile 29h
	defb 083h,097h,087h,0efh,000h,000h,0ffh,000h
	defb 005h,081h,005h,041h,085h,0a1h,085h,0d1h			; tile 2Ah
	defb 0c5h,0e9h,0e1h,0f7h,000h,000h,0ffh,000h
; 9F4Bh. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_353:
	defb 0f8h,0f0h,000h,09ch,0f8h,000h,0bch,098h			; tile 00h
	defb 000h,0bch,09ch,000h,0bch,09ch,020h,0b4h
	defb 09ch,020h,0bch,094h,020h,0bch,094h,020h
	defb 0bch,094h,028h,0bch,094h,028h,0bch,094h			; tile 01h
	defb 028h,0bch,094h,028h,0bch,094h,028h,0bch
	defb 094h,028h,0bch,094h,028h,0bch,094h,028h
	defb 0bch,0d4h,008h,09ch,0f4h,008h,0fch,0f4h			; tile 02h
	defb 000h,0b4h,09ch,020h,0ach,08ch,000h,0a4h
	defb 084h,000h,0a0h,080h,000h,0a0h,080h,000h
	defb 0a0h,080h,000h,090h,0e0h,000h,088h,0f0h			; tile 03h
	defb 000h,0c4h,0f8h,000h,0e2h,0fch,000h,0f1h
	defb 0feh,000h,0f8h,08fh,020h,08ch,087h,000h
	defb 087h,083h,000h,083h,0f1h,000h,081h,0f9h			; tile 04h
	defb 000h,0a0h,08dh,000h,0a0h,087h,000h,0ach
	defb 083h,00ch,0ach,081h,000h,0a2h,08dh,000h
; 9FC3h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_exterior_381:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,0ffh,07fh,03fh,000h,000h,000h,000h			; tile 01h
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,000h			; tile 02h
; 9FDBh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_zanzibar_exterior_384:
	defb 010h,010h,010h,010h,010h,010h,010h,010h			; tile 00h
	defb 080h,080h,080h,080h,080h,080h,080h,080h			; tile 01h
; 9FEBh. 24 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_386:
	defb 000h,000h,0ffh,000h,0ffh,0ffh,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,0e7h,0e7h,067h,067h,027h,027h			; tile 01h
	defb 010h,000h,010h,000h,010h,000h,010h,000h
	defb 0f0h,0f0h,0ffh,0f0h,0ffh,0ffh,0f0h,0f0h			; tile 02h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,03fh,03fh,03fh,03fh,03fh,03fh			; tile 03h
	defb 080h,000h,080h,000h,080h,000h,080h,000h
	defb 000h,000h,03fh,03fh,03fh,03fh,03fh,03fh			; tile 04h
	defb 09fh,000h,09bh,002h,09fh,000h,09bh,002h
	defb 07fh,070h,0ffh,0ffh,0f0h,0f0h,0f0h,0f0h			; tile 05h
	defb 09fh,000h,09bh,002h,09fh,000h,09bh,002h
	defb 030h,030h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h			; tile 06h
	defb 01fh,000h,01bh,002h,01fh,000h,01bh,002h
	defb 0ffh,0f0h,0ffh,0ffh,0f0h,0f0h,0f0h,0f0h			; tile 07h
	defb 01fh,000h,01bh,002h,01fh,000h,01bh,002h
	defb 0ffh,000h,0ffh,0ffh,000h,000h,000h,000h			; tile 08h
	defb 0feh,000h,06eh,048h,0feh,000h,06eh,048h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 09h
	defb 0feh,000h,06eh,048h,0feh,000h,06eh,048h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 0Ah
	defb 0feh,000h,06eh,048h,0feh,000h,06eh,048h
	defb 09fh,000h,09bh,002h,09fh,000h,09bh,002h			; tile 0Bh
	defb 09fh,000h,09bh,002h,09fh,000h,080h,000h
	defb 01fh,000h,01bh,002h,01fh,000h,01bh,002h			; tile 0Ch
	defb 01fh,000h,01bh,002h,01fh,000h,000h,000h
	defb 0feh,000h,06eh,048h,0feh,000h,06eh,048h			; tile 0Dh
	defb 0feh,000h,06eh,048h,0feh,000h,000h,000h
	defb 070h,0b0h,070h,0b0h,070h,0b0h,070h,0b0h			; tile 0Eh
	defb 070h,0b0h,070h,0b0h,070h,0b0h,070h,0b0h
	defb 060h,0a0h,070h,0b0h,070h,0b0h,070h,0b0h			; tile 0Fh
	defb 070h,0b0h,070h,0b0h,070h,0b0h,070h,0b0h
	defb 040h,080h,060h,0a0h,070h,0b0h,070h,0b0h			; tile 10h
	defb 070h,0b0h,070h,0b0h,070h,0b0h,070h,0b0h
	defb 040h,080h,07fh,0a0h,07fh,0bfh,070h,0b0h			; tile 11h
	defb 070h,0b0h,070h,0b0h,070h,0b0h,070h,0b0h
	defb 060h,0a0h,07fh,0b0h,07fh,0bfh,070h,0b0h			; tile 12h
	defb 070h,0b0h,070h,0b0h,070h,0b0h,070h,0b0h
	defb 040h,080h,07fh,0bfh,07fh,0bfh,07fh,0bfh			; tile 13h
	defb 070h,0b0h,070h,0b0h,070h,0b0h,070h,0b0h
	defb 070h,0b0h,0bfh,030h,0bfh,03fh,0b0h,030h			; tile 14h
	defb 0b0h,030h,0b0h,030h,0b0h,030h,0b0h,030h
	defb 070h,0b0h,0b0h,030h,0b0h,030h,0b0h,030h			; tile 15h
	defb 0b0h,030h,0b0h,030h,0b0h,030h,0b0h,030h
	defb 030h,0b0h,0b0h,030h,0b0h,030h,0b0h,030h			; tile 16h
	defb 0b0h,030h,0b0h,030h,0b0h,030h,0b0h,030h
	defb 040h,080h,040h,080h,040h,080h,040h,080h			; tile 17h
	defb 040h,080h,040h,080h,040h,080h,040h,080h
; A16Bh. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_3a0:
	defb 000h,0ffh,000h,080h,000h,080h,000h,080h			; tile 00h
	defb 000h,080h,000h,080h,000h,080h,000h,080h
	defb 000h,0ffh,000h,080h,080h,000h,080h,000h			; tile 01h
	defb 080h,000h,080h,000h,080h,000h,080h,000h
	defb 000h,0ffh,080h,000h,080h,000h,080h,000h			; tile 02h
	defb 080h,000h,080h,000h,080h,000h,080h,000h
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h			; tile 04h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,0ffh,080h,010h,090h,000h,090h,000h			; tile 05h
	defb 090h,000h,090h,000h,090h,000h,090h,000h
	defb 000h,0ffh,080h,000h,080h,000h,080h,000h			; tile 06h
	defb 080h,000h,080h,000h,080h,000h,080h,000h
	defb 000h,0ffh,000h,080h,080h,000h,080h,000h			; tile 07h
	defb 080h,000h,080h,000h,080h,000h,080h,000h
; A1EBh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_3a8:
	defb 0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 00h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh
	defb 0bfh,0c0h,03fh,080h,03fh,080h,03fh,080h			; tile 01h
	defb 03fh,080h,03fh,080h,03fh,080h,03fh,080h
	defb 0bfh,0c0h,0bfh,0c0h,0bfh,0c0h,0bfh,0c0h			; tile 02h
	defb 0bfh,0c0h,0bfh,0c0h,0bfh,0c0h,0bfh,0c0h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 03h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
; A22Bh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_3b0:
	defb 0ffh,01fh,0ffh,01fh,0ffh,01fh,0ffh,01fh			; tile 00h
	defb 0ffh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 03fh,000h,0ffh,000h,0feh,001h,0feh,001h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0bfh,080h
; A24Bh. 13 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_zanzibar_exterior_3b2:
	defb 0ffh,0fch,0feh,0fdh,0feh,0fdh,0feh,0fdh			; tile 00h
	defb 0feh,0fdh,0feh,0fdh,0feh,0fdh,0ffh,0ffh
	defb 0ffh,0fch,0feh,0fdh,0feh,0fdh,0feh,0fdh			; tile 01h
	defb 0feh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 02h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,0c0h,0bfh
	defb 0c0h,0bfh,0c1h,0bfh,0c0h,0bfh,0c1h,0bfh			; tile 03h
	defb 0c0h,0bfh,0c1h,0bfh,0c0h,0bfh,0c1h,0bfh
	defb 0c0h,03fh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 04h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,01fh			; tile 05h
	defb 01fh,0ffh,01fh,0ffh,01fh,0ffh,01fh,0ffh
	defb 003h,0e3h,003h,0fbh,003h,0fbh,003h,0fbh			; tile 06h
	defb 003h,0fbh,003h,0fbh,003h,0fbh,01fh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0e0h			; tile 07h
	defb 0e0h,0dfh,0e0h,0dfh,0e0h,0dfh,0fch,0fbh
	defb 0fch,0fbh,0fch,0fbh,0fch,0fbh,0fch,0fbh			; tile 08h
	defb 0fch,0fbh,0fch,0fbh,0fch,0fbh,0fch,0fbh
	defb 0fch,0c3h,0e0h,0dfh,0e0h,0dfh,0e0h,0dfh			; tile 09h
	defb 0e0h,0dfh,0e0h,0dfh,0e0h,0dfh,0fch,0fbh
	defb 0fch,0c3h,0e0h,0dfh,0e0h,0dfh,0e0h,0dfh			; tile 0Ah
	defb 0e0h,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 03fh,03fh,03fh,0bfh,03fh,0bfh,03fh,0bfh			; tile 0Bh
	defb 03fh,0bfh,03fh,0bfh,03fh,0bfh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0feh			; tile 0Ch
	defb 0feh,0fdh,0feh,0fdh,0feh,0fdh,0ffh,0ffh
; A31Bh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_zanzibar_exterior_3bf:
	defb 01fh,0ffh,000h,01fh,07fh,080h,09fh,07fh			; tile 00h
	defb 080h,0dfh,07fh,000h,05fh,0ffh,000h,0dfh
	defb 0ffh,000h,01fh,03fh,000h,01fh,0ffh,000h
; A333h. Tile list: slot 0 of tower_rear. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_slot_0:
	defb 045h,00ah,001h			; 5 tiles, 2 bitplanes, cell 0/1
	defw tiles_tower_rear_001
	defb 048h,00bh,006h			; 8 tiles, 2 bitplanes, cell 0/6
	defw tiles_tower_rear_006
	defb 043h,00bh,00eh			; 3 tiles, 2 bitplanes, cell 0/14
	defw tiles_tower_rear_00e
	defb 08ch,00ah,011h			; 12 tiles, 3 bitplanes, cell 0/17
	defw tiles_tower_rear_011
	defb 045h,01ah,020h			; 5 tiles, 2 bitplanes, cell 1/0
	defw tiles_tower_rear_020
	defb 084h,009h,025h			; 4 tiles, 3 bitplanes, cell 1/5
	defw tiles_tower_rear_025
	defb 003h,008h,030h			; 3 tiles, 1 bitplane, cell 1/16
	defw tiles_tower_rear_030
	defb 04ah,000h,033h			; 10 tiles, 2 bitplanes, cell 1/19
	defw tiles_tower_rear_033
	defb 049h,001h,03dh			; 9 tiles, 2 bitplanes, cell 1/29
	defw tiles_tower_rear_03d
	defb 042h,002h,046h			; 2 tiles, 2 bitplanes, cell 2/6
	defw tiles_tower_rear_046
	defb 041h,00ch,049h			; 1 tiles, 2 bitplanes, cell 2/9
	defw tiles_tower_rear_049
	defb 041h,00dh,04bh			; 1 tiles, 2 bitplanes, cell 2/11
	defw tiles_tower_rear_04b
	defb 084h,001h,04ch			; 4 tiles, 3 bitplanes, cell 2/12
	defw tiles_tower_rear_04c
	defb 086h,003h,050h			; 6 tiles, 3 bitplanes, cell 2/16
	defw tiles_tower_rear_050
	defb 083h,007h,056h			; 3 tiles, 3 bitplanes, cell 2/22
	defw tiles_tower_rear_056
	defb 081h,00ch,059h			; 1 tiles, 3 bitplanes, cell 2/25
	defw tiles_tower_rear_059
	defb 041h,002h,05dh			; 1 tiles, 2 bitplanes, cell 2/29
	defw tiles_tower_rear_05d
	defb 082h,000h,060h			; 2 tiles, 3 bitplanes, cell 3/0
	defw tiles_tower_rear_060
	defb 081h,00bh,048h			; 1 tiles, 3 bitplanes, cell 2/8
	defw tiles_tower_rear_048
	defb 081h,00bh,04ah			; 1 tiles, 3 bitplanes, cell 2/10
	defw tiles_tower_rear_04a
	defb 0ffh
; A398h. Tile list: slot 3 of tower_rear. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_slot_3:
	defb 001h,004h,090h			; 1 tiles, 1 bitplane, cell 4/16
	defw tiles_tower_rear_190
	defb 001h,010h,091h			; 1 tiles, 1 bitplane, cell 4/17
	defw tiles_tower_rear_191
	defb 001h,00fh,092h			; 1 tiles, 1 bitplane, cell 4/18
	defw tiles_tower_rear_192
	defb 042h,00fh,094h			; 2 tiles, 2 bitplanes, cell 4/20
	defw tiles_tower_rear_194
	defb 04dh,004h,096h			; 13 tiles, 2 bitplanes, cell 4/22
	defw tiles_tower_rear_196
	defb 04ah,019h,0a4h			; 10 tiles, 2 bitplanes, cell 5/4
	defw tiles_tower_rear_1a4
	defb 046h,006h,0b0h			; 6 tiles, 2 bitplanes, cell 5/16
	defw tiles_tower_rear_1b0
	defb 041h,010h,0b6h			; 1 tiles, 2 bitplanes, cell 5/22
	defw tiles_tower_rear_1b6
	defb 081h,004h,0b7h			; 1 tiles, 3 bitplanes, cell 5/23
	defw tiles_tower_rear_1b7
	defb 041h,00fh,0f9h			; 1 tiles, 2 bitplanes, cell 7/25
	defw tiles_tower_rear_1f9
	defb 083h,004h,0fah			; 3 tiles, 3 bitplanes, cell 7/26
	defw tiles_tower_rear_1fa
	defb 042h,00fh,0fdh			; 2 tiles, 2 bitplanes, cell 7/29
	defw tiles_tower_rear_1fd
	defb 042h,019h,0bah			; 2 tiles, 2 bitplanes, cell 5/26
	defw tiles_tower_rear_1ba
	defb 082h,004h,0bch			; 2 tiles, 3 bitplanes, cell 5/28
	defw tiles_tower_rear_1bc
	defb 0ffh
; A3DFh. Tile list: slot 5 of tower_rear. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_tower_rear_slot_5:
	defb 089h,018h,0efh			; 9 tiles, 3 bitplanes, cell 7/15
	defw tiles_tower_rear_2ef
	defb 041h,00fh,0f9h			; 1 tiles, 2 bitplanes, cell 7/25
	defw tiles_tower_rear_1f9
	defb 083h,004h,0fah			; 3 tiles, 3 bitplanes, cell 7/26
	defw tiles_tower_rear_1fa
	defb 042h,00fh,0fdh			; 2 tiles, 2 bitplanes, cell 7/29
	defw tiles_tower_rear_1fd
	defb 0ffh
; A3F4h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_001:
	defb 07fh,0f6h,0dfh,0ffh,0fah,0d7h,0ffh,0fbh			; tile 00h
	defb 07fh,0deh,0deh,0f7h,0ffh,0beh,0fbh,0efh
	defb 0ffh,0fdh,0b7h,0ffh,0fdh,0bfh,0ffh,0edh			; tile 01h
	defb 07fh,0ffh,0f7h,0ffh,0fdh,06fh,0dfh,0ffh
	defb 0ffh,002h,0f7h,048h,0ffh,000h,0efh,012h			; tile 02h
	defb 0efh,040h,0ffh,000h,0fdh,012h,0ffh,080h
	defb 0ffh,000h,0ffh,040h,0ffh,000h,0ffh,00ah			; tile 03h
	defb 0bfh,040h,0ffh,004h,0ffh,000h,0ffh,008h
	defb 0ffh,020h,0f7h,00ah,0ffh,000h,0ffh,084h			; tile 04h
	defb 0ffh,000h,0ffh,008h,0ffh,022h,0ffh,000h
; A444h. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_006:
	defb 000h,000h,040h,000h,000h,000h,00ah,000h			; tile 00h
	defb 040h,020h,004h,000h,000h,000h,008h,000h
	defb 002h,000h,040h,008h,000h,000h,002h,010h			; tile 01h
	defb 050h,010h,000h,000h,010h,002h,080h,000h
	defb 07fh,000h,037h,008h,01fh,000h,08fh,000h			; tile 02h
	defb 0cfh,000h,06dh,002h,02fh,000h,08fh,000h
	defb 0cch,000h,046h,020h,023h,000h,080h,000h			; tile 03h
	defb 0ceh,001h,06fh,000h,02bh,004h,08fh,000h
	defb 07fh,000h,03fh,000h,01fh,000h,00dh,002h			; tile 04h
	defb 007h,000h,083h,000h,011h,000h,000h,000h
	defb 002h,000h,088h,000h,0c0h,000h,0e2h,000h			; tile 05h
	defb 0f0h,000h,0f8h,000h,0ech,010h,07eh,080h
	defb 022h,033h,027h,027h,0efh,0efh,011h,011h			; tile 06h
	defb 0f1h,0f1h,051h,051h,091h,091h,011h,011h
	defb 0a2h,0b3h,062h,062h,0eeh,0eeh,090h,010h			; tile 07h
	defb 09fh,01fh,094h,014h,092h,012h,093h,013h
; A4C4h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_00e:
	defb 02ah,0c4h,024h,0c8h,024h,0c8h,024h,0c8h			; tile 00h
	defb 024h,0c8h,024h,0c8h,024h,0c8h,024h,0c8h
	defb 035h,0d9h,031h,0d1h,02fh,0cfh,021h,0c1h			; tile 01h
	defb 023h,0cbh,020h,0cch,022h,0cch,022h,0cch
	defb 0a2h,04ch,0a2h,04ch,0a2h,00ch,0a2h,00ch			; tile 02h
	defb 082h,00ch,082h,00ch,092h,01ch,092h,01ch
; A4F4h. 12 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_011:
	defb 001h,001h,001h,07fh,001h,001h,040h,000h			; tile 00h
	defb 000h,05fh,01dh,000h,04ah,01fh,000h,05fh
	defb 015h,000h,055h,01fh,000h,05dh,05bh,040h
	defb 000h,000h,000h,07eh,000h,000h,002h,000h			; tile 01h
	defb 000h,0dah,0f8h,000h,06ah,0b0h,000h,0bah
	defb 0f8h,000h,06ah,0d0h,000h,072h,0bah,002h
	defb 01dh,00fh,000h,057h,01dh,000h,05ah,017h			; tile 02h
	defb 000h,057h,00fh,000h,05eh,01bh,000h,07fh
	defb 001h,001h,001h,001h,001h,0ffh,0ffh,0ffh
	defb 058h,0e8h,000h,0eah,0b8h,000h,03ah,0d0h			; tile 03h
	defb 000h,0eah,078h,000h,0bah,0d8h,000h,07eh
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 001h,001h,001h,07fh,001h,001h,000h,000h			; tile 04h
	defb 000h,0b5h,0fbh,000h,0deh,06fh,000h,0a5h
	defb 0fbh,000h,06fh,0deh,000h,0bah,0f7h,000h
	defb 0adh,0ffh,000h,0fbh,07dh,000h,05fh,0eeh			; tile 05h
	defb 000h,0f5h,0ffh,000h,0bfh,0eeh,000h,07fh
	defb 001h,001h,001h,001h,001h,0ffh,0ffh,0ffh
	defb 013h,01fh,000h,05dh,016h,000h,04ah,01fh			; tile 06h
	defb 000h,055h,01bh,000h,04eh,01fh,000h,05bh
	defb 015h,000h,04eh,01fh,000h,053h,05dh,040h
	defb 058h,0f8h,000h,0f0h,0e8h,000h,0eah,0b8h			; tile 07h
	defb 000h,052h,0f8h,000h,0fah,0e8h,000h,0aah
	defb 078h,000h,07ah,0d8h,000h,0cah,0f2h,002h
	defb 005h,080h,0fah,004h,080h,08ah,060h,011h			; tile 08h
	defb 015h,018h,005h,005h,084h,062h,072h,022h
	defb 010h,058h,010h,009h,02dh,050h,029h,02bh
	defb 057h,008h,0a8h,01dh,042h,0e2h,000h,024h			; tile 09h
	defb 0b7h,000h,05bh,0ffh,010h,0a4h,0edh,008h
	defb 061h,0f1h,011h,042h,0c2h,022h,054h,0d4h
	defb 0f5h,000h,00ah,0e5h,000h,01ah,004h,020h			; tile 0Ah
	defb 0f2h,000h,084h,08eh,060h,012h,01bh,010h
	defb 00ch,02dh,00ch,062h,073h,024h,013h,01bh
	defb 053h,000h,0a8h,000h,024h,0ach,004h,049h			; tile 0Bh
	defb 0d9h,009h,052h,0f6h,051h,082h,0aah,050h
	defb 0a2h,0abh,04dh,080h,0b2h,042h,010h,0b5h
; A614h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_020:
	defb 096h,075h,065h,09ch,0bbh,057h,0d4h,0c2h			; tile 00h
	defb 0ddh,037h,0afh,09dh,037h,0e8h,0dfh,034h
	defb 07eh,002h,06eh,0c5h,0d5h,019h,0e4h,037h			; tile 01h
	defb 0d9h,07eh,087h,02bh,0f7h,05ch,0bfh,054h
	defb 0fdh,001h,0b0h,08bh,03bh,0ech,0afh,078h			; tile 02h
	defb 0a9h,075h,0b3h,088h,02dh,0fbh,0bbh,066h
	defb 0efh,090h,0e7h,046h,0ffh,030h,0f3h,0a8h			; tile 03h
	defb 0f6h,04ch,0dah,077h,0e6h,053h,0ffh,04ah
	defb 0ffh,000h,0ffh,000h,0ffh,0c3h,0dfh,004h			; tile 04h
	defb 0ffh,092h,0fbh,040h,0beh,088h,0ffh,02ah
; A664h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_025:
	defb 0fch,003h,0f8h,038h,0c7h,0f3h,0d3h,02ch			; tile 00h
	defb 09ch,0d7h,028h,088h,0d8h,027h,0ach,03bh
	defb 0c4h,0f0h,0d4h,02bh,08ah,0d9h,026h,07ch
	defb 0e2h,01dh,0d9h,0f9h,006h,064h,0ech,013h			; tile 01h
	defb 0aah,014h,0ebh,0d2h,0e8h,017h,0dah,0b2h
	defb 04dh,068h,0dfh,020h,010h,0ebh,014h,0c8h
	defb 044h,00ah,0bbh,061h,096h,0d8h,0e4h,01bh			; tile 02h
	defb 026h,012h,0edh,05ah,0cbh,034h,02dh,025h
	defb 0dah,039h,095h,06ah,0dch,04bh,0b4h,0eah
	defb 004h,0e3h,078h,00bh,0d4h,0a3h,0cch,033h			; tile 03h
	defb 034h,092h,06dh,0f5h,0a5h,05ah,0eah,0ach
	defb 053h,0f9h,0dbh,024h,0eah,0dbh,024h,06ah
; A6C4h. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_tower_rear_030:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,080h,080h,080h,080h			; tile 01h
	defb 0c0h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h			; tile 02h
; A6DCh. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_033:
	defb 07fh,080h,0fdh,002h,05fh,0a0h,07dh,082h			; tile 00h
	defb 055h,0aah,050h,0afh,000h,0ffh,000h,000h
	defb 0bbh,022h,0d7h,004h,0cfh,008h,0efh,000h			; tile 01h
	defb 0efh,000h,0efh,000h,0dfh,000h,0bfh,020h
	defb 0ffh,000h,077h,080h,06eh,099h,0ffh,000h			; tile 02h
	defb 02ah,091h,04ch,0f7h,000h,0ffh,000h,000h
	defb 0dfh,000h,0dfh,010h,0e3h,000h,0fbh,002h			; tile 03h
	defb 0fdh,000h,0fdh,000h,0ffh,000h,0fdh,000h
	defb 0ffh,000h,0efh,000h,0dfh,010h,0ffh,020h			; tile 04h
	defb 0fbh,000h,0ffh,004h,0ffh,000h,0ffh,000h
	defb 0fdh,002h,0efh,000h,0edh,00ah,055h,0a2h			; tile 05h
	defb 04ch,0a3h,010h,0dfh,010h,09fh,020h,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 06h
	defb 0e7h,000h,0dfh,004h,0dfh,004h,0ffh,018h
	defb 0bah,022h,0d4h,006h,0cch,00ah,0eeh,000h			; tile 07h
	defb 0ech,002h,0e8h,006h,0f4h,002h,0f8h,000h
	defb 0f8h,006h,0ech,002h,0d8h,016h,0f8h,026h			; tile 08h
	defb 0f8h,002h,0fch,006h,0f8h,006h,0fch,002h
	defb 0f8h,006h,074h,082h,068h,09eh,068h,096h			; tile 09h
	defb 020h,09ah,044h,0feh,000h,0feh,000h,000h
; A77Ch. 9 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_03d:
	defb 06eh,0e7h,06fh,0e7h,06fh,0e7h,068h,0e0h			; tile 00h
	defb 06fh,0e0h,07fh,0ffh,07fh,0ffh,000h,000h
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h			; tile 01h
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,000h
	defb 020h,09fh,0bfh,0ffh,0ffh,0ffh,000h,000h			; tile 02h
	defb 0ffh,000h,0f3h,0f7h,0edh,0edh,000h,000h
	defb 06eh,0e6h,06eh,0e6h,06eh,0e6h,06eh,0e6h			; tile 03h
	defb 06eh,0e6h,06eh,0e6h,06eh,0e6h,06eh,0e6h
	defb 06eh,0e6h,0eeh,0e6h,0eeh,0e6h,00eh,006h			; tile 04h
	defb 0feh,006h,0feh,0feh,0feh,0feh,000h,000h
	defb 0feh,000h,0feh,000h,0feh,000h,0feh,000h			; tile 05h
	defb 0fdh,001h,0fdh,001h,0fdh,001h,0fdh,001h
	defb 0fbh,003h,0fbh,003h,0fbh,003h,0fbh,003h			; tile 06h
	defb 0f7h,007h,0f7h,007h,0f7h,007h,0f7h,007h
	defb 0e7h,007h,0ebh,00fh,0efh,007h,0ebh,007h			; tile 07h
	defb 0dfh,017h,0dbh,017h,0dfh,017h,0dbh,017h
	defb 0bfh,037h,0bbh,037h,0bfh,037h,0bbh,037h			; tile 08h
	defb 07fh,077h,07fh,077h,07bh,077h,07fh,077h
; A80Ch. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_046:
	defb 0efh,0e0h,0edh,0e0h,0edh,0e2h,0efh,0e0h			; tile 00h
	defb 0efh,0e8h,0efh,0e8h,0efh,0e8h,0efh,0e8h
	defb 0efh,0ech,0efh,0ech,0efh,0ech,0efh,0ech			; tile 01h
	defb 0efh,0eeh,0efh,0eeh,0efh,0eeh,0efh,0eeh
; A82Ch. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_049:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h
; A83Ch. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_04b:
	defb 08dh,06dh,08bh,06bh,089h,069h,08fh,06fh			; tile 00h
	defb 08dh,06dh,08bh,06bh,089h,069h,08fh,06fh
; A84Ch. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_04c:
	defb 002h,07dh,000h,07eh,0fdh,000h,0feh,0fdh			; tile 00h
	defb 000h,083h,080h,000h,0bfh,081h,000h,0feh
	defb 0fdh,000h,07eh,07dh,000h,001h,001h,000h
	defb 080h,07eh,001h,0bfh,07fh,000h,0bfh,07fh			; tile 01h
	defb 000h,0c1h,001h,000h,0fdh,041h,000h,0bfh
	defb 07fh,000h,0beh,07eh,000h,040h,040h,000h
	defb 061h,07fh,000h,05ch,07fh,023h,047h,07fh			; tile 02h
	defb 038h,056h,06fh,039h,057h,06fh,038h,044h
	defb 07fh,03bh,05fh,07fh,020h,040h,07fh,03fh
	defb 085h,0fdh,000h,039h,0fdh,0c4h,0e1h,0fdh			; tile 03h
	defb 01ch,069h,0f5h,09ch,0e9h,0f5h,01ch,021h
	defb 0fdh,0dch,0f9h,0fdh,004h,001h,0fdh,0fch
; A8ACh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_050:
	defb 090h,06fh,0efh,090h,06fh,0efh,098h,06fh			; tile 00h
	defb 0e8h,09fh,068h,0e8h,098h,06fh,0efh,098h
	defb 06fh,0efh,098h,06fh,0e8h,09fh,068h,0e8h
	defb 009h,0f6h,0eeh,009h,0f6h,0eeh,009h,0f6h			; tile 01h
	defb 00eh,0f9h,006h,00eh,009h,0f6h,0eeh,009h
	defb 0f6h,0eeh,009h,0f6h,00eh,0f9h,006h,00eh
	defb 000h,0ffh,0ffh,001h,0fdh,0feh,005h,0f5h			; tile 02h
	defb 008h,0dfh,01fh,020h,07fh,07fh,080h,0fdh
	defb 0fdh,002h,0fdh,0fdh,000h,0ffh,0ffh,000h
	defb 000h,0ffh,0ffh,000h,0ffh,0ffh,000h,0ffh			; tile 03h
	defb 000h,0ffh,000h,000h,000h,0ffh,0ffh,001h
	defb 0fdh,0feh,007h,0f7h,008h,0dfh,01fh,020h
	defb 0efh,0e0h,0efh,0e0h,0efh,0efh,0efh,0e8h			; tile 04h
	defb 0e8h,0efh,0efh,0efh,0efh,0edh,0edh,0eeh
	defb 0efh,0efh,0eeh,0efh,0eeh,0efh,0eeh,0eeh
	defb 091h,0eeh,0cch,0d1h,0eeh,0cch,0f1h,0eeh			; tile 05h
	defb 0ech,0e1h,0eeh,0ech,0e9h,0eeh,0ech,0edh
	defb 0eeh,0ech,0efh,0eeh,0eeh,0efh,0efh,0efh
; A93Ch. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_056:
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh			; tile 00h
	defb 000h,000h,0ffh,000h,0ffh,0c0h,0ffh,03fh
	defb 0f0h,0ffh,00fh,03fh,03ch,003h,00fh,00fh
	defb 0ffh,0c0h,0ffh,03fh,0f0h,0ffh,04fh,0ffh			; tile 01h
	defb 0fch,003h,08fh,08fh,000h,083h,083h,000h
	defb 080h,080h,040h,0c0h,0c0h,000h,000h,000h
	defb 0ffh,0e0h,000h,0ffh,0e2h,000h,00fh,01ah			; tile 02h
	defb 0e8h,06fh,01ah,0e8h,06fh,01ah,0e8h,06bh
	defb 01fh,0e8h,06bh,01fh,0e8h,06eh,01eh,0eeh
; A984h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_059:
	defb 0efh,0ceh,001h,0edh,0ceh,001h,0efh,0c8h			; tile 00h
	defb 007h,0e7h,0c0h,00fh,0e7h,0d0h,00fh,0f7h
	defb 0c0h,03fh,0b7h,0c0h,03fh,077h,080h,07fh
; A99Ch. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_05d:
	defb 0ffh,0ffh,000h,000h,000h,000h,0ffh,000h			; tile 00h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,000h
; A9ACh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_060:
	defb 080h,00bh,0fbh,00fh,030h,0ffh,03fh,040h			; tile 00h
	defb 0f5h,0ffh,000h,0ffh,080h,03fh,080h,080h
	defb 040h,080h,095h,040h,095h,095h,04ah,095h
	defb 020h,0d8h,0e7h,0f8h,004h,0fbh,0feh,000h			; tile 01h
	defb 0ffh,0feh,001h,0feh,002h,0f9h,002h,002h
	defb 005h,002h,0aah,005h,0aah,0aah,055h,0aah
; A9DCh. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_048:
	defb 000h,00fh,0ffh,0f8h,007h,0f0h,0f8h,0f7h			; tile 00h
	defb 0f0h,0f8h,0f7h,0f0h,0f8h,0f7h,0f0h,0f8h
	defb 0f7h,0f0h,0ffh,0f0h,0f0h,0f0h,0f0h,0f0h
; A9F4h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_04a:
	defb 000h,0e0h,0efh,02fh,0c0h,00fh,02fh,0cfh			; tile 00h
	defb 00fh,02fh,0cfh,00fh,02fh,0cfh,00fh,02fh
	defb 0cfh,00fh,0efh,00fh,00fh,00fh,00fh,00fh
; AA0Ch. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_tower_rear_190:
	defb 0b6h,0b6h,0b6h,0b6h,0b6h,0b6h,0b6h,0b6h			; tile 00h
; AA14h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_tower_rear_191:
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh			; tile 00h
; AA1Ch. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_tower_rear_192:
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh			; tile 00h
; AA24h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_194:
	defb 001h,001h,003h,000h,005h,004h,00dh,000h			; tile 00h
	defb 01dh,000h,02dh,020h,06dh,040h,0edh,080h
	defb 06dh,080h,06dh,080h,06dh,080h,06dh,080h			; tile 01h
	defb 06dh,080h,06dh,080h,06dh,080h,06dh,080h
; AA44h. 13 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_196:
	defb 080h,0c0h,098h,0c7h,09fh,0c0h,087h,0c0h			; tile 00h
	defb 080h,0c0h,098h,0c7h,09fh,0c0h,087h,0c0h
	defb 000h,000h,008h,0f7h,0bfh,000h,0fdh,000h			; tile 01h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,000h
	defb 000h,000h,000h,0ffh,09fh,060h,0cdh,002h			; tile 02h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,000h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,000h			; tile 03h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,000h
	defb 002h,003h,00ah,0f3h,0fah,003h,0fah,003h			; tile 04h
	defb 002h,003h,00ah,0f3h,0fah,003h,0fah,003h
	defb 0ffh,0ffh,080h,0ffh,080h,0c0h,09fh,0c0h			; tile 05h
	defb 080h,0c0h,09dh,0c5h,09ch,0c1h,085h,0c0h
	defb 0ffh,0ffh,000h,0ffh,000h,000h,0ffh,000h			; tile 06h
	defb 000h,000h,055h,055h,000h,055h,055h,000h
	defb 0ffh,0ffh,000h,0ffh,000h,000h,0ffh,000h			; tile 07h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,000h
	defb 0feh,0ffh,002h,0ffh,002h,003h,0fah,003h			; tile 08h
	defb 002h,003h,05ah,053h,01ah,043h,05ah,003h
	defb 080h,0c0h,09dh,0c5h,09ch,0c1h,085h,0c0h			; tile 09h
	defb 080h,0c0h,09fh,0c0h,0ffh,0ffh,000h,0ffh
	defb 000h,000h,055h,055h,000h,055h,055h,000h			; tile 0Ah
	defb 000h,000h,0ffh,000h,0ffh,0ffh,000h,0ffh
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,000h			; tile 0Bh
	defb 000h,000h,0ffh,000h,0ffh,0ffh,000h,0ffh
	defb 002h,003h,05eh,053h,01ah,043h,05ah,003h			; tile 0Ch
	defb 002h,003h,0fah,003h,0feh,0ffh,000h,0ffh
; AB14h. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_1a4:
	defb 0ffh,080h,0bfh,000h,0bfh,020h,0bfh,010h			; tile 00h
	defb 0b7h,000h,0b7h,004h,0b7h,002h,0b7h,001h
	defb 07eh,0edh,07eh,0edh,07eh,0edh,07eh,0edh			; tile 01h
	defb 07dh,0eeh,07dh,0eeh,07dh,0eeh,078h,0eeh
	defb 004h,0fbh,0fbh,000h,0fbh,004h,0ffh,000h			; tile 02h
	defb 0dfh,000h,0dfh,020h,0fbh,000h,000h,000h
	defb 000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 03h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,000h,000h
	defb 000h,0ffh,0ffh,000h,0e7h,000h,0dbh,004h			; tile 04h
	defb 0dbh,004h,0e7h,018h,0ffh,000h,000h,000h
	defb 078h,0efh,07bh,0ech,07bh,0ech,073h,0ech			; tile 05h
	defb 077h,0e8h,076h,0e8h,077h,0e8h,070h,0e8h
	defb 060h,0ffh,06fh,0f0h,06dh,0f0h,04fh,0f0h			; tile 06h
	defb 05fh,0e0h,05fh,0e0h,057h,0e0h,008h,0e0h
	defb 000h,0ffh,0ffh,000h,0f3h,004h,0f3h,004h			; tile 07h
	defb 0e7h,008h,0ffh,000h,0cch,011h,000h,000h
	defb 0ffh,0feh,0efh,0feh,0edh,0feh,0a5h,0feh			; tile 08h
	defb 0a5h,0feh,001h,0feh,0ffh,000h,000h,000h
	defb 000h,07fh,015h,06ah,015h,040h,015h,040h			; tile 09h
	defb 03fh,040h,021h,050h,03fh,040h,000h,000h
; ABB4h. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_1b0:
	defb 004h,0f8h,0fch,000h,0fch,000h,0f8h,000h			; tile 00h
	defb 0f0h,004h,0e6h,008h,0e6h,008h,000h,000h
	defb 036h,000h,036h,000h,036h,000h,036h,000h			; tile 01h
	defb 0b6h,000h,0b6h,000h,0b6h,000h,036h,000h
	defb 006h,0e0h,0f6h,000h,036h,040h,096h,020h			; tile 02h
	defb 0cah,010h,00ah,010h,0fah,000h,002h,000h
	defb 0d6h,000h,0d6h,000h,0d6h,000h,0d6h,000h			; tile 03h
	defb 0e6h,000h,0e6h,000h,0e6h,000h,006h,000h
	defb 021h,0deh,0cch,011h,0cfh,010h,0ffh,000h			; tile 04h
	defb 09fh,020h,09fh,020h,03fh,040h,000h,000h
	defb 000h,0ffh,03fh,0c0h,037h,0c0h,077h,080h			; tile 05h
	defb 071h,088h,078h,086h,07fh,080h,000h,000h
; AC14h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_1b6:
	defb 07fh,000h,07fh,000h,07fh,000h,07fh,000h			; tile 00h
	defb 07fh,000h,07fh,000h,0ffh,0ffh,000h,0ffh
; AC24h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_1b7:
	defb 080h,088h,077h,080h,088h,077h,080h,0cah			; tile 00h
	defb 035h,080h,0dah,025h,080h,0fbh,004h,000h
	defb 07fh,080h,0ffh,000h,000h,000h,000h,000h
; AC3Ch. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_1f9:
	defb 000h,000h,07fh,07fh,07fh,040h,07fh,040h			; tile 00h
	defb 040h,07fh,040h,07fh,040h,03fh,000h,000h
; AC4Ch. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_1fa:
	defb 0ffh,000h,000h,0ffh,0ffh,00fh,018h,01fh			; tile 00h
	defb 0e8h,01bh,01fh,0e8h,01fh,0f8h,008h,018h
	defb 0f8h,008h,00fh,0efh,01fh,0ffh,00fh,00fh
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,000h,0ffh			; tile 01h
	defb 000h,0ffh,0ffh,000h,0ffh,000h,000h,000h
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,000h,0ffh,0ffh,0f0h,018h,0f8h			; tile 02h
	defb 017h,0d8h,0f8h,017h,0f8h,01fh,010h,010h
	defb 017h,018h,0f0h,0f7h,0f8h,0ffh,0f0h,0f0h
; AC94h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_1fd:
	defb 000h,000h,0ffh,0ffh,0ffh,000h,0ffh,000h			; tile 00h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h
	defb 000h,000h,0feh,0feh,0feh,002h,0feh,002h			; tile 01h
	defb 002h,0feh,002h,0fch,002h,0fch,000h,000h
; ACB4h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_tower_rear_1ba:
	defb 000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h			; tile 00h
	defb 000h,000h,0feh,000h,0ffh,0feh,0ffh,0feh
	defb 000h,0feh,0beh,000h,0beh,040h,0feh,000h			; tile 01h
	defb 000h,000h,0feh,000h,0ffh,0feh,0ffh,0feh
; ACD4h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_1bc:
	defb 000h,0ffh,000h,077h,080h,000h,076h,088h			; tile 00h
	defb 000h,07fh,080h,000h,000h,000h,000h,07fh
	defb 000h,080h,080h,080h,07fh,080h,080h,07fh
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h			; tile 01h
	defb 000h,0ffh,000h,000h,000h,000h,000h,07fh
	defb 000h,080h,080h,080h,07fh,080h,080h,07fh
; AD04h. 9 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_tower_rear_2ef:
	defb 000h,000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh			; tile 00h
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,07fh
	defb 07fh,055h,022h,022h,066h,055h,055h,0ffh
	defb 001h,001h,0feh,0ffh,001h,0feh,0ffh,0fdh			; tile 01h
	defb 002h,003h,001h,002h,0fbh,0f9h,0fah,07bh
	defb 079h,052h,027h,025h,062h,053h,051h,0fah
	defb 000h,000h,07fh,07fh,000h,07fh,07fh,03fh			; tile 02h
	defb 040h,0e0h,0a0h,040h,07fh,03fh,05fh,06fh
	defb 02fh,045h,072h,032h,046h,065h,025h,04fh
	defb 0cfh,0cdh,09ah,053h,051h,0fah,037h,035h			; tile 03h
	defb 062h,053h,051h,0fah,0cfh,0cdh,09ah,013h
	defb 011h,0bah,037h,035h,062h,053h,051h,0fah
	defb 07ch,03ch,049h,065h,025h,04fh,073h,033h			; tile 04h
	defb 046h,065h,025h,04fh,07dh,03dh,048h,060h
	defb 020h,05fh,07eh,020h,05fh,061h,020h,05fh
	defb 061h,02eh,05bh,060h,020h,05fh,060h,020h			; tile 05h
	defb 05fh,060h,020h,05fh,07fh,026h,040h,07fh
	defb 02ch,040h,062h,022h,042h,065h,025h,04fh
	defb 0cch,0cch,099h,055h,055h,0ffh,033h,033h			; tile 06h
	defb 066h,055h,055h,0ffh,0ffh,0ffh,0aah,0ffh
	defb 000h,0ffh,0ffh,0ffh,000h,000h,000h,000h
	defb 07ch,03ch,049h,075h,035h,05fh,073h,033h			; tile 07h
	defb 046h,065h,025h,04fh,07fh,03fh,05ah,07fh
	defb 000h,07fh,07fh,07fh,000h,000h,000h,000h
	defb 0cfh,0cdh,09ah,053h,051h,0fah,037h,035h			; tile 08h
	defb 062h,057h,055h,0fah,0dfh,0ddh,08eh,0ffh
	defb 001h,0feh,0ffh,0ffh,000h,000h,000h,000h
; ADDCh. Tile list: slot 0 of prison_b3. 5-byte records (flags and tile count, color-set
; index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_prison_b3_slot_0:
	defb 042h,000h,02ch			; 2 tiles, 2 bitplanes, cell 1/12
	defw tiles_prison_b3_02c
	defb 041h,001h,030h			; 1 tiles, 2 bitplanes, cell 1/16
	defw tiles_prison_b3_030
	defb 088h,001h,031h			; 8 tiles, 3 bitplanes, cell 1/17
	defw tiles_prison_b3_031
	defb 084h,002h,039h			; 4 tiles, 3 bitplanes, cell 1/25
	defw tiles_prison_b3_039
	defb 001h,002h,040h			; 1 tiles, 1 bitplane, cell 2/0
	defw tiles_prison_b3_040
	defb 048h,002h,041h			; 8 tiles, 2 bitplanes, cell 2/1
	defw tiles_prison_b3_041
	defb 044h,003h,049h			; 4 tiles, 2 bitplanes, cell 2/9
	defw tiles_prison_b3_049
	defb 001h,004h,050h			; 1 tiles, 1 bitplane, cell 2/16
	defw tiles_prison_b3_050
	defb 043h,004h,051h			; 3 tiles, 2 bitplanes, cell 2/17
	defw tiles_prison_b3_051
	defb 085h,004h,054h			; 5 tiles, 3 bitplanes, cell 2/20
	defw tiles_prison_b3_054
	defb 041h,000h,059h			; 1 tiles, 2 bitplanes, cell 2/25
	defw tiles_prison_b3_059
	defb 041h,000h,05ah			; 1 tiles, 2 bitplanes, cell 2/26
	defw tiles_prison_b3_05a
	defb 0ffh
; AE19h. Tile list: slot 2 of prison_b3. 5-byte records (flags and tile count, color-set
; index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_prison_b3_slot_2:
	defb 002h,022h,001h			; 2 tiles, 1 bitplane, cell 0/1
	defw tiles_prison_b3_101
	defb 047h,023h,003h			; 7 tiles, 2 bitplanes, cell 0/3
	defw tiles_prison_b3_103
	defb 046h,022h,00ah			; 6 tiles, 2 bitplanes, cell 0/10
	defw tiles_prison_b3_10a
	defb 04ah,024h,010h			; 10 tiles, 2 bitplanes, cell 0/16
	defw tiles_prison_b3_110
	defb 042h,025h,024h			; 2 tiles, 2 bitplanes, cell 1/4
	defw tiles_prison_b3_124
	defb 048h,026h,026h			; 8 tiles, 2 bitplanes, cell 1/6
	defw tiles_prison_b3_126
	defb 046h,027h,02eh			; 6 tiles, 2 bitplanes, cell 1/14
	defw tiles_prison_b3_12e
	defb 042h,028h,034h			; 2 tiles, 2 bitplanes, cell 1/20
	defw tiles_prison_b3_134
	defb 042h,029h,036h			; 2 tiles, 2 bitplanes, cell 1/22
	defw tiles_prison_b3_136
	defb 042h,02bh,039h			; 2 tiles, 2 bitplanes, cell 1/25
	defw tiles_prison_b3_139
	defb 041h,02ch,03bh			; 1 tiles, 2 bitplanes, cell 1/27
	defw tiles_prison_b3_13b
	defb 041h,02dh,03ch			; 1 tiles, 2 bitplanes, cell 1/28
	defw tiles_prison_b3_13c
	defb 041h,02eh,03dh			; 1 tiles, 2 bitplanes, cell 1/29
	defw tiles_prison_b3_13d
	defb 0a2h,022h,03eh			; 34 tiles, 3 bitplanes, cell 1/30
	defw tiles_prison_b3_13e
	defb 0a0h,022h,060h			; 32 tiles, 3 bitplanes, cell 3/0
	defw tiles_prison_b3_160
	defb 087h,022h,081h			; 7 tiles, 3 bitplanes, cell 4/1
	defw tiles_prison_b3_181
	defb 094h,027h,08ch			; 20 tiles, 3 bitplanes, cell 4/12
	defw tiles_prison_b3_18c
	defb 084h,025h,0a0h			; 4 tiles, 3 bitplanes, cell 5/0
	defw tiles_prison_b3_1a0
	defb 094h,02ch,0a8h			; 20 tiles, 3 bitplanes, cell 5/8
	defw tiles_prison_b3_1a8
	defb 082h,02ah,0bch			; 2 tiles, 3 bitplanes, cell 5/28
	defw tiles_prison_b3_1bc
	defb 082h,02eh,0c0h			; 2 tiles, 3 bitplanes, cell 6/0
	defw tiles_prison_b3_1c0
	defb 0ffh
; AE83h. Tile list: record 2 of prison_b1. 5-byte records (flags and tile count, color-
; set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_prison_b1_record_2:
	defb 042h,000h,02ch			; 2 tiles, 2 bitplanes, cell 1/12
	defw tiles_prison_b3_02c
	defb 041h,001h,030h			; 1 tiles, 2 bitplanes, cell 1/16
	defw tiles_prison_b3_030
	defb 088h,001h,031h			; 8 tiles, 3 bitplanes, cell 1/17
	defw tiles_prison_b3_031
	defb 084h,002h,039h			; 4 tiles, 3 bitplanes, cell 1/25
	defw tiles_prison_b3_039
	defb 001h,002h,040h			; 1 tiles, 1 bitplane, cell 2/0
	defw tiles_prison_b3_040
	defb 048h,002h,041h			; 8 tiles, 2 bitplanes, cell 2/1
	defw tiles_prison_b3_041
	defb 044h,003h,049h			; 4 tiles, 2 bitplanes, cell 2/9
	defw tiles_prison_b3_049
	defb 0ffh
; AEA7h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_02c:
	defb 002h,085h,002h,0c1h,002h,0e1h,006h,0b5h			; tile 00h
	defb 042h,0b9h,002h,0edh,012h,0cdh,022h,099h
	defb 050h,0a7h,010h,067h,01ch,021h,044h,041h			; tile 01h
	defb 004h,049h,004h,001h,000h,01dh,04eh,05fh
; AEC7h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_030:
	defb 080h,080h,000h,002h,002h,046h,044h,04ch			; tile 00h
	defb 008h,008h,000h,020h,020h,064h,044h,044h
; AED7h. 8 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_031:
	defb 000h,000h,0ffh,004h,0efh,0ffh,0e1h,002h			; tile 00h
	defb 0ffh,0bfh,05fh,0e0h,0b0h,032h,0c0h,0e8h
	defb 066h,080h,0d0h,0cch,000h,0d0h,0c8h,000h
	defb 0bfh,01fh,0e0h,0e0h,062h,080h,082h,086h			; tile 01h
	defb 000h,004h,04ch,000h,048h,048h,000h,000h
	defb 020h,000h,020h,064h,000h,044h,0c4h,000h
	defb 000h,000h,0ffh,0feh,0e1h,01fh,01eh,05eh			; tile 02h
	defb 001h,043h,047h,000h,014h,004h,000h,006h
	defb 020h,000h,023h,060h,000h,045h,0c4h,000h
	defb 001h,000h,0ffh,001h,0fch,0ffh,0fdh,000h			; tile 03h
	defb 0ffh,0b9h,0c4h,07fh,0f9h,0c0h,03fh,02dh
	defb 030h,01fh,02dh,020h,01fh,039h,064h,01fh
	defb 0a0h,098h,000h,0b0h,098h,000h,08ch,0beh			; tile 04h
	defb 000h,094h,08eh,000h,0c4h,0c6h,000h,0c0h
	defb 04eh,080h,0f8h,03bh,0c0h,0aeh,046h,0f8h
	defb 079h,060h,01fh,07dh,040h,03fh,03dh,060h			; tile 05h
	defb 01fh,0d9h,054h,00fh,099h,010h,00fh,01dh
	defb 010h,00fh,02dh,020h,01fh,0d9h,0c4h,03fh
	defb 080h,0c0h,000h,080h,0a2h,000h,0c2h,0f6h			; tile 06h
	defb 000h,0c4h,05ch,080h,0e0h,063h,080h,0f8h
	defb 039h,0c0h,0cch,02ch,0f0h,09fh,047h,0f8h
	defb 081h,081h,000h,003h,002h,001h,003h,042h			; tile 07h
	defb 001h,047h,064h,003h,007h,0c4h,003h,00fh
	defb 0d8h,007h,01fh,030h,00fh,0fbh,0e4h,01fh
; AF97h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_039:
	defb 050h,058h,050h,010h,018h,010h,01ch,01eh			; tile 00h
	defb 01ch,01fh,040h,000h,070h,04dh,04fh,068h
	defb 011h,01fh,0d0h,023h,03fh,0d0h,027h,03fh
	defb 05fh,040h,040h,060h,01dh,01fh,082h,079h			; tile 01h
	defb 07dh,004h,0b3h,0fbh,048h,0b7h,0b7h,000h
	defb 0dfh,0ffh,020h,09bh,0dfh,044h,03bh,0bbh
	defb 044h,044h,044h,0e0h,001h,000h,01fh,0a1h			; tile 02h
	defb 0e1h,043h,0b8h,0bch,014h,0ebh,0fbh,006h
	defb 0d9h,0ffh,023h,09ch,0dfh,045h,03ah,0bbh
	defb 046h,046h,046h,002h,002h,002h,002h,002h			; tile 03h
	defb 002h,082h,046h,002h,0c6h,006h,006h,022h
	defb 0d2h,0c2h,032h,0d2h,0d2h,022h,086h,0c2h
; AFF7h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_prison_b3_040:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
; AFFFh. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_041:
	defb 008h,0afh,008h,0efh,002h,0e3h,040h,0e0h			; tile 00h
	defb 00fh,080h,01fh,080h,03fh,000h,03fh,000h
	defb 000h,0a0h,01fh,080h,07fh,000h,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,0bbh,001h,01fh,0e0h,000h,0fch,000h			; tile 02h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 000h,0b9h,000h,0fdh,000h,0fdh,044h,07dh			; tile 03h
	defb 000h,039h,0d0h,01dh,0c0h,00dh,0c4h,01dh
	defb 07fh,000h,07fh,000h,07fh,000h,07fh,000h			; tile 04h
	defb 03fh,000h,03fh,080h,007h,0c0h,041h,0e8h
	defb 080h,019h,080h,03dh,0c0h,01dh,0e4h,00dh			; tile 05h
	defb 0e0h,009h,0e0h,00dh,0c0h,00dh,004h,01dh
	defb 07fh,000h,07fh,000h,03fh,000h,03fh,080h			; tile 06h
	defb 01fh,080h,007h,0c0h,023h,0e0h,040h,0d8h
	defb 0feh,000h,0fch,001h,0fch,001h,0f8h,003h			; tile 07h
	defb 0f8h,003h,0f0h,007h,0e0h,00fh,004h,01fh
; B07Fh. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_049:
	defb 050h,058h,010h,018h,000h,002h,000h,040h			; tile 00h
	defb 00fh,000h,01fh,000h,03fh,000h,03fh,000h
	defb 040h,040h,01fh,000h,07fh,000h,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 044h,044h,000h,001h,0e0h,000h,0fch,000h			; tile 02h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 046h,046h,002h,002h,002h,002h,002h,046h			; tile 03h
	defb 006h,006h,0c2h,012h,0d2h,012h,0c2h,006h
; B0BFh. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_prison_b3_050:
	defb 01eh,03ch,078h,0f0h,0e1h,0c3h,087h,00fh			; tile 00h
; B0C7h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_051:
	defb 0e1h,0ffh,0fch,0c0h,0f8h,080h,070h,080h			; tile 00h
	defb 061h,080h,043h,080h,007h,080h,08fh,080h
	defb 0e1h,0ffh,03ch,000h,078h,000h,0f0h,000h			; tile 01h
	defb 0e1h,000h,0c3h,000h,087h,000h,00fh,000h
	defb 09eh,080h,0bch,080h,0f8h,080h,070h,080h			; tile 02h
	defb 061h,080h,043h,080h,007h,080h,08fh,080h
; B0F7h. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_054:
	defb 0e1h,0feh,001h,03dh,000h,001h,079h,000h			; tile 00h
	defb 001h,0f1h,000h,001h,0e1h,000h,001h,0c3h
	defb 000h,001h,087h,000h,001h,00fh,000h,001h
	defb 01fh,000h,001h,03dh,000h,001h,079h,000h			; tile 01h
	defb 001h,0f1h,000h,001h,0e1h,000h,001h,0c3h
	defb 000h,001h,087h,000h,001h,00fh,000h,001h
	defb 0ffh,000h,0ffh,0ffh,000h,000h,0ffh,000h			; tile 02h
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,000h,0ffh,07fh,080h,000h,07fh,080h			; tile 03h
	defb 000h,060h,080h,01fh,06fh,08fh,01fh,06fh
	defb 08fh,01fh,06fh,08fh,01fh,06fh,08fh,01fh
	defb 0feh,001h,0ffh,0feh,001h,001h,0feh,001h			; tile 04h
	defb 001h,006h,001h,0f9h,0feh,0f9h,0f9h,0feh
	defb 0f9h,0f9h,0feh,0f9h,0f9h,0feh,0f9h,0f9h
; B16Fh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_059:
	defb 099h,0a2h,089h,0dah,099h,0a2h,088h,0d1h			; tile 00h
	defb 0a1h,0cah,0a1h,0c6h,0a1h,0cah,0a4h,0c9h
; B17Fh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_05a:
	defb 098h,022h,088h,01ch,090h,028h,080h,0b2h			; tile 00h
	defb 084h,026h,084h,046h,004h,096h,024h,0b6h
; B18Fh. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_prison_b3_101:
	defb 080h,0c0h,080h,0c0h,0c0h,080h,080h,088h			; tile 00h
	defb 006h,040h,060h,000h,000h,000h,000h,000h			; tile 01h
; B19Fh. 7 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_103:
	defb 03fh,080h,01fh,080h,04fh,060h,08fh,0b0h			; tile 00h
	defb 00fh,080h,03fh,0b0h,03fh,0a0h,03fh,080h
	defb 02fh,038h,05fh,070h,0bfh,0e0h,07fh,0c0h			; tile 01h
	defb 0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 054h,0d7h,074h,0f6h,055h,0d5h,057h,0d4h			; tile 02h
	defb 05fh,0dch,07fh,0f0h,07fh,0c0h,07ch,0c3h
	defb 054h,0d5h,056h,0d6h,05eh,0dch,05fh,0ddh			; tile 03h
	defb 053h,0d0h,057h,0d4h,057h,0d4h,057h,0d4h
	defb 0cfh,0d0h,0efh,0e0h,0ffh,000h,0ffh,000h			; tile 04h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0e7h,007h,0ffh,00fh,0ffh,000h,0ffh,000h			; tile 05h
	defb 0ffh,000h,0ffh,001h,0ffh,001h,0ffh,001h
	defb 03fh,020h,07fh,040h,0ffh,080h,0ffh,000h			; tile 06h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
; B20Fh. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_10a:
	defb 080h,07fh,080h,07fh,080h,07fh,000h,07fh			; tile 00h
	defb 000h,07fh,000h,07fh,000h,07fh,000h,07fh
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 01h
	defb 000h,0feh,001h,0fch,001h,0fch,002h,0f8h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 02h
	defb 000h,0ffh,000h,0feh,001h,0fch,002h,0f8h
	defb 000h,0ffh,000h,0ffh,03fh,080h,062h,0a0h			; tile 03h
	defb 043h,083h,060h,080h,048h,080h,040h,080h
	defb 000h,0ffh,000h,0ffh,0dch,041h,046h,047h			; tile 04h
	defb 0c2h,0c3h,002h,003h,002h,003h,002h,003h
	defb 080h,0ffh,080h,0ffh,000h,0ffh,000h,07fh			; tile 05h
	defb 040h,03fh,020h,01fh,0a0h,09fh,0c0h,0cfh
; B26Fh. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_110:
	defb 0d2h,0c9h,0c3h,0c8h,0e9h,0e4h,0ech,0e0h			; tile 00h
	defb 0e4h,0e0h,0f6h,0f0h,0f2h,0f0h,0fah,0f8h
	defb 0b6h,080h,0a6h,080h,027h,000h,043h,001h			; tile 01h
	defb 04ch,000h,08eh,000h,09ah,004h,09ch,000h
	defb 0fah,0f8h,0f9h,0fbh,0fbh,0fbh,0f9h,0f8h			; tile 02h
	defb 03ch,03ch,01ch,01ch,08eh,00eh,0c6h,006h
	defb 09fh,002h,0b6h,08bh,0b6h,08ah,03ah,002h			; tile 03h
	defb 06ah,012h,06ah,013h,04bh,032h,05bh,023h
	defb 0c4h,038h,0cdh,030h,078h,000h,002h,000h			; tile 04h
	defb 082h,000h,0e0h,000h,0f0h,000h,0d1h,020h
	defb 0f3h,003h,031h,001h,011h,041h,091h,0c1h			; tile 05h
	defb 081h,0c1h,021h,081h,051h,009h,0e3h,01bh
	defb 003h,0fbh,007h,0fbh,007h,0fbh,0f7h,0fbh			; tile 06h
	defb 087h,00bh,003h,0fbh,00ah,0f2h,016h,0e6h
	defb 0beh,0beh,07eh,07eh,002h,002h,0f9h,001h			; tile 07h
	defb 00ch,0f0h,07ch,0c0h,0c0h,0c0h,000h,000h
	defb 0f3h,0f3h,073h,070h,06fh,060h,0dfh,0c0h			; tile 08h
	defb 0c1h,0deh,05dh,043h,043h,043h,080h,080h
	defb 03ch,033h,0d8h,018h,06fh,08fh,06eh,00dh			; tile 09h
	defb 01dh,01ch,0feh,0feh,0ffh,0ffh,0f7h,0f7h
; B30Fh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_124:
	defb 0bfh,080h,03fh,080h,03fh,080h,0bfh,080h			; tile 00h
	defb 0bfh,080h,0bfh,080h,03fh,080h,03fh,080h
	defb 0feh,001h,0fdh,003h,0fch,002h,0fdh,001h			; tile 01h
	defb 0fdh,003h,0fdh,003h,0fdh,003h,0f9h,00fh
; B32Fh. 8 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_126:
	defb 03fh,0f0h,01fh,0d8h,03fh,038h,01eh,0d8h			; tile 00h
	defb 018h,0d8h,018h,0dah,018h,0deh,019h,0dfh
	defb 06fh,078h,05fh,0f0h,07fh,060h,07fh,0c0h			; tile 01h
	defb 07fh,0c0h,07fh,0c0h,07fh,0c0h,0ffh,0c0h
	defb 087h,0a7h,00fh,04fh,01fh,098h,03fh,030h			; tile 02h
	defb 0ffh,0e0h,05fh,040h,03fh,0a0h,03fh,0a0h
	defb 0bfh,0c0h,03fh,080h,01fh,0c0h,01fh,0c0h			; tile 03h
	defb 00fh,000h,0cfh,0c0h,0bfh,0b0h,03fh,060h
	defb 001h,09fh,031h,031h,07dh,04dh,0ffh,080h			; tile 04h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0bch,0bch,03fh,03eh,07fh,040h,0ffh,080h			; tile 05h
	defb 0ffh,080h,07fh,040h,03fh,0a0h,03fh,0a0h
	defb 08fh,0f0h,0efh,060h,0ffh,000h,0ffh,000h			; tile 06h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,080h,0fch,081h,0f9h,083h,0f9h,003h			; tile 07h
	defb 0fch,001h,0fch,001h,0fch,001h,0feh,000h
; B3AFh. 6 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_12e:
	defb 0bfh,080h,0bfh,080h,03fh,080h,03fh,080h			; tile 00h
	defb 07fh,080h,07fh,000h,07fh,000h,0ffh,000h
	defb 0feh,00eh,0f0h,00eh,0f1h,000h,0ffh,000h			; tile 01h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h			; tile 02h
	defb 03fh,080h,03fh,080h,07fh,000h,07fh,000h
	defb 037h,070h,097h,030h,087h,010h,0c7h,000h			; tile 03h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h
	defb 0fbh,003h,0f9h,003h,0fdh,001h,0fch,001h			; tile 04h
	defb 0fch,001h,0feh,000h,0feh,000h,0ffh,000h
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h			; tile 05h
	defb 0ffh,003h,0feh,002h,0fch,000h,0fch,000h
; B40Fh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_134:
	defb 07ah,03eh,0dah,0feh,0dah,0feh,0a6h,0beh			; tile 00h
	defb 09ch,09ch,080h,080h,080h,080h,000h,000h
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0a0h,0f0h,0f0h			; tile 01h
	defb 0f0h,0b0h,0feh,0b0h,0ffh,0bch,0fbh,0bah
; B42Fh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_136:
	defb 06fh,030h,06fh,030h,06fh,030h,0dfh,060h			; tile 00h
	defb 0dfh,060h,0bfh,0c0h,07fh,080h,0ffh,000h
	defb 0feh,000h,0feh,000h,0ffh,001h,0ffh,001h			; tile 01h
	defb 0feh,003h,0feh,003h,0feh,003h,0ffh,001h
; B44Fh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_139:
	defb 027h,098h,000h,000h,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,080h,000h,0ffh,000h,080h,000h,080h
	defb 0fdh,002h,000h,000h,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,000h,000h,0ffh,000h,000h,000h,000h
; B46Fh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_13b:
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h			; tile 00h
	defb 07fh,080h,03fh,0c0h,01fh,000h,01fh,010h
; B47Fh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_13c:
	defb 000h,000h,000h,000h,080h,000h,080h,000h			; tile 00h
	defb 080h,000h,040h,0c0h,0c0h,0c0h,0c0h,0c0h
; B48Fh. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_prison_b3_13d:
	defb 0dfh,09fh,040h,0c0h,090h,0b0h,0b0h,030h			; tile 00h
	defb 080h,080h,0c0h,080h,0c0h,080h,040h,0c0h
; B49Fh. 34 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_13e:
	defb 0bdh,039h,0c6h,0dah,0dbh,024h,076h,017h			; tile 00h
	defb 0e8h,0d6h,0d3h,02ch,0f6h,0f3h,004h,09ch
	defb 0dfh,020h,008h,0cfh,000h,018h,0cfh,020h
	defb 030h,033h,08ch,094h,087h,058h,0ech,06fh			; tile 01h
	defb 090h,0d4h,0c7h,018h,078h,07fh,080h,030h
	defb 03fh,0c0h,000h,03fh,0c0h,000h,01fh,0e0h
	defb 01fh,0e0h,0e0h,080h,000h,000h,09eh,022h			; tile 02h
	defb 0e1h,0e2h,042h,001h,03ah,09ah,099h,022h
	defb 082h,081h,0beh,03eh,001h,0b0h,000h,03fh
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h			; tile 03h
	defb 0ffh,01eh,01eh,012h,01eh,01eh,006h,01eh
	defb 01eh,00ch,01eh,01eh,018h,01eh,01eh,012h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0efh			; tile 04h
	defb 008h,034h,0a3h,004h,01ch,051h,04eh,0a8h
	defb 009h,036h,04ch,00bh,070h,094h,017h,0e8h
	defb 017h,0f0h,000h,03fh,0c0h,000h,01fh,0a0h			; tile 05h
	defb 020h,00fh,090h,010h,017h,090h,040h,070h
	defb 0a0h,050h,02fh,08fh,030h,050h,080h,01fh
	defb 0a0h,02fh,010h,0e0h,007h,008h,0e0h,007h			; tile 06h
	defb 008h,0e0h,007h,008h,0f8h,02fh,010h,038h
	defb 01fh,020h,0e8h,0efh,010h,01ch,01bh,0e4h
	defb 0b0h,09fh,060h,07ch,057h,0a8h,0f4h,0d7h			; tile 07h
	defb 0a8h,0f4h,0d7h,0a8h,07ch,05fh,020h,0f0h
	defb 01fh,060h,0f4h,056h,020h,0fdh,056h,020h
	defb 03ch,03bh,0c4h,038h,03fh,0c0h,038h,03fh			; tile 08h
	defb 0c0h,0f8h,0fbh,0c4h,03ch,039h,0c6h,038h
	defb 038h,0c3h,03ah,03ah,0c1h,03fh,03ah,0c5h
	defb 014h,0e4h,00ah,01ch,0e8h,007h,01ch,0e8h			; tile 09h
	defb 005h,00eh,0e8h,005h,00dh,0e9h,006h,06ah
	defb 02bh,0c5h,06fh,02ch,050h,06ch,029h,051h
	defb 0fch,038h,045h,0feh,0f8h,007h,00eh,008h			; tile 0Ah
	defb 0f7h,00eh,008h,0f7h,0fch,0fch,003h,0c2h
	defb 0d2h,035h,073h,043h,0a4h,073h,043h,0a4h
	defb 0c3h,000h,0c3h,02eh,010h,090h,03eh,000h			; tile 0Bh
	defb 081h,05dh,000h,0c1h,001h,000h,081h,0f9h
	defb 078h,0b9h,051h,040h,0b1h,059h,040h,0b9h
	defb 054h,057h,020h,054h,057h,028h,054h,057h			; tile 0Ch
	defb 028h,056h,054h,02bh,057h,054h,02bh,054h
	defb 054h,028h,057h,054h,028h,056h,054h,028h
	defb 078h,031h,041h,073h,022h,040h,0f3h,022h			; tile 0Dh
	defb 0c0h,0fbh,02ah,0c0h,0fah,02ah,0c0h,0f8h
	defb 028h,0c1h,0e1h,021h,0ceh,0a3h,023h,0d4h
	defb 073h,043h,0a4h,073h,043h,0a4h,073h,043h			; tile 0Eh
	defb 0a4h,073h,043h,0a4h,073h,043h,0a4h,0f2h
	defb 0e2h,025h,0f2h,0a2h,065h,0d3h,042h,085h
	defb 0a8h,080h,067h,0aeh,080h,067h,0ach,080h			; tile 0Fh
	defb 061h,0a9h,080h,063h,0a1h,080h,063h,0aah
	defb 080h,066h,092h,080h,076h,0d2h,0c0h,036h
	defb 09fh,080h,07fh,003h,000h,0ffh,07ah,002h			; tile 10h
	defb 0fdh,085h,001h,086h,003h,001h,002h,076h
	defb 002h,001h,0a6h,046h,041h,082h,000h,003h
	defb 0b3h,0a2h,045h,0b3h,0a2h,045h,0a7h,0a6h			; tile 11h
	defb 049h,0aah,0aah,050h,0bfh,0bah,040h,06fh
	defb 0eah,001h,07fh,0ach,043h,0beh,030h,08fh
	defb 0dbh,0c2h,005h,0a7h,082h,01dh,053h,003h			; tile 12h
	defb 024h,0b3h,003h,044h,0bbh,01bh,0c4h,096h
	defb 01eh,0c9h,07fh,07eh,081h,0ffh,09eh,021h
	defb 082h,078h,07fh,042h,000h,003h,0b5h,031h			; tile 13h
	defb 0b6h,0f9h,001h,0feh,002h,002h,0fdh,078h
	defb 000h,0ffh,084h,000h,087h,0b2h,000h,083h
	defb 0c3h,083h,003h,0e3h,0a3h,003h,0cch,08ch			; tile 14h
	defb 000h,040h,080h,07fh,0c0h,080h,000h,0ffh
	defb 03fh,08ch,0ffh,0bfh,019h,04bh,034h,034h
	defb 0c2h,0c0h,0c2h,0c7h,0c4h,0c2h,032h,030h			; tile 15h
	defb 002h,003h,002h,0fdh,003h,000h,003h,0feh
	defb 0fch,0cfh,0feh,0fch,09bh,0ffh,003h,000h
	defb 000h,03fh,040h,090h,01fh,040h,030h,01fh			; tile 16h
	defb 060h,0b0h,03fh,0c0h,080h,03fh,0c0h,000h
	defb 03fh,0c0h,000h,03fh,0c0h,0c0h,0ffh,000h
	defb 040h,040h,033h,07fh,07fh,000h,083h,000h			; tile 17h
	defb 07fh,0c0h,000h,000h,0ffh,0ffh,000h,000h
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,000h,0f3h,0ffh,0ffh,000h,0f8h,000h			; tile 18h
	defb 0ffh,000h,000h,000h,0ffh,0ffh,000h,000h
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 062h,07ch,000h,063h,07ch,001h,040h,07ch			; tile 19h
	defb 001h,041h,07dh,002h,0c3h,0fdh,002h,000h
	defb 0ffh,000h,000h,0fch,003h,003h,0f0h,00fh
	defb 09ah,020h,0a3h,0dah,020h,0a2h,0bbh,001h			; tile 1Ah
	defb 082h,092h,020h,0a3h,092h,000h,083h,0b6h
	defb 000h,087h,0b6h,000h,087h,094h,000h,087h
	defb 00ah,0e0h,018h,013h,0c0h,03bh,03fh,087h			; tile 1Bh
	defb 068h,063h,080h,043h,008h,000h,08fh,027h
	defb 000h,0bfh,0d8h,000h,0f8h,0a1h,006h,0e6h
	defb 01eh,012h,06dh,04dh,049h,0b6h,089h,089h			; tile 1Ch
	defb 076h,0a5h,005h,0fah,017h,017h,0e8h,0efh
	defb 00fh,0f0h,017h,007h,018h,0cah,002h,00dh
	defb 01fh,000h,0ffh,018h,000h,0f9h,018h,000h			; tile 1Dh
	defb 0fah,01bh,001h,0fch,01bh,001h,0fch,089h
	defb 080h,07bh,08ch,080h,07dh,08ch,080h,07ch
	defb 0f3h,003h,0fch,079h,001h,0feh,01ch,000h			; tile 1Eh
	defb 0dfh,00eh,000h,0cfh,007h,000h,0c7h,00fh
	defb 00fh,0cfh,047h,000h,087h,0e7h,000h,007h
	defb 090h,008h,0c8h,050h,000h,0c0h,060h,000h			; tile 1Fh
	defb 0c0h,06fh,00fh,0c0h,043h,000h,0cfh,030h
	defb 080h,060h,038h,080h,060h,018h,0c0h,038h
	defb 0c6h,0c0h,03eh,042h,040h,0beh,0e1h,0e0h			; tile 20h
	defb 01fh,0b9h,0a8h,057h,0ech,0c4h,00bh,0dah
	defb 082h,01dh,0f2h,082h,03dh,0c6h,086h,079h
	defb 063h,000h,003h,073h,000h,003h,039h,000h			; tile 21h
	defb 019h,0a1h,000h,0a9h,0e9h,008h,0d5h,0a9h
	defb 008h,0b5h,0e9h,008h,0b7h,049h,008h,0b7h
; B7CFh. 32 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_160:
	defb 0a5h,004h,08bh,0d5h,004h,09bh,0d4h,004h			; tile 00h
	defb 09bh,054h,004h,01bh,056h,006h,019h,056h
	defb 006h,019h,06eh,006h,009h,07eh,03ah,005h
	defb 0f1h,071h,08eh,056h,050h,02fh,0f6h,050h			; tile 01h
	defb 0afh,057h,050h,08fh,0d0h,0d0h,008h,0f3h
	defb 0d0h,02bh,059h,051h,0aah,076h,072h,08dh
	defb 0fch,0ffh,000h,0fch,0ffh,000h,00eh,00bh			; tile 02h
	defb 0f4h,0fah,00bh,0f0h,01eh,00bh,014h,0fch
	defb 00fh,0f0h,0cah,0cbh,030h,03bh,039h,0c2h
	defb 007h,0e0h,01fh,000h,0f8h,007h,002h,0f8h			; tile 03h
	defb 003h,004h,0f8h,001h,001h,0fdh,002h,000h
	defb 0fch,001h,002h,0fch,003h,003h,0fbh,000h
	defb 004h,0f8h,005h,007h,0fbh,004h,005h,0f9h			; tile 04h
	defb 006h,007h,0ffh,000h,003h,0ffh,000h,000h
	defb 0feh,000h,001h,0feh,001h,001h,0fch,001h
	defb 001h,0fch,000h,003h,0f8h,000h,007h,0f8h			; tile 05h
	defb 000h,00eh,0f4h,000h,00eh,0fch,000h,008h
	defb 0e0h,007h,00fh,0e7h,008h,01fh,0efh,010h
	defb 00fh,0f0h,00fh,01eh,0e0h,000h,038h,0c0h			; tile 06h
	defb 000h,038h,0c0h,01fh,02fh,0cfh,030h,03fh
	defb 0ffh,000h,03fh,0edh,012h,03eh,0e4h,009h
	defb 000h,0ffh,000h,000h,0ffh,000h,004h,0f0h			; tile 07h
	defb 007h,01fh,0e1h,002h,03ch,0c0h,006h,014h
	defb 0e1h,025h,031h,081h,005h,02bh,0c0h,04eh
	defb 016h,0c4h,03bh,02dh,0cdh,032h,010h,080h			; tile 08h
	defb 01fh,07eh,008h,016h,0bch,010h,02fh,0e3h
	defb 020h,007h,0f8h,0e0h,0d8h,062h,020h,050h
	defb 066h,086h,009h,045h,007h,008h,0d8h,00fh			; tile 09h
	defb 010h,088h,00fh,010h,0b0h,01fh,020h,010h
	defb 01fh,020h,020h,03fh,0c0h,0e0h,0ffh,000h
	defb 032h,034h,0c4h,0a2h,0b4h,044h,006h,0f0h			; tile 0Ah
	defb 000h,004h,0f0h,000h,000h,0f4h,004h,005h
	defb 0f0h,001h,005h,0f0h,001h,005h,0f0h,001h
	defb 0bdh,039h,0c6h,0dbh,0dbh,024h,07eh,018h			; tile 0Bh
	defb 0e7h,0d6h,0d0h,02fh,07eh,076h,089h,06bh
	defb 07bh,080h,042h,07bh,080h,046h,07bh,080h
	defb 046h,07bh,080h,0c6h,0fbh,000h,0dfh,06fh			; tile 0Ch
	defb 090h,0afh,021h,0c2h,0abh,021h,0d2h,0e3h
	defb 0e3h,01ch,031h,031h,0cah,03eh,01fh,0e0h
	defb 00ah,00bh,0e4h,0dch,01fh,0e0h,0e4h,003h			; tile 0Dh
	defb 0fch,0a4h,003h,03ch,030h,003h,03ch,0b2h
	defb 001h,03eh,09ah,001h,01eh,0d8h,001h,01eh
	defb 0d9h,000h,01fh,0fdh,03ch,03fh,06ch,000h			; tile 0Eh
	defb 00fh,074h,000h,007h,0b6h,000h,087h,0f8h
	defb 020h,081h,060h,060h,09fh,05fh,01fh,0e0h
	defb 07fh,07fh,080h,0f2h,0f0h,000h,0ach,020h			; tile 0Fh
	defb 0c0h,0ebh,0c0h,023h,0ach,080h,06fh,0b3h
	defb 083h,07ch,08dh,08dh,072h,0f9h,0f9h,004h
	defb 05bh,019h,0e4h,00dh,00dh,0d2h,0a3h,083h			; tile 10h
	defb 06ch,047h,0c0h,037h,032h,000h,0fbh,029h
	defb 000h,08dh,0c5h,030h,0b6h,0bbh,001h,082h
	defb 060h,03fh,000h,0a0h,0bfh,040h,0e1h,0f8h			; tile 11h
	defb 007h,0fah,018h,0e6h,0cbh,008h,016h,045h
	defb 004h,08bh,09bh,022h,0e5h,0bah,03ah,0fdh
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,07fh			; tile 12h
	defb 080h,040h,03fh,040h,0a0h,01fh,020h,090h
	defb 04fh,050h,070h,00fh,010h,048h,027h,028h
	defb 057h,009h,0cah,0adh,080h,061h,057h,0c0h			; tile 13h
	defb 031h,02ah,0e0h,018h,014h,0f0h,00ch,00ah
	defb 0f8h,006h,005h,0fch,003h,003h,0ffh,000h
	defb 00ah,002h,0cdh,0ffh,0c7h,038h,0b8h,0ffh			; tile 14h
	defb 000h,000h,07fh,080h,0c0h,07fh,080h,040h
	defb 07fh,000h,0a0h,03fh,0c0h,0e0h,0ffh,000h
	defb 0b8h,007h,088h,054h,003h,0c4h,0a8h,083h			; tile 15h
	defb 060h,05ah,0c1h,032h,02eh,0e1h,01eh,010h
	defb 0f1h,00eh,000h,0ffh,000h,000h,0ffh,000h
	defb 007h,0e0h,01fh,000h,0f8h,007h,005h,0f9h			; tile 16h
	defb 006h,00ah,0f0h,003h,006h,0f6h,001h,00bh
	defb 0fbh,004h,003h,0fbh,004h,002h,0fbh,000h
	defb 006h,0fbh,000h,006h,0fbh,000h,006h,0fbh			; tile 17h
	defb 004h,019h,0e1h,002h,015h,0e1h,016h,017h
	defb 0e7h,008h,00ah,0e2h,01dh,01fh,0fch,003h
	defb 00fh,0fah,000h,007h,0feh,000h,003h,0f0h			; tile 18h
	defb 000h,006h,0f0h,000h,006h,0f0h,000h,00ch
	defb 0e0h,000h,00ch,0e0h,000h,00fh,0efh,00fh
	defb 0ddh,005h,012h,08dh,00dh,002h,00ah,003h			; tile 19h
	defb 00ch,01ah,003h,01ch,032h,003h,03ch,034h
	defb 006h,039h,064h,006h,079h,064h,006h,079h
	defb 018h,0c0h,000h,018h,0c0h,000h,038h,0c0h			; tile 1Ah
	defb 000h,031h,080h,001h,039h,0e0h,041h,07dh
	defb 0e0h,001h,040h,000h,03fh,07fh,03fh,040h
	defb 0ffh,07fh,080h,079h,081h,07eh,0f6h,000h			; tile 1Bh
	defb 007h,0c3h,000h,003h,0c3h,000h,0ffh,079h
	defb 078h,087h,0feh,0feh,001h,0ffh,06fh,090h
	defb 001h,0ffh,000h,000h,0feh,001h,061h,086h			; tile 1Ch
	defb 079h,064h,004h,008h,053h,080h,098h,0a5h
	defb 000h,031h,027h,009h,028h,04fh,00fh,06eh
	defb 0f7h,027h,048h,0b5h,024h,0dbh,06ah,068h			; tile 1Dh
	defb 097h,080h,000h,0fbh,0f1h,041h,0b6h,0e9h
	defb 080h,079h,014h,000h,030h,0c5h,008h,0e9h
	defb 00ah,0f0h,008h,005h,0f0h,001h,012h,0e0h			; tile 1Eh
	defb 013h,004h,0e0h,007h,001h,0e1h,01eh,01eh
	defb 0ffh,000h,000h,0ffh,000h,000h,0ffh,000h
	defb 03bh,000h,0e3h,0c6h,0d0h,017h,064h,080h			; tile 1Fh
	defb 047h,069h,081h,04eh,012h,003h,09ch,0a4h
	defb 007h,0b8h,0c8h,00fh,0f0h,0f0h,0ffh,000h
; BACFh. 7 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_181:
	defb 07ah,078h,087h,0f9h,0f8h,006h,004h,0fch			; tile 00h
	defb 002h,002h,0feh,001h,001h,0ffh,000h,000h
	defb 0fch,003h,002h,0f8h,006h,001h,0f8h,004h
	defb 0dbh,0c9h,020h,06dh,06dh,092h,09fh,01fh			; tile 01h
	defb 060h,07fh,000h,0bfh,0d7h,0c0h,018h,02ah
	defb 020h,0cch,06ch,021h,057h,095h,011h,02fh
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh			; tile 02h
	defb 000h,080h,0ffh,000h,05ch,041h,0beh,025h
	defb 020h,051h,0d5h,012h,023h,0d7h,0d0h,0e8h
	defb 010h,090h,0aeh,03fh,09eh,0a1h,0e9h,00fh			; tile 03h
	defb 030h,008h,04fh,050h,058h,00fh,010h,0b0h
	defb 007h,098h,0b0h,007h,098h,040h,007h,0c8h
	defb 052h,011h,069h,0f9h,038h,0c4h,0f9h,0f8h			; tile 04h
	defb 004h,01ah,0f8h,006h,00ch,0fch,002h,005h
	defb 0fch,003h,002h,0feh,001h,001h,0ffh,000h
	defb 080h,07fh,080h,080h,07fh,080h,0c0h,03fh			; tile 05h
	defb 040h,0c0h,03fh,040h,060h,01fh,020h,060h
	defb 01fh,020h,090h,00fh,090h,070h,00fh,0d0h
	defb 0feh,0fdh,002h,0f4h,081h,006h,0e6h,000h			; tile 06h
	defb 007h,05eh,000h,01fh,060h,000h,07fh,09eh
	defb 01eh,0e1h,06dh,06dh,092h,0c9h,0c9h,024h
; BB77h. 20 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_18c:
	defb 05bh,09bh,08bh,09fh,05fh,04fh,0f9h,03dh			; tile 00h
	defb 021h,0feh,01fh,01eh,0ech,01dh,00ch,0e4h
	defb 035h,004h,084h,024h,044h,09fh,0dfh,01fh
	defb 09fh,090h,090h,03fh,0b0h,090h,07fh,060h			; tile 01h
	defb 020h,07fh,060h,020h,07fh,060h,020h,05fh
	defb 060h,0e0h,05fh,060h,0e0h,05fh,060h,0e0h
	defb 03eh,00fh,00eh,035h,095h,015h,034h,09fh			; tile 02h
	defb 014h,035h,095h,015h,03eh,01eh,01eh,02ch
	defb 014h,014h,029h,015h,011h,011h,025h,021h
	defb 024h,036h,045h,065h,077h,015h,00ch,07fh			; tile 03h
	defb 00ch,008h,02bh,008h,050h,053h,010h,0a0h
	defb 0bbh,080h,0a0h,0b1h,080h,080h,0b2h,080h
	defb 08dh,0a7h,009h,0a1h,0a5h,029h,0a9h,0adh			; tile 04h
	defb 0a1h,0c6h,0c6h,0c6h,048h,048h,053h,08fh
	defb 0adh,092h,09ch,0bdh,083h,091h,0b1h,08bh
	defb 0fdh,0ffh,02dh,024h,0feh,02ch,01eh,05eh			; tile 05h
	defb 01eh,09fh,09fh,09fh,09fh,09fh,09fh,0dch
	defb 0dch,0dch,07eh,07eh,07eh,03eh,03eh,03eh
	defb 07bh,07bh,07bh,0bch,0feh,03ch,02fh,06fh			; tile 06h
	defb 00fh,0cbh,0dbh,0cbh,0ach,0ffh,02ch,05fh
	defb 0ffh,0dfh,0dfh,0feh,0deh,02fh,0eeh,02eh
	defb 0efh,0eeh,0eeh,09fh,09eh,09eh,04fh,06eh			; tile 07h
	defb 00eh,0cfh,0e8h,008h,0afh,0e8h,068h,069h
	defb 0ebh,069h,099h,0f9h,099h,0f1h,0f1h,0f1h
	defb 00eh,0ceh,00eh,03eh,03eh,03eh,0c6h,0c7h			; tile 08h
	defb 0c6h,0c5h,0b7h,086h,0fdh,0bfh,0beh,0edh
	defb 0bfh,0aeh,0ech,0ebh,0cah,05eh,05eh,05eh
	defb 0ffh,080h,080h,057h,070h,040h,0c7h,0cch			; tile 09h
	defb 0c4h,0e7h,0ech,0e4h,067h,06ch,064h,08fh
	defb 0d8h,0c8h,0cfh,098h,088h,097h,038h,018h
	defb 0e1h,0f9h,001h,0e1h,0f9h,001h,0c3h,0f2h			; tile 0Ah
	defb 002h,0b3h,0f2h,012h,033h,0f2h,032h,006h
	defb 004h,004h,0c6h,0c4h,0c4h,0fch,0feh,0feh
	defb 097h,038h,018h,0b7h,038h,018h,077h,068h			; tile 0Bh
	defb 028h,037h,028h,068h,037h,028h,068h,06fh
	defb 050h,0d0h,0efh,0d0h,050h,0dfh,0e0h,060h
	defb 03eh,00fh,00eh,035h,095h,015h,034h,09fh			; tile 0Ch
	defb 014h,015h,0b5h,035h,01dh,02dh,02dh,01eh
	defb 027h,026h,01ch,021h,020h,01eh,023h,020h
	defb 0deh,023h,020h,0edh,013h,011h,0edh,013h			; tile 0Dh
	defb 011h,0edh,011h,010h,0edh,011h,010h,0efh
	defb 013h,013h,08ch,05ch,00ch,070h,0f0h,070h
	defb 056h,0e6h,062h,036h,067h,026h,030h,067h			; tile 0Eh
	defb 020h,030h,064h,023h,092h,036h,011h,0bah
	defb 032h,011h,098h,012h,031h,089h,04bh,058h
	defb 08dh,049h,058h,08ch,049h,058h,0a4h,045h			; tile 0Fh
	defb 04ch,0aeh,04ch,044h,0aeh,04ch,044h,0b6h
	defb 046h,042h,0b7h,046h,042h,0d7h,026h,022h
	defb 0dbh,023h,021h,0e3h,01bh,019h,0ffh,007h			; tile 10h
	defb 004h,0d3h,03bh,003h,0a9h,06dh,011h,0ach
	defb 06eh,010h,0f4h,036h,008h,0d9h,019h,001h
	defb 0e5h,036h,006h,0feh,03dh,03dh,0eeh,039h			; tile 11h
	defb 029h,0ceh,019h,009h,0feh,079h,079h,08fh
	defb 08ch,08ch,002h,0c2h,002h,081h,0f1h,001h
	defb 00ch,0c8h,009h,00ch,0c8h,009h,00ch,0c8h			; tile 12h
	defb 009h,019h,091h,013h,0d9h,0d1h,053h,0dbh
	defb 0d3h,0d1h,036h,027h,023h,037h,026h,022h
	defb 0e7h,0f6h,0f2h,09fh,0fch,084h,0c7h,0c4h			; tile 13h
	defb 0c4h,079h,079h,07eh,027h,027h,038h,02eh
	defb 0afh,030h,022h,02fh,020h,0f0h,0f3h,0f0h
; BD57h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_1a0:
	defb 0d8h,038h,038h,0dfh,03fh,03fh,0d1h,031h			; tile 00h
	defb 031h,0f7h,017h,037h,0d5h,035h,03fh,0f4h
	defb 014h,03eh,0fch,01ch,03eh,0f8h,036h,030h
	defb 0f9h,001h,005h,0f8h,004h,002h,0f8h,004h			; tile 01h
	defb 002h,0feh,006h,001h,0f8h,004h,000h,0fbh
	defb 003h,003h,0fdh,007h,007h,0fdh,003h,003h
	defb 003h,01bh,0a3h,012h,033h,04ah,032h,072h			; tile 02h
	defb 08bh,023h,063h,09bh,047h,0e7h,017h,007h
	defb 0c7h,037h,06ch,06ch,06ch,0b9h,0fbh,0f9h
	defb 048h,0deh,0e0h,041h,0cdh,0f2h,040h,040h			; tile 03h
	defb 05fh,001h,001h,020h,005h,027h,080h,025h
	defb 065h,016h,046h,067h,016h,044h,064h,014h
; BDB7h. 20 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_1a8:
	defb 00eh,00eh,0c0h,03eh,03eh,000h,0c6h,0c6h			; tile 00h
	defb 001h,0c5h,086h,001h,0e5h,086h,031h,0e5h
	defb 086h,031h,0cch,00eh,001h,0e4h,006h,030h
	defb 03bh,0dbh,0e0h,06bh,0ebh,080h,06fh,06fh			; tile 01h
	defb 0c0h,09fh,09fh,000h,0feh,0feh,000h,0fch
	defb 0fch,000h,000h,000h,001h,000h,000h,00fh
	defb 0c0h,080h,07fh,051h,030h,06fh,0f3h,0b1h			; tile 02h
	defb 04eh,0c2h,083h,07ch,043h,003h,07dh,061h
	defb 003h,07eh,0e0h,001h,07fh,0c0h,000h,07fh
	defb 001h,000h,0fch,08dh,004h,0f8h,08dh,08ch			; tile 03h
	defb 070h,041h,0c0h,03ch,045h,0c0h,03ch,0c1h
	defb 080h,07ch,00dh,080h,0fch,005h,000h,0fch
	defb 0ffh,00ch,00fh,0fch,01eh,01ch,0f9h,03fh			; tile 04h
	defb 038h,0d3h,03fh,070h,0b7h,04eh,0f1h,067h
	defb 085h,0e2h,0cfh,00ah,0c4h,09fh,014h,088h
	defb 09eh,06eh,07ch,09ah,06eh,078h,09ah,06eh			; tile 05h
	defb 078h,01ah,06eh,078h,09ah,06eh,0f8h,05ah
	defb 0aeh,0f8h,052h,0aeh,0f0h,036h,086h,0b0h
	defb 0fbh,084h,00fh,0f6h,088h,01eh,06ch,090h			; tile 06h
	defb 03ch,059h,0a1h,078h,0b3h,0c2h,071h,0e7h
	defb 085h,062h,0cfh,08ah,044h,09fh,094h,008h
	defb 04eh,0ceh,080h,05bh,0dfh,080h,055h,0dfh			; tile 07h
	defb 084h,04fh,0ceh,081h,042h,0cch,08fh,040h
	defb 0c0h,08fh,0d9h,048h,097h,05bh,0d8h,087h
	defb 00eh,00eh,000h,01bh,01fh,000h,015h,01fh			; tile 08h
	defb 004h,01fh,00eh,0f1h,002h,00ch,0ffh,0e0h
	defb 000h,0ffh,0f9h,003h,0feh,0dbh,0e3h,0dch
	defb 041h,0c0h,08fh,040h,0c0h,08fh,0ceh,04eh			; tile 09h
	defb 081h,0dbh,05fh,080h,0d5h,05fh,084h,0cfh
	defb 04eh,081h,0c2h,04ch,08fh,0c0h,040h,08fh
	defb 0f8h,000h,0ffh,0e0h,000h,0ffh,04eh,00eh			; tile 0Ah
	defb 0f1h,05bh,01fh,0e0h,015h,01fh,0e4h,01fh
	defb 00eh,0f1h,042h,00ch,0ffh,0e0h,000h,0ffh
	defb 0d9h,048h,097h,0dbh,058h,087h,0c3h,040h			; tile 0Bh
	defb 08fh,0c0h,040h,08fh,0ceh,04eh,081h,0dbh
	defb 05fh,080h,0d5h,05fh,084h,0cfh,04eh,091h
	defb 0f1h,003h,0feh,0dbh,0e3h,0dch,0f0h,000h			; tile 0Ch
	defb 0ffh,0e0h,000h,0ffh,04eh,00eh,0f1h,05bh
	defb 01fh,0e0h,015h,01fh,0e4h,01eh,00eh,0f0h
	defb 02eh,0ebh,000h,06fh,0e9h,000h,04fh,0cch			; tile 0Dh
	defb 000h,04fh,04ch,080h,0cfh,0cfh,000h,05ch
	defb 0dch,003h,05dh,0d9h,006h,0dfh,0dch,003h
	defb 0c1h,000h,07fh,0c3h,001h,07eh,0c2h,003h			; tile 0Eh
	defb 07ch,0c3h,003h,07dh,0c1h,003h,07eh,0d0h
	defb 0b1h,06fh,0f4h,0b0h,04fh,0ffh,080h,07fh
	defb 081h,000h,0fch,081h,080h,07ch,041h,0c0h			; tile 0Fh
	defb 03ch,041h,0c0h,03ch,0c1h,080h,07ch,00dh
	defb 084h,0f8h,00dh,00ch,0f0h,0fdh,000h,0feh
	defb 054h,050h,004h,0f4h,0d0h,024h,0edh,0c9h			; tile 10h
	defb 024h,0e7h,0c7h,030h,0f3h,0a3h,018h,0ffh
	defb 09eh,000h,0fbh,0ceh,000h,0bbh,0eeh,000h
	defb 0e1h,0e1h,000h,0c0h,0c0h,020h,0c0h,040h			; tile 11h
	defb 081h,0c1h,0c1h,000h,000h,000h,000h,000h
	defb 078h,000h,000h,000h,0f0h,001h,001h,0f8h
	defb 01fh,0c0h,000h,08fh,000h,0e0h,0cfh,000h			; tile 12h
	defb 0e0h,067h,080h,0f0h,007h,0c0h,0f0h,0f7h
	defb 00ch,0f8h,00fh,00ch,000h,0f9h,0f8h,000h
	defb 060h,041h,086h,063h,040h,08fh,066h,021h			; tile 13h
	defb 04fh,070h,023h,047h,072h,021h,047h,0b1h
	defb 013h,026h,0bbh,013h,020h,038h,090h,022h
; BF97h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_1bc:
	defb 081h,001h,07eh,080h,000h,07eh,080h,001h			; tile 00h
	defb 07fh,080h,001h,07fh,080h,001h,07eh,080h
	defb 081h,0feh,0c0h,0c1h,040h,0c0h,0c5h,0c0h
	defb 001h,003h,0ffh,001h,003h,0ffh,003h,003h			; tile 01h
	defb 0fdh,003h,003h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
; BFC7h. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_prison_b3_1c0:
	defb 038h,039h,040h,010h,011h,002h,010h,031h			; tile 00h
	defb 026h,010h,031h,026h,090h,0b0h,027h,0d0h
	defb 0f7h,020h,0d3h,0f7h,023h,0d0h,0f7h,020h
	defb 07ah,05eh,0b0h,07eh,076h,0a0h,03ch,02ch			; tile 01h
	defb 080h,000h,0c0h,000h,001h,0f1h,000h,007h
	defb 0c7h,000h,03fh,0bfh,000h,036h,0b6h,000h
; BFF7h. 9 bytes that no traced table reaches.
unrefd_bff7:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
