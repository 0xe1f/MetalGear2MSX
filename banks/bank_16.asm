; Bank 16h at A000h. song_banks maps it for song ids 77h, A2h, and A3h.

; A000h. Song 77h, PSG A stream.
song_77_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 076h,0b6h,0a6h,076h,0b6h,0a6h,076h,0b6h
	defb 0a6h,073h,072h,076h,076h,0a6h,076h,0b6h
	defb 0a6h
; A015h. Loop or jump target in song 77h.
song_77_loop_1:
	defb 0feh,004h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0f5h                      ; mark
	defb 0b6h,0a6h,076h,0a6h,0b6h,026h,0a6h,0a6h
	defb 016h,0a6h,026h,076h,026h,0a6h,0a6h,0a6h
	defb 0a6h,026h,076h,016h,026h,0a6h,016h,076h
	defb 016h,0a6h,016h,076h,026h,016h,076h,026h
	defb 0b6h,0a6h,076h,0a6h,0b6h,0a6h,016h,0a6h
	defb 016h,0a6h,026h,076h,026h,0a6h,026h,0a6h
	defb 0a6h,026h,076h,016h,026h,0a6h,026h,076h
	defb 016h,0a6h,016h,076h,016h,0a6h,016h,076h
	defb 0fbh,002h                 ; repeat
	defb 0feh,004h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0f9h                      ; call
	defw song_77_phrase_1
	defb 0f9h                      ; call
	defw song_77_phrase_2
	defb 0fdh                      ; jump
	defw song_77_loop_1
; A069h. Song 77h, PSG B stream.
song_77_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eeh,084h                 ; detune
	defb 0f5h                      ; mark
	defb 0eah,00ah                 ; volume
	defb 0ebh,004h,069h,011h       ; adsr
	defb 0d4h                      ; octave
	defb 006h,076h
	defb 0d3h                      ; octave
	defb 006h
	defb 0d4h                      ; octave
	defb 036h,0a6h
	defb 0d3h                      ; octave
	defb 036h
	defb 0d4h                      ; octave
	defb 056h
	defb 0d3h                      ; octave
	defb 006h,056h
	defb 0d4h                      ; octave
	defb 066h
	defb 0d3h                      ; octave
	defb 016h,066h
	defb 0d4h                      ; octave
	defb 076h
	defb 0d3h                      ; octave
	defb 076h,016h
	defb 0d4h                      ; octave
	defb 016h
	defb 0efh                      ; detune_off
; A092h. Loop or jump target in song 77h.
song_77_loop_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eeh,084h                 ; detune
	defb 0f5h                      ; mark
	defb 0ebh,005h,01bh,021h       ; adsr
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
	defb 00dh
	defb 0d3h                      ; octave
	defb 002h
	defb 0eah,004h                 ; volume
	defb 00ah
	defb 0eah,00bh                 ; volume
	defb 0d5h                      ; octave
	defb 0a6h
	defb 0d4h                      ; octave
	defb 00dh,03dh,05dh,07dh,066h,056h,036h
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 00dh
	defb 0e9h,003h                 ; tempo
	defb 036h
	defb 0e9h,001h                 ; tempo
	defb 00dh,05dh,00dh,07dh,066h,05dh
	defb 0ebh,009h,01bh,021h       ; adsr
	defb 0d4h                      ; octave
	defb 01dh
	defb 0d3h                      ; octave
	defb 012h
	defb 0eah,004h                 ; volume
	defb 01ah
	defb 0eah,00bh                 ; volume
	defb 0d5h                      ; octave
	defb 0b6h
	defb 0d4h                      ; octave
	defb 01dh,04dh,06dh,08dh,076h,066h,046h
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 01dh
	defb 0e9h,003h                 ; tempo
	defb 046h
	defb 0d8h                      ; slide_off
	defb 0e9h,001h                 ; tempo
	defb 01dh,06dh,01dh,08dh,076h,06dh
	defb 0fbh,002h                 ; repeat
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0eeh,084h                 ; detune
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,01bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_77_phrase_3
	defb 0f9h                      ; call
	defw song_77_phrase_4
	defb 0f9h                      ; call
	defw song_77_phrase_3
	defb 0d4h                      ; octave
	defb 0e9h,003h                 ; tempo
	defb 096h
	defb 0e9h,001h                 ; tempo
	defb 0d3h                      ; octave
	defb 096h
	defb 0eah,007h                 ; volume
	defb 096h
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
	defb 09dh
	defb 0e9h,003h                 ; tempo
	defb 0a6h
	defb 0e9h,001h                 ; tempo
	defb 0d3h                      ; octave
	defb 0a6h
	defb 0eah,007h                 ; volume
	defb 0a6h
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
	defb 0adh
	defb 0d3h                      ; octave
	defb 036h,0a6h
	defb 0d3h                      ; octave
	defb 036h,026h
	defb 0d4h                      ; octave
	defb 096h,026h,016h,086h
	defb 0d3h                      ; octave
	defb 016h,006h
	defb 0d4h                      ; octave
	defb 076h,016h
	defb 0d4h                      ; octave
	defb 066h,066h
	defb 0fdh                      ; jump
	defw song_77_loop_2
; A136h. Song 77h, SCC 2 stream.
song_77_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,009h,03bh,011h       ; adsr
	defb 0f6h                      ; morph_off
	defb 0f4h,042h,046h,023h       ; wave_seq
	defb 023h
	defb 0d4h                      ; octave
	defb 006h,076h
	defb 0d3h                      ; octave
	defb 006h
	defb 0d4h                      ; octave
	defb 036h,0a6h
	defb 0d3h                      ; octave
	defb 036h
	defb 0d4h                      ; octave
	defb 056h
	defb 0d3h                      ; octave
	defb 006h,056h
	defb 0d4h                      ; octave
	defb 066h
	defb 0d3h                      ; octave
	defb 016h,066h
	defb 0d4h                      ; octave
	defb 076h
	defb 0d3h                      ; octave
	defb 076h
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 01dh
; A163h. Loop or jump target in song 77h.
song_77_loop_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0f4h,042h,046h,023h       ; wave_seq
	defb 023h
	defb 0f5h                      ; mark
	defb 0eah,00fh                 ; volume
	defb 0d4h                      ; octave
	defb 00dh
	defb 0d3h                      ; octave
	defb 002h
	defb 0eah,008h                 ; volume
	defb 00ah
	defb 0eah,00eh                 ; volume
	defb 0d5h                      ; octave
	defb 0a6h
	defb 0d4h                      ; octave
	defb 00dh,03dh,05dh,07dh,066h,056h,036h,00dh
	defb 0e9h,003h                 ; tempo
	defb 036h
	defb 0e9h,001h                 ; tempo
	defb 00dh,05dh,00dh,07dh,066h,05dh
	defb 0d4h                      ; octave
	defb 01dh
	defb 0d3h                      ; octave
	defb 012h
	defb 0eah,008h                 ; volume
	defb 01ah
	defb 0eah,00eh                 ; volume
	defb 0d5h                      ; octave
	defb 0b6h
	defb 0d4h                      ; octave
	defb 01dh,04dh,06dh,08dh,076h,066h,046h,01dh
	defb 0e9h,003h                 ; tempo
	defb 046h
	defb 0d8h                      ; slide_off
	defb 0e9h,001h                 ; tempo
	defb 01dh,06dh,01dh,08dh,076h,06dh
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,03bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f4h,042h,046h,023h       ; wave_seq
	defb 023h
	defb 0f9h                      ; call
	defw song_77_phrase_5
	defb 0f9h                      ; call
	defw song_77_phrase_6
	defb 0f9h                      ; call
	defw song_77_phrase_5
	defb 0f9h                      ; call
	defw song_77_phrase_7
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_77_loop_3
; A1D3h. Song 77h, SCC 3 stream.
song_77_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,024h,02ch,003h       ; adsr
	defb 0d3h                      ; octave
	defb 0a6h
	defb 0d4h                      ; octave
	defb 0a6h
	defb 0d3h                      ; octave
	defb 056h
	defb 0d2h                      ; octave
	defb 0a6h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 0a6h
	defb 0d2h                      ; octave
	defb 056h
	defb 0d1h                      ; octave
	defb 0a6h
	defb 0d2h                      ; octave
	defb 0a6h
	defb 0eah,00ah                 ; volume
	defb 0d1h                      ; octave
	defb 056h
	defb 0d2h                      ; octave
	defb 0a6h
	defb 0d3h                      ; octave
	defb 0a6h
	defb 0d2h                      ; octave
	defb 056h
	defb 0d3h                      ; octave
	defb 0a6h
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 056h,0a6h,056h
; A203h. Loop or jump target in song 77h.
song_77_loop_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0ebh,011h,01ah,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_77_phrase_8
	defb 0f9h                      ; call
	defw song_77_phrase_9
	defb 082h
	defb 0d3h                      ; octave
	defb 013h
	defb 0d4h                      ; octave
	defb 0b2h
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,022h,01dh,002h       ; adsr
	defb 0f9h                      ; call
	defw song_77_phrase_10
	defb 0d0h                      ; octave
	defb 016h
	defb 0d1h                      ; octave
	defb 036h
	defb 0d1h                      ; octave
	defb 036h,0a6h,036h,026h,096h,026h,016h,086h
	defb 016h,006h,076h,006h
	defb 0ebh,022h,027h,002h       ; adsr
	defb 0eah,009h                 ; volume
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d1h                      ; octave
	defb 093h
	defb 0eah,005h                 ; volume
	defb 092h
	defb 0eah,009h                 ; volume
	defb 093h
	defb 0eah,005h                 ; volume
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 092h
	defb 0fdh                      ; jump
	defw song_77_loop_4
; A25Ch. Song 77h, SCC 4 stream.
song_77_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0f4h,042h,026h,026h       ; wave_seq
	defb 00dh
	defb 0f5h                      ; mark
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 076h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 006h,006h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 0a6h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 036h,036h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 006h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d2h                      ; octave
	defb 056h,056h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 016h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d2h                      ; octave
	defb 066h,066h
	defb 0ebh,010h,012h,002h       ; adsr
	defb 0d6h,004h,004h            ; slide_up
	defb 0d2h                      ; octave
	defb 07dh
	defb 0d8h                      ; slide_off
	defb 0ech                      ; adsr_off
	defb 019h,000h
	defb 0d3h                      ; octave
	defb 0a0h,090h,070h
; A2ABh. Loop or jump target in song 77h.
song_77_loop_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0efh                      ; detune_off
	defb 0f4h,042h,026h,026h       ; wave_seq
	defb 00dh
	defb 0f5h                      ; mark
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 076h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 006h,006h,006h
	defb 0ebh,010h,011h,002h       ; adsr
	defb 0e9h,003h                 ; tempo
	defb 076h
	defb 0e9h,001h                 ; tempo
	defb 0ebh,014h,02ah,002h       ; adsr
	defb 006h,006h,006h,006h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 07dh
	defb 0eah,005h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0adh,091h,071h,061h,040h
	defb 0eah,006h                 ; volume
	defb 0ebh,010h,022h,002h       ; adsr
	defb 00dh
	defb 0e9h,003h                 ; tempo
	defb 036h
	defb 0e9h,001h                 ; tempo
	defb 00dh,05dh,00dh,07dh,066h,05dh
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 086h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 016h,016h,016h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0e9h,003h                 ; tempo
	defb 086h
	defb 0ebh,014h,02ah,002h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 016h,016h,016h,016h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 08dh,0bdh,0a6h,01dh
	defb 0e9h,003h                 ; tempo
	defb 046h
	defb 0e9h,001h                 ; tempo
	defb 01dh,06dh,01dh,08dh,076h,06dh
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f4h,026h,00dh,026h       ; wave_seq
	defb 00dh
	defb 0f9h                      ; call
	defw song_77_phrase_11
	defb 0f9h                      ; call
	defw song_77_phrase_12
	defb 0f9h                      ; call
	defw song_77_phrase_13
	defb 0f9h                      ; call
	defw song_77_phrase_14
	defb 0fdh                      ; jump
	defw song_77_loop_5
