; Bank 15h at A000h. song_banks maps it for song ids 80h, 84h, 89h, 8Eh to 92h, 96h, 97h, 99h, 9Bh, 9Ch, 9Fh, and A1h.

; A000h. Song 8Eh, PSG A stream.
song_8e_psg_a:
	defb 0feh,002h                 ; mode
	defb 0f5h                      ; mark
	defb 0e2h,008h                 ; drum_fmt
	defb 040h,040h,020h,040h,040h,040h,020h,040h
	defb 0e2h,001h                 ; drum_fmt
	defb 010h,040h
	defb 0fbh,002h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 020h
	defb 0ffh                      ; end
; A016h. Song 8Eh, PSG B stream.
song_8e_psg_b:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0f5h                      ; mark
	defb 0e2h,004h                 ; drum_fmt
	defb 040h,03ah,020h,03ah,040h,03ah,020h,03ah
	defb 0e2h,001h                 ; drum_fmt
	defb 010h,03ah
	defb 0fbh,004h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 01eh
	defb 0ffh                      ; end
; A02Eh. Song 8Eh, PSG C stream.
song_8e_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0f5h                      ; mark
	defb 0e2h,008h                 ; drum_fmt
	defb 010h,038h,000h,038h,010h,038h,000h,038h
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,038h
	defb 0fbh,002h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 01ch
	defb 0ffh                      ; end
; A046h. Song 8Eh, SCC 1 stream.
song_8e_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c2h,0d7h,0c2h,0b7h,0c2h,097h,0c2h,077h
	defb 0c2h,057h,0c2h,037h,0c2h,017h,0c1h,0f7h
	defb 0c1h,0d7h,0c1h,0b7h,0c1h,097h,0c1h,077h
	defb 0c1h,057h,0c1h,047h,0c1h,03fh,0c1h,03bh
	defb 0c1h,037h,0c1h,03ah,0c1h,03bh,0c1h,03ah
	defb 0c1h,03bh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0a1h,03bh,0a1h,03ah
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 021h,03bh,021h,03ah
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,03bh,001h,03ah
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; A08Fh. Song 8Eh, SCC 2 stream.
song_8e_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c2h,0d9h,0c2h,0b9h,0c2h,099h,0c2h,079h
	defb 0c2h,059h,0c2h,039h,0c2h,019h,0c1h,0f8h
	defb 0c1h,0d9h,0c1h,0b9h,0c1h,099h,0c1h,079h
	defb 0c1h,059h,0c1h,049h,0c1h,041h,0c1h,03dh
	defb 0c1h,039h,0c1h,03ch,0c1h,03dh,0c1h,03ch
	defb 0c1h,03dh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0a1h,03dh,0a1h,03ch
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 021h,03dh,021h,03ch
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,03dh,001h,03ch
	defb 0fbh,003h                 ; repeat
	defb 0ffh                      ; end
; A0DBh. Song 8Eh, SCC 3 stream.
song_8e_scc_3:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 083h,0d7h,083h,097h,083h,057h,083h,017h
	defb 082h,0d7h,082h,097h,082h,067h,082h,037h
	defb 082h,017h,081h,0e7h,081h,0c7h,081h,0a7h
	defb 081h,097h,081h,087h,081h,07fh,081h,06bh
	defb 081h,057h,081h,04ah,081h,03bh,081h,02ah
	defb 081h,020h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 021h,01dh,021h,01ah
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,01dh,001h,01ah
	defb 0fbh,008h                 ; repeat
	defb 0ffh                      ; end
; A11Dh. Song 8Eh, SCC 4 stream.
song_8e_scc_4:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c2h,0d7h,0c2h,0b7h,0c2h,097h,0c2h,077h
	defb 0c2h,057h,0c2h,037h,0c2h,017h,0c1h,0f7h
	defb 0c1h,0d7h,0c1h,0b7h,0c1h,097h,0c1h,077h
	defb 0c1h,057h,0c1h,047h,0c1h,03fh,0c1h,03bh
	defb 0c1h,037h,0c1h,03ah,0c1h,03bh,0c1h,03ah
	defb 0c1h,03bh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0a1h,03bh,0a1h,03ah
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 021h,03bh,021h,03ah
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,03bh,001h,03ah
	defb 0fbh,002h                 ; repeat
	defb 001h,03bh
	defb 0ffh                      ; end
; A16Ah. Song 8Eh, SCC 5 stream.
song_8e_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c2h,0d5h,0c2h,0b5h,0c2h,095h,0c2h,075h
	defb 0c2h,055h,0c2h,035h,0c2h,015h,0c1h,0f5h
	defb 0c1h,0d5h,0c1h,0b5h,0c1h,095h,0c1h,075h
	defb 0c1h,055h,0c1h,045h,0c1h,03dh,0c1h,039h
	defb 0c1h,035h,0c1h,038h,0c1h,039h,0c1h,038h
	defb 0c1h,039h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0a1h,039h,0a1h,038h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 021h,039h,021h,038h
	defb 0fbh,004h                 ; repeat
	defb 001h,039h,001h,038h
	defb 0ffh                      ; end
; A1B2h. Song 8Fh, PSG A stream. Also the stream of 7 other channel(s).
song_8f_psg_a:
	defb 0ffh                      ; end
; A1B3h. Song 90h, PSG A stream.
song_90_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,002h,036h            ; pitch_env
	defb 0ebh,047h,01ah,0f1h       ; adsr
	defb 0eah,00eh                 ; volume
	defb 0d5h                      ; octave
	defb 00fh
	defb 0ffh                      ; end
; A1C3h. Song 90h, PSG B stream.
song_90_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,007h,036h            ; pitch_env
	defb 0ebh,047h,01ah,0f1h       ; adsr
	defb 0eah,00eh                 ; volume
	defb 0d5h                      ; octave
	defb 07fh
	defb 0ffh                      ; end
; A1D3h. Song 90h, PSG C stream.
song_90_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,007h,036h            ; pitch_env
	defb 0ebh,047h,01ah,0f1h       ; adsr
	defb 0eah,00eh                 ; volume
	defb 0d5h                      ; octave
	defb 0afh
	defb 0ffh                      ; end
; A1E3h. Song 90h, SCC 1 stream.
song_90_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,007h,074h            ; pitch_env
	defb 0ebh,057h,01ah,0f1h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 00fh
	defb 0ffh                      ; end
; A1F5h. Song 90h, SCC 2 stream.
song_90_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,0a8h,023h,001h,007h  ; wave_morph
	defb 0f3h,001h                 ; morph_bit6
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,007h,037h            ; pitch_env
	defb 0ebh,057h,01ah,0f1h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d4h                      ; octave
	defb 00fh
	defb 0ffh                      ; end
; A20Ch. Song 90h, SCC 3 stream.
song_90_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_bit3
	defb 0f3h,001h                 ; morph_bit6
	defb 0e9h,00fh                 ; tempo
	defb 0eeh,08fh                 ; detune
	defb 0f0h,007h,036h            ; pitch_env
	defb 0ebh,027h,01ah,0f1h       ; adsr
	defb 0eah,00ch                 ; volume
	defb 0d4h                      ; octave
	defb 00fh
	defb 0ffh                      ; end
; A222h. Song 90h, SCC 4 stream.
song_90_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,007h,074h            ; pitch_env
	defb 0ebh,057h,01ah,0f1h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 00fh
	defb 0ffh                      ; end
; A234h. Song 90h, SCC 5 stream.
song_90_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,007h,074h            ; pitch_env
	defb 0ebh,057h,01ah,0f1h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d4h                      ; octave
	defb 00fh
	defb 0ffh                      ; end
; A246h. Song 91h, PSG A stream.
song_91_psg_a:
	defb 0feh,002h                 ; mode
	defb 0e3h,002h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,020h
	defb 0e4h,010h                 ; noise_period
	defb 060h,023h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,01fh
	defb 0e4h,010h                 ; noise_period
	defb 060h,022h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,01eh
	defb 0e4h,010h                 ; noise_period
	defb 060h,021h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,01dh
	defb 0e4h,010h                 ; noise_period
	defb 060h,020h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,01ch
	defb 0e4h,010h                 ; noise_period
	defb 060h,01fh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,01bh
	defb 0e4h,010h                 ; noise_period
	defb 060h,01eh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,01ah
	defb 0e4h,010h                 ; noise_period
	defb 060h,01dh
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,019h
	defb 0e4h,010h                 ; noise_period
	defb 060h,01ch
	defb 0fbh,0ffh                 ; repeat
; A2A2h. Song 91h, PSG B stream.
song_91_psg_b:
	defb 0feh,002h                 ; mode
	defb 0e2h,020h                 ; drum_fmt
	defb 010h,024h
	defb 0e2h,010h                 ; drum_fmt
	defb 020h,023h,020h,022h,020h,021h,020h,020h
	defb 020h,01fh,020h,01eh
	defb 0f5h                      ; mark
	defb 020h,01dh
	defb 0fbh,0ffh                 ; repeat
; A2BBh. Song 91h, PSG C stream.
song_91_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 020h,014h
	defb 0fbh,0ffh                 ; repeat
; A2C4h. Song 91h, SCC 1 stream.
song_91_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 084h,020h,073h,023h
	defb 0fbh,0ffh                 ; repeat
; A2D1h. Song 91h, SCC 2 stream.
song_91_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 035h,020h
	defb 0fbh,0ffh                 ; repeat
; A2DCh. Song 91h, SCC 3 stream.
song_91_scc_3:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 037h,020h
	defb 0fbh,0ffh                 ; repeat
; A2E7h. Song 91h, SCC 4 stream.
song_91_scc_4:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 025h,010h
	defb 0fbh,0ffh                 ; repeat
; A2F2h. Song 91h, SCC 5 stream.
song_91_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 027h,010h
	defb 0fbh,0ffh                 ; repeat
; A2FDh. Song 92h, PSG A stream.
song_92_psg_a:
	defb 0f9h                      ; call
	defw song_91_phrase_1
	defb 0fch,002h                 ; loop_to
	defw song_92_psg_a
	defb 0ffh                      ; end
; A305h. Song 92h, PSG B stream. Also the stream of 1 other channel(s).
song_92_psg_b:
	defb 0ffh                      ; end
; A306h. Song 92h, SCC 1 stream.
song_92_scc_1:
	defb 0f9h                      ; call
	defw song_92_phrase_1
	defb 0fch,002h                 ; loop_to
	defw song_92_scc_1
	defb 0ffh                      ; end
; A30Eh. Song 92h, SCC 2 stream.
song_92_scc_2:
	defb 0f9h                      ; call
	defw song_92_phrase_2
	defb 0fch,002h                 ; loop_to
	defw song_92_scc_2
	defb 0ffh                      ; end
; A316h. Song 92h, SCC 3 stream.
song_92_scc_3:
	defb 0f9h                      ; call
	defw song_92_phrase_3
	defb 0fch,002h                 ; loop_to
	defw song_92_scc_3
	defb 0ffh                      ; end
; A31Eh. Song 92h, SCC 4 stream.
song_92_scc_4:
	defb 0f9h                      ; call
	defw song_92_phrase_4
	defb 0fch,002h                 ; loop_to
	defw song_92_scc_4
	defb 0ffh                      ; end
; A326h. Song 92h, SCC 5 stream.
song_92_scc_5:
	defb 0f9h                      ; call
	defw song_92_phrase_5
	defb 0fch,002h                 ; loop_to
	defw song_92_scc_5
	defb 0ffh                      ; end
