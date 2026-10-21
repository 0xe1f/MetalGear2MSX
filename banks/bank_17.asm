; Bank 17h at A000h. song_banks maps it for song ids 7Ah, A4h, and A7h to A9h.

; A000h. Song 7Ah, PSG A stream.
song_7a_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,005h                 ; tempo
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 091h,060h,060h,091h,060h,060h,060h,060h
	defb 070h,080h
	defb 0fbh,020h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 071h,0a1h,0a1h,023h,071h
	defb 0d1h                      ; octave
	defb 060h,070h,080h,090h,091h,060h,060h,060h
	defb 060h,070h,080h
	defb 0fbh,002h                 ; repeat
	defb 0d0h                      ; octave
	defb 071h,0a1h,0a1h,023h,071h
	defb 0d1h                      ; octave
	defb 060h,070h,080h,090h,091h,060h,060h,060h
	defb 060h,070h,080h
	defb 0d0h                      ; octave
	defb 071h,0a1h,0a1h,023h,071h
	defb 0d1h                      ; octave
	defb 060h,070h,080h,090h
	defb 0d0h                      ; octave
	defb 070h,070h,0a0h,0a0h
	defb 0d1h                      ; octave
	defb 060h,070h,080h,090h
	defb 0fdh                      ; jump
	defw song_7a_psg_a
; A051h. Song 7Ah, PSG B stream.
song_7a_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,005h                 ; tempo
	defb 0c2h
	defb 0e9h,00ah                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 002h,030h,085h,0a1h,0b2h,070h
	defb 0d1h                      ; octave
	defb 025h,051h,032h,000h,082h,030h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h,030h,000h,025h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 073h
	defb 0e9h,00ah                 ; tempo
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0eah,007h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d3h                      ; octave
	defb 002h,030h,081h,080h,000h,030h,080h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 080h,0b2h,070h
	defb 0d2h                      ; octave
	defb 022h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 070h,020h
	defb 0e9h,001h                 ; tempo
	defb 036h,025h,006h
	defb 0e9h,00ah                 ; tempo
	defb 081h
	defb 0e9h,001h                 ; tempo
	defb 036h,025h,006h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 086h,035h,006h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 031h
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0a5h,056h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 051h
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0b5h,076h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 051h
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0b5h,076h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 071h
	defb 0e9h,005h                 ; tempo
	defb 0e9h,00ah                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 002h,030h,085h,0a1h,0b2h,070h
	defb 0d1h                      ; octave
	defb 025h,051h,032h,000h,082h,030h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h,030h,000h,025h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 073h
	defb 0e9h,00ah                 ; tempo
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0eah,007h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d3h                      ; octave
	defb 002h,030h,081h,080h,000h,030h,080h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 080h,0b2h,070h
	defb 0d2h                      ; octave
	defb 022h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 070h,020h
	defb 0e9h,001h                 ; tempo
	defb 036h,025h,006h
	defb 0e9h,00ah                 ; tempo
	defb 081h
	defb 0e9h,001h                 ; tempo
	defb 036h,025h,006h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 086h,035h,006h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 031h
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0a5h,056h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 051h
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0b5h,076h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 051h,020h,030h
	defb 0e9h,005h                 ; tempo
	defb 050h
	defb 0e9h,005h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,051h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 001h,001h,001h
	defb 0d5h                      ; octave
	defb 073h,071h,071h,071h,071h,071h,071h,071h
	defb 0d4h                      ; octave
	defb 001h,001h,001h,023h,021h,021h,021h,021h
	defb 021h,021h,021h
	defb 0e9h,005h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,051h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 001h,001h,001h
	defb 0d5h                      ; octave
	defb 073h,071h,071h,071h,071h,071h,071h,071h
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 0b1h,0a1h,073h,071h,071h,071h,071h,071h
	defb 071h,071h
	defb 0fdh                      ; jump
	defw song_7a_psg_b
; A19Fh. Song 7Ah, SCC 2 stream.
song_7a_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,005h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0f8h,051h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,02bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 037h,037h,037h,037h,037h,037h,037h,037h
	defb 037h,037h,037h,037h
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,02bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 037h,037h,037h,037h,037h,037h,037h,037h
	defb 037h,037h,037h,037h
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,02bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 037h,037h,037h,037h,037h,037h,037h,037h
	defb 037h,037h,037h,037h
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,02bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 037h,037h,037h,037h,037h,037h,037h,037h
	defb 037h,037h,037h,037h
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 071h,071h,071h,0b3h,0b1h
	defb 0d6h,001h,001h            ; slide_up
	defb 0f8h,011h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,00ah,027h,004h       ; adsr
	defb 0d1h                      ; octave
	defb 070h,0b0h
	defb 0d0h                      ; octave
	defb 030h,050h,070h,030h
	defb 0d1h                      ; octave
	defb 0b0h,070h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 0b0h,070h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d6h,010h,001h            ; slide_up
	defb 0d6h,010h,001h            ; slide_up
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0d2h                      ; octave
	defb 071h,071h,071h
	defb 0d1h                      ; octave
	defb 023h,021h
	defb 0f8h,011h                 ; wave
	defb 0ebh,009h,027h,004h       ; adsr
	defb 0eah,00ah                 ; volume
	defb 0d6h,001h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 020h,040h,060h,070h,090h,060h,020h,090h
	defb 0d0h                      ; octave
	defb 000h,020h
	defb 0d1h                      ; octave
	defb 090h,020h
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 071h,071h,071h,0b3h,0b1h
	defb 0d6h,001h,001h            ; slide_up
	defb 0f8h,011h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,00ah,027h,004h       ; adsr
	defb 0d1h                      ; octave
	defb 070h,0b0h
	defb 0d0h                      ; octave
	defb 030h,050h,070h,030h
	defb 0d1h                      ; octave
	defb 0b0h,070h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 0b0h,070h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d6h,010h,001h            ; slide_up
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0d2h                      ; octave
	defb 071h,071h,071h
	defb 0d1h                      ; octave
	defb 023h,021h
	defb 0d6h,001h,001h            ; slide_up
	defb 0f8h,011h                 ; wave
	defb 0ebh,009h,027h,004h       ; adsr
	defb 0eah,00ah                 ; volume
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h,050h,030h,020h,030h,050h
	defb 070h,090h,0b0h
	defb 0fdh                      ; jump
	defw song_7a_scc_2
; A2BCh. Song 7Ah, SCC 3 stream.
song_7a_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,005h                 ; tempo
	defb 0f8h,023h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 001h,001h,001h
	defb 0fbh,004h                 ; repeat
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 071h,071h,071h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 081h,081h,081h
	defb 0fbh,004h                 ; repeat
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0b1h,0b1h
	defb 0b1h,0b1h,0b1h,0b1h
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 001h,001h,001h
	defb 0fbh,004h                 ; repeat
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 071h,071h,071h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 081h,081h,081h
	defb 0fbh,004h                 ; repeat
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0b1h,0b1h
	defb 0b1h,0b1h,0b1h,0b1h
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 001h,001h,001h
	defb 0fbh,004h                 ; repeat
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 071h,071h,071h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 081h,081h,081h
	defb 0fbh,004h                 ; repeat
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0b1h,0b1h
	defb 0b1h,0b1h,0b1h,0b1h
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 001h,001h,001h
	defb 0fbh,004h                 ; repeat
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 071h,071h,071h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 081h,081h,081h
	defb 0fbh,004h                 ; repeat
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0b1h,0b1h
	defb 0b1h,0b1h,0b1h,0b1h
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 001h,001h,001h
	defb 0d5h                      ; octave
	defb 073h,071h,071h,071h,071h,071h,071h,071h
	defb 0d4h                      ; octave
	defb 001h,001h,001h,023h,021h,021h,021h,021h
	defb 021h,021h,021h
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 001h,001h,001h
	defb 0d5h                      ; octave
	defb 073h,071h,071h,071h,071h,071h,071h,071h
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 0b1h,0a1h,073h,071h,071h,071h,071h,071h
	defb 071h,071h
	defb 0fdh                      ; jump
	defw song_7a_scc_3
