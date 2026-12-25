; Banks 1Bh and 1Ch at 8000h and A000h. page_pair_1b maps them over banks 19h and 1Ah for the pagers whose gfx18_map byte is 1: pager_index 01h (Zanzibar 1F), 04h (Zanzibar 4F), and 12h (Prison B3).
; The addresses in the tables of bank 18h (tile_set_lists, screen_lists) mean these banks for those pagers.

; 8000h. Screen record list for pager_index 01h (Zanzibar 1F). 23 records of 37 bytes: a first byte that indexes tile_sets_pager_01, then 36 tile ids in rows of 6.
screens_pager_01:
	defb 000h                      ; screen 00h
	defb 023h,027h,02ch,02bh,026h,02bh
	defb 022h,030h,031h,032h,033h,030h
	defb 023h,034h,035h,036h,037h,034h
	defb 022h,038h,039h,03ah,03bh,038h
	defb 008h,009h,00ah,00bh,026h,027h
	defb 00ch,00dh,00eh,00fh,018h,019h
	defb 000h                      ; screen 01h
	defb 026h,02dh,026h,02bh,026h,027h
	defb 031h,032h,033h,032h,033h,02bh
	defb 035h,036h,037h,036h,037h,02bh
	defb 039h,03ah,03bh,041h,03bh,02dh
	defb 026h,027h,026h,027h,026h,02bh
	defb 01ah,01bh,03dh,03eh,03fh,040h
	defb 000h                      ; screen 02h
	defb 02ah,02bh,026h,027h,026h,000h
	defb 026h,030h,031h,032h,033h,004h
	defb 02ah,034h,035h,036h,037h,02bh
	defb 026h,038h,039h,03ah,03bh,02bh
	defb 010h,011h,012h,013h,02ah,02bh
	defb 014h,015h,016h,017h,028h,028h
	defb 000h                      ; screen 03h
	defb 001h,002h,003h,02eh,02fh,03ch
	defb 005h,006h,007h,01ch,01dh,01eh
	defb 026h,02dh,026h,01fh,020h,021h
	defb 026h,027h,02ah,027h,024h,025h
	defb 02ah,027h,026h,02bh,024h,025h
	defb 028h,028h,028h,028h,028h,029h
	defb 000h                      ; screen 04h
	defb 047h,067h,0a8h,027h,0a0h,059h
	defb 047h,060h,065h,066h,056h,059h
	defb 047h,067h,0b7h,0a1h,058h,059h
	defb 047h,067h,04ah,055h,05ah,05bh
	defb 047h,067h,050h,051h,05ch,05dh
	defb 047h,063h,09dh,09eh,09fh,0a2h
	defb 001h                      ; screen 05h
	defb 007h,016h,02bh,019h,004h,075h
	defb 007h,034h,027h,019h,008h,009h
	defb 007h,014h,015h,01bh,01ch,01dh
	defb 00bh,012h,013h,021h,024h,072h
	defb 00fh,027h,048h,022h,023h,028h
	defb 00fh,047h,04ch,041h,040h,029h
	defb 001h                      ; screen 06h
	defb 075h,075h,075h,075h,075h,075h
	defb 009h,009h,009h,009h,009h,009h
	defb 01ch,01dh,01eh,01dh,01ch,01fh
	defb 072h,025h,025h,025h,026h,080h
	defb 040h,043h,042h,043h,02ah,020h
	defb 044h,045h,046h,045h,06bh,041h
	defb 001h                      ; screen 07h
	defb 075h,006h,04eh,053h,02ch,054h
	defb 075h,005h,002h,051h,023h,054h
	defb 009h,009h,00ah,055h,078h,02eh
	defb 01dh,01dh,01ch,059h,049h,04ah
	defb 072h,072h,072h,05dh,049h,077h
	defb 040h,041h,040h,041h,04dh,076h
	defb 001h                      ; screen 08h
	defb 00fh,045h,044h,07ah,004h,075h
	defb 00fh,045h,044h,07ah,004h,075h
	defb 00fh,045h,044h,07ah,004h,075h
	defb 00fh,045h,044h,07ah,004h,075h
	defb 00fh,045h,044h,07ah,004h,075h
	defb 07ch,07eh,07fh,07dh,004h,075h
	defb 000h                      ; screen 09h
	defb 06ch,04dh,054h,027h,0a0h,059h
	defb 060h,065h,066h,066h,056h,059h
	defb 04ch,04dh,0b6h,0a1h,058h,059h
	defb 04eh,04fh,046h,055h,062h,059h
	defb 043h,061h,050h,051h,064h,059h
	defb 047h,067h,052h,053h,057h,059h
	defb 001h                      ; screen 0Ah
	defb 007h,034h,031h,032h,004h,075h
	defb 007h,016h,035h,036h,004h,075h
	defb 007h,016h,02bh,018h,004h,075h
	defb 007h,016h,027h,019h,004h,075h
	defb 007h,034h,02fh,01ah,004h,075h
	defb 007h,016h,027h,018h,004h,075h
	defb 003h                      ; screen 0Bh
	defb 000h,001h,001h,001h,001h,003h
	defb 004h,02ch,02ch,02ch,02ch,007h
	defb 025h,010h,011h,011h,012h,00eh
	defb 020h,014h,015h,015h,016h,00fh
	defb 021h,01ch,01dh,01ah,01bh,024h
	defb 008h,009h,00ah,009h,00ah,02ah
	defb 001h                      ; screen 0Ch
	defb 075h,006h,04eh,053h,02ch,054h
	defb 009h,00ah,04eh,052h,058h,054h
	defb 01dh,01dh,04fh,056h,058h,054h
	defb 062h,062h,061h,05ah,023h,054h
	defb 001h,002h,017h,058h,078h,02eh
	defb 075h,006h,04eh,060h,02dh,050h
	defb 001h                      ; screen 0Dh
	defb 075h,075h,075h,075h,075h,075h
	defb 009h,009h,009h,009h,081h,075h
	defb 038h,03eh,03fh,039h,004h,075h
	defb 084h,085h,086h,087h,004h,075h
	defb 00fh,045h,044h,076h,004h,075h
	defb 00fh,045h,044h,076h,004h,075h
	defb 000h                      ; screen 0Eh
	defb 047h,044h,097h,042h,097h,03ch
	defb 047h,068h,0a3h,0a3h,05eh,05fh
	defb 047h,067h,0b7h,0a1h,058h,059h
	defb 04bh,067h,04ah,055h,05ah,05bh
	defb 044h,045h,050h,051h,05ch,05dh
	defb 048h,049h,052h,053h,057h,059h
	defb 001h                      ; screen 0Fh
	defb 038h,037h,037h,01eh,074h,037h
	defb 03ch,03ah,06ch,06fh,083h,03ah
	defb 00fh,045h,06bh,070h,082h,045h
	defb 003h,00ch,00dh,05eh,05eh,02dh
	defb 00bh,066h,00eh,000h,002h,065h
	defb 003h,030h,011h,004h,005h,001h
	defb 001h                      ; screen 10h
	defb 037h,074h,03eh,03fh,037h,074h
	defb 06ch,071h,072h,072h,073h,06dh
	defb 06bh,012h,042h,043h,040h,029h
	defb 06ah,045h,044h,068h,010h,069h
	defb 05eh,064h,064h,064h,063h,05eh
	defb 001h,001h,001h,001h,001h,001h
	defb 001h                      ; screen 11h
	defb 037h,037h,037h,037h,037h,039h
	defb 03bh,03ah,03bh,03ah,03bh,03dh
	defb 067h,00ch,00dh,05eh,02dh,050h
	defb 06bh,066h,079h,02bh,057h,054h
	defb 05eh,05eh,033h,027h,05bh,054h
	defb 001h,002h,017h,02fh,05fh,054h
	defb 000h                      ; screen 12h
	defb 044h,097h,070h,027h,075h,076h
	defb 068h,069h,074h,027h,083h,0a9h
	defb 06ch,06dh,06eh,027h,026h,030h
	defb 06ch,06ah,010h,0a4h,0a7h,034h
	defb 067h,06ah,024h,0a5h,0a8h,038h
	defb 06bh,017h,06fh,0a6h,01ah,01bh
	defb 000h                      ; screen 13h
	defb 079h,078h,079h,078h,079h,077h
	defb 084h,0a9h,084h,0a9h,084h,085h
	defb 031h,032h,033h,032h,033h,07bh
	defb 035h,036h,037h,036h,037h,07bh
	defb 039h,03ah,03bh,041h,03bh,07bh
	defb 03fh,040h,03fh,0aah,03fh,07dh
	defb 000h                      ; screen 14h
	defb 073h,078h,079h,078h,079h,078h
	defb 0b5h,0a9h,084h,0a9h,084h,0a9h
	defb 07ah,030h,031h,032h,033h,032h
	defb 07ah,034h,035h,036h,037h,036h
	defb 07ah,038h,039h,03ah,03bh,041h
	defb 07eh,0abh,071h,072h,0ach,07fh
	defb 000h                      ; screen 15h
	defb 079h,078h,077h,0aeh,0afh,0afh
	defb 084h,0a9h,0b2h,086h,076h,077h
	defb 033h,02bh,083h,0a9h,084h,085h
	defb 037h,02bh,026h,098h,09ah,07bh
	defb 03bh,027h,0b1h,0b0h,0b1h,081h
	defb 018h,019h,028h,028h,028h,028h
	defb 000h                      ; screen 16h
	defb 096h,097h,097h,0b4h,090h,091h
	defb 0adh,098h,099h,0a9h,092h,093h
	defb 082h,09ch,09bh,089h,094h,095h
	defb 082h,098h,09ah,08dh,08eh,095h
	defb 082h,09ch,09bh,08ah,08fh,095h
	defb 01ah,01bh,03fh,040h,014h,0b3h
; 8353h. Screen record list for pager_index 04h (Zanzibar 4F). 24 records of 37 bytes: a first byte that indexes tile_sets_pager_04, then 36 tile ids in rows of 6.
screens_pager_04:
	defb 000h                      ; screen 00h
	defb 020h,0c7h,021h,008h,009h,009h
	defb 099h,09ah,09bh,0a1h,0a1h,0a4h
	defb 09ch,09dh,09fh,0a2h,0a2h,0a5h
	defb 09ch,09eh,0a0h,0a3h,0a3h,0a6h
	defb 09ch,0a8h,0a9h,0a9h,0a9h,0aah
	defb 0a7h,0ach,0adh,0adh,0adh,0aeh
	defb 000h                      ; screen 01h. Three columns of guard metatiles. The real soldier is the D300h actor.
	defb 020h,02ch,0d4h,0a0h,0d3h,0d6h
	defb 099h,09ah,0b0h,0b2h,0b4h,0b5h
	defb 0cch,09dh,0b1h,0b3h,0b6h,0b7h
	defb 0abh,0afh,0f0h,0b3h,0b6h,0b7h
	defb 0c2h,0a0h,0b8h,0b9h,0bah,0bbh
	defb 0bch,0bdh,0bdh,0bdh,0beh,0bfh
	defb 000h                      ; screen 02h
	defb 088h,0dch,092h,093h,019h,092h
	defb 088h,0dch,092h,093h,019h,092h
	defb 088h,0dch,092h,093h,019h,092h
	defb 089h,0ddh,094h,095h,019h,094h
	defb 018h,019h,019h,019h,019h,019h
	defb 001h,001h,002h,0deh,08ah,0eah
	defb 000h                      ; screen 03h
	defb 093h,019h,092h,093h,01ah,004h
	defb 093h,019h,092h,093h,01ah,008h
	defb 093h,019h,092h,093h,05dh,0cdh
	defb 095h,019h,094h,095h,069h,015h
	defb 019h,019h,019h,019h,019h,08bh
	defb 01dh,08ah,0eah,01dh,01dh,04fh
	defb 000h                      ; screen 04h
	defb 005h,005h,005h,005h,005h,005h
	defb 009h,009h,009h,009h,009h,009h
	defb 028h,08ch,028h,08dh,028h,021h
	defb 015h,015h,015h,015h,015h,016h
	defb 08bh,08bh,043h,08bh,08bh,098h
	defb 04bh,04bh,096h,04fh,04bh,097h
	defb 000h                      ; screen 05h
	defb 0d5h,0d6h,008h,009h,00ah,065h
	defb 0c0h,0c1h,0d8h,0d9h,0cdh,0c6h
	defb 0c2h,0c3h,0c4h,0c4h,0c4h,0c5h
	defb 0c8h,0c9h,0c9h,0c9h,0cah,0cbh
	defb 0c0h,0c4h,0c4h,0c4h,0c4h,0d7h
	defb 0bch,0eeh,0bdh,0bdh,0bdh,0ceh
	defb 000h                      ; screen 06h. Open floor. mannequins_draw blits the sixteen figures.
	defb 024h,028h,029h,028h,029h,021h
	defb 0c0h,0c4h,0c4h,0c4h,0c4h,0d7h
	defb 0c2h,0a0h,0a0h,0a0h,0a0h,0dah
	defb 0c2h,0a0h,0a0h,0a0h,0a0h,0dah
	defb 0c2h,0a0h,0a0h,0a0h,0a0h,0dah
	defb 0bch,0cfh,0d1h,0a0h,0d2h,0d0h
	defb 000h                      ; screen 07h
	defb 020h,02ah,028h,02ah,028h,02ah
	defb 014h,015h,015h,015h,015h,015h
	defb 018h,019h,090h,091h,019h,090h
	defb 018h,019h,092h,093h,019h,092h
	defb 087h,0dbh,092h,093h,019h,092h
	defb 088h,0dch,092h,093h,019h,092h
	defb 000h                      ; screen 08h
	defb 028h,029h,028h,029h,0d6h,004h
	defb 015h,015h,015h,015h,016h,004h
	defb 091h,019h,090h,091h,01ah,004h
	defb 093h,019h,092h,093h,01ah,004h
	defb 093h,019h,092h,093h,01ah,004h
	defb 093h,019h,092h,093h,01ah,004h
	defb 000h                      ; screen 09h
	defb 070h,071h,072h,073h,07ch,07dh
	defb 074h,075h,076h,077h,07eh,07fh
	defb 078h,079h,07ah,07bh,07ah,086h
	defb 078h,079h,07ah,07bh,07ah,085h
	defb 080h,081h,082h,083h,084h,086h
	defb 000h,001h,001h,001h,001h,002h
	defb 000h                      ; screen 0Ah
	defb 018h,05dh,06eh,006h,018h,01ah
	defb 018h,069h,06fh,006h,0ebh,0ech
	defb 018h,0dfh,003h,006h,0ebh,0ech
	defb 018h,01ah,004h,006h,0e8h,016h
	defb 018h,01ah,004h,006h,018h,01ah
	defb 01ch,01eh,004h,006h,01ch,01eh
	defb 000h                      ; screen 0Bh
	defb 00eh,009h,00ah,064h,0e0h,009h
	defb 006h,024h,02ch,05fh,007h,065h
	defb 006h,014h,015h,06ah,007h,0e1h
	defb 006h,018h,019h,01ah,00bh,064h
	defb 006h,018h,019h,05dh,0cdh,05fh
	defb 00ch,001h,002h,0e2h,04bh,066h
	defb 001h                      ; screen 0Ch
	defb 000h,001h,001h,001h,001h,003h
	defb 004h,005h,006h,005h,006h,007h
	defb 025h,010h,011h,011h,012h,022h
	defb 020h,014h,015h,015h,016h,023h
	defb 021h,01ch,01dh,01ah,01bh,00ch
	defb 008h,009h,00ah,009h,00ah,00bh
	defb 000h                      ; screen 0Dh
	defb 006h,030h,040h,041h,042h,004h
	defb 006h,030h,044h,045h,046h,008h
	defb 006h,030h,039h,039h,04ah,0d6h
	defb 006h,030h,040h,041h,035h,036h
	defb 006h,030h,044h,045h,053h,031h
	defb 006h,032h,034h,034h,034h,033h
	defb 000h                      ; screen 0Eh
	defb 006h,018h,051h,019h,051h,01ah
	defb 00ah,018h,055h,019h,055h,01ah
	defb 03bh,05ch,019h,019h,019h,01ah
	defb 014h,057h,051h,019h,051h,01ah
	defb 018h,019h,055h,019h,055h,01ah
	defb 01ch,01dh,01dh,01dh,0e4h,0e5h
	defb 000h                      ; screen 0Fh
	defb 018h,01ah,004h,006h,018h,01ah
	defb 0ebh,0ech,004h,006h,018h,05dh
	defb 0e8h,016h,004h,006h,018h,069h
	defb 018h,01ah,004h,006h,018h,0dfh
	defb 018h,01ah,004h,006h,0ebh,0ech
	defb 018h,01ah,004h,006h,0e8h,016h
	defb 000h                      ; screen 10h
	defb 009h,009h,00ah,064h,008h,009h
	defb 029h,028h,02ch,05eh,02fh,028h
	defb 015h,015h,015h,067h,015h,015h
	defb 001h,001h,002h,063h,000h,001h
	defb 005h,005h,006h,064h,004h,005h
	defb 005h,005h,006h,064h,004h,005h
	defb 000h                      ; screen 11h
	defb 009h,009h,00ah,024h,0c7h,025h
	defb 029h,028h,02ch,0e6h,015h,016h
	defb 015h,015h,015h,057h,019h,01ah
	defb 011h,011h,011h,011h,012h,0e7h
	defb 024h,0c7h,029h,028h,02ch,05fh
	defb 06bh,04bh,04bh,04bh,04bh,066h
	defb 000h                      ; screen 12h
	defb 006h,030h,039h,039h,031h,004h
	defb 006h,030h,040h,041h,042h,004h
	defb 006h,030h,044h,045h,046h,004h
	defb 006h,030h,039h,039h,031h,004h
	defb 006h,030h,048h,049h,031h,004h
	defb 006h,030h,04ch,04dh,04eh,004h
	defb 000h                      ; screen 13h
	defb 005h,005h,005h,005h,005h,005h
	defb 00eh,009h,009h,009h,009h,009h
	defb 006h,020h,02ah,054h,02ah,021h
	defb 006h,014h,015h,015h,015h,016h
	defb 006h,018h,052h,019h,052h,01ah
	defb 006h,018h,056h,019h,056h,01ah
	defb 000h                      ; screen 14h
	defb 020h,02ah,028h,02ah,028h,02ah
	defb 014h,015h,015h,015h,015h,015h
	defb 018h,059h,05ah,05bh,05bh,05bh
	defb 018h,01ah,004h,00eh,009h,009h
	defb 018h,01ah,004h,006h,06ch,06dh
	defb 018h,01ah,004h,006h,014h,016h
	defb 000h                      ; screen 15h
	defb 029h,028h,029h,025h,004h,005h
	defb 015h,08bh,08fh,016h,004h,005h
	defb 05bh,058h,0e9h,060h,008h,00fh
	defb 005h,005h,006h,061h,0d6h,004h
	defb 005h,005h,006h,0e8h,016h,004h
	defb 005h,005h,006h,062h,000h,00dh
	defb 000h                      ; screen 16h
	defb 024h,029h,029h,029h,029h,029h
	defb 014h,03ch,03ch,03ch,03ch,015h
	defb 018h,03fh,03fh,03fh,03fh,043h
	defb 018h,03dh,03ch,03ch,03ch,050h
	defb 018h,03fh,03fh,03fh,03fh,043h
	defb 01ch,04fh,04bh,04bh,0e3h,047h
	defb 000h                      ; screen 17h
	defb 029h,029h,029h,017h,009h,00fh
	defb 015h,015h,015h,01bh,01fh,004h
	defb 019h,038h,038h,037h,036h,004h
	defb 019h,039h,040h,041h,042h,004h
	defb 019h,039h,044h,045h,046h,004h
	defb 002h,03ah,039h,039h,031h,004h