; A32Eh. Phrase called (F9h) by song 91h and 3 other song(s). Ends with FAh (return).
song_91_phrase_1:
	defb 0feh,002h                 ; mode
	defb 0f5h                      ; mark
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,004h                 ; noise_period
	defb 0a0h,030h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 008h
	defb 0e2h,001h                 ; drum_fmt
	defb 073h,000h,074h,000h,075h,000h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 090h,009h,090h,00dh
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 068h,000h
	defb 0e4h,004h                 ; noise_period
	defb 030h,030h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 033h,000h,034h,000h,035h,000h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 040h,009h,040h,00dh
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 038h,000h
	defb 0e4h,004h                 ; noise_period
	defb 010h,030h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 001h
	defb 0e2h,001h                 ; drum_fmt
	defb 013h,000h,014h,000h,015h,000h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 010h,009h,010h,00dh
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 018h,000h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0e0h                      ; drum_fmt
	defb 00ch
	defb 0fah                      ; return
; A395h. Phrase called (F9h) by song 92h and 2 other song(s). Ends with FAh (return).
song_92_phrase_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,015h                 ; wave
	defb 0f5h                      ; mark
	defb 0e9h,001h                 ; tempo
	defb 0eah,002h                 ; volume
	defb 0d2h                      ; octave
	defb 080h,0a0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,060h,080h,0a0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h,040h,050h,060h,070h,080h
	defb 090h,0a0h,0b1h
	defb 0eah,001h                 ; volume
	defb 050h,060h,070h,080h,090h,0a0h,0b1h,0cbh
	defb 0fah                      ; return
; A3BFh. Phrase called (F9h) by song 92h and 2 other song(s). Ends with FAh (return).
song_92_phrase_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,015h                 ; wave
	defb 0eeh,081h                 ; detune
	defb 0f5h                      ; mark
	defb 0e9h,001h                 ; tempo
	defb 0c1h
	defb 0eah,001h                 ; volume
	defb 0d2h                      ; octave
	defb 080h,0a0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,060h,080h,0a0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h,040h,050h,060h,070h,080h
	defb 090h,0a0h,0b1h
	defb 0eah,001h                 ; volume
	defb 050h,060h,070h,080h,090h,0a0h,0cbh
	defb 0fah                      ; return
; A3ECh. Phrase called (F9h) by song 92h and 2 other song(s). Ends with FAh (return).
song_92_phrase_3:
	defb 0feh,002h                 ; mode
	defb 0f8h,043h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c1h,020h,0c1h,060h,0c3h,080h,0c2h,000h
	defb 0c4h,000h,0c6h,000h,0c8h,000h,0c9h,000h
	defb 0c3h,000h,0c4h,000h,0c5h,000h,0c6h,000h
	defb 0c7h,000h,0c8h,000h,041h,060h,043h,080h
	defb 042h,000h,044h,000h,046h,000h,048h,000h
	defb 049h,000h,043h,000h,044h,000h,045h,000h
	defb 046h,000h,047h,000h,048h,000h,001h,060h
	defb 003h,080h,002h,000h,004h,000h,006h,000h
	defb 008h,000h,009h,000h,003h,000h,004h,000h
	defb 005h,000h,006h,000h,007h,000h,008h,000h
	defb 0fah                      ; return
; A444h. Phrase called (F9h) by song 92h and 2 other song(s). Ends with FAh (return).
song_92_phrase_4:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c1h,0a0h,0c2h,000h,0a2h,080h,0a3h,000h
	defb 0a9h,000h,0a5h,000h,0a9h,000h,0a4h,000h
	defb 0a5h,000h,0a6h,000h,0a7h,000h,0a8h,000h
	defb 0a9h,000h,0aah,000h,042h,000h,042h,080h
	defb 043h,000h,049h,000h,045h,000h,049h,000h
	defb 044h,000h,045h,000h,046h,000h,047h,000h
	defb 048h,000h,049h,000h,04ah,000h,002h,000h
	defb 002h,080h,003h,000h,009h,000h,005h,000h
	defb 009h,000h,004h,000h,005h,000h,006h,000h
	defb 007h,000h,008h,000h,009h,000h,00ah,000h
	defb 0fah                      ; return
; A49Ch. Phrase called (F9h) by song 92h and 2 other song(s). Ends with FAh (return).
song_92_phrase_5:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c4h,030h,0c4h,000h,0c1h,0a0h,0c2h,000h
	defb 082h,080h,083h,000h,089h,000h,085h,000h
	defb 089h,000h,084h,000h,085h,000h,086h,000h
	defb 087h,000h,088h,000h,089h,000h,08ah,000h
	defb 042h,000h,042h,080h,043h,000h,049h,000h
	defb 045h,000h,049h,000h,044h,000h,045h,000h
	defb 046h,000h,047h,000h,048h,000h,049h,000h
	defb 04ah,000h,002h,000h,002h,080h,003h,000h
	defb 009h,000h,005h,000h,009h,000h,004h,000h
	defb 005h,000h,006h,000h,007h,000h,008h,000h
	defb 0fah                      ; return
; A4F3h. Song 96h, PSG A stream.
song_96_psg_a:
	defb 0f9h                      ; call
	defw song_91_phrase_1
	defb 0fch,004h                 ; loop_to
	defw song_96_psg_a
	defb 0ffh                      ; end
; A4FBh. Song 96h, PSG B stream.
song_96_psg_b:
	defb 0ffh                      ; end
; A4FCh. Song 96h, PSG C stream.
song_96_psg_c:
	defb 0ffh                      ; end
; A4FDh. Song 96h, SCC 1 stream.
song_96_scc_1:
	defb 0f9h                      ; call
	defw song_92_phrase_1
	defb 0fch,004h                 ; loop_to
	defw song_96_scc_1
	defb 0ffh                      ; end
; A505h. Song 96h, SCC 2 stream.
song_96_scc_2:
	defb 0f9h                      ; call
	defw song_92_phrase_2
	defb 0fch,004h                 ; loop_to
	defw song_96_scc_2
	defb 0ffh                      ; end
; A50Dh. Song 96h, SCC 3 stream.
song_96_scc_3:
	defb 0f9h                      ; call
	defw song_92_phrase_3
	defb 0fch,004h                 ; loop_to
	defw song_96_scc_3
	defb 0ffh                      ; end
; A515h. Song 96h, SCC 4 stream.
song_96_scc_4:
	defb 0f9h                      ; call
	defw song_92_phrase_4
	defb 0fch,004h                 ; loop_to
	defw song_96_scc_4
	defb 0ffh                      ; end
; A51Dh. Song 96h, SCC 5 stream.
song_96_scc_5:
	defb 0f9h                      ; call
	defw song_92_phrase_5
	defb 0fch,004h                 ; loop_to
	defw song_96_scc_5
	defb 0ffh                      ; end
; A525h. Song 97h, PSG A stream.
song_97_psg_a:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0f9h                      ; call
	defw song_91_phrase_1
	defb 0ffh                      ; end
; A52Dh. Song 97h, PSG B stream.
song_97_psg_b:
	defb 0ffh                      ; end
; A52Eh. Song 97h, PSG C stream.
song_97_psg_c:
	defb 0ffh                      ; end
; A52Fh. Song 97h, SCC 1 stream.
song_97_scc_1:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0f9h                      ; call
	defw song_92_phrase_1
	defb 0ffh                      ; end
; A537h. Song 97h, SCC 2 stream.
song_97_scc_2:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0f9h                      ; call
	defw song_92_phrase_2
	defb 0ffh                      ; end
; A53Fh. Song 97h, SCC 3 stream.
song_97_scc_3:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0f9h                      ; call
	defw song_92_phrase_3
	defb 0ffh                      ; end
; A547h. Song 97h, SCC 4 stream.
song_97_scc_4:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0f9h                      ; call
	defw song_92_phrase_4
	defb 0ffh                      ; end
; A54Fh. Song 97h, SCC 5 stream.
song_97_scc_5:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0f9h                      ; call
	defw song_92_phrase_5
	defb 0ffh                      ; end
; A557h. Song 99h, PSG A stream.
song_99_psg_a:
	defb 0f9h                      ; call
	defw song_99_phrase_1
	defb 0f9h                      ; call
	defw song_99_phrase_2
	defb 0f9h                      ; call
	defw song_99_phrase_3
	defb 0f9h                      ; call
	defw song_99_phrase_4
	defb 0f9h                      ; call
	defw song_99_phrase_5
; A566h. Loop or jump target in song 99h.
song_99_loop_1:
	defb 0f9h                      ; call
	defw song_99_phrase_2
	defb 0fdh                      ; jump
	defw song_99_loop_1
; A56Ch. Song 99h, PSG B stream.
song_99_psg_b:
	defb 0f9h                      ; call
	defw song_99_phrase_6
	defb 0f9h                      ; call
	defw song_99_phrase_7
	defb 0f9h                      ; call
	defw song_99_phrase_8
	defb 0f9h                      ; call
	defw song_99_phrase_6
	defb 0f9h                      ; call
	defw song_99_phrase_7
	defb 0f9h                      ; call
	defw song_99_phrase_8
	defb 0f9h                      ; call
	defw song_99_phrase_9
	defb 0f9h                      ; call
	defw song_99_phrase_10
	defb 0f9h                      ; call
	defw song_99_phrase_11
	defb 0f9h                      ; call
	defw song_99_phrase_12
	defb 0f9h                      ; call
	defw song_99_phrase_12
; A58Dh. Loop or jump target in song 99h.
song_99_loop_2:
	defb 0f9h                      ; call
	defw song_99_phrase_8
	defb 0fdh                      ; jump
	defw song_99_loop_2
; A593h. Song 99h, PSG C stream.
song_99_psg_c:
	defb 0f9h                      ; call
	defw song_99_phrase_13
	defb 0f9h                      ; call
	defw song_99_phrase_14
	defb 0f9h                      ; call
	defw song_99_phrase_14
	defb 0f9h                      ; call
	defw song_99_phrase_14
	defb 0f9h                      ; call
	defw song_99_phrase_13
	defb 0f9h                      ; call
	defw song_99_phrase_14
	defb 0f9h                      ; call
	defw song_99_phrase_15
	defb 0f9h                      ; call
	defw song_99_phrase_16
	defb 0f9h                      ; call
	defw song_99_phrase_17
	defb 0f9h                      ; call
	defw song_99_phrase_18
	defb 0f9h                      ; call
	defw song_99_phrase_19
	defb 0f9h                      ; call
	defw song_99_phrase_19
; A5B7h. Loop or jump target in song 99h.
song_99_loop_3:
	defb 0f9h                      ; call
	defw song_99_phrase_15
	defb 0fdh                      ; jump
	defw song_99_loop_3
; A5BDh. Song 99h, SCC 1 stream.
song_99_scc_1:
	defb 0f9h                      ; call
	defw song_99_phrase_20
	defb 0f9h                      ; call
	defw song_99_phrase_21
	defb 0f9h                      ; call
	defw song_99_phrase_21
	defb 0f9h                      ; call
	defw song_99_phrase_21
	defb 0f9h                      ; call
	defw song_99_phrase_20
	defb 0f9h                      ; call
	defw song_99_phrase_21
	defb 0f9h                      ; call
	defw song_99_phrase_22
	defb 0f9h                      ; call
	defw song_99_phrase_23
	defb 0f9h                      ; call
	defw song_99_phrase_24
	defb 0f9h                      ; call
	defw song_99_phrase_25
	defb 0f9h                      ; call
	defw song_99_phrase_26
	defb 0f9h                      ; call
	defw song_99_phrase_26
; A5E1h. Loop or jump target in song 99h.
song_99_loop_4:
	defb 0f9h                      ; call
	defw song_99_phrase_22
	defb 0fdh                      ; jump
	defw song_99_loop_4
; A5E7h. Song 99h, SCC 2 stream.
song_99_scc_2:
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_28
	defb 0f9h                      ; call
	defw song_99_phrase_29
	defb 0f9h                      ; call
	defw song_99_phrase_30
	defb 0f9h                      ; call
	defw song_99_phrase_31
; A60Eh. Loop or jump target in song 99h.
song_99_loop_5:
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0f9h                      ; call
	defw song_99_phrase_27
	defb 0fdh                      ; jump
	defw song_99_loop_5
