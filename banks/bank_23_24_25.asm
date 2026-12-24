; Banks 23h to 25h at 6000h, 8000h, and A000h. page_triplet_23 maps them together; page_pair_24 and page_a000_25 map the last two or one of them.
; load_gfx scans gfx_heads for pager_index and screen_id and unpacks the VRAM streams its entry names (gfx_entries, gfx_stream_table) to FA00h and FF80h. The same bank holds the streams other code unpacks by address, the tile list elevator_tiles_load draws, and the packed rows and header streams of bank 25h.

; 6000h. One word per pager_index (20): a list of (screen_id, gfx_entries index) byte pairs, ended by FFh. load_gfx scans it for the current screen_id; with no match it uses stream 1.
gfx_heads:
	defw gfx_screens_pager_00,gfx_screens_pager_00,gfx_screens_pager_00,gfx_screens_pager_03,gfx_screens_pager_04
	defw gfx_screens_pager_05,gfx_screens_pager_06,gfx_screens_pager_07,gfx_screens_pager_08,gfx_screens_pager_00
	defw gfx_screens_pager_0a,gfx_screens_pager_00,gfx_screens_pager_0c,gfx_screens_pager_0d,gfx_screens_pager_0e
	defw gfx_screens_pager_0f,gfx_screens_pager_00,gfx_screens_pager_11,gfx_screens_pager_12,gfx_screens_pager_13
; 6028h. Screen list for pager_index 00h, 01h, 02h, 09h, 0Bh, 10h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_00:
	defb 0ffh
; 6029h. Screen list for pager_index 03h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_03:
	defb 007h,002h			; screen 07h: entry 02h
	defb 0ffh
; 602Ch. Screen list for pager_index 04h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_04:
	defb 005h,011h			; screen 05h: entry 11h
	defb 009h,001h			; screen 09h: entry 01h
	defb 0ffh
; 6031h. Screen list for pager_index 05h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_05:
	defb 0ffh
; 6032h. Screen list for pager_index 06h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_06:
	defb 001h,011h			; screen 01h: entry 11h
	defb 002h,011h			; screen 02h: entry 11h
	defb 006h,011h			; screen 06h: entry 11h
	defb 008h,011h			; screen 08h: entry 11h
	defb 00bh,011h			; screen 0Bh: entry 11h
	defb 00ch,011h			; screen 0Ch: entry 11h
	defb 010h,007h			; screen 10h: entry 07h
	defb 01ch,011h			; screen 1Ch: entry 11h
	defb 01dh,011h			; screen 1Dh: entry 11h
	defb 01eh,011h			; screen 1Eh: entry 11h
	defb 01fh,011h			; screen 1Fh: entry 11h
	defb 020h,011h			; screen 20h: entry 11h
	defb 021h,011h			; screen 21h: entry 11h
	defb 023h,011h			; screen 23h: entry 11h
	defb 0ffh
; 604Fh. Screen list for pager_index 07h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_07:
	defb 004h,011h			; screen 04h: entry 11h
	defb 008h,011h			; screen 08h: entry 11h
	defb 010h,008h			; screen 10h: entry 08h
	defb 011h,008h			; screen 11h: entry 08h
	defb 012h,008h			; screen 12h: entry 08h
	defb 013h,008h			; screen 13h: entry 08h
	defb 0ffh
; 605Ch. Screen list for pager_index 08h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_08:
	defb 000h,003h			; screen 00h: entry 03h
	defb 001h,003h			; screen 01h: entry 03h
	defb 002h,003h			; screen 02h: entry 03h
	defb 003h,003h			; screen 03h: entry 03h
	defb 004h,003h			; screen 04h: entry 03h
	defb 005h,003h			; screen 05h: entry 03h
	defb 006h,003h			; screen 06h: entry 03h
	defb 007h,003h			; screen 07h: entry 03h
	defb 008h,003h			; screen 08h: entry 03h
	defb 009h,003h			; screen 09h: entry 03h
	defb 0ffh
; 6071h. Screen list for pager_index 0Ah: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_0a:
	defb 00bh,00eh			; screen 0Bh: entry 0Eh
	defb 00ch,00eh			; screen 0Ch: entry 0Eh
	defb 010h,00eh			; screen 10h: entry 0Eh
	defb 011h,00eh			; screen 11h: entry 0Eh
	defb 0ffh
; 607Ah. Screen list for pager_index 0Ch: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_0c:
	defb 004h,011h			; screen 04h: entry 11h
	defb 005h,011h			; screen 05h: entry 11h
	defb 007h,011h			; screen 07h: entry 11h
	defb 008h,011h			; screen 08h: entry 11h
	defb 0ffh
; 6083h. Screen list for pager_index 0Dh: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_0d:
	defb 002h,002h			; screen 02h: entry 02h
	defb 003h,002h			; screen 03h: entry 02h
	defb 004h,002h			; screen 04h: entry 02h
	defb 0ffh
; 608Ah. Screen list for pager_index 0Eh: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_0e:
	defb 004h,00ah			; screen 04h: entry 0Ah
	defb 005h,00ah			; screen 05h: entry 0Ah
	defb 0ffh
; 608Fh. Screen list for pager_index 0Fh: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_0f:
	defb 001h,009h			; screen 01h: entry 09h
	defb 002h,009h			; screen 02h: entry 09h
	defb 003h,009h			; screen 03h: entry 09h
	defb 004h,009h			; screen 04h: entry 09h
	defb 0ffh
; 6098h. Screen list for pager_index 11h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_11:
	defb 005h,012h			; screen 05h: entry 12h
	defb 0ffh
; 609Bh. Screen list for pager_index 12h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_12:
	defb 002h,00ch			; screen 02h: entry 0Ch
	defb 005h,00dh			; screen 05h: entry 0Dh
	defb 006h,00dh			; screen 06h: entry 0Dh
	defb 007h,00dh			; screen 07h: entry 0Dh
	defb 008h,00fh			; screen 08h: entry 0Fh
	defb 009h,00dh			; screen 09h: entry 0Dh
	defb 00ah,00dh			; screen 0Ah: entry 0Dh
	defb 00bh,00dh			; screen 0Bh: entry 0Dh
	defb 0ffh
; 60ACh. Screen list for pager_index 13h: pairs of screen_id and gfx_entries index, ended by FFh.
gfx_screens_pager_13:
	defb 000h,00bh			; screen 00h: entry 0Bh
	defb 001h,00bh			; screen 01h: entry 0Bh
	defb 002h,00bh			; screen 02h: entry 0Bh
	defb 003h,00bh			; screen 03h: entry 0Bh
	defb 005h,010h			; screen 05h: entry 10h
	defb 0ffh
; 60B7h. 18 entries indexed by the second byte of a screen pair. The first byte is the stream index unpacked to FA00h, the second the one unpacked to FF80h (0 for none). unpack_idx looks both up in gfx_stream_table. Entry 12h is the first word of gfx_stream_table.
gfx_entries:
	defb 001h,000h			; entry 00h
	defb 002h,000h			; entry 01h
	defb 001h,007h			; entry 02h
	defb 005h,000h			; entry 03h
	defb 017h,000h			; entry 04h
	defb 004h,000h			; entry 05h
	defb 00ah,000h			; entry 06h
	defb 001h,00ah			; entry 07h
	defb 014h,01bh			; entry 08h
	defb 006h,000h			; entry 09h
	defb 011h,000h			; entry 0Ah
	defb 019h,000h			; entry 0Bh
	defb 013h,000h			; entry 0Ch
	defb 015h,000h			; entry 0Dh
	defb 018h,000h			; entry 0Eh
	defb 010h,00bh			; entry 0Fh
	defb 01ah,000h			; entry 10h
	defb 003h,009h			; entry 11h
; 60DBh. Stream table indexed by unpack_idx (index 0 returns, so the first word is entry 12h of gfx_entries): 27 words, each the address of a stream followed by an f800rec list.
gfx_stream_table:
	defb 001h,01bh			; entry 12h of gfx_entries, not a stream
	defw stream_6517			; stream 01h
	defw stream_8eca			; stream 02h
	defw stream_7ec6			; stream 03h
	defw stream_7463			; stream 04h
	defw stream_914b			; stream 05h
	defw stream_71d2			; stream 06h
	defw stream_668f			; stream 07h
	defw stream_6517			; stream 08h
	defw stream_6e5c			; stream 09h
	defw stream_7e8c			; stream 0Ah
	defw stream_93e0			; stream 0Bh
	defw stream_6517			; stream 0Ch
	defw stream_6517			; stream 0Dh
	defw stream_6517			; stream 0Eh
	defw stream_6517			; stream 0Fh
	defw stream_935d			; stream 10h
	defw stream_7cc8			; stream 11h
	defw stream_7ad8			; stream 12h
	defw stream_7762			; stream 13h
	defw stream_670e			; stream 14h
	defw stream_81d4			; stream 15h
	defw stream_858d			; stream 16h
	defw stream_6a5d			; stream 17h
	defw stream_75b0			; stream 18h
	defw stream_6ed1			; stream 19h
	defw stream_8a5d			; stream 1Ah
	defw stream_6a29			; stream 1Bh
; 6113h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_6113:
	defb 083h			; copy 3
	defb 001h,002h,002h
	defb 004h,003h			; 4 x 03h
	defb 086h			; copy 6
	defb 0feh,0ffh,02eh,03fh,011h,00fh
	defb 003h,003h			; 3 x 03h
	defb 091h			; copy 17
	defb 0c0h,020h,010h,018h,0f4h,08ah,0fah,0beh
	defb 0feh,07ah,04ch,09ch,0f8h,038h,048h,0f8h
	defb 001h
	defb 003h,003h			; 3 x 03h
	defb 0aeh			; copy 46
	defb 002h,003h,003h,0ffh,0feh,03fh,023h,01fh
	defb 00fh,002h,003h,002h,0c0h,0e0h,0f0h,0f8h
	defb 0fch,0feh,08eh,06eh,02ah,0eeh,0fch,0fch
	defb 0f0h,0c8h,0b8h,008h,005h,006h,004h,007h
	defb 004h,007h,003h,002h,007h,005h,007h,003h
	defb 007h,006h,007h,003h,058h,0d0h
	defb 003h,0f0h			; 3 x F0h
	defb 093h			; copy 19
	defb 030h,0f0h,070h,030h,0f0h,0f0h,0f8h,078h
	defb 0f8h,0f0h,0e0h,006h,005h,007h,004h,007h
	defb 004h,002h,003h
	defb 003h,007h			; 3 x 07h
	defb 081h			; copy 1
	defb 003h
	defb 003h,007h			; 3 x 07h
	defb 0a2h			; copy 34
	defb 003h,0a8h,030h,010h,030h,070h,0f0h,030h
	defb 0b0h,0f0h,0d0h,030h,0b8h,098h,078h,0f0h
	defb 0e0h,005h,006h,00ch,00bh,009h,00fh,009h
	defb 00dh,00fh,007h,00fh,00bh,017h,01fh,00fh
	defb 000h,078h
	defb 003h,0f8h			; 3 x F8h
	defb 0ffh			; copy 127
	defb 0e8h,0dch,0fch,0bch,0bch,0dch,0feh,0feh
	defb 0fch,0e0h,000h,000h,006h,005h,00bh,00ch
	defb 00fh,00ch,00eh,00ah,00dh,006h,009h,00dh
	defb 019h,01fh,00fh,000h,098h,038h,068h,048h
	defb 0d8h,0e4h,0f4h,0ach,0a4h,0e4h,0feh,0feh
	defb 0fch,0e0h,000h,000h,001h,002h,004h,007h
	defb 01eh,023h,049h,05ch,07bh,07fh,07fh,05eh
	defb 022h,01fh,017h,013h,0c0h,020h,0a0h,0e0h
	defb 0e0h,070h,0d8h,0c8h,078h,0ffh,0ffh,0f8h
	defb 0d8h,0f0h,0f0h,0d0h,001h,003h,007h,007h
	defb 01fh,03fh,076h,06bh,04ch,05bh,06fh,061h
	defb 03dh,01fh,01fh,01dh,0c0h,0e0h,060h,0e0h
	defb 020h,0b0h,0e8h,038h,098h,0ffh,0ffh,0f8h
	defb 0e8h,0f0h,0f0h,0b0h,009h,00bh,00eh,00ah
	defb 009h,00dh,01fh,01bh,01fh,017h,013h,01fh
	defb 01fh,00fh,007h,000h,0f8h,0f8h,0c8h
	defb 082h			; copy 2
	defb 0d8h,0e8h
	defb 003h,0f0h			; 3 x F0h
	defb 0abh			; copy 43
	defb 0b0h,0b8h,0fch,0fch,0f8h,0c0h,000h,000h
	defb 006h,00ch,009h,00dh,00eh,00bh,011h,015h
	defb 017h,01bh,01fh,013h,019h,00fh,007h,000h
	defb 0d8h,088h,0b8h,0a8h,098h,090h,0d0h,0b0h
	defb 0d0h,0d8h,0cch,0fch,0f8h,0c0h,000h,000h
	defb 00bh,008h,00fh
	defb 003h,00eh			; 3 x 0Eh
	defb 003h,01fh			; 3 x 1Fh
	defb 08fh			; copy 15
	defb 01eh,00eh,007h,003h,001h,000h,000h,0e0h
	defb 0e0h,0a0h,0a0h,060h,0e0h,060h,0e0h
	defb 003h,0c0h			; 3 x C0h
	defb 095h			; copy 21
	defb 0e0h,0f0h,0f0h,0e0h,000h,004h,00fh,00ch
	defb 00dh,00bh,00bh,013h,016h,013h,01fh,00fh
	defb 006h,003h,001h,000h,000h
	defb 003h,060h			; 3 x 60h
	defb 085h			; copy 5
	defb 040h,0a0h,020h,0a0h,020h
	defb 003h,040h			; 3 x 40h
	defb 0a6h			; copy 38
	defb 020h,030h,0f0h,0e0h,000h,003h,004h,004h
	defb 006h,00fh,013h,015h,013h,00eh,009h,004h
	defb 004h,007h,004h,00ch,00ah,080h,040h,020h
	defb 020h,0f0h,0c8h,034h,0dch,0f2h,0eeh,076h
	defb 03eh,0fch,050h,0f8h,0d8h,003h
	defb 003h,007h			; 3 x 07h
	defb 086h			; copy 6
	defb 00fh,01fh,01ah,01ch,009h,00eh
	defb 004h,007h			; 4 x 07h
	defb 0bch			; copy 60
	defb 00bh,00dh,080h,0c0h,0e0h,0e0h,0f0h,0f8h
	defb 0cch,024h,04eh,076h,0fah,0f2h,0fch,0b0h
	defb 018h,028h,001h,002h,004h,008h,00fh,017h
	defb 015h,013h,00eh,009h,004h,004h,007h,004h
	defb 00ch,00ah,0e0h,020h,060h,060h,0f0h,008h
	defb 034h,0dch,0f2h,0eeh,076h,03eh,0fch,050h
	defb 0f8h,0d8h,001h,003h,007h,00fh,00fh,01fh
	defb 01ah,01ch,009h,00eh
	defb 004h,007h			; 4 x 07h
	defb 0ffh			; copy 127
	defb 00bh,00dh,0e0h,0e0h,0a0h,0e0h,0f0h,0f8h
	defb 0cch,024h,04eh,076h,0fah,0f2h,0fch,0b0h
	defb 018h,028h,001h,002h,004h,007h,01fh,023h
	defb 049h,05ch,07bh,07fh,07fh,05eh,022h,01fh
	defb 017h,013h,0c0h,020h,060h,0e0h,060h,0b0h
	defb 0d8h,0c8h,078h,0ffh,0ffh,0f8h,0d8h,0f0h
	defb 0f0h,0d0h,001h,003h,007h,007h,01fh,03fh
	defb 076h,06bh,04ch,05bh,06fh,061h,03dh,01fh
	defb 01fh,01dh,0c0h,0e0h,0a0h,0e0h,0a0h,0f0h
	defb 0e8h,038h,098h,0ffh,0ffh,0f8h,0e8h,0f0h
	defb 0f0h,0b0h,003h,004h,006h,007h,01fh,023h
	defb 049h,05ch,07bh,07fh,07fh,05eh,022h,01fh
	defb 017h,013h,0c0h,020h,020h,0e0h,0a0h,0f0h
	defb 0d8h,0c8h,078h,0ffh,0ffh,0f8h,0d8h,0f0h
	defb 0f0h,0d0h,003h,007h,005h,007h,01eh,03fh
	defb 076h,06bh,04ch,05bh,06fh,061h,03dh
	defb 002h,01fh			; 2 x 1Fh
	defb 082h			; copy 2
	defb 01dh,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 0feh			; copy 126
	defb 060h,070h,0e8h,038h,098h,0ffh,0ffh,0f8h
	defb 0e8h,0f0h,0f0h,0b0h,003h,004h,005h,00fh
	defb 015h,026h,02fh,06bh,05dh,07eh,04eh,07fh
	defb 02fh,01fh,01fh,017h,080h,040h,020h,0e0h
	defb 0e0h,0d8h,0dch,0ach,04ch,0f4h,07ch,0f4h
	defb 068h,0f0h,070h,0f0h,003h,007h,006h,00fh
	defb 01eh,03fh,033h,054h,06ah,07dh,07fh,05fh
	defb 037h,01bh,013h,019h,080h,0c0h,0e0h,0e0h
	defb 060h,078h,0a4h,054h,0f4h,04ch,0fch,0cch
	defb 098h,0f0h,0d0h,0c0h,003h,004h,004h,00fh
	defb 017h,026h,02fh,06bh,05dh,07eh,04eh,07fh
	defb 02fh,01fh,01fh,017h,080h,040h,020h,020h
	defb 060h,0d8h,0dch,0ach,04ch,0f4h,07ch,0f4h
	defb 068h,0f0h,070h,0f0h,003h,007h,007h,00fh
	defb 01ch,03dh,033h,054h,06ah,07dh,07fh,05fh
	defb 037h,01bh,013h,019h,080h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 098h			; copy 24
	defb 0f8h,0a4h,054h,0f4h,04ch,0fch,0cch,098h
	defb 0f0h,0d0h,0c0h,001h,002h,003h,003h,002h
	defb 001h,003h,0feh,0ffh,02eh,03fh,011h,00fh
	defb 003h,003h			; 3 x 03h
	defb 0b1h			; copy 49
	defb 0e0h,010h,010h,0f8h,0b4h,08ah,0fah,0beh
	defb 0feh,07ah,04ch,09ch,0f8h,038h,048h,0f8h
	defb 001h,003h,002h,003h,003h,001h,003h,0ffh
	defb 0feh,03fh,023h,01fh,00fh,002h,003h,002h
	defb 0e0h,0f0h,0f0h,0f8h,07ch,0feh,08eh,06eh
	defb 02ah,0eeh,0fch,0fch,0f0h,0c8h,0b8h,008h
	defb 001h
	defb 003h,002h			; 3 x 02h
	defb 089h			; copy 9
	defb 001h,003h,003h,0feh,0ffh,02eh,03fh,011h
	defb 00fh
	defb 003h,003h			; 3 x 03h
	defb 091h			; copy 17
	defb 0e0h,010h,010h,038h,0f4h,08ah,0fah,0beh
	defb 0feh,07ah,04ch,09ch,0f8h,038h,048h,0f8h
	defb 001h
	defb 003h,003h			; 3 x 03h
	defb 0a4h			; copy 36
	defb 001h,003h,003h,0ffh,0feh,03fh,023h,01fh
	defb 00fh,002h,003h,002h,0e0h,0f0h,0f0h,0f8h
	defb 0fch,0feh,08eh,06eh,02ah,0eeh,0fch,0fch
	defb 0f0h,0c8h,0b8h,008h,078h,0cch,0cch,018h
	defb 030h,030h,000h,030h
	defb 039h,000h			; 57 x 00h
	defb 002h,001h			; 2 x 01h
	defb 002h,003h			; 2 x 03h
	defb 0b5h			; copy 53
	defb 006h,00bh,015h,029h,02bh,04ah,052h,040h
	defb 060h,038h,00fh,0e0h,010h,048h,0f0h,020h
	defb 060h,0f0h,0d8h,06ch,034h,016h,016h,006h
	defb 00eh,03ch,0f0h,000h,001h,001h,003h,002h
	defb 007h,00fh,01bh,037h,03fh,07fh,06fh,07fh
	defb 07fh,03fh,00fh,0e0h,0f0h,0f8h,0f0h,0e0h
	defb 0e0h,0f0h,0f8h,0fch,0fch
	defb 004h,0feh			; 4 x FEh
	defb 082h			; copy 2
	defb 0fch,0f0h
; 64DBh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_64db:
	defb 003h,000h			; 3 x 00h
	defb 08ah			; copy 10
	defb 0ffh,0dfh,0b0h,0b0h,0a0h,0a0h,0ffh,0bfh
	defb 0ffh,0bfh
	defb 003h,003h			; 3 x 03h
	defb 003h,000h			; 3 x 00h
	defb 002h,0f0h			; 2 x F0h
	defb 08bh			; copy 11
	defb 03dh,037h,03fh,055h,0ffh,0dfh,0f0h,0d0h
	defb 040h,040h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 082h			; copy 2
	defb 0ffh,0a0h
	defb 008h,0ffh			; 8 x FFh
	defb 003h,003h			; 3 x 03h
	defb 003h,000h			; 3 x 00h
	defb 085h			; copy 5
	defb 0f0h,050h,0dfh,0ddh,0d5h
	defb 003h,0ffh			; 3 x FFh
	defb 002h,0f0h			; 2 x F0h
	defb 003h,0c0h			; 3 x C0h
	defb 000h
	defb 002h,002h,0f0h,0f8h	; reverse 2 rows, tile F0h to F8h
	defb 000h				; end
; 6517h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_6517:
	defb 0aah			; copy 42
	defb 001h,002h,002h,004h,00fh,017h,015h,013h
	defb 00eh,009h,004h,004h,007h,004h,00ch,00ah
	defb 0c0h,020h,020h,060h,0f0h,088h,034h,0dch
	defb 0f2h,0eeh,076h,03eh,0fch,050h,0f8h,0d8h
	defb 001h,003h,003h,007h,00fh,01fh,01ah,01ch
	defb 009h,00eh
	defb 004h,007h			; 4 x 07h
	defb 083h			; copy 3
	defb 00bh,00dh,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 090h			; copy 16
	defb 0f0h,0f8h,0cch,024h,04eh,076h,0fah,0f2h
	defb 0fch,0b0h,018h,028h,00bh,00fh,00fh,00bh
	defb 006h,00fh			; 6 x 0Fh
	defb 08eh			; copy 14
	defb 007h,003h,001h,001h,000h,000h,098h,0a8h
	defb 0b8h,0f0h,0f0h,090h,0b0h,0d0h
	defb 003h,0f0h			; 3 x F0h
	defb 0ach			; copy 44
	defb 0f8h,0bch,0bch,0fch,078h,00ch,00bh,009h
	defb 00dh,009h,00dh,009h,009h,00fh,00fh,007h
	defb 003h,001h,001h,000h,000h,068h,058h,0c8h
	defb 090h,0d0h,0f0h,0d0h,0b0h,090h,0b0h,0f0h
	defb 098h,0dch,0dch,0fch,078h,00bh,00fh,009h
	defb 00bh,009h,007h,005h
	defb 004h,007h			; 4 x 07h
	defb 002h,005h			; 2 x 05h
	defb 085h			; copy 5
	defb 003h,001h,000h,0b8h,0b8h
	defb 007h,0f0h			; 7 x F0h
	defb 081h			; copy 1
	defb 0f8h
	defb 003h,0fch			; 3 x FCh
	defb 09dh			; copy 29
	defb 0f8h,0f0h,000h,00ch,009h,00eh,00ch,00eh
	defb 004h,006h,005h,007h,005h,004h,006h,006h
	defb 003h,001h,000h,048h,0c8h,090h,0b0h,090h
	defb 0f0h,090h,0b0h,0f0h,0f8h
	defb 003h,0fch			; 3 x FCh
	defb 0b5h			; copy 53
	defb 0f8h,0f0h,000h,003h,004h,006h,00fh,017h
	defb 027h,02fh,06bh,05dh,07eh,04eh,07fh,02fh
	defb 01fh,01fh,017h,080h,040h,020h,0a0h,060h
	defb 0d8h,0dch,0ach,04ch,0f4h,07ch,0f4h,068h
	defb 0f0h,070h,0f0h,003h,007h,005h,00fh,01ch
	defb 03eh,033h,054h,06ah,07dh,07fh,05fh,037h
	defb 01bh,013h,019h,080h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 08fh			; copy 15
	defb 0f8h,0a4h,054h,0f4h,04ch,0fch,0cch,098h
	defb 0f0h,0d0h,0c0h,013h,017h,01bh,013h
	defb 004h,00fh			; 4 x 0Fh
	defb 003h,01fh			; 3 x 1Fh
	defb 0cdh			; copy 77
	defb 00fh,003h,001h,000h,000h,0d8h,0c8h,098h
	defb 0a8h,0f8h,0d8h,0d0h,0b0h,0f0h,0d0h,0f0h
	defb 0f8h,0d8h,098h,0f0h,060h,01dh,019h,01dh
	defb 01dh,003h,00bh,00fh,00bh,019h,019h,01fh
	defb 00fh,003h,001h,000h,000h,0e0h,0b8h,068h
	defb 058h,088h,0e8h,0b0h,0d0h,090h,0f0h,0b0h
	defb 098h,0b8h,0f8h,0f0h,060h,017h,019h,01bh
	defb 017h,013h,00fh,013h,017h,009h,00fh,00fh
	defb 00bh,009h,00fh,007h,000h,0f8h,0e8h,0c8h
	defb 0f8h,0d8h,068h,0d8h,0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 0a5h			; copy 37
	defb 0f0h,0c0h,080h,000h,000h,019h,01fh,015h
	defb 018h,01ch,009h,01ch,019h,00fh,00bh,00dh
	defb 00dh,00fh,00fh,007h,000h,0c8h,098h,0b8h
	defb 0e8h,0e8h,058h,0f8h,0f0h,0e8h,0c8h,0f8h
	defb 0f0h,0c0h,080h,000h,000h
	defb 000h
	defb 000h				; end
; 668Fh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_668f:
	defb 0a7h			; copy 39
	defb 007h,00ah,018h,01fh,018h,038h,038h,018h
	defb 018h,01bh,037h,038h,03fh,017h,01fh,017h
	defb 0c0h,0e0h,0f0h,0d0h,030h,018h,018h,010h
	defb 010h,090h,0f8h,018h,0f8h,0d0h,0f0h,0d0h
	defb 007h,00dh,01fh,010h,01fh,037h,037h
	defb 003h,017h			; 3 x 17h
	defb 083h			; copy 3
	defb 03fh,037h,03fh
	defb 003h,01fh			; 3 x 1Fh
	defb 087h			; copy 7
	defb 0c0h,0e0h,0f0h,030h,0f0h,0f8h,0f8h
	defb 003h,0f0h			; 3 x F0h
	defb 003h,0f8h			; 3 x F8h
	defb 003h,0f0h			; 3 x F0h
	defb 002h,01fh			; 2 x 1Fh
	defb 0b1h			; copy 49
	defb 017h,03fh,038h,038h,018h,018h,038h,03fh
	defb 014h,018h,01ah,01fh,00bh,006h,0f0h,0d0h
	defb 0f0h,098h,018h,018h,010h,030h,018h,0f8h
	defb 050h,0f0h,070h,0f0h,0e0h,040h,01fh,010h
	defb 01fh,033h,037h,037h,017h,01fh,037h,03fh
	defb 01fh,01fh,01dh,01bh,00fh,005h,0f0h,030h
	defb 0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 002h,0f0h			; 2 x F0h
	defb 002h,0f8h			; 2 x F8h
	defb 004h,0f0h			; 4 x F0h
	defb 082h			; copy 2
	defb 0e0h,0c0h
	defb 000h
	defb 000h				; end
; 670Eh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_670e:
	defb 002h,000h			; 2 x 00h
	defb 083h			; copy 3
	defb 001h,003h,003h
	defb 006h,007h			; 6 x 07h
	defb 005h,00fh			; 5 x 0Fh
	defb 003h,000h			; 3 x 00h
	defb 002h,080h			; 2 x 80h
	defb 006h,0c0h			; 6 x C0h
	defb 005h,0e0h			; 5 x E0h
	defb 002h,005h			; 2 x 05h
	defb 003h,007h			; 3 x 07h
	defb 081h			; copy 1
	defb 005h
	defb 00ah,000h			; 10 x 00h
	defb 082h			; copy 2
	defb 06fh,07fh
	defb 003h,0ffh			; 3 x FFh
	defb 002h,06fh			; 2 x 6Fh
	defb 006h,007h			; 6 x 07h
	defb 003h,003h			; 3 x 03h
	defb 082h			; copy 2
	defb 0edh,0fdh
	defb 003h,0ffh			; 3 x FFh
	defb 082h			; copy 2
	defb 0edh,0ech
	defb 006h,0c0h			; 6 x C0h
	defb 003h,080h			; 3 x 80h
	defb 002h,040h			; 2 x 40h
	defb 003h,0c0h			; 3 x C0h
	defb 081h			; copy 1
	defb 040h
	defb 00ah,000h			; 10 x 00h
	defb 004h,003h			; 4 x 03h
	defb 002h,03fh			; 2 x 3Fh
	defb 083h			; copy 3
	defb 01fh,003h,003h
	defb 007h,001h			; 7 x 01h
	defb 004h,080h			; 4 x 80h
	defb 002h,0f8h			; 2 x F8h
	defb 083h			; copy 3
	defb 0f0h,080h,080h
	defb 007h,000h			; 7 x 00h
	defb 090h			; copy 16
	defb 007h,01fh,03fh,07eh,0feh,0fch,0f8h,0f8h
	defb 0f0h,0e0h,0e0h,0c0h,080h,0b0h,0f0h,0e0h
	defb 011h,000h			; 17 x 00h
	defb 08fh			; copy 15
	defb 001h,002h,006h,00fh,017h,007h,00bh,003h
	defb 007h,002h,000h,001h,001h,003h,007h
	defb 003h,000h			; 3 x 00h
	defb 085h			; copy 5
	defb 080h,031h,0f3h,0e7h,0efh
	defb 007h,0ffh			; 7 x FFh
	defb 085h			; copy 5
	defb 0fbh,0f1h,0e3h,0c3h,080h
	defb 00ch,000h			; 12 x 00h
	defb 086h			; copy 6
	defb 0e8h,0f2h,07ch,078h,090h,020h
	defb 00fh,000h			; 15 x 00h
	defb 099h			; copy 25
	defb 008h,01ch,01fh,00fh,007h,007h,00fh,018h
	defb 030h,060h,0c0h,007h,00fh,01fh,03fh,03eh
	defb 07ch,0f8h,0e0h,0c0h,080h,0c0h,0e0h,0f0h
	defb 060h
	defb 006h,000h			; 6 x 00h
	defb 081h			; copy 1
	defb 0f8h
	defb 005h,0ffh			; 5 x FFh
	defb 081h			; copy 1
	defb 0f8h
	defb 00ah,000h			; 10 x 00h
	defb 085h			; copy 5
	defb 0e0h,0f8h,0fch,0f8h,0e0h
	defb 013h,000h			; 19 x 00h
	defb 083h			; copy 3
	defb 01fh,0ffh,0ffh
	defb 005h,000h			; 5 x 00h
	defb 088h			; copy 8
	defb 03fh,01ch,03fh,01ch,07fh,07fh,01eh,07fh
	defb 004h,0ffh			; 4 x FFh
	defb 081h			; copy 1
	defb 01fh
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 088h			; copy 8
	defb 07fh,01eh,07fh,07fh,01ch,03fh,01ch,03fh
	defb 00ch,000h			; 12 x 00h
	defb 083h			; copy 3
	defb 001h,0ffh,001h
	defb 008h,000h			; 8 x 00h
	defb 081h			; copy 1
	defb 030h
	defb 004h,070h			; 4 x 70h
	defb 003h,0ffh			; 3 x FFh
	defb 004h,070h			; 4 x 70h
	defb 081h			; copy 1
	defb 030h
	defb 007h,000h			; 7 x 00h
	defb 087h			; copy 7
	defb 001h,007h,001h,003h,007h,001h,003h
	defb 004h,001h			; 4 x 01h
	defb 005h,000h			; 5 x 00h
	defb 089h			; copy 9
	defb 080h,0e0h,0c0h,080h,000h,0c0h,080h,000h
	defb 080h
	defb 007h,000h			; 7 x 00h
	defb 086h			; copy 6
	defb 002h,003h,007h,007h,002h,002h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 020h,0b4h,0ffh,0d0h,040h
	defb 006h,000h			; 6 x 00h
	defb 089h			; copy 9
	defb 038h,070h,0dch,0b0h,0bch,00ch,016h,003h
	defb 001h
	defb 010h,000h			; 16 x 00h
	defb 081h			; copy 1
	defb 080h
	defb 005h,000h			; 5 x 00h
	defb 000h
	defb 001h,004h,050h,080h	; copy 4 rows, tile 50h to 80h
	defb 001h,004h,040h,090h	; copy 4 rows, tile 40h to 90h
	defb 002h,004h,080h,0a0h	; reverse 4 rows, tile 80h to A0h
	defb 002h,004h,060h,0b0h	; reverse 4 rows, tile 60h to B0h
	defb 002h,004h,050h,0c0h	; reverse 4 rows, tile 50h to C0h
	defb 001h,002h,070h,0d8h	; copy 2 rows, tile 70h to D8h
	defb 001h,002h,0d8h,0d0h	; copy 2 rows, tile D8h to D0h
	defb 002h,001h,0d4h,0dch	; reverse 1 rows, tile D4h to DCh
	defb 001h,001h,078h,0e4h	; copy 1 rows, tile 78h to E4h
	defb 001h,001h,0e4h,0e0h	; copy 1 rows, tile E4h to E0h
	defb 002h,002h,0e0h,0e8h	; reverse 2 rows, tile E0h to E8h
	defb 000h				; end
; 6860h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_6860:
	defb 086h			; copy 6
	defb 013h,019h,00dh,007h,003h,001h
	defb 00ah,000h			; 10 x 00h
	defb 089h			; copy 9
	defb 0ffh,079h,03ch,0deh,0c4h,0c0h,060h,038h
	defb 008h
	defb 00ch,000h			; 12 x 00h
	defb 086h			; copy 6
	defb 008h,000h,004h,002h,001h,001h
	defb 00dh,000h			; 13 x 00h
	defb 0a8h			; copy 40
	defb 008h,006h,087h,06bh,0ffh,06fh,047h,027h
	defb 000h,000h,003h,007h,003h,009h,04ch,0e7h
	defb 0ffh,07eh,03fh,01fh,08fh,0c7h,0e7h,0f7h
	defb 034h,03eh,01fh,08fh,0e6h,0feh,0fch,07ch
	defb 0f8h,078h,010h,080h,080h,0c0h,0c0h,080h
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 009h,005h,007h
	defb 00ah,000h			; 10 x 00h
	defb 09dh			; copy 29
	defb 008h,030h,050h,0e0h,0e0h,0c0h,03eh,0fch
	defb 073h,03fh,01ch,011h,003h,007h,01eh,00ch
	defb 018h,030h,020h,0c0h,000h,000h,078h,0f0h
	defb 0e0h,0e0h,0c0h,080h,080h
	defb 009h,000h			; 9 x 00h
	defb 081h			; copy 1
	defb 002h
	defb 00fh,000h			; 15 x 00h
	defb 08fh			; copy 15
	defb 06eh,0feh,0fdh,07fh,0fbh,03ch,039h,001h
	defb 007h,00fh,00fh,006h,004h,003h,001h
	defb 003h,000h			; 3 x 00h
	defb 003h,080h			; 3 x 80h
	defb 08bh			; copy 11
	defb 0b0h,0f3h,0f3h,0ffh,0beh,0feh,07ch,0f1h
	defb 0ffh,0ffh,01fh
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 030h,0f2h,0e2h,0cch,08ch,018h
	defb 009h,000h			; 9 x 00h
	defb 087h			; copy 7
	defb 020h,010h,004h,006h,007h,003h,003h
	defb 00fh,000h			; 15 x 00h
	defb 087h			; copy 7
	defb 0e0h,040h,021h,018h,00fh,003h,001h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 00fh,087h,0e3h
	defb 003h,0ffh			; 3 x FFh
	defb 083h			; copy 3
	defb 07fh,03fh,007h
	defb 007h,000h			; 7 x 00h
	defb 08ah			; copy 10
	defb 0f4h,0fch,03ch,088h,0c0h,0c0h,0f0h,0f8h
	defb 0e0h,0f8h
	defb 01ch,000h			; 28 x 00h
	defb 002h,001h			; 2 x 01h
	defb 098h			; copy 24
	defb 000h,004h,003h,001h,018h,00eh,027h,01fh
	defb 01fh,01dh,00eh,06fh,03fh,01fh,0f8h,0fch
	defb 0ffh,07eh,03eh,0fch,0fch,03eh,0e0h,0f0h
	defb 008h,000h			; 8 x 00h
	defb 002h,001h			; 2 x 01h
	defb 002h,003h			; 2 x 03h
	defb 084h			; copy 4
	defb 001h,004h,00eh,00fh
	defb 005h,000h			; 5 x 00h
	defb 086h			; copy 6
	defb 040h,0c0h,080h,0c0h,080h,000h
	defb 005h,080h			; 5 x 80h
	defb 085h			; copy 5
	defb 018h,011h,001h,003h,001h
	defb 008h,000h			; 8 x 00h
	defb 090h			; copy 16
	defb 001h,002h,000h,0feh,0ech,0cch,0dch,038h
	defb 018h,030h,030h,020h,040h,040h,080h,080h
	defb 007h,000h			; 7 x 00h
	defb 08ch			; copy 12
	defb 0c0h,095h,0bfh,07fh,07eh,0deh,0dch,09fh
	defb 03fh,037h,0eeh,07ch
	defb 007h,000h			; 7 x 00h
	defb 08eh			; copy 14
	defb 030h,03dh,0f9h,0fbh,0f3h,0b7h,066h,06eh
	defb 0deh,010h,00eh,001h,003h,001h
	defb 00dh,000h			; 13 x 00h
	defb 08bh			; copy 11
	defb 0c0h,0f9h,0fbh,0ffh,0dfh,09fh,00eh,018h
	defb 001h,001h,003h
	defb 003h,000h			; 3 x 00h
	defb 08bh			; copy 11
	defb 0ffh,0efh,0efh,0edh,0f5h,0e4h,0e0h,0e4h
	defb 040h,0e0h,040h
	defb 005h,000h			; 5 x 00h
	defb 084h			; copy 4
	defb 0ffh,0fch,0b0h,080h
	defb 012h,000h			; 18 x 00h
	defb 083h			; copy 3
	defb 040h,018h,006h
	defb 007h,000h			; 7 x 00h
	defb 08ch			; copy 12
	defb 00fh,003h,001h,007h,000h,01fh,003h,010h
	defb 09fh,0ffh,03fh,007h
	defb 004h,000h			; 4 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 08ah			; copy 10
	defb 0feh,0f0h,03fh,0ffh,0fch,030h,0ffh,081h
	defb 0ffh,0fch
	defb 008h,000h			; 8 x 00h
	defb 081h			; copy 1
	defb 080h
	defb 004h,000h			; 4 x 00h
	defb 082h			; copy 2
	defb 0c0h,080h
	defb 005h,000h			; 5 x 00h
	defb 088h			; copy 8
	defb 001h,000h,001h,001h,000h,000h,001h,003h
	defb 003h,000h			; 3 x 00h
	defb 095h			; copy 21
	defb 007h,003h,000h,000h,001h,0f8h,060h,0f0h
	defb 0f8h,0f0h,038h,0f8h,0e0h,0f8h,03ch,01ch
	defb 0f0h,0f8h,07ch,01fh,0f8h
	defb 018h,000h			; 24 x 00h
	defb 08ch			; copy 12
	defb 040h,0c0h,040h,020h,0c0h,0e0h,020h,0e0h
	defb 0ffh,03fh,00dh,001h
	defb 00ch,000h			; 12 x 00h
	defb 003h,0ffh			; 3 x FFh
	defb 002h,0dfh			; 2 x DFh
	defb 085h			; copy 5
	defb 03bh,01ah,01bh,00fh,00eh
	defb 003h,006h			; 3 x 06h
	defb 003h,004h			; 3 x 04h
	defb 000h
	defb 000h				; end
; 6A29h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_6a29:
	defb 00ah,000h			; 10 x 00h
	defb 084h			; copy 4
	defb 004h,001h,003h,001h
	defb 009h,000h			; 9 x 00h
	defb 087h			; copy 7
	defb 080h,000h,080h,0c0h,0c0h,0f0h,0e0h
	defb 003h,000h			; 3 x 00h
	defb 081h			; copy 1
	defb 004h
	defb 003h,000h			; 3 x 00h
	defb 089h			; copy 9
	defb 001h,009h,001h,001h,005h,001h,003h,003h
	defb 001h
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 090h
	defb 003h,080h			; 3 x 80h
	defb 082h			; copy 2
	defb 088h,080h
	defb 003h,0c0h			; 3 x C0h
	defb 002h,0e0h			; 2 x E0h
	defb 083h			; copy 3
	defb 0c0h,000h,000h
	defb 000h
	defb 000h				; end
; 6A5Dh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_6a5d:
	defb 002h,000h			; 2 x 00h
	defb 096h			; copy 22
	defb 001h,003h,003h,01fh,027h,047h,07fh,07fh
	defb 0ffh,0f7h,0e7h,0a5h,0b3h,007h,000h,000h
	defb 0c0h,0e0h,0e0h,0fch,0f2h,0f1h
	defb 003h,0ffh			; 3 x FFh
	defb 002h,0f7h			; 2 x F7h
	defb 0a4h			; copy 36
	defb 09dh,0ebh,0f0h,000h,000h,001h,002h,002h
	defb 01fh,03dh,07ch,079h,048h,098h,094h,0e4h
	defb 0e6h,0d3h,004h,000h,000h,0c0h,020h,020h
	defb 0fch,0deh,01fh,04fh,089h,099h,095h,017h
	defb 07fh,0edh,010h,007h
	defb 007h,00fh			; 7 x 0Fh
	defb 089h			; copy 9
	defb 00dh,00fh,007h,003h,007h,007h,003h,000h
	defb 0f0h
	defb 006h,0f8h			; 6 x F8h
	defb 081h			; copy 1
	defb 078h
	defb 003h,070h			; 3 x 70h
	defb 086h			; copy 6
	defb 0f0h,0f8h,0fch,0fch,0f8h,004h
	defb 003h,008h			; 3 x 08h
	defb 08dh			; copy 13
	defb 009h,00ch,00dh,00fh,00bh,009h,007h,003h
	defb 007h,007h,003h,000h,010h
	defb 003h,088h			; 3 x 88h
	defb 003h,0c8h			; 3 x C8h
	defb 08bh			; copy 11
	defb 058h,070h,070h,050h,0d0h,0c8h,0fch,0fch
	defb 0f8h,007h,007h
	defb 006h,00fh			; 6 x 0Fh
	defb 004h,007h			; 4 x 07h
	defb 086h			; copy 6
	defb 00fh,01fh,01fh,00fh,0f0h,0f0h
	defb 005h,0f8h			; 5 x F8h
	defb 08bh			; copy 11
	defb 078h,068h,078h,030h,080h,0f0h,0f8h,0f8h
	defb 0e0h,004h,004h
	defb 003h,008h			; 3 x 08h
	defb 002h,009h			; 2 x 09h
	defb 0a5h			; copy 37
	defb 00dh,007h,007h,005h,005h,009h,01fh,01fh
	defb 00fh,010h,010h,088h,088h,0e8h,0c8h,0d8h
	defb 078h,058h,048h,030h,080h,0f0h,0f8h,0f8h
	defb 0e0h,000h,000h,001h,003h,007h,01fh,027h
	defb 02fh,01fh,01fh,00fh,00fh
	defb 004h,007h			; 4 x 07h
	defb 002h,000h			; 2 x 00h
	defb 086h			; copy 6
	defb 0c0h,0e0h,0e0h,0f8h,0c4h,0e2h
	defb 003h,0feh			; 3 x FEh
	defb 0bdh			; copy 61
	defb 0ech,0e0h,020h,0e0h,0f0h,000h,000h,001h
	defb 002h,004h,01ch,03fh,038h,015h,012h,00ah
	defb 00ah,004h,004h,007h,004h,000h,000h,0c0h
	defb 020h,020h,078h,0bch,03eh,00eh,042h,032h
	defb 02ch,060h,0e0h,0e0h,010h,000h,000h,001h
	defb 003h,003h,01fh,027h,04fh,07fh,07fh,0ffh
	defb 0f7h,0e7h,0a5h,0b3h,007h,000h,000h,0c0h
	defb 0e0h,0e0h,0fch,0f2h,0f9h
	defb 003h,0ffh			; 3 x FFh
	defb 002h,0f7h			; 2 x F7h
	defb 0a4h			; copy 36
	defb 09dh,0ebh,0f0h,000h,000h,001h,002h,002h
	defb 01eh,03fh,07fh,079h,04ch,0beh,095h,0e6h
	defb 0e6h,0d3h,004h,000h,000h,0c0h,020h,020h
	defb 03ch,07eh,07fh,0cfh,019h,0bfh,055h,0b7h
	defb 07fh,0edh,010h,007h
	defb 003h,00fh			; 3 x 0Fh
	defb 005h,007h			; 5 x 07h
	defb 088h			; copy 8
	defb 003h,000h,001h,007h,007h,001h,000h,0f0h
	defb 006h,0f8h			; 6 x F8h
	defb 002h,078h			; 2 x 78h
	defb 088h			; copy 8
	defb 070h,050h,0dch,0eeh,0feh,0fch,0f8h,004h
	defb 003h,008h			; 3 x 08h
	defb 002h,004h			; 2 x 04h
	defb 002h,007h			; 2 x 07h
	defb 089h			; copy 9
	defb 005h,003h,000h,001h,007h,007h,001h,000h
	defb 010h
	defb 003h,088h			; 3 x 88h
	defb 002h,0c8h			; 2 x C8h
	defb 08ch			; copy 12
	defb 0d8h,078h,048h,050h,070h,0fch,0deh,0feh
	defb 0fch,0f8h,007h,007h
	defb 007h,00fh			; 7 x 0Fh
	defb 083h			; copy 3
	defb 007h,005h,005h
	defb 003h,00fh			; 3 x 0Fh
	defb 083h			; copy 3
	defb 007h,0f0h,0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 002h,0f0h			; 2 x F0h
	defb 002h,070h			; 2 x 70h
	defb 089h			; copy 9
	defb 060h,000h,0e0h,0f8h,0f8h,0f0h,0e0h,004h
	defb 004h
	defb 003h,008h			; 3 x 08h
	defb 002h,009h			; 2 x 09h
	defb 08bh			; copy 11
	defb 00dh,009h,005h,007h,007h,009h,00fh,00fh
	defb 007h,010h,010h
	defb 003h,088h			; 3 x 88h
	defb 0ceh			; copy 78
	defb 090h,0d0h,070h,050h,060h,000h,0e0h,0f8h
	defb 0f8h,0f0h,0e0h,000h,000h,001h,00fh,013h
	defb 027h,03fh,03fh,032h,015h,00fh,007h,007h
	defb 005h,007h,007h,000h,000h,0c0h,0e0h,0f0h
	defb 0e8h,0e4h,0fch,07ch,0bch,0f8h,0f0h,0f0h
	defb 090h,0f0h,0f0h,000h,000h,001h,00eh,01eh
	defb 03eh,023h,027h,02fh,01fh,00fh,004h,006h
	defb 006h,007h,004h,000h,000h,0c0h,020h,030h
	defb 038h,07ch,06ch,0c4h,0e4h,088h,070h,030h
	defb 070h,0f0h,010h,000h,000h,007h
	defb 004h,00fh			; 4 x 0Fh
	defb 084h			; copy 4
	defb 00eh,007h,00fh,00fh
	defb 003h,007h			; 3 x 07h
	defb 082h			; copy 2
	defb 004h,003h
	defb 003h,000h			; 3 x 00h
	defb 002h,080h			; 2 x 80h
	defb 084h			; copy 4
	defb 0e0h,010h,008h,0f8h
	defb 003h,0f0h			; 3 x F0h
	defb 094h			; copy 20
	defb 0e0h,040h,0c0h,0e0h,000h,000h,007h,009h
	defb 008h,009h,00bh,00bh,007h,009h,00eh,004h
	defb 007h,004h,007h,003h
	defb 003h,000h			; 3 x 00h
	defb 002h,080h			; 2 x 80h
	defb 08dh			; copy 13
	defb 0e0h,0f0h,0f8h,0f8h,090h,0d0h,090h,020h
	defb 0c0h,0c0h,020h,003h,003h
	defb 005h,007h			; 5 x 07h
	defb 002h,003h			; 2 x 03h
	defb 08bh			; copy 11
	defb 002h,003h,00ch,01fh,01fh,007h,000h,0e0h
	defb 0e0h,0c0h,0c0h
	defb 004h,080h			; 4 x 80h
	defb 003h,0c0h			; 3 x C0h
	defb 099h			; copy 25
	defb 0e0h,0f8h,0f0h,0c0h,000h,002h,002h,004h
	defb 004h,005h,004h,004h,002h,002h,003h,002h
	defb 00fh,01fh,01fh,007h,000h,020h,020h,040h
	defb 040h
	defb 004h,080h			; 4 x 80h
	defb 003h,040h			; 3 x 40h
	defb 095h			; copy 21
	defb 060h,0f8h,0f0h,0c0h,000h,007h,00fh,00fh
	defb 01fh,01fh,01eh,01eh,00eh,016h,01eh,02eh
	defb 07fh,07fh,003h,000h,000h
	defb 004h,0e0h			; 4 x E0h
	defb 003h,0f0h			; 3 x F0h
	defb 099h			; copy 25
	defb 078h,058h,02ch,03ch,0ceh,0feh,0f8h,000h
	defb 000h,006h,00ah,00ah,011h,011h,016h,012h
	defb 00eh,01ah,012h,036h,07fh,07fh,003h,000h
	defb 000h
	defb 004h,020h			; 4 x 20h
	defb 08ah			; copy 10
	defb 010h,090h,090h,048h,068h,034h,024h,0f6h
	defb 0feh,0f8h
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 007h
	defb 003h,00fh			; 3 x 0Fh
	defb 087h			; copy 7
	defb 0efh,09fh,04ch,0afh,07fh,01fh,00fh
	defb 003h,003h			; 3 x 03h
	defb 003h,000h			; 3 x 00h
	defb 084h			; copy 4
	defb 080h,0e0h,090h,008h
	defb 003h,0f0h			; 3 x F0h
	defb 003h,0e0h			; 3 x E0h
	defb 093h			; copy 19
	defb 060h,0e0h,0e0h,000h,000h,007h,009h,008h
	defb 009h,0ebh,0fbh,077h,0f0h,07ch,013h,00fh
	defb 002h,003h,002h
	defb 003h,000h			; 3 x 00h
	defb 089h			; copy 9
	defb 080h,0e0h,0f0h,0f8h,090h,010h,030h,060h
	defb 0a0h
	defb 003h,0e0h			; 3 x E0h
	defb 084h			; copy 4
	defb 020h,000h,000h,007h
	defb 003h,00fh			; 3 x 0Fh
	defb 08ah			; copy 10
	defb 00eh,00fh,007h,007h,00fh,03fh,07fh,07fh
	defb 002h,001h
	defb 003h,000h			; 3 x 00h
	defb 084h			; copy 4
	defb 080h,0c0h,020h,01ch
	defb 006h,0ffh			; 6 x FFh
	defb 093h			; copy 19
	defb 0b8h,070h,0c0h,000h,000h,007h,009h,008h
	defb 009h,00bh,00bh,007h,005h,009h,033h,04fh
	defb 07eh,003h,001h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 080h,0c0h,0e0h,0fch,0e3h,030h,011h,08dh
	defb 0cfh,09fh,078h,0f0h,0c0h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 007h,00fh,00fh,01fh,07fh,0ffh,07fh,01ch
	defb 007h
	defb 006h,000h			; 6 x 00h
	defb 082h			; copy 2
	defb 0fch,01fh
	defb 005h,0ffh			; 5 x FFh
	defb 083h			; copy 3
	defb 078h,0f0h,0c0h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 007h,009h,008h,015h,063h,09fh,07ch,01fh
	defb 007h
	defb 006h,000h			; 6 x 00h
	defb 08ch			; copy 12
	defb 0fch,0f3h,090h,089h,045h,08fh,01fh,0f8h
	defb 0f0h,0c0h,000h,081h
	defb 005h,0ffh			; 5 x FFh
	defb 081h			; copy 1
	defb 07fh
	defb 009h,000h			; 9 x 00h
	defb 087h			; copy 7
	defb 0c0h,0e0h,0f8h,0fch,0feh,0f8h,080h
	defb 009h,000h			; 9 x 00h
	defb 087h			; copy 7
	defb 081h,07eh,011h,00fh,080h,0c1h,07fh
	defb 009h,000h			; 9 x 00h
	defb 087h			; copy 7
	defb 0c0h,060h,0f8h,00ch,0b6h,0f8h,080h
	defb 008h,000h			; 8 x 00h
	defb 084h			; copy 4
	defb 020h,0f8h,070h,050h
	defb 01ch,000h			; 28 x 00h
	defb 084h			; copy 4
	defb 090h,060h,060h,090h
	defb 01ch,000h			; 28 x 00h
	defb 089h			; copy 9
	defb 003h,007h,00ch,00dh,00eh,01eh,03bh,059h
	defb 06eh
	defb 003h,075h			; 3 x 75h
	defb 08dh			; copy 13
	defb 077h,05fh,03fh,01fh,0c0h,020h,030h,070h
	defb 0b0h,078h,0dch,092h,0bdh
	defb 003h,06dh			; 3 x 6Dh
	defb 08dh			; copy 13
	defb 055h,09bh,0eeh,0dch,003h,004h,00bh,00bh
	defb 00dh,01fh,027h,067h,053h
	defb 003h,05bh			; 3 x 5Bh
	defb 08dh			; copy 13
	defb 059h,069h,02dh,019h,0c0h,0e0h,0d0h,0d0h
	defb 070h,0f8h,0e4h,0eeh,0cbh
	defb 003h,09bh			; 3 x 9Bh
	defb 099h			; copy 25
	defb 0bbh,077h,036h,03ch,01fh,01ch,01dh,009h
	defb 006h,008h,00ah,00eh,00eh,002h,007h,009h
	defb 00bh,00fh,000h,000h,0f4h,0f4h,0e4h,048h
	defb 0f8h
	defb 004h,0c8h			; 4 x C8h
	defb 002h,0ffh			; 2 x FFh
	defb 099h			; copy 25
	defb 0feh,0f8h,0e0h,000h,000h,011h,013h,013h
	defb 00fh,007h,00fh,00dh,009h,009h,005h,007h
	defb 00eh,00ch,00fh,000h,000h,00ch,00ch,01ch
	defb 0b8h
	defb 005h,0f8h			; 5 x F8h
	defb 087h			; copy 7
	defb 0ffh,0cfh,0feh,0f8h,0e0h,000h,000h
	defb 000h
	defb 002h,008h,080h,0d0h	; reverse 8 rows, tile 80h to D0h
	defb 000h				; end
; 6E5Ch. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_6e5c:
	defb 08eh			; copy 14
	defb 000h,001h,001h,013h,00fh,01eh,015h,011h
	defb 058h,05fh,04fh,027h,001h,00fh
	defb 005h,000h			; 5 x 00h
	defb 08ah			; copy 10
	defb 0c8h,070h,030h,03ch,038h,07ah,0fah,0f2h
	defb 0e4h,088h
	defb 004h,000h			; 4 x 00h
	defb 002h,001h			; 2 x 01h
	defb 08ah			; copy 10
	defb 013h,00ch,009h,01bh,01fh,01fh,00fh,008h
	defb 007h,001h
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 0c8h,0f0h,0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 084h			; copy 4
	defb 0e8h,050h,0e0h,080h
	defb 005h,000h			; 5 x 00h
	defb 002h,001h			; 2 x 01h
	defb 08ch			; copy 12
	defb 013h,02fh,00eh,015h,091h,018h,08fh,097h
	defb 047h,000h,000h,006h
	defb 004h,000h			; 4 x 00h
	defb 099h			; copy 25
	defb 0c8h,070h,030h,03ah,038h,079h,0f9h,0f0h
	defb 0c2h,00ch,000h,080h,000h,000h,001h,001h
	defb 013h,00ch,009h,01bh,01fh,01fh,00fh,007h
	defb 001h
	defb 007h,000h			; 7 x 00h
	defb 083h			; copy 3
	defb 0c8h,0f0h,0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 083h			; copy 3
	defb 0f0h,0e0h,040h
	defb 003h,000h			; 3 x 00h
	defb 000h
	defb 000h				; end
; 6ED1h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_6ed1:
	defb 091h			; copy 17
	defb 007h,00eh,010h,01fh,030h,04fh,080h,0d8h
	defb 090h,0f0h,0f0h,0f8h,0ffh,0f0h,077h,02fh
	defb 000h
	defb 003h,080h			; 3 x 80h
	defb 086h			; copy 6
	defb 0e0h,010h,008h,048h,048h,078h
	defb 003h,0f8h			; 3 x F8h
	defb 002h,07ch			; 2 x 7Ch
	defb 08bh			; copy 11
	defb 03ch,007h,009h,01fh,01fh,03fh,07fh,0ffh
	defb 0a7h,0ffh,09fh
	defb 004h,0bfh			; 4 x BFh
	defb 083h			; copy 3
	defb 058h,030h,000h
	defb 003h,080h			; 3 x 80h
	defb 082h			; copy 2
	defb 0e0h,0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 003h,0d8h			; 3 x D8h
	defb 0bch			; copy 60
	defb 0c8h,0ech,0fch,0fch,037h,03fh,05fh,04dh
	defb 049h,059h,079h,078h,058h,068h,068h,07fh
	defb 03fh,003h,000h,000h,06ch,0feh,0fch,0b4h
	defb 014h,090h,0b0h,0f0h,0f0h,090h,0b0h,0d8h
	defb 0dch,0f8h,000h,000h,028h,022h,067h,075h
	defb 079h,069h,059h,078h,078h,058h,058h,07fh
	defb 03fh,003h,000h,000h,0ach,01eh,01ch,054h
	defb 0f4h,0f0h,0d0h,090h
	defb 003h,0f0h			; 3 x F0h
	defb 083h			; copy 3
	defb 0b8h,0bch,0f8h
	defb 004h,000h			; 4 x 00h
	defb 08eh			; copy 14
	defb 007h,008h,01fh,030h,040h,098h,0d8h,0f0h
	defb 0f8h,0efh,0f8h,077h,03fh,02dh
	defb 003h,000h			; 3 x 00h
	defb 002h,080h			; 2 x 80h
	defb 09bh			; copy 27
	defb 060h,010h,008h,048h,078h,0f8h,0f8h,078h
	defb 03ch,0bch,0dch,000h,000h,007h,00fh,01fh
	defb 03fh,07fh,0f7h,0f7h,0bfh,0bfh,0afh,0bfh
	defb 058h,030h,032h
	defb 003h,000h			; 3 x 00h
	defb 002h,080h			; 2 x 80h
	defb 0a6h			; copy 38
	defb 0e0h,0f0h,0f8h,0f8h,0c8h,0d8h,0d8h,0c8h
	defb 0ech,07ch,03ch,027h,027h,03fh,03fh,02dh
	defb 025h,035h,01fh,01fh,017h,01ah,01ch,000h
	defb 000h,01fh,00fh,03ch,0beh,0fch,094h,0b4h
	defb 020h,0e0h,0a0h,020h,020h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 097h			; copy 23
	defb 0e0h,0c0h,038h,03bh,027h,02fh,035h,03dh
	defb 02dh,017h,01fh,01fh,016h,01ch,000h,000h
	defb 01fh,00fh,0dch,05eh,0dch,0f4h,054h
	defb 005h,0e0h			; 5 x E0h
	defb 081h			; copy 1
	defb 0c0h
	defb 003h,000h			; 3 x 00h
	defb 0cfh			; copy 79
	defb 0e0h,0c0h,003h,007h,004h,007h,00fh,013h
	defb 013h,019h,016h,01ch,01ch,07eh,03fh,03eh
	defb 07dh,07bh,080h,040h,0a0h,0e0h,0f8h,0c4h
	defb 0c4h,082h,012h,01eh,03eh,03eh,0feh,01ah
	defb 0cch,064h,003h,004h,007h,007h,00ch,01eh
	defb 01fh,017h,01dh,017h,017h,077h,037h,027h
	defb 06eh,07ch,080h,0c0h,060h,0e0h,0f8h,0fch
	defb 0fch,0feh,0feh,0f2h,0f2h,0fah,0fah,0f6h
	defb 03ch,09ch,07dh,069h,0fbh,077h,05eh,056h
	defb 01eh,01eh,012h,01ah,01ch,037h,01fh
	defb 003h,000h			; 3 x 00h
	defb 09dh			; copy 29
	defb 0d8h,0dch,0ech,06ch,06ch,07ch,02ch,03ch
	defb 038h,024h,03ch,0f4h,0eeh,07ch,000h,000h
	defb 07ah,06eh,0f5h,07bh,052h,05ah,016h,01eh
	defb 01eh,016h,014h,02fh,01fh
	defb 003h,000h			; 3 x 00h
	defb 08eh			; copy 14
	defb 0a8h,0a4h,0d4h,054h,054h,044h,034h,024h
	defb 038h,03ch,02ch,0ech,0f6h,07ch
	defb 003h,000h			; 3 x 00h
	defb 0c9h			; copy 73
	defb 003h,004h,004h,00ch,017h,017h,03bh,077h
	defb 03ch,03ch,07eh,07bh,072h,065h,0e7h,000h
	defb 080h,040h,020h,0b8h,0e4h,0c2h,0c2h,091h
	defb 01fh,01fh,037h,0feh,01ch,0c8h,0e8h,000h
	defb 003h,007h,007h,00fh,01fh,01eh,037h,07dh
	defb 037h,037h,067h,06bh,073h,066h,0e4h,000h
	defb 080h,0c0h,0e0h,078h,0fch,07eh,0feh,0ffh
	defb 0f9h,0fdh,0f5h,0fah,0fch,038h,018h,07ch
	defb 04dh,049h,009h,00bh,00fh,007h,007h,003h
	defb 002h
	defb 003h,003h			; 3 x 03h
	defb 09bh			; copy 27
	defb 000h,007h,00fh,0cch,0ech,0ech,0fch,07ch
	defb 078h,0f8h,0e8h,0c8h,070h,040h,0c0h,080h
	defb 000h,0f8h,0fch,07bh,04ah,04eh,00fh,00fh
	defb 009h,005h,004h
	defb 003h,003h			; 3 x 03h
	defb 08bh			; copy 11
	defb 002h,003h,000h,007h,00fh,034h,094h,0d4h
	defb 0e4h,044h,048h
	defb 003h,0f8h			; 3 x F8h
	defb 08ah			; copy 10
	defb 0f0h,0c0h,040h,080h,000h,0f8h,0fch,003h
	defb 007h,005h
	defb 003h,007h			; 3 x 07h
	defb 093h			; copy 19
	defb 00bh,00fh,00fh,00eh,016h,03fh,07fh,07eh
	defb 0e7h,0a3h,080h,040h,020h,0e0h,0f0h,088h
	defb 084h,020h,022h
	defb 003h,01fh			; 3 x 1Fh
	defb 0cbh			; copy 75
	defb 0fah,026h,0bch,0dch,003h,004h,006h,007h
	defb 004h,00dh,00fh,00bh,00ah,00bh,017h,03bh
	defb 077h,07fh,0e6h,0a4h,080h,0c0h,0e0h,0e0h
	defb 0f0h,0f8h,0fch,0feh,0feh,0f9h,0f9h,0f3h
	defb 0e6h,0feh,07ch,03ch,009h,013h,017h,027h
	defb 02fh,02eh,03ch,01ch,01ch,014h,01ah,01ah
	defb 077h,01fh,000h,000h,0dch,09ch,098h,098h
	defb 0b0h,090h,0f0h,0f8h,078h,074h,034h,012h
	defb 0f2h,0ffh,000h,000h,00fh,01dh,019h,03bh
	defb 037h,036h,02ch
	defb 003h,01ch			; 3 x 1Ch
	defb 002h,016h			; 2 x 16h
	defb 092h			; copy 18
	defb 06fh,01fh,000h,000h,0a4h,06ch,068h,068h
	defb 050h,0f0h,090h,098h,078h,06ch,02ch,01eh
	defb 0eeh,0ffh
	defb 003h,000h			; 3 x 00h
	defb 0b5h			; copy 53
	defb 007h,008h,00ah,00bh,007h,00bh,00fh,007h
	defb 006h,007h,00fh,00dh,01eh,01fh,037h,000h
	defb 080h,0c0h,070h,0cch,082h,0a1h,019h,00fh
	defb 00fh,01fh,01fh,0ffh,01eh,088h,008h,000h
	defb 007h,00fh,00dh,00fh,00ch,00fh,00bh,006h
	defb 007h,007h,00dh,00fh,01fh,01eh,035h,000h
	defb 080h,0c0h,0f0h,0fch,0feh
	defb 003h,0ffh			; 3 x FFh
	defb 003h,0fdh			; 3 x FDh
	defb 09dh			; copy 29
	defb 0f9h,0feh,0f8h,0f8h,02bh,016h,036h,026h
	defb 02fh,03dh,01fh,00bh,009h,005h,00dh,00eh
	defb 000h,000h,00fh,01fh,038h,070h,060h,0e0h
	defb 060h,0a0h,0e0h,0a0h,0a0h
	defb 003h,0d0h			; 3 x D0h
	defb 0a4h			; copy 36
	defb 0e0h,000h,0f8h,0fch,02dh,01bh,02bh,03bh
	defb 037h,025h,01fh,00fh,00fh,007h,00bh,00eh
	defb 000h,000h,00fh,01fh,0c8h,090h,0a0h,020h
	defb 0a0h,060h,060h,0e0h,0e0h,0b0h,0f0h,0b0h
	defb 0e0h,000h,0f8h,0fch
	defb 000h
	defb 002h,008h,080h,0a0h	; reverse 8 rows, tile 80h to A0h
	defb 000h				; end
; 71D2h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_71d2:
	defb 002h,000h			; 2 x 00h
	defb 08ch			; copy 12
	defb 001h,003h,003h,07eh,0b2h,042h,022h,018h
	defb 007h,006h,008h,007h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,040h,040h,07eh,031h,002h,004h,018h
	defb 060h,020h,010h,0e0h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 001h,002h,002h,07fh,0cdh,07dh,03dh,01fh
	defb 006h,005h,00fh,007h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,0c0h,0feh,0cfh,0feh,0fch,0f8h
	defb 0e0h,0e0h,0f0h,0e0h
	defb 003h,000h			; 3 x 00h
	defb 08ch			; copy 12
	defb 001h,003h,003h,006h,00ah,01ah,032h,044h
	defb 05fh,026h,008h,007h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,040h,040h,060h,010h,018h,004h,024h
	defb 052h,02ah,014h,0e0h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 001h,002h,002h,007h,00dh,015h,02dh,07fh
	defb 07eh,025h,00fh,007h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,0c0h,0e0h,0f0h,0e8h,0fch,0fch
	defb 0deh,0eeh,0f4h,0e0h
	defb 005h,000h			; 5 x 00h
	defb 0a6h			; copy 38
	defb 001h,002h,012h,02ch,02dh,024h,020h,024h
	defb 02ch,012h,002h,001h,000h,000h,040h,0a0h
	defb 060h,060h,020h,020h,0f8h,01ch,004h,038h
	defb 060h,060h,020h,020h,0a0h,040h,000h,000h
	defb 001h,003h,013h,03fh,036h,03bh
	defb 003h,03fh			; 3 x 3Fh
	defb 091h			; copy 17
	defb 013h,003h,001h,000h,000h,040h,0e0h,0a0h
	defb 0a0h,0e0h,0e0h,038h,0e4h,0fch,0f8h,0a0h
	defb 0a0h
	defb 003h,0e0h			; 3 x E0h
	defb 090h			; copy 16
	defb 040h,000h,003h,004h,002h,00ah,017h,016h
	defb 012h,010h,012h,015h,00ah,004h,009h,006h
	defb 003h,000h			; 3 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,060h,010h,0fch,00eh,002h,01ch
	defb 010h,060h,040h,080h
	defb 003h,000h			; 3 x 00h
	defb 08eh			; copy 14
	defb 003h,007h,003h,00bh,01fh,01bh,01dh,01fh
	defb 01fh,01dh,00bh,007h,00fh,006h
	defb 003h,000h			; 3 x 00h
	defb 08ch			; copy 12
	defb 080h,040h,0a0h,0f0h,01ch,0f2h,0feh,0fch
	defb 0f0h,0a0h,0c0h,080h
	defb 004h,000h			; 4 x 00h
	defb 089h			; copy 9
	defb 001h,002h,003h,006h,00eh,00ch,008h,006h
	defb 004h
	defb 003h,002h			; 3 x 02h
	defb 081h			; copy 1
	defb 001h
	defb 004h,000h			; 4 x 00h
	defb 002h,080h			; 2 x 80h
	defb 096h			; copy 22
	defb 040h,020h,020h,030h,070h,070h,0f0h,0e0h
	defb 0e0h,0c0h,080h,000h,000h,001h,003h,002h
	defb 005h,009h,00bh,00fh,005h,007h
	defb 003h,003h			; 3 x 03h
	defb 081h			; copy 1
	defb 001h
	defb 004h,000h			; 4 x 00h
	defb 002h,080h			; 2 x 80h
	defb 083h			; copy 3
	defb 0c0h,0e0h,0e0h
	defb 004h,0f0h			; 4 x F0h
	defb 002h,0e0h			; 2 x E0h
	defb 082h			; copy 2
	defb 0c0h,080h
	defb 003h,000h			; 3 x 00h
	defb 08bh			; copy 11
	defb 001h,002h,006h,00ch,008h,00ah,004h,004h
	defb 002h,002h,001h
	defb 006h,000h			; 6 x 00h
	defb 08bh			; copy 11
	defb 080h,040h,020h,030h,030h,070h,070h,0e0h
	defb 0c0h,0c0h,080h
	defb 004h,000h			; 4 x 00h
	defb 08bh			; copy 11
	defb 001h,003h,005h,00bh,00fh,00dh,007h,007h
	defb 003h,003h,001h
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 080h,0c0h,0e0h
	defb 004h,0f0h			; 4 x F0h
	defb 084h			; copy 4
	defb 0e0h,0c0h,0c0h,080h
	defb 003h,000h			; 3 x 00h
	defb 08eh			; copy 14
	defb 001h,002h,003h,004h,006h,009h,00ah,00eh
	defb 00fh,009h,006h,003h,003h,001h
	defb 003h,000h			; 3 x 00h
	defb 002h,080h			; 2 x 80h
	defb 002h,040h			; 2 x 40h
	defb 099h			; copy 25
	defb 020h,0a0h,0b0h,0b0h,030h,070h,0f0h,060h
	defb 0c0h,000h,000h,001h,003h,002h,007h,005h
	defb 00fh,00dh,00bh,00bh,00fh,005h,003h,003h
	defb 001h
	defb 003h,000h			; 3 x 00h
	defb 002h,080h			; 2 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 002h,0e0h			; 2 x E0h
	defb 005h,0f0h			; 5 x F0h
	defb 094h			; copy 20
	defb 0e0h,0c0h,000h,001h,002h,003h,002h,004h
	defb 006h,008h,00bh,00ch,00eh,00bh,005h,007h
	defb 005h,003h,000h,000h
	defb 003h,080h			; 3 x 80h
	defb 002h,040h			; 2 x 40h
	defb 082h			; copy 2
	defb 020h,030h
	defb 003h,0b0h			; 3 x B0h
	defb 090h			; copy 16
	defb 060h,0e0h,0c0h,080h,000h,001h,003h,002h
	defb 003h,007h,005h,00fh,00dh,00bh,00bh,00fh
	defb 003h,007h			; 3 x 07h
	defb 083h			; copy 3
	defb 003h,000h,000h
	defb 003h,080h			; 3 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 081h			; copy 1
	defb 0e0h
	defb 004h,0f0h			; 4 x F0h
	defb 002h,0e0h			; 2 x E0h
	defb 082h			; copy 2
	defb 0c0h,080h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 018h,034h,04bh,033h,015h,013h,008h,007h
	defb 000h,00dh,007h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0c0h,0a0h,078h,084h,078h,0c0h,0a0h,0dch
	defb 0f8h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 018h,02ch,077h,03ch,01eh,01fh,00fh,007h
	defb 001h,00fh,007h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0c0h,060h,0d8h,0fch,0f8h,0c0h,0e0h,0fch
	defb 0f8h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 00ch,01ah,027h,013h,015h,013h,008h,007h
	defb 000h,00eh,007h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0c0h,0b8h,064h,098h,060h,0c0h,040h,0f8h
	defb 0f0h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 00ch,016h,03bh,01ch,01eh,01fh,00fh,007h
	defb 000h,00fh,007h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0c0h,078h,0dch,0f8h,0e0h,0c0h,0c0h,0f8h
	defb 0f0h
	defb 006h,000h			; 6 x 00h
	defb 084h			; copy 4
	defb 001h,003h,003h,001h
	defb 00ch,000h			; 12 x 00h
	defb 084h			; copy 4
	defb 080h,0c0h,0c0h,080h
	defb 00bh,000h			; 11 x 00h
	defb 081h			; copy 1
	defb 003h
	defb 003h,007h			; 3 x 07h
	defb 081h			; copy 1
	defb 003h
	defb 00bh,000h			; 11 x 00h
	defb 081h			; copy 1
	defb 0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 081h			; copy 1
	defb 0c0h
	defb 00bh,000h			; 11 x 00h
	defb 086h			; copy 6
	defb 003h,007h,00fh,00fh,007h,003h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 0c0h,0e0h,0f0h,0f0h,0e0h,0c0h
	defb 005h,000h			; 5 x 00h
	defb 000h
	defb 001h,004h,040h,0a0h	; copy 4 rows, tile 40h to A0h
	defb 002h,004h,050h,0b0h	; reverse 4 rows, tile 50h to B0h
	defb 002h,004h,080h,0c0h	; reverse 4 rows, tile 80h to C0h
	defb 000h				; end
; 7463h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_7463:
	defb 087h			; copy 7
	defb 000h,004h,00fh,00fh,007h,00fh,00fh
	defb 003h,01fh			; 3 x 1Fh
	defb 08dh			; copy 13
	defb 00fh,007h,002h,002h,004h,008h,000h,080h
	defb 0c0h,0c0h,080h,0c0h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 083h			; copy 3
	defb 0a0h,0e0h,0c0h
	defb 004h,000h			; 4 x 00h
	defb 09ch			; copy 28
	defb 004h,00bh,008h,004h,008h,00bh,010h,010h
	defb 018h,00ah,007h,002h,002h,004h,008h,000h
	defb 080h,040h,040h,080h,040h,040h,0e0h,020h
	defb 020h,0e0h,0e0h,0c0h
	defb 005h,000h			; 5 x 00h
	defb 081h			; copy 1
	defb 004h
	defb 005h,00fh			; 5 x 0Fh
	defb 002h,01fh			; 2 x 1Fh
	defb 085h			; copy 5
	defb 017h,00fh,007h,002h,001h
	defb 003h,000h			; 3 x 00h
	defb 081h			; copy 1
	defb 080h
	defb 004h,0c0h			; 4 x C0h
	defb 004h,0e0h			; 4 x E0h
	defb 094h			; copy 20
	defb 0c0h,080h,000h,000h,0c0h,000h,000h,004h
	defb 00bh,00ch,008h,00bh,00ch,010h,010h,01ah
	defb 00fh,007h,002h,001h
	defb 003h,000h			; 3 x 00h
	defb 08eh			; copy 14
	defb 080h,040h,0c0h,040h,040h,020h,020h,060h
	defb 0e0h,0c0h,080h,000h,000h,0c0h
	defb 005h,000h			; 5 x 00h
	defb 08ah			; copy 10
	defb 001h,003h,007h,007h,00bh,00bh,00fh,00fh
	defb 00bh,005h
	defb 003h,000h			; 3 x 00h
	defb 084h			; copy 4
	defb 020h,018h,004h,0e4h
	defb 003h,0f8h			; 3 x F8h
	defb 086h			; copy 6
	defb 0b8h,0b4h,0fch,0e8h,0f0h,080h
	defb 006h,000h			; 6 x 00h
	defb 08ah			; copy 10
	defb 001h,002h,004h,007h,00dh,00ch,00ah,00ch
	defb 00eh,005h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 020h,018h,004h,0e4h,018h,028h,0c8h,068h
	defb 07ch,0ach,078h,0f0h,080h
	defb 006h,000h			; 6 x 00h
	defb 08ah			; copy 10
	defb 001h,003h,007h,007h,00fh,00bh,00fh,00fh
	defb 007h,003h
	defb 003h,000h			; 3 x 00h
	defb 084h			; copy 4
	defb 002h,00ch,010h,0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 087h			; copy 7
	defb 0f4h,0bch,0f8h,0f8h,0e8h,0d0h,030h
	defb 005h,000h			; 5 x 00h
	defb 08ah			; copy 10
	defb 001h,002h,004h,004h,00eh,00dh,008h,00eh
	defb 006h,003h
	defb 003h,000h			; 3 x 00h
	defb 08eh			; copy 14
	defb 002h,00ch,010h,0f0h,018h,028h,048h,0ech
	defb 07ch,028h,0e8h,0f8h,0f0h,030h
	defb 004h,000h			; 4 x 00h
	defb 088h			; copy 8
	defb 008h,037h,077h,0ffh,0ffh,07fh,037h,01fh
	defb 009h,000h			; 9 x 00h
	defb 088h			; copy 8
	defb 0c0h,0e0h,0f0h,0f1h,0f2h,0bch,0d0h,060h
	defb 007h,000h			; 7 x 00h
	defb 088h			; copy 8
	defb 008h,03fh,06ch,0a8h,0c5h,07ah,03fh,01fh
	defb 009h,000h			; 9 x 00h
	defb 088h			; copy 8
	defb 0c0h,020h,0d0h,011h,032h,07ch,0f0h,060h
	defb 007h,000h			; 7 x 00h
	defb 088h			; copy 8
	defb 010h,02fh,06fh,07fh,0ffh,0ffh,03ah,00fh
	defb 009h,000h			; 9 x 00h
	defb 087h			; copy 7
	defb 080h,0c0h,0e0h,0e6h,069h,0f0h,0c0h
	defb 008h,000h			; 8 x 00h
	defb 088h			; copy 8
	defb 010h,03fh,058h,061h,08ah,0f7h,03fh,00fh
	defb 009h,000h			; 9 x 00h
	defb 087h			; copy 7
	defb 080h,040h,0a0h,026h,0a9h,0f0h,0c0h
	defb 004h,000h			; 4 x 00h
	defb 000h
	defb 002h,004h,060h,070h	; reverse 4 rows, tile 60h to 70h
	defb 000h				; end
; 75B0h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_75b0:
	defb 0aah			; copy 42
	defb 003h,007h,00eh,00fh,03fh,07fh,09fh,090h
	defb 05fh,034h,017h,012h,012h,036h,038h,01fh
	defb 09ch,05ch,07ch,03ch,0fch,0feh,0f1h,011h
	defb 0f9h,059h,0dfh,05fh,05eh,0deh,03eh,0fch
	defb 003h,004h,009h,008h,03fh,058h,0f9h,0ffh
	defb 07fh,03fh
	defb 003h,01fh			; 3 x 1Fh
	defb 002h,03fh			; 2 x 3Fh
	defb 083h			; copy 3
	defb 01fh,09ch,0dch
	defb 003h,0fch			; 3 x FCh
	defb 08eh			; copy 14
	defb 032h,03fh,0ffh,0f7h,0ffh,0ffh,0f3h,0f2h
	defb 0feh,0feh,0fch,003h,007h,007h
	defb 003h,00fh			; 3 x 0Fh
	defb 0b1h			; copy 49
	defb 01fh,01ch,0f8h,030h,0f6h,0ffh,0ffh,07fh
	defb 03fh,01eh,0c0h,060h,060h,0beh,0ffh,0ffh
	defb 0fdh,0c9h,043h,0fdh,0ddh,0c9h,0c1h,0eah
	defb 0feh,03ch,003h,004h,004h,008h,00fh,009h
	defb 016h,01fh,0ffh,0ffh,0f9h,0ffh,0d1h,043h
	defb 027h,01eh,0c0h,0e0h,0e0h,07eh,0f1h,0c3h
	defb 07fh
	defb 003h,0ffh			; 3 x FFh
	defb 091h			; copy 17
	defb 0ebh,0ffh,0ffh,0feh,0feh,03ch,007h,00eh
	defb 00ch,01eh,01fh,017h,01fh,03fh,03bh,013h
	defb 0feh
	defb 004h,0ffh			; 4 x FFh
	defb 08ch			; copy 12
	defb 03fh,080h,0c0h,0feh,07bh,0e5h,0ffh,0ffh
	defb 033h,015h,015h,0f5h
	defb 003h,0feh			; 3 x FEh
	defb 09dh			; copy 29
	defb 0fch,0c0h,007h,009h,00bh,011h,01fh,01ch
	defb 013h,02fh,03eh,01eh,0fdh,0ffh,098h,0c0h
	defb 0f1h,03fh,080h,0c0h,0feh,0e7h,0fbh,0f1h
	defb 09fh,0ffh,0fbh,0fbh,03bh
	defb 003h,0feh			; 3 x FEh
	defb 088h			; copy 8
	defb 0fch,0c0h,003h,007h,006h,00fh,00fh,002h
	defb 003h,00fh			; 3 x 0Fh
	defb 0f7h			; copy 119
	defb 017h,01fh,07eh,0cfh,03fh,0ffh,03fh,0c0h
	defb 060h,07eh,03dh,0e7h,0ffh,0fdh,0c3h,0fbh
	defb 07bh,043h,046h,0ffh,0ffh,0fch,0f0h,003h
	defb 004h,005h,008h,00fh,007h,00ch,00dh,00bh
	defb 01fh,01fh,07fh,0ffh,0feh,0f8h,03fh,0c0h
	defb 0e0h,0feh,0e3h,0f9h,0bdh,0e7h,0ffh,0b7h
	defb 0a7h,0ffh,0feh,0ffh,01fh,03ch,0f0h,003h
	defb 007h,01eh,01fh,017h,01dh,01fh,027h,03bh
	defb 079h,06dh,05ch,07eh,07fh,03bh,01bh,0c0h
	defb 060h,038h,078h,0e8h,078h,0fch,0c2h,0eah
	defb 0d9h,0a5h,011h,03fh,0feh,0ffh,0ffh,003h
	defb 004h,01dh,018h,01fh,01fh,014h,03eh,027h
	defb 04fh,05eh,07fh,07fh,04fh,02fh,01fh,0c0h
	defb 0e0h,0f8h,0a8h,0f8h,0f8h,064h,0feh,0d6h
	defb 0a7h,07bh,0ffh,0ffh,0e2h,007h,03fh
	defb 01dh,000h			; 29 x 00h
	defb 083h			; copy 3
	defb 008h,01ch,014h
	defb 01dh,000h			; 29 x 00h
	defb 083h			; copy 3
	defb 008h,014h,01ch
	defb 014h,000h			; 20 x 00h
	defb 088h			; copy 8
	defb 020h,030h,03ch,037h,00ch,033h,00ch,003h
	defb 018h,000h			; 24 x 00h
	defb 088h			; copy 8
	defb 020h,030h,02ch,03bh,00fh,033h,00ch,003h
	defb 00dh,000h			; 13 x 00h
	defb 086h			; copy 6
	defb 0c0h,0ffh,0ech,0ffh,000h,0ffh
	defb 01ah,000h			; 26 x 00h
	defb 086h			; copy 6
	defb 0c0h,0ffh,0b3h,0ffh,000h,0ffh
	defb 026h,000h			; 38 x 00h
	defb 086h			; copy 6
	defb 013h,01eh,01bh,00ch,003h,00ch
	defb 01ah,000h			; 26 x 00h
	defb 086h			; copy 6
	defb 013h,01dh,017h,00ch,003h,00ch
	defb 005h,000h			; 5 x 00h
	defb 002h,00bh			; 2 x 0Bh
	defb 002h,00fh			; 2 x 0Fh
	defb 084h			; copy 4
	defb 00bh,00fh,00fh,00eh
	defb 008h,000h			; 8 x 00h
	defb 082h			; copy 2
	defb 0feh,0f8h
	defb 00eh,000h			; 14 x 00h
	defb 002h,00fh			; 2 x 0Fh
	defb 002h,00bh			; 2 x 0Bh
	defb 002h,00fh			; 2 x 0Fh
	defb 082h			; copy 2
	defb 00bh,00eh
	defb 008h,000h			; 8 x 00h
	defb 082h			; copy 2
	defb 0feh,0f8h
	defb 00eh,000h			; 14 x 00h
	defb 000h
	defb 002h,006h,048h,090h	; reverse 6 rows, tile 48h to 90h
	defb 002h,006h,070h,0a8h	; reverse 6 rows, tile 70h to A8h
	defb 000h				; end
; 7762h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_7762:
	defb 0ffh			; copy 127
	defb 000h,001h,003h,002h,002h,00fh,01dh,03ch
	defb 03ch,078h,07ch,034h,006h,006h,007h,006h
	defb 000h,0c0h,0a0h,020h,070h,078h,0dch,01eh
	defb 09eh,08fh,09fh,016h,0b0h,070h,0f0h,030h
	defb 000h,001h,002h,003h,003h,00fh,017h,027h
	defb 027h,04fh,04fh,037h,007h,005h,007h,005h
	defb 000h,0c0h,060h,0e0h,0f0h,0f8h,0f4h,0f2h
	defb 0f2h,0f9h,0f9h,0f6h,0f0h,090h,0f0h,0d0h
	defb 005h,00ah,00dh,00bh,00bh,00fh,009h,00bh
	defb 009h,00bh,007h,00fh,00bh,00bh,007h,000h
	defb 0d8h,0e8h,0f8h,0f8h,0e8h,0e8h,050h,050h
	defb 070h,078h,0fch,0fch,0f8h,0e0h,080h,000h
	defb 006h,00dh,00ah,00ch,00dh,00bh,00fh,00dh
	defb 00fh,00dh,007h,009h,00dh,00dh,007h,000h
	defb 038h,098h,0c8h,0c8h,0f8h,0d8h,060h,070h
	defb 070h,058h,0cch,0fch,0f8h,0e0h,080h
	defb 08ah			; copy 10
	defb 000h,005h,00bh,00ch,00fh,00bh,009h,00bh
	defb 00dh,007h
	defb 003h,00fh			; 3 x 0Fh
	defb 081h			; copy 1
	defb 007h
	defb 003h,000h			; 3 x 00h
	defb 09dh			; copy 29
	defb 0d0h,028h,0b8h,0f8h,0c8h,0e8h,058h,078h
	defb 068h,048h,0f8h,0f8h,0dch,0dch,07ch,038h
	defb 006h,00ch,00bh,009h,00fh,00fh,00dh,00bh
	defb 007h,00dh,009h,00fh,007h
	defb 003h,000h			; 3 x 00h
	defb 090h			; copy 16
	defb 030h,0d8h,0c8h,0c8h,0f8h,0f8h,068h,048h
	defb 058h,078h,0f8h,0d8h,0ech,0ech,07ch,038h
	defb 004h,000h			; 4 x 00h
	defb 09ch			; copy 28
	defb 003h,006h,007h,008h,01ch,03eh,03eh,07eh
	defb 07ch,037h,006h,007h,060h,0f0h,0b0h,078h
	defb 0f8h,07ch,0ech,004h,00ch,048h,050h,050h
	defb 010h,0f0h,030h,0f0h
	defb 004h,000h			; 4 x 00h
	defb 096h			; copy 22
	defb 003h,005h,007h,00fh,017h,027h,027h,047h
	defb 04fh,037h,005h,007h,060h,090h,0d0h,048h
	defb 0f8h,0e4h,0f4h,0fch,0fch,0f8h
	defb 004h,0f0h			; 4 x F0h
	defb 0d8h			; copy 88
	defb 0d0h,0f0h,000h,001h,003h,002h,002h,00fh
	defb 019h,03dh,03fh,03eh,03eh,03ch,01eh,006h
	defb 007h,006h,000h,0c0h,0a0h,020h,020h,0bch
	defb 0eeh,0ceh,0deh,0beh,07eh,07eh,03ch,078h
	defb 0f0h,030h,000h,001h,002h,003h,003h,00eh
	defb 017h,027h,027h,029h,023h,027h,01fh,005h
	defb 007h,005h,000h,0c0h,060h,0e0h,0e0h,07ch
	defb 076h,0f2h,072h,0f2h,0dah,0c2h,0e4h,098h
	defb 0f0h,0d0h,00ch,00fh,00bh,009h,009h,00fh
	defb 00bh,009h,00dh,007h,007h,00fh,00fh,00bh
	defb 007h,000h,0f8h,0d8h,0c8h,0c8h,0d8h,058h
	defb 003h,070h			; 3 x 70h
	defb 0adh			; copy 45
	defb 078h,0f8h,0f0h,0e0h,0c0h,000h,000h,00bh
	defb 008h,00ch,00eh,00eh,009h,00dh,00fh,00bh
	defb 005h,007h,00dh,009h,00dh,007h,000h,008h
	defb 0a8h,0b8h,0f8h,0e8h,068h,050h,070h,070h
	defb 048h,0f8h,0f0h,0e0h,0c0h,000h,000h,006h
	defb 00dh,00fh,00bh,009h,00fh
	defb 003h,007h			; 3 x 07h
	defb 002h,00fh			; 2 x 0Fh
	defb 082h			; copy 2
	defb 007h,001h
	defb 003h,000h			; 3 x 00h
	defb 09dh			; copy 29
	defb 030h,0f8h,0e8h,0d8h,0c8h,048h,068h,068h
	defb 0f8h,0e8h,0f0h,0f8h,0fch,0dch,078h,000h
	defb 005h,00ah,008h,00dh,00fh,009h,005h,007h
	defb 007h,009h,00fh,007h,001h
	defb 003h,000h			; 3 x 00h
	defb 096h			; copy 22
	defb 0d0h,008h,098h,0a8h,0b8h,078h,058h,058h
	defb 0c8h,0d8h,0f0h,0d8h,0cch,0ech,078h,000h
	defb 000h,001h,003h,002h,006h,00fh
	defb 003h,01dh			; 3 x 1Dh
	defb 002h,01eh			; 2 x 1Eh
	defb 002h,00fh			; 2 x 0Fh
	defb 09ah			; copy 26
	defb 009h,007h,006h,000h,0c0h,0a0h,020h,030h
	defb 0b8h,0ech,0cch,0cch,08eh,01ch,010h,030h
	defb 0b0h,0f0h,030h,000h,001h,002h,003h,007h
	defb 00eh,01bh
	defb 004h,013h			; 4 x 13h
	defb 002h,009h			; 2 x 09h
	defb 0a5h			; copy 37
	defb 00fh,007h,005h,000h,0c0h,060h,0e0h,0f0h
	defb 078h,074h,0f4h,07ch,0fah,0fch,0f0h,0f0h
	defb 050h,0f0h,0d0h,000h,003h,007h,004h,004h
	defb 007h,007h,01fh,03ch,07eh,07fh,07fh,00eh
	defb 006h,007h,006h,000h,080h
	defb 003h,040h			; 3 x 40h
	defb 09dh			; copy 29
	defb 0e0h,090h,078h,0e8h,0e8h,0f8h,0d0h,030h
	defb 060h,0e0h,060h,000h,003h,004h,007h,007h
	defb 004h,005h,01fh,027h,04fh,049h,07ch,00fh
	defb 005h,007h,005h,000h,080h
	defb 003h,0c0h			; 3 x C0h
	defb 091h			; copy 17
	defb 0e0h,0f0h,0f8h,098h,098h,018h,030h,0f0h
	defb 0a0h,0e0h,0a0h,006h,004h,005h,004h,006h
	defb 003h
	defb 003h,002h			; 3 x 02h
	defb 002h,003h			; 2 x 03h
	defb 086h			; copy 6
	defb 002h,003h,005h,007h,000h,060h
	defb 003h,0e0h			; 3 x E0h
	defb 002h,0f0h			; 2 x F0h
	defb 082h			; copy 2
	defb 0f8h,078h
	defb 003h,0f8h			; 3 x F8h
	defb 08ah			; copy 10
	defb 0dch,0fch,0f8h,0e0h,000h,005h,007h,006h
	defb 007h,005h
	defb 004h,003h			; 4 x 03h
	defb 0a7h			; copy 39
	defb 002h,003h,003h,002h,006h,007h,000h,0a0h
	defb 020h,060h,060h,050h,050h,038h,0a8h,068h
	defb 078h,0e8h,07ch,07ch,0f8h,0e0h,000h,009h
	defb 016h,016h,026h,02fh,02fh,03fh,017h,017h
	defb 01fh,01fh,017h,02fh,03fh,001h,000h
	defb 005h,060h			; 5 x 60h
	defb 09bh			; copy 27
	defb 0f0h,030h,030h,0b0h,0f0h,0f0h,0d8h,0fch
	defb 0bch,0f8h,000h,00eh,01bh,01bh,03bh,033h
	defb 037h,027h,01bh,01bh,01fh,013h,01bh,037h
	defb 03fh,001h,000h
	defb 005h,0a0h			; 5 x A0h
	defb 081h			; copy 1
	defb 010h
	defb 003h,0d0h			; 3 x D0h
	defb 086h			; copy 6
	defb 090h,0f0h,0e8h,0cch,0dch,0f8h
	defb 003h,000h			; 3 x 00h
	defb 003h,001h			; 3 x 01h
	defb 087h			; copy 7
	defb 07fh,0ffh,0fdh,07eh,002h,001h,001h
	defb 005h,000h			; 5 x 00h
	defb 091h			; copy 17
	defb 0e0h,0d0h,010h,010h,0fch,0f2h,0e7h,0efh
	defb 07fh,07fh,03fh,09fh,086h,0cch,0fch,000h
	defb 000h
	defb 003h,001h			; 3 x 01h
	defb 087h			; copy 7
	defb 07fh,083h,0a3h,07fh,003h,001h,001h
	defb 005h,000h			; 5 x 00h
	defb 08fh			; copy 15
	defb 0e0h,030h,0f0h,0f0h,03ch,07eh,0fdh,0b9h
	defb 0f9h,0e5h,0e1h,0f9h,0feh,0b4h,0fch
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 001h,003h,002h,007h,009h,03fh,07fh,07eh
	defb 03ch,006h,006h,007h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 0e0h,0f0h,0b0h,0f8h,09ch,01eh,01eh,01fh
	defb 01fh,03fh,07dh,0f9h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 001h,002h,003h,006h,00fh,031h,047h,04fh
	defb 03fh,007h,005h,007h
	defb 004h,000h			; 4 x 00h
	defb 0cch			; copy 76
	defb 0e0h,030h,070h,078h,074h,0f2h,0f2h,0f9h
	defb 0f9h,0fdh,09bh,0ffh,00ah,00dh,010h,013h
	defb 037h,02fh,026h,05fh,05dh,04fh,07eh,0bah
	defb 072h,0f3h,0e1h,000h,03fh,05eh,0dch,08ch
	defb 09ch,0dch,098h,0b8h,070h,0f0h,060h,0c0h
	defb 040h,0c0h,080h,000h,00dh,00ah,01fh,01dh
	defb 02bh,033h,03eh,067h,06dh,07fh,07fh,0dbh
	defb 093h,0f3h,0e1h,000h,0dfh,0aeh,02ch,07ch
	defb 06ch,0ach,0e8h,058h,090h,030h,0e0h,040h
	defb 0c0h,0c0h,080h,000h
	defb 000h
	defb 002h,008h,080h,0b0h	; reverse 8 rows, tile 80h to B0h
	defb 000h				; end
; 7AD8h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_7ad8:
	defb 0b1h			; copy 49
	defb 001h,003h,002h,003h,00fh,01bh,029h,069h
	defb 070h,0aeh,0d8h,09ah,0f5h,097h,0e6h,007h
	defb 0c0h,060h,060h,0e0h,0b8h,0ech,064h,0c2h
	defb 0c6h,0b1h,0ddh,0d9h,07fh,0fbh,03fh,0f8h
	defb 001h,002h,003h,003h,00eh,01fh,037h,077h
	defb 07fh,0dfh,0bfh,0fdh,0f6h,0f7h,0a5h,006h
	defb 0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 097h			; copy 23
	defb 0f8h,0fch,0fch,0feh,0feh,0ffh,0bbh,0ffh
	defb 0ffh,0fdh,0ddh,018h,006h,00ah,00ch,00eh
	defb 00ch,00bh,007h,007h,006h,000h,003h
	defb 003h,00fh			; 3 x 0Fh
	defb 09dh			; copy 29
	defb 007h,001h,048h,0f8h,0d4h,0dch,0dch,0ach
	defb 02ch,03ch,034h,03ch,0f6h,0ffh,0f7h,0f3h
	defb 0feh,0f8h,005h,00dh,00bh,009h,00bh,00dh
	defb 007h,007h,006h,000h,003h
	defb 003h,00fh			; 3 x 0Fh
	defb 0adh			; copy 45
	defb 007h,001h,0b8h,0c8h,0ech,0e4h,0e4h,0b4h
	defb 034h,03ch,02ch,03ch,0eeh,0e7h,0efh,0efh
	defb 0feh,0f8h,005h,006h,006h,00ch,00ch,00eh
	defb 009h,00fh,00dh,00fh,00bh,00fh,01bh,013h
	defb 00fh,003h,0e8h,028h,0e4h,0d4h,0d4h,0f4h
	defb 0fch,03ch,018h,000h,0f8h
	defb 003h,0feh			; 3 x FEh
	defb 095h			; copy 21
	defb 0fch,0f0h,006h,005h,005h,00bh,00bh,009h
	defb 00fh,00fh,00bh,00fh,00dh,009h,01dh,01dh
	defb 00fh,003h,018h,0d8h,0dch
	defb 003h,0ech			; 3 x ECh
	defb 085h			; copy 5
	defb 0e4h,03ch,018h,000h,0f8h
	defb 003h,0feh			; 3 x FEh
	defb 083h			; copy 3
	defb 0fch,0f0h,001h
	defb 003h,003h			; 3 x 03h
	defb 0b4h			; copy 52
	defb 007h,00fh,00ch,00eh,019h,018h,01ch,033h
	defb 036h,03bh,01dh,00fh,0c0h,060h,030h,0f0h
	defb 0f0h,070h,038h,078h,054h,0b4h,094h,054h
	defb 0a4h,0f8h,0a0h,020h,001h,002h,002h,003h
	defb 007h,00dh,00bh,00bh,017h,01fh,013h,02fh
	defb 02fh,037h,01ah,00fh,0c0h,0e0h,0f0h,0f0h
	defb 0d0h,0f0h,0e8h,0f8h
	defb 003h,0f4h			; 3 x F4h
	defb 087h			; copy 7
	defb 0b4h,064h,0f8h,0e0h,0e0h,008h,00eh
	defb 003h,007h			; 3 x 07h
	defb 002h,005h			; 2 x 05h
	defb 007h,00fh			; 7 x 0Fh
	defb 096h			; copy 22
	defb 007h,001h,020h,0a0h,020h,090h,090h,0d0h
	defb 090h,0c0h,0e0h,0a0h,0c0h,0f0h,07ch,0beh
	defb 0feh,0fch,00fh,00dh,006h,006h
	defb 003h,007h			; 3 x 07h
	defb 003h,00fh			; 3 x 0Fh
	defb 0d6h			; copy 86
	defb 00bh,00ah,00eh,00fh,007h,001h,0e0h,060h
	defb 0e0h,070h,070h,030h,070h,020h,0e0h,060h
	defb 0c0h,070h,0fch,07eh,0feh,0fch,00fh,00ah
	defb 00eh,00fh,00ch,00eh,019h,01ah,03eh,074h
	defb 078h,07fh,037h,03fh,00fh,003h,010h,068h
	defb 068h,0e4h,0fch,0b4h,034h,03ch,030h,03ch
	defb 034h,0fah,0ffh,0ffh,0feh,0f8h,00fh,00dh
	defb 009h,008h,00bh,009h,017h,016h,03eh,06ch
	defb 048h,04fh,02fh,03fh,00fh,003h,0f0h,0d8h
	defb 0d8h,0dch,0e4h,0ach,03ch,03ch,028h,024h
	defb 02ch,0f6h,0ffh,0ffh,0feh,0f8h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 01fh,01bh,00fh,017h,02fh,02fh,03bh,015h
	defb 01fh,00fh,004h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 00eh,09fh,09fh,096h,03eh,06eh,09eh,0fch
	defb 03ch,0f8h,0f8h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 01fh,015h,009h,01bh,037h,033h,025h,01ah
	defb 010h,00bh,007h
	defb 005h,000h			; 5 x 00h
	defb 097h			; copy 23
	defb 00eh,093h,097h,09eh,026h,076h,0e6h,00ch
	defb 0dch,0d8h,038h,005h,00fh,00ch,013h,036h
	defb 07fh,0beh,0beh,0fbh,0ddh,07ch,038h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 078h,0f8h,0fch,09ch,0eeh,07fh,0f7h,077h
	defb 07fh,0eeh,0fch,038h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 006h,00bh,00fh,01ch,029h,043h,0dfh,0ffh
	defb 09bh,0edh,07ch,038h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 098h,0f8h,00ch,06ch,036h,0a7h,01bh,09bh
	defb 0a3h,0d6h,0fch,038h
	defb 004h,000h			; 4 x 00h
	defb 000h
	defb 000h				; end
; 7CC8h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_7cc8:
	defb 006h,000h			; 6 x 00h
	defb 006h,001h			; 6 x 01h
	defb 094h			; copy 20
	defb 003h,002h,001h,000h,03eh,073h,06fh,033h
	defb 023h,0f7h,038h,010h,087h,0cch,0e9h,0ffh
	defb 0bdh,05fh,0ffh,0e3h
	defb 006h,000h			; 6 x 00h
	defb 006h,001h			; 6 x 01h
	defb 002h,003h			; 2 x 03h
	defb 087h			; copy 7
	defb 001h,000h,03eh,05fh,077h,02fh,03ch
	defb 004h,0ffh			; 4 x FFh
	defb 097h			; copy 23
	defb 07fh,03eh,0ffh,07eh,0feh,0ffh,0e3h,00eh
	defb 017h,033h,0cdh,033h,0ceh,032h,011h,0c1h
	defb 063h,037h,0ffh,07fh,0ffh,0fch,0cfh
	defb 00ah,000h			; 10 x 00h
	defb 003h,080h			; 3 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 088h			; copy 8
	defb 080h,00eh,019h,03fh,0f3h,0cfh,0feh,0feh
	defb 003h,0ffh			; 3 x FFh
	defb 086h			; copy 6
	defb 0fdh,0f9h,0ffh,0f9h,0f7h,0cfh
	defb 00ah,000h			; 10 x 00h
	defb 003h,080h			; 3 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 081h			; copy 1
	defb 080h
	defb 007h,000h			; 7 x 00h
	defb 005h,001h			; 5 x 01h
	defb 094h			; copy 20
	defb 003h,006h,007h,003h,00eh,01fh,019h,03bh
	defb 033h,077h,098h,000h,047h,0ech,0e9h,0ffh
	defb 0fdh,0beh,0ffh,0c3h
	defb 007h,000h			; 7 x 00h
	defb 005h,001h			; 5 x 01h
	defb 08ah			; copy 10
	defb 002h,005h,007h,003h,00eh,013h,01fh,037h
	defb 02ch,07fh
	defb 003h,0ffh			; 3 x FFh
	defb 097h			; copy 23
	defb 07fh,03eh,0ffh,07eh,0ffh,0ffh,0c3h,00eh
	defb 01fh,017h,0f9h,02ah,0d9h,038h,007h,0c1h
	defb 063h,03fh,0ffh,07fh,0ffh,0ffh,0f0h
	defb 003h,000h			; 3 x 00h
	defb 081h			; copy 1
	defb 080h
	defb 004h,0c0h			; 4 x C0h
	defb 08eh			; copy 14
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,0f2h,07eh
	defb 00eh,019h,01bh,0ffh,0ddh,0e6h
	defb 003h,0ffh			; 3 x FFh
	defb 002h,0feh			; 2 x FEh
	defb 004h,0ffh			; 4 x FFh
	defb 081h			; copy 1
	defb 0f0h
	defb 003h,000h			; 3 x 00h
	defb 081h			; copy 1
	defb 080h
	defb 004h,0c0h			; 4 x C0h
	defb 088h			; copy 8
	defb 080h,040h,020h,090h,0f8h,0e4h,0deh,07eh
	defb 004h,000h			; 4 x 00h
	defb 09ch			; copy 28
	defb 008h,03ch,07fh,07fh,0ffh,0c3h,000h,01fh
	defb 03fh,030h,000h,000h,03eh,073h,06fh,033h
	defb 023h,037h,078h,0d0h,087h,08ch,0e9h,0ffh
	defb 0ffh,0feh,01fh,001h
	defb 004h,000h			; 4 x 00h
	defb 093h			; copy 19
	defb 008h,03ch,043h,048h,0fch,0c3h,000h,01fh
	defb 03fh,030h,000h,000h,03eh,05fh,077h,02fh
	defb 03ch,03fh,07fh
	defb 003h,0ffh			; 3 x FFh
	defb 096h			; copy 22
	defb 0feh,0ffh,0fch,0fdh,01fh,001h,00eh,017h
	defb 033h,0cdh,033h,0ceh,032h,011h,0c1h,063h
	defb 037h,0ffh,07fh,0ffh,0fch,0cfh
	defb 00ah,000h			; 10 x 00h
	defb 003h,080h			; 3 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 088h			; copy 8
	defb 080h,00eh,019h,03fh,0f3h,0cfh,0feh,0feh
	defb 003h,0ffh			; 3 x FFh
	defb 086h			; copy 6
	defb 0fdh,0f9h,0ffh,0f9h,0f7h,0cfh
	defb 00ah,000h			; 10 x 00h
	defb 003h,080h			; 3 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 081h			; copy 1
	defb 080h
	defb 009h,000h			; 9 x 00h
	defb 004h,001h			; 4 x 01h
	defb 093h			; copy 19
	defb 000h,001h,000h,03eh,073h,06fh,033h,023h
	defb 037h,038h,060h,083h,014h,09ch,0ffh,07eh
	defb 09fh,0f3h,07fh
	defb 009h,000h			; 9 x 00h
	defb 004h,001h			; 4 x 01h
	defb 08bh			; copy 11
	defb 000h,001h,000h,03eh,05fh,077h,02fh,03ch
	defb 03fh,03fh,07fh
	defb 003h,0ffh			; 3 x FFh
	defb 095h			; copy 21
	defb 03fh,09fh,0e3h,0ffh,07fh,00eh,017h,033h
	defb 0cdh,033h,0ceh,032h,011h,0e1h,033h,097h
	defb 0ffh,0bfh,07fh,0fch,0cfh
	defb 00ah,000h			; 10 x 00h
	defb 003h,080h			; 3 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 088h			; copy 8
	defb 080h,00eh,019h,03fh,0f3h,0cfh,0feh,0feh
	defb 003h,0ffh			; 3 x FFh
	defb 086h			; copy 6
	defb 07dh,0f9h,07fh,0f9h,0f7h,0cfh
	defb 00ah,000h			; 10 x 00h
	defb 003h,080h			; 3 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 087h			; copy 7
	defb 080h,000h,000h,020h,0e2h,0feh,0e0h
	defb 01ch,000h			; 28 x 00h
	defb 084h			; copy 4
	defb 0e0h,03eh,0feh,0e0h
	defb 01ah,000h			; 26 x 00h
	defb 081h			; copy 1
	defb 018h
	defb 003h,008h			; 3 x 08h
	defb 083h			; copy 3
	defb 03ch,01ch,01ch
	defb 019h,000h			; 25 x 00h
	defb 004h,018h			; 4 x 18h
	defb 083h			; copy 3
	defb 03ch,02ch,02ch
	defb 019h,000h			; 25 x 00h
	defb 000h
	defb 002h,008h,040h,090h	; reverse 8 rows, tile 40h to 90h
	defb 000h				; end
; 7E8Ch. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_7e8c:
	defb 088h			; copy 8
	defb 01fh,07ah,07ah,03ah,07ah,07ah,03ah,07ah
	defb 008h,03ah			; 8 x 3Ah
	defb 088h			; copy 8
	defb 0f0h,017h,017h,015h,017h,017h,015h,017h
	defb 004h,014h			; 4 x 14h
	defb 004h,016h			; 4 x 16h
	defb 088h			; copy 8
	defb 010h,025h,025h,065h,065h,025h,065h,065h
	defb 008h,025h			; 8 x 25h
	defb 088h			; copy 8
	defb 010h,0fdh,0fdh,0ffh,0ffh,0fdh,0ffh,0ffh
	defb 004h,0fch			; 4 x FCh
	defb 004h,0feh			; 4 x FEh
	defb 010h,03ah			; 16 x 3Ah
	defb 010h,017h			; 16 x 17h
	defb 010h,025h			; 16 x 25h
	defb 010h,0ffh			; 16 x FFh
	defb 000h
	defb 000h				; end
; 7EC6h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_7ec6:
	defb 0ffh			; copy 127
	defb 003h,00ch,002h,00fh,007h,00fh,017h,02fh
	defb 017h,003h,007h,004h,007h,006h,003h,000h
	defb 0c0h,020h,020h,0e0h,0e0h,0f0h,0e8h,0f4h
	defb 0e8h,0c0h,0a0h,0b0h,03ch,0f8h,0c0h,000h
	defb 003h,00fh,00fh,00ch,007h,004h,01ch,03ch
	defb 014h,004h,004h,007h,004h,005h,003h,000h
	defb 0c0h,0e0h,0e0h,020h,0e0h,020h,038h,03ch
	defb 028h,020h,060h,070h,0fch,0f8h,0c0h,000h
	defb 003h,00ch,002h,00fh,007h,00fh,017h,02fh
	defb 017h,003h,005h,005h,004h,007h,001h,000h
	defb 0c0h,020h,020h,0e0h,0e0h,0f0h,0e8h,0f4h
	defb 0e8h,0c0h,0e0h,030h,0fch,0b8h,0e0h,000h
	defb 003h,00fh,00fh,00ch,007h,004h,01ch,03ch
	defb 014h,004h,006h,006h,007h,007h,001h,000h
	defb 0c0h,0e0h,0e0h,020h,0e0h,020h,038h,03ch
	defb 028h,020h,020h,0f0h,03ch,078h,0e0h
	defb 0ffh			; copy 127
	defb 000h,003h,004h,005h,007h,005h,00fh,016h
	defb 02fh,017h,003h,007h,004h,007h,006h,003h
	defb 000h,0c0h,030h,080h,0f0h,0a0h,0f0h,068h
	defb 0f4h,0e8h,0c0h,0a0h,0b0h,03ch,0f8h,0c0h
	defb 000h,003h,007h,006h,004h,006h,004h,01dh
	defb 03ch,014h,004h,004h,007h,004h,005h,003h
	defb 000h,0c0h,0f0h,070h,030h,060h,020h,0b8h
	defb 03ch,028h,020h,060h,070h,0fch,0f8h,0c0h
	defb 000h,003h,004h,005h,007h,005h,00fh,016h
	defb 02fh,017h,003h,005h,005h,004h,007h,001h
	defb 000h,0c0h,030h,080h,0f0h,0a0h,0f0h,068h
	defb 0f4h,0e8h,0c0h,0e0h,030h,0fch,0b8h,0e0h
	defb 000h,003h,007h,006h,004h,006h,004h,01dh
	defb 03ch,014h,004h,006h,006h,007h,007h,001h
	defb 000h,0c0h,0f0h,070h,030h,060h,020h,0b8h
	defb 03ch,028h,020h,020h,0f0h,03ch,078h
	defb 0abh			; copy 43
	defb 0e0h,000h,003h,00fh,000h,00fh,007h,003h
	defb 005h,007h,003h,001h,003h,003h,007h,006h
	defb 003h,000h,0c0h,020h,020h,0e0h,060h,0c0h
	defb 060h,020h,060h,0c0h,0e0h,060h,0f0h,0f8h
	defb 0e0h,000h,003h,00ch,00fh,00ch,004h,000h
	defb 007h,005h,003h
	defb 003h,002h			; 3 x 02h
	defb 09fh			; copy 31
	defb 006h,005h,003h,000h,0c0h,0e0h,0e0h,060h
	defb 0e0h,040h,0e0h,0e0h,0a0h,020h,060h,0e0h
	defb 0b0h,0f8h,0e0h,000h,003h,00fh,000h,00fh
	defb 007h,003h,005h,007h,003h,001h,003h
	defb 003h,007h			; 3 x 07h
	defb 09ah			; copy 26
	defb 003h,000h,0c0h,020h,020h,0e0h,060h,0c0h
	defb 060h,020h,0e0h,0c0h,0e0h,060h,0f8h,0bch
	defb 0f0h,000h,003h,00ch,00fh,00ch,004h,000h
	defb 007h,005h
	defb 003h,002h			; 3 x 02h
	defb 002h,005h			; 2 x 05h
	defb 093h			; copy 19
	defb 007h,003h,000h,0c0h,0e0h,0e0h,060h,0e0h
	defb 040h,0e0h,0e0h,060h,020h,060h,0e0h,0b8h
	defb 07ch,0f0h,000h
	defb 098h			; copy 24
	defb 038h,04fh,058h,038h,009h,01fh,038h,038h
	defb 01fh,01fh,009h,00eh,00eh,00fh,007h,000h
	defb 070h,0c8h,068h,070h,040h,0e0h,070h,070h
	defb 003h,0e0h			; 3 x E0h
	defb 002h,0f0h			; 2 x F0h
	defb 08eh			; copy 14
	defb 0e0h,000h,000h,038h,077h,06fh,07fh,00fh
	defb 017h,027h,02fh,010h,010h,00eh
	defb 003h,009h			; 3 x 09h
	defb 090h			; copy 16
	defb 007h,000h,070h,0b8h,0d8h,0f8h,0c0h,0a0h
	defb 090h,0d0h,020h,020h,060h,070h,070h,0e0h
	defb 003h,000h			; 3 x 00h
	defb 09ah			; copy 26
	defb 037h,048h,058h,039h,01fh,038h,038h,01fh
	defb 01fh,00eh,00dh,00dh,007h,001h,000h,000h
	defb 0b0h,048h,068h,070h,0e0h,070h,070h,0e0h
	defb 0e0h,060h
	defb 003h,0f0h			; 3 x F0h
	defb 09dh			; copy 29
	defb 0e0h,000h,000h,037h,077h,06fh,07fh,017h
	defb 027h,02fh,010h,010h,009h,00ah,00ah,006h
	defb 001h,000h,000h,0b0h,0b8h,0d8h,0f8h,0a0h
	defb 090h,0d0h,020h,020h,0e0h
	defb 003h,070h			; 3 x 70h
	defb 09ah			; copy 26
	defb 0e0h,000h,038h,04fh,058h,03bh,00fh,018h
	defb 03bh,038h,01ch,01fh,009h,00eh,00eh,00fh
	defb 007h,000h,070h,0c8h,068h,070h,0c0h,060h
	defb 070h,070h
	defb 003h,0e0h			; 3 x E0h
	defb 002h,0f0h			; 2 x F0h
	defb 08eh			; copy 14
	defb 0e0h,000h,000h,038h,077h,06fh,07ch,008h
	defb 017h,024h,02fh,013h,010h,00eh
	defb 003h,009h			; 3 x 09h
	defb 090h			; copy 16
	defb 007h,000h,070h,0b8h,0d8h,0f8h,040h,0a0h
	defb 090h,0d0h,020h,020h,060h,070h,070h,0e0h
	defb 003h,000h			; 3 x 00h
	defb 09ah			; copy 26
	defb 037h,048h,05bh,03fh,018h,03bh,038h,01ch
	defb 01fh,00eh,00dh,00dh,007h,001h,000h,000h
	defb 0b0h,048h,068h,0f0h,060h,070h,070h,0e0h
	defb 0e0h,060h
	defb 003h,0f0h			; 3 x F0h
	defb 09dh			; copy 29
	defb 0e0h,000h,000h,037h,077h,06ch,078h,017h
	defb 024h,02fh,013h,010h,009h,00ah,00ah,006h
	defb 001h,000h,000h,0b0h,0b8h,0d8h,078h,0a0h
	defb 090h,0d0h,020h,020h,0e0h
	defb 003h,070h			; 3 x 70h
	defb 09ah			; copy 26
	defb 0e0h,000h,000h,007h,008h,00ch,00eh,006h
	defb 00bh,00bh,01eh,01dh,00fh,00eh,009h,01fh
	defb 00fh,000h,0e0h,090h,050h,050h,040h,080h
	defb 0c0h,040h
	defb 003h,0e0h			; 3 x E0h
	defb 0bdh			; copy 61
	defb 0c0h,060h,0f0h,0e0h,000h,000h,007h,00fh
	defb 00bh,009h,007h,00fh,00eh,013h,017h,008h
	defb 00dh,00fh,019h,00fh,000h,0e0h,070h,0b0h
	defb 0f0h,0c0h,080h,0c0h,0c0h,060h,020h,060h
	defb 0c0h,0e0h,0f0h,0e0h,000h,000h,007h,008h
	defb 00ch,00eh,006h,00bh,00bh,01eh,01dh,00fh
	defb 00dh,00fh,00fh,007h,000h,000h,060h,090h
	defb 050h,050h,080h,0c0h,040h
	defb 003h,0e0h			; 3 x E0h
	defb 0a5h			; copy 37
	defb 040h,0f0h,0f8h,0e0h,000h,000h,007h,00fh
	defb 00bh,009h,007h,00fh,00eh,013h,017h,008h
	defb 00eh,00bh,00eh,007h,000h,000h,060h,070h
	defb 0b0h,0f0h,080h,0c0h,0c0h,060h,020h,060h
	defb 0c0h,070h,078h,0e0h,000h
	defb 000h
	defb 002h,004h,060h,0a0h	; reverse 4 rows, tile 60h to A0h
	defb 002h,004h,090h,0b0h	; reverse 4 rows, tile 90h to B0h
	defb 000h				; end
; 81D4h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_81d4:
	defb 0a4h			; copy 36
	defb 003h,004h,004h,03ch,047h,07ch,040h,0adh
	defb 0edh,0ddh,069h,004h,00bh,00fh,00bh,014h
	defb 0d8h,038h,038h,07ch,0e2h,07eh,006h,05ah
	defb 07ah,07eh,01ch,020h,0f0h,0f0h,0d0h,010h
	defb 003h,007h,007h,03fh
	defb 003h,07fh			; 3 x 7Fh
	defb 08dh			; copy 13
	defb 0dbh,09bh,0bbh,06fh,007h,00fh,00ch,00fh
	defb 01bh,0d8h,0f8h,0f8h,0fch
	defb 003h,0feh			; 3 x FEh
	defb 0a0h			; copy 32
	defb 0a6h,096h,092h,0fch,0e0h,0f0h,030h,0f0h
	defb 0f0h,010h,011h,01bh,019h,01dh,019h,00fh
	defb 00dh,00fh,00bh,00bh,00fh,00fh,01bh,01fh
	defb 00fh,068h,028h,088h,098h,0c8h,0d8h,078h
	defb 003h,070h			; 3 x 70h
	defb 002h,0f8h			; 2 x F8h
	defb 096h			; copy 22
	defb 0e0h,0c0h,080h,000h,01fh,01fh,015h,017h
	defb 013h,017h,00bh,00bh,00fh,00dh,00dh,009h
	defb 009h,01dh,019h,00fh,098h,0d8h
	defb 004h,0f8h			; 4 x F8h
	defb 0a4h			; copy 36
	defb 078h,070h,070h,050h,0c8h,0f8h,0e0h,0c0h
	defb 080h,000h,01ch,010h,011h,013h,011h,013h
	defb 006h,00eh,00eh,00fh,017h,01fh,00fh,003h
	defb 001h,000h,010h,008h,068h,0a8h,088h,088h
	defb 0c8h,0d0h,0f0h,0b0h
	defb 003h,0f0h			; 3 x F0h
	defb 084h			; copy 4
	defb 0b8h,0f8h,0f0h,01bh
	defb 005h,01fh			; 5 x 1Fh
	defb 003h,00eh			; 3 x 0Eh
	defb 08bh			; copy 11
	defb 00bh,01bh,01fh,00fh,003h,001h,000h,0f0h
	defb 0f8h,098h,0d8h
	defb 003h,0f8h			; 3 x F8h
	defb 083h			; copy 3
	defb 0b0h,0f0h,0d0h
	defb 003h,090h			; 3 x 90h
	defb 0a7h			; copy 39
	defb 0d8h,098h,0f0h,007h,008h,008h,03eh,047h
	defb 07ch,040h,0adh,0edh,0ddh,069h,004h,00bh
	defb 00fh,00bh,014h,098h,0d8h,058h,03ch,0e2h
	defb 07eh,006h,05ah,07ah,07eh,01ch,020h,0f0h
	defb 0f0h,0d0h,010h,007h,00fh,00fh,03fh
	defb 003h,07fh			; 3 x 7Fh
	defb 08dh			; copy 13
	defb 0dbh,09bh,0bbh,06fh,007h,00fh,00ch,00fh
	defb 01bh,098h,0d8h,0d8h,0fch
	defb 003h,0feh			; 3 x FEh
	defb 0adh			; copy 45
	defb 0a6h,096h,092h,0fch,0e0h,0f0h,030h,0f0h
	defb 0f0h,001h,002h,004h,038h,047h,07ch,040h
	defb 0adh,0edh,0ddh,069h,004h,00bh,00fh,00bh
	defb 014h,0d8h,038h,078h,0fch,0e2h,07eh,006h
	defb 05ah,07ah,07eh,01ch,020h,0f0h,0f0h,0d0h
	defb 010h,001h,003h,007h,03fh
	defb 003h,07fh			; 3 x 7Fh
	defb 08dh			; copy 13
	defb 0dbh,09bh,0bbh,06fh,007h,00fh,00ch,00fh
	defb 01bh,0d8h,0f8h,0b8h,0fch
	defb 003h,0feh			; 3 x FEh
	defb 0adh			; copy 45
	defb 0a6h,096h,092h,0fch,0e0h,0f0h,030h,0f0h
	defb 0f0h,001h,002h,003h,03fh,047h,07fh,067h
	defb 067h,06fh,07fh,07fh,03fh,03fh,00fh,00bh
	defb 00bh,0e0h,010h,010h,0fch,0a2h,0beh,0e2h
	defb 0dah,0deh,0bah,0feh,0fch,008h,0f0h,0dch
	defb 00ch,001h,003h,002h,03fh
	defb 003h,07fh			; 3 x 7Fh
	defb 0b0h			; copy 48
	defb 05fh,05eh,07fh,04eh,02eh,03bh,00ch,00fh
	defb 00ch,0e0h,0f0h,0f0h,0fch,0feh,07eh,03eh
	defb 0f6h,032h,07eh,0e6h,004h,0f8h,030h,0fch
	defb 0fch,009h,010h,01ah,019h,019h,007h,00fh
	defb 00dh,00dh,00bh,00fh,00bh,00bh,01fh,013h
	defb 00fh,04ch,08ch,0c8h,0e8h,068h,068h,058h
	defb 003h,070h			; 3 x 70h
	defb 002h,0f8h			; 2 x F8h
	defb 0a6h			; copy 38
	defb 0f0h,0c0h,080h,000h,00eh,01fh,015h,017h
	defb 017h,00bh,00bh,00fh,00bh,00dh,009h,00dh
	defb 00dh,019h,01dh,00fh,0bch,0fch,0f8h,0d8h
	defb 058h,058h,078h,070h,070h,050h,0c8h,0f8h
	defb 0f0h,0c0h,080h,000h,005h,008h
	defb 003h,009h			; 3 x 09h
	defb 002h,00dh			; 2 x 0Dh
	defb 09ah			; copy 26
	defb 009h,007h,007h,00fh,00bh,00fh,007h,001h
	defb 000h,09ch,04ch,04ch,008h,0a8h,0a8h,098h
	defb 058h,068h,078h,0f8h,0f8h,0fch,0fch,0ech
	defb 078h,006h
	defb 004h,00fh			; 4 x 0Fh
	defb 002h,00bh			; 2 x 0Bh
	defb 0fdh			; copy 125
	defb 00fh,007h,005h,00dh,00dh,00fh,007h,001h
	defb 000h,07ch,0bch,0bch,0f8h,0d8h,0d8h,0e8h
	defb 078h,058h,058h,0c8h,0c8h,0dch,0cch,0dch
	defb 078h,001h,002h,002h,03fh,046h,07eh,067h
	defb 067h,06fh,07fh,07fh,03fh,03fh,00fh,00bh
	defb 00bh,0c0h,020h,010h,0fch,0e2h,07eh,0e2h
	defb 0dah,0deh,0bah,0feh,0fch,008h,0f0h,0dch
	defb 00ch,001h,003h,003h,03fh,07fh,07fh,07eh
	defb 05fh,05eh,07fh,04eh,02eh,03bh,00ch,00fh
	defb 00ch,0c0h,0e0h,0f0h,0fch,07eh,0feh,0feh
	defb 0f6h,032h,07eh,0e6h,004h,0f8h,030h,0fch
	defb 0fch,001h,002h,002h,03fh,046h,07fh,067h
	defb 067h,06fh,07fh,07fh,03fh,03fh,00fh,00bh
	defb 00bh,0e0h,010h,090h,0fch,0f2h,07eh,0e2h
	defb 0dah,0deh,0bah,0feh,0fch,008h,0f0h,0dch
	defb 00ch,001h,003h,003h,03fh
	defb 003h,07fh			; 3 x 7Fh
	defb 09ah			; copy 26
	defb 05fh,05eh,07fh,04eh,02eh,03bh,00ch,00fh
	defb 00ch,0e0h,0f0h,070h,0fch,0feh,0beh,0beh
	defb 0f6h,032h,07eh,0e6h,004h,0f8h,030h,0fch
	defb 0fch,000h
	defb 004h,001h			; 4 x 01h
	defb 088h			; copy 8
	defb 08fh,0f1h,0ffh,01fh,009h,00fh,00fh,002h
	defb 003h,001h			; 3 x 01h
	defb 091h			; copy 17
	defb 0e0h,010h,008h,0f8h,0dch,0a2h,0feh,0fah
	defb 072h,064h,0fch,0fch,01ch,0fch,0f8h,0f8h
	defb 000h
	defb 004h,001h			; 4 x 01h
	defb 088h			; copy 8
	defb 08fh,0f1h,0ffh,01fh,009h,009h,00ch,003h
	defb 003h,001h			; 3 x 01h
	defb 098h			; copy 24
	defb 0e0h,0f0h,0f8h,0f8h,03ch,07eh,0f2h,0a6h
	defb 0ceh,0dch,0fch,00ch,0fch,0e4h,008h,0f8h
	defb 003h,002h,003h,003h,002h,003h,003h,002h
	defb 004h,003h			; 4 x 03h
	defb 08dh			; copy 13
	defb 00eh,0feh,0fdh,01fh,048h,0c8h,088h,0d0h
	defb 010h,020h,0e0h,060h,050h
	defb 004h,0f0h			; 4 x F0h
	defb 002h,0feh			; 2 x FEh
	defb 082h			; copy 2
	defb 0f8h,002h
	defb 004h,003h			; 4 x 03h
	defb 002h,002h			; 2 x 02h
	defb 093h			; copy 19
	defb 003h,002h,003h,002h,002h,00fh,0fdh,0fah
	defb 01fh,0b8h,0b8h,078h,030h,0f0h,0e0h,060h
	defb 0e0h,0f0h,070h
	defb 003h,050h			; 3 x 50h
	defb 08ch			; copy 12
	defb 07eh,0feh,0f8h,003h,002h,004h,005h,00ah
	defb 00ah,009h,004h,005h
	defb 003h,007h			; 3 x 07h
	defb 09bh			; copy 27
	defb 03fh,0fbh,0ffh,00fh,00ch,084h,0a4h,0b8h
	defb 098h,0a8h,0f8h,0e8h,0ech,0feh,0beh,0feh
	defb 0f7h,0ffh,0f7h,0feh,002h,003h,007h,006h
	defb 00dh,00dh,00fh
	defb 003h,007h			; 3 x 07h
	defb 097h			; copy 23
	defb 005h,004h,03ch,0fdh,0ffh,00fh,0fch,0fch
	defb 0dch,0c8h,0e8h,0d8h,0c8h,0d8h,0f4h,0e2h
	defb 0b2h,0f2h,0fbh,0fbh,0ebh,0feh,000h
	defb 004h,001h			; 4 x 01h
	defb 088h			; copy 8
	defb 08fh,0f1h,0ffh,01fh,009h,00fh,00fh,002h
	defb 003h,001h			; 3 x 01h
	defb 091h			; copy 17
	defb 0e0h,010h,008h,0f8h,0bch,0e2h,0feh,0fah
	defb 072h,064h,0fch,0fch,01ch,0fch,0f8h,0f8h
	defb 000h
	defb 004h,001h			; 4 x 01h
	defb 088h			; copy 8
	defb 08fh,0f1h,0ffh,01fh,009h,009h,00ch,003h
	defb 003h,001h			; 3 x 01h
	defb 091h			; copy 17
	defb 0e0h,0f0h,0f8h,0f8h,07ch,07eh,0f2h,0a6h
	defb 0ceh,0dch,0fch,00ch,0fch,0e4h,008h,0f8h
	defb 000h
	defb 004h,001h			; 4 x 01h
	defb 088h			; copy 8
	defb 08fh,0f1h,0ffh,01fh,009h,00fh,00fh,002h
	defb 003h,001h			; 3 x 01h
	defb 091h			; copy 17
	defb 0e0h,010h,088h,0f8h,0dch,0e2h,0feh,0fah
	defb 072h,064h,0fch,0fch,01ch,0fch,0f8h,0f8h
	defb 000h
	defb 004h,001h			; 4 x 01h
	defb 088h			; copy 8
	defb 08fh,0f1h,0ffh,01fh,009h,009h,00ch,003h
	defb 003h,001h			; 3 x 01h
	defb 090h			; copy 16
	defb 0e0h,0f0h,078h,0f8h,0bch,03eh,0f2h,0a6h
	defb 0ceh,0dch,0fch,00ch,0fch,0e4h,008h,0f8h
	defb 000h
	defb 002h,00ah,090h,0b8h	; reverse 10 rows, tile 90h to B8h
	defb 000h				; end
; 858Dh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_858d:
	defb 088h			; copy 8
	defb 004h,014h,010h,051h,020h,078h,050h,028h
	defb 003h,002h			; 3 x 02h
	defb 0c2h			; copy 66
	defb 007h,006h,015h,017h,00bh,002h,040h,005h
	defb 042h,046h,067h,02dh,0f3h,0fah,050h,060h
	defb 000h,024h,024h,090h,030h,001h,003h,00fh
	defb 00ch,019h,005h,02fh,017h,01dh,00dh,005h
	defb 000h,001h,002h,000h,004h,0d8h,0bch,0e8h
	defb 0a4h,0a0h,098h,0d2h,00ch,004h,0ach,098h
	defb 0f0h,0d0h,0d0h,068h,0c8h,00ah,007h,002h
	defb 008h,008h,01ch,015h,00eh,008h,00ch,004h
	defb 004h,008h
	defb 003h,000h			; 3 x 00h
	defb 0d0h			; copy 80
	defb 072h,028h,008h,01ch,04ch,024h,00eh,02eh
	defb 00ch,000h,004h,008h,008h,004h,000h,000h
	defb 005h,008h,00dh,017h,017h,002h,00ah,000h
	defb 006h,002h,00bh,01bh,037h,03fh,00fh,001h
	defb 08ch,0d4h,0f4h,060h,032h,01ah,030h,010h
	defb 010h,01ch,0d8h,0f6h,0f7h,0fbh,0ffh,0feh
	defb 008h,000h,008h,008h,055h,018h,033h,004h
	defb 004h,04ch,056h,004h,028h,002h,00ah,003h
	defb 000h,090h,010h,098h,0b8h,01ch,084h,00ah
	defb 040h,0b2h,080h,060h,008h,000h,090h,034h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 007h,00ch,01bh,03bh,033h,029h,03bh,017h
	defb 005h,001h,004h
	defb 005h,000h			; 5 x 00h
	defb 0a8h			; copy 40
	defb 0e0h,078h,0f4h,0bch,04ch,07ch,098h,0e0h
	defb 0f0h,060h,0c0h,005h,00fh,00ah,004h,000h
	defb 010h,004h,00ah,00ch,006h,00ch,00eh,004h
	defb 004h,008h,000h,090h,038h,032h,012h,004h
	defb 006h,00ah,00ch,01ch,018h,020h,020h,010h
	defb 003h,000h			; 3 x 00h
	defb 0ach			; copy 44
	defb 00ah,000h,005h,01bh,01fh,00fh,01ah,004h
	defb 002h,008h,002h,011h,01bh,03bh,037h,01fh
	defb 068h,0c0h,0cch,06ch,078h,038h,034h,010h
	defb 020h,020h,058h,0dch,0efh,0ffh,0feh,0f0h
	defb 004h,004h,006h,006h,04ch,058h,048h,0e0h
	defb 0c1h,073h,030h,018h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 060h,008h,018h,04ch,0c4h,060h,0e8h,0c8h
	defb 00ch,024h,01ch,018h
	defb 004h,000h			; 4 x 00h
	defb 002h,003h			; 2 x 03h
	defb 08ah			; copy 10
	defb 001h,009h,013h,027h,037h,017h,026h,000h
	defb 048h,024h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0e0h,0e0h,0b0h,038h,09ch,014h,016h
	defb 082h,00ah,020h,020h
	defb 006h,000h			; 6 x 00h
	defb 002h,002h			; 2 x 02h
	defb 002h,006h			; 2 x 06h
	defb 08ah			; copy 10
	defb 00dh,000h,008h,008h,018h,038h,025h,001h
	defb 000h,005h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 008h,000h,008h,018h,08ah,08ch,0dch,0c4h
	defb 0c4h,0e8h,0a0h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 008h,009h,002h,00eh,016h,034h,020h,004h
	defb 018h,01eh,01fh,00ah
	defb 006h,000h			; 6 x 00h
	defb 096h			; copy 22
	defb 01ch,034h,020h,030h,010h,000h,038h,038h
	defb 010h,050h,004h,000h,004h,044h,004h,00ch
	defb 058h,0e1h,0c1h,043h,070h,038h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 028h,040h,048h,068h,0c4h,0e0h,070h,010h
	defb 004h,00ch,01ch,008h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 003h,007h,003h,00bh,01bh,033h,027h,016h
	defb 026h,020h,008h,004h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 0c0h,0a0h,0a0h,090h,038h,01ch,08ch,08eh
	defb 08ah,002h,020h,030h
	defb 009h,000h			; 9 x 00h
	defb 08bh			; copy 11
	defb 004h,006h,00eh,000h,010h,008h,018h,034h
	defb 010h,000h,001h
	defb 003h,000h			; 3 x 00h
	defb 002h,010h			; 2 x 10h
	defb 08bh			; copy 11
	defb 018h,030h,090h,080h,008h,008h,09ch,08ch
	defb 0c4h,0c8h,0e0h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 00eh,00bh,001h,000h,01eh,02ch,030h,024h
	defb 008h,00fh,01fh,00eh
	defb 006h,000h			; 6 x 00h
	defb 08ah			; copy 10
	defb 00ch,02ch,038h,030h,014h,000h,070h,038h
	defb 030h,010h
	defb 000h
	defb 000h				; end
; 8773h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_8773:
	defb 086h			; copy 6
	defb 003h,004h,004h,00fh,013h,03fh
	defb 003h,07fh			; 3 x 7Fh
	defb 08dh			; copy 13
	defb 03fh,01fh,00fh,01fh,03fh,02ah,028h,080h
	defb 040h,040h,0c0h,030h,0f8h
	defb 003h,0fch			; 3 x FCh
	defb 098h			; copy 24
	defb 0e4h,0f4h,0f8h,0e0h,0e0h,0a0h,010h,003h
	defb 007h,007h,00fh,01fh,030h,057h,05ch,054h
	defb 034h,017h,008h,01fh,03ch,03dh,03fh,080h
	defb 003h,0c0h			; 3 x C0h
	defb 084h			; copy 4
	defb 0f0h,028h,0a4h,0e4h
	defb 003h,0bch			; 3 x BCh
	defb 089h			; copy 9
	defb 078h,0e0h,060h,060h,0f0h,02dh,019h,00dh
	defb 00bh
	defb 003h,00dh			; 3 x 0Dh
	defb 09dh			; copy 29
	defb 00bh,007h,00dh,009h,00fh,007h,001h,000h
	defb 000h,050h,090h,050h,050h,090h,090h,0d0h
	defb 0d0h,0f0h,090h,090h,0f8h,098h,0f8h,0f0h
	defb 000h,03bh,01fh,00bh,00fh
	defb 003h,00bh			; 3 x 0Bh
	defb 091h			; copy 17
	defb 00fh,007h,00bh,00fh,00fh,007h,001h,000h
	defb 000h,0b0h,070h,0b0h,0b0h,0f0h,0f0h,0b0h
	defb 0b0h
	defb 003h,0f0h			; 3 x F0h
	defb 0bch			; copy 60
	defb 0b8h,0f8h,098h,0f0h,000h,028h,029h,015h
	defb 011h,015h,011h,00bh,00dh,00dh,00fh,009h
	defb 00dh,00dh,00fh,007h,000h,020h,050h,090h
	defb 050h,0d0h,090h,0d0h,0d0h,0f0h,090h,098h
	defb 0f8h,0f0h,0c0h,000h,000h,03fh,03fh,01bh
	defb 01fh,01bh,01fh,00fh,00bh,00bh,00fh,00fh
	defb 00bh,00bh,009h,007h,000h,0e0h,0b0h,070h
	defb 0b0h,0b0h,0f0h,0b0h
	defb 003h,0f0h			; 3 x F0h
	defb 002h,0f8h			; 2 x F8h
	defb 089h			; copy 9
	defb 0f0h,0c0h,000h,000h,003h,004h,004h,01fh
	defb 024h
	defb 007h,03fh			; 7 x 3Fh
	defb 08eh			; copy 14
	defb 01fh,03fh,02ah,028h,088h,078h,058h,0feh
	defb 0fch,0f4h,0f4h,0fch,0fch,0f8h
	defb 005h,0e0h			; 5 x E0h
	defb 0a7h			; copy 39
	defb 020h,003h,007h,007h,01fh,03fh,020h,03dh
	defb 037h,035h,035h,03dh,031h,01fh,03ch,03dh
	defb 03fh,088h,0f8h,0d8h,0feh,0fch,0bch,09ch
	defb 08ch,0cch,078h,060h,0e0h,0e0h,060h,020h
	defb 0e0h,003h,004h,005h,004h,01fh,03eh
	defb 004h,07fh			; 4 x 7Fh
	defb 08ch			; copy 12
	defb 04fh,046h,03eh,00fh,016h,019h,080h,040h
	defb 0c0h,040h,070h,0f8h
	defb 004h,0fch			; 4 x FCh
	defb 087h			; copy 7
	defb 088h,010h,070h,0f8h,068h,0a8h,003h
	defb 003h,007h			; 3 x 07h
	defb 08dh			; copy 13
	defb 01ch,027h,053h,051h,056h,07eh,07fh,07fh
	defb 03fh,00fh,01fh,016h,080h
	defb 003h,0c0h			; 3 x C0h
	defb 094h			; copy 20
	defb 0f0h,0e8h,0a4h,024h,024h,074h,0f8h,0f0h
	defb 0f0h,0f8h,0f8h,078h,010h,019h,01dh,019h
	defb 011h,017h,009h,00bh
	defb 005h,00fh			; 5 x 0Fh
	defb 099h			; copy 25
	defb 007h,001h,000h,068h,0a8h,050h,010h,0d0h
	defb 090h,0d0h,0d0h,0e0h,0e0h,0a0h,0b0h,0f8h
	defb 0b8h,0f0h,000h,01fh,017h,013h,017h,01fh
	defb 01bh
	defb 003h,00fh			; 3 x 0Fh
	defb 0b0h			; copy 48
	defb 009h,00dh,009h,00fh,007h,001h,000h,0b8h
	defb 078h,0b0h,0f0h,0b0h,0f0h,0b0h,0b0h,0e0h
	defb 0a0h,0e0h,0f0h,098h,0d8h,0f0h,000h,019h
	defb 010h,019h,01dh,019h,015h,01bh,009h,00dh
	defb 00fh,00bh,00fh,00bh,00fh,007h,000h,0a8h
	defb 028h,090h,050h,090h,0d0h,0d0h,0a0h,0e0h
	defb 003h,0f0h			; 3 x F0h
	defb 08eh			; copy 14
	defb 0e0h,0c0h,080h,000h,016h,01fh,017h,013h
	defb 017h,01bh,017h,00fh,00bh,00fh
	defb 003h,00dh			; 3 x 0Dh
	defb 0a8h			; copy 40
	defb 009h,007h,000h,078h,0f8h,070h,0b0h,0f0h
	defb 0b0h,0b0h,0e0h,0e0h,0b0h,090h,0f0h,0e0h
	defb 0c0h,080h,000h,027h,03ch,035h,034h,0ffh
	defb 03eh,03fh,053h,058h,07ch,07fh,03fh,00fh
	defb 00ch,00fh,008h,080h,040h,0c0h,040h,078h
	defb 006h,0fch			; 6 x FCh
	defb 003h,0f8h			; 3 x F8h
	defb 089h			; copy 9
	defb 0e8h,028h,027h,03fh,037h,037h,0fch,03fh
	defb 03fh
	defb 003h,07fh			; 3 x 7Fh
	defb 087h			; copy 7
	defb 04bh,038h,00ch,00bh,00fh,00fh,080h
	defb 003h,0c0h			; 3 x C0h
	defb 09dh			; copy 29
	defb 0f8h,0fch,0cch,08ch,09ch,0fch,03ch,068h
	defb 078h,078h,0f8h,0f8h,003h,004h,007h,008h
	defb 006h,005h,007h,00fh,04fh,07fh,0ffh,028h
	defb 01ah,00fh,00fh,00bh,080h
	defb 003h,040h			; 3 x 40h
	defb 081h			; copy 1
	defb 0f8h
	defb 006h,0fch			; 6 x FCh
	defb 096h			; copy 22
	defb 03ch,07ch,0f8h,068h,070h,003h,007h,007h
	defb 00fh,005h,007h,007h,00ah,048h,07eh,0ffh
	defb 03fh,01fh,00fh,00fh,00eh,080h
	defb 003h,0c0h			; 3 x C0h
	defb 0b3h			; copy 51
	defb 0f8h,0e4h,05ch,04ch,08ch,08ch,0dch,0fch
	defb 0fch,0f8h,0d8h,0d0h,00ah,00eh,00fh,00bh
	defb 00eh,00bh,00eh,005h,007h,007h,00dh,00bh
	defb 00fh,006h,003h,000h,050h,0a0h,020h,0a0h
	defb 040h,040h,0a0h,020h,0a0h,0e0h,0b0h,0b0h
	defb 070h,070h,0e0h,000h,00fh,00bh,00ah,00eh
	defb 00bh,00eh,00fh
	defb 003h,007h			; 3 x 07h
	defb 09fh			; copy 31
	defb 00fh,00dh,00fh,007h,003h,000h,0f0h,060h
	defb 0e0h,060h,0c0h,0c0h,060h,0e0h,060h,0e0h
	defb 070h,070h,0b0h,0b0h,0e0h,000h,004h,006h
	defb 008h,00eh,00dh,00bh,009h,00bh,004h
	defb 003h,007h			; 3 x 07h
	defb 08ch			; copy 12
	defb 005h,00bh,00eh,000h,0d0h,060h,0e0h,0e0h
	defb 0a0h,020h,090h,0b0h
	defb 005h,0f0h			; 5 x F0h
	defb 094h			; copy 20
	defb 0c0h,000h,000h,007h,005h,00fh,009h,00bh
	defb 00fh,00fh,00dh,007h,007h,006h,004h,006h
	defb 00dh,00eh,000h,070h
	defb 005h,0e0h			; 5 x E0h
	defb 004h,0f0h			; 4 x F0h
	defb 097h			; copy 23
	defb 0d0h,090h,0f0h,0c0h,000h,000h,013h,01ch
	defb 01fh,018h,07eh,01dh,02fh,027h,031h,029h
	defb 02fh,01fh,00fh,006h,004h,006h,080h
	defb 003h,040h			; 3 x 40h
	defb 081h			; copy 1
	defb 0f0h
	defb 007h,0f8h			; 7 x F8h
	defb 085h			; copy 5
	defb 0f0h,0f8h,068h,070h,013h
	defb 003h,01fh			; 3 x 1Fh
	defb 082h			; copy 2
	defb 07dh,01fh
	defb 005h,03fh			; 5 x 3Fh
	defb 086h			; copy 6
	defb 01ch,00ch,005h,007h,007h,080h
	defb 003h,0c0h			; 3 x C0h
	defb 08ch			; copy 12
	defb 0f0h,0c8h,0f8h,098h,018h,038h,0f8h,0f8h
	defb 070h,038h,0d8h,0d0h
	defb 000h
	defb 002h,008h,080h,0a0h	; reverse 8 rows, tile 80h to A0h
	defb 000h				; end
; 8A5Dh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_8a5d:
	defb 082h			; copy 2
	defb 003h,007h
	defb 003h,00fh			; 3 x 0Fh
	defb 084h			; copy 4
	defb 01fh,020h,05fh,06eh
	defb 004h,077h			; 4 x 77h
	defb 085h			; copy 5
	defb 057h,036h,016h,0c0h,020h
	defb 003h,0f0h			; 3 x F0h
	defb 084h			; copy 4
	defb 0f8h,0c4h,0f2h,0fdh
	defb 004h,0edh			; 4 x EDh
	defb 08ch			; copy 12
	defb 0cbh,0eah,0e4h,003h,004h,008h,008h,00fh
	defb 01ch,03fh,061h,051h
	defb 004h,059h			; 4 x 59h
	defb 08ch			; copy 12
	defb 079h,039h,019h,0c0h,0e0h,010h,010h,0f0h
	defb 038h,0fch,00eh,00bh
	defb 004h,01bh			; 4 x 1Bh
	defb 0a5h			; copy 37
	defb 03fh,01eh,01ch,016h,014h,011h,011h,013h
	defb 00fh,009h,009h,00ah,003h,007h,009h,00fh
	defb 00fh,000h,000h,064h,064h,024h,084h,08ch
	defb 0f8h,0f8h,0c8h,0c8h,0ffh,0ffh,0feh,0f8h
	defb 0e0h,000h,000h,019h,01bh
	defb 003h,01fh			; 3 x 1Fh
	defb 003h,00fh			; 3 x 0Fh
	defb 08dh			; copy 13
	defb 00dh,005h,007h,00eh,008h,00fh,000h,000h
	defb 09ch,09ch,0dch,0fch,0fch
	defb 004h,0f8h			; 4 x F8h
	defb 094h			; copy 20
	defb 0ffh,0cfh,0feh,0f8h,0e0h,000h,000h,014h
	defb 017h,013h,011h,011h,009h,00fh,009h,009h
	defb 00fh,00fh,007h,001h
	defb 003h,000h			; 3 x 00h
	defb 095h			; copy 21
	defb 024h,064h,064h,024h,088h,0f8h,0c8h,088h
	defb 0e8h,0aeh,0ffh,0bfh,09eh,0f8h,000h,000h
	defb 01bh,019h,01dh,01fh,01fh
	defb 005h,00fh			; 5 x 0Fh
	defb 083h			; copy 3
	defb 009h,007h,001h
	defb 003h,000h			; 3 x 00h
	defb 084h			; copy 4
	defb 0dch,09ch,09ch,0dch
	defb 004h,0f8h			; 4 x F8h
	defb 091h			; copy 17
	defb 098h,0deh,0ffh,0cfh,0eeh,0f8h,000h,000h
	defb 003h,007h,00ch,00dh,00eh,01eh,03bh,059h
	defb 06eh
	defb 003h,075h			; 3 x 75h
	defb 08dh			; copy 13
	defb 077h,05fh,03fh,01fh,0c0h,020h,030h,070h
	defb 0b0h,078h,0dch,092h,0bdh
	defb 003h,06dh			; 3 x 6Dh
	defb 08dh			; copy 13
	defb 055h,09bh,0eeh,0dch,003h,004h,00bh,00bh
	defb 00dh,01fh,027h,067h,053h
	defb 003h,05bh			; 3 x 5Bh
	defb 08dh			; copy 13
	defb 059h,069h,02dh,019h,0c0h,0e0h,0d0h,0d0h
	defb 070h,0f8h,0e4h,0eeh,0cbh
	defb 003h,09bh			; 3 x 9Bh
	defb 099h			; copy 25
	defb 0bbh,077h,036h,03ch,01fh,01ch,01dh,009h
	defb 006h,008h,00ah,00eh,00eh,002h,007h,009h
	defb 00bh,00fh,000h,000h,0f4h,0f4h,0e4h,048h
	defb 0f8h
	defb 004h,0c8h			; 4 x C8h
	defb 002h,0ffh			; 2 x FFh
	defb 099h			; copy 25
	defb 0feh,0f8h,0e0h,000h,000h,011h,013h,013h
	defb 00fh,007h,00fh,00dh,009h,009h,005h,007h
	defb 00eh,00ch,00fh,000h,000h,00ch,00ch,01ch
	defb 0b8h
	defb 005h,0f8h			; 5 x F8h
	defb 08dh			; copy 13
	defb 0ffh,0cfh,0feh,0f8h,0e0h,000h,000h,01fh
	defb 01dh,01dh,015h,009h,00fh
	defb 003h,009h			; 3 x 09h
	defb 002h,00fh			; 2 x 0Fh
	defb 082h			; copy 2
	defb 007h,001h
	defb 003h,000h			; 3 x 00h
	defb 094h			; copy 20
	defb 064h,074h,064h,0c4h,0f8h,088h,088h,0a8h
	defb 0e8h,0eeh,0ffh,0dfh,0ceh,0f8h,000h,000h
	defb 011h,013h,013h,01bh
	defb 006h,00fh			; 6 x 0Fh
	defb 083h			; copy 3
	defb 009h,007h,001h
	defb 003h,000h			; 3 x 00h
	defb 084h			; copy 4
	defb 09ch,08ch,09ch,0bch
	defb 003h,0f8h			; 3 x F8h
	defb 096h			; copy 22
	defb 0d8h,098h,0deh,0ffh,0afh,0beh,0f8h,000h
	defb 000h,007h,00bh,008h,00ah,00bh,009h,007h
	defb 00ah,014h,019h,01bh,013h,013h
	defb 003h,017h			; 3 x 17h
	defb 09dh			; copy 29
	defb 080h,040h,0e0h,0e0h,060h,0e0h,010h,068h
	defb 0f4h,0b4h,0bch,0bch,0d4h,0e4h,088h,0d8h
	defb 007h,00ch,00fh,00fh,00ch,00fh,007h,00fh
	defb 01fh,016h,014h,01ch,01ch
	defb 003h,018h			; 3 x 18h
	defb 0b3h			; copy 51
	defb 080h,0c0h,020h,020h,0e0h,0e0h,0f0h,098h
	defb 00ch,06ch,064h,064h,06ch,05ch,0f8h,0f8h
	defb 013h,01bh,019h,00ch,00fh,00bh,009h,009h
	defb 00bh,009h,01fh,017h,01fh,007h,000h,000h
	defb 0c8h,0c8h,088h,010h,0f0h,010h,090h,090h
	defb 018h,0dch,0fch,0bch,07ch,0f8h,0f0h,000h
	defb 01ch,01ch,01eh
	defb 007h,00fh			; 7 x 0Fh
	defb 089h			; copy 9
	defb 01fh,019h,01fh,007h,000h,000h,038h,038h
	defb 078h
	defb 003h,0f0h			; 3 x F0h
	defb 002h,070h			; 2 x 70h
	defb 0bch			; copy 60
	defb 0f8h,0bch,0fch,0dch,09ch,0f8h,0f0h,000h
	defb 013h,01bh,018h,00eh,00dh,004h,006h,006h
	defb 004h,006h,007h,00dh,009h,00fh,001h,000h
	defb 0f0h,0d0h,090h,030h,0e0h,060h,060h,050h
	defb 050h,058h,0fch,0bch,0fch,0f8h,0e0h,000h
	defb 01ch,01ch,01fh,00fh,00fh,007h,005h,005h
	defb 007h,005h,007h,00eh,00eh,00fh,001h,000h
	defb 070h,030h,070h,0f0h
	defb 003h,0e0h			; 3 x E0h
	defb 002h,0f0h			; 2 x F0h
	defb 087h			; copy 7
	defb 0f8h,0fch,0dch,0fch,0f8h,0e0h,000h
	defb 000h
	defb 002h,006h,070h,088h	; reverse 6 rows, tile 70h to 88h
	defb 000h				; end
; 8C91h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_8c91:
	defb 0c6h			; copy 70
	defb 000h,001h,003h,007h,007h,004h,00bh,01eh
	defb 01fh,018h,009h,004h,004h,005h,007h,00dh
	defb 000h,080h,040h,0a0h,0e0h,0a0h,0c0h,060h
	defb 0f0h,018h,058h,0fch,03ch,038h,0e0h,0e0h
	defb 000h,001h,002h,004h,004h,007h,00dh,01fh
	defb 010h,01fh,00eh,007h,007h,006h,007h,00ah
	defb 000h,080h,0c0h,060h,020h,060h,0c0h,0e0h
	defb 010h,0f8h,0e8h,0f4h,0e4h,0f8h,0e0h,020h
	defb 009h,00fh,00dh,00fh,00bh,00bh
	defb 004h,00fh			; 4 x 0Fh
	defb 082h			; copy 2
	defb 007h,003h
	defb 004h,000h			; 4 x 00h
	defb 09ch			; copy 28
	defb 0b0h,070h,0b0h,070h,0d0h,0b0h,0f0h,0b0h
	defb 0d0h,0e0h,090h,0d8h,0f8h,070h,000h,000h
	defb 00eh,008h,00bh,009h,00dh,00fh,009h,00dh
	defb 009h,00fh,007h,003h
	defb 004h,000h			; 4 x 00h
	defb 099h			; copy 25
	defb 050h,090h,050h,090h,030h,0d0h,090h,0d0h
	defb 0b0h,0e0h,0f0h,0b8h,0f8h,070h,000h,000h
	defb 00dh,00fh,009h,00fh,00fh,00dh,00fh,00bh
	defb 00bh
	defb 003h,00fh			; 3 x 0Fh
	defb 08ah			; copy 10
	defb 00bh,00fh,007h,000h,0e0h,0d0h,0b0h,0f0h
	defb 050h,0b0h
	defb 003h,0f0h			; 3 x F0h
	defb 0a5h			; copy 37
	defb 0d8h,0f8h,0f0h,0e0h,080h,000h,000h,00eh
	defb 008h,00eh,009h,009h,00ah,008h,00ch,00dh
	defb 009h,00bh,009h,00dh,00fh,007h,000h,020h
	defb 030h,050h,010h,0b0h,0d0h,090h,0f0h,0b0h
	defb 0b8h,0f8h,0f0h,0e0h,080h
	defb 003h,000h			; 3 x 00h
	defb 0cbh			; copy 75
	defb 003h,007h,00fh,00ch,009h,00dh,01bh,03eh
	defb 04bh,07dh,07ch,03fh,017h,00fh,007h,000h
	defb 080h,040h,0a0h,060h,0a0h,020h,0d0h,098h
	defb 0e8h,048h,078h,0f8h,068h,0f0h,060h,000h
	defb 003h,004h,008h,00bh,00eh,00eh,017h,023h
	defb 07eh,07bh,05fh,027h,01fh,00fh,007h,000h
	defb 080h,0c0h,060h,0a0h,060h,0e0h,0b0h,0f8h
	defb 0b8h,0f8h,0f8h,0e8h,098h,0f0h,0e0h,00fh
	defb 00bh,00dh,00fh,00bh,00fh,007h,00fh,00fh
	defb 01fh,00fh,003h
	defb 004h,000h			; 4 x 00h
	defb 004h,0f0h			; 4 x F0h
	defb 098h			; copy 24
	defb 090h,0f0h,0f0h,0b0h,0e0h,0f0h,0d0h,090h
	defb 0f0h,060h,000h,000h,009h,00dh,00bh,009h
	defb 00fh,009h,007h,00dh,009h,01fh,00fh,003h
	defb 004h,000h			; 4 x 00h
	defb 002h,0d0h			; 2 x D0h
	defb 096h			; copy 22
	defb 090h,010h,0f0h,090h,090h,0d0h,0e0h,0b0h
	defb 0b0h,0f0h,0f0h,060h,000h,000h,00fh,00fh
	defb 009h,00dh,00bh,00dh,00fh,00bh
	defb 003h,007h			; 3 x 07h
	defb 08eh			; copy 14
	defb 00fh,00dh,00fh,007h,000h,060h,0f0h,0d0h
	defb 0f0h,0f0h,0b0h,0d0h,0e0h,0e0h
	defb 003h,0f0h			; 3 x F0h
	defb 0a2h			; copy 34
	defb 0e0h,0c0h,000h,000h,00bh,009h,00fh,00bh
	defb 00ch,00ah,009h,00ch,005h,007h,005h,009h
	defb 00bh,00fh,007h,000h,0e0h,0d0h,0f0h,090h
	defb 090h,0d0h,0b0h,0a0h,0e0h,0b0h,090h,0f0h
	defb 0e0h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 0cbh			; copy 75
	defb 003h,005h,007h,004h,00fh,01eh,017h,00ch
	defb 017h,0feh,0ffh,03fh,01dh,007h,005h,000h
	defb 080h,0c0h,0e0h,060h,020h,0a0h,070h,0b8h
	defb 048h,038h,0f8h,0f0h,0d0h,0e0h,050h,000h
	defb 003h,006h,004h,007h,00ch,015h,01fh,00fh
	defb 01dh,0ffh,0ffh,027h,01eh,006h,006h,000h
	defb 080h,040h,020h,0a0h,0e0h,0e0h,0d0h,0c8h
	defb 0f8h,0e8h,0c8h,090h,030h,020h,0b0h,00bh
	defb 00fh,00bh,00bh,00fh,00bh,007h,007h,00bh
	defb 01fh,01fh,007h
	defb 004h,000h			; 4 x 00h
	defb 08dh			; copy 13
	defb 090h,0f0h,090h,0b0h,0f0h,0b0h,0d8h,0f8h
	defb 0f8h,0dch,0fch,0f8h,0e0h
	defb 003h,000h			; 3 x 00h
	defb 08ch			; copy 12
	defb 00ch,009h,00dh,00dh,009h,00dh,005h,007h
	defb 00dh,013h,01fh,007h
	defb 004h,000h			; 4 x 00h
	defb 08dh			; copy 13
	defb 070h,010h,070h,070h,090h,0d0h,0a8h,0c8h
	defb 0e8h,0ech,09ch,0f8h,0e0h
	defb 003h,000h			; 3 x 00h
	defb 002h,007h			; 2 x 07h
	defb 082h			; copy 2
	defb 003h,002h
	defb 005h,003h			; 5 x 03h
	defb 084h			; copy 4
	defb 002h,005h,00fh,007h
	defb 003h,000h			; 3 x 00h
	defb 087h			; copy 7
	defb 0b0h,070h,0e0h,0e0h,060h,0f0h,0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 083h			; copy 3
	defb 0fch,0f8h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 084h			; copy 4
	defb 004h,005h,002h,003h
	defb 005h,002h			; 5 x 02h
	defb 084h			; copy 4
	defb 003h,006h,00fh,007h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 050h,090h,020h,020h,0e0h,050h,050h,0c8h
	defb 068h,048h,0fch,0f8h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 000h
	defb 002h,006h,0d0h,0e8h	; reverse 6 rows, tile D0h to E8h
	defb 000h				; end
; 8ECAh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_8eca:
	defb 09ch			; copy 28
	defb 001h,002h,002h,004h,007h,018h,03fh,07fh
	defb 07eh,07dh,00fh,00fh,00ah,00fh,006h,006h
	defb 0c0h,020h,020h,060h,0e0h,030h,0f8h,0f8h
	defb 0dch,06ch,0f8h,0e0h
	defb 003h,0d0h			; 3 x D0h
	defb 092h			; copy 18
	defb 0f0h,001h,003h,003h,007h,007h,01fh,027h
	defb 040h,049h,07ah,008h,008h,00dh,008h,009h
	defb 009h,0c0h
	defb 004h,0e0h			; 4 x E0h
	defb 087h			; copy 7
	defb 0f0h,0c8h,008h,024h,0b4h,038h,020h
	defb 003h,030h			; 3 x 30h
	defb 083h			; copy 3
	defb 010h,00bh,009h
	defb 003h,00dh			; 3 x 0Dh
	defb 09dh			; copy 29
	defb 009h,019h,019h,009h,00fh,007h,003h,001h
	defb 001h,000h,000h,0d0h,010h,010h,050h,0d0h
	defb 0d0h,050h,010h,090h,0d0h,0d8h,0d8h,098h
	defb 098h,0f0h,000h,00dh,00fh
	defb 003h,00bh			; 3 x 0Bh
	defb 09dh			; copy 29
	defb 00fh,01fh,01fh,00fh,00fh,007h,003h,001h
	defb 001h,000h,000h,030h,0f0h,0f0h,0b0h,030h
	defb 030h,0b0h,0f0h,0f0h,0b0h,0b8h,0b8h,0f8h
	defb 0f8h,0f0h,000h,006h,00fh
	defb 004h,009h			; 4 x 09h
	defb 082h			; copy 2
	defb 00dh,009h
	defb 005h,00dh			; 5 x 0Dh
	defb 095h			; copy 21
	defb 009h,007h,000h,0f0h,0d0h,010h,050h,010h
	defb 090h,090h,0d0h,098h,098h,0f8h,0f8h,0f0h
	defb 0e0h,080h,000h,009h,009h
	defb 004h,00fh			; 4 x 0Fh
	defb 082h			; copy 2
	defb 00bh,00fh
	defb 005h,00bh			; 5 x 0Bh
	defb 087h			; copy 7
	defb 00fh,007h,000h,010h,030h,0f0h,0b0h
	defb 003h,0f0h			; 3 x F0h
	defb 081h			; copy 1
	defb 0b0h
	defb 004h,0f8h			; 4 x F8h
	defb 0b6h			; copy 54
	defb 0f0h,0e0h,080h,000h,003h,004h,006h,007h
	defb 007h,00bh,01dh,01ch,037h,06bh,048h,03ch
	defb 00bh,00fh,00ch,016h,080h,040h,020h,0a0h
	defb 060h,0d0h,0f8h,074h,0e2h,0fah,0dah,024h
	defb 098h,0d0h,050h,050h,003h,007h,005h,007h
	defb 004h,00eh,017h,01fh,02ch,05ch,07fh,03bh
	defb 00ch,008h,00bh,019h,080h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 091h			; copy 17
	defb 0f0h,0d8h,0dch,0feh,09eh,066h,0fch,078h
	defb 030h,0b0h,0b0h,017h,015h,011h,015h,013h
	defb 00fh
	defb 003h,009h			; 3 x 09h
	defb 08ah			; copy 10
	defb 013h,01fh,00fh,003h,001h,000h,000h,030h
	defb 070h,068h
	defb 003h,0a8h			; 3 x A8h
	defb 090h			; copy 16
	defb 090h,0f0h,0d0h,0d0h,090h,0b0h,0e8h,0f8h
	defb 070h,000h,01bh,01bh,01fh,01bh,01fh,00bh
	defb 003h,00fh			; 3 x 0Fh
	defb 002h,01fh			; 2 x 1Fh
	defb 088h			; copy 8
	defb 00fh,003h,001h,000h,000h,0d0h,090h,098h
	defb 003h,0d8h			; 3 x D8h
	defb 08bh			; copy 11
	defb 0f0h,090h,0b0h,0b0h,0f0h,0d0h,0d8h,0f8h
	defb 070h,000h,011h
	defb 003h,015h			; 3 x 15h
	defb 08dh			; copy 13
	defb 01fh,015h,009h,00dh,009h,009h,00bh,00dh
	defb 01dh,017h,00fh,000h,090h
	defb 004h,030h			; 4 x 30h
	defb 004h,090h			; 4 x 90h
	defb 088h			; copy 8
	defb 0b8h,098h,0f8h,0f0h,0e0h,080h,000h,01fh
	defb 003h,01bh			; 3 x 1Bh
	defb 084h			; copy 4
	defb 011h,01bh,00fh,00bh
	defb 003h,00fh			; 3 x 0Fh
	defb 086h			; copy 6
	defb 00bh,01bh,01bh,00fh,000h,0f0h
	defb 004h,0d0h			; 4 x D0h
	defb 004h,0f0h			; 4 x F0h
	defb 003h,0f8h			; 3 x F8h
	defb 087h			; copy 7
	defb 0f0h,0e0h,080h,000h,001h,002h,002h
	defb 003h,003h			; 3 x 03h
	defb 087h			; copy 7
	defb 007h,00bh,00fh,017h,017h,008h,007h
	defb 003h,001h			; 3 x 01h
	defb 091h			; copy 17
	defb 0c0h,020h,010h,010h,0fch,08eh,08ah,00ah
	defb 08ah,0ach,064h,0c4h,084h,008h,0c8h,0c8h
	defb 001h
	defb 003h,003h			; 3 x 03h
	defb 089h			; copy 9
	defb 002h,003h,006h,00dh,009h,01ah,018h,00fh
	defb 007h
	defb 003h,001h			; 3 x 01h
	defb 08ah			; copy 10
	defb 0c0h,0e0h,0f0h,0f0h,0fch,0f6h,07eh,0feh
	defb 07eh,07ch
	defb 003h,0fch			; 3 x FCh
	defb 084h			; copy 4
	defb 0f8h,038h,038h,001h
	defb 003h,003h			; 3 x 03h
	defb 002h,002h			; 2 x 02h
	defb 003h,003h			; 3 x 03h
	defb 004h,007h			; 4 x 07h
	defb 094h			; copy 20
	defb 003h,000h,000h,088h,090h,010h,030h,030h
	defb 070h,030h,0b0h,030h,0b8h,0bch,03ch,0bch
	defb 0f8h,0e0h,000h,001h
	defb 003h,002h			; 3 x 02h
	defb 002h,003h			; 2 x 03h
	defb 08ch			; copy 12
	defb 002h,003h,003h,005h,007h,007h,006h,003h
	defb 000h,000h,078h,070h
	defb 005h,0f0h			; 5 x F0h
	defb 08ah			; copy 10
	defb 070h,0f0h,078h,07ch,0fch,07ch,0f8h,0e0h
	defb 000h,001h
	defb 003h,002h			; 3 x 02h
	defb 089h			; copy 9
	defb 001h,003h,007h,00bh,00fh,017h,017h,008h
	defb 007h
	defb 003h,001h			; 3 x 01h
	defb 091h			; copy 17
	defb 0e0h,010h,010h,030h,0fch,08eh,08ah,00ah
	defb 08ah,0ach,064h,0c4h,084h,008h,0c8h,0c8h
	defb 001h
	defb 003h,003h			; 3 x 03h
	defb 089h			; copy 9
	defb 001h,003h,006h,00dh,009h,01ah,018h,00fh
	defb 007h
	defb 003h,001h			; 3 x 01h
	defb 081h			; copy 1
	defb 0e0h
	defb 003h,0f0h			; 3 x F0h
	defb 086h			; copy 6
	defb 0fch,0f6h,07eh,0feh,07eh,07ch
	defb 003h,0fch			; 3 x FCh
	defb 090h			; copy 16
	defb 0f8h,038h,038h,001h,002h,003h,003h,002h
	defb 003h,007h,00bh,00fh,017h,017h,008h,007h
	defb 003h,001h			; 3 x 01h
	defb 093h			; copy 19
	defb 0e0h,010h,010h,0f0h,0bch,08eh,08ah,00ah
	defb 08ah,0ach,064h,0c4h,084h,008h,0c8h,0c8h
	defb 001h,003h,002h
	defb 003h,003h			; 3 x 03h
	defb 087h			; copy 7
	defb 006h,00dh,009h,01ah,018h,00fh,007h
	defb 003h,001h			; 3 x 01h
	defb 081h			; copy 1
	defb 0e0h
	defb 003h,0f0h			; 3 x F0h
	defb 086h			; copy 6
	defb 07ch,0f6h,07eh,0feh,07eh,07ch
	defb 003h,0fch			; 3 x FCh
	defb 083h			; copy 3
	defb 0f8h,038h,038h
	defb 005h,000h			; 5 x 00h
	defb 081h			; copy 1
	defb 003h
	defb 004h,007h			; 4 x 07h
	defb 081h			; copy 1
	defb 003h
	defb 00ah,000h			; 10 x 00h
	defb 081h			; copy 1
	defb 0c0h
	defb 004h,0e0h			; 4 x E0h
	defb 081h			; copy 1
	defb 0c0h
	defb 005h,000h			; 5 x 00h
	defb 000h
	defb 000h				; end
; 914Bh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_914b:
	defb 0a6h			; copy 38
	defb 01fh,01bh,077h,0f7h,037h,0b7h,0b5h,0b4h
	defb 0b4h,0b7h,0a4h,0bch,0b4h,0a5h,0bfh,07dh
	defb 010h,050h,07ch,042h,041h,005h,0fbh,0fbh
	defb 00bh,0f7h,09fh,09bh,09bh,0bbh,0fbh,07dh
	defb 01eh,016h,06eh,0aeh,0eeh,0eeh
	defb 004h,0efh			; 4 x EFh
	defb 002h,0ffh			; 2 x FFh
	defb 0c1h			; copy 65
	defb 0efh,0deh,0ffh,0ffh,00fh,0f0h,0fch,0feh
	defb 0ffh,0ffh,007h,0f7h,0f7h,0ffh,0ffh,0f7h
	defb 0f7h,0d7h,0ffh,0ffh,0cfh,0b4h,0b5h,0cfh
	defb 07fh,07eh,0dah,0dbh,0dfh,05eh,05dh,05ah
	defb 055h,01bh,000h,0ffh,0e6h,05bh,05bh,0e7h
	defb 07dh,03dh,017h,013h,091h,0d3h,073h,0b3h
	defb 059h,0b5h,003h,0ffh,0ffh,0cfh,0cfh,0ffh
	defb 0fch,0f9h,0f5h,0b4h,033h,0b7h,0beh,0bfh
	defb 0bbh
	defb 004h,0ffh			; 4 x FFh
	defb 002h,0e7h			; 2 x E7h
	defb 009h,0ffh			; 9 x FFh
	defb 081h			; copy 1
	defb 0bfh
	defb 005h,0ffh			; 5 x FFh
	defb 0a2h			; copy 34
	defb 07ah,075h,04ah,055h,04ah,055h,0ffh,02ah
	defb 03fh,06ah,07fh,03fh,0bfh,000h,0a3h,0fdh
	defb 005h,055h,0a5h,055h,0a5h,055h,0ffh,0a9h
	defb 0f9h,0adh,0fdh,0f9h,0fbh,000h,080h,07fh
	defb 0c5h,0dfh
	defb 006h,0ffh			; 6 x FFh
	defb 087h			; copy 7
	defb 0eah,0ffh,0eah,0eah,0ffh,000h,05fh
	defb 009h,0ffh			; 9 x FFh
	defb 09bh			; copy 27
	defb 0afh,0ffh,0afh,0afh,0ffh,000h,001h,001h
	defb 003h,003h,007h,007h,00dh,00dh,019h,019h
	defb 031h,031h,071h,071h,0f1h,0f1h,0ffh,0c1h
	defb 0c1h,0e1h,0e1h
	defb 003h,0c1h			; 3 x C1h
	defb 082h			; copy 2
	defb 0c3h,0e3h
	defb 003h,0c1h			; 3 x C1h
	defb 002h,0ffh			; 2 x FFh
	defb 096h			; copy 22
	defb 0f9h,001h,001h,002h,002h,004h,004h,00ah
	defb 00ah,016h,016h,03eh,03eh,05eh,05eh,09eh
	defb 09fh,081h,0bfh,0ffh,0bfh,09fh
	defb 004h,0bfh			; 4 x BFh
	defb 081h			; copy 1
	defb 0ddh
	defb 003h,0bfh			; 3 x BFh
	defb 089h			; copy 9
	defb 081h,0ffh,007h,0b1h,0b3h,0b2h,0b6h,0b4h
	defb 0b7h
	defb 003h,0b9h			; 3 x B9h
	defb 002h,0e9h			; 2 x E9h
	defb 002h,0c9h			; 2 x C9h
	defb 08eh			; copy 14
	defb 089h,088h,088h,0f9h,001h,0f9h,041h,079h
	defb 0ffh,055h,0d5h,055h,0d5h,0f5h
	defb 003h,0fdh			; 3 x FDh
	defb 002h,001h			; 2 x 01h
	defb 094h			; copy 20
	defb 0dfh,0deh,0dfh,0ddh,0dfh,0dfh,0d7h,0e7h
	defb 0e7h,0d7h,0d7h,0b7h,0b7h,0f6h,0f7h,0f7h
	defb 07fh,0ffh,07fh,0bfh
	defb 003h,0ffh			; 3 x FFh
	defb 0b5h			; copy 53
	defb 07fh,0ffh,07fh,05fh,057h,0ffh,003h,0ffh
	defb 0ffh,08fh,099h,09bh,0bfh,0beh,0fch,0f8h
	defb 0f1h,0ffh,0f6h,070h,03fh,02dh,02ch,03fh
	defb 01fh,01dh,0c7h,08fh,01dh,039h,071h,0e3h
	defb 0c7h,0ffh,019h,001h,0fdh,0e9h,009h,0fbh
	defb 0ffh,0f0h,0efh,0efh,0dfh,0dfh,0bfh,0bfh
	defb 0ffh,0ffh,0efh,06fh,020h
	defb 003h,037h			; 3 x 37h
	defb 082h			; copy 2
	defb 01fh,0e3h
	defb 00ah,0ffh			; 10 x FFh
	defb 081h			; copy 1
	defb 003h
	defb 005h,0ffh			; 5 x FFh
	defb 0e3h			; copy 99
	defb 0dfh,0ddh,0dfh,0c1h,0fdh,0bdh,0c1h,0fdh
	defb 0bdh,0c1h,0fdh,0bdh,0c1h,0ffh,0c0h,080h
	defb 080h,040h,040h,0a0h,060h,0b0h,050h,0a8h
	defb 058h,0ach,05ch,0aah,05eh,0abh,0ddh,081h
	defb 0bfh,0bfh,0a1h,0bfh,0ffh,0c3h,0bfh,0ffh
	defb 0c3h,0bfh,0ffh,0c3h,0bfh,0ffh,0bfh,080h
	defb 080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h
	defb 0f8h,0fch,0fch,0feh,0feh,0ffh,0ffh,0feh
	defb 0d0h,0deh,0c0h,09eh,0ffh,088h,0c8h,0c9h
	defb 0c9h,0c8h,0f8h,0f9h,081h,080h,080h,0abh
	defb 05dh,06bh,03dh,02bh,0fdh,02bh,035h,0afh
	defb 0b7h,02bh,035h,0abh,0b5h,02bh,035h,09fh
	defb 0afh,0bfh,0bfh
	defb 003h,0ffh			; 3 x FFh
	defb 002h,0bfh			; 2 x BFh
	defb 085h			; copy 5
	defb 0beh,0bfh,08fh,0ffh,0feh
	defb 00bh,0ffh			; 11 x FFh
	defb 081h			; copy 1
	defb 07fh
	defb 003h,0ffh			; 3 x FFh
	defb 0a4h			; copy 36
	defb 07fh,0ffh,0ffh,0e3h,0b8h,0f1h,0e3h,0c7h
	defb 08eh,09ch,0f8h,0ffh,0d8h,0c0h,0ffh,0bbh
	defb 0b8h,0dfh,0ffh,0abh,0f5h,0ebh,095h,01bh
	defb 03dh,07bh,0edh,0ffh,067h,006h,0e4h,0a4h
	defb 024h,0ech,0f8h,09ch
	defb 008h,0ffh			; 8 x FFh
	defb 002h,0bfh			; 2 x BFh
	defb 086h			; copy 6
	defb 080h,0dfh,0dfh,0ffh,0ffh,07fh
	defb 009h,0ffh			; 9 x FFh
	defb 082h			; copy 2
	defb 0feh,01ch
	defb 003h,0fch			; 3 x FCh
	defb 081h			; copy 1
	defb 0f8h
	defb 000h
	defb 000h				; end
; 935Dh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_935d:
	defb 003h,000h			; 3 x 00h
	defb 003h,002h			; 3 x 02h
	defb 002h,003h			; 2 x 03h
	defb 002h,002h			; 2 x 02h
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 001h
	defb 004h,000h			; 4 x 00h
	defb 006h,080h			; 6 x 80h
	defb 008h,000h			; 8 x 00h
	defb 003h,001h			; 3 x 01h
	defb 082h			; copy 2
	defb 018h,008h
	defb 003h,000h			; 3 x 00h
	defb 085h			; copy 5
	defb 001h,009h,002h,003h,002h
	defb 006h,000h			; 6 x 00h
	defb 082h			; copy 2
	defb 030h,020h
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 020h
	defb 003h,080h			; 3 x 80h
	defb 005h,000h			; 5 x 00h
	defb 087h			; copy 7
	defb 008h,004h,002h,003h,007h,003h,001h
	defb 00dh,000h			; 13 x 00h
	defb 081h			; copy 1
	defb 080h
	defb 005h,000h			; 5 x 00h
	defb 081h			; copy 1
	defb 004h
	defb 004h,000h			; 4 x 00h
	defb 086h			; copy 6
	defb 001h,013h,009h,004h,020h,070h
	defb 004h,000h			; 4 x 00h
	defb 081h			; copy 1
	defb 001h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 090h,040h,010h,078h,030h
	defb 009h,000h			; 9 x 00h
	defb 083h			; copy 3
	defb 03fh,003h,007h
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 0c0h,081h,080h
	defb 00ah,000h			; 10 x 00h
	defb 089h			; copy 9
	defb 010h,018h,000h,000h,078h,000h,000h,018h
	defb 010h
	defb 008h,000h			; 8 x 00h
	defb 087h			; copy 7
	defb 020h,000h,01ch,034h,00ch,000h,020h
	defb 005h,000h			; 5 x 00h
	defb 000h
	defb 002h,006h,040h,058h	; reverse 6 rows, tile 40h to 58h
	defb 001h,002h,048h,070h	; copy 2 rows, tile 48h to 70h
	defb 001h,002h,060h,078h	; copy 2 rows, tile 60h to 78h
	defb 000h				; end
; 93E0h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_93e0:
	defb 010h,0ffh			; 16 x FFh
	defb 010h,000h			; 16 x 00h
	defb 000h
	defb 000h				; end
; 93E6h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_93e6:
	defb 0aah			; copy 42
	defb 001h,002h,003h,007h,00fh,013h,018h,00ch
	defb 00fh,009h,004h,004h,007h,004h,00ch,00ah
	defb 0c0h,0a0h,0a0h,0e0h,0f0h,088h,004h,03ch
	defb 0feh,0eeh,076h,03eh,0fch,050h,0f8h,0d8h
	defb 001h,003h,002h,007h,00eh,01eh,017h,00bh
	defb 00fh,00eh
	defb 004h,007h			; 4 x 07h
	defb 0bch			; copy 60
	defb 00bh,00dh,0c0h,060h,060h,020h,030h,0f8h
	defb 0fch,0fch,0e6h,072h,0fah,0f2h,0fch,0b0h
	defb 018h,028h,001h,002h,003h,003h,00fh,011h
	defb 018h,00ch,00fh,009h,004h,004h,007h,004h
	defb 00ch,00ah,0c0h,0a0h,020h,070h,0f8h,0c8h
	defb 004h,03ch,0feh,0eeh,076h,03eh,0fch,050h
	defb 0f8h,0d8h,001h,003h,002h,002h,00eh,01fh
	defb 017h,00bh,00fh,00eh
	defb 004h,007h			; 4 x 07h
	defb 0c4h			; copy 68
	defb 00bh,00dh,0c0h,060h,0e0h,0f0h,078h,0f8h
	defb 0fch,0fch,0e6h,072h,0fah,0f2h,0fch,0b0h
	defb 018h,028h,001h,003h,007h,006h,00fh,019h
	defb 032h,07ch,06fh,05fh,07fh,05eh,022h,01fh
	defb 017h,013h,080h,040h,020h,020h,0e0h,0d0h
	defb 0f0h,070h,050h,0ffh,0ffh,0f8h,0d8h,0f0h
	defb 0f0h,0d0h,001h,002h,004h,005h,00fh,017h
	defb 02dh,07fh,056h,063h,06fh,061h,03dh,01fh
	defb 01fh,01dh,080h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 003h,0f0h			; 3 x F0h
	defb 0bah			; copy 58
	defb 0b0h,0ffh,0ffh,0f8h,0e8h,0f0h,0f0h,0b0h
	defb 001h,003h,006h,007h,00eh,01bh,033h,07ch
	defb 06fh,05fh,07fh,05eh,022h,01fh,017h,013h
	defb 080h,040h,020h,0e0h,0a0h,0e0h,0b0h,0f0h
	defb 050h,0ffh,0ffh,0f8h,0d8h,0f0h,0f0h,0d0h
	defb 001h,002h,005h,007h,00fh,017h,02dh,07fh
	defb 056h,063h,06fh,061h,03dh,01fh,01fh,01dh
	defb 080h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 0ffh			; copy 127
	defb 060h,0f0h,0f0h,0b0h,0ffh,0ffh,0f8h,0e8h
	defb 0f0h,0f0h,0b0h,003h,005h,006h,00dh,01eh
	defb 02fh,053h,071h,05fh,07dh,04eh,07fh,02fh
	defb 01fh,01fh,017h,080h,040h,040h,0e0h,0b0h
	defb 0c8h,0a4h,0fch,0ech,0dch,07ch,0f4h,068h
	defb 0f0h,070h,0f0h,003h,006h,005h,00fh,01fh
	defb 037h,06fh,07fh,06fh,07eh,07fh,05fh,037h
	defb 01bh,013h,019h,080h,0c0h,0c0h,0e0h,0f0h
	defb 078h,0fch,0fch,0f4h,064h,0fch,0cch,098h
	defb 0f0h,0d0h,080h,003h,006h,004h,00fh,01ah
	defb 037h,06bh,07fh,05fh,07dh,04eh,07fh,02fh
	defb 01fh,01fh,017h,080h,040h,040h,060h,0f0h
	defb 0c8h,0a4h,01ch,0ech,0dch,07ch,0f4h,068h
	defb 0f0h,070h,0f0h,003h,005h,007h,00fh,01fh
	defb 02dh,05fh,07fh,06fh,07eh,07fh,05fh,037h
	defb 01bh,013h,019h,080h,0c0h,0c0h,0e0h
	defb 08ch			; copy 12
	defb 0f0h,0f8h,0dch,0fch,0f4h,064h,0fch,0cch
	defb 098h,0f0h,0d0h,080h
	defb 000h
	defb 002h,002h,0b0h,0d8h	; reverse 2 rows, tile B0h to D8h
	defb 002h,002h,0b8h,0d0h	; reverse 2 rows, tile B8h to D0h
	defb 000h				; end
; 956Fh. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
stream_956f:
	defb 0aah			; copy 42
	defb 001h,002h,003h,003h,00fh,012h,018h,00ch
	defb 00fh,009h,004h,004h,007h,004h,00ch,00ah
	defb 080h,0c0h,020h,030h,0f0h,0c8h,004h,03ch
	defb 0feh,0eeh,076h,03eh,0fch,050h,0f8h,0d8h
	defb 001h,003h,002h,002h,00eh,01fh,017h,00bh
	defb 00fh,00eh
	defb 004h,007h			; 4 x 07h
	defb 092h			; copy 18
	defb 00bh,00dh,080h,040h,0e0h,0f0h,070h,0f8h
	defb 0fch,0fch,0e6h,072h,0fah,0f2h,0fch,0b0h
	defb 018h,028h
	defb 000h
; 95B0h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
stream_95b0:
	defb 0c0h			; copy 64
	defb 003h,005h,006h,00fh,01dh,02dh,052h,073h
	defb 05fh,07dh,04eh,07fh,02fh,01fh,01fh,017h
	defb 080h,040h,040h,0e0h,070h,0c8h,0e4h,09ch
	defb 0ech,0dch,07ch,0f4h,068h,0f0h,070h,0f0h
	defb 003h,006h,005h,00fh,01fh,036h,06fh,07eh
	defb 06fh,07eh,07fh,05fh,037h,01bh,013h,019h
	defb 080h,0c0h,0c0h,0e0h,0f0h,0f8h,0dch,0fch
	defb 0f4h,064h,0fch,0cch,098h,0f0h,0d0h,080h
	defb 000h
; 95F2h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word). The f800rec list that follows is walked by walk_f800 (4-byte records: kind, count, idx_a, idx_b; kind 0 ends).
stream_95f2:
	defb 0b2h			; copy 50
	defb 001h,003h,006h,004h,00fh,019h,032h,07ch
	defb 06fh,05fh,07fh,05eh,022h,01fh,017h,013h
	defb 080h,040h,020h,0e0h,0a0h,0a0h,0d0h,070h
	defb 050h,0ffh,0ffh,0f8h,0d8h,0f0h,0f0h,0d0h
	defb 001h,002h,005h,007h,00fh,017h,02dh,07fh
	defb 056h,063h,06fh,061h,03dh,01fh,01fh,01dh
	defb 080h,0c0h
	defb 004h,0e0h			; 4 x E0h
	defb 002h,0f0h			; 2 x F0h
	defb 088h			; copy 8
	defb 0b0h,0ffh,0ffh,0f8h,0e8h,0f0h,0f0h,0b0h
	defb 000h
	defb 002h,002h,088h,070h	; reverse 2 rows, tile 88h to 70h
	defb 000h				; end
; 9638h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_figure_store:
	defb 086h			; copy 6
	defb 000h,001h,003h,002h,001h,001h
	defb 00bh,000h			; 11 x 00h
	defb 08bh			; copy 11
	defb 0c0h,070h,03ch,0c6h,0fdh,009h,008h,005h
	defb 003h,002h,001h
	defb 005h,000h			; 5 x 00h
	defb 085h			; copy 5
	defb 001h,002h,003h,001h,001h
	defb 00bh,000h			; 11 x 00h
	defb 08bh			; copy 11
	defb 0c0h,0b0h,0cch,03ah,0f7h,00fh,00fh,007h
	defb 003h,003h,001h
	defb 005h,000h			; 5 x 00h
	defb 08dh			; copy 13
	defb 001h,003h,002h,001h,001h,000h,0c1h,0f1h
	defb 09fh,0fch,078h,018h,007h
	defb 003h,000h			; 3 x 00h
	defb 09dh			; copy 29
	defb 0c0h,070h,03ch,0c6h,0fdh,0e9h,0f8h,01dh
	defb 03fh,0e2h,001h,002h,091h,063h,03fh,000h
	defb 001h,002h,003h,001h,001h,000h,0c1h,031h
	defb 06fh,087h,067h,01fh,007h
	defb 003h,000h			; 3 x 00h
	defb 08ah			; copy 10
	defb 0c0h,0b0h,0cch,03ah,0f7h,0efh,01fh,0ffh
	defb 0dfh,03fh
	defb 003h,0ffh			; 3 x FFh
	defb 090h			; copy 16
	defb 07fh,03fh,070h,0efh,0ddh,07bh,03fh,003h
	defb 003h,001h,039h,07dh,07fh,03fh,01eh,007h
	defb 004h,000h			; 4 x 00h
	defb 09ch			; copy 28
	defb 0c0h,0f0h,028h,0a4h,042h,0e2h,081h,021h
	defb 016h,01ch,038h,0fdh,01bh,00fh,070h,09fh
	defb 0a3h,07eh,03eh,002h,002h,001h,029h,04dh
	defb 047h,031h,019h,007h
	defb 004h,000h			; 4 x 00h
	defb 086h			; copy 6
	defb 0c0h,030h,0f8h,07ch,0feh,09eh
	defb 006h,0ffh			; 6 x FFh
	defb 0c2h			; copy 66
	defb 01fh,00fh,003h,005h,006h,007h,01eh,07fh
	defb 0f3h,0ffh,061h,003h,00fh,01fh,01fh,00ch
	defb 000h,000h,080h,0c0h,070h,048h,084h,0e2h
	defb 002h,011h,0d1h,0dbh,0fdh,0f1h,0e1h,042h
	defb 044h,02ah,003h,006h,005h,004h,01dh,067h
	defb 08fh,0bfh,061h,003h,00eh,010h,013h,00ch
	defb 000h,000h,080h,040h,0f0h,0f8h,0fch,09eh
	defb 0feh,0ffh,03fh,0ffh,03fh,07fh,0ffh,07eh
	defb 07ch,03eh
	defb 008h,000h			; 8 x 00h
	defb 088h			; copy 8
	defb 01ch,02eh,033h,03ch,038h,016h,01bh,071h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 080h,040h,020h,020h,010h,0b0h
	defb 008h,000h			; 8 x 00h
	defb 088h			; copy 8
	defb 01ch,032h,02fh,027h,02fh,019h,017h,06fh
	defb 00ah,000h			; 10 x 00h
	defb 090h			; copy 16
	defb 080h,0c0h,0e0h,0e0h,0f0h,0f0h,078h,07ch
	defb 03dh,04fh,08fh,09fh,06fh,03fh,03fh,01fh
	defb 006h,000h			; 6 x 00h
	defb 09ah			; copy 26
	defb 0d0h,090h,0b0h,030h,0d0h,090h,010h,098h
	defb 088h,0dch,07ch,03eh,01ch,008h,000h,000h
	defb 04fh,07bh,03fh,079h,0f9h,0fbh,073h,027h
	defb 024h,01fh
	defb 006h,000h			; 6 x 00h
	defb 007h,0f0h			; 7 x F0h
	defb 002h,0f8h			; 2 x F8h
	defb 085h			; copy 5
	defb 0f4h,064h,032h,014h,008h
	defb 003h,000h			; 3 x 00h
	defb 086h			; copy 6
	defb 01fh,038h,05fh,078h,05fh,058h
	defb 003h,090h			; 3 x 90h
	defb 09dh			; copy 29
	defb 0f0h,0b0h,0bfh,069h,03fh,00fh,000h,0c0h
	defb 060h,0b0h,070h,0f0h,0b0h,0b8h,058h,05eh
	defb 05dh,07bh,0fdh,003h,0fch,0c0h,000h,01fh
	defb 03fh,07fh,067h,07fh,067h
	defb 003h,0efh			; 3 x EFh
	defb 089h			; copy 9
	defb 0cfh,0efh,0dfh,077h,03fh,00fh,000h,0c0h
	defb 0e0h
	defb 004h,0f0h			; 4 x F0h
	defb 002h,0f8h			; 2 x F8h
	defb 08eh			; copy 14
	defb 0feh,0ffh,0fbh,0ffh,0ffh,0fch,0c0h,000h
	defb 01fh,038h,05fh,078h,05fh,058h
	defb 003h,090h			; 3 x 90h
	defb 09dh			; copy 29
	defb 0f0h,0b0h,0bfh,069h,03fh,00fh,000h,0c0h
	defb 060h,0b0h,070h,0f0h,0beh,0bbh,05fh,059h
	defb 05dh,072h,0cch,038h,0f0h,0c0h,000h,01fh
	defb 03fh,07fh,067h,07fh,067h
	defb 003h,0efh			; 3 x EFh
	defb 089h			; copy 9
	defb 0cfh,0efh,0dfh,077h,03fh,00fh,000h,0c0h
	defb 0e0h
	defb 003h,0f0h			; 3 x F0h
	defb 090h			; copy 16
	defb 0feh,0ffh,0ffh,0fbh,0ffh,0feh,0fch,0f8h
	defb 0f0h,0c0h,000h,0feh,0ffh,0c3h,0c3h,0cch
	defb 005h,0c3h			; 5 x C3h
	defb 08bh			; copy 11
	defb 0cch,0c3h,0c3h,0ffh,0bfh,000h,0fch,0f4h
	defb 004h,004h,0c4h
	defb 003h,004h			; 3 x 04h
	defb 08dh			; copy 13
	defb 006h,007h,0c7h,007h,007h,0f7h,0ffh,000h
	defb 0ffh,081h,0bdh,0bdh,0b7h
	defb 005h,0bdh			; 5 x BDh
	defb 08bh			; copy 11
	defb 0b7h,0bdh,0bdh,081h,0ffh,000h,0fch,00ch
	defb 0fch,0fch,07ch
	defb 003h,0fch			; 3 x FCh
	defb 087h			; copy 7
	defb 0feh,0ffh,07fh,0ffh,0ffh,00fh,0ffh
	defb 003h,0bfh			; 3 x BFh
	defb 085h			; copy 5
	defb 0bch,0bfh,0bfh,07fh,03fh
	defb 008h,000h			; 8 x 00h
	defb 008h,0ffh			; 8 x FFh
	defb 008h,000h			; 8 x 00h
	defb 003h,0c0h			; 3 x C0h
	defb 002h,0c3h			; 2 x C3h
	defb 083h			; copy 3
	defb 0c0h,07fh,03fh
	defb 008h,000h			; 8 x 00h
	defb 003h,007h			; 3 x 07h
	defb 002h,087h			; 2 x 87h
	defb 083h			; copy 3
	defb 007h,0ffh,0ffh
	defb 008h,000h			; 8 x 00h
	defb 084h			; copy 4
	defb 020h,00eh,000h,001h
	defb 00ch,000h			; 12 x 00h
	defb 084h			; copy 4
	defb 060h,008h,010h,080h
	defb 00ch,000h			; 12 x 00h
	defb 084h			; copy 4
	defb 004h,040h,018h,002h
	defb 00ch,000h			; 12 x 00h
	defb 084h			; copy 4
	defb 008h,062h,00ch,060h
	defb 00eh,000h			; 14 x 00h
	defb 089h			; copy 9
	defb 006h,010h,020h,020h,010h,000h,023h,010h
	defb 00ch
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 01ch,002h,060h,001h,008h,008h,0b0h,002h
	defb 008h
	defb 009h,000h			; 9 x 00h
	defb 08ah			; copy 10
	defb 003h,00fh,00fh,019h,00ch,00bh,002h,00bh
	defb 002h,001h
	defb 006h,000h			; 6 x 00h
	defb 08bh			; copy 11
	defb 080h,0f0h,0f0h,0d0h,008h,0e0h,050h,0e0h
	defb 080h,0c0h,080h
	defb 004h,000h			; 4 x 00h
	defb 087h			; copy 7
	defb 007h,010h,000h,008h,003h,010h,006h
	defb 009h,000h			; 9 x 00h
	defb 087h			; copy 7
	defb 018h,000h,0c2h,010h,0c0h,000h,018h
	defb 00bh,000h			; 11 x 00h
	defb 08ah			; copy 10
	defb 003h,007h,01ch,00fh,009h,004h,003h,005h
	defb 003h,001h
	defb 007h,000h			; 7 x 00h
	defb 08ah			; copy 10
	defb 0e0h,038h,0f0h,0a0h,0f0h,040h,0a0h,0c0h
	defb 000h,080h
	defb 04ah,000h			; 74 x 00h
	defb 086h			; copy 6
	defb 001h,002h,003h,00dh,016h,02eh
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 0c0h,0e0h,0e0h,098h,034h,084h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 001h,003h,003h,00eh,019h,031h
	defb 00ah,000h			; 10 x 00h
	defb 090h			; copy 16
	defb 0c0h,020h,0e0h,078h,0cch,07ch,035h,028h
	defb 027h,03ch,037h,03ch,00fh,01ch,03eh,03fh
	defb 003h,01fh			; 3 x 1Fh
	defb 09dh			; copy 29
	defb 00fh,000h,000h,01ch,01ch,038h,018h,0f8h
	defb 018h,0f8h,00ch,01ch,0ffh,0ffh,0eeh,0f8h
	defb 0f0h,000h,000h,02ah,03fh,03ch,027h,02fh
	defb 02fh,01bh,017h,03bh,039h
	defb 003h,01fh			; 3 x 1Fh
	defb 086h			; copy 6
	defb 00fh,000h,000h,0ech,0f4h,0d8h
	defb 003h,0f8h			; 3 x F8h
	defb 088h			; copy 8
	defb 028h,0fch,0fch,0efh,0cfh,0deh,0f8h,0f0h
	defb 00ch,000h			; 12 x 00h
	defb 086h			; copy 6
	defb 003h,005h,01eh,027h,043h,077h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 080h,0c0h,060h,0d0h,088h,0a8h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 003h,006h,01dh,03ch,07eh,04bh
	defb 00ah,000h			; 10 x 00h
	defb 0c6h			; copy 70
	defb 080h,040h,0e0h,0f0h,0f8h,0f8h,0f9h,0fdh
	defb 0f8h,0f9h,0e7h,04fh,071h,039h,015h,013h
	defb 00fh,01fh,01fh,00fh,003h,000h,0e8h,0b8h
	defb 0f8h,0b8h,014h,0f4h,008h,058h,0bch,0deh
	defb 0feh,0feh,0bch,0fch,0f8h,0f0h,097h,0f3h
	defb 09fh,09fh,0bfh,07bh,04fh,037h,01bh,01fh
	defb 00fh,01fh,01fh,00fh,003h,000h,0b8h,078h
	defb 0e8h,0e8h,0ech,09ch,0f8h,0b8h,0dch,0beh
	defb 0beh,09eh,0dch,0fch,0f8h,0f0h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 007h,00bh,00ch,01fh,02dh,03fh
	defb 00bh,000h			; 11 x 00h
	defb 002h,080h			; 2 x 80h
	defb 083h			; copy 3
	defb 0c0h,030h,0b8h
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 007h,00ch,00bh,019h,03bh,02fh
	defb 00bh,000h			; 11 x 00h
	defb 002h,080h			; 2 x 80h
	defb 098h			; copy 24
	defb 0c0h,0f0h,0c8h,03eh,07ch,049h,04bh,05ch
	defb 078h,028h,029h,04ch,04eh,06fh,03fh,03fh
	defb 019h,01fh,007h,084h,0fch,0ach,03ch,0fch
	defb 003h,07ch			; 3 x 7Ch
	defb 082h			; copy 2
	defb 0feh,09eh
	defb 003h,0ffh			; 3 x FFh
	defb 086h			; copy 6
	defb 0feh,0fch,080h,027h,057h,07eh
	defb 003h,07fh			; 3 x 7Fh
	defb 002h,03fh			; 2 x 3Fh
	defb 08bh			; copy 11
	defb 07bh,079h,07dh,03ch,03ch,01eh,01fh,007h
	defb 0fch,0d4h,0f4h
	defb 003h,0e4h			; 3 x E4h
	defb 002h,0cch			; 2 x CCh
	defb 088h			; copy 8
	defb 0beh,0feh,0ffh,09fh,0ffh,0feh,0fch,080h
	defb 00bh,000h			; 11 x 00h
	defb 002h,001h			; 2 x 01h
	defb 083h			; copy 3
	defb 003h,00ch,01dh
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 0e0h,070h,090h,0f8h,0b4h,0fch
	defb 00bh,000h			; 11 x 00h
	defb 002h,001h			; 2 x 01h
	defb 083h			; copy 3
	defb 003h,00fh,013h
	defb 00ah,000h			; 10 x 00h
	defb 090h			; copy 16
	defb 0e0h,090h,070h,098h,0dch,0f4h,021h,03fh
	defb 035h,03ch,03fh,03eh,01eh,01eh,01fh,039h
	defb 003h,03fh			; 3 x 3Fh
	defb 096h			; copy 22
	defb 01fh,00fh,001h,07ch,03eh,092h,0d4h,03ch
	defb 01ch,014h,094h,032h,072h,0f4h,0fch,0feh
	defb 09eh,0feh,0fch,03fh,02bh,02fh
	defb 003h,027h			; 3 x 27h
	defb 002h,013h			; 2 x 13h
	defb 08bh			; copy 11
	defb 01dh,03fh,03fh,039h,03fh,01fh,00fh,001h
	defb 0e4h,0eah,07eh
	defb 005h,0fch			; 5 x FCh
	defb 09ah			; copy 26
	defb 0deh,09eh,0bch,03ch,03eh,07eh,0feh,0fch
	defb 000h,001h,002h,003h,003h,00fh,012h,026h
	defb 038h,03ch,03ch,03eh,02fh,03fh,00bh,004h
	defb 000h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 0b7h			; copy 55
	defb 0d8h,02ch,014h,042h,012h,01ch,030h,0f0h
	defb 030h,0e0h,008h,000h,001h,003h,002h,003h
	defb 00dh,01fh,039h,03fh,027h,02fh,02fh,01fh
	defb 03ch,00fh,00fh,000h,0c0h,020h,020h,060h
	defb 0f8h,0f4h,0ech,0beh,0feh,0fch,0f0h,0f0h
	defb 0d0h,0d8h,0f8h,008h,00ah,00eh,005h,001h
	defb 000h,004h,006h,004h,002h,003h,003h
	defb 003h,007h			; 3 x 07h
	defb 085h			; copy 5
	defb 003h,048h,0c8h,098h,0a0h
	defb 003h,0f0h			; 3 x F0h
	defb 081h			; copy 1
	defb 0e0h
	defb 003h,080h			; 3 x 80h
	defb 089h			; copy 9
	defb 0f0h,0fch,0feh,0feh,0f8h,00fh,00dh,009h
	defb 00bh
	defb 003h,007h			; 3 x 07h
	defb 091h			; copy 17
	defb 005h,007h,007h,003h,002h,006h,006h,007h
	defb 003h,0b8h,0f8h,0e8h,0f8h,0d0h,0b0h,090h
	defb 0e0h
	defb 003h,080h			; 3 x 80h
	defb 096h			; copy 22
	defb 0f0h,07ch,07eh,0feh,0f8h,001h,002h,003h
	defb 003h,00fh,01eh,006h,030h,024h,03ch,03eh
	defb 05fh,05eh,035h,004h,008h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 0d1h			; copy 81
	defb 0d8h,03ch,008h,042h,012h,01eh,03eh,0feh
	defb 07ah,0eeh,034h,010h,001h,003h,002h,003h
	defb 00dh,013h,019h,02fh,03fh,03fh,027h,06fh
	defb 07dh,037h,007h,00fh,0c0h,020h,020h,060h
	defb 0f8h,0e4h,0f4h,0beh,0feh,0feh,0fah,0fah
	defb 09eh,0fah,0d4h,0f0h,008h,00ah,00ch,008h
	defb 00ch,009h,009h,008h,004h,004h,007h,00dh
	defb 009h,00fh,007h,000h,0c8h,0a8h,0a8h,088h
	defb 0c8h,0d8h,0a8h,0c8h,0c8h,0f8h,0f8h,0fch
	defb 0feh,0feh,0fch,000h,00fh,00dh,00bh,00fh
	defb 00bh
	defb 003h,00fh			; 3 x 0Fh
	defb 002h,007h			; 2 x 07h
	defb 089h			; copy 9
	defb 006h,00eh,00eh,00ch,007h,000h,0f8h,0d8h
	defb 0d8h
	defb 003h,0f8h			; 3 x F8h
	defb 081h			; copy 1
	defb 0d8h
	defb 003h,0f8h			; 3 x F8h
	defb 098h			; copy 24
	defb 0c8h,0ech,0ceh,0feh,0fch,000h,000h,001h
	defb 002h,003h,003h,00fh,01ah,016h,020h,024h
	defb 01ch,006h,007h,006h,005h,000h,000h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 0afh			; copy 47
	defb 0d8h,024h,012h,04eh,01eh,01eh,03eh,0fah
	defb 07eh,0e8h,038h,000h,001h,003h,002h,003h
	defb 00dh,017h,019h,03fh,03fh,01fh,007h,007h
	defb 005h,00fh,00fh,000h,0c0h,020h,020h,060h
	defb 0f8h,0fch,0eeh,0beh,0f2h,0fah,0fah,0fch
	defb 09eh,0f8h,0d8h,00ah,00eh,008h,002h
	defb 003h,007h			; 3 x 07h
	defb 081h			; copy 1
	defb 003h
	defb 003h,000h			; 3 x 00h
	defb 09dh			; copy 29
	defb 003h,007h,007h,003h,000h,048h,0c8h,088h
	defb 0e0h,0c8h,088h,080h,0d0h,090h,0b0h,0f0h
	defb 0f0h,0fch,0ffh,0ffh,0feh,00dh,009h,00fh
	defb 00fh,00dh,006h,004h,003h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 003h,007h,007h,003h,000h,0b8h,0f8h,0f8h
	defb 0d8h,0f8h,0f8h,0f0h,0b0h
	defb 003h,0f0h			; 3 x F0h
	defb 0dch			; copy 92
	defb 0b0h,03ch,03fh,0ffh,0feh,000h,000h,003h
	defb 007h,01dh,026h,007h,053h,07bh,073h,071h
	defb 070h,028h,00ch,00ch,004h,000h,000h,080h
	defb 0c0h,0c0h,070h,0c8h,0c0h,0d4h,0b4h,07ch
	defb 07ch,0fch,0f8h,070h,050h,000h,000h,003h
	defb 004h,01eh,03dh,03ch,07eh,057h,07eh,05fh
	defb 05fh,02fh,00bh,00fh,01bh,000h,000h,080h
	defb 040h,040h,0f0h,0f8h,0fch,0bch,0fch,0dch
	defb 0c4h,0e4h,038h,0f0h,0b0h,019h,019h,015h
	defb 01dh,001h,009h,009h,003h,009h,009h,00bh
	defb 00fh,01fh,019h,01fh,00fh,050h,090h,020h
	defb 060h,0c0h,0e0h,0c0h
	defb 004h,000h			; 4 x 00h
	defb 08ah			; copy 10
	defb 0c0h,0f0h,0f8h,0f8h,0f0h,017h,017h,01bh
	defb 013h,01fh
	defb 006h,00fh			; 6 x 0Fh
	defb 08ch			; copy 12
	defb 00bh,019h,01fh,01fh,00fh,0b0h,070h,0e0h
	defb 0a0h,0e0h,020h,0c0h
	defb 004h,000h			; 4 x 00h
	defb 0e1h			; copy 97
	defb 0c0h,0f0h,0f8h,0f8h,0f0h,000h,003h,007h
	defb 005h,01eh,027h,007h,073h,043h,04dh,06eh
	defb 0f8h,0fch,09ch,06fh,07ch,000h,080h,0c0h
	defb 0c0h,070h,0c8h,0c8h,0a0h,084h,054h,01ch
	defb 03ch,03ch,074h,0fch,038h,000h,003h,004h
	defb 006h,01dh,03ch,03eh,04fh,07eh,03bh,079h
	defb 09fh,09fh,0fbh,05fh,04fh,000h,080h,040h
	defb 040h,0f0h,0f8h,0f8h,0dch,0fch,0bch,0fch
	defb 0f4h,0f4h,0bch,0e4h,0f8h,014h,011h,019h
	defb 005h,01dh,01bh,011h,019h,013h,013h,01fh
	defb 01fh,037h,03fh,033h,01fh,090h,050h,050h
	defb 010h,0d0h,090h,0a0h,020h,020h,060h,0f0h
	defb 0f8h
	defb 003h,0fch			; 3 x FCh
	defb 087h			; copy 7
	defb 0f8h,01bh,01fh,017h,01bh,013h,017h
	defb 005h,01fh			; 5 x 1Fh
	defb 08bh			; copy 11
	defb 017h,03bh,037h,03fh,01fh,0f0h,0b0h,0b0h
	defb 0f0h,0b0h,0f0h
	defb 004h,0e0h			; 4 x E0h
	defb 0a5h			; copy 37
	defb 0b0h,038h,09ch,0fch,0fch,0f8h,000h,000h
	defb 003h,007h,005h,01eh,027h,007h,073h,05bh
	defb 07dh,07ch,07eh,03eh,01eh,010h,000h,000h
	defb 080h,0c0h,0f0h,048h,0c0h,094h,0f4h,09ch
	defb 01ch,03ch,028h,060h,060h
	defb 003h,000h			; 3 x 00h
	defb 0a5h			; copy 37
	defb 003h,004h,006h,01dh,03ch,07eh,05fh,07eh
	defb 077h,047h,04fh,039h,01dh,01fh,000h,000h
	defb 080h,040h,070h,0f8h,0f8h,0fch,09ch,0fch
	defb 0f4h,0f4h,0e8h,0a0h,0e0h,0f0h,019h,01dh
	defb 009h,00dh,00fh,00fh,007h
	defb 004h,001h			; 4 x 01h
	defb 081h			; copy 1
	defb 007h
	defb 003h,00fh			; 3 x 0Fh
	defb 098h			; copy 24
	defb 007h,050h,050h,010h,090h,000h,020h,020h
	defb 080h,020h,020h,0a0h,0f8h,0fch,03ch,0fch
	defb 0f8h,017h,013h,00fh,00bh,00fh,009h,007h
	defb 004h,001h			; 4 x 01h
	defb 081h			; copy 1
	defb 007h
	defb 003h,00fh			; 3 x 0Fh
	defb 086h			; copy 6
	defb 007h,0b0h,0b0h,0f0h,070h,0f0h
	defb 006h,0e0h			; 6 x E0h
	defb 085h			; copy 5
	defb 0b8h,03ch,0fch,0fch,0f8h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 007h,00bh,00ch,00eh,00dh,006h,003h,026h
	defb 078h,079h,02bh,01ch,00eh
	defb 004h,000h			; 4 x 00h
	defb 003h,080h			; 3 x 80h
	defb 089h			; copy 9
	defb 0c0h,040h,0a0h,090h,0b0h,030h,0e0h,0c0h
	defb 0c0h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 007h,00ch,00bh,009h,00bh,007h,007h,025h
	defb 05fh,047h,037h,01bh,00fh
	defb 004h,000h			; 4 x 00h
	defb 003h,080h			; 3 x 80h
	defb 002h,0c0h			; 2 x C0h
	defb 0aeh			; copy 46
	defb 060h,0f0h,0f0h,0d0h,0e0h,040h,0e0h,008h
	defb 01ch,026h,022h,036h,033h,025h,014h,014h
	defb 01ch,03ch,078h,07fh,01fh,007h,000h,0a0h
	defb 020h,0a0h,0e0h,060h,020h,050h,08ch,07eh
	defb 01eh,00ah,00ch,0feh,0fch,0f0h,000h,00fh
	defb 017h,03fh,03fh,02fh,02eh,03dh
	defb 003h,01ch			; 3 x 1Ch
	defb 095h			; copy 21
	defb 024h,048h,07fh,01fh,007h,000h,060h,0e0h
	defb 060h,020h,0a0h,0e0h,0b0h,0fch,072h,01ah
	defb 00eh,00ch,0feh,0fch,0f0h
	defb 003h,000h			; 3 x 00h
	defb 08eh			; copy 14
	defb 007h,00bh,00ch,00eh,00dh,006h,005h,00ah
	defb 00fh,00bh,00bh,007h,00ah,005h
	defb 003h,000h			; 3 x 00h
	defb 004h,080h			; 4 x 80h
	defb 099h			; copy 25
	defb 040h,0a0h,0e0h,020h,0e0h,0e0h,0a0h,0a0h
	defb 0c0h,000h,000h,007h,00ch,00bh,009h,00bh
	defb 007h,007h,00fh,00ah,00eh,00fh,007h,00fh
	defb 00eh
	defb 003h,000h			; 3 x 00h
	defb 004h,080h			; 4 x 80h
	defb 0b1h			; copy 49
	defb 0c0h,0e0h,060h,0e0h,020h,020h,060h,060h
	defb 040h,00ch,004h,007h,00dh,004h,007h,002h
	defb 003h,006h,007h,005h,00bh,00fh,006h,003h
	defb 000h,020h,020h,040h,0c0h,0c0h,040h,040h
	defb 020h,0a0h,020h,0e0h,0f0h,078h,0f8h,0f0h
	defb 0e0h,00fh,00fh,00eh,00eh,00fh,006h,007h
	defb 006h
	defb 003h,007h			; 3 x 07h
	defb 095h			; copy 21
	defb 00dh,00fh,007h,003h,000h,0e0h,0e0h,0c0h
	defb 040h,040h,0c0h,0c0h,0e0h,060h,0e0h,060h
	defb 030h,0b8h,038h,0f0h,0e0h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 007h,00bh,00ch,00eh,00dh,006h,005h,02dh
	defb 079h,078h,02fh,01ch,007h
	defb 004h,000h			; 4 x 00h
	defb 004h,080h			; 4 x 80h
	defb 088h			; copy 8
	defb 040h,060h,090h,088h,0e8h,0b0h,0d0h,0d0h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 007h,00ch,00bh,009h,00bh,007h,007h,02bh
	defb 05fh,04fh,03fh,01fh,007h
	defb 004h,000h			; 4 x 00h
	defb 004h,080h			; 4 x 80h
	defb 0c8h			; copy 72
	defb 0c0h,0a0h,070h,0f8h,0f8h,0d0h,0b0h,030h
	defb 004h,006h,00ch,00eh,011h,01bh,01bh,011h
	defb 009h,00bh,00fh,00bh,017h,01fh,00fh,003h
	defb 020h,0a0h,040h,0c0h,0a0h,020h,010h,088h
	defb 07ch,01eh,03ch,038h,0feh,0ffh,0f8h,0e0h
	defb 007h,005h,00bh,009h,01fh,017h,017h,01fh
	defb 00fh,00fh,009h,00dh,01bh,01fh,00fh,003h
	defb 0e0h,060h,0c0h,0c0h,0e0h,0e0h,0f0h,0f8h
	defb 064h,012h,024h,038h,0feh,0ffh,0f8h,0e0h
	defb 004h,000h			; 4 x 00h
	defb 003h,001h			; 3 x 01h
	defb 089h			; copy 9
	defb 003h,002h,005h,009h,00dh,00ch,007h,003h
	defb 003h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 0e0h,070h,090h,070h,0b0h,060h,0c0h,064h
	defb 01eh,09eh,0d4h,038h,070h
	defb 004h,000h			; 4 x 00h
	defb 003h,001h			; 3 x 01h
	defb 002h,003h			; 2 x 03h
	defb 087h			; copy 7
	defb 006h,00fh,00fh,00bh,007h,002h,007h
	defb 003h,000h			; 3 x 00h
	defb 0c4h			; copy 68
	defb 0e0h,090h,070h,090h,0d0h,0e0h,0e0h,0a4h
	defb 0fah,0e2h,0ech,0d8h,0f0h,005h,004h,005h
	defb 007h,006h,004h,00ah,031h,07eh,078h,050h
	defb 030h,07fh,03fh,00fh,000h,010h,038h,064h
	defb 044h,06ch,0cch,0a4h,028h,028h,038h,03ch
	defb 01eh,0feh,0f8h,0e0h,000h,006h,007h,006h
	defb 004h,005h,007h,00dh,03fh,04eh,058h,070h
	defb 030h,07fh,03fh,00fh,000h,0f0h,0e8h,0fch
	defb 0fch,0f4h,074h,0bch
	defb 003h,038h			; 3 x 38h
	defb 085h			; copy 5
	defb 024h,012h,0feh,0f8h,0e0h
	defb 004h,000h			; 4 x 00h
	defb 004h,001h			; 4 x 01h
	defb 099h			; copy 25
	defb 002h,005h,007h,004h,007h,007h,005h,005h
	defb 003h,000h,000h,0e0h,070h,090h,070h,0b0h
	defb 060h,0a0h,050h,0f0h,0d0h,0d0h,0e0h,050h
	defb 0a0h
	defb 003h,000h			; 3 x 00h
	defb 004h,001h			; 4 x 01h
	defb 0d1h			; copy 81
	defb 003h,007h,006h,007h,004h,004h,006h,006h
	defb 002h,000h,000h,0e0h,090h,070h,090h,0d0h
	defb 0e0h,0e0h,0f0h,050h,070h,0f0h,0e0h,0f0h
	defb 070h,004h,004h,002h,003h,003h,002h,002h
	defb 004h,005h,004h,007h,00fh,01eh,01fh,00fh
	defb 007h,030h,020h,0e0h,0b0h,020h,0e0h,040h
	defb 0c0h,060h,0e0h,0a0h,0d0h,0f0h,060h,0c0h
	defb 000h,007h,007h,003h,002h,002h,003h,003h
	defb 007h,006h,007h,006h,00ch,01dh,01ch,00fh
	defb 007h,0f0h,0f0h,070h,070h,0f0h,060h,0e0h
	defb 060h
	defb 003h,0e0h			; 3 x E0h
	defb 084h			; copy 4
	defb 0b0h,0f0h,0e0h,0c0h
	defb 005h,000h			; 5 x 00h
	defb 004h,001h			; 4 x 01h
	defb 088h			; copy 8
	defb 002h,006h,009h,011h,017h,00dh,00bh,00bh
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 0e0h,070h,090h,070h,0b0h,060h,0a0h,0b4h
	defb 09eh,01eh,0f4h,038h,0e0h
	defb 004h,000h			; 4 x 00h
	defb 004h,001h			; 4 x 01h
	defb 088h			; copy 8
	defb 003h,005h,00eh,01fh,01fh,00bh,00dh,00ch
	defb 003h,000h			; 3 x 00h
	defb 0dfh			; copy 95
	defb 0e0h,090h,070h,090h,0d0h,0e0h,0e0h,0d4h
	defb 0fah,0f2h,0fch,0f8h,0e0h,004h,005h,002h
	defb 003h,005h,004h,008h,011h,03eh,078h,03ch
	defb 01ch,07fh,0ffh,01fh,007h,020h,060h,030h
	defb 070h,088h,0d8h,0d8h,088h,090h,0d0h,0f0h
	defb 0d0h,0e8h,0f8h,0f0h,0c0h,007h,006h,003h
	defb 003h,007h,007h,00fh,01fh,026h,048h,024h
	defb 01ch,07fh,0ffh,01fh,007h,0e0h,0a0h,0d0h
	defb 090h,0f8h,0e8h,0e8h,0f8h,0f0h,0f0h,090h
	defb 0b0h,0d8h,0f8h,0f0h,0c0h,000h,003h,005h
	defb 007h,01fh,027h,020h,028h,012h,01ch,008h
	defb 00ch,00fh,00dh,008h,015h,000h,080h
	defb 003h,0c0h			; 3 x C0h
	defb 0b6h			; copy 54
	defb 0a0h,070h,088h,048h,048h,078h,0f0h,0e0h
	defb 0a0h,0a0h,090h,000h,003h,006h,004h,01eh
	defb 03bh,03fh,037h,01dh,013h,00fh,00bh,00fh
	defb 00ah,00fh,01bh,000h,080h,040h,040h,0c0h
	defb 0e0h,090h,078h,0f8h,0f8h,0c8h,030h,0e0h
	defb 060h,060h,0f0h,019h,011h,01bh,01fh,011h
	defb 009h,009h,00dh,009h,005h,007h
	defb 003h,00fh			; 3 x 0Fh
	defb 086h			; copy 6
	defb 007h,003h,010h,0d0h,090h,0d0h
	defb 003h,0f0h			; 3 x F0h
	defb 099h			; copy 25
	defb 060h,000h,000h,0e0h,0f8h,0fch,0fch,0f8h
	defb 0c0h,017h,01fh,017h,013h,01fh,00fh,00fh
	defb 00bh,00fh,007h,007h,00dh,00ch,00ch,007h
	defb 003h
	defb 004h,0f0h			; 4 x F0h
	defb 09dh			; copy 29
	defb 0d0h,0b0h,090h,060h,000h,000h,0e0h,0f8h
	defb 0fch,0fch,0f8h,0c0h,003h,005h,007h,01fh
	defb 027h,020h,028h,012h,01ch,008h,00ch,00fh
	defb 00dh,008h,01ch,017h,080h
	defb 003h,0c0h			; 3 x C0h
	defb 0b6h			; copy 54
	defb 0a0h,070h,088h,048h,048h,078h,0f0h,0e0h
	defb 0a0h,090h,010h,070h,003h,006h,004h,01eh
	defb 03bh,03fh,037h,01dh,013h,00fh,00bh,00fh
	defb 00ah,00fh,013h,01bh,080h,040h,040h,0c0h
	defb 0e0h,090h,078h,0f8h,0f8h,0c8h,030h,0e0h
	defb 060h,070h,0f0h,090h,019h,011h,019h,01bh
	defb 009h,00dh,00dh,009h,00bh,00fh
	defb 003h,01bh			; 3 x 1Bh
	defb 09ah			; copy 26
	defb 00fh,003h,000h,050h,090h,0d0h,0b0h,090h
	defb 090h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,0fch
	defb 0fch,0f0h,000h,017h,01fh,017h,017h,00fh
	defb 00bh,00bh
	defb 003h,00fh			; 3 x 0Fh
	defb 0a8h			; copy 40
	defb 01dh,015h,01dh,00fh,003h,000h,0b0h,0f0h
	defb 0f0h,0d0h,0f0h,0f0h,0e0h,0e0h,0a0h,090h
	defb 090h,0f8h,0fch,0fch,0f0h,000h,000h,003h
	defb 005h,007h,01fh,027h,020h,028h,012h,01ch
	defb 008h,00ch,00fh,00dh,008h,015h,000h,080h
	defb 003h,0c0h			; 3 x C0h
	defb 0afh			; copy 47
	defb 0a0h,070h,088h,048h,048h,078h,0f0h,0e0h
	defb 0a0h,0a0h,090h,000h,003h,006h,004h,01eh
	defb 03bh,03fh,037h,01dh,013h,00fh,00bh,00fh
	defb 00ah,00fh,01bh,000h,080h,040h,040h,0c0h
	defb 0e0h,090h,078h,0f8h,0f8h,0c8h,030h,0e0h
	defb 060h,060h,0f0h,019h,017h,01bh,017h
	defb 003h,01fh			; 3 x 1Fh
	defb 08fh			; copy 15
	defb 00dh,001h,001h,007h,00fh,00fh,007h,003h
	defb 000h,030h,0d0h,050h,030h,090h,010h
	defb 003h,020h			; 3 x 20h
	defb 09dh			; copy 29
	defb 0a0h,0e0h,0f8h,0feh,0feh,0fch,0f0h,017h
	defb 01fh,017h,01fh,017h,01bh,013h,00dh,001h
	defb 001h,007h,00fh,00fh,007h,003h,000h,0d0h
	defb 030h,0b0h,0d0h,0f0h,0f0h
	defb 005h,0e0h			; 5 x E0h
	defb 0beh			; copy 62
	defb 0b8h,03eh,03eh,0fch,0f0h,000h,003h,007h
	defb 005h,01eh,027h,003h,07bh,05eh,05fh,07fh
	defb 06fh,03dh,03fh,01fh,017h,000h,080h,0c0h
	defb 0c0h,040h,0e0h,090h,0e8h,0e8h,048h,0c8h
	defb 0b8h,070h,0b0h,0a0h,010h,000h,003h,004h
	defb 006h,01dh,03ch,07eh,057h,07fh,073h,079h
	defb 05fh,02fh,03eh,01dh,01dh,000h,080h,040h
	defb 040h,0c0h,0e0h,0f0h,0b8h,0b8h
	defb 003h,0f8h			; 3 x F8h
	defb 0ach			; copy 44
	defb 090h,070h,0e0h,0f0h,00ch,019h,01dh,017h
	defb 019h,00dh,009h,00dh,003h,009h,00bh,01fh
	defb 03fh,039h,01fh,00fh,0b0h,050h,040h,0a0h
	defb 020h,0c0h,0e0h,0c0h,000h,000h,0e0h,0f8h
	defb 0fch,0fch,0f8h,0e0h,013h,017h,013h,019h
	defb 017h,013h,00fh,00bh
	defb 003h,00fh			; 3 x 0Fh
	defb 0cdh			; copy 77
	defb 01bh,039h,03fh,01fh,00fh,070h,0b0h,0b0h
	defb 060h,0e0h,0e0h,0a0h,0c0h,000h,000h,0e0h
	defb 0f8h,0fch,0fch,0f8h,0e0h,003h,007h,005h
	defb 01eh,027h,003h,07bh,05eh,05fh,07fh,06fh
	defb 03dh,03fh,01fh,017h,009h,080h,0c0h,0c0h
	defb 040h,0e0h,090h,0e8h,0e8h,048h,0c8h,0b8h
	defb 070h,0b0h,0a0h,000h,0d0h,003h,004h,006h
	defb 01dh,03ch,07eh,057h,07fh,073h,079h,05fh
	defb 02fh,03eh,01dh,01dh,017h,080h,040h,040h
	defb 0c0h,0e0h,0f0h,0b8h,0b8h
	defb 003h,0f8h			; 3 x F8h
	defb 09fh			; copy 31
	defb 090h,070h,0e0h,0f0h,0b0h,01dh,017h,00bh
	defb 019h,01fh,011h,01dh,013h,00bh,01fh,01fh
	defb 03fh,037h,01fh,00fh,000h,060h,0d0h,090h
	defb 080h,060h,020h,0a0h,0e0h,0f0h,0dch
	defb 003h,0feh			; 3 x FEh
	defb 09dh			; copy 29
	defb 0fch,0f0h,000h,013h,01bh,01dh,017h,013h
	defb 01fh,01bh,01fh,01fh,017h,013h,03bh,03bh
	defb 01fh,00fh,000h,0b0h,030h,070h,0f0h,0a0h
	defb 0e0h,0e0h,020h,030h,0bch
	defb 003h,0feh			; 3 x FEh
	defb 0bch			; copy 60
	defb 0fch,0f0h,000h,000h,003h,007h,005h,01eh
	defb 027h,003h,07bh,05eh,05fh,07fh,06fh,03dh
	defb 03fh,01fh,017h,000h,080h,0c0h,0c0h,040h
	defb 0e0h,090h,0e8h,0e8h,048h,0c8h,0b8h,070h
	defb 0b0h,0a0h,010h,000h,003h,004h,006h,01dh
	defb 03ch,07eh,057h,07fh,073h,079h,05fh,02fh
	defb 03eh,01dh,01dh,000h,080h,040h,040h,0c0h
	defb 0e0h,0f0h,0b8h,0b8h
	defb 003h,0f8h			; 3 x F8h
	defb 08ch			; copy 12
	defb 090h,070h,0e0h,0f0h,01ch,019h,005h,00fh
	defb 009h,007h,00fh,007h
	defb 003h,001h			; 3 x 01h
	defb 09dh			; copy 29
	defb 00fh,01fh,01fh,00fh,003h,080h,0b0h,050h
	defb 050h,0d0h,080h,020h,060h,080h,020h,0a0h
	defb 0f0h,0fch,03eh,0feh,0fch,01bh,017h,01bh
	defb 009h,00fh,00fh,00bh,007h
	defb 003h,001h			; 3 x 01h
	defb 08dh			; copy 13
	defb 00fh,01fh,01fh,00fh,003h,070h,050h,0b0h
	defb 0b0h,030h,070h,0e0h,0a0h
	defb 003h,0e0h			; 3 x E0h
	defb 0c5h			; copy 69
	defb 0b0h,03ch,0feh,0feh,0fch,000h,000h,003h
	defb 005h,006h,007h,006h,003h,003h,047h,0ffh
	defb 07eh,067h,01eh,00fh,002h,000h,000h,080h
	defb 0c0h,040h,0c0h,0e0h,0d0h,038h,0ach,06ch
	defb 028h,070h,0e0h,070h,030h,000h,000h,003h
	defb 006h,005h,004h,005h,003h,003h,047h,0feh
	defb 033h,07ch,011h,00eh,003h,000h,000h,080h
	defb 040h,0c0h,0c0h,0e0h,0b0h,0f8h,07ch,0bch
	defb 0f8h,0f0h,0e0h,090h,0f0h
	defb 041h,000h			; 65 x 00h
	defb 0bfh			; copy 63
	defb 003h,005h,006h,007h,006h,003h,003h,047h
	defb 0ffh,07eh,067h,01eh,00fh,003h,002h,000h
	defb 080h,0c0h,040h,0c0h,0e0h,0d0h,038h,0ach
	defb 06ch,02ch,0f8h,0e0h,060h,020h,090h,000h
	defb 003h,006h,005h,004h,005h,003h,003h,047h
	defb 0feh,033h,07ch,011h,00eh,003h,007h,000h
	defb 080h,040h,0c0h,0c0h,0e0h,0b0h,0f8h,07ch
	defb 0bch,0fch,0f8h,0e0h,0a0h,0e0h,070h
	defb 042h,000h			; 66 x 00h
	defb 0beh			; copy 62
	defb 003h,005h,006h,007h,006h,003h,003h,047h
	defb 0ffh,07eh,067h,01eh,00fh,002h,000h,000h
	defb 080h,0c0h,040h,0c0h,0e0h,0d0h,038h,0ach
	defb 06ch,028h,070h,0e0h,070h,030h,000h,000h
	defb 003h,006h,005h,004h,005h,003h,003h,047h
	defb 0feh,033h,07ch,011h,00eh,003h,000h,000h
	defb 080h,040h,0c0h,0c0h,0e0h,0b0h,0f8h,07ch
	defb 0bch,0f8h,0f0h,0e0h,090h,0f0h
	defb 042h,000h			; 66 x 00h
	defb 0beh			; copy 62
	defb 001h,002h,003h,003h,005h,019h,010h,03fh
	defb 037h,027h,01dh,012h,00fh,00dh,000h,000h
	defb 0c0h,0e0h,020h,0e0h,060h,0f0h,0d0h,072h
	defb 0ffh,0feh,0feh,0d8h,0c0h,0f0h,000h,000h
	defb 001h,003h,002h,003h,00fh,01fh,01fh,024h
	defb 02fh,03eh,012h,01dh,00fh,00eh,000h,000h
	defb 0c0h,020h,0e0h,020h,0a0h,0f0h,0f0h,0d2h
	defb 0ffh,08ch,0feh,0e8h,0f0h,0f0h
	defb 041h,000h			; 65 x 00h
	defb 0bfh			; copy 63
	defb 001h,002h,003h,003h,005h,019h,010h,03fh
	defb 037h,027h,01dh,012h,00fh,00dh,00ah,000h
	defb 0c0h,0e0h,020h,0e0h,060h,0f0h,0d0h,072h
	defb 0ffh,0feh,0feh,0d8h,0c0h,0f0h,060h,000h
	defb 001h,003h,002h,003h,00fh,01fh,01fh,024h
	defb 02fh,03eh,012h,01dh,00fh,00eh,00dh,000h
	defb 0c0h,020h,0e0h,020h,0a0h,0f0h,0f0h,0d2h
	defb 0ffh,08ch,0feh,0e8h,0f0h,0f0h,0e0h
	defb 042h,000h			; 66 x 00h
	defb 0beh			; copy 62
	defb 001h,002h,003h,003h,005h,019h,010h,03fh
	defb 037h,027h,01dh,012h,00fh,00dh,000h,000h
	defb 0c0h,0e0h,020h,0e0h,060h,0f0h,0d0h,072h
	defb 0ffh,0feh,0feh,0d8h,0c0h,0f0h,000h,000h
	defb 001h,003h,002h,003h,00fh,01fh,01fh,024h
	defb 02fh,03eh,012h,01dh,00fh,00eh,000h,000h
	defb 0c0h,020h,0e0h,020h,0a0h,0f0h,0f0h,0d2h
	defb 0ffh,08ch,0feh,0e8h,0f0h,0f0h
	defb 043h,000h			; 67 x 00h
	defb 08dh			; copy 13
	defb 001h,002h,003h,007h,006h,00dh,00bh,00fh
	defb 00fh,00eh,00dh,018h,001h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 0c0h,0e0h,0e0h,030h,0c8h,014h,0a6h,0e2h
	defb 0f3h,07fh,09eh,01ch,006h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 001h,003h,003h,004h,009h,00ah,00fh,008h
	defb 007h,009h,002h,017h,01fh
	defb 003h,000h			; 3 x 00h
	defb 09ah			; copy 26
	defb 0c0h,020h,0e0h,0f0h,038h,0ech,0feh,07eh
	defb 0bfh,0ffh,07eh,0ech,0feh,013h,03bh,027h
	defb 012h,016h,002h,016h,01eh,016h,01eh,03ch
	defb 02ch,03ch
	defb 003h,000h			; 3 x 00h
	defb 08ah			; copy 10
	defb 0e6h,0d6h,0c6h,08eh,0ech,0fch,0fch,0f8h
	defb 0f8h,078h
	defb 006h,000h			; 6 x 00h
	defb 08dh			; copy 13
	defb 02fh,027h,03fh,02eh,00eh,01eh,01eh,012h
	defb 01ah,01eh,034h,034h,03ch
	defb 003h,000h			; 3 x 00h
	defb 08ah			; copy 10
	defb 0feh,0eeh,0feh,0feh,0fch,09ch,0fch,098h
	defb 0c8h,078h
	defb 00ah,000h			; 10 x 00h
	defb 08ch			; copy 12
	defb 003h,005h,007h,00eh,02dh,00ah,06fh,04fh
	defb 03fh,01fh,01eh,019h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,0c0h,070h,098h,02ch,084h,0a6h
	defb 0feh,07ch,018h,0b8h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 003h,006h,007h,019h,032h,035h,05fh,078h
	defb 037h,01ch,019h,016h
	defb 004h,000h			; 4 x 00h
	defb 098h			; copy 24
	defb 080h,040h,0c0h,0f0h,078h,0dch,0fch,07eh
	defb 0beh,0fch,0f8h,058h,011h,013h,02fh,033h
	defb 032h,02eh,01eh,016h,03eh,03eh,02eh,01ch
	defb 004h,000h			; 4 x 00h
	defb 088h			; copy 8
	defb 00ch,08ch,0bch,0cch,08ch,09ch,0fch,0f8h
	defb 003h,0fch			; 3 x FCh
	defb 081h			; copy 1
	defb 078h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 01fh,02fh,03fh,02fh,02eh,03eh,032h,01ah
	defb 03eh,032h,036h,01ch
	defb 004h,000h			; 4 x 00h
	defb 002h,0fch			; 2 x FCh
	defb 081h			; copy 1
	defb 0dch
	defb 004h,0fch			; 4 x FCh
	defb 085h			; copy 5
	defb 098h,0bch,0fch,08ch,078h
	defb 007h,000h			; 7 x 00h
	defb 08dh			; copy 13
	defb 007h,00bh,00fh,01eh,02dh,04ah,0ebh,08fh
	defb 09fh,07fh,036h,061h,061h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0c0h,060h,090h,038h,098h,0f0h,0f0h
	defb 030h,018h,0b8h,00ch
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 007h,00ch,00fh,019h,032h,075h,0dfh,0fch
	defb 0fbh,07ch,039h,07eh,05fh
	defb 004h,000h			; 4 x 00h
	defb 096h			; copy 22
	defb 080h,0c0h,0e0h,070h,0f8h,0f8h,030h,0d0h
	defb 0f0h,0f8h,058h,0fch,04fh,057h,067h,02eh
	defb 03eh,016h,01eh,03eh,02eh,01ch
	defb 006h,000h			; 6 x 00h
	defb 08ch			; copy 12
	defb 09ch,08ch,0cch,09ch,0cch,0ech,0fch,0f8h
	defb 0f8h,07ch,07ch,078h
	defb 004h,000h			; 4 x 00h
	defb 08ah			; copy 10
	defb 07fh,06fh,07fh,03eh,032h,01ah,01eh,032h
	defb 036h,01ch
	defb 006h,000h			; 6 x 00h
	defb 081h			; copy 1
	defb 0ech
	defb 005h,0fch			; 5 x FCh
	defb 086h			; copy 6
	defb 09ch,098h,0f8h,05ch,04ch,078h
	defb 007h,000h			; 7 x 00h
	defb 08dh			; copy 13
	defb 007h,00fh,00fh,009h,00bh,009h,01bh,015h
	defb 030h,02fh,019h,016h,018h
	defb 004h,000h			; 4 x 00h
	defb 002h,080h			; 2 x 80h
	defb 08ah			; copy 10
	defb 0fch,0feh,07fh,04fh,0e6h,0d7h,0c3h,0c3h
	defb 003h,0a7h
	defb 003h,000h			; 3 x 00h
	defb 082h			; copy 2
	defb 007h,009h
	defb 003h,00fh			; 3 x 0Fh
	defb 088h			; copy 8
	defb 01fh,017h,01bh,02fh,038h,037h,019h,037h
	defb 004h,000h			; 4 x 00h
	defb 002h,080h			; 2 x 80h
	defb 097h			; copy 23
	defb 0fch,0c6h,077h,07fh,0feh,03fh,07fh,0bfh
	defb 0ffh,07fh,027h,04fh,07fh,0fch,09fh,08fh
	defb 0cfh,09fh,0dfh,09fh,04fh,033h,00eh
	defb 003h,000h			; 3 x 00h
	defb 08bh			; copy 11
	defb 03eh,09ch,0eeh,0aeh,0c6h,0e6h,0feh,0feh
	defb 09ch,0f8h,0e0h
	defb 005h,000h			; 5 x 00h
	defb 08dh			; copy 13
	defb 03fh,078h,048h,09bh,0f9h,0fdh,0ffh,0ffh
	defb 0bfh,0efh,073h,03fh,00eh
	defb 003h,000h			; 3 x 00h
	defb 08bh			; copy 11
	defb 0feh,0fch,09eh,0deh,0feh,0feh,0ceh,09eh
	defb 0fch,0f8h,0e0h
	defb 008h,000h			; 8 x 00h
	defb 08dh			; copy 13
	defb 00eh,01fh,00fh,003h,017h,003h,037h,02bh
	defb 030h,00fh,019h,016h,01bh
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 078h,0fch,0deh,0ceh,04ch,066h,086h,0e6h
	defb 0ceh,0ech,03ch,0deh
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 00eh,013h,00fh,01fh,01fh,03fh,02fh,037h
	defb 02fh,038h,017h,019h,017h
	defb 004h,000h			; 4 x 00h
	defb 097h			; copy 23
	defb 078h,0c4h,0f6h,0feh,07ch,07eh,0feh,03eh
	defb 07eh,0bch,0fch,0beh,007h,03fh,036h,047h
	defb 047h,077h,07fh,067h,03fh,01fh,001h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 0ceh,0f6h,057h,0f3h,0e3h,0fbh,0ffh,0dfh
	defb 0feh,01eh,0fch
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 03ch,024h,04dh,07ch,07eh,07fh,04fh,05fh
	defb 063h,01fh,001h
	defb 005h,000h			; 5 x 00h
	defb 083h			; copy 3
	defb 07eh,04eh,0efh
	defb 003h,0ffh			; 3 x FFh
	defb 002h,0e7h			; 2 x E7h
	defb 083h			; copy 3
	defb 00eh,0feh,0fch
	defb 008h,000h			; 8 x 00h
	defb 08dh			; copy 13
	defb 001h,003h,003h,03fh,07fh,07dh,065h,06fh
	defb 051h,087h,084h,0b0h,04bh
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 0e0h,0f0h,0f0h,030h,0b0h,038h,098h,018h
	defb 08ch,0ech,0fch,018h,01ch
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 001h,003h,003h,03fh,047h,05dh,07dh,05fh
	defb 0feh,0fch,0fbh,0cfh,0fch
	defb 003h,000h			; 3 x 00h
	defb 082h			; copy 2
	defb 0e0h,030h
	defb 003h,0f0h			; 3 x F0h
	defb 003h,0f8h			; 3 x F8h
	defb 08fh			; copy 15
	defb 07ch,03ch,0dch,0f8h,0fch,03dh,033h,02fh
	defb 03bh,007h,04fh,03fh,03fh,013h,00fh
	defb 006h,000h			; 6 x 00h
	defb 08dh			; copy 13
	defb 0ech,0e6h,0feh,03bh,0f3h,0e3h,0e7h,0f3h
	defb 0ffh,0f3h,0e7h,09eh,0f8h
	defb 003h,000h			; 3 x 00h
	defb 08ah			; copy 10
	defb 03bh,03eh,032h,026h,07eh,07fh,067h,033h
	defb 01fh,00fh
	defb 006h,000h			; 6 x 00h
	defb 08dh			; copy 13
	defb 0dch,03eh,026h,0f7h,07fh,07fh,0ffh,0ffh
	defb 0f3h,0efh,09fh,0feh,0f8h
	defb 006h,000h			; 6 x 00h
	defb 08ch			; copy 12
	defb 003h,005h,006h,01fh,07eh,0f7h,0bfh,07fh
	defb 005h,005h,007h,003h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 080h,0f0h,04ch,0f8h,09bh,006h,0fbh,08ah
	defb 0cfh,0dfh,03fh,0f9h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 003h,006h,00dh,01ch,06dh,08fh,0ffh,07fh
	defb 007h,006h,007h,003h
	defb 004h,000h			; 4 x 00h
	defb 083h			; copy 3
	defb 080h,070h,0feh
	defb 003h,0ffh			; 3 x FFh
	defb 086h			; copy 6
	defb 036h,0ffh,03eh,03fh,0ffh,0f9h
	defb 007h,000h			; 7 x 00h
	defb 08ah			; copy 10
	defb 0fbh,084h,05fh,0bfh,01fh,0f8h,007h,05fh
	defb 0beh,0f0h
	defb 006h,000h			; 6 x 00h
	defb 088h			; copy 8
	defb 0e0h,0f0h,0f0h,0f8h,0c0h,060h,0e0h,0f0h
	defb 008h,000h			; 8 x 00h
	defb 08ah			; copy 10
	defb 0fbh,0ffh,0bfh,07fh,0fch,02fh,0ffh,0bfh
	defb 0feh,0f0h
	defb 006h,000h			; 6 x 00h
	defb 088h			; copy 8
	defb 0e0h,090h,0f0h,0f8h,0c0h,0e0h,060h,0f0h
	defb 005h,000h			; 5 x 00h
	defb 084h			; copy 4
	defb 001h,002h,003h,003h
	defb 004h,00fh			; 4 x 0Fh
	defb 002h,00bh			; 2 x 0Bh
	defb 082h			; copy 2
	defb 00eh,007h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 0c0h,0f8h,026h,0fch,04dh,083h,0fdh,00dh
	defb 06fh,09fh,039h,0f0h
	defb 004h,000h			; 4 x 00h
	defb 086h			; copy 6
	defb 001h,003h,002h,006h,00eh,00bh
	defb 003h,00fh			; 3 x 0Fh
	defb 083h			; copy 3
	defb 00ch,00fh,007h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 0c0h,038h,0ffh,07fh,0ffh,0ffh,09bh,0ffh
	defb 09fh,07fh,0f9h,0f0h
	defb 007h,000h			; 7 x 00h
	defb 08ah			; copy 10
	defb 073h,0c9h,02fh,05fh,08fh,0ffh,080h,0d7h
	defb 0efh,078h
	defb 006h,000h			; 6 x 00h
	defb 088h			; copy 8
	defb 0c0h,0e0h,0e0h,0f0h,0f8h,008h,0f8h,0fch
	defb 008h,000h			; 8 x 00h
	defb 08ah			; copy 10
	defb 0fbh,0ffh,0dfh,0bfh,0ffh,045h,0ffh,0efh
	defb 0ffh,078h
	defb 006h,000h			; 6 x 00h
	defb 088h			; copy 8
	defb 0c0h,020h,0e0h,0f0h,098h,0f8h,0e8h,0fch
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 003h,005h,006h,007h,006h,03eh,03ch,023h
	defb 03eh,01fh,007h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 080h,0f0h,04ch,0f8h,09bh,016h,01eh,0ffh
	defb 03fh,0ffh,0e1h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 003h,006h,005h,004h,005h,03fh,00fh,03eh
	defb 033h,01fh,007h
	defb 005h,000h			; 5 x 00h
	defb 083h			; copy 3
	defb 080h,070h,0feh
	defb 004h,0ffh			; 4 x FFh
	defb 084h			; copy 4
	defb 04ah,0ffh,0ffh,0e1h
	defb 008h,000h			; 8 x 00h
	defb 089h			; copy 9
	defb 0e7h,09fh,05fh,0bfh,01fh,0ffh,088h,0edh
	defb 07eh
	defb 008h,000h			; 8 x 00h
	defb 002h,080h			; 2 x 80h
	defb 085h			; copy 5
	defb 0f0h,0fch,084h,07ch,0feh
	defb 008h,000h			; 8 x 00h
	defb 089h			; copy 9
	defb 0efh,0f9h,0bfh,07fh,0ffh,0a6h,0ffh,0f3h
	defb 07eh
	defb 008h,000h			; 8 x 00h
	defb 002h,080h			; 2 x 80h
	defb 085h			; copy 5
	defb 0f0h,0cch,0fch,0f4h,0feh
	defb 008h,000h			; 8 x 00h
	defb 088h			; copy 8
	defb 007h,00fh,00fh,01fh,003h,006h,007h,00fh
	defb 008h,000h			; 8 x 00h
	defb 08ah			; copy 10
	defb 0dfh,021h,0fah,0fdh,0f8h,01fh,0e0h,0fah
	defb 07dh,00fh
	defb 006h,000h			; 6 x 00h
	defb 088h			; copy 8
	defb 007h,009h,00fh,01fh,003h,007h,006h,00fh
	defb 008h,000h			; 8 x 00h
	defb 08ah			; copy 10
	defb 0dfh,0ffh,0fdh,0feh,03fh,0f4h,0ffh,0fdh
	defb 07fh,00fh
	defb 003h,000h			; 3 x 00h
	defb 08ch			; copy 12
	defb 001h,00eh,033h,01fh,0d9h,060h,0dfh,051h
	defb 0f3h,0fbh,0fch,09fh
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 0c0h,0e0h,020h,0f8h,07eh,0efh,0fdh,0feh
	defb 0a0h,0a0h,0e0h,0c0h
	defb 004h,000h			; 4 x 00h
	defb 083h			; copy 3
	defb 001h,00fh,07eh
	defb 003h,0ffh			; 3 x FFh
	defb 086h			; copy 6
	defb 06ch,0ffh,07ch,0fch,0ffh,09fh
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 0c0h,020h,0f0h,038h,0b6h,0f1h,0ffh,0feh
	defb 0e0h,060h,0e0h,0c0h
	defb 007h,000h			; 7 x 00h
	defb 088h			; copy 8
	defb 003h,007h,007h,00fh,01fh,010h,01fh,03fh
	defb 008h,000h			; 8 x 00h
	defb 08ah			; copy 10
	defb 0ceh,093h,0f4h,0fah,0f1h,0ffh,001h,0ebh
	defb 0f7h,01eh
	defb 006h,000h			; 6 x 00h
	defb 088h			; copy 8
	defb 003h,004h,007h,00fh,019h,01fh,017h,03fh
	defb 008h,000h			; 8 x 00h
	defb 08ah			; copy 10
	defb 0dfh,0ffh,0fbh,0fdh,0ffh,0a2h,0ffh,0f7h
	defb 0ffh,01eh
	defb 003h,000h			; 3 x 00h
	defb 08ch			; copy 12
	defb 003h,01dh,066h,03fh,0b2h,0c1h,0bfh,0b0h
	defb 0f6h,0f9h,09ch,00fh
	defb 004h,000h			; 4 x 00h
	defb 084h			; copy 4
	defb 080h,0c0h,040h,0c0h
	defb 004h,0f0h			; 4 x F0h
	defb 002h,0d0h			; 2 x D0h
	defb 082h			; copy 2
	defb 070h,0e0h
	defb 004h,000h			; 4 x 00h
	defb 08ch			; copy 12
	defb 003h,01eh,0fdh,0feh,0ffh,0ffh,0d9h,0ffh
	defb 0f9h,0feh,09fh,00fh
	defb 004h,000h			; 4 x 00h
	defb 086h			; copy 6
	defb 080h,040h,0c0h,060h,070h,0d0h
	defb 003h,0f0h			; 3 x F0h
	defb 083h			; copy 3
	defb 030h,0f0h,0e0h
	defb 008h,000h			; 8 x 00h
	defb 002h,001h			; 2 x 01h
	defb 085h			; copy 5
	defb 00fh,03fh,021h,03eh,07fh
	defb 008h,000h			; 8 x 00h
	defb 089h			; copy 9
	defb 0e7h,0f9h,0fah,0fdh,0f8h,0ffh,011h,0b7h
	defb 07eh
	defb 008h,000h			; 8 x 00h
	defb 002h,001h			; 2 x 01h
	defb 085h			; copy 5
	defb 00fh,033h,03fh,02fh,07fh
	defb 008h,000h			; 8 x 00h
	defb 089h			; copy 9
	defb 0f7h,09fh,0fdh,0feh,0ffh,065h,0ffh,0cfh
	defb 07eh
	defb 004h,000h			; 4 x 00h
	defb 08bh			; copy 11
	defb 001h,00eh,033h,01fh,0d9h,068h,078h,0ffh
	defb 0fch,0ffh,087h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 0c0h,0e0h,020h,0e0h,060h,07ch,03ch,0c4h
	defb 07ch,0f8h,0e0h
	defb 005h,000h			; 5 x 00h
	defb 083h			; copy 3
	defb 001h,00fh,07eh
	defb 004h,0ffh			; 4 x FFh
	defb 084h			; copy 4
	defb 052h,0ffh,0ffh,087h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 0c0h,020h,0e0h,020h,0a0h,0fch,0f0h,07ch
	defb 0cch,0f8h,0e0h
	defb 00dh,000h			; 13 x 00h
	defb 085h			; copy 5
	defb 001h,002h,003h,00dh,016h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 0c0h,0e0h,0e0h,098h,034h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 001h,003h,003h,00eh,019h
	defb 00bh,000h			; 11 x 00h
	defb 0b9h			; copy 57
	defb 0c0h,020h,0e0h,078h,0cch,02eh,035h,028h
	defb 027h,03ch,037h,03ch,00fh,01ch,03ah,039h
	defb 01fh,01fh,01bh,00fh,006h,084h,01ch,01ch
	defb 038h,018h,0f8h,018h,0f8h,00ch,01ch,0feh
	defb 0feh,0fch,0f8h,0c0h,000h,031h,02ah,03fh
	defb 03ch,027h,02fh,02fh,01bh,017h,03fh,03fh
	defb 01bh,019h,01dh,00fh,006h,07ch,0ech,0f4h
	defb 0d8h
	defb 003h,0f8h			; 3 x F8h
	defb 088h			; copy 8
	defb 028h,0fch,0fch,0feh,0feh,0fch,0f8h,0c0h
	defb 00ch,000h			; 12 x 00h
	defb 085h			; copy 5
	defb 003h,005h,01eh,03ch,043h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 080h,0c0h,060h,0f0h,088h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 003h,006h,01dh,027h,07eh
	defb 00bh,000h			; 11 x 00h
	defb 0bfh			; copy 63
	defb 080h,040h,0e0h,0d0h,0f8h,077h,093h,0fdh
	defb 0f8h,0fch,0e7h,04fh,071h,03dh,019h,03dh
	defb 03fh,03fh,039h,01fh,00fh,088h,0a8h,0b8h
	defb 078h,0d8h,094h,0f4h,018h,0d8h,0bch,09eh
	defb 0feh,0feh,0fch,0e0h,000h,04bh,0feh,0f3h
	defb 09fh,09fh,0bfh,07bh,04fh,033h,017h,03bh
	defb 03fh,039h,03eh,01fh,00fh,0f8h,0f8h,078h
	defb 0e8h,0e8h,0ech,09ch,0f8h,0b8h,0dch
	defb 003h,0feh			; 3 x FEh
	defb 082h			; copy 2
	defb 0fch,0e0h
	defb 00ch,000h			; 12 x 00h
	defb 085h			; copy 5
	defb 007h,00bh,00ch,019h,03bh
	defb 00ch,000h			; 12 x 00h
	defb 002h,080h			; 2 x 80h
	defb 082h			; copy 2
	defb 0c0h,0f0h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 007h,00ch,00bh,01fh,02dh
	defb 00ch,000h			; 12 x 00h
	defb 002h,080h			; 2 x 80h
	defb 0c2h			; copy 66
	defb 0c0h,030h,03fh,03eh,07ch,079h,07fh,046h
	defb 07fh,044h,024h,01bh,018h,038h,03ch,07fh
	defb 03fh,007h,0b8h,084h,0fch,0ach,0e4h,0bch
	defb 0e4h,07ch,07ch,07eh,09fh,03fh,07fh,0feh
	defb 0f8h,080h,02fh,027h,057h,07eh,04fh,07fh
	defb 04ah,07fh,03fh,01ch,01fh,02fh,02fh,07fh
	defb 03fh,007h,0c8h,0fch,0d4h,0f4h,0fch,0e4h
	defb 07ch,0cch,0cch,0feh,0f7h,0e7h,0ffh,0feh
	defb 0f8h,080h
	defb 00ch,000h			; 12 x 00h
	defb 002h,001h			; 2 x 01h
	defb 082h			; copy 2
	defb 003h,00fh
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 0e0h,070h,090h,098h,0dch
	defb 00ch,000h			; 12 x 00h
	defb 002h,001h			; 2 x 01h
	defb 082h			; copy 2
	defb 003h,00ch
	defb 00bh,000h			; 11 x 00h
	defb 08ch			; copy 12
	defb 0e0h,090h,070h,0f8h,0b4h,01dh,021h,03fh
	defb 035h,027h,03dh,027h
	defb 003h,03eh			; 3 x 3Eh
	defb 0ebh			; copy 107
	defb 039h,07ch,07eh,03fh,00fh,001h,0fch,07ch
	defb 03eh,09eh,0feh,062h,0feh,022h,024h,0d8h
	defb 01ch,01eh,03eh,0feh,0fch,0f8h,013h,03fh
	defb 02bh,02fh,03fh,027h,03eh,033h,033h,03fh
	defb 02fh,067h,07fh,03fh,00fh,001h,0f4h,0e4h
	defb 0eah,07eh,0f2h,0feh,052h,0feh,0fch,038h
	defb 0fch,0f6h,0f6h,0feh,0fch,0f8h,000h,001h
	defb 001h,000h,000h,007h,00fh,00fh,01eh,018h
	defb 037h,03eh,01dh,01ch,03fh,019h,0c0h,020h
	defb 0a0h,0d0h,0f0h,0f0h,098h,0c8h,0a8h,050h
	defb 010h,010h,050h,000h,0e0h,0a0h,000h,001h
	defb 001h,000h,000h,007h,008h,00fh,01dh,027h
	defb 028h,025h,03eh,027h,026h,01eh,0c0h,0e0h
	defb 060h,0b0h,090h
	defb 003h,0f8h			; 3 x F8h
	defb 0a2h			; copy 34
	defb 0d8h,0b8h,0f0h,0f0h,0b0h,0f0h,060h,070h
	defb 00eh,018h,01bh,00dh,011h,00fh,011h,013h
	defb 03bh,03fh,01fh,01fh,00fh,007h,003h,001h
	defb 010h,050h,010h,060h,010h,0b0h,038h,098h
	defb 01ch,09ch
	defb 003h,0feh			; 3 x FEh
	defb 0c2h			; copy 66
	defb 0beh,09ch,0f8h,019h,017h,017h,013h,01fh
	defb 017h,01fh,01fh,03fh,023h,013h,01fh,00fh
	defb 007h,003h,001h,0f0h,0b0h,0f0h,090h,0f0h
	defb 0d0h,0f8h,0f8h,0fch,0fch,0feh,0deh,09eh
	defb 0deh,0fch,0f8h,000h,000h,003h,007h,005h
	defb 00eh,017h,003h,039h,03fh,03fh,03eh,017h
	defb 019h,02bh,037h,000h,000h,080h,0f0h,0f8h
	defb 058h,098h,0dch,0b8h,090h,010h,020h,0e0h
	defb 0e0h,020h
	defb 003h,000h			; 3 x 00h
	defb 0aah			; copy 42
	defb 003h,004h,006h,00dh,01ch,03eh,027h,02fh
	defb 03bh,033h,01bh,01fh,03dh,02fh,000h,000h
	defb 080h,070h,048h,0f8h,0fch,0f4h,0dch,0f0h
	defb 0f0h,0e0h,020h,0e0h,0e0h,0f0h,009h,01bh
	defb 013h,00bh,015h,01dh,01fh,01fh,00fh,003h
	defb 001h,001h
	defb 004h,000h			; 4 x 00h
	defb 09ch			; copy 28
	defb 090h,0f0h,030h,050h,090h,010h,038h,03ch
	defb 0fch,0fch,0bch,0b8h,0d8h,070h,000h,000h
	defb 037h,017h,01fh,017h,01dh,01dh,013h,01fh
	defb 00fh,003h,001h,001h
	defb 004h,000h			; 4 x 00h
	defb 08eh			; copy 14
	defb 070h,090h,0f0h,0b0h,0f0h,0f0h,0f8h,0fch
	defb 0bch,03ch,07ch,058h,0b8h,070h
	defb 005h,000h			; 5 x 00h
	defb 089h			; copy 9
	defb 001h,003h,039h,0fdh,0fah,02fh,003h,001h
	defb 001h
	defb 003h,000h			; 3 x 00h
	defb 091h			; copy 17
	defb 001h,000h,000h,0e0h,070h,090h,0f8h,0a4h
	defb 0eah,0d9h,079h,07fh,03dh,09eh,0deh,0c4h
	defb 0e4h
	defb 003h,000h			; 3 x 00h
	defb 087h			; copy 7
	defb 001h,007h,07fh,087h,0a7h,07eh,003h
	defb 003h,001h			; 3 x 01h
	defb 002h,000h			; 2 x 00h
	defb 096h			; copy 22
	defb 001h,000h,000h,0e0h,090h,070h,038h,07eh
	defb 0ffh,0efh,0cfh,0cfh,0e3h,0f1h,0aeh,0fch
	defb 09ch,001h,002h,003h,004h,006h
	defb 003h,004h			; 3 x 04h
	defb 09dh			; copy 29
	defb 002h,003h,007h,005h,00dh,01bh,01fh,000h
	defb 090h,030h,068h,0c8h,048h,064h,0feh,0beh
	defb 09fh,0ffh,0ffh,0feh,0f8h,0e0h,0c0h,000h
	defb 002h,003h,004h,007h,005h
	defb 003h,007h			; 3 x 07h
	defb 002h,003h			; 2 x 03h
	defb 088h			; copy 8
	defb 004h,006h,00eh,01dh,01fh,000h,070h,0f0h
	defb 003h,0f8h			; 3 x F8h
	defb 08ah			; copy 10
	defb 0fch,0f2h,0bah,093h,0ffh,0ffh,0feh,0f8h
	defb 0e0h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 0b8h			; copy 56
	defb 003h,005h,01eh,02bh,059h,074h,034h,019h
	defb 01dh,015h,00ch,01ch,01fh,016h,000h,000h
	defb 080h,0c0h,040h,0c2h,0f9h,03fh,07ch,070h
	defb 0c0h,040h,0c0h,0c0h,080h,020h,000h,000h
	defb 003h,006h,01dh,03eh,07fh,05fh,03fh,036h
	defb 013h,01ah,01fh,013h,01fh,019h,000h,000h
	defb 080h,040h,0c0h,042h,0ffh,0c3h,0cch,0f0h
	defb 003h,0c0h			; 3 x C0h
	defb 0b6h			; copy 54
	defb 040h,0c0h,0e0h,008h,019h,015h,011h,01bh
	defb 033h,026h,044h,048h,078h,0d3h,0ffh,0bfh
	defb 0bfh,0feh,070h,060h,010h,030h,0d0h,090h
	defb 090h,0a0h,0f0h,0f8h,0fch,0feh,0feh,0f8h
	defb 0c0h,000h,000h,017h,017h,01bh,01fh,017h
	defb 02fh,03eh,07ch,078h,078h,0b3h,0bfh,0ffh
	defb 0dfh,0feh,070h,0a0h,0f0h,0d0h
	defb 003h,0f0h			; 3 x F0h
	defb 088h			; copy 8
	defb 0e0h,0f0h,098h,0cch,0feh,0feh,0f8h,0c0h
	defb 005h,000h			; 5 x 00h
	defb 08dh			; copy 13
	defb 003h,01dh,037h,04eh,04fh,02bh,029h,019h
	defb 00ch,00fh,00ch,00fh,009h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 080h,0c0h,0c0h,060h,0f8h,02dh,04fh,037h
	defb 09fh,0a6h,060h,0e0h,0b0h
	defb 003h,000h			; 3 x 00h
	defb 08dh			; copy 13
	defb 003h,01eh,02fh,07dh,077h,03dh,03fh,01fh
	defb 00fh,00fh,00bh,00fh,00eh
	defb 003h,000h			; 3 x 00h
	defb 0b6h			; copy 54
	defb 080h,040h,0c0h,0e0h,098h,0d5h,0f2h,0f8h
	defb 0f9h,0e6h,0a0h,0e0h,050h,01ah,037h,04fh
	defb 07fh,044h,027h,013h,017h,011h,008h,008h
	defb 00ch,00ch,017h,010h,013h,000h,080h,0c0h
	defb 0c0h,060h,0d0h,088h,0e8h,078h,078h,0f0h
	defb 0f0h,0e0h,0e0h,020h,030h,016h,02fh,07ch
	defb 04ch,07fh,03ch,01eh,01bh,01fh
	defb 003h,00fh			; 3 x 0Fh
	defb 094h			; copy 20
	defb 00bh,01fh,01fh,00fh,000h,080h,040h,040h
	defb 0e0h,0f0h,0f8h,0b8h,0c8h,0c8h,010h,030h
	defb 020h,0e0h,0e0h,0d0h
	defb 003h,000h			; 3 x 00h
	defb 004h,001h			; 4 x 01h
	defb 099h			; copy 25
	defb 033h,07ch,07ch,031h,01fh,002h,001h,001h
	defb 002h,01ch,01ah,0eeh,072h,09ah,0fah,074h
	defb 0d4h,028h,0a8h,0f8h,0a8h,0b8h,098h,0f0h
	defb 050h
	defb 003h,000h			; 3 x 00h
	defb 004h,001h			; 4 x 01h
	defb 0ffh			; copy 127
	defb 032h,05fh,043h,03fh,01fh,003h,001h,001h
	defb 003h,01ch,016h,0eah,09eh,076h,03eh,0fch
	defb 07ch,0f8h,0f8h,0a8h,0f8h,068h,068h,0f0h
	defb 0b0h,018h,038h,06bh,095h,0feh,097h,082h
	defb 045h,039h,00fh,008h,00eh,007h,00eh,00fh
	defb 00bh,000h,000h,080h,0c0h,040h,0e0h,0d8h
	defb 0dch,08eh,0f9h,0bfh,06ch,060h,060h,0c0h
	defb 010h,018h,028h,05bh,0f6h,0fdh,0feh,0ffh
	defb 07bh,03fh,008h,00fh,009h,004h,009h,00fh
	defb 00ch,000h,000h,080h,040h,0c0h,060h,078h
	defb 0ech,0fah,09fh,0f3h,0ach,0e0h,0a0h,0e0h
	defb 0f0h,001h,002h,003h,003h,00fh,01eh,036h
	defb 020h,064h,07ch,07eh,02fh,01eh,00dh,004h
	defb 008h,0c0h,0e0h,0e0h,0f0h,0d8h,03ch,004h
	defb 044h,018h,010h,030h,0f0h,070h,0e0h,030h
	defb 010h,001h,003h,002h,003h,00dh,013h
	defb 082h			; copy 2
	defb 029h,03fh
	defb 003h,05fh			; 3 x 5Fh
	defb 08eh			; copy 14
	defb 03fh,015h,00fh,007h,00fh,0c0h,020h,020h
	defb 070h,0f8h,0e4h,0fch,0bch,0f8h
	defb 003h,0f0h			; 3 x F0h
	defb 0d4h			; copy 84
	defb 090h,0f0h,0d0h,0f0h,000h,003h,007h,005h
	defb 01eh,027h,027h,05bh,047h,07fh,07eh,03ch
	defb 03ch,01ch,00fh,008h,000h,080h,0c0h,0c0h
	defb 070h,0c8h,0c4h,0a2h,092h,01eh,01eh,03ch
	defb 078h,070h,0e0h,020h,000h,003h,004h,006h
	defb 01dh,03ch,03eh,067h,07dh,079h,063h,027h
	defb 03fh,01bh,00fh,00fh,000h,080h,040h,040h
	defb 0f0h,0f8h,0fch,0deh,0feh,0feh,0f2h,0e4h
	defb 0e8h,0b0h,0e0h,0e0h,000h,000h,007h,00bh
	defb 00ch,00eh,00dh,016h,03dh,03ah,01ah,01fh
	defb 00fh,007h,009h,007h
	defb 003h,000h			; 3 x 00h
	defb 004h,080h			; 4 x 80h
	defb 002h,040h			; 2 x 40h
	defb 002h,020h			; 2 x 20h
	defb 095h			; copy 21
	defb 040h,0a0h,0a0h,0c0h,040h,000h,000h,007h
	defb 00ch,00bh,009h,00bh,017h,02fh,02fh,017h
	defb 011h,009h,007h,00eh,00eh
	defb 003h,000h			; 3 x 00h
	defb 004h,080h			; 4 x 80h
	defb 081h			; copy 1
	defb 0c0h
	defb 005h,0e0h			; 5 x E0h
	defb 083h			; copy 3
	defb 060h,040h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 004h,001h			; 4 x 01h
	defb 002h,002h			; 2 x 02h
	defb 002h,004h			; 2 x 04h
	defb 095h			; copy 21
	defb 002h,005h,005h,003h,002h,000h,000h,0e0h
	defb 070h,090h,070h,0b0h,068h,0bch,05ch,058h
	defb 0f8h,0f0h,0e0h,090h,0e0h
	defb 003h,000h			; 3 x 00h
	defb 004h,001h			; 4 x 01h
	defb 081h			; copy 1
	defb 003h
	defb 005h,007h			; 5 x 07h
	defb 093h			; copy 19
	defb 006h,002h,003h,000h,000h,0e0h,090h,070h
	defb 090h,0d0h,0e8h,0f4h,0f4h,0e8h,088h,090h
	defb 0e0h,070h,070h
	defb 000h
; AF4Ch. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_explosion:
	defb 000h,040h,0f9h			; page 00h, VRAM F940h
	defb 005h,000h			; 5 x 00h
	defb 08ah			; copy 10
	defb 003h,004h,013h,00dh,01eh,00eh,02dh,015h
	defb 00eh,003h
	defb 006h,000h			; 6 x 00h
	defb 08ah			; copy 10
	defb 080h,0e0h,0f0h,048h,030h,0d8h,0fch,0f4h
	defb 0a8h,0c0h
	defb 005h,000h			; 5 x 00h
	defb 08ch			; copy 12
	defb 003h,00ch,01bh,02ch,032h,061h,071h,052h
	defb 02ah,031h,01ch,007h
	defb 004h,000h			; 4 x 00h
	defb 0bah			; copy 58
	defb 0c0h,070h,018h,00ch,0b4h,0cch,026h,002h
	defb 00ah,054h,038h,0e0h,000h,048h,03eh,063h
	defb 009h,017h,059h,077h,0eah,0c1h,051h,0d3h
	defb 04dh,073h,03fh,046h,082h,0cch,0f4h,086h
	defb 062h,0c5h,081h,092h,0e2h,075h,087h,013h
	defb 00ah,086h,0edh,0b0h,000h,016h,001h,01ch
	defb 076h,068h,0a6h,088h,015h,03eh,0aeh,02ch
	defb 032h,00ch
	defb 004h,000h			; 4 x 00h
	defb 0ceh			; copy 78
	defb 008h,078h,09ch,03ah,07eh,06ch,01ch,08ah
	defb 078h,0ech,0f4h,078h,010h,040h,030h,049h
	defb 0b2h,081h,006h,000h,04ch,010h,080h,041h
	defb 010h,090h,0a8h,0a0h,050h,034h,001h,04ah
	defb 0e0h,086h,006h,021h,001h,032h,01ah,00dh
	defb 046h,005h,000h,082h,0cah,095h,000h,030h
	defb 071h,000h,042h,040h,094h,080h,000h,001h
	defb 000h,000h,060h,060h,030h,002h,000h,020h
	defb 060h,000h,084h,022h,002h,00ch,014h,002h
	defb 004h,000h,004h,000h,090h,040h
	defb 000h
; B007h. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_shot_sight:
	defb 000h,0c0h,0f8h			; page 00h, VRAM F8C0h
	defb 002h,0c0h			; 2 x C0h
	defb 01eh,000h			; 30 x 00h
	defb 0a0h			; copy 32
	defb 0e0h,080h,0a7h,010h,008h,024h,021h,022h
	defb 022h,021h,024h,008h,010h,0a7h,080h,0e0h
	defb 007h,001h,0e5h,008h,010h,024h,084h,044h
	defb 044h,084h,024h,010h,008h,0e5h,001h,007h
	defb 000h
; B030h. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_grenade:
	defb 000h,000h,0f9h			; page 00h, VRAM F900h
	defb 088h			; copy 8
	defb 038h,028h,07ch,0c6h,09ah,086h,04ch,038h
	defb 018h,000h			; 24 x 00h
	defb 088h			; copy 8
	defb 028h,038h,07ch,0beh,0feh,0feh,07ch,038h
	defb 018h,000h			; 24 x 00h
	defb 000h
; B04Ah. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_plastic:
	defb 000h,000h,0f9h			; page 00h, VRAM F900h
	defb 086h			; copy 6
	defb 0ffh,0fdh,0fdh,0c3h,0bfh,0ffh
	defb 01ah,000h			; 26 x 00h
	defb 086h			; copy 6
	defb 0ffh,083h,0afh,0bfh,0c1h,0ffh
	defb 01ah,000h			; 26 x 00h
	defb 000h
; B060h. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_mine:
	defb 000h,000h,0f9h			; page 00h, VRAM F900h
	defb 087h			; copy 7
	defb 07eh,0e3h,0d9h,0e3h,0bfh,0e7h,07eh
	defb 019h,000h			; 25 x 00h
	defb 087h			; copy 7
	defb 07eh,0dfh,0bfh,0dfh,0ffh,0dfh,07eh
	defb 019h,000h			; 25 x 00h
	defb 000h
; B078h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_stinger:
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 001h,003h,003h,007h,00fh,003h,002h,007h
	defb 001h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 080h,0c0h,040h,0e0h,070h,0c0h,040h,0e0h
	defb 080h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 001h,002h,002h,007h,00eh,003h,003h,007h
	defb 001h
	defb 007h,000h			; 7 x 00h
	defb 092h			; copy 18
	defb 080h,040h,0c0h,0e0h,0f0h,0c0h,0c0h,0e0h
	defb 080h,001h,003h,005h,005h,007h,00fh,017h
	defb 027h,03dh
	defb 003h,003h			; 3 x 03h
	defb 0adh			; copy 45
	defb 005h,00eh,001h,001h,0c0h,0e0h,0b0h,030h
	defb 0f0h,038h,034h,0b2h,0beh,0a0h,0e0h,060h
	defb 050h,078h,0c0h,0c0h,001h,002h,006h,006h
	defb 005h,00ch,01ch,03ch,03eh,002h,003h,002h
	defb 006h,00fh,001h,001h,0c0h,020h,070h,0f0h
	defb 0f0h,0f8h,0fch,0feh,0feh
	defb 003h,0e0h			; 3 x E0h
	defb 0c4h			; copy 68
	defb 0f0h,0f8h,0c0h,0c0h,001h,003h,007h,03ch
	defb 03fh,017h,00fh,007h,005h,003h,002h,00eh
	defb 005h,003h,001h,000h,0c0h,0e0h,0f0h,07eh
	defb 0f2h,0b4h,0b8h,0b0h,030h,060h,060h,078h
	defb 050h,0e0h,040h,040h,001h,003h,005h,03fh
	defb 025h,01ch,00ch,004h,006h,003h,003h,00fh
	defb 006h,003h,001h,000h,0c0h,0e0h,0f0h,0feh
	defb 0feh,0fch,0f8h,0f0h,0f0h,0e0h,0e0h,0f8h
	defb 0f0h,0e0h,0c0h,0c0h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 001h,003h,00fh,007h,003h,003h,007h,002h
	defb 001h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 080h,0c0h,070h,0e0h,040h,040h,0e0h,0c0h
	defb 080h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 001h,003h,00eh,007h,002h,002h,007h,003h
	defb 001h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 080h,0c0h,0f0h,0e0h,0c0h,0c0h,0e0h,0c0h
	defb 080h
	defb 000h
; B159h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_remote:
	defb 002h,030h			; 2 x 30h
	defb 082h			; copy 2
	defb 010h,058h
	defb 003h,068h			; 3 x 68h
	defb 081h			; copy 1
	defb 018h
	defb 003h,068h			; 3 x 68h
	defb 002h,0d8h			; 2 x D8h
	defb 083h			; copy 3
	defb 0fch,048h,030h
	defb 010h,000h			; 16 x 00h
	defb 084h			; copy 4
	defb 030h,010h,030h,078h
	defb 003h,058h			; 3 x 58h
	defb 081h			; copy 1
	defb 078h
	defb 003h,058h			; 3 x 58h
	defb 002h,07ch			; 2 x 7Ch
	defb 083h			; copy 3
	defb 0fch,078h,030h
	defb 010h,000h			; 16 x 00h
	defb 085h			; copy 5
	defb 030h,048h,0fch,0d8h,0d8h
	defb 003h,068h			; 3 x 68h
	defb 081h			; copy 1
	defb 018h
	defb 003h,068h			; 3 x 68h
	defb 084h			; copy 4
	defb 058h,010h,030h,030h
	defb 010h,000h			; 16 x 00h
	defb 085h			; copy 5
	defb 030h,078h,0fch,07ch,07ch
	defb 003h,058h			; 3 x 58h
	defb 081h			; copy 1
	defb 078h
	defb 003h,058h			; 3 x 58h
	defb 084h			; copy 4
	defb 078h,030h,010h,030h
	defb 011h,000h			; 17 x 00h
	defb 084h			; copy 4
	defb 01eh,0ceh,0f1h,01fh
	defb 00bh,000h			; 11 x 00h
	defb 086h			; copy 6
	defb 01ch,0feh,0e5h,01dh,0feh,004h
	defb 00bh,000h			; 11 x 00h
	defb 084h			; copy 4
	defb 01fh,0b1h,0ffh,01fh
	defb 00bh,000h			; 11 x 00h
	defb 086h			; copy 6
	defb 004h,0feh,01fh,0ffh,0feh,01ch
	defb 00ah,000h			; 10 x 00h
	defb 086h			; copy 6
	defb 038h,07fh,0a7h,0b8h,07fh,020h
	defb 00bh,000h			; 11 x 00h
	defb 084h			; copy 4
	defb 078h,073h,08fh,0f8h
	defb 00bh,000h			; 11 x 00h
	defb 086h			; copy 6
	defb 020h,07fh,0f8h,0ffh,07fh,038h
	defb 00bh,000h			; 11 x 00h
	defb 084h			; copy 4
	defb 0f8h,08dh,0ffh,0f8h
	defb 00bh,000h			; 11 x 00h
	defb 000h
; B1E6h. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_mouse:
	defb 08dh			; copy 13
	defb 030h,068h,0cch,0f4h,0cch,0cch,0fch,058h
	defb 030h,018h,018h,030h,060h
	defb 013h,000h			; 19 x 00h
	defb 08dh			; copy 13
	defb 030h,058h,0bch,08ch,0bch,0bch,0fch,078h
	defb 010h,008h,008h,010h,020h
	defb 013h,000h			; 19 x 00h
	defb 08dh			; copy 13
	defb 030h,068h,0cch,0f4h,0cch,0cch,0fch,058h
	defb 070h,060h,060h,030h,030h
	defb 013h,000h			; 19 x 00h
	defb 08dh			; copy 13
	defb 030h,058h,0bch,08ch,0bch,0bch,0fch,078h
	defb 030h,020h,020h,010h,010h
	defb 013h,000h			; 19 x 00h
	defb 08dh			; copy 13
	defb 060h,030h,018h,018h,030h,058h,0f4h,0cch
	defb 0cch,0f4h,0cch,078h,030h
	defb 013h,000h			; 19 x 00h
	defb 08dh			; copy 13
	defb 020h,010h,008h,008h,010h,078h,08ch,0bch
	defb 0bch,08ch,0bch,048h,030h
	defb 013h,000h			; 19 x 00h
	defb 002h,030h			; 2 x 30h
	defb 003h,060h			; 3 x 60h
	defb 088h			; copy 8
	defb 058h,0f4h,0cch,0cch,0f4h,0cch,078h,030h
	defb 013h,000h			; 19 x 00h
	defb 002h,010h			; 2 x 10h
	defb 003h,020h			; 3 x 20h
	defb 088h			; copy 8
	defb 078h,08ch,0bch,0bch,08ch,0bch,048h,030h
	defb 013h,000h			; 19 x 00h
	defb 085h			; copy 5
	defb 03eh,07dh,0c1h,09fh,07eh
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 098h,0f8h,060h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 03eh,043h,0bfh,0ffh,07eh
	defb 00eh,000h			; 14 x 00h
	defb 082h			; copy 2
	defb 098h,060h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 03eh,07dh,0c1h,09fh,07eh
	defb 00ch,000h			; 12 x 00h
	defb 084h			; copy 4
	defb 060h,0f0h,098h,008h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 03eh,043h,0bfh,0ffh,07eh
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 060h,090h,008h
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 019h,01fh,006h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 07ch,0beh,083h,0f9h,07eh
	defb 00eh,000h			; 14 x 00h
	defb 082h			; copy 2
	defb 019h,006h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 07ch,0c2h,0fdh,0ffh,07eh
	defb 00ch,000h			; 12 x 00h
	defb 084h			; copy 4
	defb 006h,00fh,019h,010h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 07ch,0beh,083h,0f9h,07eh
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 006h,009h,010h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 07ch,0c2h,0fdh,0ffh,07eh
	defb 00bh,000h			; 11 x 00h
	defb 000h
; B2D5h. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
stream_b2d5:
	defb 000h,000h,0f8h			; page 00h, VRAM F800h
	defb 008h,000h			; 8 x 00h
	defb 098h			; copy 24
	defb 060h,091h,04bh,0aeh,02ch,021h,01eh,000h
	defb 03ch,07eh,0c7h,0f1h,0deh,0d0h,0e8h,064h
	defb 032h,0dah,0edh,03dh,0b9h,0d3h,04eh,038h
	defb 008h,000h			; 8 x 00h
	defb 098h			; copy 24
	defb 060h,0f1h,0fah,0bdh,033h,03fh,01eh,000h
	defb 03ch,042h,0bdh,0bfh,0beh,0b0h,0d8h,05ch
	defb 02eh,0d6h,02bh,0dbh,0d7h,0efh,07eh,038h
	defb 005h,000h			; 5 x 00h
	defb 09ah			; copy 26
	defb 010h,028h,02bh,057h,05ch,05dh,05eh,02eh
	defb 026h,011h,00eh,000h,000h,03ch,07eh,0c7h
	defb 0f1h,0deh,0e8h,0e4h,074h,07ah,0bah,092h
	defb 0c4h,038h
	defb 006h,000h			; 6 x 00h
	defb 09bh			; copy 27
	defb 010h,038h,03bh,074h,07bh,06bh,06dh,035h
	defb 039h,01fh,00eh,000h,000h,03ch,042h,0bdh
	defb 0bfh,0beh,0d8h,05ch,0ach,0b6h,0d6h,0eeh
	defb 0fch,038h,000h
	defb 000h
; B34Ah. VRAM stream for unpack_vram: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_smoke:
	defb 08ah			; copy 10
	defb 020h,008h,050h,080h,060h,008h,008h,010h
	defb 020h,010h
	defb 017h,000h			; 23 x 00h
	defb 088h			; copy 8
	defb 010h,000h,000h,0a8h,008h,020h,040h,020h
	defb 017h,000h			; 23 x 00h
	defb 08ah			; copy 10
	defb 010h,020h,010h,008h,008h,060h,080h,050h
	defb 008h,020h
	defb 016h,000h			; 22 x 00h
	defb 088h			; copy 8
	defb 020h,040h,020h,008h,028h,080h,000h,010h
	defb 018h,000h			; 24 x 00h
	defb 084h			; copy 4
	defb 004h,092h,000h,005h
	defb 010h,000h			; 16 x 00h
	defb 081h			; copy 1
	defb 040h
	defb 00ch,000h			; 12 x 00h
	defb 087h			; copy 7
	defb 040h,000h,028h,080h,008h,011h,00ch
	defb 018h,000h			; 24 x 00h
	defb 085h			; copy 5
	defb 008h,012h,000h,028h,080h
	defb 00ch,000h			; 12 x 00h
	defb 081h			; copy 1
	defb 040h
	defb 00fh,000h			; 15 x 00h
	defb 087h			; copy 7
	defb 001h,000h,014h,001h,010h,088h,030h
	defb 018h,000h			; 24 x 00h
	defb 000h
; B3A6h. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_holly:
	defb 003h,000h,0f4h			; page 03h, VRAM F400h
	defb 0b3h			; copy 51
	defb 003h,007h,00dh,009h,013h,00eh,007h,00ch
	defb 01fh,013h,013h,001h,01ch,01dh,00ch,007h
	defb 000h,080h,040h,020h,020h,060h,0f0h,088h
	defb 0f8h,0e8h,048h,0b8h,078h,03ch,03ch,0f8h
	defb 003h,005h,00bh,00fh,01fh,00fh,006h,00fh
	defb 016h,01eh,01fh,01fh,017h,016h,00fh,004h
	defb 000h,080h,0c0h
	defb 003h,0e0h			; 3 x E0h
	defb 08ah			; copy 10
	defb 030h,0f8h,008h,058h,0f8h,0e8h,0e8h,0f4h
	defb 0f4h,018h
	defb 003h,007h			; 3 x 07h
	defb 081h			; copy 1
	defb 005h
	defb 003h,004h			; 3 x 04h
	defb 081h			; copy 1
	defb 005h
	defb 003h,007h			; 3 x 07h
	defb 003h,003h			; 3 x 03h
	defb 002h,000h			; 2 x 00h
	defb 090h			; copy 16
	defb 0fch,0f4h,0f4h,0fch,0a8h,0e8h,0f0h,0f0h
	defb 090h,0f0h,0b0h,0b8h,0fch,0fch,0f8h,000h
	defb 003h,004h			; 3 x 04h
	defb 081h			; copy 1
	defb 006h
	defb 004h,007h			; 4 x 07h
	defb 083h			; copy 3
	defb 004h,005h,007h
	defb 003h,003h			; 3 x 03h
	defb 002h,000h			; 2 x 00h
	defb 081h			; copy 1
	defb 01ch
	defb 003h,09ch			; 3 x 9Ch
	defb 0bfh			; copy 63
	defb 0d8h,098h,090h,090h,0f0h,030h,070h,078h
	defb 03ch,0fch,0f8h,000h,002h,007h,00dh,009h
	defb 008h,005h,007h,00ch,01fh,01dh,01dh,01ch
	defb 01eh,03fh,07ch,05fh,000h,080h,0c0h,0a0h
	defb 0a0h,060h,0f0h,088h,0fch,0fch,054h,09ch
	defb 05ch,03eh,03eh,0feh,002h,005h,00bh,00fh
	defb 00fh,007h,006h,00fh,012h,013h,01bh,017h
	defb 017h,026h,04fh,07ch,000h,080h,040h
	defb 003h,0e0h			; 3 x E0h
	defb 09dh			; copy 29
	defb 030h,0f8h,004h,014h,0bch,0f4h,0f4h,0fah
	defb 0fah,01eh,02fh,00fh,007h,006h,006h,007h
	defb 007h,005h,004h,007h,006h,006h,007h,003h
	defb 001h,000h,0fah,0fah,0feh
	defb 003h,090h			; 3 x 90h
	defb 09dh			; copy 29
	defb 050h,090h,0f0h,0f0h,0f8h,0fch,0fch,0f8h
	defb 0c0h,000h,028h,008h,004h,005h,005h,004h
	defb 004h,006h,007h,006h,007h,007h,006h,003h
	defb 001h,000h,09eh,09eh,0beh
	defb 005h,0f0h			; 5 x F0h
	defb 0eeh			; copy 110
	defb 090h,0d0h,078h,07ch,07ch,0f8h,0c0h,000h
	defb 000h,001h,003h,004h,007h,007h,00eh,013h
	defb 03ch,03ch,02fh,03dh,03fh,07dh,07ch,07fh
	defb 060h,0e0h,0a0h,060h,0c0h,040h,0e0h,0b0h
	defb 0f8h,068h,0f8h,0b8h,018h,03ch,03eh,0fah
	defb 000h,001h,002h,007h,004h,004h,00dh,01fh
	defb 023h,02bh,038h,02fh,02fh,05eh,05fh,07ch
	defb 060h,0a0h,0e0h,0e0h,040h,0c0h,060h,0f0h
	defb 068h,0f8h,0d8h,0e8h,0e8h,0e4h,0f2h,03eh
	defb 07fh,04fh,04fh,03bh,00fh,001h,005h,005h
	defb 007h,00fh,00bh,00fh,007h,003h,000h,000h
	defb 0f4h,0f0h,0f0h,050h,050h,0e0h,0e0h,0a0h
	defb 020h,0e0h,038h,0bch,03ch,0f8h,0e0h,000h
	defb 078h,079h,079h,03dh,00bh,00fh
	defb 003h,007h			; 3 x 07h
	defb 0b3h			; copy 51
	defb 009h,00dh,00fh,007h,003h,000h,000h,014h
	defb 010h,010h,0b0h,0b0h,020h,020h,060h,0e0h
	defb 020h,0f8h,07ch,0fch,0f8h,0e0h,000h,000h
	defb 001h,003h,004h,007h,007h,00eh,013h,01ch
	defb 014h,01fh,01dh,01fh,03dh,03ch,03fh,060h
	defb 0f0h,0c8h,048h,0e8h,050h,0e0h,0b0h,0f0h
	defb 048h,0e8h,0d8h
	defb 003h,038h			; 3 x 38h
	defb 0b1h			; copy 49
	defb 0d0h,000h,001h,002h,007h,004h,004h,00dh
	defb 01fh,013h,01bh,018h,017h,017h,02eh,02fh
	defb 038h,060h,090h,0f8h,0f8h,078h,0d0h,060h
	defb 0f0h,060h,0f8h,0d8h,0f8h,0e8h,0e8h,0c8h
	defb 030h,03fh,02fh,02fh,01bh,00bh,00fh,00fh
	defb 00bh,009h,007h,009h,00bh,009h,00fh,007h
	defb 000h
	defb 003h,0e0h			; 3 x E0h
	defb 0a2h			; copy 34
	defb 0a0h,060h,020h,020h,060h,0e0h,0e0h,0b0h
	defb 0f8h,0f8h,0f0h,080h,000h,038h,038h,039h
	defb 01dh,00dh,009h,009h,00dh,00fh,001h,00fh
	defb 00dh,00fh,00fh,007h,000h,060h,020h,020h
	defb 060h,0a0h
	defb 004h,0e0h			; 4 x E0h
	defb 09fh			; copy 31
	defb 020h,070h,0f8h,0f8h,0f0h,080h,000h,000h
	defb 003h,007h,007h,004h,004h,003h,007h,00fh
	defb 00ch,009h,005h,00ch,014h,01eh,01fh,060h
	defb 0d0h,058h,0e8h,068h,0d0h,080h,040h
	defb 003h,0e0h			; 3 x E0h
	defb 081h			; copy 1
	defb 020h
	defb 003h,0e0h			; 3 x E0h
	defb 099h			; copy 25
	defb 040h,000h,003h,004h,004h,007h,007h,000h
	defb 005h,009h,00bh,00fh,007h,00fh,01fh,01fh
	defb 01eh,060h,0b0h,0e8h,078h,0f8h,0d0h,000h
	defb 0c0h
	defb 003h,020h			; 3 x 20h
	defb 081h			; copy 1
	defb 0e0h
	defb 003h,0a0h			; 3 x A0h
	defb 091h			; copy 17
	defb 0c0h,01fh,01fh,007h,007h,006h,004h,007h
	defb 005h,002h,003h,003h,005h,00bh,00fh,000h
	defb 000h
	defb 003h,0c0h			; 3 x C0h
	defb 002h,040h			; 2 x 40h
	defb 003h,0a0h			; 3 x A0h
	defb 09dh			; copy 29
	defb 060h,0f0h,0f8h,0f8h,0f0h,0c0h,000h,000h
	defb 01ch,01ch,004h,004h,005h,007h,004h,006h
	defb 003h,003h,002h,006h,00dh,00fh,000h,000h
	defb 0c0h,040h,040h,0c0h,0c0h
	defb 004h,0e0h			; 4 x E0h
	defb 085h			; copy 5
	defb 0d0h,098h,0f8h,0f0h,0c0h
	defb 003h,000h			; 3 x 00h
	defb 0abh			; copy 43
	defb 003h,007h,007h,004h,004h,003h,007h,00fh
	defb 00dh,009h,004h,007h,005h,007h,005h,060h
	defb 0d0h,050h,0e0h,040h,080h,080h,040h,0e0h
	defb 0a0h,0a0h,060h,0c0h,080h,080h,0e0h,000h
	defb 003h,004h,004h,007h,007h,000h,005h,008h
	defb 00ah,00eh,007h
	defb 003h,006h			; 3 x 06h
	defb 089h			; copy 9
	defb 007h,060h,0b0h,0f0h,060h,0c0h,080h,000h
	defb 0c0h
	defb 003h,060h			; 3 x 60h
	defb 081h			; copy 1
	defb 0e0h
	defb 003h,0c0h			; 3 x C0h
	defb 081h			; copy 1
	defb 0a0h
	defb 003h,00fh			; 3 x 0Fh
	defb 08ah			; copy 10
	defb 00eh,01bh,019h,01bh,013h,016h,00eh,017h
	defb 02fh,03fh
	defb 003h,000h			; 3 x 00h
	defb 003h,0e0h			; 3 x E0h
	defb 002h,020h			; 2 x 20h
	defb 098h			; copy 24
	defb 0a0h,090h,0d0h,090h,070h,0f8h,0dch,0fch
	defb 0f0h,000h,000h,00fh,00eh,00ah,00bh,016h
	defb 017h,017h,01fh,01eh,00eh,01bh,037h,03fh
	defb 003h,000h			; 3 x 00h
	defb 002h,020h			; 2 x 20h
	defb 0d3h			; copy 83
	defb 060h,0e0h,0e0h,060h,070h,0b0h,0f0h,070h
	defb 0c8h,0ech,09ch,0f0h,000h,000h,006h,00dh
	defb 01bh,017h,016h,009h,001h,002h,007h,00bh
	defb 00ah,008h,007h,00fh,00fh,00bh,000h,0c0h
	defb 0a0h,0e0h,020h,020h,0c0h,0e0h,0f0h,030h
	defb 090h,0b0h,038h,03ch,0e8h,0a0h,006h,00bh
	defb 016h,01eh,01fh,009h,000h,003h,005h,00ch
	defb 00dh,00fh,005h,00dh,00ah,00fh,000h,0c0h
	defb 060h,020h,0e0h,0e0h,000h,0a0h,010h,0d0h
	defb 0f0h,0f0h,0e8h,0f4h,0e8h,0e0h,008h,00fh
	defb 007h,002h,002h
	defb 003h,005h			; 3 x 05h
	defb 089h			; copy 9
	defb 006h,00fh,00fh,01fh,00fh,003h,000h,000h
	defb 020h
	defb 003h,0e0h			; 3 x E0h
	defb 003h,060h			; 3 x 60h
	defb 08eh			; copy 14
	defb 0a0h,040h,0c0h,0c0h,0a0h,0d0h,0f0h,0e0h
	defb 000h,00fh,00fh,006h,003h,003h
	defb 004h,007h			; 4 x 07h
	defb 08bh			; copy 11
	defb 00bh,009h,01fh,00fh,003h,000h,000h,0e0h
	defb 0e0h,020h,020h
	defb 003h,0a0h			; 3 x A0h
	defb 081h			; copy 1
	defb 060h
	defb 003h,0c0h			; 3 x C0h
	defb 0d6h			; copy 86
	defb 060h,030h,0f0h,0e0h,000h,006h,00fh,00bh
	defb 007h,002h,001h,001h,002h,007h,005h,005h
	defb 002h,003h,007h,007h,005h,000h,0c0h,0a0h
	defb 0e0h,020h,020h,0c0h,0e0h,0f0h,030h,090h
	defb 0a0h,0a0h,090h,0f0h,0d0h,006h,009h,00eh
	defb 006h,003h,001h,000h,003h,005h,006h,006h
	defb 003h,002h,006h,005h,007h,000h,0c0h,060h
	defb 020h,0e0h,0e0h,000h,0a0h,010h,0d0h,0f0h
	defb 0e0h,0e0h,0f0h,050h,0f0h,004h,007h,007h
	defb 005h,004h,005h,009h,00bh,009h,00eh,01eh
	defb 01bh,01fh,00fh,003h,000h,010h
	defb 003h,0f0h			; 3 x F0h
	defb 0ach			; copy 44
	defb 0d8h,098h,0d8h,0c8h,068h,070h,068h,0f4h
	defb 0fch,0f8h,000h,000h,007h,007h,004h,006h
	defb 007h,006h,00eh,00dh,00fh,00eh,012h,017h
	defb 019h,00fh,003h,000h,0f0h,0f0h,050h,050h
	defb 068h,0e8h,0e8h,0f8h,078h,070h,058h,0ech
	defb 0fch,0f8h,000h,000h
	defb 000h
; B7A1h. VRAM stream for unpack_vram_hdr: 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header (page byte, VRAM word).
sprites_bar_names:
	defb 000h,0c0h,0f8h			; page 00h, VRAM F8C0h
	defb 005h,000h			; 5 x 00h
	defb 089h			; copy 9
	defb 01dh,015h,01dh,011h,011h,000h,07fh,070h
	defb 07fh
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 01dh,015h,01dh,014h,0d4h,000h,0ffh,000h
	defb 0ffh
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 05dh,051h,0d9h,091h,09dh,000h,0e0h,070h
	defb 0ffh
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0c0h,040h,080h,040h,043h,006h,00ch,018h
	defb 0f0h
	defb 007h,000h			; 7 x 00h
	defb 08bh			; copy 11
	defb 003h,002h,003h,002h,003h,000h,00fh,018h
	defb 030h,060h,0c0h
	defb 005h,000h			; 5 x 00h
	defb 089h			; copy 9
	defb 0a5h,035h,02dh,025h,0a5h,000h,0ffh,00eh
	defb 007h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0d1h,01bh,095h,011h,0d1h,000h,0ffh,000h
	defb 0ffh
	defb 007h,000h			; 7 x 00h
	defb 002h,050h			; 2 x 50h
	defb 089h			; copy 9
	defb 070h,020h,020h,000h,0feh,00eh,0feh,000h
	defb 000h
	defb 000h
; B809h. Color-set table, 14 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_elevator:
	defw colors_b825,colors_b826,colors_b82a,colors_b82c
	defw colors_b82d,colors_b82f,colors_b833,colors_b835
	defw colors_b837,colors_b839,colors_b83b,colors_b83d
	defw colors_b83f,colors_b843
; B825h. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b825:
	defb 0f2h
; B826h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b826:
	defb 015h,04fh,02ch,007h
; B82Ah. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b82a:
	defb 08fh,017h
; B82Ch. 1 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b82c:
	defb 010h
; B82Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b82d:
	defb 045h,067h
; B82Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b82f:
	defb 014h,056h,078h,03fh
; B833h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b833:
	defb 045h,06fh
; B835h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b835:
	defb 015h,070h
; B837h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b837:
	defb 014h,00fh
; B839h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b839:
	defb 016h,0afh
; B83Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b83b:
	defb 016h,0adh
; B83Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b83d:
	defb 045h,07fh
; B83Fh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b83f:
	defb 034h,05ah,026h,01fh
; B843h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_b843:
	defb 035h,06ah
; B845h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_elevator:
	defb 011h,000h,040h			; 17 tiles, 1 bitplane, cell 2/0
	defw tiles_1bpp_b8b4
	defb 04ah,001h,032h			; 10 tiles, 2 bitplanes, cell 1/18
	defw tiles_2bpp_b93c
	defb 084h,001h,03ch			; 4 tiles, 3 bitplanes, cell 1/28
	defw tiles_3bpp_b9dc
	defb 003h,001h,040h			; 3 tiles, 1 bitplane, cell 2/0
	defw tiles_1bpp_ba3c
	defb 001h,002h,043h			; 1 tiles, 1 bitplane, cell 2/3
	defw tiles_1bpp_ba54
	defb 001h,003h,044h			; 1 tiles, 1 bitplane, cell 2/4
	defw tiles_1bpp_ba5c
	defb 049h,004h,045h			; 9 tiles, 2 bitplanes, cell 2/5
	defw tiles_2bpp_ba64
	defb 045h,005h,04eh			; 5 tiles, 2 bitplanes, cell 2/14
	defw tiles_2bpp_baf4
	defb 043h,002h,053h			; 3 tiles, 2 bitplanes, cell 2/19
	defw tiles_2bpp_bb44
	defb 042h,006h,056h			; 2 tiles, 2 bitplanes, cell 2/22
	defw tiles_2bpp_bb74
	defb 042h,007h,058h			; 2 tiles, 2 bitplanes, cell 2/24
	defw tiles_2bpp_bb94
	defb 041h,008h,05ah			; 1 tiles, 2 bitplanes, cell 2/26
	defw tiles_2bpp_bbb4
	defb 081h,001h,05bh			; 1 tiles, 3 bitplanes, cell 2/27
	defw tiles_3bpp_bbc4
	defb 042h,009h,05ch			; 2 tiles, 2 bitplanes, cell 2/28
	defw tiles_2bpp_bbdc
	defb 042h,00ah,05eh			; 2 tiles, 2 bitplanes, cell 2/30
	defw tiles_2bpp_bbfc
	defb 041h,00bh,060h			; 1 tiles, 2 bitplanes, cell 3/0
	defw tiles_2bpp_bc1c
	defb 041h,00ch,061h			; 1 tiles, 2 bitplanes, cell 3/1
	defw tiles_2bpp_bc2c
	defb 041h,00dh,062h			; 1 tiles, 2 bitplanes, cell 3/2
	defw tiles_2bpp_bc3c
	defb 08dh,005h,063h			; 13 tiles, 3 bitplanes, cell 3/3
	defw tiles_3bpp_bc4c
	defb 084h,00ch,071h			; 4 tiles, 3 bitplanes, cell 3/17
	defw tiles_3bpp_bd9c
	defb 00fh,000h,080h			; 15 tiles, 1 bitplane, cell 4/0
	defw tiles_1bpp_bdfc
	defb 081h,005h,020h			; 1 tiles, 3 bitplanes, cell 1/0
	defw tiles_3bpp_bd84
	defb 0ffh
; B8B4h. 17 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_b8b4:
	defb 0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h			; tile 00h
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h			; tile 01h
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,030h,000h,000h			; tile 02h
	defb 000h,000h,000h,008h,00ch,00fh,00fh,00fh			; tile 03h
	defb 000h,000h,000h,000h,000h,080h,0e0h,0f0h			; tile 04h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 05h
	defb 00fh,00fh,00fh,00fh,00fh,00fh,003h,000h			; tile 06h
	defb 0f0h,030h,000h,000h,000h,000h,000h,000h			; tile 07h
	defb 000h,00ch,00eh,00fh,00fh,00fh,00fh,00fh			; tile 08h
	defb 00fh,00fh,003h,000h,000h,000h,000h,000h			; tile 09h
	defb 000h,000h,080h,0c0h,0f0h,0f0h,0f0h,0f0h			; tile 0Ah
	defb 000h,000h,000h,000h,000h,000h,008h,00eh			; tile 0Bh
	defb 000h,000h,000h,000h,00ch,00fh,00fh,00fh			; tile 0Ch
	defb 070h,070h,030h,030h,010h,010h,000h,000h			; tile 0Dh
	defb 000h,000h,008h,008h,00ch,00ch,00eh,00eh			; tile 0Eh
	defb 000h,000h,080h,080h,0c0h,0c0h,0e0h,0e0h			; tile 0Fh
	defb 007h,007h,003h,003h,001h,001h,000h,000h			; tile 10h
; B93Ch. 10 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_b93c:
	defb 000h,0ffh,044h,0bbh,022h,099h,000h,0ddh			; tile 00h
	defb 000h,0ffh,044h,0bbh,022h,099h,000h,0ddh
	defb 000h,0feh,044h,0bah,020h,09ah,000h,0deh			; tile 01h
	defb 000h,0feh,044h,0bah,020h,09ah,000h,0deh
	defb 000h,000h,000h,07fh,022h,059h,000h,05dh			; tile 02h
	defb 000h,07fh,004h,07bh,022h,059h,000h,05dh
	defb 000h,07fh,004h,07bh,022h,059h,000h,05dh			; tile 03h
	defb 000h,07fh,004h,07bh,022h,059h,000h,05dh
	defb 000h,000h,000h,0feh,020h,09ah,000h,0deh			; tile 04h
	defb 000h,0feh,044h,0bah,020h,09ah,000h,0deh
	defb 000h,0feh,044h,0bah,020h,09ah,000h,0deh			; tile 05h
	defb 000h,0feh,044h,0bah,020h,09ah,000h,0deh
	defb 0ffh,0ffh,001h,045h,045h,065h,021h,021h			; tile 06h
	defb 001h,001h,001h,045h,045h,065h,001h,0ddh
	defb 0ffh,0ffh,000h,044h,044h,066h,022h,022h			; tile 07h
	defb 000h,000h,000h,044h,044h,066h,000h,0ddh
	defb 0ffh,0ffh,080h,084h,084h,0a6h,0a2h,0a2h			; tile 08h
	defb 080h,080h,080h,084h,084h,0a6h,0a2h,0a3h
	defb 080h,081h,080h,085h,084h,0a7h,0a2h,0a3h			; tile 09h
	defb 080h,081h,080h,085h,084h,0a7h,0a2h,0a3h
; B9DCh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_b9dc:
	defb 03fh,0c0h,03fh,07bh,080h,03fh,019h,080h			; tile 00h
	defb 03bh,01dh,0c0h,01dh,03ch,0c3h,03ch,078h
	defb 083h,03ch,01ah,081h,038h,01ch,0c1h,01ch
	defb 0ffh,000h,0ffh,0bbh,000h,0ffh,099h,000h			; tile 01h
	defb 0bbh,0ddh,000h,0ddh,000h,0ffh,000h,044h
	defb 0bbh,000h,022h,099h,000h,000h,0ddh,000h
	defb 0fch,003h,0fch,0b8h,003h,0fch,09ah,001h			; tile 02h
	defb 0b8h,0dch,001h,0dch,03ch,0c3h,03ch,078h
	defb 083h,03ch,01ah,081h,038h,01ch,0c1h,01ch
	defb 03ch,0c3h,03ch,078h,083h,03ch,01ah,081h			; tile 03h
	defb 038h,01ch,0c1h,01ch,03ch,0c3h,03ch,078h
	defb 083h,03ch,01ah,081h,038h,01ch,0c1h,01ch
; BA3Ch. 3 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_ba3c:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 01h
	defb 0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,001h			; tile 02h
; BA54h. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_ba54:
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 00h
; BA5Ch. 1 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_ba5c:
	defb 000h,001h,003h,007h,00fh,01fh,03fh,07fh			; tile 00h
; BA64h. 9 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_ba64:
	defb 083h,0beh,083h,0beh,003h,0beh,003h,0beh			; tile 00h
	defb 003h,0beh,003h,0beh,003h,0beh,003h,0beh
	defb 063h,0aeh,063h,0aeh,043h,0aeh,043h,0aeh			; tile 01h
	defb 0c3h,05eh,0c3h,05eh,083h,05eh,083h,05eh
	defb 01bh,0aah,01bh,0aah,013h,0aah,013h,0aah			; tile 02h
	defb 033h,096h,033h,096h,023h,096h,023h,096h
	defb 007h,0bah,007h,0bah,007h,0bah,007h,0bah			; tile 03h
	defb 00fh,0b6h,00fh,0b6h,00bh,0b6h,00bh,0b6h
	defb 003h,0beh,003h,0beh,003h,0beh,003h,0beh			; tile 04h
	defb 003h,0beh,003h,0beh,003h,0beh,003h,0beh
	defb 0f3h,00ah,0f3h,00ah,0f3h,00ah,0f3h,00ah			; tile 05h
	defb 0f3h,00ah,0f3h,00ah,0f3h,00ah,0f3h,00ah
	defb 0e3h,016h,0e3h,016h,0e3h,016h,0e3h,016h			; tile 06h
	defb 0e3h,016h,0e3h,016h,0e3h,016h,0e3h,016h
	defb 083h,05eh,083h,05eh,083h,05eh,083h,05eh			; tile 07h
	defb 083h,05eh,083h,05eh,083h,05eh,083h,05eh
	defb 0c3h,02eh,0c3h,02eh,0c3h,02eh,0c3h,02eh			; tile 08h
	defb 0c3h,02eh,0c3h,02eh,0c3h,02eh,0c3h,02eh
; BAF4h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_baf4:
	defb 004h,0feh,004h,0feh,004h,0feh,004h,0feh			; tile 00h
	defb 004h,0feh,0fah,004h,000h,000h,0fah,004h
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 01h
	defb 007h,0ffh,005h,0feh,004h,0feh,004h,0feh
	defb 004h,0feh,004h,0feh,004h,0feh,004h,0feh			; tile 02h
	defb 004h,0feh,004h,0feh,004h,0feh,004h,0feh
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 03h
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h
	defb 06ch,0b7h,06ch,0b7h,06ch,0b7h,06ch,0b7h			; tile 04h
	defb 060h,0bfh,060h,0bfh,060h,0bfh,040h,080h
; BB44h. 3 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bb44:
	defb 0c0h,040h,0c0h,040h,0c0h,040h,0c0h,040h			; tile 00h
	defb 0c0h,040h,0c0h,040h,0c0h,040h,0c0h,040h
	defb 0c0h,040h,0c0h,040h,0c0h,040h,0c0h,040h			; tile 01h
	defb 0c0h,040h,080h,07fh,0ffh,000h,0ffh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 02h
	defb 000h,000h,000h,0ffh,0ffh,000h,0ffh,000h
; BB74h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bb74:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h			; tile 00h
	defb 01fh,0e0h,05fh,020h,0dfh,0a0h,0dfh,0a0h
	defb 0dfh,0a0h,0dfh,0a0h,0dfh,0a0h,0dfh,0a0h			; tile 01h
	defb 0dfh,0a0h,0dfh,0a0h,0dfh,0a0h,0dfh,0a0h
; BB94h. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bb94:
	defb 000h,0ffh,0ffh,000h,000h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 001h,0feh,0ffh,000h,000h,000h,007h,007h			; tile 01h
	defb 00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh
; BBB4h. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bbb4:
	defb 080h,000h,040h,080h,020h,0c0h,010h,0e0h			; tile 00h
	defb 008h,0f0h,004h,0f8h,002h,0fch,001h,0feh
; BBC4h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_bbc4:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h			; tile 00h
	defb 000h,010h,0eeh,0e0h,008h,0f4h,0f0h,004h
	defb 0fah,0f8h,000h,0ffh,0fch,000h,0ffh,0feh
; BBDCh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bbdc:
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,083h,0feh			; tile 00h
	defb 0c7h,0feh,0efh,0feh,0ffh,0feh,001h,000h
	defb 0ffh,0feh,0ffh,0feh,0efh,0feh,0c7h,0feh			; tile 01h
	defb 083h,0feh,0ffh,0feh,0ffh,0feh,001h,000h
; BBFCh. 2 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bbfc:
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,083h,0feh			; tile 00h
	defb 0c7h,0feh,0efh,0feh,0ffh,0feh,001h,000h
	defb 0ffh,0feh,0ffh,0feh,0efh,0feh,0c7h,0feh			; tile 01h
	defb 083h,0feh,0ffh,0feh,0ffh,0feh,001h,000h
; BC1Ch. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bc1c:
	defb 06fh,0a0h,06fh,0a0h,06fh,0a0h,06fh,0a0h			; tile 00h
	defb 06fh,0a0h,06fh,0a0h,06fh,0a0h,06fh,0a0h
; BC2Ch. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bc2c:
	defb 001h,0feh,005h,0feh,00dh,0feh,01dh,0feh			; tile 00h
	defb 03dh,0feh,03dh,0beh,01dh,0deh,00dh,0eeh
; BC3Ch. 1 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_bc3c:
	defb 07fh,080h,07fh,0a0h,07fh,0b0h,07fh,0b8h			; tile 00h
	defb 07fh,0bch,07dh,0bch,07bh,0b8h,077h,0b0h
; BC4Ch. 13 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_bc4c:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 00h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh
	defb 0ffh,000h,03fh,040h,080h,000h,040h,080h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 02h
	defb 0ffh,0ffh,0ffh,0ffh,000h,001h,0feh,0fch
	defb 0fdh,002h,0fch,001h,002h,000h,001h,002h
	defb 018h,057h,090h,018h,057h,090h,018h,057h			; tile 03h
	defb 090h,018h,057h,090h,018h,057h,090h,018h
	defb 057h,090h,018h,057h,090h,018h,057h,090h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h			; tile 04h
	defb 000h,000h,0ffh,000h,0ffh,0ffh,000h,0ffh
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h
	defb 006h,045h,084h,006h,045h,084h,006h,045h			; tile 05h
	defb 084h,006h,045h,084h,006h,045h,084h,006h
	defb 045h,084h,006h,045h,084h,006h,045h,084h
	defb 003h,042h,082h,003h,042h,082h,003h,042h			; tile 06h
	defb 082h,003h,042h,082h,003h,042h,082h,003h
	defb 042h,082h,003h,042h,082h,003h,042h,082h
	defb 0a0h,0ffh,080h,0a0h,0ffh,080h,0a0h,0ffh			; tile 07h
	defb 080h,0a0h,0ffh,080h,0a0h,0ffh,080h,0dfh
	defb 0a0h,080h,080h,080h,080h,0dfh,0a0h,080h
	defb 023h,062h,0a2h,023h,062h,0a2h,023h,062h			; tile 08h
	defb 0a2h,023h,062h,0a2h,013h,072h,092h,013h
	defb 072h,092h,033h,052h,092h,033h,052h,092h
	defb 02bh,07ah,0aah,02bh,07ah,0aah,03bh,06ah			; tile 09h
	defb 0aah,03bh,06ah,0aah,017h,05eh,096h,017h
	defb 05eh,096h,01fh,056h,096h,01fh,056h,096h
	defb 00bh,04eh,08ah,00bh,04eh,08ah,00fh,04ah			; tile 0Ah
	defb 08ah,00fh,04ah,08ah,005h,047h,085h,005h
	defb 047h,085h,007h,045h,085h,007h,045h,085h
	defb 002h,043h,082h,002h,043h,082h,003h,042h			; tile 0Bh
	defb 082h,003h,042h,082h,003h,042h,082h,003h
	defb 042h,082h,003h,042h,082h,003h,042h,082h
	defb 00ch,04bh,088h,00ch,04bh,088h,00ch,04bh			; tile 0Ch
	defb 088h,00ch,04bh,088h,00ch,04bh,088h,00ch
	defb 04bh,088h,00ch,04bh,088h,00ch,04bh,088h
; BD84h. 1 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_bd84:
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h			; tile 00h
	defb 000h,016h,000h,07eh,07eh,000h,000h,000h
	defb 000h,000h,0ddh,022h,000h,0ddh,000h,000h
; BD9Ch. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_bd9c:
	defb 005h,0f6h,000h,001h,0fah,000h,001h,0feh			; tile 00h
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,0ffh
	defb 000h,000h,000h,0ffh,0ffh,03fh,0c0h,080h
	defb 0a0h,06fh,080h,080h,05fh,080h,080h,07fh			; tile 01h
	defb 080h,000h,0ffh,000h,0ffh,000h,0ffh,0ffh
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h
	defb 07fh,080h,000h,07fh,080h,03fh,060h,09fh			; tile 02h
	defb 020h,040h,080h,020h,040h,080h,020h,040h
	defb 080h,020h,040h,080h,020h,060h,09fh,020h
	defb 0fch,003h,002h,0fch,003h,0feh,000h,0ffh			; tile 03h
	defb 002h,000h,003h,002h,000h,003h,002h,000h
	defb 003h,002h,000h,003h,002h,000h,0ffh,002h
; BDFCh. 15 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_bdfc:
	defb 000h,00eh,00ah,00ah,00ah,00ah,00ah,00eh			; tile 00h
	defb 000h,002h,002h,002h,002h,002h,002h,002h			; tile 01h
	defb 000h,00eh,002h,002h,00eh,008h,008h,00eh			; tile 02h
	defb 000h,00eh,002h,002h,00eh,002h,002h,00eh			; tile 03h
	defb 000h,070h,050h,050h,050h,050h,050h,070h			; tile 04h
	defb 000h,010h,010h,010h,010h,010h,010h,010h			; tile 05h
	defb 000h,070h,010h,010h,070h,040h,040h,070h			; tile 06h
	defb 000h,070h,010h,010h,070h,010h,010h,070h			; tile 07h
	defb 000h,050h,050h,050h,070h,010h,010h,010h			; tile 08h
	defb 000h,070h,040h,040h,070h,010h,010h,070h			; tile 09h
	defb 000h,070h,040h,040h,070h,050h,050h,070h			; tile 0Ah
	defb 000h,070h,050h,050h,010h,010h,010h,010h			; tile 0Bh
	defb 000h,070h,050h,050h,070h,050h,050h,070h			; tile 0Ch
	defb 000h,070h,050h,050h,070h,010h,010h,070h			; tile 0Dh
	defb 000h,01ch,00ah,00ah,00ch,00ah,00ah,01ch			; tile 0Eh
; BE74h. Car interior, unpacked by draw_interior and drawn at (28h, 18h).
; 00h ends it, below 80h runs (count, value), above 80h copies that many bytes.
interior_stream:
	defb 081h			; copy 1
	defb 063h
	defb 00ch,064h			; 12 x 64h
	defb 082h			; copy 2
	defb 065h,060h
	defb 004h,040h			; 4 x 40h
	defb 084h			; copy 4
	defb 061h,000h,000h,062h
	defb 004h,040h			; 4 x 40h
	defb 082h			; copy 2
	defb 04ah,066h
	defb 003h,040h			; 3 x 40h
	defb 086h			; copy 6
	defb 04fh,071h,067h,067h,072h,056h
	defb 003h,040h			; 3 x 40h
	defb 09eh			; copy 30
	defb 04bh,06fh,073h,074h,05ch,050h,053h,043h
	defb 053h,043h,057h,05dh,073h,074h,04dh,068h
	defb 052h,042h,040h,050h,053h,043h,053h,043h
	defb 057h,040h,052h,042h,04ch,069h
	defb 003h,051h			; 3 x 51h
	defb 086h			; copy 6
	defb 04eh,054h,055h,054h,055h,06ah
	defb 003h,051h			; 3 x 51h
	defb 083h			; copy 3
	defb 049h,06bh,03ah
	defb 00ah,039h			; 10 x 39h
	defb 085h			; copy 5
	defb 038h,048h,06ch,03bh,03ch
	defb 008h,03dh			; 8 x 3Dh
	defb 086h			; copy 6
	defb 03eh,033h,047h,06dh,03bh,03fh
	defb 008h,032h			; 8 x 32h
	defb 086h			; copy 6
	defb 03fh,033h,046h,06eh,03bh,03fh
	defb 008h,032h			; 8 x 32h
	defb 086h			; copy 6
	defb 03fh,033h,045h,06bh,03bh,03fh
	defb 008h,032h			; 8 x 32h
	defb 086h			; copy 6
	defb 03fh,033h,048h,06ch,03bh,03fh
	defb 008h,032h			; 8 x 32h
	defb 086h			; copy 6
	defb 03fh,033h,047h,06dh,03bh,03fh
	defb 008h,032h			; 8 x 32h
	defb 086h			; copy 6
	defb 03fh,033h,046h,06eh,03bh,03ch
	defb 008h,03dh			; 8 x 3Dh
	defb 086h			; copy 6
	defb 03eh,033h,045h,06bh,03bh,03fh
	defb 008h,032h			; 8 x 32h
	defb 086h			; copy 6
	defb 03fh,033h,048h,06ch,03bh,03fh
	defb 005h,032h			; 5 x 32h
	defb 089h			; copy 9
	defb 034h,020h,036h,03fh,033h,047h,06dh,03bh
	defb 03fh
	defb 005h,032h			; 5 x 32h
	defb 089h			; copy 9
	defb 035h,032h,033h,03fh,033h,046h,06eh,03bh
	defb 03fh
	defb 005h,032h			; 5 x 32h
	defb 087h			; copy 7
	defb 035h,032h,033h,03fh,033h,045h,05bh
	defb 00ch,058h			; 12 x 58h
	defb 083h			; copy 3
	defb 059h,000h,05ah
	defb 00ah,041h			; 10 x 41h
	defb 082h			; copy 2
	defb 044h,000h
	defb 000h
; BF3Eh. 34 entries of 2 bytes (two tile numbers). elev_floor_draw adds 3 to elev_floor and draws entry (elev_floor + 3) as a 1 by 2 grid at (58h, 20h).
grid_list_bf3e:
	defb 08eh,087h			; entry 00h
	defb 08eh,086h			; entry 01h
	defb 08eh,085h			; entry 02h
	defb 080h,084h			; entry 03h
	defb 080h,085h			; entry 04h
	defb 080h,086h			; entry 05h
	defb 080h,087h			; entry 06h
	defb 080h,088h			; entry 07h
	defb 080h,089h			; entry 08h
	defb 080h,08ah			; entry 09h
	defb 080h,08bh			; entry 0Ah
	defb 080h,08ch			; entry 0Bh
	defb 080h,08dh			; entry 0Ch
	defb 081h,084h			; entry 0Dh
	defb 081h,085h			; entry 0Eh
	defb 081h,086h			; entry 0Fh
	defb 081h,087h			; entry 10h
	defb 081h,088h			; entry 11h
	defb 081h,089h			; entry 12h
	defb 081h,08ah			; entry 13h
	defb 081h,08bh			; entry 14h
	defb 081h,08ch			; entry 15h
	defb 081h,08dh			; entry 16h
	defb 082h,084h			; entry 17h
	defb 082h,085h			; entry 18h
	defb 082h,086h			; entry 19h
	defb 082h,087h			; entry 1Ah
	defb 082h,088h			; entry 1Bh
	defb 082h,089h			; entry 1Ch
	defb 082h,08ah			; entry 1Dh
	defb 082h,08bh			; entry 1Eh
	defb 082h,08ch			; entry 1Fh
	defb 082h,08dh			; entry 20h
	defb 083h,084h			; entry 21h
; BF82h. 126 bytes of FFh to the end of bank 25h.
padding:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