; 86CBh. Screen record list for pager_index 12h (Prison B3). 22 records of 37 bytes: a first byte that indexes tile_sets_pager_12, then 36 tile ids in rows of 6.
screens_pager_12:
	defb 000h                      ; screen 00h
	defb 077h,003h,003h,003h,003h,083h
	defb 002h,008h,00eh,00fh,009h,001h
	defb 002h,01ah,035h,030h,011h,001h
	defb 002h,01bh,01dh,012h,015h,001h
	defb 002h,014h,012h,012h,015h,001h
	defb 006h,007h,007h,007h,007h,078h
	defb 000h                      ; screen 01h
	defb 002h,016h,017h,004h,003h,003h
	defb 002h,010h,01eh,00bh,073h,009h
	defb 002h,014h,01fh,030h,030h,011h
	defb 002h,014h,012h,012h,012h,015h
	defb 006h,007h,007h,007h,007h,007h
	defb 000h,000h,000h,000h,000h,000h
	defb 000h                      ; screen 02h
	defb 077h,003h,003h,003h,003h,083h
	defb 002h,008h,00ah,00bh,009h,001h
	defb 002h,010h,030h,030h,011h,001h
	defb 002h,014h,012h,012h,015h,001h
	defb 002h,014h,012h,012h,015h,001h
	defb 006h,007h,007h,007h,007h,078h
	defb 000h                      ; screen 03h
	defb 002h,008h,00ch,00dh,009h,001h
	defb 002h,010h,030h,030h,011h,001h
	defb 002h,014h,012h,012h,015h,001h
	defb 002h,014h,012h,012h,015h,001h
	defb 002h,014h,012h,012h,015h,001h
	defb 006h,007h,095h,096h,007h,078h
	defb 000h                      ; screen 04h
	defb 077h,003h,003h,003h,003h,083h
	defb 002h,008h,036h,036h,009h,001h
	defb 002h,010h,030h,030h,011h,001h
	defb 002h,014h,012h,012h,015h,001h
	defb 002h,014h,012h,012h,015h,001h
	defb 006h,007h,007h,007h,007h,078h
	defb 000h                      ; screen 05h
	defb 024h,012h,038h,001h,000h,000h
	defb 024h,012h,038h,004h,003h,003h
	defb 024h,031h,039h,03ah,047h,03bh
	defb 024h,031h,02ch,022h,03ch,021h
	defb 024h,032h,048h,012h,012h,012h
	defb 028h,042h,043h,029h,02ah,029h
	defb 000h                      ; screen 06h
	defb 000h,000h,000h,000h,000h,000h
	defb 003h,003h,003h,003h,003h,003h
	defb 03ah,047h,03bh,03ah,047h,03bh
	defb 022h,030h,021h,022h,030h,021h
	defb 012h,012h,032h,032h,04ah,012h
	defb 02ah,040h,041h,042h,043h,029h
	defb 000h                      ; screen 07h
	defb 000h,000h,002h,04ch,012h,027h
	defb 003h,003h,005h,04ch,03dh,027h
	defb 03ah,047h,03bh,04bh,045h,027h
	defb 022h,030h,021h,02dh,046h,027h
	defb 012h,012h,012h,03eh,012h,027h
	defb 02ah,029h,02ah,029h,02ah,02bh
	defb 000h                      ; screen 08h
	defb 008h,00ah,00ah,00ah,00ah,009h
	defb 010h,030h,030h,030h,030h,011h
	defb 014h,012h,012h,012h,012h,015h
	defb 014h,012h,012h,012h,012h,015h
	defb 014h,012h,012h,012h,012h,015h
	defb 018h,013h,04dh,04eh,013h,019h
	defb 000h                      ; screen 09h
	defb 008h,03bh,03ah,03bh,03ah,03bh
	defb 020h,021h,022h,021h,02fh,02eh
	defb 024h,012h,012h,012h,033h,052h
	defb 024h,045h,012h,03dh,012h,012h
	defb 024h,046h,025h,026h,025h,026h
	defb 024h,012h,050h,04fh,03fh,02ah
	defb 000h                      ; screen 0Ah
	defb 03ah,03ah,047h,03bh,03bh,03bh
	defb 02fh,021h,022h,021h,022h,021h
	defb 052h,034h,012h,031h,01ch,012h
	defb 012h,012h,032h,032h,032h,01ch
	defb 025h,026h,021h,022h,021h,053h
	defb 029h,044h,029h,02ah,03fh,02ah
	defb 000h                      ; screen 0Bh
	defb 03ah,03bh,03ah,03bh,03ah,009h
	defb 022h,021h,022h,02eh,022h,023h
	defb 012h,031h,04ah,031h,048h,027h
	defb 012h,032h,048h,032h,048h,027h
	defb 025h,022h,054h,022h,055h,027h
	defb 029h,044h,056h,051h,012h,027h
	defb 000h                      ; screen 0Ch
	defb 003h,003h,005h,065h,004h,003h
	defb 071h,073h,073h,064h,073h,072h
	defb 05ch,05dh,05fh,070h,05fh,066h
	defb 05ah,058h,057h,058h,057h,067h
	defb 007h,075h,06ah,074h,007h,007h
	defb 000h,098h,06ch,097h,000h,000h
	defb 000h                      ; screen 0Dh
	defb 000h,000h,002h,065h,001h,000h
	defb 000h,000h,002h,068h,001h,000h
	defb 000h,000h,002h,065h,001h,000h
	defb 000h,000h,002h,068h,001h,000h
	defb 000h,000h,002h,065h,001h,000h
	defb 000h,000h,002h,068h,001h,000h
	defb 000h                      ; screen 0Eh
	defb 071h,073h,06dh,073h,073h,072h
	defb 05ch,05dh,076h,05dh,05fh,066h
	defb 05eh,059h,05bh,059h,05bh,06bh
	defb 05ah,058h,057h,058h,057h,067h
	defb 05eh,059h,05bh,059h,05bh,06bh
	defb 007h,007h,075h,06ah,074h,007h
	defb 000h                      ; screen 0Fh
	defb 000h,077h,005h,065h,001h,000h
	defb 000h,002h,071h,069h,001h,000h
	defb 000h,002h,05ch,079h,001h,000h
	defb 000h,002h,06eh,074h,078h,000h
	defb 000h,002h,065h,001h,000h,000h
	defb 003h,005h,068h,004h,003h,003h
	defb 000h                      ; screen 10h
	defb 000h,002h,06fh,073h,072h,001h
	defb 000h,002h,07ch,05dh,07ah,001h
	defb 000h,002h,05eh,059h,07bh,001h
	defb 000h,006h,075h,06ah,074h,078h
	defb 000h,000h,002h,065h,001h,000h
	defb 000h,000h,002h,068h,001h,000h
	defb 000h                      ; screen 11h
	defb 000h,002h,07fh,07dh,065h,001h
	defb 000h,002h,081h,07dh,068h,001h
	defb 000h,002h,065h,07eh,065h,001h
	defb 000h,002h,082h,073h,069h,001h
	defb 000h,002h,085h,05dh,080h,001h
	defb 000h,002h,06eh,074h,007h,078h
	defb 000h                      ; screen 12h
	defb 000h,000h,002h,065h,001h,000h
	defb 000h,000h,002h,068h,001h,000h
	defb 000h,000h,002h,065h,004h,083h
	defb 000h,000h,002h,082h,072h,001h
	defb 000h,000h,002h,084h,07ah,001h
	defb 000h,000h,006h,075h,086h,001h
	defb 000h                      ; screen 13h
	defb 000h,000h,000h,000h,000h,000h
	defb 077h,003h,003h,003h,003h,083h
	defb 002h,071h,089h,08ah,072h,001h
	defb 002h,087h,05fh,05dh,07ah,001h
	defb 002h,088h,05bh,059h,07bh,001h
	defb 006h,007h,075h,06ah,074h,078h
	defb 000h                      ; screen 14h
	defb 008h,047h,08bh,008h,047h,009h
	defb 010h,030h,08fh,010h,030h,011h
	defb 093h,013h,092h,093h,013h,092h
	defb 008h,073h,009h,008h,073h,009h
	defb 010h,030h,011h,010h,030h,011h
	defb 018h,08eh,019h,018h,08eh,019h
	defb 000h                      ; screen 15h
	defb 008h,047h,009h,08ch,047h,009h
	defb 010h,090h,011h,08dh,035h,011h
	defb 093h,094h,092h,093h,013h,092h
	defb 008h,036h,009h,008h,036h,009h
	defb 010h,030h,011h,010h,090h,011h
	defb 018h,08eh,019h,018h,091h,019h
