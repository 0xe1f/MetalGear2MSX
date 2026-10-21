; Bank 3Bh at A000h. song_banks maps it for song ids 76h, 78h, 7Fh, 8Ch, 9Ah, and 9Eh.

; A000h. Song 8Ch, PSG A stream.
song_8c_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,003h                 ; tempo
	defb 0c2h
	defb 0e9h,002h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0d2h                      ; octave
	defb 060h
	defb 0d8h                      ; slide_off
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,090h
	defb 0d0h                      ; octave
	defb 000h,030h
	defb 0e9h,003h                 ; tempo
	defb 0f0h,003h,041h            ; pitch_env
	defb 0ebh,002h,038h,001h       ; adsr
	defb 06ah
	defb 0ffh                      ; end
; A020h. Song 8Ch, PSG B stream.
song_8c_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,003h                 ; tempo
	defb 0c0h
	defb 0e9h,002h                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 060h
	defb 0d8h                      ; slide_off
	defb 090h
	defb 0d2h                      ; octave
	defb 000h,030h,060h,090h
	defb 0d1h                      ; octave
	defb 000h,030h
	defb 0e9h,003h                 ; tempo
	defb 0f0h,003h,042h            ; pitch_env
	defb 0ebh,002h,038h,001h       ; adsr
	defb 06ch
	defb 0ffh                      ; end
; A040h. Song 8Ch, PSG C stream.
song_8c_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0d6h,010h,010h            ; slide_up
	defb 0d2h                      ; octave
	defb 000h
	defb 0d8h                      ; slide_off
	defb 030h,060h,090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,090h
	defb 0e9h,003h                 ; tempo
	defb 0f0h,003h,041h            ; pitch_env
	defb 0ebh,002h,038h,001h       ; adsr
	defb 0d0h                      ; octave
	defb 00dh
	defb 0ffh                      ; end
; A060h. Song 8Ch, SCC 1 stream.
song_8c_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,002h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0d6h,010h,010h            ; slide_up
	defb 0d3h                      ; octave
	defb 060h
	defb 0d8h                      ; slide_off
	defb 090h
	defb 0d2h                      ; octave
	defb 000h,030h,060h,090h
	defb 0d1h                      ; octave
	defb 000h,030h
	defb 0e9h,003h                 ; tempo
	defb 0f0h,003h,042h            ; pitch_env
	defb 0ebh,002h,038h,001h       ; adsr
	defb 06dh
	defb 0ffh                      ; end
; A082h. Song 8Ch, SCC 2 stream.
song_8c_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0e9h,002h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0d6h,010h,010h            ; slide_up
	defb 0d3h                      ; octave
	defb 030h
	defb 0d8h                      ; slide_off
	defb 060h,090h
	defb 0d2h                      ; octave
	defb 000h,030h,060h,090h
	defb 0d1h                      ; octave
	defb 000h
	defb 0e9h,003h                 ; tempo
	defb 0f0h,003h,032h            ; pitch_env
	defb 0ebh,002h,038h,001h       ; adsr
	defb 03dh
	defb 0ffh                      ; end
; A0A5h. Song 8Ch, SCC 3 stream.
song_8c_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,002h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0d6h,010h,010h            ; slide_up
	defb 0d3h                      ; octave
	defb 000h
	defb 0d8h                      ; slide_off
	defb 030h,060h,090h
	defb 0d2h                      ; octave
	defb 000h,030h,060h,090h
	defb 0e9h,003h                 ; tempo
	defb 0f0h,003h,032h            ; pitch_env
	defb 0ebh,002h,038h,001h       ; adsr
	defb 0d1h                      ; octave
	defb 00dh
	defb 0ffh                      ; end
; A0C7h. Song 8Ch, SCC 4 stream.
song_8c_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,002h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0d6h,008h,008h            ; slide_up
	defb 0d2h                      ; octave
	defb 060h
	defb 0d8h                      ; slide_off
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,090h
	defb 0d0h                      ; octave
	defb 000h,030h
	defb 0e9h,003h                 ; tempo
	defb 0f0h,003h,041h            ; pitch_env
	defb 0ebh,002h,038h,001h       ; adsr
	defb 06dh
	defb 0ffh                      ; end
; A0E9h. Song 8Ch, SCC 5 stream.
song_8c_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0eeh,081h                 ; detune
	defb 0e9h,002h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0d6h,008h,008h            ; slide_up
	defb 0d2h                      ; octave
	defb 060h
	defb 0d8h                      ; slide_off
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,090h
	defb 0d0h                      ; octave
	defb 000h,030h
	defb 0e9h,003h                 ; tempo
	defb 0f0h,003h,041h            ; pitch_env
	defb 0ebh,002h,038h,001h       ; adsr
	defb 06dh
	defb 0ffh                      ; end
; A10Dh. Song 76h, PSG A stream.
song_76_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 061h,061h,063h,063h,073h,073h,073h,083h
	defb 093h,093h
; A11Ch. Loop or jump target in song 76h.
song_76_loop_1:
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b1h,001h,071h,001h,0a1h,001h,071h,001h
	defb 0a1h,001h,071h,021h
	defb 0fbh,004h                 ; repeat
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b1h,001h,071h,001h,0a1h,001h,071h,001h
	defb 0a1h,001h,071h,021h
	defb 0fbh,004h                 ; repeat
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 001h,0b1h,000h,000h,0a0h,0a0h,001h,021h
	defb 071h,0a0h,0a0h,000h,000h,0a0h,0a0h,071h
	defb 021h
	defb 0d1h                      ; octave
	defb 060h,070h,080h,090h
	defb 0d0h                      ; octave
	defb 0a0h,0a0h,071h,011h,021h,011h,021h,070h
	defb 070h,0a0h,0a0h,071h,021h,011h,0a0h,0a0h
	defb 010h,020h,0a0h,0a0h,011h,021h,011h,021h
	defb 0d1h                      ; octave
	defb 060h,070h,080h,090h
	defb 0d0h                      ; octave
	defb 070h,070h,070h,070h,071h,021h,0a0h,0a0h
	defb 021h,0a1h,021h
	defb 0e9h,001h                 ; tempo
	defb 077h,077h,077h
	defb 0e9h,006h                 ; tempo
	defb 071h,021h,070h,070h,000h,0a0h
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 070h,070h,0a0h,0a0h,000h,000h,0a0h,070h
	defb 070h,070h,0a0h,0a0h,000h,000h,0a0h,070h
	defb 070h,070h,0a0h,0a0h,000h,000h,0a0h,070h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 003h,003h,003h,003h,003h,003h,003h,003h
	defb 0d0h                      ; octave
	defb 073h,073h,073h,073h
	defb 0fdh                      ; jump
	defw song_76_loop_1
; A1C6h. Song 76h, PSG B stream.
song_76_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c5h
; A1CBh. Loop or jump target in song 76h.
song_76_loop_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eah,005h                 ; volume
	defb 0edh,082h                 ; adsr_attack
	defb 0ebh,082h,032h,004h       ; adsr
	defb 0f0h,00fh,017h            ; pitch_env
	defb 0d6h,004h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 057h
	defb 0f0h,00fh,036h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0d8h                      ; slide_off
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 087h,077h,067h
	defb 0e9h,006h                 ; tempo
	defb 05fh
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h,020h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h,020h,000h
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0bah
	defb 0d1h                      ; octave
	defb 001h,021h,031h
	defb 0e9h,001h                 ; tempo
	defb 0b7h,0a7h,097h
	defb 0e9h,006h                 ; tempo
	defb 0dbh,003h                 ; min_volume
	defb 08fh
	defb 0d8h                      ; slide_off
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 083h
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 087h,0a7h,0b7h
	defb 0e9h,006h                 ; tempo
	defb 080h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eah,005h                 ; volume
	defb 0edh,082h                 ; adsr_attack
	defb 0ebh,082h,032h,004h       ; adsr
	defb 0f0h,00fh,015h            ; pitch_env
	defb 0d6h,004h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 077h
	defb 0f0h,00fh,035h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0d8h                      ; slide_off
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 0a7h,097h,087h
	defb 0e9h,006h                 ; tempo
	defb 07fh
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 040h
	defb 0d1h                      ; octave
	defb 010h,020h,040h,050h,010h,020h,040h,050h
	defb 040h,020h,010h,050h,010h,020h,040h,050h
	defb 040h,020h,010h
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0c9h
	defb 0d1h                      ; octave
	defb 021h,041h,051h
	defb 0e9h,001h                 ; tempo
	defb 0d0h                      ; octave
	defb 017h,007h
	defb 0d1h                      ; octave
	defb 0b7h
	defb 0e9h,006h                 ; tempo
	defb 0dbh,003h                 ; min_volume
	defb 0afh
	defb 0d8h                      ; slide_off
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0a3h
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 0a7h
	defb 0d0h                      ; octave
	defb 007h,017h
	defb 0e9h,006h                 ; tempo
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0c0h
	defb 0eeh,001h                 ; detune
	defb 0ech                      ; adsr_off
	defb 0eah,008h                 ; volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,043h            ; pitch_env
	defb 0d2h                      ; octave
	defb 003h,025h,031h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 000h,020h,030h,050h,060h,080h,060h,071h
	defb 0c0h,010h,020h,030h,050h,060h,080h,090h
	defb 0b0h,090h,0b1h,0c0h,050h,060h,080h,090h
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eah,006h                 ; volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0ebh,007h,03bh,041h       ; adsr
	defb 0d1h                      ; octave
	defb 060h,020h,030h,050h,060h,050h,060h,080h
	defb 090h,050h,060h,080h,090h,080h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_76_loop_2