; A33Fh. Song 77h, SCC 5 stream.
song_77_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0f4h,042h,026h,026h       ; wave_seq
	defb 00dh
	defb 0f5h                      ; mark
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 006h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 036h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 0a6h,0a6h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 056h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 006h,006h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 066h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 016h,016h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d6h,004h,004h            ; slide_up
	defb 0d2h                      ; octave
	defb 02dh
	defb 0d8h                      ; slide_off
	defb 0d3h                      ; octave
	defb 089h,070h,060h,040h,020h
; A38Ch. Loop or jump target in song 77h.
song_77_loop_6:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0f6h                      ; morph_off
	defb 0f4h,042h,026h,026h       ; wave_seq
	defb 00dh
	defb 0f5h                      ; mark
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 006h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 076h,076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0e9h,003h                 ; tempo
	defb 0d2h                      ; octave
	defb 006h
	defb 0e9h,001h                 ; tempo
	defb 0ebh,014h,02ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 076h,076h,076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 00dh
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 03dh,021h,001h
	defb 0d3h                      ; octave
	defb 0a1h,090h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0eah,006h                 ; volume
	defb 0d3h                      ; octave
	defb 07dh
	defb 0e9h,003h                 ; tempo
	defb 0a6h
	defb 0e9h,001h                 ; tempo
	defb 07dh
	defb 0d2h                      ; octave
	defb 00dh
	defb 0d3h                      ; octave
	defb 07dh
	defb 0d2h                      ; octave
	defb 02dh,016h,00dh
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 016h
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 086h,086h,086h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0e9h,003h                 ; tempo
	defb 0d2h                      ; octave
	defb 016h
	defb 0e9h,001h                 ; tempo
	defb 0ebh,014h,02ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 086h,086h,086h,086h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 01dh,04dh,036h
	defb 0d3h                      ; octave
	defb 08dh
	defb 0e9h,003h                 ; tempo
	defb 0b6h
	defb 0e9h,001h                 ; tempo
	defb 08dh
	defb 0d2h                      ; octave
	defb 01dh
	defb 0d3h                      ; octave
	defb 08dh
	defb 0d2h                      ; octave
	defb 03dh,026h,01dh
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f4h,026h,00dh,026h       ; wave_seq
	defb 00dh
	defb 0f9h                      ; call
	defw song_77_phrase_15
	defb 0f9h                      ; call
	defw song_77_phrase_16
	defb 0f9h                      ; call
	defw song_77_phrase_17
	defb 0f9h                      ; call
	defw song_77_phrase_18
	defb 0fdh                      ; jump
	defw song_77_loop_6
; A431h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_1:
	defb 0feh,004h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0b6h,016h,0a6h,07dh,0a6h,016h,026h,0a6h
	defb 0a6h,0a6h,076h,0a6h,026h,0a6h,076h,0a6h
	defb 016h,0a6h,016h,0a6h,076h,0a6h,016h,076h
	defb 026h,076h,026h,0a6h,016h,0a6h,076h,016h
	defb 0a6h,016h,0a6h,026h,0a6h,0a6h,016h,076h
	defb 026h,0a6h,016h,0a6h,026h,076h,0a6h,016h
	defb 0a6h,026h,076h,076h,026h,076h,0a6h
	defb 0fah                      ; return
; A46Dh. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_2:
	defb 0feh,004h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0b6h,016h,0a6h,07dh,0a6h,016h,026h,0a6h
	defb 0a6h,0a6h,076h,0a6h,026h,0a6h,016h,0a6h
	defb 026h,076h,0a6h,016h,076h,0a6h,016h,076h
	defb 026h,076h,026h,0a6h,016h,0a6h,026h,076h
	defb 0a6h,016h,0a6h,026h,076h,076h,026h,076h
	defb 076h
	defb 0f5h                      ; mark
	defb 0b6h,076h,076h
	defb 0fbh,003h                 ; repeat
	defb 026h,0a6h,0b6h,076h,076h
	defb 0fah                      ; return
; A4A6h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_3:
	defb 0e9h,001h                 ; tempo
	defb 0d4h                      ; octave
	defb 07dh,076h
	defb 0d3h                      ; octave
	defb 076h
	defb 0eah,007h                 ; volume
	defb 076h
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
	defb 056h,076h,0a6h
	defb 0eah,007h                 ; volume
	defb 0a6h
	defb 0eah,00ah                 ; volume
	defb 076h,0c6h
	defb 0d3h                      ; octave
	defb 076h,02dh
	defb 0d3h                      ; octave
	defb 036h,086h
	defb 0d4h                      ; octave
	defb 08dh,0adh
	defb 0d3h                      ; octave
	defb 086h,01dh
	defb 0eah,007h                 ; volume
	defb 016h
	defb 0eah,00ah                 ; volume
	defb 02dh,03dh
	defb 0fah                      ; return
; A4D1h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_4:
	defb 0d4h                      ; octave
	defb 07dh,076h
	defb 0d3h                      ; octave
	defb 076h
	defb 0eah,007h                 ; volume
	defb 076h
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
	defb 056h,076h,0adh,07dh
	defb 0d3h                      ; octave
	defb 076h,02dh
	defb 0e9h,003h                 ; tempo
	defb 0d4h                      ; octave
	defb 0a6h
	defb 0e9h,001h                 ; tempo
	defb 0d3h                      ; octave
	defb 0a6h
	defb 0eah,007h                 ; volume
	defb 0a6h
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
	defb 0adh
	defb 0d3h                      ; octave
	defb 01dh
	defb 0d4h                      ; octave
	defb 0a6h,05dh,04dh
	defb 0fah                      ; return
; A4F9h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_5:
	defb 0e9h,001h                 ; tempo
	defb 0d5h                      ; octave
	defb 07dh,076h
	defb 0d4h                      ; octave
	defb 076h
	defb 0eah,009h                 ; volume
	defb 076h
	defb 0eah,00dh                 ; volume
	defb 0d5h                      ; octave
	defb 056h,076h,0a6h
	defb 0eah,009h                 ; volume
	defb 0a6h
	defb 0eah,00fh                 ; volume
	defb 076h,0c6h
	defb 0d4h                      ; octave
	defb 076h,02dh
	defb 0d4h                      ; octave
	defb 036h,086h
	defb 0d5h                      ; octave
	defb 08dh,0adh
	defb 0d4h                      ; octave
	defb 086h,01dh
	defb 0eah,009h                 ; volume
	defb 016h
	defb 0eah,00fh                 ; volume
	defb 02dh,03dh
	defb 0fah                      ; return
; A524h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_6:
	defb 0d5h                      ; octave
	defb 07dh,076h
	defb 0d4h                      ; octave
	defb 076h
	defb 0eah,007h                 ; volume
	defb 076h
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 056h,076h,0adh,07dh
	defb 0d4h                      ; octave
	defb 076h,02dh
	defb 0e9h,003h                 ; tempo
	defb 0d5h                      ; octave
	defb 0a6h
	defb 0e9h,001h                 ; tempo
	defb 0d4h                      ; octave
	defb 0a6h
	defb 0eah,009h                 ; volume
	defb 0a6h
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 0adh
	defb 0d4h                      ; octave
	defb 01dh,0a6h,05dh,04dh
	defb 0fah                      ; return
; A54Bh. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_7:
	defb 0d5h                      ; octave
	defb 0e9h,003h                 ; tempo
	defb 096h
	defb 0e9h,001h                 ; tempo
	defb 0d4h                      ; octave
	defb 096h
	defb 0eah,009h                 ; volume
	defb 096h
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 09dh
	defb 0e9h,003h                 ; tempo
	defb 0a6h
	defb 0e9h,001h                 ; tempo
	defb 0d4h                      ; octave
	defb 0a6h
	defb 0eah,009h                 ; volume
	defb 0a6h
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 0adh
	defb 0d4h                      ; octave
	defb 036h,0a6h
	defb 0d3h                      ; octave
	defb 036h,026h
	defb 0d4h                      ; octave
	defb 096h,026h,016h,086h
	defb 0d3h                      ; octave
	defb 016h,006h
	defb 0d4h                      ; octave
	defb 076h,016h
	defb 0d4h                      ; octave
	defb 066h,066h
	defb 0fah                      ; return
; A57Dh. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_8:
	defb 0d3h                      ; octave
	defb 003h
	defb 0d4h                      ; octave
	defb 0a2h
	defb 0d3h                      ; octave
	defb 053h,022h
	defb 0d3h                      ; octave
	defb 053h,032h,0a3h,072h
	defb 0d2h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 0a2h
	defb 0d2h                      ; octave
	defb 053h,022h,053h,032h,0a3h,072h
	defb 0d1h                      ; octave
	defb 003h
	defb 0d2h                      ; octave
	defb 0a2h
	defb 0d1h                      ; octave
	defb 053h,022h,053h,032h,0a3h,072h
	defb 0d0h                      ; octave
	defb 003h
	defb 0d1h                      ; octave
	defb 0a2h
	defb 0d0h                      ; octave
	defb 053h,022h
	defb 0d1h                      ; octave
	defb 0a3h
	defb 0d0h                      ; octave
	defb 002h
	defb 0d1h                      ; octave
	defb 073h,0a2h,033h,052h,023h,032h
	defb 0d2h                      ; octave
	defb 0a3h
	defb 0d1h                      ; octave
	defb 002h
	defb 0d2h                      ; octave
	defb 073h,0a2h,033h,052h,023h,032h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 002h
	defb 0d3h                      ; octave
	defb 073h,0a2h,033h,052h,023h,032h
	defb 0d4h                      ; octave
	defb 0a3h
	defb 0d3h                      ; octave
	defb 002h
	defb 0d4h                      ; octave
	defb 073h,0a2h,053h,072h,033h,052h,0a3h,072h
	defb 0d3h                      ; octave
	defb 003h
	defb 0d4h                      ; octave
	defb 0a2h
	defb 0fah                      ; return
