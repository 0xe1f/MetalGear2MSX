; Banks 10h to 13h at 4000h, 6000h, 8000h, and A000h. The C340h stub (sound_play_src) maps them together before it calls the sound driver
; at 4003h. Bank 10h is the driver, banks 11h and 12h hold the waveforms' tail, envelopes, song table, headers, and channel streams,
; and bank 13h is the A000h bank for song ids below 6Ah. song_banks swaps another bank into A000h for some higher ids: banks 14h to
; 17h, 37h, and 3Bh are their own modules (bank_14 and so on).


; ==== Bank 10h @ 4000h ====

; 4000h. Entry point. Jumps to sound_reset.
entry_reset:
	jp sound_reset
; 4003h. Entry point. Jumps to sound_play. A is the song id; the stubs through C340h load it.
entry_play:
	jp sound_play
; 4006h. Entry point. Jumps to sound_tick, the once-a-frame step.
entry_tick:
	jp sound_tick
; 4009h. Marks every SCC register as changed (scc_changed is FFFFh), sets the register shadows scc_shadow to 1, flushes them, and writes BFh to the PSG mixer.
sound_reset:
	ld hl,0ffffh
	ld (scc_changed),hl
	ld hl,scc_shadow
	ld de,scc_shadow+1
	ld (hl),001h
	ld bc,0000eh
	ldir
	call scc_flush
	ld a,0bfh
	jp psg_mixer_set
; 4024h. A is a song id. F0h to FBh are control codes (fade, stash, pause). Other ids find their header in the table at 65A9h and start its channels, unless a playing song has a higher priority.
sound_play:
	ld c,a
	ld (song_req),a
	call song_bank_select
	ld a,c
	cp 0f0h
	jp c,song_lookup
	cp 0f3h
	jp z,fade_cancel
	cp 0f4h
	jp z,fade_start_music
	cp 0f6h
	jp z,fade_start_all
	cp 0f7h
	jp z,fade_start_f7
	cp 0f8h
	jp z,fade_start_f8
	cp 0f9h
	jp z,fade_start_sfx
	cp 0fbh
	jp z,sound_resume
	cp 0fah
	jp z,sound_pause
	cp 0f1h
	jp z,sfx_unstash
	cp 0f2h
	call z,sfx_stash
; 4063h. Reads the song header: the type byte, the priority (into C) and the stream pointers. Type 10h starts only SCC 1, 30h starts PSG C and SCC 1, anything else goes on to song_check_prio.
song_lookup:
	ld hl,song_table
	add a,c
	ld e,a
	ld d,000h
	jp nc,song_lookup_read
	ld d,001h
song_lookup_read:
	add hl,de
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld a,(hl)
	ld b,a
	inc hl
	ld c,(hl)
	ex de,hl
	inc de
	cp 010h
	jp z,song_start_one
	cp 030h
	jp nz,song_check_prio
	ld a,(song_req)
	cp 040h
	jp nz,song_start_pair
	ld a,(psg_c)
	cp 040h
	ret z
; 4092h. Type 30h. Starts PSG C (psg_c+chan.priority) and SCC 1 (scc_1+chan.priority) if psg_c+chan.priority does not have a lower priority. Song 40h is not restarted while psg_c already plays it.
song_start_pair:
	ld a,c
	ld hl,psg_c+chan.priority
	cp (hl)
	ret c
	call chan_start
	ld hl,scc_1+chan.priority
	jp chan_start
; 40A1h. Types other than 10h and 30h. Returns when the priority in C is below the one of channel psg_a+chan.priority.
song_check_prio:
	ld a,c
	ld hl,psg_a+chan.priority
	cp (hl)
	ret c
	ld a,(song_req)
	cp 082h
	jp z,song_flag_set
	cp 088h
	jp nz,song_flag_clr
; 40B4h. Songs 82h and 88h set anthem_run to 1.
song_flag_set:
	ld a,001h
	ld (anthem_run),a
	jp song_begin
; 40BCh. Other songs clear anthem_run.
song_flag_clr:
	xor a
	ld (anthem_run),a
; 40C0h. Cancels a fade, then starts the channels of the song: type CFh takes six of them (not PSG C or SCC 1), anything else all eight.
song_begin:
	call fade_cancel
	ld a,b
	cp 0cfh
	jp nz,song_begin_all
	ld hl,psg_a+chan.priority
	call chan_start
	ld hl,psg_b+chan.priority
	call chan_start
	ld hl,scc_2+chan.priority
	call chan_start
	ld hl,scc_3+chan.priority
	call chan_start
	ld hl,scc_4+chan.priority
	call chan_start
	ld hl,scc_5+chan.priority
	jp chan_start
; 40EDh. Starts the eight channels with chan_start.
song_begin_all:
	ld hl,psg_a+chan.priority
	call chan_start
	ld hl,psg_b+chan.priority
	call chan_start
	ld hl,psg_c+chan.priority
	call chan_start
	ld hl,scc_1+chan.priority
	call chan_start
	ld hl,scc_2+chan.priority
	call chan_start
	ld hl,scc_3+chan.priority
	call chan_start
	ld hl,scc_4+chan.priority
	call chan_start
	ld hl,scc_5+chan.priority
; 411Ah. HL is the priority byte of a channel record, C the priority, DE the stream pointer in the header. Stores the song id and the priority, the stream pointer and a delay of 1, then clears the rest of the 40h-byte record.
chan_start:
	ld (hl),c
	dec hl
	ld a,(song_req)
	ld (hl),a
	inc hl
	inc hl
	ld a,(de)
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	ld (hl),a
	inc hl
	ld a,001h
	ld (hl),a
	inc de
	inc hl
	push bc
	push de
	ld d,h
	ld e,l
	inc de
	ld bc,0003ah
	ld (hl),000h
	ldir
	pop de
	pop bc
	ret
; 413Dh. Type 10h. Starts SCC 1 (scc_1+chan.priority) if its priority is not above C.
song_start_one:
	ld a,c
	ld hl,scc_1+chan.priority
	cp (hl)
	ret c
	jp chan_start
; 4146h. Ends a fade, but keeps the stash bits 1 and 2.
fade_cancel:
	ld a,(vol_fade_flags)
	and 006h
	ld (vol_fade_flags),a
	jp fade_restart
; 4151h. Control code F4h. Fades everything but the two sound effect channels, PSG C and
; SCC 1.
fade_start_music:
	ld hl,vol_fade_flags
	set 4,(hl)
	jp fade_begin
; 4159h. Control code F6h. Fades all eight channels.
fade_start_all:
	ld hl,vol_fade_flags
	set 5,(hl)
	jp fade_begin
; 4161h. Control code F7h. Fades PSG B and SCC 2, 3 and 5. phase 1 plays it, so of the
; alert theme only PSG A and SCC 4 go on through the search.
fade_start_f7:
	ld hl,vol_fade_flags
	set 6,(hl)
	jp fade_begin
; 4169h. Control code F8h. Fades PSG A and B and SCC 2, 4 and 5. PSG A is not among the
; channels fade_cut_f8 ends. No code plays it.
fade_start_f8:
	ld hl,vol_fade_flags
	set 3,(hl)
	jp fade_begin
; 4171h. Control code F9h. Fades PSG C and SCC 1. No code plays it.
fade_start_sfx:
	ld hl,vol_fade_flags
	set 7,(hl)
; 4176h. A fade runs.
fade_begin:
	set 0,(hl)
; 4178h. Clears the fade count in vol_fade_wait and vol_fade_level.
fade_restart:
	ld hl,00000h
	ld (vol_fade_wait),hl
	ret
; 417Fh. Control code F1h. Undoes sfx_stash, and a fade it stopped goes on.
sfx_unstash:
	ld hl,vol_fade_flags
	res 1,(hl)
	bit 2,(hl)
	jp z,sfx_unstash_copy
	res 2,(hl)
	set 0,(hl)
sfx_unstash_copy:
	ld hl,scc_1_stash
	ld de,scc_1
	ld bc,00040h
	ldir
	ld hl,scc_1+chan.adsr_flags
	set 7,(hl)
	ld a,(psg_stash)
	ld (psg_a+chan.out_flags),a
	ld a,(psg_stash+1)
	ld (psg_b+chan.out_flags),a
	ld a,(psg_stash+2)
	ld (psg_c+chan.out_flags),a
	ld hl,0ffffh
	ld (scc_changed),hl
	jp scc_flush
; 41B8h. Control code F2h, the pause. Copies scc_1 to scc_1_stash, stops a fade,
; silences the PSG and the SCC, and plays song 06h on SCC 1.
sfx_stash:
	ld hl,vol_fade_flags
	set 1,(hl)
	bit 0,(hl)
	jp z,sfx_stash_copy
	res 0,(hl)
	set 2,(hl)
sfx_stash_copy:
	ld hl,scc_1
	ld de,scc_1_stash
	ld bc,00040h
	ldir
	ld a,(psg_a+chan.out_flags)
	ld (psg_stash),a
	ld a,(psg_b+chan.out_flags)
	ld (psg_stash+1),a
	ld a,(psg_c+chan.out_flags)
	ld (psg_stash+2),a
	xor a
	ld (psg_a+chan.out_flags),a
	ld (psg_b+chan.out_flags),a
	ld (psg_c+chan.out_flags),a
	ld a,(psg_a+chan.out_volume)
	res 4,a
	ld (psg_a+chan.out_volume),a
	ld a,(psg_b+chan.out_volume)
	res 4,a
	ld (psg_b+chan.out_volume),a
	ld a,(psg_c+chan.out_volume)
	res 4,a
	ld (psg_c+chan.out_volume),a
	ld a,03fh
	ld (09000h),a
	ld hl,00000h
	ld (0988bh),hl
	ld (0988dh),hl
	ld a,012h
	ld (09000h),a
	ld a,006h
	ld (song_req),a
	ld c,a
	ret
; 421Fh. Control code FAh. Silences the PSG and the SCC and sets sound_paused, so
; sound_tick only runs the output stage.
sound_pause:
	ld a,001h
	ld (sound_paused),a
	ld a,(psg_a+chan.out_flags)
	ld (psg_stash),a
	ld a,(psg_b+chan.out_flags)
	ld (psg_stash+1),a
	ld a,(psg_c+chan.out_flags)
	ld (psg_stash+2),a
	xor a
	ld (psg_a+chan.out_flags),a
	ld (psg_b+chan.out_flags),a
	ld (psg_c+chan.out_flags),a
	ld a,(psg_a+chan.out_volume)
	res 4,a
	ld (psg_a+chan.out_volume),a
	ld a,(psg_b+chan.out_volume)
	res 4,a
	ld (psg_b+chan.out_volume),a
	ld a,(psg_c+chan.out_volume)
	res 4,a
	ld (psg_c+chan.out_volume),a
	ld a,03fh
	ld (09000h),a
	xor a
	ld (0988ah),a
	ld hl,00000h
	ld (0988bh),hl
	ld (0988dh),hl
	ld a,012h
	ld (09000h),a
	ret
; 4270h. Control code FBh. Undoes sound_pause.
sound_resume:
	xor a
	ld (sound_paused),a
	ld a,(psg_stash)
	ld (psg_a+chan.out_flags),a
	ld a,(psg_stash+1)
	ld (psg_b+chan.out_flags),a
	ld a,(psg_stash+2)
	ld (psg_c+chan.out_flags),a
	ld hl,0ffffh
	ld (scc_changed),hl
	jp scc_flush
; 428Fh. Once a frame. Writes the PSG mixer, selects the song bank, then runs chan_tick on the eight channels (chan_bit is the channel bit, IX the record) and the output stage tick_output. While paused only the output stage runs.
sound_tick:
	ld a,(psg_mixer)
	call psg_mixer_set
	call bank_a000_select
	ld a,(0fda2h)
	ld hl,wave_check
	cp (hl)
	jp z,sound_tick_count
	ld ix,scc_1
	set 7,(ix+chan.adsr_flags)
	ld ix,scc_2
	set 7,(ix+chan.adsr_flags)
	ld ix,scc_3
	set 7,(ix+chan.adsr_flags)
	ld ix,scc_4
	set 7,(ix+chan.adsr_flags)
	ld a,(0fda2h)
	ld (hl),a
sound_tick_count:
	inc (hl)
	ld a,(hl)
	ld (0fda2h),a
	ld a,(sound_paused)
	or a
	jp nz,tick_output
	ld hl,vol_fade_flags
	bit 1,(hl)
	jp nz,tick_scc1_only
	bit 0,(hl)
	call nz,fade_tick
	ld a,001h
	ld (chan_bit),a
	ld ix,psg_a
	call chan_tick
	ld a,002h
	ld (chan_bit),a
	ld ix,psg_b
	call chan_tick
	ld a,004h
	ld (chan_bit),a
	ld ix,psg_c
	call chan_tick
	ld a,008h
	ld (chan_bit),a
	ld ix,scc_1
	call chan_tick
	ld a,010h
	ld (chan_bit),a
	ld ix,scc_2
	call chan_tick
	ld a,020h
	ld (chan_bit),a
	ld ix,scc_3
	call chan_tick
	ld a,040h
	ld (chan_bit),a
	ld ix,scc_4
	call chan_tick
	ld a,(phase)
	cp 001h
	jp nz,sound_tick_scc5
	ld (ix+chan.wave_seq0),009h
	ld (ix+chan.wave_seq1),01ch
	ld (ix+chan.wave_seq2),009h
	ld (ix+chan.wave_seq3),009h
sound_tick_scc5:
	ld a,080h
	ld (chan_bit),a
	ld ix,scc_5
	call chan_tick
	jp tick_output
; 435Ah. Stashed: only the pause sound on SCC 1 runs.
tick_scc1_only:
	ld a,008h
	ld (chan_bit),a
	ld ix,scc_1
	call chan_tick
	jp tick_output
; 4369h. IX is a channel record. Returns when song_id is 0. Counts delay down: at 0 it reads stream commands, otherwise it runs the per-frame effects.
chan_tick:
	ld a,(ix+chan.song_id)
	or a
	ret z
	dec (ix+chan.delay)
	ld a,(ix+chan.delay)
	cp 0ffh
	jp z,chan_delay_wrap
	or a
	jp z,chan_delay_zero
	jp chan_effects
; 4380h. delay went from 0 to FFh: counts delay_hi down, then runs the per-frame effects.
chan_delay_wrap:
	dec (ix+chan.delay_hi)
	jp chan_effects
; 4386h. delay is 0. Reads the next stream command unless delay_hi is still set.
chan_delay_zero:
	or (ix+chan.delay_hi)
	jp nz,chan_effects
	ld l,(ix+chan.stream_lo)
	ld h,(ix+chan.stream_hi)
; 4392h. HL is the stream. FFh ends the channel (chan_end), D0h and up is a command (cmd_dispatch), anything else is a note.
stream_next:
	ld a,(hl)
	cp 0ffh
	jp z,chan_end
	cp 0d0h
	jp c,stream_note
	ex de,hl
	call cmd_dispatch
	ex de,hl
	inc hl
	jp stream_next
; 43A6h. A note byte: the high nibble is the note (0 to 0Bh, from 0Ch a rest), the low nibble the length. Mode bit 1 handles it as part of a drum stream; mode bits 2 to 4 start a drum stream.
stream_note:
	ld a,(ix+chan.mode)
	bit 1,a
	jp nz,drum_note
	and 01ch
	jp nz,drum_start
; 43B3h. Length is the low nibble of (HL) times tempo; carries count in delay_hi. Also sets gate_ticks, gate_ratio/16 of the length.
note_length:
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(ix+chan.tempo)
	jp z,note_length_set
	ld e,a
note_length_mul:
	add a,e
	jp nc,note_length_mul_next
	inc (ix+chan.delay_hi)
note_length_mul_next:
	djnz note_length_mul
note_length_set:
	ld (ix+chan.delay),a
	ld c,a
	push bc
	ld (ix+chan.gate_ticks),004h
	ld bc,00000h
	ld e,000h
	ld d,(ix+chan.gate_ratio)
note_gate_mul:
	srl d
	jp nc,note_gate_mul_next
	ld a,(ix+chan.delay)
	add a,b
	ld b,a
	ld a,e
	adc a,c
	ld c,a
note_gate_mul_next:
	sla (ix+chan.delay)
	rl e
	dec (ix+chan.gate_ticks)
	jp nz,note_gate_mul
	srl c
	rr b
	srl c
	rr b
	srl c
	rr b
	srl c
	rr b
	ld (ix+chan.gate_ticks),b
	pop bc
	ld (ix+chan.delay),c
	ld a,(hl)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	inc hl
	ld (ix+chan.stream_lo),l
	ld (ix+chan.stream_hi),h
	bit 7,(ix+chan.mode)
	ret nz
	cp 00ch
	jp nc,note_rest
	ld hl,note_periods
	ld e,a
	ld d,000h
	add hl,de
	ld l,(hl)
	ld h,000h
	ld a,(ix+chan.octave)
	or a
	jp z,note_slide_check
	ld b,a
note_octave_loop:
	add hl,hl
	djnz note_octave_loop
note_slide_check:
	bit 4,(ix+chan.slide_flags)
	jp z,note_period_set
	bit 3,(ix+chan.slide_flags)
	jp z,slide_cmp
	res 3,(ix+chan.slide_flags)
	jp note_period_set
; 444Ah. Which way to slide: HL is the new period, DE the one before.
slide_cmp:
	ld e,(ix+chan.period_lo)
	ld d,(ix+chan.period_hi)
	ld a,h
	cp d
	jp c,slide_cmp_sub
	jp z,slide_cmp_lo
slide_cmp_add:
	set 7,(ix+chan.slide_flags)
	jp note_period_set
; 445Fh. The high bytes are the same, so the low ones decide.
slide_cmp_lo:
	ld a,l
	cp e
	jp c,slide_cmp_sub
	jp z,slide_cmp_end
	jp slide_cmp_add
; 446Ah. The same note again. Bit 2 of slide_flags says which way.
slide_cmp_end:
	bit 2,(ix+chan.slide_flags)
	jp nz,slide_cmp_add
slide_cmp_sub:
	res 7,(ix+chan.slide_flags)
note_period_set:
	ld (ix+chan.period_lo),l
	ld (ix+chan.period_hi),h
	bit 1,(ix+chan.play_flags)
	jp z,note_period_out
	ld a,(ix+chan.detune)
	bit 7,a
	jp nz,detune_sub
	add a,(ix+chan.period_lo)
	ld (ix+chan.period_lo),a
	jp nc,note_period_out
	inc (ix+chan.period_hi)
	jp note_period_out
; 4499h. Bit 7 of detune is set: it comes off the period.
detune_sub:
	res 7,a
	ld c,a
	ld a,(ix+chan.period_lo)
	sub c
	ld (ix+chan.period_lo),a
	jp nc,note_period_out
	dec (ix+chan.period_hi)
note_period_out:
	set 1,(ix+chan.out_flags)
	ld e,(ix+chan.period_lo)
	ld d,(ix+chan.period_hi)
	ld (ix+chan.out_period_lo),e
	ld (ix+chan.out_period_hi),d
	bit 5,(ix+chan.slide_flags)
	jp z,note_pitch_env
	res 6,(ix+chan.slide_flags)
	ld l,(ix+chan.period_lo)
	ld h,(ix+chan.period_hi)
	ld b,(ix+chan.slide_count)
	ld d,000h
	ld e,(ix+chan.slide_step)
	bit 7,(ix+chan.slide_flags)
	jp nz,slide_start_sub
slide_start_add:
	add hl,de
	djnz slide_start_add
	jp slide_start_set
; 44DFh. The slide adds, so it starts slide_count steps under the period of the note.
slide_start_sub:
	sbc hl,de
	djnz slide_start_sub
slide_start_set:
	ld (ix+chan.out_period_lo),l
	ld (ix+chan.out_period_hi),h
note_pitch_env:
	res 0,(ix+chan.slide_flags)
	bit 7,(ix+chan.pitch_id)
	jp z,note_morph
	ld a,(ix+chan.pitch_delay)
	inc a
	ld (ix+chan.pitch_timer),a
	xor a
	ld (ix+chan.pitch_pos),a
	ld (ix+chan.pitch_loop_pos),a
	ld (ix+chan.pitch_loop_cnt),a
	ld a,(ix+chan.pitch_delay)
	or a
	call z,pitch_env_step
note_morph:
	ld a,(chan_bit)
	cp 010h
	jp nz,note_wave_seq
	ld a,(morph_flags)
	bit 0,a
	jp z,note_wave_seq
	ld a,(morph_flags)
	bit 6,a
	jp z,note_morph_start
	bit 7,a
	jp nz,note_wave_seq
	set 7,a
note_morph_start:
	res 1,a
	res 5,a
	ld (morph_flags),a
	ld a,(morph_rate)
	ld (morph_wait),a
	ld a,(morph_shift)
	ld (morph_step_no),a
	set 7,(ix+chan.adsr_flags)
	ld hl,morph_wave_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,morph_wave
	ld bc,00020h
	ldir
note_wave_seq:
	ld a,(ix+chan.wave_seq_flags)
	bit 4,a
	jp z,note_volume_env
	and 01fh
	ld (ix+chan.wave_seq_flags),a
	ld a,(ix+chan.env_id)
	or a
	jp nz,note_volume_env
	ld a,(ix+chan.wave_seq0)
	call wave_select
note_volume_env:
	ld a,(ix+chan.env_id)
	or a
	jp z,note_adsr_start
	ld (ix+chan.vol_pos),000h
	ld (ix+chan.vol_loop_pos),000h
	ld (ix+chan.vol_loop_cnt),000h
	call venv_read
	res 7,(ix+chan.env_id)
	ret
; 4586h. No volume envelope: the note starts at its volume, or with an attack (adsr_flags
; bit 5) at the low nibble of attack.
note_adsr_start:
	res 2,(ix+chan.adsr_flags)
	res 3,(ix+chan.adsr_flags)
	ld (ix+chan.phase_time),000h
	ld (ix+chan.fall_no),000h
	ld e,(ix+chan.volume)
	ld a,(vol_fade_flags)
	and 001h
	call nz,fade_volume
	ld (ix+chan.peak_volume),e
	ld (ix+chan.out_volume),e
	bit 5,(ix+chan.adsr_flags)
	ret z
	set 1,(ix+chan.adsr_flags)
	ld a,(ix+chan.attack)
	and 00fh
	ld (ix+chan.out_volume),a
	ret
; 45B9h. Note 0Ch and up is a rest. Clears the tone bit of out_flags.
note_rest:
	res 1,(ix+chan.out_flags)
	ret
; 45BEh. Twelve base periods, one per note 0 to 0Bh, for octave 0. Each octave doubles them (add hl,hl). The 13th byte, 33h, is never read: notes from 0Ch on are rests.
note_periods:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h,035h
; 45CBh. A note byte inside a drum stream. The low 2 bits of out_flags pick its layout: none, the low nibble is the volume, or the byte sets the period and the volume.
drum_note:
	ld a,(ix+chan.out_flags)
	and 003h
	jp z,drum_next
	cp 001h
	jp z,drum_volume
	ld a,(hl)
	and 0f0h
	ld e,a
	xor (hl)
	ld d,a
	inc hl
	ld a,(hl)
	ld (ix+chan.out_period_lo),a
	ld (ix+chan.out_period_hi),d
	ld a,e
	rrca
	rrca
	rrca
	rrca
	ld e,a
	jp drum_volume_set
; 45EFh. Layout 1: the low nibble of the byte is the volume.
drum_volume:
	ld a,(hl)
	and 00fh
	ld e,a
drum_volume_set:
	ld a,(chan_bit)
	cp 008h
	jp nc,drum_volume_out
	bit 2,(ix+chan.out_flags)
	jp z,drum_volume_out
	ld e,010h
drum_volume_out:
	inc e
	inc e
	ld a,(vol_fade_flags)
	and 001h
	push hl
	call nz,fade_volume
	pop hl
	ld (ix+chan.out_volume),e
; 4613h. Advances the stream pointer and sets the delay to fixed_len, unless a drum stream is only starting.
drum_next:
	bit 7,(ix+chan.mode)
	ret nz
	inc hl
	ld (ix+chan.stream_lo),l
	ld (ix+chan.stream_hi),h
	ld a,(ix+chan.fixed_len)
	ld (ix+chan.delay),a
	ret
; 4626h. Mode bits 2 to 4: a rhythm note. Takes the length, picks the stream of the note from the drum table (drum_table) and runs it. Song 74h on SCC 4 with phase at 1 always uses entry 0 of drum_tab_a.
drum_start:
	set 7,(ix+chan.mode)
	call note_length
	ld b,a
	ld a,(scc_4)
	cp 074h
	jp nz,drum_index
	ld a,(phase)
	cp 001h
	jp nz,drum_index
	xor a
	ld hl,drum_tab_a
	jp drum_index_run
; 4645h. The stream from the table of the mode. B is the note.
drum_index:
	call drum_table
	ld a,b
drum_index_run:
	add a,a
	ld e,a
	ld d,000h
	add hl,de
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld a,(hl)
; 4653h. Runs the stream at HL with mode bit 1 set, up to its next note. Saves the pointer in drum_lo/hi, fixed_len in drum_delay, and sets bit 0 of play_flags.
drum_run:
	set 1,(ix+chan.mode)
	call stream_next
	res 1,(ix+chan.mode)
	res 7,(ix+chan.mode)
	ld a,(ix+chan.fixed_len)
	ld (ix+chan.drum_delay),a
	inc hl
	ld (ix+chan.drum_lo),l
	ld (ix+chan.drum_hi),h
	set 0,(ix+chan.play_flags)
	ret
; 4674h. Returns in HL the table of drum streams for the mode: bit 3 drum_tab_c, bit 4 drum_tab_d, otherwise drum_tab_a for octave 0 and drum_tab_b above it.
drum_table:
	bit 3,(ix+chan.mode)
	jp nz,drum_sel_c0
	bit 4,(ix+chan.mode)
	jp nz,drum_sel_d0
	ld a,(ix+chan.octave)
	or a
	jp nz,drum_sel_b
	ld hl,drum_tab_a
	ret
; 468Dh. Octave 1 and up.
drum_sel_b:
	ld hl,drum_tab_b
	ret
; 4691h. Mode bit 3. Both octaves have the same table.
drum_sel_c0:
	ld a,(ix+chan.octave)
	or a
	jp nz,drum_sel_c1
	ld hl,drum_tab_c
	ret
; 469Ch. The same table again.
drum_sel_c1:
	ld hl,drum_tab_c
	ret
; 46A0h. Mode bit 4. Both octaves have the same table.
drum_sel_d0:
	ld a,(ix+chan.octave)
	or a
	jp nz,drum_sel_d1
	ld hl,drum_tab_d
	ret
; 46ABh. The same table again.
drum_sel_d1:
	ld hl,drum_tab_d
	ret
; 46AFh. The per-frame step of a channel, between commands. A drum stream in progress does only that. Otherwise slides, the pitch envelope, the volume envelope or ADSR, and the morph step on SCC 2.
chan_effects:
	bit 1,(ix+chan.mode)
	ret nz
	bit 0,(ix+chan.play_flags)
	jp nz,drum_step
	bit 5,(ix+chan.slide_flags)
	call nz,slide_step
	bit 0,(ix+chan.slide_flags)
	call nz,slide_step_b
	bit 7,(ix+chan.pitch_id)
	call nz,pitch_env_tick
	ld a,(ix+chan.env_id)
	or a
	call nz,venv_tick
	ld a,(ix+chan.env_id)
	or a
	jp nz,chan_effects_morph
	bit 0,(ix+chan.adsr_flags)
	call nz,adsr_tick
chan_effects_morph:
	ld a,(chan_bit)
	cp 010h
	ret nz
	ld a,(morph_flags)
	bit 0,a
	call nz,morph_tick
	ret
; 46F4h. Counts drum_delay down. At 0 runs the next note of the drum stream, or ends it at FFh.
drum_step:
	dec (ix+chan.drum_delay)
	ret nz
	ld l,(ix+chan.drum_lo)
	ld h,(ix+chan.drum_hi)
	ld a,(hl)
	cp 0ffh
	jp z,drum_end
	set 7,(ix+chan.mode)
	call drum_run
	ret
; 470Ch. End of a drum stream: clears bit 0 of play_flags and out_volume, and the low nibble of out_flags.
drum_end:
	res 0,(ix+chan.play_flags)
	xor a
	ld (ix+chan.out_volume),a
	ld a,(ix+chan.out_flags)
	and 0f0h
	ld (ix+chan.out_flags),a
	ret
; 471Dh. Per frame while slide_flags bit 5 is set: moves out_period by slide_step (up when bit 7 is clear) for slide_count frames, then snaps it to period.
slide_step:
	bit 6,(ix+chan.slide_flags)
	ret nz
	bit 7,(ix+chan.slide_flags)
	jp nz,slide_add
	ld a,(ix+chan.out_period_lo)
	ld h,(ix+chan.out_period_hi)
	sbc a,(ix+chan.slide_step)
	ld l,a
	jp nc,slide_set
	dec h
	jp slide_set
; 473Ah. Bit 7: slide_step is added, so the note goes down.
slide_add:
	ld l,(ix+chan.out_period_lo)
	ld h,(ix+chan.out_period_hi)
	ld d,000h
	ld e,(ix+chan.slide_step)
	add hl,de
slide_set:
	ld (ix+chan.out_period_lo),l
	ld (ix+chan.out_period_hi),h
	dec (ix+chan.slide_count)
	ret nz
	set 6,(ix+chan.slide_flags)
	ld l,(ix+chan.period_lo)
	ld h,(ix+chan.period_hi)
	ld (ix+chan.out_period_lo),l
	ld (ix+chan.out_period_hi),h
	ld a,(ix+chan.slide_reload)
	ld (ix+chan.slide_count),a
	ret
; 4767h. Same move, for slide_flags bit 0: without the count.
slide_step_b:
	bit 7,(ix+chan.slide_flags)
	jp nz,slide_b_add
	ld a,(ix+chan.out_period_lo)
	ld h,(ix+chan.out_period_hi)
	sbc a,(ix+chan.slide_step)
	ld l,a
	jp nc,slide_b_set
	dec h
	jp slide_b_set
; 477Fh. Bit 7: slide_step is added, so the note goes down.
slide_b_add:
	ld l,(ix+chan.out_period_lo)
	ld h,(ix+chan.out_period_hi)
	ld d,000h
	ld e,(ix+chan.slide_step)
	add hl,de
slide_b_set:
	ld (ix+chan.out_period_lo),l
	ld (ix+chan.out_period_hi),h
	ret
; 4792h. Counts pitch_timer down; at 0 reads the next step of the pitch envelope.
pitch_env_tick:
	dec (ix+chan.pitch_timer)
	ret nz
	inc (ix+chan.pitch_timer)
; 4799h. Reads the next byte of the pitch envelope pitch_id (table at 6475h, indexed by pitch_pos). The high nibble is the time, the low nibble the offset: bit 3 set means 10h minus it, downward. F5h and up are controls.
pitch_env_step:
	push hl
	ld a,(ix+chan.pitch_id)
	and 07fh
	add a,a
	ld hl,06475h
	add a,l
	ld l,a
	jp nc,pitch_env_step_read
	inc h
pitch_env_step_read:
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld e,(ix+chan.pitch_pos)
	ld d,000h
	add hl,de
	ld a,(hl)
	ld (env_byte),a
	ex de,hl
	pop hl
	cp 0f5h
	jp nc,pitch_env_ctrl
	srl a
	srl a
	srl a
	srl a
	ld (ix+chan.pitch_timer),a
	inc (ix+chan.pitch_pos)
	ld a,(env_byte)
	and 00fh
	bit 3,a
	jp nz,pitch_env_down
	call pitch_env_scale
	call pitch_env_add
	call pitch_env_apply
	ret
; 47E0h. Offset with bit 3 set: C is it, A becomes 10h minus C; subtracts the scaled value from period.
pitch_env_down:
	ld c,a
	ld a,010h
	sub c
	call pitch_env_scale
	call pitch_env_sub
	call pitch_env_apply
	ret
; 47EEh. Multiplies A by pitch_mul. C is the result, D is period_hi.
pitch_env_scale:
	ld c,(ix+chan.pitch_mul)
	ld d,a
pitch_env_scale_loop:
	dec c
	jp z,pitch_env_scale_end
	add a,d
	jp pitch_env_scale_loop
; 47FAh. The product goes to C, period_hi to D.
pitch_env_scale_end:
	ld c,a
	ld d,(ix+chan.period_hi)
	ret
; 47FFh. E and D are period plus C.
pitch_env_add:
	ld a,c
	add a,(ix+chan.period_lo)
	ld e,a
	ret nc
	inc d
	ret
; 4807h. E and D are period minus C.
pitch_env_sub:
	ld a,(ix+chan.period_lo)
	sub c
	ld e,a
	ret nc
	dec d
	ret
; 480Fh. Stores E and D in out_period, unless a slide owns it.
pitch_env_apply:
	ld a,(ix+chan.slide_flags)
	bit 0,a
	ret nz
	bit 5,a
	jp z,pitch_env_apply_set
	bit 6,a
	ret z
pitch_env_apply_set:
	ld (ix+chan.out_period_lo),e
	ld (ix+chan.out_period_hi),d
	ret
; 4824h. Envelope byte F5h or more: FBh loops, FCh and up hold, the others set the loop position.
pitch_env_ctrl:
	cp 0fbh
	jp z,pitch_env_loop
	jp nc,pitch_env_hold
	inc (ix+chan.pitch_pos)
	ld a,(ix+chan.pitch_pos)
	ld (ix+chan.pitch_loop_pos),a
	jp pitch_env_step
; 4838h. Counts the loops; at the count in the next byte moves on, otherwise returns to the loop position.
pitch_env_loop:
	inc de
	inc (ix+chan.vol_loop_cnt)
	ld a,(de)
	cp (ix+chan.pitch_loop_cnt)
	jp nz,pitch_env_back
	ld (ix+chan.pitch_loop_cnt),000h
	ld (ix+chan.pitch_loop_pos),000h
	inc (ix+chan.pitch_pos)
	inc (ix+chan.pitch_pos)
	jp pitch_env_step
; 4854h. Back to the loop position pitch_loop_pos.
pitch_env_back:
	ld a,(ix+chan.pitch_loop_pos)
	ld (ix+chan.pitch_pos),a
	jp pitch_env_step
; 485Dh. Holds the last step: pitch_timer is FFh.
pitch_env_hold:
	ld (ix+chan.pitch_timer),0ffh
	ret
; 4862h. Per frame volume step when adsr_flags bit 0 is set (and out_flags bit 2 is clear): out_volume becomes the E of adsr_calc.
adsr_tick:
	bit 2,(ix+chan.out_flags)
	ret nz
	call adsr_calc
	ld (ix+chan.out_volume),e
	ret
; 486Eh. E is out_volume. Counts phase_time. Attack raises E by one at the rate of attack_wait up to peak_volume; then it falls by the decay, holds, and releases once the gate time is over.
adsr_calc:
	ld e,(ix+chan.out_volume)
	inc (ix+chan.phase_time)
	ld b,(ix+chan.phase_time)
	ld a,(ix+chan.gate_ratio)
	or a
	jp z,adsr_phase
	ld a,(ix+chan.gate_ticks)
	cp (ix+chan.delay)
	jp nc,adsr_release
adsr_phase:
	bit 3,(ix+chan.adsr_flags)
	jp nz,adsr_fall
	bit 1,(ix+chan.adsr_flags)
	jp z,adsr_decay
	dec (ix+chan.attack_wait)
	ret nz
	ld a,(ix+chan.attack)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.attack_wait),a
	inc e
	ld a,e
	cp (ix+chan.peak_volume)
	ret c
	res 1,(ix+chan.adsr_flags)
	ld e,(ix+chan.peak_volume)
	ld (ix+chan.phase_time),000h
	ret
; 48B7h. The decay: one step down a frame, for decay_time frames.
adsr_decay:
	dec e
	call volume_clamp
	ld a,(ix+chan.decay_time)
	cp b
	ret nc
	ld (ix+chan.phase_time),001h
	ld b,001h
	set 3,(ix+chan.adsr_flags)
adsr_fall:
	bit 2,(ix+chan.adsr_flags)
	jp nz,wave_seq_tick
	ld a,(ix+chan.fall_rate)
	or a
	jp z,adsr_fall_end
	bit 4,(ix+chan.wave_seq_flags)
	jp z,adsr_fall_wait
	bit 5,(ix+chan.wave_seq_flags)
	jp nz,adsr_fall_wait
	set 5,(ix+chan.wave_seq_flags)
	ld a,(ix+chan.wave_seq1)
	call wave_select
adsr_fall_wait:
	bit 4,(ix+chan.adsr_flags)
	jp nz,adsr_fall_sub
	ld a,b
	cp (ix+chan.fall_rate)
	ret nz
	dec e
adsr_fall_step:
	call volume_clamp
	ld (ix+chan.phase_time),000h
	inc (ix+chan.fall_no)
	ld a,(ix+chan.fall_no)
	cp (ix+chan.fall_count)
	ret nz
adsr_fall_end:
	set 2,(ix+chan.adsr_flags)
	ret
; 4913h. adsr_flags bit 4: fall_rate comes off every frame, instead of one step every
; fall_rate frames. Either way fall_count times.
adsr_fall_sub:
	ld d,(ix+chan.fall_rate)
	ld a,e
	sub d
	ld e,a
	jp adsr_fall_step
; 491Ch. The gate time is over.
adsr_release:
	call release_start
	ld e,(ix+chan.out_volume)
	ret
; 4923h. E is at least min_volume.
volume_clamp:
	jp m,volume_clamp_min
	ld a,e
	cp (ix+chan.min_volume)
	ret nc
volume_clamp_min:
	ld e,(ix+chan.min_volume)
	ret
; 492Fh. The volume holds now: the third wave of the sequence, once.
wave_seq_tick:
	bit 4,(ix+chan.wave_seq_flags)
	ret z
	bit 6,(ix+chan.wave_seq_flags)
	ret nz
	set 6,(ix+chan.wave_seq_flags)
	ld a,(ix+chan.wave_seq2)
	call wave_select
	ret
; 4944h. Per frame volume step when env_id is set. Releases once the gate time is over; otherwise counts phase_time down and reads the next step with venv_read.
venv_tick:
	ld a,(ix+chan.gate_ratio)
	or a
	jp z,venv_tick_count
	ld a,(ix+chan.gate_ticks)
	cp (ix+chan.delay)
	jp nc,venv_release
venv_tick_count:
	bit 7,(ix+chan.env_id)
	ret nz
	dec (ix+chan.phase_time)
	ret nz
	res 7,(ix+chan.env_id)
; 4961h. Reads the next byte of the volume envelope env_id (table at 6430h, indexed by vol_pos). The high nibble is the time, the low nibble the level; the volume is that level minus volume, never below min_volume. F5h and up are controls.
venv_read:
	push hl
	ld a,(ix+chan.env_id)
	and 07fh
	add a,a
	ld hl,06430h
	add a,l
	ld l,a
	jp nc,venv_read_byte
	inc h
venv_read_byte:
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld e,(ix+chan.vol_pos)
	ld d,000h
	add hl,de
	ld a,(hl)
	ld (env_byte),a
	ex de,hl
	pop hl
	cp 0f5h
	jp nc,venv_ctrl
	srl a
	srl a
	srl a
	srl a
	ld (ix+chan.phase_time),a
	inc (ix+chan.vol_pos)
	ld a,(env_byte)
	and 00fh
	or a
	sbc a,(ix+chan.volume)
volume_floor:
	jp c,volume_zero
	ld b,(ix+chan.min_volume)
	cp b
	jp nc,volume_set
	ld (ix+chan.out_volume),b
	ret
; 49ABh. Level below volume: out_volume is 0.
volume_zero:
	xor a
volume_set:
	ld (ix+chan.out_volume),a
	ret
; 49B0h. Envelope byte F5h or more: FBh loops, FCh and up hold, the others set the loop position.
venv_ctrl:
	cp 0fbh
	jp z,venv_loop
	jp nc,venv_hold
	inc (ix+chan.vol_pos)
	ld a,(ix+chan.vol_pos)
	ld (ix+chan.vol_loop_pos),a
	jp venv_read
; 49C4h. Counts the loops; at the count in the next byte moves on, otherwise returns to the loop position.
venv_loop:
	inc de
	inc (ix+chan.vol_loop_cnt)
	ld a,(de)
	cp (ix+chan.vol_loop_cnt)
	jp nz,venv_back
	ld (ix+chan.vol_loop_cnt),000h
	ld (ix+chan.vol_loop_pos),000h
	inc (ix+chan.vol_pos)
	inc (ix+chan.vol_pos)
	jp venv_read
; 49E0h. Back to the loop position vol_loop_pos.
venv_back:
	ld a,(ix+chan.vol_loop_pos)
	ld (ix+chan.vol_pos),a
	jp venv_read
; 49E9h. Sets bit 7 of env_id: holds the level until the gate time ends.
venv_hold:
	set 7,(ix+chan.env_id)
	ret
; 49EEh. Clears bit 7 of env_id, then starts the release.
venv_release:
	res 7,(ix+chan.env_id)
; 49F2h. The note ends. Freezes the pitch envelope if bit 1 of slide_flags is set, switches to wave_seq3 if wave_seq_flags allow it, then lowers out_volume by the low nibble of release every high-nibble frames, or sets it at once.
release_start:
	bit 1,(ix+chan.slide_flags)
	jp z,release_start_wave
	set 0,(ix+chan.slide_flags)
release_start_wave:
	bit 4,(ix+chan.wave_seq_flags)
	jp z,release_start_volume
	bit 7,(ix+chan.wave_seq_flags)
	jp nz,release_start_volume
	set 7,(ix+chan.wave_seq_flags)
	ld a,(ix+chan.wave_seq3)
	call wave_select
release_start_volume:
	ld a,(ix+chan.release)
	and 0f0h
	jp nz,release_tick
	ld a,(ix+chan.release)
	and 00fh
	ld (ix+chan.out_volume),a
	ret
; 4A26h. Counts release_wait down. At 0 reloads it and lowers out_volume by the low nibble of release.
release_tick:
	dec (ix+chan.release_wait)
	ret nz
	ld a,(ix+chan.release)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.release_wait),a
	ld a,(ix+chan.release)
	and 00fh
	ld b,a
	ld a,(ix+chan.out_volume)
	sub b
	jp volume_floor
; 4A43h. Each frame while SCC 2 has a morph. Every morph_rate frames morph_wave goes one
; step toward the wave it is heading for.
morph_tick:
	ld a,(morph_flags)
	bit 1,a
	ret nz
	ld a,(morph_wait)
	dec a
	ld (morph_wait),a
	ret nz
	ld a,(morph_rate)
	ld (morph_wait),a
	set 7,(ix+chan.adsr_flags)
	ld a,(morph_shift)
	or a
	jp z,morph_end_a
	cp 00fh
	jp z,morph_end_b
	ld a,(morph_step_no)
	inc a
	ld (morph_step_no),a
	cp 010h
	jp z,morph_leg_end
	ld a,(morph_flags)
	bit 2,a
	jp z,morph_toward_b
	bit 5,a
	jp z,morph_toward_b
	ld hl,morph_wave_a
	jp morph_blend
; 4A86h. Heading for wave b.
morph_toward_b:
	ld hl,morph_wave_b
	jp morph_blend
; 4A8Ch. The leg is over. With morph_flags bit 2 it turns round, otherwise it stays at
; wave b.
morph_leg_end:
	ld a,(morph_flags)
	bit 2,a
	jp z,morph_end_b
	ld a,(morph_shift)
	ld (morph_step_no),a
	ld a,(morph_flags)
	bit 5,a
	jp z,morph_turn_back
	call morph_copy_a
	ld hl,morph_wave_b
	res 5,a
	ld (morph_flags),a
	jp morph_blend
; 4AB0h. At wave b. Now back to a.
morph_turn_back:
	call morph_copy_b
	ld hl,morph_wave_a
	set 5,a
	ld (morph_flags),a
; 4ABBh. HL holds the address of a wave. Moves each of the 32 samples of morph_wave
; toward it, by 1/16 of the difference, at least 1, shifted left by morph_shift.
morph_blend:
	push ix
	ld ix,morph_wave
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,morph_wave
	ld b,020h
morph_blend_loop:
	ld a,(hl)
	add a,080h
	ld c,a
	ld a,(de)
	add a,080h
	cp c
	jp z,morph_blend_next
	ld (ix+000h),c
	jp c,morph_sub
	sub c
	call morph_step
	push bc
	ld c,a
	ld a,(morph_shift)
	ld b,a
	ld a,c
morph_blend_shift:
	add a,a
	djnz morph_blend_shift
	pop bc
	add a,(ix+000h)
	ld c,080h
	sub c
	ld (ix+000h),a
	jp morph_blend_next
; 4AF5h. The sample is above the wave it goes to.
morph_sub:
	sub c
	ld c,a
	xor a
	sub c
	call morph_step
	push bc
	ld c,a
	ld a,(morph_shift)
	ld b,a
	ld a,c
morph_sub_shift:
	add a,a
	djnz morph_sub_shift
	pop bc
	ld c,a
	ld a,(ix+000h)
	sub c
	ld c,080h
	sub c
	ld (ix+000h),a
morph_blend_next:
	inc hl
	inc de
	inc ix
	djnz morph_blend_loop
	pop ix
	ret
; 4B1Bh. A is a sample difference: its high nibble shifted down, at least 1.
morph_step:
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	or a
	ret nz
	ld a,001h
	ret
; 4B26h. Stays at wave a: bit 1, done.
morph_end_a:
	ld a,(morph_flags)
	set 1,a
	ld (morph_flags),a
; 4B2Eh. morph_wave is wave a.
morph_copy_a:
	ld hl,morph_wave_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,morph_wave
	ld bc,00020h
	ldir
	ret
; 4B3Eh. Stays at wave b: bit 1, done.
morph_end_b:
	ld a,(morph_flags)
	set 1,a
	ld (morph_flags),a
; 4B46h. morph_wave is wave b.
morph_copy_b:
	ld hl,morph_wave_b
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,morph_wave
	ld bc,00020h
	ldir
	ret
; 4B56h. Every 25h frames of a fade vol_fade_level goes up one. At 0Fh, 555 frames after
; the start, the channels of the group end and so does the fade.
fade_tick:
	ld hl,vol_fade_wait
	inc (hl)
	ld a,(hl)
	cp 025h
	ret nz
	ld (hl),000h
	inc hl
	inc (hl)
	ld a,(hl)
	cp 00fh
	ret nz
	ld a,(vol_fade_flags)
	bit 7,a
	jp nz,fade_cut_sfx
	bit 6,a
	jp nz,fade_cut_f7
	bit 3,a
	jp nz,fade_cut_f8
	bit 4,a
	jp nz,fade_cut_music
	ld ix,psg_c
	call chan_end
	ld ix,scc_1
	call chan_end
fade_cut_music:
	ld ix,psg_a
	call chan_end
	ld ix,scc_4
	call chan_end
fade_cut_f7:
	ld ix,scc_3
	call chan_end
fade_cut_last:
	ld ix,psg_b
	call chan_end
	ld ix,scc_2
	call chan_end
	ld ix,scc_5
	call chan_end
	call fade_cancel
	ret
; 4BB9h. Ends PSG C and SCC 1.
fade_cut_sfx:
	ld ix,psg_c
	call chan_end
	ld ix,scc_1
	call chan_end
	call fade_cancel
	ret
; 4BCBh. Ends SCC 4, then goes on with PSG B and SCC 2 and 5. PSG A plays on.
fade_cut_f8:
	ld ix,scc_4
	call chan_end
	jp fade_cut_last
; 4BD5h. E is a volume. If this channel is in the fading group, vol_fade_level comes off
; it, down to 0.
fade_volume:
	ld hl,vol_fade_flags
	bit 5,(hl)
	jp nz,fade_subtract
	ld a,(chan_bit)
	bit 7,(hl)
	jp nz,fade_test_sfx
	bit 6,(hl)
	jp nz,fade_test_f7
	bit 3,(hl)
	jp nz,fade_test_f8
	and 0f3h
	ret z
	jp fade_subtract
; 4BF5h. PSG C and SCC 1.
fade_test_sfx:
	and 00ch
	ret z
	jp fade_subtract
; 4BFBh. PSG B, SCC 2, 3 and 5.
fade_test_f7:
	and 0b2h
	ret z
	jp fade_subtract
; 4C01h. PSG A and B, SCC 2, 4 and 5.
fade_test_f8:
	and 0d3h
	ret z
; 4C04h. E is E minus vol_fade_level, or 0. A channel on the PSG's own
; envelope (out_flags bit 2) gets 0.
fade_subtract:
	bit 2,(ix+chan.out_flags)
	jp nz,fade_e_zero
	ld a,(vol_fade_level)
	ld b,a
	ld a,e
	sub b
	ld e,000h
	ret m
	ld e,a
	ret
; 4C16h. E is 0.
fade_e_zero:
	ld e,000h
	ret
; 4C19h. FFh in a stream: the channel is over. Some songs tell the game when PSG A ends:
; 82h and 88h (anthem_done), A6h, A1h, 86h, 94h, 73h and 8Dh. 8Ch and 8Eh tell it on SCC
; 4. Then chan_clear.
chan_end:
	ld a,(chan_bit)
	cp 001h
	jp nz,end_test_scc4
	ld a,(ix+chan.song_id)
	cp 082h
	jp z,end_anthem
	cp 088h
	jp nz,end_test_a6
end_anthem:
	ld a,001h
	ld (anthem_done),a
	xor a
	ld (anthem_run),a
	jp chan_clear
; 4C3Ah. A6h: boss_intro_over.
end_test_a6:
	cp 0a6h
	jp nz,end_test_a1
	ld a,001h
	ld (boss_intro_over),a
	jp chan_clear
; 4C47h. A1h: song_a1_over.
end_test_a1:
	cp 0a1h
	jp nz,end_test_86
	ld a,001h
	ld (song_a1_over),a
	jp chan_clear
; 4C54h. 86h: boss_explosion_over.
end_test_86:
	cp 086h
	jp nz,end_test_94
	ld a,001h
	ld (boss_explosion_over),a
	jp chan_clear
; 4C61h. 94h: song_94_over.
end_test_94:
	cp 094h
	jp nz,end_test_73
	ld a,001h
	ld (song_94_over),a
	jp chan_clear
; 4C6Eh. 73h: glider_song_over.
end_test_73:
	cp 073h
	jp nz,end_test_8d
	ld a,001h
	ld (glider_song_over),a
	jp chan_clear
; 4C7Bh. 8Dh: death_song_over.
end_test_8d:
	cp 08dh
	jp nz,chan_clear
	ld a,001h
	ld (death_song_over),a
	jp chan_clear
; 4C88h. SCC 4: 8Ch and 8Eh, the two stings of a sighting, set alert_sting_over.
end_test_scc4:
	ld a,(chan_bit)
	cp 040h
	jp nz,chan_clear
	ld a,(ix+chan.song_id)
	cp 08ch
	jp z,end_alert_sting
	cp 08eh
	jp nz,chan_clear
end_alert_sting:
	ld a,001h
	ld (alert_sting_over),a
; 4CA2h. Clears the song id, priority, loop counters, outputs and flags of the channel (and the noise flags of PSG A to C).
chan_clear:
	xor a
	ld (ix+chan.song_id),a
	ld (ix+chan.priority),a
	ld (ix+chan.repeat_a),a
	ld (ix+chan.repeat_b),a
	ld (ix+chan.out_period_lo),a
	ld (ix+chan.out_period_hi),a
	ld (ix+chan.out_volume),a
	ld (ix+chan.out_flags),a
	ld (ix+chan.play_flags),a
	ld (ix+chan.adsr_flags),a
	ld a,(chan_bit)
	cp 008h
	ret nc
	cp 004h
	ld hl,psg_todo
	jp nz,noise_ab_off
	res 0,(hl)
	res 1,(hl)
	bit 3,(hl)
	ret z
	bit 2,(hl)
	ret z
	set 2,(hl)
	res 3,(hl)
	ret
; 4CDEh. Drops the noise of PSG A and B.
noise_ab_off:
	res 2,(hl)
	res 3,(hl)
	ret
; 4CE3h. A is a song id. Ids 6Ah to EFh load song_bank from song_banks (index id minus 6Ah).
song_bank_select:
	cp 06ah
	ret c
	cp 0f0h
	ret nc
	sub 06ah
	ld hl,song_banks
	add a,l
	ld l,a
	jp nc,song_bank_select_set
	inc h
song_bank_select_set:
	ld a,(hl)
	ld (song_bank),a
	ret
; 4CF9h. One byte per song id from 6Ah to AAh: the bank that sound_play selects at A000h (through B000h) for that song data.
song_banks:
	defb 014h,014h,037h,037h,037h,037h,037h,037h,037h,037h,013h,014h,03bh,016h,03bh,014h
	defb 017h,014h,013h,013h,037h,03bh,015h,013h,014h,013h,015h,013h,013h,013h,013h,015h
	defb 014h,013h,03bh,014h,015h,015h,015h,015h,015h,014h,013h,013h,015h,015h,014h,015h
	defb 03bh,015h,015h,013h,03bh,015h,014h,015h,016h,016h,017h,014h,013h,017h,017h,017h
	defb 013h
; 4D3Ah. Puts song_bank at A000h.
bank_a000_select:
	ld a,(song_bank)
	ld (0b000h),a
	ret
; 4D41h. A is a command D0h or more. Jumps through the table jt_cmd (47 words) at A minus D0h; DE is the stream position.
cmd_dispatch:
	sub 0d0h
	ld hl,jt_cmd
	add a,a
	add a,l
	ld l,a
	jp nc,cmd_dispatch_jump
	inc h
cmd_dispatch_jump:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	jp (hl)
; 4D52h. Commands D0h to FEh, one word each. See cmd_dispatch.
jt_cmd:
	defw cmd_octave
	defw cmd_octave
	defw cmd_octave
	defw cmd_octave
	defw cmd_octave
	defw cmd_octave
	defw cmd_slide_up
	defw cmd_slide_down
	defw cmd_slide_off
	defw cmd_glide
	defw cmd_bend
	defw cmd_min_volume
	defw cmd_min_volume_off
	defw cmd_tap_heard
	defw cmd_vol_env
	defw cmd_unread_off
	defw cmd_drum_fmt
	defw cmd_drum_fmt_noise
	defw cmd_drum_fmt
	defw cmd_drum_fmt_noise
	defw cmd_noise_period
	defw cmd_hw_env
	defw cmd_hw_env_period
	defw cmd_hw_env_fine
	defw cmd_hw_env_off
	defw cmd_tempo
	defw cmd_volume
	defw cmd_adsr
	defw cmd_adsr_off
	defw cmd_adsr_attack
	defw cmd_detune
	defw cmd_detune_off
	defw cmd_pitch_env
	defw cmd_wave_morph
	defw cmd_morph_scc3
	defw cmd_morph_once
	defw cmd_wave_seq
	defw cmd_mark
	defw cmd_morph_off
	defw cmd_unread_on
	defw cmd_wave
	defw cmd_call
	defw cmd_return
	defw cmd_repeat
	defw cmd_loop_to
	defw cmd_jump
	defw cmd_mode
; 4DB0h. Commands D0h to D5h. The octave is the low nibble of the command.
cmd_octave:
	ld a,(de)
	and 00fh
	ld (ix+chan.octave),a
	ret
; 4DB7h. Command D6h. slide_flags 20h (up), then slide_params.
cmd_slide_up:
	ld (ix+chan.slide_flags),020h
; 4DBBh. Reads slide_step, then slide_count (also slide_reload).
slide_params:
	inc de
	ld a,(de)
	ld (ix+chan.slide_step),a
	inc de
	ld a,(de)
	ld (ix+chan.slide_count),a
	ld (ix+chan.slide_reload),a
	ret
; 4DC9h. Command D7h. slide_flags A0h (down), then slide_params.
cmd_slide_down:
	ld (ix+chan.slide_flags),0a0h
	jp slide_params
; 4DD0h. Command D8h. Clears slide_flags.
cmd_slide_off:
	xor a
	ld (ix+chan.slide_flags),a
	ret
; 4DD5h. Command D9h. slide_flags 38h, or BCh when the next byte is D7h; then slide_params.
cmd_glide:
	inc de
	ld a,(de)
	cp 0d7h
	jp z,cmd_glide_down
	ld (ix+chan.slide_flags),038h
	jp slide_params
; 4DE3h. D7h after D9h: on the same note the glide goes down.
cmd_glide_down:
	ld (ix+chan.slide_flags),0bch
	jp slide_params
; 4DEAh. Command DAh. slide_flags 2, with bit 7 set unless the next byte is D6h; reads slide_step.
cmd_bend:
	ld (ix+chan.slide_flags),002h
	inc de
	ld a,(de)
	cp 0d6h
	jp z,cmd_bend_step
	set 7,(ix+chan.slide_flags)
cmd_bend_step:
	inc de
	ld a,(de)
	ld (ix+chan.slide_step),a
	ret
; 4DFFh. Command DBh. min_volume is the next byte.
cmd_min_volume:
	inc de
	ld a,(de)
	ld (ix+chan.min_volume),a
	ret
; 4E05h. Command DCh. Clears min_volume.
cmd_min_volume_off:
	xor a
	ld (ix+chan.min_volume),a
	ret
; 4E0Ah. Command DDh. Sets story_tap_heard. The tap-code song is the one that has it,
; and Pettrovich answers only after it.
cmd_tap_heard:
	push hl
	ld hl,story_flags+(story_tap_heard>>3)
	set 7-(story_tap_heard&7),(hl)
	pop hl
	ret
; 4E12h. Command DEh. env_id is the next byte, then volume is the high nibble of the one after, with env_gate_params. A volume envelope of the table at 6430h.
cmd_vol_env:
	inc de
	ld a,(de)
	ld (ix+chan.env_id),a
	inc de
	ld a,(de)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.volume),a
; 4E22h. gate_ratio is the low nibble of the byte, then release and release_wait (its high nibble) come from the next.
env_gate_params:
	ld a,(de)
	and 00fh
	ld (ix+chan.gate_ratio),a
	inc de
	ld a,(de)
	ld (ix+chan.release),a
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.release_wait),a
	ret
; 4E37h. Command DFh. Clears bit 7 of play_flags.
cmd_unread_off:
	res 7,(ix+chan.play_flags)
	ret
; 4E3Ch. Commands E0h and E2h. Clears bit 7 of play_flags, out_flags is the low 2 bits of the command byte (the drum note layout), and fixed_len is the next byte. A layout of 0 does not consume it.
cmd_drum_fmt:
	res 7,(ix+chan.play_flags)
	ld a,(de)
	and 003h
	ld (ix+chan.out_flags),a
	ld b,a
	inc de
	ld a,(de)
	ld (ix+chan.fixed_len),a
	ld a,b
	or a
	ret nz
	dec de
	ret
; 4E51h. Commands E1h and E3h. As cmd_drum_fmt, and turns the noise on: noise_c on PSG
; C, noise_ab on the others.
cmd_drum_fmt_noise:
	ld a,(chan_bit)
	cp 004h
	ld a,(psg_todo)
	jp nz,drum_fmt_noise_ab
	set 0,a
	res 1,a
	ld (psg_todo),a
	jp cmd_drum_fmt
; 4E66h. PSG A or B.
drum_fmt_noise_ab:
	set 2,a
	res 3,a
	ld (psg_todo),a
	jp cmd_drum_fmt
; 4E70h. Command E4h. The next byte and 1Fh is the noise period, noise_c on PSG C,
; noise_ab on the others.
cmd_noise_period:
	inc de
	ld a,(de)
	and 01fh
	ld b,a
	ld a,(chan_bit)
	cp 004h
	ld a,b
	jp nz,noise_ab_set
	ld (noise_c),a
	ld a,(psg_todo)
	set 0,a
	res 1,a
	ld (psg_todo),a
	ret
; 4E8Ch. PSG A or B.
noise_ab_set:
	ld (noise_ab),a
	ld a,(psg_todo)
	set 2,a
	res 3,a
	ld (psg_todo),a
	ret
; 4E9Ah. Command E5h. Clears bit 3 and sets bit 2 of out_flags. The three bytes after it are the PSG envelope shape (register 13) and period high and low (registers 12 and 11); psg_todo flags them for the output stage.
cmd_hw_env:
	inc de
	res 3,(ix+chan.out_flags)
	ld a,(de)
	ld (hw_env_shape),a
	ld hl,psg_todo
	ld a,(hl)
	set 5,a
	ld (hl),a
; 4EAAh. Command E6h. As cmd_hw_env without the shape: period high and low.
cmd_hw_env_period:
	inc de
	ld a,(de)
	ld (hw_env_hi),a
	ld hl,psg_todo
	ld a,(hl)
	set 6,a
	ld (hl),a
; 4EB6h. Command E7h. As cmd_hw_env with only the low period byte.
cmd_hw_env_fine:
	inc de
	ld a,(de)
	ld (hw_env_lo),a
	ld hl,psg_todo
	ld a,(hl)
	set 7,a
	ld (hl),a
	set 2,(ix+chan.out_flags)
	ret
; 4EC7h. Command E8h. Clears psg_todo and bits 2 and 3 of out_flags.
cmd_hw_env_off:
	ld hl,psg_todo
	xor a
	ld (hl),a
	ld a,(ix+chan.out_flags)
	and 0f3h
	ld (ix+chan.out_flags),a
	ret
; 4ED5h. Command E9h. tempo is the next byte; clears delay_hi.
cmd_tempo:
	inc de
	ld a,(de)
	ld (ix+chan.tempo),a
	xor a
	ld (ix+chan.delay_hi),a
	ret
; 4EDFh. Command EAh. volume is the low nibble of the next byte.
cmd_volume:
	inc de
	ld a,(de)
	and 00fh
	ld (ix+chan.volume),a
	ret
; 4EE7h. Command EBh. Turns env_id off and sets up ADSR: adsr_flags gets bit 0, the high nibble of the next byte starts decay_time (a value of 8 or more sets bits 1 and 5), the low nibble fall_rate (8 or more sets bit 4), then fall_count and env_gate_params.
cmd_adsr:
	inc de
	ld (ix+chan.env_id),000h
	ld a,(ix+chan.adsr_flags)
	and 080h
	or 001h
	ld (ix+chan.adsr_flags),a
	ld a,(de)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	cp 008h
	jp c,cmd_adsr_decay
	set 1,(ix+chan.adsr_flags)
	set 5,(ix+chan.adsr_flags)
	res 3,a
cmd_adsr_decay:
	ld (ix+chan.decay_time),a
	ld a,(de)
	and 00fh
	cp 008h
	jp c,cmd_adsr_fall
	set 4,(ix+chan.adsr_flags)
	res 3,a
cmd_adsr_fall:
	ld (ix+chan.fall_rate),a
	inc de
	ld a,(de)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.fall_count),a
	jp env_gate_params
; 4F2Eh. Command ECh. Keeps only bits 6 and 7 of adsr_flags: ends ADSR.
cmd_adsr_off:
	ld a,(ix+chan.adsr_flags)
	and 0c0h
	ld (ix+chan.adsr_flags),a
	ret
; 4F37h. Command EDh. attack is the next byte: the frames a step, also in attack_wait, and
; the volume the note starts at.
cmd_adsr_attack:
	inc de
	ld a,(de)
	ld (ix+chan.attack),a
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.attack_wait),a
	ret
; 4F46h. Command EEh. detune is the next byte (bit 7 set subtracts); sets bit 1 of play_flags.
cmd_detune:
	inc de
	ld a,(de)
	ld (ix+chan.detune),a
	set 1,(ix+chan.play_flags)
	ret
; 4F50h. Command EFh. Clears bit 1 of play_flags.
cmd_detune_off:
	res 1,(ix+chan.play_flags)
	ret
; 4F55h. Command F0h. pitch_id is the next byte (0 turns it off, otherwise bit 7 is set). Then a byte: its high nibble n sets pitch_delay (0 for 0, tempo for 1, otherwise out_volume plus tempo times n minus 1) and its low nibble is pitch_mul.
cmd_pitch_env:
	inc de
	ld a,(de)
	ld (ix+chan.pitch_id),a
	or a
	ret z
	set 7,(ix+chan.pitch_id)
	inc de
	ld a,(de)
	srl a
	srl a
	srl a
	srl a
	or a
	jp z,cmd_pitch_env_set
	dec a
	jp z,cmd_pitch_env_tempo
	ld c,a
	ld a,(ix+chan.out_volume)
cmd_pitch_env_delay:
	add a,(ix+chan.tempo)
	dec c
	jp nz,cmd_pitch_env_delay
cmd_pitch_env_set:
	ld (ix+chan.pitch_delay),a
	ld a,(de)
	and 00fh
	ld (ix+chan.pitch_mul),a
	ret
; 4F87h. A high nibble of 1: the delay is tempo.
cmd_pitch_env_tempo:
	ld a,(ix+chan.tempo)
	jp cmd_pitch_env_set
; 4F8Dh. Command F1h. Starts a morph on SCC 2: wave a (bit 7 set goes there and back),
; wave b, morph_shift and morph_rate.
cmd_wave_morph:
	res 4,(ix+chan.wave_seq_flags)
	ld a,001h
	ld (morph_flags),a
	inc de
	ld a,(de)
	bit 7,a
	jp z,cmd_wave_morph_waves
	res 7,a
	ld c,a
	ld a,005h
	ld (morph_flags),a
	ld a,c
cmd_wave_morph_waves:
	call wave_addr
	ld a,(hl)
	ld (morph_wave_a),a
	inc hl
	ld a,(hl)
	ld (morph_wave_a+1),a
	inc de
	ld a,(de)
	call wave_addr
	ld a,(hl)
	ld (morph_wave_b),a
	inc hl
	ld a,(hl)
	ld (morph_wave_b+1),a
	inc de
	ld a,(de)
	and 00fh
	ld (morph_shift),a
	inc de
	ld a,(de)
	ld (morph_rate),a
	ret
; 4FCDh. HL is wave_ptrs plus twice A.
wave_addr:
	ld hl,wave_ptrs
	add a,a
	add a,l
	ld l,a
	ret nc
	inc h
	ret
; 4FD6h. Command F2h. With a byte other than 0, SCC 3 plays the morphing wave as well.
cmd_morph_scc3:
	inc de
	ld a,(de)
	or a
	ld a,(morph_flags)
	jp z,morph_scc3_off
	set 3,a
	ld (morph_flags),a
	ret
; 4FE5h. Not any more.
morph_scc3_off:
	res 3,a
	ld (morph_flags),a
	ret
; 4FEBh. Command F3h. With a byte other than 0 the morph starts over only at the first
; note, not at each one.
cmd_morph_once:
	inc de
	ld a,(de)
	or a
	ld a,(morph_flags)
	jp z,morph_once_off
	set 6,a
	ld (morph_flags),a
	ret
; 4FFAh. At each one again.
morph_once_off:
	res 6,a
	ld (morph_flags),a
	ret
; 5000h. Command F4h. Sets bit 4 of wave_seq_flags and reads four wave ids into wave_seq0 to wave_seq3: the waves wave_select uses at the start of the note, at the end of the decay, after the envelope and at the release.
cmd_wave_seq:
	set 4,(ix+chan.wave_seq_flags)
	inc de
	ld a,(de)
	ld (ix+chan.wave_seq0),a
	inc de
	ld a,(de)
	ld (ix+chan.wave_seq1),a
	inc de
	ld a,(de)
	ld (ix+chan.wave_seq2),a
	inc de
	ld a,(de)
	ld (ix+chan.wave_seq3),a
	ret
; 5019h. Command F5h. Stores the stream position in mark_lo/hi: where cmd_repeat returns to.
cmd_mark:
	ld (ix+chan.mark_lo),e
	ld (ix+chan.mark_hi),d
	ret
; 5020h. Command F6h. Ends the morph.
cmd_morph_off:
	xor a
	ld (morph_flags),a
	ret
; 5025h. Command F7h. Sets bit 7 of play_flags and stores the next byte in unread_20.
; Nothing reads either.
cmd_unread_on:
	set 7,(ix+chan.play_flags)
	inc de
	ld a,(de)
	ld (ix+chan.unread_20),a
	ret
; 502Fh. Command F8h. Clears bit 4 of wave_seq_flags and selects the wave of the next byte (wave_select).
cmd_wave:
	res 4,(ix+chan.wave_seq_flags)
	inc de
	ld a,(de)
; 5035h. A is a wave id. Sets bit 7 of adsr_flags (the SCC stage reloads the wave) and wave_lo/hi to the address in wave_ptrs.
wave_select:
	set 7,(ix+chan.adsr_flags)
	ld hl,wave_ptrs
	add a,a
	add a,l
	ld l,a
	jp nc,wave_select_set
	inc h
wave_select_set:
	ld a,(hl)
	ld (ix+chan.wave_lo),a
	inc hl
	ld a,(hl)
	ld (ix+chan.wave_hi),a
	ret
; 504Dh. Command F9h. Jumps to the address after it (stream_jump) and stores the return position in return_lo/hi.
cmd_call:
	call stream_jump
	ld (ix+chan.return_lo),l
	ld (ix+chan.return_hi),h
	ret
; 5057h. Command FAh. Returns to the position in return_lo/hi.
cmd_return:
	ld e,(ix+chan.return_lo)
	ld d,(ix+chan.return_hi)
	ret
; 505Eh. Command FBh. The next byte is a count. Counts repeat_a up; until the count returns to mark, then clears repeat_a.
cmd_repeat:
	inc de
	ld b,(ix+chan.repeat_a)
	inc b
	ld a,(de)
	cp b
	jp z,repeat_a_clear
	ld (ix+chan.repeat_a),b
	ld e,(ix+chan.mark_lo)
	ld d,(ix+chan.mark_hi)
	ret
; 5072h. Clears byte 5.
repeat_a_clear:
	ld (ix+chan.repeat_a),000h
	ret
; 5077h. Command FCh. The next byte is a count, a word is the target. Counts repeat_b up and jumps to the target until the count, then skips it.
cmd_loop_to:
	inc de
	ld b,(ix+chan.repeat_b)
	inc b
	ld a,(de)
	cp b
	jp z,repeat_b_clear
	ld (ix+chan.repeat_b),b
; 5084h. DE is the stream. Takes the address word after it as the new position (minus one).
stream_jump:
	inc de
	ld a,(de)
	ld l,a
	inc de
	ld a,(de)
	ld h,a
	ex de,hl
	dec de
	ret
; 508Dh. Clears byte 6.
repeat_b_clear:
	inc de
	inc de
	ld (ix+chan.repeat_b),000h
	ret
; 5094h. Command FDh. Jumps to the address after it.
cmd_jump:
	jp stream_jump
; 5097h. Command FEh. mode is the next byte. Mode 1 restores play_flags and adsr_flags from kept_play and kept_adsr; leaving mode 1 saves them and clears both.
cmd_mode:
	inc de
	ld b,(ix+chan.mode)
	ld a,(de)
	ld (ix+chan.mode),a
	cp 001h
	ld a,b
	jp z,flags_restore
	cp 001h
	ret nz
	ld a,(ix+chan.play_flags)
	ld (ix+chan.kept_play),a
	ld a,(ix+chan.adsr_flags)
	ld (ix+chan.kept_adsr),a
	xor a
	ld (ix+chan.play_flags),a
	ld (ix+chan.adsr_flags),a
	ret
; 50BCh. Returns when A is 1.
flags_restore:
	cp 001h
	ret z
	ld a,(ix+chan.kept_play)
	ld (ix+chan.play_flags),a
	ld a,(ix+chan.kept_adsr)
	ld (ix+chan.adsr_flags),a
	ret
; 50CCh. The output stage of every frame: PSG flags, tone, noise, envelope and mixer writes, then the SCC scan, gate, flush and wave steps.
tick_output:
	call scc_gate_both
	call psg_tone_out
	call psg_noise_out
	call psg_env_out
	call psg_mixer_out
	call scc_scan
	call scc_gate_scan
	call scc_flush
	jp scc_waves
; 50E7h. Returns when bit 0 of psg_a+chan.out_flags is clear.
scc_gate_both:
	ld a,(psg_a+chan.out_flags)
	bit 0,a
	ret z
	ld a,(psg_c+chan.out_flags)
	bit 0,a
	ret z
	ld hl,psg_a+chan.out_flags
	res 1,(hl)
	res 0,(hl)
	ret
; 50FBh. Writes the PSG tone period (registers 0 to 5) and volume (8 to 10) of the three PSG channels from out_period and out_volume.
psg_tone_out:
	ld b,000h
	ld c,008h
	ld hl,psg_a+chan.out_period_lo
	call psg_chan_out
	ld hl,psg_b+chan.out_period_lo
	call psg_chan_out
	ld hl,psg_c+chan.out_period_lo
; 510Eh. HL is a PSG channel record at out_period_lo, B the first register, C the volume register. Writes the period and the volume.
psg_chan_out:
	ld e,(hl)
	ld a,b
	call psg_write
	inc hl
	inc b
	ld e,(hl)
	ld a,b
	call psg_write
	inc hl
	ld e,(hl)
	ld a,c
	inc b
	inc c
	inc hl
	bit 3,(hl)
	ret nz
	call psg_write
	bit 2,(hl)
	ret z
	set 3,(hl)
	ret
; 512Ch. Writes the noise period, register 6. PSG C comes first.
psg_noise_out:
	ld hl,psg_todo
	bit 0,(hl)
	jp z,psg_noise_ab
	res 0,(hl)
	set 1,(hl)
	ld a,(noise_c)
	ld e,a
	ld a,006h
	jp psg_noise_set
; 5141h. noise_ab, unless PSG C has the noise.
psg_noise_ab:
	bit 1,(hl)
	ret nz
	bit 2,(hl)
	ret z
	res 2,(hl)
	set 3,(hl)
	ld a,(noise_ab)
	ld e,a
	ld a,006h
psg_noise_set:
	jp psg_write
; 5154h. Writes the envelope registers 11, 12 and 13 from hw_env_lo, hw_env_hi and hw_env_shape when flagged in psg_todo.
psg_env_out:
	ld hl,psg_todo
	bit 7,(hl)
	ret z
	res 7,(hl)
	ld a,(hw_env_lo)
	ld e,a
	ld a,00bh
	call psg_write
	bit 6,(hl)
	ret z
	res 6,(hl)
	ld a,(hw_env_hi)
	ld e,a
	ld a,00ch
	call psg_write
	bit 5,(hl)
	ret z
	res 5,(hl)
	ld a,(hw_env_shape)
	ld e,a
	ld a,00dh
	jp psg_write
; 5181h. Builds the mixer value from the out_flags of the three channels with mixer_bits_a to c and writes register 7.
psg_mixer_out:
	ld hl,psg_a+chan.out_flags
	ld a,(hl)
	ld hl,mixer_bits_a
	call mixer_index
	ld b,(hl)
	ld hl,psg_b+chan.out_flags
	ld a,(hl)
	ld hl,mixer_bits_b
	call mixer_index
	ld c,(hl)
	ld hl,psg_c+chan.out_flags
	ld a,(hl)
	ld hl,mixer_bits_c
	call mixer_index
	ld a,(hl)
	or b
	or c
; 51A4h. A is the mixer value. Stores it in psg_mixer and writes it to register 7.
psg_mixer_set:
	ld e,a
	ld (psg_mixer),a
	ld a,007h
	jp psg_write
; 51ADh. HL plus A and 3.
mixer_index:
	and 003h
	ld e,a
	ld d,000h
	add hl,de
	ret
; 51B4h. PSG mixer bits for channel A, indexed by out_flags and 3: bit 0 is noise on, bit 1 is tone on. 80h is both, 89h is neither.
mixer_bits_a:
	defb 089h,081h,088h,080h
; 51B8h. As mixer_bits_a, for channel B.
mixer_bits_b:
	defb 092h,082h,090h,080h
; 51BCh. As mixer_bits_a, for channel C.
mixer_bits_c:
	defb 0a4h,084h,0a0h,080h
; 51C0h. Compares the periods and volumes of the five SCC channels with the register shadow at scc_shadow. Changed ones are copied and marked in the bit set at scc_changed and scc_changed+1.
scc_scan:
	ld ix,scc_changed
	ld bc,scc_shadow_vol
	ld de,scc_shadow
	ld hl,scc_1+chan.out_period_lo
	ld a,(de)
	res 0,(ix+000h)
	cp (hl)
	jp z,scc_scan_1_hi
	set 0,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_1_hi:
	inc de
	inc hl
	ld a,(de)
	res 1,(ix+000h)
	cp (hl)
	jp z,scc_scan_1_vol
	set 1,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_1_vol:
	inc de
	inc hl
	res 2,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_2
	set 2,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_2:
	inc bc
	ld hl,scc_2+chan.out_period_lo
	ld a,(de)
	res 2,(ix+000h)
	cp (hl)
	jp z,scc_scan_2_hi
	set 2,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_2_hi:
	inc de
	inc hl
	ld a,(de)
	res 3,(ix+000h)
	cp (hl)
	jp z,scc_scan_2_vol
	set 3,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_2_vol:
	inc de
	inc hl
	res 3,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_3
	set 3,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_3:
	inc bc
	ld hl,scc_3+chan.out_period_lo
	ld a,(de)
	res 4,(ix+000h)
	cp (hl)
	jp z,scc_scan_3_hi
	set 4,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_3_hi:
	inc de
	inc hl
	ld a,(de)
	res 5,(ix+000h)
	cp (hl)
	jp z,scc_scan_3_vol
	set 5,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_3_vol:
	inc de
	inc hl
	res 4,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_4
	set 4,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_4:
	inc bc
	ld hl,scc_4+chan.out_period_lo
	ld a,(de)
	res 6,(ix+000h)
	cp (hl)
	jp z,scc_scan_4_hi
	set 6,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_4_hi:
	inc de
	inc hl
	ld a,(de)
	res 7,(ix+000h)
	cp (hl)
	jp z,scc_scan_4_vol
	set 7,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_4_vol:
	inc de
	inc hl
	res 5,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_5
	set 5,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_5:
	inc bc
	ld hl,scc_5+chan.out_period_lo
	ld a,(de)
	res 0,(ix+001h)
	cp (hl)
	jp z,scc_scan_5_hi
	set 0,(ix+001h)
	ld a,(hl)
	ld (de),a
scc_scan_5_hi:
	inc de
	inc hl
	ld a,(de)
	res 1,(ix+001h)
	cp (hl)
	jp z,scc_scan_5_vol
	set 1,(ix+001h)
	ld a,(hl)
	ld (de),a
scc_scan_5_vol:
	inc de
	inc hl
	res 6,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_end
	set 6,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_end:
	inc bc
	ret
; 52D4h. Builds a bit for each SCC channel whose out_flags is non-zero and, when it differs from scc_shadow_on, stores it and marks bit 7 of scc_changed+1. scc_shadow_on is the SCC channel enable (988Fh).
scc_gate_scan:
	ld e,000h
	ld hl,scc_1+chan.out_flags
	ld c,001h
	ld a,(hl)
	or a
	jp z,scc_gate_scan_1
	ld a,c
scc_gate_scan_1:
	or e
	ld e,a
	ld hl,scc_2+chan.out_flags
	sla c
	ld a,(hl)
	or a
	jp z,scc_gate_scan_2
	ld a,c
scc_gate_scan_2:
	or e
	ld e,a
	ld hl,scc_3+chan.out_flags
	sla c
	ld a,(hl)
	or a
	jp z,scc_gate_scan_3
	ld a,c
scc_gate_scan_3:
	or e
	ld e,a
	ld hl,scc_4+chan.out_flags
	sla c
	ld a,(hl)
	or a
	jp z,scc_gate_scan_4
	ld a,c
scc_gate_scan_4:
	or e
	ld e,a
	ld hl,scc_5+chan.out_flags
	sla c
	ld a,(hl)
	or a
	jp z,scc_gate_scan_5
	ld a,c
scc_gate_scan_5:
	or e
	ld e,a
	ld hl,scc_shadow_on
	ld a,(hl)
	cp e
	jp z,scc_gate_clear
	ld (hl),e
	ld hl,scc_changed+1
	set 7,(hl)
	ret
; 5326h. Clears bit 7 of scc_changed+1.
scc_gate_clear:
	ld hl,scc_changed+1
	res 7,(hl)
	ret
; 532Ch. Writes the registers marked in scc_changed and scc_changed+1 from the shadow scc_shadow to the SCC at 9880h (period, volume, enable) with scc_store.
scc_flush:
	ld ix,scc_changed
	ld hl,scc_shadow
	ld de,09880h
	bit 0,(ix+000h)
	call nz,scc_store
	inc hl
	inc de
	bit 1,(ix+000h)
	call nz,scc_store
	inc hl
	inc de
	bit 2,(ix+000h)
	call nz,scc_store
	inc hl
	inc de
	bit 3,(ix+000h)
	call nz,scc_store
	inc hl
	inc de
	bit 4,(ix+000h)
	call nz,scc_store
	inc hl
	inc de
	bit 5,(ix+000h)
	call nz,scc_store
	inc hl
	inc de
	bit 6,(ix+000h)
	call nz,scc_store
	inc hl
	inc de
	bit 7,(ix+000h)
	call nz,scc_store
	inc hl
	inc de
	bit 0,(ix+001h)
	call nz,scc_store
	inc hl
	inc de
	bit 1,(ix+001h)
	call nz,scc_store
	inc hl
	inc de
	bit 2,(ix+001h)
	call nz,scc_store
	inc hl
	inc de
	bit 3,(ix+001h)
	call nz,scc_store
	inc hl
	inc de
	bit 4,(ix+001h)
	call nz,scc_store
	inc hl
	inc de
	bit 5,(ix+001h)
	call nz,scc_store
	inc hl
	inc de
	bit 6,(ix+001h)
	call nz,scc_store
	inc hl
	inc de
	bit 7,(ix+001h)
	ret z
; 53C2h. Stores 3Fh at 9000h, which enables the SCC; copies (HL) to (DE); then sets 12h at 9000h.
scc_store:
	ld a,03fh
	ld (09000h),a
	ld a,(hl)
	ld (de),a
	ld a,012h
	ld (09000h),a
	ret
; 53CFh. Copies the waveform of each SCC channel whose adsr_flags bit 7 is set (wave_lo/hi) to its wave RAM, 9800h, 9820h, 9840h and 9860h. While a morph runs SCC 2, and SCC 3 with bit 3 of morph_flags, take the buffer morph_wave instead.
scc_waves:
	ld ix,scc_1
	bit 7,(ix+chan.adsr_flags)
	jp z,scc_wave_2
	res 7,(ix+chan.adsr_flags)
	ld l,(ix+chan.wave_lo)
	ld h,(ix+chan.wave_hi)
	ld de,09800h
	call scc_wave_copy
scc_wave_2:
	ld a,(morph_flags)
	res 4,a
	ld (morph_flags),a
	ld ix,scc_2
	bit 7,(ix+chan.adsr_flags)
	jp z,scc_wave_3
	res 7,(ix+chan.adsr_flags)
	bit 0,a
	jp z,scc_wave_2_own
	set 4,a
	ld (morph_flags),a
	ld hl,morph_wave
	jp scc_wave_2_copy
; 5411h. Not while it morphs: the wave of the channel.
scc_wave_2_own:
	ld l,(ix+chan.wave_lo)
	ld h,(ix+chan.wave_hi)
scc_wave_2_copy:
	ld de,09820h
	call scc_wave_copy
scc_wave_3:
	ld a,(morph_flags)
	bit 3,a
	jp z,scc_wave_3_own
	bit 4,a
	jp z,scc_wave_4
	ld hl,morph_wave
	jp scc_wave_3_copy
; 5430h. The wave of the channel.
scc_wave_3_own:
	ld ix,scc_3
	bit 7,(ix+chan.adsr_flags)
	jp z,scc_wave_4
	res 7,(ix+chan.adsr_flags)
	ld l,(ix+chan.wave_lo)
	ld h,(ix+chan.wave_hi)
scc_wave_3_copy:
	ld de,09840h
	call scc_wave_copy
scc_wave_4:
	ld ix,scc_4
	bit 7,(ix+chan.adsr_flags)
	ret z
	res 7,(ix+chan.adsr_flags)
	ld l,(ix+chan.wave_lo)
	ld h,(ix+chan.wave_hi)
	ld de,09860h
; 5461h. HL is a wave, DE the wave RAM. Mutes the SCC enable (988Fh), copies 32 bytes, restores it from scc_shadow_on.
scc_wave_copy:
	ld a,03fh
	ld (09000h),a
	xor a
	ld (0988fh),a
	ld b,020h
scc_wave_copy_loop:
	ld a,(hl)
	ld (de),a
	inc hl
	inc de
	djnz scc_wave_copy_loop
	ld a,(scc_shadow_on)
	ld (0988fh),a
	ld a,012h
	ld (09000h),a
	ret
; 547Eh. Writes E to PSG register A (ports A0h and A1h).
psg_write:
	out (0a0h),a
	ex af,af'
	ld a,e
	out (0a1h),a
	ex af,af'
	ret
; 5486h. Twelve words, one per note 0 to 0Bh: the drum stream a rhythm note runs when mode 0, octave 0 is set in the channel mode.
drum_tab_a:
	defw 054e6h,054efh,05508h,0551dh,05532h,05547h,05560h,05584h,05595h,055beh,055d4h,055f2h
; 549Eh. Twelve words, one per note 0 to 0Bh: the drum stream a rhythm note runs when mode 0, octave 1 or more is set in the channel mode.
drum_tab_b:
	defw 05614h,05635h,05653h,0566ch,05685h,056a0h,056bdh,056deh,056ffh,05720h,05741h,05741h
; 54B6h. Twelve words, one per note 0 to 0Bh: the drum stream a rhythm note runs when mode bit 3 is set in the channel mode.
drum_tab_c:
	defw 05742h,05742h,05742h,05742h,05742h,05742h,05742h,05742h,05742h,05742h,05742h,05742h
; 54CEh. Twelve words, one per note 0 to 0Bh: the drum stream a rhythm note runs when mode bit 4 is set in the channel mode.
drum_tab_d:
	defw 05743h,05749h,0574fh,05763h,05782h,05795h,057a8h,057bdh,057d2h,057eeh,0580ah,05819h
; 54E6h. Drum stream a0: ordinary stream commands, FFh ends.
drum_a0:
	defb 0e3h,001h,0e4h,000h,070h,00bh,050h,00ah,0ffh
; 54EFh. Drum stream a1: ordinary stream commands, FFh ends.
drum_a1:
	defb 0e3h,001h,0e4h,000h,070h,00ah,050h,009h,0e2h,008h,000h,000h,0e3h,001h,010h,009h
	defb 0e2h,008h,000h,000h,0e3h,001h,000h,009h,0ffh
; 5508h. Drum stream a2: ordinary stream commands, FFh ends.
drum_a2:
	defb 0e3h,001h,0e4h,003h,080h,00bh,0e3h,004h,0e4h,001h,060h,00ah,050h,00ah,040h,00ah
	defb 030h,00ah,020h,009h,0ffh
; 551Dh. Drum stream a3: ordinary stream commands, FFh ends.
drum_a3:
	defb 0e2h,001h,0e5h,004h,000h,070h,000h,000h,0e8h,0e1h,001h,0e4h,001h,007h,006h,005h
	defb 004h,003h,002h,001h,0ffh
; 5532h. Drum stream a4: ordinary stream commands, FFh ends.
drum_a4:
	defb 0e2h,001h,0e5h,00ah,000h,070h,000h,000h,0e8h,0e1h,001h,0e4h,004h,007h,006h,005h
	defb 004h,003h,002h,001h,0ffh
; 5547h. Drum stream a5: ordinary stream commands, FFh ends.
drum_a5:
	defb 0e2h,001h,0e5h,00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h,006h
	defb 005h,004h,003h,002h,002h,001h,001h,000h,0ffh
; 5560h. Drum stream a6: ordinary stream commands, FFh ends.
drum_a6:
	defb 0e2h,001h,0e5h,00ah,000h,012h,0c4h,000h,0e8h,0e1h,001h,0e4h,008h,009h,008h,007h
	defb 006h,005h,0e4h,00ah,0e1h,002h,006h,005h,004h,003h,002h,001h,000h,0e1h,006h,0e4h
	defb 00bh,001h,000h,0ffh
; 5584h. Drum stream a7: ordinary stream commands, FFh ends.
drum_a7:
	defb 0e2h,001h,0a1h,080h,0e1h,001h,0e4h,004h,007h,006h,005h,004h,003h,002h,001h,000h
	defb 0ffh
; 5595h. Drum stream a8: ordinary stream commands, FFh ends.
drum_a8:
	defb 0e2h,001h,0e5h,00ah,000h,060h,000h,000h,0e8h,0e1h,001h,0e4h,008h,009h,0e3h,002h
	defb 0e4h,005h,070h,00eh,060h,00dh,050h,00ch,040h,00bh,030h,00ah,020h,009h,010h,008h
	defb 0e4h,002h,020h,00bh,010h,00ah,000h,009h,0ffh
; 55BEh. Drum stream a9: ordinary stream commands, FFh ends.
drum_a9:
	defb 0e2h,002h,0e5h,009h,000h,0a0h,0a2h,080h,0e1h,001h,0e4h,008h,006h,0e4h,003h,005h
	defb 004h,003h,002h,001h,000h,0ffh
; 55D4h. Drum stream aa: ordinary stream commands, FFh ends.
drum_aa:
	defb 0e2h,001h,0e5h,008h,001h,000h,000h,001h,0e8h,064h,000h,054h,080h,045h,000h,0e2h
	defb 003h,005h,000h,0e2h,001h,004h,000h,004h,080h,005h,000h,006h,000h,0ffh
; 55F2h. Drum stream ab: ordinary stream commands, FFh ends.
drum_ab:
	defb 0e2h,001h,0e5h,008h,001h,080h,097h,000h,098h,000h,0e8h,0e2h,001h,064h,000h,054h
	defb 080h,045h,000h,0e2h,003h,005h,000h,0e2h,001h,004h,000h,004h,080h,005h,000h,006h
	defb 000h,0ffh
; 5614h. Drum stream b0: ordinary stream commands, FFh ends.
drum_b0:
	defb 0e2h,001h,091h,0c0h,0e1h,001h,0e4h,004h,007h,006h,005h,004h,003h,0e1h,002h,0e4h
	defb 003h,004h,003h,002h,001h,0e4h,002h,002h,001h,000h,0e1h,003h,0e4h,001h,001h,000h
	defb 0ffh
; 5635h. Drum stream b1: ordinary stream commands, FFh ends.
drum_b1:
	defb 0e2h,001h,080h,046h,0e1h,001h,0e4h,001h,009h,008h,007h,006h,005h,004h,003h,002h
	defb 001h,0e1h,003h,004h,003h,002h,001h,0e1h,00ah,0e4h,000h,001h,000h,0ffh
; 5653h. Drum stream b2: ordinary stream commands, FFh ends.
drum_b2:
	defb 0e2h,001h,0a1h,02ah,091h,04ah,081h,055h,071h,060h,061h,06ah,051h,075h,041h,080h
	defb 031h,08ah,021h,095h,011h,0a0h,001h,0b0h,0ffh
; 566Ch. Drum stream b3: ordinary stream commands, FFh ends.
drum_b3:
	defb 0e2h,001h,0b1h,05ah,091h,080h,081h,08ah,071h,095h,061h,0a0h,051h,0aah,041h,0b5h
	defb 031h,0c0h,021h,0cah,011h,0d5h,001h,0e0h,0ffh
; 5685h. Drum stream b4: ordinary stream commands, FFh ends.
drum_b4:
	defb 0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h,061h,0eah,051h,0f5h
	defb 042h,000h,032h,00ah,022h,015h,012h,020h,002h,030h,0ffh
; 56A0h. Drum stream b5: ordinary stream commands, FFh ends.
drum_b5:
	defb 0e2h,001h,0c1h,0e0h,0b2h,010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h,045h
	defb 052h,050h,042h,05ah,032h,065h,022h,070h,012h,07ah,002h,085h,0ffh
; 56BDh. Drum stream b6: ordinary stream commands, FFh ends.
drum_b6:
	defb 0e2h,001h,061h,0f8h,0e1h,001h,0e4h,004h,005h,004h,003h,002h,001h,0e1h,002h,0e4h
	defb 003h,002h,001h,000h,000h,0e4h,002h,000h,000h,000h,0e1h,003h,0e4h,001h,000h,000h
	defb 0ffh
; 56DEh. Drum stream b7: ordinary stream commands, FFh ends.
drum_b7:
	defb 0e2h,001h,071h,0f8h,0e1h,001h,0e4h,004h,005h,004h,003h,002h,001h,0e1h,002h,0e4h
	defb 003h,002h,001h,001h,000h,0e4h,002h,001h,000h,000h,0e1h,003h,0e4h,001h,000h,000h
	defb 0ffh
; 56FFh. Drum stream b8: ordinary stream commands, FFh ends.
drum_b8:
	defb 0e2h,001h,081h,0f8h,0e1h,001h,0e4h,004h,006h,005h,004h,003h,002h,0e1h,002h,0e4h
	defb 003h,003h,002h,001h,000h,0e4h,002h,001h,000h,000h,0e1h,003h,0e4h,001h,000h,000h
	defb 0ffh
; 5720h. Drum stream b9: ordinary stream commands, FFh ends.
drum_b9:
	defb 0e2h,001h,091h,0f8h,0e1h,001h,0e4h,004h,007h,006h,005h,004h,003h,0e1h,002h,0e4h
	defb 003h,004h,003h,002h,001h,0e4h,002h,002h,001h,000h,0e1h,003h,0e4h,001h,001h,000h
	defb 0ffh
; 5741h. Drum stream ba: ordinary stream commands, FFh ends.
drum_ba:
	defb 0ffh
; 5742h. Drum stream c0: ordinary stream commands, FFh ends.
drum_c0:
	defb 0ffh
; 5743h. Drum stream d0: ordinary stream commands, FFh ends.
drum_d0:
	defb 0e1h,001h,0e4h,001h,009h,0ffh
; 5749h. Drum stream d1: ordinary stream commands, FFh ends.
drum_d1:
	defb 0e1h,001h,0e4h,001h,007h,0ffh
; 574Fh. Drum stream d2: ordinary stream commands, FFh ends.
drum_d2:
	defb 0e1h,001h,0e4h,005h,005h,0e4h,002h,007h,0e4h,000h,008h,0e1h,004h,007h,006h,005h
	defb 004h,003h,002h,0ffh
; 5763h. Drum stream d3: ordinary stream commands, FFh ends.
drum_d3:
	defb 0e3h,001h,0e4h,005h,070h,00dh,0e4h,002h,080h,00bh,0e4h,000h,090h,009h,0e3h,004h
	defb 080h,00bh,070h,00bh,060h,00bh,050h,00bh,040h,00bh,030h,00bh,020h,00bh,0ffh
; 5782h. Drum stream d4: ordinary stream commands, FFh ends.
drum_d4:
	defb 0e1h,001h,0e4h,014h,005h,0e2h,001h,052h,000h,0e1h,001h,0e4h,010h,004h,003h,0e4h
	defb 006h,002h,0ffh
; 5795h. Drum stream d5: ordinary stream commands, FFh ends.
drum_d5:
	defb 0e1h,001h,0e4h,014h,006h,0e2h,001h,062h,000h,0e1h,001h,0e4h,010h,005h,004h,0e4h
	defb 006h,002h,0ffh
; 57A8h. Drum stream d6: ordinary stream commands, FFh ends.
drum_d6:
	defb 0e2h,001h,072h,030h,0e1h,002h,0e4h,005h,007h,0e1h,002h,0e4h,006h,007h,0e4h,008h
	defb 005h,0e4h,004h,004h,0ffh
; 57BDh. Drum stream d7: ordinary stream commands, FFh ends.
drum_d7:
	defb 0e2h,001h,082h,030h,0e1h,002h,0e4h,005h,008h,0e1h,002h,0e4h,006h,008h,0e4h,008h
	defb 006h,0e4h,004h,005h,0ffh
; 57D2h. Drum stream d8: ordinary stream commands, FFh ends.
drum_d8:
	defb 0e2h,001h,092h,030h,0e1h,001h,0e4h,005h,00ah,0e4h,006h,008h,0e4h,008h,007h,0e4h
	defb 004h,006h,0e1h,005h,0e4h,00ah,005h,004h,003h,002h,001h,0ffh
; 57EEh. Drum stream d9: ordinary stream commands, FFh ends.
drum_d9:
	defb 0e2h,001h,0a2h,030h,0e1h,001h,0e4h,005h,00ah,0e4h,006h,009h,0e4h,008h,008h,0e4h
	defb 004h,007h,0e1h,005h,0e4h,00ah,005h,004h,003h,002h,001h,0ffh
; 580Ah. Drum stream da: ordinary stream commands, FFh ends.
drum_da:
	defb 0e2h,001h,0e5h,009h,001h,0a0h,094h,050h,096h,000h,097h,000h,098h,000h,0ffh
; 5819h. Drum stream db: ordinary stream commands, FFh ends.
drum_db:
	defb 0e1h,001h,0e4h,008h,005h,0e4h,007h,008h,0e4h,006h,007h,0e4h,005h,008h,0e4h,004h
	defb 008h,0e4h,004h,008h,0e4h,003h,008h,0e4h,002h,008h,0e1h,001h,0e4h,001h,007h,006h
	defb 005h,004h,003h,002h,0ffh
; 583Eh. Ninety words: the SCC waveform address for each wave id (A of wave_select). Waves 0 to 37h are in this bank, the rest in bank 11h.
wave_ptrs:
	defw 058f2h,05912h,05932h,05952h,05972h,05992h,059b2h,059d2h,059f2h,05a12h,05a32h,05a52h
	defw 05a72h,05a92h,05ab2h,05ad2h,05af2h,05b12h,05b32h,05b52h,05b72h,05b92h,05bb2h,05bd2h
	defw 05bf2h,05c12h,05c32h,05c52h,05c72h,05c92h,05cb2h,05cd2h,05cf2h,05d12h,05d32h,05d52h
	defw 05d72h,05d92h,05db2h,05dd2h,05df2h,05e12h,05e32h,05e52h,05e72h,05e92h,05eb2h,05ed2h
	defw 05ef2h,05f12h,05f32h,05f52h,05f72h,05f92h,05fb2h,05fd2h,05ff2h,06012h,06032h,06052h
	defw 06072h,06092h,060b2h,060d2h,060f2h,06112h,06132h,06152h,06172h,06192h,061b2h,061d2h
	defw 061f2h,06212h,06232h,06252h,06272h,06292h,062b2h,062d2h,062f2h,06312h,06332h,06352h
	defw 06372h,06392h,063b2h,063d2h,063f2h,06412h
; 58F2h. SCC waveform 00h: 32 signed samples.
wave_00:
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,000h
; 5912h. SCC waveform 01h: 32 signed samples.
wave_01:
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h
; 5932h. SCC waveform 02h: 32 signed samples.
wave_02:
	defb 000h,0f8h,0f0h,0e8h,0e0h,0d8h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,088h
	defb 080h,078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h
; 5952h. SCC waveform 03h: 32 signed samples.
wave_03:
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h
; 5972h. SCC waveform 04h: 32 signed samples.
wave_04:
	defb 000h,04eh,062h,06dh,075h,07ah,07dh,07eh,07fh,07eh,07dh,07ah,075h,06dh,062h,04eh
	defb 000h,0b1h,09dh,092h,08ah,085h,082h,081h,080h,081h,082h,085h,08ah,092h,09dh,0b1h
; 5992h. SCC waveform 05h: 32 signed samples.
wave_05:
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h
	defb 000h,0e7h,0cfh,0b9h,0a6h,096h,08bh,083h,080h,083h,08bh,096h,0a6h,0b9h,0cfh,0e7h
; 59B2h. SCC waveform 06h: 32 signed samples.
wave_06:
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h
	defb 000h,010h,020h,030h,040h,050h,060h,070h,07fh,070h,060h,050h,040h,030h,020h,010h
; 59D2h. SCC waveform 07h: 32 signed samples.
wave_07:
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h
; 59F2h. SCC waveform 08h: 32 signed samples.
wave_08:
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h
; 5A12h. SCC waveform 09h: 32 signed samples.
wave_09:
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h
; 5A32h. SCC waveform 0Ah: 32 signed samples.
wave_0a:
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h
	defb 080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,000h,010h,020h,030h,040h,050h,060h,070h
; 5A52h. SCC waveform 0Bh: 32 signed samples.
wave_0b:
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h
	defb 080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h
; 5A72h. SCC waveform 0Ch: 32 signed samples.
wave_0c:
	defb 001h,02ah,040h,050h,05ch,068h,070h,078h,07fh,078h,070h,068h,05ch,050h,040h,02ah
	defb 0ffh,0d6h,0c0h,0b0h,0a4h,098h,090h,088h,081h,088h,090h,098h,0a4h,0b0h,0c0h,0d6h
; 5A92h. SCC waveform 0Dh: 32 signed samples.
wave_0d:
	defb 000h,040h,07fh,040h,001h,0c0h,081h,0c0h,001h,040h,07fh,040h,001h,0c0h,001h,040h
	defb 001h,0e0h,001h,020h,001h,0f0h,001h,010h,001h,0ffh,0ffh,0ffh,0ffh,040h,040h,040h
; 5AB2h. SCC waveform 0Eh: 32 signed samples.
wave_0e:
	defb 078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h
	defb 078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h
; 5AD2h. SCC waveform 0Fh: 32 signed samples.
wave_0f:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
; 5AF2h. SCC waveform 10h: 32 signed samples.
wave_10:
	defb 000h,040h,07fh,040h,001h,010h,020h,02dh,037h,044h,04eh,059h,063h,06ch,073h,078h
	defb 07ch,07fh,07ch,078h,073h,06ch,059h,04eh,044h,037h,02dh,020h,010h,003h,002h,001h
; 5B12h. SCC waveform 11h: 32 signed samples.
wave_11:
	defb 000h,040h,07fh,040h,010h,001h,0eah,0d6h,0c3h,0b9h,0afh,0a4h,09ch,095h,08fh,08ah
	defb 086h,083h,081h,083h,086h,08ah,08fh,095h,09ch,0a4h,0afh,0b9h,0c3h,0d6h,0eah,0ffh
; 5B32h. SCC waveform 12h: 32 signed samples.
wave_12:
	defb 000h,040h,07fh,040h,000h,0c0h,0ffh,0c0h,005h,0ebh,0d6h,0c3h,0b9h,0afh,0a4h,09ch
	defb 095h,08fh,089h,084h,081h,084h,089h,08fh,095h,09ch,0a4h,0afh,0b9h,0c3h,0d6h,0eah
; 5B52h. SCC waveform 13h: 32 signed samples.
wave_13:
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,080h,080h,080h,080h,080h,080h,080h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,07fh,070h,060h,050h,040h,030h,020h,010h
; 5B72h. SCC waveform 14h: 32 signed samples.
wave_14:
	defb 000h,030h,050h,060h,070h,060h,050h,030h,000h,0d0h,0b0h,0a0h,090h,0a0h,0b0h,0d0h
	defb 000h,040h,060h,070h,060h,040h,000h,0c0h,0a0h,090h,0a0h,0c0h,000h,070h,000h,090h
; 5B92h. SCC waveform 15h: 32 signed samples.
wave_15:
	defb 030h,050h,050h,030h,000h,000h,010h,040h,060h,070h,060h,030h,0f0h,0e0h,0e0h,000h
	defb 020h,020h,010h,0c0h,0a0h,090h,0a0h,0c0h,000h,000h,0d0h,0b0h,0b0h,0d0h,000h,000h
; 5BB2h. SCC waveform 16h: 32 signed samples.
wave_16:
	defb 0a0h,090h,090h,0a0h,0a0h,0b0h,0b0h,0b0h,0c0h,0c0h,0d0h,0d0h,0e0h,0e0h,0f0h,0f0h
	defb 000h,000h,010h,010h,020h,020h,030h,030h,040h,040h,050h,050h,060h,060h,060h,050h
; 5BD2h. SCC waveform 17h: 32 signed samples.
wave_17:
	defb 000h,07fh,000h,080h,0a0h,0c0h,0d8h,0f0h,008h,020h,030h,040h,050h,060h,070h,078h
	defb 07ch,07fh,07ch,078h,070h,060h,050h,040h,030h,020h,008h,0f0h,0d8h,0c0h,0a0h,080h
; 5BF2h. SCC waveform 18h: 32 signed samples.
wave_18:
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h
; 5C12h. SCC waveform 19h: 32 signed samples.
wave_19:
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h
; 5C32h. SCC waveform 1Ah: 32 signed samples.
wave_1a:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
; 5C52h. SCC waveform 1Bh: 32 signed samples.
wave_1b:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h,000h,000h
; 5C72h. SCC waveform 1Ch: 32 signed samples.
wave_1c:
	defb 080h,08eh,0a0h,0c0h,0e0h,000h,020h,03fh,03eh,03ch,03ah,037h,031h,029h,020h,01ch
	defb 010h,000h,0e6h,0c0h,0d0h,000h,020h,03fh,010h,0e0h,080h,0c0h,000h,020h,000h,090h
; 5C92h. SCC waveform 1Dh: 32 signed samples.
wave_1d:
	defb 000h,070h,050h,020h,050h,070h,030h,000h,050h,07fh,060h,010h,030h,040h,000h,0b0h
	defb 010h,060h,000h,0e0h,0f0h,000h,0b0h,090h,0c0h,010h,0e0h,0a0h,0c0h,0f0h,0c0h,0a0h
; 5CB2h. SCC waveform 1Eh: 32 signed samples.
wave_1e:
	defb 080h,088h,090h,098h,0a0h,0b0h,0b0h,0b8h,0c0h,0c8h,0d0h,0d8h,0e0h,0e8h,0f0h,0f8h
	defb 000h,008h,010h,018h,020h,028h,030h,038h,040h,048h,050h,058h,060h,068h,070h,078h
; 5CD2h. SCC waveform 1Fh: 32 signed samples.
wave_1f:
	defb 000h,020h,030h,040h,050h,060h,068h,070h,078h,070h,068h,060h,050h,040h,030h,020h
	defb 000h,0e0h,0d0h,0c0h,0b0h,0a0h,098h,090h,088h,090h,098h,0a0h,0b0h,0c0h,0d0h,0e0h
; 5CF2h. SCC waveform 20h: 32 signed samples.
wave_20:
	defb 000h,000h,000h,000h,000h,078h,078h,000h,000h,080h,080h,080h,000h,000h,000h,000h
	defb 078h,078h,078h,000h,080h,080h,000h,000h,000h,000h,078h,078h,000h,000h,080h,080h
; 5D12h. SCC waveform 21h: 32 signed samples.
wave_21:
	defb 078h,078h,078h,078h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h
; 5D32h. SCC waveform 22h: 32 signed samples.
wave_22:
	defb 078h,078h,078h,078h,078h,078h,078h,078h,080h,080h,080h,080h,080h,080h,080h,080h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h
; 5D52h. SCC waveform 23h: 32 signed samples.
wave_23:
	defb 080h,0b0h,0c0h,010h,01ah,02ah,02ch,01ah,000h,0e0h,0d0h,0e0h,022h,053h,070h,075h
	defb 070h,031h,0eah,080h,088h,08ah,08ch,08eh,000h,07fh,075h,073h,062h,000h,0c0h,090h
; 5D72h. SCC waveform 24h: 32 signed samples.
wave_24:
	defb 000h,020h,030h,040h,050h,058h,060h,068h,070h,068h,060h,058h,050h,040h,030h,020h
	defb 000h,0e0h,0d0h,0c0h,0b0h,0a0h,098h,090h,088h,090h,098h,0a0h,0b0h,0c0h,0d0h,0e0h
; 5D92h. SCC waveform 25h: 32 signed samples.
wave_25:
	defb 000h,000h,000h,000h,000h,070h,070h,000h,000h,080h,080h,080h,000h,000h,000h,000h
	defb 070h,070h,070h,000h,080h,080h,000h,000h,000h,000h,070h,070h,000h,000h,080h,080h
; 5DB2h. SCC waveform 26h: 32 signed samples.
wave_26:
	defb 000h,000h,000h,080h,000h,070h,070h,070h,000h,000h,000h,080h,000h,000h,000h,080h
	defb 080h,080h,080h,000h,080h,000h,000h,000h,000h,080h,080h,080h,000h,080h,080h,080h
; 5DD2h. SCC waveform 27h: 32 signed samples.
wave_27:
	defb 000h,030h,0f0h,030h,040h,050h,060h,060h,070h,079h,070h,078h,040h,000h,000h,00eh
	defb 070h,083h,060h,050h,000h,000h,000h,026h,074h,082h,084h,065h,064h,0e4h,093h,084h
; 5DF2h. SCC waveform 28h: 32 signed samples.
wave_28:
	defb 070h,070h,070h,070h,070h,070h,070h,070h,080h,080h,080h,080h,080h,080h,080h,080h
	defb 070h,070h,070h,080h,080h,080h,070h,070h,070h,070h,080h,080h,080h,080h,080h,080h
; 5E12h. SCC waveform 29h: 32 signed samples.
wave_29:
	defb 0a0h,090h,090h,090h,0a0h,0a0h,0b0h,0b0h,0c0h,0c0h,0d0h,0d0h,0e0h,0e0h,0f0h,0f0h
	defb 000h,000h,010h,010h,020h,020h,030h,030h,040h,040h,050h,050h,060h,060h,060h,050h
; 5E32h. SCC waveform 2Ah: 32 signed samples.
wave_2a:
	defb 070h,070h,060h,080h,090h,090h,080h,080h,040h,040h,030h,080h,090h,090h,080h,080h
	defb 020h,020h,010h,080h,090h,090h,080h,080h,000h,000h,0f0h,080h,090h,090h,080h,080h
; 5E52h. SCC waveform 2Bh: 32 signed samples.
wave_2b:
	defb 000h,0f8h,0f0h,0e8h,0e0h,0d8h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,088h
	defb 080h,088h,090h,098h,0a0h,0a8h,0b0h,0b8h,0c0h,0c8h,0d0h,0d8h,0e0h,0e8h,0f0h,0f8h
; 5E72h. SCC waveform 2Ch: 32 signed samples.
wave_2c:
	defb 078h,070h,068h,060h,058h,050h,040h,040h,038h,030h,028h,020h,018h,010h,008h,000h
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
; 5E92h. SCC waveform 2Dh: 32 signed samples.
wave_2d:
	defb 0f8h,0f0h,0e8h,0e0h,0d8h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,088h,080h
	defb 078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h
; 5EB2h. SCC waveform 2Eh: 32 signed samples.
wave_2e:
	defb 000h,005h,00ah,010h,015h,01ah,020h,025h,030h,035h,03ah,040h,045h,04ah,050h,055h
	defb 060h,065h,06ah,065h,06ah,070h,075h,07ah,07fh,070h,060h,050h,040h,030h,020h,010h
; 5ED2h. SCC waveform 2Fh: 32 signed samples.
wave_2f:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h
	defb 080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h
; 5EF2h. SCC waveform 30h: 32 signed samples.
wave_30:
	defb 000h,00ah,015h,020h,02ah,035h,040h,04ah,055h,060h,06ah,075h,07fh,060h,040h,020h
	defb 000h,0e0h,0c0h,0a0h,080h,08ah,095h,0a0h,0aah,0b5h,0c0h,0cah,0d5h,0e0h,0eah,0f5h
; 5F12h. SCC waveform 31h: 32 signed samples.
wave_31:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh
; 5F32h. SCC waveform 32h: 32 signed samples.
wave_32:
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h
; 5F52h. SCC waveform 33h: 32 signed samples.
wave_33:
	defb 000h,07fh,000h,080h,0a0h,0c0h,0d8h,0f0h,008h,020h,030h,040h,050h,060h,070h,078h
	defb 07ch,07fh,07ch,078h,070h,060h,050h,040h,030h,020h,008h,0f0h,0d8h,0c0h,0a0h,080h
; 5F72h. SCC waveform 34h: 32 signed samples.
wave_34:
	defb 000h,07fh,070h,070h,060h,060h,040h,020h,000h,0e0h,0c0h,0a0h,0a0h,090h,090h,080h
	defb 000h,07fh,070h,070h,060h,060h,040h,020h,000h,0e0h,0c0h,0a0h,0a0h,090h,090h,000h
; 5F92h. SCC waveform 35h: 32 signed samples.
wave_35:
	defb 080h,07fh,080h,070h,080h,060h,080h,050h,080h,040h,080h,030h,080h,020h,080h,010h
	defb 080h,000h,080h,0f0h,080h,0e0h,080h,0d0h,080h,0c0h,080h,0b0h,080h,0a0h,080h,090h
; 5FB2h. SCC waveform 36h: 32 signed samples.
wave_36:
	defb 080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh
	defb 080h,07fh,080h,060h,080h,040h,080h,010h,080h,0f0h,080h,0d0h,080h,0b0h,080h,090h
; 5FD2h. SCC waveform 37h: 32 signed samples.
wave_37:
	defb 000h,080h,020h,080h,040h,080h,060h,080h,07fh,080h,060h,080h,040h,080h,020h,080h
	defb 000h,080h,0e0h,080h,0c0h,080h,0a0h,080h,0a0h,080h,0c0h,080h,0e0h,080h,000h,080h
; 5FF2h. The first 14 bytes of SCC waveform 38h. The other 18 are in bank 11h at 6000h.
wave_38:
	defb 080h,080h,080h,080h,080h,080h,010h,080h,080h,080h,080h,080h,080h,080h

; ==== Banks 11h and 12h @ 6000h and 8000h ====

; Banks 11h and 12h at 6000h and 8000h, mapped together with bank 10h by the C340h stub.
; Bank 11h opens with the tail of an SCC waveform, the envelope tables, the song table, and the
; song headers. The rest of both banks is channel streams. A byte below D0h is a note (high
; nibble the note, low nibble the length), D0h to FEh is a command from jt_cmd in bank 10h, and
; FFh ends the stream. The headers also point into banks 13h to 17h, 37h, and 3Bh, which map at
; A000h and are labelled in their own modules.

; 6000h. The last 18 bytes of SCC waveform 38h. The first 14 are in bank 10h at 5FF2h.
wave_38_tail:
	defb 080h,07fh,090h,060h,090h,040h,080h,020h,080h,0f0h,080h,0d0h,080h,0b0h,080h,090h
	defb 080h,080h
; 6012h. SCC waveform 39h: 32 signed samples.
wave_39:
	defb 000h,07fh,000h,080h,020h,0d0h,080h,0b0h,080h,088h,0a0h,0e0h,020h,048h,060h,070h
	defb 07fh,070h,060h,048h,020h,0e0h,0a0h,088h,080h,0b0h,080h,0d0h,020h,080h,000h,07fh
; 6032h. SCC waveform 3Ah: 32 signed samples.
wave_3a:
	defb 000h,07fh,07ah,072h,06ah,060h,052h,042h,030h,010h,0f0h,0c0h,0a8h,098h,08ah,084h
	defb 080h,07fh,000h,080h,060h,000h,080h,030h,0e0h,080h,000h,0c0h,080h,0d0h,0b0h,080h
; 6052h. SCC waveform 3Bh: 32 signed samples.
wave_3b:
	defb 080h,000h,07fh,07dh,07ah,077h,075h,072h,070h,000h,080h,082h,085h,087h,08ah,08ch
	defb 090h,050h,090h,0a0h,090h,0c0h,000h,030h,060h,070h,07fh,050h,020h,0f0h,0c0h,090h
; 6072h. SCC waveform 3Ch: 32 signed samples.
wave_3c:
	defb 080h,080h,080h,080h,080h,080h,080h,010h,080h,080h,080h,080h,080h,080h,080h,080h
	defb 070h,080h,050h,080h,028h,080h,008h,080h,0e8h,080h,0c8h,080h,0a8h,080h,088h,080h
; 6092h. SCC waveform 3Dh: 32 signed samples.
wave_3d:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,07fh,080h,080h,080h,080h,080h,080h,080h
	defb 080h,090h,080h,0b8h,080h,0e0h,080h,008h,080h,008h,080h,0e0h,080h,0b8h,080h,090h
; 60B2h. SCC waveform 3Eh: 32 signed samples.
wave_3e:
	defb 080h,098h,0b8h,0e0h,020h,050h,068h,07fh,068h,050h,020h,0f0h,0d0h,0b8h,0a8h,090h
	defb 090h,0b8h,080h,000h,080h,040h,080h,07fh,080h,040h,080h,000h,080h,0c0h,090h,090h
; 60D2h. SCC waveform 3Fh: 32 signed samples.
wave_3f:
	defb 080h,000h,07fh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,088h
	defb 0a0h,0b8h,0e0h,010h,030h,044h,05ah,06ah,078h,07fh,080h,080h,080h,080h,080h,080h
; 60F2h. SCC waveform 40h: 32 signed samples.
wave_40:
	defb 080h,080h,080h,080h,07fh,080h,090h,0c0h,0e8h,010h,030h,010h,0e8h,0c0h,090h,080h
	defb 07fh,080h,07fh,080h,07fh,080h,040h,080h,010h,080h,0d0h,080h,0a0h,080h,080h,080h
; 6112h. SCC waveform 41h: 32 signed samples.
wave_41:
	defb 080h,07fh,080h,060h,080h,038h,080h,018h,080h,0f8h,080h,0d0h,080h,0b0h,080h,090h
	defb 080h,084h,08ah,09ah,0b2h,0e0h,000h,018h,020h,018h,080h,080h,080h,080h,080h,080h
; 6132h. SCC waveform 42h: 32 signed samples.
wave_42:
	defb 080h,0f0h,070h,000h,080h,0d0h,028h,0d0h,080h,0b0h,0e0h,0b0h,080h,090h,0a0h,090h
	defb 080h,086h,090h,0a0h,0c0h,0e8h,008h,01ah,020h,01ah,008h,0e8h,0c0h,0a0h,090h,086h
; 6152h. SCC waveform 43h: 32 signed samples.
wave_43:
	defb 000h,010h,020h,02ch,038h,044h,050h,058h,060h,050h,040h,034h,028h,01ch,010h,008h
	defb 000h,0f0h,0e0h,0d4h,0c8h,0bch,0b0h,0a8h,0a0h,0b0h,0c0h,0cch,0d8h,0e4h,0f0h,0f8h
; 6172h. SCC waveform 44h: 32 signed samples.
wave_44:
	defb 080h,060h,050h,024h,00ch,018h,000h,0d0h,0dah,0e0h,0c4h,0c0h,0c0h,0bah,0e6h,0f0h
	defb 0e6h,0c4h,0b0h,0bah,0dah,0e0h,0d0h,0dah,0c4h,0bah,0c4h,0bah,092h,090h,0a0h,090h
; 6192h. SCC waveform 45h: 32 signed samples.
wave_45:
	defb 080h,0b0h,0f0h,005h,0bah,0c0h,030h,013h,0d0h,0b0h,050h,0f4h,010h,040h,05ch,060h
	defb 090h,0b0h,0f8h,008h,0e4h,0b2h,036h,01ah,0b2h,020h,05ah,0f8h,020h,0f8h,040h,060h
; 61B2h. SCC waveform 46h: 32 signed samples.
wave_46:
	defb 080h,0d0h,020h,07fh,040h,000h,0c0h,080h,0d0h,020h,07fh,030h,0d0h,080h,0d0h,030h
	defb 07fh,030h,0d0h,080h,0b0h,0e0h,018h,0e0h,0b0h,080h,090h,0a0h,0b0h,0a0h,090h,080h
; 61D2h. SCC waveform 47h: 32 signed samples.
wave_47:
	defb 0a0h,090h,0a0h,0ach,0f0h,00ah,016h,000h,090h,000h,020h,040h,060h,050h,038h,01ch
	defb 0f2h,0e2h,0d6h,0d0h,0d0h,0dah,0dch,0e0h,0e2h,0e2h,0e2h,0e0h,0dch,0d8h,0d0h,0b0h
; 61F2h. SCC waveform 48h: 32 signed samples.
wave_48:
	defb 080h,0aah,0c8h,000h,024h,040h,05ch,070h,07fh,06ah,04ah,026h,000h,0d0h,0a8h,08ch
	defb 080h,0aah,0c8h,000h,024h,040h,05ch,070h,07fh,06ah,04ah,026h,000h,0d0h,0a8h,08ch
; 6212h. SCC waveform 49h: 32 signed samples.
wave_49:
	defb 080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh
	defb 080h,070h,080h,050h,080h,030h,080h,010h,080h,0f0h,080h,0d0h,080h,0b0h,080h,090h
; 6232h. SCC waveform 4Ah: 32 signed samples.
wave_4a:
	defb 080h,07fh,080h,090h,0a6h,0c8h,0e2h,000h,01ah,030h,042h,054h,062h,06ch,076h,07ch
	defb 07fh,07ch,076h,06ch,062h,054h,042h,030h,01ah,000h,0e2h,0c8h,0a6h,090h,08ch,084h
; 6252h. SCC waveform 4Bh: 32 signed samples.
wave_4b:
	defb 080h,0c8h,020h,07fh,030h,0c8h,080h,090h,0a8h,0c0h,0e0h,000h,020h,038h,050h,060h
	defb 070h,078h,07ch,07fh,07ch,078h,070h,060h,050h,038h,020h,000h,0e0h,0c0h,0a8h,090h
; 6272h. SCC waveform 4Ch: 32 signed samples.
wave_4c:
	defb 080h,0c8h,010h,000h,0fah,0fch,0f0h,000h,0e0h,0a0h,0f0h,002h,012h,026h,020h,012h
	defb 010h,008h,006h,000h,0fah,0f5h,0f2h,0f5h,00ch,002h,0fch,0f5h,0e5h,0dah,0d0h,09ah
; 6292h. SCC waveform 4Dh: 32 signed samples.
wave_4d:
	defb 000h,068h,040h,004h,000h,026h,040h,0f5h,010h,040h,020h,0d0h,0f0h,000h,0c0h,080h
	defb 0d0h,030h,0c0h,0a0h,0b0h,0c0h,080h,0d0h,0f0h,040h,010h,0c0h,0d4h,000h,0c0h,0e0h
; 62B2h. SCC waveform 4Eh: 32 signed samples.
wave_4e:
	defb 080h,000h,000h,000h,070h,070h,000h,000h,080h,080h,080h,000h,000h,000h,000h,070h
	defb 070h,070h,080h,07fh,080h,080h,0c0h,000h,020h,034h,040h,034h,020h,000h,0c0h,080h
; 62D2h. SCC waveform 4Fh: 32 signed samples.
wave_4f:
	defb 040h,070h,040h,018h,048h,050h,0e8h,0c8h,0e8h,000h,000h,0c8h,0d8h,0e0h,0c0h,096h
	defb 0c0h,018h,0c0h,0b0h,0b4h,0b0h,098h,088h,060h,07fh,060h,018h,030h,050h,030h,038h
; 62F2h. SCC waveform 50h: 32 signed samples.
wave_50:
	defb 090h,088h,090h,09ch,0b0h,0c0h,0e0h,026h,070h,07ch,070h,056h,040h,020h,010h,0fch
	defb 0e0h,0fch,010h,024h,040h,054h,072h,07fh,070h,026h,0e0h,0c0h,0b0h,09ch,090h,088h
; 6312h. SCC waveform 51h: 32 signed samples.
wave_51:
	defb 090h,0d0h,020h,00ch,0bch,0aah,0e6h,0dch,0bch,0e3h,040h,030h,0e0h,0d0h,010h,006h
	defb 0e4h,00ch,070h,050h,0e0h,0d0h,010h,000h,0d0h,0f0h,040h,020h,0c4h,0c0h,0f0h,090h
; 6332h. SCC waveform 52h: 32 signed samples.
wave_52:
	defb 080h,000h,060h,070h,05ch,050h,040h,042h,032h,012h,0f6h,010h,000h,0c0h,0b4h,0ach
	defb 0bch,0d3h,0f0h,002h,000h,0f0h,0c3h,09ch,0bch,0bch,09ch,098h,0a0h,0ach,0b4h,094h
; 6352h. SCC waveform 53h: 32 signed samples.
wave_53:
	defb 080h,000h,070h,023h,0f2h,0e0h,0dch,0cch,0c4h,0c4h,0d0h,0d4h,0e0h,0f0h,0f4h,0feh
	defb 010h,01ah,026h,034h,030h,034h,034h,02ch,03ch,022h,014h,0fch,0ech,0cch,0b0h,090h
; 6372h. SCC waveform 54h: 32 signed samples.
wave_54:
	defb 080h,0c4h,0c0h,0c0h,006h,0e4h,030h,01ah,070h,03ah,040h,040h,0fch,016h,0c0h,090h
	defb 0c4h,0c0h,0c0h,004h,0e8h,030h,018h,070h,03ch,040h,040h,0feh,013h,0e0h,0a0h,090h
; 6392h. SCC waveform 55h: 32 signed samples.
wave_55:
	defb 080h,0a0h,0c0h,0cch,0c0h,0bch,0c0h,0c4h,0e0h,024h,0f0h,058h,04ch,04ah,03ch,050h
	defb 07fh,060h,040h,030h,040h,046h,040h,046h,03ch,020h,0c6h,0f2h,0a4h,0b4h,0b6h,0a0h
; 63B2h. SCC waveform 56h: 32 signed samples.
wave_56:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,040h,07fh,07fh,07fh,040h,000h,000h,000h
	defb 0c0h,080h,080h,080h,080h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h
; 63D2h. SCC waveform 57h: 32 signed samples.
wave_57:
	defb 000h,07fh,07ah,078h,06ch,05ch,03ch,024h,000h,0e0h,0c6h,0a8h,092h,08ah,084h,080h
	defb 000h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,000h,080h,080h,080h,080h,080h,080h,080h
; 63F2h. SCC waveform 58h: 32 signed samples.
wave_58:
	defb 080h,080h,0e8h,018h,038h,066h,078h,07fh,080h,080h,080h,080h,080h,080h,080h,09ch
	defb 080h,0dch,080h,020h,0d0h,080h,07fh,080h,0d0h,020h,080h,0dch,080h,09ch,080h,088h
; 6412h. SCC waveform 59h: 32 signed samples.
wave_59:
	defb 080h,07fh,050h,0f0h,0a2h,0a0h,0a6h,0d0h,0f4h,022h,020h,044h,044h,010h,024h,022h
	defb 0e0h,0e2h,0fch,0dch,0e0h,00ch,014h,03ch,05ch,070h,060h,030h,0f0h,090h,0f0h,0a0h
; 6432h. Volume envelope table: one word per env_id, ids 1 to 4 (the word for id 0 overlaps the end of wave_59). Ids 2 to 4 are the single FFh at venv_off.
venv_ptrs:
	defw venv_01,venv_off,venv_off,venv_off
; 643Ah. Volume envelope 01h. High nibble the time, low nibble the level; F5h and up are controls.
venv_01:
	defb 01fh,01eh,01dh,02ch,02bh,02ah,02bh,02ch,01bh,02ah,039h,02ah,02bh,01ah,029h,038h
	defb 029h,02ah,029h,028h,027h,028h,039h,028h,027h,026h,027h,028h,027h,026h,025h,026h
	defb 027h,026h,025h,024h,025h,026h,025h,024h,023h,024h,025h,024h,023h,022h,023h,024h
	defb 023h,022h,021h,022h,033h,022h,021h,022h,041h,022h,021h,0ffh
; 6476h. Volume envelopes 02h to 04h: the single control byte FFh.
venv_off:
	defb 0ffh
; 6477h. Pitch envelope table: one word per pitch_id, ids 1 to 14h.
pitch_env_ptrs:
	defw pitch_env_01,pitch_env_02,pitch_env_03,pitch_env_04,pitch_env_05,pitch_env_06,pitch_env_07,pitch_env_08,pitch_env_09,pitch_env_0a,pitch_env_0b,pitch_env_0c
	defw pitch_env_0d,pitch_env_0e,pitch_env_0f,pitch_env_10,pitch_env_11,pitch_env_12,pitch_env_13,pitch_env_14
; 649Fh. Pitch envelope 01h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_01:
	defb 0f5h,011h,022h,011h,020h,01fh,02eh,01fh,020h,0fbh,0e0h,0ffh
; 64ABh. Pitch envelope 02h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_02:
	defb 0f5h,010h,011h,012h,011h,010h,01fh,01eh,01fh,0fbh,0e0h,0ffh
; 64B7h. Pitch envelope 03h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_03:
	defb 0f5h,041h,04eh,042h,04dh,0fbh,0e0h,0ffh
; 64BFh. Pitch envelope 04h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_04:
	defb 0f5h,051h,05eh,052h,05dh,0fbh,0e0h,0ffh
; 64C7h. Pitch envelope 05h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_05:
	defb 0f5h,04fh,040h,04eh,041h,04dh,042h,04eh,041h,0fbh,0e0h,0ffh
; 64D3h. Pitch envelope 06h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_06:
	defb 0f5h,05fh,050h,05eh,051h,05dh,052h,05eh,051h,0fbh,0e0h,0ffh
; 64DFh. Pitch envelope 07h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_07:
	defb 0f5h,011h,022h,011h,020h,01fh,02eh,01fh,020h,0fbh,0e0h,0ffh
; 64EBh. Pitch envelope 08h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_08:
	defb 0f5h,011h,012h,011h,010h,01fh,01fh,010h,0fbh,0a0h,0ffh
; 64F6h. Pitch envelope 09h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_09:
	defb 0f5h,02fh,02eh,02fh,020h,021h,022h,021h,0fbh,0e0h,0ffh
; 6501h. Pitch envelope 0Ah. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_0a:
	defb 0f5h,012h,024h,012h,020h,01eh,02ch,01eh,020h,0fbh,0e0h,0ffh
; 650Dh. Pitch envelope 0Bh. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_0b:
	defb 0f5h,020h,02fh,02eh,02fh,020h,021h,022h,021h,0fbh,0e0h,0ffh
; 6519h. Pitch envelope 0Ch. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_0c:
	defb 0f5h,030h,03fh,03eh,03fh,030h,031h,032h,031h,0fbh,0e0h,0ffh
; 6525h. Pitch envelope 0Dh. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_0d:
	defb 0f5h,020h,02fh,02eh,02dh,02ch,02dh,02eh,02fh,020h,021h,022h,023h,024h,023h,022h
	defb 021h,0fbh,0e0h,0ffh
; 6539h. Pitch envelope 0Eh. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_0e:
	defb 020h,02fh,02eh,02dh,02eh,02fh,020h,021h,022h,021h,0f5h,010h,01fh,01eh,01dh,01eh
	defb 01fh,010h,011h,012h,011h,0fbh,0e0h,0ffh
; 6551h. Pitch envelope 0Fh. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_0f:
	defb 0f5h,010h,01fh,01eh,01dh,01eh,01fh,010h,011h,012h,011h,0fbh,0e0h,0ffh
; 655Fh. Pitch envelope 10h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_10:
	defb 0f5h,040h,04fh,04eh,04fh,040h,041h,042h,041h,0fbh,0e0h,0ffh
; 656Bh. Pitch envelope 11h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_11:
	defb 030h,03fh,03eh,03fh,030h,031h,032h,031h,030h,02fh,02eh,02fh,020h,021h,022h,021h
	defb 0f5h,010h,01fh,01eh,01fh,010h,011h,012h,011h,0fbh,0e0h,0ffh
; 6587h. Pitch envelope 12h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_12:
	defb 0f5h,020h,02eh,02dh,02eh,020h,022h,024h,022h,0fbh,0e0h,0ffh
; 6593h. Pitch envelope 13h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_13:
	defb 0f5h,010h,01eh,01dh,01eh,010h,012h,014h,012h,0fbh,0e0h,0ffh
; 659Fh. Pitch envelope 14h. High nibble the time, low nibble the offset; F5h sets the loop position, FBh with a count loops, FFh holds.
pitch_env_14:
	defb 0f5h,010h,01dh,01bh,01dh,010h,013h,016h,013h,0fbh
; 65A9h. Header pointer for each song id 00h to AAh. The word for id 0 is E0h FFh, the end of pitch_env_14, so id 0 is not a song.
song_table:
	defw 0ffe0h
	defw song_01,song_02,song_03,song_04,song_05,song_06,song_07,song_08
	defw song_09,song_0a,song_0b,song_0c,song_0d,song_0e,song_0f,song_10
	defw song_11,song_12,song_13,song_14,song_15,song_16,song_17,song_18
	defw song_19,song_1a,song_1b,song_1c,song_1d,song_1e,song_1f,song_20
	defw song_21,song_22,song_23,song_24,song_25,song_26,song_27,song_28
	defw song_29,song_2a,song_2b,song_2c,song_2d,song_2e,song_2f,song_30
	defw song_31,song_32,song_33,song_34,song_35,song_36,song_37,song_38
	defw song_39,song_3a,song_3b,song_3c,song_3d,song_3e,song_3f,song_40
	defw song_41,song_42,song_43,song_44,song_45,song_46,song_47,song_48
	defw song_49,song_4a,song_4b,song_4c,song_4d,song_4e,song_4f,song_50
	defw song_51,song_52,song_53,song_54,song_55,song_56,song_57,song_58
	defw song_59,song_5a,song_5b,song_5c,song_5d,song_5e,song_5f,song_60
	defw song_61,song_62,song_63,song_64,song_65,song_66,song_67,song_68
	defw song_69,song_6a,song_6b,song_6c,song_6d,song_6e,song_6f,song_70
	defw song_71,song_72,song_73,song_74,song_75,song_76,song_77,song_78
	defw song_79,song_7a,song_7b,song_7c,song_7d,song_7e,song_7f,song_80
	defw song_81,song_82,song_83,song_84,song_85,song_86,song_87,song_88
	defw song_89,song_8a,song_8b,song_8c,song_8d,song_8e,song_8f,song_90
	defw song_91,song_92,song_93,song_94,song_95,song_96,song_97,song_98
	defw song_99,song_9a,song_9b,song_9c,song_9d,song_9e,song_9f,song_a0
	defw song_a1,song_a2,song_a3,song_a4,song_a5,song_a6,song_a7,song_a8
	defw song_a9,song_aa
; 66FFh. Song 01h header: type FFh (eight channels), priority FFh, then one stream pointer per channel.
song_01:
	defb 0ffh,0ffh
	defw stream_empty,stream_empty,stream_empty,stream_empty,stream_empty,stream_empty,stream_empty,stream_empty
; 6711h. Song 02h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_02:
	defb 0ffh,0e0h
	defw stream_empty,stream_empty,stream_empty,stream_empty,stream_empty,stream_empty,stream_empty,stream_empty
; 6723h. Song 03h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_03:
	defb 0cfh,0e0h
	defw stream_empty,stream_empty,stream_empty,stream_empty,stream_empty,stream_empty
; 6731h. Song 04h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_04:
	defb 030h,090h
	defw stream_empty,stream_empty
; 6737h. Song 05h header: type 30h (PSG C and SCC 1), priority E0h, then one stream pointer per channel.
song_05:
	defb 030h,0e0h
	defw stream_empty,stream_empty
; 673Dh. Song 06h header: type 10h (SCC 1 only), priority FEh, then one stream pointer per channel.
song_06:
	defb 010h,0feh
	defw song_06_scc_1
; 6741h. Song 07h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_07:
	defb 030h,090h
	defw song_07_psg_c,song_07_scc_1
; 6747h. Song 08h header: type 30h (PSG C and SCC 1), priority 50h, then one stream pointer per channel.
song_08:
	defb 030h,050h
	defw song_08_psg_c,song_08_scc_1
; 674Dh. Song 09h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_09:
	defb 030h,020h
	defw song_09_psg_c,song_09_scc_1
; 6753h. Song 0Ah header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_0a:
	defb 030h,020h
	defw song_0a_psg_c,song_0a_scc_1
; 6759h. Song 0Bh header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_0b:
	defb 030h,030h
	defw song_0b_psg_c,song_0b_scc_1
; 675Fh. Song 0Ch header: type 30h (PSG C and SCC 1), priority 01h, then one stream pointer per channel.
song_0c:
	defb 030h,001h
	defw song_0c_psg_c,song_0c_scc_1
; 6765h. Song 0Dh header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_0d:
	defb 030h,030h
	defw song_0d_psg_c,song_0d_scc_1
; 676Bh. Song 0Eh header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_0e:
	defb 030h,030h
	defw song_0e_psg_c,song_0e_scc_1
; 6771h. Song 0Fh header: type 30h (PSG C and SCC 1), priority 51h, then one stream pointer per channel.
song_0f:
	defb 030h,051h
	defw song_0f_psg_c,song_0f_scc_1
; 6777h. Song 10h header: type 30h (PSG C and SCC 1), priority 51h, then one stream pointer per channel.
song_10:
	defb 030h,051h
	defw song_10_psg_c,song_10_scc_1
; 677Dh. Song 11h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_11:
	defb 030h,020h
	defw song_11_psg_c,song_11_scc_1
; 6783h. Song 12h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_12:
	defb 030h,020h
	defw song_12_psg_c,song_12_scc_1
; 6789h. Song 13h header: type 30h (PSG C and SCC 1), priority 40h, then one stream pointer per channel.
song_13:
	defb 030h,040h
	defw song_13_psg_c,song_13_scc_1
; 678Fh. Song 14h header: type 30h (PSG C and SCC 1), priority 52h, then one stream pointer per channel.
song_14:
	defb 030h,052h
	defw song_14_psg_c,song_14_scc_1
; 6795h. Song 15h header: type 30h (PSG C and SCC 1), priority 4Fh, then one stream pointer per channel.
song_15:
	defb 030h,04fh
	defw song_15_psg_c,song_15_scc_1
; 679Bh. Song 16h header: type 30h (PSG C and SCC 1), priority 40h, then one stream pointer per channel.
song_16:
	defb 030h,040h
	defw song_16_psg_c,song_16_scc_1
; 67A1h. Song 17h header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_17:
	defb 030h,030h
	defw song_17_psg_c,song_17_scc_1
; 67A7h. Song 18h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_18:
	defb 030h,080h
	defw song_18_psg_c,song_18_scc_1
; 67ADh. Song 19h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_19:
	defb 030h,080h
	defw song_19_psg_c,song_19_scc_1
; 67B3h. Song 1Ah header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_1a:
	defb 030h,020h
	defw song_1a_psg_c,song_1a_scc_1
; 67B9h. Song 1Bh header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_1b:
	defb 030h,080h
	defw song_1b_psg_c,song_1b_scc_1
; 67BFh. Song 1Ch header: type 30h (PSG C and SCC 1), priority 50h, then one stream pointer per channel.
song_1c:
	defb 030h,050h
	defw song_1c_psg_c,song_1c_scc_1
; 67C5h. Song 1Dh header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_1d:
	defb 030h,030h
	defw song_1d_psg_c,song_1d_scc_1
; 67CBh. Song 1Eh header: type 30h (PSG C and SCC 1), priority 01h, then one stream pointer per channel.
song_1e:
	defb 030h,001h
	defw song_1e_psg_c,song_1e_scc_1
; 67D1h. Song 1Fh header: type 30h (PSG C and SCC 1), priority 01h, then one stream pointer per channel.
song_1f:
	defb 030h,001h
	defw song_1f_psg_c,song_1f_scc_1
; 67D7h. Song 20h header: type 30h (PSG C and SCC 1), priority 01h, then one stream pointer per channel.
song_20:
	defb 030h,001h
	defw song_20_psg_c,song_20_scc_1
; 67DDh. Song 21h header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_21:
	defb 030h,030h
	defw song_21_psg_c,song_21_scc_1
; 67E3h. Song 22h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_22:
	defb 030h,020h
	defw song_22_psg_c,song_22_scc_1
; 67E9h. Song 23h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_23:
	defb 030h,090h
	defw song_23_psg_c,song_23_scc_1
; 67EFh. Song 24h header: type 30h (PSG C and SCC 1), priority 40h, then one stream pointer per channel.
song_24:
	defb 030h,040h
	defw song_24_psg_c,song_24_scc_1
; 67F5h. Song 25h header: type 30h (PSG C and SCC 1), priority 60h, then one stream pointer per channel.
song_25:
	defb 030h,060h
	defw song_25_psg_c,song_25_scc_1
; 67FBh. Song 26h header: type 30h (PSG C and SCC 1), priority 98h, then one stream pointer per channel.
song_26:
	defb 030h,098h
	defw song_26_psg_c,song_26_scc_1
; 6801h. Song 27h header: type 30h (PSG C and SCC 1), priority 02h, then one stream pointer per channel.
song_27:
	defb 030h,002h
	defw song_27_psg_c,song_27_scc_1
; 6807h. Song 28h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
; One knock per phrase. The repeat counts are 6,1, 6,4, 7,5, 7,3, 6,2.
; fixed_len 28h (40 frames) is the gap inside a pair. 50h (80 frames) is the gap between pairs.
song_28:
	defb 030h,090h
	defw song_28_psg_c,song_28_scc_1
; 680Dh. Song 29h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
; The knocks of song 28h with other counts: 6,1, 6,4, 7,5, 6,2, 6,4, which is 1 4 0 2 4.
song_29:
	defb 030h,090h
	defw song_29_psg_c,song_29_scc_1
; 6813h. Song 2Ah header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_2a:
	defb 030h,020h
	defw song_2a_psg_c,song_2a_scc_1
; 6819h. Song 2Bh header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_2b:
	defb 030h,020h
	defw song_2b_psg_c,song_2b_scc_1
; 681Fh. Song 2Ch header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_2c:
	defb 030h,020h
	defw song_2c_psg_c,song_2c_scc_1
; 6825h. Song 2Dh header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_2d:
	defb 030h,020h
	defw song_2d_psg_c,song_2d_scc_1
; 682Bh. Song 2Eh header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_2e:
	defb 030h,080h
	defw song_2e_psg_c,song_2e_scc_1
; 6831h. Song 2Fh header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_2f:
	defb 030h,020h
	defw song_2f_psg_c,song_2f_scc_1
; 6837h. Song 30h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_30:
	defb 030h,020h
	defw song_30_psg_c,song_30_scc_1
; 683Dh. Song 31h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_31:
	defb 030h,020h
	defw song_31_psg_c,song_31_scc_1
; 6843h. Song 32h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_32:
	defb 030h,020h
	defw song_32_psg_c,song_32_scc_1
; 6849h. Song 33h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_33:
	defb 030h,020h
	defw song_33_psg_c,song_33_scc_1
; 684Fh. Song 34h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_34:
	defb 030h,020h
	defw song_34_psg_c,song_34_scc_1
; 6855h. Song 35h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_35:
	defb 030h,090h
	defw song_35_psg_c,song_35_scc_1
; 685Bh. Song 36h header: type 30h (PSG C and SCC 1), priority 10h, then one stream pointer per channel.
song_36:
	defb 030h,010h
	defw song_36_psg_c,song_36_scc_1
; 6861h. Song 37h header: type 30h (PSG C and SCC 1), priority 10h, then one stream pointer per channel.
song_37:
	defb 030h,010h
	defw song_37_psg_c,song_37_scc_1
; 6867h. Song 38h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_38:
	defb 030h,020h
	defw song_38_psg_c,song_38_scc_1
; 686Dh. Song 39h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_39:
	defb 030h,020h
	defw song_39_psg_c,song_39_scc_1
; 6873h. Song 3Ah header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_3a:
	defb 030h,020h
	defw song_3a_psg_c,song_3a_scc_1
; 6879h. Song 3Bh header: type 30h (PSG C and SCC 1), priority 40h, then one stream pointer per channel.
song_3b:
	defb 030h,040h
	defw song_3b_psg_c,song_3b_scc_1
; 687Fh. Song 3Ch header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_3c:
	defb 030h,020h
	defw song_3c_psg_c,song_3c_scc_1
; 6885h. Song 3Dh header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_3d:
	defb 030h,020h
	defw song_3d_psg_c,song_3d_scc_1
; 688Bh. Song 3Eh header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_3e:
	defb 030h,020h
	defw song_3e_psg_c,song_3e_scc_1
; 6891h. Song 3Fh header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_3f:
	defb 030h,020h
	defw song_3f_psg_c,song_3f_scc_1
; 6897h. Song 40h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_40:
	defb 030h,020h
	defw song_40_psg_c,song_40_scc_1
; 689Dh. Song 41h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_41:
	defb 030h,080h
	defw song_41_psg_c,song_41_scc_1
; 68A3h. Song 42h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_42:
	defb 030h,080h
	defw song_42_psg_c,song_42_scc_1
; 68A9h. Song 43h header: type 30h (PSG C and SCC 1), priority 51h, then one stream pointer per channel.
song_43:
	defb 030h,051h
	defw song_43_psg_c,song_43_scc_1
; 68AFh. Song 44h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_44:
	defb 030h,080h
	defw song_44_psg_c,song_44_scc_1
; 68B5h. Song 45h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_45:
	defb 030h,080h
	defw song_45_psg_c,song_45_scc_1
; 68BBh. Song 46h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_46:
	defb 030h,080h
	defw song_46_psg_c,song_46_scc_1
; 68C1h. Song 47h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_47:
	defb 030h,080h
	defw song_47_psg_c,song_47_scc_1
; 68C7h. Song 48h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_48:
	defb 030h,080h
	defw song_48_psg_c,song_48_scc_1
; 68CDh. Song 49h header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_49:
	defb 030h,030h
	defw song_49_psg_c,song_49_scc_1
; 68D3h. Song 4Ah header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_4a:
	defb 030h,090h
	defw song_4a_psg_c,song_4a_scc_1
; 68D9h. Song 4Bh header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_4b:
	defb 030h,080h
	defw song_4b_psg_c,song_4b_scc_1
; 68DFh. Song 4Ch header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_4c:
	defb 030h,020h
	defw song_4c_psg_c,song_4c_scc_1
; 68E5h. Song 4Dh header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_4d:
	defb 030h,030h
	defw song_4d_psg_c,song_4d_scc_1
; 68EBh. Song 4Eh header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_4e:
	defb 030h,090h
	defw song_4e_psg_c,song_4e_scc_1
; 68F1h. Song 4Fh header: type 30h (PSG C and SCC 1), priority 50h, then one stream pointer per channel.
song_4f:
	defb 030h,050h
	defw song_4f_psg_c,song_4f_scc_1
; 68F7h. Song 50h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_50:
	defb 030h,080h
	defw song_50_psg_c,song_50_scc_1
; 68FDh. Song 51h header: type 30h (PSG C and SCC 1), priority 10h, then one stream pointer per channel.
song_51:
	defb 030h,010h
	defw song_51_psg_c,song_51_scc_1
; 6903h. Song 52h header: type 30h (PSG C and SCC 1), priority 10h, then one stream pointer per channel.
song_52:
	defb 030h,010h
	defw song_52_psg_c,song_52_scc_1
; 6909h. Song 53h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_53:
	defb 030h,080h
	defw song_53_psg_c,song_53_scc_1
; 690Fh. Song 54h header: type 30h (PSG C and SCC 1), priority E0h, then one stream pointer per channel.
song_54:
	defb 030h,0e0h
	defw song_54_psg_c,song_54_scc_1
; 6915h. Song 55h header: type 30h (PSG C and SCC 1), priority 28h, then one stream pointer per channel.
song_55:
	defb 030h,028h
	defw song_55_psg_c,song_55_scc_1
; 691Bh. Song 56h header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_56:
	defb 030h,030h
	defw song_56_psg_c,song_56_scc_1
; 6921h. Song 57h header: type 30h (PSG C and SCC 1), priority 40h, then one stream pointer per channel.
song_57:
	defb 030h,040h
	defw song_57_psg_c,song_57_scc_1
; 6927h. Song 58h header: type 30h (PSG C and SCC 1), priority 80h, then one stream pointer per channel.
song_58:
	defb 030h,080h
	defw song_58_psg_c,song_58_psg_c
; 692Dh. Song 59h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_59:
	defb 030h,090h
	defw song_59_psg_c,song_59_scc_1
; 6933h. Song 5Ah header: type 30h (PSG C and SCC 1), priority 08h, then one stream pointer per channel.
song_5a:
	defb 030h,008h
	defw song_5a_psg_c,song_5a_scc_1
; 6939h. Song 5Bh header: type 30h (PSG C and SCC 1), priority 08h, then one stream pointer per channel.
song_5b:
	defb 030h,008h
	defw song_5b_psg_c,song_5b_scc_1
; 693Fh. Song 5Ch header: type 30h (PSG C and SCC 1), priority 60h, then one stream pointer per channel.
song_5c:
	defb 030h,060h
	defw song_5c_psg_c,song_5c_scc_1
; 6945h. Song 5Dh header: type 30h (PSG C and SCC 1), priority 40h, then one stream pointer per channel.
song_5d:
	defb 030h,040h
	defw song_5d_psg_c,song_5d_scc_1
; 694Bh. Song 5Eh header: type 30h (PSG C and SCC 1), priority 02h, then one stream pointer per channel.
song_5e:
	defb 030h,002h
	defw song_5e_psg_c,song_5e_scc_1
; 6951h. Song 5Fh header: type 30h (PSG C and SCC 1), priority 50h, then one stream pointer per channel.
song_5f:
	defb 030h,050h
	defw song_5f_psg_c,song_5f_scc_1
; 6957h. Song 60h header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_60:
	defb 030h,030h
	defw song_60_psg_c,song_60_scc_1
; 695Dh. Song 61h header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_61:
	defb 030h,030h
	defw song_61_psg_c,song_61_scc_1
; 6963h. Song 62h header: type 30h (PSG C and SCC 1), priority 60h, then one stream pointer per channel.
song_62:
	defb 030h,060h
	defw song_62_psg_c,song_62_scc_1
; 6969h. Song 63h header: type 30h (PSG C and SCC 1), priority 20h, then one stream pointer per channel.
song_63:
	defb 030h,020h
	defw song_63_psg_c,song_63_scc_1
; 696Fh. Song 64h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_64:
	defb 030h,090h
	defw song_64_psg_c,song_64_scc_1
; 6975h. Song 65h header: type 30h (PSG C and SCC 1), priority 38h, then one stream pointer per channel.
song_65:
	defb 030h,038h
	defw song_65_psg_c,song_65_scc_1
; 697Bh. Song 66h header: type 30h (PSG C and SCC 1), priority 38h, then one stream pointer per channel.
song_66:
	defb 030h,038h
	defw song_66_psg_c,song_66_scc_1
; 6981h. Song 67h header: type 30h (PSG C and SCC 1), priority 30h, then one stream pointer per channel.
song_67:
	defb 030h,030h
	defw song_67_psg_c,song_67_scc_1
; 6987h. Song 68h header: type 30h (PSG C and SCC 1), priority 28h, then one stream pointer per channel.
song_68:
	defb 030h,028h
	defw song_68_psg_c,song_68_scc_1
; 698Dh. Song 69h header: type 30h (PSG C and SCC 1), priority 90h, then one stream pointer per channel.
song_69:
	defb 030h,090h
	defw song_69_psg_c,song_69_scc_1
; 6993h. Song 6Ah header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_6a:
	defb 0cfh,0e0h
	defw bank_14.song_6a_psg_a,bank_14.song_6a_psg_b,bank_14.song_6a_scc_2,bank_14.song_6a_scc_3,bank_14.song_6a_scc_4,bank_14.song_6a_scc_5
; 69A1h. Song 6Bh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_6b:
	defb 0cfh,0e0h
	defw bank_14.song_6b_psg_a,bank_14.song_6b_psg_b,bank_14.song_6b_scc_2,bank_14.song_6b_scc_3,bank_14.song_6b_scc_4,bank_14.song_6b_scc_5
; 69AFh. Song 6Ch header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_6c:
	defb 0cfh,0e0h
	defw bank_37.song_6c_psg_a,bank_37.song_6c_psg_b,bank_37.song_6c_scc_2,bank_37.song_6c_scc_3,bank_37.song_6c_scc_4,bank_37.song_6c_scc_5
; 69BDh. Song 6Dh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_6d:
	defb 0cfh,0e0h
	defw bank_37.song_6d_psg_a,bank_37.song_6d_psg_b,bank_37.song_6d_scc_2,bank_37.song_6d_scc_3,bank_37.song_6d_scc_4,bank_37.song_6d_scc_5
; 69CBh. Song 6Eh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_6e:
	defb 0cfh,0e0h
	defw bank_37.song_6e_psg_a,bank_37.song_6e_psg_b,bank_37.song_6e_scc_2,bank_37.song_6e_scc_3,bank_37.song_6e_scc_4,bank_37.song_6e_scc_5
; 69D9h. Song 6Fh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_6f:
	defb 0cfh,0e0h
	defw bank_37.song_6f_psg_a,bank_37.song_6f_psg_b,bank_37.song_6f_scc_2,bank_37.song_6f_scc_3,bank_37.song_6f_scc_4,bank_37.song_6f_scc_5
; 69E7h. Song 70h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_70:
	defb 0cfh,0e0h
	defw bank_37.song_70_psg_a,bank_37.song_70_psg_b,bank_37.song_70_scc_2,bank_37.song_70_scc_3,bank_37.song_70_scc_4,bank_37.song_70_scc_5
; 69F5h. Song 71h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_71:
	defb 0cfh,0e0h
	defw bank_37.song_71_psg_a,bank_37.song_71_psg_b,bank_37.song_71_scc_2,bank_37.song_71_scc_3,bank_37.song_71_scc_4,bank_37.song_71_scc_5
; 6A03h. Song 72h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_72:
	defb 0cfh,0e0h
	defw bank_37.song_72_psg_a,bank_37.song_72_psg_b,bank_37.song_72_scc_2,bank_37.song_72_scc_3,bank_37.song_72_scc_4,bank_37.song_72_scc_5
; 6A11h. Song 73h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_73:
	defb 0cfh,0e0h
	defw bank_37.song_73_psg_a,bank_37.song_73_psg_b,bank_37.song_73_scc_2,bank_37.song_73_scc_3,bank_37.song_73_scc_4,bank_37.song_73_scc_5
; 6A1Fh. Song 74h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_74:
	defb 0cfh,0e0h
	defw song_74_psg_a,song_74_psg_b,song_74_scc_2,song_74_scc_3,song_74_scc_4,song_74_scc_5
; 6A2Dh. Song 75h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_75:
	defb 0cfh,0e0h
	defw bank_14.song_75_psg_a,bank_14.song_75_psg_a,bank_14.song_75_psg_a,bank_14.song_75_psg_a,bank_14.song_75_psg_a,bank_14.song_75_psg_a
; 6A3Bh. Song 76h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_76:
	defb 0cfh,0e0h
	defw bank_3b.song_76_psg_a,bank_3b.song_76_psg_b,bank_3b.song_76_scc_2,bank_3b.song_76_scc_3,bank_3b.song_76_scc_4,bank_3b.song_76_scc_5
; 6A49h. Song 77h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_77:
	defb 0cfh,0e0h
	defw bank_16.song_77_psg_a,bank_16.song_77_psg_b,bank_16.song_77_scc_2,bank_16.song_77_scc_3,bank_16.song_77_scc_4,bank_16.song_77_scc_5
; 6A57h. Song 78h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_78:
	defb 0cfh,0e0h
	defw bank_3b.song_78_psg_a,bank_3b.song_78_psg_b,bank_3b.song_78_scc_2,bank_3b.song_78_scc_3,bank_3b.song_78_scc_4,bank_3b.song_78_scc_5
; 6A65h. Song 79h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_79:
	defb 0cfh,0e0h
	defw bank_14.song_79_psg_a,bank_14.song_79_psg_b,bank_14.song_79_scc_2,bank_14.song_79_scc_3,bank_14.song_79_scc_4,bank_14.song_79_scc_5
; 6A73h. Song 7Ah header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_7a:
	defb 0cfh,0e0h
	defw bank_17.song_7a_psg_a,bank_17.song_7a_psg_b,bank_17.song_7a_scc_2,bank_17.song_7a_scc_3,bank_17.song_7a_scc_4,bank_17.song_7a_scc_5
; 6A81h. Song 7Bh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_7b:
	defb 0cfh,0e0h
	defw bank_14.song_7b_psg_a,bank_14.song_7b_psg_b,bank_14.song_7b_scc_2,bank_14.song_7b_scc_3,bank_14.song_7b_scc_4,bank_14.song_7b_scc_5
; 6A8Fh. Song 7Ch header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_7c:
	defb 0cfh,0e0h
	defw song_7c_psg_a,song_7c_psg_b,song_7c_scc_2,song_7c_scc_3,song_7c_scc_4,song_7c_scc_5
; 6A9Dh. Song 7Dh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_7d:
	defb 0cfh,0e0h
	defw song_7d_psg_a,song_7d_psg_b,song_7d_scc_2,song_7d_scc_3,song_7d_scc_4,song_7d_scc_5
; 6AABh. Song 7Eh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_7e:
	defb 0cfh,0e0h
	defw bank_37.song_7e_psg_a,bank_37.song_7e_psg_b,bank_37.song_7e_scc_2,bank_37.song_7e_scc_3,bank_37.song_7e_scc_4,bank_37.song_7e_scc_5
; 6AB9h. Song 7Fh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_7f:
	defb 0cfh,0e0h
	defw bank_3b.song_7f_psg_a,bank_3b.song_7f_psg_b,bank_3b.song_7f_scc_2,bank_3b.song_7f_scc_3,bank_3b.song_7f_scc_4,bank_3b.song_7f_scc_5
; 6AC7h. Song 80h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_80:
	defb 0cfh,0e0h
	defw bank_15.song_80_psg_a,bank_15.song_80_psg_b,bank_15.song_80_scc_2,bank_15.song_80_scc_3,bank_15.song_80_scc_4,bank_15.song_80_scc_5
; 6AD5h. Song 81h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_81:
	defb 0cfh,0e0h
	defw song_81_psg_a,song_81_psg_b,song_81_scc_2,song_81_scc_3,song_81_scc_4,song_81_scc_5
; 6AE3h. Song 82h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_82:
	defb 0cfh,0e0h
	defw bank_14.song_82_psg_a,bank_14.song_82_psg_b,bank_14.song_82_scc_2,bank_14.song_82_scc_3,bank_14.song_82_scc_4,bank_14.song_82_scc_5
; 6AF1h. Song 83h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_83:
	defb 0cfh,0e0h
	defw song_83_psg_a,song_83_psg_b,song_83_scc_2,song_83_scc_3,song_83_scc_4,song_83_scc_5
; 6AFFh. Song 84h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_84:
	defb 0cfh,0e0h
	defw bank_15.song_84_psg_a,bank_15.song_84_psg_b,bank_15.song_84_scc_2,bank_15.song_84_scc_3,bank_15.song_84_scc_4,bank_15.song_84_scc_5
; 6B0Dh. Song 85h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_85:
	defb 0cfh,0e0h
	defw song_85_psg_a,song_85_psg_b,song_85_scc_2,song_85_scc_3,song_85_scc_4,song_85_scc_5
; 6B1Bh. Song 86h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_86:
	defb 0cfh,0e0h
	defw song_86_psg_a,song_86_psg_b,song_86_scc_2,song_86_scc_3,song_86_scc_4,song_86_scc_5
; 6B29h. Song 87h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_87:
	defb 0cfh,0e0h
	defw song_87_psg_a,song_87_psg_b,song_87_scc_2,song_87_scc_3,song_87_scc_4,song_87_scc_5
; 6B37h. Song 88h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_88:
	defb 0cfh,0e0h
	defw song_88_psg_a,song_88_psg_b,song_88_scc_2,song_88_scc_3,song_88_scc_4,song_88_scc_5
; 6B45h. Song 89h header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_89:
	defb 0cfh,0e0h
	defw bank_15.song_89_psg_a,bank_15.song_89_psg_b,bank_15.song_89_scc_2,bank_15.song_89_scc_3,bank_15.song_89_scc_4,bank_15.song_89_scc_5
; 6B53h. Song 8Ah header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_8a:
	defb 0cfh,0e0h
	defw bank_14.song_8a_psg_a,bank_14.song_8a_psg_b,bank_14.song_8a_scc_2,bank_14.song_8a_scc_3,bank_14.song_8a_scc_4,bank_14.song_8a_scc_5
; 6B61h. Song 8Bh header: type CFh (six channels (not PSG C or SCC 1)), priority E0h, then one stream pointer per channel.
song_8b:
	defb 0cfh,0e0h
	defw song_8b_psg_a,song_8b_psg_b,song_8b_scc_2,song_8b_scc_3,song_8b_scc_4,song_8b_scc_5
; 6B6Fh. Song 8Ch header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_8c:
	defb 0ffh,0e0h
	defw bank_3b.song_8c_psg_a,bank_3b.song_8c_psg_b,bank_3b.song_8c_psg_c,bank_3b.song_8c_scc_1,bank_3b.song_8c_scc_2,bank_3b.song_8c_scc_3,bank_3b.song_8c_scc_4,bank_3b.song_8c_scc_5
; 6B81h. Song 8Dh header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_8d:
	defb 0ffh,0e0h
	defw bank_14.song_8d_psg_a,bank_14.song_8d_psg_b,bank_14.song_8d_psg_c,bank_14.song_8d_scc_1,bank_14.song_8d_scc_2,bank_14.song_8d_scc_3,bank_14.song_8d_scc_4,bank_14.song_8d_scc_5
; 6B93h. Song 8Eh header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_8e:
	defb 0ffh,0e0h
	defw bank_15.song_8e_psg_a,bank_15.song_8e_psg_b,bank_15.song_8e_psg_c,bank_15.song_8e_scc_1,bank_15.song_8e_scc_2,bank_15.song_8e_scc_3,bank_15.song_8e_scc_4,bank_15.song_8e_scc_5
; 6BA5h. Song 8Fh header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_8f:
	defb 0ffh,0e0h
	defw bank_15.song_8f_psg_a,bank_15.song_8f_psg_a,bank_15.song_8f_psg_a,bank_15.song_8f_psg_a,bank_15.song_8f_psg_a,bank_15.song_8f_psg_a,bank_15.song_8f_psg_a,bank_15.song_8f_psg_a
; 6BB7h. Song 90h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_90:
	defb 0ffh,0e0h
	defw bank_15.song_90_psg_a,bank_15.song_90_psg_b,bank_15.song_90_psg_c,bank_15.song_90_scc_1,bank_15.song_90_scc_2,bank_15.song_90_scc_3,bank_15.song_90_scc_4,bank_15.song_90_scc_5
; 6BC9h. Song 91h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_91:
	defb 0ffh,0e0h
	defw bank_15.song_91_psg_a,bank_15.song_91_psg_b,bank_15.song_91_psg_c,bank_15.song_91_scc_1,bank_15.song_91_scc_2,bank_15.song_91_scc_3,bank_15.song_91_scc_4,bank_15.song_91_scc_5
; 6BDBh. Song 92h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_92:
	defb 0ffh,0e0h
	defw bank_15.song_92_psg_a,bank_15.song_92_psg_b,bank_15.song_92_psg_b,bank_15.song_92_scc_1,bank_15.song_92_scc_2,bank_15.song_92_scc_3,bank_15.song_92_scc_4,bank_15.song_92_scc_5
; 6BEDh. Song 93h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_93:
	defb 0ffh,0e0h
	defw bank_14.song_93_psg_a,bank_14.song_93_psg_b,bank_14.song_93_psg_c,bank_14.song_93_scc_1,bank_14.song_93_scc_2,bank_14.song_93_scc_3,bank_14.song_93_scc_4,bank_14.song_93_scc_5
; 6BFFh. Song 94h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_94:
	defb 0ffh,0e0h
	defw song_94_psg_a,song_94_psg_b,song_94_psg_c,song_94_scc_1,song_94_scc_2,song_94_scc_3,song_94_scc_4,song_94_scc_5
; 6C11h. Song 95h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_95:
	defb 0ffh,0e0h
	defw song_95_psg_a,song_95_psg_a,song_95_psg_a,song_95_psg_a,song_95_psg_a,song_95_psg_a,song_95_psg_a,song_95_psg_a
; 6C23h. Song 96h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_96:
	defb 0ffh,0e0h
	defw bank_15.song_96_psg_a,bank_15.song_96_psg_b,bank_15.song_96_psg_c,bank_15.song_96_scc_1,bank_15.song_96_scc_2,bank_15.song_96_scc_3,bank_15.song_96_scc_4,bank_15.song_96_scc_5
; 6C35h. Song 97h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_97:
	defb 0ffh,0e0h
	defw bank_15.song_97_psg_a,bank_15.song_97_psg_b,bank_15.song_97_psg_c,bank_15.song_97_scc_1,bank_15.song_97_scc_2,bank_15.song_97_scc_3,bank_15.song_97_scc_4,bank_15.song_97_scc_5
; 6C47h. Song 98h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_98:
	defb 0ffh,0e0h
	defw bank_14.song_98_psg_a,bank_14.song_98_psg_b,bank_14.song_98_psg_c,bank_14.song_98_scc_1,bank_14.song_98_scc_2,bank_14.song_98_scc_3,bank_14.song_98_scc_4,bank_14.song_98_scc_5
; 6C59h. Song 99h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_99:
	defb 0ffh,0e0h
	defw bank_15.song_99_psg_a,bank_15.song_99_psg_b,bank_15.song_99_psg_c,bank_15.song_99_scc_1,bank_15.song_99_scc_2,bank_15.song_99_scc_3,bank_15.song_99_scc_4,bank_15.song_99_scc_5
; 6C6Bh. Song 9Ah header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_9a:
	defb 0ffh,0e0h
	defw bank_3b.song_9a_psg_a,bank_3b.song_9a_psg_b,bank_3b.song_9a_psg_c,bank_3b.song_9a_scc_1,bank_3b.song_9a_scc_2,bank_3b.song_9a_scc_3,bank_3b.song_9a_scc_4,bank_3b.song_9a_scc_5
; 6C7Dh. Song 9Bh header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_9b:
	defb 0ffh,0e0h
	defw bank_15.song_9b_psg_a,bank_15.song_9b_psg_b,bank_15.song_9b_psg_c,bank_15.song_9b_scc_1,bank_15.song_9b_scc_2,bank_15.song_9b_scc_3,bank_15.song_9b_scc_4,bank_15.song_9b_scc_5
; 6C8Fh. Song 9Ch header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_9c:
	defb 0ffh,0e0h
	defw bank_15.song_9c_psg_a,bank_15.song_9c_psg_b,bank_15.song_9c_psg_c,bank_15.song_9c_scc_1,bank_15.song_9c_scc_2,bank_15.song_9c_scc_3,bank_15.song_9c_scc_4,bank_15.song_9c_scc_5
; 6CA1h. Song 9Dh header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_9d:
	defb 0ffh,0e0h
	defw song_9d_psg_a,song_9d_psg_b,song_9d_psg_c,song_9d_scc_1,song_9d_scc_2,song_9d_scc_3,song_9d_scc_4,song_9d_scc_5
; 6CB3h. Song 9Eh header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_9e:
	defb 0ffh,0e0h
	defw bank_3b.song_9e_psg_a,bank_3b.song_9e_psg_b,bank_3b.song_9e_psg_c,bank_3b.song_9e_scc_1,bank_3b.song_9e_scc_2,bank_3b.song_9e_scc_3,bank_3b.song_9e_scc_4,bank_3b.song_9e_scc_5
; 6CC5h. Song 9Fh header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_9f:
	defb 0ffh,0e0h
	defw bank_15.song_9f_psg_a,bank_15.song_9f_psg_b,bank_15.song_9f_psg_c,bank_15.song_9f_scc_1,bank_15.song_9f_scc_2,bank_15.song_9f_scc_3,bank_15.song_9f_scc_4,bank_15.song_9f_scc_5
; 6CD7h. Song A0h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a0:
	defb 0ffh,0e0h
	defw bank_14.song_a0_psg_a,bank_14.song_a0_psg_b,bank_14.song_a0_psg_c,bank_14.song_a0_scc_1,bank_14.song_a0_scc_2,bank_14.song_a0_scc_3,bank_14.song_a0_scc_4,bank_14.song_a0_scc_5
; 6CE9h. Song A1h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a1:
	defb 0ffh,0e0h
	defw bank_15.song_a1_psg_a,bank_15.song_a1_psg_b,bank_15.song_a1_psg_c,bank_15.song_a1_scc_1,bank_15.song_a1_scc_2,bank_15.song_a1_scc_3,bank_15.song_a1_scc_4,bank_15.song_a1_scc_5
; 6CFBh. Song A2h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a2:
	defb 0ffh,0e0h
	defw bank_16.song_a2_psg_a,bank_16.song_a2_psg_b,bank_16.song_a2_psg_c,bank_16.song_a2_scc_1,bank_16.song_a2_scc_2,bank_16.song_a2_scc_3,bank_16.song_a2_scc_4,bank_16.song_a2_scc_5
; 6D0Dh. Song A3h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a3:
	defb 0ffh,0e0h
	defw bank_16.song_a3_psg_a,bank_16.song_a3_psg_b,bank_16.song_a3_psg_c,bank_16.song_a3_scc_1,bank_16.song_a3_scc_2,bank_16.song_a3_scc_3,bank_16.song_a3_scc_4,bank_16.song_a3_scc_5
; 6D1Fh. Song A4h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a4:
	defb 0ffh,0e0h
	defw bank_17.song_a4_psg_a,bank_17.song_a4_psg_b,bank_17.song_a4_psg_c,bank_17.song_a4_scc_1,bank_17.song_a4_scc_2,bank_17.song_a4_scc_3,bank_17.song_a4_scc_4,bank_17.song_a4_scc_5
; 6D31h. Song A5h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a5:
	defb 0ffh,0e0h
	defw bank_14.song_a5_psg_a,bank_14.song_a5_psg_b,bank_14.song_a5_psg_c,bank_14.song_a5_scc_1,bank_14.song_a5_scc_2,bank_14.song_a5_scc_3,bank_14.song_a5_scc_4,bank_14.song_a5_scc_5
; 6D43h. Song A6h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a6:
	defb 0ffh,0e0h
	defw song_a6_psg_a,song_a6_psg_b,song_a6_psg_c,song_a6_scc_1,song_a6_scc_2,song_a6_scc_3,song_a6_scc_4,song_a6_scc_5
; 6D55h. Song A7h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a7:
	defb 0ffh,0e0h
	defw bank_17.song_a7_psg_a,bank_17.song_a7_psg_b,bank_17.song_a7_psg_c,bank_17.song_a7_scc_1,bank_17.song_a7_scc_2,bank_17.song_a7_scc_3,bank_17.song_a7_scc_4,bank_17.song_a7_scc_5
; 6D67h. Song A8h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a8:
	defb 0ffh,0e0h
	defw bank_17.song_a8_psg_a,bank_17.song_a8_psg_b,bank_17.song_a8_psg_c,bank_17.song_a8_scc_1,bank_17.song_a8_scc_2,bank_17.song_a8_scc_3,bank_17.song_a8_scc_4,bank_17.song_a8_scc_5
; 6D79h. Song A9h header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_a9:
	defb 0ffh,0e0h
	defw bank_17.song_a9_psg_a,bank_17.song_a9_psg_b,bank_17.song_a9_psg_c,bank_17.song_a9_scc_1,bank_17.song_a9_scc_2,bank_17.song_a9_scc_3,bank_17.song_a9_scc_4,bank_17.song_a9_scc_5
; 6D8Bh. Song AAh header: type FFh (eight channels), priority E0h, then one stream pointer per channel.
song_aa:
	defb 0ffh,0e0h
	defw song_aa_psg_a,song_aa_psg_b,song_aa_psg_c,song_aa_scc_1,song_aa_scc_2,song_aa_scc_3,song_aa_scc_4,song_aa_scc_5
; 6D9Dh. Empty stream: FFh. 26 channels of 5 songs point here and stay silent.
stream_empty:
	defb 0ffh                      ; end
; 6D9Eh. Song 06h, SCC 1 stream.
song_06_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,015h                 ; wave
	defb 0eah,00fh                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 0ebh,001h,088h,000h       ; adsr
	defb 0d1h                      ; octave
	defb 004h,074h,044h,074h
	defb 0ebh,001h,023h,000h       ; adsr
	defb 0d0h                      ; octave
	defb 009h
	defb 0ffh                      ; end
; 6DB6h. Song 07h, PSG C stream.
song_07_psg_c:
	defb 0feh,002h                 ; mode
; 6DB8h. Loop or jump target in song 07h.
song_07_loop_1:
	defb 0e2h,001h                 ; drum_fmt
	defb 031h,0b0h,032h,000h,033h,000h,034h,000h
	defb 005h,000h,006h,000h,007h,000h,008h,000h
	defb 009h,000h
	defb 0e0h                      ; drum_fmt
	defb 010h
	defb 0e2h,001h                 ; drum_fmt
	defb 022h,000h,023h,000h,024h,000h
	defb 0e0h                      ; drum_fmt
	defb 013h
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,080h,002h,000h,003h,000h,004h,000h
	defb 0e0h                      ; drum_fmt
	defb 015h
	defb 0e2h,001h                 ; drum_fmt
	defb 002h,000h,003h,000h,004h,000h
	defb 0e0h                      ; drum_fmt
	defb 020h
	defb 0fdh                      ; jump
	defw song_07_loop_1
; 6DF1h. Song 07h, SCC 1 stream.
song_07_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
; 6DF5h. Loop or jump target in song 07h.
song_07_loop_2:
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,0b0h,0c2h,000h,0c3h,000h,0c4h,000h
	defb 005h,000h,006h,000h,007h,000h,008h,000h
	defb 009h,000h
	defb 0e0h                      ; drum_fmt
	defb 010h
	defb 0e2h,001h                 ; drum_fmt
	defb 072h,000h,073h,000h,074h,000h
	defb 0e0h                      ; drum_fmt
	defb 013h
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,080h,002h,000h,003h,000h,004h,000h
	defb 0e0h                      ; drum_fmt
	defb 015h
	defb 0e2h,001h                 ; drum_fmt
	defb 002h,000h,003h,000h,004h,000h
	defb 0e0h                      ; drum_fmt
	defb 020h
	defb 0fdh                      ; jump
	defw song_07_loop_2
; 6E2Eh. Song 08h, PSG C stream.
song_08_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,004h                 ; drum_fmt
	defb 000h,070h,010h,070h,020h,070h,010h,070h
	defb 000h,070h
	defb 0e2h,00ah                 ; drum_fmt
	defb 000h,070h
	defb 0e2h,00eh                 ; drum_fmt
	defb 000h,070h
	defb 0ffh                      ; end
; 6E45h. Song 08h, SCC 1 stream.
song_08_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0a0h,070h,0b0h,070h,0c0h,070h,090h,070h
	defb 040h,070h
	defb 0e2h,00ah                 ; drum_fmt
	defb 030h,070h
	defb 0e2h,00eh                 ; drum_fmt
	defb 010h,070h
	defb 0ffh                      ; end
; 6E5Eh. Song 09h, PSG C stream.
song_09_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 00ah
	defb 0e4h,01ah                 ; noise_period
	defb 008h
	defb 0e4h,018h                 ; noise_period
	defb 007h
	defb 0e4h,014h                 ; noise_period
	defb 007h
	defb 0e4h,010h                 ; noise_period
	defb 007h
	defb 0e4h,00ah                 ; noise_period
	defb 007h
	defb 0e4h,006h                 ; noise_period
	defb 007h
	defb 0e4h,004h                 ; noise_period
	defb 007h
	defb 0e4h,002h                 ; noise_period
	defb 007h,006h
	defb 0e4h,006h                 ; noise_period
	defb 007h
	defb 0e4h,004h                 ; noise_period
	defb 007h
	defb 0e4h,002h                 ; noise_period
	defb 007h,002h
	defb 0e4h,014h                 ; noise_period
	defb 004h
	defb 0e4h,010h                 ; noise_period
	defb 003h
	defb 0e4h,00ah                 ; noise_period
	defb 003h
	defb 0e4h,006h                 ; noise_period
	defb 002h
	defb 0e4h,004h                 ; noise_period
	defb 002h
	defb 0e4h,002h                 ; noise_period
	defb 001h
	defb 0ffh                      ; end
; 6E9Bh. Song 09h, SCC 1 stream.
song_09_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 082h,050h,062h,080h,063h,000h,062h,0f0h
	defb 063h,050h,063h,0a0h,064h,000h,064h,080h
	defb 065h,000h,000h,000h,002h,0f0h,003h,050h
	defb 003h,0a0h,004h,000h,004h,080h,005h,000h
	defb 0ffh                      ; end
; 6EC2h. Song 0Ah, PSG C stream.
song_0a_psg_c:
	defb 0feh,002h                 ; mode
	defb 0f8h,026h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0b2h,030h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 009h
	defb 0e2h,001h                 ; drum_fmt
	defb 062h,050h,062h,060h,062h,0f0h,062h,0e0h
	defb 063h,040h,063h,080h,063h,0e0h,064h,070h
	defb 065h,000h,005h,000h,022h,0f0h,023h,050h
	defb 023h,0a0h,024h,000h,024h,080h,025h,000h
	defb 026h,000h,007h,000h,008h,000h,002h,0f0h
	defb 003h,050h,003h,0a0h,004h,000h,004h,080h
	defb 0ffh                      ; end
; 6F02h. Song 0Ah, SCC 1 stream.
song_0a_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,020h
	defb 0f8h,00ch                 ; wave
	defb 0c2h,050h,0c2h,060h,0c2h,0f0h,0c2h,0e0h
	defb 0c3h,040h,0c3h,080h,0c3h,0e0h,0c4h,070h
	defb 0c5h,000h,005h,000h,032h,0f0h,033h,050h
	defb 033h,0a0h,034h,000h,034h,080h,035h,000h
	defb 036h,000h,007h,000h,008h,000h,002h,0f0h
	defb 003h,050h,003h,0a0h,004h,000h,004h,080h
	defb 005h,000h
	defb 0ffh                      ; end
; 6F3Fh. Song 0Bh, PSG C stream.
song_0b_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 051h,000h,051h,020h,051h,040h,051h,060h
	defb 051h,080h,031h,000h,030h,0f0h,040h,0e0h
	defb 040h,0d0h,050h,0c0h,050h,0b0h,050h,0a8h
	defb 050h,0a0h,050h,098h,050h,090h,021h,000h
	defb 021h,020h,021h,040h,021h,060h,021h,080h
	defb 021h,000h,020h,0f0h,020h,0e0h,020h,0d0h
	defb 020h,0c0h,020h,0b0h,020h,0a8h,020h,0a0h
	defb 0ffh                      ; end
; 6F7Eh. Song 0Bh, SCC 1 stream.
song_0b_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a1h,000h,0a1h,020h,0a1h,040h,0a1h,060h
	defb 0a1h,080h,081h,000h,090h,0f0h,0a0h,0e0h
	defb 0b0h,0d0h,0b0h,0c0h,0b0h,0b0h,0b0h,0a8h
	defb 0b0h,0a0h,0b0h,098h,0b0h,090h,001h,000h
	defb 001h,020h,001h,040h,001h,060h,001h,080h
	defb 001h,000h,000h,0f0h,000h,0e0h,000h,0d0h
	defb 000h,0c0h,000h,0b0h,000h,0a8h,000h,0a0h
	defb 000h,098h,000h,090h
	defb 0ffh                      ; end
; 6FC1h. Song 0Ch, PSG C stream.
song_0c_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0e5h,009h,000h,010h       ; hw_env
	defb 092h,080h
	defb 0e8h                      ; hw_env_off
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,003h                 ; noise_period
	defb 060h,00ah
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,002h                 ; noise_period
	defb 030h,009h
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 000h,009h
	defb 0ffh                      ; end
; 6FE1h. Song 0Ch, SCC 1 stream.
song_0c_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,019h
	defb 0f8h,00dh                 ; wave
	defb 000h,009h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,009h
	defb 0f8h,00dh                 ; wave
	defb 000h,009h
	defb 0ffh                      ; end
; 6FF8h. Song 0Dh, PSG C stream.
song_0d_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0a3h,000h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 009h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01eh                 ; noise_period
	defb 090h,046h
	defb 0e4h,01ah                 ; noise_period
	defb 080h,030h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 009h
	defb 0e4h,01dh                 ; noise_period
	defb 008h
	defb 0e4h,018h                 ; noise_period
	defb 007h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,012h                 ; noise_period
	defb 006h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 005h
	defb 0e4h,01dh                 ; noise_period
	defb 005h
	defb 0e4h,018h                 ; noise_period
	defb 005h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,012h                 ; noise_period
	defb 005h
	defb 0e4h,01fh                 ; noise_period
	defb 003h
	defb 0e4h,01dh                 ; noise_period
	defb 003h
	defb 0e4h,018h                 ; noise_period
	defb 003h
	defb 0e4h,012h                 ; noise_period
	defb 003h
	defb 0e4h,01fh                 ; noise_period
	defb 002h
	defb 0e4h,01dh                 ; noise_period
	defb 002h
	defb 0e4h,018h                 ; noise_period
	defb 002h
	defb 0e4h,012h                 ; noise_period
	defb 002h
	defb 0ffh                      ; end
; 7046h. Song 0Dh, SCC 1 stream.
song_0d_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c3h,016h,037h,000h,00ah,000h,067h,000h
	defb 0f8h,020h                 ; wave
	defb 0c2h,000h,0c3h,000h,0c3h,060h,0c3h,090h
	defb 0c4h,020h,0c4h,0a0h,0a4h,080h,0a4h,0feh
	defb 0a5h,0f0h,0a7h,052h,0a9h,040h,062h,000h
	defb 063h,000h,063h,060h,063h,090h,064h,020h
	defb 064h,0a0h,064h,080h,064h,0feh,065h,0f0h
	defb 067h,052h,069h,040h,043h,090h,044h,020h
	defb 044h,0a0h,044h,080h,044h,0feh,045h,0f0h
	defb 047h,052h,049h,040h,023h,090h,024h,020h
	defb 024h,0a0h,024h,080h,024h,0feh,025h,0f0h
	defb 027h,052h,029h,040h,003h,090h,004h,020h
	defb 004h,0a0h,004h,080h,004h,0feh,005h,0f0h
	defb 007h,052h,009h,040h
	defb 0ffh                      ; end
; 70B3h. Song 0Eh, PSG C stream.
song_0e_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 004h
	defb 0e4h,003h                 ; noise_period
	defb 005h
	defb 0e4h,010h                 ; noise_period
	defb 006h
	defb 0e4h,009h                 ; noise_period
	defb 007h
	defb 0e4h,008h                 ; noise_period
	defb 008h
	defb 0e4h,007h                 ; noise_period
	defb 009h
	defb 0e4h,006h                 ; noise_period
	defb 006h
	defb 0e4h,005h                 ; noise_period
	defb 006h
	defb 0e4h,004h                 ; noise_period
	defb 006h
	defb 0e4h,003h                 ; noise_period
	defb 006h
	defb 0e4h,002h                 ; noise_period
	defb 006h
	defb 0e4h,001h                 ; noise_period
	defb 006h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 006h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 001h
	defb 0e4h,003h                 ; noise_period
	defb 001h
	defb 0e4h,010h                 ; noise_period
	defb 001h
	defb 0e4h,009h                 ; noise_period
	defb 001h
	defb 0e4h,008h                 ; noise_period
	defb 001h
	defb 0e4h,007h                 ; noise_period
	defb 001h
	defb 0e4h,006h                 ; noise_period
	defb 001h
	defb 0e4h,005h                 ; noise_period
	defb 001h
	defb 0e4h,004h                 ; noise_period
	defb 001h
	defb 0e4h,003h                 ; noise_period
	defb 001h
	defb 0e4h,002h                 ; noise_period
	defb 001h
	defb 0e4h,001h                 ; noise_period
	defb 001h
	defb 0ffh                      ; end
; 7107h. Song 0Eh, SCC 1 stream.
song_0e_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 051h,020h,061h,080h,072h,000h,082h,080h
	defb 093h,000h,0a3h,080h,074h,000h,074h,080h
	defb 075h,000h,075h,080h,076h,000h,076h,080h
	defb 077h,000h,077h,080h,078h,000h,002h,000h
	defb 002h,080h,003h,000h,003h,080h,004h,000h
	defb 004h,080h,005h,000h,005h,080h,006h,000h
	defb 006h,080h,007h,000h,007h,080h
	defb 0ffh                      ; end
; 7144h. Song 0Fh, PSG C stream.
song_0f_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 0b3h,080h,0b4h,000h,0a5h,000h,083h,080h
	defb 075h,000h,0a1h,080h,0a2h,040h,0a3h,000h
	defb 0a4h,0e0h,0a5h,0c0h,0a8h,000h,0a1h,080h
	defb 0a2h,040h,0a3h,000h,0a4h,0e0h,0a5h,0c0h
	defb 0a8h,000h,092h,080h,093h,040h,094h,000h
	defb 095h,0e0h,096h,0c0h,099h,000h,062h,080h
	defb 063h,040h,064h,000h,065h,0e0h,066h,0c0h
	defb 069h,000h,053h,080h,054h,040h,055h,000h
	defb 056h,0e0h,057h,0c0h,05ah,000h,043h,080h
	defb 044h,040h,045h,000h,046h,0e0h,037h,0c0h
	defb 03ah,000h,034h,080h,035h,040h,036h,000h
	defb 037h,0e0h,038h,0c0h,03bh,000h,024h,080h
	defb 025h,040h,026h,000h,027h,0e0h,018h,0c0h
	defb 01bh,000h,015h,080h,016h,040h,017h,000h
	defb 0ffh                      ; end
; 71BBh. Song 0Fh, SCC 1 stream.
song_0f_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,080h,0c4h,000h,0b5h,000h,043h,080h
	defb 075h,000h
	defb 0f8h,027h                 ; wave
	defb 0c1h,080h,0c2h,040h,0c3h,000h,0c4h,0e0h
	defb 0c5h,0c0h,0c8h,000h
	defb 0f8h,017h                 ; wave
	defb 0c1h,080h,0c2h,040h,0c3h,000h,0c4h,0e0h
	defb 0c5h,0c0h,0c8h,000h,092h,080h,093h,040h
	defb 094h,000h,095h,0e0h,096h,0c0h,099h,000h
	defb 072h,080h,073h,040h,074h,000h,075h,0e0h
	defb 076h,0c0h,079h,000h,043h,080h,044h,040h
	defb 045h,000h,046h,0e0h,047h,0c0h,04ah,000h
	defb 023h,080h,024h,040h,025h,000h,026h,0e0h
	defb 027h,0c0h,02ah,000h,024h,080h,025h,040h
	defb 026h,000h,027h,0e0h,028h,0c0h,02bh,000h
	defb 004h,080h,005h,040h,006h,000h,007h,0e0h
	defb 008h,0c0h,00bh,000h,005h,080h,006h,040h
	defb 007h,000h,008h,0e0h,009h,0c0h,00ch,000h
	defb 0ffh                      ; end
; 723Ch. Song 10h, PSG C stream.
song_10_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,008h                 ; noise_period
	defb 090h,020h
	defb 0e4h,00ch                 ; noise_period
	defb 090h,01ch
	defb 0e4h,010h                 ; noise_period
	defb 090h,018h
	defb 0e4h,013h                 ; noise_period
	defb 090h,016h
	defb 0e4h,016h                 ; noise_period
	defb 080h,012h
	defb 0e4h,018h                 ; noise_period
	defb 080h,010h
	defb 0e4h,01fh                 ; noise_period
	defb 081h,00ah,001h,00ah
	defb 0e4h,008h                 ; noise_period
	defb 040h,020h
	defb 0e4h,00ch                 ; noise_period
	defb 040h,01ch
	defb 0e4h,010h                 ; noise_period
	defb 040h,018h
	defb 0e4h,013h                 ; noise_period
	defb 040h,016h
	defb 0e4h,016h                 ; noise_period
	defb 040h,012h
	defb 0e4h,018h                 ; noise_period
	defb 040h,010h
	defb 0e4h,01fh                 ; noise_period
	defb 041h,00ah,00ah,00ah
	defb 0e4h,008h                 ; noise_period
	defb 020h,020h
	defb 0e4h,00ch                 ; noise_period
	defb 020h,01ch
	defb 0e4h,010h                 ; noise_period
	defb 020h,018h
	defb 0e4h,013h                 ; noise_period
	defb 010h,016h
	defb 0e4h,016h                 ; noise_period
	defb 010h,012h
	defb 0e4h,018h                 ; noise_period
	defb 000h,010h
	defb 0e4h,01fh                 ; noise_period
	defb 001h,00ah
	defb 0ffh                      ; end
; 7299h. Song 10h, SCC 1 stream.
song_10_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,025h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0b1h,000h,0a2h,000h,0a3h,000h,0a8h,080h
	defb 0a6h,070h,0a3h,040h,0a2h,080h,002h,080h
	defb 031h,000h,032h,000h,033h,000h,038h,080h
	defb 036h,070h,033h,040h,032h,080h,002h,080h
	defb 001h,000h,002h,000h,003h,000h,008h,080h
	defb 006h,070h,003h,040h,002h,080h
	defb 0ffh                      ; end
; 72CEh. Song 11h, PSG C stream.
song_11_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 001h
	defb 0e2h,001h                 ; drum_fmt
	defb 021h,000h,020h,0c0h,020h,0a0h,020h,080h
	defb 020h,060h,020h,040h,020h,038h,020h,030h
	defb 000h,007h,000h,006h,001h,000h,000h,0c0h
	defb 000h,0a0h,000h,080h,000h,060h,000h,040h
	defb 0ffh                      ; end
; 72F5h. Song 11h, SCC 1 stream.
song_11_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 081h,000h,080h,0c0h,080h,0a0h,080h,080h
	defb 080h,060h,080h,040h,080h,038h,080h,030h
	defb 000h,007h,000h,006h,001h,000h,000h,0c0h
	defb 000h,0a0h,000h,080h,000h,060h,000h,040h
	defb 000h,038h,000h,030h
	defb 0ffh                      ; end
; 7320h. Song 12h, PSG C stream.
song_12_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 009h
	defb 0e4h,006h                 ; noise_period
	defb 009h
	defb 0e4h,01ah                 ; noise_period
	defb 009h
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 041h,0fdh,040h,0fdh,040h,0edh
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 021h,0fdh,020h,0fdh,020h,0edh
	defb 0ffh                      ; end
; 7342h. Song 12h, SCC 1 stream.
song_12_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a1h,0fdh,0a0h,0fdh,0a0h,0edh
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 021h,0fdh,020h,0fdh,020h,0edh
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,0fdh,000h,0fdh,000h,0edh
	defb 0ffh                      ; end
; 7363h. Song 13h, PSG C stream.
song_13_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0b2h,000h,0a3h,050h,095h,000h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 00bh
	defb 0e4h,01eh                 ; noise_period
	defb 00ah
	defb 0e4h,01dh                 ; noise_period
	defb 009h
	defb 0e4h,01ch                 ; noise_period
	defb 009h
	defb 0e4h,01bh                 ; noise_period
	defb 009h
	defb 0e4h,01ah                 ; noise_period
	defb 009h
	defb 0e4h,019h                 ; noise_period
	defb 009h
	defb 0e4h,018h                 ; noise_period
	defb 009h
	defb 0e4h,017h                 ; noise_period
	defb 009h,000h
	defb 0e4h,014h                 ; noise_period
	defb 005h
	defb 0e4h,010h                 ; noise_period
	defb 005h
	defb 0e4h,00ah                 ; noise_period
	defb 005h
	defb 0e4h,006h                 ; noise_period
	defb 005h
	defb 0e4h,004h                 ; noise_period
	defb 005h
	defb 0e4h,002h                 ; noise_period
	defb 005h
	defb 0e4h,019h                 ; noise_period
	defb 003h
	defb 0e4h,018h                 ; noise_period
	defb 003h
	defb 0e4h,017h                 ; noise_period
	defb 003h
	defb 0e4h,014h                 ; noise_period
	defb 003h
	defb 0e4h,010h                 ; noise_period
	defb 003h
	defb 0eah,00ah                 ; volume
	defb 003h
	defb 0e4h,006h                 ; noise_period
	defb 003h
	defb 0ffh                      ; end
; 73B3h. Song 13h, SCC 1 stream.
song_13_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,000h
	defb 0f8h,009h                 ; wave
	defb 0c1h,050h,0c2h,060h,0c2h,0f0h,0c2h,0e0h
	defb 0c3h,040h,0c3h,080h,0c3h,0e0h,0c4h,070h
	defb 0c5h,000h,000h,000h,032h,0f0h,033h,050h
	defb 033h,0a0h,034h,000h,034h,080h,035h,000h
	defb 036h,000h,000h,000h,000h,000h,002h,0f0h
	defb 003h,050h,003h,0a0h,004h,000h,004h,080h
	defb 005h,000h
	defb 0ffh                      ; end
; 73F0h. Song 14h, PSG C stream.
song_14_psg_c:
	defb 0f9h                      ; call
	defw song_14_phrase_1
	defb 084h
	defb 0e0h                      ; drum_fmt
	defb 085h
	defb 0e0h                      ; drum_fmt
	defb 086h
	defb 0e0h                      ; drum_fmt
	defb 087h
	defb 0e0h                      ; drum_fmt
	defb 084h
	defb 0e0h                      ; drum_fmt
	defb 086h
	defb 0e0h                      ; drum_fmt
	defb 08ah
	defb 0e0h                      ; drum_fmt
	defb 087h
	defb 0e0h                      ; drum_fmt
	defb 08ch
	defb 0e0h                      ; drum_fmt
	defb 08dh
	defb 0e0h                      ; drum_fmt
	defb 08eh
	defb 0e0h                      ; drum_fmt
	defb 075h
	defb 0e0h                      ; drum_fmt
	defb 076h
	defb 0e0h                      ; drum_fmt
	defb 077h
	defb 0e0h                      ; drum_fmt
	defb 078h
	defb 0e0h                      ; drum_fmt
	defb 068h
	defb 0e0h                      ; drum_fmt
	defb 06ah
	defb 0e0h                      ; drum_fmt
	defb 069h
	defb 0e0h                      ; drum_fmt
	defb 065h
	defb 0e0h                      ; drum_fmt
	defb 056h
	defb 0e0h                      ; drum_fmt
	defb 057h
	defb 0e0h                      ; drum_fmt
	defb 058h
	defb 0e0h                      ; drum_fmt
	defb 059h
	defb 0e0h                      ; drum_fmt
	defb 04ah
	defb 0e0h                      ; drum_fmt
	defb 04bh
	defb 0e0h                      ; drum_fmt
	defb 046h
	defb 0e0h                      ; drum_fmt
	defb 036h
	defb 0e0h                      ; drum_fmt
	defb 037h
	defb 0e0h                      ; drum_fmt
	defb 0ffh                      ; end
; 742Ch. Song 14h, SCC 1 stream.
song_14_scc_1:
	defb 0f9h                      ; call
	defw song_14_phrase_2
	defb 064h
	defb 0e0h                      ; drum_fmt
	defb 065h
	defb 0e0h                      ; drum_fmt
	defb 066h
	defb 0e0h                      ; drum_fmt
	defb 067h
	defb 0e0h                      ; drum_fmt
	defb 064h
	defb 0e0h                      ; drum_fmt
	defb 066h
	defb 0e0h                      ; drum_fmt
	defb 06ah
	defb 0e0h                      ; drum_fmt
	defb 067h
	defb 0e0h                      ; drum_fmt
	defb 08ch
	defb 0e0h                      ; drum_fmt
	defb 06dh
	defb 0e0h                      ; drum_fmt
	defb 06eh
	defb 0e0h                      ; drum_fmt
	defb 045h
	defb 0e0h                      ; drum_fmt
	defb 046h
	defb 0e0h                      ; drum_fmt
	defb 047h
	defb 0e0h                      ; drum_fmt
	defb 048h
	defb 0e0h                      ; drum_fmt
	defb 048h
	defb 0e0h                      ; drum_fmt
	defb 03ah
	defb 0e0h                      ; drum_fmt
	defb 049h
	defb 0e0h                      ; drum_fmt
	defb 035h
	defb 0e0h                      ; drum_fmt
	defb 026h
	defb 0e0h                      ; drum_fmt
	defb 027h
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0e0h                      ; drum_fmt
	defb 029h
	defb 0e0h                      ; drum_fmt
	defb 02ah
	defb 0e0h                      ; drum_fmt
	defb 02bh
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e0h                      ; drum_fmt
	defb 007h
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0e0h                      ; drum_fmt
	defb 009h
	defb 0e0h                      ; drum_fmt
	defb 00ah
	defb 0e0h                      ; drum_fmt
	defb 0ffh                      ; end
; 746Eh. Phrase called (F9h) by song 14h and 1 other song(s). Ends with FAh (return).
song_14_phrase_1:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 00ah,00ah
	defb 0e4h,018h                 ; noise_period
	defb 009h
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,050h,0cah,000h,0c8h,000h,074h,000h
	defb 020h,050h,0b6h,000h,0b2h,000h,0b3h,000h
	defb 0b4h,000h,0b5h,000h,0b6h,000h,0c4h,0f0h
	defb 0c1h,0f0h,0c5h,0f0h,0c3h,0f0h,0c8h,0f0h
	defb 0c3h,0f0h,0c5h,0f0h,0c7h,0f0h,0c5h,0f0h
	defb 0c6h,0f0h,0c7h,0f0h,0cah,0f0h,0c8h,0f0h
	defb 0c9h,0f0h,0ceh,0f0h,0b2h,0d0h,0bfh,0d0h
	defb 0b3h,0d0h,0b4h,0a0h,0b4h,0d0h,0b7h,0d0h
	defb 0b8h,0d0h,0b9h,0d0h,0bah,0d0h,0bbh,0d0h
	defb 0bch,0d0h,0bdh,0d0h,093h,0e0h,094h,0e0h
	defb 095h,0e0h,096h,0e0h,093h,0e0h,098h,0e0h
	defb 099h,0e0h,097h,0e0h,095h,0e0h,09ch,0e0h
	defb 09dh,0b0h,09fh,0e0h
	defb 0fah                      ; return
; 74E0h. Phrase called (F9h) by song 14h and 1 other song(s). Ends with FAh (return).
song_14_phrase_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,050h,0cah,000h,0c8h,000h,074h,000h
	defb 010h,050h,0b6h,000h,0b2h,000h,0b3h,000h
	defb 0b4h,000h,0b5h,000h,0b6h,000h,0c4h,0f0h
	defb 0c1h,0f0h,0c5h,0f0h,0c3h,0f0h,0c8h,0f0h
	defb 0c3h,0f0h,0c5h,0f0h,0c7h,0f0h,0c5h,0f0h
	defb 0c6h,0f0h,0c7h,0f0h,0cah,0f0h,0c8h,0f0h
	defb 0c9h,0f0h,0ceh,0f0h,0a2h,0d0h,0afh,0d0h
	defb 0a3h,0d0h,0a4h,0d0h,0a4h,0d0h,0a7h,0d0h
	defb 0a8h,0d0h,0a9h,0d0h,0aah,0d0h,0abh,0d0h
	defb 0ach,0d0h,0adh,0d0h,083h,0e0h,084h,0e0h
	defb 085h,0e0h,086h,0e0h,083h,0e0h,088h,0e0h
	defb 089h,0e0h,087h,0e0h,085h,0e0h,08ch,0e0h
	defb 08dh,0b0h,08fh,0e0h
	defb 0fah                      ; return
; 754Bh. Song 15h, PSG C stream.
song_15_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 009h,007h
	defb 0e4h,018h                 ; noise_period
	defb 006h
	defb 0e2h,001h                 ; drum_fmt
	defb 092h,050h,09ah,000h,098h,000h,074h,000h
	defb 000h,070h,0a6h,000h,072h,000h,073h,000h
	defb 074h,000h,075h,000h,076h,000h,084h,0f0h
	defb 081h,0f0h,085h,0f0h,083h,0f0h,088h,0f0h
	defb 083h,0f0h,085h,0f0h,087h,0f0h,085h,0f0h
	defb 086h,0f0h,087h,0f0h,08ah,0f0h,088h,0f0h
	defb 089h,0f0h,08eh,0f0h,072h,0d0h,07fh,0d0h
	defb 073h,0d0h,074h,0a0h,074h,0d0h,077h,0d0h
	defb 078h,0d0h,079h,0d0h,07ah,0d0h,07bh,0d0h
	defb 07ch,0d0h,07dh,0d0h,063h,0e0h,064h,0e0h
	defb 065h,0e0h,066h,0e0h,063h,0e0h,068h,0e0h
	defb 069h,0e0h,067h,0e0h,065h,0e0h,06ch,0e0h
	defb 06dh,0b0h,06fh,0e0h,054h,0e0h,055h,0e0h
	defb 056h,0e0h,057h,0e0h,054h,0e0h,056h,0e0h
	defb 05ah,0e0h,057h,0e0h,05ch,0e0h,05dh,0e0h
	defb 05eh,0e0h,045h,0e0h,046h,0e0h,047h,0e0h
	defb 048h,0e0h,048h,0e0h,04ah,0e0h,049h,0e0h
	defb 045h,0e0h,036h,0e0h,037h,0e0h,038h,0e0h
	defb 029h,0e0h,02ah,0e0h,02bh,0e0h,026h,0e0h
	defb 016h,0e0h,017h,0e0h
	defb 0ffh                      ; end
; 75F5h. Song 15h, SCC 1 stream.
song_15_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 062h,050h,06ah,000h,068h,000h,034h,000h
	defb 010h,050h,056h,000h,052h,000h,053h,000h
	defb 054h,000h,055h,000h,056h,000h,064h,0f0h
	defb 061h,0f0h,065h,0f0h,063h,0f0h,068h,0f0h
	defb 063h,0f0h,065h,0f0h,067h,0f0h,065h,0f0h
	defb 066h,0f0h,067h,0f0h,06ah,0f0h,068h,0f0h
	defb 069h,0f0h,06eh,0f0h,055h,0d0h,05fh,0d0h
	defb 053h,0d0h,054h,0d0h,054h,0d0h,057h,0d0h
	defb 058h,0d0h,059h,0d0h,05ah,0d0h,05bh,0d0h
	defb 05ch,0d0h,05dh,0d0h,043h,0e0h,044h,0e0h
	defb 045h,0e0h,046h,0e0h,043h,0e0h,048h,0e0h
	defb 049h,0e0h,047h,0e0h,045h,0e0h,04ch,0e0h
	defb 04dh,0b0h,04fh,0e0h,034h,0e0h,035h,0e0h
	defb 036h,0e0h,037h,0e0h,034h,0e0h,036h,0e0h
	defb 03ah,0e0h,037h,0e0h,03ch,0e0h,03dh,0e0h
	defb 03eh,0e0h,025h,0e0h,026h,0e0h,027h,0e0h
	defb 028h,0e0h,028h,0e0h,02ah,0e0h,029h,0e0h
	defb 025h,0e0h,016h,0e0h,017h,0e0h,018h,0e0h
	defb 019h,0e0h,01ah,0e0h,01bh,0e0h,016h,0e0h
	defb 016h,0e0h,007h,0e0h,008h,0e0h,009h,0e0h
	defb 00ah,0e0h
	defb 0ffh                      ; end
; 769Eh. Song 16h, PSG C stream.
song_16_psg_c:
	defb 0f9h                      ; call
	defw song_16_phrase_1
	defb 0ffh                      ; end
; 76A2h. Song 16h, SCC 1 stream.
song_16_scc_1:
	defb 0f9h                      ; call
	defw song_16_phrase_2
	defb 0ffh                      ; end
; 76A6h. Phrase called (F9h) by song 16h. Ends with FAh (return).
song_16_phrase_1:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 021h,055h,021h,04fh
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 021h,055h,021h,04fh
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 021h,055h,021h,04fh
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 011h,055h,011h,04fh
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 011h,055h,011h,04fh
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 011h,055h,011h,04fh
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,055h,001h,04fh
	defb 0fbh,002h                 ; repeat
	defb 0fah                      ; return
; 76DEh. Phrase called (F9h) by song 16h. Ends with FAh (return).
song_16_phrase_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 061h,053h,061h,042h
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 071h,053h,071h,042h
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 081h,053h,081h,042h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 061h,053h,061h,042h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 041h,053h,041h,042h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 011h,053h,011h,042h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,053h,001h,042h
	defb 0fbh,003h                 ; repeat
	defb 001h,042h
	defb 0fah                      ; return
; 7718h. Song 17h, PSG C stream.
song_17_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,008h                 ; noise_period
	defb 0a0h,013h
	defb 0e4h,018h                 ; noise_period
	defb 090h,012h
	defb 0e4h,000h                 ; noise_period
	defb 0a0h,011h
	defb 0e4h,003h                 ; noise_period
	defb 090h,011h,0b0h,022h
	defb 0e4h,002h                 ; noise_period
	defb 030h,010h
	defb 0e4h,008h                 ; noise_period
	defb 030h,013h
	defb 0e4h,018h                 ; noise_period
	defb 020h,012h
	defb 0e4h,000h                 ; noise_period
	defb 040h,011h
	defb 0e4h,003h                 ; noise_period
	defb 040h,011h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0e2h,004h                 ; drum_fmt
	defb 050h,020h,000h,000h,030h,020h,000h,000h
	defb 0e2h,006h                 ; drum_fmt
	defb 010h,020h
	defb 0ffh                      ; end
; 7753h. Song 17h, SCC 1 stream.
song_17_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,01ch                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0b1h,000h,0a0h,0e8h,090h,0c8h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0f8h,00dh                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,0a0h,000h,0d0h,000h,090h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0f8h,01ch                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 030h,050h,000h,000h,010h,050h,000h,000h
	defb 0e2h,006h                 ; drum_fmt
	defb 000h,050h
	defb 0ffh                      ; end
; 777Eh. Song 18h, PSG C stream.
song_18_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,002h                 ; drum_fmt
	defb 050h,020h,070h,020h,050h,020h,040h,020h
	defb 0e2h,004h                 ; drum_fmt
	defb 020h,020h,030h,020h,020h,020h,010h,020h
	defb 020h,020h,010h,020h,000h,020h,000h,020h
	defb 0ffh                      ; end
; 779Dh. Song 18h, SCC 1 stream.
song_18_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,023h                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 070h,025h,090h,025h,070h,025h,050h,025h
	defb 0e2h,004h                 ; drum_fmt
	defb 020h,025h,030h,025h,020h,025h,010h,025h
	defb 020h,025h,010h,025h,000h,025h,000h,025h
	defb 0ffh                      ; end
; 77BEh. Song 19h, PSG C stream.
song_19_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,004h                 ; drum_fmt_noise
	defb 0e4h,003h                 ; noise_period
	defb 006h
	defb 0e4h,001h                 ; noise_period
	defb 006h
	defb 0e4h,002h                 ; noise_period
	defb 006h
	defb 0e4h,003h                 ; noise_period
	defb 006h
	defb 0e4h,004h                 ; noise_period
	defb 005h
	defb 0e4h,005h                 ; noise_period
	defb 005h
	defb 0e4h,006h                 ; noise_period
	defb 004h
	defb 0e4h,007h                 ; noise_period
	defb 004h
	defb 0e4h,008h                 ; noise_period
	defb 003h
	defb 0e4h,009h                 ; noise_period
	defb 003h
	defb 0e4h,00ah                 ; noise_period
	defb 002h
	defb 0e4h,00bh                 ; noise_period
	defb 002h
	defb 0e4h,00ch                 ; noise_period
	defb 001h
	defb 0e4h,00dh                 ; noise_period
	defb 001h
	defb 0e4h,00eh                 ; noise_period
	defb 001h
	defb 0e4h,00fh                 ; noise_period
	defb 001h
	defb 0ffh                      ; end
; 77F3h. Song 19h, SCC 1 stream.
song_19_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,00ch                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0c2h,060h,0c2h,080h,0c2h,0a0h,0c2h,0c0h
	defb 0b2h,0e0h,0a3h,000h,093h,020h,083h,040h
	defb 073h,060h,063h,080h,053h,0a0h,043h,0c0h
	defb 033h,0e0h,024h,000h,014h,040h,004h,080h
	defb 0ffh                      ; end
; 781Ah. Song 1Ah, PSG C stream.
song_1a_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 093h,000h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 008h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01eh                 ; noise_period
	defb 080h,046h
	defb 0e4h,01ah                 ; noise_period
	defb 070h,030h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 008h
	defb 0e4h,01dh                 ; noise_period
	defb 007h
	defb 0e4h,018h                 ; noise_period
	defb 006h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,012h                 ; noise_period
	defb 005h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 004h
	defb 0e4h,01dh                 ; noise_period
	defb 004h
	defb 0e4h,018h                 ; noise_period
	defb 004h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,012h                 ; noise_period
	defb 005h
	defb 0e4h,01fh                 ; noise_period
	defb 002h
	defb 0e4h,01dh                 ; noise_period
	defb 002h
	defb 0e4h,018h                 ; noise_period
	defb 002h
	defb 0e4h,012h                 ; noise_period
	defb 002h
	defb 0e4h,01fh                 ; noise_period
	defb 001h
	defb 0e4h,01dh                 ; noise_period
	defb 001h
	defb 0e4h,018h                 ; noise_period
	defb 001h
	defb 0e4h,012h                 ; noise_period
	defb 001h
	defb 0ffh                      ; end
; 7868h. Song 1Ah, SCC 1 stream.
song_1a_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,026h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,086h,037h,000h,00ah,000h,067h,000h
	defb 0c2h,000h,0b3h,000h,0b3h,060h,0b3h,090h
	defb 0b4h,020h,0b4h,0a0h,094h,080h,094h,0feh
	defb 095h,0f0h,097h,052h,099h,040h,062h,000h
	defb 063h,000h,063h,060h,063h,090h,064h,020h
	defb 064h,0a0h,064h,080h,064h,0feh,065h,0f0h
	defb 067h,052h,069h,040h,043h,090h,044h,020h
	defb 044h,0a0h,044h,080h,044h,0feh,045h,0f0h
	defb 047h,052h,049h,040h,023h,090h,024h,020h
	defb 024h,0a0h,024h,080h,024h,0feh,025h,0f0h
	defb 027h,052h,029h,040h,003h,090h,004h,020h
	defb 004h,0a0h,004h,080h,004h,0feh,005h,0f0h
	defb 007h,052h,009h,040h
	defb 0ffh                      ; end
; 78D3h. Song 1Bh, PSG C stream.
song_1b_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,004h                 ; drum_fmt
	defb 040h,039h,000h,008h,020h,039h,000h,008h
	defb 020h,039h,000h,008h,020h,039h,000h,008h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,039h
	defb 0ffh                      ; end
; 78EEh. Song 1Bh, SCC 1 stream.
song_1b_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,01ch                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 070h,038h,000h,008h,040h,038h,000h,008h
	defb 040h,038h,000h,008h,040h,038h,000h,008h
	defb 000h,038h
	defb 0ffh                      ; end
; 7907h. Song 1Ch, PSG C stream.
song_1c_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 041h,00eh,040h,0d0h,040h,0f2h,041h,00eh
	defb 040h,0d0h,040h,0f2h,031h,00eh,030h,0d0h
	defb 030h,0f2h,031h,00eh,030h,0d0h,030h,0f2h
	defb 021h,00eh,020h,0d0h,020h,0f2h,021h,00eh
	defb 020h,0d0h,020h,0f2h
	defb 0f5h                      ; mark
	defb 011h,00eh,010h,0d0h,010h,0f2h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,00eh,000h,0d0h,000h,0f2h
	defb 0fbh,002h                 ; repeat
	defb 001h,00eh
	defb 0ffh                      ; end
; 7946h. Song 1Ch, SCC 1 stream.
song_1c_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,058h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 071h,00eh,070h,0d0h,070h,0f2h,071h,00eh
	defb 070h,0d0h,070h,0f2h,041h,00eh,040h,0d0h
	defb 040h,0f2h,041h,00eh,040h,0d0h,040h,0f2h
	defb 031h,00eh,030h,0d0h,030h,0f2h,031h,00eh
	defb 030h,0d0h,030h,0f2h
	defb 0f5h                      ; mark
	defb 011h,00eh,010h,0d0h,010h,0f2h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,00eh,000h,0d0h,000h,0f2h
	defb 0fbh,003h                 ; repeat
	defb 0ffh                      ; end
; 7983h. Song 1Dh, PSG C stream.
song_1d_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 090h,0a0h,091h,020h,091h,06ch,092h,015h
	defb 093h,04ch,094h,000h
	defb 0f5h                      ; mark
	defb 082h,0f0h,083h,010h
	defb 0fbh,004h                 ; repeat
	defb 080h,080h,080h,090h,080h,0a0h,080h,0b0h
	defb 080h,0c0h,080h,0d0h,080h,0e0h,080h,0f0h
	defb 081h,000h
	defb 0f5h                      ; mark
	defb 052h,0f0h,053h,010h
	defb 0fbh,004h                 ; repeat
	defb 050h,070h,050h,080h,050h,090h,050h,0a0h
	defb 050h,0b0h,050h,0c0h,050h,0d0h,050h,0e0h
	defb 050h,0f0h
	defb 0f5h                      ; mark
	defb 022h,0f0h,023h,010h
	defb 0fbh,004h                 ; repeat
	defb 020h,060h,020h,070h,020h,080h,020h,090h
	defb 020h,0a0h,020h,0b0h
	defb 0ffh                      ; end
; 79DBh. Song 1Dh, SCC 1 stream.
song_1d_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,00bh                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c0h,0a0h,0c1h,020h,0c1h,06ch,0c2h,015h
	defb 0c3h,04ch,0c4h,000h
	defb 0f8h,02ah                 ; wave
	defb 0f5h                      ; mark
	defb 0a2h,0f0h,0a3h,010h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 0a0h,080h,0a0h,090h,0a0h,0a0h,0a0h,0b0h
	defb 0a0h,0c0h,0a0h,0d0h,0a0h,0e0h,0a0h,0f0h
	defb 0a1h,000h
	defb 0f8h,02ah                 ; wave
	defb 0f5h                      ; mark
	defb 042h,0f0h,033h,010h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 040h,070h,040h,080h,040h,090h,040h,0a0h
	defb 040h,0b0h,040h,0c0h,040h,0d0h,040h,0e0h
	defb 040h,0f0h
	defb 0f8h,02ah                 ; wave
	defb 0f5h                      ; mark
	defb 012h,0f0h,013h,010h
	defb 0fbh,004h                 ; repeat
	defb 0f8h,002h                 ; wave
	defb 010h,060h,010h,070h,010h,080h,010h,090h
	defb 010h,0a0h,010h,0b0h,010h,0c0h,010h,0d0h
	defb 010h,0e0h
	defb 0ffh                      ; end
; 7A45h. Song 1Eh, PSG C stream.
song_1e_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,00fh                 ; noise_period
	defb 003h
	defb 0e4h,000h                 ; noise_period
	defb 004h
	defb 0e4h,003h                 ; noise_period
	defb 005h
	defb 0e4h,006h                 ; noise_period
	defb 006h
	defb 0e4h,00fh                 ; noise_period
	defb 007h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,00dh                 ; noise_period
	defb 006h
	defb 0e4h,003h                 ; noise_period
	defb 005h
	defb 0e4h,006h                 ; noise_period
	defb 004h
	defb 0e4h,00ah                 ; noise_period
	defb 003h
	defb 0e4h,00eh                 ; noise_period
	defb 002h
	defb 0ffh                      ; end
; 7A6Ah. Song 1Eh, SCC 1 stream.
song_1e_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 095h,006h
	defb 0f8h,00dh                 ; wave
	defb 090h,008h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,009h                 ; wave
	defb 035h,006h
	defb 0f8h,00dh                 ; wave
	defb 000h,008h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0f8h,009h                 ; wave
	defb 005h,006h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0ffh                      ; end
; 7A8Bh. Song 1Fh, PSG C stream.
song_1f_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 003h
	defb 0e4h,010h                 ; noise_period
	defb 004h
	defb 0e4h,013h                 ; noise_period
	defb 005h
	defb 0e4h,016h                 ; noise_period
	defb 006h
	defb 0e4h,01fh                 ; noise_period
	defb 007h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,01dh                 ; noise_period
	defb 006h
	defb 0e4h,013h                 ; noise_period
	defb 005h
	defb 0e4h,016h                 ; noise_period
	defb 004h
	defb 0e4h,01ah                 ; noise_period
	defb 003h
	defb 0e4h,01eh                 ; noise_period
	defb 002h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,01dh                 ; noise_period
	defb 002h
	defb 0e4h,013h                 ; noise_period
	defb 002h
	defb 0e4h,016h                 ; noise_period
	defb 002h
	defb 0e4h,01ah                 ; noise_period
	defb 002h
	defb 0e4h,01eh                 ; noise_period
	defb 001h
	defb 0ffh                      ; end
; 7AC1h. Song 1Fh, SCC 1 stream.
song_1f_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c4h,000h,0c5h,000h,0c6h,000h,0c2h,000h
	defb 0c2h,030h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,008h
	defb 0e2h,001h                 ; drum_fmt
	defb 046h,000h,047h,000h,048h,000h,043h,000h
	defb 043h,030h
	defb 0e2h,001h                 ; drum_fmt
	defb 004h,000h,005h,000h,006h,000h,002h,000h
	defb 002h,030h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,008h
	defb 0e2h,001h                 ; drum_fmt
	defb 006h,000h,007h,000h,008h,000h,003h,000h
	defb 003h,030h,004h,000h
	defb 0ffh                      ; end
; 7B00h. Song 20h, PSG C stream.
song_20_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 006h
	defb 0e4h,01eh                 ; noise_period
	defb 007h
	defb 0e4h,01dh                 ; noise_period
	defb 008h
	defb 0e2h,004h                 ; drum_fmt
	defb 000h,00ah
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 001h
	defb 0e4h,01eh                 ; noise_period
	defb 001h
	defb 0e4h,01dh                 ; noise_period
	defb 001h
	defb 0ffh                      ; end
; 7B1Dh. Song 20h, SCC 1 stream.
song_20_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 030h,056h,050h,04fh,070h,049h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0f8h,01ah                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,056h,000h,04fh,000h,049h
	defb 0ffh                      ; end
; 7B36h. Song 21h, PSG C stream.
song_21_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 00ah,005h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 090h,020h
	defb 0e4h,01eh                 ; noise_period
	defb 090h,080h
	defb 0e2h,001h                 ; drum_fmt
	defb 0a1h,060h,0a2h,000h,0a5h,000h,0a3h,000h
	defb 0a2h,000h,0a2h,080h,0a2h,0d0h,0a3h,030h
	defb 0a3h,080h,0a3h,0d0h,0a4h,030h,0a5h,000h
	defb 0a5h,080h,0a6h,000h,0a6h,080h,072h,080h
	defb 072h,0d0h,073h,030h,073h,080h,073h,0d0h
	defb 074h,030h,075h,000h,075h,080h,076h,000h
	defb 076h,080h,052h,080h,052h,0d0h,053h,030h
	defb 053h,080h,053h,0d0h,054h,030h,055h,000h
	defb 055h,080h,056h,000h,056h,080h,022h,080h
	defb 022h,0d0h,023h,030h,023h,080h,023h,0d0h
	defb 024h,030h,025h,000h,025h,080h
	defb 0ffh                      ; end
; 7BA1h. Song 21h, SCC 1 stream.
song_21_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,010h,0c3h,070h
	defb 0f8h,014h                 ; wave
	defb 0c1h,060h,0c2h,000h,0c5h,000h,0c3h,000h
	defb 0c2h,000h,0c2h,080h,0c2h,0d0h,0c3h,030h
	defb 0c3h,080h,0c3h,0d0h,0c4h,030h,0c5h,000h
	defb 0c5h,080h,0c6h,000h,0c6h,080h,082h,080h
	defb 082h,0d0h,083h,030h,083h,080h,083h,0d0h
	defb 084h,030h,085h,000h,085h,080h,086h,000h
	defb 086h,080h,042h,080h,042h,0d0h,043h,030h
	defb 043h,080h,043h,0d0h,044h,030h,045h,000h
	defb 045h,080h,046h,000h,046h,080h,022h,080h
	defb 022h,0d0h,023h,030h,023h,080h,023h,0d0h
	defb 024h,030h,025h,000h,025h,080h,026h,000h
	defb 026h,080h
	defb 0ffh                      ; end
; 7C08h. Song 22h, PSG C stream.
song_22_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 054h,000h,052h,000h,051h,000h,050h,080h
	defb 053h,000h,052h,000h,051h,080h,051h,000h
	defb 050h,0c0h,050h,080h,050h,060h,050h,042h
	defb 050h,030h,023h,000h,022h,000h,021h,080h
	defb 021h,000h,020h,0c0h,020h,080h,020h,060h
	defb 020h,042h,020h,030h,003h,000h,002h,000h
	defb 001h,080h,001h,000h,000h,0c0h,000h,080h
	defb 000h,060h
	defb 0ffh                      ; end
; 7C49h. Song 22h, SCC 1 stream.
song_22_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 094h,000h,092h,000h,091h,000h,090h,080h
	defb 093h,000h,092h,000h,091h,080h,091h,000h
	defb 090h,0c0h,090h,080h,090h,060h,090h,042h
	defb 090h,030h,023h,000h,022h,000h,021h,080h
	defb 021h,000h,020h,0c0h,020h,080h,020h,060h
	defb 020h,042h,020h,030h,003h,000h,002h,000h
	defb 001h,080h,001h,000h,000h,0c0h,000h,080h
	defb 000h,060h,000h,042h,000h,030h
	defb 0ffh                      ; end
; 7C8Eh. Song 23h, PSG C stream.
song_23_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,008h                 ; drum_fmt_noise
	defb 0e4h,006h                 ; noise_period
	defb 0f5h                      ; mark
	defb 060h,009h
	defb 0fbh,034h                 ; repeat
	defb 0f5h                      ; mark
	defb 020h,009h
	defb 0fbh,006h                 ; repeat
	defb 0ffh                      ; end
; 7C9Fh. Song 23h, SCC 1 stream.
song_23_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,008h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 095h,009h
	defb 0fbh,034h                 ; repeat
	defb 0f5h                      ; mark
	defb 005h,009h
	defb 0fbh,006h                 ; repeat
	defb 0ffh                      ; end
; 7CB0h. Song 24h, PSG C stream.
song_24_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 030h,01ah,030h,018h,040h,014h,040h,015h
	defb 050h,016h,050h,017h,050h,018h,050h,019h
	defb 050h,01ah,050h,01bh,000h,019h
	defb 0fbh,004h                 ; repeat
	defb 000h,01ah,000h,018h,000h,014h,000h,015h
	defb 000h,016h,000h,017h,000h,018h,000h,019h
	defb 000h,01ah,000h,01bh,000h,019h,000h,018h
	defb 000h,017h
	defb 0ffh                      ; end
; 7CEAh. Song 24h, SCC 1 stream.
song_24_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,003h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 040h,02ah,050h,028h,060h,024h,070h,025h
	defb 080h,026h,090h,027h,090h,028h,090h,029h
	defb 090h,02ah,090h,02bh,090h,02ch,000h,02ch
	defb 000h,02dh
	defb 0fbh,004h                 ; repeat
	defb 000h,027h,000h,028h,000h,029h,000h,02ah
	defb 000h,02bh,000h,02ch,000h,02ch,000h,02dh
	defb 0ffh                      ; end
; 7D1Eh. Song 25h, PSG C stream.
song_25_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 040h,0d0h,050h,0b0h,060h,0a0h,070h,0b0h
	defb 0e0h                      ; drum_fmt
	defb 009h
	defb 0e2h,001h                 ; drum_fmt
	defb 041h,020h,051h,050h,061h,0c0h,000h,0d0h
	defb 000h,0b0h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 006h
	defb 0e4h,004h                 ; noise_period
	defb 006h
	defb 0e4h,008h                 ; noise_period
	defb 007h
	defb 0e4h,00ch                 ; noise_period
	defb 008h
	defb 0e4h,010h                 ; noise_period
	defb 009h
	defb 0e4h,014h                 ; noise_period
	defb 008h
	defb 0e4h,018h                 ; noise_period
	defb 008h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,003h                 ; noise_period
	defb 007h,006h,005h,004h,003h,002h,001h
	defb 0ffh                      ; end
; 7D5Dh. Song 25h, SCC 1 stream.
song_25_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 031h,000h,050h,0e0h,070h,0d0h,050h,0c8h
	defb 0f8h,009h                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0e2h,001h                 ; drum_fmt
	defb 081h,040h,041h,040h,051h,060h,061h,080h
	defb 000h,0f0h,000h,0d0h
	defb 0f8h,042h                 ; wave
	defb 021h,060h,031h,070h,041h,080h,041h,090h
	defb 041h,0a0h,041h,0b0h,041h,0c0h,041h,0e0h
	defb 042h,000h,032h,020h,032h,040h,022h,060h
	defb 022h,080h,022h,0a0h,012h,0c0h,012h,0e0h
	defb 013h,000h,003h,020h,003h,040h
	defb 0ffh                      ; end
; 7DA6h. Song 26h, PSG C stream.
song_26_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 001h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 011h,000h,011h,008h,011h,010h,021h,018h
	defb 021h,020h,021h,028h,021h,030h,021h,038h
	defb 021h,040h,031h,048h,031h,050h,031h,058h
	defb 021h,060h,021h,068h,021h,070h,021h,078h
	defb 021h,080h,001h,028h,001h,030h,001h,038h
	defb 001h,040h,001h,048h,001h,050h,001h,058h
	defb 0fbh,002h                 ; repeat
	defb 001h,060h,001h,068h,001h,070h,001h,078h
	defb 0e0h                      ; drum_fmt
	defb 020h
	defb 0fch,002h                 ; loop_to
	defw song_26_psg_c
	defb 0ffh                      ; end
; 7DEEh. Song 26h, SCC 1 stream.
song_26_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0f5h                      ; mark
	defb 0e2h,001h                 ; drum_fmt
	defb 031h,000h,041h,008h,051h,010h,061h,018h
	defb 071h,020h,081h,028h,091h,030h,0a1h,038h
	defb 0b1h,040h,0c1h,048h,0c1h,050h,0c1h,058h
	defb 0c1h,060h,0c1h,068h,0b1h,070h,0a1h,078h
	defb 091h,080h,001h,028h,001h,030h,001h,038h
	defb 001h,040h,001h,048h,001h,050h,001h,058h
	defb 0fbh,002h                 ; repeat
	defb 001h,060h,001h,068h,001h,070h,001h,078h
	defb 001h,080h
	defb 0e0h                      ; drum_fmt
	defb 020h
	defb 0fch,002h                 ; loop_to
	defw song_26_scc_1
	defb 0ffh                      ; end
; 7E38h. Song 27h, PSG C stream.
song_27_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,004h                 ; drum_fmt
	defb 012h,06eh
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 012h,070h,012h,06dh,012h,068h,012h,064h
	defb 012h,062h,012h,060h,012h,05dh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 002h,068h,002h,064h,002h,062h,002h,060h
	defb 002h,05dh
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; 7E61h. Song 27h, SCC 1 stream.
song_27_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 042h,06eh
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 042h,070h,042h,06dh,042h,068h,042h,064h
	defb 042h,062h,042h,060h,042h,05dh
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 002h,068h,002h,064h,002h,062h,002h,060h
	defb 002h,05dh
	defb 0fbh,003h                 ; repeat
	defb 0ffh                      ; end
; 7E8Ah. Song 28h, PSG C stream.
song_28_psg_c:
	defb 0feh,002h                 ; mode
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,004h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,007h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,005h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,007h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,003h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_1
	defb 0fbh,002h                 ; repeat
	defb 0ddh                      ; tap_heard
	defb 0e0h                      ; drum_fmt
	defb 0c0h
	defb 0e0h                      ; drum_fmt
	defb 0c0h
	defb 0fdh                      ; jump
	defw song_28_psg_c
; 7EDFh. Song 28h, SCC 1 stream.
song_28_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,004h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,007h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,005h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,007h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,003h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_28_phrase_2
	defb 0fbh,002h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 0c0h
	defb 0e0h                      ; drum_fmt
	defb 0c0h
	defb 0fdh                      ; jump
	defw song_28_scc_1
; 7F33h. Phrase called (F9h) by song 28h. Ends with FAh (return).
song_28_phrase_1:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0a2h,030h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 004h
	defb 0e2h,001h                 ; drum_fmt
	defb 032h,050h,032h,060h,032h,0f0h,032h,0e0h
	defb 023h,040h,023h,080h,023h,0e0h,024h,070h
	defb 015h,000h,015h,000h,002h,0f0h,003h,050h
	defb 0fah                      ; return
; 7F59h. Phrase called (F9h) by song 28h. Ends with FAh (return).
song_28_phrase_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,026h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,050h
	defb 0f8h,00ch                 ; wave
	defb 0c2h,050h,0b2h,060h,0a2h,0f0h,092h,0e0h
	defb 083h,040h,073h,080h,063h,0e0h,054h,070h
	defb 045h,000h,036h,000h,027h,000h,018h,000h
	defb 009h,000h
	defb 0fah                      ; return
; 7F7Eh. Song 29h, PSG C stream.
song_29_psg_c:
	defb 0feh,002h                 ; mode
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,004h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,007h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,005h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,002h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_1
	defb 0fbh,004h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 0c0h
	defb 0e0h                      ; drum_fmt
	defb 0c0h
	defb 0fdh                      ; jump
	defw song_29_psg_c
; 7FD2h. Song 29h, SCC 1 stream.
song_29_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,004h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,007h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,005h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,002h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,006h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 028h
	defb 0f5h                      ; mark
	defb 0f9h                      ; call
	defw song_29_phrase_2
	defb 0fbh,004h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 0c0h
	defb 0e0h                      ; drum_fmt
	defb 0c0h
	defb 0fdh                      ; jump
	defw song_29_scc_1
; 8026h. Phrase called (F9h) by song 29h. Ends with FAh (return).
song_29_phrase_1:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 001h
	defb 0e2h,001h                 ; drum_fmt
	defb 020h,041h,020h,041h,030h,041h,030h,041h
	defb 040h,041h,040h,041h,000h,041h,000h,041h
	defb 000h,041h,010h,041h,010h,041h,010h,041h
	defb 000h,041h
	defb 0fah                      ; return
; 8047h. Phrase called (F9h) by song 29h. Ends with FAh (return).
song_29_phrase_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 020h,040h,0a0h,040h,0a0h,040h,0b0h,040h
	defb 0b0h,040h,0c0h,040h,0c0h,040h,000h,040h
	defb 000h,040h,000h,040h,010h,040h,010h,040h
	defb 010h,040h,000h,040h
	defb 0fah                      ; return
; 806Ah. Song 2Ah, PSG C stream.
song_2a_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 001h
	defb 0e2h,001h                 ; drum_fmt
	defb 011h,030h,011h,000h,010h,0e3h,010h,0b0h
	defb 010h,0f6h,011h,030h,010h,0f0h,010h,0d0h
	defb 010h,0a0h,010h,0e0h,011h,010h,010h,0e0h
	defb 010h,0c0h,010h,090h,010h,0d0h,011h,000h
	defb 010h,0d0h,010h,0b0h,010h,080h,010h,0c0h
	defb 010h,0f0h,010h,0c0h,010h,0a0h,010h,070h
	defb 010h,0c0h,010h,0f0h,010h,0c0h,000h,0f0h
	defb 000h,0d0h,000h,0a0h,000h,0e0h,001h,010h
	defb 000h,0e0h,000h,0c0h,000h,090h,000h,0d0h
	defb 001h,000h,000h,0d0h,000h,0b0h,000h,080h
	defb 000h,0c0h,000h,0f0h,000h,0c0h,000h,0a0h
	defb 000h,070h,000h,0c0h,000h,0f0h
	defb 0ffh                      ; end
; 80CFh. Song 2Ah, SCC 1 stream.
song_2a_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,049h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,030h,011h,000h,020h,0e3h,030h,0b0h
	defb 040h,0f6h,051h,030h,050h,0f0h,050h,0d0h
	defb 050h,0a0h,050h,0e0h,051h,010h,050h,0e0h
	defb 050h,0c0h,050h,090h,050h,0d0h,051h,000h
	defb 050h,0d0h,050h,0b0h,050h,080h,050h,0c0h
	defb 050h,0f0h,050h,0c0h,050h,0a0h,050h,070h
	defb 050h,0c0h,050h,0f0h,050h,0c0h,000h,0f0h
	defb 000h,0d0h,000h,0a0h,000h,0e0h,001h,010h
	defb 000h,0e0h,000h,0c0h,000h,090h,000h,0d0h
	defb 001h,000h,000h,0d0h,000h,0b0h,000h,080h
	defb 000h,0c0h,000h,0f0h,000h,0c0h,000h,0a0h
	defb 000h,070h,000h,0c0h,000h,0f0h,000h,0c0h
	defb 0ffh                      ; end
; 8136h. Song 2Bh, PSG C stream.
song_2b_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,008h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 070h,0b2h,020h,0b2h
	defb 0ffh                      ; end
; 8141h. Song 2Bh, SCC 1 stream.
song_2b_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,01dh                 ; wave
	defb 0e2h,008h                 ; drum_fmt
	defb 080h,065h,000h,065h
	defb 0ffh                      ; end
; 814Ch. Song 2Ch, PSG C stream.
song_2c_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,008h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 070h,0a1h,020h,0a1h
	defb 0ffh                      ; end
; 8157h. Song 2Ch, SCC 1 stream.
song_2c_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,01dh                 ; wave
	defb 0e2h,008h                 ; drum_fmt
	defb 080h,05ch,000h,05ch
	defb 0ffh                      ; end
; 8162h. Song 2Dh, PSG C stream.
song_2d_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,008h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 070h,092h,020h,092h
	defb 0ffh                      ; end
; 816Dh. Song 2Dh, SCC 1 stream.
song_2d_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,01dh                 ; wave
	defb 0e2h,008h                 ; drum_fmt
	defb 080h,053h,000h,053h
	defb 0ffh                      ; end
; 8178h. Song 2Eh, PSG C stream.
song_2e_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 001h,009h,001h,001h
	defb 0e2h,001h                 ; drum_fmt
	defb 072h,030h,070h,013h,070h,010h,070h,00ah
	defb 070h,009h,060h,008h
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 010h,013h,010h,010h,010h,00ah,010h,009h
	defb 010h,008h
	defb 0feh,002h                 ; mode
	defb 0e1h,004h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 007h
	defb 0e4h,013h                 ; noise_period
	defb 007h
	defb 0e4h,015h                 ; noise_period
	defb 007h
	defb 0e4h,013h                 ; noise_period
	defb 007h
	defb 0e4h,015h                 ; noise_period
	defb 007h
	defb 0e4h,014h                 ; noise_period
	defb 007h
	defb 0e4h,017h                 ; noise_period
	defb 007h
	defb 0e4h,013h                 ; noise_period
	defb 002h
	defb 0e4h,015h                 ; noise_period
	defb 002h
	defb 0e4h,013h                 ; noise_period
	defb 002h
	defb 0e4h,015h                 ; noise_period
	defb 002h
	defb 0e4h,014h                 ; noise_period
	defb 002h
	defb 0e4h,017h                 ; noise_period
	defb 002h
	defb 0ffh                      ; end
; 81CAh. Song 2Eh, SCC 1 stream.
song_2e_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,042h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,0a0h,0b0h,090h,030h,080h,030h,070h
	defb 0f8h,01dh                 ; wave
	defb 030h,088h,030h,080h,030h,078h,030h,070h
	defb 030h,068h
	defb 0f8h,01ah                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,088h,000h,080h,000h,078h,000h,070h
	defb 000h,068h
	defb 0feh,002h                 ; mode
	defb 0f8h,003h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 021h,050h,021h,090h,021h,070h,021h,060h
	defb 021h,0f0h
	defb 0fbh,006h                 ; repeat
	defb 0ffh                      ; end
; 8208h. Song 2Fh, PSG C stream.
song_2f_psg_c:
	defb 0feh,002h                 ; mode
	defb 0f5h                      ; mark
	defb 0e2h,001h                 ; drum_fmt
	defb 055h,000h,054h,030h,056h,080h,042h,000h
	defb 0fbh,0ffh                 ; repeat
; 8217h. Song 2Fh, SCC 1 stream.
song_2f_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0f5h                      ; mark
	defb 0e2h,001h                 ; drum_fmt
	defb 0a6h,000h,0a5h,030h,0a7h,080h,055h,000h
	defb 0fbh,0ffh                 ; repeat
; 8228h. Song 30h, PSG C stream.
song_30_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,01fh                 ; noise_period
	defb 070h,02eh
	defb 0e4h,01eh                 ; noise_period
	defb 080h,031h
	defb 0e4h,01dh                 ; noise_period
	defb 080h,02dh
	defb 0e4h,01ch                 ; noise_period
	defb 080h,02eh
	defb 0e4h,01bh                 ; noise_period
	defb 080h,02dh
	defb 0e4h,01ah                 ; noise_period
	defb 090h,02eh
	defb 0fbh,002h                 ; repeat
	defb 0e4h,01fh                 ; noise_period
	defb 040h,02eh
	defb 0e4h,01eh                 ; noise_period
	defb 040h,031h
	defb 0e4h,01dh                 ; noise_period
	defb 040h,02dh
	defb 0e4h,01ch                 ; noise_period
	defb 040h,02eh
	defb 0e4h,01ah                 ; noise_period
	defb 020h,02eh
	defb 0e4h,01fh                 ; noise_period
	defb 020h,02eh
	defb 0e4h,01eh                 ; noise_period
	defb 020h,031h
	defb 0e4h,01dh                 ; noise_period
	defb 020h,02dh
	defb 0e4h,01ch                 ; noise_period
	defb 020h,02eh
	defb 0e4h,01bh                 ; noise_period
	defb 020h,02dh
	defb 0e4h,01ah                 ; noise_period
	defb 020h,02eh
	defb 0e4h,01fh                 ; noise_period
	defb 010h,02eh
	defb 0e4h,01eh                 ; noise_period
	defb 010h,031h
	defb 0e4h,01dh                 ; noise_period
	defb 010h,02dh
	defb 0e4h,01ch                 ; noise_period
	defb 010h,02eh
	defb 0feh,002h                 ; mode
	defb 0e1h,004h                 ; drum_fmt_noise
	defb 0e4h,001h                 ; noise_period
	defb 007h
	defb 0e4h,002h                 ; noise_period
	defb 007h
	defb 0e4h,003h                 ; noise_period
	defb 006h
	defb 0e4h,004h                 ; noise_period
	defb 006h
	defb 0e4h,005h                 ; noise_period
	defb 005h
	defb 0e4h,006h                 ; noise_period
	defb 005h
	defb 0e4h,007h                 ; noise_period
	defb 004h
	defb 0e4h,008h                 ; noise_period
	defb 004h
	defb 0e4h,009h                 ; noise_period
	defb 004h
	defb 0e4h,00ah                 ; noise_period
	defb 004h
	defb 0e4h,00bh                 ; noise_period
	defb 003h
	defb 0e4h,00ch                 ; noise_period
	defb 003h
	defb 0e4h,00dh                 ; noise_period
	defb 003h
	defb 0e4h,00eh                 ; noise_period
	defb 002h
	defb 0e4h,00fh                 ; noise_period
	defb 002h
	defb 0e4h,010h                 ; noise_period
	defb 002h
	defb 0e4h,011h                 ; noise_period
	defb 001h
	defb 0e4h,012h                 ; noise_period
	defb 000h
	defb 0ffh                      ; end
; 82BEh. Song 30h, SCC 1 stream.
song_30_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 050h,029h,060h,030h,060h,02dh,040h,02bh
	defb 050h,02dh,040h,029h,060h,030h,060h,02dh
	defb 040h,02bh,050h,02dh,040h,029h,060h,030h
	defb 060h,02dh,040h,02bh,050h,02dh,000h,02dh
	defb 000h,029h,000h,030h,000h,02dh,000h,02bh
	defb 000h,02dh,000h,029h,000h,030h,000h,02dh
	defb 000h,02bh,000h,02dh
	defb 0feh,002h                 ; mode
	defb 0f8h,00ch                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,000h,0c2h,010h,0c2h,020h,0c2h,030h
	defb 0c2h,040h,0c2h,050h,0c2h,060h,0c2h,070h
	defb 0c2h,080h,0c2h,0a0h,0c2h,0c0h,0c2h,0e0h
	defb 0e2h,002h                 ; drum_fmt
	defb 0c3h,000h,0c3h,040h,0c3h,080h,0c3h,0c0h
	defb 0c4h,000h,0c4h,040h,0c4h,080h,0c4h,0c0h
	defb 0c5h,000h,0c5h,040h,0c5h,080h,0c5h,0c0h
	defb 0c6h,000h,0c6h,040h,0c6h,080h,0c6h,0c0h
	defb 0c7h,000h,0c7h,040h,0c7h,080h,0a7h,0c0h
	defb 098h,000h,088h,040h,078h,080h,068h,0c0h
	defb 059h,000h,049h,040h,039h,080h,029h,0c0h
	defb 01ah,000h,00ah,040h
	defb 0ffh                      ; end
; 8355h. Song 31h, PSG C stream.
song_31_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 0a1h,000h,051h,030h,061h,002h,061h,000h
	defb 060h,0e0h,060h,0b0h,030h,013h,000h,000h
	defb 041h,000h,031h,030h,021h,002h,021h,000h
	defb 020h,0e0h,020h,0b0h,010h,013h
	defb 0ffh                      ; end
; 837Ah. Song 31h, SCC 1 stream.
song_31_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 065h,000h,036h,030h,047h,002h,048h,000h
	defb 049h,0e0h,048h,0b0h,017h,013h,000h,000h
	defb 005h,000h,006h,030h,007h,002h,008h,000h
	defb 009h,0e0h,008h,0b0h,007h,013h
	defb 0ffh                      ; end
; 839Fh. Song 32h, PSG C stream.
song_32_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 067h,000h,066h,090h,067h,020h,066h,0d0h
	defb 066h,060h,067h,050h
	defb 0fbh,00ah                 ; repeat
	defb 0f5h                      ; mark
	defb 007h,000h,006h,090h,007h,020h,006h,0d0h
	defb 006h,060h,007h,050h
	defb 0fbh,008h                 ; repeat
	defb 0ffh                      ; end
; 83C2h. Song 32h, SCC 1 stream.
song_32_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,015h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c7h,000h,0c6h,090h,0c7h,020h,0c6h,0d0h
	defb 0c6h,060h,0c7h,050h
	defb 0fbh,00ah                 ; repeat
	defb 0f5h                      ; mark
	defb 027h,000h,026h,090h,027h,020h,026h,0d0h
	defb 026h,060h,027h,050h
	defb 0fbh,006h                 ; repeat
	defb 0ffh                      ; end
; 83E7h. Song 33h, PSG C stream.
song_33_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 036h,060h,037h,030h,037h,080h,036h,0d0h
	defb 037h,050h,038h,040h
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 016h,060h,017h,030h,017h,080h,016h,0d0h
	defb 017h,050h,018h,040h
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; 840Ah. Song 33h, SCC 1 stream.
song_33_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,023h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 065h,060h,066h,030h,066h,080h,065h,0d0h
	defb 066h,050h,067h,040h
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 005h,060h,005h,030h,006h,080h,005h,0d0h
	defb 006h,050h,007h,040h
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; 842Fh. Song 34h, PSG C stream.
song_34_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,002h                 ; drum_fmt
	defb 040h,00bh,050h,00ah,060h,00bh,050h,00ah
	defb 050h,00bh,040h,00ah,040h,00bh,030h,00ah
	defb 030h,00bh,020h,00ah,020h,00bh,010h,00ah
	defb 010h,00bh
	defb 0f5h                      ; mark
	defb 000h,00ah,000h,00bh
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; 8455h. Song 34h, SCC 1 stream.
song_34_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 072h,000h,082h,018h,092h,000h,072h,018h
	defb 062h,000h,052h,018h,042h,000h,042h,018h
	defb 022h,000h,022h,018h,012h,000h,012h,018h
	defb 0f5h                      ; mark
	defb 002h,000h,002h,018h
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; 847Bh. Song 35h, PSG C stream.
song_35_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 020h
	defb 0f5h                      ; mark
	defb 0e2h,001h                 ; drum_fmt
	defb 050h,032h,060h,040h,070h,050h,000h,020h
	defb 000h,040h,000h,050h,030h,040h,040h,038h
	defb 050h,030h
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,020h,000h,040h,000h,050h,000h,040h
	defb 010h,038h,020h,030h
	defb 0e0h                      ; drum_fmt
	defb 050h
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; 84A9h. Song 35h, SCC 1 stream.
song_35_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,004h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0a4h,049h,0a4h,030h
	defb 0fbh,02ah                 ; repeat
	defb 0f5h                      ; mark
	defb 044h,049h,044h,030h
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 024h,049h,024h,030h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 004h,049h,004h,030h
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; 84CCh. Song 36h, PSG C stream.
song_36_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,002h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 080h,019h
	defb 0e4h,010h                 ; noise_period
	defb 060h,01ch
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 040h,019h
	defb 0e4h,010h                 ; noise_period
	defb 020h,01ch
	defb 0fbh,006h                 ; repeat
	defb 0ffh                      ; end
; 84E7h. Song 36h, SCC 1 stream.
song_36_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 084h,020h,073h,023h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 014h,020h,003h,020h
	defb 0fbh,006h                 ; repeat
	defb 0ffh                      ; end
; 84FCh. Song 37h, PSG C stream.
song_37_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,002h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 060h,019h
	defb 0e4h,010h                 ; noise_period
	defb 040h,01ch
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,00eh                 ; noise_period
	defb 010h,019h
	defb 0e4h,010h                 ; noise_period
	defb 000h,01ch
	defb 0fbh,008h                 ; repeat
	defb 0ffh                      ; end
; 8517h. Song 37h, SCC 1 stream.
song_37_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 054h,020h,023h,023h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 014h,020h,003h,023h
	defb 0fbh,008h                 ; repeat
	defb 0ffh                      ; end
; 852Ch. Song 38h, PSG C stream.
song_38_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 001h
	defb 0e2h,001h                 ; drum_fmt
	defb 022h,0a0h,022h,090h,022h,080h,022h,070h
	defb 022h,060h,022h,050h,022h,040h,022h,030h
	defb 022h,020h,022h,010h,022h,000h,021h,0f0h
	defb 021h,0e0h,021h,0d0h,021h,0c0h,021h,0b0h
	defb 021h,0a0h
	defb 0e2h,002h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 021h,090h,021h,070h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,090h,001h,070h
	defb 0fbh,00ch                 ; repeat
	defb 0ffh                      ; end
; 8565h. Song 38h, SCC 1 stream.
song_38_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 062h,0a0h,062h,090h,062h,080h,062h,070h
	defb 062h,060h,062h,050h,062h,040h,062h,030h
	defb 062h,020h,062h,010h,062h,000h,061h,0f0h
	defb 061h,0e0h,061h,0d0h,061h,0c0h,061h,0b0h
	defb 061h,0a0h
	defb 0e2h,002h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 061h,090h,061h,070h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 021h,090h,021h,070h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,090h,001h,070h
	defb 0fbh,004h                 ; repeat
	defb 0ffh                      ; end
; 85A5h. Song 39h, PSG C stream.
song_39_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 080h,030h
	defb 0e4h,009h                 ; noise_period
	defb 050h,040h
	defb 0e4h,000h                 ; noise_period
	defb 055h,000h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,002h                 ; noise_period
	defb 080h,010h
	defb 0e4h,008h                 ; noise_period
	defb 080h,013h
	defb 0e4h,018h                 ; noise_period
	defb 070h,012h
	defb 0e4h,000h                 ; noise_period
	defb 080h,011h
	defb 0e4h,003h                 ; noise_period
	defb 080h,011h,080h,012h
	defb 0e4h,002h                 ; noise_period
	defb 020h,010h
	defb 0e4h,008h                 ; noise_period
	defb 020h,013h
	defb 0e4h,018h                 ; noise_period
	defb 010h,012h
	defb 0e4h,000h                 ; noise_period
	defb 030h,011h
	defb 0e4h,003h                 ; noise_period
	defb 030h,011h,030h,012h
	defb 0ffh                      ; end
; 85E4h. Song 39h, SCC 1 stream.
song_39_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,026h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 076h,030h,053h,060h,024h,090h,005h,000h
	defb 0f8h,00bh                 ; wave
	defb 001h,000h,000h,0e8h,010h,0c8h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0f8h,01dh                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 002h,000h,001h,0d0h,001h,090h
	defb 0ffh                      ; end
; 8607h. Song 3Ah, PSG C stream.
song_3a_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0a1h,090h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 00ah
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01eh                 ; noise_period
	defb 080h,046h
	defb 0e4h,01ah                 ; noise_period
	defb 070h,030h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 007h
	defb 0e4h,01dh                 ; noise_period
	defb 006h
	defb 0e4h,018h                 ; noise_period
	defb 005h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,012h                 ; noise_period
	defb 004h
	defb 0e4h,01fh                 ; noise_period
	defb 003h
	defb 0e4h,01dh                 ; noise_period
	defb 003h
	defb 0e4h,018h                 ; noise_period
	defb 003h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,012h                 ; noise_period
	defb 002h
	defb 0e4h,010h                 ; noise_period
	defb 002h
	defb 0e4h,00eh                 ; noise_period
	defb 002h
	defb 0e4h,00ch                 ; noise_period
	defb 002h
	defb 0e4h,00ah                 ; noise_period
	defb 002h
	defb 0e4h,008h                 ; noise_period
	defb 002h
	defb 0e4h,006h                 ; noise_period
	defb 002h
	defb 0e4h,004h                 ; noise_period
	defb 002h
	defb 0e4h,002h                 ; noise_period
	defb 002h
	defb 0e4h,000h                 ; noise_period
	defb 002h
	defb 0ffh                      ; end
; 8656h. Song 3Ah, SCC 1 stream.
song_3a_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,023h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,036h,094h,000h,085h,000h,067h,000h
	defb 0f8h,009h                 ; wave
	defb 0c4h,000h,0a3h,060h,081h,0a0h,061h,060h
	defb 051h,020h,040h,0f0h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,023h                 ; wave
	defb 002h,036h,004h,000h,005h,000h,007h,000h
	defb 0f8h,009h                 ; wave
	defb 004h,000h,003h,060h,001h,0a0h,001h,060h
	defb 001h,020h,000h,0f0h
	defb 0ffh                      ; end
; 868Fh. Song 3Bh, PSG C stream.
song_3b_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 022h,000h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 007h
	defb 0e4h,002h                 ; noise_period
	defb 006h
	defb 0e4h,001h                 ; noise_period
	defb 007h
	defb 0e4h,000h                 ; noise_period
	defb 005h
	defb 0e4h,003h                 ; noise_period
	defb 003h
	defb 0e4h,002h                 ; noise_period
	defb 004h
	defb 0e4h,001h                 ; noise_period
	defb 003h
	defb 0e4h,002h                 ; noise_period
	defb 003h
	defb 0e4h,001h                 ; noise_period
	defb 004h
	defb 0e4h,000h                 ; noise_period
	defb 002h
	defb 0e4h,003h                 ; noise_period
	defb 002h
	defb 0e4h,002h                 ; noise_period
	defb 002h
	defb 0e4h,001h                 ; noise_period
	defb 002h
	defb 0e4h,000h                 ; noise_period
	defb 002h
	defb 0e4h,002h                 ; noise_period
	defb 001h
	defb 0e4h,001h                 ; noise_period
	defb 002h
	defb 0e4h,000h                 ; noise_period
	defb 000h
	defb 0e4h,003h                 ; noise_period
	defb 000h
	defb 0e4h,002h                 ; noise_period
	defb 000h
	defb 0e4h,001h                 ; noise_period
	defb 000h
	defb 0e4h,000h                 ; noise_period
	defb 000h
	defb 0ffh                      ; end
; 86D7h. Song 3Bh, SCC 1 stream.
song_3b_scc_1:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,005h                 ; wave
	defb 013h,00ah
	defb 0f8h,01ah                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,00bh,000h,00ah,000h,009h,000h,00ah
	defb 000h,00dh,000h,00ch,000h,00bh
	defb 0ffh                      ; end
; 86F2h. Song 3Ch, PSG C stream.
song_3c_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0e5h,009h,000h,002h       ; hw_env
	defb 091h,080h
	defb 0e8h                      ; hw_env_off
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 006h
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 002h
	defb 0ffh                      ; end
; 8708h. Song 3Ch, SCC 1 stream.
song_3c_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a5h,006h
	defb 0f8h,005h                 ; wave
	defb 070h,020h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,009h                 ; wave
	defb 005h,006h
	defb 0f8h,005h                 ; wave
	defb 000h,020h
	defb 0ffh                      ; end
; 8721h. Song 3Dh, PSG C stream.
song_3d_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0e5h,009h,000h,002h       ; hw_env
	defb 091h,080h
	defb 0e8h                      ; hw_env_off
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 006h
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 002h
	defb 0ffh                      ; end
; 8737h. Song 3Dh, SCC 1 stream.
song_3d_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a5h,006h
	defb 0f8h,005h                 ; wave
	defb 070h,080h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,009h                 ; wave
	defb 005h,006h
	defb 0f8h,005h                 ; wave
	defb 000h,080h
	defb 0ffh                      ; end
; 8750h. Song 3Eh, PSG C stream.
song_3e_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0e5h,009h,000h,004h       ; hw_env
	defb 091h,080h
	defb 0e8h                      ; hw_env_off
	defb 010h,0d0h,020h,080h,020h,070h,010h,060h
	defb 010h,050h,001h,000h,000h,080h,000h,070h
	defb 000h,060h,000h,050h
	defb 0ffh                      ; end
; 8770h. Song 3Eh, SCC 1 stream.
song_3e_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,000h,050h,080h,040h,070h,030h,060h
	defb 020h,050h
	defb 0f8h,015h                 ; wave
	defb 001h,000h,000h,080h,000h,070h,000h,060h
	defb 000h,050h
	defb 0ffh                      ; end
; 878Dh. Song 3Fh, PSG C stream.
song_3f_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,002h                 ; drum_fmt
	defb 090h,02ch,060h,02ch,050h,02ch,040h,02ch
	defb 030h,02ch,050h,02ch,030h,02ch,020h,02ch
	defb 010h,02ch,010h,02ch
	defb 0ffh                      ; end
; 87A6h. Song 3Fh, SCC 1 stream.
song_3f_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,012h                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 0b0h,02ch,050h,02ch,040h,02ch,030h,02ch
	defb 020h,02ch,010h,02ch,010h,02ch,010h,02ch
	defb 000h,02ch,000h,02ch
	defb 0ffh                      ; end
; 87C1h. Song 40h, PSG C stream.
song_40_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 001h
	defb 0e2h,001h                 ; drum_fmt
	defb 051h,0feh,050h,0feh,060h,0edh,060h,0b0h
	defb 050h,090h,032h,010h,031h,090h,031h,050h
	defb 031h,020h,030h,0e0h,030h,0a0h,021h,0feh
	defb 020h,0feh,020h,0edh,020h,0b0h,020h,090h
	defb 012h,010h,011h,090h,011h,050h,011h,020h
	defb 010h,0e0h,010h,0a0h,001h,0feh,000h,0feh
	defb 000h,0edh,000h,0b0h,000h,090h,002h,010h
	defb 001h,090h,001h,050h,001h,020h,000h,0e0h
	defb 000h,0a0h
	defb 0ffh                      ; end
; 880Ah. Song 40h, SCC 1 stream.
song_40_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,0feh,0c0h,0feh,0c0h,0edh,0c0h,0b0h
	defb 0c0h,090h
	defb 0f8h,03fh                 ; wave
	defb 062h,010h,061h,090h,061h,050h,061h,020h
	defb 060h,0e0h,060h,0a0h
	defb 0f8h,047h                 ; wave
	defb 021h,0feh,020h,0feh,020h,0edh,020h,0b0h
	defb 020h,090h
	defb 0f8h,03fh                 ; wave
	defb 002h,010h,001h,090h,001h,050h,001h,020h
	defb 000h,0e0h,000h,0a0h
	defb 0f8h,047h                 ; wave
	defb 001h,0feh,000h,0feh,000h,0edh,000h,0b0h
	defb 000h,090h,002h,010h,001h,090h,001h,050h
	defb 001h,020h,000h,0e0h,000h,0a0h
	defb 0ffh                      ; end
; 885Bh. Song 41h, PSG C stream.
song_41_psg_c:
	defb 0feh,002h                 ; mode
; 885Dh. Loop or jump target in song 41h.
song_41_loop_1:
	defb 0e2h,004h                 ; drum_fmt
	defb 020h,03dh
	defb 0e2h,007h                 ; drum_fmt
	defb 010h,03dh
	defb 0fdh                      ; jump
	defw song_41_loop_1
; 8868h. Song 41h, SCC 1 stream.
song_41_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
; 886Ch. Loop or jump target in song 41h.
song_41_loop_2:
	defb 0e2h,004h                 ; drum_fmt
	defb 0c3h,05eh
	defb 0e2h,001h                 ; drum_fmt
	defb 0c3h,070h,0c3h,068h,0c3h,060h,0c3h,058h
	defb 0c3h,050h,0c3h,048h,0c3h,050h
	defb 0fdh                      ; jump
	defw song_41_loop_2
; 8883h. Song 42h, PSG C stream.
song_42_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,005h                 ; drum_fmt
	defb 060h,080h,081h,000h,080h,0c0h,060h,080h
	defb 061h,000h,060h,0c0h,050h,080h,051h,000h
	defb 050h,0c0h,040h,080h,041h,000h,040h,0c0h
	defb 020h,080h,021h,000h,020h,0c0h,010h,080h
	defb 011h,000h,010h,0c0h,010h,080h
	defb 0ffh                      ; end
; 88B0h. Song 42h, SCC 1 stream.
song_42_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,042h                 ; wave
	defb 0e2h,005h                 ; drum_fmt
	defb 060h,080h,0c1h,000h,0c0h,0c0h,090h,080h
	defb 091h,000h,090h,0c0h,060h,080h,061h,000h
	defb 060h,0c0h,040h,080h,041h,000h,040h,0c0h
	defb 020h,080h,021h,000h,020h,0c0h,000h,080h
	defb 001h,000h,000h,0c0h,000h,080h
	defb 0ffh                      ; end
; 88DDh. Song 43h, PSG C stream.
song_43_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 090h,0a0h,071h,020h,072h,06ch,074h,015h
	defb 075h,04ch,008h,000h,009h,000h,00ah,000h
	defb 0e2h,001h                 ; drum_fmt
	defb 076h,000h,077h,000h,078h,000h,079h,000h
	defb 060h,0e0h,061h,000h,061h,080h,062h,000h
	defb 063h,000h,064h,000h,065h,000h,066h,000h
	defb 067h,000h,068h,000h,069h,000h,030h,0e0h
	defb 031h,000h,031h,080h,032h,000h,033h,000h
	defb 034h,000h,035h,000h,036h,000h,037h,000h
	defb 0ffh                      ; end
; 8926h. Song 43h, SCC 1 stream.
song_43_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,026h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a0h,090h,0a1h,020h,0a2h,05ch,0a4h,005h
	defb 0a5h,03ch,008h,000h
	defb 0f8h,02ah                 ; wave
	defb 085h,000h,086h,000h,087h,000h,088h,000h
	defb 0f8h,025h                 ; wave
	defb 0a0h,0b0h,0a0h,0e0h,0a1h,040h,0a1h,0e0h
	defb 0a2h,0e0h,0a3h,0e0h,0a3h,030h,0a5h,0e0h
	defb 0a6h,0e0h,0a7h,0e0h,0a8h,0e0h,000h,0b0h
	defb 000h,0e0h,001h,040h,001h,0e0h,002h,0e0h
	defb 003h,0e0h,003h,030h,005h,0e0h,006h,0e0h
	defb 007h,0e0h,008h,0e0h
	defb 0ffh                      ; end
; 8971h. Song 44h, PSG C stream.
song_44_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 080h,0e0h,081h,030h,081h,090h,082h,000h
	defb 084h,000h,086h,000h,085h,000h,084h,000h
	defb 082h,000h,081h,090h,081h,030h,080h,0e0h
	defb 080h,0a0h,041h,090h,041h,030h,040h,0e0h
	defb 040h,0a0h,041h,090h,041h,030h,040h,0e0h
	defb 040h,0a0h,021h,090h,021h,030h,020h,0e0h
	defb 020h,0a0h,021h,090h,021h,030h,020h,0e0h
	defb 020h,0a0h,021h,090h,021h,030h,020h,0e0h
	defb 020h,0a0h,011h,090h,011h,030h,010h,0e0h
	defb 010h,0a0h,011h,090h,011h,030h,010h,0e0h
	defb 010h,0a0h,011h,090h,011h,030h
	defb 0ffh                      ; end
; 89CEh. Song 44h, SCC 1 stream.
song_44_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,042h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c0h,0e0h,0c1h,030h,0c1h,090h,0c2h,000h
	defb 0c4h,000h
	defb 0f8h,04eh                 ; wave
	defb 0c6h,000h,0c5h,000h,0c4h,000h,0c2h,000h
	defb 0c1h,090h,0c1h,030h,0c0h,0e0h,0c0h,0a0h
	defb 061h,090h,061h,030h,060h,0e0h,060h,0a0h
	defb 061h,090h,061h,030h,060h,0e0h,060h,0a0h
	defb 031h,090h,031h,030h,030h,0e0h,030h,0a0h
	defb 031h,090h,031h,030h,030h,0e0h,030h,0a0h
	defb 031h,090h,031h,030h,030h,0e0h,030h,0a0h
	defb 001h,090h,001h,030h,000h,0e0h,000h,0a0h
	defb 001h,090h,001h,030h,000h,0e0h,000h,0a0h
	defb 001h,090h,001h,030h,000h,0e0h,000h,0a0h
	defb 0ffh                      ; end
; 8A31h. Song 45h, PSG C stream.
song_45_psg_c:
	defb 0f9h                      ; call
	defw song_45_phrase_1
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 011h,017h,011h,00fh
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 011h,017h,011h,00fh
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 011h,017h,011h,00fh
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,017h,001h,00fh
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,017h,001h,00fh
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,017h,001h,00fh
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,017h,001h,00fh
	defb 0fbh,002h                 ; repeat
	defb 0ffh                      ; end
; 8A6Ch. Song 45h, SCC 1 stream.
song_45_scc_1:
	defb 0f9h                      ; call
	defw song_45_phrase_2
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 061h,018h,061h,010h
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 071h,018h,071h,010h
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 081h,018h,081h,010h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 061h,018h,061h,010h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 041h,018h,041h,010h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 011h,018h,011h,010h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 001h,018h,001h,010h
	defb 0fbh,003h                 ; repeat
	defb 001h,018h
	defb 0ffh                      ; end
; 8AA9h. Song 46h, PSG C stream.
song_46_psg_c:
	defb 0f9h                      ; call
	defw song_45_phrase_1
	defb 0ffh                      ; end
; 8AADh. Song 46h, SCC 1 stream.
song_46_scc_1:
	defb 0f9h                      ; call
	defw song_45_phrase_2
	defb 0ffh                      ; end
; 8AB1h. Phrase called (F9h) by song 45h and 1 other song(s). Ends with FAh (return).
song_45_phrase_1:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 001h,009h
	defb 0e2h,001h                 ; drum_fmt
	defb 090h,020h,050h,00ah,090h,00bh,090h,00ch
	defb 090h,00dh,080h,00eh
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 009h
	defb 0e2h,001h                 ; drum_fmt
	defb 080h,021h,060h,008h,050h,009h,040h,00ah
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 001h,004h
	defb 0e2h,001h                 ; drum_fmt
	defb 040h,020h,030h,020h,040h,00bh,040h,00ch
	defb 040h,00dh,040h,00eh
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 004h
	defb 0e2h,001h                 ; drum_fmt
	defb 030h,021h,020h,008h,020h,009h,010h,00ah
	defb 0fah                      ; return
; 8AF4h. Phrase called (F9h) by song 45h and 1 other song(s). Ends with FAh (return).
song_45_phrase_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,042h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,050h,071h,000h
	defb 0f8h,025h                 ; wave
	defb 0b0h,012h,0a0h,011h,0a0h,010h,0a0h,00fh
	defb 080h,00eh
	defb 0f8h,042h                 ; wave
	defb 0c1h,000h
	defb 0f8h,025h                 ; wave
	defb 090h,012h,080h,011h,070h,010h,060h,00fh
	defb 050h,00eh
	defb 0f8h,042h                 ; wave
	defb 001h,050h,001h,000h
	defb 0f8h,025h                 ; wave
	defb 000h,012h,000h,011h,000h,010h,000h,00fh
	defb 000h,00eh
	defb 0f8h,042h                 ; wave
	defb 001h,000h
	defb 0f8h,025h                 ; wave
	defb 000h,012h,000h,011h,000h,010h,000h,00fh
	defb 000h,00eh
	defb 0fah                      ; return
; 8B3Dh. Song 47h, PSG C stream.
song_47_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0b2h,030h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 008h
	defb 0e2h,001h                 ; drum_fmt
	defb 071h,050h,071h,060h,071h,0f0h,071h,0e0h
	defb 072h,040h,072h,080h,072h,0e0h,073h,070h
	defb 074h,000h,004h,000h,021h,0f0h,022h,050h
	defb 022h,0a0h,023h,000h,023h,080h,024h,000h
	defb 025h,000h,006h,000h,007h,000h,001h,0f0h
	defb 002h,050h,002h,0a0h,003h,000h,003h,080h
	defb 0ffh                      ; end
; 8B7Bh. Song 47h, SCC 1 stream.
song_47_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,020h
	defb 0f8h,009h                 ; wave
	defb 0c1h,050h,0c1h,060h,0c1h,0f0h,0c1h,0e0h
	defb 0c2h,040h,0c2h,080h,0c2h,0e0h,0c3h,070h
	defb 0c4h,000h,004h,000h,031h,0f0h,032h,050h
	defb 032h,0a0h,033h,000h,033h,080h,034h,000h
	defb 035h,000h,006h,000h,007h,000h,001h,0f0h
	defb 002h,050h,002h,0a0h,003h,000h,003h,080h
	defb 004h,000h
	defb 0ffh                      ; end
; 8BB8h. Song 48h, PSG C stream.
song_48_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 090h,013h,083h,040h
	defb 0e2h,001h                 ; drum_fmt
	defb 083h,000h,084h,000h,085h,000h,086h,000h
	defb 087h,000h,088h,000h,089h,000h,065h,000h
	defb 066h,000h,067h,000h,030h,066h,020h,058h
	defb 020h,062h,020h,05eh,040h,05ch,040h,05ah
	defb 040h,059h,040h,058h,040h,057h,040h,056h
	defb 040h,055h,040h,054h,040h,053h,040h,052h
	defb 040h,051h,040h,050h,040h,04fh,040h,04eh
	defb 040h,04dh,020h,058h,020h,062h,020h,05eh
	defb 020h,05ch,020h,05ah,020h,059h,020h,058h
	defb 020h,057h,020h,056h,020h,055h,020h,054h
	defb 020h,053h,020h,052h,020h,051h,020h,050h
	defb 020h,04fh,020h,04eh,020h,04dh,000h,058h
	defb 000h,062h,000h,05eh,000h,05ch,000h,05ah
	defb 000h,059h,000h,058h,000h,057h,000h,056h
	defb 000h,055h,000h,054h,000h,053h,000h,052h
	defb 000h,051h,000h,050h
	defb 0ffh                      ; end
; 8C41h. Song 48h, SCC 1 stream.
song_48_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,038h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,013h
	defb 0f8h,028h                 ; wave
	defb 0c2h,071h,0c3h,091h,0c4h,090h,0c8h,050h
	defb 0f8h,038h                 ; wave
	defb 0c4h,000h,0c3h,000h,0c2h,000h,0c1h,080h
	defb 0f8h,025h                 ; wave
	defb 0a0h,066h,090h,058h,080h,062h,070h,05eh
	defb 060h,05ch,060h,05ah,060h,059h,060h,058h
	defb 060h,057h,060h,056h,060h,055h,060h,054h
	defb 060h,053h,060h,052h,060h,051h,060h,050h
	defb 070h,04fh,070h,04eh,070h,04dh,020h,058h
	defb 020h,062h,020h,05eh,020h,05ch,020h,05ah
	defb 020h,059h,020h,058h,020h,057h,020h,056h
	defb 020h,055h,020h,054h,020h,053h,020h,052h
	defb 020h,051h,020h,050h,020h,04fh,020h,04eh
	defb 020h,04dh,000h,058h,000h,062h,000h,05eh
	defb 000h,05ch,000h,05ah,000h,059h,000h,058h
	defb 000h,057h,000h,056h,000h,055h,000h,054h
	defb 000h,053h,000h,052h,000h,051h,000h,050h
	defb 000h,04fh,000h,04eh,000h,04dh
	defb 0ffh                      ; end
; 8CCEh. Song 49h, PSG C stream.
song_49_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 010h,020h,020h,01fh,030h,01eh,040h,01dh
	defb 050h,01ch,060h,01bh,070h,01ah,080h,019h
	defb 090h,018h,080h,017h,070h,016h,060h,015h
	defb 030h,020h,030h,01fh,030h,01eh,030h,01dh
	defb 030h,01ch,030h,01bh,030h,01ah,030h,019h
	defb 030h,018h,030h,017h,010h,020h,010h,01fh
	defb 010h,01eh,010h,01dh,010h,01ch,010h,01bh
	defb 010h,01ah,010h,019h,010h,018h,010h,017h
	defb 0ffh                      ; end
; 8D15h. Song 49h, SCC 1 stream.
song_49_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,01ah                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 040h,020h,050h,01fh,060h,01eh,070h,01dh
	defb 080h,01ch,090h,01bh,0a0h,01ah,0b0h,019h
	defb 0c0h,018h,0c0h,017h,0c0h,016h,0c0h,015h
	defb 010h,020h,010h,01fh,010h,01eh,010h,01dh
	defb 010h,01ch,010h,01bh,010h,01ah,010h,019h
	defb 010h,018h,010h,017h,000h,020h,000h,01fh
	defb 000h,01eh,000h,01dh,000h,01ch,000h,01bh
	defb 000h,01ah,000h,019h,000h,018h,000h,017h
	defb 0ffh                      ; end
; 8D5Ch. Song 4Ah, PSG C stream.
song_4a_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 022h,010h,032h,050h,043h,030h,052h,0f0h
	defb 052h,050h,052h,010h,052h,040h,052h,090h
	defb 053h,023h,053h,080h,053h,010h,052h,0a0h
	defb 0f5h                      ; mark
	defb 042h,070h,042h,040h,042h,010h,041h,0f0h
	defb 041h,0a0h,042h,020h,042h,050h,042h,080h
	defb 042h,0a0h,042h,0c0h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 052h,070h,052h,040h,052h,010h,051h,0f0h
	defb 051h,0a0h,052h,020h,052h,050h,052h,080h
	defb 052h,0a0h,052h,0c0h
	defb 0fbh,014h                 ; repeat
	defb 0f5h                      ; mark
	defb 022h,070h,022h,040h,022h,010h,021h,0f0h
	defb 021h,0a0h,022h,020h,022h,050h,022h,080h
	defb 022h,0a0h,022h,0c0h
	defb 0fbh,002h                 ; repeat
	defb 0ffh                      ; end
; 8DBEh. Song 4Ah, SCC 1 stream.
song_4a_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,048h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 063h,010h,073h,050h,084h,030h,093h,0f0h
	defb 0a3h,050h,0b3h,010h,0c3h,040h,0c3h,090h
	defb 0c4h,023h,0c4h,080h,0c4h,010h,0c3h,0a0h
	defb 0f5h                      ; mark
	defb 063h,070h,063h,040h,063h,010h,062h,0f0h
	defb 062h,0a0h,063h,020h,063h,050h,063h,080h
	defb 063h,0a0h,063h,0c0h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 073h,070h,073h,040h,073h,010h,072h,0f0h
	defb 072h,0a0h,073h,020h,073h,050h,073h,080h
	defb 083h,0a0h,073h,0c0h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 083h,070h,073h,040h,073h,010h,082h,0f0h
	defb 082h,0a0h,083h,020h,083h,050h,083h,080h
	defb 083h,0a0h,083h,0c0h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 093h,070h,093h,040h,093h,010h,092h,0f0h
	defb 092h,0a0h,093h,020h,093h,050h,093h,080h
	defb 093h,0a0h,093h,0c0h
	defb 0fbh,008h                 ; repeat
	defb 0f5h                      ; mark
	defb 0a3h,070h,0a3h,040h,0a3h,010h,0a2h,0f0h
	defb 0a2h,0a0h,0a3h,020h,0a3h,050h,0a3h,080h
	defb 0a3h,0a0h,0a3h,0c0h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 003h,070h,003h,040h,003h,010h,002h,0f0h
	defb 002h,0a0h,003h,020h,003h,050h,003h,080h
	defb 003h,0a0h,003h,0c0h
	defb 0fbh,002h                 ; repeat
	defb 0ffh                      ; end
; 8E67h. Song 4Bh, PSG C stream.
song_4b_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 022h,010h,032h,050h,043h,030h,052h,0f0h
	defb 052h,050h,052h,010h,052h,040h,052h,090h
	defb 053h,023h,053h,080h,053h,010h,052h,0a0h
	defb 0f5h                      ; mark
	defb 042h,070h,042h,040h,042h,010h,041h,0f0h
	defb 041h,0a0h,042h,020h,042h,050h,042h,080h
	defb 042h,0a0h,042h,0c0h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 022h,070h,022h,040h,022h,010h,021h,0f0h
	defb 021h,0a0h,022h,020h,022h,050h,022h,080h
	defb 022h,0a0h,022h,0c0h
	defb 0fbh,002h                 ; repeat
	defb 0ffh                      ; end
; 8EB2h. Song 4Bh, SCC 1 stream.
song_4b_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,048h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a3h,010h,0b3h,050h,0c4h,030h,0c3h,0f0h
	defb 0c3h,050h,0c3h,010h,0c3h,040h,0c3h,090h
	defb 0c4h,023h,0c4h,080h,0c4h,010h,0c3h,0a0h
	defb 0f5h                      ; mark
	defb 0c3h,070h,0c3h,040h,0c3h,010h,0c2h,0f0h
	defb 0c2h,0a0h,0c3h,020h,0c3h,050h,0c3h,080h
	defb 0c3h,0a0h,0c3h,0c0h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 023h,070h,023h,040h,023h,010h,022h,0f0h
	defb 022h,0a0h,023h,020h,023h,050h,023h,080h
	defb 023h,0a0h,023h,0c0h
	defb 0fbh,002h                 ; repeat
	defb 0ffh                      ; end
; 8EFFh. Song 4Ch, PSG C stream.
song_4c_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 091h,090h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 008h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01eh                 ; noise_period
	defb 060h,046h
	defb 0e4h,01ah                 ; noise_period
	defb 050h,030h
	defb 0e1h,005h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 005h
	defb 0e4h,01dh                 ; noise_period
	defb 004h
	defb 0e4h,018h                 ; noise_period
	defb 003h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,012h                 ; noise_period
	defb 002h
	defb 0e4h,01fh                 ; noise_period
	defb 001h
	defb 0e4h,01dh                 ; noise_period
	defb 001h
	defb 0e4h,018h                 ; noise_period
	defb 001h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,012h                 ; noise_period
	defb 001h
	defb 0e4h,010h                 ; noise_period
	defb 001h
	defb 0e4h,00eh                 ; noise_period
	defb 000h
	defb 0e4h,00ch                 ; noise_period
	defb 000h
	defb 0e4h,00ah                 ; noise_period
	defb 000h
	defb 0ffh                      ; end
; 8F3Fh. Song 4Ch, SCC 1 stream.
song_4c_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,043h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,036h,0c2h,000h,0c3h,000h,0c4h,000h
	defb 0c3h,000h,0c2h,060h,0c1h,0a0h,0c1h,060h
	defb 0c1h,020h,0c0h,0f0h,0c0h,0d0h,021h,036h
	defb 022h,000h,023h,000h,024h,000h,023h,000h
	defb 022h,060h,021h,0a0h,021h,060h,021h,020h
	defb 020h,0f0h,020h,0d0h,001h,036h,002h,000h
	defb 003h,000h,004h,000h,003h,000h,002h,060h
	defb 001h,0a0h,001h,060h,001h,020h,000h,0f0h
	defb 000h,0d0h
	defb 0ffh                      ; end
; 8F88h. Song 4Dh, PSG C stream.
song_4d_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 020h,070h,030h,066h,030h,060h,030h,058h
	defb 030h,053h
	defb 0fbh,004h                 ; repeat
	defb 000h,070h,000h,066h,000h,060h,000h,058h
	defb 000h,053h,000h,070h,000h,066h,000h,060h
	defb 0ffh                      ; end
; 8FACh. Song 4Dh, SCC 1 stream.
song_4d_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 070h,070h,080h,066h,090h,060h,090h,058h
	defb 090h,053h
	defb 0fbh,004h                 ; repeat
	defb 040h,070h,030h,066h,020h,060h,010h,058h
	defb 000h,053h,000h,070h,000h,066h,000h,060h
	defb 000h,058h,000h,053h
	defb 0ffh                      ; end
; 8FD4h. Song 4Eh, PSG C stream.
song_4e_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 090h,013h,082h,040h
	defb 0e2h,001h                 ; drum_fmt
	defb 082h,000h,083h,000h,084h,000h,085h,000h
	defb 086h,000h,087h,000h,088h,000h,064h,000h
	defb 065h,000h,064h,000h,030h,056h,020h,048h
	defb 020h,052h,020h,04eh,040h,04ch,040h,04ah
	defb 040h,049h,040h,048h,040h,047h,040h,046h
	defb 040h,045h,040h,044h,040h,043h,040h,042h
	defb 040h,041h,040h,040h,040h,03fh,040h,03eh
	defb 040h,03dh,020h,048h,020h,052h,020h,04eh
	defb 020h,04ch,020h,04ah,020h,049h,020h,048h
	defb 020h,047h,020h,046h,020h,045h,020h,044h
	defb 020h,043h,020h,042h,020h,041h,020h,040h
	defb 020h,03fh,020h,03eh,020h,03dh,000h,048h
	defb 000h,052h,000h,04eh,000h,04ch,000h,04ah
	defb 000h,049h,000h,048h,000h,047h,000h,046h
	defb 000h,045h,000h,044h,000h,043h,000h,042h
	defb 000h,041h,000h,040h
	defb 0ffh                      ; end
; 905Dh. Song 4Eh, SCC 1 stream.
song_4e_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,03eh                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,003h
	defb 0f8h,028h                 ; wave
	defb 0c1h,071h,0c2h,091h,0c3h,090h,0c4h,050h
	defb 0f8h,03eh                 ; wave
	defb 0c3h,000h,0c4h,000h,0c2h,000h,0c1h,080h
	defb 0f8h,025h                 ; wave
	defb 0a0h,056h,090h,048h,080h,052h,070h,04eh
	defb 060h,04ch,060h,04ah,060h,049h,060h,048h
	defb 060h,047h,060h,046h,060h,045h,060h,044h
	defb 060h,043h,060h,042h,060h,041h,060h,040h
	defb 070h,03fh,070h,03eh,070h,03dh,020h,048h
	defb 020h,052h,020h,04eh,020h,04ch,020h,04ah
	defb 020h,049h,020h,048h,020h,047h,020h,046h
	defb 020h,045h,020h,044h,020h,043h,020h,042h
	defb 020h,041h,020h,040h,020h,03fh,020h,03eh
	defb 020h,03dh,000h,048h,000h,052h,000h,04eh
	defb 000h,04ch,000h,04ah,000h,049h,000h,048h
	defb 000h,047h,000h,046h,000h,045h,000h,044h
	defb 000h,043h,000h,042h,000h,041h,000h,040h
	defb 000h,03fh,000h,03eh,000h,03dh
	defb 0ffh                      ; end
; 90EAh. Song 4Fh, PSG C stream.
song_4f_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 032h,033h,032h,013h,041h,0f3h,041h,0d3h
	defb 051h,0b3h,051h,093h,051h,073h,051h,053h
	defb 051h,043h,051h,03bh,051h,037h,051h,033h
	defb 0e2h,00bh                 ; drum_fmt
	defb 051h,037h
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,053h,001h,043h,001h,03bh,001h,037h
	defb 001h,033h
	defb 0e2h,00dh                 ; drum_fmt
	defb 001h,037h
	defb 0ffh                      ; end
; 911Dh. Song 4Fh, SCC 1 stream.
song_4f_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 092h,035h,0a2h,015h,0b1h,0f5h,0c1h,0d5h
	defb 0c1h,0b5h,0c1h,095h,0c1h,075h,0c1h,055h
	defb 0c1h,045h,0c1h,03dh,0c1h,039h,0c1h,035h
	defb 0e2h,00bh                 ; drum_fmt
	defb 0c1h,039h
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,055h,001h,045h,001h,03dh,001h,039h
	defb 001h,035h
	defb 0e2h,010h                 ; drum_fmt
	defb 001h,039h
	defb 0ffh                      ; end
; 9150h. Song 50h, PSG C stream.
song_50_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 003h
	defb 0e4h,002h                 ; noise_period
	defb 005h
	defb 0e4h,004h                 ; noise_period
	defb 007h
	defb 0e4h,006h                 ; noise_period
	defb 008h
	defb 0e4h,008h                 ; noise_period
	defb 009h
	defb 0e2h,003h                 ; drum_fmt
	defb 000h,008h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 000h
	defb 0e4h,002h                 ; noise_period
	defb 001h
	defb 0e4h,004h                 ; noise_period
	defb 001h
	defb 0e4h,006h                 ; noise_period
	defb 002h
	defb 0e4h,008h                 ; noise_period
	defb 002h
	defb 0ffh                      ; end
; 9179h. Song 50h, SCC 1 stream.
song_50_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,0a0h,0c1h,000h,0c0h,080h,0a0h,070h
	defb 080h,060h
	defb 0e2h,003h                 ; drum_fmt
	defb 000h,008h
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,0a0h,001h,000h,000h,080h,000h,070h
	defb 000h,060h
	defb 0ffh                      ; end
; 919Ah. Song 51h, PSG C stream.
song_51_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 006h,008h
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 003h
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 001h
	defb 0ffh                      ; end
; 91ADh. Song 51h, SCC 1 stream.
song_51_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a5h,006h
	defb 0f8h,005h                 ; wave
	defb 061h,060h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,009h                 ; wave
	defb 005h,006h
	defb 0f8h,005h                 ; wave
	defb 001h,060h
	defb 0ffh                      ; end
; 91C6h. Song 52h, PSG C stream.
song_52_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 004h,006h
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 002h
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 000h
	defb 0ffh                      ; end
; 91D9h. Song 52h, SCC 1 stream.
song_52_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 075h,006h
	defb 0f8h,005h                 ; wave
	defb 031h,060h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,009h                 ; wave
	defb 005h,006h
	defb 0f8h,005h                 ; wave
	defb 001h,060h
	defb 0ffh                      ; end
; 91F2h. Song 53h, PSG C stream.
song_53_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 064h,09ah,064h,030h,063h,070h,063h,020h
	defb 062h,0a0h,062h,050h,062h,010h,061h,0d0h
	defb 0f5h                      ; mark
	defb 064h,09ah,064h,030h,063h,070h,063h,020h
	defb 062h,0a0h,062h,050h,062h,010h,061h,0d0h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 034h,09ah,034h,030h,033h,070h,033h,020h
	defb 032h,0a0h,032h,050h,032h,010h,031h,0d0h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 014h,09ah,014h,030h,013h,070h,013h,020h
	defb 012h,0a0h,012h,050h,012h,010h,011h,0d0h
	defb 0fbh,002h                 ; repeat
	defb 0ffh                      ; end
; 9242h. Song 53h, SCC 1 stream.
song_53_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,00ch                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c4h,09ah,0c4h,030h,0c3h,070h,0c3h,020h
	defb 0c2h,0a0h,0c2h,050h,0c2h,010h,0c1h,0d0h
	defb 0f8h,009h                 ; wave
	defb 0f5h                      ; mark
	defb 0c4h,09ah,0c4h,030h,0c3h,070h,0c3h,020h
	defb 0c2h,0a0h,0c2h,050h,0c2h,010h,0c1h,0d0h
	defb 0f8h,00ch                 ; wave
	defb 0fbh,002h                 ; repeat
	defb 0f8h,009h                 ; wave
	defb 0f5h                      ; mark
	defb 084h,09ah,084h,030h,083h,070h,083h,020h
	defb 082h,0a0h,082h,050h,082h,010h,081h,0d0h
	defb 0f8h,00ch                 ; wave
	defb 0fbh,002h                 ; repeat
	defb 0f8h,009h                 ; wave
	defb 0f5h                      ; mark
	defb 024h,09ah,024h,030h,023h,070h,023h,020h
	defb 022h,0a0h,022h,050h,022h,010h,021h,0d0h
	defb 0f8h,00ch                 ; wave
	defb 0fbh,002h                 ; repeat
	defb 0ffh                      ; end
; 929Eh. Song 54h, PSG C stream.
song_54_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 0a0h,0f0h,0a2h,080h,0a3h,000h,0a4h,000h
	defb 042h,080h,034h,000h,0a1h,080h,0a2h,040h
	defb 0a3h,000h,0a4h,0e0h,0a5h,0c0h,0a6h,0a0h
	defb 0a2h,080h,0a3h,040h,0a4h,000h,0a5h,0e0h
	defb 0a6h,0c0h,0a7h,0a0h
	defb 0f5h                      ; mark
	defb 097h,000h,09ah,030h,093h,090h,092h,000h
	defb 091h,030h,096h,090h,093h,080h,09dh,000h
	defb 095h,030h,093h,000h,094h,000h,095h,000h
	defb 096h,000h
	defb 0fbh,002h                 ; repeat
	defb 097h,000h,098h,000h,099h,000h,093h,020h
	defb 096h,000h,067h,000h,06ah,030h,063h,090h
	defb 062h,000h,061h,030h,066h,090h,063h,080h
	defb 06dh,000h,065h,030h,068h,000h,069h,000h
	defb 063h,020h,066h,000h,046h,000h,049h,030h
	defb 041h,090h,041h,000h,042h,030h,045h,090h
	defb 042h,080h,04ch,000h,044h,030h,047h,000h
	defb 048h,000h,042h,020h,045h,000h,025h,000h
	defb 028h,030h,021h,090h,024h,000h,026h,030h
	defb 0ffh                      ; end
; 932Eh. Song 54h, SCC 1 stream.
song_54_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c0h,0f0h,0c2h,080h,0c3h,000h,0c4h,000h
	defb 002h,080h,024h,000h,0c1h,080h,0c2h,040h
	defb 0c3h,000h,0c4h,0e0h,0c5h,0c0h,0c6h,0a0h
	defb 0c2h,080h,0c3h,040h,0c4h,000h,0c5h,0e0h
	defb 0c6h,0c0h,0c7h,0a0h
	defb 0f5h                      ; mark
	defb 0f8h,064h                 ; wave
	defb 0c7h,000h,0cah,030h,0c3h,090h,0c2h,000h
	defb 0c1h,030h,0c6h,090h,0c3h,080h,0cdh,000h
	defb 0c5h,030h
	defb 0f8h,027h                 ; wave
	defb 0c3h,000h,0c4h,000h,0c5h,000h,0c6h,000h
	defb 0c7h,000h,0c8h,000h,0c9h,000h,0c3h,020h
	defb 0c6h,000h
	defb 0fbh,002h                 ; repeat
	defb 0f8h,064h                 ; wave
	defb 067h,000h,06ah,030h,063h,090h,062h,000h
	defb 061h,030h,066h,090h,063h,080h,06dh,000h
	defb 065h,030h
	defb 0f8h,027h                 ; wave
	defb 068h,000h,069h,000h,063h,020h,066h,000h
	defb 046h,000h,049h,030h,041h,090h,041h,000h
	defb 042h,030h,045h,090h,042h,080h,04ch,000h
	defb 044h,030h,047h,000h,048h,000h,042h,020h
	defb 045h,000h,025h,000h,028h,030h,021h,090h
	defb 024h,000h,026h,030h,024h,090h
	defb 0ffh                      ; end
; 93C8h. Song 55h, PSG C stream.
song_55_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,014h                 ; noise_period
	defb 090h,020h,050h,014h
	defb 0e2h,001h                 ; drum_fmt
	defb 093h,015h,092h,026h,083h,09fh,074h,01dh
	defb 072h,059h,076h,0bdh,077h,03dh,076h,0b6h
	defb 079h,09eh,075h,0e9h,07bh,0e9h,076h,0ceh
	defb 07ch,034h,07dh,0b6h,07eh,09eh,043h,09fh
	defb 044h,01dh,042h,059h,046h,0bdh,047h,03dh
	defb 046h,0b6h,049h,09eh,045h,0e9h,04bh,0e9h
	defb 046h,0ceh,04ch,034h
	defb 0ffh                      ; end
; 9409h. Song 55h, SCC 1 stream.
song_55_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c3h,015h,0c2h,026h,0b3h,09fh,0a4h,01dh
	defb 0a2h,059h,0a6h,0bdh,0a7h,03dh,0a6h,0b6h
	defb 0a9h,09eh,0a5h,0e9h,0abh,0e9h,0a6h,0ceh
	defb 0ach,034h,0adh,0b6h,0aeh,09eh,023h,09fh
	defb 024h,01dh,022h,059h,026h,0bdh,027h,03dh
	defb 026h,0b6h,029h,09eh,025h,0e9h,02bh,0e9h
	defb 026h,0ceh,02ch,034h,02dh,0b6h,02eh,09eh
	defb 0ffh                      ; end
; 9448h. Song 56h, PSG C stream.
song_56_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 001h,009h
	defb 0e2h,001h                 ; drum_fmt
	defb 090h,020h,050h,00ah,090h,00bh,090h,00ch
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 009h
	defb 0e2h,001h                 ; drum_fmt
	defb 080h,021h,060h,008h,050h,009h,040h,00ah
	defb 009h,0e1h,001h,001h,002h,0e2h,001h,020h
	defb 020h,010h,00ah,010h,00bh,010h,00ch,0e1h
	defb 001h,001h
	defb 0e2h,001h                 ; drum_fmt
	defb 010h,021h,000h,008h,000h,009h,000h,00ah
	defb 0ffh                      ; end
; 9484h. Song 56h, SCC 1 stream.
song_56_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,025h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c0h,012h,0b0h,011h,0a0h,010h,0a0h,00fh
	defb 080h,00eh
	defb 0f8h,002h                 ; wave
	defb 080h,020h
	defb 0f8h,025h                 ; wave
	defb 090h,012h,080h,011h,070h,010h,060h,00fh
	defb 050h,00eh
	defb 0f8h,025h                 ; wave
	defb 000h,012h,000h,011h,000h,010h,000h,00fh
	defb 000h,00eh
	defb 0f8h,002h                 ; wave
	defb 000h,020h
	defb 0f8h,025h                 ; wave
	defb 000h,012h,000h,011h,000h,010h,000h,00fh
	defb 000h,00eh
	defb 0ffh                      ; end
; 94C1h. Song 57h, PSG C stream.
song_57_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 001h
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,0e0h,000h,0e8h,000h,0f0h,000h,0f8h
	defb 000h,0e8h,000h,0f0h,000h,0f8h,001h,000h
	defb 001h,020h,001h,040h,001h,060h,001h,080h
	defb 001h,0a0h,001h,0c0h,001h,020h,001h,040h
	defb 001h,060h,001h,080h,001h,0a0h
	defb 0ffh                      ; end
; 94EEh. Song 57h, SCC 1 stream.
song_57_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,0e0h,010h,0e8h,020h,0f0h,030h,0f8h
	defb 000h,0e8h,000h,0f0h,000h,0f8h,041h,000h
	defb 051h,020h,061h,040h,061h,060h,061h,080h
	defb 061h,0a0h,061h,0c0h,001h,020h,001h,040h
	defb 001h,060h,001h,080h,001h,0a0h,001h,0c0h
	defb 0ffh                      ; end
; 951Dh. Song 58h, PSG C stream. Also the stream of 1 other channel(s).
song_58_psg_c:
	defb 0ffh                      ; end
; 951Eh. Song 59h, PSG C stream.
song_59_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,018h                 ; noise_period
	defb 043h,000h
	defb 0e4h,019h                 ; noise_period
	defb 052h,000h
	defb 0e4h,01ah                 ; noise_period
	defb 063h,000h
	defb 0e4h,01bh                 ; noise_period
	defb 062h,000h
	defb 0e4h,01ch                 ; noise_period
	defb 063h,000h
	defb 0e4h,01dh                 ; noise_period
	defb 053h,000h
	defb 0e4h,01dh                 ; noise_period
	defb 062h,000h
	defb 0e4h,01eh                 ; noise_period
	defb 063h,000h
	defb 0e4h,01ch                 ; noise_period
	defb 081h,080h
	defb 0e3h,003h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 063h,000h,061h,080h,072h,000h,082h,080h
	defb 051h,080h,042h,000h,041h,0c0h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,004h                 ; noise_period
	defb 0f5h                      ; mark
	defb 005h
	defb 0fbh,0f8h                 ; repeat
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 004h,003h,002h,001h
	defb 0ffh                      ; end
; 9567h. Song 59h, SCC 1 stream.
song_59_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,00ch                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 083h,000h,092h,000h,083h,000h,082h,000h
	defb 083h,000h,093h,000h
	defb 0f5h                      ; mark
	defb 0a2h,000h,0a3h,000h,0a1h,080h,0a3h,000h
	defb 0a1h,080h,0a2h,000h,0a2h,080h,091h,080h
	defb 082h,000h
	defb 0fbh,003h                 ; repeat
	defb 0f8h,01ah                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 011h,0feh
	defb 0fbh,0f0h                 ; repeat
	defb 011h,0feh
	defb 0e2h,002h                 ; drum_fmt
	defb 021h,0feh,011h,0feh,001h,0feh,001h,0feh
	defb 001h,0feh,001h,0feh
	defb 0ffh                      ; end
; 95A8h. Song 5Ah, PSG C stream.
song_5a_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 030h,0c7h,030h,0b0h,040h,09ch,040h,08ah
	defb 050h,07bh,050h,06dh,060h,060h,060h,05ah
	defb 060h,052h,050h,048h,050h,044h,050h,040h
	defb 050h,03dh,000h,0c7h,000h,0b0h,000h,09ch
	defb 000h,08ah,000h,07bh,000h,06dh,000h,060h
	defb 000h,05ah,000h,052h,000h,048h,000h,044h
	defb 0ffh                      ; end
; 95DFh. Song 5Ah, SCC 1 stream.
song_5a_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 050h,0c7h,060h,0b0h,070h,09ch,080h,08ah
	defb 090h,07bh,0a0h,06dh,0b0h,060h,0c0h,05ah
	defb 0c0h,052h,080h,048h,080h,044h,080h,040h
	defb 080h,03dh,000h,0c7h,000h,0b0h,000h,09ch
	defb 000h,08ah,000h,07bh,000h,06dh,000h,060h
	defb 000h,05ah,000h,052h,000h,048h,000h,044h
	defb 000h,040h,000h,03dh
	defb 0ffh                      ; end
; 961Ah. Song 5Bh, PSG C stream.
song_5b_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0e5h,009h,000h,004h       ; hw_env
	defb 091h,080h
	defb 0e8h                      ; hw_env_off
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 00ah
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 004h
	defb 0ffh                      ; end
; 9630h. Song 5Bh, SCC 1 stream.
song_5b_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c5h,006h
	defb 0f8h,005h                 ; wave
	defb 061h,009h
	defb 0e0h                      ; drum_fmt
	defb 005h
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,009h                 ; wave
	defb 005h,006h
	defb 0f8h,005h                 ; wave
	defb 001h,009h
	defb 0ffh                      ; end
; 9649h. Song 5Ch, PSG C stream.
song_5c_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,002h                 ; drum_fmt
	defb 090h,023h,060h,023h,050h,023h,040h,023h
	defb 030h,023h,050h,023h,030h,023h,020h,023h
	defb 010h,023h
	defb 0ffh                      ; end
; 9660h. Song 5Ch, SCC 1 stream.
song_5c_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,012h                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 0c0h,023h,060h,023h,050h,023h,040h,023h
	defb 030h,023h,020h,023h,010h,023h,000h,023h
	defb 000h,023h
	defb 0ffh                      ; end
; 9679h. Song 5Dh, PSG C stream.
song_5d_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 032h,000h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 006h
	defb 0e4h,002h                 ; noise_period
	defb 003h
	defb 0e4h,001h                 ; noise_period
	defb 004h
	defb 0e4h,000h                 ; noise_period
	defb 002h
	defb 0e4h,003h                 ; noise_period
	defb 001h
	defb 0e4h,002h                 ; noise_period
	defb 002h
	defb 0e4h,001h                 ; noise_period
	defb 001h
	defb 0e4h,002h                 ; noise_period
	defb 001h
	defb 0e4h,001h                 ; noise_period
	defb 002h
	defb 0e4h,000h                 ; noise_period
	defb 001h
	defb 0e4h,003h                 ; noise_period
	defb 001h
	defb 0e4h,002h                 ; noise_period
	defb 001h
	defb 0e4h,001h                 ; noise_period
	defb 001h
	defb 0e4h,000h                 ; noise_period
	defb 001h
	defb 0e4h,002h                 ; noise_period
	defb 001h
	defb 0e4h,001h                 ; noise_period
	defb 001h
	defb 0e4h,000h                 ; noise_period
	defb 000h
	defb 0e4h,003h                 ; noise_period
	defb 000h
	defb 0e4h,002h                 ; noise_period
	defb 000h
	defb 0e4h,001h                 ; noise_period
	defb 000h
	defb 0e4h,000h                 ; noise_period
	defb 000h
	defb 0ffh                      ; end
; 96C1h. Song 5Dh, SCC 1 stream.
song_5d_scc_1:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0f8h,005h                 ; wave
	defb 003h,00ah
	defb 0f8h,01ah                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,00bh,000h,00ah,000h,009h,000h,00ah
	defb 000h,00dh,000h,00ch,000h,00bh
	defb 0ffh                      ; end
; 96DCh. Song 5Eh, PSG C stream.
song_5e_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,042h,010h,050h,000h,060h,000h,030h
	defb 000h,050h,000h,060h,000h,050h,010h,048h
	defb 020h,040h
	defb 0ffh                      ; end
; 96F5h. Song 5Eh, SCC 1 stream.
song_5e_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 000h,032h,010h,040h,000h,050h
	defb 0f8h,01ah                 ; wave
	defb 000h,020h,000h,040h,000h,050h
	defb 0f8h,005h                 ; wave
	defb 000h,040h,010h,038h,020h,030h
	defb 0ffh                      ; end
; 9712h. Song 5Fh, PSG C stream.
song_5f_psg_c:
	defb 0ffh                      ; end
; 9713h. Song 5Fh, SCC 1 stream.
song_5f_scc_1:
	defb 0ffh                      ; end
; 9714h. Song 60h, PSG C stream.
song_60_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 001h,009h
	defb 0e2h,001h                 ; drum_fmt
	defb 090h,020h,050h,00ah,090h,00bh,090h,00ch
	defb 090h,00dh,080h,00eh
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 009h
	defb 0e2h,001h                 ; drum_fmt
	defb 080h,021h,060h,008h,050h,009h,040h,00ah
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 001h,004h
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,013h                 ; noise_period
	defb 053h,000h
	defb 0e4h,014h                 ; noise_period
	defb 062h,000h
	defb 0e4h,015h                 ; noise_period
	defb 073h,000h
	defb 0e4h,016h                 ; noise_period
	defb 072h,000h
	defb 0e4h,017h                 ; noise_period
	defb 073h,000h
	defb 0e4h,018h                 ; noise_period
	defb 063h,000h
	defb 0f5h                      ; mark
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01dh                 ; noise_period
	defb 072h,000h
	defb 0e4h,01eh                 ; noise_period
	defb 073h,000h
	defb 0e4h,01ch                 ; noise_period
	defb 071h,080h
	defb 0e3h,003h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 073h,000h
	defb 0fbh,008h                 ; repeat
	defb 071h,080h,082h,000h,092h,080h,061h,080h
	defb 052h,000h
	defb 0e4h,01fh                 ; noise_period
	defb 051h,0c0h,042h,060h,033h,000h
	defb 0ffh                      ; end
; 9781h. Song 60h, SCC 1 stream.
song_60_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,042h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,050h,071h,000h
	defb 0f8h,025h                 ; wave
	defb 0b0h,012h,0a0h,011h,0a0h,010h,0a0h,00fh
	defb 080h,00eh
	defb 0f8h,042h                 ; wave
	defb 0c1h,000h
	defb 0f8h,025h                 ; wave
	defb 090h,012h,080h,011h,070h,010h,060h,00fh
	defb 050h,00eh
	defb 0f8h,042h                 ; wave
	defb 001h,050h,001h,000h
	defb 0feh,002h                 ; mode
	defb 0f8h,00ch                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a3h,000h,0b2h,000h,0a3h,000h,0a2h,000h
	defb 0a3h,000h,0b3h,000h
	defb 0f5h                      ; mark
	defb 0c2h,000h,0c3h,000h,0c1h,080h,0c3h,000h
	defb 0c1h,080h,0c2h,000h
	defb 0fbh,008h                 ; repeat
	defb 0c2h,080h,0b1h,080h,0a2h,000h,0a1h,0c0h
	defb 092h,060h,081h,060h,083h,000h,081h,080h
	defb 082h,000h,082h,080h,071h,070h,062h,000h
	defb 061h,0c0h,052h,060h,041h,060h
	defb 0ffh                      ; end
; 97EDh. Song 61h, PSG C stream.
song_61_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,001h                 ; drum_fmt
	defb 082h,015h,072h,09fh,063h,01dh,064h,059h
	defb 065h,0bdh,066h,03dh,057h,0b6h,058h,09eh
	defb 059h,0e9h,05ah,0e9h,04bh,0ceh,012h,015h
	defb 012h,09fh,013h,01dh,014h,059h,015h,0bdh
	defb 016h,03dh,017h,0b6h,018h,09eh,019h,0e9h
	defb 0ffh                      ; end
; 981Ch. Song 61h, SCC 1 stream.
song_61_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,015h,0b2h,09fh,0a3h,01dh,0a4h,059h
	defb 0a5h,0bdh,0a6h,03dh,097h,0b6h,098h,09eh
	defb 099h,0e9h,09ah,0e9h,08bh,0ceh,002h,015h
	defb 002h,09fh,003h,01dh,004h,059h,005h,0bdh
	defb 006h,03dh,007h,0b6h,008h,09eh,009h,0e9h
	defb 00ah,0e9h,00bh,0ceh
	defb 0ffh                      ; end
; 984Fh. Song 62h, PSG C stream.
song_62_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 003h
	defb 0e2h,001h                 ; drum_fmt
	defb 0c6h,000h,0c5h,010h,0c7h,000h,0a7h,000h
	defb 0a7h,080h,0a5h,000h,0a8h,000h,0a5h,000h
	defb 0a6h,000h,0a7h,000h,0a8h,000h,0a9h,000h
	defb 0b5h,000h,0b6h,000h,0b5h,000h,0a3h,000h
	defb 0a5h,010h,0a7h,000h,0a2h,000h,0a7h,080h
	defb 0a5h,000h,0a3h,000h,0a5h,000h,0a6h,000h
	defb 0a7h,000h,0a8h,000h,0a9h,000h,0a5h,000h
	defb 0a3h,000h,035h,000h,073h,000h,075h,010h
	defb 077h,000h,072h,000h,077h,080h,075h,000h
	defb 073h,000h,075h,000h,076h,000h,077h,000h
	defb 078h,000h,079h,000h,075h,000h,073h,000h
	defb 045h,000h,043h,000h,045h,010h,047h,000h
	defb 042h,000h,047h,080h,045h,000h,043h,000h
	defb 025h,000h,026h,000h,027h,000h,028h,000h
	defb 029h,000h,025h,000h,023h,000h
	defb 0f9h                      ; call
	defw song_62_phrase_1
; 98CEh. Song 62h, SCC 1 stream.
song_62_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,000h,0c3h,010h,0c5h,000h,0c3h,090h
	defb 0c5h,080h,0c3h,080h,0c5h,000h,0c8h,000h
	defb 0c4h,000h,029h,000h,0c6h,000h,0c7h,000h
	defb 0c8h,000h,065h,000h,066h,000h,064h,000h
	defb 0f8h,027h                 ; wave
	defb 0c3h,000h,0c5h,010h,0c7h,000h,0c2h,000h
	defb 0c7h,080h,0c5h,000h,0c3h,000h,0c5h,000h
	defb 0c6h,000h,0c7h,000h,0c8h,000h,0c9h,000h
	defb 0c5h,000h,0c3h,000h,005h,000h,083h,000h
	defb 085h,010h,087h,000h,082h,000h,087h,080h
	defb 085h,000h,083h,000h,085h,000h,086h,000h
	defb 087h,000h,088h,000h,089h,000h,085h,000h
	defb 083h,000h,045h,000h,043h,000h,045h,010h
	defb 047h,000h,042h,000h,047h,080h,045h,000h
	defb 043h,000h,045h,000h,046h,000h,047h,000h
	defb 048h,000h,049h,000h,045h,000h,043h,000h
	defb 045h,000h
	defb 0f9h                      ; call
	defw song_62_phrase_1
; 9953h. Phrase called (F9h) by song 62h. Ends with FAh (return).
song_62_phrase_1:
	defb 023h,000h,025h,010h,027h,000h,022h,000h
	defb 027h,080h,025h,000h,023h,000h,025h,000h
	defb 026h,000h,027h,000h,028h,000h,029h,000h
	defb 025h,000h,023h,000h,005h,000h,003h,000h
	defb 005h,010h,007h,000h,002h,000h,007h,080h
	defb 005h,000h,003h,000h,005h,000h,006h,000h
	defb 007h,000h,008h,000h,009h,000h,005h,000h
	defb 003h,000h
	defb 0ffh                      ; end
; 998Eh. Song 63h, PSG C stream.
song_63_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0e5h,009h,000h,003h       ; hw_env
	defb 091h,080h
	defb 0e8h                      ; hw_env_off
	defb 021h,000h,021h,010h,021h,020h,011h,030h
	defb 011h,040h,001h,000h,001h,010h,001h,020h
	defb 001h,030h,001h,040h
	defb 0ffh                      ; end
; 99AEh. Song 63h, SCC 1 stream.
song_63_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,047h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,000h,041h,010h,031h,020h,021h,030h
	defb 011h,040h
	defb 0f8h,01ah                 ; wave
	defb 001h,000h,001h,010h,001h,020h,001h,030h
	defb 001h,040h
	defb 0ffh                      ; end
; 99CBh. Song 64h, PSG C stream.
song_64_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,013h                 ; noise_period
	defb 073h,000h
	defb 0e4h,014h                 ; noise_period
	defb 082h,000h
	defb 0e4h,015h                 ; noise_period
	defb 093h,000h
	defb 0e4h,016h                 ; noise_period
	defb 092h,000h
	defb 0e4h,017h                 ; noise_period
	defb 093h,000h
	defb 0e4h,018h                 ; noise_period
	defb 083h,000h
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,01dh                 ; noise_period
	defb 092h,000h
	defb 0e4h,01eh                 ; noise_period
	defb 093h,000h
	defb 0e4h,01ch                 ; noise_period
	defb 091h,080h
	defb 0e3h,003h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 093h,000h,091h,080h,0a2h,000h,0b2h,080h
	defb 081h,080h,072h,000h
	defb 0e4h,01fh                 ; noise_period
	defb 071h,0c0h,062h,060h,053h,000h
	defb 0feh,002h                 ; mode
	defb 0e3h,003h                 ; drum_fmt_noise
	defb 0f5h                      ; mark
	defb 0e4h,01fh                 ; noise_period
	defb 051h,000h
	defb 0e4h,01eh                 ; noise_period
	defb 051h,020h
	defb 0e4h,01ch                 ; noise_period
	defb 051h,000h
	defb 0e4h,01dh                 ; noise_period
	defb 051h,020h
	defb 0e4h,01fh                 ; noise_period
	defb 051h,000h
	defb 0fbh,010h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e4h,01fh                 ; noise_period
	defb 021h,000h
	defb 0e4h,01eh                 ; noise_period
	defb 021h,020h
	defb 0e4h,01ch                 ; noise_period
	defb 021h,000h
	defb 0e4h,01dh                 ; noise_period
	defb 021h,020h
	defb 0e4h,01fh                 ; noise_period
	defb 021h,000h
	defb 0fbh,002h                 ; repeat
	defb 0ffh                      ; end
; 9A40h. Song 64h, SCC 1 stream.
song_64_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,00ch                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0a3h,000h,0b2h,000h,0a3h,000h,0a2h,000h
	defb 0a3h,000h,0b3h,000h,0c2h,000h,0c3h,000h
	defb 0c1h,080h,0c3h,000h,0c1h,080h,0c2h,000h
	defb 0c2h,080h,0b1h,080h,0a2h,000h,0a1h,0c0h
	defb 092h,060h,081h,060h,083h,000h,081h,080h
	defb 082h,000h,082h,080h,071h,070h,062h,000h
	defb 061h,0c0h,052h,060h,041h,060h
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 053h,080h,054h,020h,053h,080h,054h,020h
	defb 053h,080h
	defb 0fbh,030h                 ; repeat
	defb 0f5h                      ; mark
	defb 023h,080h,024h,020h,023h,080h,024h,020h
	defb 023h,080h
	defb 0fbh,005h                 ; repeat
	defb 0ffh                      ; end
; 9A9Dh. Song 65h, PSG C stream.
song_65_psg_c:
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
	defb 0ffh                      ; end
; 9B02h. Song 65h, SCC 1 stream.
song_65_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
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
	defb 0ffh                      ; end
; 9B59h. Song 66h, PSG C stream.
song_66_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,001h                 ; noise_period
	defb 003h
	defb 0e4h,00ah                 ; noise_period
	defb 004h
	defb 0e1h,003h                 ; drum_fmt_noise
	defb 0e4h,001h                 ; noise_period
	defb 003h
	defb 0e4h,000h                 ; noise_period
	defb 004h
	defb 0e4h,008h                 ; noise_period
	defb 005h
	defb 0e4h,010h                 ; noise_period
	defb 006h
	defb 0e4h,000h                 ; noise_period
	defb 005h,004h
	defb 0e1h,004h                 ; drum_fmt_noise
	defb 0e4h,001h                 ; noise_period
	defb 001h
	defb 0e4h,003h                 ; noise_period
	defb 001h
	defb 0e4h,004h                 ; noise_period
	defb 001h
	defb 0e4h,005h                 ; noise_period
	defb 001h,000h
	defb 0ffh                      ; end
; 9B85h. Song 66h, SCC 1 stream.
song_66_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 014h,09ah,024h,030h,033h,070h,043h,020h
	defb 052h,0a0h,062h,050h,072h,010h,081h,0d0h
	defb 094h,09ah,0a4h,030h,083h,070h,083h,020h
	defb 082h,0a0h,082h,050h,082h,010h,081h,0d0h
	defb 043h,070h,003h,070h,003h,020h,002h,0a0h
	defb 002h,050h,002h,010h,001h,0d0h,004h,09ah
	defb 004h,030h,003h,070h,003h,020h,002h,0a0h
	defb 002h,050h,002h,010h,001h,0d0h,003h,070h
	defb 0ffh                      ; end
; 9BCCh. Song 67h, PSG C stream.
song_67_psg_c:
	defb 0f9h                      ; call
	defw song_14_phrase_1
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 073h,09ah,073h,030h,072h,070h,072h,020h
	defb 072h,000h,071h,0c0h,071h,0a0h,071h,050h
	defb 071h,030h,071h,010h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 053h,09ah,053h,030h,052h,070h,052h,020h
	defb 052h,000h,051h,0c0h,051h,0a0h,051h,050h
	defb 051h,030h,051h,010h
	defb 0fbh,002h                 ; repeat
	defb 033h,09ah,033h,030h,032h,070h,032h,020h
	defb 032h,000h,031h,0c0h,031h,0a0h,031h,050h
	defb 031h,030h,031h,010h,023h,09ah,023h,030h
	defb 022h,070h,022h,020h,022h,000h,021h,0c0h
	defb 021h,0a0h,021h,050h,021h,030h,021h,010h
	defb 003h,09ah,003h,030h,002h,070h,002h,020h
	defb 002h,000h,001h,0c0h,001h,0a0h,001h,050h
	defb 001h,030h,001h,010h
	defb 0ffh                      ; end
; 9C3Eh. Song 67h, SCC 1 stream.
song_67_scc_1:
	defb 0f9h                      ; call
	defw song_14_phrase_2
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c3h,09ah,0c3h,030h,0c2h,070h,0c2h,020h
	defb 0c2h,000h,0c1h,0c0h,0c1h,0a0h,0c1h,050h
	defb 0c1h,030h,0c1h,010h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 083h,09ah,083h,030h,082h,070h,082h,020h
	defb 082h,000h,081h,0c0h,081h,0a0h,081h,050h
	defb 081h,030h,081h,010h
	defb 0fbh,002h                 ; repeat
	defb 043h,09ah,043h,030h,042h,070h,042h,020h
	defb 042h,000h,041h,0c0h,041h,0a0h,041h,050h
	defb 041h,030h,041h,010h,023h,09ah,023h,030h
	defb 022h,070h,022h,020h,022h,000h,021h,0c0h
	defb 021h,0a0h,021h,050h,021h,030h,021h,010h
	defb 003h,09ah,003h,030h,002h,070h,002h,020h
	defb 002h,000h,001h,0c0h,001h,0a0h,001h,050h
	defb 001h,030h,001h,010h
	defb 0ffh                      ; end
; 9CB2h. Song 68h, PSG C stream.
song_68_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,00fh                 ; noise_period
	defb 004h
	defb 0e4h,000h                 ; noise_period
	defb 005h
	defb 0e4h,003h                 ; noise_period
	defb 006h
	defb 0e4h,006h                 ; noise_period
	defb 007h
	defb 0e4h,00fh                 ; noise_period
	defb 008h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,00dh                 ; noise_period
	defb 007h
	defb 0e4h,003h                 ; noise_period
	defb 006h
	defb 0e4h,006h                 ; noise_period
	defb 005h
	defb 0e4h,00ah                 ; noise_period
	defb 004h
	defb 0e4h,00eh                 ; noise_period
	defb 003h
	defb 0e1h,001h                 ; drum_fmt_noise
	defb 0e4h,00fh                 ; noise_period
	defb 002h
	defb 0e4h,000h                 ; noise_period
	defb 002h
	defb 0e4h,003h                 ; noise_period
	defb 002h
	defb 0e4h,006h                 ; noise_period
	defb 002h
	defb 0e4h,00fh                 ; noise_period
	defb 002h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,00dh                 ; noise_period
	defb 001h
	defb 0ffh                      ; end
; 9CEDh. Song 68h, SCC 1 stream.
song_68_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,00ch                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 091h,080h,0a2h,000h,0b2h,080h,0c3h,000h
	defb 0c3h,080h,0c4h,000h,0c5h,000h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,080h,002h,000h,002h,080h,003h,000h
	defb 003h,080h,004h,000h,005h,000h
	defb 0ffh                      ; end
; 9D14h. Song 69h, PSG C stream.
song_69_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0f5h                      ; mark
	defb 0e2h,001h                 ; drum_fmt
	defb 012h,005h,011h,0e5h,021h,0c5h,021h,0a5h
	defb 031h,085h,031h,065h,031h,045h,031h,025h
	defb 031h,015h,031h,00dh,031h,009h,031h,005h
	defb 0e2h,00bh                 ; drum_fmt
	defb 031h,009h
	defb 0fbh,004h                 ; repeat
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,025h,001h,015h,001h,00dh,001h,009h
	defb 001h,005h
	defb 0e2h,013h                 ; drum_fmt
	defb 001h,009h
	defb 0ffh                      ; end
; 9D4Ah. Song 69h, SCC 1 stream.
song_69_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0f5h                      ; mark
	defb 0e2h,001h                 ; drum_fmt
	defb 062h,005h,071h,0e5h,081h,0c5h,091h,0a5h
	defb 0a1h,085h,0b1h,065h,0c1h,045h,0c1h,025h
	defb 0c1h,015h,0c1h,00dh,0c1h,009h,0c1h,005h
	defb 0e2h,00bh                 ; drum_fmt
	defb 0c1h,009h
	defb 0fbh,004h                 ; repeat
	defb 0e2h,001h                 ; drum_fmt
	defb 001h,025h,001h,015h,001h,00dh,001h,009h
	defb 001h,005h
	defb 0e2h,013h                 ; drum_fmt
	defb 001h,009h
	defb 0ffh                      ; end
; 9D80h. Song 74h, PSG A stream.
song_74_psg_a:
	defb 0feh,004h                 ; mode
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 0e9h,004h                 ; tempo
	defb 065h
	defb 0e9h,008h                 ; tempo
	defb 000h,061h,000h,0a0h,000h,060h
	defb 0e9h,004h                 ; tempo
	defb 000h,000h
	defb 0e9h,008h                 ; tempo
	defb 000h,0b0h,020h,0b0h,000h,0b0h,000h,060h
	defb 000h,000h,0a0h,000h,060h
	defb 0e9h,004h                 ; tempo
	defb 000h,000h
	defb 0e9h,008h                 ; tempo
	defb 000h,0b0h,020h
	defb 0e9h,001h                 ; tempo
	defb 072h,071h,072h
	defb 0e9h,008h                 ; tempo
	defb 070h,070h,070h,070h,070h,070h,030h,030h
	defb 040h,040h,050h,060h,060h,0b0h,0a0h,010h
	defb 0a0h,060h,000h,000h,0a0h,000h,060h
	defb 0e9h,004h                 ; tempo
	defb 000h,000h
	defb 0e9h,008h                 ; tempo
	defb 000h,0b0h,020h
	defb 0fbh,002h                 ; repeat
	defb 0f9h                      ; call
	defw song_74_phrase_1
	defb 000h,000h,060h,0a0h,000h,061h,000h,0b0h
	defb 020h,0a0h,070h,070h,070h,070h,070h,070h
	defb 070h,070h,000h,030h,040h,060h,060h
	defb 0f9h                      ; call
	defw song_74_phrase_1
	defb 060h,000h,000h,0a0h,000h,061h,000h,0b0h
	defb 020h,030h,030h,040h,040h,050h,050h,060h
	defb 060h,0a0h,0a0h,0a0h,0a0h,060h,060h
	defb 0fdh                      ; jump
	defw song_74_psg_a
; 9E0Bh. Song 74h, PSG B stream.
song_74_psg_b:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0f0h,003h,024h            ; pitch_env
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,002h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 033h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0ebh,009h,067h,002h       ; adsr
	defb 0d5h                      ; octave
	defb 090h,070h,040h,0b0h,040h,0a0h,040h,090h
	defb 070h,040h,0b0h,040h,0a0h,040h,090h,070h
	defb 040h,0b0h,040h,0a0h,040h,090h,070h,040h
	defb 0b0h,040h,0a0h,040h,090h,070h,040h,0b0h
	defb 040h,0a0h,040h,090h,070h,040h,0b0h,040h
	defb 0a0h,040h,090h,070h,040h,0b0h,040h,0a0h
	defb 040h,090h,070h,040h
	defb 0fbh,002h                 ; repeat
	defb 0f9h                      ; call
	defw song_74_phrase_2
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 000h
	defb 0d5h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0fbh,003h                 ; repeat
	defb 0f9h                      ; call
	defw song_74_phrase_2
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 000h
	defb 0d5h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0d5h                      ; octave
	defb 010h,060h,0b0h
	defb 0d4h                      ; octave
	defb 040h,090h
	defb 0d3h                      ; octave
	defb 020h
	defb 0d4h                      ; octave
	defb 090h,070h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 070h
	defb 0d5h                      ; octave
	defb 070h
	defb 0d4h                      ; octave
	defb 000h,050h,0a0h
	defb 0fdh                      ; jump
	defw song_74_psg_b
; 9E94h. Song 74h, SCC 2 stream.
song_74_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f0h,003h,022h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d1h                      ; octave
	defb 013h
	defb 0d8h                      ; slide_off
	defb 0cfh,0c7h
	defb 0f1h,005h,009h,001h,010h  ; wave_morph
	defb 0eah,00ch                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,081h,014h,051h       ; adsr
	defb 0d3h                      ; octave
	defb 0a0h,0b0h
	defb 0d2h                      ; octave
	defb 040h
	defb 0e9h,010h                 ; tempo
	defb 0abh
	defb 0e9h,008h                 ; tempo
	defb 0c0h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0feh,001h                 ; mode
	defb 0f0h,003h,022h            ; pitch_env
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,003h,002h            ; slide_up
	defb 0d1h                      ; octave
	defb 033h
	defb 0d8h                      ; slide_off
	defb 0e9h,010h                 ; tempo
	defb 0f1h,005h,002h,001h,008h  ; wave_morph
	defb 0eah,009h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,081h,014h,071h       ; adsr
	defb 0d1h                      ; octave
	defb 00bh
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,003h,002h            ; slide_up
	defb 0d1h                      ; octave
	defb 043h
	defb 0d8h                      ; slide_off
	defb 0f1h,005h,002h,001h,008h  ; wave_morph
	defb 0eah,00dh                 ; volume
	defb 0edh,082h                 ; adsr_attack
	defb 0ebh,081h,014h,051h       ; adsr
	defb 0d3h                      ; octave
	defb 000h,010h,060h
	defb 0d2h                      ; octave
	defb 000h
	defb 0dbh,004h                 ; min_volume
	defb 0e9h,010h                 ; tempo
	defb 0d2h                      ; octave
	defb 019h
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_74_scc_2
; 9F1Eh. Song 74h, SCC 3 stream.
song_74_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f0h,003h,022h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d1h                      ; octave
	defb 063h
	defb 0d8h                      ; slide_off
	defb 0cfh,0c7h
	defb 0eeh,002h                 ; detune
	defb 0f2h,001h                 ; morph_scc3
	defb 0eah,009h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,081h,014h,051h       ; adsr
	defb 0c2h
	defb 0d3h                      ; octave
	defb 0a0h,0b0h
	defb 0d2h                      ; octave
	defb 040h
	defb 0e9h,010h                 ; tempo
	defb 0aah
	defb 0efh                      ; detune_off
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,003h,002h            ; slide_up
	defb 0d1h                      ; octave
	defb 083h
	defb 0d8h                      ; slide_off
	defb 0e9h,010h                 ; tempo
	defb 0f2h,001h                 ; morph_scc3
	defb 0eah,009h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,081h,014h,071h       ; adsr
	defb 0d2h                      ; octave
	defb 06bh
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,003h,002h            ; slide_up
	defb 0d1h                      ; octave
	defb 093h,0c0h
	defb 0d8h                      ; slide_off
	defb 0f2h,001h                 ; morph_scc3
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,081h,014h,051h       ; adsr
	defb 0eeh,084h                 ; detune
	defb 0d3h                      ; octave
	defb 000h,010h,060h
	defb 0d2h                      ; octave
	defb 010h
	defb 0e9h,010h                 ; tempo
	defb 0d2h                      ; octave
	defb 018h
	defb 0e9h,008h                 ; tempo
	defb 0c0h
	defb 0efh                      ; detune_off
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_74_scc_3
; 9FA0h. Song 74h, SCC 4 stream.
song_74_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,008h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,065h,004h       ; adsr
	defb 0f4h,023h,00ah,01ah       ; wave_seq
	defb 052h
	defb 0d4h                      ; octave
; 9FB0h. Loop or jump target in song 74h.
song_74_loop_1:
	defb 0f5h                      ; mark
	defb 0b0h,040h,0a0h,040h,090h,070h,040h,0b0h
	defb 040h,0a0h,040h,090h,070h,040h
	defb 0fbh,008h                 ; repeat
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,065h,004h       ; adsr
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0fbh,002h                 ; repeat
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,065h,004h       ; adsr
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave

; ==== Bank 13h @ A000h ====

; Bank 13h at A000h, the bank the C340h stub maps with banks 10h to 12h. Song ids below 6Ah play with it at A000h, and so do the ids
; song_banks sends here. It opens with the end of a stream that starts in bank 12h.

; A000h. The stream at 9D80h in bank 12h runs on into this bank.
song_74_psg_a_cont:
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0fbh,006h                 ; repeat
	defb 0d5h                      ; octave
	defb 010h,060h,0b0h
	defb 0d4h                      ; octave
	defb 040h,090h
	defb 0d3h                      ; octave
	defb 020h
	defb 0d4h                      ; octave
	defb 090h,070h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 070h
	defb 0d5h                      ; octave
	defb 070h
	defb 0d4h                      ; octave
	defb 000h,050h,0a0h
	defb 0fdh                      ; jump
	defw song_74_loop_1
; A023h. Song 74h, SCC 5 stream.
song_74_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0f0h,003h,023h            ; pitch_env
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 083h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,065h,004h       ; adsr
	defb 0f4h,023h,00ah,01ah       ; wave_seq
	defb 052h,0c1h
	defb 0d4h                      ; octave
	defb 090h,070h,040h,0b0h,040h,0a0h,040h,090h
	defb 070h,040h,0b0h,040h,0a0h,040h,090h,070h
	defb 040h,0b0h,040h,0a0h,040h,090h,070h,040h
	defb 0b0h,040h,0a0h,040h,090h,070h,040h,0b0h
	defb 040h,0a0h,040h,090h,070h,040h,0b0h,040h
	defb 0a0h,040h,090h,070h,040h,0b0h,040h,0a0h
	defb 040h,090h
	defb 0fbh,002h                 ; repeat
	defb 0f0h,003h,021h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 0a3h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,065h,004h       ; adsr
	defb 0f4h,023h,00ah,01ah       ; wave_seq
	defb 052h
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0fbh,003h                 ; repeat
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0f0h,003h,021h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 0b3h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,065h,004h       ; adsr
	defb 0f4h,023h,00ah,01ah       ; wave_seq
	defb 052h
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0fbh,003h                 ; repeat
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0f0h,003h,021h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 0a3h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,065h,004h       ; adsr
	defb 0f4h,023h,00ah,01ah       ; wave_seq
	defb 052h
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0fbh,003h                 ; repeat
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0f0h,003h,021h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,001h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 0b3h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0eah,009h                 ; volume
	defb 0ebh,009h,065h,004h       ; adsr
	defb 0f4h,023h,00ah,01ah       ; wave_seq
	defb 052h
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 010h
	defb 0d4h                      ; octave
	defb 060h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0fbh,002h                 ; repeat
	defb 0eah,006h                 ; volume
	defb 0d5h                      ; octave
	defb 010h,060h,0b0h
	defb 0d4h                      ; octave
	defb 040h,090h
	defb 0d3h                      ; octave
	defb 020h
	defb 0d4h                      ; octave
	defb 090h,070h
	defb 0d3h                      ; octave
	defb 000h
	defb 0d4h                      ; octave
	defb 070h
	defb 0fdh                      ; jump
	defw song_74_scc_5
; A149h. Phrase called (F9h) by song 74h. Ends with FAh (return).
song_74_phrase_1:
	defb 0d0h                      ; octave
	defb 0e9h,008h                 ; tempo
	defb 061h,0b0h,000h,062h,0a0h,000h,060h
	defb 0e9h,004h                 ; tempo
	defb 000h,000h
	defb 0e9h,008h                 ; tempo
	defb 000h,0b0h,020h,0b0h,000h,0b0h,000h,062h
	defb 0a0h,000h,060h
	defb 0e9h,004h                 ; tempo
	defb 000h,000h
	defb 0e9h,008h                 ; tempo
	defb 000h,0b0h
	defb 0e9h,004h                 ; tempo
	defb 030h,030h
	defb 0e9h,008h                 ; tempo
	defb 062h,0b0h
	defb 0fah                      ; return
; A175h. Phrase called (F9h) by song 74h. Ends with FAh (return).
song_74_phrase_2:
	defb 0f0h,003h,024h            ; pitch_env
	defb 0e9h,008h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0ebh,019h,05dh,002h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 053h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0ebh,009h,067h,002h       ; adsr
	defb 0d5h                      ; octave
	defb 0b0h,090h,060h
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 010h
	defb 0d5h                      ; octave
	defb 060h
	defb 0d4h                      ; octave
	defb 000h
	defb 0d5h                      ; octave
	defb 060h,0b0h,090h,060h
	defb 0fbh,003h                 ; repeat
	defb 0f0h,003h,024h            ; pitch_env
	defb 0ebh,019h,05dh,002h       ; adsr
	defb 0d6h,004h,002h            ; slide_up
	defb 0d2h                      ; octave
	defb 073h
	defb 0f0h,000h                 ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0ebh,009h,067h,002h       ; adsr
	defb 0d5h                      ; octave
	defb 0b0h,090h,060h
	defb 0fah                      ; return
; A1B6h. Song 7Ch, PSG A stream.
song_7c_psg_a:
	defb 0feh,004h                 ; mode
	defb 0f5h                      ; mark
	defb 0e9h,001h                 ; tempo
	defb 035h,045h,055h
	defb 0e9h,009h                 ; tempo
	defb 061h,003h,001h,021h,003h,0a3h,001h,0a1h
	defb 001h,0a1h,003h
	defb 0fbh,003h                 ; repeat
	defb 0e9h,001h                 ; tempo
	defb 035h,045h,055h
	defb 0e9h,009h                 ; tempo
	defb 061h,003h,001h,021h,003h,0a3h,001h,0a1h
	defb 001h,0a1h,070h,070h,0b1h
	defb 0f5h                      ; mark
	defb 0e9h,009h                 ; tempo
	defb 063h,071h,021h,073h,073h,001h,061h,003h
	defb 0a1h,071h,001h
	defb 0e9h,001h                 ; tempo
	defb 075h,075h,075h
	defb 0e9h,009h                 ; tempo
	defb 073h,001h,071h,073h,003h,001h
	defb 0e9h,001h                 ; tempo
	defb 005h,005h,005h,075h,075h,075h
	defb 0e9h,009h                 ; tempo
	defb 021h,003h,071h,021h
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7c_psg_a
; A20Fh. Song 7Ch, PSG B stream.
song_7c_psg_b:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,047h,021h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d4h                      ; octave
	defb 005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 061h,0c5h
	defb 0ebh,009h,047h,071h       ; adsr
	defb 035h,005h,003h,005h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,047h,004h       ; adsr
	defb 0e9h,009h                 ; tempo
	defb 0d4h                      ; octave
	defb 051h,051h,051h,051h,061h,061h,061h,061h
	defb 061h,081h,081h,081h,061h,081h,081h
	defb 0e9h,001h                 ; tempo
	defb 065h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 051h,051h,051h,051h,061h,061h,061h,061h
	defb 061h,03dh
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7c_psg_b
; A25Bh. Song 7Ch, SCC 2 stream.
song_7c_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0f6h                      ; morph_off
	defb 0f8h,028h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,047h,021h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d5h                      ; octave
	defb 005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 061h
	defb 0f8h,00ah                 ; wave
	defb 0eah,003h                 ; volume
	defb 0ebh,007h,017h,001h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 0c5h,0c5h,005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 061h
	defb 0eah,002h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 005h
	defb 0e9h,009h                 ; tempo
	defb 0d5h                      ; octave
	defb 0f1h,023h,025h,001h,006h  ; wave_morph
	defb 0eah,00dh                 ; volume
	defb 0ebh,00ah,043h,003h       ; adsr
	defb 0d4h                      ; octave
	defb 035h,005h,003h,005h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0f6h                      ; morph_off
	defb 0f8h,028h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,00ah,047h,021h       ; adsr
	defb 0e9h,009h                 ; tempo
	defb 0d5h                      ; octave
	defb 051h
	defb 0f8h,023h                 ; wave
	defb 051h,051h
	defb 0f8h,028h                 ; wave
	defb 051h,061h
	defb 0f8h,023h                 ; wave
	defb 061h,061h,061h,061h
	defb 0f8h,028h                 ; wave
	defb 081h
	defb 0f8h,023h                 ; wave
	defb 081h,081h
	defb 0f8h,028h                 ; wave
	defb 061h,081h
	defb 0f8h,023h                 ; wave
	defb 081h
	defb 0f8h,028h                 ; wave
	defb 0ebh,00ah,041h,001h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 065h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 0ebh,00ah,047h,021h       ; adsr
	defb 051h
	defb 0f8h,023h                 ; wave
	defb 051h,051h
	defb 0f8h,028h                 ; wave
	defb 051h,061h
	defb 0f8h,023h                 ; wave
	defb 061h,061h,061h,061h
	defb 0f1h,023h,028h,001h,008h  ; wave_morph
	defb 0eah,007h                 ; volume
	defb 0ech                      ; adsr_off
	defb 03dh
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7c_scc_2
; A2F8h. Song 7Ch, SCC 3 stream.
song_7c_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,005h                 ; wave
	defb 0deh,001h,072h,002h       ; vol_env
	defb 0e9h,009h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 051h,061h
	defb 0fbh,020h                 ; repeat
	defb 0deh,001h,072h,002h       ; vol_env
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 003h
	defb 0d1h                      ; octave
	defb 003h
	defb 0fbh,010h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7c_scc_3
; A317h. Song 7Ch, SCC 4 stream.
song_7c_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0f8h,002h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,047h,021h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 061h
	defb 0d8h                      ; slide_off
	defb 0f8h,00ah                 ; wave
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,017h,001h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 061h
	defb 0eah,003h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 0d5h                      ; octave
	defb 0f8h,005h                 ; wave
	defb 0dbh,001h                 ; min_volume
	defb 0deh,001h,052h,002h       ; vol_env
	defb 0d2h                      ; octave
	defb 005h,005h
	defb 0eah,006h                 ; volume
	defb 003h
	defb 0eah,007h                 ; volume
	defb 005h
	defb 0fbh,004h                 ; repeat
	defb 0f0h,004h,0a1h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0f8h,002h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0e9h,009h                 ; tempo
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,005h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 051h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 051h
	defb 0eah,001h                 ; volume
	defb 051h
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0eah,00bh                 ; volume
	defb 051h,061h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 061h
	defb 0eah,001h                 ; volume
	defb 065h
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0eah,00bh                 ; volume
	defb 081h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 081h
	defb 0eah,001h                 ; volume
	defb 081h
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0eah,00bh                 ; volume
	defb 061h,081h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 081h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 065h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 051h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 051h
	defb 0eah,001h                 ; volume
	defb 051h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 051h,061h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 061h
	defb 0eah,001h                 ; volume
	defb 065h
	defb 0f8h,005h                 ; wave
	defb 0d8h                      ; slide_off
	defb 0f0h,004h,031h            ; pitch_env
	defb 0eah,003h                 ; volume
	defb 0d0h                      ; octave
	defb 03dh
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7c_scc_4
; A3D8h. Song 7Ch, SCC 5 stream.
song_7c_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,047h,021h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d6h,010h,001h            ; slide_up
	defb 0d2h                      ; octave
	defb 005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 061h
	defb 0eah,005h                 ; volume
	defb 0ebh,007h,017h,001h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 061h
	defb 0eah,003h                 ; volume
	defb 0e9h,001h                 ; tempo
	defb 005h,055h,035h
	defb 0e9h,009h                 ; tempo
	defb 0d5h                      ; octave
	defb 0d8h                      ; slide_off
	defb 0dbh,001h                 ; min_volume
	defb 0deh,001h,052h,002h       ; vol_env
	defb 0d2h                      ; octave
	defb 065h,065h
	defb 0eah,006h                 ; volume
	defb 063h
	defb 0eah,007h                 ; volume
	defb 065h
	defb 0fbh,004h                 ; repeat
	defb 0f0h,004h,071h            ; pitch_env
	defb 0f5h                      ; mark
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0e9h,009h                 ; tempo
	defb 0d6h,010h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 001h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 001h
	defb 0eah,001h                 ; volume
	defb 001h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 001h,001h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 001h
	defb 0eah,001h                 ; volume
	defb 005h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 031h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 031h
	defb 0eah,001h                 ; volume
	defb 031h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0d1h                      ; octave
	defb 001h,001h
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 001h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 0e9h,001h                 ; tempo
	defb 035h,005h,005h
	defb 0e9h,009h                 ; tempo
	defb 001h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 001h
	defb 0eah,001h                 ; volume
	defb 001h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,037h,021h       ; adsr
	defb 001h,001h
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 001h
	defb 0eah,001h                 ; volume
	defb 005h
	defb 0d8h                      ; slide_off
	defb 0f0h,004h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 0eah,003h                 ; volume
	defb 08dh
	defb 0fbh,002h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7c_scc_5
; A490h. Song 7Dh, PSG A stream.
song_7d_psg_a:
	defb 0feh,001h                 ; mode
	defb 0f5h                      ; mark
	defb 0e9h,00eh                 ; tempo
	defb 0c2h
	defb 0eeh,002h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,087h,017h,071h       ; adsr
	defb 0f0h,005h,071h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 045h,030h,040h
	defb 0d1h                      ; octave
	defb 0b7h
	defb 0d0h                      ; octave
	defb 071h,061h,041h,033h,043h,061h,05bh,041h
	defb 001h,027h
	defb 0d1h                      ; octave
	defb 073h
	defb 0d0h                      ; octave
	defb 003h
	defb 0fbh,002h                 ; repeat
	defb 0d1h                      ; octave
	defb 0bfh
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0bch
	defb 0fdh                      ; jump
	defw song_7d_psg_a
; A4C6h. Song 7Dh, PSG B stream.
song_7d_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,00eh                 ; tempo
	defb 0c0h
	defb 0d9h,0d6h,006h,003h       ; glide
	defb 0f5h                      ; mark
	defb 0e9h,00eh                 ; tempo
	defb 0eah,006h                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0f0h,005h,072h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d2h                      ; octave
	defb 047h,037h,067h,057h,097h,077h,047h
	defb 0fbh,002h                 ; repeat
	defb 0d6h,004h,002h            ; slide_up
	defb 0eah,004h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,089h,037h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0b1h,091h,0b1h,061h
	defb 0fbh,003h                 ; repeat
	defb 0b1h,091h,0b1h,060h
	defb 0fdh                      ; jump
	defw song_7d_psg_b
; A504h. Song 7Dh, SCC 2 stream.
song_7d_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,009h                 ; wave
	defb 0d9h,0d7h,030h,005h       ; glide
	defb 0f5h                      ; mark
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0edh,064h                 ; adsr_attack
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 0d4h                      ; octave
	defb 04fh,03fh,02fh,02fh
	defb 0fbh,002h                 ; repeat
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0b7h
	defb 0eah,002h                 ; volume
	defb 0b7h
	defb 0fdh                      ; jump
	defw song_7d_scc_2
; A52Bh. Song 7Dh, SCC 3 stream.
song_7d_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,008h                 ; wave
	defb 0d9h,0d6h,010h,003h       ; glide
	defb 0e9h,00eh                 ; tempo
	defb 0eah,00ah                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,087h,037h,0d1h       ; adsr
	defb 0f0h,005h,072h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d3h                      ; octave
	defb 0b7h
	defb 0d2h                      ; octave
	defb 047h,037h,067h,057h,097h,077h,047h
	defb 0fbh,002h                 ; repeat
	defb 0d6h,008h,002h            ; slide_up
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,037h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0b1h,091h,0b1h,061h
	defb 0fbh,004h                 ; repeat
	defb 0fdh                      ; jump
	defw song_7d_scc_3
; A562h. Song 7Dh, SCC 4 stream.
song_7d_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,007h                 ; wave
	defb 0d9h,0d6h,009h,002h       ; glide
	defb 0e9h,00eh                 ; tempo
	defb 0eah,009h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,087h,037h,071h       ; adsr
	defb 0f0h,005h,071h            ; pitch_env
	defb 0dbh,002h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 045h,030h,040h
	defb 0d2h                      ; octave
	defb 0b7h
	defb 0d1h                      ; octave
	defb 071h,061h,041h,033h,043h,061h,05bh,041h
	defb 001h,027h
	defb 0d2h                      ; octave
	defb 073h
	defb 0d1h                      ; octave
	defb 003h
	defb 0fbh,002h                 ; repeat
	defb 0d2h                      ; octave
	defb 0bfh
	defb 0d8h                      ; slide_off
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 0bfh
	defb 0fdh                      ; jump
	defw song_7d_scc_4
; A59Bh. Song 7Dh, SCC 5 stream.
song_7d_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0d9h,0d6h,008h,002h       ; glide
	defb 0eah,005h                 ; volume
	defb 0edh,022h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0f0h,005h,071h            ; pitch_env
	defb 0eeh,001h                 ; detune
	defb 0c1h
	defb 0e9h,00eh                 ; tempo
	defb 0dbh,001h                 ; min_volume
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 045h,030h,040h
	defb 0d2h                      ; octave
	defb 0b7h
	defb 0d1h                      ; octave
	defb 071h,061h,041h,033h,043h,061h,05bh,041h
	defb 001h,027h
	defb 0d2h                      ; octave
	defb 073h
	defb 0d1h                      ; octave
	defb 003h
	defb 0fbh,002h                 ; repeat
	defb 0d2h                      ; octave
	defb 0bfh
	defb 0d8h                      ; slide_off
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0beh
	defb 0fdh                      ; jump
	defw song_7d_scc_5
; A5D7h. Song 81h, PSG A stream.
song_81_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0c1h
	defb 0eeh,088h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d4h                      ; octave
	defb 015h,000h
	defb 0d5h                      ; octave
	defb 0b0h,0a7h,0a0h,0b0h
	defb 0d4h                      ; octave
	defb 0ebh,007h,016h,061h       ; adsr
	defb 0eah,005h                 ; volume
	defb 0e9h,00eh                 ; tempo
	defb 009h
	defb 0efh                      ; detune_off
; A5F4h. Loop or jump target in song 81h.
song_81_loop_1:
	defb 0feh,004h                 ; mode
	defb 0d0h                      ; octave
	defb 0e9h,007h                 ; tempo
	defb 0f5h                      ; mark
	defb 0a3h
	defb 0fbh,020h                 ; repeat
	defb 0feh,004h                 ; mode
	defb 0d0h                      ; octave
	defb 0e9h,007h                 ; tempo
	defb 0f5h                      ; mark
	defb 0a3h
	defb 0fbh,01ch                 ; repeat
	defb 0a7h,0a3h,0a3h
	defb 0fdh                      ; jump
	defw song_81_loop_1
; A60Ch. Song 81h, PSG B stream.
song_81_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0c3h
	defb 0eeh,008h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0ech                      ; adsr_off
	defb 0d4h                      ; octave
	defb 015h,000h
	defb 0d5h                      ; octave
	defb 0b0h,0a7h,0a0h,0b0h
	defb 0d4h                      ; octave
	defb 0ebh,007h,016h,061h       ; adsr
	defb 0eah,005h                 ; volume
	defb 0e9h,00eh                 ; tempo
	defb 008h
	defb 0efh                      ; detune_off
; A629h. Loop or jump target in song 81h.
song_81_loop_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0eah,004h                 ; volume
	defb 0ebh,003h,027h,002h       ; adsr
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 000h,010h,020h,030h,000h,010h,020h,030h
	defb 000h,010h,020h,030h,000h,010h,020h,030h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0a0h,0b0h
	defb 0d0h                      ; octave
	defb 000h,010h
	defb 0fbh,00fh                 ; repeat
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0c2h
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 000h,010h,020h,030h,000h,010h,020h,030h
	defb 000h,010h,020h,030h,000h,010h,020h,030h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0a0h,0b0h
	defb 0d0h                      ; octave
	defb 000h,010h
	defb 0fbh,00ch                 ; repeat
	defb 0d0h                      ; octave
	defb 030h,010h,070h,040h,000h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 040h,010h
	defb 0d1h                      ; octave
	defb 0a0h,070h,0a0h
	defb 0fdh                      ; jump
	defw song_81_loop_2
; A68Dh. Song 81h, SCC 2 stream.
song_81_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0c1h
	defb 0eah,006h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,008h,063h            ; pitch_env
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 04dh,060h,030h,097h
	defb 0f8h,012h                 ; wave
	defb 0efh                      ; detune_off
	defb 0edh,024h                 ; adsr_attack
	defb 0eah,00ah                 ; volume
	defb 0d3h                      ; octave
	defb 000h,030h,060h,090h
	defb 0d2h                      ; octave
	defb 000h,030h,060h,090h
	defb 0d1h                      ; octave
	defb 000h,030h,060h,090h
; A6C4h. Loop or jump target in song 81h.
song_81_loop_3:
	defb 0feh,001h                 ; mode
	defb 0f1h,002h,00ah,001h,00ah  ; wave_morph
	defb 0e9h,007h                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,027h,081h       ; adsr
	defb 0d9h,0d6h,026h,003h       ; glide
	defb 0f0h,008h,044h            ; pitch_env
	defb 0d3h                      ; octave
	defb 08fh,07fh,06fh,07fh,0afh
	defb 0d2h                      ; octave
	defb 01fh,04fh
	defb 0d3h                      ; octave
	defb 07fh
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0d3h                      ; octave
	defb 08fh,07fh,06fh,07fh,0afh
	defb 0d2h                      ; octave
	defb 01fh,04fh,0afh
	defb 0fdh                      ; jump
	defw song_81_loop_3
; A6F8h. Song 81h, SCC 3 stream.
song_81_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0edh,037h                 ; adsr_attack
	defb 0ebh,087h,027h,041h       ; adsr
	defb 0f0h,008h,063h            ; pitch_env
	defb 0d4h                      ; octave
	defb 015h,000h
	defb 0d5h                      ; octave
	defb 0b0h,0a7h,0a0h,0b0h
	defb 0d4h                      ; octave
	defb 0e9h,00eh                 ; tempo
	defb 00ch
; A715h. Loop or jump target in song 81h.
song_81_loop_4:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_scc3
	defb 0e9h,007h                 ; tempo
	defb 0eeh,084h                 ; detune
	defb 0eah,008h                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,017h,0d1h       ; adsr
	defb 0d9h,0d6h,026h,003h       ; glide
	defb 0f0h,008h,063h            ; pitch_env
	defb 0d3h                      ; octave
	defb 08fh,07fh,06fh,07fh,0afh
	defb 0d2h                      ; octave
	defb 01fh,04fh
	defb 0d3h                      ; octave
	defb 07fh
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0d3h                      ; octave
	defb 08fh,07fh,06fh,07fh,0afh
	defb 0d2h                      ; octave
	defb 01fh,04fh,0afh
	defb 0fdh                      ; jump
	defw song_81_loop_4
; A748h. Song 81h, SCC 4 stream.
song_81_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,087h,027h,061h       ; adsr
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,008h,043h            ; pitch_env
	defb 0d2h                      ; octave
	defb 010h
	defb 0d3h                      ; octave
	defb 0a0h
	defb 0d2h                      ; octave
	defb 04dh,060h,030h,095h
	defb 0d1h                      ; octave
	defb 030h,020h,09dh
; A769h. Loop or jump target in song 81h.
song_81_loop_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,00ah,047h,003h       ; adsr
	defb 0d7h,020h,002h            ; slide_down
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 001h
	defb 0fbh,020h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 0a1h
	defb 0fbh,020h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 001h
	defb 0fbh,020h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d5h                      ; octave
	defb 0a1h
	defb 0fbh,019h                 ; repeat
	defb 0d4h                      ; octave
	defb 043h,011h,073h,041h,0a1h
	defb 0fdh                      ; jump
	defw song_81_loop_5
; A799h. Song 81h, SCC 5 stream.
song_81_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,018h                 ; adsr_attack
	defb 0ebh,087h,027h,061h       ; adsr
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,008h,043h            ; pitch_env
	defb 0d3h                      ; octave
	defb 070h,070h,07dh
	defb 0d2h                      ; octave
	defb 000h,000h,005h,090h,090h,09dh
	defb 0d8h                      ; slide_off
	defb 0dch                      ; min_volume_off
	defb 0f0h,000h                 ; pitch_env
; A7BCh. Loop or jump target in song 81h.
song_81_loop_6:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,007h                 ; tempo
	defb 0eah,004h                 ; volume
	defb 0ebh,00fh,0eah,001h       ; adsr
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 000h,010h,020h,030h,000h,010h,020h,030h
	defb 000h,010h,020h,030h,000h,010h,020h,030h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0a0h,0b0h
	defb 0d0h                      ; octave
	defb 000h,010h
	defb 0fbh,010h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0e9h,007h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 000h,010h,020h,030h,000h,010h,020h,030h
	defb 000h,010h,020h,030h,000h,010h,020h,030h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0d1h                      ; octave
	defb 0a0h,0b0h
	defb 0d0h                      ; octave
	defb 000h,010h
	defb 0fbh,00ch                 ; repeat
	defb 0d0h                      ; octave
	defb 030h,010h,070h,040h,000h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 000h
	defb 0d1h                      ; octave
	defb 0a0h
	defb 0d0h                      ; octave
	defb 040h,010h
	defb 0d1h                      ; octave
	defb 0a0h,070h,0a0h
	defb 0d0h                      ; octave
	defb 010h
	defb 0d1h                      ; octave
	defb 070h,0a0h
	defb 0fdh                      ; jump
	defw song_81_loop_6
; A821h. Song 83h, PSG A stream.
song_83_psg_a:
	defb 0feh,001h                 ; mode
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,002h,036h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,00ah                 ; volume
	defb 0d5h                      ; octave
; A82Ch. Loop or jump target in song 83h.
song_83_loop_1:
	defb 00fh
	defb 0fdh                      ; jump
	defw song_83_loop_1
; A830h. Song 83h, PSG B stream.
song_83_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,001h                 ; tempo
	defb 0c4h
	defb 0eah,005h                 ; volume
	defb 0ebh,027h,0f0h,000h       ; adsr
	defb 0d0h                      ; octave
; A83Ch. Loop or jump target in song 83h.
song_83_loop_2:
	defb 074h,004h,014h,064h,004h,014h
	defb 0fdh                      ; jump
	defw song_83_loop_2
; A845h. Song 83h, SCC 2 stream.
song_83_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,094h,015h,001h,00ah  ; wave_morph
	defb 0f3h,001h                 ; morph_once
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,002h,035h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
; A857h. Loop or jump target in song 83h.
song_83_loop_3:
	defb 00fh
	defb 0fdh                      ; jump
	defw song_83_loop_3
; A85Bh. Song 83h, SCC 3 stream.
song_83_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_scc3
	defb 0f3h,001h                 ; morph_once
	defb 0e9h,00ah                 ; tempo
	defb 0eeh,08fh                 ; detune
	defb 0f0h,002h,035h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,00ah                 ; volume
	defb 0d4h                      ; octave
; A86Ch. Loop or jump target in song 83h.
song_83_loop_4:
	defb 00fh
	defb 0fdh                      ; jump
	defw song_83_loop_4
; A870h. Song 83h, SCC 4 stream.
song_83_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,052h                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0eah,004h                 ; volume
	defb 0ebh,009h,01bh,001h       ; adsr
	defb 0d0h                      ; octave
; A87Dh. Loop or jump target in song 83h.
song_83_loop_5:
	defb 074h,004h,014h,064h,004h,014h
	defb 0fdh                      ; jump
	defw song_83_loop_5
; A886h. Song 83h, SCC 5 stream.
song_83_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,00fh                 ; tempo
	defb 0f0h,002h,011h            ; pitch_env
	defb 0eah,001h                 ; volume
	defb 0d0h                      ; octave
	defb 07fh
; A891h. Loop or jump target in song 83h.
song_83_loop_6:
	defb 0e9h,001h                 ; tempo
	defb 0f0h,002h,001h            ; pitch_env
	defb 0e9h,00fh                 ; tempo
	defb 07fh
	defb 0fdh                      ; jump
	defw song_83_loop_6
; A89Ch. Song A6h, PSG A stream.
song_a6_psg_a:
	defb 0feh,004h                 ; mode
	defb 0d0h                      ; octave
	defb 0e9h,006h                 ; tempo
	defb 060h,060h,060h,061h
	defb 0e9h,003h                 ; tempo
	defb 030h,030h,031h,041h,041h,041h,051h,051h
	defb 051h,061h,060h,060h,06fh
	defb 0feh,001h                 ; mode
	defb 0c9h
	defb 0ffh                      ; end
; A8B8h. Song A6h, PSG B stream.
song_a6_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c0h
	defb 0eah,008h                 ; volume
	defb 0ebh,007h,012h,004h       ; adsr
	defb 0f0h,003h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 040h,030h,020h,012h,070h,060h,050h,042h
	defb 070h,080h,090h,0abh
	defb 0ffh                      ; end
; A8D6h. Song A6h, PSG C stream.
song_a6_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c0h
	defb 0eah,008h                 ; volume
	defb 0ebh,007h,012h,004h       ; adsr
	defb 0f0h,003h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 010h,000h
	defb 0d2h                      ; octave
	defb 0b0h,0a2h
	defb 0d1h                      ; octave
	defb 040h,030h,020h,012h,040h,050h,060h,07bh
	defb 0ffh                      ; end
; A8F6h. Song A6h, SCC 1 stream.
song_a6_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,039h,037h,051h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0f0h,003h,031h            ; pitch_env
	defb 0d1h                      ; octave
	defb 040h,030h,020h,012h
	defb 0f8h,012h                 ; wave
	defb 070h,060h,050h,042h
	defb 0f8h,002h                 ; wave
	defb 070h,080h,090h,0ach
	defb 0ffh                      ; end
; A91Ah. Song A6h, SCC 2 stream.
song_a6_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f1h,0a5h,028h,001h,002h  ; wave_morph
	defb 0f3h,001h                 ; morph_once
	defb 0e9h,006h                 ; tempo
	defb 0eah,00fh                 ; volume
	defb 0ebh,039h,0a3h,003h       ; adsr
	defb 0d4h                      ; octave
	defb 040h,030h,020h
	defb 0ebh,009h,018h,051h       ; adsr
	defb 0e9h,00ch                 ; tempo
	defb 01ch
	defb 0ffh                      ; end
; A937h. Song A6h, SCC 3 stream.
song_a6_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_scc3
	defb 0e9h,006h                 ; tempo
	defb 0c1h
	defb 0eah,00bh                 ; volume
	defb 0eeh,0a0h                 ; detune
	defb 0ebh,029h,0a3h,003h       ; adsr
	defb 0d4h                      ; octave
	defb 040h,030h,020h
	defb 0ebh,009h,018h,051h       ; adsr
	defb 0e9h,00ch                 ; tempo
	defb 01bh
	defb 0ffh                      ; end
; A952h. Song A6h, SCC 4 stream.
song_a6_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,006h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,039h,037h,051h       ; adsr
	defb 0d6h,014h,001h            ; slide_up
	defb 0f0h,003h,032h            ; pitch_env
	defb 0d1h                      ; octave
	defb 010h,000h
	defb 0d2h                      ; octave
	defb 0b0h,0a2h
	defb 0f8h,012h                 ; wave
	defb 0d1h                      ; octave
	defb 040h,030h,020h,012h
	defb 0f8h,002h                 ; wave
	defb 040h,050h,060h,07ch
	defb 0ffh                      ; end
; A978h. Song A6h, SCC 5 stream.
song_a6_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,006h                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,039h,037h,051h       ; adsr
	defb 0d6h,014h,001h            ; slide_up
	defb 0f0h,003h,032h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0a0h,090h,080h,072h
	defb 0f8h,012h                 ; wave
	defb 0d1h                      ; octave
	defb 010h,000h
	defb 0d2h                      ; octave
	defb 0b0h,0a2h
	defb 0f8h,002h                 ; wave
	defb 0d1h                      ; octave
	defb 010h,020h,030h,04ch
	defb 0ffh                      ; end
; A99Dh. Song 85h, PSG A stream.
song_85_psg_a:
	defb 0feh,002h                 ; mode
	defb 0e3h,003h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 020h,040h,020h,041h,020h,042h,030h,043h
	defb 040h,044h,050h,045h,060h,046h,070h,047h
	defb 080h,048h,080h,049h,080h,04ah,070h,04bh
	defb 070h,04ch,070h,04dh,060h,04eh,060h,04fh
	defb 060h,050h,050h,051h,050h,052h,050h,053h
	defb 040h,054h,040h,055h,040h,056h,030h,057h
	defb 030h,058h,030h,059h,020h,05ah,020h,05bh
	defb 020h,05ch,020h,05dh,020h,05eh,020h,05fh
	defb 020h,060h,020h,061h,020h,062h,020h,063h
	defb 0ffh                      ; end
; A9ECh. Song 85h, PSG B stream.
song_85_psg_b:
	defb 0ffh                      ; end
; A9EDh. Song 85h, SCC 2 stream.
song_85_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f8h,015h                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,040h,010h,041h,020h,042h,030h,043h
	defb 040h,044h,050h,045h,060h,046h,070h,047h
	defb 080h,048h,080h,049h,080h,04ah,070h,04bh
	defb 070h,04ch,070h,04dh,060h,04eh,060h,04fh
	defb 060h,050h,050h,051h,050h,052h,050h,053h
	defb 040h,054h,040h,055h,040h,056h,030h,057h
	defb 030h,058h,030h,059h,020h,05ah,020h,05bh
	defb 020h,05ch,010h,05dh,010h,05eh,010h,05fh
	defb 010h,060h,000h,061h,000h,062h,000h,063h
	defb 0e0h                      ; drum_fmt
	defb 024h
	defb 0ffh                      ; end
; AA3Eh. Song 85h, SCC 3 stream.
song_85_scc_3:
	defb 0feh,002h                 ; mode
	defb 0f8h,005h                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,040h,010h,041h,020h,042h,030h,043h
	defb 040h,044h,050h,045h,060h,046h,070h,047h
	defb 080h,048h,080h,049h,080h,04ah,070h,04bh
	defb 070h,04ch,070h,04dh,060h,04eh,060h,04fh
	defb 060h,050h,050h,051h,050h,052h,050h,053h
	defb 040h,054h,040h,055h,040h,056h,030h,057h
	defb 030h,058h,030h,059h,020h,05ah,020h,05bh
	defb 020h,05ch,010h,05dh,010h,05eh,010h,05fh
	defb 010h,060h,000h,061h,000h,062h,000h,063h
	defb 0e0h                      ; drum_fmt
	defb 022h
	defb 0ffh                      ; end
; AA91h. Song 85h, SCC 4 stream.
song_85_scc_4:
	defb 0feh,002h                 ; mode
	defb 0f8h,01ah                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,040h,010h,041h,020h,042h,030h,043h
	defb 040h,044h,050h,045h,060h,046h,070h,047h
	defb 080h,048h,080h,049h,080h,04ah,070h,04bh
	defb 070h,04ch,070h,04dh,060h,04eh,060h,04fh
	defb 060h,050h,050h,051h,050h,052h,050h,053h
	defb 040h,054h,040h,055h,040h,056h,030h,057h
	defb 030h,058h,030h,059h,020h,05ah,020h,05bh
	defb 020h,05ch,010h,05dh,010h,05eh,010h,05fh
	defb 010h,060h,000h,061h,000h,062h,000h,063h
	defb 0e0h                      ; drum_fmt
	defb 01eh
	defb 0ffh                      ; end
; AAE4h. Song 85h, SCC 5 stream.
song_85_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f8h,01ah                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 008h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,040h,010h,041h,020h,042h,030h,043h
	defb 040h,044h,050h,045h,060h,046h,070h,047h
	defb 080h,048h,080h,049h,080h,04ah,070h,04bh
	defb 070h,04ch,070h,04dh,060h,04eh,060h,04fh
	defb 060h,050h,050h,051h,050h,052h,050h,053h
	defb 040h,054h,040h,055h,040h,056h,030h,057h
	defb 030h,058h,030h,059h,020h,05ah,020h,05bh
	defb 020h,05ch,010h,05dh,010h,05eh,010h,05fh
	defb 010h,060h,000h,061h,000h,062h,000h,063h
	defb 0e0h                      ; drum_fmt
	defb 01ch
	defb 0ffh                      ; end
; AB37h. Song 86h, PSG A stream.
song_86_psg_a:
	defb 0f9h                      ; call
	defw song_94_psg_a
	defb 0ffh                      ; end
; AB3Bh. Song 86h, PSG B stream.
song_86_psg_b:
	defb 0f9h                      ; call
	defw song_94_psg_b
	defb 0ffh                      ; end
; AB3Fh. Song 86h, SCC 2 stream.
song_86_scc_2:
	defb 0f9h                      ; call
	defw song_94_scc_1
	defb 0ffh                      ; end
; AB43h. Song 86h, SCC 3 stream.
song_86_scc_3:
	defb 0f9h                      ; call
	defw song_94_scc_2
	defb 0ffh                      ; end
; AB47h. Song 86h, SCC 4 stream.
song_86_scc_4:
	defb 0f9h                      ; call
	defw song_94_scc_3
	defb 0ffh                      ; end
; AB4Bh. Song 86h, SCC 5 stream.
song_86_scc_5:
	defb 0f9h                      ; call
	defw song_94_scc_5
	defb 0ffh                      ; end
; AB4Fh. Song 8Bh, PSG A stream.
song_8b_psg_a:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,020h,000h,021h,000h,022h,010h,023h
	defb 010h,024h,010h,025h,020h,026h,020h,027h
	defb 020h,028h,030h,029h,030h,02ah,030h,02bh
	defb 0e2h,003h                 ; drum_fmt
	defb 000h,02ch,000h,02dh,000h,02eh,000h,02fh
	defb 000h,030h,000h,031h
	defb 0ffh                      ; end
; AB7Ch. Song 8Bh, PSG B stream.
song_8b_psg_b:
	defb 0feh,002h                 ; mode
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,000h                 ; noise_period
	defb 001h
	defb 0e4h,001h                 ; noise_period
	defb 002h
	defb 0e4h,002h                 ; noise_period
	defb 003h
	defb 0e4h,003h                 ; noise_period
	defb 004h
	defb 0e4h,004h                 ; noise_period
	defb 005h
	defb 0e4h,005h                 ; noise_period
	defb 0e4h,006h                 ; noise_period
	defb 006h
	defb 0e4h,007h                 ; noise_period
	defb 007h
	defb 0e4h,008h                 ; noise_period
	defb 008h
	defb 0e4h,009h                 ; noise_period
	defb 009h
	defb 0e4h,00ah                 ; noise_period
	defb 00ah
	defb 0e4h,00bh                 ; noise_period
	defb 00ah
	defb 0e4h,00ch                 ; noise_period
	defb 00ah
	defb 0e4h,00dh                 ; noise_period
	defb 009h
	defb 0e4h,00eh                 ; noise_period
	defb 008h
	defb 0e4h,00fh                 ; noise_period
	defb 008h
	defb 0e4h,010h                 ; noise_period
	defb 008h
	defb 0e4h,011h                 ; noise_period
	defb 007h
	defb 0e4h,012h                 ; noise_period
	defb 007h
	defb 0e1h,00ah                 ; drum_fmt_noise
	defb 0e4h,013h                 ; noise_period
	defb 006h
	defb 0e4h,014h                 ; noise_period
	defb 006h
	defb 0e4h,015h                 ; noise_period
	defb 005h
	defb 0e4h,016h                 ; noise_period
	defb 005h
	defb 0e4h,017h                 ; noise_period
	defb 004h
	defb 0e4h,018h                 ; noise_period
	defb 004h
	defb 0e4h,019h                 ; noise_period
	defb 004h
	defb 0e4h,01ah                 ; noise_period
	defb 004h
	defb 0e4h,01bh                 ; noise_period
	defb 004h
	defb 0e4h,01ch                 ; noise_period
	defb 004h
	defb 0e4h,01dh                 ; noise_period
	defb 003h
	defb 0e4h,01eh                 ; noise_period
	defb 002h
	defb 0e4h,01fh                 ; noise_period
	defb 001h,000h
	defb 0ffh                      ; end
; ABE3h. Song 8Bh, SCC 2 stream.
song_8b_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,020h,010h,021h,020h,022h,030h,023h
	defb 040h,024h,050h,025h,060h,026h,070h,027h
	defb 080h,028h,090h,029h,0a0h,02ah,0b0h,02bh
	defb 0e2h,003h                 ; drum_fmt
	defb 000h,02ch,000h,02dh,000h,02eh,000h,02fh
	defb 000h,030h,000h,031h
	defb 0ffh                      ; end
; AC11h. Song 8Bh, SCC 3 stream.
song_8b_scc_3:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 009h
	defb 0f8h,002h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c3h,020h,0a2h,034h,0a1h,060h,0a1h,020h
	defb 0a0h,0f0h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0e2h,001h                 ; drum_fmt
	defb 043h,020h,042h,034h,041h,060h,041h,020h
	defb 040h,0f0h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0e2h,001h                 ; drum_fmt
	defb 023h,020h,022h,034h,021h,060h,021h,020h
	defb 020h,0f0h
	defb 0e0h                      ; drum_fmt
	defb 004h
	defb 0e2h,001h                 ; drum_fmt
	defb 003h,020h,002h,034h,001h,060h,001h,020h
	defb 000h,0f0h
	defb 0ffh                      ; end
; AC4Eh. Song 8Bh, SCC 4 stream.
song_8b_scc_4:
	defb 0feh,002h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 006h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,020h,010h,021h,020h,022h,030h,023h
	defb 040h,024h,050h,025h,060h,026h,070h,027h
	defb 080h,028h,090h,029h,0a0h,02ah,0b0h,02bh
	defb 0e2h,003h                 ; drum_fmt
	defb 000h,02ch,000h,02dh,000h,02eh,000h,02fh
	defb 000h,030h,000h,031h
	defb 0ffh                      ; end
; AC7Eh. Song 8Bh, SCC 5 stream.
song_8b_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0e0h                      ; drum_fmt
	defb 009h
	defb 0e2h,002h                 ; drum_fmt
	defb 000h,020h,010h,021h,020h,022h,030h,023h
	defb 040h,024h,050h,025h,060h,026h,070h,027h
	defb 080h,028h,090h,029h,0a0h,02ah,0b0h,02bh
	defb 0e2h,003h                 ; drum_fmt
	defb 000h,02ch,000h,02dh,000h,02eh,000h,02fh
	defb 000h,030h,000h,031h
	defb 0ffh                      ; end
; ACAEh. Song 87h, PSG A stream.
song_87_psg_a:
	defb 0feh,002h                 ; mode
	defb 0e3h,001h                 ; drum_fmt_noise
	defb 0e4h,014h                 ; noise_period
	defb 0a0h,020h,060h,014h
	defb 0e2h,001h                 ; drum_fmt
	defb 0a3h,015h,0a2h,026h,093h,09fh,084h,01dh
	defb 082h,059h,086h,0bdh,087h,03dh,086h,0b6h
	defb 089h,09eh,085h,0e9h,08bh,0e9h,086h,0ceh
	defb 08ch,034h,08dh,0b6h,08eh,09eh,043h,09fh
	defb 044h,01dh,042h,059h,046h,0bdh,047h,03dh
	defb 046h,0b6h,049h,09eh,045h,0e9h,04bh,0e9h
	defb 046h,0ceh,04ch,034h
	defb 0ffh                      ; end
; ACEFh. Song 87h, PSG B stream.
song_87_psg_b:
	defb 0feh,002h                 ; mode
	defb 0e2h,001h                 ; drum_fmt
	defb 060h,010h,040h,014h,040h,015h,040h,016h
	defb 040h,01fh,030h,01dh,030h,019h,030h,01dh
	defb 030h,00dh,030h,016h,030h,01eh,020h,019h
	defb 020h,019h,020h,01eh,020h,014h,020h,016h
	defb 020h,01eh,010h,01fh,010h,01dh,010h,019h
	defb 010h,01dh,000h,01dh,000h,016h,000h,01eh
	defb 000h,019h,000h,019h,000h,01eh,000h,014h
	defb 0ffh                      ; end
; AD2Ch. Song 87h, SCC 2 stream.
song_87_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c2h,010h,0c4h,000h
; AD37h. Song 87h, SCC 3 stream.
song_87_scc_3:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f9h                      ; call
	defw song_87_phrase_1
; AD40h. Song 87h, SCC 4 stream.
song_87_scc_4:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c0h,0d0h,0c1h,000h
; AD4Ah. Song 87h, SCC 5 stream.
song_87_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f8h,014h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0c1h,0a0h,0c2h,040h,0c5h,000h,0c7h,000h
; AD58h. Phrase called (F9h) by song 87h. Ends with FAh (return).
song_87_phrase_1:
	defb 0c3h,015h,0c2h,026h,0b3h,09fh,0a4h,01dh
	defb 0a2h,059h,0a6h,0bdh,0a7h,03dh,0a6h,0b6h
	defb 0a9h,09eh,0a5h,0e9h,0abh,0e9h,0a6h,0ceh
	defb 0ach,034h,0adh,0b6h,0aeh,09eh,023h,09fh
	defb 024h,01dh,022h,059h,026h,0bdh,027h,03dh
	defb 026h,0b6h,029h,09eh,025h,0e9h,02bh,0e9h
	defb 026h,0ceh,02ch,034h,02dh,0b6h,02eh,09eh
	defb 002h,059h,006h,0bdh,007h,03dh,006h,0b6h
	defb 009h,09eh,005h,0e9h,00bh,0e9h,006h,0ceh
	defb 00ch,034h,00dh,0b6h,00eh,09eh
	defb 0ffh                      ; end
; ADA7h. Song 88h, PSG A stream. The anthem (song 82h) as a ruined tape plays it: the same notes, with the SCC channels detuned and sliding.
song_88_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,004h                 ; tempo
	defb 0d1h                      ; octave
	defb 097h
	defb 0f5h                      ; mark
	defb 060h,060h,060h,060h,060h,060h,060h,060h
	defb 070h,070h,070h,070h,070h,070h,070h,070h
	defb 083h,063h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 061h,061h,062h,060h,071h,072h,070h,071h
	defb 083h,063h
	defb 0fbh,003h                 ; repeat
	defb 0e9h,009h                 ; tempo
	defb 073h,087h
	defb 0feh,001h                 ; mode
	defb 0e9h,004h                 ; tempo
	defb 0f5h                      ; mark
	defb 0c0h
	defb 0fbh,019h                 ; repeat
	defb 0cfh
	defb 0ffh                      ; end
; ADDDh. Song 88h, PSG B stream.
song_88_psg_b:
	defb 0ffh                      ; end
; ADDEh. Song 88h, SCC 2 stream.
song_88_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,002h                 ; wave
	defb 0d6h,030h,006h            ; slide_up
	defb 0e9h,008h                 ; tempo
	defb 0f0h,007h,01fh            ; pitch_env
	defb 0eah,008h                 ; volume
	defb 0ebh,009h,027h,091h       ; adsr
	defb 0d4h                      ; octave
	defb 0b3h,077h,093h
	defb 0d3h                      ; octave
	defb 007h
	defb 0d4h                      ; octave
	defb 0b3h,097h,073h,067h
	defb 0d3h                      ; octave
	defb 0eeh,088h                 ; detune
	defb 023h,077h
	defb 0eeh,090h                 ; detune
	defb 063h
	defb 0eeh,0a0h                 ; detune
	defb 047h
	defb 0eeh,0b0h                 ; detune
	defb 023h
	defb 0eeh,0c0h                 ; detune
	defb 003h
	defb 0eeh,0d0h                 ; detune
	defb 0e9h,009h                 ; tempo
	defb 003h
	defb 0d6h,001h,040h            ; slide_up
	defb 0eeh,0e0h                 ; detune
	defb 0d4h                      ; octave
	defb 093h
	defb 0eeh,0f0h                 ; detune
	defb 07fh
	defb 0ffh                      ; end
; AE1Dh. Song 88h, SCC 3 stream.
song_88_scc_3:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,001h,031h            ; pitch_env
	defb 0d6h,004h,002h            ; slide_up
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,016h,091h       ; adsr
	defb 0d3h                      ; octave
	defb 073h
	defb 0d2h                      ; octave
	defb 027h,023h,005h,021h,023h
	defb 0d6h,020h,010h            ; slide_up
	defb 0f0h,001h,015h            ; pitch_env
	defb 045h,041h,041h,021h,023h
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
; AE54h. Song 88h, SCC 4 stream.
song_88_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,008h                 ; tempo
	defb 0f0h,001h,032h            ; pitch_env
	defb 0d6h,004h,002h            ; slide_up
	defb 0eah,007h                 ; volume
	defb 0ebh,00ah,016h,091h       ; adsr
	defb 0d2h                      ; octave
	defb 023h,077h,063h
	defb 0f0h,001h,014h            ; pitch_env
	defb 0d6h,004h,004h            ; slide_up
	defb 045h,061h,073h
	defb 0eeh,090h                 ; detune
	defb 095h,0b1h,091h,071h,063h,023h,023h,0b7h
	defb 0d6h,010h,020h            ; slide_up
	defb 093h,075h,061h,073h,093h
	defb 0e9h,009h                 ; tempo
	defb 043h,063h,07fh
	defb 0ffh                      ; end
; AE8Bh. Song 88h, SCC 5 stream.
song_88_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,002h                 ; wave
	defb 0e9h,009h                 ; tempo
	defb 0c1h
	defb 0e9h,008h                 ; tempo
	defb 0eeh,090h                 ; detune
	defb 0f0h,001h,033h            ; pitch_env
	defb 0d6h,004h,002h            ; slide_up
	defb 0eah,004h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,087h,013h,0f1h       ; adsr
	defb 0d2h                      ; octave
	defb 023h,077h,063h,045h,061h
	defb 0d6h,004h,00ah            ; slide_up
	defb 073h,095h,0b1h,091h,071h,063h,023h,023h
	defb 0b7h,093h,075h,061h,073h,093h
	defb 0e9h,009h                 ; tempo
	defb 043h,063h,07ch
	defb 0ffh                      ; end
; AEC1h. Song 95h, PSG A stream. Also the stream of 7 other channel(s).
song_95_psg_a:
	defb 0ffh                      ; end
; AEC2h. Song 94h, PSG A stream.
song_94_psg_a:
	defb 0feh,002h                 ; mode
	defb 0e2h,00ah                 ; drum_fmt
	defb 0c7h,000h
	defb 0e1h,002h                 ; drum_fmt_noise
	defb 0e4h,01fh                 ; noise_period
	defb 00ch
	defb 0e4h,01eh                 ; noise_period
	defb 00bh
	defb 0e4h,01dh                 ; noise_period
	defb 00bh
	defb 0e4h,01ch                 ; noise_period
	defb 00bh
	defb 0e4h,01fh                 ; noise_period
	defb 00bh
	defb 0e4h,019h                 ; noise_period
	defb 00ch
	defb 0e4h,01fh                 ; noise_period
	defb 00bh
	defb 0e4h,01dh                 ; noise_period
	defb 00ah
	defb 0e4h,01fh                 ; noise_period
	defb 009h
	defb 0e3h,002h                 ; drum_fmt_noise
	defb 090h,060h,090h,040h,090h,010h,090h,003h
	defb 090h,040h
	defb 0f5h                      ; mark
	defb 090h,042h,090h,021h,090h,020h,000h,090h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 070h,012h,020h,021h,070h,021h,090h,010h
	defb 000h,090h,080h,020h
	defb 0fbh,003h                 ; repeat
	defb 0f5h                      ; mark
	defb 050h,012h,020h,021h,050h,021h,040h,010h
	defb 000h,090h,032h,000h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 040h,020h,020h,010h,030h,020h,030h,020h
	defb 000h,090h,023h,003h,056h,000h
	defb 0fbh,003h                 ; repeat
	defb 0e0h                      ; drum_fmt
	defb 030h
	defb 0ffh                      ; end
; AF2Eh. Song 94h, PSG B stream.
song_94_psg_b:
	defb 0feh,002h                 ; mode
	defb 0e2h,002h                 ; drum_fmt
	defb 0c1h,0c0h,0c2h,0a0h,0c4h,000h,0c6h,000h
	defb 0c7h,000h,0a1h,0a0h,0a2h,080h,0a3h,0e0h
	defb 0a5h,0e0h,0a6h,0e0h,081h,080h,082h,060h
	defb 083h,0b0h,085h,0b0h,086h,0b0h,061h,080h
	defb 062h,060h,063h,0b0h,065h,0b0h,066h,0b0h
	defb 041h,080h,042h,060h,043h,0b0h,045h,0b0h
	defb 046h,0b0h,021h,080h,022h,060h,023h,0b0h
	defb 025h,0b0h,026h,0b0h,001h,080h,002h,060h
	defb 003h,0b0h,005h,0b0h,006h,0b0h
	defb 0ffh                      ; end
; AF79h. Song 94h, PSG C stream.
song_94_psg_c:
	defb 0feh,002h                 ; mode
	defb 0e0h                      ; drum_fmt
	defb 002h
	defb 0e2h,003h                 ; drum_fmt
	defb 0c1h,0c0h,0c2h,0a0h,0c4h,000h,0c6h,000h
	defb 0c7h,000h,0a1h,0a0h,0a2h,080h,0a3h,0e0h
	defb 0a5h,0e0h,0a6h,0e0h,081h,080h,082h,060h
	defb 083h,0b0h,085h,0b0h,086h,0b0h,061h,080h
	defb 062h,060h,063h,0b0h,065h,0b0h,066h,0b0h
	defb 041h,080h,042h,060h,043h,0b0h,045h,0b0h
	defb 046h,0b0h,021h,080h,022h,060h,023h,0b0h
	defb 025h,0b0h,026h,0b0h,001h,080h,002h,060h
	defb 003h,0b0h,005h,0b0h,006h,0b0h
	defb 0ffh                      ; end
; AFC6h. Song 94h, SCC 1 stream.
song_94_scc_1:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0f5h                      ; mark
	defb 0e2h,003h                 ; drum_fmt
	defb 0c5h,000h,0c8h,000h,0c9h,000h
	defb 0e2h,001h                 ; drum_fmt
	defb 064h,000h
	defb 0fbh,003h                 ; repeat
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 000h,050h,0a6h,000h,0a2h,000h,0a3h,000h
	defb 0a4h,000h,0a5h,000h,0a6h,000h
	defb 0fbh,006h                 ; repeat
	defb 0f5h                      ; mark
	defb 0c4h,0f0h,0c1h,0f0h,0c6h,0f0h,0c3h,0f0h
	defb 0c8h,0f0h,0c3h,0f0h,0c5h,0f0h,0c7h,0f0h
	defb 0c5h,0f0h,0c6h,0f0h,0c7h,0f0h,0cah,0f0h
	defb 0c8h,0f0h,0c9h,0f0h,0ceh,0f0h
	defb 0fbh,002h                 ; repeat
	defb 0f5h                      ; mark
	defb 0a1h,0d0h,0afh,0d0h,0a3h,0d0h,0a4h,0d0h
	defb 0a8h,0d0h,0a6h,0d0h,0a7h,0d0h,0a8h,0d0h
	defb 0a9h,0d0h,0aah,0d0h,0abh,0d0h,0ach,0d0h
	defb 0adh,0d0h,0aeh,0d0h
	defb 0fbh,004h                 ; repeat
	defb 083h,0e0h,084h,0e0h,085h,0e0h,086h,0e0h
	defb 087h,0e0h,088h,0e0h,089h,0e0h,08ah,0e0h
	defb 08bh,0e0h,08ch,0e0h,08dh,0b0h,08eh,0e0h
	defb 08fh,0e0h
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 064h,0e0h,065h,0e0h,066h,0e0h,067h,0e0h
	defb 068h,0e0h,069h,0e0h,06ah,0e0h,06bh,0e0h
	defb 06ch,0e0h,06eh,0d0h,06eh,0e0h,06fh,0e0h
	defb 045h,0e0h,046h,0e0h,047h,0e0h,048h,0e0h
	defb 049h,0e0h,04ah,0e0h,04bh,0e0h,04ch,0e0h
	defb 04dh,0e0h,04eh,0e0h,04fh,0e0h,025h,0e0h
	defb 026h,0e0h,027h,0e0h,028h,0e0h,029h,0e0h
	defb 02ah,0e0h,02bh,0e0h,02ch,0e0h,02dh,0e0h
	defb 02eh,0e0h,02fh,0e0h,005h,0e0h,006h,0e0h
	defb 007h,0e0h,008h,0e0h,009h,0e0h,00ah,0e0h
	defb 00bh,0e0h,00ch,0e0h,00dh,0e0h,00eh,0e0h
	defb 00fh,0e0h
	defb 0ffh                      ; end
; B0A7h. Song 94h, SCC 2 stream.
song_94_scc_2:
	defb 0feh,002h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,026h                 ; wave
	defb 0f5h                      ; mark
	defb 0e2h,003h                 ; drum_fmt
	defb 0c8h,000h,0c5h,000h,0c6h,000h,0c7h,000h
	defb 0e2h,001h                 ; drum_fmt
	defb 0c8h,000h
	defb 0fbh,004h                 ; repeat
	defb 0e2h,004h                 ; drum_fmt
	defb 0c5h,050h,0c6h,000h,0c7h,000h,0c8h,000h
	defb 0c9h,000h,0cah,000h,0cbh,000h,0a7h,0f0h
	defb 0a8h,0f0h,0a9h,0f0h,0aah,0f0h,0abh,0f0h
	defb 0ach,0f0h,0adh,0f0h,0aeh,0f0h,089h,0d0h
	defb 08ah,0d0h,08bh,0d0h,08ch,0d0h,08dh,0d0h
	defb 08eh,0d0h,069h,0e0h,06ah,0e0h,06bh,0e0h
	defb 06ch,0e0h,06dh,0e0h,06eh,0e0h,06fh,0e0h
	defb 04bh,0e0h,04ch,0e0h,04dh,0e0h,04eh,0e0h
	defb 04fh,0e0h,00ah,0e0h,00bh,0e0h,00ch,0e0h
	defb 0ffh                      ; end
; B108h. Song 94h, SCC 3 stream.
song_94_scc_3:
	defb 0feh,002h                 ; mode
	defb 0f8h,027h                 ; wave
	defb 0e2h,001h                 ; drum_fmt
	defb 0f5h                      ; mark
	defb 0c5h,030h,002h,040h,0c7h,090h,009h,030h
	defb 0c4h,000h,074h,099h
	defb 0fbh,009h                 ; repeat
	defb 0f5h                      ; mark
	defb 0e2h,002h                 ; drum_fmt
	defb 0c5h,000h,0c6h,000h,0c7h,000h
	defb 0e2h,001h                 ; drum_fmt
	defb 0c8h,000h
	defb 0fbh,007h                 ; repeat
	defb 0e2h,003h                 ; drum_fmt
	defb 0c5h,050h,0c6h,000h,0c7h,000h,0c8h,000h
	defb 0c9h,000h,0cah,000h,0cbh,000h,0a7h,0f0h
	defb 0a8h,0f0h,0a9h,0f0h,0aah,0f0h,0abh,0f0h
	defb 0ach,0f0h,0adh,0f0h,0aeh,0f0h,089h,0d0h
	defb 08ah,0d0h,08bh,0d0h,08ch,0d0h,08dh,0d0h
	defb 08eh,0d0h,069h,0e0h,06ah,0e0h,06bh,0e0h
	defb 06ch,0e0h,06dh,0e0h,06eh,0e0h,06fh,0e0h
	defb 04bh,0e0h,04ch,0e0h,04dh,0e0h,04eh,0e0h
	defb 04fh,0e0h,00ah,0e0h,00bh,0e0h,00ch,0e0h
	defb 0ffh                      ; end
; B177h. Song 94h, SCC 4 stream.
song_94_scc_4:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0f5h                      ; mark
	defb 0e2h,003h                 ; drum_fmt
	defb 0c4h,050h,0c6h,000h,0c7h,000h
	defb 0e2h,001h                 ; drum_fmt
	defb 0c3h,050h
	defb 0fbh,008h                 ; repeat
	defb 0e2h,002h                 ; drum_fmt
	defb 0c5h,050h,0c6h,000h,0c7h,000h,0c8h,000h
	defb 0c8h,000h,0cah,000h,0c4h,000h,0a7h,0f0h
	defb 0a4h,0f0h,0a6h,0f0h,0aah,0f0h,0a4h,0f0h
	defb 0ach,0f0h,0a5h,0f0h,0a4h,0f0h,089h,0d0h
	defb 086h,0d0h,08bh,0d0h,085h,0d0h,08dh,0d0h
	defb 086h,0d0h,069h,0e0h,066h,0e0h,065h,0e0h
	defb 06ch,0e0h,06dh,040h,063h,0e0h,066h,0e0h
	defb 04bh,0e0h,045h,0e0h,046h,0e0h,047h,0e0h
	defb 046h,0e0h,007h,0e0h,006h,0e0h,008h,0e0h
	defb 0ffh                      ; end
; B1D5h. Song 94h, SCC 5 stream.
song_94_scc_5:
	defb 0feh,002h                 ; mode
	defb 0f8h,028h                 ; wave
	defb 0e2h,003h                 ; drum_fmt
	defb 0c4h,050h,0c5h,000h,0c6h,000h
	defb 0e2h,001h                 ; drum_fmt
	defb 0c7h,000h
	defb 0e2h,002h                 ; drum_fmt
	defb 0c4h,050h,0c5h,000h,0c6h,000h,0c7h,000h
	defb 0c7h,080h,0c9h,000h,0c3h,000h,0a6h,0f0h
	defb 0a3h,0f0h,0a5h,0f0h,0a9h,0f0h,0a3h,0f0h
	defb 0abh,0f0h,0a4h,0f0h,0a3h,0f0h,088h,0d0h
	defb 085h,0d0h,08ah,0d0h,084h,0d0h,08ch,0d0h
	defb 085h,0d0h,065h,0e0h,065h,0e0h,064h,0e0h
	defb 06bh,0e0h,06ch,040h,065h,0e0h,065h,0e0h
	defb 064h,0e0h,06bh,0e0h,06ch,0e0h,065h,0e0h
	defb 067h,0e0h,04ah,0e0h,044h,0e0h,045h,0e0h
	defb 046h,0e0h,045h,0e0h,006h,0e0h,005h,0e0h
	defb 007h,0e0h
	defb 0ffh                      ; end
; B23Ah. Song 9Dh, PSG A stream.
song_9d_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0a7h,0a7h,0a7h,007h
	defb 0fbh,004h                 ; repeat
; B245h. Loop or jump target in song 9Dh.
song_9d_loop_1:
	defb 0feh,004h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0d0h                      ; octave
	defb 0a7h,075h,000h,01eh,021h,000h,0a6h,075h
	defb 000h,01eh,021h,000h,0a6h,075h,000h,01eh
	defb 021h,000h,0a6h,075h,000h,000h,070h,070h
	defb 000h,0a0h,000h,0a5h,0a0h,020h,070h,070h
	defb 070h
	defb 0feh,004h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0a7h,007h,0a7h,007h
	defb 0fbh,002h                 ; repeat
	defb 0feh,004h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0a7h,007h,0a7h,007h,0a7h,007h,0a7h,004h
	defb 070h
	defb 0d1h                      ; octave
	defb 001h
	defb 0fdh                      ; jump
	defw song_9d_loop_1
; B288h. Song 9Dh, PSG B stream.
song_9d_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0cfh
	defb 0fbh,008h                 ; repeat
; B290h. Loop or jump target in song 9Dh.
song_9d_loop_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,082h                 ; detune
	defb 0c1h
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0f0h,009h,024h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0afh,0afh,08fh,08fh,0afh,0afh,08fh,08fh
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,084h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 08fh,08fh,08fh,08fh
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,084h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0d4h                      ; octave
	defb 08fh,08fh,08fh,08dh
	defb 0fdh                      ; jump
	defw song_9d_loop_2
; B2CEh. Song 9Dh, PSG C stream.
song_9d_psg_c:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0cfh
	defb 0fbh,008h                 ; repeat
; B2D6h. Loop or jump target in song 9Dh.
song_9d_loop_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,088h                 ; detune
	defb 0f5h                      ; mark
	defb 0eah,009h                 ; volume
	defb 0edh,072h                 ; adsr_attack
	defb 0ebh,087h,017h,0f1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0d4h                      ; octave
	defb 07fh
	defb 0eah,003h                 ; volume
	defb 07fh
	defb 0eah,009h                 ; volume
	defb 05fh
	defb 0eah,003h                 ; volume
	defb 05fh
	defb 0fbh,002h                 ; repeat
	defb 0efh                      ; detune_off
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,004h                 ; detune
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0d4h                      ; octave
	defb 08fh,08fh,08fh,08fh
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,004h                 ; detune
	defb 0eah,004h                 ; volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 08fh,08fh,08fh,08fh
	defb 0fdh                      ; jump
	defw song_9d_loop_3
; B31Eh. Song 9Dh, SCC 1 stream.
song_9d_scc_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,091h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d4h                      ; octave
	defb 007h
	defb 0d5h                      ; octave
	defb 0a7h,08fh
	defb 0fbh,004h                 ; repeat
; B337h. Loop or jump target in song 9Dh.
song_9d_loop_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0f5h                      ; mark
	defb 0eah,00eh                 ; volume
	defb 0edh,075h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,004h                 ; min_volume
	defb 0d4h                      ; octave
	defb 07fh
	defb 0eah,004h                 ; volume
	defb 07fh
	defb 0eah,00fh                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0f1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 05fh
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 05fh
	defb 0fbh,002h                 ; repeat
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,019h,037h,0a1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0d5h                      ; octave
	defb 08fh,08fh,08fh,08fh
	defb 0feh,001h                 ; mode
	defb 0f8h,04bh                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00eh                 ; volume
	defb 0ebh,019h,037h,0a1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0d5h                      ; octave
	defb 08fh,08fh,08fh,08fh
	defb 0fdh                      ; jump
	defw song_9d_loop_4
; B38Eh. Song 9Dh, SCC 2 stream.
song_9d_scc_2:
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,047h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,032h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,009h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 05bh
	defb 0edh,027h                 ; adsr_attack
	defb 031h,051h,07fh
	defb 0edh,032h                 ; adsr_attack
	defb 05bh
	defb 0edh,027h                 ; adsr_attack
	defb 031h,051h
	defb 0d1h                      ; octave
	defb 00bh
	defb 0d2h                      ; octave
	defb 0a3h,079h,051h,071h,0a1h
	defb 0d1h                      ; octave
	defb 00dh,021h
	defb 0e9h,004h                 ; tempo
	defb 037h,027h
	defb 0d2h                      ; octave
	defb 0a7h
	defb 0d1h                      ; octave
	defb 007h
	defb 0d2h                      ; octave
	defb 077h,057h
	defb 0e9h,00ch                 ; tempo
	defb 07bh,083h
; B3CDh. Loop or jump target in song 9Dh.
song_9d_loop_5:
	defb 0feh,001h                 ; mode
	defb 0f1h,04bh,00dh,001h,008h  ; wave_morph
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,055h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,004h                 ; min_volume
	defb 0f0h,009h,051h            ; pitch_env
	defb 0d2h                      ; octave
	defb 0afh
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0f0h,009h,002h            ; pitch_env
	defb 0d8h                      ; slide_off
	defb 0e9h,00ch                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 0a3h
	defb 0f0h,009h,051h            ; pitch_env
	defb 0f1h,04bh,00dh,001h,00fh  ; wave_morph
	defb 0eah,00ch                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0a3h,093h,073h,00fh
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0f0h,009h,002h            ; pitch_env
	defb 0e9h,00ch                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,004h                 ; volume
	defb 007h
	defb 0f0h,009h,051h            ; pitch_env
	defb 0f1h,04bh,00dh,001h,018h  ; wave_morph
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0eah,00ch                 ; volume
	defb 023h,033h
	defb 0edh,037h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0dbh,004h                 ; min_volume
	defb 0d2h                      ; octave
	defb 0afh
	defb 0e9h,001h                 ; tempo
	defb 0f0h,009h,002h            ; pitch_env
	defb 0e9h,00ch                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,003h                 ; volume
	defb 0a3h
	defb 0f1h,04bh,00dh,001h,018h  ; wave_morph
	defb 0f0h,009h,051h            ; pitch_env
	defb 0eah,00ch                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0a3h,093h,073h
	defb 0d1h                      ; octave
	defb 025h,00fh
	defb 0e9h,001h                 ; tempo
	defb 0f0h,009h,002h            ; pitch_env
	defb 0e9h,00ch                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,00dh                 ; wave
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 001h
	defb 0f0h,009h,051h            ; pitch_env
	defb 0f1h,04bh,00dh,001h,018h  ; wave_morph
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0eah,00ch                 ; volume
	defb 023h,033h
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,024h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,009h,041h            ; pitch_env
	defb 0d1h                      ; octave
	defb 030h,050h,00fh
	defb 0e9h,001h                 ; tempo
	defb 0f0h,009h,002h            ; pitch_env
	defb 0e9h,00ch                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 005h
	defb 0f0h,009h,041h            ; pitch_env
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0eah,00ch                 ; volume
	defb 0d1h                      ; octave
	defb 071h,050h,072h,000h,020h,030h,050h,00fh
	defb 0e9h,001h                 ; tempo
	defb 0f0h,009h,002h            ; pitch_env
	defb 0e9h,00ch                 ; tempo
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 00bh
	defb 0f0h,009h,041h            ; pitch_env
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0eah,00ch                 ; volume
	defb 0d1h                      ; octave
	defb 000h,020h
	defb 0feh,001h                 ; mode
	defb 0f6h                      ; morph_off
	defb 0f8h,024h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00ch                 ; volume
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,009h,041h            ; pitch_env
	defb 0d1h                      ; octave
	defb 030h,050h,00fh
	defb 0f0h,009h,002h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,002h                 ; volume
	defb 005h
	defb 0f0h,009h,041h            ; pitch_env
	defb 0edh,017h                 ; adsr_attack
	defb 0ebh,087h,037h,0c1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0eah,00ch                 ; volume
	defb 0d1h                      ; octave
	defb 071h,050h,072h,001h
	defb 0dbh,004h                 ; min_volume
	defb 0d0h                      ; octave
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0f0h,009h,001h            ; pitch_env
	defb 0eah,003h                 ; volume
	defb 00fh
	defb 0fdh                      ; jump
	defw song_9d_loop_5
; B514h. Song 9Dh, SCC 3 stream.
song_9d_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c1h
	defb 0f8h,047h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,032h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,009h,052h            ; pitch_env
	defb 0d2h                      ; octave
	defb 05bh,031h,051h,07fh,05bh,031h,051h
	defb 0d1h                      ; octave
	defb 00bh
	defb 0d2h                      ; octave
	defb 0a3h,079h,051h,071h,0a1h
	defb 0d1h                      ; octave
	defb 00dh,021h
	defb 0e9h,004h                 ; tempo
	defb 037h,027h
	defb 0d2h                      ; octave
	defb 0a7h
	defb 0d1h                      ; octave
	defb 007h
	defb 0d2h                      ; octave
	defb 077h,057h
	defb 0e9h,00ch                 ; tempo
	defb 07bh,083h
; B54Fh. Loop or jump target in song 9Dh.
song_9d_loop_6:
	defb 0feh,001h                 ; mode
	defb 0f2h,001h                 ; morph_scc3
	defb 0e9h,00ch                 ; tempo
	defb 0f0h,009h,052h            ; pitch_env
	defb 0eeh,081h                 ; detune
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0a3h
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0a3h,093h,073h,00fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 007h
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0eah,004h                 ; volume
	defb 023h,033h
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d2h                      ; octave
	defb 0afh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 0a3h
	defb 0eah,007h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0a3h,093h,073h
	defb 0d1h                      ; octave
	defb 025h,00fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 001h
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0eah,007h                 ; volume
	defb 023h,033h
	defb 0feh,001h                 ; mode
	defb 0f8h,024h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0dbh,002h                 ; min_volume
	defb 0f0h,009h,041h            ; pitch_env
	defb 0d1h                      ; octave
	defb 030h,050h,00fh
	defb 0ech                      ; adsr_off
	defb 0f0h,009h,002h            ; pitch_env
	defb 0eah,001h                 ; volume
	defb 005h
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0f0h,009h,041h            ; pitch_env
	defb 0dbh,001h                 ; min_volume
	defb 0eah,006h                 ; volume
	defb 0d1h                      ; octave
	defb 071h,050h,072h,000h,020h,030h,050h,00fh
	defb 0f0h,009h,002h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 00bh
	defb 0f0h,009h,041h            ; pitch_env
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0eah,006h                 ; volume
	defb 0d1h                      ; octave
	defb 000h,020h
	defb 0feh,001h                 ; mode
	defb 0f8h,024h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0d6h,004h,001h            ; slide_up
	defb 0dbh,001h                 ; min_volume
	defb 0f0h,009h,041h            ; pitch_env
	defb 0d1h                      ; octave
	defb 030h,050h,00fh
	defb 0f0h,009h,002h            ; pitch_env
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 005h
	defb 0f0h,009h,041h            ; pitch_env
	defb 0edh,012h                 ; adsr_attack
	defb 0ebh,087h,017h,0c1h       ; adsr
	defb 0eah,006h                 ; volume
	defb 0d1h                      ; octave
	defb 071h,050h,072h,001h
	defb 0dbh,002h                 ; min_volume
	defb 0eeh,081h                 ; detune
	defb 0f0h,009h,001h            ; pitch_env
	defb 0d0h                      ; octave
	defb 00fh
	defb 0ech                      ; adsr_off
	defb 0eah,001h                 ; volume
	defb 00fh
	defb 0fdh                      ; jump
	defw song_9d_loop_6
; B646h. Song 9Dh, SCC 4 stream.
song_9d_scc_4:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0f0h,009h,071h            ; pitch_env
	defb 0eah,006h                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,015h,0f1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 057h,037h,00fh
	defb 0fbh,003h                 ; repeat
	defb 057h,037h
	defb 0d8h                      ; slide_off
	defb 0f8h,009h                 ; wave
	defb 0eah,00ah                 ; volume
	defb 0ebh,009h,037h,031h       ; adsr
	defb 0e9h,004h                 ; tempo
	defb 0d4h                      ; octave
	defb 087h
	defb 0d3h                      ; octave
	defb 007h,037h
	defb 0e9h,002h                 ; tempo
	defb 087h
	defb 0d2h                      ; octave
	defb 007h,027h,037h,087h
	defb 0d1h                      ; octave
	defb 007h
; B67Dh. Loop or jump target in song 9Dh.
song_9d_loop_7:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0edh,0d2h                 ; adsr_attack
	defb 0ebh,087h,027h,0d1h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0f0h,009h,073h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0afh,0afh,08fh,08fh,0afh,0afh,08fh,08fh
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,03bh,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 073h,023h,053h,003h,053h,003h,033h,053h
	defb 073h,023h,053h,003h,053h,003h,033h,053h
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,03bh,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 073h,033h,053h,003h,053h,003h,033h,053h
	defb 073h,033h,053h,003h,053h,003h
	defb 0d3h                      ; octave
	defb 083h
	defb 0d2h                      ; octave
	defb 053h
	defb 0fdh                      ; jump
	defw song_9d_loop_7
; B6DDh. Song 9Dh, SCC 5 stream.
song_9d_scc_5:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0f0h,009h,071h            ; pitch_env
	defb 0eah,006h                 ; volume
	defb 0edh,052h                 ; adsr_attack
	defb 0ebh,087h,015h,0f1h       ; adsr
	defb 0d6h,010h,001h            ; slide_up
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 007h
	defb 0d3h                      ; octave
	defb 0a7h,08fh
	defb 0fbh,003h                 ; repeat
	defb 0d2h                      ; octave
	defb 007h
	defb 0d3h                      ; octave
	defb 0a7h
	defb 0f8h,009h                 ; wave
	defb 0eah,004h                 ; volume
	defb 0ebh,009h,017h,071h       ; adsr
	defb 0eeh,001h                 ; detune
	defb 0e9h,002h                 ; tempo
	defb 0cbh
	defb 0e9h,004h                 ; tempo
	defb 0d3h                      ; octave
	defb 0d8h                      ; slide_off
	defb 087h
	defb 0d3h                      ; octave
	defb 007h,037h
	defb 0e9h,002h                 ; tempo
	defb 087h
	defb 0d2h                      ; octave
	defb 007h,027h,037h,093h
; B71Ah. Loop or jump target in song 9Dh.
song_9d_loop_8:
	defb 0feh,001h                 ; mode
	defb 0e9h,00ch                 ; tempo
	defb 0f9h                      ; call
	defw song_9d_phrase_1
	defb 0f9h                      ; call
	defw song_9d_phrase_1
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,03bh,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0c1h,003h,033h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 023h
	defb 0d3h                      ; octave
	defb 083h,083h,083h,0a3h
	defb 0d2h                      ; octave
	defb 003h,033h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 023h
	defb 0d3h                      ; octave
	defb 083h
	defb 0d2h                      ; octave
	defb 053h
	defb 0d3h                      ; octave
	defb 083h,0a1h
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,00ch                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,019h,03bh,051h       ; adsr
	defb 0f5h                      ; mark
	defb 0d2h                      ; octave
	defb 0c1h,003h,0a3h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 023h
	defb 0d3h                      ; octave
	defb 083h,083h,083h,0a3h
	defb 0d2h                      ; octave
	defb 003h,0a3h
	defb 0d3h                      ; octave
	defb 0a3h
	defb 0d2h                      ; octave
	defb 023h
	defb 0d3h                      ; octave
	defb 083h
	defb 0d2h                      ; octave
	defb 073h,003h
	defb 0d3h                      ; octave
	defb 081h
	defb 0fdh                      ; jump
	defw song_9d_loop_8
; B77Ah. Phrase called (F9h) by song 9Dh. Ends with FAh (return).
song_9d_phrase_1:
	defb 0feh,001h                 ; mode
	defb 0f8h,009h                 ; wave
	defb 0e9h,001h                 ; tempo
	defb 0f5h                      ; mark
	defb 0eah,009h                 ; volume
	defb 0d8h                      ; slide_off
	defb 0ebh,029h,037h,031h       ; adsr
	defb 0d1h                      ; octave
	defb 075h
	defb 0eah,003h                 ; volume
	defb 0d3h                      ; octave
	defb 025h
	defb 0eah,009h                 ; volume
	defb 0d1h                      ; octave
	defb 025h
	defb 0eah,003h                 ; volume
	defb 0d1h                      ; octave
	defb 075h
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 0a5h
	defb 0eah,003h                 ; volume
	defb 025h
	defb 0eah,009h                 ; volume
	defb 075h
	defb 0eah,003h                 ; volume
	defb 0a5h
	defb 0eah,009h                 ; volume
	defb 025h
	defb 0eah,003h                 ; volume
	defb 075h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 0a5h
	defb 0eah,003h                 ; volume
	defb 0d2h                      ; octave
	defb 025h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 075h
	defb 0eah,003h                 ; volume
	defb 0a5h
	defb 0eah,009h                 ; volume
	defb 025h
	defb 0eah,003h                 ; volume
	defb 075h
	defb 0fbh,004h                 ; repeat
	defb 0f5h                      ; mark
	defb 0eah,009h                 ; volume
	defb 0d1h                      ; octave
	defb 055h
	defb 0eah,003h                 ; volume
	defb 0d3h                      ; octave
	defb 005h
	defb 0eah,009h                 ; volume
	defb 0d1h                      ; octave
	defb 005h
	defb 0eah,003h                 ; volume
	defb 055h
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 085h
	defb 0eah,003h                 ; volume
	defb 0d1h                      ; octave
	defb 005h
	defb 0eah,009h                 ; volume
	defb 0d2h                      ; octave
	defb 055h
	defb 0eah,003h                 ; volume
	defb 085h
	defb 0eah,009h                 ; volume
	defb 005h
	defb 0eah,003h                 ; volume
	defb 055h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 085h
	defb 0eah,003h                 ; volume
	defb 0d2h                      ; octave
	defb 005h
	defb 0eah,009h                 ; volume
	defb 0d3h                      ; octave
	defb 055h
	defb 0eah,003h                 ; volume
	defb 085h
	defb 0eah,009h                 ; volume
	defb 005h
	defb 0eah,003h                 ; volume
	defb 055h
	defb 0fbh,004h                 ; repeat
	defb 0fah                      ; return
; B7FDh. Song AAh, PSG A stream.
song_aa_psg_a:
	defb 0feh,004h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 004h,002h,027h
	defb 0fbh,00eh                 ; repeat
	defb 0d1h                      ; octave
	defb 0e9h,001h                 ; tempo
	defb 094h,065h,064h,094h,095h,094h,094h,095h
	defb 094h,094h,095h,094h
; B817h. Loop or jump target in song AAh.
song_aa_loop_1:
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 004h,002h,024h,012h
	defb 0fbh,00fh                 ; repeat
	defb 0d1h                      ; octave
	defb 094h,062h
	defb 0d0h                      ; octave
	defb 0a4h,072h
	defb 0d0h                      ; octave
	defb 004h,002h,024h,012h,004h,002h,074h
	defb 0d1h                      ; octave
	defb 082h
	defb 0d0h                      ; octave
	defb 004h,002h,027h,004h,072h,074h
	defb 0d1h                      ; octave
	defb 072h
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 004h,002h,027h
	defb 0fbh,002h                 ; repeat
	defb 004h,002h,074h
	defb 0d1h                      ; octave
	defb 072h
	defb 0d0h                      ; octave
	defb 0a4h,072h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 064h,065h,064h
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 004h,002h,027h,004h,07ah
	defb 0f5h                      ; mark
	defb 004h,002h,007h
	defb 0fbh,003h                 ; repeat
	defb 074h,072h,074h,072h,074h,072h,004h,072h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 094h,065h,063h,060h,094h,085h,094h
	defb 0e9h,002h                 ; tempo
	defb 0d0h                      ; octave
	defb 0f5h                      ; mark
	defb 004h,002h,027h
	defb 0fbh,006h                 ; repeat
	defb 004h,022h,004h,027h,0a2h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 094h,065h,064h
	defb 0e9h,002h                 ; tempo
	defb 0f5h                      ; mark
	defb 0d0h                      ; octave
	defb 004h,002h,027h
	defb 0fbh,007h                 ; repeat
	defb 077h
	defb 0e9h,001h                 ; tempo
	defb 0d1h                      ; octave
	defb 064h,065h,064h
	defb 0fdh                      ; jump
	defw song_aa_loop_1
; B896h. Song AAh, PSG B stream.
song_aa_psg_b:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 04fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0d4h                      ; octave
	defb 094h,072h,094h,0a2h,094h,072h,044h
	defb 0d5h                      ; octave
	defb 0b2h
	defb 0d4h                      ; octave
	defb 04fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0d4h                      ; octave
	defb 094h,072h,094h,0a2h,0b4h
	defb 0d3h                      ; octave
	defb 042h,0c7h
	defb 0d4h                      ; octave
	defb 04fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0d4h                      ; octave
	defb 094h,072h,094h,0a2h,094h,072h,044h
	defb 0d5h                      ; octave
	defb 0b2h
	defb 0d4h                      ; octave
	defb 04fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0d4h                      ; octave
	defb 094h,072h,094h,0a2h,0b4h
	defb 0d3h                      ; octave
	defb 042h
	defb 0d4h                      ; octave
	defb 0b4h,072h
; B8DAh. Loop or jump target in song AAh.
song_aa_loop_2:
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h,0b7h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 067h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h,077h,027h,097h,097h,077h,027h
	defb 097h,0b7h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,037h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,031h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h,0b7h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 067h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h,0b7h
	defb 0d5h                      ; octave
	defb 0b4h
	defb 0d4h                      ; octave
	defb 06ah,077h,027h,097h,097h,077h,027h,097h
	defb 0b7h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h
	defb 0d5h                      ; octave
	defb 0b4h
	defb 0d4h                      ; octave
	defb 022h,0c4h,04fh,0c2h
	defb 0eah,00bh                 ; volume
	defb 0ebh,009h,01bh,041h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 077h,077h,027h,077h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 047h,027h,097h
	defb 0d3h                      ; octave
	defb 027h,007h
	defb 0d4h                      ; octave
	defb 047h,077h,0b7h,047h,077h,077h,027h,077h
	defb 047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 047h,027h,097h
	defb 0d3h                      ; octave
	defb 027h
	defb 0d4h                      ; octave
	defb 007h
	defb 0d5h                      ; octave
	defb 097h
	defb 0d4h                      ; octave
	defb 027h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 037h
	defb 0fdh                      ; jump
	defw song_aa_loop_2
; B97Dh. Song AAh, PSG C stream.
song_aa_psg_c:
	defb 0ffh                      ; end
; B97Eh. Song AAh, SCC 1 stream.
song_aa_scc_1:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,009h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,02bh,021h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 04fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0d4h                      ; octave
	defb 094h,072h,094h,0a2h,094h,072h,044h
	defb 0d5h                      ; octave
	defb 0b2h
	defb 0d4h                      ; octave
	defb 04fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0d4h                      ; octave
	defb 094h,072h,094h,0a2h,0b4h
	defb 0d3h                      ; octave
	defb 042h,0c7h
	defb 0d4h                      ; octave
	defb 04fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0d4h                      ; octave
	defb 094h,072h,094h,0a2h,094h,072h,044h
	defb 0d5h                      ; octave
	defb 0b2h
	defb 0d4h                      ; octave
	defb 04fh
	defb 0d5h                      ; octave
	defb 0bfh
	defb 0d4h                      ; octave
	defb 094h,072h,094h,0a2h,0b4h
	defb 0d3h                      ; octave
	defb 042h
	defb 0d4h                      ; octave
	defb 0b4h,072h
; B9C4h. Loop or jump target in song AAh.
song_aa_loop_3:
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,02bh,021h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h,0b7h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 067h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h,077h,027h,097h,097h,077h,027h
	defb 097h,0b7h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,037h
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,02bh,021h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h,0b7h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 067h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h,047h,0b7h
	defb 0d5h                      ; octave
	defb 0b4h
	defb 0d4h                      ; octave
	defb 06ah,077h,027h,097h,097h,077h,027h,097h
	defb 0b7h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 027h
	defb 0d5h                      ; octave
	defb 0b4h
	defb 0d4h                      ; octave
	defb 022h,0c4h,04fh,0c2h
	defb 0eah,00eh                 ; volume
	defb 0ebh,009h,02bh,021h       ; adsr
	defb 0dbh,003h                 ; min_volume
	defb 0d4h                      ; octave
	defb 077h,077h,027h,077h,047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 047h,027h,097h
	defb 0d3h                      ; octave
	defb 027h,007h
	defb 0d4h                      ; octave
	defb 047h,077h,0b7h,047h,077h,077h,027h,077h
	defb 047h,047h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 047h,027h,097h
	defb 0d3h                      ; octave
	defb 027h
	defb 0d4h                      ; octave
	defb 007h
	defb 0d5h                      ; octave
	defb 097h
	defb 0d4h                      ; octave
	defb 027h
	defb 0d5h                      ; octave
	defb 0b7h
	defb 0d4h                      ; octave
	defb 037h
	defb 0fdh                      ; jump
	defw song_aa_loop_3
; BA67h. Song AAh, SCC 2 stream.
song_aa_scc_2:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f6h                      ; morph_off
	defb 0f8h,010h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d2h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 094h,072h,044h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 0b4h
	defb 0d1h                      ; octave
	defb 042h,0c7h
	defb 0d2h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 094h,072h,044h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0f8h,011h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d2h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 0b4h
	defb 0d1h                      ; octave
	defb 042h
	defb 0d2h                      ; octave
	defb 0b4h,072h
; BABAh. Loop or jump target in song AAh.
song_aa_loop_4:
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,02ch,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 0c4h,072h,07ch,06fh,072h,07ch,067h,067h
	defb 072h,077h,06fh,0b7h
	defb 0d3h                      ; octave
	defb 047h
	defb 0d2h                      ; octave
	defb 047h,067h
	defb 0d3h                      ; octave
	defb 077h
	defb 0d2h                      ; octave
	defb 07ch,06ah,07fh,0cfh,04fh,044h,04ah,044h
	defb 047h,04fh,0c2h
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 0c7h,07fh
	defb 0f8h,011h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0d1h                      ; octave
	defb 067h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0dbh,001h                 ; min_volume
	defb 0c4h
	defb 0d2h                      ; octave
	defb 072h,07ch
	defb 0f8h,011h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0eah,00fh                 ; volume
	defb 0d1h                      ; octave
	defb 062h,067h,0c7h
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 07ch,06ah,0c7h
	defb 0f8h,011h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d6h,008h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 064h,0c2h,0c4h,06ah
	defb 0f8h,010h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 0d2h                      ; octave
	defb 0b4h,0c2h,0c7h,0c4h,06ah
	defb 0d1h                      ; octave
	defb 024h,0c2h,0c7h,0cfh
	defb 0d3h                      ; octave
	defb 094h,072h,094h,0a2h,0b4h
	defb 0d2h                      ; octave
	defb 042h
	defb 0d3h                      ; octave
	defb 0b4h,072h
	defb 0d2h                      ; octave
	defb 044h,042h,0c4h,04fh,0c2h
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 07fh,0bch
	defb 0f8h,039h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0d3h                      ; octave
	defb 042h,0c4h,072h,0c4h,072h,06fh,094h,092h
	defb 0c4h,092h,0c4h,092h,0c4h,092h,074h
	defb 0d4h                      ; octave
	defb 0b2h
	defb 0d3h                      ; octave
	defb 0c4h,04ah,0c7h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0d2h                      ; octave
	defb 07fh,0bch
	defb 0f8h,039h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0d3h                      ; octave
	defb 042h,0c4h,072h,0c4h,072h,067h,077h,094h
	defb 092h,0c4h,092h,0c4h,092h,0c4h,092h,024h
	defb 062h,097h,097h,0b7h
	defb 0fdh                      ; jump
	defw song_aa_loop_4
; BBB6h. Song AAh, SCC 3 stream.
song_aa_scc_3:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0f8h,010h                 ; wave
	defb 0eah,004h                 ; volume
	defb 0edh,013h                 ; adsr_attack
	defb 0ebh,089h,01bh,041h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,006h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d2h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 094h,072h,044h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0d2h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 0b4h
	defb 0d1h                      ; octave
	defb 042h,0c7h
	defb 0d2h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 094h,072h,044h
	defb 0d3h                      ; octave
	defb 0b2h
	defb 0f8h,011h                 ; wave
	defb 0eah,006h                 ; volume
	defb 0d2h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 0b4h
	defb 0d1h                      ; octave
	defb 042h
	defb 0d2h                      ; octave
	defb 0b4h
; BC0Ah. Loop or jump target in song AAh.
song_aa_loop_5:
	defb 0f8h,015h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 0c4h,042h,04ch,04fh,042h,04ch,047h,047h
	defb 042h,047h,04fh,04fh
	defb 0d3h                      ; octave
	defb 0b7h,0bfh
	defb 0d2h                      ; octave
	defb 04ch,04ah
	defb 0d3h                      ; octave
	defb 0bfh,0cfh
	defb 0d2h                      ; octave
	defb 02fh,024h,02ah,024h,027h
	defb 0d3h                      ; octave
	defb 0bfh,0c2h
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 0c7h,04fh
	defb 0f8h,011h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0d1h                      ; octave
	defb 047h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0dbh,001h                 ; min_volume
	defb 0c4h
	defb 0d2h                      ; octave
	defb 042h,04ch
	defb 0f8h,011h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0d1h                      ; octave
	defb 022h,027h,0c7h
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 04ch,04ah,0c7h
	defb 0f8h,011h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d6h,008h,001h            ; slide_up
	defb 0d1h                      ; octave
	defb 04ch,02ah
	defb 0f8h,011h                 ; wave
	defb 0eah,00ch                 ; volume
	defb 0d2h                      ; octave
	defb 074h,0c2h,0c7h,0c4h
	defb 0f8h,010h                 ; wave
	defb 0eah,00dh                 ; volume
	defb 02ah,074h,0c2h,0c7h,0cfh
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0eah,005h                 ; volume
	defb 0d3h                      ; octave
	defb 094h,072h,094h,0a2h,0b4h
	defb 0d2h                      ; octave
	defb 042h
	defb 0d3h                      ; octave
	defb 0b4h,072h
	defb 0d2h                      ; octave
	defb 044h,042h,0c4h,04fh
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0ebh,00ah,02bh,011h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0d2h                      ; octave
	defb 02fh,07ch
	defb 0f8h,039h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0c2h,0c4h,042h,0c4h,042h,04fh,064h,062h
	defb 0c4h,062h,0c4h,062h,0c4h,062h,044h
	defb 0d4h                      ; octave
	defb 072h
	defb 0d4h                      ; octave
	defb 0c4h,0bah,0c7h
	defb 0d8h                      ; slide_off
	defb 0f0h,000h                 ; pitch_env
	defb 0f8h,015h                 ; wave
	defb 0eah,00bh                 ; volume
	defb 0d2h                      ; octave
	defb 02fh,07ch
	defb 0f8h,039h                 ; wave
	defb 0eah,009h                 ; volume
	defb 0d6h,008h,001h            ; slide_up
	defb 0f0h,00fh,024h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0c2h,0c4h,042h,0c4h,042h,047h,047h,064h
	defb 062h,0c4h,062h,0c4h,062h,0c4h,062h
	defb 0d4h                      ; octave
	defb 094h
	defb 0d3h                      ; octave
	defb 042h,067h,067h,067h
	defb 0fdh                      ; jump
	defw song_aa_loop_5
; BD0Ah. Song AAh, SCC 4 stream.
song_aa_scc_4:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0f8h,039h                 ; wave
	defb 0eah,007h                 ; volume
	defb 0edh,016h                 ; adsr_attack
	defb 0ebh,089h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,020h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d3h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 094h,072h,044h
	defb 0d4h                      ; octave
	defb 0b2h
	defb 0d3h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 0b4h
	defb 0d2h                      ; octave
	defb 042h,0c7h
	defb 0d3h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 094h,072h,044h
	defb 0d4h                      ; octave
	defb 0b2h
	defb 0d3h                      ; octave
	defb 044h,0cah,074h,0cah
	defb 0d3h                      ; octave
	defb 094h,072h,094h,0a2h,0b4h
	defb 0d2h                      ; octave
	defb 042h
	defb 0d3h                      ; octave
	defb 0b4h,072h
; BD59h. Loop or jump target in song AAh.
song_aa_loop_6:
	defb 0f8h,039h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,027h                 ; adsr_attack
	defb 0ebh,089h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0b4h,072h,0c4h,097h,062h,074h,092h,0b4h
	defb 0c2h,074h,09ah,0c7h,0b4h,072h,0c4h,097h
	defb 062h,074h,092h,0b4h,0c2h,094h,0c2h,074h
	defb 0c2h,094h,0c2h
	defb 0d2h                      ; octave
	defb 044h,0c2h
	defb 0d3h                      ; octave
	defb 0b4h,0c2h
	defb 0d2h                      ; octave
	defb 024h
	defb 0d3h                      ; octave
	defb 09ah,0b4h,0b2h,097h,077h,097h,0c4h,097h
	defb 072h,094h,072h,094h,0a2h,094h,072h,0c4h
	defb 047h,062h,074h,092h
	defb 0f8h,039h                 ; wave
	defb 0eah,008h                 ; volume
	defb 0edh,027h                 ; adsr_attack
	defb 0ebh,089h,03bh,041h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0b4h,072h,0c4h,09ah
	defb 0d3h                      ; octave
	defb 094h,0c2h
	defb 0d3h                      ; octave
	defb 0b4h,072h,0b4h,092h,094h
	defb 0d3h                      ; octave
	defb 092h,094h,0c2h
	defb 0d3h                      ; octave
	defb 0b4h,072h,0c4h,097h,062h,074h,092h,0b4h
	defb 0c2h,094h,0c2h,074h,09ah
	defb 0d2h                      ; octave
	defb 044h,0c2h
	defb 0d3h                      ; octave
	defb 0b4h,0c2h
	defb 0d2h                      ; octave
	defb 024h
	defb 0d3h                      ; octave
	defb 09ah,0b7h,097h,077h,097h,094h,072h,094h
	defb 0a2h,0b4h
	defb 0d2h                      ; octave
	defb 042h
	defb 0d3h                      ; octave
	defb 0b4h,072h,094h,072h,0c4h,04fh,0c2h
	defb 0f8h,011h                 ; wave
	defb 0eah,00eh                 ; volume
	defb 0edh,02ah                 ; adsr_attack
	defb 0ebh,089h,03bh,011h       ; adsr
	defb 0dbh,002h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d2h                      ; octave
	defb 044h,062h,074h,092h,0b4h
	defb 0d1h                      ; octave
	defb 042h,0c4h
	defb 0d2h                      ; octave
	defb 072h,0c4h,0b2h,0c4h,0b2h,09fh
	defb 0d1h                      ; octave
	defb 024h,022h,0c4h,022h,0c4h,022h,024h,022h
	defb 0d2h                      ; octave
	defb 0b4h,042h,0c4h,07ah,0c7h,044h,062h,074h
	defb 092h,0b4h
	defb 0d1h                      ; octave
	defb 042h,0c4h
	defb 0d2h                      ; octave
	defb 072h,0c4h,0b2h,0c4h,0b2h,097h,0b7h
	defb 0d1h                      ; octave
	defb 024h,022h,0c4h,022h,0c4h,022h,024h,022h
	defb 0d2h                      ; octave
	defb 064h,092h
	defb 0d1h                      ; octave
	defb 027h,027h,037h
	defb 0fdh                      ; jump
	defw song_aa_loop_6
; BE47h. Song AAh, SCC 5 stream.
song_aa_scc_5:
	defb 0feh,001h                 ; mode
	defb 0e9h,002h                 ; tempo
	defb 0c2h
	defb 0eeh,081h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,01bh,041h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,020h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d3h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 094h,072h,044h
	defb 0d4h                      ; octave
	defb 0b2h
	defb 0d3h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 0b4h
	defb 0d2h                      ; octave
	defb 042h,0c7h
	defb 0d3h                      ; octave
	defb 044h,0cah,074h,0cah,094h,072h,094h,0a2h
	defb 094h,072h,044h
	defb 0d4h                      ; octave
	defb 0b2h
	defb 0d3h                      ; octave
	defb 044h,0cah,074h,0cah
	defb 0d3h                      ; octave
	defb 094h,072h,094h,0a2h,0b4h
	defb 0d2h                      ; octave
	defb 042h
	defb 0d3h                      ; octave
	defb 0b4h,072h
; BE97h. Loop or jump target in song AAh.
song_aa_loop_7:
	defb 0eeh,081h                 ; detune
	defb 0eah,006h                 ; volume
	defb 0edh,014h                 ; adsr_attack
	defb 0ebh,089h,01bh,041h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0b4h,072h,0c4h,097h,062h,074h,092h,0b4h
	defb 0c2h,074h,09ah,0c7h,0b4h,072h,0c4h,097h
	defb 062h,074h,092h,0b4h,0c2h,094h,0c2h,074h
	defb 0c2h,094h,0c2h
	defb 0d2h                      ; octave
	defb 044h,0c2h
	defb 0d3h                      ; octave
	defb 0b4h,0c2h
	defb 0d2h                      ; octave
	defb 024h
	defb 0d3h                      ; octave
	defb 09ah,0b4h,0b2h,097h,077h,097h,0c4h,097h
	defb 072h,094h,072h,094h,0a2h,094h,072h,0c4h
	defb 047h,062h,074h,092h
	defb 0efh                      ; detune_off
	defb 0eeh,081h                 ; detune
	defb 0eah,005h                 ; volume
	defb 0edh,024h                 ; adsr_attack
	defb 0ebh,089h,01bh,041h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d3h                      ; octave
	defb 0b4h,072h,0c4h,09ah
	defb 0d3h                      ; octave
	defb 094h,0c2h
	defb 0d3h                      ; octave
	defb 0b4h,072h,0b4h,092h,094h
	defb 0d3h                      ; octave
	defb 092h,094h,0c2h
	defb 0d3h                      ; octave
	defb 0b4h,072h,0c4h,097h,062h,074h,092h,0b4h
	defb 0c2h,094h,0c2h,074h,09ah
	defb 0d2h                      ; octave
	defb 044h,0c2h
	defb 0d3h                      ; octave
	defb 0b4h,0c2h
	defb 0d2h                      ; octave
	defb 024h
	defb 0d3h                      ; octave
	defb 09ah,0b7h,097h,077h,097h,094h,072h,094h
	defb 0a2h,0b4h
	defb 0d2h                      ; octave
	defb 042h
	defb 0d3h                      ; octave
	defb 0b4h,072h,094h,072h,0c4h,04fh
	defb 0eeh,081h                 ; detune
	defb 0c2h
	defb 0eah,008h                 ; volume
	defb 0edh,026h                 ; adsr_attack
	defb 0ebh,089h,02bh,011h       ; adsr
	defb 0dbh,001h                 ; min_volume
	defb 0d6h,010h,001h            ; slide_up
	defb 0f0h,00fh,042h            ; pitch_env
	defb 0d2h                      ; octave
	defb 044h,062h,074h,092h,0b4h
	defb 0d1h                      ; octave
	defb 042h,0c4h
	defb 0d2h                      ; octave
	defb 072h,0c4h,0b2h,0c4h,0b2h,09fh
	defb 0d1h                      ; octave
	defb 024h,022h,0c4h,022h,0c4h,022h,024h,022h
	defb 0d2h                      ; octave
	defb 0b4h,042h,0c4h,07ah,0c7h,044h,062h,074h
	defb 092h,0b4h
	defb 0d1h                      ; octave
	defb 042h,0c4h
	defb 0d2h                      ; octave
	defb 072h,0c4h,0b2h,0c4h,0b2h,097h,0b7h
	defb 0d1h                      ; octave
	defb 024h,022h,0c4h,022h,0c4h,022h,024h,022h
	defb 0d2h                      ; octave
	defb 064h,092h
	defb 0d1h                      ; octave
	defb 027h,027h,037h
	defb 0fdh                      ; jump
	defw song_aa_loop_7
; BF86h. FFh padding to the end of the bank.
padding:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh
