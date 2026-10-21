; Bank 37h at A000h. song_banks maps it for song ids 6Ch to 73h and 7Eh.

; A000h. Song 6Ch, PSG A stream.
song_6c_psg_a:
	defb 0f9h                      ; call
	defw song_6c_phrase_1
	defb 0f0h,007h,001h            ; pitch_env
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,004h                 ; volume
	defb 0d0h                      ; octave
	defb 09bh,09bh
	defb 0f9h                      ; call
	defw song_6c_phrase_1
	defb 0f0h,008h,001h            ; pitch_env
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,004h                 ; volume
	defb 0d0h                      ; octave
	defb 03bh,03bh,03bh,03bh
	defb 0f0h,007h,001h            ; pitch_env
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,004h                 ; volume
	defb 0d0h                      ; octave
	defb 0abh,0abh
	defb 0fdh                      ; jump
	defw song_6c_psg_a
; A02Fh. Song 6Ch, PSG B stream.
song_6c_psg_b:
	defb 0f9h                      ; call
	defw song_6c_phrase_2
	defb 0f0h,007h,001h            ; pitch_env
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,004h                 ; volume
	defb 0d0h                      ; octave
	defb 05bh,05bh
	defb 0f9h                      ; call
	defw song_6c_phrase_2
	defb 0f0h,008h,001h            ; pitch_env
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,003h                 ; volume
	defb 0d0h                      ; octave
	defb 0bbh,0bbh,0bbh,0bbh
	defb 0f0h,007h,001h            ; pitch_env
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,004h                 ; volume
	defb 0d0h                      ; octave
	defb 07bh,08bh
	defb 0fdh                      ; jump
	defw song_6c_psg_b
; A05Eh. Song 6Ch, SCC 2 stream.
song_6c_scc_2:
	defb 0f9h                      ; call
	defw song_6c_phrase_3
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0edh,01dh                 ; adsr_attack
	defb 0ebh,082h,074h,051h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d5h                      ; octave
	defb 0b9h,0b5h,0b7h,0b9h,0b5h,0b7h
	defb 0f9h                      ; call
	defw song_6c_phrase_3
	defb 0f6h                      ; morph_off
	defb 0edh,01dh                 ; adsr_attack
	defb 0ebh,082h,074h,051h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d4h                      ; octave
	defb 009h,005h,00fh,009h,005h,00fh,009h,005h
	defb 00fh
	defb 0f6h                      ; morph_off
	defb 0edh,01dh                 ; adsr_attack
	defb 0ebh,082h,074h,051h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d4h                      ; octave
	defb 013h,01bh,017h
	defb 0d5h                      ; octave
	defb 0b3h,0bbh,0b7h
	defb 0fdh                      ; jump
	defw song_6c_scc_2
; A09Dh. Song 6Ch, SCC 3 stream.
song_6c_scc_3:
	defb 0f9h                      ; call
	defw song_6c_phrase_4
	defb 0f8h,005h                 ; wave
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0ebh,007h,035h,051h       ; adsr
	defb 0eah,006h                 ; volume
	defb 0d3h                      ; octave
	defb 081h,0b1h
	defb 0d2h                      ; octave
	defb 051h,021h,0b1h,051h
	defb 0d3h                      ; octave
	defb 0b1h
	defb 0d2h                      ; octave
	defb 021h,081h,051h
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0f9h                      ; call
	defw song_6c_phrase_4
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0ebh,007h,035h,051h       ; adsr
	defb 0eah,006h                 ; volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 071h,031h,001h,031h,071h,0b1h
	defb 0fbh,004h                 ; repeat
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0ebh,007h,035h,051h       ; adsr
	defb 0eah,006h                 ; volume
	defb 0d2h                      ; octave
	defb 011h,041h,071h,0a1h
	defb 0d1h                      ; octave
	defb 011h,041h
	defb 0d3h                      ; octave
	defb 0b1h
	defb 0d2h                      ; octave
	defb 021h,051h,081h,0b1h
	defb 0d1h                      ; octave
	defb 021h
	defb 0fdh                      ; jump
	defw song_6c_scc_3
; A0F3h. Song 6Ch, SCC 4 stream.
song_6c_scc_4:
	defb 0f9h                      ; call
	defw song_6c_phrase_5
	defb 0f8h,009h                 ; wave
	defb 0ebh,087h,033h,071h       ; adsr
	defb 0eah,008h                 ; volume
	defb 0f0h,007h,032h            ; pitch_env
	defb 0edh,011h                 ; adsr_attack
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 089h,0b1h,059h
	defb 0f9h                      ; call
	defw song_6c_phrase_5
	defb 0f8h,005h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0f0h,008h,001h            ; pitch_env
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,001h                 ; volume
	defb 0d0h                      ; octave
	defb 0bbh,0bbh,0bbh,0bbh
	defb 0f8h,009h                 ; wave
	defb 0ebh,087h,033h,071h       ; adsr
	defb 0eah,008h                 ; volume
	defb 0f0h,007h,032h            ; pitch_env
	defb 0edh,011h                 ; adsr_attack
	defb 0d2h                      ; octave
	defb 070h,0a0h,045h,071h
	defb 0d3h                      ; octave
	defb 0a1h
	defb 0d2h                      ; octave
	defb 050h,080h,025h,051h
	defb 0d3h                      ; octave
	defb 081h
	defb 0fdh                      ; jump
	defw song_6c_scc_4
; A13Bh. Song 6Ch, SCC 5 stream.
song_6c_scc_5:
	defb 0f9h                      ; call
	defw song_6c_phrase_6
	defb 0c0h
	defb 0eeh,081h                 ; detune
	defb 0ebh,007h,012h,0f1h       ; adsr
	defb 0eah,004h                 ; volume
	defb 0f0h,007h,032h            ; pitch_env
	defb 0edh,011h                 ; adsr_attack
	defb 0d1h                      ; octave
	defb 021h
	defb 0d2h                      ; octave
	defb 089h,0b1h,058h
	defb 0f9h                      ; call
	defw song_6c_phrase_6
	defb 0ech                      ; adsr_off
	defb 0f0h,008h,001h            ; pitch_env
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,001h                 ; volume
	defb 0d0h                      ; octave
	defb 07bh,07bh,07bh,07bh,0c0h
	defb 0eeh,081h                 ; detune
	defb 0ebh,007h,012h,0f1h       ; adsr
	defb 0eah,004h                 ; volume
	defb 0f0h,007h,032h            ; pitch_env
	defb 0edh,011h                 ; adsr_attack
	defb 0d2h                      ; octave
	defb 070h,0a0h,045h,071h
	defb 0d3h                      ; octave
	defb 0a1h
	defb 0d2h                      ; octave
	defb 050h,080h,025h,051h
	defb 0d3h                      ; octave
	defb 080h
	defb 0fdh                      ; jump
	defw song_6c_scc_5
; A183h. Phrase called (F9h) by song 6Ch. Ends with FAh (return).
song_6c_phrase_1:
	defb 0feh,001h                 ; mode
	defb 0f0h,007h,001h            ; pitch_env
	defb 0e9h,00eh                 ; tempo
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,004h                 ; volume
	defb 0d0h                      ; octave
	defb 07bh,07bh,07bh,07bh,09bh,09bh,09bh,09bh
	defb 0fah                      ; return
; A19Ah. Phrase called (F9h) by song 6Ch. Ends with FAh (return).
song_6c_phrase_2:
	defb 0feh,001h                 ; mode
	defb 0f0h,007h,001h            ; pitch_env
	defb 0e9h,00eh                 ; tempo
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0eah,004h                 ; volume
	defb 0d0h                      ; octave
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh
	defb 0fah                      ; return
; A1B1h. Phrase called (F9h) by song 6Ch. Ends with FAh (return).
song_6c_phrase_3:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0edh,01dh                 ; adsr_attack
	defb 0ebh,082h,074h,051h       ; adsr
	defb 0eah,00fh                 ; volume
	defb 0d4h                      ; octave
	defb 009h,005h,00fh,009h,005h,00fh,009h,005h
	defb 00fh
	defb 0f5h                      ; mark
	defb 027h,027h,023h,02bh,027h,027h
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; A1D4h. Phrase called (F9h) by song 6Ch. Ends with FAh (return).
song_6c_phrase_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0d9h,0d6h,002h,001h       ; glide
	defb 0ebh,007h,035h,051h       ; adsr
	defb 0eah,006h                 ; volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 071h,031h,001h,031h,071h,0b1h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 091h,051h,021h,051h,091h
	defb 0d1h                      ; octave
	defb 011h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; A1FAh. Phrase called (F9h) by song 6Ch. Ends with FAh (return).
song_6c_phrase_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00eh                 ; tempo
	defb 0ebh,087h,033h,071h       ; adsr
	defb 0eah,008h                 ; volume
	defb 0f0h,007h,032h            ; pitch_env
	defb 0edh,011h                 ; adsr_attack
	defb 0d2h                      ; octave
	defb 030h,000h,030h,070h,0b5h
	defb 0d1h                      ; octave
	defb 000h,030h,070h
	defb 0d2h                      ; octave
	defb 0bah,030h,000h,030h,070h,0b5h
	defb 0d1h                      ; octave
	defb 000h,030h,070h,0bah
	defb 0d2h                      ; octave
	defb 050h,020h,050h,090h
	defb 0d1h                      ; octave
	defb 015h,020h,050h,090h,01ah
	defb 0d2h                      ; octave
	defb 050h,020h,050h,090h
	defb 0d1h                      ; octave
	defb 015h,020h,050h,090h
	defb 0d0h                      ; octave
	defb 01ah
	defb 0fah                      ; return
; A239h. Phrase called (F9h) by song 6Ch. Ends with FAh (return).
song_6c_phrase_6:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c0h
	defb 0eeh,081h                 ; detune
	defb 0ebh,007h,012h,0f1h       ; adsr
	defb 0eah,004h                 ; volume
	defb 0f0h,007h,032h            ; pitch_env
	defb 0d2h                      ; octave
	defb 030h,000h,030h,070h,0b5h
	defb 0d1h                      ; octave
	defb 000h,030h,070h
	defb 0d2h                      ; octave
	defb 0bah,030h,000h,030h,070h,0b5h
	defb 0d1h                      ; octave
	defb 000h,030h,070h,0bah
	defb 0d2h                      ; octave
	defb 050h,020h,050h,090h
	defb 0d1h                      ; octave
	defb 015h,020h,050h,090h,01ah
	defb 0d2h                      ; octave
	defb 050h,020h,050h,090h
	defb 0d1h                      ; octave
	defb 015h,020h,050h,090h
	defb 0d0h                      ; octave
	defb 019h
	defb 0fah                      ; return
; A277h. Song 6Dh, PSG A stream.
song_6d_psg_a:
	defb 0feh,004h                 ; mode
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 0e9h,009h                 ; tempo
	defb 090h,070h,080h,092h,092h,092h,070h,080h
	defb 092h,092h,092h,092h
	defb 0e9h,001h                 ; tempo
	defb 064h,073h,084h,093h
	defb 0fbh,004h                 ; repeat
; A291h. Song 6Eh, PSG A stream.
song_6e_psg_a:
	defb 0feh,004h                 ; mode
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 0e9h,009h                 ; tempo
	defb 090h,070h,080h,092h,092h,092h,070h,080h
	defb 092h,092h,092h,092h
	defb 0e9h,001h                 ; tempo
	defb 064h,073h,084h,093h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e9h,009h                 ; tempo
	defb 0d0h                      ; octave
	defb 062h,062h
	defb 0d1h                      ; octave
	defb 092h,092h,070h,080h,092h,092h,092h,092h
	defb 0e9h,001h                 ; tempo
	defb 064h,073h,084h,093h
	defb 0fbh,004h                 ; repeat
	defb 0fch,002h                 ; loop_to
	defw song_6e_psg_a
	defb 0fdh                      ; jump
	defw song_6d_psg_a
; A2C9h. Song 6Dh, PSG B stream.
song_6d_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0c0h
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,02dh,002h       ; adsr
	defb 0eah,009h                 ; volume
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 040h,040h,040h,070h,070h,070h,060h,060h
	defb 060h,040h,040h,040h,020h,060h
	defb 0fbh,007h                 ; repeat
	defb 040h,040h,040h,070h,070h,070h,060h,060h
	defb 060h,040h,040h,040h,020h
