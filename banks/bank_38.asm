; Bank 38h at A000h. page_a000_38 maps it alone (banks 0, 1-3, 4-5 and 0C page it in to read).
; It is a data bank of many kinds: cell grids and blit lists, palette lists for set_colors, actor frame and offset tables, unpack streams, spawn record lists, pixel rows, glyph sheets, and the byte tables that pick them by pager_index, screen and gfx_id.

; A000h. Cell codes of a 2 by 4 grid. start_words_draw draws it at (A8h, 68h) with grid_lmmm3_page_40.
start_words_a:
	defb 01dh,018h,00bh,00bh
	defb 01eh,019h,00ah,00bh
; A008h. Cell codes of a 2 by 1 grid. start_words_draw draws it at (A8h, 84h).
start_words_b:
	defb 007h
	defb 008h
; A00Ah. Cell codes of a 2 by 5 grid. start_words_draw draws it at (A8h, 90h).
start_words_c:
	defb 01dh,016h,001h,012h,009h
	defb 01eh,017h,002h,013h,00ah
; A014h. Ten 4-byte records: source X, source Y, and a destination word. start_words_draw copies an 8 by 8 cell for each with lmmm.
start_words_cells:
	defb 068h,09eh,080h,048h
	defb 071h,09eh,050h,048h
	defb 078h,09eh,0b0h,048h
	defb 07fh,09eh,030h,048h
	defb 086h,09eh,078h,048h
	defb 093h,09eh,060h,048h
	defb 09ah,09eh,050h,048h
	defb 0a1h,09eh,030h,048h
	defb 0a8h,09eh,0a0h,048h
	defb 0b3h,09eh,020h,050h
; A03Ch. Cell codes of the 0Ah by 0Ch grid start_emblem_draw draws at (30h, 30h) with grid_lmmm3_page_40.
start_emblem_grid:
	defb 002h,002h,002h,002h,002h,010h,011h,012h,013h,001h,002h,002h
	defb 002h,002h,002h,009h,020h,014h,015h,016h,017h,002h,002h,002h
	defb 002h,002h,002h,018h,00ah,040h,00bh,041h,019h,021h,002h,002h
	defb 002h,002h,002h,002h,047h,03dh,00dh,00ch,00eh,024h,002h,002h
	defb 023h,025h,026h,027h,01ah,00fh,01bh,03ch,02ch,03eh,002h,002h
	defb 002h,028h,007h,029h,02ah,02bh,042h,043h,02dh,03fh,002h,002h
	defb 002h,002h,02eh,02fh,003h,006h,044h,045h,037h,002h,002h,002h
	defb 002h,002h,036h,035h,004h,01dh,01fh,034h,033h,002h,002h,002h
	defb 002h,002h,002h,030h,031h,004h,005h,004h,032h,002h,002h,002h
	defb 002h,002h,002h,002h,047h,038h,039h,022h,002h,002h,002h,002h
; A0B4h. 46 records of 5 bytes (source word, destination word, delay count), FFh ends the list. start_emblem_draw copies an 8 by 8 cell for each.
start_emblem_cells:
	defb 058h,0c0h,048h,078h,001h
	defb 058h,080h,040h,078h,001h
	defb 058h,0c8h,048h,080h,001h
	defb 058h,088h,040h,080h,001h
	defb 050h,090h,038h,080h,028h
	defb 050h,088h,038h,078h,028h
	defb 050h,080h,038h,070h,028h
	defb 050h,0b0h,048h,058h,028h
	defb 050h,0a0h,048h,050h,028h
	defb 050h,0b8h,050h,050h,028h
	defb 050h,0a8h,050h,048h,028h
	defb 058h,0d0h,048h,078h,001h
	defb 058h,090h,040h,078h,001h
	defb 058h,0d8h,048h,080h,001h
	defb 058h,098h,040h,080h,028h
	defb 050h,0c0h,060h,040h,028h
	defb 050h,0c8h,060h,038h,028h
	defb 050h,0d0h,068h,038h,028h
	defb 050h,0d8h,070h,038h,028h
	defb 050h,0e0h,070h,040h,028h
	defb 058h,050h,070h,048h,028h
	defb 058h,070h,070h,050h,028h
	defb 058h,0e0h,048h,078h,001h
	defb 058h,0a0h,040h,078h,001h
	defb 058h,0e8h,048h,080h,001h
	defb 058h,0a8h,040h,080h,028h
	defb 048h,0d0h,070h,048h,001h
	defb 048h,0d8h,070h,050h,028h
	defb 050h,0f8h,070h,058h,028h
	defb 058h,000h,070h,060h,028h
	defb 058h,008h,068h,060h,028h
	defb 058h,010h,068h,068h,028h
	defb 058h,018h,068h,070h,028h
	defb 058h,020h,060h,070h,028h
	defb 058h,028h,060h,078h,028h
	defb 058h,030h,058h,078h,028h
	defb 058h,040h,060h,080h,028h
	defb 058h,038h,058h,080h,028h
	defb 058h,068h,050h,080h,001h
	defb 058h,048h,058h,088h,001h
	defb 058h,060h,050h,088h,001h
	defb 058h,058h,048h,088h,001h
	defb 058h,0c0h,048h,078h,001h
	defb 058h,0b0h,040h,078h,001h
	defb 058h,0f0h,048h,080h,001h
	defb 058h,0b8h,040h,080h,001h
	defb 0ffh
; A19Bh. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_zanzibar_3f puts it at bosses.
boss_rec_black_color:
	defb boss_black_color,070h,060h,002h,008h,014h
; A1A1h. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_zanzibar_rear puts it at bosses.
boss_rec_heli:
	defb boss_heli,000h,040h,008h,007h,020h
; A1A7h. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_tower_30 puts it at bosses.
boss_rec_red_blaster:
	defb boss_red_blaster,018h,060h,003h,006h,080h
; A1ADh. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_tower_rear puts it at bosses.
boss_rec_predator:
	defb boss_predator,030h,060h,005h,004h,060h
; A1B3h. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_prison_b3 puts it at bosses.
boss_rec_metal_gear:
	defb boss_metal_gear,060h,060h,003h,009h,014h
; A1B9h. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_prison_b1 puts it at bosses.
boss_rec_night_sight:
	defb boss_night_sight,060h,060h,001h,008h,060h
; A1BFh. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_prison_b3 puts it at bosses+20h.
boss_rec_grey_fox:
	defb boss_grey_fox,080h,060h,003h,009h,030h
; A1C5h. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_prison_b3 puts it at bosses+40h.
boss_rec_big_boss:
	defb boss_big_boss,068h,0a0h,003h,007h,070h
; A1CBh. kind, pos_y, pos_x, cell0, cell1, hits. boss_load_prison_b1 puts it at bosses+20h.
boss_rec_pettrovich:
	defb boss_pettrovich,038h,0a0h,004h,008h,040h
; A1D1h. gfx_id for field_12, then the same six. boss_load_zanzibar_rear puts it at bosses+60h.
boss_rec_running_man:
	defb 029h,boss_running_man,070h,060h,003h,008h,028h
; A1D8h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_intro:
	defb 000h,000h,000h
	defb 001h,003h,004h
	defb 002h,004h,005h
	defb 003h,006h,007h
	defb 004h,047h,006h
	defb 005h,000h,005h
	defb 006h,000h,003h
	defb 007h,077h,007h
	defb 008h,012h,002h
	defb 009h,006h,000h
	defb 00ah,070h,000h
	defb 00bh,070h,007h
	defb 00ch,070h,003h
	defb 00dh,044h,004h
	defb 00eh,033h,003h
	defb 00fh,000h,000h
	defb 0ffh
; A209h. Palette list (index, R<<4|B, G; FFh ends it) that no traced code reaches.
unrefd_a209:
	defb 00dh,044h,004h
	defb 00eh,040h,000h
	defb 0ffh
; A210h. Palette list (index, R<<4|B, G; FFh ends it) that no traced code reaches.
unrefd_a210:
	defb 00dh,034h,004h
	defb 00eh,023h,003h
	defb 0ffh
; A217h. Palette list (index, R<<4|B, G; FFh ends it) that no traced code reaches.
unrefd_a217:
	defb 001h,000h,000h
	defb 002h,040h,000h
	defb 003h,020h,000h
	defb 004h,060h,000h
	defb 005h,077h,007h
	defb 006h,000h,000h
	defb 007h,070h,000h
	defb 008h,040h,000h
	defb 009h,000h,000h
	defb 00ah,070h,000h
	defb 00bh,050h,000h
	defb 00ch,030h,000h
	defb 00dh,030h,000h
	defb 00eh,020h,000h
	defb 0ffh
; A242h. The sign for evasion, two kanji (phase 1): 20 rows of 40 pixels, 1 bitplane.
; alert_sign_draw expands them with expand_bits.
alert_sign_evasion:
	defb 07fh,0ffh,0f7h,0ffh,0ffh,060h,000h,036h,000h,003h
	defb 060h,000h,036h,03fh,0e3h,063h,0feh,036h,030h,063h
	defb 063h,006h,036h,030h,063h,063h,006h,036h,030h,063h
	defb 063h,0feh,036h,03fh,0e3h,063h,000h,036h,000h,003h
	defb 060h,000h,037h,0ffh,0ffh,07fh,0ffh,0f6h,000h,000h
	defb 000h,001h,084h,03fh,018h,0e3h,0ffh,0f7h,033h,0ffh
	defb 023h,036h,060h,03fh,066h,003h,0f6h,070h,031h,0ffh
	defb 003h,01fh,0ffh,03fh,018h,0f3h,0f1h,083h,0f3h,0ffh
	defb 03fh,03fh,0f3h,0b3h,018h,033h,0f1h,083h,03fh,018h
	defb 07bh,031h,08fh,0e0h,000h,0efh,0ffh,0f4h,03fh,0ffh
; A2A6h. The sign for danger, two kanji (phase_alert and phase_lock): 20 rows of 40
; pixels, 1 bitplane. alert_sign_draw expands them with expand_bits.
alert_sign_danger:
	defb 003h,0c0h,000h,038h,030h,007h,0ffh,080h,0ffh,0f0h
	defb 01ch,00eh,007h,081h,0c0h,03fh,0ffh,0f0h,0ffh,0ffh
	defb 00ch,000h,000h,0cfh,0f8h,00ch,0ffh,080h,0cch,018h
	defb 00ch,0c1h,080h,0cch,018h,00ch,0cfh,081h,08ch,0f2h
	defb 018h,0c0h,033h,00ch,007h,070h,0ffh,0e2h,007h,0fch
	defb 07fh,01eh,007h,0f1h,0e0h,067h,03fh,006h,067h,038h
	defb 06eh,0e1h,0c6h,0ffh,0ffh,07fh,0ffh,0f7h,090h,0c2h
	defb 06ch,0ffh,0c6h,0cfh,0fch,066h,0cch,0c6h,06ch,0cch
	defb 067h,0ffh,0c7h,0ffh,0fch,06eh,0deh,0c6h,043h,0f0h
	defb 060h,073h,086h,03eh,01fh,063h,0c0h,0f6h,030h,003h
; A30Ah. Eight words. probe_group indexes it by B and adds the 6-byte group A selects.
; A is dir. Each group is three (dy, dx) samples. Reach ahead of the facing:
; B 0 and B 2: up 8, down 1, left 9, right 8. Standing, and the tuck's first probe.
; B 1: up 28, down 1, left 17, right 16. The crawl, while crouched.
; B 3: up 16, down 8, left 17, right 16.
; B 4: up 24, down 16, left 25, right 24.
; B 5: up 32, down 24. B 6: up 40, down 32. Those two are up and down only.
; B 7 is the align probe crouch_probe calls last.
probe_groups:
	defw probe_group_0
	defw probe_group_1
	defw probe_group_2
	defw probe_group_3
	defw probe_group_4
	defw probe_group_5
	defw probe_group_6
	defw probe_group_7
; A31Ah. 4 groups of three Y, X offsets (6 bytes each). probe_group tests three cells with them.
probe_group_0:
	defb 0f8h,0f8h,0f8h,000h,0f8h,007h
	defb 001h,0f8h,001h,000h,001h,007h
	defb 0f9h,0f7h,0fch,0f7h,000h,0f7h
	defb 0f9h,008h,0fch,008h,000h,008h
; A332h. 4 groups of three Y, X offsets (6 bytes each). probe_group tests three cells with them.
probe_group_1:
	defb 0e4h,0f8h,0e4h,000h,0e4h,007h
	defb 001h,0f8h,001h,000h,001h,007h
	defb 0f9h,0efh,0fch,0efh,000h,0efh
	defb 0f9h,010h,0fch,010h,000h,010h
; A34Ah. 4 groups of three Y, X offsets (6 bytes each). probe_group tests three cells with them.
probe_group_2:
	defb 0f8h,0f8h,0f8h,000h,0f8h,007h
	defb 001h,0f8h,001h,000h,001h,007h
	defb 0f9h,0f7h,0fch,0f7h,000h,0f7h
	defb 0f9h,008h,0fch,008h,000h,008h
; A362h. 4 groups of three Y, X offsets (6 bytes each). probe_group tests three cells with them.
probe_group_3:
	defb 0f0h,0f8h,0f0h,000h,0f0h,007h
	defb 008h,0f8h,008h,000h,008h,007h
	defb 0f9h,0efh,0fch,0efh,000h,0efh
	defb 0f9h,010h,0fch,010h,000h,010h
; A37Ah. 4 groups of three Y, X offsets (6 bytes each). probe_group tests three cells with them.
probe_group_4:
	defb 0e8h,0f8h,0e8h,000h,0e8h,007h
	defb 010h,0f8h,010h,000h,010h,007h
	defb 0f9h,0e7h,0fch,0e7h,000h,0e7h
	defb 0f9h,018h,0fch,018h,000h,018h
; A392h. 2 groups of three Y, X offsets (6 bytes each). probe_group tests three cells with them.
probe_group_5:
	defb 0e0h,0f8h,0e0h,000h,0e0h,007h
	defb 018h,0f8h,018h,000h,018h,007h
; A39Eh. 2 groups of three Y, X offsets (6 bytes each). probe_group tests three cells with them.
probe_group_6:
	defb 0d8h,0f8h,0d8h,000h,0d8h,007h
	defb 020h,0f8h,020h,000h,020h,007h
; A3AAh. 4 groups of three Y, X offsets (6 bytes each). probe_group tests three cells with them.
probe_group_7:
	defb 004h,0f8h,004h,000h,004h,007h
	defb 0f1h,0f8h,0f1h,000h,0f1h,007h
	defb 0f9h,00ch,0fch,00ch,000h,00ch
	defb 0f9h,0f4h,0fch,0f4h,000h,0f4h
; A3C2h. The grinder on Zanzibar B2, 10 rows of 2 cells. The first of four pictures.
grinder_grid_1:
	defb 0a2h,000h,0a8h,0a1h,0a7h,0a1h,0a8h,0a1h,0a8h,0a1h
	defb 0a8h,0a1h,0a7h,0a1h,0a8h,0a1h,0a8h,0a1h,0a8h,0a1h
; A3D6h. Cell codes of a 0Ah by 2 grid, one of the four grinder_draw draws at (10h, 68h).
grinder_grid_2:
	defb 0a2h,000h,0a3h,0a4h,0a5h,0a0h,0a6h,0a4h,0a6h,0a4h
	defb 0a3h,0a4h,0a6h,0a0h,0a6h,0a4h,0a6h,0a4h,0a3h,0a4h
; A3EAh. Cell codes of a 0Ah by 2 grid, one of the four grinder_draw draws at (10h, 68h).
grinder_grid_3:
	defb 0a2h,000h,0ach,0adh,0ach,0a1h,0ach,0adh,0a7h,0adh
	defb 0a7h,0adh,0ach,0a1h,0ach,0adh,0ach,0adh,0a7h,0adh
; A3FEh. Cell codes of a 0Ah by 2 grid, one of the four grinder_draw draws at (10h, 68h).
grinder_grid_4:
	defb 0a2h,000h,0a9h,0a1h,0aah,0abh,0a9h,0abh,0a9h,0abh
	defb 0a9h,0a1h,0aah,0abh,0a9h,0abh,0a9h,0abh,0a9h,0a1h
