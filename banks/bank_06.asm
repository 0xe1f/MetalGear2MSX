; Bank 6 at A000h. page_a000_06 maps this window.
; A000h. The D800h kind must be 1 and cell0 must be 7 or 8. A matching cell within 40h on both axes clears the CB80h kind, hides the sprite at DC18h, and subtracts 8 from field 10h.
hit_d8:
	ld a,(0d800h)
	cp 001h
	ret nz
	ld a,(0ca50h)
	sub 007h
	cp 002h
	ret nc
la00eh:
	ld a,(0d801h)
	cp 003h
	ret c
	ld a,(0d816h)
	and a
	ret z
	ld a,(0cb80h)
	cp 005h
	ret nz
	ld a,(0cb81h)
	cp 003h
	ret nz
	ld hl,(0caebh)
	ld a,l
	call band_lo
	ld c,b
	ld l,a
	ld a,h
	call band_hi
	ld h,a
	ld de,(0ca50h)
	ld a,d
	add a,b
	ld d,a
	ld a,e
	add a,c
	ld e,a
	ld a,(0d80ah)
	cp e
	ret nz
	ld a,(0d80bh)
	cp d
	ret nz
	ld a,(0d803h)
	sub l
	cp 040h
	ret nc
	ld a,(0d805h)
	sub h
	cp 040h
	ret nc
	xor a
	ld (0cb80h),a
	ld (0cb52h),a
	inc a
	ld (0caeah),a
	ld hl,0dc18h
	ld (hl),0e0h
	ld hl,0d810h
	ld a,(hl)
	sub 008h
	ld (hl),a
	jr z,st_20
	jr nc,go_17
st_20:
	ld a,020h
	ld (0d801h),a
	ret
go_17:
	ld a,008h
	ld (0d8b7h),a
	jp 06c17h
; A07Eh. B starts at FFh. A below 5 is incremented. Otherwise 5, then 6, are subtracted and B climbs. The byte is shifted left by 5 and 10h is subtracted.
band_hi:
	ld b,0ffh
	cp 005h
	jr c,la090h
	sub 005h
	inc b
	cp 006h
	jr c,mul_20
	sub 006h
	inc b
	jr mul_20
la090h:
	inc a
	jr mul_20
; A093h. B starts at 1 and counts down across those same bands. The byte is shifted left by 5 and 10h is subtracted.
band_lo:
	ld b,001h
	cp 005h
	jr c,mul_20
	sub 005h
	dec b
	cp 006h
	jr c,mul_20
	sub 006h
	dec b
mul_20:
	add a,a
	add a,a
	add a,a
	add a,a
	add a,a
	sub 010h
	ret
; A0ABh. Clears 40h bytes at CB00h and 10h bytes at CB40h, then sets handler 19h and the position.
init_play:
	ld hl,0cb00h
	ld bc,0003fh
	call fill_byte
	ld hl,0cb40h
	ld bc,0000fh
	call fill_byte
	xor a
	ld (0ca58h),a
	inc a
	ld hl,0d638h
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,0cb00h
	ld (hl),019h
	inc l
	ld (hl),00dh
	ld hl,00303h
	ld (0cb0dh),hl
	ld a,010h
	ld (0cb49h),a
	ld a,020h
	ld (0cb29h),a
	ld a,080h
	ld (0cb26h),a
	ld hl,0cb03h
	ld a,050h
	ld (hl),06eh
	inc l
	inc l
	ld (hl),0a5h
	ld a,001h
	ld (0ca97h),a
	ld (0cadfh),a
	ret
; A0F9h. Copies 14h rows of 0Eh bytes from E2C0h to DD4Dh, then fills 48h bytes at DEF8h with 45h.
copy_e2:
	ld hl,0e2c0h
	ld de,0dd4dh
	ld bc,0140eh
la102h:
	push bc
	ld b,c
la104h:
	ld a,(hl)
	ld (de),a
	inc hl
	inc de
	djnz la104h
	ld a,018h
	sub c
	call add_de_a
	pop bc
	djnz la102h
	ld hl,0def8h
	ld bc,0047h
	ld a,045h
	call fill_with
	ld hl,0deabh
	call st_45
	ld hl,0dec3h
	call st_45
	ld hl,0dedbh
	call st_45
	ld hl,0def3h
; A133h. Stores 45h at HL and at the next byte.
st_45:
	ld a,045h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; A139h. CA9Bh set stores 6 at CB33h. Otherwise CB37h set stores 5.
arm_b:
	ld b,006h
	ld a,(0ca9bh)
	or a
	jr nz,la147h
	dec b
	ld a,(0cb37h)
	or a
	ret z
la147h:
	ld a,b
	ld (0cb33h),a
	jr bit_go
; A14Dh. Clears D7E1h bit 2. A zone match sets it, stores C at CB33h, and runs the stub when the actor is free.
clr_bit2:
	ld hl,0d7e1h
	res 2,(hl)
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(0ca65h)
	or a
	ret nz
	call zone_c
	ret nc
	push hl
	ld hl,0d7e1h
	set 2,(hl)
	pop hl
	ld a,c
	ld (0cb33h),a
bit_go:
	ld a,(0cb0fh)
	or a
	ret nz
	ld a,(0cb31h)
	or a
	ret nz
	ld hl,0cb34h
	ld a,(0cb14h)
	or a
	jr z,la185h
	cp 002h
	jr z,la185h
	ld (hl),000h
	ret
la185h:
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	call go_33
	ld a,(0cb33h)
	cp 006h
	ret z
	jp 08eeah
; A196h. CB33h selects one of the eight stubs.
go_33:
	ld a,(0cb33h)
	call dispatch_a
	defw 6a21h, 6b06h, 6b0ah, 6b0eh, 6a7bh, 6a77h, 6a73h, 6c93h
; A1ACh. The position goes to 7F69h. The pager and the screen then choose C, and carry means the zone matched.
zone_c:
	ld a,(0cb03h)
	ld l,a
	ld a,(0cb05h)
	ld h,a
	call 07f69h
	ld b,a
	ld a,(0ca76h)
	or a
	jr nz,la1f8h
	ld a,(0ca4ah)
	dec a
	jr z,la1fah
	dec a
	jp z,la261h
	cp 002h
	jr z,la20bh
	cp 005h
	jr z,la223h
	cp 008h
	jr z,la243h
	cp 009h
	jr z,la22fh
	cp 00ah
	jr z,la23ah
	cp 00bh
	jp z,la288h
	cp 00ch
	jp z,la296h
	cp 00dh
	jp z,la29fh
	cp 00eh
	jp z,la292h
	cp 010h
	jr z,la268h
	cp 011h
	jr z,la26fh
la1f8h:
	and a
	ret
la1fah:
	ld c,000h
	ld de,08189h
	ld a,(0ca4bh)
	cp 00bh
	jr nz,la22fh
	ld de,0010dh
	jr la234h
la20bh:
	ld c,001h
	ld de,00810h
	ld a,(0ca4bh)
	cp 017h
	jr z,la234h
	cp 00dh
	jp z,la2a8h
	cp 012h
	jp z,la2a8h
	and a
	ret
la223h:
	ld c,004h
	ld a,(0ca4bh)
	cp 00eh
	ccf
	ret nc
	cp 010h
	ret
la22fh:
	ld c,000h
	ld de,08189h
la234h:
	ld a,b
	cp d
	jr c,la1f8h
	cp e
	ret
la23ah:
	ld a,(0ca4bh)
	cp 004h
	ret nc
	ld c,000h
	ret
la243h:
	ld a,(0ca50h)
	cp 004h
	ccf
	ret nc
	ld a,(0ca51h)
	cp 008h
	ccf
	ret nc
	ld c,004h
	ld de,01119h
	call la234h
	ret c
	ld c,004h
	ld de,00103h
	jr la234h
la261h:
	ld c,000h
	ld de,0150h
	jr la234h
la268h:
	ld c,000h
	ld de,0818dh
	jr la234h
la26fh:
	ld a,(0ca4bh)
	cp 004h
	ret nc
	ld c,001h
	or a
	jr z,la286h
	ld c,003h
	dec a
	jr z,la286h
	ld c,007h
	dec a
	jr z,la286h
	ld c,002h
la286h:
	scf
	ret
la288h:
	ld a,(0ca4bh)
	or a
	jr z,la292h
	cp 005h
	ccf
	ret nc
la292h:
	ld c,000h
	scf
	ret
la296h:
	ld a,(0ca4bh)
	cp 004h
	ret nc
	ld c,000h
	ret
la29fh:
	ld a,(0ca4bh)
	or a
	ret nz
	scf
	ld c,000h
	ret
la2a8h:
	scf
	ret
; A2AAh. Handler 10h returns. A live DFE8h pulls pos1 and sets the handler to 10h when pos1 is in 20h..3Fh.
h_10:
	ld a,(0cb00h)
	cp 010h
	ret z
	ld a,(0dfe8h)
	or a
	ret z
	call pull_y
	ld a,(0cb05h)
	cp 040h
	ret nc
	cp 020h
	ret c
	cp 040h
	ld (0cb05h),a
	ld a,010h
	ld (0cb00h),a
	ret
; A2CCh. Moves pos1 toward DFEAh plus 8 when it is inside the limit in B.
pull_y:
	ld a,(0dfeah)
	add a,008h
	ld hl,0cb05h
	cp (hl)
	jr nc,la304h
	ld a,(0dfe9h)
	dec a
	ret z
	ld b,018h
	ld a,(0cb01h)
	cp 002h
	jr nz,la2f4h
	ld a,(0cb16h)
	or a
	jr nz,la2f4h
	ld a,(0cb0eh)
	cp 003h
	jr c,la2f4h
	ld b,020h
la2f4h:
	ld a,(0dfeah)
	sub (hl)
	neg
	cp b
	ret nc
	ld a,(0dfeah)
	add a,b
	ld (0cb05h),a
	ret
la304h:
	ld a,(0dfe9h)
	cp 002h
	ret z
	ld b,006h
	ld a,(0cb01h)
	cp 002h
	jr nz,la322h
	ld a,(0cb16h)
	or a
	jr nz,la322h
	ld a,(0cb0eh)
	cp 003h
	jr c,la322h
	ld b,00eh
la322h:
	ld a,(0dfeah)
	sub (hl)
	cp b
	ret nc
	ld a,(0dfeah)
	sub b
	ld (0cb05h),a
	ret
; A330h. Walks the 9-byte records at BDA4h. Carry means both axes hit one.
span_9:
	ld hl,lbda4h
la333h:
	ld a,(hl)
	cp 0ffh
	jr z,la385h
	push hl
	cp 032h
	jr nz,la347h
	ld a,(0ca76h)
	cp 032h
	jr nz,la37eh
	inc hl
	jr la354h
la347h:
	ld a,(0ca4ah)
	cp (hl)
	jr nz,la37eh
	inc hl
	ld a,(0ca4bh)
	cp (hl)
	jr nz,la37eh
la354h:
	inc hl
	ld a,(0cb03h)
	cp (hl)
	jr c,la37eh
	inc hl
	cp (hl)
	jr nc,la37eh
	inc hl
	ld a,(0cb05h)
	cp (hl)
	jr c,la37eh
	inc hl
	cp (hl)
	jr nc,la37eh
	ld a,(hl)
	sub 010h
	and 0f8h
	push af
	inc hl
	ld de,0caa5h
	ldi
	ldi
	ldi
	pop af
	pop hl
	scf
	ret
la37eh:
	pop hl
	ld de,00009h
	add hl,de
	jr la333h
la385h:
	and a
	ret
; A387h. Both axes below C0h walk the 6-byte screen records at BB76h.
span_6:
	ld a,(0cb03h)
	cp 0c0h
	ret nc
	ld a,(0cb05h)
	cp 0c0h
	ret nc
	xor a
	ld de,0ca8fh
	ld (de),a
	ld hl,lbb76h
la39bh:
	ld a,(hl)
	cp 0ffh
	ret z
	ld a,(0ca4bh)
	cp (hl)
	ret c
	push hl
	call z,span_st
	pop hl
	ld a,(de)
	or a
	ret nz
	ld bc,00006h
	add hl,bc
	jr la39bh
; A3B2h. Stores the record byte when both axes sit inside the four limits.
span_st:
	inc hl
	ld a,(0cb03h)
	cp (hl)
	ret c
	inc hl
	cp (hl)
	ret nc
	inc hl
	ld a,(0cb05h)
	cp (hl)
	ret c
	inc hl
	cp (hl)
	ret nc
	inc hl
	ld a,(hl)
	ld (de),a
	ret
; A3C8h. Sets the CB4Bh pair, sets busy, and clears the BCD slots at D600h.
clr_bcd:
	xor a
	ld hl,discard_mode
	ld (hl),001h
	inc l
	ld (hl),004h
	inc l
	ld (hl),a
	inc l
	ld (hl),010h
	ld (0cab6h),a
	inc a
	ld (0cb3ch),a
	ld hl,0d8d9h
	set 7,(hl)
	ld hl,0d8d8h
	ld a,(hl)
	or 0fch
	ld (hl),a
	ld hl,0d600h
	ld bc,0001fh
	call fill_byte
	ld hl,0d624h
	ld bc,00003h
	call fill_byte
	ld hl,0d62ch
	ld bc,0000bh
	call fill_byte
	ld hl,0d650h
	ld bc,00003h
	call fill_byte
	ld hl,0d66ch
	ld bc,00007h
	call fill_byte
	ld hl,0d6a8h
	ld bc,00007h
	call fill_byte
	ld hl,0d6c0h
	ld bc,00003h
	jp 04236h
