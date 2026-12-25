; Bank 1Fh at A000h. page_a000_1f maps it over bank 1Ah for the pagers whose gfx18_map byte is 3: pager_index 08h (Zanzibar B3), 0Bh (Tower floor 1), and 13h (Prison B1). Bank 19h stays at 8000h.
; The addresses in the tables of bank 18h (tile_set_lists, screen_lists) mean this bank for those pagers.

; A000h. Screen record list for pager_index 08h (Zanzibar B3). 16 records of 37 bytes: a first byte that indexes tile_sets_pager_08, then 36 tile ids in rows of 6.
screens_pager_08:
	defb 000h                      ; screen 00h
	defb 015h,016h,01bh,000h,000h,000h
	defb 017h,014h,019h,01ah,01ah,01ah
	defb 007h,011h,010h,00ch,00dh,00eh
	defb 008h,012h,013h,013h,042h,014h
	defb 007h,003h,006h,003h,004h,009h
	defb 018h,001h,00fh,00fh,00bh,002h
	defb 000h                      ; screen 01h
	defb 029h,01eh,009h,030h,04ch,010h
	defb 02ah,008h,00ah,031h,017h,041h
	defb 02ah,008h,00ah,032h,027h,026h
	defb 02ah,007h,011h,010h,022h,035h
	defb 02ah,007h,012h,013h,013h,013h
	defb 034h,018h,02ch,02dh,02bh,02eh
	defb 000h                      ; screen 02h
	defb 007h,009h,01bh,02ah,01eh,009h
	defb 02fh,00ah,025h,02ah,008h,00ah
	defb 021h,009h,024h,037h,007h,009h
	defb 007h,011h,010h,038h,007h,00ah
	defb 02fh,012h,013h,013h,02fh,009h
	defb 01ch,01dh,001h,00fh,00bh,002h
	defb 000h                      ; screen 03h
	defb 007h,011h,00eh,031h,007h,009h
	defb 008h,03ah,014h,031h,008h,00ah
	defb 007h,039h,04eh,03eh,02bh,02bh
	defb 008h,011h,00eh,025h,000h,000h
	defb 007h,03ah,014h,025h,000h,000h
	defb 06bh,01fh,009h,01bh,000h,000h
	defb 000h                      ; screen 04h
	defb 000h,029h,01eh,009h,01bh,000h
	defb 000h,02ah,008h,00ah,025h,000h
	defb 01ah,028h,008h,00ah,019h,01ah
	defb 046h,045h,007h,011h,04ah,00eh
	defb 017h,041h,02fh,012h,042h,014h
	defb 007h,020h,049h,03fh,01fh,009h
	defb 000h                      ; screen 05h
	defb 04ch,00eh,019h,028h,008h,00ah
	defb 017h,03ch,022h,04ah,007h,009h
	defb 008h,012h,013h,013h,02fh,00ah
	defb 008h,005h,004h,006h,004h,011h
	defb 007h,039h,03bh,04bh,021h,012h
	defb 007h,009h,019h,028h,008h,020h
	defb 000h                      ; screen 06h
	defb 025h,054h,01ah,055h,000h,000h
	defb 01bh,02ah,040h,025h,000h,000h
	defb 019h,037h,06ch,024h,01ah,01ah
	defb 010h,022h,06dh,010h,022h,00eh
	defb 013h,013h,052h,013h,042h,014h
	defb 00fh,03fh,01fh,020h,053h,002h
	defb 000h                      ; screen 07h
	defb 000h,000h,000h,000h,000h,000h
	defb 01ah,01ah,01ah,01ah,01ah,01ah
	defb 046h,045h,00ch,00dh,023h,022h
	defb 017h,041h,013h,013h,013h,013h
	defb 007h,003h,004h,006h,003h,004h
	defb 027h,027h,027h,027h,027h,027h
	defb 000h                      ; screen 08h
	defb 000h,000h,000h,000h,000h,000h
	defb 01ah,01ah,01ah,01ah,01ah,01ah
	defb 010h,022h,023h,022h,023h,022h
	defb 013h,013h,013h,013h,013h,013h
	defb 004h,005h,003h,005h,006h,003h
	defb 027h,027h,027h,026h,021h,039h
	defb 000h                      ; screen 09h
	defb 000h,029h,015h,016h,01bh,000h
	defb 01ah,028h,017h,014h,025h,000h
	defb 022h,04ah,007h,009h,024h,055h
	defb 013h,013h,02fh,011h,00eh,025h
	defb 005h,006h,003h,03ah,014h,025h
	defb 03bh,02bh,02bh,02bh,02bh,058h
	defb 000h                      ; screen 0Ah
	defb 000h,029h,05ch,068h,01bh,000h
	defb 000h,02ah,05eh,066h,025h,000h
	defb 000h,029h,064h,063h,01bh,000h
	defb 000h,02ah,060h,061h,025h,000h
	defb 000h,029h,007h,009h,01bh,000h
	defb 000h,034h,059h,05ah,025h,000h
	defb 000h                      ; screen 0Bh
	defb 000h,029h,05fh,068h,01bh,000h
	defb 000h,02ah,05bh,066h,025h,000h
	defb 000h,029h,064h,068h,01bh,000h
	defb 000h,02ah,05eh,067h,025h,000h
	defb 000h,029h,05fh,063h,01bh,000h
	defb 000h,02ah,05bh,065h,025h,000h
	defb 000h                      ; screen 0Ch
	defb 000h,029h,05ch,068h,01bh,000h
	defb 000h,02ah,060h,061h,025h,000h
	defb 000h,029h,069h,06ah,01bh,000h
	defb 000h,02ah,05bh,066h,025h,000h
	defb 000h,029h,05ch,068h,01bh,000h
	defb 000h,02ah,05dh,067h,025h,000h
	defb 000h                      ; screen 0Dh
	defb 000h,029h,05fh,068h,01bh,000h
	defb 000h,02ah,05bh,066h,025h,000h
	defb 000h,029h,064h,063h,01bh,000h
	defb 000h,02ah,05eh,067h,025h,000h
	defb 000h,029h,05fh,068h,01bh,000h
	defb 000h,02ah,05bh,066h,025h,000h
	defb 000h                      ; screen 0Eh
	defb 000h,029h,05ch,068h,01bh,000h
	defb 000h,02ah,05eh,067h,025h,000h
	defb 000h,029h,05fh,068h,01bh,000h
	defb 000h,02ah,05bh,066h,025h,000h
	defb 000h,029h,05ch,063h,01bh,000h
	defb 000h,02ah,05dh,065h,025h,000h
	defb 000h                      ; screen 0Fh
	defb 044h,048h,01bh,000h,000h,000h
	defb 043h,047h,019h,01ah,01ah,055h
	defb 05fh,056h,00ch,00dh,00eh,01bh
	defb 05bh,050h,062h,062h,04dh,025h
	defb 02bh,04bh,04fh,057h,03bh,058h
	defb 000h,02ah,05bh,066h,025h,000h
; A250h. Screen record list for pager_index 0Bh (Tower floor 1). 10 records of 37 bytes: a first byte that indexes tile_sets_pager_0b, then 36 tile ids in rows of 6.
screens_pager_0b:
	defb 000h                      ; screen 00h
	defb 015h,020h,015h,008h,021h,021h
	defb 015h,020h,014h,017h,018h,019h
	defb 015h,020h,01ch,01dh,01eh,01dh
	defb 015h,00ah,001h,001h,001h,001h
	defb 014h,017h,018h,018h,018h,019h
	defb 010h,011h,013h,011h,013h,011h
	defb 000h                      ; screen 01h
	defb 021h,021h,009h,015h,020h,015h
	defb 017h,018h,019h,01ah,020h,015h
	defb 01eh,01dh,01eh,01fh,020h,015h
	defb 001h,001h,001h,001h,00bh,015h
	defb 017h,018h,018h,018h,019h,01ah
	defb 012h,022h,079h,07ah,012h,01bh
	defb 000h                      ; screen 02h
	defb 02ch,039h,02eh,02fh,039h,02dh
	defb 023h,030h,031h,032h,033h,02bh
	defb 026h,024h,034h,036h,024h,02ah
	defb 023h,025h,038h,036h,025h,02bh
	defb 023h,030h,035h,036h,037h,02bh
	defb 027h,028h,028h,028h,028h,029h
	defb 000h                      ; screen 03h
	defb 015h,020h,015h,020h,03ch,039h
	defb 015h,040h,015h,020h,047h,01dh
	defb 014h,03fh,015h,020h,03bh,004h
	defb 043h,042h,015h,020h,015h,008h
	defb 03bh,041h,015h,020h,014h,065h
	defb 015h,020h,015h,020h,010h,011h
	defb 000h                      ; screen 04h
	defb 03dh,008h,021h,021h,007h,015h
	defb 049h,05eh,04ah,05dh,020h,015h
	defb 03eh,01dh,01eh,045h,020h,015h
	defb 001h,001h,001h,001h,048h,015h
	defb 017h,018h,018h,044h,020h,015h
	defb 012h,011h,05fh,05bh,020h,015h
	defb 000h                      ; screen 05h
	defb 003h,015h,002h,003h,015h,002h
	defb 003h,015h,002h,003h,015h,002h
	defb 003h,015h,008h,009h,015h,002h
	defb 003h,014h,017h,019h,01ah,002h
	defb 003h,04dh,01eh,01dh,04eh,002h
	defb 00eh,005h,04bh,04ch,004h,00fh
	defb 000h                      ; screen 06h
	defb 009h,03ch,050h,03dh,008h,021h
	defb 053h,04fh,01eh,055h,017h,019h
	defb 047h,056h,057h,032h,058h,01dh
	defb 03bh,006h,001h,001h,001h,001h
	defb 015h,020h,05ah,018h,018h,019h
	defb 015h,020h,051h,052h,012h,011h
	defb 000h                      ; screen 07h
	defb 009h,053h,054h,008h,021h,021h
	defb 03ah,04fh,049h,05eh,04ah,05ch
	defb 01eh,056h,059h,01dh,01eh,01dh
	defb 001h,001h,001h,001h,001h,001h
	defb 05eh,04ah,05ch,017h,018h,044h
	defb 012h,011h,012h,011h,05fh,05bh
	defb 000h                      ; screen 08h
	defb 053h,054h,002h,000h,000h,000h
	defb 060h,045h,008h,021h,021h,00dh
	defb 031h,02fh,05eh,050h,03dh,002h
	defb 005h,062h,01eh,064h,061h,002h
	defb 003h,03bh,004h,005h,063h,002h
	defb 003h,015h,002h,003h,015h,002h
	defb 000h                      ; screen 09h
	defb 03ch,06ch,039h,039h,05eh,03dh
	defb 070h,01eh,01dh,066h,071h,061h
	defb 06fh,077h,036h,067h,072h,074h
	defb 06fh,077h,036h,068h,073h,074h
	defb 06fh,025h,025h,06dh,025h,078h
	defb 06eh,069h,06ah,06bh,076h,075h