; 89F9h. Tile set base. 241 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to F0h.
tileset_zanzibar_4f_0:
	defb 075h,076h,076h,076h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 00h
	defb 076h,076h,076h,076h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 01h
	defb 076h,076h,076h,077h,080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h; tile 02h
	defb 075h,076h,072h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 03h
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 04h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 05h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h; tile 06h
	defb 078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h; tile 07h
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,07ah,070h,070h,070h; tile 08h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,070h; tile 09h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,070h,070h,070h,07bh; tile 0Ah
	defb 078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h,07ah,070h,070h,07bh; tile 0Bh
	defb 080h,080h,080h,071h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 0Ch
	defb 072h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 0Dh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,073h; tile 0Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,074h,080h,080h,080h; tile 0Fh
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,07ah,070h,074h,080h; tile 10h
	defb 076h,076h,076h,076h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,070h; tile 11h
	defb 076h,076h,076h,077h,080h,080h,080h,079h,080h,080h,080h,079h,070h,070h,070h,07bh; tile 12h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 13h
	defb 041h,006h,006h,006h,041h,006h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h; tile 14h
	defb 006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 15h
	defb 006h,006h,006h,034h,005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h; tile 16h
	defb 030h,03bh,078h,080h,033h,03ch,078h,080h,033h,03dh,078h,080h,04bh,03eh,07ah,070h; tile 17h
	defb 041h,006h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h; tile 18h
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 19h
	defb 005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h; tile 1Ah
	defb 006h,035h,051h,026h,005h,036h,040h,028h,005h,037h,040h,080h,005h,052h,04ch,080h; tile 1Bh
	defb 041h,006h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h,075h,076h,076h,076h; tile 1Ch
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,076h; tile 1Dh
	defb 005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h,076h,076h,076h,077h; tile 1Eh
	defb 027h,030h,031h,03bh,029h,032h,033h,03ch,080h,032h,033h,03dh,080h,050h,04bh,03eh; tile 1Fh
	defb 055h,031h,031h,051h,048h,033h,033h,040h,049h,033h,033h,040h,04ah,04bh,04bh,04ch; tile 20h
	defb 030h,031h,031h,03bh,032h,033h,033h,03ch,032h,033h,033h,03dh,050h,04bh,04bh,03eh; tile 21h
	defb 055h,031h,031h,051h,048h,07ch,07ch,040h,049h,07ch,07ch,040h,04ah,04bh,04bh,04ch; tile 22h
	defb 030h,031h,031h,03bh,032h,07ch,07ch,03ch,032h,07ch,07ch,03dh,050h,04bh,04bh,03eh; tile 23h
	defb 055h,031h,031h,051h,048h,07ch,07ch,040h,049h,033h,033h,040h,04ah,04bh,04bh,04ch; tile 24h
	defb 030h,031h,031h,03bh,032h,07ch,07ch,03ch,032h,033h,033h,03dh,050h,04bh,04bh,03eh; tile 25h
	defb 055h,051h,030h,030h,048h,040h,032h,032h,049h,040h,032h,032h,04ah,04ch,050h,050h; tile 26h
	defb 051h,051h,030h,03bh,040h,040h,032h,03ch,040h,040h,032h,03dh,04ch,04ch,050h,03eh; tile 27h
	defb 030h,031h,031h,051h,032h,033h,033h,040h,032h,033h,033h,040h,050h,04bh,04bh,04ch; tile 28h
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,032h,033h,033h,040h,050h,04bh,04bh,04ch; tile 29h
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,032h,07ch,07ch,040h,050h,04bh,04bh,04ch; tile 2Ah
	defb 031h,031h,031h,031h,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch,04bh,04bh,04bh,04bh; tile 2Bh
	defb 030h,031h,031h,031h,032h,07ch,07ch,033h,032h,033h,033h,033h,050h,04bh,04bh,04bh; tile 2Ch
	defb 031h,051h,030h,030h,033h,040h,032h,032h,033h,040h,032h,032h,04bh,04ch,050h,050h; tile 2Dh
	defb 051h,051h,030h,031h,040h,040h,032h,033h,040h,040h,032h,033h,04ch,04ch,050h,04bh; tile 2Eh
	defb 031h,031h,031h,051h,033h,07ch,07ch,040h,033h,033h,033h,040h,04bh,04bh,04bh,04ch; tile 2Fh
	defb 041h,00bh,009h,00ah,041h,00ch,00ah,009h,041h,00fh,009h,009h,041h,00ch,009h,009h; tile 30h
	defb 008h,009h,009h,034h,009h,009h,008h,034h,009h,009h,009h,034h,009h,008h,009h,034h; tile 31h
	defb 041h,00ch,009h,009h,041h,00bh,008h,009h,041h,00ch,009h,009h,075h,076h,076h,076h; tile 32h
	defb 008h,009h,00ah,034h,009h,009h,009h,034h,009h,00ah,008h,034h,076h,076h,076h,077h; tile 33h
	defb 009h,009h,009h,00ah,00ah,008h,009h,009h,009h,00ah,009h,009h,076h,076h,076h,076h; tile 34h
	defb 009h,009h,008h,00dh,008h,009h,009h,009h,00eh,009h,00ah,008h,00ch,00ah,009h,009h; tile 35h
	defb 00ch,00ch,00ch,034h,008h,009h,00ah,034h,009h,00ah,009h,034h,009h,009h,009h,034h; tile 36h
	defb 007h,00dh,00ch,00ch,008h,009h,008h,009h,009h,008h,009h,009h,009h,009h,009h,008h; tile 37h
	defb 007h,007h,007h,007h,008h,009h,00ah,008h,009h,009h,009h,009h,009h,00ah,009h,00ah; tile 38h
	defb 009h,009h,009h,009h,008h,009h,00ah,008h,009h,009h,009h,009h,009h,00ah,009h,00ah; tile 39h
	defb 021h,009h,009h,009h,041h,00eh,009h,009h,041h,00fh,009h,008h,041h,00ch,008h,009h; tile 3Ah
	defb 055h,031h,031h,031h,048h,033h,053h,033h,049h,033h,033h,033h,04ah,04bh,04bh,04bh; tile 3Bh
	defb 006h,006h,006h,006h,005h,005h,005h,005h,090h,091h,091h,092h,097h,085h,085h,093h; tile 3Ch
	defb 011h,006h,006h,006h,005h,005h,005h,005h,090h,091h,091h,092h,097h,085h,085h,093h; tile 3Dh
	defb 055h,031h,031h,031h,048h,033h,033h,033h,049h,033h,0e1h,0e2h,04ah,0e0h,0bch,0bdh; tile 3Eh
	defb 0c2h,0d1h,098h,099h,09ah,0d2h,09bh,083h,09ah,09ch,082h,083h,0d0h,09dh,09eh,09fh; tile 3Fh
	defb 0dch,0ddh,0deh,009h,0bch,0bdh,0beh,00ah,095h,087h,096h,00eh,086h,086h,088h,00bh; tile 40h
	defb 00ah,0dch,0ddh,0deh,009h,0bch,0bdh,0beh,009h,095h,087h,096h,009h,086h,086h,088h; tile 41h
	defb 008h,009h,00ah,034h,009h,009h,009h,034h,00eh,008h,009h,034h,00bh,009h,008h,034h; tile 42h
	defb 005h,005h,005h,005h,005h,005h,005h,005h,012h,005h,005h,005h,006h,005h,005h,005h; tile 43h
	defb 086h,086h,088h,00ch,0dfh,0f0h,0f1h,00fh,0f2h,0f3h,0f4h,00ch,00dh,00bh,00ch,00ch; tile 44h
	defb 008h,086h,086h,088h,009h,0dfh,0f0h,0f1h,009h,0f2h,0f3h,0f4h,00ah,00dh,00fh,00ch; tile 45h
	defb 00ch,00ah,009h,034h,00fh,009h,00ah,034h,00ch,009h,009h,034h,00ch,008h,009h,034h; tile 46h
	defb 006h,005h,005h,03fh,005h,005h,005h,034h,005h,005h,005h,034h,076h,076h,076h,076h; tile 47h
	defb 009h,009h,00ah,009h,009h,00ah,009h,009h,0dch,0ddh,0deh,008h,0bch,0bdh,0beh,009h; tile 48h
	defb 009h,009h,009h,009h,009h,008h,009h,008h,009h,0dch,0ddh,0deh,00ah,0bch,0bdh,0beh; tile 49h
	defb 009h,009h,009h,035h,009h,009h,00ah,036h,008h,009h,009h,037h,009h,008h,009h,052h; tile 4Ah
	defb 006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,076h; tile 4Bh
	defb 095h,087h,096h,00eh,086h,086h,088h,00ch,086h,086h,088h,00bh,0dfh,0f0h,0f1h,00ch; tile 4Ch
	defb 009h,095h,087h,096h,009h,086h,086h,088h,009h,086h,086h,088h,008h,0dfh,0f0h,0f1h; tile 4Dh
	defb 00eh,00ah,009h,034h,00ch,009h,008h,034h,00bh,009h,009h,034h,00ch,008h,009h,034h; tile 4Eh
	defb 011h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,076h; tile 4Fh
	defb 006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 50h
	defb 0dch,0ddh,0deh,005h,0bch,0bdh,0beh,005h,095h,087h,096h,012h,086h,086h,088h,006h; tile 51h
	defb 005h,005h,005h,005h,005h,005h,005h,005h,0dch,0ddh,0deh,005h,0bch,0bdh,0beh,005h; tile 52h
	defb 00ch,009h,009h,009h,00bh,008h,008h,009h,00ch,009h,00ah,009h,00ch,00ah,009h,008h; tile 53h
	defb 064h,062h,062h,067h,065h,060h,06fh,068h,065h,06ah,0b0h,068h,066h,061h,061h,069h; tile 54h
	defb 086h,086h,088h,006h,0dfh,0f0h,0f1h,006h,0f2h,0f3h,0f4h,006h,011h,006h,006h,006h; tile 55h
	defb 095h,087h,096h,012h,086h,086h,088h,006h,086h,086h,088h,006h,0dfh,0f0h,0f1h,006h; tile 56h
	defb 006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 57h
	defb 011h,006h,006h,006h,005h,005h,005h,005h,076h,076h,076h,076h,080h,080h,080h,080h; tile 58h
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,03fh,005h,005h,005h,034h; tile 59h
	defb 005h,005h,005h,005h,005h,005h,005h,005h,075h,076h,076h,076h,078h,080h,080h,080h; tile 5Ah
	defb 005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,076h,080h,080h,080h,080h; tile 5Bh
	defb 045h,006h,005h,005h,043h,006h,005h,005h,044h,006h,005h,005h,04dh,006h,005h,005h; tile 5Ch
	defb 005h,005h,005h,035h,005h,005h,005h,036h,005h,005h,005h,037h,005h,005h,005h,052h; tile 5Dh
	defb 045h,006h,005h,035h,043h,006h,005h,036h,044h,006h,005h,037h,04dh,006h,005h,052h; tile 5Eh
	defb 045h,006h,005h,034h,043h,006h,005h,034h,044h,006h,005h,034h,04dh,006h,005h,034h; tile 5Fh
	defb 005h,005h,005h,034h,005h,005h,005h,034h,02ah,005h,005h,034h,041h,012h,005h,034h; tile 60h
	defb 041h,006h,005h,035h,041h,006h,005h,036h,041h,006h,005h,037h,041h,006h,005h,052h; tile 61h
	defb 041h,006h,005h,03fh,041h,006h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile 62h
	defb 02ah,005h,005h,03fh,041h,012h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile 63h
	defb 041h,006h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile 64h
	defb 055h,031h,031h,03bh,048h,033h,033h,03ch,049h,033h,033h,03dh,04ah,04bh,04bh,03eh; tile 65h
	defb 006h,006h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h,076h,076h,076h,077h; tile 66h
	defb 006h,006h,005h,011h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 67h
	defb 006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 68h
	defb 005h,005h,005h,011h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 69h
	defb 006h,006h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h; tile 6Ah
	defb 041h,006h,006h,006h,041h,006h,005h,005h,041h,006h,005h,005h,075h,076h,076h,076h; tile 6Bh
	defb 055h,051h,064h,062h,048h,040h,065h,060h,049h,040h,065h,060h,04ah,04ch,066h,061h; tile 6Ch
	defb 062h,067h,030h,03bh,06ah,068h,032h,03ch,063h,068h,032h,03dh,061h,069h,050h,03eh; tile 6Dh
	defb 031h,03bh,078h,080h,033h,03ch,078h,080h,033h,03dh,078h,080h,04bh,03eh,078h,080h; tile 6Eh
	defb 006h,034h,078h,080h,005h,034h,078h,080h,005h,034h,078h,080h,005h,034h,078h,080h; tile 6Fh
	defb 0a6h,0a9h,0aah,0a9h,0a7h,0abh,0a9h,0a9h,0a8h,0a9h,0a9h,0a9h,0ach,0d2h,0b0h,0b1h; tile 70h
	defb 0d0h,0a9h,0a9h,0abh,0d0h,0aah,0a9h,0a9h,0d0h,0a9h,0abh,0a9h,0b1h,0b1h,0b1h,0b1h; tile 71h
	defb 0a9h,0a9h,0a9h,0a9h,0a9h,0a9h,0a9h,0a9h,0aah,0a9h,0a9h,0a9h,0b1h,0b1h,0b1h,0b1h; tile 72h
	defb 0d0h,0a9h,0aah,0a9h,0d0h,0a9h,0a9h,0a9h,0d0h,0aah,0a9h,0a9h,0b1h,0b1h,0b1h,0d1h; tile 73h
	defb 0ach,0afh,091h,092h,0ach,0afh,095h,096h,0ach,0afh,095h,099h,0ach,0afh,095h,099h; tile 74h
	defb 093h,093h,093h,093h,097h,097h,097h,097h,0b2h,0b3h,0b2h,0b2h,081h,082h,082h,082h; tile 75h
	defb 093h,093h,093h,093h,097h,097h,097h,097h,0b2h,0b2h,0b2h,0b2h,082h,082h,082h,083h; tile 76h
	defb 093h,093h,093h,094h,097h,097h,097h,098h,0b2h,0b2h,0b2h,0b4h,085h,082h,082h,082h; tile 77h
	defb 0ach,0afh,095h,099h,0ach,0afh,095h,099h,0ach,0afh,095h,099h,0ach,0afh,095h,099h; tile 78h
	defb 081h,088h,088h,088h,081h,088h,088h,088h,081h,088h,088h,088h,081h,088h,088h,088h; tile 79h
	defb 088h,088h,088h,089h,088h,088h,088h,089h,088h,088h,088h,089h,088h,088h,088h,089h; tile 7Ah
	defb 087h,088h,088h,088h,087h,088h,088h,088h,087h,088h,088h,088h,087h,088h,088h,088h; tile 7Bh
	defb 0a9h,0a9h,0d8h,09fh,0c0h,0c1h,0dah,0deh,0c2h,0c3h,0dah,0cfh,0a9h,0a9h,0dbh,0adh; tile 7Ch
	defb 0a0h,0d9h,0a9h,0d4h,0dfh,0dch,0a9h,0d5h,090h,0dch,0a9h,0d6h,0aeh,0ddh,0a9h,0d7h; tile 7Dh
	defb 081h,082h,082h,083h,081h,088h,088h,089h,081h,088h,088h,089h,082h,088h,088h,089h; tile 7Eh
	defb 085h,082h,082h,0d3h,087h,088h,088h,0d3h,087h,088h,088h,0d3h,087h,088h,088h,0d3h; tile 7Fh
	defb 0ach,0afh,095h,099h,0ach,0afh,095h,099h,0ach,0afh,095h,09ch,0ach,0afh,09bh,093h; tile 80h
	defb 081h,088h,088h,088h,081h,088h,088h,088h,09dh,09dh,09dh,09dh,093h,093h,093h,093h; tile 81h
	defb 088h,088h,088h,089h,088h,088h,088h,089h,09dh,09dh,09dh,09dh,093h,093h,093h,093h; tile 82h
	defb 087h,088h,088h,088h,087h,088h,088h,088h,09dh,09dh,09dh,09eh,093h,093h,093h,094h; tile 83h
	defb 088h,088h,088h,089h,088h,088h,088h,089h,088h,088h,088h,089h,086h,088h,088h,089h; tile 84h
	defb 087h,088h,088h,0d3h,087h,088h,088h,0d3h,087h,088h,088h,0d3h,087h,088h,088h,0d3h; tile 85h
	defb 087h,088h,088h,0d3h,087h,088h,088h,0d3h,087h,088h,088h,0d3h,087h,088h,088h,0d3h; tile 86h
	defb 0d3h,0d4h,0d4h,0fdh,0bah,0f9h,0c7h,0d6h,0bah,0fah,0fbh,0d6h,0bbh,0fch,0dbh,0d7h; tile 87h
	defb 0d3h,0d4h,0d4h,0d5h,0bah,0f9h,0c7h,0d6h,0bah,0fah,0fbh,0d6h,0bbh,0fch,0dbh,0d7h; tile 88h
	defb 0c3h,0a0h,0a1h,0a2h,041h,006h,006h,006h,041h,006h,005h,005h,041h,006h,005h,005h; tile 89h
	defb 0b4h,0b0h,0b0h,0b3h,0b2h,0a6h,0a6h,0a5h,0b1h,0a6h,0a6h,0a7h,076h,076h,076h,076h; tile 8Ah
	defb 0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h,0e8h,0e9h,0eah,0ebh,0a3h,081h,081h,0a4h; tile 8Bh
	defb 064h,062h,062h,067h,065h,060h,06dh,068h,065h,06ah,06eh,068h,066h,061h,061h,069h; tile 8Ch
	defb 064h,062h,062h,067h,065h,060h,06bh,068h,065h,06ah,06ch,068h,066h,061h,061h,069h; tile 8Dh
	defb 041h,0a1h,0bdh,0bch,041h,098h,0a1h,0a2h,041h,0f0h,098h,097h,041h,018h,0f0h,09fh; tile 8Eh
	defb 006h,006h,006h,006h,005h,005h,005h,005h,012h,005h,005h,005h,006h,005h,005h,005h; tile 8Fh
	defb 005h,08ch,089h,089h,0ceh,08dh,084h,0f5h,0cah,08dh,084h,0f7h,0cch,08dh,084h,084h; tile 90h
	defb 089h,089h,094h,005h,0f6h,084h,08bh,0c4h,0f8h,084h,08bh,0cbh,084h,084h,08bh,0cdh; tile 91h
	defb 0cfh,08dh,084h,084h,0ceh,08dh,084h,0f5h,0cah,08dh,084h,0f7h,0cch,08dh,084h,084h; tile 92h
	defb 084h,084h,08bh,0c1h,0f6h,084h,08bh,0a8h,0f8h,084h,08bh,0cbh,084h,084h,08bh,0cdh; tile 93h
	defb 0cfh,08eh,08ah,08ah,005h,0bfh,080h,080h,005h,011h,006h,006h,005h,005h,005h,005h; tile 94h
	defb 08ah,08ah,08fh,0c1h,080h,080h,0c0h,006h,006h,006h,006h,006h,005h,005h,005h,005h; tile 95h
	defb 006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,076h; tile 96h
	defb 006h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h,076h,076h,076h,077h; tile 97h
	defb 005h,005h,005h,034h,005h,005h,005h,034h,012h,005h,005h,034h,006h,005h,005h,034h; tile 98h
	defb 041h,0beh,0b6h,0beh,041h,0aah,0a7h,0c1h,041h,0a5h,0c1h,0a6h,041h,0aah,0a7h,0c1h; tile 99h
	defb 0bfh,018h,019h,018h,0b3h,081h,01ah,01bh,0c2h,082h,01bh,01ah,0b3h,081h,01ah,01bh; tile 9Ah
	defb 019h,018h,019h,035h,01ah,01bh,01ah,036h,01bh,01ah,01bh,037h,01ah,01bh,01ah,0e0h; tile 9Bh
	defb 041h,0a5h,0c1h,0a6h,041h,0aah,0a7h,0c1h,041h,0a5h,0c1h,0a6h,041h,0aah,0a7h,0c1h; tile 9Ch
	defb 0c2h,082h,01bh,01ah,0b3h,081h,01ah,01bh,0c2h,082h,01bh,01ah,0b3h,081h,01ah,01bh; tile 9Dh
	defb 0c2h,083h,01bh,01ah,0a7h,0bfh,083h,01bh,0c1h,0a6h,0bfh,01ah,0a7h,0c1h,0b3h,081h; tile 9Eh
	defb 01bh,01ah,01bh,0a1h,01ah,01bh,01ah,098h,01bh,01ah,01bh,0f0h,01ah,01bh,01ah,01bh; tile 9Fh
	defb 01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh; tile A0h
	defb 031h,031h,031h,031h,033h,033h,033h,033h,0e1h,0e2h,0e1h,0e2h,0bch,0bdh,0bch,0bdh; tile A1h
	defb 0bdh,0bch,0bdh,0bch,0a1h,0a2h,0a1h,0a2h,098h,097h,098h,097h,0f0h,09fh,0f0h,09fh; tile A2h
	defb 01bh,085h,01bh,085h,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh; tile A3h
	defb 031h,031h,031h,03bh,033h,033h,033h,03ch,0e1h,0e2h,033h,03dh,0bch,0bdh,0e2h,03eh; tile A4h
	defb 0bdh,0bch,0a2h,034h,0a1h,0a2h,097h,034h,098h,097h,09fh,034h,0f0h,09fh,018h,034h; tile A5h
	defb 01bh,085h,01bh,034h,01ah,01bh,01ah,034h,01bh,01ah,01bh,034h,01ah,01bh,01ah,034h; tile A6h
	defb 041h,0a5h,0c1h,0a6h,041h,0aah,0a7h,0c1h,041h,090h,0abh,0a7h,075h,076h,076h,076h; tile A7h
	defb 0c1h,0a7h,0c2h,081h,0a7h,0c1h,0b3h,082h,0c1h,0a7h,0c2h,081h,0a7h,0c1h,0b3h,0d8h; tile A8h
	defb 01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,0d8h,0d9h,0d8h,0d9h,0a8h,0a9h,0a8h,0a9h; tile A9h
	defb 01bh,01ah,01bh,034h,01ah,01bh,01ah,034h,0d8h,0d9h,01bh,034h,0a8h,0a9h,0d9h,034h; tile AAh
	defb 041h,090h,091h,092h,041h,093h,09ah,09bh,041h,018h,085h,01ah,041h,019h,01ah,01bh; tile ABh
	defb 0c1h,0a7h,0c2h,099h,0a7h,0c1h,0b3h,0b4h,0c1h,0a7h,0c2h,099h,076h,076h,076h,076h; tile ACh
	defb 0a9h,0a8h,0a9h,0a8h,0a8h,0a9h,0a8h,0a9h,0a9h,0a8h,0a9h,0a8h,076h,076h,076h,076h; tile ADh
	defb 0a9h,0a8h,0a0h,034h,0a8h,0a9h,0a8h,034h,0a9h,0a8h,0a0h,034h,076h,076h,076h,077h; tile AEh
	defb 0b1h,082h,01bh,01ah,0b2h,081h,01ah,01bh,085h,01ah,01bh,01ah,01ah,01bh,01ah,01bh; tile AFh
	defb 0b5h,0b6h,0b5h,0d6h,0d0h,0a7h,0c1h,0b3h,0d7h,0c1h,0a7h,0c2h,0d0h,0a7h,0c1h,0b3h; tile B0h
	defb 0d7h,0c1h,0a7h,0c2h,0d0h,0a7h,0c1h,0b0h,0d7h,0c1h,0a7h,0c2h,0d0h,0a7h,0c1h,0b0h; tile B1h
	defb 01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,082h,01ah,01bh,01ah,084h,01bh,01ah,01bh; tile B2h
	defb 082h,01ah,01bh,01ah,081h,01bh,01ah,01bh,082h,01ah,01bh,01ah,081h,01bh,01ah,01bh; tile B3h
	defb 0dah,0dbh,0dah,0b8h,0dch,0b9h,0deh,0b9h,0ddh,0bah,0b9h,0bah,0dch,0b9h,0bah,0b9h; tile B4h
	defb 0b7h,0b8h,018h,034h,0bah,0b9h,0dbh,034h,0b9h,0bah,096h,034h,0bah,0b9h,0bbh,034h; tile B5h
	defb 0ddh,0bah,0b9h,0bah,0d3h,0b9h,0bah,0b9h,0ddh,0bah,0b9h,0bah,0d3h,0b9h,0bah,0b9h; tile B6h
	defb 0b9h,0bah,096h,034h,0bah,0b9h,0bbh,034h,0b9h,0bah,096h,034h,0bah,0b9h,0bbh,034h; tile B7h
	defb 0d1h,091h,092h,0b1h,0d2h,09ah,09bh,0b2h,01bh,085h,01bh,085h,01ah,01bh,01ah,01bh; tile B8h
	defb 082h,01ah,01bh,01ah,081h,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh; tile B9h
	defb 0ddh,0bah,0b9h,0bah,0d3h,094h,0a3h,094h,0d4h,095h,09eh,095h,0d5h,09ch,09dh,09ch; tile BAh
	defb 0b9h,0bah,096h,034h,0a3h,094h,095h,034h,09eh,095h,09ch,034h,09dh,09ch,085h,034h; tile BBh
	defb 041h,018h,01bh,01ah,041h,019h,01ah,01bh,041h,018h,01bh,01ah,075h,076h,076h,076h; tile BCh
	defb 01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,076h,076h,076h,076h; tile BDh
	defb 01bh,085h,01bh,085h,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,076h,076h,076h,076h; tile BEh
	defb 01bh,085h,01bh,034h,01ah,01bh,01ah,034h,01bh,01ah,01bh,034h,076h,076h,076h,077h; tile BFh
	defb 041h,018h,019h,018h,041h,019h,01ah,01bh,041h,018h,01bh,01ah,041h,019h,01ah,01bh; tile C0h
	defb 019h,018h,019h,035h,01ah,01bh,01ah,036h,01bh,01ah,01bh,037h,01ah,01bh,01ah,052h; tile C1h
	defb 041h,018h,01bh,01ah,041h,019h,01ah,01bh,041h,018h,01bh,01ah,041h,019h,01ah,01bh; tile C2h
	defb 01bh,01ah,01bh,017h,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh; tile C3h
	defb 018h,019h,018h,019h,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh; tile C4h
	defb 018h,019h,01bh,034h,01ah,01bh,01ah,034h,01bh,01ah,01bh,034h,01ah,01bh,01ah,034h; tile C5h
	defb 045h,018h,019h,034h,043h,019h,01ah,034h,044h,018h,01bh,034h,04dh,019h,01ah,034h; tile C6h
	defb 064h,062h,062h,067h,065h,060h,06ah,068h,065h,060h,063h,068h,066h,061h,061h,069h; tile C7h
	defb 075h,076h,076h,076h,07ah,070h,070h,070h,0feh,0aeh,0afh,0aeh,0c5h,0ach,0adh,0ach; tile C8h
	defb 076h,076h,076h,076h,070h,070h,070h,070h,0afh,0aeh,0afh,0aeh,0adh,0ach,0adh,0ach; tile C9h
	defb 076h,076h,076h,076h,070h,070h,070h,070h,0afh,0aeh,0afh,0aeh,0a9h,0aah,0aah,0abh; tile CAh
	defb 076h,076h,076h,077h,070h,070h,070h,07bh,0afh,0aeh,0afh,0ffh,0adh,0ach,0adh,0c6h; tile CBh
	defb 041h,0a5h,0c1h,0a6h,041h,0aah,0a7h,0c1h,041h,0a5h,0c1h,0a6h,041h,0aah,0a4h,0abh; tile CCh
	defb 031h,031h,031h,031h,033h,033h,033h,033h,033h,033h,033h,033h,04bh,04bh,04bh,04bh; tile CDh
	defb 01bh,01ah,01bh,034h,01ah,01bh,01ah,034h,01bh,01ah,01bh,034h,076h,076h,076h,077h; tile CEh
	defb 01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,076h,076h,076h,077h; tile CFh
	defb 01bh,01ah,01bh,034h,01ah,01bh,01ah,034h,01bh,01ah,01bh,034h,075h,076h,076h,077h; tile D0h
	defb 01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,022h,01bh,01ah,01bh; tile D1h
	defb 01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,023h; tile D2h
	defb 01bh,01ah,01bh,035h,01ah,01bh,01ah,036h,01bh,01ah,01bh,037h,01ah,01bh,01ah,052h; tile D3h
	defb 045h,018h,01bh,01ah,043h,019h,01ah,01bh,044h,018h,01bh,01ah,04dh,019h,01ah,01bh; tile D4h
	defb 055h,031h,031h,031h,048h,033h,033h,033h,049h,033h,033h,033h,04ah,04bh,04bh,04bh; tile D5h
	defb 031h,031h,031h,03bh,033h,033h,033h,03ch,033h,033h,033h,03dh,04bh,04bh,04bh,03eh; tile D6h
	defb 019h,018h,019h,034h,01ah,01bh,01ah,034h,01bh,01ah,01bh,034h,01ah,01bh,01ah,034h; tile D7h
	defb 031h,051h,064h,062h,033h,040h,065h,060h,033h,040h,065h,060h,04bh,04ch,066h,061h; tile D8h
	defb 062h,067h,030h,031h,06ah,068h,032h,033h,063h,068h,032h,033h,061h,069h,050h,04bh; tile D9h
	defb 01bh,01ah,01bh,034h,01ah,01bh,01ah,034h,01bh,01ah,01bh,034h,01ah,01bh,01ah,034h; tile DAh
	defb 005h,005h,005h,005h,012h,005h,005h,005h,006h,005h,005h,005h,006h,005h,005h,005h; tile DBh
	defb 006h,005h,005h,005h,006h,005h,005h,005h,006h,005h,005h,005h,006h,005h,005h,005h; tile DCh
	defb 006h,005h,005h,005h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile DDh
	defb 02ah,005h,005h,005h,041h,012h,005h,005h,041h,006h,005h,005h,075h,076h,076h,076h; tile DEh
	defb 005h,005h,005h,02fh,005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h; tile DFh
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,073h; tile E0h
	defb 041h,006h,006h,034h,041h,006h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile E1h
	defb 02ah,005h,005h,011h,041h,012h,005h,005h,041h,006h,005h,005h,075h,076h,076h,076h; tile E2h
	defb 006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,07eh,07dh,07dh,07fh; tile E3h
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,07eh,07dh; tile E4h
	defb 005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h,07dh,07fh,076h,077h; tile E5h
	defb 045h,006h,006h,006h,043h,006h,005h,005h,044h,006h,005h,005h,04dh,006h,005h,005h; tile E6h
	defb 02ah,005h,005h,034h,041h,012h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile E7h
	defb 041h,006h,005h,011h,041h,006h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h; tile E8h
	defb 006h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,077h,080h,080h,080h,079h; tile E9h
	defb 005h,005h,005h,005h,005h,005h,005h,005h,012h,005h,005h,005h,076h,076h,076h,076h; tile EAh
	defb 041h,006h,005h,0e0h,041h,006h,005h,0e4h,041h,006h,005h,0e8h,041h,006h,005h,0a3h; tile EBh
	defb 0e1h,0e2h,0e3h,034h,0e5h,0e6h,0e7h,034h,0e9h,0eah,0ebh,034h,081h,081h,0a4h,034h; tile ECh
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,07eh,07dh,07dh,07fh; tile EDh
	defb 01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,07eh,07dh,07dh,07fh; tile EEh
	defb 041h,0a1h,0bdh,0bch,041h,098h,0a1h,0a2h,041h,0f0h,098h,097h,041h,018h,0f0h,09fh; tile EFh
	defb 0d7h,0c1h,0a7h,0c2h,0d0h,0a7h,0c1h,0b0h,0d7h,0c1h,0a7h,0c2h,0d0h,0a4h,0abh,0b0h; tile F0h
