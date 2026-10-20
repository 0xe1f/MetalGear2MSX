; Bank 08 at A000h. page_a000_08 maps this window.

; A000h. Increments D422h and dispatches the actor state.
step_22:
	ld hl,0d422h
	inc (hl)
	ld a,(ix+001h)
	call dispatch_a
	defw k0,k1,k2,k3,k4,k5,k6,k7
	defw 08ecdh,08ed9h,k8,k3,k9,ka
; A026h. Clears D422h, calls 08E37h with A of 1, and advances the state.
k0:
	xor a
	ld (0d422h),a
	inc a
	call bank_04_05.call_b592
adv_st:
	inc (ix+001h)
	ret
; A032h. Sets byte 0Ch to 1, calls 081C5h, and advances the state.
k1:
	ld (ix+00ch),001h
	call bank_04_05.unpack_2e
	jp adv_st
; A03Ch. Byte 3 below 70h takes the 09022h path.
k2:
	ld a,(ix+003h)
	cp 070h
	jp c,to_22
; A044h. Sets byte 0Dh to 4 and byte 0Eh to 30h, then advances the state.
k8:
	ld (ix+00dh),004h
	ld (ix+00eh),030h
	xor a
	ld (ix+00ch),a
	ld (ix+00fh),a
	jr adv_st
; A055h. Screen 9 sets D509h when byte 3 is under the phase limit.
k4:
	ld a,(0ca5fh)
	and a
	ld b,02ch
	jr z,chk_7
	ld b,030h
chk_7:
	ld a,(ix+007h)
	rla
	jr nc,to_22
	ld a,(ix+003h)
	cp b
	jr nc,to_22
	ld a,(0ca4bh)
	cp 009h
	jr nz,adv_st
	ld a,001h
	ld (0d509h),a
	jr adv_st
to_22:
	ld b,006h
	jp bank_04_05.fr_inc
; A07Eh. Sets the state to 4 and calls 08E37h with A of 0.
k7:
	ld (ix+001h),004h
	xor a
	jp bank_04_05.call_b592
; A086h. Counts byte 0Eh down and reloads byte 0Dh from four bytes.
k3:
	dec (ix+00eh)
	jr z,end_e
	ld a,(ix+00eh)
	and 007h
	ret nz
	ld a,(ix+00fh)
	inc a
	and 003h
	ld (ix+00fh),a
	ld hl,tab_ac
	call add_hl_a
	ld a,(hl)
	ld (ix+00dh),a
	ret
end_e:
	xor a
	call bank_04_05.call_b592
; A0A9h. Jumps to the state advance.
k5:
	jp adv_st
tab_ac:
	defb 004h,005h,004h,006h
; A0B0h. Calls 08273h and 080F3h, then sets the state to 0Dh.
k6:
	defb 0cdh,073h,082h
	call bank_04_05.bank_ba17
	ld (ix+001h),00dh
	ret
; A0BBh. Clears D416h, stores 20h at D417h, and jumps to 0834Ch.
ka:
	xor a
	ld (0d416h),a
	ld a,020h
	ld (0d417h),a
	jp bank_04_05.drop_13
; A0C7h. Calls 08E37h with byte 1Eh and restores the saved bytes.
k9:
	ld a,(ix+01eh)
	call bank_04_05.call_b592
	ld a,(ix+024h)
	ld (ix+003h),a
	ld a,(ix+025h)
	ld (ix+005h),a
	ld a,(ix+021h)
	ld (ix+001h),a
	ld a,(ix+023h)
	ld (ix+00ch),a
	ret
; A0E6h. Flips vram_page around the screen check, then restores it.
flip_42:
	ld hl,0d7e1h
	res 3,(hl)
	ld hl,0ca42h
	ld a,(hl)
	push af
	push hl
	xor 001h
	ld (hl),a
	call scr_34
	pop hl
	pop af
	ld (hl),a
	ret
; A0FBh. Pager 3 or 4 selects one byte at CAC9h through CACDh.
scr_34:
	ld a,(0ca4bh)
	ld b,a
	ld a,(0ca4ah)
	cp 003h
	jr z,la11bh
	cp 004h
	ret nz
	ld a,b
	ld hl,0cacch
	cp 005h
	jr z,la136h
	inc hl
	cp 00eh
	jr z,la136h
	cp 013h
	ret nz
	jr la136h
la11bh:
	ld hl,0cacbh
	ld a,(0ca76h)
	cp 00ch
	jr z,la136h
	and a
	ret nz
	ld a,b
	ld hl,0cac9h
	and a
	jr z,la136h
	cp 005h
	jr z,la136h
	cp 010h
	ret nz
	inc hl
la136h:
	ld a,(hl)
	and a
	jp z,c8475_08
	ld a,(0ca4ah)
	sub 003h
	cp 002h
	ret nc
	ld b,a
	ld a,(0cb21h)
	cp 003h
	jr nz,la14eh
	jp colors_bccf
la14eh:
	ld a,(0ca42h)
	push bc
	call clear_c0
	pop bc
	ld hl,0d7e1h
	set 3,(hl)
	ld a,b
	and a
	jr nz,la17ch
	ld a,(0ca76h)
	cp 00ch
	ld de,08828h
	jr z,la177h
	ld a,(0ca4bh)
	and a
	ld de,04888h
	jr z,la177h
	cp 010h
	ld d,0a8h
	ret nz
la177h:
	ld a,053h
	jp blit8_page
la17ch:
	ld a,(0ca4bh)
	cp 00eh
	ld de,01048h
	jr z,la177h
	ret
; A187h. Clears bit 3 of D7E1h, then blanks the display, redraws, and shows it again.
reshow:
	ld hl,0d7e1h
	res 3,(hl)
	call save_map
	call display_off
	call redraw_0408
	call display_on
	call reload_08
	call wait_10
	call display_off
	call wait_10
	call display_on
	call wait_10
	call display_off
	call wait_10
	call display_on
	ld a,(0ca4ah)
	cp 004h
	ret nz
	ld a,(0ca51h)
	cp 009h
	ret nz
	ld a,(0ca5fh)
	and a
	ret nz
	call pin_box
	ret nc
	jp bank_04_05.call_b128
; A1CBh. Counts BC down from 1000h.
wait_10:
	ld bc,01000h
la1ceh:
	push bc
	pop bc
	dec bc
	ld a,b
	or c
	jr nz,la1ceh
	ret
; A1D6h. State 8 jumps to 08ECDh.
st_8:
	ld a,(ix+001h)
	sub 008h
	jp z,flip_sat_0a
	jp z,bank_04_05.kept_wait
	ld a,(ix+000h)
	rla
	ret c
	ld a,(0ca5fh)
	cp 002h
	ret nz
	ld c,(ix+001h)
	jp call_7f37
; A1F2h. State 8 jumps to 08ECDh. State 9 jumps to 08ED9h.
st_9:
	ld a,(ix+001h)
	cp 008h
	jp z,flip_sat_0a
	cp 009h
	jp z,bank_04_05.kept_wait
	call dispatch_a
	defw set_3,gate_00,dec_0e,tick_e,save_c,tick_c
; A20Eh. Calls 08E37h with 3, clears byte 0Fh and D431h, and sets byte 2Ch.
set_3:
	ld a,003h
	call bank_04_05.call_b592
	xor a
	ld (ix+00fh),a
	ld (0d431h),a
	inc a
	ld (ix+02ch),a
	call expand_77ef
la221h:
	inc (ix+001h)
	ret
; A225h. Calls 08100h. Z, or D431h set, continues into the position check.
gate_00:
	call bank_04_05.actor_cell
	jr z,la230h
	ld a,(0d431h)
	and a
	jr z,la27ch
la230h:
	call bank_04_05.pace_fr
	call tmr_19
	ld c,(ix+003h)
	ld b,(ix+005h)
	ld a,(ix+00dh)
	add a,a
	and 00ch
	ld hl,la305h
	call add_hl_a
	call set_a3
	jr c,la281h
	call set_a3
	jr c,la281h
	ld a,(ix+02bh)
	and a
	jr z,la25dh
	call go_de
	jr nc,la281h
la25dh:
	call bank_04_05.bank_b88f
	ret c
	ld a,(ix+00dh)
	rrca
	and 003h
	inc a
	ld (0d432h),a
	ld a,(ix+019h)
	cp 005h
	ld a,02dh
	jr nz,la276h
	ld a,001h
la276h:
	ld (0d431h),a
	jp expand_77ef
la27ch:
	xor a
	ld (0d300h),a
	ret
la281h:
	ld a,(ix+019h)
	cp 005h
	jp nc,la355h
	ld a,(ix+02ch)
	and a
	jp nz,la355h
	ld (ix+00ch),000h
	jp la33eh
; A297h. Sets the low bits of byte 3 to 0Ah and of byte 5 to 8.
snap_a:
	ld a,(ix+003h)
	and 0f8h
	or 00ah
	ld (ix+003h),a
	ld a,(ix+005h)
	and 0f8h
	or 008h
	ld (ix+005h),a
	ret
; A2ACh. Sets D8A3h, adds the word at HL to BC, calls 07F3Dh, and clears D8A3h.
set_a3:
	ld a,001h
	ld (0d8a3h),a
	ld a,c
	add a,(hl)
	ld e,a
	inc hl
	ld a,b
	add a,(hl)
	ld d,a
	inc hl
	push hl
	push bc
	ex de,hl
	call map_blocked
	pop bc
	pop hl
	ld a,000h
	ld (0d8a3h),a
	ret
; A2C7h. Returns unless byte 19h is 4.
tmr_19:
	ld a,(ix+019h)
	cp 004h
	ret nz
	ld a,(0ca03h)
	rra
	ret nc
	jp stub_51
; A2D5h. The position bytes pick a compare. The index is one-based.
go_de:
	ld d,(ix+005h)
	ld e,(ix+003h)
	dec a
	call dispatch_a
	defw cp_a4,cp_5c,cp_84,cp_44,cp_8c,cp_e
; A2EBh. Returns the flags of D compared with A4h.
cp_a4:
	ld a,d
	cp 0a4h
	ret
; A2EFh. Carry when E is at least 5Ch.
cp_5c:
	ld a,e
	cp 05ch
	ccf
	ret
; A2F4h. Returns the flags of D compared with 84h.
cp_84:
	ld a,d
	cp 084h
	ret
; A2F8h. Returns the flags of D compared with 44h.
cp_44:
	ld a,d
	cp 044h
	ret
; A2FCh. Returns the flags of E compared with 8Ch.
cp_8c:
	ld a,e
	cp 08ch
	ret
; A300h. Carry when E is at least 44h.
cp_e:
	ld a,e
	cp 044h
	ccf
	ret
la305h:
	call p,0f4fch
	inc bc
	inc b
	call m,00304h
	jp m,003f8h
	ret m
	jp m,00307h
	rlca
; A315h. Counts byte 0Eh down. At 0, when byte 19h is below 5, it snaps bytes 3 and 5.
dec_0e:
	dec (ix+00eh)
	ret nz
	ld a,(ix+019h)
	cp 005h
	jp nc,la355h
	call bit_d
	ld a,(ix+003h)
	or 00ch
	and 0fch
	ld (ix+003h),a
	ld a,(ix+005h)
	or 008h
	and 0f8h
	ld (ix+005h),a
	call bank_04_05.actor_cell
	call z,stub_50
la33eh:
	ld (ix+00eh),010h
	jp la221h
; A345h. Rotates byte 0Dh and returns its carry.
bit_d:
	ld a,(ix+00dh)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+00dh),a
	ret
; A351h. Counts byte 0Eh down, then snaps byte 3 and sets the state to 1.
tick_e:
	dec (ix+00eh)
	ret nz
la355h:
	call snap_a
	ld (ix+001h),001h
	ld b,(ix+00fh)
	inc (ix+00fh)
	ld a,(ix+00fh)
	cp 034h
	jr c,la36dh
	ld (ix+00fh),032h
la36dh:
	ld a,b
	ld hl,la39dh
	call add_hl_a
	ld a,(hl)
	rlca
	rlca
	rlca
	ld b,a
	and 007h
	ld (ix+02bh),a
	ld a,b
	rlca
	ld b,a
	and 001h
	ld (ix+02ch),a
	ld a,(ix+019h)
	cp 005h
	jr z,la397h
	ld a,b
	rlca
	ld a,004h
	jr c,la394h
	xor a
