; Pair 30/31 at 8000h / A000h. page_pair_30 maps it (fixed addresses read from banks 1-3 and bank 09).
; The whole pair is one event database: trigger lists (match_5, take_rec), roll tables (rec_roll), the flag-to-script table find_24 searches, and the dialogue scripts they point at.
; Text grammar (fill_e220 and step_e22 in bank 01; the pair 32/33 texts use the same one):
; An optional type byte below 4 starts a text (2 fast, 3 slow, none medium). The other bytes are the dialogue font (banks/font.inc):
; 00h a blank, 01h-0Ah the digits, 0Bh-24h A-Z, 25h-75h hiragana, 80h-D3h katakana, and punctuation. text "..." emits them.
; 76h-7Fh and D4h-DFh draw dictionary string 0-15h of table_b3fa in bank_32_33 (macros). kanji plus the next byte indexes glyphs_badb.
; newline is the next row. wait_key clears the box and goes on. wait_type does that, and a type byte may follow. end_delay closes the box after a delay. end_key waits for a key first.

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
	defw text_8018
; 8018h. Dialogue text.
text_8018:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "こちらSOLID SNAKE・"
	defb newline                    ; next row
	text "オウトウねがいます。。。"
	defb end_delay                  ; close the box after a delay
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
	defw text_9636
	defb 003h,050h,07ah,0a1h,000h		; 3 test bytes 50,7A,A1, bit 4 clear, script
	defw text_9df2
	defb 004h,04ch,05eh,02fh,0a1h,000h		; 4 test bytes 4C,5E,2F,A1, bit 4 clear, script
	defw text_9db3
	defb 004h,03eh,03fh,062h,0a1h,000h		; 4 test bytes 3E,3F,62,A1, bit 4 clear, script
	defw text_9bd4
	defb 003h,0a4h,0a5h,035h,000h		; 3 test bytes A4,A5,35, bit 4 clear, script
	defw text_9f58
	defb 003h,021h,071h,05ah,001h		; 3 test bytes 21,71,5A, bit 4 clear, roll table
	defw roll_8415
	defb 082h,008h,009h,003h,006h,000h		; 2 test bytes 08,09; at pager 03h screen 06h, bit 4 clear, script
	defw text_9ab8
	defb 003h,00fh,010h,08eh,000h		; 3 test bytes 0F,10,8E, bit 4 clear, script
	defw text_9ab8
	defb 003h,014h,015h,088h,001h		; 3 test bytes 14,15,88, bit 4 clear, roll table
	defw roll_8404
	defb 001h,058h,000h		; 1 test byte 58, bit 4 clear, script
	defw text_9eb6
	defb 001h,08ch,001h		; 1 test byte 8C, bit 4 clear, roll table
	defw roll_840e
	defb 001h,08dh,001h		; 1 test byte 8D, bit 4 clear, roll table
	defw roll_83f7
	defb 001h,08bh,000h		; 1 test byte 8B, bit 4 clear, script
	defw text_9e8a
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
	defw text_95e9
	defb 002h,07ah,051h,000h		; 2 test bytes 7A,51, bit 4 clear, script
	defw text_95e9
	defb 003h,07bh,050h,07ah,000h		; 3 test bytes 7B,50,7A, bit 4 clear, script
	defw text_95af
	defb 002h,047h,049h,000h		; 2 test bytes 47,49, bit 4 clear, script
	defw text_94af
	defb 082h,040h,07dh,013h,004h,000h		; 2 test bytes 40,7D; at pager 13h screen 04h, bit 4 clear, script
	defw text_9447
	defb 082h,040h,07eh,013h,004h,000h		; 2 test bytes 40,7E; at pager 13h screen 04h, bit 4 clear, script
	defw text_9394
	defb 002h,078h,03ah,000h		; 2 test bytes 78,3A, bit 4 clear, script
	defw text_927f
	defb 002h,02ch,081h,000h		; 2 test bytes 2C,81, bit 4 clear, script
	defw text_9554
	defb 002h,03bh,03fh,001h		; 2 test bytes 3B,3F, bit 4 clear, roll table
	defw roll_841c
	defb 004h,021h,071h,080h,05ah,000h		; 4 test bytes 21,71,80,5A, bit 4 clear, script
	defw text_91f9
	defb 004h,021h,071h,07fh,05ah,000h		; 4 test bytes 21,71,7F,5A, bit 4 clear, script
	defw text_91af
	defb 004h,020h,082h,01fh,05ah,000h		; 4 test bytes 20,82,1F,5A, bit 4 clear, script
	defw text_9300
	defb 001h,083h,001h		; 1 test byte 83, bit 4 clear, roll table
	defw roll_8441
	defb 001h,096h,000h		; 1 test byte 96, bit 4 clear, script
	defw text_960e
	defb 001h,094h,001h		; 1 test byte 94, bit 4 clear, roll table
	defw roll_841c
	defb 0ffh
; 8112h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8112:
	defb 002h,046h,049h,000h		; 2 test bytes 46,49, bit 4 clear, script
	defw text_a38e
	defb 002h,03ah,078h,000h		; 2 test bytes 3A,78, bit 4 clear, script
	defw text_a2fd
	defb 002h,03ch,079h,000h		; 2 test bytes 3C,79, bit 4 clear, script
	defw text_a1cd
	defb 002h,038h,097h,000h		; 2 test bytes 38,97, bit 4 clear, script
	defw text_a13f
	defb 002h,039h,098h,000h		; 2 test bytes 39,98, bit 4 clear, script
	defw text_a13f
	defb 004h,01fh,075h,05ah,099h,000h		; 4 test bytes 1F,75,5A,99, bit 4 clear, script
	defw text_a024
	defb 002h,076h,00eh,000h		; 2 test bytes 76,0E, bit 4 clear, script
	defw text_9fc3
	defb 0ffh
; 813Fh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_813f:
	defb 002h,09ah,084h,000h		; 2 test bytes 9A,84, bit 4 clear, script
	defw text_88e1
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_8944
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_897a
	defb 002h,04ch,07ah,000h		; 2 test bytes 4C,7A, bit 4 clear, script
	defw text_87cc
	defb 001h,085h,000h		; 1 test byte 85, bit 4 clear, script
	defw text_8be7
	defb 003h,092h,086h,05ah,000h		; 3 test bytes 92,86,5A, bit 4 clear, script
	defw text_8a90
	defb 003h,087h,01ch,01bh,000h		; 3 test bytes 87,1C,1B, bit 4 clear, script
	defw text_8dc3
	defb 003h,014h,015h,088h,000h		; 3 test bytes 14,15,88, bit 4 clear, script
	defw text_8d37
	defb 002h,089h,058h,000h		; 2 test bytes 89,58, bit 4 clear, script
	defw text_8ae0
	defb 002h,00ch,08ah,000h		; 2 test bytes 0C,8A, bit 4 clear, script
	defw text_8ac3
	defb 002h,05ah,07ah,001h		; 2 test bytes 5A,7A, bit 4 clear, roll table
	defw roll_83b2
	defb 002h,059h,07ah,001h		; 2 test bytes 59,7A, bit 4 clear, roll table
	defw roll_8396
	defb 0ffh
; 8188h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8188:
	defb 002h,050h,07ah,000h		; 2 test bytes 50,7A, bit 4 clear, script
	defw text_b5b9
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b5ff
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b61e
	defb 003h,03fh,03eh,062h,000h		; 3 test bytes 3F,3E,62, bit 4 clear, script
	defw text_b233
	defb 003h,037h,036h,09dh,000h		; 3 test bytes 37,36,9D, bit 4 clear, script
	defw text_b1a9
	defb 002h,033h,032h,000h		; 2 test bytes 33,32, bit 4 clear, script
	defw text_b11b
	defb 003h,087h,01ch,01bh,000h		; 3 test bytes 87,1C,1B, bit 4 clear, script
	defw text_b042
	defb 003h,015h,014h,088h,000h		; 3 test bytes 15,14,88, bit 4 clear, script
	defw text_af2e
	defb 003h,010h,00fh,08eh,000h		; 3 test bytes 10,0F,8E, bit 4 clear, script
	defw text_ae2f
	defb 082h,009h,008h,003h,006h,000h		; 2 test bytes 09,08; at pager 03h screen 06h, bit 4 clear, script
	defw text_ad09
	defb 0ffh
; 81CAh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_81ca:
	defb 003h,074h,026h,02eh,001h		; 3 test bytes 74,26,2E, bit 4 clear, roll table
	defw roll_844b
	defb 002h,073h,023h,000h		; 2 test bytes 73,23, bit 4 clear, script
	defw text_ac80
	defb 003h,072h,022h,05ah,000h		; 3 test bytes 72,22,5A, bit 4 clear, script
	defw text_aa88
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_aac6
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_aad5
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_aaff
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ab21
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ab43
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ab50
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_abda
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_abe8
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ac24
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ac32
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ac80
	defb 002h,071h,00eh,001h		; 2 test bytes 71,0E, bit 4 clear, roll table
	defw roll_844b
	defb 003h,00dh,070h,09bh,000h		; 3 test bytes 0D,70,9B, bit 4 clear, script
	defw text_a548
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a567
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a572
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a589
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a5a0
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a606
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a612
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a64b
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a668
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a685
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a6a1
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a752
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a77d
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a830
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a83f
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a8d3
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a8e8
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a94e
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a962
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a9a4
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a9b5
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a9be
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_aa4f
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_aa77
	defb 0ffh
; 8296h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8296:
	defb 002h,072h,023h,000h		; 2 test bytes 72,23, bit 4 clear, script
	defw text_a4b3
	defb 003h,072h,021h,05ah,000h		; 3 test bytes 72,21,5A, bit 4 clear, script
	defw text_a4b3
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_a51e
	defb 0ffh
; 82A9h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_82a9:
	defb 0ffh
; 82AAh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_82aa:
	defb 083h,04eh,04fh,08fh,012h,002h,000h		; 3 test bytes 4E,4F,8F; at pager 12h screen 02h, bit 4 clear, script
	defw text_b346
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b3a4
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b416
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b50f
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b51c
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b558
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b56d
	defb 005h,05bh,04ch,05eh,02fh,0a1h,000h		; 5 test bytes 5B,4C,5E,2F,A1, bit 4 clear, script
	defw text_9db3
	defb 006h,05dh,030h,05fh,049h,0a1h,06fh,000h		; 6 test bytes 5D,30,5F,49,A1,6F, bit 4 clear, script
	defw text_9f8c
	defb 084h,060h,042h,041h,011h,013h,004h,000h		; 4 test bytes 60,42,41,11; at pager 13h screen 04h, bit 4 clear, script
	defw text_b8cf
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b8e6
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b904
	defb 004h,061h,03eh,062h,03fh,000h		; 4 test bytes 61,3E,62,3F, bit 4 clear, script
	defw text_b957
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b9a9
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b9ba
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ba29
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ba3d
	defb 083h,092h,034h,063h,00dh,005h,000h		; 3 test bytes 92,34,63; at pager 0Dh screen 05h, bit 4 clear, script
	defw text_8b80
	defb 084h,064h,02bh,06dh,05ch,00ah,000h,000h		; 4 test bytes 64,2B,6D,5C; at pager 0Ah screen 00h, bit 4 clear, script
	defw text_8afa
	defb 083h,065h,01dh,09eh,00fh,000h,000h		; 3 test bytes 65,1D,9E; at pager 0Fh screen 00h, bit 4 clear, script
	defw text_8d71
	defb 082h,019h,018h,00bh,005h,000h		; 2 test bytes 19,18; at pager 0Bh screen 05h, bit 4 clear, script
	defw text_8859
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_889e
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_88af
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_88e1
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_8944
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_897a
	defb 082h,066h,067h,009h,002h,000h		; 2 test bytes 66,67; at pager 09h screen 02h, bit 4 clear, script
	defw text_9ef4
	defb 002h,068h,013h,000h		; 2 test bytes 68,13, bit 4 clear, script
	defw text_8ced
	defb 083h,012h,058h,033h,007h,00bh,000h		; 3 test bytes 12,58,33; at pager 07h screen 0Bh, bit 4 clear, script
	defw text_b899
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b8b2
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b8ba
	defb 083h,069h,00dh,070h,007h,00ch,000h		; 3 test bytes 69,0D,70; at pager 07h screen 0Ch, bit 4 clear, script
	defw text_96b4
	defb 083h,094h,06ah,016h,001h,003h,000h		; 3 test bytes 94,6A,16; at pager 01h screen 03h, bit 4 clear, script
	defw text_854c
	defb 083h,004h,06bh,06ch,000h,008h,000h		; 3 test bytes 04,6B,6C; at pager 00h screen 08h, bit 4 clear, script
	defw text_99cd
	defb 082h,06eh,002h,000h,006h,000h		; 2 test bytes 6E,02; at pager 00h screen 06h, bit 4 clear, script
	defw text_97c2
	defb 0ffh
; 8396h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_8396:
	defb 009h				; 9 entries
	defw 00000h,text_85d3,text_865d,text_86e7,text_8738,text_8780,text_87cc,text_87ea,text_8825
	defb 01eh,023h,028h,02dh,032h,037h,05ah,05fh,064h
; 83B2h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_83b2:
	defb 00bh				; 11 entries
	defw 00000h,text_89ad,text_89fd,text_8a36,text_8a90,text_8780,text_87cc,text_87ea,text_8c0f,text_8c55,text_8c9e
	defb 019h,01eh,023h,028h,02dh,032h,04bh,050h,055h,05ah,064h
; 83D4h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_83d4:
	defb 008h				; 8 entries
	defw 00000h,text_9636,text_9670,text_972c,text_9790,text_986e,text_9ab8,text_9cc7
	defb 019h,023h,02dh,037h,041h,04bh,055h,064h
; 83EDh. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_83ed:
	defb 003h				; 3 entries
	defw 00000h,text_97f0,text_9814
	defb 014h,03ch,064h
