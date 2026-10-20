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
	call 08e37h
adv_st:
	inc (ix+001h)
	ret
; A032h. Sets byte 0Ch to 1, calls 081C5h, and advances the state.
k1:
	ld (ix+00ch),001h
	call 081c5h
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
	jp 09022h
; A07Eh. Sets the state to 4 and calls 08E37h with A of 0.
k7:
	ld (ix+001h),004h
	xor a
	jp 08e37h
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
	call 08e37h
; A0A9h. Jumps to the state advance.
k5:
	jp adv_st
tab_ac:
	defb 004h,005h,004h,006h
; A0B0h. Calls 08273h and 080F3h, then sets the state to 0Dh.
k6:
	defb 0cdh,073h,082h
	call 080f3h
	ld (ix+001h),00dh
	ret
; A0BBh. Clears D416h, stores 20h at D417h, and jumps to 0834Ch.
ka:
	xor a
	ld (0d416h),a
	ld a,020h
	ld (0d417h),a
	jp 0834ch
; A0C7h. Calls 08E37h with byte 1Eh and restores the saved bytes.
k9:
	ld a,(ix+01eh)
	call 08e37h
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
	jp z,07a5fh
	ld a,(0ca4ah)
	sub 003h
	cp 002h
	ret nc
	ld b,a
	ld a,(0cb21h)
	cp 003h
	jr nz,la14eh
	jp 071fah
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
	call 07c0eh
	call display_off
	call redraw_0408
	call display_on
	call 07c1ah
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
	call 0929ah
	ret nc
	jp 09949h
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
	jp z,08ed9h
	ld a,(ix+000h)
	rla
	ret c
	ld a,(0ca5fh)
	cp 002h
	ret nz
	ld c,(ix+001h)
	jp 08f16h
; A1F2h. State 8 jumps to 08ECDh. State 9 jumps to 08ED9h.
st_9:
	ld a,(ix+001h)
	cp 008h
	jp z,flip_sat_0a
	cp 009h
	jp z,08ed9h
	call dispatch_a
	defw set_3,gate_00,dec_0e,tick_e,save_c,tick_c
; A20Eh. Calls 08E37h with 3, clears byte 0Fh and D431h, and sets byte 2Ch.
set_3:
	ld a,003h
	call 08e37h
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
	call 08100h
	jr z,la230h
	ld a,(0d431h)
	and a
	jr z,la27ch
la230h:
	call 0900bh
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
	call 080e6h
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
	call 07f3dh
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
	jp 06c63h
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
	call 08100h
	call z,06c5fh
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
	jp 08e37h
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
	jp 08e37h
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
	call 08100h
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
	call 0902eh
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
	call 080e6h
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
	call 08100h
	jp nz,06c7bh
	jp 06b02h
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
	call 08100h
	call z,06b4dh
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
	call 08100h
	jr nz,la681h
	call 090c8h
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
	jp 0902eh
la690h:
	call 0808bh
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
	call c,0902eh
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
	call 08100h
	jp z,06a8bh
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
	call 081c5h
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
	call 08100h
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
	call 0808bh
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
	jp 0902eh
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
	call 090a9h
	call 0908ch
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
	call 08e65h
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
	ld hl,lb976h
	jp lookup_word
; AA75h. Calls 08E82h, and on no carry uses bit 0 of tick.
odd_t:
	call 08e82h
	jr c,laa82h
	ld a,(0ca03h)
	rra
	ret c
	jp 0902eh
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
	jp 08e65h
; AA9Dh. Sets byte 0Fh to 1 and jumps to the word lookup.
set_f:
	ld (ix+00fh),001h
	jp word_11
laaa4h:
	call 08100h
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
	call 090c8h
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
	call 08e40h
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
	call 090c8h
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
	jp 0902eh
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
	call 0809eh
	jr lab58h
lab55h:
	call 0808eh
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
	call 06211h
lab9fh:
	ld hl,0d434h
	inc (hl)
	ret
; ABA4h. Calls 0620Bh and returns when that is NZ.
arm_34:
	call 0620bh
	ret nz
	jr lab9fh
; ABAAh. Returns unless input_edge is set, then restores byte 0Dh from byte 15h and clears D434h.
edge_7:
	ld a,(0ca07h)
	and a
	ret z
	call 07a2dh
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
	call 08100h
	jr nz,lac24h
	ld a,(ix+02eh)
	and a
	ret nz
	jp 081c5h
lac24h:
	call 08273h
	jp 080f3h
; AC2Ah. Calls 08100h and, when that returns Z, calls 06ADAh.
z_ada:
	call 08100h
	jr nz,lac32h
	call 06adah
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
	call 08100h
	call z,06c73h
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
	call 08e65h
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
	call 080e6h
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
	ld hl,lbba9h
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
	call 08e40h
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
	call 08100h
	ret z
	ld a,(ix+028h)
	ld (ix+001h),a
	ld a,(ix+016h)
	ld (ix+00ch),a
	ret
; AE1Dh. Calls 08E82h and advances the state on carry.
adv_82:
	call 08e82h
	ret nc
adv_21:
	inc (ix+001h)
	ret
; AE25h. Calls 0809Eh and sets the state to 1.
set_09:
	call 0809eh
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
	call 0808eh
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
	call 08100h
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
	call 08100h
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
	call 08100h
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
	jp 081c5h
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
	call 0902eh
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
	call 06a48h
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
	jp z,0834ch
	ld a,(ix+02eh)
	ld c,007h
	call pat_a0
	ld a,(ix+02fh)
	ld c,00ah
	call pat_a0
	ld a,(ix+00eh)
	rra
	jp c,0902eh
	ret
; B050h. pager_index selects a list. Byte 11h selects the record.
pg_50:
	defw ls_6c,ls_80,ls_a0,ls_aa,ls_be,ls_ce,ls_e2,ls_e2
	defw ls_6c,ls_ec,ls_f6,ls_14,ls_6c,ls_1e
ls_6c:
	defw 0b126h,0b147h,0b161h,0b19dh,0b1c7h,0b1dah,0b1f2h,0b205h
	defw 0b20ch,0b21fh
ls_80:
	defw 0b235h,0b24eh,0b25fh,0b27ch,0b2abh,0b2e2h,0b307h,0b307h
	defw 0b314h,0b32ah,0b332h,0b33fh,0b353h,0b353h,0b35ch,0b365h
ls_a0:
	defw 0b37eh,0b39ch,0b3b0h,0b3cah,0b3e3h
ls_aa:
	defw 0b407h,0b41ch,0b42bh,0b43ah,0b447h,0b454h,0b461h,0b474h
	defw 0b47bh,0b482h
ls_be:
	defw 0b489h,0b4a5h,0b4a5h,0b4b8h,0b4cdh,0b4ffh,0b555h,0b563h
ls_ce:
	defw 0b58ah,0b5a7h,0b5b7h,0b5beh,0b5d5h,0b5e0h,0b5f8h,0b60dh
	defw 0b61eh,0b628h
ls_e2:
	defw 0b63eh,0b655h,0b666h,0b67eh,0b68fh
ls_ec:
	defw 0b6a3h,0b6b4h
lb0f0h:
	defw 0b6c2h,0b6d6h,0b6edh
ls_f6:
	defw 0b6f5h,0b702h,0b70bh,0b716h,0b72bh
	defb 03fh
lb101h:
	defb 0b7h
	defw 0b750h,0b760h
	defw 0b776h,0b793h,0b7a8h,0b7bfh,0b7c7h,0b7ceh,0b7e2h