; A2F5h. Song 6Eh, PSG B stream.
song_6e_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0c0h
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,02dh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0eah,008h                 ; volume
	defb 0d1h                      ; octave
	defb 040h
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,008h                 ; volume
	defb 070h
	defb 0eah,006h                 ; volume
	defb 070h
	defb 0eah,004h                 ; volume
	defb 070h
	defb 0eah,008h                 ; volume
	defb 060h
	defb 0eah,006h                 ; volume
	defb 060h
	defb 0eah,004h                 ; volume
	defb 060h
	defb 0eah,008h                 ; volume
	defb 040h
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,008h                 ; volume
	defb 020h,060h
	defb 0fbh,008h                 ; repeat
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,02dh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0eah,008h                 ; volume
	defb 0d1h                      ; octave
	defb 040h
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,008h                 ; volume
	defb 070h
	defb 0eah,006h                 ; volume
	defb 070h
	defb 0eah,004h                 ; volume
	defb 070h
	defb 0eah,008h                 ; volume
	defb 060h
	defb 0eah,006h                 ; volume
	defb 060h
	defb 0eah,004h                 ; volume
	defb 060h
	defb 0eah,008h                 ; volume
	defb 040h
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,008h                 ; volume
	defb 020h,060h
	defb 0fbh,007h                 ; repeat
	defb 0eah,008h                 ; volume
	defb 040h
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,008h                 ; volume
	defb 070h
	defb 0eah,006h                 ; volume
	defb 070h
	defb 0eah,004h                 ; volume
	defb 070h
	defb 0eah,008h                 ; volume
	defb 060h
	defb 0eah,006h                 ; volume
	defb 060h
	defb 0eah,004h                 ; volume
	defb 060h
	defb 0eah,008h                 ; volume
	defb 040h
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,007h                 ; volume
	defb 0f0h,003h,001h            ; pitch_env
	defb 0ebh,019h,027h,002h       ; adsr
	defb 0d0h                      ; octave
	defb 021h
	defb 0f9h                      ; call
	defw song_6d_phrase_1
	defb 0f9h                      ; call
	defw song_6d_phrase_1
	defb 0f9h                      ; call
	defw song_6d_phrase_1
	defb 0f9h                      ; call
	defw song_6d_phrase_1
	defb 0fch,002h                 ; loop_to
	defw song_6e_psg_b
	defb 0fdh                      ; jump
	defw song_6d_psg_b
; A39Dh. Song 6Dh, SCC 2 stream.
song_6d_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,089h,026h,001h,00ah  ; wave_morph
	defb 0f3h,001h                 ; morph_bit6
	defb 0f0h,000h                 ; pitch_env
	defb 0e9h,009h                 ; tempo
	defb 0ebh,009h,02ch,002h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0eah,008h                 ; volume
	defb 0d1h                      ; octave
	defb 041h
	defb 0d0h                      ; octave
	defb 021h,001h
	defb 0d1h                      ; octave
	defb 0b1h,091h,071h,091h
	defb 0fbh,008h                 ; repeat
	defb 0dch                      ; min_volume_off
; A3C0h. Song 6Eh, SCC 2 stream.
song_6e_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0eah,00ah                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,087h,033h,004h       ; adsr
	defb 0f0h,003h,021h            ; pitch_env
	defb 0d2h                      ; octave
	defb 042h,07fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 072h
	defb 0eah,002h                 ; volume
	defb 073h
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0eah,009h                 ; volume
	defb 0ebh,087h,033h,004h       ; adsr
	defb 060h,020h,042h,0bfh
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0b3h
	defb 0eah,002h                 ; volume
	defb 0b2h
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0eah,009h                 ; volume
	defb 0ebh,087h,023h,004h       ; adsr
	defb 090h,070h,091h,070h,06fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 063h
	defb 0eah,002h                 ; volume
	defb 062h
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,013h,004h       ; adsr
	defb 070h,060h,07fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 077h
	defb 0eah,002h                 ; volume
	defb 073h
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0eah,00ah                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,087h,033h,004h       ; adsr
	defb 0f0h,003h,021h            ; pitch_env
	defb 0d2h                      ; octave
	defb 042h,07fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 072h
	defb 0eah,002h                 ; volume
	defb 073h
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0eah,009h                 ; volume
	defb 0ebh,087h,033h,004h       ; adsr
	defb 060h,020h,042h,0bfh
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0b3h
	defb 0eah,002h                 ; volume
	defb 0b2h
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0eah,009h                 ; volume
	defb 0ebh,087h,023h,004h       ; adsr
	defb 090h,070h,091h,070h,06fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 063h
	defb 0eah,002h                 ; volume
	defb 062h
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,013h,004h       ; adsr
	defb 070h,060h,07fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00ah                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 077h
	defb 0eah,002h                 ; volume
	defb 071h
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0f0h,003h,001h            ; pitch_env
	defb 0d1h                      ; octave
	defb 021h
	defb 0f9h                      ; call
	defw song_6d_phrase_2
	defb 0f9h                      ; call
	defw song_6d_phrase_2
	defb 0f9h                      ; call
	defw song_6d_phrase_2
	defb 0f9h                      ; call
	defw song_6d_phrase_2
	defb 0fch,002h                 ; loop_to
	defw song_6e_scc_2
	defb 0fdh                      ; jump
	defw song_6d_scc_2
; A4B5h. Song 6Dh, SCC 3 stream.
song_6d_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,009h                 ; tempo
	defb 0f0h,000h                 ; pitch_env
	defb 0ebh,009h,02ch,002h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0c0h
	defb 0f5h                      ; mark
	defb 0eah,008h                 ; volume
	defb 0d0h                      ; octave
	defb 041h,041h,041h,041h,041h,041h
	defb 0d1h                      ; octave
	defb 0b1h
	defb 0fbh,007h                 ; repeat
	defb 0d0h                      ; octave
	defb 041h,041h,041h,041h,041h,041h
	defb 0d1h                      ; octave
	defb 0b0h
	defb 0dch                      ; min_volume_off
; A4DCh. Song 6Eh, SCC 3 stream.
song_6e_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0f5h                      ; mark
	defb 0f2h,001h                 ; morph_bit3
	defb 0eah,003h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0f0h,003h,032h            ; pitch_env
	defb 0d2h                      ; octave
	defb 042h,07fh,072h,073h,060h,020h,042h,0bfh
	defb 0b3h,0b2h,090h,070h,091h,070h,06fh,063h
	defb 062h,070h,060h,07fh,079h
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0f2h,001h                 ; morph_bit3
	defb 0eah,003h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0f0h,003h,032h            ; pitch_env
	defb 0d2h                      ; octave
	defb 042h,07fh,072h,073h,060h,020h,042h,0bfh
	defb 0b3h,0b2h,090h,070h,091h,070h,06fh,063h
	defb 062h,070h,060h,07fh,077h
	defb 0efh                      ; detune_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0f0h,003h,001h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0b1h
	defb 0f5h                      ; mark
	defb 0f8h,023h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0ebh,019h,042h,001h       ; adsr
	defb 0d4h                      ; octave
	defb 040h
	defb 0d5h                      ; octave
	defb 0b0h,040h
	defb 0d4h                      ; octave
	defb 070h
	defb 0d5h                      ; octave
	defb 040h,040h
	defb 0f8h,01ch                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,046h,003h       ; adsr
	defb 0d5h                      ; octave
	defb 042h,042h,040h,040h,042h,042h,042h,042h
	defb 0d5h                      ; octave
	defb 021h
	defb 0fbh,004h                 ; repeat
	defb 0fch,002h                 ; loop_to
	defw song_6e_scc_3
	defb 0fdh                      ; jump
	defw song_6d_scc_3
; A560h. Song 6Dh, SCC 4 stream.
song_6d_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,01ch                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,089h,02dh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0eah,00ah                 ; volume
	defb 0d1h                      ; octave
	defb 040h,040h,040h,070h,070h,070h,060h,060h
	defb 060h,040h,040h,040h,020h,060h
	defb 0fbh,008h                 ; repeat
; A580h. Song 6Eh, SCC 4 stream.
song_6e_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0f8h,01ch                 ; wave
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,02dh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0eah,007h                 ; volume
	defb 0d1h                      ; octave
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0eah,007h                 ; volume
	defb 070h
	defb 0eah,004h                 ; volume
	defb 070h
	defb 0eah,002h                 ; volume
	defb 070h
	defb 0eah,007h                 ; volume
	defb 060h
	defb 0eah,004h                 ; volume
	defb 060h
	defb 0eah,002h                 ; volume
	defb 060h
	defb 0eah,007h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0eah,007h                 ; volume
	defb 020h,060h
	defb 0fbh,008h                 ; repeat
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,02dh,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0eah,007h                 ; volume
	defb 0d1h                      ; octave
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0eah,007h                 ; volume
	defb 070h
	defb 0eah,004h                 ; volume
	defb 070h
	defb 0eah,002h                 ; volume
	defb 070h
	defb 0eah,007h                 ; volume
	defb 060h
	defb 0eah,004h                 ; volume
	defb 060h
	defb 0eah,002h                 ; volume
	defb 060h
	defb 0eah,007h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0eah,007h                 ; volume
	defb 020h,060h
	defb 0fbh,007h                 ; repeat
	defb 0eah,007h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0eah,007h                 ; volume
	defb 070h
	defb 0eah,004h                 ; volume
	defb 070h
	defb 0eah,002h                 ; volume
	defb 070h
	defb 0eah,007h                 ; volume
	defb 060h
	defb 0eah,004h                 ; volume
	defb 060h
	defb 0eah,002h                 ; volume
	defb 060h
	defb 0eah,007h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0f0h,003h,002h            ; pitch_env
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 071h
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0f0h,003h,032h            ; pitch_env
	defb 0d6h,020h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 042h,040h
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,003h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0f8h,01dh                 ; wave
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,019h,037h,001h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0d1h                      ; octave
	defb 040h,040h
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,005h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h,040h
	defb 0eah,003h                 ; volume
	defb 040h,040h
	defb 0fbh,003h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0dch                      ; min_volume_off
	defb 0d6h,020h,001h            ; slide_up
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 021h,042h,040h
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,003h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0f8h,01dh                 ; wave
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,019h,037h,001h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0d1h                      ; octave
	defb 040h,040h
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,005h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h,040h
	defb 0eah,003h                 ; volume
	defb 040h,040h
	defb 0fbh,003h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0f0h,003h,032h            ; pitch_env
	defb 0d6h,020h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 061h,072h,070h
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,003h                 ; volume
	defb 070h
	defb 0eah,002h                 ; volume
	defb 070h
	defb 0f8h,01dh                 ; wave
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,019h,037h,001h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0d1h                      ; octave
	defb 040h,040h
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,005h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h,040h
	defb 0eah,003h                 ; volume
	defb 040h,040h
	defb 0fbh,003h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0dch                      ; min_volume_off
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0d6h,020h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 091h,0b2h,0b0h
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,003h                 ; volume
	defb 0b0h
	defb 0eah,002h                 ; volume
	defb 0b0h
	defb 0f8h,01dh                 ; wave
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,019h,037h,001h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0d1h                      ; octave
	defb 040h,040h
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 040h
	defb 0eah,005h                 ; volume
	defb 040h
	defb 0eah,004h                 ; volume
	defb 040h,040h
	defb 0eah,003h                 ; volume
	defb 040h,040h
	defb 0fbh,003h                 ; repeat
	defb 040h,040h
	defb 0dch                      ; min_volume_off
	defb 0fch,002h                 ; loop_to
	defw song_6e_scc_4
	defb 0fdh                      ; jump
	defw song_6d_scc_4
; A6FFh. Song 6Dh, SCC 5 stream.
song_6d_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,029h,046h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 042h,042h,042h,042h,021h,042h,042h,042h
	defb 042h,021h
	defb 0fbh,004h                 ; repeat
