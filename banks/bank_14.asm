; Bank 14h at A000h. song_banks maps it for song ids 6Ah, 6Bh, 75h, 79h, 7Bh, 82h, 8Ah, 8Dh, 93h, 98h, A0h, and A5h.

; A000h. Song 6Ah, PSG A stream.
song_6a_psg_a:
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_6a_phrase_1
	defb 0fbh,010h                 ; repeat
; A006h. Song 6Bh, PSG A stream.
song_6b_psg_a:
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_6a_phrase_1
	defb 0fbh,010h                 ; repeat
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 061h,0a0h,000h,0b0h,000h,061h,0a0h,000h
	defb 020h,000h,061h,0a0h,000h,0b0h,000h,061h
	defb 0a0h,000h,0b0h,000h,061h,0a0h,000h,061h
	defb 020h,000h
	defb 0fbh,002h                 ; repeat
	defb 0d0h                      ; octave
	defb 061h,0a0h,000h,0b0h,000h,061h,0a0h,000h
	defb 020h,000h,061h,0a0h,000h,0b0h,000h,061h
	defb 0a0h,000h,0b0h,000h,061h,0a0h,000h,061h
	defb 020h,000h
	defb 0d0h                      ; octave
	defb 061h,0a0h,000h,0b0h,000h,061h,0a0h,000h
	defb 020h,000h,041h,061h,031h,041h,051h,061h
	defb 062h,050h,070h,070h,070h,070h
	defb 0fdh                      ; jump
	defw song_6a_psg_a
; A05Fh. Song 6Ah, PSG B stream.
song_6a_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0c1h
	defb 0f0h,004h,031h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0edh,062h                 ; adsr_attack
	defb 0ebh,087h,013h,0b1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d1h                      ; octave
	defb 00eh
	defb 0edh,006h                 ; adsr_attack
	defb 000h
	defb 0edh,062h                 ; adsr_attack
	defb 0d2h                      ; octave
	defb 0afh,08eh
	defb 0edh,006h                 ; adsr_attack
	defb 080h
	defb 0edh,062h                 ; adsr_attack
	defb 0afh
	defb 0d1h                      ; octave
	defb 00eh
	defb 0edh,006h                 ; adsr_attack
	defb 000h
	defb 0edh,062h                 ; adsr_attack
	defb 0d2h                      ; octave
	defb 0afh,08eh
	defb 0edh,006h                 ; adsr_attack
	defb 080h
	defb 0edh,062h                 ; adsr_attack
	defb 0adh
; A091h. Song 6Bh, PSG B stream.
song_6b_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0c2h
	defb 0eah,006h                 ; volume
	defb 0ebh,019h,027h,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,000h,0a0h,050h,000h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 0a0h,000h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0a0h,000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,000h
	defb 0fbh,008h                 ; repeat
	defb 0eah,006h                 ; volume
	defb 0ebh,019h,027h,031h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 040h
	defb 0d0h                      ; octave
	defb 040h
	defb 0d1h                      ; octave
	defb 0b0h,040h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 090h,040h
	defb 0d0h                      ; octave
	defb 070h,020h
	defb 0d1h                      ; octave
	defb 040h
	defb 0d0h                      ; octave
	defb 060h,020h
	defb 0d1h                      ; octave
	defb 040h
	defb 0d0h                      ; octave
	defb 040h
	defb 0d1h                      ; octave
	defb 0b0h,040h
	defb 0fbh,008h                 ; repeat
	defb 0eeh,002h                 ; detune
	defb 0e9h,004h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,089h,068h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 000h,050h,0a0h,050h,070h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 030h
	defb 0fbh,010h                 ; repeat
	defb 0e9h,004h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,089h,068h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 020h,070h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 070h,090h
	defb 0d1h                      ; octave
	defb 020h,000h,050h
	defb 0fbh,008h                 ; repeat
	defb 0e9h,004h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,089h,068h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 020h,070h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 070h,090h
	defb 0d1h                      ; octave
	defb 020h,000h,050h
	defb 0fbh,007h                 ; repeat
	defb 0d2h                      ; octave
	defb 020h,070h
	defb 0efh                      ; detune_off
	defb 0fdh                      ; jump
	defw song_6a_psg_b
; A134h. Song 6Ah, SCC 2 stream.
song_6a_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0f0h,003h,051h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0f1h,009h,017h,001h,013h  ; wave_morph
	defb 0eah,00bh                 ; volume
	defb 0ebh,027h,033h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 00eh,000h
	defb 0d2h                      ; octave
	defb 0aeh
	defb 0dch                      ; min_volume_off
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f6h                      ; morph_off
	defb 0f8h,017h                 ; wave
	defb 0a0h
	defb 0f1h,009h,017h,001h,013h  ; wave_morph
	defb 0eah,00bh                 ; volume
	defb 0ebh,027h,033h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 08eh,080h,0aeh
	defb 0dch                      ; min_volume_off
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f6h                      ; morph_off
	defb 0f8h,017h                 ; wave
	defb 0a0h
	defb 0fbh,002h                 ; repeat
; A170h. Song 6Bh, SCC 2 stream.
song_6b_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,009h,025h,001h,016h  ; wave_morph
	defb 0e9h,010h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,027h,033h,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,003h,041h            ; pitch_env
	defb 0d2h                      ; octave
	defb 002h,079h,050h,0a0h
	defb 0d1h                      ; octave
	defb 030h,025h
	defb 0d2h                      ; octave
	defb 0a0h,078h,002h,079h,050h,0a0h
	defb 0d1h                      ; octave
	defb 030h,025h,030h,058h
	defb 0f1h,009h,025h,001h,016h  ; wave_morph
	defb 0eah,00bh                 ; volume
	defb 0ebh,027h,033h,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,003h,041h            ; pitch_env
	defb 0d2h                      ; octave
	defb 042h,0b9h,090h
	defb 0d1h                      ; octave
	defb 020h,070h,065h,020h
	defb 0d2h                      ; octave
	defb 0b8h,042h,0b9h,090h
	defb 0d1h                      ; octave
	defb 020h,070h,065h,070h,098h
	defb 0dch                      ; min_volume_off
	defb 0f0h,000h                 ; pitch_env
	defb 0e9h,004h                 ; tempo
	defb 0f1h,085h,053h,001h,009h  ; wave_morph
	defb 0f3h,001h                 ; morph_once
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,065h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 000h,050h,0a0h,050h,070h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 030h
	defb 0fbh,018h                 ; repeat
	defb 0e9h,004h                 ; tempo
	defb 0f1h,085h,053h,001h,009h  ; wave_morph
	defb 0f3h,001h                 ; morph_once
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,065h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 020h,070h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 070h,090h
	defb 0d1h                      ; octave
	defb 020h,000h,050h
	defb 0fbh,008h                 ; repeat
	defb 0fdh                      ; jump
	defw song_6a_scc_2
; A202h. Song 6Ah, SCC 3 stream.
song_6a_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,059h,037h,031h       ; adsr
	defb 0f5h                      ; mark
	defb 0f4h,052h,052h,017h       ; wave_seq
	defb 01ch
	defb 0d4h                      ; octave
	defb 003h,003h
	defb 0f8h,01ch                 ; wave
	defb 000h
	defb 0d5h                      ; octave
	defb 000h,051h,0a1h
	defb 0d4h                      ; octave
	defb 031h
	defb 0fbh,010h                 ; repeat
; A220h. Song 6Bh, SCC 3 stream.
song_6b_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_scc3
	defb 0e9h,010h                 ; tempo
	defb 0eeh,001h                 ; detune
	defb 0eah,007h                 ; volume
	defb 0ebh,027h,033h,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,003h,041h            ; pitch_env
	defb 0d2h                      ; octave
	defb 004h,079h,050h,0a0h
	defb 0d1h                      ; octave
	defb 030h,025h
	defb 0d2h                      ; octave
	defb 0a0h,078h,002h,079h,050h,0a0h
	defb 0d1h                      ; octave
	defb 030h,025h,030h,058h
	defb 0f2h,001h                 ; morph_scc3
	defb 0eeh,001h                 ; detune
	defb 0eah,007h                 ; volume
	defb 0ebh,027h,033h,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,003h,041h            ; pitch_env
	defb 0d2h                      ; octave
	defb 042h,0b9h,090h
	defb 0d1h                      ; octave
	defb 020h,070h,065h,020h
	defb 0d2h                      ; octave
	defb 0b8h,042h,0b9h,090h
	defb 0d1h                      ; octave
	defb 020h,070h,065h,070h,096h
	defb 0f0h,000h                 ; pitch_env
	defb 0dch                      ; min_volume_off
	defb 0efh                      ; detune_off
	defb 0e9h,008h                 ; tempo
	defb 0f5h                      ; mark
	defb 0f8h,023h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,059h,037h,041h       ; adsr
	defb 0d4h                      ; octave
	defb 001h
	defb 0f8h,009h                 ; wave
	defb 001h,001h
	defb 0f8h,023h                 ; wave
	defb 001h
	defb 0f8h,009h                 ; wave
	defb 001h,001h
	defb 0f8h,023h                 ; wave
	defb 001h
	defb 0f8h,009h                 ; wave
	defb 001h,001h
	defb 0f8h,023h                 ; wave
	defb 001h
	defb 0f8h,009h                 ; wave
	defb 001h,001h
	defb 0f8h,014h                 ; wave
	defb 001h
	defb 0d5h                      ; octave
	defb 001h,051h,0a1h
	defb 0fbh,002h                 ; repeat
	defb 0f8h,023h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,059h,037h,041h       ; adsr
	defb 0d4h                      ; octave
	defb 021h
	defb 0f8h,009h                 ; wave
	defb 021h,021h
	defb 0f8h,023h                 ; wave
	defb 021h
	defb 0f8h,009h                 ; wave
	defb 021h,021h
	defb 0f8h,023h                 ; wave
	defb 021h
	defb 0f8h,009h                 ; wave
	defb 021h,021h
	defb 0f8h,023h                 ; wave
	defb 021h
	defb 0f8h,009h                 ; wave
	defb 021h,021h
	defb 0f8h,014h                 ; wave
	defb 021h
	defb 0d5h                      ; octave
	defb 021h,071h
	defb 0d4h                      ; octave
	defb 001h
	defb 0f8h,023h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,059h,037h,041h       ; adsr
	defb 0d4h                      ; octave
	defb 021h
	defb 0f8h,009h                 ; wave
	defb 021h,021h
	defb 0f8h,023h                 ; wave
	defb 021h
	defb 0f8h,009h                 ; wave
	defb 021h,021h
	defb 0f8h,023h                 ; wave
	defb 021h
	defb 0d5h                      ; octave
	defb 071h,071h,071h,071h,071h,071h,071h,071h
	defb 071h
	defb 0fdh                      ; jump
	defw song_6a_scc_3
; A2EDh. Song 6Ah, SCC 4 stream.
song_6a_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,010h                 ; tempo
	defb 0f0h,003h,042h            ; pitch_env
	defb 0f8h,052h                 ; wave
	defb 0f5h                      ; mark
	defb 0eah,009h                 ; volume
	defb 0ebh,027h,043h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 07eh,070h,05eh
	defb 0dch                      ; min_volume_off
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 050h
	defb 0eah,009h                 ; volume
	defb 0ebh,027h,043h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 03eh,030h,05eh
	defb 0dch                      ; min_volume_off
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 050h
	defb 0fbh,002h                 ; repeat
	defb 0f0h,000h                 ; pitch_env
	defb 0dch                      ; min_volume_off
