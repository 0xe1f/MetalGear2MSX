; Bank 38h at A000h. page_a000_38 maps it alone (banks 0, 1-3, 4-5 and 0C page it in to read).
; It is a data bank of many kinds: cell grids and blit lists, palette lists for set_colors, actor frame and offset tables, unpack streams, spawn record lists, pixel rows, glyph sheets, and the byte tables that pick them by pager_index, screen and gfx_id.

; A000h. Cell codes of a 2 by 4 grid. grids_a0 draws it at (A8h, 68h) with grid_lmmm3_page_40.
grid_a000:
	defb 01dh,018h,00bh,00bh
	defb 01eh,019h,00ah,00bh
; A008h. Cell codes of a 2 by 1 grid. grids_a0 draws it at (A8h, 84h).
grid_a008:
	defb 007h
	defb 008h
; A00Ah. Cell codes of a 2 by 5 grid. grids_a0 draws it at (A8h, 90h).
grid_a00a:
	defb 01dh,016h,001h,012h,009h
	defb 01eh,017h,002h,013h,00ah
; A014h. Ten 4-byte records: source X, source Y, and a destination word. grids_a0 copies an 8 by 8 cell for each with lmmm.
blits_a014:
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
; A03Ch. Cell codes of the 0Ah by 0Ch grid blit_delay draws at (30h, 30h) with grid_lmmm3_page_40.
grid_a03c:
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
; A0B4h. 46 records of 5 bytes (source word, destination word, delay count), FFh ends the list. blit_delay copies an 8 by 8 cell for each.
blit_recs_a0b4:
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
; A19Bh. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a19b:
	defb 003h,070h,060h,002h,008h,014h
; A1A1h. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a1a1:
	defb 001h,000h,040h,008h,007h,020h
; A1A7h. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a1a7:
	defb 006h,018h,060h,003h,006h,080h
; A1ADh. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a1ad:
	defb 007h,030h,060h,005h,004h,060h
; A1B3h. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a1b3:
	defb 002h,060h,060h,003h,009h,014h
; A1B9h. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a1b9:
	defb 005h,060h,060h,001h,008h,060h
; A1BFh. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a1bf:
	defb 009h,080h,060h,003h,009h,030h
; A1C5h. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a1c5:
	defb 00ah,068h,0a0h,003h,007h,070h
; A1CBh. Six-byte record bank 0C copies into the slot at D800h (d8_19, d8_a1, d8_ad, d8_b3, d8_b9, d8_a7) or D820h and D840h (put_slot).
rec_a1cb:
	defb 008h,038h,0a0h,004h,008h,040h
; A1D1h. Seven bytes. d8_a1 copies them into D872h.
rec_a1d1:
	defb 029h,004h,070h,060h,003h,008h,028h
; A1D8h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_a1d8:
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
; A242h. 100 bytes. phase_gfx passes them to 6FC4h when phase is 1.
gfx_a242:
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
; A2A6h. 100 bytes. phase_gfx passes them to 6FC4h when phase is not 1.
gfx_a2a6:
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
; A30Ah. Eight words. probe_3 indexes it by B and adds the 6-byte group A selects.
; A is dir. Each group is three (dy, dx) samples. Reach ahead of the facing:
; B 0 and B 2: up 8, down 1, left 9, right 8. Standing, and the tuck's first probe.
; B 1: up 28, down 1, left 17, right 16. The crawl, while crouched.
; B 3: up 16, down 8, left 17, right 16.
; B 4: up 24, down 16, left 25, right 24.
; B 5: up 32, down 24. B 6: up 40, down 32. Those two are up and down only.
; B 7 is the align probe hold_probe calls last.
probe_groups_a30a:
	defw probe_group_a31a
	defw probe_group_a332
	defw probe_group_a34a
	defw probe_group_a362
	defw probe_group_a37a
	defw probe_group_a392
	defw probe_group_a39e
	defw probe_group_a3aa
; A31Ah. 4 groups of three Y, X offsets (6 bytes each). probe_3 tests three cells with them.
probe_group_a31a:
	defb 0f8h,0f8h,0f8h,000h,0f8h,007h
	defb 001h,0f8h,001h,000h,001h,007h
	defb 0f9h,0f7h,0fch,0f7h,000h,0f7h
	defb 0f9h,008h,0fch,008h,000h,008h
; A332h. 4 groups of three Y, X offsets (6 bytes each). probe_3 tests three cells with them.
probe_group_a332:
	defb 0e4h,0f8h,0e4h,000h,0e4h,007h
	defb 001h,0f8h,001h,000h,001h,007h
	defb 0f9h,0efh,0fch,0efh,000h,0efh
	defb 0f9h,010h,0fch,010h,000h,010h
; A34Ah. 4 groups of three Y, X offsets (6 bytes each). probe_3 tests three cells with them.
probe_group_a34a:
	defb 0f8h,0f8h,0f8h,000h,0f8h,007h
	defb 001h,0f8h,001h,000h,001h,007h
	defb 0f9h,0f7h,0fch,0f7h,000h,0f7h
	defb 0f9h,008h,0fch,008h,000h,008h
; A362h. 4 groups of three Y, X offsets (6 bytes each). probe_3 tests three cells with them.
probe_group_a362:
	defb 0f0h,0f8h,0f0h,000h,0f0h,007h
	defb 008h,0f8h,008h,000h,008h,007h
	defb 0f9h,0efh,0fch,0efh,000h,0efh
	defb 0f9h,010h,0fch,010h,000h,010h
; A37Ah. 4 groups of three Y, X offsets (6 bytes each). probe_3 tests three cells with them.
probe_group_a37a:
	defb 0e8h,0f8h,0e8h,000h,0e8h,007h
	defb 010h,0f8h,010h,000h,010h,007h
	defb 0f9h,0e7h,0fch,0e7h,000h,0e7h
	defb 0f9h,018h,0fch,018h,000h,018h
; A392h. 2 groups of three Y, X offsets (6 bytes each). probe_3 tests three cells with them.
probe_group_a392:
	defb 0e0h,0f8h,0e0h,000h,0e0h,007h
	defb 018h,0f8h,018h,000h,018h,007h
; A39Eh. 2 groups of three Y, X offsets (6 bytes each). probe_3 tests three cells with them.
probe_group_a39e:
	defb 0d8h,0f8h,0d8h,000h,0d8h,007h
	defb 020h,0f8h,020h,000h,020h,007h
; A3AAh. 4 groups of three Y, X offsets (6 bytes each). probe_3 tests three cells with them.
probe_group_a3aa:
	defb 004h,0f8h,004h,000h,004h,007h
	defb 0f1h,0f8h,0f1h,000h,0f1h,007h
	defb 0f9h,00ch,0fch,00ch,000h,00ch
	defb 0f9h,0f4h,0fch,0f4h,000h,0f4h
; A3C2h. 80 bytes that no traced table reaches.
unrefd_a3c2:
	defb 0a2h,000h,0a8h,0a1h,0a7h,0a1h,0a8h,0a1h,0a8h,0a1h,0a8h,0a1h,0a7h,0a1h,0a8h,0a1h
	defb 0a8h,0a1h,0a8h,0a1h,0a2h,000h,0a3h,0a4h,0a5h,0a0h,0a6h,0a4h,0a6h,0a4h,0a3h,0a4h
	defb 0a6h,0a0h,0a6h,0a4h,0a6h,0a4h,0a3h,0a4h,0a2h,000h,0ach,0adh,0ach,0a1h,0ach,0adh
	defb 0a7h,0adh,0a7h,0adh,0ach,0a1h,0ach,0adh,0ach,0adh,0a7h,0adh,0a2h,000h,0a9h,0a1h
	defb 0aah,0abh,0a9h,0abh,0a9h,0abh,0a9h,0a1h,0aah,0abh,0a9h,0abh,0a9h,0abh,0a9h,0a1h
; A412h. Cell codes of the 8 by 20h grid grid_a412 draws at (0, 80h) with grid_hmmm3_3_c0.
grid_a412:
	defb 001h,002h,003h,06eh,018h,019h,01ah,01bh,082h,083h,000h,06fh,079h,07ah,042h,043h,074h,00ch,0a3h,0a4h,094h,08fh,05eh,020h,008h,009h,000h,000h,011h,012h,098h,097h
	defb 000h,004h,005h,006h,01ch,01dh,01eh,01fh,084h,085h,00fh,010h,07bh,07ch,044h,045h,00dh,00eh,0a5h,0a6h,086h,087h,021h,022h,00ah,00bh,000h,000h,013h,014h,071h,041h
	defb 088h,089h,015h,016h,03dh,03eh,07eh,07fh,035h,08ch,033h,03ch,06ah,06bh,046h,047h,04eh,04fh,04ah,04bh,05ah,05bh,025h,026h,029h,02ah,02ch,02dh,060h,061h,063h,064h
	defb 08ah,08bh,070h,017h,03fh,040h,096h,081h,0a2h,036h,073h,007h,06ch,06dh,048h,049h,050h,051h,04ch,04dh,05ch,05dh,027h,028h,027h,02bh,02eh,02fh,062h,038h,065h,039h
	defb 000h,066h,000h,068h,03bh,09dh,03bh,09ah,03bh,0a7h,03bh,0a0h,099h,09fh,075h,078h,090h,030h,023h,024h,08dh,08eh,052h,053h,056h,057h,000h,000h,0f4h,0f0h,0f0h,0f1h
	defb 000h,067h,000h,069h,09ch,09eh,09ch,09bh,09ch,0a8h,09ch,0a1h,072h,03ah,05fh,034h,095h,091h,092h,093h,07dh,037h,054h,055h,058h,059h,000h,000h,0f2h,000h,000h,0f3h
	defb 0c5h,0c6h,0c8h,000h,000h,0e0h,0e1h,0e8h,0e9h,0ech,0edh,0e4h,0e5h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f2h,000h,000h,0f3h
	defb 0c5h,0c7h,0c9h,000h,000h,0e2h,0e3h,0eah,0ebh,0eeh,0efh,0e6h,0e7h,0d8h,0d9h,0dah,0dbh,0dch,0ddh,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f2h,000h,000h,0f3h
