; Bank 36h at A000h. page_a000_36 maps it alone. It holds the draw_list data of draw_bf21_bf8b and draw_bfcd (tile lists, color sets and tiles), three VRAM streams, one cell grid, and the glyph lists slide_type prints.

; A000h. 2 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_a000:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11111111			; tile 01h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
; A010h. 9 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_a010:
	defb %11111111			; tile 00h
	defb %11111111
	defb %01101000
	defb %01101011
	defb %01101000
	defb %00001010
	defb %10011011
	defb %11111111
	defb %11111111			; tile 01h
	defb %11111111
	defb %11100110
	defb %01011010
	defb %11011010
	defb %11000010
	defb %01011010
	defb %11111111
	defb %11111111			; tile 02h
	defb %11111111
	defb %11101111
	defb %01001101
	defb %10101111
	defb %11101101
	defb %11101111
	defb %11111111
	defb %11111111			; tile 03h
	defb %11111111
	defb %11001110
	defb %10110110
	defb %10110110
	defb %10110110
	defb %11001110
	defb %11111111
	defb %11111111			; tile 04h
	defb %11111111
	defb %11011011
	defb %11010111
	defb %11001111
	defb %11010111
	defb %11011011
	defb %11111111
	defb %11111111			; tile 05h
	defb %11111111
	defb %11110111
	defb %11110111
	defb %11110011
	defb %11110101
	defb %11110011
	defb %11111111
	defb %11111111			; tile 06h
	defb %11111111
	defb %11111110
	defb %10101100
	defb %10101110
	defb %11001110
	defb %11101110
	defb %10011111
	defb %11111111			; tile 07h
	defb %11111111
	defb %11111111
	defb %01110111
	defb %11100011
	defb %11101111
	defb %01110011
	defb %11111111
	defb %11111111			; tile 08h
	defb %11111111
	defb %11111111
	defb %00011111
	defb %00111111
	defb %11011111
	defb %00011111
	defb %11111111
; A058h. 38 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_a058:
	defb %11111111			; tile 00h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111110
	defb %11111110
	defb %11111110
	defb %11111100
	defb %11111111			; tile 01h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000111
	defb %00000111
	defb %00000111
	defb %00000011
	defb %11111111			; tile 02h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111000
	defb %11111000
	defb %11111000
	defb %11110000
	defb %11111111			; tile 03h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00011111
	defb %00011111
	defb %00011111
	defb %00001111
	defb %11111111			; tile 04h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11110000
	defb %11000000
	defb %10000000
	defb %00000000
	defb %11111111			; tile 05h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11111111			; tile 06h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00011111
	defb %00001111
	defb %00000111
	defb %00000011
	defb %11111111			; tile 07h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111100
	defb %11111000
	defb %11110000
	defb %11100000
	defb %11111111			; tile 08h
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000011
	defb %00000111
	defb %00001111
	defb %00011111
	defb %11111100			; tile 09h
	defb %11111100
	defb %11111100
	defb %11111000
	defb %11111000
	defb %11111000
	defb %11111000
	defb %11110000
	defb %00000011			; tile 0Ah
	defb %00000011
	defb %00000011
	defb %00000001
	defb %00000001
	defb %00000001
	defb %00000001
	defb %00000000
	defb %11110000			; tile 0Bh
	defb %11110000
	defb %11110000
	defb %11100000
	defb %11100000
	defb %11100000
	defb %11100000
	defb %11000000
	defb %00001111			; tile 0Ch
	defb %00001110
	defb %00001110
	defb %00000110
	defb %00000110
	defb %00000110
	defb %00000111
	defb %00000011
	defb %00000000			; tile 0Dh
	defb %00000000
	defb %00000011
	defb %00000111
	defb %00000011
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; tile 0Eh
	defb %00000000
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; tile 0Fh
	defb %00000000
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00111111
	defb %00011111
	defb %00000011			; tile 10h
	defb %00000001
	defb %00000000
	defb %10000000
	defb %11000000
	defb %11000000
	defb %11100000
	defb %11110000
	defb %11100000			; tile 11h
	defb %11000000
	defb %10000000
	defb %00000000
	defb %00000001
	defb %00000001
	defb %00000011
	defb %00000111
	defb %00011111			; tile 12h
	defb %00111111
	defb %01111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11110000			; tile 13h
	defb %11110000
	defb %11110000
	defb %11100000
	defb %11100000
	defb %11100000
	defb %11100000
	defb %11000000
	defb %00100000			; tile 14h
	defb %00100000
	defb %00100000
	defb %01110000
	defb %01110000
	defb %01110000
	defb %01110000
	defb %11111000
	defb %11000001			; tile 15h
	defb %11000001
	defb %00000001
	defb %00000011
	defb %00000011
	defb %00000011
	defb %00000011
	defb %00000111
	defb %00000011			; tile 16h
	defb %00000011
	defb %00000011
	defb %10000001
	defb %10000001
	defb %10000001
	defb %10000000
	defb %11000000
	defb %10000000			; tile 17h
	defb %11000000
	defb %11110000
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000000
	defb %00000000
	defb %00000000			; tile 18h
	defb %00000000
	defb %00000000
	defb %11111100
	defb %11111110
	defb %11111100
	defb %00000000
	defb %00000000
	defb %00001111			; tile 19h
	defb %00001111
	defb %00000111
	defb %00000111
	defb %00000111
	defb %00000111
	defb %00000110
	defb %00001100
	defb %11110000			; tile 1Ah
	defb %11100000
	defb %11000000
	defb %11000000
	defb %10000000
	defb %00000000
	defb %00000001
	defb %00000011
	defb %00000111			; tile 1Bh
	defb %00000011
	defb %00000001
	defb %00000001
	defb %00000000
	defb %10000000
	defb %11000000
	defb %11100000
	defb %11111111			; tile 1Ch
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %01111111
	defb %00111111
	defb %00011111
	defb %11000000			; tile 1Dh
	defb %11000000
	defb %10000001
	defb %10000001
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111000			; tile 1Eh
	defb %11111000
	defb %11111100
	defb %11111100
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000111			; tile 1Fh
	defb %00000111
	defb %00001111
	defb %00001111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11000000			; tile 20h
	defb %11000000
	defb %11100000
	defb %11100000
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000000			; tile 21h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00001000			; tile 22h
	defb %00011000
	defb %00110000
	defb %11100000
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00000111			; tile 23h
	defb %00000111
	defb %00001111
	defb %00011111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11110000			; tile 24h
	defb %11110000
	defb %11111000
	defb %11111100
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
	defb %00001111			; tile 25h
	defb %00001111
	defb %00000111
	defb %00000011
	defb %11111111
	defb %11111111
	defb %11111111
	defb %11111111
; A188h. VRAM stream for unpack_vram_hdr: a header (page byte, VRAM word), then the stream; 00h ends it, below 80h runs (count, value), above 80h copies that many bytes (low 7 bits), and 80h starts a new header. unpack_a188 sends it.
stream_a188:
	defb 000h,020h,0f8h			; header: page 00h, VRAM F820h
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 07fh,0ffh,0ffh
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 0c8h,0feh,0feh
	defb 00eh,000h			; 14 x 00h
	defb 002h,001h			; 2 x 01h
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 00eh,000h			; 14 x 00h
	defb 002h,0fbh			; 2 x FBh
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 09fh,0ffh,0ffh
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 0f0h,0ffh,0ffh
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 00eh,010h			; 14 x 10h
	defb 002h,0ffh			; 2 x FFh
	defb 01eh,000h			; 30 x 00h
	defb 082h			; copy 2
	defb 0ffh,07fh
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 00dh,000h			; 13 x 00h
	defb 083h			; copy 3
	defb 007h,0ffh,0ffh
	defb 00dh,000h			; 13 x 00h
	defb 003h,0feh			; 3 x FEh
	defb 00dh,000h			; 13 x 00h
	defb 003h,007h			; 3 x 07h
	defb 00dh,000h			; 13 x 00h
	defb 003h,0ffh			; 3 x FFh
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 00eh,000h			; 14 x 00h
	defb 002h,0ffh			; 2 x FFh
	defb 008h,000h			; 8 x 00h
	defb 006h,010h			; 6 x 10h
	defb 082h			; copy 2
	defb 0f8h,0f0h
	defb 010h,000h			; 16 x 00h
	defb 002h,010h			; 2 x 10h
	defb 005h,000h			; 5 x 00h
	defb 002h,010h			; 2 x 10h
	defb 081h			; copy 1
	defb 000h
	defb 006h,010h			; 6 x 10h
	defb 010h,000h			; 16 x 00h
	defb 008h,010h			; 8 x 10h
	defb 018h,000h			; 24 x 00h
	defb 004h,010h			; 4 x 10h
	defb 081h			; copy 1
	defb 000h
	defb 00bh,010h			; 11 x 10h
	defb 007h,000h			; 7 x 00h
	defb 002h,001h			; 2 x 01h
	defb 081h			; copy 1
	defb 002h
	defb 00ch,000h			; 12 x 00h
	defb 002h,080h			; 2 x 80h
	defb 00dh,000h			; 13 x 00h
	defb 004h,001h			; 4 x 01h
	defb 00eh,000h			; 14 x 00h
	defb 003h,080h			; 3 x 80h
	defb 01dh,000h			; 29 x 00h
	defb 082h			; copy 2
	defb 0c0h,080h
	defb 00eh,000h			; 14 x 00h
	defb 002h,001h			; 2 x 01h
	defb 082h			; copy 2
	defb 003h,004h
	defb 00ah,000h			; 10 x 00h
	defb 083h			; copy 3
	defb 020h,0c0h,080h
	defb 00ch,000h			; 12 x 00h
	defb 083h			; copy 3
	defb 004h,003h,001h
	defb 00eh,000h			; 14 x 00h
	defb 084h			; copy 4
	defb 080h,0c0h,040h,020h
	defb 008h,000h			; 8 x 00h
	defb 081h			; copy 1
	defb 09bh
	defb 003h,000h			; 3 x 00h
	defb 086h			; copy 6
	defb 003h,00dh,013h,03fh,03fh,00ch
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 0ffh,018h,07fh
	defb 006h,0ffh			; 6 x FFh
	defb 007h,000h			; 7 x 00h
	defb 084h			; copy 4
	defb 0ddh,000h,000h,0c0h
	defb 003h,0ffh			; 3 x FFh
	defb 081h			; copy 1
	defb 0f0h
	defb 008h,000h			; 8 x 00h
	defb 086h			; copy 6
	defb 080h,006h,00ch,03ch,0f8h,0f8h
	defb 00ah,000h			; 10 x 00h
	defb 081h			; copy 1
	defb 00fh
	defb 003h,000h			; 3 x 00h
	defb 086h			; copy 6
	defb 003h,00dh,013h,03fh,03fh,00ch
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 0bdh,018h,07fh
	defb 006h,0ffh			; 6 x FFh
	defb 007h,000h			; 7 x 00h
	defb 084h			; copy 4
	defb 0f0h,000h,000h,0c0h
	defb 003h,0ffh			; 3 x FFh
	defb 081h			; copy 1
	defb 0f0h
	defb 009h,000h			; 9 x 00h
	defb 085h			; copy 5
	defb 006h,00ch,03ch,0f8h,0f8h
	defb 00ah,000h			; 10 x 00h
	defb 08ah			; copy 10
	defb 00fh,000h,000h,001h,007h,00bh,00fh,01fh
	defb 01fh,006h
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 0dbh,018h,07eh
	defb 005h,0ffh			; 5 x FFh
	defb 081h			; copy 1
	defb 0feh
	defb 007h,000h			; 7 x 00h
	defb 088h			; copy 8
	defb 0f0h,000h,000h,080h,0ffh,0ffh,0fch,0c0h
	defb 008h,000h			; 8 x 00h
	defb 086h			; copy 6
	defb 018h,030h,070h,0e0h,0e0h,0c0h
	defb 00ah,000h			; 10 x 00h
	defb 08ah			; copy 10
	defb 09bh,000h,000h,001h,003h,007h,007h,00fh
	defb 00fh,003h
	defb 006h,000h			; 6 x 00h
	defb 083h			; copy 3
	defb 0ffh,018h,07ch
	defb 005h,0ffh			; 5 x FFh
	defb 081h			; copy 1
	defb 0fch
	defb 007h,000h			; 7 x 00h
	defb 088h			; copy 8
	defb 0ddh,000h,001h,003h,0ffh,0ffh,0f8h,080h
	defb 008h,000h			; 8 x 00h
	defb 002h,0c0h			; 2 x C0h
	defb 002h,080h			; 2 x 80h
	defb 00ch,000h			; 12 x 00h
	defb 081h			; copy 1
	defb 00fh
	defb 003h,000h			; 3 x 00h
	defb 002h,001h			; 2 x 01h
	defb 084h			; copy 4
	defb 003h,00fh,00fh,001h
	defb 006h,000h			; 6 x 00h
	defb 084h			; copy 4
	defb 0dbh,018h,07ch,0feh
	defb 005h,0ffh			; 5 x FFh
	defb 081h			; copy 1
	defb 080h
	defb 006h,000h			; 6 x 00h
	defb 088h			; copy 8
	defb 0f0h,006h,006h,00eh,0fch,0fch,0f0h,0c0h
	defb 019h,000h			; 25 x 00h
	defb 081h			; copy 1
	defb 01bh
	defb 004h,000h			; 4 x 00h
	defb 083h			; copy 3
	defb 001h,007h,007h
	defb 008h,000h			; 8 x 00h
	defb 083h			; copy 3
	defb 0ffh,03ch,07eh
	defb 004h,0ffh			; 4 x FFh
	defb 082h			; copy 2
	defb 0feh,080h
	defb 007h,000h			; 7 x 00h
	defb 087h			; copy 7
	defb 0dch,004h,00ch,0f8h,0f8h,0e0h,080h
	defb 01ah,000h			; 26 x 00h
	defb 088h			; copy 8
	defb 07bh,007h,00fh,00fh,01fh,07fh,07fh,008h
	defb 008h,000h			; 8 x 00h
	defb 087h			; copy 7
	defb 07ah,086h,0feh,0feh,0f8h,0e0h,080h
	defb 00bh,000h			; 11 x 00h
	defb 085h			; copy 5
	defb 05fh,007h,00fh,01fh,00fh
	defb 00bh,000h			; 11 x 00h
	defb 084h			; copy 4
	defb 0e0h,020h,0c0h,080h
	defb 00eh,000h			; 14 x 00h
	defb 082h			; copy 2
	defb 06eh,01ch
	defb 01eh,000h			; 30 x 00h
	defb 082h			; copy 2
	defb 02ch,018h
	defb 01eh,000h			; 30 x 00h
	defb 082h			; copy 2
	defb 008h,018h
	defb 01fh,000h			; 31 x 00h
	defb 081h			; copy 1
	defb 008h
	defb 01eh,000h			; 30 x 00h
	defb 088h			; copy 8
	defb 09dh,048h,000h,022h,000h,04bh,000h,016h
	defb 008h,000h			; 8 x 00h
	defb 089h			; copy 9
	defb 06dh,02fh,09dh,06ch,097h,029h,057h,0abh
	defb 04eh
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0ebh,05ah,0b9h,0abh,0dch,0e9h,06ch,0b2h
	defb 0d6h
	defb 007h,000h			; 7 x 00h
	defb 088h			; copy 8
	defb 04dh,009h,0a2h,000h,08ah,020h,003h,090h
	defb 008h,000h			; 8 x 00h
	defb 089h			; copy 9
	defb 0bah,005h,020h,084h,000h,059h,020h,08dh
	defb 020h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0ddh,03ah,08dh,036h,009h,0afh,055h,02ah
	defb 027h
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0f6h,09ch,0b4h,0d6h,0bah,054h,06eh,0d8h
	defb 02fh
	defb 007h,000h			; 7 x 00h
	defb 089h			; copy 9
	defb 0b2h,004h,030h,002h,040h,094h,00eh,0d0h
	defb 004h
	defb 000h				; end