; A5D9h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_9:
	defb 0ebh,024h,02ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 013h
	defb 0d4h                      ; octave
	defb 0b2h
	defb 0d3h                      ; octave
	defb 063h,032h
	defb 0d3h                      ; octave
	defb 063h,042h,0b3h,082h
	defb 0d2h                      ; octave
	defb 013h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 063h,032h,063h,042h,0b3h,082h
	defb 0d1h                      ; octave
	defb 013h
	defb 0d2h                      ; octave
	defb 0b2h
	defb 0d1h                      ; octave
	defb 063h,032h,063h,032h,0b3h,082h
	defb 0d0h                      ; octave
	defb 013h
	defb 0d1h                      ; octave
	defb 0b2h
	defb 0d0h                      ; octave
	defb 063h,032h
	defb 0d1h                      ; octave
	defb 0b3h
	defb 0d0h                      ; octave
	defb 012h
	defb 0d1h                      ; octave
	defb 083h,0b2h,043h,062h,033h,042h
	defb 0d2h                      ; octave
	defb 0b3h
	defb 0d1h                      ; octave
	defb 012h
	defb 0d2h                      ; octave
	defb 083h,0b2h,043h,062h,033h,042h
	defb 0d3h                      ; octave
	defb 0b3h
	defb 0d2h                      ; octave
	defb 012h
	defb 0d3h                      ; octave
	defb 083h,0b2h,043h,062h,033h,042h
	defb 0d4h                      ; octave
	defb 0b3h
	defb 0d3h                      ; octave
	defb 012h
	defb 0d4h                      ; octave
	defb 083h,0b2h,063h,082h,043h,062h,0b3h
	defb 0fah                      ; return
; A634h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_10:
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 0a6h,006h,056h,006h
	defb 0fbh,003h                 ; repeat
	defb 0a6h,006h
	defb 0f5h                      ; mark
	defb 0b6h,016h,066h,016h
	defb 0fbh,003h                 ; repeat
	defb 0b6h,016h
	defb 0f5h                      ; mark
	defb 0a6h,006h,056h,006h
	defb 0fbh,003h                 ; repeat
	defb 0a6h,006h
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 016h
	defb 0d1h                      ; octave
	defb 036h,086h,036h
	defb 0fbh,002h                 ; repeat
	defb 0eah,00bh                 ; volume
	defb 0f8h,024h                 ; wave
	defb 0ebh,021h,017h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 086h
	defb 0d1h                      ; octave
	defb 016h,056h,0b6h,0a6h,036h
	defb 0f8h,054h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0ebh,022h,01dh,002h       ; adsr
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 0a6h,006h,056h,006h
	defb 0fbh,003h                 ; repeat
	defb 0a6h,006h
	defb 0f5h                      ; mark
	defb 0b6h,016h,066h,016h
	defb 0fbh,003h                 ; repeat
	defb 0b6h,016h
	defb 0d0h                      ; octave
	defb 006h
	defb 0d1h                      ; octave
	defb 026h,076h,026h
	defb 0d0h                      ; octave
	defb 006h
	defb 0d1h                      ; octave
	defb 026h,076h,036h
	defb 0d0h                      ; octave
	defb 016h
	defb 0d1h                      ; octave
	defb 036h,086h,036h
	defb 0fah                      ; return
; A697h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_11:
	defb 0efh                      ; detune_off
	defb 0e9h,001h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 026h,026h,026h,026h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 07dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 026h,026h,026h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 07dh,026h,07dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 036h,036h,036h,036h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 08dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 036h
	defb 0f8h,002h                 ; wave
	defb 0eeh,001h                 ; detune
	defb 0f0h,00fh,052h            ; pitch_env
	defb 0eah,009h                 ; volume
	defb 0ebh,014h,029h,002h       ; adsr
	defb 0e9h,003h                 ; tempo
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 0b6h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 00dh,01dh
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0efh                      ; detune_off
	defb 0eah,008h                 ; volume
	defb 0fah                      ; return
; A6EAh. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_12:
	defb 0eah,007h                 ; volume
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0f4h,026h,00dh,026h       ; wave_seq
	defb 00dh
	defb 0d3h                      ; octave
	defb 026h,026h,026h,026h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 07dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 026h,026h,026h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 07dh,026h,07dh
	defb 0d6h,019h,006h            ; slide_up
	defb 0e9h,003h                 ; tempo
	defb 0a6h
	defb 0e9h,001h                 ; tempo
	defb 0d8h                      ; slide_off
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 056h,056h,056h,056h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0adh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 056h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0adh,09dh
	defb 0fah                      ; return
; A72Fh. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_13:
	defb 0e9h,001h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d3h                      ; octave
	defb 026h,026h,026h,026h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 07dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 026h,026h,026h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 07dh,026h,07dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 036h,036h,036h,036h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 08dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 036h
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,014h,029h,002h       ; adsr
	defb 0eeh,001h                 ; detune
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,052h            ; pitch_env
	defb 0e9h,003h                 ; tempo
	defb 0d2h                      ; octave
	defb 0b6h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 00dh,01dh
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0eah,007h                 ; volume
	defb 0efh                      ; detune_off
	defb 0fah                      ; return
; A781h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_14:
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0f6h                      ; morph_off
	defb 0f4h,026h,00dh,026h       ; wave_seq
	defb 00dh
	defb 0d3h                      ; octave
	defb 046h,046h,046h,046h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 09dh,046h,0adh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 056h,056h,056h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0adh
	defb 0ebh,022h,027h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 036h,0a6h
	defb 0d2h                      ; octave
	defb 036h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 026h
	defb 0ebh,022h,027h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 096h,026h,016h,086h
	defb 0d2h                      ; octave
	defb 016h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 006h
	defb 0ebh,022h,027h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 076h,006h
	defb 0f8h,002h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eeh,001h                 ; detune
	defb 0f0h,00fh,052h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 0eah,009h                 ; volume
	defb 0a2h
	defb 0eah,003h                 ; volume
	defb 0a3h
	defb 0eah,009h                 ; volume
	defb 0a4h
	defb 0eah,003h                 ; volume
	defb 0a1h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0efh                      ; detune_off
	defb 0fah                      ; return
; A7E5h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_15:
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 076h,076h,076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 02dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 076h,076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 02dh
	defb 0d4h                      ; octave
	defb 076h
	defb 0d3h                      ; octave
	defb 02dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 086h,086h,086h,086h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 03dh
	defb 0d4h                      ; octave
	defb 086h
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,014h,029h,002h       ; adsr
	defb 0f0h,00fh,052h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0e9h,003h                 ; tempo
	defb 0d1h                      ; octave
	defb 066h
	defb 0e9h,001h                 ; tempo
	defb 07dh,08dh
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0fah                      ; return
; A83Ah. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_16:
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0f6h                      ; morph_off
	defb 0f4h,026h,00dh,026h       ; wave_seq
	defb 00dh
	defb 0d4h                      ; octave
	defb 076h,076h,076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 02dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 076h,076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 02dh
	defb 0d4h                      ; octave
	defb 076h
	defb 0d3h                      ; octave
	defb 02dh
	defb 0d6h,019h,006h            ; slide_up
	defb 0e9h,003h                 ; tempo
	defb 056h
	defb 0e9h,001h                 ; tempo
	defb 0d8h                      ; slide_off
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 0a6h,0a6h,0a6h,0a6h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 05dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 056h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 05dh,04dh
	defb 0fah                      ; return
; A887h. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_17:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 076h,076h,076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 02dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 076h,076h,076h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 02dh
	defb 0d4h                      ; octave
	defb 076h
	defb 0d3h                      ; octave
	defb 02dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 086h,086h,086h,086h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 03dh
	defb 0d4h                      ; octave
	defb 086h
	defb 0f8h,002h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,014h,029h,002h       ; adsr
	defb 0e9h,003h                 ; tempo
	defb 0f0h,00fh,052h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 066h
	defb 0e9h,001h                 ; tempo
	defb 07dh,08dh
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0eah,008h                 ; volume
	defb 0fah                      ; return
; A8DBh. Phrase called (F9h) by song 77h. Ends with FAh (return).
song_77_phrase_18:
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0f6h                      ; morph_off
	defb 0f4h,026h,00dh,026h       ; wave_seq
	defb 00dh
	defb 0d4h                      ; octave
	defb 096h,096h,096h,096h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 04dh
	defb 0d4h                      ; octave
	defb 096h
	defb 0d3h                      ; octave
	defb 05dh
	defb 0ebh,014h,03ah,002h       ; adsr
	defb 0d4h                      ; octave
	defb 0a6h,0a6h,0a6h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 0d3h                      ; octave
	defb 05dh
	defb 0ebh,022h,027h,002h       ; adsr
	defb 0d4h                      ; octave
	defb 0a6h
	defb 0d3h                      ; octave
	defb 036h,0a6h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 096h
	defb 0ebh,022h,027h,002h       ; adsr
	defb 026h
	defb 0d4h                      ; octave
	defb 096h,086h
	defb 0d3h                      ; octave
	defb 016h,086h
	defb 0ebh,010h,022h,002h       ; adsr
	defb 076h
	defb 0ebh,022h,027h,002h       ; adsr
	defb 006h
	defb 0d4h                      ; octave
	defb 076h
	defb 0ech                      ; adsr_off
	defb 0f8h,002h                 ; wave
	defb 0f0h,00fh,052h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 0eah,009h                 ; volume
	defb 034h
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 031h
	defb 0eah,009h                 ; volume
	defb 034h
	defb 0eah,004h                 ; volume
	defb 031h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0fah                      ; return
; A942h. Song A2h, PSG A stream.
song_a2_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 064h,063h,064h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 074h,073h,074h
	defb 0fbh,003h                 ; repeat
	defb 084h,083h,084h,094h,093h,094h