; A512h. 40 bytes that no traced table reaches.
unrefd_a512:
	defb 00fh,000h,001h,002h,003h,020h,00bh,008h,008h,008h,008h,020h,014h,004h,005h,006h
	defb 007h,020h,0ffh,000h,009h,00ah,00bh,00ch,020h,0ffh,000h,00dh,00eh,00fh,010h,020h
	defb 0ffh,000h,011h,012h,013h,014h,020h,0ffh
; A53Ah. 21 words. fill_e280 indexes it by A; each word is a list of record indexes into recs_a62e, FFh ends it.
idx_lists_a53a:
	defw idx_list_a564
	defw idx_list_a56b
	defw idx_list_a572
	defw idx_list_a579
	defw idx_list_a57f
	defw idx_list_a584
	defw idx_list_a58a
	defw idx_list_a592
	defw idx_list_a595
	defw idx_list_a59b
	defw idx_list_a5a2
	defw idx_list_a5aa
	defw idx_list_a5b2
	defw idx_list_a5b8
	defw idx_list_a5be
	defw idx_list_a5c5
	defw idx_list_a5ca
	defw idx_list_a5d0
	defw idx_list_a5d7
	defw idx_list_a5df
	defw idx_list_a5e4
; A564h. List of record indexes, FFh ends it.
idx_list_a564:
	defb 000h,001h,002h,003h,004h,005h,0ffh
; A56Bh. List of record indexes, FFh ends it.
idx_list_a56b:
	defb 000h,001h,006h,007h,008h,009h,0ffh
; A572h. List of record indexes, FFh ends it.
idx_list_a572:
	defb 002h,006h,003h,007h,004h,005h,0ffh
; A579h. List of record indexes, FFh ends it.
idx_list_a579:
	defb 000h,001h,002h,008h,005h,0ffh
; A57Fh. List of record indexes, FFh ends it.
idx_list_a57f:
	defb 001h,004h,005h,008h,0ffh
; A584h. List of record indexes, FFh ends it.
idx_list_a584:
	defb 003h,00ah,008h,009h,00bh,0ffh
; A58Ah. List of record indexes, FFh ends it.
idx_list_a58a:
	defb 003h,00ah,004h,005h,008h,009h,00bh,0ffh
; A592h. List of record indexes, FFh ends it.
idx_list_a592:
	defb 00bh,003h,0ffh
; A595h. List of record indexes, FFh ends it.
idx_list_a595:
	defb 000h,001h,006h,009h,00ch,0ffh
; A59Bh. List of record indexes, FFh ends it.
idx_list_a59b:
	defb 001h,002h,00bh,00fh,010h,011h,0ffh
; A5A2h. List of record indexes, FFh ends it.
idx_list_a5a2:
	defb 003h,006h,00bh,00dh,00eh,00fh,011h,0ffh
; A5AAh. List of record indexes, FFh ends it.
idx_list_a5aa:
	defb 003h,00bh,00dh,00eh,00fh,010h,011h,0ffh
; A5B2h. List of record indexes, FFh ends it.
idx_list_a5b2:
	defb 001h,002h,00dh,00fh,011h,0ffh
; A5B8h. List of record indexes, FFh ends it.
idx_list_a5b8:
	defb 003h,00bh,00fh,010h,011h,0ffh
; A5BEh. List of record indexes, FFh ends it.
idx_list_a5be:
	defb 001h,003h,00bh,00dh,010h,012h,0ffh
; A5C5h. List of record indexes, FFh ends it.
idx_list_a5c5:
	defb 001h,00dh,00eh,010h,0ffh
; A5CAh. List of record indexes, FFh ends it.
idx_list_a5ca:
	defb 001h,00dh,00eh,00fh,013h,0ffh
; A5D0h. List of record indexes, FFh ends it.
idx_list_a5d0:
	defb 003h,00bh,00eh,00fh,010h,011h,0ffh
; A5D7h. List of record indexes, FFh ends it.
idx_list_a5d7:
	defb 003h,001h,00bh,00dh,00eh,010h,012h,0ffh
; A5DFh. List of record indexes, FFh ends it.
idx_list_a5df:
	defb 001h,00dh,010h,00eh,0ffh
; A5E4h. List of record indexes, FFh ends it.
idx_list_a5e4:
	defb 001h,00dh,00eh,00fh,013h,0ffh
; A5EAh. Three screen ids. pick_a6 matches the screen against them and uses the index to pick a word from idx_words_a5ed.
screens_a5ea:
	defb 00fh,00bh,014h
; A5EDh. Three words, each a list of record indexes into recs_a62e.
idx_words_a5ed:
	defw idx_list_a5f3
	defw idx_list_a5fe
	defw idx_list_a604
; A5F3h. List of record indexes, FFh ends it. pick_a6 reads one per step.
idx_list_a5f3:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,0ffh
; A5FEh. List of record indexes, FFh ends it. pick_a6 reads one per step.
idx_list_a5fe:
	defb 000h,001h,006h,009h,00ch,0ffh
; A604h. List of record indexes, FFh ends it. pick_a6 reads one per step.
idx_list_a604:
	defb 001h,003h,004h,005h,008h,009h,00ah,00bh,0ffh
; A60Dh. List of record indexes, FFh ends it. pick_a6 reads one per step.
idx_list_a60d:
	defb 001h,002h,003h,006h,00bh,00dh,00eh,00fh,010h,011h,0ffh
; A618h. List of record indexes, FFh ends it. pick_a6 reads one per step.
idx_list_a618:
	defb 001h,003h,00bh,00dh,00eh,00fh,010h,011h,012h,013h,0ffh
; A623h. List of record indexes, FFh ends it. pick_a6 reads one per step.
idx_list_a623:
	defb 001h,003h,00bh,00dh,00eh,00fh,010h,011h,012h,013h,0ffh
; A62Eh. Twenty 4-byte records. fill_e280 and pick_a6 copy them (a position word and a second word).
recs_a62e:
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
; A67Eh. Byte table. byte_67e returns the byte at A. A is the pin kind
; minus 1. Index 0 is 30h, the handgun. Index 30h is FFh, pin kind 31h,
; and the only FFh: add_ammo, not a count of its own.
bytes_a67e:
	defb 030h,030h,015h,000h,006h,005h,005h,005h,001h,005h,005h,001h,005h,001h,001h,001h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
	defb 0ffh
; A6AFh. Fifty words. word_gfx returns the word at 2*A (VRAM positions).
words_a6af:
	defw 00080h,02080h,04080h,018b0h,05080h,06080h,07080h,08080h
	defw 09080h,0a080h,0b080h,0c080h,0d080h,0e080h,0f080h,00090h
	defw 01090h,02090h,03090h,018b0h,04090h,05090h,06090h,07090h
	defw 08090h,09090h,0a090h,0b090h,0b090h,0e090h,020a0h,030a0h
	defw 040a0h,050a0h,050a0h,050a0h,050a0h,050a0h,050a0h,050a0h
	defw 050a0h,050a0h,060a0h,018b0h,070a0h,080a0h,080a0h,080a0h
	defw 0a0a0h,090a0h
; A713h. One byte per pager. ca75_38 stores the pager's byte at CA75h.
bytes_a713:
	defb 055h,07dh,07dh,055h,075h,055h,055h,05dh,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,055h,055h
; A727h. Eight bytes per pager. apply_idx stores the byte selected by idx0 and by idx1.
idx_a727:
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
; A7C7h. Cell codes of a 2 by 3 grid list_a7cd draws on a match.
grid_a7c7:
	defb 0e7h,0ech,0e8h,0e9h,0eah,0ebh
; A7CDh. Four-byte records: pager, byte and a word. FFh ends the list. list_a7cd matches the cell byte against them.
recs_a7cd:
	defb 003h,003h,068h,044h
	defb 003h,004h,078h,064h
	defb 003h,013h,068h,064h
	defb 004h,00bh,068h,044h
	defb 00ah,009h,048h,044h
	defb 00ah,00ah,048h,024h
	defb 00ch,006h,048h,034h
	defb 00ch,006h,088h,034h
	defb 0ffh
; A7EEh. Offset pairs and bytes bank 0C reads (not decoded).
offsets_a7ee:
	defb 0e0h,0f8h,0f0h,0f8h,0e1h,0f8h,0f1h,0f8h,020h,010h,0e9h,0e8h,0e9h,0f8h
	defb 0e9h,008h,0f9h,0e8h,0f9h,0f8h,0f9h,008h,009h,0e8h,009h,0f8h,009h,008h
; A80Ah. Twelve words. Bank 0C indexes the table from A808h by A (index 0 is unused); each word is a list in this bank.
lists_a80a:
	defw list_a852
	defw list_a852
	defw list_a852
	defw list_a852
	defw list_a852
	defw list_a852
	defw list_a852
	defw list_a852
	defw list_a852
	defw list_a852
	defw list_a8d3
	defw list_a852
; A822h. 6 bytes that no traced table reaches.
unrefd_a822:
	defb 000h,000h,000h,000h,000h,000h
; A828h. Ten words, each a list in this bank.
lists_a828:
	defw list_a975
	defw list_a996
	defw list_a954
	defw list_a83c
	defw list_a9b7
	defw list_a9dc
	defw list_a90c
	defw list_a94d
	defw list_a84d
	defw list_a84d
; A83Ch. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a83c:
	defb 002h,001h,0f0h,001h,0f4h,001h,0f8h,001h,0fch,001h,028h,001h,02ch,001h,030h,001h
	defb 038h
; A84Dh. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a84d:
	defb 002h,001h,0e8h,001h,0ech