; 83F7h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_83f7:
	defb 004h				; 4 entries
	defw 00000h,text_986e,text_990f,text_996e
	defb 014h,028h,03ch,064h
; 8404h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_8404:
	defb 003h				; 3 entries
	defw text_99fa,text_9a7b,text_9ab8
	defb 028h,050h,064h
; 840Eh. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_840e:
	defb 002h				; 2 entries
	defw text_9b71,text_9bb2
	defb 032h,064h
; 8415h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_8415:
	defb 002h				; 2 entries
	defw text_9c45,text_9cc7
	defb 050h,064h
; 841Ch. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_841c:
	defb 00ch				; 12 entries
	defw 00000h,text_8dee,text_8e40,text_8e60,text_8e8f,text_8ec9,text_8f08,text_8f34,text_8fb2,text_9071,text_90eb,text_916c
	defb 01eh,028h,032h,037h,03ch,041h,046h,04bh,050h,055h,05ah,064h
; 8441h. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_8441:
	defb 003h				; 3 entries
	defw 00000h,text_8fb2,text_9071
	defb 028h,046h,064h
; 844Bh. Roll table: a count, that many script words (0 is none), and that many thresholds. rec_roll draws a number below 64h and takes the first entry whose threshold it is under.
roll_844b:
	defb 002h				; 2 entries
	defw 00000h,text_acc8
	defb 032h,064h
; 8452h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8452:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw text_b7b6
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b7c8
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b7d9
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b7f7
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b82e
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b846
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b870
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_b883
	defb 0ffh
; 847Ah. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_847a:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw text_bb3c
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_bb5b
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_bb67
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_bcad
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_bcc2
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_bd04
	defb 0ffh
; 8498h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8498:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw text_b957
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_b9a9
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_b9ba
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_ba29
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_ba3d
	defb 0ffh
; 84B1h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_84b1:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw bank_32_33.text_af42
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_af5f
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_af7b
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_b00f
	defb 0feh,010h,000h			; counter 16, then the script
	defw bank_32_33.text_b021
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_b04e
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_b091
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_b0a2
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_b11f
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_b137
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_b182
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_b19d
	defb 0ffh
; 84EDh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_84ed:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw text_bd33
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bd52
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bd6c
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bd94
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bdb4
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_bdcb
	defb 0ffh
; 850Bh. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_850b:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw text_ba59
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ba62
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ba7a
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ba82
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bac7
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bacf
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bb0e
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bb19
	defb 0ffh
; 8533h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8533:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw text_bddf
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_bdfe
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_be3e
	defb 0ffh
; 8542h. Trigger list. A record is a header byte (low nibble N test bytes, bit 4 and bit 7 flags), N test bytes, with bit 7 a pager and screen (or a gfx_id marker and gfx_id) pair, then an action byte and a word: action 0 the script to run, action 1 a roll table. FEh records (a counter, 0, and a script word) continue the previous hit; FFh ends the list. match_5 and take_rec read it.
recs_8542:
	defb 000h,000h		; no test bytes, bit 4 clear, script
	defw text_be4a
	defb 0feh,0a0h,000h			; counter 160, then the script
	defw text_be5b
	defb 0ffh
; 854Ch. Dialogue text.
text_854c:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "わたし、ホーリー。。"
	defb newline                    ; next row
	text "ホーリー。ホワイト・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ジャーナリストとしていっかげつ"
	defb kanji,03eh
	defb newline                    ; next row
	text "からザンジバーランドに"
	defb kanji,03bh
	defb kanji,049h
	text "してい"
	defb newline                    ; next row
	text "るの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "だから、ここのだいたいのことなら"
	defb newline                    ; next row
	text "わかるから。。"
	defb newline                    ; next row
	text "おやくにたてるとおもうわ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "シュウハスウは140。15よ・"
	defb newline                    ; next row
	defb kanji,07bh
	defb kanji,071h
	text "して？。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 85D3h. Dialogue text.
text_85d3:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "ザンジバービルのコウゾウは"
	defb kanji,045h
	defb kanji,007h
	text "2"
	defb newline                    ; next row
	text "かい、"
	defb kanji,045h
	defb kanji,02eh
	text "4かいだて・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "1かいが"
	defb kanji,046h
	defb kanji,005h
	defb kanji,022h
	defb kanji,078h
	defb kanji,02ah
	text "、カクノウコ、"
	defb newline                    ; next row
	text "エ"
	defb kanji,02fh
	text "・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "2かいはデッキ、3かいはケンキュ"
	defb newline                    ; next row
	text "ウかいはつフロア、4かいは"
	defb kanji,012h
	defb kanji,023h
	text "た"
	defb newline                    ; next row
	text "ちの"
	defb kanji,038h
	text "かつフロア・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "B1はブキ、ダンヤクコ、B2は"
	defb kanji,034h
	defb newline                    ; next row
	text "コウよ。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 865Dh. Dialogue text.
text_865d:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "ザンジバービルにはエレベーターが"
	defb newline                    ; next row
	text "2"
	defb kanji,072h
	text "あるわ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,04ah
	text "エレベーターが4F、3F、2F"
	defb newline                    ; next row
	text "、1Fに"
	defb kanji,020h
	text "まり、"
	defb kanji,036h
	text "エレベーターは"
	defb newline                    ; next row
	text "2F、B1、B2にとまるの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ここのエレベーターはOUTER"
	defb newline                    ; next row
	text "HEAVENとちがって"
	defb kanji,027h
	defb kanji,010h
	text "で"
	defb newline                    ; next row
	text "よばないといけないのよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わかった？。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 86E7h. Dialogue text.
text_86e7:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "トイレなら4Fにあるわ・"
	defb newline                    ; next row
	text "4Fはね"
	defb kanji,012h
	defb kanji,023h
	text "たちの"
	defb kanji,038h
	text "かつ"
	defb kanji,01eh
	defb kanji,069h
	text "な"
	defb newline                    ; next row
	text "の"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "だからサウナ、ショクドウ、ロッカ"
	defb newline                    ; next row
	text "ールーム、シュクシャなんかがある"
	defb newline                    ; next row
	text "の。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8738h. Dialogue text.
text_8738:
	defb 002h                       ; type 2 (fast)
	defb 078h
	defb kanji,00eh
	text "かいのダストシュートはB2のゴ"
	defb newline                    ; next row
	text "ミショリ"
	defb kanji,02fh
	text "へつながっているわ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "にげ"
	defb kanji,04bh
	text "につかえるけどゴミショリキ"
	defb newline                    ; next row
	text "には"
	defb kanji,013h
	text "をつけてね。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8780h. Dialogue text.
text_8780:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "ザンジバーランドには"
	defb kanji,044h
	text "ぜいのこど"
	defb newline                    ; next row
	text "もたちがいるの・"
	defb kanji,035h
	defb kanji,00ch
	defb kanji,00eh
	text "こくの"
	defb kanji,03ah
	text "ソ"
	defb newline                    ; next row
	text "ウコジ。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ムジャキなこどもたちだからガイは"
	defb newline                    ; next row
	text "ないわ。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 87CCh. Dialogue text.
text_87cc:
	defb 002h                       ; type 2 (fast)
	defb 078h
	defb kanji,01ch
	text "はタイミングがわるいの！。。。"
	defb newline                    ; next row
	text "あとにして、ゴメン"
	defb end_key                    ; wait for a key, then close the box
; 87EAh. Dialogue text.
text_87ea:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "ここのドアはすべてコンピュータせ"
	defb newline                    ; next row
	text "いぎょされてるの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "それぞれのICカードがないとあけ"
	defb newline                    ; next row
	text "られないわ。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8825h. Dialogue text.
text_8825:
	defb 002h                       ; type 2 (fast)
	defb 078h
	defb kanji,022h
	defb kanji,078h
	defb kanji,02ah
	text "にはこのヨウサイのゼンボウ"
	defb newline                    ; next row
	text "がわかるマップがあるわ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,047h
	defb kanji,002h
	text "して"
	defb kanji,018h
	text "て。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8859h. Dialogue text.
text_8859:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE！わたし。。。"
	defb newline                    ; next row
	text "ショウタイがばれちゃってつかまっ"
	defb newline                    ; next row
	text "ちゃったの！！たすけて！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。マルフ"
	defb kanji,054h
	defb kanji,023h
	text "とセッショクがと"
	defb newline                    ; next row
	text "れたのに"
	defb end_key                    ; wait for a key, then close the box
; 889Eh. Dialogue text.
text_889e:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "どこだ？！。。。"
	defb kanji,02fh
	defb kanji,02dh
	text "は？"
	defb end_key                    ; wait for a key, then close the box
; 88AFh. Dialogue text.
text_88af:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "。。。わからない・"
	defb kanji,067h
	text "かくしされて"
	defb newline                    ; next row
	text "たから・タワービルのどこかだとお"
	defb newline                    ; next row
	text "もうけど。。。そうだわ！"
	defb end_key                    ; wait for a key, then close the box
; 88E1h. Dialogue text.
text_88e1:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE！"
	defb kanji,006h
	text "。。。"
	defb kanji,006h
	text "がするの・"
	defb newline                    ; next row
	text "わたしの"
	defb kanji,000h
	text "から。。。エレベーター"
	defb newline                    ; next row
	text "の"
	defb kanji,006h
	text "がする・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "それから。。。"
	defb kanji,004h
	text "からはポンプのよ"
	defb newline                    ; next row
	text "うな"
	defb kanji,006h
	text "がきこえるわ・"
	defb kanji,03eh
	text "とうしろか"
	defb newline                    ; next row
	text "らは"
	defb kanji,034h
	text "のながれる"
	defb kanji,006h
	text "がする"
	defb end_key                    ; wait for a key, then close the box
; 8944h. Dialogue text.
text_8944:
	defb 003h                       ; type 3 (slow)
	defb 076h
	defb kanji,03eh
	text "ごから"
	defb kanji,034h
	text "の"
	defb kanji,006h
	text "。。。"
	defb kanji,004h
	text "からポンプ"
	defb newline                    ; next row
	defb kanji,006h
	text "。。。"
	defb kanji,000h
	text "からエレベーター"
	defb kanji,006h
	text "？"
	defb newline                    ; next row
	defb kanji,006h
	text "のマップができたな"
	defb end_key                    ; wait for a key, then close the box
; 897Ah. Dialogue text.
text_897a:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE！かれらわたしのムセン"
	defb newline                    ; next row
	text "キに"
	defb kanji,013h
	text "がつかなかったみたい・"
	defb newline                    ; next row
	text "だけどはやくきてっ！まってるわ"
	defb end_key                    ; wait for a key, then close the box
; 89ADh. Dialogue text.
text_89ad:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "タワービルはたかさ600メートル"
	defb newline                    ; next row
	text "、"
	defb kanji,045h
	defb kanji,007h
	text "1F、"
	defb kanji,045h
	defb kanji,02eh
	text "1F、10F、"
	defb newline                    ; next row
	text "20F、30F、40F（R）・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "20Fに"
	defb kanji,062h
	text "むきのベランダがある"
	defb newline                    ; next row
	text "わ。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 89FDh. Dialogue text.
text_89fd:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "タワービルはザンジバーランドゼン"
	defb newline                    ; next row
	text "イキを"
	defb kanji,018h
	text "わたせるように"
	defb kanji,01fh
	text "られた"
	defb kanji,016h
	defb newline                    ; next row
	defb kanji,026h
	defb kanji,048h
	text "なキョテンよ。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8A36h. Dialogue text.
text_8a36:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "エレベーターは3"
	defb kanji,072h
	text "あるわ・"
	defb kanji,062h
	text "エレ"
	defb newline                    ; next row
	text "ベーターがB1、1F、10Fにと"
	defb newline                    ; next row
	text "まり・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,046h
	defb kanji,005h
	text "エレベーターが1F、20F、"
	defb newline                    ; next row
	defb kanji,050h
	text "エレベーターが1F、30Fにと"
	defb newline                    ; next row
	text "まるわ。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8A90h. Dialogue text.
text_8a90:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "10Fから20Fにはラセンカイダ"
	defb newline                    ; next row
	text "ンがあったはず・すこしきついけど"
	defb newline                    ; next row
	text "ウンドウになるわ。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8AC3h. Dialogue text.
text_8ac3:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "まよいのモリはコンパスもつかえな"
	defb newline                    ; next row
	text "いわ。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8AE0h. Dialogue text.
text_8ae0:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "ジライタンチキなら3Fにあるわ"
	defb newline                    ; next row
	text "。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8AFAh. Dialogue text.
text_8afa:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE、タワービルにパラシュ"
	defb newline                    ; next row
	text "ートこうかクンレン"
	defb kanji,06fh
	text "のベランダが"
	defb newline                    ; next row
	text "あったでしょ？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そこからハングライダーがあればク"
	defb newline                    ; next row
	text "レバスをとびこえられるわ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ハングライダーはザンジバービルの"
	defb newline                    ; next row
	text "1Fの"
	defb kanji,04ah
	text "にあるはずよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "カンシャサイの"
	defb kanji,028h
	text "に"
	defb kanji,018h
	text "たことがある"
	defb newline                    ; next row
	text "の。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8B80h. Dialogue text.
text_8b80:
	defb 002h                       ; type 2 (fast)
	defb 0deh
	text "オレだ・ファンのー"
	defb kanji,052h
	text "だ・そこから"
	defb newline                    ; next row
	text "ダイブできるのは"
	defb kanji,062h
	text "むきのかぜがふ"
	defb newline                    ; next row
	text "いたときだけだぜ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "いつもは"
	defb kanji,050h
	text "むきだがあるシュンカン"
	defb newline                    ; next row
	text "だけかざむきがかわるんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そのシュンカンをのがすな"
	defb newline                    ; next row
	text "。。。うまくやれよ"
	defb end_key                    ; wait for a key, then close the box
