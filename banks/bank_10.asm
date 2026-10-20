; 4000h. Entry point. Jumps to sound_reset.
entry_reset:
	jp sound_reset
; 4003h. Entry point. Jumps to sound_play. A is the song id; the stubs through C340h load it.
entry_play:
	jp sound_play
; 4006h. Entry point. Jumps to sound_tick, the once-a-frame step.
entry_tick:
	jp sound_tick
; 4009h. Marks every SCC register as changed (C64Bh is FFFFh), sets the register shadows C64Dh to 1, flushes them, and writes BFh to the PSG mixer.
sound_reset:
	ld hl,0ffffh
	ld (0c64bh),hl
	ld hl,0c64dh
	ld de,0c64eh
	ld (hl),001h
	ld bc,0000eh
	ldir
	call scc_flush
	ld a,0bfh
	jp psg_mixer_set
; 4024h. A is a song id. F0h to FBh are control codes (fade, stash, pause). Other ids find their header in the table at 65A9h and start its channels, unless a playing song has a higher priority.
sound_play:
	ld c,a
	ld (0c661h),a
	call song_bank_select
	ld a,c
	cp 0f0h
	jp c,song_lookup
	cp 0f3h
	jp z,fade_cancel
	cp 0f4h
	jp z,fade_start_f4
	cp 0f6h
	jp z,fade_start_f6
	cp 0f7h
	jp z,fade_start_f7
	cp 0f8h
	jp z,fade_start_f8
	cp 0f9h
	jp z,fade_start_f9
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
	ld hl,065a9h
	add a,c
	ld e,a
	ld d,000h
	jp nc,song_lookup_skip
	ld d,001h
song_lookup_skip:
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
	ld a,(0c661h)
	cp 040h
	jp nz,song_start_pair
	ld a,(0c480h)
	cp 040h
	ret z
; 4092h. Type 30h. Starts PSG C (C481h) and SCC 1 (C4C1h) if C481h does not have a lower priority. Song 40h is not restarted while C480h already plays it.
song_start_pair:
	ld a,c
	ld hl,0c481h
	cp (hl)
	ret c
	call chan_start
	ld hl,0c4c1h
	jp chan_start
; 40A1h. Types other than 10h and 30h. Returns when the priority in C is below the one of channel C401h.
song_check_prio:
	ld a,c
	ld hl,0c401h
	cp (hl)
	ret c
	ld a,(0c661h)
	cp 082h
	jp z,song_flag_set
	cp 088h
	jp nz,song_flag_clr
; 40B4h. Songs 82h and 88h set C697h to 1.
song_flag_set:
	ld a,001h
	ld (0c697h),a
	jp song_begin
; 40BCh. Other songs clear C697h.
song_flag_clr:
	xor a
	ld (0c697h),a
; 40C0h. Cancels a fade, then starts the channels of the song: type CFh takes six of them (not PSG C or SCC 1), anything else all eight.
song_begin:
	call fade_cancel
	ld a,b
	cp 0cfh
	jp nz,song_begin_all
	ld hl,0c401h
	call chan_start
	ld hl,0c441h
	call chan_start
	ld hl,0c501h
	call chan_start
	ld hl,0c541h
	call chan_start
	ld hl,0c581h
	call chan_start
	ld hl,0c5c1h
	jp chan_start
; 40EDh. Starts the eight channels with chan_start.
song_begin_all:
	ld hl,0c401h
	call chan_start
	ld hl,0c441h
	call chan_start
	ld hl,0c481h
	call chan_start
	ld hl,0c4c1h
	call chan_start
	ld hl,0c501h
	call chan_start
	ld hl,0c541h
	call chan_start
	ld hl,0c581h
	call chan_start
	ld hl,0c5c1h
; 411Ah. HL is the priority byte of a channel record, C the priority, DE the stream pointer in the header. Stores the song id and the priority, the stream pointer and a delay of 1, then clears the rest of the 40h-byte record.
chan_start:
	ld (hl),c
	dec hl
	ld a,(0c661h)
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
; 413Dh. Type 10h. Starts SCC 1 (C4C1h) if its priority is not above C.
song_start_one:
	ld a,c
	ld hl,0c4c1h
	cp (hl)
	ret c
	jp chan_start
; 4146h. Keeps bits 1 and 2 of C640h (the stash state) and restarts the fade count.
fade_cancel:
	ld a,(0c640h)
	and 006h
	ld (0c640h),a
	jp fade_restart
; 4151h. Control code F4h. Sets bit 4 of C640h, which picks the group of channels fade_tick cuts at the end, and starts the fade.
fade_start_f4:
	ld hl,0c640h
	set 4,(hl)
	jp fade_begin
; 4159h. Control code F6h. Sets bit 5 of C640h and starts the fade.
fade_start_f6:
	ld hl,0c640h
	set 5,(hl)
	jp fade_begin
; 4161h. Control code F7h. Sets bit 6 of C640h and starts the fade.
fade_start_f7:
	ld hl,0c640h
	set 6,(hl)
	jp fade_begin
; 4169h. Control code F8h. Sets bit 3 of C640h and starts the fade.
fade_start_f8:
	ld hl,0c640h
	set 3,(hl)
	jp fade_begin
; 4171h. Control code F9h. Sets bit 7 of C640h and starts the fade.
fade_start_f9:
	ld hl,0c640h
	set 7,(hl)
; 4176h. Sets bit 0 of C640h: a fade is running.
fade_begin:
	set 0,(hl)
; 4178h. Clears the fade count in C641h and C642h.
fade_restart:
	ld hl,00000h
	ld (0c641h),hl
	ret
; 417Fh. Control code F1h. Undoes sfx_stash: copies C600h back over the SCC 1 record, restores the PSG flags and flushes the SCC registers.
sfx_unstash:
	ld hl,0c640h
	res 1,(hl)
	bit 2,(hl)
	jp z,sfx_unstash_skip
	res 2,(hl)
	set 0,(hl)
sfx_unstash_skip:
	ld hl,0c600h
	ld de,0c4c0h
	ld bc,00040h
	ldir
	ld hl,0c4ebh
	set 7,(hl)
	ld a,(0c65dh)
	ld (0c40fh),a
	ld a,(0c65eh)
	ld (0c44fh),a
	ld a,(0c65fh)
	ld (0c48fh),a
	ld hl,0ffffh
	ld (0c64bh),hl
	jp scc_flush
; 41B8h. Control code F2h. Copies the SCC 1 record (C4C0h) to C600h, saves and clears the PSG flags, silences the SCC, and goes on to play song 6.
sfx_stash:
	ld hl,0c640h
	set 1,(hl)
	bit 0,(hl)
	jp z,sfx_stash_skip
	res 0,(hl)
	set 2,(hl)
sfx_stash_skip:
	ld hl,0c4c0h
	ld de,0c600h
	ld bc,00040h
	ldir
	ld a,(0c40fh)
	ld (0c65dh),a
	ld a,(0c44fh)
	ld (0c65eh),a
	ld a,(0c48fh)
	ld (0c65fh),a
	xor a
	ld (0c40fh),a
	ld (0c44fh),a
	ld (0c48fh),a
	ld a,(0c40eh)
	res 4,a
	ld (0c40eh),a
	ld a,(0c44eh)
	res 4,a
	ld (0c44eh),a
	ld a,(0c48eh)
	res 4,a
	ld (0c48eh),a
	ld a,03fh
	ld (09000h),a
	ld hl,00000h
	ld (0988bh),hl
	ld (0988dh),hl
	ld a,012h
	ld (09000h),a
	ld a,006h
	ld (0c661h),a
	ld c,a
	ret
