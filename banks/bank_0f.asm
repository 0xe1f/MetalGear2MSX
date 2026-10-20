; Bank 0F at A000h. page_a000_0f maps this window.


; A000h. Clears the slots at D500h and walks the eight that remain.
walk_d5:
	call sub_a04ch
	jr la008h
; A005h. Calls the D580h walk and the D500h clear.
c_049:
	call sub_a049h
la008h:
	ld a,(0ca1ch)
	and a
	ret nz
	ld ix,0d500h
	ld b,008h
la013h:
	push bc
	ld a,(ix+000h)
	and a
	jr z,la035h
	ld a,(ix+001h)
	cp 002h
	jr z,la02eh
	ld a,(ix+005h)
	ld hl,0d580h
	call add_hl_a
	ld a,(hl)
	and a
	jr z,la035h
la02eh:
	call sub_a1f3h
	ld a,002h
	jr la03dh
; A035h. Stores A in byte 1 and calls the carry check.
st_01:
la035h:
	ld (ix+001h),a
	call sub_a12bh
	jr la040h
; A03Dh. Stores A in byte 1. BC is 10h.
st_01b:
la03dh:
	ld (ix+001h),a
la040h:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz la013h
	ret
; A049h. Walks D580h, then fills 80h bytes at D500h with 0.
clr_both:
sub_a049h:
	call sub_a1e2h
; A04Ch. Fills 80h bytes at D500h with 0.
clr_500:
sub_a04ch:
	ld hl,0d500h
	ld bc,0007fh
	call fill_byte
	ld a,(0ca76h)
	and a
	ld hl,lb1feh
	jr nz,la064h
	ld hl,lad0ch
	ld a,(0ca4ah)
la064h:
	call lookup_word
	ld ix,0d500h
la06bh:
	ld a,(hl)
	inc a
	ret z
	ld a,(0ca4bh)
	cp (hl)
	jp nz,la123h
	push hl
	inc hl
	push ix
	pop de
	ldi
	inc de
	ldi
	ldi
	ldi
	ldi
	call sub_a1a8h
	pop hl
	ld a,(0ca4ah)
	cp 008h
	jr nz,la0a1h
	ld a,(ix+005h)
	and a
	jr nz,la0a1h
	ld a,(0d7dah)
	and 001h
	jr nz,la0a1h
	ld (ix+001h),002h
la0a1h:
	ld a,(0ca76h)
	ld b,a
	cp 018h
	jr nz,la0b7h
	ld a,(ix+005h)
	cp 01ch
	jr nz,la0b7h
	ld a,(0d7dah)
	and 001h
	jr nz,la0cbh
la0b7h:
	ld a,(ix+000h)
	cp 00ch
	jr nz,la0cfh
	ld a,(0d7dah)
	and 001h
	jr nz,la0cbh
	ld a,(0d441h)
	and a
	jr z,la0cfh
la0cbh:
	ld (ix+004h),000h
la0cfh:
	ld a,b
	cp 029h
	jr nz,la0e5h
	ld a,(0ca4bh)
	cp 002h
	jr nz,la0e5h
	ld a,(0d4f2h)
	and a
	jr z,la0e5h
	ld (ix+000h),000h
la0e5h:
	ld a,(0ca4ah)
	cp 00eh
	jr z,la0f6h
	cp 013h
	jr z,la0feh
	cp 012h
	jr z,la10dh
	jr la11eh
; A0F6h. D885h other than FFh takes the other path.
nz_85:
la0f6h:
	ld a,(0d885h)
	inc a
	jr nz,la11eh
	jr la11ah
; A0FEh. D884h other than FFh takes the other path.
nz_84:
la0feh:
	ld a,(0d884h)
	inc a
	jr nz,la11eh
	ld a,(ix+005h)
	cp 002h
	jr nc,la11eh
	jr la11ah
; A10Dh. D889h other than FFh takes the other path.
nz_89:
la10dh:
	ld a,(0d889h)
	inc a
	jr nz,la11eh
	ld a,(ix+005h)
	cp 013h
	jr nz,la11eh
la11ah:
	ld (ix+004h),000h
la11eh:
	ld de,00010h
	add ix,de
la123h:
	ld a,006h
	call add_hl_a
	jp la06bh
; A12Bh. Calls the active_id check and returns on carry.
c_17b:
sub_a12bh:
	call sub_a17bh
	ret c
	ld a,(ix+000h)
	sub 003h
	cp 002h
	ret nc
	and a
	ld hl,la16dh
	jr z,la140h
	ld hl,la174h
la140h:
	ld e,(ix+002h)
	ld a,(ix+003h)
	and 0f8h
	ld d,a
	ld b,007h
la14bh:
	push hl
	push de
	push bc
	ld h,(hl)
	ld l,078h
	ld bc,00808h
	ld a,(0ca42h)
	xor 001h
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	call lmmm
	pop bc
	pop de
	pop hl
	inc hl
	ld a,e
	add a,008h
	ld e,a
	djnz la14bh
	ret
la16dh:
	adc a,b
	sbc a,b
	ret pe
	ret c
	xor b
	cp b
	ret z
la174h:
	add a,b
	sub b
	ret po
	ret nc
	and b
	or b
	ret nz
; A17Bh. active_id of 3 takes the other path.
id_03f:
sub_a17bh:
	ld a,(0cb21h)
	cp 003h
	jr z,la1a6h
	ld a,(0ca4bh)
	ld b,a
	ld a,(0ca4ah)
	sub 003h
	jr z,la19ch
	dec a
	jr nz,la1a6h
	ld a,b
	cp 00eh
	jr nz,la1a6h
	ld a,(0cacdh)
	and a
	ret z
	scf
	ret
; A19Ch. Returns when B is set.
nz_regb:
la19ch:
	ld a,b
	and a
la19eh:
	ret nz
	ld a,(0cac9h)
	and a
	ret z
	scf
	ret
; A1A6h. Clears carry and returns.
ret_nc:
la1a6h:
	or a
	ret
; A1A8h. Looks up a word from byte 0 into bytes 7 and 8.
word_08:
sub_a1a8h:
	ld a,(ix+000h)
	ld hl,la1b4h+2
la1aeh:
	call lookup_word
	ld (ix+007h),l
la1b4h:
	ld (ix+008h),h
	ret
	jr nz,$+26
la1bah:
	ex af,af'
	jr la1ddh
	ex af,af'
la1beh:
	jr nz,$+10
la1c0h:
	jr nz,la1f2h
la1c2h:
	ex af,af'
	jr nc,la1dfh
	jr la1cfh
	jr nz,la1e7h
	jr la1e7h
	jr nz,$+34
	jr la1efh
la1cfh:
	jr $+34
	jr la1dbh
	ld d,b
	ex af,af'
	jr z,la1dfh
	jr nz,$+34
	jr nz,la1ebh
la1dbh:
	jr nz,$+34
la1ddh:
	jr la1e7h
la1dfh:
	ld (hl),b
	ld e,019h
; A1E2h. Walks 80h bytes at D580h.
walk_80:
sub_a1e2h:
	ld hl,0d580h
	ld b,080h
la1e7h:
	ld a,(hl)
	and a
	jr z,la1efh
la1ebh:
	inc a
	jr z,la1efh
	dec (hl)
la1efh:
	inc hl
	djnz la1e7h
la1f2h:
	ret
; A1F3h. Dispatches byte 0, index base 1.
go_k0:
sub_a1f3h:
	ld a,(ix+000h)
	dec a
	call dispatch_a
	jr c,la19eh
	jr c,$-92
	ld l,d
	and d
	xor l
	and d
	jr c,la1a6h
	jr c,sub_a1a8h
	cp d
	and d
	jr c,$-92
	jr c,la1aeh
	jr c,$-92
	jr c,$-92
	jr c,la1b4h
	inc h
	and d
	and h
	and d
	jr c,la1bah
	jr c,$-92
	jr c,la1beh
	jr c,la1c0h
	jr c,la1c2h
	and h
	and d
	jr c,$-92
	ld hl,0ca42h
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call sub_a263h
	ex de,hl
	call 07d66h
	pop af
	pop hl
	ld (hl),a
	ret
; A238h. C is byte 7 and B is byte 8.
bc_78:
	ld c,(ix+007h)
	ld b,(ix+008h)
	call sub_a255h
la241h:
	call sub_a263h
	ld a,(ix+008h)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	ld a,(ix+007h)
	sub 008h
	jp la890h
; A255h. Loads bytes 2 and 3, then uses the other page.
both_pg:
sub_a255h:
	call sub_a263h
; A258h. D is vram_page with bit 0 flipped.
page_x:
sub_a258h:
	ld a,(0ca42h)
	xor 001h
	ld d,a
	ld a,0ffh
	jp hmmv
; A263h. L is byte 2 and H is byte 3.
xy_23:
sub_a263h:
	ld l,(ix+002h)
	ld h,(ix+003h)
	ret
; A26Ah. E is 1, then it draws from bytes 2 and 3.
e_01:
	ld e,001h
	call sub_a276h
	call sub_a263h
	xor a
	jp la6ebh
; A276h. C is 0Fh and D is 8. The position is bytes 2 and 3.
box_0f:
sub_a276h:
	call sub_a263h
	ld c,00fh
	ld d,008h
la27dh:
	push hl
	push de
	push bc
	ld a,d
	dec a
	ld de,la2a5h
	call add_de_a
	ld a,(de)
	ld b,a
	ld a,(0ca42h)
	xor 001h
	call line_y
	pop bc
	pop de
	pop hl
	ld a,h
	add a,e
	ld h,a
	ld a,d
	cp 007h
	jr nc,la2a1h
	inc l
	inc l
	inc l
	inc l
la2a1h:
	dec d
	jr nz,la27dh
	ret
; A2A5h. Steps H, then steps L.
inc_xy:
la2a5h:
	inc h
	jr z,$+46
	inc l
	inc l
	inc l
	jr z,la2d1h
	ld e,0ffh
	call sub_a276h
	call sub_a263h
	ld a,0ffh
	jp la6ebh
; A2BAh. Adds 3 to H after loading bytes 2 and 3.
h_plus3:
	call sub_a263h
	ld a,h
	add a,003h
	ld h,a
	ld bc,0110fh
	ld d,004h
	ld a,(0ca42h)
	xor 001h
la2cbh:
	call hline
	inc l
	dec h
	inc b
la2d1h:
	inc b
	dec d
	jr nz,la2cbh
	ld a,(ix+007h)
	sub 003h
	ld c,a
	ld b,(ix+008h)
	call sub_a263h
	ld a,l
	add a,003h
	ld l,a
	call sub_a258h
	jp la241h
; A2EBh. Fills 80h bytes at D580h with 0.
clr_580:
	ld hl,0d580h
	ld bc,0007fh
	call fill_byte
	ld a,(0ca4ah)
	cp 002h
	ld hl,0d584h
	ld de,0d581h
	jr z,la311h
	cp 003h
	ld de,0d5a5h
	jr z,la311h
	cp 005h
	ld hl,0d58eh
	ld de,0d59bh
	ret nz
la311h:
	ld a,0ffh
	ld (hl),a
	ld (de),a
	ret
; A316h. Returns when D4E9h is set.
nz_e9:
	ld a,(0d4e9h)
	and a
	ret nz
	ld a,(0ca41h)
	and a
	ret nz
	ld ix,0d500h
	ld bc,00800h
la327h:
	ld a,(ix+000h)
	and a
	jr z,la340h
	push bc
	push ix
	call sub_a368h
	pop ix
	pop bc
	ld a,(ix+001h)
	dec a
	jr z,la348h
	cp 003h
	jr z,la348h
la340h:
	ld de,00010h
	add ix,de
	djnz la327h
	ret
; A348h. Stores 1 at CAE7h.
set_e7:
la348h:
	ld a,001h
	ld (0cae7h),a
	push ix
	pop hl
	ld (0cae8h),hl
	ret
; A354h. IX is the word at CAE8h.
ix_e8:
	ld ix,(0cae8h)
	call sub_a368h
	ld a,(ix+001h)
	dec a
	ret z
	cp 003h
	ret z
	xor a
	ld (0cae7h),a
	ret
; A368h. Dispatches byte 0, index base 1.
go_k0b:
sub_a368h:
	ld a,(ix+000h)
	dec a
	call dispatch_a
	inc e
	and h
	and c
	and l
	ld d,c
	and (hl)
	inc e
	and a
	call nc,sub_bfa7h
	xor b
	jr nz,$-85
	cp a
	xor b
	inc e
	and h
	inc e
	and h
	inc e
	and h
	inc e
	and h
	call nz,082a3h
	and l
	and c
	and l
	and c
	and l
	call nc,0d4a7h
	and a
	inc e
	and h
	add a,d
	and l
	inc e
	and h
; A399h. Returns when CB4Bh is set.
nz_4bf:
sub_a399h:
	ld a,(discard_mode)
	and a
	ret nz
	ld a,(ix+004h)
	ld c,a
	and a
	jr nz,la3a7h
	scf
	ret
; A3A7h. Subtracts 11h from active_id and compares it with 0Ch.
id_11:
la3a7h:
	ld a,(0cb21h)
	sub 011h
	cp 00ch
	ret nc
	cp 003h
	jr c,la3bch
	sub 002h
	cp c
	jr nz,la3bah
	scf
	ret
; A3BAh. Clears carry and returns.
ret_ncb:
la3bah:
	or a
	ret
; A3BCh. Increments A and doubles it.
inc_ab:
la3bch:
	inc a
	ld b,a
	add a,a
	add a,b
	sub c
	cp 003h
	ret