; 8BE7h. Dialogue text.
text_8be7:
	defb 002h                       ; type 2 (fast)
	defb 078h
	defb kanji,02ch
	defb kanji,06eh
	defb kanji,02dh
	text "の"
	defb kanji,046h
	text "のことはわたしでもわか"
	defb newline                    ; next row
	text "らないわ・"
	defb newline                    ; next row
	text "ゴメン。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8C0Fh. Dialogue text.
text_8c0f:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "ザンジバービルとタワービルのスイ"
	defb newline                    ; next row
	text "ゲンはおなじよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "つまりふたつのビルはスイコウでつ"
	defb newline                    ; next row
	text "ながっているということじゃない？"
	defb newline                    ; next row
	text "。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8C55h. Dialogue text.
text_8c55:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "アオジャシンにはのってないけど"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ザンジバービルとタワービルは"
	defb kanji,045h
	defb kanji,007h
	defb newline                    ; next row
	text "でつながっているっていうこどもた"
	defb newline                    ; next row
	text "ちのウワサをきいたけど"
	defb newline                    ; next row
	text "。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8C9Eh. Dialogue text.
text_8c9e:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "ザンジバーランドにはおおくのこど"
	defb newline                    ; next row
	text "もたちがいるでしょう？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "だから、こどもたちが"
	defb kanji,030h
	defb kanji,049h
	text "りできる"
	defb newline                    ; next row
	defb kanji,055h
	text "さなかくれ"
	defb kanji,02fh
	defb kanji,02dh
	text "がたくさんある"
	defb newline                    ; next row
	text "のよ。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8CEDh. Dialogue text.
text_8ced:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "はるばるニホンのオキナワからとり"
	defb newline                    ; next row
	text "よせたなりこのすならしいわ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "あるくとキュッ、キュッと"
	defb kanji,006h
	text "がして"
	defb newline                    ; next row
	defb kanji,018h
	text "つかるわ・"
	defb kanji,047h
	defb kanji,002h
	text "して"
	defb newline                    ; next row
	text "。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8D37h. Dialogue text.
text_8d37:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "タイクウミサイルはハインドDにソ"
	defb newline                    ; next row
	text "ウビするためにぬまの"
	defb kanji,062h
	defb kanji,04ah
	text "のブキコ"
	defb newline                    ; next row
	text "にあるってきいたけど・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8D71h. Dialogue text.
text_8d71:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "オクジョウへのドアはシン"
	defb kanji,049h
	defb kanji,01ah
	text "をふ"
	defb newline                    ; next row
	text "せぐためにぬりかためられたらしい"
	defb newline                    ; next row
	text "わ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "でもオウキュウショチだからP。B"
	defb newline                    ; next row
	text "でカンタンにハカイできるはずよ"
	defb newline                    ; next row
	text "。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8DC3h. Dialogue text.
text_8dc3:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "グレネード？"
	defb newline                    ; next row
	text "。。。タワービルの10かいの"
	defb kanji,050h
	text "に"
	defb newline                    ; next row
	text "あるってきいたわ。。。じゃあね"
	defb end_key                    ; wait for a key, then close the box
; 8DEEh. Dialogue text.
text_8dee:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "エイユウとヒキョウ"
	defb kanji,01ah
	text "のちがいはキ"
	defb newline                    ; next row
	text "ョウフをかんじるかどうかではない"
	defb newline                    ; next row
	defb wait_key                   ; wait for a key, clear the box, continue
	text "キョウフをコクフクしてなすべきこ"
	defb newline                    ; next row
	text "とをするセイシン"
	defb kanji,074h
	text "があるかどうか"
	defb newline                    ; next row
	text "だ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 8E40h. Dialogue text.
text_8e40:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "ショウガイが"
	defb kanji,052h
	defb kanji,069h
	text "のいしをつよくす"
	defb newline                    ; next row
	text "るのだ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 8E60h. Dialogue text.
text_8e60:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "さいごまであきらめず"
	defb kanji,038h
	text "きのびびる"
	defb newline                    ; next row
	text "ためにサイダイゲンのドリョクをし"
	defb newline                    ; next row
	text "ろ！。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 8E8Fh. Dialogue text.
text_8e8f:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "サバイバルとはセイシン"
	defb kanji,048h
	text "ゲンカイ"
	defb newline                    ; next row
	text "のモンダイで、"
	defb kanji,038h
	text "きのびるイシがケ"
	defb newline                    ; next row
	text "ッテイヨウインとなる・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 8EC9h. Dialogue text.
text_8ec9:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "さびしさというのは"
	defb kanji,031h
	text "のスキマにし"
	defb newline                    ; next row
	text "のびこんでくるものだ・"
	defb newline                    ; next row
	text "その"
	defb kanji,031h
	text "のスキマはタイクツしたとき"
	defb newline                    ; next row
	text "にできる・。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 8F08h. Dialogue text.
text_8f08:
	defb 002h                       ; type 2 (fast)
	defb 079h
	defb kanji,03ah
	defb kanji,02fh
	text "でのハンダンにモハンカイトウ"
	defb newline                    ; next row
	text "はない・"
	defb newline                    ; next row
	defb kanji,027h
	defb kanji,010h
	text "をしんじろ・。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 8F34h. Dialogue text.
text_8f34:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "ショクゴの30"
	defb kanji,010h
	defb kanji,069h
	text "はゲームをさけ"
	defb newline                    ; next row
	text "るべきだ・ショウカのためイへケツ"
	defb newline                    ; next row
	text "エキがあつまっているのであたまの"
	defb newline                    ; next row
	text "カイテンがにぶくなっている・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,047h
	defb kanji,002h
	defb kanji,074h
	text "がもっともテイカしている"
	defb kanji,028h
	defb newline                    ; next row
	defb kanji,069h
	text "だ・だからショクゴ30"
	defb kanji,010h
	text "はプレ"
	defb newline                    ; next row
	text "イをさけたほうがいい・OVER"
	defb end_key                    ; wait for a key, then close the box
; 8FB2h. Dialogue text.
text_8fb2:
	defb 002h                       ; type 2 (fast)
	defb 079h
	defb kanji,034h
	defb kanji,010h
	text "をおぎなうさい、いちどに10"
	defb newline                    ; next row
	text "0CC"
	defb kanji,003h
	defb kanji,02eh
	text "はのまない"
	defb kanji,060h
	text "がいい・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,043h
	defb kanji,04eh
	text "に"
	defb kanji,034h
	defb kanji,010h
	text "をキュウシュウするとき"
	defb newline                    ; next row
	text "に"
	defb kanji,043h
	text "おんと"
	defb kanji,034h
	text "おんのさだけエネルギ"
	defb newline                    ; next row
	text "ーをショウモウする・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "とり"
	defb kanji,049h
	text "れた"
	defb kanji,034h
	text "のオンドを"
	defb kanji,043h
	text "おんまで"
	defb newline                    ; next row
	text "ひき"
	defb kanji,02eh
	text "げるからだ・さらにケツエキ"
	defb newline                    ; next row
	text "がうすくなるため、あたまのはたら"
	defb newline                    ; next row
	text "きがその"
	defb kanji,069h
	text "、にぶる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "だからジュースをのみながらのプレ"
	defb newline                    ; next row
	text "イはキケンだ・。。。OVER"
	defb newline                    ; next row
	defb end_key                    ; wait for a key, then close the box
; 9071h. Dialogue text.
text_9071:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "ダエキをのむことはあってもゼッタ"
	defb newline                    ; next row
	text "イにはいてはいけない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ジメンやハについたダエキでどのテ"
	defb newline                    ; next row
	text "イドのヒロウドかを"
	defb kanji,018h
	text "ぬかれるしツ"
	defb newline                    ; next row
	text "ウカした"
	defb kanji,028h
	defb kanji,069h
	text "もスイテイされる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "だから、エキのプラットフォームで"
	defb newline                    ; next row
	text "ツバをはくのはキケンだ・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 90EBh. Dialogue text.
text_90eb:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "やってしまうんだ、できるんだとい"
	defb newline                    ; next row
	text "うかんじでカクシンをもってジッコ"
	defb newline                    ; next row
	text "ウする・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "セイコウした"
	defb kanji,028h
	text "のイメージをいだき"
	defb newline                    ; next row
	text "、"
	defb kanji,069h
	text "ちがってもGAME OVE"
	defb newline                    ; next row
	text "Rになった"
	defb kanji,027h
	defb kanji,010h
	text "をソウゾウしては"
	defb newline                    ; next row
	text "いけない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,027h
	defb kanji,010h
	text "をはげまし、アンジをかけるの"
	defb newline                    ; next row
	text "だ・。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 916Ch. Dialogue text.
text_916c:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "ながしたアセのリョウがながすチの"
	defb newline                    ; next row
	text "リョウをすくなくし、ながしたなみ"
	defb newline                    ; next row
	text "だのリョウがGAME OVER"
	defb newline                    ; next row
	text "をすくなくする・。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 91AFh. Dialogue text.
text_91af:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "WIS。OHIO。。。"
	defb newline                    ; next row
	text "Hだけが"
	defb kanji,055h
	defb kanji,05dh
	text "じか？"
	defb newline                    ; next row
	text "なるほど！これは。。。デジタルす"
	defb newline                    ; next row
	text "うじだよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "SNAKE・もうわかったはずだ・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 91F9h. Dialogue text.
text_91f9:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "WIS。OHIO。。。さかさによ"
	defb newline                    ; next row
	text "んでみろ・これはモジではなくてス"
	defb newline                    ; next row
	text "ウジだ・MARVのシュウハスウが"
	defb newline                    ; next row
	text "わかる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ただしHが"
	defb kanji,055h
	defb kanji,05dh
	text "じなのを"
	defb kanji,047h
	defb kanji,002h
	text "しろよ"
	defb newline                    ; next row
	text "・アンゴウでもなんでもなかったん"
	defb newline                    ; next row
	text "だ・キミはさかさにみていただけな"
	defb newline                    ; next row
	text "んだよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "0140。51M。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 927Fh. Dialogue text.
text_927f:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "スネークにこんなことをいうのはな"
	defb newline                    ; next row
	text "んだがヘビはゼッコウのショクリョ"
	defb newline                    ; next row
	text "ウとなる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ドクヘビならトウブをおとしてナイ"
	defb newline                    ; next row
	text "ゾウをぬき、かわをはがしてからや"
	defb newline                    ; next row
	text "いてたべる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "キセイチュウがおおいので"
	defb kanji,038h
	text "やけジ"
	defb newline                    ; next row
	text "ョウタイでたべるのはさけた"
	defb kanji,060h
	text "がい"
	defb newline                    ; next row
	text "い・。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9300h. Dialogue text.
text_9300:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "マメやこくもつならCレーションの"
	defb newline                    ; next row
	defb kanji,046h
	text "にあるじゃないか・"
	defb newline                    ; next row
	text "Cレーションの"
	defb kanji,046h
	text "でもB2ユニット"
	defb newline                    ; next row
	text "の"
	defb kanji,046h
	defb kanji,033h
	text "に"
	defb kanji,047h
	defb kanji,067h
	text "してみろ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "マメとミートボールのトマトニ、マ"
	defb newline                    ; next row
	text "メとフランクフルトのトマトニ、ギ"
	defb newline                    ; next row
	text "ュウニクとポテトニがメニューの"
	defb kanji,046h
	defb newline                    ; next row
	text "にある・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ハトをよびよせるにはジュウブンだ"
	defb newline                    ; next row
	text "・。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9394h. Dialogue text.
text_9394:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "ノウリュウサンのタイショ"
	defb kanji,061h
	text "？。。"
	defb newline                    ; next row
	text "そうさなカセイソーダをふくむなに"
	defb newline                    ; next row
	text "かがあればチュウワできるが。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そうだっ！。。。チョコレートをも"
	defb newline                    ; next row
	text "ってるか？チョコレートがあればな"
	defb newline                    ; next row
	text "んとかなる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "リュウサンはチョコレートのトウル"
	defb newline                    ; next row
	text "イと"
	defb kanji,008h
	defb kanji,01bh
	text "してタンソとガムジョウ"
	defb kanji,05ch
	defb newline                    ; next row
	text "になるんだ・C12H22O11。"
	defb newline                    ; next row
	text "。。ニトウルイ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "チョコレートをさがしてみろ"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9447h. Dialogue text.
text_9447:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "そうだ！チョコレートならCレーシ"
	defb newline                    ; next row
	text "ョンの"
	defb kanji,046h
	text "にあるじゃないか？Cレー"
	defb newline                    ; next row
	text "ションの"
	defb kanji,046h
	text "でもB1ユニットに"
	defb kanji,047h
	defb kanji,067h
	defb newline                    ; next row
	text "してみろ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "チョコレートが"
	defb kanji,049h
	text "っている・それで"
	defb newline                    ; next row
	text "リュウサンを"
	defb kanji,008h
	defb kanji,01bh
	text "できる・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 94AFh. Dialogue text.
text_94af:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "チーズなら。。。もうわかっている"
	defb newline                    ; next row
	text "とおもうが、CレーションのB3ユ"
	defb newline                    ; next row
	text "ニットの"
	defb kanji,046h
	text "に"
	defb kanji,049h
	text "っている・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ネズミどもをおびきよせるにはもっ"
	defb newline                    ; next row
	text "てこいじゃないか・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "カンケイないがチーズホンデューの"
	defb newline                    ; next row
	text "おいしいミセをしってるんだが。。"
	defb newline                    ; next row
	defb kanji,01ch
	text "ど、たべにいこうか・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9534h. Dialogue text that no traced trigger list or table points at. It follows the text before it.
unrefd_9534:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "タバコでカザムキきがわかるぞ・"
	defb newline                    ; next row
	text "うまくつかえ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9554h. Dialogue text.