; A31Dh. Song 76h, SCC 2 stream.
song_76_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c5h
; A322h. Loop or jump target in song 76h.
song_76_loop_3:
	defb 0feh,001h                 ; mode
	defb 0f1h,002h,04ah,001h,006h  ; wave_morph
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,02bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,040h,001h            ; slide_up
	defb 0f0h,00fh,027h            ; pitch_env
	defb 0d2h                      ; octave
	defb 017h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 000h,029h,056h,030h
	defb 0d3h                      ; octave
	defb 087h,0b1h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 027h,037h
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d2h                      ; octave
	defb 0e9h,00ch                 ; tempo
	defb 025h
	defb 0feh,001h                 ; mode
	defb 0f1h,002h,041h,001h,00eh  ; wave_morph
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,02bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,025h            ; pitch_env
	defb 0d2h                      ; octave
	defb 037h,012h,020h,049h,076h,050h
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d2h                      ; octave
	defb 011h
	defb 0e9h,001h                 ; tempo
	defb 047h,057h,017h
	defb 0e9h,00ch                 ; tempo
	defb 045h
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,023h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,00bh,03bh,031h       ; adsr
	defb 0d5h                      ; octave
	defb 093h,093h
	defb 0e9h,001h                 ; tempo
	defb 0b7h,0b7h,0b7h
	defb 0e9h,006h                 ; tempo
	defb 0b3h,0b1h,0b1h,0b3h
	defb 0e9h,001h                 ; tempo
	defb 0b7h,0b7h,0b7h
	defb 0e9h,006h                 ; tempo
	defb 0b3h,0b1h,0b1h,0b3h,0b3h
	defb 0e9h,001h                 ; tempo
	defb 0b7h,0b7h,0b7h
	defb 0e9h,006h                 ; tempo
	defb 0b1h,0b1h,0b3h,0b1h,0b1h
	defb 0e9h,001h                 ; tempo
	defb 0b7h,0b7h,0b7h
	defb 0e9h,006h                 ; tempo
	defb 0b3h,0b1h,0b1h,0b3h,0b3h,0b1h,0b1h
	defb 0e9h,001h                 ; tempo
	defb 0b7h,0b7h,0b7h
	defb 0e9h,006h                 ; tempo
	defb 0b3h,0b1h,0b1h
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,023h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0b3h
	defb 0d4h                      ; octave
	defb 0b2h,0a0h,073h,072h,060h,053h,052h,040h
	defb 023h,023h
	defb 0fdh                      ; jump
	defw song_76_loop_3
; A3E8h. Song 76h, SCC 3 stream.
song_76_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c5h
; A3EDh. Loop or jump target in song 76h.
song_76_loop_4:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0c0h
	defb 0eah,008h                 ; volume
	defb 0ebh,007h,017h,0d1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,027h            ; pitch_env
	defb 0d2h                      ; octave
	defb 017h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 000h,029h,056h,030h
	defb 0d3h                      ; octave
	defb 087h,0b1h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 027h,037h
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d2h                      ; octave
	defb 0e9h,00ch                 ; tempo
	defb 024h
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0c0h
	defb 0eah,008h                 ; volume
	defb 0ebh,007h,017h,0d1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,025h            ; pitch_env
	defb 0d2h                      ; octave
	defb 037h,012h,020h,049h,076h,050h
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d2h                      ; octave
	defb 011h
	defb 0e9h,001h                 ; tempo
	defb 047h,057h,017h
	defb 0e9h,00ch                 ; tempo
	defb 044h
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0eeh,081h                 ; detune
	defb 0e9h,006h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,011h            ; pitch_env
	defb 0dbh,003h                 ; min_volume
	defb 0d2h                      ; octave
	defb 001h,021h,031h,061h,0c1h,081h,097h,080h
	defb 090h,080h,090h,080h,090h,080h,090h,080h
	defb 060h,030h,020h,001h,021h,031h,061h,091h
	defb 0b1h
	defb 0d1h                      ; octave
	defb 007h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h,090h,060h,030h,001h,021h,031h,061h
	defb 091h,0b1h
	defb 0d1h                      ; octave
	defb 001h,021h,030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h,020h,030h,050h
	defb 0d8h                      ; slide_off
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 0d1h                      ; octave
	defb 060h,020h,030h,050h,060h,050h,060h,080h
	defb 090h,050h,060h,080h,090h,080h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0eah,008h                 ; volume
	defb 0d0h                      ; octave
	defb 000h,020h,030h,020h,030h,050h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_76_loop_4
; A4E7h. Song 76h, SCC 4 stream.
song_76_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c5h
; A4ECh. Loop or jump target in song 76h.
song_76_loop_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0edh,082h                 ; adsr_attack
	defb 0ebh,084h,032h,004h       ; adsr
	defb 0f0h,00fh,017h            ; pitch_env
	defb 0d6h,004h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 057h
	defb 0f0h,00fh,036h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0d8h                      ; slide_off
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 087h,077h,067h
	defb 0e9h,006h                 ; tempo
	defb 05fh
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h,020h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h,020h,000h
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0bah
	defb 0d1h                      ; octave
	defb 001h,021h,031h
	defb 0e9h,001h                 ; tempo
	defb 0b7h,0a7h,097h
	defb 0e9h,006h                 ; tempo
	defb 0dbh,003h                 ; min_volume
	defb 08fh
	defb 0d8h                      ; slide_off
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 083h
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 087h,0a7h,0b7h
	defb 0e9h,006h                 ; tempo
	defb 083h
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0edh,082h                 ; adsr_attack
	defb 0ebh,082h,032h,004h       ; adsr
	defb 0f0h,00fh,015h            ; pitch_env
	defb 0d6h,004h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 077h
	defb 0f0h,00fh,035h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0d8h                      ; slide_off
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 0a7h,097h,087h
	defb 0e9h,006h                 ; tempo
	defb 07fh
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 040h
	defb 0d1h                      ; octave
	defb 010h,020h,040h,050h,010h,020h,040h,050h
	defb 040h,020h,010h,050h,010h,020h,040h,050h
	defb 040h,020h,010h
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0c9h
	defb 0d1h                      ; octave
	defb 021h,041h,051h
	defb 0e9h,001h                 ; tempo
	defb 0d0h                      ; octave
	defb 017h,007h
	defb 0d1h                      ; octave
	defb 0b7h
	defb 0e9h,006h                 ; tempo
	defb 0dbh,003h                 ; min_volume
	defb 0afh
	defb 0d8h                      ; slide_off
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0a3h
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 0a7h
	defb 0d0h                      ; octave
	defb 007h,017h
	defb 0e9h,006h                 ; tempo
	defb 0d1h                      ; octave
	defb 0a3h
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,02bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d2h                      ; octave
	defb 003h,025h,031h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 000h,020h,030h,050h,060h,080h,060h,072h
	defb 010h,020h,030h,050h,060h,080h,090h,0b0h
	defb 090h,0b2h,050h,060h,080h,090h,0b0h
	defb 0eah,008h                 ; volume
	defb 0d1h                      ; octave
	defb 000h,020h,030h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,00fh,023h            ; pitch_env
	defb 0d6h,006h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 036h,060h,066h,090h,096h
	defb 0d1h                      ; octave
	defb 000h,007h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0fdh                      ; jump
	defw song_76_loop_5
; A630h. Song 76h, SCC 5 stream.
song_76_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c5h
; A635h. Loop or jump target in song 76h.
song_76_loop_6:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,047h,011h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 001h,001h,001h,001h,001h,001h
	defb 0fbh,008h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,047h,011h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 021h,021h,021h,021h,021h,021h
	defb 0fbh,008h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,02bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0d4h                      ; octave
	defb 003h,025h,031h
	defb 0d5h                      ; octave
	defb 0b2h
	defb 0d4h                      ; octave
	defb 000h,020h,030h,050h,060h,080h,060h,072h
	defb 010h,020h,030h,050h,060h,080h,090h,0b0h
	defb 090h,0b2h,050h,060h,080h,090h,0b0h
	defb 0d3h                      ; octave
	defb 000h,020h,030h
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0d3h                      ; octave
	defb 000h,020h
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0d6h,006h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 0b6h,0b0h
	defb 0d2h                      ; octave
	defb 026h,050h,056h,080h,087h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0fdh                      ; jump
	defw song_76_loop_6
; A6C1h. Song 78h, PSG A stream.
song_78_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0eeh,002h                 ; detune
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,084h,013h,0a1h       ; adsr
	defb 0f0h,013h,032h            ; pitch_env
	defb 0d1h                      ; octave
	defb 02fh
	defb 0efh                      ; detune_off
; A6D5h. Loop or jump target in song 78h.
song_78_loop_1:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eeh,003h                 ; detune
	defb 0eah,003h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0f0h,012h,035h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 021h,031h,021h,031h,021h,031h
	defb 0fbh,003h                 ; repeat
	defb 021h,031h,021h,061h,051h,061h
	defb 0f5h                      ; mark
	defb 081h,091h,081h,091h,081h,091h
	defb 0fbh,002h                 ; repeat
	defb 081h,091h,081h,091h,081h,091h,081h,091h
	defb 081h,091h,081h,091h
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,003h                 ; detune
	defb 0eah,003h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0f0h,012h,035h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 021h,031h,021h,031h,021h,031h
	defb 0fbh,003h                 ; repeat
	defb 021h,031h,021h,061h,051h,061h
	defb 0f5h                      ; mark
	defb 081h,091h,081h,091h,081h,091h
	defb 0fbh,002h                 ; repeat
	defb 081h,091h,081h,091h,080h
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,024h,041h       ; adsr
	defb 0f0h,014h,032h            ; pitch_env
	defb 0d0h                      ; octave
	defb 02bh
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0eeh,088h                 ; detune
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,007h,027h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 030h,030h,091h,031h,095h
	defb 0fbh,003h                 ; repeat
	defb 030h,030h,091h,031h,0b1h
	defb 0d4h                      ; octave
	defb 001h,031h
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 020h,020h,081h,021h,085h
	defb 0fbh,004h                 ; repeat
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0eeh,088h                 ; detune
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,007h,027h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 030h,030h,091h,031h,095h
	defb 0fbh,003h                 ; repeat
	defb 030h,030h,091h,031h,0b1h,001h,031h
	defb 0f5h                      ; mark
	defb 020h,020h,081h,021h,085h
	defb 0fbh,003h                 ; repeat
	defb 060h,060h,051h,090h,090h,081h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 0b1h
	defb 0efh                      ; detune_off
	defb 0fdh                      ; jump
	defw song_78_loop_1
; A79Bh. Song 78h, PSG B stream.
song_78_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,087h,043h,0f1h       ; adsr
	defb 0d6h,040h,001h            ; slide_up
	defb 0f0h,013h,033h            ; pitch_env
	defb 0d1h                      ; octave
	defb 067h
	defb 0eah,009h                 ; volume
	defb 0eeh,088h                 ; detune
	defb 0d8h                      ; slide_off
	defb 0ebh,007h,01bh,021h       ; adsr
	defb 0d4h                      ; octave
	defb 020h,030h,060h,050h,090h,080h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 0b0h,080h,090h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0e9h,003h                 ; tempo
	defb 0d3h                      ; octave
	defb 020h,010h,000h
	defb 0d4h                      ; octave
	defb 0b0h,0a0h,090h,080h,070h
	defb 0efh                      ; detune_off