; A959h. Loop or jump target in song A2h.
song_a2_loop_1:
	defb 0e9h,001h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b4h
	defb 0d1h                      ; octave
	defb 073h,074h,074h,073h,074h
	defb 0f5h                      ; mark
	defb 074h,073h,074h,074h,073h,074h
	defb 0fbh,003h                 ; repeat
	defb 0d0h                      ; octave
	defb 028h,079h,0a8h
	defb 0d1h                      ; octave
	defb 072h,083h
	defb 0e9h,007h                 ; tempo
	defb 090h,090h,090h,093h
	defb 0d0h                      ; octave
	defb 0b3h,000h,000h,0a0h,0a0h,071h,0a0h,0a0h
	defb 000h,000h,0a0h,0a0h,071h,0a0h,0a0h,000h
	defb 000h,000h,0a0h,071h,011h,000h,000h,000h
	defb 0a0h,071h,021h
	defb 0e9h,001h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 074h,073h,074h,074h,073h,074h
	defb 0fbh,004h                 ; repeat
	defb 0d0h                      ; octave
	defb 028h,079h,0a8h
	defb 0d1h                      ; octave
	defb 072h,083h
	defb 0e9h,007h                 ; tempo
	defb 090h,090h,090h,093h
	defb 0d0h                      ; octave
	defb 0a3h,000h,000h,0a0h,0a0h,071h,0a0h,0a0h
	defb 000h,000h,0a0h,0a0h,071h,0a0h,0a0h,023h
	defb 070h,070h,070h,070h,073h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 062h,063h,072h,073h,082h,083h,092h,093h
	defb 0f5h                      ; mark
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 093h,060h,070h,080h,080h,093h,060h,070h
	defb 080h,080h,093h
	defb 0e9h,001h                 ; tempo
	defb 062h,063h,076h,086h,086h
	defb 0e9h,007h                 ; tempo
	defb 091h,091h
	defb 0e9h,001h                 ; tempo
	defb 063h,063h,073h,073h,083h,083h,083h
	defb 0fbh,002h                 ; repeat
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 093h,060h,070h,080h,080h,093h,060h,070h
	defb 080h,080h,093h
	defb 0e9h,001h                 ; tempo
	defb 062h,063h,076h,086h,086h
	defb 0e9h,007h                 ; tempo
	defb 091h,091h
	defb 0e9h,001h                 ; tempo
	defb 063h,063h,073h,073h,083h,083h,083h
	defb 0e9h,007h                 ; tempo
	defb 093h,060h,070h,080h,080h,091h,091h,060h
	defb 090h,070h,080h
	defb 0e9h,001h                 ; tempo
	defb 063h,063h,063h,063h,063h,063h,063h,063h
	defb 063h,063h,063h,063h,063h,063h,098h,009h
	defb 083h,084h,098h,099h,098h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 063h,063h,063h,063h,063h,063h,063h
	defb 0e9h,007h                 ; tempo
	defb 091h
	defb 0e9h,001h                 ; tempo
	defb 063h,063h,063h,063h,063h,063h,063h
	defb 0e9h,007h                 ; tempo
	defb 091h,091h,091h
	defb 0e9h,001h                 ; tempo
	defb 098h,099h,098h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 0a0h,0a0h,0a0h,0a0h,063h,000h,0a0h,000h
	defb 0a0h,000h,0a0h,000h,0a0h,000h,0a0h,000h
	defb 0a0h,020h,0a0h,020h,0a0h,020h,0a0h,020h
	defb 0a0h,062h,0a0h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 063h,063h,073h,073h,083h,083h,093h,098h
	defb 084h,084h,088h,098h,099h,098h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 063h,063h,063h,063h,063h,063h,063h
	defb 0e9h,007h                 ; tempo
	defb 091h
	defb 0e9h,001h                 ; tempo
	defb 063h,063h,063h,063h,063h,063h,063h
	defb 0e9h,007h                 ; tempo
	defb 091h,091h,091h
	defb 0e9h,001h                 ; tempo
	defb 098h,099h,098h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 0a0h,0a0h,0a0h,0a0h,063h,000h,0a0h,000h
	defb 0a0h
	defb 0f5h                      ; mark
	defb 000h,0a1h,0a0h
	defb 0d1h                      ; octave
	defb 091h
	defb 0d0h                      ; octave
	defb 0a0h,0a0h
	defb 0e9h,001h                 ; tempo
	defb 008h,0a9h,0a8h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 060h,070h
	defb 0d0h                      ; octave
	defb 0a0h,0a0h
	defb 0fbh,002h                 ; repeat
	defb 0a3h
	defb 0d0h                      ; octave
	defb 050h,050h,050h,050h,063h,000h,070h,0a0h
	defb 0a0h,000h,000h,0a0h
	defb 0d1h                      ; octave
	defb 090h
	defb 0e9h,001h                 ; tempo
	defb 098h,099h,098h,098h,084h,084h,088h,098h
	defb 099h,098h
	defb 0fdh                      ; jump
	defw song_a2_loop_1
; AAECh. Song A2h, PSG B stream.
song_a2_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0f8h,009h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0d6h,003h,070h            ; slide_up
	defb 0d3h                      ; octave
	defb 00ch
; AAFDh. Loop or jump target in song A2h.
song_a2_loop_2:
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0c1h
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,070h,050h,0a0h
	defb 0fbh,005h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 0d0h                      ; octave
	defb 003h
	defb 0d1h                      ; octave
	defb 0a3h,083h,073h,053h,033h,013h
	defb 0e9h,007h                 ; tempo
	defb 000h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 000h,070h,000h,070h,050h,070h,000h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 000h,030h,080h,030h,000h,030h,020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 020h,050h,0a0h,050h,020h,050h
	defb 0f5h                      ; mark
	defb 000h,070h,050h,0a0h
	defb 0fbh,009h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 003h,023h,043h,053h,073h,083h,0a3h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,050h,070h,000h,070h,050h,070h,000h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 000h,030h,080h,030h,000h,030h,020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 020h,050h,0a0h,050h,020h,050h
	defb 0f5h                      ; mark
	defb 000h,070h,050h,070h
	defb 0fbh,003h                 ; repeat
	defb 000h,020h,0c1h
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d4h                      ; octave
	defb 0c3h,082h
	defb 0d3h                      ; octave
	defb 000h
	defb 0e9h,002h                 ; tempo
	defb 038h,089h,008h
	defb 0e9h,007h                 ; tempo
	defb 023h
	defb 0e9h,001h                 ; tempo
	defb 058h,0a9h
	defb 0d3h                      ; octave
	defb 038h,058h,029h
	defb 0d4h                      ; octave
	defb 0a8h
	defb 0e9h,007h                 ; tempo
	defb 0d3h                      ; octave
	defb 0a5h,0c1h,082h
	defb 0d2h                      ; octave
	defb 000h
	defb 0e9h,002h                 ; tempo
	defb 038h,089h
	defb 0e9h,001h                 ; tempo
	defb 0a8h
	defb 0d1h                      ; octave
	defb 008h
	defb 0e9h,007h                 ; tempo
	defb 023h
	defb 0e9h,001h                 ; tempo
	defb 058h,0a9h
	defb 0eeh,082h                 ; detune
	defb 0d1h                      ; octave
	defb 038h
	defb 0efh                      ; detune_off
	defb 0e9h,007h                 ; tempo
	defb 020h,000h
	defb 0d2h                      ; octave
	defb 0a3h,0c1h
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,073h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 0c3h,003h
	defb 0d2h                      ; octave
	defb 005h
	defb 0d3h                      ; octave
	defb 0a0h,080h
	defb 0d2h                      ; octave
	defb 024h
	defb 0e9h,001h                 ; tempo
	defb 0c1h,009h
	defb 0d3h                      ; octave
	defb 0a8h
	defb 0e9h,007h                 ; tempo
	defb 0d2h                      ; octave
	defb 033h
	defb 0e9h,001h                 ; tempo
	defb 008h
	defb 0d3h                      ; octave
	defb 089h
	defb 0d2h                      ; octave
	defb 038h
	defb 0e9h,007h                 ; tempo
	defb 02bh
	defb 0d3h                      ; octave
	defb 073h
	defb 0d2h                      ; octave
	defb 022h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 025h
	defb 0e9h,001h                 ; tempo
	defb 0c1h,0c1h
	defb 0dbh,004h                 ; min_volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 024h,024h,028h,029h,028h
	defb 0e9h,007h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 083h,0a1h
	defb 0d2h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 081h,0a1h
	defb 0d2h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 007h
	defb 0d2h                      ; octave
	defb 031h,021h,001h
	defb 0d3h                      ; octave
	defb 0a1h,081h,071h,081h,071h,051h,031h,072h
	defb 020h,073h
	defb 0d2h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 0c8h,024h,024h,028h,028h,029h,028h
	defb 0e9h,007h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 083h,0a1h
	defb 0d2h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 081h,0a1h
	defb 0d2h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 00dh
	defb 0d2h                      ; octave
	defb 0c1h
	defb 0e9h,001h                 ; tempo
	defb 0d3h                      ; octave
	defb 088h
	defb 0d2h                      ; octave
	defb 039h,088h,0a8h
	defb 0d1h                      ; octave
	defb 009h
	defb 0d2h                      ; octave
	defb 088h
	defb 0e9h,007h                 ; tempo
	defb 0a7h
	defb 0e9h,001h                 ; tempo
	defb 0d3h                      ; octave
	defb 0a8h
	defb 0d2h                      ; octave
	defb 059h,0a8h
	defb 0d1h                      ; octave
	defb 008h,029h,058h
	defb 0e9h,007h                 ; tempo
	defb 0a7h
	defb 0d2h                      ; octave
	defb 0a3h,095h,070h,050h,072h,001h
	defb 0e9h,001h                 ; tempo
	defb 0c1h,059h,038h
	defb 0e9h,007h                 ; tempo
	defb 025h
	defb 0fdh                      ; jump
	defw song_a2_loop_2
; AC75h. Song A2h, PSG C stream.
song_a2_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0eeh,001h                 ; detune
	defb 0c3h
	defb 0f8h,009h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0d6h,002h,070h            ; slide_up
	defb 0d2h                      ; octave
	defb 00bh
; AC86h. Loop or jump target in song A2h.
song_a2_loop_3:
	defb 0e9h,007h                 ; tempo
	defb 0c1h
	defb 0ech                      ; adsr_off
	defb 0eah,007h                 ; volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0d5h                      ; octave
	defb 083h,0a1h
	defb 0d4h                      ; octave
	defb 003h
	defb 0d5h                      ; octave
	defb 081h,0a1h
	defb 0d4h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 007h
	defb 0d4h                      ; octave
	defb 073h,085h,081h,0a5h,0a1h
	defb 0d3h                      ; octave
	defb 002h
	defb 0d8h                      ; slide_off
	defb 0eah,005h                 ; volume
	defb 0d1h                      ; octave
	defb 070h
	defb 0d0h                      ; octave
	defb 005h,020h,040h,050h,070h,080h,0a0h
	defb 0d0h                      ; octave
	defb 0c1h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 001h
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0eah,007h                 ; volume
	defb 0d5h                      ; octave
	defb 083h
	defb 0e9h,001h                 ; tempo
	defb 0a8h
	defb 0d4h                      ; octave
	defb 009h
	defb 0d5h                      ; octave
	defb 088h
	defb 0e9h,007h                 ; tempo
	defb 0a1h
	defb 0d4h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 007h
	defb 0d5h                      ; octave
	defb 073h,085h,081h,0a5h,0a1h
	defb 0d4h                      ; octave
	defb 003h
	defb 0eah,005h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0e9h,001h                 ; tempo
	defb 0d0h                      ; octave
	defb 003h,023h,043h,053h,073h,083h,0a3h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 0c1h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,051h       ; adsr
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 0a1h
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,051h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0d4h                      ; octave
	defb 087h,083h,083h,0a7h,0a3h,0a3h,087h,083h
	defb 083h,0a7h,0a3h,0a3h
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,051h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0d4h                      ; octave
	defb 057h
	defb 0d3h                      ; octave
	defb 003h
	defb 0d4h                      ; octave
	defb 053h,073h
	defb 0d3h                      ; octave
	defb 023h
	defb 0d4h                      ; octave
	defb 083h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d4h                      ; octave
	defb 0a7h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 0a3h,073h
	defb 0d3h                      ; octave
	defb 023h,073h
	defb 0d4h                      ; octave
	defb 073h
	defb 0eah,00bh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,08ah,01bh,0d1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,071h            ; pitch_env
	defb 0d6h,0a0h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 009h
	defb 0e9h,007h                 ; tempo
	defb 0d4h                      ; octave
	defb 073h
	defb 0d3h                      ; octave
	defb 003h
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d2h                      ; octave
	defb 001h
	defb 0d3h                      ; octave
	defb 0a1h,081h,071h,051h,031h,051h,031h,021h
	defb 001h,073h,0c3h
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,08ah,01bh,051h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 073h,073h
	defb 0e9h,007h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,08ah,01bh,0a1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0e9h,00eh                 ; tempo
	defb 0d3h                      ; octave
	defb 009h
	defb 0e9h,007h                 ; tempo
	defb 0d4h                      ; octave
	defb 073h
	defb 0d3h                      ; octave
	defb 003h
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0d2h                      ; octave
	defb 001h
	defb 0d3h                      ; octave
	defb 0a1h,081h,071h,051h,031h,051h,031h,021h
	defb 001h
	defb 0d2h                      ; octave
	defb 021h,001h
	defb 0d3h                      ; octave
	defb 0a1h,081h,071h,051h,031h,021h,003h,033h
	defb 025h,000h
	defb 0d4h                      ; octave
	defb 0a0h
	defb 0d3h                      ; octave
	defb 004h
	defb 0e9h,001h                 ; tempo
	defb 0c1h,009h,008h
	defb 0ebh,00ah,01bh,011h       ; adsr
	defb 078h,074h,074h,078h,078h,079h,078h
	defb 0fdh                      ; jump
	defw song_a2_loop_3