text_9554:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "クシャミをとめるにはコップいっぱ"
	defb newline                    ; next row
	text "いの"
	defb kanji,034h
	text "を7カイに"
	defb kanji,010h
	text "けてのみ、その"
	defb newline                    ; next row
	text "ご4ビュウカンいきをとめる・"
	defb newline                    ; next row
	defb kanji,002h
	defb kanji,00dh
	text "ときくぞ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "それでもダメならカゼぐすりをのむ"
	defb newline                    ; next row
	text "んだな。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 95AFh. Dialogue text.
text_95af:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "SNAKE、やつはモンスターだ・"
	defb newline                    ; next row
	text "スデではかち"
	defb kanji,067h
	text "はない・あたまをつ"
	defb newline                    ; next row
	text "かえ！なにかブキになるのもがある"
	defb newline                    ; next row
	text "はずだ"
	defb end_key                    ; wait for a key, then close the box
; 95E9h. Dialogue text.
text_95e9:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "ライターとスプレーのカンがあれば"
	defb newline                    ; next row
	text "カエンホウシャキのかわりになるぞ"
	defb newline                    ; next row
	defb end_key                    ; wait for a key, then close the box
; 960Eh. Dialogue text.
text_960e:
	defb 002h                       ; type 2 (fast)
	defb 079h
	text "セキガイセンセンサーはタバコのけ"
	defb newline                    ; next row
	text "むりで"
	defb kanji,018h
	text "えるようになる"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9636h. Dialogue text.
text_9636:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "たたかうべき"
	defb kanji,028h
	text "はたたかう・たおす"
	defb newline                    ; next row
	text "べき"
	defb kanji,028h
	text "はたおす・"
	defb kanji,03ah
	defb kanji,02fh
	text "とシューティ"
	defb newline                    ; next row
	text "ングゲームの"
	defb kanji,015h
	defb kanji,072h
	text "だ。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9670h. Dialogue text.
text_9670:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ニンムはセッショクをさけることで"
	defb newline                    ; next row
	text "テキをハイジョすることではない・"
	defb newline                    ; next row
	text "これまで"
	defb kanji,018h
	text "たアクションエイガのこ"
	defb newline                    ; next row
	text "とはわすれろ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 96B4h. Dialogue text.
text_96b4:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "タップ。コードだ・ベトナムのハノ"
	defb newline                    ; next row
	text "イ。ヒルトン（"
	defb kanji,062h
	text "ベトナムの"
	defb kanji,02ch
	defb kanji,06eh
	defb kanji,02dh
	defb newline                    ; next row
	text "）でよくつかわれたツウシン"
	defb kanji,061h
	text "だ"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "もともとチョウセン"
	defb kanji,03ah
	text "ソウ"
	defb kanji,046h
	text "にシヨ"
	defb newline                    ; next row
	text "ウされていたものだ・トリセツにカ"
	defb newline                    ; next row
	text "イドク"
	defb kanji,060h
	defb kanji,061h
	text "がかかれているはずだ・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 972Ch. Dialogue text.
text_972c:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "テキの"
	defb kanji,076h
	defb kanji,02fh
	text "になってかんがえろ・イ"
	defb newline                    ; next row
	text "ッテンしてそのチイキをシュビする"
	defb newline                    ; next row
	text "テキの"
	defb kanji,022h
	defb kanji,078h
	text "カンやゲームデザイナー"
	defb newline                    ; next row
	text "になったつもりでかんがえろ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,018h
	text "えなかったものが"
	defb kanji,018h
	text "えてくるはず"
	defb newline                    ; next row
	text "だ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9790h. Dialogue text.
text_9790:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ホキュウがカンゼンにできないとい"
	defb newline                    ; next row
	text "うジョウキョウをソウテイしてケイ"
	defb newline                    ; next row
	text "カクをたてろ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 97C2h. Dialogue text.
text_97c2:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ホフクゼンシンをユウコウにつかい"
	defb newline                    ; next row
	text "、フェンスのきれ"
	defb kanji,067h
	text "から"
	defb kanji,03bh
	defb kanji,049h
	text "せよ"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 97F0h. Dialogue text.
text_97f0:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ホフクでトラックなどの"
	defb kanji,007h
	text "にかくれ"
	defb newline                    ; next row
	text "ることもタイセツだ。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9814h. Dialogue text.
text_9814:
	defb 002h                       ; type 2 (fast)
	defb 077h
	defb kanji,062h
	text "むきのトラックには"
	defb kanji,049h
	text "ることがで"
	defb newline                    ; next row
	text "きる。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9833h. Dialogue text that no traced trigger list or table points at. It follows the text before it.
unrefd_9833:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "サーチライトは"
	defb kanji,057h
	text "きをよみとり、タ"
	defb newline                    ; next row
	text "イミングをはかってモノカゲからモ"
	defb newline                    ; next row
	text "ノカゲへすばやくイドウしろ"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 986Eh. Dialogue text.
text_986e:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "テキに"
	defb kanji,056h
	defb kanji,018h
	text "される"
	defb kanji,02fh
	defb kanji,01bh
	text "、そのだいい"
	defb newline                    ; next row
	text "ちはモクシによるもの・だいには"
	defb kanji,006h
	defb newline                    ; next row
	text "によるものだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,006h
	text "はジョウオンにおいてイチビョウ"
	defb newline                    ; next row
	text "カンにおよそ340メートルすすむ"
	defb newline                    ; next row
	text "・かざむきひとつでトホウもないキ"
	defb newline                    ; next row
	text "ョリまでとどいてしまう・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,006h
	text "をたてずにコウドウしろ・"
	defb kanji,006h
	text "をた"
	defb newline                    ; next row
	text "てたらすぐさまオウセンのかまえに"
	defb newline                    ; next row
	text "はいれ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 990Fh. Dialogue text.
text_990f:
	defb 002h                       ; type 2 (fast)
	defb 077h
	defb kanji,041h
	defb kanji,006h
	text "のしそうなゆか、ジメンに"
	defb newline                    ; next row
	text "は"
	defb kanji,013h
	text "をつけろ・いくら"
	defb kanji,006h
	text "キュウシュ"
	defb newline                    ; next row
	text "ウブーツでも"
	defb kanji,041h
	defb kanji,006h
	text "をカンゼンにけす"
	defb newline                    ; next row
	text "ことはできない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そういうところではホフクゼンシン"
	defb newline                    ; next row
	text "ですすめ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 996Eh. Dialogue text.
text_996e:
	defb 002h                       ; type 2 (fast)
	defb 077h
	defb kanji,041h
	defb kanji,006h
	text "をちいさくするにはカカトか"
	defb newline                    ; next row
	text "らセッチし、おやゆびのつけねのと"
	defb newline                    ; next row
	text "ころまでゆっくりと"
	defb kanji,007h
	text "ろしてゆく"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "この"
	defb kanji,060h
	defb kanji,061h
	text "で"
	defb kanji,041h
	defb kanji,006h
	text "をけすことができる"
	defb newline                    ; next row
	text "んだが。。。できんか？"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 99CDh. Dialogue text.
text_99cd:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ショウメンからの"
	defb kanji,03bh
	defb kanji,049h
	text "はフカノウだ"
	defb newline                    ; next row
	text "・ツウフウコウから"
	defb kanji,03bh
	defb kanji,049h
	text "せよ"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 99FAh. Dialogue text.
text_99fa:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ヘリコプターの"
	defb kanji,03ah
	text "とうソクドはだい"
	defb newline                    ; next row
	text "たい250キロ・プロペラきのハン"
	defb newline                    ; next row
	text "ブンのスピードでシカイにとらえら"
	defb newline                    ; next row
	text "れている"
	defb kanji,028h
	defb kanji,069h
	text "がながい・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ヘリコプターのジャクテンはセンカ"
	defb newline                    ; next row
	text "イ"
	defb kanji,046h
	text "だ・タイセイをととのえて、"
	defb kanji,025h
	defb newline                    ; next row
	text "のコウゲキに"
	defb kanji,049h
	text "る"
	defb kanji,03eh
	text "におとせ！"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9A7Bh. Dialogue text.
text_9a7b:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ヘリのインエイを"
	defb kanji,013h
	text "にするな・レー"
	defb newline                    ; next row
	text "ダー"
	defb kanji,02eh
	text "のジツゾウをしんじろ・"
	defb newline                    ; next row
	text "ヘリはきみのズジョウにいるんだ・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9AB8h. Dialogue text.
text_9ab8:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "よう"
	defb kanji,012h
	text "やテキヘイキにかんすること"
	defb newline                    ; next row
	text "はヨウヘイ"
	defb kanji,02eh
	text "がりのジョウホウヤ、"
	defb newline                    ; next row
	text "ジョージ。ケスラーにきいてみろ・"
	defb newline                    ; next row
	text "やつのしらないことはない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,003h
	defb kanji,03eh
	text "、うちで"
	defb kanji,016h
	defb kanji,026h
	text "コモンとしてはた"
	defb newline                    ; next row
	text "らいていたこともある・"
	defb newline                    ; next row
	text "シン"
	defb kanji,06fh
	text "して"
	defb kanji,044h
	text "ジョウブな"
	defb kanji,04fh
	text "だ・"
	defb newline                    ; next row
	text "シュウハスウは140。93だ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ジョウホウリョウはこっちもちだが"
	defb newline                    ; next row
	text "。。。クジラリョウリのみせのこと"
	defb newline                    ; next row
	text "なんかきくなよ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9B71h. Dialogue text.
text_9b71:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "やみの"
	defb kanji,046h
	text "ではシリョクのことはわす"
	defb newline                    ; next row
	text "れろ・はかのあらゆるカンカクをと"
	defb newline                    ; next row
	text "ぎすましテキのソンザイをかんじと"
	defb newline                    ; next row
	text "るんだ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9BB2h. Dialogue text.
text_9bb2:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "デントウのスイッチをさがせ・どこ"
	defb newline                    ; next row
	text "かにあるはずだ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9BD4h. Dialogue text.
text_9bd4:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "やつの"
	defb kanji,041h
	defb kanji,006h
	text "に"
	defb kanji,047h
	defb kanji,002h
	text "しろ・"
	defb kanji,041h
	defb kanji,006h
	text "で"
	defb newline                    ; next row
	text "やつのイチをヨソウしろ・ヘヤもユ"
	defb newline                    ; next row
	text "カのザイシツも4シュルイ、"
	defb kanji,041h
	defb kanji,006h
	text "も"
	defb newline                    ; next row
	text "4シュルイだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "テキがハッポウしたらマズル。ブラ"
	defb newline                    ; next row
	text "ストをねらえ・バーストのさきにや"
	defb newline                    ; next row
	text "つがいる。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9C45h. Dialogue text.
text_9c45:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "WIS、OHIO。。。WISはウ"
	defb newline                    ; next row
	text "ィスコンシンしゅうのショウリャク"
	defb newline                    ; next row
	text "ケイ、OHIOはオハイオしゅう。"
	defb newline                    ; next row
	text "。。？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "どちらもアメリカのしゅうめいだ・"
	defb newline                    ; next row
	text "マルフはアメリカにはいちどもいっ"
	defb newline                    ; next row
	text "たことがないはずだが？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "マスター。ミラーならわかるかもし"
	defb newline                    ; next row
	text "れん。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9CC7h. Dialogue text.
text_9cc7:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "こまったことがあればマクドネル。"
	defb newline                    ; next row
	text "ミラーに"
	defb kanji,07bh
	defb kanji,071h
	text "してみろ・"
	defb newline                    ; next row
	text "もとうちのサバイバル。マスターだ"
	defb newline                    ; next row
	text "・じつにやくにたつ"
	defb kanji,04fh
	text "だ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "アイデアマンでもある・かれにそう"
	defb newline                    ; next row
	text "だんしてみるといい・なにかカイケ"
	defb newline                    ; next row
	text "ツアンをだしてくれるだろう・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "シュウハスウは140。38だ・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9D50h. Dialogue text.
text_9d50:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "おじちゃん、スネークさん？。。"
	defb newline                    ; next row
	text "わたし、キャリー・"
	defb newline                    ; next row
	text "パパはつりにいっちゃったの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,044h
	text "ジョウブ。。。ムセンキ、もっ"
	defb newline                    ; next row
	text "ていったから・"
	defb newline                    ; next row
	text "シュウハスウは140。99。。"
	defb newline                    ; next row
	text "こんどあそびにきてね・バーイ"
	defb end_key                    ; wait for a key, then close the box
; 9DB3h. Dialogue text.
text_9db3:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "SNAKE！アイテムがもえてい"
	defb newline                    ; next row
	text "る！！すべてのソウビヒン、ブキ"
	defb newline                    ; next row
	text "をすてろ！"
	defb kanji,028h
	defb kanji,069h
	text "がないぞ・スペー"
	defb newline                    ; next row
	text "スキーですてるんだ！"
	defb end_key                    ; wait for a key, then close the box
; 9DF2h. Dialogue text.
text_9df2:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "SNAKE！BIG BOSSは"
	defb newline                    ; next row
	text "もはやきみのジョウカンではない"
	defb newline                    ; next row
	text "・ー"
	defb kanji,052h
	text "のキョウジンだ・わかるな"
	defb newline                    ; next row
	text "？シジョウははさむな・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "レイセイになれ・ここできみがま"
	defb newline                    ; next row
	text "けることはできんのだ！そしてわ"
	defb newline                    ; next row
	text "れわれがきみにしてやれることも"
	defb newline                    ; next row
	text "ない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,03fh
	defb kanji,035h
	defb kanji,00ch
	text "がきみにかかっているんだ"
	defb newline                    ; next row
	text "！こううんをいのる"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9E8Ah. Dialogue text.
text_9e8a:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ミノフスキーリュウシのノウドが"
	defb newline                    ; next row
	text "たかいのでレーダーがきかないは"
	defb newline                    ; next row
	text "ずだ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9EB6h. Dialogue text.