; A3C4h. Dispatches byte 1.
go_st1:
	ld a,(ix+001h)
	call dispatch_a
	jp nc,00fa3h
	and h
	call p,sub_aba4h
	xor c
	call sub_a44bh
	ret nc
	ld a,(0ca4ah)
	ld b,01ah
	cp 004h
	jr z,la3e1h
	ld b,004h
la3e1h:
	ld a,(ix+005h)
	cp b
	jr nz,la406h
	ld a,(0cb21h)
	cp 010h
	ret nz
	ld a,(0ca4ah)
	cp 004h
	ld b,004h
	jr z,la3f8h
	ld b,000h
la3f8h:
	ld a,(0ca89h)
	cp b
	ret nz
	ld a,b
	and a
	jr nz,la406h
	ld hl,0d7ddh
	res 0,(hl)
la406h:
	ld a,(ix+005h)
	call sub_acdeh
	jp la887h
; A40Fh. Loads bytes 2 and 3 into DE and calls 07D66h.
to_d66:
	call sub_a263h
	ex de,hl
	call 07d66h
	call 06c33h
	jp la85fh
; A41Ch. Dispatches byte 1.
go_st1b:
	ld a,(ix+001h)
	call dispatch_a
	inc l
la423h:
	and h
	adc a,b
	and h
	jp sub_aba4h
	xor c
	add a,e
	and h
	call sub_a44bh
	ret nc
	ld (ix+00ah),014h
	call sub_a5c6h
	call sub_a263h
	ld c,(ix+007h)
	ld b,(ix+008h)
	ld de,0c8d8h
; A443h. Masks vram_page to 3 and jumps to 04767h.
page_03:
sub_a443h:
	ld a,(0ca42h)
	and 003h
	jp hmmm
; A44Bh. Byte 9 clear sets carry.
z_09:
sub_a44bh:
	ld a,(ix+009h)
	and a
	scf
	ret nz
	ld a,(0cb31h)
	and a
	ret nz
	call sub_a399h
	ret nc
	call sub_a514h
	ret nz
	call sub_a263h
	ld a,(ix+000h)
	cp 00ah
	ld b,00ah
	jr nz,la46ch
	ld b,00eh
la46ch:
	ld a,(0cb03h)
	sub l
	sub (ix+007h)
	cp b
	ret nc
	ld a,(ix+008h)
	sub 008h
	ld b,a
	ld a,(0cb05h)
	sub h
	sub 004h
	cp b
	ret
; A483h. Returns when C697h is set.
nz_97:
	ld a,(0c697h)
	and a
	ret nz
	ld a,(ix+006h)
	add a,a
	ld b,a
	cp (ix+008h)
	jp nc,la85fh
	inc (ix+006h)
	ld a,(ix+001h)
	cp 004h
	ld a,b
	jr nz,la4a2h
	sub 018h
	neg
la4a2h:
	ld b,a
	ret z
	call sub_a263h
	add a,h
	ld d,a
	ld e,l
	ld a,(ix+008h)
	sub b
	ret z
	ret c
	ld b,a
	ld c,(ix+007h)
	ld hl,0c6d8h
	ld a,(0ca42h)
	rrca
	rrca
	rrca
	rrca
	and 030h
	jp lmmm
; A4C3h. Byte 0 of 0Bh takes the other path.
cp_0bf:
	ld a,(ix+000h)
	cp 00bh
	jr z,la4d8h
	cp 00ch
	jr z,la4d8h
	cp 013h
	jr nz,la4f4h
	ld a,(0ca5fh)
	and a
	jr nz,la4f4h
la4d8h:
	dec (ix+00ah)
	jr nz,la4f4h
	ld (ix+006h),000h
	call sub_a537h
	ld (ix+001h),004h
	ld a,(ix+005h)
	ld hl,0d580h
	call add_hl_a
	ld (hl),000h
	ret
; A4F4h. Calls the dir step and returns when that is NZ.
nz_dir:
la4f4h:
	call sub_a514h
	ret nz
	call sub_a263h
	ld a,(ix+007h)
	sub 008h
	ld b,a
	ld a,(0cb03h)
	sub l
	sub b
	cp 00ah
	ret nc
	ld a,(0cb05h)
	sub h
	cp (ix+008h)
	ret nc
	jp la887h
; A514h. BC is 0101h. A is dir minus B.
bc_0101:
sub_a514h:
	ld bc,00101h
la517h:
	ld a,(0cb0eh)
	sub b
	ret nz
	ld a,(0ca08h)
	and c
	jr z,la524h
	xor a
	ret
; A524h. A is 1 and it returns.
a_one:
la524h:
	ld a,001h
	and a
	ret
; A528h. BC is 0202h.
bc_0202:
sub_a528h:
	ld bc,00202h
	jr la517h
; A52Dh. BC is 0304h.
bc_0304:
sub_a52dh:
	ld bc,00304h
	jr la517h
; A532h. BC is 0408h.
bc_0408:
la532h:
	ld bc,00408h
	jr la517h
; A537h. Calls 04229h. Byte 0 of 0Bh takes the other path.
c_229:
sub_a537h:
	call page_8000_1b
	ld a,(ix+000h)
	cp 00bh
	ld hl,092b9h
	jr z,la54eh
	cp 00ch
	ld hl,092c9h
	jr z,la54eh
	ld hl,la572h
la54eh:
	ld bc,00404h
	ld a,002h
	ld (0ca1bh),a
	ld de,0c0d8h
la559h:
	push de
	ld c,004h
la55ch:
	ld a,(hl)
	call 04a19h
	ld a,d
	add a,008h
	ld d,a
	inc hl
	dec c
	jr nz,la55ch
	pop de
	ld a,e
	add a,008h
	ld e,a
	djnz la559h
	jp after_123_a000_0f
la572h:
	ret c
	sbc a,a
	and b
	exx
	jp c,0dfdeh
	call c,0cfdah
	sub b
	call c,0addbh
	xor (hl)
	defb 0ddh,0ddh,07eh ;illegal sequence
	ld bc,04dcdh
	ld b,d
	sub b
	and l
	jr z,la532h
	dec (hl)
	and (hl)
	xor e
	xor c
	call sub_a528h
	ret nz
	call sub_a5e6h
	ret nc
	ld a,(ix+005h)
	call sub_acdeh
	jp la887h
; A5A1h. Dispatches byte 1.
go_st1c:
	ld a,(ix+001h)
	call dispatch_a
	xor a
	and l
	nop
	and (hl)
	dec (hl)
	and (hl)
	xor e
	xor c
	ld a,(ix+009h)
	and a
	jr nz,sub_a5c6h
	ld a,(0cb31h)
	and a
	ret nz
	call sub_a528h
	ret nz
	call sub_a399h
	ret nc
	call sub_a5e6h
	ret nc
; A5C6h. Byte 5 selects the routine at ACDEh.
c_cde:
sub_a5c6h:
	ld a,(ix+005h)
	call sub_acdeh
	xor a
	ld (ix+006h),a
	ld (ix+009h),a
	call sub_a5dch
	call la887h
	jp 06a4ch
; A5DCh. HL is C0D4h. BC is 402Ch.
hl_c0d4:
sub_a5dch:
	ld hl,0c0d4h
	ld bc,0402ch
	ld d,000h
	jr la624h
; A5E6h. Compares pos0 with L from bytes 2 and 3.
sub_pos:
sub_a5e6h:
	call sub_a263h
	ld a,(0cb03h)
	sub l
	neg
	cp 008h
	ret nc
	ld a,(ix+008h)
	sub 008h
	ld b,a
	ld a,(0cb05h)
	sub h
	sub 004h
	cp b
	ret
; A600h. Compares byte 6 with byte 8.
cp_68:
	ld a,(ix+006h)
	cp (ix+008h)
	jr nc,la628h
	inc (ix+006h)
	inc (ix+006h)
	call sub_a263h
	ld a,(ix+006h)
la614h:
	ld b,a
	ld c,(ix+007h)
	ld a,(0ca1ch)
	and a
	ld d,001h
	jr nz,la624h
	ld a,(0ca42h)
	ld d,a
la624h:
	xor a
	jp hmmv
; A628h. Rotates byte 8 right twice.
rr_08:
la628h:
	ld a,(ix+008h)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	xor a
	jp la86dh
; A635h. Calls the 0202h step and returns when that is NZ.
nz_22:
	call sub_a528h
	ret nz
	call sub_a263h
	ld a,(0cb03h)
	sub 002h
	sub l
	cp (ix+007h)
	ret nc
	ld a,(0cb05h)
	sub h
	cp (ix+008h)
	ret nc
	jp la887h
; A651h. Dispatches byte 1.
go_st1d:
	ld a,(ix+001h)
	call dispatch_a
	ld e,a
	and (hl)
	or c
	and (hl)
	ld (bc),a
	and a
	xor e
	xor c
	ld a,(ix+009h)
	and a
	jr nz,la687h
	ld a,(0cb31h)
	and a
	ret nz
	call sub_a52dh
	ret nz
	call sub_a399h
	ret nc
	call sub_a263h
	ld a,(0cb03h)
	sub l
	sub 020h
	cp 020h
	ret nc
	ld a,(0cb05h)
	sub h
	sub 00ch
	cp 008h
	ret nc
la687h:
	call sub_a5c6h
	ld b,006h
	ld de,0c8d8h
	call sub_a263h
	inc h
	ld a,(0ca42h)
	and 003h
	rrca
	rrca
la69ah:
	push af
	push bc
	push de
	push hl
	ld bc,00120h
	call lmmm
	pop hl
	pop de
	pop bc
	pop af
	inc d
	inc h
	inc l
	inc l
	inc l
	inc l
	djnz la69ah
	ret
; A6B1h. Doubles byte 6 into C.
dbl_06:
	ld a,(ix+006h)
	add a,a
	ld c,a
	cp 020h
	jr nc,la6e1h
	inc (ix+006h)
	call sub_a263h
	ld d,h
	inc d
	add a,l
	ld e,a
	ld hl,0c8d6h
	ld b,006h
la6c9h:
	push bc
	push de
	push hl
	ld b,001h
	ld a,020h
	sub c
	ld c,a
	call sub_a853h
	pop hl
	pop de
	pop bc
	inc h
	inc d
	inc e
	inc e
	inc e
	inc e
	djnz la6c9h
	ret
; A6E1h. Loads bytes 2 and 3 and adds A of 0.
z_add:
la6e1h:
	call sub_a263h
	xor a
	call la6ebh
	jp la887h
; A6EBh. Adds A to H.
add_hgt:
la6ebh:
	add a,h
	ld h,a
	ld a,l
	add a,020h
	ld l,a
	call map_addr
	ld b,003h
la6f6h:
	ld (hl),000h
	ld a,018h
	call add_hl_a
	djnz la6f6h
	jp la8a6h
; A702h. Calls the 0304h step and returns when that is NZ.
nz_34:
	call sub_a52dh
	ret nz
	call sub_a263h
	ld a,(0cb03h)
	sub l
	sub 020h
	cp 020h
	ret nc
	ld a,(0cb05h)
	sub h
	cp 00fh
	ret nc
	jp la887h
; A71Ch. Dispatches byte 1.
go_st1e:
	ld a,(ix+001h)
	call dispatch_a
	ld hl,(07ca7h)
	and a
	cp b
	and a
	xor e
	xor c
	ld a,(ix+009h)
	and a
	jr nz,la752h
	ld a,(0cb31h)
	and a
	ret nz
	call la532h
	ret nz
	call sub_a399h
	ret nc
	call sub_a263h
	ld a,(0cb03h)
	sub l
	sub 020h
	cp 020h
	ret nc
	ld a,(0cb05h)
	sub h
	add a,010h
	cp 008h
	ret nc
la752h:
	call sub_a5c6h
	call sub_a263h
	dec h
	ld a,(0ca42h)
	and 003h
	rrca
	rrca
	ld b,006h
	ld de,0c8d8h
la765h:
	push af
	push bc
	push de
	push hl
	ld bc,00120h
	call lmmm
	pop hl
	pop de
	pop bc
	pop af
	inc d
	dec h
	inc l
	inc l
	inc l
	inc l
	djnz la765h
	ret
; A77Ch. Doubles byte 6 into C.
dbl_06b:
	ld a,(ix+006h)
	add a,a
	ld c,a
	cp 020h
	jr nc,la7ach
	inc (ix+006h)
	call sub_a263h
	ld d,h
	dec d
	add a,l
	ld e,a
	ld hl,0c8d6h
	ld b,006h
la794h:
	push bc
	push de
	push hl
	ld b,001h
	ld a,020h
	sub c
	ld c,a
	call sub_a853h
	pop hl
	pop de
	pop bc
	inc h
	dec d
	inc e
	inc e
	inc e
	inc e
	djnz la794h
	ret
; A7ACh. Steps H down after loading bytes 2 and 3.
dec_hgt:
la7ach:
	call sub_a263h
	dec h
	ld a,0ffh
	call la6ebh
	jp la887h
; A7B8h. Calls the 0408h step and returns when that is NZ.
nz_48:
	call la532h
	ret nz
	call sub_a263h
	ld a,(0cb03h)
	sub l
	sub 020h
	cp 020h
	ret nc
	ld a,(0cb05h)
	sub h
	add a,00ch
	cp 008h
	ret nc
	jp la887h
; A7D4h. Dispatches byte 1.
go_st1f:
	ld a,(ix+001h)
	call dispatch_a
	jp po,007a7h
	xor b
	call p,sub_aba4h
	xor c
	call sub_a44bh
	ret nc
	call sub_a5c6h
la7e9h:
	call sub_a263h
	ld b,(ix+008h)
	srl b
	ld c,(ix+007h)
	push hl
	push bc
	ld de,0c8d8h
	call sub_a443h
	pop bc
	pop hl
	ld a,h
	add a,b
	ld h,a
	ld de,0e8d8h
	jp sub_a443h