; A3A8h. Song 7Ah, SCC 4 stream.
song_7a_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ah                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 002h,030h,085h,0a1h,0b2h,070h
	defb 0d1h                      ; octave
	defb 025h,051h,032h,000h,082h,030h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h,030h,000h,025h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 073h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,012h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0eah,00dh                 ; volume
	defb 0d3h                      ; octave
	defb 002h,030h,081h,080h,000h,030h,080h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 080h,0b2h,070h
	defb 0d2h                      ; octave
	defb 022h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 070h,020h
	defb 0e9h,001h                 ; tempo
	defb 036h,025h,006h
	defb 0e9h,00ah                 ; tempo
	defb 081h
	defb 0e9h,001h                 ; tempo
	defb 036h,025h,006h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 086h,035h,006h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 031h
	defb 0eah,00ch                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0a5h,056h
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0d1h                      ; octave
	defb 051h
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0b5h,076h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 051h
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0b5h,076h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 071h
	defb 0e9h,00ah                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 002h,030h,085h,0a1h,0b2h,070h
	defb 0d1h                      ; octave
	defb 025h,051h,032h,000h,082h,030h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h,030h,000h,025h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 073h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,012h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0eah,00dh                 ; volume
	defb 0d3h                      ; octave
	defb 002h,030h,081h,080h,000h,030h,080h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 080h,0b2h,070h
	defb 0d2h                      ; octave
	defb 022h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 070h,020h
	defb 0e9h,001h                 ; tempo
	defb 036h,025h,006h
	defb 0e9h,00ah                 ; tempo
	defb 081h
	defb 0e9h,001h                 ; tempo
	defb 036h,025h,006h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 086h,035h,006h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 031h
	defb 0eah,00ch                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0a5h,056h
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0d1h                      ; octave
	defb 051h
	defb 0e9h,001h                 ; tempo
	defb 026h
	defb 0d2h                      ; octave
	defb 0b5h,076h
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 051h,020h,030h,050h,070h
	defb 0e9h,005h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d0h                      ; octave
	defb 001h
	defb 0d1h                      ; octave
	defb 031h,031h,073h,071h
	defb 0eah,003h                 ; volume
	defb 070h
	defb 0eah,002h                 ; volume
	defb 070h
	defb 0f8h,012h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0d2h                      ; octave
	defb 071h,051h,0b1h,073h
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0d1h                      ; octave
	defb 031h,031h,031h,093h,091h
	defb 0eah,003h                 ; volume
	defb 090h
	defb 0eah,002h                 ; volume
	defb 090h
	defb 0f8h,012h                 ; wave
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0eah,00ah                 ; volume
	defb 0d2h                      ; octave
	defb 091h,061h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 093h
	defb 0e9h,005h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 031h,031h,031h,073h,071h
	defb 0eah,003h                 ; volume
	defb 070h
	defb 0eah,002h                 ; volume
	defb 070h
	defb 0f8h,012h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0d2h                      ; octave
	defb 071h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 056h,0b5h
	defb 0d1h                      ; octave
	defb 026h
	defb 0e9h,005h                 ; tempo
	defb 033h
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0d1h                      ; octave
	defb 031h,031h,031h,0b3h,0b1h
	defb 0f8h,012h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0d2h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 076h,0b5h
	defb 0d1h                      ; octave
	defb 036h
	defb 0e9h,005h                 ; tempo
	defb 052h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 073h
	defb 0fdh                      ; jump
	defw song_7a_scc_4
; A57Ah. Song 7Ah, SCC 5 stream.
song_7a_scc_5:
	defb 0e9h,005h                 ; tempo
	defb 0f0h,000h                 ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0ebh,00ah,03bh,003h       ; adsr
	defb 0d6h,001h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 030h,020h,030h,020h,000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 030h,020h,030h,020h,000h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h
	defb 0fbh,003h                 ; repeat
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,020h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,002h                 ; repeat
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,03bh,003h       ; adsr
	defb 0d6h,001h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 030h,020h,030h,020h,000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 030h,020h,030h,020h,000h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h
	defb 0fbh,003h                 ; repeat
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,020h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,050h,070h,090h,0b0h
	defb 0eah,005h                 ; volume
	defb 0ebh,00ah,03bh,003h       ; adsr
	defb 0d6h,001h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 030h,020h,030h,020h,000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 030h,020h,030h,020h,000h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h
	defb 0fbh,003h                 ; repeat
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,020h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,002h                 ; repeat
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,03bh,003h       ; adsr
	defb 0d6h,001h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 030h,020h,030h,020h,000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 030h,020h,030h,020h,000h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h
	defb 0fbh,003h                 ; repeat
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,020h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 050h,030h,050h,030h,050h,070h,090h,0b0h
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 001h,001h,001h,033h,031h
	defb 0eah,003h                 ; volume
	defb 030h
	defb 0eah,002h                 ; volume
	defb 030h
	defb 0eeh,081h                 ; detune
	defb 0c0h
	defb 0eah,006h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0d2h                      ; octave
	defb 0c1h,071h,051h,0b1h,070h
	defb 0efh                      ; detune_off
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0d1h                      ; octave
	defb 001h,001h,001h,063h,061h
	defb 0eah,003h                 ; volume
	defb 060h
	defb 0eah,002h                 ; volume
	defb 060h,0c2h
	defb 0eeh,081h                 ; detune
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0eah,006h                 ; volume
	defb 0d2h                      ; octave
	defb 091h,061h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 090h
	defb 0efh                      ; detune_off
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 001h,001h,001h,033h,031h
	defb 0eah,003h                 ; volume
	defb 030h
	defb 0eah,002h                 ; volume
	defb 030h
	defb 0eeh,081h                 ; detune
	defb 0c0h
	defb 0eah,005h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0d2h                      ; octave
	defb 0c1h,071h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 056h,0b5h
	defb 0d1h                      ; octave
	defb 026h
	defb 0e9h,005h                 ; tempo
	defb 030h
	defb 0efh                      ; detune_off
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,003h       ; adsr
	defb 0d1h                      ; octave
	defb 001h,001h,001h,073h,071h
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0eah,005h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0d2h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 076h,0b5h
	defb 0d1h                      ; octave
	defb 036h
	defb 0e9h,005h                 ; tempo
	defb 052h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 070h
	defb 0fdh                      ; jump
	defw song_7a_scc_5
; A77Ah. Song A4h, PSG A stream.
song_a4_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,00ah                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 070h,0a0h,0a0h,0a0h,0a0h,0a0h,070h,0a0h
	defb 070h,0a0h,070h,0a0h
	defb 0fbh,003h                 ; repeat
	defb 070h,0a0h,0a0h,0a0h,0a0h,0a0h,070h,0a0h
	defb 070h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 061h,062h,064h,074h,074h,084h,074h
	defb 0e9h,00ah                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 070h,0a0h,0a0h,0a0h,0a0h,0a0h,070h,0a0h
	defb 070h,0a0h,070h,0a0h
	defb 0fbh,003h                 ; repeat
	defb 070h,0a0h,0a0h,0a0h,0a0h,0a0h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 094h,084h,074h,064h,094h,084h,074h,084h
	defb 062h,063h,072h,072h,083h,092h
	defb 0e9h,001h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 081h,097h,079h,079h,099h,079h,079h,081h
	defb 097h
	defb 0d0h                      ; octave
	defb 0a9h,0a9h,079h,0a9h,0a9h
	defb 0fbh,008h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 081h,097h,079h,079h,099h,079h,079h,081h
	defb 097h
	defb 0d0h                      ; octave
	defb 0a9h,0a9h,079h,0a9h,0a9h
	defb 0fbh,003h                 ; repeat
	defb 0d1h                      ; octave
	defb 099h,099h,099h,099h,099h,099h,099h,099h
	defb 099h
	defb 0e9h,00ah                 ; tempo
	defb 092h
	defb 0e9h,001h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 081h,097h,079h,079h,099h,079h,079h,081h
	defb 097h
	defb 0d0h                      ; octave
	defb 0a9h,0a9h,079h,0a9h,0a9h
	defb 0fbh,003h                 ; repeat
	defb 0d1h                      ; octave
	defb 0e9h,00ah                 ; tempo
	defb 090h,090h,090h,090h,090h,090h,090h,090h
	defb 090h,090h
	defb 0e9h,001h                 ; tempo
	defb 074h,074h
	defb 0e9h,00ah                 ; tempo
	defb 0d0h                      ; octave
	defb 0a0h
	defb 0f5h                      ; mark
	defb 0e9h,00ah                 ; tempo
	defb 0d1h                      ; octave
	defb 072h,060h,060h,060h,072h,060h,060h,060h
	defb 072h,060h,060h,060h
	defb 0e9h,001h                 ; tempo
	defb 061h,067h,069h,079h,089h,099h,099h
	defb 0e9h,00ah                 ; tempo
	defb 072h,060h,060h,060h,072h,060h,060h,060h
	defb 072h,060h,060h,061h
	defb 0d0h                      ; octave
	defb 071h,070h,0a1h
	defb 0d1h                      ; octave
	defb 092h,080h,080h,080h,092h,080h,080h,080h
	defb 092h,080h,080h,080h
	defb 0e9h,001h                 ; tempo
	defb 071h,087h,069h,069h,079h,079h,089h
	defb 0e9h,00ah                 ; tempo
	defb 092h,080h,080h,080h,092h,080h,080h,080h
	defb 092h,080h,080h,080h
	defb 0e9h,001h                 ; tempo
	defb 064h,064h,074h,074h,084h,084h
	defb 0e9h,00ah                 ; tempo
	defb 090h,090h,090h
; A887h. Loop or jump target in song A4h.
song_a4_loop_1:
	defb 0f5h                      ; mark
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 071h,087h,089h,089h,099h,089h,089h,071h
	defb 0d0h                      ; octave
	defb 077h,0a9h,079h,0a9h,079h,0a9h
	defb 0fbh,007h                 ; repeat
	defb 0d1h                      ; octave
	defb 071h,087h,089h,089h
	defb 0d0h                      ; octave
	defb 0a9h,079h,0a9h
	defb 0d1h                      ; octave
	defb 061h,062h,064h,074h,074h,084h,094h,094h
	defb 094h,094h,094h,094h,094h
	defb 0fdh                      ; jump
	defw song_a4_loop_1