; A428h. near_id or phase set returns. Otherwise the 9-byte list at la4bah is walked.
anim_9:
	ld a,(0ca65h)
	or a
	ret nz
	ld a,(0ca5fh)
	or a
	ret nz
	ld a,(0ca4ah)
	cp 009h
	jr z,la445h
	cp 00bh
	jr nz,la44bh
	ld a,(0d7d6h)
	bit 2,a
	ret z
	jr la44bh
la445h:
	ld a,(0d7dch)
	bit 1,a
	ret nz
la44bh:
	ld hl,la4bah
la44eh:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	cp 032h
	jr nz,la461h
	ld a,(0ca76h)
	cp 032h
	jr nz,la497h
	inc hl
	jr la46eh
la461h:
	ld a,(0ca4ah)
	cp (hl)
	jr nz,la497h
	inc hl
	ld a,(0ca4bh)
	cp (hl)
	jr nz,la497h
la46eh:
	push hl
	call 06a97h
	pop hl
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	ld c,a
	inc hl
	ld a,(0ca03h)
	and 007h
	jr nz,la4abh
	ld a,(0ca03h)
	bit 3,a
	jr z,la49eh
	inc hl
	inc hl
	jr la49eh
la497h:
	pop hl
	ld de,00009h
	add hl,de
	jr la44eh
la49eh:
	push bc
	push hl
	ld a,c
	ld bc,0102h
	call mode_a
	pop hl
	pop bc
	djnz la49eh
la4abh:
	pop hl
	ret
; A4ADh. A of 0, 1, or 2 jumps to the page-0, page-40h, or page-80h grid copy.
mode_a:
	or a
	jp z,05088h
	dec a
	jp z,050a0h
	dec a
	jp z,050d6h
	ret
la4bah:
	defb 009h,002h,030h,078h,006h,0fch,0fdh,0feh
	defb 0ffh,001h,016h,078h,068h,015h,0c0h,0c1h
	defb 0c2h,0c3h,00ah,005h,060h,028h,014h,07ah
	defb 07bh,07ch,07dh,00ah,009h,030h,088h,014h
	defb 07ah,07bh,07ch,07dh,032h,0ffh,058h,068h
	defb 027h,070h,071h,072h,073h,0ffh
; A4E8h. D8C0h or gfx_id set returns. page_scf carry returns. The tick nibble then chooses the jump to 6C7Fh.
tick_gate:
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(0ca76h)
	or a
	ret nz
	call page_scf
	ret c
	ld a,(0ca03h)
	and 00fh
	or a
	ret nz
	ld a,(0ca03h)
	rra
	rra
	rra
	rra
	and 00fh
	or a
	jr z,la51ch
	cp 001h
	jr z,la51ch
	cp 004h
	jr z,la51ch
	cp 009h
	jr z,la51ch
	cp 00ah
	jr z,la51ch
	cp 00bh
	ret nz
la51ch:
	jp 06c7fh
; A51Fh. Pager 6 or 8 can return carry clear. Any other pager returns carry.
page_scf:
	ld a,(0ca4ah)
	cp 006h
	jr z,la536h
	cp 008h
	jr z,la52ch
la52ah:
	scf
	ret
la52ch:
	ld a,(0ca4bh)
	cp 00ah
	ret c
	cp 010h
	ccf
	ret
la536h:
	ld a,(0ca4bh)
	cp 007h
	jr z,la52ah
	cp 010h
	jr z,la52ah
	and a
	ret
; A543h. Packs A into a bit index and returns those two bits of the selected byte.
nib_rot:
	ld c,a
	ld b,000h
	or a
	jr z,la565h
	ld b,020h
	rlca
	rlca
	rlca
	rlca
	add a,b
	ld b,a
	ld a,c
	cp 009h
	jr nz,la565h
	ld a,(0e040h)
	cp 005h
	jr nz,la565h
	ld a,(0cb5bh)
	ld hl,lbf30h
	jr la56bh
la565h:
	ld a,(0cab9h)
	ld hl,lbeech
la56bh:
	add a,b
	ld b,a
	rra
	rra
	and 03fh
	call add_hl_a
	ld a,b
	and 003h
	inc a
	ld b,a
	ld a,(hl)
la57ah:
	rlca
	rlca
	djnz la57ah
	and 003h
	ld b,a
	ld a,c
	cp 009h
	ld a,b
	ret nz
	ld a,(0e040h)
	cp 005h
	ld a,b
	ret nz
	ld a,(0d4ech)
	or a
	ld a,b
	ret z
	ld a,(0d4ech)
	dec a
	ret
; A598h. CAA0h of 0 returns. One less selects the E240h, E248h, or DFD8h record.
pat_go:
	ld a,(0caa0h)
	or a
	ret z
	dec a
	call dispatch_a
	defw 0a5a9h, 0a5aeh, 0a5aeh, 0a5b6h
; A5A9h. Fills the record at HL from the position and dir. The first use is E240h.
rec_240:
	ld hl,0e240h
	jr la5b9h
; A5AEh. Fills E240h, then fills the E248h record from the position.
rec_248:
	call rec_240
	ld hl,0e248h
	jr la5b9h
; A5B6h. Fills the DFD8h record from the position.
rec_dfd:
	ld hl,0dfd8h
la5b9h:
	ld b,000h
	ld (hl),003h
	inc l
	ld (hl),001h
	inc l
	ld (hl),b
	inc l
	ld a,(0cb03h)
	ld (hl),a
	inc l
	ld (hl),b
	inc l
	ld a,(0cb05h)
	ld (hl),a
	inc l
	ld a,(0cb0eh)
	ld (hl),a
	inc hl
	ld (hl),b
	ret
; A5D6h. Walks la61ch. FEh starts a row and FFh ends it. Each cell is drawn twice, 10h apart.
rows_fe:
	ld hl,la61ch
la5d9h:
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
la5ddh:
	ld a,(hl)
	ld c,a
	inc a
	ret z
	inc a
	jr z,la60ch
	push hl
	ld a,c
	and a
	ld hl,0000h
	jr z,la5fah
	and 01fh
	add a,a
	add a,a
	add a,a
	ld h,a
	ld a,c
	and 0e0h
	rrca
	rrca
	add a,040h
	ld l,a
la5fah:
	ld a,0c0h
	call box_lmmm
	ld a,0d0h
	call box_lmmm
	ld a,d
	add a,009h
	ld d,a
	pop hl
	inc hl
	jr la5ddh
la60ch:
	inc hl
	jr la5d9h
; A60Fh. LMMM of 8 by 8. A is passed through.
box_lmmm:
	push hl
	push de
	push bc
	ld bc,00808h
	call lmmm
	pop bc
	pop de
	pop hl
	ret
la61ch:
	defb 03ch,038h,00ch,001h,014h,009h,000h,018h
	defb 021h,009h,01ah,0feh,03ch,040h,00dh,002h
	defb 015h,00ah,000h,019h,022h,00ah,01ch,0ffh
	call read_pad
	jr set_moved
; A634h. Masks input and input_edge. The direction is stored at CB0Ch and the held bits at CB10h.
read_pad:
	ld c,00fh
	ld a,(0ca9bh)
	or a
	jr nz,la65ch
	ld a,(0cb37h)
	or a
	jr nz,la65ch
	ld a,(0cb3fh)
	or a
	jr nz,la65ch
	ld a,(0cb28h)
	or a
	jr nz,la65ah
	ld a,(0cb00h)
	cp 00bh
	jr nz,la65ch
la65ah:
	ld c,003h
la65ch:
	ld a,(0ca07h)
	and c
	jr nz,la67eh
	ld hl,0cb10h
	ld a,(0ca08h)
	and c
	ld b,a
	and (hl)
	ld a,b
	jr nz,la69dh
	ld hl,0cb11h
	ld a,(0ca08h)
	and c
	and (hl)
	ld a,b
	jr z,la69dh
	ld a,(hl)
	ld (hl),000h
	jr la69ah
la67eh:
	ld a,(0cb10h)
	ld (0cb11h),a
	ld a,(0ca07h)
	and c
la688h:
	ld c,a
	and 001h
	jr nz,la69ah
	ld a,c
	and 002h
	jr nz,la69ah
	ld a,c
	and 004h
	jr nz,la69ah
	ld a,c
	and 008h
la69ah:
	ld (0cb10h),a
la69dh:
	ld hl,la6a8h
	call add_hl_a
	ld a,(hl)
	ld (0cb0ch),a
	ret
la6a8h:
	defb 000h,001h,002h,000h,003h,000h,000h,000h
	defb 004h,000h,000h,000h,000h,000h,000h,000h
; A6B8h. Copies dir. Input outside the mask sets moved. Otherwise moved is cleared and dir becomes CB0Ch.
set_moved:
	ld a,(0cb0eh)
	ld (0cb0dh),a
	ld b,00fh
	ld a,(0ca9bh)
	or a
	jr nz,la6e1h
	ld a,(0cb37h)
	or a
	jr nz,la6e1h
	ld a,(0cb3fh)
	or a
	jr nz,la6e1h
	ld a,(0cb28h)
	or a
	jr nz,la6dfh
	ld a,(0cb00h)
	cp 00bh
	jr nz,la6e1h
la6dfh:
	ld b,003h
la6e1h:
	ld a,(0ca08h)
	and b
	jr nz,la6ech
	inc a
	ld (0cb0fh),a
	ret
la6ech:
	xor a
	ld (0cb0fh),a
	ld a,(0cb0ch)
	and a
	ret z
	ld (0cb0eh),a
	ret
; A6F9h. class_tile and dec_54 run. CB4Bh set counts CB4Ch down and toggles CB4Dh every four ticks.
tog_4:
	call class_tile
	call dec_54
	ld hl,discard_mode
	ld a,(hl)
	or a
	ret z
	inc l
	dec (hl)
	ret nz
	ld (hl),004h
	inc l
	ld a,(hl)
	xor 001h
	ld (hl),a
	ret
; A710h. 7F69h classifies the position. The class sets CB37h and may call 9367h.
class_tile:
	ld hl,0d8e2h
	call allow_1
	ld a,(hl)
	or a
	ret nz
	xor a
	ld (0cb37h),a
	ld a,(0ca41h)
	or a
	ret nz
	ld a,(0cb03h)
	ld l,a
	ld a,(0cb05h)
	ld h,a
	call 07f69h
	or a
	jr z,la780h
	cp 001h
	jr z,la748h
	cp 004h
	jr c,la748h
	cp 006h
	jr c,la792h
	cp 010h
	jr c,la748h
	cp 017h
	jr c,la792h
	cp 02bh
	jr nc,la792h
la748h:
	ld a,001h
	ld (0cb37h),a
	ld a,002h
	ld (0cb28h),a
	ld a,(0cb29h)
	or a
	ret z
	cp 011h
	jr nc,la773h
	ld hl,0cb38h
	dec (hl)
	ret nz
	ld (hl),008h
	ld hl,0cb29h
	dec (hl)
	ld a,(hl)
	or a
	jp nz,06c6bh
	ld hl,0cb00h
	ld (hl),01bh
	jp 06ba0h
la773h:
	ld hl,0cb38h
	ld (hl),001h
	ld a,010h
	ld (0cb29h),a
	jp 06c6bh
la780h:
	ld a,001h
	ld (0cb37h),a
	ld c,01ah
	ld b,002h
	call 09367h
	ld hl,0cb38h
	ld (hl),001h
	ret
la792h:
	ld bc,0020h
	jp 09367h
; A798h. Stores 0 or 1 at HL from gfx_id, the pager, the screen, and the position.
allow_1:
	ld (hl),000h
	ld a,(0ca76h)
	or a
	jr nz,la7c7h
	ld a,(0ca4ah)
	cp 007h
	jr nz,la7c7h
	ld a,(0ca4bh)
	cp 002h
	ret z
	cp 003h
	ret z
	cp 004h
	jr z,la7cah
	cp 008h
	ret z
	cp 009h
	jr nz,la7c7h
	ld a,(0cb03h)
	cp 0a0h
	ret nc
	ld a,(0cb05h)
	cp 020h
	ret c
la7c7h:
	ld (hl),001h
	ret
la7cah:
	ld a,(0cb03h)
	cp 08fh
	ret c
	ld a,(0cb05h)
	cp 04eh
	ret c
	ld (hl),001h
	ret
; A7D9h. CB54h set counts CB56h down and clears CB54h at 0.
dec_54:
	ld a,(0cb54h)
	or a
	ret z
	ld hl,0cb56h
	dec (hl)
	ret nz
	ld hl,0cb54h
	ld (hl),000h
	ret
; A7E9h. Kind minus 1 selects one of the eight handlers.
kind_a:
	ld a,(ix+000h)
	dec a
	call dispatch_a
	defw 0a800h, 0a86fh, 0a885h, 0a86fh, 0a86fh, 0a86fh, 0a8e1h, 0a86fh
; A800h. The byte at DE picks the frame step. Dispatch kind 0 lands here.
step_0:
	call slot_z
	ret z
	ld a,(de)
	inc de
	cp 00ah
	jr z,step_0a
	cp 003h
	ld a,(de)
	ld c,a
	jr z,la840h
	sub 00ah
	cp 004h
	jr c,la847h
	ld a,(0ca5fh)
	dec a
	jr nz,la82ah
	ld a,c
	sub 006h
	cp 002h
	jr c,la847h
	ld a,c
	sub 00ah
	cp 002h
	jr c,la847h
la82ah:
	ld a,c
	sub 008h
	cp 002h
	jp c,hide_e0
	ld a,(0ca5fh)
	and a
	jp z,09ca1h
	ld a,c
	cp 006h
	ret nc
	jp 09ca1h
la840h:
	sub 004h
	cp 002h
	jp nc,09ca1h
la847h:
	dec (ix+00ch)
	ret nz
	ld (ix+00ch),002h
	inc (ix+00dh)
	ld a,(ix+00dh)
	cp 004h
	ret nz
	call 06a1dh
	push ix
	ld e,(ix+00ah)
	ld d,(ix+00bh)
	push de
	pop ix
	ld a,(0ca5fh)
	and a
	call z,09d03h
	pop ix
	ret