; A617h. Song 99h, SCC 3 stream.
song_99_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0f9h                      ; call
	defw song_99_phrase_32
	defb 0eah,005h                 ; volume
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0eah,006h                 ; volume
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0f9h                      ; call
	defw song_99_phrase_32
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0eah,006h                 ; volume
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0f9h                      ; call
	defw song_99_phrase_34
	defb 0f9h                      ; call
	defw song_99_phrase_35
	defb 0f9h                      ; call
	defw song_99_phrase_36
	defb 0f9h                      ; call
	defw song_99_phrase_37
	defb 0eah,006h                 ; volume
; A64Bh. Loop or jump target in song 99h.
song_99_loop_6:
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0f9h                      ; call
	defw song_99_phrase_33
	defb 0fdh                      ; jump
	defw song_99_loop_6
; A654h. Song 99h, SCC 4 stream.
song_99_scc_4:
	defb 0f9h                      ; call
	defw song_99_phrase_38
	defb 0f9h                      ; call
	defw song_99_phrase_39
	defb 0f9h                      ; call
	defw song_99_phrase_40
	defb 0f9h                      ; call
	defw song_99_phrase_38
	defb 0f9h                      ; call
	defw song_99_phrase_39
	defb 0f9h                      ; call
	defw song_99_phrase_40
	defb 0f9h                      ; call
	defw song_99_phrase_41
	defb 0f9h                      ; call
	defw song_99_phrase_42
	defb 0f9h                      ; call
	defw song_99_phrase_43
	defb 0f9h                      ; call
	defw song_99_phrase_44
	defb 043h
	defb 0f9h                      ; call
	defw song_99_phrase_44
	defb 083h
; A677h. Loop or jump target in song 99h.
song_99_loop_7:
	defb 0f9h                      ; call
	defw song_99_phrase_40
	defb 0fdh                      ; jump
	defw song_99_loop_7
; A67Dh. Song 99h, SCC 5 stream.
song_99_scc_5:
	defb 0f9h                      ; call
	defw song_99_phrase_45
	defb 0f9h                      ; call
	defw song_99_phrase_46
	defb 0f9h                      ; call
	defw song_99_phrase_47
	defb 0f9h                      ; call
	defw song_99_phrase_45
	defb 0f9h                      ; call
	defw song_99_phrase_46
	defb 0f9h                      ; call
	defw song_99_phrase_47
	defb 0f9h                      ; call
	defw song_99_phrase_48
	defb 0f9h                      ; call
	defw song_99_phrase_49
	defb 0f9h                      ; call
	defw song_99_phrase_50
	defb 0f9h                      ; call
	defw song_99_phrase_51
	defb 0f9h                      ; call
	defw song_99_phrase_52
; A69Eh. Loop or jump target in song 99h.
song_99_loop_8:
	defb 0f9h                      ; call
	defw song_99_phrase_47
	defb 0fdh                      ; jump
	defw song_99_loop_8
; A6A4h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_1:
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f5h                      ; mark
	defb 0b0h,000h,000h,000h,0b1h,000h,000h,0b0h
	defb 000h,0a0h,000h,001h,0a0h,000h,000h,000h
	defb 0b0h,000h,001h,0b0h,000h,001h,0b0h,000h
	defb 001h,0a0h,000h
	defb 0fbh,018h                 ; repeat
	defb 0fah                      ; return
; A6C7h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_2:
	defb 0e9h,006h                 ; tempo
	defb 0f5h                      ; mark
	defb 0b0h,000h,000h,000h,0b1h,000h,000h,0b0h
	defb 000h,0a0h,000h,001h,0a0h,000h,000h,000h
	defb 0b0h,000h,001h,0b0h,000h,001h,0b0h,000h
	defb 001h,0a0h,000h
	defb 0fbh,007h                 ; repeat
	defb 0b0h,000h,000h,000h,0b1h,000h,000h,0b0h
	defb 000h,001h,0a0h,000h,000h,000h,0a0h,0b0h
	defb 0b0h,0b0h,0b1h,0b0h,0b0h,0b1h,0b1h,040h
	defb 050h,060h,060h
	defb 0fah                      ; return
; A703h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_3:
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b0h,000h,000h,000h,061h,000h,000h,0a0h
	defb 000h,0a0h,000h,061h,0a0h,000h
	defb 0fbh,010h                 ; repeat
	defb 0fah                      ; return
; A718h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_4:
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b0h,000h,000h,000h,061h,000h,000h,0a0h
	defb 000h,0a0h,000h,061h,0a0h,000h
	defb 0fbh,007h                 ; repeat
	defb 0b0h,000h,000h,000h,061h,000h,000h,0a0h
	defb 000h,0a0h,000h,061h,060h,060h
	defb 0fah                      ; return
; A73Bh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_5:
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b0h,000h,000h,000h,061h,000h,000h,0a0h
	defb 000h,0a0h,000h,061h,0a0h,000h,0a0h,0a0h
	defb 0a0h,0a0h,061h,0a0h,001h,000h,0a0h,000h
	defb 061h,0a0h,000h
	defb 0fbh,008h                 ; repeat
	defb 0fah                      ; return
; A75Dh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_6:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0cfh
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A766h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_7:
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 061h,061h,060h,061h,061h,061h,061h,061h
	defb 060h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A77Fh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_8:
	defb 0ech                      ; adsr_off
	defb 0e9h,00ch                 ; tempo
	defb 0c2h
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,071h            ; pitch_env
	defb 0d3h                      ; octave
	defb 06fh
	defb 0edh,044h                 ; adsr_attack
	defb 08fh,09bh
	defb 0d2h                      ; octave
	defb 013h
	defb 0d3h                      ; octave
	defb 0bbh,083h,06fh,08fh,09bh
	defb 0d2h                      ; octave
	defb 013h,03ch
	defb 0dch                      ; min_volume_off
	defb 0fah                      ; return
; A79Bh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_9:
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 063h,063h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 061h,081h,093h,0c3h,080h,090h,0b1h,061h
	defb 081h,091h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A7BAh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_10:
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 043h,043h,0b1h,041h,001h,073h,0c3h,060h
	defb 070h,091h,041h,061h,071h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A7D7h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_11:
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 063h,063h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 061h,081h,093h,0c3h,080h,090h,0b1h,061h
	defb 081h,091h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A7F6h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_12:
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,00ch                 ; tempo
	defb 0c0h
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,001h,044h            ; pitch_env
	defb 0d1h                      ; octave
	defb 01bh
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 011h
	defb 0d2h                      ; octave
	defb 0b7h
	defb 0d3h                      ; octave
	defb 047h
	defb 0d2h                      ; octave
	defb 0b7h,0b7h,067h,0b6h
	defb 0fah                      ; return
; A814h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_13:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0cfh
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A81Dh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_14:
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 061h,061h,060h,061h,061h,061h,061h,061h
	defb 060h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A836h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_15:
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 061h,061h,060h,061h,061h,061h,061h,061h
	defb 060h
	defb 0fbh,007h                 ; repeat
	defb 061h,061h,060h,061h,060h
	defb 0e9h,006h                 ; tempo
	defb 060h,060h,060h,060h,061h,060h,060h,061h
	defb 061h,060h,060h,060h,060h
	defb 0fah                      ; return
; A863h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_16:
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 063h,063h
	defb 0d3h                      ; octave
	defb 011h
	defb 0d4h                      ; octave
	defb 061h,081h,093h,0c3h,080h,090h,0b1h,061h
	defb 081h,091h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A882h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_17:
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 043h,043h,0b1h,041h,061h,073h,0c3h,060h
	defb 070h,091h,041h,061h,071h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A89Fh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_18:
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 063h,063h
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 061h,081h,093h,0c3h,080h,090h,0b1h,061h
	defb 081h,091h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A8BEh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_19:
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 060h,060h,060h,060h,061h,060h,060h,060h
	defb 060h,061h,061h,060h,060h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 040h,040h,040h,040h,041h,040h,040h,040h
	defb 040h,041h,041h,040h,040h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 030h,030h,030h,030h,031h,030h,030h,030h
	defb 030h,031h,031h,030h,030h
	defb 0fbh,002h                 ; repeat
	defb 020h,020h,020h,020h,021h,020h,020h,020h
	defb 020h,021h,021h,020h,020h,040h,040h,040h
	defb 040h,041h,040h,040h,040h,040h,041h,041h
	defb 040h,040h
	defb 0fah                      ; return
; A915h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_20:
	defb 0feh,001h                 ; mode
	defb 0f8h,015h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0cfh
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A920h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_21:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,04bh,021h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 061h,061h,060h,061h,061h,061h,061h,061h
	defb 060h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A93Bh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_22:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,04bh,021h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 061h,061h,060h,061h,061h,061h,061h,061h
	defb 060h
	defb 0fbh,007h                 ; repeat
	defb 061h,061h,060h,061h,060h
	defb 0e9h,006h                 ; tempo
	defb 060h,060h,060h,060h,061h,060h,060h,061h
	defb 061h,060h,060h,060h,060h
	defb 0fah                      ; return
; A96Ah. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_23:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0f5h                      ; mark
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 063h
	defb 0dbh,007h                 ; min_volume
	defb 063h
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 061h,081h,093h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 093h
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 080h,090h
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0b1h,061h,081h,091h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A99Eh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_24:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,04bh,021h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 043h
	defb 0dbh,007h                 ; min_volume
	defb 043h
	defb 0dbh,002h                 ; min_volume
	defb 0b1h,041h,061h,073h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 073h
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,04bh,011h       ; adsr
	defb 060h,070h
	defb 0ebh,009h,04bh,021h       ; adsr
	defb 091h,041h,061h,071h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A9CEh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_25:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0f5h                      ; mark
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 063h
	defb 0dbh,007h                 ; min_volume
	defb 063h
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 011h
	defb 0d5h                      ; octave
	defb 061h,081h,093h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 093h
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 080h,090h
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0b1h,061h,081h,091h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; AA02h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_26:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,016h,003h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 060h,060h,060h,060h,061h,060h,060h,060h
	defb 060h,061h,061h,060h,060h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 040h,040h,040h,040h,041h,040h,040h,040h
	defb 040h,041h,041h,040h,040h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 030h,030h,030h,030h,031h,030h,030h,030h
	defb 030h,031h,031h,030h,030h
	defb 0fbh,002h                 ; repeat
	defb 020h,020h,020h,020h,021h,020h,020h,020h
	defb 020h,021h,021h,020h,020h,040h,040h,040h
	defb 040h,041h,040h,040h,040h,040h,041h,041h
	defb 040h,040h
	defb 0fah                      ; return
; AA5Bh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_27:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f4h,052h,009h,009h       ; wave_seq
	defb 009h
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; AA89h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_28:
	defb 0e9h,00ch                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f4h,052h,009h,009h       ; wave_seq
	defb 009h
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 040h,0b0h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 020h,040h
	defb 0d3h                      ; octave
	defb 040h,0b0h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 020h,040h
	defb 0d3h                      ; octave
	defb 040h,0b0h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; AAB6h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_29:
	defb 0e9h,00ch                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f4h,052h,009h,009h       ; wave_seq
	defb 009h
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; AAE2h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_30:
	defb 0f6h                      ; morph_off
	defb 0f1h,002h,003h,001h,007h  ; wave_morph
	defb 0e9h,00ch                 ; tempo
	defb 0f0h,001h,055h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0edh,01ah                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 06bh,041h,061h,08bh,031h,041h,067h,031h
	defb 041h,061h,0b1h,097h,087h
	defb 0fah                      ; return