; ADC7h. Song A2h, SCC 1 stream.
song_a2_scc_1:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0f8h,023h                 ; wave
	defb 0eah,004h                 ; volume
	defb 0ebh,00ah,037h,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 004h,003h,004h
	defb 0eah,005h                 ; volume
	defb 004h,003h,004h
	defb 0eah,006h                 ; volume
	defb 004h,003h,004h
	defb 0eah,007h                 ; volume
	defb 004h,003h,004h
	defb 0eah,008h                 ; volume
	defb 004h,003h,004h
	defb 0eah,009h                 ; volume
	defb 004h,003h,004h
	defb 0eah,00ah                 ; volume
	defb 004h,003h,004h
	defb 0eah,00bh                 ; volume
	defb 004h,003h,004h
; ADFCh. Loop or jump target in song A2h.
song_a2_loop_4:
	defb 0eeh,081h                 ; detune
	defb 0e9h,007h                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0d5h                      ; octave
	defb 083h,0a1h
	defb 0d4h                      ; octave
	defb 003h
	defb 0d5h                      ; octave
	defb 081h,0a1h
	defb 0d4h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 007h
	defb 0d5h                      ; octave
	defb 073h,085h,081h,0a5h,0a1h
	defb 0d4h                      ; octave
	defb 002h
	defb 0d8h                      ; slide_off
	defb 0f8h,007h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 005h,020h,040h,050h,070h,080h,0a0h
	defb 0d0h                      ; octave
	defb 001h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 001h
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0f8h,04bh                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d5h                      ; octave
	defb 083h
	defb 0e9h,001h                 ; tempo
	defb 0a8h
	defb 0d4h                      ; octave
	defb 009h
	defb 0d5h                      ; octave
	defb 088h
	defb 0e9h,007h                 ; tempo
	defb 0a1h
	defb 0d4h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 007h
	defb 0d5h                      ; octave
	defb 073h,085h,081h,0a5h,0a1h
	defb 0d4h                      ; octave
	defb 003h
	defb 0f8h,007h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 003h,023h,043h,053h,073h,083h,0a3h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 001h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 001h
	defb 0efh                      ; detune_off
	defb 0f8h,04bh                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 0a1h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0d5h                      ; octave
	defb 087h,083h,083h,0a7h,0a3h,0a3h,087h,083h
	defb 083h,0a7h,0a3h,0a3h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d7h,0a0h,001h            ; slide_down
	defb 0d5h                      ; octave
	defb 057h
	defb 0d4h                      ; octave
	defb 003h
	defb 0d5h                      ; octave
	defb 053h,073h
	defb 0d4h                      ; octave
	defb 023h
	defb 0d5h                      ; octave
	defb 083h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 0a7h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d5h                      ; octave
	defb 0a3h,073h
	defb 0d4h                      ; octave
	defb 023h,073h
	defb 0d5h                      ; octave
	defb 073h
	defb 0e9h,007h                 ; tempo
	defb 0d8h                      ; slide_off
	defb 0f8h,04bh                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,071h            ; pitch_env
	defb 0d4h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 009h
	defb 0e9h,007h                 ; tempo
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0d5h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 003h
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 0a1h,081h,071h,051h,031h,051h,031h,021h
	defb 001h,077h
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d5h                      ; octave
	defb 073h,073h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,04bh                 ; wave
	defb 0d8h                      ; slide_off
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0e9h,00eh                 ; tempo
	defb 0d4h                      ; octave
	defb 009h
	defb 0ebh,009h,03bh,031h       ; adsr
	defb 0e9h,007h                 ; tempo
	defb 0d5h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 003h
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 0a1h,081h,071h,051h,031h,051h,031h,021h
	defb 001h
	defb 0d3h                      ; octave
	defb 021h,001h
	defb 0d4h                      ; octave
	defb 0a1h,081h,071h,051h,031h,021h
	defb 0ebh,009h,02bh,061h       ; adsr
	defb 003h,033h,025h,000h
	defb 0d5h                      ; octave
	defb 0a0h
	defb 0d4h                      ; octave
	defb 004h
	defb 0e9h,001h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 001h
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 009h,008h
	defb 0ebh,009h,02bh,011h       ; adsr
	defb 078h,074h,074h,078h,078h,079h,078h
	defb 0fdh                      ; jump
	defw song_a2_loop_4
; AF72h. Song A2h, SCC 2 stream.
song_a2_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,070h,050h,0a0h
	defb 0fbh,002h                 ; repeat
	defb 0eah,002h                 ; volume
	defb 000h,070h,050h,0a0h
	defb 0eah,003h                 ; volume
	defb 000h,070h
; AF90h. Loop or jump target in song A2h.
song_a2_loop_5:
	defb 0eeh,001h                 ; detune
	defb 0e9h,007h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,040h,002h            ; slide_up
	defb 0d4h                      ; octave
	defb 083h,0a1h
	defb 0d3h                      ; octave
	defb 003h
	defb 0d4h                      ; octave
	defb 081h,0a1h
	defb 0d3h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 007h
	defb 0d4h                      ; octave
	defb 073h,085h,081h,0a5h,0a1h
	defb 0d3h                      ; octave
	defb 007h
	defb 0f8h,011h                 ; wave
	defb 0edh,01bh                 ; adsr_attack
	defb 0eah,00eh                 ; volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0e9h,002h                 ; tempo
	defb 0a8h
	defb 0d2h                      ; octave
	defb 059h,078h
	defb 0e9h,007h                 ; tempo
	defb 043h
	defb 0f0h,002h,072h            ; pitch_env
	defb 0f8h,002h                 ; wave
	defb 0edh,019h                 ; adsr_attack
	defb 0eah,00ch                 ; volume
	defb 0d6h,040h,002h            ; slide_up
	defb 0d4h                      ; octave
	defb 083h
	defb 0e9h,001h                 ; tempo
	defb 0a8h
	defb 0d3h                      ; octave
	defb 009h
	defb 0d4h                      ; octave
	defb 088h
	defb 0e9h,007h                 ; tempo
	defb 0a1h
	defb 0d3h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 007h
	defb 0d4h                      ; octave
	defb 073h,085h,081h,0a5h,0a1h
	defb 0d3h                      ; octave
	defb 00bh
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 001h
	defb 0d4h                      ; octave
	defb 0a1h
	defb 0efh                      ; detune_off
	defb 0e9h,007h                 ; tempo
	defb 0f8h,00ah                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,089h,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,003h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 030h,000h,030h,080h,030h,000h,030h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 050h,020h,050h,0a0h,050h,020h,050h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 030h,000h,030h,080h,030h,000h,030h
	defb 0fbh,002h                 ; repeat
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 050h,030h,050h,0a0h,050h,030h,050h
	defb 0d2h                      ; octave
	defb 0a3h
	defb 0e9h,001h                 ; tempo
	defb 0f8h,007h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,089h,03bh,011h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 053h,072h,082h,0a2h
	defb 0d1h                      ; octave
	defb 002h,022h,032h,052h,072h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,007h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,089h,02bh,051h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,071h            ; pitch_env
	defb 0d1h                      ; octave
	defb 081h,0c1h,0c7h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 073h,082h,0a2h
	defb 0d1h                      ; octave
	defb 002h,022h,032h,052h,072h,082h
	defb 0e9h,007h                 ; tempo
	defb 0a1h,0c1h
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 083h,0a2h
	defb 0d1h                      ; octave
	defb 002h,022h,032h,042h,072h,082h,0a2h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 001h,0c1h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 023h,032h,052h,072h,082h,0a2h
	defb 0d0h                      ; octave
	defb 002h,022h,032h
	defb 0e9h,007h                 ; tempo
	defb 051h,0c1h,0c7h
	defb 0d2h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 023h,033h,053h,073h,083h,0a3h
	defb 0d1h                      ; octave
	defb 003h
	defb 0e9h,007h                 ; tempo
	defb 0b0h,070h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 070h,020h,0b0h,070h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0b0h,070h,020h
	defb 0d2h                      ; octave
	defb 0b0h,070h,090h,0b0h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,012h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 083h,0a1h
	defb 0d2h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 081h,0a1h
	defb 0d2h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 007h
	defb 0eah,00ch                 ; volume
	defb 0d2h                      ; octave
	defb 031h,021h,001h
	defb 0d3h                      ; octave
	defb 0a1h,081h,071h,081h,071h,051h,031h,072h
	defb 0eah,00dh                 ; volume
	defb 020h,073h
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 078h
	defb 0eah,00dh                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0eah,00dh                 ; volume
	defb 0d2h                      ; octave
	defb 024h,024h,028h,028h,029h,028h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,012h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,071h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 083h,0a1h
	defb 0d2h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 081h,0a1h
	defb 0d2h                      ; octave
	defb 001h
	defb 0e9h,001h                 ; tempo
	defb 038h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 00dh
	defb 0eah,00ch                 ; volume
	defb 0d2h                      ; octave
	defb 0c1h
	defb 0f8h,011h                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0d3h                      ; octave
	defb 088h
	defb 0d2h                      ; octave
	defb 039h,088h,0a8h
	defb 0d1h                      ; octave
	defb 009h
	defb 0d2h                      ; octave
	defb 088h
	defb 0e9h,007h                 ; tempo
	defb 0a7h
	defb 0e9h,001h                 ; tempo
	defb 0d3h                      ; octave
	defb 0a8h
	defb 0d2h                      ; octave
	defb 059h,0a8h
	defb 0d1h                      ; octave
	defb 008h,029h,058h
	defb 0e9h,007h                 ; tempo
	defb 0a7h
	defb 0d2h                      ; octave
	defb 0a3h,095h,070h,050h,072h
	defb 0e9h,001h                 ; tempo
	defb 00fh,059h,038h
	defb 0e9h,007h                 ; tempo
	defb 027h
	defb 0fdh                      ; jump
	defw song_a2_loop_5
; B17Bh. Song A2h, SCC 3 stream.
song_a2_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0f8h,00ah                 ; wave
	defb 0ebh,009h,017h,002h       ; adsr
	defb 0eah,001h                 ; volume
	defb 0d1h                      ; octave
	defb 000h,070h,050h,0a0h
	defb 0eah,002h                 ; volume
	defb 000h,070h,050h,0a0h
	defb 0eah,003h                 ; volume
	defb 000h,070h
	defb 0eah,004h                 ; volume
	defb 050h,0a0h
	defb 0eah,005h                 ; volume
	defb 000h,070h
	defb 0eah,006h                 ; volume
	defb 050h,0a0h
