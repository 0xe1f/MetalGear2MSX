; Pair 30/31 at 8000h / A000h. page_pair_30 maps it (fixed addresses read from banks 1-3 and bank 09).
; The whole pair is one event database: trigger lists (match_5, take_rec), roll tables (rec_roll), the flag-to-script table find_24 searches, and the dialogue scripts they point at.

; 8000h. Twelve words, read by fixed address from banks 1-3. 8000h is the word table walk_8000 indexes by A (eight trigger lists); 8002h, 8004h, 8006h, 8008h and 800Ah are trigger lists walk_30 runs; 800Ch is the table of 24h script words find_24 searches; 800Eh is a trigger list word_800e returns; 8010h, 8012h and 8014h are the trigger lists seq_pick runs; 8016h is the script rows_09 hands to bank 09.
slots_8000:
	defw lists_8037
	defw recs_8452
	defw recs_8533
	defw recs_8542
	defw recs_84b1
	defw recs_84ed
	defw scripts_be76
	defw recs_82aa
	defw recs_850b
	defw recs_8498
	defw recs_847a
	defw script_8018
; 8018h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8018:
	defb 002h,076h,02eh,035h,04bh,01dh,019h,016h,013h,00eh,000h,01dh,018h,00bh,015h,00fh
	defb 0e6h,0feh,084h,082h,093h,082h,03ch,053h,026h,043h,031h,0e4h,0e4h,0e4h,0ffh
; 8037h. Eight words, one trigger list per index. walk_8000 picks one with lookup_word.
lists_8037:
	defw recs_8047
	defw recs_80af
	defw recs_8112
	defw recs_813f
	defw recs_8188
	defw recs_81ca
	defw recs_8296
	defw recs_82a9
; 8047h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8047:
	defb 002h,053h,0a1h,000h		; 2 test bytes 53,A1, bit 4 clear, script
	defw script_9636
	defb 003h,050h,07ah,0a1h,000h		; 3 test bytes 50,7A,A1, bit 4 clear, script
	defw script_9df2
	defb 004h,04ch,05eh,02fh,0a1h,000h		; 4 test bytes 4C,5E,2F,A1, bit 4 clear, script
	defw script_9db3
	defb 004h,03eh,03fh,062h,0a1h,000h		; 4 test bytes 3E,3F,62,A1, bit 4 clear, script
	defw script_9bd4
	defb 003h,0a4h,0a5h,035h,000h		; 3 test bytes A4,A5,35, bit 4 clear, script
	defw script_9f58
	defb 003h,021h,071h,05ah,001h		; 3 test bytes 21,71,5A, bit 4 clear, roll table
	defw roll_8415
	defb 082h,008h,009h,003h,006h,000h		; 2 test bytes 08,09; at pager 03h screen 06h, bit 4 clear, script
	defw script_9ab8
	defb 003h,00fh,010h,08eh,000h		; 3 test bytes 0F,10,8E, bit 4 clear, script
	defw script_9ab8
	defb 003h,014h,015h,088h,001h		; 3 test bytes 14,15,88, bit 4 clear, roll table
	defw roll_8404
	defb 001h,058h,000h		; 1 test byte 58, bit 4 clear, script
	defw script_9eb6
	defb 001h,08ch,001h		; 1 test byte 8C, bit 4 clear, roll table
	defw roll_840e
	defb 001h,08dh,001h		; 1 test byte 8D, bit 4 clear, roll table
	defw roll_83f7
	defb 001h,08bh,000h		; 1 test byte 8B, bit 4 clear, script
	defw script_9e8a
	defb 081h,06ch,000h,003h,001h		; 1 test byte 6C; at pager 00h screen 03h, bit 4 clear, roll table
	defw roll_83ed
	defb 081h,06ch,000h,009h,001h		; 1 test byte 6C; at pager 00h screen 09h, bit 4 clear, roll table
	defw roll_83ed
	defb 000h,001h		; no test bytes, bit 4 clear, roll table
	defw roll_83d4
	defb 0ffh
; 80AFh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_80af:
	defb 002h,07ah,052h,000h		; 2 test bytes 7A,52, bit 4 clear, script
	defw script_95e9
	defb 002h,07ah,051h,000h		; 2 test bytes 7A,51, bit 4 clear, script
	defw script_95e9
	defb 003h,07bh,050h,07ah,000h		; 3 test bytes 7B,50,7A, bit 4 clear, script
	defw script_95af
	defb 002h,047h,049h,000h		; 2 test bytes 47,49, bit 4 clear, script
	defw script_94af
	defb 082h,040h,07dh,013h,004h,000h		; 2 test bytes 40,7D; at pager 13h screen 04h, bit 4 clear, script
	defw script_9447
	defb 082h,040h,07eh,013h,004h,000h		; 2 test bytes 40,7E; at pager 13h screen 04h, bit 4 clear, script
	defw script_9394
	defb 002h,078h,03ah,000h		; 2 test bytes 78,3A, bit 4 clear, script
	defw script_927f
	defb 002h,02ch,081h,000h		; 2 test bytes 2C,81, bit 4 clear, script
	defw script_9554
	defb 002h,03bh,03fh,001h		; 2 test bytes 3B,3F, bit 4 clear, roll table
	defw roll_841c
	defb 004h,021h,071h,080h,05ah,000h		; 4 test bytes 21,71,80,5A, bit 4 clear, script
	defw script_91f9
	defb 004h,021h,071h,07fh,05ah,000h		; 4 test bytes 21,71,7F,5A, bit 4 clear, script
	defw script_91af
	defb 004h,020h,082h,01fh,05ah,000h		; 4 test bytes 20,82,1F,5A, bit 4 clear, script
	defw script_9300
	defb 001h,083h,001h		; 1 test byte 83, bit 4 clear, roll table
	defw roll_8441
	defb 001h,096h,000h		; 1 test byte 96, bit 4 clear, script
	defw script_960e
	defb 001h,094h,001h		; 1 test byte 94, bit 4 clear, roll table
	defw roll_841c
	defb 0ffh
; 8112h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8112:
	defb 002h,046h,049h,000h		; 2 test bytes 46,49, bit 4 clear, script
	defw script_a38e
	defb 002h,03ah,078h,000h		; 2 test bytes 3A,78, bit 4 clear, script
	defw script_a2fd
	defb 002h,03ch,079h,000h		; 2 test bytes 3C,79, bit 4 clear, script
	defw script_a1cd
	defb 002h,038h,097h,000h		; 2 test bytes 38,97, bit 4 clear, script
	defw script_a13f
	defb 002h,039h,098h,000h		; 2 test bytes 39,98, bit 4 clear, script
	defw script_a13f
	defb 004h,01fh,075h,05ah,099h,000h		; 4 test bytes 1F,75,5A,99, bit 4 clear, script
	defw script_a024
	defb 002h,076h,00eh,000h		; 2 test bytes 76,0E, bit 4 clear, script
	defw script_9fc3
	defb 0ffh
; 813Fh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_813f:
	defb 002h,09ah,084h,000h		; 2 test bytes 9A,84, bit 4 clear, script
	defw script_88e1
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_8944
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_897a
	defb 002h,04ch,07ah,000h		; 2 test bytes 4C,7A, bit 4 clear, script
	defw script_87cc
	defb 001h,085h,000h		; 1 test byte 85, bit 4 clear, script
	defw script_8be7
	defb 003h,092h,086h,05ah,000h		; 3 test bytes 92,86,5A, bit 4 clear, script
	defw script_8a90
	defb 003h,087h,01ch,01bh,000h		; 3 test bytes 87,1C,1B, bit 4 clear, script
	defw script_8dc3
	defb 003h,014h,015h,088h,000h		; 3 test bytes 14,15,88, bit 4 clear, script
	defw script_8d37
	defb 002h,089h,058h,000h		; 2 test bytes 89,58, bit 4 clear, script
	defw script_8ae0
	defb 002h,00ch,08ah,000h		; 2 test bytes 0C,8A, bit 4 clear, script
	defw script_8ac3
	defb 002h,05ah,07ah,001h		; 2 test bytes 5A,7A, bit 4 clear, roll table
	defw roll_83b2
	defb 002h,059h,07ah,001h		; 2 test bytes 59,7A, bit 4 clear, roll table
	defw roll_8396
	defb 0ffh
; 8188h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8188:
	defb 002h,050h,07ah,000h		; 2 test bytes 50,7A, bit 4 clear, script
	defw script_b5b9
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b5ff
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b61e
	defb 003h,03fh,03eh,062h,000h		; 3 test bytes 3F,3E,62, bit 4 clear, script
	defw script_b233
	defb 003h,037h,036h,09dh,000h		; 3 test bytes 37,36,9D, bit 4 clear, script
	defw script_b1a9
	defb 002h,033h,032h,000h		; 2 test bytes 33,32, bit 4 clear, script
	defw script_b11b
	defb 003h,087h,01ch,01bh,000h		; 3 test bytes 87,1C,1B, bit 4 clear, script
	defw script_b042
	defb 003h,015h,014h,088h,000h		; 3 test bytes 15,14,88, bit 4 clear, script
	defw script_af2e
	defb 003h,010h,00fh,08eh,000h		; 3 test bytes 10,0F,8E, bit 4 clear, script
	defw script_ae2f
	defb 082h,009h,008h,003h,006h,000h		; 2 test bytes 09,08; at pager 03h screen 06h, bit 4 clear, script
	defw script_ad09
	defb 0ffh
; 81CAh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_81ca:
	defb 003h,074h,026h,02eh,001h		; 3 test bytes 74,26,2E, bit 4 clear, roll table
	defw roll_844b
	defb 002h,073h,023h,000h		; 2 test bytes 73,23, bit 4 clear, script
	defw script_ac80
	defb 003h,072h,022h,05ah,000h		; 3 test bytes 72,22,5A, bit 4 clear, script
	defw script_aa88
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_aac6
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_aad5
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_aaff
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ab21
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ab43
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ab50
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_abda
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_abe8
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ac24
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ac32
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ac80
	defb 002h,071h,00eh,001h		; 2 test bytes 71,0E, bit 4 clear, roll table
	defw roll_844b
	defb 003h,00dh,070h,09bh,000h		; 3 test bytes 0D,70,9B, bit 4 clear, script
	defw script_a548
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a567
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a572
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a589
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a5a0
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a606
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a612
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a64b
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a668
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a685
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a6a1
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a752
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a77d
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a830
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a83f
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a8d3
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a8e8
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a94e
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a962
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a9a4
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a9b5
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a9be
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_aa4f
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_aa77
	defb 0ffh
; 8296h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8296:
	defb 002h,072h,023h,000h		; 2 test bytes 72,23, bit 4 clear, script
	defw script_a4b3
	defb 003h,072h,021h,05ah,000h		; 3 test bytes 72,21,5A, bit 4 clear, script
	defw script_a4b3
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_a51e
	defb 0ffh
; 82A9h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_82a9:
	defb 0ffh
; 82AAh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_82aa:
	defb 083h,04eh,04fh,08fh,012h,002h,000h		; 3 test bytes 4E,4F,8F; at pager 12h screen 02h, bit 4 clear, script
	defw script_b346
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b3a4
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b416
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b50f
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b51c
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b558
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b56d
	defb 005h,05bh,04ch,05eh,02fh,0a1h,000h		; 5 test bytes 5B,4C,5E,2F,A1, bit 4 clear, script
	defw script_9db3
	defb 006h,05dh,030h,05fh,049h,0a1h,06fh,000h		; 6 test bytes 5D,30,5F,49,A1,6F, bit 4 clear, script
	defw script_9f8c
	defb 084h,060h,042h,041h,011h,013h,004h,000h		; 4 test bytes 60,42,41,11; at pager 13h screen 04h, bit 4 clear, script
	defw script_b8cf
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b8e6
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b904
	defb 004h,061h,03eh,062h,03fh,000h		; 4 test bytes 61,3E,62,3F, bit 4 clear, script
	defw script_b957
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b9a9
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b9ba
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ba29
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ba3d
	defb 083h,092h,034h,063h,00dh,005h,000h		; 3 test bytes 92,34,63; at pager 0Dh screen 05h, bit 4 clear, script
	defw script_8b80
	defb 084h,064h,02bh,06dh,05ch,00ah,000h,000h		; 4 test bytes 64,2B,6D,5C; at pager 0Ah screen 00h, bit 4 clear, script
	defw script_8afa
	defb 083h,065h,01dh,09eh,00fh,000h,000h		; 3 test bytes 65,1D,9E; at pager 0Fh screen 00h, bit 4 clear, script
	defw script_8d71
	defb 082h,019h,018h,00bh,005h,000h		; 2 test bytes 19,18; at pager 0Bh screen 05h, bit 4 clear, script
	defw script_8859
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_889e
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_88af
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_88e1
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_8944
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_897a
	defb 082h,066h,067h,009h,002h,000h		; 2 test bytes 66,67; at pager 09h screen 02h, bit 4 clear, script
	defw script_9ef4
	defb 002h,068h,013h,000h		; 2 test bytes 68,13, bit 4 clear, script
	defw script_8ced
	defb 083h,012h,058h,033h,007h,00bh,000h		; 3 test bytes 12,58,33; at pager 07h screen 0Bh, bit 4 clear, script
	defw script_b899
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b8b2
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b8ba
	defb 083h,069h,00dh,070h,007h,00ch,000h		; 3 test bytes 69,0D,70; at pager 07h screen 0Ch, bit 4 clear, script
	defw script_96b4
	defb 083h,094h,06ah,016h,001h,003h,000h		; 3 test bytes 94,6A,16; at pager 01h screen 03h, bit 4 clear, script
	defw script_854c
	defb 083h,004h,06bh,06ch,000h,008h,000h		; 3 test bytes 04,6B,6C; at pager 00h screen 08h, bit 4 clear, script
	defw script_99cd
	defb 082h,06eh,002h,000h,006h,000h		; 2 test bytes 6E,02; at pager 00h screen 06h, bit 4 clear, script
	defw script_97c2
	defb 0ffh
; 8396h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_8396:
	defb 009h				; 9 entries
	defw 00000h,script_85d3,script_865d,script_86e7,script_8738,script_8780,script_87cc,script_87ea,script_8825
	defb 01eh,023h,028h,02dh,032h,037h,05ah,05fh,064h
; 83B2h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_83b2:
	defb 00bh				; 11 entries
	defw 00000h,script_89ad,script_89fd,script_8a36,script_8a90,script_8780,script_87cc,script_87ea,script_8c0f,script_8c55,script_8c9e
	defb 019h,01eh,023h,028h,02dh,032h,04bh,050h,055h,05ah,064h
; 83D4h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_83d4:
	defb 008h				; 8 entries
	defw 00000h,script_9636,script_9670,script_972c,script_9790,script_986e,script_9ab8,script_9cc7
	defb 019h,023h,02dh,037h,041h,04bh,055h,064h
; 83EDh. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_83ed:
	defb 003h				; 3 entries
	defw 00000h,script_97f0,script_9814
	defb 014h,03ch,064h
; 83F7h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_83f7:
	defb 004h				; 4 entries
	defw 00000h,script_986e,script_990f,script_996e
	defb 014h,028h,03ch,064h
; 8404h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_8404:
	defb 003h				; 3 entries
	defw script_99fa,script_9a7b,script_9ab8
	defb 028h,050h,064h
; 840Eh. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_840e:
	defb 002h				; 2 entries
	defw script_9b71,script_9bb2
	defb 032h,064h
; 8415h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_8415:
	defb 002h				; 2 entries
	defw script_9c45,script_9cc7
	defb 050h,064h
; 841Ch. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_841c:
	defb 00ch				; 12 entries
	defw 00000h,script_8dee,script_8e40,script_8e60,script_8e8f,script_8ec9,script_8f08,script_8f34,script_8fb2,script_9071,script_90eb,script_916c
	defb 01eh,028h,032h,037h,03ch,041h,046h,04bh,050h,055h,05ah,064h
; 8441h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_8441:
	defb 003h				; 3 entries
	defw 00000h,script_8fb2,script_9071
	defb 028h,046h,064h
; 844Bh. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_844b:
	defb 002h				; 2 entries
	defw 00000h,script_acc8
	defb 032h,064h
; 8452h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8452:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw script_b7b6
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b7c8
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b7d9
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b7f7
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b82e
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b846
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b870
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b883
	defb 0ffh
; 847Ah. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_847a:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw script_bb3c
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_bb5b
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_bb67
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_bcad
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_bcc2
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_bd04
	defb 0ffh
; 8498h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8498:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw script_b957
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_b9a9
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_b9ba
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_ba29
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_ba3d
	defb 0ffh
; 84B1h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_84b1:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw script_af42
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_af5f
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_af7b
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b00f
	defb 0feh,010h,000h			; counter 16, then the script
	defw script_b021
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b04e
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b091
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b0a2
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b11f
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b137
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b182
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_b19d
	defb 0ffh
; 84EDh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_84ed:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw script_bd33
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bd52
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bd6c
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bd94
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bdb4
	defb 0feh,020h,000h			; counter 32, then the script
	defw script_bdcb
	defb 0ffh
; 850Bh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_850b:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw script_ba59
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ba62
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ba7a
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_ba82
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bac7
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bacf
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bb0e
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bb19
	defb 0ffh
; 8533h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8533:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw script_bddf
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_bdfe
	defb 0feh,001h,000h			; counter 1, then the script
	defw script_be3e
	defb 0ffh
; 8542h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8542:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw script_be4a
	defb 0feh,0a0h,000h			; counter 160, then the script
	defw script_be5b
	defb 0ffh
; 854Ch. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_854c:
	defb 002h,078h,050h,034h,030h,0e5h,09dh,0ebh,0a7h,0ebh,0e4h,0e4h,0feh,09dh,0ebh,0a7h
	defb 0ebh,0e4h,09dh,0abh,081h,093h,0e6h,0fdh,0b4h,0d0h,0ebh,094h,0a7h,08ch,093h,038h
	defb 030h,037h,026h,071h,02ah,056h,036h,0f8h,03eh,0feh,02ah,04bh,0b3h,0adh,0b4h,0bdh
	defb 0ebh,0a6h,0adh,0bch,03ah,0f8h,03bh,0f8h,049h,030h,037h,026h,0feh,04dh,03dh,0e6h
	defb 0fdh,05dh,02ah,04bh,0e5h,02eh,02eh,03dh,05dh,026h,034h,026h,03dh,02eh,038h,039h
	defb 04bh,0feh,050h,02ah,04dh,02ah,04bh,0e4h,0e4h,0feh,029h,048h,02ch,03ah,034h,037h
	defb 04dh,038h,029h,047h,027h,050h,0e6h,0fdh,08bh,0d1h,082h,099h,08ch,082h,03eh,002h
	defb 005h,001h,0e4h,002h,006h,04ah,0e6h,0feh,0f8h,07bh,0f8h,071h,030h,037h,0e1h,0e4h
	defb 0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 85D3h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_85d3:
	defb 002h,078h,0b3h,0adh,0b4h,0bdh,0ebh,0beh,0a8h,03dh,089h,082h,0b7h,082h,03eh,0f8h
	defb 045h,0f8h,007h,003h,0feh,02ah,026h,0e5h,0f8h,045h,0f8h,02eh,005h,02ah,026h,05dh
	defb 037h,0e6h,0fdh,002h,02ah,026h,053h,0f8h,046h,0f8h,005h,0f8h,022h,0f8h,078h,0f8h
	defb 02ah,0e5h,085h,087h,098h,082h,089h,0e5h,0feh,083h,0f8h,02fh,0e6h,0fdh,003h,02ah
	defb 026h,03eh,0bbh,0cfh,086h,0e5h,004h,02ah,026h,03eh,088h,0adh,086h,0d1h,0feh,082h
	defb 02ah,026h,03eh,036h,09bh,0aah,080h,0e5h,005h,02ah,026h,03eh,0f8h,012h,0f8h,023h
	defb 034h,0feh,035h,03dh,0f8h,038h,02ah,036h,09bh,0aah,080h,0e6h,0fdh,00ch,002h,03eh
	defb 0bfh,086h,0e5h,0b8h,0adh,0a3h,087h,089h,0e5h,00ch,003h,03eh,0f8h,034h,0feh,089h
	defb 082h,04ah,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 865Dh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_865d:
	defb 002h,078h,0b3h,0adh,0b4h,0bdh,0ebh,0beh,0a8h,03ah,03eh,083h,0a9h,0c0h,0ebh,08fh
	defb 0ebh,053h,0feh,003h,0f8h,072h,025h,04dh,050h,0e6h,0fdh,0f8h,04ah,083h,0a9h,0c0h
	defb 0ebh,08fh,0ebh,053h,005h,010h,0e5h,004h,010h,0e5h,003h,010h,0feh,0e5h,002h,010h
	defb 03ah,0f8h,020h,043h,04ch,0e5h,0f8h,036h,083h,0a9h,0c0h,0ebh,08fh,0ebh,03eh,0feh
	defb 003h,010h,0e5h,00ch,002h,0e5h,00ch,003h,03ah,038h,043h,04dh,03dh,0e6h,0fdh,02eh
	defb 02eh,03dh,083h,0a9h,0c0h,0ebh,08fh,0ebh,03eh,019h,01fh,01eh,00fh,01ch,0feh,012h
	defb 00fh,00bh,020h,00fh,018h,038h,035h,053h,071h,037h,0f8h,027h,0f8h,010h,060h,0feh
	defb 04ah,062h,039h,026h,038h,026h,02dh,039h,026h,03dh,04ah,0e6h,0fdh,050h,02ah,071h
	defb 034h,0e1h,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 86E7h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_86e7:
	defb 002h,078h,093h,081h,0a9h,039h,04bh,005h,010h,03ah,025h,04dh,050h,0e6h,0feh,005h
	defb 010h,03eh,03ch,0f8h,012h,0f8h,023h,034h,035h,03dh,0f8h,038h,02ah,036h,0f8h,01eh
	defb 0f8h,069h,039h,0feh,03dh,0fdh,05dh,02ah,04bh,08ah,082h,094h,0e5h,08bh,0d2h,087h
	defb 0bch,082h,0e5h,0aah,0cfh,085h,0feh,0ebh,0a8h,0ebh,0a0h,0e5h,08bh,0d1h,087h,08bh
	defb 0d0h,039h,052h,02ah,053h,025h,04dh,0feh,03dh,0e4h,0e4h,0e4h,059h,072h,025h,03ch
	defb 0fbh
