; Bank 0F at A000h. page_a000_0f maps this window.


; A000h. Clears the slots at D500h and walks the eight that remain.
walk_d5:
	call clr_500
	jr la008h
; A005h. Calls the D580h walk and the D500h clear.
c_049:
	call clr_both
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
	jr z,st_01
	ld a,(ix+001h)
	cp 002h
	jr z,la02eh
	ld a,(ix+005h)
	ld hl,0d580h
	call add_hl_a
	ld a,(hl)
	and a
	jr z,st_01
la02eh:
	call go_k0
	ld a,002h
	jr st_01b
; A035h. Stores A in byte 1 and calls the carry check.
st_01:
	ld (ix+001h),a
	call c_17b
	jr la040h
; A03Dh. Stores A in byte 1. BC is 10h.
st_01b:
	ld (ix+001h),a
la040h:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz la013h
	ret
; A049h. Walks D580h, then fills 80h bytes at D500h with 0.
clr_both:
	call walk_80
; A04Ch. Fills 80h bytes at D500h with 0.
clr_500:
	ld hl,0d500h
	ld bc,0007fh
	call fill_byte
	ld a,(0ca76h)
	and a
	ld hl,spawn_gfx_tab-2
	jr nz,la064h
	ld hl,spawn_tab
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
	call word_08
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
	jr z,nz_85
	cp 013h
	jr z,nz_84
	cp 012h
	jr z,nz_89
	jr la11eh
; A0F6h. D885h other than FFh takes the other path.
nz_85:
	ld a,(0d885h)
	inc a
	jr nz,la11eh
	jr la11ah
; A0FEh. D884h other than FFh takes the other path.
nz_84:
	ld a,(0d884h)
	inc a
	jr nz,la11eh
	ld a,(ix+005h)
	cp 002h
	jr nc,la11eh
	jr la11ah
; A10Dh. D889h other than FFh takes the other path.
nz_89:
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
	call id_03f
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
	ld a,(0cb21h)
	cp 003h
	jr z,ret_nc
	ld a,(0ca4bh)
	ld b,a
	ld a,(0ca4ah)
	sub 003h
	jr z,nz_regb
	dec a
	jr nz,ret_nc
	ld a,b
	cp 00eh
	jr nz,ret_nc
	ld a,(0cacdh)
	and a
	ret z
	scf
	ret
; A19Ch. Returns when B is set.
nz_regb:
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
	or a
	ret
; A1A8h. Looks up a word from byte 0 into bytes 7 and 8.
word_08:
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
	ld a,(ix+000h)
	dec a
	call dispatch_a
	jr c,la19eh
	jr c,$-92
	ld l,d
	and d
	xor l
	and d
	jr c,ret_nc
	jr c,word_08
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
	call xy_23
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
	call both_pg
la241h:
	call xy_23
	ld a,(ix+008h)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	ld a,(ix+007h)
	sub 008h
	jp l_sub8
; A255h. Loads bytes 2 and 3, then uses the other page.
both_pg:
	call xy_23
; A258h. D is vram_page with bit 0 flipped.
page_x:
	ld a,(0ca42h)
	xor 001h
	ld d,a
	ld a,0ffh
	jp hmmv
; A263h. L is byte 2 and H is byte 3.
xy_23:
	ld l,(ix+002h)
	ld h,(ix+003h)
	ret
; A26Ah. E is 1, then it draws from bytes 2 and 3.
e_01:
	ld e,001h
	call box_0f
	call xy_23
	xor a
	jp add_hgt
; A276h. C is 0Fh and D is 8. The position is bytes 2 and 3.
box_0f:
	call xy_23
	ld c,00fh
	ld d,008h
la27dh:
	push hl
	push de
	push bc
	ld a,d
	dec a
	ld de,inc_xy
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
	inc h
	jr z,$+46
	inc l
	inc l
	inc l
	jr z,la2d1h
	ld e,0ffh
	call box_0f
	call xy_23
	ld a,0ffh
	jp add_hgt
; A2BAh. Adds 3 to H after loading bytes 2 and 3.
h_plus3:
	call xy_23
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
	call xy_23
	ld a,l
	add a,003h
	ld l,a
	call page_x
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
	call go_k0b
	pop ix
	pop bc
	ld a,(ix+001h)
	dec a
	jr z,set_e7
	cp 003h
	jr z,set_e7
la340h:
	ld de,00010h
	add ix,de
	djnz la327h
	ret
; A348h. Stores 1 at CAE7h.
set_e7:
	ld a,001h
	ld (0cae7h),a
	push ix
	pop hl
	ld (0cae8h),hl
	ret
; A354h. IX is the word at CAE8h.
ix_e8:
	ld ix,(0cae8h)
	call go_k0b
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
	call nc,sla2b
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
	ld a,(discard_mode)
	and a
	ret nz
	ld a,(ix+004h)
	ld c,a
	and a
	jr nz,id_11
	scf
	ret
; A3A7h. Subtracts 11h from active_id and compares it with 0Ch.
id_11:
	ld a,(0cb21h)
	sub 011h
	cp 00ch
	ret nc
	cp 003h
	jr c,inc_ab
	sub 002h
	cp c
	jr nz,ret_ncb
	scf
	ret
; A3BAh. Clears carry and returns.
ret_ncb:
	or a
	ret
; A3BCh. Increments A and doubles it.
inc_ab:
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
	call p,hl_12c
	xor c
	call z_09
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
	call bit7_a
	jp la887h
; A40Fh. Loads bytes 2 and 3 into DE and calls 07D66h.
to_d66:
	call xy_23
	ex de,hl
	call 07d66h
	call 06c33h
	jp rr_08b
; A41Ch. Dispatches byte 1.
go_st1b:
	ld a,(ix+001h)
	call dispatch_a
	inc l
la423h:
	and h
	adc a,b
	and h
	jp hl_12c
	xor c
	add a,e
	and h
	call z_09
	ret nc
	ld (ix+00ah),014h
	call c_cde
	call xy_23
	ld c,(ix+007h)
	ld b,(ix+008h)
	ld de,0c8d8h
; A443h. Masks vram_page to 3 and jumps to 04767h.
page_03:
	ld a,(0ca42h)
	and 003h
	jp hmmm
; A44Bh. Byte 9 clear sets carry.
z_09:
	ld a,(ix+009h)
	and a
	scf
	ret nz
	ld a,(0cb31h)
	and a
	ret nz
	call nz_4bf
	ret nc
	call bc_0101
	ret nz
	call xy_23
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
	jp nc,rr_08b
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
	call xy_23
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
	jr nz,nz_dir
	ld a,(0ca5fh)
	and a
	jr nz,nz_dir
la4d8h:
	dec (ix+00ah)
	jr nz,nz_dir
	ld (ix+006h),000h
	call c_229
	ld (ix+001h),004h
	ld a,(ix+005h)
	ld hl,0d580h
	call add_hl_a
	ld (hl),000h
	ret
; A4F4h. Calls the dir step and returns when that is NZ.
nz_dir:
	call bc_0101
	ret nz
	call xy_23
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
	ld bc,00101h
la517h:
	ld a,(0cb0eh)
	sub b
	ret nz
	ld a,(0ca08h)
	and c
	jr z,a_one
	xor a
	ret