; A412h. Cell codes of the 8 by 20h grid hud_sheet_cells draws at (0, 80h) with grid_hmmm3_3_c0.
hud_sheet_cells:
	defb 001h,002h,003h,06eh,018h,019h,01ah,01bh,082h,083h,000h,06fh,079h,07ah,042h,043h,074h,00ch,0a3h,0a4h,094h,08fh,05eh,020h,008h,009h,000h,000h,011h,012h,098h,097h
	defb 000h,004h,005h,006h,01ch,01dh,01eh,01fh,084h,085h,00fh,010h,07bh,07ch,044h,045h,00dh,00eh,0a5h,0a6h,086h,087h,021h,022h,00ah,00bh,000h,000h,013h,014h,071h,041h
	defb 088h,089h,015h,016h,03dh,03eh,07eh,07fh,035h,08ch,033h,03ch,06ah,06bh,046h,047h,04eh,04fh,04ah,04bh,05ah,05bh,025h,026h,029h,02ah,02ch,02dh,060h,061h,063h,064h
	defb 08ah,08bh,070h,017h,03fh,040h,096h,081h,0a2h,036h,073h,007h,06ch,06dh,048h,049h,050h,051h,04ch,04dh,05ch,05dh,027h,028h,027h,02bh,02eh,02fh,062h,038h,065h,039h
	defb 000h,066h,000h,068h,03bh,09dh,03bh,09ah,03bh,0a7h,03bh,0a0h,099h,09fh,075h,078h,090h,030h,023h,024h,08dh,08eh,052h,053h,056h,057h,000h,000h,0f4h,0f0h,0f0h,0f1h
	defb 000h,067h,000h,069h,09ch,09eh,09ch,09bh,09ch,0a8h,09ch,0a1h,072h,03ah,05fh,034h,095h,091h,092h,093h,07dh,037h,054h,055h,058h,059h,000h,000h,0f2h,000h,000h,0f3h
	defb 0c5h,0c6h,0c8h,000h,000h,0e0h,0e1h,0e8h,0e9h,0ech,0edh,0e4h,0e5h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f2h,000h,000h,0f3h
	defb 0c5h,0c7h,0c9h,000h,000h,0e2h,0e3h,0eah,0ebh,0eeh,0efh,0e6h,0e7h,0d8h,0d9h,0dah,0dbh,0dch,0ddh,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f2h,000h,000h,0f3h
; A512h. Beam headers. Six bytes, then FFh ends the list. Byte 0 is the
; screen_id when gfx_id is 0, and is ignored for a room gfx. Bytes 1..4
; are the pattern ids beam_load copies to beam_pats. Byte 5 reloads
; beam_timer. beam_arm picks one of these four lists.
beam_hdrs:
	defb 00fh,000h,001h,002h,003h,020h  ; pager 3, screen 0Fh. Patterns 0, 1, 2, 3.
	defb 00bh,008h,008h,008h,008h,020h  ; pager 3, screen 0Bh. Pattern 8, four times.
	defb 014h,004h,005h,006h,007h,020h  ; pager 3, screen 14h. Patterns 4, 5, 6, 7.
	defb 0ffh
; A525h. gfx 31h, cell1 6. Room 31 screen 1. Patterns 9, 0A, 0B, 0C.
beam_hdr_31_6:
	defb 000h,009h,00ah,00bh,00ch,020h
	defb 0ffh
; A52Ch. gfx 31h, any cell1 other than 6 or 7. Room 31 screen 3 is
; cell1 8. Patterns 0D, 0E, 0F, 10h.
beam_hdr_31:
	defb 000h,00dh,00eh,00fh,010h,020h
	defb 0ffh
; A533h. gfx 0Dh. Patterns 11h, 12h, 13h, 14h.
beam_hdr_0d:
	defb 000h,011h,012h,013h,014h,020h
	defb 0ffh
; A53Ah. 21 words. beam_fill indexes it by A. Each word is a list of
; record indexes into beam_recs. FFh ends the list.
beam_lists:
	defw beam_pattern_00
	defw beam_pattern_01
	defw beam_pattern_02
	defw beam_pattern_03
	defw beam_pattern_04
	defw beam_pattern_05
	defw beam_pattern_06
	defw beam_pattern_07
	defw beam_pattern_08
	defw beam_pattern_09
	defw beam_pattern_0a
	defw beam_pattern_0b
	defw beam_pattern_0c
	defw beam_pattern_0d
	defw beam_pattern_0e
	defw beam_pattern_0f
	defw beam_pattern_10
	defw beam_pattern_11
	defw beam_pattern_12
	defw beam_pattern_13
	defw beam_pattern_14
; A564h. Pattern 0. Pager 3, screen 0Fh, step 0.
beam_pattern_00:
	defb 000h,001h,002h,003h,004h,005h,0ffh
; A56Bh. Pattern 1. Pager 3, screen 0Fh, step 1.
beam_pattern_01:
	defb 000h,001h,006h,007h,008h,009h,0ffh
; A572h. Pattern 2. Pager 3, screen 0Fh, step 2.
beam_pattern_02:
	defb 002h,006h,003h,007h,004h,005h,0ffh
; A579h. Pattern 3. Pager 3, screen 0Fh, step 3.
beam_pattern_03:
	defb 000h,001h,002h,008h,005h,0ffh
; A57Fh. Pattern 4. Pager 3, screen 14h, step 0.
beam_pattern_04:
	defb 001h,004h,005h,008h,0ffh
; A584h. Pattern 5. Pager 3, screen 14h, step 1.
beam_pattern_05:
	defb 003h,00ah,008h,009h,00bh,0ffh
; A58Ah. Pattern 6. Pager 3, screen 14h, step 2.
beam_pattern_06:
	defb 003h,00ah,004h,005h,008h,009h,00bh,0ffh
; A592h. Pattern 7. Pager 3, screen 14h, step 3.
beam_pattern_07:
	defb 00bh,003h,0ffh
; A595h. Pattern 8. Pager 3, screen 0Bh, all four steps.
beam_pattern_08:
	defb 000h,001h,006h,009h,00ch,0ffh
; A59Bh. Pattern 9. Room 31 screen 1, step 0.
beam_pattern_09:
	defb 001h,002h,00bh,00fh,010h,011h,0ffh
; A5A2h. Pattern 0Ah. Room 31 screen 1, step 1.
beam_pattern_0a:
	defb 003h,006h,00bh,00dh,00eh,00fh,011h,0ffh
; A5AAh. Pattern 0Bh. Room 31 screen 1, step 2.
beam_pattern_0b:
	defb 003h,00bh,00dh,00eh,00fh,010h,011h,0ffh
; A5B2h. Pattern 0Ch. Room 31 screen 1, step 3.
beam_pattern_0c:
	defb 001h,002h,00dh,00fh,011h,0ffh
; A5B8h. Pattern 0Dh. Room 31 screen 3, step 0.
beam_pattern_0d:
	defb 003h,00bh,00fh,010h,011h,0ffh
; A5BEh. Pattern 0Eh. Room 31 screen 3, step 1.
beam_pattern_0e:
	defb 001h,003h,00bh,00dh,010h,012h,0ffh
; A5C5h. Pattern 0Fh. Room 31 screen 3, step 2.
beam_pattern_0f:
	defb 001h,00dh,00eh,010h,0ffh
; A5CAh. Pattern 10h. Room 31 screen 3, step 3.
beam_pattern_10:
	defb 001h,00dh,00eh,00fh,013h,0ffh
; A5D0h. Pattern 11h. gfx 0Dh, step 0.
beam_pattern_11:
	defb 003h,00bh,00eh,00fh,010h,011h,0ffh
; A5D7h. Pattern 12h. gfx 0Dh, step 1.
beam_pattern_12:
	defb 003h,001h,00bh,00dh,00eh,010h,012h,0ffh
; A5DFh. Pattern 13h. gfx 0Dh, step 2.
beam_pattern_13:
	defb 001h,00dh,010h,00eh,0ffh
; A5E4h. Pattern 14h. gfx 0Dh, step 3.
beam_pattern_14:
	defb 001h,00dh,00eh,00fh,013h,0ffh
; A5EAh. Three screen ids, the same three as the first beam headers.
; beam_rect_pick matches the screen against them and uses the index to pick a
; word from beam_lists_3f.
beam_screens_3f:
	defb 00fh,00bh,014h
; A5EDh. Three words, each a list of record indexes into beam_recs.
beam_lists_3f:
	defw beam_list_0f
	defw beam_list_0b
	defw beam_list_14
; A5F3h. List of record indexes, FFh ends it. beam_rect_pick reads one per step.
beam_list_0f:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,0ffh
; A5FEh. List of record indexes, FFh ends it. beam_rect_pick reads one per step.
beam_list_0b:
	defb 000h,001h,006h,009h,00ch,0ffh
; A604h. List of record indexes, FFh ends it. beam_rect_pick reads one per step.
beam_list_14:
	defb 001h,003h,004h,005h,008h,009h,00ah,00bh,0ffh
; A60Dh. Room 31 screen 1, one rectangle per beam_step.
beam_list_31_1:
	defb 001h,002h,003h,006h,00bh,00dh,00eh,00fh,010h,011h,0ffh
; A618h. Room 31 screen 3, one rectangle per beam_step.
beam_list_31_3:
	defb 001h,003h,00bh,00dh,00eh,00fh,010h,011h,012h,013h,0ffh
; A623h. gfx 0Dh, one rectangle per beam_step.
beam_list_room_0d:
	defb 001h,003h,00bh,00dh,00eh,00fh,010h,011h,012h,013h,0ffh
; A62Eh. Twenty rectangles: Y, X, len_y, len_x. beam_line draws them
; in color 0Ah. len_y of 3 or more is vertical. Otherwise the line is
; horizontal and len_x is the length.
beam_recs:
	defb 08ah,040h,002h,020h
	defb 056h,02fh,02ah,002h
	defb 08bh,004h,002h,01ch
	defb 00ch,02fh,034h,002h
	defb 04bh,080h,002h,01eh
	defb 08bh,080h,002h,01eh
	defb 04bh,004h,002h,01ch
	defb 04bh,040h,002h,020h
	defb 056h,06fh,02ah,002h
	defb 096h,06fh,022h,002h
	defb 00ch,06fh,034h,002h
	defb 096h,02fh,022h,002h
	defb 08bh,080h,002h,03eh
	defb 04bh,040h,002h,040h
	defb 08ah,040h,002h,040h
	defb 00ch,08fh,034h,002h
	defb 056h,08fh,02ah,002h
	defb 096h,08fh,022h,002h
	defb 04bh,0a0h,002h,01eh
	defb 08bh,0a0h,002h,01eh
; A67Eh. One BCD count per pin kind, index = kind minus 1.
; item_stock_count returns the byte at A. pin_ammo is the only FFh: add_ammo
; runs instead of adding a count to that slot. Names are in pin.inc.
item_stock_counts:
	defb 030h                       ; pin_handgun
	defb 030h                       ; pin_smg
	defb 015h                       ; pin_grenade
	defb 000h                       ; pin_empty4
	defb 006h                       ; pin_stinger
	defb 005h                       ; pin_remote
	defb 005h                       ; pin_plastic
	defb 005h                       ; pin_mine
	defb 001h                       ; pin_camo
	defb 005h                       ; pin_gas
	defb 005h                       ; pin_mouse
	defb 001h                       ; pin_lighter
	defb 005h                       ; pin_empty13
	defb 001h                       ; pin_suppressor
	defb 001h                       ; pin_cigarettes
	defb 001h                       ; pin_binoculars
	defb 001h                       ; pin_night
	defb 001h                       ; pin_mask
	defb 001h                       ; pin_armor
	defb 001h                       ; pin_empty6
	defb 001h                       ; pin_oxygen
	defb 001h                       ; pin_detector
	defb 001h                       ; pin_glider
	defb 001h                       ; pin_cardboard
	defb 001h                       ; pin_bucket
	defb 001h                       ; pin_medicine
	defb 001h                       ; pin_tape
	defb 001h                       ; pin_snake_egg
	defb 001h                       ; pin_owl_egg
	defb 001h                       ; pin_brooch
	defb 001h                       ; pin_red
	defb 001h                       ; pin_blue
	defb 001h                       ; pin_green
	defb 001h                       ; pin_card1
	defb 001h                       ; pin_card2
	defb 001h                       ; pin_card3
	defb 001h                       ; pin_card4
	defb 001h                       ; pin_card5
	defb 001h                       ; pin_card6
	defb 001h                       ; pin_card7
	defb 001h                       ; pin_card8
	defb 001h                       ; pin_card9
	defb 001h                       ; pin_spray
	defb 001h                       ; pin_empty30
	defb 001h                       ; pin_cartridge
	defb 001h                       ; pin_ration1
	defb 001h                       ; pin_ration2
	defb 001h                       ; pin_ration3
	defb 0ffh                       ; pin_ammo
; A6AFh. Fifty words. pin_icon_place returns the word at 2*A (VRAM positions).
icon_places:
	defw 00080h,02080h,04080h,018b0h,05080h,06080h,07080h,08080h
	defw 09080h,0a080h,0b080h,0c080h,0d080h,0e080h,0f080h,00090h
	defw 01090h,02090h,03090h,018b0h,04090h,05090h,06090h,07090h
	defw 08090h,09090h,0a090h,0b090h,0b090h,0e090h,020a0h,030a0h
	defw 040a0h,050a0h,050a0h,050a0h,050a0h,050a0h,050a0h,050a0h
	defw 050a0h,050a0h,060a0h,018b0h,070a0h,080a0h,080a0h,080a0h
	defw 0a0a0h,090a0h
; A713h. One byte per pager. tile_shift_load stores the pager's byte at tile_set_shift.
zone_tile_shifts:
	defb 055h,07dh,07dh,055h,075h,055h,055h,05dh,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,055h,055h
; A727h. Eight bytes per pager, one per tile set. apply_idx stores the byte selected by
; idx0 at lim0 and the one selected by idx1 at lim1.
zone_tile_limits:
	defb 02bh,090h,010h,090h,048h,081h,012h,0a0h
	defb 035h,090h,081h,081h,081h,089h,010h,090h
	defb 017h,090h,090h,0a0h,0a0h,090h,020h,090h
	defb 020h,081h,001h,081h,001h,081h,001h,090h
	defb 025h,081h,090h,090h,008h,0a0h,001h,090h
	defb 040h,081h,020h,081h,001h,081h,001h,090h
	defb 023h,0e4h,001h,0b0h,001h,090h,001h,090h
	defb 04eh,0a2h,030h,0a0h,090h,081h,020h,081h
	defb 040h,081h,001h,081h,001h,081h,001h,081h
	defb 02bh,090h,010h,090h,048h,081h,012h,0a0h
	defb 030h,0a2h,02bh,090h,04eh,090h,025h,081h
	defb 020h,0b0h,025h,017h,030h,090h,001h,081h
	defb 020h,0b0h,025h,017h,030h,090h,001h,081h
	defb 020h,0b0h,025h,097h,017h,090h,001h,081h
	defb 020h,0b0h,025h,097h,030h,090h,001h,081h
	defb 020h,0b0h,025h,097h,030h,090h,001h,081h
	defb 020h,0b0h,025h,097h,030h,090h,001h,081h
	defb 04eh,0a2h,0c0h,090h,0a0h,0bah,0a0h,081h
	defb 050h,090h,001h,081h,001h,081h,001h,081h
	defb 076h,090h,020h,081h,040h,081h,001h,0a0h
; A7C7h. The cells of a sonar, 2 rows of 3.
sonar_cells:
	defb 0e7h,0ech,0e8h,0e9h,0eah,0ebh
; A7CDh. Where the sonars stand: zone, screen, Y, X. FFh ends it. Tower floor 10 screen
; 06h has two of them, but sonar_rooms has one record for it, which jumps between the
; two.
sonar_pictures:
	defb 003h,003h,068h,044h
	defb 003h,004h,078h,064h
	defb 003h,013h,068h,064h
	defb 004h,00bh,068h,044h
	defb 00ah,009h,048h,044h
	defb 00ah,00ah,048h,024h
	defb 00ch,006h,048h,034h
	defb 00ch,006h,088h,034h
	defb 0ffh
; A7EEh. Y and X offsets of an actor's sprites, by the first byte of each pair in the
; pictures.
sprite_offsets:
	defb 0e0h,0f8h,0f0h,0f8h,0e1h,0f8h,0f1h,0f8h,020h,010h,0e9h,0e8h,0e9h,0f8h
	defb 0e9h,008h,0f9h,0e8h,0f9h,0f8h,0f9h,008h,009h,0e8h,009h,0f8h,009h,008h
; A80Ah. The pictures of the actors, 25 words by kind from 1 (actors_draw_here).
actor_pictures:
	defw picture_guard
	defw picture_guard
	defw picture_guard
	defw picture_guard
	defw picture_guard
	defw picture_guard
	defw picture_guard
	defw picture_guard
	defw picture_guard
	defw picture_guard
	defw picture_sauna_man
	defw picture_guard
	defw 0,0,0					; kinds 0Dh to 0Fh do not exist
	defw picture_boy
	defw picture_girl
	defw picture_hamster
	defw picture_naval_mine
	defw picture_tank
	defw picture_camera
	defw picture_pigeon
	defw picture_pigeon_shadow
	defw picture_trash_bag
	defw picture_trash_bag