; A31Dh. Song 6Bh, SCC 4 stream.
song_6b_scc_4:
	defb 0f8h,052h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,059h,037h,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 003h,003h,000h
	defb 0d5h                      ; octave
	defb 000h,051h,0a1h
	defb 0d4h                      ; octave
	defb 031h
	defb 0fbh,008h                 ; repeat
	defb 0eah,00eh                 ; volume
	defb 0ebh,059h,037h,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 043h,043h,040h
	defb 0d5h                      ; octave
	defb 040h,071h,0b1h
	defb 0d4h                      ; octave
	defb 071h
	defb 0fbh,008h                 ; repeat
	defb 0d6h,002h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,029h,047h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 031h
	defb 0f8h,009h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 001h,001h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0d2h                      ; octave
	defb 000h,050h,0a0h,050h,070h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 030h
	defb 0f5h                      ; mark
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d1h                      ; octave
	defb 031h
	defb 0f8h,009h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 001h,001h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0d2h                      ; octave
	defb 000h,050h,0a0h,050h,070h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 030h
	defb 0d6h,002h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,029h,047h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 051h
	defb 0f8h,009h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 021h,021h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0d2h                      ; octave
	defb 020h,070h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 070h,090h
	defb 0d1h                      ; octave
	defb 020h,000h,050h
	defb 0d6h,002h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,029h,047h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 051h
	defb 0f8h,009h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 021h,021h
	defb 0fbh,002h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d1h                      ; octave
	defb 051h
	defb 0e9h,010h                 ; tempo
	defb 0ebh,029h,045h,003h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,003h,032h            ; pitch_env
	defb 078h
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_6a_scc_4
; A3E2h. Song 6Ah, SCC 5 stream.
song_6a_scc_5:
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_6a_phrase_2
	defb 0fbh,010h                 ; repeat
; A3E8h. Song 6Bh, SCC 5 stream.
song_6b_scc_5:
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_6a_phrase_2
	defb 0fbh,008h                 ; repeat
	defb 0eah,005h                 ; volume
	defb 0ebh,019h,027h,031h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 040h
	defb 0d0h                      ; octave
	defb 040h
	defb 0d1h                      ; octave
	defb 0b0h,040h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 090h,040h
	defb 0d0h                      ; octave
	defb 070h,020h
	defb 0d1h                      ; octave
	defb 040h
	defb 0d0h                      ; octave
	defb 060h,020h
	defb 0d1h                      ; octave
	defb 040h
	defb 0d0h                      ; octave
	defb 040h
	defb 0d1h                      ; octave
	defb 0b0h,040h
	defb 0fbh,008h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0d6h,003h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0eah,00ch                 ; volume
	defb 0ebh,029h,047h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 0a1h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 071h,071h
	defb 0fbh,004h                 ; repeat
	defb 0e9h,004h                 ; tempo
	defb 0c2h
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,017h,001h       ; adsr
	defb 0d2h                      ; octave
	defb 001h,051h,0a1h,051h,071h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0e9h,008h                 ; tempo
	defb 0f5h                      ; mark
	defb 0eah,00ch                 ; volume
	defb 0ebh,029h,047h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 0a1h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 071h,071h
	defb 0fbh,004h                 ; repeat
	defb 0e9h,004h                 ; tempo
	defb 0c2h
	defb 0ebh,009h,017h,001h       ; adsr
	defb 0eah,005h                 ; volume
	defb 0d2h                      ; octave
	defb 001h,051h,0a1h,051h,071h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0e9h,008h                 ; tempo
	defb 0d6h,003h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0eah,00ch                 ; volume
	defb 0ebh,029h,047h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 001h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 091h,091h
	defb 0fbh,004h                 ; repeat
	defb 0e9h,004h                 ; tempo
	defb 0c2h
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,017h,001h       ; adsr
	defb 0d2h                      ; octave
	defb 021h,071h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 071h,091h
	defb 0d1h                      ; octave
	defb 021h,000h
	defb 0e9h,008h                 ; tempo
	defb 0d6h,003h,002h            ; slide_up
	defb 0f5h                      ; mark
	defb 0eah,00ch                 ; volume
	defb 0ebh,029h,047h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 001h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 091h,091h
	defb 0fbh,002h                 ; repeat
	defb 0eah,00ch                 ; volume
	defb 0d1h                      ; octave
	defb 001h
	defb 0e9h,010h                 ; tempo
	defb 0ebh,029h,045h,003h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,004h,032h            ; pitch_env
	defb 028h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_6a_scc_5
; A4B4h. Phrase called (F9h) by song 6Ah and 1 other song(s). Ends with FAh (return).
song_6a_phrase_1:
	defb 0feh,004h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b0h,000h,020h,000h,0b0h,000h,020h,000h
	defb 0b0h,0a0h,020h,000h,070h,000h,020h,000h
	defb 0fah                      ; return
; A4CAh. Phrase called (F9h) by song 6Ah and 1 other song(s). Ends with FAh (return).
song_6a_phrase_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0ebh,019h,027h,031h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d1h                      ; octave
	defb 000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,000h,0a0h,050h,000h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 0a0h,000h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 0a0h,000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,000h
	defb 0fah                      ; return
; A4F0h. Song 75h, PSG A stream. Also the stream of 5 other channel(s).
song_75_psg_a:
	defb 0ffh                      ; end
; A4F1h. Song 79h, PSG A stream.
song_79_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 050h,060h
; A4F8h. Loop or jump target in song 79h.
song_79_loop_1:
	defb 0d0h                      ; octave
	defb 0a0h,0a0h,070h,0a0h,0a1h,070h,0a1h,0a0h
	defb 071h,0a0h,0a0h,070h,0a0h,0a0h,0a0h,070h
	defb 0a0h,0a1h,070h,0a0h,070h,070h,0a0h,071h
	defb 0a0h,070h,0a0h,050h,061h,0a0h,070h,0a0h
	defb 0a1h,070h,0a1h,0a0h,071h,0a0h,0a0h,070h
	defb 0a0h,0a0h,0a0h,070h,0a0h,0a1h,070h,0a0h
	defb 070h,070h,070h,071h,070h,070h,070h
	defb 0d0h                      ; octave
	defb 050h,061h,0a0h,070h,0a0h,0a1h,070h,0a1h
	defb 0a0h,071h,0a0h,0a0h,070h,0a0h,0a0h,0a0h
	defb 070h,0a0h,0a1h,070h,0a0h,070h,070h,0a0h
	defb 071h,0a0h,070h,0a0h,050h,061h,0a0h,070h
	defb 0a0h,0a1h,070h,0a1h,0a0h,071h,0a0h,0a0h
	defb 070h,0a0h,0a0h,0a0h,0a0h,0a0h,070h,0a0h
	defb 070h,0a0h,070h,071h,070h,070h,070h,070h
	defb 070h
	defb 0f9h                      ; call
	defw song_79_phrase_1
	defb 0f9h                      ; call
	defw song_79_phrase_1
	defb 0fdh                      ; jump
	defw song_79_loop_1
; A573h. Song 79h, PSG B stream.
song_79_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,051h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 090h,090h
; A583h. Loop or jump target in song 79h.
song_79_loop_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,051h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_79_phrase_2
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_79_phrase_3
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,051h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_79_phrase_4
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,01bh,051h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_79_phrase_5
	defb 0fdh                      ; jump
	defw song_79_loop_2
; A5C3h. Song 79h, SCC 2 stream.
song_79_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d1h                      ; octave
	defb 090h,090h
; A5D9h. Loop or jump target in song 79h.
song_79_loop_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0d8h                      ; slide_off
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,00ah,02bh,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 090h,070h,060h
	defb 0fbh,004h                 ; repeat
	defb 090h,020h,070h,000h
	defb 0f5h                      ; mark
	defb 090h,070h,060h
	defb 0fbh,004h                 ; repeat
	defb 090h,020h,070h,000h
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 090h,090h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,00ah,02bh,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 090h,070h,060h
	defb 0fbh,004h                 ; repeat
	defb 090h,020h,070h,000h
	defb 0f5h                      ; mark
	defb 090h,070h,060h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,043h            ; pitch_env
	defb 0d2h                      ; octave
	defb 060h,060h,071h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 0b0h,0b0h
	defb 0d8h                      ; slide_off
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,00ah,02bh,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0b0h,090h,080h
	defb 0fbh,004h                 ; repeat
	defb 0b0h,040h,090h,020h
	defb 0f5h                      ; mark
	defb 0b0h,090h,080h
	defb 0fbh,004h                 ; repeat
	defb 0b0h,040h,090h,020h
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0b0h,0b0h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,00ah,02bh,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0b0h,090h,080h
	defb 0fbh,004h                 ; repeat
	defb 0b0h,040h,090h,020h
	defb 0f5h                      ; mark
	defb 0b0h,090h,080h
	defb 0fbh,002h                 ; repeat
	defb 0b0h,090h,0b0h,090h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 070h,060h,050h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0d8h                      ; slide_off
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,00ah,02bh,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 070h
	defb 0d2h                      ; octave
	defb 090h
	defb 0fbh,010h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0d8h                      ; slide_off
	defb 0f8h,054h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,00ah,02bh,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 090h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0fbh,010h                 ; repeat
	defb 0fdh                      ; jump
	defw song_79_loop_3
; A6D2h. Song 79h, SCC 3 stream.
song_79_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f4h,042h,042h,00dh       ; wave_seq
	defb 00dh
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 090h,090h
; A6E6h. Loop or jump target in song 79h.
song_79_loop_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f4h,042h,042h,04bh       ; wave_seq
	defb 04bh
	defb 0eah,00eh                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_79_phrase_2
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f4h,042h,042h,04bh       ; wave_seq
	defb 04bh
	defb 0eah,00eh                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_79_phrase_3
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f4h,042h,042h,04bh       ; wave_seq
	defb 04bh
	defb 0eah,00eh                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_79_phrase_4
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f4h,042h,042h,04bh       ; wave_seq
	defb 04bh
	defb 0eah,00eh                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_79_phrase_5
	defb 0fdh                      ; jump
	defw song_79_loop_4
; A739h. Song 79h, SCC 4 stream.
song_79_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,078h            ; pitch_env
	defb 0d1h                      ; octave
	defb 070h,070h
; A74Eh. Loop or jump target in song 79h.
song_79_loop_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,078h            ; pitch_env
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d2h                      ; octave
	defb 070h,060h,020h,04ch,070h,060h,020h,040h
	defb 0c0h,040h,0c0h,040h
	defb 0d1h                      ; octave
	defb 090h,040h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 070h,020h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 060h,010h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 070h,070h
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d2h                      ; octave
	defb 070h,060h,020h,04ch
	defb 0d1h                      ; octave
	defb 070h,060h,020h,040h,0c0h,040h,0c0h,040h
	defb 090h,070h,060h,041h,060h,070h,090h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,078h            ; pitch_env
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 090h,090h
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d2h                      ; octave
	defb 090h,080h,040h,06ch,090h,080h,040h,060h
	defb 0c0h,060h,0c0h,060h
	defb 0d1h                      ; octave
	defb 0b0h,060h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 090h,040h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 080h,030h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 090h,090h
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d1h                      ; octave
	defb 090h,080h,040h,06ch
	defb 0d2h                      ; octave
	defb 090h,080h,040h,060h,0c0h,060h,0c0h,060h
	defb 0b0h,090h,0c0h,080h,0c0h,070h,060h,050h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,078h            ; pitch_env
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h,0b0h
	defb 0d2h                      ; octave
	defb 001h,031h,060h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 007h
	defb 0eah,008h                 ; volume
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,0a0h,050h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 090h,040h
	defb 0d2h                      ; octave
	defb 090h
	defb 0eah,009h                 ; volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h,0b0h
	defb 0d2h                      ; octave
	defb 001h,031h,060h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 067h
	defb 0eah,008h                 ; volume
	defb 0a0h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d0h                      ; octave
	defb 010h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d1h                      ; octave
	defb 030h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,078h            ; pitch_env
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h,021h,051h,080h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 027h
	defb 0eah,008h                 ; volume
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,000h,0b0h,060h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0eah,009h                 ; volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h,021h,051h,080h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 087h,093h,0a3h
	defb 0fdh                      ; jump
	defw song_79_loop_5