; A3B2h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_a3b2:
	defb 070h,090h,070h,090h,070h,090h,0f0h,010h			; tile 00h
	defb 0f0h,010h,0f0h,010h,0f0h,010h,0f0h,010h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 01h
	defb 0ffh,00bh,03fh,0c9h,03fh,0c9h,03fh,0c8h
	defb 038h,0f8h,038h,0e8h,038h,0e8h,0b8h,068h			; tile 02h
	defb 078h,0e8h,078h,098h,078h,088h,078h,088h
	defb 000h,007h,007h,000h,003h,003h,001h,000h			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; A3F2h. 14 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_a3f2:
	defb 01dh,022h,001h,01fh,000h,007h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh			; tile 01h
	defb 0e0h,0ffh,01eh,0fdh,003h,0ffh,0ffh,0ffh
	defb 07fh,080h,060h,0ffh,0ffh,0ffh,0ffh,0ffh			; tile 02h
	defb 0ffh,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh
	defb 0ffh,000h,000h,0ffh,0ffh,0ffh,0fch,0fch			; tile 03h
	defb 0f8h,0f8h,0f0h,0f0h,060h,0e0h,080h,080h
	defb 07fh,080h,060h,0ffh,0ffh,0ffh,000h,000h			; tile 04h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0f8h,00fh,004h,0ffh,0ffh,0ffh,000h,000h			; tile 05h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 010h,0feh,020h,0fch,0f0h,0f0h,000h,000h			; tile 06h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0ffh,0ffh,0deh,0ffh,0deh,0ffh,022h,0ffh			; tile 07h
	defb 0feh,0c3h,0feh,0ffh,003h,002h,003h,003h
	defb 0e0h,0e7h,0e1h,0e2h,0f1h,0f1h,070h,0f0h			; tile 08h
	defb 070h,0f0h,060h,0e0h,0e0h,0e0h,0e0h,0e0h
	defb 07eh,0feh,0beh,07eh,0f8h,0f8h,000h,000h			; tile 09h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 078h,078h,048h,038h,048h,038h,048h,038h			; tile 0Ah
	defb 028h,018h,028h,018h,028h,018h,010h,030h
	defb 000h,000h,000h,000h,0c0h,0c0h,030h,0f0h			; tile 0Bh
	defb 088h,0f8h,0f8h,0f8h,0f0h,0f0h,0f8h,0f8h
	defb 000h,0ffh,0fbh,004h,0d7h,0ffh,03bh,047h			; tile 0Ch
	defb 07fh,07fh,000h,000h,000h,000h,000h,000h
	defb 0e1h,0feh,038h,0ffh,01fh,0ffh,0cfh,03fh			; tile 0Dh
	defb 007h,0ffh,0f1h,00fh,002h,0ffh,0ffh,0ffh
; A4D2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_a4d2:
	defb 004h,00ch,00ch,004h,00ch,004h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
; A4E2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_a4e2:
	defb 01ah,006h,01eh,01eh,004h,00ch,00ch,004h			; tile 00h
	defb 00ch,004h,00ch,004h,00ch,004h,00ch,004h
; A4F2h. 5 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_a4f2:
	defb 0e4h,004h,004h,004h,0e4h,004h,0c6h,0e6h			; tile 00h
	defb 013h,090h,0afh,020h,05fh,040h,07eh,040h
	defb 0fdh,0fdh,03fh,03fh,01fh,01fh,006h,006h			; tile 01h
	defb 0feh,018h,0f9h,060h,047h,030h,08ch,063h
	defb 034h,0c7h,0e9h,00fh,03bh,03fh,0dah,01eh			; tile 02h
	defb 0fbh,0ffh,01bh,01fh,09ah,01eh,0dfh,01bh
	defb 0aah,040h,0a2h,040h,0eeh,000h,010h,010h			; tile 03h
	defb 0ffh,01fh,010h,010h,010h,010h,017h,017h
	defb 0dfh,000h,0e0h,000h,0efh,000h,009h,007h			; tile 04h
	defb 0ech,003h,00fh,000h,023h,0c0h,02bh,0c0h
; A542h. 17 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_a542:
	defb 000h,000h,000h,004h,00ch,008h,00ch,004h			; tile 00h
	defb 008h,00ch,004h,008h,004h,005h,00bh,008h
	defb 003h,017h,013h,004h,00fh,006h,001h,00eh
	defb 000h,012h,0edh,0b6h,080h,07fh,080h,089h			; tile 01h
	defb 076h,089h,0f6h,000h,0ffh,013h,000h,0ffh
	defb 0ffh,000h,003h,002h,001h,003h,003h,000h
	defb 02ch,043h,09dh,0adh,062h,095h,06ah,0a8h			; tile 02h
	defb 015h,0e2h,07dh,000h,0ffh,0e2h,000h,08fh
	defb 030h,0c0h,03fh,040h,0ffh,09fh,0dfh,060h
	defb 0e6h,008h,0f7h,0e7h,008h,0f7h,008h,000h			; tile 03h
	defb 0f7h,008h,0f7h,000h,0ffh,008h,000h,0ffh
	defb 000h,000h,0c3h,000h,0ffh,0ffh,0feh,001h
	defb 032h,005h,0f8h,002h,0fdh,000h,0ffh,000h			; tile 04h
	defb 000h,08fh,072h,000h,0ffh,0ffh,000h,01fh
	defb 0e0h,000h,008h,077h,080h,00ch,0f3h,000h
	defb 0beh,000h,0ffh,0ffh,0feh,001h,0f3h,00dh			; tile 05h
	defb 000h,089h,063h,01ch,0ffh,0ffh,000h,0f3h
	defb 00dh,000h,089h,063h,01ch,0ffh,0ffh,000h
	defb 081h,000h,003h,042h,000h,087h,0c2h,000h			; tile 06h
	defb 087h,043h,000h,084h,046h,000h,083h,042h
	defb 000h,087h,044h,001h,08eh,044h,081h,00eh
	defb 044h,081h,00eh,044h,081h,00eh,044h,081h			; tile 07h
	defb 00eh,0c8h,083h,01ch,0c8h,003h,01ch,0c0h
	defb 043h,01ch,0ech,093h,000h,0f3h,0cdh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 08h
	defb 000h,000h,000h,000h,000h,000h,001h,001h
	defb 002h,003h,002h,000h,007h,000h,001h,006h
	defb 0f3h,00dh,000h,089h,063h,01ch,0ffh,0ffh			; tile 09h
	defb 000h,0ffh,001h,000h,089h,063h,01ch,0feh
	defb 0ffh,000h,079h,086h,000h,0ffh,0ffh,000h
	defb 0ffh,0ffh,000h,0c1h,0f9h,006h,0a3h,0d0h			; tile 0Ah
	defb 00fh,0fch,090h,007h,0e4h,0bbh,000h,0e4h
	defb 0bbh,000h,0f8h,0c7h,000h,0ffh,0e0h,000h
	defb 0ffh,0e0h,000h,010h,0c0h,02fh,077h,088h			; tile 0Bh
	defb 077h,044h,000h,0bbh,054h,0bbh,000h,057h
	defb 0b8h,000h,081h,07eh,000h,0ffh,081h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,001h			; tile 0Ch
	defb 000h,000h,001h,000h,002h,000h,0fdh,07ah
	defb 081h,0fch,0f4h,000h,0fbh,005h,000h,0fbh
	defb 0fch,00ch,000h,0fch,0f4h,000h,0fch,0e4h			; tile 0Dh
	defb 000h,0fch,00ch,000h,000h,000h,0ffh,0ffh
	defb 000h,0ffh,003h,000h,0ffh,000h,000h,0ffh
	defb 083h,07ch,000h,082h,01dh,060h,081h,00eh			; tile 0Eh
	defb 070h,00dh,00eh,0f0h,081h,0feh,000h,0feh
	defb 081h,000h,080h,0c1h,03eh,08ch,04dh,03eh
	defb 000h,000h,000h,018h,038h,030h,038h,038h			; tile 0Fh
	defb 000h,000h,03fh,0c0h,078h,080h,0ffh,0feh
	defb 000h,0ffh,00eh,0f0h,00fh,026h,0c8h,0f7h
	defb 0b2h,001h,07ch,041h,0beh,000h,05dh,0beh			; tile 10h
	defb 01ch,041h,0bfh,000h,04fh,0b1h,000h,0ffh
	defb 083h,000h,0ffh,082h,000h,0ffh,0feh,000h
; A6DAh. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_a6da:
	defb 01bh,01fh,0e4h,0deh,01ah,0e5h,0ffh,01bh			; tile 00h
	defb 0e4h,09fh,07bh,084h,0eeh,00ah,0f5h,06fh
	defb 00dh,0f2h,077h,006h,0f9h,077h,007h,0f8h
	defb 0c8h,0f7h,0c0h,07fh,07fh,000h,007h,007h			; tile 01h
	defb 003h,0e0h,000h,0ffh,003h,0f0h,0ffh,034h
	defb 069h,0bfh,070h,0fdh,01fh,0fah,0f4h,09fh
	defb 0efh,000h,0ffh,020h,020h,0dfh,0ffh,0ffh			; tile 02h
	defb 000h,0efh,000h,0ffh,010h,010h,0efh,01fh
	defb 01fh,0e0h,000h,0ffh,000h,0ffh,0ffh,0ffh
	defb 0ffh,000h,0ffh,07fh,000h,0ffh,0ffh,0ffh			; tile 03h
	defb 000h,07fh,000h,0ffh,080h,080h,07fh,080h
	defb 080h,07fh,000h,0ffh,000h,0ffh,0ffh,0ffh
	defb 07bh,000h,07fh,084h,073h,0ffh,0f4h,004h			; tile 04h
	defb 0fbh,0f7h,000h,0ffh,07fh,008h,0f7h,008h
	defb 008h,0f7h,004h,004h,07bh,044h,07fh,044h
	defb 0fch,0ffh,0ebh,0ffh,0feh,0f5h,0ffh,0feh			; tile 05h
	defb 005h,0ffh,0feh,0f5h,0ffh,0feh,0e5h,0fch
	defb 0fch,0cbh,0fch,0fch,01bh,0ffh,0ffh,0e0h