; A852h. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a852:
	defb 004h,000h,040h,000h,044h,001h,048h,001h,04ch,002h,040h,002h,044h,003h,050h,003h
	defb 054h,000h,058h,000h,05ch,001h,060h,001h,064h,002h,058h,002h,05ch,003h,068h,003h
	defb 06ch,000h,070h,000h,074h,001h,078h,001h,07ch,002h,070h,002h,074h,003h,080h,003h
	defb 084h,000h,088h,000h,08ch,001h,090h,001h,094h,002h,088h,002h,08ch,003h,098h,003h
	defb 09ch,000h,0a0h,000h,0a4h,001h,048h,001h,04ch,000h,0a8h,000h,0ach,001h,048h,001h
	defb 04ch,000h,0c0h,000h,0c4h,001h,060h,001h,064h,000h,0c8h,000h,0cch,001h,060h,001h
	defb 064h,000h,0d0h,000h,0d4h,001h,078h,001h,07ch,000h,0d8h,000h,0dch,001h,078h,001h
	defb 07ch,000h,0b0h,000h,0b4h,001h,090h,001h,094h,000h,0b8h,000h,0bch,001h,090h,001h
	defb 094h
; A8D3h. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a8d3:
	defb 004h,000h,040h,000h,044h,001h,048h,001h,04ch,002h,040h,002h,044h,003h,050h,003h
	defb 054h,000h,058h,000h,05ch,001h,060h,001h,064h,002h,058h,002h,05ch,003h,068h,003h
	defb 06ch,000h,070h,000h,074h,001h,078h,001h,07ch,000h,080h,000h,084h,001h,078h,001h
	defb 07ch,000h,088h,000h,08ch,001h,078h,001h,07ch
; A90Ch. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a90c:
	defb 002h,001h,040h,001h,044h,001h,048h,001h,04ch,001h,0a0h,001h,0a4h,001h,0a8h,001h
	defb 0ach,001h,050h,001h,054h,001h,058h,001h,05ch,001h,0b0h,001h,0b4h,001h,0b8h,001h
	defb 0bch,001h,060h,001h,064h,001h,068h,001h,06ch,001h,070h,001h,074h,001h,078h,001h
	defb 07ch,001h,080h,001h,084h,001h,088h,001h,08ch,001h,0c0h,001h,0c4h,001h,0c8h,001h
	defb 0cch
; A94Dh. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a94d:
	defb 001h,001h,090h,001h,094h,001h,098h
; A954h. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a954:
	defb 002h,001h,040h,001h,044h,001h,048h,001h,04ch,001h,050h,001h,054h,001h,058h,001h
	defb 05ch,001h,060h,001h,064h,001h,068h,001h,06ch,001h,070h,001h,074h,001h,078h,001h
	defb 07ch
; A975h. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a975:
	defb 002h,001h,040h,001h,044h,003h,048h,003h,04ch,001h,050h,001h,054h,003h,058h,003h
	defb 05ch,001h,060h,001h,064h,003h,068h,003h,06ch,001h,0a0h,001h,0a4h,003h,0a8h,003h
	defb 0ach
; A996h. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a996:
	defb 002h,001h,070h,001h,074h,003h,078h,003h,07ch,001h,080h,001h,084h,003h,088h,003h
	defb 08ch,001h,090h,001h,094h,003h,098h,003h,09ch,001h,0b0h,001h,0b4h,003h,0b8h,003h
	defb 0bch
; A9B7h. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a9b7:
	defb 012h,006h,040h,006h,044h,009h,048h,009h,04ch,00ch,050h,00ch,054h,005h,058h,005h
	defb 05ch,008h,060h,008h,064h,00bh,068h,00bh,06ch,007h,070h,007h,074h,00ah,078h,00ah
	defb 07ch,00dh,080h,00dh,084h
; A9DCh. List of count bytes and pairs. The word tables at A80Ah and A828h point at it (the format is not decoded).
list_a9dc:
	defb 002h,001h,0f0h,001h,0f4h,001h,0f8h,001h,0fch,001h,0f8h,001h,0fch,001h,0f0h,001h
	defb 0f4h
; A9EDh. Cell codes of the 6 by 0Ch grid d8_page blits.
grid_a9ed:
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
; AA35h. Stream for unpack: 262 bytes that expand to 391 bytes at E900h, the cells draw_d8 blits. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_aa35:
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
; AB3Bh. Nine words. word_ab35 indexes the table from AB35h by actor kind, so kinds 0-2 would fall in the bytes before it. Each word is a list that the frame (below 80h) indexes for a record number.
frames_ab3b:
	defw frame_list_ab55
	defw frame_list_ab55
	defw frame_list_ab4d
	defw frame_list_ab68
	defw frame_list_ab6e
	defw frame_list_ab55
	defw frame_list_ab77
	defw frame_list_ab84
	defw frame_list_ab55
; AB4Dh. Record numbers for recs_ab9f, one byte per frame.
frame_list_ab4d:
	defb 006h,000h,006h,000h,006h,000h,006h,000h
; AB55h. Record numbers for recs_ab9f, one byte per frame.
frame_list_ab55:
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 002h,002h,000h
; AB68h. Record numbers for recs_ab9f, one byte per frame.
frame_list_ab68:
	defb 003h,003h,003h,003h,003h,003h
; AB6Eh. Record numbers for recs_ab9f, one byte per frame.
frame_list_ab6e:
	defb 007h,00fh,010h,011h,008h,009h,00ah,00bh,012h
; AB77h. Record numbers for recs_ab9f, one byte per frame.
frame_list_ab77:
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,000h,00ch,00dh,000h
; AB84h. Record numbers for recs_ab9f, one byte per frame.
frame_list_ab84:
	defb 000h,001h,000h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; AB9Ch. Three bytes. word_ab35 indexes them by the frame (above 80h) and picks a record from recs_ab9f.
bytes_ab9c:
	defb 00eh,000h,000h
; AB9Fh. Four-byte frame records. word_ab35 returns the one the byte from bytes_ab9c selects.
recs_ab9f:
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
	defb 0f1h,0f8h
; ABE5h. 6 bytes that no traced table reaches.
unrefd_abe5:
	defb 0f1h,000h,0f8h,0f8h,008h,0f8h
; ABEBh. Nine words. word_abe5 indexes the table from ABE5h by actor kind, so kinds 0-2 would fall in the bytes before it. Each word is a list of 2-byte offsets that the frame (below 80h) indexes.
offsets_abeb:
	defw offset_list_ac31
	defw offset_list_ac57
	defw offset_list_ac09
	defw offset_list_abfd
	defw offset_list_acb1
	defw offset_list_ac19
	defw offset_list_acc3
	defw offset_list_ac81
	defw offset_list_ac69
; ABFDh. Two-byte offsets, one word per frame.
offset_list_abfd:
	defb 040h,048h,050h,058h,060h,068h,070h,078h,098h,090h,0a8h,0a0h
; AC09h. Two-byte offsets, one word per frame.
offset_list_ac09:
	defb 040h,048h,050h,058h,060h,068h,070h,078h,080h,088h,090h,098h,0a0h,0a8h,0b0h,0b8h
; AC19h. Two-byte offsets, one word per frame.
offset_list_ac19:
	defb 040h,048h,040h,050h,058h,060h,058h,068h,070h,078h,070h,080h,0b8h,0c0h,0b8h,0c8h
	defb 088h,090h,098h,0a0h,0a8h,0b0h,0d0h,0d8h
; AC31h. Two-byte offsets, one word per frame.
offset_list_ac31:
	defb 040h,048h,040h,050h,060h,068h,060h,070h,080h,088h,080h,090h,0d0h,0d8h,0d0h,0e0h
	defb 040h,048h,058h,048h,060h,068h,078h,068h,080h,090h,098h,090h,0d0h,0e0h,0e8h,0e0h
	defb 0a0h,0b0h,0a8h,0b0h,0c0h,0c8h
; AC57h. Two-byte offsets, one word per frame.
offset_list_ac57:
	defb 040h,048h,040h,050h,040h,048h,040h,050h,058h,060h,058h,068h,058h,060h,058h,068h
	defb 070h,078h
; AC69h. Two-byte offsets, one word per frame.
offset_list_ac69:
	defb 040h,048h,040h,050h,060h,068h,060h,070h,080h,088h,080h,090h,0a0h,0a8h,0a0h,0b0h
	defb 058h,048h,078h,068h,098h,088h,0b8h,0a8h
; AC81h. Two-byte offsets, one word per frame.
offset_list_ac81:
	defb 040h,048h,040h,050h,068h,070h,068h,078h,090h,098h,090h,0a0h,0b8h,0c0h,0b8h,0c8h
	defb 058h,048h,060h,048h,080h,070h,088h,070h,0a8h,098h,0b0h,098h,0d0h,0c0h,0d8h,0c0h
	defb 040h,048h,050h,058h,060h,068h,070h,078h,090h,098h,0a0h,0a8h,0b8h,0b0h,0c8h,0c0h
; ACB1h. Two-byte offsets, one word per frame.
offset_list_acb1:
	defb 040h,068h,060h,088h,050h,078h,098h,0b0h,048h,070h,090h,0a8h,058h,080h,0a0h,0b8h
	defb 060h,088h
; ACC3h. Two-byte offsets, one word per frame.
offset_list_acc3:
	defb 040h,048h,040h,050h,060h,068h,060h,070h,080h,088h,080h,090h,0b0h,0b8h,0b0h,0c0h
	defb 058h,050h,078h,070h,098h,090h,0c8h,0c0h,0a0h,0a8h
; ACDDh. Three 2-byte offsets. word_abe5 adds twice the frame (bit 7 cleared) to this address when the frame is 80h or more.
offsets_acdd:
	defb 0c0h,0c0h,0c8h,0d0h,0d8h,0e0h