la394h:
	ld (ix+019h),a
la397h:
	ld a,(hl)
	and 003h
	jp bank_04_05.call_b592
la39dh:
	djnz la3a2h
	ld bc,01003h
la3a2h:
	ld (bc),a
	djnz $+53
	nop
	ld (bc),a
	nop
	ld (bc),a
	ld bc,05012h
	ld (bc),a
	nop
	ld (bc),a
	ld bc,00113h
	inc bc
	ld de,01163h
	ld (de),a
	djnz $+4
	ld bc,0a183h
	inc de
	nop
	inc bc
	add hl,bc
	inc bc
	ex af,af'
	ld (bc),a
	djnz la3d7h
	nop
	ld (de),a
	ld de,00002h
	inc bc
	djnz $+4
	ret z
	djnz $+21
	ld (de),a
; A3D1h. Copies byte 0Ch to byte 23h, clears byte 0Ch, sets byte 0Eh to 20h, and advances the state.
save_c:
	call bit_d
	ld a,(ix+00ch)
la3d7h:
	ld (ix+023h),a
	ld (ix+00ch),000h
	ld (ix+00eh),020h
	jp la221h
; A3E5h. Counts byte 0Eh down, then copies byte 23h to byte 0Ch.
tick_c:
	dec (ix+00eh)
	ret nz
	ld a,(ix+023h)
	ld (ix+00ch),a
	ld a,(ix+021h)
	ld (ix+001h),a
	call bit_d
	ld a,(ix+00dh)
	rrca
	and 003h
	jp bank_04_05.call_b592
; A401h. Dispatches the actor state.
go_st:
	ld a,(ix+001h)
	call dispatch_a
	defw clr_ix,knd_17,tick_23,k_18,knd_16,tick_17
; A413h. Clears D43Fh and the countdown bytes, then calls rnd_3.
clr_ix:
	xor a
	ld (0d43fh),a
	ld (ix+00eh),a
	ld (ix+00fh),a
	ld (ix+00ch),a
	ld (ix+00dh),a
	ld (ix+022h),a
	ld (ix+018h),a
	ld (ix+025h),a
	ld (ix+027h),a
	call rnd_3
	ld a,(ix+000h)
	cp 017h
	jr nz,la441h
	ld (ix+025h),020h
	ld (ix+027h),010h
la441h:
	call cell_4
la444h:
	inc (ix+001h)
	ret
; A448h. Calls 08100h, then compares pos1 with byte 5.
aim_y:
	call bank_04_05.actor_cell
	jr nz,la469h
	ld a,(0cb05h)
	sub (ix+005h)
	jr nc,la457h
	neg
la457h:
	cp b
	ret nc
	ld a,010h
	add a,b
	ld b,a
	ld a,(0cb03h)
	sub (ix+003h)
	jr nc,la467h
	neg
la467h:
	cp b
	ret
la469h:
	or a
	ret
; A46Bh. Kind 17h takes its own countdown.
knd_17:
	ld a,(ix+000h)
	cp 017h
	jr z,la499h
	ld a,(ix+00eh)
	cp 020h
	jr nz,la499h
	ld b,030h
	call aim_y
	jr c,la499h
	dec (ix+029h)
	jr nz,la499h
	ld a,(0d43fh)
	and a
	ret nz
	ld hl,0ce41h
	inc (hl)
	ld a,020h
	ld (ix+023h),a
	ld (0ce63h),a
	jp la444h
la499h:
	ld a,(0ca03h)
	ld b,a
	ld a,(ix+000h)
	cp 017h
	jr z,la4bfh
	call wide_e
	ld a,(ix+001h)
	dec a
	ld c,004h
	jr z,la4b1h
	ld c,002h
la4b1h:
	ld a,b
	and c
	jr nz,la4bfh
	call bank_04_05.flip_fr
	ld a,(0ca4bh)
	and a
	call nz,both_0
la4bfh:
	rr b
	ret c
	ld a,(ix+00eh)
	ld hl,0bf7dh
	call add_hl_a
	ld a,(hl)
	srl a
	ld b,a
	ld a,(ix+00fh)
	and 003h
	ld c,a
	cp 002h
	ld a,b
	jr nc,la4dch
	neg
la4dch:
	add a,(ix+012h)
	ld (ix+003h),a
	ld hl,0bf7dh
	ld a,03fh
	sub (ix+00eh)
	call add_hl_a
	ld a,(hl)
	srl a
	ld b,a
	ld a,c
	dec a
	cp 002h
	ld a,b
	jr c,la4fah
	neg
la4fah:
	add a,(ix+013h)
	ld (ix+005h),a
	ld a,c
	rra
	jr c,la510h
	inc (ix+00eh)
	ld a,(ix+00eh)
	cp 03fh
	jr c,la518h
	jr la515h
la510h:
	dec (ix+00eh)
	jr nz,la518h
la515h:
	inc (ix+00fh)
la518h:
	call bank_04_05.bank_b88f
	ret c
; A51Ch. Byte 0Ah of 4 selects B from byte 0Bh.
cell_4:
	ld a,(ix+00ah)
	cp 004h
	ld b,000h
	ld a,(ix+00bh)
	jr nc,la530h
	ld b,002h
	cp 007h
	jr nc,la535h
	jr la534h
la530h:
	cp 007h
	jr c,la535h
la534h:
	inc b
la535h:
	ld (ix+022h),b
	ld a,b
	and 003h
	add a,a
	ld hl,la552h
	call add_hl_a
	ld a,(hl)
	add a,(ix+025h)
	ld (ix+012h),a
	inc hl
	ld a,(hl)
	add a,(ix+027h)
	ld (ix+013h),a
	ret
la552h:
	sbc a,a
	sbc a,b
	sbc a,a
	jp (hl)
	ret p
	jp (hl)
	ret p
	sbc a,b
; A55Ah. Calls 08100h and jumps to 06C7Bh or 06B02h.
both_0:
	dec c
	ld a,b
	and c
	ret nz
	call bank_04_05.actor_cell
	jp nz,stub_5d
	jp stub_3b
; A567h. Byte 0Eh below 20h takes the short path.
wide_e:
	ld a,(ix+00eh)
	cp 020h
	jr c,la57bh
	ld c,004h
	ld a,(ix+00ah)
	cp 004h
	jr z,la586h
	ld c,006h
	jr la586h
la57bh:
	ld c,000h
	ld a,(ix+00bh)
	cp 006h
	jr z,la586h
	ld c,002h
la586h:
	ld (ix+00dh),c
	ret
; A58Ah. Counts byte 23h down.
tick_23:
	dec (ix+023h)
	jr z,la5a9h
	ld a,(ix+000h)
	cp 017h
	jp z,la5fbh
	inc (ix+025h)
	ld a,(ix+023h)
	rra
	jr nc,la5a3h
	inc (ix+027h)
la5a3h:
	call cell_4
	jp la499h
la5a9h:
	call la444h
	ld (ix+023h),000h
la5b0h:
	call bank_04_05.actor_cell
	call z,stub_57
	ld a,(ix+000h)
	cp 017h
	jr z,la5e9h
	ld (ix+00ch),003h
	call 04256h
	and 003h
	ld b,a
	ld hl,la610h
	call lookup_word
	ld (ix+007h),l
	ld (ix+009h),h
	xor a
	ld (ix+006h),a
	ld (ix+008h),a
	ld a,b
la5dbh:
	ld (ix+01dh),a
	add a,a
	add a,008h
	ld (ix+00dh),a
	ld (ix+028h),010h
	ret
la5e9h:
	ld (ix+000h),000h
	ld a,(ix+02eh)
	add a,a
	add a,a
	ld hl,0dc24h
	call add_hl_a
	ld (hl),0e0h
	ret
la5fbh:
	ld a,(ix+023h)
	ld b,000h
	cp 016h
	jr nc,la60ah
	cp 00ch
	inc b
	jr nc,la60ah
	inc b
la60ah:
	ld (ix+00dh),b
	jp la499h
la610h:
	defb 0ffh,000h,001h,000h,000h,0ffh,000h,001h
; A618h. Kind 17h advances the state. Any other kind counts byte 23h down.
k_18:
	ld a,(ix+000h)
	cp 017h
	jp z,la444h
	ld a,(0d43fh)
	and a
	jr nz,la6a0h
	dec (ix+023h)
	jr z,la6a0h
	ld a,(0cab6h)
	and a
	jr nz,la638h
	ld a,(0cb21h)
	cp 021h
	jr z,la63fh
la638h:
	ld b,020h
	call aim_y
	jr c,la6a0h
la63fh:
	ld a,(ix+007h)
	and a
	jr nz,la64dh
	ld c,(ix+005h)
	ld de,020a0h
	jr la667h
la64dh:
	ld a,(ix+00bh)
	cp 007h
	ld de,038b0h
	ld c,(ix+003h)
	jr nz,la667h
	ld a,(ix+00ah)
	cp 003h
	ld de,06050h
	jr z,la667h
	ld de,03860h
la667h:
	ld a,c
	sub d
	cp e
	jr nc,la690h
	call bank_04_05.actor_cell
	jr nz,la681h
	call bank_04_05.probe_4
	ld a,(ix+007h)
	and a
	ld a,003h
	jr nz,la67eh
	ld a,00ch
la67eh:
	and c
	jr nz,la690h
la681h:
	dec (ix+028h)
	jp z,la5b0h
	ld a,(ix+028h)
	and 003h
	ret nz
	jp bank_04_05.flip_fr
la690h:
	call bank_04_05.neg_both
	ld (ix+028h),008h
	ld a,(ix+01dh)
	rra
	ccf
	rla
	jp la5dbh
la6a0h:
	ld iy,0ce40h
	ld (iy+000h),017h
	ld (iy+001h),003h
	ld a,(ix+003h)
	ld b,(iy+003h)
	ld (iy+003h),a
	sub b
	add a,020h
	ld (iy+025h),a
	ld (ix+025h),a
	ld a,(ix+005h)
	ld c,(iy+005h)
	ld (iy+005h),a
	sub c
	add a,010h
	ld (iy+027h),a
	ld (ix+027h),a
	ld a,002h
	ld (iy+00dh),a
	ld a,(ix+00eh)
	ld (iy+00eh),a
	ld a,(ix+00fh)
	ld (iy+00fh),a
	ld a,(ix+00ah)
	ld (iy+00ah),a
	ld a,(ix+00bh)
	ld (iy+00bh),a
	xor a
	ld (ix+00ch),a
	ld a,(iy+02eh)
	and a
	jr nz,la70bh
	ld (iy+02eh),003h
	ld a,001h
	ld (0d402h),a
	ld hl,0dac0h
	ld bc,0000fh
	ld a,00fh
	call fill_with
la70bh:
	jp la444h
; A70Eh. Kind 16h uses a zero BC.
knd_16:
	ld a,(ix+000h)
	cp 016h
	ld bc,00000h
	jr z,la71bh
	ld bc,02010h
la71bh:
	ld a,(ix+025h)
	sub b
	push bc
la720h:
	call five_b
	pop bc
	ld (ix+007h),d
	ld (ix+006h),e
	ld a,(ix+027h)
	sub c
	call five_b
	ld (ix+009h),d
	ld (ix+008h),e
	ld (ix+023h),020h
	ld (ix+00ch),000h
	jp la444h
; A742h. B is 5. A of 0 returns.
five_b:
	ld b,005h
	ld de,00000h
	and a
	ret z
	ld c,e
	bit 7,a
	jr z,la752h
	neg
	ld c,001h
la752h:
	ld d,a
la753h:
	srl d
	rr e
	djnz la753h
	ld a,c
	and a
	call z,04442h
	ret
; A75Fh. Counts byte 23h down. Kind 17h is separate.
tick_17:
	dec (ix+023h)
	jr z,la7b1h
	ld a,(ix+000h)
	cp 017h
	jr z,la774h
	ld a,(0ca03h)
	rra
	call c,bank_04_05.flip_fr
	jr la786h
la774h:
	ld a,(ix+023h)
	ld b,002h
	cp 016h
	jr nc,la783h
	cp 00ch
	dec b
	jr nc,la783h
	dec b
la783h:
	ld (ix+00dh),b