; A3C2h. Screen record list for pager_index 13h (Prison B1). 6 records of 37 bytes: a first byte that indexes tile_sets_pager_13, then 36 tile ids in rows of 6.
screens_pager_13:
	defb 000h                      ; screen 00h
	defb 029h,091h,091h,091h,06fh,002h
	defb 016h,011h,011h,011h,017h,00fh
	defb 010h,00ah,012h,011h,01ah,019h
	defb 014h,009h,001h,008h,015h,000h
	defb 018h,00fh,00fh,00fh,00eh,00fh
	defb 00bh,00ch,00ch,00ch,00dh,00ch
	defb 000h                      ; screen 01h
	defb 003h,022h,002h,02ah,003h,022h
	defb 00fh,023h,00fh,00fh,00fh,024h
	defb 090h,027h,026h,026h,026h,025h
	defb 008h,021h,01fh,01fh,01fh,028h
	defb 00fh,020h,01fh,01fh,01fh,028h
	defb 01dh,01eh,01ch,01ch,01ch,01bh
	defb 000h                      ; screen 02h
	defb 02bh,02ch,02dh,02eh,02ch,00fh
	defb 031h,032h,032h,032h,032h,032h
	defb 035h,030h,036h,030h,036h,030h
	defb 035h,032h,033h,032h,033h,032h
	defb 035h,030h,036h,030h,037h,006h
	defb 035h,032h,033h,032h,034h,004h
	defb 000h                      ; screen 03h
	defb 02ch,00fh,02ch,039h,02fh,038h
	defb 032h,03bh,03eh,03fh,03fh,03dh
	defb 030h,049h,00fh,00fh,00fh,04ah
	defb 032h,043h,03ah,03ah,03ah,03ch
	defb 007h,040h,041h,041h,041h,048h
	defb 005h,044h,045h,046h,047h,042h
	defb 000h                      ; screen 04h
	defb 02ah,02ah,02ah,003h,04bh,04ch
	defb 02bh,02ch,00fh,02ch,04dh,04eh
	defb 057h,058h,059h,058h,05ah,04fh
	defb 056h,000h,001h,001h,001h,001h
	defb 055h,00fh,02ch,00fh,02ch,04ah
	defb 050h,054h,051h,054h,052h,053h
	defb 000h                      ; screen 05h
	defb 05ch,05dh,05bh,05dh,06ah,05eh
	defb 060h,068h,05fh,06dh,06bh,061h
	defb 062h,069h,069h,069h,06ch,063h
	defb 062h,069h,069h,069h,069h,063h
	defb 062h,069h,069h,069h,069h,063h
	defb 064h,065h,065h,065h,066h,067h