; A899h. Song 79h, SCC 5 stream.
song_79_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,066h            ; pitch_env
	defb 0d1h                      ; octave
	defb 030h,030h
; A8B0h. Loop or jump target in song 79h.
song_79_loop_6:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,066h            ; pitch_env
	defb 0c0h
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 070h,060h,020h,04ch,070h,060h,020h,040h
	defb 0c0h,040h,0c0h,040h
	defb 0d1h                      ; octave
	defb 090h,040h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 070h,020h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 060h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 030h,030h
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0c0h
	defb 0d2h                      ; octave
	defb 070h,060h,020h,04ch
	defb 0d1h                      ; octave
	defb 070h,060h,020h,040h,0c0h,040h,0c0h,040h
	defb 090h,070h,060h,040h
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,03bh,0d2h       ; adsr
	defb 010h,020h,040h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,066h            ; pitch_env
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,03bh,005h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 050h,050h,0c0h
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 090h,080h,040h,06ch,090h,080h,040h,060h
	defb 0c0h,060h,0c0h,060h
	defb 0d1h                      ; octave
	defb 0b0h,060h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 090h,040h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 080h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,005h       ; adsr
	defb 050h,050h
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0c0h
	defb 0d1h                      ; octave
	defb 090h,080h,040h,06ch
	defb 0d2h                      ; octave
	defb 090h,080h,040h,060h,0c0h,060h,0c0h,060h
	defb 0b0h,090h,0c0h,080h,0c0h,070h,060h,050h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,078h            ; pitch_env
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h,0b0h
	defb 0d2h                      ; octave
	defb 001h,031h,060h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 007h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,0a0h,050h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 090h,040h
	defb 0d2h                      ; octave
	defb 090h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d3h                      ; octave
	defb 090h,0b0h
	defb 0d2h                      ; octave
	defb 001h,031h,060h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 067h,0a0h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d0h                      ; octave
	defb 010h
	defb 0d1h                      ; octave
	defb 010h
	defb 0d0h                      ; octave
	defb 030h
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0c0h
	defb 0eeh,081h                 ; detune
	defb 0f8h,002h                 ; wave
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,002h,078h            ; pitch_env
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h,021h,051h,080h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 027h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d1h                      ; octave
	defb 080h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 070h,000h,0b0h,060h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 010h,021h,051h,080h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 087h,093h,0a2h
	defb 0fdh                      ; jump
	defw song_79_loop_6
; AA02h. Phrase called (F9h) by song 79h. Ends with FAh (return).
song_79_phrase_1:
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0a0h,0a0h,070h,0a1h,0a0h,070h,0a0h
	defb 0fbh,003h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 072h,072h
	defb 0e9h,006h                 ; tempo
	defb 0a0h,070h,0a0h,0a0h,070h,0a0h,0a0h
	defb 0f5h                      ; mark
	defb 0a0h,0a0h,070h,0a1h,0a0h,070h,0a0h
	defb 0fbh,003h                 ; repeat
	defb 070h,070h,070h,070h,070h,070h,070h,070h
	defb 0fah                      ; return
; AA2Dh. Phrase called (F9h) by song 79h. Ends with FAh (return).
song_79_phrase_2:
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 041h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 031h,021h,001h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 021h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 030h,090h
	defb 0d5h                      ; octave
	defb 090h,090h
	defb 0d4h                      ; octave
	defb 070h
	defb 0d5h                      ; octave
	defb 070h,070h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 090h,090h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 021h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 041h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 031h,021h,001h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 001h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 021h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 030h,090h,070h,060h,041h
	defb 0d5h                      ; octave
	defb 060h,070h,090h
	defb 0fah                      ; return
; AA82h. Phrase called (F9h) by song 79h. Ends with FAh (return).
song_79_phrase_3:
	defb 0d4h                      ; octave
	defb 0b0h,0b0h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 021h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 021h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 061h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 051h,041h,021h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 021h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 041h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 050h,0b0h
	defb 0d5h                      ; octave
	defb 0b0h,0b0h
	defb 0d4h                      ; octave
	defb 090h
	defb 0d5h                      ; octave
	defb 090h,090h
	defb 0d4h                      ; octave
	defb 080h
	defb 0d5h                      ; octave
	defb 080h
	defb 0d4h                      ; octave
	defb 0b0h,0b0h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 021h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 041h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 061h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 051h,041h,021h,090h,080h,040h,060h,0c0h
	defb 060h,0c0h,060h,0b0h,090h,0c0h,080h,0c0h
	defb 070h,060h,050h
	defb 0fah                      ; return
; AAD6h. Phrase called (F9h) by song 79h. Ends with FAh (return).
song_79_phrase_4:
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 090h
	defb 0d5h                      ; octave
	defb 090h,0b0h
	defb 0d4h                      ; octave
	defb 001h,031h,060h
	defb 0fbh,003h                 ; repeat
	defb 090h,040h,070h,020h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 060h,010h
	defb 0d5h                      ; octave
	defb 060h
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 090h
	defb 0d5h                      ; octave
	defb 090h,0b0h
	defb 0d4h                      ; octave
	defb 001h,031h,060h
	defb 0fbh,003h                 ; repeat
	defb 040h
	defb 0d5h                      ; octave
	defb 040h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 070h
	defb 0d5h                      ; octave
	defb 070h
	defb 0d4h                      ; octave
	defb 090h
	defb 0d5h                      ; octave
	defb 090h
	defb 0fah                      ; return
; AB09h. Phrase called (F9h) by song 79h. Ends with FAh (return).
song_79_phrase_5:
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 010h,021h,051h,080h
	defb 0fbh,003h                 ; repeat
	defb 0b0h,060h,090h,040h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 080h,030h
	defb 0d5h                      ; octave
	defb 080h
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 010h,021h,051h,080h
	defb 0fbh,003h                 ; repeat
	defb 060h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 080h
	defb 0d5h                      ; octave
	defb 080h
	defb 0d4h                      ; octave
	defb 090h
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 0b0h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0fah                      ; return
; AB3Ch. Song 7Bh, PSG A stream.
song_7b_psg_a:
	defb 0feh,004h                 ; mode
	defb 0d1h                      ; octave
	defb 0e9h,006h                 ; tempo
	defb 0f5h                      ; mark
	defb 060h,060h,070h,070h,080h,080h,091h,060h
	defb 060h,070h,070h,080h,080h,091h
	defb 0fbh,00dh                 ; repeat
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 061h,0b1h,0a1h
	defb 0fbh,00ah                 ; repeat
	defb 061h
	defb 0d0h                      ; octave
	defb 0b1h
	defb 0d0h                      ; octave
	defb 0e9h,006h                 ; tempo
	defb 0f5h                      ; mark
	defb 061h,0b1h,0a1h
	defb 0fbh,008h                 ; repeat
	defb 0d1h                      ; octave
	defb 060h,060h,060h,060h,070h,070h,070h,070h
	defb 080h,080h,080h,080h,090h,090h,090h,090h
	defb 0d0h                      ; octave
	defb 0e9h,006h                 ; tempo
	defb 003h,0b0h,0a0h,0a0h,0a0h,0b9h
	defb 0d1h                      ; octave
	defb 000h,000h,000h,000h,001h,001h,000h,001h
	defb 000h,001h
	defb 0d0h                      ; octave
	defb 003h,0b0h,0a0h,0a0h,0a0h,0b9h
	defb 0d1h                      ; octave
	defb 000h,000h,000h,000h,001h,001h,000h,000h
	defb 000h,000h,000h,000h
	defb 0d1h                      ; octave
	defb 0e9h,006h                 ; tempo
	defb 0f5h                      ; mark
	defb 090h,060h,070h,080h,091h,080h,080h,091h
	defb 060h,070h,080h,090h,090h,090h
	defb 0fbh,008h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7b_psg_a
; ABB7h. Song 7Bh, PSG B stream.
song_7b_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,027h,0b1h       ; adsr
	defb 0d9h,0d6h,020h,002h       ; glide
	defb 0f0h,007h,055h            ; pitch_env
	defb 0d4h                      ; octave
	defb 071h,081h,0c3h,05bh,073h,083h,0a5h,081h
	defb 071h,051h,071h,051h,031h
	defb 0e9h,00ch                 ; tempo
	defb 02ch
	defb 0e9h,006h                 ; tempo
	defb 007h
	defb 0d5h                      ; octave
	defb 0bbh
	defb 0d4h                      ; octave
	defb 003h,02fh,037h,0b7h
	defb 0d3h                      ; octave
	defb 027h,03bh,0c2h,000h
	defb 0d4h                      ; octave
	defb 0e9h,00ch                 ; tempo
	defb 089h
	defb 0e9h,006h                 ; tempo
	defb 073h,061h,091h,0c1h
	defb 0d3h                      ; octave
	defb 001h,021h,031h,061h,091h
	defb 0d2h                      ; octave
	defb 031h,021h
	defb 0d3h                      ; octave
	defb 067h,093h
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,019h,02ah,002h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 0f5h                      ; mark
	defb 0a5h,0a5h,0a5h,095h,095h,095h,075h,075h
	defb 055h,055h,053h
	defb 0fbh,002h                 ; repeat
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,009h,027h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,003h            ; slide_up
	defb 0f0h,007h,03fh            ; pitch_env
	defb 0d4h                      ; octave
	defb 05fh,05fh
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,017h,003h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f0h,007h,004h            ; pitch_env
	defb 0d4h                      ; octave
	defb 070h,070h,070h,070h,071h,070h,070h,071h
	defb 070h,070h,070h,070h,070h,070h,080h,080h
	defb 080h,080h,081h,080h,080h
	defb 0d3h                      ; octave
	defb 031h,030h,030h,030h,030h,030h,030h,020h
	defb 020h,020h,020h,021h,020h,020h,021h,020h
	defb 020h,020h,020h,020h,020h,030h,030h,030h
	defb 030h,031h,030h,030h
	defb 0d4h                      ; octave
	defb 0b1h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,009h,027h,051h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f0h,005h,072h            ; pitch_env
	defb 0d5h                      ; octave
	defb 073h,083h
	defb 0d4h                      ; octave
	defb 033h,023h,053h,073h,033h
	defb 0d3h                      ; octave
	defb 003h
	defb 0d4h                      ; octave
	defb 0b3h,073h
	defb 0d3h                      ; octave
	defb 033h,023h
	defb 0e9h,001h                 ; tempo
	defb 0bfh,05fh,03fh,02fh,08fh,07fh
	defb 0d8h                      ; slide_off
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_7b_psg_b
; ACA2h. Song 7Bh, SCC 2 stream.
song_7b_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0d6h,005h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 080h,070h,080h,070h,050h,030h,050h,030h
	defb 0fbh,016h                 ; repeat
	defb 0f5h                      ; mark
	defb 0b0h,080h,0b0h,080h,070h,050h,070h,050h
	defb 0b0h,080h,0b0h,080h,070h,050h,070h,050h
	defb 0fbh,002h                 ; repeat
	defb 0f1h,014h,002h,001h,007h  ; wave_morph
	defb 0e9h,006h                 ; tempo
	defb 0f0h,007h,03fh            ; pitch_env
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,037h,0b1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,005h,072h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 08fh,02fh,03fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0fbh,002h                 ; repeat
	defb 0f1h,00ah,025h,001h,005h  ; wave_morph
	defb 0e9h,006h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,037h,0b1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,033h            ; pitch_env
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 009h
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,01ah,037h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 050h,050h,050h,050h,051h,051h,050h,051h
	defb 050h,051h
	defb 0f1h,00ah,025h,001h,005h  ; wave_morph
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,037h,0b1h       ; adsr
	defb 0d4h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 053h
	defb 0d2h                      ; octave
	defb 029h
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,01ah,037h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 070h,070h,070h,070h,071h,071h,070h,070h
	defb 070h,070h,070h,070h
	defb 0d8h                      ; slide_off
	defb 0f1h,002h,026h,001h,010h  ; wave_morph
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,0b1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,065h            ; pitch_env
	defb 0d3h                      ; octave
	defb 07fh,087h
	defb 0d2h                      ; octave
	defb 037h,02fh,037h
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d8h                      ; slide_off
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,037h,003h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 070h,080h,070h,050h,070h,050h,071h,070h
	defb 080h,0b0h,080h,070h,050h,071h
	defb 0fbh,004h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0fdh                      ; jump
	defw song_7b_scc_2