; 421Fh. Control code FAh. Sets C698h, saves the PSG flags, silences the PSG and the SCC. sound_tick then only runs the output stage.
sound_pause:
	ld a,001h
	ld (0c698h),a
	ld a,(0c40fh)
	ld (0c65dh),a
	ld a,(0c44fh)
	ld (0c65eh),a
	ld a,(0c48fh)
	ld (0c65fh),a
	xor a
	ld (0c40fh),a
	ld (0c44fh),a
	ld (0c48fh),a
	ld a,(0c40eh)
	res 4,a
	ld (0c40eh),a
	ld a,(0c44eh)
	res 4,a
	ld (0c44eh),a
	ld a,(0c48eh)
	res 4,a
	ld (0c48eh),a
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
; 4270h. Control code FBh. Clears C698h, restores the PSG flags and flushes the SCC registers.
sound_resume:
	xor a
	ld (0c698h),a
	ld a,(0c65dh)
	ld (0c40fh),a
	ld a,(0c65eh)
	ld (0c44fh),a
	ld a,(0c65fh)
	ld (0c48fh),a
	ld hl,0ffffh
	ld (0c64bh),hl
	jp scc_flush
; 428Fh. Once a frame. Writes the PSG mixer, selects the song bank, then runs chan_tick on the eight channels (C644h is the channel bit, IX the record) and the output stage tick_output. While paused only the output stage runs.
sound_tick:
	ld a,(0c643h)
	call psg_mixer_set
	call bank_a000_select
	ld a,(0fda2h)
	ld hl,0c660h
	cp (hl)
	jp z,sound_tick_skip
	ld ix,0c4c0h
	set 7,(ix+chan.flags_2b)
	ld ix,0c500h
	set 7,(ix+chan.flags_2b)
	ld ix,0c540h
	set 7,(ix+chan.flags_2b)
	ld ix,0c580h
	set 7,(ix+chan.flags_2b)
	ld a,(0fda2h)
	ld (hl),a
sound_tick_skip:
	inc (hl)
	ld a,(hl)
	ld (0fda2h),a
	ld a,(0c698h)
	or a
	jp nz,tick_output
	ld hl,0c640h
	bit 1,(hl)
	jp nz,tick_scc1_only
	bit 0,(hl)
	call nz,fade_tick
	ld a,001h
	ld (0c644h),a
	ld ix,0c400h
	call chan_tick
	ld a,002h
	ld (0c644h),a
	ld ix,0c440h
	call chan_tick
	ld a,004h
	ld (0c644h),a
	ld ix,0c480h
	call chan_tick
	ld a,008h
	ld (0c644h),a
	ld ix,0c4c0h
	call chan_tick
	ld a,010h
	ld (0c644h),a
	ld ix,0c500h
	call chan_tick
	ld a,020h
	ld (0c644h),a
	ld ix,0c540h
	call chan_tick
	ld a,040h
	ld (0c644h),a
	ld ix,0c580h
	call chan_tick
	ld a,(0ca5fh)
	cp 001h
	jp nz,sound_tick_skip2
	ld (ix+chan.wave_seq0),009h
	ld (ix+chan.wave_seq1),01ch
	ld (ix+chan.wave_seq2),009h
	ld (ix+chan.wave_seq3),009h
sound_tick_skip2:
	ld a,080h
	ld (0c644h),a
	ld ix,0c5c0h
	call chan_tick
	jp tick_output
; 435Ah. Bit 1 of C640h (stash active): runs chan_tick on SCC 1 (C4C0h) only, then the output stage.
tick_scc1_only:
	ld a,008h
	ld (0c644h),a
	ld ix,0c4c0h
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
	jp z,note_length_skip2
	ld e,a
note_length_loop:
	add a,e
	jp nc,note_length_skip
	inc (ix+chan.delay_hi)
note_length_skip:
	djnz note_length_loop
note_length_skip2:
	ld (ix+chan.delay),a
	ld c,a
	push bc
	ld (ix+chan.gate_ticks),004h
	ld bc,00000h
	ld e,000h
	ld d,(ix+chan.gate_ratio)
note_length_loop2:
	srl d
	jp nc,note_length_skip3
	ld a,(ix+chan.delay)
	add a,b
	ld b,a
	ld a,e
	adc a,c
	ld c,a
note_length_skip3:
	sla (ix+chan.delay)
	rl e
	dec (ix+chan.gate_ticks)
	jp nz,note_length_loop2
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
	jp z,note_length_skip4
	ld b,a
note_length_loop3:
	add hl,hl
	djnz note_length_loop3
note_length_skip4:
	bit 4,(ix+chan.slide_flags)
	jp z,slide_cmp_end_skip3
	bit 3,(ix+chan.slide_flags)
	jp z,slide_cmp
	res 3,(ix+chan.slide_flags)
	jp slide_cmp_end_skip3
; 444Ah. E is byte 11h and D is byte 12h.
slide_cmp:
	ld e,(ix+chan.period_lo)
	ld d,(ix+chan.period_hi)
	ld a,h
	cp d
	jp c,slide_cmp_end_skip2
	jp z,slide_cmp_lo
slide_cmp_loop:
	set 7,(ix+chan.slide_flags)
	jp slide_cmp_end_skip3
; 445Fh. Compares L with E.
slide_cmp_lo:
	ld a,l
	cp e
	jp c,slide_cmp_end_skip2
	jp z,slide_cmp_end
	jp slide_cmp_loop
; 446Ah. Bit 2 of byte 3Ah set jumps to 4458h.
slide_cmp_end:
	bit 2,(ix+chan.slide_flags)
	jp nz,slide_cmp_loop
slide_cmp_end_skip2:
	res 7,(ix+chan.slide_flags)
slide_cmp_end_skip3:
	ld (ix+chan.period_lo),l
	ld (ix+chan.period_hi),h
	bit 1,(ix+chan.flags_10)
	jp z,detune_sub_skip2
	ld a,(ix+chan.detune)
	bit 7,a
	jp nz,detune_sub
	add a,(ix+chan.period_lo)
	ld (ix+chan.period_lo),a
	jp nc,detune_sub_skip2
	inc (ix+chan.period_hi)
	jp detune_sub_skip2
; 4499h. Clears bit 7 of A.
detune_sub:
	res 7,a
	ld c,a
	ld a,(ix+chan.period_lo)
	sub c
	ld (ix+chan.period_lo),a
	jp nc,detune_sub_skip2
	dec (ix+chan.period_hi)
detune_sub_skip2:
	set 1,(ix+chan.flags_0f)
	ld e,(ix+chan.period_lo)
	ld d,(ix+chan.period_hi)
	ld (ix+chan.out_period_lo),e
	ld (ix+chan.out_period_hi),d
	bit 5,(ix+chan.slide_flags)
	jp z,slide_mul_sub_skip2
	res 6,(ix+chan.slide_flags)
	ld l,(ix+chan.period_lo)
	ld h,(ix+chan.period_hi)
	ld b,(ix+chan.slide_count)
	ld d,000h
	ld e,(ix+chan.slide_step)
	bit 7,(ix+chan.slide_flags)
	jp nz,slide_mul_sub
detune_sub_loop:
	add hl,de
	djnz detune_sub_loop
	jp slide_mul_sub_skip
; 44DFh. Subtracts DE from HL, B times.
slide_mul_sub:
	sbc hl,de
	djnz slide_mul_sub
slide_mul_sub_skip:
	ld (ix+chan.out_period_lo),l
	ld (ix+chan.out_period_hi),h
slide_mul_sub_skip2:
	res 0,(ix+chan.slide_flags)
	bit 7,(ix+chan.pitch_id)
	jp z,slide_mul_sub_skip3
	ld a,(ix+chan.field_32)
	inc a
	ld (ix+chan.pitch_timer),a
	xor a
	ld (ix+chan.pitch_pos),a
	ld (ix+chan.pitch_loop_pos),a
	ld (ix+chan.pitch_loop_cnt),a
	ld a,(ix+chan.field_32)
	or a
	call z,pitch_env_step
slide_mul_sub_skip3:
	ld a,(0c644h)
	cp 010h
	jp nz,slide_mul_sub_skip5
	ld a,(0c68bh)
	bit 0,a
	jp z,slide_mul_sub_skip5
	ld a,(0c68bh)
	bit 6,a
	jp z,slide_mul_sub_skip4
	bit 7,a
	jp nz,slide_mul_sub_skip5
	set 7,a