; 9909h. Tile set base. 58 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map).
tileset_zanzibar_4f_2:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 00h
	defb 042h,035h,035h,035h,021h,008h,008h,008h,05bh,033h,033h,033h,022h,024h,024h,024h; tile 01h
	defb 035h,02eh,035h,035h,05ch,050h,051h,018h,05fh,052h,053h,019h,060h,054h,055h,01ah; tile 02h
	defb 035h,035h,035h,02fh,05ch,008h,008h,02bh,05dh,033h,033h,05eh,062h,024h,024h,02ch; tile 03h
	defb 023h,003h,003h,003h,023h,003h,001h,001h,023h,003h,001h,001h,023h,003h,001h,001h; tile 04h
	defb 061h,056h,043h,01bh,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 05h
	defb 061h,003h,003h,02dh,002h,001h,001h,02dh,001h,001h,001h,02dh,001h,001h,001h,02dh; tile 06h
	defb 023h,003h,001h,001h,023h,003h,001h,001h,023h,003h,001h,001h,023h,003h,001h,001h; tile 07h
	defb 028h,029h,029h,040h,00ah,030h,030h,041h,00ah,00bh,00bh,041h,03bh,03ch,03ch,066h; tile 08h
	defb 005h,001h,001h,02dh,003h,001h,001h,02dh,003h,001h,001h,02dh,003h,001h,001h,02dh; tile 09h
	defb 004h,003h,003h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 0Ah
	defb 003h,003h,003h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 0Bh
	defb 063h,031h,064h,065h,016h,06eh,011h,017h,067h,008h,011h,017h,012h,013h,014h,015h; tile 0Ch
	defb 06ah,02ah,00ch,03dh,06bh,00dh,06ch,057h,06bh,00eh,04fh,059h,075h,076h,076h,076h; tile 0Dh
	defb 03eh,03fh,00ch,00ch,025h,058h,00bh,06ch,026h,05ah,00fh,04fh,076h,076h,076h,076h; tile 0Eh
	defb 03dh,03eh,03fh,038h,057h,025h,058h,039h,059h,026h,05ah,03ah,076h,076h,076h,076h; tile 0Fh
	defb 001h,001h,001h,001h,005h,001h,001h,001h,003h,001h,001h,001h,07eh,07dh,07dh,07fh; tile 10h
	defb 003h,001h,001h,02dh,001h,001h,001h,02dh,001h,001h,001h,02dh,001h,001h,001h,02dh; tile 11h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 12h
	defb 001h,001h,001h,02dh,001h,001h,001h,02dh,001h,001h,001h,02dh,076h,076h,076h,077h; tile 13h
	defb 042h,035h,035h,034h,021h,008h,008h,009h,05bh,033h,068h,009h,022h,01dh,01eh,01fh; tile 14h
	defb 063h,031h,064h,034h,016h,06eh,011h,009h,067h,008h,011h,009h,012h,013h,014h,01fh; tile 15h
	defb 04dh,04eh,04dh,04eh,044h,045h,044h,045h,044h,045h,044h,045h,046h,047h,046h,047h; tile 16h
	defb 036h,035h,035h,02fh,06dh,008h,008h,02bh,032h,033h,033h,05eh,01ch,01dh,01dh,02ch; tile 17h
	defb 003h,003h,003h,003h,001h,001h,001h,001h,028h,029h,029h,040h,00ah,030h,030h,041h; tile 18h
	defb 00ah,00bh,00bh,041h,03bh,03ch,03ch,066h,063h,031h,064h,065h,016h,06eh,011h,017h; tile 19h
	defb 067h,008h,011h,017h,012h,013h,014h,015h,004h,003h,003h,003h,001h,001h,001h,001h; tile 1Ah
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,07ah,070h,070h,070h; tile 1Bh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,070h; tile 1Ch
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,070h,070h,070h,07bh; tile 1Dh
	defb 067h,008h,011h,017h,012h,013h,014h,015h,003h,003h,003h,003h,001h,001h,001h,001h; tile 1Eh
	defb 003h,001h,001h,02dh,003h,001h,001h,02dh,003h,001h,001h,02dh,001h,001h,001h,02dh; tile 1Fh
	defb 003h,003h,003h,02dh,001h,001h,001h,02dh,001h,001h,001h,02dh,001h,001h,001h,02dh; tile 20h
	defb 001h,001h,001h,02dh,001h,001h,001h,02dh,005h,001h,001h,02dh,003h,001h,001h,02dh; tile 21h
	defb 001h,001h,001h,02dh,001h,001h,001h,02dh,001h,001h,001h,02dh,001h,001h,001h,02dh; tile 22h
	defb 036h,035h,035h,069h,010h,008h,008h,011h,032h,033h,033h,068h,01ch,01dh,01dh,01eh; tile 23h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 24h
	defb 0a6h,0a9h,0a9h,0a9h,0a7h,0a9h,0d0h,0a9h,0ach,0b1h,0b1h,0b1h,0ach,0a5h,0a5h,0a5h; tile 25h
	defb 0d0h,0a9h,0a9h,0a9h,0a9h,0a9h,0d0h,0a9h,0b1h,0b1h,0b1h,0b1h,0a5h,0a5h,0a5h,0a5h; tile 26h
	defb 0d0h,0a9h,0a9h,0d4h,0a9h,0a9h,0d0h,0d5h,0b1h,0b1h,0b1h,0d3h,0a5h,0a5h,0a5h,0d3h; tile 27h
	defb 0ach,0a5h,0a5h,0a5h,0ach,0b2h,0b2h,0b2h,0ach,080h,080h,080h,0ach,084h,082h,084h; tile 28h
	defb 0a5h,0a5h,0a5h,0a5h,0b2h,0b2h,0b2h,0b2h,080h,080h,080h,080h,082h,084h,082h,084h; tile 29h
	defb 0a5h,0a5h,0a2h,0d3h,0a1h,0a5h,0a3h,0d3h,0a1h,0a5h,0a4h,0d3h,0a1h,0a5h,0a5h,0d3h; tile 2Ah
	defb 0ach,081h,08bh,08ah,0ach,081h,08bh,08ah,0ach,081h,08bh,08ah,0ach,081h,08bh,08ah; tile 2Bh
	defb 08bh,08ah,08bh,08ah,08bh,08ah,08bh,08ah,08bh,08ah,08bh,08ah,08bh,08ah,08bh,08ah; tile 2Ch
	defb 0a1h,0a5h,0a3h,0d3h,0a1h,0a5h,0a4h,0d3h,0a1h,0a5h,0a3h,0d3h,0a1h,0a5h,0a4h,0d3h; tile 2Dh
	defb 0ach,081h,08bh,08ah,0ach,0a5h,0a5h,0a5h,0ach,0a5h,0a5h,0a5h,075h,076h,076h,076h; tile 2Eh
	defb 08bh,08ah,08bh,08ah,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,076h,076h,076h,076h; tile 2Fh
	defb 0a1h,0a5h,0a4h,0d3h,0a5h,0a5h,0a2h,0d3h,0a5h,0a5h,0a3h,0d3h,076h,076h,076h,077h; tile 30h
	defb 0b8h,0b9h,0b9h,0b9h,0a8h,0a0h,0a0h,0a0h,0bch,0a3h,0a3h,0a3h,0a7h,0a1h,0a1h,0a1h; tile 31h
	defb 0b9h,0b9h,0bah,0b9h,0a0h,0a0h,0a2h,0a0h,0a3h,0a3h,0a4h,0a3h,0a1h,0a1h,0a5h,0a1h; tile 32h
	defb 0b9h,0b9h,0b9h,0bbh,0a0h,0a0h,0a0h,0a9h,0a3h,0a3h,0a3h,0bdh,0a1h,0a1h,0a1h,0aah; tile 33h
	defb 0a6h,000h,000h,000h,0a6h,000h,081h,081h,0a6h,000h,081h,081h,0a6h,000h,081h,081h; tile 34h
	defb 000h,000h,088h,000h,081h,081h,086h,081h,081h,081h,086h,081h,081h,081h,086h,081h; tile 35h
	defb 000h,000h,000h,0abh,081h,081h,083h,0abh,081h,081h,083h,0abh,081h,081h,083h,0abh; tile 36h
	defb 0a6h,000h,081h,081h,0a6h,000h,081h,081h,0a6h,000h,081h,081h,0beh,082h,084h,084h; tile 37h
	defb 081h,081h,086h,081h,081h,081h,086h,081h,081h,081h,086h,081h,084h,084h,085h,084h; tile 38h
	defb 081h,081h,083h,0abh,081h,081h,083h,0abh,081h,081h,083h,0abh,084h,084h,087h,0ach; tile 39h