text_9eb6:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ジライゲンはジライタンチキをつ"
	defb newline                    ; next row
	text "かえばレーダー"
	defb kanji,02eh
	text "にとうえいされ"
	defb newline                    ; next row
	text "るんだが・カイシュウはホフクで"
	defb newline                    ; next row
	text "できる。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9EF4h. Dialogue text.
text_9ef4:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "おもいきって、ニモツになってみ"
	defb newline                    ; next row
	text "たらどうだ？"
	defb newline                    ; next row
	text "トクイのダンボールで・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "これよりさきはシュウハスウをヘ"
	defb newline                    ; next row
	text "ンコウする・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,025h
	text "のシュウハスウはパッケージの"
	defb newline                    ; next row
	text "ウラのシャシンにのっている・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9F58h. Dialogue text.
text_9f58:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "シュウハスウをヘンコウする・"
	defb newline                    ; next row
	text "シュウハスウはタップコードでお"
	defb newline                    ; next row
	text "くる・カイドクしろ・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; 9F8Ch. Dialogue text.
text_9f8c:
	defb 002h                       ; type 2 (fast)
	defb 077h
	text "ナターシャからもらったブローチは"
	defb newline                    ; next row
	text "おそらくケイジョウキオクゴウキン"
	defb newline                    ; next row
	text "だ・"
	defb newline                    ; next row
	text "ブローチのオンドをかえてみろ・"
	defb end_key                    ; wait for a key, then close the box
; 9FC3h. Dialogue text.
text_9fc3:
	defb 002h                       ; type 2 (fast)
	defb 07ah
	text "FOX HOUNDではどうしてコ"
	defb newline                    ; next row
	text "ードネームに"
	defb kanji,057h
	defb kanji,05ch
	text "の"
	defb kanji,066h
	defb kanji,03eh
	text "をつかうの"
	defb newline                    ; next row
	text "かね？"
	defb kanji,03ah
	defb kanji,02fh
	text "に"
	defb kanji,057h
	defb kanji,05ch
	text "がにあうというの"
	defb newline                    ; next row
	text "は"
	defb kanji,052h
	defb kanji,069h
	text "のおもい"
	defb kanji,02eh
	text "がりだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,021h
	text "にはリカイできんな"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A024h. Dialogue text.
text_a024:
	defb 002h                       ; type 2 (fast)
	defb 07ah
	text "それはデンショばとにクンレンされ"
	defb newline                    ; next row
	text "たモリバトだ・ハトは"
	defb kanji,03fh
	defb kanji,035h
	defb kanji,00ch
	text "になん"
	defb newline                    ; next row
	text "と260シュもいる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ゼンチョウはヤク40センチ、ヨー"
	defb newline                    ; next row
	text "ロッパから"
	defb kanji,050h
	text "アジアにブンプする・"
	defb newline                    ; next row
	text "そのハトはおそらくマルフ"
	defb kanji,054h
	defb kanji,023h
	text "が"
	defb kanji,07bh
	defb newline                    ; next row
	text "れてきたものだろう・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ハトは"
	defb kanji,05ch
	defb kanji,006h
	text "にビンカンでショウシン"
	defb newline                    ; next row
	defb kanji,01ah
	text "だ・ちかづくとケハイでとび"
	defb kanji,076h
	text "っ"
	defb newline                    ; next row
	text "てしまう・そのくせ、ごうつくばり"
	defb newline                    ; next row
	text "の"
	defb kanji,044h
	text "ぐらい・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "シュショクはこくもつ。。。"
	defb newline                    ; next row
	text "そうだ！マメかポテトがあればおび"
	defb newline                    ; next row
	text "きよせられるぞ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わたしは"
	defb kanji,01ch
	text "、ポテトのLサイズをた"
	defb newline                    ; next row
	text "のんだところだ・。。。わるいな・"
	defb newline                    ; next row
	defb kanji,03ah
	defb kanji,02fh
	text "にハンバーガーやさんはないわ"
	defb newline                    ; next row
	text "な？。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A13Fh. Dialogue text.
text_a13f:
	defb 002h                       ; type 2 (fast)
	defb 07ah
	text "きみのハナシだけではなんのタマゴ"
	defb newline                    ; next row
	text "かわからんな・ハチュウルイかチョ"
	defb newline                    ; next row
	text "ウルイのタマゴであることはたしか"
	defb newline                    ; next row
	text "だが。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "あっそうそう、おでんのタマゴはキ"
	defb newline                    ; next row
	text "リクチはしろでなければいけないが"
	defb newline                    ; next row
	text "あじはしみていなければならない・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A1B5h. Dialogue text that no traced trigger list or table points at. It follows the text before it.
unrefd_a1b5:
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A1BDh. Dialogue text that no traced trigger list or table points at. It follows the text before it.
unrefd_a1bd:
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A1C5h. Dialogue text that no traced trigger list or table points at. It follows the text before it.
unrefd_a1c5:
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A1CDh. Dialogue text.
text_a1cd:
	defb 002h                       ; type 2 (fast)
	defb 07ah
	text "それはザンジバー。モリフクロウだ"
	defb newline                    ; next row
	text "よ・フクロウはしってのとうり、ヤ"
	defb newline                    ; next row
	text "コウセイのニクショクチョウで"
	defb kanji,03fh
	defb kanji,035h
	defb newline                    ; next row
	defb kanji,00ch
	text "にやく120シュいる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ザンジバーモリフクロウはゼンチョ"
	defb newline                    ; next row
	text "ウが20センチ、"
	defb kanji,046h
	defb kanji,005h
	text "アジアだけに"
	defb newline                    ; next row
	text "セイソクする・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "タマゴはしろ、2から7ニチカンカ"
	defb newline                    ; next row
	text "クでうみ、ホウランはメスだけがお"
	defb newline                    ; next row
	text "こなう・イデンシカイリョウにより"
	defb newline                    ; next row
	text "スウジツカンでタマゴがかえる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "このフクロウはヤコウセイでしかも"
	defb newline                    ; next row
	text "セイカクにニチボツゴ、なくことか"
	defb newline                    ; next row
	text "らザンジバーランドでは"
	defb kanji,028h
	defb kanji,017h
	text "がわり"
	defb newline                    ; next row
	text "にしているらしい・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "いちど、なにかのリユウでないたフ"
	defb newline                    ; next row
	text "クロウのコエにかんちがいして"
	defb kanji,06bh
	text "を"
	defb newline                    ; next row
	text "ひるとまちがえたことがあるくらい"
	defb newline                    ; next row
	text "だ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A2FDh. Dialogue text.
text_a2fd:
	defb 002h                       ; type 2 (fast)
	defb 07ah
	text "おそらくボアのイッシュだろう・ヤ"
	defb newline                    ; next row
	text "コウセイでセイシツはおとなしい・"
	defb newline                    ; next row
	text "だがヘビはおおぐらいだからな・な"
	defb newline                    ; next row
	text "んでもたべるぞ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "とくにレーションなんかはコウブツ"
	defb newline                    ; next row
	text "だろうな・はやくすてた"
	defb kanji,060h
	text "がいい・"
	defb newline                    ; next row
	text "スペース。キーですてるんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ヘビがタマゴのカラのところに"
	defb kanji,070h
	text "た"
	defb newline                    ; next row
	defb kanji,028h
	text "にすてろ・。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A38Eh. Dialogue text.
text_a38e:
	defb 002h                       ; type 2 (fast)
	defb 07ah
	text "それは、モウドクをもつといわれる"
	defb newline                    ; next row
	text "ザンジバーハムスターじゃないかな"
	defb newline                    ; next row
	text "ネズミは"
	defb kanji,03fh
	defb kanji,035h
	defb kanji,00ch
	text "に1183シュ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "その"
	defb kanji,046h
	text "でハムスターはゲッシルイ、"
	defb newline                    ; next row
	text "ネズミカにぞくし、タイチョウ25"
	defb newline                    ; next row
	text "から28センチ、"
	defb kanji,036h
	text "ヨーロッパから"
	defb newline                    ; next row
	text "シベリア、イラクにすんでいる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そのヘンシュはハムスターのイエネ"
	defb newline                    ; next row
	text "ズミ"
	defb kanji,008h
	text "したものだろう・イエネズミ"
	defb newline                    ; next row
	text "はケイカイ"
	defb kanji,031h
	text "がつよく、"
	defb kanji,052h
	defb kanji,03eh
	text "ではス"
	defb newline                    ; next row
	text "からでることはない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。シュショクはチーズ・"
	defb newline                    ; next row
	text "そうだ！？チーズだ・チーズがあれ"
	defb newline                    ; next row
	text "ばおびき"
	defb kanji,030h
	text "せるぞ！！"
	defb newline                    ; next row
	text "チーズをもっとらんか？？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ザンネンだ・わたしは"
	defb kanji,01ch
	text "、タクハイ"
	defb newline                    ; next row
	text "ビンのピザを"
	defb kanji,047h
	defb kanji,05dh
	text "したところだ・"
	defb newline                    ; next row
	text "すまん。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; A4B3h. Dialogue text.
text_a4b3:
	defb 002h                       ; type 2 (fast)
	defb 07dh
	text "メニャー ザビート マルフ・"
	defb newline                    ; next row
	text "シュトー ナム ジェラーチ？ムィ"
	defb newline                    ; next row
	text "ハチーム ミーラ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ムィ イスラルニャー エム"
	defb newline                    ; next row
	text "スボィ ドルト・ナジョー "
	defb newline                    ; next row
	text "ユースィ、シュトー アン"
	defb newline                    ; next row
	text "イリジョート・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "モィ タヴァーリシィ。。。"
	defb end_key                    ; wait for a key, then close the box
; A51Eh. Dialogue text.
text_a51e:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "。。。なんのことだ？。。。"
	defb newline                    ; next row
	text "さっぱりわからん・ペトロヴィッチ"
	defb newline                    ; next row
	text "にきいてみようか"
	defb end_key                    ; wait for a key, then close the box
; A548h. Dialogue text.
text_a548:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "おう、わかってくれたか。。。"
	defb newline                    ; next row
	text "タップ。コードの"
	defb kanji,002h
	defb kanji,063h
	text "を"
	defb end_key                    ; wait for a key, then close the box
; A567h. Dialogue text.
text_a567:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "？"
	defb end_key                    ; wait for a key, then close the box
; A572h. Dialogue text.
text_a572:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "ひしぶりだな、"
	defb newline                    ; next row
	text "SOLID SNAKE！"
	defb end_key                    ; wait for a key, then close the box
; A589h. Dialogue text.
text_a589:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ペトロビッチ"
	defb kanji,054h
	defb kanji,023h
	text "？"
	defb newline                    ; next row
	text "。。。どうして！"
	defb end_key                    ; wait for a key, then close the box
; A5A0h. Dialogue text.
text_a5a0:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "マルフとわしはプラハの"
	defb kanji,00fh
	defb kanji,00bh
	text "でよく"
	defb newline                    ; next row
	defb kanji,00bh
	text "っていた・ことばこそ"
	defb kanji,07dh
	text "じないが"
	defb newline                    ; next row
	text "いっしゅの"
	defb kanji,00fh
	defb kanji,01ah
	text "なかまじゃった・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わしもマルフといっしょにアメリカ"
	defb newline                    ; next row
	text "ホウモンのさい、ここの"
	defb kanji,07bh
	defb kanji,046h
	text "につか"
	defb newline                    ; next row
	text "まったのじゃ・"
	defb end_key                    ; wait for a key, then close the box
; A606h. Dialogue text.
text_a606:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "は？"
	defb end_key                    ; wait for a key, then close the box
; A612h. Dialogue text.
text_a612:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "かれはすうじつ"
	defb kanji,03eh
	text "、ここからタワー"
	defb newline                    ; next row
	text "ビルにうつされた・ここから"
	defb kanji,062h
	text "にす"
	defb newline                    ; next row
	text "うキロのところにあるたかいビルじ"
	defb newline                    ; next row
	text "ゃ"
	defb end_key                    ; wait for a key, then close the box
; A64Bh. Dialogue text.
text_a64b:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "くそっ、またておくれかっ！"
	defb newline                    ; next row
	text "マルフはタワービル。。。"
	defb end_key                    ; wait for a key, then close the box
; A668h. Dialogue text.
text_a668:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "SNAKE、わしがいかされている"
	defb newline                    ; next row
	text "ケントウがつくか？"
	defb end_key                    ; wait for a key, then close the box
; A685h. Dialogue text.
text_a685:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "。。。あんたがヒツヨウだからだ・"
	defb newline                    ; next row
	text "。。。すると？？"
	defb end_key                    ; wait for a key, then close the box
; A6A1h. Dialogue text.
text_a6a1:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "そう。。。METAL GEARじ"
	defb newline                    ; next row
	text "ゃよ・SNAKE・"
	defb newline                    ; next row
	text "あるのじゃ、あれが。。。ここに・"
	defb newline                    ; next row
	defb wait_key                   ; wait for a key, clear the box, continue
	text "あたらしいMETAL GEARは"
	defb newline                    ; next row
	text "すでにカンセイしておる・3"
	defb kanji,053h
	defb kanji,03eh
	text "、"
	defb newline                    ; next row
	text "あんたがハカイしたのはたんなるシ"
	defb newline                    ; next row
	text "サクヒン。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,01ch
	text "では、あのスウバイものパワーを"
	defb newline                    ; next row
	text "ひめたカイリョウタイプが"
	defb kanji,01fh
	text "られ、"
	defb newline                    ; next row
	text "さらにそのケイリョウ"
	defb kanji,008h
	text "タイプのリ"
	defb newline                    ; next row
	text "ョウサンもすすめられている・"
	defb end_key                    ; wait for a key, then close the box