; A8B6h. Song A4h, PSG B stream.
song_a4_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 090h,090h,090h,090h,090h,090h,091h,091h
	defb 091h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 070h,070h,070h,070h,070h,070h,071h,071h
	defb 071h
	defb 0fbh,002h                 ; repeat
	defb 0d8h                      ; slide_off
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 090h,090h,090h,090h,090h,090h,091h,091h
	defb 091h
	defb 0fbh,002h                 ; repeat
	defb 070h,070h,070h,070h,070h,070h,071h,071h
	defb 071h,070h,070h,070h,070h,070h,070h,072h
	defb 040h,060h,070h
	defb 0d8h                      ; slide_off
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 092h,090h,090h,090h,092h,090h,090h,090h
	defb 092h,090h,090h,090h,0b1h,091h,071h,092h
	defb 090h,090h,090h,092h,090h,090h,090h,072h
	defb 070h,070h,070h,072h,060h,080h,090h,0b2h
	defb 0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 0b0h,0b0h,0b0h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 0b1h,091h,0b2h,0b0h,0b0h,0b0h,0b2h,0b0h
	defb 0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,020h,040h
	defb 060h,080h,0b0h
	defb 0d4h                      ; octave
	defb 010h
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0d5h                      ; octave
	defb 092h,090h,090h,090h,092h,090h,090h,090h
	defb 092h,090h,090h,090h,090h,040h,060h,070h
	defb 090h,070h,092h,090h,090h,090h,092h,090h
	defb 090h,090h,092h,090h,090h,090h,090h,020h
	defb 040h,060h,070h,090h,0b2h,0b0h,0b0h,0b0h
	defb 0b2h,0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h
	defb 0b0h,060h,080h,090h,0b0h,090h,0b2h,0b0h
	defb 0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h,0b0h
	defb 0b0h,0b0h,0b0h,040h,060h,0b2h
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0d8h                      ; slide_off
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,087h,03bh,0d1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d5h                      ; octave
	defb 09bh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 09bh
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,087h,01bh,0d1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0bbh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0b5h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 060h,040h,020h
	defb 0d5h                      ; octave
	defb 0b0h,090h,060h,092h,090h,090h,090h,092h
	defb 090h,090h,090h,092h,090h,090h,090h,092h
	defb 090h,090h,090h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 060h,0b0h
	defb 0d3h                      ; octave
	defb 020h
; AA07h. Loop or jump target in song A4h.
song_a4_loop_2:
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 0b2h,0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h
	defb 0fbh,008h                 ; repeat
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 012h,010h,010h,010h,012h,010h,010h,010h
	defb 0fbh,008h                 ; repeat
	defb 0fdh                      ; jump
	defw song_a4_loop_2
; AA42h. Song A4h, PSG C stream.
song_a4_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 090h,090h,090h,090h,090h,090h,091h,091h
	defb 091h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 070h,070h,070h,070h,070h,070h,071h,071h
	defb 071h
	defb 0fbh,002h                 ; repeat
	defb 0d8h                      ; slide_off
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 090h,090h,090h,090h,090h,090h,091h,091h
	defb 091h
	defb 0fbh,002h                 ; repeat
	defb 070h,070h,070h,070h,070h,070h,071h,071h
	defb 071h,070h,070h,070h,070h,070h,070h,072h
	defb 040h,060h,070h
	defb 0d8h                      ; slide_off
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0d4h                      ; octave
	defb 0f5h                      ; mark
	defb 092h,090h,090h,090h,092h,090h,090h,090h
	defb 092h,090h,090h,090h,0b1h,091h,071h,092h
	defb 090h,090h,090h,092h,090h,090h,090h,072h
	defb 070h,070h,070h,072h,060h,080h,090h,0b2h
	defb 0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 0b0h,0b0h,0b0h
	defb 0d3h                      ; octave
	defb 011h
	defb 0d4h                      ; octave
	defb 0b1h,091h,0b2h,0b0h,0b0h,0b0h,0b2h,0b0h
	defb 0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,020h,040h
	defb 060h,080h,0b0h
	defb 0d3h                      ; octave
	defb 010h
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0d4h                      ; octave
	defb 092h,090h,090h,090h,092h,090h,090h,090h
	defb 092h,090h,090h,090h,090h,040h,060h,070h
	defb 090h,070h,092h,090h,090h,090h,092h,090h
	defb 090h,090h,092h,090h,090h,090h,090h,020h
	defb 040h,060h,070h,090h,0b2h,0b0h,0b0h,0b0h
	defb 0b2h,0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h
	defb 0b0h,060h,080h,090h,0b0h,090h,0b2h,0b0h
	defb 0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h,0b0h
	defb 0b0h,0b0h,0b0h,040h,060h,0b2h
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0d8h                      ; slide_off
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,087h,03bh,0d1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d4h                      ; octave
	defb 09bh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 09bh
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,087h,01bh,0d1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0bbh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0b5h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 060h,040h,020h
	defb 0d4h                      ; octave
	defb 0b0h,090h,060h,092h,090h,090h,090h,092h
	defb 090h,090h,090h,092h,090h,090h,090h,092h
	defb 090h,090h,090h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 060h,0b0h
	defb 0d3h                      ; octave
	defb 020h
; AB93h. Loop or jump target in song A4h.
song_a4_loop_3:
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,061h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0d4h                      ; octave
	defb 0b2h,0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h
	defb 0d3h                      ; octave
	defb 012h,010h,010h,010h,012h,010h,010h,010h
	defb 022h,020h,020h,020h,022h,020h,020h,020h
	defb 042h,040h,040h,040h,060h,040h,020h
	defb 0d4h                      ; octave
	defb 060h,0b0h
	defb 0d3h                      ; octave
	defb 020h
	defb 0d4h                      ; octave
	defb 0b2h,0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h
	defb 0d3h                      ; octave
	defb 012h,010h,010h,010h,012h,010h,010h,010h
	defb 022h,020h,020h,020h,022h,020h,020h,020h
	defb 042h,040h,040h,040h,060h,040h,020h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,040h
	defb 0e9h,00ah                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,061h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 012h,010h,010h,010h,012h,010h,010h,010h
	defb 032h,030h,030h,030h,032h,030h,030h,030h
	defb 042h,040h,040h,040h,042h,040h,040h,040h
	defb 062h,060h,060h,060h,080h,060h,040h
	defb 0d4h                      ; octave
	defb 080h
	defb 0d3h                      ; octave
	defb 010h,040h,012h,010h,010h,010h,012h,010h
	defb 010h,010h,032h,030h,030h,030h,032h,030h
	defb 030h,030h,042h,040h,040h,040h,042h,040h
	defb 040h,040h,062h,060h,060h,060h,080h,060h
	defb 040h
	defb 0d4h                      ; octave
	defb 060h,0b0h
	defb 0d3h                      ; octave
	defb 020h
	defb 0fdh                      ; jump
	defw song_a4_loop_3
; AC42h. Song A4h, SCC 1 stream.
song_a4_scc_1:
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,046h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 090h,090h,090h,090h,090h,090h,091h,091h
	defb 091h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 070h,070h,070h,070h,070h,070h,071h,071h
	defb 071h
	defb 0fbh,002h                 ; repeat
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,046h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 090h,090h,090h,090h,090h,090h,091h,091h
	defb 091h
	defb 0fbh,002h                 ; repeat
	defb 070h,070h,070h,070h,070h,070h,071h,071h
	defb 071h,070h,070h,070h,070h,070h,070h,072h
	defb 040h,060h,070h
	defb 0d8h                      ; slide_off
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,019h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 092h,090h,090h,090h,092h,090h,090h,090h
	defb 092h,090h,090h,090h,0b1h,091h,071h,092h
	defb 090h,090h,090h,092h,090h,090h,090h,072h
	defb 070h,070h,070h,072h,060h,080h,090h,0b2h
	defb 0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 0b0h,0b0h,0b0h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 0b1h,091h,0b2h,0b0h,0b0h,0b0h,0b2h,0b0h
	defb 0b0h,0b0h,0b2h,050h,0b0h,0b0h,020h,040h
	defb 060h,080h,0b0h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d8h                      ; slide_off
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,054h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0d5h                      ; octave
	defb 092h,090h,090h,090h,092h,090h,090h,090h
	defb 092h,090h,090h,090h,090h,040h,060h,070h
	defb 090h,070h,092h,090h,090h,090h,092h,090h
	defb 090h,090h,092h,090h,090h,090h,090h,020h
	defb 040h,060h,070h,090h,0b2h,0b0h,0b0h,0b0h
	defb 0b2h,0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h
	defb 0b0h,060h,080h,090h,0b0h,090h,0b2h,0b0h
	defb 0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h,0b0h
	defb 0b0h,0b0h,0b0h,040h,060h,0b2h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,050h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0d8h                      ; slide_off
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,087h,03bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d5h                      ; octave
	defb 09bh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 09bh
	defb 0eah,00ch                 ; volume
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,087h,03bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0bbh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0b5h
	defb 0f8h,023h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 060h,040h,020h
	defb 0d5h                      ; octave
	defb 0b0h,090h,060h,092h,090h,090h,090h,092h
	defb 090h,090h,090h,092h,090h,090h,090h,092h
	defb 090h,090h,090h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h,0b2h
	defb 060h,0b0h
	defb 0d4h                      ; octave
	defb 020h