la786h:
	call la5a3h
	ld l,(ix+024h)
	ld h,(ix+025h)
	ld e,(ix+006h)
	ld d,(ix+007h)
	add hl,de
	ld (ix+024h),l
	ld (ix+025h),h
	ex de,hl
	ld l,(ix+026h)
	ld h,(ix+027h)
	ld c,(ix+008h)
	ld b,(ix+009h)
	add hl,bc
	ld (ix+026h),l
	ld (ix+027h),h
	ret
la7b1h:
	ld a,(ix+000h)
	cp 016h
	ld bc,00000h
	jr z,la7beh
	ld bc,02010h
la7beh:
	xor a
	ld (ix+025h),b
	ld (ix+024h),a
	ld (ix+027h),c
	ld (ix+026h),a
	ld (ix+001h),001h
; A7CFh. Stores a value from 04256h, masked to 3 and plus 2, in byte 29h.
rnd_3:
	call 04256h
	and 003h
	add a,002h
	ld (ix+029h),a
	ret
; A7DAh. Returns unless gfx_id is 39h.
id_39:
	ld a,(0ca76h)
	cp 039h
	ret nz
	ld hl,0d43bh
	ld a,(0ca4bh)
	dec a
	ret nz
	ld (hl),001h
	ret
; A7EBh. Walks the actors at CE00h for kind 12h.
find_12:
	ld ix,0ce00h
	ld b,018h
la7f1h:
	ld a,(ix+000h)
	cp 012h
	jr nz,la7feh
	call bank_04_05.actor_cell
	jp z,stub_24
la7feh:
	ld de,00040h
	add ix,de
	djnz la7f1h
	ret
; A806h. Returns unless the screen is 0.
scr_0:
	ld a,(0ca4bh)
	and a
	ret nz
	ld a,(0cab6h)
	and a
	ret nz
	ld a,(0cb31h)
	and a
	ret nz
	ld a,(0cb21h)
la818h:
	cp 022h
	ret nz
	ld hl,0d43bh
	ld a,(hl)
	dec a
	ret nz
	inc (hl)
	xor a
	ld (0d44ch),a
la826h:
	ld (0d44dh),a
	ld (0d44eh),a
	ld hl,0ce00h
	ld b,018h
la831h:
	ld a,(hl)
	cp 012h
	jr nz,la83ah
	inc hl
la837h:
	ld (hl),004h
	dec hl
la83ah:
	ld a,040h
	call add_hl_a
	djnz la831h
	ret
; A842h. gfx_id 39h runs the kind 12h walk.
same_39:
	ld a,(0ca76h)
	cp 039h
	ret nz
	call find_12
	ld a,(0d43bh)
	and a
	ret z
	ld a,(0ca4bh)
	and a
	ret nz
	ld a,(0cb31h)
	and a
	ret nz
	call walk_ce8
	ld a,(0d44ch)
	cp 00bh
	ret c
	ld hl,0d44dh
	inc (hl)
	ld a,(hl)
	cp 010h
	ret c
	ld (hl),000h
	inc hl
	ld a,(hl)
	cp 00bh
	ret nc
	inc (hl)
	ld l,a
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ex de,hl
	ld ix,0ce00h
	add ix,de
	ld (ix+001h),008h
	dec (ix+00ah)
	ld (ix+003h),04ch
	ld (ix+005h),060h
	xor a
	ld (ix+006h),a
	ld (ix+007h),003h
	ld (ix+008h),a
	ld (ix+009h),a
	ld (ix+00ch),003h
	ld (ix+020h),048h
	ld (ix+021h),030h
	call bank_04_05.unpack_2e
	ld bc,0100fh
; A8B2h. Masks 04256h with C, adds B, and stores the sum in byte 0Eh.
add_rnd:
	call 04256h
	and c
	add a,b
	ld (ix+00eh),a
	ret
; A8BBh. Walks the 18h actors at CE00h.
walk_ce8:
	ld hl,0ce00h
	ld b,018h
la8c0h:
	ld a,(hl)
	and a
	ret nz
	ld a,040h
	call add_hl_a
	djnz la8c0h
	ld hl,0d7d9h
	res 6,(hl)
	ret
; A8D0h. Calls the screen-0 check, then dispatches the state.
go_st2:
	call scr_0
	ld a,(ix+001h)
	call dispatch_a
	defw gap_10,aim_x,tick_0e,stay,y_60,near_5c,hi_b8,stay,tick_0e
; A8EBh. Byte 5 below 60h stores DE of 0400h and B of 6.
y_60:
	ld a,(ix+005h)
	cp 060h
	ld de,00400h
	ld b,006h
	jr c,la8fch
	call 04442h
	ld b,004h
la8fch:
	ld (ix+009h),d
	ld (ix+008h),e
	ld (ix+00dh),b
	ld (ix+00ch),002h
adv_1:
	inc (ix+001h)
stay:
	ret
; A90Dh. Continues when byte 5 is within 7 of 5Ch.
near_5c:
	ld a,(ix+005h)
	sub 05ch
	cp 008h
	ret nc
	ld (ix+007h),004h
	ld (ix+006h),000h
	ld (ix+00dh),002h
	ld (ix+00ch),001h
	jr adv_1
; A927h. Returns when byte 3 is below B8h. Otherwise it clears byte 0Ch and increments D44Ch.
hi_b8:
	ld a,(ix+003h)
	cp 0b8h
	ret c
	ld (ix+00ch),000h
	ld hl,0d44ch
	inc (hl)
	jr adv_1
; A937h. Advances the state and stores byte 3 minus 10h and byte 5 minus 14h.
gap_10:
	inc (ix+001h)
	ld a,(ix+003h)
	sub 010h
	ld (ix+020h),a
	ld a,(ix+005h)
	sub 014h
	ld (ix+021h),a
la94ah:
	call 04256h
	and 006h
	ld (ix+00dh),a
	srl a
	ld c,a
	rra
	ld hl,00180h
	call nc,0443ah
	ld (ix+019h),001h
	call 04256h
	rra
	jr c,la967h
	add hl,hl
la967h:
	call de_0
	ld (ix+00ch),003h
	ld bc,00407h
	call add_rnd
; A974h. Copies byte 19h to byte 18h.
copy_19:
	ld a,(ix+019h)
	ld (ix+018h),a
	ret
; A97Bh. C below 2 leaves DE at 0.
de_0:
	ld de,00000h
	ld a,c
	cp 002h
	jr c,la984h
	ex de,hl
la984h:
	ld (ix+006h),l
	ld (ix+007h),h
	ld (ix+008h),e
	ld (ix+009h),d
	ret
; A991h. Calls 08100h and compares pos0 minus 20h.
aim_x:
	call bank_04_05.actor_cell
	jr nz,la9aeh
	ld a,(0cb03h)
	sub 020h
	cp 070h
	jp c,la9fch
	ld a,(0cab6h)
	and a
	jr nz,la9aeh
	ld a,(0cb21h)
	cp 022h
	jp z,la9fch
la9aeh:
	call tick_18
	ld bc,02028h
	ld a,(ix+007h)
	or (ix+006h)
	jr z,la9c7h
	ld a,(ix+003h)
	sub (ix+020h)
	cp b
	jr nc,la9d7h
	jr la9d0h
la9c7h:
	ld a,(ix+005h)
	sub (ix+021h)
	cp c
	jr nc,la9d7h
la9d0h:
	dec (ix+00eh)
	ret nz
	jp la94ah
la9d7h:
	call bank_04_05.neg_both
	ld a,(ix+00dh)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+00dh),a
	ld bc,00407h
	jp add_rnd
; A9EBh. Counts byte 18h down, reloads it, and jumps to 0902Eh.
tick_18:
	dec (ix+018h)
	ret nz
	call copy_19
la9f2h:
	jp bank_04_05.flip_fr
; A9F5h. Counts byte 0Eh down.
tick_0e:
	dec (ix+00eh)
	jr nz,la9f2h
	jr laa07h
la9fch:
	push ix
	pop hl
	ld a,l
	and a
	jp nz,la9aeh
	inc (ix+001h)
laa07h:
	call call_a9
	ld (ix+00eh),004h
	ld (ix+018h),001h
	ld a,(ix+00dh)
	and 007h
	srl a
	ld c,a
	ld hl,00400h
	rra
	call nc,0443ah
	jp de_0
; AA24h. Calls 090A9h and 0908Ch.
call_a9:
	call bank_04_05.side_bits
	call bank_04_05.axis_3c
	and b
	ld bc,00400h
laa2eh:
	rra
	jr c,laa37h
	inc c
	inc c
	djnz laa2eh
	ld c,002h
laa37h:
	ld (ix+00dh),c
	ret
; AA3Bh. Counts byte 21h down.
tick_21:
	ld a,(ix+021h)
	and a
	jr z,laa44h
	dec (ix+021h)
laa44h:
	ld a,(ix+011h)
laa47h:
	cp 010h
	jp nc,laaa4h
	ld a,(ix+001h)
	call dispatch_a
	ld d,(hl)
	xor d
	ld (hl),l
	xor d
	call word_11
	call low_3
	inc hl
	call bank_04_05.split_12
	xor a
	ld a,(ix+021h)
	inc a
	ld (ix+00fh),a
laa68h:
	inc (ix+001h)
	ret
; AA6Ch. Looks up a word from byte 11h.
word_11:
	ld a,(ix+011h)
	ld hl,seq_tab_b976
	jp lookup_word
; AA75h. Calls 08E82h, and on no carry uses bit 0 of tick.
odd_t:
	call bank_04_05.cell_step
	jr c,laa82h
	ld a,(0ca03h)
	rra
	ret c
	jp bank_04_05.flip_fr
laa82h:
	call word_11
	ld a,(ix+00fh)
	ld b,a
	inc (ix+00fh)
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	inc a
	call z,set_f
	call low_3
	inc hl
	jp bank_04_05.split_12
; AA9Dh. Sets byte 0Fh to 1 and jumps to the word lookup.
set_f:
	ld (ix+00fh),001h
	jp word_11
laaa4h:
	call bank_04_05.actor_cell
	jr nz,laab5h
	ld a,(ix+001h)
	call dispatch_a
	cp d
	xor d
	add hl,bc
	xor e
	ld (hl),h
	xor e
laab5h:
	ld (ix+00ch),000h
	ret
; AABAh. Calls 090C8h and keeps two bits of 04256h.
rnd_r:
	call bank_04_05.probe_4
	call 04256h
	rra
	and 003h
laac3h:
	call rot_c
	jr nc,laacdh
	inc a
	and 003h
	jr laac3h
laacdh:
	call play_c
	call 04256h
	res 7,a
	set 6,a
	ld (ix+00eh),a
	xor a
	ld a,(ix+021h)
	jp laa68h
; AAE1h. Shifts C into B.
rot_c:
	ld d,c
	ld b,a
	inc b
laae4h:
	rr d
	djnz laae4h
	ret
; AAE9h. Masks the byte at HL to two bits.
low_3:
	ld a,(hl)
	and 003h
; AAECh. Plays the pattern selected by C.
play_c:
	ld c,a
	ld de,laaf9h
	call bank_04_05.load_dpos
	ld a,c
	add a,a
	ld (ix+00dh),a
	ret
laaf9h:
	ret po
	cp 000h
	nop
	jr nz,lab00h
	nop
lab00h:
	nop
	nop
	nop
	ret po
	cp 000h
	nop
	jr nz,$+3
	call bank_04_05.probe_4
	ld a,(ix+00ch)
	rra
	ld a,003h
	jr c,lab16h
	ld a,00ch
lab16h:
	and c
	jr nz,lab39h
	ld a,(ix+003h)
	sub 020h
	cp 0a0h
	jr nc,lab50h
	ld a,(ix+005h)
	sub 008h
	cp 0b0h
	jr nc,lab55h
	dec (ix+00eh)
	jr z,lab39h
	ld a,(0ca03h)
	and 007h
lab35h:
	ret nz
	jp bank_04_05.flip_fr
lab39h:
	call 04256h
	srl a
	srl a
	cp 010h
	jr nc,lab46h
	ld a,010h
lab46h:
	ld (ix+00eh),a
	ld (ix+00ch),000h
	jp laa68h
lab50h:
	call bank_04_05.neg_dpos0
	jr lab58h