; ACE3h. 11 words. unpack_fr indexes the table from ACE1h by the actor kind (kind 0 is not used) when the frame is below 80h; each word is an unpack stream for the actor pattern list.
streams_ace3:
	defw stream_acf9
	defw stream_acf9
	defw stream_acf9
	defw stream_ad14
	defw stream_ad3c
	defw stream_ad55
	defw stream_ad75
	defw stream_ad89
	defw stream_ada3
	defw stream_adbd
	defw stream_ae05
; ACF9h. Stream for unpack: 27 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_acf9:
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
; AD14h. Stream for unpack: 40 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ad14:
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
; AD3Ch. Stream for unpack: 25 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ad3c:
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
; AD55h. Stream for unpack: 23 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ad55:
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
; AD6Ch. Stream for unpack: 9 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ad6c:
	defb 010h,003h			; 16 x 03h
	defb 010h,04ch			; 16 x 4Ch
	defb 010h,003h			; 16 x 03h
	defb 010h,04ch			; 16 x 4Ch
	defb 000h				; end
; AD75h. Stream for unpack: 20 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ad75:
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
; AD89h. Stream for unpack: 26 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ad89:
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
; ADA3h. Stream for unpack: 26 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ada3:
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
; ADBDh. Stream for unpack: 37 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_adbd:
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
; ADE2h. Four words. unpack_fr indexes it by the timer low bits for kind 0Ah at frame 14h or more.
streams_ade2:
	defw stream_adea
	defw stream_adf3
	defw stream_adea
	defw stream_adfc
; ADEAh. Stream for unpack: 9 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_adea:
	defb 010h,00ah			; 16 x 0Ah
	defb 010h,00fh			; 16 x 0Fh
	defb 010h,00ah			; 16 x 0Ah
	defb 010h,00fh			; 16 x 0Fh
	defb 000h				; end
; ADF3h. Stream for unpack: 9 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_adf3:
	defb 010h,002h			; 16 x 02h
	defb 010h,00fh			; 16 x 0Fh
	defb 010h,002h			; 16 x 02h
	defb 010h,00fh			; 16 x 0Fh
	defb 000h				; end
; ADFCh. Stream for unpack: 9 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_adfc:
	defb 010h,009h			; 16 x 09h
	defb 010h,00fh			; 16 x 0Fh
	defb 010h,009h			; 16 x 09h
	defb 010h,00fh			; 16 x 0Fh
	defb 000h				; end
; AE05h. Stream for unpack: 30 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ae05:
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
; AE23h. Stream for unpack: 9 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ae23:
	defb 010h,00ah			; 16 x 0Ah
	defb 010h,00bh			; 16 x 0Bh
	defb 010h,00ah			; 16 x 0Ah
	defb 010h,00bh			; 16 x 0Bh
	defb 000h				; end
; AE2Ch. Stream for unpack: 9 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_ae2c:
	defb 010h,003h			; 16 x 03h
	defb 010h,00ch			; 16 x 0Ch
	defb 010h,003h			; 16 x 03h
	defb 010h,00ch			; 16 x 0Ch
	defb 000h				; end
; AE35h. Stream for unpack: 3 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes. The high-hits flash: 64 bytes of palette 07h.
stream_ae35:
	defb 040h,007h			; 64 x 07h
	defb 000h				; end
; AE38h. Stream for unpack: 3 bytes that expand to 64 bytes (an actor pattern list unpack_fr unpacks). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes. The low-hits flash: 64 bytes of palette 0Ah.
stream_ae38:
	defb 040h,00ah			; 64 x 0Ah
	defb 000h				; end
; AE3Bh. Cell codes of the 6 by 5 grid grid_hl draws at (60h, 40h).
grid_ae3b:
	defb 065h,019h,01ch,01ch,06ch,055h
	defb 01ah,01bh,01bh,06dh,080h,080h
	defb 080h,05ah,080h,080h,080h,080h
	defb 080h,080h,05bh,05ch,080h,080h
	defb 064h,069h,020h,01fh,01fh,06dh
; AE59h. Cell codes of the 5 by 0Ch grid grid_ae59 draws at (48h, 0) with grid_lmmm2_other_c0.
grid_ae59:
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
colors_ae95:
	defb 000h,000h,000h
	defb 001h,070h,003h
	defb 002h,060h,001h
	defb 003h,044h,004h
	defb 00fh,077h,007h
	defb 0ffh
; AEA5h. Glyph list draw_glyph_list draws at (40h, 40h): cell codes, FEh then an X step for the next row, FFh ends it.
glyph_list_aea5:
	defb 001h,002h,003h,0feh,0f8h,004h,005h,006h,007h,0feh,0f0h,008h,009h,00ah,00bh,00eh
	defb 00fh,010h,011h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,0feh
	defb 000h,00ch,002h,00dh,012h,013h,014h,015h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh
	defb 02fh,030h,031h,032h,033h,034h,0feh,010h,016h,019h,017h,0feh,0f8h,018h,019h,01ah
	defb 0ffh
; AEE6h. 13 1bpp glyphs of 8 bytes. mode0_init draws them with glyph_run at (0, 8) in color 1.
glyphs_aee6:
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
; AF4Eh. 13 1bpp glyphs of 8 bytes. mode0_init draws them with glyph_run at (0, 70h) in color 2.
glyphs_af4e:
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
; AFB6h. 26 1bpp glyphs of 8 bytes. mode0_init draws them with glyph_run at (0, D8h) in color 3.
glyphs_afb6:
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
; B086h. Twenty words, one per pager_index. Each is a list of 5-byte records that spawn_ce arms into actors at CE00h; FFh ends the list.
spawn_lists_b086:
	defw spawn_list_b0be
	defw spawn_list_b0f1
	defw spawn_list_b13d
	defw spawn_list_b157
	defw spawn_list_b18f
	defw spawn_list_b1ef
	defw spawn_list_b222
	defw spawn_list_b23c
	defw spawn_list_b260
	defw spawn_list_b270
	defw spawn_list_b28a
	defw spawn_list_b2b8
	defw spawn_list_b2cd
	defw spawn_list_b2ec
	defw 0b0f0h
	defw spawn_list_b30b
	defw 0b0f0h
	defw 0b0f0h
	defw spawn_list_b316
	defw 0b0f0h
; B0AEh. List of 5-byte records snake_d arms into the actor at D300h when CA65h is 0Dh; FFh ends it.
spawn_list_b0ae:
	defb 001h,040h,048h,000h,0c0h
	defb 001h,040h,078h,000h,0c0h
	defb 001h,070h,060h,000h,0c0h
	defb 0ffh
; B0BEh. List of 5-byte records, FFh ends it.
spawn_list_b0be:
	defb 001h,0adh,02bh,038h,000h
	defb 001h,029h,02bh,026h,001h
	defb 001h,012h,016h,036h,082h
	defb 001h,029h,06ch,038h,043h
	defb 001h,033h,08ah,037h,004h
	defb 001h,052h,08ch,048h,085h
	defb 001h,079h,0a6h,047h,046h
	defb 001h,061h,034h,047h,007h
	defb 001h,0abh,0a3h,046h,088h
	defb 001h,0a5h,043h,046h,009h
	defb 0ffh
; B0F1h. List of 5-byte records, FFh ends it.
spawn_list_b0f1:
	defb 001h,079h,059h,017h,080h
	defb 001h,020h,09dh,016h,001h
	defb 001h,05dh,0a9h,025h,082h
	defb 001h,05dh,0aah,045h,083h
	defb 001h,0b5h,096h,028h,084h
	defb 001h,06fh,070h,026h,085h
	defb 001h,059h,091h,048h,047h
	defb 001h,078h,050h,038h,048h
	defb 001h,05fh,093h,046h,009h
	defb 001h,02ch,08fh,047h,00ah
	defb 001h,047h,08ch,059h,00bh
	defb 002h,030h,090h,056h,04fh
	defb 015h,000h,000h,000h,000h
	defb 015h,000h,000h,000h,001h
	defb 00ch,070h,010h,039h,000h
	defb 0ffh
; B13Dh. List of 5-byte records, FFh ends it.
spawn_list_b13d:
	defb 001h,081h,08bh,028h,040h
	defb 001h,070h,052h,026h,041h
	defb 001h,087h,02ch,046h,042h
	defb 001h,04ah,06ah,048h,043h
	defb 001h,04ch,04ah,046h,084h
	defb 0ffh
; B157h. List of 5-byte records, FFh ends it.
spawn_list_b157:
	defb 001h,030h,031h,035h,080h
	defb 001h,07ch,08eh,025h,041h
	defb 001h,03dh,030h,036h,082h
	defb 001h,04bh,0a9h,056h,003h
	defb 001h,050h,06eh,039h,007h
	defb 001h,070h,070h,039h,008h
	defb 001h,090h,070h,039h,009h
	defb 004h,0b0h,070h,017h,045h
	defb 005h,030h,0b0h,049h,046h
	defb 015h,000h,000h,000h,040h
	defb 015h,000h,000h,000h,001h
	defb 0ffh
; B18Fh. List of 5-byte records, FFh ends it.
spawn_list_b18f:
	defb 001h,08bh,013h,035h,080h
	defb 001h,046h,0adh,036h,002h
	defb 001h,0aeh,00fh,047h,043h
	defb 008h,08eh,02eh,017h,084h
	defb 009h,034h,08eh,028h,085h
	defb 001h,07dh,036h,028h,006h
	defb 011h,0b4h,0a6h,025h,00bh
	defb 006h,0b0h,010h,057h,007h
	defb 015h,000h,000h,000h,000h
	defb 015h,000h,000h,000h,001h
	defb 00ah,017h,04ch,038h,000h
	defb 00ah,077h,04ch,038h,000h
	defb 00ah,077h,074h,038h,000h
	defb 00ah,017h,04ch,039h,000h
	defb 00ah,017h,08ch,039h,000h
	defb 00ah,077h,04ch,039h,000h
	defb 00ah,037h,04ch,048h,000h
	defb 00ah,037h,074h,048h,000h
	defb 00ah,0a7h,074h,048h,000h
	defb 0ffh