; A86Fh. A zero byte jumps to 9CA1h. Any other byte joins the frame step.
step_0a:
	ld a,(de)
	and a
	jp z,09ca1h
	jr la847h
; A877h. Kind 0 at the slot in ix+0Ah calls 9CA1h and returns zero.
slot_z:
	ld e,(ix+00ah)
	ld d,(ix+00bh)
	ld a,(de)
	and a
	ret nz
	call 09ca1h
	xor a
	ret
; A885h. State 0 grows the delta until the frame is within 10h, then calls 6A44h. Any other state ends through 9CAAh when the timer hits 0.
step_1:
	ld a,(ix+001h)
	and a
	jr nz,la8c4h
	call tog_0f
	ld a,(ix+003h)
	sub (ix+00dh)
	cp 010h
	jr c,la8a9h
	ld h,(ix+007h)
	ld l,(ix+006h)
	ld de,00c0h
	add hl,de
	ld (ix+007h),h
	ld (ix+006h),l
	ret
la8a9h:
	inc (ix+001h)
	ld (ix+00ch),010h
	ld (ix+00fh),002h
	xor a
	ld (ix+007h),a
	ld (ix+006h),a
	ld (ix+009h),a
	ld (ix+008h),a
	jp 06a44h
la8c4h:
	call tog_0f
	ret nz
	jp 09caah
; A8CBh. Counts ix+0Ch down. Every even count flips bit 0 of ix+0Fh.
tog_0f:
	dec (ix+00ch)
	ret z
	ld a,(ix+00ch)
	and 001h
	ret nz
	ld a,(ix+00fh)
	rra
	ccf
	rla
	ld (ix+00fh),a
	or 001h
	ret
; A8E1h. Counts ix+0Ch down and jumps to 9CAAh at 0.
dec_0c:
	dec (ix+00ch)
	ret nz
	jp 09caah
; A8E8h. Fills an iy slot of kind 3 from the position minus 10h.
spawn_3:
	call 06a29h
	ld (hl),001h
	inc hl
	ld (hl),001h
	ld (iy+00eh),c
	ld a,(0cb03h)
	sub 010h
	ld (iy+00dh),a
	ld (iy+008h),030h
	ld (iy+007h),0feh
	ld (iy+000h),003h
	ld a,(ix+003h)
	sub 010h
	ld (iy+003h),a
	ld a,(ix+005h)
	sub 010h
	ld (iy+005h),a
	ld a,007h
	push bc
	call 09c5bh
	pop bc
	inc c
	ld a,048h
	jp 09c5bh
; A924h. Fills an iy slot of kind 7 from the word at D8E6h.
spawn_7:
	call 06c2bh
	ld (hl),001h
	ld (iy+00eh),c
	ld (iy+000h),007h
	ld (iy+00ch),006h
	ld hl,(0d8e6h)
	ld (iy+003h),h
	ld (iy+005h),l
	ld a,007h
	jp 09c5bh
; A942h. The low two bits of ix+0Dh, after a rotate, select the word stored at D43Ch.
word_43:
	ld a,(ix+00dh)
	rrca
	and 003h
	ld hl,la952h
	call lookup_word
	ld (0d43ch),hl
	ret
la952h:
	defw 00e8h, 00f0h, 0fae8h, 05eah
; A95Ah. The low three bits of ix+0Dh select the word stored at D43Ch.
word_7:
	ld a,(ix+00dh)
	and 007h
	ld hl,la969h
	call lookup_word
	ld (0d43ch),hl
	ret
la969h:
	defw 04eah, 0fc06h, 0f2feh, 0efeh, 0f2f8h, 0ef8h, 0f202h, 0e02h
; A979h. Kind 3, 1, 5, and 7 each place a sprite. Other kinds use 9CB7h.
spr_ix:
	ld a,(ix+000h)
	cp 003h
	jr z,la9aah
	dec a
	jp z,la9dah
	call 09cb7h
	ld a,(ix+000h)
	cp 005h
	ld c,0b8h
	jp z,spr_de
	cp 007h
	ld c,018h
	jp nz,spr_de
	ld de,0fef8h
	ld a,(ix+00ch)
	cp 004h
	ld c,0f0h
	jp nc,la9cah
	ld c,0f4h
	jp la9cah
la9aah:
	ld a,(ix+00fh)
	ld hl,la9c3h
	call add_hl_a
	ld c,(hl)
	call 09cb7h
	ld b,002h
la9b9h:
	call spr_de
	inc c
	inc c
	inc c
	inc c
	djnz la9b9h
	ret
la9c3h:
	defb 080h,088h,030h,038h
; A9C7h. Adds D to pos0 and E to pos1 and stores C in the sprite record.
spr_de:
	ld de,0000h
la9cah:
	ld a,(ix+003h)
	add a,d
	ld (hl),a
	inc hl
	ld a,(ix+005h)
	add a,e
	ld (hl),a
	inc hl
	ld (hl),c
	inc hl
	inc hl
	ret
la9dah:
	ld a,(ix+00dh)
	and 003h
	ld bc,0f0e0h
	jr z,la9ech
	ld b,008h
	rra
	jr nc,la9ech
	ld bc,0fcd8h
la9ech:
	ld d,0e0h
	push de
	call 09cb7h
	ld e,(ix+00ah)
	ld d,(ix+00bh)
	inc de
	inc de
	inc de
	ld a,(de)
	add a,c
	ld c,a
	add a,008h
	cp 0b8h
	jr c,laa06h
	ld c,0e0h
laa06h:
	ld (hl),c
	inc de
	inc de
	ld a,(de)
	add a,b
	ld b,a
	cp 0b8h
	jr c,laa12h
	ld (hl),0e0h
laa12h:
	inc hl
	ld (hl),b
	inc hl
	pop af
	ld (hl),a
	ret
; AA18h. Clears the kind, hides the sprite, and clears the D400h byte for that slot.
clr_kind:
	ld c,(ix+000h)
	ld (ix+000h),000h
	call hide_e0
	ld hl,0d400h
	ld a,b
	call add_hl_a
	ld (hl),000h
	ld a,c
	cp 003h
	ret nz
	inc hl
	ld (hl),000h
	ret
; AA33h. Writes E0h into the sprite record and into pos0.
hide_e0:
	call 09cb7h
	ld b,(ix+00eh)
	ld d,0e0h
	ld (ix+003h),d
	ld (hl),d
	ld a,c
	cp 003h
	ret nz
	inc hl
	inc hl
	inc hl
	inc hl
	ld (hl),d
	ret
; AA49h. Returns carry when the spawn is allowed, and carry clear when a slot or a handler blocks it.
can_go:
	ld a,(0d881h)
	inc a
	jr z,laa73h
	ld a,(0d88ah)
	inc a
	jr nz,laa61h
	ld a,(0d680h)
	or a
	jr nz,laa61h
	ld a,(0d69ch)
	or a
	jr z,laac6h
laa61h:
	ld a,(0d883h)
	inc a
	jr nz,laa73h
	ld a,(0d678h)
	or a
	jr nz,laa73h
	ld a,(0d68ch)
	or a
	jr z,laac6h
laa73h:
	ld a,(0d8c1h)
	cp 013h
	jr z,laac6h
	ld a,(0d8c2h)
	cp 005h
	jr nz,laa87h
	ld a,(0cb5fh)
	or a
	jr nz,laac6h
laa87h:
	ld a,(0caa8h)
	or a
	ret nz
	ld a,(0e1d0h)
	or a
	ret nz
	ld a,(cutscene_on)
	or a
	ret nz
	ld a,(0e256h)
	or a
	ret nz
	ld a,(0cac0h)
	or a
	ret nz
	ld a,(0cb00h)
	cp 010h
	jr z,laac6h
	cp 011h
	jr z,laac6h
	cp 018h
	jr z,laac4h
	cp 019h
	jr z,laac4h
	cp 013h
	jr nc,laac6h
	ld a,(0cb37h)
	or a
	jr z,laac4h
	ld a,(0cb28h)
	cp 002h
	ccf
	ret
laac4h:
	scf
	ret
laac6h:
	and a
	ret
; AAC8h. D8C0h clear and D7E2h bit 5 set draws the 2 by 2 grid when scr_z matches.
grid_02:
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(0d7e2h)
	bit 5,a
	ret z
	ld a,(0d8c2h)
	cp 005h
	ret z
	call scr_z
	ret nz
	ld de,02888h
	ld bc,00202h
	ld hl,lab19h
	jp grid_hmmm2_page_40
; AAE9h. Pager 0Bh, 0Dh, or 6 checks the screen. Pager 6 and screen 23h also copies a 2 by 2 grid.
scr_z:
	ld a,(0ca4ah)
	cp 00bh
	jr z,lab13h
	cp 00dh
	jr z,lab0dh
	cp 006h
	ret nz
	ld a,(0ca4bh)
	cp 023h
	ret nz
	ld de,02888h
	ld bc,00202h
	ld hl,lab1dh
	call grid_copy
	xor a
	sub 0a0h
	ret
lab0dh:
	ld a,(0ca4bh)
	cp 003h
	ret
lab13h:
	ld a,(0ca4bh)
	cp 007h
	ret
lab19h:
	defb 0f5h,0f6h,0f7h,0f8h
lab1dh:
	defb 0d5h,0d6h,0d7h,0d8h
; AB21h. Pager 0Ah and screen 1 fill four bytes at DE88h after grid_54.
fill_15:
	ld a,(0d7dah)
	rra
	ret nc
	ld a,(0ca65h)
	or a
	ret nz
	ld a,(0ca76h)
	or a
	ret nz
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld a,(0ca4bh)
	dec a
	ret nz
	call grid_54
	ld hl,0de88h
	ld b,004h
	ld a,001h
	ld de,00015h
lab48h:
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	add hl,de
	djnz lab48h
	ret
; AB53h. Draws the 5 by 4 grid at lab7dh and copies two 8 by 8 blocks.
grid_54:
	ld hl,lab7dh
	ld de,04080h
	ld bc,00504h
	call grid_hmmm2_page_40
	ld hl,040a0h
	ld de,060a0h
	call page_cmd
	ld hl,050a0h
	ld de,040a0h
; AB6Eh. HMMM of 8 by 8. vram_page supplies the page bits.
page_cmd:
	ld bc,00808h
	ld a,(0ca42h)
	rlca
	rlca
	and 00ch
	or 002h
	jp hmmm
lab7dh:
	defb 003h,003h,001h,002h,003h,002h,003h,003h
	defb 002h,001h,002h,002h,003h,002h,003h,001h
	defb 000h,003h,002h,001h
; AB91h. Copies the block at 80C0h, then YMMM from C060h and from 00C0h.
y_two:
	call blk_c0
	ld hl,0c060h
	ld d,074h
	ld e,l
	call y_page
	ld hl,000c0h
	ld d,010h
	ld e,l
; ABA3h. YMMM. vram_page clear uses page 4, and any other value uses page 1.
y_page:
	ld a,(0ca42h)
	and a
	ld a,001h
	jr nz,labadh
	ld a,004h
labadh:
	jp ymmm
; ABB0h. HMMM of 58h by 10h from 80C0h onto the other page.
blk_c0:
	ld hl,080c0h
	ld d,h
	ld e,l
	ld bc,05810h
	jp hmmm_to_other
; ABBBh. Pager 10h and a screen of at least 2 draw a 2 by 2 block from labfeh.
scr_10:
	ld a,(0ca4ah)
	cp 010h
	ret nz
	ld a,(0ca4bh)
	cp 002h
	ret c
	ld b,004h
	ld de,04840h
	jr z,labd2h
	ld b,000h
	ld d,068h
labd2h:
	ld hl,00100h
	ld (0ca4ch),hl
	ld a,(0ca43h)
	add a,a
	add a,a
	add a,b
	ld hl,labfeh
	call add_hl_a
	ld bc,00202h
labe7h:
	push bc
	push de
labe9h:
	ld a,(hl)
	call hmmm8b_page2
	inc hl
	ld a,d
	add a,008h
	ld d,a
	dec c
	jr nz,labe9h
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz labe7h
	ret
labfeh:
	defb 0a1h,0a1h,0a4h,0a4h,0a1h,0a2h,0a4h,0a5h
	defb 0a1h,0a2h,0a4h,0a6h,0a1h,0a9h,0a4h,0a8h
	defb 0a1h,0aah,0a4h,0a6h,0a1h,0aah,0a4h,0a7h
	defb 0a1h,0a2h,0a4h,0a4h,0a1h,0a0h,0a4h,0a7h
	defb 0a1h,0a0h,0a4h,0a8h,0a2h,0a0h,0a5h,0a3h
; AC26h. Clears 40h bytes at E000h. Pager 7 then fills eight slots from the screen list.
slots_8:
	ld hl,0e000h
	ld bc,0003fh
	call fill_byte
	ld a,(0ca4ah)
	cp 007h
	ret nz
	ld hl,lac82h
	ld a,(0ca4bh)
	cp 002h
	jr z,lac53h
	ld hl,lac9ah
	cp 003h
	jr z,lac53h
	ld hl,lacb2h
	cp 004h
	jr z,lac53h
	ld hl,laccah
	cp 008h
	ret nz
lac53h:
	ld ix,0e000h
	ld b,008h
	ld de,0008h
lac5ch:
	call fill_ix
	add ix,de
	djnz lac5ch
	ret
; AC64h. Clears the slot, sets kind to 1, and copies three bytes from HL.
fill_ix:
	xor a
	ld (ix+004h),a
	ld (ix+001h),a
	inc a
	ld (ix+000h),a
	ld a,(hl)
	inc hl
	ld (ix+002h),a
	ld (ix+003h),a
	ld a,(hl)
	inc hl
	ld (ix+005h),a
	ld a,(hl)
	ld (ix+006h),a
	inc hl
	ret