; A524h. A is 1 and it returns.
a_one:
	ld a,001h
	and a
	ret
; A528h. BC is 0202h.
bc_0202:
	ld bc,00202h
	jr la517h
; A52Dh. BC is 0304h.
bc_0304:
	ld bc,00304h
	jr la517h
; A532h. BC is 0408h.
bc_0408:
	ld bc,00408h
	jr la517h
; A537h. Calls 04229h. Byte 0 of 0Bh takes the other path.
c_229:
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
	jr z,bc_0408
	dec (hl)
	and (hl)
	xor e
	xor c
	call bc_0202
	ret nz
	call sub_pos
	ret nc
	ld a,(ix+005h)
	call bit7_a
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
	jr nz,c_cde
	ld a,(0cb31h)
	and a
	ret nz
	call bc_0202
	ret nz
	call nz_4bf
	ret nc
	call sub_pos
	ret nc
; A5C6h. Byte 5 selects the routine at ACDEh.
c_cde:
	ld a,(ix+005h)
	call bit7_a
	xor a
	ld (ix+006h),a
	ld (ix+009h),a
	call hl_c0d4
	call la887h
	jp 06a4ch
; A5DCh. HL is C0D4h. BC is 402Ch.
hl_c0d4:
	ld hl,0c0d4h
	ld bc,0402ch
	ld d,000h
	jr la624h
; A5E6h. Compares pos0 with L from bytes 2 and 3.
sub_pos:
	call xy_23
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
	jr nc,rr_08
	inc (ix+006h)
	inc (ix+006h)
	call xy_23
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
	call bc_0202
	ret nz
	call xy_23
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
	call bc_0304
	ret nz
	call nz_4bf
	ret nc
	call xy_23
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
	call c_cde
	ld b,006h
	ld de,0c8d8h
	call xy_23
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
	jr nc,z_add
	inc (ix+006h)
	call xy_23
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
	call page_sh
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
	call xy_23
	xor a
	call add_hgt
	jp la887h
; A6EBh. Adds A to H.
add_hgt:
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
	call bc_0304
	ret nz
	call xy_23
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
	call bc_0408
	ret nz
	call nz_4bf
	ret nc
	call xy_23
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
	call c_cde
	call xy_23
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
	jr nc,dec_hgt
	inc (ix+006h)
	call xy_23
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
	call page_sh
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
	call xy_23
	dec h
	ld a,0ffh
	call add_hgt
	jp la887h
; A7B8h. Calls the 0408h step and returns when that is NZ.
nz_48:
	call bc_0408
	ret nz
	call xy_23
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
	call p,hl_12c
	xor c
	call z_09
	ret nc
	call c_cde
la7e9h:
	call xy_23
	ld b,(ix+008h)
	srl b
	ld c,(ix+007h)
	push hl
	push bc
	ld de,0c8d8h
	call page_03
	pop bc
	pop hl
	ld a,h
	add a,b
	ld h,a
	ld de,0e8d8h
	jp page_03
; A807h. Shifts byte 8 right into C.
srl_08:
	ld a,(ix+008h)
	srl a
	ld c,a
	ld a,(ix+006h)
	add a,a
	ld b,a
	cp c
	jr nc,rr_08b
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
	call sub_cb
	pop bc
	pop de
	ld a,(0d8e1h)
	ld l,a
	ld a,(0d8e2h)
	add a,b
	ld h,a
; A84Ch. B becomes C minus B.
sub_cb:
	ld a,c
	sub b
	ld b,a
	ld a,(0d8e0h)
	ld c,a
; A853h. Masks vram_page to 3 and shifts it left.
page_sh:
	ld a,(0ca42h)
	and 003h
	rlca
	rlca
	rlca
	rlca
	jp lmmm
; A85Fh. Rotates byte 8 right twice.
rr_08b:
	ld a,(ix+008h)
	rrca
	rrca
	rrca
	and 01fh
	ld b,a
	ld a,(ix+007h)
	sub 004h
la86dh:
	call xy_23
	call l_sub8
	ld a,(ix+001h)
	cp 004h
	jr nz,la887h
	ld a,(ix+000h)
	cp 013h
	jr z,clr_st1
	sub 00bh
	cp 002h
	jr c,clr_st1
la887h:
	inc (ix+001h)
	ret
; A88Bh. Clears byte 1 and returns.
clr_st1:
	ld (ix+001h),000h
	ret
; A890h. L becomes L plus A, minus 8.
l_sub8:
	add a,l
	sub 008h
	ld l,a
	call map_addr
	push hl
	push bc
	call cp_04f
	pop bc
	pop hl
	ld a,018h
	call add_hl_a
	call cp_04f
la8a6h:
	ld a,(ix+009h)
	and a
	ret z
	xor a
	ld (0cb3ch),a
	ret
; A8B0h. Byte 1 of 4 selects A of 80h.
cp_04f:
	ld a,(ix+001h)
	cp 004h
	ld a,080h
	jr z,la8bah
	xor a
la8bah:
	ld (hl),a
	inc hl
	djnz cp_04f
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
	jp nz,c_cde
	ld a,(0cb31h)
	and a
	ret nz
	call bc_0202
	ret nz
	call nz_4bf
	ret nc
	call xy_23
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
	jp c_cde
; A8FEh. Shifts byte 8 right into B.
srl_b8:
	ld b,(ix+008h)
	srl b
	ld a,(ix+006h)
	cp b
	jp nc,rr_08
	inc (ix+006h)
	inc (ix+006h)
	ld a,b
	sub (ix+006h)
	call xy_23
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
	call p,hl_12c
	xor c
	call z_09
	ret nc
	call c_cde
	jp la7e9h
; A938h. Shifts byte 8 right into C.
srl_c8:
	ld a,(ix+008h)
	srl a
	ld c,a
	ld a,(ix+006h)
	ld b,a
	cp c
	jp nc,rr_08b
	inc (ix+006h)
	push bc
	call sav_xy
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
	push bc
	call xy_23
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
	call z_breg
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
	call z_breg
	inc b
	inc l
	inc e
	dec c
	jr nz,la990h
	ret
; A99Ah. Returns when B is 0.
z_breg:
	ld a,b
	and a
	ret z
	rla
	ret c
	push hl
	push de
	push bc
	ld c,001h
	call page_sh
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
	ld hl,scene_tab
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
	call ex_dehl
	push af
	push bc
	ld a,(hl)
	and 03fh
	ld hl,0ca4ah
	cp (hl)
	jr z,c_bb9
	push bc
	call 08d5bh
	pop bc
	call pg_12
	call 05afeh
	jr laa0bh
; AA08h. Calls the pager check, then 07BAAh and 08D4Bh.
c_bb9:
	call pg_12
laa0bh:
	call 07baah
	call 08d4bh
	pop bc
	pop af
	call b_froma
	call 08d37h
	ld a,(0ca4ah)
	cp 00ch
	jr z,scr_06f
	cp 00dh
	jr z,scr_02f
	cp 004h
	jr nz,laa5ch
	ld a,(0ca4bh)
	cp 009h
	jr z,z_phase
	ld bc,00000h
	cp 011h
	jr z,laa4dh
	cp 006h
	jr z,nz_8c
	ld bc,00001h
	cp 016h
	jr z,laa4dh
	ld bc,00100h
	cp 007h
	jr nz,laa5ch
	call nz_94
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
	ld a,(0ca5fh)
	and a
	ret z
	call 059efh
	call 07ba1h
	jr laa5ch
