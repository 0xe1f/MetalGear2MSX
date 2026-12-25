; Banks 1Dh and 1Eh at 8000h and A000h. page_pair_1d maps them over banks 19h and 1Ah for the pagers whose gfx18_map byte is 2: pager_index 03h (Zanzibar 3F), 05h (Zanzibar B1), 06h (Zanzibar B2), and 0Ch to 10h (Tower floors 10, 20, and 30, the roof, and the stairs).
; The addresses in the tables of bank 18h (tile_set_lists, screen_lists) mean these banks for those pagers.

; 8000h. Screen record list for pager_index 03h (Zanzibar 3F). 21 records of 37 bytes: a first byte that indexes tile_sets_pager_03, then 36 tile ids in rows of 6.
screens_pager_03:
	defb 000h                      ; screen 00h
	defb 006h,01eh,026h,026h,026h,02bh
	defb 006h,01eh,027h,019h,019h,02ch
	defb 00ch,001h,002h,029h,025h,02ah
	defb 00eh,009h,00ah,01eh,026h,02bh
	defb 006h,014h,017h,01bh,027h,02ch
	defb 006h,01ch,01dh,01fh,056h,024h
	defb 000h                      ; screen 01h
	defb 02dh,02eh,02fh,030h,031h,032h
	defb 018h,019h,019h,019h,019h,019h
	defb 01eh,072h,072h,072h,072h,072h
	defb 033h,035h,034h,035h,034h,035h
	defb 018h,019h,019h,019h,019h,019h
	defb 055h,056h,037h,038h,037h,038h
	defb 000h                      ; screen 02h
	defb 01bh,03bh,02bh,01eh,072h,023h
	defb 06ah,027h,02ch,01eh,072h,023h
	defb 072h,072h,023h,01eh,025h,02ah
	defb 034h,035h,036h,01bh,026h,02bh
	defb 019h,019h,019h,06ah,027h,02ch
	defb 056h,037h,038h,05ch,001h,001h
	defb 000h                      ; screen 03h
	defb 01eh,023h,008h,00ah,05fh,004h
	defb 01eh,00bh,04eh,04ch,074h,004h
	defb 01eh,071h,019h,019h,073h,008h
	defb 002h,029h,072h,072h,00bh,04dh
	defb 006h,01eh,072h,072h,071h,019h
	defb 00ch,001h,001h,001h,001h,001h
	defb 000h                      ; screen 04h
	defb 006h,05fh,008h,00ah,01eh,023h
	defb 006h,075h,076h,077h,01bh,023h
	defb 00ah,070h,019h,019h,06ah,023h
	defb 04ah,01bh,072h,072h,00fh,000h
	defb 019h,06ah,072h,072h,023h,004h
	defb 001h,001h,001h,001h,001h,00dh
	defb 000h                      ; screen 05h
	defb 006h,014h,013h,015h,016h,004h
	defb 006h,018h,019h,019h,01ah,008h
	defb 006h,01eh,025h,025h,021h,020h
	defb 006h,01eh,026h,026h,022h,01ah
	defb 006h,01eh,027h,019h,028h,023h
	defb 006h,01eh,025h,025h,025h,02ah
	defb 000h                      ; screen 06h
	defb 02dh,02eh,013h,02fh,02eh,03ch
	defb 018h,019h,019h,019h,019h,01ah
	defb 01eh,03eh,03fh,03fh,041h,023h
	defb 01eh,040h,072h,072h,03dh,023h
	defb 01eh,042h,043h,043h,044h,023h
	defb 055h,056h,056h,056h,056h,024h
	defb 000h                      ; screen 07h
	defb 008h,009h,009h,009h,009h,00ah
	defb 04fh,013h,03ch,050h,013h,054h
	defb 018h,019h,01ah,018h,019h,01ah
	defb 01eh,039h,02ah,01eh,025h,02ah
	defb 01eh,03ah,02bh,01eh,026h,02bh
	defb 01eh,03ah,02bh,01eh,027h,02ch
	defb 000h                      ; screen 08h
	defb 006h,058h,090h,059h,090h,059h
	defb 006h,018h,019h,019h,019h,019h
	defb 006h,066h,000h,002h,061h,000h
	defb 00ah,05fh,008h,00ah,05fh,008h
	defb 05bh,069h,076h,077h,069h,04dh
	defb 018h,06ch,012h,063h,06dh,012h
	defb 000h                      ; screen 09h
	defb 059h,013h,090h,090h,013h,05ah
	defb 019h,019h,019h,019h,019h,01ah
	defb 002h,061h,000h,002h,029h,023h
	defb 00ah,05fh,008h,00ah,01eh,023h
	defb 04ah,069h,076h,077h,01bh,023h
	defb 063h,06dh,012h,063h,06eh,023h
	defb 001h                      ; screen 0Ah
	defb 000h,001h,001h,001h,026h,003h
	defb 004h,005h,006h,005h,006h,007h
	defb 025h,010h,011h,011h,012h,022h
	defb 020h,014h,015h,015h,016h,023h
	defb 021h,01ch,01dh,01ah,01bh,00ch
	defb 008h,009h,02bh,009h,00ah,00bh
	defb 000h                      ; screen 0Bh
	defb 01eh,072h,023h,004h,005h,006h
	defb 01eh,072h,023h,008h,009h,00ah
	defb 049h,07fh,084h,085h,013h,08fh
	defb 01eh,027h,07dh,019h,019h,01ah
	defb 049h,07fh,07eh,07fh,07eh,047h
	defb 055h,06fh,096h,06fh,080h,024h
	defb 000h                      ; screen 0Ch
	defb 001h,002h,08eh,013h,08fh,000h
	defb 005h,006h,018h,019h,01ah,004h
	defb 005h,00ch,002h,061h,000h,00dh
	defb 005h,00eh,00ah,05fh,008h,009h
	defb 005h,006h,08eh,069h,085h,08fh
	defb 005h,099h,09ah,08ch,045h,010h
	defb 000h                      ; screen 0Dh
	defb 08eh,013h,08fh,08eh,013h,08fh
	defb 018h,019h,01ah,018h,019h,01ah
	defb 01eh,025h,02ah,01eh,072h,023h
	defb 01eh,026h,02bh,01eh,072h,023h
	defb 01eh,027h,02ch,01eh,072h,023h
	defb 055h,091h,024h,055h,091h,024h
	defb 000h                      ; screen 0Eh
	defb 08eh,013h,08fh,01eh,026h,02bh
	defb 018h,019h,01ah,01eh,027h,02ch
	defb 01eh,039h,02ah,01eh,025h,02ah
	defb 01eh,03bh,02bh,01eh,026h,02bh
	defb 01eh,027h,02ch,01eh,027h,02ch
	defb 055h,056h,024h,055h,091h,024h
	defb 000h                      ; screen 0Fh
	defb 078h,079h,07ah,069h,086h,004h
	defb 018h,019h,019h,05dh,01ah,004h
	defb 049h,07fh,07eh,07fh,048h,004h
	defb 01eh,027h,007h,027h,02ch,004h
	defb 049h,07fh,07eh,07fh,048h,004h
	defb 01eh,027h,065h,083h,003h,004h
	defb 000h                      ; screen 10h
	defb 08eh,059h,090h,090h,059h,08fh
	defb 018h,019h,019h,019h,019h,01ah
	defb 01eh,072h,00fh,000h,001h,001h
	defb 01eh,072h,023h,008h,009h,009h
	defb 01eh,072h,00bh,04dh,059h,097h
	defb 055h,056h,011h,045h,01dh,087h
	defb 000h                      ; screen 11h
	defb 008h,009h,009h,009h,009h,00ah
	defb 08eh,092h,08fh,08eh,090h,08fh
	defb 018h,098h,093h,018h,019h,01ah
	defb 01eh,053h,051h,01eh,072h,023h
	defb 01eh,072h,023h,01eh,072h,023h
	defb 055h,091h,024h,055h,091h,024h
	defb 000h                      ; screen 12h
	defb 08eh,092h,08fh,08eh,090h,08fh
	defb 018h,03ah,093h,018h,019h,01ah
	defb 01eh,053h,051h,01eh,025h,02ah
	defb 01eh,072h,023h,01eh,026h,02bh
	defb 01eh,072h,023h,01eh,027h,02ch
	defb 055h,091h,024h,01eh,025h,02ah
	defb 000h                      ; screen 13h
	defb 004h,006h,078h,088h,089h,057h
	defb 008h,00ah,018h,08ah,08bh,019h
	defb 078h,07ah,01bh,08dh,019h,072h
	defb 018h,019h,06ah,072h,072h,072h
	defb 000h,002h,029h,072h,00fh,000h
	defb 004h,00ch,002h,061h,000h,00dh
	defb 000h                      ; screen 14h
	defb 057h,079h,057h,079h,07bh,004h
	defb 019h,019h,019h,019h,01ah,004h
	defb 072h,07fh,07eh,07fh,048h,004h
	defb 072h,027h,007h,027h,02ch,004h
	defb 046h,07fh,07eh,07fh,048h,004h
	defb 055h,06fh,080h,06fh,003h,004h
; 8309h. Screen record list for pager_index 05h (Zanzibar B1). 9 records of 37 bytes: a first byte that indexes tile_sets_pager_05, then 36 tile ids in rows of 6.
screens_pager_05:
	defb 000h                      ; screen 00h
	defb 040h,018h,035h,019h,041h,013h
	defb 008h,01eh,021h,01dh,007h,01ah
	defb 040h,044h,00fh,017h,041h,013h
	defb 002h,014h,003h,015h,00bh,01ah
	defb 036h,013h,007h,043h,034h,019h
	defb 010h,011h,00eh,012h,02ch,011h
	defb 000h                      ; screen 01h
	defb 045h,00bh,03bh,03dh,057h,034h
	defb 046h,034h,047h,020h,021h,020h
	defb 01eh,021h,01fh,023h,048h,009h
	defb 026h,048h,009h,024h,03ch,03dh
	defb 043h,03ch,03dh,025h,020h,021h
	defb 012h,02ch,02ch,022h,00ch,00dh
	defb 000h                      ; screen 02h
	defb 019h,000h,002h,043h,03ch,04dh
	defb 04ah,034h,057h,04ch,020h,028h
	defb 02eh,021h,020h,04bh,048h,00ah
	defb 026h,048h,009h,024h,039h,03ah
	defb 04ah,03ch,03dh,025h,021h,028h
	defb 049h,02ch,02ch,022h,00ch,005h
	defb 000h                      ; screen 03h
	defb 036h,018h,057h,019h,041h,013h
	defb 047h,01ch,021h,01dh,00bh,01ah
	defb 009h,02ah,003h,024h,034h,019h
	defb 038h,019h,007h,01eh,021h,01dh
	defb 047h,01dh,041h,026h,003h,015h
	defb 04eh,04fh,007h,01ah,007h,01ah
	defb 001h                      ; screen 04h
	defb 000h,001h,001h,001h,001h,002h
	defb 004h,005h,006h,005h,006h,00dh
	defb 025h,010h,011h,011h,012h,022h
	defb 020h,014h,015h,015h,016h,023h
	defb 021h,018h,019h,01eh,01fh,00ch
	defb 008h,009h,028h,029h,00ah,00bh
	defb 000h                      ; screen 05h
	defb 043h,03ch,03dh,018h,035h,037h
	defb 01eh,021h,020h,01ch,021h,028h
	defb 016h,00fh,023h,048h,009h,015h
	defb 00ah,009h,024h,03ch,03dh,019h
	defb 038h,057h,025h,021h,021h,01dh
	defb 050h,053h,051h,052h,048h,00ah
	defb 000h                      ; screen 06h
	defb 006h,038h,034h,037h,003h,045h
	defb 008h,01bh,020h,028h,007h,02bh
	defb 040h,026h,003h,015h,041h,013h
	defb 008h,01ah,007h,01ah,007h,01ah
	defb 040h,013h,041h,013h,041h,013h
	defb 002h,01ah,00bh,01ah,007h,01ah
	defb 000h                      ; screen 07h
	defb 036h,057h,034h,057h,057h,037h
	defb 01bh,021h,021h,020h,020h,028h
	defb 005h,006h,032h,023h,030h,031h
	defb 001h,002h,016h,017h,000h,001h
	defb 03eh,03fh,044h,054h,057h,037h
	defb 010h,02ch,02dh,033h,058h,02fh
	defb 000h                      ; screen 08h
	defb 038h,057h,037h,000h,002h,045h
	defb 01bh,021h,055h,03ch,03dh,056h
	defb 00ah,009h,02eh,021h,020h,01dh
	defb 038h,057h,044h,00fh,00fh,017h
	defb 01bh,021h,01fh,00fh,00fh,017h
	defb 026h,048h,009h,02ah,048h,00ah
; 8456h. Screen record list for pager_index 06h (Zanzibar B2). 36 records of 37 bytes: a first byte that indexes tile_sets_pager_06, then 36 tile ids in rows of 6.
screens_pager_06:
	defb 001h                      ; screen 00h
	defb 054h,051h,056h,057h,05ch,084h
	defb 050h,055h,052h,053h,05dh,086h
	defb 054h,051h,056h,057h,05eh,0a9h
	defb 050h,055h,052h,053h,036h,072h
	defb 054h,051h,056h,057h,071h,070h
	defb 058h,059h,05ah,05bh,075h,074h
	defb 001h                      ; screen 01h
	defb 005h,005h,006h,078h,021h,047h
	defb 009h,009h,00ah,079h,025h,022h
	defb 04dh,04eh,04dh,09ch,021h,01ah
	defb 073h,072h,073h,072h,035h,072h
	defb 071h,070h,071h,070h,071h,070h
	defb 075h,074h,075h,074h,075h,074h
	defb 001h                      ; screen 02h
	defb 04dh,0c2h,04dh,00fh,04dh,04eh
	defb 088h,023h,016h,081h,083h,082h
	defb 07fh,021h,01ah,01dh,01ch,01eh
	defb 072h,035h,072h,073h,072h,073h
	defb 071h,070h,071h,070h,071h,070h
	defb 075h,074h,075h,074h,075h,074h
	defb 001h                      ; screen 03h
	defb 043h,021h,095h,021h,014h,015h
	defb 08ah,025h,090h,025h,018h,010h
	defb 07fh,021h,094h,021h,01ah,01dh
	defb 072h,035h,073h,035h,072h,072h
	defb 071h,070h,071h,070h,071h,070h
	defb 075h,074h,075h,074h,075h,074h
	defb 001h                      ; screen 04h
	defb 017h,06eh,064h,065h,066h,067h
	defb 01bh,06fh,060h,061h,062h,063h
	defb 07fh,06ch,064h,065h,066h,067h
	defb 072h,032h,060h,061h,062h,063h
	defb 071h,070h,064h,065h,066h,067h
	defb 075h,074h,068h,069h,06ah,06bh
	defb 001h                      ; screen 05h
	defb 054h,055h,056h,057h,05ch,084h
	defb 050h,051h,052h,053h,05dh,085h
	defb 054h,055h,056h,057h,05eh,084h
	defb 050h,051h,056h,053h,05dh,085h
	defb 054h,055h,052h,057h,05eh,084h
	defb 050h,051h,052h,053h,05fh,085h
	defb 001h                      ; screen 06h
	defb 005h,005h,006h,078h,021h,07ch
	defb 005h,005h,006h,079h,025h,07dh
	defb 005h,005h,006h,078h,021h,07eh
	defb 005h,005h,006h,079h,025h,07dh
	defb 005h,005h,006h,078h,021h,07ch
	defb 005h,005h,006h,079h,02ch,07dh
	defb 002h                      ; screen 07h
	defb 000h,001h,001h,026h,001h,003h
	defb 004h,005h,006h,005h,006h,007h
	defb 025h,010h,011h,011h,012h,022h
	defb 020h,014h,015h,015h,016h,023h
	defb 021h,018h,019h,01eh,01fh,00ch
	defb 008h,009h,00ah,027h,00ah,00bh
	defb 001h                      ; screen 08h
	defb 078h,021h,095h,021h,018h,010h
	defb 079h,02ch,090h,02ch,0c1h,015h
	defb 078h,021h,095h,021h,014h,015h
	defb 079h,025h,090h,025h,018h,010h
	defb 078h,021h,095h,021h,014h,0c0h
	defb 079h,02ch,090h,02ch,018h,010h
	defb 001h                      ; screen 09h
	defb 017h,06dh,064h,065h,066h,067h
	defb 01bh,06eh,060h,061h,062h,063h
	defb 01bh,06fh,064h,065h,066h,067h
	defb 017h,06ch,060h,061h,062h,063h
	defb 01bh,06dh,064h,065h,066h,067h
	defb 017h,06eh,060h,061h,062h,063h
	defb 001h                      ; screen 0Ah
	defb 050h,051h,056h,053h,05eh,085h
	defb 054h,055h,056h,057h,05fh,084h
	defb 050h,051h,052h,053h,05ch,085h
	defb 054h,055h,052h,057h,05dh,084h
	defb 050h,051h,056h,053h,05eh,085h
	defb 054h,055h,052h,057h,05fh,084h
	defb 001h                      ; screen 0Bh
	defb 005h,005h,005h,005h,005h,005h
	defb 005h,00ch,009h,009h,009h,009h
	defb 005h,006h,049h,04fh,04dh,04fh
	defb 005h,006h,028h,029h,0bfh,09ah
	defb 005h,00dh,002h,042h,03ah,072h
	defb 005h,005h,006h,079h,031h,0c4h
	defb 001h                      ; screen 0Ch
	defb 005h,005h,005h,005h,005h,006h
	defb 009h,009h,009h,009h,009h,00ah
	defb 04dh,04eh,04dh,04eh,04dh,04bh
	defb 09ah,09eh,09bh,09eh,0bfh,045h
	defb 073h,072h,026h,072h,03eh,07eh
	defb 0b0h,0b1h,0b0h,024h,0b1h,0b3h
	defb 001h                      ; screen 0Dh
	defb 049h,04eh,0b5h,0b6h,04fh,04bh
	defb 076h,0bfh,09eh,0bfh,09eh,0b4h
	defb 078h,03ah,073h,072h,073h,072h
	defb 079h,030h,091h,092h,092h,092h
	defb 078h,021h,090h,03ah,072h,073h
	defb 079h,02ch,095h,030h,019h,011h
	defb 001h                      ; screen 0Eh
	defb 04ch,06dh,060h,061h,062h,063h
	defb 041h,06eh,064h,065h,066h,067h
	defb 073h,032h,060h,061h,062h,063h
	defb 099h,033h,064h,065h,066h,067h
	defb 072h,032h,060h,061h,062h,063h
	defb 013h,033h,064h,065h,066h,067h
	defb 001h                      ; screen 0Fh
	defb 054h,055h,056h,057h,05ch,084h
	defb 050h,051h,052h,053h,05dh,085h
	defb 054h,055h,056h,057h,05eh,084h
	defb 050h,051h,056h,053h,05dh,085h
	defb 054h,055h,052h,057h,05eh,084h
	defb 050h,051h,052h,053h,05fh,085h
	defb 000h                      ; screen 10h
	defb 000h,001h,001h,001h,001h,002h
	defb 004h,005h,006h,007h,010h,011h
	defb 008h,009h,00ah,00bh,014h,015h
	defb 00ch,00dh,00eh,00fh,018h,019h
	defb 012h,013h,01ah,01bh,00fh,003h
	defb 016h,017h,01eh,01fh,01ch,01dh
	defb 001h                      ; screen 11h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06eh,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 001h                      ; screen 12h
	defb 054h,055h,056h,057h,05ch,084h
	defb 050h,051h,052h,053h,05dh,085h
	defb 054h,055h,056h,057h,05eh,084h
	defb 050h,051h,056h,053h,05dh,085h
	defb 054h,055h,052h,057h,05eh,084h
	defb 050h,051h,052h,053h,05fh,085h
	defb 001h                      ; screen 13h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 001h                      ; screen 14h
	defb 054h,055h,056h,057h,05ch,084h
	defb 050h,051h,052h,053h,05dh,085h
	defb 054h,055h,056h,057h,05eh,084h
	defb 050h,051h,056h,053h,05dh,085h
	defb 054h,055h,052h,057h,05eh,084h
	defb 050h,051h,052h,053h,05fh,085h
	defb 001h                      ; screen 15h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 001h                      ; screen 16h
	defb 054h,055h,056h,057h,05ch,084h
	defb 050h,051h,052h,053h,05dh,085h
	defb 054h,055h,056h,057h,05eh,084h
	defb 050h,051h,056h,053h,05dh,085h
	defb 054h,055h,052h,057h,05eh,084h
	defb 050h,051h,052h,053h,05fh,085h
	defb 001h                      ; screen 17h
	defb 048h,06eh,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06eh,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06eh,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 001h                      ; screen 18h
	defb 054h,055h,056h,057h,05ch,084h
	defb 050h,051h,052h,053h,05dh,085h
	defb 054h,055h,056h,057h,05eh,084h
	defb 050h,051h,056h,053h,05dh,085h
	defb 054h,055h,052h,057h,05eh,084h
	defb 050h,051h,052h,053h,05fh,085h
	defb 001h                      ; screen 19h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06eh,064h,065h,066h,067h
	defb 09dh,06fh,060h,061h,062h,063h
	defb 048h,06eh,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 001h                      ; screen 1Ah
	defb 054h,055h,056h,057h,05ch,084h
	defb 050h,051h,052h,053h,05dh,085h
	defb 054h,055h,056h,057h,05eh,084h
	defb 050h,051h,056h,053h,05dh,085h
	defb 054h,055h,052h,057h,05eh,084h
	defb 050h,051h,052h,053h,05fh,085h
	defb 001h                      ; screen 1Bh
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06fh,060h,061h,062h,063h
	defb 048h,06eh,064h,065h,066h,067h
	defb 09dh,06dh,060h,061h,062h,063h
	defb 048h,06ch,064h,065h,066h,067h
	defb 09dh,06fh,060h,061h,062h,063h
	defb 001h                      ; screen 1Ch
	defb 040h,09ch,02ch,014h,015h,0a4h
	defb 098h,026h,039h,018h,010h,046h
	defb 097h,070h,05fh,01ah,01dh,02ah
	defb 0b9h,070h,036h,026h,072h,073h
	defb 097h,070h,03bh,0b7h,0b8h,0b8h
	defb 007h,00bh,0b2h,093h,096h,0bch
	defb 001h                      ; screen 1Dh
	defb 009h,009h,009h,009h,009h,009h
	defb 04dh,00fh,04eh,04dh,00fh,04eh
	defb 0bfh,09ah,09eh,0bfh,09ah,09eh
	defb 072h,073h,072h,073h,072h,073h
	defb 0b8h,0b8h,0b8h,0b8h,0bbh,037h
	defb 0bdh,0beh,0beh,0bdh,0bdh,0bah
	defb 001h                      ; screen 1Eh
	defb 0a1h,010h,015h,017h,02ch,047h
	defb 0a0h,015h,0c0h,01bh,02ch,0a8h
	defb 02bh,01eh,01fh,07fh,03dh,072h
	defb 073h,072h,026h,072h,032h,060h
	defb 070h,071h,070h,03bh,0b7h,0b8h
	defb 074h,075h,074h,08fh,0bdh,0bdh
	defb 001h                      ; screen 1Fh
	defb 04fh,04dh,04eh,04dh,0c2h,04dh
	defb 09ah,0bfh,09eh,012h,023h,020h
	defb 072h,026h,072h,073h,035h,073h
	defb 070h,08dh,08eh,033h,070h,064h
	defb 0b8h,0b8h,0bbh,03fh,070h,064h
	defb 0bdh,0beh,0bdh,0bah,074h,068h
	defb 001h                      ; screen 20h
	defb 04fh,04dh,04eh,04dh,04bh,008h
	defb 09eh,09bh,09eh,0bfh,0b4h,087h
	defb 072h,073h,072h,026h,072h,077h
	defb 060h,070h,071h,070h,071h,07ah
	defb 060h,070h,071h,070h,071h,07bh
	defb 08ch,08bh,060h,003h,00bh,09fh
	defb 001h                      ; screen 21h
	defb 002h,049h,04eh,04dh,04fh,04dh
	defb 006h,080h,03ah,072h,073h,072h
	defb 006h,078h,031h,0adh,001h,001h
	defb 006h,079h,025h,0ach,009h,009h
	defb 006h,078h,021h,0aah,0b5h,0b6h
	defb 00ah,079h,02ch,016h,081h,0c3h
	defb 001h                      ; screen 22h
	defb 04dh,04eh,04dh,04fh,04dh,04eh
	defb 073h,072h,073h,072h,073h,072h
	defb 001h,001h,001h,001h,001h,001h
	defb 009h,009h,009h,009h,009h,009h
	defb 04fh,00fh,04dh,04eh,04dh,04bh
	defb 027h,04ah,027h,04ah,027h,02dh
	defb 001h                      ; screen 23h
	defb 04dh,04eh,04dh,04eh,04dh,04bh
	defb 073h,072h,073h,072h,03eh,0afh
	defb 001h,001h,001h,0aeh,038h,07ch
	defb 009h,009h,009h,0a3h,025h,07dh
	defb 049h,0a6h,0a7h,0abh,021h,07eh
	defb 028h,081h,082h,088h,02ch,07dh