lac82h:
	defb 006h,05ah,084h,002h,0a8h,08ch,001h,09ch
	defb 042h,009h,048h,030h,010h,030h,0b2h,004h
	defb 064h,018h,008h,09ch,020h,00ch,070h,094h
lac9ah:
	defb 006h,09ah,064h,002h,020h,088h,001h,068h
	defb 094h,009h,042h,062h,010h,0a4h,02ch,004h
	defb 096h,006h,008h,062h,02ah,00ch,04ch,06eh
lacb2h:
	defb 006h,028h,052h,002h,030h,060h,001h,048h
	defb 090h,009h,030h,076h,010h,088h,030h,004h
	defb 06ch,00ch,008h,0a0h,020h,00ch,018h,02ch
laccah:
	defb 004h,038h,06ch,002h,048h,094h,006h,09ah
	defb 086h,007h,098h,038h,003h,028h,050h,010h
	defb 028h,0b4h,008h,058h,032h,00ch,08ah,0b2h
; ACE2h. Pager 7 walks the eight slots at E000h.
walk_e0:
	ld a,(0ca4ah)
	cp 007h
	ret nz
	ld ix,0e000h
	ld b,008h
laceeh:
	ld a,(ix+000h)
	or a
	jr z,lacf9h
	push bc
	call step_ix
	pop bc
lacf9h:
	ld de,0008h
	add ix,de
	djnz laceeh
	ret
; AD01h. Counts the slot down and draws an 8 by 8 HMMM from its frame.
step_ix:
	ld a,(ix+001h)
	dec a
	jr z,lad4eh
	dec (ix+003h)
	ret nz
	inc (ix+004h)
	ld a,(ix+004h)
	cp 005h
	jr c,lad24h
	ld (ix+004h),000h
	inc (ix+001h)
	ld a,(ix+002h)
	ld (ix+003h),a
	jr lad28h
lad24h:
	ld (ix+003h),002h
lad28h:
	ld a,(ix+004h)
	ld e,(ix+005h)
	ld d,(ix+006h)
	ld hl,00800h
lad34h:
	rlca
	rlca
	rlca
	or a
	jr z,lad3fh
	add a,0d0h
	ld h,a
	ld l,018h
lad3fh:
	ld a,(0ca42h)
	rlca
	rlca
	and 00ch
	or 002h
	ld bc,00808h
	jp hmmm
lad4eh:
	dec (ix+003h)
	ret nz
	ld (ix+003h),002h
	dec (ix+001h)
	ret
; AD5Ah. Switches in the cartridge slot, calls 65C1h, restores the slot, and draws the list C selects.
msg_go:
	ld e,h
	xor l
	push bc
	ld a,(0c399h)
	ld h,040h
	call ENASLT
	call 065c1h
	ld a,001h
	ld (0c396h),a
	ld a,(0c399h)
	ld h,040h
	call ENASLT
	pop bc
	ld a,c
	and 00eh
	rrca
	cp 002h
	jr c,lad84h
	cp 006h
	jr c,lad8dh
	jr lad89h
lad84h:
	ld c,004h
	rrca
	jr nc,lad8fh
lad89h:
	ld c,003h
	jr lad8fh
lad8dh:
	ld c,000h
lad8fh:
	jp lad99h
	ld c,006h
	push bc
	call 065c1h
	pop bc
lad99h:
	ld a,c
	ld hl,ladd7h
	call lookup_word
lada0h:
	call list_lmmm
	ld hl,lade5h
	call list_lmmm
	call 065c6h
	ld a,(0c394h)
	ld (0fd9ah),a
	ld a,002h
	ld (0c3a1h),a
	ld sp,(0c392h)
	ret
	cp (hl)
ladbdh:
	xor l
	call 065c1h
	ld a,(0c399h)
	ld h,040h
	call ENASLT
	call 065c6h
	ld a,(0c394h)
	ld (0fd9ah),a
	ld sp,(0c392h)
	ret
ladd7h:
	jp p,002adh
	xor (hl)
	inc de
	xor (hl)
	rra
laddeh:
	xor (hl)
	jr nc,lad8fh
	ld b,b
	xor (hl)
	ld d,d
	xor (hl)
lade5h:
	ld b,b
	adc a,h
	ld c,013h
	dec e
	dec d
	nop
	rrca
	inc e
	inc e
	add hl,de
ladf0h:
	inc e
	rst 38h
	jr c,$-98
	ld c,013h
	dec e
	dec d
	nop
	inc de
	add hl,de
	nop
	rrca
	inc e
	inc e
	add hl,de
	inc e
	rst 38h
	jr c,lada0h
	djnz lae19h
	ld d,00fh
	nop
	jr lae24h
	ld e,000h
	djnz lae28h
	rra
	jr $+16
	rst 38h
	ld c,b
	sbc a,h
	ld c,013h
	dec e
	dec d
lae19h:
	nop
	djnz lae3bh
	ld d,016h
	rst 38h
	jr nc,ladbdh
	ld c,013h
	dec e
lae24h:
	dec d
	nop
	jr $+27
lae28h:
	ld e,000h
	inc e
	rrca
	dec bc
	ld c,023h
	rst 38h
	jr c,$-98
	ld hl,0131ch
	ld e,00fh
	nop
	ld a,(de)
	inc e
	add hl,de
lae3bh:
	ld e,00fh
	dec c
	ld e,0ffh
	jr c,laddeh
	ld e,019h
	add hl,de
	nop
	rla
	dec bc
	jr edge_29
	inc hl
	nop
	djnz lae61h
	ld d,00fh
	dec e
	rst 38h
	jr c,ladf0h
	ld c,00bh
	ld e,00bh
	ld e,023h
	ld a,(de)
	rrca
	rrca
	inc e
	inc e
	add hl,de
	inc e
lae61h:
	rst 38h
; AE62h. input_edge bit 4 or 5 returns carry. Bit 0 steps CA29h up and bit 1 steps it down, then mark_38 draws it.
edge_29:
	ld hl,0ca29h
	ld a,(0ca07h)
	ld b,a
	and 030h
	scf
	ret nz
	ld a,b
	rra
	jr c,lae7dh
	rra
	ret nc
	ld a,(hl)
	inc a
	cp 003h
	jr c,lae7ah
	xor a
lae7ah:
	ld (hl),a
	jr lae86h
lae7dh:
	ld a,(hl)
	dec a
	cp 0ffh
	jr nz,lae85h
	ld a,002h
lae85h:
	ld (hl),a
lae86h:
	call 05f49h
	xor a
	call mark_38
	ld a,001h
; AE8Fh. Draws the block at (38h, 60h) and the 8 by 8 on the CA29h row.
mark_38:
	ld hl,03860h
	ld bc,00828h
	push af
	ld d,a
	xor a
	call 046ffh
	pop af
	push af
	ld a,(0ca29h)
	add a,a
	add a,a
	add a,a
	add a,a
	add a,060h
	ld e,a
	ld d,038h
	ld hl,05038h
	ld bc,00808h
	pop af
	rrca
	rrca
	rrca
	rrca
	or 0c8h
	call lmmm
	or a
	ret
; AEBBh. Clears 20h bytes at CBE0h and copies the screen record from the pager list.
fill_cbe:
	ld hl,0cbe0h
	ld bc,0001fh
	call fill_byte
	ld hl,lbb13h
	ld a,(0ca4ah)
	call lookup_word
	ld a,(0ca4bh)
	ld c,a
laed1h:
	ld a,(hl)
	ld b,a
	inc b
	ret z
	cp c
	inc hl
	push hl
	push bc
	call z,put_cbe
	pop bc
	pop hl
	inc hl
	inc hl
laee0h:
	inc hl
	jr laed1h
; AEE3h. Copies three bytes into the first empty slot at CBE0h.
put_cbe:
	ld c,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld e,(hl)
	ld hl,0cbe0h
	ld b,008h
laeedh:
	ld a,(hl)
	and a
	jr z,laef9h
	ld a,004h
	call add_hl_a
	djnz laeedh
	ret
laef9h:
	ld (hl),c
	inc l
	ld (hl),d
	inc l
	ld (hl),e
	ret
; AEFFh. A selects one of the flag handlers.
flag_go:
	call dispatch_a
	defw 0af4ah, 0af55h, 0af60h, 0af75h, 0af80h, 0af92h, 0af9dh, 0afach
	defw 0afb7h, 0afbdh, 0afc3h, 0afc9h, 0afd5h, 0afe0h, 0afe6h, 0afech
	defw 0affch, 0b002h, 0b008h, 0b00eh, 0b014h, 0b01ah, 0b020h, 0b028h
	defw 0b031h, 0b037h, 0b03dh, 0b043h, 6bffh, 0b04eh, 0b054h, 0b05fh
	defw 0b060h, 0afcfh, 0af54h, 6b55h
; AF4Ah. Sets D7D0h bit 6 and clears D7DDh bit 1.
set_d0:
	ld hl,0d7d0h
	set 6,(hl)
	ld hl,0d7ddh
	res 1,(hl)
	ret
; AF55h. Sets D7D0h bit 1 and clears D7DDh bit 5.
set_d0b:
	ld hl,0d7d0h
	set 1,(hl)
	ld hl,0d7ddh
	res 5,(hl)
	ret
; AF60h. Sets D7D1h bit 1, clears CADEh, sets CB7Dh, and jumps through 6B12h.
set_d1:
	ld hl,0d7d1h
	set 1,(hl)
	ld hl,0cadeh
	ld (hl),000h
	ld hl,0cb7dh
	ld (hl),001h
	call 06b12h
	jp 06bach
; AF75h. Clears D7D2h bit 5 and sets D7E3h bit 0.
res_d2:
	ld hl,0d7d2h
	res 5,(hl)
	ld hl,0d7e3h
	set 0,(hl)
	ret
; AF80h. Clears D7D3h bit 6, sets D7E3h bit 5, and jumps to 6B95h.
res_d3:
	ld hl,0d7d3h
	res 6,(hl)
	ld hl,0d7e3h
	set 5,(hl)
	ld hl,0cb7dh
	ld (hl),001h
	jp 06b95h
; AF92h. Sets D7D4h bit 5 and clears D7DEh bit 6.
set_d4:
	ld hl,0d7d4h
	set 5,(hl)
	ld hl,0d7deh
	res 6,(hl)
	ret
; AF9Dh. Sets D7D4h bit 4, stores 4 at CA22h, and clears D4E3h.
st_ca22:
	ld hl,0d7d4h
	set 4,(hl)
	ld a,004h
	ld (0ca22h),a
	xor a
	ld (0d4e3h),a
	ret
; AFACh. Sets D7D8h bit 0 and clears D7DEh bit 2.
set_d8:
	ld hl,0d7d8h
	set 0,(hl)
	ld hl,0d7deh
	res 2,(hl)
	ret
; AFB7h. Sets D7D9h bit 7.
set_d9:
	ld hl,0d7d9h
	set 7,(hl)
	ret
; AFBDh. Clears D7DBh bit 4.
res_db4:
	ld hl,0d7dbh
	res 4,(hl)
	ret
; AFC3h. Clears D7DBh bit 2.
res_db2:
	ld hl,0d7dbh
	res 2,(hl)
	ret
; AFC9h. Clears D7DCh bit 7.
res_dc7:
	ld hl,0d7dch
	res 7,(hl)
	ret
; AFD5h. Clears D7DCh bit 6.
res_dc6:
	ld hl,0d7dch
	res 6,(hl)
	ret
; AFE0h. Clears D7DCh bit 4 and D7E2h bit 6.
res_dc4:
	ld hl,0d7dch
	res 4,(hl)
	ld hl,0d7e2h
	res 6,(hl)
	ret
; AFE6h. Clears D7DCh bit 3.
res_dc3:
	ld hl,0d7dch
	res 3,(hl)
	ret
; AFECh. Clears D7DCh bit 2.
res_dc2:
	ld hl,0d7dch
	res 2,(hl)
	ret
; AFFCh. Clears D7DCh bit 1, sets D7E4h bit 3, and stores 66h at D7A0h.
st_66:
	ld hl,0d7dch
	res 1,(hl)
	ld hl,0d7e4h
	set 3,(hl)
	ld hl,0d7a0h
	ld (hl),066h
	ret
; B002h. Clears D7DDh bit 7.
res_dd7:
	ld hl,0d7ddh
	res 7,(hl)
	ret
; B008h. Clears D7DDh bit 6.
res_dd6:
	ld hl,0d7ddh
	res 6,(hl)
	ret
; B00Eh. Clears D7DDh bit 4.
res_dd4:
	ld hl,0d7ddh
	res 4,(hl)
	ret
; B014h. Clears D7DEh bit 7.
res_de7:
	ld hl,0d7deh
	res 7,(hl)
	ret
; B01Ah. Clears D7DEh bit 5.
res_de5:
	ld hl,0d7deh
	res 5,(hl)
	ret
; B020h. Clears D7DEh bit 1.
res_de1:
	ld hl,0d7deh
	res 1,(hl)
	ret
; B028h. Sets D7DFh bit 2 and clears bit 1.
set_df:
	ld hl,0d7dfh
	set 2,(hl)
	res 1,(hl)
	ret
; B031h. Clears D7DFh bit 0 and sets D7E0h bit 7.
res_df0:
	ld hl,0d7dfh
	res 0,(hl)
	inc hl
	set 7,(hl)
	ret
; B037h. Clears D7E1h bit 0.
res_e1:
	ld hl,0d7e1h
	res 0,(hl)
	ret
; B03Dh. Clears D7E2h bit 7.
res_e2:
	ld hl,0d7e2h
	res 7,(hl)
	ret