; 9CA9h. Tile set base. 184 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to B7h.
tileset_zanzibar_1f_0:
	defb 001h,001h,001h,0e5h,002h,002h,002h,0e7h,002h,002h,002h,0e6h,002h,002h,002h,0deh; tile 00h
	defb 056h,057h,056h,056h,046h,046h,046h,046h,05ah,05bh,05bh,059h,048h,048h,048h,048h; tile 01h
	defb 056h,056h,056h,056h,0e9h,0eah,0eah,0eah,0ech,0d2h,0d3h,0d4h,0ech,0e1h,0d8h,0d0h; tile 02h
	defb 056h,056h,056h,056h,0eah,0eah,0eah,0ebh,0d5h,0d6h,0d7h,0ech,0d1h,0d9h,0e2h,0ech; tile 03h
	defb 001h,001h,001h,0dfh,002h,002h,002h,0e0h,002h,002h,002h,029h,002h,002h,002h,004h; tile 04h
	defb 047h,047h,047h,047h,048h,048h,048h,048h,027h,024h,024h,024h,006h,002h,002h,002h; tile 05h
	defb 0ech,0e1h,0d8h,0e8h,0edh,0e3h,0dah,0dbh,024h,024h,024h,026h,002h,002h,002h,004h; tile 06h
	defb 0e8h,0d9h,0e2h,0ech,0dch,0ddh,0e4h,0edh,027h,024h,024h,024h,006h,002h,002h,002h; tile 07h
	defb 049h,03ch,062h,061h,04ah,021h,017h,018h,04ah,00eh,00bh,00ah,04ah,010h,00dh,00ch; tile 08h
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 09h
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 0Ah
	defb 064h,043h,001h,003h,066h,05eh,02ah,004h,067h,05eh,024h,004h,067h,05eh,024h,004h; tile 0Bh
	defb 04ah,00eh,00bh,00ah,04ah,010h,00dh,00ch,04ah,00eh,00bh,00ah,0f1h,0f2h,0f2h,0f2h; tile 0Ch
	defb 00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,0f2h,0f2h,0f2h,0f2h; tile 0Dh
	defb 0c2h,0c1h,0c1h,0c6h,0c3h,0c0h,0c0h,0c8h,0c3h,0c0h,0c0h,0c9h,0f2h,0f2h,0f2h,0f2h; tile 0Eh
	defb 067h,05eh,025h,003h,067h,05eh,024h,004h,067h,05eh,024h,004h,0f2h,0f2h,0f2h,0f2h; tile 0Fh
	defb 005h,001h,001h,078h,006h,002h,002h,03ah,006h,002h,002h,03ah,006h,002h,002h,03ah; tile 10h
	defb 060h,061h,062h,061h,065h,016h,017h,018h,065h,01bh,00bh,00ah,065h,01ah,00dh,00ch; tile 11h
	defb 062h,061h,062h,064h,017h,018h,017h,066h,00bh,00ah,00bh,067h,00dh,00ch,00dh,067h; tile 12h
	defb 043h,001h,001h,003h,05eh,02ah,002h,004h,05eh,024h,002h,004h,05eh,024h,002h,004h; tile 13h
	defb 005h,001h,001h,03ah,006h,002h,002h,03ah,006h,002h,002h,03ah,0f2h,0f2h,0f2h,0f2h; tile 14h
	defb 065h,0c4h,0c1h,0c1h,065h,0c5h,0c0h,0c0h,065h,0c5h,0c0h,0c0h,0f2h,0f2h,0f2h,0f2h; tile 15h
	defb 0c6h,00ah,00bh,079h,0c8h,00ch,00dh,01eh,0c9h,00ah,00bh,00ah,0f2h,0f2h,0f2h,0f2h; tile 16h
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,0f2h,0f2h,0f2h,0f2h; tile 17h
	defb 005h,001h,001h,078h,006h,002h,002h,03ah,006h,002h,002h,03ah,0f2h,0f2h,0f2h,0f2h; tile 18h
	defb 060h,061h,062h,061h,065h,016h,017h,018h,065h,01bh,00bh,00ah,0f2h,0f2h,0f2h,0f2h; tile 19h
	defb 062h,061h,062h,064h,017h,018h,017h,066h,00bh,00ah,00bh,067h,0f2h,0f2h,0f2h,0f2h; tile 1Ah
	defb 043h,001h,001h,003h,05eh,02ah,008h,004h,05eh,024h,002h,004h,0f2h,0f2h,0f2h,0f2h; tile 1Bh
	defb 047h,047h,047h,07ah,048h,048h,048h,075h,024h,024h,024h,03ah,002h,002h,002h,03ah; tile 1Ch
	defb 03dh,022h,00fh,00eh,065h,01ah,00dh,00ch,065h,01bh,00bh,00ah,076h,034h,033h,06dh; tile 1Dh
	defb 00fh,00eh,00fh,04bh,00dh,00ch,00dh,04bh,00bh,00ah,00bh,04bh,06fh,00ch,00dh,04bh; tile 1Eh
	defb 001h,007h,001h,042h,002h,002h,002h,041h,002h,002h,002h,029h,002h,002h,008h,004h; tile 1Fh
	defb 037h,02ch,02dh,03bh,05dh,02eh,02fh,039h,027h,030h,031h,03ah,006h,002h,002h,03ah; tile 20h
	defb 074h,019h,00bh,04bh,065h,01ah,00dh,04bh,065h,01bh,00bh,04bh,065h,01ah,00dh,04bh; tile 21h
	defb 054h,025h,001h,001h,054h,024h,002h,002h,054h,024h,002h,002h,054h,024h,002h,002h; tile 22h
	defb 054h,025h,007h,001h,054h,024h,002h,002h,054h,024h,002h,008h,054h,024h,002h,002h; tile 23h
	defb 005h,001h,001h,03ah,006h,002h,002h,03ah,006h,002h,002h,03ah,006h,002h,002h,03ah; tile 24h
	defb 065h,01bh,00bh,04bh,065h,01ah,00dh,04bh,065h,01bh,00bh,04bh,065h,01ah,00dh,04bh; tile 25h
	defb 005h,001h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 26h
	defb 001h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 27h
	defb 062h,063h,062h,061h,017h,020h,017h,018h,00bh,00ah,00bh,00ah,0f2h,0f2h,0f2h,0f2h; tile 28h
	defb 073h,01bh,00bh,04bh,017h,01dh,00dh,04bh,00bh,00ah,00bh,04bh,0f2h,0f2h,0f2h,0f3h; tile 29h
	defb 005h,001h,007h,001h,006h,008h,002h,002h,006h,002h,009h,002h,006h,002h,002h,002h; tile 2Ah
	defb 001h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,002h,008h,002h,004h; tile 2Bh
	defb 005h,001h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 2Ch
	defb 001h,001h,007h,003h,002h,009h,002h,004h,002h,008h,002h,004h,002h,002h,009h,004h; tile 2Dh
	defb 056h,057h,057h,056h,046h,046h,046h,046h,058h,05bh,05ah,05bh,048h,048h,048h,048h; tile 2Eh
	defb 056h,057h,057h,056h,046h,046h,046h,046h,05bh,05ah,05bh,059h,044h,048h,048h,048h; tile 2Fh
	defb 001h,001h,001h,093h,002h,002h,097h,098h,002h,002h,09ah,09bh,002h,002h,09eh,0aeh; tile 30h
	defb 094h,095h,096h,001h,0afh,099h,0a8h,0a9h,09ch,09dh,091h,092h,0adh,0ach,082h,083h; tile 31h
	defb 001h,093h,094h,095h,097h,098h,0afh,099h,09ah,09bh,09ch,09dh,09eh,0aeh,0adh,0ach; tile 32h
	defb 096h,001h,001h,001h,0a8h,0a9h,002h,002h,091h,092h,02ah,002h,082h,083h,024h,002h; tile 33h
	defb 001h,001h,09fh,084h,002h,002h,0a3h,088h,002h,002h,0a4h,0aah,002h,002h,08ah,0a6h; tile 34h
	defb 0a0h,085h,086h,083h,0a1h,0a2h,089h,0a3h,0a5h,087h,0abh,0a4h,0a7h,08bh,08ch,08dh; tile 35h
	defb 09fh,084h,0a0h,085h,0a3h,088h,0a1h,0a2h,0a4h,0aah,0a5h,087h,08ah,0a6h,0a7h,08bh; tile 36h
	defb 086h,083h,025h,001h,089h,0a3h,024h,002h,0abh,0a4h,024h,002h,08ch,08dh,024h,002h; tile 37h
	defb 001h,001h,08fh,08eh,002h,002h,002h,029h,002h,002h,002h,004h,002h,002h,002h,004h; tile 38h
	defb 080h,080h,081h,0b0h,027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h; tile 39h
	defb 090h,08eh,080h,080h,024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h; tile 3Ah
	defb 081h,0b0h,025h,001h,027h,024h,024h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 3Bh
	defb 056h,056h,057h,050h,046h,046h,046h,051h,05bh,05bh,05ah,052h,048h,048h,048h,053h; tile 3Ch
	defb 005h,001h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,0f2h,0f3h,0fch,0fdh; tile 3Dh
	defb 001h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,0fdh,0feh,0f1h,0f2h; tile 3Eh
	defb 005h,001h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,0f2h,0f2h,0f2h,0f2h; tile 3Fh
	defb 001h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,0f2h,0f2h,0f2h,0f2h; tile 40h
	defb 08fh,081h,080h,080h,002h,028h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h; tile 41h
	defb 0b8h,0b9h,0bah,0bbh,0bch,0cdh,0ceh,0bdh,0beh,0cdh,0cfh,0bfh,0beh,0cdh,0ceh,0bfh; tile 42h
	defb 0f2h,0f2h,0f2h,0f3h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 43h
	defb 04ch,056h,056h,057h,04dh,046h,046h,046h,04eh,05bh,05bh,05ah,04fh,048h,048h,048h; tile 44h
	defb 0b4h,00eh,00bh,067h,0b5h,010h,00dh,067h,0b6h,00eh,00bh,067h,0b7h,010h,00dh,067h; tile 45h
	defb 043h,001h,001h,093h,05eh,02ah,097h,098h,05eh,024h,09ah,09bh,05eh,024h,09eh,0aeh; tile 46h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 47h
	defb 04ah,00eh,00fh,00eh,04ah,010h,00dh,00ch,04ah,00eh,00bh,00ah,04ah,010h,00dh,06eh; tile 48h
	defb 00fh,00eh,00bh,067h,00dh,00ch,00dh,067h,00bh,00ah,00bh,067h,069h,06ah,069h,06bh; tile 49h
	defb 05eh,025h,001h,093h,05eh,024h,097h,098h,05eh,024h,09ah,09bh,05eh,024h,09eh,0aeh; tile 4Ah
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f0h,0f0h,0f0h,0f7h; tile 4Bh
	defb 04ah,00eh,00bh,067h,04ah,010h,00dh,067h,04ah,00eh,00bh,067h,04ah,010h,00dh,067h; tile 4Ch
	defb 038h,037h,037h,037h,05fh,05dh,05dh,05dh,05eh,024h,024h,026h,05eh,024h,002h,004h; tile 4Dh
	defb 04ah,00eh,00bh,079h,04ah,010h,00dh,01eh,04ah,00eh,00bh,00ah,04ah,010h,00dh,00ch; tile 4Eh
	defb 062h,061h,062h,064h,017h,018h,017h,066h,00bh,00ah,00bh,067h,00dh,00ch,00dh,067h; tile 4Fh
	defb 05eh,025h,09fh,084h,05eh,024h,0a3h,088h,05eh,024h,0a4h,0aah,05eh,024h,08ah,0a6h; tile 50h
	defb 0a0h,085h,086h,083h,0a1h,0a2h,089h,0a3h,0a5h,087h,0abh,0a4h,0a7h,08bh,08ch,08dh; tile 51h
	defb 05eh,025h,08fh,081h,05eh,024h,002h,028h,05eh,024h,002h,002h,05eh,024h,002h,002h; tile 52h
	defb 080h,080h,081h,0b0h,024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h; tile 53h
	defb 035h,025h,001h,001h,036h,024h,002h,002h,027h,024h,002h,002h,006h,002h,002h,002h; tile 54h
	defb 094h,095h,096h,003h,0afh,099h,0a8h,0a9h,09ch,09dh,091h,092h,0adh,0ach,082h,083h; tile 55h
	defb 062h,061h,073h,01ch,017h,018h,017h,01dh,00bh,00ah,00bh,00ah,069h,06ah,06fh,00ch; tile 56h
	defb 027h,03ah,065h,01bh,027h,03ah,065h,01ah,006h,03ah,065h,01bh,006h,03ah,065h,01ah; tile 57h
	defb 037h,03bh,074h,019h,05dh,039h,065h,01ah,027h,03ah,065h,01bh,006h,03ah,065h,01ah; tile 58h
	defb 00bh,00ah,00bh,04bh,00dh,00ch,00dh,04bh,00bh,00ah,00bh,04bh,00dh,00ch,00dh,04bh; tile 59h
	defb 005h,03ah,065h,01bh,006h,03ah,065h,0c4h,02bh,03ah,065h,0c5h,027h,03ah,065h,0c5h; tile 5Ah
	defb 00bh,00ah,00bh,04bh,0c1h,0c1h,0c6h,04bh,0c0h,0c0h,0c7h,04bh,0c0h,0c0h,0c8h,04bh; tile 5Bh
	defb 027h,03ah,065h,0c5h,027h,03ah,065h,0cah,027h,03ah,065h,023h,027h,03ah,065h,01ah; tile 5Ch
	defb 0c0h,0c0h,0c9h,04bh,0cbh,0cbh,0cch,04bh,00fh,00eh,00fh,04bh,00dh,00ch,00dh,04bh; tile 5Dh
	defb 00fh,00eh,00fh,00eh,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,069h,06ah,06fh,00ch; tile 5Eh
	defb 00fh,00eh,00fh,04bh,00dh,00ch,00dh,04bh,00bh,00ah,00bh,04bh,00dh,00ch,00dh,04bh; tile 5Fh
	defb 04ah,00eh,00bh,079h,04ah,010h,00dh,01eh,04ah,00eh,00bh,00ah,04ah,010h,00dh,06eh; tile 60h
	defb 05ch,00ah,00bh,067h,04ah,014h,00dh,067h,04ah,00eh,00bh,067h,04ah,010h,00dh,067h; tile 61h
	defb 005h,03ah,065h,01ch,006h,03ah,065h,01ah,02bh,03ah,065h,01ch,027h,03ah,065h,01ah; tile 62h
	defb 04ah,00eh,00bh,067h,04ah,010h,00dh,067h,04ah,00eh,00bh,067h,0f1h,0f2h,0f2h,0f2h; tile 63h
	defb 027h,03ah,065h,01bh,027h,03ah,065h,01ah,027h,03ah,065h,01bh,027h,03ah,065h,01ah; tile 64h
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,069h,06ah,069h,06ah; tile 65h
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,069h,06ah,069h,06ah; tile 66h
	defb 04ah,00eh,00bh,067h,04ah,010h,00dh,067h,04ah,00eh,00bh,067h,04ah,010h,00dh,067h; tile 67h
	defb 04ah,00eh,00fh,00eh,04ah,010h,00dh,00ch,04ah,00eh,00bh,00ah,04ah,010h,00dh,06eh; tile 68h
	defb 00fh,00eh,00fh,03eh,00dh,00ch,00dh,067h,00bh,00ah,00bh,067h,06ch,032h,033h,072h; tile 69h
	defb 05eh,025h,001h,003h,05eh,024h,002h,004h,05eh,024h,002h,004h,05eh,024h,002h,004h; tile 6Ah
	defb 04ah,00eh,00bh,079h,04ah,010h,00dh,01eh,04ah,00eh,00bh,00ah,0f1h,0f2h,0f2h,0f2h; tile 6Bh
	defb 04ah,00eh,00bh,067h,04ah,010h,00dh,067h,04ah,00eh,00bh,067h,04ah,010h,00dh,067h; tile 6Ch
	defb 038h,02ch,02dh,037h,05fh,02eh,02fh,05dh,05eh,030h,031h,026h,05eh,024h,002h,004h; tile 6Dh
	defb 035h,025h,001h,001h,036h,024h,002h,002h,027h,024h,002h,002h,006h,002h,002h,009h; tile 6Eh
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,0f2h,0f2h,0f2h,0f2h; tile 6Fh
	defb 057h,0c3h,025h,001h,046h,0bch,024h,002h,05bh,0c4h,024h,002h,048h,0bdh,024h,002h; tile 70h
	defb 0f2h,0f2h,0fah,0fdh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 71h
	defb 0fdh,0fbh,0f2h,0f2h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 72h
	defb 0c0h,0c1h,0c1h,0c1h,0b4h,0b9h,0b9h,0b9h,0b5h,0b9h,0b9h,0b9h,0b6h,0bbh,0bbh,0bbh; tile 73h
	defb 03fh,0beh,025h,001h,040h,0bfh,024h,002h,05eh,024h,024h,002h,05eh,024h,002h,002h; tile 74h
	defb 005h,001h,001h,0c9h,006h,002h,002h,0cah,006h,002h,002h,0cbh,006h,002h,002h,0cch; tile 75h
	defb 0c1h,0c2h,0c1h,0c1h,0b9h,0bah,0b9h,0b9h,0b9h,0bah,0b9h,0b9h,0bbh,0bah,0bbh,0bbh; tile 76h
	defb 0c2h,0c1h,0c1h,0cdh,0bah,0b9h,0b9h,0ceh,0bah,0b9h,0b9h,0cfh,0bah,0bbh,0bbh,0d0h; tile 77h
	defb 0c2h,0c1h,0c1h,0c1h,0bah,0b9h,0b9h,0b9h,0bah,0b9h,0b9h,0b9h,0bah,0bbh,0d1h,0bbh; tile 78h
	defb 0c1h,0c1h,0c1h,0c1h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0d1h,0bbh,0d1h,0bbh; tile 79h
	defb 0b3h,025h,001h,001h,0b3h,024h,002h,002h,0b1h,024h,002h,002h,0b2h,024h,002h,002h; tile 7Ah
	defb 001h,001h,001h,0c8h,002h,002h,002h,0c8h,002h,002h,002h,0c6h,002h,002h,002h,0c7h; tile 7Bh
	defb 0b3h,025h,001h,003h,0b3h,024h,002h,004h,0b1h,024h,002h,004h,0f1h,0f2h,0f2h,0f2h; tile 7Ch
	defb 001h,001h,001h,0c8h,002h,002h,002h,0c8h,002h,002h,002h,0c6h,0f2h,0f2h,0f2h,0f3h; tile 7Dh
	defb 0b3h,025h,001h,0c5h,0b3h,024h,002h,0c8h,0b1h,024h,002h,0c8h,0f1h,0f2h,0f2h,0f2h; tile 7Eh
	defb 0d2h,001h,001h,003h,0b3h,02ah,002h,004h,0b3h,024h,002h,004h,0f2h,0f2h,0f2h,0f2h; tile 7Fh
	defb 001h,001h,001h,003h,002h,002h,002h,004h,02ah,002h,002h,004h,024h,002h,002h,004h; tile 80h
	defb 001h,001h,001h,0c8h,002h,002h,002h,0c8h,02ah,002h,002h,0c9h,024h,002h,002h,0cah; tile 81h
	defb 054h,025h,001h,001h,054h,024h,002h,002h,054h,024h,002h,002h,054h,024h,002h,002h; tile 82h
	defb 005h,001h,001h,028h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 83h
	defb 027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 84h
	defb 024h,024h,024h,0c8h,002h,002h,002h,0c8h,002h,002h,002h,0c6h,002h,002h,002h,0c7h; tile 85h
	defb 0c1h,0c1h,07eh,07fh,0b9h,0b9h,07ch,07dh,0b9h,0b9h,080h,080h,0bbh,0bbh,080h,080h; tile 86h
	defb 081h,0b0h,090h,08eh,027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h; tile 87h
	defb 096h,081h,082h,093h,0a8h,0a9h,097h,098h,091h,092h,09ah,09bh,082h,083h,09eh,0aeh; tile 88h
	defb 081h,08ch,08dh,082h,085h,086h,090h,091h,092h,093h,096h,089h,098h,097h,096h,099h; tile 89h
	defb 0b0h,0c0h,0c1h,0b1h,028h,0c0h,0c1h,026h,002h,0c0h,0c1h,026h,002h,0c0h,0c1h,026h; tile 8Ah
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h; tile 8Bh
	defb 086h,083h,09fh,084h,089h,0a3h,0a3h,088h,0abh,0a4h,0a4h,0aah,08ch,08dh,08ah,0a6h; tile 8Ch
	defb 088h,097h,096h,099h,09ah,09bh,087h,09ch,094h,080h,080h,095h,08eh,0c0h,0c1h,08fh; tile 8Dh
	defb 027h,001h,001h,03ah,027h,002h,002h,03ah,027h,002h,002h,03ah,027h,002h,002h,03ah; tile 8Eh
	defb 027h,001h,001h,03ah,027h,002h,002h,03ah,006h,002h,002h,03ah,006h,002h,002h,03ah; tile 8Fh
	defb 056h,056h,056h,056h,048h,044h,048h,048h,07ah,03dh,022h,00eh,075h,065h,01ah,00ch; tile 90h
	defb 056h,056h,057h,050h,048h,048h,048h,053h,00fh,00eh,00fh,04bh,00dh,00ch,00dh,04bh; tile 91h
	defb 03ah,065h,01ch,00ah,03ah,068h,077h,069h,042h,037h,037h,03bh,041h,05dh,05dh,039h; tile 92h
	defb 00bh,00ah,00bh,04bh,06fh,00ch,00dh,04bh,074h,019h,00bh,04bh,065h,01ah,00dh,04bh; tile 93h
	defb 028h,024h,024h,03ah,006h,002h,002h,03ah,02bh,002h,002h,03ah,027h,002h,002h,03ah; tile 94h
	defb 065h,01ch,00bh,04bh,065h,01ah,00dh,04bh,065h,01ch,00bh,04bh,065h,01ah,00dh,04bh; tile 95h
	defb 04ch,056h,056h,057h,04dh,046h,046h,046h,04eh,05bh,05bh,059h,04fh,048h,048h,048h; tile 96h
	defb 056h,057h,057h,056h,046h,046h,046h,046h,058h,05bh,05bh,059h,048h,048h,048h,048h; tile 97h
	defb 0dfh,0e0h,0e1h,0e1h,0e6h,0e7h,0e7h,0e7h,0e9h,0eah,0eah,0eah,0e3h,0e4h,0e4h,0e4h; tile 98h
	defb 0e2h,024h,024h,024h,0e8h,024h,002h,002h,0ebh,024h,002h,002h,0e5h,024h,002h,002h; tile 99h
	defb 0e2h,001h,001h,001h,0e8h,002h,002h,002h,0ebh,02ah,002h,002h,0e5h,024h,002h,002h; tile 9Ah
	defb 027h,024h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 9Bh
	defb 028h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 9Ch
	defb 05eh,025h,08fh,081h,05eh,024h,002h,028h,05eh,024h,002h,002h,0f2h,0f2h,0f2h,0f2h; tile 9Dh
	defb 080h,080h,081h,0b0h,024h,024h,024h,026h,002h,002h,002h,004h,0f2h,0f2h,0f2h,0f2h; tile 9Eh
	defb 027h,03ah,065h,01bh,027h,03ah,065h,01ah,006h,03ah,065h,01bh,0f2h,0f2h,0f2h,0f2h; tile 9Fh
	defb 005h,03ah,065h,01bh,006h,03ah,065h,01ah,006h,03ah,065h,01bh,006h,03ah,065h,01ah; tile A0h
	defb 037h,037h,037h,037h,05dh,05dh,05dh,05dh,024h,024h,024h,026h,002h,002h,002h,004h; tile A1h
	defb 00bh,00ah,00bh,04bh,00dh,00ch,00dh,04bh,00bh,00ah,00bh,04bh,0f2h,0f2h,0f2h,0f3h; tile A2h
	defb 00fh,00eh,00fh,00eh,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,069h,06ah,069h,06ah; tile A3h
	defb 060h,061h,062h,064h,065h,016h,017h,066h,065h,01bh,00bh,067h,065h,01ah,00dh,067h; tile A4h
	defb 065h,01bh,00bh,067h,065h,01ah,00dh,067h,065h,01bh,00bh,067h,065h,01ah,00dh,067h; tile A5h
	defb 073h,01ch,00bh,079h,017h,01dh,00dh,01eh,00bh,00ah,00bh,00ah,0fah,0fdh,0fdh,0fbh; tile A6h
	defb 043h,001h,001h,001h,05eh,02ah,002h,002h,05eh,024h,002h,002h,05eh,024h,002h,002h; tile A7h
	defb 05eh,025h,001h,001h,05eh,024h,002h,002h,05eh,024h,002h,002h,05eh,024h,002h,002h; tile A8h
	defb 024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile A9h
	defb 001h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,0fah,0fdh,0fdh,0fbh; tile AAh
	defb 0f1h,0f2h,0f2h,0f2h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile ABh
	defb 0f2h,0f2h,0f2h,0f3h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile ACh
	defb 054h,024h,024h,024h,054h,024h,002h,002h,054h,024h,002h,002h,054h,024h,002h,002h; tile ADh
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f6h,0f0h,0f0h,0f0h; tile AEh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h; tile AFh
	defb 0dfh,0e0h,0e1h,0e2h,0e6h,0e7h,0e7h,0e8h,0dfh,0e0h,0e1h,0e2h,0e6h,0e7h,0e7h,0e8h; tile B0h
	defb 0dfh,0e0h,0e1h,0e2h,0e6h,0e7h,0e7h,0e8h,0e9h,0eah,0eah,0ebh,0e3h,0e4h,0e4h,0e5h; tile B1h
	defb 027h,024h,024h,0c9h,006h,002h,002h,0cah,006h,002h,002h,0cbh,006h,002h,002h,0cch; tile B2h
	defb 065h,01bh,00bh,04bh,065h,01ah,00dh,04bh,065h,01bh,00bh,04bh,0f2h,0f2h,0f2h,0f2h; tile B3h
	defb 0d3h,0d4h,0d5h,0d6h,0d7h,0d0h,0d1h,0d8h,0d7h,0d0h,0d2h,0d8h,0d9h,0d0h,0d1h,0dah; tile B4h
	defb 0b3h,024h,024h,024h,0b3h,024h,002h,002h,0b1h,024h,002h,002h,0b2h,024h,002h,002h; tile B5h
	defb 037h,037h,037h,037h,05dh,05dh,05dh,05dh,027h,024h,024h,024h,006h,002h,002h,002h; tile B6h
	defb 038h,037h,037h,037h,05fh,05dh,05dh,05dh,05eh,024h,024h,024h,05eh,024h,002h,002h; tile B7h