; 8738h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8738:
	defb 002h,078h,0f8h,00eh,02ah,026h,03dh,0b8h,08ch,093h,08bh,0d1h,0ebh,093h,03eh,00ch
	defb 003h,03dh,0b2h,0feh,09fh,08bh,0d2h,0a7h,0f8h,02fh,041h,036h,039h,053h,071h,037h
	defb 026h,04dh,050h,0e6h,0fdh,03ah,056h,0f8h,04bh,03ah,036h,02ah,028h,04dh,02dh,061h
	defb 0b2h,09fh,08bh,0d2h,0a7h,086h,0feh,03ah,03eh,0f8h,013h,051h,036h,02dh,037h,03ch
	defb 0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8780h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8780:
	defb 002h,078h,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,03ah,03eh,0f8h,044h,05bh,026h
	defb 03dh,02eh,061h,0feh,047h,034h,035h,053h,026h,04dh,03dh,0e6h,0f8h,035h,0f8h,00ch
	defb 0f8h,00eh,02eh,02ch,03dh,0f8h,03ah,08eh,0feh,082h,089h,0b4h,0e4h,0e4h,0e4h,0fdh
	defb 0a0h,0b4h,0d0h,086h,039h,02eh,061h,047h,034h,035h,05dh,02ah,04bh,0aeh,081h,03eh
	defb 0feh,039h,026h,050h,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 87CCh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_87cc:
	defb 002h,078h,0f8h,01ch,03eh,08fh,081h,09fh,0adh,0b0h,053h,050h,04dh,026h,03dh,0e0h
	defb 0e4h,0e4h,0e4h,0feh,025h,038h,03ah,030h,037h,0e5h,0b2h,0a1h,0adh,0fbh
; 87EAh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_87ea:
	defb 002h,078h,02eh,02eh,03dh,0bch,080h,03eh,031h,065h,037h,089h,0adh,0c4h,0d1h,0ebh
	defb 08fh,032h,0feh,026h,054h,074h,02fh,04eh,037h,04dh,03dh,0e6h,0fdh,033h,04eh,05ch
	defb 04eh,03dh,013h,00dh,085h,0ebh,0bch,053h,039h,026h,038h,025h,02dh,0feh,04bh,04eh
	defb 039h,026h,050h,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8825h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8825:
	defb 002h,078h,0f8h,022h,0f8h,078h,0f8h,02ah,03ah,03eh,02eh,03dh,0a5h,082h,08ah,081h
	defb 03dh,0b6h,0adh,0c1h,082h,0feh,053h,050h,02ah,04dh,09eh,0cfh,0c5h,053h,025h,04dh
	defb 050h,0e6h,0fdh,0f8h,047h,0f8h,002h,030h,037h,0f8h,018h,037h,0e4h,0e4h,0e4h,059h
	defb 072h,025h,03ch,0fbh
; 8859h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8859:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e0h,050h,034h,030h,0e4h,0e4h,0e4h,0feh,08bh
	defb 0d2h,082h,08fh,081h,053h,062h,04eh,035h,072h,071h,037h,036h,02ah,043h,071h,0feh
	defb 035h,072h,071h,034h,03dh,0e0h,0e0h,034h,031h,02dh,037h,0e0h,0fdh,0e4h,0e4h,0e4h
	defb 09eh,0a8h,09bh,0f8h,054h,0f8h,023h,038h,08dh,0cfh,08bh,0d2h,087h,053h,038h,0feh
	defb 04eh,034h,03dh,03ah,0fbh
; 889Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_889e:
	defb 002h,076h,061h,02eh,05dh,0e1h,0e0h,0e4h,0e4h,0e4h,0f8h,02fh,0f8h,02dh,03eh,0e1h
	defb 0fbh
; 88AFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_88af:
	defb 002h,078h,0e4h,0e4h,0e4h,050h,02ah,04bh,039h,026h,0e6h,0f8h,067h,02ah,02ch,030h
	defb 02fh,04eh,037h,0feh,034h,02ah,04bh,0e6h,08fh,0abh,0ebh,0beh,0a8h,03dh,061h,02eh
	defb 02ah,05dh,038h,029h,0feh,047h,027h,02dh,061h,0e4h,0e4h,0e4h,033h,027h,05dh,050h
	defb 0e0h,0fbh
; 88E1h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_88e1:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e0h,0f8h,006h,0e4h,0e4h,0e4h,0f8h,006h,053h
	defb 031h,04dh,03dh,0e6h,0feh,050h,034h,030h,03dh,0f8h,000h,02ah,04bh,0e4h,0e4h,0e4h
	defb 083h,0a9h,0c0h,0ebh,08fh,0ebh,0feh,03dh,0f8h,006h,053h,031h,04dh,0e6h,0fdh,033h
	defb 04eh,02ah,04bh,0e4h,0e4h,0e4h,0f8h,004h,02ah,04bh,03eh,0c7h,0adh,0c5h,03dh,04ah
	defb 0feh,027h,039h,0f8h,006h,053h,02bh,02eh,028h,04dh,050h,0e6h,0f8h,03eh,038h,027h
	defb 030h,04fh,02ah,0feh,04bh,03eh,0f8h,034h,03dh,039h,053h,04eh,04dh,0f8h,006h,053h
	defb 031h,04dh,0fbh
; 8944h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8944:
	defb 003h,076h,0f8h,03eh,057h,02ah,04bh,0f8h,034h,03dh,0f8h,006h,0e4h,0e4h,0e4h,0f8h
	defb 004h,02ah,04bh,0c7h,0adh,0c5h,0feh,0f8h,006h,0e4h,0e4h,0e4h,0f8h,000h,02ah,04bh
	defb 083h,0a9h,0c0h,0ebh,08fh,0ebh,0f8h,006h,0e1h,0feh,0f8h,006h,03dh,09eh,0cfh,0c5h
	defb 053h,060h,02bh,034h,039h,0fbh
; 897Ah. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_897a:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e0h,02ah,04eh,04bh,050h,034h,030h,03dh,0a0h
	defb 08dh,0adh,0feh,086h,03ah,0f8h,013h,053h,036h,02ah,039h,02ah,071h,034h,044h,034h
	defb 026h,0e6h,0feh,05dh,02dh,061h,03eh,048h,02ch,02bh,037h,071h,0e0h,043h,071h,037h
	defb 04dh,050h,0fbh
; 89ADh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_89ad:
	defb 002h,078h,08fh,0abh,0ebh,0beh,0a8h,03eh,034h,02ah,02fh,007h,001h,001h,0a1h,0ebh
	defb 093h,0a8h,0feh,0e5h,0f8h,045h,0f8h,007h,002h,010h,0e5h,0f8h,045h,0f8h,02eh,002h
	defb 010h,0e5h,002h,001h,010h,0e5h,0feh,003h,001h,010h,0e5h,004h,001h,010h,0e5h,005h
	defb 001h,010h,0e8h,01ch,0e9h,0e6h,0fdh,003h,001h,010h,03ah,0f8h,062h,045h,02bh,03dh
	defb 0c0h,0a6h,0adh,0b8h,053h,025h,04dh,0feh,050h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 89FDh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_89fd:
	defb 002h,078h,08fh,0abh,0ebh,0beh,0a8h,03eh,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch
	defb 0b6h,0adh,0feh,081h,086h,051h,0f8h,018h,050h,034h,032h,04dh,04ah,027h,03ah,0f8h
	defb 01fh,04bh,04eh,034h,0f8h,016h,0feh,0f8h,026h,0f8h,048h,039h,086h,0d2h,092h,0adh
	defb 04ah,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8A36h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8a36:
	defb 002h,078h,083h,0a9h,0c0h,0ebh,08fh,0ebh,03eh,004h,0f8h,072h,025h,04dh,050h,0e6h
	defb 0f8h,062h,083h,0a9h,0feh,0c0h,0ebh,08fh,0ebh,053h,00ch,002h,0e5h,002h,010h,0e5h
	defb 002h,001h,010h,03ah,038h,0feh,043h,04ch,0e6h,0fdh,0f8h,046h,0f8h,005h,083h,0a9h
	defb 0c0h,0ebh,08fh,0ebh,053h,002h,010h,0e5h,003h,001h,010h,0e5h,0feh,0f8h,050h,083h
	defb 0a9h,0c0h,0ebh,08fh,0ebh,053h,002h,010h,0e5h,004h,001h,010h,03ah,038h,0feh,043h
	defb 04dh,050h,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8A90h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8a90:
	defb 002h,078h,002h,001h,010h,02ah,04bh,003h,001h,010h,03ah,03eh,0a6h,08dh,0adh,085h
	defb 081h,0b8h,0feh,0adh,053h,025h,071h,034h,03eh,05ah,0e6h,031h,02eh,030h,02bh,036h
	defb 026h,02dh,061h,0feh,082h,0adh,0bch,082h,03ah,039h,04dh,050h,0e4h,0e4h,059h,072h
	defb 025h,03ch,0fbh
; 8AC3h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8ac3:
	defb 002h,078h,043h,04ah,026h,03dh,0a2h,0a7h,03eh,089h,0adh,0c3h,08ch,047h,036h,02ah
	defb 028h,039h,0feh,026h,050h,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8AE0h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8ae0:
	defb 002h,078h,0b4h,0a6h,081h,08fh,0adh,090h,086h,039h,04bh,004h,010h,03ah,025h,04dh
	defb 050h,0feh,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8AFAh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8afa:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e5h,08fh,0abh,0ebh,0beh,0a8h,03ah,0c3h,0a6h
	defb 08bh,0d1h,0feh,0ebh,093h,02eh,027h,02ah,087h,0adh,0a9h,0adh,0f8h,06fh,03dh,0c0h
	defb 0a6h,0adh,0b8h,053h,0feh,025h,071h,034h,060h,030h,074h,0e1h,0fdh,033h,02eh,02ah
	defb 04bh,099h,0adh,0b0h,0a6h,081h,0b8h,0ebh,053h,025h,04eh,062h,087h,0feh,0a9h,0bdh
	defb 08ch,051h,038h,063h,02eh,028h,04bh,04eh,04dh,050h,0e6h,0fdh,099h,0adh,0b0h,0a6h
	defb 081h,0b8h,0ebh,03eh,0b3h,0adh,0b4h,0bdh,0ebh,0beh,0a8h,03dh,0feh,002h,010h,03dh
	defb 0f8h,04ah,03ah,025h,04dh,03eh,05ah,04ah,0e6h,0fdh,085h,0adh,08bh,0d0h,08ah,081h
	defb 03dh,0f8h,028h,03ah,0f8h,018h,034h,02eh,038h,053h,025h,04dh,0feh,03dh,0e4h,0e4h
	defb 0e4h,059h,072h,025h,03ch,0fbh
; 8B80h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8b80:
	defb 002h,0deh,084h,0a9h,05dh,0e6h,09bh,0c8h,0adh,03dh,0ebh,0f8h,052h,05dh,0e6h,033h
	defb 02eh,02ah,04bh,0feh,0b8h,081h,0bfh,060h,02bh,04dh,03dh,03eh,0f8h,062h,045h,02bh
	defb 03dh,02ah,05bh,053h,040h,0feh,026h,034h,038h,02bh,05dh,02dh,05dh,05bh,0e6h,0fdh
	defb 026h,036h,047h,03eh,0f8h,050h,045h,02bh,05dh,053h,025h,04dh,08bh,0d1h,0adh,085h
	defb 0adh,0feh,05dh,02dh,02ah,058h,045h,02bh,053h,02ah,050h,04dh,052h,05dh,0e6h,0fdh
	defb 033h,03dh,08bh,0d1h,0adh,085h,0adh,051h,03dh,053h,031h,039h,0feh,0e4h,0e4h,0e4h
	defb 027h,043h,02ch,048h,04eh,04ah,0fbh
; 8BE7h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8be7:
	defb 002h,078h,0f8h,02ch,0f8h,06eh,0f8h,02dh,03dh,0f8h,046h,03dh,02eh,038h,03eh,050h
	defb 034h,030h,060h,047h,050h,02ah,0feh,04bh,039h,026h,050h,0e6h,0feh,0b2h,0a1h,0adh
	defb 0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8C0Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8c0f:
	defb 002h,078h,0b3h,0adh,0b4h,0bdh,0ebh,0beh,0a8h,038h,08fh,0abh,0ebh,0beh,0a8h,03dh
	defb 08ch,081h,0feh,0b1h,0adh,03eh,029h,039h,059h,04ah,0e6h,0fdh,036h,043h,04ch,040h
	defb 034h,036h,03dh,0beh,0a8h,03eh,08ch,081h,089h,082h,060h,036h,0feh,039h,053h,071h
	defb 037h,026h,04dh,038h,026h,027h,02eh,038h,059h,072h,039h,026h,0e1h,0feh,0e4h,0e4h
	defb 0e4h,059h,072h,025h,03ch,0fbh
; 8C55h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8c55:
	defb 002h,078h,080h,084h,0b4h,0d0h,08bh,0adh,03ah,03eh,03dh,071h,037h,039h,026h,02dh
	defb 061h,0fdh,0b3h,0adh,0b4h,0bdh,0ebh,0beh,0a8h,038h,08fh,0abh,0ebh,0beh,0a8h,03eh
	defb 0f8h,045h,0f8h,007h,0feh,060h,036h,039h,053h,071h,037h,026h,04dh,071h,037h,026h
	defb 027h,02eh,061h,047h,034h,0feh,035h,03dh,082h,0abh,08ah,051h,02bh,026h,034h,02dh
	defb 061h,0feh,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8C9Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8c9e:
	defb 002h,078h,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,03ah,03eh,029h,029h,02ch,03dh
	defb 02eh,061h,0feh,047h,034h,035h,053h,026h,04dh,060h,030h,074h,027h,0e1h,0fdh,05dh
	defb 02ah,04bh,0e5h,02eh,061h,047h,034h,035h,053h,0f8h,030h,0f8h,049h,04ch,060h,02bh
	defb 04dh,0feh,0f8h,055h,02fh,039h,02ah,02ch,04eh,0f8h,02fh,0f8h,02dh,053h,034h,02ch
	defb 02fh,052h,025h,04dh,0feh,03dh,04ah,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8CEDh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8ced:
	defb 002h,078h,03eh,04dh,062h,04dh,095h,09dh,0adh,03dh,084h,086h,094h,0abh,02ah,04bh
	defb 038h,04ch,0feh,04ah,032h,034h,039h,04ch,02eh,03dh,031h,039h,04bh,030h,026h,050h
	defb 0e6h,0fdh,025h,04dh,02ch,038h,086h,0d1h,0cfh,0e5h,086h,0d1h,0cfh,038h,0f8h,006h
	defb 053h,030h,037h,0feh,0f8h,018h,036h,02ah,04dh,050h,0e6h,0f8h,047h,0f8h,002h,030h
	defb 037h,0feh,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8D37h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8d37:
	defb 002h,078h,08fh,081h,087h,082h,09fh,08ah,081h,0a8h,03eh,099h,081h,0adh,0bch,00eh
	defb 03ah,08eh,0feh,082h,0beh,031h,04dh,034h,046h,03ah,03bh,043h,03dh,0f8h,062h,0f8h
	defb 04ah,03dh,0bfh,086h,089h,0feh,03ah,025h,04dh,071h,037h,02bh,026h,034h,02dh,061h
	defb 0e6h,0fdh,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8D71h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8d71:
	defb 002h,078h,084h,087h,0b4h,0d2h,082h,041h,03dh,0bch,080h,03eh,08bh,0adh,0f8h,049h
	defb 0f8h,01ah,051h,040h,0feh,032h,055h,034h,046h,03ah,03bh,04ch,02ah,034h,046h,04bh
	defb 04eh,034h,04bh,030h,026h,0feh,050h,0e6h,0fdh,060h,047h,084h,082h,086h,0d1h,082h
	defb 08bh,0d2h,090h,05dh,02ah,04bh,01ah,0e4h,00ch,0feh,060h,085h,0adh,08fh,0adh,03ah
	defb 099h,085h,081h,060h,02bh,04dh,03eh,05ah,04ah,0feh,0e4h,0e4h,0e4h,059h,072h,025h
	defb 03ch,0fbh
; 8DC3h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8dc3:
	defb 002h,078h,0b0h,0a9h,097h,0ebh,0bch,0e1h,0feh,0e4h,0e4h,0e4h,08fh,0abh,0ebh,0beh
	defb 0a8h,03dh,002h,001h,02ah,026h,03dh,0f8h,050h,03ah,0feh,025h,04dh,071h,037h,02bh
	defb 026h,034h,050h,0e4h,0e4h,0e4h,059h,072h,025h,03ch,0fbh
; 8DEEh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8dee:
	defb 002h,079h,083h,081h,0a4h,082h,038h,09ah,086h,0d2h,082h,0f8h,01ah,03dh,035h,053h
	defb 026h,03eh,086h,0feh,0d2h,082h,09bh,051h,02ah,052h,059h,04dh,02ah,061h,027h,02ah
	defb 060h,03eh,039h,026h,0feh,0fdh,086h,0d2h,082h,09bh,051h,089h,087h,09bh,087h,030h
	defb 037h,039h,031h,065h,02bh,02eh,0feh,038h,051h,031h,04dh,08dh,081h,08bh,0adh,0f8h
	defb 074h,053h,025h,04dh,02ah,061h,027h,02ah,0feh,05dh,0e4h,0e4h,0e4h,019h,020h,00fh
	defb 01ch,0fbh
; 8E40h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8e40:
	defb 002h,079h,08bh,0d2h,082h,0aeh,081h,053h,0f8h,052h,0f8h,069h,03dh,026h,030h,051h
	defb 036h,04ah,02ch,031h,0feh,04dh,03dh,05dh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 8E60h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8e60:
	defb 002h,079h,02fh,026h,057h,043h,060h,025h,02bh,04bh,046h,05ah,0f8h,038h,02bh,03dh
	defb 063h,063h,04dh,0feh,034h,046h,03ah,08ah,081h,0b8h,081h,0b1h,0adh,03dh,0bch,0a7h
	defb 0d2h,087h,051h,030h,0feh,04fh,0e0h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 8E8Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8e8f:
	defb 002h,079h,08ah,0bdh,081h,0bdh,0a8h,038h,03eh,08dh,081h,08bh,0adh,0f8h,048h,0b1h
	defb 0adh,085h,081h,0feh,03dh,0a2h,0adh,0b8h,081h,060h,0e5h,0f8h,038h,02bh,03dh,063h
	defb 04dh,081h,08bh,053h,088h,0feh,0cfh,092h,081h,0a5h,082h,081h,0adh,038h,039h,04dh
	defb 0e6h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 8EC9h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8ec9:
	defb 002h,079h,02fh,063h,030h,02fh,038h,026h,027h,03dh,03eh,0f8h,031h,03dh,08ch,086h
	defb 09eh,03ah,030h,0feh,03dh,063h,02eh,052h,060h,02ch,04dh,047h,03dh,05dh,0e6h,0feh
	defb 033h,03dh,0f8h,031h,03dh,08ch,086h,09eh,03eh,08fh,081h,087h,091h,030h,034h,038h
	defb 02bh,0feh,03ah,060h,02bh,04dh,0e6h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 8F08h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8f08:
	defb 002h,079h,0f8h,03ah,0f8h,02fh,060h,03dh,099h,0adh,0b8h,0adh,03ah,0a2h,099h,0adh
	defb 085h,081h,093h,082h,0feh,03eh,039h,026h,0e6h,0feh,0f8h,027h,0f8h,010h,051h,030h
	defb 052h,059h,04fh,0e6h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 8F34h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8f34:
	defb 002h,079h,08bh,0d2h,087h,0b2h,03dh,004h,001h,0f8h,010h,0f8h,069h,03eh,0b1h,0ebh
	defb 0a0h,051h,02fh,02dh,0feh,04dh,065h,02bh,05dh,0e6h,08bh,0d2h,082h,085h,03dh,034h
	defb 046h,081h,041h,088h,091h,0feh,083h,086h,053h,025h,036h,043h,071h,037h,026h,04dh
	defb 03dh,060h,025h,034h,043h,03dh,0feh,085h,081h,092h,0adh,053h,03ah,064h,02ch,039h
	defb 071h,037h,026h,04dh,0e6h,0fdh,0f8h,047h,0f8h,002h,0f8h,074h,053h,047h,071h,038h
	defb 047h,092h,081h,085h,030h,037h,026h,04dh,0f8h,028h,0feh,0f8h,069h,05dh,0e6h,05dh
	defb 02ah,04bh,08bh,0d2h,087h,0b2h,004h,001h,0f8h,010h,03eh,0c5h,0a9h,0feh,081h,051h
	defb 02fh,02dh,034h,042h,027h,053h,026h,026h,0e6h,019h,020h,00fh,01ch,0fbh