; A83Ch. kind_naval_mine, 4 frames. First byte: sprites per frame. Then each frame, two
; bytes per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_naval_mine:
	defb 002h,001h,0f0h,001h,0f4h,001h,0f8h,001h,0fch,001h,028h,001h,02ch,001h,030h,001h
	defb 038h
; A84Dh. kind_trash_bag, one frame. The word after it, for a kind 19h that does not
; exist, is the same. First byte: sprites per frame. Then each frame, two bytes per
; sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_trash_bag:
	defb 002h,001h,0e8h,001h,0ech
; A852h. kind_guard's picture, and the kinds whose word at A80Ah points here.
; Four sprites a frame: an index into the offset words at A7EEh, then the
; pattern number. Frame 0 faces forward with the arms at the sides. actors_draw
; draws that frame while anthem_hold is set in gfx_id 02h. The walk and
; the look-around follow it.
picture_guard:
	defb 004h,000h,040h,000h,044h,001h,048h,001h,04ch,002h,040h,002h,044h,003h,050h,003h
	defb 054h,000h,058h,000h,05ch,001h,060h,001h,064h,002h,058h,002h,05ch,003h,068h,003h
	defb 06ch,000h,070h,000h,074h,001h,078h,001h,07ch,002h,070h,002h,074h,003h,080h,003h
	defb 084h,000h,088h,000h,08ch,001h,090h,001h,094h,002h,088h,002h,08ch,003h,098h,003h
	defb 09ch,000h,0a0h,000h,0a4h,001h,048h,001h,04ch,000h,0a8h,000h,0ach,001h,048h,001h
	defb 04ch,000h,0c0h,000h,0c4h,001h,060h,001h,064h,000h,0c8h,000h,0cch,001h,060h,001h
	defb 064h,000h,0d0h,000h,0d4h,001h,078h,001h,07ch,000h,0d8h,000h,0dch,001h,078h,001h
	defb 07ch,000h,0b0h,000h,0b4h,001h,090h,001h,094h,000h,0b8h,000h,0bch,001h,090h,001h
	defb 094h
; A8D3h. kind_sauna_man, 7 frames. First byte: sprites per frame. Then each frame, two
; bytes per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_sauna_man:
	defb 004h,000h,040h,000h,044h,001h,048h,001h,04ch,002h,040h,002h,044h,003h,050h,003h
	defb 054h,000h,058h,000h,05ch,001h,060h,001h,064h,002h,058h,002h,05ch,003h,068h,003h
	defb 06ch,000h,070h,000h,074h,001h,078h,001h,07ch,000h,080h,000h,084h,001h,078h,001h
	defb 07ch,000h,088h,000h,08ch,001h,078h,001h,07ch
; A90Ch. kind_pigeon, 16 frames. First byte: sprites per frame. Then each frame, two
; bytes per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_pigeon:
	defb 002h,001h,040h,001h,044h,001h,048h,001h,04ch,001h,0a0h,001h,0a4h,001h,0a8h,001h
	defb 0ach,001h,050h,001h,054h,001h,058h,001h,05ch,001h,0b0h,001h,0b4h,001h,0b8h,001h
	defb 0bch,001h,060h,001h,064h,001h,068h,001h,06ch,001h,070h,001h,074h,001h,078h,001h
	defb 07ch,001h,080h,001h,084h,001h,088h,001h,08ch,001h,0c0h,001h,0c4h,001h,0c8h,001h
	defb 0cch
; A94Dh. kind_pigeon_shadow, 3 frames. First byte: sprites per frame. Then each frame,
; two bytes per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_pigeon_shadow:
	defb 001h,001h,090h,001h,094h,001h,098h
; A954h. kind_hamster, 8 frames. First byte: sprites per frame. Then each frame, two
; bytes per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_hamster:
	defb 002h,001h,040h,001h,044h,001h,048h,001h,04ch,001h,050h,001h,054h,001h,058h,001h
	defb 05ch,001h,060h,001h,064h,001h,068h,001h,06ch,001h,070h,001h,074h,001h,078h,001h
	defb 07ch
; A975h. kind_boy, 8 frames. First byte: sprites per frame. Then each frame, two bytes
; per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_boy:
	defb 002h,001h,040h,001h,044h,003h,048h,003h,04ch,001h,050h,001h,054h,003h,058h,003h
	defb 05ch,001h,060h,001h,064h,003h,068h,003h,06ch,001h,0a0h,001h,0a4h,003h,0a8h,003h
	defb 0ach
; A996h. kind_girl, 8 frames. First byte: sprites per frame. Then each frame, two bytes
; per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_girl:
	defb 002h,001h,070h,001h,074h,003h,078h,003h,07ch,001h,080h,001h,084h,003h,088h,003h
	defb 08ch,001h,090h,001h,094h,003h,098h,003h,09ch,001h,0b0h,001h,0b4h,003h,0b8h,003h
	defb 0bch
; A9B7h. kind_tank, one frame. First byte: sprites per frame. Then each frame, two bytes
; per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_tank:
	defb 012h,006h,040h,006h,044h,009h,048h,009h,04ch,00ch,050h,00ch,054h,005h,058h,005h
	defb 05ch,008h,060h,008h,064h,00bh,068h,00bh,06ch,007h,070h,007h,074h,00ah,078h,00ah
	defb 07ch,00dh,080h,00dh,084h
; A9DCh. kind_camera, 4 frames. First byte: sprites per frame. Then each frame, two
; bytes per sprite: an offset (sprite_offsets) and a pattern (actor_sprites_put).
picture_camera:
	defb 002h,001h,0f0h,001h,0f4h,001h,0f8h,001h,0fch,001h,0f8h,001h,0fch,001h,0f0h,001h
	defb 0f4h
; A9EDh. Cell codes of the 6 by 0Ch grid heli_picture_build_at blits.
heli_picture_cells:
	defb 0b8h,0ach,0adh,0aeh,08dh,082h
	defb 0afh,0b0h,0b1h,0b2h,0a6h,082h
	defb 0b3h,0b4h,0aah,0b5h,0a4h,083h
	defb 0b6h,0b9h,0c4h,0cdh,0a5h,084h
	defb 0bah,0c5h,0cch,0c6h,092h,085h
	defb 0bbh,0a8h,0c3h,0a7h,090h,08bh
	defb 0b7h,0bch,0c7h,0a9h,091h,086h
	defb 095h,0bdh,0c8h,0c9h,08ch,081h
	defb 096h,0beh,0bfh,0c0h,094h,081h
	defb 081h,0c1h,0c2h,0a3h,087h,081h
	defb 081h,089h,0abh,088h,08ah,081h
	defb 081h,081h,093h,081h,081h,081h
; AA35h. Stream for unpack: 262 bytes that expand to 391 bytes at E900h, the cells metal_gear_draw blits. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
metal_gear_cells_stream:
	defb 083h			; copy 3
	defb 040h,041h,003h
	defb 004h,000h			; 4 x 00h
	defb 084h			; copy 4
	defb 00ah,000h,00ch,042h
	defb 003h,000h			; 3 x 00h
	defb 086h			; copy 6
	defb 063h,094h,017h,018h,098h,06bh
	defb 004h,000h			; 4 x 00h
	defb 093h			; copy 19
	defb 076h,0a8h,017h,018h,08eh,03eh,000h,000h
	defb 001h,002h,024h,000h,000h,043h,044h,00ah
	defb 00ch,0ach,004h
	defb 003h,000h			; 3 x 00h
	defb 086h			; copy 6
	defb 064h,0b9h,095h,000h,099h,06ch
	defb 004h,000h			; 4 x 00h
	defb 092h			; copy 18
	defb 077h,09dh,03bh,02dh,03dh,03fh,000h,000h
	defb 039h,03ah,045h,025h,026h,0adh,046h,0bch
	defb 0aeh,004h
	defb 004h,000h			; 4 x 00h
	defb 086h			; copy 6
	defb 065h,096h,097h,000h,09ah,06dh
	defb 004h,000h			; 4 x 00h
	defb 091h			; copy 17
	defb 078h,079h,08dh,037h,0bbh,0bah,000h,000h
	defb 0afh,0b0h,006h,047h,048h,090h,049h,0a3h
	defb 027h
	defb 005h,000h			; 5 x 00h
	defb 087h			; copy 7
	defb 066h,019h,00fh,000h,09bh,06eh,03ch
	defb 003h,000h			; 3 x 00h
	defb 0d3h			; copy 83
	defb 07ah,09eh,036h,000h,08ch,087h,000h,000h
	defb 0b1h,0b2h,04ah,04bh,04ch,04dh,04eh,08fh
	defb 035h,00dh,00eh,000h,000h,067h,068h,028h
	defb 007h,000h,09ch,06fh,029h,000h,000h,033h
	defb 07bh,09fh,030h,000h,081h,082h,083h,000h
	defb 0b3h,0b4h,005h,04fh,050h,010h,051h,011h
	defb 0b5h,052h,053h,054h,000h,069h,06ah,02eh
	defb 000h,000h,008h,070h,071h,072h,00bh,07ch
	defb 07dh,02bh,000h,000h,032h,084h,085h,086h
	defb 055h,056h,057h,091h,0a9h,012h,058h,013h
	defb 092h,0aah,0abh
	defb 003h,000h			; 3 x 00h
	defb 081h			; copy 1
	defb 02fh
	defb 004h,000h			; 4 x 00h
	defb 087h			; copy 7
	defb 073h,074h,075h,07eh,02ah,07fh,009h
	defb 003h,000h			; 3 x 00h
	defb 08eh			; copy 14
	defb 031h,000h,02ch,000h,000h,059h,05ah,05bh
	defb 05ch,014h,015h,093h,0b6h,0b7h
	defb 017h,000h			; 23 x 00h
	defb 088h			; copy 8
	defb 05dh,016h,05eh,05fh,060h,0a2h,061h,062h
	defb 01ah,000h			; 26 x 00h
	defb 084h			; copy 4
	defb 017h,0c0h,0c1h,018h
	defb 01dh,000h			; 29 x 00h
	defb 082h			; copy 2
	defb 0a0h,0b8h
	defb 01eh,000h			; 30 x 00h
	defb 082h			; copy 2
	defb 0a1h,034h
	defb 01eh,000h			; 30 x 00h
	defb 082h			; copy 2
	defb 0bdh,0ffh
	defb 000h				; end
; AB3Bh. Nine words, by boss kind from 3 (boss_record_find). Each is a list with one
; byte per frame below 80h: the number of a record in boss_frame_offsets.
boss_frame_lists:
	defw boss_frames_black_color
	defw boss_frames_black_color
	defw boss_frames_night_sight
	defw boss_frames_red_blaster
	defw boss_frames_predator
	defw boss_frames_black_color
	defw boss_frames_grey_fox
	defw boss_frames_big_boss
	defw boss_frames_black_color
; AB4Dh. Night Sight. Records of boss_frame_offsets, one byte per frame.
boss_frames_night_sight:
	defb 006h,000h,006h,000h,006h,000h,006h,000h
; AB55h. Black Color, Running Man, Pettrovich and Ultrabox. Records of
; boss_frame_offsets.
boss_frames_black_color:
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 002h,002h,000h
; AB68h. Red Blaster. Records of boss_frame_offsets.
boss_frames_red_blaster:
	defb 003h,003h,003h,003h,003h,003h
; AB6Eh. Predator. Records of boss_frame_offsets.
boss_frames_predator:
	defb 007h,00fh,010h,011h,008h,009h,00ah,00bh,012h
; AB77h. Grey Fox. Records of boss_frame_offsets.
boss_frames_grey_fox:
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,000h,00ch,00dh,000h
; AB84h. Big Boss. Records of boss_frame_offsets.
boss_frames_big_boss:
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; AB9Ch. The same for the explosion, frames 80h to 82h, of any boss.
boss_frames_80:
	defb 00eh,000h,000h
; AB9Fh. 19 records: Y and X of the upper sprites from the place of the boss, then of
; the lower ones. A Y of 0 or 80h hides them. boss_record_find picks one by frame.
boss_frame_offsets:
	defb 0e1h,0f8h,0f1h,0f8h
	defb 0e2h,0f8h,0f2h,0f8h
	defb 0f1h,0f0h,0f8h,000h
	defb 0f1h,0f0h,0f1h,000h
	defb 0e1h,0fah,0f1h,0f8h
	defb 0e1h,0f6h,0f1h,0f8h
	defb 0e3h,0f8h,0f3h,0f8h
	defb 0f1h,0f8h,0e1h,0f8h
	defb 0f1h,0f8h,0f1h,0e8h
	defb 0f1h,0f8h,0f1h,008h
	defb 0f1h,0f8h,0f9h,0e8h
	defb 0f1h,0f8h,0f9h,008h
	defb 0e1h,0f5h,0f1h,0f8h
	defb 0e1h,0fbh,0f1h,0f8h
	defb 0e8h,0f8h,0e8h,0f8h
	defb 0f1h,0f8h,001h,0f8h
	defb 0f1h,0f8h,0f1h,0f0h
	defb 0f1h,0f8h,0f1h,000h
	defb 0f8h,0f8h,008h,0f8h
; ABEBh. Nine words, by boss kind from 3 (boss_patterns_find). Each is a list with two
; bytes per frame below 80h.
boss_pattern_lists:
	defw boss_patterns_black_color
	defw boss_patterns_running_man
	defw boss_patterns_night_sight
	defw boss_patterns_red_blaster
	defw boss_patterns_predator
	defw boss_patterns_pettrovich
	defw boss_patterns_grey_fox
	defw boss_patterns_big_boss
	defw boss_patterns_ultrabox
; ABFDh. Red Blaster. Two bytes per frame: the pattern of the upper sprite and of the
; lower one. The second color of each uses the pattern 4 higher (boss_attr_put). The
; lists below are the same.
boss_patterns_red_blaster:
	defb 040h,048h,050h,058h,060h,068h,070h,078h,098h,090h,0a8h,0a0h
; AC09h. Night Sight, 8 frames.
boss_patterns_night_sight:
	defb 040h,048h,050h,058h,060h,068h,070h,078h,080h,088h,090h,098h,0a0h,0a8h,0b0h,0b8h
; AC19h. Pettrovich, 12 frames.
boss_patterns_pettrovich:
	defb 040h,048h,040h,050h,058h,060h,058h,068h,070h,078h,070h,080h,0b8h,0c0h,0b8h,0c8h
	defb 088h,090h,098h,0a0h,0a8h,0b0h,0d0h,0d8h
; AC31h. Black Color, 19 frames.
boss_patterns_black_color:
	defb 040h,048h,040h,050h,060h,068h,060h,070h,080h,088h,080h,090h,0d0h,0d8h,0d0h,0e0h
	defb 040h,048h,058h,048h,060h,068h,078h,068h,080h,090h,098h,090h,0d0h,0e0h,0e8h,0e0h
	defb 0a0h,0b0h,0a8h,0b0h,0c0h,0c8h
; AC57h. Running Man, 9 frames.
boss_patterns_running_man:
	defb 040h,048h,040h,050h,040h,048h,040h,050h,058h,060h,058h,068h,058h,060h,058h,068h
	defb 070h,078h
; AC69h. Ultrabox, 12 frames.
boss_patterns_ultrabox:
	defb 040h,048h,040h,050h,060h,068h,060h,070h,080h,088h,080h,090h,0a0h,0a8h,0a0h,0b0h
	defb 058h,048h,078h,068h,098h,088h,0b8h,0a8h
; AC81h. Big Boss, 24 frames.
boss_patterns_big_boss:
	defb 040h,048h,040h,050h,068h,070h,068h,078h,090h,098h,090h,0a0h,0b8h,0c0h,0b8h,0c8h
	defb 058h,048h,060h,048h,080h,070h,088h,070h,0a8h,098h,0b0h,098h,0d0h,0c0h,0d8h,0c0h
	defb 040h,048h,050h,058h,060h,068h,070h,078h,090h,098h,0a0h,0a8h,0b8h,0b0h,0c8h,0c0h
; ACB1h. Predator, 9 frames.
boss_patterns_predator:
	defb 040h,068h,060h,088h,050h,078h,098h,0b0h,048h,070h,090h,0a8h,058h,080h,0a0h,0b8h
	defb 060h,088h