ls_14:
	defw 0b7ebh,0b801h,0b85ch,0b8b1h,0b900h
ls_1e:
	defw 0b921h,0b92ch,0b945h,0b964h
	ld bc,0a428h
	ld (bc),a
	daa
	ld (hl),h
	add a,b
	ld b,d
	daa
	rla
	nop
	daa
	ld l,a
	inc bc
	daa
	ld l,h
	add a,c
	inc bc
	jr z,lb16ah
	ld bc,08028h
	ld b,e
	jr z,lb1a9h
	ld b,b
	jr c,lb0f0h
	ld (bc),a
	jr c,lb171h
	rst 38h
	ld b,c
	ld h,07ah
	ld b,e
	daa
	ld (hl),e
	ld b,c
	daa
	xor c
	ld (bc),a
	ld h,09ch
	nop
	ld (hl),0adh
	ld (bc),a
	ld (hl),06ah
	ld bc,02b26h
	add a,e
	ld b,d
	ld h,029h
	rst 38h
	ld bc,0b036h
	inc bc
	ld (hl),04ch
lb167h:
	nop
	ld (hl),07bh
lb16ah:
	inc bc
	ld (hl),0abh
	ld bc,03826h
	inc bc
lb171h:
	jr z,$+13
	nop
	jr c,lb1e6h
	inc bc
	jr c,lb101h
	nop
	jr c,lb1ach
	ld bc,06938h
	ld (bc),a
	jr c,$+24
	ld bc,03628h
	ld (bc),a
	ld h,0b5h
	nop
	ld (hl),080h
	ld (bc),a
	ld (hl),050h
	add a,e
	ld bc,0b036h
	ld (bc),a
	ld (hl),030h
	add a,b
	ld (bc),a
	ld (hl),017h
	nop
	ld (hl),060h
	rst 38h
	ld (bc),a
	scf
	xor a
	ld bc,0ae37h
	ld (bc),a
	scf
	ld l,a
	add a,b
	ld (bc),a
	scf
lb1a9h:
	dec d
	nop
	scf
lb1ach:
	ld a,(03602h)
	ld (hl),041h
	ld (hl),060h
	nop
	ld (hl),03ah
	inc bc
	scf
	ld (de),a
	ld bc,gap_10
	inc bc
	scf
	xor d
	nop
	scf
	inc l
	inc bc
	jr c,lb231h
	add a,c
	rst 38h
	ld (bc),a
	scf
	ld (hl),083h
	ld bc,07437h
	inc bc
	scf
	ld (hl),h
	add a,c
	inc bc
	scf
	adc a,d
	add a,d
	nop
	scf
	inc sp
	rst 38h
	ld (bc),a
	ld c,b
	ld (hl),b
	add a,b
	ld (bc),a
	ld c,b
	inc de
	ld bc,0ac48h
	inc bc
	ld c,b
lb1e6h:
	and l
	add a,b
	ld (bc),a
	ld c,b
	inc de
	nop
	ld c,b
lb1edh:
	ld d,h
	inc bc
	ld c,b
	adc a,h
	rst 38h
	ld b,d
	ld b,a
	ld e,a
	inc bc
	ld b,a
	and a
	ld bc,laa47h
	ld (bc),a
	ld b,a
	ld l,a
	inc bc
	ld b,a
	and (hl)
	nop
	ld b,a
	ld a,c
	rst 38h
	ld b,e
	ld b,a
	add a,e
	ld b,d
	ld b,a
	inc (hl)
	rst 38h
	ld (bc),a
	ld b,(hl)
	ld a,e
	ld b,b
	ld b,(hl)
	ld e,b
	ld b,e
	ld b,a
	ld e,b
	ld (bc),a
	ld b,(hl)
	sbc a,d
	ld b,c
	ld b,(hl)
	xor e
	inc bc
	ld b,(hl)
	and e
	rst 38h
	nop
	ld b,(hl)
	ld e,d
	add a,c
	ld (bc),a
	ld b,(hl)
	ld d,083h
	ld b,c
	ld b,(hl)
	sbc a,c
	nop
	ld b,(hl)
	ld e,d
	inc bc
	ld b,(hl)
	ld b,e
	add a,d
lb231h:
	ld b,c
	ld b,(hl)
	and l
	rst 38h
	ld (bc),a
	ld d,020h
	nop
	ld d,020h
	inc bc
	ld d,0a0h
	add a,c
	inc bc
	rla
	sbc a,(hl)
	add a,c
	inc bc
	jr lb1edh
	ld bc,07618h
	ld (bc),a
	rla
	ld e,c
	add a,b
	rst 38h
	ld b,c
	ld d,093h
	ld b,e
	rla
	sbc a,h
	nop
	rla
	jr nz,lb25ah
	rla
	ld e,d
lb25ah:
	add a,c
	ld b,d
	ld d,09dh
	rst 38h
	nop
	dec h
	ld a,(00082h)
	dec (hl)
	inc (hl)
	ld b,d
	dec (hl)
	ld h,003h
	dec (hl)
	xor c
	ld b,b
	ld b,l
	sbc a,c
	ld bc,02e25h
	ld (bc),a
	dec h
lb274h:
	ld l,e
	inc bc
	dec h
	xor c
	ld b,c
	dec h
	ld e,l
	rst 38h
	nop
	ld b,l
	ld sp,04502h
	dec (hl)
	ld bc,laa44h+1
	ld (bc),a
	ld b,l
	ld d,001h
	dec (hl)
	halt
	inc bc
	dec (hl)
	inc l
	ld b,c
	dec h
	ld l,l
	nop
	dec (hl)
	ld a,c
	ld (bc),a
	dec (hl)
	dec d
	nop
	dec (hl)
	ld (hl),083h
lb29bh:
	nop
	ld b,l
	or b
	inc bc
	ld b,l
	dec hl
	nop
	ld b,l
	ld sp,04503h
	xor b
	ld b,c
	ld b,l
	ld e,l
	rst 38h
	ld (bc),a
	daa
	sub d
	ld b,b
	daa
	and b
	ld (bc),a
	ld h,0b5h
	ld bc,lb626h
	ld (bc),a
	ld h,04ch
	nop
	ld h,080h
	ld (bc),a
	ld h,013h
	nop
	ld b,(hl)
	ld h,c
	inc bc
	ld b,a
	djnz lb2c8h
	ld b,a
lb2c8h:
	ld (hl),a
	inc bc
	ld b,a
	ld l,d
	nop
	ld b,a
	ld h,c
	inc bc
	ld c,b
	dec bc
	nop
	ld c,b
	ld a,003h
	ld c,b
	xor h
	ld bc,05828h
	ld (bc),a
	jr z,lb274h
	ld bc,0b528h
	rst 38h
	inc bc
	daa
	xor e
	ld bc,08f27h
	inc bc
	jr z,lb357h
	nop
	jr z,lb307h
	ld (bc),a
	jr z,lb346h
	ld b,b
	ld c,b
	sbc a,c
	ld (bc),a
	ld b,(hl)
	or h
	nop
	ld b,(hl)
	ld a,e
	ld (bc),a
	ld b,(hl)
	ld d,(hl)
	ld bc,03536h
	inc bc
	ld (hl),069h
	ld b,c
	ld h,070h
	rst 38h