; B1A2h. Loop or jump target in song A2h.
song_a2_loop_6:
	defb 0e9h,007h                 ; tempo
	defb 0f8h,00ah                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,03bh,011h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,003h,001h            ; slide_up
	defb 0d8h                      ; slide_off
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,070h,050h,0a0h
	defb 0fbh,005h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 0d0h                      ; octave
	defb 003h
	defb 0d1h                      ; octave
	defb 0a3h,083h,073h,053h,033h,013h
	defb 0e9h,007h                 ; tempo
	defb 000h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 000h,070h,000h,070h,050h,070h,000h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 000h,030h,080h,030h,000h,030h,020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 020h,050h,0a0h,050h,020h,050h
	defb 0f5h                      ; mark
	defb 000h,070h,050h,0a0h
	defb 0fbh,009h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 003h,023h,043h,053h,073h,083h,0a3h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,050h,070h,000h,070h,050h,070h,000h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 000h,030h,080h,030h,000h,030h,020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 020h,050h,0a0h,050h,020h,050h
	defb 0f5h                      ; mark
	defb 000h,070h,050h,070h
	defb 0fbh,003h                 ; repeat
	defb 000h,020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,011h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d4h                      ; octave
	defb 0c3h,082h
	defb 0d3h                      ; octave
	defb 000h
	defb 0e9h,002h                 ; tempo
	defb 038h,089h,008h
	defb 0e9h,007h                 ; tempo
	defb 023h
	defb 0e9h,001h                 ; tempo
	defb 058h,0a9h
	defb 0d3h                      ; octave
	defb 038h,058h,029h
	defb 0d4h                      ; octave
	defb 0a8h
	defb 0e9h,007h                 ; tempo
	defb 0d3h                      ; octave
	defb 0a7h
	defb 0d4h                      ; octave
	defb 082h
	defb 0d3h                      ; octave
	defb 000h
	defb 0e9h,002h                 ; tempo
	defb 038h,089h
	defb 0e9h,001h                 ; tempo
	defb 0a8h
	defb 0d2h                      ; octave
	defb 008h
	defb 0e9h,007h                 ; tempo
	defb 023h
	defb 0e9h,001h                 ; tempo
	defb 058h,0a9h
	defb 0eeh,082h                 ; detune
	defb 0d2h                      ; octave
	defb 038h
	defb 0efh                      ; detune_off
	defb 0e9h,007h                 ; tempo
	defb 020h,000h
	defb 0d3h                      ; octave
	defb 0a5h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,011h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,073h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 0c3h,003h
	defb 0d2h                      ; octave
	defb 005h
	defb 0d3h                      ; octave
	defb 0a0h,080h
	defb 0d2h                      ; octave
	defb 024h
	defb 0e9h,001h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,006h                 ; volume
	defb 001h
	defb 0d6h,010h,001h            ; slide_up
	defb 0eah,00eh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 009h
	defb 0d3h                      ; octave
	defb 0a8h
	defb 0e9h,007h                 ; tempo
	defb 0d2h                      ; octave
	defb 033h
	defb 0e9h,001h                 ; tempo
	defb 008h
	defb 0d3h                      ; octave
	defb 089h
	defb 0d2h                      ; octave
	defb 038h
	defb 0e9h,007h                 ; tempo
	defb 02bh
	defb 0d3h                      ; octave
	defb 073h
	defb 0d2h                      ; octave
	defb 022h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 025h
	defb 0e9h,001h                 ; tempo
	defb 0d8h                      ; slide_off
	defb 0eah,004h                 ; volume
	defb 0ech                      ; adsr_off
	defb 023h
	defb 0eah,00eh                 ; volume
	defb 0dbh,004h                 ; min_volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 024h,024h,028h,029h,028h
	defb 0e9h,00eh                 ; tempo
	defb 0f8h,051h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,00ah,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d1h                      ; octave
	defb 009h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,007h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,02bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 000h,020h,030h,050h
	defb 0e9h,001h                 ; tempo
	defb 074h,085h,0a5h
	defb 0d1h                      ; octave
	defb 005h,024h
	defb 0f8h,054h                 ; wave
	defb 0ebh,00ah,027h,003h       ; adsr
	defb 0e9h,007h                 ; tempo
	defb 030h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 050h
	defb 0d1h                      ; octave
	defb 050h
	defb 0d2h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 030h,023h
	defb 0f8h,007h                 ; wave
	defb 0edh,016h                 ; adsr_attack
	defb 0eah,007h                 ; volume
	defb 0ebh,089h,03bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 020h,030h,050h,060h,073h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 054h,023h
	defb 0d2h                      ; octave
	defb 0b4h,083h,074h,084h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,051h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,00ah,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,000h                 ; pitch_env
	defb 0d1h                      ; octave
	defb 00fh,0c3h
	defb 0f8h,007h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,02bh,031h       ; adsr
	defb 0d2h                      ; octave
	defb 000h,020h,030h,050h
	defb 0e9h,001h                 ; tempo
	defb 074h,085h,0a5h
	defb 0d1h                      ; octave
	defb 005h,024h
	defb 0f8h,054h                 ; wave
	defb 0ebh,00ah,027h,003h       ; adsr
	defb 0e9h,007h                 ; tempo
	defb 030h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 050h
	defb 0d1h                      ; octave
	defb 050h
	defb 0d2h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 030h
	defb 0d0h                      ; octave
	defb 050h
	defb 0d1h                      ; octave
	defb 050h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 030h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 000h,0a0h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 050h
	defb 0d2h                      ; octave
	defb 050h
	defb 0f8h,012h                 ; wave
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,031h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d3h                      ; octave
	defb 00fh
	defb 0d1h                      ; octave
	defb 00fh
	defb 0fdh                      ; jump
	defw song_a2_loop_6
; B3CAh. Song A2h, SCC 4 stream.
song_a2_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0d6h,003h,070h            ; slide_up
	defb 0d3h                      ; octave
	defb 00fh
; B3D8h. Loop or jump target in song A2h.
song_a2_loop_7:
	defb 0e9h,007h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,00eh,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 003h,021h,073h,001h,021h,071h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,099h,0a8h
	defb 0e9h,007h                 ; tempo
	defb 077h,003h,035h,031h,055h,051h
	defb 0e9h,00eh                 ; tempo
	defb 079h
	defb 0e9h,007h                 ; tempo
	defb 003h
	defb 0e9h,001h                 ; tempo
	defb 028h,079h,008h
	defb 0e9h,007h                 ; tempo
	defb 021h,071h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,099h,0a8h
	defb 0e9h,007h                 ; tempo
	defb 0dbh,005h                 ; min_volume
	defb 077h
	defb 0d1h                      ; octave
	defb 003h,035h,031h,055h,051h
	defb 0f0h,00eh,092h            ; pitch_env
	defb 0dbh,003h                 ; min_volume
	defb 07bh
	defb 0f8h,011h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 003h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,089h,01bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,071h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 035h,021h
	defb 0e9h,002h                 ; tempo
	defb 008h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 052h,020h
	defb 0d2h                      ; octave
	defb 0a7h
	defb 0d1h                      ; octave
	defb 022h,050h,035h,021h
	defb 0e9h,002h                 ; tempo
	defb 008h,029h,038h
	defb 0e9h,001h                 ; tempo
	defb 058h,029h
	defb 0d2h                      ; octave
	defb 0a8h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 0a7h
	defb 0f8h,012h                 ; wave
	defb 0d2h                      ; octave
	defb 073h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,037h                 ; adsr_attack
	defb 0ebh,089h,02bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 085h,071h
	defb 0e9h,002h                 ; tempo
	defb 058h,079h,088h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,089h,078h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 003h
	defb 0e9h,001h                 ; tempo
	defb 0c8h
	defb 0d2h                      ; octave
	defb 0a9h,088h
	defb 0d1h                      ; octave
	defb 039h,028h,008h
	defb 0e9h,007h                 ; tempo
	defb 053h
	defb 0d0h                      ; octave
	defb 004h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,050h,030h,020h,000h
	defb 0d2h                      ; octave
	defb 0b3h
	defb 0d1h                      ; octave
	defb 075h
	defb 0e9h,001h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 073h
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 074h,074h,078h,079h,078h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 003h,021h,073h,001h,021h,071h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,099h,0a8h
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0e9h,007h                 ; tempo
	defb 07bh
	defb 0d1h                      ; octave
	defb 007h,057h,072h
	defb 0d0h                      ; octave
	defb 000h
	defb 0dbh,004h                 ; min_volume
	defb 0d1h                      ; octave
	defb 0b3h
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 0b8h
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 074h,074h,078h,078h,079h,078h
	defb 0e9h,007h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,03bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,002h,071h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 003h,021h,073h,001h,021h,071h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,099h,0a8h
	defb 0e9h,007h                 ; tempo
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 077h
	defb 0d1h                      ; octave
	defb 003h,03bh,033h,05bh,053h,07fh,074h
	defb 0e9h,001h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 071h
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 079h,078h,078h,074h,074h,078h,078h,079h
	defb 078h
	defb 0fdh                      ; jump
	defw song_a2_loop_7
; B545h. Song A2h, SCC 5 stream.
song_a2_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0d6h,003h,070h            ; slide_up
	defb 0d3h                      ; octave
	defb 00dh
; B554h. Loop or jump target in song A2h.
song_a2_loop_8:
	defb 0e9h,007h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,089h,01bh,081h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00eh,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 003h,021h,073h,001h,021h,071h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,099h,0a8h
	defb 0e9h,007h                 ; tempo
	defb 077h,003h,035h,031h,055h,051h
	defb 0e9h,00eh                 ; tempo
	defb 079h
	defb 0e9h,007h                 ; tempo
	defb 003h
	defb 0e9h,001h                 ; tempo
	defb 028h,079h,008h
	defb 0e9h,007h                 ; tempo
	defb 021h,071h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,099h,0a8h
	defb 0e9h,007h                 ; tempo
	defb 0dbh,003h                 ; min_volume
	defb 077h
	defb 0d1h                      ; octave
	defb 003h,035h,031h,055h,051h
	defb 0f0h,00eh,092h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 07bh
	defb 0eah,007h                 ; volume
	defb 003h
	defb 0e9h,007h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,089h,01bh,081h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 035h,021h
	defb 0e9h,002h                 ; tempo
	defb 008h,029h,038h
	defb 0e9h,007h                 ; tempo
	defb 052h,020h
	defb 0d2h                      ; octave
	defb 0a7h
	defb 0d1h                      ; octave
	defb 022h,050h,035h,021h
	defb 0e9h,002h                 ; tempo
	defb 008h,029h,038h
	defb 0e9h,001h                 ; tempo
	defb 058h,029h
	defb 0d2h                      ; octave
	defb 0a8h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 0a7h
	defb 0d2h                      ; octave
	defb 073h
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,089h,01bh,081h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 085h,071h
	defb 0e9h,002h                 ; tempo
	defb 058h,079h,088h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,089h,078h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 003h
	defb 0e9h,001h                 ; tempo
	defb 0c8h
	defb 0d2h                      ; octave
	defb 0a9h,088h
	defb 0d1h                      ; octave
	defb 039h,028h,008h
	defb 0e9h,007h                 ; tempo
	defb 053h
	defb 0d0h                      ; octave
	defb 004h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,050h,030h,020h,000h
	defb 0d2h                      ; octave
	defb 0b3h
	defb 0d1h                      ; octave
	defb 073h
	defb 0e9h,001h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 073h
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0d2h                      ; octave
	defb 074h,074h,078h,079h,078h
	defb 0e9h,007h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0c1h
	defb 0eeh,081h                 ; detune
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,01bh,081h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,072h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 003h,021h,073h,001h,021h,071h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,099h,0a8h
	defb 0e9h,007h                 ; tempo
	defb 0edh,004h                 ; adsr_attack
	defb 07bh
	defb 0d1h                      ; octave
	defb 007h,057h,072h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0b1h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 0b8h
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0eah,00ah                 ; volume
	defb 0dbh,003h                 ; min_volume
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 074h,074h,078h,078h,079h,078h
	defb 0e9h,007h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,01bh,081h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,002h,071h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 003h,021h,073h,001h,021h,071h
	defb 0e9h,001h                 ; tempo
	defb 0a8h,099h,0a8h
	defb 0e9h,007h                 ; tempo
	defb 0dbh,004h                 ; min_volume
	defb 077h
	defb 0d1h                      ; octave
	defb 003h,03bh,033h,05bh,053h,07fh,072h
	defb 0e9h,001h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 071h
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,03bh,011h       ; adsr
	defb 0d2h                      ; octave
	defb 079h,078h,078h,074h,074h,078h,078h,079h
	defb 078h
	defb 0fdh                      ; jump
	defw song_a2_loop_8