; A807h. Shifts byte 8 right into C.
srl_08:
	ld a,(ix+008h)
	srl a
	ld c,a
	ld a,(ix+006h)
	add a,a
	ld b,a
	cp c
	jr nc,la85fh
	inc (ix+006h)
	ld h,0d8h
	ld l,(ix+007h)
	ld e,(ix+002h)
	ld a,0cah
la822h:
	ld (0d8e0h),hl
	ld (0d8e2h),a
	ld d,(ix+003h)
	push de
	push bc
	ld a,d
	add a,c
	add a,b
	ld d,a
	ld a,(0d8e2h)
	rra
	ld h,0e6h
	jr nc,la83ah
	inc h
la83ah:
	ld a,(0d8e1h)
	ld l,a
	call sub_a84ch
	pop bc
	pop de
	ld a,(0d8e1h)
	ld l,a
	ld a,(0d8e2h)
	add a,b
	ld h,a
; A84Ch. B becomes C minus B.
sub_cb:
sub_a84ch:
	ld a,c
	sub b
	ld b,a
	ld a,(0d8e0h)
	ld c,a
; A853h. Masks vram_page to 3 and shifts it left.
page_sh:
sub_a853h:
	ld a,(0ca42h)
	and 003h
	rlca
	rlca
	rlca
	rlca
	jp lmmm
; A85Fh. Rotates byte 8 right twice.
rr_08b:
la85fh:
	ld a,(ix+008h)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	ld a,(ix+007h)
	sub 004h
la86dh:
	call sub_a263h
	call la890h
	ld a,(ix+001h)
	cp 004h
	jr nz,la887h
	ld a,(ix+000h)
	cp 013h
	jr z,la88bh
	sub 00bh
	cp 002h
	jr c,la88bh
la887h:
	inc (ix+001h)
	ret
; A88Bh. Clears byte 1 and returns.
clr_st1:
la88bh:
	ld (ix+001h),000h
	ret
; A890h. L becomes L plus A, minus 8.
l_sub8:
la890h:
	add a,l
	sub 008h
	ld l,a
	call map_addr
	push hl
	push bc
	call sub_a8b0h
	pop bc
	pop hl
	ld a,018h
	call add_hl_a
	call sub_a8b0h
la8a6h:
	ld a,(ix+009h)
	and a
	ret z
	xor a
	ld (0cb3ch),a
	ret
; A8B0h. Byte 1 of 4 selects A of 80h.
cp_04f:
sub_a8b0h:
	ld a,(ix+001h)
	cp 004h
	ld a,080h
	jr z,la8bah
	xor a
la8bah:
	ld (hl),a
	inc hl
	djnz sub_a8b0h
	ret
; A8BFh. Dispatches byte 1, then calls 0FEA8h.
go_fea:
	ld a,(ix+001h)
	call dispatch_a
	call 0fea8h
	xor b
	dec (hl)
	and (hl)
	xor e
	xor c
	ld a,(ix+009h)
	and a
	jp nz,sub_a5c6h
	ld a,(0cb31h)
	and a
	ret nz
	call sub_a528h
	ret nz
	call sub_a399h
	ret nc
	call sub_a263h
	ld a,(0cb03h)
	sub l
	neg
	cp 008h
	ret nc
	ld a,(ix+008h)
	sub 010h
	ld b,a
	ld a,(0cb05h)
	sub h
	sub 008h
	cp b
	ret nc
	jp sub_a5c6h
; A8FEh. Shifts byte 8 right into B.
srl_b8:
	ld b,(ix+008h)
	srl b
	ld a,(ix+006h)
	cp b
	jp nc,la628h
	inc (ix+006h)
	inc (ix+006h)
	ld a,b
	sub (ix+006h)
	call sub_a263h
	add a,h
	ld h,a
	ld a,(ix+006h)
	add a,a
	jp la614h
; A920h. Dispatches byte 1. L is A9h.
go_a9:
	ld a,(ix+001h)
	call dispatch_a
	ld l,0a9h
	jr c,$-85
	call p,sub_aba4h
	xor c
	call sub_a44bh
	ret nc
	call sub_a5c6h
	jp la7e9h
; A938h. Shifts byte 8 right into C.
srl_c8:
	ld a,(ix+008h)
	srl a
	ld c,a
	ld a,(ix+006h)
	ld b,a
	cp c
	jp nc,la85fh
	inc (ix+006h)
	push bc
	call sub_a961h
	pop bc
	ld a,(ix+002h)
	add a,003h
	ld e,a
	ld a,(ix+007h)
	sub 003h
	ld l,a
	ld h,0dbh
	ld a,0c9h
	jp la822h
; A961h. Saves BC and bytes 2 and 3.
sav_xy:
sub_a961h:
	push bc
	call sub_a263h
	push hl
	ld e,l
	ld a,h
	add a,003h
	ld d,a
	ld a,0cch
	add a,b
	ld h,a
	ld l,0d8h
	ld b,008h
	ld c,003h
la975h:
	call sub_a99ah
	inc b
	dec h
	inc l
	dec d
	inc e
	dec c
	jr nz,la975h
	pop hl
	pop bc
	ld e,l
	ld a,h
	add a,c
	add a,b
	ld d,a
	ld hl,0e7d8h
	ld a,008h
	sub b
	ld b,a
	ld c,003h
la990h:
	call sub_a99ah
	inc b
	inc l
	inc e
	dec c
	jr nz,la990h
	ret
; A99Ah. Returns when B is 0.
z_breg:
sub_a99ah:
	ld a,b
	and a
	ret z
	rla
	ret c
	push hl
	push de
	push bc
	ld c,001h
	call sub_a853h
	pop bc
	pop de
	pop hl
	ret
; A9ABh. Clears D444h.
clr_444:
	xor a
	ld (0d444h),a
	inc a
	ld (0d4f1h),a
	call 0a9dch
	ld a,(0ca4ah)
	ld hl,lb4b5h
	call lookup_word
	ex de,hl
	ld l,(ix+005h)
	ld h,000h
	ld c,l
	ld b,h
	add hl,hl
	add hl,bc
	add hl,de
	ld a,(hl)
	rlca
	rlca
	and 003h
	inc hl
	ex de,hl
	call dispatch_a
	cpd
	ld c,a
	xor e
	ld e,(hl)
	xor h
	call 021ach
	nop
	call c,00f01h
	nop
	ld a,0e0h
	call fill_with
	call 067efh
	jp 067cdh
; A9EDh. Calls the stream reader and saves AF and BC.
c_af6:
	call sub_aaf6h
	push af
	push bc
	ld a,(hl)
	and 03fh
	ld hl,0ca4ah
	cp (hl)
	jr z,laa08h
	push bc
	call 08d5bh
	pop bc
	call sub_abb9h
	call 05afeh
	jr laa0bh
; AA08h. Calls the pager check, then 07BAAh and 08D4Bh.
c_bb9:
laa08h:
	call sub_abb9h
laa0bh:
	call 07baah
	call 08d4bh
	pop bc
	pop af
	call sub_aaa2h
	call 08d37h
	ld a,(0ca4ah)
	cp 00ch
	jr z,laa6ch
	cp 00dh
	jr z,laa7ch
	cp 004h
	jr nz,laa5ch
	ld a,(0ca4bh)
	cp 009h
	jr z,laa5fh
	ld bc,00000h
	cp 011h
	jr z,laa4dh
	cp 006h
	jr z,laa85h
	ld bc,00001h
	cp 016h
	jr z,laa4dh
	ld bc,00100h
	cp 007h
	jr nz,laa5ch
	call sub_aa8ch
	jr nz,laa5ch
laa4dh:
	ld a,b
	ld (0d4e4h),a
	ld a,c
	ld (0d4e2h),a
	ld a,(0ca5fh)
	and a
	call z,07a43h
laa5ch:
	jp screen_on
; AA5Fh. Returns when phase is 0.
z_phase:
laa5fh:
	ld a,(0ca5fh)
	and a
	ret z
	call 059efh
	call 07ba1h
	jr laa5ch
; AA6Ch. screen_id of 6 joins the phase check.
scr_06f:
laa6ch:
	ld a,(0ca4bh)
	cp 006h
	jr z,laa5fh
	cp 003h
	jr nz,laa5ch
	call 06b99h
	jr laa5ch
; AA7Ch. screen_id other than 2 takes the other path.
scr_02f:
laa7ch:
	ld a,(0ca4bh)
	cp 002h
	jr nz,laa5ch
	jr laa5fh
; AA85h. Calls the D694h check and leaves when that is NZ.
nz_8c:
laa85h:
	call sub_aa8ch
	jr nz,laa5ch
	jr laa4dh
; AA8Ch. Returns when D694h is set.
nz_94:
sub_aa8ch:
	ld a,(0d694h)
	and a
	ret nz
	ld a,(0d67ch)
	and a
	ret nz
	ld a,(0d7d4h)
	and 010h
	jr z,laa9fh
	xor a
	ret
; AA9Fh. Sets bit 0 of A and returns.
or_bit0:
laa9fh:
	or 001h
	ret
; AAA2h. B becomes A. D881h of FFh takes the other path.
b_froma:
sub_aaa2h:
	ld b,a
	ld a,(0d881h)
	inc a
	ret z
	ld a,(0ca4ah)
	cp 012h
	ret nz
	ld a,b
	cp 005h
	jr z,laadfh
	cp 006h
	ret nz
	call screen_off
	ld hl,0ca1ch
	ld a,(hl)
	ld (0ca1dh),a
	xor a
	ld (0d8a4h),a
	ld (hl),a
	call 06077h
	ld a,001h
	call 06077h
	call 08d56h
	call 08d6dh
	ld bc,00600h
	call WRTVDP
	ld bc,00017h
	jp WRTVDP
; AADFh. Stores 1 at D8A4h and at vram_page.
set_a4f:
laadfh:
	ld a,001h
	ld (0d8a4h),a
	ld (0ca42h),a
	ld a,(0ca1dh)
	ld (0ca1ch),a
	ld bc,01600h
	call WRTVDP
	jp screen_off
; AAF6h. Swaps DE with HL and reads the byte there.
ex_dehl:
sub_aaf6h:
	ex de,hl
	push hl
	ld a,(hl)
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld (0ca50h),a
	ld a,(hl)
	and 00fh
	ld (0ca51h),a
	inc hl
	ld a,(hl)
	ld (0d44ah),a
	push af
	call sub_acdeh
	pop bc
	pop hl
	dec hl
	ld a,001h
	ld (0d8ceh),a
	ld (0cb14h),a
	ld d,(ix+000h)
	ld (ix+000h),000h
	ld a,(0cb00h)
	cp 002h
	jr z,lab2eh
	cp 00bh
	ld a,d
	ret nz
lab2eh:
	ld a,(0cb35h)
	ld (0cb00h),a
	ld (0cb01h),a
	xor a
	ld (0cb28h),a
	ld (0cb0ah),a
	ld (0cb16h),a
	ld (0cb31h),a
	inc a
	ld (0cb14h),a
	ld a,020h
	ld (0cb29h),a
	ld a,d
	ret
; AB4Fh. Calls the stream reader and masks the byte to 3Fh.
mask_3f:
	call sub_aaf6h
	ld a,(hl)
	and 03fh
	ld (0ca76h),a
	push de
	push bc
	call 07baah
	call 08d4bh
	call 08d50h
	call 08d46h
	xor a
	ld (0d44ch),a
	ld (0d44dh),a
	ld (0d44eh),a
	ld (0e070h),a
	ld (0e078h),a
	pop bc
	call sub_abb9h
	pop de
	call 0ac3bh
	call call_69e0
	call 08d2ah
	call 08d41h
	call call_67e1
	ld a,(0ca76h)
	cp 002h
	jr z,sub_aba4h
	cp 026h
	jr z,labb0h
	cp 031h
	jr z,lab9ch
	cp 039h
	ret nz
lab9ch:
	ld a,001h
	ld (0d4e2h),a
	jp 08d60h
; ABA4h. HL is 012Ch. It is stored at CAF7h, then A is 1.
hl_12c:
sub_aba4h:
	ld hl,0012ch
	ld (0caf7h),hl
	ld a,001h
	ld (0caf6h),a
	ret
; ABB0h. Returns unless cell1 is 7, then jumps to 06AEAh.
cell_7:
labb0h:
	ld a,(0ca51h)
	cp 007h
	ret nz
	jp 06aeah
; ABB9h. Pager 12h with cell 2,8 stores pos0 60h and pos1 70h.
pg_12:
sub_abb9h:
	ld a,(0ca4ah)
	ld c,a
	cp 012h
	jr nz,labd9h
	ld hl,(0ca50h)
	ld a,l
	cp 002h
	jr nz,labd9h
	ld a,h
	cp 008h
	jr nz,labd9h
	ld a,060h
	ld (0cb03h),a
	ld a,070h
	ld (0cb05h),a
	ret
; ABD9h. gfx_id of 0 uses the list at AD0Ch. Any other value uses B1FEh.
pick_list:
labd9h:
	ld a,(0ca76h)
	and a
	ld hl,lb1feh
	jr nz,labe6h
	ld a,c
	ld hl,lad0ch
labe6h:
	call lookup_word
	ld a,005h
	call add_hl_a
labeeh:
	ld a,(hl)
	cp b
	jr z,labf9h
	ld a,006h
	call add_hl_a
	jr labeeh