; 898Ah. Screen record list for pager_index 0Ch (Tower floor 10). 9 records of 37 bytes: a first byte that indexes tile_sets_pager_0c, then 36 tile ids in rows of 6.
screens_pager_0c:
	defb 002h                      ; screen 00h
	defb 000h,024h,00ch,025h,000h,000h
	defb 020h,016h,00ch,014h,021h,000h
	defb 024h,008h,006h,007h,014h,015h
	defb 024h,00bh,001h,001h,018h,019h
	defb 026h,012h,013h,013h,027h,000h
	defb 000h,000h,000h,000h,000h,000h
	defb 002h                      ; screen 01h
	defb 000h,000h,024h,00fh,025h,000h
	defb 000h,020h,016h,00fh,014h,021h
	defb 015h,016h,008h,00dh,007h,025h
	defb 019h,01ah,00dh,001h,001h,025h
	defb 000h,026h,010h,013h,013h,027h
	defb 000h,000h,000h,000h,000h,000h
	defb 002h                      ; screen 02h
	defb 020h,015h,015h,015h,021h,000h
	defb 024h,008h,009h,002h,014h,015h
	defb 024h,00bh,032h,001h,018h,019h
	defb 026h,01dh,003h,01eh,027h,000h
	defb 000h,024h,00ch,025h,000h,000h
	defb 000h,024h,00ch,025h,000h,000h
	defb 002h                      ; screen 03h
	defb 017h,022h,01bh,028h,01fh,023h
	defb 000h,024h,004h,033h,005h,025h
	defb 000h,024h,00bh,02fh,001h,025h
	defb 000h,026h,01dh,011h,01eh,027h
	defb 000h,000h,024h,00eh,025h,000h
	defb 000h,000h,024h,00fh,025h,000h
	defb 000h                      ; screen 04h
	defb 024h,025h,025h,025h,025h,025h
	defb 003h,008h,071h,073h,01fh,008h
	defb 004h,005h,005h,005h,005h,005h
	defb 00dh,00eh,00eh,00eh,00eh,00eh
	defb 003h,00ah,008h,01fh,008h,008h
	defb 012h,011h,011h,011h,011h,011h
	defb 000h                      ; screen 05h
	defb 025h,025h,025h,025h,025h,026h
	defb 008h,01fh,008h,008h,01fh,009h
	defb 005h,005h,005h,005h,005h,006h
	defb 00eh,00eh,00eh,00eh,00eh,00eh
	defb 008h,008h,01fh,008h,00ah,009h
	defb 011h,011h,011h,011h,011h,013h
	defb 000h                      ; screen 06h
	defb 014h,003h,009h,00dh,00eh,00eh
	defb 018h,004h,00ch,077h,01fh,009h
	defb 07ah,007h,010h,005h,005h,006h
	defb 004h,015h,01eh,00dh,00eh,016h
	defb 014h,000h,01ah,077h,009h,017h
	defb 01bh,019h,01dh,022h,013h,01ch
	defb 000h                      ; screen 07h
	defb 00eh,00eh,00eh,00eh,00eh,00eh
	defb 003h,008h,01fh,008h,070h,073h
	defb 004h,005h,005h,005h,005h,005h
	defb 00eh,00eh,00eh,00eh,00eh,00eh
	defb 003h,071h,073h,008h,01fh,008h
	defb 012h,011h,011h,011h,011h,011h
	defb 000h                      ; screen 08h
	defb 00eh,00eh,00eh,00eh,00eh,00fh
	defb 01fh,008h,008h,01fh,008h,009h
	defb 005h,005h,005h,005h,005h,006h
	defb 00eh,00eh,00eh,00eh,00eh,00fh
	defb 008h,01fh,008h,008h,01fh,009h
	defb 011h,011h,011h,011h,011h,013h
; 8AD7h. Screen record list for pager_index 0Dh (Tower floor 20). 7 records of 37 bytes: a first byte that indexes tile_sets_pager_0c, then 36 tile ids in rows of 6.
screens_pager_0d:
	defb 002h                      ; screen 00h
	defb 017h,022h,01bh,028h,01fh,023h
	defb 015h,016h,004h,033h,005h,025h
	defb 019h,01ah,00dh,02eh,001h,025h
	defb 000h,026h,010h,013h,013h,027h
	defb 000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h
	defb 000h                      ; screen 01h
	defb 024h,025h,025h,026h,033h,018h
	defb 001h,002h,071h,072h,02bh,076h
	defb 069h,07bh,07bh,07bh,02eh,06fh
	defb 031h,00dh,00eh,00eh,00eh,00fh
	defb 02fh,074h,002h,002h,00ah,00bh
	defb 036h,063h,063h,063h,063h,066h
	defb 000h                      ; screen 02h
	defb 001h,002h,002h,00bh,00dh,00eh
	defb 069h,07bh,07bh,06ah,074h,002h
	defb 031h,027h,028h,032h,07bh,07bh
	defb 030h,024h,026h,02ah,067h,00dh
	defb 02fh,039h,03ah,06ch,068h,074h
	defb 036h,063h,063h,023h,037h,063h
	defb 000h                      ; screen 03h
	defb 025h,026h,033h,024h,025h,025h
	defb 002h,075h,02bh,074h,071h,072h
	defb 07bh,07bh,02eh,07bh,07bh,07bh
	defb 00eh,00eh,00fh,06eh,067h,00dh
	defb 002h,070h,072h,06ch,068h,074h
	defb 063h,063h,063h,02ch,02dh,07fh
	defb 000h                      ; screen 04h
	defb 025h,026h,02ah,04dh,029h,05fh
	defb 002h,075h,06ch,04dh,029h,05fh
	defb 07bh,07bh,064h,04dh,029h,05fh
	defb 00eh,00eh,00fh,034h,029h,05fh
	defb 002h,00ah,075h,035h,029h,05fh
	defb 063h,063h,063h,04eh,038h,05fh
	defb 000h                      ; screen 05h
	defb 05fh,05fh,05eh,05fh,044h,05fh
	defb 020h,021h,03dh,03eh,040h,021h
	defb 03bh,03ch,03ch,041h,03fh,03ch
	defb 04bh,045h,046h,046h,046h,046h
	defb 04bh,043h,021h,044h,05fh,05fh
	defb 04ch,053h,050h,056h,04fh,04fh
	defb 000h                      ; screen 06h
	defb 05fh,05fh,05fh,05fh,05fh,05fh
	defb 021h,021h,021h,044h,05fh,05fh
	defb 03ch,03ch,03ch,047h,05fh,05fh
	defb 051h,04ah,04ah,040h,021h,044h
	defb 042h,059h,04ah,03fh,03ch,047h
	defb 057h,052h,054h,055h,049h,058h
; 8BDAh. Screen record list for pager_index 0Eh (Tower floor 30). 6 records of 37 bytes: a first byte that indexes tile_sets_pager_0c, then 36 tile ids in rows of 6.
screens_pager_0e:
	defb 002h                      ; screen 00h
	defb 000h,024h,00ch,025h,000h,000h
	defb 020h,016h,00ch,014h,021h,000h
	defb 024h,008h,006h,007h,014h,015h
	defb 024h,00bh,001h,001h,018h,019h
	defb 026h,012h,013h,013h,027h,000h
	defb 000h,000h,000h,000h,000h,000h
	defb 002h                      ; screen 01h
	defb 000h,000h,024h,00fh,025h,000h
	defb 000h,020h,016h,00fh,014h,021h
	defb 015h,016h,008h,00dh,007h,025h
	defb 019h,01ah,00dh,001h,001h,025h
	defb 000h,026h,010h,013h,013h,027h
	defb 000h,000h,000h,000h,000h,000h
	defb 002h                      ; screen 02h
	defb 020h,015h,015h,015h,021h,000h
	defb 024h,008h,009h,002h,014h,015h
	defb 024h,00bh,030h,001h,018h,019h
	defb 026h,01dh,003h,01eh,027h,000h
	defb 000h,024h,00ch,025h,000h,000h
	defb 000h,024h,00ch,025h,000h,000h
	defb 002h                      ; screen 03h
	defb 017h,022h,01bh,028h,01fh,023h
	defb 000h,024h,004h,033h,005h,025h
	defb 000h,024h,00bh,02dh,001h,025h
	defb 000h,026h,01dh,011h,01eh,027h
	defb 000h,000h,024h,00eh,025h,000h
	defb 000h,000h,024h,00fh,025h,000h
	defb 000h                      ; screen 04h
	defb 07eh,07ch,07ch,07ch,07ch,07ch
	defb 05ah,05dh,05bh,05bh,05bh,05dh
	defb 069h,07bh,07bh,07bh,07bh,07bh
	defb 031h,00dh,00fh,06eh,067h,00dh
	defb 02fh,078h,079h,06ch,068h,078h
	defb 036h,063h,063h,023h,037h,063h
	defb 000h                      ; screen 05h
	defb 07ch,07ch,07ch,07ch,07ch,07dh
	defb 05bh,05dh,070h,062h,05dh,05ch
	defb 07bh,07bh,07bh,07bh,07bh,06fh
	defb 00fh,060h,00dh,00fh,060h,00dh
	defb 079h,06dh,078h,079h,06dh,061h
	defb 063h,06bh,063h,063h,06bh,066h
; 8CB8h. Screen record list for pager_index 0Fh (Tower roof). 5 records of 37 bytes: a first byte that indexes tile_sets_pager_0c, then 36 tile ids in rows of 6.
screens_pager_0f:
	defb 002h                      ; screen 00h
	defb 017h,022h,01bh,017h,01fh,023h
	defb 015h,016h,004h,005h,005h,025h
	defb 019h,01ah,00dh,029h,02ah,025h
	defb 000h,026h,010h,02bh,02ch,027h
	defb 000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h
	defb 001h                      ; screen 01h
	defb 004h,010h,010h,010h,012h,017h
	defb 008h,010h,012h,011h,012h,01bh
	defb 004h,011h,011h,012h,010h,01fh
	defb 008h,011h,010h,010h,012h,011h
	defb 004h,010h,012h,010h,012h,010h
	defb 00ch,00dh,005h,012h,02fh,00dh
	defb 001h                      ; screen 02h
	defb 024h,01ch,01dh,01eh,011h,009h
	defb 014h,019h,01ah,016h,010h,00ah
	defb 026h,027h,028h,007h,012h,009h
	defb 012h,010h,010h,012h,011h,00ah
	defb 010h,011h,012h,011h,011h,009h
	defb 00dh,00dh,018h,018h,018h,00eh
	defb 001h                      ; screen 03h
	defb 000h,001h,029h,001h,001h,001h
	defb 025h,00bh,02ch,02dh,00bh,00bh
	defb 008h,010h,012h,010h,012h,012h
	defb 004h,012h,012h,012h,011h,012h
	defb 008h,012h,011h,011h,012h,012h
	defb 004h,010h,011h,012h,011h,013h
	defb 001h                      ; screen 04h
	defb 001h,001h,001h,001h,001h,002h
	defb 003h,00fh,02eh,02bh,02ah,006h
	defb 010h,012h,011h,012h,011h,00ah
	defb 012h,011h,012h,010h,012h,009h
	defb 011h,012h,012h,012h,011h,00ah
	defb 020h,021h,022h,023h,012h,009h
; 8D71h. Screen record list for pager_index 10h (Tower stairs). 4 records of 37 bytes: a first byte that indexes tile_sets_pager_0c, then 36 tile ids in rows of 6.
screens_pager_10:
	defb 002h                      ; screen 00h
	defb 000h,024h,00ch,025h,000h,000h
	defb 020h,016h,00ch,014h,021h,000h
	defb 024h,008h,006h,007h,014h,015h
	defb 024h,00bh,001h,001h,018h,019h
	defb 026h,012h,013h,013h,027h,000h
	defb 000h,000h,000h,000h,000h,000h
	defb 002h                      ; screen 01h
	defb 000h,000h,024h,00fh,025h,000h
	defb 000h,020h,016h,00fh,014h,021h
	defb 015h,016h,008h,00dh,007h,025h
	defb 019h,01ah,00dh,001h,001h,025h
	defb 000h,026h,010h,013h,013h,027h
	defb 000h,000h,000h,000h,000h,000h
	defb 002h                      ; screen 02h
	defb 020h,015h,015h,015h,021h,000h
	defb 024h,008h,009h,002h,014h,015h
	defb 024h,00bh,00ah,001h,018h,019h
	defb 026h,01dh,003h,01eh,027h,000h
	defb 000h,024h,00ch,025h,000h,000h
	defb 000h,024h,00ch,025h,000h,000h
	defb 002h                      ; screen 03h
	defb 000h,020h,015h,015h,015h,021h
	defb 015h,016h,008h,009h,002h,025h
	defb 019h,01ah,00dh,00ah,001h,025h
	defb 000h,026h,01ch,011h,01eh,027h
	defb 000h,000h,024h,00eh,025h,000h
	defb 000h,000h,024h,00fh,025h,000h