slide_mul_sub_skip4:
	res 1,a
	res 5,a
	ld (0c68bh),a
	ld a,(0c68ah)
	ld (0c689h),a
	ld a,(0c688h)
	ld (0c687h),a
	set 7,(ix+chan.flags_2b)
	ld hl,0c683h
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,0c663h
	ld bc,00020h
	ldir
slide_mul_sub_skip5:
	ld a,(ix+chan.wave_seq_flags)
	bit 4,a
	jp z,slide_mul_sub_skip7
	and 01fh
	ld (ix+chan.wave_seq_flags),a
	ld a,(ix+chan.env_id)
	or a
slide_mul_sub_skip6:
	jp nz,slide_mul_sub_skip7
	ld a,(ix+chan.wave_seq0)
	call wave_select
slide_mul_sub_skip7:
	ld a,(ix+chan.env_id)
	or a
	jp z,venv_phase_reset
	ld (ix+chan.field_22),000h
	ld (ix+chan.field_23),000h
	ld (ix+chan.field_24),000h
	call venv_read
	res 7,(ix+chan.env_id)
	ret
; 4586h. Clears bits 2 and 3 of byte 2Bh.
venv_phase_reset:
	res 2,(ix+chan.flags_2b)
	res 3,(ix+chan.flags_2b)
	ld (ix+chan.phase_time),000h
	ld (ix+chan.field_24),000h
	ld e,(ix+chan.volume)
	ld a,(0c640h)
	and 001h
	call nz,fade_volume
	ld (ix+chan.peak_volume),e
	ld (ix+chan.out_volume),e
	bit 5,(ix+chan.flags_2b)
	ret z
	set 1,(ix+chan.flags_2b)
	ld a,(ix+chan.field_2e)
	and 00fh
	ld (ix+chan.out_volume),a
	ret
; 45B9h. Note 0Ch and up is a rest. Clears the tone bit of flags_0f.
note_rest:
	res 1,(ix+chan.flags_0f)
	ret
; 45BEh. Twelve base periods, one per note 0 to 0Bh, for octave 0. Each octave doubles them (add hl,hl). The 13th byte, 33h, is never read: notes from 0Ch on are rests.
note_periods:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h,035h
; 45CBh. A note byte inside a drum stream. The low 2 bits of flags_0f pick its layout: none, the low nibble is the volume, or the byte sets the period and the volume.
drum_note:
	ld a,(ix+chan.flags_0f)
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
	jp drum_volume_skip
; 45EFh. Layout 1: the low nibble of the byte is the volume.
drum_volume:
	ld a,(hl)
	and 00fh
	ld e,a
drum_volume_skip:
	ld a,(0c644h)
	cp 008h
	jp nc,drum_volume_skip2
	bit 2,(ix+chan.flags_0f)
	jp z,drum_volume_skip2
	ld e,010h
drum_volume_skip2:
	inc e
	inc e
	ld a,(0c640h)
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
; 4626h. Mode bits 2 to 4: a rhythm note. Takes the length, picks the stream of the note from the drum table (drum_table) and runs it. Song 74h on SCC 4 with CA5Fh at 1 always uses entry 0 of drum_tab_a.
drum_start:
	set 7,(ix+chan.mode)
	call note_length
	ld b,a
	ld a,(0c580h)
	cp 074h
	jp nz,drum_index
	ld a,(0ca5fh)
	cp 001h
	jp nz,drum_index
	xor a
	ld hl,drum_tab_a
	jp drum_index_skip2
; 4645h. Calls 4674h and doubles B.
drum_index:
	call drum_table
	ld a,b
drum_index_skip2:
	add a,a
	ld e,a
	ld d,000h
	add hl,de
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld a,(hl)
; 4653h. Runs the stream at HL with mode bit 1 set, up to its next note. Saves the pointer in drum_lo/hi, fixed_len in drum_delay, and sets bit 0 of flags_10.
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
	set 0,(ix+chan.flags_10)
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
; 468Dh. HL is 549Eh.
drum_sel_b:
	ld hl,drum_tab_b
	ret
; 4691h. Byte 17h set jumps to 469Ch.
drum_sel_c0:
	ld a,(ix+chan.octave)
	or a
	jp nz,drum_sel_c1
	ld hl,drum_tab_c
	ret
; 469Ch. HL is 54B6h.
drum_sel_c1:
	ld hl,drum_tab_c
	ret
; 46A0h. Byte 17h set jumps to 46ABh.
drum_sel_d0:
	ld a,(ix+chan.octave)
	or a
	jp nz,drum_sel_d1
	ld hl,drum_tab_d
	ret
; 46ABh. HL is 54CEh.
drum_sel_d1:
	ld hl,drum_tab_d
	ret
; 46AFh. The per-frame step of a channel, between commands. A drum stream in progress does only that. Otherwise slides, the pitch envelope, the volume envelope or ADSR, and the morph step on SCC 2.
chan_effects:
	bit 1,(ix+chan.mode)
	ret nz
	bit 0,(ix+chan.flags_10)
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
	jp nz,chan_effects_skip
	bit 0,(ix+chan.flags_2b)
	call nz,adsr_tick
chan_effects_skip:
	ld a,(0c644h)
	cp 010h
	ret nz
	ld a,(0c68bh)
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
; 470Ch. End of a drum stream: clears bit 0 of flags_10 and out_volume, and the low nibble of flags_0f.
drum_end:
	res 0,(ix+chan.flags_10)
	xor a
	ld (ix+chan.out_volume),a
	ld a,(ix+chan.flags_0f)
	and 0f0h
	ld (ix+chan.flags_0f),a
	ret
; 471Dh. Per frame while slide_flags bit 5 is set: moves out_period by slide_step (up when bit 7 is clear) for slide_count frames, then snaps it to period.
slide_step:
	bit 6,(ix+chan.slide_flags)
	ret nz
	bit 7,(ix+chan.slide_flags)
	jp nz,slide_up_add
	ld a,(ix+chan.out_period_lo)
	ld h,(ix+chan.out_period_hi)
	sbc a,(ix+chan.slide_step)
	ld l,a
	jp nc,slide_up_add_skip2
	dec h
	jp slide_up_add_skip2
; 473Ah. L is byte 0Ch and H is byte 0Dh.
slide_up_add:
	ld l,(ix+chan.out_period_lo)
	ld h,(ix+chan.out_period_hi)
	ld d,000h
	ld e,(ix+chan.slide_step)
	add hl,de
slide_up_add_skip2:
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
	jp nz,slide_up_b_add
	ld a,(ix+chan.out_period_lo)
	ld h,(ix+chan.out_period_hi)
	sbc a,(ix+chan.slide_step)
	ld l,a
	jp nc,slide_up_b_add_skip2
	dec h
	jp slide_up_b_add_skip2
; 477Fh. L is byte 0Ch and H is byte 0Dh.
slide_up_b_add:
	ld l,(ix+chan.out_period_lo)
	ld h,(ix+chan.out_period_hi)
	ld d,000h
	ld e,(ix+chan.slide_step)
	add hl,de
slide_up_b_add_skip2:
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
	jp nc,pitch_env_step_skip
	inc h
pitch_env_step_skip:
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld e,(ix+chan.pitch_pos)
	ld d,000h
	add hl,de
	ld a,(hl)
	ld (0c662h),a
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
	ld a,(0c662h)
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
; 47FAh. C is A and D is byte 12h.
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
	jp z,pitch_env_apply_skip
	bit 6,a
	ret z
pitch_env_apply_skip:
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
	inc (ix+chan.field_24)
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
; 4862h. Per frame volume step when flags_2b bit 0 is set (and flags_0f bit 2 is clear): out_volume becomes the E of adsr_calc.
adsr_tick:
	bit 2,(ix+chan.flags_0f)
	ret nz
	call adsr_calc
	ld (ix+chan.out_volume),e
	ret