; AD89h. Song 7Bh, SCC 3 stream.
song_7b_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,01dh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,05bh,0f1h       ; adsr
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,021h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 070h,07eh
	defb 0fbh,006h                 ; repeat
	defb 070h,076h
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 0b0h,080h,070h,050h,020h
	defb 0fbh,008h                 ; repeat
	defb 0d8h                      ; slide_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 0b0h,080h,070h,050h,020h
	defb 0fbh,004h                 ; repeat
	defb 0d1h                      ; octave
	defb 030h,050h,030h,020h,030h,020h,000h,020h
	defb 000h,020h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h,080h,070h
	defb 0d3h                      ; octave
	defb 070h,0b0h
	defb 0d2h                      ; octave
	defb 020h,050h,070h,0b0h
	defb 0d1h                      ; octave
	defb 070h
	defb 0d8h                      ; slide_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0f0h,007h,021h            ; pitch_env
	defb 0ebh,009h,037h,041h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 053h
	defb 0eah,008h                 ; volume
	defb 0d3h                      ; octave
	defb 050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,020h,030h,050h,070h
	defb 0eeh,002h                 ; detune
	defb 080h
	defb 0efh                      ; detune_off
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h,023h
	defb 0eah,00bh                 ; volume
	defb 0ebh,01ah,037h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 020h,020h,021h,021h,020h,021h,020h,021h
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 053h
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,020h,030h,050h,070h
	defb 0eeh,002h                 ; detune
	defb 080h
	defb 0efh                      ; detune_off
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h,023h
	defb 0ebh,01ah,037h,002h       ; adsr
	defb 0eah,00bh                 ; volume
	defb 0d2h                      ; octave
	defb 020h,020h,021h,021h,020h,020h,020h,020h
	defb 020h,020h
	defb 0d8h                      ; slide_off
	defb 0f2h,001h                 ; morph_scc3
	defb 0e9h,006h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,0b1h       ; adsr
	defb 0d6h,010h,005h            ; slide_up
	defb 0f0h,007h,03ah            ; pitch_env
	defb 0d5h                      ; octave
	defb 07fh,087h
	defb 0d4h                      ; octave
	defb 037h,02fh,037h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d8h                      ; slide_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,01ah,037h,051h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f0h,005h,072h            ; pitch_env
	defb 0d4h                      ; octave
	defb 073h,083h
	defb 0d3h                      ; octave
	defb 033h,023h,053h,073h,033h
	defb 0d2h                      ; octave
	defb 003h
	defb 0d3h                      ; octave
	defb 0b3h,073h
	defb 0d2h                      ; octave
	defb 033h,023h
	defb 0e9h,001h                 ; tempo
	defb 0bfh,05fh,03fh,02fh,08fh,07fh
	defb 0d8h                      ; slide_off
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_7b_scc_3
; AEB3h. Song 7Bh, SCC 4 stream.
song_7b_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,037h,0c1h       ; adsr
	defb 0d9h,0d6h,010h,001h       ; glide
	defb 0f0h,007h,053h            ; pitch_env
	defb 0d2h                      ; octave
	defb 071h,081h,0c3h,05bh,073h,083h,0a5h,081h
	defb 071h,051h,071h,051h,031h
	defb 0e9h,00ch                 ; tempo
	defb 02ch
	defb 0e9h,006h                 ; tempo
	defb 007h
	defb 0d3h                      ; octave
	defb 0bbh
	defb 0d2h                      ; octave
	defb 003h,02fh,037h,0b7h
	defb 0d1h                      ; octave
	defb 027h,03bh,0c2h,000h
	defb 0d2h                      ; octave
	defb 0e9h,00ch                 ; tempo
	defb 089h
	defb 0e9h,006h                 ; tempo
	defb 073h,061h,091h,0c1h
	defb 0d1h                      ; octave
	defb 001h,021h,031h,061h,091h
	defb 0d0h                      ; octave
	defb 031h,021h
	defb 0d1h                      ; octave
	defb 067h,093h
; AEFCh. Loop or jump target in song 7Bh.
song_7b_loop_1:
	defb 0e9h,006h                 ; tempo
	defb 0f5h                      ; mark
	defb 0eah,00bh                 ; volume
	defb 0ebh,01ah,037h,002h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,005h,072h            ; pitch_env
	defb 0d1h                      ; octave
	defb 071h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d4h                      ; octave
	defb 081h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 071h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d4h                      ; octave
	defb 071h
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 051h
	defb 0d3h                      ; octave
	defb 021h
	defb 0d4h                      ; octave
	defb 071h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 051h
	defb 0d4h                      ; octave
	defb 061h,091h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 061h,091h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d4h                      ; octave
	defb 061h,091h
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 021h
	defb 0d4h                      ; octave
	defb 0b1h,051h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 021h
	defb 0d4h                      ; octave
	defb 0b1h
	defb 0d8h                      ; slide_off
	defb 0fch,002h                 ; loop_to
	defw song_7b_loop_1
	defb 0e9h,006h                 ; tempo
	defb 0f0h,007h,031h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,037h,041h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 080h,070h,080h,0a0h,085h,081h,081h,081h
	defb 0a0h,080h,0a0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a1h
	defb 0ebh,01ah,037h,003h       ; adsr
	defb 0d3h                      ; octave
	defb 0a1h,0a1h,0a0h,0a1h,0a0h,0a1h
	defb 0ebh,00ah,037h,041h       ; adsr
	defb 0d2h                      ; octave
	defb 080h,070h,080h,0a0h,085h,081h,081h,081h
	defb 0b0h,080h,0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 071h
	defb 0ebh,01ah,037h,003h       ; adsr
	defb 0d3h                      ; octave
	defb 0b1h,0b1h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h
	defb 0d8h                      ; slide_off
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,009h,037h,003h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 070h,080h,070h,050h,070h,050h,071h,070h
	defb 080h,0b0h,080h,070h,050h,071h
	defb 0fbh,004h                 ; repeat
	defb 0d8h                      ; slide_off
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,0b1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,072h            ; pitch_env
	defb 0dbh,003h                 ; min_volume
	defb 0d2h                      ; octave
	defb 07fh
	defb 0f0h,007h,003h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 07fh
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0fdh                      ; jump
	defw song_7b_scc_4
; AFCBh. Song 7Bh, SCC 5 stream.
song_7b_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,009h,037h,0b1h       ; adsr
	defb 0d9h,0d6h,020h,002h       ; glide
	defb 0f0h,007h,055h            ; pitch_env
	defb 0d4h                      ; octave
	defb 071h,081h,0c3h,05bh,073h,083h,0a5h,081h
	defb 071h,051h,071h,051h,031h
	defb 0e9h,00ch                 ; tempo
	defb 02ch
	defb 0e9h,006h                 ; tempo
	defb 007h
	defb 0d5h                      ; octave
	defb 0bbh
	defb 0d4h                      ; octave
	defb 003h,02fh,037h,0b7h
	defb 0d3h                      ; octave
	defb 027h,03bh,0c2h,000h
	defb 0d4h                      ; octave
	defb 0e9h,00ch                 ; tempo
	defb 089h
	defb 0e9h,006h                 ; tempo
	defb 073h,061h,091h,0c1h
	defb 0d3h                      ; octave
	defb 001h,021h,031h,061h,091h
	defb 0d2h                      ; octave
	defb 031h,021h
	defb 0d3h                      ; octave
	defb 067h,093h
; B012h. Loop or jump target in song 7Bh.
song_7b_loop_2:
	defb 0e9h,006h                 ; tempo
	defb 0f5h                      ; mark
	defb 0eah,00bh                 ; volume
	defb 0ebh,01ah,037h,002h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,005h,072h            ; pitch_env
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 021h
	defb 0d3h                      ; octave
	defb 081h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 021h
	defb 0d3h                      ; octave
	defb 071h
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 021h
	defb 0d3h                      ; octave
	defb 071h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 001h
	defb 0d3h                      ; octave
	defb 061h,091h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d3h                      ; octave
	defb 061h,091h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d3h                      ; octave
	defb 061h,091h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 081h
	defb 0d3h                      ; octave
	defb 0b1h,051h
	defb 0fbh,002h                 ; repeat
	defb 0d2h                      ; octave
	defb 081h
	defb 0d3h                      ; octave
	defb 0b1h
	defb 0d8h                      ; slide_off
	defb 0fch,002h                 ; loop_to
	defw song_7b_loop_2
	defb 0e9h,006h                 ; tempo
	defb 0f0h,007h,031h            ; pitch_env
	defb 0eeh,082h                 ; detune
	defb 0c1h
	defb 0eah,005h                 ; volume
	defb 0dbh,002h                 ; min_volume
	defb 0ebh,017h,027h,041h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 080h,070h,080h,0a0h,085h,081h,081h,081h
	defb 0a0h,080h,0a0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0dch                      ; min_volume_off
	defb 0efh                      ; detune_off
	defb 0eah,00ch                 ; volume
	defb 0ebh,01ah,037h,002h       ; adsr
	defb 0d5h                      ; octave
	defb 0a1h,0a1h,0a0h,0a1h,0a0h,0a1h
	defb 0eah,005h                 ; volume
	defb 0dbh,002h                 ; min_volume
	defb 0eeh,082h                 ; detune
	defb 0ebh,017h,027h,041h       ; adsr
	defb 0c1h
	defb 0d2h                      ; octave
	defb 080h,070h,080h,0a0h,083h,0c1h,081h,081h
	defb 081h,0b0h,080h,0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0dch                      ; min_volume_off
	defb 0efh                      ; detune_off
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,037h,002h       ; adsr
	defb 0d5h                      ; octave
	defb 0b1h,0b1h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h
	defb 0d8h                      ; slide_off
	defb 0e9h,006h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,077h,003h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0f0h,007h,004h            ; pitch_env
	defb 0d4h                      ; octave
	defb 070h,070h,070h,070h,071h,070h,070h,071h
	defb 070h,070h,070h,070h,070h,070h,080h,080h
	defb 080h,080h,081h,080h,080h
	defb 0d3h                      ; octave
	defb 031h,030h,030h,030h,030h,030h,030h,020h
	defb 020h,020h,020h,021h,020h,020h,021h,020h
	defb 020h,020h,020h,020h,020h,030h,030h,030h
	defb 030h,031h,030h,030h
	defb 0d4h                      ; octave
	defb 0b1h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0c0h
	defb 0eah,007h                 ; volume
	defb 0ebh,007h,017h,0b1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,072h            ; pitch_env
	defb 0dbh,003h                 ; min_volume
	defb 0d2h                      ; octave
	defb 07eh
	defb 0e9h,006h                 ; tempo
	defb 0efh                      ; detune_off
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0d5h                      ; octave
	defb 0b3h,073h
	defb 0d4h                      ; octave
	defb 033h,023h
	defb 0e9h,001h                 ; tempo
	defb 0bfh,05fh,03fh,02fh,08fh,07fh
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0fdh                      ; jump
	defw song_7b_scc_5