; 8E05h. Tile set base. 160 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 9Ah, so the tiles after that are not reached by those ids.
tileset_zanzibar_3f_0:
	defb 075h,076h,076h,076h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 00h
	defb 076h,076h,076h,076h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 01h
	defb 076h,076h,076h,077h,080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h; tile 02h
	defb 004h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,077h; tile 03h
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 04h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 05h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h; tile 06h
	defb 004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 07h
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,07ah,070h,070h,070h; tile 08h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,070h; tile 09h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,070h,070h,070h,07bh; tile 0Ah
	defb 001h,001h,001h,035h,001h,001h,001h,036h,001h,001h,001h,037h,001h,001h,001h,052h; tile 0Bh
	defb 080h,080h,080h,071h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 0Ch
	defb 072h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 0Dh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,073h; tile 0Eh
	defb 001h,001h,001h,02fh,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 0Fh
	defb 004h,004h,004h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,076h; tile 10h
	defb 001h,001h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 11h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,075h,076h,076h,076h; tile 12h
	defb 064h,062h,062h,067h,065h,060h,06ah,068h,065h,060h,063h,068h,066h,061h,061h,069h; tile 13h
	defb 055h,031h,031h,051h,048h,07ch,07ch,040h,049h,05fh,05ch,05eh,04ah,04bh,04bh,04ch; tile 14h
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,05fh,05ch,05ch,05eh,050h,04bh,04bh,04ch; tile 15h
	defb 030h,031h,031h,03bh,032h,07ch,07ch,03ch,05fh,05ch,05eh,03dh,050h,04bh,04bh,03eh; tile 16h
	defb 030h,031h,031h,031h,032h,053h,033h,033h,05fh,05ch,05ch,05eh,050h,04bh,04bh,04bh; tile 17h
	defb 041h,004h,004h,004h,041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 18h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 19h
	defb 004h,004h,004h,034h,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 1Ah
	defb 045h,004h,001h,001h,043h,004h,001h,001h,044h,004h,001h,001h,04dh,004h,001h,001h; tile 1Bh
	defb 041h,004h,004h,004h,041h,004h,001h,001h,041h,004h,001h,001h,075h,076h,076h,076h; tile 1Ch
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 1Dh
	defb 041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 1Eh
	defb 004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 1Fh
	defb 031h,031h,031h,03bh,033h,033h,033h,03ch,05fh,05ch,05eh,03dh,04bh,04bh,04bh,03eh; tile 20h
	defb 001h,001h,001h,035h,013h,001h,001h,036h,004h,001h,001h,037h,004h,001h,001h,052h; tile 21h
	defb 004h,001h,001h,003h,004h,001h,001h,001h,004h,001h,001h,001h,004h,001h,001h,001h; tile 22h
	defb 001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 23h
	defb 001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,077h; tile 24h
	defb 090h,09eh,082h,091h,084h,09fh,0c0h,0c1h,084h,0c2h,0c3h,0a3h,083h,081h,0c4h,087h; tile 25h
	defb 0c6h,0aah,0a4h,087h,0c7h,0e7h,0cah,087h,0c8h,09dh,09dh,0c9h,0a6h,0a7h,0a7h,0a8h; tile 26h
	defb 003h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 27h
	defb 004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 28h
	defb 02eh,001h,001h,001h,041h,013h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 29h
	defb 001h,001h,001h,034h,013h,001h,001h,034h,004h,001h,001h,034h,004h,001h,001h,034h; tile 2Ah
	defb 004h,001h,001h,034h,004h,001h,001h,034h,004h,001h,001h,034h,004h,001h,001h,034h; tile 2Bh
	defb 004h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 2Ch
	defb 055h,031h,031h,051h,048h,059h,059h,05ah,049h,05fh,05ch,05bh,04ah,04bh,04bh,04ch; tile 2Dh
	defb 030h,031h,031h,051h,058h,059h,059h,05ah,05dh,05ch,05eh,040h,050h,04bh,04bh,04ch; tile 2Eh
	defb 030h,031h,031h,051h,058h,059h,059h,05ah,032h,05fh,05ch,05bh,050h,04bh,04bh,04ch; tile 2Fh
	defb 030h,031h,031h,051h,058h,059h,059h,05ah,05dh,05ch,05ch,05bh,050h,04bh,04bh,04ch; tile 30h
	defb 030h,031h,031h,051h,058h,059h,059h,05ah,05dh,05eh,05fh,05bh,050h,04bh,04bh,04ch; tile 31h
	defb 030h,031h,031h,031h,058h,059h,059h,059h,05dh,05ch,05ch,05eh,050h,04bh,04bh,04bh; tile 32h
	defb 055h,031h,031h,051h,048h,033h,033h,040h,049h,059h,059h,05ah,04ah,04bh,04bh,04ch; tile 33h
	defb 0d4h,0e3h,0e4h,0d5h,0dah,0e0h,0e1h,0dbh,0cbh,0e5h,0e6h,0e2h,0cch,0cdh,0ceh,0a5h; tile 34h
	defb 0d4h,0e3h,0e4h,0d5h,0dah,0e0h,0e1h,0dbh,058h,059h,059h,05ah,050h,04bh,04bh,04ch; tile 35h
	defb 030h,031h,031h,031h,032h,033h,033h,033h,058h,059h,059h,059h,050h,04bh,04bh,04bh; tile 36h
	defb 001h,001h,001h,001h,090h,09eh,082h,091h,084h,09fh,0c0h,0c1h,076h,076h,076h,076h; tile 37h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,004h,001h,001h,001h,076h,076h,076h,076h; tile 38h
	defb 090h,081h,081h,092h,084h,085h,085h,087h,084h,085h,085h,087h,084h,085h,085h,087h; tile 39h
	defb 084h,085h,085h,087h,084h,085h,085h,087h,084h,085h,085h,087h,084h,085h,085h,087h; tile 3Ah
	defb 084h,085h,085h,087h,084h,085h,085h,087h,0c8h,09dh,09dh,0c9h,0a6h,0a7h,0a7h,0a8h; tile 3Bh
	defb 030h,031h,031h,03bh,058h,059h,059h,03ch,05fh,05ch,05eh,03dh,050h,04bh,04bh,03eh; tile 3Ch
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,0d0h,0d1h,001h,001h,0d2h,0d3h,013h; tile 3Dh
	defb 001h,0d0h,0d1h,0d0h,001h,0d0h,0d1h,0d2h,001h,0d0h,0d1h,004h,001h,0d0h,0d1h,004h; tile 3Eh
	defb 0d1h,0d0h,0d1h,0d0h,0d3h,0d2h,0d3h,0d2h,004h,004h,004h,004h,001h,001h,001h,001h; tile 3Fh
	defb 001h,0d0h,0d1h,004h,001h,0d0h,0d1h,004h,001h,0d0h,0d1h,004h,001h,0d0h,0d1h,004h; tile 40h
	defb 0d1h,0d0h,0d1h,001h,0d3h,0d2h,0d3h,013h,004h,004h,004h,004h,001h,001h,001h,001h; tile 41h
	defb 001h,0d0h,0d1h,0d0h,001h,0d2h,0d3h,0d2h,001h,003h,004h,004h,001h,001h,001h,001h; tile 42h
	defb 0d1h,0d0h,0d1h,0d0h,0d3h,0d2h,0d3h,0d2h,004h,004h,004h,004h,001h,001h,001h,001h; tile 43h
	defb 0d1h,0d0h,0d1h,004h,0d3h,0d2h,0d3h,004h,004h,004h,004h,004h,001h,001h,001h,001h; tile 44h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,07eh,07dh,07dh,07fh; tile 45h
	defb 02eh,001h,001h,001h,04eh,013h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 46h
	defb 001h,001h,001h,034h,001h,001h,001h,054h,001h,001h,001h,034h,001h,001h,001h,034h; tile 47h
	defb 001h,001h,001h,034h,001h,001h,001h,054h,013h,001h,001h,034h,004h,001h,001h,034h; tile 48h
	defb 041h,004h,001h,001h,04eh,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 49h
	defb 030h,051h,030h,031h,032h,040h,032h,033h,032h,040h,032h,033h,050h,04ch,050h,04bh; tile 4Ah
	defb 004h,001h,001h,001h,004h,001h,001h,001h,004h,001h,001h,001h,004h,001h,001h,001h; tile 4Bh
	defb 080h,0e8h,030h,031h,080h,08ch,032h,033h,080h,08ch,032h,07ch,080h,08eh,050h,04bh; tile 4Ch
	defb 031h,051h,030h,051h,033h,040h,032h,040h,033h,040h,032h,040h,04bh,04ch,050h,04ch; tile 4Dh
	defb 031h,051h,0e9h,080h,033h,040h,08dh,080h,07ch,040h,08dh,080h,04bh,04ch,08fh,080h; tile 4Eh
	defb 055h,031h,031h,051h,048h,059h,059h,05ah,049h,05fh,05ch,05eh,04ah,04bh,04bh,04ch; tile 4Fh
	defb 055h,031h,031h,051h,048h,07ch,07ch,040h,049h,059h,059h,05ah,04ah,04bh,04bh,04ch; tile 50h
	defb 004h,001h,001h,034h,004h,001h,001h,034h,004h,001h,001h,034h,001h,001h,001h,034h; tile 51h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,004h,001h,001h,001h; tile 52h
	defb 0c8h,09dh,09dh,0c9h,0a6h,0a7h,0a7h,0a8h,003h,004h,004h,004h,001h,001h,001h,001h; tile 53h
	defb 030h,031h,031h,03bh,032h,07ch,07ch,03ch,058h,059h,059h,03dh,050h,04bh,04bh,03eh; tile 54h
	defb 041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h,075h,076h,076h,076h; tile 55h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 56h
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,032h,07ch,07ch,040h,050h,04bh,04bh,04ch; tile 57h
	defb 055h,051h,030h,051h,048h,040h,032h,040h,049h,040h,032h,040h,04ah,04ch,050h,04ch; tile 58h
	defb 030h,051h,030h,051h,032h,040h,032h,040h,032h,040h,032h,040h,050h,04ch,050h,04ch; tile 59h
	defb 030h,051h,030h,03bh,032h,040h,032h,03ch,032h,040h,032h,03dh,050h,04ch,050h,03eh; tile 5Ah
	defb 055h,051h,030h,031h,048h,040h,032h,033h,049h,040h,032h,033h,04ah,04ch,050h,04bh; tile 5Bh
	defb 02fh,075h,076h,076h,034h,078h,080h,080h,034h,078h,080h,080h,076h,072h,080h,080h; tile 5Ch
	defb 004h,004h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 5Dh
	defb 004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,07eh,07dh; tile 5Eh
	defb 041h,004h,001h,034h,041h,004h,001h,034h,041h,004h,001h,034h,041h,004h,001h,034h; tile 5Fh
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,07dh,07fh,076h,076h; tile 60h
	defb 02eh,001h,001h,02fh,041h,013h,001h,034h,041h,004h,001h,034h,041h,004h,001h,034h; tile 61h
	defb 030h,031h,031h,051h,032h,033h,033h,040h,058h,059h,059h,05ah,050h,04bh,04bh,04ch; tile 62h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,077h; tile 63h
	defb 030h,031h,031h,03bh,032h,033h,033h,03ch,058h,059h,059h,03dh,050h,04bh,04bh,03eh; tile 64h
	defb 004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,02fh; tile 65h
	defb 041h,004h,001h,02fh,041h,004h,001h,034h,041h,004h,001h,034h,041h,004h,001h,034h; tile 66h
	defb 030h,051h,064h,062h,032h,040h,065h,060h,032h,040h,065h,060h,050h,04ch,066h,061h; tile 67h
	defb 062h,067h,030h,051h,06ah,068h,032h,040h,063h,068h,032h,040h,061h,069h,050h,04ch; tile 68h
	defb 045h,004h,001h,035h,043h,004h,001h,036h,044h,004h,001h,037h,04dh,004h,001h,052h; tile 69h
	defb 004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 6Ah
	defb 055h,031h,031h,051h,048h,033h,033h,040h,049h,033h,033h,040h,04ah,04bh,04bh,04ch; tile 6Bh
	defb 004h,004h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,02fh; tile 6Ch
	defb 004h,004h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,02eh,001h,001h,02fh; tile 6Dh
	defb 004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,02eh,001h,001h,001h; tile 6Eh
	defb 003h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 6Fh
	defb 041h,004h,001h,003h,041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 70h
	defb 001h,001h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 71h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 72h
	defb 004h,004h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 73h
	defb 045h,004h,001h,034h,043h,004h,001h,034h,044h,004h,001h,034h,04dh,004h,001h,034h; tile 74h
	defb 041h,004h,001h,035h,041h,004h,001h,036h,041h,004h,001h,037h,041h,004h,001h,052h; tile 75h
	defb 031h,051h,064h,062h,033h,040h,065h,060h,033h,040h,065h,060h,04bh,04ch,066h,061h; tile 76h
	defb 062h,067h,030h,031h,06ah,068h,032h,033h,063h,068h,032h,07ch,061h,069h,050h,04bh; tile 77h
	defb 055h,031h,031h,051h,048h,07ch,07ch,040h,049h,07ch,07ch,040h,04ah,04bh,04bh,04ch; tile 78h
	defb 030h,031h,031h,051h,032h,056h,057h,040h,032h,033h,033h,040h,050h,04bh,04bh,04ch; tile 79h
	defb 030h,031h,031h,031h,032h,07ch,07ch,033h,032h,07ch,07ch,033h,050h,04bh,04bh,04bh; tile 7Ah
	defb 030h,031h,031h,03bh,032h,07ch,07ch,03ch,032h,07ch,07ch,03dh,050h,04bh,04bh,03eh; tile 7Bh
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,07eh,07dh; tile 7Ch
	defb 004h,001h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 7Dh
	defb 001h,001h,001h,001h,001h,001h,001h,001h,013h,001h,001h,001h,004h,001h,001h,001h; tile 7Eh
	defb 0bah,0b0h,0b1h,0bch,0bbh,0b2h,0b2h,0bdh,0b8h,0beh,0bfh,0b4h,0b9h,0b7h,0b6h,0b5h; tile 7Fh
	defb 004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 80h
	defb 001h,001h,001h,034h,001h,001h,001h,034h,013h,001h,001h,034h,004h,001h,001h,034h; tile 81h
	defb 001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,077h; tile 82h
	defb 003h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,075h,076h,076h,076h; tile 83h
	defb 001h,001h,001h,035h,001h,001h,001h,036h,013h,001h,001h,037h,004h,001h,001h,052h; tile 84h
	defb 031h,031h,031h,051h,033h,07ch,07ch,040h,033h,033h,033h,040h,04bh,04bh,04bh,04ch; tile 85h
	defb 031h,031h,031h,03bh,033h,07ch,07ch,03ch,033h,07ch,07ch,03dh,04bh,04bh,04bh,03eh; tile 86h
	defb 004h,004h,004h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,077h; tile 87h
	defb 030h,03bh,078h,080h,032h,03ch,078h,080h,032h,03dh,078h,080h,050h,03eh,07ah,070h; tile 88h
	defb 080h,079h,055h,051h,080h,079h,048h,040h,080h,079h,049h,040h,070h,07bh,04ah,04ch; tile 89h
	defb 004h,035h,051h,026h,001h,036h,040h,028h,001h,037h,040h,080h,001h,052h,04ch,080h; tile 8Ah
	defb 027h,030h,045h,004h,029h,032h,043h,004h,080h,032h,044h,004h,080h,050h,04dh,004h; tile 8Bh
	defb 004h,004h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 8Ch
	defb 001h,003h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 8Dh
	defb 055h,031h,031h,051h,048h,07ch,07ch,040h,049h,033h,033h,040h,04ah,04bh,04bh,04ch; tile 8Eh
	defb 030h,031h,031h,03bh,032h,07ch,07ch,03ch,032h,033h,033h,03dh,050h,04bh,04bh,03eh; tile 8Fh
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,032h,033h,033h,040h,050h,04bh,04bh,04ch; tile 90h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,07eh,07dh,07dh,07fh; tile 91h
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,032h,033h,033h,040h,090h,081h,081h,092h; tile 92h
	defb 004h,004h,004h,034h,004h,001h,001h,034h,004h,001h,001h,034h,004h,001h,001h,034h; tile 93h
	defb 001h,001h,001h,001h,001h,001h,001h,001h,090h,081h,081h,092h,084h,085h,085h,087h; tile 94h
	defb 001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h,013h,001h,001h,034h; tile 95h
	defb 004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,07eh,07dh,07dh,07fh; tile 96h
	defb 030h,031h,031h,03bh,032h,053h,033h,03ch,032h,033h,033h,03dh,050h,04bh,04bh,03eh; tile 97h
	defb 084h,085h,085h,087h,084h,085h,085h,087h,084h,085h,085h,087h,084h,085h,085h,087h; tile 98h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,071h; tile 99h
	defb 041h,004h,004h,004h,041h,004h,001h,001h,041h,004h,001h,001h,076h,076h,076h,076h; tile 9Ah
	defb 030h,031h,031h,051h,032h,033h,033h,040h,058h,059h,059h,05ah,050h,04bh,04bh,04ch; tile 9Bh
	defb 030h,031h,031h,03bh,032h,033h,033h,03ch,058h,059h,059h,03dh,050h,04bh,04bh,03eh; tile 9Ch
	defb 055h,031h,031h,051h,048h,033h,033h,040h,049h,033h,033h,040h,04ah,04bh,04bh,04ch; tile 9Dh
	defb 030h,051h,064h,062h,032h,040h,065h,060h,032h,040h,065h,060h,050h,04ch,066h,061h; tile 9Eh
	defb 062h,067h,030h,051h,06ah,068h,032h,040h,063h,068h,032h,040h,061h,069h,050h,04ch; tile 9Fh