; A829h. Tile set base. 136 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 87h.
tileset_zanzibar_1f_1:
	defb 0f1h,0f2h,0f2h,0f2h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile 00h
	defb 0f2h,0f2h,0f2h,0f2h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 01h
	defb 0f2h,0f2h,0f2h,0f3h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 02h
	defb 054h,025h,001h,078h,054h,024h,002h,03ah,054h,024h,002h,03ah,054h,024h,002h,03ah; tile 03h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile 04h
	defb 080h,080h,080h,0f8h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 05h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 06h
	defb 054h,025h,001h,03ah,054h,024h,002h,03ah,054h,024h,002h,03ah,054h,024h,002h,03ah; tile 07h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f6h,0f0h,0f0h,0f0h; tile 08h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h; tile 09h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f0h,0f0h,0f0h,0f7h; tile 0Ah
	defb 054h,025h,001h,042h,054h,024h,002h,041h,054h,024h,002h,028h,054h,024h,002h,002h; tile 0Bh
	defb 060h,061h,062h,061h,065h,016h,017h,018h,065h,01bh,00bh,00ah,068h,077h,069h,06ah; tile 0Ch
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,06fh,00ch,00dh,00ch; tile 0Dh
	defb 074h,019h,00bh,0a0h,065h,01ah,00dh,095h,065h,01bh,00bh,095h,065h,01ah,00dh,095h; tile 0Eh
	defb 054h,025h,001h,001h,054h,024h,002h,002h,054h,024h,002h,002h,054h,024h,002h,002h; tile 0Fh
	defb 060h,061h,062h,064h,065h,016h,017h,066h,065h,01bh,00bh,067h,065h,01ah,00dh,067h; tile 10h
	defb 073h,01ch,00bh,095h,017h,01dh,00dh,095h,00bh,00ah,00bh,095h,00dh,00ch,00dh,095h; tile 11h
	defb 037h,02ch,02dh,037h,05dh,02eh,02fh,090h,024h,030h,031h,026h,002h,002h,002h,004h; tile 12h
	defb 037h,037h,037h,03bh,090h,090h,05dh,039h,027h,024h,024h,03ah,006h,002h,002h,03ah; tile 13h
	defb 065h,01bh,00bh,00ah,065h,01ah,00dh,00ch,065h,01bh,00bh,00ah,076h,034h,033h,06dh; tile 14h
	defb 013h,00eh,00fh,00eh,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,069h,06ah,069h,06ah; tile 15h
	defb 065h,01ch,081h,083h,065h,01ah,084h,086h,065h,01ch,081h,083h,065h,01ah,084h,086h; tile 16h
	defb 0a5h,00ah,00bh,00ah,0aah,014h,00dh,00ch,0aah,00eh,00bh,00ah,0aah,010h,00dh,00ch; tile 17h
	defb 00bh,00ah,00bh,095h,00dh,00ch,00dh,095h,015h,00ah,00bh,095h,011h,00ch,00dh,095h; tile 18h
	defb 00fh,00ah,00bh,095h,011h,00ch,00dh,095h,00fh,00ah,00bh,095h,011h,00ch,00dh,095h; tile 19h
	defb 00fh,00ah,00bh,095h,00dh,00ch,00dh,095h,00bh,00ah,00bh,095h,00dh,00ch,00dh,095h; tile 1Ah
	defb 00fh,00ah,00bh,0a1h,00dh,00ch,00dh,091h,00bh,00ah,00bh,0a3h,06fh,00ch,00dh,0ach; tile 1Bh
	defb 0a9h,0abh,0abh,0a9h,094h,094h,094h,094h,096h,096h,096h,096h,0aeh,0afh,0aeh,0afh; tile 1Ch
	defb 0a9h,0abh,0abh,0a9h,094h,097h,098h,094h,096h,099h,09ah,096h,0aeh,0afh,0aeh,0afh; tile 1Dh
	defb 0d3h,0d4h,0d5h,0d6h,0d7h,0d0h,0d1h,0d8h,0d9h,0d0h,0d2h,0dah,0d9h,0d0h,0d1h,0dah; tile 1Eh
	defb 0a9h,0abh,0abh,0a2h,094h,097h,098h,092h,096h,099h,09ah,0a4h,0aeh,0afh,0aeh,093h; tile 1Fh
	defb 074h,019h,00bh,012h,065h,01ah,00dh,00ch,065h,01bh,00bh,00ah,068h,077h,069h,06ah; tile 20h
	defb 074h,019h,00bh,012h,065h,01ah,00dh,00ch,065h,01ch,00bh,00ah,065h,01ah,00dh,00ch; tile 21h
	defb 065h,01ch,00bh,00ah,065h,01ah,00dh,00ch,065h,01ch,00bh,00ah,068h,077h,069h,06ah; tile 22h
	defb 00bh,00ah,00bh,067h,00dh,00ch,00dh,067h,00bh,00ah,00bh,067h,069h,06ah,069h,06bh; tile 23h
	defb 00fh,00eh,00fh,00eh,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,00dh,00ch,00dh,06eh; tile 24h
	defb 087h,088h,088h,089h,084h,085h,085h,086h,00bh,00ah,00bh,00ah,069h,06ah,069h,06ah; tile 25h
	defb 00fh,00eh,00fh,00eh,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,06ch,032h,033h,06dh; tile 26h
	defb 0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h,0eah,0ebh,0ebh,0ech,0e4h,0e5h,0e5h,0e6h; tile 27h
	defb 038h,037h,037h,037h,05fh,05dh,05dh,05dh,05eh,024h,024h,026h,05eh,024h,002h,004h; tile 28h
	defb 035h,025h,001h,003h,036h,024h,002h,004h,024h,024h,002h,004h,002h,002h,002h,004h; tile 29h
	defb 037h,02ch,02dh,03bh,05dh,02eh,02fh,039h,027h,030h,031h,03ah,006h,002h,002h,03ah; tile 2Ah
	defb 0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h,0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h; tile 2Bh
	defb 00bh,00ah,00bh,067h,00dh,00ch,00dh,067h,00bh,00ah,00bh,067h,00dh,00ch,00dh,067h; tile 2Ch
	defb 062h,061h,062h,064h,017h,018h,017h,066h,00bh,00ah,00bh,067h,00dh,00ch,00dh,067h; tile 2Dh
	defb 035h,025h,001h,055h,036h,024h,002h,055h,024h,024h,002h,055h,002h,002h,002h,055h; tile 2Eh
	defb 013h,00eh,00fh,00eh,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 2Fh
	defb 060h,061h,062h,061h,065h,016h,017h,018h,065h,01bh,00bh,00ah,065h,01ah,00dh,00ch; tile 30h
	defb 00bh,00ah,00bh,0a1h,00dh,00ch,00dh,091h,00bh,00ah,00bh,0a3h,00dh,00ch,00dh,0ach; tile 31h
	defb 0a9h,0abh,0a9h,0a2h,094h,094h,094h,092h,096h,096h,096h,0a4h,0aeh,0afh,0aeh,093h; tile 32h
	defb 073h,01ch,00bh,00ah,017h,01dh,00dh,00ch,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 33h
	defb 065h,01bh,00bh,00ah,065h,01ah,00dh,00ch,065h,01bh,00bh,00ah,065h,01ah,00dh,00ch; tile 34h
	defb 00bh,00ah,00bh,012h,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 35h
	defb 00fh,00eh,00fh,095h,00dh,00ch,00dh,095h,00bh,00ah,00bh,095h,00dh,00ch,00dh,095h; tile 36h
	defb 056h,056h,056h,056h,046h,046h,046h,046h,05ah,05bh,05bh,059h,048h,048h,048h,048h; tile 37h
	defb 04ch,056h,056h,057h,04dh,046h,046h,046h,04eh,05bh,05bh,05ah,04fh,048h,048h,048h; tile 38h
	defb 056h,057h,057h,050h,046h,046h,046h,051h,05bh,05ah,05bh,052h,048h,048h,048h,053h; tile 39h
	defb 047h,047h,047h,047h,048h,048h,048h,048h,024h,024h,024h,026h,002h,002h,002h,004h; tile 3Ah
	defb 047h,047h,047h,047h,048h,048h,048h,048h,027h,024h,024h,024h,006h,002h,002h,002h; tile 3Bh
	defb 054h,047h,047h,047h,054h,048h,048h,048h,054h,024h,024h,024h,054h,024h,002h,002h; tile 3Ch
	defb 047h,047h,047h,055h,048h,048h,048h,055h,024h,024h,024h,055h,002h,002h,002h,055h; tile 3Dh
	defb 056h,057h,0d3h,0d4h,046h,046h,0d7h,0d0h,05bh,059h,0d9h,0d0h,048h,048h,0d9h,0d0h; tile 3Eh
	defb 0d5h,0d6h,057h,056h,0d1h,0d8h,046h,046h,0d2h,0dah,058h,05bh,0d1h,0dah,048h,048h; tile 3Fh
	defb 037h,037h,037h,037h,05dh,05dh,05dh,05dh,027h,024h,024h,024h,006h,002h,002h,002h; tile 40h
	defb 037h,037h,037h,037h,05dh,05dh,05dh,05dh,024h,024h,024h,026h,002h,002h,002h,004h; tile 41h
	defb 037h,037h,037h,037h,090h,090h,090h,090h,027h,024h,024h,024h,006h,002h,002h,002h; tile 42h
	defb 037h,037h,037h,037h,090h,090h,090h,090h,024h,024h,024h,026h,002h,002h,002h,004h; tile 43h
	defb 005h,001h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 44h
	defb 001h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 45h
	defb 005h,001h,001h,007h,006h,002h,002h,002h,006h,002h,008h,002h,006h,002h,002h,002h; tile 46h
	defb 028h,024h,024h,026h,002h,002h,009h,004h,002h,002h,002h,004h,008h,002h,002h,004h; tile 47h
	defb 005h,001h,001h,03ah,006h,002h,002h,03ah,02bh,002h,002h,03ah,027h,002h,002h,03ah; tile 48h
	defb 05eh,025h,001h,001h,05eh,024h,002h,002h,05eh,024h,002h,002h,05eh,024h,002h,002h; tile 49h
	defb 0e0h,0e1h,0e3h,055h,0e7h,0e8h,0e9h,055h,0eah,0ebh,0ech,055h,0e4h,0e5h,0e6h,055h; tile 4Ah
	defb 05eh,025h,001h,003h,05eh,024h,002h,004h,05eh,024h,002h,004h,05eh,024h,002h,004h; tile 4Bh
	defb 027h,001h,001h,042h,006h,002h,002h,041h,006h,002h,002h,028h,006h,002h,002h,002h; tile 4Ch
	defb 035h,025h,001h,001h,036h,024h,002h,002h,027h,024h,002h,002h,006h,002h,002h,002h; tile 4Dh
	defb 0aah,00eh,00bh,00ah,0aah,010h,00dh,00ch,0aah,00eh,00bh,00ah,0aah,010h,00dh,00ch; tile 4Eh
	defb 0a6h,00eh,00bh,00ah,0a7h,010h,00dh,00ch,0a8h,00eh,00bh,00ah,0adh,010h,00dh,00ch; tile 4Fh
	defb 043h,001h,001h,055h,05eh,02ah,002h,055h,05eh,024h,002h,055h,05eh,024h,002h,055h; tile 50h
	defb 0a5h,00ah,00bh,00ah,0aah,014h,00dh,00ch,0aah,00eh,00bh,00ah,0aah,010h,00dh,06eh; tile 51h
	defb 00bh,00ah,00bh,00ah,0c2h,0c1h,0c1h,0c6h,0c3h,0c0h,0c0h,0c7h,0c3h,0c0h,0c0h,0c8h; tile 52h
	defb 00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 53h
	defb 05eh,025h,001h,055h,05eh,024h,002h,055h,05eh,024h,002h,055h,05eh,024h,002h,055h; tile 54h
	defb 0aah,00eh,00bh,067h,0aah,010h,00dh,067h,0aah,00eh,00bh,067h,0aah,010h,00dh,067h; tile 55h
	defb 0c3h,0c0h,0c0h,0c9h,0cah,0cbh,0cbh,0cch,013h,00eh,00fh,00eh,00dh,00ch,00dh,00ch; tile 56h
	defb 00bh,00ah,00bh,067h,00dh,00ch,00dh,067h,015h,00ah,00bh,067h,011h,00ch,00dh,067h; tile 57h
	defb 081h,083h,00bh,067h,084h,086h,00dh,067h,081h,083h,00bh,067h,084h,086h,00dh,067h; tile 58h
	defb 0a6h,00eh,00bh,067h,0a7h,010h,00dh,067h,0a8h,00eh,00bh,067h,0adh,010h,00dh,067h; tile 59h
	defb 00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,00dh,00ch,00dh,06eh; tile 5Ah
	defb 00fh,00ah,00bh,067h,011h,00ch,00dh,067h,00fh,00ah,00bh,067h,011h,00ch,00dh,067h; tile 5Bh
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,06fh,00ch,00dh,00ch; tile 5Ch
	defb 00fh,00eh,00bh,067h,00dh,00ch,00dh,067h,00bh,00ah,00bh,067h,069h,06ah,069h,06bh; tile 5Dh
	defb 062h,061h,062h,061h,017h,018h,017h,018h,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 5Eh
	defb 00fh,00ah,00bh,067h,00dh,00ch,00dh,067h,00bh,00ah,00bh,067h,00dh,00ch,00dh,067h; tile 5Fh
	defb 00bh,00ah,00bh,079h,00dh,00ch,00dh,01eh,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 60h
	defb 00fh,00eh,00bh,00ah,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 61h
	defb 00fh,00eh,00fh,00eh,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 62h
	defb 073h,01ch,00bh,079h,017h,01dh,00dh,01eh,00bh,00ah,00bh,00ah,00dh,00ch,00dh,00ch; tile 63h
	defb 062h,061h,062h,061h,017h,018h,017h,018h,081h,082h,082h,083h,084h,085h,085h,086h; tile 64h
	defb 0a5h,00ah,00bh,079h,0aah,014h,00dh,01eh,0aah,00eh,00bh,00ah,0aah,010h,00dh,00ch; tile 65h
	defb 037h,037h,037h,03bh,05dh,05dh,05dh,039h,024h,024h,024h,03ah,002h,002h,002h,03ah; tile 66h
	defb 005h,001h,001h,078h,006h,002h,002h,03ah,006h,002h,002h,03ah,006h,002h,002h,03ah; tile 67h
	defb 001h,001h,001h,078h,002h,002h,002h,03ah,002h,002h,002h,03ah,002h,002h,002h,03ah; tile 68h
	defb 043h,001h,001h,003h,05eh,02ah,002h,004h,05eh,024h,002h,004h,05eh,024h,002h,004h; tile 69h
	defb 043h,001h,001h,001h,05eh,02ah,002h,002h,05eh,024h,002h,002h,05eh,024h,002h,002h; tile 6Ah
	defb 005h,001h,001h,042h,006h,002h,002h,041h,006h,002h,002h,028h,006h,002h,002h,002h; tile 6Bh
	defb 047h,047h,047h,07ah,048h,048h,048h,075h,027h,024h,024h,03ah,006h,002h,002h,03ah; tile 6Ch
	defb 03fh,047h,047h,047h,040h,048h,048h,048h,05eh,024h,024h,026h,05eh,024h,002h,004h; tile 6Dh
	defb 035h,025h,001h,001h,036h,024h,002h,002h,024h,024h,002h,002h,002h,002h,002h,002h; tile 6Eh
	defb 03dh,022h,00fh,03eh,065h,01ah,00dh,067h,065h,01ch,00bh,067h,076h,034h,033h,072h; tile 6Fh
	defb 037h,02ch,02dh,037h,05dh,02eh,02fh,05dh,024h,030h,031h,026h,002h,002h,002h,004h; tile 70h
	defb 03dh,022h,00fh,00eh,065h,01ah,00dh,00ch,065h,01ch,00bh,00ah,076h,034h,033h,06dh; tile 71h
	defb 00fh,00eh,00fh,00eh,00dh,00ch,00dh,00ch,00bh,00ah,00bh,00ah,069h,06ah,069h,06ah; tile 72h
	defb 00fh,00eh,00fh,03eh,00dh,00ch,00dh,067h,00bh,00ah,00bh,067h,069h,06ah,069h,06bh; tile 73h
	defb 056h,056h,057h,056h,046h,046h,046h,046h,058h,05bh,05bh,05ah,048h,048h,048h,048h; tile 74h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 75h
	defb 001h,001h,001h,055h,002h,002h,002h,055h,002h,002h,002h,055h,002h,002h,002h,055h; tile 76h
	defb 028h,024h,024h,055h,002h,002h,002h,055h,002h,002h,002h,055h,002h,002h,002h,055h; tile 77h
	defb 038h,037h,037h,037h,05fh,05dh,05dh,05dh,05eh,024h,024h,024h,05eh,024h,002h,002h; tile 78h
	defb 074h,019h,00bh,00ah,065h,01ah,00dh,00ch,065h,01ch,00bh,00ah,065h,01ah,00dh,00ch; tile 79h
	defb 001h,001h,001h,055h,002h,002h,002h,055h,002h,002h,002h,055h,002h,002h,002h,055h; tile 7Ah
	defb 054h,025h,001h,001h,054h,024h,002h,002h,054h,024h,002h,002h,054h,024h,002h,002h; tile 7Bh
	defb 054h,025h,001h,001h,054h,024h,002h,002h,054h,024h,002h,002h,0f1h,0f2h,0f2h,0f2h; tile 7Ch
	defb 001h,001h,001h,055h,002h,002h,002h,055h,002h,002h,002h,055h,0f2h,0f2h,0f2h,0f3h; tile 7Dh
	defb 001h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,0f3h,0fch,0fdh,0fdh; tile 7Eh
	defb 005h,001h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,0fdh,0fdh,0feh,0f1h; tile 7Fh
	defb 00fh,00eh,00fh,0a1h,00dh,00ch,00dh,091h,00bh,00ah,00bh,0a3h,06fh,00ch,00dh,0ach; tile 80h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f9h,080h,080h,080h; tile 81h
	defb 035h,025h,001h,001h,036h,024h,002h,002h,027h,024h,002h,002h,006h,002h,002h,002h; tile 82h
	defb 03fh,047h,047h,047h,040h,048h,048h,048h,05eh,024h,024h,024h,05eh,024h,002h,002h; tile 83h
	defb 054h,024h,024h,024h,054h,024h,002h,002h,054h,024h,002h,002h,054h,024h,002h,002h; tile 84h
	defb 024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 85h
	defb 027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 86h
	defb 024h,024h,024h,055h,002h,002h,002h,055h,002h,002h,002h,055h,002h,002h,002h,055h; tile 87h