; AB09h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_31:
	defb 0f6h                      ; morph_off
	defb 0f1h,002h,003h,001h,007h  ; wave_morph
	defb 0e9h,00ch                 ; tempo
	defb 0f0h,001h,055h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0edh,01ah                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 06bh,041h,061h,08bh,031h,041h,067h,031h
	defb 041h,061h,0b1h,097h
	defb 0d2h                      ; octave
	defb 047h
	defb 0fah                      ; return
; AB31h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_32:
	defb 0e9h,006h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0f4h,052h,009h,009h       ; wave_seq
	defb 009h
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,01bh,002h       ; adsr
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; AB60h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_33:
	defb 0e9h,006h                 ; tempo
	defb 0f4h,052h,009h,009h       ; wave_seq
	defb 009h
	defb 0ebh,009h,01bh,002h       ; adsr
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; AB8Bh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_34:
	defb 0e9h,006h                 ; tempo
	defb 0f4h,052h,009h,009h       ; wave_seq
	defb 009h
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,002h       ; adsr
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 040h,0b0h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 020h,040h
	defb 0d3h                      ; octave
	defb 040h,0b0h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 040h
	defb 0d2h                      ; octave
	defb 040h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 020h,040h
	defb 0d3h                      ; octave
	defb 040h,0b0h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; ABB9h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_35:
	defb 0e9h,006h                 ; tempo
	defb 0f4h,052h,009h,009h       ; wave_seq
	defb 009h
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,002h       ; adsr
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h
	defb 0fbh,003h                 ; repeat
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 040h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 010h,060h
	defb 0d3h                      ; octave
	defb 060h
	defb 0d2h                      ; octave
	defb 060h,010h,040h,060h
	defb 0e9h,006h                 ; tempo
	defb 0d3h                      ; octave
	defb 060h
	defb 0fah                      ; return
; AC00h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_36:
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,001h,044h            ; pitch_env
	defb 0d2h                      ; octave
	defb 01bh
	defb 0d3h                      ; octave
	defb 0b1h
	defb 0d2h                      ; octave
	defb 011h
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 047h
	defb 0d3h                      ; octave
	defb 0b7h,0b7h,067h,0b7h
	defb 0fah                      ; return
; AC24h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_37:
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,001h,044h            ; pitch_env
	defb 0d2h                      ; octave
	defb 01bh
	defb 0d3h                      ; octave
	defb 0b1h
	defb 0d2h                      ; octave
	defb 011h
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 047h
	defb 0d3h                      ; octave
	defb 0b7h,0b7h,067h,0b7h
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0fah                      ; return
; AC4Bh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_38:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,02bh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; AC75h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_39:
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,00ah,02bh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; AC9Dh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_40:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0edh,071h                 ; adsr_attack
	defb 0ebh,084h,034h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,001h,071h            ; pitch_env
	defb 0d3h                      ; octave
	defb 06fh
	defb 0edh,044h                 ; adsr_attack
	defb 08fh,09bh
	defb 0d2h                      ; octave
	defb 013h
	defb 0d3h                      ; octave
	defb 0bbh,083h,06fh,08fh,09bh
	defb 0d2h                      ; octave
	defb 013h,03fh
	defb 0dch                      ; min_volume_off
	defb 0fah                      ; return
; ACC1h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_41:
	defb 0e9h,006h                 ; tempo
	defb 0f0h,001h,021h            ; pitch_env
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,020h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 019h
	defb 0eah,00dh                 ; volume
	defb 013h
	defb 0d2h                      ; octave
	defb 0b3h
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0f8h,00dh                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d4h                      ; octave
	defb 0b1h
	defb 0d3h                      ; octave
	defb 011h
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0c3h
	defb 0d2h                      ; octave
	defb 087h,09bh,0c3h,0b7h,085h
	defb 0d1h                      ; octave
	defb 01bh,011h
	defb 0d2h                      ; octave
	defb 0bbh,085h,097h,0c5h,087h,0c9h
	defb 0fah                      ; return
; AD06h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_42:
	defb 0e9h,006h                 ; tempo
	defb 0f0h,001h,021h            ; pitch_env
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,020h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 0b9h
	defb 0eah,00dh                 ; volume
	defb 0b3h,093h
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0f8h,00dh                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d4h                      ; octave
	defb 091h,0b1h
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0c3h
	defb 0d2h                      ; octave
	defb 067h,077h,0c7h,097h,065h,0bbh,0b1h,09bh
	defb 065h,075h,0c3h,0c3h,065h,0cbh
	defb 0fah                      ; return
; AD48h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_43:
	defb 0e9h,006h                 ; tempo
	defb 0f0h,001h,021h            ; pitch_env
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,020h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 019h
	defb 0eah,00dh                 ; volume
	defb 013h
	defb 0d2h                      ; octave
	defb 0b3h
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0f8h,00dh                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d4h                      ; octave
	defb 0b1h
	defb 0d3h                      ; octave
	defb 011h
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0c3h
	defb 0d2h                      ; octave
	defb 087h,09bh,0c3h,0b7h,085h
	defb 0d1h                      ; octave
	defb 01bh,011h
	defb 0d2h                      ; octave
	defb 0bbh,085h,097h,0c5h,087h,0c9h
	defb 0fah                      ; return
; AD8Dh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_44:
	defb 0f8h,002h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0edh,01ah                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,001h,041h            ; pitch_env
	defb 0d2h                      ; octave
	defb 062h
	defb 0d1h                      ; octave
	defb 018h
	defb 0d2h                      ; octave
	defb 0b1h,091h,0b2h
	defb 0d1h                      ; octave
	defb 048h,061h,081h,062h,0b8h,091h,0b1h,091h
	defb 080h,068h
	defb 0fah                      ; return
; ADB5h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_45:
	defb 0feh,001h                 ; mode
	defb 0eeh,081h                 ; detune
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,004h                 ; volume
	defb 0ebh,009h,01bh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; ADE4h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_46:
	defb 0e9h,006h                 ; tempo
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,004h                 ; volume
	defb 0ebh,009h,01bh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 060h,010h,040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h
	defb 0fbh,003h                 ; repeat
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 040h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 010h,060h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 060h,010h,040h,060h
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 060h
	defb 0efh                      ; detune_off
	defb 0fah                      ; return
; AE29h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_47:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0edh,071h                 ; adsr_attack
	defb 0ebh,084h,034h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,001h,071h            ; pitch_env
	defb 0d3h                      ; octave
	defb 09fh
	defb 0edh,044h                 ; adsr_attack
	defb 0bfh
	defb 0d2h                      ; octave
	defb 01bh,043h,03bh
	defb 0d3h                      ; octave
	defb 0b3h,09fh,0bfh
	defb 0d2h                      ; octave
	defb 01bh,043h,06fh
	defb 0dch                      ; min_volume_off
	defb 0fah                      ; return
; AE4Dh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_48:
	defb 0e9h,006h                 ; tempo
	defb 0f0h,001h,021h            ; pitch_env
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,016h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 099h,093h,083h
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0f8h,00dh                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d3h                      ; octave
	defb 041h,061h,0c3h
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0eah,00bh                 ; volume
	defb 0d2h                      ; octave
	defb 047h,06bh,0c3h,087h,045h,09bh,091h,08bh
	defb 045h,067h,0c5h,047h,0c9h
	defb 0fah                      ; return
; AE8Ch. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_49:
	defb 0e9h,006h                 ; tempo
	defb 0f0h,001h,021h            ; pitch_env
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,016h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 073h,0c3h,0c1h,072h,0c0h,062h,0c0h
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0f8h,00dh                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d3h                      ; octave
	defb 021h,041h,0c3h
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0eah,00bh                 ; volume
	defb 0d2h                      ; octave
	defb 027h,047h,0c7h,067h,025h,07bh,071h,06bh
	defb 025h,045h,0c3h,0c3h,025h,0cbh
	defb 0fah                      ; return
; AED0h. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_50:
	defb 0e9h,006h                 ; tempo
	defb 0f0h,001h,021h            ; pitch_env
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,016h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 099h,093h,083h
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0f8h,00dh                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d3h                      ; octave
	defb 041h,061h,0c3h
	defb 0f4h,00dh,00ah,00ah       ; wave_seq
	defb 012h
	defb 0ebh,009h,03eh,011h       ; adsr
	defb 0eah,00bh                 ; volume
	defb 0d2h                      ; octave
	defb 047h,06bh,0c3h,087h,045h,09bh,091h,08bh
	defb 045h,067h,0c5h,047h,0c9h
	defb 0fah                      ; return
; AF0Fh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_51:
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,001h,041h            ; pitch_env
	defb 0d2h                      ; octave
	defb 062h
	defb 0d1h                      ; octave
	defb 018h
	defb 0d2h                      ; octave
	defb 0b1h,091h,0b2h
	defb 0d1h                      ; octave
	defb 048h,061h,081h,062h,0b8h,091h,0b1h,091h
	defb 080h,068h,043h
	defb 0fah                      ; return
; AF3Dh. Phrase called (F9h) by song 99h. Ends with FAh (return).
song_99_phrase_52:
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,001h,041h            ; pitch_env
	defb 0d2h                      ; octave
	defb 062h
	defb 0d1h                      ; octave
	defb 018h
	defb 0d2h                      ; octave
	defb 0b1h,091h,0b2h
	defb 0d1h                      ; octave
	defb 048h,061h,081h,062h,0b8h,091h,0b1h,091h
	defb 080h,068h
	defb 0e9h,006h                 ; tempo
	defb 084h
	defb 0fah                      ; return
; AF6Ch. Song 9Bh, PSG A stream.
song_9b_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,00fh                 ; tempo
	defb 0c0h
	defb 0eeh,090h                 ; detune
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,062h            ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0d4h                      ; octave
	defb 01fh
	defb 0d3h                      ; octave
	defb 01fh
	defb 0e9h,00fh                 ; tempo
	defb 00eh
	defb 0ffh                      ; end
; AF88h. Song 9Bh, PSG B stream.
song_9b_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,06fh            ; pitch_env
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,0a1h       ; adsr
	defb 0d5h                      ; octave
	defb 001h,071h,061h
	defb 0d4h                      ; octave
	defb 019h
	defb 0d5h                      ; octave
	defb 001h,071h,061h
	defb 0d4h                      ; octave
	defb 019h
	defb 0eah,00ah                 ; volume
	defb 0ebh,001h,047h,0f1h       ; adsr
	defb 0e9h,00fh                 ; tempo
	defb 00fh
	defb 0ffh                      ; end
; AFABh. Song 9Bh, PSG C stream.
song_9b_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,007h,06fh            ; pitch_env
	defb 0eah,009h                 ; volume
	defb 0ebh,007h,0f8h,0f1h       ; adsr
	defb 0d4h                      ; octave
	defb 001h,071h,061h
	defb 0d3h                      ; octave
	defb 019h
	defb 0d4h                      ; octave
	defb 001h,071h,061h
	defb 0d3h                      ; octave
	defb 019h
	defb 0e9h,00fh                 ; tempo
	defb 00fh
	defb 0ffh                      ; end
; AFCAh. Song 9Bh, SCC 1 stream.
song_9b_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,04bh                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,06fh            ; pitch_env
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,057h,0a1h       ; adsr
	defb 0d5h                      ; octave
	defb 001h,071h,061h
	defb 0d4h                      ; octave
	defb 019h
	defb 0d5h                      ; octave
	defb 001h,071h,061h
	defb 0d4h                      ; octave
	defb 019h
	defb 0ebh,047h,047h,0f1h       ; adsr
	defb 0e9h,00fh                 ; tempo
	defb 00fh
	defb 0ffh                      ; end
; AFEEh. Song 9Bh, SCC 2 stream.
song_9b_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00fh                 ; tempo
	defb 0c0h
	defb 0eeh,097h                 ; detune
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,06fh            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0ebh,007h,017h,0f1h       ; adsr
	defb 0d5h                      ; octave
	defb 001h,071h,061h
	defb 0d4h                      ; octave
	defb 019h
	defb 0d5h                      ; octave
	defb 001h,071h,061h
	defb 0d4h                      ; octave
	defb 019h
	defb 0ebh,017h,017h,0f1h       ; adsr
	defb 0e9h,00fh                 ; tempo
	defb 00eh
	defb 0ffh                      ; end