lb307h:
	ld (bc),a
	ld c,b
	ld e,c
	ld bc,05c38h
	inc bc
	jr c,lb29bh
	nop
	ld c,b
	ld e,c
	rst 38h
	ld (bc),a
	scf
	or h
	nop
	scf
	inc sp
	ld (bc),a
	scf
	dec d
	ld bc,lac37h
	inc bc
	scf
	xor d
	nop
	scf
	ld (hl),e
lb326h:
	ld b,e
	jr c,lb379h
	rst 38h
	ld b,d
	ld b,(hl)
	ld hl,(04603h)
	sub e
	add a,b
	rst 38h
	ld b,d
	ld b,a
	ld sp,04741h
	ld e,l
	nop
	ld b,a
	ld l,043h
	ld b,a
	adc a,a
	rst 38h
	ld bc,0a659h
	ld b,d
	ld e,c
	ld d,e
	ld b,b
lb346h:
	ld e,c
	ld b,(hl)
	ld bc,0a659h
	inc bc
	ld e,c
	adc a,b
	add a,d
	nop
	ld e,c
	ld e,c
	rst 38h
	ld b,e
	rla
	ld d,a
	add a,b
lb357h:
	ld b,d
	rla
	dec de
	add a,b
	rst 38h
	ld b,d
	rla
	ld l,e
	add a,b
	ld b,e
	rla
	xor d
	add a,b
	rst 38h
	ld (bc),a
	ld d,(hl)
	ld e,e
	ld bc,09056h
	ld (bc),a
	ld d,l
	sbc a,b
	nop
	ld d,l
	jr nc,$+5
	ld d,(hl)
	ld d,(hl)
	ld bc,09056h
	inc bc
	ld d,(hl)
lb379h:
	sbc a,b
	nop
	ld d,(hl)
	jr nc,$+1
	nop
	jr c,$-82
	ld (bc),a
	jr c,$+122
	nop
	jr c,$+79
	add a,e
	ld (bc),a
	scf
	or (hl)
	ld bc,la837h
	ld b,d
	scf
	adc a,a
	ld bc,08127h
	inc bc
	jr z,lb400h
	add a,b
	inc bc
	jr z,lb326h
	rst 38h
	ld b,e
	daa
	ld hl,(03700h)
	xor h
	add a,e
	ld (bc),a
	scf
	ld c,040h
	scf
	adc a,d
	ld b,d
	ld (hl),053h
	ld b,c
	ld h,070h
	rst 38h
	ld bc,03436h
	inc bc
	ld (hl),050h
	ld b,c
	ld (hl),086h
	inc bc
	scf
	add hl,bc
	nop
	scf
	cpl
	ld b,e
	scf
	jr z,lb3c3h
lb3c3h:
	ld b,a
	adc a,l
	add a,e
	ld (bc),a
	ld b,(hl)
	ld sp,042ffh
	ld b,a
	ld c,a
	ld bc,08547h
	ld (bc),a
	ld b,a
	inc sp
	ld bc,02c37h
	inc bc
	scf
	xor d
	ld bc,04737h
	ld b,e
	jr c,lb449h
	nop
	ld c,b
	ld c,l
	rst 38h
	inc bc
	ld b,a
lb3e5h:
	ld d,b
	add a,c
	inc bc
	ld c,b
	ld l,c
	add a,b
	ld bc,01828h
	inc bc
	jr z,$-122
	ld bc,08228h
	ld (bc),a
	ld h,056h
	nop
	ld (hl),033h
	ld (bc),a
	ld (hl),032h
	ld b,b
	ld b,(hl)
	ld a,(hl)
lb400h:
	inc bc
	ld b,(hl)
	ld c,d
	nop
	ld b,(hl)
	ld c,l
	rst 38h
	ld bc,lab35h
	add a,e
	ld bc,09325h
	inc bc
	ld h,089h
	nop
	ld (hl),0b2h
	add a,d
	nop
	ld (hl),032h
	ld (bc),a
	dec (hl)
	dec (hl)
	rst 38h
	nop
	dec (hl)
	or d
	add a,d
	ld b,b
	dec (hl)
	ccf
	ld bc,laf34h+1
	jp 02501h
	ld a,h
	rst 38h
	ld bc,0ae36h
	add a,e
	ld b,c
	ld h,079h
	nop
	ld (hl),0b2h
	add a,d
	ld b,b
	ld (hl),03dh
	rst 38h
	ld b,c
	ld d,(hl)
	xor d
	ld b,d
	ld d,(hl)
	ld (hl),e
	ld b,b
	ld d,(hl)
	ld c,a
	ld b,e
	ld d,(hl)
	xor e
	rst 38h
	nop
	ld d,a
lb449h:
	ld (05602h),a
	cpl
	ld bc,09346h
	inc bc
	ld b,a
	adc a,(hl)
	rst 38h
	inc bc
	rla
	xor d
	nop
	rla
	ld (01702h),a
	halt
	ld bc,lac17h
	rst 38h
	ld (bc),a
	ld c,c
	ld d,h
	ld bc,0ac49h
	inc bc
	ld c,c
	add a,b
	ld (bc),a
	ld c,c
	ld d,h
	nop
	ld c,c
	inc (hl)
lb470h:
	inc bc
	ld c,c
	xor h
	rst 38h
	ld b,c
	add hl,sp
	ld h,b
	ld b,b
	add hl,sp
	ld d,b
	rst 38h
	ld b,c
	add hl,sp
	add a,b
	ld b,b
	add hl,sp
	ld (hl),b
lb481h:
	rst 38h
	ld b,c
	add hl,sp
	and b
	ld b,b
	add hl,sp
	sub b
	rst 38h
	nop
	ld d,l
	ld d,b
	inc bc
	ld d,(hl)
	ld l,e
	ld bc,09156h
	add a,e
	ld b,c
	ld b,(hl)
	dec sp
	nop
	ld d,(hl)
	ld d,b
	ld (bc),a
	ld d,l
	dec d
	ld bc,03335h
	add a,e
	ld bc,08b35h
	add a,e
	rst 38h
lb4a5h:
	ld bc,lad36h
	ld (bc),a
	ld (hl),073h
	ld b,b
	ld b,(hl)
	ld h,a
	ld bc,lad36h
	inc bc
	ld (hl),0adh
	nop
	ld (hl),049h
	rst 38h
	inc bc
	ld b,a
	xor d
	add a,d
	ld b,b
	ld b,a
	ld d,b
	ld b,d
	ld b,(hl)
	ld a,e
	inc bc
	ld b,a
	xor d
	add a,b
	ld bc,0ae47h
	ld (bc),a
	ld b,a
	ld de,003ffh
	rla
	sub b
	nop
	daa
	cpl
	inc bc
	jr z,lb505h
	ld bc,09218h
	inc bc
	jr lb470h
	ld bc,la818h
	inc bc
	add hl,de
	ld d,b
	nop
	add hl,de
	ld (hl),b
	ld (bc),a
	add hl,de
	ld l,080h
	inc bc
	add hl,de
	ld l,a
	nop
	add hl,de
	ld e,a
	ld bc,07219h
	ld (bc),a
	jr lb481h
	nop
	jr z,$+50
	ld (bc),a
	daa
	ld l,001h
	rla
	adc a,(hl)
	rst 38h
	ld (bc),a
	jr z,$+50
	add a,c
	ld (bc),a
	daa
lb505h:
	sub b
	add a,c
	ld (bc),a
	daa
	jr nc,lb50ch
	daa