; ABF9h. Adds the looked-up pair to pos0 and pos1.
add_pos:
labf9h:
	dec hl
	dec hl
	ld e,(hl)
	dec hl
	ld d,(hl)
	dec hl
	ld a,(hl)
	ld hl,0ac0fh
	call lookup_word
	ld a,h
	add a,d
	ld (0cb03h),a
	ld a,l
	add a,e
	ld (0cb05h),a
	ret
	inc c
	inc h
	inc c
	nop
	inc c
	inc l
	call p,0182ch
	inc h
	jr lac1dh
lac1dh:
	inc c
	jr nz,$+18
	nop
	inc c
	ld (02410h),hl
	inc c
	inc h
	inc c
	inc h
	inc c
	inc h
	jr z,lac2dh
lac2dh:
	inc d
	nop
	djnz lac31h
lac31h:
	djnz $+34
	djnz lac45h
	inc c
	inc h
	jr c,lac39h
lac39h:
	dec c
	ld (05f3ah),hl
	jp z,0c8a7h
	ld a,(0ca76h)
	cp 002h
lac45h:
	jp z,07ba1h
	cp 029h
	jp z,07ba1h
	cp 02dh
	jp z,07ba1h
	cp 031h
	jp z,07ba1h
	ld a,d
	cp 00ch
	ret nz
	jp 07ba1h
; AC5Eh. The stream byte's low 6 bits become the pager.
mask_pg:
	call sub_aaf6h
	ld a,(hl)
	and 03fh
	ld (0ca4ah),a
	ld a,(0ca76h)
	push af
	push bc
	call 08d3ch
	xor a
	ld (0ca76h),a
	call 07baah
	call 08d4bh
	pop bc
	call sub_abb9h
	ld hl,0d300h
	ld bc,000ffh
	call fill_byte
	ld a,(0d820h)
	cp 008h
	jr nz,lac97h
	ld a,080h
	ld (0d823h),a
	ld a,078h
	ld (0d825h),a
lac97h:
	call 08d37h
	call call_67e1
	ld c,004h
	call 08d65h
	pop af
	cp 002h
	jr z,lacb9h
	cp 031h
	jr z,lacb2h
	cp 039h
	ret nz
	xor a
	ld (0d43bh),a
lacb2h:
	xor a
	ld (0d4e2h),a
	jp 07a43h
; ACB9h. CAF6h minus 2. Zero jumps to 06BE0h.
dn_f6:
lacb9h:
	ld a,(0caf6h)
	dec a
	dec a
	jp z,06be0h
	dec a
	ret nz
	xor a
	ld (0c690h),a
	ld (0d443h),a
	jp 08d60h
; ACCDh. Calls the stream reader, then the pager check, and jumps to 08D41h.
to_d41:
	call sub_aaf6h
	push bc
	call 07baah
	call 08d4bh
	pop bc
	call sub_abb9h
	jp 08d41h
; ACDEh. Bit 7 of A returns carry. Otherwise the pager selects a D580h byte.
bit7_a:
sub_acdeh:
	ld b,a
	rla
	ret c
	ld a,(0ca4ah)
	ld hl,lb153h
	call lookup_word
	ld a,b
	ld de,0d580h
	call add_de_a
lacf1h:
	ld a,(hl)
	cp 0ffh
	jr z,lad08h
	and 07fh
	cp b
	jr z,lacfeh
	inc hl
	jr lacf1h
; ACFEh. Bit 7 of the matched byte stores FFh. A clear bit stores 4.
bit7_hl:
lacfeh:
	ld a,(hl)
	rla
	ld a,0ffh
	jr c,lad06h
	ld a,004h
lad06h:
	ld (de),a
	ret
; AD08h. Stores 1 through DE.
st_one:
lad08h:
	ld a,001h
	ld (de),a
	ret
lad0ch:
	inc (hl)
	xor l
	dec sp
	xor l
	adc a,d
	xor l
	sbc a,l
	xor l
	adc a,b
	xor (hl)
	dec hl
	xor a
	sub d
	xor a
	rst 8
	xor a
	jp po,0fbafh
	xor a
	ld (bc),a
	or b
	ld d,a
	or b
	ld l,d
	or b
	add a,e
	or b
	and d
	or b
	adc a,c
	xor l
	adc a,c
	xor l
	adc a,c
	xor l
	xor a
	or b
	inc (hl)
	or c
	ex af,af'
	ld a,(bc)
	ld a,(de)
	ld d,b
	ld bc,0ff00h
	ld bc,0b810h
	ld d,b
	ld bc,00300h
	dec b
	djnz lad6dh
	ld b,001h
	inc b
	inc bc
	ld l,b
	jr nz,lad4fh
	ld (bc),a
	ld b,007h
lad4fh:
	ld b,(hl)
	ld b,h
	nop
	inc bc
	ex af,af'
	ld b,0b8h
	jr z,$+8
	inc b
	dec c
	rlca
	ld b,(hl)
	inc (hl)
	ld b,005h
	ld c,007h
	ld b,064h
	inc bc
	ld b,00fh
lad66h:
	rlca
	ld b,064h
	ld (bc),a
	rlca
	djnz lad74h
lad6dh:
	ld b,054h
	inc bc
	ex af,af'
	ld (de),a
	ld (bc),a
	cp b
lad74h:
	ld h,h
	inc bc
	add hl,bc
	inc de
	ld (bc),a
	cp b
	ld h,h
	ld (bc),a
	ld a,(bc)
	inc d
	ld (bc),a
	and b
	ld d,h
	inc bc
	dec bc
	ld d,007h
	ld b,064h
	inc b
	inc c
	rst 38h
	inc bc
	inc bc
	ld l,b
	ld b,b
	ld (bc),a
	nop
	dec b
	inc b
	jr nz,lae13h
	ld bc,00801h
	inc b
	add a,b
	ld a,a
	ld bc,0ff02h
	nop
	inc b
	ld a,b
	cp a
	ld (bc),a
	nop
	nop
	inc b
	jr z,lad66h
	ld bc,00101h
	inc bc
	ld a,b
	nop
	ld (bc),a
	ld (bc),a
	ld bc,02803h
	nop
	ld bc,00303h
	ld bc,05420h
	ld bc,00404h
	ld bc,05420h
	inc bc
	dec b
	dec b
	ld bc,04400h
	ld bc,00606h
	inc b
	ld c,b
	cp a
	ld bc,00607h
	ld bc,04400h
	ld (bc),a
	ex af,af'
	rlca
	inc bc
	ld c,b
	nop
	ld bc,00709h
	ld bc,02420h
	inc b
	ld a,(bc)
	rlca
	ld bc,08420h
	inc b
	dec bc
	ex af,af'
	ld bc,05480h
	inc b
	inc c
	add hl,bc
	ld bc,05480h
	inc b
	dec c
	add hl,bc
	inc b
	ld h,b
	cp a
	inc b
	ld c,009h
	ld bc,02400h
	ld (bc),a
	rrca
	add hl,bc
	ld bc,08400h
	inc b
	djnz lae0eh
	ld (bc),a
	cp b
	ld b,h
	ld bc,00a11h
	inc bc
	ld c,b
	nop
	inc b
lae0eh:
	ld (de),a
	ld a,(bc)
	ld bc,08400h
lae13h:
	ld bc,00b13h
	ld (bc),a
	cp b
	ld b,h
	ld (bc),a
	inc d
	dec bc
	ld bc,08440h
	ld bc,00c15h
	ld (bc),a
	cp b
	add a,h
	inc b
	ld d,00dh
	ld (bc),a
	cp b
	inc h
	ld (bc),a
	rla
	dec c
	ld (bc),a
	cp b
	add a,h
	inc b
	jr lae41h
	ld bc,02400h
	ld bc,00d19h
	ld bc,08400h
	ld bc,00e1ah
	ld (bc),a
lae41h:
	cp b
	add a,h
	ld bc,00e1bh
	ld bc,02400h
	ld (bc),a
	inc e
	ld de,0b802h
	inc h
	ld bc,0111dh
	ld (bc),a
	cp b
	add a,h
	ld bc,0111eh
	inc b
	ld c,b
	cp a
	inc bc
	rra
	ld (de),a
	ld (bc),a
	cp b
	inc h
	ld (bc),a
	jr nz,lae76h
	inc bc
	ld c,b
	nop
	inc bc
	ld hl,00412h
	ld c,b
	cp a
	ld bc,01322h
	inc bc
	ld c,b
	nop
	ld bc,01423h
lae76h:
	inc b
	ld d,b
	sbc a,a
	ld (bc),a
	inc h
	inc c
	ld bc,06400h
	ld bc,0102eh
	ld (bc),a
	cp b
	ld h,h
	ld bc,0ff2fh
	nop
	ld bc,02400h
	inc bc
	nop
	nop
	inc b
	ld h,b
	cp a
	inc bc
	ld bc,00301h
	ld h,b
	nop
	inc bc
	ld (bc),a
	inc b
	dec bc
	ld b,b
	inc h
	nop
	inc bc
	inc b
	inc c
	ld b,b
	ld h,h
	rst 38h
	inc b
	dec b
	ld (bc),a
	cp b
	inc h
	inc bc
	dec b
	dec b
	ld bc,05420h
	inc b
	ld b,006h
	inc b
	jr z,$-63
	inc b
	rlca
	rlca
	inc bc
	jr z,laebch
laebch:
	inc b
	ex af,af'
	ex af,af'
	inc b
	ld c,b
	sbc a,a
	ld bc,00909h
	inc de
	nop
	sub h
	ld bc,00a0ah
	inc b
	ld l,b
	ccf
	ld bc,00a0bh
	inc bc
	ld l,b
	add a,b
	ld bc,00b0ch
	inc b
	ld c,b
	cp a
	inc b
	dec c
	inc c
	inc bc
	ld c,b
	nop
	inc b
	ld c,00dh
	inc b
	ld l,b
	cp a
	inc bc
	rrca
	ld c,003h
	ld l,b
	nop
	inc bc
	djnz laefdh
	ld (bc),a
	cp b
	sub h
	ld bc,00f11h
	inc b
	ld l,b
	ccf
	ld (bc),a
	ld (de),a
	ld de,08001h
laefdh:
	inc h
	dec b
	inc de
	ld de,00001h
	add a,h
	ld b,014h
	inc de
	ld bc,06440h
	ld b,015h
	inc d
	ld bc,09480h
	ld b,016h
	ld d,002h
	cp b
	add a,h
	ld b,017h
	ld d,00dh
	add a,b
	jr z,laf1dh
laf1dh:
	jr laf35h
	dec c
	ld b,b
	jr z,laf23h
laf23h:
	add hl,de
	ld d,00dh
	ld b,b
	adc a,b
	nop
	ld a,(de)
	rst 38h
	nop
	inc bc
	ld c,b
	jr nz,laf34h
	nop
	nop
	inc b
	ld c,b
laf34h:
	cp a
laf35h:
	dec b
	ld bc,00901h
	add a,d
	inc (hl)
	ld bc,00102h
	inc bc
	ld c,b
	nop
	dec b
	inc bc
	ld bc,06209h
	sub h
	inc b
	inc b
	ld bc,00209h
	ld d,h
	ld (bc),a
	dec b
	ld (bc),a
	add hl,bc
	add a,d
	inc (hl)
	ld (bc),a
	ld b,002h
	add hl,bc
	ld (bc),a
	sub h
	inc b
	rlca
	inc bc
	inc b
	ld h,b
	ccf
	dec b
	ex af,af'
	inc b
	ld (bc),a
	cp b
	ld d,h
	ld (bc),a
	add hl,bc
	dec b
	add hl,bc
	ld h,d
	ld (hl),h
	inc bc
	ld a,(bc)
	dec b
	add hl,bc
	ld (bc),a
	inc (hl)
	dec b
	dec bc
	ld b,003h
	ld b,b
	jr nz,laf7dh
	inc c
	ld b,003h
	jr z,laf1dh
laf7dh:
	ld b,00dh
	rlca
	add hl,bc
	add a,d
	djnz $+3
	ld c,007h
	ld (bc),a
	ld b,b
	sub h
	ld bc,0080fh
	add hl,bc
	ld (00474h),hl
	djnz $+1
	ld (bc),a
	ld bc,06400h
	ld bc,00700h
	ld (bc),a
	cp b
	ld h,h
	ld bc,00701h
	ld bc,06400h
	inc b
	ld (bc),a
	inc c
	ld (bc),a
	cp b
	ld h,h
	inc b
	inc bc
	dec c
	ld bc,05400h
	ld bc,01004h
	ld (bc),a
	cp b
	ld d,h
	ld bc,01d05h
	ld bc,02420h
	inc bc
	ld b,01dh
	ld bc,08420h
	ld (bc),a
	rlca
	ld hl,08001h
	sub h
	inc bc
	ex af,af'
	ld (08001h),hl
	inc h
	ld bc,0ff09h
	inc b
	ld (bc),a
	cp b
lafd2h:
	ld h,h
	inc b
	nop
	add hl,bc
	add hl,bc
	ld b,d
	ld h,h
	ld (bc),a
	ld bc,0090ch
	ld b,d
	ld b,h
	ld (bc),a
	ld (bc),a
	rst 38h
	nop
	dec d
	ld (bc),a
	inc d
	ld b,000h
	ld (bc),a
	ld (bc),a
	cp b
	inc d
	ld b,001h
	add hl,bc
	dec d
	ld (bc),a
	ld d,h
	dec b
	ld (bc),a
	ld a,(bc)
	ld (bc),a
	cp b
	ld d,h
	dec b
	inc bc
	rst 38h
	ld bc,01a0ah
	ld d,b
	inc b
	nop
	rst 38h
	nop
	ld (bc),a
	cp b
	ld b,h
	ld b,000h
	dec b
	ld de,06000h
	rlca
	ld bc,0080bh
	cp b
	ld h,b
	rlca
	ld (bc),a
	djnz lb028h
	nop
	ld h,b
	ex af,af'
	inc bc
	dec d
	ex af,af'
	cp b
	ld h,b
	ex af,af'
	inc b
	dec d
	add hl,bc
	ld b,d
	ld b,h
	ex af,af'
	dec b
	dec c
	add hl,bc