; B016h. Song 9Bh, SCC 3 stream.
song_9b_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,062h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 0d4h                      ; octave
	defb 01fh
	defb 0d3h                      ; octave
	defb 01fh
	defb 0e9h,00fh                 ; tempo
	defb 00fh
	defb 0ffh                      ; end
; B02Fh. Song 9Bh, SCC 4 stream.
song_9b_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,062h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 0d3h                      ; octave
	defb 07fh
	defb 0d2h                      ; octave
	defb 07fh
	defb 0e9h,00fh                 ; tempo
	defb 08fh
	defb 0ffh                      ; end
; B048h. Song 9Bh, SCC 5 stream.
song_9b_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00fh                 ; tempo
	defb 0c1h
	defb 0e9h,008h                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0f0h,007h,062h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0edh,051h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 0d3h                      ; octave
	defb 07fh
	defb 0d2h                      ; octave
	defb 07fh
	defb 0e9h,00fh                 ; tempo
	defb 08dh
	defb 0ffh                      ; end
; B066h. Song 9Ch, PSG A stream.
song_9c_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b3h,0a3h,0a3h,0a3h,0a1h,011h,071h,0a1h
	defb 0b3h,0a3h,0a3h,0a3h,0a1h,071h,0a3h,0b3h
	defb 0a3h,0a3h,0a3h,0a1h,071h,0a1h,071h,0b3h
	defb 0a3h,0a3h,0a3h,0a1h,011h,070h,070h,0a1h
	defb 0fbh,002h                 ; repeat
	defb 0feh,004h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0d0h                      ; octave
	defb 0a3h,0a3h,071h,0a3h,0a1h,073h,0a3h,0a3h
	defb 0a3h,071h,0a3h,0a1h,073h,0a3h,0a3h,0a3h
	defb 071h,0a3h,0a1h,073h,0a3h,0a3h,0a3h,071h
	defb 0a3h,0a1h
	defb 0e9h,002h                 ; tempo
	defb 075h,075h,075h
	defb 0e9h,009h                 ; tempo
	defb 0a3h
	defb 0fdh                      ; jump
	defw song_9c_psg_a
; B0B8h. Song 9Ch, PSG B stream.
song_9c_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eeh,084h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,01bh,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 001h,0a1h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 003h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 001h,0a1h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 003h
	defb 0fbh,002h                 ; repeat
	defb 0f0h,000h                 ; pitch_env
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eeh,084h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,01bh,051h       ; adsr
	defb 0d5h                      ; octave
	defb 093h,093h
	defb 0d4h                      ; octave
	defb 091h
	defb 0d5h                      ; octave
	defb 093h,091h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 093h,083h,083h
	defb 0d4h                      ; octave
	defb 081h
	defb 0d5h                      ; octave
	defb 083h,081h
	defb 0d4h                      ; octave
	defb 023h
	defb 0d5h                      ; octave
	defb 083h,093h,093h
	defb 0d4h                      ; octave
	defb 091h
	defb 0d5h                      ; octave
	defb 093h,091h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 093h,083h,083h
	defb 0d4h                      ; octave
	defb 081h
	defb 0d5h                      ; octave
	defb 083h,081h
	defb 0d4h                      ; octave
	defb 023h
	defb 0d5h                      ; octave
	defb 083h
	defb 0fdh                      ; jump
	defw song_9c_psg_b
; B12Ch. Song 9Ch, PSG C stream.
song_9c_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eeh,004h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,01bh,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 001h,0a1h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 003h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 001h,0a1h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 003h
	defb 0fbh,002h                 ; repeat
	defb 0f0h,000h                 ; pitch_env
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eeh,004h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,01bh,051h       ; adsr
	defb 0d5h                      ; octave
	defb 093h,093h
	defb 0d4h                      ; octave
	defb 091h
	defb 0d5h                      ; octave
	defb 093h,091h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 093h,083h,083h
	defb 0d4h                      ; octave
	defb 081h
	defb 0d5h                      ; octave
	defb 083h,081h
	defb 0d4h                      ; octave
	defb 023h
	defb 0d5h                      ; octave
	defb 083h,093h,093h
	defb 0d4h                      ; octave
	defb 091h
	defb 0d5h                      ; octave
	defb 093h,091h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 093h,083h,083h
	defb 0d4h                      ; octave
	defb 081h
	defb 0d5h                      ; octave
	defb 083h,081h
	defb 0d4h                      ; octave
	defb 023h
	defb 0d5h                      ; octave
	defb 083h
	defb 0fdh                      ; jump
	defw song_9c_psg_c
; B1A0h. Song 9Ch, SCC 1 stream.
song_9c_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,031h       ; adsr
	defb 0f0h,00dh,022h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 001h,0a1h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 003h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 001h,0a1h,003h,003h,003h,003h,001h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 003h
	defb 0fbh,002h                 ; repeat
	defb 0f0h,000h                 ; pitch_env
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,061h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 093h,093h
	defb 0d4h                      ; octave
	defb 091h
	defb 0d5h                      ; octave
	defb 093h,091h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 093h,083h,083h
	defb 0d4h                      ; octave
	defb 081h
	defb 0d5h                      ; octave
	defb 083h,081h
	defb 0d4h                      ; octave
	defb 023h
	defb 0d5h                      ; octave
	defb 083h,093h,093h
	defb 0d4h                      ; octave
	defb 091h
	defb 0d5h                      ; octave
	defb 093h,091h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 093h,083h,083h
	defb 0d4h                      ; octave
	defb 081h
	defb 0d5h                      ; octave
	defb 083h,081h
	defb 0d4h                      ; octave
	defb 023h
	defb 0d5h                      ; octave
	defb 083h
	defb 0fdh                      ; jump
	defw song_9c_scc_1
; B21Bh. Song 9Ch, SCC 2 stream.
song_9c_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0f1h,00dh,050h,001h,00ah  ; wave_morph
	defb 0eah,00eh                 ; volume
	defb 0edh,094h                 ; adsr_attack
	defb 0ebh,087h,027h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,00dh,074h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 07bh,07bh,06bh,06bh,05bh,05bh,03bh,03bh
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f1h,089h,00dh,001h,00ah  ; wave_morph
	defb 0e9h,009h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0edh,094h                 ; adsr_attack
	defb 0ebh,087h,027h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,00dh,072h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 009h,06dh
	defb 0d4h                      ; octave
	defb 0b9h
	defb 0d3h                      ; octave
	defb 05dh
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_9c_scc_2
; B260h. Song 9Ch, SCC 3 stream.
song_9c_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0c2h
	defb 0eeh,083h                 ; detune
	defb 0f2h,001h                 ; morph_bit3
	defb 0eah,00ah                 ; volume
	defb 0edh,093h                 ; adsr_attack
	defb 0ebh,081h,027h,0f1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,00dh,074h            ; pitch_env
	defb 0d4h                      ; octave
	defb 07bh,07bh,06bh,06bh,05bh,05bh,03bh,03bh
	defb 07bh,07bh,06bh,06bh,05bh,05bh,03bh,038h
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,009h                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0edh,094h                 ; adsr_attack
	defb 0ebh,087h,027h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,00dh,071h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 069h
	defb 0d2h                      ; octave
	defb 00dh
	defb 0d3h                      ; octave
	defb 059h,0bdh
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_9c_scc_3
; B2A9h. Song 9Ch, SCC 4 stream.
song_9c_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,03bh,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 001h,031h,0a1h,091h,0a1h,031h,001h,031h
	defb 091h,021h,031h,081h,001h,031h,0a1h,021h
	defb 031h,091h,001h,021h,031h,061h,091h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d3h                      ; octave
	defb 081h
	defb 0d2h                      ; octave
	defb 001h,051h
	defb 0d3h                      ; octave
	defb 071h,081h
	defb 0d2h                      ; octave
	defb 001h,021h,051h,081h,071h,081h,021h,001h
	defb 031h,0a1h,001h,031h,091h,021h,031h,071h
	defb 0a1h,001h,081h
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,012h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0edh,044h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,008h,081h            ; pitch_env
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 091h
	defb 0d1h                      ; octave
	defb 005h,031h
	defb 0d2h                      ; octave
	defb 091h
	defb 0d1h                      ; octave
	defb 009h,021h
	defb 0d2h                      ; octave
	defb 081h,0b5h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 081h,0b9h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 091h
	defb 0d1h                      ; octave
	defb 005h,031h
	defb 0d2h                      ; octave
	defb 091h
	defb 0d1h                      ; octave
	defb 009h,021h
	defb 0d2h                      ; octave
	defb 081h,0b5h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 081h,059h
	defb 0fdh                      ; jump
	defw song_9c_scc_4
; B331h. Song 9Ch, SCC 5 stream.
song_9c_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0c2h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0eeh,081h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,017h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 001h,031h,0a1h,091h,0a1h,031h,001h,031h
	defb 091h,021h,031h,081h,001h,031h,0a1h,021h
	defb 031h,091h,001h,021h,031h,061h,091h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d3h                      ; octave
	defb 081h
	defb 0d2h                      ; octave
	defb 001h,051h
	defb 0d3h                      ; octave
	defb 071h,081h
	defb 0d2h                      ; octave
	defb 001h,021h,051h,081h,071h,081h,021h,001h
	defb 031h,0a1h,001h,031h,091h,021h,031h,071h
	defb 0a1h,001h,081h
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,012h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,007h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,008h,081h            ; pitch_env
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 091h
	defb 0d1h                      ; octave
	defb 005h,031h
	defb 0d2h                      ; octave
	defb 091h
	defb 0d1h                      ; octave
	defb 009h,021h
	defb 0d2h                      ; octave
	defb 081h,0b5h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 081h,0b9h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 091h
	defb 0d1h                      ; octave
	defb 005h,031h
	defb 0d2h                      ; octave
	defb 091h
	defb 0d1h                      ; octave
	defb 009h,021h
	defb 0d2h                      ; octave
	defb 091h,0b5h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 081h,056h
	defb 0fdh                      ; jump
	defw song_9c_scc_5
; B3BEh. Song 9Fh, PSG A stream.
song_9f_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,012h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0d4h                      ; octave
	defb 09fh,097h
	defb 0d3h                      ; octave
	defb 053h,04bh,05fh,097h
	defb 0d4h                      ; octave
	defb 09fh
	defb 0d3h                      ; octave
	defb 06fh,067h,027h
	defb 0d4h                      ; octave
	defb 04fh,05fh,04fh,047h,057h,04fh
	defb 0fdh                      ; jump
	defw song_9f_psg_a
; B3DCh. Song 9Fh, PSG B stream.
song_9f_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,012h                 ; tempo
	defb 0eeh,084h                 ; detune
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 0d4h                      ; octave
	defb 09fh,097h
	defb 0d3h                      ; octave
	defb 053h,04bh,05fh,097h
	defb 0d4h                      ; octave
	defb 09fh
	defb 0d3h                      ; octave
	defb 06fh,067h,027h
	defb 0d4h                      ; octave
	defb 04fh,05fh,04fh,047h,057h,04fh
	defb 0fdh                      ; jump
	defw song_9f_psg_b
; B3FDh. Song 9Fh, PSG C stream.
song_9f_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,012h                 ; tempo
	defb 0eeh,004h                 ; detune
	defb 0ech                      ; adsr_off
	defb 0c1h
	defb 0eah,004h                 ; volume
	defb 0d4h                      ; octave
	defb 09fh,097h
	defb 0d3h                      ; octave
	defb 053h,04bh,05fh,097h
	defb 0d4h                      ; octave
	defb 09fh
	defb 0d3h                      ; octave
	defb 06fh,067h,027h
	defb 0d4h                      ; octave
	defb 04fh,05fh,04fh,047h,057h,04dh
	defb 0fdh                      ; jump
	defw song_9f_psg_c