; 486Eh. E is out_volume. Counts phase_time. Attack raises E by one at the rate of field_2d up to peak_volume; then it falls by the decay, holds, and releases once the gate time is over.
adsr_calc:
	ld e,(ix+chan.out_volume)
	inc (ix+chan.phase_time)
	ld b,(ix+chan.phase_time)
	ld a,(ix+chan.gate_ratio)
	or a
	jp z,adsr_calc_skip
	ld a,(ix+chan.gate_ticks)
	cp (ix+chan.delay)
	jp nc,venv_release_call
adsr_calc_skip:
	bit 3,(ix+chan.flags_2b)
	jp nz,venv_down_skip2
	bit 1,(ix+chan.flags_2b)
	jp z,venv_down
	dec (ix+chan.field_2d)
	ret nz
	ld a,(ix+chan.field_2e)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.field_2d),a
	inc e
	ld a,e
	cp (ix+chan.peak_volume)
	ret c
	res 1,(ix+chan.flags_2b)
	ld e,(ix+chan.peak_volume)
	ld (ix+chan.phase_time),000h
	ret
; 48B7h. Steps E down and calls 4923h.
venv_down:
	dec e
	call volume_clamp
	ld a,(ix+chan.field_2c)
	cp b
	ret nc
	ld (ix+chan.phase_time),001h
	ld b,001h
	set 3,(ix+chan.flags_2b)
venv_down_skip2:
	bit 2,(ix+chan.flags_2b)
	jp nz,wave_seq_tick
	ld a,(ix+chan.field_22)
	or a
	jp z,venv_down_skip4
	bit 4,(ix+chan.wave_seq_flags)
	jp z,venv_down_skip3
	bit 5,(ix+chan.wave_seq_flags)
	jp nz,venv_down_skip3
	set 5,(ix+chan.wave_seq_flags)
	ld a,(ix+chan.wave_seq1)
	call wave_select
venv_down_skip3:
	bit 4,(ix+chan.flags_2b)
	jp nz,venv_down_sub
	ld a,b
	cp (ix+chan.field_22)
	ret nz
	dec e
venv_down_loop:
	call volume_clamp
	ld (ix+chan.phase_time),000h
	inc (ix+chan.field_24)
	ld a,(ix+chan.field_24)
	cp (ix+chan.field_23)
	ret nz
venv_down_skip4:
	set 2,(ix+chan.flags_2b)
	ret
; 4913h. D is byte 22h. A is E minus D.
venv_down_sub:
	ld d,(ix+chan.field_22)
	ld a,e
	sub d
	ld e,a
	jp venv_down_loop
; 491Ch. Calls 49F2h. E is byte 0Eh.
venv_release_call:
	call release_start
	ld e,(ix+chan.out_volume)
	ret
; 4923h. E is at least min_volume.
volume_clamp:
	jp m,volume_clamp_skip
	ld a,e
	cp (ix+chan.min_volume)
	ret nc
volume_clamp_skip:
	ld e,(ix+chan.min_volume)
	ret
; 492Fh. Returns when bit 4 of byte 3Bh is clear.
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
	jp z,venv_tick_skip
	ld a,(ix+chan.gate_ticks)
	cp (ix+chan.delay)
	jp nc,venv_release
venv_tick_skip:
	bit 7,(ix+chan.env_id)
	ret nz
	dec (ix+chan.phase_time)
	ret nz
	res 7,(ix+chan.env_id)
; 4961h. Reads the next byte of the volume envelope env_id (table at 6430h, indexed by field_22). The high nibble is the time, the low nibble the level; the volume is that level minus volume, never below min_volume. F5h and up are controls.
venv_read:
	push hl
	ld a,(ix+chan.env_id)
	and 07fh
	add a,a
	ld hl,06430h
	add a,l
	ld l,a
	jp nc,venv_read_skip
	inc h
venv_read_skip:
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld e,(ix+chan.field_22)
	ld d,000h
	add hl,de
	ld a,(hl)
	ld (0c662h),a
	ex de,hl
	pop hl
	cp 0f5h
	jp nc,venv_ctrl
	srl a
	srl a
	srl a
	srl a
	ld (ix+chan.phase_time),a
	inc (ix+chan.field_22)
	ld a,(0c662h)
	and 00fh
	or a
	sbc a,(ix+chan.volume)
venv_read_loop:
	jp c,volume_zero
	ld b,(ix+chan.min_volume)
	cp b
	jp nc,volume_zero_skip
	ld (ix+chan.out_volume),b
	ret
; 49ABh. Level below volume: out_volume is 0.
volume_zero:
	xor a
volume_zero_skip:
	ld (ix+chan.out_volume),a
	ret
; 49B0h. Envelope byte F5h or more: FBh loops, FCh and up hold, the others set the loop position.
venv_ctrl:
	cp 0fbh
	jp z,venv_loop
	jp nc,venv_hold
	inc (ix+chan.field_22)
	ld a,(ix+chan.field_22)
	ld (ix+chan.field_23),a
	jp venv_read
; 49C4h. Counts the loops; at the count in the next byte moves on, otherwise returns to the loop position.
venv_loop:
	inc de
	inc (ix+chan.field_24)
	ld a,(de)
	cp (ix+chan.field_24)
	jp nz,venv_back
	ld (ix+chan.field_24),000h
	ld (ix+chan.field_23),000h
	inc (ix+chan.field_22)
	inc (ix+chan.field_22)
	jp venv_read
; 49E0h. Back to the loop position field_23.
venv_back:
	ld a,(ix+chan.field_23)
	ld (ix+chan.field_22),a
	jp venv_read
; 49E9h. Sets bit 7 of env_id: holds the level until the gate time ends.
venv_hold:
	set 7,(ix+chan.env_id)
	ret
; 49EEh. Clears bit 7 of env_id, then starts the release.
venv_release:
	res 7,(ix+chan.env_id)
; 49F2h. The note ends. Freezes the pitch envelope if bit 1 of slide_flags is set, switches to wave_seq3 if wave_seq_flags allow it, then lowers out_volume by the low nibble of field_28 every high-nibble frames, or sets it at once.
release_start:
	bit 1,(ix+chan.slide_flags)
	jp z,release_start_skip
	set 0,(ix+chan.slide_flags)
release_start_skip:
	bit 4,(ix+chan.wave_seq_flags)
	jp z,release_start_skip2
	bit 7,(ix+chan.wave_seq_flags)
	jp nz,release_start_skip2
	set 7,(ix+chan.wave_seq_flags)
	ld a,(ix+chan.wave_seq3)
	call wave_select
release_start_skip2:
	ld a,(ix+chan.field_28)
	and 0f0h
	jp nz,release_tick
	ld a,(ix+chan.field_28)
	and 00fh
	ld (ix+chan.out_volume),a
	ret
; 4A26h. Counts field_27 down. At 0 reloads it and lowers out_volume by the low nibble of field_28.
release_tick:
	dec (ix+chan.field_27)
	ret nz
	ld a,(ix+chan.field_28)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.field_27),a
	ld a,(ix+chan.field_28)
	and 00fh
	ld b,a
	ld a,(ix+chan.out_volume)
	sub b
	jp venv_read_loop
; 4A43h. Per frame while a wave morph runs (C68Bh bit 0, SCC 2 only). Counts C689h down; at 0 reloads it from C68Ah and blends the working wave C663h one step toward the target wave.
morph_tick:
	ld a,(0c68bh)
	bit 1,a
	ret nz
	ld a,(0c689h)
	dec a
	ld (0c689h),a
	ret nz
	ld a,(0c68ah)
	ld (0c689h),a
	set 7,(ix+chan.flags_2b)
	ld a,(0c688h)
	or a
	jp z,morph_mark_a
	cp 00fh
	jp z,morph_mark_b
	ld a,(0c687h)
	inc a
	ld (0c687h),a
	cp 010h
	jp z,morph_check
	ld a,(0c68bh)
	bit 2,a
	jp z,morph_use_b
	bit 5,a
	jp z,morph_use_b
	ld hl,0c683h
	jp morph_blend
; 4A86h. HL is C685h.
morph_use_b:
	ld hl,0c685h
	jp morph_blend
; 4A8Ch. Bit 2 of C68Bh clear jumps to 4B3Eh.
morph_check:
	ld a,(0c68bh)
	bit 2,a
morph_check_skip2:
	jp z,morph_mark_b
	ld a,(0c688h)
	ld (0c687h),a
	ld a,(0c68bh)
	bit 5,a
	jp z,morph_to_b
	call morph_copy_a
	ld hl,0c685h
	res 5,a
	ld (0c68bh),a
	jp morph_blend
; 4AB0h. Calls 4B46h. HL is C683h.
morph_to_b:
	call morph_copy_b
	ld hl,0c683h
	set 5,a
	ld (0c68bh),a
; 4ABBh. HL is the address of a wave address. Moves each of the 32 samples of C663h toward the sample of that wave by a step scaled by C688h.
morph_blend:
	push ix
	ld ix,0c663h
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,0c663h
	ld b,020h
morph_blend_loop:
	ld a,(hl)
	add a,080h
	ld c,a
	ld a,(de)
	add a,080h
	cp c
	jp z,morph_sub_skip2
	ld (ix+000h),c
	jp c,morph_sub
	sub c
	call morph_step
	push bc
	ld c,a
	ld a,(0c688h)
	ld b,a
	ld a,c
morph_blend_loop2:
	add a,a
	djnz morph_blend_loop2
	pop bc
	add a,(ix+000h)
	ld c,080h
	sub c
	ld (ix+000h),a
	jp morph_sub_skip2
; 4AF5h. Subtracts C from A.
morph_sub:
	sub c
	ld c,a
	xor a
	sub c
	call morph_step
	push bc
	ld c,a
	ld a,(0c688h)
	ld b,a
	ld a,c
morph_sub_loop:
	add a,a
	djnz morph_sub_loop
	pop bc
	ld c,a
	ld a,(ix+000h)
	sub c
	ld c,080h
	sub c
	ld (ix+000h),a
morph_sub_skip2:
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
; 4B26h. Sets bit 1 of C68Bh.
morph_mark_a:
	ld a,(0c68bh)
	set 1,a
	ld (0c68bh),a
; 4B2Eh. Copies the wave at the address in C683h to the working wave C663h.
morph_copy_a:
	ld hl,0c683h
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,0c663h
	ld bc,00020h
	ldir
	ret
; 4B3Eh. Sets bit 1 of C68Bh.
morph_mark_b:
	ld a,(0c68bh)
	set 1,a
	ld (0c68bh),a
; 4B46h. Copies the wave at the address in C685h to the working wave C663h.
morph_copy_b:
	ld hl,0c685h
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,0c663h
	ld bc,00020h
	ldir
	ret
; 4B56h. Per frame while C640h bit 0 is set. C641h counts to 25h, then C642h counts to 0Fh. At 0Fh it cuts the channel group chosen by the other bits of C640h and cancels the fade.
fade_tick:
	ld hl,0c641h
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
	ld a,(0c640h)
	bit 7,a
	jp nz,end_chans_480
	bit 6,a
	jp nz,fade_tick_skip2
	bit 3,a
	jp nz,end_chans_580
	bit 4,a
	jp nz,fade_tick_skip
	ld ix,0c480h
	call chan_end
	ld ix,0c4c0h
	call chan_end
fade_tick_skip:
	ld ix,0c400h
	call chan_end
	ld ix,0c580h
	call chan_end
fade_tick_skip2:
	ld ix,0c540h
	call chan_end
fade_tick_loop:
	ld ix,0c440h
	call chan_end
	ld ix,0c500h
	call chan_end
	ld ix,0c5c0h
	call chan_end
	call fade_cancel
	ret
; 4BB9h. IX is C480h, then it calls 4C19h.
end_chans_480:
	ld ix,0c480h
	call chan_end
	ld ix,0c4c0h
	call chan_end
	call fade_cancel
	ret
; 4BCBh. IX is C580h, then it calls 4C19h.
end_chans_580:
	ld ix,0c580h
	call chan_end
	jp fade_tick_loop
; 4BD5h. E is a volume. If this channel (C644h) is in the fading group, E drops by the fade step C642h, never below 0.
fade_volume:
	ld hl,0c640h
	bit 5,(hl)
	jp nz,fade_subtract
	ld a,(0c644h)
	bit 7,(hl)
	jp nz,fade_test_0c
	bit 6,(hl)
	jp nz,fade_test_b2
	bit 3,(hl)
	jp nz,fade_test_d3
	and 0f3h
	ret z
	jp fade_subtract
; 4BF5h. Returns when bits 2 and 3 of A are clear.
fade_test_0c:
	and 00ch
	ret z
	jp fade_subtract
; 4BFBh. Returns when A masked with B2h is 0.
fade_test_b2:
	and 0b2h
	ret z
	jp fade_subtract
; 4C01h. Returns when A masked with D3h is 0.
fade_test_d3:
	and 0d3h
	ret z
; 4C04h. E is E minus C642h, or 0. A muted channel (flags_0f bit 2) gets 0.
fade_subtract:
	bit 2,(ix+chan.flags_0f)
	jp nz,fade_e_zero
	ld a,(0c642h)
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
; 4C19h. FFh in a stream: the channel is over. The song ids that end on PSG A (C644h is 1) tell the game: 82h and 88h set C690h, A6h C693h, A1h C692h, 86h C694h, 94h C695h, 73h C696h, 8Dh CB58h. On the channel at C580h (SCC 4), 8Ch and 8Eh set C68Eh. Then chan_clear.
chan_end:
	ld a,(0c644h)
	cp 001h
	jp nz,end_test_scc4
	ld a,(ix+chan.song_id)
	cp 082h
	jp z,chan_end_skip
	cp 088h
	jp nz,end_test_a6
chan_end_skip:
	ld a,001h
	ld (0c690h),a
	xor a
	ld (0c697h),a
	jp chan_clear
; 4C3Ah. Not 82h or 88h. A6h sets C693h.
end_test_a6:
	cp 0a6h
	jp nz,end_test_a1
	ld a,001h
	ld (0c693h),a
	jp chan_clear
; 4C47h. Not A6h. A1h sets C692h.
end_test_a1:
	cp 0a1h
	jp nz,end_test_86
	ld a,001h
	ld (0c692h),a
	jp chan_clear
; 4C54h. Not A1h. 86h sets C694h.
end_test_86:
	cp 086h
	jp nz,end_test_94
	ld a,001h
	ld (0c694h),a
	jp chan_clear
; 4C61h. Not 86h. 94h sets C695h.
end_test_94:
	cp 094h
	jp nz,end_test_73
	ld a,001h
	ld (0c695h),a
	jp chan_clear
; 4C6Eh. Not 94h. 73h sets C696h.
end_test_73:
	cp 073h
	jp nz,end_test_8d
	ld a,001h
	ld (0c696h),a
	jp chan_clear
; 4C7Bh. Not 73h. 8Dh sets CB58h.
end_test_8d:
	cp 08dh
	jp nz,chan_clear
	ld a,001h
	ld (0cb58h),a
	jp chan_clear
; 4C88h. Not PSG A. On SCC 4 (C644h is 40h), 8Ch and 8Eh set C68Eh.
end_test_scc4:
	ld a,(0c644h)
	cp 040h
	jp nz,chan_clear
	ld a,(ix+chan.song_id)
	cp 08ch
	jp z,end_test_scc4_skip
	cp 08eh
	jp nz,chan_clear
end_test_scc4_skip:
	ld a,001h
	ld (0c68eh),a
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
	ld (ix+chan.flags_0f),a
	ld (ix+chan.flags_10),a
	ld (ix+chan.flags_2b),a
	ld a,(0c644h)
	cp 008h
	ret nc
	cp 004h
	ld hl,0c647h
	jp nz,flags_res23
	res 0,(hl)
	res 1,(hl)
	bit 3,(hl)
	ret z
	bit 2,(hl)
	ret z
	set 2,(hl)
	res 3,(hl)
	ret
; 4CDEh. Clears bits 2 and 3 of the byte at HL.
flags_res23:
	res 2,(hl)
	res 3,(hl)
	ret
; 4CE3h. A is a song id. Ids 6Ah to EFh load C68Fh from song_banks (index id minus 6Ah).
song_bank_select:
	cp 06ah
	ret c
	cp 0f0h
	ret nc
	sub 06ah
	ld hl,song_banks
	add a,l
	ld l,a
	jp nc,song_bank_select_skip
	inc h
song_bank_select_skip:
	ld a,(hl)
	ld (0c68fh),a
	ret
; 4CF9h. One byte per song id from 6Ah to AAh: the bank that sound_play selects at A000h (through B000h) for that song data.
song_banks:
	defb 014h,014h,037h,037h,037h,037h,037h,037h,037h,037h,013h,014h,03bh,016h,03bh,014h
	defb 017h,014h,013h,013h,037h,03bh,015h,013h,014h,013h,015h,013h,013h,013h,013h,015h
	defb 014h,013h,03bh,014h,015h,015h,015h,015h,015h,014h,013h,013h,015h,015h,014h,015h
	defb 03bh,015h,015h,013h,03bh,015h,014h,015h,016h,016h,017h,014h,013h,017h,017h,017h
	defb 013h
; 4D3Ah. Selects the bank in C68Fh at A000h.
bank_a000_select:
	ld a,(0c68fh)
	ld (0b000h),a
	ret
; 4D41h. A is a command D0h or more. Jumps through the table jt_cmd (47 words) at A minus D0h; DE is the stream position.
cmd_dispatch:
	sub 0d0h
	ld hl,jt_cmd
	add a,a
	add a,l
	ld l,a
	jp nc,cmd_dispatch_skip
	inc h
cmd_dispatch_skip:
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
	defw cmd_event_d7d1
	defw cmd_vol_env
	defw cmd_flags10_res7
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
	defw cmd_morph_bit3
	defw cmd_morph_bit6
	defw cmd_wave_seq
	defw cmd_mark
	defw cmd_morph_off
	defw cmd_flags10_set7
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
	jp z,cmd_slide_flags_bc
	ld (ix+chan.slide_flags),038h
	jp slide_params
; 4DE3h. Stores BCh in byte 3Ah.
cmd_slide_flags_bc:
	ld (ix+chan.slide_flags),0bch
	jp slide_params
; 4DEAh. Command DAh. slide_flags 2, with bit 7 set unless the next byte is D6h; reads slide_step.
cmd_bend:
	ld (ix+chan.slide_flags),002h
	inc de
	ld a,(de)
cmd_bend_skip:
	cp 0d6h
	jp z,cmd_bend_skip2
	set 7,(ix+chan.slide_flags)
cmd_bend_skip2:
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
; 4E0Ah. Command DDh. Sets bit 2 of D7D1h, a flag the game reads (see area_flags).
cmd_event_d7d1:
	push hl
	ld hl,0d7d1h
	set 2,(hl)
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
; 4E22h. gate_ratio is the low nibble of the byte, then field_28 and field_27 (its high nibble) come from the next.
env_gate_params:
	ld a,(de)
	and 00fh
	ld (ix+chan.gate_ratio),a
	inc de
	ld a,(de)
	ld (ix+chan.field_28),a
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.field_27),a
	ret
; 4E37h. Command DFh. Clears bit 7 of flags_10.
cmd_flags10_res7:
	res 7,(ix+chan.flags_10)
	ret
; 4E3Ch. Commands E0h and E2h. Clears bit 7 of flags_10, flags_0f is the low 2 bits of the command byte (the drum note layout), and fixed_len is the next byte. A layout of 0 does not consume it.
cmd_drum_fmt:
	res 7,(ix+chan.flags_10)
	ld a,(de)
	and 003h
	ld (ix+chan.flags_0f),a
	ld b,a
	inc de
	ld a,(de)
	ld (ix+chan.fixed_len),a
	ld a,b
	or a
	ret nz
	dec de
	ret
; 4E51h. Commands E1h and E3h. As cmd_drum_fmt; on PSG C (C644h is 4) it also turns the noise on in C647h.
cmd_drum_fmt_noise:
	ld a,(0c644h)
	cp 004h
	ld a,(0c647h)
	jp nz,drum_fmt_set2
	set 0,a
	res 1,a
	ld (0c647h),a
	jp cmd_drum_fmt
; 4E66h. Sets bit 2 of A, clears bit 3, and stores it at C647h.
drum_fmt_set2:
	set 2,a
	res 3,a
	ld (0c647h),a
	jp cmd_drum_fmt
; 4E70h. Command E4h. The next byte and 1Fh is the PSG noise period (register 6): stored in C645h on PSG C, otherwise in C646h, with a flag in C647h so that the output stage writes it.
cmd_noise_period:
	inc de
	ld a,(de)
	and 01fh
	ld b,a
	ld a,(0c644h)
	cp 004h
	ld a,b
	jp nz,drum_fmt_store_46
	ld (0c645h),a
	ld a,(0c647h)
	set 0,a
	res 1,a
	ld (0c647h),a
	ret
; 4E8Ch. Stores A at C646h and sets bit 2 of C647h.
drum_fmt_store_46:
	ld (0c646h),a
	ld a,(0c647h)
	set 2,a
	res 3,a
	ld (0c647h),a
	ret
; 4E9Ah. Command E5h. Clears bit 3 and sets bit 2 of flags_0f. The three bytes after it are the PSG envelope shape (register 13) and period high and low (registers 12 and 11); C647h flags them for the output stage.
cmd_hw_env:
	inc de
	res 3,(ix+chan.flags_0f)
	ld a,(de)
	ld (0c648h),a
	ld hl,0c647h
	ld a,(hl)
	set 5,a
	ld (hl),a
; 4EAAh. Command E6h. As cmd_hw_env without the shape: period high and low.
cmd_hw_env_period:
	inc de
	ld a,(de)
	ld (0c64ah),a
	ld hl,0c647h
	ld a,(hl)
	set 6,a
	ld (hl),a
; 4EB6h. Command E7h. As cmd_hw_env with only the low period byte.
cmd_hw_env_fine:
	inc de
	ld a,(de)
	ld (0c649h),a
	ld hl,0c647h
	ld a,(hl)
	set 7,a
	ld (hl),a
	set 2,(ix+chan.flags_0f)
	ret
; 4EC7h. Command E8h. Clears C647h and bits 2 and 3 of flags_0f.
cmd_hw_env_off:
	ld hl,0c647h
	xor a
	ld (hl),a
	ld a,(ix+chan.flags_0f)
	and 0f3h
	ld (ix+chan.flags_0f),a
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
; 4EE7h. Command EBh. Turns env_id off and sets up ADSR: flags_2b gets bit 0, the high nibble of the next byte starts field_2c (a value of 8 or more sets bits 1 and 5), the low nibble field_22 (8 or more sets bit 4), then field_23 and env_gate_params.
cmd_adsr:
	inc de
	ld (ix+chan.env_id),000h
	ld a,(ix+chan.flags_2b)
	and 080h
	or 001h
	ld (ix+chan.flags_2b),a
	ld a,(de)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	cp 008h
	jp c,cmd_adsr_skip
	set 1,(ix+chan.flags_2b)
	set 5,(ix+chan.flags_2b)
	res 3,a
cmd_adsr_skip:
	ld (ix+chan.field_2c),a
	ld a,(de)
	and 00fh
	cp 008h
	jp c,cmd_adsr_skip2
	set 4,(ix+chan.flags_2b)
	res 3,a
cmd_adsr_skip2:
	ld (ix+chan.field_22),a
	inc de
	ld a,(de)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.field_23),a
	jp env_gate_params
; 4F2Eh. Command ECh. Keeps only bits 6 and 7 of flags_2b: ends ADSR.
cmd_adsr_off:
	ld a,(ix+chan.flags_2b)
	and 0c0h
	ld (ix+chan.flags_2b),a
	ret