; 8FB2h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_8fb2:
	defb 002h,079h,0f8h,034h,0f8h,010h,051h,029h,054h,039h,027h,02fh,026h,0e5h,026h,035h
	defb 061h,03ah,002h,001h,0feh,001h,00dh,00dh,0f8h,003h,0f8h,02eh,03eh,03dh,043h,039h
	defb 026h,0f8h,060h,053h,026h,026h,0e6h,0fdh,0f8h,043h,0f8h,04eh,03ah,0f8h,034h,0f8h
	defb 010h,051h,086h,0d1h,082h,08bh,0d1h,082h,031h,04dh,038h,02bh,0feh,03ah,0f8h,043h
	defb 029h,052h,038h,0f8h,034h,029h,052h,03dh,02fh,05dh,02dh,083h,097h,0a8h,0afh,0feh
	defb 0ebh,051h,08bh,0d2h,082h,0a2h,082h,031h,04dh,0e6h,0fdh,038h,04ch,0f8h,049h,04eh
	defb 034h,0f8h,034h,03dh,084h,0adh,0bch,051h,0f8h,043h,029h,052h,043h,060h,0feh,03fh
	defb 02bh,0f8h,02eh,056h,04dh,02ah,04bh,05dh,0e6h,02fh,04bh,03ah,088h,091h,083h,086h
	defb 0feh,053h,027h,031h,02ch,039h,04dh,034h,046h,0e5h,025h,034h,043h,03dh,03eh,034h
	defb 04bh,0feh,02bh,053h,033h,03dh,0f8h,069h,0e5h,03ah,064h,04dh,0e6h,0fdh,05dh,02ah
	defb 04bh,0b4h,0d1h,0ebh,08ch,051h,03dh,044h,039h,053h,04bh,03dh,0c5h,0a9h,0feh,081h
	defb 03eh,086h,088h,0adh,05dh,0e6h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0feh,0fbh
; 9071h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9071:
	defb 002h,079h,0b8h,083h,086h,051h,03dh,045h,02eh,038h,03eh,025h,071h,037h,047h,0b6h
	defb 0cfh,08fh,0feh,081h,03ah,03eh,026h,037h,03eh,026h,02dh,039h,026h,0e6h,0fdh,0b4h
	defb 0a1h,0adh,048h,099h,03ah,036h,026h,034h,0b8h,083h,086h,060h,061h,03dh,092h,0feh
	defb 081h,0bch,03dh,09ah,0aah,082h,0bch,02ah,051h,0f8h,018h,03bh,02ah,04eh,04dh,030h
	defb 091h,0feh,082h,085h,030h,034h,0f8h,028h,0f8h,069h,047h,08ch,081h,092h,081h,02fh
	defb 04eh,04dh,0e6h,0fdh,05dh,02ah,04bh,0e5h,083h,086h,03dh,0c5h,0a6h,0cfh,093h,09bh
	defb 0cch,0ebh,0a0h,060h,0feh,091h,0bdh,051h,03eh,02ch,03dh,03eh,086h,088h,0adh,05dh
	defb 0e6h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 90EBh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_90eb:
	defb 002h,079h,048h,071h,037h,030h,043h,027h,052h,05dh,0e5h,060h,02bh,04dh,052h,05dh
	defb 038h,026h,0feh,027h,02ah,052h,059h,060h,085h,087h,08bh,0adh,051h,047h,071h,037h
	defb 0b4h,0cfh,089h,0feh,082h,031h,04dh,0e6h,0fdh,08dh,081h,089h,082h,030h,034h,0f8h
	defb 028h,03dh,081h,0a1h,0ebh,0b4h,051h,026h,05dh,02bh,0feh,0e5h,0f8h,069h,035h,053h
	defb 071h,037h,047h,011h,00bh,017h,00fh,000h,019h,020h,00fh,0feh,01ch,03ah,039h,071h
	defb 034h,0f8h,027h,0f8h,010h,051h,08eh,082h,0b7h,082h,030h,037h,03eh,0feh,026h,02dh
	defb 039h,026h,0e6h,0fdh,0f8h,027h,0f8h,010h,051h,03eh,056h,043h,030h,0e5h,080h,0adh
	defb 0b4h,051h,02ah,02dh,04dh,03dh,0feh,05dh,0e6h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; 916Ch. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_916c:
	defb 002h,079h,039h,053h,030h,034h,080h,08dh,03dh,0a7h,0d2h,082h,053h,039h,053h,031h
	defb 090h,03dh,0feh,0a7h,0d2h,082h,051h,031h,02ch,039h,02ch,030h,0e5h,039h,053h,030h
	defb 034h,039h,044h,0feh,05dh,03dh,0a7h,0d2h,082h,053h,011h,00bh,017h,00fh,000h,019h
	defb 020h,00fh,01ch,0feh,051h,031h,02ch,039h,02ch,031h,04dh,0e6h,0e4h,0e4h,019h,020h
	defb 00fh,01ch,0fbh
; 91AFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_91af:
	defb 002h,079h,021h,013h,01dh,0e4h,019h,012h,013h,019h,0e4h,0e4h,0e4h,0feh,012h,05dh
	defb 02dh,053h,0f8h,055h,0f8h,05dh,059h,02ah,0e1h,0feh,039h,04dh,042h,061h,0e0h,02eh
	defb 04eh,03eh,0e4h,0e4h,0e4h,0bbh,0b4h,08fh,0a8h,031h,0feh,027h,059h,05dh,04ah,0e6h
	defb 0fdh,01dh,018h,00bh,015h,00fh,0e6h,047h,027h,050h,02ah,071h,034h,03eh,05ah,05dh
	defb 0e6h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 91F9h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_91f9:
	defb 002h,079h,021h,013h,01dh,0e4h,019h,012h,013h,019h,0e4h,0e4h,0e4h,02fh,02ah,02fh
	defb 03ah,04ah,0feh,052h,060h,044h,04fh,0e6h,02eh,04eh,03eh,0a2h,0b4h,060h,03eh,039h
	defb 02ch,037h,08ch,0feh,082h,0b4h,05dh,0e6h,017h,00bh,01ch,020h,03dh,08bh,0d1h,082h
	defb 099h,08ch,082h,053h,0feh,050h,02ah,04dh,0e6h,0fdh,034h,05dh,030h,012h,053h,0f8h
	defb 055h,0f8h,05dh,059h,039h,03dh,051h,0f8h,047h,0f8h,002h,030h,04fh,04ah,0feh,0e6h
	defb 080h,0adh,0b2h,082h,060h,047h,039h,052h,060h,047h,039h,02ah,071h,034h,052h,0feh
	defb 05dh,0e6h,086h,09fh,03eh,02fh,02ah,02fh,03ah,044h,037h,026h,034h,05dh,02dh,039h
	defb 0feh,052h,05dh,04ah,0e6h,0fdh,001h,002h,005h,001h,0e4h,006h,002h,017h,0e4h,0e4h
	defb 0e4h,019h,020h,00fh,01ch,0fbh
; 927Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_927f:
	defb 002h,079h,08ch,097h,0ebh,087h,03ah,02eh,052h,039h,02eh,038h,051h,026h,027h,03dh
	defb 03eh,039h,0feh,052h,05dh,053h,09ch,0beh,03eh,0b6h,0cfh,089h,082h,03dh,08bh,0d2h
	defb 087h,0a7h,0d2h,0feh,082h,038h,039h,04dh,0e6h,0fdh,0bch,087h,09ch,0beh,039h,04bh
	defb 093h,082h,0bfh,051h,029h,038h,030h,037h,094h,081h,0feh,0b7h,082h,051h,03bh,02bh
	defb 0e5h,02ah,050h,051h,03eh,053h,030h,037h,02ah,04bh,048h,0feh,026h,037h,034h,065h
	defb 04dh,0e6h,0fdh,086h,08dh,081h,090h,0d1h,082h,053h,029h,029h,026h,03dh,060h,0f8h
	defb 038h,048h,02dh,0b4h,0feh,0d2h,082h,08fh,081h,060h,034h,065h,04dh,03dh,03eh,02fh
	defb 02dh,034h,0f8h,060h,053h,026h,0feh,026h,0e6h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; 9300h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9300:
	defb 002h,079h,09eh,0a1h,048h,02eh,02ch,047h,036h,039h,04bh,00dh,0a9h,0ebh,08bh,0d2h
	defb 0adh,03dh,0feh,0f8h,046h,03ah,025h,04dh,059h,072h,039h,026h,02ah,0e6h,0feh,00dh
	defb 0a9h,0ebh,08bh,0d2h,0adh,03dh,0f8h,046h,060h,047h,00ch,003h,0a4h,095h,0cfh,093h
	defb 0feh,03dh,0f8h,046h,0f8h,033h,03ah,0f8h,047h,0f8h,067h,030h,037h,044h,04fh,0e6h
	defb 0fdh,09eh,0a1h,038h,09fh,0ebh,093h,0c1h,0ebh,0a8h,03dh,093h,09eh,093h,095h,0e5h
	defb 09eh,0feh,0a1h,038h,09bh,0a6h,0adh,087h,09bh,0a8h,093h,03dh,093h,09eh,093h,095h
	defb 0e5h,0afh,0feh,0d1h,082h,095h,087h,038h,0c7h,092h,093h,095h,053h,0a1h,095h,0d1h
	defb 0ebh,03dh,0f8h,046h,0feh,03ah,025h,04dh,0e6h,0fdh,099h,093h,051h,04ah,063h,04ah
	defb 032h,04dh,03ah,03eh,0b4h,0d1h,082h,0bfh,0adh,05dh,0feh,0e6h,0e4h,0e4h,0e4h,019h
	defb 020h,00fh,01ch,0fbh
; 9394h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9394:
	defb 002h,079h,098h,082h,0a7h,0d1h,082h,08ah,0adh,03dh,08fh,081h,08bh,0d2h,0f8h,061h
	defb 0e1h,0e4h,0e4h,0feh,033h,027h,02fh,039h,085h,08dh,081h,08eh,0ebh,0b8h,051h,040h
	defb 02ch,045h,039h,03ah,0feh,02ah,053h,025h,04eh,062h,090h,0d1h,082h,0abh,060h,02bh
	defb 04dh,053h,0e4h,0e4h,0fdh,033h,027h,05dh,071h,0e0h,0e4h,0e4h,0e4h,090h,0d2h,089h
	defb 0a9h,0ebh,093h,051h,047h,0feh,071h,037h,04dh,02ah,0e1h,090h,0d2h,089h,0a9h,0ebh
	defb 093h,053h,025h,04eh,062h,039h,0feh,052h,038h,02ah,039h,04dh,0e6h,0fdh,0a7h,0d1h
	defb 082h,08ah,0adh,03eh,090h,0d2h,089h,0a9h,0ebh,093h,03dh,093h,082h,0a8h,0feh,081h
	defb 038h,0f8h,008h,0f8h,01bh,030h,037h,08fh,0adh,08eh,038h,0aeh,0a0h,0b4h,0d2h,082h
	defb 0f8h,05ch,0feh,03ah,039h,04dh,052h,05dh,0e6h,00dh,002h,003h,012h,003h,003h,019h
	defb 002h,002h,0e4h,0feh,0e4h,0e4h,095h,093h,082h,0a8h,081h,0e6h,0fdh,090h,0d2h,089h
	defb 0a9h,0ebh,093h,051h,02fh,053h,030h,037h,044h,04fh,0feh,0e4h,0e4h,0e4h,019h,020h
	defb 00fh,01ch,0fbh
; 9447h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9447:
	defb 002h,079h,033h,027h,05dh,0e0h,090h,0d2h,089h,0a9h,0ebh,093h,039h,04bh,00dh,0a9h
	defb 0ebh,08bh,0feh,0d2h,0adh,03dh,0f8h,046h,03ah,025h,04dh,059h,072h,039h,026h,02ah
	defb 0e1h,00dh,0a9h,0ebh,0feh,08bh,0d2h,0adh,03dh,0f8h,046h,060h,047h,00ch,002h,0a4h
	defb 095h,0cfh,093h,03ah,0f8h,047h,0f8h,067h,0feh,030h,037h,044h,04fh,0e6h,0fdh,090h
	defb 0d2h,089h,0a9h,0ebh,093h,053h,0f8h,049h,071h,037h,026h,04dh,0e6h,033h,04eh,060h
	defb 0feh,0a7h,0d1h,082h,08ah,0adh,051h,0f8h,008h,0f8h,01bh,060h,02bh,04dh,0e6h,0feh
	defb 0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 94AFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_94af:
	defb 002h,079h,090h,0ebh,0b5h,039h,04bh,0e4h,0e4h,0e4h,047h,027h,050h,02ah,071h,037h
	defb 026h,04dh,0feh,038h,029h,047h,027h,053h,0e5h,00dh,0a9h,0ebh,08bh,0d2h,0adh,03dh
	defb 00ch,004h,0a4h,0feh,095h,0cfh,093h,03dh,0f8h,046h,03ah,0f8h,049h,071h,037h,026h
	defb 04dh,0e6h,0fdh,097h,0b5h,09fh,061h,047h,051h,029h,063h,02bh,04ah,032h,04dh,03ah
	defb 03eh,047h,071h,0feh,037h,02eh,026h,059h,072h,039h,026h,02ah,0e6h,0fdh,085h,0adh
	defb 088h,081h,039h,026h,053h,090h,0ebh,0b5h,09dh,0adh,0bbh,0d1h,0ebh,03dh,0feh,029h
	defb 026h,030h,026h,09fh,08dh,051h,030h,071h,037h,04dh,052h,05dh,053h,0e4h,0e4h,0feh
	defb 0f8h,01ch,061h,0e5h,034h,065h,03ah,026h,02eh,027h,02ah,0e6h,0feh,0e4h,0e4h,0e4h
	defb 019h,020h,00fh,01ch,0fbh,002h,079h,08fh,0bdh,089h,060h,085h,0b3h,0a0h,086h,02bh
	defb 053h,050h,02ah,04dh,05ch,0e6h,0feh,027h,043h,02ch,036h,02ah,028h,0e4h,0e4h,0e4h
	defb 019h,020h,00fh,01ch,0fbh
; 9554h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9554:
	defb 002h,079h,087h,08bh,0d0h,09fh,051h,038h,046h,04dh,03ah,03eh,089h,0cfh,0c5h,026h
	defb 071h,067h,0feh,026h,03dh,0f8h,034h,051h,008h,085h,081h,03ah,0f8h,010h,02dh,037h
	defb 03dh,044h,0e5h,033h,03dh,0feh,057h,005h,0beh,0d1h,082h,085h,0adh,026h,02bh,051h
	defb 038h,046h,04dh,0e6h,0feh,0f8h,002h,0f8h,00dh,038h,02bh,02ch,05ch,0e6h,0fdh,033h
	defb 04eh,060h,047h,0b8h,0a1h,039h,04bh,085h,0b6h,055h,031h,04ch,051h,03dh,045h,0feh
	defb 052h,05dh,039h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 95AFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_95af:
	defb 002h,079h,01dh,018h,00bh,015h,00fh,0e5h,048h,036h,03eh,0a2h,0adh,08ch,08fh,0ebh
	defb 05dh,0e6h,0feh,08ch,0bbh,060h,03eh,02ah,035h,0f8h,067h,03eh,039h,026h,0e6h,025h
	defb 034h,043h,051h,036h,0feh,02ah,028h,0e0h,039h,03ah,02ah,0bfh,086h,03ah,039h,04dh
	defb 03dh,047h,053h,025h,04dh,0feh,03eh,05ah,05dh,0fbh
; 95E9h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_95e9:
	defb 002h,079h,0a6h,081h,08fh,0ebh,038h,08ch,0c5h,0a9h,0ebh,03dh,085h,0adh,053h,025h
	defb 04eh,062h,0feh,085h,083h,0adh,09dh,082h,08bh,0d0h,086h,03dh,02ah,050h,04ch,03ah
	defb 039h,04dh,05ch,0feh,0fbh
; 960Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_960e:
	defb 002h,079h,08dh,086h,0aeh,081h,08dh,0adh,08dh,0adh,08ah,0ebh,03eh,08fh,0bdh,089h
	defb 03dh,02dh,0feh,045h,04ch,060h,0f8h,018h,028h,04dh,04ah,027h,03ah,039h,04dh,0feh
	defb 0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 9636h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9636:
	defb 002h,077h,034h,034h,02ah,027h,065h,02bh,0f8h,028h,03eh,034h,034h,02ah,027h,0e6h
	defb 034h,029h,031h,0feh,065h,02bh,0f8h,028h,03eh,034h,029h,031h,0e6h,0f8h,03ah,0f8h
	defb 02fh,038h,08bh,0d1h,0ebh,092h,0c9h,0feh,0adh,0b0h,0b1h,0ebh,0a0h,03dh,0f8h,015h
	defb 0f8h,072h,05dh,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 9670h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9670:
	defb 002h,077h,095h,0adh,0a0h,03eh,08dh,0cfh,08bh,0d2h,087h,051h,02fh,02dh,04dh,02eh
	defb 038h,060h,0feh,092h,086h,051h,099h,081h,0b4h,0d2h,031h,04dh,02eh,038h,060h,03eh
	defb 039h,026h,0e6h,0feh,02eh,04eh,043h,060h,0f8h,018h,034h,080h,087h,08bh,0d2h,0adh
	defb 083h,081h,0aeh,03dh,02eh,0feh,038h,03eh,050h,031h,04eh,04fh,0e4h,0e4h,0e4h,019h
	defb 020h,00fh,01ch,0fbh
; 96B4h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_96b4:
	defb 002h,077h,08fh,0cfh,0c5h,0e4h,089h,0ebh,0bch,05dh,0e6h,0c0h,093h,094h,0a0h,03dh
	defb 099h,098h,0feh,081h,0e4h,09ah,0a8h,093h,0adh,0e8h,0f8h,062h,0c0h,093h,094h,0a0h
	defb 03dh,0f8h,02ch,0f8h,06eh,0f8h,02dh,0feh,0e9h,060h,04ah,02ch,036h,02ah,050h,04eh
	defb 034h,091h,082h,08bh,0adh,0f8h,061h,05dh,0fdh,047h,038h,047h,038h,090h,0d2h,082h
	defb 08dh,0adh,0f8h,03ah,08eh,082h,0f8h,046h,03ah,08bh,0a5h,0feh,082h,02fh,04eh,037h
	defb 026h,034h,047h,03dh,05dh,0e6h,093h,0a7h,08dh,091h,03ah,085h,0feh,081h,0bch,087h
	defb 0f8h,060h,0f8h,061h,053h,02ah,02ah,04eh,037h,026h,04dh,03eh,05ah,05dh,0e6h,0feh
	defb 0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 972Ch. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_972c:
	defb 002h,077h,092h,086h,03dh,0f8h,076h,0f8h,02fh,03ah,039h,071h,037h,02ah,052h,053h
	defb 028h,04fh,0e6h,081h,0feh,0cfh,092h,0adh,030h,037h,033h,03dh,090h,081h,086h,051h
	defb 08bh,0d1h,0beh,031h,04dh,0feh,092h,086h,03dh,0f8h,022h,0f8h,078h,085h,0adh,048h
	defb 0b1h,0ebh,0a0h,0bbh,0b3h,081h,094h,0ebh,0feh,03ah,039h,071h,034h,036h,047h,04ch
	defb 060h,02ah,052h,053h,028h,04fh,0e6h,0fdh,0f8h,018h,028h,039h,02ah,071h,034h,047h
	defb 03dh,053h,0f8h,018h,028h,037h,02ch,04dh,03eh,05ah,0feh,05dh,0e4h,0e4h,0e4h,019h
	defb 020h,00fh,01ch,0fbh