lb028h:
	add a,d
	ld d,h
	ex af,af'
	ld b,00dh
	add hl,bc
	ld (bc),a
	sub h
	ld bc,00f07h
	add hl,bc
	ld (bc),a
	inc d
	ld (bc),a
	ex af,af'
	ld (de),a
	add hl,bc
	ld (bc),a
	ld (hl),h
	ex af,af'
	add hl,bc
	inc d
	add hl,bc
	ld (00414h),hl
	ld a,(bc)
	ld d,004h
	ld h,b
	ld e,a
	inc b
	dec bc
	ld d,002h
	jr nc,lafd2h
	ld bc,0170ch
	add hl,bc
	ld b,d
	ld (hl),h
	ex af,af'
	dec c
	rst 38h
	ld bc,0b802h
	ld d,h
	inc b
	nop
	ld b,001h
	nop
	ld b,h
	ld b,001h
	ex af,af'
	ld bc,06440h
	rlca
	ld (bc),a
	rst 38h
	inc bc
	ld bc,06400h
	rlca
	nop
	inc b
	ld bc,02480h
	inc b
	ld bc,00105h
	add a,b
	add a,h
	ld bc,00602h
	ld (bc),a
	cp b
	ld h,h
	rlca
	inc bc
	rst 38h
	nop
	ld bc,06400h
	rlca
	nop
	ld bc,08001h
	add a,h
	ld b,001h
	ld (bc),a
	ld (bc),a
	cp b
	ld h,h
	rlca
	ld (bc),a
	ld (bc),a
	ld bc,03480h
	inc bc
	inc bc
	inc b
	ld bc,02480h
	ld b,004h
	rst 38h
	inc bc
	ld bc,06400h
	rst 38h
	nop
	inc b
	ld (bc),a
	cp b
	ld h,h
	rst 38h
	ld bc,000ffh
	ld bc,05420h
	inc bc
	nop
	ld bc,00001h
	inc (hl)
	rst 38h
	ld bc,00401h
	ld b,b
	cp a
	rst 38h
	ld (bc),a
	ld (bc),a
	inc bc
	ld b,b
	jr nz,$+1
	inc bc
	ld (bc),a
	inc b
	ld b,b
	sbc a,a
	rst 38h
	inc b
	inc bc
	inc bc
	ld b,b
	jr nz,$+1
	dec b
	inc bc
	ld (bc),a
	and b
	ld d,h
	inc bc
	ld b,003h
	inc b
	ld b,b
	sbc a,a
	ld bc,00307h
	dec b
	nop
	ld c,b
	inc b
	ex af,af'
	inc b
	inc bc
	ld d,b
	jr nz,lb0ebh
	add hl,bc
lb0ebh:
	dec b
	ld bc,08440h
	dec b
	ld a,(bc)
	ld b,002h
	cp b
	inc (hl)
	rst 38h
	dec bc
	ld b,001h
	ld b,b
	inc h
	nop
	inc c
	ld b,001h
	ld b,b
	add a,h
	inc bc
	dec c
	rlca
	ld bc,02440h
	inc b
	ld c,008h
	ld b,0b8h
	ld c,b
	inc b
	rrca
	add hl,bc
	ld (bc),a
	cp b
	add a,h
	ld (bc),a
	djnz lb120h
	ld (bc),a
	cp b
	inc h
	nop
	ld de,0020ah
	cp b
	add a,h
	inc b
lb120h:
	ld (de),a
	ld a,(bc)
	ld bc,04400h
	rst 38h
	inc de
	dec bc
	ld (bc),a
	cp b
	inc h
	ld bc,00c14h
	ld (bc),a
	cp b
	ld b,h
	rst 38h
	dec d
	rst 38h
	inc bc
	ld bc,08400h
	rst 38h
	nop
	inc b
	ld (bc),a
	cp b
	add a,h
	rst 38h
	ld bc,00104h
	nop
	sub h
	add hl,bc
	ld (bc),a
	dec b
	ld (bc),a
	cp b
	sub h
	add hl,bc
	inc bc
	dec b
	dec c
	djnz lb198h
	nop
	inc b
	rst 38h
lb153h:
	add a,b
	or c
	ld a,e
	or c
	add a,c
	or c
	adc a,b
	or c
	and b
	or c
	and a
	or c
	add a,0b1h
	add a,b
	or c
	res 6,c
	rst 8
	or c
	ret nc
	or c
	exx
	or c
	call c,0e1b1h
	or c
	call po,0e6b1h
	or c
	and 0b1h
	and 0b1h
	jp pe,0e7b1h
	or c
	ld b,007h
	add hl,bc
	ld a,(bc)
	inc c
	rst 38h
	nop
	add a,c
	ld (bc),a
	inc bc
	add a,h
	dec b
	rst 38h
	add a,h
	dec b
	adc a,b
	ld a,(bc)
	dec c
	inc de
	sub h
	sbc a,c
	sbc a,d
	dec de
	sbc a,h
	sbc a,l
	sbc a,(hl)
	sbc a,a
	and b
	and c
lb198h:
	ld (la423h),hl
	and l
	ld h,028h
	xor l
	rst 38h
	dec c
	ld c,014h
	sub l
	rla
	and h
	rst 38h
	nop
	ld bc,00302h
	inc b
	dec b
	add a,(hl)
	rlca
	ex af,af'
	add hl,bc
	ld a,(bc)
	dec bc
	inc c
	dec c
	adc a,(hl)
	rrca
	djnz lb1cah
	ld (de),a
	inc de
	inc d
	dec d
	ld d,017h
	jr lb1dah
	ld a,(de)
	sbc a,e
	inc e
	dec e
	rst 38h
	nop
	ld bc,00302h
lb1cah:
	rst 38h
	add a,b
	add a,c
	add a,d
	add a,e
	rst 38h
	ex af,af'
	adc a,c
	adc a,e
	adc a,h
	rla
	sbc a,b
	sbc a,c
	sbc a,d
	rst 38h
	ld (bc),a
lb1dah:
	inc bc
	rst 38h
	ld bc,00402h
	dec b
	rst 38h
	ld bc,0ff05h
	add a,b
	add a,c
	rst 38h
	add a,b
	add a,c
	rst 38h
	add a,b
	add a,l
	add a,(hl)
	add a,a
	adc a,c
	adc a,d
	adc a,h
	adc a,l
	adc a,(hl)
	sub b
	sub c
	sub d
	sub h
	sub (hl)
	sub a
	sbc a,b
	sbc a,c
	sbc a,d
	sbc a,e
	sbc a,h
lb1feh:
	sbc a,l
	rst 38h
	ld (hl),d
	or d
	ld a,c
	or d
	add a,b
	or d
	add a,a
	or d
	xor h
	or d
	or e
	or d
	ret nz
	or d
	rst 0
	or d
	adc a,0b2h
	push de
	or d
	call c,0e3b2h
	or d
	ret p
	or d
	rst 30h
	or d
	cp 0b2h
	ld de,018b3h
	or e
	rra
	or e
	ld h,0b3h
	dec l
	or e
	inc (hl)
	or e
	dec sp
	or e
	ld b,d
	or e
	ld c,c
	or e
	ld d,(hl)
	or e
	ld e,l
	or e
	ld h,h
	or e
	ld l,e
	or e
	ld (hl),d
	or e
	ld a,c
	or e
	add a,b
	or e
	add a,a
	or e
	adc a,(hl)
	or e
	sub l
	or e
	sbc a,h
	or e
	and e
	or e
	xor d
	or e
	or c
	or e
	cp (hl)
	or e
	push bc
	or e
	call z,0ebb3h
	or e
	jp p,0f9b3h
	or e
	nop
	or h
	inc de
	or h
	ld a,(de)
	or h
	ld hl,028b4h
	or h
	ld d,e
	or h
	ld e,d
	or h
	ld h,c
	or h
	ld l,b
	or h
	ld l,a
	or h
	halt
	or h
	ld a,l
	or h
	xor (hl)
	or h
	nop
	inc b
	ld c,b
	sbc a,a
	inc bc
	dec c
	rst 38h
	nop
	ld (bc),a
	cp b
	ld b,h
	nop
	ld c,0ffh
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld b,00fh
	rst 38h
	nop
	inc b
	ld c,b
	sbc a,a
	ld b,010h
	ld bc,09802h
	ld d,h
	inc bc
	ld de,00301h
	ld c,b
	jr nz,lb29eh
	ld (de),a
	ld bc,04804h
	sbc a,a
	add hl,bc
lb29eh:
	inc de
	ld bc,02607h
	ld d,h
	inc bc
	inc d
	ld (bc),a
	inc bc
	ld c,b
	jr nz,lb2b3h
	dec d
	rst 38h
	nop
	inc b
	ld c,b
	sbc a,a
	ld (bc),a
	inc bc
	rst 38h
lb2b3h:
	nop
	inc bc
	ld c,b
	jr nz,lb2b9h
	inc b
lb2b9h:
	ld bc,04803h
	jr nz,lb2bfh
	dec b
lb2bfh:
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld bc,0ff25h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc bc
	ld h,0ffh
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	daa
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	jr z,$+1
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	add hl,hl
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	ld hl,(00100h)
	jr nz,$+86
	inc b
	dec hl
	rst 38h
	nop
	ld (bc),a
	cp b
	ld d,h
	ld bc,0ff2ch
	nop
	inc bc
	ld c,b
	jr nz,lb2feh
	dec l
	rst 38h
lb2feh:
	nop
	ld (bc),a
	cp b
	ld b,h
	inc b
	rra
	nop
	inc bc
	ld c,b
	nop
	ld bc,00020h
	inc b
	ld c,b
	cp a
	ld bc,0ff21h
	nop
	inc bc
	ld c,b
	jr nz,$+4
	ld (000ffh),hl
	inc bc
	ld c,b
	jr nz,lb31eh
	inc hl
lb31eh:
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld h,h
	ld b,024h
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld h,h
	ld b,025h
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld h,h
	dec b
	ld h,0ffh
	nop
	ld c,07ch
	jr z,lb339h
lb339h:
	daa
	rst 38h
	nop
	ld c,07ch
	jr z,lb340h
lb340h:
	jr z,$+1
	nop
	ld c,07ch
	jr z,lb347h
lb347h:
	add hl,hl
	rst 38h
	nop
	ld (bc),a
	cp b
	ld h,h
	nop
	dec de
	ld bc,0b802h
	ld h,h
	rst 38h
	inc e
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld bc,0ff12h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	inc de
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld (bc),a
	inc d
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	dec d
	rst 38h
	nop
	inc bc
	ld c,b
	jr nz,lb37ch
	ld d,0ffh
	nop
	ld (bc),a
	sbc a,b
lb37ch:
	ld d,h
	inc bc
	rla
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	dec b
	jr $+1
	nop
	inc b
	ld c,b
	sbc a,a
	dec b
	add hl,de
	rst 38h
	nop
	inc b
	ld c,b
	sbc a,a
	ld b,01ah
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld bc,0ff1bh
	nop
	ld bc,05420h
	ld bc,0ff1ch
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	dec e
	rst 38h
	nop
	inc b
	ld c,b
	sbc a,a
	dec b
	ld de,000ffh
	ld (bc),a
	cp b
	ld d,h
	inc bc
	ld a,(bc)
	ld bc,0b802h
	ld d,h
	ld bc,0ff0bh
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc bc
	inc c
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld (bc),a
	dec c
	rst 38h
	nop
	ld (bc),a
	cp b
	ld (hl),h
	ld (bc),a
	inc bc
	nop
	inc b
	ld l,b
	cp a
	inc bc
	inc b
	nop
	ld bc,05400h
	ld bc,00105h
	inc bc
	ld l,b
	nop
	inc bc
	ld b,002h
	ld (bc),a
	cp b
	ld d,h
	ld bc,0ff07h
	nop
	ld (bc),a
	cp b
	ld d,h
	ld (bc),a
	ex af,af'
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld bc,0ff16h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld (bc),a
	rla
	rst 38h
	nop
	ld (bc),a
	cp b
	ld d,h
	ex af,af'
	jr lb408h
	inc bc
lb408h:
	ld c,b
	nop
	inc b
	add hl,de
	ld bc,00001h
	ld d,h
	ld bc,0ff1ah
	nop
	ld (bc),a
	cp b
	ld d,h
	ex af,af'
	dec de
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	inc e
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ex af,af'
	dec d
	rst 38h
	nop
	ld (bc),a
	cp b
	ld d,h
	ex af,af'
	ld c,000h
	ld bc,05400h
	ex af,af'
	rrca
	ld bc,06004h
	cp a
	ld b,010h
	ld (bc),a
	ld (bc),a
	cp b
	ld d,h
	ex af,af'
	ld de,00302h
	ld h,b
	nop
	ld b,012h
	ld (bc),a
	inc b
	ld h,b
	cp a
	rlca
	inc de
	inc bc
	inc bc
	ld h,b
	nop
	rlca
	inc d
	rst 38h
	nop
	ld (bc),a
	cp b
	ld d,h
	rlca
	inc bc
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc b
	inc b
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld bc,0ff05h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld b,005h
	rst 38h
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	inc bc
	ld b,0ffh
	nop
	ld (bc),a
	sbc a,b
	ld d,h
	ld b,007h
	rst 38h
	nop
	ld (bc),a
	cp b
	inc h
	dec b
	ld d,000h
	ld (bc),a
	cp b
	add a,h
	nop
	rla
	nop
	ld bc,02400h
	ld (bc),a
	jr lb490h