; 4F37h. Command EDh. field_2e is the next byte, field_2d its high nibble.
cmd_adsr_attack:
	inc de
	ld a,(de)
	ld (ix+chan.field_2e),a
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+chan.field_2d),a
	ret
; 4F46h. Command EEh. detune is the next byte (bit 7 set subtracts); sets bit 1 of flags_10.
cmd_detune:
	inc de
	ld a,(de)
	ld (ix+chan.detune),a
	set 1,(ix+chan.flags_10)
	ret
; 4F50h. Command EFh. Clears bit 1 of flags_10.
cmd_detune_off:
	res 1,(ix+chan.flags_10)
	ret
; 4F55h. Command F0h. pitch_id is the next byte (0 turns it off, otherwise bit 7 is set). Then a byte: its high nibble n sets field_32 (0 for 0, tempo for 1, otherwise out_volume plus tempo times n minus 1) and its low nibble is pitch_mul.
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
	jp z,cmd_pitch_env_loop2
	dec a
	jp z,cmd_pitch_env_tempo
	ld c,a
	ld a,(ix+chan.out_volume)
cmd_pitch_env_loop:
	add a,(ix+chan.tempo)
	dec c
	jp nz,cmd_pitch_env_loop
cmd_pitch_env_loop2:
	ld (ix+chan.field_32),a
	ld a,(de)
	and 00fh
	ld (ix+chan.pitch_mul),a
	ret
; 4F87h. Jumps to 4F7Dh with byte 15h in A.
cmd_pitch_env_tempo:
	ld a,(ix+chan.tempo)
	jp cmd_pitch_env_loop2
; 4F8Dh. Command F1h. Clears bit 4 of wave_seq_flags and sets C68Bh to 1 (5 when bit 7 of the first byte is set). Loads C683h to C68Ah: two wave addresses (wave_addr), the step C688h and the rate C68Ah.
cmd_wave_morph:
	res 4,(ix+chan.wave_seq_flags)
	ld a,001h
	ld (0c68bh),a
	inc de
	ld a,(de)
	bit 7,a
	jp z,cmd_wave_morph_skip
	res 7,a
	ld c,a
	ld a,005h
	ld (0c68bh),a
	ld a,c
cmd_wave_morph_skip:
	call wave_addr
	ld a,(hl)
	ld (0c683h),a
	inc hl
	ld a,(hl)
	ld (0c684h),a
	inc de
	ld a,(de)
	call wave_addr
	ld a,(hl)
	ld (0c685h),a
	inc hl
	ld a,(hl)
	ld (0c686h),a
	inc de
	ld a,(de)
	and 00fh
	ld (0c688h),a
	inc de
	ld a,(de)
	ld (0c68ah),a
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
; 4FD6h. Command F2h. A next byte of 0 clears bit 3 of C68Bh, anything else sets it.
cmd_morph_bit3:
	inc de
	ld a,(de)
	or a
	ld a,(0c68bh)
	jp z,morph_bit3_clear
	set 3,a
	ld (0c68bh),a
	ret
; 4FE5h. Clears bit 3 of A and stores it at C68Bh.
morph_bit3_clear:
	res 3,a
	ld (0c68bh),a
	ret
; 4FEBh. Command F3h. A next byte of 0 clears bit 6 of C68Bh, anything else sets it.
cmd_morph_bit6:
	inc de
	ld a,(de)
	or a
	ld a,(0c68bh)
	jp z,morph_bit6_clear
	set 6,a
	ld (0c68bh),a
	ret
; 4FFAh. Clears bit 6 of A and stores it at C68Bh.
morph_bit6_clear:
	res 6,a
	ld (0c68bh),a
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
; 5020h. Command F6h. Clears C68Bh.
cmd_morph_off:
	xor a
	ld (0c68bh),a
	ret
; 5025h. Command F7h. Sets bit 7 of flags_10 and stores the next byte in field_20.
cmd_flags10_set7:
	set 7,(ix+chan.flags_10)
	inc de
	ld a,(de)
	ld (ix+chan.field_20),a
	ret
; 502Fh. Command F8h. Clears bit 4 of wave_seq_flags and selects the wave of the next byte (wave_select).
cmd_wave:
	res 4,(ix+chan.wave_seq_flags)
	inc de
	ld a,(de)
; 5035h. A is a wave id. Sets bit 7 of flags_2b (the SCC stage reloads the wave) and wave_lo/hi to the address in wave_ptrs.
wave_select:
	set 7,(ix+chan.flags_2b)
	ld hl,wave_ptrs
	add a,a
	add a,l
	ld l,a
	jp nc,wave_select_skip
	inc h
wave_select_skip:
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
; 5097h. Command FEh. mode is the next byte. Mode 1 restores flags_10 and flags_2b from kept_10 and kept_2b; leaving mode 1 saves them and clears both.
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
	ld a,(ix+chan.flags_10)
	ld (ix+chan.kept_10),a
	ld a,(ix+chan.flags_2b)
	ld (ix+chan.kept_2b),a
	xor a
	ld (ix+chan.flags_10),a
	ld (ix+chan.flags_2b),a
	ret
; 50BCh. Returns when A is 1.
flags_restore:
	cp 001h
	ret z
	ld a,(ix+chan.kept_10)
	ld (ix+chan.flags_10),a
	ld a,(ix+chan.kept_2b)
	ld (ix+chan.flags_2b),a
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
; 50E7h. Returns when bit 0 of C40Fh is clear.
scc_gate_both:
	ld a,(0c40fh)
	bit 0,a
	ret z
	ld a,(0c48fh)
	bit 0,a
	ret z
	ld hl,0c40fh
	res 1,(hl)
	res 0,(hl)
	ret
; 50FBh. Writes the PSG tone period (registers 0 to 5) and volume (8 to 10) of the three PSG channels from out_period and out_volume.
psg_tone_out:
	ld b,000h
	ld c,008h
	ld hl,0c40ch
	call psg_chan_out
	ld hl,0c44ch
	call psg_chan_out
	ld hl,0c48ch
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
; 512Ch. Writes the noise period (register 6) from C645h or C646h when flagged in C647h.
psg_noise_out:
	ld hl,0c647h
	bit 0,(hl)
	jp z,psg_env_test
	res 0,(hl)
	set 1,(hl)
	ld a,(0c645h)
	ld e,a
	ld a,006h
	jp psg_env_test_skip2
; 5141h. Returns when bit 1 of the byte at HL is set.
psg_env_test:
	bit 1,(hl)
	ret nz
	bit 2,(hl)
	ret z
	res 2,(hl)
	set 3,(hl)
	ld a,(0c646h)
	ld e,a
	ld a,006h
psg_env_test_skip2:
	jp psg_write
; 5154h. Writes the envelope registers 11, 12 and 13 from C649h, C64Ah and C648h when flagged in C647h.
psg_env_out:
	ld hl,0c647h
	bit 7,(hl)
	ret z
	res 7,(hl)
	ld a,(0c649h)
	ld e,a
	ld a,00bh
	call psg_write
	bit 6,(hl)
	ret z
	res 6,(hl)
	ld a,(0c64ah)
	ld e,a
	ld a,00ch
	call psg_write
	bit 5,(hl)
	ret z
	res 5,(hl)
	ld a,(0c648h)
	ld e,a
	ld a,00dh
	jp psg_write
; 5181h. Builds the mixer value from the flags_0f of the three channels with mixer_bits_a to c and writes register 7.
psg_mixer_out:
	ld hl,0c40fh
	ld a,(hl)
	ld hl,mixer_bits_a
	call mixer_index
	ld b,(hl)
	ld hl,0c44fh
	ld a,(hl)
	ld hl,mixer_bits_b
	call mixer_index
	ld c,(hl)
	ld hl,0c48fh
	ld a,(hl)
	ld hl,mixer_bits_c
	call mixer_index
	ld a,(hl)
	or b
	or c
; 51A4h. A is the mixer value. Stores it in C643h and writes it to register 7.
psg_mixer_set:
	ld e,a
	ld (0c643h),a
	ld a,007h
	jp psg_write