lb50ch:
	and b
	ld (bc),a
	daa
	dec sp
	add a,d
	ld bc,08d17h
	inc bc
	rla
	adc a,a
	add a,b
	inc bc
	jr lb4a5h
	add a,b
	nop
	jr $+115
	inc bc
	add hl,de
	ld l,a
	add a,b
	inc bc
	add hl,de
	xor h
	ld bc,la818h+1
	ld (bc),a
	add hl,de
	ld c,l
	nop
	add hl,de
	ld (hl),h
	ld (bc),a
	add hl,de
	jr nc,lb533h
lb533h:
	add hl,de
	ld h,b
	nop
	rla
	sub b
	ld (bc),a
	rla
	rla
	nop
	rla
	inc (hl)
	inc bc
	rla
	xor b
	ld bc,09817h
	ld (bc),a
	rla
	ld (hl),h
	ld bc,0b817h
	ld bc,06e19h
	ld (bc),a
	jr $-112
	nop
	jr z,lb587h
	add a,c
	rst 38h
	ld b,c
	jr lb5c2h
	ld (bc),a
	jr lb596h
	add a,c
	nop
	jr z,$+127
	inc bc
	jr z,$+55
	rst 38h
	inc bc
	ld d,a
	xor d
	nop
	ld d,a
	ld l,002h
	ld d,a
	ld d,001h
	ld d,a
	ld h,h
	inc bc
	ld d,a
	inc l
	add a,b
	inc bc
	ld e,b
	jr nz,lb577h
lb577h:
	ld e,b
	ld c,h
	inc bc
	ld e,b
	ld a,e
	add a,b
	ld (bc),a
	ld d,a
	or b
	nop
	ld d,a
	dec l
	ld (bc),a
	ld d,a
	ld d,001h
lb587h:
	ld d,a
	xor h
	rst 38h
	ld bc,03636h
	add a,d
	add a,e
	ld bc,02726h
	inc bc
	ld h,06ch
	nop
lb596h:
	ld (hl),078h
	add a,e
	nop
	ld b,(hl)
	ld (hl),082h
	ld bc,05926h
	ld (bc),a
	ld h,034h
	nop
	ld b,(hl)
	ld (hl),0ffh
	ld b,c
	daa
	ld d,e
	ld bc,lb027h
	ld b,e
lb5aeh:
	daa
	jr nc,lb5b3h
	daa
	dec d
lb5b3h:
	nop
	daa
	add hl,hl
	rst 38h
	ld b,d
	scf
	ld h,b
	ld b,e
lb5bbh:
	scf
	ld a,c
lb5bdh:
	rst 38h
	ld (bc),a
	daa
	ld (hl),h
	nop
lb5c2h:
	daa
	ld e,c
	add a,d
	nop
	daa
	ld sp,02703h
	xor l
	ld (bc),a
	daa
	ld (hl),h
	ld b,c
	daa
	adc a,(hl)
	inc bc
	daa
	or b
	rst 38h
	ld (bc),a
	ld b,a
	ld h,h
	add a,c
	ld (bc),a
	ld b,a
	jr lb620h
	ld b,a
	adc a,l
	rst 38h
	inc bc
	jr z,lb64eh
	nop
	jr z,lb646h
	add a,d
	ld bc,09328h
	inc bc
	jr z,$-95
	add a,b
	ld (bc),a
	jr z,lb667h
	ld bc,0ac28h
	ld (bc),a
	jr z,lb60ch
	rst 38h
	ld (bc),a
	jr z,lb670h
	ld b,c
	jr z,lb655h
	ld (bc),a
	jr z,$+24
	add a,c
	inc bc
	jr z,$+110
	add a,c
	nop
	jr z,$+51
	inc bc
	jr z,lb5bdh
lb60ch:
	rst 38h
	inc bc
	jr c,lb5bbh
	nop
	jr c,lb644h
	ld b,d
	jr c,lb66ah
	ld bc,0ab38h
	add a,d
	nop
	jr c,lb5aeh
	rst 38h
	ld (bc),a
	ld c,b
lb620h:
	ld (hl),c
	ld b,d
	ld c,b
	dec h
	inc bc
	ld c,b
lb626h:
	xor d
	rst 38h
	inc bc
	ld c,b
	ld c,d
	ld b,c
	ld c,b
	ld b,a
	inc bc
	ld c,b
	xor e
	add a,b
	add a,c
	ld (bc),a
	ld c,b
	ld d,(hl)
	add a,c
	nop
	ld c,b
	ld sp,04802h
	ld d,0ffh
	ld b,c
	add hl,hl
	ld l,b
	ld (bc),a
	add hl,hl
	sub b
lb644h:
	add a,c
	ld (bc),a
lb646h:
	add hl,hl
	ld (02900h),a
	cpl
	ld b,c
	add hl,hl
	ld l,b
lb64eh:
	inc bc
	add hl,hl
	xor (hl)
	nop
	add hl,hl
	inc sp
	rst 38h
lb655h:
	ld b,d
	ld d,a
	ld l,(hl)
	ld bc,lab55h+2
	add a,e
	ld (bc),a
	ld d,a
	dec sp
	ld b,b
	ld d,a
	jr c,lb666h
	ld d,a
	xor d
	rst 38h
lb666h:
	inc bc
lb667h:
	ld d,a
	dec (hl)
	add a,c
lb66ah:
	nop
	ld d,a
	inc l
	ld b,e
	ld d,a
	ld h,(hl)
lb670h:
	ld bc,laf57h
	add a,e
	ld (bc),a
	ld d,a
	scf
	nop
	ld d,a
	ld (hl),a
	ld (bc),a
	ld d,a
	rla
	rst 38h
	nop
	ld h,a
	sub b
	add a,d
	add a,e
	ld b,b
	ld h,a
	ld hl,06701h
	ld (hl),d
	add a,e
	add a,d
	ld b,c
	ld h,a
	and a
	rst 38h
lb68fh:
	ld bc,07367h
	add a,d
	ld b,c
	ld h,a
	adc a,(hl)
	inc bc
	ld h,a
	ld h,(hl)
	ld (bc),a
	ld h,a
	dec a
	ld bc,lb167h
	nop
	ld h,a
	jr nz,$+1
	nop
	ld d,05dh
	inc bc
	ld d,03eh
	add a,b
	inc bc
	ld d,071h
	ld b,c
	ld d,09ch
	ld (bc),a
	ld d,017h
	rst 38h
	inc bc
	rla
	ld c,a
	ld b,c
	rla
	ld (hl),h
	nop
	rla
	ld e,c
	add a,e
	ld (bc),a
	ld d,0a7h
	rst 38h
	ld b,c
	jr lb738h
	nop
	jr lb722h
	add a,e
	ld b,d
	rla
	ld (hl),a
	ld b,c
	rla
	ld a,b
	nop
	rla
	ld e,d
	inc bc
	jr lb707h
	rst 38h
	ld bc,0ae18h
	ld b,d
	jr lb747h
	nop
	jr lb667h
	ld bc,0ae18h
	ld b,d
	jr $+56
	inc bc
	jr lb68fh
	nop
	jr lb74ah
	add a,d
	rst 38h
	ld b,c
	jr lb751h
	nop
	jr $+94
	add a,e
	rst 38h
	ld (bc),a
	scf
	ld e,h
	ld b,b
	scf
	ld a,041h
	scf
	ld a,e
	ld b,e
	scf
	sbc a,b
	rst 38h
	inc bc
	scf
	ld d,l
	add a,b
	ld (bc),a