; AD9Fh. Loop or jump target in song A4h.
song_a4_loop_4:
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,02bh,051h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0b2h,0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h
	defb 0d4h                      ; octave
	defb 012h,010h,010h,010h,012h,010h,010h,010h
	defb 022h,020h,020h,020h,022h,020h,020h,020h
	defb 042h,040h,040h,040h,060h,040h,020h
	defb 0d5h                      ; octave
	defb 060h,0b0h
	defb 0d4h                      ; octave
	defb 020h
	defb 0d5h                      ; octave
	defb 0b2h,0b0h,0b0h,0b0h,0b2h,0b0h,0b0h,0b0h
	defb 0d4h                      ; octave
	defb 012h,010h,010h,010h,012h,010h,010h,010h
	defb 022h,020h,020h,020h,022h,020h,020h,020h
	defb 042h,040h,040h,040h,060h,040h,020h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 010h,040h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,02bh,051h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 012h,010h,010h,010h,012h,010h,010h,010h
	defb 032h,030h,030h,030h,032h,030h,030h,030h
	defb 042h,040h,040h,040h,042h,040h,040h,040h
	defb 062h,060h,060h,060h,080h,060h,040h
	defb 0d5h                      ; octave
	defb 080h
	defb 0d4h                      ; octave
	defb 010h,040h,012h,010h,010h,010h,012h,010h
	defb 010h,010h,032h,030h,030h,030h,032h,030h
	defb 030h,030h,042h,040h,040h,040h,042h,040h
	defb 040h,040h,062h,060h,060h,060h,080h,060h
	defb 040h
	defb 0d5h                      ; octave
	defb 060h,0b0h
	defb 0d4h                      ; octave
	defb 020h
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_a4_loop_4
; AE53h. Song A4h, SCC 2 stream.
song_a4_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,00dh                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,007h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 095h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 090h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 095h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 075h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 070h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 075h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 070h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d3h                      ; octave
	defb 070h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,00dh                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,007h,03bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 095h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 090h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 095h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 075h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 070h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 075h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 070h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 070h
	defb 0eah,008h                 ; volume
	defb 0d3h                      ; octave
	defb 040h,060h,070h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,00dh                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,012h,01bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d4h                      ; octave
	defb 09bh
	defb 0d3h                      ; octave
	defb 005h
	defb 0d4h                      ; octave
	defb 0b1h,091h,071h,09bh,078h,060h,080h,090h
	defb 0bbh
	defb 0d3h                      ; octave
	defb 025h,011h
	defb 0d4h                      ; octave
	defb 0b1h,091h,0bbh
	defb 0f0h,002h,074h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0bbh
	defb 0e9h,00ah                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,03bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d3h                      ; octave
	defb 092h,0b1h
	defb 0d2h                      ; octave
	defb 006h,002h,021h,046h
	defb 0d3h                      ; octave
	defb 092h,0b1h
	defb 0d2h                      ; octave
	defb 006h,002h,022h,040h,020h,000h,062h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 011h,026h,022h,041h,066h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 011h,026h,022h,042h,060h,040h,020h,062h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,054h                 ; wave
	defb 0eah,005h                 ; volume
	defb 0edh,051h                 ; adsr_attack
	defb 0ebh,087h,03bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d3h                      ; octave
	defb 00bh,04bh,02bh,06bh
	defb 0f8h,014h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0edh,071h                 ; adsr_attack
	defb 0d1h                      ; octave
	defb 00bh
	defb 0edh,051h                 ; adsr_attack
	defb 0ebh,087h,03bh,091h       ; adsr
	defb 04bh,02bh,06bh
; AF90h. Loop or jump target in song A4h.
song_a4_loop_5:
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,012h                 ; wave
	defb 0eeh,001h                 ; detune
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,020h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 062h,060h,060h,060h,062h,060h,060h,060h
	defb 0fbh,008h                 ; repeat
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,020h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 082h,080h,080h,080h,082h,080h,080h,080h
	defb 0fbh,008h                 ; repeat
	defb 0fdh                      ; jump
	defw song_a4_loop_5
; AFD1h. Song A4h, SCC 3 stream.
song_a4_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,00dh                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,007h,03bh,071h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 045h
	defb 0eah,008h                 ; volume
	defb 090h,040h,090h,040h,090h,040h
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 045h
	defb 0eah,008h                 ; volume
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 025h
	defb 0eah,008h                 ; volume
	defb 0d3h                      ; octave
	defb 070h,020h,070h,020h,070h,020h
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 025h
	defb 0eah,008h                 ; volume
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 020h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,00dh                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,007h,03bh,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 045h
	defb 0eah,008h                 ; volume
	defb 090h,040h,090h,040h,090h,040h
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 045h
	defb 0eah,008h                 ; volume
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 025h
	defb 0eah,008h                 ; volume
	defb 0d3h                      ; octave
	defb 070h,020h,070h,020h,070h,020h
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 025h
	defb 0eah,008h                 ; volume
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 020h
	defb 0eah,009h                 ; volume
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0d3h                      ; octave
	defb 010h,020h
	defb 0e9h,00ah                 ; tempo
	defb 0f4h,00dh,025h,025h       ; wave_seq
	defb 025h
	defb 0eah,008h                 ; volume
	defb 0ebh,012h,01bh,091h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 04bh,075h,061h,041h,021h,04bh,028h,010h
	defb 030h,040h,06bh,095h,081h,061h,041h,06bh
	defb 0f0h,002h,074h            ; pitch_env
	defb 06bh
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0eah,005h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,01bh,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d3h                      ; octave
	defb 092h,0b1h
	defb 0d2h                      ; octave
	defb 006h,002h,021h,046h
	defb 0d3h                      ; octave
	defb 092h,0b1h
	defb 0d2h                      ; octave
	defb 006h,002h,022h,040h,020h,000h,062h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 011h,026h,022h,041h,066h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 011h,026h,022h,042h,060h,040h,020h
	defb 0f8h,002h                 ; wave
	defb 0eah,004h                 ; volume
	defb 062h
	defb 0e9h,00ah                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0f8h,054h                 ; wave
	defb 0eah,003h                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,01bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d3h                      ; octave
	defb 00bh,04bh,02bh,06bh
	defb 0eah,004h                 ; volume
	defb 0f8h,014h                 ; wave
	defb 0d1h                      ; octave
	defb 00bh,04bh,02bh,069h
; B0F8h. Loop or jump target in song A4h.
song_a4_loop_6:
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,00bh,02bh,011h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 040h
	defb 0fbh,010h                 ; repeat
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,00bh,02bh,011h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 060h
	defb 0fbh,010h                 ; repeat
	defb 0fdh                      ; jump
	defw song_a4_loop_6