; A4A0h. Tile set base. 110 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 6Dh.
tileset_zanzibar_b3_0:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 00h
	defb 02ch,017h,016h,01dh,02eh,017h,015h,017h,016h,01fh,016h,018h,063h,063h,063h,063h; tile 01h
	defb 02ch,018h,016h,076h,02eh,017h,016h,076h,016h,017h,016h,076h,063h,063h,063h,063h; tile 02h
	defb 016h,017h,016h,017h,016h,017h,019h,017h,016h,017h,016h,01dh,016h,017h,01ah,017h; tile 03h
	defb 019h,017h,016h,017h,016h,017h,015h,017h,016h,01fh,019h,017h,016h,017h,016h,017h; tile 04h
	defb 016h,017h,016h,017h,016h,018h,019h,017h,015h,017h,016h,017h,016h,01fh,016h,017h; tile 05h
	defb 016h,017h,016h,017h,016h,018h,016h,017h,01ah,017h,015h,018h,016h,017h,016h,017h; tile 06h
	defb 04ah,01bh,016h,017h,04bh,01bh,016h,017h,04ch,01bh,019h,018h,04dh,021h,016h,017h; tile 07h
	defb 052h,01bh,016h,017h,053h,021h,016h,017h,054h,01bh,016h,01dh,055h,01bh,016h,017h; tile 08h
	defb 016h,017h,016h,04eh,016h,017h,019h,04fh,016h,017h,016h,050h,016h,018h,016h,051h; tile 09h
	defb 016h,017h,019h,056h,016h,01dh,016h,057h,016h,017h,015h,058h,016h,017h,016h,059h; tile 0Ah
	defb 01ah,017h,016h,02bh,016h,018h,015h,02dh,016h,017h,016h,01dh,063h,063h,063h,063h; tile 0Bh
	defb 042h,06dh,08ah,08bh,0d5h,041h,045h,043h,0c8h,041h,045h,043h,041h,088h,08eh,08fh; tile 0Ch
	defb 08ch,08dh,098h,065h,045h,043h,044h,066h,045h,043h,044h,066h,08eh,08fh,097h,067h; tile 0Dh
	defb 07dh,084h,085h,068h,07eh,086h,087h,069h,070h,041h,041h,06ah,075h,0c0h,0c1h,06bh; tile 0Eh
	defb 01ah,017h,019h,017h,016h,01fh,016h,01dh,016h,018h,015h,017h,063h,063h,063h,063h; tile 0Fh
	defb 07bh,07ch,06dh,042h,0beh,0bfh,06fh,041h,07fh,081h,071h,072h,082h,083h,073h,074h; tile 10h
	defb 016h,017h,01ah,077h,019h,017h,016h,078h,016h,018h,016h,079h,016h,017h,015h,07ah; tile 11h
	defb 016h,017h,019h,020h,016h,017h,015h,018h,019h,017h,01ah,017h,016h,01dh,016h,017h; tile 12h
	defb 01ch,021h,01eh,01bh,016h,017h,01ah,017h,016h,01dh,016h,017h,016h,018h,016h,017h; tile 13h
	defb 01ch,01bh,01eh,06ch,02ch,018h,019h,057h,02eh,01dh,016h,058h,016h,017h,016h,059h; tile 14h
	defb 090h,065h,0b5h,0b6h,04bh,066h,0b8h,09dh,04ch,066h,0bah,09ch,04dh,067h,0bch,09eh; tile 15h
	defb 0b6h,0b7h,065h,068h,09ch,0b9h,066h,069h,09dh,0bbh,066h,06ah,09eh,0bdh,067h,06bh; tile 16h
	defb 052h,021h,01ch,01bh,053h,021h,016h,02bh,054h,01bh,016h,02dh,055h,01bh,016h,017h; tile 17h
	defb 041h,01bh,019h,02bh,041h,021h,016h,02dh,041h,01bh,016h,017h,063h,063h,063h,063h; tile 18h
	defb 049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h,061h,040h,040h,040h; tile 19h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,040h,040h,040h,040h; tile 1Ah
	defb 048h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h; tile 1Bh
	defb 092h,017h,019h,017h,041h,022h,01ah,017h,041h,021h,016h,017h,063h,063h,0a0h,09bh; tile 1Ch
	defb 016h,017h,016h,02bh,018h,017h,016h,02dh,016h,01dh,015h,017h,09bh,09fh,063h,063h; tile 1Dh
	defb 04ah,022h,016h,017h,04bh,01bh,01ah,017h,04ch,01bh,016h,018h,04dh,01bh,016h,017h; tile 1Eh
	defb 016h,017h,016h,017h,016h,017h,019h,017h,016h,017h,016h,01dh,092h,017h,01ah,017h; tile 1Fh
	defb 016h,017h,016h,017h,01ah,018h,019h,017h,015h,017h,016h,017h,016h,01fh,016h,089h; tile 20h
	defb 092h,018h,016h,017h,041h,022h,016h,017h,041h,01bh,019h,018h,041h,021h,016h,017h; tile 21h
	defb 07dh,042h,06dh,065h,041h,041h,041h,066h,041h,071h,072h,066h,088h,073h,074h,067h; tile 22h
	defb 07dh,084h,085h,042h,07eh,086h,087h,041h,070h,041h,041h,041h,075h,0c0h,0c1h,041h; tile 23h
	defb 048h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h,061h,040h,040h,040h; tile 24h
	defb 049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h; tile 25h
	defb 063h,063h,063h,05fh,080h,080h,080h,047h,080h,080h,080h,047h,040h,040h,040h,062h; tile 26h
	defb 063h,063h,063h,063h,080h,080h,080h,080h,080h,080h,080h,080h,040h,040h,040h,040h; tile 27h
	defb 080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h,040h,040h,040h,062h; tile 28h
	defb 080h,080h,080h,046h,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h; tile 29h
	defb 080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h; tile 2Ah
	defb 063h,063h,063h,063h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 2Bh
	defb 02ch,018h,016h,089h,02eh,017h,016h,076h,016h,017h,016h,076h,063h,063h,063h,063h; tile 2Ch
	defb 05eh,063h,063h,063h,049h,080h,080h,080h,049h,080h,080h,080h,05dh,080h,080h,080h; tile 2Dh
	defb 063h,063h,063h,05fh,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,05ch; tile 2Eh
	defb 01ch,01bh,016h,01dh,01ah,01fh,016h,017h,016h,018h,019h,017h,015h,017h,01ah,017h; tile 2Fh
	defb 048h,080h,080h,046h,049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h; tile 30h
	defb 049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h,049h,080h,080h,047h; tile 31h
	defb 049h,080h,080h,05ch,049h,080h,080h,080h,049h,080h,080h,080h,061h,040h,040h,040h; tile 32h
	defb 052h,01bh,015h,020h,053h,01bh,016h,017h,054h,01bh,019h,017h,055h,021h,016h,01fh; tile 33h
	defb 080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,05ch; tile 34h
	defb 07dh,084h,085h,06eh,07eh,086h,087h,041h,041h,041h,041h,041h,041h,0c0h,0c1h,041h; tile 35h
	defb 07ch,07dh,042h,06eh,0bfh,07eh,041h,041h,0c3h,07eh,041h,041h,0c6h,0c7h,0c0h,0c1h; tile 36h
	defb 080h,080h,080h,046h,080h,080h,080h,047h,080h,080h,080h,047h,040h,040h,040h,062h; tile 37h
	defb 065h,07bh,07ch,06dh,066h,0beh,0bfh,041h,066h,071h,072h,041h,067h,073h,074h,041h; tile 38h
	defb 016h,017h,016h,089h,019h,018h,016h,076h,016h,017h,01ah,076h,016h,01dh,016h,076h; tile 39h
	defb 016h,017h,019h,020h,016h,017h,015h,02bh,016h,017h,01ah,02dh,016h,01dh,016h,017h; tile 3Ah
	defb 05eh,063h,063h,063h,049h,080h,080h,080h,049h,080h,080h,080h,049h,080h,080h,080h; tile 3Bh
	defb 01ch,01bh,01ch,077h,02ch,017h,016h,078h,02eh,018h,016h,079h,016h,017h,015h,07ah; tile 3Ch
	defb 04ah,0b0h,0abh,04eh,04bh,035h,026h,04fh,04ch,00eh,031h,050h,04dh,035h,007h,051h; tile 3Dh
	defb 05dh,080h,080h,05ch,080h,080h,080h,080h,080h,080h,080h,080h,060h,080h,080h,080h; tile 3Eh
	defb 01ah,017h,016h,017h,016h,017h,016h,01dh,019h,018h,015h,017h,063h,063h,063h,05fh; tile 3Fh
	defb 090h,042h,06dh,068h,04bh,041h,041h,069h,04ch,071h,072h,06ah,04dh,073h,074h,06bh; tile 40h
	defb 01ch,01bh,01ch,01bh,02ch,017h,019h,017h,02eh,01dh,016h,017h,015h,017h,016h,017h; tile 41h
	defb 01ch,01bh,01ch,021h,016h,017h,016h,02bh,016h,017h,019h,02dh,016h,01dh,016h,017h; tile 42h
	defb 052h,032h,006h,005h,053h,0a6h,0ach,00ah,054h,064h,0adh,00bh,055h,0aeh,0afh,00bh; tile 43h
	defb 093h,094h,094h,094h,04bh,095h,0c9h,0cah,04ch,0cch,0cdh,0ceh,04dh,0d0h,0d1h,0d2h; tile 44h
	defb 07ch,042h,042h,065h,0bfh,041h,041h,066h,0c3h,041h,07eh,066h,0c6h,0c7h,088h,067h; tile 45h
	defb 090h,042h,06dh,07bh,04bh,041h,041h,0beh,04ch,041h,041h,0c2h,04dh,041h,0c4h,0c5h; tile 46h
	defb 006h,005h,00fh,056h,003h,028h,007h,057h,003h,002h,0abh,058h,009h,002h,034h,059h; tile 47h
	defb 094h,094h,094h,096h,0cbh,0cbh,0cbh,04fh,0cfh,0ceh,0cfh,050h,0d1h,0d2h,0d1h,051h; tile 48h
	defb 01ah,017h,016h,017h,016h,018h,016h,01dh,016h,017h,016h,018h,05eh,063h,063h,063h; tile 49h
	defb 07bh,07ch,06dh,065h,0beh,0bfh,06fh,066h,07fh,081h,07eh,066h,082h,083h,088h,067h; tile 4Ah
	defb 063h,063h,063h,05fh,080h,080h,080h,047h,080h,080h,080h,047h,080h,080h,080h,047h; tile 4Bh
	defb 090h,042h,06dh,065h,04bh,041h,041h,066h,04ch,071h,072h,066h,04dh,073h,074h,067h; tile 4Ch
	defb 011h,012h,033h,06ch,003h,002h,0abh,057h,003h,028h,034h,058h,003h,002h,007h,059h; tile 4Dh
	defb 05eh,063h,063h,063h,049h,080h,080h,080h,049h,080h,080h,080h,061h,040h,040h,040h; tile 4Eh
	defb 0d3h,013h,003h,008h,041h,014h,001h,002h,041h,0aah,003h,002h,041h,0a4h,0a5h,004h; tile 4Fh
	defb 001h,002h,003h,010h,003h,008h,003h,002h,003h,002h,001h,004h,003h,002h,003h,002h; tile 50h
	defb 04ah,0b0h,0abh,091h,04bh,00ch,007h,078h,04ch,035h,026h,079h,04dh,021h,016h,07ah; tile 51h
	defb 01ch,01bh,016h,020h,01ah,017h,016h,017h,016h,018h,019h,017h,015h,017h,01ah,017h; tile 52h
	defb 01ah,017h,016h,02bh,016h,018h,016h,02dh,016h,017h,016h,017h,05eh,063h,063h,063h; tile 53h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,09ah; tile 54h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,060h,080h,080h,080h; tile 55h
	defb 003h,002h,007h,077h,009h,0b1h,0a1h,078h,003h,0a2h,0a3h,079h,003h,028h,034h,07ah; tile 56h
	defb 003h,002h,003h,0d4h,003h,004h,007h,076h,009h,002h,007h,076h,003h,008h,007h,076h; tile 57h
	defb 05dh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 58h
	defb 052h,01bh,019h,017h,053h,01bh,01ah,017h,054h,021h,016h,017h,063h,063h,0a0h,09bh; tile 59h
	defb 016h,01fh,016h,056h,018h,017h,016h,057h,016h,01dh,015h,058h,09bh,09fh,063h,063h; tile 5Ah
	defb 052h,05ah,0a7h,00ah,053h,05bh,0a8h,00bh,054h,0b0h,02ah,008h,055h,00eh,001h,002h; tile 5Bh
	defb 04ah,00ch,009h,028h,04bh,00dh,003h,004h,04ch,00ch,009h,002h,04dh,00ch,003h,008h; tile 5Ch
	defb 052h,0aah,003h,008h,053h,0b0h,001h,002h,054h,00dh,003h,002h,055h,00ch,003h,004h; tile 5Dh
	defb 052h,00ch,003h,002h,053h,0a6h,0ach,00ah,054h,064h,0adh,00bh,055h,0aeh,0afh,00bh; tile 5Eh
	defb 04ah,00ch,009h,028h,04bh,00dh,003h,004h,04ch,00ch,009h,002h,04dh,0a4h,0a5h,008h; tile 5Fh
	defb 052h,00ch,003h,004h,053h,035h,036h,037h,054h,021h,016h,017h,055h,01bh,016h,017h; tile 60h
	defb 003h,025h,026h,056h,038h,017h,016h,057h,016h,01dh,015h,058h,016h,017h,016h,059h; tile 61h
	defb 011h,012h,011h,012h,003h,008h,001h,002h,001h,002h,003h,002h,003h,002h,003h,028h; tile 62h
	defb 003h,008h,007h,04eh,003h,0b1h,0a1h,04fh,003h,0a2h,0a3h,050h,009h,002h,034h,051h; tile 63h
	defb 04ah,00ch,009h,028h,04bh,00dh,003h,004h,04ch,0aah,003h,002h,04dh,00ch,003h,008h; tile 64h
	defb 003h,002h,007h,056h,00ah,002h,007h,057h,003h,008h,007h,058h,003h,004h,007h,059h; tile 65h
	defb 009h,002h,007h,056h,003h,002h,0abh,057h,003h,028h,034h,058h,003h,002h,007h,059h; tile 66h
	defb 003h,002h,0b2h,056h,003h,002h,0b3h,057h,003h,004h,0b4h,058h,003h,002h,034h,059h; tile 67h
	defb 003h,002h,007h,04eh,003h,004h,007h,04fh,009h,002h,007h,050h,003h,008h,007h,051h; tile 68h
	defb 04ah,021h,016h,018h,04bh,01bh,023h,024h,04ch,00eh,003h,002h,04dh,0a4h,0a5h,008h; tile 69h
	defb 02fh,030h,015h,04eh,003h,004h,031h,04fh,009h,002h,007h,050h,003h,008h,007h,051h; tile 6Ah
	defb 052h,01bh,016h,017h,053h,021h,016h,017h,054h,01bh,016h,01dh,063h,063h,063h,05fh; tile 6Bh
	defb 04ah,00ch,028h,04eh,04bh,00dh,026h,04fh,04ch,00ch,031h,050h,04dh,00ch,007h,051h; tile 6Ch
	defb 04ah,00ch,026h,077h,04bh,00ch,031h,078h,04ch,035h,026h,079h,04dh,01bh,019h,07ah; tile 6Dh