; B1EFh. List of 5-byte records, FFh ends it.
spawn_list_b1ef:
	defb 001h,036h,030h,046h,000h
	defb 001h,029h,010h,027h,041h
	defb 001h,02eh,08dh,047h,004h
	defb 001h,0ach,012h,028h,045h
	defb 001h,08fh,050h,038h,087h
	defb 001h,096h,0aeh,048h,088h
	defb 001h,031h,011h,048h,089h
	defb 015h,000h,000h,000h,000h
	defb 015h,000h,000h,000h,001h
	defb 015h,000h,000h,000h,002h
	defb 0ffh
; B222h. List of 5-byte records, FFh ends it.
spawn_list_b222:
	defb 010h,02ch,015h,027h,040h
	defb 010h,06fh,04eh,047h,041h
	defb 010h,04dh,05dh,0b6h,042h
	defb 011h,029h,0ach,0c7h,003h
	defb 010h,029h,04ch,0b9h,004h
	defb 0ffh
; B23Ch. List of 5-byte records, FFh ends it.
spawn_list_b23c:
	defb 010h,04ah,020h,028h,005h
	defb 010h,08dh,0a1h,019h,006h
	defb 001h,033h,0b3h,029h,040h
	defb 001h,038h,0aah,057h,041h
	defb 001h,075h,016h,057h,042h
	defb 001h,0a7h,088h,067h,043h
	defb 001h,01dh,03dh,067h,044h
	defb 0ffh
; B260h. List of 5-byte records, FFh ends it.
spawn_list_b260:
	defb 014h,080h,060h,056h,000h
	defb 014h,020h,020h,036h,001h
	defb 014h,020h,060h,037h,002h
	defb 0ffh
; B270h. List of 5-byte records, FFh ends it.
spawn_list_b270:
	defb 001h,09ch,015h,016h,040h
	defb 001h,057h,0a7h,016h,001h
	defb 001h,057h,035h,018h,002h
	defb 001h,05dh,0a7h,018h,043h
	defb 001h,054h,069h,018h,004h
	defb 0ffh
; B28Ah. List of 5-byte records, FFh ends it.
spawn_list_b28a:
	defb 001h,07bh,09ah,037h,040h
	defb 001h,07ch,023h,037h,041h
	defb 001h,05fh,017h,068h,084h
	defb 001h,073h,06fh,05ah,046h
	defb 001h,0b4h,04fh,06ah,007h
	defb 001h,079h,00dh,069h,008h
	defb 001h,02ch,051h,069h,049h
	defb 001h,020h,08fh,064h,04ah
; Kind 7. Cell byte 49h is cell0 4, cell1 9: screen 0Eh of zone 0Ah.
	defb 007h,058h,050h,049h,04eh
	defb 0ffh
; B2B8h. List of 5-byte records, FFh ends it.
spawn_list_b2b8:
	defb 001h,03ah,064h,028h,040h
	defb 001h,067h,08fh,048h,081h
	defb 001h,02ch,03eh,047h,082h
	defb 001h,05bh,040h,046h,083h
	defb 0ffh
; B2CDh. List of 5-byte records, FFh ends it.
spawn_list_b2cd:
	defb 010h,0aah,0a9h,038h,047h
	defb 010h,054h,010h,037h,088h
	defb 010h,0aeh,0ach,048h,089h
	defb 010h,054h,010h,047h,04ah
	defb 001h,030h,050h,036h,0c0h
	defb 001h,050h,050h,036h,0c0h
	defb 0ffh
; B2ECh. List of 5-byte records, FFh ends it.
spawn_list_b2ec:
	defb 001h,0adh,070h,037h,000h
	defb 001h,0a8h,051h,057h,041h
	defb 001h,089h,00ch,057h,082h
	defb 001h,080h,06ch,048h,043h
	defb 015h,000h,000h,000h,040h
	defb 015h,000h,000h,000h,041h
	defb 0ffh
; B30Bh. List of 5-byte records, FFh ends it.
spawn_list_b30b:
	defb 016h,000h,000h,046h,000h
	defb 017h,000h,000h,046h,000h
	defb 0ffh
; B316h. List of 5-byte records, FFh ends it.
spawn_list_b316:
	defb 00ch,040h,070h,077h,000h
	defb 00ch,050h,040h,077h,000h
	defb 00ch,050h,0a0h,077h,000h
	defb 0ffh
; B326h. 19 records of an id and a list word, FFh ends the table. The id is matched against a byte in the actor loop (id_n).
id_table_b326:
	defb 002h,060h,0b3h
	defb 009h,06bh,0b3h
	defb 00fh,071h,0b3h
	defb 010h,07ch,0b3h
	defb 013h,082h,0b3h
	defb 014h,088h,0b3h
	defb 015h,093h,0b3h
	defb 026h,099h,0b3h
	defb 029h,09fh,0b3h
	defb 02bh,0aah,0b3h
	defb 02dh,0b0h,0b3h
	defb 02eh,0b6h,0b3h
	defb 02fh,0c1h,0b3h
	defb 030h,0cch,0b3h
	defb 031h,0dch,0b3h
	defb 032h,0e7h,0b3h
	defb 036h,0edh,0b3h
	defb 037h,0f3h,0b3h
	defb 039h,0f9h,0b3h
	defb 0ffh
; B360h. List of 5-byte records, FFh ends it.
spawn_list_b360:
	defb 001h,06ah,01bh,017h,00dh
	defb 001h,06dh,0aah,017h,00eh
	defb 0ffh
; B36Bh. List of 5-byte records, FFh ends it.
spawn_list_b36b:
	defb 011h,060h,060h,017h,010h
	defb 0ffh
; B371h. List of 5-byte records, FFh ends it.
spawn_list_b371:
	defb 010h,060h,040h,017h,011h
	defb 010h,060h,090h,017h,012h
	defb 0ffh
; B37Ch. List of 5-byte records, FFh ends it.
spawn_list_b37c:
	defb 011h,060h,060h,017h,013h
	defb 0ffh
; B382h. List of 5-byte records, FFh ends it.
spawn_list_b382:
	defb 011h,070h,060h,017h,014h
	defb 0ffh
; B388h. List of 5-byte records, FFh ends it.
spawn_list_b388:
	defb 011h,080h,040h,017h,015h
	defb 010h,080h,080h,017h,016h
	defb 0ffh
; B393h. List of 5-byte records, FFh ends it.
spawn_list_b393:
	defb 011h,060h,05ch,017h,017h
	defb 0ffh
; B399h. List of 5-byte records, FFh ends it.
spawn_list_b399:
	defb 011h,060h,060h,016h,018h
	defb 0ffh
; B39Fh. List of 5-byte records, FFh ends it.
spawn_list_b39f:
	defb 010h,060h,040h,018h,019h
	defb 011h,080h,090h,018h,01ah
	defb 0ffh
; B3AAh. List of 5-byte records, FFh ends it.
spawn_list_b3aa:
	defb 010h,060h,060h,017h,01bh
	defb 0ffh
; B3B0h. List of 5-byte records, FFh ends it.
spawn_list_b3b0:
	defb 014h,080h,060h,027h,003h
	defb 0ffh
; B3B6h. List of 5-byte records, FFh ends it.
spawn_list_b3b6:
	defb 001h,030h,020h,017h,04ch
	defb 001h,050h,0b0h,017h,04dh
	defb 0ffh
; B3C1h. List of 5-byte records, FFh ends it.
spawn_list_b3c1:
	defb 010h,059h,040h,017h,01ch
	defb 010h,080h,080h,017h,01dh
	defb 0ffh
; B3CCh. List of 5-byte records, FFh ends it.
spawn_list_b3cc:
	defb 010h,059h,035h,017h,01eh
	defb 011h,080h,050h,017h,01fh
	defb 011h,060h,080h,017h,020h
	defb 0ffh
; B3DCh. List of 5-byte records, FFh ends it.
spawn_list_b3dc:
	defb 015h,000h,000h,000h,000h
	defb 015h,000h,000h,000h,001h
	defb 0ffh
; B3E7h. List of 5-byte records, FFh ends it.
spawn_list_b3e7:
	defb 001h,079h,088h,017h,004h
	defb 0ffh
; B3EDh. List of 5-byte records, FFh ends it.
spawn_list_b3ed:
	defb 010h,060h,060h,017h,021h
	defb 0ffh
; B3F3h. List of 5-byte records, FFh ends it.
spawn_list_b3f3:
	defb 010h,060h,060h,017h,022h
	defb 0ffh
; B3F9h. List of 5-byte records, FFh ends it.
spawn_list_b3f9:
	defb 012h,038h,048h,027h,000h
	defb 012h,038h,060h,027h,001h
	defb 012h,040h,068h,027h,002h
	defb 012h,050h,040h,027h,003h
	defb 012h,050h,078h,027h,004h
	defb 012h,060h,058h,027h,005h
	defb 012h,068h,040h,027h,006h
	defb 012h,068h,078h,027h,007h
	defb 012h,078h,048h,027h,008h
	defb 012h,078h,060h,027h,009h
	defb 012h,080h,070h,027h,00ah
	defb 0ffh