lab55h:
	call bank_04_05.neg_dpos1
lab58h:
	call 04256h
	srl a
	srl a
	cp 010h
	jr nc,lab65h
	ld a,010h
lab65h:
	ld (ix+00eh),a
	ld a,(ix+00dh)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+00dh),a
	ret
; AB74h. Counts byte 0Eh down and clears the state.
done_e:
	dec (ix+00eh)
	ret nz
	ld (ix+001h),000h
	ret
; AB7Dh. IX comes from D435h. D434h minus 1 picks the handler.
go_34:
	ld ix,(0d435h)
	ld a,(0d434h)
	dec a
	call dispatch_a
	defw copy_d,arm_34,edge_7
; AB8Eh. Copies byte 0Dh to byte 15h. A kind other than 16h calls side_2.
copy_d:
	ld a,(ix+00dh)
	ld (ix+015h),a
	ld a,(ix+000h)
	cp 016h
	call nz,side_2
	call blit_16
lab9fh:
	ld hl,0d434h
	inc (hl)
	ret
; ABA4h. Calls 0620Bh and returns when that is NZ.
arm_34:
	call run_08
	ret nz
	jr lab9fh
; ABAAh. Returns unless input_edge is set, then restores byte 0Dh from byte 15h and clears D434h.
edge_7:
	ld a,(0ca07h)
	and a
	ret z
	call d8_08
	ld a,(ix+015h)
	ld (ix+00dh),a
	xor a
	ld (0d434h),a
	ret
; ABBDh. BC starts at 0202h and shrinks toward pos0 and pos1.
side_2:
	ld bc,00202h
	ld a,(0cb03h)
	sub (ix+003h)
	jr nc,labcch
	ld b,000h
	neg
labcch:
	ld d,a
	ld a,(0cb05h)
	sub (ix+005h)
	jr nc,labd9h
	ld c,000h
	neg
labd9h:
	cp d
	ld a,004h
	jr nc,labe0h
	xor a
	ld c,b
labe0h:
	add a,c
	ld (ix+00dh),a
	ret
; ABE5h. Returns when phase is set. Otherwise it reads the record at CFC1h.
ph_c0:
	ld a,(0ca5fh)
	and a
	ret nz
	ld hl,0cfc0h
	inc l
	ld a,(hl)
	sub 008h
	cp 008h
	ret c
	ld a,002h
	add a,l
	ld l,a
	ld a,(hl)
	ld (ix+003h),a
	inc hl
	inc hl
	ld a,(hl)
	add a,010h
	cp 0b8h
	jr c,lac07h
	ld a,0b8h
lac07h:
	ld (ix+005h),a
	ld a,005h
	add a,l
	ld l,a
	ld a,(hl)
	ld (ix+00ah),a
	inc hl
	ld a,(hl)
	ld (ix+00bh),a
lac17h:
	call bank_04_05.actor_cell
	jr nz,lac24h
	ld a,(ix+02eh)
	and a
	ret nz
	jp bank_04_05.unpack_2e
lac24h:
	call bank_04_05.ix_2e
	jp bank_04_05.bank_ba17
; AC2Ah. Calls 08100h and, when that returns Z, calls 06ADAh.
z_ada:
	call bank_04_05.actor_cell
	jr nz,lac32h
	call stub_32
lac32h:
	ld a,(ix+001h)
	cp 001h
lac37h:
	jr z,lac41h
	jr nc,laca5h
	ld (ix+00fh),000h
	jr laca1h
lac41h:
	ld a,(ix+020h)
	and a
	jr z,lac4dh
	call bank_04_05.actor_cell
	call z,stub_55
lac4dh:
	ld a,(ix+011h)
	ld hl,lace3h
	call lookup_word
	ld a,(ix+00fh)
	ld b,a
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	cp 0ffh
	jr nz,lac6ah
	ld (ix+00fh),000h
	jr lac41h
lac6ah:
	ld a,(hl)
	and 07fh
	ld (ix+01dh),a
	ld a,(hl)
	rla
	ld a,001h
	jr c,lac77h
	xor a
lac77h:
	ld (ix+020h),a
	inc hl
lac7bh:
	ld a,(ix+01dh)
	push af
	call bank_04_05.split_12
	pop af
	ld hl,lacdbh
	call lookup_word
	ld (ix+007h),l
	ld (ix+009h),h
	xor a
	ld (ix+006h),a
	ld (ix+008h),a
	ld a,l
	and a
	ld a,001h
	jr nz,lac9eh
	ld a,002h
lac9eh:
	ld (ix+00ch),a
laca1h:
	inc (ix+001h)
	ret
laca5h:
	call bank_04_05.bank_b88f
	ld a,(ix+00ah)
	cp (ix+012h)
	ret nz
	ld a,(ix+00bh)
	cp (ix+013h)
	ret nz
	ld a,(ix+00ch)
	rra
	ld b,(ix+003h)
	ld a,(ix+007h)
	jr c,lacc8h
	ld b,(ix+005h)
	ld a,(ix+009h)
lacc8h:
	rla
	ld a,(ix+014h)
	jr c,lacd2h
	cp b
	ret nc
	jr lacd4h
lacd2h:
	cp b
	ret c
lacd4h:
	inc (ix+00fh)
	dec (ix+001h)
	ret
lacdbh:
	call m,00400h
	nop
	nop
	call m,00400h
lace3h:
	ex de,hl
	xor h
	inc de
	xor l
	ld h,0adh
	inc a
	xor l
	add a,e
	ld d,a
	ld e,b
	ld (bc),a
	ld d,(hl)
	and h
	ld bc,05446h
	add a,d
	ld b,(hl)
	jr z,lac7bh
	ld b,(hl)
	sbc a,b
	ld bc,09046h
	add a,e
	ld b,a
	sbc a,b
	add a,d
	ld b,(hl)
	and (hl)
	nop
	ld b,(hl)
	ld e,b
	add a,d
	ld b,(hl)
	inc h
	add a,e
	ld b,(hl)
	sbc a,b
	nop
	ld d,(hl)
	add a,b
	add a,d
	ld d,l
	ld h,0ffh
	add a,c
	ld (hl),094h
	add a,e
	ld (hl),038h
	add a,c
	ld h,094h
	add a,b
	ld (hl),0a0h
	add a,d
	ld (hl),026h
	nop
	ld (hl),020h
	rst 38h
	add a,c
lad27h:
	scf
	sub h
	add a,e
	scf
	sbc a,b
	add a,c
	daa
	sub h
	add a,d
	daa
	ld h,080h
	scf
	sbc a,b
	inc bc
lad36h:
	scf
	ld e,b
	nop
	scf
	jr nz,$+1
	add a,c
	rla
	sub h
	add a,b
	daa
	ld b,b
	rst 38h
; AD43h. Byte 19h set jumps to the other state dispatch.
nz_19:
	ld a,(ix+019h)
	and a
	jp nz,go_52
	ld a,(ix+001h)
	call dispatch_a
	defw adv_21,adv_82,set_09,clr_0c
; AD58h. Walks the actors at CE00h for kind 15h. State 0 copies the record.
scan_15:
	ld ix,0ce00h
	ld b,018h
lad5eh:
	ld a,(ix+000h)
	and 07fh
	cp 015h
	push bc
	jr nz,lad6fh
	ld a,(ix+001h)
	and a
	call z,rec_11
lad6fh:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz lad5eh
	ret
; AD78h. Copies the record the pager word at BBA9h selects with byte 11h.
rec_11:
	ld (ix+00fh),000h
	ld a,(0ca4ah)
	ld hl,rec_tab_bba9
	call lookup_word
	ld a,(ix+011h)
	and 03fh
	add a,a
	ld b,a
	add a,a
	add a,a
	add a,b
	call add_hl_a
	ld a,(hl)
	ld (ix+003h),a
	ld (ix+020h),a
	ld (ix+002h),000h
	inc hl
	ld a,(hl)
	ld (ix+005h),a
	ld (ix+021h),a
	ld (ix+004h),000h
	inc hl
	ld a,(hl)
	ld (ix+00ah),a
	ld (ix+022h),a
	inc hl
	ld a,(hl)
	ld (ix+00bh),a
	ld (ix+023h),a
	inc hl
	ld a,(hl)
	ld (ix+024h),a
	inc hl
	ld a,(hl)
	ld (ix+025h),a
	inc hl
	ld a,(hl)
	ld (ix+026h),a
	ld (ix+012h),a
	inc hl
	ld a,(hl)
	ld (ix+027h),a
	ld (ix+013h),a
	inc hl
	ld a,(hl)
	ld c,a
	cp 002h
	ld b,(ix+024h)
	jr c,lade0h
	ld b,(ix+025h)
lade0h:
	ld (ix+014h),b
	ld de,lae6bh
	push hl
	call bank_04_05.load_dpos
	pop hl
	inc hl
	ld a,(hl)
	ld (ix+00dh),a
	ld a,(ix+00ch)
	ld (ix+016h),a
	ld a,(0ca5fh)
	and a
	ret z
	ld a,(ix+000h)
	ld (ix+001h),003h
	ret
; AE03h. Clears byte 0Ch and returns when phase is set.
clr_0c:
	ld (ix+00ch),000h
	ld a,(0ca5fh)
	and a
	ret nz
	call bank_04_05.actor_cell
	ret z
	ld a,(ix+028h)
	ld (ix+001h),a
	ld a,(ix+016h)
	ld (ix+00ch),a
	ret
; AE1Dh. Calls 08E82h and advances the state on carry.
adv_82:
	call bank_04_05.cell_step
	ret nc
adv_21:
	inc (ix+001h)
	ret
; AE25h. Calls 0809Eh and sets the state to 1.
set_09:
	call bank_04_05.neg_dpos0
	ld b,(ix+020h)
	ld c,(ix+024h)
lae2eh:
	ld (ix+001h),001h
	ld a,(ix+00fh)
	inc (ix+00fh)
	rra
	ld d,(ix+022h)
	ld e,(ix+023h)
	jr nc,lae48h
	ld b,c
	ld d,(ix+026h)
	ld e,(ix+027h)
lae48h:
	ld (ix+014h),b
	ld (ix+012h),d
	ld (ix+013h),e
	ret
; AE52h. Dispatches the state.
go_52:
	ld a,(ix+001h)
	call dispatch_a
	defw adv_21,adv_82,set_08,clr_0c
; AE60h. Calls 0808Eh and sets the state to 1.
set_08:
	call bank_04_05.neg_dpos1
	ld b,(ix+021h)
	ld c,(ix+025h)
	jr lae2eh
lae6bh:
	nop
	rst 38h
	nop
	nop
	nop
	ld bc,00000h
	nop
	nop
	nop
	rst 38h
	nop
	nop
	nop
	ld bc,04a3ah
	jp z,004feh
	ret nz
; AE81h. Walks the actors at CE00h for kind 0Ah.
scan_0a:
	ld ix,0ce00h
	ld b,018h
lae87h:
	push bc
	ld a,(ix+000h)
	cp 00ah
	jr nz,laeafh
	call bank_04_05.actor_cell
	jr nz,laeafh
	ld a,(ix+00bh)
	cp 009h
	jr nz,laea8h
	ld a,(0cb21h)
	cp 003h
	jr z,laea8h
	ld a,(0cacdh)
	and a
	jr nz,laeafh
laea8h:
	ld (ix+00dh),000h
	call de_06
laeafh:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz lae87h
	ret
; AEB8h. DE is 0706h, then it checks 08100h.
de_76:
	ld de,00706h
; AEBBh. Calls 08100h and returns when that is NZ.
nz_00:
	call bank_04_05.actor_cell
	ret nz
	ld a,(ix+00bh)
	cp 009h
	jr nz,laed2h
	ld a,(0cb21h)
	cp 003h
	jr z,laed2h
	ld a,(0cacdh)
	and a
	ret nz
laed2h:
	ld hl,0ca42h
	ld a,(hl)
	push af
	xor 001h
	ld (hl),a
	push hl
	call blit_ix
	pop hl
	pop af
	ld (hl),a
	ret
; AEE2h. DE is 0706h, then it blits.
de_06:
	ld de,00706h