; B41Fh. Song 9Fh, SCC 1 stream.
song_9f_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,012h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0edh,042h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d5h                      ; octave
	defb 09dh
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 099h
	defb 0edh,045h                 ; adsr_attack
	defb 0ebh,087h,038h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0eah,00fh                 ; volume
	defb 0d4h                      ; octave
	defb 053h,04bh,05dh
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 051h
	defb 0eah,00fh                 ; volume
	defb 0edh,045h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 097h
	defb 0d5h                      ; octave
	defb 09dh
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 091h
	defb 0eah,00fh                 ; volume
	defb 0edh,045h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 0d4h                      ; octave
	defb 06dh
	defb 0ech                      ; adsr_off
	defb 0eah,008h                 ; volume
	defb 069h
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,012h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0edh,045h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 027h
	defb 0d5h                      ; octave
	defb 04dh
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 041h
	defb 0eah,00fh                 ; volume
	defb 0edh,045h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 05dh
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 051h
	defb 0eah,00fh                 ; volume
	defb 0edh,045h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 04dh
	defb 0ech                      ; adsr_off
	defb 0eah,008h                 ; volume
	defb 049h
	defb 0eah,00fh                 ; volume
	defb 0edh,035h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 057h
	defb 0dbh,006h                 ; min_volume
	defb 047h
	defb 0ech                      ; adsr_off
	defb 0eah,008h                 ; volume
	defb 041h
	defb 0eah,007h                 ; volume
	defb 041h
	defb 0eah,006h                 ; volume
	defb 041h
	defb 0eah,005h                 ; volume
	defb 041h
	defb 0fdh                      ; jump
	defw song_9f_scc_1
; B4B3h. Song 9Fh, SCC 2 stream.
song_9f_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,089h,025h,001h,018h  ; wave_morph
	defb 0e9h,012h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,00fh                 ; volume
	defb 0edh,0a1h                 ; adsr_attack
	defb 0ebh,087h,037h,0a1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,00bh,051h            ; pitch_env
	defb 0d1h                      ; octave
	defb 007h
	defb 0edh,017h                 ; adsr_attack
	defb 0d2h                      ; octave
	defb 0bbh,063h,093h,087h,091h,0b1h
	defb 0d1h                      ; octave
	defb 007h,027h
	defb 0dbh,004h                 ; min_volume
	defb 04fh
	defb 0f6h                      ; morph_off
	defb 0f8h,025h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0e9h,001h                 ; tempo
	defb 0f0h,00bh,002h            ; pitch_env
	defb 0e9h,012h                 ; tempo
	defb 0eah,002h                 ; volume
	defb 041h
	defb 0feh,001h                 ; mode
	defb 0f1h,089h,025h,001h,018h  ; wave_morph
	defb 0e9h,012h                 ; tempo
	defb 0f0h,00bh,051h            ; pitch_env
	defb 0eah,00fh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d1h                      ; octave
	defb 021h,001h
	defb 0d2h                      ; octave
	defb 0b1h,095h,0b1h,081h,091h
	defb 0e9h,004h                 ; tempo
	defb 0b5h
	defb 0d1h                      ; octave
	defb 005h,025h
	defb 0e9h,012h                 ; tempo
	defb 043h
	defb 0d2h                      ; octave
	defb 09dh
	defb 0e9h,001h                 ; tempo
	defb 0f0h,00bh,002h            ; pitch_env
	defb 0e9h,012h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,025h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 091h
	defb 0eah,002h                 ; volume
	defb 091h
	defb 0eah,001h                 ; volume
	defb 091h
	defb 0f1h,089h,025h,001h,018h  ; wave_morph
	defb 0f0h,00bh,051h            ; pitch_env
	defb 0eah,00fh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 087h,09dh
	defb 0e9h,001h                 ; tempo
	defb 0f0h,00bh,002h            ; pitch_env
	defb 0e9h,012h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,025h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 091h
	defb 0f0h,00bh,051h            ; pitch_env
	defb 0f1h,089h,025h,001h,018h  ; wave_morph
	defb 0eah,00fh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 04dh
	defb 0e9h,001h                 ; tempo
	defb 0f0h,00bh,002h            ; pitch_env
	defb 0e9h,012h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,025h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 041h
	defb 0f0h,00bh,051h            ; pitch_env
	defb 0f1h,089h,025h,001h,018h  ; wave_morph
	defb 0eah,00fh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 05fh,04dh
	defb 0e9h,001h                 ; tempo
	defb 0f0h,00bh,002h            ; pitch_env
	defb 0e9h,012h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0f6h                      ; morph_off
	defb 0f8h,025h                 ; wave
	defb 041h
	defb 0fdh                      ; jump
	defw song_9f_scc_2
; B58Bh. Song 9Fh, SCC 3 stream.
song_9f_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c2h
; B592h. Loop or jump target in song 9Fh.
song_9f_loop_1:
	defb 0f2h,000h                 ; morph_bit3
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,012h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0f0h,00bh,052h            ; pitch_env
	defb 0edh,0a1h                 ; adsr_attack
	defb 0ebh,087h,016h,0b1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0d1h                      ; octave
	defb 007h
	defb 0d2h                      ; octave
	defb 0bbh,063h,093h,087h,091h,0b1h
	defb 0d1h                      ; octave
	defb 007h,027h,04fh
	defb 0f8h,002h                 ; wave
	defb 041h,021h,001h
	defb 0f2h,002h                 ; morph_bit3
	defb 0d2h                      ; octave
	defb 0b1h,095h,0b1h,081h,091h
	defb 0e9h,004h                 ; tempo
	defb 0b5h
	defb 0d1h                      ; octave
	defb 005h,025h
	defb 0e9h,012h                 ; tempo
	defb 043h
	defb 0d2h                      ; octave
	defb 09fh,093h,087h,09fh,04fh,05fh
	defb 0dbh,006h                 ; min_volume
	defb 047h
	defb 0e9h,001h                 ; tempo
	defb 0f0h,00bh,002h            ; pitch_env
	defb 0e9h,012h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,006h                 ; volume
	defb 041h
	defb 0eah,005h                 ; volume
	defb 041h
	defb 0eah,004h                 ; volume
	defb 041h
	defb 0eah,003h                 ; volume
	defb 041h
	defb 0fdh                      ; jump
	defw song_9f_loop_1
; B5E9h. Song 9Fh, SCC 4 stream.
song_9f_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,012h                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0edh,071h                 ; adsr_attack
	defb 0ebh,087h,037h,0a1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,00bh,031h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0c2h,044h
	defb 0edh,035h                 ; adsr_attack
	defb 067h,037h,033h
	defb 0d3h                      ; octave
	defb 0bbh
	defb 0d2h                      ; octave
	defb 09dh
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 091h
	defb 0eah,009h                 ; volume
	defb 0edh,035h                 ; adsr_attack
	defb 0ebh,087h,037h,0a1h       ; adsr
	defb 0b7h
	defb 0d1h                      ; octave
	defb 0ebh,089h,017h,0a1h       ; adsr
	defb 00dh
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 001h
	defb 0eah,009h                 ; volume
	defb 0edh,035h                 ; adsr_attack
	defb 0ebh,087h,037h,0a1h       ; adsr
	defb 0ebh,087h,037h,0a1h       ; adsr
	defb 0d2h                      ; octave
	defb 04dh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 045h
	defb 0eah,003h                 ; volume
	defb 043h
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,012h                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0edh,035h                 ; adsr_attack
	defb 0ebh,087h,037h,0a1h       ; adsr
	defb 05fh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 057h
	defb 0eah,009h                 ; volume
	defb 0edh,035h                 ; adsr_attack
	defb 0ebh,087h,037h,0a1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 02dh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 021h
	defb 0eah,009h                 ; volume
	defb 0edh,035h                 ; adsr_attack
	defb 0ebh,087h,037h,0a1h       ; adsr
	defb 0d3h                      ; octave
	defb 0b3h
	defb 0d2h                      ; octave
	defb 00bh,027h
	defb 0dbh,005h                 ; min_volume
	defb 0d3h                      ; octave
	defb 0bdh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0b5h
	defb 0eah,003h                 ; volume
	defb 0b1h
	defb 0eah,002h                 ; volume
	defb 0b1h
	defb 0fdh                      ; jump
	defw song_9f_scc_4
; B674h. Song 9Fh, SCC 5 stream.
song_9f_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,012h                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0c1h
	defb 0eah,005h                 ; volume
	defb 0edh,032h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00bh,031h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0c3h,043h,067h,037h,033h
	defb 0d3h                      ; octave
	defb 0bbh
	defb 0d2h                      ; octave
	defb 095h
	defb 0efh                      ; detune_off
	defb 0eah,007h                 ; volume
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,087h,017h,0b1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 02dh
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 023h
	defb 0eeh,082h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0edh,032h                 ; adsr_attack
	defb 0ebh,089h,017h,0a1h       ; adsr
	defb 0d1h                      ; octave
	defb 00dh
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,012h                 ; tempo
	defb 0ebh,087h,017h,0a1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 0d2h                      ; octave
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 007h
	defb 0eah,008h                 ; volume
	defb 0edh,032h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 02dh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 02bh
	defb 0eeh,082h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0edh,032h                 ; adsr_attack
	defb 0ebh,087h,017h,0a1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 02dh
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 021h
	defb 0eah,005h                 ; volume
	defb 0edh,032h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 0d3h                      ; octave
	defb 0b3h
	defb 0d2h                      ; octave
	defb 00bh,027h
	defb 0d3h                      ; octave
	defb 0b5h
	defb 0efh                      ; detune_off
	defb 0eah,008h                 ; volume
	defb 0dbh,005h                 ; min_volume
	defb 087h
	defb 0f0h,000h                 ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 081h
	defb 0eah,004h                 ; volume
	defb 081h
	defb 0eah,003h                 ; volume
	defb 081h
	defb 0eah,002h                 ; volume
	defb 081h
	defb 0fdh                      ; jump
	defw song_9f_scc_5
; B708h. Song 89h, PSG A stream.
song_89_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b1h,0adh,0b1h,0a7h,021h,001h,021h,0b1h
	defb 0adh,0b1h,0a5h
	defb 0d1h                      ; octave
	defb 090h,090h,080h,080h,070h,070h,060h,060h
	defb 0d0h                      ; octave
	defb 0b1h,0adh,0b1h,0a7h,021h,001h,021h,0b1h
	defb 0adh,0b1h,0a1h
	defb 0d1h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 063h,063h,063h,063h,063h,063h,073h,073h
	defb 073h,073h,073h,073h,083h,083h,083h,093h
	defb 093h,093h
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b1h,0adh,0b1h,0a7h,021h,001h,021h,0b1h
	defb 0adh,0b1h,0a5h
	defb 0d1h                      ; octave
	defb 090h,090h,080h,080h,070h,070h,060h,060h
	defb 0d0h                      ; octave
	defb 0b1h,0adh,0b1h,0a7h,021h,001h,021h,0b1h
	defb 0adh,0b1h,0a1h
	defb 0d1h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 063h,063h,063h,063h,063h,063h,073h,073h
	defb 073h,073h,073h,073h,083h,083h,083h,093h
	defb 093h,093h
	defb 0fdh                      ; jump
	defw song_89_psg_a