; A76Ah. 11 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_a76a:
	defb 0cdh,07ch,001h,0f9h,07ch,001h,079h,0fch			; tile 00h
	defb 001h,073h,0f8h,003h,003h,0f8h,003h,0c0h
	defb 000h,000h,004h,0f3h,000h,0e7h,0f1h,006h
	defb 07fh,0ffh,0ffh,07fh,0ffh,0ffh,07fh,0ffh			; tile 01h
	defb 0ffh,07fh,0ffh,0ffh,084h,07fh,0ffh,000h
	defb 000h,000h,001h,0eeh,000h,0c0h,0e0h,000h
	defb 0f5h,0fbh,0f3h,0e7h,0e8h,0e0h,0efh,0e0h			; tile 02h
	defb 0e0h,0efh,0e0h,0e0h,0e0h,0e0h,0e0h,07fh
	defb 07fh,07fh,0f8h,04fh,04fh,037h,018h,01fh
	defb 040h,020h,000h,0c0h,03fh,000h,01fh,0e0h			; tile 03h
	defb 000h,0f0h,000h,000h,000h,000h,000h,0e1h
	defb 0fbh,0e0h,018h,0fch,0f8h,027h,0fch,0fch
	defb 0beh,080h,080h,082h,082h,082h,083h,083h			; tile 04h
	defb 083h,0bdh,080h,080h,082h,082h,082h,082h
	defb 082h,082h,0b8h,081h,0bfh,04eh,071h,07fh
	defb 020h,020h,020h,0dfh,026h,0ffh,029h,0ffh			; tile 05h
	defb 0ffh,0dfh,026h,0ffh,0c0h,03fh,0ffh,040h
	defb 0ffh,0ffh,080h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0fch,0fch,0fch,0fbh,0fch,0ffh,0e0h,0ffh			; tile 06h
	defb 0ffh,087h,0f8h,0ffh,09fh,0e0h,0ffh,0c0h
	defb 03fh,0ffh,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 080h,000h,000h,0bfh,000h,000h,0ffh,0ffh			; tile 07h
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,0ffh,07fh,080h,0ffh
	defb 00ah,001h,001h,0ebh,000h,000h,0fbh,0f0h			; tile 08h
	defb 0f0h,0f0h,010h,010h,010h,010h,010h,010h
	defb 010h,010h,02fh,010h,0ffh,0f7h,008h,0ffh
	defb 0c0h,03fh,0ffh,0ffh,0ffh,0ffh,033h,00fh			; tile 09h
	defb 0ffh,000h,000h,000h,0e7h,000h,000h,00ah
	defb 0f1h,000h,0f2h,0f9h,000h,075h,0f8h,070h
	defb 07fh,03fh,0ffh,00bh,0ffh,0ffh,014h,00fh			; tile 0Ah
	defb 0ffh,08ah,007h,0ffh,0f0h,003h,0ffh,0ffh
	defb 0f8h,0ffh,004h,0ffh,0ffh,0ffh,0ffh,0ffh
; A872h. 8 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_a872:
	defb 001h,000h,001h,01eh,007h,006h,0ffh,078h			; tile 00h
	defb 0f0h,0f8h,0ffh,000h,01fh,01fh,000h,001h
	defb 001h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,001h,001h,001h,001h,000h,01eh,001h			; tile 01h
	defb 000h,07fh,013h,01fh,0ffh,07ch,07ch,0ffh
	defb 0ffh,000h,05fh,06fh,00fh,0ffh,0ffh,000h
	defb 0ffh,0ffh,0ffh,000h,0ffh,000h,0c7h,0ffh			; tile 02h
	defb 0ffh,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 0ffh,000h,000h,0ffh,000h,0ffh,0ffh,000h
	defb 073h,08fh,000h,0f3h,04fh,040h,061h,03fh			; tile 03h
	defb 038h,078h,037h,030h,03eh,01dh,01ch,01fh
	defb 00fh,000h,000h,000h,000h,000h,000h,000h
	defb 0ddh,0cbh,088h,0ddh,0cbh,008h,01fh,01fh			; tile 04h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 00ch,0cch,0f0h,0fch,0fch,000h,01fh,0ffh			; tile 05h
	defb 000h,0c6h,03fh,000h,0e1h,01fh,000h,0ffh
	defb 0ffh,000h,0e1h,01fh,000h,0ffh,0ffh,000h
	defb 01fh,0ffh,000h,007h,0ffh,000h,0f5h,00fh			; tile 06h
	defb 000h,0fdh,077h,070h,08fh,077h,070h,0fdh
	defb 073h,070h,0ffh,099h,0f8h,0ffh,0ffh,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 07h
	defb 000h,000h,000h,000h,000h,000h,000h,008h
	defb 0e8h,0f0h,0c4h,034h,0f8h,00ch,0cch,0f0h
; A932h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_a932:
	defb 0f9h,000h,003h,010h,0e4h,003h,030h,034h			; tile 00h
	defb 003h,0f0h,004h,003h,0f0h,006h,000h,008h
	defb 00dh,000h,00dh,00ah,000h,01bh,0fch,0f0h
	defb 020h,0dfh,000h,010h,080h,06fh,057h,007h			; tile 01h
	defb 0e8h,070h,00fh,0e0h,070h,001h,0b0h,058h
	defb 025h,098h,05ch,021h,08ch,06dh,000h,08ch
	defb 07dh,000h,098h,07dh,000h,0b0h,06dh,080h			; tile 02h
	defb 060h,06fh,08fh,040h,090h,010h,000h,010h
	defb 010h,000h,020h,020h,000h,0ffh,0ffh,000h
	defb 002h,002h,000h,0ffh,0ffh,000h,0ffh,0ffh			; tile 03h
	defb 000h,008h,008h,000h,078h,007h,000h,0c0h
	defb 020h,01fh,000h,0ffh,000h,01eh,0e1h,01eh
	defb 007h,078h,003h,0ffh,000h,002h,0ffh,000h			; tile 04h
	defb 000h,000h,000h,000h,01dh,000h,000h,004h
	defb 024h,0c0h,003h,098h,060h,07dh,000h,000h
	defb 0eah,064h,060h,072h,084h,008h,032h,0cch			; tile 05h
	defb 030h,0fdh,001h,000h,007h,007h,000h,03fh
	defb 000h,000h,000h,004h,0fbh,07ch,0fdh,000h
; A9C2h. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_a9c2:
	defb 0adh,03ah,0cah,0a7h,03fh,0c7h,0b8h,03fh			; tile 00h
	defb 0c0h,0a7h,03fh,0c7h,020h,03fh,0c0h,068h
	defb 07fh,080h,057h,05fh,0a0h,028h,02fh,0d0h
	defb 007h,006h,0fah,038h,02fh,0e8h,0f7h,0cch			; tile 01h
	defb 0c4h,0efh,018h,008h,0efh,093h,083h,0aeh
	defb 0d7h,006h,059h,07fh,008h,03fh,03fh,000h
	defb 0feh,0f8h,0f7h,006h,0fch,003h,0feh,0feh			; tile 02h
	defb 001h,001h,003h,001h,000h,001h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0efh,0c0h,03fh,0eeh,000h,0ffh,0eeh,000h			; tile 03h
	defb 0ffh,010h,010h,0efh,01fh,01fh,0e0h,010h
	defb 010h,0efh,0ech,0ffh,0ech,0ech,0feh,0ech
; AA22h. 5 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_aa22:
	defb 005h,005h,0fah,07fh,080h,0ffh,000h,07fh			; tile 00h
	defb 07fh,00fh,01fh,01fh,000h,000h,000h,0c0h
	defb 000h,000h,0e0h,000h,000h,000h,0ffh,000h
	defb 0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh			; tile 01h
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h
	defb 01eh,0e1h,000h,0f3h,02fh,0feh,013h,0ffh			; tile 02h
	defb 0feh,0fch,0feh,0fdh,002h,002h,001h,003h
	defb 002h,000h,002h,000h,001h,002h,002h,001h
	defb 05ch,064h,084h,05ch,064h,084h,057h,06fh			; tile 03h
	defb 080h,0b0h,0dfh,010h,0b7h,0d8h,01fh,0f8h
	defb 01fh,01fh,0bfh,0ffh,03fh,0b8h,0f8h,038h
	defb 010h,010h,010h,010h,010h,010h,050h,080h			; tile 04h
	defb 010h,074h,0b4h,034h,05eh,0aah,0beh,074h
	defb 0b4h,0b4h,0d0h,0c0h,0d0h,010h,010h,010h
; AA9Ah. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_aa9a:
	defb 007h,002h,003h,007h,002h,003h,00bh,004h			; tile 00h
	defb 004h,016h,007h,009h,0f6h,0e6h,00fh,0b6h
	defb 0c4h,00fh,02eh,0c8h,01fh,06eh,08eh,01fh
	defb 0edh,049h,05eh,0edh,081h,096h,0d5h,091h			; tile 01h
	defb 0bah,0f9h,0a9h,0beh,07dh,021h,03ah,07fh
	defb 03bh,038h,03fh,046h,010h,07bh,0eah,004h
; AACAh. 2 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_aaca:
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h			; tile 00h
	defb 0ffh,09fh,060h,0ffh,09fh,070h,0ffh,0ffh
	defb 070h,07fh,03fh,058h,09fh,0ffh,014h,017h
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,060h,0ffh,0ffh,070h,0ffh,0ffh
	defb 070h,07fh,03fh,058h,09fh,0ffh,014h,017h
; AAFAh. 4 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_aafa:
	defb 03eh,0a2h,0cfh,03eh,022h,0cfh,07dh,06fh			; tile 00h
	defb 08ch,0f0h,08fh,000h,0d7h,068h,000h,09fh
	defb 0f0h,010h,03fh,0c9h,009h,0ffh,009h,009h
	defb 03eh,0aeh,0cfh,03eh,02eh,0cfh,07dh,06fh			; tile 01h
	defb 08ch,0f0h,08fh,000h,0d7h,068h,000h,09fh
	defb 0f0h,010h,03fh,0c9h,009h,0ffh,009h,009h
	defb 0f0h,090h,090h,088h,0f0h,000h,064h,078h			; tile 02h
	defb 080h,012h,0fch,0e0h,002h,0fch,000h,0feh
	defb 000h,000h,00ch,0f0h,000h,0fch,004h,004h
	defb 0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,000h,000h			; tile 03h
	defb 000h,0f8h,000h,000h,007h,0f8h,000h,031h
	defb 0feh,0c0h,0e3h,0fch,000h,0e4h,0fbh,000h
; AB5Ah. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_ab5a:
	defb 060h,000h,07fh,0f0h,000h,0ffh,027h,007h			; tile 00h
	defb 0d8h,0ffh,0dfh,000h,000h,0ffh,000h,000h
	defb 0ffh,000h,001h,0feh,000h,083h,0feh,0feh
; AB72h. 6 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_ab72:
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h			; tile 00h
	defb 0ffh,0ffh,000h,0ffh,0ffh,007h,0f8h,08ch
	defb 071h,0eeh,086h,064h,0d9h,0bfh,07bh,080h
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h			; tile 01h
	defb 0ffh,0ffh,000h,0ffh,0f9h,0f9h,006h,099h
	defb 002h,0fch,000h,007h,0f9h,0f8h,0ffh,001h
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h			; tile 02h
	defb 0ffh,0ffh,000h,0ffh,08fh,0f0h,00fh,0ebh
	defb 01ch,003h,055h,0eeh,0c1h,055h,0eeh,0c1h
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h			; tile 03h
	defb 0ffh,0ffh,000h,0ffh,0ffh,007h,0f8h,0ech
	defb 071h,0eeh,0c6h,064h,0d9h,0bfh,07bh,080h
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h			; tile 04h
	defb 0ffh,0ffh,000h,0ffh,0f9h,0f9h,006h,099h
	defb 002h,0fch,001h,007h,0f9h,0f9h,0ffh,001h
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h			; tile 05h
	defb 0ffh,0ffh,000h,0ffh,08fh,0f0h,00fh,0ebh
	defb 01ch,003h,0d5h,0eeh,0c1h,0d5h,0eeh,0c1h
; AC02h. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_ac02:
	defb 0f5h,09fh,0f9h,0f5h,0ffh,0f9h,054h,05eh			; tile 00h
	defb 0f8h,005h,006h,000h,04dh,0beh,008h,0fbh
	defb 0fch,0f8h,0f1h,0ffh,0f0h,0f3h,03eh,0f1h
; AC1Ah. 1 tile of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_ac1a:
	defb 0e7h,0f2h,0efh,0ffh,0bfh,0ffh,0bfh,0ffh			; tile 00h
	defb 0e0h,000h,000h,000h,07fh,000h,000h,04fh
	defb 03fh,07fh,0bfh,07fh,0ffh,0beh,07eh,0ffh
; AC32h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_ac32:
	defb 061h,038h,0f8h,0c4h,0c3h,0c0h,032h,00eh			; tile 00h
	defb 002h,0ceh,03eh,00ch,0beh,07ch,036h,0bfh
	defb 06dh,036h,03fh,0ffh,03fh,0dfh,0bfh,092h
	defb 081h,07eh,000h,040h,0dfh,04fh,063h,0ech			; tile 01h
	defb 000h,067h,0eeh,066h,061h,0aeh,040h,031h
	defb 076h,030h,033h,054h,020h,003h,044h,002h
	defb 0bbh,003h,003h,0bbh,003h,003h,081h,001h			; tile 02h
	defb 001h,0bch,000h,000h,0dfh,000h,000h,0dfh
	defb 007h,000h,0dfh,000h,040h,0dfh,000h,080h
; AC7Ah. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_ac7a:
	defb 07ch,042h,09ah,067h,010h,0b0h,000h,07fh			; tile 00h
	defb 080h,0c0h,0c0h,03fh,0f7h,080h,008h,0fch
	defb 09ah,012h,0f7h,0b7h,038h,0ffh,080h,000h
	defb 020h,016h,017h,0e1h,001h,002h,001h,0fdh			; tile 01h
	defb 002h,03bh,03bh,0c4h,0fbh,042h,004h,063h
	defb 042h,004h,0e3h,0c2h,004h,0ebh,012h,014h
	defb 0ceh,0b1h,03eh,083h,01ch,01fh,000h,0ffh			; tile 02h
	defb 000h,081h,081h,07eh,0ffh,000h,000h,0fbh
	defb 0c4h,0c7h,0fbh,0e4h,0e7h,0feh,011h,016h
; ACC2h. 10 tiles of 1 bitplane (8 bytes each) up to the next label. draw_list expands them with expand_1bpp.
tiles_1bpp_acc2:
	defb %00000000			; tile 00h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %11000000
	defb %00000000
	defb %00000000
	defb %01111111			; tile 01h
	defb %00111111
	defb %00001111
	defb %00001111
	defb %00000111
	defb %00000111
	defb %00111111
	defb %00000001
	defb %11000000			; tile 02h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; tile 03h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000			; tile 04h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000001			; tile 05h
	defb %00000001
	defb %00000111
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00000000
	defb %00011111
	defb %00000000			; tile 06h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %10000000
	defb %11100000
	defb %11111000
	defb %11111111
	defb %00000000			; tile 07h
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %10000000
	defb %00000000			; tile 08h
	defb %00000000
	defb %00000000
	defb %00000001
	defb %00000000
	defb %00000000
	defb %00000011
	defb %00011111
	defb %11011100			; tile 09h
	defb %11111111
	defb %11111010
	defb %10000000
	defb %00000000
	defb %00000000
	defb %00000000
	defb %00000000
; AD12h. 12 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_ad12:
	defb 0ffh,000h,0c0h,038h,0c0h,00fh,030h,001h			; tile 00h
	defb 0ffh,06eh,0f9h,019h,090h,000h,0f0h,00ch
	defb 0ffh,000h,077h,000h,004h,050h,081h,0c4h			; tile 01h
	defb 0e1h,07fh,038h,0ffh,001h,014h,041h,099h
	defb 0ffh,000h,018h,000h,000h,0f0h,060h,0ffh			; tile 02h
	defb 01bh,03fh,008h,017h,01dh,003h,07fh,003h
	defb 004h,0e8h,080h,060h,000h,000h,000h,040h			; tile 03h
	defb 0c0h,000h,038h,0c4h,080h,0d8h,000h,000h
	defb 0f0h,008h,0fdh,002h,085h,020h,002h,018h			; tile 04h
	defb 060h,000h,002h,0fch,017h,0e8h,0fbh,064h
	defb 000h,08eh,000h,0c0h,087h,000h,0ffh,000h			; tile 05h
	defb 0ffh,000h,0e2h,000h,031h,040h,001h,004h
	defb 002h,00eh,038h,0f8h,067h,0e5h,03dh,000h			; tile 06h
	defb 0ffh,01ch,02fh,03eh,00ch,00dh,053h,05fh
	defb 03fh,000h,080h,080h,002h,087h,011h,0e9h			; tile 07h
	defb 03fh,0c0h,000h,002h,01dh,01fh,0f6h,0feh
	defb 00dh,08fh,02eh,0ffh,0c7h,0ffh,0dch,02fh			; tile 08h
	defb 0fch,003h,09fh,0e8h,0ffh,073h,020h,000h
	defb 073h,0f3h,000h,03eh,000h,0c4h,003h,0b8h			; tile 09h
	defb 039h,006h,060h,060h,03bh,0f7h,048h,0ffh
	defb 023h,0ffh,0bfh,07fh,050h,0ffh,0e3h,0f0h			; tile 0Ah
	defb 0c0h,0f9h,0bbh,0fbh,000h,01dh,080h,004h
	defb 0e4h,0ffh,08eh,0ffh,03dh,0c7h,0fdh,003h			; tile 0Bh
	defb 047h,0f8h,09ch,0ffh,079h,0ffh,08fh,07fh
; ADD2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_add2:
	defb 000h,000h,000h,000h,0f0h,000h,055h,028h			; tile 00h
	defb 043h,0a4h,030h,007h,023h,09eh,07fh,058h
; ADE2h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_ade2:
	defb 0a6h,0b8h,020h,0c0h,080h,000h,000h,000h			; tile 00h
	defb 000h,000h,000h,000h,0c0h,000h,07fh,080h
	defb 077h,008h,007h,000h,00fh,000h,000h,000h			; tile 01h
	defb 000h,000h,000h,000h,001h,000h,03fh,000h
	defb 033h,0cch,0f9h,006h,09fh,000h,000h,000h			; tile 02h
	defb 000h,000h,000h,000h,0e0h,000h,0fch,000h
	defb 039h,0c6h,0cfh,030h,074h,003h,003h,000h			; tile 03h
	defb 000h,000h,000h,000h,000h,000h,00ch,000h
; AE22h. 4 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_ae22:
	defb 0eah,0f8h,00ch,013h,006h,001h,0d0h,020h			; tile 00h
	defb 0ffh,000h,08ch,0f3h,01bh,0fch,06ch,09fh
	defb 000h,000h,000h,000h,030h,000h,006h,039h			; tile 01h
	defb 09fh,00eh,060h,081h,0a0h,0a0h,000h,000h
	defb 000h,000h,000h,000h,073h,000h,03eh,0c1h			; tile 02h
	defb 003h,0fdh,0f3h,08fh,038h,038h,000h,000h
	defb 03fh,000h,0feh,06dh,000h,0e1h,000h,001h			; tile 03h
	defb 032h,075h,07fh,089h,001h,07fh,033h,00fh
; AE62h. 14 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_ae62:
	defb 0e8h,017h,03ch,0d7h,0ffh,000h,0f4h,008h			; tile 00h
	defb 000h,0ffh,04fh,0ffh,09fh,0fch,0feh,000h
	defb 000h,0ffh,06fh,0fch,001h,000h,0feh,0c0h			; tile 01h
	defb 0beh,07bh,001h,01fh,066h,000h,05ch,080h
	defb 0ffh,0f3h,0f1h,06fh,005h,01fh,02fh,01fh			; tile 02h
	defb 043h,001h,078h,007h,0b9h,046h,014h,0ebh
	defb 0c3h,0ffh,01ch,0ffh,000h,0ffh,000h,0fch			; tile 03h
	defb 0cdh,033h,07fh,084h,000h,016h,048h,000h
	defb 0f7h,0ffh,019h,0deh,003h,03ch,000h,063h			; tile 04h
	defb 020h,0edh,007h,001h,09eh,04fh,001h,0d6h
	defb 0f0h,0e0h,0fch,030h,0ffh,0c4h,0e7h,000h			; tile 05h
	defb 081h,000h,01fh,00eh,023h,01fh,0f0h,00fh
	defb 000h,0ffh,039h,0fbh,0f7h,0ffh,0f8h,00bh			; tile 06h
	defb 0e2h,003h,076h,007h,0bfh,001h,00fh,08fh
	defb 0e2h,002h,0e0h,000h,0f8h,071h,0efh,010h			; tile 07h
	defb 09eh,061h,0dbh,026h,007h,001h,000h,000h
	defb 000h,0ffh,080h,03fh,084h,033h,008h,001h			; tile 08h
	defb 0c0h,03fh,0fch,0fdh,000h,000h,080h,080h
	defb 03ch,0c7h,037h,0c8h,0f7h,008h,0ffh,014h			; tile 09h
	defb 01fh,0e0h,003h,0e0h,099h,086h,001h,01eh
	defb 003h,0c0h,004h,0dbh,087h,000h,0c0h,000h			; tile 0Ah
	defb 000h,000h,040h,040h,0feh,0e8h,0feh,0dch
	defb 0cfh,0cfh,0ffh,0bfh,05ch,0bfh,038h,0c7h			; tile 0Bh
	defb 087h,000h,000h,020h,0f3h,08fh,07ch,01fh
	defb 09ch,080h,0f7h,0f8h,07fh,0afh,01fh,0e6h			; tile 0Ch
	defb 07fh,080h,0f3h,00ch,09bh,0e4h,0f2h,0fdh
	defb 0f2h,00dh,0ech,0fbh,0d0h,02fh,0c8h,0f8h			; tile 0Dh
	defb 060h,002h,0f8h,0ffh,000h,0ffh,0a7h,0f8h
; AF42h. 24 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_af42:
	defb 002h,005h,07ch,00ch,0feh,03bh,080h,07fh			; tile 00h
	defb 03eh,007h,060h,01fh,00eh,0ffh,03bh,07fh
	defb 0f0h,0efh,0ffh,006h,013h,0ffh,061h,0feh			; tile 01h
	defb 030h,00fh,09bh,027h,076h,08fh,010h,0fdh
	defb 003h,0ffh,0ffh,0ffh,000h,0ffh,02eh,0d7h			; tile 02h
	defb 0f8h,0ffh,000h,0ffh,080h,0ffh,002h,0fdh
	defb 0fbh,0feh,0ffh,0ffh,051h,0bfh,020h,0ffh			; tile 03h
	defb 070h,00fh,0ffh,000h,001h,0feh,000h,078h
	defb 080h,0ffh,000h,0ffh,000h,00eh,030h,071h			; tile 04h
	defb 0ach,0dfh,0c3h,02ch,02ah,080h,000h,000h
	defb 020h,0e4h,002h,0bfh,000h,01fh,000h,011h			; tile 05h
	defb 000h,04dh,0bdh,042h,020h,000h,000h,000h
	defb 00dh,07fh,000h,0f1h,013h,0ffh,038h,038h			; tile 06h
	defb 040h,0fdh,0bah,041h,000h,000h,003h,004h
	defb 008h,0ffh,0f6h,0ffh,060h,0e8h,007h,007h			; tile 07h
	defb 000h,0f0h,050h,0a3h,001h,000h,0bfh,040h
	defb 04fh,000h,0feh,001h,088h,01ch,083h,050h			; tile 08h
	defb 0cah,0f5h,07fh,0f0h,000h,0ffh,03bh,0ffh
	defb 0e4h,0ffh,030h,0feh,080h,080h,072h,07fh			; tile 09h
	defb 008h,02fh,000h,0c2h,090h,06ch,0f0h,03dh
	defb 0c7h,01fh,018h,0f0h,003h,007h,03fh,0f8h			; tile 0Ah
	defb 089h,077h,0feh,001h,0fch,003h,0f8h,0f9h
	defb 020h,0efh,020h,0f0h,01eh,007h,0e9h,01eh			; tile 0Bh
	defb 006h,0a0h,000h,00ah,000h,0c5h,079h,0feh
	defb 0f3h,0adh,03eh,03bh,0c0h,0c0h,0fah,00dh			; tile 0Ch
	defb 0c3h,07ch,078h,09fh,014h,0ebh,033h,0cfh
	defb 098h,001h,000h,000h,0bch,0f5h,00ch,0ffh			; tile 0Dh
	defb 0a0h,05fh,011h,0eeh,0e1h,01eh,0fch,003h
	defb 0eeh,0f1h,0c3h,03fh,086h,047h,000h,0e0h			; tile 0Eh
	defb 00fh,080h,07eh,000h,039h,0c0h,003h,020h
	defb 070h,0ffh,041h,01fh,087h,06eh,049h,0b0h			; tile 0Fh
	defb 0c0h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 0fbh,004h,0d0h,0ffh,00ch,09fh,080h,07eh			; tile 10h
	defb 007h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 014h,000h,0ddh,002h,000h,0fdh,059h,0a0h			; tile 11h
	defb 080h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 039h,001h,08fh,00ah,071h,0d0h,067h,000h			; tile 12h
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh
	defb 0c0h,007h,03ch,003h,095h,000h,000h,000h			; tile 13h
	defb 064h,000h,000h,000h,000h,0ffh,06bh,0f7h
	defb 005h,0c7h,0e0h,003h,01eh,0e1h,081h,07fh			; tile 14h
	defb 0efh,0ffh,0c4h,0ffh,03ch,0fbh,0e0h,008h
	defb 000h,097h,008h,0f7h,027h,0d8h,0efh,0feh			; tile 15h
	defb 029h,0d7h,034h,0cbh,000h,0aah,00eh,0f0h
	defb 008h,0f7h,0bdh,042h,0deh,021h,01ah,0f5h			; tile 16h
	defb 0dch,0e3h,01ah,0f5h,00ah,07dh,003h,000h
	defb 0f9h,006h,0bfh,0bch,0c0h,0ffh,0a2h,08ch			; tile 17h
	defb 0fch,000h,010h,000h,0bch,041h,0d0h,0ffh