lb490h:
	ld bc,08400h
	nop
	add hl,de
	ld bc,0b802h
	inc h
	inc bc
	ld a,(de)
	ld bc,0b802h
	add a,h
	inc b
	dec de
	ld bc,00001h
	inc h
	inc b
	inc e
	ld bc,00001h
	add a,h
	ld bc,0ff1dh
	nop
	inc d
	sbc a,b
	jr z,lb4b3h
lb4b3h:
	dec b
	rst 38h
lb4b5h:
	defb 0ddh,0b4h ;or ixh
	pop hl
	or h
	inc h
	or l
	scf
	or l
	ret z
	or l
	ld b,a
	or (hl)
	and d
	or (hl)
	call 0e9b6h
	or (hl)
	or 0b6h
	jp m,052b6h
	or a
	ld e,a
	or a
	ld (hl),d
	or a
	adc a,e
	or a
	inc hl
	or l
	inc hl
	or l
	inc hl
	or l
	sub d
	or a
	defb 0edh ;next byte illegal after ed
	or a
	ld bc,00017h
	rst 38h
	nop
	ld b,a
	nop
	ld bc,00429h
	ld b,c
	rla
	dec c
	ld b,d
	rla
	ld c,001h
	add hl,de
	ld bc,01743h
	rrca
	ld bc,00955h
	ld bc,00a56h
	ld b,h
	rla
	ld de,04501h
	ld b,001h
	ld b,(hl)
	rlca
	ld b,h
	rla
	inc d
	rlca
	add hl,de
	nop
	add a,c
	dec h
	ld (bc),a
	add a,c
	daa
	inc bc
	add a,c
	add hl,sp
	dec b
	call nz,01217h
	add a,c
	ld b,a
	ex af,af'
	call nz,01016h
	call nz,01518h
	add a,c
	ld d,a
	dec bc
	call nz,01317h
	rst 38h
	ld b,l
	rla
	inc bc
	ld b,(hl)
	rla
	inc b
	ld b,(hl)
	daa
	dec b
	add a,d
	ld (hl),000h
	add a,d
	jr c,lb534h
	add a,d
lb534h:
	ld c,b
	ld (bc),a
	rst 38h
	inc bc
	jr $+4
	inc bc
	jr lb540h
	inc bc
	rla
	nop
lb540h:
	inc bc
	rla
	ld bc,01747h
	dec h
	ld c,b
	rla
	ld h,003h
	scf
	ld de,02903h
	add hl,bc
	inc bc
	jr c,lb566h
	inc bc
	jr z,$+9
	ld c,e
	rla
	add hl,hl
	ld c,h
	rla
	ld hl,(01749h)
	daa
	ld c,d
	rla
	jr z,lb565h
	scf
	ld (de),a
	inc bc
lb565h:
	ld b,(hl)
lb566h:
	rla
	inc bc
	ld b,(hl)
	jr lb56eh
	daa
	ld b,003h
lb56eh:
	ld (hl),00eh
	inc bc
	ld b,a
	dec de
	inc bc
	jr z,$+10
	ld c,l
	rla
	inc l
	ld c,h
	rla
	dec hl
	inc bc
	ld (hl),00fh
	inc bc
	ld (hl),010h
	inc bc
	ld d,(hl)
	dec e
	inc bc
	ld d,(hl)
	ld e,003h
	scf
	inc de
	inc bc
	ld d,a
	jr nz,lb592h
	ld b,(hl)
	add hl,de
	inc bc
lb592h:
	ld b,(hl)
	ld a,(de)
	inc bc
	ld d,a
	ld hl,04703h
	inc e
	inc bc
	ld d,(hl)
	rra
	inc bc
	ld e,b
	inc hl
	inc bc
	ld d,a
	ld (0174eh),hl
	dec l
	add a,e
	dec h
	inc b
	add a,e
	ld h,005h
	add a,e
	dec (hl)
	inc c
	add a,e
	ld (hl),00dh
	add a,e
	add hl,hl
	ld a,(bc)
	add a,e
	add hl,hl
	dec bc
	add a,e
	add hl,sp
	ld d,083h
	jr c,lb5d3h
	add a,e
	ld e,c
	inc h
	inc bc
	ld c,c
	cpl
	inc bc
lb5c5h:
	add hl,sp
	ld l,0ffh
	inc b
	dec h
	dec b
	inc b
	ld d,002h
	inc b
	dec d
	ld bc,01758h
lb5d3h:
	dec de
	ld e,b
	jr lb5f3h
	inc b
	dec d
	nop
	ld c,a
	rla
	rra
	inc b
	daa
	ex af,af'
	inc b
	ld h,007h
	ld d,c
	rla
	inc hl
	inc b
	add hl,sp
	ld de,0174fh
	jr nz,lb63ch
	rla
	ld hl,03704h
	ld c,004h
lb5f3h:
	ld (hl),00dh
	inc b
	add hl,sp
	djnz lb5fdh
	jr c,lb60ah
	inc b
	add hl,hl
lb5fdh:
	ld a,(bc)
	ld d,b
	rla
	ld (01754h),hl
	ld h,004h
	ld d,a
	rla
	ld d,d
	rla
	inc h
lb60ah:
	ld d,e
	rla
	dec h
	inc b
	ld b,a
	inc d
	ld d,l
	rla
	daa
	ld d,(hl)
	rla
	jr z,lb66eh
	rla
	add hl,hl
	add a,h
	add hl,de
	inc bc
	add a,h
	add hl,de
	inc b
	add a,h
	dec h
	ld b,0cfh
	daa
	rra
	add a,h
	dec h
	ld b,084h
	dec (hl)
	dec bc
	add a,h
	dec (hl)
	inc c
	add a,h
	ld b,l
	ld (de),a
	add a,h
	jr z,lb63dh
	add a,h
	ld c,c
	dec d
	add a,h
	ld d,l
	ld d,084h
	ld b,a
lb63ch:
	inc de
lb63dh:
	add a,h
	ld d,a
	jr lb5c5h
	ld d,a
	add hl,de
	add a,h
	ld d,a
	ld a,(de)
	rst 38h
	ld h,l
	rla
	ld de,02705h
	inc bc
	ld e,c
	rla
	ld (de),a
	dec b
	ld h,001h
	ld e,d
	rla
	inc de
	dec b
	scf
	add hl,bc
	ld e,e
	rla
	inc d
	ld e,h
	rla
	dec d
	ld e,l
	rla
	ld d,005h
	daa
	dec b
	ld e,(hl)
	rla
	rla
	ld e,a
	rla
	jr lb6cch
	rla
	add hl,de
lb66eh:
	ld h,c
	rla
	ld a,(de)
	ld h,d
	rla
	dec de
	ld h,e
	rla
	inc e
	ld h,h
	rla
	dec e
	add a,l
	ld h,000h
	add a,l
	daa
	ld (bc),a
	add a,l
	daa
	inc b
	add a,l
	jr z,lb68ch
	add a,l
	jr z,lb690h
	add a,l
	ld (hl),008h
lb68ch:
	add a,l
	jr c,lb699h
	add a,l
lb690h:
	jr c,lb69dh
	add a,l
	ld b,(hl)
	inc c
	add a,l
	ld b,(hl)
	dec c
	add a,l
lb699h:
	ld b,a
	ld c,085h
	ld b,a
lb69dh:
	rrca
	add a,l
	ld c,b
	djnz $+1
	ld b,037h
	ld bc,02706h
	nop
	ld b,047h
	inc bc
	ld b,037h
	ld (bc),a
	ld b,058h
	dec b
	ld b,048h
	inc b
	ld h,a
	rla
	inc c
	ld l,b
	rla
	dec c
	ld h,(hl)
	ld d,00ah
	ld h,(hl)
	rla
	dec bc
	add a,(hl)
	push bc
	ex af,af'
	add a,(hl)
	add a,009h
	add a,(hl)
	or (hl)
	ld b,086h
	or (hl)
	rlca
lb6cch:
	rst 38h
	ld bc,00c59h
	ld l,c
	rla
	inc bc
	ld l,d
	rla
	ex af,af'
	add a,a
	add hl,hl
	ld bc,018e9h
	ld b,0e9h
	daa
	rlca
	jp (hl)
	rla
	inc b
	jp (hl)
	rla
	dec b
	add a,a
	ld b,l
	ld (bc),a
	rst 38h
	ex af,af'
	daa
	ld bc,01708h
	nop
	ex af,af'
	ld h,a
	inc bc
	ex af,af'
	ld d,a
	ld (bc),a
	rst 38h
	dec bc
	daa
	nop
	rst 38h
	dec bc
	ld b,(hl)
	ld bc,0440ah
	ld (bc),a
	ld a,(bc)
	inc (hl)
	ld bc,0640ah
	inc b
	ld a,(bc)
	ld d,h
	inc bc
	ld (hl),c
	rla
	ld c,070h
	rla
	dec d
	ld l,e
	rla
	ld d,06ch
	rla
	rla
	ld l,l
	rla
	jr lb788h
	rla
	inc e
	ld l,l
	daa
	add hl,de
	ld l,l
	daa
	ld a,(de)
	ld l,(hl)
	rla
	dec de
	adc a,d
	ld h,h
	dec b
	pop af
	daa
	ld de,027f1h
	ld (de),a
	pop af
	rla
	rrca
	pop af
	ld h,010h
	pop af
	jr z,lb74ah
	pop af
	daa
	inc de
	adc a,d
	ld c,b
	ld b,08ah
	ld c,b
	rlca
	adc a,d
	ld c,d
	ex af,af'
	adc a,d
	ld e,b
	add hl,bc
	adc a,d
	ld l,b
	dec bc
	adc a,d
	ld l,b
lb74ah:
	inc c
	adc a,d
	ld l,c
	dec c
	adc a,d
	ld e,d
	ld a,(bc)
	rst 38h
	add hl,bc
	rla
	nop
	ld a,(bc)
	ld d,000h
	ld (hl),d
	rla
	inc bc
	adc a,e
	ld c,b
	ld (bc),a
	rst 38h
	inc c
	ld b,(hl)
	inc bc
	ld (hl),e
	rla
	inc b
	ld (hl),h
	rla
	dec b
	inc c
	ld (hl),000h
	adc a,h
	scf
	ld bc,0388ch
lb770h:
	ld (bc),a
	rst 38h
	dec c
	ld b,(hl)
	ld (bc),a
	ld (hl),l
	rla
	dec b
	dec c
	ld (hl),000h
	halt
	rla
	ld b,077h
	rla
	rlca
	adc a,l
	scf
	ld bc,0468dh
	inc bc
	adc a,l
lb788h:
	ld c,b
	inc b
	rst 38h
	ld c,036h
	ld bc,0260eh
	nop
	rst 38h
	ld (de),a
	add hl,hl
	ld b,012h
	scf
	dec bc
	ld (de),a
	jr z,lb79eh
	ld (de),a
	daa
	ld (bc),a
lb79eh:
	ld (de),a
	add hl,hl
	dec b
	ld (de),a
	jr z,lb7a8h
	ld (de),a
	add hl,de
	nop
	ld (de),a
lb7a8h:
	ld hl,(01209h)
	add hl,sp
	rrca
	ld (de),a
	add hl,hl
	rlca
	ld a,b
	rla
	ld d,012h
	daa
	ld bc,01778h
	rla
	ld a,b
	jr $+28
	ld a,b
	jr lb7dah
	ld (de),a
	add hl,hl
	ex af,af'
	ld a,b
	rla
	jr lb83eh
	rla
	add hl,de
	ld a,b
	jr lb7e7h
	ld (de),a
	ld d,a
	dec d
	ld a,b
	jr lb7eeh
	ld (de),a
	ld b,a
	inc de
	sub d
	ld (hl),00ah
	sub d
	scf
	inc c
lb7dah:
	sub d
	ld b,(hl)
	djnz lb770h
	ld b,a
	ld de,03792h
	dec c
	sub d
	jr c,lb7f4h
	sub d
lb7e7h:
	ld b,a
	ld (de),a
	sub d
	ld c,b
	inc d
	rst 38h
	inc de
lb7eeh:
	jr c,lb7f1h
	inc de
lb7f1h:
	jr z,lb7f3h
lb7f3h:
	inc de
lb7f4h:
	ld c,b
	inc bc
	inc de
	jr c,lb7fbh
	ld a,c
	rla
lb7fbh:
	dec b
	sub e
	ld c,b
	inc b
	rst 38h
; B800h. Byte 1 below 2 returns carry. 4 or more jumps to the cell check.
cp2_st:
	ld a,(ix+001h)
	cp 002h
	ret c
	jr nz,lb80dh
	ld a,(ix+01fh)
	and a
	ret nz
lb80dh:
	cp 004h
	jp nc,lb870h
	ld bc,00040h
	call 0872bh
	ld a,(ix+00dh)
	ld hl,0bc0ah
	call lookup_word
	exx
	ld a,(ix+00fh)
	sub 028h
	ld d,a
	ld e,0c0h
	ld c,080h
	exx
	call sub_b833h
	jp lb8b9h
; B833h. DE is DC28h, then it copies the record at HL.
de_dc28:
sub_b833h:
	ld de,0dc28h
; B836h. C is the count at HL. Each step writes a pair.
cp_pairs:
sub_b836h:
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
lb83ah:
	ld a,(hl)
	add a,(ix+003h)
lb83eh:
	exx
	add a,d
	cp c
	exx
	jr c,lb846h
	ld a,0e0h