; 51ADh. HL plus A and 3.
mixer_index:
	and 003h
	ld e,a
	ld d,000h
	add hl,de
	ret
; 51B4h. PSG mixer bits for channel A, indexed by flags_0f and 3: bit 0 is noise on, bit 1 is tone on. 80h is both, 89h is neither.
mixer_bits_a:
	defb 089h,081h,088h,080h
; 51B8h. As mixer_bits_a, for channel B.
mixer_bits_b:
	defb 092h,082h,090h,080h
; 51BCh. As mixer_bits_a, for channel C.
mixer_bits_c:
	defb 0a4h,084h,0a0h,080h
; 51C0h. Compares the periods and volumes of the five SCC channels with the register shadow at C64Dh. Changed ones are copied and marked in the bit set at C64Bh and C64Ch.
scc_scan:
	ld ix,0c64bh
	ld bc,0c657h
	ld de,0c64dh
	ld hl,0c4cch
	ld a,(de)
	res 0,(ix+000h)
	cp (hl)
	jp z,scc_scan_skip
	set 0,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_skip:
	inc de
	inc hl
	ld a,(de)
	res 1,(ix+000h)
	cp (hl)
	jp z,scc_scan_skip2
	set 1,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_skip2:
	inc de
	inc hl
	res 2,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_skip3
	set 2,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_skip3:
	inc bc
	ld hl,0c50ch
	ld a,(de)
	res 2,(ix+000h)
	cp (hl)
	jp z,scc_scan_skip4
	set 2,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_skip4:
	inc de
	inc hl
	ld a,(de)
	res 3,(ix+000h)
	cp (hl)
	jp z,scc_scan_skip5
	set 3,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_skip5:
	inc de
	inc hl
	res 3,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_skip6
	set 3,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_skip6:
	inc bc
	ld hl,0c54ch
	ld a,(de)
	res 4,(ix+000h)
	cp (hl)
	jp z,scc_scan_skip7
	set 4,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_skip7:
	inc de
	inc hl
	ld a,(de)
	res 5,(ix+000h)
	cp (hl)
	jp z,scc_scan_skip8
	set 5,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_skip8:
	inc de
	inc hl
scc_scan_skip9:
	res 4,(ix+001h)
scc_scan_skip10:
	ld a,(bc)
scc_scan_skip11:
	cp (hl)
scc_scan_skip12:
	jp z,scc_scan_skip14
scc_scan_skip13:
	set 4,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_skip14:
	inc bc
	ld hl,0c58ch
	ld a,(de)
	res 6,(ix+000h)
	cp (hl)
	jp z,scc_scan_skip15
	set 6,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_skip15:
	inc de
	inc hl
	ld a,(de)
	res 7,(ix+000h)
	cp (hl)
	jp z,scc_scan_skip16
	set 7,(ix+000h)
	ld a,(hl)
	ld (de),a
scc_scan_skip16:
	inc de
	inc hl
	res 5,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_skip17
	set 5,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_skip17:
	inc bc
	ld hl,0c5cch
	ld a,(de)
	res 0,(ix+001h)
	cp (hl)
	jp z,scc_scan_skip18
	set 0,(ix+001h)
	ld a,(hl)
	ld (de),a
scc_scan_skip18:
	inc de
	inc hl
	ld a,(de)
	res 1,(ix+001h)
	cp (hl)
	jp z,scc_scan_skip19
	set 1,(ix+001h)
	ld a,(hl)
	ld (de),a
scc_scan_skip19:
	inc de
	inc hl
	res 6,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,scc_scan_skip20
	set 6,(ix+001h)
	ld a,(hl)
	ld (bc),a
scc_scan_skip20:
	inc bc
	ret
; 52D4h. Builds a bit for each SCC channel whose flags_0f is non-zero and, when it differs from C65Ch, stores it and marks bit 7 of C64Ch. C65Ch is the SCC channel enable (988Fh).
scc_gate_scan:
	ld e,000h
	ld hl,0c4cfh
	ld c,001h
	ld a,(hl)
	or a
	jp z,scc_gate_scan_skip
	ld a,c
scc_gate_scan_skip:
	or e
	ld e,a
	ld hl,0c50fh
	sla c
	ld a,(hl)
	or a
	jp z,scc_gate_scan_skip2
	ld a,c
scc_gate_scan_skip2:
	or e
	ld e,a
	ld hl,0c54fh
	sla c
	ld a,(hl)
	or a
	jp z,scc_gate_scan_skip3
	ld a,c
scc_gate_scan_skip3:
	or e
	ld e,a
	ld hl,0c58fh
	sla c
	ld a,(hl)
	or a
	jp z,scc_gate_scan_skip4
	ld a,c
scc_gate_scan_skip4:
	or e
	ld e,a
	ld hl,0c5cfh
	sla c
	ld a,(hl)
	or a
	jp z,scc_gate_scan_skip5
	ld a,c
scc_gate_scan_skip5:
	or e
	ld e,a
	ld hl,0c65ch
	ld a,(hl)
	cp e
	jp z,scc_gate_clear
	ld (hl),e
	ld hl,0c64ch
	set 7,(hl)
	ret
; 5326h. Clears bit 7 of C64Ch.
scc_gate_clear:
	ld hl,0c64ch
	res 7,(hl)
	ret
; 532Ch. Writes the registers marked in C64Bh and C64Ch from the shadow C64Dh to the SCC at 9880h (period, volume, enable) with scc_store.
scc_flush:
	ld ix,0c64bh
	ld hl,0c64dh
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
; 53CFh. Copies the waveform of each SCC channel whose flags_2b bit 7 is set (wave_lo/hi) to its wave RAM, 9800h, 9820h, 9840h and 9860h. While a morph runs SCC 2, and SCC 3 with bit 3 of C68Bh, take the buffer C663h instead.
scc_waves:
	ld ix,0c4c0h
	bit 7,(ix+chan.flags_2b)
	jp z,scc_waves_skip
	res 7,(ix+chan.flags_2b)
	ld l,(ix+chan.wave_lo)
	ld h,(ix+chan.wave_hi)
	ld de,09800h
	call scc_wave_copy
scc_waves_skip:
	ld a,(0c68bh)
	res 4,a
	ld (0c68bh),a
	ld ix,0c500h
	bit 7,(ix+chan.flags_2b)
	jp z,scc_wave_load_skip3
	res 7,(ix+chan.flags_2b)
	bit 0,a
	jp z,scc_wave_load
	set 4,a
	ld (0c68bh),a
	ld hl,0c663h
	jp scc_wave_load_skip2
; 5411h. L and H are bytes 1Bh and 1Ch. DE is 9820h.
scc_wave_load:
	ld l,(ix+chan.wave_lo)
	ld h,(ix+chan.wave_hi)
scc_wave_load_skip2:
	ld de,09820h
	call scc_wave_copy
scc_wave_load_skip3:
	ld a,(0c68bh)
	bit 3,a
	jp z,scc_wave_ch4
	bit 4,a
	jp z,scc_wave_ch4_skip3
	ld hl,0c663h
	jp scc_wave_ch4_skip2
; 5430h. IX is C540h. Bit 7 of byte 2Bh clear jumps to 544Bh.
scc_wave_ch4:
	ld ix,0c540h
	bit 7,(ix+chan.flags_2b)
	jp z,scc_wave_ch4_skip3
	res 7,(ix+chan.flags_2b)
	ld l,(ix+chan.wave_lo)
	ld h,(ix+chan.wave_hi)
scc_wave_ch4_skip2:
	ld de,09840h
	call scc_wave_copy
scc_wave_ch4_skip3:
	ld ix,0c580h
	bit 7,(ix+chan.flags_2b)
	ret z
	res 7,(ix+chan.flags_2b)
	ld l,(ix+chan.wave_lo)
	ld h,(ix+chan.wave_hi)
	ld de,09860h
; 5461h. HL is a wave, DE the wave RAM. Mutes the SCC enable (988Fh), copies 32 bytes, restores it from C65Ch.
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
	ld a,(0c65ch)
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