; B130h. Song 82h, PSG A stream.
song_82_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,004h                 ; tempo
	defb 0d1h                      ; octave
	defb 097h
	defb 0f5h                      ; mark
	defb 060h,060h,060h,060h,060h,060h,060h,060h
	defb 070h,070h,070h,070h,070h,070h,070h,070h
	defb 083h,063h
	defb 0fbh,006h                 ; repeat
	defb 0e9h,009h                 ; tempo
	defb 073h,083h,083h
	defb 0e9h,004h                 ; tempo
	defb 0f5h                      ; mark
	defb 060h
	defb 0fbh,019h                 ; repeat
	defb 06fh
	defb 0ffh                      ; end
; B158h. Song 82h, PSG B stream.
song_82_psg_b:
	defb 0ffh                      ; end
; B159h. Song 82h, SCC 2 stream.
song_82_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0d6h,030h,001h            ; slide_up
	defb 0e9h,008h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,027h,091h       ; adsr
	defb 0d4h                      ; octave
	defb 0b3h,077h,093h
	defb 0d3h                      ; octave
	defb 007h
	defb 0d4h                      ; octave
	defb 0b3h,097h,073h,067h,023h,077h,063h,047h
	defb 023h,003h
	defb 0e9h,009h                 ; tempo
	defb 003h
	defb 0d5h                      ; octave
	defb 093h,07fh
	defb 0ffh                      ; end
; B181h. Song 82h, SCC 3 stream.
song_82_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d6h,004h,002h            ; slide_up
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,016h,091h       ; adsr
	defb 0d3h                      ; octave
	defb 073h
	defb 0d2h                      ; octave
	defb 027h,023h,005h,021h,023h,045h,041h,041h
	defb 021h,023h
	defb 0d3h                      ; octave
	defb 093h,073h
	defb 0d2h                      ; octave
	defb 027h,023h,025h,021h,023h,043h
	defb 0e9h,009h                 ; tempo
	defb 0d3h                      ; octave
	defb 093h
	defb 0d2h                      ; octave
	defb 023h,02fh
	defb 0ffh                      ; end
; B1B2h. Song 82h, SCC 4 stream.
song_82_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d6h,004h,002h            ; slide_up
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,016h,091h       ; adsr
	defb 0d2h                      ; octave
	defb 023h,077h,063h,045h,061h,073h,095h,0b1h
	defb 091h,071h,063h,023h,023h,0b7h,093h,075h
	defb 061h,073h,093h
	defb 0e9h,009h                 ; tempo
	defb 043h,063h,07fh
	defb 0ffh                      ; end
; B1DEh. Song 82h, SCC 5 stream.
song_82_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0c1h
	defb 0e9h,008h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d6h,004h,002h            ; slide_up
	defb 0eah,004h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,013h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 023h,077h,063h,045h,061h,073h,095h,0b1h
	defb 091h,071h,063h,023h,023h,0b7h,093h,075h
	defb 061h,073h,093h
	defb 0e9h,009h                 ; tempo
	defb 043h,063h,07ch
	defb 0ffh                      ; end
; B20Fh. Song A0h, PSG A stream.
song_a0_psg_a:
	defb 0feh,004h                 ; mode
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 0e9h,004h                 ; tempo
	defb 060h
	defb 0e9h,003h                 ; tempo
	defb 060h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e9h,004h                 ; tempo
	defb 070h
	defb 0e9h,003h                 ; tempo
	defb 070h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e9h,004h                 ; tempo
	defb 080h
	defb 0e9h,003h                 ; tempo
	defb 080h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e9h,004h                 ; tempo
	defb 090h
	defb 0e9h,003h                 ; tempo
	defb 090h
	defb 0fbh,002h                 ; repeat
; B236h. Loop or jump target in song A0h.
song_a0_loop_1:
	defb 0e9h,00eh                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0a3h
	defb 0fbh,014h                 ; repeat
	defb 0a0h,0b2h,0a3h
	defb 0f5h                      ; mark
	defb 0a3h
	defb 0fbh,006h                 ; repeat
	defb 0d1h                      ; octave
	defb 060h,060h,060h,060h,070h,070h,070h,070h
	defb 080h,080h,080h,080h,090h,090h,090h,090h
	defb 0f5h                      ; mark
	defb 0e9h,00eh                 ; tempo
	defb 0d0h                      ; octave
	defb 0a3h,0a3h,0a0h,0a2h
	defb 0d1h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 098h,089h,078h,068h,069h,068h
	defb 0fbh,003h                 ; repeat
	defb 0e9h,00eh                 ; tempo
	defb 0d0h                      ; octave
	defb 0a3h,0a3h,0a0h,0a2h
	defb 0d1h                      ; octave
	defb 060h,060h,060h,060h
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 0a3h,0a3h,0a0h,0a2h
	defb 0d1h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 098h,089h,078h,068h,069h,068h
	defb 0fbh,003h                 ; repeat
	defb 0e9h,00eh                 ; tempo
	defb 0d0h                      ; octave
	defb 0a3h,0a3h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 060h,060h,060h,060h,070h,070h,070h,070h
	defb 080h,080h,080h,080h,090h,090h,090h,090h
	defb 0e9h,00eh                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0b3h,072h,0a0h,0a3h,073h
	defb 0fbh,003h                 ; repeat
	defb 0b0h,0a2h,0b0h,0a2h,0b0h,0a0h,000h,0a0h
	defb 070h,070h,070h,070h
	defb 0f5h                      ; mark
	defb 0b3h,072h,0a0h,0a3h,073h
	defb 0fbh,003h                 ; repeat
	defb 0b3h,072h,0a0h,0a0h,0a1h,0a0h,070h,070h
	defb 000h,0a0h
	defb 0fdh                      ; jump
	defw song_a0_loop_1
; B2CBh. Song A0h, PSG B stream.
song_a0_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c3h
; B2D0h. Loop or jump target in song A0h.
song_a0_loop_2:
	defb 0e9h,00eh                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0ech                      ; adsr_off
	defb 0eah,005h                 ; volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,00fh,032h            ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_1
	defb 0b5h,075h
	defb 0e9h,00eh                 ; tempo
	defb 0c1h
	defb 0eeh,082h                 ; detune
	defb 0d6h,010h,001h            ; slide_up
	defb 0eah,006h                 ; volume
	defb 0d3h                      ; octave
	defb 09fh,09fh,09fh,077h,053h,071h
	defb 0efh                      ; detune_off
	defb 0e9h,00eh                 ; tempo
	defb 0c0h
	defb 0eeh,001h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,016h,0f1h       ; adsr
	defb 0d6h,020h,001h            ; slide_up
	defb 0f0h,00fh,041h            ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_2
	defb 0f9h                      ; call
	defw song_a0_phrase_3
	defb 0d1h                      ; octave
	defb 000h,020h
	defb 0eah,008h                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,016h,0f1h       ; adsr
	defb 0f9h                      ; call
	defw song_a0_phrase_2
	defb 0f9h                      ; call
	defw song_a0_phrase_3
	defb 0e9h,007h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0ech                      ; adsr_off
	defb 0c1h
	defb 0eah,005h                 ; volume
	defb 0ebh,008h,017h,071h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f9h                      ; call
	defw song_a0_phrase_4
	defb 0f9h                      ; call
	defw song_a0_phrase_5
	defb 090h,0b0h
	defb 0f9h                      ; call
	defw song_a0_phrase_4
	defb 0f9h                      ; call
	defw song_a0_phrase_5
	defb 0efh                      ; detune_off
	defb 0fdh                      ; jump
	defw song_a0_loop_2
; B340h. Song A0h, PSG C stream.
song_a0_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c3h
; B345h. Loop or jump target in song A0h.
song_a0_loop_3:
	defb 0e9h,00eh                 ; tempo
	defb 0eeh,001h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0ebh,007h,013h,041h       ; adsr
	defb 0c0h
	defb 0f9h                      ; call
	defw song_a0_phrase_6
	defb 0b0h
	defb 0f9h                      ; call
	defw song_a0_phrase_6
	defb 0efh                      ; detune_off
	defb 0e9h,00eh                 ; tempo
	defb 0eeh,001h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,013h,041h       ; adsr
	defb 0c0h
	defb 0f9h                      ; call
	defw song_a0_phrase_6
	defb 0b0h
	defb 0f9h                      ; call
	defw song_a0_phrase_6
	defb 0efh                      ; detune_off
	defb 0e9h,00eh                 ; tempo
	defb 0f0h,00fh,022h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,01bh,0a1h       ; adsr
	defb 0d8h                      ; slide_off
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 093h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 0b3h
	defb 0fbh,004h                 ; repeat
	defb 0d2h                      ; octave
	defb 003h,003h,000h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 005h
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 093h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 0b3h
	defb 0fbh,008h                 ; repeat
	defb 0f0h,000h                 ; pitch_env
	defb 0fdh                      ; jump
	defw song_a0_loop_3
; B396h. Song A0h, SCC 1 stream.
song_a0_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,00bh,037h,0f1h       ; adsr
	defb 0d7h,010h,030h            ; slide_down
	defb 0d5h                      ; octave
	defb 093h
	defb 0d8h                      ; slide_off