; 9790h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9790:
	defb 002h,077h,09dh,086h,0d1h,082h,053h,085h,0adh,0b6h,0adh,03ah,060h,02bh,039h,026h
	defb 038h,026h,0feh,027h,0b4h,0d2h,082h,086h,0d2h,082h,051h,08eh,082h,092h,081h,030h
	defb 037h,088h,081h,0feh,085h,087h,051h,034h,037h,04fh,0e4h,0e4h,0e4h,019h,020h,00fh
	defb 01ch,0fbh
; 97C2h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_97c2:
	defb 002h,077h,09dh,09bh,087h,0b6h,0adh,08bh,0adh,051h,0a4h,082h,089h,082h,03ah,036h
	defb 02ah,026h,0feh,0e5h,09bh,0cbh,0adh,08ch,03dh,02bh,04eh,0f8h,067h,02ah,04bh,0f8h
	defb 03bh,0f8h,049h,032h,04ah,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 97F0h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_97f0:
	defb 002h,077h,09dh,09bh,087h,060h,093h,0a6h,0cfh,087h,039h,061h,03dh,0f8h,007h,03ah
	defb 02ah,02ch,04eh,0feh,04dh,02eh,038h,047h,08fh,081h,08dh,091h,05dh,0e4h,0e4h,019h
	defb 020h,00fh,01ch,0fbh
; 9814h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9814:
	defb 002h,077h,0f8h,062h,045h,02bh,03dh,093h,0a6h,0cfh,087h,03ah,03eh,0f8h,049h,04dh
	defb 02eh,038h,053h,060h,0feh,02bh,04dh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh,002h
	defb 077h,08ah,0ebh,090h,0a6h,081h,093h,03eh,0f8h,057h,02bh,051h,04ah,044h,038h,04ch
	defb 0e5h,08fh,0feh,081h,09fh,0adh,0b0h,051h,03eh,02ah,071h,037h,0a2h,098h,085h,0b1h
	defb 02ah,04bh,0a2h,0feh,098h,085h,0b1h,041h,031h,062h,048h,02ch,081h,0bch,082h,030h
	defb 04fh,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 986Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_986e:
	defb 002h,077h,092h,086h,03ah,0f8h,056h,0f8h,018h,02fh,04eh,04dh,0f8h,02fh,0f8h,01bh
	defb 0e5h,033h,03dh,05dh,026h,026h,0feh,035h,03eh,0a2h,087h,08bh,03ah,04ah,04dh,047h
	defb 03dh,0e6h,05dh,026h,03ah,03eh,0f8h,006h,0feh,03ah,04ah,04dh,047h,03dh,05dh,0e6h
	defb 0fdh,0f8h,006h,03eh,0b4h,0d2h,082h,084h,0adh,03ah,029h,026h,037h,081h,090h,0beh
	defb 0d2h,082h,0feh,085h,0adh,03ah,029h,04ah,033h,004h,005h,001h,0a1h,0ebh,093h,0a8h
	defb 031h,031h,045h,0feh,0e6h,02ah,058h,045h,02bh,03fh,038h,036h,060h,093h,09dh,082h
	defb 047h,039h,026h,086h,0feh,0d2h,0a7h,043h,060h,038h,061h,026h,037h,030h,043h,027h
	defb 0e6h,0fdh,0f8h,006h,051h,034h,037h,05ah,03ah,089h,082h,0bch,082h,030h,04fh,0e6h
	defb 0f8h,006h,051h,034h,0feh,037h,034h,04bh,031h,055h,02fh,043h,084h,082h,08dh,0adh
	defb 03dh,02ah,043h,028h,03ah,0feh,03eh,026h,04eh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; 990Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_990f:
	defb 002h,077h,0f8h,041h,0f8h,006h,03dh,030h,033h,027h,039h,049h,02ah,0e5h,0b4h,0a1h
	defb 0adh,03ah,0feh,03eh,0f8h,013h,051h,036h,02dh,04fh,0e6h,026h,02ch,04bh,0f8h,006h
	defb 086h,0d1h,082h,08bh,0d1h,0feh,082h,0bfh,0ebh,091h,060h,047h,0f8h,041h,0f8h,006h
	defb 051h,085h,0adh,0b6h,0adh,03ah,02dh,031h,0feh,02eh,038h,03eh,060h,02bh,039h,026h
	defb 0e6h,0fdh,033h,027h,026h,027h,038h,02eh,04fh,060h,03eh,09dh,09bh,087h,0b6h,0adh
	defb 08bh,0adh,0feh,060h,031h,031h,046h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 996Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_996e:
	defb 002h,077h,0f8h,041h,0f8h,006h,051h,035h,026h,02fh,02ch,031h,04dh,03ah,03eh,085h
	defb 085h,093h,02ah,0feh,04bh,08dh,0cfh,090h,030h,0e5h,029h,048h,049h,063h,03dh,036h
	defb 02dh,03ch,03dh,038h,0feh,02eh,04fh,043h,060h,049h,071h,02ch,04ch,038h,0f8h,007h
	defb 04fh,030h,037h,049h,02ch,0fdh,02eh,03dh,0f8h,060h,0f8h,061h,060h,0f8h,041h,0f8h
	defb 006h,051h,02dh,031h,02eh,038h,053h,060h,02bh,04dh,0feh,052h,05dh,053h,0e4h,0e4h
	defb 0e4h,060h,02bh,052h,02ah,0e1h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 99CDh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_99cd:
	defb 002h,077h,08bh,0d2h,082h,0a1h,0adh,02ah,04bh,03dh,0f8h,03bh,0f8h,049h,03eh,09bh
	defb 085h,098h,082h,05dh,0feh,0e6h,091h,082h,09bh,082h,089h,082h,02ah,04bh,0f8h,03bh
	defb 0f8h,049h,032h,04ah,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 99FAh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_99fa:
	defb 002h,077h,09ch,0a7h,089h,0c5h,08fh,0ebh,03dh,0f8h,03ah,038h,027h,08eh,087h,0bch
	defb 03eh,05dh,026h,0feh,034h,026h,003h,006h,001h,086h,0aah,0e6h,0c5h,0aah,0c6h,0a6h
	defb 02bh,03dh,099h,0adh,0feh,0bfh,0adh,03dh,08ch,0c4h,0ebh,0bch,060h,08bh,085h,081h
	defb 03ah,038h,04bh,028h,04bh,0feh,04eh,037h,026h,04dh,0f8h,028h,0f8h,069h,053h,039h
	defb 053h,026h,0e6h,0fdh,09ch,0a7h,089h,0c5h,08fh,0ebh,03dh,0b4h,0d0h,087h,092h,0adh
	defb 03eh,08dh,0adh,085h,0feh,081h,0f8h,046h,05dh,0e6h,08fh,081h,08dh,081h,051h,038h
	defb 038h,03dh,028h,037h,0e5h,0f8h,025h,0feh,03dh,089h,082h,0b1h,086h,03ah,0f8h,049h
	defb 04dh,0f8h,03eh,03ah,029h,038h,032h,0e0h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; 9A7Bh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9a7b:
	defb 002h,077h,09ch,0a7h,03dh,081h,0adh,083h,081h,051h,0f8h,013h,03ah,031h,04dh,039h
	defb 0e6h,0a9h,0ebh,0feh,0b8h,0ebh,0f8h,02eh,03dh,0b4h,091h,0b7h,082h,051h,030h,052h
	defb 059h,04fh,0e6h,0feh,09ch,0a7h,03eh,02bh,044h,03dh,0b5h,0b4h,0d2h,082h,03ah,026h
	defb 04dh,052h,05dh,0e6h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 9AB8h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9ab8:
	defb 002h,077h,04ah,027h,0f8h,012h,048h,092h,086h,09ch,081h,086h,03ah,02ah,052h,031h
	defb 04dh,02eh,038h,0feh,03eh,0a5h,082h,09ch,081h,0f8h,02eh,053h,04ch,03dh,0b4h,0d2h
	defb 082h,09dh,082h,0a3h,0e5h,0feh,0b4h,0d2h,0ebh,0b4h,0e4h,088h,08ch,0a6h,0ebh,03ah
	defb 02bh,026h,037h,044h,04fh,0e6h,0feh,048h,036h,03dh,030h,04bh,039h,026h,02eh,038h
	defb 03eh,039h,026h,0e6h,0fdh,0f8h,003h,0f8h,03eh,0e5h,027h,035h,060h,0f8h,016h,0f8h
	defb 026h,089h,0a2h,0adh,038h,030h,037h,03eh,034h,0feh,04bh,026h,037h,026h,034h,02eh
	defb 038h,047h,025h,04dh,0e6h,0feh,08bh,0adh,0f8h,06fh,030h,037h,0f8h,044h,0b4h,0d2h
	defb 082h,0bfh,039h,0f8h,04fh,05dh,0e6h,0feh,08bh,0d1h,082h,099h,08ch,082h,03eh,002h
	defb 005h,001h,0e4h,00ah,004h,05dh,0e6h,0fdh,0b4h,0d2h,082h,09dh,082h,0a7h,0d2h,082h
	defb 03eh,02eh,071h,035h,047h,035h,05dh,053h,0feh,0e4h,0e4h,0e4h,087h,0b4h,0a6h,0a7h
	defb 0d2h,082h,0a7h,03dh,044h,032h,03dh,02eh,038h,0feh,039h,052h,02ah,02bh,02ch,039h
	defb 04ah,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 9B71h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9b71:
	defb 002h,077h,048h,044h,03dh,0f8h,046h,060h,03eh,08bh,0a7h,0d2h,087h,03dh,02eh,038h
	defb 03eh,050h,031h,0feh,04eh,04fh,0e6h,03eh,02ah,03dh,025h,04bh,049h,04dh,085h,0adh
	defb 085h,087h,051h,038h,0feh,054h,031h,043h,030h,092h,086h,03dh,08eh,0adh,0b3h,081h
	defb 051h,02ah,052h,059h,038h,0feh,04dh,052h,05dh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; 9BB2h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9bb2:
	defb 002h,077h,0bbh,0adh,093h,082h,03dh,08ch,081h,0cfh,090h,051h,02fh,053h,032h,0e6h
	defb 061h,02eh,0feh,02ah,03ah,025h,04dh,03eh,05ah,05dh,0e4h,0e4h,0e4h,019h,020h,00fh
	defb 01ch,0fbh
; 9BD4h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9bd4:
	defb 002h,077h,048h,036h,03dh,0f8h,041h,0f8h,006h,03ah,0f8h,047h,0f8h,002h,030h,04fh
	defb 0e6h,0f8h,041h,0f8h,006h,060h,0feh,048h,036h,03dh,081h,090h,051h,0a5h,08eh,082h
	defb 030h,04fh,0e6h,09ch,0a3h,047h,0a4h,0feh,085h,03dh,0b3h,081h,08bh,091h,047h,005h
	defb 08bh,0d1h,0a8h,081h,0e5h,0f8h,041h,0f8h,006h,047h,0feh,005h,08bh,0d1h,0a8h,081h
	defb 05dh,0e6h,0fdh,092h,086h,053h,099h,0cfh,0c7h,082h,030h,034h,04bh,09eh,0b5h,0a8h
	defb 0e4h,0bfh,0a6h,0feh,08ch,093h,051h,03ch,04bh,028h,0e6h,0bdh,0ebh,08ch,093h,03dh
	defb 02fh,02bh,03ah,048h,0feh,036h,053h,026h,04dh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; 9C45h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9c45:
	defb 002h,077h,021h,013h,01dh,0e5h,019h,012h,013h,019h,0e4h,0e4h,0e4h,021h,013h,01dh
	defb 03eh,082h,0feh,0c9h,08ch,089h,0adh,08bh,0adh,030h,073h,027h,03dh,08bh,0d2h,082h
	defb 0a7h,0d0h,087h,0feh,088h,081h,0e5h,019h,012h,013h,019h,03eh,084h,099h,081h,084h
	defb 030h,073h,027h,0e4h,0feh,0e4h,0e4h,0e1h,0fdh,061h,035h,04bh,047h,080h,0a1h,0a7h
	defb 085h,03dh,030h,073h,027h,046h,026h,05dh,0e6h,0feh,09eh,0a8h,09bh,03eh,080h,0a1h
	defb 0a7h,085h,03ah,03eh,026h,035h,061h,047h,026h,071h,0feh,034h,02eh,038h,053h,039h
	defb 026h,03eh,05ah,05dh,053h,0e1h,0fdh,09eh,08ch,08fh,0ebh,0e4h,09fh,0a6h,0ebh,039h
	defb 04bh,050h,02ah,04dh,02ah,047h,030h,0feh,04eh,052h,0e4h,0e4h,0e4h,019h,020h,00fh
	defb 01ch,0fbh
; 9CC7h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9cc7:
	defb 002h,077h,02eh,043h,071h,034h,02eh,038h,053h,025h,04eh,062h,09eh,087h,0bch,097h
	defb 0a8h,0e4h,0feh,09fh,0a6h,0ebh,03ah,0f8h,07bh,0f8h,071h,030h,037h,044h,04fh,0e6h
	defb 0feh,047h,038h,027h,035h,03dh,08ah,0bdh,081h,0bdh,0a8h,0e4h,09eh,08ch,08fh,0ebh
	defb 05dh,0feh,0e6h,059h,036h,03ah,048h,02ch,03ah,034h,036h,0f8h,04fh,05dh,0e6h,0fdh
	defb 080h,081h,0bbh,080h,09eh,0adh,060h,047h,025h,04dh,0e6h,02ah,04eh,03ah,033h,027h
	defb 0feh,05dh,052h,030h,037h,044h,04dh,038h,026h,026h,0e6h,039h,03ah,02ah,085h,081h
	defb 088h,0feh,091h,080h,0adh,051h,05dh,030h,037h,02ch,04eh,04dh,05dh,04fh,027h,0e6h
	defb 0fdh,08bh,0d1h,082h,099h,08ch,082h,03eh,002h,005h,001h,0e4h,004h,009h,05dh,0e6h
	defb 0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 9D50h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9d50:
	defb 002h,077h,029h,059h,035h,072h,052h,0e5h,08ch,097h,0ebh,087h,02fh,052h,0e1h,0e4h
	defb 0e4h,0feh,050h,034h,030h,0e5h,086h,0d0h,0a7h,0ebh,0e6h,0feh,0c3h,0c3h,03eh,036h
	defb 04ch,03ah,026h,071h,035h,072h,071h,034h,03dh,0e6h,0fdh,0f8h,044h,0b4h,0d2h,082h
	defb 0bfh,0e4h,0e4h,0e4h,0a0h,08dh,0adh,086h,0e5h,047h,071h,0feh,037h,026h,071h,034h
	defb 02ah,04bh,0e6h,0feh,08bh,0d1h,082h,099h,08ch,082h,03eh,002h,005h,001h,0e4h,00ah
	defb 00ah,0e4h,0e4h,0feh,02eh,052h,061h,025h,033h,063h,03ah,02bh,037h,03ch,0e6h,0bdh
	defb 0ebh,081h,0fbh
; 9DB3h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9db3:
	defb 002h,077h,01dh,018h,00bh,015h,00fh,0e0h,080h,081h,092h,0a0h,053h,047h,028h,037h
	defb 026h,0feh,04dh,0e0h,0e0h,031h,065h,037h,03dh,08eh,082h,0beh,09ah,0adh,0e5h,0bfh
	defb 086h,0feh,051h,031h,037h,04fh,0e0h,0f8h,028h,0f8h,069h,053h,039h,026h,05ch,0e6h
	defb 08ch,0c6h,0ebh,0feh,08ch,086h,0ebh,060h,031h,037h,04dh,052h,05dh,0e0h,0fbh
; 9DF2h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9df2:
	defb 002h,077h,01dh,018h,00bh,015h,00fh,0e0h,00ch,013h,011h,000h,00ch,019h,01dh,01dh
	defb 03eh,0feh,047h,03eh,048h,02bh,044h,03dh,0b4h,0d2h,082h,085h,0adh,060h,03eh,039h
	defb 026h,0feh,0e6h,0ebh,0f8h,052h,03dh,086h,0d2h,082h,0b4h,0adh,05dh,0e6h,050h,02ah
	defb 04dh,039h,0feh,0e1h,08bh,0b4h,0d2h,082h,03eh,03eh,02fh,045h,039h,0e6h,0fdh,0a9h
	defb 081h,08dh,081h,03ah,039h,04eh,0e6h,02eh,02eh,060h,02bh,044h,053h,043h,0feh,02dh
	defb 04dh,02eh,038h,03eh,060h,02bh,052h,03dh,05dh,0e0h,033h,030h,037h,050h,0feh,04eh
	defb 050h,04eh,053h,02bh,044h,03ah,030h,037h,048h,04eh,04dh,02eh,038h,047h,0feh,039h
	defb 026h,0e6h,0fdh,0f8h,03fh,0f8h,035h,0f8h,00ch,053h,02bh,044h,03ah,02ah,02ah,071h
	defb 037h,026h,04dh,052h,05dh,0feh,0e0h,02eh,027h,027h,052h,051h,026h,03dh,04dh,0feh
	defb 0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 9E8Ah. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9e8a:
	defb 002h,077h,09fh,098h,09bh,08ch,086h,0ebh,0a7h,0d1h,082h,08bh,03dh,098h,082h,0bch
	defb 053h,0feh,034h,02ah,026h,03dh,060h,0a9h,0ebh,0b8h,0ebh,053h,02bh,02ah,039h,026h
	defb 03eh,0feh,05ah,05dh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 9EB6h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9eb6:
	defb 002h,077h,0b4h,0a6h,081h,0b1h,0adh,03eh,0b4h,0a6h,081h,08fh,0adh,090h,086h,051h
	defb 036h,0feh,02ah,028h,062h,0a9h,0ebh,0b8h,0ebh,0f8h,02eh,03ah,038h,027h,028h,026h
	defb 02fh,04eh,0feh,04dh,052h,05dh,053h,0e6h,085h,081h,08bh,0d1h,082h,03eh,09dh,09bh
	defb 087h,060h,0feh,060h,02bh,04dh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; 9EF4h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9ef4:
	defb 002h,077h,029h,047h,026h,02bh,071h,037h,0e5h,095h,0a2h,091h,03ah,039h,071h,037h
	defb 044h,0feh,034h,04bh,061h,027h,05dh,0e1h,0feh,093h,087h,081h,03dh,0b8h,0adh,0c1h
	defb 0ebh,0a8h,060h,0e6h,0fdh,02eh,04eh,04ah,04ch,02fh,02bh,03eh,08bh,0d1h,082h,099h
	defb 08ch,082h,051h,09ch,0feh,0adh,089h,082h,031h,04dh,0e6h,0fdh,0f8h,025h,03dh,08bh
	defb 0d1h,082h,099h,08ch,082h,03eh,0c3h,0cfh,088h,0ebh,0b4h,03dh,0feh,082h,0a6h,03dh
	defb 08bh,0d0h,08bh,0adh,03ah,03dh,071h,037h,026h,04dh,0e6h,0feh,0e4h,0e4h,0e4h,019h
	defb 020h,00fh,01ch,0fbh
; 9F58h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9f58:
	defb 002h,077h,08bh,0d1h,082h,099h,08ch,082h,051h,09ch,0adh,089h,082h,031h,04dh,0e6h
	defb 0feh,08bh,0d1h,082h,099h,08ch,082h,03eh,08fh,0cfh,0c5h,089h,0ebh,0bch,060h,029h
	defb 0feh,02ch,04dh,0e6h,085h,081h,0bch,087h,030h,04fh,0e6h,0feh,0e4h,0e4h,0e4h,019h
	defb 020h,00fh,01ch,0fbh
; 9F8Ch. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9f8c:
	defb 002h,077h,094h,08fh,0ebh,08bh,0d0h,02ah,04bh,047h,04bh,071h,034h,0bfh,0aah,0ebh
	defb 090h,03eh,0feh,029h,033h,04bh,02ch,088h,081h,0b4h,0d2h,082h,086h,084h,087h,0b2h
	defb 082h,086h,0adh,0feh,05dh,0e6h,0feh,0bfh,0aah,0ebh,090h,03dh,084h,0adh,0bch,051h
	defb 02ah,028h,037h,044h,04fh,0e6h,0fbh