; AA6Ch. screen_id of 6 joins the phase check.
scr_06f:
	ld a,(0ca4bh)
	cp 006h
	jr z,z_phase
	cp 003h
	jr nz,laa5ch
	call 06b99h
	jr laa5ch
; AA7Ch. screen_id other than 2 takes the other path.
scr_02f:
	ld a,(0ca4bh)
	cp 002h
	jr nz,laa5ch
	jr z_phase
; AA85h. Calls the D694h check and leaves when that is NZ.
nz_8c:
	call nz_94
	jr nz,laa5ch
	jr laa4dh
; AA8Ch. Returns when D694h is set.
nz_94:
	ld a,(0d694h)
	and a
	ret nz
	ld a,(0d67ch)
	and a
	ret nz
	ld a,(0d7d4h)
	and 010h
	jr z,or_bit0
	xor a
	ret
; AA9Fh. Sets bit 0 of A and returns.
or_bit0:
	or 001h
	ret
; AAA2h. B becomes A. D881h of FFh takes the other path.
b_froma:
	ld b,a
	ld a,(0d881h)
	inc a
	ret z
	ld a,(0ca4ah)
	cp 012h
	ret nz
	ld a,b
	cp 005h
	jr z,set_a4f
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
	call bit7_a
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
	call ex_dehl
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
	call pg_12
	pop de
	call 0ac3bh
	call call_69e0
	call 08d2ah
	call 08d41h
	call call_67e1
	ld a,(0ca76h)
	cp 002h
	jr z,hl_12c
	cp 026h
	jr z,cell_7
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
	ld hl,0012ch
	ld (0caf7h),hl
	ld a,001h
	ld (0caf6h),a
	ret
; ABB0h. Returns unless cell1 is 7, then jumps to 06AEAh.
cell_7:
	ld a,(0ca51h)
	cp 007h
	ret nz
	jp 06aeah
; ABB9h. Pager 12h with cell 2,8 stores pos0 60h and pos1 70h.
pg_12:
	ld a,(0ca4ah)
	ld c,a
	cp 012h
	jr nz,pick_list
	ld hl,(0ca50h)
	ld a,l
	cp 002h
	jr nz,pick_list
	ld a,h
	cp 008h
	jr nz,pick_list
	ld a,060h
	ld (0cb03h),a
	ld a,070h
	ld (0cb05h),a
	ret
; ABD9h. gfx_id of 0 uses the list at AD0Ch. Any other value uses B1FEh.
pick_list:
	ld a,(0ca76h)
	and a
	ld hl,spawn_gfx_tab-2
	jr nz,labe6h
	ld a,c
	ld hl,spawn_tab
labe6h:
	call lookup_word
	ld a,005h
	call add_hl_a
labeeh:
	ld a,(hl)
	cp b
	jr z,add_pos
	ld a,006h
	call add_hl_a
	jr labeeh
; ABF9h. Adds the looked-up pair to pos0 and pos1.
add_pos:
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
	call ex_dehl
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
	call pg_12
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
	jr z,dn_f6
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
	call ex_dehl
	push bc
	call 07baah
	call 08d4bh
	pop bc
	call pg_12
	jp 08d41h
; ACDEh. Bit 7 of A returns carry. Otherwise the pager selects a D580h byte.
bit7_a:
	ld b,a
	rla
	ret c
	ld a,(0ca4ah)
	ld hl,flag_ids_tab
	call lookup_word
	ld a,b
	ld de,0d580h
	call add_de_a
lacf1h:
	ld a,(hl)
	cp 0ffh
	jr z,st_one
	and 07fh
	cp b
	jr z,bit7_hl
	inc hl
	jr lacf1h
; ACFEh. Bit 7 of the matched byte stores FFh. A clear bit stores 4.
bit7_hl:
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
	ld a,001h
	ld (de),a
	ret
lad0ch:
spawn_tab:
	defw spawn_ad34,spawn_ad3b,spawn_ad8a,spawn_ad9d,spawn_ae88,spawn_af2b,spawn_af92,spawn_afcf
	defw spawn_afe2,spawn_affb,spawn_b002,spawn_b057,spawn_b06a,spawn_b083,spawn_b0a2,spawn_ad89
	defw spawn_ad89,spawn_ad89,spawn_b0af,spawn_b134
spawn_ad34:
	defb 008h,00ah,01ah,050h,001h,000h
	defb 0ffh
spawn_ad3b:
	defb 001h,010h,0b8h,050h,001h,000h
	defb 003h,005h,010h,028h,006h,001h
	defb 004h,003h,068h,020h,003h,002h
	defb 006h,007h,046h,044h,000h,003h
	defb 008h,006h,0b8h,028h,006h,004h
	defb 00dh,007h,046h,034h,006h,005h
	defb 00eh,007h,006h,064h,003h,006h
	defb 00fh,007h,006h,064h,002h,007h
	defb 010h,007h,006h,054h,003h,008h
	defb 012h,002h,0b8h,064h,003h,009h
	defb 013h,002h,0b8h,064h,002h,00ah
	defb 014h,002h,0a0h,054h,003h,00bh
	defb 016h,007h,006h,064h,004h,00ch
spawn_ad89:
	defb 0ffh
spawn_ad8a:
	defb 003h,003h,068h,040h,002h,000h
	defb 005h,004h,020h,07fh,001h,001h
	defb 008h,004h,080h,07fh,001h,002h
	defb 0ffh
spawn_ad9d:
	defb 000h,004h,078h,0bfh,002h,000h
	defb 000h,004h,028h,0bfh,001h,001h
	defb 001h,003h,078h,000h,002h,002h
	defb 001h,003h,028h,000h,001h,003h
	defb 003h,001h,020h,054h,001h,004h
	defb 004h,001h,020h,054h,003h,005h
	defb 005h,001h,000h,044h,001h,006h
	defb 006h,004h,048h,0bfh,001h,007h
	defb 006h,001h,000h,044h,002h,008h
	defb 007h,003h,048h,000h,001h,009h
	defb 007h,001h,020h,024h,004h,00ah
	defb 007h,001h,020h,084h,004h,00bh
	defb 008h,001h,080h,054h,004h,00ch
	defb 009h,001h,080h,054h,004h,00dh
	defb 009h,004h,060h,0bfh,004h,00eh
	defb 009h,001h,000h,024h,002h,00fh
	defb 009h,001h,000h,084h,004h,010h
	defb 00ah,002h,0b8h,044h,001h,011h
	defb 00ah,003h,048h,000h,004h,012h
	defb 00ah,001h,000h,084h,001h,013h
	defb 00bh,002h,0b8h,044h,002h,014h
	defb 00bh,001h,040h,084h,001h,015h
	defb 00ch,002h,0b8h,084h,004h,016h
	defb 00dh,002h,0b8h,024h,002h,017h
	defb 00dh,002h,0b8h,084h,004h,018h
	defb 00dh,001h,000h,024h,001h,019h
	defb 00dh,001h,000h,084h,001h,01ah
	defb 00eh,002h,0b8h,084h,001h,01bh
	defb 00eh,001h,000h,024h,002h,01ch
	defb 011h,002h,0b8h,024h,001h,01dh
	defb 011h,002h,0b8h,084h,001h,01eh
	defb 011h,004h,048h,0bfh,003h,01fh
	defb 012h,002h,0b8h,024h,002h,020h
	defb 012h,003h,048h,000h,003h,021h
	defb 012h,004h,048h,0bfh,001h,022h
	defb 013h,003h,048h,000h,001h,023h
	defb 014h,004h,050h,09fh,002h,024h
	defb 00ch,001h,000h,064h,001h,02eh
	defb 010h,002h,0b8h,064h,001h,02fh
	defb 0ffh