; B0C2h. 16 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_b0c2:
	defb 0ffh,060h,073h,08fh,000h,0ffh,0f0h,0ffh			; tile 00h
	defb 0feh,0ffh,0fch,007h,01fh,000h,001h,000h
	defb 000h,0ffh,0feh,001h,0f8h,0ffh,04bh,0bfh			; tile 01h
	defb 000h,0ffh,0f0h,03fh,0fah,03fh,0ffh,001h
	defb 01fh,0feh,07fh,0f8h,0bch,0e0h,01ch,0e0h			; tile 02h
	defb 07dh,0c0h,0bfh,0c0h,0f9h,096h,0c7h,0f8h
	defb 080h,000h,000h,000h,000h,000h,0e0h,000h			; tile 03h
	defb 000h,000h,03eh,000h,0ffh,000h,0edh,0e0h
	defb 000h,000h,000h,000h,000h,000h,000h,000h			; tile 04h
	defb 00ch,000h,0cfh,000h,0fbh,018h,0fch,070h
	defb 0ffh,040h,0c0h,038h,0c0h,000h,0c0h,000h			; tile 05h
	defb 0c0h,000h,0c0h,000h,0c0h,000h,0c0h,000h
	defb 003h,003h,0ffh,0ffh,01fh,0ffh,060h,0e3h			; tile 06h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 001h,001h,0c4h,0cfh,006h,006h,000h,000h			; tile 07h
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 0bfh,0afh,03ch,07fh,000h,01fh,038h,038h			; tile 08h
	defb 000h,000h,000h,000h,001h,000h,001h,000h
	defb 0f8h,0e0h,0fch,060h,03eh,0c0h,007h,0f8h			; tile 09h
	defb 019h,0f6h,0ffh,0ffh,05fh,0fch,003h,0feh
	defb 001h,000h,003h,000h,04fh,000h,0ffh,007h			; tile 0Ah
	defb 03ch,003h,07fh,007h,0feh,003h,0e0h,01fh
	defb 0ffh,0e0h,0ffh,0f0h,01fh,0ffh,0feh,001h			; tile 0Bh
	defb 01bh,0ffh,070h,0ffh,000h,0ffh,03ch,0ffh
	defb 0ffh,000h,0ffh,001h,0ffh,0ffh,07fh,0cch			; tile 0Ch
	defb 0f7h,0cah,039h,0f6h,01ch,0ffh,000h,0ffh
	defb 0feh,001h,0ffh,0ffh,0ffh,000h,0ffh,001h			; tile 0Dh
	defb 082h,07fh,00eh,0f1h,000h,0ffh,063h,0ffh
	defb 000h,0ffh,081h,0ffh,0bch,07fh,0c7h,0f8h			; tile 0Eh
	defb 03ch,0f3h,000h,0ffh,007h,0ffh,08eh,0ffh
	defb 0ffh,00ch,0fdh,003h,0ceh,037h,000h,0ffh			; tile 0Fh
	defb 038h,0ffh,0e7h,0ffh,03bh,0ffh,000h,0ffh
; B1C2h. 1 tile of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_b1c2:
	defb 0ffh,044h,0ceh,031h,088h,060h,05bh,004h			; tile 00h
	defb 000h,000h,000h,09fh,0f7h,008h,018h,0e7h
; B1D2h. 15 tiles of 2 bitplanes (16 bytes each) up to the next label. draw_list expands them with expand_2bpp.
tiles_2bpp_b1d2:
	defb 0c3h,03fh,0ffh,006h,0efh,011h,0fbh,007h			; tile 00h
	defb 081h,07fh,0e3h,01fh,003h,0ffh,01bh,0e7h
	defb 01fh,0e0h,087h,078h,088h,077h,0f7h,008h			; tile 01h
	defb 0ffh,000h,09fh,064h,02fh,017h,03eh,0c1h
	defb 0fah,07fh,0fah,0c7h,04fh,080h,067h,000h			; tile 02h
	defb 0fch,003h,0ffh,001h,0bfh,040h,05fh,020h
	defb 0c1h,000h,0c3h,000h,01eh,0a1h,003h,004h			; tile 03h
	defb 080h,000h,03fh,0c0h,09bh,0e4h,0ffh,000h
	defb 0ffh,0f8h,01eh,0e1h,0fbh,004h,0fbh,0c4h			; tile 04h
	defb 0f0h,0ffh,0f7h,0f8h,0feh,0feh,07eh,0f8h
	defb 0f0h,000h,0e0h,000h,0cch,004h,07fh,080h			; tile 05h
	defb 0ffh,008h,0ffh,012h,0ffh,0ffh,003h,03bh
	defb 0b8h,047h,0feh,000h,0f9h,000h,030h,010h			; tile 06h
	defb 0feh,0feh,0ffh,0ffh,0dfh,0e3h,077h,0fdh
	defb 000h,0c0h,000h,01fh,0e0h,000h,000h,000h			; tile 07h
	defb 01ch,01fh,0f0h,0ffh,0e7h,038h,07ch,0c3h
	defb 00fh,0f0h,07eh,080h,0f7h,008h,0ffh,000h			; tile 08h
	defb 0ffh,003h,0c5h,03ah,091h,06eh,0ffh,000h
	defb 0ffh,000h,07fh,083h,06fh,0a0h,0f3h,030h			; tile 09h
	defb 0ffh,040h,0ffh,000h,073h,08fh,023h,0dfh
	defb 0beh,041h,093h,06fh,00fh,0ffh,0ffh,0f0h			; tile 0Ah
	defb 0ffh,003h,0b7h,000h,07fh,000h,0f8h,000h
	defb 000h,0ffh,086h,0f9h,0ffh,0a0h,0ffh,071h			; tile 0Bh
	defb 0ffh,0c0h,0d3h,000h,0cdh,000h,001h,000h
	defb 0ech,068h,0fbh,01ah,096h,0b6h,063h,06ch			; tile 0Ch
	defb 0bbh,08bh,080h,02eh,0e6h,007h,0ddh,025h
	defb 0eeh,0eeh,0ffh,0d1h,0ffh,0ffh,093h,093h			; tile 0Dh
	defb 028h,0beh,057h,0f7h,083h,0cbh,04eh,07eh
	defb 0f8h,0fbh,0c0h,0beh,0abh,0fbh,0feh,0feh			; tile 0Eh
	defb 0bbh,0fbh,03dh,0bch,0b0h,0fdh,056h,09eh
; B2C2h. 3 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_b2c2:
	defb 01ch,063h,080h,028h,016h,0e9h,0ffh,038h			; tile 00h
	defb 0c1h,06fh,0d0h,020h,0d9h,026h,0d8h,01fh
	defb 0fch,000h,0fch,080h,000h,0e0h,000h,000h
	defb 007h,0deh,020h,076h,0f9h,000h,080h,07fh			; tile 01h
	defb 080h,021h,0ffh,000h,0ffh,0c1h,000h,0ffh
	defb 000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,0c0h,000h,007h,0d7h,000h,067h,0ffh			; tile 02h
	defb 000h,002h,0ffh,000h,060h,09ch,060h,0e0h
	defb 010h,000h,0f0h,000h,000h,0f8h,0c0h,000h