lb846h:
	ld (de),a
	inc hl
	ld a,(hl)
	add a,(ix+005h)
	exx
	add a,e
	exx
	cp 0b0h
	jr c,lb858h
	push af
	ld a,0e0h
	ld (de),a
	pop af
lb858h:
	inc de
	ld (de),a
	inc hl
	inc de
	ld a,c
	ld (de),a
	inc de
	inc de
	inc c
	inc c
	inc c
	inc c
	djnz lb83ah
	ret
; B867h. Fills 80h bytes at DAA0h with A.
fill_a0:
sub_b867h:
	ld hl,0daa0h
	ld bc,0007fh
	jp fill_with
; B870h. cell0 minus 7, compared with 2.
cell_m7:
lb870h:
	ld a,(0ca50h)
	sub 007h
	cp 002h
	ld bc,0001fh
	call c,0872bh
	call 08100h
	ret nz
	ld a,(ix+00dh)
	ld hl,lbc40h
	call lookup_word
	exx
	ld de,00000h
	ld c,0c0h
	exx
	call sub_b833h
	ld a,(ix+018h)
	and a
	ld hl,0bca0h
	jr z,lb8a0h
	ld hl,lbcaah
lb8a0h:
	exx
	ld a,(ix+00dh)
	ld hl,lbbfah
	call lookup_word
	ex de,hl
	ld c,0c0h
	exx
	ld de,0dc38h
	call sub_b836h
	ld a,00fh
	call sub_b867h
lb8b9h:
	ld hl,0dc28h
	ld de,0daa0h
	ld b,008h
lb8c1h:
	push bc
	push hl
	push de
	ld a,(hl)
	sub 0b0h
	cp 010h
	jr nc,lb8dch
	inc a
	ld c,a
	sub 010h
	neg
	call add_de_a
	ld h,d
	ld l,e
	inc de
	ld b,000h
	ld (hl),b
	ldir
lb8dch:
	pop de
	pop hl
	ld a,004h
	call add_hl_a
	ld a,010h
	call add_de_a
	pop bc
	djnz lb8c1h
	ret
; B8ECh. The screen check returning NC jumps to 086A4h.
nc_a4:
	call sub_b925h
	jp nc,086a4h
	ld hl,06aeeh
	call 086d5h
	ld a,(ix+001h)
	ld hl,lb919h
	call 0424eh
	ld a,(ix+001h)
	cp 004h
	ret c
	call sub_b925h
	ld a,(ix+00ch)
	call 08085h
	ld a,(ix+001h)
	cp 004h
	ret c
	jp 08671h
lb919h:
	dec l
	cp c
	ld e,c
	cp c
	ld a,a
	cp c
	sub a
	cp c
	push de
	cp c
	ld d,c
	cp d
; B925h. Returns the carry of screen_id minus 10h compared with 4.
scr_m10:
sub_b925h:
	ld a,(0ca4bh)
	sub 010h
	cp 004h
	ret
; B92Dh. Returns when 08100h is NZ. Sets bit 3 of D7D2h and stores 1 at busy.
nz_100:
	call 08100h
	ret nz
	ld hl,0d7d2h
	set 3,(hl)
	ld a,001h
	ld (0cb3ch),a
	ld l,000h
	ld c,060h
	call sub_b9c1h
	xor a
	ld (ix+00dh),a
	ld (ix+00fh),060h
	call unpack_6860
	ld a,007h
	call sub_b867h
	ld (ix+00eh),010h
	jp lb968h
; B959h. Counts byte 0Eh down.
dn_0e:
	dec (ix+00eh)
	ret nz
	call 086c2h
	ld (ix+00eh),000h
	ld (ix+01fh),014h
lb968h:
	inc (ix+001h)
	ret
; B96Ch. vram_page of 0 uses 48h, otherwise 18h, then issues lmmm.
page_lm:
	ld a,(0ca42h)
	and a
	ld a,048h
	jr z,lb976h
	ld a,018h
lb976h:
	ld b,030h
	ld h,b
	ld de,04800h
	jp lmmm
; B97Fh. Byte 1Fh clear skips the countdown.
z_1f:
	ld a,(ix+01fh)
	and a
	jr z,lb989h
	dec (ix+01fh)
	ret nz
lb989h:
	ld c,003h
	call sub_b9fah
	ld a,(ix+00eh)
	cp 040h
	ret c
	jp lb968h
; B997h. Byte 0Fh compared with 50h.
cp_50f:
	ld a,(ix+00fh)
	cp 050h
	ld c,001h
	jr nc,lb9a1h
	dec c
lb9a1h:
	call sub_b9fah
	dec (ix+00fh)
	ld a,(ix+00fh)
	ld l,a
	ld e,a
	push af
	ld h,000h
	ld d,048h
	ld bc,03001h
	call hmmm_from_other
	pop af
	jr z,lb9cbh
	ld c,(ix+00fh)
	ld a,060h
	sub c
	ld l,a
; B9C1h. DE is 4800h. H and B are 30h. Copies from the other page.
from_48:
sub_b9c1h:
	ld de,04800h
	ld h,030h
	ld b,030h
	jp hmmm_from_other
; B9CBh. Clears busy and unpacks 670Eh.
clr_busy2:
lb9cbh:
	xor a
	ld (0cb3ch),a
	call unpack_670e
	jp lb968h
; B9D5h. Clears bytes 0Fh, 0Dh, 18h, and 9.
clr_ix4:
	xor a
	ld (ix+00fh),a
	ld (ix+00dh),a
	ld (ix+018h),a
	ld (ix+009h),a
	inc a
	ld (ix+016h),a
	ld (ix+007h),004h
	ld (ix+00ch),003h
	call sub_bb99h
	call 06b6dh
	call 06b12h
	jp lb968h
; B9FAh. Saves BC and calls the 8 by 8 copy.
c_a14:
sub_b9fah:
	push bc
	call sub_ba14h
	pop bc
	inc (ix+00eh)
	ld a,(ix+00eh)
	and c
	ret nz
	ld a,(ix+00dh)
	inc a
	cp 003h
	jr c,lba10h
	xor a
lba10h:
	ld (ix+00dh),a
	ret
; BA14h. Bit 3 of byte 0Eh selects 2038h or 5058h.
bit3_0e:
sub_ba14h:
	ld a,(ix+00eh)
	and 008h
	ld hl,02038h
	jr z,lba21h
	ld hl,05058h
lba21h:
	push hl
	ld e,018h
	call sub_ba2bh
	pop hl
	ld h,l
	ld e,030h
; BA2Bh. L is 70h and BC is 0808h.
l_70:
sub_ba2bh:
	ld l,070h
	ld bc,00808h
	ld a,(ix+001h)
	cp 002h
	jr z,lba45h
	ld d,040h
	ld a,(0ca42h)
	xor 001h
	rlca
	rlca
	or 002h
	jp hmmm
; BA45h. D is 58h. vram_page is shifted left twice.
d_58:
lba45h:
	ld d,058h
	ld a,(0ca42h)
	rlca
	rlca
	or 002h
	jp hmmm
; BA51h. Calls the screen check, the countdown, and the 08100h path.
trio_b:
	call sub_bb33h
	call sub_bb42h
	call sub_bba4h
	call sub_baf1h
	ld a,(ix+00dh)
	ld b,(ix+003h)
	ld c,(ix+005h)
	ld d,(ix+00ah)
	ld e,(ix+00bh)
	ld hl,lbaa4h
	call 0424eh
	call c,sub_ba7eh
	ld a,(ix+018h)
	xor 001h
	ld (ix+018h),a
	ret
; BA7Eh. Byte 0Dh increments and is masked to 7.
msk_0d:
sub_ba7eh:
	ld a,(ix+00dh)
	inc a
	and 007h
	ld (ix+00dh),a
	ld hl,lba94h
	call lookup_word
	ld (ix+009h),h
	ld (ix+007h),l
	ret
lba94h:
	inc b
	nop
	inc b
	inc b
	nop
	inc b
	call m,0fc04h
	nop
	call m,000fch
	call m,0fc04h
lbaa4h:
	or h
	cp d
	pop bc
	cp d
	add a,0bah
	call 0d4bah
	cp d
	sbc a,0bah
	ex (sp),hl
	cp d
	jp pe,021bah
	ld b,b
	rlca
lbab7h:
	ld a,d
	cp h
	jr nz,lbabfh
	ld a,b
	cp l
	ccf
	ret
; BABFh. Clears carry and returns.
clr_c:
lbabfh:
	or a
	ret
; BAC1h. HL is 0780h.
hl_780:
	ld hl,00780h
	jr lbab7h
; BAC6h. HL is 0840h.
hl_840:
	ld hl,00840h
	ld d,e
	ld b,c
	jr lbab7h
; BACDh. HL is 0880h.
hl_880:
	ld hl,00880h
	ld d,e
	ld b,c
	jr lbab7h
; BAD4h. HL is 0880h, then D is compared with H.
hl_880b:
	ld hl,00880h
lbad7h:
	ld a,d
	cp h
	jr nz,lbabfh
	ld a,b
	cp l
	ret
; BADEh. HL is 0840h.
hl_840b:
	ld hl,00840h
	jr lbad7h
; BAE3h. HL is 0780h.
hl_780b:
	ld hl,00780h
	ld d,e
	ld b,c
	jr lbad7h
; BAEAh. HL is 0740h.
hl_740:
	ld hl,00740h
	ld d,e
	ld b,c
	jr lbad7h
; BAF1h. Byte 7 clear tests byte 5 against C0h.
z_07:
sub_baf1h:
	ld a,(ix+007h)
	and a
	jr nz,lbb15h
	ld a,(ix+005h)
	sub 0c0h
	cp 040h
	ret nc
	ld a,(ix+009h)
	rla
	jr c,lbb0dh
	inc (ix+00bh)
	ld (ix+005h),000h
	ret
; BB0Dh. Counts byte 0Bh down and stores C0h in byte 5.
dn_0b:
lbb0dh:
	dec (ix+00bh)
	ld (ix+005h),0c0h
	ret
; BB15h. Byte 3 minus C0h, compared with 40h.
cp_c0:
lbb15h:
	ld a,(ix+003h)
	sub 0c0h
	cp 040h
	ret nc
	ld a,(ix+007h)
	rla
	jr c,lbb2bh
	dec (ix+00ah)
	ld (ix+003h),000h
	ret
; BB2Bh. Counts byte 0Ah up and stores C0h in byte 3.
up_0a:
lbb2bh:
	inc (ix+00ah)
	ld (ix+003h),0c0h
	ret
; BB33h. Returns carry when screen_id is below 10h.
scr_c10:
sub_bb33h:
	ld a,(0ca4bh)
	cp 010h
	ret c
	call 08100h
	jp z,06af2h
	jp 06c13h
; BB42h. Counts D8B7h down and writes the VDP register.
dn_b7:
sub_bb42h:
	ld hl,0d8b7h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	rra
	ld bc,00f07h
	jr c,lbb51h
	ld b,007h
lbb51h:
	jp WRTVDP
; BB54h. Counts byte 1Fh down.
dn_1f:
lbb54h:
	dec (ix+01fh)
	ret nz
	call 08100h
	jr nz,sub_bb99h
	ld a,(ix+00fh)
	and a
	jr nz,sub_bb99h
	ld (ix+00fh),00ch
	call 08079h
	ld a,l
	sub 010h
	ld l,a
	ld d,(ix+005h)
	ld e,(ix+003h)
	ld a,0f0h
	ld b,001h
	call 07a4eh
	ld (ix+01eh),h
	ld (ix+01dh),l
	ld (ix+01ch),d
	ld (ix+01bh),e
	ld h,(ix+005h)
	ld l,(ix+004h)
	ld (0d8b5h),hl
	ld h,(ix+003h)
	ld l,(ix+002h)
	ld (0d8b3h),hl
; BB99h. Stores a value from 4 to 11 in byte 1Fh.
rnd_1f:
sub_bb99h:
	call 04256h
	and 007h
	add a,004h
	ld (ix+01fh),a
	ret
; BBA4h. 08100h returning NZ clears byte 0Fh.
nz_0f:
sub_bba4h:
	call 08100h
	jr z,lbbadh
	ld (ix+00fh),000h
lbbadh:
	ld a,(ix+00fh)
	and a
	jr z,lbb54h
	dec (ix+00fh)
	ld h,(ix+01eh)
	ld l,(ix+01dh)
	call sub_bbe8h
	ld bc,(0d8b5h)
	add hl,bc
	ex de,hl
	ld h,(ix+01ch)
	ld l,(ix+01bh)
	call sub_bbe8h
	ld bc,(0d8b3h)
	add hl,bc
	ld l,d
	ld a,h
	sub 008h
	cp 0a8h
	jr nc,lbbe3h
	ld a,l
	sub 008h
	cp 0a8h
	jp c,09af4h
lbbe3h:
	ld (ix+00fh),000h
	ret
; BBE8h. Returns when byte 0Fh is 0Ch.
eq_0c:
sub_bbe8h:
	ld a,(ix+00fh)
	sub 00ch
	ret z
	neg
	ld b,a
lbbf1h:
	add hl,hl
	push de
	ld d,h
	ld e,l
lbbf5h:
	add hl,de
	djnz lbbf5h
	pop de
	ret
lbbfah:
	nop
	inc b
	inc b
lbbfdh:
	inc b
	inc b
lbbffh:
	nop
	inc b
	call m,0fc00h
	call m,0fcfch
	nop
	call m,01004h
	cp h
	ld (032bch),hl
	cp h
	ld b,b
	ex af,af'
	ret m