; B3A8h. Loop or jump target in song A0h.
song_a0_loop_4:
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0edh,01bh                 ; adsr_attack
	defb 0ebh,089h,02bh,041h       ; adsr
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 093h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 053h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 023h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 073h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 093h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 053h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 023h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 073h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0edh,01bh                 ; adsr_attack
	defb 0ebh,089h,02bh,031h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 093h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 053h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 023h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 073h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 093h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 053h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 023h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 073h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,02bh,081h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 026h
	defb 0d5h                      ; octave
	defb 090h,093h
	defb 0e9h,002h                 ; tempo
	defb 098h,0b9h
	defb 0d4h                      ; octave
	defb 008h
	defb 0e9h,00eh                 ; tempo
	defb 0d5h                      ; octave
	defb 096h,040h
	defb 0d4h                      ; octave
	defb 043h
	defb 0e9h,002h                 ; tempo
	defb 008h,029h,048h
	defb 0e9h,00eh                 ; tempo
	defb 0d5h                      ; octave
	defb 076h,070h,0b3h
	defb 0d4h                      ; octave
	defb 023h
	defb 0d5h                      ; octave
	defb 090h,092h,0b0h,0b2h
	defb 0d4h                      ; octave
	defb 000h,002h,040h,042h,026h
	defb 0d5h                      ; octave
	defb 090h,093h
	defb 0e9h,002h                 ; tempo
	defb 098h,0b9h
	defb 0d4h                      ; octave
	defb 008h
	defb 0e9h,00eh                 ; tempo
	defb 0d5h                      ; octave
	defb 096h,040h
	defb 0d4h                      ; octave
	defb 043h
	defb 0e9h,002h                 ; tempo
	defb 008h,029h,048h
	defb 0e9h,00eh                 ; tempo
	defb 0d5h                      ; octave
	defb 076h
	defb 0d4h                      ; octave
	defb 020h
	defb 0d5h                      ; octave
	defb 053h,073h,047h,0b7h
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_a0_loop_4
; B45Eh. Song A0h, SCC 2 stream.
song_a0_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c3h
; B463h. Loop or jump target in song A0h.
song_a0_loop_5:
	defb 0f6h                      ; morph_off
	defb 0f8h,047h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_a0_phrase_6
	defb 0b0h
	defb 0f9h                      ; call
	defw song_a0_phrase_6
	defb 0b0h
	defb 0f8h,047h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0ebh,00ah,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f9h                      ; call
	defw song_a0_phrase_6
	defb 0b0h
	defb 0f9h                      ; call
	defw song_a0_phrase_6
	defb 0b0h
	defb 0f8h,054h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0ebh,008h,017h,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_4
	defb 0f9h                      ; call
	defw song_a0_phrase_5
	defb 090h,0b0h
	defb 0f9h                      ; call
	defw song_a0_phrase_4
	defb 0f9h                      ; call
	defw song_a0_phrase_5
	defb 090h,0b0h
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_a0_loop_5
; B4AFh. Song A0h, SCC 3 stream.
song_a0_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c3h
; B4B4h. Loop or jump target in song A0h.
song_a0_loop_6:
	defb 0f8h,047h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0c2h
	defb 0e9h,00eh                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0ebh,007h,013h,061h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,040h
	defb 0fbh,004h                 ; repeat
	defb 070h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,040h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,040h
	defb 0fbh,004h                 ; repeat
	defb 070h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,040h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 020h,050h
	defb 0fbh,004h                 ; repeat
	defb 070h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 020h,050h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 070h,0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0fbh,004h                 ; repeat
	defb 050h
	defb 0d2h                      ; octave
	defb 070h
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 020h
	defb 0f8h,002h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0f0h,00fh,023h            ; pitch_env
	defb 0efh                      ; detune_off
	defb 0eah,007h                 ; volume
	defb 0edh,044h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 09fh,09fh,09fh,077h,053h,073h
	defb 0f8h,002h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,052h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 0edh,043h                 ; adsr_attack
	defb 0ebh,087h,018h,0f1h       ; adsr
	defb 0d3h                      ; octave
	defb 047h
	defb 0eah,008h                 ; volume
	defb 0edh,036h                 ; adsr_attack
	defb 0ebh,087h,016h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 040h,020h,04dh,090h,070h
	defb 0f0h,00fh,051h            ; pitch_env
	defb 09dh
	defb 0f0h,00fh,072h            ; pitch_env
	defb 050h,040h,051h
	defb 0e9h,002h                 ; tempo
	defb 0d2h                      ; octave
	defb 028h,049h,058h
	defb 0e9h,00eh                 ; tempo
	defb 070h,050h,075h,057h
	defb 0fbh,002h                 ; repeat
	defb 0f8h,01dh                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0ebh,00ah,02ah,0b1h       ; adsr
	defb 0f0h,00fh,021h            ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 053h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 043h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 023h
	defb 0fbh,004h                 ; repeat
	defb 043h,043h
	defb 0f8h,007h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 040h,020h,045h
	defb 0f8h,01dh                 ; wave
	defb 0eah,009h                 ; volume
	defb 0f5h                      ; mark
	defb 053h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 043h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 023h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 043h
	defb 0fbh,004h                 ; repeat
	defb 0f0h,000h                 ; pitch_env
	defb 0dch                      ; min_volume_off
	defb 0f0h,000h                 ; pitch_env
	defb 0fdh                      ; jump
	defw song_a0_loop_6
; B593h. Song A0h, SCC 4 stream.
song_a0_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c3h
; B598h. Loop or jump target in song A0h.
song_a0_loop_7:
	defb 0f8h,002h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,016h,0d1h       ; adsr
	defb 0d6h,020h,001h            ; slide_up
	defb 0f0h,00fh,041h            ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_1
	defb 0b5h,073h,023h
	defb 0f9h                      ; call
	defw song_a0_phrase_1
	defb 0bdh
	defb 0f8h,002h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,016h,0d1h       ; adsr
	defb 0d6h,020h,001h            ; slide_up
	defb 0f0h,00fh,041h            ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_2
	defb 0f9h                      ; call
	defw song_a0_phrase_3
	defb 0d1h                      ; octave
	defb 000h,020h
	defb 0eah,009h                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,016h,0d1h       ; adsr
	defb 0f9h                      ; call
	defw song_a0_phrase_2
	defb 0f9h                      ; call
	defw song_a0_phrase_3
	defb 0d1h                      ; octave
	defb 000h,020h
	defb 0f8h,002h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,01bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00fh,063h            ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_7
	defb 0edh,074h                 ; adsr_attack
	defb 0eah,009h                 ; volume
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0f0h,00fh,033h            ; pitch_env
	defb 0b7h
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_a0_loop_7
; B602h. Song A0h, SCC 5 stream.
song_a0_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c3h
; B607h. Loop or jump target in song A0h.
song_a0_loop_8:
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0c3h
	defb 0eeh,081h                 ; detune
	defb 0e9h,00eh                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,013h,0f1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,012h            ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_1
	defb 0b5h,073h,023h
	defb 0f9h                      ; call
	defw song_a0_phrase_1
	defb 0bbh
	defb 0f8h,002h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,087h,016h,0f1h       ; adsr
	defb 0f0h,00fh,053h            ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_8
	defb 0e9h,00eh                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0eeh,081h                 ; detune
	defb 0b7h
	defb 0eah,008h                 ; volume
	defb 0eeh,083h                 ; detune
	defb 0e9h,007h                 ; tempo
	defb 0c1h
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0d3h                      ; octave
	defb 070h,090h,0b0h
	defb 0d2h                      ; octave
	defb 000h,020h,040h,050h,070h,020h,040h,050h
	defb 070h,090h,0b0h
	defb 0efh                      ; detune_off
	defb 0e9h,00eh                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,087h,016h,0f1h       ; adsr
	defb 0f9h                      ; call
	defw song_a0_phrase_8
	defb 0e9h,007h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0eeh,081h                 ; detune
	defb 0bfh
	defb 0eah,008h                 ; volume
	defb 0e9h,007h                 ; tempo
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h,070h
	defb 090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h
	defb 0efh                      ; detune_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,00fh,053h            ; pitch_env
	defb 0f9h                      ; call
	defw song_a0_phrase_7
	defb 0edh,073h                 ; adsr_attack
	defb 0eah,006h                 ; volume
	defb 0f0h,00fh,023h            ; pitch_env
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0b5h
	defb 0efh                      ; detune_off
	defb 0fdh                      ; jump
	defw song_a0_loop_8
; B6ADh. Phrase called (F9h) by song A0h. Ends with FAh (return).
song_a0_phrase_1:
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 00dh
	defb 0fbh,002h                 ; repeat
	defb 020h,000h,027h
	defb 0d2h                      ; octave
	defb 091h,0b1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0b0h,090h
	defb 0fah                      ; return
; B6C2h. Phrase called (F9h) by song A0h. Ends with FAh (return).
song_a0_phrase_2:
	defb 0e9h,00eh                 ; tempo
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 00dh
	defb 0fbh,002h                 ; repeat
	defb 020h,000h,029h
	defb 0fah                      ; return
; B6D1h. Phrase called (F9h) by song A0h. Ends with FAh (return).
song_a0_phrase_3:
	defb 0e9h,002h                 ; tempo
	defb 0d2h                      ; octave
	defb 0b8h
	defb 0d1h                      ; octave
	defb 009h,028h
	defb 0e9h,00eh                 ; tempo
	defb 0d2h                      ; octave
	defb 0b0h,090h,0b5h
	defb 0eah,006h                 ; volume
	defb 0edh,035h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0e9h,007h                 ; tempo
	defb 0d3h                      ; octave
	defb 070h,090h,0b0h
	defb 0d2h                      ; octave
	defb 000h,020h,040h,050h,070h,020h,040h,050h
	defb 070h,090h,0b0h
	defb 0fah                      ; return
; B6F9h. Phrase called (F9h) by song A0h. Ends with FAh (return).
song_a0_phrase_4:
	defb 0d2h                      ; octave
	defb 020h,040h,050h,070h,090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,040h
	defb 0eah,004h                 ; volume
	defb 0d2h                      ; octave
	defb 050h,070h,090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,040h,050h,070h
	defb 0eah,005h                 ; volume
	defb 0d2h                      ; octave
	defb 050h,070h,090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,040h,050h,070h
	defb 0eah,004h                 ; volume
	defb 0d2h                      ; octave
	defb 090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0fah                      ; return
; B74Ch. Phrase called (F9h) by song A0h. Ends with FAh (return).
song_a0_phrase_5:
	defb 0d2h                      ; octave
	defb 020h,040h,050h,070h,090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,040h
	defb 0eah,004h                 ; volume
	defb 0d2h                      ; octave
	defb 070h,090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,040h,050h,070h,090h
	defb 0eah,005h                 ; volume
	defb 0d2h                      ; octave
	defb 040h,050h,070h,090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,040h,050h
	defb 0eah,004h                 ; volume
	defb 0d2h                      ; octave
	defb 090h,0b0h
	defb 0d1h                      ; octave
	defb 000h,020h,040h,050h,070h,090h,0b0h
	defb 0d0h                      ; octave
	defb 000h,020h,040h,050h,070h
	defb 0fah                      ; return
; B79Dh. Phrase called (F9h) by song A0h. Ends with FAh (return).
song_a0_phrase_6:
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,040h
	defb 0fbh,004h                 ; repeat
	defb 070h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,040h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,040h
	defb 0fbh,004h                 ; repeat
	defb 070h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 000h,040h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 020h,050h
	defb 0fbh,004h                 ; repeat
	defb 070h
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 020h,050h
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 070h,0b0h
	defb 0d1h                      ; octave
	defb 020h
	defb 0fbh,004h                 ; repeat
	defb 050h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 0fah                      ; return
; B7D6h. Phrase called (F9h) by song A0h. Ends with FAh (return).
song_a0_phrase_7:
	defb 0d1h                      ; octave
	defb 02bh
	defb 0e9h,002h                 ; tempo
	defb 0d2h                      ; octave
	defb 098h,0b9h
	defb 0d1h                      ; octave
	defb 008h
	defb 0e9h,00eh                 ; tempo
	defb 04bh
	defb 0e9h,002h                 ; tempo
	defb 008h,029h,048h
	defb 0e9h,00eh                 ; tempo
	defb 07bh
	defb 0e9h,002h                 ; tempo
	defb 058h,049h,028h
	defb 0e9h,00eh                 ; tempo
	defb 040h,020h,04dh,02bh
	defb 0e9h,002h                 ; tempo
	defb 0d2h                      ; octave
	defb 098h,0b9h
	defb 0d1h                      ; octave
	defb 008h
	defb 0e9h,00eh                 ; tempo
	defb 04bh
	defb 0e9h,002h                 ; tempo
	defb 008h,029h,048h
	defb 0e9h,00eh                 ; tempo
	defb 077h,057h,040h,020h,045h
	defb 0fah                      ; return
; B80Ch. Phrase called (F9h) by song A0h. Ends with FAh (return).
song_a0_phrase_8:
	defb 0d3h                      ; octave
	defb 097h
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 001h
	defb 0e9h,002h                 ; tempo
	defb 0d3h                      ; octave
	defb 098h,0b9h
	defb 0d2h                      ; octave
	defb 008h
	defb 0d3h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 097h
	defb 0d2h                      ; octave
	defb 050h,040h,051h
	defb 0e9h,002h                 ; tempo
	defb 0d3h                      ; octave
	defb 098h,0b9h
	defb 0d2h                      ; octave
	defb 008h
	defb 0d3h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 097h
	defb 0d2h                      ; octave
	defb 020h,000h,021h
	defb 0e9h,002h                 ; tempo
	defb 0d3h                      ; octave
	defb 0b8h
	defb 0d2h                      ; octave
	defb 009h,028h
	defb 0fah                      ; return