; B30Ah. 45 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_b30a:
	defb 021h,03eh,000h,0ffh,000h,000h,0ffh,000h			; tile 00h
	defb 000h,0e2h,00dh,00dh,0ffh,000h,000h,000h
	defb 000h,000h,0f4h,000h,000h,0a3h,024h,000h
	defb 0e3h,000h,0e3h,000h,08eh,000h,022h,03fh			; tile 01h
	defb 01ch,040h,0f0h,080h,000h,001h,000h,030h
	defb 003h,000h,05fh,0feh,0a0h,0ffh,0ffh,0ffh
	defb 080h,003h,080h,000h,01fh,000h,067h,0ffh			; tile 02h
	defb 000h,07fh,07fh,042h,001h,0fdh,001h,000h
	defb 0ffh,000h,0e0h,01fh,000h,000h,0fbh,0f8h
	defb 00fh,080h,00fh,008h,0feh,000h,0fch,0ffh			; tile 03h
	defb 000h,099h,0ffh,066h,0c0h,0ffh,0c3h,07fh
	defb 08fh,00fh,039h,0c6h,000h,040h,0b8h,0b8h
	defb 0ffh,000h,0ffh,070h,000h,070h,000h,083h			; tile 04h
	defb 000h,04ch,0ffh,0b1h,027h,0ffh,0d8h,000h
	defb 0f1h,071h,0bch,040h,000h,098h,000h,000h
	defb 02fh,000h,02fh,007h,000h,007h,000h,038h			; tile 05h
	defb 000h,000h,0ffh,0d0h,08ch,00fh,003h,0c2h
	defb 0fdh,02fh,01eh,001h,000h,00fh,000h,000h
	defb 0bah,000h,0fbh,0c1h,000h,0c1h,03fh,0c0h			; tile 06h
	defb 03fh,0c1h,03eh,0f1h,020h,0ddh,08eh,008h
	defb 0f7h,0e0h,03eh,0c1h,000h,0e0h,000h,000h
	defb 001h,003h,000h,009h,00fh,006h,000h,0feh			; tile 07h
	defb 0e0h,000h,0ffh,0cbh,00ch,0f3h,001h,0ffh
	defb 000h,000h,0ffh,060h,000h,001h,001h,000h
	defb 023h,0ffh,0fch,00fh,0ffh,0c0h,080h,0ffh			; tile 08h
	defb 000h,052h,0ffh,080h,0ffh,0ffh,0e7h,0ffh
	defb 0ffh,01bh,0deh,0feh,020h,07ch,07ch,000h
	defb 000h,0ffh,000h,0e5h,01fh,000h,0f8h,0dfh			; tile 09h
	defb 007h,039h,0ffh,0c6h,000h,0ffh,019h,016h
	defb 01fh,000h,078h,044h,000h,0feh,001h,000h
	defb 010h,0ffh,00dh,080h,0dfh,040h,078h,0ffh			; tile 0Ah
	defb 082h,01ch,0ffh,01ch,000h,07bh,000h,0b9h
	defb 0fch,000h,041h,0e0h,000h,000h,08fh,000h
	defb 000h,003h,000h,0ffh,000h,000h,02fh,000h			; tile 0Bh
	defb 000h,0e8h,000h,000h,000h,000h,000h,000h
	defb 003h,001h,0e1h,00ch,005h,0feh,000h,01fh
	defb 0e3h,0c3h,022h,0ceh,0fdh,0ceh,0e9h,07bh			; tile 0Ch
	defb 081h,000h,07fh,0b6h,0ech,0bfh,0c0h,0bfh
	defb 0cfh,038h,0ffh,07fh,0e3h,09ch,0efh,01ch
	defb 00dh,01fh,00eh,004h,0f2h,000h,0f8h,000h			; tile 0Dh
	defb 000h,0e2h,012h,000h,071h,07eh,001h,008h
	defb 0e0h,08fh,001h,000h,07fh,002h,000h,0feh
	defb 081h,0e0h,0c0h,003h,0e0h,000h,00fh,000h			; tile 0Eh
	defb 000h,0bfh,0f0h,070h,087h,00ch,088h,003h
	defb 003h,0fch,0e0h,000h,0ffh,0c8h,0c0h,00fh
	defb 0fdh,000h,000h,0ffh,000h,000h,0ffh,000h			; tile 0Fh
	defb 000h,0f6h,00dh,00ah,0a0h,07ch,070h,08dh
	defb 0b0h,00fh,0c0h,000h,0ffh,018h,000h,0ffh
	defb 0f0h,001h,001h,0e0h,007h,006h,0e8h,0ceh			; tile 10h
	defb 020h,003h,0e0h,003h,07fh,000h,07fh,080h
	defb 000h,0ffh,000h,000h,0ffh,0f0h,000h,0ffh
	defb 0e4h,0ffh,000h,003h,02fh,003h,00ch,04fh			; tile 11h
	defb 00fh,021h,077h,035h,080h,0ffh,000h,090h
	defb 0f0h,000h,041h,0ffh,000h,003h,07fh,003h
	defb 0a1h,0feh,05eh,060h,0e4h,084h,007h,07fh			; tile 12h
	defb 077h,0c8h,0c8h,000h,002h,013h,011h,07ch
	defb 0ffh,083h,09eh,0fdh,07ah,071h,0e0h,0d1h
	defb 080h,06bh,068h,029h,096h,096h,002h,08dh			; tile 13h
	defb 00dh,00fh,000h,000h,0c3h,0dfh,09ch,014h
	defb 0f0h,064h,012h,000h,013h,0c0h,000h,0ffh
	defb 007h,0f8h,000h,011h,0ceh,0ceh,0a7h,058h			; tile 14h
	defb 058h,000h,000h,000h,047h,0c0h,080h,02dh
	defb 03ch,011h,092h,000h,0f3h,000h,000h,0ffh
	defb 000h,0ffh,004h,01ch,0e3h,0e3h,0ffh,000h			; tile 15h
	defb 000h,052h,000h,000h,003h,003h,000h,0b0h
	defb 0b8h,049h,008h,000h,0ffh,000h,000h,0ffh
	defb 078h,080h,000h,05eh,0a0h,0a0h,0e7h,000h			; tile 16h
	defb 000h,03fh,000h,000h,0e7h,060h,080h,001h
	defb 000h,001h,078h,000h,0ffh,000h,000h,0ffh
	defb 0bch,043h,000h,07bh,000h,0e3h,014h,000h			; tile 17h
	defb 0f4h,00bh,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,000h,000h,0ffh
	defb 080h,05bh,000h,050h,0f8h,000h,0c8h,017h			; tile 18h
	defb 0deh,0a0h,001h,0e0h,009h,000h,0ffh,000h
	defb 000h,0ffh,001h,000h,0ffh,00dh,000h,0fdh
	defb 000h,0c1h,001h,01fh,000h,000h,0e0h,000h			; tile 19h
	defb 000h,007h,0ffh,0e0h,09ch,000h,09ch,000h
	defb 000h,0ffh,003h,000h,0ffh,0dfh,000h,0dfh
	defb 01fh,0c0h,0c0h,0e3h,000h,000h,008h,000h			; tile 1Ah
	defb 000h,010h,000h,000h,014h,0c0h,0c0h,004h
	defb 01ch,098h,0b9h,006h,0fbh,01fh,000h,01fh
	defb 0c7h,000h,0ffh,09eh,000h,0feh,0f0h,00ch			; tile 1Bh
	defb 0f0h,0c6h,07fh,09fh,02ch,02fh,080h,080h
	defb 081h,000h,000h,00ch,000h,000h,078h,000h
	defb 038h,000h,078h,000h,007h,000h,078h,07fh			; tile 1Ch
	defb 006h,0dfh,0ffh,00bh,000h,0ffh,000h,007h
	defb 09ch,000h,061h,041h,000h,000h,09fh,000h
	defb 000h,00fh,001h,006h,0ffh,0cfh,03eh,0ffh			; tile 1Dh
	defb 0feh,0ffh,000h,000h,000h,080h,000h,003h
	defb 0ffh,000h,02fh,03fh,010h,0e8h,0efh,007h
	defb 087h,0ffh,0d9h,0e3h,0fch,0fch,0fbh,000h			; tile 1Eh
	defb 000h,0d8h,007h,000h,040h,03fh,000h,067h
	defb 0ffh,088h,0ffh,0ffh,000h,09fh,0ffh,060h
	defb 00dh,062h,000h,000h,07fh,000h,070h,07fh			; tile 1Fh
	defb 000h,0ceh,0ffh,000h,0feh,08fh,001h,0fdh
	defb 01fh,002h,01eh,0ffh,0feh,00ah,0ffh,005h
	defb 003h,0ffh,000h,07fh,09fh,000h,002h,0ffh			; tile 20h
	defb 009h,000h,0ffh,004h,0c1h,0ffh,0f0h,0b8h
	defb 0ffh,007h,017h,0ffh,00fh,078h,0ffh,0a7h
	defb 0fah,0ffh,084h,0e3h,0e0h,0c3h,0fch,088h			; tile 21h
	defb 074h,09ch,0ffh,0fbh,0feh,0ffh,0f1h,03fh
	defb 0ffh,0c0h,01fh,0ffh,0fch,0ffh,0ffh,0e4h
	defb 02ch,0c0h,03fh,043h,000h,0ffh,0fch,000h			; tile 22h
	defb 0fch,0b1h,00fh,0b0h,0ffh,0ffh,0ach,018h
	defb 0ffh,000h,0f7h,0ffh,008h,0c0h,0ffh,002h
	defb 000h,000h,0ffh,0ffh,000h,0ffh,008h,000h			; tile 23h
	defb 008h,025h,0c2h,0e7h,0beh,0ffh,00eh,000h
	defb 0ffh,000h,0ceh,0ffh,000h,0bfh,0ffh,040h
	defb 000h,000h,0ffh,087h,000h,0ffh,0e0h,000h			; tile 24h
	defb 0e0h,00dh,00dh,000h,0b7h,0bfh,08bh,020h
	defb 0f3h,023h,054h,0ffh,000h,070h,0f0h,000h
	defb 03ch,000h,0ffh,0c3h,000h,0c3h,019h,018h			; tile 25h
	defb 001h,07eh,07eh,038h,0b8h,0b9h,081h,0e6h
	defb 000h,000h,00eh,0feh,000h,0d8h,0d8h,000h
	defb 002h,000h,0ffh,087h,000h,0ffh,0fch,000h			; tile 26h
	defb 0fch,040h,003h,040h,0fch,0eeh,010h,08eh
	defb 0e8h,060h,038h,000h,000h,06fh,060h,000h
	defb 001h,0d1h,0d0h,035h,000h,037h,0cfh,000h			; tile 27h
	defb 0ffh,001h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,000h,000h,0ffh,01ch,000h,0ffh
	defb 0d0h,09fh,046h,0a1h,020h,081h,079h,000h			; tile 28h
	defb 0ffh,0c0h,000h,0ffh,000h,000h,0ffh,000h
	defb 000h,0ffh,00fh,000h,0ffh,078h,000h,0f8h
	defb 0e0h,0feh,000h,01eh,0feh,000h,0c9h,0ffh			; tile 29h
	defb 006h,0f0h,0ffh,00eh,01fh,0ffh,0e3h,0ffh
	defb 0ffh,07dh,0ffh,0ffh,000h,096h,0f7h,000h
	defb 0c3h,0c3h,000h,0d0h,0dfh,000h,0e7h,0afh			; tile 2Ah
	defb 00ah,0fch,07fh,01bh,083h,0feh,07ch,0ffh
	defb 0efh,000h,000h,0ffh,0f0h,0c0h,03ch,000h
	defb 0f0h,0f0h,000h,03fh,0bfh,000h,060h,0ffh			; tile 2Bh
	defb 000h,02bh,0efh,0efh,080h,0ffh,07fh,00fh
	defb 0ffh,0f0h,07fh,082h,000h,063h,0dfh,01fh
	defb 030h,03fh,003h,08fh,0ffh,000h,006h,0ffh			; tile 2Ch
	defb 000h,0f0h,0ffh,081h,0fah,0ffh,0e5h,060h
	defb 0e7h,087h,083h,08fh,007h,093h,0fdh,030h