; 9FC3h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_9fc3:
	defb 002h,07ah,010h,019h,022h,000h,012h,019h,01fh,018h,00eh,060h,03eh,061h,027h,030h
	defb 037h,089h,0feh,0ebh,0bch,097h,0ebh,0a0h,03ah,0f8h,057h,0f8h,05ch,03dh,0f8h,066h
	defb 0f8h,03eh,051h,036h,02ah,027h,03dh,0feh,02ah,03ch,0e1h,0f8h,03ah,0f8h,02fh,03ah
	defb 0f8h,057h,0f8h,05ch,053h,03ah,025h,027h,038h,026h,027h,03dh,0feh,03eh,0f8h,052h
	defb 0f8h,069h,03dh,029h,047h,026h,0f8h,02eh,053h,04ch,05dh,0e6h,0fdh,0f8h,021h,03ah
	defb 03eh,0a7h,085h,081h,060h,02bh,052h,039h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; A024h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a024:
	defb 002h,07ah,033h,04eh,03eh,0bbh,0adh,08bh,0d2h,062h,038h,03ah,087h,0adh,0a9h,0adh
	defb 02fh,04eh,0feh,034h,0a2h,0a7h,0bdh,093h,05dh,0e6h,099h,093h,03eh,0f8h,03fh,0f8h
	defb 035h,0f8h,00ch,03ah,039h,052h,0feh,038h,003h,007h,001h,08bh,0d1h,047h,026h,04dh
	defb 0e6h,0fdh,0b6h,0adh,090h,0d2h,082h,03eh,0a3h,087h,005h,001h,08dh,0adh,090h,0e5h
	defb 0a5h,0ebh,0feh,0aah,0cfh,0c3h,02ah,04bh,0f8h,050h,080h,0b4h,080h,03ah,0bfh,0adh
	defb 0c5h,031h,04dh,0e6h,0feh,033h,03dh,099h,093h,03eh,029h,033h,04bh,02ch,09eh,0a8h
	defb 09bh,0f8h,054h,0f8h,023h,053h,0f8h,07bh,0feh,04eh,037h,02bh,034h,047h,03dh,05dh
	defb 04fh,027h,0e6h,0fdh,099h,093h,03eh,0f8h,05ch,0f8h,006h,03ah,0beh,0adh,085h,0adh
	defb 060h,08bh,0d2h,082h,08bh,0adh,0feh,0f8h,01ah,05dh,0e6h,035h,02ah,05fh,02ch,038h
	defb 088h,099h,081h,060h,038h,063h,0f8h,076h,071h,0feh,037h,030h,043h,027h,0e6h,033h
	defb 03dh,02ch,032h,0e5h,057h,027h,036h,02ch,062h,04ch,0feh,03dh,0f8h,044h,055h,04bh
	defb 026h,0e6h,0fdh,08bh,0d1h,08bh,0d2h,087h,03eh,02eh,02ch,047h,036h,0e4h,0e4h,0e4h
	defb 0feh,033h,027h,05dh,0e0h,09eh,0a1h,02ah,0c7h,092h,093h,053h,025h,04eh,062h,029h
	defb 063h,0feh,02bh,04ah,032h,04bh,04eh,04dh,05ch,0e6h,0fdh,050h,034h,030h,03eh,0f8h
	defb 01ch,0e5h,0c7h,092h,093h,03dh,016h,08ah,081h,0b5h,051h,034h,0feh,03dh,052h,05dh
	defb 038h,02eh,04fh,05dh,0e6h,0e4h,0e4h,0e4h,050h,04dh,026h,039h,0e6h,0feh,0f8h,03ah
	defb 0f8h,02fh,03ah,099h,0adh,0bdh,0ebh,0aeh,0ebh,048h,02fh,052h,03eh,039h,026h,050h
	defb 0feh,039h,0e1h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; A13Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a13f:
	defb 002h,07ah,02bh,044h,03dh,099h,094h,08bh,05dh,02dh,060h,03eh,039h,052h,03dh,08fh
	defb 09eh,0b2h,0feh,02ah,050h,02ah,04bh,052h,039h,0e6h,099h,090h,0d1h,082h,0a8h,081h
	defb 02ah,090h,0d2h,0feh,082h,0a8h,081h,03dh,08fh,09eh,0b2h,060h,025h,04dh,02eh,038h
	defb 03eh,034h,030h,02ah,0feh,05dh,053h,0e4h,0e4h,0e4h,0fdh,025h,071h,033h,027h,033h
	defb 027h,0e5h,029h,060h,052h,03dh,08fh,09eh,0b2h,03eh,086h,0feh,0a7h,087h,090h,03eh
	defb 030h,04fh,060h,039h,02dh,04eh,062h,026h,02dh,039h,026h,053h,0feh,025h,059h,03eh
	defb 030h,044h,037h,026h,039h,02dh,04eh,062h,039h,04bh,039h,026h,0e6h,0feh,0e4h,0e4h
	defb 0e4h,019h,020h,00fh,01ch,0fbh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh,0e4h,0e4h
	defb 0e4h,019h,020h,00fh,01ch,0fbh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; A1CDh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a1cd:
	defb 002h,07ah,033h,04eh,03eh,0b3h,0adh,0b4h,0bdh,0ebh,0e4h,0a2h,0a7h,09bh,087h,0aah
	defb 082h,05dh,0feh,04ah,0e6h,09bh,087h,0aah,082h,03eh,030h,071h,037h,03dh,038h,027h
	defb 04ch,0e5h,0a3h,0feh,089h,082h,08dh,081h,03dh,095h,087h,08bh,0d2h,087h,090h,0d2h
	defb 082h,060h,0f8h,03fh,0f8h,035h,0feh,0f8h,00ch,03ah,048h,02ch,002h,003h,001h,08bh
	defb 0d1h,026h,04dh,0e6h,0fdh,0b3h,0adh,0b4h,0bdh,0ebh,0a2h,0a7h,09bh,087h,0aah,082h
	defb 03eh,0b6h,0adh,090h,0d2h,0feh,082h,053h,003h,001h,08dh,0adh,090h,0e5h,0f8h,046h
	defb 0f8h,005h,080h,0b4h,080h,05dh,02dh,03ah,0feh,08dh,081h,08eh,087h,031h,04dh,0e6h
	defb 0fdh,08fh,09eh,0b2h,03eh,030h,04fh,0e5h,003h,02ah,04bh,008h,095h,090h,085h,0adh
	defb 085h,0feh,087h,060h,027h,044h,0e5h,09dh,082h,0a6h,0adh,03eh,0a1h,08ch,05dh,02dh
	defb 053h,029h,0feh,02eh,039h,027h,0e6h,081h,0bbh,0adh,08bh,085h,081h,0a7h,0d2h,082h
	defb 03ah,04ah,04ch,0feh,08ch,082h,0b4h,091h,085h,0adh,060h,08fh,09eh,0b2h,053h,02ah
	defb 028h,04dh,0e6h,0fdh,02eh,03dh,09bh,087h,0aah,082h,03eh,0a3h,089h,082h,08dh,081h
	defb 060h,030h,02ah,047h,0feh,08dh,081h,085h,087h,03ah,095h,090h,0c1h,091h,0b2h,0e5h
	defb 039h,02ch,02eh,038h,02ah,0feh,04bh,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,060h
	defb 03eh,0f8h,028h,0f8h,017h,053h,050h,04ch,0feh,03ah,030h,037h,026h,04dh,04bh,030h
	defb 026h,0e6h,0fdh,026h,035h,061h,0e5h,039h,03ah,02ah,03dh,0a7h,0a4h,082h,060h,039h
	defb 026h,034h,09bh,0feh,087h,0aah,082h,03dh,089h,083h,03ah,02ah,052h,035h,053h,026h
	defb 030h,037h,0f8h,06bh,051h,0feh,03fh,04dh,038h,043h,035h,053h,028h,034h,02eh,038h
	defb 053h,025h,04dh,02ch,04bh,026h,0feh,05dh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; A2FDh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a2fd:
	defb 002h,07ah,029h,033h,04bh,02ch,0c1h,080h,03dh,081h,0cfh,08bh,0d1h,05dh,04fh,027h
	defb 0e6h,0a3h,0feh,089h,082h,08dh,081h,060h,08dh,081h,08bh,091h,03eh,029h,038h,039h
	defb 030h,026h,0e6h,0feh,05dh,053h,09ch,0beh,03eh,029h,029h,055h,04bh,026h,05dh,02ah
	defb 04bh,039h,0e6h,039h,0feh,052h,060h,047h,034h,065h,04dh,05ch,0e6h,0fdh,038h,02ch
	defb 03ah,0a9h,0ebh,08bh,0d2h,0adh,039h,052h,02ah,03eh,089h,082h,0bfh,091h,0feh,05dh
	defb 04fh,027h,039h,0e6h,03eh,048h,02ch,031h,037h,034h,0f8h,060h,053h,026h,026h,0e6h
	defb 0feh,08ch,0c6h,0ebh,08ch,0e4h,086h,0ebh,060h,031h,037h,04dh,052h,05dh,0e6h,0fdh
	defb 09ch,0beh,053h,08fh,09eh,0b2h,03dh,085h,0a6h,03dh,038h,02eh,04fh,03ah,0f8h,070h
	defb 034h,0feh,0f8h,028h,03ah,031h,037h,04fh,0e6h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; A38Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a38e:
	defb 002h,07ah,033h,04eh,03eh,0e5h,0a2h,082h,0bch,087h,051h,047h,036h,038h,026h,050h
	defb 04eh,04dh,0feh,0b3h,0adh,0b4h,0bdh,0ebh,099h,0a0h,08ch,08fh,0ebh,059h,072h,039h
	defb 026h,02ah,039h,0feh,097h,0b5h,09fh,03eh,0f8h,03fh,0f8h,035h,0f8h,00ch,03ah,002h
	defb 002h,009h,004h,08bh,0d1h,0e6h,0fdh,033h,03dh,0f8h,046h,060h,099h,0a0h,08ch,08fh
	defb 0ebh,03eh,0b1h,0cfh,08bh,0a8h,081h,0e5h,0feh,097h,0b5h,09fh,085h,03ah,05ch,02ch
	defb 030h,0e5h,08fh,081h,090h,0d2h,082h,003h,006h,0feh,02ah,04bh,003h,009h,08dh,0adh
	defb 090h,0e5h,0f8h,036h,0a5h,0ebh,0aah,0cfh,0c3h,02ah,04bh,0feh,08bh,0c0h,0a7h,080h
	defb 0e5h,081h,0a6h,087h,03ah,031h,052h,060h,026h,04dh,0e6h,0fdh,033h,03dh,09ch,0adh
	defb 08bh,0d1h,03eh,099h,0a0h,08ch,08fh,0ebh,03dh,081h,083h,097h,0feh,0b5h,09fh,0f8h
	defb 008h,030h,034h,047h,03dh,05dh,04fh,027h,0e6h,081h,083h,097h,0b5h,09fh,0feh,03eh
	defb 088h,081h,085h,081h,0f8h,031h,053h,036h,04ah,02ch,0e5h,0f8h,052h,0f8h,03eh,060h
	defb 03eh,08ch,0feh,02ah,04bh,060h,04dh,02eh,038h,03eh,039h,026h,0e6h,0fdh,0e4h,0e4h
	defb 0e4h,08bh,0d1h,08bh,0d2h,087h,03eh,090h,0ebh,0b5h,0e6h,0feh,033h,027h,05dh,0e0h
	defb 0e1h,090h,0ebh,0b5h,05dh,0e6h,090h,0ebh,0b5h,053h,025h,04eh,0feh,062h,029h,063h
	defb 02bh,0f8h,030h,032h,04dh,05ch,0e0h,0e0h,0feh,090h,0ebh,0b5h,051h,047h,071h,038h
	defb 04bh,052h,02ah,0e1h,0e1h,0fdh,0b3h,0adh,097h,0adh,05dh,0e6h,050h,034h,030h,03eh
	defb 0f8h,01ch,0e5h,08fh,087h,099h,081h,0feh,0beh,0adh,03dh,0c4h,0b3h,051h,0f8h,047h
	defb 0f8h,05dh,030h,034h,038h,02eh,04fh,05dh,0e6h,0feh,031h,043h,052h,0e4h,0e4h,0e4h
	defb 019h,020h,00fh,01ch,0fbh
; A4B3h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a4b3:
	defb 002h,07dh,0a1h,095h,0d0h,0ebh,000h,0b3h,0beh,0ebh,093h,000h,09eh,0a8h,09bh,0e6h
	defb 0feh,08bh,0d1h,093h,0ebh,000h,094h,0a0h,000h,0b4h,0cbh,0a6h,0ebh,090h,0e1h,0a0h
	defb 0c9h,0feh,099h,090h,0ebh,0a0h,000h,09fh,0ebh,0a6h,0e6h,0fdh,0a0h,0c9h,000h,081h
	defb 08ch,0a6h,0a8h,095h,0d0h,0ebh,000h,083h,0a0h,0feh,08ch,0c1h,0c9h,000h,0bch,0a8h
	defb 093h,0e6h,094h,0b4h,0d2h,0ebh,000h,0feh,0a4h,0ebh,08ch,0c9h,0e5h,08bh,0d1h,093h
	defb 0ebh,000h,080h,0adh,0feh,081h,0a7h,0b4h,0d2h,0ebh,093h,0e6h,0fdh,0a2h,0c9h,000h
	defb 08fh,0c2h,0c8h,0ebh,0a7h,08bh,0c9h,0e4h,0e4h,0e4h,0fbh
; A51Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a51e:
	defb 002h,076h,0e4h,0e4h,0e4h,039h,052h,03dh,02eh,038h,05dh,0e1h,0e4h,0e4h,0e4h,0feh
	defb 02fh,071h,067h,04ch,050h,02ah,04bh,052h,0e6h,0c6h,093h,0aah,0c2h,0c9h,0cfh,090h
	defb 0feh,03ah,02bh,026h,037h,044h,04ah,027h,02ah,0fbh
; A548h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a548:
	defb 002h,07eh,029h,027h,0e5h,050h,02ah,071h,037h,02ch,04eh,034h,02ah,0e4h,0e4h,0e4h
	defb 0feh,08fh,0cfh,0c5h,0e4h,089h,0ebh,0bch,03dh,0f8h,002h,0f8h,063h,051h,0fbh
; A567h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a567:
	defb 003h,076h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,0e1h,0fbh
; A572h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a572:
	defb 002h,07eh,03fh,030h,064h,04ch,05dh,039h,0e5h,0feh,01dh,019h,016h,013h,00eh,000h
	defb 01dh,018h,00bh,015h,00fh,0e0h,0fbh
; A589h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a589:
	defb 002h,076h,0c6h,093h,0aah,0beh,0cfh,090h,0f8h,054h,0f8h,023h,0e1h,0feh,0e4h,0e4h
	defb 0e4h,061h,027h,030h,037h,0e0h,0fbh
; A5A0h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a5a0:
	defb 002h,07eh,09eh,0a8h,09bh,038h,050h,030h,03eh,0c5h,0a6h,099h,03dh,0f8h,00fh,0f8h
	defb 00bh,060h,04ah,02ch,0feh,0f8h,00bh,071h,037h,026h,034h,0e6h,02eh,038h,062h,02eh
	defb 033h,0f8h,07dh,059h,039h,026h,053h,0feh,026h,071h,030h,073h,03dh,0f8h,00fh,0f8h
	defb 01ah,039h,02ah,043h,059h,072h,071h,034h,0e6h,0fdh,050h,030h,047h,09eh,0a8h,09bh
	defb 038h,026h,071h,030h,074h,03ah,080h,0a1h,0a7h,085h,0feh,09dh,082h,0a2h,0adh,03dh
	defb 02fh,026h,0e5h,02eh,02eh,03dh,0f8h,07bh,0f8h,046h,03ah,036h,02ah,0feh,043h,071h
	defb 034h,03dh,059h,072h,0e6h,0fbh
; A606h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a606:
	defb 002h,076h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03eh,0e1h,0fbh
; A612h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a612:
	defb 002h,07eh,02ah,04eh,03eh,031h,027h,059h,036h,0f8h,03eh,0e5h,02eh,02eh,02ah,04bh
	defb 08fh,0abh,0ebh,0feh,0beh,0a8h,03ah,027h,036h,02fh,04eh,034h,0e6h,02eh,02eh,02ah
	defb 04bh,0f8h,062h,03ah,031h,0feh,027h,086h,0aah,03dh,038h,02eh,04fh,03ah,025h,04dh
	defb 034h,02ah,026h,0beh,0a8h,059h,0feh,072h,0fbh
; A64Bh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a64b:
	defb 002h,076h,02ch,033h,071h,0e5h,043h,034h,037h,029h,02ch,04eh,02ah,071h,0e0h,0feh
	defb 09eh,0a8h,09bh,03eh,08fh,0abh,0ebh,0beh,0a8h,0e4h,0e4h,0e4h,0fbh
; A668h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a668:
	defb 002h,07eh,01dh,018h,00bh,015h,00fh,0e5h,050h,030h,053h,026h,02ah,02fh,04eh,037h
	defb 026h,04dh,0feh,088h,0adh,093h,082h,053h,036h,02ch,02ah,0e1h,0fbh
; A685h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a685:
	defb 002h,076h,0e4h,0e4h,0e4h,025h,052h,034h,053h,09ah,091h,0a5h,082h,05dh,02ah,04bh
	defb 05dh,0e6h,0feh,0e4h,0e4h,0e4h,031h,04dh,038h,0e1h,0e1h,0fbh
; A6A1h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a6a1:
	defb 002h,07eh,033h,027h,0e4h,0e4h,0e4h,017h,00fh,01eh,00bh,016h,000h,011h,00fh,00bh
	defb 01ch,059h,0feh,072h,04ah,0e6h,01dh,018h,00bh,015h,00fh,0e6h,0feh,025h,04dh,03dh
	defb 059h,072h,0e5h,025h,04eh,053h,0e4h,0e4h,0e4h,02eh,02eh,03ah,0e6h,0feh,0fdh,025h
	defb 034h,04bh,030h,026h,017h,00fh,01eh,00bh,016h,000h,011h,00fh,00bh,01ch,03eh,0feh
	defb 031h,060h,03ah,085h,0adh,08dh,081h,030h,037h,029h,04dh,0e6h,004h,0f8h,053h,0f8h
	defb 03eh,0e5h,0feh,025h,052h,034h,053h,099h,085h,081h,030h,034h,03dh,03eh,034h,052h
	defb 039h,04dh,08bh,0feh,08ah,087h,09ah,0adh,0e4h,0e4h,0e4h,0fdh,0f8h,01ch,060h,03eh
	defb 0e5h,025h,03dh,08ch,082h,0bdh,081h,047h,03dh,0c3h,0abh,0ebh,051h,0feh,03fh,046h
	defb 034h,085h,081h,0a7h,0d2h,082h,08fh,081h,0c5h,053h,0f8h,01fh,04bh,04eh,0e5h,0feh
	defb 02fh,04bh,03ah,033h,03dh,088h,081h,0a7h,0d2h,082h,0f8h,008h,08fh,081h,0c5h,03dh
	defb 0a7h,0feh,0d2h,082h,08ah,0adh,047h,031h,031h,046h,04bh,04eh,037h,026h,04dh,0e6h
	defb 0fbh
; A752h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a752:
	defb 002h,076h,031h,04dh,038h,0e5h,025h,03dh,099h,081h,086h,0f8h,06fh,085h,087h,090h
	defb 0d2h,0b7h,082h,0feh,089h,08bh,0d1h,082h,0b1h,086h,03eh,017h,00fh,01eh,00bh,016h
	defb 000h,011h,00fh,00bh,0feh,01ch,053h,0e4h,0e4h,0e4h,0fbh
; A77Dh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a77d:
	defb 002h,07eh,033h,03dh,0f8h,07dh,04ch,0e6h,017h,00fh,01eh,00bh,016h,000h,011h,00fh
	defb 00bh,01ch,03eh,0feh,085h,087h,093h,082h,08ah,081h,09dh,089h,082h,08dh,0adh,08bh
	defb 0d0h,059h,072h,0e6h,0feh,02eh,026h,036h,03dh,0b4h,091h,0a7h,0d2h,087h,03eh,085h
	defb 087h,051h,093h,082h,08ah,0feh,081h,030h,037h,03eh,059h,046h,037h,099h,0cfh,086h
	defb 02fh,04eh,04dh,0e6h,0fdh,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,03eh,0f8h,035h
	defb 0f8h,00ch,060h,0a4h,081h,081h,091h,0feh,085h,087h,051h,092h,03ah,0f8h,049h,04eh
	defb 034h,0e6h,033h,03dh,0f8h,02eh,0e5h,0b8h,081h,08fh,0feh,081h,083h,097h,0a8h,0afh
	defb 0ebh,060h,025h,04dh,019h,013h,016h,013h,022h,051h,0feh,050h,053h,047h,03dh,03ah
	defb 030h,04ah,027h,038h,030h,037h,026h,04dh,0e6h,0fdh,01dh,018h,00bh,015h,00fh,0e4h
	defb 0e4h,0e4h,02eh,02eh,043h,060h,0f8h,019h,028h,062h,0e5h,0feh,02eh,026h,036h,04bh
	defb 03dh,087h,0aah,09eh,087h,053h,0f8h,018h,028h,037h,02bh,034h,059h,0feh,072h,04fh
	defb 027h,0e1h,0fbh