; B0A9h. Tile set base. 49 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map).
tileset_zanzibar_1f_2:
	defb 0b3h,0dah,080h,080h,0b3h,0dah,080h,080h,0b3h,0b3h,080h,080h,0b3h,0dah,080h,080h; tile 00h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,094h,095h,0a7h,0e2h; tile 01h
	defb 080h,080h,080h,080h,092h,093h,093h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 02h
	defb 080h,09ch,09dh,080h,080h,09eh,09fh,0a7h,080h,09eh,09fh,080h,080h,09eh,09fh,0a7h; tile 03h
	defb 0b3h,0dah,080h,080h,0b3h,0b3h,098h,0a6h,0d6h,0b2h,0b4h,0b5h,0b6h,0b9h,0b7h,0a8h; tile 04h
	defb 094h,095h,080h,09ah,096h,097h,099h,099h,0cfh,0cfh,0cfh,0cfh,0aeh,0bch,0bdh,0dbh; tile 05h
	defb 09ah,09bh,0a7h,0e2h,099h,099h,099h,099h,0cfh,0cfh,0cfh,0cfh,0d8h,0adh,0bch,0bdh; tile 06h
	defb 080h,09eh,09fh,080h,099h,0a0h,0a1h,0a6h,0cfh,0cfh,0cfh,0cfh,0dbh,0d8h,0adh,0bch; tile 07h
	defb 0bah,0aah,0b8h,0a9h,0bbh,082h,082h,082h,0a8h,082h,081h,081h,0a8h,082h,081h,081h; tile 08h
	defb 0c0h,0ddh,0deh,0beh,0d4h,0dfh,0d9h,0e0h,0c1h,0c2h,0c3h,0e1h,0d0h,0abh,0abh,0abh; tile 09h
	defb 0dch,0bfh,0ddh,0deh,0d1h,0d7h,0dfh,0d9h,0c4h,0e4h,0c2h,0c3h,0abh,0abh,0abh,0abh; tile 0Ah
	defb 0beh,0dch,0bfh,0ddh,0e0h,0d1h,0d7h,0dfh,0e1h,0c4h,0e4h,0c2h,0abh,0abh,0abh,0abh; tile 0Bh
	defb 0a8h,082h,081h,081h,0a8h,082h,081h,081h,0a8h,082h,081h,081h,0a8h,082h,081h,081h; tile 0Ch
	defb 084h,082h,082h,082h,081h,081h,081h,081h,081h,081h,081h,081h,0aeh,0bch,0bdh,0dbh; tile 0Dh
	defb 082h,082h,082h,082h,081h,081h,081h,081h,081h,081h,081h,081h,0d8h,0adh,0bch,0bdh; tile 0Eh
	defb 082h,082h,082h,082h,081h,081h,081h,081h,081h,081h,081h,081h,0dbh,0d8h,0adh,0bch; tile 0Fh
	defb 080h,080h,080h,080h,0e2h,080h,080h,080h,080h,080h,080h,080h,0e2h,080h,080h,080h; tile 10h
	defb 080h,080h,0dah,0b3h,092h,093h,0dah,0b3h,092h,093h,0b3h,0b3h,092h,093h,0dah,0b3h; tile 11h
	defb 0a8h,082h,081h,081h,0a8h,082h,081h,081h,0a8h,082h,081h,081h,071h,072h,072h,072h; tile 12h
	defb 084h,082h,082h,082h,081h,081h,081h,081h,081h,081h,081h,081h,072h,072h,072h,072h; tile 13h
	defb 080h,080h,0a4h,0a4h,0a2h,0a3h,0a6h,0a6h,0cfh,0cfh,0cfh,0cfh,0bdh,0dbh,0d8h,0afh; tile 14h
	defb 080h,080h,0dah,0b3h,0a6h,0a6h,0b3h,0b3h,0b5h,0e3h,0b2h,0cah,0ach,0a8h,0b9h,0cbh; tile 15h
	defb 082h,082h,082h,082h,081h,081h,081h,081h,081h,081h,081h,081h,072h,072h,072h,072h; tile 16h
	defb 081h,081h,081h,0b0h,083h,081h,081h,0b0h,082h,081h,081h,0b0h,082h,081h,081h,0b0h; tile 17h
	defb 0deh,0beh,0dch,0c8h,0d9h,0e0h,0d1h,0d5h,0c3h,0e1h,0c4h,0ceh,0abh,0abh,0abh,0c9h; tile 18h
	defb 0aah,0a9h,0aah,0cch,082h,082h,082h,0cdh,082h,081h,081h,0b1h,082h,081h,081h,0b0h; tile 19h
	defb 082h,081h,081h,0b0h,081h,081h,081h,0b0h,081h,081h,081h,0b0h,072h,072h,072h,073h; tile 1Ah
	defb 082h,081h,081h,0b0h,081h,081h,081h,0b0h,081h,081h,081h,0b0h,081h,081h,081h,0b0h; tile 1Bh
	defb 082h,082h,082h,082h,081h,081h,081h,081h,081h,081h,081h,081h,0bdh,0dbh,0d8h,0afh; tile 1Ch
	defb 082h,082h,082h,082h,081h,081h,081h,081h,081h,081h,081h,081h,07ah,07dh,07dh,07bh; tile 1Dh
	defb 056h,056h,056h,056h,046h,046h,046h,046h,058h,05bh,05bh,059h,048h,048h,048h,048h; tile 1Eh
	defb 056h,056h,056h,050h,046h,046h,046h,051h,058h,05ah,05bh,052h,048h,048h,048h,053h; tile 1Fh
	defb 056h,057h,057h,056h,046h,046h,046h,046h,058h,05bh,05bh,05ah,048h,048h,048h,048h; tile 20h
	defb 056h,057h,057h,056h,046h,046h,046h,046h,05ah,05bh,05bh,059h,048h,048h,048h,048h; tile 21h
	defb 056h,057h,0e8h,0e9h,046h,046h,0ech,0e5h,058h,059h,0eeh,0e5h,048h,048h,0eeh,0e5h; tile 22h
	defb 0eah,0ebh,057h,056h,0e6h,0edh,046h,046h,0e7h,0efh,058h,059h,0e6h,0efh,048h,048h; tile 23h
	defb 054h,082h,082h,082h,054h,082h,081h,081h,054h,082h,081h,081h,054h,082h,081h,081h; tile 24h
	defb 082h,082h,082h,082h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h; tile 25h
	defb 082h,082h,082h,04bh,081h,081h,081h,04bh,081h,081h,081h,04bh,081h,081h,081h,04bh; tile 26h
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,0f2h,0f2h,0fah,0fdh; tile 27h
	defb 054h,082h,081h,081h,054h,082h,081h,081h,054h,082h,081h,081h,054h,082h,081h,081h; tile 28h
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h; tile 29h
	defb 081h,081h,081h,04bh,081h,081h,081h,04bh,081h,081h,081h,04bh,081h,081h,081h,04bh; tile 2Ah
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,0fdh,0fbh,0f2h,0f2h; tile 2Bh
	defb 054h,082h,081h,081h,054h,082h,081h,081h,054h,082h,081h,081h,0f1h,0f2h,0f2h,0f2h; tile 2Ch
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,0f2h,0f2h,0f2h,0f2h; tile 2Dh
	defb 081h,081h,081h,04bh,081h,081h,081h,04bh,081h,081h,081h,04bh,0f2h,0f2h,0f2h,0f3h; tile 2Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 2Fh
	defb 04ch,056h,056h,056h,04dh,046h,046h,046h,04eh,05bh,05ah,059h,04fh,048h,048h,048h; tile 30h