; AEE5h. Stores DE in idx0 and idx1 and calls 0741Eh.
blit_ix:
	ld (0ca4ch),de
	ld a,(ix+00dh)
	ld hl,lafa7h
	call lookup_word
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld a,(ix+005h)
	sub (hl)
	ld d,a
	inc hl
	ld a,(ix+003h)
	sub (hl)
	ld e,a
	inc hl
	call page_6000_0c
	call 0741eh
	jp page_04_08
; AF0Bh. Dispatches the state.
go_af:
	ld a,(ix+001h)
	call dispatch_a
	defw ret_af,arm_38,dn_22,dn_43,ph_6f,mov_7f
; AF1Dh. Reloads byte 0Eh and joins the state advance.
arm_38:
	call rnd_e
	jr laf31h
; AF22h. Counts byte 0Eh down, then runs the 0706h check.
dn_22:
	dec (ix+00eh)
	ret nz
	ld (ix+00dh),001h
	call de_76
	ld (ix+00fh),008h
laf31h:
	call rnd_e
laf34h:
	inc (ix+001h)
ret_af:
	ret
; AF38h. Stores a value from 04256h, masked to 7 and plus 4, in byte 0Eh.
rnd_e:
	call 04256h
	and 007h
	add a,004h
	ld (ix+00eh),a
	ret
; AF43h. Counts byte 0Eh down, then steps byte 0Fh.
dn_43:
	dec (ix+00eh)
laf46h:
	ret nz
laf47h:
	dec (ix+00fh)
	jr z,laf61h
	call rnd_e
	ld a,(ix+00fh)
	and 003h
	ld hl,laf6bh
laf57h:
	call add_hl_a
	ld a,(hl)
	ld (ix+00dh),a
	jp de_76
laf61h:
	xor a
	ld (ix+001h),a
	ld (ix+00dh),a
	jp de_76
laf6bh:
	ld (bc),a
	inc bc
	ld (bc),a
	inc b
; AF6Fh. Calls 08100h. Phase of 2 or more advances the state.
ph_6f:
	call bank_04_05.actor_cell
	ret nz
	ld a,(0ca5fh)
	cp 002h
	jr nc,laf34h
	ld (ix+001h),000h
	ret
; AF7Fh. Sets byte 0Dh to 5 and shifts bytes 3 and 5.
mov_7f:
	ld (ix+00dh),005h
	ld de,00100h
	call nz_00
	ld a,(ix+003h)
	add a,008h
	ld (ix+003h),a
	ld a,(ix+005h)
	sub 014h
	ld (ix+005h),a
	ld (ix+000h),001h
	xor a
	ld (ix+001h),a
	ld (ix+00dh),a
	jp bank_04_05.unpack_2e
lafa7h:
	or e
	xor a
	jp 0cdafh
	xor a
	jp nc,0d7afh
	xor a
	call c,003afh
	inc b
	inc c
	rrca
	rrca
	ld de,00110h
	ld (bc),a
	inc bc
	inc b
	dec b
	ld b,007h
	ex af,af'
	add hl,bc
	inc bc
	ld (bc),a
	inc c
	rrca
	dec c
	ld (de),a
	ld c,00ah
	dec bc
	inc c
	ld bc,00401h
	rrca
	ld (de),a
	ld bc,00401h
	rrca
	inc d
	ld bc,00401h
	rrca
	inc de
	inc bc
	inc b
	inc c
	rrca
	cp h
	cp l
	cp (hl)
	sub l
	add a,a
	sub (hl)
	add a,(hl)
	add a,(hl)
	adc a,b
	add a,(hl)
	add a,(hl)
	adc a,b
; AFECh. Dispatches the state.
go_b0:
	ld a,(ix+001h)
	call dispatch_a
	defw rnd_b3,dn_fa,set_2e,dn_32
; AFFAh. Counts byte 0Eh down, then calls 0902Eh.
dn_fa:
	dec (ix+00eh)
	ret nz
	call bank_04_05.flip_fr
	jr lb006h
; B003h. Advances the state, then reloads byte 0Eh from 04256h.
rnd_b3:
	call inc_st
lb006h:
	call 04256h
	and 007h
	add a,004h
	ld (ix+00eh),a
	ret
; B011h. Sets byte 0Dh to 2 and byte 0Eh to 10h.
set_2e:
	ld (ix+00dh),002h
	ld (ix+00eh),010h
	call stub_15
; B01Ch. Advances the state.
inc_st:
	inc (ix+001h)
	ret
; B020h. Fills 10h bytes of the pattern at DAA0h.
pat_a0:
	dec a
	ld hl,0daa0h
	add a,a
	add a,a
lb026h:
	add a,a
lb027h:
	add a,a
	call add_hl_a
	ld a,c
	ld bc,0000fh
	jp fill_with
; B032h. Counts byte 0Eh down and fills two patterns.
dn_32:
	dec (ix+00eh)
	jp z,bank_04_05.drop_13
	ld a,(ix+02eh)
	ld c,007h
	call pat_a0
	ld a,(ix+02fh)
	ld c,00ah
	call pat_a0
	ld a,(ix+00eh)
	rra
	jp c,bank_04_05.flip_fr
	ret
; B050h. pager_index selects a list. Byte 11h selects the record.
seq_pager_tab:
	defw seq_tab_6c,seq_tab_80,seq_tab_a0,seq_tab_aa,seq_tab_be,seq_tab_ce,seq_tab_e2,seq_tab_e2
	defw seq_tab_6c,seq_tab_ec,seq_tab_f6,seq_tab_14,seq_tab_6c,seq_tab_1e
seq_tab_6c:
	defw seq_b126,seq_b147,seq_b161,seq_b19d,seq_b1c7,seq_b1da,seq_b1f2,seq_b205
	defw seq_b20c,seq_b21f
seq_tab_80:
	defw seq_b235,seq_b24e,seq_b25f,seq_b27c,seq_b2ab,seq_b2e2,seq_b307,seq_b307
	defw seq_b314,seq_b32a,seq_b332,seq_b33f,seq_b353,seq_b353,seq_b35c,seq_b365
seq_tab_a0:
	defw seq_b37e,seq_b39c,seq_b3b0,seq_b3ca,seq_b3e3
seq_tab_aa:
	defw seq_b407,seq_b41c,seq_b42b,seq_b43a,seq_b447,seq_b454,seq_b461,seq_b474
	defw seq_b47b,seq_b482
seq_tab_be:
	defw seq_b489,seq_b4a5,seq_b4a5,seq_b4b8,seq_b4cd,seq_b4ff,seq_b555,seq_b563
seq_tab_ce:
	defw seq_b58a,seq_b5a7,seq_b5b7,seq_b5be,seq_b5d5,seq_b5e0,seq_b5f8,seq_b60d
	defw seq_b61e,seq_b628
seq_tab_e2:
	defw seq_b63e,seq_b655,seq_b666,seq_b67e,seq_b68f
seq_tab_ec:
	defw seq_b6a3,seq_b6b4,seq_b6c2,seq_b6d6,seq_b6ed
seq_tab_f6:
	defw seq_b6f5,seq_b702,seq_b70b,seq_b716,seq_b72b,seq_b73f,seq_b750,seq_b760
	defw seq_b776,seq_b793,seq_b7a8,seq_b7bf,seq_b7c7,seq_b7ce,seq_b7e2
seq_tab_14:
	defw seq_b7eb,seq_b801,seq_b85c,seq_b8b1,seq_b900
seq_tab_1e:
	defw seq_b921,seq_b92c,seq_b945,seq_b964
seq_b126:
	defb 001h,028h,0a4h,002h,027h,074h,080h,042h,027h,017h,000h,027h,06fh,003h,027h,06ch
	defb 081h,003h,028h,030h,001h,028h,080h,043h,028h,069h,040h,038h,0adh,002h,038h,02bh
	defb 0ffh
seq_b147:
	defb 041h,026h,07ah,043h,027h,073h,041h,027h,0a9h,002h,026h,09ch,000h,036h,0adh,002h
	defb 036h,06ah,001h,026h,02bh,083h,042h,026h,029h,0ffh
seq_b161:
	defb 001h,036h,0b0h,003h,036h,04ch,000h,036h,07bh,003h,036h,0abh,001h,026h,038h,003h
	defb 028h,00bh,000h,038h,070h,003h,038h,088h,000h,038h,030h,001h,038h,069h,002h,038h
	defb 016h,001h,028h,036h,002h,026h,0b5h,000h,036h,080h,002h,036h,050h,083h,001h,036h
	defb 0b0h,002h,036h,030h,080h,002h,036h,017h,000h,036h,060h,0ffh
seq_b19d:
	defb 002h,037h,0afh,001h,037h,0aeh,002h,037h,06fh,080h,002h,037h,015h,000h,037h,03ah
	defb 002h,036h,036h,041h,036h,060h,000h,036h,03ah,003h,037h,012h,001h,037h,0a9h,003h
	defb 037h,0aah,000h,037h,02ch,003h,038h,06ch,081h,0ffh
seq_b1c7:
	defb 002h,037h,036h,083h,001h,037h,074h,003h,037h,074h,081h,003h,037h,08ah,082h,000h
	defb 037h,033h,0ffh
seq_b1da:
	defb 002h,048h,070h,080h,002h,048h,013h,001h,048h,0ach,003h,048h,0a5h,080h,002h,048h
	defb 013h,000h,048h,054h,003h,048h,08ch,0ffh
seq_b1f2:
	defb 042h,047h,05fh,003h,047h,0a7h,001h,047h,0aah,002h,047h,06fh,003h,047h,0a6h,000h
	defb 047h,079h,0ffh
seq_b205:
	defb 043h,047h,083h,042h,047h,034h,0ffh
seq_b20c:
	defb 002h,046h,07bh,040h,046h,058h,043h,047h,058h,002h,046h,09ah,041h,046h,0abh,003h
	defb 046h,0a3h,0ffh
seq_b21f:
	defb 000h,046h,05ah,081h,002h,046h,016h,083h,041h,046h,099h,000h,046h,05ah,003h,046h
	defb 043h,082h,041h,046h,0a5h,0ffh
seq_b235:
	defb 002h,016h,020h,000h,016h,020h,003h,016h,0a0h,081h,003h,017h,09eh,081h,003h,018h
	defb 0a7h,001h,018h,076h,002h,017h,059h,080h,0ffh
seq_b24e:
	defb 041h,016h,093h,043h,017h,09ch,000h,017h,020h,002h,017h,05ah,081h,042h,016h,09dh
	defb 0ffh
seq_b25f:
	defb 000h,025h,03ah,082h,000h,035h,034h,042h,035h,026h,003h,035h,0a9h,040h,045h,099h
	defb 001h,025h,02eh,002h,025h,06bh,003h,025h,0a9h,041h,025h,05dh,0ffh
seq_b27c:
	defb 000h,045h,031h,002h,045h,035h,001h,045h,0aah,002h,045h,016h,001h,035h,076h,003h
	defb 035h,02ch,041h,025h,06dh,000h,035h,079h,002h,035h,015h,000h,035h,036h,083h,000h
	defb 045h,0b0h,003h,045h,02bh,000h,045h,031h,003h,045h,0a8h,041h,045h,05dh,0ffh
seq_b2ab:
	defb 002h,027h,092h,040h,027h,0a0h,002h,026h,0b5h,001h,026h,0b6h,002h,026h,04ch,000h
	defb 026h,080h,002h,026h,013h,000h,046h,061h,003h,047h,010h,001h,047h,077h,003h,047h
	defb 06ah,000h,047h,061h,003h,048h,00bh,000h,048h,03eh,003h,048h,0ach,001h,028h,058h
	defb 002h,028h,096h,001h,028h,0b5h,0ffh
seq_b2e2:
	defb 003h,027h,0abh,001h,027h,08fh,003h,028h,06ch,000h,028h,019h,002h,028h,055h,040h
	defb 048h,099h,002h,046h,0b4h,000h,046h,07bh,002h,046h,056h,001h,036h,035h,003h,036h
	defb 069h,041h,026h,070h,0ffh
seq_b307:
	defb 002h,048h,059h,001h,038h,05ch,003h,038h,08bh,000h,048h,059h,0ffh
seq_b314:
	defb 002h,037h,0b4h,000h,037h,033h,002h,037h,015h,001h,037h,0ach,003h,037h,0aah,000h
	defb 037h,073h,043h,038h,050h,0ffh