; A830h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a830:
	defb 003h,076h,00ch,013h,011h,0e4h,0e4h,0e4h,00ch,019h,01dh,01dh,0e1h,0e1h,0fbh
; A83Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a83f:
	defb 002h,07eh,048h,036h,059h,072h,0e0h,048h,036h,03eh,017h,00fh,01eh,00bh,016h,000h
	defb 011h,00fh,0feh,00bh,01ch,038h,019h,013h,016h,013h,022h,060h,0f8h,035h,0f8h,00ch
	defb 051h,03ah,054h,04fh,027h,0feh,038h,034h,02ch,04bh,052h,061h,04dh,0e6h,048h,036h
	defb 04bh,03ah,050h,034h,030h,037h,0feh,03eh,039h,04bh,052h,0e0h,019h,013h,016h,013h
	defb 022h,051h,0e6h,0fdh,085h,0aeh,087h,03eh,0f8h,052h,057h,04fh,030h,03dh,034h,046h
	defb 05dh,02dh,03ah,025h,04dh,0feh,03dh,060h,03eh,039h,026h,0e6h,09eh,0a8h,09bh,03eh
	defb 081h,08bh,03eh,036h,04ah,026h,0feh,053h,08bh,0adh,0b7h,082h,053h,04ah,050h,026h
	defb 0e6h,026h,033h,026h,060h,02ch,04eh,0feh,071h,0e0h,0fdh,048h,036h,04bh,03dh,0b2h
	defb 082h,0a2h,0adh,03ah,026h,036h,043h,060h,034h,028h,04bh,0feh,04eh,04dh,02ah,050h
	defb 02ah,04bh,052h,0fbh
; A8D3h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a8d3:
	defb 002h,076h,0a3h,087h,09ah,0adh,051h,036h,02ah,050h,04eh,04dh,038h,0a3h,0cfh,085h
	defb 081h,05dh,0feh,039h,0fbh
; A8E8h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a8e8:
	defb 002h,07eh,09eh,0a8h,09bh,03eh,050h,034h,030h,038h,0f8h,059h,059h,0e5h,089h,0aeh
	defb 08fh,0a0h,08dh,0feh,0adh,086h,051h,0f8h,043h,0f8h,04eh,03ah,047h,071h,037h,026h
	defb 04dh,03eh,05ah,05dh,0e6h,0f8h,059h,0feh,089h,082h,030h,037h,026h,034h,01dh,01eh
	defb 00ch,03dh,0f8h,051h,083h,0ebh,0b4h,0cbh,0adh,0feh,093h,053h,050h,034h,030h,037h
	defb 02ch,04eh,034h,047h,03dh,059h,072h,0e6h,0fdh,08bh,0d1h,082h,099h,08ch,082h,053h
	defb 050h,02ah,04eh,062h,09bh,091h,082h,03dh,0a0h,0feh,08dh,0adh,086h,060h,0f8h,07bh
	defb 0f8h,071h,060h,02bh,04dh,0fbh
; A94Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a94e:
	defb 002h,076h,0c6h,093h,0aah,0beh,0cfh,090h,0e5h,0feh,025h,052h,034h,03eh,061h,027h
	defb 031h,04dh,0e1h,0fbh
; A962h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a962:
	defb 002h,07eh,02bh,044h,038h,050h,030h,051h,041h,05dh,037h,04dh,085h,0c0h,03eh,090h
	defb 0d2h,0bdh,0feh,0a0h,0c5h,0a9h,0ebh,093h,059h,072h,0e6h,0bdh,087h,099h,03eh,09bh
	defb 085h,098h,082h,0feh,059h,072h,0e6h,050h,030h,03eh,042h,071h,038h,026h,037h,0e5h
	defb 09eh,0a8h,09bh,051h,0feh,034h,031h,02dh,037h,02ch,04eh,0e6h,01dh,018h,00bh,015h
	defb 00fh,0fbh
; A9A4h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a9a4:
	defb 002h,076h,050h,02ah,071h,034h,0e6h,025h,038h,060h,045h,02ah,028h,03ah,02ch,04dh
	defb 0fbh
; A9B5h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a9b5:
	defb 003h,07eh,01dh,018h,00bh,015h,00fh,0e1h,0fbh
; A9BEh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_a9be:
	defb 002h,07eh,045h,031h,046h,03dh,083h,0a9h,0adh,053h,02bh,044h,03dh,09bh,0c8h,0adh
	defb 060h,03ch,0feh,0e6h,039h,02ah,039h,02ah,088h,0cfh,089h,0adh,032h,052h,0e6h,02eh
	defb 043h,071h,034h,0feh,047h,052h,05dh,0e6h,0fdh,0e4h,0e4h,0e4h,033h,04eh,02ah,04bh
	defb 050h,030h,03dh,0a4h,082h,0b4h,0adh,060h,0a5h,0feh,0b6h,09bh,0e4h,098h,0a8h,0bbh
	defb 0adh,038h,026h,027h,0f8h,057h,0f8h,05ch,0f8h,00fh,0f8h,01ah,053h,02eh,0feh,03dh
	defb 0f8h,045h,0f8h,060h,03ah,031h,052h,060h,026h,04dh,03dh,059h,072h,0e6h,08bh,0d1h
	defb 082h,0feh,099h,08ch,082h,002h,005h,001h,0e4h,005h,001h,060h,03eh,039h,032h,04dh
	defb 0e6h,0fdh,0f8h,057h,0f8h,05ch,03ah,02ah,052h,031h,04dh,02eh,038h,039h,04bh,0f8h
	defb 074h,03ah,039h,071h,037h,0feh,02ch,04eh,04dh,059h,072h,04fh,027h,0e4h,0e4h,0e4h
	defb 0fbh
; AA4Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_aa4f:
	defb 002h,076h,0f8h,044h,0b4h,0d2h,082h,0bfh,05dh,0e6h,045h,031h,046h,03dh,088h,0cfh
	defb 089h,0adh,08bh,0feh,086h,03ah,03eh,0f8h,069h,03ah,0f8h,01bh,027h,04ah,027h,03ah
	defb 045h,02ah,028h,03ah,02ch,04dh,0feh,0fbh
; AA77h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_aa77:
	defb 003h,07eh,025h,04ch,053h,038h,027h,0e6h,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h
	defb 0fbh
; AA88h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_aa88:
	defb 002h,07eh,09eh,0a8h,09bh,03eh,090h,0cbh,089h,057h,038h,08ch,0aah,0bdh,086h,080h
	defb 057h,030h,0feh,02ah,03eh,039h,032h,052h,0e6h,033h,04eh,03ah,088h,081h,085h,081h
	defb 0f8h,031h,053h,036h,0feh,04ah,026h,08fh,081h,0c5h,0e5h,02eh,052h,039h,0b4h,0d2h
	defb 082h,086h,0d2h,082h,060h,0feh,03eh,039h,029h,02fh,04bh,059h,072h,0fbh
; AAC6h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_aac6:
	defb 002h,076h,025h,052h,034h,03eh,0e5h,0c6h,093h,0aah,0beh,0cfh,090h,0e1h,0fbh
; AAD5h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_aad5:
	defb 002h,07eh,050h,030h,03eh,0aah,08bh,080h,057h,038h,028h,026h,057h,030h,02ah,03eh
	defb 039h,032h,0feh,052h,0e4h,0e4h,0e4h,0feh,033h,027h,059h,072h,0e0h,0feh,094h,08fh
	defb 0ebh,08bh,0d0h,039h,04bh,03eh,039h,032h,04dh,0fbh
; AAFFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_aaff:
	defb 003h,076h,094h,08fh,0ebh,08bh,0d0h,0e1h,0feh,0e4h,0e4h,0e4h,025h,052h,034h,04bh
	defb 051h,0b2h,083h,081h,030h,037h,02bh,034h,01dh,0feh,01eh,00ch,03dh,0f8h,051h,02ah
	defb 0e1h,0fbh
; AB21h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ab21:
	defb 002h,07eh,085h,098h,0b4h,0d2h,039h,04bh,089h,093h,0bdh,047h,050h,02ah,04dh,030h
	defb 0e5h,09eh,0feh,0a8h,09bh,047h,0f8h,013h,051h,049h,04dh,030h,037h,026h,04dh,03eh
	defb 05ah,0fbh
; AB43h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ab43:
	defb 002h,076h,064h,059h,039h,03dh,02ah,0e1h,033h,03dh,0f8h,051h,0fbh
; AB50h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ab50:
	defb 002h,07eh,0f8h,044h,059h,074h,027h,064h,0e5h,094h,08fh,0ebh,08bh,0d0h,03eh,040h
	defb 036h,027h,03dh,0feh,0f8h,051h,060h,03eh,039h,026h,0e6h,0c5h,0aah,03dh,083h,0ebh
	defb 0b4h,0cbh,0adh,093h,059h,0feh,072h,0e6h,0fdh,050h,030h,04bh,053h,036h,02ah,043h
	defb 071h,034h,0f8h,028h,0e5h,02ah,03dh,059h,074h,05dh,0feh,02dh,03eh,039h,052h,038h
	defb 02ah,092h,086h,03dh,0a4h,095h,09bh,0cch,0ebh,0a0h,051h,0feh,03bh,031h,052h,060h
	defb 03ah,056h,04dh,02eh,038h,053h,060h,02bh,034h,052h,059h,072h,0feh,0e6h,0fdh,02bh
	defb 071h,038h,086h,085h,081h,051h,027h,02ah,053h,071h,037h,02eh,03dh,0b3h,0adh,0feh
	defb 0b4h,0bdh,0ebh,0a6h,0adh,0bch,03dh,061h,02eh,02ah,03ah,08dh,0adh,0c5h,087h,030h
	defb 0feh,037h,026h,04dh,03eh,05ah,059h,072h,0e6h,0fbh
; ABDAh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_abda:
	defb 002h,076h,085h,098h,0b4h,0d2h,047h,0a0h,08dh,0adh,086h,051h,0e1h,0fbh
; ABE8h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_abe8:
	defb 002h,07eh,026h,048h,0e5h,036h,02ah,043h,071h,034h,0f8h,028h,03ah,0f8h,032h,071h
	defb 02fh,02bh,03ah,027h,0feh,062h,050h,04eh,034h,0e4h,0e4h,0e4h,050h,02ah,04dh,03dh
	defb 03eh,02ah,03dh,059h,074h,0feh,047h,092h,086h,03dh,0a4h,095h,09dh,0ebh,0a0h,051h
	defb 02bh,037h,026h,04dh,02eh,038h,0feh,05dh,02dh,059h,072h,0fbh
; AC24h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ac24:
	defb 003h,076h,037h,053h,02ah,04ch,03eh,039h,030h,02ah,0e4h,0e4h,0e4h,0fbh
; AC32h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ac32:
	defb 003h,07eh,037h,053h,02ah,04ch,03eh,02ah,03dh,059h,074h,053h,0f8h,051h,038h,026h
	defb 027h,02eh,038h,0feh,059h,072h,0e6h,034h,038h,028h,092h,086h,03dh,085h,0cfh,089h
	defb 082h,051h,030h,037h,0feh,026h,04ah,027h,038h,047h,0e4h,0e4h,0e4h,02eh,03dh,0a5h
	defb 082h,08ah,081h,03ah,0f8h,051h,0feh,0f8h,012h,0f8h,023h,03eh,026h,039h,026h,02ah
	defb 04bh,03dh,0e6h,0fdh,033h,04eh,053h,037h,053h,02ah,04ch,059h,072h,0fbh
; AC80h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ac80:
	defb 002h,07eh,094h,08fh,0ebh,08bh,0d0h,03eh,0f8h,051h,059h,072h,0e6h,0f8h,051h,030h
	defb 02ah,026h,02dh,039h,0feh,026h,0f8h,02fh,0f8h,02dh,060h,043h,035h,064h,032h,037h
	defb 03eh,061h,027h,059h,072h,0e1h,0feh,034h,038h,028h,062h,0f8h,051h,0f8h,03dh,093h
	defb 081h,0a9h,038h,02ah,0e4h,0e4h,0e4h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
	defb 0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; ACC8h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_acc8:
	defb 002h,07eh,01dh,018h,00bh,015h,00fh,0e5h,09eh,0a8h,09bh,03eh,043h,05dh,044h,036h
	defb 02ah,04bh,0feh,052h,02ah,0e1h,0e4h,0e4h,0e4h,02bh,071h,038h,032h,046h,04bh,04eh
	defb 037h,026h,04dh,0feh,03ah,035h,053h,026h,039h,026h,0e6h,03eh,048h,02ch,034h,031h
	defb 02dh,037h,048h,071h,0feh,037h,02ch,04eh,0e6h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; AD09h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ad09:
	defb 002h,07bh,00ch,016h,00bh,00dh,015h,000h,00dh,019h,016h,019h,01ch,02ah,0e4h,0e4h
	defb 0feh,003h,0f8h,053h,055h,04eh,06fh,0f8h,03eh,02ah,04bh,02eh,03dh,0f8h,035h,0f8h
	defb 00ch,060h,0f8h,06dh,0f8h,066h,03ah,0feh,039h,071h,037h,02bh,034h,048h,036h,05dh
	defb 0e6h,0f8h,003h,0f8h,03eh,03dh,088h,081h,0a9h,086h,0feh,03eh,050h,02ah,04bh,03ch
	defb 06fh,0e6h,0fdh,018h,00bh,01dh,00bh,03dh,08fh,081h,090h,086h,0d1h,082h,0f8h,00dh
	defb 085h,0adh,086h,0feh,0d2h,082h,093h,087h,08bh,0d1h,0bfh,08fh,081h,0f8h,030h,0f8h
	defb 033h,03dh,099h,081h,092h,0feh,087h,095h,0adh,0b4h,0d0h,05dh,0e6h,0fdh,09bh,0a6h
	defb 081h,0adh,0b0h,0e4h,08ch,08fh,0ebh,038h,08ch,0c4h,0ebh,0bbh,0c9h,0ebh,0feh,039h
	defb 089h,082h,0b1h,086h,051h,0f8h,04dh,0f8h,002h,038h,030h,037h,026h,04dh,0fdh,026h
	defb 026h,039h,0e5h,048h,036h,03eh,084h,0a9h,034h,035h,044h,037h,06fh,039h,0feh,0c5h
	defb 0aah,03dh,0f8h,03ah,08eh,082h,048h,059h,072h,03ch,06fh,0e5h,083h,0a7h,0ebh,093h
	defb 0feh,03dh,027h,035h,073h,027h,048h,02fh,052h,05dh,0e6h,0fdh,05dh,02ah,04bh,02ah
	defb 028h,071h,037h,08bh,09eh,091h,053h,050h,04ch,026h,0e6h,0feh,0c5h,0aah,03dh,0f8h
	defb 057h,02bh,03eh,0a5h,08eh,087h,060h,02bh,04dh,053h,04ah,0e5h,080h,0feh,09eh,090h
	defb 0d1h,080h,03dh,0f8h,057h,02bh,03eh,033h,027h,03eh,026h,02ah,03ch,06fh,0fdh,01dh
	defb 018h,00bh,015h,00fh,0e5h,043h,05ah,03eh,025h,052h,034h,03dh,029h,037h,039h,0feh
	defb 044h,099h,081h,088h,0adh,038h,026h,02ch,02ah,0e4h,0e4h,0e4h,0fdh,086h,08fh,081h
	defb 030h,037h,04dh,05bh,0e5h,0feh,0aah,0ebh,0adh,0a9h,0adh,0b4h,0d0h,0ebh,0e4h,0e4h
	defb 0e4h,019h,020h,00fh,01ch,0fbh
; AE2Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ae2f:
	defb 002h,07bh,01ch,01fh,018h,018h,013h,018h,011h,000h,017h,00bh,018h,02ah,0e4h,0e4h
	defb 0feh,047h,038h,0bdh,0a8h,08dh,0aah,094h,0e4h,084h,0a7h,0adh,0c4h,0cfh,087h,03dh
	defb 08fh,0feh,0adh,086h,0d2h,0a7h,0a6h,0adh,094h,0ebh,05dh,0e6h,002h,001h,001h,0a1h
	defb 0ebh,093h,0feh,0a8h,051h,00ah,0e5h,007h,00ah,0beh,0d2h,082h,060h,03eh,030h,04dh
	defb 0e6h,0fdh,0bch,0ebh,0c4h,0adh,0b0h,060h,0a7h,087h,0b4h,0d2h,082h,086h,0d2h,082h
	defb 085h,081h,0feh,02ah,04bh,091h,081h,09dh,082h,02fh,04eh,0e5h,0a5h,0ebh,0aah,0cfh
	defb 0c3h,03dh,092h,0feh,0aah,0a7h,0b5h,0a0h,03ah,08ah,0adh,085h,030h,034h,0e6h,0fdh
	defb 038h,037h,047h,025h,052h,034h,03dh,0f8h,041h,060h,03eh,029h,026h,036h,02dh,03ch
	defb 0feh,06fh,05bh,0e6h,043h,02fh,03ah,090h,0ebh,08fh,038h,09ch,0beh,05dh,0e6h,02eh
	defb 026h,0feh,036h,051h,048h,04dh,03ah,03eh,093h,0a6h,0cfh,0c5h,051h,030h,02ah,02dh
	defb 037h,029h,0feh,026h,02eh,045h,030h,02ah,03ch,06fh,0e6h,0fdh,048h,036h,03dh,089h
	defb 0ebh,08ch,0f8h,02eh,03ah,030h,02ah,02dh,04eh,062h,0f8h,018h,02eh,044h,0feh,03eh
	defb 025h,04dh,0e6h,0fdh,0e4h,0e4h,0e4h,034h,05dh,030h,0e5h,0aeh,08ch,053h,043h,050h
	defb 04dh,0f8h,03eh,03ah,039h,0feh,0e6h,0f8h,044h,0f8h,026h,039h,03dh,03eh,04ah,0e5h
	defb 048h,036h,03dh,0f8h,041h,03dh,03eh,048h,0feh,02fh,051h,054h,072h,02ch,03ah,04ch
	defb 04ah,027h,031h,04dh,052h,05dh,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; AF2Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_af2e:
	defb 002h,07bh,012h,013h,018h,00eh,0e4h,00eh,02ah,0e4h,0e4h,0e4h,0feh,02eh,03dh,0f8h
	defb 066h,0f8h,03eh,051h
; AF42h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_af42:
	defb 02bh,026h,034h,05dh,02dh,060h,05dh,026h,03dh,0f8h,04fh,034h,0feh,035h,053h,086h
	defb 0a2h,051h,03fh,048h,031h,0e6h,0fdh,041h,041h,0e4h,0e4h,08dh,086h
; AF5Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_af5f:
	defb 08ah,081h,0b4h,0d1h,082h,0a7h,0d2h,082h,002h,09eh,0feh,0adh,003h,08dh,0adh,086h
	defb 0aah,0e5h,08ah,081h,089h,082h,0b4h,08eh,087h,003h,006h,0feh
; AF7Bh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_af7b:
	defb 001h,086h,0aah,0e5h,08ah,081h,089h,082h,089h,082h,0bch,005h,006h,001h,001h,0a1h
	defb 0feh,0ebh,093h,0a8h,0e6h,0fdh,09fh,08ah,081h,0a8h,0e5h,0bdh,0a8h,085h,0adh,09dh
	defb 082h,051h,033h,039h,028h,0e5h,0feh,090h,08fh,095h,082h,0a0h,08eh,082h,089h,082h
	defb 0bdh,0adh,060h,043h,047h,04bh,04eh,0feh,034h,0f8h,01eh,03dh,02ah,026h,0f8h,05ch
	defb 0e6h,0fdh,089h,082h,0bch,02ah,04bh,03dh,08bh,0d2h,082h,08bh,0d0h,051h,02fh,04eh
	defb 034h,04bh,0feh,03fh,038h,034h,043h,04ch,047h,03ch,06fh,0e6h,0fdh,0f8h,030h,0f8h
	defb 00bh,028h,062h,08ah,081h,0b2h,0e5h,02ah,035h,0f8h,067h,039h,052h,05ch,03ch,06fh
	defb 0feh,0e4h,0e4h,0e4h,038h,0f8h,019h,026h,037h,06fh,038h,02eh,04fh,05dh,053h,0e5h
	defb 08fh,081h,0feh,087h,082h,09fh,08ah,081h,0a8h,03dh,093h,082h,0b4h,0d2h,082h,060h
	defb 0b4h,0b4h,0d2h,0feh