; 9805h. Tile set base. 32 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 1Fh.
tileset_zanzibar_b2_0:
	defb 0c0h,080h,080h,080h,0c0h,080h,080h,080h,0c0h,080h,080h,080h,0c1h,0c2h,0c2h,0c2h; tile 00h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0c2h,0c2h,0c2h,0c2h; tile 01h
	defb 080h,080h,080h,0c4h,080h,080h,080h,0c4h,080h,080h,080h,0c4h,0c2h,0c2h,0c2h,0c3h; tile 02h
	defb 091h,08ch,089h,0d5h,093h,08ch,089h,0cbh,08ch,091h,089h,0cbh,08bh,08bh,08ah,0cbh; tile 03h
	defb 0e1h,0b2h,0b2h,0b2h,0cah,0b1h,0eeh,0b8h,0e2h,0b1h,0bbh,0b1h,0e3h,0f4h,0bah,0b4h; tile 04h
	defb 0b2h,0b2h,0b2h,0b2h,0dbh,0dbh,0b1h,0b1h,0b9h,0b9h,0ebh,0ebh,0b3h,0b4h,0ech,0ech; tile 05h
	defb 0b2h,0b2h,0b2h,0cch,0dch,0ddh,0ddh,0deh,0b1h,0b7h,0b7h,0f0h,0b4h,0b6h,0b5h,0f2h; tile 06h
	defb 0d9h,0b2h,0b2h,0b2h,0dfh,0ddh,0ddh,0ddh,0f1h,0b7h,0b7h,0b7h,0f5h,0b6h,0b5h,0b4h; tile 07h
	defb 0e4h,08dh,08dh,08dh,0b0h,084h,083h,083h,0b0h,081h,082h,082h,0b0h,081h,082h,082h; tile 08h
	defb 08dh,08dh,0edh,0edh,083h,083h,083h,09bh,082h,082h,086h,088h,082h,086h,08ch,088h; tile 09h
	defb 08eh,08fh,085h,085h,09ah,097h,08ch,08ch,09ah,097h,08ch,08ch,09ah,097h,08bh,08bh; tile 0Ah
	defb 085h,085h,085h,085h,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08bh,08bh,08bh,08bh; tile 0Bh
	defb 0e5h,081h,082h,082h,0e6h,080h,080h,080h,0e7h,080h,080h,080h,0c7h,080h,080h,080h; tile 0Ch
	defb 086h,08ch,08ch,095h,08ch,08ch,093h,088h,08ch,094h,093h,088h,08ch,090h,08ch,088h; tile 0Dh
	defb 09ah,097h,08ch,08ch,09ah,097h,08ch,08ch,09ah,097h,08ch,08ch,09ah,097h,08bh,08bh; tile 0Eh
	defb 08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08bh,08bh,08bh,08bh; tile 0Fh
	defb 0b2h,0b2h,0b2h,0b2h,0ddh,0ddh,0ddh,0ddh,0bdh,0beh,0beh,0cdh,0dah,0e8h,0e8h,0c8h; tile 10h
	defb 0b2h,0b2h,0b2h,0d0h,0ddh,0ddh,0e0h,0d1h,0b7h,0b7h,0b7h,0d2h,0b4h,0b4h,0f3h,0d3h; tile 11h
	defb 0c6h,080h,080h,080h,0b0h,080h,080h,080h,0b0h,080h,080h,080h,0b0h,080h,080h,080h; tile 12h
	defb 08ch,08ch,08ch,09ch,08ch,08ch,087h,088h,08ch,087h,08ch,088h,087h,08ch,096h,088h; tile 13h
	defb 085h,098h,099h,085h,08ch,093h,08ch,08ch,08ch,08ch,091h,08ch,08bh,08bh,08bh,08bh; tile 14h
	defb 085h,085h,085h,0cbh,08ch,08ch,089h,0cbh,08ch,08ch,089h,0cbh,08bh,08bh,08ah,0cbh; tile 15h
	defb 0b0h,080h,080h,080h,0b0h,080h,080h,080h,0c9h,080h,080h,080h,0c5h,0c5h,0c5h,0c5h; tile 16h
	defb 08ch,096h,091h,095h,090h,093h,096h,088h,08ch,08ch,093h,088h,0c5h,0c5h,0c5h,0c5h; tile 17h
	defb 091h,096h,08ch,096h,08ch,093h,08ch,091h,08ch,08ch,08ch,08ch,08bh,08bh,08bh,08bh; tile 18h
	defb 094h,08ch,089h,0d6h,090h,08ch,089h,0d7h,091h,08ch,089h,0d8h,092h,08bh,08ah,0d4h; tile 19h
	defb 09ah,097h,08ch,08ch,09ah,097h,08ch,08ch,09ah,097h,08ch,08ch,09ah,097h,08bh,08bh; tile 1Ah
	defb 090h,093h,090h,08ch,094h,096h,094h,093h,08ch,091h,08ch,090h,092h,092h,08bh,092h; tile 1Bh
	defb 08ch,08ch,08ch,090h,08ch,08ch,091h,091h,08ch,08ch,08ch,08ch,0c5h,0c5h,0c5h,0c5h; tile 1Ch
	defb 08ch,091h,089h,0cbh,096h,08ch,089h,0cbh,08ch,08ch,089h,0cbh,0c5h,0c5h,0c5h,0c5h; tile 1Dh
	defb 09ah,097h,08ch,08ch,09ah,097h,08ch,08ch,09ah,097h,08ch,08ch,0c5h,0c5h,0e9h,0f6h; tile 1Eh
	defb 08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,08ch,0f6h,0eah,0c5h,0c5h; tile 1Fh
; 9A05h. Tile set base. 197 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to C4h.
tileset_zanzibar_b2_1:
	defb 074h,075h,075h,075h,077h,080h,080h,080h,077h,080h,080h,080h,077h,080h,080h,080h; tile 00h
	defb 075h,075h,075h,075h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 01h
	defb 075h,075h,075h,076h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h; tile 02h
	defb 0ceh,0d3h,0d2h,0d3h,0d8h,0beh,0bah,0bch,0dbh,0beh,0b8h,0bdh,0d1h,0b8h,0bfh,0beh; tile 03h
	defb 077h,080h,080h,080h,077h,080h,080h,080h,077h,080h,080h,080h,077h,080h,080h,080h; tile 04h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 05h
	defb 080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h; tile 06h
	defb 078h,02ah,0ceh,0d3h,078h,02ah,0c5h,0beh,078h,02ah,0c6h,0c2h,078h,02ah,0c7h,0beh; tile 07h
	defb 077h,080h,080h,080h,077h,080h,080h,080h,077h,080h,080h,080h,079h,07ah,07ah,07ah; tile 08h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,07ah,07ah,07ah,07ah; tile 09h
	defb 080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,07ah,07ah,07ah,07bh; tile 0Ah
	defb 0d3h,0d2h,0d3h,0d2h,0c2h,0beh,0beh,0c1h,0beh,0bfh,0beh,0b8h,0bah,0b9h,0bfh,0beh; tile 0Bh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,07ch; tile 0Ch
	defb 080h,080h,080h,07dh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 0Dh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,07ch,07ah,07ah,07ah; tile 0Eh
	defb 069h,064h,064h,06ah,06bh,065h,068h,06ch,06bh,065h,066h,06ch,06dh,067h,067h,06eh; tile 0Fh
	defb 001h,00fh,001h,014h,011h,001h,00fh,015h,001h,001h,00fh,015h,001h,00fh,001h,015h; tile 10h
	defb 023h,023h,023h,025h,001h,00fh,011h,015h,00fh,001h,00fh,015h,001h,001h,001h,015h; tile 11h
	defb 006h,007h,003h,00ah,004h,004h,004h,00bh,011h,00fh,001h,020h,019h,018h,019h,01ah; tile 12h
	defb 023h,024h,023h,025h,001h,011h,001h,022h,001h,00fh,001h,022h,011h,001h,00fh,020h; tile 13h
	defb 016h,001h,001h,015h,017h,001h,001h,015h,016h,001h,011h,015h,017h,00fh,001h,010h; tile 14h
	defb 00fh,001h,011h,010h,001h,00fh,001h,015h,00fh,001h,001h,014h,011h,001h,011h,015h; tile 15h
	defb 00ch,007h,003h,008h,00dh,004h,004h,009h,017h,001h,00fh,015h,017h,001h,001h,015h; tile 16h
	defb 001h,001h,001h,020h,00fh,001h,001h,022h,001h,001h,001h,020h,001h,011h,001h,022h; tile 17h
	defb 017h,001h,00fh,015h,017h,001h,011h,015h,017h,001h,001h,015h,016h,00fh,001h,015h; tile 18h
	defb 026h,023h,023h,025h,016h,00fh,011h,015h,017h,001h,00fh,015h,017h,001h,001h,015h; tile 19h
	defb 016h,001h,011h,015h,017h,00fh,001h,010h,017h,001h,00fh,015h,021h,019h,018h,01ah; tile 1Ah
	defb 001h,001h,001h,022h,001h,001h,011h,022h,001h,00fh,001h,020h,011h,001h,001h,022h; tile 1Bh
	defb 001h,00fh,001h,015h,011h,001h,001h,015h,001h,001h,011h,014h,019h,018h,019h,01ah; tile 1Ch
	defb 001h,00fh,001h,014h,011h,001h,001h,015h,001h,001h,0b6h,015h,019h,018h,018h,01ah; tile 1Dh
	defb 001h,00fh,001h,015h,011h,001h,001h,010h,001h,001h,011h,015h,019h,018h,018h,01ah; tile 1Eh
	defb 001h,00fh,001h,015h,001h,001h,001h,014h,001h,001h,001h,015h,019h,018h,018h,01ah; tile 1Fh
	defb 00ch,007h,003h,008h,00dh,004h,004h,009h,016h,00fh,001h,015h,021h,018h,019h,01ah; tile 20h
	defb 038h,0a9h,0a5h,03dh,038h,0aah,0a4h,03dh,038h,0abh,0a3h,03dh,038h,0a8h,0a5h,03dh; tile 21h
	defb 017h,001h,00fh,01fh,017h,001h,011h,015h,016h,00fh,001h,015h,017h,001h,001h,015h; tile 22h
	defb 030h,029h,0f6h,034h,031h,027h,027h,035h,038h,0b2h,0b3h,03dh,038h,0a8h,0a5h,03dh; tile 23h
	defb 023h,023h,023h,025h,001h,011h,001h,014h,001h,001h,00fh,015h,0e5h,0e4h,0e4h,0e6h; tile 24h
	defb 03bh,0a9h,0a2h,03eh,03ch,0aah,0a4h,03fh,038h,0abh,0a3h,03dh,038h,0a9h,0a5h,03dh; tile 25h
	defb 0f6h,012h,013h,0e2h,027h,012h,013h,0e3h,0afh,0afh,0aeh,0b0h,093h,095h,094h,091h; tile 26h
	defb 006h,007h,003h,008h,004h,004h,005h,009h,001h,001h,011h,010h,075h,075h,075h,075h; tile 27h
	defb 02ah,007h,003h,008h,02ah,005h,004h,009h,02ah,002h,00fh,015h,02ah,002h,011h,014h; tile 28h
	defb 006h,007h,003h,008h,004h,004h,005h,009h,001h,00fh,001h,015h,001h,001h,00fh,020h; tile 29h
	defb 011h,00fh,001h,01fh,001h,001h,001h,014h,001h,011h,00fh,015h,019h,018h,019h,01ah; tile 2Ah
	defb 006h,002h,011h,015h,004h,00eh,00fh,015h,00fh,001h,001h,015h,019h,018h,018h,01ah; tile 2Bh
	defb 03bh,0a8h,0a3h,03eh,03ch,0a9h,0a4h,03fh,038h,0aah,0a5h,03dh,038h,0abh,0a5h,03dh; tile 2Ch
	defb 006h,007h,003h,062h,004h,005h,004h,062h,001h,00fh,011h,062h,075h,075h,075h,075h; tile 2Dh
	defb 096h,092h,093h,092h,091h,095h,092h,093h,070h,090h,094h,090h,038h,0a7h,09eh,09fh; tile 2Eh
	defb 094h,094h,092h,091h,091h,093h,095h,092h,096h,094h,092h,071h,09eh,09fh,0a1h,03dh; tile 2Fh
	defb 03bh,0a8h,090h,071h,03ch,0a9h,0a1h,03dh,038h,0aah,0a2h,03dh,038h,0abh,0a5h,03dh; tile 30h
	defb 038h,0a8h,093h,071h,038h,0a9h,0a1h,03dh,038h,0aah,0a2h,03dh,038h,0abh,0a5h,03dh; tile 31h
	defb 042h,0a8h,093h,092h,033h,0aah,092h,096h,0aeh,0ach,091h,095h,09fh,099h,09eh,098h; tile 32h
	defb 070h,092h,091h,095h,038h,0a7h,092h,096h,038h,0a9h,094h,093h,038h,0aah,09eh,098h; tile 33h
	defb 03bh,0a8h,090h,094h,03ch,0a9h,093h,095h,038h,0aah,091h,071h,038h,0abh,0a1h,03dh; tile 34h
	defb 042h,0a8h,0a4h,036h,033h,0a9h,0a5h,037h,0aeh,0ach,0a6h,0adh,09eh,099h,098h,09eh; tile 35h
	defb 095h,092h,0a4h,036h,092h,094h,0a3h,037h,091h,093h,0a6h,0adh,0a0h,09eh,09fh,090h; tile 36h
	defb 070h,093h,092h,092h,038h,0a7h,090h,094h,042h,0a9h,094h,091h,033h,0aah,097h,098h; tile 37h
	defb 070h,090h,0a2h,03dh,038h,0a7h,0a3h,03dh,038h,0a9h,0a4h,03dh,038h,0aah,0a5h,03dh; tile 38h
	defb 042h,0a8h,0a2h,03eh,033h,0a9h,0a3h,03fh,0afh,0ach,0a4h,03dh,0a0h,09eh,0a5h,03dh; tile 39h
	defb 030h,028h,029h,028h,031h,029h,027h,027h,038h,0b2h,0aeh,0afh,038h,0a9h,090h,093h; tile 3Ah
	defb 095h,092h,096h,071h,091h,093h,0a1h,03dh,092h,090h,0a2h,036h,09eh,09fh,0a5h,037h; tile 3Bh
	defb 095h,090h,0a3h,03eh,094h,093h,0a4h,03fh,070h,091h,0a4h,03dh,038h,0a7h,0a5h,03dh; tile 3Ch
	defb 03bh,0a8h,0a4h,036h,03ch,0a9h,0a5h,037h,038h,0aah,0a6h,0adh,038h,0abh,098h,09fh; tile 3Dh
	defb 028h,0f6h,028h,034h,027h,029h,027h,035h,0aeh,0afh,0b3h,03dh,097h,09eh,0a5h,03dh; tile 3Eh
	defb 038h,0a8h,092h,091h,038h,0a9h,091h,092h,042h,0aah,095h,093h,033h,0abh,0a0h,09fh; tile 3Fh
	defb 03ah,03ah,03ah,0f5h,0f9h,0f9h,0f9h,0f9h,076h,0e0h,0fch,02bh,078h,04dh,02eh,02eh; tile 40h
	defb 0fdh,049h,002h,020h,0f9h,04ah,00eh,022h,02bh,04bh,002h,022h,02eh,04ch,0b5h,01ah; tile 41h
	defb 0f0h,001h,011h,020h,02ah,01eh,001h,022h,02ah,002h,00fh,020h,02ah,00eh,00fh,022h; tile 42h
	defb 049h,002h,001h,020h,04ah,002h,001h,020h,04bh,00eh,011h,022h,04ch,002h,001h,020h; tile 43h
	defb 078h,02ah,002h,022h,078h,02ah,00eh,022h,078h,02ah,002h,020h,078h,02ah,002h,022h; tile 44h
	defb 006h,007h,003h,062h,004h,004h,005h,062h,001h,00fh,001h,062h,01bh,001h,011h,062h; tile 45h
	defb 001h,00fh,011h,056h,00fh,001h,00fh,057h,001h,011h,001h,058h,00fh,001h,00fh,059h; tile 46h
	defb 016h,00fh,001h,056h,017h,001h,001h,057h,017h,001h,011h,058h,016h,001h,00fh,059h; tile 47h
	defb 078h,045h,002h,022h,078h,046h,00eh,020h,078h,047h,002h,020h,078h,048h,00eh,022h; tile 48h
	defb 02fh,03ah,03ah,0f5h,032h,0f8h,0f9h,0f9h,043h,0fbh,0fch,02bh,044h,02dh,02eh,02eh; tile 49h
	defb 006h,007h,003h,008h,004h,004h,004h,009h,00fh,001h,011h,015h,075h,075h,075h,075h; tile 4Ah
	defb 039h,03ah,03ah,05bh,0f7h,0f8h,0f9h,05ah,0fah,0fbh,029h,05ch,02ch,02dh,02eh,05dh; tile 4Bh
	defb 078h,02ah,00eh,022h,078h,02ah,002h,022h,078h,02ah,002h,020h,07bh,02ah,002h,022h; tile 4Ch
	defb 039h,03ah,03ah,0f5h,0f7h,0f8h,0f9h,0f9h,0fah,0fbh,0fch,02bh,02ch,02dh,02eh,02eh; tile 4Dh
	defb 039h,03ah,03ah,0f5h,0f7h,0f8h,0f9h,0f9h,0fah,0fbh,0f6h,02bh,02ch,02dh,02eh,02eh; tile 4Eh
	defb 039h,03ah,03ah,0f5h,0f7h,0f8h,0f9h,0f9h,0fah,0fbh,029h,02bh,02ch,02dh,02eh,02eh; tile 4Fh
	defb 078h,02ah,0c4h,0b8h,078h,02ah,0c5h,0beh,078h,02ah,0c6h,0c2h,078h,02ah,0c7h,0beh; tile 50h
	defb 0beh,0c3h,0bbh,0beh,0beh,0b8h,0c2h,0beh,0bdh,0beh,0bah,0b8h,0beh,0bah,0beh,0beh; tile 51h
	defb 0beh,0b8h,0beh,0cch,0beh,0c1h,0bah,0d5h,0bbh,0b8h,0beh,0d6h,0b8h,0b8h,0bah,0d7h; tile 52h
	defb 09ah,093h,092h,091h,092h,092h,094h,093h,091h,095h,092h,090h,09ch,097h,09fh,0a0h; tile 53h
	defb 078h,045h,0c4h,0beh,078h,046h,0c5h,0b8h,078h,047h,0c6h,0beh,078h,048h,0c7h,0bah; tile 54h
	defb 0beh,0bbh,0beh,0beh,0bfh,0beh,0b8h,0bah,0beh,0bfh,0bch,0c3h,0b8h,0bah,0c1h,0b8h; tile 55h
	defb 0bdh,0b8h,0bfh,0cch,0bch,0bfh,0beh,0d5h,0beh,0c2h,0beh,0d7h,0c0h,0bdh,0c3h,0d6h; tile 56h
	defb 09ah,091h,093h,092h,095h,092h,091h,093h,090h,094h,093h,092h,09ch,0a0h,097h,09eh; tile 57h
	defb 078h,02ah,0c4h,0b8h,078h,02ah,0c5h,0beh,078h,02ah,0c6h,0beh,07dh,075h,075h,075h; tile 58h
	defb 0bfh,0b9h,0bdh,0b8h,0bch,0bfh,0b8h,0beh,0bch,0c2h,0beh,0beh,075h,075h,075h,075h; tile 59h
	defb 0c3h,0c0h,0beh,0cch,0b8h,0bbh,0c2h,0d5h,0beh,0bfh,0beh,0d6h,075h,075h,075h,075h; tile 5Ah
	defb 09ah,092h,092h,092h,091h,090h,091h,095h,092h,093h,092h,094h,075h,075h,075h,075h; tile 5Bh
	defb 091h,092h,0a2h,03dh,092h,092h,0a3h,03dh,093h,092h,0a4h,03dh,098h,09eh,0a5h,03dh; tile 5Ch
	defb 093h,092h,0a2h,03eh,092h,092h,0a3h,03fh,091h,093h,0a4h,03dh,09fh,09eh,0a5h,03dh; tile 5Dh
	defb 092h,092h,0a2h,03dh,091h,095h,0a3h,03dh,094h,092h,0a4h,03dh,09eh,098h,0a5h,03dh; tile 5Eh
	defb 092h,094h,0a2h,03eh,093h,091h,0a3h,03fh,092h,090h,0a4h,03dh,09fh,0a0h,0a5h,03dh; tile 5Fh
	defb 092h,091h,095h,09bh,093h,092h,096h,090h,091h,095h,092h,094h,098h,098h,09eh,09dh; tile 60h
	defb 0cdh,0beh,0b8h,0beh,0d9h,0beh,0bah,0bdh,0dah,0c2h,0beh,0bfh,0dbh,0beh,0bah,0bah; tile 61h
	defb 0beh,0c3h,0beh,0beh,0bfh,0beh,0c2h,0b9h,0bah,0bfh,0bbh,0beh,0bfh,0b8h,0beh,0beh; tile 62h
	defb 0b8h,0c8h,051h,077h,0beh,0c9h,051h,077h,0c3h,0cah,051h,077h,0beh,0cbh,051h,077h; tile 63h
	defb 096h,092h,092h,09bh,090h,093h,094h,093h,092h,091h,091h,095h,09eh,09fh,09eh,09dh; tile 64h
	defb 0cdh,0bdh,0c3h,0beh,0d9h,0b8h,0b9h,0bah,0d8h,0beh,0c2h,0bch,0d9h,0bfh,0c3h,0c0h; tile 65h
	defb 0c2h,0bch,0b8h,0beh,0b8h,0c3h,0bah,0bfh,0bah,0bfh,0c1h,0beh,0c0h,0beh,0bdh,0beh; tile 66h
	defb 0c2h,0c8h,052h,077h,0beh,0c9h,053h,077h,0bfh,0cah,054h,077h,0beh,0cbh,055h,077h; tile 67h
	defb 092h,091h,095h,09bh,096h,092h,092h,093h,091h,095h,094h,092h,075h,075h,075h,075h; tile 68h
	defb 0cdh,0bch,0bfh,0c2h,0d9h,0beh,0bdh,0bfh,0dah,0c2h,0bch,0bfh,075h,075h,075h,075h; tile 69h
	defb 0beh,0bch,0bfh,0c2h,0b8h,0beh,0beh,0bfh,0beh,0c0h,0c3h,0bfh,075h,075h,075h,075h; tile 6Ah
	defb 0b8h,0c8h,051h,077h,0beh,0c9h,051h,077h,0c2h,0cah,051h,077h,075h,075h,075h,07eh; tile 6Bh
	defb 038h,0a8h,092h,096h,038h,0a9h,095h,091h,038h,0aah,091h,092h,038h,0abh,09eh,09fh; tile 6Ch
	defb 03bh,0a8h,092h,093h,03ch,0a9h,093h,092h,038h,0aah,095h,094h,038h,0abh,0a0h,098h; tile 6Dh
	defb 038h,0a8h,092h,094h,038h,0a9h,091h,092h,038h,0aah,096h,090h,038h,0abh,09eh,0a0h; tile 6Eh
	defb 03bh,0a8h,091h,096h,03ch,0a9h,096h,092h,038h,0aah,091h,095h,038h,0abh,09eh,099h; tile 6Fh
	defb 09ah,092h,091h,095h,091h,095h,090h,092h,090h,094h,096h,093h,09ch,09eh,0a0h,09fh; tile 70h
	defb 092h,094h,090h,09bh,093h,092h,092h,093h,090h,094h,094h,096h,098h,0a0h,09eh,09dh; tile 71h
	defb 029h,0feh,028h,029h,027h,0dfh,027h,0f6h,0aeh,0afh,0b0h,0b1h,097h,09eh,0a0h,09fh; tile 72h
	defb 028h,029h,0f6h,028h,027h,027h,002h,0f6h,0aeh,0afh,0b0h,0b1h,091h,095h,09eh,0a0h; tile 73h
	defb 09ah,093h,093h,092h,090h,092h,091h,095h,092h,091h,093h,092h,075h,075h,075h,075h; tile 74h
	defb 090h,092h,096h,09bh,096h,093h,092h,090h,094h,092h,091h,096h,075h,075h,075h,075h; tile 75h
	defb 02ah,007h,003h,008h,02ah,004h,005h,009h,02ah,002h,001h,014h,02ah,002h,011h,01dh; tile 76h
	defb 028h,0f6h,04eh,077h,027h,027h,04fh,077h,0aeh,0b3h,051h,077h,09fh,0a3h,051h,077h; tile 77h
	defb 045h,002h,001h,020h,046h,00eh,001h,022h,047h,002h,001h,022h,048h,002h,001h,020h; tile 78h
	defb 02ah,00eh,001h,022h,02ah,002h,001h,020h,02ah,002h,00fh,022h,02ah,00eh,001h,022h; tile 79h
	defb 092h,0a2h,052h,077h,093h,0a3h,053h,077h,091h,0a4h,054h,077h,0a0h,0a5h,055h,077h; tile 7Ah
	defb 090h,0a2h,051h,077h,091h,0a3h,051h,077h,092h,0a4h,051h,077h,09eh,0a5h,051h,077h; tile 7Bh
	defb 016h,001h,001h,05eh,017h,001h,00fh,05fh,016h,00fh,011h,060h,017h,00fh,001h,061h; tile 7Ch
	defb 017h,001h,011h,062h,017h,00fh,00fh,062h,017h,001h,001h,062h,016h,001h,001h,062h; tile 7Dh
	defb 017h,001h,001h,05eh,016h,001h,00fh,05fh,017h,001h,00fh,060h,017h,001h,011h,061h; tile 7Eh
	defb 001h,00fh,001h,020h,011h,001h,001h,022h,001h,001h,001h,022h,019h,018h,018h,01ah; tile 7Fh
	defb 02ah,007h,003h,00ah,02ah,004h,005h,00bh,02ah,00eh,001h,020h,02ah,002h,011h,022h; tile 80h
	defb 006h,007h,003h,008h,005h,004h,004h,009h,001h,001h,00fh,015h,011h,001h,001h,015h; tile 81h
	defb 006h,007h,003h,008h,004h,004h,005h,009h,0b6h,001h,001h,014h,001h,001h,011h,015h; tile 82h
	defb 006h,007h,003h,008h,004h,004h,004h,009h,00fh,001h,011h,015h,011h,001h,00fh,015h; tile 83h
	defb 017h,001h,05eh,077h,017h,00fh,05fh,077h,016h,001h,060h,077h,017h,001h,061h,077h; tile 84h
	defb 017h,001h,062h,077h,017h,00fh,062h,077h,017h,001h,062h,077h,016h,00fh,062h,077h; tile 85h
	defb 017h,001h,062h,077h,016h,001h,062h,077h,017h,001h,062h,077h,017h,011h,062h,079h; tile 86h
	defb 03ah,03ah,03ah,0f5h,0f8h,0f9h,0f9h,0f9h,0fbh,0fch,072h,074h,02eh,02eh,050h,077h; tile 87h
	defb 006h,007h,003h,00ah,004h,004h,005h,00bh,011h,001h,00fh,020h,001h,011h,00fh,022h; tile 88h
	defb 006h,007h,003h,008h,004h,004h,005h,009h,001h,001h,011h,015h,001h,001h,001h,010h; tile 89h
	defb 006h,002h,001h,022h,004h,002h,00fh,020h,011h,001h,001h,022h,001h,00fh,001h,020h; tile 8Ah
	defb 090h,096h,092h,096h,092h,093h,094h,092h,093h,091h,095h,090h,070h,098h,09eh,0a0h; tile 8Bh
	defb 092h,090h,092h,095h,090h,091h,095h,092h,092h,092h,093h,094h,075h,075h,075h,076h; tile 8Ch
	defb 092h,092h,095h,071h,091h,095h,0a1h,03dh,093h,096h,0a2h,03dh,09eh,098h,0a5h,03dh; tile 8Dh
	defb 026h,023h,023h,025h,017h,00fh,001h,020h,016h,001h,001h,022h,017h,001h,011h,020h; tile 8Eh
	defb 091h,095h,0a6h,0adh,092h,093h,090h,092h,096h,094h,096h,090h,075h,075h,075h,075h; tile 8Fh
	defb 017h,001h,001h,022h,017h,011h,001h,020h,016h,001h,00fh,022h,017h,001h,001h,022h; tile 90h
	defb 026h,024h,023h,025h,017h,001h,00fh,015h,016h,00fh,001h,015h,017h,001h,001h,01dh; tile 91h
	defb 023h,023h,023h,025h,00fh,001h,011h,015h,001h,00fh,001h,015h,019h,018h,018h,01ah; tile 92h
	defb 0aeh,0afh,0b0h,0b1h,090h,092h,091h,095h,092h,093h,096h,094h,09ch,09eh,098h,09fh; tile 93h
	defb 016h,011h,001h,022h,017h,00fh,011h,022h,017h,001h,001h,020h,021h,018h,018h,01ah; tile 94h
	defb 017h,001h,00fh,020h,017h,011h,00fh,022h,017h,001h,001h,022h,017h,00fh,001h,020h; tile 95h
	defb 0aeh,0afh,0b0h,0b1h,092h,091h,095h,096h,090h,092h,094h,092h,0a0h,09eh,09fh,071h; tile 96h
	defb 078h,045h,0a8h,091h,078h,046h,0a9h,094h,078h,047h,0aah,093h,078h,048h,0abh,0a0h; tile 97h
	defb 078h,043h,028h,028h,078h,044h,0f6h,027h,078h,02ah,0b2h,0aeh,078h,02ah,0a8h,091h; tile 98h
	defb 024h,023h,023h,025h,001h,00fh,011h,022h,001h,001h,00fh,020h,019h,019h,018h,01ah; tile 99h
	defb 006h,007h,003h,008h,005h,004h,004h,009h,001h,001h,011h,014h,019h,018h,019h,01ah; tile 9Ah
	defb 006h,007h,003h,008h,004h,004h,005h,009h,001h,001h,00fh,015h,018h,019h,018h,01ah; tile 9Bh
	defb 049h,00eh,001h,020h,04ah,002h,001h,022h,04bh,002h,00fh,022h,04ch,0b5h,018h,01ah; tile 9Ch
	defb 078h,02ah,00eh,022h,078h,02ah,002h,020h,078h,02ah,002h,022h,078h,02ah,00eh,022h; tile 9Dh
	defb 006h,007h,003h,008h,004h,004h,005h,009h,001h,001h,011h,010h,018h,019h,018h,01ah; tile 9Eh
	defb 0d3h,0cfh,052h,077h,0beh,0c9h,053h,077h,0c3h,0cah,054h,077h,0beh,0cbh,055h,077h; tile 9Fh
	defb 049h,002h,00fh,015h,04ah,002h,001h,015h,04bh,00eh,00fh,014h,04ch,002h,001h,015h; tile A0h
	defb 02ah,002h,001h,015h,02ah,00eh,00fh,015h,02ah,002h,00fh,015h,02ah,002h,001h,015h; tile A1h
	defb 011h,001h,00fh,062h,001h,00fh,011h,062h,011h,001h,00fh,062h,001h,00fh,001h,062h; tile A2h
	defb 080h,080h,078h,02ah,080h,080h,078h,02ah,080h,080h,078h,02ah,07ah,07ah,07bh,02ah; tile A3h
	defb 00fh,001h,001h,05eh,011h,001h,00fh,05fh,001h,001h,001h,060h,00fh,001h,011h,061h; tile A4h
	defb 07eh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile A5h
	defb 0e7h,0e8h,0e9h,0eah,0ebh,0ech,0ebh,0ech,0ebh,0ech,0ebh,0ech,0eeh,0edh,0eeh,0edh; tile A6h
	defb 039h,03ah,03ah,0f5h,0efh,0f8h,0f9h,0f9h,0fah,0fbh,0f6h,02bh,02ch,02dh,02eh,02eh; tile A7h
	defb 017h,001h,00fh,01fh,016h,011h,001h,015h,017h,001h,00fh,010h,021h,019h,018h,01ah; tile A8h
	defb 016h,001h,056h,03ah,017h,001h,057h,0f8h,017h,00fh,058h,0fbh,021h,019h,059h,02dh; tile A9h
	defb 056h,03ah,03ah,0f5h,057h,0f8h,0f9h,0f9h,058h,0fbh,029h,02bh,059h,02dh,02eh,02eh; tile AAh
	defb 039h,03ah,0fdh,049h,0f7h,0f8h,0f9h,04ah,0fah,0fbh,0fch,04bh,02ch,02eh,02eh,04ch; tile ABh
	defb 062h,077h,080h,080h,062h,077h,080h,080h,062h,077h,080h,080h,062h,079h,07ah,07ah; tile ACh
	defb 0f2h,074h,075h,075h,062h,077h,080h,080h,062h,077h,080h,080h,062h,077h,080h,080h; tile ADh
	defb 075h,075h,076h,0f1h,080h,080h,078h,02ah,080h,080h,078h,02ah,080h,080h,078h,02ah; tile AEh
	defb 00ch,007h,003h,062h,00dh,004h,004h,062h,017h,001h,011h,062h,016h,00fh,001h,062h; tile AFh
	defb 023h,023h,023h,025h,0b6h,011h,001h,010h,001h,001h,00fh,015h,075h,075h,075h,075h; tile B0h
	defb 023h,023h,023h,025h,001h,00fh,001h,015h,00fh,001h,011h,014h,075h,075h,075h,075h; tile B1h
	defb 0d2h,0d3h,0d2h,0cfh,0bah,0bfh,0bah,0d0h,0c3h,0c2h,0bch,0d6h,0bdh,0beh,0c0h,0d5h; tile B2h
	defb 01ch,00fh,001h,062h,001h,011h,001h,062h,00fh,001h,001h,062h,075h,075h,075h,076h; tile B3h
	defb 006h,007h,003h,056h,005h,004h,004h,057h,001h,00fh,011h,058h,019h,018h,019h,059h; tile B4h
	defb 039h,02bh,069h,064h,0f7h,0f8h,06bh,065h,0fah,0fbh,06bh,065h,02ch,02dh,06dh,067h; tile B5h
	defb 064h,06ah,03ah,0f5h,068h,06ch,0f9h,0f9h,066h,06ch,0fch,02bh,067h,06eh,02eh,02eh; tile B6h
	defb 026h,023h,023h,023h,021h,018h,019h,018h,028h,029h,028h,029h,027h,0f6h,027h,027h; tile B7h
	defb 023h,024h,023h,023h,019h,019h,018h,019h,028h,029h,028h,0f6h,0f6h,027h,029h,027h; tile B8h
	defb 078h,02ah,0a8h,094h,078h,02ah,0a9h,092h,078h,02ah,0aah,091h,078h,02ah,0abh,09fh; tile B9h
	defb 0aeh,0ach,094h,090h,092h,093h,090h,096h,091h,090h,094h,092h,075h,075h,075h,075h; tile BAh
	defb 023h,023h,023h,025h,018h,019h,018h,01ah,028h,0f6h,028h,029h,027h,029h,027h,027h; tile BBh
	defb 0aeh,0afh,0b0h,0b1h,090h,091h,095h,096h,091h,096h,090h,092h,074h,075h,075h,075h; tile BCh
	defb 0aeh,0afh,0b0h,0b1h,092h,093h,090h,096h,091h,095h,096h,093h,075h,075h,075h,075h; tile BDh
	defb 0aeh,0afh,0b0h,0b1h,092h,091h,095h,090h,090h,094h,093h,093h,075h,075h,075h,075h; tile BEh
	defb 006h,007h,003h,008h,004h,004h,005h,009h,0b6h,001h,00fh,015h,018h,019h,018h,01ah; tile BFh
	defb 001h,011h,001h,015h,00fh,001h,001h,015h,0b6h,001h,00fh,015h,00fh,001h,001h,014h; tile C0h
	defb 017h,0b6h,00fh,015h,017h,001h,011h,015h,016h,001h,001h,015h,017h,00fh,001h,015h; tile C1h
	defb 039h,03ah,03ah,0f5h,0f7h,0f8h,0f9h,0f9h,0fah,0fbh,029h,0f6h,0f7h,0f6h,029h,029h; tile C2h
	defb 006h,007h,003h,008h,004h,004h,004h,009h,00fh,001h,011h,015h,011h,001h,00fh,0f3h; tile C3h
	defb 026h,023h,023h,025h,016h,00fh,011h,015h,017h,001h,00fh,015h,017h,001h,001h,0f3h; tile C4h