; A7D6h. Loop or jump target in song 78h.
song_78_loop_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c1h
	defb 0eah,004h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0ebh,003h,0b7h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 091h
	defb 0d2h                      ; octave
	defb 021h,081h,051h,061h,081h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 031h,021h,091h,081h,051h
	defb 0d3h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 091h,081h,001h,051h,061h
	defb 0d3h                      ; octave
	defb 091h
	defb 0d2h                      ; octave
	defb 081h,061h,051h
	defb 0d2h                      ; octave
	defb 021h,031h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 021h,081h,051h,061h,081h
	defb 0d3h                      ; octave
	defb 051h
	defb 0d2h                      ; octave
	defb 031h,021h,091h,081h,051h
	defb 0d2h                      ; octave
	defb 061h,051h,091h,081h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0f8h,048h                 ; wave
	defb 0d0h                      ; octave
	defb 061h,051h,091h,081h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c1h
	defb 0eah,004h                 ; volume
	defb 0ebh,003h,0b7h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 091h
	defb 0d2h                      ; octave
	defb 021h,081h,051h,061h,081h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 031h,021h,091h,081h,051h
	defb 0d3h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 091h,081h,001h,051h,061h
	defb 0d3h                      ; octave
	defb 091h
	defb 0d2h                      ; octave
	defb 081h,061h,051h
	defb 0d2h                      ; octave
	defb 021h,031h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 021h,081h,051h,061h,081h
	defb 0d3h                      ; octave
	defb 051h
	defb 0d2h                      ; octave
	defb 031h,021h,091h,081h,051h
	defb 0d1h                      ; octave
	defb 021h,091h,081h,051h,061h,091h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 090h,080h,050h,090h,080h,050h,020h,080h
	defb 050h
	defb 0feh,001h                 ; mode
	defb 0eeh,008h                 ; detune
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,007h,027h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 030h,030h,091h,031h,095h
	defb 0fbh,003h                 ; repeat
	defb 030h,030h,091h,031h,0b1h
	defb 0d4h                      ; octave
	defb 001h,031h
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 020h,020h,081h,021h,085h
	defb 0fbh,004h                 ; repeat
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0eeh,008h                 ; detune
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,007h,027h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 030h,030h,091h,031h,095h
	defb 0fbh,003h                 ; repeat
	defb 030h,030h,091h,031h,0b1h,001h,031h
	defb 0f5h                      ; mark
	defb 020h,020h,081h,021h,085h
	defb 0fbh,003h                 ; repeat
	defb 060h,060h,051h,090h,090h,081h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 0b1h
	defb 0efh                      ; detune_off
	defb 0fdh                      ; jump
	defw song_78_loop_2
; A8CBh. Song 78h, SCC 2 stream.
song_78_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,004h,053h,051h       ; adsr
	defb 0d6h,040h,001h            ; slide_up
	defb 0f0h,013h,032h            ; pitch_env
	defb 0d1h                      ; octave
	defb 067h
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0d8h                      ; slide_off
	defb 0ebh,00bh,02bh,011h       ; adsr
	defb 0d4h                      ; octave
	defb 020h,030h,060h,050h,090h,080h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 0b0h,080h,090h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0e9h,003h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,033h,033h,033h       ; adsr
	defb 0d3h                      ; octave
	defb 020h,010h,000h
	defb 0d4h                      ; octave
	defb 0b0h,0a0h,090h,080h,070h
; A90Ch. Loop or jump target in song 78h.
song_78_loop_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,043h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,091h,033h,011h       ; adsr
	defb 0f0h,012h,035h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 021h,031h,021h,031h,021h,031h
	defb 0fbh,003h                 ; repeat
	defb 021h,031h,021h,061h,051h,061h
	defb 0f5h                      ; mark
	defb 081h,091h,081h,091h,081h,091h
	defb 0fbh,002h                 ; repeat
	defb 0edh,018h                 ; adsr_attack
	defb 081h,091h,081h,091h,081h,091h
	defb 0edh,019h                 ; adsr_attack
	defb 081h,091h,081h,091h,081h,091h
	defb 0feh,001h                 ; mode
	defb 0f8h,043h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,091h,033h,011h       ; adsr
	defb 0f0h,012h,035h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 021h,031h,021h,031h,021h,031h
	defb 0fbh,003h                 ; repeat
	defb 021h,031h,021h,061h,051h,061h
	defb 0f5h                      ; mark
	defb 081h,091h,081h,091h,081h,091h
	defb 0fbh,002h                 ; repeat
	defb 0edh,019h                 ; adsr_attack
	defb 081h,091h,081h,091h,081h,091h
	defb 0f8h,009h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,033h,039h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 020h
	defb 0d4h                      ; octave
	defb 090h,080h,050h,090h,080h,050h,020h,080h
	defb 050h,020h
	defb 0d5h                      ; octave
	defb 090h
	defb 0feh,001h                 ; mode
	defb 0f8h,046h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,01bh,027h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 030h,030h,091h,031h,095h
	defb 0fbh,003h                 ; repeat
	defb 030h,030h,091h
	defb 0d5h                      ; octave
	defb 031h
	defb 0eah,00fh                 ; volume
	defb 0f8h,023h                 ; wave
	defb 0b1h
	defb 0d4h                      ; octave
	defb 001h,031h
	defb 0f8h,046h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 020h,020h,081h,021h,085h
	defb 0fbh,004h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,046h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,01bh,027h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 030h,030h,091h,031h,095h
	defb 0fbh,003h                 ; repeat
	defb 030h,030h,091h,031h
	defb 0f8h,023h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0b1h
	defb 0d4h                      ; octave
	defb 001h,031h
	defb 0f8h,046h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 020h,020h,081h,021h,085h
	defb 0fbh,003h                 ; repeat
	defb 0eah,00fh                 ; volume
	defb 0f8h,023h                 ; wave
	defb 0d5h                      ; octave
	defb 060h,060h,051h,090h,090h,081h
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 0b1h
	defb 0fdh                      ; jump
	defw song_78_loop_3
; A9FEh. Song 78h, SCC 3 stream.
song_78_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,024h,037h,0a1h       ; adsr
	defb 0f0h,013h,022h            ; pitch_env
	defb 0d6h,050h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 09fh
; AA12h. Loop or jump target in song 78h.
song_78_loop_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0ebh,033h,0b7h,003h       ; adsr
	defb 0d3h                      ; octave
	defb 091h
	defb 0d2h                      ; octave
	defb 021h,081h,051h,061h,081h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 031h,021h,091h,081h,051h
	defb 0d3h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 091h,081h,001h,051h,061h
	defb 0d3h                      ; octave
	defb 091h
	defb 0d2h                      ; octave
	defb 081h,061h,051h
	defb 0d2h                      ; octave
	defb 021h,031h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 021h,081h,051h,061h,081h
	defb 0d3h                      ; octave
	defb 051h
	defb 0d2h                      ; octave
	defb 031h,021h,091h,081h,051h
	defb 0f8h,052h                 ; wave
	defb 0d2h                      ; octave
	defb 061h,051h,091h,081h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0f8h,048h                 ; wave
	defb 0d1h                      ; octave
	defb 061h,051h,091h,081h
	defb 0d0h                      ; octave
	defb 001h
	defb 0d1h                      ; octave
	defb 0b1h
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0ebh,033h,0b7h,003h       ; adsr
	defb 0d3h                      ; octave
	defb 091h
	defb 0d2h                      ; octave
	defb 021h,081h,051h,061h,081h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 031h,021h,091h,081h,051h
	defb 0d3h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 091h,081h,001h,051h,061h
	defb 0d3h                      ; octave
	defb 091h
	defb 0d2h                      ; octave
	defb 081h,061h,051h
	defb 0d2h                      ; octave
	defb 021h,031h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 021h,081h,051h,061h,081h
	defb 0d3h                      ; octave
	defb 051h
	defb 0d2h                      ; octave
	defb 031h,021h,091h,081h,051h
	defb 0f8h,019h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,057h,003h       ; adsr
	defb 0d1h                      ; octave
	defb 021h,091h,081h,051h,061h,091h
	defb 0f8h,047h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,033h,0b7h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 090h,080h,050h,090h,080h,050h,020h,080h
	defb 050h,020h
	defb 0d3h                      ; octave
	defb 090h
	defb 0feh,001h                 ; mode
	defb 0f8h,02ah                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,004h                 ; volume
	defb 0ebh,033h,0b7h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 030h,050h,060h,080h,090h
	defb 0d3h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 050h,060h,030h,050h,060h
	defb 0d3h                      ; octave
	defb 030h
	defb 0d2h                      ; octave
	defb 080h,090h,060h,080h,050h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 030h,050h,060h,030h,080h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 030h,050h,060h,080h,090h
	defb 0d3h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 050h,060h,030h,050h,060h
	defb 0d3h                      ; octave
	defb 030h
	defb 0d2h                      ; octave
	defb 080h,090h,060h,080h,050h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 030h,050h,060h,030h,080h
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,02ah                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,004h                 ; volume
	defb 0ebh,033h,0b7h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 030h,050h,060h,080h,090h
	defb 0d3h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 050h,060h,030h,050h,060h
	defb 0d3h                      ; octave
	defb 030h
	defb 0d2h                      ; octave
	defb 080h,090h,060h,080h,050h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 030h,050h,060h,030h,080h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 030h,050h,060h,080h,090h
	defb 0d3h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 050h,060h,030h,050h,060h
	defb 0d3h                      ; octave
	defb 030h
	defb 0d2h                      ; octave
	defb 080h,090h,060h,080h,050h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 030h,050h,060h,030h,080h
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_78_loop_4
; AB70h. Song 78h, SCC 4 stream.
song_78_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,024h,047h,0a1h       ; adsr
	defb 0f0h,013h,032h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,030h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 03fh
	defb 0f0h,000h                 ; pitch_env
; AB88h. Loop or jump target in song 78h.
song_78_loop_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0edh,025h                 ; adsr_attack
	defb 0ebh,087h,029h,091h       ; adsr
	defb 0d4h                      ; octave
	defb 023h
	defb 0edh,02ah                 ; adsr_attack
	defb 037h,093h,087h,033h,063h,05fh
	defb 0edh,062h                 ; adsr_attack
	defb 0eah,00fh                 ; volume
	defb 02fh
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0edh,025h                 ; adsr_attack
	defb 0ebh,087h,029h,091h       ; adsr
	defb 0d4h                      ; octave
	defb 023h
	defb 0edh,02ah                 ; adsr_attack
	defb 037h,093h,087h,033h,063h,02fh
	defb 0f8h,050h                 ; wave
	defb 0dbh,005h                 ; min_volume
	defb 0dch                      ; min_volume_off
	defb 0ebh,053h,03ah,002h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 021h,091h,081h,051h,061h,091h
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,032h,027h,091h       ; adsr
	defb 0f0h,014h,042h            ; pitch_env
	defb 0d6h,040h,001h            ; slide_up
	defb 0d0h                      ; octave
	defb 02bh
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0dch                      ; min_volume_off
	defb 0feh,001h                 ; mode
	defb 0f8h,012h                 ; wave
	defb 0f0h,000h                 ; pitch_env
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,033h,011h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 051h,061h,051h,061h,051h,061h
	defb 0fbh,003h                 ; repeat
	defb 081h,091h,081h,091h,081h,091h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0fbh,004h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,011h                 ; wave
	defb 0f0h,000h                 ; pitch_env
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,033h,011h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 051h,061h,051h,061h,051h,061h
	defb 0fbh,003h                 ; repeat
	defb 081h,091h,081h,091h,081h,091h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0fbh,004h                 ; repeat
	defb 0fdh                      ; jump
	defw song_78_loop_5