; ACC3h. Grey Fox, 13 frames.
boss_patterns_grey_fox:
	defb 040h,048h,040h,050h,060h,068h,060h,070h,080h,088h,080h,090h,0b0h,0b8h,0b0h,0c0h
	defb 058h,050h,078h,070h,098h,090h,0c8h,0c0h,0a0h,0a8h
; ACDDh. The same for the explosion, frames 80h to 82h, of any boss.
boss_patterns_80:
	defb 0c0h,0c0h,0c8h,0d0h,0d8h,0e0h
; ACE3h. 11 words, by boss kind from 1. boss_colors indexes them from ACE1h while the frame is below 80h. Each is an unpack stream of the boss's sprite colors. Kinds 1 and 2, the helicopter and Metal Gear, never get here and share Black Color's.
boss_color_streams:
	defw sprite_colors_black_color
	defw sprite_colors_black_color
	defw sprite_colors_black_color
	defw sprite_colors_running_man
	defw sprite_colors_night_sight
	defw sprite_colors_red_blaster
	defw sprite_colors_predator
	defw sprite_colors_pettrovich
	defw sprite_colors_grey_fox
	defw sprite_colors_big_boss
	defw sprite_colors_ultrabox
; ACF9h. Black Color. Stream for unpack: 27 bytes that expand to 64 bytes (colors boss_colors unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_black_color:
	defb 005h,005h			; 5 x 05h
	defb 081h			; copy 1
	defb 00bh
	defb 007h,005h			; 7 x 05h
	defb 002h,00bh			; 2 x 0Bh
	defb 081h			; copy 1
	defb 005h
	defb 008h,04eh			; 8 x 4Eh
	defb 005h,04bh			; 5 x 4Bh
	defb 002h,04ch			; 2 x 4Ch
	defb 081h			; copy 1
	defb 04eh
	defb 008h,005h			; 8 x 05h
	defb 008h,003h			; 8 x 03h
	defb 008h,04eh			; 8 x 4Eh
	defb 008h,04ch			; 8 x 4Ch
	defb 000h				; end
; AD14h. Running Man. Stream for unpack: 40 bytes that expand to 64 bytes (colors boss_colors unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_running_man:
	defb 085h			; copy 5
	defb 00dh,007h,007h,00dh,00bh
	defb 004h,007h			; 4 x 07h
	defb 004h,00dh			; 4 x 0Dh
	defb 002h,003h			; 2 x 03h
	defb 086h			; copy 6
	defb 00dh,04eh,048h,048h,04eh,04ch
	defb 004h,048h			; 4 x 48h
	defb 004h,04eh			; 4 x 4Eh
	defb 002h,04ch			; 2 x 4Ch
	defb 081h			; copy 1
	defb 04eh
	defb 008h,00dh			; 8 x 0Dh
	defb 002h,007h			; 2 x 07h
	defb 006h,003h			; 6 x 03h
	defb 008h,04eh			; 8 x 4Eh
	defb 002h,048h			; 2 x 48h
	defb 006h,04ch			; 6 x 4Ch
	defb 000h				; end
; AD3Ch. Night Sight. Stream for unpack: 25 bytes that expand to 64 bytes (colors boss_colors unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_night_sight:
	defb 002h,00dh			; 2 x 0Dh
	defb 005h,00bh			; 5 x 0Bh
	defb 002h,00dh			; 2 x 0Dh
	defb 083h			; copy 3
	defb 003h,00bh,00bh
	defb 004h,00ch			; 4 x 0Ch
	defb 00ch,04eh			; 12 x 4Eh
	defb 004h,043h			; 4 x 43h
	defb 008h,003h			; 8 x 03h
	defb 008h,00dh			; 8 x 0Dh
	defb 007h,04ch			; 7 x 4Ch
	defb 009h,04eh			; 9 x 4Eh
	defb 000h				; end
; AD55h. Red Blaster. Stream for unpack: 23 bytes that expand to 64 bytes. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_red_blaster:
	defb 082h			; copy 2
	defb 00dh,003h
	defb 004h,00dh			; 4 x 0Dh
	defb 00ah,00bh			; 10 x 0Bh
	defb 00bh,04eh			; 11 x 4Eh
	defb 005h,04ch			; 5 x 4Ch
	defb 082h			; copy 2
	defb 00dh,003h
	defb 004h,00dh			; 4 x 0Dh
	defb 00ah,00bh			; 10 x 0Bh
	defb 00bh,04eh			; 11 x 4Eh
	defb 005h,04ch			; 5 x 4Ch
	defb 000h				; end
; AD6Ch. Running Man, frame 8 and up. Stream for unpack: 9 bytes that expand to 64 bytes (colors boss_colors unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_running_man_8:
	defb 010h,003h			; 16 x 03h
	defb 010h,04ch			; 16 x 4Ch
	defb 010h,003h			; 16 x 03h
	defb 010h,04ch			; 16 x 4Ch
	defb 000h				; end
; AD75h. Predator. Stream for unpack: 20 bytes that expand to 64 bytes (colors boss_colors unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_predator:
	defb 006h,00dh			; 6 x 0Dh
	defb 082h			; copy 2
	defb 003h,00bh
	defb 003h,00dh			; 3 x 0Dh
	defb 005h,00bh			; 5 x 0Bh
	defb 005h,04eh			; 5 x 4Eh
	defb 081h			; copy 1
	defb 04ah
	defb 00ah,04eh			; 10 x 4Eh
	defb 010h,007h			; 16 x 07h
	defb 010h,049h			; 16 x 49h
	defb 000h				; end
; AD89h. Pettrovich, and Black Color in frame 12h. Stream for unpack: 26 bytes that expand to 64 bytes. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_pettrovich:
	defb 085h			; copy 5
	defb 007h,00bh,007h,007h,00bh
	defb 00bh,007h			; 11 x 07h
	defb 086h			; copy 6
	defb 048h,04ch,04bh,04ch,04ch,04bh
	defb 00ah,048h			; 10 x 48h
	defb 00ah,007h			; 10 x 07h
	defb 006h,003h			; 6 x 03h
	defb 00ah,048h			; 10 x 48h
	defb 006h,04ch			; 6 x 4Ch
	defb 000h				; end
; ADA3h. Grey Fox. Stream for unpack: 26 bytes that expand to 64 bytes. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_grey_fox:
	defb 081h			; copy 1
	defb 00dh
	defb 003h,00bh			; 3 x 0Bh
	defb 081h			; copy 1
	defb 00dh
	defb 008h,00bh			; 8 x 0Bh
	defb 003h,003h			; 3 x 03h
	defb 081h			; copy 1
	defb 04eh
	defb 003h,04ch			; 3 x 4Ch
	defb 082h			; copy 2
	defb 04ah,04ch
	defb 007h,04eh			; 7 x 4Eh
	defb 003h,04ch			; 3 x 4Ch
	defb 010h,003h			; 16 x 03h
	defb 010h,04ch			; 16 x 4Ch
	defb 000h				; end
; ADBDh. Big Boss. Stream for unpack: 37 bytes that expand to 64 bytes (colors boss_colors unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_big_boss:
	defb 081h			; copy 1
	defb 00dh
	defb 003h,007h			; 3 x 07h
	defb 002h,00bh			; 2 x 0Bh
	defb 081h			; copy 1
	defb 003h
	defb 003h,00dh			; 3 x 0Dh
	defb 087h			; copy 7
	defb 00bh,00bh,007h,003h,003h,00dh,04eh
	defb 003h,04ah			; 3 x 4Ah
	defb 002h,04ch			; 2 x 4Ch
	defb 006h,04eh			; 6 x 4Eh
	defb 002h,04ch			; 2 x 4Ch
	defb 002h,04eh			; 2 x 4Eh
	defb 009h,00dh			; 9 x 0Dh
	defb 007h,003h			; 7 x 03h
	defb 009h,04eh			; 9 x 4Eh
	defb 007h,04ch			; 7 x 4Ch
	defb 000h				; end
; ADE2h. Four words. boss_colors indexes them by the low bits of the timer for Big Boss in flames, frame 14h and up.
sprite_colors_flames:
	defw sprite_colors_flames_0
	defw sprite_colors_flames_1
	defw sprite_colors_flames_0
	defw sprite_colors_flames_3
; ADEAh. Stream for unpack: 9 bytes that expand to 64 bytes (the colors of a boss, for boss_colors). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_flames_0:
	defb 010h,00ah			; 16 x 0Ah
	defb 010h,00fh			; 16 x 0Fh
	defb 010h,00ah			; 16 x 0Ah
	defb 010h,00fh			; 16 x 0Fh
	defb 000h				; end
; ADF3h. Stream for unpack: 9 bytes that expand to 64 bytes (the colors of a boss, for boss_colors). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_flames_1:
	defb 010h,002h			; 16 x 02h
	defb 010h,00fh			; 16 x 0Fh
	defb 010h,002h			; 16 x 02h
	defb 010h,00fh			; 16 x 0Fh
	defb 000h				; end
; ADFCh. Stream for unpack: 9 bytes that expand to 64 bytes (the colors of a boss, for boss_colors). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_flames_3:
	defb 010h,009h			; 16 x 09h
	defb 010h,00fh			; 16 x 0Fh
	defb 010h,009h			; 16 x 09h
	defb 010h,00fh			; 16 x 0Fh
	defb 000h				; end
; AE05h. Ultrabox. Stream for unpack: 30 bytes that expand to 64 bytes (colors boss_colors unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_ultrabox:
	defb 004h,007h			; 4 x 07h
	defb 081h			; copy 1
	defb 00bh
	defb 008h,007h			; 8 x 07h
	defb 084h			; copy 4
	defb 003h,007h,007h,048h
	defb 003h,049h			; 3 x 49h
	defb 081h			; copy 1
	defb 04ch
	defb 007h,04bh			; 7 x 4Bh
	defb 002h,04ch			; 2 x 4Ch
	defb 002h,048h			; 2 x 48h
	defb 009h,007h			; 9 x 07h
	defb 007h,003h			; 7 x 03h
	defb 009h,048h			; 9 x 48h
	defb 007h,04ch			; 7 x 4Ch
	defb 000h				; end
; AE23h. Stream for unpack: 9 bytes that expand to 64 bytes (the colors of a boss, for boss_colors). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_boss_frame_80:
	defb 010h,00ah			; 16 x 0Ah
	defb 010h,00bh			; 16 x 0Bh
	defb 010h,00ah			; 16 x 0Ah
	defb 010h,00bh			; 16 x 0Bh
	defb 000h				; end
; AE2Ch. Stream for unpack: 9 bytes that expand to 64 bytes (the colors of a boss, for boss_colors). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
sprite_colors_boss_frame_82:
	defb 010h,003h			; 16 x 03h
	defb 010h,00ch			; 16 x 0Ch
	defb 010h,003h			; 16 x 03h
	defb 010h,00ch			; 16 x 0Ch
	defb 000h				; end
; AE35h. Stream for unpack: 3 bytes that expand to 64 bytes (the colors of a boss, for boss_colors). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes. The high-hits flash: 64 bytes of palette 07h.
sprite_colors_boss_flash:
	defb 040h,007h			; 64 x 07h
	defb 000h				; end
; AE38h. Stream for unpack: 3 bytes that expand to 64 bytes (the colors of a boss, for boss_colors). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes. The low-hits flash: 64 bytes of palette 0Ah.
sprite_colors_boss_flash_low:
	defb 040h,00ah			; 64 x 0Ah
	defb 000h				; end
; AE3Bh. Cell codes of the 6 by 5 grid bridge_broken_cells draws at (60h, 40h).
bridge_broken_grid:
	defb 065h,019h,01ch,01ch,06ch,055h
	defb 01ah,01bh,01bh,06dh,080h,080h
	defb 080h,05ah,080h,080h,080h,080h
	defb 080h,080h,05bh,05ch,080h,080h
	defb 064h,069h,020h,01fh,01fh,06dh
; AE59h. Cell codes of the 5 by 0Ch grid blast_dark_grid draws at (48h, 0) with grid_lmmm2_other_c0.
blast_dark_grid:
	defb 000h,000h,065h,096h,097h
	defb 0a1h,034h,037h,0bbh,0bah
	defb 000h,000h,000h,000h,066h
	defb 019h,00fh,0bdh,000h,000h
	defb 08ch,087h,000h,000h,000h
	defb 067h,068h,028h,007h,000h
	defb 000h,000h,081h,082h,083h
	defb 000h,000h,069h,06ah,02eh
	defb 000h,000h,000h,000h,032h
	defb 084h,085h,086h,000h,000h
	defb 02fh,000h,000h,000h,000h
	defb 000h,000h,031h,000h,02ch
; AE95h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
konami_logo_colors:
	defb 000h,000h,000h
	defb 001h,070h,003h
	defb 002h,060h,001h
	defb 003h,044h,004h
	defb 00fh,077h,007h
	defb 0ffh
; AEA5h. Glyph list logo_cells_draw draws at (40h, 40h): cell codes, FEh then an X step for the next row, FFh ends it.
konami_logo_cells:
	defb 001h,002h,003h,0feh,0f8h,004h,005h,006h,007h,0feh,0f0h,008h,009h,00ah,00bh,00eh
	defb 00fh,010h,011h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,0feh
	defb 000h,00ch,002h,00dh,012h,013h,014h,015h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh
	defb 02fh,030h,031h,032h,033h,034h,0feh,010h,016h,019h,017h,0feh,0f8h,018h,019h,01ah
	defb 0ffh
; AEE6h. 13 1bpp glyphs of 8 bytes. konami_logo_start draws them with glyph_run at (0, 8) in color 1.
konami_logo_tiles_orange:
	defb %00000111			; glyph 00h
	defb %00000111
	defb %00001111
	defb %00001111
	defb %00001111
	defb %00011111
	defb %00011111
	defb %00111111
	defb %11111111			; glyph 01h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111000			; glyph 02h
	defb %11111000
	defb %11110000
	defb %11110000
	defb %11110000
	defb %11100000
	defb %11100000
	defb %11100000
	defb %00000000			; glyph 03h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00000011
	defb %00001111
	defb %01111111
	defb %00111111			; glyph 04h
	defb %01111111
	defb %01111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111			; glyph 05h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111100
	defb %11110000
	defb %11000000
	defb %11000000			; glyph 06h
	defb %11000000
	defb %10000000
	defb %10000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; glyph 07h
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00000011
	defb %00000111
	defb %00001111
	defb %00001111
	defb %00001111			; glyph 08h
	defb %00111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111			; glyph 09h
	defb %11111111
	defb %11111111
	defb %11111110
	defb %11111100
	defb %11111000
	defb %11111000
	defb %11110000
	defb %11111000			; glyph 0Ah
	defb %11000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00011111			; glyph 0Bh
	defb %00011111
	defb %00011111
	defb %00111111
	defb %00111111
	defb %00111111
	defb %01111111
	defb %01111111
	defb %11110000			; glyph 0Ch
	defb %11100000
	defb %11100000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %10000000
	defb %10000000
; AF4Eh. 13 1bpp glyphs of 8 bytes. konami_logo_start draws them with glyph_run at (0, 70h) in color 2.
konami_logo_tiles_red:
	defb %00000000			; glyph 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00000001
	defb %00000011
	defb %01111111			; glyph 01h
	defb %01111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111			; glyph 02h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111110
	defb %11111110
	defb %11111100
	defb %10000000			; glyph 03h
	defb %10000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; glyph 04h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000111
	defb %00000011			; glyph 05h
	defb %00000111
	defb %00000111
	defb %00001111
	defb %00011111
	defb %00111111
	defb %11111111
	defb %11111111
	defb %11111111			; glyph 06h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111000
	defb %11111100			; glyph 07h
	defb %11111000
	defb %11111000
	defb %11110000
	defb %11100000
	defb %11000000
	defb %00000000
	defb %00000000
	defb %00000000			; glyph 08h
	defb %00000011
	defb %00001111
	defb %00011111
	defb %00111111
	defb %01111111
	defb %11111111
	defb %11111111
	defb %11111111			; glyph 09h
	defb %11111100
	defb %11110000
	defb %11100000
	defb %11000000
	defb %10000000
	defb %10000000
	defb %00000000
	defb %00000001			; glyph 0Ah
	defb %00000001
	defb %00000001
	defb %00000011
	defb %00000011
	defb %00000011
	defb %00000111
	defb %00000111
	defb %11111111			; glyph 0Bh
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111			; glyph 0Ch
	defb %11111110
	defb %11111110
	defb %11111100
	defb %11111100
	defb %11111100
	defb %11111000
	defb %11111000
; AFB6h. 26 1bpp glyphs of 8 bytes. konami_logo_start draws them with glyph_run at (0, D8h) in color 3.
konami_logo_tiles_letters:
	defb %00111100			; glyph 00h
	defb %00111100
	defb %01111000
	defb %01111000
	defb %01111001
	defb %11110011
	defb %11110111
	defb %11111111
	defb %00011111			; glyph 01h
	defb %00111110
	defb %01111100
	defb %11111001
	defb %11110011
	defb %11100011
	defb %11000011
	defb %10000111
	defb %00011111			; glyph 02h
	defb %01111111
	defb %11111000
	defb %11110000
	defb %11100000
	defb %11100000
	defb %11000000
	defb %11000000
	defb %11000000			; glyph 03h
	defb %11110000
	defb %11111000
	defb %01111000
	defb %01111000
	defb %01111001
	defb %01111001
	defb %01111001
	defb %01111111			; glyph 04h
	defb %01111111
	defb %11111111
	defb %11110111
	defb %11110111
	defb %11100111
	defb %11100111
	defb %11100111
	defb %00001111			; glyph 05h
	defb %00001111
	defb %00011110
	defb %00011110
	defb %00011110
	defb %00111100
	defb %00111100
	defb %00111100
	defb %00000011			; glyph 06h
	defb %00000111
	defb %00001111
	defb %00001110
	defb %00011110
	defb %00111100
	defb %00111000
	defb %01111000
	defb %11100000			; glyph 07h
	defb %11100000
	defb %11100000
	defb %11100000
	defb %11100000
	defb %11100001
	defb %11100001
	defb %11100001
	defb %01111110			; glyph 08h
	defb %01111110
	defb %11111110
	defb %11110110
	defb %11110110
	defb %11101110
	defb %11101110
	defb %11101110
	defb %00001111			; glyph 09h
	defb %00001111
	defb %00011111
	defb %00011101
	defb %00111101
	defb %00111011
	defb %01111011
	defb %01110011
	defb %11110001			; glyph 0Ah
	defb %11110001
	defb %11100011
	defb %11100011
	defb %11100011
	defb %11000111
	defb %11000111
	defb %11000111
	defb %11100000			; glyph 0Bh
	defb %11100000
	defb %11000000
	defb %11000000
	defb %11000000
	defb %10000000
	defb %10000000
	defb %10000000
	defb %00000001			; glyph 0Ch
	defb %00000001
	defb %00000001
	defb %00000011
	defb %00000011
	defb %00000011
	defb %00000111
	defb %00000111
	defb %11101111			; glyph 0Dh
	defb %11100111
	defb %11100111
	defb %11000111
	defb %11000111
	defb %11000011
	defb %10000011
	defb %10000011
	defb %10000111			; glyph 0Eh
	defb %10000111
	defb %10000111
	defb %11000111
	defb %11000111
	defb %11000111
	defb %11100011
	defb %11100000
	defb %10000000			; glyph 0Fh
	defb %10000000
	defb %10000001
	defb %10000001
	defb %10000011
	defb %11000111
	defb %11111111
	defb %11111110
	defb %11111011			; glyph 10h
	defb %11110011
	defb %11110011
	defb %11110111
	defb %11100111
	defb %11000111
	defb %10001111
	defb %00001111
	defb %11000111			; glyph 11h
	defb %11000111
	defb %11000111
	defb %10000111
	defb %10000111
	defb %10000111
	defb %00000111
	defb %00000111
	defb %01111000			; glyph 12h
	defb %01111000
	defb %01111001
	defb %11110001
	defb %11110011
	defb %11110111
	defb %11100111
	defb %11101111
	defb %01110000			; glyph 13h
	defb %11110000
	defb %11111111
	defb %11111111
	defb %11111111
	defb %10000000
	defb %10000000
	defb %00000000
	defb %11100011			; glyph 14h
	defb %11100011
	defb %11100011
	defb %11100111
	defb %11100111
	defb %11100111
	defb %11101111
	defb %11101111
	defb %11001110			; glyph 15h
	defb %11001110
	defb %11001111
	defb %10001111
	defb %10001111
	defb %10001111
	defb %00001111
	defb %00001111
	defb %11110111			; glyph 16h
	defb %11100111
	defb %11000111
	defb %11001111
	defb %10001111
	defb %10001111
	defb %00011110
	defb %00011110
	defb %10001111			; glyph 17h
	defb %10001111
	defb %10001111
	defb %00011110
	defb %00011110
	defb %00011110
	defb %00111100
	defb %00111100
	defb %00000111			; glyph 18h
	defb %00001000
	defb %00010111
	defb %00010100
	defb %00010111
	defb %00010100
	defb %00001000
	defb %00000111
	defb %10000000			; glyph 19h
	defb %01000000
	defb %00100000
	defb %10100000
	defb %00100000
	defb %10100000
	defb %01000000
	defb %10000000
; B086h. Twenty words, one per pager_index. Each is a list of 5-byte records that spawns_refill arms into actors at CE00h; FFh ends the list.
spawn_lists:
	defw spawns_zanzibar_exterior
	defw spawns_zanzibar_1f
	defw spawns_zanzibar_2f
	defw spawns_zanzibar_3f
	defw spawns_zanzibar_4f
	defw spawns_zanzibar_b1
	defw spawns_zanzibar_b2
	defw spawns_zanzibar_rear
	defw spawns_zanzibar_b3
	defw spawns_tower_exterior
	defw spawns_tower_rear
	defw spawns_floor_1
	defw spawns_floor_10
	defw spawns_floor_20
	defw spawns_none
	defw spawns_tower_roof
	defw spawns_none
	defw spawns_none
	defw spawns_prison_b3
	defw spawns_none
; B0AEh. List of 5-byte records truck_guards_load arms into the actor at D300h when in_truck is 0Dh; FFh ends it.
spawn_list_truck:
	defb kind_guard,040h,048h,000h,0c0h
	defb kind_guard,040h,078h,000h,0c0h
	defb kind_guard,070h,060h,000h,0c0h
	defb 0ffh
; B0BEh. Zanzibar exterior.
spawns_zanzibar_exterior:
	defb kind_guard,0adh,02bh,038h,000h
	defb kind_guard,029h,02bh,026h,001h
	defb kind_guard,012h,016h,036h,082h
	defb kind_guard,029h,06ch,038h,043h
	defb kind_guard,033h,08ah,037h,004h
	defb kind_guard,052h,08ch,048h,085h
	defb kind_guard,079h,0a6h,047h,046h
	defb kind_guard,061h,034h,047h,007h
	defb kind_guard,0abh,0a3h,046h,088h
	defb kind_guard,0a5h,043h,046h,009h
spawns_none:
	defb 0ffh
; B0F1h. Zanzibar 1F.
spawns_zanzibar_1f:
	defb kind_guard,079h,059h,017h,080h
	defb kind_guard,020h,09dh,016h,001h
	defb kind_guard,05dh,0a9h,025h,082h
	defb kind_guard,05dh,0aah,045h,083h
	defb kind_guard,0b5h,096h,028h,084h
	defb kind_guard,06fh,070h,026h,085h
	defb kind_guard,059h,091h,048h,047h
	defb kind_guard,078h,050h,038h,048h
	defb kind_guard,05fh,093h,046h,009h
	defb kind_guard,02ch,08fh,047h,00ah
	defb kind_guard,047h,08ch,059h,00bh
	defb kind_guard_tail,030h,090h,056h,04fh
	defb kind_camera,000h,000h,000h,000h	; track 0. Screen 0Eh.
	defb kind_camera,000h,000h,000h,001h	; track 1. Screen 0Ah.
	defb kind_guard_still,070h,010h,039h,000h	; screen 0Dh. The upper figure of the left pair.
	defb 0ffh
; B13Dh. Zanzibar 2F.
spawns_zanzibar_2f:
	defb kind_guard,081h,08bh,028h,040h
	defb kind_guard,070h,052h,026h,041h
	defb kind_guard,087h,02ch,046h,042h
	defb kind_guard,04ah,06ah,048h,043h
	defb kind_guard,04ch,04ah,046h,084h
	defb 0ffh
; B157h. Zanzibar 3F.
spawns_zanzibar_3f:
	defb kind_guard,030h,031h,035h,080h
	defb kind_guard,07ch,08eh,025h,041h
	defb kind_guard,03dh,030h,036h,082h
	defb kind_guard,04bh,0a9h,056h,003h
	defb kind_guard,050h,06eh,039h,007h
	defb kind_guard,070h,070h,039h,008h
	defb kind_guard,090h,070h,039h,009h
	defb kind_mask_z3f,0b0h,070h,017h,045h
	defb kind_mask_z3f_2,030h,0b0h,049h,046h
	defb kind_camera,000h,000h,000h,040h	; track 0. Reverses X. Screen 07h.
	defb kind_camera,000h,000h,000h,001h	; track 1. Screen 14h.
	defb 0ffh
; B18Fh. Zanzibar 4F.
spawns_zanzibar_4f:
	defb kind_guard,08bh,013h,035h,080h
	defb kind_guard,046h,0adh,036h,002h
	defb kind_guard,0aeh,00fh,047h,043h
	defb kind_guard_4f02,08eh,02eh,017h,084h	; screen 02h, cell (1,7). field_11 4.
	defb kind_guard_4f08,034h,08eh,028h,085h	; screen 08h, cell (2,8). field_11 5.
	defb kind_guard,07dh,036h,028h,006h
	defb kind_girl,0b4h,0a6h,025h,00bh
	defb kind_guard_4f16,0b0h,010h,057h,007h	; screen 16h, cell (5,7). field_11 7. Guard picture.
	defb kind_camera,000h,000h,000h,000h	; track 0. Screen 15h, the right wall.
	defb kind_camera,000h,000h,000h,001h	; track 1. Screen 0Dh.
	defb kind_guard_sleep,017h,04ch,038h,000h
	defb kind_guard_sleep,077h,04ch,038h,000h
	defb kind_guard_sleep,077h,074h,038h,000h
	defb kind_guard_sleep,017h,04ch,039h,000h
	defb kind_guard_sleep,017h,08ch,039h,000h
	defb kind_guard_sleep,077h,04ch,039h,000h
	defb kind_guard_sleep,037h,04ch,048h,000h
	defb kind_guard_sleep,037h,074h,048h,000h
	defb kind_guard_sleep,0a7h,074h,048h,000h
	defb 0ffh
; B1EFh. Zanzibar B1.
spawns_zanzibar_b1:
	defb kind_guard,036h,030h,046h,000h
	defb kind_guard,029h,010h,027h,041h
	defb kind_guard,02eh,08dh,047h,004h
	defb kind_guard,0ach,012h,028h,045h
	defb kind_guard,08fh,050h,038h,087h
	defb kind_guard,096h,0aeh,048h,088h
	defb kind_guard,031h,011h,048h,089h
	defb kind_camera,000h,000h,000h,000h	; track 0. Screen 06h.
	defb kind_camera,000h,000h,000h,001h	; track 1. Screen 00h.
	defb kind_camera,000h,000h,000h,002h	; track 2. Screen 03h.
	defb 0ffh
; B222h. Zanzibar B2.
spawns_zanzibar_b2:
	defb kind_boy,02ch,015h,027h,040h
	defb kind_boy,06fh,04eh,047h,041h
	defb kind_boy,04dh,05dh,0b6h,042h
	defb kind_girl,029h,0ach,0c7h,003h
	defb kind_boy,029h,04ch,0b9h,004h
	defb 0ffh
; B23Ch. List of 5-byte records, FFh ends it. Zone 07. The kind_boy on
; sheet 08 stands at the left edge, the screen right of 07, and warns about
; the swamp. The kind_boy on sheet 04, the hut under 09, talks about trucks.
spawns_zanzibar_rear:
	defb kind_boy,04ah,020h,028h,005h	; cell (2,8), sheet 08. field_11 05.
	defb kind_boy,08dh,0a1h,019h,006h	; cell (1,9), sheet 04. field_11 06.
	defb kind_guard,033h,0b3h,029h,040h
	defb kind_guard,038h,0aah,057h,041h
	defb kind_guard,075h,016h,057h,042h
	defb kind_guard,0a7h,088h,067h,043h
	defb kind_guard,01dh,03dh,067h,044h
	defb 0ffh
; B260h. List of 5-byte records, FFh ends it. kind_tank on Zanzibar B3 sheets 08, 03, and 04.
spawns_zanzibar_b3:
	defb kind_tank,080h,060h,056h,000h	; cell (5,6), sheet 08. field_11 0.
	defb kind_tank,020h,020h,036h,001h	; cell (3,6), sheet 03. field_11 1.
	defb kind_tank,020h,060h,037h,002h	; cell (3,7), sheet 04. field_11 2.
	defb 0ffh
; B270h. Tower exterior.
spawns_tower_exterior:
	defb kind_guard,09ch,015h,016h,040h
	defb kind_guard,057h,0a7h,016h,001h
	defb kind_guard,057h,035h,018h,002h
	defb kind_guard,05dh,0a7h,018h,043h
	defb kind_guard,054h,069h,018h,004h
	defb 0ffh
; B28Ah. Tower rear.
spawns_tower_rear:
	defb kind_guard,07bh,09ah,037h,040h
	defb kind_guard,07ch,023h,037h,041h
	defb kind_guard,05fh,017h,068h,084h
	defb kind_guard,073h,06fh,05ah,046h
	defb kind_guard,0b4h,04fh,06ah,007h
	defb kind_guard,079h,00dh,069h,008h
	defb kind_guard,02ch,051h,069h,049h
	defb kind_guard,020h,08fh,064h,04ah
; Kind 7. Cell byte 49h is cell0 4, cell1 9: screen 0Eh of zone 0Ah.
	defb kind_mask_prison,058h,050h,049h,04eh
	defb 0ffh
; B2B8h. Tower floor 1.
spawns_floor_1:
	defb kind_guard,03ah,064h,028h,040h
	defb kind_guard,067h,08fh,048h,081h
	defb kind_guard,02ch,03eh,047h,082h
	defb kind_guard,05bh,040h,046h,083h
	defb 0ffh
; B2CDh. Tower floor 10. The two guards have speed 3: they stand and look right.
spawns_floor_10:
	defb kind_boy,0aah,0a9h,038h,047h
	defb kind_boy,054h,010h,037h,088h
	defb kind_boy,0aeh,0ach,048h,089h
	defb kind_boy,054h,010h,047h,04ah
	defb kind_guard,030h,050h,036h,0c0h
	defb kind_guard,050h,050h,036h,0c0h
	defb 0ffh
; B2ECh. Tower floor 20.
spawns_floor_20:
	defb kind_guard,0adh,070h,037h,000h
	defb kind_guard,0a8h,051h,057h,041h
	defb kind_guard,089h,00ch,057h,082h
	defb kind_guard,080h,06ch,048h,043h
	defb kind_camera,000h,000h,000h,040h	; track 0. Reverses X. Screen 02h.
	defb kind_camera,000h,000h,000h,041h	; track 1. Reverses X. Screen 04h.
	defb 0ffh
; B30Bh. Tower roof.
spawns_tower_roof:
	defb kind_pigeon,000h,000h,046h,000h
	defb kind_pigeon_shadow,000h,000h,046h,000h
	defb 0ffh
; B316h. Prison B3.
spawns_prison_b3:
	defb kind_guard_still,040h,070h,077h,000h
	defb kind_guard_still,050h,040h,077h,000h
	defb kind_guard_still,050h,0a0h,077h,000h
	defb 0ffh
; B326h. 19 records of a gfx_id and its spawn list, FFh ends the table. load_room_spawns matches gfx_id (room_spawns_find) and arms the list at D300h,
; or at CE00h for room 39h (the hamsters) while story_hamsters_left is set. Was id_table_b326.
room_spawn_lists:
	defb 002h				; gfx_id 02h
	defw spawns_room_02
	defb 009h				; gfx_id 09h
	defw spawns_room_09
	defb 00fh				; gfx_id 0Fh
	defw spawns_room_0f
	defb 010h				; gfx_id 10h
	defw spawns_room_10
	defb 013h				; gfx_id 13h
	defw spawns_room_13
	defb 014h				; gfx_id 14h
	defw spawns_room_14
	defb 015h				; gfx_id 15h
	defw spawns_room_15
	defb 026h				; gfx_id 26h
	defw spawns_room_26
	defb 029h				; gfx_id 29h
	defw spawns_room_29
	defb 02bh				; gfx_id 2Bh
	defw spawns_room_2b
	defb 02dh				; gfx_id 2Dh
	defw spawns_room_2d
	defb 02eh				; gfx_id 2Eh
	defw spawns_room_2e
	defb 02fh				; gfx_id 2Fh
	defw spawns_room_2f
	defb 030h				; gfx_id 30h
	defw spawns_room_30
	defb 031h				; gfx_id 31h
	defw spawns_room_31
	defb 032h				; gfx_id 32h
	defw spawns_room_32
	defb 036h				; gfx_id 36h
	defw spawns_room_36
	defb 037h				; gfx_id 37h
	defw spawns_room_37
	defb 039h				; gfx_id 39h
	defw spawns_room_39
	defb 0ffh
; B360h. Room 02h.
spawns_room_02:
	defb kind_guard,06ah,01bh,017h,00dh
	defb kind_guard,06dh,0aah,017h,00eh
	defb 0ffh
; B36Bh. Room 09h.
spawns_room_09:
	defb kind_girl,060h,060h,017h,010h
	defb 0ffh
; B371h. Room 0Fh.
spawns_room_0f:
	defb kind_boy,060h,040h,017h,011h
	defb kind_boy,060h,090h,017h,012h
	defb 0ffh
; B37Ch. Room 10h.
spawns_room_10:
	defb kind_girl,060h,060h,017h,013h
	defb 0ffh
; B382h. Room 13h.
spawns_room_13:
	defb kind_girl,070h,060h,017h,014h
	defb 0ffh
; B388h. Room 14h.
spawns_room_14:
	defb kind_girl,080h,040h,017h,015h
	defb kind_boy,080h,080h,017h,016h
	defb 0ffh
; B393h. Room 15h.
spawns_room_15:
	defb kind_girl,060h,05ch,017h,017h
	defb 0ffh
; B399h. Room 26h.
spawns_room_26:
	defb kind_girl,060h,060h,016h,018h
	defb 0ffh
; B39Fh. Room 29h.
spawns_room_29:
	defb kind_boy,060h,040h,018h,019h
	defb kind_girl,080h,090h,018h,01ah
	defb 0ffh
; B3AAh. Room 2Bh.
spawns_room_2b:
	defb kind_boy,060h,060h,017h,01bh
	defb 0ffh
; B3B0h. Room 2Dh.
spawns_room_2d:
	defb kind_tank,080h,060h,027h,003h	; room 2Dh, cell (2,7). field_11 3.
	defb 0ffh
; B3B6h. Room 2Eh. The two wear gas masks: the room loads no sprites of its own, and its
; door is on Tower rear screen 17h, whose guards have them (guards_masked). By the
; elevator Snake finds nobody, because only enter_room loads this list.
spawns_room_2e:
	defb kind_guard,030h,020h,017h,04ch
	defb kind_guard,050h,0b0h,017h,04dh
	defb 0ffh
; B3C1h. Room 2Fh.
spawns_room_2f:
	defb kind_boy,059h,040h,017h,01ch
	defb kind_boy,080h,080h,017h,01dh
	defb 0ffh
; B3CCh. Room 30h.
spawns_room_30:
	defb kind_boy,059h,035h,017h,01eh
	defb kind_girl,080h,050h,017h,01fh
	defb kind_girl,060h,080h,017h,020h
	defb 0ffh
; B3DCh. gfx_id 31h. Tower rear screen 01h. Two cameras, FFh ends the list.
spawns_room_31:
	defb kind_camera,000h,000h,000h,000h	; track 0. X 1Ah, looks right.
	defb kind_camera,000h,000h,000h,001h	; track 1. X A9h, looks left.
	defb 0ffh
; B3E7h. Room 32h.
spawns_room_32:
	defb kind_guard,079h,088h,017h,004h
	defb 0ffh
; B3EDh. Room 36h.
spawns_room_36:
	defb kind_boy,060h,060h,017h,021h
	defb 0ffh
; B3F3h. Room 37h.
spawns_room_37:
	defb kind_boy,060h,060h,017h,022h
	defb 0ffh
; B3F9h. Room 39h.
spawns_room_39:
	defb kind_hamster,038h,048h,027h,000h
	defb kind_hamster,038h,060h,027h,001h
	defb kind_hamster,040h,068h,027h,002h
	defb kind_hamster,050h,040h,027h,003h
	defb kind_hamster,050h,078h,027h,004h
	defb kind_hamster,060h,058h,027h,005h
	defb kind_hamster,068h,040h,027h,006h
	defb kind_hamster,068h,078h,027h,007h
	defb kind_hamster,078h,048h,027h,008h
	defb kind_hamster,078h,060h,027h,009h
	defb kind_hamster,080h,070h,027h,00ah
	defb 0ffh
; B431h. The naval mines of Zanzibar B2: cell, Y and X. FFh ends the list.
naval_mine_recs:
	defb 026h,080h,040h
	defb 026h,090h,070h
	defb 026h,0a0h,090h
	defb 026h,090h,0a0h
	defb 027h,0a0h,040h
	defb 027h,090h,070h
	defb 027h,080h,0a0h
	defb 038h,030h,030h
	defb 038h,050h,030h
	defb 038h,070h,030h
	defb 038h,090h,030h
	defb 038h,020h,070h
	defb 038h,040h,070h
	defb 038h,060h,070h
	defb 038h,080h,070h
	defb 0b5h,048h,018h
	defb 0b5h,048h,028h
	defb 0b5h,048h,038h
	defb 0b6h,080h,020h
	defb 0b6h,080h,030h
	defb 0b6h,080h,040h
	defb 0b7h,0a8h,020h
	defb 0b7h,0a8h,030h
	defb 0b7h,0a8h,040h
	defb 0b8h,0b8h,030h
	defb 0b8h,0b8h,040h
	defb 0b8h,0b8h,050h
	defb 0c5h,060h,050h
	defb 0c5h,070h,050h
	defb 0c5h,080h,050h
	defb 0c5h,090h,050h
	defb 0c5h,0a0h,050h
	defb 0ffh
; B492h. 18 by 14 pictures of those screens, one color per nibble: 7 is white, a figure.
; 1F has single dots for screens 08h and 0Dh, 4F whole crowds.
radar_picture_4f_1:
	defb 0e7h,077h,000h,000h,0eeh,0eeh,0eeh,0eeh,0eeh,0e7h,077h,000h,000h,0eeh
	defb 0eeh,0eeh,0eeh,0eeh,0e7h,077h,000h,000h,077h,077h,077h,077h,07eh,0e7h
	defb 077h,000h,000h,077h,077h,077h,077h,07eh,0e7h,077h,000h,000h,077h,077h
	defb 077h,077h,07eh,0e7h,077h,000h,000h,007h,077h,077h,077h,07eh,0e7h,077h
	defb 000h,000h,000h,000h,000h,000h,00eh,0e7h,077h,070h,000h,000h,000h,000h
	defb 000h,00eh,0e7h,077h,077h,000h,000h,000h,000h,000h,00eh,0e7h,077h,077h
	defb 000h,000h,000h,000h,000h,00eh,0e7h,077h,077h,000h,000h,000h,000h,000h
	defb 00eh,0e7h,077h,077h,077h,077h,077h,077h,077h,07eh,0e7h,077h,077h,077h
	defb 077h,077h,077h,077h,07eh,0e7h,077h,077h,077h,077h,077h,077h,077h,07eh
; B510h. Four-bit pixel rows radar_figures_put draws for pager other than 1 and a first byte of 2.
radar_picture_4f_2:
	defb 0e7h,070h,000h,077h,070h,000h,077h,077h,07eh,0e7h,070h,000h,077h,070h
	defb 000h,077h,077h,07eh,0e7h,070h,000h,077h,070h,000h,077h,077h,07eh,0e7h
	defb 070h,000h,077h,070h,000h,077h,077h,07eh,0e7h,070h,000h,077h,070h,000h
	defb 077h,077h,07eh,0e7h,070h,000h,077h,070h,000h,077h,077h,07eh,0e7h,070h
	defb 000h,077h,070h,000h,077h,077h,07eh,0e7h,070h,000h,077h,070h,000h,077h
	defb 077h,07eh,0e7h,070h,000h,077h,070h,000h,077h,077h,07eh,0e0h,000h,000h
	defb 077h,070h,000h,077h,077h,07eh,0e0h,000h,000h,077h,070h,000h,077h,077h
	defb 07eh,0e0h,000h,000h,077h,070h,000h,077h,077h,07eh,0e0h,000h,000h,000h
	defb 000h,000h,000h,000h,00eh,0e0h,000h,000h,000h,000h,000h,000h,000h,00eh
; B58Eh. Four-bit pixel rows radar_figures_put draws for pager 1 and a first byte above 1.
radar_picture_1f_2:
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0e0h,000h
	defb 000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,07eh,0eeh
	defb 0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e0h,000h,000h
	defb 000h,000h,00eh,0eeh,0eeh,0eeh,0e7h,000h,000h,000h,000h,07eh,0eeh,0eeh
	defb 0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h
	defb 000h,00eh,0eeh,0eeh,0eeh,0e7h,000h,000h,000h,000h,07eh,0eeh,0eeh,0eeh
; B60Ch. Four-bit pixel rows radar_figures_put draws for pager 1 and a first byte of 1.
radar_picture_1f_1:
	defb 0e7h,000h,000h,000h,000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h
	defb 00eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e7h
	defb 000h,000h,000h,000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh
	defb 0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e7h,000h
	defb 000h,000h,000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh
	defb 0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e7h,000h,000h
	defb 000h,000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh
	defb 0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e7h,000h,000h,000h
	defb 000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh
; B68Ah. What the nine screens on the radar get when Snake is on a cell of Zanzibar 4F,
; three rows of three. A step right in the list is a step in cell1. 0 is nothing.
radar_figures_4f_c:
	defb 000h,000h,000h,000h,000h
; B68Fh. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
radar_figures_4f_b:
	defb 000h,000h,000h,000h,000h
; B694h. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
radar_figures_4f_a:
	defb 000h,000h,003h,000h,000h
	defb 000h,001h,002h,000h,000h
	defb 000h,000h,000h,000h,000h
; B6A3h. The same for Zanzibar 1F.
radar_figures_1f_d:
	defb 000h,000h,000h,000h,000h
; B6A8h. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
radar_figures_1f_c:
	defb 000h,000h,000h,000h,000h
; B6ADh. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
radar_figures_1f_b:
	defb 000h,000h,002h,000h,000h
; B6B2h. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
radar_figures_1f_a:
	defb 000h,000h,001h,000h,000h
	defb 000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h
; B6C1h. One mannequin, 2 by 4 cells. mannequin_picture picks this when rand_byte's low bit is set.
mannequin_4f_a:
	defb 0e8h,0e9h,0eah,0ebh
	defb 0e0h,0e1h,0e2h,0e3h
; B6C9h. The other mannequin, 2 by 4 cells. mannequin_picture picks this when that bit is clear.
mannequin_4f_b:
	defb 0ech,0edh,0eeh,0efh
	defb 0e4h,0e5h,0e6h,0e7h
; B6D1h. One mannequin, 2 by 4 cells. figures_draw_loop uses this once C has wrapped.
figure_1f_a:
	defb 068h,069h,06ah,06bh
	defb 060h,061h,062h,063h
; B6D9h. The other mannequin, 2 by 4 cells. figures_draw_loop uses this while C has not wrapped.
figure_1f_b:
	defb 06ch,06dh,06eh,06fh
	defb 064h,065h,066h,067h
; B6E1h. Four pairs, index then frame. mannequin_guards_load picks one with twice
; rand_byte masked with 3, for the single actor on screen 01h.
mannequin_guard_01:
	defb 000h,002h,001h,002h,002h,006h,003h,004h
; B6E9h. Four records of three (index, frame) pairs. dummy_trio picks one.
; The indexes are the real guards in mannequin_places. The frame is the soldier's.
; Record 0 is row 1 figure 4, row 3 figure 2, row 4 figure 4.
mannequin_guard_trios:
	defb 000h,006h,002h,002h,008h,002h
	defb 001h,006h,006h,002h,007h,002h
	defb 002h,002h,001h,006h,004h,002h
	defb 005h,002h,003h,002h,004h,006h
; B701h. Four (Y, X) positions for the screen 01h actor. Two of the X
; values, 48h and 58h, sit in the middle column of guard tiles.
mannequin_guard_places:
	defb 078h,018h,09ch,048h,09ch,058h,0ach,088h
; B709h. Sixteen (Y, X) positions, the figures on screen 06h.
; Four rows, low Y at the top. Even rows use X 28h, 48h, 68h, 88h.
; Odd rows use X 38h, 58h, 78h, 98h. Index order is not row order:
; row Y 40h is 9, 10, 11, 0; Y 60h is 12, 13, 14, 1;
; Y 80h is 15, 2, 3, 4; Y A0h is 5, 6, 7, 8.
mannequin_places:
	defb 040h,088h,060h,098h,080h,048h,080h,068h,080h,088h,0a0h,038h,0a0h,058h,0a0h,078h
	defb 0a0h,098h,040h,028h,040h,048h,040h,068h,060h,038h,060h,058h,060h,078h,080h,028h
; B729h. Five (Y, X) blit origins, Zanzibar 1F screen 0Dh.
; Left column X 08h, Y 70h then 90h. Right column X 68h, Y 50h, 70h, 90h.
; The first is the real guard: spawns_zanzibar_1f stands him at (70h, 10h).
figure_places_0d:
	defb 070h,008h,090h,008h,050h,068h,070h,068h,090h,068h
; B733h. Ten (Y, X) blit origins, Zanzibar 1F screen 08h.
; Left column X 08h, then right column X 68h. Y steps 08h, 28h, 48h, 68h, 88h.
figure_places_08:
	defb 008h,008h,028h,008h,048h,008h,068h,008h,088h,008h
	defb 008h,068h,028h,068h,048h,068h,068h,068h,088h,068h
; B747h. One word per zone: the packed palette numbers of its screens.
; screen_colors_load unpacks them.
screen_colors_zone:
	defw screen_colors_zanzibar_exterior
	defw screen_colors_zanzibar_1f
	defw screen_colors_zanzibar_2f
	defw screen_colors_zanzibar_3f
	defw screen_colors_zanzibar_4f
	defw screen_colors_zanzibar_b1
	defw screen_colors_zanzibar_b2
	defw screen_colors_zanzibar_rear
	defw screen_colors_zanzibar_b3
	defw screen_colors_tower_exterior
	defw screen_colors_tower_rear
	defw screen_colors_tower_floor_1
	defw screen_colors_tower_floor_10
	defw screen_colors_tower_floor_20
	defw screen_colors_tower_floor_30
	defw screen_colors_tower_roof
	defw screen_colors_tower_stairs
	defw screen_colors_prison_escape
	defw screen_colors_prison_b3
	defw screen_colors_prison_b1
; B76Fh. One word per zone: its palettes. map_colors_set takes the one screen_colors
; names for the screen.
zone_palettes:
	defw palettes_zanzibar_exterior
	defw palettes_zanzibar_1f
	defw palettes_zanzibar_2f
	defw palettes_zanzibar_3f
	defw palettes_zanzibar_4f
	defw palettes_zanzibar_b1
	defw palettes_zanzibar_b2
	defw palettes_zanzibar_rear
	defw palettes_zanzibar_b3
	defw palettes_tower_exterior
	defw palettes_tower_rear
	defw palettes_tower_floor_1
	defw palettes_tower_floor_10
	defw palettes_tower_floor_10
	defw palettes_tower_floor_10
	defw palettes_tower_floor_10
	defw palettes_tower_floor_10
	defw palettes_zanzibar_rear
	defw palettes_prison_b3
	defw palettes_prison_b1
; B797h. A palette number for each screen of zone zanzibar_exterior, for unpack.
screen_colors_zanzibar_exterior:
	defb 00ah,000h			; 10 x 00h
	defb 003h,001h			; 3 x 01h
	defb 000h				; end
; B79Ch. A palette number for each screen of zone zanzibar_1f, for unpack.
screen_colors_zanzibar_1f:
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 002h
	defb 004h,000h			; 4 x 00h
	defb 083h			; copy 3
	defb 002h,000h,003h
	defb 002h,000h			; 2 x 00h
	defb 081h			; copy 1
	defb 002h
	defb 008h,000h			; 8 x 00h
	defb 000h				; end
; B7ADh. A palette number for each screen of zone zanzibar_2f, for unpack.
screen_colors_zanzibar_2f:
	defb 009h,000h			; 9 x 00h
	defb 000h				; end
; B7B0h. A palette number for each screen of zone zanzibar_3f, for unpack.
screen_colors_zanzibar_3f:
	defb 003h,003h			; 3 x 03h
	defb 092h			; copy 18
	defb 002h,002h,003h,004h,003h,002h,002h,005h
	defb 002h,002h,001h,001h,002h,002h,001h,001h
	defb 002h,002h
	defb 000h				; end
; B7C6h. A palette number for each screen of zone zanzibar_4f, for unpack.
screen_colors_zanzibar_4f:
	defb 002h,000h			; 2 x 00h
	defb 003h,001h			; 3 x 01h
	defb 002h,000h			; 2 x 00h
	defb 002h,001h			; 2 x 01h
	defb 081h			; copy 1
	defb 002h
	defb 002h,003h			; 2 x 03h
	defb 083h			; copy 3
	defb 006h,005h,004h
	defb 003h,003h			; 3 x 03h
	defb 082h			; copy 2
	defb 005h,004h
	defb 002h,003h			; 2 x 03h
	defb 002h,005h			; 2 x 05h
	defb 000h				; end
; B7E0h. A palette number for each screen of zone zanzibar_b1, for unpack.
screen_colors_zanzibar_b1:
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 001h
	defb 004h,000h			; 4 x 00h
	defb 000h				; end
; B7E7h. A palette number for each screen of zone zanzibar_b2, for unpack.
screen_colors_zanzibar_b2:
	defb 007h,000h			; 7 x 00h
	defb 081h			; copy 1
	defb 002h
	defb 008h,000h			; 8 x 00h
	defb 081h			; copy 1
	defb 001h
	defb 011h,000h			; 17 x 00h
	defb 000h				; end
; B7F2h. A palette number for each screen of zone zanzibar_rear, for unpack.
screen_colors_zanzibar_rear:
	defb 00bh,000h			; 11 x 00h
	defb 082h			; copy 2
	defb 001h,000h
	defb 008h,001h			; 8 x 01h
	defb 000h				; end
; B7FAh. A palette number for each screen of zone zanzibar_b3, for unpack.
screen_colors_zanzibar_b3:
	defb 010h,000h			; 16 x 00h
	defb 000h				; end
; B7FDh. A palette number for each screen of zone tower_exterior, for unpack.
screen_colors_tower_exterior:
	defb 003h,000h			; 3 x 00h
	defb 002h,001h			; 2 x 01h
	defb 000h				; end
; B802h. A palette number for each screen of zone tower_rear, for unpack.
screen_colors_tower_rear:
	defb 00bh,001h			; 11 x 01h
	defb 002h,000h			; 2 x 00h
	defb 003h,002h			; 3 x 02h
	defb 002h,000h			; 2 x 00h
	defb 007h,002h			; 7 x 02h
	defb 000h				; end
; B80Dh. A palette number for each screen of zone tower_floor_1, for unpack.
screen_colors_tower_floor_1:
	defb 009h,000h			; 9 x 00h
	defb 000h				; end
; B810h. A palette number for each screen of zone tower_floor_10, for unpack.
screen_colors_tower_floor_10:
	defb 004h,000h			; 4 x 00h
	defb 005h,001h			; 5 x 01h
	defb 000h				; end
; B815h. A palette number for each screen of zone tower_floor_20, for unpack.
screen_colors_tower_floor_20:
	defb 081h			; copy 1
	defb 000h
	defb 004h,003h			; 4 x 03h
	defb 002h,000h			; 2 x 00h
	defb 000h				; end
; B81Ch. A palette number for each screen of zone tower_floor_30, for unpack.
screen_colors_tower_floor_30:
	defb 004h,000h			; 4 x 00h
	defb 002h,004h			; 2 x 04h
	defb 000h				; end
; B821h. A palette number for each screen of zone tower_roof, for unpack.
screen_colors_tower_roof:
	defb 081h			; copy 1
	defb 000h
	defb 004h,002h			; 4 x 02h
	defb 000h				; end
; B826h. A palette number for each screen of zone tower_stairs, for unpack.
screen_colors_tower_stairs:
	defb 004h,000h			; 4 x 00h
	defb 000h				; end
; B829h. A palette number for each screen of zone prison_escape, for unpack.
screen_colors_prison_escape:
	defb 006h,000h			; 6 x 00h
	defb 000h				; end
; B82Ch. A palette number for each screen of zone prison_b3, for unpack.
screen_colors_prison_b3:
	defb 005h,000h			; 5 x 00h
	defb 003h,001h			; 3 x 01h
	defb 081h			; copy 1
	defb 002h
	defb 003h,001h			; 3 x 01h
	defb 008h,000h			; 8 x 00h
	defb 000h				; end
; B837h. A palette number for each screen of zone prison_b1, for unpack.
screen_colors_prison_b1:
	defb 005h,000h			; 5 x 00h
	defb 001h,001h			; 1 x 01h
	defb 001h,002h			; 1 x 02h
	defb 001h,003h			; 1 x 03h
	defb 000h				; end
; B840h. The palettes of zone zanzibar_exterior, one word each.
palettes_zanzibar_exterior:
	defw colors_exterior
	defw colors_slide
	defw colors_exterior_1
	defw colors_exterior_2
; B848h. The palettes of zone zanzibar_1f, one word each.
palettes_zanzibar_1f:
	defw colors_zanzibar_1f_0
	defw colors_zanzibar_1f_0
	defw colors_zanzibar_1f_2
	defw colors_zanzibar_1f_0
; B850h. The palettes of zone zanzibar_2f, one word each.
palettes_zanzibar_2f:
	defw colors_zanzibar_2f_0
; B852h. The palettes of zone zanzibar_3f, one word each.
palettes_zanzibar_3f:
	defw colors_zanzibar_3f_0
	defw colors_zanzibar_3f_1
	defw colors_zanzibar_3f_2
	defw colors_zanzibar_3f_3
	defw colors_zanzibar_3f_4
	defw colors_zanzibar_1f_0
; B85Eh. The palettes of zone zanzibar_4f, one word each.
palettes_zanzibar_4f:
	defw colors_zanzibar_4f_0
	defw colors_zanzibar_4f_1
	defw colors_zanzibar_4f_2
	defw colors_zanzibar_4f_3
	defw colors_zanzibar_4f_4
	defw colors_zanzibar_4f_5
	defw colors_zanzibar_1f_0
; B86Ch. The palettes of zone zanzibar_b1, one word each.
palettes_zanzibar_b1:
	defw colors_room_01
	defw colors_zanzibar_1f_0
; B870h. The palettes of zone zanzibar_b2, one word each.
palettes_zanzibar_b2:
	defw colors_zanzibar_b2_0
	defw colors_zanzibar_b2_1
	defw colors_zanzibar_1f_0
; B876h. The palettes of zone zanzibar_rear, prison_escape, one word each.
palettes_zanzibar_rear:
	defw colors_zanzibar_rear_0
	defw colors_zanzibar_rear_1
	defw colors_zanzibar_rear_2
; B87Ch. The palettes of zone zanzibar_b3, one word each.
palettes_zanzibar_b3:
	defw colors_room_01
; B87Eh. The palettes of zone tower_exterior, one word each.
palettes_tower_exterior:
	defw colors_zanzibar_rear_1
	defw colors_slide
; B882h. The palettes of zone tower_rear, one word each.
palettes_tower_rear:
	defw colors_tower_rear_0
	defw colors_exterior_1
	defw colors_tower_rear_2
; B888h. The palettes of zone tower_floor_1, one word each.
palettes_tower_floor_1:
	defw colors_zanzibar_1f_0
; B88Ah. The palettes of zone tower_floor_10, tower_floor_20, tower_floor_30,
; tower_roof, tower_stairs, one word each.
palettes_tower_floor_10:
	defw colors_zanzibar_2f_0
	defw colors_tower_floor_10_1
	defw colors_exterior_1
	defw colors_tower_floor_10_3
	defw colors_tower_floor_10_4
; B894h. The palettes of zone prison_b3, one word each.
palettes_prison_b3:
	defw colors_zanzibar_1f_0
	defw colors_prison_b3_1
	defw colors_prison_b3_2
; B89Ah. The palettes of zone prison_b1, one word each.
palettes_prison_b1:
	defw colors_prison_b1_0
	defw colors_prison_b1_1
	defw colors_prison_b1_2
; B8A0h. 58 words, by gfx_id (0 is not used). colors_gfx sets the palette list the word
; names.
room_palettes:
	defw colors_room_01
	defw colors_zanzibar_1f_0
	defw colors_room_02
	defw colors_zanzibar_1f_0
	defw colors_zanzibar_1f_0
	defw colors_zanzibar_2f_0
	defw colors_zanzibar_2f_0
	defw colors_zanzibar_3f_1
	defw colors_zanzibar_3f_1
	defw colors_zanzibar_3f_1
	defw colors_zanzibar_3f_1
	defw colors_zanzibar_3f_0
	defw colors_zanzibar_3f_0
	defw colors_zanzibar_3f_1
	defw colors_zanzibar_3f_1
	defw colors_zanzibar_4f_3
	defw colors_zanzibar_4f_0
	defw colors_room_11
	defw colors_zanzibar_4f_0
	defw colors_zanzibar_4f_0
	defw colors_zanzibar_4f_0
	defw colors_room_15
	defw colors_room_15
	defw colors_room_15
	defw colors_room_18
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_b2_0
	defw colors_zanzibar_b2_0
	defw colors_zanzibar_b2_0
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_rear_2
	defw colors_zanzibar_1f_0
	defw colors_room_33
	defw colors_room_33
	defw colors_room_33
	defw colors_room_33
	defw colors_room_33
	defw colors_prison_b3_1
	defw colors_prison_b1_2
; B914h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_faces:
	defb 000h,000h,000h
	defb 001h,011h,001h
	defb 002h,052h,003h
	defb 003h,020h,001h
	defb 004h,075h,006h
	defb 005h,033h,003h
	defb 006h,055h,005h
	defb 007h,077h,007h
	defb 008h,044h,004h
	defb 009h,006h,002h
	defb 00ah,070h,000h
	defb 00bh,073h,004h
	defb 00ch,041h,002h
	defb 00dh,002h,004h
	defb 00eh,001h,002h
	defb 00fh,000h,000h
	defb 0ffh
; B945h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_menu:
	defb 000h,000h,000h
	defb 002h,060h,004h
	defb 003h,030h,002h
	defb 007h,077h,007h
	defb 008h,044h,004h
	defb 009h,006h,002h
	defb 00ah,070h,000h
	defb 00bh,064h,005h
	defb 00ch,050h,003h
	defb 00dh,002h,004h
	defb 00eh,001h,002h
	defb 00fh,000h,000h
	defb 0ffh
; B96Ah. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_exterior 0.
colors_exterior:
	defb 001h,000h,000h
	defb 002h,040h,003h
	defb 004h,011h,001h
	defb 005h,022h,002h
	defb 006h,033h,003h
	defb 008h,033h,003h
	defb 0ffh
; B97Dh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_slide:
	defb 001h,003h,000h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,005h
	defb 0ffh
; B98Ah. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_truck:
	defb 001h,001h,001h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,005h
	defb 0ffh
; B997h. Palette list (index, R<<4|B, G; FFh ends it) that no traced code reaches.
unrefd_b997:
	defb 001h,002h,002h
	defb 004h,023h,003h
	defb 005h,034h,004h
	defb 006h,056h,006h
	defb 0ffh
; B9A4h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_exterior_1:
	defb 001h,011h,001h
	defb 002h,060h,005h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,066h,006h
	defb 008h,044h,004h
	defb 0ffh
; B9B7h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_exterior_2:
	defb 001h,022h,002h
	defb 002h,060h,005h
	defb 004h,033h,003h
	defb 005h,044h,004h
	defb 006h,066h,006h
	defb 008h,044h,004h
	defb 0ffh
; B9CAh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_1f 0, zanzibar_1f 1, zanzibar_1f 3, zanzibar_3f 5, zanzibar_4f
; 6, zanzibar_b1 1, zanzibar_b2 2, tower_floor_1 0, prison_b3 0, and of rooms 01h,
; 03h-04h, 32h.
colors_zanzibar_1f_0:
	defb 001h,001h,001h
	defb 004h,012h,002h
	defb 005h,034h,004h
	defb 006h,046h,005h
	defb 0ffh
; B9D7h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_1f 2.
colors_zanzibar_1f_2:
	defb 001h,021h,002h
	defb 002h,060h,005h
	defb 004h,032h,003h
	defb 005h,043h,004h
	defb 006h,054h,005h
	defb 0ffh
; B9E7h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. For room 02h.
colors_room_02:
	defb 001h,020h,000h
	defb 004h,030h,000h
	defb 005h,050h,000h
	defb 006h,060h,000h
	defb 0ffh
; B9F4h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_2f 0, tower_floor_10 0, tower_floor_20 0, tower_floor_30 0,
; tower_roof 0, tower_stairs 0, and of rooms 05h-06h.
colors_zanzibar_2f_0:
	defb 001h,001h,001h
	defb 004h,012h,002h
	defb 005h,023h,003h
	defb 006h,045h,005h
	defb 0ffh
; BA01h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_3f 0, and of rooms 0Bh-0Ch.
colors_zanzibar_3f_0:
	defb 001h,022h,002h
	defb 002h,031h,003h
	defb 004h,042h,004h
	defb 005h,053h,005h
	defb 006h,064h,006h
	defb 0ffh
; BA11h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_3f 1, and of rooms 07h-0Ah, 0Dh-0Eh.
colors_zanzibar_3f_1:
	defb 001h,032h,002h
	defb 002h,043h,003h
	defb 004h,043h,003h
	defb 005h,054h,004h
	defb 006h,065h,005h
	defb 0ffh
; BA21h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_3f 2.
colors_zanzibar_3f_2:
	defb 001h,022h,002h
	defb 002h,031h,003h
	defb 004h,042h,004h
	defb 005h,053h,005h
	defb 006h,064h,006h
	defb 0ffh
; BA31h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_3f 3.
colors_zanzibar_3f_3:
	defb 001h,022h,002h
	defb 002h,031h,003h
	defb 004h,042h,004h
	defb 005h,053h,005h
	defb 006h,064h,006h
	defb 0ffh
; BA41h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_3f 4.
colors_zanzibar_3f_4:
	defb 001h,002h,002h
	defb 002h,024h,004h
	defb 004h,023h,003h
	defb 005h,045h,005h
	defb 006h,056h,006h
	defb 0ffh
; BA51h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_4f 0, and of rooms 10h, 12h-14h.
colors_zanzibar_4f_0:
	defb 001h,031h,002h
	defb 002h,051h,004h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,075h,006h
	defb 0ffh
; BA61h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_4f 1.
colors_zanzibar_4f_1:
	defb 001h,031h,002h
	defb 002h,042h,003h
	defb 004h,053h,004h
	defb 005h,064h,005h
	defb 006h,075h,006h
	defb 0ffh
; BA71h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_4f 2.
colors_zanzibar_4f_2:
	defb 001h,021h,001h
	defb 002h,031h,002h
	defb 004h,041h,003h
	defb 005h,051h,004h
	defb 006h,062h,005h
	defb 0ffh
; BA81h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_4f 3, and of room 0Fh.
colors_zanzibar_4f_3:
	defb 001h,032h,002h
	defb 002h,043h,003h
	defb 004h,043h,003h
	defb 005h,054h,004h
	defb 006h,065h,005h
	defb 0ffh
; BA91h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_4f 4.
colors_zanzibar_4f_4:
	defb 001h,031h,002h
	defb 002h,040h,003h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,064h,005h
	defb 0ffh
; BAA1h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_4f 5.
colors_zanzibar_4f_5:
	defb 001h,031h,002h
	defb 002h,040h,003h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,064h,005h
	defb 0ffh
; BAB1h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. For room 18h.
colors_room_18:
	defb 001h,002h,001h
	defb 004h,024h,003h
	defb 005h,046h,005h
	defb 006h,057h,006h
	defb 0ffh
; BABEh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_room_18_dark:
	defb 001h,010h,000h
	defb 004h,032h,002h
	defb 005h,054h,004h
	defb 006h,076h,006h
	defb 0ffh
; BACBh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. For room 11h.
colors_room_11:
	defb 001h,012h,001h
	defb 002h,013h,002h
	defb 004h,014h,003h
	defb 005h,026h,005h
	defb 006h,037h,007h
	defb 0ffh
; BADBh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. For rooms 15h-17h.
colors_room_15:
	defb 001h,031h,002h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,064h,005h
	defb 0ffh
; BAE8h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_b2 0, and of rooms 26h-28h.
colors_zanzibar_b2_0:
	defb 001h,001h,001h
	defb 002h,022h,003h
	defb 004h,012h,002h
	defb 005h,023h,003h
	defb 006h,045h,005h
	defb 0ffh
; BAF8h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_b2 1.
colors_zanzibar_b2_1:
	defb 001h,001h,001h
	defb 002h,070h,005h
	defb 004h,012h,002h
	defb 005h,023h,003h
	defb 006h,024h,004h
	defb 0ffh
; BB08h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_rear 0, prison_escape 0.
colors_zanzibar_rear_0:
	defb 001h,001h,001h
	defb 002h,033h,003h
	defb 004h,030h,003h
	defb 005h,022h,003h
	defb 006h,023h,004h
	defb 0ffh
; BB18h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_rear 1, tower_exterior 0, prison_escape 1.
colors_zanzibar_rear_1:
	defb 001h,031h,002h
	defb 004h,051h,004h
	defb 005h,062h,005h
	defb 006h,064h,006h
	defb 0ffh
; BB25h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette zanzibar_rear 2, prison_escape 2, and of rooms 19h-25h, 29h-31h.
colors_zanzibar_rear_2:
	defb 001h,022h,002h
	defb 002h,033h,003h
	defb 004h,033h,003h
	defb 005h,044h,004h
	defb 006h,055h,005h
	defb 0ffh
; BB35h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_room_01:
	defb 001h,041h,002h
	defb 004h,022h,002h
	defb 005h,044h,004h
	defb 006h,052h,003h
	defb 008h,033h,003h
	defb 0ffh
; BB45h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette tower_rear 0.
colors_tower_rear_0:
	defb 001h,020h,001h
	defb 003h,030h,001h
	defb 004h,040h,003h
	defb 005h,050h,004h
	defb 006h,060h,005h
	defb 0ffh
; BB55h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette tower_rear 2.
colors_tower_rear_2:
	defb 001h,001h,001h
	defb 002h,032h,003h
	defb 004h,030h,003h
	defb 005h,022h,003h
	defb 006h,023h,004h
	defb 00ch,040h,003h
	defb 0ffh
; BB68h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. For rooms 33h-37h.
colors_room_33:
	defb 001h,011h,001h
	defb 002h,023h,003h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,005h
	defb 0ffh
; BB78h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette tower_floor_10 1, tower_floor_20 1, tower_floor_30 1, tower_roof 1,
; tower_stairs 1.
colors_tower_floor_10_1:
	defb 001h,014h,001h
	defb 002h,024h,002h
	defb 004h,035h,003h
	defb 005h,046h,004h
	defb 006h,057h,005h
	defb 0ffh
; BB88h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette tower_floor_10 3, tower_floor_20 3, tower_floor_30 3, tower_roof 3,
; tower_stairs 3.
colors_tower_floor_10_3:
	defb 001h,031h,002h
	defb 002h,040h,003h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,064h,005h
	defb 0ffh
; BB98h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette tower_floor_10 4, tower_floor_20 4, tower_floor_30 4, tower_roof 4,
; tower_stairs 4.
colors_tower_floor_10_4:
	defb 001h,022h,002h
	defb 002h,031h,003h
	defb 004h,042h,004h
	defb 005h,053h,005h
	defb 006h,064h,006h
	defb 0ffh
; BBA8h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette prison_b3 1, and of room 38h.
colors_prison_b3_1:
	defb 001h,001h,001h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,006h
	defb 0ffh
; BBB5h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette prison_b3 2.
colors_prison_b3_2:
	defb 001h,001h,002h
	defb 002h,000h,000h
	defb 004h,002h,003h
	defb 005h,003h,004h
	defb 006h,004h,006h
	defb 0ffh
; BBC5h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette prison_b1 0.
colors_prison_b1_0:
	defb 001h,011h,001h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,005h
	defb 008h,044h,004h
	defb 0ffh
; BBD5h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette prison_b1 1.
colors_prison_b1_1:
	defb 001h,020h,001h
	defb 002h,033h,003h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,075h,006h
	defb 0ffh
; BBE5h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each
; entry. Palette prison_b1 2, and of room 39h.
colors_prison_b1_2:
	defb 001h,030h,002h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,075h,006h
	defb 0ffh
; BBF2h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_elevator:
	defb 000h,000h,000h
	defb 001h,001h,001h
	defb 002h,060h,004h
	defb 003h,030h,002h
	defb 004h,012h,002h
	defb 005h,034h,004h
	defb 006h,046h,005h
	defb 007h,077h,007h
	defb 008h,044h,004h
	defb 009h,006h,002h
	defb 00ah,070h,000h
	defb 00bh,064h,005h
	defb 00ch,050h,003h
	defb 00dh,002h,004h
	defb 00eh,001h,002h
	defb 00fh,000h,000h
	defb 0ffh
; BC23h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_title:
	defb 000h,000h,000h
	defb 001h,003h,000h
	defb 002h,016h,001h
	defb 003h,011h,001h
	defb 004h,016h,003h
	defb 005h,015h,002h
	defb 006h,037h,005h
	defb 007h,067h,006h
	defb 0ffh
; BC3Ch. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_start:
	defb 000h,000h,000h
	defb 001h,020h,002h
	defb 002h,060h,004h
	defb 003h,030h,000h
	defb 004h,032h,003h
	defb 005h,020h,001h
	defb 006h,066h,006h
	defb 007h,077h,007h
	defb 008h,044h,004h
	defb 009h,006h,002h
	defb 00ah,070h,000h
	defb 00bh,064h,005h
	defb 00ch,050h,003h
	defb 00dh,002h,004h
	defb 00eh,001h,002h
	defb 00fh,000h,000h
	defb 0ffh
; BC6Dh. Palette list (index, R<<4|B, G; FFh ends it) that gas_colors_set sets for an index of 1.
colors_red_bright:
	defb 000h,000h,000h
	defb 001h,040h,000h
	defb 002h,060h,000h
	defb 003h,030h,000h
	defb 004h,050h,000h
	defb 005h,050h,000h
	defb 006h,070h,000h
	defb 007h,070h,000h
	defb 008h,070h,000h
	defb 009h,050h,000h
	defb 00ah,070h,000h
	defb 00bh,070h,000h
	defb 00ch,060h,000h
	defb 00dh,070h,000h
	defb 00eh,050h,000h
	defb 00fh,000h,000h
	defb 0ffh
; BC9Eh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_red:
	defb 000h,000h,000h
	defb 001h,030h,000h
	defb 002h,050h,000h
	defb 003h,030h,000h
	defb 004h,040h,000h
	defb 005h,040h,000h
	defb 006h,070h,000h
	defb 007h,070h,000h
	defb 008h,060h,000h
	defb 009h,050h,000h
	defb 00ah,070h,000h
	defb 00bh,070h,000h
	defb 00ch,050h,000h
	defb 00dh,060h,000h
	defb 00eh,040h,000h
	defb 00fh,000h,000h
	defb 0ffh
; BCCFh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_dark_screen:
	defb 001h,003h,001h
	defb 002h,014h,002h
	defb 003h,014h,003h
	defb 004h,015h,002h
	defb 005h,026h,003h
	defb 006h,027h,004h
	defb 007h,027h,006h
	defb 008h,015h,002h
	defb 00ah,016h,004h
	defb 00bh,036h,004h
	defb 00ch,014h,002h
	defb 00dh,015h,002h
	defb 00eh,014h,001h
	defb 0ffh
; BCF7h. Palette list (index, R<<4|B, G; FFh ends it) that no traced code reaches.
unrefd_bcf7:
	defb 000h,000h,000h
	defb 001h,000h,000h
	defb 002h,012h,001h
	defb 003h,034h,003h
	defb 004h,045h,004h
	defb 005h,023h,002h
	defb 006h,045h,004h
	defb 007h,034h,003h
	defb 008h,023h,002h
	defb 009h,023h,002h
	defb 00ah,034h,003h
	defb 00bh,045h,004h
	defb 00ch,056h,005h
	defb 00dh,067h,006h
	defb 00eh,077h,007h
	defb 00fh,000h,000h
	defb 0ffh
; BD28h. Twenty words, one per pager_index. load_map indexes the table by the screen and splits the byte into idx0 and idx1.
screen_tile_set_pairs:
	defw screen_sets_zanzibar_exterior
	defw screen_sets_zanzibar_1f
	defw screen_sets_zanzibar_2f
	defw screen_sets_zanzibar_3f
	defw screen_sets_zanzibar_4f
	defw screen_sets_zanzibar_b1
	defw screen_sets_zanzibar_b2
	defw screen_sets_zanzibar_rear
	defw screen_sets_zanzibar_b3
	defw screen_sets_tower_exterior
	defw screen_sets_tower_rear
	defw screen_sets_tower_floor_1
	defw screen_sets_tower_floor_10
	defw screen_sets_tower_floor_20
	defw screen_sets_tower_floor_30
	defw screen_sets_tower_roof
	defw screen_sets_tower_stairs
	defw screen_sets_prison_escape
	defw screen_sets_prison_b3
	defw screen_sets_prison_b1
; BD50h. One byte per screen of zanzibar_exterior: idx0 in the high nibble and idx1 in
; the low nibble.
screen_sets_zanzibar_exterior:
	defb 003h,003h,003h,003h,003h,003h,003h,023h,023h,021h,041h,041h,041h
; BD5Dh. One byte per screen of zanzibar_1f: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_zanzibar_1f:
	defb 002h,002h,002h,002h,002h,001h,001h,001h,001h,002h,001h,067h,001h,001h,002h,001h
	defb 001h,001h,004h,004h,004h,004h,003h
; BD74h. One byte per screen of zanzibar_2f: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_zanzibar_2f:
	defb 003h,001h,002h,003h,007h,004h,001h,001h,005h
; BD7Dh. One byte per screen of zanzibar_3f: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_zanzibar_3f:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,007h,001h,001h,001h,001h,001h
	defb 001h,001h,001h,001h,001h
; BD92h. One byte per screen of zanzibar_4f: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_zanzibar_4f:
	defb 003h,003h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,007h,001h,001h,001h
	defb 001h,001h,001h,001h,001h,001h,001h,001h
; BDAAh. One byte per screen of zanzibar_b1: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_zanzibar_b1:
	defb 001h,001h,001h,001h,007h,001h,001h,001h,001h
; BDB3h. One byte per screen of zanzibar_b2: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_zanzibar_b2:
	defb 001h,001h,001h,001h,001h,001h,001h,007h,001h,001h,001h,001h,001h,001h,001h,001h
	defb 003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
	defb 001h,001h,001h,001h
; BDD7h. One byte per screen of zanzibar_rear: idx0 in the high nibble and idx1 in the
; low nibble.
screen_sets_zanzibar_rear:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,024h,001h,024h,024h,024h
	defb 024h,024h,023h,024h,023h
; BDECh. One byte per screen of zanzibar_b3: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_zanzibar_b3:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
; BDFCh. One byte per screen of tower_exterior: idx0 in the high nibble and idx1 in the
; low nibble.
screen_sets_tower_exterior:
	defb 021h,021h,021h,041h,041h
; BE01h. One byte per screen of tower_rear: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_tower_rear:
	defb 025h,025h,025h,023h,025h,025h,025h,025h,025h,025h,025h,005h,005h,001h,001h,001h
	defb 005h,005h,001h,001h,001h,041h,001h,001h,001h
; BE1Ah. One byte per screen of tower_floor_1: idx0 in the high nibble and idx1 in the
; low nibble.
screen_sets_tower_floor_1:
	defb 045h,045h,045h,045h,045h,045h,045h,045h,045h
; BE23h. One byte per screen of tower_floor_10: idx0 in the high nibble and idx1 in the
; low nibble.
screen_sets_tower_floor_10:
	defb 061h,061h,061h,061h,023h,023h,023h,023h,023h
; BE2Ch. One byte per screen of tower_floor_20: idx0 in the high nibble and idx1 in the
; low nibble.
screen_sets_tower_floor_20:
	defb 061h,023h,023h,023h,023h,023h,023h
; BE33h. One byte per screen of tower_floor_30: idx0 in the high nibble and idx1 in the
; low nibble.
screen_sets_tower_floor_30:
	defb 061h,061h,061h,061h,023h,023h
; BE39h. One byte per screen of tower_roof: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_tower_roof:
	defb 061h,001h,001h,001h,001h
; BE3Eh. One byte per screen of tower_stairs: idx0 in the high nibble and idx1 in the
; low nibble.
screen_sets_tower_stairs:
	defb 061h,061h,061h,061h
; BE42h. One byte per screen of prison_escape: idx0 in the high nibble and idx1 in the
; low nibble.
screen_sets_prison_escape:
	defb 001h,002h,002h,002h,002h,002h
; BE48h. One byte per screen of prison_b3: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_prison_b3:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
	defb 001h,001h,001h,001h
; BE5Ch. One byte per screen of prison_b1: idx0 in the high nibble and idx1 in the low
; nibble.
screen_sets_prison_b1:
	defb 001h,001h,001h,001h,001h,023h,045h
; BE63h. One byte per gfx_id: idx0 in the high nibble and idx1 in the low nibble (room_tile_sets_go).
room_tile_set_pairs:
	defb 007h,005h,025h,005h,005h,061h,061h,001h,001h,001h,001h,001h,001h,001h,001h,005h
	defb 003h,002h,003h,003h,003h,005h,005h,005h,045h,021h,021h,021h,021h,021h,021h,021h
	defb 021h,021h,021h,021h,021h,021h,005h,005h,005h,067h,067h,067h,067h,067h,067h,067h
	defb 067h,067h,045h,023h,023h,023h,023h,023h,001h,007h
; BE9Dh. The mines that lie in the open, Y and X, FFh ends each list. Behind the
; Zanzibar Building, cell (3, 7).
mines_rear_37:
	defb 010h,040h,018h,018h,018h,058h,018h,078h,028h,038h,038h,088h,050h,088h,060h,038h
	defb 060h,050h,078h,058h,080h,0a0h,088h,070h,090h,018h,090h,058h,090h,088h,0ffh
; BEBCh. The same place, cell (4, 7).
mines_rear_47:
	defb 030h,010h,038h,0a0h,070h,030h,070h,080h,0ffh
; BEC5h. Behind the Tower, cell (1, 6).
mines_tower_16:
	defb 030h,010h,028h,028h,038h,028h,050h,048h,068h,048h,090h,048h,048h,080h,028h,0a0h
	defb 048h,0a0h,068h,0a0h,0ffh
; BEDAh. Behind the Tower, cell (1, 7).
mines_tower_17:
	defb 058h,028h,058h,048h,058h,068h,058h,088h,068h,028h,068h,088h,0ffh
; BEE7h. Prison B3, cell (2, 8).
mines_prison_28:
	defb 040h,030h,040h,040h,040h,050h,040h,060h,040h,070h,040h,080h,094h,030h,094h,040h
	defb 094h,050h,094h,060h,094h,070h,094h,080h,050h,02ch,060h,02ch,070h,02ch,080h,02ch
	defb 050h,08ch,060h,08ch,070h,08ch,080h,08ch,0ffh
; BF10h. 3-byte records: pager, screen, player_state. expose_by_list clears expose for a match at the low pos_y edge.
expose_list_low:
	defb 000h,00ah,002h
	defb 000h,00ch,002h
	defb 003h,000h,00bh
	defb 003h,002h,00bh
	defb 003h,00eh,00bh
	defb 004h,002h,00bh
	defb 004h,003h,00bh
	defb 004h,00dh,00bh
	defb 004h,00eh,00bh
	defb 007h,00eh,00bh
	defb 0ffh
; BF2Fh. The same records for the high pos_y edge.
expose_list_high:
	defb 000h,00ah,002h
	defb 000h,00ch,002h
	defb 003h,005h,00bh
	defb 003h,007h,00bh
	defb 003h,012h,00bh
	defb 004h,007h,00bh
	defb 004h,008h,00bh
	defb 004h,012h,00bh
	defb 004h,013h,00bh
	defb 007h,00fh,00bh
	defb 009h,003h,002h
	defb 0ffh
; BF51h. Bank tail: the end of bank 39h, where these bytes are live (game-notes "Bank tails").
tail_bf51:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,021h,01fh,0ffh,0ffh,0ffh,0ffh,010h,00fh,01fh,000h,000h
	defb 000h,000h,000h
	defb 001h,012h,021h,011h,011h,010h,000h,000h,000h,000h,000h,000h,002h,01fh,000h,01fh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,021h,0ddh,0eeh,0ffh,0ffh,0ffh,010h,0f2h,0f0h,000h
	defb 000h,000h,000h,000h,000h,011h,012h,0f1h,011h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,021h
	defb 0f0h,02fh,0ffh,0ffh,0feh,0eeh,0efh,010h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,002h,022h,022h,021h,01fh,0ffh,0f1h,000h,0f1h,0f0h,000h,000h,000h
	defb 000h,000h,000h,001h,014h,0f1h,010h,000h,000h,000h,000h,000h,000h,000h