; A752h. Dialogue text.
text_a752:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "すると、あのハイキ"
	defb kanji,06fh
	text "カクチョゾウ"
	defb newline                    ; next row
	text "コシュウゲキはMETAL GEA"
	defb newline                    ; next row
	text "Rが。。。"
	defb end_key                    ; wait for a key, then close the box
; A77Dh. Dialogue text.
text_a77d:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "その"
	defb kanji,07dh
	text "り・METAL GEARは"
	defb newline                    ; next row
	text "カクトウサイホコウセンシャじゃ・"
	defb newline                    ; next row
	text "こいつのジツリョクはカクをトウサ"
	defb newline                    ; next row
	text "イしてはじめてハッキされる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ザンジバーランドは"
	defb kanji,035h
	defb kanji,00ch
	text "でユイイツ"
	defb newline                    ; next row
	text "カクをテに"
	defb kanji,049h
	text "れた・その"
	defb kanji,02eh
	text "、ダイタ"
	defb newline                    ; next row
	text "イエネルギーであるOILIXを"
	defb newline                    ; next row
	text "わがものにしようとしている・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "SNAKE。。。ここまで"
	defb kanji,019h
	text "えば、"
	defb newline                    ; next row
	text "こいつらのクロマクが"
	defb kanji,018h
	text "えてきたじ"
	defb newline                    ; next row
	text "ゃろう？"
	defb end_key                    ; wait for a key, then close the box
; A830h. Dialogue text.
text_a830:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "BIG。。。BOSS？？"
	defb end_key                    ; wait for a key, then close the box
; A83Fh. Dialogue text.
text_a83f:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "やつじゃ！やつはMETAL GE"
	defb newline                    ; next row
	text "ARとOILIXで"
	defb kanji,035h
	defb kanji,00ch
	text "をにぎろう"
	defb newline                    ; next row
	text "とたくらんどる・やつらにわたして"
	defb newline                    ; next row
	text "はならん！OILIXを・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "カガクは"
	defb kanji,052h
	text "ごろしのためだけにある"
	defb newline                    ; next row
	text "のではない・マルフはイシはつよい"
	defb newline                    ; next row
	text "がシンゾウがよわい・いそいでくれ"
	defb newline                    ; next row
	text "っ！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "やつらのゴウモンにいつまでたえら"
	defb newline                    ; next row
	text "れるかわからん"
	defb end_key                    ; wait for a key, then close the box
; A8D3h. Dialogue text.
text_a8d3:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ヤクヒンをつかわれるとヤッカイだ"
	defb newline                    ; next row
	text "な"
	defb end_key                    ; wait for a key, then close the box
; A8E8h. Dialogue text.
text_a8e8:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "マルフはわたしと"
	defb kanji,059h
	text "じ、コガタムセ"
	defb newline                    ; next row
	text "ンキを"
	defb kanji,043h
	defb kanji,04eh
	text "にもっているはずだ・"
	defb kanji,059h
	defb newline                    ; next row
	text "コウしていたSTBの"
	defb kanji,051h
	text "エージェン"
	defb newline                    ; next row
	text "トがわたしてくれたものじゃ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "シュウハスウがわかればフツウのム"
	defb newline                    ; next row
	text "センキで"
	defb kanji,07bh
	defb kanji,071h
	text "できる"
	defb end_key                    ; wait for a key, then close the box
; A94Eh. Dialogue text.
text_a94e:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ペトロビッチ、"
	defb newline                    ; next row
	text "あんたはどうする？"
	defb end_key                    ; wait for a key, then close the box
; A962h. Dialogue text.
text_a962:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "きみとわしをへだてるカベはチョバ"
	defb newline                    ; next row
	text "ムプレートじゃ・バクハはフカノウ"
	defb newline                    ; next row
	text "じゃ・わしはほっといて、マルフを"
	defb newline                    ; next row
	text "たすけてくれ・SNAKE"
	defb end_key                    ; wait for a key, then close the box
; A9A4h. Dialogue text.
text_a9a4:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "わかった・あとでむかえにくる"
	defb end_key                    ; wait for a key, then close the box
; A9B5h. Dialogue text.
text_a9b5:
	defb 003h                       ; type 3 (slow)
	defb 07eh
	text "SNAKE？"
	defb end_key                    ; wait for a key, then close the box
; A9BEh. Dialogue text.
text_a9be:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "むすめのエレンがきみのファンでね"
	defb newline                    ; next row
	text "・なかなかケッコンせん・こまった"
	defb newline                    ; next row
	text "もんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。それからわしのユウジンでヨ"
	defb newline                    ; next row
	text "ゼフ。ノルデンという"
	defb kanji,057h
	defb kanji,05ch
	defb kanji,00fh
	defb kanji,01ah
	text "がこ"
	defb newline                    ; next row
	text "の"
	defb kanji,045h
	defb kanji,060h
	text "にすんでいるのじゃ・シュウ"
	defb newline                    ; next row
	text "ハスウ140。40ではなせる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,057h
	defb kanji,05ch
	text "にかんすることなら"
	defb kanji,074h
	text "になって"
	defb newline                    ; next row
	text "くれるじゃろう。。。"
	defb end_key                    ; wait for a key, then close the box
; AA4Fh. Dialogue text.
text_aa4f:
	defb 002h                       ; type 2 (fast)
	defb 076h
	defb kanji,044h
	text "ジョウブだ・むすめのケッコンシ"
	defb newline                    ; next row
	text "キには"
	defb kanji,069h
	text "に"
	defb kanji,01bh
	text "うようにむかえにくる"
	defb newline                    ; next row
	defb end_key                    ; wait for a key, then close the box
; AA77h. Dialogue text.
text_aa77:
	defb 003h                       ; type 3 (slow)
	defb 07eh
	text "ありがとう・SNAKE。。。"
	defb end_key                    ; wait for a key, then close the box
; AA88h. Dialogue text.
text_aa88:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "マルフはチェコごとスロバキアごし"
	defb newline                    ; next row
	text "かはなせん・それにケイカイ"
	defb kanji,031h
	text "がつ"
	defb newline                    ; next row
	text "よいタイプ、こんなジョウキョウで"
	defb newline                    ; next row
	text "はなおさらじゃ"
	defb end_key                    ; wait for a key, then close the box
; AAC6h. Dialogue text.
text_aac6:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "あんたは、ペトロビッチ？"
	defb end_key                    ; wait for a key, then close the box
; AAD5h. Dialogue text.
text_aad5:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "わしはロシアごとえいごしかはなせ"
	defb newline                    ; next row
	text "ん。。。"
	defb newline                    ; next row
	text "そうじゃ！"
	defb newline                    ; next row
	text "ナターシャならはなせる"
	defb end_key                    ; wait for a key, then close the box
; AAFFh. Dialogue text.
text_aaff:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "ナターシャ？"
	defb newline                    ; next row
	text "。。。あんたらをゴエイしてきたS"
	defb newline                    ; next row
	text "TBの"
	defb kanji,051h
	text "か？"
	defb end_key                    ; wait for a key, then close the box
; AB21h. Dialogue text.
text_ab21:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "カノジョならコトバもわかるし、マ"
	defb newline                    ; next row
	text "ルフも"
	defb kanji,013h
	text "をゆるしているはず"
	defb end_key                    ; wait for a key, then close the box
; AB43h. Dialogue text.
text_ab43:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ぶじなのか？その"
	defb kanji,051h
	defb end_key                    ; wait for a key, then close the box
; AB50h. Dialogue text.
text_ab50:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	defb kanji,044h
	text "じょうぶ、ナターシャはふつうの"
	defb newline                    ; next row
	defb kanji,051h
	text "ではない・プロのエージェントじ"
	defb newline                    ; next row
	text "ゃ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わしらがつかまった"
	defb kanji,028h
	text "、かのじょだ"
	defb newline                    ; next row
	text "けはなんとかテキのユニフォームを"
	defb newline                    ; next row
	text "ぬすんでにげることができたんじゃ"
	defb newline                    ; next row
	text "・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "きっとキカイをうかがってこのザン"
	defb newline                    ; next row
	text "ジバーランドのどこかにセンプクし"
	defb newline                    ; next row
	text "ているはずじゃ・"
	defb end_key                    ; wait for a key, then close the box
; ABDAh. Dialogue text.
text_abda:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "カノジョもムセンキを？"
	defb end_key                    ; wait for a key, then close the box
; ABE8h. Dialogue text.
text_abe8:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "いや、つかまった"
	defb kanji,028h
	text "に"
	defb kanji,032h
	text "っさきにう"
	defb newline                    ; next row
	text "ばわれた。。。わかるのはかのじょ"
	defb newline                    ; next row
	text "もテキのユニホームをきていること"
	defb newline                    ; next row
	text "だけじゃ"
	defb end_key                    ; wait for a key, then close the box
; AC24h. Dialogue text.
text_ac24:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "てがかりはなしか。。。"
	defb end_key                    ; wait for a key, then close the box
; AC32h. Dialogue text.
text_ac32:
	defb 003h                       ; type 3 (slow)
	defb 07eh
	text "てがかりはかのじょが"
	defb kanji,051h
	text "ということ"
	defb newline                    ; next row
	text "じゃ・たとえテキのカッコウをして"
	defb newline                    ; next row
	text "いようとも。。。このヨウサイに"
	defb kanji,051h
	defb newline                    ; next row
	defb kanji,012h
	defb kanji,023h
	text "はいないからの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "それがてがかりじゃ"
	defb end_key                    ; wait for a key, then close the box
; AC80h. Dialogue text.
text_ac80:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "ナターシャは"
	defb kanji,051h
	text "じゃ・"
	defb kanji,051h
	text "しかいけな"
	defb newline                    ; next row
	text "い"
	defb kanji,02fh
	defb kanji,02dh
	text "でまちぶせてはどうじゃ？"
	defb newline                    ; next row
	text "たとえば"
	defb kanji,051h
	defb kanji,03dh
	text "トイレとか。。。"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; ACC0h. Dialogue text that no traced trigger list or table points at. It follows the text before it.
unrefd_acc0:
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; ACC8h. Dialogue text.
text_acc8:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "SNAKE、マルフはまだみつから"
	defb newline                    ; next row
	text "んか？。。。きっとせめられている"
	defb newline                    ; next row
	text "にちがいない・はやくたすけてやっ"
	defb newline                    ; next row
	text "てくれ・。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; AD09h. Dialogue text.
text_ad09:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "BLACK COLORか。。"
	defb newline                    ; next row
	text "2"
	defb kanji,053h
	text "ぐれぇ"
	defb kanji,03eh
	text "からこの"
	defb kanji,035h
	defb kanji,00ch
	text "で"
	defb kanji,06dh
	defb kanji,066h
	text "に"
	defb newline                    ; next row
	text "なってきたやつだ・"
	defb kanji,003h
	defb kanji,03eh
	text "のケイレキ"
	defb newline                    ; next row
	text "はわからねぇ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "NASAのタイチキュウ"
	defb kanji,00dh
	text "カンキ"
	defb newline                    ; next row
	text "ョウトクシュブタイ"
	defb kanji,030h
	defb kanji,033h
	text "のハイテ"
	defb newline                    ; next row
	text "クニンジャだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "フライング。スターとスピーディー"
	defb newline                    ; next row
	text "なコウゲキを"
	defb kanji,04dh
	defb kanji,002h
	text "としている"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "いいな、やつはオレたちみてぇな"
	defb newline                    ; next row
	text "プロの"
	defb kanji,03ah
	text "ソウやじゃねぇ、エリート"
	defb newline                    ; next row
	text "のうちゅうやさんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "だからかえってシマツがわりい・"
	defb newline                    ; next row
	text "プロの"
	defb kanji,057h
	text "きはヨソクできるがよ、ア"
	defb newline                    ; next row
	text "マチュアの"
	defb kanji,057h
	text "きはそうはいかねぇ"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "SNAKE、まずはあんたのおてな"
	defb newline                    ; next row
	text "みハイケンといくか。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "キタイしてるぜ、"
	defb newline                    ; next row
	text "ローンレンジャー。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; AE2Fh. Dialogue text.
text_ae2f:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "RUNNING MANか。。"
	defb newline                    ; next row
	text "もとバルセロナ。オリンピックのタ"
	defb newline                    ; next row
	text "ンキョリランナーだ・100メート"
	defb newline                    ; next row
	text "ルを9、69ビョウではしる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ドーピングでリクジョウキョウカイ"
	defb newline                    ; next row
	text "からツイホウされ、ヨーロッパのテ"
	defb newline                    ; next row
	text "ロリズムにサンカした・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "とてもあんたの"
	defb kanji,041h
	text "ではおいつけね"
	defb newline                    ; next row
	text "ぇぜ・まさにチータとヘビだ・こい"
	defb newline                    ; next row
	text "つをやるにはトラップをしかけてお"
	defb newline                    ; next row
	text "いこむしかねぇ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "やつのコース"
	defb kanji,02eh
	text "にしかければ"
	defb kanji,018h
	text "こみ"
	defb newline                    ; next row
	text "はある・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。ただし、ガスがまわる"
	defb kanji,03eh
	text "にな"
	defb newline                    ; next row
	text "・"
	defb kanji,044h
	defb kanji,026h
	text "なのはよ、やつの"
	defb kanji,041h
	text "のはや"
	defb newline                    ; next row
	text "さをぎゃくにりようするんだ"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; AF2Eh. Dialogue text.