; AC46h. Song 78h, SCC 5 stream.
song_78_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,024h,047h,0a1h       ; adsr
	defb 0f0h,013h,032h            ; pitch_env
	defb 0d6h,040h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 02fh
	defb 0f0h,000h                 ; pitch_env
; AC5Ch. Loop or jump target in song 78h.
song_78_loop_6:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eeh,08dh                 ; detune
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,086h,016h,0f1h       ; adsr
	defb 0d4h                      ; octave
	defb 025h,037h,093h,087h,033h,063h,05fh
	defb 0edh,062h                 ; adsr_attack
	defb 0eah,00ah                 ; volume
	defb 02dh
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eeh,08dh                 ; detune
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,086h,016h,0f1h       ; adsr
	defb 0d4h                      ; octave
	defb 025h,037h,093h,087h,033h,063h,02dh
	defb 0f8h,050h                 ; wave
	defb 0c1h
	defb 0ebh,043h,03ah,002h       ; adsr
	defb 0eah,00bh                 ; volume
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 021h,091h,081h,051h,060h
	defb 0f8h,002h                 ; wave
	defb 0efh                      ; detune_off
	defb 0eah,00ah                 ; volume
	defb 0ebh,032h,027h,091h       ; adsr
	defb 0f0h,014h,042h            ; pitch_env
	defb 0d6h,040h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 09bh
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0feh,001h                 ; mode
	defb 0f8h,012h                 ; wave
	defb 0f0h,000h                 ; pitch_env
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eeh,082h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,012h,0f1h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 051h,061h,051h,061h,051h,061h
	defb 0fbh,003h                 ; repeat
	defb 081h,091h,081h,091h,081h,091h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0fbh,003h                 ; repeat
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0f8h,011h                 ; wave
	defb 0f0h,000h                 ; pitch_env
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eeh,082h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,012h,0f1h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 051h,061h,051h,061h,051h,061h
	defb 0fbh,003h                 ; repeat
	defb 081h,091h,081h,091h,081h,091h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0fbh,003h                 ; repeat
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0efh                      ; detune_off
	defb 0fdh                      ; jump
	defw song_78_loop_6
; AD33h. Song 7Fh, PSG A stream.
song_7f_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,00bh                 ; tempo
	defb 0a0h,0b0h,000h,0a0h,0b0h,000h,010h,000h
	defb 000h,010h,020h,000h,0a0h,0b0h,000h,0a0h
	defb 0b0h,000h,010h,000h,000h,010h,020h,000h
	defb 063h,000h,000h,010h,000h,000h,010h,000h
	defb 000h,010h,000h,000h,010h,000h,000h,010h
	defb 000h,000h,010h,020h,000h
	defb 0fdh                      ; jump
	defw song_7f_psg_a
; AD67h. Song 7Fh, PSG B stream.
song_7f_psg_b:
	defb 0feh,001h                 ; mode
	defb 0d9h,0d6h,001h,001h       ; glide
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,011h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,026h,003h       ; adsr
	defb 0e9h,00bh                 ; tempo
	defb 0eeh,001h                 ; detune
	defb 0c1h
; AD7Fh. Loop or jump target in song 7Fh.
song_7f_loop_1:
	defb 0d1h                      ; octave
	defb 000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,030h,0a0h,050h
	defb 0fdh                      ; jump
	defw song_7f_loop_1
; AD8Bh. Song 7Fh, SCC 2 stream.
song_7f_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f1h,023h,02ah,001h,004h  ; wave_morph
	defb 0d9h,0d6h,010h,002h       ; glide
	defb 0e9h,00bh                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,01ah,037h,031h       ; adsr
	defb 0d4h                      ; octave
	defb 000h,001h,000h,001h,001h,031h,051h,000h
	defb 001h,000h,001h,001h,031h,051h,061h,0c7h
	defb 0c5h,0c1h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 070h,030h
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 0a1h
	defb 0fdh                      ; jump
	defw song_7f_scc_2
; ADBEh. Song 7Fh, SCC 3 stream.
song_7f_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,004h                 ; tempo
	defb 0c0h
	defb 0d9h,0d6h,010h,003h       ; glide
	defb 0e9h,00bh                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,009h,027h,001h       ; adsr
; ADD1h. Loop or jump target in song 7Fh.
song_7f_loop_2:
	defb 0eeh,010h                 ; detune
	defb 0d4h                      ; octave
	defb 000h,001h,000h,001h,001h,031h,051h,000h
	defb 001h,000h,001h,001h,031h,051h,061h,0c7h
	defb 0c5h,0c1h
	defb 0eeh,088h                 ; detune
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 070h,030h
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 0a1h
	defb 0fdh                      ; jump
	defw song_7f_loop_2
; ADF4h. Song 7Fh, SCC 4 stream.
song_7f_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,01dh                 ; wave
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,011h            ; pitch_env
	defb 0e9h,00bh                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,089h,026h,001h       ; adsr
	defb 0d1h                      ; octave
	defb 001h,071h,0a1h
	defb 0fdh                      ; jump
	defw song_7f_scc_4
; AE12h. Song 7Fh, SCC 5 stream.
song_7f_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,01dh                 ; wave
	defb 0d9h,0d6h,001h,001h       ; glide
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,011h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,089h,026h,001h       ; adsr
	defb 0e9h,00bh                 ; tempo
	defb 0c0h
; AE2Ah. Loop or jump target in song 7Fh.
song_7f_loop_3:
	defb 0d1h                      ; octave
	defb 0d0h                      ; octave
	defb 001h
	defb 0d1h                      ; octave
	defb 031h,051h
	defb 0fdh                      ; jump
	defw song_7f_loop_3
; AE33h. Song 9Ah, PSG A stream.
song_9a_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 010h,010h,021h
	defb 0fbh,01dh                 ; repeat
	defb 010h,010h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 074h,085h,094h
	defb 0e9h,008h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 070h
	defb 0fbh,008h                 ; repeat
	defb 0a0h,000h,000h,000h,020h
	defb 0f5h                      ; mark
	defb 000h
	defb 0fbh,007h                 ; repeat
	defb 020h,000h,000h,000h,0a0h,0a0h,000h,000h
	defb 020h
	defb 0f5h                      ; mark
	defb 000h
	defb 0fbh,007h                 ; repeat
	defb 020h,000h,000h,000h,0a0h,000h,000h,000h
	defb 020h
	defb 0f5h                      ; mark
	defb 000h
	defb 0fbh,007h                 ; repeat
	defb 020h,000h,000h,000h
	defb 0f5h                      ; mark
	defb 0a0h,0a0h,000h,000h,020h,000h,000h,000h
	defb 0fbh,002h                 ; repeat
	defb 0a0h,000h,000h,000h,020h
	defb 0f5h                      ; mark
	defb 000h
	defb 0fbh,007h                 ; repeat
	defb 020h,000h,000h,000h,0a0h,0a0h,000h,000h
	defb 020h
	defb 0f5h                      ; mark
	defb 000h
	defb 0fbh,007h                 ; repeat
	defb 020h,000h,000h,000h,0a0h,000h,000h,000h
	defb 020h
	defb 0f5h                      ; mark
	defb 000h
	defb 0fbh,007h                 ; repeat
	defb 020h,000h,000h,000h
	defb 0e9h,004h                 ; tempo
	defb 070h,070h,0a1h,0a1h,070h,070h,071h,071h
	defb 071h,071h,090h,090h,091h,091h,091h,091h
	defb 091h,0a1h,0a1h
; AEBBh. Loop or jump target in song 9Ah.
song_9a_loop_1:
	defb 0f5h                      ; mark
	defb 0b7h,077h,0b1h,0a5h,077h
	defb 0fbh,003h                 ; repeat
	defb 0b7h,077h,070h,070h,0a1h,0a1h,070h,070h
	defb 0a1h,0a1h,071h,0a1h
	defb 0f5h                      ; mark
	defb 0b7h,077h,0b1h,0a5h,077h
	defb 0fbh,003h                 ; repeat
	defb 070h,070h,0a1h,0a1h,070h,070h,0a1h,0a1h
	defb 070h,070h,0a1h
	defb 0d1h                      ; octave
	defb 060h,070h,081h,091h,091h
	defb 0d0h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 071h
	defb 0d0h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 060h,070h,080h
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b7h,073h,0a1h,0a3h,005h,073h,023h
	defb 0fbh,003h                 ; repeat
	defb 0b7h,073h,0a1h,0a3h,001h,0a3h,071h,071h
	defb 071h,071h
	defb 0f5h                      ; mark
	defb 0b7h,077h,0a1h,0a3h,0a1h,073h,023h
	defb 0fbh,002h                 ; repeat
	defb 0b5h,0a1h,073h,073h,0b5h,0a1h,073h,023h
	defb 0b5h,0a1h,073h,0a3h,071h,071h,071h,071h
	defb 0d1h                      ; octave
	defb 061h,071h,081h,091h
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b7h,073h,0a1h,0a3h,005h,073h,023h
	defb 0fbh,003h                 ; repeat
	defb 0b7h,073h,0a1h,0a3h,001h,0a3h,071h,071h
	defb 071h,071h
	defb 0f5h                      ; mark
	defb 0b7h,077h,0a1h,0a3h,0a1h,073h,023h
	defb 0fbh,003h                 ; repeat
	defb 0b7h,077h,071h,075h,071h,071h,071h,071h
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b7h,077h,0a1h,0b5h,077h
	defb 0fbh,003h                 ; repeat
	defb 0b7h,073h,0b3h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 094h,065h,074h,084h,095h,094h
	defb 0e9h,004h                 ; tempo
	defb 0d0h                      ; octave
	defb 051h,065h
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b7h,077h,0a1h,0a5h,077h
	defb 0fbh,002h                 ; repeat
	defb 0b7h,073h,0b3h,090h,090h,091h,091h,090h
	defb 090h,091h,090h,090h,091h,091h,070h,070h
	defb 0a1h,071h,070h,070h,091h,0a1h,091h,0a1h
	defb 071h,0a1h,0a1h,071h,0a0h,0a0h,0a1h,071h
	defb 0a1h
	defb 0fdh                      ; jump
	defw song_9a_loop_1
; AF94h. Song 9Ah, PSG B stream.
song_9a_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,006h                 ; volume
	defb 0f0h,002h,096h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 08fh,0afh,0bfh
	defb 0d2h                      ; octave
	defb 017h,030h,010h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h,08fh,0afh,0bfh
	defb 0d2h                      ; octave
	defb 017h
	defb 0d1h                      ; octave
	defb 030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_1
	defb 0f9h                      ; call
	defw song_9a_phrase_1