; B83Ah. Song A5h, PSG A stream.
song_a5_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 071h,061h,061h,071h,081h
	defb 0e9h,004h                 ; tempo
	defb 091h,091h,091h
	defb 0d0h                      ; octave
	defb 0e9h,006h                 ; tempo
	defb 0b1h,011h
	defb 0d1h                      ; octave
	defb 0e9h,004h                 ; tempo
	defb 060h,060h,060h,070h,080h,090h
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b3h,073h,071h,011h,0b1h,011h
	defb 0e9h,004h                 ; tempo
	defb 0d1h                      ; octave
	defb 091h,091h,091h
	defb 0d0h                      ; octave
	defb 0e9h,006h                 ; tempo
	defb 0b1h,011h
	defb 0e9h,004h                 ; tempo
	defb 0d1h                      ; octave
	defb 060h,060h,060h,070h,080h,090h
	defb 0e9h,006h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b1h,011h,071h,011h,071h,071h
	defb 0e9h,004h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 070h
	defb 0fbh,012h                 ; repeat
	defb 0f5h                      ; mark
	defb 060h
	defb 0fbh,009h                 ; repeat
	defb 0f5h                      ; mark
	defb 060h
	defb 0fbh,007h                 ; repeat
	defb 063h
	defb 0ffh                      ; end
; B890h. Song A5h, PSG B stream.
song_a5_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,017h,081h       ; adsr
	defb 0d3h                      ; octave
	defb 007h,007h,003h,053h,073h
	defb 0d4h                      ; octave
	defb 0a7h,0a7h,0a3h
	defb 0d3h                      ; octave
	defb 033h,053h
	defb 0ebh,012h,022h,011h       ; adsr
	defb 0e9h,009h                 ; tempo
	defb 04fh
	defb 0ffh                      ; end
; B8AFh. Song A5h, PSG C stream.
song_a5_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,01ah,0f1h       ; adsr
	defb 0edh,024h                 ; adsr_attack
	defb 0f0h,00fh,072h            ; pitch_env
	defb 0d3h                      ; octave
	defb 05fh,0abh,08fh
	defb 0d2h                      ; octave
	defb 01bh
	defb 0edh,004h                 ; adsr_attack
	defb 0ebh,081h,012h,011h       ; adsr
	defb 0e9h,009h                 ; tempo
	defb 0d2h                      ; octave
	defb 08fh
	defb 0ffh                      ; end
; B8CFh. Song A5h, SCC 1 stream.
song_a5_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,011h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,027h,051h       ; adsr
	defb 0f0h,00fh,064h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0afh
	defb 0d2h                      ; octave
	defb 03bh,01fh,08bh
	defb 0e9h,009h                 ; tempo
	defb 0edh,026h                 ; adsr_attack
	defb 0ebh,081h,016h,051h       ; adsr
	defb 0f0h,00fh,073h            ; pitch_env
	defb 03fh
	defb 0ffh                      ; end
; B8F3h. Song A5h, SCC 2 stream.
song_a5_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,037h,003h       ; adsr
	defb 0f4h,04bh,04bh,04bh       ; wave_seq
	defb 023h
	defb 0d4h                      ; octave
	defb 007h,007h,003h,053h,073h
	defb 0d5h                      ; octave
	defb 0a7h,0a7h,0a3h
	defb 0d4h                      ; octave
	defb 033h,053h
	defb 0ebh,012h,022h,021h       ; adsr
	defb 0e9h,009h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f1h,009h,002h,001h,009h  ; wave_morph
	defb 0d4h                      ; octave
	defb 04fh
	defb 0ffh                      ; end
; B91Fh. Song A5h, SCC 3 stream.
song_a5_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,011h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eeh,081h                 ; detune
	defb 0eah,009h                 ; volume
	defb 0edh,026h                 ; adsr_attack
	defb 0ebh,087h,017h,091h       ; adsr
	defb 0f0h,00fh,064h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0afh
	defb 0d2h                      ; octave
	defb 03bh,01fh,08bh
	defb 0e9h,009h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,081h,016h,071h       ; adsr
	defb 0e9h,009h                 ; tempo
	defb 0f0h,00fh,072h            ; pitch_env
	defb 0d2h                      ; octave
	defb 03dh
	defb 0ffh                      ; end
; B94Bh. Song A5h, SCC 4 stream.
song_a5_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,02dh,001h       ; adsr
	defb 0d9h,0d7h,002h,001h       ; glide
	defb 0f0h,00fh,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 001h,021h,031h,001h,073h,001h,083h,001h
	defb 0a1h,031h,081h,071h,003h,031h
	defb 0d2h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 073h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 031h
	defb 0f8h,011h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0edh,0a3h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0e9h,009h                 ; tempo
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ffh                      ; end
; B990h. Song A5h, SCC 5 stream.
song_a5_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,054h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0c0h
	defb 0eeh,081h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0ebh,001h,01dh,001h       ; adsr
	defb 0f0h,00fh,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 001h,021h,031h,001h,073h,001h,083h,001h
	defb 0a1h,031h,081h,071h,003h,031h
	defb 0d2h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 073h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 081h
	defb 0d1h                      ; octave
	defb 031h
	defb 0d2h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 030h
	defb 0efh                      ; detune_off
	defb 0f8h,011h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0edh,0a2h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0d3h                      ; octave
	defb 08fh
	defb 0ffh                      ; end
; B9D5h. Song 8Dh, PSG A stream.
song_8d_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,008h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0ebh,007h,01bh,071h       ; adsr
	defb 0d4h                      ; octave
	defb 007h
	defb 0d5h                      ; octave
	defb 08fh
	defb 0d4h                      ; octave
	defb 040h,030h,020h
	defb 0e9h,008h                 ; tempo
	defb 01fh,0c0h
	defb 0ffh                      ; end
; B9EEh. Song 8Dh, PSG B stream.
song_8d_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eeh,00ah                 ; detune
	defb 0eah,004h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,043h            ; pitch_env
	defb 0d4h                      ; octave
	defb 007h
	defb 0eah,005h                 ; volume
	defb 0eeh,082h                 ; detune
	defb 0ebh,006h,024h,021h       ; adsr
	defb 0d2h                      ; octave
	defb 0b0h,080h,050h,020h,080h,050h,020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 050h,020h
	defb 0d3h                      ; octave
	defb 0b0h,080h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 0b0h,080h,050h,040h,030h,020h,001h,010h
	defb 030h,070h,0a0h
	defb 0d2h                      ; octave
	defb 010h,040h,070h,0a8h
	defb 0ffh                      ; end
; BA2Ch. Song 8Dh, PSG C stream.
song_8d_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0c3h
	defb 0eeh,00ah                 ; detune
	defb 0eah,004h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,043h            ; pitch_env
	defb 0d4h                      ; octave
	defb 007h
	defb 0eah,005h                 ; volume
	defb 0eeh,002h                 ; detune
	defb 0ebh,006h,024h,021h       ; adsr
	defb 0d2h                      ; octave
	defb 0b0h,080h,050h,020h,080h,050h,020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 050h,020h
	defb 0d3h                      ; octave
	defb 0b0h,080h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 0b0h,080h,050h,040h,030h,020h,001h,010h
	defb 030h,070h,0a0h
	defb 0d2h                      ; octave
	defb 010h,040h,070h,0a8h
	defb 0ffh                      ; end
; BA6Ah. Song 8Dh, SCC 1 stream.
song_8d_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0edh,01ch                 ; adsr_attack
	defb 0ebh,089h,02bh,071h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,043h            ; pitch_env
	defb 0d4h                      ; octave
	defb 007h
	defb 0d5h                      ; octave
	defb 08fh
	defb 0d4h                      ; octave
	defb 040h,030h,020h
	defb 0e9h,008h                 ; tempo
	defb 0edh,01ch                 ; adsr_attack
	defb 0ebh,089h,02bh,071h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 01fh,0c0h
	defb 0ffh                      ; end
; BA95h. Song 8Dh, SCC 2 stream.
song_8d_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,047h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,02ch                 ; adsr_attack
	defb 0ebh,089h,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,063h            ; pitch_env
	defb 0d0h                      ; octave
	defb 070h,030h,000h
	defb 0d1h                      ; octave
	defb 0b0h,070h,030h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0eah,00bh                 ; volume
	defb 0edh,02ch                 ; adsr_attack
	defb 0ebh,087h,017h,031h       ; adsr
	defb 081h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0dbh,004h                 ; min_volume
	defb 0d1h                      ; octave
	defb 059h
	defb 0dbh,002h                 ; min_volume
	defb 040h,030h,020h
	defb 0edh,02ch                 ; adsr_attack
	defb 0ebh,087h,027h,061h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0e9h,008h                 ; tempo
	defb 01fh,0c0h
	defb 0ffh                      ; end
; BADAh. Song 8Dh, SCC 3 stream.
song_8d_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0eeh,088h                 ; detune
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,01bh,071h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,043h            ; pitch_env
	defb 0d4h                      ; octave
	defb 007h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0efh                      ; detune_off
	defb 0dch                      ; min_volume_off
	defb 0f8h,047h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,00ah,03bh,021h       ; adsr
	defb 0d2h                      ; octave
	defb 0b0h,080h,050h,020h,080h,050h,020h
	defb 0d3h                      ; octave
	defb 0b0h
	defb 0d2h                      ; octave
	defb 050h,020h
	defb 0d3h                      ; octave
	defb 0b0h,080h
	defb 0d2h                      ; octave
	defb 020h
	defb 0d3h                      ; octave
	defb 0b0h,080h,050h,040h,030h,020h,001h,010h
	defb 030h,070h,0a0h
	defb 0d2h                      ; octave
	defb 010h,040h,070h
	defb 0f0h,00fh,022h            ; pitch_env
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,083h,037h,031h       ; adsr
	defb 0abh
	defb 0ffh                      ; end
; BB2Eh. Song 8Dh, SCC 4 stream.
song_8d_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,029h                 ; adsr_attack
	defb 0ebh,089h,02bh,021h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,062h            ; pitch_env
	defb 0d0h                      ; octave
	defb 030h,000h
	defb 0d1h                      ; octave
	defb 070h,060h,030h,000h
	defb 0d2h                      ; octave
	defb 070h,060h
	defb 0eah,00bh                 ; volume
	defb 0edh,01ch                 ; adsr_attack
	defb 0ebh,087h,017h,031h       ; adsr
	defb 051h,0b1h,081h
	defb 0dbh,004h                 ; min_volume
	defb 0d1h                      ; octave
	defb 029h
	defb 0dbh,002h                 ; min_volume
	defb 010h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0edh,02ch                 ; adsr_attack
	defb 0ebh,087h,027h,061h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0e9h,008h                 ; tempo
	defb 07fh,0c0h
	defb 0ffh                      ; end
; BB71h. Song 8Dh, SCC 5 stream.
song_8d_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0c2h
	defb 0eeh,081h                 ; detune
	defb 0eah,007h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,089h,01bh,021h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,053h            ; pitch_env
	defb 0d0h                      ; octave
	defb 070h,030h,000h
	defb 0d1h                      ; octave
	defb 0b0h,070h,030h,000h
	defb 0d2h                      ; octave
	defb 0b0h
	defb 0eah,006h                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,087h,017h,041h       ; adsr
	defb 081h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0d1h                      ; octave
	defb 059h,040h,030h,020h
	defb 0e9h,008h                 ; tempo
	defb 01dh,0c0h
	defb 0ffh                      ; end