; B043h. Sets D7E3h bit 3.
set_e3:
	ld hl,0d7e3h
	set 3,(hl)
	ret
; B04Eh. Sets CAACh and clears CABAh.
st_aac:
	ld hl,0caach
	ld (hl),001h
	ld hl,0cabah
	ld (hl),000h
	ret
; B054h. Sets D7D4h bit 7.
set_d4b:
	ld hl,0d7d4h
	set 7,(hl)
	ret
; B054h. Sets D7E4h bit 5 and stores 99h at D7A1h.
st_99:
	ld hl,0d7e4h
	set 5,(hl)
	ld hl,0d7a1h
	ld (hl),099h
	ret
; B05Fh. Returns.
flag_ret:
	ret
; B060h. Clears CAACh.
clr_aac:
	ld hl,0caach
	ld (hl),000h
	ret
; B066h. Screen 5. Clears the four pages, writes the eight VDP registers, and turns sprites off.
mode_5:
	call 0c000h
	call 06a0dh
	ld a,005h
	call CHGMOD
	ld d,000h
	call clear_page
	ld d,001h
	call clear_page
	ld d,002h
	call clear_page
	ld d,003h
	call clear_page
	call vdp_wait
	ld b,008h
	ld hl,vdp_regs
vdp_8:
	push bc
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	push hl
	call WRTVDP
	pop hl
	pop bc
	djnz vdp_8
	jp sprites_off
; B09Dh. Eight VDP pairs. The first byte is the data and the second is the register.
vdp_regs:
	defb 000h,006h,001h,062h,005h,0efh,006h,01fh
	defb 008h,008h,009h,080h,00bh,001h,013h,0b4h
; B0ADh. Samples the joystick into input and the function keys into func.
poll_in:
	call rows_805
	call joy_or
	call edge_st
	call fn_bits
	ld hl,0ca0ah
	jr rise
; B0BEh. Stores A at input and the rising bits at input_edge.
edge_st:
	ld hl,0ca08h
; B0C1h. (HL) becomes A. The byte before HL receives the bits that rose.
rise:
	ld c,(hl)
	ld (hl),a
	xor c
	and (hl)
	dec hl
	ld (hl),a
	ret
; B0C8h. Reads the joystick and ORs in SNSMAT rows 4 and 8. Held bits are 1.
joy_or:
	ld e,08fh
	ld a,00fh
	call WRTPSG
	ld a,00eh
	di
	call RDPSG
	ei
	cpl
	and 03fh
	push af
	ld a,004h
	call SNSMAT
	cpl
	rlca
	rlca
	ld b,a
	rlca
	and 020h
	ld e,a
	ld a,b
	and 020h
	or e
	ld e,a
	ld a,008h
	call SNSMAT
	cpl
	rrca
	rrca
	ld b,a
	and 004h
	or e
	ld c,a
	ld a,b
	rrca
	rrca
	ld b,a
	and 018h
	or c
	ld c,a
	ld a,b
	rrca
	and 003h
	or c
	pop bc
	or b
	ret
; B109h. SNSMAT rows 6 and 7. Returns the func mask in A.
fn_bits:
	ld a,006h
	call SNSMAT
	cpl
	and 0e0h
	ld e,a
	ld a,007h
	call SNSMAT
	cpl
	ld b,a
	and 003h
	or e
	rlca
	rlca
	rlca
	ld e,a
	ld a,b
	and 080h
	rrca
	rrca
	or e
	and 03fh
	ret
; B129h. When the word at CA00h is 0805h, scans SNSMAT rows 0 through 5 into C7D0h and the rising bits into C7E0h.
rows_805:
	ld hl,(0ca00h)
	ld de,00805h
	call DCOMPR
	ret nz
	ld hl,0c7d0h
	ld de,0c7e0h
	ld b,006h
row_n:
	ld a,b
	sub 006h
	neg
	call SNSMAT
	cpl
	ld c,(hl)
	ld (hl),a
	xor c
	and (hl)
	ld (de),a
	inc hl
	inc de
	djnz row_n
	ret
; B14Eh. Dispatches on (ix+0) minus 1. Eleven handlers.
kind_ix:
	ld a,(ix+000h)
	dec a
	call dispatch_a
	defw set_f1, set_d93, res_d16, res_d27, res_d70, res_d33, res_d60
	defw set_d82, res_d90, set_da4, res_d64
; B16Bh. Sets D7F1h bit 6, clears D7D2h bit 2, sets D7E4h bit 7, and stores 3 at CA22h.
set_f1:
	ld hl,0d7f1h
	set 6,(hl)
	ld hl,0d7d2h
	res 2,(hl)
	ld hl,0d7e4h
	set 7,(hl)
	ld a,003h
	ld (0ca22h),a
	ret
; B180h. Sets D7D9h bit 3.
set_d93:
	ld hl,0d7d9h
	set 3,(hl)
	ret
; B186h. Clears D7D1h bit 6 and stores 1 at CA22h.
res_d16:
	ld hl,0d7d1h
	res 6,(hl)
	ld a,001h
	ld (0ca22h),a
	ret
; B191h. Clears D7D2h bit 7 and stores 2 at CA22h.
res_d27:
	ld hl,0d7d2h
	res 7,(hl)
	ld a,002h
	ld (0ca22h),a
	ret
; B19Ch. Clears D7D7h bit 0.
res_d70:
	ld hl,0d7d7h
	res 0,(hl)
	ret
; B1A2h. Clears D7D3h bit 3.
res_d33:
	ld hl,0d7d3h
	res 3,(hl)
	ret
; B1A8h. Clears D7D6h bit 0.
res_d60:
	ld hl,0d7d6h
	res 0,(hl)
	ret
; B1AEh. Sets D7D8h bit 2 and stores 9 at CA22h.
set_d82:
	ld hl,0d7d8h
	set 2,(hl)
	ld a,009h
	ld (0ca22h),a
	ret
; B1B9h. Clears D7D9h bit 0.
res_d90:
	ld hl,0d7d9h
	res 0,(hl)
	ret
; B1BFh. Sets D7DAh bit 4 and clears D7DFh bit 5.
set_da4:
	ld hl,0d7dah
	set 4,(hl)
	ld hl,0d7dfh
	res 5,(hl)
	ret
; B1CAh. Clears D7D6h bit 4, sets D7E2h bit 5, and stores 6 at CA22h.
res_d64:
	ld hl,0d7d6h
	res 4,(hl)
	ld hl,0d7e2h
	set 5,(hl)
	ld a,006h
	ld (0ca22h),a
	ret
; B1DAh. Pager 7, with D883h not FFh, gfx_id not 29h, and D860h empty, stores 4 there when D7D1h bit 1 is set.
arm_860:
	ld a,(0ca4ah)
	cp 007h
	ret nz
	ld a,(0d883h)
	inc a
	ret z
	ld a,(0ca76h)
	cp 029h
	ret z
	ld hl,0d860h
	ld a,(hl)
	and a
	ret nz
	ld a,(0d7d1h)
	and 002h
	ret z
	ld a,004h
	ld (0d860h),a
	ret
; B1FDh. Copies C0h by C0h from page 0 onto page 1. When D501h is below 2, copies six 8 by 8 tiles.
copy_c0:
	ld h,000h
	ld l,h
	ld d,h
	ld e,h
	ld bc,00c0h
	ld a,004h
	call hmmm
	ld hl,0c0c0h
	ld bc,04014h
	ld d,001h
	xor a
	call 046ffh
	ld a,(0d501h)
	cp 002h
	ret nc
	ld hl,0e838h
	ld de,048b8h
	ld b,006h
tile_n:
	push bc
	ld bc,00808h
	ld a,006h
	push hl
	push de
	call hmmm
	pop de
	pop hl
	ld a,d
	add a,008h
	ld d,a
	pop bc
	djnz tile_n
	ret
; B239h. Calls 045B9h, then one row of 20h at C B3h from (0, 0) and one at C C8h from (B8h, 0).
rows_2:
	call 045b9h
	ld c,0b3h
	ld de,0000h
	call row_32
	ld c,0c8h
	ld de,lb800h
; B249h. Calls 04A0Bh 20h times. A is C, and E gains 8 each pass.
row_32:
	ld b,020h
step_e:
	ld a,c
	call 04a0bh
	ld a,e
	add a,008h
	ld e,a
	djnz step_e
	ret
; B256h. walk_de, then L is kept inside 8..B7h.
bound_l:
	call walk_de
	ld a,l
	cp 008h
	jr c,lo_8
	cp 0b7h
	ret c
	ld l,0b7h
	ret
lo_8:
	ld l,008h
	ret
; B267h. A selects one of four words in DE. H gains D while a map bit is clear, H stays in 20h..B7h, and C from D41Ch is on the matching side of H. L then gains E on the same tests against B, inside 8..B6h.
walk_de:
	ld hl,step_4
	call lookup_word
	ex de,hl
	ld bc,(0d41ch)
step_h:
	ld a,d
	and a
	jr z,step_l
	call map_c
	push bc
	bit 7,d
	ld b,002h
	jr z,bit_h
	ld b,001h
bit_h:
	and b
	pop bc
	ret nz
	ld a,h
	sub 020h
	cp 098h
	ret nc
	ld a,e
	rla
	ld a,c
	jr c,hi_nc
	cp h
	ret c
	jr add_h
hi_nc:
	cp h
	ret nc
add_h:
	ld a,h
	add a,d
	ld h,a
	jr step_h
step_l:
	call map_c
	push bc
	bit 7,e
	ld b,008h
	jr z,bit_l
	ld b,004h
bit_l:
	and b
	pop bc
	ret nz
	ld a,l
	sub 008h
	cp 0afh
	ret nc
	ld a,e
	rla
	ld a,b
	jr c,lo_nc
	cp l
	ret c
	jr add_l
lo_nc:
	cp l
	ret nc
add_l:
	ld a,l
	add a,e
	ld l,a
	jr step_h
; B2C0h. Swaps H with L, calls 090CEh, and returns C in A.
map_c:
	push hl
	push de
	push bc
	ld a,h
	ld h,l
	ld l,a
	call 090ceh
	ld a,c
	pop bc
	pop de
	pop hl
	ret
; B2CEh. Four step words. The low byte steps L and the high byte steps H.
step_4:
	defw 0fe00h, 00200h, 000feh, 00002h
; B2D6h. Clears the six D460h slots, marks D445h, copies the six records, and jumps to 051E0h.
seed_46:
	ld hl,0d460h
	ld bc,005fh
	call fill_byte
	ld a,001h
	ld (0d445h),a
	ld de,0d460h
	ld hl,trip_6
	ld b,006h
seed_n:
	push de
	push bc
	ld a,001h
	ld (de),a
	inc de
	inc de
	ldi
	ldi
	ldi
	pop bc
	pop de
	ld a,010h
	call add_de_a
	djnz seed_n
	ld hl,0daa0h
	ld de,blk_da
	jp 051e0h
; B30Bh. Six 3-byte records copied into the D460h slots.
trip_6:
	defb 020h,008h,010h,038h,005h,013h,050h,00eh
	defb 008h,068h,009h,00eh,080h,00ch,005h,098h
	defb 00bh,00ch
; B31Dh. When a D460h slot is live, steps the six and returns carry.
run_46:
	call any_46
	ret nc
	call step_6
hit_c:
	scf
	ret
; B326h. Carry when a D460h kind is set. All six empty clears D445h.
any_46:
	ld hl,0d460h
	ld b,006h
six_n:
	ld a,(hl)
	and a
	jr nz,hit_c
	ld a,010h
	call add_hl_a
	djnz six_n
	xor a
	ld (0d445h),a
	ret
; B33Bh. Steps each live D460h slot and writes its two sprites.
step_6:
	ld ix,0d460h
	ld bc,00600h
six_i:
	ld a,(ix+000h)
	and a
	jr z,slot_on
	call dec_pf
	call spr_2
slot_on:
	ld de,0010h
	add ix,de
	inc c
	djnz six_i
	ret
; B357h. The first slot calls 06C6Fh when pos1_frac is 4. Hitting 0 clears kind. Otherwise state gains pos0.
dec_pf:
	push ix
	pop hl
	ld de,0d460h
	call DCOMPR
	jr nz,dec_go
	ld a,(ix+004h)
	cp 004h
	call z,06c6fh
dec_go:
	dec (ix+004h)
	jr z,clr_k
	ld a,(ix+001h)
	add a,(ix+003h)
	ld (ix+001h),a
	ret
clr_k:
	ld (ix+000h),000h
	ret
; B37Eh. Writes state, pos0_frac, and a pattern at DC28h + C*8, and again four bytes later with the pattern plus 4.
spr_2:
	ld a,c
	add a,a
	add a,a
	add a,a
	ld hl,0dc28h
	call add_hl_a
	ld d,h
	ld a,l
	add a,004h
	ld e,a
	ld a,(ix+001h)
	ld (hl),a
	ld (de),a
	inc hl
	inc de
	ld a,(ix+002h)
	ld (hl),a
	ld (de),a
	inc hl
	inc de
	ld a,c
	push hl
	ld hl,pat_6
	call add_hl_a
	ld a,(hl)
	pop hl
	ld (hl),a
	add a,004h
	ld (de),a
	ret
; B3AAh. Pattern byte for each of the six slots.
pat_6:
	defb 040h,050h,060h,058h,048h,040h
; B3B0h. Stream passed to 051E0h.
blk_da:
	defb 010h,007h,010h,048h,010h,007h,010h,048h
	defb 010h,007h,010h,048h,010h,007h,010h,048h
	defb 010h,007h,010h,048h,010h,007h,010h,048h
	defb 000h