; A655h. Tile set base. 42 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map).
tileset_zanzibar_b2_3:
	defb 02fh,0f8h,03ah,03ah,032h,0feh,0f7h,0f7h,0fdh,0f6h,029h,029h,044h,0fbh,0fch,0fbh; tile 00h
	defb 0f3h,03ah,03ah,0f8h,0f4h,0feh,0f7h,0f7h,0f5h,0f6h,0f9h,0ffh,0fah,0fbh,0fch,0fbh; tile 01h
	defb 039h,03ah,03ah,05bh,0f4h,0feh,0f7h,05ah,0f5h,0f6h,029h,05ch,0fah,0fbh,0fch,05dh; tile 02h
	defb 02ah,085h,088h,088h,02ah,082h,081h,081h,02ah,082h,081h,081h,02ah,085h,088h,088h; tile 03h
	defb 045h,082h,082h,082h,046h,082h,081h,081h,047h,082h,081h,081h,048h,085h,088h,088h; tile 04h
	defb 084h,082h,082h,082h,086h,089h,089h,081h,086h,081h,081h,081h,087h,088h,088h,088h; tile 05h
	defb 084h,082h,082h,05eh,086h,081h,081h,05fh,086h,081h,081h,060h,087h,088h,088h,061h; tile 06h
	defb 045h,082h,081h,081h,046h,082h,081h,081h,047h,085h,088h,088h,075h,075h,075h,075h; tile 07h
	defb 02ah,082h,081h,081h,02ah,082h,081h,081h,02ah,085h,088h,088h,02ah,082h,081h,081h; tile 08h
	defb 086h,081h,081h,081h,086h,081h,081h,081h,087h,088h,088h,088h,086h,081h,081h,081h; tile 09h
	defb 086h,081h,081h,062h,086h,081h,081h,062h,087h,088h,088h,062h,086h,081h,081h,062h; tile 0Ah
	defb 087h,088h,088h,062h,086h,081h,081h,062h,086h,081h,081h,062h,087h,088h,088h,062h; tile 0Bh
	defb 045h,082h,081h,081h,046h,085h,088h,088h,047h,082h,081h,081h,048h,082h,081h,081h; tile 0Ch
	defb 086h,081h,081h,081h,087h,088h,088h,088h,086h,081h,081h,081h,086h,081h,081h,081h; tile 0Dh
	defb 086h,081h,081h,05eh,087h,088h,088h,05fh,086h,081h,081h,060h,086h,081h,081h,061h; tile 0Eh
	defb 086h,081h,081h,05eh,086h,081h,081h,05fh,087h,088h,088h,060h,075h,075h,075h,075h; tile 0Fh
	defb 039h,03ah,0eeh,03ah,0f4h,0feh,0f7h,0f7h,0f5h,0f6h,0f9h,0ffh,0fah,0fbh,0fch,0fbh; tile 10h
	defb 086h,081h,081h,081h,086h,081h,081h,081h,087h,088h,088h,088h,075h,075h,091h,090h; tile 11h
	defb 086h,081h,081h,081h,086h,081h,081h,081h,087h,088h,088h,088h,090h,092h,075h,075h; tile 12h
	defb 086h,089h,089h,081h,086h,081h,081h,081h,087h,088h,088h,088h,086h,081h,081h,081h; tile 13h
	defb 087h,088h,088h,088h,086h,081h,081h,081h,086h,081h,081h,081h,087h,088h,088h,088h; tile 14h
	defb 045h,082h,081h,081h,046h,085h,088h,088h,047h,082h,081h,081h,075h,075h,075h,075h; tile 15h
	defb 086h,081h,081h,081h,087h,088h,088h,088h,086h,081h,081h,081h,075h,075h,075h,075h; tile 16h
	defb 086h,081h,081h,05eh,087h,088h,088h,05fh,086h,081h,081h,060h,075h,075h,075h,075h; tile 17h
	defb 086h,081h,081h,081h,086h,081h,081h,081h,087h,088h,088h,088h,075h,075h,075h,075h; tile 18h
	defb 0f3h,0eeh,03ah,0f8h,0f4h,0feh,0f7h,0f7h,0f5h,0f6h,0efh,029h,0fah,0fbh,0fch,0fbh; tile 19h
	defb 039h,03ah,0eeh,0f8h,0f4h,0feh,0f7h,0f7h,0f5h,0f6h,029h,0efh,0fah,0fbh,0fch,0fbh; tile 1Ah
	defb 0f3h,03ah,0eeh,03ah,0f4h,0feh,0f7h,0f7h,0f5h,0f6h,0f9h,0ffh,0fah,0fbh,0fch,0fbh; tile 1Bh
	defb 077h,080h,080h,080h,077h,080h,080h,080h,077h,080h,080h,080h,079h,07ah,07ah,07ah; tile 1Ch
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,07ah,07ah,07ah,07ah; tile 1Dh
	defb 080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,07ah,07ah,07ah,07bh; tile 1Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 1Fh
	defb 080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h; tile 20h
	defb 077h,080h,080h,080h,077h,080h,080h,080h,077h,080h,080h,080h,077h,080h,080h,080h; tile 21h
	defb 077h,080h,080h,080h,077h,080h,080h,080h,077h,080h,080h,080h,07eh,080h,080h,080h; tile 22h
	defb 080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,07dh; tile 23h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,07ch; tile 24h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,07fh,080h,080h,080h; tile 25h
	defb 086h,081h,081h,081h,087h,088h,088h,088h,086h,081h,081h,081h,075h,075h,091h,090h; tile 26h
	defb 086h,081h,081h,081h,087h,088h,088h,088h,086h,081h,081h,081h,090h,092h,075h,075h; tile 27h
	defb 02fh,0f8h,03ah,0eeh,032h,0feh,0f7h,0f7h,0fdh,0f6h,0f9h,0ffh,044h,0fbh,0fch,0fbh; tile 28h
	defb 0f3h,0eeh,03ah,05bh,0f4h,0feh,0f7h,05ah,0f5h,0f6h,029h,05ch,0fah,0fbh,0fch,05dh; tile 29h