; B6BDh. Song A3h, PSG A stream.
song_a3_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0d0h                      ; octave
	defb 0b5h,0a0h,0a0h,0b3h,013h,0b5h,0a0h,0a0h
	defb 0a3h
	defb 0e9h,006h                 ; tempo
	defb 0d1h                      ; octave
	defb 060h,060h,070h,070h,080h,080h,090h,090h
	defb 0d0h                      ; octave
	defb 0e9h,00ch                 ; tempo
	defb 0b5h,0a0h,0a0h,0a3h,023h,0afh
	defb 0feh,001h                 ; mode
	defb 0cfh,0cfh,0cfh
	defb 0feh,004h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0d0h                      ; octave
	defb 0a7h,017h,0a7h,017h,0a7h,017h,0a7h,017h
	defb 0a7h,017h,0a7h,017h,0a7h,017h,0a7h
	defb 0e9h,006h                 ; tempo
	defb 0d1h                      ; octave
	defb 060h,060h,060h,060h,070h,070h,070h,070h
	defb 080h,080h,080h,080h,090h,090h,090h,090h
	defb 0feh,004h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0d0h                      ; octave
	defb 0b5h,0b3h,013h,010h,022h,01bh,010h,020h
	defb 0b5h,0b3h,013h,010h,022h,013h,013h,010h
	defb 010h,010h,010h,010h,020h,0b5h,0b3h,013h
	defb 010h,022h,01bh,010h,020h,0b5h,0b0h,012h
	defb 010h,022h,010h,020h
	defb 0d1h                      ; octave
	defb 060h,060h,060h,060h,070h,070h,070h,070h
	defb 080h,080h,080h,080h,090h,090h,090h,090h
; B745h. Loop or jump target in song A3h.
song_a3_loop_1:
	defb 0feh,004h                 ; mode
	defb 0f5h                      ; mark
	defb 0e9h,00ch                 ; tempo
	defb 0d0h                      ; octave
	defb 0b0h,000h,000h,000h,020h,000h,000h,000h
	defb 0a0h,0a0h,000h,000h
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 053h
	defb 0d1h                      ; octave
	defb 083h,083h,073h,063h,063h
	defb 0fbh,003h                 ; repeat
	defb 0e9h,00ch                 ; tempo
	defb 0d0h                      ; octave
	defb 0b0h,000h,000h,000h,020h,000h,000h,000h
	defb 0a0h,000h,020h,000h,000h
	defb 0d1h                      ; octave
	defb 090h,090h,090h
	defb 0d0h                      ; octave
	defb 0b0h,000h,000h,000h,020h,000h,000h,000h
	defb 0a0h,0a0h,000h,000h
	defb 0e9h,002h                 ; tempo
	defb 053h
	defb 0d1h                      ; octave
	defb 083h,083h,073h,063h,063h
	defb 0e9h,00ch                 ; tempo
	defb 0d0h                      ; octave
	defb 0b0h,000h,000h,000h,020h,000h,000h,000h
	defb 0a0h,0a0h,000h,000h,020h,000h,000h,000h
	defb 0b0h,000h,000h,000h,020h,000h,000h,000h
	defb 0a0h,0a0h,000h,000h
	defb 0e9h,002h                 ; tempo
	defb 053h
	defb 0d1h                      ; octave
	defb 083h,083h,073h,063h,063h
	defb 0d0h                      ; octave
	defb 0e9h,00ch                 ; tempo
	defb 0b0h,000h,000h,000h,020h,000h,000h,000h
	defb 0e9h,006h                 ; tempo
	defb 0a0h
	defb 0d1h                      ; octave
	defb 090h,080h,070h,060h,060h,060h,060h,070h
	defb 070h,070h,080h,080h,090h,090h,090h
	defb 0feh,004h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 0b0h,000h,000h,000h,070h,000h,0a0h,000h
	defb 000h,000h,000h,000h,070h,000h,000h,000h
	defb 0b0h,000h,000h,000h,020h,000h,000h,000h
	defb 0a0h,0a0h,000h,000h,000h,020h,000h,000h
	defb 0fbh,003h                 ; repeat
	defb 0b0h,000h,000h,000h,070h,000h,0a0h,000h
	defb 000h,000h,000h,000h,070h,000h,000h,000h
	defb 0b0h,000h,000h,000h,070h,000h,000h,000h
	defb 070h,070h,020h,000h,070h,070h,020h,000h
	defb 0fdh                      ; jump
	defw song_a3_loop_1
; B81Eh. Song A3h, PSG B stream.
song_a3_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0e9h,00ch                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,01bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00bh,072h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0a9h,0a1h
	defb 0d2h                      ; octave
	defb 051h,011h,04bh,043h,05bh,051h,081h
	defb 0dbh,003h                 ; min_volume
	defb 05fh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 05fh
	defb 0eah,008h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,01bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 00fh,05eh
	defb 0d8h                      ; slide_off
	defb 0eah,002h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 0d1h                      ; octave
	defb 050h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0ebh,007h,01bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00eh,072h            ; pitch_env
	defb 0d1h                      ; octave
	defb 07dh,030h,050h,00dh
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h,03ch,000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 05dh,0c0h
	defb 0d1h                      ; octave
	defb 050h,07dh,050h,070h,0ach,0a0h,080h,070h
	defb 08eh,0a0h,05fh
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,017h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00bh,072h            ; pitch_env
	defb 0d2h                      ; octave
	defb 085h,07dh
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 003h,013h
	defb 0d2h                      ; octave
	defb 085h,075h,0a3h
	defb 0d1h                      ; octave
	defb 035h,015h
	defb 0d2h                      ; octave
	defb 083h
	defb 0d2h                      ; octave
	defb 085h,079h
	defb 0d3h                      ; octave
	defb 031h,051h,073h,081h,0a1h
	defb 0d2h                      ; octave
	defb 001h,011h
	defb 0d2h                      ; octave
	defb 085h,075h,0a3h,037h,053h,073h
; B8C2h. Loop or jump target in song A3h.
song_a3_loop_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,007h,01bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00bh,071h            ; pitch_env
	defb 0d2h                      ; octave
	defb 07dh,030h,050h,00dh
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h,03ch,000h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 057h
	defb 0eah,005h                 ; volume
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 050h,070h,080h,0a0h
	defb 0d3h                      ; octave
	defb 000h,010h,030h,050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,010h,030h
	defb 0eah,008h                 ; volume
	defb 0e9h,00ch                 ; tempo
	defb 0d2h                      ; octave
	defb 050h,07dh,050h,070h,0ach,0a0h,080h,070h
	defb 08eh,0a0h,057h
	defb 0d4h                      ; octave
	defb 0eah,004h                 ; volume
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 030h,050h,070h,080h,0a0h
	defb 0d3h                      ; octave
	defb 000h,010h,030h,050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,010h,030h,050h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,017h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00bh,072h            ; pitch_env
	defb 0d2h                      ; octave
	defb 085h,07dh
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 003h,013h
	defb 0d2h                      ; octave
	defb 085h,075h,0a3h,035h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 083h
	defb 0d2h                      ; octave
	defb 085h,079h
	defb 0d3h                      ; octave
	defb 031h,051h,073h,081h,0a1h
	defb 0d2h                      ; octave
	defb 001h,011h
	defb 0d2h                      ; octave
	defb 085h,075h,0a3h,037h,053h,073h
	defb 0fdh                      ; jump
	defw song_a3_loop_2
; B95Dh. Song A3h, PSG C stream.
song_a3_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 0a5h,0a0h,0a0h,0a7h
	defb 0d3h                      ; octave
	defb 005h,000h,000h,003h,000h
	defb 0d4h                      ; octave
	defb 030h,070h,0a0h
	defb 0d3h                      ; octave
	defb 015h,010h,010h,017h
	defb 0f5h                      ; mark
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,0b1h       ; adsr
	defb 0d4h                      ; octave
	defb 05fh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 05fh
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0e9h,00ch                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 0f0h,001h,073h            ; pitch_env
	defb 0d3h                      ; octave
	defb 057h
	defb 0d2h                      ; octave
	defb 007h,03fh
	defb 0d3h                      ; octave
	defb 087h
	defb 0d2h                      ; octave
	defb 007h
	defb 0d3h                      ; octave
	defb 05dh,0c1h,057h
	defb 0d2h                      ; octave
	defb 037h,007h,057h
	defb 0d1h                      ; octave
	defb 00fh
	defb 0d2h                      ; octave
	defb 056h
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 030h,050h,070h,080h,0a0h
	defb 0d3h                      ; octave
	defb 000h,010h,030h,050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,010h,030h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 031h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 039h,03fh,031h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 033h,03fh
	defb 0fbh,002h                 ; repeat
; B9E4h. Loop or jump target in song A3h.
song_a3_loop_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 05eh,030h,057h
	defb 0d3h                      ; octave
	defb 057h
	defb 0d4h                      ; octave
	defb 05fh,051h
	defb 0d3h                      ; octave
	defb 001h,051h,071h,081h,075h
	defb 0d4h                      ; octave
	defb 05eh,030h,057h
	defb 0d3h                      ; octave
	defb 054h
	defb 0d4h                      ; octave
	defb 0a0h,080h,070h,055h,0a0h
	defb 0d3h                      ; octave
	defb 000h,056h
	defb 0d4h                      ; octave
	defb 030h,05fh
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 031h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 035h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d4h                      ; octave
	defb 03fh,031h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 035h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d4h                      ; octave
	defb 03fh,031h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 039h,03fh,031h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 033h,031h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d4h                      ; octave
	defb 037h,032h,030h,032h,030h
	defb 0fdh                      ; jump
	defw song_a3_loop_3