; AFD2h. Loop or jump target in song 9Ah.
song_9a_loop_2:
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 083h,083h,080h,082h,083h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 063h,063h,060h,062h,063h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 083h,083h,080h,082h,083h
	defb 0fbh,002h                 ; repeat
	defb 063h,063h,060h,062h,063h,060h,060h,061h
	defb 060h,060h,061h,060h,060h,060h,060h,060h
	defb 060h,060h,060h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_2
	defb 0d4h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_3
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h,061h,062h,061h
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 0b0h,0a0h,080h,060h,040h,030h,010h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_2
	defb 0f9h                      ; call
	defw song_9a_phrase_4
	defb 0d4h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_5
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d3h                      ; octave
	defb 011h
	defb 0d4h                      ; octave
	defb 080h,060h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 080h,060h,081h
	defb 0d3h                      ; octave
	defb 061h
	defb 0d4h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d3h                      ; octave
	defb 011h
	defb 0d4h                      ; octave
	defb 080h,060h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 080h,060h,081h
	defb 0d3h                      ; octave
	defb 061h
	defb 0d4h                      ; octave
	defb 080h,060h,081h,0b0h,0b2h
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d3h                      ; octave
	defb 011h
	defb 0d4h                      ; octave
	defb 080h,060h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 080h,060h,081h
	defb 0d3h                      ; octave
	defb 061h
	defb 0d4h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d3h                      ; octave
	defb 011h
	defb 0d4h                      ; octave
	defb 080h,060h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 080h,060h,081h
	defb 0d3h                      ; octave
	defb 061h,030h,010h
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0fdh                      ; jump
	defw song_9a_loop_2
; B0C8h. Song 9Ah, PSG C stream.
song_9a_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0c1h
	defb 0eah,005h                 ; volume
	defb 0f0h,002h,096h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 08fh,0afh,0bfh
	defb 0d2h                      ; octave
	defb 017h,030h,010h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h,08fh,0afh,0bfh
	defb 0d2h                      ; octave
	defb 017h
	defb 0d1h                      ; octave
	defb 030h,090h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0d4h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_1
	defb 0f9h                      ; call
	defw song_9a_phrase_1
; B105h. Loop or jump target in song 9Ah.
song_9a_loop_3:
	defb 0ech                      ; adsr_off
	defb 0c1h
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,094h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 08bh,081h,0a1h,0b5h,0a9h,085h,069h,045h
	defb 035h,013h,08bh,081h,0a1h,0b7h
	defb 0d1h                      ; octave
	defb 013h
	defb 0d2h                      ; octave
	defb 083h,0b5h,0a9h,080h,086h,065h
	defb 0ech                      ; adsr_off
	defb 0c1h
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 047h,087h
	defb 0d1h                      ; octave
	defb 010h,011h
	defb 0d2h                      ; octave
	defb 0b0h,0b1h
	defb 0d1h                      ; octave
	defb 010h,011h
	defb 0d2h                      ; octave
	defb 0b0h,0b1h,080h,080h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d3h                      ; octave
	defb 037h,067h
	defb 0d2h                      ; octave
	defb 0b0h,0b1h,0a0h,0a1h,0b0h,0b1h,0a0h,0a1h
	defb 0b0h,0a0h,080h,060h
	defb 0d3h                      ; octave
	defb 0bfh
	defb 0d2h                      ; octave
	defb 037h,087h,085h,069h,045h,067h
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0c1h
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 012h
	defb 0d3h                      ; octave
	defb 082h
	defb 0d2h                      ; octave
	defb 012h,042h
	defb 0d3h                      ; octave
	defb 080h,0b0h
	defb 0d2h                      ; octave
	defb 010h,030h
	defb 0d8h                      ; slide_off
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,0b1h,0a0h,080h,060h,0a0h,080h
	defb 060h,081h,060h,040h,010h
	defb 0d2h                      ; octave
	defb 032h
	defb 0d3h                      ; octave
	defb 0a2h
	defb 0d2h                      ; octave
	defb 032h,062h
	defb 0d3h                      ; octave
	defb 060h,0a0h
	defb 0d2h                      ; octave
	defb 011h
	defb 0d1h                      ; octave
	defb 030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,080h,0a0h,0b0h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 030h,060h,080h,0a0h,08fh,085h,0b5h,083h
	defb 0a7h,087h,067h,0a5h
	defb 0ech                      ; adsr_off
	defb 0c1h
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,024h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 060h,062h
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 061h,030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h
	defb 0fdh                      ; jump
	defw song_9a_loop_3
; B233h. Song 9Ah, SCC 1 stream.
song_9a_scc_1:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0f8h,023h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0d6h,030h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 080h,080h,081h,080h,080h,081h,080h,080h
	defb 081h,080h,080h,080h,080h
	defb 0fbh,007h                 ; repeat
	defb 080h,080h,081h,080h,080h,081h
	defb 0eah,00bh                 ; volume
	defb 0d4h                      ; octave
	defb 030h,010h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h,0c2h
	defb 0f8h,011h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,026h                 ; adsr_attack
	defb 0ebh,087h,01bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,094h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 08bh,081h,0a1h,0b5h,0a9h,085h,069h,045h
	defb 035h,013h,08bh,081h,0a1h,0b7h
	defb 0d2h                      ; octave
	defb 013h
	defb 0d3h                      ; octave
	defb 083h,0b5h,0a9h,084h
	defb 0e9h,004h                 ; tempo
	defb 0feh,004h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0d1h                      ; octave
	defb 030h,030h,031h,031h,041h,041h,051h
	defb 0feh,001h                 ; mode
	defb 0c3h
; B2A3h. Loop or jump target in song 9Ah.
song_9a_loop_4:
	defb 0e9h,008h                 ; tempo
	defb 0f8h,00dh                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_9a_phrase_6
	defb 080h
	defb 0d5h                      ; octave
	defb 080h
	defb 0d4h                      ; octave
	defb 030h
	defb 0d5h                      ; octave
	defb 080h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_9a_phrase_7
	defb 060h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 060h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_9a_phrase_6
	defb 080h
	defb 0d5h                      ; octave
	defb 080h
	defb 0d4h                      ; octave
	defb 030h
	defb 0d5h                      ; octave
	defb 080h
	defb 0fbh,002h                 ; repeat
	defb 0f9h                      ; call
	defw song_9a_phrase_7
	defb 060h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 060h,060h,060h
	defb 0d4h                      ; octave
	defb 060h,030h
	defb 0d5h                      ; octave
	defb 060h,060h
	defb 0d4h                      ; octave
	defb 060h,030h
	defb 0d4h                      ; octave
	defb 010h,030h,040h,060h,080h,0a0h,0b0h
	defb 0d3h                      ; octave
	defb 010h
	defb 0e9h,001h                 ; tempo
	defb 0f8h,054h                 ; wave
	defb 0eah,004h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f9h                      ; call
	defw song_9a_phrase_8
	defb 0eah,002h                 ; volume
	defb 0f9h                      ; call
	defw song_9a_phrase_8
	defb 0eah,004h                 ; volume
	defb 0f9h                      ; call
	defw song_9a_phrase_9
	defb 0eah,002h                 ; volume
	defb 0f9h                      ; call
	defw song_9a_phrase_8
	defb 0f8h,00dh                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0e9h,008h                 ; tempo
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_9a_phrase_6
	defb 080h
	defb 0d5h                      ; octave
	defb 080h
	defb 0d4h                      ; octave
	defb 030h,080h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_9a_phrase_7
	defb 060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0fbh,002h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 0f8h,054h                 ; wave
	defb 0eah,004h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f9h                      ; call
	defw song_9a_phrase_8
	defb 0eah,002h                 ; volume
	defb 0f9h                      ; call
	defw song_9a_phrase_8
	defb 0eah,004h                 ; volume
	defb 0f9h                      ; call
	defw song_9a_phrase_9
	defb 0eah,002h                 ; volume
	defb 0f9h                      ; call
	defw song_9a_phrase_8
	defb 0f8h,00dh                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0e9h,008h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 040h,040h,0b0h
	defb 0d4h                      ; octave
	defb 040h
	defb 0fbh,003h                 ; repeat
	defb 040h
	defb 0d5h                      ; octave
	defb 040h,0b0h,040h
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 040h,040h,0b0h
	defb 0d4h                      ; octave
	defb 040h
	defb 0fbh,003h                 ; repeat
	defb 040h
	defb 0d5h                      ; octave
	defb 040h,0b0h,040h
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 060h,060h
	defb 0d4h                      ; octave
	defb 010h,060h
	defb 0fbh,003h                 ; repeat
	defb 060h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 060h
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 060h,060h
	defb 0d4h                      ; octave
	defb 010h,060h
	defb 0fbh,002h                 ; repeat
	defb 0ebh,00ah,03bh,041h       ; adsr
	defb 060h,062h,063h
	defb 0e9h,008h                 ; tempo
	defb 0f8h,051h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,01ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 033h
	defb 0fbh,00fh                 ; repeat
	defb 0f8h,046h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d4h                      ; octave
	defb 0b0h,0b2h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,051h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,01ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 033h
	defb 0fbh,00eh                 ; repeat
	defb 030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0fdh                      ; jump
	defw song_9a_loop_4
; B3DCh. Song 9Ah, SCC 2 stream.
song_9a_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0f1h,011h,048h,001h,010h  ; wave_morph
	defb 0eah,00dh                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f0h,002h,093h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 08fh,0afh,0bfh
	defb 0d1h                      ; octave
	defb 017h,030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h,08fh,0afh,0bfh
	defb 0d1h                      ; octave
	defb 017h
	defb 0eah,00bh                 ; volume
	defb 0d1h                      ; octave
	defb 030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0f6h                      ; morph_off
	defb 0f8h,011h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f0h,002h,094h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 08bh,081h,0a1h,0b5h,0a9h,085h,069h,045h
	defb 035h,013h,08bh,081h,0a1h,0b7h
	defb 0d2h                      ; octave
	defb 013h
	defb 0d3h                      ; octave
	defb 083h,0b5h,0a9h,085h,0a9h
	defb 0f6h                      ; morph_off