; B00Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b00f:
	defb 082h,03eh,02ah,050h,071h,037h,02bh,034h,0e6h,0fdh,08fh,081h,087h,082h,09fh,08ah
	defb 081h,0a8h
; B021h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b021:
	defb 053h,025h,04eh,062h,0e5h,02eh,03dh,085h,0feh,081h,090h,0d2h,082h,051h,029h,038h
	defb 031h,02eh,038h,053h,060h,02bh,04dh,05bh,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch
	defb 0fbh
; B042h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b042:
	defb 002h,07bh,01ch,00fh,00eh,000h,00ch,016h,00bh,01dh,01eh,00fh
; B04Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b04e:
	defb 01ch,02ah,0e4h,0feh,025h,02ah,026h,0bdh,087h,099h,09eh,038h,030h,037h,030h,04bh
	defb 04eh,04dh,08eh,0feh,0beh,083h,093h,03dh,0a8h,0a0h,0adh,0bdh,0f8h,044h,0f8h,00fh
	defb 0f8h,030h,03dh,080h,0adh,08ah,0feh,091h,0f8h,03ch,0f8h,06ah,083h,0a7h,0ebh,093h
	defb 05dh,0e6h,0fdh,048h,036h,03dh,037h,03eh,0bfh,0ebh,0beh,0ebh,093h,0a6h,0cfh,0c5h
	defb 051h,03eh,0feh
; B091h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b091:
	defb 04ch,046h,055h,04bh,030h,0e5h,025h,026h,037h,03dh,025h,030h,061h,046h,051h,0feh
	defb 030h
; B0A2h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b0a2:
	defb 037h,029h,026h,037h,02ah,04bh,093h,087h,081h,03dh,0b0h,0a9h,097h,0ebh,0feh,0bch
	defb 0e4h,0a6h,0adh,090h,0d0h,0ebh,060h,038h,061h,046h,051h,02fh,031h,0e6h,0fdh,01dh
	defb 018h,00bh,015h,00fh,0e5h,0b0h,0a9h,097h,0ebh,0bch,03ah,03eh,0b0h,0a9h,0feh,097h
	defb 0ebh,0bch,060h,084h,082h,08fh,081h,030h,04fh,0e0h,048h,036h,047h,043h,0feh,034h
	defb 0e5h,039h,03ah,02ah,03dh,08bh,0d2h,082h,09ch,086h,03ah,0f8h,033h,051h,02ah,0feh
	defb 02ch,030h,037h,026h,04dh,03eh,05ah,0e6h,0fdh,0b0h,0a9h,097h,0ebh,0bch,039h,04bh
	defb 033h,052h,039h,0f8h,02dh,060h,047h,089h,082h,0feh,0b1h,086h,060h,02bh,04dh,05bh
	defb 0e6h,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; B11Bh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b11b:
	defb 002h,07bh,01fh,016h
; B11Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b11f:
	defb 01eh,01ch,00bh,00ch,019h,022h,02ah,0e4h,0e4h,0e4h,0feh,01dh,00bh,01dh,0e5h,011h
	defb 01dh,011h,00ah,0e5h,01fh,00eh,01eh,0f8h
; B137h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b137:
	defb 030h,0f8h,003h,0f8h,01ah,060h,0feh,089h,0adh,08dh,081h,02fh,04eh,034h,09fh,0cfh
	defb 08bh,091h,0f8h,03ch,0f8h,06ah,03dh,080h,0adh,0feh,08ah,091h,0bfh,08fh,081h,05dh
	defb 0e6h,0fdh,061h,026h,036h,047h,0f8h,03ah,08eh,082h,03dh,0c5h,0aah,05dh,0e6h,048h
	defb 036h,04bh,03eh,0feh,043h,062h,034h,02bh,03fh,038h,036h,032h,05ah,03ah,0f8h,052h
	defb 051h,02eh,04fh,031h,0e6h,0feh,0f8h,059h,0f8h,028h,03ah
; B182h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b182:
	defb 025h,026h,037h,03ah,030h,037h,03eh,040h,04ch,05dh,0e6h,0fdh,0ebh,0f8h,052h,05ah
	defb 036h,0e5h,02ah,034h,05ah,02dh,04dh,03dh,053h,0c0h,08ch
; B19Dh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b19d:
	defb 093h,05dh,0feh,05bh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; B1A9h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b1a9:
	defb 002h,07bh,01ah,01ch,00fh,00eh,00bh,01eh,019h,01ch,02ah,0e4h,0e4h,0e4h,0feh,047h
	defb 038h,0a9h,0cfh,087h,08ch,0e4h,089h,09eh,0adh,0bch,0f8h,030h,0f8h,033h,03dh,099h
	defb 0adh,0feh,08fh,0ebh,05dh,0e6h,0b4h,0d0h,0adh,0b0h,0a8h,060h,03dh,0b1h,0a7h,0a6h
	defb 0f8h,03ah,051h,0feh,047h,071h,038h,047h,0f8h,04dh,0f8h,002h,038h,030h,037h,026h
	defb 04dh,0e6h,0fdh,0b4h,0d0h,0adh,0b0h,0a8h,060h,03dh,048h,036h,03eh,0f8h,052h,0f8h
	defb 069h,062h,039h,04eh,030h,0feh,037h,026h,04dh,0e6h,0c0h,093h,094h,0a0h,03dh,0f8h
	defb 050h,081h,083h,0a1h,0adh,060h,03eh,0feh,034h,071h,034h,0ebh,0f8h,052h,060h,003h
	defb 089h,0f8h,046h,08fh,081h,051h,0b6h,0adh,0a1h,091h,0feh,02fh,032h,034h,038h,026h
	defb 050h,04eh,037h,04dh,0e6h,019h,020h,00fh,01ch,0fbh
; B233h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b233:
	defb 002h,07bh,018h,013h,011h,012h,01eh,000h,01dh,013h,011h,012h,01eh,0e1h,0feh,01dh
	defb 018h,00bh,015h,00fh,0e5h,0f8h,01ch,018h,013h,011h,012h,01eh,000h,01dh,013h,0feh
	defb 011h,012h,01eh,038h,026h,071h,034h,02ah,0e1h,0e0h,029h,033h,04fh,030h,026h,0feh
	defb 048h,036h,051h,092h,086h,03ah,043h,050h,030h,035h,043h,071h,034h,039h,0e6h,0fdh
	defb 018h,013h,011h,012h,01eh,000h,01dh,013h,011h,012h,01eh,03eh,0f8h,062h,0c0h,0feh
	defb 093h,094h,0a0h,060h,0b0h,0a7h,0ebh,0adh,0c0h,0a9h,0ebh,0f8h,003h,0f8h,02eh,03ah
	defb 0b4h,0d0h,0feh,0adh,0b0h,0a8h,0f8h,03ah,03ah,034h,02dh,034h,038h,026h,050h,04eh
	defb 04dh,0bbh,0adh,08dh,0feh,091h,03dh,0b1h,0a7h,0a6h,0bfh,08fh,081h,082h,0c9h,08ch
	defb 0c3h,0ebh,0b5h,0fdh,03dh,0f8h,038h,02bh,03dh,02eh,04ch,05dh,0e6h,08ah,081h,08bh
	defb 0adh,03dh,085h,0a2h,09bh,0feh,0a6h,0ebh,0b4h,0d1h,08ch,0ebh,091h,051h,043h,038h
	defb 026h,0e5h,08ch,092h,0a8h,08ch,0feh,0e6h,048h,036h,03dh,031h,053h,034h,051h,0f8h
	defb 067h,03ah,030h,034h,03dh,03eh,03fh,038h,0feh,03ah,054h,04ch,030h,02ah,026h,03ch
	defb 06fh,0e6h,0fdh,02eh,03dh,084h,0a9h,060h,02fh,028h,044h,034h,02eh,038h,053h,03ch
	defb 06fh,052h,05dh,0feh,0e0h,02eh,04eh,053h,031h,053h,034h,039h,02bh,080h,0adh,08ah
	defb 091h,0f8h,01ah,038h,026h,0feh,050h,04eh,04dh,049h,028h,052h,05dh,0e6h,0fdh,01dh
	defb 018h,00bh,015h,00fh,0e5h,025h,052h,034h,03dh,089h,082h,082h,0adh,047h,02eh,0feh
	defb 03dh,025h,034h,04ch,060h,029h,050h,04ch,02ah,039h,0feh,0e4h,0e4h,0e4h,019h,020h
	defb 00fh,01ch,0fbh
; B346h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b346:
	defb 002h,07bh,011h,01ch,00fh,023h,000h,010h,019h,022h,0e4h,0e4h,0e4h,0feh,0f8h,072h
	defb 0f8h,066h,0e5h,09bh,0a6h,0adh,087h,0e4h,081h,0cbh,0ebh,0aeh,0ebh,0e6h,047h,038h
	defb 0feh,010h,019h,022h,000h,012h,019h,01fh,018h,00eh,0f8h,030h,0f8h,033h,0e6h,0fdh
	defb 00ch,013h,011h,000h,00ch,019h,01dh,01dh,0f8h,028h,05dh,026h,03dh,010h,019h,022h
	defb 03dh,0feh,08bh,0d2h,082h,0b2h,082h,051h,047h,036h,02fh,026h,057h,03dh,0f8h,04fh
	defb 0e6h,0feh,087h,0adh,08bh,0d2h,082h,006h,085h,081h,0e4h,0e4h,0e4h,0fbh
; B3A4h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b3a4:
	defb 002h,076h,050h,02ah,071h,037h,026h,04dh,0e4h,0e4h,0e4h,048h,036h,03dh,0a4h,082h
	defb 08bh,0d1h,0feh,082h,02fh,03eh,0e6h,048h,036h,03dh,02eh,038h,03eh,089h,082h,099h
	defb 081h,060h,025h,0feh,04dh,084h,0a9h,053h,026h,035h,062h,052h,04ah,02ch,030h,071h
	defb 037h,026h,04dh,0fdh,0f8h,040h,071h,034h,047h,03dh,03eh,02ah,039h,04bh,05ah,03dh
	defb 053h,02fh,039h,026h,0a9h,0feh,081h,08dh,081h,090h,0adh,090h,0d0h,087h,039h,099h
	defb 0adh,08fh,0ebh,05dh,0e6h,08fh,0feh,081h,081h,0adh,034h,035h,03dh,05dh,04eh,047h
	defb 053h,033h,052h,02dh,026h,030h,0e5h,0feh,030h,034h,071h,037h,026h,034h,0e4h,0e4h
	defb 0e4h,0fbh
; B416h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b416:
	defb 002h,07bh,033h,027h,05dh,071h,034h,039h,0e6h,01dh,018h,00bh,015h,00fh,0e4h,0e4h
	defb 0e4h,059h,0feh,072h,0e5h,048h,036h,03dh,085h,089h,03eh,061h,027h,05dh,0e1h,039h
	defb 03ah,02ah,03dh,0feh,034h,030h,03ah,03eh,039h,04dh,05dh,04fh,027h,037h,0e4h,0e4h
	defb 0e4h,0fdh,002h,001h,0f8h,053h,0f8h,03eh,0e5h,048h,036h,03eh,02eh,03dh,0f8h,035h
	defb 0f8h,00ch,060h,099h,0adh,0feh,08fh,0ebh,038h,04ah,062h,04eh,037h,026h,034h,0e6h
	defb 081h,0cbh,0ebh,0aeh,0ebh,0feh,03eh,0bch,081h,091h,057h,060h,099h,0adh,08fh,0ebh
	defb 038h,026h,027h,0f8h,002h,0f8h,063h,04bh,0feh,030h,026h,0e6h,0fdh,033h,03dh,02eh
	defb 04fh,0e5h,048h,036h,03eh,0f8h,04ah,053h,050h,03dh,0f8h,051h,038h,085h,0adh,0feh
	defb 088h,081h,053h,025h,071h,034h,0e6h,0fdh,048h,036h,03eh,0f8h,051h,03dh,0f8h,036h
	defb 053h,050h,041h,0c1h,082h,0a1h,081h,0e5h,084h,0ebh,0feh,0bdh,0ebh,0e4h,0b3h,0e4h
	defb 09bh,0cbh,0adh,08ch,051h,02eh,02eh,04fh,044h,034h,053h,0feh,02dh,071h,02bh,074h
	defb 02ch,08bh,0cfh,0c3h,081h,03ah,029h,050h,071h,034h,0e6h,0fdh,0f8h,036h,053h,050h
	defb 03eh,0f8h,051h,03ah,086h,0d2h,082h,09fh,051h,030h,046h,02fh,039h,02ah,0feh,071h
	defb 034h,04bh,030h,026h,0e6h,048h,036h,03eh,033h,03dh,02eh,038h,060h,0f8h,036h,053h
	defb 0feh,050h,03dh,0f8h,02eh,033h,027h,0f8h,05bh,0f8h,07bh,0f8h,046h,051h,027h,04bh
	defb 052h,060h,026h,034h,04bh,0feh,030h,026h,0fbh
; B50Fh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b50f:
	defb 002h,076h,033h,03dh,0f8h,051h,03dh,0f8h,066h,03eh,0e1h,0e0h,0fbh
; B51Ch. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b51c:
	defb 002h,07bh,084h,0a7h,0adh,0c4h,0cfh,087h,03dh,08ch,088h,0ebh,093h,08dh,0adh,08bh
	defb 0d1h,05dh,0feh,071h,034h,0e6h,094h,08fh,0ebh,08bh,0d0h,0e4h,09eh,0a8h,089h,0c2h
	defb 0c8h,038h,026h,0feh,027h,0e4h,0e4h,0e4h,05ch,02ch,071h,038h,031h,04dh,02ch,04bh
	defb 026h,0e5h,026h,026h,0feh,0f8h,051h,05dh,071h,034h,05bh,0fbh
; B558h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b558:
	defb 002h,076h,094h,0e5h,094h,08fh,0ebh,08bh,0d0h,0feh,0e4h,0e4h,0e4h,09eh,0a8h,089h
	defb 0e4h,0c2h,0c8h,0e0h,0fbh
; B56Dh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b56d:
	defb 002h,07bh,01dh,018h,00bh,015h,00fh,0e0h,047h,030h,0e5h,029h,043h,028h,053h,02eh
	defb 03dh,010h,0feh,019h,022h,03ah,02ah,037h,034h,04bh,0e4h,0e4h,084h,0a9h,03eh,01dh
	defb 019h,016h,013h,0feh,00eh,000h,01dh,018h,00bh,015h,00fh,051h,0f8h,035h,0f8h,00ch
	defb 0ebh,03dh,0a5h,082h,09ch,081h,0feh,05dh,038h,08dh,0adh,0bbh,0adh,030h,037h,048h
	defb 04fh,027h,0e0h,0fdh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; B5B9h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b5b9:
	defb 002h,07bh,00ch,013h,011h,000h,00ch,019h,01dh,01dh,0e4h,0e4h,0e4h,0fdh,082h,081h
	defb 0a7h,080h,0a0h,0e4h,0a2h,0ebh,0aeh,0adh,038h,039h,04bh,064h,0bbh,0adh,0feh,08dh
	defb 091h,0f8h,048h,0f8h,016h,0f8h,052h,0e6h,02ah,04eh,03dh,08eh,0adh,0b3h,081h,03eh
	defb 0a5h,082h,0feh,0f8h,012h,034h,035h,03dh,0f8h,069h,060h,08bh,0adh,0abh,038h,0f8h
	defb 008h,030h,037h,026h,04dh,0fbh
; B5FFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b5ff:
	defb 002h,076h,033h,052h,039h,02eh,038h,03eh,026h,026h,0e0h,048h,036h,03dh,08ah,081h
	defb 08bh,0adh,0feh,03dh,0b4h,0d2h,082h,09dh,082h,053h,030h,04ch,034h,026h,0fbh
; B61Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b61e:
	defb 002h,07bh,050h,02ah,071h,034h,0e4h,0e4h,05dh,053h,02eh,04eh,03eh,034h,052h,039h
	defb 04dh,027h,0feh,050h,02fh,05dh,05bh,0e5h,026h,026h,02ah,0e6h,004h,0f8h,053h,0f8h
	defb 03eh,03dh,019h,01fh,01eh,0feh,00fh,01ch,000h,012h,00fh,00bh,020h,00fh,018h,085h
	defb 0adh,0a6h,087h,060h,02ah,04eh,0feh,03eh,09ah,0adh,0f8h,024h,03dh,0b4h,0d1h,082h
	defb 08bh,0d2h,082h,051h,029h,071h,034h,0fdh,0a7h,0d2h,082h,092h,0e5h,0a7h,0d2h,082h
	defb 080h,08bh,0e5h,0f8h,004h,0f8h,067h,0e5h,0f8h,004h,044h,0feh,044h,051h,027h,030h
	defb 039h,026h,039h,053h,04bh,047h,0e5h,048h,036h,03eh,02ah,04fh,0feh,027h,059h,037h
	defb 0e4h,0e4h,0e4h,0f8h,038h,02bh,037h,026h,034h,0e6h,0fdh,033h,052h,039h,029h,04ch
	defb 0e5h,0f8h,04ah,053h,050h,03dh,0c1h,082h,087h,0adh,053h,0f8h,05ch,0feh,0f8h,043h
	defb 038h,0f8h,008h,030h,034h,0a3h,091h,03ah,0f8h,067h,051h,036h,02dh,034h,0e6h,048h
	defb 036h,0feh,03dh,0f8h,016h,0f8h,052h,038h,030h,037h,03dh,08ah,081h,098h,082h,053h
	defb 09fh,0a7h,0d2h,087h,0feh,05dh,071h,034h,03dh,05dh,04fh,027h,04ah,0e6h,0fdh,048h
	defb 036h,04bh,03eh,0c6h,093h,0aah,0beh,0cfh,090h,0e4h,09eh,0cfh,0bch,094h,0ebh,0feh
	defb 03dh,01dh,018h,00bh,01eh,00dh,012h,00fh,01ch,088h,081h,085h,087h,051h,0feh,026h
	defb 033h,053h,032h,0e5h,02ah,04eh,051h,033h,03dh,0b4h,0cfh,088h,0adh,0bdh,081h,0feh
	defb 08fh,081h,038h,030h,037h,028h,04bh,052h,05dh,0e6h,0fdh,08ah,081h,0bdh,097h,092h
	defb 0c9h,0cfh,087h,08ch,0e4h,084h,0ebh,0aeh,0b5h,0a0h,038h,0feh,02ah,026h,027h,0b4h
	defb 0cfh,088h,0adh,04bh,030h,026h,0e6h,036h,043h,04ch,02ah,04eh,0feh,03eh,0f8h,052h
	defb 060h,025h,071h,037h,0f8h,052h,060h,039h,026h,0e6h,030h,052h,059h,04bh,04eh,0feh
	defb 03ch,06fh,053h,039h,0e4h,0e4h,0fdh,02eh,04eh,053h,0f8h,072h,0f8h,075h,05dh,038h
	defb 031h,04ch,072h,0e5h,01dh,018h,00bh,015h,00fh,0feh,0e5h,029h,043h,028h,03ah,02ah
	defb 035h,0f8h,067h,03eh,03ch,028h,05ch,0e0h,048h,036h,03ah,0feh,03eh,061h,052h,039h
	defb 093h,087h,08bh,0d1h,0afh,0b4h,0d1h,091h,047h,0f8h,07dh,0f8h,06fh,030h,0feh,03ch
	defb 028h,0e6h,0fdh,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h,025h,02bh,04bh,046h,04fh
	defb 0e4h,0e4h,0e4h,0feh,02ah,037h,03ch,06fh,05bh,0e5h,048h,036h,03ah,03eh,0e6h,0feh
	defb 0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; B7B6h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b7b6:
	defb 002h,07ch,0a1h,095h,0d0h,0ebh,000h,0b3h,0c2h,0ebh,093h,000h,094h,08fh,0ebh,08bh
	defb 0d0h,0fbh
; B7C8h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b7c8:
	defb 002h,07dh,0a1h,095h,0d0h,0ebh,000h,0b3h,0c2h,0c9h,0ebh,093h,000h,09eh,0a8h,09bh
	defb 0fbh
; B7D9h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b7d9:
	defb 002h,07ch,09eh,0a8h,09bh,0e0h,085h,087h,000h,0c2h,0c9h,000h,08dh,0b4h,0d0h,0ebh
	defb 0feh,08bh,0d1h,0ebh,09bh,08ch,093h,000h,0c2h,0cbh,090h,0cbh,0e1h,0fbh
; B7F7h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b7f7:
	defb 002h,07dh,08ch,0c3h,08bh,0ebh,0bdh,0e5h,099h,0a6h,08bh,0d2h,082h,000h,0a2h,081h
	defb 000h,0feh,08fh,0bdh,0ebh,0a7h,08bh,0c9h,0e5h,094h,08fh,0ebh,08bh,0d0h,000h,080h
	defb 094h,000h,0feh,08dh,0b2h,0bch,095h,0d0h,000h,080h,08eh,0c0h,0adh,094h,0feh,087h
	defb 0a6h,08bh,0ebh,0c2h,0c8h,0e1h,0fbh
; B82Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b82e:
	defb 002h,07ch,08ch,085h,0b4h,0c9h,0ebh,090h,0cbh,0e5h,0c3h,0b4h,0d0h,0a8h,081h,08ch
	defb 08fh,0e5h,0feh,09eh,0a8h,09bh,0e1h,0fbh
; B846h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b846:
	defb 002h,07dh,08fh,0abh,0ebh,0c2h,0c9h,0a8h,0e5h,087h,0a9h,0bfh,08ch,086h,0d1h,0ebh
	defb 0a8h,0feh,0a0h,089h,0c2h,0c8h,000h,08bh,0d1h,08bh,0d1h,098h,0abh,000h,0feh,08bh
	defb 0a7h,0bdh,08bh,0d1h,000h,081h,088h,08fh,095h,0fbh
; B870h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b870:
	defb 002h,07ch,0a0h,083h,0cbh,000h,094h,0ebh,0b8h,0feh,094h,0b8h,0b5h,08bh,000h,081h
	defb 080h,090h,0fbh
; B883h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b883:
	defb 002h,07dh,0a3h,000h,083h,0a0h,000h,084h,0b8h,0aeh,0b8h,0ebh,0a9h,0adh,0feh,08bh
	defb 080h,08bh,080h,0ebh,0b8h,0fbh
; B899h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b899:
	defb 002h,0deh,01dh,018h,00bh,015h,00fh,0e0h,033h,02eh,03eh,0f8h,011h,039h,026h,05ch
	defb 0e0h,0feh,0b4h,0a6h,081h,0b1h,0adh,05dh,0fbh
; B8B2h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b8b2:
	defb 003h,076h,025h,052h,034h,03eh,0e1h,0fbh
; B8BAh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b8ba:
	defb 0deh,09bh,0c8h,0adh,03dh,0ebh,0f8h,052h,02fh,0e6h,0feh,0e4h,0e4h,0e4h,027h,043h
	defb 02ch,048h,04eh,04ah,0fbh
; B8CFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b8cf:
	defb 0deh,085h,0ebh,0bch,00ah,03eh,0c5h,0a9h,0bbh,08fh,0ebh,053h,047h,071h,037h,026h
	defb 0feh,034h,03eh,05ah,05dh,0e0h,0fbh
; B8E6h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b8e6:
	defb 002h,076h,085h,0ebh,0bch,009h,059h,072h,039h,026h,03dh,02ah,0e1h,0a3h,091h,03eh
	defb 085h,0feh,0ebh,0bch,009h,051h,047h,071h,037h,026h,034h,05ch,0e6h,0fbh
; B904h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b904:
	defb 0deh,026h,048h,0e5h,085h,0ebh,0bch,009h,038h,00ah,03dh,0a7h,0d2h,082h,09dh,082h
	defb 0feh,051h,085h,0adh,0a7h,030h,037h,026h,034h,03eh,05ah,05dh,0e6h,0fdh,029h,033h
	defb 04bh,02ch,029h,038h,030h,034h,03ah,035h,053h,026h,039h,026h,0e6h,0feh,0a3h,091h
	defb 03dh,026h,034h,083h,0a7h,080h,051h,02fh,053h,030h,037h,044h,04fh,0feh,0e0h,0f8h
	defb 018h,036h,02ah,04dh,03eh,05ah,05dh,0e6h,0feh,0e4h,0e4h,0e4h,027h,043h,02ch,048h
	defb 04eh,04ah,0fbh
; B957h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b957:
	defb 0deh,084h,0a9h,05dh,0e4h,0e4h,0e4h,09bh,0c8h,0adh,03dh,0ebh,0f8h,052h,05dh,0e6h
	defb 0feh,01dh,018h,00bh,015h,00fh,0e5h,0f8h,013h,051h,036h,02dh,04fh,0e6h,0fdh,033h
	defb 03dh,09ch,0a3h,03ah,025h,03dh,0bbh,0adh,08dh,091h,03dh,0b1h,0a7h,0a6h,0feh,0bfh
	defb 08fh,081h,0e5h,082h,0c9h,08ch,0c3h,0ebh,0b5h,03dh,0f8h,038h,02bh,03dh,0feh,02eh
	defb 04ch,0e5h,018h,013h,011h,012h,01eh,000h,01dh,013h,011h,012h,01eh,053h,0feh,026h
	defb 04dh,0fbh
; B9A9h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b9a9:
	defb 003h,076h,018h,013h,011h,012h,01eh,000h,01dh,013h,011h,012h,01eh,0e4h,0e4h,0e4h
	defb 0fbh
; B9BAh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_b9ba:
	defb 0deh,08ah,081h,08bh,0adh,03dh,085h,0a2h,09bh,0a6h,0ebh,0b4h,0d1h,0e4h,08ch,0ebh
	defb 091h,0feh,051h,02bh,037h,08ch,092h,0a8h,08ch,0e6h,0fdh,029h,043h,02dh,03ah,0f8h
	defb 03fh,02ch,0b4h,0d1h,082h,08dh,081h,03dh,030h,039h,026h,0b4h,0feh,0d1h,082h,0e5h
	defb 082h,0cbh,081h,0e4h,08bh,0d2h,0adh,0e4h,08bh,0d2h,082h,0e4h,08bh,0feh,0d0h,0adh
	defb 060h,089h,082h,0b1h,086h,030h,037h,02ch,04dh,0e6h,0fdh,0b8h,0a9h,047h,0a3h,091h
	defb 03dh,08ch,0aeh,08fh,051h,0f8h,018h,034h,02eh,038h,053h,039h,0feh,026h,0e6h,050h
	defb 02ah,04dh,02ah,0e1h,02eh,03dh,0f8h,002h,0f8h,063h,053h,0e4h,0e4h,0e4h,0fbh
; BA29h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ba29:
	defb 076h,08bh,0adh,08dh,091h,039h,09bh,0c8h,0adh,051h,047h,071h,037h,0feh,089h,082h
	defb 083h,081h,05dh,0fbh
; BA3Dh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ba3d:
	defb 0deh,0f8h,006h,03ah,0f8h,047h,0f8h,002h,031h,04dh,052h,05dh,0e6h,01dh,018h,00bh
	defb 015h,00fh,0e0h,0feh,0e4h,0e4h,0e4h,019h,020h,00fh,01ch,0fbh
; BA59h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ba59:
	defb 003h,07fh,01dh,018h,00bh,015h,00fh,0e0h,0fbh
; BA62h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ba62:
	defb 07fh,01dh,018h,00bh,015h,00fh,0e0h,0feh,0e4h,0e4h,084h,0a9h,05dh,0e6h,011h,01ch
	defb 00fh,023h,000h,010h,019h,022h,05dh,0fbh
; BA7Ah. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ba7a:
	defb 002h,076h,010h,019h,022h,071h,0e0h,0fbh
; BA82h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_ba82:
	defb 07fh,061h,027h,048h,04bh,084h,0a9h,03dh,090h,0d1h,082h,089h,087h,051h,0a0h,0b8h
	defb 03ah,0feh,030h,034h,04bh,030h,026h,039h,0e6h,0feh,029h,0f8h,03eh,038h,03dh,0a4h
	defb 082h,0b4h,0d2h,082h,047h,02eh,04eh,043h,060h,05dh,0fdh,033h,03dh,0e5h,083h,0a9h
	defb 0c0h,0ebh,08fh,0ebh,053h,029h,0f8h,03eh,03dh,085h,0adh,084h,0feh,088h,038h,039h
	defb 04dh,05dh,04fh,027h,0fbh
; BAC7h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bac7:
	defb 002h,076h,039h,03ah,071h,0e0h,0e0h,0fbh
; BACFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bacf:
	defb 07fh,02bh,02eh,028h,04dh,05dh,04fh,027h,0e1h,033h,03dh,0f8h,006h,0e4h,0e4h,0e4h
	defb 0feh,044h,071h,0f8h,02ah,0f8h,03ch,0f8h,06ah,03dh,080h,0adh,08ah,091h,0bfh,08fh
	defb 081h,051h,0feh,029h,02ch,04ch,02eh,052h,05dh,0e4h,0e4h,0e4h,0e4h,0fdh,032h,026h
	defb 05bh,026h,085h,0adh,0b1h,081h,030h,037h,048h,071h,037h,02ch,0feh,04eh,0fbh
; BB0Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bb0e:
	defb 002h,076h,092h,0adh,0b4h,0d2h,082h,02ah,0e1h,0e0h,0fbh
; BB19h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bb19:
	defb 07fh,01dh,018h,00bh,015h,00fh,0e5h,050h,02ah,04eh,03dh,025h,026h,02fh,036h,0feh
	defb 053h,0f8h,019h,028h,037h,027h,04eh,030h,026h,05bh,0feh,0e4h,0e4h,0e4h,019h,020h
	defb 00fh,01ch,0fbh
; BB3Ch. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bb3c:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e0h,0f8h,044h,041h,052h,071h,0e0h,0e0h,0fbh
	defb 078h,01dh,018h,00bh,015h,00fh,0e0h,0f8h,044h,041h,052h,071h,0e0h,0e0h,0fbh
; BB5Bh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bb5b:
	defb 076h,061h,027h,030h,034h,0e0h,09dh,0ebh,0a7h,0ebh,0e1h,0fbh
; BB67h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bb67:
	defb 078h,01dh,018h,00bh,015h,00fh,0e6h,0feh,0c6h,093h,0aah,0beh,0cfh,090h,03dh,02eh
	defb 038h,0e4h,0e4h,0e4h,0e4h,0feh,0f8h,013h,03ah,039h,071h,034h,02ah,04bh,086h,0d2h
	defb 087h,03ah,030h,04bh,065h,037h,047h,0feh,04bh,071h,034h,03dh,0e6h,0fdh,019h,01fh
	defb 01eh,00fh,01ch,000h,012h,00fh,00bh,020h,00fh,018h,02ah,04bh,0f8h,014h,0f8h,030h
	defb 0feh,02fh,04eh,034h,025h,038h,03dh,085h,0a9h,05dh,02dh,061h,0e4h,0e4h,0e4h,0feh
	defb 089h,082h,09bh,087h,060h,03eh,039h,02ah,071h,034h,044h,034h,026h,0e6h,0fdh,0f8h
	defb 036h,053h,050h,060h,03eh,085h,0a9h,03dh,085h,0b1h,086h,039h,086h,0d2h,087h,0aah
	defb 0feh,0adh,03eh,027h,02dh,0f8h,049h,04eh,04bh,04eh,039h,02ah,071h,034h,03dh,04ah
	defb 0e6h,0fdh,085h,0a9h,03eh,086h,0d2h,082h,086h,03dh,0f8h,00fh,0f8h,01ah,038h,030h
	defb 037h,0f8h,00fh,0f8h,00bh,02ah,0feh,04bh,08eh,0aeh,081h,02fh,04eh,0e5h,0f8h,028h
	defb 053h,034h,036h,03ah,036h,04eh,0e4h,0e4h,0feh,050h,031h,04eh,04bh,04eh,034h,0e6h
	defb 0fdh,085h,0a9h,047h,033h,052h,039h,0f8h,00fh,0f8h,00bh,051h,04ah,02ch,029h,047h
	defb 071h,037h,026h,0feh,039h,02ah,071h,034h,04bh,030h,026h,03dh,0e6h,0feh,0f8h,018h
	defb 02ah,028h,030h,037h,048h,04fh,027h,038h,029h,047h,071h,034h,03ah,035h,053h,0feh
	defb 026h,039h,026h,050h,0e6h,0fdh,0e4h,0e4h,0e4h,033h,052h,039h,0f8h,028h,0e5h,0b3h
	defb 0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,0feh,02ah,04bh,03dh,095h,0b4h,0d1h,082h,08ch
	defb 0c3h,081h,03dh,099h,094h,08bh,053h,047h,0feh,035h,02eh,043h,04eh,034h,0e6h,0fdh
	defb 0f8h,054h,0f8h,023h,03dh,0f8h,076h,0f8h,02fh,051h,0a7h,0a5h,082h,030h,037h,0f8h
	defb 04ah,0f8h,036h,03dh,08ah,081h,0feh,08bh,0adh,085h,0aeh,087h,051h,0b3h,0adh,0b4h
	defb 0bdh,0ebh,0a6h,0adh,0bch,03ah,039h,0feh,053h,031h,038h,026h,027h,0a3h,087h,0f8h
	defb 067h,051h,0e4h,0e4h,0e4h,0fbh
; BCADh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bcad:
	defb 002h,076h,031h,04dh,038h,02eh,052h,061h,03dh,09eh,0a8h,09bh,03dh,081h,0cfh,088h
	defb 0adh,047h,0feh,0e1h,0fbh
; BCC2h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bcc2:
	defb 078h,033h,027h,03ch,0e5h,08fh,081h,09fh,0adh,0b0h,053h,04ah,031h,054h,04dh,050h
	defb 0e6h,0feh,09eh,0a8h,09bh,03dh,08bh,0d2h,082h,08ah,081h,03ah,050h,034h,04dh,093h
	defb 0c0h,081h,0feh,08ch,088h,0b4h,0d1h,0ebh,0a8h,051h,0c6h,093h,0aah,0beh,0cfh,090h
	defb 053h,039h,053h,0feh,030h,037h,026h,034h,02ah,04bh,03ah,035h,053h,026h,039h,026h
	defb 050h,0fbh
; BD04h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bd04:
	defb 076h,08ah,081h,08bh,0d2h,02ah,04bh,0c6h,093h,0aah,0beh,0cfh,090h,03eh,019h,013h
	defb 0feh,016h,013h,022h,051h,037h,03ah,0f8h,049h,04eh,04dh,034h,046h,03ah,09eh,0a8h
	defb 09bh,0feh,03ah,035h,02ah,05fh,02bh,0e5h,0bch,082h,089h,082h,030h,034h,0fbh
; BD33h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bd33:
	defb 002h,076h,02eh,035h,04bh,0e5h,01dh,018h,00bh,015h,00fh,0e6h,0feh,090h,0d0h,0ebh
	defb 0a7h,0ebh,0e5h,084h,082h,093h,082h,03ch,053h,026h,043h,0feh,031h,0e1h,0fbh
; BD52h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bd52:
	defb 002h,0dbh,02eh,035h,04bh,0e5h,090h,0d0h,0ebh,0a7h,0ebh,0e6h,0feh,061h,027h,05ch
	defb 0e5h,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h,0fbh
; BD6Ch. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bd6c:
	defb 002h,076h,085h,0ebh,093h,0a7h,0cfh,0b4h,051h,085h,081h,08bh,0d1h,082h,0e5h,086h
	defb 085h,0adh,0feh,031h,04dh,0e6h,0feh,0e4h,0e4h,0e4h,0f8h,014h,0f8h,030h,0f8h,045h
	defb 092h,0adh,041h,026h,033h,055h,0e0h,0fbh
; BD94h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bd94:
	defb 002h,0dbh,0a6h,0b4h,0d0h,0ebh,0e6h,0f8h,014h,0f8h,030h,0f8h,045h,092h,0adh,041h
	defb 045h,02ah,027h,0e6h,0feh,0e4h,0e4h,0e4h,086h,0d0h,087h,0b4h,0adh,03eh,0e1h,0fbh
; BDB4h. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bdb4:
	defb 002h,076h,0e4h,0e4h,0e4h,03fh,038h,04ch,05dh,0e6h,0feh,0e4h,0e4h,0e4h,0bfh,0aah
	defb 0adh,0bch,03dh,0beh,0b4h,0adh,0fbh
; BDCBh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bdcb:
	defb 002h,0dbh,034h,03dh,030h,044h,03ah,030h,037h,026h,04dh,0feh,0e4h,0e4h,0e4h,019h
	defb 020h,00fh,01ch,0fbh
; BDDFh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bddf:
	defb 002h,076h,039h,03ah,051h,047h,034h,047h,034h,030h,037h,026h,04dh,0e0h,0feh,087h
	defb 0a7h,08ch,09eh,08ch,053h,029h,050h,071h,037h,030h,043h,027h,05ch,071h,0fbh
; BDFEh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_bdfe:
	defb 002h,0dbh,02eh,035h,04bh,0e5h,090h,0d0h,0ebh,0a7h,0ebh,0e6h,0feh,0f8h,014h,0f8h
	defb 030h,0f8h,045h,092h,0adh,043h,060h,002h,001h,086h,0aah,03dh,038h,02eh,04fh,043h
	defb 0feh,060h,02bh,037h,026h,04dh,0e6h,0fdh,047h,027h,031h,02eh,030h,047h,035h,02eh
	defb 034h,028h,037h,02ch,04eh,071h,0e0h,0feh,019h,020h,00fh,01ch,0e4h,0e4h,0e4h,0fbh
; BE3Eh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_be3e:
	defb 002h,076h,03eh,048h,02ch,0e5h,034h,03dh,045h,0e0h,0e0h,0fbh
; BE4Ah. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_be4a:
	defb 003h,076h,090h,089h,087h,05dh,05ch,0e4h,0e4h,0e4h,090h,0d0h,0ebh,0a7h,0ebh,0e0h
	defb 0ffh
; BE5Bh. Script bytes run by the bank 09 dialogue code through BE53h (dialogue text codes). This entry point runs to the next one; the grammar is not decoded.
script_be5b:
	defb 003h,0dbh,003h,0f8h,052h,03dh,084h,0b4h,0d0h,09eh,051h,030h,035h,072h,025h,050h
	defb 04dh,026h,02ah,0feh,038h,029h,047h,071h,037h,03ch,0ffh
; BE76h. 36 words, the scripts find_24 looks up by word. 800Ch points at it.
scripts_be76:
	defw script_97c2
	defw script_854c
	defw script_a548
	defw script_b8ba
	defw script_8859
	defw script_a4b3
	defw script_aa88
	defw script_a38e
	defw script_94af
	defw script_9db3
	defw script_9f8c
	defw script_b8cf
	defw script_8b80
	defw script_8afa
	defw script_8d71
	defw script_9ef4
	defw script_8ced
	defw script_96b4
	defw script_99cd
	defw script_aa77
	defw script_ac32
	defw script_9fc3
	defw script_9394
	defw script_91af
	defw script_b346
	defw script_99fa
	defw script_af2e
	defw script_b021
	defw script_b04e
	defw script_a024
	defw script_9d50
	defw script_9f58
	defw script_b091
	defw script_b957
	defw script_ba82
	defw script_bacf
; BEBEh. Tail of the row 2 glyph list that starts at BEBCh in bank 35h (its first two bytes are the last word of the table in front). Same bytes as bank 35h; no traced code reaches this copy.
unrefd_bebe:
	defb 001h,002h,009h,00ah,090h,025h,020h,001h,002h,003h,004h,00fh,019h,0ffh
; BECCh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. text_put2 reads bank 35h, so no traced code reaches this copy.
unrefd_becc:
	defb 012h,013h,001h,002h,03fh,040h,00fh,019h,00eh,00fh,00bh,00bh,084h,012h,013h,018h
	defb 019h,090h,00fh,019h,009h,00ah,00eh,00fh,001h,002h,01ah,01ch,001h,002h,0ffh
; BEEBh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. text_put2 reads bank 35h, so no traced code reaches this copy.
unrefd_beeb:
	defb 014h,015h,08ah,001h,002h,01dh,01eh,001h,002h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,00bh,00bh,084h,012h,013h,001h,002h,01ah,01ch,00bh,00bh,084h,012h
	defb 013h,018h,019h,0ffh
; BF0Fh. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf0f:
	defb 035h,004h,032h,004h,037h,004h,031h,006h,029h,008h,02ah,004h,02bh,004h,02bh,004h
	defb 02ah,004h,028h,004h,036h,0ffh
; BF25h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf25:
	defb 035h,004h,028h,004h,02ah,004h,031h,006h,026h,004h,034h,004h,02eh,002h,032h,0ffh
; BF35h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf35:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF53h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf53:
	defb 029h,004h,02ah,004h,030h,006h,032h,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF71h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf71:
	defb 030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h,028h,004h,032h,004h,030h,006h
	defb 033h,004h,032h,004h,035h,004h,02ah,0ffh
; BF89h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf89:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFA7h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bfa7:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,035h,004h,037h,004h,033h,004h,033h,004h,032h,004h,034h,004h,036h,0ffh
; BFC7h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bfc7:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,029h,004h,02ah,004h,035h,004h,02eh,002h
	defb 02ch,004h,031h,0ffh
; BFDBh. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bfdb:
	defb 030h,006h,02ah,004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h
	defb 026h,004h,02fh,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFFBh. 5 bytes of FFh padding.
	defs 5,0ffh