seq_b32a:
	defb 042h,046h,02ah,003h,046h,093h,080h,0ffh
seq_b332:
	defb 042h,047h,031h,041h,047h,05dh,000h,047h,02eh,043h,047h,08fh,0ffh
seq_b33f:
	defb 001h,059h,0a6h,042h,059h,053h,040h,059h,046h,001h,059h,0a6h,003h,059h,088h,082h
	defb 000h,059h,059h,0ffh
seq_b353:
	defb 043h,017h,057h,080h,042h,017h,01bh,080h,0ffh
seq_b35c:
	defb 042h,017h,06bh,080h,043h,017h,0aah,080h,0ffh
seq_b365:
	defb 002h,056h,05bh,001h,056h,090h,002h,055h,098h,000h,055h,030h,003h,056h,056h,001h
	defb 056h,090h,003h,056h,098h,000h,056h,030h,0ffh
seq_b37e:
	defb 000h,038h,0ach,002h,038h,078h,000h,038h,04dh,083h,002h,037h,0b6h,001h,037h,0a8h
	defb 042h,037h,08fh,001h,027h,081h,003h,028h,069h,080h,003h,028h,08bh,0ffh
seq_b39c:
	defb 043h,027h,02ah,000h,037h,0ach,083h,002h,037h,00eh,040h,037h,08ah,042h,036h,053h
	defb 041h,026h,070h,0ffh
seq_b3b0:
	defb 001h,036h,034h,003h,036h,050h,041h,036h,086h,003h,037h,009h,000h,037h,02fh,043h
	defb 037h,028h,000h,047h,08dh,083h,002h,046h,031h,0ffh
seq_b3ca:
	defb 042h,047h,04fh,001h,047h,085h,002h,047h,033h,001h,037h,02ch,003h,037h,0aah,001h
	defb 037h,047h,043h,038h,06ah,000h,048h,04dh,0ffh
seq_b3e3:
	defb 003h,047h,050h,081h,003h,048h,069h,080h,001h,028h,018h,003h,028h,084h,001h,028h
	defb 082h,002h,026h,056h,000h,036h,033h,002h,036h,032h,040h,046h,07eh,003h,046h,04ah
	defb 000h,046h,04dh,0ffh
seq_b407:
	defb 001h,035h,0abh,083h,001h,025h,093h,003h,026h,089h,000h,036h,0b2h,082h,000h,036h
	defb 032h,002h,035h,035h,0ffh
seq_b41c:
	defb 000h,035h,0b2h,082h,040h,035h,03fh,001h,035h,0afh,0c3h,001h,025h,07ch,0ffh
seq_b42b:
	defb 001h,036h,0aeh,083h,041h,026h,079h,000h,036h,0b2h,082h,040h,036h,03dh,0ffh
seq_b43a:
	defb 041h,056h,0aah,042h,056h,073h,040h,056h,04fh,043h,056h,0abh,0ffh
seq_b447:
	defb 000h,057h,032h,002h,056h,02fh,001h,046h,093h,003h,047h,08eh,0ffh
seq_b454:
	defb 003h,017h,0aah,000h,017h,032h,002h,017h,076h,001h,017h,0ach,0ffh
seq_b461:
	defb 002h,049h,054h,001h,049h,0ach,003h,049h,080h,002h,049h,054h,000h,049h,034h,003h
	defb 049h,0ach,0ffh
seq_b474:
	defb 041h,039h,060h,040h,039h,050h,0ffh
seq_b47b:
	defb 041h,039h,080h,040h,039h,070h,0ffh
seq_b482:
	defb 041h,039h,0a0h,040h,039h,090h,0ffh
seq_b489:
	defb 000h,055h,050h,003h,056h,06bh,001h,056h,091h,083h,041h,046h,03bh,000h,056h,050h
	defb 002h,055h,015h,001h,035h,033h,083h,001h,035h,08bh,083h,0ffh
seq_b4a5:
	defb 001h,036h,0adh,002h,036h,073h,040h,046h,067h,001h,036h,0adh,003h,036h,0adh,000h
	defb 036h,049h,0ffh
seq_b4b8:
	defb 003h,047h,0aah,082h,040h,047h,050h,042h,046h,07bh,003h,047h,0aah,080h,001h,047h
	defb 0aeh,002h,047h,011h,0ffh
seq_b4cd:
	defb 003h,017h,090h,000h,027h,02fh,003h,028h,02fh,001h,018h,092h,003h,018h,094h,001h
	defb 018h,0a8h,003h,019h,050h,000h,019h,070h,002h,019h,02eh,080h,003h,019h,06fh,000h
	defb 019h,05fh,001h,019h,072h,002h,018h,08ch,000h,028h,030h,002h,027h,02eh,001h,017h
	defb 08eh,0ffh
seq_b4ff:
	defb 002h,028h,030h,081h,002h,027h,090h,081h,002h,027h,030h,001h,027h,0a0h,002h,027h
	defb 03bh,082h,001h,017h,08dh,003h,017h,08fh,080h,003h,018h,08ah,080h,000h,018h,071h
	defb 003h,019h,06fh,080h,003h,019h,0ach,001h,019h,0a8h,002h,019h,04dh,000h,019h,074h
	defb 002h,019h,030h,000h,019h,060h,000h,017h,090h,002h,017h,017h,000h,017h,034h,003h
	defb 017h,0a8h,001h,017h,098h,002h,017h,074h,001h,017h,0b8h,001h,019h,06eh,002h,018h
	defb 08eh,000h,028h,034h,081h,0ffh
seq_b555:
	defb 041h,018h,06ah,002h,018h,03bh,081h,000h,028h,07dh,003h,028h,035h,0ffh
seq_b563:
	defb 003h,057h,0aah,000h,057h,02eh,002h,057h,016h,001h,057h,064h,003h,057h,02ch,080h
	defb 003h,058h,020h,000h,058h,04ch,003h,058h,07bh,080h,002h,057h,0b0h,000h,057h,02dh
	defb 002h,057h,016h,001h,057h,0ach,0ffh
seq_b58a:
	defb 001h,036h,036h,082h,083h,001h,026h,027h,003h,026h,06ch,000h,036h,078h,083h,000h
	defb 046h,036h,082h,001h,026h,059h,002h,026h,034h,000h,046h,036h,0ffh
seq_b5a7:
	defb 041h,027h,053h,001h,027h,0b0h,043h,027h,030h,002h,027h,015h,000h,027h,029h,0ffh
seq_b5b7:
	defb 042h,037h,060h,043h,037h,079h,0ffh
seq_b5be:
	defb 002h,027h,074h,000h,027h,059h,082h,000h,027h,031h,003h,027h,0adh,002h,027h,074h
	defb 041h,027h,08eh,003h,027h,0b0h,0ffh
seq_b5d5:
	defb 002h,047h,064h,081h,002h,047h,018h,043h,047h,08dh,0ffh
seq_b5e0:
	defb 003h,028h,06bh,000h,028h,060h,082h,001h,028h,093h,003h,028h,09fh,080h,002h,028h
	defb 076h,001h,028h,0ach,002h,028h,015h,0ffh
seq_b5f8:
	defb 002h,028h,075h,041h,028h,057h,002h,028h,016h,081h,003h,028h,06ch,081h,000h,028h
	defb 031h,003h,028h,0b1h,0ffh
seq_b60d:
	defb 003h,038h,0abh,000h,038h,031h,042h,038h,054h,001h,038h,0abh,082h,000h,038h,091h
	defb 0ffh
seq_b61e:
	defb 002h,048h,071h,042h,048h,025h,003h,048h,0aah,0ffh
seq_b628:
	defb 003h,048h,04ah,041h,048h,047h,003h,048h,0abh,080h,081h,002h,048h,056h,081h,000h
	defb 048h,031h,002h,048h,016h,0ffh
seq_b63e:
	defb 041h,029h,068h,002h,029h,090h,081h,002h,029h,032h,000h,029h,02fh,041h,029h,068h
	defb 003h,029h,0aeh,000h,029h,033h,0ffh
seq_b655:
	defb 042h,057h,06eh,001h,057h,0abh,083h,002h,057h,03bh,040h,057h,038h,003h,057h,0aah
	defb 0ffh
seq_b666:
	defb 003h,057h,035h,081h,000h,057h,02ch,043h,057h,066h,001h,057h,0afh,083h,002h,057h
	defb 037h,000h,057h,077h,002h,057h,017h,0ffh
seq_b67e:
	defb 000h,067h,090h,082h,083h,040h,067h,021h,001h,067h,072h,083h,082h,041h,067h,0a7h
	defb 0ffh
seq_b68f:
	defb 001h,067h,073h,082h,041h,067h,08eh,003h,067h,066h,002h,067h,03dh,001h,067h,0b1h
	defb 000h,067h,020h,0ffh
seq_b6a3:
	defb 000h,016h,05dh,003h,016h,03eh,080h,003h,016h,071h,041h,016h,09ch,002h,016h,017h
	defb 0ffh
seq_b6b4:
	defb 003h,017h,04fh,041h,017h,074h,000h,017h,059h,083h,002h,016h,0a7h,0ffh
seq_b6c2:
	defb 041h,018h,073h,000h,018h,05ah,083h,042h,017h,077h,041h,017h,078h,000h,017h,05ah
	defb 003h,018h,032h,0ffh
seq_b6d6:
	defb 001h,018h,0aeh,042h,018h,06bh,000h,018h,088h,001h,018h,0aeh,042h,018h,036h,003h
	defb 018h,0a7h,000h,018h,05fh,082h,0ffh
seq_b6ed:
	defb 041h,018h,061h,000h,018h,05ch,083h,0ffh
seq_b6f5:
	defb 002h,037h,05ch,040h,037h,03eh,041h,037h,07bh,043h,037h,098h,0ffh
seq_b702:
	defb 003h,037h,055h,080h,002h,037h,023h,080h,0ffh
seq_b70b:
	defb 003h,049h,056h,080h,043h,04ah,085h,042h,048h,01dh,0ffh
seq_b716:
	defb 001h,05ah,06ch,082h,001h,04ah,091h,042h,04ah,06bh,003h,04ah,0a9h,000h,05ah,033h
	defb 082h,000h,06ah,039h,0ffh
seq_b72b:
	defb 003h,068h,032h,001h,058h,056h,003h,058h,052h,001h,048h,053h,083h,002h,048h,017h
	defb 000h,068h,05fh,0ffh
seq_b73f:
	defb 001h,049h,026h,002h,049h,026h,081h,002h,048h,072h,040h,058h,075h,003h,059h,02eh
	defb 0ffh
seq_b750:
	defb 002h,059h,072h,081h,000h,069h,092h,082h,003h,06ah,06fh,080h,041h,05ah,073h,0ffh
seq_b760:
	defb 002h,069h,094h,041h,059h,048h,003h,05ah,041h,041h,05ah,073h,000h,05ah,050h,003h
	defb 05ah,04eh,000h,06ah,0b4h,0ffh
seq_b776:
	defb 001h,059h,028h,002h,058h,072h,081h,002h,058h,050h,000h,068h,02ch,002h,068h,01dh
	defb 003h,068h,04dh,001h,058h,027h,003h,059h,00dh,000h,069h,079h,0ffh
seq_b793:
	defb 001h,069h,068h,003h,06ah,02eh,000h,06ah,03dh,083h,001h,06ah,068h,002h,069h,051h
	defb 000h,069h,02ch,082h,0ffh
seq_b7a8:
	defb 001h,064h,068h,002h,064h,029h,081h,002h,064h,013h,000h,064h,02eh,001h,064h,068h
	defb 003h,064h,08fh,000h,064h,020h,0ffh
seq_b7bf:
	defb 003h,064h,0a3h,080h,002h,064h,019h,0ffh
seq_b7c7:
	defb 043h,017h,0a0h,042h,017h,020h,0ffh
seq_b7ce:
	defb 001h,017h,079h,080h,002h,017h,019h,041h,017h,0a0h,000h,017h,079h,003h,017h,0adh
	defb 000h,017h,050h,0ffh
seq_b7e2:
	defb 003h,049h,080h,081h,002h,049h,050h,081h,0ffh
seq_b7eb:
	defb 000h,038h,095h,003h,038h,08bh,000h,048h,075h,042h,048h,034h,001h,038h,095h,003h
	defb 038h,064h,041h,028h,03ah,0ffh