; A8F5h. Tile set base. 128 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 7Fh.
tileset_tower_floor_10_0:
	defb 02eh,001h,001h,001h,041h,013h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 00h
	defb 055h,031h,031h,051h,048h,033h,033h,040h,049h,059h,059h,05ah,04ah,04bh,04bh,04ch; tile 01h
	defb 030h,031h,031h,051h,032h,033h,033h,040h,058h,059h,059h,05ah,050h,04bh,04bh,04ch; tile 02h
	defb 055h,051h,030h,051h,048h,040h,032h,040h,049h,040h,032h,040h,04ah,04ch,050h,04ch; tile 03h
	defb 041h,004h,004h,004h,041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h; tile 04h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 05h
	defb 004h,004h,004h,034h,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 06h
	defb 045h,004h,001h,001h,043h,004h,001h,001h,044h,004h,001h,001h,04dh,004h,001h,001h; tile 07h
	defb 030h,051h,030h,051h,032h,040h,032h,040h,032h,040h,032h,040h,050h,04ch,050h,04ch; tile 08h
	defb 030h,051h,030h,03bh,032h,040h,032h,03ch,032h,040h,032h,03dh,050h,04ch,050h,03eh; tile 09h
	defb 064h,062h,062h,067h,065h,060h,06ah,068h,065h,060h,063h,068h,066h,061h,061h,069h; tile 0Ah
	defb 030h,031h,031h,03bh,032h,033h,033h,03ch,058h,059h,059h,03dh,050h,04bh,04bh,03eh; tile 0Bh
	defb 004h,004h,004h,035h,001h,001h,001h,036h,001h,001h,001h,037h,001h,001h,001h,052h; tile 0Ch
	defb 075h,076h,076h,076h,078h,080h,080h,080h,078h,080h,080h,080h,07ah,070h,070h,070h; tile 0Dh
	defb 076h,076h,076h,076h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,070h; tile 0Eh
	defb 076h,076h,076h,077h,080h,080h,080h,079h,080h,080h,080h,079h,070h,070h,070h,07bh; tile 0Fh
	defb 001h,001h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 10h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 11h
	defb 041h,004h,004h,004h,041h,004h,001h,001h,041h,004h,001h,001h,076h,076h,076h,076h; tile 12h
	defb 004h,004h,004h,034h,001h,001h,001h,034h,001h,001h,001h,034h,076h,076h,076h,076h; tile 13h
	defb 075h,076h,076h,077h,078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h; tile 14h
	defb 004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h; tile 15h
	defb 076h,076h,076h,076h,080h,080h,080h,080h,080h,080h,080h,080h,074h,080h,080h,073h; tile 16h
	defb 078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h; tile 17h
	defb 078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h,07ah,070h,070h,07bh; tile 18h
	defb 041h,004h,001h,001h,041h,004h,001h,001h,041h,004h,001h,001h,076h,076h,076h,076h; tile 19h
	defb 001h,001h,001h,035h,001h,001h,001h,036h,001h,001h,001h,037h,001h,001h,001h,052h; tile 1Ah
	defb 078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,071h; tile 1Bh
	defb 078h,080h,080h,079h,078h,080h,080h,079h,078h,080h,080h,079h,072h,080h,080h,079h; tile 1Ch
	defb 001h,001h,001h,003h,001h,001h,001h,001h,001h,001h,001h,001h,076h,076h,076h,076h; tile 1Dh
	defb 001h,001h,001h,02fh,001h,001h,001h,034h,001h,001h,001h,034h,001h,001h,001h,034h; tile 1Eh
	defb 030h,051h,030h,051h,032h,07ch,07ch,040h,032h,040h,032h,040h,050h,04ch,050h,04ch; tile 1Fh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0ceh,0bah,0aeh,0aeh,0cfh,0a5h,0a3h,0a3h; tile 20h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0aeh,0bah,0aeh,0aeh,0a3h,0a5h,0a3h,0a3h; tile 21h
	defb 004h,004h,004h,004h,001h,001h,001h,001h,001h,001h,001h,001h,07eh,07dh,07dh,07fh; tile 22h
	defb 006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,07eh,07dh,07dh,07fh; tile 23h
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,07ah,070h,070h,070h; tile 24h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,070h; tile 25h
	defb 080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h,070h,070h,070h,07bh; tile 26h
	defb 075h,076h,076h,076h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 27h
	defb 076h,076h,076h,077h,080h,080h,080h,079h,080h,080h,080h,079h,080h,080h,080h,079h; tile 28h
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h; tile 29h
	defb 041h,006h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h; tile 2Ah
	defb 045h,006h,005h,035h,043h,006h,005h,036h,044h,006h,005h,037h,04dh,006h,005h,052h; tile 2Bh
	defb 006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,077h; tile 2Ch
	defb 005h,005h,005h,011h,005h,005h,005h,005h,005h,005h,005h,005h,02ah,005h,005h,03fh; tile 2Dh
	defb 006h,006h,005h,011h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 2Eh
	defb 041h,006h,005h,035h,041h,006h,005h,036h,041h,006h,005h,037h,041h,006h,005h,052h; tile 2Fh
	defb 041h,006h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile 30h
	defb 041h,006h,005h,03fh,041h,006h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile 31h
	defb 02ah,005h,005h,011h,041h,012h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h; tile 32h
	defb 041h,012h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile 33h
	defb 02ah,005h,005h,034h,041h,012h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile 34h
	defb 045h,006h,005h,034h,043h,006h,005h,034h,044h,006h,005h,034h,04dh,006h,005h,034h; tile 35h
	defb 041h,006h,005h,011h,041h,006h,005h,005h,041h,006h,005h,005h,076h,076h,076h,076h; tile 36h
	defb 005h,005h,005h,011h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,076h; tile 37h
	defb 078h,080h,080h,080h,078h,080h,080h,080h,078h,080h,080h,080h,072h,080h,080h,080h; tile 38h
	defb 031h,051h,064h,062h,033h,040h,065h,060h,059h,05ah,065h,060h,04bh,04ch,066h,061h; tile 39h
	defb 062h,067h,030h,031h,06ah,068h,032h,033h,063h,068h,059h,059h,061h,069h,050h,04bh; tile 3Ah
	defb 0b2h,081h,081h,081h,0b2h,090h,090h,090h,0c1h,082h,082h,082h,0b2h,082h,082h,082h; tile 3Bh
	defb 081h,081h,081h,081h,090h,090h,090h,090h,082h,082h,082h,082h,082h,082h,082h,082h; tile 3Ch
	defb 080h,080h,080h,0b1h,080h,080h,080h,0b1h,0aeh,0bah,0aeh,0bbh,0a3h,0a5h,0a3h,0a7h; tile 3Dh
	defb 085h,082h,082h,082h,093h,090h,090h,090h,083h,082h,082h,082h,083h,082h,082h,082h; tile 3Eh
	defb 089h,081h,081h,081h,090h,090h,090h,090h,082h,082h,082h,082h,082h,082h,082h,082h; tile 3Fh
	defb 0b0h,080h,080h,080h,0b0h,080h,080h,080h,0b9h,0bah,0aeh,0aeh,0aah,0a5h,0a3h,0a3h; tile 40h
	defb 083h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h; tile 41h
	defb 080h,080h,080h,0b1h,080h,080h,080h,0b1h,080h,080h,080h,0b1h,080h,080h,080h,0b1h; tile 42h
	defb 0b0h,080h,080h,080h,0b0h,080h,080h,080h,0b0h,080h,080h,0bdh,0b0h,080h,080h,0b1h; tile 43h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0afh,080h,080h,080h,0b0h,080h,080h,080h; tile 44h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,0c6h,0c8h,0c7h,0c7h,0b7h,0a2h,0a3h,0a3h; tile 45h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,0c7h,0c8h,0c7h,0c7h,0a3h,0a2h,0a3h,0a3h; tile 46h
	defb 0b0h,080h,080h,080h,0b0h,080h,080h,080h,0b0h,080h,080h,080h,0b0h,080h,080h,080h; tile 47h
	defb 081h,081h,081h,0c0h,090h,090h,090h,0c0h,082h,082h,082h,0c0h,082h,082h,082h,0c0h; tile 48h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,075h,076h,076h,076h; tile 49h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h; tile 4Ah
	defb 0b2h,082h,082h,082h,0b2h,082h,082h,082h,0c1h,082h,082h,082h,0b2h,082h,082h,082h; tile 4Bh
	defb 0b2h,082h,082h,082h,0b2h,082h,082h,082h,0c1h,082h,082h,082h,076h,076h,076h,076h; tile 4Ch
	defb 005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h; tile 4Dh
	defb 006h,006h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h,076h,076h,076h,076h; tile 4Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,076h,076h,076h,076h; tile 4Fh
	defb 083h,081h,081h,081h,093h,090h,090h,090h,083h,082h,082h,082h,099h,082h,082h,09ah; tile 50h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,0c7h,0c8h,0c7h,0b6h,0a3h,0a2h,0a3h,0b8h; tile 51h
	defb 083h,082h,082h,082h,083h,082h,082h,082h,083h,082h,082h,082h,076h,076h,076h,077h; tile 52h
	defb 0b0h,080h,080h,0b1h,0b0h,080h,080h,0b1h,0b0h,080h,080h,0b1h,076h,076h,076h,077h; tile 53h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,098h,082h,082h,082h; tile 54h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,09ah; tile 55h
	defb 0b0h,080h,080h,080h,0b0h,080h,080h,080h,0b0h,080h,080h,080h,075h,076h,076h,076h; tile 56h
	defb 080h,080h,080h,0b1h,080h,080h,080h,0b1h,080h,080h,080h,0b1h,076h,076h,076h,076h; tile 57h
	defb 0b0h,080h,080h,080h,0b0h,080h,080h,080h,0b0h,080h,080h,080h,076h,076h,076h,076h; tile 58h
	defb 085h,082h,082h,082h,083h,082h,082h,082h,083h,082h,082h,082h,083h,082h,082h,082h; tile 59h
	defb 055h,031h,031h,051h,048h,07ch,07ch,040h,049h,07ch,07ch,040h,04ah,04bh,04bh,04ch; tile 5Ah
	defb 030h,031h,031h,051h,032h,07ch,07ch,040h,032h,07ch,07ch,040h,050h,04bh,04bh,04ch; tile 5Bh
	defb 030h,031h,031h,03bh,032h,07ch,07ch,03ch,032h,07ch,07ch,03dh,050h,04bh,04bh,03eh; tile 5Ch
	defb 030h,031h,031h,051h,032h,033h,033h,040h,032h,033h,033h,040h,050h,04bh,04bh,04ch; tile 5Dh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0bdh,080h,080h,080h,0b1h; tile 5Eh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 5Fh
	defb 02ah,005h,005h,03fh,041h,012h,005h,034h,041h,006h,005h,034h,041h,006h,005h,034h; tile 60h
	defb 031h,031h,031h,03bh,033h,07ch,07ch,03ch,033h,07ch,07ch,03dh,04bh,04bh,04bh,03eh; tile 61h
	defb 030h,031h,031h,051h,0fdh,033h,033h,040h,032h,033h,033h,040h,050h,04bh,04bh,04ch; tile 62h
	defb 006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,076h; tile 63h
	defb 006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 64h
	defb 055h,051h,030h,031h,048h,040h,032h,033h,049h,040h,032h,033h,04ah,04ch,050h,04bh; tile 65h
	defb 006h,006h,006h,034h,005h,005h,005h,034h,005h,005h,005h,034h,076h,076h,076h,076h; tile 66h
	defb 005h,005h,005h,03fh,005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h; tile 67h
	defb 005h,005h,005h,035h,005h,005h,005h,036h,005h,005h,005h,037h,005h,005h,005h,052h; tile 68h
	defb 041h,006h,006h,006h,041h,006h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h; tile 69h
	defb 006h,006h,006h,035h,005h,005h,005h,036h,005h,005h,005h,037h,005h,005h,005h,052h; tile 6Ah
	defb 006h,006h,005h,011h,005h,005h,005h,005h,005h,005h,005h,005h,076h,076h,076h,076h; tile 6Bh
	defb 045h,006h,005h,005h,043h,006h,005h,005h,044h,006h,005h,005h,04dh,006h,005h,005h; tile 6Ch
	defb 045h,006h,005h,035h,043h,006h,005h,036h,044h,006h,005h,037h,04dh,006h,005h,052h; tile 6Dh
	defb 02ah,005h,005h,005h,041h,012h,005h,005h,041h,006h,005h,005h,041h,006h,005h,005h; tile 6Eh
	defb 006h,006h,006h,034h,005h,005h,005h,034h,005h,005h,005h,034h,005h,005h,005h,034h; tile 6Fh
	defb 0f9h,0fah,0fbh,0fch,0f0h,0f1h,0f0h,0f1h,0f0h,0f1h,0f0h,0f1h,0f3h,0f2h,0f3h,0f2h; tile 70h
	defb 0f9h,0fah,0fbh,0fch,0f0h,0f5h,0f6h,0f1h,0f0h,0f7h,0f8h,0f1h,0f3h,0f2h,0f3h,0f2h; tile 71h
	defb 030h,031h,031h,031h,0fdh,033h,033h,033h,058h,059h,059h,059h,050h,04bh,04bh,04bh; tile 72h
	defb 030h,051h,030h,051h,0fdh,040h,032h,040h,032h,040h,032h,040h,050h,04ch,050h,04ch; tile 73h
	defb 031h,031h,031h,051h,033h,033h,033h,040h,059h,059h,059h,05ah,04bh,04bh,04bh,04ch; tile 74h
	defb 030h,031h,031h,031h,032h,033h,033h,033h,058h,059h,059h,059h,050h,04bh,04bh,04bh; tile 75h
	defb 031h,031h,031h,03bh,033h,033h,033h,03ch,059h,059h,059h,03dh,04bh,04bh,04bh,03eh; tile 76h
	defb 031h,051h,030h,051h,033h,040h,032h,040h,033h,040h,032h,040h,04bh,04ch,050h,04ch; tile 77h
	defb 031h,031h,031h,051h,033h,07ch,07ch,040h,033h,07ch,07ch,040h,04bh,04bh,04bh,04ch; tile 78h
	defb 030h,031h,031h,031h,032h,07ch,07ch,033h,032h,07ch,07ch,033h,050h,04bh,04bh,04bh; tile 79h
	defb 055h,051h,030h,051h,048h,040h,032h,040h,049h,040h,032h,040h,04ah,04ch,050h,04ch; tile 7Ah
	defb 006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h; tile 7Bh
	defb 076h,076h,076h,076h,020h,020h,020h,020h,020h,020h,020h,020h,070h,070h,070h,070h; tile 7Ch
	defb 076h,076h,076h,077h,020h,020h,020h,079h,020h,020h,020h,079h,070h,070h,070h,07bh; tile 7Dh
	defb 075h,076h,076h,076h,078h,020h,020h,020h,078h,020h,020h,020h,07ah,070h,070h,070h; tile 7Eh
	defb 006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,075h,076h,076h,076h; tile 7Fh