lb707h:
	scf
	inc hl
	add a,b
	rst 38h
	inc bc
	ld c,c
	ld d,(hl)
	add a,b
	ld b,e
	ld c,d
	add a,l
	ld b,d
	ld c,b
	dec e
	rst 38h
	ld bc,06c5ah
	add a,d
	ld bc,0914ah
	ld b,d
	ld c,d
	ld l,e
	inc bc
	ld c,d
lb722h:
	xor c
	nop
	ld e,d
	inc sp
	add a,d
	nop
	ld l,d
	add hl,sp
	rst 38h
	inc bc
	ld l,b
	ld (05801h),a
	ld d,(hl)
	inc bc
	ld e,b
	ld d,d
	ld bc,05348h
	add a,e
lb738h:
	ld (bc),a
	ld c,b
	rla
	nop
	ld l,b
	ld e,a
	rst 38h
	ld bc,02649h
	ld (bc),a
	ld c,c
	ld h,081h
	ld (bc),a
lb747h:
	ld c,b
	ld (hl),d
	ld b,b
lb74ah:
	ld e,b
	ld (hl),l
	inc bc
	ld e,c
	ld l,0ffh
	ld (bc),a
lb751h:
	ld e,c
	ld (hl),d
	add a,c
	nop
	ld l,c
	sub d
	add a,d
	inc bc
	ld l,d
	ld l,a
	add a,b
	ld b,c
	ld e,d
	ld (hl),e
	rst 38h
	ld (bc),a
	ld l,c
	sub h
	ld b,c
	ld e,c
	ld c,b
	inc bc
	ld e,d
	ld b,c
	ld b,c
	ld e,d
	ld (hl),e
	nop
	ld e,d
	ld d,b
	inc bc
	ld e,d
	ld c,(hl)
	nop
	ld l,d
	or h
	rst 38h
	ld bc,02859h
	ld (bc),a
	ld e,b
	ld (hl),d
lb77ch:
	add a,c
	ld (bc),a
	ld e,b
	ld d,b
	nop
	ld l,b
	inc l
lb783h:
	ld (bc),a
	ld l,b
	dec e
	inc bc
	ld l,b
	ld c,l
	ld bc,02758h
	inc bc
	ld e,c
	dec c
	nop
	ld l,c
	ld a,c
	rst 38h
	ld bc,06869h
	inc bc
	ld l,d
	ld l,000h
	ld l,d
	dec a
	add a,e
	ld bc,0686ah
	ld (bc),a
	ld l,c
	ld d,c
	nop
	ld l,c
	inc l
	add a,d
	rst 38h
	ld bc,06864h
	ld (bc),a
	ld h,h
	add hl,hl
	add a,c
	ld (bc),a
	ld h,h
	inc de
	nop
	ld h,h
	ld l,001h
	ld h,h
	ld l,b
	inc bc
	ld h,h
	adc a,a
	nop
	ld h,h
	jr nz,$+1
	inc bc
	ld h,h
	and e
	add a,b
	ld (bc),a
	ld h,h
	add hl,de
	rst 38h
	ld b,e
	rla
	and b
	ld b,d
	rla
	jr nz,$+1
	ld bc,07917h
	add a,b
	ld (bc),a
	rla
	add hl,de
	ld b,c
	rla
	and b
	nop
	rla
	ld a,c
	inc bc
	rla
	xor l
	nop
	rla
	ld d,b
	rst 38h
	inc bc
	ld c,c
	add a,b
	add a,c
	ld (bc),a
	ld c,c
	ld d,b
	add a,c
	rst 38h
	nop
	jr c,lb783h
	inc bc
	jr c,lb77ch
	nop
	ld c,b
	ld (hl),l
	ld b,d
	ld c,b
	inc (hl)
	ld bc,09538h
	inc bc
	jr c,lb861h
	ld b,c
	jr z,lb83ah
	rst 38h
	ld (bc),a
	ld c,b
	inc sp
	nop
	ld c,b
	ld d,c
	ld (bc),a
	ld b,(hl)
	rla
	ld bc,la826h
	inc bc
	daa
	xor d
	nop
	ld b,a
	xor a
	ld (bc),a
	ld b,(hl)
	ld d,a
	ld bc,04726h
	inc bc
	daa
	ld l,e
	nop
	scf
	xor a
	ld (bc),a
	ld (hl),093h
	nop
	ld (hl),030h
	inc bc
	scf
	ld a,(bc)
	ld bc,04737h
	inc bc
	scf
	ld l,d
	ld (bc),a
	scf
	dec d
	nop
	scf
	ld l,002h
	ld (hl),095h
	ld bc,0a336h
lb83ah:
	inc bc
	scf
	ld l,e
	ld bc,04727h
	ld (bc),a
	ld h,054h
	nop
	ld b,(hl)
	xor (hl)
	inc bc
	ld b,a
	xor h
	ld bc,la826h+1
	ld (bc),a
	ld h,015h
	nop
	ld b,(hl)
	ld c,(hl)
	inc bc
	ld c,b
	inc l
	ld bc,06348h
	inc bc
	ld c,b
	adc a,a
	rst 38h
	ld bc,04f47h
	ld (bc),a
	ld b,(hl)
lb861h:
	ld d,001h
	ld h,0adh
	inc bc
	daa
	xor d
	nop
	ld b,a
	or b
	ld (bc),a
	ld b,(hl)
	ld d,(hl)
	ld bc,05226h
	inc bc
	daa
	ld l,e
	nop
	scf
	or d
	ld (bc),a
	ld (hl),094h
	nop
	ld (hl),032h
	inc bc
	scf
	dec bc
	ld bc,05037h
	inc bc
	scf
	ld e,(hl)
	ld (bc),a
	scf
	dec d
	nop
	scf
	inc (hl)
	ld (bc),a
	ld (hl),096h
	ld bc,0ae36h
	inc bc
	scf
	ld l,e
	ld bc,05227h
	ld (bc),a
	ld h,055h
	nop
	ld b,(hl)
	xor a
	inc bc
	ld b,a
	xor h
	ld bc,lad27h
	ld (bc),a
	ld h,013h
	nop
	ld b,(hl)
	ld d,e
	inc bc
	ld b,a
	ld l,000h
	ld b,a
	inc l
	rst 38h
	ld (bc),a
	ld b,(hl)
	rla
	ld bc,lb026h
	inc bc
	daa
	xor h
	nop
	ld b,a
	or l
	ld (bc),a
	ld b,(hl)
	ld d,(hl)
	ld bc,04d26h
	inc bc
	daa
	ld l,e
	nop
	scf
	or a
	ld (bc),a
	ld (hl),096h
	nop
	ld (hl),03ch
	inc bc
	scf
	ld a,(bc)
	ld bc,05737h
	inc bc
	scf
	ld b,c
	ld (bc),a
	scf
	inc de
	nop
	scf
	inc a
	ld (bc),a
	ld (hl),096h
	ld bc,laf34h+2
	inc bc
	scf
	ld l,e
	ld bc,04827h
	ld (bc),a
	ld h,055h
	nop
	ld b,(hl)
	or l
	inc bc
	ld b,a
	xor e
	ld bc,0af27h
	ld (bc),a
	ld h,015h
	nop
	ld b,(hl)
	ld e,e
	inc bc
	ld b,(hl)
	ld b,b
	rst 38h
	inc bc
	rla
	xor l
	add a,b
	ld bc,0b017h
	ld (bc),a
	rla
	inc de
	nop
	rla
	ld a,c
	ld b,e
	rla
	ld d,b
	ld (bc),a
	rla
	inc de
	add a,b
	ld bc,0b017h
	inc bc
	rla
	xor a
	nop
	rla
	ld a,c
	ld b,d
	rla
	adc a,b
	rst 38h
	ld (bc),a
	scf
	inc d
	add a,b
	inc bc
	scf
	xor (hl)
	ld (bc),a
	scf
	ld (hl),b
	rst 38h
	ld bc,05447h
	add a,d
	ld b,e
	ld b,a
	adc a,h
	ld bc,laf47h
	add a,d
	ld bc,05337h
	add a,d
	nop
	ld b,a
	ld d,h
	ld (bc),a
	ld b,a
	ld d,e
	ld b,b
	ld d,a
	xor d
	rst 38h
	nop
	ld d,a
	ld c,a
	inc bc
	ld e,b
	ld d,h
	ld b,c
	ld e,b
	adc a,c
	ld (bc),a
	ld e,b
	sub a
	ld bc,scan_15
	ld (bc),a
	ld e,b
	ld l,000h
	ld e,b
	ld h,l
	ld (bc),a
	ld d,a
	add hl,de
	ld bc,08957h
	ld (bc),a
	ld d,a
	djnz $+1
	ld bc,0ac48h
	add a,b
	ld b,d
	ld b,a
	and d
	inc bc
	ld c,b
	ld l,h
	nop
	ld c,b
	ld e,e
	add a,d
	ld bc,08048h
	rst 38h