spawn_ae88:
	defb 000h,001h,000h,024h,003h,000h
	defb 000h,004h,060h,0bfh,003h,001h
	defb 001h,003h,060h,000h,003h,002h
	defb 004h,00bh,040h,024h,000h,003h
	defb 004h,00ch,040h,064h,0ffh,004h
	defb 005h,002h,0b8h,024h,003h,005h
	defb 005h,001h,020h,054h,004h,006h
	defb 006h,004h,028h,0bfh,004h,007h
	defb 007h,003h,028h,000h,004h,008h
	defb 008h,004h,048h,09fh,001h,009h
	defb 009h,013h,000h,094h,001h,00ah
	defb 00ah,004h,068h,03fh,001h,00bh
	defb 00ah,003h,068h,080h,001h,00ch
	defb 00bh,004h,048h,0bfh,004h,00dh
	defb 00ch,003h,048h,000h,004h,00eh
	defb 00dh,004h,068h,0bfh,003h,00fh
	defb 00eh,003h,068h,000h,003h,010h
	defb 00eh,002h,0b8h,094h,001h,011h
	defb 00fh,004h,068h,03fh,002h,012h
	defb 011h,001h,080h,024h,005h,013h
	defb 011h,001h,000h,084h,006h,014h
	defb 013h,001h,040h,064h,006h,015h
	defb 014h,001h,080h,094h,006h,016h
	defb 016h,002h,0b8h,084h,006h,017h
	defb 016h,00dh,080h,028h,000h,018h
	defb 016h,00dh,040h,028h,000h,019h
	defb 016h,00dh,040h,088h,000h,01ah
	defb 0ffh
spawn_af2b:
	defb 000h,003h,048h,020h,004h,000h
	defb 000h,004h,048h,0bfh,005h,001h
	defb 001h,009h,082h,034h,001h,002h
	defb 001h,003h,048h,000h,005h,003h
	defb 001h,009h,062h,094h,004h,004h
	defb 001h,009h,002h,054h,002h,005h
	defb 002h,009h,082h,034h,002h,006h
	defb 002h,009h,002h,094h,004h,007h
	defb 003h,004h,060h,03fh,005h,008h
	defb 004h,002h,0b8h,054h,002h,009h
	defb 005h,009h,062h,074h,003h,00ah
	defb 005h,009h,002h,034h,005h,00bh
	defb 006h,003h,040h,020h,005h,00ch
	defb 006h,003h,028h,0a0h,006h,00dh
	defb 007h,009h,082h,010h,001h,00eh
	defb 007h,002h,040h,094h,001h,00fh
	defb 008h,009h,022h,074h,004h,010h
	defb 0ffh
spawn_af92:
	defb 002h,001h,000h,064h,001h,000h
	defb 007h,002h,0b8h,064h,001h,001h
	defb 007h,001h,000h,064h,004h,002h
	defb 00ch,002h,0b8h,064h,004h,003h
	defb 00dh,001h,000h,054h,001h,004h
	defb 010h,002h,0b8h,054h,001h,005h
	defb 01dh,001h,020h,024h,003h,006h
	defb 01dh,001h,020h,084h,002h,007h
	defb 021h,001h,080h,094h,003h,008h
	defb 022h,001h,080h,024h,001h,009h
	defb 0ffh
spawn_afcf:
	defb 004h,002h,0b8h,064h,004h,000h
	defb 009h,009h,042h,064h,002h,001h
	defb 00ch,009h,042h,044h,002h,002h
	defb 0ffh
spawn_afe2:
	defb 000h,015h,002h,014h,006h,000h
	defb 002h,002h,0b8h,014h,006h,001h
	defb 009h,015h,002h,054h,005h,002h
	defb 00ah,002h,0b8h,054h,005h,003h
	defb 0ffh
spawn_affb:
	defb 001h,00ah,01ah,050h,004h,000h
	defb 0ffh
spawn_b002:
	defb 000h,002h,0b8h,044h,006h,000h
	defb 005h,011h,000h,060h,007h,001h
	defb 00bh,008h,0b8h,060h,007h,002h
	defb 010h,012h,000h,060h,008h,003h
	defb 015h,008h,0b8h,060h,008h,004h
	defb 015h,009h,042h,044h,008h,005h
	defb 00dh,009h,082h,054h,008h,006h
	defb 00dh,009h,002h,094h,001h,007h
	defb 00fh,009h,002h,014h,002h,008h
	defb 012h,009h,002h,074h,008h,009h
	defb 014h,009h,022h,014h,004h,00ah
	defb 016h,004h,060h,05fh,004h,00bh
	defb 016h,002h,030h,084h,001h,00ch
	defb 017h,009h,042h,074h,008h,00dh
	defb 0ffh
spawn_b057:
	defb 001h,002h,0b8h,054h,004h,000h
	defb 006h,001h,000h,044h,006h,001h
	defb 008h,001h,040h,064h,007h,002h
	defb 0ffh
spawn_b06a:
	defb 003h,001h,000h,064h,007h,000h
	defb 004h,001h,080h,024h,004h,001h
	defb 005h,001h,080h,084h,001h,002h
	defb 006h,002h,0b8h,064h,007h,003h
	defb 0ffh
spawn_b083:
	defb 000h,001h,000h,064h,007h,000h
	defb 001h,001h,080h,084h,006h,001h
	defb 002h,002h,0b8h,064h,007h,002h
	defb 002h,001h,080h,034h,003h,003h
	defb 004h,001h,080h,024h,006h,004h
	defb 0ffh
spawn_b0a2:
	defb 003h,001h,000h,064h,0ffh,000h
	defb 004h,002h,0b8h,064h,0ffh,001h
	defb 0ffh
spawn_b0af:
	defb 000h,001h,020h,054h,003h,000h
	defb 001h,001h,000h,034h,0ffh,001h
	defb 001h,004h,040h,0bfh,0ffh,002h
	defb 002h,003h,040h,020h,0ffh,003h
	defb 002h,004h,040h,09fh,0ffh,004h
	defb 003h,003h,040h,020h,0ffh,005h
	defb 003h,002h,0a0h,054h,003h,006h
	defb 003h,004h,040h,09fh,001h,007h
	defb 003h,005h,000h,048h,004h,008h
	defb 004h,003h,050h,020h,001h,009h
	defb 005h,001h,040h,084h,005h,00ah
	defb 006h,002h,0b8h,034h,0ffh,00bh
	defb 006h,001h,040h,024h,000h,00ch
	defb 006h,001h,040h,084h,003h,00dh
	defb 007h,001h,040h,024h,004h,00eh
	defb 008h,006h,0b8h,048h,004h,00fh
	defb 009h,002h,0b8h,084h,002h,010h
	defb 00ah,002h,0b8h,024h,000h,011h
	defb 00ah,002h,0b8h,084h,004h,012h
	defb 00ah,001h,000h,044h,0ffh,013h
	defb 00bh,002h,0b8h,024h,001h,014h
	defb 00ch,002h,0b8h,044h,0ffh,015h
	defb 0ffh