; B0F5h. Tile set base. 48 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 2Fh.
tileset_tower_floor_10_1:
	defb 038h,026h,065h,061h,072h,027h,064h,044h,038h,026h,064h,044h,038h,027h,064h,034h; tile 00h
	defb 061h,062h,060h,061h,044h,044h,06fh,044h,044h,044h,070h,044h,034h,034h,06eh,034h; tile 01h
	defb 061h,065h,020h,039h,044h,064h,020h,073h,044h,064h,020h,039h,034h,064h,005h,039h; tile 02h
	defb 004h,004h,006h,004h,010h,015h,010h,011h,010h,011h,017h,015h,010h,011h,010h,011h; tile 03h
	defb 038h,026h,064h,008h,038h,027h,064h,007h,038h,026h,064h,007h,038h,027h,064h,007h; tile 04h
	defb 010h,011h,010h,011h,010h,011h,017h,011h,010h,015h,010h,011h,061h,061h,061h,065h; tile 05h
	defb 004h,064h,007h,039h,010h,064h,008h,039h,017h,064h,007h,039h,010h,064h,007h,039h; tile 06h
	defb 012h,013h,010h,011h,010h,011h,010h,011h,010h,011h,010h,011h,010h,011h,010h,011h; tile 07h
	defb 038h,026h,064h,008h,072h,027h,064h,007h,038h,026h,064h,007h,038h,027h,064h,007h; tile 08h
	defb 010h,064h,007h,039h,017h,064h,008h,039h,010h,064h,007h,039h,010h,064h,007h,039h; tile 09h
	defb 010h,064h,007h,039h,010h,064h,008h,073h,010h,064h,007h,039h,017h,064h,007h,039h; tile 0Ah
	defb 004h,004h,006h,004h,010h,016h,017h,011h,010h,015h,010h,011h,010h,011h,010h,016h; tile 0Bh
	defb 038h,027h,064h,008h,072h,026h,064h,007h,038h,027h,064h,007h,038h,026h,065h,061h; tile 0Ch
	defb 010h,011h,010h,011h,010h,011h,017h,011h,010h,015h,010h,011h,061h,061h,062h,060h; tile 0Dh
	defb 010h,064h,007h,039h,010h,064h,008h,073h,010h,064h,007h,039h,061h,065h,007h,039h; tile 0Eh
	defb 004h,004h,006h,004h,017h,011h,010h,016h,010h,011h,017h,011h,010h,016h,010h,011h; tile 0Fh
	defb 010h,011h,010h,011h,010h,011h,017h,011h,010h,016h,010h,011h,017h,011h,010h,011h; tile 10h
	defb 010h,011h,010h,011h,010h,016h,010h,011h,010h,015h,017h,011h,010h,011h,010h,016h; tile 11h
	defb 010h,011h,010h,011h,010h,011h,010h,011h,010h,011h,010h,011h,010h,011h,010h,011h; tile 12h
	defb 010h,011h,010h,05eh,010h,011h,010h,059h,010h,016h,010h,059h,010h,011h,017h,059h; tile 13h
	defb 028h,028h,028h,037h,025h,024h,025h,024h,020h,021h,066h,067h,023h,022h,068h,069h; tile 14h
	defb 012h,013h,012h,013h,010h,011h,010h,016h,017h,011h,010h,011h,010h,011h,010h,011h; tile 15h
	defb 033h,013h,010h,011h,03ah,013h,010h,011h,035h,013h,010h,011h,036h,013h,010h,011h; tile 16h
	defb 010h,011h,010h,059h,017h,011h,010h,059h,010h,011h,010h,059h,010h,011h,017h,059h; tile 17h
	defb 017h,011h,010h,011h,010h,011h,010h,016h,010h,016h,010h,011h,061h,061h,062h,060h; tile 18h
	defb 028h,028h,028h,028h,024h,025h,024h,025h,066h,067h,021h,020h,068h,069h,066h,067h; tile 19h
	defb 028h,028h,028h,028h,024h,025h,024h,025h,066h,067h,020h,021h,068h,069h,023h,022h; tile 1Ah
	defb 010h,011h,010h,05ah,010h,016h,010h,05bh,010h,011h,010h,05ch,010h,011h,010h,05dh; tile 1Bh
	defb 043h,043h,043h,04fh,043h,043h,043h,043h,043h,043h,04fh,043h,056h,056h,056h,056h; tile 1Ch
	defb 063h,063h,043h,054h,063h,063h,04eh,054h,04eh,043h,04fh,054h,056h,056h,056h,057h; tile 1Dh
	defb 032h,013h,010h,011h,032h,013h,010h,011h,032h,013h,010h,011h,032h,013h,010h,011h; tile 1Eh
	defb 010h,011h,010h,014h,010h,011h,017h,011h,017h,011h,010h,011h,010h,011h,010h,015h; tile 1Fh
	defb 050h,051h,051h,051h,053h,043h,043h,043h,053h,043h,04fh,043h,053h,043h,04eh,043h; tile 20h
	defb 051h,051h,051h,051h,043h,04fh,043h,043h,043h,043h,043h,04eh,043h,043h,043h,04fh; tile 21h
	defb 051h,051h,051h,052h,043h,043h,04eh,054h,063h,063h,043h,054h,063h,063h,043h,054h; tile 22h
	defb 05fh,015h,010h,011h,032h,018h,010h,011h,032h,013h,010h,011h,032h,013h,010h,011h; tile 23h
	defb 053h,043h,043h,043h,053h,043h,043h,04fh,053h,04eh,043h,043h,055h,056h,056h,056h; tile 24h
	defb 038h,026h,064h,003h,038h,027h,064h,007h,038h,026h,064h,007h,038h,027h,064h,007h; tile 25h
	defb 012h,013h,06ah,06bh,010h,011h,06ch,06dh,010h,015h,019h,013h,010h,011h,010h,016h; tile 26h
	defb 06ah,06bh,068h,069h,06ch,06dh,06ah,06bh,012h,013h,06ch,06dh,010h,015h,019h,013h; tile 27h
	defb 06ah,06bh,012h,013h,06ch,06dh,012h,011h,012h,013h,012h,011h,012h,011h,010h,011h; tile 28h
	defb 061h,062h,060h,061h,044h,044h,070h,044h,066h,067h,066h,067h,068h,069h,068h,069h; tile 29h
	defb 048h,049h,04ah,004h,04bh,04ch,04dh,013h,019h,013h,012h,013h,010h,011h,010h,011h; tile 2Ah
	defb 049h,04ah,003h,004h,04ch,04dh,012h,011h,012h,013h,012h,011h,010h,011h,010h,011h; tile 2Bh
	defb 06ah,06bh,06ah,06bh,06ch,06dh,06ch,06dh,019h,013h,012h,013h,010h,016h,017h,011h; tile 2Ch
	defb 004h,004h,006h,004h,012h,015h,010h,011h,012h,011h,017h,015h,010h,011h,010h,011h; tile 2Dh
	defb 048h,049h,04ah,048h,04bh,04ch,04dh,04bh,019h,013h,012h,013h,010h,011h,010h,011h; tile 2Eh
	defb 017h,011h,010h,011h,010h,011h,010h,016h,010h,016h,010h,011h,065h,061h,062h,060h; tile 2Fh
; B3F5h. Tile set base. 75 tiles of 16 bytes: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 33h, so the tiles after that are not reached by those ids.
tileset_tower_floor_10_2:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 00h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h; tile 01h
	defb 085h,085h,085h,085h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h; tile 02h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,088h,088h,088h,088h; tile 03h
	defb 083h,083h,083h,083h,086h,082h,082h,082h,086h,082h,082h,082h,086h,082h,082h,082h; tile 04h
	defb 083h,083h,083h,083h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h; tile 05h
	defb 08bh,08ch,08ch,08ch,082h,0ach,0adh,082h,082h,082h,082h,082h,082h,082h,082h,082h; tile 06h
	defb 087h,085h,085h,085h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h; tile 07h
	defb 084h,085h,085h,085h,086h,082h,082h,082h,086h,082h,082h,082h,086h,082h,082h,082h; tile 08h
	defb 085h,085h,085h,085h,082h,082h,082h,082h,082h,082h,082h,082h,081h,081h,081h,081h; tile 09h
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,082h,082h,082h,082h; tile 0Ah
	defb 086h,082h,082h,082h,086h,082h,082h,082h,086h,082h,082h,082h,086h,082h,082h,082h; tile 0Bh
	defb 08dh,08eh,08eh,08fh,08dh,08eh,08eh,08fh,08dh,08eh,08eh,08fh,08dh,08eh,08eh,08fh; tile 0Ch
	defb 089h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h,082h; tile 0Dh
	defb 095h,090h,090h,091h,094h,090h,090h,091h,094h,090h,090h,091h,094h,090h,090h,091h; tile 0Eh
	defb 094h,090h,090h,091h,094h,090h,090h,091h,094h,090h,090h,091h,094h,090h,090h,091h; tile 0Fh
	defb 08ah,082h,082h,082h,086h,082h,082h,082h,04ah,03ah,04ah,04ah,024h,025h,024h,024h; tile 10h
	defb 082h,082h,082h,082h,082h,0aeh,0abh,082h,092h,092h,092h,093h,090h,090h,090h,091h; tile 11h
	defb 086h,082h,082h,082h,086h,082h,082h,082h,02eh,03ah,02eh,02eh,024h,025h,024h,024h; tile 12h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,02eh,03ah,02eh,02eh,024h,025h,024h,024h; tile 13h
	defb 030h,080h,080h,080h,030h,080h,080h,080h,039h,03ah,02eh,02eh,03ch,025h,024h,024h; tile 14h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,02eh,03ah,02eh,02eh,024h,025h,024h,024h; tile 15h
	defb 080h,080h,080h,031h,080h,080h,080h,031h,02eh,03ah,02eh,03bh,024h,025h,024h,027h; tile 16h
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h; tile 17h
	defb 087h,085h,085h,085h,082h,082h,082h,082h,033h,03ah,02eh,02eh,037h,025h,024h,024h; tile 18h
	defb 085h,085h,085h,085h,082h,082h,082h,082h,02eh,03ah,02eh,02eh,024h,025h,024h,024h; tile 19h
	defb 085h,085h,085h,085h,082h,082h,082h,082h,02eh,03ah,02eh,036h,024h,025h,024h,038h; tile 1Ah
	defb 0b0h,0b1h,0b7h,0b8h,0b0h,0b1h,0b7h,0b8h,0b0h,0b1h,0b7h,0b8h,0b2h,0b1h,0b7h,0b8h; tile 1Bh
	defb 08ah,082h,082h,082h,086h,082h,082h,082h,02eh,03ah,02eh,036h,024h,025h,024h,038h; tile 1Ch
	defb 086h,082h,082h,082h,086h,082h,082h,082h,02eh,03ah,02eh,036h,024h,025h,024h,038h; tile 1Dh
	defb 082h,082h,082h,082h,082h,082h,082h,082h,033h,03ah,02eh,02eh,037h,025h,024h,024h; tile 1Eh
	defb 0b7h,0b8h,0b0h,0b1h,0b7h,0b8h,0b0h,0b1h,0b7h,0b8h,0b0h,0b1h,0b7h,0b8h,0b0h,0b1h; tile 1Fh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,03dh,080h,080h,080h,031h; tile 20h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,02fh,080h,080h,080h,030h,080h,080h,080h; tile 21h
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b3h,0b0h,0b1h,0b0h,0b5h; tile 22h
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b4h,0b1h,0b0h,0b1h,0b6h,0b1h,0b0h,0b1h; tile 23h
	defb 080h,080h,080h,031h,080h,080h,080h,031h,080h,080h,080h,031h,080h,080h,080h,031h; tile 24h
	defb 030h,080h,080h,080h,030h,080h,080h,080h,030h,080h,080h,080h,030h,080h,080h,080h; tile 25h
	defb 080h,080h,080h,031h,080h,080h,080h,031h,080h,080h,080h,03eh,080h,080h,080h,04bh; tile 26h
	defb 030h,080h,080h,080h,030h,080h,080h,080h,03fh,080h,080h,080h,029h,080h,080h,080h; tile 27h
	defb 0c4h,0c2h,0c2h,0c8h,0c5h,0c7h,0c0h,0c9h,0c5h,0c3h,0c0h,0c9h,0c6h,0c1h,0c1h,0cah; tile 28h
	defb 054h,055h,054h,055h,056h,057h,056h,057h,050h,051h,050h,051h,050h,051h,050h,051h; tile 29h
	defb 082h,082h,082h,082h,082h,082h,082h,082h,08ah,082h,082h,082h,086h,082h,082h,082h; tile 2Ah
	defb 087h,085h,085h,085h,082h,082h,082h,082h,02eh,03ah,02eh,02eh,024h,025h,024h,024h; tile 2Bh
	defb 089h,082h,082h,082h,082h,082h,082h,082h,04ah,03ah,04ah,04ah,024h,025h,024h,024h; tile 2Ch
	defb 081h,0a2h,0a0h,081h,081h,0a6h,0a3h,081h,081h,081h,081h,081h,082h,082h,082h,082h; tile 2Dh
	defb 081h,0a2h,0a0h,081h,081h,0a5h,0a3h,081h,081h,081h,081h,081h,082h,082h,082h,082h; tile 2Eh
	defb 081h,0a1h,0a0h,081h,081h,0a4h,0a3h,081h,081h,081h,081h,081h,082h,082h,082h,082h; tile 2Fh
	defb 081h,0a2h,0a1h,081h,081h,0a6h,0a4h,081h,081h,081h,081h,081h,082h,082h,082h,082h; tile 30h
	defb 081h,0a2h,0a1h,081h,081h,0a5h,0a4h,081h,081h,081h,081h,081h,082h,082h,082h,082h; tile 31h
	defb 081h,0a1h,0a1h,081h,081h,0a4h,0a4h,081h,081h,081h,081h,081h,082h,082h,082h,082h; tile 32h
	defb 083h,083h,083h,083h,082h,082h,082h,082h,082h,082h,082h,082h,081h,081h,081h,081h; tile 33h
	defb 003h,003h,003h,003h,003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h; tile 34h
	defb 003h,003h,003h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 35h
	defb 003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 36h
	defb 003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h; tile 37h
	defb 006h,003h,003h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 38h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,033h,03ah,02eh,02eh,037h,025h,024h,024h; tile 39h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,02eh,03ah,02eh,02eh,024h,025h,024h,024h; tile 3Ah
	defb 002h,002h,002h,002h,002h,002h,002h,002h,02eh,03ah,02eh,036h,024h,025h,024h,038h; tile 3Bh
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,02eh,03ah,02eh,02eh; tile 3Ch
	defb 030h,080h,080h,080h,030h,080h,080h,080h,030h,080h,080h,080h,03fh,033h,02eh,02eh; tile 3Dh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,02eh,03ah,02eh,02eh; tile 3Eh
	defb 080h,080h,080h,031h,080h,080h,080h,031h,080h,080h,080h,031h,02eh,03ah,036h,03eh; tile 3Fh
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 40h
	defb 030h,080h,080h,080h,030h,080h,080h,080h,030h,080h,080h,080h,03fh,033h,03ah,02eh; tile 41h
	defb 003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,02eh,03ah,02eh,02eh; tile 42h
	defb 003h,003h,003h,030h,002h,002h,002h,030h,002h,002h,002h,030h,002h,002h,002h,039h; tile 43h
	defb 031h,003h,003h,003h,031h,003h,002h,002h,031h,003h,002h,002h,03bh,003h,002h,002h; tile 44h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,03dh,03ah,02eh,02eh,031h,025h,024h,024h; tile 45h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,02eh,03ah,02eh,02fh,024h,025h,024h,030h; tile 46h
	defb 080h,080h,080h,031h,080h,080h,080h,031h,080h,080h,080h,031h,02eh,03ah,036h,03eh; tile 47h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,036h,002h,002h,002h; tile 48h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,033h; tile 49h
	defb 013h,010h,010h,010h,003h,002h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h; tile 4Ah
; B8A5h. The screen map of each zone, one word per pager_index. load_zone_map copies a list to D900h.
; A list is one byte per screen, screen 0 first: its place on the map, cell0 in the high nibble and cell1
; in the low one. After FFh come (place, value) pairs for the exits, and a second FFh. A value with
; bit 7 is the pager to go to.
zone_cells:
	defw zone_cells_zanzibar_exterior			; zone_zanzibar_exterior
	defw zone_cells_zanzibar_1f			; zone_zanzibar_1f
	defw zone_cells_zanzibar_2f			; zone_zanzibar_2f
	defw zone_cells_zanzibar_3f			; zone_zanzibar_3f
	defw zone_cells_zanzibar_4f			; zone_zanzibar_4f
	defw zone_cells_zanzibar_2f			; zone_zanzibar_b1
	defw zone_cells_zanzibar_b2			; zone_zanzibar_b2
	defw zone_cells_zanzibar_rear			; zone_zanzibar_rear
	defw zone_cells_zanzibar_b3			; zone_zanzibar_b3
	defw zone_cells_tower_exterior			; zone_tower_exterior
	defw zone_cells_tower_rear			; zone_tower_rear
	defw zone_cells_tower_floor_1			; zone_tower_floor_1
	defw zone_cells_tower_floor_10			; zone_tower_floor_10
	defw zone_cells_tower_floor_20			; zone_tower_floor_20
	defw zone_cells_tower_floor_30			; zone_tower_floor_30
	defw zone_cells_tower_roof			; zone_tower_roof
	defw zone_cells_tower_stairs			; zone_tower_stairs
	defw zone_cells_prison_escape			; zone_prison_escape
	defw zone_cells_prison_b3			; zone_prison_b3
	defw zone_cells_prison_b1			; zone_prison_b1
; B8CDh. zone_zanzibar_exterior. 13 screens, then 2 exits.
zone_cells_zanzibar_exterior:
	defb 017h,026h,027h,028h,036h,037h,038h,046h,047h,048h,056h,057h,058h,0ffh
	defb 066h,081h
	defb 068h,081h
	defb 0ffh
; B8E0h. zone_zanzibar_1f. 23 screens, then 4 exits.
zone_cells_zanzibar_1f:
	defb 016h,017h,018h,019h,025h,026h,027h,028h,029h,035h,036h,037h,038h,039h,045h,046h
	defb 047h,048h,055h,056h,057h,058h,059h,0ffh
	defb 006h,080h
	defb 008h,080h
	defb 065h,087h
	defb 069h,087h
	defb 0ffh
; B901h. zone_zanzibar_3f. 21 screens.
zone_cells_zanzibar_3f:
	defb 017h,018h,019h,025h,026h,027h,028h,029h,035h,036h,037h,038h,039h,046h,047h,048h
	defb 049h,056h,057h,058h,059h,0ffh
	defb 0ffh
; B918h. zone_zanzibar_4f. 24 screens.
zone_cells_zanzibar_4f:
	defb 015h,016h,017h,018h,019h,025h,026h,027h,028h,029h,035h,036h,037h,038h,039h,045h
	defb 046h,047h,048h,049h,055h,056h,057h,058h,0ffh
	defb 0ffh
; B932h. zone_zanzibar_2f, zone_zanzibar_b1. 9 screens.
zone_cells_zanzibar_2f:
	defb 026h,027h,028h,036h,037h,038h,046h,047h,048h,0ffh
	defb 0ffh
; B93Dh. zone_zanzibar_b2. 36 screens.
zone_cells_zanzibar_b2:
	defb 025h,026h,027h,028h,029h,035h,036h,037h,038h,039h,045h,046h,047h,048h,049h,055h
	defb 058h,059h,065h,069h,075h,079h,085h,089h,095h,099h,0a5h,0a9h,0b5h,0b6h,0b7h,0b8h
	defb 0b9h,0c5h,0c6h,0c7h,0ffh
	defb 0ffh
; B963h. zone_zanzibar_rear. 21 screens, then 3 exits.
zone_cells_zanzibar_rear:
	defb 015h,016h,017h,018h,019h,025h,026h,027h,028h,029h,035h,037h,045h,047h,057h,067h
	defb 077h,078h,087h,088h,097h,0ffh
	defb 005h,081h
	defb 009h,081h
	defb 0a7h,089h
	defb 0ffh
; B980h. zone_zanzibar_b3. 16 screens.
zone_cells_zanzibar_b3:
	defb 017h,026h,027h,036h,037h,046h,047h,055h,056h,057h,067h,077h,087h,097h,0a7h,0b7h
	defb 0ffh
	defb 0ffh
; B992h. zone_tower_exterior. 5 screens, then 1 exits.
zone_cells_tower_exterior:
	defb 016h,017h,018h,026h,027h,0ffh
	defb 007h,087h
	defb 0ffh
; B99Bh. zone_tower_rear. 25 screens, then 1 exits.
zone_cells_tower_rear:
	defb 016h,017h,018h,019h,026h,034h,035h,036h,037h,038h,039h,044h,045h,048h,049h,04ah
	defb 054h,055h,058h,059h,05ah,064h,068h,069h,06ah,0ffh
	defb 006h,08bh
	defb 0ffh
; B9B8h. zone_tower_floor_1. 9 screens, then 1 exits.
zone_cells_tower_floor_1:
	defb 026h,027h,028h,036h,037h,038h,046h,047h,048h,0ffh
	defb 056h,08ah
	defb 0ffh
; B9C5h. zone_tower_floor_10. 9 screens.
zone_cells_tower_floor_10:
	defb 025h,026h,035h,036h,037h,038h,046h,047h,048h,0ffh
	defb 0ffh
; B9D0h. zone_tower_floor_20. 7 screens, then 1 exits.
zone_cells_tower_floor_20:
	defb 036h,037h,046h,047h,048h,057h,058h,0ffh
	defb 035h,090h
	defb 0ffh
; B9DBh. zone_tower_floor_30. 6 screens.
zone_cells_tower_floor_30:
	defb 015h,016h,025h,026h,036h,037h,0ffh
	defb 0ffh
; B9E3h. zone_tower_roof. 5 screens, then 1 exits.
zone_cells_tower_roof:
	defb 026h,036h,037h,046h,047h,0ffh
	defb 025h,08eh
	defb 0ffh