; AB80h. Tile set base. 123 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 7Ah.
tileset_tower_floor_1_0:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 00h
	defb 0f2h,0f2h,0f2h,0f2h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h; tile 01h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile 02h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 03h
	defb 0f1h,0f2h,0f2h,0f2h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile 04h
	defb 0f2h,0f2h,0f2h,0f3h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 05h
	defb 0f1h,0f2h,0f2h,0f2h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,0a8h; tile 06h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f9h,080h,080h,0f5h; tile 07h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f6h,0f0h,0f0h,0f0h; tile 08h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f0h,0f0h,0f0h,0f7h; tile 09h
	defb 0f4h,080h,080h,0f8h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f6h,0f0h,0f0h,0f0h; tile 0Ah
	defb 0a9h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f0h,0f0h,0f0h,0f7h; tile 0Bh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0a8h; tile 0Ch
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f9h,080h,080h,080h; tile 0Dh
	defb 080h,080h,080h,0f8h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 0Eh
	defb 0a9h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 0Fh
	defb 0b3h,025h,001h,029h,0b3h,024h,002h,004h,0b3h,024h,002h,004h,0f1h,0f2h,0f2h,0f2h; tile 10h
	defb 027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h,0f2h,0f2h,0f2h,0f2h; tile 11h
	defb 024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,0f2h,0f2h,0f2h,0f2h; tile 12h
	defb 024h,024h,024h,026h,081h,082h,082h,083h,084h,085h,085h,086h,0f2h,0f2h,0f2h,0f2h; tile 13h
	defb 0b3h,025h,001h,0c9h,0b3h,024h,002h,0cah,0b3h,024h,002h,0cbh,0b3h,024h,002h,0cch; tile 14h
	defb 0b3h,025h,001h,0c8h,0b3h,024h,002h,0c8h,0b3h,024h,002h,0c8h,0b3h,024h,002h,0c8h; tile 15h
	defb 0b3h,025h,001h,0c8h,0b3h,024h,002h,0c6h,0b3h,024h,002h,0c7h,0b3h,024h,002h,0c8h; tile 16h
	defb 0c1h,0c2h,0c1h,0c1h,0b9h,0bah,0b9h,0b9h,0b9h,0bah,0d1h,0d1h,0bbh,0bah,09dh,09eh; tile 17h
	defb 0c1h,0c1h,0c1h,0c1h,0b9h,0b9h,0b9h,0b9h,0d1h,0d1h,0d1h,0d1h,09eh,09eh,09eh,09eh; tile 18h
	defb 0c1h,0c1h,0c2h,0c1h,0b9h,0b9h,0bah,0b9h,0d1h,0d1h,0bah,0b9h,09eh,09fh,0bah,0bbh; tile 19h
	defb 0aah,025h,001h,0c8h,0abh,024h,002h,0c8h,0ach,024h,002h,0c8h,0adh,024h,002h,0c8h; tile 1Ah
	defb 027h,024h,002h,0c8h,006h,002h,002h,0c8h,006h,002h,002h,0c8h,0f2h,0f2h,0f2h,0f3h; tile 1Bh
	defb 0b3h,025h,001h,029h,0b3h,024h,002h,004h,0b3h,024h,002h,004h,0b3h,024h,002h,004h; tile 1Ch
	defb 027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 1Dh
	defb 024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 1Eh
	defb 027h,024h,002h,0c8h,006h,002h,002h,0c8h,006h,002h,002h,0c8h,006h,002h,002h,0c8h; tile 1Fh
	defb 0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h; tile 20h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h; tile 21h
	defb 027h,024h,024h,024h,081h,082h,082h,083h,084h,085h,085h,086h,0f2h,0f2h,0f2h,0f2h; tile 22h
	defb 0b3h,0e0h,0e1h,0e3h,0b3h,0e7h,0e8h,0e9h,0b3h,0e0h,0e1h,0e3h,0b3h,0e7h,0e8h,0e9h; tile 23h
	defb 0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h,0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h; tile 24h
	defb 0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h,0eah,0ebh,0ebh,0ech,0e4h,0e5h,0e5h,0e6h; tile 25h
	defb 0b3h,0e0h,0e1h,0e3h,0b3h,0e7h,0e8h,0e9h,0b3h,0eah,0ebh,0ech,0b3h,0e4h,0e5h,0e6h; tile 26h
	defb 0b3h,0eah,0ebh,0ech,0b3h,0e4h,0e5h,0e6h,0b3h,0e0h,0e1h,0e3h,0f1h,0f2h,0f2h,0f2h; tile 27h
	defb 0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h,0e0h,0e1h,0e2h,0e3h,0f2h,0f2h,0f2h,0f2h; tile 28h
	defb 0e0h,0e1h,0e3h,0c8h,0e7h,0e8h,0e9h,0c8h,0e0h,0e1h,0e3h,0c8h,0f2h,0f2h,0f2h,0f3h; tile 29h
	defb 0eah,0ebh,0ech,0c8h,0e4h,0e5h,0e6h,0c8h,0e0h,0e1h,0e3h,0c8h,0e7h,0e8h,0e9h,0c8h; tile 2Ah
	defb 0e0h,0e1h,0e3h,0c8h,0e7h,0e8h,0e9h,0c8h,0e0h,0e1h,0e3h,0c8h,0e7h,0e8h,0e9h,0c8h; tile 2Bh
	defb 0c0h,0c1h,0c1h,0c1h,0b4h,0b9h,0b9h,0b9h,0b5h,0e0h,0e1h,0e3h,0b6h,0e7h,0e8h,0e9h; tile 2Ch
	defb 0c1h,0c1h,0c1h,0cdh,0b9h,0b9h,0b9h,0ceh,0e0h,0e1h,0e3h,0cfh,0e7h,0e8h,0e9h,0d0h; tile 2Dh
	defb 0aah,025h,001h,003h,0abh,024h,002h,004h,0ach,024h,002h,004h,0adh,024h,002h,004h; tile 2Eh
	defb 005h,001h,001h,0c9h,006h,002h,002h,0cah,006h,002h,002h,0cbh,006h,002h,002h,0cch; tile 2Fh
	defb 027h,024h,024h,024h,027h,002h,002h,002h,027h,002h,002h,002h,027h,002h,002h,002h; tile 30h
	defb 024h,025h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 31h
	defb 005h,001h,001h,028h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 32h
	defb 024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 33h
	defb 001h,001h,001h,003h,002h,002h,002h,004h,02ah,002h,002h,004h,024h,002h,002h,004h; tile 34h
	defb 025h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 35h
	defb 005h,001h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 36h
	defb 028h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 37h
	defb 025h,001h,001h,003h,024h,002h,002h,004h,024h,002h,002h,004h,024h,002h,002h,004h; tile 38h
	defb 0c1h,0c1h,0c1h,0c1h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0b9h,0bbh,0d1h,0d1h,0bbh; tile 39h
	defb 0c2h,0c1h,0c1h,0c1h,0bah,0b9h,0b9h,0b9h,0bah,0d1h,0d1h,0d1h,0bah,09dh,09eh,09fh; tile 3Ah
	defb 0b3h,025h,001h,0c5h,0b3h,024h,002h,0c8h,0b3h,024h,002h,0c8h,0b3h,024h,002h,0c8h; tile 3Bh
	defb 0c0h,0c1h,0c1h,0c2h,0b4h,0b9h,0b9h,0bah,0b5h,0b9h,0b9h,0bah,0b6h,0bbh,0bbh,0bah; tile 3Ch
	defb 0c2h,0c1h,0c1h,0cdh,0bah,0b9h,0b9h,0ceh,0bah,0b9h,0b9h,0cfh,0bah,0bbh,0bbh,0d0h; tile 3Dh
	defb 0d2h,001h,001h,029h,0b3h,02ah,002h,004h,0b3h,024h,002h,004h,0b3h,024h,002h,004h; tile 3Eh
	defb 0c1h,0cdh,0f4h,0f5h,0b9h,0ceh,0f4h,0f5h,0b9h,0cfh,0f4h,0f5h,0bbh,0d0h,0f4h,0f5h; tile 3Fh
	defb 0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f6h,0f0h,0f9h,0f5h; tile 40h
	defb 0f1h,0f2h,0a9h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h; tile 41h
	defb 089h,0c8h,0f4h,0f5h,086h,0c8h,0f4h,0f5h,083h,0c8h,0f4h,0f5h,086h,0c8h,0f4h,0f5h; tile 42h
	defb 0b3h,025h,001h,087h,0b3h,024h,002h,084h,0b3h,024h,002h,081h,0b3h,024h,002h,084h; tile 43h
	defb 0c1h,0c2h,0c1h,0cdh,0b9h,0bah,0b9h,0ceh,0d1h,0bah,0b9h,0cfh,09fh,0bah,0bbh,0d0h; tile 44h
	defb 027h,024h,024h,0c8h,006h,002h,008h,0c8h,006h,002h,002h,0c8h,006h,002h,002h,0c8h; tile 45h
	defb 027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h,0d2h,009h,002h,002h; tile 46h
	defb 0b3h,024h,024h,026h,0b3h,024h,002h,004h,0b3h,024h,002h,004h,0b3h,024h,002h,004h; tile 47h
	defb 0a9h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f9h,080h,080h,0f5h; tile 48h
	defb 024h,024h,024h,0c9h,002h,002h,002h,0cah,002h,002h,002h,0cbh,002h,002h,002h,0cch; tile 49h
	defb 0a6h,0a7h,0a6h,0a7h,0a0h,0a1h,0a0h,0a1h,0a0h,0a1h,0a0h,0a1h,0a3h,0a2h,0a3h,0a2h; tile 4Ah
	defb 0d2h,001h,001h,003h,0b3h,02ah,002h,004h,0b3h,024h,002h,004h,0b3h,024h,002h,004h; tile 4Bh
	defb 005h,001h,001h,0c5h,006h,002h,002h,0c8h,006h,002h,002h,0c8h,006h,002h,002h,0c8h; tile 4Ch
	defb 0b3h,025h,001h,028h,0b3h,024h,002h,002h,0b3h,024h,002h,002h,0b3h,024h,002h,002h; tile 4Dh
	defb 024h,025h,001h,0c8h,002h,002h,002h,0c8h,002h,002h,002h,0c8h,002h,002h,002h,0c8h; tile 4Eh
	defb 0aah,024h,024h,024h,0abh,024h,002h,002h,0ach,024h,002h,002h,0adh,024h,002h,002h; tile 4Fh
	defb 0d9h,0d4h,0d4h,0dah,0dbh,0d5h,0d8h,0dch,0dbh,0d5h,0d6h,0dch,0ddh,0d7h,0d7h,0deh; tile 50h
	defb 0b3h,024h,024h,024h,0b3h,024h,002h,002h,0b3h,024h,002h,008h,0b3h,024h,009h,0c5h; tile 51h
	defb 027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h,0f1h,0f2h,0f2h,0f2h; tile 52h
	defb 0c0h,0c1h,0c1h,0c1h,0b4h,0b9h,0b9h,0b9h,0b5h,0b9h,0b9h,0b9h,0b6h,0bbh,0bbh,0bbh; tile 53h
	defb 0c1h,0c1h,0c1h,0cdh,0b9h,0b9h,0b9h,0ceh,0b9h,0b9h,0b9h,0cfh,0bbh,0bbh,0bbh,0d0h; tile 54h
	defb 027h,024h,024h,0c9h,006h,002h,002h,0cah,006h,002h,002h,0cbh,006h,002h,002h,0cch; tile 55h
	defb 027h,025h,001h,001h,006h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 56h
	defb 001h,001h,001h,003h,081h,082h,082h,083h,084h,085h,085h,086h,081h,082h,082h,083h; tile 57h
	defb 024h,024h,024h,026h,081h,082h,082h,083h,084h,085h,085h,086h,081h,082h,082h,083h; tile 58h
	defb 001h,001h,001h,029h,081h,082h,082h,083h,084h,085h,085h,086h,081h,082h,082h,083h; tile 59h
	defb 0c0h,0c1h,0c2h,0c1h,0b4h,0b9h,0bah,0b9h,0b5h,0b9h,0bah,0d1h,0b6h,0bbh,0bah,09dh; tile 5Ah
	defb 027h,024h,024h,0c8h,006h,002h,002h,0c8h,006h,009h,002h,0c8h,0d2h,008h,002h,0c8h; tile 5Bh
	defb 0c2h,0c1h,0c1h,0c1h,0bah,0aeh,0b9h,0b9h,0bah,0b9h,0b9h,0b9h,0bah,0bbh,0bbh,0bbh; tile 5Ch
	defb 0c2h,0c1h,0c1h,0cdh,0bah,0aeh,0b9h,0ceh,0bah,0b9h,0b9h,0cfh,0bah,0bbh,0bbh,0d0h; tile 5Dh
	defb 0c1h,0c1h,0c1h,0c2h,0b9h,0b9h,0b9h,0bah,0b9h,0b9h,0b9h,0bah,0bbh,0bbh,0bbh,0bah; tile 5Eh
	defb 024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,0f2h,0f2h,0f2h,0f3h; tile 5Fh
	defb 0aah,024h,024h,026h,0abh,024h,002h,004h,0ach,024h,002h,004h,0adh,024h,002h,004h; tile 60h
	defb 024h,024h,024h,0c8h,002h,002h,002h,0c8h,002h,009h,002h,0c8h,002h,002h,002h,0c8h; tile 61h
	defb 0d2h,001h,001h,028h,0b3h,02ah,002h,002h,0b3h,024h,002h,002h,0b3h,024h,002h,002h; tile 62h
	defb 0d2h,001h,001h,0c8h,0b3h,02ah,002h,0c8h,0b3h,024h,002h,0c8h,0b3h,024h,002h,0c8h; tile 63h
	defb 027h,024h,024h,024h,081h,082h,082h,083h,084h,085h,085h,086h,081h,082h,082h,083h; tile 64h
	defb 0c1h,0c1h,0c1h,0c2h,0b9h,0b9h,0b9h,0bah,0d1h,0d1h,0d1h,0bah,09dh,09eh,09fh,0bah; tile 65h
	defb 031h,03ch,03dh,032h,035h,036h,040h,041h,042h,043h,046h,039h,048h,047h,046h,049h; tile 66h
	defb 038h,047h,046h,049h,04ah,04bh,037h,04ch,044h,080h,080h,045h,03eh,070h,071h,03fh; tile 67h
	defb 060h,070h,071h,061h,028h,070h,071h,026h,002h,070h,071h,026h,002h,070h,071h,026h; tile 68h
	defb 028h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,0f2h,0f2h,0f2h,0f2h; tile 69h
	defb 027h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h,0f2h,0f2h,0fah,0fdh; tile 6Ah
	defb 025h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,0fdh,0fbh,0f2h,0f2h; tile 6Bh
	defb 0c2h,0c1h,0c1h,0c1h,0bah,0b9h,0b9h,0b9h,0bah,0b9h,0b9h,0b9h,0bah,0bbh,0bbh,0bbh; tile 6Ch
	defb 002h,070h,071h,026h,002h,070h,071h,026h,02ah,002h,002h,004h,024h,002h,002h,004h; tile 6Dh
	defb 0b3h,025h,001h,001h,0b3h,024h,002h,002h,0b3h,024h,002h,002h,0f1h,0f2h,0f2h,0f2h; tile 6Eh
	defb 0b3h,025h,001h,001h,0b3h,024h,002h,002h,0b3h,024h,002h,002h,0b3h,024h,002h,002h; tile 6Fh
	defb 0b3h,024h,024h,024h,0b3h,024h,002h,002h,0b3h,024h,002h,002h,0b3h,024h,002h,002h; tile 70h
	defb 027h,024h,024h,024h,027h,002h,002h,002h,027h,002h,002h,002h,027h,002h,002h,002h; tile 71h
	defb 027h,001h,001h,001h,027h,002h,002h,002h,027h,002h,002h,002h,027h,002h,002h,002h; tile 72h
	defb 027h,001h,001h,001h,027h,002h,002h,002h,006h,002h,002h,002h,006h,002h,002h,002h; tile 73h
	defb 001h,001h,001h,0c8h,002h,002h,002h,0c8h,002h,002h,002h,0c8h,002h,002h,002h,0c8h; tile 74h
	defb 025h,001h,001h,0c8h,002h,002h,002h,0c8h,002h,002h,002h,0c8h,0f2h,0f2h,0f2h,0f3h; tile 75h
	defb 029h,024h,024h,024h,006h,002h,002h,002h,006h,002h,002h,002h,0f2h,0f2h,0f2h,0f2h; tile 76h
	defb 001h,001h,001h,003h,002h,002h,002h,004h,002h,002h,002h,004h,002h,002h,002h,004h; tile 77h
	defb 001h,001h,001h,0c8h,002h,002h,002h,0c8h,02ah,002h,002h,0c8h,024h,002h,002h,0c8h; tile 78h
	defb 024h,024h,024h,026h,002h,002h,002h,004h,002h,002h,002h,004h,0f2h,0f2h,0fah,0fdh; tile 79h
	defb 027h,024h,024h,024h,081h,082h,082h,083h,084h,085h,085h,086h,0fdh,0fbh,0f2h,0f2h; tile 7Ah