; B3C9h. gfx_id 2Ah and cell1 of 8 copies 18h bytes to D8C0h and 8 bytes to DCB8h.
rec_2a:
	ld a,(0ca76h)
	cp 02ah
	ret nz
	ld a,(0ca51h)
	cp 008h
	ret nz
	ld de,0d8c0h
	ld hl,rec_18
	ld bc,0018h
	ldir
	ld de,0dcb8h
	ld hl,rec_08
	ld bc,0008h
	ldir
	ret
; B3ECh. 18h bytes copied to D8C0h.
rec_18:
	defb 000h,00eh,008h,002h,000h,000h,000h,060h
	defb 029h,010h,000h,001h,001h,001h,000h,048h
	defb 040h,000h,001h,000h,000h,000h,000h,000h
; B404h. Eight bytes copied to DCB8h.
rec_08:
	defb 008h,000h,007h,001h,001h,001h,001h,000h
	defb 022h,0b4h,049h,0b4h,05bh,0b4h,06eh,0b4h
	defb 089h,0b4h,0a6h,0b4h,0c2h,0b4h,0dbh,0b4h
	defb 0f8h,0b4h,013h,0b5h,037h,0b4h,000h,0feh
	defb 01eh,06bh,001h,0feh,041h,06bh,002h,005h
	defb 0feh,091h,06bh,003h,004h,0feh,03dh,06bh
	defb 0ffh,026h,06bh,000h,001h,0feh,041h,06bh
	defb 002h,005h,0feh,091h,06bh,003h,004h,0feh
	defb 03dh,06bh,0ffh,026h,06bh,000h,001h,003h
	defb 004h,0feh,039h,06bh,002h,0feh,091h,06bh
	defb 006h,0feh,026h,06bh,0ffh,03dh,06bh,000h
	defb 0feh,039h,06bh,001h,002h,003h,004h,005h
	defb 0feh,03dh,06bh,006h,0feh,026h,06bh,0ffh
	defb 041h,06bh,000h,001h,002h,003h,004h,005h
	defb 0feh,039h,06bh,006h,0feh,026h,06bh,008h
	defb 00ch,0feh,03dh,06bh,007h,009h,00ah,0feh
	defb 041h,06bh,0ffh,02ah,06bh,000h,001h,002h
	defb 005h,0feh,039h,06bh,003h,004h,0feh,035h
	defb 06bh,006h,0feh,026h,06bh,007h,009h,0feh
	defb 041h,06bh,008h,00ah,0feh,081h,06bh,0ffh
	defb 039h,06bh,000h,002h,003h,004h,005h,0feh
	defb 039h,06bh,001h,0feh,01eh,06bh,006h,0feh
	defb 026h,06bh,008h,0feh,03dh,06bh,007h,009h
	defb 0feh,041h,06bh,0ffh,035h,06bh,000h,002h
	defb 003h,004h,005h,0feh,039h,06bh,006h,0feh
	defb 026h,06bh,008h,0feh,03dh,06bh,001h,007h
	defb 009h,0feh,041h,06bh,0ffh,02ah,06bh,000h
	defb 001h,002h,003h,004h,005h,0feh,039h,06bh
	defb 006h,0feh,026h,06bh,007h,009h,0feh,041h
	defb 06bh,008h,0feh,085h,06bh,013h,0feh,026h
	defb 06bh,0ffh,02ah,06bh,000h,001h,002h,003h
	defb 004h,005h,0feh,01eh,06bh,006h,0feh,026h
	defb 06bh,008h,0feh,039h,06bh,007h,009h,00ah
	defb 013h,0feh,041h,06bh,0ffh,02ah,06bh,000h
	defb 001h,002h,003h,005h,0feh,039h,06bh,006h
	defb 0feh,026h,06bh,008h,0feh,03dh,06bh,004h
	defb 007h,009h,00ah,012h,0feh,041h,06bh,013h
	defb 0feh,02ah,06bh,0ffh,035h,06bh
; B532h. Phase 0 returns with bit 0 set. A matching pager and screen among the four pairs returns zero.
ph_hit:
	ld a,(0ca5fh)
	and a
	jr z,ph_nz
	ld b,004h
	ld de,pairs_4
pair_n:
	ld h,d
	ld l,e
	ld a,(0ca4ah)
	cp (hl)
	jr nz,pair_sk
	inc hl
	ld a,(0ca4bh)
	cp (hl)
	ret z
pair_sk:
	inc de
	inc de
	djnz pair_n
ph_nz:
	or 001h
	ret
; B552h. Four pager and screen pairs.
pairs_4:
	defb 004h,005h,007h,008h,00ah,00bh,00ch,007h
; B55Ah. Walks the 18h actors at CE00h. Skips an empty kind, a kind of 10h or more, and kind bit 7. 0806Fh returning carry skips the slot. Kind 0Ah with state 0 is skipped. 08100h returning zero sets carry.
scan_ce:
	push ix
	ld ix,0ce00h
	ld b,018h
ce_n:
	ld a,(ix+000h)
	and a
	jr z,ce_sk
	cp 010h
	jr nc,ce_sk
	rla
	jr c,ce_sk
	call 0806fh
	jr c,ce_sk
	ld a,(ix+000h)
	cp 00ah
	jr nz,ce_0a
	ld a,(ix+001h)
	and a
	jr z,ce_sk
ce_0a:
	call 08100h
	scf
	jr z,ce_out
ce_sk:
	ld de,00040h
	add ix,de
	djnz ce_n
	or a
ce_out:
	pop ix
	ret
; B592h. Phase 1, 2, and 3 pass that record to 08E40h. Any other phase indexes 10h-byte records by field 19h, except a field of 3 or more whose kind is not 3, which clears the four dpos bytes. frame becomes C times 2.
anim_ph:
	ld c,a
	ld a,(0ca5fh)
	ld de,lb68bh
	dec a
	jr z,ph_rec
	ld de,lb69bh
	dec a
	jr z,ph_rec
	dec a
	jr z,ph_rec
	ld a,(ix+019h)
	ld b,a
	cp 003h
	jr c,idx_10
	ld a,(ix+000h)
	cp 003h
	jr z,use_b
	xor a
	ld (ix+006h),a
	ld (ix+007h),a
	ld (ix+008h),a
	ld (ix+009h),a
	ld a,(0ca4ah)
	cp 00ch
	ld c,001h
	jr nz,st_2c
	ld c,003h
	jr st_2c
use_b:
	ld a,b
idx_10:
	add a,a
	add a,a
	add a,a
	add a,a
	ld de,lb65bh
	call add_de_a
ph_rec:
	call 08e40h
st_2c:
	ld a,c
	add a,a
	ld (ix+00dh),a
	ret
; B5E2h. frame selects a byte. One past that byte, wrapping at 0Ch, selects the byte stored back to frame.
cyc_0d:
	ld a,(ix+00dh)
	ld hl,lb6bbh
	call lookup_byte
	inc a
	cp 00ch
	jr c,cyc_w
	xor a
cyc_w:
	ld hl,lb6cbh
	call lookup_byte
	ld (ix+00dh),a
	ret
; B5FBh. state of 8 or 9 returns. Otherwise the state is saved, state becomes 8, wait becomes 3Ch, and move is cleared.
snap_8:
	ld a,(ix+001h)
	ld c,a
	sub 008h
	cp 002h
	ret c
	ld (ix+020h),c
	ld (ix+001h),008h
	ld a,03ch
	ld (ix+01ch),a
	ld a,(ix+00ch)
	ld (ix+022h),a
	ld a,(ix+00dh)
	and 007h
	ld (ix+015h),a
	ld (ix+00dh),a
	ld (ix+00ch),000h
	ret
; B626h. Counts wait down. Kind 0Bh returns. The low bits of wait change frame. At 0, phase of 2 or more jumps to 08EF2h. Below that, timer becomes 48h and state increments.
tick_w:
	dec (ix+01ch)
	jr z,hold_done
	ld a,(ix+000h)
	cp 00bh
	ret z
	ld a,(ix+01ch)
	rra
	ld b,000h
	jr nc,bit_f
	rra
	ld b,008h
	jr c,bit_f
	inc b
bit_f:
	ld a,(ix+015h)
	and 006h
	add a,b
	ld (ix+00dh),a
	or 001h
	ret
hold_done:
	ld a,(0ca5fh)
	cp 002h
	jp nc,08ef2h
	ld (ix+00eh),048h
	inc (ix+001h)
	ret
lb65bh:
	add a,b
	cp 000h
	nop
	add a,b
	ld bc,0000h
	nop
	nop
	add a,b
	cp 000h
	nop
	add a,b
	ld bc,0fe40h
	nop
	nop
	ret nz
	ld bc,0000h
	nop
	nop
	ld b,b
	cp 000h
	nop
	ret nz
	ld bc,0fdc0h
	nop
	nop
	ld b,b
	ld (bc),a
	nop
	nop
	nop
	nop
	ret nz
	defb 0fdh,000h,000h ;illegal sequence
	ld b,b
	ld (bc),a
lb68bh:
	ld b,b
	defb 0fdh,000h,000h ;illegal sequence
	ret nz
	ld (bc),a
	nop
	nop
	nop
	nop
	ld b,b
	defb 0fdh,000h,000h ;illegal sequence
	ret nz
	ld (bc),a
lb69bh:
	add a,b
	call m,CHKRAM
	add a,b
	inc bc
	nop
	nop
	nop
	nop
	add a,b
	call m,CHKRAM
	add a,b
	inc bc
	ld b,b
	ei
	nop
	nop
	ret nz
	inc b
	nop
	nop
	nop
	nop
	ld b,b
	ei
	nop
	nop
	ret nz
	inc b
lb6bbh:
	nop
	nop
	ld b,006h
	add hl,bc
	add hl,bc
	inc bc
lb6c2h:
	inc bc
	rrca
	ld bc,00705h
	ex af,af'
	ld a,(bc)
	ld (bc),a
	inc b
lb6cbh:
	nop
	add hl,bc
	ld c,006h
	rrca
	ld a,(bc)
	ld (bc),a
	dec bc
	inc c
	inc b
	dec c
	ex af,af'
	and c
	or a
	and h
	or a
	and a
	or a
	xor h
	or a
	cp b
	or a
	cp c
	or a
	cp (hl)
	or a
	pop bc
	or a
	call nz,0c7b7h
	or a
	jp z,0d9b7h
	or a
	sbc a,0b7h
	rst 18h
	or a
	pop hl
	or a
	pop hl
	or a
	pop hl
	or a
	jp po,0e5b7h
	or a
	pop af
	or a
	nop
	cp c
	dec b
	cp c
	ld a,(bc)
	cp c
	inc de
	cp c
	jr lb6c2h
	dec e
	cp c
	ld hl,(033b9h)
	cp c
	ld b,b
	cp c
	ld c,c
	cp c
	ld d,d
	cp c
	ld h,e
	cp c
	ld (hl),b
	cp c
	ld (hl),l
	cp c
	ld a,d
	cp c
	ld a,e
	cp c
	add a,c
	cp c
	sub c
	cp c
	sub a
	cp c
	and d
	cp c
	xor b
	cp c
	xor l
	cp c
	xor (hl)
	cp c
	or h
	cp c
	cp c
	cp c
	cp d
	cp c
	ret nz
	cp c
	push bc
	cp c
	push bc
	cp c
	add a,0b9h
	pop de
	cp c
	sub 0b9h
	sub 0b9h
	sub 0b9h
	sub 0b9h
	rst 10h
	cp c
	defb 0ddh,0b9h,0e3h ;illegal sequence
	cp c
	xor 0b9h
	cp 0b9h
	inc b
	cp d
	rrca
	cp d
	ld a,(de)
	cp d
	dec h
	cp d
	dec (hl)
	cp d
	ld b,b
	cp d
	ld b,(hl)
	cp d
	ld c,h
	cp d
	ld e,h
	cp d
	ld h,d
	cp d
	ld l,l
	cp d
	ld l,(hl)
	cp d
	ld a,c
	cp d
	add a,h
	cp d
	add a,l
	cp d
	add a,l
	cp d
	add a,(hl)
	cp d
	sub (hl)
	cp d
	sub (hl)
	cp d
	sub (hl)
	cp d
	sub (hl)
	cp d
	sub a
	cp d
	and d
	cp d
	and e
	cp d
	or e
	cp d
	jp 0d3bah
	cp d
	out (0bah),a
	call nc,0fdbah
	cp d
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld (bc),a
	cp e
	ld a,(bc)
	ld (de),a
	rst 38h
	inc b
	dec d
	rst 38h
	nop
	ld d,008h
	inc h
	rst 38h
	nop
	ld e,005h
	nop
	ld c,001h
	djnz $+4
	ld de,01203h
	inc b
	rst 38h
	nop
	inc de
	inc bc
	inc d
	rst 38h
	ld hl,0ff08h
	inc de
	jr nz,$+1
	ld bc,0ff09h
	inc b
	dec b
	rst 38h
	inc c
	rlca
	ld de,00806h
	ld a,(bc)
	jr lb7e1h
	ld d,010h
	djnz lb7edh
	dec bc
	jr $+1
	inc bc
	inc e
	dec b
	dec de
	rst 38h
	rst 38h
	dec b
	dec e
lb7e1h:
	rst 38h
	nop
	inc hl
	rst 38h
	nop
	inc c
	inc b
	dec c
	rlca
	ld hl,00e09h
lb7edh:
	dec bc
	ld (01911h),hl
	rst 38h
	inc a
	cp b
	ld b,c
	cp b
	ld b,(hl)
	cp b
	ld c,e
	cp b
	ld d,b
	cp b
	ld d,l
	cp b
	ld e,d
	cp b