spawn_b134:
	defb 003h,001h,000h,084h,0ffh,000h
	defb 004h,002h,0b8h,084h,0ffh,001h
	defb 004h,001h,000h,094h,009h,002h
	defb 005h,002h,0b8h,094h,009h,003h
	defb 005h,00dh,010h,048h,000h,004h
	defb 0ffh
flag_ids_tab:
	defw flag_ids_b180,flag_ids_b17b,flag_ids_b181,flag_ids_b188,flag_ids_b1a0,flag_ids_b1a7,flag_ids_b1c6,flag_ids_b180
	defw flag_ids_b1cb,flag_ids_b1cf,flag_ids_b1d0,flag_ids_b1d9,flag_ids_b1dc,flag_ids_b1e1,flag_ids_b1e4,flag_ids_b1e6
	defw flag_ids_b1e6,flag_ids_b1e6,flag_ids_b1ea,flag_ids_b1e7
flag_ids_b17b:
	defb 006h,007h,009h,00ah,00ch
flag_ids_b180:
	defb 0ffh
flag_ids_b181:
	defb 000h,081h,002h,003h,084h,005h,0ffh
flag_ids_b188:
	defb 084h,005h,088h,00ah,00dh,013h,094h,099h,09ah,01bh,09ch,09dh,09eh,09fh,0a0h,0a1h
	defb 022h,023h,0a4h,0a5h,026h,028h,0adh,0ffh
flag_ids_b1a0:
	defb 00dh,00eh,014h,095h,017h,0a4h,0ffh
flag_ids_b1a7:
	defb 000h,001h,002h,003h,004h,005h,086h,007h,008h,009h,00ah,00bh,00ch,00dh,08eh,00fh
	defb 010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,01ah,09bh,01ch,01dh,0ffh
flag_ids_b1c6:
	defb 000h,001h,002h,003h,0ffh
flag_ids_b1cb:
	defb 080h,081h,082h,083h
flag_ids_b1cf:
	defb 0ffh
flag_ids_b1d0:
	defb 008h,089h,08bh,08ch,017h,098h,099h,09ah,0ffh
flag_ids_b1d9:
	defb 002h,003h,0ffh
flag_ids_b1dc:
	defb 001h,002h,004h,005h,0ffh
flag_ids_b1e1:
	defb 001h,005h,0ffh
flag_ids_b1e4:
	defb 080h,081h
flag_ids_b1e6:
	defb 0ffh
flag_ids_b1e7:
	defb 080h,081h,0ffh
flag_ids_b1ea:
	defb 080h,085h,086h,087h,089h,08ah,08ch,08dh,08eh,090h,091h,092h,094h,096h,097h,098h
	defb 099h,09ah,09bh,09ch,09dh,0ffh
spawn_gfx_tab:
	defw spawn_b272,spawn_b279,spawn_b280,spawn_b287,spawn_b2ac,spawn_b2b3,spawn_b2c0,spawn_b2c7
	defw spawn_b2ce,spawn_b2d5,spawn_b2dc,spawn_b2e3,spawn_b2f0,spawn_b2f7,spawn_b2fe,spawn_b311
	defw spawn_b318,spawn_b31f,spawn_b326,spawn_b32d,spawn_b334,spawn_b33b,spawn_b342,spawn_b349
	defw spawn_b356,spawn_b35d,spawn_b364,spawn_b36b,spawn_b372,spawn_b379,spawn_b380,spawn_b387
	defw spawn_b38e,spawn_b395,spawn_b39c,spawn_b3a3,spawn_b3aa,spawn_b3b1,spawn_b3be,spawn_b3c5
	defw spawn_b3cc,spawn_b3eb,spawn_b3f2,spawn_b3f9,spawn_b400,spawn_b413,spawn_b41a,spawn_b421
	defw spawn_b428,spawn_b453,spawn_b45a,spawn_b461,spawn_b468,spawn_b46f,spawn_b476,spawn_b47d
	defw spawn_b4ae
spawn_b272:
	defb 000h,004h,048h,09fh,003h,00dh
	defb 0ffh
spawn_b279:
	defb 000h,002h,0b8h,044h,000h,00eh
	defb 0ffh
spawn_b280:
	defb 000h,002h,098h,054h,006h,00fh
	defb 0ffh
spawn_b287:
	defb 000h,004h,048h,09fh,006h,010h
	defb 001h,002h,098h,054h,003h,011h
	defb 001h,003h,048h,020h,006h,012h
	defb 001h,004h,048h,09fh,009h,013h
	defb 001h,007h,026h,054h,003h,014h
	defb 002h,003h,048h,020h,009h,015h
	defb 0ffh
spawn_b2ac:
	defb 000h,004h,048h,09fh,002h,003h
	defb 0ffh
spawn_b2b3:
	defb 000h,003h,048h,020h,001h,004h
	defb 001h,003h,048h,020h,001h,005h
	defb 0ffh
spawn_b2c0:
	defb 000h,002h,098h,054h,001h,025h
	defb 0ffh
spawn_b2c7:
	defb 000h,002h,098h,054h,003h,026h
	defb 0ffh
spawn_b2ce:
	defb 000h,002h,098h,054h,004h,027h
	defb 0ffh
spawn_b2d5:
	defb 000h,002h,098h,054h,004h,028h
	defb 0ffh
spawn_b2dc:
	defb 000h,002h,098h,054h,004h,029h
	defb 0ffh
spawn_b2e3:
	defb 000h,002h,098h,054h,004h,02ah
	defb 000h,001h,020h,054h,004h,02bh
	defb 0ffh
spawn_b2f0:
	defb 000h,002h,0b8h,054h,001h,02ch
	defb 0ffh
spawn_b2f7:
	defb 000h,003h,048h,020h,002h,02dh
	defb 0ffh
spawn_b2fe:
	defb 000h,002h,0b8h,044h,004h,01fh
	defb 000h,003h,048h,000h,001h,020h
	defb 000h,004h,048h,0bfh,001h,021h
	defb 0ffh
spawn_b311:
	defb 000h,003h,048h,020h,002h,022h
	defb 0ffh
spawn_b318:
	defb 000h,003h,048h,020h,001h,023h
	defb 0ffh
spawn_b31f:
	defb 000h,002h,098h,064h,006h,024h
	defb 0ffh
spawn_b326:
	defb 000h,002h,098h,064h,006h,025h
	defb 0ffh
spawn_b32d:
	defb 000h,002h,098h,064h,005h,026h
	defb 0ffh
spawn_b334:
	defb 000h,00eh,07ch,028h,000h,027h
	defb 0ffh
spawn_b33b:
	defb 000h,00eh,07ch,028h,000h,028h
	defb 0ffh
spawn_b342:
	defb 000h,00eh,07ch,028h,000h,029h
	defb 0ffh
spawn_b349:
	defb 000h,002h,0b8h,064h,000h,01bh
	defb 001h,002h,0b8h,064h,0ffh,01ch
	defb 0ffh