; B742h. 43 tiles of 3 bitplanes (24 bytes each) up to the next label. draw_list expands them with expand_3bpp.
tiles_3bpp_b742:
	defb 03ch,0ffh,0d3h,0dfh,0ffh,006h,007h,0ffh			; tile 00h
	defb 000h,07ch,0ffh,080h,007h,0ffh,0f8h,07eh
	defb 0ffh,08dh,0ffh,0efh,0e0h,0ffh,01fh,000h
	defb 0f8h,000h,0ffh,08fh,060h,0afh,0bch,0dbh			; tile 01h
	defb 01bh,0ffh,001h,001h,061h,09eh,000h,0fch
	defb 038h,000h,001h,0c1h,000h,007h,0c0h,000h
	defb 0b1h,001h,0f0h,0e7h,03fh,0d8h,0efh,0dfh			; tile 02h
	defb 0ffh,079h,0f9h,000h,0fch,000h,000h,00eh
	defb 000h,000h,028h,038h,018h,0b9h,0ffh,046h
	defb 093h,0f0h,063h,001h,0ffh,0feh,0f5h,0ffh			; tile 03h
	defb 0fah,0fch,0ffh,07ch,000h,002h,000h,0c0h
	defb 081h,001h,013h,013h,000h,0e7h,0ffh,018h
	defb 0f1h,032h,0c1h,0c6h,0ffh,018h,001h,0ffh			; tile 04h
	defb 0feh,079h,0ffh,07bh,00ch,003h,000h,038h
	defb 0f8h,0c0h,0f3h,0ffh,00ch,087h,0ffh,07ah
	defb 01eh,000h,01fh,003h,0c0h,003h,0ech,0fch			; tile 05h
	defb 000h,0deh,0feh,0e6h,000h,0f0h,000h,078h
	defb 078h,000h,08fh,0ffh,070h,0feh,0ffh,0f7h
	defb 0feh,008h,000h,009h,076h,000h,020h,0d9h			; tile 06h
	defb 000h,00ch,013h,000h,0fch,000h,000h,0f8h
	defb 000h,000h,090h,0e0h,000h,013h,0ffh,00dh
	defb 0fbh,03fh,03fh,000h,09fh,003h,020h,0c0h			; tile 07h
	defb 000h,0dfh,020h,000h,020h,007h,000h,080h
	defb 05ch,000h,000h,021h,000h,0c1h,0dfh,0c0h
	defb 080h,0ffh,027h,0f1h,0ffh,050h,000h,0ffh			; tile 08h
	defb 0bah,086h,09fh,081h,0c0h,0ffh,0dah,086h
	defb 0ffh,060h,0a0h,0bch,09ch,05eh,0deh,0d0h
	defb 043h,07fh,024h,086h,079h,0deh,04bh,0f6h			; tile 09h
	defb 08dh,000h,0d9h,0dah,049h,0b7h,04eh,000h
	defb 0ech,0fah,0efh,0d7h,028h,0f0h,0ffh,093h
	defb 0f0h,000h,000h,0feh,000h,000h,0bfh,000h			; tile 0Ah
	defb 000h,0fch,003h,000h,004h,080h,000h,0a1h
	defb 0f2h,000h,098h,07dh,000h,060h,0ffh,09fh
	defb 043h,000h,000h,00fh,000h,000h,044h,000h			; tile 0Bh
	defb 000h,000h,008h,000h,0e8h,010h,000h,087h
	defb 079h,008h,0ech,01fh,003h,0eeh,011h,000h
	defb 0c0h,000h,000h,030h,000h,000h,01ch,000h			; tile 0Ch
	defb 000h,020h,000h,000h,000h,0e6h,000h,009h
	defb 0ffh,000h,0efh,0ffh,000h,035h,0ffh,0c2h
	defb 000h,000h,000h,001h,000h,000h,00fh,000h			; tile 0Dh
	defb 000h,000h,001h,000h,000h,05fh,000h,08eh
	defb 0ffh,000h,0bfh,0ffh,000h,0ffh,0ffh,0dch
	defb 00fh,000h,000h,0ffh,000h,000h,0e1h,000h			; tile 0Eh
	defb 000h,000h,018h,000h,060h,0fdh,000h,03fh
	defb 0ffh,000h,0f8h,0ffh,007h,0bah,0fch,05ch
	defb 07eh,0ffh,07eh,0c4h,0ffh,0ffh,00bh,0ffh			; tile 0Fh
	defb 0fbh,0ffh,0ffh,00ah,04fh,04fh,008h,0ffh
	defb 0ffh,000h,000h,0ffh,000h,09fh,07fh,00fh
	defb 09ch,0ffh,063h,009h,0ffh,0f6h,0fbh,0ffh			; tile 10h
	defb 041h,0ffh,0ffh,020h,0fch,0ffh,000h,0a7h
	defb 05fh,000h,01eh,0feh,000h,080h,0ffh,000h
	defb 0fch,0ffh,000h,040h,0f7h,000h,000h,01fh			; tile 11h
	defb 000h,0f9h,0ffh,088h,0ffh,0ffh,001h,0ffh
	defb 0ffh,01ch,0f3h,0ffh,0feh,0ffh,0ffh,0c0h
	defb 0ffh,000h,000h,087h,078h,000h,034h,0ffh			; tile 12h
	defb 000h,0d8h,0dbh,000h,00ah,0d7h,0d0h,0f6h
	defb 020h,000h,0feh,060h,000h,01eh,016h,008h
	defb 0e4h,01ah,000h,01ch,000h,000h,001h,062h			; tile 13h
	defb 000h,001h,0afh,000h,09ah,0ffh,000h,0e1h
	defb 0ffh,000h,0ech,0efh,003h,039h,0fch,0c1h
	defb 000h,0e5h,000h,005h,07ah,000h,02fh,0d0h			; tile 14h
	defb 000h,09fh,0a5h,000h,08fh,0ffh,000h,0fch
	defb 0fdh,000h,0fbh,0e0h,018h,082h,000h,082h
	defb 00fh,000h,000h,0c0h,003h,000h,030h,000h			; tile 15h
	defb 000h,030h,0c4h,000h,0b2h,0fch,000h,0c6h
	defb 079h,000h,0cah,00bh,000h,0e0h,000h,0e0h
	defb 000h,000h,000h,006h,00fh,000h,009h,033h			; tile 16h
	defb 000h,0b8h,040h,000h,0e0h,000h,000h,000h
	defb 000h,000h,0ceh,0ffh,000h,027h,000h,0f7h
	defb 025h,0bfh,000h,000h,001h,000h,0b0h,0f0h			; tile 17h
	defb 000h,00ch,00eh,000h,000h,000h,000h,000h
	defb 000h,000h,09eh,0ffh,000h,008h,08bh,064h
	defb 0c0h,0ffh,000h,01eh,0e0h,000h,044h,000h			; tile 18h
	defb 000h,002h,0cah,000h,000h,000h,000h,000h
	defb 000h,000h,03dh,0ffh,000h,051h,001h,0feh
	defb 006h,0afh,000h,000h,047h,000h,034h,0b3h			; tile 19h
	defb 000h,04ch,0feh,000h,000h,073h,000h,000h
	defb 000h,000h,0dfh,0ffh,000h,009h,009h,0d0h
	defb 0f7h,0ffh,0c6h,0ffh,0ffh,060h,033h,0fch			; tile 1Ah
	defb 000h,00ch,073h,000h,003h,000h,000h,000h
	defb 000h,000h,0ffh,0ffh,000h,07fh,0ffh,07fh
	defb 0e3h,0dfh,0c3h,0b9h,0ffh,028h,07eh,0ffh			; tile 1Bh
	defb 000h,001h,01fh,000h,0f1h,000h,000h,000h
	defb 000h,000h,0ffh,0ffh,000h,0fdh,0fdh,0c5h
	defb 015h,0fdh,0c8h,0feh,0ffh,001h,00ch,0ffh			; tile 1Ch
	defb 000h,080h,080h,000h,080h,000h,000h,000h
	defb 000h,000h,0ffh,0ffh,000h,0cbh,0fdh,0f6h
	defb 0ceh,0feh,03ch,070h,0ffh,08fh,08fh,0cfh			; tile 1Dh
	defb 040h,0d0h,051h,000h,000h,000h,000h,000h
	defb 000h,000h,0cdh,0ffh,000h,040h,0dah,0b5h
	defb 0e1h,0e1h,000h,078h,0f8h,080h,006h,07eh			; tile 1Eh
	defb 000h,000h,097h,000h,000h,000h,000h,000h
	defb 000h,000h,08dh,0ffh,000h,095h,0d5h,02ah
	defb 0a0h,0a0h,000h,0f0h,0fdh,005h,046h,03fh			; tile 1Fh
	defb 000h,094h,023h,000h,000h,000h,000h,000h
	defb 000h,000h,0edh,0ffh,000h,040h,080h,069h
	defb 03ah,07bh,040h,060h,0fdh,080h,0c5h,0f8h			; tile 20h
	defb 000h,038h,0c0h,000h,001h,000h,000h,000h
	defb 000h,000h,070h,0ffh,000h,020h,000h,0b5h
	defb 000h,000h,03eh,063h,001h,0f6h,0c8h,00ah			; tile 21h
	defb 0f5h,003h,063h,09ch,006h,000h,0f6h,0c4h
	defb 000h,0efh,008h,000h,0feh,0b1h,004h,0b3h
	defb 00ch,060h,09fh,001h,000h,0d5h,0bbh,000h			; tile 22h
	defb 0ffh,000h,086h,059h,06eh,02ch,0c2h,0c0h
	defb 005h,0fah,002h,0d0h,026h,06eh,000h,0ffh
	defb 024h,024h,05bh,002h,04bh,0b4h,005h,005h			; tile 23h
	defb 0cah,040h,003h,064h,00bh,001h,07eh,005h
	defb 040h,0a5h,001h,026h,0d9h,011h,091h,066h
	defb 0ffh,0d1h,02eh,024h,035h,08ah,07fh,0d2h			; tile 24h
	defb 02dh,00bh,004h,06bh,0e7h,000h,0e7h,02ch
	defb 07ch,083h,057h,08dh,052h,0bdh,0b2h,00dh
	defb 0ffh,096h,069h,03fh,0b3h,04ch,0cbh,0ebh			; tile 25h
	defb 022h,08dh,00dh,0c0h,039h,0d8h,021h,0cfh
	defb 0b4h,04bh,06fh,05dh,0b2h,05fh,0f2h,08dh
	defb 019h,09fh,082h,076h,0f5h,00bh,082h,0ddh			; tile 26h
	defb 076h,00eh,0a7h,079h,0bfh,0e8h,057h,068h
	defb 097h,0feh,0cah,06dh,0b7h,01dh,042h,09dh
	defb 082h,0c7h,008h,008h,03bh,0f4h,0b0h,0ffh			; tile 27h
	defb 003h,04ah,0eah,095h,01dh,085h,07ah,0a0h
	defb 0b3h,05ch,0d9h,0fdh,002h,006h,046h,0b9h
	defb 0c3h,0d3h,02ch,024h,076h,089h,001h,0ach			; tile 28h
	defb 053h,0c9h,0c9h,036h,022h,066h,089h,0e8h
	defb 0ddh,022h,004h,02ch,0d2h,018h,09ah,065h
	defb 066h,066h,010h,000h,040h,08bh,035h,0b3h			; tile 29h
	defb 044h,05ch,051h,0aeh,0cah,010h,0efh,058h
	defb 059h,002h,020h,000h,0fdh,0ach,0a0h,05eh
	defb 083h,000h,0e7h,000h,000h,0d9h,0c6h,088h			; tile 2Ah
	defb 066h,008h,000h,0ffh,035h,080h,03dh,000h
	defb 000h,07eh,0b0h,084h,07bh,000h,000h,02ch
; BB4Ah. Stream for unpack: 139 bytes that expand to 176 bytes at E900h, the 0Bh by 10h cell list unpack_bb4a draws at (40h, 41h). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_bb4a:
	defb 007h,000h			; 7 x 00h
	defb 081h			; copy 1
	defb 043h
	defb 00eh,000h			; 14 x 00h
	defb 083h			; copy 3
	defb 03dh,041h,010h
	defb 003h,000h			; 3 x 00h
	defb 081h			; copy 1
	defb 055h
	defb 007h,000h			; 7 x 00h
	defb 08ah			; copy 10
	defb 01ah,029h,02ch,03ah,05ah,04eh,04fh,050h
	defb 051h,052h
	defb 004h,000h			; 4 x 00h
	defb 08bh			; copy 11
	defb 03ch,01bh,01ch,01dh,049h,01eh,017h,01fh
	defb 045h,020h,003h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 022h,053h,067h,068h,069h,028h,02bh,023h
	defb 046h,021h,001h
	defb 005h,000h			; 5 x 00h
	defb 08bh			; copy 11
	defb 004h,054h,063h,062h,064h,065h,066h,002h
	defb 024h,025h,059h
	defb 004h,000h			; 4 x 00h
	defb 0aeh			; copy 46
	defb 05ch,026h,031h,032h,033h,034h,048h,019h
	defb 015h,016h,047h,027h,05dh,05eh,000h,000h
	defb 02fh,044h,057h,05bh,04ah,030h,02ah,018h
	defb 035h,02dh,02eh,038h,039h,04dh,000h,000h
	defb 005h,04ch,04bh,03eh,03bh,006h,037h,036h
	defb 012h,007h,008h,009h,00ah,00bh
	defb 004h,000h			; 4 x 00h
	defb 088h			; copy 8
	defb 014h,03fh,00ch,042h,00dh,011h,00eh,00fh
	defb 008h,000h			; 8 x 00h
	defb 084h			; copy 4
	defb 013h,000h,000h,040h
	defb 009h,000h			; 9 x 00h
	defb 000h				; end
; BBD5h. 12 by 16 cell codes. grid_bbd5 draws them at (40h, 38h) with grid_copy.
grid_bbd5:
	defb 00bh,00ch,0a0h,017h,0a1h,0a2h,0a3h,0a4h,01dh,01eh,0a8h,00dh,0a9h,0aah,0abh,00eh
	defb 080h,081h,082h,083h,00fh,074h,076h,077h,078h,079h,090h,091h,018h,019h,01ah,01bh
	defb 084h,085h,086h,087h,01ch,097h,098h,099h,09ah,09bh,06ah,06bh,06ch,06dh,06eh,06fh
	defb 010h,069h,072h,073h,025h,02eh,066h,067h,046h,047h,056h,07bh,07ch,07dh,07eh,07fh
	defb 02ah,011h,088h,089h,05ah,048h,049h,04ah,001h,002h,08ah,08bh,08ch,08dh,08eh,08fh
	defb 027h,02bh,02ch,026h,057h,04bh,003h,005h,005h,006h,05bh,05ch,020h,07ah,045h,012h
	defb 013h,070h,021h,028h,058h,068h,04ch,00ah,04dh,04eh,05dh,05eh,02dh,059h,071h,029h
	defb 01fh,093h,094h,095h,096h,04fh,007h,008h,009h,050h,055h,05fh,092h,042h,043h,044h
	defb 014h,09ch,09dh,022h,061h,062h,051h,052h,053h,054h,060h,0a7h,036h,038h,03ah,03bh
	defb 015h,016h,02fh,030h,031h,0a5h,0a6h,023h,032h,033h,034h,035h,037h,039h,024h,03ch
	defb 0ach,0adh,0aeh,0afh,041h,0b0h,03dh,03eh,03fh,040h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h
	defb 0b7h,0b8h,0b9h,0bah,0bbh,075h,063h,064h,065h,09eh,09fh,0bch,0bdh,0beh,0bfh,0c0h
; BC95h. Stream for unpack: 62 bytes that expand to 60 bytes at E900h, the 5 by 0Ch cell list unpack_bc95 draws at (50h, 50h). 00h ends it, below 80h runs (count, value), 80h and above copy that many following bytes.
stream_bc95:
	defb 0bch			; copy 60
	defb 0c2h,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d1h
	defb 0d2h,0d3h,0d4h,0c2h,0c2h,0d5h,0d6h,0d7h
	defb 0d8h,0d9h,0dah,0dbh,0dch,0ddh,0deh,0c2h
	defb 0c2h,0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h
	defb 0e6h,0e7h,0e8h,0c2h,0c2h,0e9h,0eah,0ebh
	defb 0ech,0edh,0edh,0eeh,0efh,0f0h,0f1h,0c2h
	defb 0c1h,0c1h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h
	defb 0c9h,0cah,0cbh,0c1h
	defb 000h				; end
; BCD3h. Cell codes of the 2 by 4 grid bank 0D draws at (70h, 55h).
grid_bcd3:
	defb 005h,001h,01dh,01fh
	defb 006h,002h,01eh,020h
; BCDBh. Cell codes of the 2 by 3 grid bank 0D draws at (74h, 58h).
grid_bcdb:
	defb 001h,016h,007h
	defb 002h,017h,008h
; BCE1h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bce1:
	defb 012h,013h,008h
	defb 00bh,00bh,004h
	defb 018h,019h,00eh
	defb 014h,015h,00ah
	defb 001h,002h,008h
	defb 01ah,01ch,008h
	defb 021h,022h,0ffh			; end
; BCF6h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bcf6:
	defb 014h,015h,00ah
	defb 009h,00ah,008h
	defb 01fh,020h,008h
	defb 001h,002h,008h
	defb 00bh,00ah,00eh
	defb 00ch,00dh,008h
	defb 009h,00ah,008h
	defb 001h,002h,008h
	defb 01ah,01ch,00eh
	defb 007h,008h,0ffh			; end
; BD14h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bd14:
	defb 025h,020h,008h
	defb 018h,019h,008h
	defb 03fh,040h,008h
	defb 009h,00ah,008h
	defb 021h,022h,00eh
	defb 016h,017h,008h
	defb 018h,019h,008h
	defb 01ah,01ch,008h
	defb 007h,008h,008h
	defb 009h,00ah,008h
	defb 016h,017h,0ffh			; end
; BD35h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bd35:
	defb 00eh,00fh,008h
	defb 00bh,00bh,004h
	defb 016h,017h,008h
	defb 007h,008h,00eh
	defb 007h,008h,0ffh			; end