; B9ECh. zone_tower_stairs. 4 screens.
zone_cells_tower_stairs:
	defb 025h,026h,035h,036h,0ffh
	defb 0ffh
; B9F2h. zone_prison_escape. 6 screens.
zone_cells_prison_escape:
	defb 016h,017h,027h,037h,047h,057h,0ffh
	defb 0ffh
; B9FAh. zone_prison_b3. 20 screens.
zone_cells_prison_b3:
	defb 019h,027h,028h,029h,02ah,036h,037h,038h,039h,046h,047h,048h,057h,067h,077h,087h
	defb 097h,0a7h,0b7h,0c7h,0ffh
	defb 0ffh
; BA10h. zone_prison_b1. 6 screens.
zone_cells_prison_b1:
	defb 017h,018h,027h,028h,038h,048h,0ffh
	defb 0ffh
; BA18h. The same for the rooms, one word per gfx_id from 1.
room_cells:
	defw room_cells_one, room_cells_one, room_cells_one, room_cells_04, room_cells_one, room_cells_06, room_cells_one, room_cells_one
	defw room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one
	defw room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_18
	defw room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one
	defw room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_04, room_cells_one, room_cells_one
	defw room_cells_29, room_cells_18, room_cells_one, room_cells_one, room_cells_06, room_cells_one, room_cells_one, room_cells_one
	defw room_cells_31, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_one, room_cells_18
	defw room_cells_06
; BA8Ah. The 47 other rooms. 1 screen.
room_cells_one:
	defb 017h,0ffh
	defb 0ffh
; BA8Dh. Rooms 06h, 2Dh, 39h. 2 screens.
room_cells_06:
	defb 017h,027h,0ffh
	defb 0ffh
; BA91h. Rooms 18h, 2Ah, 38h. 2 screens.
room_cells_18:
	defb 017h,018h,0ffh
	defb 0ffh
; BA95h. Rooms 04h, 26h. 3 screens.
room_cells_04:
	defb 016h,017h,018h,0ffh
	defb 0ffh
; BA9Ah. Rooms 29h. 6 screens.
room_cells_29:
	defb 017h,018h,027h,028h,037h,038h,0ffh
	defb 0ffh
; BAA2h. Rooms 31h. 4 screens.
room_cells_31:
	defb 017h,026h,027h,028h,0ffh
	defb 0ffh
; BAA8h. One word per pager_index. walk_spans steps the list, and match_span reads the 6-byte records: the
; screen, the byte for crawl_mode, the pos_y range, and the center and half width of the pos_x range. A hit
; starts the crawl (player_state 0Bh). A half width below 8 snaps pos_x to the center. FFh ends a list.
crawl_spans:
	defw crawl_spans_zanzibar_exterior			; zone_zanzibar_exterior
	defw crawl_spans_zanzibar_1f			; zone_zanzibar_1f
	defw crawl_spans_zanzibar_2f			; zone_zanzibar_2f
	defw crawl_spans_zanzibar_3f			; zone_zanzibar_3f
	defw crawl_spans_zanzibar_4f			; zone_zanzibar_4f
	defw crawl_spans_zanzibar_b1			; zone_zanzibar_b1
	defw crawl_spans_zanzibar_b2			; zone_zanzibar_b2
	defw crawl_spans_zanzibar_rear			; zone_zanzibar_rear
	defw crawl_spans_zanzibar_b3			; zone_zanzibar_b3
	defw crawl_spans_tower_exterior			; zone_tower_exterior
	defw crawl_spans_tower_rear			; zone_tower_rear
	defw crawl_spans_tower_floor_1			; zone_tower_floor_1
	defw crawl_spans_tower_floor_10			; zone_tower_floor_10
	defw crawl_spans_tower_floor_10			; zone_tower_floor_20
	defw crawl_spans_tower_floor_10			; zone_tower_floor_30
	defw crawl_spans_tower_floor_10			; zone_tower_roof
	defw crawl_spans_tower_floor_10			; zone_tower_stairs
	defw crawl_spans_tower_floor_10			; zone_prison_escape
	defw crawl_spans_prison_b3			; zone_prison_b3
	defw crawl_spans_prison_b1			; zone_prison_b1
	defw crawl_spans_none			; pager 14h
; BAD2h. zone_zanzibar_exterior. Screen 06h is the fence gap. Screen 09h
; has the shaft 57h to BAh at pos_x 68h and the vent 0 to 58h at 70h. Crawling up through the vent left
; the screen onto screen 0Ch.
crawl_spans_zanzibar_exterior:
	defb 003h,000h,02fh,093h,050h,006h
	defb 004h,000h,07fh,0b8h,030h,006h
	defb 005h,000h,07fh,0b8h,070h,006h
	defb 006h,000h,07fh,0b8h,090h,006h
	defb 007h,000h,000h,028h,038h,006h
	defb 009h,000h,000h,058h,070h,006h
	defb 009h,000h,057h,0bah,028h,006h
	defb 009h,000h,05fh,0b2h,048h,006h
	defb 009h,000h,057h,0bah,068h,006h
	defb 009h,000h,057h,0bah,088h,006h
	defb 009h,000h,04fh,0b3h,0a8h,006h
	defb 0ffh
; BB15h. zone_zanzibar_1f.
crawl_spans_zanzibar_1f:
	defb 000h,000h,09fh,0e0h,054h,006h
	defb 000h,000h,01fh,080h,049h,006h
	defb 000h,000h,01fh,080h,079h,006h
	defb 001h,000h,01fh,080h,079h,006h
	defb 001h,000h,01fh,080h,039h,006h
	defb 002h,000h,09fh,0e0h,034h,006h
	defb 002h,000h,01fh,080h,079h,006h
	defb 002h,000h,01fh,080h,049h,006h
	defb 004h,000h,067h,0abh,0a4h,008h
	defb 005h,001h,048h,088h,046h,006h
	defb 006h,001h,058h,0a8h,050h,028h
	defb 00ch,000h,027h,06bh,06eh,006h
	defb 00eh,000h,067h,0ach,0a5h,006h
	defb 010h,001h,028h,06ah,05ch,01ch
	defb 013h,000h,03fh,0a0h,039h,006h
	defb 013h,000h,03fh,0a0h,079h,006h
	defb 014h,000h,03fh,0a0h,049h,004h
	defb 014h,000h,03fh,0a0h,079h,004h
	defb 015h,000h,000h,058h,078h,004h
	defb 0ffh
; BB88h. zone_zanzibar_2f. Screen 06h, the bench on Zanzibar 2F.
crawl_spans_zanzibar_2f:
	defb 006h,000h,03fh,088h,030h,006h
	defb 0ffh
; BB8Fh. zone_zanzibar_3f.
crawl_spans_zanzibar_3f:
	defb 002h,000h,03fh,099h,08fh,006h
	defb 002h,000h,000h,039h,02fh,006h
	defb 007h,000h,05fh,0e0h,02fh,006h
	defb 007h,000h,05fh,0b9h,090h,006h
	defb 000h,000h,03fh,099h,090h,008h
	defb 000h,000h,000h,039h,090h,008h
	defb 005h,000h,09fh,0e0h,090h,008h
	defb 000h,000h,000h,039h,070h,008h
	defb 005h,000h,09fh,0e0h,070h,008h
	defb 000h,000h,000h,039h,050h,008h
	defb 005h,000h,09fh,0e0h,050h,008h
	defb 005h,000h,03fh,099h,050h,008h
	defb 005h,000h,03fh,099h,070h,008h
	defb 00dh,000h,03fh,099h,02fh,008h
	defb 011h,001h,040h,089h,030h,008h
	defb 012h,001h,020h,069h,030h,008h
	defb 00eh,000h,03fh,099h,030h,008h
	defb 00eh,000h,03fh,099h,090h,008h
	defb 00eh,000h,000h,039h,090h,008h
	defb 012h,000h,09fh,0e0h,090h,008h
	defb 012h,000h,03fh,099h,090h,008h
	defb 013h,001h,000h,058h,080h,004h
	defb 0ffh
; BC14h. zone_zanzibar_4f.
crawl_spans_zanzibar_4f:
	defb 012h,000h,01fh,072h,04ch,004h
	defb 012h,000h,01fh,073h,075h,004h
	defb 012h,000h,08fh,0e0h,04ch,004h
	defb 012h,000h,08fh,0e0h,075h,004h
	defb 00dh,000h,000h,053h,075h,004h
	defb 00dh,000h,000h,053h,04ch,004h
	defb 00dh,000h,05fh,0b2h,04ch,004h
	defb 00dh,000h,05fh,0b2h,073h,004h
	defb 017h,000h,05fh,0b2h,075h,004h
	defb 017h,000h,05fh,0b2h,04ch,004h
	defb 00eh,000h,05fh,0b2h,04ch,004h
	defb 00eh,000h,05fh,0b2h,08ch,004h
	defb 00eh,000h,000h,052h,04ch,004h
	defb 00eh,000h,000h,052h,08ch,004h
	defb 013h,000h,08fh,0e0h,04ch,004h
	defb 013h,000h,08fh,0e0h,08ch,004h
	defb 005h,000h,05fh,099h,090h,007h
	defb 002h,000h,000h,08ah,060h,00ah
	defb 007h,000h,03fh,0e0h,060h,00ah
	defb 003h,000h,000h,08ah,060h,00ah
	defb 008h,000h,03fh,0e0h,060h,00ah
	defb 009h,001h,017h,053h,054h,020h
	defb 017h,000h,000h,058h,080h,004h
	defb 0ffh
; BC9Fh. zone_zanzibar_b1.
crawl_spans_zanzibar_b1:
	defb 002h,001h,05eh,099h,0a0h,006h
; The FFh that ends it is the next byte.
; BCA5h. zone_zanzibar_b2.
crawl_spans_zanzibar_b2:
	defb 0ffh
; BCA6h. zone_zanzibar_rear.
crawl_spans_zanzibar_rear:
	defb 00ch,001h,060h,09fh,012h,004h
	defb 00ch,001h,060h,09fh,06ah,028h
	defb 009h,001h,060h,09fh,052h,020h
	defb 009h,001h,060h,09fh,0a9h,008h
	defb 00eh,000h,057h,0bah,0a0h,006h
	defb 00eh,000h,057h,0bah,080h,006h
	defb 00eh,000h,057h,0bah,050h,006h
	defb 00eh,000h,01fh,083h,020h,006h
	defb 00eh,000h,000h,03bh,050h,006h
	defb 00fh,000h,097h,0e0h,050h,006h
	defb 00fh,000h,097h,0e0h,070h,006h
	defb 00eh,000h,000h,03bh,070h,006h
	defb 00fh,000h,097h,0e0h,0a0h,006h
	defb 00eh,000h,000h,03bh,0a0h,006h
	defb 00fh,000h,01fh,082h,020h,006h
	defb 00fh,000h,037h,09ah,050h,006h
	defb 00fh,000h,01fh,082h,070h,006h
	defb 00fh,000h,01fh,082h,0a0h,006h
	defb 010h,000h,05fh,0b0h,08ch,004h
	defb 010h,000h,03fh,090h,04ch,004h
	defb 013h,000h,03fh,090h,02ch,004h
	defb 013h,000h,05fh,0b0h,08ch,006h
	defb 0ffh
; BD2Bh. zone_zanzibar_b3.
crawl_spans_zanzibar_b3:
	defb 004h,001h,05ah,09ah,020h,004h
	defb 007h,001h,035h,07ah,020h,004h
	defb 0ffh
; BD38h. zone_tower_exterior.
crawl_spans_tower_exterior:
	defb 000h,000h,000h,058h,040h,004h
	defb 000h,000h,000h,09ah,090h,006h
	defb 002h,000h,05fh,0c2h,050h,006h
	defb 002h,001h,05fh,0c2h,080h,006h
	defb 0ffh
; BD51h. zone_tower_rear.
crawl_spans_tower_rear:
	defb 001h,001h,010h,06ch,02fh,006h
	defb 001h,001h,010h,06ch,04fh,006h
	defb 001h,001h,010h,06ch,06fh,006h
	defb 001h,001h,010h,06ch,08fh,006h
	defb 000h,000h,03fh,0a4h,02fh,006h
	defb 008h,001h,020h,084h,03fh,006h
	defb 008h,001h,020h,084h,07fh,006h
	defb 009h,001h,070h,0b3h,090h,006h
	defb 005h,000h,04fh,0b3h,070h,006h
	defb 00ah,000h,03fh,0a4h,070h,006h
	defb 015h,001h,060h,09fh,012h,006h
	defb 015h,001h,060h,09fh,069h,029h
	defb 00eh,001h,020h,05fh,0b2h,006h
	defb 00eh,001h,020h,05fh,00dh,006h
	defb 00dh,001h,020h,05fh,097h,025h
	defb 00fh,001h,020h,05fh,02bh,027h
	defb 014h,001h,040h,07fh,01bh,014h
	defb 013h,001h,040h,07fh,0a9h,01dh
	defb 013h,001h,020h,05fh,010h,007h
	defb 012h,001h,020h,05fh,0a3h,020h
	defb 012h,001h,020h,05fh,053h,009h
	defb 017h,001h,020h,05fh,030h,009h
	defb 017h,001h,060h,09fh,088h,038h
	defb 018h,001h,060h,09fh,01bh,015h
	defb 018h,001h,020h,05fh,05ch,01ch
	defb 016h,001h,020h,05fh,028h,011h
	defb 0ffh
; BDEEh. zone_tower_floor_1.
crawl_spans_tower_floor_1:
	defb 005h,001h,059h,09bh,060h,008h
	defb 007h,001h,020h,059h,014h,006h
	defb 006h,001h,020h,059h,0a3h,007h
	defb 000h,001h,080h,0b9h,071h,035h
	defb 001h,001h,080h,0b9h,051h,035h
	defb 007h,001h,080h,0b9h,08ch,010h
	defb 006h,001h,080h,0b9h,087h,024h
	defb 000h,001h,020h,059h,091h,015h
	defb 001h,001h,020h,059h,031h,015h
	defb 004h,001h,080h,0b9h,03ch,024h
	defb 003h,001h,080h,0bbh,0ach,006h
; The FFh that ends it is the next byte.
; BE30h. zone_tower_floor_10, zone_tower_floor_20, zone_tower_floor_30, zone_tower_roof, zone_tower_stairs, zone_prison_escape.
crawl_spans_tower_floor_10:
	defb 0ffh
; BE31h. zone_prison_b3.
crawl_spans_prison_b3:
	defb 000h,001h,040h,083h,034h,006h
	defb 007h,000h,03fh,083h,08ch,006h
	defb 009h,000h,05fh,0a3h,02ch,006h
	defb 0ffh
; BE44h. zone_prison_b1.
crawl_spans_prison_b1:
	defb 005h,001h,020h,062h,08ch,005h
; The FFh that ends it is the next byte.
; BE4Ah. pager 14h.
crawl_spans_none:
	defb 0ffh
; BE4Bh. The rooms, in one list. walk_spans steps it when gfx_id is set. A 7-byte record is the gfx_id and then a crawl_spans record. The four of room 31h are all screen 0, under the corridor.
room_crawl_spans:
	defb 039h,000h,000h,002h,05ah,060h,004h
	defb 038h,001h,001h,016h,052h,075h,006h
	defb 038h,000h,001h,016h,052h,04bh,006h
	defb 002h,000h,000h,077h,0bah,060h,036h
	defb 002h,000h,001h,037h,07ah,060h,036h
	defb 011h,000h,001h,020h,06bh,056h,030h
	defb 031h,000h,000h,03fh,079h,04fh,006h
	defb 031h,000h,000h,03fh,079h,06fh,006h
	defb 031h,000h,000h,07fh,0b9h,04fh,006h
	defb 031h,000h,000h,07fh,0b9h,06fh,006h
	defb 0ffh
; BE92h. in_no_crawl_rect walks these 6-byte records: pager, screen, the pos_y range, and the pos_x range. No crawl starts inside one.
no_crawl_rects:
	defb 001h,005h,027h,05ah,030h,070h
	defb 001h,006h,060h,07ah,000h,0a0h
	defb 001h,010h,020h,03ah,030h,0a0h
	defb 007h,009h,060h,078h,02ch,0b9h
	defb 007h,00ch,060h,078h,010h,099h
	defb 00ah,015h,060h,078h,010h,099h
	defb 00ah,00dh,020h,03ah,070h,0c0h
	defb 00ah,00eh,020h,03ah,000h,039h
	defb 00ah,00eh,020h,03ah,08ah,0c0h
	defb 00ah,00fh,020h,03ah,000h,059h
	defb 00ah,014h,040h,058h,000h,059h
	defb 00ah,013h,040h,058h,04bh,0c0h
	defb 00ah,013h,020h,030h,000h,019h
	defb 00ah,012h,020h,030h,04ch,0c0h
	defb 00ah,016h,020h,03ah,000h,053h
	defb 00ah,017h,020h,03ah,010h,050h
	defb 00ah,017h,060h,073h,06ch,0c0h
	defb 00ah,018h,060h,073h,000h,034h
	defb 00ah,018h,024h,03ch,03dh,07ah
	defb 0ffh
; BF05h. Bank tail: the same 251 bytes end banks 1Ch and 21h (game-notes "Bank tails").
tail_bf05:
	defb 0a0h,081h,0a8h,081h,0a0h,089h,005h,001h,005h,001h,015h,001h,005h,011h,005h,001h
	defb 005h,001h,015h,001h,005h,011h,0a0h,081h,0a0h,081h,0a8h,081h,0a0h,089h,0a0h,081h
	defb 0a0h,081h,0a8h,081h,0a0h,089h,0a0h,081h,0a0h,083h,0a1h,085h,0a1h,08bh,083h,097h
	defb 087h,0efh,000h,000h,0ffh,000h,005h,081h,005h,041h,085h,0a1h,085h,0d1h,0c5h,0e9h
	defb 0e1h,0f7h,000h,000h,0ffh,000h,0f8h,0f0h,000h,09ch,0f8h,000h,0bch,098h,000h,0bch
	defb 09ch,000h,0bch,09ch,020h,0b4h,09ch,020h,0bch,094h,020h,0bch,094h,020h,0bch,094h
	defb 028h,0bch,094h,028h,0bch,094h,028h,0bch,094h,028h,0bch,094h,028h,0bch,094h,028h
	defb 0bch,094h,028h,0bch,094h,028h,0bch,0d4h,008h,09ch,0f4h,008h,0fch,0f4h,000h,0b4h
	defb 09ch,020h,0ach,08ch,000h,0a4h,084h,000h,0a0h,080h,000h,0a0h,080h,000h,0a0h,080h
	defb 000h,090h,0e0h,000h,088h,0f0h,000h,0c4h,0f8h,000h,0e2h,0fch,000h,0f1h,0feh,000h
	defb 0f8h,08fh,020h,08ch,087h,000h,087h,083h,000h,083h,0f1h,000h,081h,0f9h,000h,0a0h
	defb 08dh,000h,0a0h,087h,000h,0ach,083h,00ch,0ach,081h,000h,0a2h,08dh,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,07fh,03fh,000h,000h,000h,000h,000h,0ffh
	defb 0ffh,0ffh,000h,000h,000h,000h,010h,010h,010h,010h,010h,010h,010h,010h,080h,080h
	defb 080h,080h,080h,080h,080h,080h,000h,000h,0ffh,000h,0ffh,0ffh,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0e7h,0e7h,067h