spawn_b356:
	defb 000h,002h,098h,054h,001h,012h
	defb 0ffh
spawn_b35d:
	defb 000h,002h,098h,054h,004h,013h
	defb 0ffh
spawn_b364:
	defb 000h,002h,098h,054h,002h,014h
	defb 0ffh
spawn_b36b:
	defb 000h,002h,098h,054h,004h,015h
	defb 0ffh
spawn_b372:
	defb 000h,003h,048h,020h,005h,016h
	defb 0ffh
spawn_b379:
	defb 000h,002h,098h,054h,003h,017h
	defb 0ffh
spawn_b380:
	defb 000h,002h,098h,054h,005h,018h
	defb 0ffh
spawn_b387:
	defb 000h,004h,048h,09fh,005h,019h
	defb 0ffh
spawn_b38e:
	defb 000h,004h,048h,09fh,006h,01ah
	defb 0ffh
spawn_b395:
	defb 000h,002h,098h,054h,001h,01bh
	defb 0ffh
spawn_b39c:
	defb 000h,001h,020h,054h,001h,01ch
	defb 0ffh
spawn_b3a3:
	defb 000h,002h,098h,054h,004h,01dh
	defb 0ffh
spawn_b3aa:
	defb 000h,004h,048h,09fh,005h,011h
	defb 0ffh
spawn_b3b1:
	defb 000h,002h,0b8h,054h,003h,00ah
	defb 001h,002h,0b8h,054h,001h,00bh
	defb 0ffh
spawn_b3be:
	defb 000h,002h,098h,054h,003h,00ch
	defb 0ffh
spawn_b3c5:
	defb 000h,002h,098h,054h,002h,00dh
	defb 0ffh
spawn_b3cc:
	defb 000h,002h,0b8h,074h,002h,003h
	defb 000h,004h,068h,0bfh,003h,004h
	defb 000h,001h,000h,054h,001h,005h
	defb 001h,003h,068h,000h,003h,006h
	defb 002h,002h,0b8h,054h,001h,007h
	defb 0ffh
spawn_b3eb:
	defb 000h,002h,0b8h,054h,002h,008h
	defb 0ffh
spawn_b3f2:
	defb 000h,002h,098h,054h,001h,016h
	defb 0ffh
spawn_b3f9:
	defb 000h,002h,098h,054h,002h,017h
	defb 0ffh
spawn_b400:
	defb 000h,002h,0b8h,054h,008h,018h
	defb 001h,003h,048h,000h,004h,019h
	defb 001h,001h,000h,054h,001h,01ah
	defb 0ffh
spawn_b413:
	defb 000h,002h,0b8h,054h,008h,01bh
	defb 0ffh
spawn_b41a:
	defb 000h,002h,098h,054h,004h,01ch
	defb 0ffh
spawn_b421:
	defb 000h,002h,098h,054h,008h,015h
	defb 0ffh
spawn_b428:
	defb 000h,002h,0b8h,054h,008h,00eh
	defb 000h,001h,000h,054h,008h,00fh
	defb 001h,004h,060h,0bfh,006h,010h
	defb 002h,002h,0b8h,054h,008h,011h
	defb 002h,003h,060h,000h,006h,012h
	defb 002h,004h,060h,0bfh,007h,013h
	defb 003h,003h,060h,000h,007h,014h
	defb 0ffh
spawn_b453:
	defb 000h,002h,0b8h,054h,007h,003h
	defb 0ffh
spawn_b45a:
	defb 000h,002h,098h,054h,004h,004h
	defb 0ffh
spawn_b461:
	defb 000h,002h,098h,054h,001h,005h
	defb 0ffh
spawn_b468:
	defb 000h,002h,098h,054h,006h,005h
	defb 0ffh
spawn_b46f:
	defb 000h,002h,098h,054h,003h,006h
	defb 0ffh
spawn_b476:
	defb 000h,002h,098h,054h,006h,007h
	defb 0ffh
spawn_b47d:
	defb 000h,002h,0b8h,024h,005h,016h
	defb 000h,002h,0b8h,084h,000h,017h
	defb 000h,001h,000h,024h,002h,018h
	defb 000h,001h,000h,084h,000h,019h
	defb 001h,002h,0b8h,024h,003h,01ah
	defb 001h,002h,0b8h,084h,004h,01bh
	defb 001h,001h,000h,024h,004h,01ch
	defb 001h,001h,000h,084h,001h,01dh
	defb 0ffh
spawn_b4ae:
	defb 000h,014h,098h,028h,000h,005h
	defb 0ffh
scene_tab:
	defw scene_b4dd,scene_b4e1,scene_b524,scene_b537,scene_b5c8,scene_b647,scene_b6a2,scene_b6cd
	defw scene_b6e9,scene_b6f6,scene_b6fa,scene_b752,scene_b75f,scene_b772,scene_b78b,scene_b523
	defw scene_b523,scene_b523,scene_b792,scene_b7ed
scene_b4dd:
	defb 001h,017h,000h
	defb 0ffh
scene_b4e1:
	defb 000h,047h,000h
	defb 001h,029h,004h
	defb 041h,017h,00dh
	defb 042h,017h,00eh
	defb 001h,019h,001h
	defb 043h,017h,00fh
	defb 001h,055h,009h
	defb 001h,056h,00ah
	defb 044h,017h,011h
	defb 001h,045h,006h
	defb 001h,046h,007h
	defb 044h,017h,014h
	defb 007h,019h,000h
	defb 081h,025h,002h
	defb 081h,027h,003h
	defb 081h,039h,005h
	defb 0c4h,017h,012h
	defb 081h,047h,008h
	defb 0c4h,016h,010h
	defb 0c4h,018h,015h
	defb 081h,057h,00bh
	defb 0c4h,017h,013h
scene_b523:
	defb 0ffh
scene_b524:
	defb 045h,017h,003h
	defb 046h,017h,004h
	defb 046h,027h,005h
	defb 082h,036h,000h
	defb 082h,038h,001h
	defb 082h,048h,002h
	defb 0ffh
scene_b537:
	defb 003h,018h,002h
	defb 003h,018h,003h
	defb 003h,017h,000h
	defb 003h,017h,001h
	defb 047h,017h,025h
	defb 048h,017h,026h
	defb 003h,037h,011h
	defb 003h,029h,009h
	defb 003h,038h,014h
	defb 003h,028h,007h
	defb 04bh,017h,029h
	defb 04ch,017h,02ah
	defb 049h,017h,027h
	defb 04ah,017h,028h
	defb 003h,037h,012h
	defb 003h,046h,017h
	defb 003h,046h,018h
	defb 003h,027h,006h
	defb 003h,036h,00eh
	defb 003h,047h,01bh
	defb 003h,028h,008h
	defb 04dh,017h,02ch
	defb 04ch,017h,02bh
	defb 003h,036h,00fh
	defb 003h,036h,010h
	defb 003h,056h,01dh
	defb 003h,056h,01eh
	defb 003h,037h,013h
	defb 003h,057h,020h
	defb 003h,046h,019h
	defb 003h,046h,01ah
	defb 003h,057h,021h
	defb 003h,047h,01ch
	defb 003h,056h,01fh
	defb 003h,058h,023h
	defb 003h,057h,022h
	defb 04eh,017h,02dh
	defb 083h,025h,004h
	defb 083h,026h,005h
	defb 083h,035h,00ch
	defb 083h,036h,00dh
	defb 083h,029h,00ah
	defb 083h,029h,00bh
	defb 083h,039h,016h
	defb 083h,038h,015h
	defb 083h,059h,024h
	defb 003h,049h,02fh
	defb 003h,039h,02eh
	defb 0ffh