; BD44h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bd44:
	defb 00eh,00fh,008h
	defb 018h,019h,008h
	defb 01ah,01ch,008h
	defb 01ah,01ch,008h
	defb 025h,020h,00eh
	defb 023h,024h,00ah
	defb 00eh,00fh,008h
	defb 00bh,00bh,004h
	defb 01fh,020h,008h
	defb 009h,00ah,0ffh			; end
; BD62h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bd62:
	defb 01ah,01ch,008h
	defb 018h,019h,008h
	defb 025h,020h,00eh
	defb 012h,013h,008h
	defb 025h,020h,008h
	defb 001h,002h,008h
	defb 016h,017h,008h
	defb 003h,004h,008h
	defb 009h,00ah,008h
	defb 00bh,00ah,0ffh			; end
; BD80h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position. No traced table points at this list.
unrefd_bd80:
	defb 00ch,00dh,008h
	defb 018h,019h,008h
	defb 00bh,00ah,008h
	defb 00bh,00bh,004h
	defb 001h,002h,008h
	defb 01fh,020h,008h
	defb 009h,00ah,0ffh			; end
; BD95h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bd95:
	defb 003h,004h,008h
	defb 00bh,00bh,004h
	defb 00ch,00dh,00eh
	defb 003h,004h,008h
	defb 018h,019h,008h
	defb 01dh,01eh,008h
	defb 01dh,01eh,0ffh			; end
; BDAAh. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bdaa:
	defb 014h,015h,00ah
	defb 001h,002h,008h
	defb 01dh,01eh,008h
	defb 01fh,020h,008h
	defb 009h,00ah,008h
	defb 01ah,01ch,00eh
	defb 014h,015h,00ah
	defb 00bh,00bh,004h
	defb 00bh,00ah,008h
	defb 00bh,00ah,008h
	defb 009h,00ah,008h
	defb 01ah,01ch,0ffh			; end
; BDCEh. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bdce:
	defb 016h,017h,008h
	defb 001h,002h,008h
	defb 01fh,020h,008h
	defb 001h,002h,008h
	defb 01dh,01eh,008h
	defb 00eh,00fh,008h
	defb 001h,002h,00eh
	defb 014h,015h,00ah
	defb 001h,002h,008h
	defb 01ah,01ch,008h
	defb 005h,006h,008h
	defb 018h,019h,008h
	defb 021h,022h,008h
	defb 001h,002h,0ffh			; end
; BDF8h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_bdf8:
	defb 009h,00bh,008h
	defb 01ah,01ch,008h
	defb 001h,002h,008h
	defb 016h,017h,008h
	defb 012h,013h,00eh
	defb 025h,020h,008h
	defb 009h,00ah,008h
	defb 001h,002h,008h
	defb 00ch,00dh,008h
	defb 009h,00ah,008h
	defb 01ah,01ch,0ffh			; end
; BE19h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_be19:
	defb 00ch,00dh,008h
	defb 01ah,01ch,008h
	defb 009h,00ah,008h
	defb 025h,020h,00eh
	defb 009h,00bh,008h
	defb 018h,019h,008h
	defb 041h,042h,0ffh			; end
; BE2Eh. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_be2e:
	defb 01ah,01bh,008h
	defb 009h,00ah,008h
	defb 01fh,020h,008h
	defb 018h,019h,008h
	defb 01ah,01ch,008h
	defb 018h,019h,008h
	defb 021h,022h,00ah
	defb 00bh,00bh,004h
	defb 005h,006h,008h
	defb 00eh,00fh,00eh
	defb 014h,015h,00ah
	defb 001h,002h,008h
	defb 007h,008h,008h
	defb 016h,017h,008h
	defb 001h,002h,008h
	defb 01ah,01ch,0ffh			; end
; BE5Eh. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_be5e:
	defb 00ch,00dh,008h
	defb 009h,00ah,008h
	defb 018h,019h,008h
	defb 01ah,01ch,008h
	defb 00ch,00dh,008h
	defb 009h,00ah,00eh
	defb 012h,013h,008h
	defb 009h,00ah,008h
	defb 01dh,01eh,008h
	defb 00bh,00ah,008h
	defb 009h,00ah,008h
	defb 01ah,01ch,0ffh			; end
; BE82h. Glyph list: 3-byte records of two cell codes and a step; the step FFh ends it. slide_type draws one record at a time with grid_36 (a 2 by 1 grid) and adds the step to its X position.
glyphs_be82:
	defb 01dh,01eh,008h
	defb 018h,019h,008h
	defb 00bh,00ah,008h
	defb 00bh,00bh,004h
	defb 007h,008h,00eh
	defb 01dh,01eh,008h
	defb 016h,017h,008h
	defb 001h,002h,008h
	defb 012h,013h,008h
	defb 009h,00ah,0ffh			; end
; BEA0h. Color-set table, 24 words. A tile-list record's second byte indexes it. Each word points at the color nibbles draw_list copies to E800h.
color_sets_bea0:
	defw colors_bed0
	defw colors_bed4
	defw colors_bed8
	defw colors_bedc
	defw colors_bee0
	defw colors_bee4
	defw colors_bee8
	defw colors_beec
	defw colors_bef0
	defw colors_bef4
	defw colors_bef8
	defw colors_befc
	defw colors_bf00
	defw colors_bf04
	defw colors_bf08
	defw colors_bf0c
	defw colors_bf0e
	defw colors_bf12
	defw colors_bf16
	defw colors_bf17
	defw colors_bf19
	defw colors_bf1b
	defw colors_bf1d
	defw colors_bf1f
; BED0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bed0:
	defb 001h,02fh,034h,07ah
; BED4h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bed4:
	defb 007h,0afh,012h,03eh
; BED8h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bed8:
	defb 012h,034h,0adh,0efh
; BEDCh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bedc:
	defb 00dh,0efh,067h,09ah
; BEE0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bee0:
	defb 012h,03fh,049h,0adh
; BEE4h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bee4:
	defb 00ah,0efh,012h,07dh
; BEE8h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bee8:
	defb 001h,023h,04ah,0dfh
; BEECh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_beec:
	defb 001h,023h,046h,07fh
; BEF0h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bef0:
	defb 001h,023h,048h,09fh
; BEF4h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bef4:
	defb 07fh,012h,034h,0adh
; BEF8h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bef8:
	defb 001h,023h,047h,08fh
; BEFCh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_befc:
	defb 012h,034h,069h,0efh
; BF00h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf00:
	defb 014h,056h,09dh,0efh
; BF04h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf04:
	defb 012h,036h,059h,0dfh
; BF08h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf08:
	defb 0bfh,013h,046h,09dh
; BF0Ch. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf0c:
	defb 068h,09ah
; BF0Eh. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf0e:
	defb 034h,068h,012h,09ah
; BF12h. 4 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf12:
	defb 07ah,089h,036h,0bch
; BF16h. 1 byte of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf16:
	defb 07bh
; BF17h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf17:
	defb 034h,069h
; BF19h. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf19:
	defb 046h,089h
; BF1Bh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf1b:
	defb 036h,089h
; BF1Dh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf1d:
	defb 036h,08ah
; BF1Fh. 2 bytes of color nibbles, two per byte (high nibble first): one color per bit pattern of a tile. draw_list copies them to E800h.
colors_bf1f:
	defb 038h,09ah
; BF21h. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_bf21:
	defb 044h,000h,001h			; 4 tiles, 2 bitplanes, cell 0/1
	defw tiles_2bpp_a3b2
	defb 04eh,003h,005h			; 14 tiles, 2 bitplanes, cell 0/5
	defw tiles_2bpp_a3f2
	defb 041h,001h,013h			; 1 tiles, 2 bitplanes, cell 0/19
	defw tiles_2bpp_a4d2
	defb 041h,005h,014h			; 1 tiles, 2 bitplanes, cell 0/20
	defw tiles_2bpp_a4e2
	defb 045h,004h,015h			; 5 tiles, 2 bitplanes, cell 0/21
	defw tiles_2bpp_a4f2
	defb 091h,000h,01ah			; 17 tiles, 3 bitplanes, cell 0/26
	defw tiles_3bpp_a542
	defb 086h,001h,02bh			; 6 tiles, 3 bitplanes, cell 1/11
	defw tiles_3bpp_a6da
	defb 08bh,002h,031h			; 11 tiles, 3 bitplanes, cell 1/17
	defw tiles_3bpp_a76a
	defb 088h,003h,03ch			; 8 tiles, 3 bitplanes, cell 1/28
	defw tiles_3bpp_a872
	defb 086h,004h,044h			; 6 tiles, 3 bitplanes, cell 2/4
	defw tiles_3bpp_a932
	defb 084h,005h,04ah			; 4 tiles, 3 bitplanes, cell 2/10
	defw tiles_3bpp_a9c2
	defb 085h,006h,04eh			; 5 tiles, 3 bitplanes, cell 2/14
	defw tiles_3bpp_aa22
	defb 082h,007h,053h			; 2 tiles, 3 bitplanes, cell 2/19
	defw tiles_3bpp_aa9a
	defb 082h,00ah,055h			; 2 tiles, 3 bitplanes, cell 2/21
	defw tiles_3bpp_aaca
	defb 084h,008h,057h			; 4 tiles, 3 bitplanes, cell 2/23
	defw tiles_3bpp_aafa
	defb 081h,009h,05bh			; 1 tiles, 3 bitplanes, cell 2/27
	defw tiles_3bpp_ab5a
	defb 086h,00ah,05ch			; 6 tiles, 3 bitplanes, cell 2/28
	defw tiles_3bpp_ab72
	defb 081h,00bh,062h			; 1 tiles, 3 bitplanes, cell 3/2
	defw tiles_3bpp_ac02
	defb 081h,00ch,063h			; 1 tiles, 3 bitplanes, cell 3/3
	defw tiles_3bpp_ac1a
	defb 083h,00dh,064h			; 3 tiles, 3 bitplanes, cell 3/4
	defw tiles_3bpp_ac32
	defb 083h,00eh,067h			; 3 tiles, 3 bitplanes, cell 3/7
	defw tiles_3bpp_ac7a
	defb 0ffh
; BF8Bh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_bf8b:
	defb 00ah,011h,001h			; 10 tiles, 1 bitplane, cell 0/1
	defw tiles_1bpp_acc2
	defb 04ch,010h,00bh			; 12 tiles, 2 bitplanes, cell 0/11
	defw tiles_2bpp_ad12
	defb 041h,013h,017h			; 1 tiles, 2 bitplanes, cell 0/23
	defw tiles_2bpp_add2
	defb 044h,00dh,018h			; 4 tiles, 2 bitplanes, cell 0/24
	defw tiles_2bpp_ade2
	defb 044h,014h,01ch			; 4 tiles, 2 bitplanes, cell 0/28
	defw tiles_2bpp_ae22
	defb 04eh,015h,020h			; 14 tiles, 2 bitplanes, cell 1/0
	defw tiles_2bpp_ae62
	defb 058h,016h,02eh			; 24 tiles, 2 bitplanes, cell 1/14
	defw tiles_2bpp_af42
	defb 050h,011h,046h			; 16 tiles, 2 bitplanes, cell 2/6
	defw tiles_2bpp_b0c2
	defb 041h,017h,056h			; 1 tiles, 2 bitplanes, cell 2/22
	defw tiles_2bpp_b1c2
	defb 04fh,00fh,057h			; 15 tiles, 2 bitplanes, cell 2/23
	defw tiles_2bpp_b1d2
	defb 083h,011h,066h			; 3 tiles, 3 bitplanes, cell 3/6
	defw tiles_3bpp_b2c2
	defb 0adh,010h,069h			; 45 tiles, 3 bitplanes, cell 3/9
	defw tiles_3bpp_b30a
	defb 0abh,010h,096h			; 43 tiles, 3 bitplanes, cell 4/22
	defw tiles_3bpp_b742
	defb 0ffh
; BFCDh. Tile list: 5-byte records (flags and tile count, color-set index, cell, tile pointer), FFh ends it. draw_list draws them.
tile_list_bfcd:
	defb 002h,00eh,0c1h			; 2 tiles, 1 bitplane, cell 6/1
	defw tiles_1bpp_a000
	defb 009h,012h,0c3h			; 9 tiles, 1 bitplane, cell 6/3
	defw tiles_1bpp_a010
	defb 026h,009h,0cch			; 38 tiles, 1 bitplane, cell 6/12
	defw tiles_1bpp_a058
	defb 0ffh
; BFDDh. Bank tail: the end of bank 39h, where these bytes are live (game-notes "Bank tails").
tail_bfdd:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,022h,022h,021h,01fh,0ffh,0f1h,000h
	defb 0f1h,0f0h,000h,000h,000h,000h,000h,000h,001h,014h,0f1h,010h,000h,000h,000h,000h
	defb 000h,000h,000h