; B330h. Tile set base. 205 tiles of 16 bytes up to the next label: 4 by 4 cell ids, tile id I at this address plus I * 16 (expand_map). The records that use it have ids up to 91h, so the tiles after that are not reached by those ids.
tileset_prison_b1_0:
	defb 0f1h,0f2h,0f2h,0f2h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f6h,0f0h,0f0h,0f0h; tile 00h
	defb 0f2h,0f2h,0f2h,0f2h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h; tile 01h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f6h,0f0h,0f0h,0f0h; tile 02h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f0h,0f0h,0f0h,0f7h; tile 03h
	defb 0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile 04h
	defb 080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 05h
	defb 0f1h,0f2h,0f2h,0f2h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f4h,080h,080h,080h; tile 06h
	defb 0f2h,0f2h,0f2h,0f3h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,080h,080h,080h,0f5h; tile 07h
	defb 0f2h,0f2h,0f2h,0f3h,080h,080h,080h,0f5h,080h,080h,080h,0f5h,0f0h,0f0h,0f0h,0f7h; tile 08h
	defb 0f4h,080h,080h,0f8h,0f4h,080h,080h,080h,0f4h,080h,080h,080h,0f6h,0f0h,0f0h,0f0h; tile 09h
	defb 0f1h,0f2h,0f2h,0f3h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h,0f4h,080h,080h,0f5h; tile 0Ah
	defb 0b1h,065h,061h,064h,0b2h,067h,063h,062h,0b3h,065h,061h,060h,0f1h,0f2h,0f2h,0f2h; tile 0Bh
	defb 066h,065h,066h,065h,063h,062h,063h,062h,061h,060h,061h,060h,0f2h,0f2h,0f2h,0f2h; tile 0Ch
	defb 066h,065h,061h,064h,063h,062h,063h,062h,061h,060h,061h,060h,0f2h,0f2h,0f2h,0f2h; tile 0Dh
	defb 0aah,065h,061h,0c9h,0abh,067h,063h,0cah,0ach,065h,061h,0cbh,0adh,067h,063h,0cch; tile 0Eh
	defb 0c1h,0c1h,0c1h,0c1h,0b9h,0d1h,0d1h,0b9h,0b9h,0b9h,0b9h,0b9h,0bbh,0d1h,0d1h,0bbh; tile 0Fh
	defb 0b1h,065h,061h,074h,0b2h,067h,063h,0c8h,0b3h,065h,061h,0c8h,0b3h,067h,063h,0c8h; tile 10h
	defb 061h,060h,061h,060h,063h,062h,063h,062h,061h,060h,061h,060h,063h,062h,063h,062h; tile 11h
	defb 072h,060h,061h,060h,0b3h,068h,063h,062h,0b3h,065h,061h,060h,0b3h,067h,063h,062h; tile 12h
	defb 061h,060h,061h,0c6h,063h,062h,063h,0c7h,061h,060h,061h,0c8h,063h,062h,063h,0c8h; tile 13h
	defb 0b1h,065h,061h,0c6h,0b2h,067h,063h,0c7h,0b3h,065h,061h,0c8h,0b3h,067h,063h,0c8h; tile 14h
	defb 072h,060h,061h,074h,0b3h,068h,063h,0c8h,0b3h,065h,061h,0c8h,0b3h,067h,063h,0c8h; tile 15h
	defb 0b1h,065h,061h,060h,0b2h,067h,063h,062h,0b3h,065h,061h,060h,0b3h,067h,063h,062h; tile 16h
	defb 061h,060h,061h,0c9h,063h,062h,063h,0cah,061h,060h,061h,0cbh,063h,062h,063h,0cch; tile 17h
	defb 0b1h,065h,061h,0c9h,0b2h,067h,063h,0cah,0b3h,065h,061h,0cbh,0b3h,067h,063h,0cch; tile 18h
	defb 066h,065h,066h,065h,063h,062h,063h,062h,061h,060h,061h,060h,063h,062h,063h,062h; tile 19h
	defb 061h,060h,061h,064h,063h,062h,063h,062h,061h,060h,061h,060h,063h,062h,063h,062h; tile 1Ah
	defb 054h,054h,054h,0c6h,054h,054h,054h,0c7h,054h,054h,054h,0c8h,0f2h,0f2h,0f2h,0f3h; tile 1Bh
	defb 054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,0f2h,0f2h,0f2h,0f2h; tile 1Ch
	defb 066h,065h,066h,050h,063h,062h,063h,053h,061h,060h,061h,053h,0f2h,0f2h,0f2h,0f2h; tile 1Dh
	defb 050h,050h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,0f2h,0f2h,0f2h,0f2h; tile 1Eh
	defb 054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h; tile 1Fh
	defb 0aah,050h,054h,054h,0abh,050h,054h,054h,0ach,050h,054h,054h,0adh,050h,054h,054h; tile 20h
	defb 071h,054h,054h,054h,0b3h,058h,054h,054h,0b3h,050h,054h,054h,0b3h,050h,054h,054h; tile 21h
	defb 0b1h,051h,056h,0c6h,0b2h,052h,055h,0c7h,0b3h,051h,056h,0c8h,0b3h,052h,055h,0c8h; tile 22h
	defb 0aah,050h,054h,0c9h,0abh,050h,054h,0cah,0ach,050h,054h,0cbh,0adh,050h,054h,0cch; tile 23h
	defb 0aah,050h,054h,0c6h,0abh,050h,054h,0c7h,0ach,050h,054h,0c8h,0adh,050h,054h,0c8h; tile 24h
	defb 050h,050h,054h,0c6h,054h,054h,054h,0c7h,054h,054h,054h,0c8h,054h,054h,054h,0c8h; tile 25h
	defb 050h,050h,050h,050h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h; tile 26h
	defb 050h,050h,054h,057h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h,054h; tile 27h
	defb 054h,054h,054h,0c6h,054h,054h,054h,0c7h,054h,054h,054h,0c8h,054h,054h,054h,0c8h; tile 28h
	defb 0b1h,087h,082h,083h,0b2h,08ah,085h,086h,0b3h,065h,061h,060h,0b3h,067h,063h,062h; tile 29h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h; tile 2Ah
	defb 0c0h,0c1h,0c1h,0c1h,0b4h,0b9h,0d1h,0b9h,0b5h,0b9h,0b9h,0b9h,0b6h,0bbh,0d1h,0bbh; tile 2Bh
	defb 0c1h,0c2h,0c2h,0c1h,0b9h,0bah,0bah,0b9h,0b9h,0bah,0bah,0b9h,0bbh,0bah,0bah,0bbh; tile 2Ch
	defb 0c1h,0c2h,0a6h,0a7h,0b9h,0bah,0a0h,0a1h,0b9h,0bah,0a0h,0a1h,0bbh,0bah,0a3h,0a2h; tile 2Dh
	defb 0a6h,0a7h,0c2h,0c1h,0a0h,0a1h,0bah,0aeh,0a0h,0a1h,0bah,0b9h,0a3h,0a2h,0bah,0bbh; tile 2Eh
	defb 0d9h,0d4h,0d4h,0dah,0dbh,0d5h,0d8h,0dch,0dbh,0d5h,0d6h,0dch,0ddh,0d7h,0d7h,0deh; tile 2Fh
	defb 0e0h,0e1h,0e2h,0e3h,0e7h,0e8h,0e8h,0e9h,0eah,0ebh,0ebh,0ech,0e4h,0e5h,0e5h,0e6h; tile 30h
	defb 0b1h,087h,088h,089h,0b2h,08ah,085h,086h,0b3h,087h,082h,083h,0b3h,08ah,085h,086h; tile 31h
	defb 087h,088h,088h,089h,084h,085h,085h,086h,081h,082h,082h,083h,084h,085h,085h,086h; tile 32h
	defb 087h,082h,082h,083h,084h,085h,085h,086h,081h,082h,082h,083h,084h,085h,085h,086h; tile 33h
	defb 087h,082h,082h,0c6h,084h,085h,085h,0c7h,081h,082h,082h,0c8h,084h,085h,085h,0c8h; tile 34h
	defb 0b1h,087h,082h,083h,0b2h,08ah,085h,086h,0b3h,087h,082h,083h,0b3h,08ah,085h,086h; tile 35h
	defb 081h,082h,082h,083h,084h,085h,085h,086h,087h,082h,082h,083h,08ah,085h,085h,086h; tile 36h
	defb 081h,082h,082h,075h,084h,085h,085h,0c8h,087h,082h,082h,0c8h,08ah,085h,085h,0c8h; tile 37h
	defb 0c2h,0c1h,0c1h,0cdh,0bah,0b9h,0b9h,0ceh,0bah,0b9h,0b9h,0cfh,0bah,0bbh,0bbh,0d0h; tile 38h
	defb 0c1h,0c1h,0c1h,0c2h,0b9h,0d1h,0b9h,0bah,0b9h,0b9h,0b9h,0bah,0bbh,0d1h,0bbh,0bah; tile 39h
	defb 051h,052h,051h,052h,056h,055h,056h,055h,055h,056h,055h,056h,056h,055h,056h,055h; tile 3Ah
	defb 051h,052h,051h,052h,056h,055h,056h,055h,055h,056h,055h,073h,056h,055h,056h,0c8h; tile 3Bh
	defb 051h,052h,051h,0c6h,056h,055h,056h,0c7h,055h,056h,055h,0c8h,056h,055h,056h,0c8h; tile 3Ch
	defb 051h,052h,051h,0c6h,056h,055h,056h,0c7h,0f2h,0f2h,0f2h,0f2h,0f0h,0f0h,0f0h,0f0h; tile 3Dh
	defb 051h,052h,051h,052h,056h,055h,056h,055h,0f1h,0f2h,0f2h,0f2h,0f6h,0f0h,0f0h,0f0h; tile 3Eh
	defb 051h,052h,051h,052h,056h,055h,056h,055h,0f2h,0f2h,0f2h,0f2h,0f0h,0f0h,0f0h,0f0h; tile 3Fh
	defb 070h,056h,055h,056h,0b3h,05ah,056h,055h,0b3h,052h,055h,056h,0b3h,051h,056h,055h; tile 40h
	defb 055h,056h,055h,056h,056h,055h,056h,055h,055h,056h,055h,056h,056h,055h,056h,055h; tile 41h
	defb 055h,056h,055h,0c6h,056h,055h,056h,0c7h,055h,056h,055h,0c8h,070h,055h,056h,0c8h; tile 42h
	defb 051h,056h,055h,059h,056h,055h,056h,055h,055h,056h,055h,056h,056h,055h,056h,055h; tile 43h
	defb 0b3h,052h,055h,056h,0b3h,051h,056h,055h,0b3h,052h,055h,056h,0b3h,051h,056h,073h; tile 44h
	defb 055h,056h,055h,056h,056h,055h,056h,055h,055h,056h,055h,056h,0f1h,0f2h,0f2h,0f2h; tile 45h
	defb 055h,056h,055h,056h,056h,055h,056h,055h,055h,056h,055h,056h,0f2h,0f2h,0f2h,0f2h; tile 46h
	defb 055h,056h,055h,056h,056h,055h,056h,055h,055h,056h,055h,056h,0f2h,0f2h,0f2h,0f3h; tile 47h
	defb 055h,056h,055h,0c6h,056h,055h,056h,0c7h,055h,056h,055h,0c8h,056h,055h,056h,0c8h; tile 48h
	defb 055h,056h,055h,0c9h,056h,055h,056h,0cah,05ah,056h,055h,0cbh,052h,055h,056h,0cch; tile 49h
	defb 0c1h,0c1h,0c1h,0cdh,0b9h,0d1h,0b9h,0ceh,0b9h,0b9h,0b9h,0cfh,0bbh,0d1h,0bbh,0d0h; tile 4Ah
	defb 0c0h,0c2h,0d9h,0d4h,0b4h,0bah,0dbh,0d5h,0b5h,0bah,0dbh,0d5h,0b6h,0bah,0ddh,0d7h; tile 4Bh
	defb 0d4h,0dah,0c2h,0cdh,0d8h,0dch,0bah,0ceh,0d6h,0dch,0bah,0cfh,0d7h,0deh,0bah,0d0h; tile 4Ch
	defb 0aah,024h,039h,03ah,0abh,024h,035h,030h,0ach,025h,035h,030h,0adh,024h,002h,037h; tile 4Dh
	defb 03ah,03bh,03ch,0c6h,030h,030h,036h,0c7h,030h,030h,036h,0c8h,030h,038h,004h,0c8h; tile 4Eh
	defb 005h,001h,003h,0c6h,006h,002h,004h,0c7h,005h,001h,003h,0c8h,006h,002h,004h,0c8h; tile 4Fh
	defb 0b1h,024h,002h,029h,0b2h,024h,002h,004h,0b3h,025h,001h,003h,0f2h,0f2h,0f2h,0f2h; tile 50h
	defb 039h,03ah,03bh,03ch,035h,030h,030h,036h,005h,037h,038h,003h,0f2h,0f2h,0f2h,0f2h; tile 51h
	defb 027h,024h,024h,026h,006h,002h,002h,004h,005h,001h,001h,003h,0fah,0fdh,0fdh,0fbh; tile 52h
	defb 027h,024h,026h,0c6h,006h,002h,004h,0c7h,005h,001h,003h,0c8h,0f2h,0f2h,0f2h,0f2h; tile 53h
	defb 027h,024h,024h,026h,006h,002h,002h,004h,005h,001h,001h,003h,0f2h,0f2h,0f2h,0f2h; tile 54h
	defb 0b1h,025h,001h,0c9h,0b2h,024h,002h,0cah,0b3h,025h,001h,0cbh,0b3h,024h,002h,0cch; tile 55h
	defb 0b1h,025h,001h,0c5h,0b2h,024h,002h,0c8h,0b3h,025h,001h,0c8h,0b3h,024h,002h,0c8h; tile 56h
	defb 0b1h,024h,024h,026h,0b2h,024h,002h,004h,0b3h,025h,001h,003h,0b3h,024h,002h,004h; tile 57h
	defb 027h,024h,024h,026h,006h,002h,002h,004h,005h,001h,001h,003h,006h,002h,002h,004h; tile 58h
	defb 039h,03ah,03bh,03ch,035h,030h,030h,036h,035h,030h,030h,036h,006h,037h,038h,004h; tile 59h
	defb 027h,025h,001h,003h,006h,002h,002h,004h,005h,001h,001h,003h,006h,002h,002h,004h; tile 5Ah
	defb 090h,091h,091h,092h,097h,085h,085h,093h,0c2h,0d1h,098h,099h,09ah,0d2h,09bh,083h; tile 5Bh
	defb 058h,038h,03dh,038h,059h,03ah,039h,03ah,05ah,03ch,03bh,03ch,05bh,041h,03fh,040h; tile 5Ch
	defb 03dh,038h,03dh,038h,039h,03ah,039h,03ah,03bh,03ch,03bh,03ch,03fh,041h,03fh,040h; tile 5Dh
	defb 03dh,038h,03dh,030h,039h,03ah,039h,031h,03bh,03eh,03bh,032h,03fh,041h,03fh,033h; tile 5Eh
	defb 09ah,09ch,09bh,083h,0d0h,09dh,09eh,09fh,003h,001h,001h,001h,002h,002h,002h,002h; tile 5Fh
	defb 05ch,001h,001h,001h,05ch,001h,002h,002h,05ch,001h,002h,002h,05ch,001h,002h,002h; tile 60h
	defb 001h,001h,007h,034h,002h,002h,006h,034h,002h,002h,005h,034h,002h,002h,006h,034h; tile 61h
	defb 05ch,001h,002h,002h,05ch,001h,002h,002h,05ch,001h,002h,002h,05ch,001h,002h,002h; tile 62h
	defb 002h,002h,005h,034h,002h,002h,006h,034h,002h,002h,005h,034h,002h,002h,006h,034h; tile 63h
	defb 05ch,001h,002h,002h,05ch,001h,002h,002h,05ch,001h,002h,002h,07bh,066h,066h,066h; tile 64h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,066h,066h,066h,066h; tile 65h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,066h,066h,069h,068h; tile 66h
	defb 002h,002h,005h,034h,002h,002h,006h,034h,002h,002h,005h,034h,068h,06ah,066h,07ch; tile 67h
	defb 001h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 68h
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h; tile 69h
	defb 03dh,038h,03dh,038h,039h,03ah,039h,03ah,0dch,0ddh,0deh,03ch,0bch,0bdh,0beh,041h; tile 6Ah
	defb 095h,095h,096h,001h,086h,086h,088h,001h,086h,086h,088h,001h,0dfh,0f0h,0f1h,001h; tile 6Bh
	defb 0f2h,0f3h,0f4h,001h,003h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h; tile 6Ch
	defb 001h,001h,001h,001h,001h,002h,002h,002h,001h,002h,002h,002h,002h,002h,002h,002h; tile 6Dh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h; tile 6Eh
	defb 081h,082h,083h,0c6h,084h,085h,086h,0c7h,061h,060h,061h,0c8h,063h,062h,063h,0c8h; tile 6Fh
	defb 0b8h,0b9h,0b9h,0b9h,0a8h,0a0h,0a0h,0a0h,0bch,0a3h,0a3h,0a3h,0a7h,0a1h,0a1h,0a1h; tile 70h
	defb 0b9h,0b9h,0b9h,0b9h,0a0h,0a0h,0a0h,0a0h,0a3h,0a3h,0a3h,0a3h,0a1h,0a1h,0b0h,0b1h; tile 71h
	defb 0bah,0b9h,0b9h,0b9h,0a2h,0a0h,0a0h,0a0h,0a4h,0a3h,0a3h,0a3h,0b2h,0b3h,0a1h,0a1h; tile 72h
	defb 0b9h,0b9h,0b9h,0bbh,0a0h,0a0h,0a0h,0a9h,0a3h,0a3h,0a3h,0bdh,0a1h,0a1h,0a1h,0aah; tile 73h
	defb 0a6h,000h,000h,000h,0a6h,000h,081h,081h,0a6h,000h,081h,081h,0a6h,000h,081h,081h; tile 74h
	defb 000h,000h,000h,000h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h; tile 75h
	defb 088h,000h,000h,000h,086h,081h,081h,081h,086h,081h,081h,081h,086h,081h,081h,081h; tile 76h
	defb 000h,000h,000h,0abh,081h,081h,083h,0abh,081h,081h,083h,0abh,081h,081h,083h,0abh; tile 77h
	defb 0a6h,000h,081h,081h,0a6h,000h,081h,081h,0a6h,000h,081h,081h,0a6h,000h,081h,081h; tile 78h
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h; tile 79h
	defb 086h,081h,081h,081h,086h,081h,081h,081h,086h,081h,081h,081h,086h,081h,081h,081h; tile 7Ah
	defb 081h,081h,083h,0abh,081h,081h,083h,0abh,081h,081h,083h,0abh,081h,081h,083h,0abh; tile 7Bh
	defb 0a6h,000h,081h,081h,0a6h,000h,081h,081h,0a6h,000h,081h,081h,0beh,082h,084h,084h; tile 7Ch
	defb 081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,084h,084h,084h,084h; tile 7Dh
	defb 086h,081h,081h,081h,086h,081h,081h,081h,086h,081h,081h,081h,085h,084h,084h,084h; tile 7Eh
	defb 081h,081h,083h,0abh,081h,081h,083h,0abh,081h,081h,083h,0abh,084h,084h,087h,0ach; tile 7Fh
	defb 090h,042h,06eh,07dh,04bh,041h,041h,041h,04ch,07eh,041h,041h,04dh,041h,06fh,041h; tile 80h
	defb 042h,042h,06dh,068h,041h,041h,041h,069h,041h,041h,041h,06ah,041h,041h,041h,06bh; tile 81h
	defb 042h,042h,07dh,042h,041h,041h,07eh,041h,041h,071h,072h,06fh,041h,073h,074h,041h; tile 82h
	defb 01ch,01bh,01eh,01bh,016h,017h,019h,017h,016h,017h,016h,017h,01ah,017h,016h,017h; tile 83h
	defb 041h,01bh,01ch,01bh,041h,01bh,016h,017h,041h,01bh,016h,017h,041h,01bh,019h,017h; tile 84h
	defb 01eh,01bh,01ch,076h,019h,017h,016h,076h,01dh,017h,01ah,076h,016h,018h,016h,076h; tile 85h
	defb 041h,01bh,016h,017h,041h,01bh,016h,017h,041h,01bh,016h,017h,041h,01bh,01ah,017h; tile 86h
	defb 016h,017h,019h,076h,016h,017h,01ah,076h,019h,01fh,016h,076h,01ah,017h,015h,076h; tile 87h
	defb 041h,01bh,016h,017h,041h,01bh,016h,017h,041h,01bh,016h,017h,05eh,063h,063h,063h; tile 88h
	defb 016h,017h,016h,076h,019h,017h,015h,076h,016h,017h,01ah,076h,063h,063h,063h,05fh; tile 89h
	defb 04ah,01bh,016h,017h,04bh,01bh,016h,018h,04ch,01bh,016h,017h,04dh,01bh,01ah,017h; tile 8Ah
	defb 01ah,017h,01dh,04eh,016h,017h,01ah,04fh,016h,01fh,016h,050h,01ah,017h,015h,051h; tile 8Bh
	defb 016h,017h,016h,017h,01ah,018h,016h,01dh,016h,01fh,016h,017h,063h,063h,05fh,017h; tile 8Ch
	defb 016h,017h,016h,017h,016h,017h,019h,017h,016h,017h,016h,017h,01ah,05eh,063h,063h; tile 8Dh
	defb 016h,017h,016h,017h,01ah,018h,016h,01dh,016h,01fh,016h,017h,016h,017h,016h,017h; tile 8Eh
	defb 01ah,017h,016h,017h,016h,017h,019h,017h,016h,017h,016h,017h,01ah,017h,016h,017h; tile 8Fh
	defb 066h,065h,066h,050h,063h,062h,063h,053h,061h,060h,061h,053h,063h,062h,063h,053h; tile 90h
	defb 081h,082h,082h,083h,084h,085h,085h,086h,061h,060h,061h,060h,063h,062h,063h,062h; tile 91h
	defb 0ffh,0aah,0aah,000h,000h,000h,000h,000h,000h,025h,000h,0bdh,097h,07ch,030h,0ffh; tile 92h
	defb 0ffh,0aah,0aah,000h,000h,000h,000h,020h,000h,005h,000h,00ch,0f0h,06ch,010h,00ah; tile 93h
	defb 0f4h,06ah,014h,00ah,0f4h,06ah,014h,00ah,0f4h,06ah,014h,087h,0ffh,000h,0bdh,0f9h; tile 94h
	defb 006h,0bbh,0fbh,014h,0abh,0ebh,004h,0abh,0fbh,004h,0abh,0fbh,004h,0bbh,0fbh,004h; tile 95h
	defb 0bbh,0fbh,004h,083h,083h,004h,0bbh,0fbh,004h,0bbh,0fbh,014h,0abh,0ebh,004h,0abh; tile 96h
	defb 0fbh,004h,0abh,0fbh,004h,0bbh,0fbh,004h,0bbh,0fbh,004h,0ffh,0ffh,000h,0ffh,0ffh; tile 97h
	defb 000h,000h,0ffh,000h,055h,055h,0aah,0aah,0ffh,000h,000h,0aah,000h,0ffh,0ffh,0ffh; tile 98h
	defb 0dfh,0dfh,080h,0f4h,0feh,000h,0f4h,0feh,000h,004h,0feh,000h,050h,056h,0a8h,0a8h; tile 99h
	defb 0feh,000h,000h,0aah,000h,0f8h,0feh,0f8h,06ch,0feh,00ch,057h,0ffh,000h,041h,0d7h; tile 9Ah
	defb 001h,06ah,0ebh,002h,042h,0ebh,002h,06ah,0ffh,002h,002h,0d7h,02ah,02ah,0ffh,002h; tile 9Bh
	defb 028h,0d7h,028h,0fdh,0ffh,001h,0ffh,0ffh,0ffh,07ah,07bh,082h,07ah,07bh,082h,07ah; tile 9Ch
	defb 07bh,082h,082h,003h,0fah,0c2h,0fbh,002h,0bah,0bbh,042h,0a0h,0a7h,040h,0bfh,0bfh; tile 9Dh
	defb 040h,0d2h,092h,06dh,080h,0bfh,040h,000h,052h,080h,01ah,063h,09ch,0beh,0e7h,018h; tile 9Eh
	defb 09dh,0ffh,000h,0c2h,0eeh,042h,0cah,0feh,0c2h,042h,0eeh,042h,04ah,0feh,042h,0c2h; tile 9Fh
	defb 0eeh,042h,04ah,0feh,042h,0c2h,0eeh,042h,04ah,07eh,0c2h,082h,0beh,001h,0c1h,0c1h; tile A0h
	defb 040h,0cch,0deh,040h,0e1h,0e1h,061h,0cch,0deh,040h,0c1h,0cdh,041h,0ceh,0deh,04eh; tile A1h
	defb 0d0h,0d1h,050h,002h,0d7h,02ah,042h,0d7h,028h,040h,0d7h,028h,042h,0cbh,024h,040h; tile A2h
	defb 0d7h,020h,048h,0c9h,010h,062h,0e3h,00ch,000h,0ffh,000h,000h,0d5h,000h,054h,0fdh; tile A3h
	defb 000h,000h,095h,000h,03eh,0ffh,03eh,06bh,0ffh,07fh,0d5h,0ffh,0ffh,041h,0ffh,07fh; tile A4h
	defb 069h,057h,0ffh,0d5h,0ffh,07fh,055h,0ffh,07fh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,06bh; tile A5h
	defb 0ffh,07fh,055h,0ffh,07fh,0c1h,0ffh,0ffh,069h,0d7h,07fh,0e1h,0dfh,07fh,055h,07fh; tile A6h
	defb 0ffh,0d5h,0ffh,07fh,055h,0ffh,07fh,07fh,0ffh,07fh,0dfh,0ffh,0ffh,07fh,0ffh,07fh; tile A7h
	defb 03eh,0beh,03eh,0c3h,0bfh,0feh,0aah,0feh,0ffh,0abh,0ffh,0feh,0aah,0ffh,0feh,0feh; tile A8h
	defb 0ffh,0feh,0bfh,0ffh,0ffh,0feh,0feh,0feh,07eh,07eh,07eh,0abh,0ffh,0feh,0aah,0ffh; tile A9h
	defb 0feh,0beh,0ffh,0feh,0ffh,0ffh,0ffh,056h,07eh,07eh,0aah,0feh,0feh,083h,0ffh,0ffh; tile AAh
	defb 0d2h,0afh,0feh,0c2h,0eeh,042h,0cah,0eeh,082h,086h,0eeh,006h,07eh,0feh,07eh,0d6h; tile ABh
	defb 0feh,0feh,0abh,0ffh,0ffh,082h,0ffh,0feh,0d3h,0afh,0feh,06ah,07bh,082h,082h,0fbh; tile ACh
	defb 002h,083h,0fbh,003h,082h,0fah,002h,08bh,0fbh,002h,072h,0fbh,002h,086h,0f6h,086h; tile ADh
	defb 089h,089h,089h,0e2h,0eeh,061h,07fh,0ffh,03fh,03fh,0ffh,000h,080h,0ffh,080h,07fh; tile AEh
	defb 07fh,07fh,0c0h,0c0h,000h,02eh,0eeh,010h,09fh,09fh,09fh,024h,02fh,020h,026h,0efh; tile AFh
	defb 020h,0e3h,0fbh,0a4h,042h,06bh,004h,002h,02bh,044h,065h,06fh,021h,022h,067h,020h; tile B0h
	defb 045h,06fh,041h,044h,074h,004h,064h,0f7h,004h,0a7h,0bfh,045h,022h,0b6h,040h,020h; tile B1h
	defb 0b4h,042h,026h,076h,004h,044h,0e6h,004h,022h,076h,002h,03fh,0ffh,000h,072h,0e2h; tile B2h
	defb 01dh,077h,0d7h,028h,057h,0d7h,028h,057h,0d7h,028h,057h,0d7h,028h,057h,0d7h,028h; tile B3h
	defb 057h,0d7h,028h,057h,0d7h,028h,057h,0d7h,028h,041h,0dfh,020h,061h,0e0h,01fh,01eh; tile B4h
	defb 0deh,021h,040h,0deh,021h,060h,0e0h,01fh,017h,0d7h,028h,0ffh,0ffh,000h,0ffh,0ffh; tile B5h
	defb 000h,000h,000h,002h,044h,085h,07ah,03ch,0bdh,042h,000h,0fdh,002h,040h,000h,0ffh; tile B6h
	defb 0ebh,0d5h,014h,057h,0d7h,028h,057h,0d7h,028h,057h,0d7h,028h,057h,0d7h,028h,05fh; tile B7h
	defb 099h,03dh,07fh,0b3h,03bh,07fh,0e6h,066h,04ch,0ffh,07fh,0bbh,0fbh,004h,083h,0c3h; tile B8h
	defb 03ch,0feh,0ffh,000h,0feh,0ffh,000h,0feh,09bh,0dch,0feh,033h,0b8h,0feh,067h,064h; tile B9h
	defb 0ceh,0ffh,0fch,0f4h,0feh,000h,0f4h,0feh,000h,004h,006h,004h,086h,006h,0fah,0fah; tile BAh
	defb 0feh,000h,004h,0feh,004h,006h,006h,0fah,0f6h,03eh,000h,0bah,0bbh,042h,082h,083h; tile BBh
	defb 07ah,07ah,07bh,082h,07ah,05bh,092h,05ah,07bh,0b2h,07ah,07bh,0b2h,07ah,07bh,082h; tile BCh
	defb 082h,0fbh,002h,09fh,09fh,09fh,090h,090h,090h,0a0h,0a0h,0a0h,0e4h,0e0h,0e0h,0c0h; tile BDh
	defb 0c0h,0c0h,0d0h,0c0h,0c0h,082h,080h,080h,080h,080h,080h,000h,000h,000h,023h,008h; tile BEh
	defb 008h,003h,000h,000h,043h,004h,004h,00fh,000h,000h,017h,008h,008h,01dh,022h,022h; tile BFh
	defb 07fh,000h,000h,0fdh,0feh,0fch,00dh,00eh,00ch,025h,006h,004h,007h,004h,004h,003h; tile C0h
	defb 002h,002h,043h,002h,002h,009h,001h,001h,001h,001h,001h,000h,000h,000h,004h,000h; tile C1h
	defb 000h,041h,001h,000h,001h,003h,001h,010h,002h,000h,042h,003h,002h,005h,021h,021h; tile C2h
	defb 000h,000h,000h,028h,008h,000h,008h,05ch,008h,054h,0f7h,054h,083h,0a3h,083h,020h; tile C3h
	defb 03fh,020h,01fh,0dfh,01fh,0c0h,0ffh,0c0h,03eh,03eh,03eh,0fah,0deh,0dah,07bh,06fh; tile C4h
	defb 06bh,01bh,00ah,008h,0f0h,092h,090h,0e1h,0e2h,0e0h,002h,006h,002h,0c6h,0bfh,087h; tile C5h
	defb 078h,078h,078h,000h,000h,000h,080h,000h,000h,000h,000h,000h,03ah,000h,000h,0bfh; tile C6h
	defb 040h,040h,0fbh,004h,004h,0bfh,040h,000h,0f7h,008h,008h,0fbh,0fdh,083h,0fdh,083h; tile C7h
	defb 0fdh,083h,0fdh,083h,0fdh,083h,0fdh,002h,0fdh,0ffh,000h,012h,03ch,052h,0bch,092h; tile C8h
	defb 03ch,052h,0bch,092h,03ch,052h,0bch,092h,03ch,052h,0bch,0ffh,000h,0fdh,0feh,0fdh; tile C9h
	defb 0feh,0f9h,0feh,002h,0fch,002h,0fch,002h,0fch,0feh,000h,0ffh,000h,0ffh,07fh,0ffh; tile CAh
	defb 07fh,0ffh,07fh,000h,06ah,000h,06ah,000h,07fh,07fh,000h,080h,0ffh,080h,0ffh,080h; tile CBh
	defb 0d4h,083h,0d5h,0aah,0d5h,0abh,0d4h,080h,0ffh,0ffh,000h,000h,0ffh,000h,0ffh,000h; tile CCh