; B444h. Loop or jump target in song 9Ah.
song_9a_loop_5:
	defb 0f6h                      ; morph_off
	defb 0f8h,011h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f0h,002h,094h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 08bh,081h,0a1h,0b5h,0a9h,085h,069h,045h
	defb 035h,013h,08bh,081h,0a1h,0b7h
	defb 0d1h                      ; octave
	defb 013h
	defb 0d2h                      ; octave
	defb 083h,0b5h,0a9h,080h,086h,067h
	defb 0f8h,012h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f0h,002h,042h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 047h,087h
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,02bh,011h       ; adsr
	defb 0d1h                      ; octave
	defb 010h,011h
	defb 0d2h                      ; octave
	defb 0b0h,0b1h
	defb 0d1h                      ; octave
	defb 010h,011h
	defb 0d2h                      ; octave
	defb 0b0h,0b1h,080h,080h
	defb 0d1h                      ; octave
	defb 011h
	defb 0eah,00ch                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0d3h                      ; octave
	defb 037h,067h
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,02bh,011h       ; adsr
	defb 0d2h                      ; octave
	defb 0b0h,0b1h,0a0h,0a1h,0b0h,0b1h,0a0h,0a1h
	defb 0b0h,0a0h,080h,060h
	defb 0eah,00ch                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0d3h                      ; octave
	defb 0bfh
	defb 0d2h                      ; octave
	defb 037h,087h,085h,069h,045h,069h
	defb 0eah,00bh                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 012h
	defb 0d3h                      ; octave
	defb 082h
	defb 0d2h                      ; octave
	defb 012h,042h
	defb 0d3h                      ; octave
	defb 080h,0b0h
	defb 0d2h                      ; octave
	defb 010h,030h
	defb 0d8h                      ; slide_off
	defb 0f8h,015h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,089h,02bh,031h       ; adsr
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,0b1h,0a0h,080h,060h,0a0h,080h
	defb 060h,081h,060h,040h,010h
	defb 0f8h,012h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0d2h                      ; octave
	defb 032h
	defb 0d3h                      ; octave
	defb 0a2h
	defb 0d2h                      ; octave
	defb 032h,062h
	defb 0d3h                      ; octave
	defb 060h,0a0h
	defb 0d2h                      ; octave
	defb 011h
	defb 0f8h,015h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,089h,02bh,031h       ; adsr
	defb 0d1h                      ; octave
	defb 030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,080h,0a0h,0b0h
	defb 0d1h                      ; octave
	defb 011h
	defb 0f8h,011h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0d2h                      ; octave
	defb 030h,060h,080h,0a0h
	defb 0eah,00ch                 ; volume
	defb 08fh,085h,0b5h,083h,0a7h,087h,067h,0a7h
	defb 0f8h,054h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0ebh,01ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 083h
	defb 0fbh,00fh                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0f0h,002h,034h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 060h,062h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0ebh,01ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 083h
	defb 0fbh,00ah                 ; repeat
	defb 0feh,004h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0d1h                      ; octave
	defb 0e9h,004h                 ; tempo
	defb 030h,030h,031h,031h,030h,030h,041h,040h
	defb 040h,041h,041h
	defb 0e9h,008h                 ; tempo
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0ebh,01ah,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 083h,083h
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0eah,00dh                 ; volume
	defb 0f8h,042h                 ; wave
	defb 0d4h                      ; octave
	defb 030h,010h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0fdh                      ; jump
	defw song_9a_loop_5
; B5ADh. Song 9Ah, SCC 3 stream.
song_9a_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0eeh,091h                 ; detune
	defb 0f8h,046h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,03bh,021h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 080h,080h,081h,080h,080h,081h,080h,080h
	defb 081h,080h,080h,080h,080h
	defb 0fbh,007h                 ; repeat
	defb 080h,080h,081h,080h,080h,081h
	defb 0eah,00bh                 ; volume
	defb 0d4h                      ; octave
	defb 030h,010h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0f8h,046h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_1
	defb 0f9h                      ; call
	defw song_9a_phrase_1
; B5F3h. Loop or jump target in song 9Ah.
song_9a_loop_6:
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 083h,083h,080h,082h,083h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 063h,063h,060h,062h,063h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 083h,083h,080h,082h,083h
	defb 0fbh,002h                 ; repeat
	defb 063h,063h,060h,062h,063h,060h,060h,061h
	defb 060h,060h,061h,060h,060h,060h,060h,060h
	defb 060h,060h,060h
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_2
	defb 0d5h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_3
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 060h,061h,062h,061h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 0b0h,0a0h,080h,060h,040h,030h,010h
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_2
	defb 0f9h                      ; call
	defw song_9a_phrase_4
	defb 0d5h                      ; octave
	defb 0f9h                      ; call
	defw song_9a_phrase_5
	defb 0f8h,046h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 080h,060h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 080h,060h,081h
	defb 0d4h                      ; octave
	defb 061h
	defb 0d5h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 080h,060h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 080h,060h,081h
	defb 0d4h                      ; octave
	defb 061h
	defb 0d5h                      ; octave
	defb 080h,060h,081h,0b0h,0b2h
	defb 0f8h,046h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 080h,060h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 080h,060h,081h
	defb 0d4h                      ; octave
	defb 061h
	defb 0d5h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 080h,060h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 080h,060h,081h
	defb 0d4h                      ; octave
	defb 061h,030h,010h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0fdh                      ; jump
	defw song_9a_loop_6
; B6EFh. Song 9Ah, SCC 4 stream.
song_9a_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0f8h,011h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,091h       ; adsr
	defb 0dbh,005h                 ; min_volume
	defb 0f0h,002h,096h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d4h                      ; octave
	defb 08fh,0afh,0bfh
	defb 0d3h                      ; octave
	defb 017h,030h,010h
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h,08fh,0afh,0bfh
	defb 0d3h                      ; octave
	defb 017h
	defb 0eah,00ah                 ; volume
	defb 0d2h                      ; octave
	defb 030h,010h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0f8h,015h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,028h                 ; adsr_attack
	defb 0ebh,087h,02bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,092h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0f9h                      ; call
	defw song_9a_phrase_10
; B73Eh. Loop or jump target in song 9Ah.
song_9a_loop_7:
	defb 0f8h,011h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,02bh,0d1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,094h            ; pitch_env
	defb 0d6h,020h,001h            ; slide_up
	defb 0f9h                      ; call
	defw song_9a_phrase_11
	defb 0f8h,002h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d3h                      ; octave
	defb 060h,080h,0a0h,0b0h
	defb 0d2h                      ; octave
	defb 010h,030h,040h,060h
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,01bh                 ; adsr_attack
	defb 0ebh,089h,02bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,042h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0f9h                      ; call
	defw song_9a_phrase_12
	defb 0f0h,002h,076h            ; pitch_env
	defb 0ebh,089h,02bh,0c1h       ; adsr
	defb 03fh,087h,0b7h,0b5h,0a9h,085h,0a9h
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,02bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,041h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0f9h                      ; call
	defw song_9a_phrase_13
	defb 0d1h                      ; octave
	defb 017h
	defb 0f8h,011h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,051h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,024h            ; pitch_env
	defb 0d6h,006h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d2h                      ; octave
	defb 011h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 031h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 061h
	defb 0d3h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d2h                      ; octave
	defb 011h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 031h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 061h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0d2h                      ; octave
	defb 0b0h,0b2h
	defb 0f8h,011h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d2h                      ; octave
	defb 011h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 031h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 061h
	defb 0d3h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d2h                      ; octave
	defb 011h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 031h
	defb 0d3h                      ; octave
	defb 080h,060h,081h
	defb 0d2h                      ; octave
	defb 061h,030h,010h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h
	defb 0fdh                      ; jump
	defw song_9a_loop_7
; B832h. Song 9Ah, SCC 5 stream.
song_9a_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0f8h,011h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,026h                 ; adsr_attack
	defb 0ebh,087h,01bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,096h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 08fh,0afh,0bfh
	defb 0d2h                      ; octave
	defb 017h,030h,010h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h,08fh,0afh,0bfh
	defb 0d2h                      ; octave
	defb 015h
	defb 0eah,009h                 ; volume
	defb 0d1h                      ; octave
	defb 030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h,0c1h
	defb 0f8h,015h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,087h,01bh,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,092h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0f9h                      ; call
	defw song_9a_phrase_10
; B885h. Loop or jump target in song 9Ah.
song_9a_loop_8:
	defb 0f8h,011h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,087h,01bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,094h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0f9h                      ; call
	defw song_9a_phrase_11
	defb 0f8h,002h                 ; wave
	defb 0eah,005h                 ; volume
	defb 0d3h                      ; octave
	defb 060h,080h,0a0h,0b0h
	defb 0d2h                      ; octave
	defb 010h,030h,0c1h
	defb 0f8h,002h                 ; wave
	defb 0eah,005h                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,087h,01bh,0c1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,094h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 012h
	defb 0d3h                      ; octave
	defb 082h
	defb 0d2h                      ; octave
	defb 012h,042h,030h,040h
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,02bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 040h,041h,030h,031h,040h,041h,030h,031h
	defb 010h,010h,041h,0c1h
	defb 0eah,005h                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,087h,01bh,071h       ; adsr
	defb 0d3h                      ; octave
	defb 0b2h,062h,0b2h
	defb 0d2h                      ; octave
	defb 032h,010h,030h
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,02bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 030h,031h,010h,011h,030h,031h,010h,011h
	defb 030h,010h
	defb 0d3h                      ; octave
	defb 0b0h,0a0h
	defb 0eah,005h                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,087h,01bh,0b1h       ; adsr
	defb 0c1h
	defb 0f0h,002h,076h            ; pitch_env
	defb 0d2h                      ; octave
	defb 03fh,087h,0b7h,0b5h,0a9h,085h,0a7h,0c1h
	defb 0f8h,002h                 ; wave
	defb 0eah,005h                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,087h,01bh,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,042h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0f9h                      ; call
	defw song_9a_phrase_13
	defb 0d1h                      ; octave
	defb 015h
	defb 0f8h,011h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,03bh,041h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,024h            ; pitch_env
	defb 0d6h,006h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0d3h                      ; octave
	defb 060h,062h
	defb 0f8h,011h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 080h,060h,081h,0b1h,080h,060h,081h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 061h
	defb 0d2h                      ; octave
	defb 080h,060h,081h,0b0h,0a0h,080h,060h,080h
	defb 060h,081h,0b1h,080h,060h,081h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 080h,060h,081h
	defb 0d1h                      ; octave
	defb 061h,030h,010h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d2h                      ; octave
	defb 0b0h,0a0h,0b0h,0a0h,0c1h
	defb 0fdh                      ; jump
	defw song_9a_loop_8
; B9BFh. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_1:
	defb 0f5h                      ; mark
	defb 080h,080h,081h,080h,080h,081h,080h,080h
	defb 081h,080h,080h,080h,080h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 060h,060h,061h,060h,060h,061h,060h,060h
	defb 061h,060h,060h,060h,060h
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; B9E0h. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_2:
	defb 0f5h                      ; mark
	defb 010h,011h,010h,011h,010h,011h,010h,011h
	defb 010h,010h,010h,010h
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; B9F0h. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_3:
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0b1h,0b0h,0b1h
	defb 0b0h,0b0h,0b0h,0b0h,0b0h,0b1h,0b0h,0b1h
	defb 0b0h,0b1h,0b0h,0b1h,0b0h,0a0h,080h,060h
	defb 0f5h                      ; mark
	defb 080h,080h,081h
	defb 0fbh,008h                 ; repeat
	defb 060h,061h,062h,061h,060h,010h,030h,040h
	defb 060h,0a0h,0b0h
	defb 0fah                      ; return