; B431h. 3-byte records, FFh ends the list. id_c walks them.
recs_b431:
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
; B492h. Four-bit pixel rows put_grid draws for pager other than 1 and a first byte of 1.
pixels_b492:
	defb 0e7h,077h,000h,000h,0eeh,0eeh,0eeh,0eeh,0eeh,0e7h,077h,000h,000h,0eeh
	defb 0eeh,0eeh,0eeh,0eeh,0e7h,077h,000h,000h,077h,077h,077h,077h,07eh,0e7h
	defb 077h,000h,000h,077h,077h,077h,077h,07eh,0e7h,077h,000h,000h,077h,077h
	defb 077h,077h,07eh,0e7h,077h,000h,000h,007h,077h,077h,077h,07eh,0e7h,077h
	defb 000h,000h,000h,000h,000h,000h,00eh,0e7h,077h,070h,000h,000h,000h,000h
	defb 000h,00eh,0e7h,077h,077h,000h,000h,000h,000h,000h,00eh,0e7h,077h,077h
	defb 000h,000h,000h,000h,000h,00eh,0e7h,077h,077h,000h,000h,000h,000h,000h
	defb 00eh,0e7h,077h,077h,077h,077h,077h,077h,077h,07eh,0e7h,077h,077h,077h
	defb 077h,077h,077h,077h,07eh,0e7h,077h,077h,077h,077h,077h,077h,077h,07eh
; B510h. Four-bit pixel rows put_grid draws for pager other than 1 and a first byte of 2.
pixels_b510:
	defb 0e7h,070h,000h,077h,070h,000h,077h,077h,07eh,0e7h,070h,000h,077h,070h
	defb 000h,077h,077h,07eh,0e7h,070h,000h,077h,070h,000h,077h,077h,07eh,0e7h
	defb 070h,000h,077h,070h,000h,077h,077h,07eh,0e7h,070h,000h,077h,070h,000h
	defb 077h,077h,07eh,0e7h,070h,000h,077h,070h,000h,077h,077h,07eh,0e7h,070h
	defb 000h,077h,070h,000h,077h,077h,07eh,0e7h,070h,000h,077h,070h,000h,077h
	defb 077h,07eh,0e7h,070h,000h,077h,070h,000h,077h,077h,07eh,0e0h,000h,000h
	defb 077h,070h,000h,077h,077h,07eh,0e0h,000h,000h,077h,070h,000h,077h,077h
	defb 07eh,0e0h,000h,000h,077h,070h,000h,077h,077h,07eh,0e0h,000h,000h,000h
	defb 000h,000h,000h,000h,00eh,0e0h,000h,000h,000h,000h,000h,000h,000h,00eh
; B58Eh. Four-bit pixel rows put_grid draws for pager 1 and a first byte above 1.
pixels_b58e:
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0e0h,000h
	defb 000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,07eh,0eeh
	defb 0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e0h,000h,000h
	defb 000h,000h,00eh,0eeh,0eeh,0eeh,0e7h,000h,000h,000h,000h,07eh,0eeh,0eeh
	defb 0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h
	defb 000h,00eh,0eeh,0eeh,0eeh,0e7h,000h,000h,000h,000h,07eh,0eeh,0eeh,0eeh
; B60Ch. Four-bit pixel rows put_grid draws for pager 1 and a first byte of 1.
pixels_b60c:
	defb 0e7h,000h,000h,000h,000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h
	defb 00eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e7h
	defb 000h,000h,000h,000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh
	defb 0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e7h,000h
	defb 000h,000h,000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh
	defb 0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e7h,000h,000h
	defb 000h,000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh
	defb 0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh,0e7h,000h,000h,000h
	defb 000h,07eh,0eeh,0eeh,0eeh,0e0h,000h,000h,000h,000h,00eh,0eeh,0eeh,0eeh
; B68Ah. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
tab_b68a:
	defb 000h,000h,000h,000h,000h
; B68Fh. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
tab_b68f:
	defb 000h,000h,000h,000h,000h
; B694h. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
tab_b694:
	defb 000h,000h,003h,000h,000h
	defb 000h,001h,002h,000h,000h
	defb 000h,000h,000h,000h,000h
; B6A3h. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
tab_b6a3:
	defb 000h,000h,000h,000h,000h
; B6A8h. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
tab_b6a8:
	defb 000h,000h,000h,000h,000h
; B6ADh. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
tab_b6ad:
	defb 000h,000h,002h,000h,000h
; B6B2h. Byte table the save-menu code (bank 0C) indexes with add_hl_a.
tab_b6b2:
	defb 000h,000h,001h,000h,000h
	defb 000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h
; B6C1h. Eight cell codes (2 rows of 4) bank 0C draws.
cells_b6c1:
	defb 0e8h,0e9h,0eah,0ebh
	defb 0e0h,0e1h,0e2h,0e3h
; B6C9h. Eight cell codes (2 rows of 4) bank 0C draws.
cells_b6c9:
	defb 0ech,0edh,0eeh,0efh
	defb 0e4h,0e5h,0e6h,0e7h
; B6D1h. Eight cell codes (2 rows of 4) bank 0C draws.
cells_b6d1:
	defb 068h,069h,06ah,06bh
	defb 060h,061h,062h,063h
; B6D9h. Eight cell codes (2 rows of 4) bank 0C draws.
cells_b6d9:
	defb 06ch,06dh,06eh,06fh
	defb 064h,065h,066h,067h
; B6E1h. Eight bytes. Bank 0C indexes them with twice a random value.
tab_b6e1:
	defb 000h,002h,001h,002h,002h,006h,003h,004h
; B6E9h. Six-byte records. off_6e picks one by 6 times an index.
recs_b6e9:
	defb 000h,006h,002h,002h,008h,002h
	defb 001h,006h,006h,002h,007h,002h
	defb 002h,002h,001h,006h,004h,002h
	defb 005h,002h,003h,002h,004h,006h
; B701h. Eight bytes bank 0C copies for the first D300h actor.
tab_b701:
	defb 078h,018h,09ch,048h,09ch,058h,0ach,088h
; B709h. Position pairs bank 0C copies for the D300h actors.
tab_b709:
	defb 040h,088h,060h,098h,080h,048h,080h,068h,080h,088h,0a0h,038h,0a0h,058h,0a0h,078h
	defb 0a0h,098h,040h,028h,040h,048h,040h,068h,060h,038h,060h,058h,060h,078h,080h,028h
; B729h. Position pairs.
tab_b729:
	defb 070h,008h,090h,008h,050h,068h,070h,068h,090h,068h
; B733h. Position pairs.
tab_b733:
	defb 008h,008h,028h,008h,048h,008h,068h,008h,088h,008h
	defb 008h,068h,028h,068h,048h,068h,068h,068h,088h,068h
; B747h. Twenty words, one per pager_index. unpack_e740 unpacks the stream the pager selects into E740h.
streams_b747:
	defw stream_b797
	defw stream_b79c
	defw stream_b7ad
	defw stream_b7b0
	defw stream_b7c6
	defw stream_b7e0
	defw stream_b7e7
	defw stream_b7f2
	defw stream_b7fa
	defw stream_b7fd
	defw stream_b802
	defw stream_b80d
	defw stream_b810
	defw stream_b815
	defw stream_b81c
	defw stream_b821
	defw stream_b826
	defw stream_b829
	defw stream_b82c
	defw stream_b837
; B76Fh. Twenty words, one per pager_index. colors_id picks one and indexes it by the screen byte at E740h; the word found there is a palette list.
palette_tables_b76f:
	defw palettes_b840
	defw palettes_b848
	defw palettes_b850
	defw palettes_b852
	defw palettes_b85e
	defw palettes_b86c
	defw palettes_b870
	defw palettes_b876
	defw palettes_b87c
	defw palettes_b87e
	defw palettes_b882
	defw palettes_b888
	defw palettes_b88a
	defw palettes_b88a
	defw palettes_b88a
	defw palettes_b88a
	defw palettes_b88a
	defw palettes_b876
	defw palettes_b894
	defw palettes_b89a
; B797h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b797:
	defb 00ah,000h			; 10 x 00h
	defb 003h,001h			; 3 x 01h
	defb 000h				; end
; B79Ch. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b79c:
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
; B7ADh. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b7ad:
	defb 009h,000h			; 9 x 00h
	defb 000h				; end
; B7B0h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b7b0:
	defb 003h,003h			; 3 x 03h
	defb 092h			; copy 18
	defb 002h,002h,003h,004h,003h,002h,002h,005h
	defb 002h,002h,001h,001h,002h,002h,001h,001h
	defb 002h,002h
	defb 000h				; end
; B7C6h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b7c6:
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
; B7E0h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b7e0:
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 001h
	defb 004h,000h			; 4 x 00h
	defb 000h				; end
; B7E7h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b7e7:
	defb 007h,000h			; 7 x 00h
	defb 081h			; copy 1
	defb 002h
	defb 008h,000h			; 8 x 00h
	defb 081h			; copy 1
	defb 001h
	defb 011h,000h			; 17 x 00h
	defb 000h				; end
; B7F2h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b7f2:
	defb 00bh,000h			; 11 x 00h
	defb 082h			; copy 2
	defb 001h,000h
	defb 008h,001h			; 8 x 01h
	defb 000h				; end
; B7FAh. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b7fa:
	defb 010h,000h			; 16 x 00h
	defb 000h				; end
; B7FDh. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b7fd:
	defb 003h,000h			; 3 x 00h
	defb 002h,001h			; 2 x 01h
	defb 000h				; end
; B802h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b802:
	defb 00bh,001h			; 11 x 01h
	defb 002h,000h			; 2 x 00h
	defb 003h,002h			; 3 x 02h
	defb 002h,000h			; 2 x 00h
	defb 007h,002h			; 7 x 02h
	defb 000h				; end
; B80Dh. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b80d:
	defb 009h,000h			; 9 x 00h
	defb 000h				; end
; B810h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b810:
	defb 004h,000h			; 4 x 00h
	defb 005h,001h			; 5 x 01h
	defb 000h				; end
; B815h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b815:
	defb 081h			; copy 1
	defb 000h
	defb 004h,003h			; 4 x 03h
	defb 002h,000h			; 2 x 00h
	defb 000h				; end
; B81Ch. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b81c:
	defb 004h,000h			; 4 x 00h
	defb 002h,004h			; 2 x 04h
	defb 000h				; end