; B137h. Song A4h, SCC 4 stream.
song_a4_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,045h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h
	defb 0ebh,009h,03bh,081h       ; adsr
	defb 041h,073h
	defb 0ebh,019h,03bh,041h       ; adsr
	defb 090h,090h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,070h
	defb 0dbh,004h                 ; min_volume
	defb 061h,041h,021h
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h
	defb 0dbh,004h                 ; min_volume
	defb 041h,073h
	defb 0dbh,002h                 ; min_volume
	defb 090h,090h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,070h
	defb 0dbh,004h                 ; min_volume
	defb 061h,041h,071h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,045h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h
	defb 0ebh,009h,03bh,081h       ; adsr
	defb 041h,073h
	defb 0ebh,019h,03bh,041h       ; adsr
	defb 090h,090h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,070h
	defb 0dbh,004h                 ; min_volume
	defb 061h,041h,021h
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h
	defb 0dbh,004h                 ; min_volume
	defb 041h,073h
	defb 0dbh,002h                 ; min_volume
	defb 090h,090h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,070h
	defb 0dbh,004h                 ; min_volume
	defb 062h
	defb 0d2h                      ; octave
	defb 040h,060h,070h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,002h,053h            ; pitch_env
	defb 0d6h,004h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 092h
	defb 0d2h                      ; octave
	defb 072h,060h,040h,020h,042h,002h,042h,020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 090h,0b0h,070h,092h
	defb 0d2h                      ; octave
	defb 072h,060h,040h,020h,042h
	defb 0eah,009h                 ; volume
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h,090h
	defb 0d1h                      ; octave
	defb 020h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0eah,008h                 ; volume
	defb 0d1h                      ; octave
	defb 040h,020h,000h
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 040h,060h,070h,0b2h
	defb 0d2h                      ; octave
	defb 092h,080h,060h,040h,062h,022h,062h,040h
	defb 010h,020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 090h,0b2h
	defb 0d2h                      ; octave
	defb 092h,080h,060h,040h,062h
	defb 0eah,009h                 ; volume
	defb 0d1h                      ; octave
	defb 020h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 040h,020h,010h
	defb 0eah,008h                 ; volume
	defb 060h,040h,020h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,083h,017h,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,042h            ; pitch_env
	defb 0d6h,006h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 040h,020h,000h,021h,046h,040h,020h,000h
	defb 061h,076h,040h,020h,000h,021h,046h,040h
	defb 020h,000h,062h,070h,060h,040h,092h,060h
	defb 040h,020h,041h,066h,060h,040h,020h,081h
	defb 096h,060h,040h,020h,041h,066h,060h,040h
	defb 020h,082h,090h,080h,060h,0b2h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,088h,01bh,051h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h,041h,073h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,072h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 020h,040h,092h
	defb 0d3h                      ; octave
	defb 0b0h,0b0h,0b0h
	defb 0d2h                      ; octave
	defb 040h,040h,040h,061h,093h,0b0h
	defb 0d1h                      ; octave
	defb 040h,060h,092h,0b0h,090h,070h,060h,040h
	defb 020h
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,088h,01bh,071h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h,041h,073h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 020h,040h,072h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 020h,040h,092h
	defb 0d3h                      ; octave
	defb 0b0h,0b0h,0b0h
	defb 0d2h                      ; octave
	defb 040h,040h,040h,061h,093h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 040h,060h,090h,070h,060h
	defb 0f0h,002h,034h            ; pitch_env
	defb 0b2h
	defb 0eah,00bh                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,089h,027h,091h       ; adsr
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h
; B30Ah. Loop or jump target in song A4h.
song_a4_loop_7:
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,087h,037h,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,074h            ; pitch_env
	defb 0d1h                      ; octave
	defb 068h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,068h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,095h,072h,062h,045h,060h,040h,020h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,068h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,068h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,095h,072h,062h,045h,060h,040h,020h
	defb 0d2h                      ; octave
	defb 060h
	defb 0d1h                      ; octave
	defb 010h,040h
	defb 0e9h,00ah                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,087h,037h,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,074h            ; pitch_env
	defb 0d1h                      ; octave
	defb 088h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,030h,088h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,040h,0b5h,092h,082h,065h,080h,060h
	defb 040h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,040h,088h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,030h,088h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,040h,0b5h,092h,082h,065h,080h,060h
	defb 040h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0fdh                      ; jump
	defw song_a4_loop_7
; B391h. Song A4h, SCC 5 stream.
song_a4_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ah                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,035h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h
	defb 0ebh,009h,01bh,081h       ; adsr
	defb 041h,073h
	defb 0ebh,019h,01bh,041h       ; adsr
	defb 090h,090h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,070h
	defb 0dbh,003h                 ; min_volume
	defb 061h,041h,021h
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h
	defb 0dbh,003h                 ; min_volume
	defb 041h,073h
	defb 0dbh,002h                 ; min_volume
	defb 090h,090h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,070h
	defb 0dbh,003h                 ; min_volume
	defb 061h,041h,071h
	defb 0e9h,00ah                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0ebh,019h,01bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,045h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h
	defb 0ebh,009h,01bh,081h       ; adsr
	defb 041h,073h
	defb 0ebh,01ah,01bh,041h       ; adsr
	defb 090h,090h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,070h
	defb 0dbh,004h                 ; min_volume
	defb 061h,041h,021h
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h
	defb 0dbh,004h                 ; min_volume
	defb 041h,073h
	defb 0dbh,002h                 ; min_volume
	defb 090h,090h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,070h
	defb 0dbh,002h                 ; min_volume
	defb 062h
	defb 0d2h                      ; octave
	defb 040h
	defb 0e9h,00ah                 ; tempo
	defb 0efh                      ; detune_off
	defb 0c1h
	defb 0eeh,081h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0f0h,002h,054h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 092h
	defb 0d2h                      ; octave
	defb 072h,060h,040h,020h,042h,002h,042h,020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 090h,0b0h,070h,092h
	defb 0d2h                      ; octave
	defb 072h,060h,040h,020h,042h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h,090h
	defb 0d1h                      ; octave
	defb 020h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 040h,020h,000h
	defb 0d3h                      ; octave
	defb 040h,060h,070h,0b2h
	defb 0d2h                      ; octave
	defb 092h,080h,060h,040h,062h,022h,062h,040h
	defb 010h,020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 090h,0b2h
	defb 0d2h                      ; octave
	defb 092h,080h,060h,040h,062h
	defb 0d1h                      ; octave
	defb 020h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 040h,020h,010h,060h,040h,020h,010h
	defb 0e9h,00ah                 ; tempo
	defb 0c1h
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,042h            ; pitch_env
	defb 0d6h,006h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 040h,020h,000h,021h,046h,040h,020h,000h
	defb 061h,076h,040h,020h,000h,021h,046h,040h
	defb 020h,000h,062h,070h,060h,040h,092h,060h
	defb 040h,020h,041h,066h,060h,040h,020h,081h
	defb 096h,060h,040h,020h,041h,066h,060h,040h
	defb 020h,082h,090h,080h,060h,0b0h,0c1h
	defb 0e9h,00ah                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eah,004h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,088h,01bh,041h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h,041h,073h,090h
	defb 0d1h                      ; octave
	defb 020h,040h,072h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 020h,040h,092h
	defb 0d3h                      ; octave
	defb 0b0h,0b0h,0b0h
	defb 0d2h                      ; octave
	defb 040h,040h,040h,061h,093h,0b0h
	defb 0d1h                      ; octave
	defb 040h,060h,092h,0b0h,090h,070h,060h,0c1h
	defb 0eah,003h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d3h                      ; octave
	defb 090h,090h,090h
	defb 0d2h                      ; octave
	defb 020h,020h,020h,041h,073h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 020h,040h,072h
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 020h,040h,092h
	defb 0d3h                      ; octave
	defb 0b0h,0b0h,0b0h
	defb 0d2h                      ; octave
	defb 040h,040h,040h,061h,093h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 040h,060h,090h,070h,060h
	defb 0f0h,002h,034h            ; pitch_env
	defb 0b2h
	defb 0eah,004h                 ; volume
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,0c0h
; B543h. Loop or jump target in song A4h.
song_a4_loop_8:
	defb 0e9h,00ah                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,017h,081h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,074h            ; pitch_env
	defb 0d1h                      ; octave
	defb 068h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,068h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0eah,004h                 ; volume
	defb 095h,072h,062h,045h
	defb 0eah,006h                 ; volume
	defb 060h,040h,020h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,068h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h,068h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0eah,004h                 ; volume
	defb 095h,072h,062h,045h
	defb 0eah,005h                 ; volume
	defb 060h,040h,020h
	defb 0d2h                      ; octave
	defb 060h
	defb 0d1h                      ; octave
	defb 010h,040h
	defb 0e9h,00ah                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,017h,081h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,074h            ; pitch_env
	defb 0d1h                      ; octave
	defb 088h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,040h,088h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,040h
	defb 0eah,004h                 ; volume
	defb 0b5h,092h,082h,065h
	defb 0eah,006h                 ; volume
	defb 080h,060h,040h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,040h,088h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,040h,088h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 010h,040h
	defb 0eah,004h                 ; volume
	defb 0b5h,092h,082h,065h
	defb 0eah,005h                 ; volume
	defb 080h,060h,040h
	defb 0d2h                      ; octave
	defb 060h,0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0fdh                      ; jump
	defw song_a4_loop_8
; B5DCh. Song A7h, PSG A stream.
song_a7_psg_a:
	defb 0feh,004h                 ; mode
	defb 0d0h                      ; octave
	defb 0e9h,007h                 ; tempo
	defb 060h,063h
	defb 0e9h,001h                 ; tempo
	defb 043h,042h
	defb 0e9h,007h                 ; tempo
	defb 030h,030h,040h,040h,050h,050h,050h,050h
	defb 050h,060h,060h,060h,063h
	defb 0e9h,001h                 ; tempo
	defb 043h,042h
	defb 0e9h,007h                 ; tempo
	defb 030h,030h,040h,040h,050h,050h,050h,060h
	defb 060h,060h,066h,064h,063h,065h,060h,060h
	defb 060h,064h,050h,050h,050h,065h
	defb 0e9h,001h                 ; tempo
	defb 043h,042h,052h
	defb 0e9h,007h                 ; tempo
	defb 06fh
	defb 0ffh                      ; end
; B61Bh. Song A7h, PSG B stream.
song_a7_psg_b:
	defb 0feh,001h                 ; mode
	defb 0dbh,003h                 ; min_volume
	defb 0e9h,007h                 ; tempo
	defb 0c1h
	defb 0eah,009h                 ; volume
	defb 0ebh,017h,017h,0a1h       ; adsr
	defb 0d6h,006h,002h            ; slide_up
	defb 0f0h,005h,022h            ; pitch_env
	defb 0d1h                      ; octave
	defb 000h,00fh,000h,01fh
	defb 0eah,003h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,002h            ; pitch_env
	defb 015h
	defb 0f1h,002h,00dh,001h,008h  ; wave_morph
	defb 0eah,009h                 ; volume
	defb 0ebh,017h,017h,004h       ; adsr
	defb 0d6h,002h,002h            ; slide_up
	defb 0f0h,005h,022h            ; pitch_env
	defb 0d2h                      ; octave
	defb 070h,073h,083h
	defb 0d1h                      ; octave
	defb 015h,040h,030h,020h,014h,040h,030h,020h
	defb 016h
	defb 0dch                      ; min_volume_off
	defb 0e9h,00eh                 ; tempo
	defb 00ah
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,002h            ; pitch_env
	defb 001h
	defb 0ffh                      ; end
; B667h. Song A7h, PSG C stream.
song_a7_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,007h,017h,0c1h       ; adsr
	defb 0f0h,005h,023h            ; pitch_env
	defb 0d2h                      ; octave
	defb 030h,03fh,030h,05fh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 055h
	defb 0eah,00bh                 ; volume
	defb 0ebh,017h,017h,004h       ; adsr
	defb 000h,003h,003h
	defb 0ebh,007h,017h,0c1h       ; adsr
	defb 035h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 031h,03fh
	defb 0eah,00bh                 ; volume
	defb 0ebh,007h,017h,0c1h       ; adsr
	defb 0e9h,00eh                 ; tempo
	defb 04bh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,003h            ; pitch_env
	defb 041h
	defb 0ffh                      ; end
; B6A2h. Song A7h, SCC 1 stream.
song_a7_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0f0h,006h,058h            ; pitch_env
	defb 0e9h,007h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,009h,037h,0a1h       ; adsr
	defb 0d4h                      ; octave
	defb 000h,00fh,000h,01eh,00fh
	defb 0e9h,00eh                 ; tempo
	defb 01bh,00bh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,006h,008h            ; pitch_env
	defb 001h
	defb 0ffh                      ; end
; B6C4h. Song A7h, SCC 2 stream.
song_a7_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,002h,00dh,001h,008h  ; wave_morph
	defb 0dbh,003h                 ; min_volume
	defb 0e9h,007h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,019h,027h,0a1h       ; adsr
	defb 0d6h,048h,002h            ; slide_up
	defb 0f0h,005h,022h            ; pitch_env
	defb 0d1h                      ; octave
	defb 000h,00fh,000h,01fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0eah,003h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,002h            ; pitch_env
	defb 015h
	defb 0f1h,002h,00dh,001h,008h  ; wave_morph
	defb 0eah,00eh                 ; volume
	defb 0ebh,019h,027h,004h       ; adsr
	defb 0d6h,048h,002h            ; slide_up
	defb 0f0h,005h,022h            ; pitch_env
	defb 0d2h                      ; octave
	defb 070h,073h,083h
	defb 0ebh,019h,027h,0a1h       ; adsr
	defb 0d1h                      ; octave
	defb 015h,040h,030h,020h,014h
	defb 0f1h,00ah,023h,001h,002h  ; wave_morph
	defb 040h,030h,020h,016h
	defb 0f1h,002h,00dh,001h,008h  ; wave_morph
	defb 0dch                      ; min_volume_off
	defb 0e9h,00eh                 ; tempo
	defb 00bh
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,002h            ; pitch_env
	defb 001h
	defb 0ffh                      ; end
; B728h. Song A7h, SCC 3 stream.
song_a7_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,007h                 ; tempo
	defb 0dbh,003h                 ; min_volume
	defb 0eah,00eh                 ; volume
	defb 0ebh,019h,027h,0a1h       ; adsr
	defb 0d6h,050h,002h            ; slide_up
	defb 0f0h,005h,022h            ; pitch_env
	defb 0d2h                      ; octave
	defb 070h,07fh,070h,08fh
	defb 0f8h,00dh                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,002h            ; pitch_env
	defb 085h
	defb 0f2h,001h                 ; morph_bit3
	defb 0eah,00eh                 ; volume
	defb 0ebh,019h,027h,004h       ; adsr
	defb 0f0h,005h,022h            ; pitch_env
	defb 0d6h,050h,002h            ; slide_up
	defb 030h,033h,033h
	defb 0ebh,019h,027h,0a1h       ; adsr
	defb 085h,0b0h,0a0h,090h,084h,0b0h,0a0h,090h
	defb 086h
	defb 0dch                      ; min_volume_off
	defb 0e9h,00eh                 ; tempo
	defb 08bh
	defb 0f8h,00dh                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,002h            ; pitch_env
	defb 081h
	defb 0ffh                      ; end
; B778h. Song A7h, SCC 4 stream.
song_a7_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,009h,037h,0c1h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f0h,005h,022h            ; pitch_env
	defb 0d1h                      ; octave
	defb 0c1h,0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,030h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 070h,030h,000h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 070h,030h,010h,030h,050h,070h,080h
	defb 0e9h,001h                 ; tempo
	defb 005h,075h,085h,0a5h
	defb 0d2h                      ; octave
	defb 005h,01fh,045h,055h,074h,084h,0a4h
	defb 0d1h                      ; octave
	defb 004h,014h
	defb 0e9h,007h                 ; tempo
	defb 00fh
	defb 0d2h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 01bh
	defb 0e9h,002h                 ; tempo
	defb 004h,044h,084h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,002h            ; pitch_env
	defb 003h
	defb 0ffh                      ; end
; B7D3h. Song A7h, SCC 5 stream.
song_a7_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0dbh,001h                 ; min_volume
	defb 0e9h,007h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,007h,017h,0c1h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f0h,005h,022h            ; pitch_env
	defb 0eeh,001h                 ; detune
	defb 0c1h
	defb 0d1h                      ; octave
	defb 0c1h,0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,030h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 070h,030h,000h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 070h,030h,010h,030h,050h,070h,080h
	defb 0e9h,001h                 ; tempo
	defb 056h,075h,085h,0a5h
	defb 0d2h                      ; octave
	defb 005h,01fh,045h,055h,074h,084h,0a4h
	defb 0d1h                      ; octave
	defb 004h,014h
	defb 0e9h,007h                 ; tempo
	defb 00fh
	defb 0d2h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 01bh
	defb 0e9h,002h                 ; tempo
	defb 004h,044h,084h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,005h,002h            ; pitch_env
	defb 001h
	defb 0ffh                      ; end
; B833h. Song A8h, PSG A stream.
song_a8_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,002h,038h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,009h                 ; volume
	defb 0eeh,087h                 ; detune
	defb 0d4h                      ; octave
; B840h. Loop or jump target in song A8h.
song_a8_loop_1:
	defb 00fh
	defb 0fdh                      ; jump
	defw song_a8_loop_1
; B844h. Song A8h, PSG B stream.
song_a8_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0c4h
	defb 0eah,005h                 ; volume
	defb 0ebh,027h,0f0h,000h       ; adsr
	defb 0d0h                      ; octave
; B850h. Loop or jump target in song A8h.
song_a8_loop_2:
	defb 074h,004h,014h,064h,004h,014h
	defb 0fdh                      ; jump
	defw song_a8_loop_2
; B859h. Song A8h, PSG C stream.
song_a8_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c1h
	defb 0eeh,082h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d9h,0d6h,001h,010h       ; glide
	defb 0f0h,002h,053h            ; pitch_env
; B871h. Loop or jump target in song A8h.
song_a8_loop_3:
	defb 0d3h                      ; octave
	defb 0afh,08fh,0afh,08fh
	defb 0d2h                      ; octave
	defb 00fh
	defb 0d3h                      ; octave
	defb 0afh
	defb 0d2h                      ; octave
	defb 00fh,03fh
	defb 0fdh                      ; jump
	defw song_a8_loop_3
; B880h. Song A8h, SCC 1 stream.
song_a8_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,052h                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0eah,004h                 ; volume
	defb 0ebh,009h,01bh,001h       ; adsr
	defb 0d0h                      ; octave
; B88Dh. Loop or jump target in song A8h.
song_a8_loop_4:
	defb 074h,004h,014h,064h,004h,014h
	defb 0fdh                      ; jump
	defw song_a8_loop_4
; B896h. Song A8h, SCC 2 stream.
song_a8_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,094h,01ch,001h,00ah  ; wave_morph
	defb 0f3h,001h                 ; morph_bit6
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,002h,037h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
; B8A8h. Loop or jump target in song A8h.
song_a8_loop_5:
	defb 00fh
	defb 0fdh                      ; jump
	defw song_a8_loop_5
; B8ACh. Song A8h, SCC 3 stream.
song_a8_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0c1h
	defb 0eeh,082h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,087h,037h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d9h,0d6h,001h,006h       ; glide
	defb 0f0h,002h,053h            ; pitch_env
	defb 0d2h                      ; octave
; B8C7h. Loop or jump target in song A8h.
song_a8_loop_6:
	defb 03fh,01fh,03fh,01fh,05fh,03fh,05fh,08fh
	defb 0fdh                      ; jump
	defw song_a8_loop_6
; B8D2h. Song A8h, SCC 4 stream.
song_a8_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,087h,037h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d9h,0d6h,001h,006h       ; glide
	defb 0f0h,002h,053h            ; pitch_env
	defb 0d2h                      ; octave
; B8EAh. Loop or jump target in song A8h.
song_a8_loop_7:
	defb 03fh,01fh,03fh,01fh,05fh,03fh,05fh,08fh
	defb 0fdh                      ; jump
	defw song_a8_loop_7