seq_b801:
	defb 002h,048h,033h,000h,048h,051h,002h,046h,017h,001h,026h,0a8h,003h,027h,0aah,000h
	defb 047h,0afh,002h,046h,057h,001h,026h,047h,003h,027h,06bh,000h,037h,0afh,002h,036h
	defb 093h,000h,036h,030h,003h,037h,00ah,001h,037h,047h,003h,037h,06ah,002h,037h,015h
	defb 000h,037h,02eh,002h,036h,095h,001h,036h,0a3h,003h,037h,06bh,001h,027h,047h,002h
	defb 026h,054h,000h,046h,0aeh,003h,047h,0ach,001h,027h,0a8h,002h,026h,015h,000h,046h
	defb 04eh,003h,048h,02ch,001h,048h,063h,003h,048h,08fh,0ffh
seq_b85c:
	defb 001h,047h,04fh,002h,046h,016h,001h,026h,0adh,003h,027h,0aah,000h,047h,0b0h,002h
	defb 046h,056h,001h,026h,052h,003h,027h,06bh,000h,037h,0b2h,002h,036h,094h,000h,036h
	defb 032h,003h,037h,00bh,001h,037h,050h,003h,037h,05eh,002h,037h,015h,000h,037h,034h
	defb 002h,036h,096h,001h,036h,0aeh,003h,037h,06bh,001h,027h,052h,002h,026h,055h,000h
	defb 046h,0afh,003h,047h,0ach,001h,027h,0adh,002h,026h,013h,000h,046h,053h,003h,047h
	defb 02eh,000h,047h,02ch,0ffh
seq_b8b1:
	defb 002h,046h,017h,001h,026h,0b0h,003h,027h,0ach,000h,047h,0b5h,002h,046h,056h,001h
	defb 026h,04dh,003h,027h,06bh,000h,037h,0b7h,002h,036h,096h,000h,036h,03ch,003h,037h
	defb 00ah,001h,037h,057h,003h,037h,041h,002h,037h,013h,000h,037h,03ch,002h,036h,096h
	defb 001h,036h,0afh,003h,037h,06bh,001h,027h,048h,002h,026h,055h,000h,046h,0b5h,003h
	defb 047h,0abh,001h,027h,0afh,002h,026h,015h,000h,046h,05bh,003h,046h,040h,0ffh
seq_b900:
	defb 003h,017h,0adh,080h,001h,017h,0b0h,002h,017h,013h,000h,017h,079h,043h,017h,050h
	defb 002h,017h,013h,080h,001h,017h,0b0h,003h,017h,0afh,000h,017h,079h,042h,017h,088h
	defb 0ffh
seq_b921:
	defb 002h,037h,014h,080h,003h,037h,0aeh,002h,037h,070h,0ffh
seq_b92c:
	defb 001h,047h,054h,082h,043h,047h,08ch,001h,047h,0afh,082h,001h,037h,053h,082h,000h
	defb 047h,054h,002h,047h,053h,040h,057h,0aah,0ffh
seq_b945:
	defb 000h,057h,04fh,003h,058h,054h,041h,058h,089h,002h,058h,097h,001h,058h,0adh,002h
	defb 058h,02eh,000h,058h,065h,002h,057h,019h,001h,057h,089h,002h,057h,010h,0ffh
seq_b964:
	defb 001h,048h,0ach,080h,042h,047h,0a2h,003h,048h,06ch,000h,048h,05bh,082h,001h,048h
	defb 080h,0ffh
seq_tab_b976:
	defw seq_b995,seq_b9a8,seq_b9b5,seq_b9c5,seq_b9cc,seq_b9d3,seq_b9da,seq_b9e1
	defw seq_b9e8,seq_b9ef,seq_b9f6,seq_b98e
seq_b98e:
	defb 002h,025h,069h,003h,025h,0a6h,0ffh
seq_b995:
	defb 001h,027h,055h,002h,026h,0abh,000h,036h,04bh,001h,026h,055h,003h,027h,015h,000h
	defb 027h,02ch,0ffh
seq_b9a8:
	defb 002h,046h,076h,001h,046h,0afh,000h,046h,06eh,003h,047h,04eh,0ffh
seq_b9b5:
	defb 002h,0b5h,07eh,000h,0b5h,025h,003h,0b5h,0a5h,001h,0b5h,04dh,003h,0b6h,05dh,0ffh
seq_b9c5:
	defb 001h,0c7h,0ach,000h,0c7h,029h,0ffh
seq_b9cc:
	defb 002h,0b9h,013h,003h,0b9h,08ch,0ffh
seq_b9d3:
	defb 001h,028h,056h,000h,028h,04ah,0ffh
seq_b9da:
	defb 002h,019h,07ch,003h,019h,0a1h,0ffh
seq_b9e1:
	defb 002h,038h,019h,003h,038h,0a9h,0ffh
seq_b9e8:
	defb 003h,038h,08ch,002h,037h,010h,0ffh
seq_b9ef:
	defb 002h,047h,010h,003h,048h,0ach,0ffh
seq_b9f6:
	defb 003h,048h,0a8h,002h,047h,010h,0ffh
list_tab_b9fd:
	defw list_tab_ba37,list_tab_ba47,list_tab_ba47,list_tab_ba3f,list_tab_ba3f,list_tab_ba37,list_tab_ba3f,list_tab_ba37
	defw list_tab_ba37,list_tab_ba37,list_tab_ba5f,list_tab_ba37,00000h,00000h,00000h,list_tab_ba57
	defw list_tab_ba5b,list_tab_ba6f,list_tab_ba53,list_tab_ba73,list_tab_ba6b,list_tab_ba6b,list_tab_ba69,list_tab_ba4f
	defw list_tab_ba4f,list_bb35,list_bb3e,list_bab2,list_bab5
list_tab_ba37:
	defw list_ba97,list_baa4,list_bab2,list_bab5
list_tab_ba3f:
	defw list_bb35,list_bb3e,list_bab2,list_bab5
list_tab_ba47:
	defw list_ba97,list_baab,list_bab2,list_bab5
list_tab_ba4f:
	defw list_bab8,list_bb17
list_tab_ba53:
	defw list_bab8,list_babb
list_tab_ba57:
	defw list_bac1,list_bad2
list_tab_ba5b:
	defw list_bae4,list_baf2
list_tab_ba5f:
	defw list_baff,list_bb0a,list_bb14,list_bab5,list_babe
list_tab_ba69:
	defw list_babe
list_tab_ba6b:
	defw list_bab8,list_bb17
list_tab_ba6f:
	defw list_bab2,list_bab5
list_tab_ba73:
	defw list_bab8,list_bb17,list_bab8,list_bb17,list_bab8,list_bb17,list_bb14,list_bab5
	defw list_bb14,list_bab5,list_bb14,list_bab5,list_bb14,list_bab5,list_bb14,list_bab5
	defw list_bb14,list_bab5
list_ba97:
	defb 081h,003h,003h,007h,002h,00bh,004h,003h,003h,00bh,003h,003h,000h
list_baa4:
	defb 081h,04ch,003h,04ah,00ch,04ch,000h
list_baab:
	defb 081h,04ch,003h,04eh,00ch,04ch,000h
list_bab2:
	defb 010h,003h,000h
list_bab5:
	defb 010h,04ch,000h
list_bab8:
	defb 010h,007h,000h
list_babb:
	defb 010h,049h,000h
list_babe:
	defb 010h,00fh,000h
list_bac1:
	defb 003h,00dh,08dh,003h,00bh,003h,007h,007h,00bh,009h,00ch,00ch,00bh,00dh,00dh,000h
	defb 000h
list_bad2:
	defb 083h,04eh,04ah,04ah,003h,04ch,002h,04bh,084h,04ch,04eh,04bh,04bh,003h,04eh,081h
	defb 040h,000h
list_bae4:
	defb 005h,00bh,003h,007h,002h,00ah,086h,003h,00bh,00bh,00ah,00bh,000h,000h
list_baf2:
	defb 006h,04ch,002h,04ah,002h,047h,003h,04ch,083h,04dh,04ch,040h,000h
list_baff:
	defb 081h,00bh,003h,007h,002h,00bh,002h,007h,008h,00bh,000h
list_bb0a:
	defb 081h,04ch,003h,04ah,082h,04ch,047h,00ah,04ch,000h
list_bb14:
	defb 010h,00bh,000h
list_bb17:
	defb 010h,048h,000h,085h,007h,00bh,007h,007h,00bh,00bh,007h,086h,048h,04ch,04bh,04ch
	defb 04ch,04bh,00ah,048h,000h,00ah,007h,006h,003h,00ah,048h,006h,04ch,000h
list_bb35:
	defb 008h,007h,002h,003h,003h,00bh,003h,003h,000h
list_bb3e:
	defb 004h,048h,081h,04ah,003h,048h,008h,04ch,000h,008h,00bh,083h,007h,00bh,007h,003h
	defb 00bh,002h,003h,004h,04ch,081h,04eh,004h,04ch,084h,047h,048h,047h,047h,003h,04ch
	defb 000h,010h,003h,010h,04ch,000h,003h,000h,006h,00bh,002h,007h,085h,00bh,007h,00bh
	defb 007h,007h,003h,040h,003h,04ch,081h,04eh,004h,04ch,085h,047h,04ch,04ch,048h,048h
	defb 000h,088h,00dh,00bh,00bh,00dh,00dh,00bh,003h,00bh,003h,00dh,004h,00bh,08ah,00dh
	defb 04eh,04ch,04ch,04bh,04bh,04ch,04ch,04eh,04bh,004h,04eh,083h,04ch,04eh,04bh,000h
	defb 008h,00dh,008h,003h,003h,043h,006h,04eh,007h,04ch,000h
rec_tab_bba9:
	defw rec_bbd1,rec_bbd1,rec_bbe5,rec_bbe5,rec_bbf9,rec_bc0d,rec_bc2b,rec_bc2b
	defw rec_bc2b,rec_bc2b,rec_bc2b,rec_bc3f,rec_bc3f,rec_bc3f,0bc53h,0bc53h
	defw 0bc53h,0bc53h,0bc53h,0bc53h
rec_bbd1:
	defb 079h,01ch,004h,005h,040h,01ch,004h,005h,000h,003h,029h,083h,003h,006h,03ah,083h
	defb 002h,006h,001h,002h
rec_bbe5:
	defb 01eh,010h,002h,009h,01eh,0b0h,002h,009h,003h,001h,020h,0a7h,005h,009h,0b0h,0a7h
	defb 005h,009h,001h,002h
rec_bbf9:
	defb 050h,087h,005h,006h,018h,087h,005h,006h,000h,002h,0b0h,01bh,003h,008h,018h,01bh
	defb 004h,008h,000h,003h
rec_bc0d:
	defb 01bh,09bh,004h,006h,03bh,09bh,003h,006h,001h,003h,012h,01bh,002h,006h,079h,01bh
	defb 002h,006h,001h,003h,090h,09bh,003h,006h,070h,09bh,002h,006h,001h,003h
rec_bc2b:
	defb 015h,01ah,001h,007h,07ah,01ah,001h,007h,001h,003h,05ah,0a9h,001h,007h,015h,0a9h
	defb 001h,007h,000h,002h
rec_bc3f:
	defb 01eh,089h,004h,006h,01eh,039h,004h,007h,003h,001h,07eh,020h,004h,008h,07eh,0a9h
	defb 004h,007h,002h,001h
; BC53h. Seq_id 6 runs this once a frame. Runs cutscene_step. While cutscene_on is set it draws the sprites and lists with cutscene_draw.
cutscene_tick:
	call cutscene_step
	ld a,(cutscene_on)
	or a
	ret z
	jp cutscene_draw
; BC5Eh. Dispatches cutscene_state.
cutscene_step:
	ld a,(cutscene_state)
	call dispatch_a
	defw cutscene_init,cutscene_set_y,cutscene_box_a,cutscene_box_a_end,cutscene_shake,cutscene_box_b,cutscene_box_b_end,cutscene_scroll
	defw cutscene_end