lbc13h:
	jr z,lbbfdh
	jr nz,lbbffh
	jr nc,lbbf1h
	jr c,lbc13h
	adc a,b
	ret pe
	ld a,b
	ret pe
	adc a,b
	ret c
	ld a,b
	ld h,b
	rlca
	nop
	ld b,b
	nop
	ld d,b
	ret p
	ld c,b
	ret po
	ld d,b
	ret po
	adc a,d
	ret nc
	adc a,d
	ret nc
	ld a,d
	ld a,h
	ld b,0c8h
	jr nz,lbc37h
lbc37h:
	ld c,d
	nop
	ld e,d
	ret p
	ld d,d
	ret po
	ld d,d
	ret z
	sub b
lbc40h:
	ld d,b
	cp h
	ld e,d
	cp h
	ld h,h
	cp h
	ld l,(hl)
	cp h
	ld a,b
	cp h
	add a,d
	cp h
	adc a,h
	cp h
	sub (hl)
	cp h
	sub b
	inc b
	inc b
	ret m
	call p,0f4f0h
	nop
	call po,080f8h
	inc b
	call m,0fc04h
	call p,0fcech
	call pe,060ech
	inc b
	ld sp,hl
	inc b
	pop af
	call p,0f401h
	ld sp,hl
	call po,00450h
	push af
	inc b
	push af
	call p,0fc05h
	dec b
	call pe,00440h
	call pe,0fcf9h
	pop af
	call m,00c01h
	ld sp,hl
	ret nz
	inc b
	push af
	defb 0edh ;next byte illegal after ed
	push af
	defb 0fdh,005h,0f5h ;illegal sequence
	dec b
	dec b
	or b
	inc b
	ld sp,hl
	defb 0edh ;next byte illegal after ed
	pop af
	defb 0fdh,001h,0fdh ;illegal sequence
	ld sp,hl
	dec c
	and b
	inc b
	call m,0fcedh
	defb 0fdh,0ech,0f5h ;illegal sequence
	call pe,0d005h
	inc b
	jp (hl)
	ret m
	ld sp,hl
	ret pe
	add hl,bc
	ret m
	ld sp,hl
	ex af,af'
lbcaah:
	ret po
	inc b
	pop af
	pop af
	ld bc,0f1f1h
	nop
	ld bc,03a01h
	ld c,d
	jp z,007feh
	ret nz
; BCBAh. screen_id of 2, 3, 4, 8, or 9 picks a placement list.
scr_pick:
	ld a,(0ca4bh)
	cp 002h
	jr z,lbcd5h
	cp 003h
	jr z,lbd0ah
	cp 004h
	jp z,lbd43h
	cp 008h
	jp z,lbd81h
	cp 009h
	jp z,lbdaah
	ret
; BCD5h. DE is 3040h and BC is 0206h.
de_3040:
lbcd5h:
	ld de,03040h
	ld bc,00206h
	call sub_bdb2h
	ld de,05030h
	call sub_bdb2h
	ld de,09040h
	call 062a5h
	ld de,03050h
	ld bc,00602h
	call sub_bdb2h
	ld de,04070h
	call 062a5h
	ld de,08030h
	ld bc,00802h
	call 062a5h
	ld de,05090h
	ld bc,0020eh
	jr lbd40h
; BD0Ah. DE is 0040h and BC is 0206h.
de_0040:
lbd0ah:
	ld de,00040h
	ld bc,00206h
	call sub_bdb2h
	ld de,09060h
	call 062a5h
	ld de,09000h
	ld bc,00402h
	call sub_bdb2h
	ld de,09070h
	call 062a5h
	ld de,03020h
	ld bc,00602h
	call 062a5h
	ld de,04020h
	ld bc,0020ch
	call 062a5h
	ld de,00090h
	ld bc,00218h
lbd40h:
	jp 062a5h
; BD43h. DE is 6030h and BC is 0206h.
de_6030:
lbd43h:
	ld de,06030h
	ld bc,00206h
	call sub_bdb2h
	ld de,00060h
	call 062a5h
	ld de,03060h
	ld bc,00602h
	call sub_bdb2h
	ld de,06050h
	call sub_bdb2h
	ld de,09030h
	call 062a5h
	ld de,04000h
	ld bc,00804h
	call 062a5h
	ld de,07050h
	ld bc,00204h
	call 062a5h
	ld bc,00202h
	ld de,00090h
	jr lbd40h
; BD81h. DE is 4050h and BC is 0206h.
de_4050:
lbd81h:
	ld de,04050h
	ld bc,00206h
	call sub_bdb2h
	ld de,06080h
	call 062a5h
	ld bc,00802h
	ld de,09080h
	call 062a5h
	ld de,02040h
	ld bc,00404h
	call 062a5h
	ld de,02080h
	ld bc,00408h
	jr lbd40h
; BDAAh. DE is 0020h and BC is 0204h.
de_0020:
lbdaah:
	ld de,00020h
	ld bc,00204h
	jr lbd40h
; BDB2h. Saves BC and calls 062A5h.
c_2a5:
sub_bdb2h:
	push bc
	call 062a5h
	pop bc
	ret
; BDB8h. IX is D800h. B is 4.
ix_800:
	ld ix,0d800h
	ld b,004h
lbdbeh:
	call sub_bdceh
	ld a,c
	and a
	jr nz,lbdcch
	ld de,00020h
	add ix,de
	djnz lbdbeh
lbdcch:
	ld b,c
	ret
; BDCEh. Byte 0 clear leaves C at 0.
z_kind:
sub_bdceh:
	ld a,(ix+000h)
	and a
	jr z,lbe0ch
	dec a
	call dispatch_a
	rrca
	cp (hl)
	defb 0fdh,0bdh ;cp iyl
	xor 0bdh
	dec b
	cp (hl)
	ld (02bbeh),hl
	cp (hl)
	dec (hl)
	cp (hl)
	defb 0fdh,0bdh ;cp iyl
	defb 0fdh,0bdh ;cp iyl
	defb 0fdh,0bdh ;cp iyl
	inc c
	cp (hl)
	call 08100h
	jr nz,lbe0ch
	ld a,(ix+001h)
	cp 002h
	ld c,001h
	ret c
	jr lbe1fh
; BDFDh. 08100h returning NZ leaves C at 0.
nz_100b:
	call 08100h
	jr nz,lbe0ch
lbe02h:
	ld c,002h
	ret
; BE05h. gfx_id of 29h returns C of 2.
id_29:
	ld a,(0ca76h)
	cp 029h
	jr z,lbe02h
lbe0ch:
	ld c,000h
	ret
; BE0Fh. screen_id minus 10h, compared with 4.
scr_m10b:
	ld a,(0ca4bh)
	sub 010h
	cp 004h
	jr nc,lbe0ch
lbe18h:
	ld a,(ix+001h)
	and a
	ld c,001h
	ret z
lbe1fh:
	ld c,003h
	ret
; BE22h. Pager 0Eh returns C of 2.
pg_0e2:
	ld a,(0ca4ah)
	cp 00eh
	jr z,lbe02h
	jr lbe0ch
; BE2Bh. A pager other than 0Eh leaves C at 0.
pg_0e1:
	ld a,(0ca4ah)
	cp 00eh
	jr nz,lbe0ch
	ld c,001h
	ret
; BE35h. Both cells within 4 of the low nibble take C of 1.
near_4:
	ld hl,(0ca50h)
	ld a,l
	sub 004h
	cp 002h
	jr nc,lbe0ch
	ld a,h
	sub 004h
	cp 002h
	jr nc,lbe0ch
	jr lbe18h
; BE48h. Looks up CAB5h and stores the word at D42Bh.
word_b5:
	ld a,(0cab5h)
	ld hl,lbe54h
	call lookup_word
	ld (0d42bh),hl
lbe54h:
	ld a,b
	nop
	ld a,b
	nop
	sub b
	nop
	and b
	nop
	and b
	nop
	and b
	nop
	ret z
	nop
	ret z
	nop
; BE64h. Returns when CA77h or gfx_id is set.
nz_77b:
	ld a,(0ca77h)
	and a
	ret nz
	ld a,(0ca76h)
	and a
	ret nz
	ld de,lbe9eh
lbe71h:
	ld h,d
	ld l,e
	ld a,(hl)
	inc a
	jr z,lbe9ch
	ld a,(0ca4ah)
	cp (hl)
	jr nz,lbe95h
	inc hl
	ld a,(0ca4bh)
	cp (hl)
	jr nz,lbe95h
	inc hl
	ld a,(0d418h)
	sub (hl)
	cp 010h
	jr nc,lbe95h
	inc hl
	ld a,(0d419h)
	sub (hl)
	cp 020h
	ret c
lbe95h:
	ld a,004h
	call add_de_a
	jr lbe71h
; BE9Ch. Clears carry and returns.
clr_cf:
lbe9ch:
	or a
	ret
lbe9eh:
	nop
	ex af,af'
	cpl
	ld d,b
	ld bc,09f0bh
	ld (hl),b
	ld bc,01f16h
	ld h,b
	ld (bc),a
	inc b
	sbc a,a
	jr nc,lbeb1h
	inc b
	sbc a,a
lbeb1h:
	ld (hl),b
	rlca
	inc b
	and a
	ld h,b
	add hl,bc
	ld bc,0502fh
	ld a,(bc)
	nop
	and a
	ld b,b
	dec bc
	ld bc,050a7h
	dec bc
	inc b
	ccf
	ld b,b
	dec bc
	rlca
	sbc a,a
	jr nz,$+13
	ld b,01fh
	ld b,b
	dec bc
	rlca
	ccf
	add a,b
	dec c
	inc bc
	sbc a,a
	jr nz,$+1
; BED7h. CAA0h of 4, or phase of 0, returns with bit 0 set.
ph_or:
	ld a,(0caa0h)
	cp 004h
	jr z,lbf0ah
	ld a,(0ca5fh)
	and a
	jr z,lbf0ah
	ld hl,0d7dah
	and 008h
	ret nz
	ld a,(0d444h)
	and a
	jr nz,lbef6h
	ld a,(0ca77h)
	cp 002h
	ret nz
lbef6h:
	ld ix,0d300h
	ld b,004h
lbefch:
	ld a,(ix+000h)
	and a
	ret nz
	ld de,00040h
	add ix,de
	djnz lbefch
	xor a
	ret
; BF0Ah. Sets bit 0 of A and returns.
set_bit0:
lbf0ah:
	or 001h
	ret
; BF0Dh. Clears 40h bytes at IX and stores 1 in byte 0.
clr_40:
	exx
	push ix
	pop hl
	ld bc,0003fh
	call fill_byte
	exx
	ld (ix+000h),001h
	ld (ix+003h),d
	ld (ix+005h),e
	ld de,(0ca50h)
	ld (ix+00ah),e
	ld (ix+00bh),d
	ld (ix+010h),003h
	xor a
	ld (ix+001h),a
	ld (ix+01ch),a
	ld (ix+01fh),a
	ld (ix+01bh),c
	ld hl,0d41eh
	ld a,c
	and a
	jr z,lbf53h
	dec a
	ld hl,0d449h
	jr z,lbf53h
	dec a
	ld c,000h
	jr z,lbf57h
	ld c,002h
	jr lbf57h
; BF53h. The byte at HL, minus 1, is doubled into C.
dbl_hl:
lbf53h:
	ld a,(hl)
	dec a
	add a,a
	ld c,a
lbf57h:
	ld (ix+00dh),c
	ret
; BF5Bh. cell0 minus 2, doubled, plus cell1 minus 5.
cell_sum:
	ld bc,(0ca50h)
	ld a,c
	sub 002h
lbf62h:
	add a,a
	ld c,a
	ld a,b
	sub 005h
	add a,c
	ld c,a
	cp 003h
	jr c,lbf77h
	ld a,(0ca4ah)
	cp 00ch
	ld a,c
	jr nz,lbf77h
	ld a,004h
lbf77h:
	ld c,a
	add a,a
	add a,c
lbf7ah:
	ld hl,lbf89h
	call add_hl_a
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld a,(hl)
	ld (0d41eh),a
	ret
lbf89h:
	ld l,h
	cp b
	inc bc
	jr lbffeh
	ld (bc),a
	ret nz
	ld d,b
	ld bc,00848h
	inc b
	ret nz
	ld (hl),b
	ld bc,00006h
; BF9Ah. Counts how many times 0Ah fits in A.
div_0a:
lbf9ah:
	cp 00ah
	jr c,lbfa3h
	sub 00ah
	inc b
	jr lbf9ah
; BFA3h. Shifts B left twice.
sla2:
lbfa3h:
	sla b
	sla b
; BFA7h. Shifts B left twice more and ORs it into A.
sla2b:
sub_bfa7h:
	sla b
	sla b
	or b
	push af
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld de,0cf40h
	call sub_bfbfh
	pop af
	and 00fh
	ld de,0d540h
; BFBFh. A times 8, plus 68h, is the row passed to lmmm.
row_68:
sub_bfbfh:
	add a,a
	add a,a
	add a,a
	add a,068h
	ld h,a
	ld l,068h
	ld bc,00808h
	ld a,(0ca42h)
	and a
	ld a,0c8h
	jr z,lbfd4h
	ld a,0d8h
lbfd4h:
	jp lmmm
	add a,b
	ld h,b
	add a,b
	ld a,a
	add a,b
	ld h,b
	add a,b
	ld b,b
	add a,b
	jr nz,lbf62h
	nop
	add a,b
	ret po
	add a,b
	ret nz
	add a,b
	and b
	add a,b
	and b
	add a,b
	ret nz
	add a,b
	ret po
	add a,b
	nop
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	djnz lbf7ah
	add a,b
	add a,b
	add a,b
	add a,b
lbffeh:
	add a,b
	add a,b