; BA1Ah. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_4:
	defb 0f5h                      ; mark
	defb 030h,031h,030h,031h,030h,031h,030h,031h
	defb 030h,030h,030h,030h
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; BA2Ah. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_5:
	defb 0f5h                      ; mark
	defb 040h,040h,041h,040h,040h,041h,040h,040h
	defb 041h,040h,040h,040h,040h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 060h,060h,061h,060h,060h,061h,060h,060h
	defb 061h,060h,060h,060h,060h
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; BA4Bh. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_6:
	defb 0d5h                      ; octave
	defb 080h,080h
	defb 0d4h                      ; octave
	defb 030h,080h
	defb 0d5h                      ; octave
	defb 080h,080h
	defb 0d4h                      ; octave
	defb 030h,080h
	defb 0d5h                      ; octave
	defb 080h,080h
	defb 0d4h                      ; octave
	defb 030h,080h
	defb 0fah                      ; return
; BA5Eh. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_7:
	defb 0d5h                      ; octave
	defb 060h,060h
	defb 0d4h                      ; octave
	defb 010h,060h
	defb 0d5h                      ; octave
	defb 060h,060h
	defb 0d4h                      ; octave
	defb 010h,060h
	defb 0d5h                      ; octave
	defb 060h,060h
	defb 0d4h                      ; octave
	defb 010h,060h
	defb 0fah                      ; return
; BA71h. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_8:
	defb 0d2h                      ; octave
	defb 014h,025h,034h,044h,055h,064h,074h,085h
	defb 094h,0a4h,0b5h
	defb 0d1h                      ; octave
	defb 004h,014h,025h,034h,044h,055h,064h,074h
	defb 085h,094h,0a4h,0b5h
	defb 0d0h                      ; octave
	defb 004h
	defb 0fah                      ; return
; BA8Dh. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_9:
	defb 0d3h                      ; octave
	defb 0a4h,0b5h
	defb 0d2h                      ; octave
	defb 014h,024h,035h,044h,054h,065h,074h,084h
	defb 095h,0a4h,0b4h
	defb 0d1h                      ; octave
	defb 005h,014h,024h,035h,044h,054h,065h,074h
	defb 084h,095h,0a4h
	defb 0fah                      ; return
; BAA9h. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_10:
	defb 0d2h                      ; octave
	defb 03bh,011h,031h,045h,035h,013h
	defb 0d3h                      ; octave
	defb 0b1h
	defb 0d2h                      ; octave
	defb 01dh
	defb 0d3h                      ; octave
	defb 0b1h
	defb 0d2h                      ; octave
	defb 01dh,03bh,011h,031h,045h,035h,013h,085h
	defb 069h,0b5h,0a9h
	defb 0fah                      ; return
; BAC3h. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_11:
	defb 0d1h                      ; octave
	defb 03bh,011h,031h,045h,035h,013h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 01dh
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 01dh,03bh,011h,031h,045h,035h,013h,085h
	defb 069h,0b0h,0b6h
	defb 0fah                      ; return
; BADDh. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_12:
	defb 0d2h                      ; octave
	defb 012h
	defb 0d3h                      ; octave
	defb 082h
	defb 0d2h                      ; octave
	defb 012h,042h,030h,040h,061h,08fh
	defb 0d3h                      ; octave
	defb 0b2h,062h,0b2h
	defb 0d2h                      ; octave
	defb 032h,010h,030h,041h,06fh
	defb 0fah                      ; return
; BAF3h. Phrase called (F9h) by song 9Ah. Ends with FAh (return).
song_9a_phrase_13:
	defb 0d2h                      ; octave
	defb 042h,012h,042h,082h,010h,030h,040h,060h
	defb 08fh,062h,032h,062h,0a2h,030h,060h,081h
	defb 0afh
	defb 0f0h,002h,074h            ; pitch_env
	defb 0bfh,0b5h
	defb 0d1h                      ; octave
	defb 035h
	defb 0d2h                      ; octave
	defb 0b3h
	defb 0d1h                      ; octave
	defb 017h
	defb 0d2h                      ; octave
	defb 0b7h,0a7h
	defb 0fah                      ; return
; BB14h. Song 9Eh, PSG A stream.
song_9e_psg_a:
	defb 0ffh                      ; end
; BB15h. Song 9Eh, PSG B stream.
song_9e_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0c1h
	defb 0ebh,007h,016h,001h       ; adsr
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 090h,0b0h,090h,050h,000h,050h
	defb 0fbh,002h                 ; repeat
	defb 090h,0b0h
; BB41h. Loop or jump target in song 9Eh.
song_9e_loop_1:
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0eeh,002h                 ; detune
	defb 0c1h
	defb 0eah,007h                 ; volume
	defb 0edh,033h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,005h,031h            ; pitch_env
	defb 0d2h                      ; octave
	defb 04fh
	defb 0d3h                      ; octave
	defb 096h
	defb 0d2h                      ; octave
	defb 028h,04fh
	defb 0d3h                      ; octave
	defb 096h
	defb 0d2h                      ; octave
	defb 056h
	defb 0dch                      ; min_volume_off
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0eeh,002h                 ; detune
	defb 0c1h
	defb 0eah,007h                 ; volume
	defb 0edh,033h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,005h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 057h,077h,087h,0a2h,082h
	defb 0feh,001h                 ; mode
	defb 0eeh,002h                 ; detune
	defb 0e9h,010h                 ; tempo
	defb 0c1h
	defb 0eah,007h                 ; volume
	defb 0edh,033h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,005h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 057h,077h,007h,005h
	defb 0fch,002h                 ; loop_to
	defw song_9e_loop_1
	defb 0fdh                      ; jump
	defw song_9e_psg_b
; BB9Bh. Song 9Eh, PSG C stream.
song_9e_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0c2h
	defb 0ebh,007h,016h,001h       ; adsr
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 090h,0b0h,090h,050h,000h,050h
	defb 0fbh,002h                 ; repeat
	defb 090h
; BBC8h. Loop or jump target in song 9Eh.
song_9e_loop_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0c2h
	defb 0eah,006h                 ; volume
	defb 0edh,033h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,005h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 04fh
	defb 0d2h                      ; octave
	defb 096h
	defb 0d1h                      ; octave
	defb 028h,04fh
	defb 0d2h                      ; octave
	defb 096h
	defb 0d1h                      ; octave
	defb 055h
	defb 0dch                      ; min_volume_off
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0c2h
	defb 0eah,006h                 ; volume
	defb 0edh,033h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,005h,051h            ; pitch_env
	defb 0d1h                      ; octave
	defb 057h,077h,087h,0a2h,081h
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0c2h
	defb 0eah,006h                 ; volume
	defb 0edh,033h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,005h,051h            ; pitch_env
	defb 0d1h                      ; octave
	defb 057h,077h,007h,004h
	defb 0fch,002h                 ; loop_to
	defw song_9e_loop_2
	defb 0fdh                      ; jump
	defw song_9e_psg_c
; BC1Ch. Song 9Eh, SCC 1 stream.
song_9e_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,042h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,004h                 ; volume
	defb 0ebh,007h,026h,001h       ; adsr
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_1
	defb 0f9h                      ; call
	defw song_9e_phrase_2
	defb 0eah,002h                 ; volume
	defb 0f9h                      ; call
	defw song_9e_phrase_2
; BC42h. Loop or jump target in song 9Eh.
song_9e_loop_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,010h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,005h,021h            ; pitch_env
	defb 0d2h                      ; octave
	defb 04fh
	defb 0d3h                      ; octave
	defb 095h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0f8h,002h                 ; wave
	defb 090h
	defb 0eah,004h                 ; volume
	defb 0edh,081h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0d2h                      ; octave
	defb 028h
	defb 0f8h,009h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 04fh
	defb 0d3h                      ; octave
	defb 095h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0f8h,002h                 ; wave
	defb 090h
	defb 0eah,004h                 ; volume
	defb 0edh,081h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0d2h                      ; octave
	defb 058h
	defb 0dch                      ; min_volume_off
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,010h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,005h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 057h,077h,087h,0a2h,082h,071h
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,010h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,005h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 057h,077h,006h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f8h,002h                 ; wave
	defb 000h
	defb 0f8h,009h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 006h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f8h,002h                 ; wave
	defb 000h
	defb 0fch,002h                 ; loop_to
	defw song_9e_loop_3
	defb 0fdh                      ; jump
	defw song_9e_scc_1
; BCD4h. Song 9Eh, SCC 2 stream.
song_9e_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0e9h,008h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,04eh                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,036h,0f1h       ; adsr
	defb 0d6h,001h,003h            ; slide_up
	defb 0f0h,005h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0b5h
	defb 0d1h                      ; octave
	defb 005h,073h
	defb 0d2h                      ; octave
	defb 0b5h
	defb 0d1h                      ; octave
	defb 005h,073h
	defb 0d2h                      ; octave
	defb 075h,095h
	defb 0d1h                      ; octave
	defb 0e9h,010h                 ; tempo
	defb 0ebh,087h,015h,0f1h       ; adsr
	defb 0f1h,04eh,003h,001h,014h  ; wave_morph
	defb 058h
	defb 0ech                      ; adsr_off
	defb 0f6h                      ; morph_off
	defb 0f8h,003h                 ; wave
	defb 0eah,001h                 ; volume
	defb 050h
	defb 0d8h                      ; slide_off
	defb 0fbh,002h                 ; repeat
; BD0Eh. Loop or jump target in song 9Eh.
song_9e_loop_4:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,04eh                 ; wave
	defb 0dbh,001h                 ; min_volume
	defb 0e9h,008h                 ; tempo
	defb 0f0h,005h,062h            ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,034h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0b5h,095h,049h,021h
	defb 0e9h,002h                 ; tempo
	defb 04bh,07bh
	defb 0e9h,00fh                 ; tempo
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0e9h,010h                 ; tempo
	defb 0eah,001h                 ; volume
	defb 001h
	defb 0ebh,087h,034h,0f1h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0e9h,008h                 ; tempo
	defb 0b5h,095h,049h,021h
	defb 0e9h,002h                 ; tempo
	defb 04bh,07bh,0bbh
	defb 0e9h,018h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0b0h
	defb 0eah,007h                 ; volume
	defb 0ebh,087h,034h,0f1h       ; adsr
	defb 0e9h,010h                 ; tempo
	defb 0d1h                      ; octave
	defb 00dh
	defb 0dch                      ; min_volume_off
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,04eh                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0ebh,087h,034h,0f1h       ; adsr
	defb 0edh,012h                 ; adsr_attack
	defb 0d1h                      ; octave
	defb 005h
	defb 0d2h                      ; octave
	defb 0a5h
	defb 0d1h                      ; octave
	defb 031h,007h
	defb 0d2h                      ; octave
	defb 0a5h
	defb 0d1h                      ; octave
	defb 071h,087h,075h,003h,055h,035h,013h
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,04eh                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,087h,034h,0f1h       ; adsr
	defb 0d1h                      ; octave
	defb 005h
	defb 0d2h                      ; octave
	defb 0a5h
	defb 0d1h                      ; octave
	defb 031h,007h
	defb 0d2h                      ; octave
	defb 0a5h,083h,07fh,04fh
	defb 0fch,002h                 ; loop_to
	defw song_9e_loop_4
	defb 0fdh                      ; jump
	defw song_9e_scc_2