; A717h. Song 6Eh, SCC 5 stream.
song_6e_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,046h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 040h
	defb 0d5h                      ; octave
	defb 0b0h,040h
	defb 0d4h                      ; octave
	defb 070h,040h
	defb 0d5h                      ; octave
	defb 0b0h,042h,042h,040h,040h,042h,042h,042h
	defb 042h,040h,040h
	defb 0fbh,004h                 ; repeat
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,046h,003h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 040h
	defb 0d5h                      ; octave
	defb 0b0h,040h
	defb 0d4h                      ; octave
	defb 070h,040h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d5h                      ; octave
	defb 042h,042h,040h,040h,042h,042h,042h,042h
	defb 040h,040h
	defb 0fbh,003h                 ; repeat
	defb 0d4h                      ; octave
	defb 040h
	defb 0d5h                      ; octave
	defb 0b0h,040h
	defb 0d4h                      ; octave
	defb 070h,040h
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d5h                      ; octave
	defb 042h,042h,040h,040h,042h,042h,042h,042h
	defb 0ebh,019h,0a5h,001h       ; adsr
	defb 0d4h                      ; octave
	defb 040h,040h
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0f0h,003h,032h            ; pitch_env
	defb 0d6h,020h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 0b2h,0b0h
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,003h                 ; volume
	defb 0b0h
	defb 0eah,002h                 ; volume
	defb 0b0h
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,019h,037h,001h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 0b0h,0b0h
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 0b0h
	defb 0eah,005h                 ; volume
	defb 0b0h
	defb 0eah,004h                 ; volume
	defb 0b0h,0b0h
	defb 0eah,003h                 ; volume
	defb 0b0h,0b0h
	defb 0fbh,003h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0d6h,020h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 091h,0b2h,0b0h
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,003h                 ; volume
	defb 0b0h
	defb 0eah,002h                 ; volume
	defb 0b0h
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,019h,037h,001h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 0b0h,0b0h
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 0b0h
	defb 0eah,005h                 ; volume
	defb 0b0h
	defb 0eah,004h                 ; volume
	defb 0b0h,0b0h
	defb 0eah,003h                 ; volume
	defb 0b0h,0b0h
	defb 0fbh,003h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0f0h,003h,032h            ; pitch_env
	defb 0d6h,020h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 021h,042h,040h
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,003h                 ; volume
	defb 040h
	defb 0eah,002h                 ; volume
	defb 040h
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,019h,037h,001h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 0b0h,0b0h
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 0b0h
	defb 0eah,005h                 ; volume
	defb 0b0h
	defb 0eah,004h                 ; volume
	defb 0b0h,0b0h
	defb 0eah,003h                 ; volume
	defb 0b0h,0b0h
	defb 0fbh,003h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,037h,002h       ; adsr
	defb 0d6h,020h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 061h,072h,070h
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,003h                 ; volume
	defb 070h
	defb 0eah,002h                 ; volume
	defb 070h
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,019h,037h,001h       ; adsr
	defb 0eah,007h                 ; volume
	defb 0d2h                      ; octave
	defb 0b0h,0b0h
	defb 0f5h                      ; mark
	defb 0eah,006h                 ; volume
	defb 0b0h
	defb 0eah,005h                 ; volume
	defb 0b0h
	defb 0eah,004h                 ; volume
	defb 0b0h,0b0h
	defb 0eah,003h                 ; volume
	defb 0b0h,0b0h
	defb 0fbh,003h                 ; repeat
	defb 0b0h,0b0h
	defb 0dch                      ; min_volume_off
	defb 0fch,002h                 ; loop_to
	defw song_6e_scc_5
	defb 0fdh                      ; jump
	defw song_6d_scc_5
; A846h. Phrase called (F9h) by song 6Dh and 1 other song(s). Ends with FAh (return).
song_6d_phrase_1:
	defb 0e9h,009h                 ; tempo
	defb 0c0h
	defb 0e9h,001h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,001h,018h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0eah,005h                 ; volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0eah,004h                 ; volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0eah,003h                 ; volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0eah,002h                 ; volume
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fah                      ; return
; A88Eh. Phrase called (F9h) by song 6Dh and 1 other song(s). Ends with FAh (return).
song_6d_phrase_2:
	defb 0e9h,001h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,019h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0ebh,001h,018h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0eah,00ch                 ; volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0eah,00ah                 ; volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0eah,007h                 ; volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0eah,005h                 ; volume
	defb 0d1h                      ; octave
	defb 044h,063h,074h,093h,0b4h
	defb 0d0h                      ; octave
	defb 023h
	defb 0e9h,009h                 ; tempo
	defb 0c0h
	defb 0fah                      ; return
; A8D9h. Song 6Fh, PSG A stream.
song_6f_psg_a:
	defb 0feh,004h                 ; mode
	defb 0f5h                      ; mark
	defb 0e9h,001h                 ; tempo
	defb 0b4h,014h,013h
	defb 0e9h,007h                 ; tempo
	defb 010h,010h,010h,010h,010h,010h,0b0h,010h
	defb 0b0h,010h,010h,010h,0b0h,010h,010h,010h
	defb 010h,010h,010h,010h,010h,010h,010h,010h
	defb 010h,010h,020h,010h,010h,010h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e9h,001h                 ; tempo
	defb 0a4h,014h,013h
	defb 0e9h,007h                 ; tempo
	defb 010h,010h,010h,010h,010h,010h,0a0h,010h
	defb 0a0h,010h,010h,010h,0a0h,010h,010h,010h
	defb 010h,010h,010h,010h,010h,010h,010h,010h
	defb 010h,010h,020h,010h,010h,010h
	defb 0fbh,003h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 0a4h,014h,013h
	defb 0e9h,007h                 ; tempo
	defb 010h,010h,010h,010h,010h,010h,0a0h,010h
	defb 0a0h,010h,010h,010h,0a0h,010h,010h,010h
	defb 010h,010h,010h,010h,010h,010h,010h,010h
	defb 061h,020h,010h,010h,010h
	defb 0fdh                      ; jump
	defw song_6f_psg_a
; A952h. Song 6Fh, PSG B stream.
song_6f_psg_b:
	defb 0feh,001h                 ; mode
	defb 0ech                      ; adsr_off
	defb 0e9h,00eh                 ; tempo
	defb 0eah,003h                 ; volume
	defb 0f0h,008h,001h            ; pitch_env
	defb 0d0h                      ; octave
	defb 04fh,04fh,04fh,04fh
	defb 0f5h                      ; mark
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0f0h,008h,001h            ; pitch_env
	defb 0d0h                      ; octave
	defb 02fh,02fh
	defb 0eah,003h                 ; volume
	defb 01fh,01ch
	defb 0eah,001h                 ; volume
	defb 012h
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_6f_psg_b
; A977h. Song 6Fh, SCC 2 stream.
song_6f_scc_2:
	defb 0feh,001h                 ; mode
	defb 0ech                      ; adsr_off
	defb 0e9h,00eh                 ; tempo
	defb 0f0h,008h,011h            ; pitch_env
	defb 0eah,003h                 ; volume
	defb 0f5h                      ; mark
	defb 0f1h,04ch,01ah,001h,00dh  ; wave_morph
	defb 0d1h                      ; octave
	defb 04fh
	defb 0f0h,008h,001h            ; pitch_env
	defb 0f6h                      ; morph_off
	defb 0f8h,01ah                 ; wave
	defb 04fh
	defb 0fbh,002h                 ; repeat
	defb 0f1h,015h,01ah,001h,005h  ; wave_morph
	defb 0ech                      ; adsr_off
	defb 0f0h,008h,011h            ; pitch_env
	defb 0eah,002h                 ; volume
	defb 0d1h                      ; octave
	defb 02fh
	defb 0f0h,008h,001h            ; pitch_env
	defb 0f6h                      ; morph_off
	defb 0f8h,01ah                 ; wave
	defb 02fh
	defb 0f8h,015h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0f0h,007h,022h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,084h,013h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 06fh,06fh
	defb 0f1h,009h,01ah,001h,005h  ; wave_morph
	defb 0ech                      ; adsr_off
	defb 0f0h,008h,011h            ; pitch_env
	defb 0eah,002h                 ; volume
	defb 0d1h                      ; octave
	defb 02fh
	defb 0f0h,008h,001h            ; pitch_env
	defb 0f6h                      ; morph_off
	defb 0f8h,01ah                 ; wave
	defb 02fh
	defb 0f8h,009h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0f0h,007h,022h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,084h,013h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 06fh,06ch
	defb 0f8h,005h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0d6h,010h,002h            ; slide_up
	defb 0eah,00dh                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,087h,03dh,001h       ; adsr
	defb 0d1h                      ; octave
	defb 025h
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_6f_scc_2
; A9F7h. Song 6Fh, SCC 3 stream.
song_6f_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0f5h                      ; mark
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,056h,001h       ; adsr
	defb 0d5h                      ; octave
	defb 097h,091h,093h,09bh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 095h
	defb 0fbh,004h                 ; repeat
; AA0Fh. Loop or jump target in song 6Fh.
song_6f_loop_1:
	defb 0f5h                      ; mark
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,056h,001h       ; adsr
	defb 0d5h                      ; octave
	defb 077h,071h,073h,07bh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 075h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,056h,001h       ; adsr
	defb 067h,061h,063h,06bh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 065h
	defb 0fbh,002h                 ; repeat
	defb 0fch,002h                 ; loop_to
	defw song_6f_loop_1
	defb 0fdh                      ; jump
	defw song_6f_scc_3
; AA39h. Song 6Fh, SCC 4 stream.
song_6f_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,04ch                 ; wave
	defb 0f5h                      ; mark
	defb 0e9h,007h                 ; tempo
	defb 0d9h,0d6h,003h,003h       ; glide
	defb 0f0h,007h,052h            ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0edh,025h                 ; adsr_attack
	defb 0ebh,085h,032h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 097h,090h,0a0h,07dh,041h,071h,0a1h
	defb 0d1h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 04fh
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,002h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 040h
	defb 0fbh,002h                 ; repeat
	defb 0f8h,015h                 ; wave
	defb 0d9h,0d6h,003h,003h       ; glide
	defb 0e9h,007h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0edh,025h                 ; adsr_attack
	defb 0ebh,085h,032h,002h       ; adsr
	defb 0f0h,007h,051h            ; pitch_env
	defb 0d1h                      ; octave
	defb 097h,075h,057h,049h,007h
	defb 0d2h                      ; octave
	defb 0a5h,097h,07ah
	defb 0eah,005h                 ; volume
	defb 0ebh,084h,013h,0f1h       ; adsr
	defb 0edh,022h                 ; adsr_attack
	defb 0f0h,007h,022h            ; pitch_env
	defb 0e9h,00eh                 ; tempo
	defb 09fh
	defb 0e9h,007h                 ; tempo
	defb 0e9h,00eh                 ; tempo
	defb 09eh
	defb 0e9h,007h                 ; tempo
	defb 0c0h
	defb 0f8h,009h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0d9h,0d6h,003h,003h       ; glide
	defb 0eah,007h                 ; volume
	defb 0edh,025h                 ; adsr_attack
	defb 0ebh,085h,032h,002h       ; adsr
	defb 0f0h,007h,051h            ; pitch_env
	defb 0d1h                      ; octave
	defb 097h,075h,057h,049h,007h
	defb 0d2h                      ; octave
	defb 0a5h,097h,07ah
	defb 0e9h,00eh                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0ebh,084h,013h,0f1h       ; adsr
	defb 0edh,022h                 ; adsr_attack
	defb 0f0h,007h,022h            ; pitch_env
	defb 09fh,09bh
	defb 0e9h,007h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 090h
	defb 0f8h,005h                 ; wave
	defb 0d6h,010h,002h            ; slide_up
	defb 0eah,00dh                 ; volume
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,087h,03dh,001h       ; adsr
	defb 0d1h                      ; octave
	defb 095h
	defb 0fdh                      ; jump
	defw song_6f_scc_4
; AADCh. Song 6Fh, SCC 5 stream.
song_6f_scc_5:
	defb 0feh,001h                 ; mode
	defb 0eeh,081h                 ; detune
	defb 0f5h                      ; mark
	defb 0e9h,007h                 ; tempo
	defb 0c1h
	defb 0d9h,0d6h,003h,003h       ; glide
	defb 0f0h,007h,052h            ; pitch_env
	defb 0eah,004h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,016h,002h       ; adsr
	defb 0d2h                      ; octave
	defb 097h,090h,0a0h,07dh,041h,071h,0a1h
	defb 0d1h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 04fh
	defb 0fbh,002h                 ; repeat
	defb 0d8h                      ; slide_off
	defb 0efh                      ; detune_off
	defb 0e9h,007h                 ; tempo
	defb 0d9h,0d6h,002h,002h       ; glide
	defb 0eah,004h                 ; volume
	defb 0eeh,081h                 ; detune
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,016h,002h       ; adsr
	defb 0f0h,007h,051h            ; pitch_env
	defb 0c1h
	defb 0d1h                      ; octave
	defb 097h,075h,057h,049h,007h
	defb 0d2h                      ; octave
	defb 0a5h,097h,079h
	defb 0f0h,007h,021h            ; pitch_env
	defb 0efh                      ; detune_off
	defb 0eah,004h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,084h,012h,0f1h       ; adsr
	defb 0e9h,00eh                 ; tempo
	defb 0d1h                      ; octave
	defb 00fh
	defb 0d1h                      ; octave
	defb 06eh
	defb 0d9h,0d6h,002h,002h       ; glide
	defb 0e9h,007h                 ; tempo
	defb 0eah,004h                 ; volume
	defb 0eeh,081h                 ; detune
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,016h,002h       ; adsr
	defb 0f0h,007h,051h            ; pitch_env
	defb 0d1h                      ; octave
	defb 0c1h,097h,075h,057h,049h,007h
	defb 0d2h                      ; octave
	defb 0a5h,097h,079h
	defb 0f0h,007h,021h            ; pitch_env
	defb 0efh                      ; detune_off
	defb 0eah,004h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,084h,012h,0f1h       ; adsr
	defb 0e9h,00eh                 ; tempo
	defb 0d1h                      ; octave
	defb 00fh,06bh
	defb 0efh                      ; detune_off
	defb 0eah,00dh                 ; volume
	defb 0e9h,007h                 ; tempo
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,087h,03dh,001h       ; adsr
	defb 0d6h,010h,002h            ; slide_up
	defb 0d0h                      ; octave
	defb 005h
	defb 0fdh                      ; jump
	defw song_6f_scc_5