; B77Fh. Song 89h, PSG B stream.
song_89_psg_b:
	defb 0feh,001h                 ; mode
	defb 0eeh,082h                 ; detune
	defb 0e9h,006h                 ; tempo
	defb 0c1h
	defb 0d6h,004h,001h            ; slide_up
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,026h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,070h,060h,030h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h,070h,060h,030h
	defb 090h,070h,060h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h
	defb 0fbh,003h                 ; repeat
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,070h,060h,030h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h,070h,060h,030h
	defb 090h,070h,060h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0c1h
	defb 0d6h,004h,001h            ; slide_up
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,026h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,080h,070h,040h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h,080h,070h,040h
	defb 0a0h,080h,070h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0fbh,003h                 ; repeat
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,080h,070h,040h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h,080h,070h,040h
	defb 0a0h,080h,070h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h
	defb 0fdh                      ; jump
	defw song_89_psg_b
; B848h. Song 89h, SCC 2 stream.
song_89_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0f0h,00fh,011h            ; pitch_env
	defb 0d6h,050h,001h            ; slide_up
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,02bh,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 031h,031h,031h,031h,031h,031h,031h,031h
	defb 0fbh,008h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,00ah                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0f0h,00fh,011h            ; pitch_env
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,02bh,002h       ; adsr
	defb 0d6h,050h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 041h,041h,041h,041h,041h,041h,041h,041h
	defb 0fbh,008h                 ; repeat
	defb 0fdh                      ; jump
	defw song_89_scc_2
; B888h. Song 89h, SCC 3 stream.
song_89_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f4h,054h,052h,052h       ; wave_seq
	defb 003h
	defb 0d6h,004h,001h            ; slide_up
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,027h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,070h,060h,030h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h,070h,060h,030h
	defb 090h,070h,060h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h
	defb 0fbh,003h                 ; repeat
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,070h,060h,030h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h,070h,060h,030h
	defb 090h,070h,060h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,030h,000h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f4h,054h,052h,052h       ; wave_seq
	defb 003h
	defb 0d6h,004h,001h            ; slide_up
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,027h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,080h,070h,040h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h,080h,070h,040h
	defb 0a0h,080h,070h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0fbh,003h                 ; repeat
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,080h,070h,040h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h,080h,070h,040h
	defb 0a0h,080h,070h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h,040h,070h,040h,010h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 010h
	defb 0fdh                      ; jump
	defw song_89_scc_3
; B95Dh. Song 89h, SCC 4 stream.
song_89_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,009h,027h,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00fh,056h            ; pitch_env
	defb 0d6h,070h,003h            ; slide_up
	defb 0d4h                      ; octave
	defb 095h,065h
	defb 0d3h                      ; octave
	defb 035h,02dh
	defb 0d4h                      ; octave
	defb 095h,065h
	defb 0d3h                      ; octave
	defb 035h,025h,067h
	defb 0d4h                      ; octave
	defb 095h,065h
	defb 0d3h                      ; octave
	defb 035h,02dh
	defb 0d4h                      ; octave
	defb 095h,065h
	defb 0d3h                      ; octave
	defb 035h,025h,063h,053h
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,009h,027h,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00fh,056h            ; pitch_env
	defb 0d6h,060h,003h            ; slide_up
	defb 0d4h                      ; octave
	defb 0a5h,095h
	defb 0d3h                      ; octave
	defb 045h,03dh
	defb 0d4h                      ; octave
	defb 0a5h,095h
	defb 0d3h                      ; octave
	defb 045h,035h,077h
	defb 0d4h                      ; octave
	defb 0a5h,095h
	defb 0d3h                      ; octave
	defb 045h,03dh
	defb 0d4h                      ; octave
	defb 0a5h,095h
	defb 0d3h                      ; octave
	defb 045h,035h,073h,063h
	defb 0fdh                      ; jump
	defw song_89_scc_4
; B9BEh. Song 89h, SCC 5 stream.
song_89_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eeh,088h                 ; detune
	defb 0ech                      ; adsr_off
	defb 0eah,006h                 ; volume
	defb 0d6h,070h,003h            ; slide_up
	defb 0f0h,00fh,056h            ; pitch_env
	defb 0d4h                      ; octave
	defb 097h,065h
	defb 0d3h                      ; octave
	defb 035h,02dh
	defb 0d4h                      ; octave
	defb 095h,065h
	defb 0d3h                      ; octave
	defb 035h,025h,067h
	defb 0d4h                      ; octave
	defb 095h,065h
	defb 0d3h                      ; octave
	defb 035h,02dh
	defb 0d4h                      ; octave
	defb 095h,065h
	defb 0d3h                      ; octave
	defb 035h,025h,063h,051h
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eeh,088h                 ; detune
	defb 0ech                      ; adsr_off
	defb 0eah,006h                 ; volume
	defb 0f0h,00fh,057h            ; pitch_env
	defb 0d6h,060h,003h            ; slide_up
	defb 0d4h                      ; octave
	defb 0a7h,095h
	defb 0d3h                      ; octave
	defb 045h,03dh
	defb 0d4h                      ; octave
	defb 0a5h,095h
	defb 0d3h                      ; octave
	defb 045h,035h,077h
	defb 0d4h                      ; octave
	defb 0a5h,095h
	defb 0d3h                      ; octave
	defb 045h,03dh
	defb 0d4h                      ; octave
	defb 0a5h,095h
	defb 0d3h                      ; octave
	defb 045h,035h,073h,061h
	defb 0fdh                      ; jump
	defw song_89_scc_5
; BA19h. Song 80h, PSG A stream.
song_80_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,00bh                 ; tempo
	defb 0f5h                      ; mark
	defb 0b7h,0b1h,0b5h,0a0h,0a0h,0a0h,0a0h,01bh
	defb 0fbh,003h                 ; repeat
	defb 0b7h,0b1h,0b5h,0a0h,0a0h,0a0h,0a0h,015h
	defb 0b5h
	defb 0fdh                      ; jump
	defw song_80_psg_a
; BA34h. Song 80h, PSG B stream.
song_80_psg_b:
	defb 0feh,001h                 ; mode
	defb 0eeh,081h                 ; detune
	defb 0e9h,00bh                 ; tempo
	defb 0c1h
	defb 0dbh,002h                 ; min_volume
	defb 0eah,006h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0f0h,007h,022h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0a1h
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0eah,005h                 ; volume
	defb 061h,071h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 071h
	defb 0e9h,001h                 ; tempo
	defb 0c2h,0c5h,0c4h,0c5h,0c4h,0c5h,0c4h,0c7h
	defb 0e9h,00bh                 ; tempo
	defb 0c0h,0c2h
	defb 0eah,006h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0a1h
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0eah,005h                 ; volume
	defb 061h,071h
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0d0h                      ; octave
	defb 017h
	defb 0feh,001h                 ; mode
	defb 0eeh,081h                 ; detune
	defb 0e9h,00bh                 ; tempo
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0a1h
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 061h,071h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 071h
	defb 0e9h,001h                 ; tempo
	defb 0cah,0cah,0cah,0cah,0cfh,0c5h
	defb 0e9h,00bh                 ; tempo
	defb 0c1h
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0d1h                      ; octave
	defb 005h
	defb 0d2h                      ; octave
	defb 0b5h,0a5h
	defb 0dch                      ; min_volume_off
	defb 09bh
	defb 0fdh                      ; jump
	defw song_80_psg_b
; BABEh. Song 80h, SCC 2 stream.
song_80_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,094h,046h,001h,00ah  ; wave_morph
	defb 0d9h,0d6h,0f0h,001h       ; glide
	defb 0e9h,00bh                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,019h,047h,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 047h,041h,045h,040h,070h,060h,070h,0cbh
	defb 0fbh,003h                 ; repeat
	defb 047h,041h,045h,040h,070h,060h,070h,0c5h
	defb 0a5h
	defb 0fdh                      ; jump
	defw song_80_scc_2
; BAE9h. Song 80h, SCC 3 stream.
song_80_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,00ah                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0f0h,007h,022h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 0a1h
	defb 0f0h,007h,022h            ; pitch_env
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 061h,071h
	defb 0ech                      ; adsr_off
	defb 0f0h,007h,003h            ; pitch_env
	defb 0eah,001h                 ; volume
	defb 071h
	defb 0f8h,009h                 ; wave
	defb 0eeh,082h                 ; detune
	defb 0f0h,007h,051h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,027h,002h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0c2h
	defb 0d2h                      ; octave
	defb 065h
	defb 0d1h                      ; octave
	defb 0a4h,065h,024h
	defb 0d2h                      ; octave
	defb 0a5h,054h
	defb 0d0h                      ; octave
	defb 027h
	defb 0e9h,00bh                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 020h,0c2h
	defb 0efh                      ; detune_off
	defb 0f8h,00ah                 ; wave
	defb 0edh,031h                 ; adsr_attack
	defb 0f0h,007h,022h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 0a1h
	defb 0f0h,007h,022h            ; pitch_env
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 061h,071h
	defb 0f8h,009h                 ; wave
	defb 0edh,031h                 ; adsr_attack
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,074h,0f1h       ; adsr
	defb 0d0h                      ; octave
	defb 019h
	defb 0feh,001h                 ; mode
	defb 0f8h,00ah                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 0a1h
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,074h,0f1h       ; adsr
	defb 0f0h,007h,022h            ; pitch_env
	defb 061h,071h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 071h
	defb 0f8h,009h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,047h,003h       ; adsr
	defb 0d2h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 0f0h,007h,092h            ; pitch_env
	defb 02ah,07ah,01ah
	defb 0d1h                      ; octave
	defb 02ah
	defb 0d2h                      ; octave
	defb 0afh
	defb 0f0h,007h,093h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0a5h
	defb 0e9h,00bh                 ; tempo
	defb 0a1h
	defb 0f8h,009h                 ; wave
	defb 0f0h,007h,003h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,087h,076h,0f1h       ; adsr
	defb 0d1h                      ; octave
	defb 005h
	defb 0d2h                      ; octave
	defb 0b5h,0a5h,09dh
	defb 0fdh                      ; jump
	defw song_80_scc_3
; BBC3h. Song 80h, SCC 4 stream.
song_80_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,00ah                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0f0h,007h,022h            ; pitch_env
	defb 0d2h                      ; octave
	defb 02fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 021h
	defb 0f0h,007h,022h            ; pitch_env
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 011h,021h
	defb 0ech                      ; adsr_off
	defb 0f0h,007h,003h            ; pitch_env
	defb 0eah,001h                 ; volume
	defb 021h
	defb 0f8h,009h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,009h,047h,003h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0f0h,007h,093h            ; pitch_env
	defb 0d2h                      ; octave
	defb 065h
	defb 0d1h                      ; octave
	defb 0a4h,065h,024h
	defb 0d2h                      ; octave
	defb 0a5h,054h
	defb 0d0h                      ; octave
	defb 02ah
	defb 0e9h,00bh                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 021h,0c1h
	defb 0f8h,00ah                 ; wave
	defb 0f0h,007h,022h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 02fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 021h
	defb 0f0h,007h,022h            ; pitch_env
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 011h,021h
	defb 0f8h,009h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,074h,0f1h       ; adsr
	defb 0d1h                      ; octave
	defb 079h
	defb 0feh,001h                 ; mode
	defb 0f8h,00ah                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 02fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 021h
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,074h,0f1h       ; adsr
	defb 0f0h,007h,022h            ; pitch_env
	defb 011h,021h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,093h            ; pitch_env
	defb 021h
	defb 0f8h,009h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,047h,003h       ; adsr
	defb 0d2h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 0c4h,06ah,0aah,07ah,0aah
	defb 0d1h                      ; octave
	defb 06fh
	defb 0f0h,007h,097h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 060h
	defb 0e9h,00bh                 ; tempo
	defb 061h
	defb 0f8h,009h                 ; wave
	defb 0f0h,007h,003h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,087h,076h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 075h,065h,055h,04dh
	defb 0fdh                      ; jump
	defw song_80_scc_4