; B8F5h. Song A8h, SCC 5 stream.
song_a8_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,087h,037h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d9h,0d6h,001h,010h       ; glide
	defb 0f0h,002h,053h            ; pitch_env
; B90Ch. Loop or jump target in song A8h.
song_a8_loop_8:
	defb 0d3h                      ; octave
	defb 0afh,08fh,0afh,08fh
	defb 0d2h                      ; octave
	defb 00fh
	defb 0d3h                      ; octave
	defb 0afh
	defb 0d2h                      ; octave
	defb 00fh,03fh
	defb 0fdh                      ; jump
	defw song_a8_loop_8
; B91Bh. Song A9h, PSG A stream.
song_a9_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 004h,002h,007h,004h,002h,007h,004h,002h
	defb 007h,004h,02ah
	defb 0fbh,003h                 ; repeat
	defb 004h,002h,007h,004h,002h,007h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 084h,065h,064h,081h,062h,065h,064h,094h
	defb 095h,094h,095h,094h,094h
	defb 0feh,004h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 004h,072h,007h,004h,002h,027h,004h,002h
	defb 027h,004h,072h,024h,0a2h,004h,072h,027h
	defb 074h,002h,027h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 094h,065h,064h,065h,074h,084h
	defb 0d0h                      ; octave
	defb 0e9h,002h                 ; tempo
	defb 0a4h
	defb 0d1h                      ; octave
	defb 092h
	defb 0d0h                      ; octave
	defb 0b3h
	defb 0d1h                      ; octave
	defb 060h,060h,060h,060h
	defb 0feh,004h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 024h,072h,004h,0a2h,024h
	defb 0d1h                      ; octave
	defb 082h
	defb 0d0h                      ; octave
	defb 004h,0a2h
	defb 0fbh,003h                 ; repeat
	defb 0d0h                      ; octave
	defb 074h
	defb 0d1h                      ; octave
	defb 060h,060h,060h
	defb 0d0h                      ; octave
	defb 074h
	defb 0d1h                      ; octave
	defb 060h,061h
	defb 0d0h                      ; octave
	defb 004h,072h
	defb 0d1h                      ; octave
	defb 081h,081h,071h,061h
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 027h,004h,002h
	defb 0fbh,002h                 ; repeat
	defb 024h,072h,004h,002h,071h
	defb 0d1h                      ; octave
	defb 061h,061h,061h,091h,061h,061h,061h
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 004h,002h,027h
	defb 0fbh,003h                 ; repeat
	defb 004h,072h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 064h,065h,064h
	defb 0feh,004h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 027h,004h,002h
	defb 0fbh,002h                 ; repeat
	defb 027h,074h,0a2h,027h,074h,072h,004h,072h
	defb 0a7h,004h,072h,0a7h,004h,072h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 064h,065h,064h
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 0a4h,072h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 064h,065h,064h
	defb 0fdh                      ; jump
	defw song_a9_psg_a
; B9E7h. Song A9h, PSG B stream.
song_a9_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 0a7h
	defb 0d3h                      ; octave
	defb 027h,037h,047h,057h,077h,087h,057h,0a7h
	defb 087h,077h,057h,037h,027h,007h
	defb 0d4h                      ; octave
	defb 0a7h
	defb 0d3h                      ; octave
	defb 037h,077h,087h,097h,0a7h,087h,077h,057h
	defb 0d4h                      ; octave
	defb 0a7h
	defb 0d3h                      ; octave
	defb 027h,037h,047h,057h,077h,087h,077h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 057h,057h,077h,077h,087h,087h,097h,097h
	defb 0a7h
	defb 0d3h                      ; octave
	defb 057h,037h,027h,017h,007h
	defb 0d4h                      ; octave
	defb 084h,0aah
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 0a7h,0a7h,087h,087h,077h,077h,057h,057h
	defb 037h,037h,027h,027h,017h,007h
	defb 0d4h                      ; octave
	defb 0a7h
	defb 0d3h                      ; octave
	defb 027h,037h,077h,087h,097h,0a7h,087h,077h
	defb 057h
	defb 0d4h                      ; octave
	defb 0a7h
	defb 0d3h                      ; octave
	defb 027h,037h,047h,057h,077h,087h,077h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 047h,047h,057h,057h,087h,087h,097h,097h
	defb 0a7h
	defb 0d3h                      ; octave
	defb 027h,037h,047h,057h,087h,097h,0a7h
	defb 0fdh                      ; jump
	defw song_a9_psg_b
; BA8Ah. Song A9h, PSG C stream.
song_a9_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,02bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d2h                      ; octave
	defb 0a2h,0c7h,0a4h,0c2h,0c7h,0a4h,0c7h,0afh
	defb 0c2h,0c4h,0a2h,0c7h,0a4h,0cah,0a5h,0c5h
	defb 0a5h,0c5h,0a5h,0c6h,0a2h,0c7h,0a4h,0c2h
	defb 0c7h,0a4h,0c7h,0afh,0c2h,0c4h,0a2h,0c7h
	defb 0a4h,0c2h,0c7h,0a4h,0a2h,0c4h,02fh,0c2h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 057h,057h,077h,077h,087h,087h,097h,097h
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 0c4h,0a2h,0c7h,0a4h,0c2h,0c7h,0a4h,0c2h
	defb 0c7h,0c4h,07ah
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d3h                      ; octave
	defb 0a2h,0c7h,0a4h,0c2h,0c7h,0a7h
	defb 0d2h                      ; octave
	defb 0c4h,072h,0cfh,0c4h,0a2h,0c7h,0a4h,0a2h
	defb 0c7h,0a7h,0c4h,072h,0c4h,072h,0c7h,03fh
	defb 0cfh,0c4h,0a2h,0c7h,077h,0a7h,0c4h,0a2h
	defb 0c7h,0a4h,0a2h,0c7h,0a7h,0c4h,072h,0c4h
	defb 072h,0c7h
	defb 0feh,001h                 ; mode
	defb 0e9h,004h                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d2h                      ; octave
	defb 03fh,037h,037h
	defb 0e9h,002h                 ; tempo
	defb 0d2h                      ; octave
	defb 0c4h,0a2h,0c7h,0afh,0cah,0c9h,05ah
	defb 0fdh                      ; jump
	defw song_a9_psg_c
; BB49h. Song A9h, SCC 1 stream.
song_a9_scc_1:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0a7h
	defb 0d4h                      ; octave
	defb 027h,037h,047h,057h,077h,087h,057h,0a7h
	defb 087h,077h,057h,037h,027h,007h
	defb 0d5h                      ; octave
	defb 0a7h
	defb 0d4h                      ; octave
	defb 037h,077h,087h,097h,0a7h,087h,077h,057h
	defb 0d5h                      ; octave
	defb 0a7h
	defb 0d4h                      ; octave
	defb 027h,037h,047h,057h,077h,087h,077h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 057h,057h,077h,077h,087h,087h,097h,097h
	defb 0a7h
	defb 0d4h                      ; octave
	defb 057h,037h,027h,017h,007h
	defb 0d5h                      ; octave
	defb 084h,0aah
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 0a7h,0a7h,087h,087h,077h,077h,057h,057h
	defb 037h,037h,027h,027h,017h,007h
	defb 0d5h                      ; octave
	defb 0a7h
	defb 0d4h                      ; octave
	defb 027h,037h,077h,087h,097h,0a7h,087h,077h
	defb 057h
	defb 0d5h                      ; octave
	defb 0a7h
	defb 0d4h                      ; octave
	defb 027h,037h,047h,057h,077h,087h,077h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 047h,047h,057h,057h,087h,087h,097h,097h
	defb 0a7h
	defb 0d4h                      ; octave
	defb 027h,037h,047h,057h,087h,097h,0a7h
	defb 0fdh                      ; jump
	defw song_a9_scc_1
; BBF4h. Song A9h, SCC 2 stream.
song_a9_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d2h                      ; octave
	defb 072h,0c7h,077h,0c7h,074h,0c7h,07fh,0c2h
	defb 0c4h,072h,0c7h,074h,0cah,075h,0c5h,075h
	defb 0c5h,075h,0c6h,072h,0c7h,074h,0c2h,0c7h
	defb 074h,0c7h,07fh,0c2h,0c4h,072h,0c7h,074h
	defb 0c2h,0c7h,074h,072h,0c4h,07fh,0c2h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d1h                      ; octave
	defb 01ah,004h,0c2h
	defb 0d2h                      ; octave
	defb 0a4h,0c2h
	defb 0d1h                      ; octave
	defb 004h,0c2h
	defb 0d2h                      ; octave
	defb 0a4h,0c2h
	defb 0d1h                      ; octave
	defb 004h
	defb 0d2h                      ; octave
	defb 0aah,0c4h
	defb 0d2h                      ; octave
	defb 072h,0c7h,074h,0cah,074h,0cfh
	defb 0d1h                      ; octave
	defb 02ah
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d2h                      ; octave
	defb 072h,0c7h,074h,0cah
	defb 0d1h                      ; octave
	defb 017h,004h,012h
	defb 0d1h                      ; octave
	defb 0cfh
	defb 0d2h                      ; octave
	defb 0c4h,072h,0c7h,074h,072h,0c7h
	defb 0d1h                      ; octave
	defb 017h,004h,012h,0c4h,012h,0c7h
	defb 0e9h,004h                 ; tempo
	defb 0d2h                      ; octave
	defb 07fh
	defb 0e9h,002h                 ; tempo
	defb 0c4h,072h,0c7h
	defb 0d1h                      ; octave
	defb 017h,007h,0c4h
	defb 0d2h                      ; octave
	defb 072h,0c7h,074h,072h,0c7h
	defb 0d1h                      ; octave
	defb 017h,004h,012h,0c4h,012h,0c7h
	defb 0feh,001h                 ; mode
	defb 0e9h,004h                 ; tempo
	defb 0f8h,012h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d1h                      ; octave
	defb 00fh,007h,007h
	defb 0e9h,002h                 ; tempo
	defb 0d2h                      ; octave
	defb 0c4h,072h,0c7h,074h,072h,0c4h,072h,0c9h
	defb 0cah,0aah
	defb 0fdh                      ; jump
	defw song_a9_scc_2