; AB75h. Song 70h, PSG A stream.
song_70_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 030h,040h,050h,050h,062h,0b2h,0a1h,0a0h
	defb 0a0h,071h,0b2h,0a2h,0a1h,0a1h,0a1h,030h
	defb 040h,050h,050h,062h,0b2h,0a1h,0a1h,0a1h
	defb 0b2h,0a2h,0a1h,0a1h,071h
; AB96h. Loop or jump target in song 70h.
song_70_loop_1:
	defb 0f5h                      ; mark
	defb 030h,040h,050h,050h,062h,0b2h,0a1h,0a0h
	defb 0a0h,071h,0b2h,0a2h,0a1h,0a1h,0a1h,030h
	defb 040h,050h,050h,062h,0b2h,0a1h,0a1h,0a1h
	defb 0b2h,0a2h,0a1h,0a1h,071h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0a0h,0a0h,000h,0a0h,0a0h,000h,0a0h,0a1h
	defb 0a0h,000h,0a0h,000h,000h,071h,0a0h,0a0h
	defb 000h,0a0h,000h,0a0h,0a1h,0a0h,000h,021h
	defb 0fbh,003h                 ; repeat
	defb 0a0h,0a0h,000h,0a0h,0a0h,000h,0a0h,0a1h
	defb 0a0h,000h,0a0h,000h,000h,071h,070h,000h
	defb 0a0h,070h,000h,0a0h,070h,070h,0a0h,070h
	defb 070h,070h,030h,040h,050h,050h,062h,0b2h
	defb 0a1h,0a0h,0a0h,071h,0b2h,0a2h,0a1h,0a1h
	defb 0a1h,030h,040h,050h,050h,062h,0b2h,0a1h
	defb 0a1h,0a1h,0a2h,0a2h,0a1h,0a1h,0a1h
	defb 0fch,002h                 ; loop_to
	defw song_70_loop_1
	defb 0fdh                      ; jump
	defw song_70_psg_a
; AC0Fh. Song 70h, PSG B stream.
song_70_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0d9h,0d6h,030h,003h       ; glide
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,027h,005h       ; adsr
	defb 0d4h                      ; octave
	defb 0f5h                      ; mark
	defb 050h
	defb 0d3h                      ; octave
	defb 050h
	defb 0d4h                      ; octave
	defb 050h
	defb 0d3h                      ; octave
	defb 000h,032h
	defb 0d4h                      ; octave
	defb 052h,031h,051h,081h,052h,052h,031h,011h
	defb 031h
	defb 0fbh,002h                 ; repeat
; AC33h. Loop or jump target in song 70h.
song_70_loop_2:
	defb 0c1h
	defb 0eeh,001h                 ; detune
	defb 0dah,0d6h,001h            ; bend
	defb 0eah,006h                 ; volume
	defb 0ebh,007h,017h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,050h,080h,000h,071h,000h,031h,000h
	defb 050h,000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,000h,050h,080h,000h,071h
	defb 000h,031h,000h,030h,050h
	defb 0fbh,003h                 ; repeat
	defb 0d1h                      ; octave
	defb 000h,050h,080h,000h,071h,000h,031h,000h
	defb 050h,000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,000h,050h,080h,000h,071h
	defb 000h,031h,000h,0c1h
	defb 0eeh,001h                 ; detune
	defb 0dah,0d6h,001h            ; bend
	defb 0eah,006h                 ; volume
	defb 0ebh,007h,017h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 020h,070h,0a0h,020h,091h,020h,051h,020h
	defb 070h,020h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,090h,020h,070h,0a0h,020h,091h,020h
	defb 051h,020h,050h,070h
	defb 0fbh,003h                 ; repeat
	defb 0d1h                      ; octave
	defb 020h,070h,0a0h,020h,091h,020h,051h,020h
	defb 070h,020h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,090h,020h,070h,0a0h,020h,091h,020h
	defb 051h,020h,0c1h
	defb 0eeh,001h                 ; detune
	defb 0dah,0d6h,001h            ; bend
	defb 0eah,006h                 ; volume
	defb 0ebh,007h,017h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 030h,080h,0b0h,030h,0a1h,030h,061h,030h
	defb 080h,030h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d0h                      ; octave
	defb 010h
	defb 0d1h                      ; octave
	defb 0b0h,0a0h,030h,080h,0b0h,030h,0a1h,030h
	defb 061h,030h,060h,080h
	defb 0fbh,003h                 ; repeat
	defb 0d1h                      ; octave
	defb 030h,080h,0b0h,030h,0a1h,030h,061h,030h
	defb 080h,030h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d0h                      ; octave
	defb 010h
	defb 0d1h                      ; octave
	defb 0b0h,0a0h
	defb 0d8h                      ; slide_off
	defb 0eah,005h                 ; volume
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,089h,017h,0b1h       ; adsr
	defb 0d1h                      ; octave
	defb 012h,002h
	defb 0d2h                      ; octave
	defb 0a3h
	defb 0eeh,001h                 ; detune
	defb 0dah,0d6h,002h            ; bend
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,017h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0c1h
	defb 0d1h                      ; octave
	defb 000h,050h,080h,000h,071h,000h,031h,000h
	defb 050h,000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,000h,050h,080h,000h,071h
	defb 000h,031h,000h
	defb 0fbh,002h                 ; repeat
	defb 0efh                      ; detune_off
	defb 0d8h                      ; slide_off
	defb 0fch,002h                 ; loop_to
	defw song_70_loop_2
	defb 0fdh                      ; jump
	defw song_70_psg_b
; AD37h. Song 70h, SCC 2 stream.
song_70_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f4h,050h,00dh,00ah       ; wave_seq
	defb 00dh
	defb 0d9h,0d6h,030h,002h       ; glide
	defb 0e9h,009h                 ; tempo
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,027h,004h       ; adsr
	defb 0d4h                      ; octave
	defb 0f5h                      ; mark
	defb 050h
	defb 0d3h                      ; octave
	defb 050h
	defb 0d4h                      ; octave
	defb 050h
	defb 0d3h                      ; octave
	defb 000h,032h
	defb 0d4h                      ; octave
	defb 052h,031h,051h,081h,052h,052h,031h,011h
	defb 031h
	defb 0fbh,002h                 ; repeat
; AD61h. Loop or jump target in song 70h.
song_70_loop_3:
	defb 0f4h,050h,00dh,00ah       ; wave_seq
	defb 00dh
	defb 0d9h,0d6h,030h,002h       ; glide
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,027h,004h       ; adsr
	defb 0d4h                      ; octave
	defb 0f5h                      ; mark
	defb 050h
	defb 0d3h                      ; octave
	defb 050h
	defb 0d4h                      ; octave
	defb 050h
	defb 0d3h                      ; octave
	defb 000h,032h
	defb 0d4h                      ; octave
	defb 052h,031h,051h,081h,052h,052h,031h,011h
	defb 031h
	defb 0fbh,004h                 ; repeat
	defb 0f4h,050h,00dh,00ah       ; wave_seq
	defb 00dh
	defb 0d9h,0d6h,030h,002h       ; glide
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,027h,004h       ; adsr
	defb 0d4h                      ; octave
	defb 0f5h                      ; mark
	defb 070h
	defb 0d3h                      ; octave
	defb 070h
	defb 0d4h                      ; octave
	defb 070h
	defb 0d3h                      ; octave
	defb 020h,052h
	defb 0d4h                      ; octave
	defb 072h,051h,071h,0a1h,072h,072h,051h,031h
	defb 051h
	defb 0fbh,004h                 ; repeat
	defb 0f4h,050h,00dh,00ah       ; wave_seq
	defb 00dh
	defb 0d9h,0d6h,030h,002h       ; glide
	defb 0eah,00dh                 ; volume
	defb 0ebh,01ah,027h,004h       ; adsr
	defb 0d4h                      ; octave
	defb 0f5h                      ; mark
	defb 080h
	defb 0d3h                      ; octave
	defb 080h
	defb 0d4h                      ; octave
	defb 080h
	defb 0d3h                      ; octave
	defb 030h,062h
	defb 0d4h                      ; octave
	defb 082h,061h,081h,0b1h,082h,082h,061h,041h
	defb 061h
	defb 0fbh,004h                 ; repeat
	defb 0f1h,009h,00dh,001h,009h  ; wave_morph
	defb 0eah,00bh                 ; volume
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,089h,017h,0b1h       ; adsr
	defb 0f0h,005h,051h            ; pitch_env
	defb 0dbh,003h                 ; min_volume
	defb 0d1h                      ; octave
	defb 00fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 00fh
	defb 0eah,002h                 ; volume
	defb 00fh,007h
	defb 0dch                      ; min_volume_off
	defb 0f0h,000h                 ; pitch_env
	defb 0fch,002h                 ; loop_to
	defw song_70_loop_3
	defb 0fdh                      ; jump
	defw song_70_scc_2
; ADFCh. Song 70h, SCC 3 stream.
song_70_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,007h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,037h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,050h,080h,000h,071h,000h,031h,000h
	defb 050h,000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,000h,050h,080h,000h,071h
	defb 000h,031h,000h,030h,050h
	defb 0fbh,002h                 ; repeat
; AE28h. Loop or jump target in song 70h.
song_70_loop_4:
	defb 0f8h,01dh                 ; wave
	defb 0dah,0d6h,002h            ; bend
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,037h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,050h,080h,000h,071h,000h,031h,000h
	defb 050h,000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,000h,050h,080h,000h,071h
	defb 000h,031h,000h,030h,050h
	defb 0fbh,004h                 ; repeat
	defb 0dah,0d6h,002h            ; bend
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,037h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 020h,070h,0a0h,020h,091h,020h,051h,020h
	defb 070h,020h
	defb 0d0h                      ; octave
	defb 020h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,090h,020h,070h,0a0h,020h,091h,020h
	defb 051h,020h,050h,070h
	defb 0fbh,004h                 ; repeat
	defb 0dah,0d6h,002h            ; bend
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,037h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 030h,080h,0b0h,030h,0a1h,030h,061h,030h
	defb 080h,030h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d0h                      ; octave
	defb 010h
	defb 0d1h                      ; octave
	defb 0b0h,0a0h,030h,080h,0b0h,030h,0a1h,030h
	defb 061h,030h,060h,080h
	defb 0fbh,003h                 ; repeat
	defb 0d1h                      ; octave
	defb 030h,080h,0b0h,030h,0a1h,030h,061h,030h
	defb 080h,030h
	defb 0d0h                      ; octave
	defb 030h
	defb 0d0h                      ; octave
	defb 010h
	defb 0d1h                      ; octave
	defb 0b0h,0a0h
	defb 0f8h,005h                 ; wave
	defb 0d8h                      ; slide_off
	defb 0eah,00bh                 ; volume
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,089h,017h,0b1h       ; adsr
	defb 0d1h                      ; octave
	defb 012h,002h
	defb 0d2h                      ; octave
	defb 0a3h,081h
	defb 0d8h                      ; slide_off
	defb 0f2h,001h                 ; morph_bit3
	defb 0eah,00bh                 ; volume
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,089h,017h,0b1h       ; adsr
	defb 0f0h,005h,051h            ; pitch_env
	defb 0dbh,003h                 ; min_volume
	defb 0d2h                      ; octave
	defb 07fh
	defb 0f8h,00dh                 ; wave
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 07fh
	defb 0eah,002h                 ; volume
	defb 07fh,077h
	defb 0dch                      ; min_volume_off
	defb 0f0h,000h                 ; pitch_env
	defb 0fch,002h                 ; loop_to
	defw song_70_loop_4
	defb 0fdh                      ; jump
	defw song_70_scc_3
; AEEDh. Song 70h, SCC 4 stream.
song_70_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,01dh                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,009h,047h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 001h,081h,072h,032h,051h
	defb 0d0h                      ; octave
	defb 001h
	defb 0d1h                      ; octave
	defb 081h,001h,081h,072h,032h,031h
	defb 0fbh,002h                 ; repeat