; BD99h. Song 9Eh, SCC 3 stream.
song_9e_scc_3:
	defb 0feh,001h                 ; mode
	defb 0eeh,081h                 ; detune
	defb 0e9h,008h                 ; tempo
	defb 0c2h
	defb 0f8h,04eh                 ; wave
	defb 0f9h                      ; call
	defw song_9e_phrase_3
	defb 0f2h,001h                 ; morph_bit3
	defb 058h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 050h
	defb 0f8h,04eh                 ; wave
	defb 0f9h                      ; call
	defw song_9e_phrase_3
	defb 0f2h,001h                 ; morph_bit3
	defb 055h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 050h
	defb 0e9h,008h                 ; tempo
	defb 052h
; BDBBh. Loop or jump target in song 9Eh.
song_9e_loop_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,04eh                 ; wave
	defb 0eeh,081h                 ; detune
	defb 0dbh,001h                 ; min_volume
	defb 0e9h,008h                 ; tempo
	defb 0c2h
	defb 0f0h,005h,072h            ; pitch_env
	defb 0eah,004h                 ; volume
	defb 0edh,011h                 ; adsr_attack
	defb 0ebh,087h,014h,0a1h       ; adsr
	defb 0d2h                      ; octave
	defb 0b5h,095h,049h,021h
	defb 0e9h,002h                 ; tempo
	defb 04bh,07bh
	defb 0e9h,00fh                 ; tempo
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0e9h,010h                 ; tempo
	defb 0eah,001h                 ; volume
	defb 001h
	defb 0ebh,087h,014h,0a1h       ; adsr
	defb 0eah,004h                 ; volume
	defb 0e9h,008h                 ; tempo
	defb 0b5h,095h,049h,021h
	defb 0e9h,002h                 ; tempo
	defb 04bh,07bh,0bbh
	defb 0e9h,018h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0b0h
	defb 0eah,004h                 ; volume
	defb 0ebh,087h,014h,0a1h       ; adsr
	defb 0e9h,010h                 ; tempo
	defb 0d1h                      ; octave
	defb 00dh
	defb 0dch                      ; min_volume_off
	defb 0feh,001h                 ; mode
	defb 0f8h,04eh                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eeh,081h                 ; detune
	defb 0dbh,001h                 ; min_volume
	defb 0eah,004h                 ; volume
	defb 0edh,011h                 ; adsr_attack
	defb 0ebh,087h,014h,0a1h       ; adsr
	defb 0d1h                      ; octave
	defb 005h
	defb 0d2h                      ; octave
	defb 0a5h
	defb 0d1h                      ; octave
	defb 031h,007h
	defb 0d2h                      ; octave
	defb 0a5h
	defb 0d1h                      ; octave
	defb 071h,087h,075h,003h,055h,035h,013h
	defb 0feh,001h                 ; mode
	defb 0f8h,04eh                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0edh,011h                 ; adsr_attack
	defb 0ebh,087h,014h,0a1h       ; adsr
	defb 0d1h                      ; octave
	defb 005h
	defb 0d2h                      ; octave
	defb 0a5h
	defb 0d1h                      ; octave
	defb 031h,007h
	defb 0d2h                      ; octave
	defb 0a5h,083h,07fh,04ch
	defb 0fch,002h                 ; loop_to
	defw song_9e_loop_5
	defb 0fdh                      ; jump
	defw song_9e_scc_3
; BE4Eh. Song 9Eh, SCC 4 stream.
song_9e_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f9h                      ; call
	defw song_9e_phrase_4
	defb 0f9h                      ; call
	defw song_9e_phrase_4
; BE56h. Loop or jump target in song 9Eh.
song_9e_loop_6:
	defb 0feh,001h                 ; mode
	defb 0f9h                      ; call
	defw song_9e_phrase_5
	defb 0f9h                      ; call
	defw song_9e_phrase_5
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,03bh,091h       ; adsr
	defb 0d4h                      ; octave
	defb 013h
	defb 0d3h                      ; octave
	defb 013h,053h,083h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 033h,073h,0a3h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 083h,073h,083h,073h,083h,073h
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,039h,051h       ; adsr
	defb 0d4h                      ; octave
	defb 013h
	defb 0d3h                      ; octave
	defb 013h,053h,083h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 033h,073h,0a3h
	defb 0d4h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 003h,083h
	defb 0d2h                      ; octave
	defb 013h
	defb 0d4h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 003h,073h
	defb 0d2h                      ; octave
	defb 003h
	defb 0fch,002h                 ; loop_to
	defw song_9e_loop_6
	defb 0fdh                      ; jump
	defw song_9e_scc_4
; BEAEh. Song 9Eh, SCC 5 stream.
song_9e_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f9h                      ; call
	defw song_9e_phrase_6
	defb 0f9h                      ; call
	defw song_9e_phrase_6
; BEB6h. Loop or jump target in song 9Eh.
song_9e_loop_7:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0c1h
	defb 0f9h                      ; call
	defw song_9e_phrase_7
	defb 003h
	defb 0f9h                      ; call
	defw song_9e_phrase_7
	defb 001h
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,03bh,091h       ; adsr
	defb 0d4h                      ; octave
	defb 0c1h,083h
	defb 0d3h                      ; octave
	defb 033h,073h,0a3h
	defb 0d4h                      ; octave
	defb 0a3h
	defb 0d3h                      ; octave
	defb 053h,083h
	defb 0d2h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 003h
	defb 0d2h                      ; octave
	defb 003h,003h,003h,003h,003h,003h,001h
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,039h,051h       ; adsr
	defb 0d4h                      ; octave
	defb 0c1h,083h
	defb 0d3h                      ; octave
	defb 033h,073h,0a3h
	defb 0d4h                      ; octave
	defb 0a3h
	defb 0d3h                      ; octave
	defb 053h,083h
	defb 0d2h                      ; octave
	defb 033h
	defb 0d4h                      ; octave
	defb 073h
	defb 0d3h                      ; octave
	defb 073h
	defb 0d2h                      ; octave
	defb 003h,073h
	defb 0d4h                      ; octave
	defb 073h
	defb 0d3h                      ; octave
	defb 053h,0a3h
	defb 0d2h                      ; octave
	defb 041h
	defb 0fch,002h                 ; loop_to
	defw song_9e_loop_7
	defb 0fdh                      ; jump
	defw song_9e_scc_5
; BF16h. Phrase called (F9h) by song 9Eh. Ends with FAh (return).
song_9e_phrase_1:
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b0h,070h,040h,070h
	defb 0fbh,002h                 ; repeat
	defb 0b0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b0h,070h
	defb 0fah                      ; return
; BF29h. Phrase called (F9h) by song 9Eh. Ends with FAh (return).
song_9e_phrase_2:
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 090h,0b0h,090h,050h,000h,050h
	defb 0fbh,002h                 ; repeat
	defb 090h,0b0h,090h,050h
	defb 0fah                      ; return
; BF38h. Phrase called (F9h) by song 9Eh. Ends with FAh (return).
song_9e_phrase_3:
	defb 0e9h,008h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0edh,011h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0d6h,001h,003h            ; slide_up
	defb 0f0h,005h,072h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0b5h
	defb 0d1h                      ; octave
	defb 005h,073h
	defb 0d2h                      ; octave
	defb 0b5h
	defb 0d1h                      ; octave
	defb 005h,073h
	defb 0d2h                      ; octave
	defb 075h,095h
	defb 0d1h                      ; octave
	defb 0e9h,010h                 ; tempo
	defb 0ebh,087h,013h,0f1h       ; adsr
	defb 0d8h                      ; slide_off
	defb 0fah                      ; return
; BF5Eh. Phrase called (F9h) by song 9Eh. Ends with FAh (return).
song_9e_phrase_4:
	defb 0f5h                      ; mark
	defb 0e9h,008h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,00ah,03bh,091h       ; adsr
	defb 0d4h                      ; octave
	defb 093h
	defb 0d3h                      ; octave
	defb 093h
	defb 0d2h                      ; octave
	defb 007h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h,097h
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; BF7Ah. Phrase called (F9h) by song 9Eh. Ends with FAh (return).
song_9e_phrase_5:
	defb 0f5h                      ; mark
	defb 0e9h,008h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,03bh,091h       ; adsr
	defb 0d4h                      ; octave
	defb 093h
	defb 0d3h                      ; octave
	defb 093h
	defb 0d2h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 093h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h,093h,053h
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; BF99h. Phrase called (F9h) by song 9Eh. Ends with FAh (return).
song_9e_phrase_6:
	defb 0e9h,008h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,00ah,03bh,091h       ; adsr
	defb 0d4h                      ; octave
	defb 0c1h
	defb 0d3h                      ; octave
	defb 043h,0b3h
	defb 0d2h                      ; octave
	defb 047h
	defb 0d3h                      ; octave
	defb 043h,0b3h
	defb 0d2h                      ; octave
	defb 047h
	defb 0d3h                      ; octave
	defb 003h,073h
	defb 0d2h                      ; octave
	defb 007h
	defb 0d3h                      ; octave
	defb 003h,073h
	defb 0d2h                      ; octave
	defb 005h
	defb 0fah                      ; return
; BFBAh. Phrase called (F9h) by song 9Eh. Ends with FAh (return).
song_9e_phrase_7:
	defb 0f5h                      ; mark
	defb 0e9h,008h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,03bh,091h       ; adsr
	defb 0d3h                      ; octave
	defb 043h,0b3h,0b3h,043h,043h,0b3h,0b3h,043h
	defb 003h,073h,073h,003h,003h,073h,073h
	defb 0fah                      ; return
; BFD6h. No header, call, or jump reaches these bytes.
unused_data:
	defb 09bh,0cch,0cbh,0cbh,0bah,0aah,0abh,0abh,0aah,0aah,0aah,0b9h,099h,022h,029h,0a9h
	defb 009h,099h,0aah,02ah,099h,092h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,00bh,099h,092h,020h,092h,000h,000h