lb976h:
	sub l
lb977h:
	cp c
	xor b
	cp c
	or l
	cp c
	push bc
	cp c
	call z,0d3b9h
	cp c
	jp c,0e1b9h
	cp c
	ret pe
	cp c
	rst 28h
	cp c
	or 0b9h
	adc a,(hl)
	cp c
	ld (bc),a
	dec h
lb990h:
	ld l,c
	inc bc
	dec h
	and (hl)
	rst 38h
	ld bc,05527h
	ld (bc),a
	ld h,0abh
	nop
	ld (hl),04bh
	ld bc,05526h
	inc bc
	daa
	dec d
	nop
	daa
	inc l
	rst 38h
	ld (bc),a
	ld b,(hl)
	halt
	ld bc,laf46h
	nop
	ld b,(hl)
	ld l,(hl)
	inc bc
	ld b,a
	ld c,(hl)
	rst 38h
	ld (bc),a
	or l
	ld a,(hl)
	nop
	or l
	dec h
	inc bc
	or l
	and l
	ld bc,04db5h
	inc bc
	or (hl)
	ld e,l
	rst 38h
	ld bc,0acc7h
	nop
	rst 0
	add hl,hl
	rst 38h
	ld (bc),a
	cp c
	inc de
	inc bc
	cp c
	adc a,h
	rst 38h
	ld bc,05628h
	nop
	jr z,lba23h
	rst 38h
	ld (bc),a
	add hl,de
	ld a,h
	inc bc
	add hl,de
	and c
	rst 38h
	ld (bc),a
	jr c,lb9fdh
	inc bc
	jr c,lb990h
	rst 38h
	inc bc
	jr c,lb977h
	ld (bc),a
	scf
	djnz $+1
	ld (bc),a
	ld b,a
	djnz lb9f6h
	ld c,b
	xor h
	rst 38h
lb9f6h:
	inc bc
	ld c,b
	xor b
	ld (bc),a
	ld b,a
	djnz $+1
lb9fdh:
	scf
	cp d
	ld b,a
	cp d
	ld b,a
	cp d
	ccf
	cp d
	ccf
	cp d
	scf
	cp d
	ccf
	cp d
	scf
	cp d
	scf
	cp d
	scf
	cp d
	ld e,a
	cp d
	scf
	cp d
	nop
	nop
	nop
	nop
	nop
	nop
	ld d,a
	cp d
	ld e,e
	cp d
	ld l,a
	cp d
	ld d,e
	cp d
lba23h:
	ld (hl),e
	cp d
	ld l,e
	cp d
	ld l,e
	cp d
	ld l,c
	cp d
	ld c,a
	cp d
	ld c,a
	cp d
	dec (hl)
	cp e
	ld a,0bbh
	or d
	cp d
	or l
	cp d
	sub a
	cp d
	and h
	cp d
	or d
	cp d
	or l
	cp d
	dec (hl)
	cp e
	ld a,0bbh
	or d
	cp d
	or l
	cp d
	sub a
	cp d
	xor e
	cp d
	or d
	cp d
	or l
	cp d
	cp b
	cp d
	rla
	cp e
	cp b
	cp d
	cp e
	cp d
	pop bc
	cp d
	jp nc,0e4bah
	cp d
	jp p,0ffbah
	cp d
	ld a,(bc)
	cp e
	inc d
	cp e
	or l
	cp d
	cp (hl)
	cp d
	cp (hl)
	cp d
	cp b
	cp d
	rla
	cp e
	or d
	cp d
	or l
	cp d
	cp b
	cp d
	rla
	cp e
	cp b
	cp d
	rla
	cp e
	cp b
	cp d
	rla
	cp e
	inc d
	cp e
	or l
	cp d
	inc d
	cp e
	or l
	cp d
	inc d
	cp e
	or l
	cp d
	inc d
	cp e
	or l
	cp d
	inc d
	cp e
	or l
	cp d
	inc d
	cp e
	or l
	cp d
lba97h:
	add a,c
	inc bc
	inc bc
	rlca
	ld (bc),a
	dec bc
	inc b
	inc bc
	inc bc
	dec bc
	inc bc
	inc bc
	nop
lbaa4h:
	add a,c
	ld c,h
	inc bc
	ld c,d
	inc c
	ld c,h
	nop
	add a,c
	ld c,h
	inc bc
	ld c,(hl)
	inc c
	ld c,h
	nop
lbab2h:
	djnz lbab7h
	nop
lbab5h:
	djnz lbb03h
lbab7h:
	nop
	djnz lbac1h
	nop
	djnz lbb06h
	nop
	djnz lbacfh
	nop
lbac1h:
	inc bc
	dec c
	adc a,l
	inc bc
	dec bc
	inc bc
	rlca
	rlca
	dec bc
	add hl,bc
	inc c
	inc c
	dec bc
	dec c
lbacfh:
	dec c
	nop
	nop
	add a,e
	ld c,(hl)
	ld c,d
	ld c,d
	inc bc
	ld c,h
	ld (bc),a
	ld c,e
	add a,h
	ld c,h
	ld c,(hl)
	ld c,e
	ld c,e
	inc bc
	ld c,(hl)
	add a,c
	ld b,b
	nop
	dec b
	dec bc
	inc bc
	rlca
	ld (bc),a
	ld a,(bc)
	add a,(hl)
	inc bc
	dec bc
	dec bc
	ld a,(bc)
	dec bc
	nop
	nop
	ld b,04ch
	ld (bc),a
	ld c,d
	ld (bc),a
	ld b,a
	inc bc
	ld c,h
	add a,e
	ld c,l
	ld c,h
	ld b,b
	nop
	add a,c
	dec bc
	inc bc
	rlca
lbb03h:
	ld (bc),a
	dec bc
	ld (bc),a
lbb06h:
	rlca
	ex af,af'
	dec bc
	nop
	add a,c
	ld c,h
	inc bc
	ld c,d
	add a,d
	ld c,h
	ld b,a
	ld a,(bc)
	ld c,h
	nop
	djnz lbb21h
	nop
	djnz lbb61h
	nop
	add a,l
	rlca
	dec bc
	rlca
	rlca
	dec bc
	dec bc