text_af2e:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "HIND。Dか。。。"
	defb newline                    ; next row
	text "この"
	defb kanji,066h
	defb kanji,03eh
	text "をきいただけでだいの"
	defb kanji,04fh
	text "た"
	defb newline                    ; next row
	text "ちがキモをひやす・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "へへ。。セキサイジュウリョウ1マ"
	defb newline                    ; next row
	text "ン2センキロ、サイコウジソク25"
	defb newline                    ; next row
	text "0キロ、サイコウコウド4500メ"
	defb newline                    ; next row
	text "ートル・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ミサイル、バルカンホウをそなえ、"
	defb newline                    ; next row
	text "チタニウムソウコウバンでまもられ"
	defb newline                    ; next row
	text "た"
	defb kanji,01eh
	text "のかい"
	defb kanji,05ch
	text "・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "コウドからのショウシャをされたら"
	defb newline                    ; next row
	text "ひとたまりもねぇ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,030h
	defb kanji,00bh
	text "えばサイゴ、かち"
	defb kanji,067h
	text "なんぞねぇ"
	defb newline                    ; next row
	text "。。。と"
	defb kanji,019h
	text "いてぇところだが、タイ"
	defb newline                    ; next row
	text "クウミサイルのトウジョウでジジョ"
	defb newline                    ; next row
	text "ウはかわってきた・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "タイクウミサイルがあれば、このカ"
	defb newline                    ; next row
	text "イチョウをおとすことができるぜ"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; B042h. Dialogue text.
text_b042:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "RED BLASTERか。"
	defb newline                    ; next row
	text "あかいバクハマとしてしられるソ"
	defb newline                    ; next row
	text "ビエトのルムンバ"
	defb kanji,044h
	defb kanji,00fh
	defb kanji,030h
	text "のアンサ"
	defb newline                    ; next row
	text "ツ"
	defb kanji,03ch
	defb kanji,06ah
	text "エリートだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "やつのてはブービートラップをは"
	defb newline                    ; next row
	text "りめぐらし、あいてのあしどめを"
	defb newline                    ; next row
	text "しておいてからトクイのグレネー"
	defb newline                    ; next row
	text "ド。ランチャーでとどめをさす・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "SNAKE、グレネードにはグレ"
	defb newline                    ; next row
	text "ネードでオウタイしろ！やつもま"
	defb newline                    ; next row
	text "た、なにかのショウヘキに"
	defb kanji,033h
	text "をか"
	defb newline                    ; next row
	text "くしているはず・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "グレネードならそんな"
	defb kanji,02dh
	text "でもコウ"
	defb newline                    ; next row
	text "ゲキできるぜ・。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; B11Bh. Dialogue text.
text_b11b:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "ULTRABOXか。。。"
	defb newline                    ; next row
	text "SAS、GSG9、UDT"
	defb kanji,030h
	defb kanji,003h
	defb kanji,01ah
	text "で"
	defb newline                    ; next row
	text "コンセイされたミッシツ"
	defb kanji,03ch
	defb kanji,06ah
	text "のアン"
	defb newline                    ; next row
	text "サツブタイだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "どいつも"
	defb kanji,03ah
	text "ソウのプロだ・やつらは"
	defb newline                    ; next row
	text "まばたきひとつせずに"
	defb kanji,052h
	text "をころす・"
	defb newline                    ; next row
	defb kanji,059h
	defb kanji,028h
	text "にあいてにしてはふりだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ー"
	defb kanji,052h
	text "ずつ、かたずけるのがベストだ"
	defb newline                    ; next row
	text "ぜ。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; B1A9h. Dialogue text.
text_b1a9:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "PREDATORか。。。"
	defb newline                    ; next row
	text "もとレックス。コマンド"
	defb kanji,030h
	defb kanji,033h
	text "のハン"
	defb newline                    ; next row
	text "ターだ・ジャングルでのゲリラ"
	defb kanji,03ah
	text "を"
	defb newline                    ; next row
	text "もっとも"
	defb kanji,04dh
	defb kanji,002h
	text "としている・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ジャングルでのやつは"
	defb kanji,052h
	defb kanji,069h
	text "ばなれし"
	defb newline                    ; next row
	text "ている・ベトナムの"
	defb kanji,050h
	text "イエメンでは"
	defb newline                    ; next row
	text "たったー"
	defb kanji,052h
	text "で2コ"
	defb kanji,046h
	text "タイをゼンメツ"
	defb newline                    ; next row
	text "させたといわれてる・OVER"
	defb end_key                    ; wait for a key, then close the box
; B233h. Dialogue text.
text_b233:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "NIGHT SIGHT？"
	defb newline                    ; next row
	text "SNAKE、"
	defb kanji,01ch
	text "NIGHT SI"
	defb newline                    ; next row
	text "GHTといったか？！おそろしい"
	defb newline                    ; next row
	text "やつをテキにまわしちまったな・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "NIGHT SIGHTは"
	defb kanji,062h
	text "ベ"
	defb newline                    ; next row
	text "トナムでグリーンベレー"
	defb kanji,003h
	defb kanji,02eh
	text "にジャ"
	defb newline                    ; next row
	text "ングル"
	defb kanji,03ah
	text "にたけたといわれるデンセ"
	defb newline                    ; next row
	text "ツのゲリラブタイウィスパーズ"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "の"
	defb kanji,038h
	text "きのこりだ・サイシンのカモフ"
	defb newline                    ; next row
	text "ラージュスーツをまとい、ステルス"
	defb newline                    ; next row
	text "・やつのすがたを"
	defb kanji,067h
	text "にしたのはひと"
	defb newline                    ; next row
	text "にぎりしかいねぇ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "このオレでさえみたことがねぇんだ"
	defb newline                    ; next row
	text "！これがすがたなきアンサツ"
	defb kanji,01ah
	text "とい"
	defb newline                    ; next row
	text "われるゆえんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "SNAKE、あんたのコウウンもこ"
	defb newline                    ; next row
	text "のあたりでおわりかな"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; B346h. Dialogue text.
text_b346:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "GREY FOX。。。"
	defb newline                    ; next row
	defb kanji,072h
	defb kanji,066h
	text "、フランク。イェーガー・もと"
	defb newline                    ; next row
	text "FOX HOUND"
	defb kanji,030h
	defb kanji,033h
	text "・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "BIG BOSS"
	defb kanji,028h
	text "だいのFOXの"
	defb newline                    ; next row
	text "ショウゴウをもつさいごの"
	defb kanji,04fh
	text "・"
	defb newline                    ; next row
	text "クンショウ5カイ。。。"
	defb end_key                    ; wait for a key, then close the box
; B3A4h. Dialogue text.
text_b3a4:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "わかっている。。。やつのユウシュ"
	defb newline                    ; next row
	text "ウさは・やつのことはコウハイであ"
	defb newline                    ; next row
	text "るオレがいちばんよくしっている"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,040h
	text "ったものはかならずのがさないレ"
	defb newline                    ; next row
	text "イセイチンチャクなハンターだ・タ"
	defb newline                    ; next row
	text "イインたちのだれもがそんけいし、"
	defb newline                    ; next row
	text "したっていた。。。"
	defb end_key                    ; wait for a key, then close the box
; B416h. Dialogue text.
text_b416:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "そうだったな・SNAKE。。。じ"
	defb newline                    ; next row
	text "ゃ、やつのカコはどうだ？なにかの"
	defb newline                    ; next row
	text "たしにはなるだろうて。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "10"
	defb kanji,053h
	defb kanji,03eh
	text "、やつはこの"
	defb kanji,035h
	defb kanji,00ch
	text "でハン"
	defb newline                    ; next row
	text "ターとよばれていた・イェーガー"
	defb newline                    ; next row
	text "はドイツごでハンターという"
	defb kanji,002h
	defb kanji,063h
	text "ら"
	defb newline                    ; next row
	text "しい・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そのころ、やつは"
	defb kanji,04ah
	text "がわの"
	defb kanji,051h
	text "とカン"
	defb newline                    ; next row
	text "ケイがあった・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "やつは"
	defb kanji,051h
	text "の"
	defb kanji,036h
	text "がわへボウメイ、オー"
	defb newline                    ; next row
	text "バー。ザ。フェンスをこころみたが"
	defb newline                    ; next row
	text "けっきょくシッパイにおわった・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,036h
	text "がわは"
	defb kanji,051h
	text "にキョウミをしめさなか"
	defb newline                    ; next row
	text "ったらしい・やつはそのことで"
	defb kanji,036h
	text "が"
	defb newline                    ; next row
	text "わの"
	defb kanji,02eh
	text "そう"
	defb kanji,05bh
	defb kanji,07bh
	defb kanji,046h
	text "をうらんでいたら"
	defb newline                    ; next row
	text "しい"
	defb end_key                    ; wait for a key, then close the box
; B50Fh. Dialogue text.
text_b50f:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "その"
	defb kanji,051h
	text "の"
	defb kanji,066h
	text "は？！"
	defb end_key                    ; wait for a key, then close the box
; B51Ch. Dialogue text.
text_b51c:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "オリンピックのスケートセンシュだ"
	defb newline                    ; next row
	text "った・ナターシャ。マルコヴァとい"
	defb newline                    ; next row
	text "う。。。ぞくっとするくらい、いい"
	defb newline                    ; next row
	defb kanji,051h
	text "だったぜ"
	defb end_key                    ; wait for a key, then close the box
; B558h. Dialogue text.
text_b558:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ナ、ナターシャ"
	defb newline                    ; next row
	text "。。。マルコ。ヴァ！"
	defb end_key                    ; wait for a key, then close the box
; B56Dh. Dialogue text.
text_b56d:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "SNAKE！もし、おまえがこのF"
	defb newline                    ; next row
	text "OXにかてたら。。オレはSOLI"
	defb newline                    ; next row
	text "D SNAKEを"
	defb kanji,035h
	defb kanji,00ch
	text "ーのヨウヘイ"
	defb newline                    ; next row
	text "だとセンデンしてやろう！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; B5B9h. Dialogue text.
text_b5b9:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "BIG BOSS。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ウイリアム。モーガンとならぶデン"
	defb newline                    ; next row
	text "セツ"
	defb kanji,048h
	defb kanji,016h
	defb kanji,052h
	text "・かれのソンザイはヨウ"
	defb newline                    ; next row
	defb kanji,012h
	text "たちの"
	defb kanji,069h
	text "でシンワと"
	defb kanji,008h
	text "している"
	defb end_key                    ; wait for a key, then close the box
; B5FFh. Dialogue text.
text_b5ff:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "そんなことはいい！やつのサイシン"
	defb newline                    ; next row
	text "のジョウホウがしりたい"
	defb end_key                    ; wait for a key, then close the box
; B61Eh. Dialogue text.
text_b61e:
	defb 002h                       ; type 2 (fast)
	defb 07bh
	text "わかった。。だがこれはたんなるう"
	defb newline                    ; next row
	text "わさだぜ、いいか・3"
	defb kanji,053h
	defb kanji,03eh
	text "のOUT"
	defb newline                    ; next row
	text "ER HEAVENカンラクでかれ"
	defb newline                    ; next row
	text "はヒン"
	defb kanji,024h
	text "のジュウショウをおった"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "リョウテ、リョウアシ、"
	defb kanji,004h
	defb kanji,067h
	text "、"
	defb kanji,004h
	text "み"
	defb newline                    ; next row
	text "みをうしないながらも、やつはかろ"
	defb newline                    ; next row
	text "うじて。。。"
	defb kanji,038h
	text "きていた・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そんなおり、"
	defb kanji,04ah
	text "がわのボウクンが"
	defb kanji,05ch
	defb newline                    ; next row
	defb kanji,043h
	text "と"
	defb kanji,008h
	text "したヤツに"
	defb kanji,067h
	text "をつけた・やつ"
	defb newline                    ; next row
	text "の"
	defb kanji,016h
	defb kanji,052h
	text "としてのサイノウがミリョク"
	defb newline                    ; next row
	text "だったのだろうよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "やつらはペトロビッチ。マッドナー"
	defb newline                    ; next row
	text "のSNATCHERケイカクを"
	defb newline                    ; next row
	text "いそがせ、かれをそのジッケンバイ"
	defb newline                    ; next row
	text "タイとしてえらんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "サイバネティックス。オーガズムと"
	defb newline                    ; next row
	text "かいうジッケンらしい・つまりかれ"
	defb newline                    ; next row
	text "は"
	defb kanji,052h
	text "であって"
	defb kanji,052h
	text "でない・しんじられ"
	defb newline                    ; next row
	text "ねぇがな。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "これが"
	defb kanji,072h
	defb kanji,075h
	text "だとすりゃ、SNAKE"
	defb newline                    ; next row
	text "、おまえにかち"
	defb kanji,067h
	text "はねえぞ！やつに"
	defb newline                    ; next row
	text "はどんなトクシュギジュツも"
	defb kanji,07dh
	defb kanji,06fh
	text "し"
	defb newline                    ; next row
	text "ねえ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "SNAKE。。。あきらめろ。。。"
	defb newline                    ; next row
	text "かてねぇぜ、やつには・"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; B7B6h. Dialogue text.
text_b7b6:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "メニャー ザヴート ナターシャ"
	defb end_key                    ; wait for a key, then close the box
; B7C8h. Dialogue text.
text_b7c8:
	defb 002h                       ; type 2 (fast)
	defb 07dh
	text "メニャー ザヴィート マルフ"
	defb end_key                    ; wait for a key, then close the box
; B7D9h. Dialogue text.
text_b7d9:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "マルフ！カク ヴィ セジャー"
	defb newline                    ; next row
	text "シューフスト ヴェチェ？"
	defb end_key                    ; wait for a key, then close the box
; B7F7h. Dialogue text.
text_b7f7:
	defb 002h                       ; type 2 (fast)
	defb 07dh
	text "スパシーバ、ハラショウ モイ "
	defb newline                    ; next row
	text "タバーリシィ、ナターシャ アナ "
	defb newline                    ; next row
	text "セゴドニャ アソベンナ"
	defb newline                    ; next row
	text "クラシーヴァ？"
	defb end_key                    ; wait for a key, then close the box
; B82Eh. Dialogue text.
text_b82e:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "スカジィーチェ、パジャルイスタ、"
	defb newline                    ; next row
	text "マルフ？"
	defb end_key                    ; wait for a key, then close the box