; AF0Bh. Loop or jump target in song 70h.
song_70_loop_5:
	defb 0f8h,007h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,089h,017h,0d1h       ; adsr
	defb 0f0h,005h,051h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 000h,010h,08fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 088h
	defb 0f0h,001h,051h            ; pitch_env
	defb 0eah,00ah                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,017h,0d1h       ; adsr
	defb 050h,070h,080h,070h,030h,00fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 003h
	defb 0eah,002h                 ; volume
	defb 003h
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,00ah                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,089h,017h,0d1h       ; adsr
	defb 000h,010h,08fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 088h
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,00ah                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,089h,017h,0d1h       ; adsr
	defb 050h,070h,080h,070h,030h
	defb 0d1h                      ; octave
	defb 00fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 003h
	defb 0eah,002h                 ; volume
	defb 003h
	defb 0eah,00ah                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,089h,017h,0d1h       ; adsr
	defb 0f0h,005h,051h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 020h,030h,0afh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0a8h
	defb 0f0h,001h,051h            ; pitch_env
	defb 0eah,00ah                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,017h,0d1h       ; adsr
	defb 070h,090h,0a0h,090h,050h,02fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 023h
	defb 0eah,002h                 ; volume
	defb 023h
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,00ah                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,089h,017h,0d1h       ; adsr
	defb 020h,070h,0a0h,091h,050h
	defb 0d1h                      ; octave
	defb 02fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 023h
	defb 0eah,00ah                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,089h,017h,0d1h       ; adsr
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h,090h,07fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 078h
	defb 0f8h,009h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0edh,034h                 ; adsr_attack
	defb 0ebh,089h,017h,0b1h       ; adsr
	defb 0f0h,005h,051h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 06bh,030h,050h,060h,080h,06bh,06bh,030h
	defb 050h,060h,080h,0a2h,082h,063h,051h
	defb 0fbh,002h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,00dh                 ; wave
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,045h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,050h,080h,000h,071h,000h,031h,000h
	defb 050h,000h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,000h,050h,080h,000h,071h
	defb 000h,031h,000h,030h,050h
	defb 0fbh,002h                 ; repeat
	defb 0fch,002h                 ; loop_to
	defw song_70_loop_5
	defb 0fdh                      ; jump
	defw song_70_scc_4
; B025h. Song 70h, SCC 5 stream.
song_70_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,009h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,009h,047h,001h       ; adsr
	defb 0c0h
	defb 0d1h                      ; octave
	defb 051h,002h,002h,001h,001h,0a1h,071h,051h
	defb 002h,002h,001h,051h,051h,002h,002h,001h
	defb 001h,0a1h,071h,051h,002h,002h,001h,050h
; B049h. Loop or jump target in song 70h.
song_70_loop_6:
	defb 0dbh,002h                 ; min_volume
	defb 0c2h
	defb 0eeh,081h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0f0h,005h,051h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 000h,010h,08fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 088h
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 050h,070h,080h,070h,030h,00fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 003h
	defb 0eah,001h                 ; volume
	defb 003h
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 000h,010h,08fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 088h
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 050h,070h,080h,070h,030h
	defb 0d1h                      ; octave
	defb 00fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 003h
	defb 0eah,001h                 ; volume
	defb 003h
	defb 0dbh,002h                 ; min_volume
	defb 0eeh,081h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0f0h,005h,051h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 020h,030h,0afh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0a8h
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 070h,090h,0a0h,090h,050h,02fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 023h
	defb 0eah,001h                 ; volume
	defb 023h
	defb 0f0h,005h,051h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 020h,070h,0a0h,091h,050h
	defb 0d1h                      ; octave
	defb 02fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 023h
	defb 0eah,005h                 ; volume
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h,090h,07fh
	defb 0f0h,005h,001h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 078h
	defb 0eeh,082h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,014h,0f1h       ; adsr
	defb 0f0h,005h,051h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 06bh,030h,050h,060h,080h,06bh,06bh,030h
	defb 050h,060h,080h,0a2h,082h,063h,051h,06bh
	defb 030h,050h,060h,080h,06bh,06bh,030h,050h
	defb 060h,080h,0a2h,082h,062h
	defb 0dch                      ; min_volume_off
	defb 0efh                      ; detune_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d9h,0d6h,030h,002h       ; glide
	defb 0eah,00eh                 ; volume
	defb 0ebh,01ah,027h,004h       ; adsr
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 050h
	defb 0d4h                      ; octave
	defb 050h
	defb 0d5h                      ; octave
	defb 050h
	defb 0d4h                      ; octave
	defb 000h,032h
	defb 0d5h                      ; octave
	defb 052h,031h,051h,081h,052h,052h,031h,011h
	defb 031h
	defb 0fbh,002h                 ; repeat
	defb 0d8h                      ; slide_off
	defb 0fch,002h                 ; loop_to
	defw song_70_loop_6
	defb 0fdh                      ; jump
	defw song_70_scc_5
; B165h. Song 71h, PSG A stream.
song_71_psg_a:
	defb 0feh,004h                 ; mode
	defb 0d1h                      ; octave
	defb 0e9h,00bh                 ; tempo
	defb 060h,070h,080h,094h
	defb 0d0h                      ; octave
	defb 013h,013h
	defb 0d1h                      ; octave
	defb 097h
	defb 0e9h,001h                 ; tempo
	defb 06eh,06dh,07eh,07eh,08dh,09eh
	defb 0e9h,00bh                 ; tempo
	defb 061h,085h
	defb 0d0h                      ; octave
	defb 013h,011h
	defb 0d1h                      ; octave
	defb 060h,070h,083h
	defb 0d0h                      ; octave
	defb 013h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 06eh,07dh,07eh,08eh,08dh,09eh
	defb 0d1h                      ; octave
	defb 0e9h,00bh                 ; tempo
	defb 060h,070h,080h,094h
	defb 0d0h                      ; octave
	defb 013h,013h
	defb 0d1h                      ; octave
	defb 097h
	defb 0e9h,001h                 ; tempo
	defb 06eh,06dh,07eh,07eh,08dh,09eh
	defb 0e9h,00bh                 ; tempo
	defb 061h,085h
	defb 0d0h                      ; octave
	defb 013h,011h
	defb 0d1h                      ; octave
	defb 060h,070h,083h
	defb 0d0h                      ; octave
	defb 013h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 06eh,07dh,08eh,062h,062h,063h,063h,075h
	defb 075h,085h,085h,095h
	defb 0e9h,00bh                 ; tempo
	defb 0d1h                      ; octave
	defb 091h
	defb 0d0h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 093h
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 0b1h,0a1h
	defb 0d1h                      ; octave
	defb 093h
	defb 0fbh,006h                 ; repeat
	defb 0d0h                      ; octave
	defb 0b1h,0a1h
	defb 0d1h                      ; octave
	defb 061h,081h,095h
	defb 0e9h,001h                 ; tempo
	defb 064h,065h,074h,085h
	defb 0e9h,00bh                 ; tempo
	defb 091h
	defb 0d0h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 093h
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 0b1h,0a1h
	defb 0d1h                      ; octave
	defb 093h
	defb 0fbh,006h                 ; repeat
	defb 0d0h                      ; octave
	defb 0b1h,0a1h
	defb 0d1h                      ; octave
	defb 071h,081h,097h
	defb 0fdh                      ; jump
	defw song_71_psg_a
; B1F7h. Song 71h, PSG B stream.
song_71_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,00bh                 ; tempo
	defb 0c0h
	defb 0eeh,081h                 ; detune
	defb 0f0h,007h,042h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0d9h,0d6h,001h,007h       ; glide
	defb 0edh,083h                 ; adsr_attack
	defb 0ebh,087h,017h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 02fh,01fh,02fh,01eh,0c0h
	defb 0eeh,081h                 ; detune
	defb 0f0h,007h,042h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0d9h,0d6h,001h,007h       ; glide
	defb 0edh,083h                 ; adsr_attack
	defb 0ebh,087h,017h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 04fh,03fh,04fh,03eh
	defb 0f5h                      ; mark
	defb 0e9h,001h                 ; tempo
	defb 0c6h
	defb 0eeh,082h                 ; detune
	defb 0e9h,00bh                 ; tempo
	defb 0eah,005h                 ; volume
	defb 0f0h,007h,033h            ; pitch_env
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,089h,017h,0a1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0c3h
	defb 0d3h                      ; octave
	defb 0a1h,0b5h,0a1h
	defb 0d2h                      ; octave
	defb 045h
	defb 0d3h                      ; octave
	defb 0a1h
	defb 0d2h                      ; octave
	defb 09dh
	defb 0d3h                      ; octave
	defb 0a1h,0b5h,0a1h
	defb 0d2h                      ; octave
	defb 045h
	defb 0d3h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 019h
	defb 0dch                      ; min_volume_off
	defb 0eah,006h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 0f0h,007h,061h            ; pitch_env
	defb 0ebh,007h,017h,002h       ; adsr
	defb 0d1h                      ; octave
	defb 096h,057h,016h
	defb 0d2h                      ; octave
	defb 096h,057h,016h
	defb 0d3h                      ; octave
	defb 096h,057h,016h
	defb 0d4h                      ; octave
	defb 096h,057h
	defb 0fbh,002h                 ; repeat
	defb 0d8h                      ; slide_off
	defb 0efh                      ; detune_off
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_71_psg_b
; B27Ah. Song 71h, SCC 2 stream.
song_71_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,048h,005h,001h,009h  ; wave_morph
	defb 0e9h,00bh                 ; tempo
	defb 0f0h,007h,02fh            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,04ch,051h       ; adsr
	defb 0d3h                      ; octave
	defb 0c7h,0a0h,080h,080h,02ch
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,039h,0b1h       ; adsr
	defb 0f0h,007h,032h            ; pitch_env
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 010h,07dh
	defb 0f0h,001h,02fh            ; pitch_env
	defb 0ebh,00ah,04ch,051h       ; adsr
	defb 0d3h                      ; octave
	defb 0a0h,080h,080h,02ch
	defb 0f0h,007h,032h            ; pitch_env
	defb 0ebh,089h,039h,0b1h       ; adsr
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 010h,07dh
	defb 0f1h,048h,005h,001h,009h  ; wave_morph
	defb 0f0h,007h,02fh            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,04ch,051h       ; adsr
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 0a0h,0a0h,04ch
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,039h,0b1h       ; adsr
	defb 0f0h,007h,032h            ; pitch_env
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 030h,09dh
	defb 0f0h,001h,02fh            ; pitch_env
	defb 0ebh,00ah,04ch,051h       ; adsr
	defb 0d2h                      ; octave
	defb 000h
	defb 0d3h                      ; octave
	defb 0a0h,0a0h,04ch
	defb 0ebh,089h,039h,0b1h       ; adsr
	defb 0f0h,007h,032h            ; pitch_env
	defb 0d2h                      ; octave
	defb 090h
	defb 0d1h                      ; octave
	defb 030h,099h
	defb 0f9h                      ; call
	defw song_71_phrase_1
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,00fh            ; pitch_env
	defb 0e9h,00bh                 ; tempo
	defb 013h
	defb 0f9h                      ; call
	defw song_71_phrase_1
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_71_scc_2
; B306h. Song 71h, SCC 3 stream.
song_71_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,00ah,047h,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 090h
	defb 0d4h                      ; octave
	defb 030h
	defb 0d5h                      ; octave
	defb 080h
	defb 0d4h                      ; octave
	defb 020h,0c9h
	defb 0d4h                      ; octave
	defb 030h,000h,077h
	defb 0e9h,001h                 ; tempo
	defb 06eh,07dh,08eh,02eh,03dh
	defb 0d5h                      ; octave
	defb 0beh
	defb 0e9h,00bh                 ; tempo
	defb 0d5h                      ; octave
	defb 081h
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,00ah,04bh,051h       ; adsr
	defb 08bh
	defb 0dbh,002h                 ; min_volume
	defb 0ebh,00ah,047h,091h       ; adsr
	defb 0d4h                      ; octave
	defb 090h,080h,077h
	defb 0e9h,001h                 ; tempo
	defb 06eh,0bdh,05eh,0aeh,04dh,09eh
	defb 0e9h,00bh                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,00ah,047h,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0b0h
	defb 0d4h                      ; octave
	defb 050h
	defb 0d5h                      ; octave
	defb 0a0h
	defb 0d4h                      ; octave
	defb 040h,0c9h
	defb 0d4h                      ; octave
	defb 050h,020h,097h
	defb 0e9h,001h                 ; tempo
	defb 08eh
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,00ah,04bh,051h       ; adsr
	defb 09dh
	defb 0dbh,002h                 ; min_volume
	defb 0ebh,00ah,047h,091h       ; adsr
	defb 0aeh,04eh,05dh,01eh
	defb 0e9h,00bh                 ; tempo
	defb 0d5h                      ; octave
	defb 0a1h,0a1h,0c9h
	defb 0d4h                      ; octave
	defb 0b0h,0a0h,097h
	defb 0e9h,001h                 ; tempo
	defb 08eh
	defb 0d3h                      ; octave
	defb 01dh
	defb 0d4h                      ; octave
	defb 07eh
	defb 0d3h                      ; octave
	defb 00eh
	defb 0d4h                      ; octave
	defb 06dh,0beh
	defb 0f8h,01ch                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,06ah,071h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d5h                      ; octave
	defb 0f5h                      ; mark
	defb 031h,035h
	defb 0fbh,008h                 ; repeat
	defb 067h
	defb 0f5h                      ; mark
	defb 031h,035h
	defb 0fbh,008h                 ; repeat
	defb 067h
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_71_scc_3
; B3A5h. Song 71h, SCC 4 stream.
song_71_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0f0h,007h,042h            ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0d9h,0d6h,001h,004h       ; glide
	defb 0edh,094h                 ; adsr_attack
	defb 0ebh,087h,027h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 08fh,07fh,08fh,07fh
	defb 0f0h,007h,042h            ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0d9h,0d6h,001h,004h       ; glide
	defb 0edh,094h                 ; adsr_attack
	defb 0ebh,087h,027h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 0afh,09fh,0afh,09fh
	defb 0d8h                      ; slide_off
	defb 0d9h,0d6h,004h,002h       ; glide
	defb 0f0h,007h,032h            ; pitch_env
	defb 0eah,00ah                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,089h,047h,0a1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0c3h
	defb 0d2h                      ; octave
	defb 071h,085h,071h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 06dh
	defb 0d2h                      ; octave
	defb 071h,085h,071h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 0a9h
	defb 0d0h                      ; octave
	defb 01bh
	defb 0d2h                      ; octave
	defb 071h,085h,071h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 06dh
	defb 0d2h                      ; octave
	defb 071h,085h,071h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 0a9h
	defb 0d0h                      ; octave
	defb 017h
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_71_scc_4
; B41Bh. Song 71h, SCC 5 stream.
song_71_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,00bh                 ; tempo
	defb 0f0h,007h,042h            ; pitch_env
	defb 0eah,007h                 ; volume
	defb 0d9h,0d6h,001h,007h       ; glide
	defb 0edh,084h                 ; adsr_attack
	defb 0ebh,087h,027h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 02fh,01fh,02fh,01fh
	defb 0f0h,007h,042h            ; pitch_env
	defb 0edh,094h                 ; adsr_attack
	defb 0eah,007h                 ; volume
	defb 0d9h,0d6h,001h,004h       ; glide
	defb 0ebh,087h,027h,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d1h                      ; octave
	defb 04fh,03fh,04fh,03fh
	defb 0d8h                      ; slide_off
	defb 0eeh,001h                 ; detune
	defb 0d9h,0d6h,004h,002h       ; glide
	defb 0f0h,007h,031h            ; pitch_env
	defb 0eah,006h                 ; volume
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,089h,017h,0f1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0c5h
	defb 0d2h                      ; octave
	defb 071h,085h,071h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 06dh
	defb 0d2h                      ; octave
	defb 071h,085h,071h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 0a9h
	defb 0d0h                      ; octave
	defb 01bh
	defb 0d2h                      ; octave
	defb 071h,085h,071h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 06dh
	defb 0d2h                      ; octave
	defb 071h,085h,071h
	defb 0d1h                      ; octave
	defb 015h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 0a9h
	defb 0d0h                      ; octave
	defb 015h
	defb 0efh                      ; detune_off
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_71_scc_5
; B492h. Phrase called (F9h) by song 71h. Ends with FAh (return).
song_71_phrase_1:
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0e9h,00bh                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0f0h,007h,033h            ; pitch_env
	defb 0edh,023h                 ; adsr_attack
	defb 0ebh,089h,047h,0a1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d3h                      ; octave
	defb 0a1h,0b5h,0a1h
	defb 0d2h                      ; octave
	defb 045h
	defb 0d3h                      ; octave
	defb 0a1h
	defb 0d2h                      ; octave
	defb 09dh
	defb 0d3h                      ; octave
	defb 0a1h,0b5h,0a1h
	defb 0d2h                      ; octave
	defb 045h
	defb 0d3h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 019h
	defb 0f8h,052h                 ; wave
	defb 0dch                      ; min_volume_off
	defb 0eah,006h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 0f0h,007h,061h            ; pitch_env
	defb 0edh,015h                 ; adsr_attack
	defb 0ebh,08ah,007h,004h       ; adsr
	defb 0d1h                      ; octave
	defb 096h,057h,016h
	defb 0d2h                      ; octave
	defb 096h,057h,016h
	defb 0d3h                      ; octave
	defb 096h,057h,016h
	defb 0d4h                      ; octave
	defb 096h,057h,016h
	defb 0fah                      ; return