lbb21h:
	rlca
	add a,(hl)
	ld c,b
	ld c,h
	ld c,e
	ld c,h
	ld c,h
	ld c,e
	ld a,(bc)
	ld c,b
	nop
	ld a,(bc)
	rlca
	ld b,003h
	ld a,(bc)
	ld c,b
	ld b,04ch
	nop
	ex af,af'
	rlca
	ld (bc),a
	inc bc
	inc bc
	dec bc
	inc bc
	inc bc
	nop
	inc b
	ld c,b
	add a,c
	ld c,d
	inc bc
	ld c,b
	ex af,af'
	ld c,h
	nop
	ex af,af'
	dec bc
	add a,e
	rlca
	dec bc
	rlca
	inc bc
	dec bc
	ld (bc),a
	inc bc
	inc b
	ld c,h
	add a,c
	ld c,(hl)
	inc b
	ld c,h
	add a,h
	ld b,a
	ld c,b
	ld b,a
	ld b,a
	inc bc
	ld c,h
	nop
	djnz lbb64h
lbb61h:
	djnz lbbafh
	nop
lbb64h:
	inc bc
	nop
	ld b,00bh
	ld (bc),a
	rlca
	add a,l
	dec bc
	rlca
	dec bc
	rlca
	rlca
	inc bc
	ld b,b
	inc bc
	ld c,h
	add a,c
	ld c,(hl)
	inc b
	ld c,h
	add a,l
	ld b,a
	ld c,h
	ld c,h
	ld c,b
	ld c,b
	nop
	adc a,b
	dec c
	dec bc
	dec bc
	dec c
	dec c
	dec bc
	inc bc
	dec bc
	inc bc
	dec c
	inc b
	dec bc
	adc a,d
	dec c
	ld c,(hl)
	ld c,h
	ld c,h
	ld c,e
	ld c,e
	ld c,h
	ld c,h
	ld c,(hl)
	ld c,e
	inc b
	ld c,(hl)
	add a,e
	ld c,h
	ld c,(hl)
	ld c,e
	nop
	ex af,af'
	dec c
	ex af,af'
	inc bc
	inc bc
	ld b,e
	ld b,04eh
	rlca
	ld c,h
	nop
lbba9h:
	pop de
	cp e
	pop de
	cp e
	push hl
	cp e
lbbafh:
	push hl
	cp e
	ld sp,hl
	cp e
	dec c
	cp h
	dec hl
	cp h
	dec hl
	cp h
	dec hl
	cp h
	dec hl
	cp h
	dec hl
	cp h
	ccf
	cp h
	ccf
	cp h
	ccf
	cp h
	ld d,e
	cp h
	ld d,e
	cp h
	ld d,e
	cp h
	ld d,e
	cp h
	ld d,e
	cp h
	ld d,e
	cp h
	ld a,c
	inc e
	inc b
	dec b
	ld b,b
	inc e
	inc b
	dec b
	nop
	inc bc
	add hl,hl
	add a,e
	inc bc
	ld b,03ah
	add a,e
	ld (bc),a
	ld b,001h
	ld (bc),a
	ld e,010h
	ld (bc),a
	add hl,bc
	ld e,0b0h
	ld (bc),a
	add hl,bc
	inc bc
	ld bc,la720h
	dec b
	add hl,bc
	or b
	and a
	dec b
	add hl,bc
	ld bc,05002h
	add a,a
	dec b
	ld b,018h
	add a,a
	dec b
	ld b,000h
	ld (bc),a
	or b
	dec de
	inc bc
	ex af,af'
	jr lbc24h
	inc b
	ex af,af'
	nop
	inc bc
	dec de
	sbc a,e
	inc b
	ld b,03bh
	sbc a,e
	inc bc
	ld b,001h
	inc bc
	ld (de),a
	dec de
	ld (bc),a
	ld b,079h
	dec de
	ld (bc),a
	ld b,001h
	inc bc
	sub b
	sbc a,e
	inc bc
lbc24h:
	ld b,070h
	sbc a,e
	ld (bc),a
	ld b,001h
	inc bc
	dec d
	ld a,(de)
	ld bc,07a07h
	ld a,(de)
	ld bc,00107h
	inc bc
	ld e,d
	xor c
	ld bc,01507h
	xor c
	ld bc,00007h
	ld (bc),a
	ld e,089h
	inc b
	ld b,01eh
	add hl,sp
	inc b
	rlca
	inc bc
	ld bc,0207eh
	inc b
	ex af,af'
	ld a,(hl)
	xor c
	inc b
	rlca
	ld (bc),a
	ld bc,05ecdh
	cp h
	ld a,(0e1f0h)
	or a
	ret z
	jp lbe09h
	ld a,(0e1f1h)
	call dispatch_a
	halt
	cp h
	cp e
	cp h
	jp nz,01fbch
	cp l
	ld (053bdh),a
	cp l
	ld a,d
	cp l
	add a,l
	cp l
	and a
	cp l
	ld a,0ffh
	ld (0e1f3h),a
	ld hl,0caf0h
	ld (hl),001h
	call screen_off
	call draw_7118_08
	call clear_sprites
	call clear_sat
	call 07072h
	call 084f4h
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
lbcb6h:
	ld hl,0e1f1h
	inc (hl)
	ret
	ld a,070h
	ld (0e1f3h),a
	jr lbcb6h
	ld hl,03024h
	ld bc,06010h
	push hl
	push bc
	call sub_bce2h
	pop bc
	pop hl
	call sub_bcffh
	ld hl,lbd14h
	ld de,03828h
	call list_blit
	ld hl,0e1f2h
	ld (hl),040h
	jr lbcb6h
sub_bce2h:
	ld de,030e0h
	ld a,(0ca42h)
	and 001h
lbceah:
	jp hmmm
sub_bcedh:
	ld de,03024h
	ld hl,030e0h
	ld bc,06010h
	ld a,(0ca42h)
	rlca
	rlca
	and 00ch
	jr lbceah
sub_bcffh:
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
	ld h,026h
	ld e,h
	and 026h
	ld (hl),c
	scf
	inc l
	ld c,(hl)
	ret po
	rst 38h
	ld hl,0e1f2h
	dec (hl)
	ret nz
	ld hl,0e1f2h
	ld (hl),0f0h
	call sub_bcedh
	call 06ab7h
	jp lbcb6h
	call sub_bd45h
	ld hl,0e1f2h
	dec (hl)
	ret nz
	ld b,000h
	call sub_bd4eh
	call 06abbh
	jp lbcb6h
sub_bd45h:
	ld a,(0ca03h)
	rra
	and 001h
	rrca
	rrca
	ld b,a
sub_bd4eh:
	ld c,012h
	jp WRTVDP
	ld hl,03024h
	ld bc,06010h
	push hl
	push bc
	call sub_bce2h
	pop bc
	pop hl
	call sub_bcffh
	ld hl,lbd74h
	ld de,04828h
	call list_blit
	ld hl,0e1f2h
	ld (hl),040h
	jp lbcb6h
lbd74h:
	ld (hl),026h
	inc (hl)
	ld e,h
	ret po
	rst 38h
	ld hl,0e1f2h
	dec (hl)
	ret nz
	call sub_bcedh
	jp lbcb6h
	call sub_bdfah
	ld hl,0e1f3h
	inc (hl)
	call sub_bd9bh
	ld a,(hl)
	cp 0b8h
	ret c
	ld hl,0e1f2h
	ld (hl),040h
	jp lbcb6h