scene_b5c8:
	defb 004h,025h,005h
	defb 004h,016h,002h
	defb 004h,015h,001h
	defb 058h,017h,01bh
	defb 058h,018h,01ch
	defb 004h,015h,000h
	defb 04fh,017h,01fh
	defb 004h,027h,008h
	defb 004h,026h,007h
	defb 051h,017h,023h
	defb 004h,039h,011h
	defb 04fh,017h,020h
	defb 04fh,017h,021h
	defb 004h,037h,00eh
	defb 004h,036h,00dh
	defb 004h,039h,010h
	defb 004h,038h,00fh
	defb 004h,029h,00ah
	defb 050h,017h,022h
	defb 054h,017h,026h
	defb 004h,057h,017h
	defb 052h,017h,024h
	defb 053h,017h,025h
	defb 004h,047h,014h
	defb 055h,017h,027h
	defb 056h,017h,028h
	defb 057h,017h,029h
	defb 084h,019h,003h
	defb 084h,019h,004h
	defb 084h,025h,006h
	defb 0cfh,027h,01fh
	defb 084h,025h,006h
	defb 084h,035h,00bh
	defb 084h,035h,00ch
	defb 084h,045h,012h
	defb 084h,028h,009h
	defb 084h,049h,015h
	defb 084h,055h,016h
	defb 084h,047h,013h
	defb 084h,057h,018h
	defb 084h,057h,019h
	defb 084h,057h,01ah
	defb 0ffh
scene_b647:
	defb 065h,017h,011h
	defb 005h,027h,003h
	defb 059h,017h,012h
	defb 005h,026h,001h
	defb 05ah,017h,013h
	defb 005h,037h,009h
	defb 05bh,017h,014h
	defb 05ch,017h,015h
	defb 05dh,017h,016h
	defb 005h,027h,005h
	defb 05eh,017h,017h
	defb 05fh,017h,018h
	defb 060h,017h,019h
	defb 061h,017h,01ah
	defb 062h,017h,01bh
	defb 063h,017h,01ch
	defb 064h,017h,01dh
	defb 085h,026h,000h
	defb 085h,027h,002h
	defb 085h,027h,004h
	defb 085h,028h,006h
	defb 085h,028h,007h
	defb 085h,036h,008h
	defb 085h,038h,00ah
	defb 085h,038h,00bh
	defb 085h,046h,00ch
	defb 085h,046h,00dh
	defb 085h,047h,00eh
	defb 085h,047h,00fh
	defb 085h,048h,010h
	defb 0ffh
scene_b6a2:
	defb 006h,037h,001h
	defb 006h,027h,000h
	defb 006h,047h,003h
	defb 006h,037h,002h
	defb 006h,058h,005h
	defb 006h,048h,004h
	defb 067h,017h,00ch
	defb 068h,017h,00dh
	defb 066h,016h,00ah
	defb 066h,017h,00bh
	defb 086h,0c5h,008h
	defb 086h,0c6h,009h
	defb 086h,0b6h,006h
	defb 086h,0b6h,007h
	defb 0ffh
scene_b6cd:
	defb 001h,059h,00ch
	defb 069h,017h,003h
	defb 06ah,017h,008h
	defb 087h,029h,001h
	defb 0e9h,018h,006h
	defb 0e9h,027h,007h
	defb 0e9h,017h,004h
	defb 0e9h,017h,005h
	defb 087h,045h,002h
	defb 0ffh
scene_b6e9:
	defb 008h,027h,001h
	defb 008h,017h,000h
	defb 008h,067h,003h
	defb 008h,057h,002h
	defb 0ffh
scene_b6f6:
	defb 00bh,027h,000h
	defb 0ffh
scene_b6fa:
	defb 00bh,046h,001h
	defb 00ah,044h,002h
	defb 00ah,034h,001h
	defb 00ah,064h,004h
	defb 00ah,054h,003h
	defb 071h,017h,00eh
	defb 070h,017h,015h
	defb 06bh,017h,016h
	defb 06ch,017h,017h
	defb 06dh,017h,018h
	defb 06fh,017h,01ch
	defb 06dh,027h,019h
	defb 06dh,027h,01ah
	defb 06eh,017h,01bh
	defb 08ah,064h,005h
	defb 0f1h,027h,011h
	defb 0f1h,027h,012h
	defb 0f1h,017h,00fh
	defb 0f1h,026h,010h
	defb 0f1h,028h,014h
	defb 0f1h,027h,013h
	defb 08ah,048h,006h
	defb 08ah,048h,007h
	defb 08ah,04ah,008h
	defb 08ah,058h,009h
	defb 08ah,068h,00bh
	defb 08ah,068h,00ch
	defb 08ah,069h,00dh
	defb 08ah,05ah,00ah
	defb 0ffh
scene_b752:
	defb 009h,017h,000h
	defb 00ah,016h,000h
	defb 072h,017h,003h
	defb 08bh,048h,002h
	defb 0ffh
scene_b75f:
	defb 00ch,046h,003h
	defb 073h,017h,004h
	defb 074h,017h,005h
	defb 00ch,036h,000h
	defb 08ch,037h,001h
	defb 08ch,038h,002h
	defb 0ffh
scene_b772:
	defb 00dh,046h,002h
	defb 075h,017h,005h
	defb 00dh,036h,000h
	defb 076h,017h,006h
	defb 077h,017h,007h
	defb 08dh,037h,001h
	defb 08dh,046h,003h
	defb 08dh,048h,004h
	defb 0ffh
scene_b78b:
	defb 00eh,036h,001h
	defb 00eh,026h,000h
	defb 0ffh
scene_b792:
	defb 012h,029h,006h
	defb 012h,037h,00bh
	defb 012h,028h,003h
	defb 012h,027h,002h
	defb 012h,029h,005h
	defb 012h,028h,004h
	defb 012h,019h,000h
	defb 012h,02ah,009h
	defb 012h,039h,00fh
	defb 012h,029h,007h
	defb 078h,017h,016h
	defb 012h,027h,001h
	defb 078h,017h,017h
	defb 078h,018h,01ah
	defb 078h,018h,01bh
	defb 012h,029h,008h
	defb 078h,017h,018h
	defb 078h,017h,019h
	defb 078h,018h,01ch
	defb 012h,057h,015h
	defb 078h,018h,01dh
	defb 012h,047h,013h
	defb 092h,036h,00ah
	defb 092h,037h,00ch
	defb 092h,046h,010h
	defb 092h,047h,011h
	defb 092h,037h,00dh
	defb 092h,038h,00eh
	defb 092h,047h,012h
	defb 092h,048h,014h
	defb 0ffh
scene_b7ed:
	defb 013h,038h,001h
	defb 013h,028h,000h
	defb 013h,048h,003h
	defb 013h,038h,002h
	defb 079h,017h,005h
	defb 093h,048h,004h
	defb 0ffh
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
	jp nc,cell_m7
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
	call de_dc28
	jp lb8b9h