; B4D9h. Song 72h, PSG A stream.
song_72_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 000h,000h,003h,000h,000h,000h,000h,009h
	defb 003h,001h
	defb 0fbh,008h                 ; repeat
	defb 001h,001h,001h,001h,001h,001h,001h,001h
	defb 0f5h                      ; mark
	defb 000h,000h,003h,000h,000h,000h,000h,009h
	defb 003h,001h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 0b0h
	defb 0d1h                      ; octave
	defb 000h,003h,000h,000h,001h,001h,000h,000h
	defb 001h
	defb 0fbh,008h                 ; repeat
	defb 0fdh                      ; jump
	defw song_72_psg_a
; B512h. Song 72h, PSG B stream.
song_72_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0ebh,003h,017h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0c0h
	defb 0d1h                      ; octave
	defb 001h,051h,081h,001h,071h,031h,001h,051h
	defb 081h,001h,071h
	defb 0d0h                      ; octave
	defb 001h
	defb 0d1h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 001h,051h,081h,001h,071h,031h,001h,051h
	defb 081h,001h,031h,051h,070h
	defb 0fbh,002h                 ; repeat
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0ebh,003h,017h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0c0h
	defb 0d1h                      ; octave
	defb 021h,071h,0a1h,021h,091h,051h,021h,071h
	defb 0a1h,021h,091h
	defb 0d0h                      ; octave
	defb 021h,001h
	defb 0d1h                      ; octave
	defb 021h,071h,0a1h,021h,091h,051h,021h,071h
	defb 0a1h,021h,051h,071h,090h
	defb 0fbh,002h                 ; repeat
	defb 0eah,006h                 ; volume
	defb 0c1h
	defb 0ebh,007h,013h,002h       ; adsr
	defb 0f0h,007h,013h            ; pitch_env
	defb 0d3h                      ; octave
	defb 085h,0a5h
	defb 0d2h                      ; octave
	defb 001h
	defb 0eah,00ah                 ; volume
	defb 0ebh,019h,027h,004h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,014h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 071h,073h,073h,073h,071h,073h,053h,0a1h
	defb 0fbh,004h                 ; repeat
	defb 0ebh,019h,027h,004h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,011h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 001h,003h,003h,003h,001h,003h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 031h
	defb 0fbh,004h                 ; repeat
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,025h,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,003h,001h            ; slide_up
	defb 0f0h,007h,022h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0c0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h,030h,020h,000h,000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 007h,000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h,030h,020h,000h,000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 056h
	defb 0fbh,002h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0efh                      ; detune_off
	defb 0fdh                      ; jump
	defw song_72_psg_b
; B5E0h. Song 72h, SCC 2 stream.
song_72_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,00ah,025h,001h,004h  ; wave_morph
	defb 0e9h,006h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,019h,037h,031h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 051h,053h,053h,053h,051h,053h,083h,0a1h
	defb 051h,053h,053h,053h,051h,053h,013h,031h
	defb 0fbh,002h                 ; repeat
	defb 0f1h,00ah,025h,001h,004h  ; wave_morph
	defb 0ebh,019h,037h,031h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 071h,073h,073h,073h,071h,073h,0a3h
	defb 0d3h                      ; octave
	defb 001h
	defb 0d4h                      ; octave
	defb 071h,073h,073h,073h,071h,073h,033h,051h
	defb 0fbh,002h                 ; repeat
	defb 055h,075h,083h
	defb 0f1h,00ah,025h,001h,004h  ; wave_morph
	defb 0eah,00fh                 ; volume
	defb 0ebh,019h,037h,031h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 001h,003h,003h,003h,001h,003h,023h,031h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 051h,053h,053h,053h,051h,053h,073h,081h
	defb 0fbh,004h                 ; repeat
	defb 0f1h,00dh,028h,001h,00ah  ; wave_morph
	defb 0ebh,019h,037h,061h       ; adsr
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 00fh,01fh,00fh,01fh
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_72_scc_2
; B65Ch. Song 72h, SCC 3 stream.
song_72_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,052h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0ebh,01ah,037h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 001h,051h,081h,001h,071h,031h,001h,051h
	defb 081h,001h,071h
	defb 0d0h                      ; octave
	defb 001h
	defb 0d1h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 001h,051h,081h,001h,071h,031h,001h,051h
	defb 081h,001h,031h,051h,071h
	defb 0fbh,002h                 ; repeat
	defb 0ebh,01ah,037h,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 021h,071h,0a1h,021h,091h,051h,021h,071h
	defb 0a1h,021h,091h
	defb 0d0h                      ; octave
	defb 021h,001h
	defb 0d1h                      ; octave
	defb 021h,071h,0a1h,021h,091h,051h,021h,071h
	defb 0a1h,021h,051h,071h,091h
	defb 0fbh,002h                 ; repeat
	defb 0f8h,00dh                 ; wave
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,037h,071h       ; adsr
	defb 0f0h,007h,003h            ; pitch_env
	defb 0d6h,010h,001h            ; slide_up
	defb 0d3h                      ; octave
	defb 085h,0a5h
	defb 0d2h                      ; octave
	defb 003h
	defb 0d8h                      ; slide_off
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,03ch,003h       ; adsr
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,007h,005h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 001h,003h,003h,003h,001h,003h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 031h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0ebh,019h,03ch,003h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f0h,005h,001h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 051h,053h,053h,053h,051h,053h,033h,081h
	defb 0fbh,004h                 ; repeat
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,052h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0ebh,01ah,047h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,050h,0a0h
	defb 0d0h                      ; octave
	defb 030h,080h,030h
	defb 0d1h                      ; octave
	defb 0a0h,050h,000h
	defb 0d2h                      ; octave
	defb 070h
	defb 0d1h                      ; octave
	defb 000h,050h,0a0h,050h,0a0h
	defb 0d1h                      ; octave
	defb 030h,000h,050h,080h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 080h,050h,000h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 080h
	defb 0d1h                      ; octave
	defb 000h,050h,080h,050h,080h
	defb 0d0h                      ; octave
	defb 000h
	defb 0fbh,004h                 ; repeat
	defb 0fdh                      ; jump
	defw song_72_scc_3
; B733h. Song 72h, SCC 4 stream.
song_72_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,047h,0e1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,007h,032h            ; pitch_env
	defb 0d2h                      ; octave
	defb 058h,070h,080h,070h,030h,008h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h,031h,058h,070h,080h,070h,030h,000h
	defb 0d1h                      ; octave
	defb 00bh
	defb 0f8h,009h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0edh,01bh                 ; adsr_attack
	defb 0ebh,089h,047h,0e1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,007h,033h            ; pitch_env
	defb 0d2h                      ; octave
	defb 078h,090h,0a0h,090h,050h,028h,000h,020h
	defb 051h,078h,090h,0a0h,090h,050h,020h
	defb 0d1h                      ; octave
	defb 02bh
	defb 0f8h,002h                 ; wave
	defb 0ebh,009h,048h,031h       ; adsr
	defb 0d2h                      ; octave
	defb 050h,070h,080h,070h,0a0h,080h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0eah,00ah                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,047h,0e1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 002h,036h,020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 020h,002h,076h,050h,030h,050h,021h,030h
	defb 0dbh,002h                 ; min_volume
	defb 00fh
	defb 0dch                      ; min_volume_off
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,002h            ; pitch_env
	defb 001h
	defb 0eah,00ch                 ; volume
	defb 0ebh,009h,048h,031h       ; adsr
	defb 0d9h,0d6h,004h,001h       ; glide
	defb 0f0h,007h,032h            ; pitch_env
	defb 000h,020h,030h,050h,070h
	defb 0eeh,081h                 ; detune
	defb 0eah,00ah                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,047h,0e1h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 052h,086h,070h,030h,070h,052h
	defb 0d0h                      ; octave
	defb 006h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,070h,080h
	defb 0dbh,002h                 ; min_volume
	defb 05fh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,002h            ; pitch_env
	defb 052h
	defb 0eah,009h                 ; volume
	defb 0edh,019h                 ; adsr_attack
	defb 0ebh,089h,047h,0e1h       ; adsr
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d6h,002h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 051h,071h,080h
	defb 0efh                      ; detune_off
	defb 0eah,009h                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,085h,037h,0e1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,007h,022h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h,030h,020h,000h,000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 007h,000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h,030h,020h,000h,000h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 057h
	defb 0fbh,002h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_72_scc_4