; BC76h. Step 0. Sets cutscene_y to FFh and CAF0h to 1, redraws the picture, draws the frame and sets pos0 to A8h and pos1 to 60h.
cutscene_init:
	ld a,0ffh
	ld (cutscene_y),a
	ld hl,0caf0h
	ld (hl),001h
	call screen_off
	call draw_7118_08
	call clear_sprites
	call clear_sat
	call map_08
	call colors_08
	ld hl,00000h
	ld d,h
	ld e,l
	ld bc,0c0c0h
	call hmmm_from_other
	ld de,060a8h
	ld hl,0cb03h
	ld (hl),e
	inc hl
	inc hl
	ld (hl),d
	call fill_ee_08
	call draw_frame
	call strip_in
	call vdp_wait
	call screen_on
; BCB6h. Adds 1 to cutscene_state.
cutscene_next:
	ld hl,cutscene_state
	inc (hl)
	ret
; BCBBh. Step 1. Sets cutscene_y to 70h and goes to the next step.
cutscene_set_y:
	ld a,070h
	ld (cutscene_y),a
	jr cutscene_next
; BCC2h. Step 2. Saves the 60h by 10h strip at (30h, 24h), draws the box there, blits cutscene_text_a at (28h, 38h), sets cutscene_wait to 40h and goes to the next step.
cutscene_box_a:
	ld hl,03024h
	ld bc,06010h
	push hl
	push bc
	call cutscene_box_save
	pop bc
	pop hl
	call cutscene_box_draw
	ld hl,lbd14h
	ld de,03828h
	call list_blit
	ld hl,cutscene_wait
	ld (hl),040h
	jr cutscene_next
; BCE2h. Copies the box strip at HL to (30h, E0h), on vram_page bit 0.
cutscene_box_save:
	ld de,030e0h
	ld a,(0ca42h)
	and 001h
; BCEAh. Runs the HMMM for cutscene_box_save and cutscene_box_restore.
cutscene_box_copy:
	jp hmmm
; BCEDh. Copies the saved strip at (30h, E0h) back to (30h, 24h) on the other page.
cutscene_box_restore:
	ld de,03024h
	ld hl,030e0h
	ld bc,06010h
	ld a,(0ca42h)
	rlca
	rlca
	and 00ch
	jr cutscene_box_copy
; BCFFh. Fills the box HL, BC with 99h and outlines it in color 7.
cutscene_box_draw:
	ld a,(0ca42h)
	ld d,a
	ld a,099h
	push hl
	push bc
	call hmmv
	pop de
	pop hl
	ld a,(0ca42h)
	ld c,007h
	jp rect
lbd14h:
; BD14h. Text list for cutscene_box_a.
cutscene_text_a:
	defb 026h,026h,05ch,0e6h,026h,071h,037h,02ch,04eh,0e0h,0ffh
; BD1Fh. Step 3. Counts cutscene_wait down. At 0 it restores the strip, calls 06AB7h, reloads cutscene_wait with F0h and goes to the next step.
cutscene_box_a_end:
	ld hl,cutscene_wait
	dec (hl)
	ret nz
	ld hl,cutscene_wait
	ld (hl),0f0h
	call cutscene_box_restore
	call stub_2f
	jp cutscene_next
; BD32h. Step 4. Writes cutscene_shake_value to R#18 each frame. When cutscene_wait runs out it clears R#18, calls 06ABBh and goes to the next step.
cutscene_shake:
	call cutscene_shake_value
	ld hl,cutscene_wait
	dec (hl)
	ret nz
	ld b,000h
	call cutscene_set_r18
	call stub_30
	jp cutscene_next
; BD45h. B is bit 0 of tick, moved to bit 6.
cutscene_shake_value:
	ld a,(0ca03h)
	rra
	and 001h
	rrca
	rrca
	ld b,a
; BD4Eh. Writes B to R#18.
cutscene_set_r18:
	ld c,012h
	jp WRTVDP
; BD53h. Step 5. Like cutscene_box_a with cutscene_text_b at (48h, 28h).
cutscene_box_b:
	ld hl,03024h
	ld bc,06010h
	push hl
	push bc
	call cutscene_box_save
	pop bc
	pop hl
	call cutscene_box_draw
	ld hl,lbd74h
	ld de,04828h
	call list_blit
	ld hl,cutscene_wait
	ld (hl),040h
	jp cutscene_next
lbd74h:
; BD74h. Text list for cutscene_box_b.
cutscene_text_b:
	defb 036h,026h,034h,05ch,0e0h,0ffh
; BD7Ah. Step 6. Counts cutscene_wait down, restores the strip and goes to the next step.
cutscene_box_b_end:
	ld hl,cutscene_wait
	dec (hl)
	ret nz
	call cutscene_box_restore
	jp cutscene_next
; BD85h. Step 7. Flips the frame every 8 ticks, adds 1 to cutscene_y and cutscene_follow. At B8h it sets cutscene_wait to 40h and goes to the next step.
cutscene_scroll:
	call cutscene_flip_frame
	ld hl,cutscene_y
	inc (hl)
	call cutscene_follow
	ld a,(hl)
	cp 0b8h
	ret c
	ld hl,cutscene_wait
	ld (hl),040h
	jp cutscene_next
; BD9Bh. Adds 1 to pos0 when it is more than 16h below cutscene_y.
cutscene_follow:
	ld a,(0cb03h)
	sub 016h
	cp (hl)
	ret nc
	ld hl,0cb03h
	inc (hl)
	ret
; BDA7h. Step 8. Counts cutscene_wait down. At 0 it clears cutscene_on, sets cutscene_y to FFh and starts the next room: gfx_id 32h goes to cutscene_end_gfx32, any other room sets pos0 to 5Fh and pos1 to 80h with CA50h 1 and CA51h 8 and calls 08DE3h with 9.
cutscene_end:
	ld hl,cutscene_wait
	dec (hl)
	ret nz
	xor a
	ld (cutscene_on),a
	ld a,0ffh
	ld (cutscene_y),a
	ld a,(0ca76h)
	cp 032h
	jr z,cutscene_end_gfx32
	ld hl,0ca50h
	ld (hl),001h
	inc l
	ld (hl),008h
	ld a,05fh
	ld (0cb03h),a
	ld a,080h
	ld (0cb05h),a
	ld a,009h
	jp set_pager_08
; BDD3h. Clears gfx_id, sets pos0 to 40h and pos1 to 90h with CA50h 3 and CA51h 8, calls 08DE3h with 0Ah and stores 0C30h at D418h and 4 at D41Eh.
cutscene_end_gfx32:
	xor a
	ld (0ca76h),a
	ld hl,0ca50h
	ld (hl),003h
	inc l
	ld (hl),008h
	ld a,040h
	ld (0cb03h),a
	ld a,090h
	ld (0cb05h),a
	ld a,00ah
	call set_pager_08
	ld hl,00c30h
	ld (0d418h),hl
	ld a,004h
	ld (0d41eh),a
	ret
; BDFAh. Flips bit 0 of DFD2h every 8 ticks.
cutscene_flip_frame:
	ld a,(0ca03h)
	and 007h
	ret nz
	ld a,(0dfd2h)
	xor 001h
	ld (0dfd2h),a
	ret
; BE09h. Draws the cutscene sprites with cutscene_sprites, then falls into cutscene_lists.
cutscene_draw:
	call cutscene_sprites
	jr cutscene_lists
; BE0Eh. Puts the sprite pair at X 58h, Y cutscene_y minus 20h, and one 10h lower, offset by 8 in X when DFD2h is set.
cutscene_sprites:
	ld hl,0dc40h
	ld a,(cutscene_y)
	sub 020h
	ld e,a
	ld d,058h
	ld c,058h
	call 05d41h
	call put_edc
	ld a,e
	add a,010h
	ld e,a
	ld a,(0dfd2h)
	or a
	jr z,cutscene_sprite_x
	ld a,008h
cutscene_sprite_x:
	add a,c
	ld c,a
	call put_edc
	jp put_edc
; BE35h. Blits list_ba97, list_baa4, list_bab2 and list_bab5 to the tables at DB00h to DB30h, then again to DB40h to DB70h with call 08DE8h.
cutscene_lists:
	ld de,list_ba97
	ld hl,0db00h
	call call_6fd5
	ld de,list_baa4
	ld hl,0db10h
	call call_6fd5
	ld de,list_bab2
	ld hl,0db20h
	call call_6fd5
	ld de,list_bab5
	ld hl,0db30h
	call call_6fd5
	ld de,list_ba97
	ld hl,0db40h
	call call_6fd5
	ld de,list_baa4
	ld hl,0db50h
	call call_6fd5
	ld de,list_bab2
	ld hl,0db60h
	call call_6fd5
	ld de,list_bab5
	ld hl,0db70h
	jp call_6fd5
	defb 020h,00dh,008h,006h,004h,004h,003h,003h,002h,002h,002h,002h,001h,001h,001h,001h
	defb 033h,020h,016h,010h,00dh,00bh,009h,008h,007h,006h,006h,005h,005h,004h,004h,004h
	defb 038h,02ah,020h,019h,015h,011h,00fh,00dh,00ch,00ah,009h,009h,008h,007h,007h,006h
	defb 03ah,02fh,027h,020h,01bh,017h,014h,012h,010h,00eh,00dh,00ch,00bh,00ah,00ah,009h
	defb 03bh,033h,02bh,025h,020h,01ch,019h,016h,014h,012h,010h,00fh,00eh,00dh,00ch,00bh
	defb 03ch,035h,02eh,029h,024h,020h,01ch,01ah,017h,015h,014h,012h,011h,010h,00fh,00eh
	defb 03dh,037h,031h,02ch,027h,023h,020h,01dh,01ah,018h,016h,015h,013h,012h,011h,010h
	defb 03dh,038h,033h,02eh,02ah,026h,023h,020h,01dh,01bh,019h,017h,016h,015h,013h,012h
	defb 03dh,039h,034h,030h,02ch,028h,025h,022h,020h,01eh,01ch,01ah,018h,017h,015h,014h
	defb 03eh,039h,035h,031h,02eh,02ah,027h,025h,022h,020h,01eh,01ch,01ah,019h,017h,016h
	defb 03eh,03ah,036h,033h,02fh,02ch,029h,027h,024h,022h,020h,01eh,01ch,01bh,019h,018h
	defb 03eh,03bh,037h,034h,031h,02eh,02bh,028h,026h,024h,022h,020h,01eh,01dh,01bh,01ah
	defb 03eh,03bh,038h,035h,032h,02fh,02ch,02ah,028h,025h,023h,022h,020h,01eh,01dh,01ch
	defb 03eh,03bh,038h,036h,033h,030h,02eh,02bh,029h,027h,025h,023h,021h,020h,01eh,01dh
	defb 03eh,03ch,039h,036h,034h,031h,02fh,02ch,02ah,028h,026h,025h,023h,021h,020h,01eh
	defb 03fh,03ch,039h,037h,034h,032h,030h,02dh,02bh,029h,028h,026h,024h,023h,021h,020h
curve_bf7d:
	defb 000h,006h,00ch,012h,019h,01fh,026h,02ch,032h,038h,03eh,044h,04ah,050h,056h,05ch
	defb 062h,068h,06dh,073h,079h,07eh,084h,089h,08eh,093h,099h,09eh,0a2h,0a7h,0ach,0b1h
	defb 0b5h,0b9h,0beh,0c2h,0c6h,0cah,0ceh,0d1h,0d5h,0d8h,0dch,0dfh,0e2h,0e5h,0e7h,0eah
	defb 0edh,0efh,0f1h,0f3h,0f5h,0f7h,0f8h,0fah,0fbh,0fch,0fdh,0feh,0feh,0ffh,0ffh,0ffh
	defb 000h,001h,0f7h,000h,0ddh,000h,0b5h,000h,080h,000h,042h,000h,000h,000h,0beh,0ffh
	defb 080h,0ffh,04bh,0ffh,023h,0ffh,009h,0ffh,000h,0ffh,009h,0ffh,023h,0ffh,04bh,0ffh
	defb 080h,0ffh,0beh,0ffh,000h,000h,042h,000h,080h,000h,0b5h,000h,0ddh,000h,0f7h,000h
	defb 000h,001h,0f7h,000h,0ddh,000h,0b5h,000h,080h,000h,042h,000h
	ret nz
	ld hl,0d8a4h
	jp 0b3e5h