; BCD1h. Song A9h, SCC 3 stream.
song_a9_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,012h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d2h                      ; octave
	defb 052h,0c7h,057h,0c7h,054h,0c7h,05fh,0c2h
	defb 0c4h,052h,0c7h,054h,0cah,055h,0c5h,055h
	defb 0c5h,055h,0c6h,032h,0c7h,034h,0c2h,0c7h
	defb 034h,0c7h,05fh,0c2h,0c4h,052h,0c7h,054h
	defb 0c2h,0c7h,054h,052h,0c4h,05fh,0c2h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0f8h,012h                 ; wave
	defb 0eah,004h                 ; volume
	defb 0ebh,009h,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d1h                      ; octave
	defb 01ah,004h,0c2h
	defb 0d2h                      ; octave
	defb 0a4h,0c2h
	defb 0d1h                      ; octave
	defb 004h,0c2h
	defb 0d2h                      ; octave
	defb 0a4h,0c2h
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 004h
	defb 0d2h                      ; octave
	defb 0aah,0c1h
	defb 0d2h                      ; octave
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 052h,0c7h,054h,0cah,054h,0cfh,05ah
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,010h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d2h                      ; octave
	defb 052h,0c7h,054h,0cah,077h,074h,0a2h,0cfh
	defb 0c4h,052h,0c7h,054h,052h,0c7h,077h,074h
	defb 0a2h,0c4h,0a2h,0c7h
	defb 0e9h,004h                 ; tempo
	defb 0afh
	defb 0e9h,002h                 ; tempo
	defb 0c4h,032h,0c7h,0a7h,077h,0c4h,052h,0c7h
	defb 054h,052h,0c7h,077h,074h,0a2h,0c4h,0a2h
	defb 0c7h
	defb 0feh,001h                 ; mode
	defb 0e9h,004h                 ; tempo
	defb 0f8h,012h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d2h                      ; octave
	defb 09fh,087h,097h
	defb 0e9h,002h                 ; tempo
	defb 0d2h                      ; octave
	defb 0c4h,052h,0c7h,054h,052h,0c4h,052h,0c9h
	defb 0cah,08ah
	defb 0fdh                      ; jump
	defw song_a9_scc_3
; BDB0h. Song A9h, SCC 4 stream.
song_a9_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,010h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h
	defb 0d1h                      ; octave
	defb 017h,004h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h
	defb 0d1h                      ; octave
	defb 01ah,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h
	defb 0d1h                      ; octave
	defb 014h,002h
	defb 0d2h                      ; octave
	defb 0a4h
	defb 0d1h                      ; octave
	defb 012h,004h
	defb 0d2h                      ; octave
	defb 0a2h
	defb 0d1h                      ; octave
	defb 014h,002h,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h
	defb 0d1h                      ; octave
	defb 017h,004h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h
	defb 0d1h                      ; octave
	defb 01ah,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h
	defb 0d1h                      ; octave
	defb 017h,004h
	defb 0d2h                      ; octave
	defb 0e9h,004h                 ; tempo
	defb 0a8h
	defb 0e9h,002h                 ; tempo
	defb 0c0h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,010h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d1h                      ; octave
	defb 05ah,032h,0c4h,014h,0c2h,034h,0c2h,014h
	defb 0c2h,034h,01ah,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h,0a4h
	defb 072h,054h,0a2h,0c4h
	defb 0d1h                      ; octave
	defb 0aah
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 054h,072h,0a4h
	defb 0d1h                      ; octave
	defb 01ah,004h
	defb 0d2h                      ; octave
	defb 0a7h,052h,074h,0a2h
	defb 0d1h                      ; octave
	defb 017h,007h
	defb 0d2h                      ; octave
	defb 054h,072h,0a4h
	defb 0d1h                      ; octave
	defb 01ah,004h
	defb 0d2h                      ; octave
	defb 0a7h
	defb 0d1h                      ; octave
	defb 042h,057h
	defb 0d2h                      ; octave
	defb 0a4h
	defb 0d1h                      ; octave
	defb 01ah,03fh,014h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h
	defb 0d1h                      ; octave
	defb 032h,0c4h,032h,0c4h,032h,014h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h,0a2h,0c4h,052h,074h,0a2h
	defb 0d1h                      ; octave
	defb 014h,0c2h,004h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h,052h,074h,0a2h
	defb 0d1h                      ; octave
	defb 017h,037h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d1h                      ; octave
	defb 041h
	defb 0e9h,004h                 ; tempo
	defb 05eh
	defb 0e9h,002h                 ; tempo
	defb 094h,05ah,034h,05ah,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h,0a2h
	defb 0d1h                      ; octave
	defb 034h,022h,054h,032h,070h,086h,074h,0a2h
	defb 0c4h
	defb 0d1h                      ; octave
	defb 0f8h,011h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 058h
	defb 0eah,004h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 041h,021h
	defb 0fdh                      ; jump
	defw song_a9_scc_4
; BECEh. Song A9h, SCC 5 stream.
song_a9_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0c2h
	defb 0eeh,081h                 ; detune
	defb 0f8h,010h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,01bh,011h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h
	defb 0d1h                      ; octave
	defb 017h,004h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h
	defb 0d1h                      ; octave
	defb 01ah,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h
	defb 0d1h                      ; octave
	defb 014h,002h
	defb 0d2h                      ; octave
	defb 0a4h
	defb 0d1h                      ; octave
	defb 012h,004h
	defb 0d2h                      ; octave
	defb 0a2h
	defb 0d1h                      ; octave
	defb 014h,002h,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h
	defb 0d1h                      ; octave
	defb 017h,004h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h
	defb 0d1h                      ; octave
	defb 01ah,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h
	defb 0d1h                      ; octave
	defb 017h,004h
	defb 0d2h                      ; octave
	defb 0e9h,004h                 ; tempo
	defb 0a7h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0f8h,010h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c4h
	defb 0d1h                      ; octave
	defb 05ah,032h,0c4h,014h,0c2h,034h,0c2h,014h
	defb 0c2h,034h,01ah,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,074h,052h,0a4h,0a2h,074h,052h,0a4h
	defb 072h,054h,0a2h,0c4h
	defb 0d1h                      ; octave
	defb 0aah
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0f8h,015h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,007h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 054h,072h,0a4h
	defb 0d1h                      ; octave
	defb 01ah,004h
	defb 0d2h                      ; octave
	defb 0a7h,052h,074h,0a2h
	defb 0d1h                      ; octave
	defb 017h,007h
	defb 0d2h                      ; octave
	defb 054h,072h,0a4h
	defb 0d1h                      ; octave
	defb 01ah,004h
	defb 0d2h                      ; octave
	defb 0a7h
	defb 0d1h                      ; octave
	defb 042h,057h
	defb 0d2h                      ; octave
	defb 0a4h
	defb 0d1h                      ; octave
	defb 01ah,03fh,014h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h
	defb 0d1h                      ; octave
	defb 032h,0c4h,032h,0c4h,032h,014h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h,0a2h,0c4h,052h,074h,0a2h
	defb 0d1h                      ; octave
	defb 014h,0c2h,004h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h,052h,074h,0a2h
	defb 0d1h                      ; octave
	defb 017h,034h
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0f8h,015h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,007h,01bh,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 041h
	defb 0e9h,004h                 ; tempo
	defb 05eh
	defb 0e9h,002h                 ; tempo
	defb 094h,05ah,034h,05ah,0c4h
	defb 0d2h                      ; octave
	defb 0a2h,0c4h,0a2h
	defb 0d1h                      ; octave
	defb 034h,022h,054h,032h,070h,086h,074h,0a4h
	defb 0f8h,011h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0a8h
	defb 0eah,004h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 091h,071h
	defb 0fdh                      ; jump
	defw song_a9_scc_5
; BFF7h. No header, call, or jump reaches these bytes.
unused_tail:
	defb 021h,07eh,001h,00bh,00ch,000h,07dh,07bh
	defb 00ch