; BA4Ch. Song A3h, SCC 1 stream.
song_a3_scc_1:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,050h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0a5h,0a0h,0a0h,0a7h
	defb 0d4h                      ; octave
	defb 005h,000h,000h,003h,000h
	defb 0d5h                      ; octave
	defb 030h,070h,0a0h
	defb 0d4h                      ; octave
	defb 015h,010h,010h,017h
	defb 0f5h                      ; mark
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,0f1h       ; adsr
	defb 0d5h                      ; octave
	defb 05fh
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 05fh
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,03bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00eh,073h            ; pitch_env
	defb 0d3h                      ; octave
	defb 057h
	defb 0d2h                      ; octave
	defb 007h,03fh
	defb 0d3h                      ; octave
	defb 087h
	defb 0d2h                      ; octave
	defb 007h
	defb 0d3h                      ; octave
	defb 05fh,057h
	defb 0d2h                      ; octave
	defb 037h,007h,057h
	defb 0d1h                      ; octave
	defb 00fh
	defb 0d2h                      ; octave
	defb 057h
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0f8h,002h                 ; wave
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,025h,021h       ; adsr
	defb 0d4h                      ; octave
	defb 030h,050h,070h,080h,0a0h
	defb 0d3h                      ; octave
	defb 000h,010h,030h,050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,010h,030h,050h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0f8h,023h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,019h,03bh,0f1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d5h                      ; octave
	defb 031h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 039h
	defb 0f8h,009h                 ; wave
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 03fh
	defb 0f8h,023h                 ; wave
	defb 0ebh,019h,03bh,0f1h       ; adsr
	defb 031h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 033h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 033h
	defb 0f8h,009h                 ; wave
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 03fh
	defb 0fbh,002h                 ; repeat
; BAFDh. Loop or jump target in song A3h.
song_a3_loop_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,050h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d5h                      ; octave
	defb 05eh,030h,057h
	defb 0d4h                      ; octave
	defb 057h
	defb 0d5h                      ; octave
	defb 05fh,051h
	defb 0d4h                      ; octave
	defb 001h,051h,071h,0a1h,085h
	defb 0d5h                      ; octave
	defb 05eh,030h,057h
	defb 0d4h                      ; octave
	defb 054h
	defb 0d5h                      ; octave
	defb 0a0h,080h,070h,055h,0a0h
	defb 0d4h                      ; octave
	defb 000h,056h
	defb 0d5h                      ; octave
	defb 030h,05fh
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,050h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 031h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 035h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 03fh,031h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 035h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 03fh,031h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 039h,03fh,031h,081h
	defb 0d4h                      ; octave
	defb 031h
	defb 0d5h                      ; octave
	defb 033h,031h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d5h                      ; octave
	defb 037h,032h,030h,032h,030h
	defb 0fdh                      ; jump
	defw song_a3_loop_4
; BB69h. Song A3h, SCC 2 stream.
song_a3_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,011h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,037h,0b1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00eh,073h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0a9h
	defb 0f0h,002h,051h            ; pitch_env
	defb 0a1h
	defb 0d2h                      ; octave
	defb 051h,011h,04bh,043h,05bh,051h,081h
	defb 0dbh,003h                 ; min_volume
	defb 05fh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 057h
	defb 0eah,003h                 ; volume
	defb 057h
	defb 0eah,008h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0d1h                      ; octave
	defb 00fh
	defb 0eah,003h                 ; volume
	defb 05eh
	defb 0f8h,048h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0d2h                      ; octave
	defb 050h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,048h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00bh,0d1h            ; pitch_env
	defb 0d2h                      ; octave
	defb 07dh,030h,050h,00dh
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h,03ch,000h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 05dh,0c0h
	defb 0d2h                      ; octave
	defb 050h,07dh,050h,070h,0ach,0a0h,080h,070h
	defb 08eh,0a0h,05fh
	defb 0f9h                      ; call
	defw song_a3_phrase_1
; BBE3h. Loop or jump target in song A3h.
song_a3_loop_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,011h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,009h,03bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00eh,071h            ; pitch_env
	defb 0d2h                      ; octave
	defb 07dh,030h,050h,00dh
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h,03ch,000h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 057h
	defb 0eah,00ch                 ; volume
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 050h,070h,080h,0a0h
	defb 0d3h                      ; octave
	defb 000h,010h,030h,050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,010h,030h
	defb 0eah,00dh                 ; volume
	defb 0e9h,00ch                 ; tempo
	defb 0d2h                      ; octave
	defb 050h,07dh,050h,070h,0ach,0a0h,080h,070h
	defb 08eh,0a0h,057h
	defb 0d4h                      ; octave
	defb 0eah,00ch                 ; volume
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 030h,050h,070h,080h,0a0h
	defb 0d3h                      ; octave
	defb 000h,010h,030h,050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,010h,030h,050h
	defb 0f9h                      ; call
	defw song_a3_phrase_1
	defb 0fdh                      ; jump
	defw song_a3_loop_5
; BC4Ch. Song A3h, SCC 3 stream.
song_a3_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eeh,001h                 ; detune
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,011h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00eh,022h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0a9h,0a1h
	defb 0d2h                      ; octave
	defb 051h,011h,04bh,043h,05bh,051h,081h
	defb 0dbh,003h                 ; min_volume
	defb 05fh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 05fh
	defb 0eah,005h                 ; volume
	defb 0edh,011h                 ; adsr_attack
	defb 0ebh,087h,01bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 00fh
	defb 0eah,002h                 ; volume
	defb 05eh
	defb 0f8h,048h                 ; wave
	defb 0eah,003h                 ; volume
	defb 0d2h                      ; octave
	defb 050h
	defb 0feh,001h                 ; mode
	defb 0efh                      ; detune_off
	defb 0eeh,001h                 ; detune
	defb 0e9h,006h                 ; tempo
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,048h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,01bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00bh,0d1h            ; pitch_env
	defb 0d2h                      ; octave
	defb 07dh,030h,050h,00dh
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h,03ch,000h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 05dh,0c0h
	defb 0d2h                      ; octave
	defb 050h,07dh,050h,070h,0ach,0a0h,080h,070h
	defb 08eh,0a0h,05dh
	defb 0e9h,006h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 050h
	defb 0f9h                      ; call
	defw song_a3_phrase_2
; BCCDh. Loop or jump target in song A3h.
song_a3_loop_6:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,001h                 ; detune
	defb 0c2h
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,011h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0ebh,009h,01bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00bh,071h            ; pitch_env
	defb 0d2h                      ; octave
	defb 07dh,030h,050h,00dh
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h,03ch,000h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 057h
	defb 0eah,006h                 ; volume
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 050h,070h,080h,0a0h
	defb 0d3h                      ; octave
	defb 000h,010h,030h,050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,010h,030h
	defb 0eah,007h                 ; volume
	defb 0e9h,00ch                 ; tempo
	defb 0d2h                      ; octave
	defb 050h,07dh,050h,070h,0ach,0a0h,080h,070h
	defb 08eh,0a0h,057h
	defb 0d4h                      ; octave
	defb 0eah,006h                 ; volume
	defb 0e9h,006h                 ; tempo
	defb 0d4h                      ; octave
	defb 030h,050h,070h,080h,0a0h
	defb 0d3h                      ; octave
	defb 000h,010h,030h,050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h
	defb 0f9h                      ; call
	defw song_a3_phrase_2
	defb 0fdh                      ; jump
	defw song_a3_loop_6
; BD38h. Song A3h, SCC 4 stream.
song_a3_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0d3h                      ; octave
	defb 05fh,07fh,08fh
	defb 0dbh,001h                 ; min_volume
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h,0a3h,073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h,0a7h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h,0a3h,073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h,0a7h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h,0a3h,073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h,0a3h,073h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 031h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 031h,071h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 031h,071h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 031h,081h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 031h,071h
	defb 0d3h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 031h,071h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d4h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 053h
	defb 0fbh,002h                 ; repeat
; BDE7h. Loop or jump target in song A3h.
song_a3_loop_7:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 073h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 053h,0a3h,073h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 073h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 053h,0a7h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 073h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 053h,0a3h,073h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 073h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 053h,0a3h,073h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 031h,081h
	defb 0d2h                      ; octave
	defb 031h
	defb 0d3h                      ; octave
	defb 031h,071h
	defb 0d2h                      ; octave
	defb 031h
	defb 0d3h                      ; octave
	defb 031h,071h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d2h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d2h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 031h,081h
	defb 0d2h                      ; octave
	defb 031h
	defb 0d3h                      ; octave
	defb 031h,071h
	defb 0d2h                      ; octave
	defb 031h
	defb 0d3h                      ; octave
	defb 031h,071h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d2h                      ; octave
	defb 033h
	defb 0d3h                      ; octave
	defb 033h
	defb 0d2h                      ; octave
	defb 053h
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_a3_loop_7
; BE6Ah. Song A3h, SCC 5 stream.
song_a3_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0d3h                      ; octave
	defb 01fh,00fh,01fh,0c1h
	defb 0dbh,001h                 ; min_volume
	defb 003h,073h,003h,0a3h,003h,073h,083h,083h
	defb 003h,073h,003h,0a3h,003h,073h,087h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d3h                      ; octave
	defb 003h,073h,003h,0a3h,003h,073h,087h,003h
	defb 073h,003h,0a3h,003h,073h,087h,003h,073h
	defb 003h,0a3h,003h,073h,087h,003h,073h,003h
	defb 0a3h,003h,073h,083h,051h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 055h,03bh
	defb 0d4h                      ; octave
	defb 0a3h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 0a3h
	defb 0d3h                      ; octave
	defb 081h,055h,035h,035h
	defb 0d4h                      ; octave
	defb 0a3h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 0a3h
	defb 0d3h                      ; octave
	defb 081h
	defb 0fbh,002h                 ; repeat
; BEE1h. Loop or jump target in song A3h.
song_a3_loop_8:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0c1h
	defb 0f8h,015h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d2h                      ; octave
	defb 003h,073h,003h,0a3h,003h,073h,087h,003h
	defb 073h,003h,0a3h,003h,073h,087h,003h,073h
	defb 003h,0a3h,003h,073h,087h,003h,073h,003h
	defb 0a3h,003h,073h,083h,051h
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 055h,039h,0c1h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 081h
	defb 0eah,00bh                 ; volume
	defb 0d3h                      ; octave
	defb 055h,035h,033h,0c1h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 081h
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_a3_loop_8
; BF41h. Phrase called (F9h) by song A3h. Ends with FAh (return).
song_a3_phrase_1:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f1h,011h,048h,001h,020h  ; wave_morph
	defb 0eah,00eh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00bh,072h            ; pitch_env
	defb 0d2h                      ; octave
	defb 085h,07dh
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0eah,00ah                 ; volume
	defb 0ebh,007h,017h,071h       ; adsr
	defb 0d2h                      ; octave
	defb 003h,013h
	defb 0f1h,011h,048h,001h,020h  ; wave_morph
	defb 0eah,00eh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,089h,037h,0b1h       ; adsr
	defb 0d2h                      ; octave
	defb 085h,075h,0a3h
	defb 0eah,00ch                 ; volume
	defb 0edh,096h                 ; adsr_attack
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
; BFD9h. Phrase called (F9h) by song A3h. Ends with FAh (return).
song_a3_phrase_2:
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