; B839h. Song 72h, SCC 5 stream.
song_72_scc_5:
	defb 0feh,001h                 ; mode
	defb 0dbh,001h                 ; min_volume
	defb 0e9h,00ch                 ; tempo
	defb 0c0h
	defb 0eeh,081h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,015h,0f1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,007h,033h            ; pitch_env
	defb 0d2h                      ; octave
	defb 058h,070h,080h,070h,030h,008h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 000h,031h,058h,070h,080h,070h,030h,000h
	defb 0d1h                      ; octave
	defb 00ah
	defb 0dch                      ; min_volume_off
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0ebh,007h,015h,0f1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,007h,033h            ; pitch_env
	defb 0d2h                      ; octave
	defb 078h,090h,0a0h,090h,050h,028h,000h,020h
	defb 051h,078h,090h,0a0h,090h,050h,020h
	defb 0d1h                      ; octave
	defb 029h
	defb 0ebh,003h,038h,002h       ; adsr
	defb 0c0h
	defb 0d2h                      ; octave
	defb 050h,070h,080h,070h,0a0h,080h
	defb 0d1h                      ; octave
	defb 000h,0c0h
	defb 0dbh,002h                 ; min_volume
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,015h,0f1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 002h,036h,020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 020h,002h,076h,050h,030h,050h,021h,030h
	defb 0dbh,002h                 ; min_volume
	defb 00fh
	defb 0dch                      ; min_volume_off
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,002h            ; pitch_env
	defb 001h
	defb 0eah,005h                 ; volume
	defb 0ebh,003h,038h,002h       ; adsr
	defb 0d9h,0d6h,004h,001h       ; glide
	defb 0f0h,007h,032h            ; pitch_env
	defb 000h,020h,030h,050h
	defb 0dch                      ; min_volume_off
	defb 0efh                      ; detune_off
	defb 0c0h
	defb 0dbh,002h                 ; min_volume
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,015h,0f1h       ; adsr
	defb 0d6h,002h,001h            ; slide_up
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 052h,086h,070h,030h,070h,052h
	defb 0d0h                      ; octave
	defb 006h
	defb 0d1h                      ; octave
	defb 0a0h,080h,070h,070h,080h,05fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,002h            ; pitch_env
	defb 052h
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,015h,0f1h       ; adsr
	defb 0f0h,007h,031h            ; pitch_env
	defb 0d6h,002h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 051h,071h
	defb 0dch                      ; min_volume_off
	defb 0eah,009h                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,085h,037h,0e1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,023h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 070h,050h,070h,0a0h,090h,070h,070h,050h
	defb 087h,070h,050h,070h,0a0h,090h,070h,070h
	defb 050h
	defb 0d1h                      ; octave
	defb 007h
	defb 0fbh,002h                 ; repeat
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0fdh                      ; jump
	defw song_72_scc_5
; B930h. Song 73h, PSG A stream.
song_73_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b3h,0a1h,0b7h,0b1h,0b7h,0a1h,0b5h,0b1h
	defb 0b5h,0a1h,0bbh
	defb 0d1h                      ; octave
	defb 081h,060h,070h,080h,080h,091h,091h
	defb 0e9h,001h                 ; tempo
	defb 062h,063h,062h,063h,072h,073h,072h,073h
	defb 082h,083h,082h,083h,092h,09ah
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 0b3h,0a1h,0b7h,0b1h,0b7h,0a1h,0bfh,0a1h
	defb 0bdh
	defb 0d1h                      ; octave
	defb 080h,080h,083h,080h,080h,080h,080h,091h
	defb 091h
	defb 0feh,004h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 083h,060h,060h,070h,070h,071h,081h,081h
	defb 060h,070h
	defb 0fbh,007h                 ; repeat
	defb 081h,081h,060h,060h,070h,080h,081h,081h
	defb 081h,060h,070h
	defb 0feh,004h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0d1h                      ; octave
	defb 0f5h                      ; mark
	defb 083h,060h,060h,070h,070h,081h,081h,081h
	defb 060h,070h
	defb 0fbh,003h                 ; repeat
	defb 081h,081h,060h,070h,080h,090h,081h,091h
	defb 060h,060h,070h,080h,093h
	defb 0d0h                      ; octave
	defb 0a0h,0a0h,0a0h,0a0h,0a7h
	defb 0d1h                      ; octave
	defb 093h
	defb 0d0h                      ; octave
	defb 0a3h
	defb 0d1h                      ; octave
	defb 093h
	defb 0d0h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 060h,070h,083h,060h,060h,070h,070h,081h
	defb 081h,081h,060h,070h,081h,081h,081h,081h
	defb 060h,060h,070h,070h,080h,080h,090h,090h
	defb 0e9h,00eh                 ; tempo
	defb 0d0h                      ; octave
	defb 0abh
	defb 0ffh                      ; end
; B9D6h. Song 73h, PSG B stream.
song_73_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0c1h
	defb 0eeh,081h                 ; detune
	defb 0d9h,0d6h,001h,001h       ; glide
	defb 0eah,005h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,047h,021h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,050h,020h,070h,000h,050h,020h,070h
	defb 000h,050h,020h,070h,000h,050h,020h,070h
	defb 0fbh,007h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 030h,000h,050h
	defb 0fbh,006h                 ; repeat
	defb 070h,080h,0a0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0edh,006h                 ; adsr_attack
	defb 0eah,007h                 ; volume
	defb 0ebh,089h,03ah,0d1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,004h,002h            ; slide_up
	defb 0f0h,007h,052h            ; pitch_env
	defb 0d2h                      ; octave
	defb 00bh,033h,0afh,090h
	defb 0e9h,00eh                 ; tempo
	defb 07eh
	defb 0e9h,007h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,003h            ; pitch_env
	defb 070h
	defb 0eah,007h                 ; volume
	defb 0ebh,089h,03ah,0d1h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0f0h,007h,052h            ; pitch_env
	defb 00bh,033h,0ach
	defb 0d1h                      ; octave
	defb 002h
	defb 0d2h                      ; octave
	defb 090h,070h,050h
	defb 0e9h,00eh                 ; tempo
	defb 07ch
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0c1h
	defb 0eeh,001h                 ; detune
	defb 0edh,017h                 ; adsr_attack
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,01bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,007h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 082h
	defb 0d1h                      ; octave
	defb 000h,077h,033h,022h
	defb 0d2h                      ; octave
	defb 070h,0a7h
	defb 0d1h                      ; octave
	defb 053h
	defb 0e9h,002h                 ; tempo
	defb 039h
	defb 0d2h                      ; octave
	defb 083h
	defb 0d1h                      ; octave
	defb 004h,053h,0a4h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 003h,023h
	defb 0d1h                      ; octave
	defb 073h
	defb 0e9h,002h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 074h
	defb 0eah,008h                 ; volume
	defb 0ebh,087h,01bh,091h       ; adsr
	defb 0d0h                      ; octave
	defb 023h
	defb 0d1h                      ; octave
	defb 074h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 027h
	defb 0d2h                      ; octave
	defb 002h,030h,0a5h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0a1h,087h,0a7h
	defb 0e9h,00eh                 ; tempo
	defb 0d1h                      ; octave
	defb 02eh
	defb 0d4h                      ; octave
	defb 007h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 001h
	defb 0ffh                      ; end
; BAADh. Song 73h, SCC 2 stream.
song_73_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,014h,028h,001h,00ah  ; wave_morph
	defb 0e9h,007h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0f0h,00ah,03fh            ; pitch_env
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0f0h,009h,071h            ; pitch_env
	defb 0d4h                      ; octave
	defb 03dh,021h,00fh
	defb 0d5h                      ; octave
	defb 0a1h
	defb 0e9h,00eh                 ; tempo
	defb 09fh
	defb 0f6h                      ; morph_off
	defb 0f8h,028h                 ; wave
	defb 0d8h                      ; slide_off
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 092h
	defb 0f1h,014h,028h,001h,00ah  ; wave_morph
	defb 0d6h,020h,002h            ; slide_up
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 0e9h,007h                 ; tempo
	defb 0d4h                      ; octave
	defb 03dh,021h,00dh
	defb 0d5h                      ; octave
	defb 0a1h,093h,071h
	defb 0e9h,00eh                 ; tempo
	defb 05fh
	defb 0f6h                      ; morph_off
	defb 0f8h,028h                 ; wave
	defb 0ech                      ; adsr_off
	defb 0d8h                      ; slide_off
	defb 0eah,002h                 ; volume
	defb 050h
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0feh,001h                 ; mode
	defb 0f8h,01ch                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,04bh,031h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 003h
	defb 0d5h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 003h
	defb 0d5h                      ; octave
	defb 073h
	defb 0fbh,007h                 ; repeat
	defb 0d4h                      ; octave
	defb 003h
	defb 0d5h                      ; octave
	defb 0a3h,083h,073h
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,01ch                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,009h,04bh,031h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 053h
	defb 0d4h                      ; octave
	defb 003h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 073h
	defb 0d4h                      ; octave
	defb 023h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 083h
	defb 0d4h                      ; octave
	defb 033h
	defb 0fbh,002h                 ; repeat
	defb 0d5h                      ; octave
	defb 0a3h
	defb 0d4h                      ; octave
	defb 053h
	defb 0d5h                      ; octave
	defb 0b3h
	defb 0d4h                      ; octave
	defb 073h
	defb 0f1h,014h,028h,001h,00ah  ; wave_morph
	defb 0dbh,002h                 ; min_volume
	defb 0ebh,009h,03bh,0b1h       ; adsr
	defb 00fh
	defb 0f6h                      ; morph_off
	defb 0f8h,01ch                 ; wave
	defb 0ebh,009h,04bh,031h       ; adsr
	defb 0d5h                      ; octave
	defb 087h,0a7h
	defb 0dch                      ; min_volume_off
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 003h
	defb 0d5h                      ; octave
	defb 073h
	defb 0fbh,004h                 ; repeat
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,009h,02bh,0b1h       ; adsr
	defb 0d5h                      ; octave
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 001h
	defb 0ffh                      ; end
; BB73h. Song 73h, SCC 3 stream.
song_73_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,016h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0d9h,0d6h,001h,001h       ; glide
	defb 0eah,006h                 ; volume
	defb 0edh,025h                 ; adsr_attack
	defb 0ebh,08ah,049h,021h       ; adsr
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 000h,050h,020h,070h,000h,050h,020h,070h
	defb 000h,050h,020h,070h,000h,050h,020h,070h
	defb 0fbh,007h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 030h,000h,050h
	defb 0fbh,006h                 ; repeat
	defb 070h,080h,0a0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h,050h,070h
	defb 0d8h                      ; slide_off
	defb 0dch                      ; min_volume_off
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0f0h,007h,052h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,02bh,091h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 021h,031h,0c1h
	defb 0eeh,002h                 ; detune
	defb 0e9h,00eh                 ; tempo
	defb 03eh
	defb 0efh                      ; detune_off
	defb 0e9h,007h                 ; tempo
	defb 0c7h
	defb 0eah,007h                 ; volume
	defb 0d6h,003h,002h            ; slide_up
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,027h,031h       ; adsr
	defb 0d2h                      ; octave
	defb 0a1h,071h,0c3h,0a1h,071h,0c3h,0a1h,071h
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,03bh,041h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 021h,031h,0c1h
	defb 0eeh,002h                 ; detune
	defb 0e9h,00eh                 ; tempo
	defb 03eh
	defb 0e9h,007h                 ; tempo
	defb 0c7h
	defb 0efh                      ; detune_off
	defb 0eah,007h                 ; volume
	defb 0d6h,003h,002h            ; slide_up
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,027h,031h       ; adsr
	defb 0d2h                      ; octave
	defb 0a1h
	defb 0d1h                      ; octave
	defb 001h
	defb 0f8h,002h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,03bh,041h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 031h,001h,0c3h,031h,051h,0c3h
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0feh,001h                 ; mode
	defb 0f8h,007h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,081h,038h,021h       ; adsr
	defb 0d9h,0d6h,001h,001h       ; glide
	defb 0d3h                      ; octave
	defb 050h,070h,080h,0a0h
	defb 0d2h                      ; octave
	defb 000h,020h,030h,050h,070h,080h,0a0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h,020h,000h,020h
	defb 0d2h                      ; octave
	defb 0a0h,070h,080h,0a0h
	defb 0d1h                      ; octave
	defb 020h,070h,090h,0a0h,090h,070h,090h,0a0h
	defb 070h,020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 000h
	defb 0d2h                      ; octave
	defb 0a0h,080h,0a0h
	defb 0d1h                      ; octave
	defb 000h,020h,030h,050h,070h,080h,0a0h
	defb 0d0h                      ; octave
	defb 000h,020h,030h,020h,000h,020h
	defb 0d1h                      ; octave
	defb 0a0h,050h,030h,020h
	defb 0d2h                      ; octave
	defb 0a0h,050h,0a0h,070h,020h,0a0h,070h
	defb 0d1h                      ; octave
	defb 020h
	defb 0d2h                      ; octave
	defb 0a0h
	defb 0d1h                      ; octave
	defb 070h
	defb 0d0h                      ; octave
	defb 020h
	defb 0f8h,002h                 ; wave
	defb 0ebh,009h,03bh,021h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 074h,083h,0a4h
	defb 0d1h                      ; octave
	defb 004h,023h,034h,054h,073h,084h,0a4h
	defb 0d0h                      ; octave
	defb 003h,024h
	defb 0e9h,007h                 ; tempo
	defb 031h,0c1h
	defb 0d6h,005h,002h            ; slide_up
	defb 0f0h,007h,052h            ; pitch_env
	defb 0dbh,001h                 ; min_volume
	defb 0ebh,009h,02bh,0d1h       ; adsr
	defb 0d3h                      ; octave
	defb 073h
	defb 0d2h                      ; octave
	defb 037h,057h
	defb 0dbh,002h                 ; min_volume
	defb 0ebh,009h,02bh,0c1h       ; adsr
	defb 0e9h,015h                 ; tempo
	defb 07fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 071h
	defb 0ffh                      ; end