; BC95h. Song 80h, SCC 5 stream.
song_80_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,00ah                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 06fh
	defb 0ech                      ; adsr_off
	defb 0f0h,007h,022h            ; pitch_env
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 061h
	defb 0f0h,007h,022h            ; pitch_env
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 0d3h                      ; octave
	defb 081h,091h
	defb 0ech                      ; adsr_off
	defb 0f0h,007h,003h            ; pitch_env
	defb 0eah,001h                 ; volume
	defb 091h
	defb 0f8h,009h                 ; wave
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,027h,002h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0f0h,007h,093h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0a5h
	defb 0d1h                      ; octave
	defb 024h
	defb 0d2h                      ; octave
	defb 0a5h,064h,025h
	defb 0d3h                      ; octave
	defb 0a4h
	defb 0d1h                      ; octave
	defb 06ah
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0e9h,00bh                 ; tempo
	defb 061h,0c1h
	defb 0f8h,00ah                 ; wave
	defb 0f0h,007h,022h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 06fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 061h
	defb 0f0h,007h,022h            ; pitch_env
	defb 0ebh,087h,071h,0c1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 0d3h                      ; octave
	defb 081h,091h
	defb 0f8h,009h                 ; wave
	defb 0edh,031h                 ; adsr_attack
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,074h,0f1h       ; adsr
	defb 0d1h                      ; octave
	defb 019h
	defb 0feh,001h                 ; mode
	defb 0f8h,00ah                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,031h                 ; adsr_attack
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 06fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 061h
	defb 0f0h,007h,022h            ; pitch_env
	defb 0ebh,087h,071h,0f1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 0d3h                      ; octave
	defb 081h,091h
	defb 0ech                      ; adsr_off
	defb 0f0h,007h,003h            ; pitch_env
	defb 0eah,001h                 ; volume
	defb 091h
	defb 0f8h,009h                 ; wave
	defb 0f0h,007h,051h            ; pitch_env
	defb 0eah,004h                 ; volume
	defb 0eeh,082h                 ; detune
	defb 0ebh,009h,017h,001h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0c2h
	defb 0d2h                      ; octave
	defb 024h,065h,074h,0a5h,014h,075h
	defb 0d1h                      ; octave
	defb 024h
	defb 0d2h                      ; octave
	defb 0a5h,0a4h
	defb 0d1h                      ; octave
	defb 06ah
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 062h
	defb 0e9h,00bh                 ; tempo
	defb 061h
	defb 0efh                      ; detune_off
	defb 0f8h,009h                 ; wave
	defb 0f0h,007h,003h            ; pitch_env
	defb 0edh,044h                 ; adsr_attack
	defb 0ebh,087h,076h,0f1h       ; adsr
	defb 0eah,008h                 ; volume
	defb 0d2h                      ; octave
	defb 025h,015h,005h
	defb 0d3h                      ; octave
	defb 0bdh
	defb 0fdh                      ; jump
	defw song_80_scc_5
; BD76h. Song A1h, PSG A stream.
song_a1_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,003h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 091h,091h,060h,060h,091h,091h,095h,093h
	defb 061h,071h,081h,091h
	defb 0d0h                      ; octave
	defb 0a1h,0a1h,0a1h
	defb 0d1h                      ; octave
	defb 091h,091h
	defb 0d1h                      ; octave
	defb 091h,091h,091h,091h,081h,081h,081h,081h
	defb 071h,071h,071h,071h,061h,061h,061h,063h
	defb 0ffh                      ; end
; BDA2h. Song A1h, PSG B stream.
song_a1_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0d6h,030h,001h            ; slide_up
	defb 0f0h,00fh,072h            ; pitch_env
	defb 0d2h                      ; octave
	defb 092h,0b2h
	defb 0d1h                      ; octave
	defb 008h,002h,022h,031h
	defb 0eah,005h                 ; volume
	defb 031h
	defb 0eah,004h                 ; volume
	defb 031h
	defb 0eah,003h                 ; volume
	defb 031h
	defb 0eah,002h                 ; volume
	defb 031h
	defb 0eah,001h                 ; volume
	defb 033h
	defb 0ffh                      ; end
; BDC8h. Song A1h, PSG C stream.
song_a1_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0d6h,030h,001h            ; slide_up
	defb 0f0h,00fh,072h            ; pitch_env
	defb 0d1h                      ; octave
	defb 032h,052h,068h,062h,082h,091h
	defb 0eah,005h                 ; volume
	defb 091h
	defb 0eah,004h                 ; volume
	defb 091h
	defb 0eah,003h                 ; volume
	defb 091h
	defb 0eah,002h                 ; volume
	defb 091h
	defb 0eah,001h                 ; volume
	defb 093h
	defb 0ffh                      ; end
; BDEDh. Song A1h, SCC 1 stream.
song_a1_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0d6h,020h,002h            ; slide_up
	defb 0f0h,00fh,018h            ; pitch_env
	defb 0d5h                      ; octave
	defb 092h,082h,072h,061h
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 050h,040h,021h
	defb 0d4h                      ; octave
	defb 090h,090h,090h,0b0h,0b0h,0b0h
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 00fh
	defb 0ffh                      ; end
; BE1Bh. Song A1h, SCC 2 stream.
song_a1_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0d6h,020h,002h            ; slide_up
	defb 0f0h,00fh,018h            ; pitch_env
	defb 0d4h                      ; octave
	defb 092h,082h,072h,061h
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 050h,040h,020h
	defb 0d5h                      ; octave
	defb 0b0h,090h,090h,090h,0b0h,0b0h,0b0h
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 00fh
	defb 0ffh                      ; end
; BE4Bh. Song A1h, SCC 3 stream.
song_a1_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,004h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0b0h,0a0h,090h,080h
	defb 0fbh,005h                 ; repeat
	defb 070h,060h,050h,040h
	defb 0f5h                      ; mark
	defb 0b0h,0a0h,090h,080h
	defb 0fbh,004h                 ; repeat
	defb 0eah,005h                 ; volume
	defb 0b0h,0a0h,090h,080h
	defb 0eah,004h                 ; volume
	defb 0b0h,0a0h,090h,080h
	defb 0eah,003h                 ; volume
	defb 0b0h,0a0h,090h,080h
	defb 0eah,002h                 ; volume
	defb 0b0h,0a0h,090h,080h
	defb 0ffh                      ; end
; BE83h. Song A1h, SCC 4 stream.
song_a1_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03bh,071h       ; adsr
	defb 0d6h,040h,003h            ; slide_up
	defb 0f0h,00fh,073h            ; pitch_env
	defb 0d1h                      ; octave
	defb 032h,052h,068h,062h,082h
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,00fh,074h            ; pitch_env
	defb 0ebh,009h,03bh,0a1h       ; adsr
	defb 09fh
	defb 0ffh                      ; end
; BEA6h. Song A1h, SCC 5 stream.
song_a1_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03bh,071h       ; adsr
	defb 0d6h,030h,003h            ; slide_up
	defb 0f0h,00fh,074h            ; pitch_env
	defb 0d2h                      ; octave
	defb 092h,0b2h
	defb 0d1h                      ; octave
	defb 008h,002h,022h
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,009h,03bh,081h       ; adsr
	defb 03fh
	defb 0ffh                      ; end
; BEC7h. Song 84h, PSG A stream.
song_84_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0c0h
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0f0h,00fh,001h            ; pitch_env
; BED2h. Loop or jump target in song 84h.
song_84_loop_1:
	defb 0d0h                      ; octave
	defb 03fh,02fh,01fh,02fh
	defb 0fdh                      ; jump
	defw song_84_loop_1
; BEDAh. Song 84h, PSG B stream.
song_84_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0d6h,020h,002h            ; slide_up
	defb 0f0h,00fh,044h            ; pitch_env
	defb 0c1h
; BEEAh. Loop or jump target in song 84h.
song_84_loop_2:
	defb 0d2h                      ; octave
	defb 03fh,02fh,01fh,02fh
	defb 0fdh                      ; jump
	defw song_84_loop_2
; BEF2h. Song 84h, SCC 2 stream.
song_84_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,012h                 ; wave
	defb 0e9h,010h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0edh,0a2h                 ; adsr_attack
	defb 0ebh,087h,01fh,011h       ; adsr
	defb 0d6h,001h,010h            ; slide_up
	defb 0f0h,00fh,046h            ; pitch_env
; BF07h. Loop or jump target in song 84h.
song_84_loop_3:
	defb 0d2h                      ; octave
	defb 03fh,02fh,01fh,02fh
	defb 0fdh                      ; jump
	defw song_84_loop_3
; BF0Fh. Song 84h, SCC 3 stream.
song_84_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0ebh,00ah,027h,001h       ; adsr
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 030h,060h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 020h,030h,060h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 030h,060h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 020h,030h,060h,090h
	defb 0fdh                      ; jump
	defw song_84_scc_3
; BF35h. Song 84h, SCC 4 stream.
song_84_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,087h,016h,071h       ; adsr
	defb 0f0h,00fh,034h            ; pitch_env
; BF46h. Loop or jump target in song 84h.
song_84_loop_4:
	defb 0f9h                      ; call
	defw song_84_phrase_1
	defb 0fdh                      ; jump
	defw song_84_loop_4
; BF4Ch. Song 84h, SCC 5 stream.
song_84_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0eeh,088h                 ; detune
	defb 0e9h,008h                 ; tempo
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,016h,0f1h       ; adsr
	defb 0f0h,00fh,036h            ; pitch_env
; BF60h. Loop or jump target in song 84h.
song_84_loop_5:
	defb 0f9h                      ; call
	defw song_84_phrase_1
	defb 0fdh                      ; jump
	defw song_84_loop_5
; BF66h. Phrase called (F9h) by song 84h. Ends with FAh (return).
song_84_phrase_1:
	defb 0d4h                      ; octave
	defb 085h,095h
	defb 0d3h                      ; octave
	defb 007h
	defb 0d4h                      ; octave
	defb 083h,097h,085h
	defb 0d3h                      ; octave
	defb 029h
	defb 0d4h                      ; octave
	defb 0b5h,089h,075h,065h,0abh,041h,051h,061h
	defb 071h,085h,075h,0b5h,085h
	defb 0d3h                      ; octave
	defb 027h
	defb 0fah                      ; return
; BF82h. No header, call, or jump reaches these bytes.
unused_phrase_1:
	defb 0f0h,00fh,073h            ; pitch_env
	defb 0d1h                      ; octave
	defb 035h
	defb 0f0h,00eh,071h            ; pitch_env
	defb 0eah,00bh                 ; volume
	defb 0ebh,007h,017h,0f1h       ; adsr
	defb 015h
	defb 0d2h                      ; octave
	defb 083h
	defb 0eah,00eh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0d2h                      ; octave
	defb 085h,079h
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0d3h                      ; octave
	defb 031h
	defb 0eah,00ah                 ; volume
	defb 0ebh,007h,017h,071h       ; adsr
	defb 051h
	defb 0e9h,004h                 ; tempo
	defb 07ah
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,087h,027h,005h       ; adsr
	defb 085h,0a5h
	defb 0d2h                      ; octave
	defb 005h,016h
	defb 0e9h,00ch                 ; tempo
	defb 0f1h,011h,048h,001h,020h  ; wave_morph
	defb 0eah,00eh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0d2h                      ; octave
	defb 085h,075h,0a3h
	defb 0f0h,00fh,054h            ; pitch_env
	defb 0eah,00fh                 ; volume
	defb 037h
	defb 0f0h,00eh,052h            ; pitch_env
	defb 0eah,00eh                 ; volume
	defb 053h,073h
	defb 0fah                      ; return
; BFD9h. No header, call, or jump reaches these bytes.
unused_phrase_2:
	defb 0feh,001h                 ; mode
	defb 0efh                      ; detune_off
	defb 0eeh,001h                 ; detune
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,027h,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00bh,072h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 035h,039h,03fh,035h,035h,033h,03fh
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; BFFEh. No header, call, or jump reaches these bytes.
unused_tail:
	defb 07bh,00ch