; B3B9h. Tile set base. 196 tiles of 16 bytes and 7 bytes after them up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 98h, so the tiles after that are not reached by those ids.
tileset_prison_b3_0:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 00h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile 01h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 02h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h; tile 03h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f6h,0f0h,0f0h,0f0h; tile 04h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f0h,0f0h,0f0h,0f7h; tile 05h
	defb 080h,080h,080h,0f8h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 06h
	defb 0f2h,0f2h,0f2h,0f2h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 07h
	defb 0c0h,0c1h,0c1h,0c2h,0b4h,0b9h,0b9h,0bah,0b5h,0b9h,0b9h,0bah,0b6h,0bbh,0bbh,0bah; tile 08h
	defb 0c2h,0c1h,0c1h,0cdh,0bah,0b9h,0b9h,0ceh,0bah,0b9h,0b9h,0cfh,0bah,0bbh,0bbh,0d0h; tile 09h
	defb 0c1h,0c1h,0c2h,0c1h,0b9h,0b9h,0bah,0b9h,0d1h,0d1h,0bah,0b9h,0bbh,0bbh,0bah,0bbh; tile 0Ah
	defb 0c1h,0c2h,0c1h,0c1h,0b9h,0bah,0b9h,0b9h,0b9h,0bah,0d1h,0d1h,0bbh,0bah,0bbh,0bbh; tile 0Bh
	defb 07ch,062h,063h,064h,07ch,071h,068h,060h,07ch,071h,068h,078h,07dh,073h,06ah,06bh; tile 0Ch
	defb 065h,066h,067h,07ch,061h,069h,072h,07ch,078h,069h,072h,07ch,06ch,06dh,074h,07dh; tile 0Dh
	defb 0c1h,0c2h,0d9h,0d4h,0b9h,0bah,0dbh,0d5h,0b9h,0bah,0dbh,0d5h,0bbh,0bah,0ddh,0d7h; tile 0Eh
	defb 0d4h,0dah,0c2h,0c1h,0d8h,0dch,0bah,0b9h,0d6h,0dch,0bah,0b9h,0d7h,0deh,0bah,0bbh; tile 0Fh
	defb 0b1h,024h,024h,026h,0b2h,024h,002h,004h,0b3h,025h,001h,003h,0b3h,024h,002h,004h; tile 10h
	defb 027h,024h,024h,0c6h,006h,002h,002h,0c7h,005h,001h,001h,0c8h,006h,002h,002h,0c8h; tile 11h
	defb 005h,001h,001h,003h,006h,002h,002h,004h,005h,001h,001h,003h,006h,002h,002h,004h; tile 12h
	defb 005h,001h,001h,003h,006h,002h,002h,004h,005h,001h,001h,003h,0f2h,0f2h,0f2h,0f2h; tile 13h
	defb 0b1h,025h,001h,003h,0b2h,024h,002h,004h,0b3h,025h,001h,003h,0b3h,024h,002h,004h; tile 14h
	defb 005h,001h,001h,0c6h,006h,002h,002h,0c7h,005h,001h,001h,0c8h,006h,002h,002h,0c8h; tile 15h
	defb 0c0h,0c2h,0d9h,0d4h,0b4h,0bah,0dbh,0d5h,0b5h,0bah,0dbh,0d5h,0b6h,0bah,0ddh,0d7h; tile 16h
	defb 0d4h,0dah,0c2h,0cdh,0d8h,0dch,0bah,0ceh,0d6h,0dch,0bah,0cfh,0d7h,0deh,0bah,0d0h; tile 17h
	defb 0b1h,025h,001h,003h,0b2h,024h,002h,004h,0b3h,025h,001h,003h,0f1h,0f2h,0f2h,0f2h; tile 18h
	defb 005h,001h,001h,0c6h,006h,002h,002h,0c7h,005h,001h,001h,0c8h,0f2h,0f2h,0f2h,0f3h; tile 19h
	defb 0b1h,051h,052h,054h,0b2h,053h,050h,055h,0b3h,053h,050h,055h,0b3h,053h,050h,055h; tile 1Ah
	defb 0b1h,057h,056h,058h,0b2h,024h,024h,026h,0b3h,025h,001h,003h,0b3h,024h,002h,004h; tile 1Bh
	defb 005h,001h,001h,003h,02bh,002h,002h,004h,027h,001h,001h,003h,027h,002h,002h,004h; tile 1Ch
	defb 027h,001h,001h,003h,027h,002h,002h,004h,005h,001h,001h,003h,006h,002h,002h,004h; tile 1Dh
	defb 027h,024h,024h,0c9h,006h,002h,002h,0cah,005h,001h,001h,0cbh,006h,002h,002h,0cch; tile 1Eh
	defb 005h,001h,001h,029h,006h,002h,002h,004h,005h,001h,001h,003h,006h,002h,002h,004h; tile 1Fh
	defb 0b3h,087h,088h,089h,0b2h,08ah,085h,086h,0b3h,087h,082h,083h,0b3h,08ah,085h,086h; tile 20h
	defb 087h,088h,088h,088h,084h,085h,085h,085h,081h,082h,082h,082h,084h,085h,085h,085h; tile 21h
	defb 088h,088h,088h,089h,085h,085h,085h,086h,082h,082h,082h,083h,085h,085h,085h,086h; tile 22h
	defb 087h,088h,089h,0c6h,084h,085h,086h,0c7h,081h,082h,083h,0c8h,084h,085h,086h,0c8h; tile 23h
	defb 0b1h,087h,082h,083h,0b2h,08ah,085h,086h,0b3h,087h,082h,083h,0b3h,08ah,085h,086h; tile 24h
	defb 081h,082h,082h,082h,084h,085h,085h,085h,081h,082h,082h,082h,084h,085h,085h,085h; tile 25h
	defb 082h,082h,082h,083h,085h,085h,085h,086h,082h,082h,082h,083h,085h,085h,085h,086h; tile 26h
	defb 081h,082h,083h,0c6h,084h,085h,086h,0c7h,081h,082h,083h,0c8h,084h,085h,086h,0c8h; tile 27h
	defb 0b1h,087h,082h,083h,0b2h,08ah,085h,086h,0b3h,087h,082h,083h,0f1h,0f2h,0f2h,0f2h; tile 28h
	defb 081h,082h,082h,082h,084h,085h,085h,085h,081h,082h,082h,082h,0f2h,0f2h,0f2h,0f2h; tile 29h
	defb 082h,082h,082h,083h,085h,085h,085h,086h,082h,082h,082h,083h,0f2h,0f2h,0f2h,0f2h; tile 2Ah
	defb 081h,082h,083h,0c6h,084h,085h,086h,0c7h,081h,082h,083h,0c8h,0f2h,0f2h,0f2h,0f3h; tile 2Bh
	defb 087h,082h,082h,088h,08ah,085h,085h,085h,087h,082h,082h,082h,08ah,085h,085h,085h; tile 2Ch
	defb 088h,088h,082h,083h,085h,085h,085h,086h,082h,082h,082h,083h,085h,085h,085h,086h; tile 2Dh
	defb 087h,088h,088h,088h,084h,085h,085h,085h,0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h; tile 2Eh
	defb 088h,088h,088h,089h,085h,085h,085h,086h,0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h; tile 2Fh
	defb 027h,024h,024h,026h,006h,002h,002h,004h,005h,001h,001h,003h,006h,002h,002h,004h; tile 30h
	defb 0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h,0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h; tile 31h
	defb 0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h,0eah,0ebh,0ebh,0ech,0e4h,0e5h,0e5h,0e6h; tile 32h
	defb 0eah,0ebh,0ebh,0ech,0e4h,0e5h,0e5h,0e6h,029h,024h,024h,026h,006h,002h,002h,004h; tile 33h
	defb 02bh,001h,001h,003h,027h,002h,002h,004h,027h,001h,001h,003h,006h,002h,002h,004h; tile 34h
	defb 026h,024h,024h,026h,027h,002h,002h,004h,027h,001h,001h,003h,027h,002h,002h,004h; tile 35h
	defb 0c1h,0c1h,0c1h,0c1h,0b9h,0b9h,0b9h,0b9h,0bbh,0d1h,0d1h,0bbh,0bbh,0bbh,0bbh,0bbh; tile 36h
	defb 087h,088h,088h,089h,084h,085h,085h,086h,081h,082h,082h,083h,0f2h,0f2h,0f2h,0f2h; tile 37h
	defb 081h,082h,083h,0c6h,084h,085h,086h,0c7h,081h,082h,083h,0c8h,084h,085h,086h,0c8h; tile 38h
	defb 081h,082h,083h,0c9h,084h,085h,086h,0cah,087h,082h,083h,0cbh,08ah,085h,086h,0cch; tile 39h
	defb 0c1h,0c1h,0c1h,0c2h,0b9h,0b9h,0b9h,0bah,0b9h,0d1h,0b9h,0bah,0bbh,0bbh,0bbh,0bah; tile 3Ah
	defb 0c2h,0c1h,0c1h,0c1h,0bah,0b9h,0b9h,0b9h,0bah,0b9h,0d1h,0b9h,0bah,0bbh,0bbh,0bbh; tile 3Bh
	defb 039h,03ah,03bh,03ch,035h,030h,030h,036h,035h,030h,030h,036h,006h,037h,038h,004h; tile 3Ch
	defb 031h,032h,033h,034h,035h,030h,030h,036h,005h,037h,038h,003h,006h,002h,002h,004h; tile 3Dh
	defb 031h,032h,033h,034h,035h,030h,030h,036h,035h,030h,030h,036h,006h,037h,038h,004h; tile 3Eh
	defb 081h,082h,082h,082h,084h,085h,085h,085h,081h,082h,082h,082h,0fah,0fdh,0fdh,0fbh; tile 3Fh
	defb 081h,082h,082h,082h,084h,085h,085h,085h,081h,082h,082h,082h,0f2h,0f2h,0fah,0fdh; tile 40h
	defb 088h,088h,088h,089h,085h,085h,085h,086h,082h,082h,082h,083h,0fdh,0fbh,0f2h,0f2h; tile 41h
	defb 087h,088h,088h,088h,084h,085h,085h,085h,081h,082h,082h,082h,0f2h,0f2h,0f2h,0f2h; tile 42h
	defb 088h,082h,082h,083h,085h,085h,085h,086h,082h,082h,082h,083h,0f2h,0f2h,0f2h,0f2h; tile 43h
	defb 082h,082h,082h,083h,085h,085h,085h,086h,082h,082h,082h,083h,0fah,0fdh,0fdh,0fbh; tile 44h
	defb 051h,052h,054h,003h,053h,050h,055h,026h,053h,050h,055h,026h,053h,050h,055h,026h; tile 45h
	defb 057h,056h,058h,026h,02dh,024h,024h,026h,005h,001h,001h,003h,006h,002h,002h,004h; tile 46h
	defb 0d9h,0d4h,0d4h,0dah,0dbh,0d5h,0d8h,0dch,0dbh,0d5h,0d6h,0dch,0ddh,0d7h,0d7h,0deh; tile 47h
	defb 027h,001h,001h,003h,027h,002h,002h,004h,027h,001h,001h,003h,027h,002h,002h,004h; tile 48h
	defb 0c1h,0c1h,0c1h,0c1h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h; tile 49h
	defb 005h,001h,001h,003h,006h,002h,002h,004h,027h,001h,001h,003h,027h,002h,002h,004h; tile 4Ah
	defb 0aah,087h,082h,083h,0abh,08ah,085h,086h,0ach,087h,082h,083h,0adh,08ah,085h,086h; tile 4Bh
	defb 0b3h,087h,082h,083h,0b3h,08ah,085h,086h,0b3h,087h,082h,083h,0b3h,08ah,085h,086h; tile 4Ch
	defb 005h,001h,001h,003h,006h,002h,002h,004h,005h,001h,001h,003h,0f3h,0fch,0fdh,0fdh; tile 4Dh
	defb 005h,001h,001h,003h,006h,002h,002h,004h,005h,001h,001h,003h,0fdh,0fdh,0feh,0f1h; tile 4Eh
	defb 082h,082h,082h,083h,085h,085h,085h,086h,082h,082h,082h,083h,0f1h,0f2h,0f2h,0f2h; tile 4Fh
	defb 081h,082h,082h,082h,084h,085h,085h,085h,081h,082h,082h,082h,084h,085h,085h,05ah; tile 50h
	defb 082h,082h,082h,083h,085h,085h,085h,086h,082h,082h,082h,083h,059h,085h,085h,086h; tile 51h
	defb 0eah,0ebh,0ebh,0ech,0e4h,0e5h,0e5h,0e6h,027h,024h,024h,026h,006h,002h,002h,004h; tile 52h
	defb 088h,082h,082h,083h,085h,085h,085h,086h,082h,082h,082h,083h,085h,085h,085h,086h; tile 53h
	defb 087h,082h,082h,082h,084h,085h,085h,085h,081h,082h,082h,082h,084h,085h,085h,085h; tile 54h
	defb 027h,001h,001h,003h,006h,002h,002h,004h,005h,001h,001h,003h,006h,002h,002h,004h; tile 55h
	defb 081h,082h,082h,082h,084h,085h,085h,085h,081h,082h,082h,082h,0f2h,0f2h,0f2h,0f3h; tile 56h
	defb 001h,007h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,002h,009h,002h,004h; tile 57h
	defb 005h,007h,001h,001h,006h,002h,002h,002h,006h,002h,002h,008h,006h,002h,009h,002h; tile 58h
	defb 006h,002h,002h,002h,006h,009h,002h,002h,006h,008h,002h,002h,006h,002h,009h,002h; tile 59h
	defb 0b1h,025h,001h,003h,0b2h,024h,002h,004h,0b3h,024h,002h,004h,0b3h,024h,008h,004h; tile 5Ah
	defb 002h,008h,008h,004h,002h,009h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 5Bh
	defb 0b1h,024h,024h,026h,0b2h,024h,002h,004h,0b3h,024h,002h,004h,0b3h,024h,002h,004h; tile 5Ch
	defb 027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,008h,008h,006h,009h,008h,009h; tile 5Dh
	defb 0b1h,024h,002h,004h,0b2h,024h,002h,004h,0b3h,024h,008h,004h,0b3h,024h,002h,004h; tile 5Eh
	defb 024h,024h,024h,026h,002h,002h,002h,004h,002h,008h,002h,004h,009h,002h,002h,004h; tile 5Fh
	defb 0b1h,025h,001h,003h,0b2h,024h,009h,004h,0b3h,024h,002h,004h,0f1h,0f2h,0f2h,0f2h; tile 60h
	defb 005h,007h,001h,001h,006h,002h,008h,002h,006h,002h,002h,002h,0f2h,0f2h,0f2h,0f2h; tile 61h
	defb 001h,007h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,0f2h,0f2h,0f2h,0f2h; tile 62h
	defb 005h,001h,001h,0c6h,006h,002h,002h,0c7h,006h,002h,002h,0c8h,0f2h,0f2h,0f2h,0f3h; tile 63h
	defb 0aah,025h,001h,0c9h,0abh,024h,002h,0cah,0ach,024h,002h,0cbh,0adh,024h,002h,0cch; tile 64h
	defb 0b1h,024h,002h,0c6h,0b2h,024h,002h,0c7h,0b3h,024h,008h,0c8h,0b3h,024h,002h,0c8h; tile 65h
	defb 027h,024h,024h,0c6h,006h,002h,002h,0c7h,006h,002h,002h,0c8h,006h,002h,002h,0c8h; tile 66h
	defb 005h,007h,001h,0c6h,006h,002h,002h,0c7h,006h,002h,002h,0c8h,006h,002h,002h,0c8h; tile 67h
	defb 0b1h,025h,001h,0c6h,0b2h,024h,002h,0c7h,0b3h,024h,008h,0c8h,0b3h,024h,002h,0c8h; tile 68h
	defb 0aah,025h,001h,0c6h,0abh,024h,002h,0c7h,0ach,024h,002h,0c8h,0adh,024h,009h,0c8h; tile 69h
	defb 0d2h,001h,007h,0c5h,0b3h,02ah,002h,0c8h,0b3h,024h,002h,0c8h,0b3h,024h,002h,0c8h; tile 6Ah
	defb 006h,002h,002h,0c6h,006h,002h,008h,0c7h,006h,009h,002h,0c8h,006h,002h,002h,0c8h; tile 6Bh
	defb 0b1h,025h,001h,0c6h,0b2h,024h,002h,0c7h,0b3h,024h,002h,0c8h,0fah,0fdh,0fdh,0fbh; tile 6Ch
	defb 0aah,024h,002h,0c9h,0abh,024h,002h,0cah,0ach,024h,002h,0cbh,0adh,024h,002h,0cch; tile 6Dh
	defb 0b1h,025h,001h,0c5h,0b2h,024h,002h,0c8h,0b3h,024h,002h,0c8h,0b3h,024h,008h,0c8h; tile 6Eh
	defb 0b1h,024h,002h,0c9h,0b2h,024h,008h,0cah,0b3h,024h,002h,0cbh,0b3h,024h,002h,0cch; tile 6Fh
	defb 027h,024h,002h,028h,006h,009h,002h,002h,006h,008h,002h,002h,006h,002h,009h,002h; tile 70h
	defb 0c0h,0c1h,0c1h,0c1h,0b4h,0b9h,0b9h,0b9h,0b5h,0d1h,0d1h,0d1h,0b6h,0bbh,0bbh,0bbh; tile 71h
	defb 0c1h,0c1h,0c1h,0cdh,0b9h,0b9h,0b9h,0ceh,0d1h,0d1h,0d1h,0cfh,0bbh,0bbh,0bbh,0d0h; tile 72h
	defb 0c1h,0c1h,0c1h,0c1h,0b9h,0b9h,0b9h,0b9h,0d1h,0d1h,0d1h,0d1h,0bbh,0bbh,0bbh,0bbh; tile 73h
	defb 0f1h,0f2h,0f2h,0f2h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile 74h
	defb 0f2h,0f2h,0f2h,0f3h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 75h
	defb 024h,025h,001h,029h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 76h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0a8h; tile 77h
	defb 0a9h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 78h
	defb 027h,024h,002h,0c6h,006h,002h,002h,0c7h,006h,002h,002h,0c8h,006h,002h,002h,0c8h; tile 79h
	defb 024h,024h,024h,0c6h,002h,002h,002h,0c7h,002h,002h,002h,0c8h,002h,002h,002h,0c8h; tile 7Ah
	defb 002h,002h,002h,0c6h,002h,002h,002h,0c7h,002h,002h,002h,0c8h,002h,002h,002h,0c8h; tile 7Bh
	defb 0b1h,025h,001h,029h,0b2h,024h,002h,004h,0b3h,024h,002h,004h,0b3h,024h,002h,004h; tile 7Ch
	defb 0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h; tile 7Dh
	defb 0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f6h,0f0h,0f0h,0f7h; tile 7Eh
	defb 0c0h,0c1h,0c1h,0cdh,0b4h,0b9h,0b9h,0ceh,0b5h,0d1h,0d1h,0cfh,0b6h,0bbh,0bbh,0d0h; tile 7Fh
	defb 024h,024h,002h,0c6h,002h,002h,002h,0c7h,002h,002h,002h,0c8h,002h,002h,002h,0c8h; tile 80h
	defb 0b1h,024h,024h,0c6h,0b2h,024h,002h,0c7h,0b3h,024h,002h,0c8h,0b3h,024h,002h,0c8h; tile 81h
	defb 0b1h,025h,001h,0c9h,0b2h,024h,002h,0cah,0b3h,024h,002h,0cbh,0b3h,024h,002h,0cch; tile 82h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f9h,080h,080h,080h; tile 83h
	defb 0b1h,024h,002h,028h,0b2h,024h,002h,002h,0b3h,024h,002h,002h,0b3h,024h,002h,002h; tile 84h
	defb 0b1h,024h,002h,029h,0b2h,024h,002h,004h,0b3h,024h,002h,004h,0b3h,024h,002h,004h; tile 85h
	defb 0d2h,001h,001h,0c6h,0b3h,02ah,002h,0c7h,0b3h,024h,002h,0c8h,0b3h,024h,002h,0c8h; tile 86h
	defb 0b1h,024h,024h,024h,0b2h,024h,002h,002h,0b3h,024h,002h,002h,0b3h,024h,002h,002h; tile 87h
	defb 0b1h,024h,002h,002h,0b2h,024h,002h,002h,0b3h,024h,002h,002h,0b3h,024h,002h,002h; tile 88h
	defb 0c1h,0c2h,0a6h,0a7h,0b9h,0bah,0a0h,0a1h,0d1h,0bah,0a0h,0a1h,0bbh,0bah,0a3h,0a2h; tile 89h
	defb 0a6h,0a7h,0c2h,0c1h,0a0h,0a1h,0bah,0aeh,0a0h,0a1h,0bah,0d1h,0a3h,0a2h,0bah,0bbh; tile 8Ah
	defb 0c2h,0c1h,0c1h,0cdh,0bah,0b9h,0b9h,0ceh,051h,052h,054h,0cfh,053h,050h,055h,0d0h; tile 8Bh
	defb 0c0h,0c1h,0c1h,0c2h,0b4h,0b9h,0b9h,0bah,0b5h,051h,052h,054h,0b6h,053h,050h,055h; tile 8Ch
	defb 0b1h,053h,050h,055h,0b2h,053h,050h,055h,0b3h,057h,056h,058h,0b3h,024h,024h,026h; tile 8Dh
	defb 005h,001h,001h,003h,006h,002h,002h,004h,005h,001h,001h,003h,0fah,0fdh,0fdh,0fbh; tile 8Eh
	defb 053h,050h,055h,0c6h,053h,050h,055h,0c7h,057h,056h,058h,0c8h,02dh,024h,024h,0c8h; tile 8Fh
	defb 027h,024h,024h,026h,006h,002h,002h,004h,031h,032h,033h,034h,035h,030h,030h,036h; tile 90h
	defb 005h,037h,038h,003h,006h,002h,002h,004h,005h,001h,001h,003h,0fah,0fdh,0fdh,0fbh; tile 91h
	defb 005h,001h,001h,0c6h,006h,002h,002h,0c7h,005h,001h,001h,0c8h,0f2h,0f2h,0f2h,0f2h; tile 92h
	defb 0b1h,025h,001h,003h,0b2h,024h,002h,004h,0b3h,025h,001h,003h,0f2h,0f2h,0f2h,0f2h; tile 93h
	defb 005h,037h,038h,003h,006h,002h,002h,004h,005h,001h,001h,003h,0f2h,0f2h,0f2h,0f2h; tile 94h
	defb 0f2h,0f2h,0fah,0fdh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 95h
	defb 0fdh,0fbh,0f2h,0f2h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 96h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0a9h,080h,080h,080h; tile 97h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f8h; tile 98h
	defb 006h,002h,001h,05fh,0c2h,080h,006h,0ffh,001h,001h,010h,06ch,02fh,006h,001h,001h; tile 99h
	defb 010h,06ch,04fh,006h,001h,001h,010h,06ch,06fh,006h,001h,001h,010h,06ch,08fh,006h; tile 9Ah
	defb 000h,000h,03fh,0a4h,02fh,006h,008h,001h,020h,084h,03fh,006h,008h,001h,020h,084h; tile 9Bh
	defb 07fh,006h,009h,001h,070h,0b3h,090h,006h,005h,000h,04fh,0b3h,070h,006h,00ah,000h; tile 9Ch
	defb 03fh,0a4h,070h,006h,015h,001h,060h,09fh,012h,006h,015h,001h,060h,09fh,069h,029h; tile 9Dh
	defb 00eh,001h,020h,05fh,0b2h,006h,00eh,001h,020h,05fh,00dh,006h,00dh,001h,020h,05fh; tile 9Eh
	defb 097h,025h,00fh,001h,020h,05fh,02bh,027h,014h,001h,040h,07fh,01bh,014h,013h,001h; tile 9Fh
	defb 040h,07fh,0a9h,01dh,013h,001h,020h,05fh,010h,007h,012h,001h,020h,05fh,0a3h,020h; tile A0h
	defb 012h,001h,020h,05fh,053h,009h,017h,001h,020h,05fh,030h,009h,017h,001h,060h,09fh; tile A1h
	defb 088h,038h,018h,001h,060h,09fh,01bh,015h,018h,001h,020h,05fh,05ch,01ch,016h,001h; tile A2h
	defb 020h,05fh,028h,011h,0ffh,005h,001h,059h,09bh,060h,008h,007h,001h,020h,059h,014h; tile A3h
	defb 006h,006h,001h,020h,059h,0a3h,007h,000h,001h,080h,0b9h,071h,035h,001h,001h,080h; tile A4h
	defb 0b9h,051h,035h,007h,001h,080h,0b9h,08ch,010h,006h,001h,080h,0b9h,087h,024h,000h; tile A5h
	defb 001h,020h,059h,091h,015h,001h,001h,020h,059h,031h,015h,004h,001h,080h,0b9h,03ch; tile A6h
	defb 024h,003h,001h,080h,0bbh,0ach,006h,0ffh,000h,001h,040h,083h,034h,006h,007h,000h; tile A7h
	defb 03fh,083h,08ch,006h,009h,000h,05fh,0a3h,02ch,006h,0ffh,005h,001h,020h,062h,08ch; tile A8h
	defb 005h,0ffh,039h,000h,000h,002h,05ah,060h,004h,038h,001h,001h,016h,052h,075h,006h; tile A9h
	defb 038h,000h,001h,016h,052h,04bh,006h,002h,000h,000h,077h,0bah,060h,036h,002h,000h; tile AAh
	defb 001h,037h,07ah,060h,036h,011h,000h,001h,020h,06bh,056h,030h,031h,000h,000h,03fh; tile ABh
	defb 079h,04fh,006h,031h,000h,000h,03fh,079h,06fh,006h,031h,000h,000h,07fh,0b9h,04fh; tile ACh
	defb 006h,031h,000h,000h,07fh,0b9h,06fh,006h,0ffh,001h,005h,027h,05ah,030h,070h,001h; tile ADh
	defb 006h,060h,07ah,000h,0a0h,001h,010h,020h,03ah,030h,0a0h,007h,009h,060h,078h,02ch; tile AEh
	defb 0b9h,007h,00ch,060h,078h,010h,099h,00ah,015h,060h,078h,010h,099h,00ah,00dh,020h; tile AFh
	defb 03ah,070h,0c0h,00ah,00eh,020h,03ah,000h,039h,00ah,00eh,020h,03ah,08ah,0c0h,00ah; tile B0h
	defb 00fh,020h,03ah,000h,059h,00ah,014h,040h,058h,000h,059h,00ah,013h,040h,058h,04bh; tile B1h
	defb 0c0h,00ah,013h,020h,030h,000h,019h,00ah,012h,020h,030h,04ch,0c0h,00ah,016h,020h; tile B2h
	defb 03ah,000h,053h,00ah,017h,020h,03ah,010h,050h,00ah,017h,060h,073h,06ch,0c0h,00ah; tile B3h
	defb 018h,060h,073h,000h,034h,00ah,018h,024h,03ch,03dh,07ah,0ffh,0a0h,081h,0a8h,081h; tile B4h
	defb 0a0h,089h,005h,001h,005h,001h,015h,001h,005h,011h,005h,001h,005h,001h,015h,001h; tile B5h
	defb 005h,011h,0a0h,081h,0a0h,081h,0a8h,081h,0a0h,089h,0a0h,081h,0a0h,081h,0a8h,081h; tile B6h
	defb 0a0h,089h,0a0h,081h,0a0h,083h,0a1h,085h,0a1h,08bh,083h,097h,087h,0efh,000h,000h; tile B7h
	defb 0ffh,000h,005h,081h,005h,041h,085h,0a1h,085h,0d1h,0c5h,0e9h,0e1h,0f7h,000h,000h; tile B8h
	defb 0ffh,000h,0f8h,0f0h,000h,09ch,0f8h,000h,0bch,098h,000h,0bch,09ch,000h,0bch,09ch; tile B9h
	defb 020h,0b4h,09ch,020h,0bch,094h,020h,0bch,094h,020h,0bch,094h,028h,0bch,094h,028h; tile BAh
	defb 0bch,094h,028h,0bch,094h,028h,0bch,094h,028h,0bch,094h,028h,0bch,094h,028h,0bch; tile BBh
	defb 094h,028h,0bch,0d4h,008h,09ch,0f4h,008h,0fch,0f4h,000h,0b4h,09ch,020h,0ach,08ch; tile BCh
	defb 000h,0a4h,084h,000h,0a0h,080h,000h,0a0h,080h,000h,0a0h,080h,000h,090h,0e0h,000h; tile BDh
	defb 088h,0f0h,000h,0c4h,0f8h,000h,0e2h,0fch,000h,0f1h,0feh,000h,0f8h,08fh,020h,08ch; tile BEh
	defb 087h,000h,087h,083h,000h,083h,0f1h,000h,081h,0f9h,000h,0a0h,08dh,000h,0a0h,087h; tile BFh
	defb 000h,0ach,083h,00ch,0ach,081h,000h,0a2h,08dh,000h,000h,000h,000h,000h,000h,000h; tile C0h
	defb 000h,000h,000h,0ffh,07fh,03fh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h; tile C1h
	defb 000h,000h,010h,010h,010h,010h,010h,010h,010h,010h,080h,080h,080h,080h,080h,080h; tile C2h
	defb 080h,080h,000h,000h,0ffh,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h; tile C3h
	defb 000h,000h,000h,000h,0e7h,0e7h,067h