; BCB7h. Song 73h, SCC 4 stream.
song_73_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,02bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,051h            ; pitch_env
	defb 0d1h                      ; octave
	defb 00dh,031h,0afh,091h
	defb 0e9h,00eh                 ; tempo
	defb 07fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,002h            ; pitch_env
	defb 072h
	defb 0d6h,010h,002h            ; slide_up
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,02bh,0b1h       ; adsr
	defb 0e9h,007h                 ; tempo
	defb 0f0h,007h,052h            ; pitch_env
	defb 0d1h                      ; octave
	defb 00dh
	defb 0d2h                      ; octave
	defb 031h,0adh,091h,071h,021h,051h
	defb 0e9h,00eh                 ; tempo
	defb 0d1h                      ; octave
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,003h            ; pitch_env
	defb 000h
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,02bh,091h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,004h,002h            ; slide_up
	defb 0f0h,007h,052h            ; pitch_env
	defb 0d2h                      ; octave
	defb 00bh,033h,0afh,090h
	defb 0e9h,00eh                 ; tempo
	defb 07eh
	defb 0e9h,007h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,003h            ; pitch_env
	defb 070h
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,02bh,091h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0f0h,007h,052h            ; pitch_env
	defb 00bh,033h,0ach
	defb 0d1h                      ; octave
	defb 002h
	defb 0d2h                      ; octave
	defb 090h,070h,050h
	defb 0e9h,00eh                 ; tempo
	defb 07dh
	defb 0e9h,007h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,007h,003h            ; pitch_env
	defb 070h
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,02bh,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,007h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 082h
	defb 0d1h                      ; octave
	defb 000h,077h,033h,022h
	defb 0d2h                      ; octave
	defb 070h,0a7h
	defb 0d1h                      ; octave
	defb 053h
	defb 0e9h,002h                 ; tempo
	defb 039h
	defb 0d2h                      ; octave
	defb 083h
	defb 0d1h                      ; octave
	defb 004h,053h,0a4h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 003h,023h
	defb 0d1h                      ; octave
	defb 073h
	defb 0e9h,002h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 074h
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,02bh,091h       ; adsr
	defb 0d0h                      ; octave
	defb 023h
	defb 0d1h                      ; octave
	defb 074h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 027h
	defb 0d2h                      ; octave
	defb 002h,030h,0a5h
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 001h
	defb 0d2h                      ; octave
	defb 0a1h,087h,0a7h
	defb 0e9h,015h                 ; tempo
	defb 0dbh,002h                 ; min_volume
	defb 0ebh,009h,02bh,0c1h       ; adsr
	defb 0d1h                      ; octave
	defb 02fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 021h
	defb 0ffh                      ; end
; BDA7h. Song 73h, SCC 5 stream.
song_73_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,0b1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,007h,051h            ; pitch_env
	defb 0d1h                      ; octave
	defb 00dh,031h,0afh,091h,075h
	defb 0efh                      ; detune_off
	defb 0eah,008h                 ; volume
	defb 0d6h,010h,002h            ; slide_up
	defb 0f0h,007h,053h            ; pitch_env
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 0d2h                      ; octave
	defb 001h,071h,031h,0a1h,071h
	defb 0d1h                      ; octave
	defb 021h
	defb 0e9h,00eh                 ; tempo
	defb 029h
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0e9h,007h                 ; tempo
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 0f0h,007h,052h            ; pitch_env
	defb 0d1h                      ; octave
	defb 00dh
	defb 0d2h                      ; octave
	defb 031h,0adh,091h,071h,021h,057h
	defb 0d3h                      ; octave
	defb 0efh                      ; detune_off
	defb 0d6h,010h,002h            ; slide_up
	defb 0f0h,007h,053h            ; pitch_env
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,03bh,091h       ; adsr
	defb 031h
	defb 0d2h                      ; octave
	defb 001h
	defb 0d3h                      ; octave
	defb 081h
	defb 0d2h                      ; octave
	defb 031h
	defb 0e9h,00eh                 ; tempo
	defb 078h
	defb 0dch                      ; min_volume_off
	defb 0d8h                      ; slide_off
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,02bh,091h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,004h,002h            ; slide_up
	defb 0f0h,007h,052h            ; pitch_env
	defb 0d2h                      ; octave
	defb 051h,071h,0c1h,077h
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 033h,0afh,090h
	defb 0e9h,00eh                 ; tempo
	defb 07dh
	defb 0e9h,007h                 ; tempo
	defb 0c0h
	defb 0efh                      ; detune_off
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,02bh,091h       ; adsr
	defb 0d2h                      ; octave
	defb 051h,071h,0c1h,077h
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,091h       ; adsr
	defb 033h,0ach
	defb 0d1h                      ; octave
	defb 002h
	defb 0d2h                      ; octave
	defb 090h,070h,050h,07eh
	defb 0efh                      ; detune_off
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,02bh,051h       ; adsr
	defb 0d3h                      ; octave
	defb 0a1h,071h,0c3h,0a1h
	defb 0d2h                      ; octave
	defb 001h
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0f0h,007h,051h            ; pitch_env
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,01bh,0d1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,009h,071h            ; pitch_env
	defb 0d2h                      ; octave
	defb 082h
	defb 0d1h                      ; octave
	defb 000h,077h,033h,022h
	defb 0d2h                      ; octave
	defb 070h,0a7h
	defb 0d1h                      ; octave
	defb 053h
	defb 0e9h,002h                 ; tempo
	defb 039h
	defb 0d2h                      ; octave
	defb 083h
	defb 0d1h                      ; octave
	defb 004h,053h,0a4h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 003h,023h
	defb 0d1h                      ; octave
	defb 073h
	defb 0e9h,002h                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 074h
	defb 0eah,006h                 ; volume
	defb 0ebh,009h,01bh,0d1h       ; adsr
	defb 0d0h                      ; octave
	defb 023h
	defb 0d1h                      ; octave
	defb 074h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 024h
	defb 0efh                      ; detune_off
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d2h                      ; octave
	defb 034h,053h,074h,094h,0a3h
	defb 0d1h                      ; octave
	defb 004h,024h,033h,054h,074h,083h,0a4h
	defb 0e9h,007h                 ; tempo
	defb 0d0h                      ; octave
	defb 001h,0c1h
	defb 0eeh,081h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0ebh,009h,01bh,0d1h       ; adsr
	defb 0d2h                      ; octave
	defb 071h
	defb 0d1h                      ; octave
	defb 001h
	defb 0efh                      ; detune_off
	defb 0f0h,007h,062h            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,02bh,091h       ; adsr
	defb 0d2h                      ; octave
	defb 007h,027h
	defb 0dbh,002h                 ; min_volume
	defb 0ebh,009h,02bh,0c1h       ; adsr
	defb 0e9h,015h                 ; tempo
	defb 0d2h                      ; octave
	defb 03fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 031h
	defb 0ffh                      ; end
; BEF2h. Song 7Eh, PSG A stream.
song_7e_psg_a:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0e9h,010h                 ; tempo
	defb 0f0h,007h,002h            ; pitch_env
	defb 0eah,005h                 ; volume
	defb 0dbh,002h                 ; min_volume
	defb 0edh,0f1h                 ; adsr_attack
	defb 0ebh,087h,013h,0f1h       ; adsr
	defb 0d0h                      ; octave
	defb 09fh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0d8h                      ; slide_off
	defb 09fh
	defb 0eah,001h                 ; volume
	defb 09fh,09fh
	defb 0fdh                      ; jump
	defw song_7e_psg_a
; BF12h. Song 7Eh, PSG B stream.
song_7e_psg_b:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0e9h,010h                 ; tempo
	defb 0f0h,007h,001h            ; pitch_env
	defb 0eeh,081h                 ; detune
	defb 0eah,003h                 ; volume
	defb 0dbh,002h                 ; min_volume
	defb 0edh,0f1h                 ; adsr_attack
	defb 0ebh,087h,013h,0f1h       ; adsr
	defb 0d0h                      ; octave
	defb 09fh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0d8h                      ; slide_off
	defb 09fh
	defb 0eah,001h                 ; volume
	defb 09fh,09fh
	defb 0fdh                      ; jump
	defw song_7e_psg_b
; BF34h. Song 7Eh, SCC 2 stream.
song_7e_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,089h,00dh,001h,00ch  ; wave_morph
	defb 0e9h,010h                 ; tempo
	defb 0f5h                      ; mark
	defb 0eah,00fh                 ; volume
	defb 0edh,066h                 ; adsr_attack
	defb 0ebh,087h,032h,006h       ; adsr
	defb 0d5h                      ; octave
	defb 09fh
	defb 0ech                      ; adsr_off
	defb 0eah,006h                 ; volume
	defb 09fh
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7e_scc_2
; BF51h. Song 7Eh, SCC 3 stream.
song_7e_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_bit3
	defb 0e9h,010h                 ; tempo
	defb 0eeh,0a0h                 ; detune
	defb 0c0h
	defb 0eah,009h                 ; volume
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,087h,032h,004h       ; adsr
	defb 0d5h                      ; octave
	defb 09fh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 09fh
	defb 0eah,009h                 ; volume
	defb 0edh,054h                 ; adsr_attack
	defb 0ebh,087h,032h,004h       ; adsr
	defb 0d5h                      ; octave
	defb 09fh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 09eh
	defb 0fdh                      ; jump
	defw song_7e_scc_3
; BF79h. Song 7Eh, SCC 4 stream.
song_7e_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,023h                 ; wave
	defb 0dbh,002h                 ; min_volume
	defb 0e9h,010h                 ; tempo
	defb 0d9h,0d6h,003h,003h       ; glide
	defb 0f0h,007h,053h            ; pitch_env
	defb 0eah,003h                 ; volume
	defb 0edh,0f1h                 ; adsr_attack
	defb 0ebh,087h,012h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 09fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 0d8h                      ; slide_off
	defb 09fh,09fh,09fh
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_7e_scc_4
; BFA0h. Song 7Eh, SCC 5 stream.
song_7e_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,023h                 ; wave
	defb 0e9h,010h                 ; tempo
	defb 0dbh,002h                 ; min_volume
	defb 0c0h
	defb 0eeh,082h                 ; detune
	defb 0d9h,0d6h,003h,003h       ; glide
	defb 0f0h,007h,053h            ; pitch_env
	defb 0eah,002h                 ; volume
	defb 0edh,0f1h                 ; adsr_attack
	defb 0ebh,087h,013h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 09fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0f0h,007h,003h            ; pitch_env
	defb 0d8h                      ; slide_off
	defb 09fh,09fh,09eh
	defb 0dch                      ; min_volume_off
	defb 0fdh                      ; jump
	defw song_7e_scc_5
; BFCAh. No header, call, or jump reaches these bytes.
unused_data:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,022h,022h,021h,01fh
	defb 0ffh,0f1h,000h,0f1h,0f0h,000h,000h,000h,000h,000h,000h,001h,014h,0f1h,010h,000h
	defb 000h,000h,000h,000h,000h,000h