; B821h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b821:
	defb 081h			; copy 1
	defb 000h
	defb 004h,002h			; 4 x 02h
	defb 000h				; end
; B826h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b826:
	defb 004h,000h			; 4 x 00h
	defb 000h				; end
; B829h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b829:
	defb 006h,000h			; 6 x 00h
	defb 000h				; end
; B82Ch. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b82c:
	defb 005h,000h			; 5 x 00h
	defb 003h,001h			; 3 x 01h
	defb 081h			; copy 1
	defb 002h
	defb 003h,001h			; 3 x 01h
	defb 008h,000h			; 8 x 00h
	defb 000h				; end
; B837h. Stream for unpack, expanded to E740h by unpack_e740 for a pager. 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_b837:
	defb 005h,000h			; 5 x 00h
	defb 001h,001h			; 1 x 01h
	defb 001h,002h			; 1 x 02h
	defb 001h,003h			; 1 x 03h
	defb 000h				; end
; B840h. 4 words, one per screen byte. Each is a palette list for set_colors.
palettes_b840:
	defw colors_b96a
	defw colors_b97d
	defw colors_b9a4
	defw colors_b9b7
; B848h. 4 words, one per screen byte. Each is a palette list for set_colors.
palettes_b848:
	defw colors_b9ca
	defw colors_b9ca
	defw colors_b9d7
	defw colors_b9ca
; B850h. 1 words, one per screen byte. Each is a palette list for set_colors.
palettes_b850:
	defw colors_b9f4
; B852h. 6 words, one per screen byte. Each is a palette list for set_colors.
palettes_b852:
	defw colors_ba01
	defw colors_ba11
	defw colors_ba21
	defw colors_ba31
	defw colors_ba41
	defw colors_b9ca
; B85Eh. 7 words, one per screen byte. Each is a palette list for set_colors.
palettes_b85e:
	defw colors_ba51
	defw colors_ba61
	defw colors_ba71
	defw colors_ba81
	defw colors_ba91
	defw colors_baa1
	defw colors_b9ca
; B86Ch. 2 words, one per screen byte. Each is a palette list for set_colors.
palettes_b86c:
	defw colors_bb35
	defw colors_b9ca
; B870h. 3 words, one per screen byte. Each is a palette list for set_colors.
palettes_b870:
	defw colors_bae8
	defw colors_baf8
	defw colors_b9ca
; B876h. 3 words, one per screen byte. Each is a palette list for set_colors.
palettes_b876:
	defw colors_bb08
	defw colors_bb18
	defw colors_bb25
; B87Ch. 1 words, one per screen byte. Each is a palette list for set_colors.
palettes_b87c:
	defw colors_bb35
; B87Eh. 2 words, one per screen byte. Each is a palette list for set_colors.
palettes_b87e:
	defw colors_bb18
	defw colors_b97d
; B882h. 3 words, one per screen byte. Each is a palette list for set_colors.
palettes_b882:
	defw colors_bb45
	defw colors_b9a4
	defw colors_bb55
; B888h. 1 words, one per screen byte. Each is a palette list for set_colors.
palettes_b888:
	defw colors_b9ca
; B88Ah. 5 words, one per screen byte. Each is a palette list for set_colors.
palettes_b88a:
	defw colors_b9f4
	defw colors_bb78
	defw colors_b9a4
	defw colors_bb88
	defw colors_bb98
; B894h. 3 words, one per screen byte. Each is a palette list for set_colors.
palettes_b894:
	defw colors_b9ca
	defw colors_bba8
	defw colors_bbb5
; B89Ah. 3 words, one per screen byte. Each is a palette list for set_colors.
palettes_b89a:
	defw colors_bbc5
	defw colors_bbd5
	defw colors_bbe5
; B8A0h. 330 words, one per gfx_id. colors_gfx sets the palette list the word names.
palettes_gfx_b8a0:
	defw colors_bb35
	defw colors_b9ca
	defw colors_b9e7
	defw colors_b9ca
	defw colors_b9ca
	defw colors_b9f4
	defw colors_b9f4
	defw colors_ba11
	defw colors_ba11
	defw colors_ba11
	defw colors_ba11
	defw colors_ba01
	defw colors_ba01
	defw colors_ba11
	defw colors_ba11
	defw colors_ba81
	defw colors_ba51
	defw colors_bacb
	defw colors_ba51
	defw colors_ba51
	defw colors_ba51
	defw colors_badb
	defw colors_badb
	defw colors_badb
	defw colors_bab1
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bae8
	defw colors_bae8
	defw colors_bae8
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_bb25
	defw colors_b9ca
	defw colors_bb68
	defw colors_bb68
	defw colors_bb68
	defw colors_bb68
	defw colors_bb68
	defw colors_bba8
	defw colors_bbe5
; B914h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b914:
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
colors_b945:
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
; B96Ah. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b96a:
	defb 001h,000h,000h
	defb 002h,040h,003h
	defb 004h,011h,001h
	defb 005h,022h,002h
	defb 006h,033h,003h
	defb 008h,033h,003h
	defb 0ffh
; B97Dh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b97d:
	defb 001h,003h,000h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,005h
	defb 0ffh
; B98Ah. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b98a:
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
colors_b9a4:
	defb 001h,011h,001h
	defb 002h,060h,005h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,066h,006h
	defb 008h,044h,004h
	defb 0ffh
; B9B7h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b9b7:
	defb 001h,022h,002h
	defb 002h,060h,005h
	defb 004h,033h,003h
	defb 005h,044h,004h
	defb 006h,066h,006h
	defb 008h,044h,004h
	defb 0ffh
; B9CAh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b9ca:
	defb 001h,001h,001h
	defb 004h,012h,002h
	defb 005h,034h,004h
	defb 006h,046h,005h
	defb 0ffh
; B9D7h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b9d7:
	defb 001h,021h,002h
	defb 002h,060h,005h
	defb 004h,032h,003h
	defb 005h,043h,004h
	defb 006h,054h,005h
	defb 0ffh
; B9E7h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b9e7:
	defb 001h,020h,000h
	defb 004h,030h,000h
	defb 005h,050h,000h
	defb 006h,060h,000h
	defb 0ffh
; B9F4h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_b9f4:
	defb 001h,001h,001h
	defb 004h,012h,002h
	defb 005h,023h,003h
	defb 006h,045h,005h
	defb 0ffh
; BA01h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba01:
	defb 001h,022h,002h
	defb 002h,031h,003h
	defb 004h,042h,004h
	defb 005h,053h,005h
	defb 006h,064h,006h
	defb 0ffh
; BA11h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba11:
	defb 001h,032h,002h
	defb 002h,043h,003h
	defb 004h,043h,003h
	defb 005h,054h,004h
	defb 006h,065h,005h
	defb 0ffh
; BA21h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba21:
	defb 001h,022h,002h
	defb 002h,031h,003h
	defb 004h,042h,004h
	defb 005h,053h,005h
	defb 006h,064h,006h
	defb 0ffh
; BA31h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba31:
	defb 001h,022h,002h
	defb 002h,031h,003h
	defb 004h,042h,004h
	defb 005h,053h,005h
	defb 006h,064h,006h
	defb 0ffh
; BA41h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba41:
	defb 001h,002h,002h
	defb 002h,024h,004h
	defb 004h,023h,003h
	defb 005h,045h,005h
	defb 006h,056h,006h
	defb 0ffh
; BA51h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba51:
	defb 001h,031h,002h
	defb 002h,051h,004h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,075h,006h
	defb 0ffh
; BA61h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba61:
	defb 001h,031h,002h
	defb 002h,042h,003h
	defb 004h,053h,004h
	defb 005h,064h,005h
	defb 006h,075h,006h
	defb 0ffh
; BA71h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba71:
	defb 001h,021h,001h
	defb 002h,031h,002h
	defb 004h,041h,003h
	defb 005h,051h,004h
	defb 006h,062h,005h
	defb 0ffh
; BA81h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba81:
	defb 001h,032h,002h
	defb 002h,043h,003h
	defb 004h,043h,003h
	defb 005h,054h,004h
	defb 006h,065h,005h
	defb 0ffh
; BA91h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_ba91:
	defb 001h,031h,002h
	defb 002h,040h,003h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,064h,005h
	defb 0ffh
; BAA1h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_baa1:
	defb 001h,031h,002h
	defb 002h,040h,003h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,064h,005h
	defb 0ffh
; BAB1h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bab1:
	defb 001h,002h,001h
	defb 004h,024h,003h
	defb 005h,046h,005h
	defb 006h,057h,006h
	defb 0ffh
; BABEh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_babe:
	defb 001h,010h,000h
	defb 004h,032h,002h
	defb 005h,054h,004h
	defb 006h,076h,006h
	defb 0ffh
; BACBh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bacb:
	defb 001h,012h,001h
	defb 002h,013h,002h
	defb 004h,014h,003h
	defb 005h,026h,005h
	defb 006h,037h,007h
	defb 0ffh
; BADBh. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_badb:
	defb 001h,031h,002h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,064h,005h
	defb 0ffh
; BAE8h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bae8:
	defb 001h,001h,001h
	defb 002h,022h,003h
	defb 004h,012h,002h
	defb 005h,023h,003h
	defb 006h,045h,005h
	defb 0ffh
; BAF8h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_baf8:
	defb 001h,001h,001h
	defb 002h,070h,005h
	defb 004h,012h,002h
	defb 005h,023h,003h
	defb 006h,024h,004h
	defb 0ffh
; BB08h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb08:
	defb 001h,001h,001h
	defb 002h,033h,003h
	defb 004h,030h,003h
	defb 005h,022h,003h
	defb 006h,023h,004h
	defb 0ffh
; BB18h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb18:
	defb 001h,031h,002h
	defb 004h,051h,004h
	defb 005h,062h,005h
	defb 006h,064h,006h
	defb 0ffh