lb800h:
	ld e,a
	cp b
	ld h,h
	cp b
	ld l,c
	cp b
	ld l,(hl)
	cp b
	ld (hl),a
	cp b
	ld a,b
	cp b
	adc a,c
	cp b
	sub (hl)
	cp b
	sbc a,e
	cp b
	and b
	cp b
	and l
	cp b
	and l
	cp b
	xor d
	cp b
	xor a
	cp b
	or h
	cp b
	cp c
	cp b
	cp (hl)
	cp b
	jp 0c8b8h
	cp b
	call 0ceb8h
	cp b
	out (0b8h),a
	ret c
	cp b
	defb 0ddh,0b8h,0e2h ;illegal sequence
	cp b
	rst 20h
	cp b
	call pe,0f1b8h
	cp b
	or 0b8h
	ei
	cp b
	ld (hl),c
	nop
	or b
	ld l,b
	rst 38h
	dec bc
	rlca
	ld h,e
	add hl,hl
	rst 38h
	sub c
	ld (bc),a
	jr nc,lb87ah
	rst 38h
	dec bc
	ex af,af'
	ld d,e
	add hl,hl
	rst 38h
	ld l,(hl)
	ld bc,02828h
	rst 38h
	cpl
	nop
	add a,b
	adc a,d
	rst 38h
	jp pe,05008h
	and d
	rst 38h
	ld (hl),c
	nop
	or b
	and d
	rst 38h
	ld l,000h
	ld l,02eh
	rst 38h
	ld sp,02800h
	adc a,(hl)
	rst 38h
	ld l,a
	ld bc,03e40h
	ld b,a
	ld (bc),a
	ld b,b
	add a,b
	rst 38h
	rst 38h
	ld l,a
	nop
lb87ah:
	ld d,b
	ld hl,(012fh)
	ld h,b
	adc a,b
	ld sp,08002h
	ld a,b
	ld sp,08e03h
	ld e,b
	rst 38h
	inc bc
	inc b
	add a,b
	add a,b
	inc bc
	dec b
	ld b,b
	ld (hl),b
	inc bc
	ex af,af'
	ld e,b
	ld (hl),b
	rst 38h
	ld l,006h
	inc h
	ld h,0ffh
	ld l,003h
	ld c,(hl)
	adc a,(hl)
	rst 38h
	ld l,004h
	jr nz,lb8c0h
	rst 38h
	ld sp,08400h
	ld l,0ffh
	ld sp,step_0
	djnz $+1
	ld sp,02e01h
	djnz $+1
	ld sp,step_0+1
	and h
	rst 38h
	ld sp,07e00h
	inc l
	rst 38h
	ld (hl),c
	dec b
lb8c0h:
	adc a,b
	ld b,b
	rst 38h
	ld b,e
	ld b,090h
	inc d
	rst 38h
	ld l,007h
	ld hl,(0ff48h)
	rst 38h
	ld l,a
	nop
	ld l,d
	ld e,b
	rst 38h
	ld (hl),b
	ld bc,la688h
	rst 38h
	cpl
	inc bc
	and b
	djnz $+1
	ld l,(hl)
	ld b,056h
	add a,d
	rst 38h
	ld c,b
	ld (bc),a
	ld l,a
	ld d,d
	rst 38h
	ld (hl),c
	inc bc
	ld a,(hl)
	adc a,d
	rst 38h
	ld l,009h
	add a,b
	sub b
	rst 38h
	ld l,00ah
	ld (hl),044h
	rst 38h
	ld l,000h
	sub b
	ld d,b
	rst 38h
	cpl
	ld bc,08030h
	rst 38h
	ld l,001h
	ld d,b
	ld e,b
	rst 38h
	add a,c
	nop
	ld d,b
	ld d,b
	rst 38h
	ld sp,05000h
	ld c,d
	ld sp,08001h
	ld (hl),b
	rst 38h
	ld l,004h
	ld d,b
	ld e,b
	rst 38h
	sbc a,b
	inc de
	ld d,b
	ld e,b
	rst 38h
	ex af,af'
	ld a,(bc)
	ld d,b
	ld b,(hl)
	ex af,af'
	dec bc
	ld (hl),b
	ld e,d
	ex af,af'
	inc c
	ld d,b
	halt
	rst 38h
	ld b,00dh
	ld d,b
	ld d,h
lb92eh:
	ld a,(bc)
	ld c,050h
	ld (hl),h
	rst 38h
	ld sp,0500fh
	ld d,h
	ld sp,05010h
	ld (hl),h
	ld sp,06811h
	ld h,b
	rst 38h
	inc bc
	ld (de),a
	ld d,b
	ld b,(hl)
	inc bc
	inc de
	ld (hl),b
	ld e,d
	rst 38h
	rlca
	inc d
	ld d,b
	ld b,(hl)
	ld l,015h
	ld (hl),b
	ld e,d
	rst 38h
	ld sp,05016h
	ld b,(hl)
	ld sp,07017h
	ld e,d
	ld sp,0601bh
	ld d,b
	ld sp,0801ch
	ld l,d
	rst 38h
	inc bc
	jr lb9b6h
	ld b,(hl)
	ld a,(bc)
	add hl,de
	ld (hl),b
	ld e,d
	ld l,01dh
	add a,b
	ld (hl),b
	rst 38h
	jr nc,$+28
	ld d,b
	ld e,(hl)
	rst 38h
	rla
	add a,l
	add hl,bc
	ld e,b
	ld e,b
	rst 38h
	rla
	sub a
	ld a,(bc)
	ld e,b
	ld e,b
	rst 38h
	ld d,0a0h
	dec bc
	ld e,b
	ld e,b
	rla
	sbc a,a
	inc c
	ld e,b
	ld e,b
	jr lb92eh
	dec c
	ld e,b
	ld e,b
	rst 38h
	rla
	adc a,(hl)
	rlca
	ld e,b
	ld e,b
	rst 38h
	rla
	and d
	ld b,058h
	ld e,b
	daa
	sub b
	inc bc
	ld e,b
	ld e,b
	rst 38h
	rla
	ex af,af'
	ld (bc),a
	ld e,b
	ld e,b
	rst 38h
	rla
	ld b,003h
	ld e,b
	ld e,b
	rst 38h
	rla
	jr nc,lb9b5h
	ld e,b
	ld e,b
	rst 38h
	rla
lb9b5h:
	ld a,(bc)
lb9b6h:
	dec b
	ld e,b
	ld e,b
	rst 38h
	rla
	sub d
	inc b
	ld l,b
lb9beh:
	ld e,b
	rst 38h
	rla
	sub (hl)
	ld c,068h
	ld e,b
	rst 38h
	rla
	cpl
	nop
	ld c,(hl)
	ld d,b
	rla
	jr nc,lb9cfh
	ld l,d
lb9cfh:
	ld l,b
	rst 38h
	rla
	sbc a,d
	rrca
	ld c,b
	ld e,b
	rst 38h
	rla
	sbc a,e
	djnz $+106
	ld e,b
	rst 38h
	rla
	sbc a,c
	dec b
	adc a,(hl)
	inc c
	rst 38h
	rla
	rlca
	ld (bc),a
	ld d,b
	ld e,b
	rla
	rlca
	inc bc
	ld (hl),b
	ld b,b
	rst 38h
	rla
	ld sp,05004h
	ld e,b
	rla
	ld sp,07005h
	ld b,b
	rla
	ld sp,07006h
	add a,b
	rst 38h
	rla
	add a,d
	ld de,05050h
	rst 38h
	rla
	inc bc
	rlca
	ld h,e
	ld (hl),017h
	inc bc
	ex af,af'
	ld d,h
	add a,b
	rst 38h
	rla
	dec bc
	add hl,bc
	ld d,b
	ld e,b
	rla
	sub l
	rra
	ld (hl),h
	ld a,b
	rst 38h
	rla
	ld b,00ah
	ld d,b
	ld e,b
	rla
	ld b,00bh
	ld (hl),b
	ld a,b
	rst 38h
	rla
	ld sp,0460ch
	ld b,b
	rla
	dec b
	dec c
	ld e,d
	ld h,b
	rla
	ld sp,0460eh
	add a,b
	rst 38h
	rla
	ld a,(bc)
	rrca
	ld h,b
	ld d,b
lba3ah:
	rla
	ld a,(bc)
	djnz lb9beh
	ld b,b
	rst 38h
	rla
	add hl,bc
	ld de,05464h
	rst 38h
	rla
	add a,c
	nop
	ld h,b
	ld d,h
	rst 38h
	rla
	ld sp,07012h
	inc (hl)
	rla
	ld sp,07013h
	ld (hl),h
	rla
	ld sp,08014h
	ld e,b
	rst 38h
	rla
	sub e
	ld (de),a
	ld b,b
	ld e,b
	rst 38h
	rla
	inc bc
	dec d
	ld d,h
	ld b,h
	rla
	inc bc
	ld d,060h
	halt
	rst 38h
	rst 38h
	rla
	rlca
	ld bc,04460h
	rla
	rlca
	ld (bc),a
	ld a,d
	add a,b
	rst 38h
	rla
	ld sp,06403h
	ld b,h
	rla
	ld sp,06404h
	ld (hl),b
	rst 38h
	rst 38h
	rst 38h
	rla
	ld sp,04407h
	ld b,b
	rla
	inc bc
	ex af,af'
	ld h,b
	ld h,b
lba90h:
	rla
	rlca
lba92h:
	add hl,bc
	add a,b
	add a,b
	rst 38h
	rst 38h
	ld h,09dh
lba99h:
	inc d
	ld (hl),b
	ld e,h
	jr z,lba3ah
	dec d
	ld (hl),b
	ld e,h
	rst 38h
	rst 38h
	rla
	inc bc
	nop
	ld h,h
	ld b,h
	rla
	inc bc
	ld bc,07064h
	rla
	inc bc
	dec b
	ld a,b
	ld c,b
	rst 38h
	rla
	cpl
	ld (bc),a
	add a,b
	ld b,b
	rla
	rlca
	inc bc
	ld d,h
	ld b,h
	rla
	ld sp,06404h
	add a,b
	rst 38h
	rla
	ld sp,06000h
	jr c,lbae0h
	ld sp,06401h
	add a,b
	rla
	ld sp,05402h
	ld e,b
	rst 38h
	rst 38h
	rla
	call po,02017h
	ld b,(hl)
	rla
	and a
	jr lbb11h
	adc a,h
	rla
	xor e
lbae0h:
	add hl,de
	add a,h
	jr c,lbafbh
	and d
	ld a,(de)
lbae6h:
	sub b
	add a,b
	jr lba90h
	dec de
	ld b,b
	ld b,b
	jr lba92h
	inc e
	ld b,b
	ld l,h
	jr lba99h
	dec e
	add a,h
	jr nz,$+26
	adc a,h
	ld e,084h
lbafbh:
	sbc a,(hl)
	rst 38h
	daa
	xor l
	ld d,030h
	ld e,(hl)
	rst 38h
	ld d,c
	ld sp,07800h
	adc a,h
	ld d,c
	ld sp,07001h
	ld l,b
	add a,b
	ld sp,07802h
lbb11h:
	ld c,b
	rst 38h
lbb13h:
	dec a
	cp e
	ld b,l
	cp e
	ld b,l
	cp e
	ld b,l
	cp e
	ld b,l
	cp e
	ld b,l
	cp e
	ld b,l
	cp e
	ld b,(hl)
	cp e
	ld c,(hl)
	cp e
	ld c,a
	cp e
	ld d,h
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	ld (hl),l
	cp e
	inc bc
	ld bc,04878h
	add hl,bc
	ld (bc),a
	sbc a,b
	and b
	rst 38h
	ld c,003h
	ld l,b
	jr lbb59h
	inc b
	jr nz,lbae6h
	rst 38h
	ld (bc),a
	dec b
	xor b
	ld c,b
	rst 38h
	nop
	ld b,088h
	jr z,lbb5ah
lbb59h:
	rlca
lbb5ah:
	ld d,b
	jr z,lbb5eh
	ex af,af'
lbb5eh:
	ld d,b
	ld c,b
	ld bc,05009h
	ld l,b
	ld bc,0500ah
	adc a,b
	ex af,af'
	dec bc
	ld l,b
	jr c,lbb75h
	inc c
	ld l,b
	ld a,b
	ld a,(bc)
	dec c
	adc a,b
	ld l,b
	rst 38h
lbb75h:
	rst 38h
lbb76h:
	nop
	nop
	adc a,h
	rla
	sub c
	ld (bc),a
	nop
	adc a,h
	ret nz
	rla
	ret nz
	inc b
	nop
	ld (hl),a
	adc a,h
	sub c
	ret nz
	inc b
	ld bc,0c077h
	nop
	ret nz
	inc b
	ld (bc),a
	ld (hl),a
	ret nz
	nop
	ret nz
	inc b
	inc bc
	add a,d
	ret nz
	nop
	ret nz
	inc b
	inc bc
	ld (hl),a
	add a,d
	nop
	jr nc,$+6
	inc bc
	nop
	add a,d
	jr nc,$+51
	ld bc,07703h
	add a,d
	ld sp,00470h
	inc bc