; B846h. Dialogue text.
text_b846:
	defb 002h                       ; type 2 (fast)
	defb 07dh
	text "タワーヴィル、クレブスキュール"
	defb newline                    ; next row
	text "ムコヴァ シュシュノワ "
	defb newline                    ; next row
	text "シリバシュ イケタニ"
	defb end_key                    ; wait for a key, then close the box
; B870h. Dialogue text.
text_b870:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "ムエェ ナーダ"
	defb newline                    ; next row
	text "ナダズシ イアチ"
	defb end_key                    ; wait for a key, then close the box
; B883h. Dialogue text.
text_b883:
	defb 002h                       ; type 2 (fast)
	defb 07dh
	text "ヤ エム オダガダーレン"
	defb newline                    ; next row
	text "シアシアーダ"
	defb end_key                    ; wait for a key, then close the box
; B899h. Dialogue text.
text_b899:
	defb 002h                       ; type 2 (fast)
	defb 0deh
	text "SNAKE！そこは"
	defb kanji,011h
	text "ないぞ！"
	defb newline                    ; next row
	text "ジライゲンだ"
	defb end_key                    ; wait for a key, then close the box
; B8B2h. Dialogue text.
text_b8b2:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "あんたは？"
	defb end_key                    ; wait for a key, then close the box
; B8BAh. Dialogue text.
text_b8ba:
	defb 0deh
	text "ファンのー"
	defb kanji,052h
	text "さ・"
	defb newline                    ; next row
	text "。。。うまくやれよ"
	defb end_key                    ; wait for a key, then close the box
; B8CFh. Dialogue text.
text_b8cf:
	defb 0deh
	text "カード9はプレデターがもってい"
	defb newline                    ; next row
	text "たはずだ！"
	defb end_key                    ; wait for a key, then close the box
; B8E6h. Dialogue text.
text_b8e6:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "カード8じゃないのか？ヤツはカ"
	defb newline                    ; next row
	text "ード8をもっていたぞ・"
	defb end_key                    ; wait for a key, then close the box
; B904h. Dialogue text.
text_b904:
	defb 0deh
	text "いや、カード8と9のリョウホウ"
	defb newline                    ; next row
	text "をカンリしていたはずだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "おそらくおとしたにちがいない・"
	defb newline                    ; next row
	text "ヤツのいたエリアをさがしてみろ"
	defb newline                    ; next row
	text "！"
	defb kanji,018h
	text "つかるはずだ・"
	defb newline                    ; next row
	text "。。。うまくやれよ"
	defb end_key                    ; wait for a key, then close the box
; B957h. Dialogue text.
text_b957:
	defb 0deh
	text "オレだ。。。ファンのー"
	defb kanji,052h
	text "だ・"
	defb newline                    ; next row
	text "SNAKE、"
	defb kanji,013h
	text "をつけろ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そのヘヤにあのデンセツのゲリラ"
	defb newline                    ; next row
	text "ブタイ、ウィスパーズの"
	defb kanji,038h
	text "きの"
	defb newline                    ; next row
	text "こり、NIGHT SIGHTが"
	defb newline                    ; next row
	text "いる"
	defb end_key                    ; wait for a key, then close the box
; B9A9h. Dialogue text.
text_b9a9:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "NIGHT SIGHT。。。"
	defb end_key                    ; wait for a key, then close the box
; B9BAh. Dialogue text.
text_b9ba:
	defb 0deh
	text "サイシンのカモフラージュ。スーツ"
	defb newline                    ; next row
	text "をきてステルス・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "おまけに"
	defb kanji,03fh
	text "くジュウセイのしないジ"
	defb newline                    ; next row
	text "ュウ、ウェイ。ション。ショウ。シ"
	defb newline                    ; next row
	text "ャンでコウゲキしてくる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ダレもヤツのスガタを"
	defb kanji,018h
	text "たことがな"
	defb newline                    ; next row
	text "い・わかるか？この"
	defb kanji,002h
	defb kanji,063h
	text "が。。。"
	defb end_key                    ; wait for a key, then close the box
; BA29h. Dialogue text.
text_ba29:
	defb 076h
	text "シンセツなファンをもって"
	defb newline                    ; next row
	text "コウエイだ"
	defb end_key                    ; wait for a key, then close the box
; BA3Dh. Dialogue text.
text_ba3d:
	defb 0deh
	defb kanji,006h
	text "に"
	defb kanji,047h
	defb kanji,002h
	text "するんだ・SNAKE！"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; BA59h. Dialogue text.
text_ba59:
	defb 003h                       ; type 3 (slow)
	defb 07fh
	text "SNAKE！"
	defb end_key                    ; wait for a key, then close the box
; BA62h. Dialogue text.
text_ba62:
	defb 07fh
	text "SNAKE！"
	defb newline                    ; next row
	text "。。オレだ・GREY FOXだ"
	defb end_key                    ; wait for a key, then close the box
; BA7Ah. Dialogue text.
text_ba7a:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "FOXっ！"
	defb end_key                    ; wait for a key, then close the box
; BA82h. Dialogue text.
text_ba82:
	defb 07fh
	text "どうやらオレのチュウコクをムダに"
	defb newline                    ; next row
	text "したらしいな・"
	defb newline                    ; next row
	text "お"
	defb kanji,03eh
	text "とのユウジョウもこれまでだ"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "その、エレベーターがお"
	defb kanji,03eh
	text "のカンオ"
	defb newline                    ; next row
	text "ケとなるだろう"
	defb end_key                    ; wait for a key, then close the box
; BAC7h. Dialogue text.
text_bac7:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "なにっ！！"
	defb end_key                    ; wait for a key, then close the box
; BACFh. Dialogue text.
text_bacf:
	defb 07fh
	text "きこえるだろう？その"
	defb kanji,006h
	text "。。。"
	defb newline                    ; next row
	text "みっ"
	defb kanji,02ah
	defb kanji,03ch
	defb kanji,06ah
	text "のアンサツブタイを"
	defb newline                    ; next row
	text "おくりこんだ。。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "せいぜいカンゲイしてやってく"
	defb newline                    ; next row
	text "れ"
	defb end_key                    ; wait for a key, then close the box
; BB0Eh. Dialogue text.
text_bb0e:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "テンジョウか？！"
	defb end_key                    ; wait for a key, then close the box
; BB19h. Dialogue text.
text_bb19:
	defb 07fh
	text "SNAKE、わかれのあいさつ"
	defb newline                    ; next row
	text "が"
	defb kanji,019h
	text "えてうれしいぜ"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; BB3Ch. Dialogue text.
text_bb3c:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE！"
	defb kanji,044h
	text "へんっ！！"
	defb end_key                    ; wait for a key, then close the box
; BB4Ch. Dialogue text that no traced trigger list or table points at. It follows the text before it.
unrefd_bb4c:
	defb 078h
	text "SNAKE！"
	defb kanji,044h
	text "へんっ！！"
	defb end_key                    ; wait for a key, then close the box
; BB5Bh. Dialogue text.
text_bb5b:
	defb 076h
	text "どうした！ホーリー？"
	defb end_key                    ; wait for a key, then close the box
; BB67h. Dialogue text.
text_bb67:
	defb 078h
	text "SNAKE・"
	defb newline                    ; next row
	text "ペトロビッチのこと。。。。"
	defb newline                    ; next row
	defb kanji,013h
	text "になったからキョクにしらべても"
	defb newline                    ; next row
	text "らったの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "OUTER HEAVENから"
	defb kanji,014h
	defb kanji,030h
	defb newline                    ; next row
	text "されたあとのカレだけど。。。"
	defb newline                    ; next row
	text "コウフクではなかったみたい・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,036h
	text "がわではカレのカゲキなキョクロ"
	defb newline                    ; next row
	text "ンはうけ"
	defb kanji,049h
	text "れられなかったのよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "カレはキョウキの"
	defb kanji,00fh
	defb kanji,01ah
	text "として"
	defb kanji,00fh
	defb kanji,00bh
	text "か"
	defb newline                    ; next row
	text "らソガイされ、"
	defb kanji,028h
	text "がたつにつれ。。"
	defb newline                    ; next row
	text "わすれられた・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "カレもそんな"
	defb kanji,00fh
	defb kanji,00bh
	text "をよくおもってい"
	defb newline                    ; next row
	text "なかったらしいの・"
	defb newline                    ; next row
	defb kanji,018h
	text "かえしてやろうとおもったにちが"
	defb newline                    ; next row
	text "いないわ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。そんな"
	defb kanji,028h
	text "、ザンジバーランド"
	defb newline                    ; next row
	text "からのニジュウスパイのハナシがも"
	defb newline                    ; next row
	text "ちこまれた・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,054h
	defb kanji,023h
	text "の"
	defb kanji,076h
	defb kanji,02fh
	text "をリヨウして"
	defb kanji,04ah
	defb kanji,036h
	text "のサイ"
	defb newline                    ; next row
	text "シンカガクをザンジバーランドにな"
	defb newline                    ; next row
	text "がすというヤク"
	defb kanji,067h
	text "を。。。"
	defb end_key                    ; wait for a key, then close the box
; BCADh. Dialogue text.
text_bcad:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "するとこんどのマルフのイッケンも"
	defb newline                    ; next row
	text "？"
	defb end_key                    ; wait for a key, then close the box
; BCC2h. Dialogue text.
text_bcc2:
	defb 078h
	text "そうね、タイミングがよすぎるわ・"
	defb newline                    ; next row
	text "マルフのショウサイにわたるトベイ"
	defb newline                    ; next row
	text "スケジュールをペトロビッチがなが"
	defb newline                    ; next row
	text "していたからにちがいないわ"
	defb end_key                    ; wait for a key, then close the box
; BD04h. Dialogue text.
text_bd04:
	defb 076h
	text "サイショからペトロビッチはOI"
	defb newline                    ; next row
	text "LIXをてに"
	defb kanji,049h
	text "れるためにマルフ"
	defb newline                    ; next row
	text "にちかづき、ドウコウした"
	defb end_key                    ; wait for a key, then close the box
; BD33h. Dialogue text.
text_bd33:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "こちら、SNAKE・"
	defb newline                    ; next row
	text "チャーリー、オウトウねがいま"
	defb newline                    ; next row
	text "す？"
	defb end_key                    ; wait for a key, then close the box
; BD52h. Dialogue text.
text_bd52:
	defb 002h                       ; type 2 (fast)
	defb 0dbh
	text "こちら、チャーリー・"
	defb newline                    ; next row
	text "どうぞ、SNAKE。。。"
	defb end_key                    ; wait for a key, then close the box
; BD6Ch. Dialogue text.
text_bd6c:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "カートリッジをカイシュウ、キカン"
	defb newline                    ; next row
	text "する・"
	defb newline                    ; next row
	text "。。。"
	defb kanji,014h
	defb kanji,030h
	defb kanji,045h
	text "テンへいそぐ！"
	defb end_key                    ; wait for a key, then close the box
; BD94h. Dialogue text.
text_bd94:
	defb 002h                       ; type 2 (fast)
	defb 0dbh
	text "ラジャー・"
	defb kanji,014h
	defb kanji,030h
	defb kanji,045h
	text "テンへむかう・"
	defb newline                    ; next row
	text "。。。キャクジンは？"
	defb end_key                    ; wait for a key, then close the box
; BDB4h. Dialogue text.
text_bdb4:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "。。。ひとりだ・"
	defb newline                    ; next row
	text "。。。ブロンドのビジン"
	defb end_key                    ; wait for a key, then close the box
; BDCBh. Dialogue text.
text_bdcb:
	defb 002h                       ; type 2 (fast)
	defb 0dbh
	text "たのしみにしている"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; BDDFh. Dialogue text.
text_bddf:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "なにをもたもたしている！"
	defb newline                    ; next row
	text "クリスマスがおわってしまうぞっ"
	defb end_key                    ; wait for a key, then close the box
; BDFEh. Dialogue text.
text_bdfe:
	defb 002h                       ; type 2 (fast)
	defb 0dbh
	text "こちら、チャーリー・"
	defb newline                    ; next row
	defb kanji,014h
	defb kanji,030h
	defb kanji,045h
	text "テンまで10キロのところま"
	defb newline                    ; next row
	text "できている・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "もうすこしもちこたえてくれっ！"
	defb newline                    ; next row
	text "OVER。。。"
	defb end_key                    ; wait for a key, then close the box
; BE3Eh. Dialogue text.
text_be3e:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "はやく、たのむ！！"
	defb end_key                    ; wait for a key, then close the box
; BE4Ah. Dialogue text.
text_be4a:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "チコクだぞ。。。チャーリー！"
	defb end_delay                  ; close the box after a delay
; BE5Bh. Dialogue text.
text_be5b:
	defb 003h                       ; type 3 (slow)
	defb 0dbh
	text "2"
	defb kanji,052h
	text "のオジャマをしちゃあわるいか"
	defb newline                    ; next row
	text "とおもってね"
	defb end_delay                  ; close the box after a delay
; BE76h. 36 words, the scripts find_24 looks up by word. 800Ch points at it.
scripts_be76:
	defw text_97c2
	defw text_854c
	defw text_a548
	defw text_b8ba
	defw text_8859
	defw text_a4b3
	defw text_aa88
	defw text_a38e
	defw text_94af
	defw text_9db3
	defw text_9f8c
	defw text_b8cf
	defw text_8b80
	defw text_8afa
	defw text_8d71
	defw text_9ef4
	defw text_8ced
	defw text_96b4
	defw text_99cd
	defw text_aa77
	defw text_ac32
	defw text_9fc3
	defw text_9394
	defw text_91af
	defw text_b346
	defw text_99fa
	defw text_af2e
	defw 0b021h
	defw 0b04eh
	defw text_a024
	defw text_9d50
	defw text_9f58
	defw 0b091h
	defw text_b957
	defw text_ba82
	defw text_bacf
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