; B833h. DE is DC28h, then it copies the record at HL.
de_dc28:
	ld de,0dc28h
; B836h. C is the count at HL. Each step writes a pair.
cp_pairs:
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
	ld hl,0daa0h
	ld bc,0007fh
	jp fill_with
; B870h. cell0 minus 7, compared with 2.
cell_m7:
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
	call de_dc28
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
	call cp_pairs
	ld a,00fh
	call fill_a0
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
	call scr_m10
	jp nc,086a4h
	ld hl,06aeeh
	call 086d5h
	ld a,(ix+001h)
	ld hl,lb919h
	call 0424eh
	ld a,(ix+001h)
	cp 004h
	ret c
	call scr_m10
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
	call from_48
	xor a
	ld (ix+00dh),a
	ld (ix+00fh),060h
	call unpack_6860
	ld a,007h
	call fill_a0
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
	call c_a14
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
	call c_a14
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
	jr z,clr_busy2
	ld c,(ix+00fh)
	ld a,060h
	sub c
	ld l,a
; B9C1h. DE is 4800h. H and B are 30h. Copies from the other page.
from_48:
	ld de,04800h
	ld h,030h
	ld b,030h
	jp hmmm_from_other
; B9CBh. Clears busy and unpacks 670Eh.
clr_busy2:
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
	call rnd_1f
	call 06b6dh
	call 06b12h
	jp lb968h
; B9FAh. Saves BC and calls the 8 by 8 copy.
c_a14:
	push bc
	call bit3_0e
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
	ld a,(ix+00eh)
	and 008h
	ld hl,02038h
	jr z,lba21h
	ld hl,05058h
lba21h:
	push hl
	ld e,018h
	call l_70
	pop hl
	ld h,l
	ld e,030h
; BA2Bh. L is 70h and BC is 0808h.
l_70:
	ld l,070h
	ld bc,00808h
	ld a,(ix+001h)
	cp 002h
	jr z,d_58
	ld d,040h
	ld a,(0ca42h)
	xor 001h
	rlca
	rlca
	or 002h
	jp hmmm
; BA45h. D is 58h. vram_page is shifted left twice.
d_58:
	ld d,058h
	ld a,(0ca42h)
	rlca
	rlca
	or 002h
	jp hmmm
; BA51h. Calls the screen check, the countdown, and the 08100h path.
trio_b:
	call scr_c10
	call dn_b7
	call nz_0f
	call z_07
	ld a,(ix+00dh)
	ld b,(ix+003h)
	ld c,(ix+005h)
	ld d,(ix+00ah)
	ld e,(ix+00bh)
	ld hl,lbaa4h
	call 0424eh
	call c,msk_0d
	ld a,(ix+018h)
	xor 001h
	ld (ix+018h),a
	ret
; BA7Eh. Byte 0Dh increments and is masked to 7.
msk_0d:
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
	jr nz,clr_c
	ld a,b
	cp l
	ccf
	ret
; BABFh. Clears carry and returns.
clr_c:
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
	jr nz,clr_c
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
	ld a,(ix+007h)
	and a
	jr nz,cp_c0
	ld a,(ix+005h)
	sub 0c0h
	cp 040h
	ret nc
	ld a,(ix+009h)
	rla
	jr c,dn_0b
	inc (ix+00bh)
	ld (ix+005h),000h
	ret
; BB0Dh. Counts byte 0Bh down and stores C0h in byte 5.
dn_0b:
	dec (ix+00bh)
	ld (ix+005h),0c0h
	ret
; BB15h. Byte 3 minus C0h, compared with 40h.
cp_c0:
	ld a,(ix+003h)
	sub 0c0h
	cp 040h
	ret nc
	ld a,(ix+007h)
	rla
	jr c,up_0a
	dec (ix+00ah)
	ld (ix+003h),000h
	ret
; BB2Bh. Counts byte 0Ah up and stores C0h in byte 3.
up_0a:
	inc (ix+00ah)
	ld (ix+003h),0c0h
	ret
; BB33h. Returns carry when screen_id is below 10h.
scr_c10:
	ld a,(0ca4bh)
	cp 010h
	ret c
	call 08100h
	jp z,06af2h
	jp 06c13h
; BB42h. Counts D8B7h down and writes the VDP register.
dn_b7:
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
	dec (ix+01fh)
	ret nz
	call 08100h
	jr nz,rnd_1f
	ld a,(ix+00fh)
	and a
	jr nz,rnd_1f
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
	call 04256h
	and 007h
	add a,004h
	ld (ix+01fh),a
	ret
; BBA4h. 08100h returning NZ clears byte 0Fh.
nz_0f:
	call 08100h
	jr z,lbbadh
	ld (ix+00fh),000h
lbbadh:
	ld a,(ix+00fh)
	and a
	jr z,dn_1f
	dec (ix+00fh)
	ld h,(ix+01eh)
	ld l,(ix+01dh)
	call eq_0c
	ld bc,(0d8b5h)
	add hl,bc
	ex de,hl
	ld h,(ix+01ch)
	ld l,(ix+01bh)
	call eq_0c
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
	jr z,de_3040
	cp 003h
	jr z,de_0040
	cp 004h
	jp z,de_6030
	cp 008h
	jp z,de_4050
	cp 009h
	jp z,de_0020
	ret
; BCD5h. DE is 3040h and BC is 0206h.
de_3040:
	ld de,03040h
	ld bc,00206h
	call c_2a5
	ld de,05030h
	call c_2a5
	ld de,09040h
	call 062a5h
	ld de,03050h
	ld bc,00602h
	call c_2a5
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
	ld de,00040h
	ld bc,00206h
	call c_2a5
	ld de,09060h
	call 062a5h
	ld de,09000h
	ld bc,00402h
	call c_2a5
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
	ld de,06030h
	ld bc,00206h
	call c_2a5
	ld de,00060h
	call 062a5h
	ld de,03060h
	ld bc,00602h
	call c_2a5
	ld de,06050h
	call c_2a5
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
	ld de,04050h
	ld bc,00206h
	call c_2a5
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
	ld de,00020h
	ld bc,00204h
	jr lbd40h
; BDB2h. Saves BC and calls 062A5h.
c_2a5:
	push bc
	call 062a5h
	pop bc
	ret
; BDB8h. IX is D800h. B is 4.
ix_800:
	ld ix,0d800h
	ld b,004h
lbdbeh:
	call z_kind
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
	jr z,clr_cf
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
	jr z,set_bit0
	ld a,(0ca5fh)
	and a
	jr z,set_bit0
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
	jr z,dbl_hl
	dec a
	ld hl,0d449h
	jr z,dbl_hl
	dec a
	ld c,000h
	jr z,lbf57h
	ld c,002h
	jr lbf57h
; BF53h. The byte at HL, minus 1, is doubled into C.
dbl_hl:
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
	cp 00ah
	jr c,sla2
	sub 00ah
	inc b
	jr div_0a
; BFA3h. Shifts B left twice.
sla2:
	sla b
	sla b
; BFA7h. Shifts B left twice more and ORs it into A.
sla2b:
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
	call row_68
	pop af
	and 00fh
	ld de,0d540h
; BFBFh. A times 8, plus 68h, is the row passed to lmmm.
row_68:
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