lbbadh:
	nop
	add a,d
	ld (hl),b
	ld (hl),c
	ld bc,07703h
	add a,d
	ld (hl),c
	ret nz
	inc b
	inc b
	nop
	ld (hl),a
	nop
	ret nz
	ld bc,07704h
	ret nz
	nop
	ld e,a
	inc b
	inc b
	ld (hl),a
	ret nz
	ld e,a
	ret nz
	ld bc,00005h
	ret nz
	nop
	ret nz
	ld (bc),a
	ex af,af'
	nop
	ret nz
	jr z,lbc47h
	ld bc,00009h
	ret nz
	nop
	ret nz
	ld bc,0000ah
	ret nz
	nop
	ret nz
	ld (bc),a
	dec c
	ld h,b
	ret nz
	jr nc,$+51
	ld bc,0570dh
	ld h,b
	jr nc,lbbadh
	inc b
	dec c
	and b
	ret nz
	ld (hl),b
	ld (hl),c
	ld bc,0970dh
	and b
	ld (hl),b
	ret nz
	inc b
	ld c,057h
	ld h,b
	nop
	dec sp
	inc b
	ld c,097h
	and b
	nop
	dec sp
	inc b
	ld c,000h
	ld d,a
	nop
	dec sp
	ld bc,0600eh
	sub a
	nop
	dec sp
	ld bc,la00eh
	ret nz
	nop
	dec sp
	ld bc,0000eh
	ret nz
	dec sp
	ret nz
	ld bc,0000fh
	ret nz
	nop
	ret nz
	ld (bc),a
	ld de,0c000h
	nop
	ret nz
	ld bc,00012h
	ret nz
	nop
	ret nz
	ld (bc),a
	inc de
	nop
	ret nz
	nop
	ret nz
	ld bc,0014h
	ret nz
	nop
	ret nz
	ld (bc),a
	dec d
	nop
	ret nz
	nop
	ret nz
	ld bc,00016h
	ret nz
	nop
	ret nz
lbc47h:
	ld (bc),a
	rla
	nop
	ret nz
	nop
	ret nz
	ld bc,0018h
	ret nz
	nop
	ret nz
	ld (bc),a
	add hl,de
	nop
	ret nz
	nop
	ret nz
	ld bc,0001ah
	ret nz
	nop
	ret nz
	ld (bc),a
	dec de
	nop
	ret nz
	nop
	ret nz
	ld bc,001ch
	ld (hl),a
	ld d,b
	ld d,c
	ld (bc),a
	inc e
	ld (hl),a
	add a,b
	ld d,b
lbc70h:
	ret nz
	inc bc
	inc e
	add a,b
	ret nz
	nop
	ld d,c
	ld (bc),a
	inc e
	ld b,a
	ret nz
	nop
	ld d,b
	ld (bc),a
	inc e
	and a
	ret nz
	ld d,c
	ret nz
	inc bc
	dec e
	ld (hl),a
	ret nz
	or h
	ret nz
	inc bc
	dec e
	ld (hl),a
	add a,b
	nop
	or h
	inc bc
	dec e
	and a
	ret nz
	nop
	or h
	inc bc
	dec e
	add a,b
	sub (hl)
	or b
	or h
	ld bc,0961dh
	xor b
	or b
	or h
	ld (bc),a
	ld e,077h
	ret nz
	nop
	ld (hl),c
	inc bc
	ld e,0a7h
	ret nz
	ld (hl),c
	ret nz
	inc bc
	ld e,077h
	add a,b
	ld (hl),c
	ret nz
	inc bc
	ld e,057h
	ld a,b
	sub c
	ret nz
	inc bc
	ld e,063h
	ld a,b
	sub b
	sub c
	ld (bc),a
	ld e,000h
	ld h,e
	sub b
	sub c
	ld bc,0571fh
	ret nz
	ld (hl),h
	ret nz
	inc bc
	rra
	ld d,a
	ld h,b
	nop
	ld (hl),h
	inc bc
	rra
	ld h,b
	add a,b
	nop
	ld sp,01f03h
	and a
	ret nz
	nop
	ld (hl),h
	inc bc
	rra
	ld h,b
	add a,h
	ld (hl),b
	ld (hl),h
	ld bc,0841fh
	and a
	ld (hl),b
	ld (hl),h
	ld (bc),a
	jr nz,lbc70h
	ret nz
	jr nc,$-62
	ld bc,05720h
	add a,h
	nop
	ret nz
	inc bc
	jr nz,lbd4fh
	ret nz
	nop
	jr nc,lbcffh
	ld hl,04037h
lbcffh:
	ld d,c
	ret nz
	inc bc
	ld hl,0c037h
lbd05h:
	ld d,b
	ld d,c
	ld (bc),a
	ld (04037h),hl
	nop
	ret nz
	inc bc
	inc hl
	scf
	ld b,b
	nop
	sub c
	inc bc
	inc hl
	ld b,b
	ret nz
	sub b
	sub c
	ld bc,027ffh
	cp l
	daa
	cp l
	add hl,sp
	cp l
	ld b,a
	cp l
	ld e,l
	cp l
	ld l,a
	cp l
	inc b
	inc b
	ld b,c
	ld b,d
	ld b,e
	ld b,h
	ld b,l
	ld b,b
	ld b,b
	ld b,(hl)
	ld b,l
lbd32h:
	ld b,b
	ld b,b
	ld b,(hl)
	nop
	ld b,a
	ld c,b
	nop
	inc bc
	inc b
	ld b,c
	ld b,d
	ld b,e
	ld b,h
	ld b,l
	ld b,b
	ld b,b
	ld b,(hl)
	nop
	ld b,a
	ld c,b
	nop
	inc b
	dec b
	ld c,c
	ld c,d
	ld c,d
	ld c,e
	ld c,h
	ld b,l
lbd4fh:
	ld b,b
	ld b,b
	ld b,b
	ld b,(hl)
	ld b,l
	ld b,b
	ld b,b
	ld b,b
	ld b,(hl)
	nop
	ld b,a
	ld b,b
	ld c,b
	nop
	inc b
	inc b
	ld c,c
	ld c,d
	ld c,e
	ld c,h
	ld b,l
	ld b,b
	ld b,b
	ld b,(hl)
	ld b,l
	ld b,b
	ld b,b
	ld b,(hl)
	nop
	ld b,a
	ld c,b
	nop
	inc bc
	inc b
	ld c,c
	ld c,d
	ld c,e
	ld c,h
	ld b,l
	ld b,b
	ld b,b
	ld b,(hl)
	nop
	ld b,a
	ld c,b
	nop
	dec b
	ld b,e
	ld h,b
	add a,b
	rlca
	inc h
	jr nz,lbd05h
	rlca
	dec d
	add a,b
	ld h,b
	add hl,bc
	ld h,060h
	ld h,b
	rst 38h
	inc b
	jr nc,lbdb1h
	sub b
	inc b
	ld b,c
	ld b,b
	ld b,b
	inc b
	ld d,d
	and b
	ld b,b
	rst 38h
	ld bc,03027h
	jr nz,$+3
	jr z,lbd32h
	add a,b
	rst 38h
lbda4h:
	ld a,(bc)
	dec b
	halt
	adc a,d
	ld e,042h
	inc bc
	ld l,e
	ld d,b
	add hl,bc
	ld (bc),a
	ld d,a
	ld h,b
lbdb1h:
	ld l,(hl)
	sub d
	nop
	ld b,b
	inc h
	ld bc,08e16h
	xor e
	ld e,(hl)
	add a,d
	ld bc,06c82h
	ld (06e00h),a
	sbc a,e
	ld e,(hl)
	add a,d
	ld (bc),a
	ld h,e
	ld b,h
	ld a,(bc)
	add hl,bc
	inc (hl)
	ld c,a
	ld a,(hl)
	and d
	inc b
	rra
	ld sp,0ecffh
	cp l
	call m,00cbdh
	cp (hl)
	inc c
	cp (hl)
	inc a
	cp (hl)
	inc l
	cp (hl)
	ld c,h
	cp (hl)
	ld e,h
	cp (hl)
	sbc a,h
	cp (hl)
	inc e
	cp (hl)
	ld l,h
	cp (hl)
	sbc a,h
	cp (hl)
	ld a,h
	cp (hl)
	ld h,b
	nop
	sub b
	nop
	jr nz,lbdf3h
	ld d,b
lbdf3h:
	ld bc,00200h
	ld d,b
	ld (bc),a
	nop
	inc bc
	nop
	inc b
	nop
	ld bc,0150h
	nop
	ld (bc),a
	ld d,b
	ld (bc),a
	nop
	inc bc
	nop
	inc b
	nop
	dec b
	nop
	ld b,020h
	nop
	jr nz,lbe10h
lbe10h:
	jr nc,lbe12h
lbe12h:
	ld b,b
	nop
	ld d,b
	nop
	ld h,b
	nop
	ld h,b
	nop
	ld h,b
	nop
	inc bc
	nop
	inc bc
	nop
	ld b,000h
	add hl,bc
	nop
	ld (de),a
	nop
	dec d
	nop
	jr nz,lbe2ah
lbe2ah:
	jr nc,lbe2ch
lbe2ch:
	dec b
	nop
	djnz lbe30h
lbe30h:
	dec d
	nop
	jr nz,lbe34h
lbe34h:
	dec h
	nop
	jr nc,lbe38h
lbe38h:
	dec (hl)
	nop
	ld b,b
	nop
	ld b,000h
	ld b,000h
	ld b,000h
	ld b,000h
	ex af,af'
	nop
	ex af,af'
	nop
	ex af,af'
	nop
	ex af,af'
	nop
	dec b
	nop
	djnz lbe50h
lbe50h:
	dec d
	nop
	jr nz,lbe54h
lbe54h:
	dec h
	nop
	jr nc,lbe58h
lbe58h:
	dec (hl)
	nop
	ld b,b
	nop
	djnz lbe5eh
lbe5eh:
	dec d
	nop
	jr nz,lbe62h
lbe62h:
	dec h
	nop
	jr nc,lbe66h
lbe66h:
	dec (hl)
	nop
	ld b,b
	nop
	ld b,l
	nop
	djnz lbe6eh
lbe6eh:
	djnz lbe70h
lbe70h:
	dec d
	nop
	jr nz,lbe74h
lbe74h:
	dec h
	nop
	jr nc,lbe78h
lbe78h:
	dec (hl)
	nop
	ld b,b
	nop
	nop
	nop
	nop
	nop
	dec b
	nop
	djnz lbe84h
lbe84h:
	dec d
	nop
	jr nz,lbe88h
lbe88h:
	dec h
	nop
	jr nc,lbe8ch
lbe8ch:
	ld bc,00100h
	nop
	ld (bc),a
	nop
	ld (bc),a
	nop
	inc bc
	nop
	inc bc
	nop
	inc b
	nop
	inc b
	nop
	ld bc,00100h
	nop
	ld bc,00100h
	nop
	ld bc,00100h
	nop
	ld bc,00100h
	nop
	ex (sp),hl
	cp 0f8h
	cp 0e9h
	ld sp,hl
	jp (hl)
	dec b
	call po,0dc02h
	rst 30h
	call c,0dc02h
	jp m,0f800h
	nop
	nop
	nop
	ex af,af'
	nop
	nop
	nop
	nop
	nop
	ret m
	nop
	nop
	nop
	ex af,af'
	nop
	ret m
	nop
	nop
	nop
	ex af,af'
	nop
	nop
	nop
	nop
	nop
	ret m
	nop
	nop
	nop
	ex af,af'
	nop
	ret m
	nop
	nop
	nop
	ex af,af'
	nop
	nop
	nop
	nop
	nop
	ret m
	nop
	nop
	nop
	ex af,af'
lbeech:
	ld b,b
	nop
	nop
	ld de,0000h
	nop
	nop
	inc d
	nop
	nop
	nop
	inc d
	xor b
	nop
	nop
	nop
	nop
	nop
	nop
	inc d
	nop
	nop
	nop
	nop
	nop
	inc b
	nop
	nop
	djnz lbf0bh
lbf0bh:
	nop
	jr z,lbf0eh
lbf0eh:
	djnz lbf10h
lbf10h:
	nop
	djnz lbf13h
lbf13h:
	nop
	djnz lbf16h
lbf16h:
	nop
	djnz lbf1ah
	nop
lbf1ah:
	inc b
	nop
	nop
	ld b,b
	nop
	ld bc,0a001h
	nop
	inc b
	nop
	nop
	djnz lbf28h
lbf28h:
	inc b
	nop
	ld l,b
	ld bc,01000h
	nop
	inc b
lbf30h:
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	inc d
	ld d,l
	ld d,l
	ld d,l
	ld d,c
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	nop
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld b,h
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	inc d
	ld b,l
	ld d,l
	ld d,c
	ld d,l
	ld d,l
	ld b,l
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	dec b
	ld d,l
	ld d,h
	ld d,l
	ld d,l
	ld d,c
	ld d,l
	ld b,l
	ld d,l
lbf60h:
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	ld b,h
	ld d,l
	ld d,h
	ld d,l
	ld d,l
	ld d,l
	ld d,c
	ld d,l
	dec d
	ld d,b
	ld d,l
	ld d,l
	ld d,l
	ld d,l
	jr nz,lbf7eh
	ex de,hl
	ld c,00bh
	ld e,00bh
	ret p
	dec e
	dec bc
lbf7eh:
	jr nz,lbf8fh
	ret p
	ld d,019h
	dec bc
	ld c,0ebh
	cp 020h
	inc e
	dec e
	dec bc
	jr nz,$+17
	cp 020h
lbf8fh:
	jr z,lbfa7h
	add hl,de
	dec bc
	ld c,0ffh
	ld l,b
	inc e
	ld a,(de)
	dec bc
	dec e
	dec e
	ld hl,01c19h
	ld c,0ffh
	ld l,b
	jr z,lbfb1h
	inc de
	dec e
	dec d
	rst 38h
lbfa7h:
	ld l,b
	ld d,h
	dec e
	jr lbfb7h
	dec d
	rrca
	ld (bc),a
	cp 068h
lbfb1h:
	ld h,h
	dec e
	jr lbfc0h
	dec d
	rrca
lbfb7h:
	inc bc
	cp 068h
	ld (hl),h
	dec e
	jr lbfc9h
	dec d
	rrca
lbfc0h:
	inc b
	rst 38h
	jr c,lbf60h
	dec e
	dec bc
	jr nz,lbfd7h
	ret p
lbfc9h:
	dec c
	add hl,de
	rla
	ld a,(de)
	ld d,00fh
	ld e,00fh
	rst 38h
	rst 38h
	add hl,bc
	rst 38h
	nop
	rst 38h
lbfd7h:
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
	jp 0b3e5h