sub_bd9bh:
	ld a,(0cb03h)
	sub 016h
	cp (hl)
	ret nc
	ld hl,0cb03h
	inc (hl)
	ret
	ld hl,0e1f2h
	dec (hl)
	ret nz
	xor a
	ld (0e1f0h),a
	ld a,0ffh
	ld (0e1f3h),a
	ld a,(0ca76h)
	cp 032h
	jr z,lbdd3h
	ld hl,0ca50h
	ld (hl),001h
	inc l
	ld (hl),008h
	ld a,05fh
	ld (0cb03h),a
	ld a,080h
	ld (0cb05h),a
	ld a,009h
	jp 08de3h
lbdd3h:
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
	call 08de3h
	ld hl,00c30h
	ld (0d418h),hl
	ld a,004h
	ld (0d41eh),a
	ret
sub_bdfah:
	ld a,(0ca03h)
	and 007h
	ret nz
	ld a,(0dfd2h)
	xor 001h
	ld (0dfd2h),a
	ret
lbe09h:
	call sub_be0eh
	jr lbe35h
sub_be0eh:
	ld hl,0dc40h
	ld a,(0e1f3h)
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
	jr z,lbe2dh
	ld a,008h
lbe2dh:
	add a,c
	ld c,a
	call put_edc
	jp put_edc
lbe35h:
	ld de,lba97h
	ld hl,0db00h
	call 08de8h
	ld de,lbaa4h
	ld hl,0db10h
	call 08de8h
	ld de,lbab2h
	ld hl,0db20h
	call 08de8h
	ld de,lbab5h
	ld hl,0db30h
	call 08de8h
	ld de,lba97h
	ld hl,0db40h
	call 08de8h
	ld de,lbaa4h
	ld hl,0db50h
	call 08de8h
	ld de,lbab2h
	ld hl,0db60h
	call 08de8h
	ld de,lbab5h
	ld hl,0db70h
	jp 08de8h
	jr nz,lbe8ch
	ex af,af'
	ld b,004h
	inc b
	inc bc
	inc bc
	ld (bc),a
	ld (bc),a
	ld (bc),a
	ld (bc),a
	ld bc,00101h
lbe8ch:
	ld bc,02033h
	ld d,010h
	dec c
	dec bc
	add hl,bc
	ex af,af'
	rlca
	ld b,006h
	dec b
	dec b
	inc b
	inc b
	inc b
	jr c,lbec9h
	jr nz,lbebah
	dec d
	ld de,00d0fh
	inc c
	ld a,(bc)
	add hl,bc
	add hl,bc
	ex af,af'
	rlca
	rlca
	ld b,03ah
	cpl
	daa
	jr nz,lbecdh
	rla
	inc d
	ld (de),a
	djnz $+16
	dec c
	inc c
	dec bc
lbebah:
	ld a,(bc)
	ld a,(bc)
	add hl,bc
	dec sp
	inc sp
	dec hl
	dec h
	jr nz,lbedfh
	add hl,de
	ld d,014h
	ld (de),a
	djnz lbed8h
lbec9h:
	ld c,00dh
	inc c
	dec bc
lbecdh:
	inc a
	dec (hl)
	ld l,029h
	inc h
	jr nz,lbef0h
	ld a,(de)
	rla
	dec d
	inc d
lbed8h:
	ld (de),a
	ld de,00f10h
	ld c,03dh
	scf
lbedfh:
	ld sp,0272ch
	inc hl
	jr nz,lbf02h
	ld a,(de)
	jr lbefeh
	dec d
	inc de
	ld (de),a
	ld de,03d10h
	jr c,lbf23h
lbef0h:
	ld l,02ah
	ld h,023h
	jr nz,lbf13h
	dec de
	add hl,de
	rla
	ld d,015h
	inc de
	ld (de),a
	dec a
lbefeh:
	add hl,sp
	inc (hl)
	jr nc,lbf2eh
lbf02h:
	jr z,lbf29h
	ld (01e20h),hl
	inc e
	ld a,(de)
	jr lbf22h
	dec d
	inc d
	ld a,039h
	dec (hl)
	ld sp,02a2eh
lbf13h:
	daa
	dec h
	ld (01e20h),hl
	inc e
	ld a,(de)
	add hl,de
	rla
	ld d,03eh
	ld a,(03336h)
	cpl
lbf22h:
	inc l
lbf23h:
	add hl,hl
	daa
	inc h
	ld (01e20h),hl
lbf29h:
	inc e
	dec de
	add hl,de
	jr $+64
lbf2eh:
	dec sp
	scf
	inc (hl)
	ld sp,02b2eh
	jr z,lbf5ch
	inc h
	ld (01e20h),hl
	dec e
	dec de
	ld a,(de)
	ld a,03bh
	jr c,lbf76h
	ld (02c2fh),a
	ld hl,(02528h)
	inc hl
	ld (01e20h),hl
	dec e
	inc e
	ld a,03bh
	jr c,$+56
	inc sp
	jr nc,lbf82h
	dec hl
	add hl,hl
	daa
	dec h
	inc hl
	ld hl,01e20h
lbf5ch:
	dec e
	ld a,03ch
	add hl,sp
	ld (hl),034h
	ld sp,02c2fh
	ld hl,(02628h)
	dec h
	inc hl
	ld hl,01e20h
	ccf
	inc a
	add hl,sp
	scf
	inc (hl)
	ld (02d30h),a
	dec hl
lbf76h:
	add hl,hl
	jr z,lbf9fh
	inc h
	inc hl
	ld hl,00020h
	ld b,00ch
	ld (de),a
	add hl,de
lbf82h:
	rra
	ld h,02ch
	ld (03e38h),a
	ld b,h
	ld c,d
	ld d,b
	ld d,(hl)
	ld e,h
	ld h,d
	ld l,b
	ld l,l
	ld (hl),e
	ld a,c
	ld a,(hl)
	add a,h
	adc a,c
	adc a,(hl)
	sub e
	sbc a,c
	sbc a,(hl)
	and d
	and a
	xor h
	or c
	or l
	cp c
lbf9fh:
	cp (hl)
	jp nz,0cac6h
	adc a,0d1h
	push de
	ret c
	call c,0e2dfh
	push hl
	rst 20h
	jp pe,0efedh
	pop af
	di
	push af
	rst 30h
	ret m
	jp m,0fcfbh
	defb 0fdh,0feh,0feh ;illegal sequence
	rst 38h
	rst 38h
	rst 38h
	nop
	ld bc,000f7h
	defb 0ddh,000h,0b5h ;illegal sequence
	nop
	add a,b
	nop
	ld b,d
	nop
	nop
	nop
	cp (hl)
	rst 38h
	add a,b
	rst 38h
	ld c,e
	rst 38h
	inc hl
	rst 38h
	add hl,bc
	rst 38h
	nop
	rst 38h
	add hl,bc
	rst 38h
	inc hl
	rst 38h
	ld c,e
	rst 38h
	add a,b
	rst 38h
	cp (hl)
	rst 38h
	nop
	nop
	ld b,d
	nop
	add a,b
	nop
	or l
	nop
	defb 0ddh,000h,0f7h ;illegal sequence
	nop
	nop
	ld bc,000f7h
	defb 0ddh,000h,0b5h ;illegal sequence
	nop
	add a,b
	nop
	ld b,d
	nop
	ret nz
	ld hl,0d8a4h
	jp lb3e5h