; BBACh. Song 98h, PSG A stream.
song_98_psg_a:
	defb 0feh,002h                 ; mode
	defb 0e3h,005h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 040h,020h
	defb 0e4h,010h                 ; noise_period
	defb 020h,023h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 050h,020h
	defb 0e4h,010h                 ; noise_period
	defb 030h,023h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 060h,020h
	defb 0e4h,010h                 ; noise_period
	defb 040h,023h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 070h,020h
	defb 0e4h,010h                 ; noise_period
	defb 050h,023h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,020h
	defb 0e4h,010h                 ; noise_period
	defb 060h,023h
	defb 0fbh,004h                 ; repeat
	defb 0e3h,004h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,020h
	defb 0e4h,010h                 ; noise_period
	defb 060h,023h
	defb 0fbh,010h                 ; repeat
	defb 0e3h,003h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,020h
	defb 0e4h,010h                 ; noise_period
	defb 060h,023h
	defb 0fbh,044h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0e3h,002h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 090h,01fh
	defb 0e4h,010h                 ; noise_period
	defb 070h,022h
	defb 0fbh,080h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0e3h,002h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 090h,01fh
	defb 0e4h,010h                 ; noise_period
	defb 070h,022h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 090h,01eh
	defb 0e4h,010h                 ; noise_period
	defb 070h,021h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 090h,01dh
	defb 0e4h,010h                 ; noise_period
	defb 070h,020h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 090h,01ch
	defb 0e4h,010h                 ; noise_period
	defb 070h,01fh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 090h,01bh
	defb 0e4h,010h                 ; noise_period
	defb 070h,01eh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 090h,01ah
	defb 0e4h,010h                 ; noise_period
	defb 070h,01dh
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 090h,019h
	defb 0e4h,010h                 ; noise_period
	defb 070h,01ch
	defb 0fbh,0ffh                 ; repeat
; BC61h. Song 98h, PSG B stream.
song_98_psg_b:
	defb 0feh,002h                 ; mode
	defb 0e2h,00ah                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 000h,024h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 010h,024h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 020h,024h
	defb 0fbh,00ah                 ; repeat
	defb 0e2h,008h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 020h,024h
	defb 0fbh,010h                 ; repeat
	defb 0e2h,006h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 020h,024h
	defb 0fbh,044h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 050h,024h
	defb 0fbh,080h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0e2h,020h                 ; drum_fmt
	defb 030h,024h
	defb 0e2h,010h                 ; drum_fmt
	defb 040h,023h,040h,022h,050h,021h,050h,020h
	defb 050h,01fh,050h,01eh
	defb 0f5h                      ; mark
	defb 050h,01dh
	defb 0fbh,0ffh                 ; repeat
; BCA4h. Song 98h, PSG C stream.
song_98_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,00ah                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 000h,014h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 010h,014h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 020h,014h
	defb 0fbh,00ah                 ; repeat
	defb 0e2h,008h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 020h,014h
	defb 0fbh,010h                 ; repeat
	defb 0e2h,006h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 020h,014h
	defb 0fbh,044h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 040h,014h
	defb 0fbh,080h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0e2h,020h                 ; drum_fmt
	defb 030h,020h
	defb 0e2h,010h                 ; drum_fmt
	defb 040h,01fh,040h,01eh,050h,01dh,050h,01ch
	defb 050h,01bh,050h,01ah
	defb 0f5h                      ; mark
	defb 050h,019h
	defb 0fbh,0ffh                 ; repeat
; BCE7h. Song 98h, SCC 1 stream.
song_98_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,005h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 014h,020h,003h,023h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 024h,020h,013h,023h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 034h,020h,023h,023h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 044h,020h,033h,023h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 054h,020h,043h,023h
	defb 0fbh,004h                 ; repeat
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 054h,020h,043h,023h
	defb 0fbh,010h                 ; repeat
	defb 0f8h,04bh                 ; wave
	defb 0e2h,003h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 054h,020h,043h,023h
	defb 0fbh,011h                 ; repeat
	defb 0f5h                      ; mark
	defb 064h,020h,053h,023h
	defb 0fbh,011h                 ; repeat
	defb 0f5h                      ; mark
	defb 074h,020h,063h,023h
	defb 0fbh,011h                 ; repeat
	defb 0f5h                      ; mark
	defb 084h,020h,073h,023h
	defb 0fbh,011h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 094h,020h,083h,023h
	defb 0fbh,080h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 094h,020h,083h,023h
	defb 0fbh,0ffh                 ; repeat
; BD53h. Song 98h, SCC 2 stream.
song_98_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0e2h,00ah                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 005h,020h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 015h,020h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 025h,020h
	defb 0fbh,00ah                 ; repeat
	defb 0e2h,008h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 025h,020h
	defb 0fbh,010h                 ; repeat
	defb 0e2h,006h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 025h,020h
	defb 0fbh,044h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 095h,020h
	defb 0fbh,080h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 095h,020h
	defb 0fbh,0ffh                 ; repeat
; BD8Dh. Song 98h, SCC 3 stream.
song_98_scc_3:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,00ah                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 007h,020h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 017h,020h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 027h,020h
	defb 0fbh,00ah                 ; repeat
	defb 0e2h,008h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 027h,020h
	defb 0fbh,010h                 ; repeat
	defb 0e2h,006h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 027h,020h
	defb 0fbh,044h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 097h,020h
	defb 0fbh,080h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 097h,020h
	defb 0fbh,0ffh                 ; repeat
; BDC6h. Song 98h, SCC 4 stream.
song_98_scc_4:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,00ah                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 005h,010h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 015h,010h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 025h,010h
	defb 0fbh,00ah                 ; repeat
	defb 0e2h,008h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 025h,010h
	defb 0fbh,010h                 ; repeat
	defb 0e2h,006h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 025h,010h
	defb 0fbh,044h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 065h,010h
	defb 0fbh,080h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 065h,010h
	defb 0fbh,0ffh                 ; repeat
; BDFFh. Song 98h, SCC 5 stream.
song_98_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,00ah                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 007h,010h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 017h,010h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 027h,010h
	defb 0fbh,00ah                 ; repeat
	defb 0e2h,008h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 027h,010h
	defb 0fbh,010h                 ; repeat
	defb 0e2h,006h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 027h,010h
	defb 0fbh,044h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 067h,010h
	defb 0fbh,080h                 ; repeat
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 067h,010h
	defb 0fbh,0ffh                 ; repeat
; BE38h. Song 93h, PSG A stream.
song_93_psg_a:
	defb 0feh,002h                 ; mode
	defb 0f9h                      ; call
	defw song_93_phrase_2
	defb 0ffh                      ; end
; BE3Eh. Song 93h, PSG B stream.
song_93_psg_b:
	defb 0feh,002h                 ; mode
	defb 0f9h                      ; call
	defw song_93_phrase_1
	defb 0ffh                      ; end
; BE44h. Song 93h, PSG C stream.
song_93_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0a9h,000h,067h,010h,06ch,000h,064h,080h
	defb 057h,000h,058h,000h,049h,080h,03ah,080h
	defb 0ffh                      ; end
; BE59h. Song 93h, SCC 1 stream.
song_93_scc_1:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
; BE5Dh. Song 93h, SCC 2 stream.
song_93_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,000h,0c3h,010h,0a2h,000h,0a1h,080h
	defb 0a4h,000h,0a3h,000h,0a2h,080h,0a3h,080h
	defb 0a4h,000h,0a5h,000h,0a4h,000h,0a5h,080h
	defb 0a4h,000h,0a5h,080h,0a6h,000h,0a7h,080h
	defb 0a8h,000h,042h,000h,043h,010h,042h,000h
	defb 041h,080h,044h,000h,043h,000h,042h,080h
	defb 043h,080h,044h,000h,045h,000h,044h,000h
	defb 045h,080h,044h,000h,045h,080h,046h,000h
	defb 047h,080h,048h,000h,022h,000h,023h,010h
	defb 022h,000h,021h,080h,024h,000h,023h,000h
	defb 022h,080h,023h,080h,024h,000h,025h,000h
	defb 024h,000h,025h,080h,024h,000h,025h,080h
	defb 026h,000h,027h,080h,028h,000h,002h,000h
	defb 003h,010h,002h,000h,001h,080h,004h,000h
	defb 003h,000h,002h,080h,003h,080h,004h,000h
	defb 005h,000h,004h,000h,005h,080h,004h,000h
	defb 005h,080h,006h,000h,007h,080h,008h,000h
	defb 0ffh                      ; end
; BEECh. Song 93h, SCC 3 stream.
song_93_scc_3:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c9h,000h,087h,010h,08ch,000h,084h,080h
	defb 087h,000h,088h,000h,089h,080h,08ah,080h
	defb 0ffh                      ; end
; BF03h. Song 93h, SCC 4 stream.
song_93_scc_4:
	defb 0feh,002h                 ; mode
	defb 0f9h                      ; call
	defw song_93_phrase_2
	defb 0ffh                      ; end
; BF09h. Song 93h, SCC 5 stream.
song_93_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f9h                      ; call
	defw song_93_phrase_1
	defb 0ffh                      ; end
; BF0Fh. Phrase called (F9h) by song 93h. Ends with FAh (return).
song_93_phrase_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 005h
; BF15h. Phrase called (F9h) by song 93h and 1 other song(s). Ends with FAh (return).
song_93_phrase_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 0c3h,000h,086h,010h,08ah,000h,085h,080h
	defb 085h,000h,087h,000h,086h,080h,085h,080h
	defb 0fah                      ; return
; BF2Eh. Song 8Ah, PSG A stream.
song_8a_psg_a:
	defb 0feh,002h                 ; mode
	defb 0f8h,00dh                 ; wave
	defb 0e2h,010h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 050h,02dh
	defb 0fbh,0ffh                 ; repeat
; BF39h. Song 8Ah, PSG B stream.
song_8a_psg_b:
	defb 0feh,002h                 ; mode
	defb 0f8h,00dh                 ; wave
	defb 0e2h,010h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 050h,022h
	defb 0fbh,0ffh                 ; repeat
; BF44h. Song 8Ah, SCC 2 stream.
song_8a_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,005h                 ; wave
	defb 0f5h                      ; mark
	defb 0e2h,004h                 ; drum_fmt
	defb 051h,0deh
	defb 0e2h,001h                 ; drum_fmt
	defb 061h,0c0h,061h,0c1h
	defb 0fbh,0ffh                 ; repeat
; BF56h. Song 8Ah, SCC 3 stream.
song_8a_scc_3:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 006h
; BF5Ah. Song 8Ah, SCC 4 stream.
song_8a_scc_4:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 004h
; BF5Eh. Song 8Ah, SCC 5 stream.
song_8a_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f8h,01ah                 ; wave
	defb 0e2h,003h                 ; drum_fmt
	defb 050h,010h,050h,011h,050h,012h,050h,013h
	defb 050h,014h,050h,015h,060h,016h,070h,017h
	defb 080h,018h,090h,019h,0a0h,01ah,0b0h,01bh
	defb 0b0h,01ch,0b0h,01dh,0b0h,01eh,0b0h,01fh
	defb 0b0h,020h,0b0h,021h,0b0h,022h,0b0h,023h
	defb 0b0h,024h,0b0h,025h,0b0h,026h,0b0h,027h
	defb 0b0h,028h,0b0h,029h,0b0h,02ah,0b0h,02bh
	defb 0b0h,02ch,0b0h,02dh,0b0h,02eh,0b0h,02fh
	defb 0b0h,030h
	defb 0e2h,006h                 ; drum_fmt
	defb 0b0h,031h,0b0h,032h,0b0h,033h,0b0h,034h
	defb 0b0h,035h,0b0h,036h,0b0h,037h,0b0h,038h
	defb 0b0h,039h,0b0h,03ah,0b0h,03bh,0b0h,03ch
	defb 0b0h,03dh,0b0h,03eh,0b0h,03fh,0a0h,040h
	defb 0a0h,041h,0a0h,042h
	defb 0e2h,009h                 ; drum_fmt
	defb 0a0h,043h,0a0h,044h,0a0h,045h,0a0h,046h
	defb 0a0h,047h,0a0h,048h,0a0h,049h,0a0h,04ah
	defb 0a0h,04bh,0a0h,04ch,0a0h,04dh,0a0h,04eh
	defb 0a0h,04fh,0a0h,050h
	defb 0ffh                      ; end
; BFEBh. No header, call, or jump reaches these bytes.
unused_phrase:
	defb 004h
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