; BB25h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb25:
	defb 001h,022h,002h
	defb 002h,033h,003h
	defb 004h,033h,003h
	defb 005h,044h,004h
	defb 006h,055h,005h
	defb 0ffh
; BB35h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb35:
	defb 001h,041h,002h
	defb 004h,022h,002h
	defb 005h,044h,004h
	defb 006h,052h,003h
	defb 008h,033h,003h
	defb 0ffh
; BB45h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb45:
	defb 001h,020h,001h
	defb 003h,030h,001h
	defb 004h,040h,003h
	defb 005h,050h,004h
	defb 006h,060h,005h
	defb 0ffh
; BB55h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb55:
	defb 001h,001h,001h
	defb 002h,032h,003h
	defb 004h,030h,003h
	defb 005h,022h,003h
	defb 006h,023h,004h
	defb 00ch,040h,003h
	defb 0ffh
; BB68h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb68:
	defb 001h,011h,001h
	defb 002h,023h,003h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,005h
	defb 0ffh
; BB78h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb78:
	defb 001h,014h,001h
	defb 002h,024h,002h
	defb 004h,035h,003h
	defb 005h,046h,004h
	defb 006h,057h,005h
	defb 0ffh
; BB88h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb88:
	defb 001h,031h,002h
	defb 002h,040h,003h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,064h,005h
	defb 0ffh
; BB98h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bb98:
	defb 001h,022h,002h
	defb 002h,031h,003h
	defb 004h,042h,004h
	defb 005h,053h,005h
	defb 006h,064h,006h
	defb 0ffh
; BBA8h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bba8:
	defb 001h,001h,001h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,006h
	defb 0ffh
; BBB5h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bbb5:
	defb 001h,001h,002h
	defb 002h,000h,000h
	defb 004h,002h,003h
	defb 005h,003h,004h
	defb 006h,004h,006h
	defb 0ffh
; BBC5h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bbc5:
	defb 001h,011h,001h
	defb 004h,022h,002h
	defb 005h,033h,003h
	defb 006h,055h,005h
	defb 008h,044h,004h
	defb 0ffh
; BBD5h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bbd5:
	defb 001h,020h,001h
	defb 002h,033h,003h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,075h,006h
	defb 0ffh
; BBE5h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bbe5:
	defb 001h,030h,002h
	defb 004h,042h,003h
	defb 005h,053h,004h
	defb 006h,075h,006h
	defb 0ffh
; BBF2h. Palette list: records of index, R<<4|B and G; FFh ends it. set_colors sets each entry.
colors_bbf2:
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
colors_bc23:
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
colors_bc3c:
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
; BC6Dh. Palette list (index, R<<4|B, G; FFh ends it) that no traced code reaches.
unrefd_bc6d:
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
colors_bc9e:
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
colors_bccf:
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
bytes_tables_bd28:
	defw screens_bd50
	defw screens_bd5d
	defw screens_bd74
	defw screens_bd7d
	defw screens_bd92
	defw screens_bdaa
	defw screens_bdb3
	defw screens_bdd7
	defw screens_bdec
	defw screens_bdfc
	defw screens_be01
	defw screens_be1a
	defw screens_be23
	defw screens_be2c
	defw screens_be33
	defw screens_be39
	defw screens_be3e
	defw screens_be42
	defw screens_be48
	defw screens_be5c
; BD50h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bd50:
	defb 003h,003h,003h,003h,003h,003h,003h,023h,023h,021h,041h,041h,041h
; BD5Dh. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bd5d:
	defb 002h,002h,002h,002h,002h,001h,001h,001h,001h,002h,001h,067h,001h,001h,002h,001h
	defb 001h,001h,004h,004h,004h,004h,003h
; BD74h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bd74:
	defb 003h,001h,002h,003h,007h,004h,001h,001h,005h
; BD7Dh. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bd7d:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,007h,001h,001h,001h,001h,001h
	defb 001h,001h,001h,001h,001h
; BD92h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bd92:
	defb 003h,003h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,007h,001h,001h,001h
	defb 001h,001h,001h,001h,001h,001h,001h,001h
; BDAAh. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bdaa:
	defb 001h,001h,001h,001h,007h,001h,001h,001h,001h
; BDB3h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bdb3:
	defb 001h,001h,001h,001h,001h,001h,001h,007h,001h,001h,001h,001h,001h,001h,001h,001h
	defb 003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
	defb 001h,001h,001h,001h
; BDD7h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bdd7:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,024h,001h,024h,024h,024h
	defb 024h,024h,023h,024h,023h
; BDECh. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bdec:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
; BDFCh. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_bdfc:
	defb 021h,021h,021h,041h,041h
; BE01h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be01:
	defb 025h,025h,025h,023h,025h,025h,025h,025h,025h,025h,025h,005h,005h,001h,001h,001h
	defb 005h,005h,001h,001h,001h,041h,001h,001h,001h
; BE1Ah. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be1a:
	defb 045h,045h,045h,045h,045h,045h,045h,045h,045h
; BE23h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be23:
	defb 061h,061h,061h,061h,023h,023h,023h,023h,023h
; BE2Ch. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be2c:
	defb 061h,023h,023h,023h,023h,023h,023h
; BE33h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be33:
	defb 061h,061h,061h,061h,023h,023h
; BE39h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be39:
	defb 061h,001h,001h,001h,001h
; BE3Eh. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be3e:
	defb 061h,061h,061h,061h
; BE42h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be42:
	defb 001h,002h,002h,002h,002h,002h
; BE48h. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be48:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h
	defb 001h,001h,001h,001h
; BE5Ch. One byte per screen: idx0 in the high nibble and idx1 in the low nibble.
screens_be5c:
	defb 001h,001h,001h,001h,001h,023h,045h
; BE63h. One byte per gfx_id: idx0 in the high nibble and idx1 in the low nibble (split_nibbles).
bytes_be63:
	defb 007h,005h,025h,005h,005h,061h,061h,001h,001h,001h,001h,001h,001h,001h,001h,005h
	defb 003h,002h,003h,003h,003h,005h,005h,005h,045h,021h,021h,021h,021h,021h,021h,021h
	defb 021h,021h,021h,021h,021h,021h,005h,005h,005h,067h,067h,067h,067h,067h,067h,067h
	defb 067h,067h,045h,023h,023h,023h,023h,023h,001h,007h
; BE9Dh. List of 2-byte positions, FFh ends it. rec_cd copies them into actor records.
pos_list_be9d:
	defb 010h,040h,018h,018h,018h,058h,018h,078h,028h,038h,038h,088h,050h,088h,060h,038h
	defb 060h,050h,078h,058h,080h,0a0h,088h,070h,090h,018h,090h,058h,090h,088h,0ffh
; BEBCh. List of 2-byte positions, FFh ends it. rec_cd copies them into actor records.
pos_list_bebc:
	defb 030h,010h,038h,0a0h,070h,030h,070h,080h,0ffh
; BEC5h. List of 2-byte positions, FFh ends it. rec_cd copies them into actor records.
pos_list_bec5:
	defb 030h,010h,028h,028h,038h,028h,050h,048h,068h,048h,090h,048h,048h,080h,028h,0a0h
	defb 048h,0a0h,068h,0a0h,0ffh
; BEDAh. List of 2-byte positions, FFh ends it. rec_cd copies them into actor records.
pos_list_beda:
	defb 058h,028h,058h,048h,058h,068h,058h,088h,068h,028h,068h,088h,0ffh
; BEE7h. List of 2-byte positions, FFh ends it. rec_cd copies them into actor records.
pos_list_bee7:
	defb 040h,030h,040h,040h,040h,050h,040h,060h,040h,070h,040h,080h,094h,030h,094h,040h
	defb 094h,050h,094h,060h,094h,070h,094h,080h,050h,02ch,060h,02ch,070h,02ch,080h,02ch
	defb 050h,08ch,060h,08ch,070h,08ch,080h,08ch,0ffh
; BF10h. 100 bytes that no traced table reaches: two lists of 3-byte records and a block of zeros.
unrefd_bf10:
	defb 000h,00ah,002h,000h,00ch,002h,003h,000h,00bh,003h,002h,00bh,003h,00eh,00bh,004h
	defb 002h,00bh,004h,003h,00bh,004h,00dh,00bh,004h,00eh,00bh,007h,00eh,00bh,0ffh,000h
	defb 00ah,002h,000h,00ch,002h,003h,005h,00bh,003h,007h,00bh,003h,012h,00bh,004h,007h
	defb 00bh,004h,008h,00bh,004h,012h,00bh,004h,013h,00bh,007h,00fh,00bh,009h,003h,002h
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,021h,01fh,0ffh,0ffh,0ffh,0ffh,010h,00fh,01fh,000h
	defb 000h,000h,000h,000h
; BF74h. Tile lists for list_lmmm (X, Y, then tile ids; FEh starts a new row with a new X and Y, FFh ends the list) that bank 0C draws from BF74h, BF95h, BFA0h and BFC2h. The lists share their tails, and the runs of zeros are tile id 0, which list_lmmm0 draws as blanks.
list_bf74:
	defb 001h,012h,021h,011h,011h,010h,000h,000h,000h,000h,000h,000h,002h,01fh,000h,01fh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h
list_bf95:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
list_bfa0:
	defb 000h,000h,000h,000h,000h,000h,021h,0ddh,0eeh,0ffh,0ffh,0ffh,010h,0f2h,0f0h,000h
	defb 000h,000h,000h,000h,000h,011h,012h,0f1h,011h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,021h
list_bfc2:
	defb 0f0h,02fh,0ffh,0ffh,0feh,0eeh,0efh,010h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,002h,022h,022h,021h,01fh,0ffh,0f1h,000h,0f1h,0f0h,000h,000h,000h
	defb 000h,000h,000h,001h,014h,0f1h,010h,000h,000h,000h,000h,000h,000h,000h
