; Banks 1, 2, 3 at 6000h / 8000h / A000h. page_123 maps this window.
; slot_page2 finishes sub_5ff1h (ENASLT on page 2). cart_slot stores
; the slot id at cart_slot_id.

; --- bank 1 @ 6000h ---
slot_page2:
	and 080h
	or c
	ld c,a
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	and 00ch
	or c
	ld h,080h
	jp ENASLT

cart_slot:
	call RSLREG
	rrca
	rrca
	and 003h
	ld c,a
	ld b,000h
	ld hl,EXPTBL
	add hl,bc
	or (hl)
	ld c,a
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	and 00ch
	or c
	ld (cart_slot_id),a
	ret
	ld hl,0ad5ah
	ld (0f323h),hl
	ld a,(0c386h)
	ld h,080h
	call ENASLT
	di
	ld a,(0c38ah)
	inc a
l6040h:
	ld bc,002ffh
	jr nz,l6048h
	ld bc,01680h
l6048h:
	ld hl,0dd00h
	ld de,09600h
	ldir
	ld a,(0c388h)
	jp WSLREG
sub_6056h:
	ld hl,0ca40h
	ld bc,026bfh
	call 04236h
sub_605fh:
	ld a,020h
	ld hl,0ca52h
	ld (hl),a
	inc l
	ld (hl),a
	ld hl,0cac4h
	ld (hl),a
	inc l
	ld (hl),a
	ld hl,0ca54h
	ld (hl),a
	inc l
	ld (hl),a
	ret
sub_6074h:
	ld a,(0ca42h)
	ld d,a
	xor a
	ld hl,000c0h
	ld bc,0e014h
	jp 046ffh
sub_6082h:
	ld hl,08000h
	call 043fch
	call 043f6h
l608bh:
	ld a,(hl)
	cp 0ffh
	ret z
	cp 0feh
	jr nz,l609ah
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	jr l608bh
l609ah:
	call sub_60c4h
	ld a,(0ca9ch)
	or a
	jr z,l608bh
sub_60a3h:
	ld a,(hl)
	inc hl
	ld (0d7b9h),hl
	or a
	jr z,l60b4h
	dec a
	jp z,l6142h
	xor a
	ld (0ca9ch),a
	ret
l60b4h:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	or h
	jr z,l60bfh
	ld (0d7b7h),hl
	ret
l60bfh:
	xor a
	ld (0ca9ch),a
	ret
sub_60c4h:
	push hl
	call sub_6104h
	pop de
	ld a,(de)
	bit 7,a
	jr z,l60f8h
	ld d,h
	ld e,l
	jr nc,l60f1h
	ld a,(hl)
	cp 014h
	jr nc,l60e7h
	ld a,(0ca4ah)
	cp (hl)
	jr nz,l60f1h
	inc hl
	ld a,(0ca4bh)
	cp (hl)
	jr nz,l60f1h
	inc hl
	jr l60feh
l60e7h:
	inc hl
	ld a,(0ca76h)
	cp (hl)
	jr nz,l60f1h
	inc hl
	jr l60feh
l60f1h:
	inc de
	inc de
	inc de
	inc de
	inc de
	ex de,hl
	ret
l60f8h:
	jr c,l60feh
	inc hl
	inc hl
	inc hl
	ret
l60feh:
	ld a,001h
	ld (0ca9ch),a
	ret
sub_6104h:
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(hl)
	inc hl
	bit 4,a
	jr nz,l6124h
	ld a,b
	or a
	jr nz,l6114h
	scf
	ret
l6114h:
	ld a,(hl)
	call sub_6134h
	jr z,l611fh
	inc hl
	djnz l6114h
	scf
	ret
l611fh:
	inc hl
	djnz l611fh
	and a
	ret
l6124h:
	ld a,(hl)
	call sub_6134h
	jr nz,l612fh
	inc hl
	djnz l6124h
	and a
	ret
l612fh:
	inc hl
	djnz l611fh
	scf
	ret
sub_6134h:
	push bc
	push hl
	call 040f0h
	call 0b0f6h
	call 0411dh
	pop hl
	pop bc
	ret
l6142h:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld a,(hl)
	push af
	inc hl
	ld e,l
	ld d,h
	add a,a
	ld c,a
	ld b,000h
	add hl,bc
	pop bc
	push bc
	call sub_6172h
	pop bc
	ld c,b
l6157h:
	dec b
	cp (hl)
	jr c,l6166h
	inc hl
	ld (0d8e5h),a
	ld a,b
	or a
	ld a,(0d8e5h)
	jr nz,l6157h
l6166h:
	ld a,c
	sub b
	dec a
	add a,a
	ld h,d
	ld l,e
	call 0423eh
	jp l60b4h
sub_6172h:
	ld a,r
	ld c,a
	ld a,(0ca03h)
	xor c
	rlca
	rlca
	rlca
	cp 064h
	ret c
	sub 064h
	ret
	ld hl,(0d7b9h)
	call 0411dh
	call sub_61a6h
	call 041c2h
	jr nc,l61a1h
	call 0411dh
	ld a,(hl)
	ld (0d7b6h),a
	inc hl
	call sub_60a3h
	call 041c2h
	jp 0ba96h
l61a1h:
	call 0ba96h
	inc (hl)
	ret
sub_61a6h:
	inc hl
	inc hl
	ld a,(hl)
	cp 0ffh
	jr z,l61b4h
	cp 0feh
	jr nz,l61b4h
	inc hl
	scf
	ret
l61b4h:
	and a
	ret
sub_61b6h:
	ld a,(0ca97h)
	or a
	jp z,0411dh
	jp 04122h
	call sub_61ceh
l61c3h:
	call 04142h
	jp 041efh
	call sub_61dch
	jr l61c3h
sub_61ceh:
	ld a,001h
	ld (0d8a8h),a
	ex de,hl
	push hl
	call 040f0h
	call 0b612h
	pop de
sub_61dch:
	call 04122h
	ld a,d
	ld hl,08000h
	call 043fch
	call 043f6h
	call sub_6504h
	call 0413fh
	ld a,(ix+000h)
	cp 002h
	ret nz
	jp 041cdh
	call sub_6247h
	jp 041efh
	call sub_658bh
	ld a,(0e220h)
	and a
	call 0413fh
	jp 041cdh
	call sub_6247h
	jp 041bdh
	ld a,001h
	ld (0d8a8h),a
	ld a,(0cb03h)
	cp 060h
	ld l,010h
	jr nc,l6221h
	ld l,090h
l6221h:
	call 040f0h
	push hl
	call 0b612h
	pop de
	call 04122h
	ld a,(ix+000h)
	cp 016h
	ld a,(ix+011h)
	jr nz,l6238h
	ld a,00fh
l6238h:
	ld hl,08002h
	call 043fch
	call 043f6h
	call sub_6504h
	jp 041b5h
sub_6247h:
	call sub_658bh
	ld a,(0e220h)
	and a
	jr l6275h
	cp 001h
	ld hl,08010h
	jr c,l625fh
	ld hl,08012h
	jr z,l625fh
	ld hl,08014h
l625fh:
	call 0411dh
	call 043fch
	call sub_636dh
	ld a,001h
	ld (0d7bbh),a
	call 08b1fh
	ld a,004h
	ld (0ca01h),a
l6275h:
	jp 0413fh
	ld hl,0cab5h
	inc (hl)
	ld hl,0ca52h
	ld a,(hl)
	add a,008h
	ld (hl),a
	ld hl,010c8h
	ld bc,06f08h
	ld a,(0ca42h)
	ld d,a
	xor a
	call 046ffh
	call 04288h
	call 042bch
	jr l6275h
	ld hl,0d8e1h
	ld (hl),070h
	ld a,001h
	ld (0d8e2h),a
	jr l62b5h
	ld hl,0d8e1h
	ld (hl),000h
	ld a,001h
	ld (0d8e2h),a
	jr l62b5h
l62b1h:
	xor a
	ld (0d8e2h),a
l62b5h:
	ld a,d
	call sub_62eah
	ld d,a
	ld a,e
	call sub_62eah
	push hl
	push de
	push bc
	ld hl,00000h
	ld b,a
	or a
	jr z,l62ceh
	ld de,00018h
l62cbh:
	add hl,de
	djnz l62cbh
l62ceh:
	pop bc
	pop de
	ld e,d
	ld d,000h
	add hl,de
	ld de,0dd00h
	add hl,de
	ld d,h
	ld e,l
	pop hl
l62dbh:
	push bc
	push de
	call sub_62f0h
	pop de
	pop bc
	ld a,018h
	call 04243h
	djnz l62dbh
	ret
sub_62eah:
	rra
	rra
	rra
	and 01fh
	ret
sub_62f0h:
	ld a,(0d8e2h)
	or a
	jr nz,l62fbh
	ld b,000h
	ldir
	ret
l62fbh:
	ld a,(hl)
	ld (de),a
	inc de
	dec c
	jr nz,l62fbh
	ret
	call 0416ch
	call 043f6h
	ld a,(hl)
	add a,e
	ld e,a
	inc hl
	ld a,(hl)
	add a,d
	ld d,a
	inc hl
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	jr l633dh
	push af
	call 04122h
	call sub_6340h
	ld hl,08006h
	call 043fch
	push de
	call 04950h
	pop de
	ld a,e
	sub 008h
	ld e,a
	pop af
	ld hl,0800ah
	call 043fch
	call 043f6h
	call 04950h
l633dh:
	jp 040f0h
sub_6340h:
	ld de,03818h
	ld a,(0cb03h)
	cp 070h
	ret nc
	ld e,0a8h
	ret
	call 04122h
	call sub_6340h
	ld a,e
	sub 008h
	ld e,a
	ld hl,08008h
	call 043fch
	call 04950h
	jr l633dh
	call 0411dh
	ld hl,0800eh
	call 043fch
	call 040f0h
sub_636dh:
	xor a
	ld (0ca9ch),a
	call 0411dh
	call l608bh
	jr l633dh
sub_6379h:
	ld a,(0ca97h)
	or a
	jp z,0411dh
	jp 04122h
	call 0411dh
	push hl
	pop bc
	exx
	ld b,000h
	exx
	ld hl,0800ch
	call 043fch
l6392h:
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld a,c
	cp e
	jr nz,l63a3h
	ld a,b
	cp d
	jr nz,l63a3h
	exx
	ld a,b
	exx
	scf
	jr l63c6h
l63a3h:
	inc hl
	exx
	inc b
	ld a,b
	exx
	cp 024h
	jr nz,l6392h
	and a
	jr l63c6h
	call sub_6379h
	inc hl
	ld a,(hl)
	jr l63c6h
	call sub_61b6h
	ld hl,(0d7b7h)
	inc hl
	ld a,(hl)
	jr l63c6h
	call 0411dh
	call sub_6082h
l63c6h:
	jp 041c2h
sub_63c9h:
	ld hl,08008h
	jr l63e0h
	ld hl,08004h
	jr l63e0h
	ld hl,08006h
	jr l63e0h
	ld hl,0800ah
	jr l63e0h
	ld hl,08002h
l63e0h:
	call 0411dh
	call 043fch
	call sub_636dh
	jr l63c6h
	ld hl,0cc80h
	ld bc,0007fh
	call 04236h
	ld hl,0cc00h
	ld bc,0007fh
	call 04236h
	ld hl,0d760h
	ld bc,0000fh
	jp 04236h
	push ix
	pop de
	ld a,006h
	jp 04243h
	call 041c2h
	call sub_63c9h
	ld a,001h
	ld (0d7bbh),a
	call 0b68eh
	ld a,004h
	ld (0ca01h),a
l6421h:
	jp 041d2h
	call 041adh
	call 0bb10h
	jr l6421h
	ld a,(0cb4bh)
	or a
	ret z
	ld a,(0cb3ch)
	or a
	ret nz
	ld hl,0cb4eh
	dec (hl)
	ret nz
	ld (hl),010h
	ld hl,0ca53h
	dec (hl)
	jr nz,l645dh
	ld hl,00140h
	ld (0cb63h),hl
	ld a,(0ca01h)
	or a
	jr nz,l6459h
	ld hl,0cb00h
	ld (hl),01ch
	call sub_6ba0h
	jr l645dh
l6459h:
	xor a
	ld (0ca40h),a
l645dh:
	jp 04288h
	call 0412ch
	ld de,000f0h
	ld bc,00112h
	call 05081h
l646ch:
	jp 04176h
	call 0412ch
	ld a,(hl)
	cp 0ffh
	jr l646ch
	ld bc,00201h
	call 04183h
	call 0507ah
	jr l646ch
	call 04183h
	ld a,(hl)
	jr l646ch
sub_6488h:
	ld a,(0cab5h)
	or a
	ret z
	ld b,a
	xor a
l648fh:
	add a,008h
	djnz l648fh
	add a,020h
	ld hl,0ca52h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
	call 0418eh
	call 043f6h
	jp 041cah
	call 04122h
	ld hl,08042h
	call 043fch
	ld a,(0d706h)
	call 043f6h
	jp 04176h
	call 04122h
	call 043fch
	call 04918h
l64c0h:
	jp 041cah
	call 04122h
	call 043fch
	call 043f6h
	ld de,00c94h
	call 04950h
	jr l64c0h
	call 041a0h
	call 0a543h
	jp 040f0h
	ld de,01098h
	ld b,004h
	call sub_6546h
	jp 04179h
	call 0411dh
	ld hl,08016h
	call 043fch
	call 041c2h
	ld de,01098h
	ld b,004h
	call sub_6546h
	jr l6501h
	call sub_6504h
l6501h:
	jp 041c5h
sub_6504h:
	ld a,(0caa1h)
	add a,004h
	ld e,a
	jr l6517h
	ld a,(0cb03h)
	cp 080h
	ld e,020h
	jr nc,l6517h
	ld e,080h
l6517h:
	ld d,008h
	ld b,004h
	call sub_6546h
	ld a,d
	sub 004h
	ld h,a
	ld a,e
	sub 004h
	ld l,a
	ld a,(0d8a8h)
	and a
	ld bc,0b828h
	jr nz,l6531h
	ld b,0e0h
l6531h:
	ld a,(0ca42h)
	ld d,a
	ld a,099h
	push hl
	push bc
	call 046ffh
	pop de
	pop hl
	ld c,007h
	ld a,(0ca42h)
	jp 046bch
sub_6546h:
	call sub_666ah
	call sub_654fh
	jp 040f0h
sub_654fh:
	ld a,(hl)
	cp 004h
	inc hl
	jr c,l6558h
	dec hl
	ld a,004h
l6558h:
	ld (0e220h),a
	ld a,(hl)
	ld (0caa3h),a
	ld (0e225h),hl
	ld (0e229h),de
	ld (0e227h),de
	ld a,b
	ld (0e22bh),a
	xor a
	ld h,a
	ld l,a
	ld (0e223h),hl
	ld (0e221h),a
	ld (0e22dh),a
	inc a
	ld (0e222h),a
	ret
	call sub_658bh
	jp 041c5h
	call sub_658bh
	jp 04179h
sub_658bh:
	ld hl,0e220h
	ld a,(hl)
	and a
	ret z
	ld b,a
	inc l
	ld a,(hl)
	call 0424dh

jt_6597_start:
	defw 065a1h
	defw 065b4h
	defw 065c7h
	defw 0665ah
	defw 06661h
jt_6597_end:
	call sub_666ah
	ld a,b
	ld hl,065aah
	call 0424eh
	jp 040f0h
	sbc a,b
	ld h,(hl)
	xor d
	ld h,(hl)
	add a,e
	ld h,(hl)
	call sub_65f8h
	ret c
	ld de,(0e227h)
	ld a,0e2h
	call 05d18h
	ld a,038h
	ld (0e228h),a
	ret
	ld h,008h
	ld a,(0d8a8h)
	and a
	ld b,0b0h
	jr nz,l65d3h
	ld b,0d8h
l65d3h:
	call sub_6604h
	ret c
	call sub_666ah
	ld de,(0e223h)
	ld hl,(0e225h)
	ld bc,0e220h
	add hl,de
	ld a,(hl)
	call 040f0h
	cp 004h
	jr c,l65f1h
	ld a,004h
	ld (bc),a
	ret
l65f1h:
	ld (bc),a
	inc de
	ld (0e223h),de
	ret
sub_65f8h:
	ld h,030h
	ld a,(0d8a8h)
	and a
	ld b,088h
	jr nz,sub_6604h
	ld b,0b0h
sub_6604h:
	ld a,(0e229h)
	ld l,a
	ld a,(0ca09h)
	and 020h
	jr nz,l6616h
	ld a,(0ca07h)
	and 030h
	jr z,l664ah
l6616h:
	ex de,hl
	ld hl,0caddh
	ld a,(hl)
	dec a
	jr nz,l661fh
	inc (hl)
l661fh:
	ex de,hl
	ld (0e227h),hl
	ld a,(0e22bh)
	add a,a
	add a,a
	add a,a
	ld c,a
	ld a,(0e221h)
	cp 004h
	jr nz,l6639h
	ld a,h
	sub 028h
	ld h,a
	ld a,b
	add a,028h
	ld b,a
l6639h:
	ld a,(0ca42h)
	ld d,a
	ld a,099h
	call 046ffh
	xor a
	ld (0e221h),a
	ld (0e22dh),a
	ret
l664ah:
	ld a,(0ca03h)
	and 008h
	ld c,001h
	jr z,l6655h
	ld c,000h
l6655h:
	call sub_6788h
	scf
	ret
	ld hl,0e22ch
	dec (hl)
	ret nz
	jr l6665h
	call sub_65f8h
	ret c
l6665h:
	xor a
	ld (0e220h),a
	ret
sub_666ah:
	ld a,(0ca97h)
	or a
	jp nz,04122h
	ld a,(0caafh)
	or a
	jp nz,04122h
	ld a,(0ca01h)
	cp 004h
	jp z,0411dh
	jp 04122h
	ld hl,0e22dh
	ld a,(hl)
	and a
	jr nz,l66c4h
	ld a,(0ca07h)
	and 030h
	jr nz,l6695h
	ld c,002h
	jr l66bah
l6695h:
	ld (hl),001h
	ret
	ld hl,0e22dh
	ld a,(hl)
	and a
	jr nz,l66c4h
	ld a,(0ca07h)
	and 030h
	jr nz,l6695h
	ld c,001h
	jr l66bah
	ld hl,0e22dh
	ld a,(hl)
	and a
	jr nz,l66c4h
	ld a,(0ca07h)
	and 030h
	jr nz,l6695h
	ld c,004h
l66bah:
	ld hl,0e222h
	ld a,(hl)
	and a
	jr z,l66c4h
	dec (hl)
	ret nz
	ld (hl),c
l66c4h:
	ld hl,(0e223h)
	inc hl
	ld (0e223h),hl
	dec hl
	ld de,(0e225h)
	add hl,de
	ld a,(hl)
	ld de,(0e227h)
	ld b,a
	inc a
	jr z,l674eh
	inc a
	jp z,l6762h
	inc a
	jp z,l6774h
	inc a
	jp z,l67bdh
	inc a
	jp z,l67c2h
	ld a,b
	sub 076h
	cp 00ah
	jr c,l671ah
	ld a,b
	sub 0d4h
	cp 00ch
	jr nc,l66fch
	add a,00ah
	jr l671ah
l66fch:
	ld a,b
	call 05d18h
	ld a,c
	and a
	jr z,l670bh
	ld hl,(0e223h)
	inc hl
	ld (0e223h),hl
l670bh:
	ld hl,0e228h
	ld a,(hl)
	add a,008h
	ld (hl),a
	ld a,(0e22dh)
	and a
	ret z
	jp l66c4h
l671ah:
	call 04122h
	call sub_6723h
	jp sub_666ah
sub_6723h:
	push af
	ld a,b
	ld (0caa3h),a
	ld a,038h
	ld (0e228h),a
	pop af
	ld d,008h
	ld hl,08004h
	call 043fch
	call 043f6h
l6739h:
	ld a,(hl)
	ld b,a
	inc b
	jr z,l6747h
	call 05d18h
	ld a,d
	add a,008h
	ld d,a
	jr l6739h
l6747h:
	ld d,030h
	ld a,0e2h
	jp 05d18h
l674eh:
	ld a,0e3h
	call 05d18h
	ld a,01eh
	ld (0e22ch),a
	ld a,003h
	ld (0e221h),a
	xor a
	ld (0caa3h),a
	ret
l6762h:
	ld hl,0e227h
	ld a,(hl)
	add a,008h
	ld (hl),a
	inc hl
	ld (hl),038h
	ld a,(0e22dh)
	and a
	ret z
	jp l66c4h
l6774h:
	ld a,030h
	ld (0e228h),a
sub_6779h:
	ld a,0e3h
	call 05d18h
	ld c,001h
	call sub_6788h
	ld hl,0e221h
	inc (hl)
	ret
sub_6788h:
	ld a,(0e22bh)
	dec a
	add a,a
	add a,a
	add a,a
	ld b,a
	ld a,(0e229h)
	add a,b
	ld e,a
	ld a,(0d8a8h)
	and a
	ld d,0b0h
	jr nz,l679fh
	ld d,0d8h
l679fh:
	ld a,c
	and a
	jr z,l67a8h
	ld a,0ech
	jp 05d18h
l67a8h:
	ex de,hl
	ld bc,00808h
	ld a,(0ca42h)
	ld d,a
	ld a,(0caafh)
	or a
	ld a,099h
	jp z,046ffh
	xor a
	jp 046ffh
l67bdh:
	call sub_6779h
	inc (hl)
	ret
l67c2h:
	call sub_6779h
	ld (hl),004h
	ld a,001h
	ld (0caddh),a
	ret
sub_67cdh:
	ld hl,(0ca0ch)
	bit 2,h
	ld hl,0f600h
	ld de,0f400h
	ld bc,0e705h
	jr z,l67e5h
	ld hl,0f200h
	ld de,0f000h
	ld b,0efh
l67e5h:
	ld (0ca0eh),hl
	ld (0ca0ch),de
	jp 04522h
	call sub_67f5h
	jp 041f7h
sub_67f5h:
	call sub_69dah
	ld a,(0caa0h)
	or a
	jr z,l680eh
	ld a,(0e040h)
	cp 009h
	jr z,l680eh
	call 041d5h
	call 0b67dh
	jp 040f0h
l680eh:
	ld a,(0cb4bh)
	or a
	jp nz,l68b1h
	ld a,(0ca67h)
	and a
	jp nz,l6954h
	ld a,(0d8aah)
	cp 002h
	jp z,l6954h
	and a
	jp nz,l693fh
	ld a,(0ca4ah)
	ld b,a
	cp 00fh
	jp z,l6993h
	ld a,(0d8aeh)
	and a
	jp nz,l68beh
	ld a,(0ca5fh)
	and a
	jr nz,l684eh
	ld a,(0ca50h)
	ld c,a
	cp 007h
	jr nz,l684eh
	ld a,c
	sub 009h
	cp 002h
	jp c,l699dh
l684eh:
	ld a,b
	cp 013h
	jr nz,l6859h
	ld a,c
	cp 004h
	jp z,l6935h
l6859h:
	ld hl,0ca0bh
	ld a,(hl)
	add a,068h
	and 078h
	ld (hl),a
	ld a,(00007h)
	ld c,a
	ld hl,(0ca0ch)
	xor a
	call 044e2h
	ld a,(0ca0bh)
	ld d,010h
	add a,a
l6873h:
	ld h,06dh
	ld l,a
	add hl,hl
	ld b,020h
	otir
	add a,090h
	dec d
	jr nz,l6873h
	ld a,(0ca1ch)
	and a
	ld e,000h
	jr z,l688ch
	ld a,(0d8a5h)
	ld e,a
l688ch:
	ld a,(0ca0bh)
	ld d,010h
	ld h,0dch
l6893h:
	ld b,008h
	ld l,a
	ex af,af'
l6897h:
	ld a,l
	and 003h
	ld a,(hl)
	jr nz,l68a3h
	add a,e
	cp 0d8h
	jr nz,l68a3h
	inc a
l68a3h:
	out (c),a
	inc l
	djnz l6897h
	ex af,af'
	add a,048h
	and 078h
	dec d
	jr nz,l6893h
	ret
l68b1h:
	ld a,(0cb0eh)
	dec a
	jr z,l68f5h
	ld a,(0ca1ch)
	or a
	jp z,04f97h
l68beh:
	ld hl,0da00h
	ld bc,00200h
	call sub_69d2h
	ld a,(00007h)
	ld c,a
	ld hl,(0ca0eh)
	xor a
	call 044e2h
	ld hl,0dc00h
	ld b,080h
	ld a,(0ca1ch)
	ld e,000h
	and a
	jr z,l68e3h
	ld a,(0d8a5h)
	ld e,a
l68e3h:
	ld a,b
	and 003h
	ld a,(hl)
	jr nz,l68efh
	add a,e
	cp 0d8h
	jr nz,l68efh
	inc a
l68efh:
	out (c),a
	inc hl
	djnz l68e3h
	ret
l68f5h:
	ld hl,0da80h
	ld bc,00180h
	call sub_69d2h
	ld hl,(0ca0ch)
	ld de,00180h
	add hl,de
	ex de,hl
	ld hl,0da00h
	ld bc,00080h
	call sub_69d6h
	ld a,(00007h)
	ld c,a
	ld hl,(0ca0eh)
	xor a
	call 044e2h
	ld a,(0ca1ch)
	or a
	ld e,000h
	jr z,l6926h
	ld a,(0d8a5h)
	ld e,a
l6926h:
	ld hl,0dc20h
	ld b,060h
	call l68e3h
	ld hl,0dc00h
	ld b,020h
	jr l68e3h
l6935h:
	ld a,(0cb0eh)
	cp 002h
	jp z,04f97h
	jr l6954h
l693fh:
	ld a,(0ca4bh)
	cp 002h
	jp nz,04f97h
	ld a,(0cb03h)
	ld b,a
	ld a,(0d823h)
	cp b
	jp c,04f97h
	jr l6954h
l6954h:
	ld hl,0dbe0h
	ld de,(0ca0ch)
	ld b,010h
l695dh:
	push bc
	ld bc,00020h
	push bc
	push hl
	call sub_69d6h
	pop hl
	pop bc
	or a
	sbc hl,bc
	ld a,020h
	call 04243h
	pop bc
	djnz l695dh
	ld hl,0dc78h
	ld de,(0ca0eh)
	ld b,010h
l697ch:
	push bc
	ld bc,00008h
	push bc
	push hl
	call sub_69d6h
	pop hl
	pop bc
	or a
	sbc hl,bc
	ld a,008h
	call 04243h
	pop bc
	djnz l697ch
	ret
l6993h:
	ld a,(0ce2eh)
	ld b,a
	ld a,(0ce6eh)
	cp b
	jr c,l6954h
l699dh:
	ld hl,0daa0h
	ld bc,00160h
	push bc
	call sub_69d2h
	pop bc
	ld hl,(0ca0ch)
	add hl,bc
	ex de,hl
	ld hl,0da00h
	ld bc,000a0h
	call sub_69d6h
	ld hl,0dc28h
	ld de,(0ca0eh)
	ld bc,00058h
	push bc
	call sub_69d6h
	pop bc
	ld hl,(0ca0eh)
	add hl,bc
	ex de,hl
	ld hl,0dc00h
	ld bc,00028h
	jr sub_69d6h
sub_69d2h:
	ld de,(0ca0ch)
sub_69d6h:
	xor a
	jp 04486h
sub_69dah:
	ld a,(0ca4ah)
	cp 012h
	ret nz
	ld a,(0d881h)
	inc a
	ret z
	ld hl,0dc00h
	ld bc,02000h
l69ebh:
	push bc
	push hl
	ld a,(hl)
	cp 0e0h
	jr nz,l6a03h
	ld l,c
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld de,0da00h
	add hl,de
	ld bc,0000fh
	call 04236h
l6a03h:
	pop hl
	inc hl
	inc hl
	inc hl
	inc hl
	pop bc
	inc c
	djnz l69ebh
	ret
sub_6a0dh:
	ld a,001h
	jr l6a68h
l6a11h:
	ld a,007h
	jr l6a68h
	ld a,009h
	jr l6a68h
	ld a,00ah
	jr l6a68h
	ld a,00bh
	jr l6a68h
	ld a,00ch
	jr l6a68h
	ld a,00dh
	jr l6a68h
	ld a,00eh
	jr l6a68h
	ld a,00fh
	jr l6a68h
sub_6a31h:
	call sub_6cdah
	ld a,08eh
	jr l6a68h
	ld a,010h
	jr l6a68h
	ld a,012h
	jr l6a68h
	ld a,013h
	jr l6a68h
	ld a,014h
	jr l6a68h
	ld a,015h
	jr l6a68h
	ld a,016h
	jr l6a68h
	ld a,017h
	jr l6a68h
	ld a,018h
	jr l6a68h
	ld a,019h
	jr l6a68h
	ld a,01ah
	jr l6a68h
	ld a,01bh
	jr l6a68h
	ld a,01ch
	jr l6a68h
l6a68h:
	jp 0c340h
	ld a,004h
	jr l6a68h
	ld a,01dh
	jr l6a68h
	ld a,01eh
	jr l6a68h
	ld a,01fh
	jr l6a68h
	ld a,020h
	jr l6a68h
	ld a,021h
	jr l6a68h
	ld a,022h
	jr l6a68h
	ld a,023h
	jr l6a68h
	ld a,024h
	jr l6a68h
	ld a,025h
	jr l6a68h
	ld a,026h
	jr l6a68h
	ld a,027h
	jr l6a68h
l6a9bh:
	ld a,028h
	jr l6a68h
	ld a,029h
	jr l6a68h
	ld a,02ah
	jr l6a68h
	ld a,02bh
	jr l6a68h
	ld a,02ch
	jr l6a68h
	ld a,02dh
	jr l6a68h
	ld a,02eh
	jr l6a68h
	ld a,02fh
	jr l6a68h
	ld a,030h
	jr l6a68h
	call sub_6cdah
	ld a,082h
	jr l6a68h
	ld a,031h
	jr l6a68h
	ld a,047h
	jr l6a68h
	ld a,044h
	jr l6a68h
	ld a,08fh
	jr l6a68h
	ld a,090h
	jr l6b32h
	ld a,032h
	jr l6b32h
	ld a,033h
	jr l6b32h
	ld a,085h
	jr l6b32h
	ld a,034h
	jr l6b32h
	ld a,035h
	jr l6b32h
	ld a,091h
	jr l6b32h
	ld a,036h
	jr l6b32h
	ld a,038h
	jr l6b32h
	ld a,039h
	jr l6b32h
	ld a,03ah
	jr l6b32h
	ld a,03bh
	jr l6b32h
	ld a,03ch
	jr l6b32h
	ld a,03dh
	jr l6b32h
	ld a,03eh
	jr l6b32h
	ld a,005h
	jr l6b32h
	ld a,040h
	jr l6b32h
	ld a,041h
	jr l6b32h
	ld a,06ah
	jr l6b32h
	ld a,06bh
	jr l6b32h
	ld a,06ch
	jr l6b32h
	ld a,06dh
	jr l6b32h
	ld a,06eh
	jr l6b32h
l6b32h:
	jp 0c340h
	ld a,06fh
	jr l6b32h
	ld a,070h
	jr l6b32h
	ld a,071h
	jr l6b32h
	ld a,072h
	jr l6b32h
	ld a,073h
	jr l6b32h
	ld a,056h
	jr l6b32h
	ld a,057h
	jr l6b32h
	ld a,058h
	jr l6b32h
	ld a,059h
	jr l6b32h
	ld a,05ah
	jr l6b32h
	ld a,05bh
	jr l6b32h
	ld a,074h
	jr l6b32h
	ld a,075h
	jr l6b32h
	ld a,076h
	jr l6b32h
	ld a,077h
	jr l6b32h
	ld a,078h
	jr l6b32h
	ld a,0a1h
	jr l6b32h
	ld a,07ah
	jr l6b32h
	ld a,07bh
	jr l6b32h
	ld a,07ch
	jr l6b32h
l6b85h:
	ld a,07dh
	jr l6b32h
	ld a,07eh
	jr l6b32h
l6b8dh:
	ld a,07fh
	jr l6b32h
l6b91h:
	ld a,080h
	jr l6b32h
	ld a,081h
	jr l6b32h
	call sub_6cdah
	ld a,08ch
	jr l6b32h
sub_6ba0h:
	ld a,08dh
	jr l6b32h
	ld a,099h
	jr l6b32h
	ld a,09bh
	jr l6b32h
	ld a,09ch
	jr l6b32h
	ld a,09dh
	jr l6bf8h
	ld a,09eh
	jr l6bf8h
	ld a,09fh
	jr l6bf8h
	ld a,0a2h
	jr l6bf8h
	ld a,0a3h
	jr l6bf8h
	ld a,0a4h
	jr l6bf8h
sub_6bc8h:
	ld a,0a5h
	jr l6bf8h
	ld a,084h
	jr l6bf8h
	ld a,0a6h
	jr l6bf8h
	ld a,0a7h
	jr l6bf8h
	ld a,0f1h
	jr l6bf8h
	ld a,0f2h
	jr l6bf8h
sub_6be0h:
	ld a,0f3h
	jr l6bf8h
l6be4h:
	ld a,0f4h
	jr l6bf8h
	ld a,0f6h
	jr l6bf8h
	ld a,0f7h
	jr l6bf8h
	ld a,0f8h
	jr l6bf8h
	ld a,0f9h
	jr l6bf8h
l6bf8h:
	jp 0c340h
	ld a,083h
	jr l6bf8h
	ld a,0a8h
	jr l6bf8h
	ld a,0a9h
	jr l6bf8h
	ld a,0aah
	jr l6bf8h
	ld a,079h
	jr l6bf8h
	ld a,002h
	jr l6bf8h
	ld a,037h
	jr l6bf8h
	ld a,048h
	jr l6bf8h
	ld a,093h
	jr l6bf8h
	ld a,049h
	jr l6bf8h
	ld a,092h
	jr l6bf8h
	ld a,09ah
	jr l6bf8h
	ld a,043h
	jr l6bf8h
	ld a,045h
	jr l6bf8h
	ld a,046h
	jr l6bf8h
	ld a,003h
	jr l6bf8h
	ld a,042h
	jr l6bf8h
	ld a,086h
	jr l6bf8h
	ld a,094h
	jr l6bf8h
	ld a,04ah
	jr l6bf8h
	ld a,04bh
	jr l6bf8h
	ld a,04ch
	jr l6bf8h
	ld a,04dh
	jr l6bf8h
	ld a,04eh
	jr l6bf8h
	ld a,04fh
	jr l6bf8h
	ld a,050h
	jr l6bf8h
	ld a,051h
	jr l6bf8h
	ld a,052h
	jr l6bf8h
	ld a,053h
	jr l6bf8h
	ld a,054h
	jr l6bf8h
	ld a,055h
	jr l6bf8h
	ld a,05ch
	jr l6ca3h
	ld a,05dh
	jr l6ca3h
	ld a,05eh
	jr l6ca3h
	ld a,05fh
	jr l6ca3h
	ld a,060h
	jr l6ca3h
	ld a,061h
	jr l6ca3h
	ld a,062h
	jr l6ca3h
	ld a,063h
	jr l6ca3h
	ld a,087h
	jr l6ca3h
	ld a,088h
	jr l6ca3h
	ld a,095h
	jr l6ca3h
l6ca3h:
	jp 0c340h
l6ca6h:
	ld a,089h
	jr l6ca3h
	ld a,08ah
	jr l6ca3h
	ld a,064h
	jr l6ca3h
	ld a,098h
	jr l6ca3h
	ld a,065h
	jr l6ca3h
	ld a,097h
	jr l6ca3h
	ld a,096h
	jr l6ca3h
	ld a,0a0h
	jr l6ca3h
	ld a,08bh
	jr l6ca3h
	ld a,066h
	jr l6ca3h
	ld a,067h
	jr l6ca3h
	ld a,068h
	jr l6ca3h
	ld a,069h
	jr l6ca3h
sub_6cdah:
	push hl
	ld hl,00000h
	ld (0ca19h),hl
	pop hl
	ret
l6ce3h:
	call sub_6dbbh
	call 04127h
	ld hl,082b8h
	ld de,08000h
	call 04d4ah
	ld hl,08135h
	call 04d4eh
	ld hl,08195h
	call 04d52h
	ld a,055h
	ld (0ca75h),a
	xor a
	ld (0ca42h),a
	ld d,001h
	call 04be4h
	ld hl,08336h
	ld de,00100h
	call sub_6d65h
	inc hl
	ld de,00302h
	call sub_6d65h
	inc hl
	ld de,00504h
	call sub_6d65h
	ld hl,0009eh
	ld d,00ch
	ld bc,0ff06h
l6d2bh:
	ld a,003h
	call 046e6h
	ld a,l
	add a,008h
	ld l,a
	dec d
	jr nz,l6d2bh
	ld hl,00698h
	ld d,01fh
	ld bc,06806h
l6d3fh:
	ld a,003h
	call 046dah
	ld a,h
	add a,008h
	ld h,a
	dec d
	jr nz,l6d3fh
	ld hl,00098h
	ld d,h
	ld e,l
	ld bc,00068h
	ld a,078h
	call 047edh
	ld de,0bbcah
	ld hl,0f800h
	xor a
	call 0456eh
	jp 040f0h
sub_6d65h:
	ld (0ca4ch),de
l6d69h:
	ld a,(hl)
	inc a
	ret z
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld a,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,a
	push de
	push bc
	call sub_6da2h
	pop bc
	pop de
	ld hl,0e500h
	call sub_6d8ah
	pop hl
	inc hl
	jr l6d69h
sub_6d8ah:
	push bc
	push de
	ld b,c
l6d8dh:
	ld a,(hl)
	and a
	call nz,04a0bh
	ld a,d
	add a,008h
	ld d,a
	inc hl
	djnz l6d8dh
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz sub_6d8ah
	ret
sub_6da2h:
	ld de,0e500h
l6da5h:
	ld a,(hl)
	cp 0ffh
	ret z
	sub 0f7h
	jr nc,l6db1h
	ldi
	jr l6da5h
l6db1h:
	ld b,a
	inc hl
	ld a,(hl)
l6db4h:
	ld (de),a
	inc de
	djnz l6db4h
	inc hl
	jr l6da5h
sub_6dbbh:
	call 04127h
	ld hl,08114h
	ld de,08000h
	call 04d4ah
	ld hl,0811fh
	call 04d56h
	jr l6de6h
	call 04127h
	ld hl,0812ah
	ld de,08000h
	jr l6de3h
	call 04193h
	ld de,0b567h
	ld hl,0b58bh
l6de3h:
	call 04d3eh
l6de6h:
	jp 040f0h
sub_6de9h:
	call 04127h
	ld hl,08114h
	ld de,08000h
	jr l6de3h
	call 04179h
	ld hl,0aa44h
	call 0463fh
	jr l6de6h
	call 04171h
	ld de,08000h
	ld hl,08037h
	call 04d3eh
	jr l6de6h
	call 04162h
	ld de,0bba0h
	call 04534h
	jr l6de6h
sub_6e18h:
	call 0416ch
	ld hl,093e5h
	call 043f6h
	ld de,092b8h
	call 04d56h
	jr l6de6h
	ld de,00820h
	call 0412ch
	ld hl,08098h
	ld bc,0a840h
l6e35h:
	push bc
	push de
	xor a
	ld b,a
	call 04486h
	pop de
	pop bc
	ld a,080h
	call 04243h
	djnz l6e35h
	jp 04179h
l6e48h:
	call 04136h
	ld de,00000h
	ld hl,08000h
	ld bc,l7050h
	call sub_6ed6h
	ld de,03800h
	ld hl,0a300h
	ld bc,08040h
	call sub_6ec9h
	call 04131h
	call sub_6eb4h
	ld de,03840h
	ld hl,0af99h
	ld bc,08040h
	call sub_6ec9h
	ld hl,08000h
	ld e,000h
	ld b,e
	call sub_6eadh
	ld hl,08800h
	ld e,040h
	ld b,000h
	call sub_6eadh
	ld hl,09000h
	ld e,080h
	ld b,000h
	call sub_6eadh
	ld hl,09800h
	ld e,0c0h
	ld b,08bh
	call sub_6eadh
	ld hl,030e0h
	ld de,008e8h
	ld bc,03808h
	ld a,00fh
	call 04767h
	jp 040f0h
sub_6eadh:
	ld d,000h
	ld c,00fh
	jp 0489ch
sub_6eb4h:
	ld de,00050h
	ld hl,09c58h
	ld bc,0702ch
	jp sub_6ed6h
	call 04131h
	call sub_6eb4h
	jp 04176h
sub_6ec9h:
	push de
	push bc
	ex de,hl
	ld hl,0d000h
	push hl
	call 051e0h
	pop hl
	pop bc
	pop de
sub_6ed6h:
	push bc
	push de
	ld a,001h
	ld b,000h
	call 04486h
	pop de
	pop bc
	ld a,080h
	call 04243h
	djnz sub_6ed6h
	ret
	call 04171h
	ld de,0863dh
	ld hl,086a1h
	call 04d46h
	call 04162h
	ld de,0b905h
	ld hl,0b909h
	call 04d46h
	call 040f0h
	jp l6fe8h
	call 0412ch
	ld de,00080h
	ld hl,0b093h
	ld bc,02605h
	call 0489ch
l6f16h:
	jp 04176h
	call 04127h
	ld hl,08114h
	ld de,08000h
	call 04d46h
	jr l6f16h
	ld a,(0ca61h)
	or a
	ret z
	call 04162h
	dec a
	ld de,0bc04h
	call 04403h
	call 04534h
	jp 041d2h
	call 04171h
	ld de,09ea2h
	ld hl,09eb2h
	call 04d56h
	jr l6f53h
	ld de,0a81bh
	call 04171h
l6f50h:
	call 04534h
l6f53h:
	jp 041c2h
	ld de,0ba0fh
	call 04162h
	jr l6f50h
	ld de,0a81bh
	call 04171h
l6f64h:
	call 04534h
	jp 0413fh
	ld de,0be79h
	call 04167h
	jr l6f64h
	call sub_6f78h
	jp 041c2h
sub_6f78h:
	call 04158h
	ld de,09638h
	ld hl,0e280h
	ld a,001h
	call 0456eh
	call 040f0h
	ld hl,080d6h
	ld de,006e2h
	ld a,00fh
	jp 047abh
	ld hl,0b9c8h
l6f97h:
	ld de,0b9b2h
	call 0416ch
	call 04d56h
	jp 041c2h
	ld hl,0b9e1h
	jr l6f97h
	call sub_6faeh
	jp 041efh
sub_6faeh:
	call 04162h
	ld de,0bc6eh
	ld hl,0fe00h
l6fb7h:
	xor a
	call 0456eh
	jp 0413fh
	call 04162h
	ld de,0bd99h
	ld hl,0fa00h
	jr l6fb7h
sub_6fc9h:
	call 0418eh
	ld hl,0a1d8h
	call 0463fh
	jp 040f0h
	call 041bdh
	call 051e0h
	jr l703fh
sub_6fddh:
	call 04171h
	ld hl,096abh
	call 043f6h
	jr l703fh
l6fe8h:
	call 0418eh
	ld hl,0a412h
	ld de,00080h
	ld bc,00820h
	call 050f4h
	jr l703fh
	call 04171h
	ld hl,0965dh
	ld de,008c0h
	ld bc,00203h
	call 0509ah
	ld hl,09667h
	ld de,0c050h
	ld bc,00208h
	call 0509ah
	ld hl,09677h
	ld de,0c868h
	ld bc,00606h
	call 0509ah
	ld hl,09677h
	ld de,0c898h
	ld bc,00606h
	jr l703ch
	ld hl,0969bh
	jr l7033h
	ld hl,096a3h
l7033h:
	call 04171h
	ld de,0d004h
	ld bc,00204h
l703ch:
	call 0509ah
l703fh:
	jp 040f0h
	call sub_7048h
	jp 041cah
sub_7048h:
	ld a,(0cae2h)
	or a
	ret z
	call sub_7064h
l7050h:
	jp 042a8h
	call sub_7059h
	jp 041cah
sub_7059h:
	ld a,(0cae2h)
	or a
	ret z
	call sub_7064h
	jp 042adh
sub_7064h:
	call 04171h
	ld hl,09663h
	ld de,080c0h
	ld bc,00202h
	jr l703ch
	call sub_708eh
	jp 041bdh
	call sub_707eh
	jp 041c5h
sub_707eh:
	ld hl,0ca42h
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call sub_708eh
	pop af
	pop hl
	ld (hl),a
	ret
sub_708eh:
	call 04171h
	ld hl,0dd00h
	ld de,096bfh
	call 051e0h
	call 040f0h
	ld a,055h
	ld hl,00706h
	ld (0ca75h),a
	ld (0ca4ch),hl
	call 04d1ch
	jp 057aeh
	ld hl,0d8e3h
	ld (hl),b
	push af
	push de
	call 0416ch
	ld hl,093fdh
	call 043f6h
	ld bc,00604h
	call sub_70f2h
	pop de
	pop af
	or a
	jp nz,040f0h
	ld a,(0cb21h)
	dec a
	jp nz,040f0h
	ld hl,095d1h
	ld a,d
	add a,008h
	ld d,a
	ld a,e
	add a,020h
	ld e,a
	ld bc,00202h
l70deh:
	call sub_70f2h
	jp 040f0h
	push af
	xor a
	ld (0d8e3h),a
	pop af
	call 0416ch
	call 043f6h
	jr l70deh
sub_70f2h:
	ld a,(0d8e3h)
	or a
	jp z,050e8h
	jp 050fah
	call 04171h
	ld hl,0a719h
	ld de,04000h
	ld bc,01308h
	jr l711bh
	ld hl,0a818h
	jr l7112h
	ld hl,0a815h
l7112h:
	call 04171h
	ld de,l6040h
	ld bc,00103h
l711bh:
	call 050e8h
l711eh:
	jp 041c2h
	call sub_7131h
	call 05106h
	jr l711eh
	call sub_7131h
	call 05100h
	jr l711eh
sub_7131h:
	call 0416ch
	ld hl,0b9d8h
	ld de,08894h
	ld bc,00303h
	ret
	call 0416ch
	ld hl,0b9e7h
	ld de,06837h
	ld bc,00202h
	call 05106h
	jr l711eh
	call 0418eh
	ld de,01068h
	ld bc,00a02h
	call 050a0h
	jp 041d2h
	call 04183h
	ld de,0bb4ah
	ld hl,0e900h
	call 051e0h
	ld hl,0e900h
	ld de,04041h
	ld bc,00b10h
	call 050e2h
	jp 04179h
	call 04183h
	ld de,0bc95h
	ld hl,0e900h
	call 051e0h
	ld hl,0e900h
	ld de,05050h
	ld bc,0050ch
	jr l719ch
	call 04183h
	ld hl,0bbd5h
	ld de,04038h
	ld bc,00c10h
l719ch:
	call 050e8h
	jp 04179h
	call 04158h
	ld de,0be74h
	ld hl,0e2c0h
	call 051e0h
	ld hl,0e2c0h
	ld de,02818h
	ld bc,0140eh
	call 050e8h
	call 0419dh
	call 0a0f9h
	jr l71dah
	call 04158h
	ld a,(0d8cdh)
	add a,003h
	add a,a
	ld hl,0bf3eh
	call 0423eh
	ld de,05820h
	ld bc,00102h
	call 050e8h
l71dah:
	jp 041adh
	push hl
	push de
	push bc
	call sub_71e9h
	pop bc
	pop de
	pop hl
	jp l62b1h
sub_71e9h:
	ld a,(0ca4ah)
	cp 006h
	jp z,050d6h
	jp 050a0h
	call sub_6fddh
	jp 041cah
	call 0418eh
	ld hl,0bccfh
	call 0463fh
	jp 041b5h
sub_7206h:
	ld d,003h
	call 04be4h
	call 04171h
	ld e,000h
	ld hl,097e2h
	ld b,076h
	call sub_723ch
	ld e,020h
	ld hl,09b92h
	ld b,054h
	call sub_723ch
	ld e,038h
	ld hl,09e32h
	ld b,00eh
	call sub_723ch
l722ch:
	call 0416ch
	ld e,040h
	ld hl,0badbh
	ld b,080h
	call sub_723ch
	jp 040f0h
sub_723ch:
	ld c,007h
	ld d,000h
	jp 0489ch
	ld bc,00400h
	ld hl,EXPTBL
l7249h:
	push bc
	push hl
	ld a,(hl)
	bit 7,a
	jr nz,l725ch
	ld a,c
	call sub_7271h
l7254h:
	pop hl
	pop bc
	ret c
	inc hl
	inc c
	djnz l7249h
	ret
l725ch:
	and 080h
	or c
	call sub_7264h
	jr l7254h
sub_7264h:
	ld b,004h
l7266h:
	push bc
	call sub_7271h
	pop bc
	ret c
	add a,004h
	djnz l7266h
	ret
sub_7271h:
	push af
	ld hl,08000h
	call ENASLT
	ld hl,08000h
	ld b,000h
l727dh:
	ld a,(hl)
	cpl
	ld (hl),a
	cp (hl)
	cpl
	ld (hl),a
	jr nz,l728bh
	inc hl
	djnz l727dh
	pop af
	scf
	ret
l728bh:
	pop af
	and a
	ret
	ld hl,0ca03h
	inc (hl)
	ld bc,(0ca00h)
	ld a,c
	cp 003h
	jr nc,l729fh
	ld hl,l7747h
	push hl
l729fh:
	call 0424dh

jt_72a2_start:
	defw 072b2h
	defw 0731fh
	defw 0735eh
	defw 07386h
	defw 07398h
	defw 073d2h
	defw 07655h
	defw 07726h
jt_72a2_end:
	ld a,b
	cp 001h
	jr z,l72c8h
	jr nc,l72dch
	call 045fdh
	call 04179h
	call 092d1h
	call 040f0h
	jp l7348h
l72c8h:
	call 04179h
	call 0932fh
	call 040f0h
	ld a,(0ca14h)
	or a
	ret z
	call sub_7206h
	xor a
	jr l7345h
l72dch:
	ld hl,0ca04h
	dec (hl)
	ret nz
	call 045fdh
	ld bc,00007h
	call WRTVDP
	call 045f6h
	call sub_7312h
	call 04266h
	call 045d7h
	call 04609h
	ld a,(0ca2ah)
	and a
	ld hl,00001h
	jr z,l7305h
	ld hl,00080h
l7305h:
	ld (0ca2ch),hl
	ld hl,0ca2ah
	ld a,(hl)
	xor 001h
	ld (hl),a
	jp l73a3h
sub_7312h:
	ld a,(0ca2ah)
	and a
	jp nz,l6e48h
	call sub_6fc9h
	jp l6ce3h
	ld a,b
	and a
	jr nz,l734dh
	ld a,(0ca2ch)
	cp 080h
	call c,sub_67cdh
	call 04179h
	call 08000h
	call 040f0h
	ld a,(0ca2ch)
	cp 080h
	call c,04f97h
	ld a,(0ca2ch)
	and a
	ret nz
	call 08427h
	xor a
l7345h:
	ld (0ca04h),a
l7348h:
	ld hl,0ca01h
	inc (hl)
	ret
l734dh:
	call 04179h
	call 0a196h
	call 040f0h
	ld a,(0cafah)
	or a
	ret nz
	jp l73a4h
	ld a,b
	and a
	jr nz,l7372h
	ld hl,0ca04h
	dec (hl)
	ret nz
	xor a
	ld (0cafbh),a
	inc a
	ld (0cafah),a
	jp l7348h
l7372h:
	call 04179h
	call 0a299h
	call 040f0h
	ld a,(0cafah)
	or a
	ret nz
l7380h:
	xor a
	ld (0ca00h),a
	jr l73abh
	ld a,b
	and a
	jr nz,l738eh
	ld a,050h
	jr l7345h
l738eh:
	ld hl,0ca04h
	dec (hl)
	ret nz
	call sub_6056h
	jr l73a3h
	call 045b3h
	call 09e2bh
	ld hl,0ca40h
	ld (hl),001h
l73a3h:
	xor a
l73a4h:
	ld (0ca04h),a
	ld hl,0ca00h
	inc (hl)
l73abh:
	xor a
l73ach:
	ld (0ca01h),a
	ret
sub_73b0h:
	ld a,(0ca4ah)
	cp 012h
	jr nz,l73bdh
	ld a,(0ca4bh)
	cp 002h
	ret z
l73bdh:
	ld hl,0d8bah
	ld a,(hl)
	and a
	jr nz,l73c8h
	call sub_7ce6h
	jp (hl)
l73c8h:
	ld a,001h
	ld (0d8aah),a
sub_73cdh:
	xor a
	ld (hl),a
	jp l6ca6h
	ld hl,0c694h
	ld a,(hl)
	and a
	jr z,l73e4h
	ld (hl),000h
	push bc
	ld a,(0ca77h)
	and a
	call z,sub_73b0h
	pop bc
l73e4h:
	ld a,b
	cp 00bh
	jr z,l73f2h
	sub 005h
	cp 002h
	push bc
	call nc,089d9h
	pop bc
l73f2h:
	ld hl,0d4f0h
	ld a,(hl)
	and a
	push bc
	call nz,sub_73cdh
	pop bc
	ld a,b
	call 0424dh

jt_7400_start:
	defw 0741ah
	defw 074edh
	defw 074f7h
	defw 07505h
	defw 0751eh
	defw 07538h
	defw 07549h
	defw 07566h
	defw 07586h
	defw 075d6h
	defw 075f6h
	defw 0761bh
	defw 07636h
jt_7400_end:
	call sub_7789h
	ld a,(0ca41h)
	and a
	jp nz,l7348h
	ld a,(0ca97h)
	or a
	ret nz
	ld a,(0ca28h)
	and a
	ld a,009h
	jp nz,l73ach
	ld a,(0cb3ch)
	and a
	ret nz
	ld a,(0ca09h)
	rra
	rra
	ld b,002h
	jr c,l7490h
	rra
	ld b,003h
	jr c,l7490h
	rra
	jr c,l74a1h
	rra
	jp c,l74cah
	ld a,(0d434h)
	and a
	ld a,007h
	jp nz,l73ach
	ld a,(0cae7h)
	and a
	ld a,00ah
	jp nz,l73ach
	ld a,(0cb00h)
	cp 014h
	ld a,00bh
	jp z,l73ach
	cp 01bh
	jp nc,l73ach
	ld a,(0d7bbh)
	or a
	jr nz,l74b6h
	ld a,(0caafh)
	or a
	jr z,l7485h
	xor a
	ld (0ca42h),a
	ld a,007h
	ld (0ca00h),a
	jp l73abh
l7485h:
	ld a,(0ca40h)
	or a
	ret nz
	call sub_6de9h
	jp l73a3h
l7490h:
	call 08754h
	ret nc
	ld a,(0ca58h)
	or a
	ret nz
	xor a
	ld (0d701h),a
	ld a,b
	jp l73ach
l74a1h:
	ld a,(0d8a4h)
	or a
	ret nz
	call 08754h
	ret nc
	ld a,(0e1e8h)
	or a
	jr z,l74b6h
	ld a,(0e1e9h)
	or a
	jr z,l7485h
l74b6h:
	ld a,(0ca01h)
	cp 004h
	ret z
	call 041c5h
	call 0b68eh
	call 040f0h
	ld a,004h
	jp l73ach
l74cah:
	call 08754h
	ret nc
	ld a,(0ca1ch)
	and a
	ret nz
	ld a,(0ca77h)
	and a
	jr z,l74e5h
	ld a,(0d8c2h)
	cp 005h
	jr nz,l74e5h
	ld a,(0d88ah)
	inc a
	ret z
l74e5h:
	call 05d6eh
	ld a,008h
	jp l73ach
	call 08096h
	xor a
	ld (0ca41h),a
	jp l73abh
	call 092f8h
	call l7485h
	ld a,(0d706h)
	or a
	ret z
	jp l73abh
	call 09301h
	call l7485h
	ld a,(0d706h)
	or a
	ret z
	ld a,(0cb21h)
	cp 002h
	jp nz,l73abh
	ld a,00ch
	ld (0ca01h),a
	ret
	call 041c5h
	call 0b76dh
	call 040f0h
	ld a,(0d7b4h)
	or a
	ret z
	ld a,(0e040h)
	or a
	jp z,l73abh
	ld a,005h
	jp l73ach
	call 041c5h
	call 0a5a9h
	call 040f0h
	ld a,(0e040h)
	or a
	ret nz
	jp l73abh
	call sub_67cdh
	call 041bdh
	call 0bc53h
	call 040f0h
	call 05dc3h
	call sub_67f5h
	call 040f0h
	ld a,(0e1f0h)
	or a
	ret nz
	jp l73abh
	call sub_67cdh
	call 05dcbh
	call 04650h
	call 041bdh
	call 0ab7dh
	call 040f0h
	call 05dabh
	call sub_67f5h
	ld a,(0d434h)
	and a
	ret nz
	jp l73abh
	call 05d7ch
	ld a,(0c3a2h)
	and a
	jp z,l73abh
	inc a
	ret nz
	call l73abh
l7595h:
	call sub_6074h
	call sub_605fh
	call 0a1bbh
	call 041efh
	call 0b06bh
	call 040f0h
	call sub_6f78h
	call 09e94h
	call sub_6488h
	call 04279h
	call 041efh
	call 0afe1h
	call 040f0h
	call 059bbh
	ld a,001h
	ld (0ca18h),a
	call 041a0h
	call 0b3c9h
	call 041efh
	call 0b06bh
	call 0b03ah
	jp 040f0h
	call sub_67cdh
	call 05dcbh
	call 04650h
	call 04142h
	call 09cd5h
	call 040f0h
	call 05dabh
	call sub_67f5h
	ld a,(0ca28h)
	and a
	ret nz
	jp l73abh
	call sub_67cdh
	call 05dcbh
	call 04650h
	ld a,(0ca03h)
	and 003h
	jp nz,sub_67f5h
	call 041f7h
	call 0a354h
	call 040f0h
	call sub_67f5h
	ld a,(0cae7h)
	and a
	ret nz
	jp l73abh
	call sub_67cdh
	call 05dcbh
	call 04650h
	call 0b593h
	call 0a1deh
	call 0b4e0h
	call 05dc3h
	call sub_67f5h
	jp l7485h
	call sub_7fa7h
	ld a,(0ca09h)
	rra
	rra
	rra
	ld b,003h
	ret nc
	call l7490h
	ld hl,0cb62h
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	ld a,(0cadeh)
	or a
	jp nz,l6a9bh
	ret
	ld a,b
	call 0424dh

jt_7659_start:
	defw 07661h
	defw 0768fh
	defw 076a5h
	defw 076e0h
jt_7659_end:
	call 045f1h
	call sub_6bc8h
	xor a
	ld (0ca1ch),a
	ld (0ca29h),a
	call 0542bh
	call 08502h
	ld bc,00f07h
	call WRTVDP
	call 045beh
	ld a,(0d8a4h)
	and a
	call nz,sub_6074h
	call sub_7714h
	call 04606h
	ld a,0c0h
	jp l7345h
	ld a,(0ca03h)
	rra
	ret c
	ld hl,0ca04h
	dec (hl)
	ret nz
	ld hl,0a004h
	call 04918h
	call sub_770bh
	jp l7348h
	call 041a0h
	call 0ae62h
	call 040f0h
	ret nc
	ld a,(0ca29h)
	and a
	jr z,l76cfh
	dec a
	jr z,l76dah
	call 045f1h
	call sub_6a0dh
	xor a
	ld (0ca42h),a
	call 04879h
	ld hl,0ca02h
	ld a,(hl)
	and 0bfh
	ld (hl),a
	jp l7380h
l76cfh:
	call 05d66h
	call 05d85h
	call 05d8dh
	jr l76ebh
l76dah:
	call 05d6eh
	jp l7348h
	call 05d7ch
	ld a,(0c3a2h)
	and a
	jr z,l76f4h
	inc a
	ret nz
l76ebh:
	ld hl,00005h
	ld (0ca00h),hl
	jp l7595h
l76f4h:
	ld a,002h
	ld (0ca01h),a
	call 045f1h
	call sub_6de9h
	call sub_7714h
	ld hl,0a004h
	call 04918h
	call 04606h
sub_770bh:
	call 041a0h
	call 0ae89h
	jp 040f0h
sub_7714h:
	ld a,(0ca42h)
	call 04452h
	call 041a0h
	call 0a5d6h
	call 040f0h
	jp l722ch
	call 04179h
	call sub_67cdh
	call 09555h
	call 04f97h
	call 040f0h
	ld a,(0caafh)
	or a
	ret nz
	call sub_6a0dh
	ld hl,0ca02h
	ld a,(hl)
	and 0bfh
	ld (hl),a
	jp l7380h
l7747h:
	call 041a0h
	call 0b0c8h
	ld hl,0ca16h
	call 0b0c1h
	call 040f0h
	or a
	ret z
	ld hl,0ca04h
	ld (hl),000h
	ld hl,0ca00h
	ld b,(hl)
	dec b
	dec b
	jr nz,l7772h
	and 030h
	ret z
	ld a,040h
	ld (0ca02h),a
	ld (hl),003h
	inc hl
	ld (hl),b
	ret
l7772h:
	ld (hl),002h
	inc hl
	ld (hl),000h
	call sub_6a0dh
	call sub_7206h
	call 08427h
	call 04179h
	call 0a187h
	jp 040f0h
sub_7789h:
	call sub_67cdh
	call 05dcbh
	call 04650h
	call 0b593h
	call 04650h
	ld hl,0cac0h
	ld a,(0ca97h)
	or a
	jr nz,l77b6h
	ld a,(0cb3ch)
	or a
	jr nz,l77b6h
	ld a,(0ca09h)
	rra
	jr nc,l77b6h
	ld a,(hl)
	xor 001h
	ld (hl),a
	push hl
	call 0bfb0h
	pop hl
l77b6h:
	ld a,(hl)
	or a
	jp nz,l7905h
	ld a,(0ca4ah)
	cp 012h
	jr nz,l77cah
	ld a,(0ca4bh)
	cp 00ch
	jp c,l7908h
l77cah:
	ld hl,0d431h
	ld a,(hl)
	and a
	jr z,l77deh
	dec (hl)
	jr nz,l77deh
	ld a,(0ca4ah)
	dec a
	jr nz,l77deh
	xor a
	ld (0d430h),a
l77deh:
	ld a,(0caa8h)
	or a
	jr z,l77eah
	call 0bf14h
	jp l7902h
l77eah:
	call 05f5fh
	call 041b0h
	call 0ab44h
	call 041a0h
	call 0a4e8h
	call 04142h
	call 0aa43h
	call 089c3h
	call 041f4h
	call 0a316h
	call 040f0h
	call 0a1deh
	xor a
	ld (0d4f1h),a
	call 0af18h
	call 0b2bch
	call 0b404h
	call 041efh
	call 0b558h
	call 0ba62h
	call 041b5h
	call 0a842h
	call 04142h
	call 092c0h
	call 0952ch
	call 09372h
	call 05f12h
	ld a,(0cb21h)
	cp 002h
	call nz,08000h
	call 0827bh
	call 09982h
	call 040f0h
	call 08bf1h
	call 041b0h
	call 0ac38h
	call 041a0h
	call 0a000h
	call 040f0h
	call 05f57h
	call 041d5h
	call 0a6e1h
	call 0bcd1h
	call 040f0h
	call 0b329h
	call 0b4e0h
	call 05dabh
	call 04142h
	call 09a80h
	call 040f0h
	call 0bc4bh
	ld a,(0caa8h)
	or a
	jp nz,l7902h
	call 08adfh
	call 08acfh
	call 041d5h
	call 0bb1eh
	call 0bc0ch
	call 040f0h
	ld a,(0cb21h)
	cp 002h
	jr z,l78f7h
	call 08affh
	call 0bb4ch
	call 041efh
	call 0b761h
	call 041cdh
	call 0a170h
	call 0a067h
	call 0a143h
	call 0a4f1h
	call 0a1d2h
	call 0a24dh
	call 041d2h
	call 0b8c2h
	call 0bb49h
	call 040f0h
	call 08ba8h
	call 0b132h
	call 08b0fh
	call 08b17h
	call 08b58h
	call 041a0h
	call 0a428h
	call 0ace2h
	call 041d5h
	ld a,(0ca01h)
	or a
	jr nz,l78f4h
	call 0aec9h
	call 0a61eh
l78f4h:
	call 040f0h
l78f7h:
	call 089aah
	ld a,(0cb21h)
	cp 002h
	call nz,0b5b5h
l7902h:
	call 05dc3h
l7905h:
	jp sub_67f5h
l7908h:
	ld a,(0caa8h)
	or a
	jr z,l7914h
	call 0bf14h
	jp l797eh
l7914h:
	call 05f5fh
	call 04142h
	call 089c3h
	call 041f4h
	call 0a316h
	call 040f0h
	call 0a1deh
	xor a
	ld (0d4f1h),a
	call 0af18h
	call 0b2bch
	call 04142h
	call 09a80h
	call 041efh
	call 0aa5eh
	call 041d2h
	call 0a6e1h
	call 040f0h
	call 0b329h
	ld a,(0ca41h)
	or a
	jr nz,l7972h
	call 041b0h
	call 0ad57h
	call 0ae57h
	call 0b037h
	call 0af64h
	call 0af39h
	call 0b309h
	call 0aff7h
	call 0b338h
	call 0be40h
	call 040f0h
l7972h:
	call 0bc4bh
	call 0b132h
	call 05f57h
	call 089aah
l797eh:
	call 05dc3h
	call 08998h
	jp sub_67f5h
	ld b,a
	ld a,(0c383h)
	push af
	ld a,b
	call 040f0h
	call 08656h
	call 04142h
	pop af
	push af
	jp 041a3h
	call 04142h
	call 096bah
	jr l79b1h
	call 04142h
	call 0924ch
	jr l79b1h
	call 04142h
	call 09ceeh
l79b1h:
	jp 040f0h
	call 04179h
	call 0b43dh
	jr l79b1h
	call 04142h
	call 09949h
	jr l79b1h
	xor a
	jr l79c9h
sub_79c7h:
	ld a,001h
l79c9h:
	call 040f0h
	call sub_7a27h
	jr l79f7h
	call 041bah
	call 086c3h
	jr l79f7h
sub_79d9h:
	call 040f0h
	call 0b67dh
	jr l79f7h
sub_79e1h:
	call 040f0h
	call 0b6c8h
	jr l79f7h
	call 040f0h
	call 0b11fh
	jr l79f7h
	call 040f0h
	call 0b132h
l79f7h:
	jp 04142h
	call 040f0h
	call 0b19ah
	jr l79f7h
	call 040f0h
	call 0b68eh
	jr l79f7h
	call 040f0h
	call 0b1a3h
	jr l79f7h
	call sub_7c77h
	jr l79f7h
	call 040f0h
	call 0b1bah
	jr l79f7h
	call 040f0h
	call 08475h
	jr l79f7h
sub_7a27h:
	ld (0d8a8h),a
	jp 0b63eh
	call sub_79c7h
	jp 041bdh
	call sub_79d9h
	jr l7a3bh
	call sub_79e1h
l7a3bh:
	jp 041cdh
	call sub_79c7h
	jr l7a3bh
	call sub_7c77h
	jr l7a4bh
	call sub_7c85h
l7a4bh:
	jp 041f7h
	call 040f0h
	call 08658h
	call 0413fh
	jr l7a4bh
	call sub_79c7h
	jp 041efh
	call 040f0h
	call 08475h
	jp 041b5h
	call 040f0h
	call 0a8d8h
	jr l7a98h
	call 040f0h
	call 0b108h
	jr l7a98h
	call 040f0h
	call 09319h
	jr l7a98h
	call 040f0h
	call 09db1h
	jr l7a98h
	call sub_7ce6h
	jr l7a98h
	call 040f0h
	call 0bb38h
	jr l7a98h
	call 059a7h
l7a98h:
	jp 0413fh
	call sub_6e18h
	jr l7a98h
	call 040f0h
	call 0b814h
	jr l7a98h
	call 040f0h
	call 0b8ach
	jr l7a98h
	call 040f0h
	call 0b866h
	jr l7a98h
	call 040f0h
	call 08507h
	jr l7a98h
	call 040f0h
	call 0905eh
	jr l7a98h
	call 04142h
	call 09ca1h
	jr l7af6h
	call 04142h
	call 0924ch
	jr l7af6h
	call 04142h
	call 09949h
	jr l7af6h
	call 04142h
	call 082fdh
	jr l7af6h
	call 04142h
	call 0834ch
	jr l7af6h
	call 04142h
	call 08326h
l7af6h:
	jp 041adh
	call 04142h
	call 08ebeh
	jr l7af6h
	call 04142h
	call 08c4ah
	jr l7af6h
	call 0413fh
	call 041efh
	call 0ab01h
	jr l7af6h
	call 04176h
	call 09371h
	jr l7b2ah
	call 04176h
	call 09387h
	jr l7b2ah
	call 04176h
	call 093f7h
l7b2ah:
	jp 041d2h
	call 04176h
	call 0941ah
	jr l7b2ah
	call 04142h
	call 041bdh
	call 081c5h
	jr l7b2ah
	call 04142h
	call 08957h
	jr l7b6bh
	call sub_6e18h
	jr l7b6bh
	call 040f0h
	call 0b814h
	jr l7b6bh
	call 040f0h
	call 0b8ach
	jr l7b6bh
	call 040f0h
	call 0b866h
	jr l7b6bh
	call 041bdh
	call 0a187h
l7b6bh:
	jp 04176h
	call 041bdh
	call 0a13bh
	jr l7b6bh
	call sub_7b98h
	call 040f0h
	jp 041efh
	call 04142h
	call 092ebh
	jr l7b8ah
	call sub_7b98h
l7b8ah:
	jp 041c2h
	call 04142h
	call 041f7h
	call 0bdb8h
	jr l7b8ah
sub_7b98h:
	call sub_6a31h
	call 04142h
	jp 09955h
	call 0413fh
	call 0924ch
	jp 041f4h
	ld hl,0d400h
	ld bc,00015h
	call 04236h
	ld hl,0ce2eh
	ld b,018h
l7bb8h:
	push hl
	push bc
	ld bc,00011h
	call 04236h
	pop bc
	pop hl
	ld a,040h
	call 0423eh
	djnz l7bb8h
	ld a,(0ca4ah)
	cp 010h
	ld b,00ah
	jr nc,l7bd8h
	cp 00ch
	jr z,l7bd8h
	ld b,01eh
l7bd8h:
	ld a,b
	ld (0d417h),a
	ld (0d420h),a
	ld hl,0d460h
	ld bc,0005fh
	call 04236h
	ld hl,0d4c0h
	ld bc,0001fh
	jp 04236h
	ld bc,(0ca50h)
	call sub_7bfch
	ld (0ca4bh),a
	ret
sub_7bfch:
	ld de,0d900h
	ld a,c
	ld l,a
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld a,b
	call 0423eh
	add hl,de
	ld a,(hl)
	ret
	ld hl,0dd00h
	ld de,0e2c0h
sub_7c14h:
	ld bc,00240h
	ldir
	ret
	call sub_7c20h
	jp 041b5h
sub_7c20h:
	push ix
	ld de,0dd00h
	ld hl,0e2c0h
	call sub_7c14h
	call 05d4fh
	ld hl,0ca42h
	ld a,(hl)
	push af
	push hl
	xor 001h
	ld (hl),a
	call 04142h
	call 0bcf5h
	call 0418eh
	call 05fcah
	call 041f7h
	call 0a008h
	call 040f0h
	pop hl
	pop af
	ld (hl),a
	pop ix
	ret
	ld hl,0ca64h
	ld c,(hl)
	ld b,000h
	ld a,(0ca4ah)
	and a
	ld d,005h
	jr z,l7c66h
	cp 009h
	ld d,002h
	jr nz,l7c6fh
l7c66h:
	ld a,(0ca50h)
	cp d
	jr nz,l7c6fh
	inc b
	jr l7c6fh
l7c6fh:
	ld a,b
	ld (hl),a
	xor c
	ret z
	ld a,c
	and a
	jr z,l7ca7h
sub_7c77h:
	ld a,(0caf6h)
	and a
	jr nz,l7c82h
	ld a,(0c697h)
	and a
	ret nz
l7c82h:
	call sub_7ce6h
sub_7c85h:
	ld de,(0ca19h)
	call DCOMPR
	jr z,l7c9fh
	ld (0ca20h),hl
	ld (0ca19h),hl
	ld hl,0ca18h
	ld a,(hl)
	and a
	ret nz
	ld (hl),078h
	jp l6be4h
l7c9fh:
	call sub_6be0h
	xor a
	ld (0ca18h),a
	ret
l7ca7h:
	call sub_7cbbh
	ld hl,l6a11h
	jr sub_7c85h
	call sub_7cbbh
	jp 041b0h
	call sub_7cbbh
	jp 041c5h
sub_7cbbh:
	ld hl,0ca5fh
	ld a,(hl)
	and a
	ret z
	ld (hl),000h
	call 04142h
	call 09431h
	call 094dah
	call 040f0h
	call 05f98h
	call 0439dh
	ld a,(0cb00h)
	sub 011h
	cp 002h
	jp nc,0438ah
	jp 0437eh
l7ce2h:
	ld hl,l6b8dh
	ret
sub_7ce6h:
	call 041a0h
	call sub_7cefh
	jp 040f0h
sub_7cefh:
	ld a,(0d433h)
	and a
	jr nz,l7cfbh
	ld a,(0d430h)
	dec a
	jr z,l7ce2h
l7cfbh:
	ld a,(0ca5fh)
	and a
	jr nz,l7d19h
	ld a,(0d4e2h)
	ld hl,l6b91h
	and a
	ret nz
	ld a,(0d4e3h)
	ld hl,l6b85h
	and a
	ret nz
	ld a,(0d4e4h)
	ld hl,l6b8dh
	and a
	ret nz
l7d19h:
	ld a,(0ca22h)
	ld hl,0b40ch
	call 043f6h
l7d22h:
	ld a,(hl)
	inc a
	jr z,l7d39h
	inc a
	jr z,l7d32h
	ld a,(0ca4ah)
	cp (hl)
	jr z,l7d46h
	inc hl
	jr l7d22h
l7d32h:
	call sub_7d3fh
	inc hl
	inc hl
	jr l7d22h
l7d39h:
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ret
sub_7d3fh:
	ld a,(hl)
	inc hl
	cp 0feh
	ret z
	jr sub_7d3fh
l7d46h:
	call sub_7d3fh
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld a,(0ca22h)
	cp 003h
	ret nz
	ld a,(0ca4ah)
	cp 009h
	ret nz
	ld a,(0d690h)
	ld b,a
	ld a,(0d67ch)
	or b
	ret nz
	ld hl,l6b91h
	ret
	ld hl,l7d95h
	ld b,004h
l7d6bh:
	push de
	push bc
	ld b,003h
l7d6fh:
	push bc
	push hl
	push de
	ld a,(hl)
	ld l,078h
	ld h,a
	inc a
	jr nz,l7d7ch
	ld hl,00060h
l7d7ch:
	ld bc,00808h
	call 0473bh
	pop de
	pop hl
	pop bc
	inc hl
	ld a,d
	add a,008h
	ld d,a
	djnz l7d6fh
	pop bc
	pop de
	ld a,e
	add a,008h
	ld e,a
	djnz l7d6bh
	ret
l7d95h:
	ex af,af'
	ex af,af'
	jr nz,$+1
	rst 38h
	jr z,l7d9ch
l7d9ch:
	nop
	jr l7dafh
	djnz l7dd1h
	ld b,(ix+00bh)
	ld c,(ix+00ah)
	jr l7db5h
	ld b,a
	ld a,(0d433h)
	and a
	ld a,b
l7dafh:
	ret nz
	ld bc,(0ca50h)
	dec a
l7db5h:
	call 0424dh

jt_7db8_start:
	defw 07dc0h
	defw 07dc3h
	defw 07dc6h
	defw 07dc9h
jt_7db8_end:
	inc c
	jr l7dcah
	dec c
	jr l7dcah
	dec b
	jr l7dcah
	inc b
l7dcah:
	ld l,c
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
l7dd1h:
	ld a,b
	call 0423eh
	ld de,0d900h
	add hl,de
	ld a,(hl)
	inc a
	ret
	call sub_7de2h
	jp 041c2h
sub_7de2h:
	call sub_7e0dh
	call 041adh
	call 0a4ebh
	call 041d2h
	call 0a20dh
	jp 040f0h
	ld a,(0ca42h)
	push af
	xor 001h
	ld (0ca42h),a
	call sub_7e0dh
	call 041d2h
	call 0a20dh
	pop af
	ld (0ca42h),a
	jp 040f0h
sub_7e0dh:
	call 08ba0h
	call sub_7e22h
	call sub_7e7eh
	call sub_7e3ch
	call 041a0h
	call 0aac8h
	jp 0ab21h
sub_7e22h:
	call sub_7e29h
	ret nz
	jp 08535h
sub_7e29h:
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld a,(0ca4bh)
	cp 004h
	ret nz
	ld a,(0d7dah)
	cpl
	bit 0,a
	ret
sub_7e3ch:
	ld a,(0ca65h)
	or a
	ret nz
	call 0418eh
	call sub_7e4ah
	jp 040f0h
sub_7e4ah:
	ld bc,(0ca50h)
	call sub_7bfch
	ld c,a
	ld hl,0a7cdh
l7e55h:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(0ca4ah)
	cp (hl)
	jr nz,l7e6eh
	inc hl
	ld a,c
	cp (hl)
	jr nz,l7e6eh
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	push bc
	call sub_7e75h
	pop bc
l7e6eh:
	pop hl
	ld de,00004h
	add hl,de
	jr l7e55h
sub_7e75h:
	ld bc,00203h
	ld hl,0a7c7h
	jp 050c4h
sub_7e7eh:
	ld hl,0bd9bh
	ld a,(0ca76h)
	cp 038h
	jr z,l7e98h
	ld hl,0bd7dh
	ld a,(0ca4ah)
	cp 012h
	jr z,l7e98h
	ld hl,0bd8eh
	cp 013h
	ret nz
l7e98h:
	call 041a0h
l7e9bh:
	ld a,(hl)
	cp 0ffh
	jp z,040f0h
	push hl
	call sub_7each
	pop hl
	ld de,00004h
	add hl,de
	jr l7e9bh
sub_7each:
	ld a,(0ca4bh)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	and 00fh
	add a,070h
	push hl
	call 040f0h
	call 0b0feh
	call 041a0h
	pop hl
	ret z
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,0bd1bh
	call 043f6h
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	jp 05094h
	call sub_7ee5h
	ld a,(0ca8fh)
	or a
	ret z
	jr l7ef6h
sub_7ee5h:
	ld a,(0cb03h)
	ld e,a
	ld a,(0cb05h)
	ld d,a
	ret
	call sub_7ee5h
	ld a,(0cb0eh)
	or a
	ret z
l7ef6h:
	call 0418eh
	call sub_7effh
	jp 040f0h
sub_7effh:
	dec a
	add a,a
	ld c,a
	add a,a
	add a,c
	ld c,a
	ld a,b
	ld hl,0a30ah
	call 043f6h
	ld a,c
	call 0423eh
	ld b,003h
l7f12h:
	push bc
	ld a,e
	add a,(hl)
	ld b,a
	inc hl
	push hl
	ld a,d
	add a,(hl)
	ld h,a
	ld l,b
	push de
	call sub_7f3dh
	pop de
	pop hl
	inc hl
	pop bc
	ret c
	push hl
	push bc
	ld hl,0caedh
	ld c,a
	ld a,b
	dec a
	call 0423eh
	ld (hl),c
	pop bc
	pop hl
	djnz l7f12h
	and a
	ret
	push hl
	call sub_7f3dh
	pop hl
	ret
sub_7f3dh:
	call sub_7f4fh
	call 04411h
	ld a,(hl)
	ld hl,0ca4eh
	cp 081h
	jr c,l7f4ch
	inc hl
l7f4ch:
	cp (hl)
l7f4dh:
	ccf
	ret
sub_7f4fh:
	ld a,h
	cp 0c0h
	call nc,sub_7f61h
	ld a,l
	cp 0c0h
	ret c
	cp 0e0h
	ld l,0b8h
	ret c
	ld l,000h
	ret
sub_7f61h:
	cp 0e0h
	ld h,0b8h
	ret c
	ld h,000h
	ret
	call sub_7f4fh
	call 04411h
	ld a,(hl)
	ret
	ld a,h
	cp 0c0h
	jr nc,l7f4dh
	ld a,l
	cp 0c0h
	jr nc,l7f4dh
	call 04411h
	ld a,(hl)
	or a
	jr z,l7f4dh
	cp 080h
	jr z,l7f4dh
	and a
	ret
	call sub_7f9ch
	ret nc
	ld b,003h
l7f8eh:
	push bc
	ld a,l
	add a,008h
	ld l,a
	call sub_7f9ch
	pop bc
	ret nc
	djnz l7f8eh
	scf
	ret
sub_7f9ch:
	ld a,l
	cp 0c0h
	ccf
	ret c
	push hl
	call sub_7f3dh
	pop hl
	ret
sub_7fa7h:
	call sub_67cdh
	call 05dcbh
	call 04650h
	call 0b593h
	call 04650h
	call 0a1deh
	call 04142h
	call 089c3h
	call 040f0h
	call 08bf1h
	call 041d5h
	call 0a6e1h
	call 0bcd1h
	call 0a577h
	call 0a427h
	call 040f0h
	call 05dabh
	call 05dc3h
	ld a,(0caa0h)
	or a
	jr nz,l7fedh
	ld a,(0ca76h)
	cp 026h
	jr nz,l7fedh
	call 0b5b5h
l7fedh:
	jp sub_67f5h
	call 041d5h
	call 08001h
	jp 040f0h
	call 041d5h
	call 08028h
	defb 018h

; --- bank 2 @ 8000h ---

	push af
	ld ix,0cb80h
	ld a,(0cb20h)
	dec a
	call 0424dh

jt_800c_start:
	defw 0a97dh
	defw 0a9c2h
	defw 0ac58h
	defw 0803ch
	defw 0b004h
	defw 0aa80h
	defw 0b380h
	defw 0b574h
	defw 0adc0h
	defw 0ac8bh
	defw 0aadah
	defw 0b211h
	defw 0803ch
	defw 0803ch
	defw 0cd3dh
	defw 0424dh
	defw 0a9bfh
	defw 0aa60h
	defw 0ad09h
	defw 0803ch
	defw 0b056h
	defw 0aab6h
	defw 0ad09h
	defw 0ab37h
jt_800c_end:
	ret
	call 041a0h
	call 0b066h
	jr l804bh
	call 041a0h
	call 0b0adh
l804bh:
	jp 040f0h
sub_804eh:
	call 04206h
	ld hl,0d900h
	ld bc,000ffh
	ld a,0ffh
	call 04237h
	ld a,(0ca76h)
	ld c,a
	and a
	ld hl,0b8a5h
	ld a,(0ca4ah)
	jr z,l806eh
	ld hl,0ba18h
	ld a,c
	dec a
l806eh:
	call 043f6h
	ex de,hl
	ld c,000h
l8074h:
	ld a,(de)
	inc a
	jr z,l8084h
	ld a,(de)
	ld hl,0d900h
	call 0423eh
	ld (hl),c
	inc c
	inc de
	jr l8074h
l8084h:
	inc de
	ld a,(de)
	inc a
	jp z,040f0h
	ld a,(de)
	ld hl,0d900h
	call 0423eh
	inc de
	ld a,(de)
	ld (hl),a
	jr l8084h
	call 07baah
	xor a
	ld (0d42eh),a
	ld (0d44fh),a
	ld (0d456h),a
	ld (0d451h),a
	dec a
	ld (0d44ah),a
	ld de,0ca50h
	ld a,(0ca41h)
	dec a
	call 0424dh

jt_80b4_start:
	defw 080bch
	defw 0811eh
	defw 08169h
	defw 08171h
jt_80b4_end:
	ld a,(0ca4bh)
	ld c,a
	ld a,(0ca4ah)
	ld b,a
	cp 007h
	jr z,l80d9h
	cp 00fh
	jr z,l80edh
	cp 00dh
	jr nz,l80f8h
	ld a,(0ca50h)
	cp 004h
	jr nz,l80f8h
	jr l8109h
l80d9h:
	ld a,(0ca22h)
	dec a
	jr nz,l80f8h
	ld a,(0d430h)
	cp 002h
	jr nz,l80f8h
	ld a,c
	cp 00ah
	jr z,l8109h
	jr l80f8h
l80edh:
	ld a,(0ca22h)
	cp 004h
	jr nc,l80f8h
	ld a,c
	and a
	jr z,l8109h
l80f8h:
	ld a,(0d430h)
	cp 002h
	jr nz,l8117h
	ld a,b
	cp 007h
	jr nz,l8117h
	ld a,c
	cp 00ch
	jr nz,l8117h
l8109h:
	ld a,001h
	ld (0d4e3h),a
	push de
	ld a,(0ca5fh)
	and a
	call z,07c77h
	pop de
l8117h:
	ex de,hl
	inc (hl)
	call sub_8181h
	jr l8177h
	ld a,(0ca4bh)
	ld b,a
	ld a,(0ca4ah)
	cp 00fh
	jr z,l815ch
	cp 00dh
	jr z,l8153h
	cp 007h
	jr nz,l814fh
	ld a,(0ca22h)
	dec a
	jr nz,l814fh
	ld a,b
	cp 00ch
	jr nz,l814fh
l813ch:
	xor a
	ld (0d4e3h),a
	ld a,(0d433h)
	and a
	jr nz,l814fh
	push de
	ld a,(0ca5fh)
	and a
	call z,07c77h
	pop de
l814fh:
	ex de,hl
	dec (hl)
	jr l8177h
l8153h:
	ld a,(0ca50h)
	cp 005h
	jr z,l813ch
	jr l814fh
l815ch:
	ld a,(0ca22h)
	cp 004h
	jr nc,l814fh
	ld a,b
	and a
	jr z,l813ch
	jr l814fh
	ex de,hl
	inc hl
	dec (hl)
	call sub_81a7h
	jr l8177h
	ex de,hl
	inc hl
	inc (hl)
	call sub_81d4h
l8177h:
	ld a,(0ca76h)
	and a
	jp nz,055cfh
	jp 052cfh
sub_8181h:
	ld a,(0ca4ah)
	and a
	ret nz
	ld a,(0ca50h)
	ld c,a
	sub 003h
	cp 002h
	ret nc
	ld a,c
	cp 003h
	ld b,001h
	jr z,l8197h
	inc b
l8197h:
	ld hl,0caadh
	ld a,(hl)
	cp b
	ret nc
	inc (hl)
	ld a,(hl)
	dec a
	ret nz
	ld hl,0d7d0h
	set 3,(hl)
	ret
sub_81a7h:
	ld a,(0ca4ah)
	ld b,a
	sub 00dh
	cp 004h
	ret nc
	ld a,(0ca4bh)
	ld c,a
	ld a,b
	cp 010h
	jr nz,l81cfh
	ld hl,0ca43h
	ld a,(hl)
	and a
	jr z,l81cfh
	ld a,c
	cp 003h
	jr nz,l81cfh
	dec (hl)
l81c6h:
	ld hl,0cc80h
	ld bc,0007fh
	jp 04236h
l81cfh:
	ld hl,l8212h
	jr l81f9h
sub_81d4h:
	ld a,(0ca4ah)
	ld b,a
	sub 00ch
	cp 005h
	ret nc
	ld a,(0ca4bh)
	ld c,a
	ld a,b
	cp 010h
	jr nz,l81f6h
	ld hl,0ca43h
	ld a,(hl)
	cp 008h
	jr z,l81f6h
	ld a,c
	cp 002h
	jr nz,l81f6h
	inc (hl)
	jr l81c6h
l81f6h:
	ld hl,l8216h
l81f9h:
	ld a,(hl)
	inc a
	ret z
	ld a,(hl)
	inc hl
	cp b
	jr nz,l820eh
	ld a,(hl)
	inc hl
	cp c
	jr nz,l820fh
	ld a,(hl)
	push af
	call 07bf1h
	pop af
	ld (hl),a
	ret
l820eh:
	inc hl
l820fh:
	inc hl
	jr l81f9h
l8212h:
	djnz l8217h
	adc a,h
	rst 38h
l8216h:
	inc c
l8217h:
	ld (bc),a
	sub b
	ld c,002h
	adc a,a
	djnz l8220h
	adc a,l
	rst 38h
l8220h:
	ld b,a
	cp 011h
	jr nc,l8228h
	ld b,012h
	ret
l8228h:
	cp 0c0h
	ret c
	ld b,0bfh
	ret
	ld b,a
	cp 009h
	jr nc,l8236h
	ld b,009h
	ret
l8236h:
	cp 0b8h
	ret c
	ld b,0b7h
	ret
	call 0418eh
	ld a,(0ca4ah)
	ld hl,0a713h
	call 04248h
	ld (0ca75h),a
	call 040f0h
	ld a,(0ca76h)
	cp 002h
	ret nz
	ld a,05dh
	ret
	ld a,(0ca41h)
	dec a
	jr z,l8274h
	cp 002h
	ret nc
	ld hl,l827ah
	ld de,0ca50h
l8266h:
	ld a,(hl)
	ld b,a
	inc b
	ret z
	inc hl
	cp c
	jr z,l8271h
	inc hl
	jr l8266h
l8271h:
	ldi
	ret
l8274h:
	ld hl,0ca50h
	ld (hl),001h
	ret
l827ah:
	ld bc,00705h
	dec b
	add hl,bc
	add hl,bc
	rst 38h
sub_8281h:
	ld a,(0c383h)
	push af
	call 041a0h
	call 0ab91h
l828bh:
	pop af
	push af
	jp 041a3h
	ld a,(0c383h)
	push af
	call 041a0h
	call 0abbbh
	jr l828bh
	ld a,(0ca42h)
	jp 04452h
sub_82a2h:
	call 06ddah
	call sub_850ch
	call sub_82bah
	call 06dcfh
	call 0418eh
	call sub_831fh
	call 040f0h
	jp 0722ch
sub_82bah:
	call 0418eh
	ld hl,0a03ch
	ld de,03030h
	ld bc,00a0ch
	call 050c4h
	ld b,0ffh
	call sub_82f2h
	ld hl,0a0b4h
l82d1h:
	ld a,(hl)
	cp 0ffh
	jp z,040f0h
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	push af
	push hl
	ld l,c
	ld h,b
	ld bc,00808h
	call sub_82fbh
	pop hl
	pop bc
	call sub_82f2h
	jr l82d1h
sub_82f2h:
	push bc
l82f3h:
	push bc
	pop bc
	djnz l82f3h
	pop bc
	djnz sub_82f2h
	ret
sub_82fbh:
	ld a,l
	cp 050h
	jr nz,l8309h
	ld a,h
	cp 0e8h
	jr z,l8315h
	cp 0f0h
	jr z,l8315h
l8309h:
	ld a,(0ca42h)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp 047edh
l8315h:
	ld a,(0ca42h)
	rlca
	rlca
	or 003h
	jp 04767h
sub_831fh:
	ld hl,0a000h
	ld de,068a8h
	ld bc,00204h
	call 050c4h
	ld hl,0a008h
	ld de,l84a8h
	ld bc,00201h
	call 050c4h
	ld hl,0a00ah
	ld de,l90a8h
	ld bc,00205h
	call 050c4h
	ld hl,0a014h
	ld b,00ah
l8348h:
	push bc
	push hl
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld l,(hl)
	ld h,a
	ld bc,00808h
	ld a,(0ca42h)
	and 003h
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	call 047edh
	pop hl
	ld de,00004h
	add hl,de
	pop bc
	djnz l8348h
	ret
	call 0418eh
	ld de,0ca4ch
	call sub_838ah
	ld de,0ca4dh
	call sub_838ah
	call 040f0h
	ld a,(0ca76h)
	cp 002h
	ret nz
	ld a,001h
	ld (0ca4eh),a
	ret
sub_838ah:
	ld a,(0ca4ah)
	add a,a
	add a,a
	add a,a
	ld hl,0a727h
	call 0423eh
	ld a,(de)
	call 0423eh
	inc e
	inc e
	ld a,(hl)
	ld (de),a
	ret
	ld c,000h
	ld a,(0d430h)
	cp 002h
	jr nc,l83c1h
	ld a,(0ca4ah)
	cp 007h
	jr nz,l83c1h
	ld a,(0ca50h)
	dec a
	cp 003h
	jr nc,l83c1h
	ld a,(0ca51h)
	sub 005h
	cp 002h
	jr nc,l83c1h
	inc c
l83c1h:
	ld a,c
	ld (0caa9h),a
	ret
	ld b,000h
	ld a,(0ca4ah)
	cp 004h
	jr nz,l83d7h
	ld a,(0ca4bh)
	cp 009h
	jr nz,l83d7h
	inc b
l83d7h:
	ld a,b
	ld (0ca67h),a
	ret
	ld a,(0ca77h)
	and a
	ret nz
	ld a,(0ca4ah)
	dec a
	ld d,a
	cp 006h
	ret nc
	ld bc,(0ca50h)
	ld a,b
	cp 007h
	ret nz
	ld a,c
	cp 003h
	ret nz
	ld a,d
	ld hl,l8409h
	call 043f6h
	ld de,05888h
	ld a,l
	call 04a8ch
	ld d,060h
	ld a,h
	jp 04a8ch
l8409h:
	sub a
	sub l
	sbc a,b
	sub l
	sbc a,c
	sub l
	sbc a,d
	sub l
	sub (hl)
	sub a
	sub (hl)
	sbc a,b
	ld a,(0cb80h)
	ld hl,0cb80h
	ld bc,0005fh
	call 04236h
	cp 008h
	ret nz
	jp 06a6bh
	xor a
	ld (0ca42h),a
	ld (0cafbh),a
	call 045fdh
	ld bc,00007h
	call 04522h
	call 04201h
	ld de,0aad9h
	ld hl,0aae7h
	call 04d4ah
	ld a,055h
	ld (0ca75h),a
	ld hl,00100h
	ld (0ca4ch),hl
	ld d,h
	call 04be4h
	ld d,l
	ld e,l
	ld hl,0bd48h
	ld bc,00a1bh
	call 06d8ah
	call sub_8502h
	call 0418eh
	ld hl,0bc23h
	call 0463fh
	call 040f0h
	jp 06dbbh
	call sub_8475h
	jp 041cah
sub_8475h:
	call sub_8502h
	ld a,(0ca65h)
	or a
	jp nz,l84fah
	call 0418eh
	ld a,(0ca76h)
	and a
	jr nz,l84c7h
	ld hl,0e740h
	ld a,(0ca4bh)
	ld d,a
	call 0423eh
	ld b,(hl)
	ld a,(0ca4ah)
	ld c,a
	ld hl,0b76fh
	call 043f6h
	ld a,b
	call 043f6h
	ld a,c
	and a
	jr nz,l84b9h
	ld a,d
	cp 00ah
l84a8h:
	jr nc,l84b9h
	ld a,(0caadh)
	and a
	jr z,l84b9h
	ld hl,0b9a4h
	dec a
	jr z,l84b9h
	ld hl,0b9b7h
l84b9h:
	call 0463fh
	call 040f0h
	ld a,(0cadfh)
	or a
	ret z
	jp 06df4h
l84c7h:
	ld a,(0ca76h)
	ld hl,0b8a0h
	call 043f6h
	call 0463fh
	ld a,(0ca4bh)
	dec a
	jp nz,040f0h
	ld a,(0ca76h)
	cp 018h
	jr z,l84ebh
	cp 039h
	jp nz,040f0h
	ld hl,0bb35h
	jr l84eeh
l84ebh:
	ld hl,0babeh
l84eeh:
	call 0463fh
	jp 040f0h
	call l84fah
	jp 041bdh
l84fah:
	ld hl,0b98ah
l84fdh:
	call 0418eh
	jr l84eeh
sub_8502h:
	ld hl,0b945h
	jr l84fdh
sub_8507h:
	ld hl,0b914h
	jr l84fdh
sub_850ch:
	ld hl,0bc3ch
	jr l84fdh
	ld hl,0b97dh
	jr l84fdh
	ld hl,l851eh
	call 043f6h
	jr l84fdh
l851eh:
	sbc a,(hl)
	cp h
	ld l,l
	cp h
	sbc a,(hl)
	cp h
	ld hl,0bbf2h
	jr l852ch
	ld hl,0bc9eh
l852ch:
	call 0418eh
	call 0463fh
	jp 041adh
	call sub_8559h
	call 050a0h
	call sub_8541h
	jp 041c2h
sub_8541h:
	call sub_8559h
	jp 062b1h
	call sub_854dh
	jp 041c5h
sub_854dh:
	call sub_8559h
	call 050a6h
	call sub_8541h
	jp 040f0h
sub_8559h:
	call 0418eh
	ld hl,0ae3bh
	ld de,06040h
	ld bc,00605h
	ret
	call 0418eh
	ld hl,0ae59h
	ld de,04800h
	ld bc,0050ch
	call 05100h
	jp 041c2h
	call 041fch
	ld de,0b809h
	ld hl,0b845h
	call 04d56h
	jp 041adh
	call sub_8593h
	jp 040f0h
	call sub_8593h
	jp 041c2h
sub_8593h:
	call 041fch
	ld de,0b34ah
	ld hl,0e200h
	jr l85eeh
	call sub_85b0h
	jp 041c5h
	call sub_85b0h
	jp 041c2h
	call sub_85b0h
	jp 041cah
sub_85b0h:
	ld de,0b007h
	call sub_85b9h
	ld de,0af4ch
sub_85b9h:
	call 041fch
	call 04534h
	jp 040f0h
sub_85c2h:
	ld de,0b7a1h
	jr sub_85b9h
	ld de,0b030h
l85cah:
	call 041fch
	call 04534h
	jp 041cah
	ld de,0b04ah
	jr l85cah
	ld de,0b060h
	jr l85cah
	call 041fch
	ld de,0b078h
	jr l85ebh
	call 041fch
	ld de,0b159h
l85ebh:
	ld hl,0e000h
l85eeh:
	ld a,001h
	call 0456eh
	jp 041cah
	call 041fch
	ld de,0b1e6h
	jr l85ebh
	call 041fch
	ld de,0b2d5h
	call 04534h
	call 041cah
	ld hl,0f800h
	ld de,0f890h
	ld c,004h
	jp 0457ah
	call sub_8621h
	jp 041cah
	ld a,(0d7dah)
	bit 6,a
	ret z
sub_8621h:
	ld a,(0ca4ah)
	cp 012h
	ret nz
	ld a,(0ca4bh)
	cp 00ch
	ret nc
	call 04201h
	ld de,0bf13h
	call 04534h
	ld de,0be56h
	call 04534h
	push ix
	ld ix,0bf0ah
	call 05223h
	pop ix
	jp 040f0h
	call 041fch
	ld de,0b3a6h
	call 04534h
	jp 041c2h
	ld b,000h
	push af
	ld a,b
	ld (0caceh),a
	pop af
	call 041bdh
	call sub_8667h
	jp 040f0h
sub_8667h:
	ld (0ca5eh),a
	call sub_86c3h
	ld a,(0ca5ch)
	ld e,a
	ld a,(0caceh)
	and a
	jr nz,l8691h
	ld a,r
	ld b,a
	and 007h
	bit 6,b
	jr z,l8689h
	ld b,a
	ld a,c
	sub b
	jr nc,l8686h
	xor a
l8686h:
	ld e,a
	jr l8691h
l8689h:
	add a,e
	cp 03fh
	jr c,l8690h
	ld a,03fh
l8690h:
	ld e,a
l8691h:
	ld d,000h
	ld a,e
	sub 03fh
	neg
	ld hl,0bf7dh
	push hl
	add hl,de
	ld c,(hl)
	pop hl
	ld e,a
	add hl,de
	ld a,(hl)
	ld (0ca59h),a
	ld e,c
	call sub_8707h
	ld a,(0ca5ah)
	and a
	call nz,04442h
	push de
	ld a,(0ca59h)
	ld e,a
	call sub_8707h
	ld a,(0ca5bh)
	and a
	call nz,04442h
	ld h,d
	ld l,e
	pop de
	ret
sub_86c3h:
	ld a,h
	push af
	ld a,l
	ld hl,0ca5ah
	ld (hl),000h
	sub e
	jr nc,l86d1h
	neg
	inc (hl)
l86d1h:
	inc hl
	ld (hl),000h
	and 0f0h
	ld e,a
	pop af
	sub d
	jr nc,l86deh
	neg
	inc (hl)
l86deh:
	ld d,a
	ld a,d
	rra
	rra
	rra
	rra
	and 00fh
	add a,e
	ld hl,0be7dh
	call 04248h
	ld (0ca5ch),a
	ld c,a
	ld hl,(0ca5ah)
	ld a,h
	ld b,000h
	and a
	jr z,l86fch
	ld b,080h
l86fch:
	cp l
	ld a,c
	jr z,l8702h
	neg
l8702h:
	add a,b
	ld (0ca5dh),a
	ret
sub_8707h:
	ld a,(0ca5eh)
	ld h,a
	call sub_8719h
	xor a
	add hl,hl
	adc a,a
	add hl,hl
	adc a,a
	add hl,hl
	adc a,a
	ld l,h
	ld h,a
	ex de,hl
	ret
sub_8719h:
	ld b,008h
	ld l,000h
	ld d,l
l871eh:
	add hl,hl
	jr nc,l8722h
	add hl,de
l8722h:
	djnz l871eh
	ret
sub_8725h:
	call 041bdh
	call sub_872eh
	jp 040f0h
sub_872eh:
	cp 018h
	jr c,l8734h
	sub 018h
l8734h:
	push af
	ld de,0bfbdh
	call 04403h
	ld hl,00000h
	push bc
l873fh:
	add hl,de
	djnz l873fh
	pop bc
	pop af
	push hl
	ld de,0bfc9h
	call 04403h
	ld hl,00000h
l874eh:
	add hl,de
	djnz l874eh
	ex de,hl
	pop hl
	ret
	call 041a0h
	call 0aa49h
	jp 040f0h
	ld a,01eh
	ld (0d417h),a
	ld hl,0ce00h
	ld bc,005ffh
	jp 04236h
	call 0418eh
	call sub_877fh
l8771h:
	call 040f0h
	jp 041efh
	call 0418eh
	call sub_87adh
	jr l8771h
sub_877fh:
	ld a,(hl)
	cp 0ffh
	ret z
	ld a,(0ca76h)
	or a
	jr nz,l8795h
	ld a,(0ca4bh)
	cp (hl)
	jr z,l8795h
	ld de,00006h
	add hl,de
	jr sub_877fh
l8795h:
	xor a
	ld (0ca6ah),a
	inc a
	ld (0ca68h),a
	inc hl
	push hl
	ld de,0ca6bh
	ld bc,00004h
	ldir
	ld a,(hl)
	ld (0ca69h),a
	pop hl
	ld a,(hl)
sub_87adh:
	ld hl,0a53ah
	call 043f6h
	ld ix,0e280h
	ld b,001h
l87b9h:
	ld a,(hl)
	cp 0ffh
	ret z
	ld de,0a62eh
	add a,a
	add a,a
	call 04243h
	ld a,(de)
	ld (ix+003h),a
	inc de
	ld a,(de)
	ld (ix+004h),a
	inc de
	ld a,(de)
	ld (ix+005h),a
	inc de
	ld a,(de)
	ld (ix+006h),a
	ld a,b
	ld (ix+000h),a
	xor a
	ld (ix+001h),a
	inc hl
	inc b
	ld de,00008h
	add ix,de
	jr l87b9h
	call 0418eh
	ld hl,0a67eh
	call 04248h
	jr l8810h
sub_87f4h:
	call 0418eh
	ld l,a
	ld a,(0ca76h)
	cp 011h
	ld a,l
	jr nz,l880ah
	cp 02dh
	jr c,l880ah
	cp 030h
	jr nc,l880ah
	ld a,031h
l880ah:
	ld hl,0a6afh
	call 043f6h
l8810h:
	jp 040f0h
	ld a,(0d708h)
	ld hl,0a6afh
	jr l8832h
	ld a,(0d708h)
	ld hl,0cab6h
	bit 0,(hl)
	ld hl,0a6cbh
	jr z,l8832h
	cp 020h
	jr c,l8832h
	cp 023h
	jr nc,l8832h
	ld a,024h
l8832h:
	call 0418eh
	dec a
	call 043f6h
	jp 041cah
	call 041a0h
	ld hl,0bdd2h
	call 043f6h
	jr l884ah
	call 041a0h
l884ah:
	ld a,(0cab5h)
	call 043f6h
	jr l887bh
sub_8852h:
	ld hl,0beach
sub_8855h:
	call 041a0h
	ld a,(0cb0eh)
	dec a
	add a,a
	call 0423eh
	ld a,(0cb03h)
	ld b,a
	ld a,(0cb43h)
	add a,b
	add a,(hl)
	ld (ix+003h),a
	inc hl
	ld a,(0cb05h)
	add a,(hl)
	ld (ix+005h),a
	xor a
	ld (ix+002h),a
	ld (ix+004h),a
l887bh:
	jp 040f0h
sub_887eh:
	ld a,(0cb0eh)
sub_8881h:
	call 041a0h
	dec a
	add a,a
	add a,a
	call 0423eh
	call 06406h
	ld bc,00004h
	ldir
	jr l887bh
	call 041a0h
	call 0aebbh
	jp 040f0h
	ld a,(0ca65h)
	and a
	jp nz,l8928h
	ld hl,0cbe0h
	ld b,008h
l88a9h:
	ld a,(hl)
	and a
	jr z,l88b5h
	push hl
	push bc
	call sub_88bdh
	pop bc
	pop hl
	ret c
l88b5h:
	ld a,004h
	call 0423eh
	djnz l88a9h
	ret
sub_88bdh:
	ld a,(0cb21h)
	cp 00ah
	ret z
	ld a,(0cb0eh)
	dec a
	ret nz
	ld b,(hl)
	inc l
	ld a,(0cb03h)
	sub (hl)
	cp 008h
	ret nc
	inc l
	ld a,(0cb05h)
	sub (hl)
	cp 010h
	ret nc
	ld a,b
	ld (0ca65h),a
	push af
	call sub_8982h
	call 05488h
	call 0708eh
	ld a,(0cb03h)
	sub 020h
	ld (0e204h),a
	ld a,(0cb05h)
	ld (0e205h),a
	ld a,0aeh
	ld (0cb03h),a
	ld a,060h
	ld (0cb05h),a
	call 0b4d1h
	ld a,012h
	ld (0ca4eh),a
	call sub_8281h
	call 059efh
	call l84fah
	call 05437h
	call 054a4h
	call 05dbbh
	pop af
	call 041cdh
	call 0a0d3h
	call 040f0h
	call sub_902ah
	scf
	ret
l8928h:
	ld a,(0cb0fh)
	and a
	ret nz
	ld a,(0cb0eh)
	dec a
	dec a
	ret nz
	ld a,(0cb03h)
	sub 0b0h
	cp 008h
	ret nc
	ld a,(0cb05h)
	sub 038h
	cp 050h
	ret nc
	ld hl,0ca65h
	ld a,(hl)
	ld (hl),000h
	ld hl,0cbe0h
	ld b,008h
l894eh:
	cp (hl)
	jr z,l8957h
	inc hl
	inc hl
	inc hl
	inc hl
	djnz l894eh
l8957h:
	inc l
	ld a,(hl)
	add a,008h
	ld (0cb03h),a
	ld d,a
	inc l
	ld a,(hl)
	add a,00ch
	ld (0cb05h),a
	ld e,a
	ld a,(0d416h)
	ld (0d451h),a
	ld (0d452h),de
	call sub_8982h
	ld c,002h
	call sub_8be8h
	call 04ccch
	call 059efh
	jp 052d2h
sub_8982h:
	xor a
	ld (0dff8h),a
	ld hl,0df80h
	ld bc,0003fh
	call 04236h
	ld hl,0cb80h
	ld bc,0005fh
	jp 04236h
	ld a,(0d8a4h)
	and a
	ret nz
	ld bc,00200h
l89a0h:
	push ix
	pop ix
	dec bc
	ld a,b
	or c
	jr nz,l89a0h
	ret
	ld a,(0ca28h)
	and a
	jr nz,l89c1h
	ld a,(0d434h)
	and a
	jr nz,l89c1h
	ld a,(0cae7h)
	and a
	jr nz,l89c1h
	ld a,(0cb3ch)
	and a
	ret z
l89c1h:
	ld a,001h
	ld (0cb14h),a
	ret
sub_89c7h:
	xor a
	ld (0caf1h),a
	ld (0d443h),a
	ld (0caf6h),a
	ret
sub_89d2h:
	ld hl,0c690h
	ld (hl),000h
	jr l8a12h
	ld a,(0caf6h)
	and a
	jr nz,l89ech
	ld a,(0d443h)
	and a
	jr z,l89ech
	ld a,(0c697h)
	and a
	call z,sub_89c7h
l89ech:
	ld hl,0c68eh
	ld a,(hl)
	dec a
	jp z,l8a7bh
l89f4h:
	ld hl,0c690h
	ld a,(hl)
	dec a
	jr nz,l8a32h
	ld (hl),a
	ld a,(0caf5h)
	cp 00ah
	jr nz,l8a12h
	ld hl,00000h
	ld (0d668h),hl
	ld hl,0d8a4h
	call sub_9319h
	call 06c33h
l8a12h:
	call sub_89c7h
	ld a,(0ca5fh)
	cp 002h
	jp nc,l8a9ah
	dec a
	jp z,079bch
	call 07ce6h
	ld a,(0ca64h)
	and a
	jr z,l8a2dh
	ld hl,06b89h
l8a2dh:
	ld (0ca19h),hl
	jr l8a3dh
l8a32h:
	ld de,0ca18h
	ld a,(de)
	and a
	ret nz
	inc de
	inc de
	ld a,(de)
	and a
	ret z
l8a3dh:
	ld hl,(0ca19h)
	ld de,00000h
	ld (0ca19h),de
	ld de,06a11h
	call DCOMPR
	jr nz,l8a5bh
	ld de,06b89h
	ld (0ca19h),de
	ld a,0b4h
	ld (0ca18h),a
l8a5bh:
	ld a,(0ca77h)
	and a
	jr nz,l8a6fh
	ld a,(0ca64h)
	and a
	jr nz,l8a6fh
	ld a,(0ca76h)
	cp 02ah
	call nz,06b12h
l8a6fh:
	push hl
	ld hl,0ca97h
	ld a,(hl)
	and a
	jr z,l8a79h
	ld (hl),000h
l8a79h:
	pop hl
	jp (hl)
l8a7bh:
	xor a
	ld (hl),a
	ld a,(0d430h)
l8a80h:
	dec a
	jr z,l8a8bh
	ld a,(0ca5fh)
	cp 002h
	jp c,l89f4h
l8a8bh:
	ld hl,00000h
	ld (0ca19h),hl
	call sub_89c7h
	ld a,(0d430h)
	dec a
	jr z,l8aafh
l8a9ah:
	call 0799bh
	jp c,06b7dh
	ld a,(0ca4ah)
	ld hl,06b61h
	cp 011h
	jr c,l8a5bh
	ld hl,06b79h
	jr l8a5bh
l8aafh:
	xor a
	ld (0d430h),a
	ld a,(0caa9h)
	and a
	jr z,l8a9ah
	ld hl,06b3dh
	jr l8a5bh
	call 041cdh
	call 0bc27h
	jr l8acch
sub_8ac6h:
	call 041b0h
	call 0a000h
l8acch:
	jp 040f0h
	call 041b0h
	call 0a009h
	jr l8b4dh
sub_8ad7h:
	call 041b0h
	call 0a985h
	jr l8b4dh
	call 041b0h
	call 0a996h
	jr l8b4dh
sub_8ae7h:
	call 041b0h
	call sub_9bdbh
	jr l8b4dh
	call 041cdh
	call 0a1c1h
	jr l8b4dh
l8af7h:
	call 041cdh
	call 0a234h
	jr l8b4dh
	call 041d5h
	call 0a3c4h
	jr l8b4dh
	call 041d5h
	call 0a389h
	jr l8b4dh
	call 041c5h
	call 0a000h
	jr l8b4dh
	call 041c5h
	call 0a07bh
	jr l8b4dh
	call 041c5h
	call 0b68eh
	jr l8b4dh
	call 041d5h
	call 0bbfbh
	jr l8b4dh
	call 041d5h
	call 0af47h
	jr l8b4dh
	call 041d5h
	call 0b056h
	jr l8b4dh
	call 041d5h
	call 0aee4h
	jr l8b4dh
	call 041c5h
	call 0a163h
l8b4dh:
	jp 040f0h
	call 041c5h
	call 0a588h
	jr l8b4dh
	call 041c5h
	call 0a1a1h
	jr l8b4dh
	call 041d5h
	call 0b23fh
	jr l8b4dh
	call 041d5h
	call 0bd31h
	jr l8b4dh
	call 041efh
	call 0b712h
	jr l8b4dh
	call 041cdh
	call 0a65eh
	jr l8b4dh
	call 041d5h
	call 0b494h
	jr l8b4dh
	call 041d5h
	call 0b66eh
	jr l8b4dh
	call 041d5h
	call 0a000h
	jr l8b4dh
sub_8b98h:
	call 041d5h
	call 0a117h
	jr l8b4dh
	call 041b0h
	call 0ab44h
	jr l8b4dh
	call 041d2h
	call 0b9c1h
	jr l8b4dh
sub_8bb0h:
	call 041d2h
	call 0ba03h
	jr l8b4dh
sub_8bb8h:
	call 041cdh
	call 0bfbch
	jr l8b4dh
	call 041b0h
	call 0b5afh
	jr l8b4dh
	call 041adh
	call 0aed1h
	jr l8beeh
	call 041adh
	call 0af0dh
	jr l8beeh
	call 041adh
	call 0b6cch
	jr l8beeh
	call 041adh
	call 0b5cch
	jr l8beeh
sub_8be8h:
	call 041d5h
	call 0bdbdh
l8beeh:
	jp 040f0h
	call 041cdh
	call 0bed4h
	call 0bc59h
	jr l8beeh
	call 041a0h
	call 0a6f9h
	jr l8beeh
sub_8c04h:
	call 041c5h
	call 0b62fh
	jr l8beeh
sub_8c0ch:
	call 041a0h
	call 0a0abh
	jr l8beeh
l8c14h:
	call 041a0h
	call 0a598h
	jr l8beeh
	call 041cdh
	call 0ba03h
	jr l8beeh
	call l8a9ah
	jr l8c2fh
	call 040f0h
	call sub_8475h
l8c2fh:
	jp 041c2h
	call 041cdh
	call 0bed4h
	call 0bc59h
	jr l8cb0h
	call 04e22h
	jr l8cb0h
	call 040f0h
	call sub_9319h
	jr l8cb0h
	call 040f0h
	call 0b563h
	jr l8cb0h
	call 040f0h
	call 0b4e6h
	jr l8cb0h
	call 040f0h
	call 0b5b5h
	jr l8cb0h
	call 040f0h
	call 0b593h
	jr l8cb0h
	call 040f0h
	call 0b4e0h
	jr l8cb0h
	call 040f0h
	call 0b404h
	jr l8cb0h
	call 040f0h
	call 0b0dch
	jr l8cb0h
	call 040f0h
	call 0b607h
	jr l8cb0h
	call 040f0h
	call 0b610h
	jr l8cb0h
	call 040f0h
	call 0b603h
	jr l8cb0h
	call 040f0h
	call 0b5ffh
	jr l8cb0h
	call 040f0h
	call 0b601h
	jr l8cb0h
	call 040f0h
	call 0b63eh
l8cb0h:
	jp 041c5h
	call 040f0h
	call sub_9430h
	jr l8cb0h
	call 040f0h
	call 0b6c8h
	jr l8cb0h
	call 040f0h
	call 0b68eh
	jr l8cb0h
	call sub_8507h
	jr l8cb0h
	call 040f0h
	call 0b67dh
	jr l8cb0h
	call 041cah
	call 0a6a4h
	jr l8cb0h
	call 041cah
	call 0a6c2h
	jr l8cb0h
	call 040f0h
	call 0b65dh
	jr l8cb0h
	call 04cb8h
	jr l8cb0h
	call 040f0h
	call 0b0f6h
	jr l8cb0h
	call 040f0h
	call 07c0eh
	jr l8cb0h
	call 040f0h
	call 07c20h
	jr l8cb0h
	call 040f0h
	call 05b8bh
	jr l8cb0h
	call 040f0h
	call 057e5h
	jr l8cb0h
	call 040f0h
	call 057aeh
	jr l8cb0h
	call 050e8h
	jr l8cb0h
	call 041cah
	call 0bce4h
	jr l8d53h
	call 052d2h
	jr l8d53h
	call 052cfh
	jr l8d53h
	call 04ccch
	jr l8d53h
	call 055d2h
	jr l8d53h
	call 05b78h
	jr l8d53h
	call sub_804eh
	jr l8d53h
	call 05caeh
l8d53h:
	jp 041f4h
	call 04279h
	jr l8d53h
	call 059a7h
	jr l8d53h
	call 07c77h
	jr l8d53h
	call 041d5h
	call 0bdbdh
	jr l8d53h
	call 041cdh
	call 0b9e5h
	jr l8d53h
	call 040f0h
	call 0b4d1h
	jr l8d83h
	call 040f0h
	call 0b0f6h
l8d83h:
	jp 041b0h
	call 04cb8h
	jr l8d83h
	call 07c77h
	jr l8dc3h
	call 040f0h
	call 0bda5h
	jr l8dc3h
	call 059a7h
	jr l8dc3h
	call 041d5h
	call 0aee4h
	jr l8dc3h
	call 040f0h
	call 0be51h
	jr l8dc3h
	call 041cdh
	call 0bfbch
	jr l8dc3h
	call 040f0h
	call 0b1beh
	jr l8dc3h
	call 040f0h
	call 0ac02h
l8dc3h:
	jp 041adh
	call 04288h
	jr l8dc3h
	call 040f0h
	call sub_9fe6h
	jr l8dc3h
	call 040f0h
	call 0bd82h
	jr l8dc3h
	call 041d5h
	call 0bdbdh
	jr l8dc3h
	call 059a7h
	jr l8dfeh
	call 040f0h
	call 06fd5h
	jr l8dfeh
	call 040f0h
	call 0b603h
	jr l8dfeh
	call 040f0h
	call 0b63eh
l8dfeh:
	jp 041bah
	call 040f0h
	call 0b67dh
	jr l8dfeh
	call 040f0h
	call 0b6c8h
	jr l8dfeh
	call 059a7h
	jr l8e6ch
	call 040f0h
	call 0b814h
	jr l8e6ch
	call 040f0h
	call 0b8ach
	jr l8e6ch
	call 040f0h
	call 0b866h
	jr l8e6ch
	call 06e18h
	jr l8e6ch
	call 041f4h
	call 0a316h
	jr l8e6ch
	call 040f0h
	call 06fd5h
	jr l8e6ch
	call 041a0h
	call 0aeffh
	jr l8e6ch
	call 040f0h
	call sub_924dh
	jr l8e6ch
	call 040f0h
	call 0be51h
	jr l8e6ch
	call 041d2h
	call 0a601h
	jr l8e6ch
	call 040f0h
	call 05f5fh
	call 05f57h
l8e6ch:
	jp 041c2h
	call 040f0h
	call 0b3e8h
	jr l8e6ch
	call 067cdh
	jr l8e6ch
	call 067f5h
	jr l8e6ch
	call 07c77h
	jr l8e6ch
	call 040f0h
	call l84fah
	jr l8e6ch
	call 041d5h
	call 0be0fh
	jr l8e6ch
	call 041d5h
	call 0be6bh
	jr l8e6ch
	call 041d5h
	call 0be94h
	jr l8e6ch
	call 041d5h
	call 0bea2h
	jr l8e6ch
	call 041d2h
	call 0bf0fh
	jr l8e6ch
	call 07ce6h
	call 041c2h
	ld (0ca20h),hl
	jp (hl)
	call 040f0h
	call 0b4e0h
	jr l8ed5h
	call 059a7h
	jr l8ed5h
	call 067cdh
	jr l8ed5h
	call 067f5h
l8ed5h:
	jp 041cah
	call 04f97h
	jr l8ed5h
	call 040f0h
	call 0b1a3h
	jr l8ed5h
	call sub_89d2h
	jr l8ed5h
	call 040f0h
	call 0af05h
l8ef0h:
	jp 041a0h
	call 07c77h
	jr l8ef0h
	call 040f0h
	call sub_9db1h
	jr l8f0bh
	call 04e22h
	jr l8f0bh
	call 040f0h
	call 0af05h
l8f0bh:
	jp 041efh
	call 040f0h
	call sub_9319h
	jr l8f60h
	call 040f0h
	call 07f37h
	jr l8f60h
	call 040f0h
	call 0b1beh
	jr l8f60h
	call 040f0h
	call 0b1f5h
	jr l8f60h
	call 040f0h
	call 0b3a6h
	jr l8f60h
	call 040f0h
	call 0b289h
	jr l8f60h
	call 040f0h
	call 0b322h
	jr l8f60h
	call 040f0h
	call 07f3dh
	jr l8f60h
	call sub_887eh
	jr l8f60h
	call sub_8881h
	jr l8f60h
	call sub_8855h
	jr l8f60h
	call sub_8852h
l8f60h:
	jp 041d2h
	call sub_8725h
	jr l8f60h
	call 040f0h
	call 0b1bah
	jr l8f60h
	call 040f0h
	call 0af05h
	jr l8f60h
	call 05f88h
	jr l8f60h
	call 040f0h
	call 0b19ah
	jr l8f60h
	call 040f0h
	call 0b132h
	jr l8f60h
	call 040f0h
	call 0b11fh
	jr l8f60h
	call 040f0h
	call 0be60h
	jr l8f60h
	call 040f0h
	call 0b108h
	jr l8f60h
	call 041b0h
	call 0bf5ch
	jr l8f60h
sub_8fadh:
	call 041b0h
	call 0bb10h
	jp 040f0h
sub_8fb6h:
	ld hl,0d770h
	ld bc,0000fh
	ld a,0ffh
	call 04237h
	ld hl,0d771h
	ld (hl),020h
	ld hl,0d776h
	ld (hl),022h
	ld hl,0d77ah
	inc l
	ld (hl),0a4h
	inc l
	ld (hl),021h
	ld hl,0d780h
	ld bc,00003h
	ld a,0ffh
	jp 04237h
	call 041a0h
	call sub_914eh
	ld a,(0ca4ah)
	cp 010h
	jr z,l901eh
	ld hl,0b6d7h
	call 043f6h
	call sub_9009h
	jp c,l9001h
	ld hl,0b7f2h
	call 043f6h
	call sub_9157h
l9001h:
	call sub_910ch
	call sub_924dh
	jr l9027h
sub_9009h:
	ld a,(hl)
	cp 0ffh
	jr nz,l9010h
	scf
	ret
l9010h:
	ld a,(0ca4bh)
	cp (hl)
	jr z,l901ah
	inc hl
	inc hl
	jr sub_9009h
l901ah:
	inc hl
	ld a,(hl)
	and a
	ret
l901eh:
	ld hl,0bb03h
	call sub_91bdh
	call sub_924dh
l9027h:
	jp 040f0h
sub_902ah:
	call 041a0h
	call sub_914eh
	ld a,(0ca65h)
	or a
	ret z
	ld hl,0b6fdh
	call 043f6h
	call sub_9157h
	call sub_924dh
	jr l9027h
	call 041a0h
	call sub_914eh
	ld a,(0ca76h)
	dec a
	ld hl,0b719h
	call 043f6h
	call sub_917dh
	call sub_90ffh
	call sub_924dh
	jr l9027h
	ld a,d
	and 0feh
	ld d,a
	ld a,e
	and 0feh
	ld e,a
	ld a,c
	cp 023h
	jr c,l906fh
	cp 02ah
	jr c,l9076h
l906fh:
	push de
	push bc
	call sub_8fadh
	pop bc
	pop de
l9076h:
	push bc
	push de
	call sub_90b9h
	pop de
	pop bc
	call sub_9084h
	ret nc
	jp l9248h
sub_9084h:
	ld hl,0d7c0h
	ld b,004h
l9089h:
	ld a,(hl)
	or a
	jr z,l9097h
	push de
	ld de,00004h
	add hl,de
	pop de
	djnz l9089h
	and a
	ret
l9097h:
	push hl
	push bc
	ld (hl),c
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	ld a,c
	ld b,060h
	cp 023h
	jr z,l90b4h
	ld b,061h
l90a8h:
	cp 024h
	jr z,l90b4h
	ld b,062h
	cp 029h
	jr z,l90b4h
	ld b,03fh
l90b4h:
	ld (hl),b
	pop bc
	pop hl
	scf
	ret
sub_90b9h:
	ld a,(0ca76h)
	cp 029h
	jr z,l90e4h
	ld a,c
	ld hl,0d770h
	ld bc,0d780h
	cp 023h
	jr z,l90d4h
	ld hl,0d775h
	ld bc,0d782h
	cp 029h
	ret nz
l90d4h:
	add a,080h
	ld (hl),a
	call sub_90f9h
	ld a,(0ca4ah)
	ld (bc),a
	inc c
	ld a,(0ca4bh)
	ld (bc),a
	ret
l90e4h:
	ld hl,0d77ah
	ld a,(0ca50h)
	rlca
	rlca
	rlca
	rlca
	and 0f0h
	ld b,a
	ld a,(0ca51h)
	and 00fh
	or b
	ld (hl),a
	inc l
sub_90f9h:
	inc l
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	ret
sub_90ffh:
	ld hl,0d77ah
	ld a,(hl)
	cp 0ffh
	ret z
	ld de,0d7c0h
	jp l918eh
sub_910ch:
	call sub_9128h
	ret nc
	ld a,(hl)
	cp 0ffh
	ret z
	ld de,0d7c0h
	ld b,000h
l9119h:
	ld a,(de)
	or a
	jr z,l9168h
	inc b
	ld a,b
	cp 004h
	ret nc
	inc de
	inc de
	inc de
	inc de
	jr l9119h
sub_9128h:
	ld de,0d770h
	ld hl,0d780h
	ld b,002h
l9130h:
	push hl
	ld a,(0ca4ah)
	cp (hl)
	jr nz,l9142h
	inc l
	ld a,(0ca4bh)
	cp (hl)
	jr nz,l9142h
	pop hl
	ex de,hl
	scf
	ret
l9142h:
	pop hl
	inc l
	inc l
	inc e
	inc e
	inc e
	inc e
	inc e
	djnz l9130h
	and a
	ret
sub_914eh:
	ld hl,0d7c0h
	ld bc,0000fh
	jp 04236h
sub_9157h:
	ld de,0d7c0h
	ld b,000h
l915ch:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call l9168h
	pop bc
	inc b
	jr l915ch
l9168h:
	call sub_91fbh
	jr c,l9179h
l916dh:
	ld a,c
	ld (de),a
	ld a,b
	inc hl
	inc de
	ldi
	ldi
	ld (de),a
	inc de
	ret
l9179h:
	inc hl
	inc hl
	inc hl
	ret
sub_917dh:
	ld de,0d7c0h
	ld b,000h
l9182h:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call l918eh
	pop bc
	inc b
	jr l9182h
l918eh:
	call sub_919ah
	jr c,l9179h
	call sub_91fbh
	jr c,l9179h
	jr l916dh
sub_919ah:
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	ld b,a
	ld a,(0ca50h)
	cp b
	jr nz,l91b5h
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(0ca51h)
	cp b
	jr nz,l91b5h
	inc hl
	and a
	ret
l91b5h:
	inc hl
	bit 7,(hl)
	jr z,l91bbh
	inc hl
l91bbh:
	scf
	ret
sub_91bdh:
	ld de,0d7c0h
	ld b,000h
l91c2h:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call sub_91ceh
	pop bc
	inc b
	jr l91c2h
sub_91ceh:
	call sub_91d9h
	ret c
	call sub_91fbh
	jr c,l9179h
	jr l916dh
sub_91d9h:
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	ld b,a
	ld a,(0ca43h)
	cp b
	jr nz,l91f4h
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(0ca4bh)
	cp b
	jr nz,l91f4h
	inc hl
	and a
	ret
l91f4h:
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	scf
	ret
sub_91fbh:
	ld a,(hl)
	ld b,000h
	bit 6,a
	jr z,l9204h
	ld b,080h
l9204h:
	ld a,(hl)
	and 03fh
	ld c,a
	ld a,(hl)
	rla
	jr nc,l922bh
	push bc
	push de
	call sub_921ah
	pop de
	pop bc
	ret c
	ld a,(hl)
	or 040h
	or b
	ld b,a
	ret
sub_921ah:
	inc hl
	ld a,(hl)
	push hl
	call 040f0h
	call 0b0feh
	call 041a0h
	pop hl
	scf
	ret nz
	and a
	ret
l922bh:
	push bc
	push de
	call sub_9237h
	pop de
	pop bc
	ret c
	ld a,(hl)
	or b
	ld b,a
	ret
sub_9237h:
	inc hl
	ld a,(hl)
	push hl
	call 040f0h
	call 0b103h
	call 041a0h
	pop hl
	scf
	ret nz
	and a
	ret
l9248h:
	call sub_9270h
	jr l92b2h
sub_924dh:
	ld hl,0d7c0h
	ld b,004h
l9252h:
	ld a,(hl)
	or a
	jr z,l9269h
	push hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	pop hl
	rla
	jr c,l9269h
	push hl
	push bc
	call sub_9270h
	call l92b2h
	pop bc
	pop hl
l9269h:
	ld de,00004h
	add hl,de
	djnz l9252h
	ret
sub_9270h:
	push hl
	call sub_927ch
	ld bc,02010h
	call 0474dh
	pop hl
	ret
sub_927ch:
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	push hl
	call sub_9287h
	pop hl
	ret
sub_9287h:
	ld a,b
	dec a
	ld hl,l9292h
	call 043f6h
	ld e,l
	ld d,h
	ret
l9292h:
	ld h,b
	ret nz
	ld h,b
	ret po
	ld (hl),b
	ret nz
	ld (hl),b
	ret po
	push af
	call sub_927ch
	ex de,hl
	ld bc,02010h
	pop af
	jr c,l92a8h
	jp 0475ah
l92a8h:
	ld h,d
	ld l,e
	ld a,(0ca42h)
	ld d,a
	xor a
	jp 046ffh
l92b2h:
	ld a,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld bc,01010h
	and 03fh
	cp 003h
	jr nc,l92c2h
	ld b,020h
l92c2h:
	dec a
	call sub_87f4h
	ld a,(0ca42h)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp 047edh
	call 040f0h
	call 0beb7h
l92d8h:
	jp 041cah
	call 040f0h
	call 0beb2h
	jr l92d8h
	call 040f0h
	call 0be60h
	jr l92d8h
	call 040f0h
	call 0be42h
	jr l92d8h
	call 05dfdh
	jr l92d8h
	call 041cah
	call 0aed6h
l92feh:
	jp 040f0h
	call 041cah
	call 0af30h
	jr l92feh
	call 041cah
	call 0aff3h
	jr l92feh
	call 041cah
	call 0b172h
	jr l92feh
sub_9319h:
	call 041cah
	call 0b3e5h
	jr l92feh
	call 041cah
	call 0b8c4h
	jr l92feh
	call 041cah
	call 0b957h
	jr l92feh
	call 041cah
	call 0b960h
	jr l92feh
sub_9339h:
	ld hl,(0cb02h)
	add hl,de
	ld (0cb02h),hl
	ret
sub_9341h:
	ld hl,(0cb04h)
	add hl,de
	ld (0cb04h),hl
	ret
sub_9349h:
	ld hl,00000h
	ld (0cb06h),hl
	ld (0cb08h),hl
	ret
sub_9353h:
	xor a
	ld (0cb02h),a
	ld (0cb04h),a
	ret
sub_935bh:
	ld a,(0cb03h)
	ld l,a
	ld a,(0cb05h)
	ld h,a
	ret
sub_9364h:
	ld bc,00020h
l9367h:
	ld hl,0cb28h
	ld (hl),b
	inc hl
	ld (hl),c
	ret
	ld a,(0cb16h)
	or a
	jp nz,l93e5h
	call sub_93f9h
	ld b,00fh
	ld a,(0ca9bh)
	or a
	jr nz,l939bh
	ld a,(0cb37h)
	or a
	jr nz,l939bh
	ld a,(0cb3fh)
	or a
	jr nz,l939bh
	ld a,(0cb28h)
	or a
	jr nz,l9399h
	ld a,(0cb00h)
	cp 00bh
	jr nz,l939bh
l9399h:
	ld b,003h
l939bh:
	ld a,(0ca07h)
	and b
	ret z
	ld hl,0cb0dh
	ld a,(0cb0eh)
	ld b,(hl)
	cp b
	ret z
	dec a
	dec b
	and 002h
	ld c,a
	ld a,b
	and 002h
	xor c
	ret nz
	ld a,(0cb31h)
	or a
	ret nz
	inc a
	ld (0cb16h),a
	ld hl,0cb01h
	ld a,(hl)
	ld (0cb12h),a
	ld b,003h
	ld a,(0cb00h)
	cp 009h
	jr z,l93d4h
	ld b,001h
	cp 00ah
	jr z,l93d4h
	ld b,005h
l93d4h:
	add a,b
	ld (hl),a
	ld a,002h
	ld (0cb18h),a
	ld hl,0cb0eh
	ld a,005h
	sub (hl)
	ld (0cb17h),a
	ret
l93e5h:
	ld a,(0cb31h)
	or a
	ret nz
	ld hl,0cb18h
	dec (hl)
	ret nz
	dec hl
	dec hl
	ld (hl),a
	ld a,(0cb12h)
	ld (0cb01h),a
	ret
sub_93f9h:
	call 041a0h
	call 0a634h
	jp 040f0h
	ld a,(0cb16h)
	or a
	ret nz
	ld a,(0cb0fh)
	or a
	jr nz,l9439h
	call sub_971bh
	ld a,(0cb0fh)
	or a
	jr nz,l9439h
	call sub_9471h
	jr c,l9439h
	call sub_8bb0h
	jr nc,l9427h
	ld a,001h
	ld (0cb0fh),a
	jr l9439h
l9427h:
	call jt_9588_end
	ld a,(0cb0fh)
	or a
	jr nz,l9439h
sub_9430h:
	call sub_94adh
	call 09530h
	jp l9841h
l9439h:
	ld hl,0cb1ah
	ld a,(hl)
	or a
	jr z,l9442h
	dec (hl)
	ret
l9442h:
	ld a,001h
	ld (0cb14h),a
	ret
	ld a,(0cb0fh)
	or a
	jr nz,l9439h
	call jt_9588_end
	ld a,(0cb0fh)
	or a
	jr nz,l9439h
	call sub_9471h
	jr c,l9439h
	call sub_8bb0h
	jr nc,l9468h
	ld a,001h
	ld (0cb0fh),a
	jr l9439h
l9468h:
	call sub_94adh
	call 09530h
	jp 09892h
sub_9471h:
	ld a,(0d7d0h)
	bit 4,a
	jr z,l948ch
	ld a,(0cb0eh)
	cp 002h
	jr z,l9481h
	or a
	ret
l9481h:
	ld a,(0cb03h)
	cp 0b4h
	ccf
	ret nc
	ld a,0b4h
	jr l94a1h
l948ch:
	ld a,(0cb57h)
	or a
	ret z
	ld a,(0cb0eh)
	dec a
	jr z,l9499h
	or a
	ret
l9499h:
	ld a,(0cb03h)
	cp 050h
	ret nc
	ld a,050h
l94a1h:
	ld (0cb03h),a
	xor a
	ld (0cb02h),a
	inc a
	ld (0cb0fh),a
	ret
sub_94adh:
	call sub_94d6h
	ld a,(0cb0ah)
	ld de,l9520h
	call 04403h
	ld a,(0cb0eh)
	or a
	ret z
	rra
	call c,04442h
	call sub_9349h
	ld a,(0cb0eh)
	ld hl,0cb06h
	cp 003h
	jr c,l94d2h
	ld hl,0cb08h
l94d2h:
	ld (hl),e
	inc hl
	ld (hl),d
	ret
sub_94d6h:
	ld a,(0cb3fh)
	or a
	jr nz,l9508h
	ld a,(0cb37h)
	or a
	jr z,l9500h
	ld b,002h
	ld a,(0cb29h)
	cp 012h
	jr nc,l94fbh
	inc b
	cp 00ch
	jr nc,l94fbh
	inc b
	cp 00ah
	jr nc,l94fbh
	inc b
	cp 008h
	jr nc,l94fbh
	inc b
l94fbh:
	ld hl,0cb0ah
	ld (hl),b
	ret
l9500h:
	ld a,(0cb0ah)
	cp 002h
	ret c
	jr l950eh
l9508h:
	ld a,(0cb3fh)
	dec a
	jr z,l9513h
l950eh:
	xor a
	ld (0cb0ah),a
	ret
l9513h:
	ld a,(0ca8fh)
	or a
	ld a,002h
	jr z,l951ch
	dec a
l951ch:
	ld (0cb0ah),a
	ret
l9520h:
	nop
	inc b
	nop
	ld (bc),a
	nop
	inc bc
	add a,b
	nop
	ld b,b
	nop
	jr nz,l952ch
l952ch:
	djnz l952eh
l952eh:
	add a,b
	ld bc,03f3ah
	set 7,(hl)
	ld (bc),a
	jr c,l9546h
	ld a,(0ca8fh)
	or a
	jr z,l9546h
	dec a
	xor 001h
	inc a
	ld hl,0cb0eh
	cp (hl)
	ret z
l9546h:
	ld a,(0cb37h)
	or a
	jr z,l9552h
	ld a,(0cb29h)
	cp 008h
	ret c
l9552h:
	ld de,(0cb06h)
	call sub_9339h
	ld de,(0cb08h)
	call sub_9341h
	ld a,(0cb03h)
	ld e,a
	ld a,(0cb05h)
	ld d,a
	jp l9be4h
l956bh:
	ld a,(0cb3ch)
	or a
	ret nz
	ld a,(0d4f1h)
	or a
	ret nz
	ld a,(0ca41h)
	or a
	ret nz
	ld a,(0cb3fh)
	or a
	ret z
	ld a,(0ca8fh)
	or a
	ret z
	dec a
	call 0424dh

jt_9588_start:
	defw 095d9h
	defw 09669h
	defw 096dfh
	defw 096fdh
jt_9588_end:
	ld a,(0cb3ch)
	or a
	ret nz
	ld a,(0d4f1h)
	or a
	ret nz
	ld a,(0ca65h)
	or a
	ret nz
	ld a,(0cb0eh)
	or a
	ret z
	call 07da9h
	ret z
	ld a,(0cb3fh)
	or a
	jr z,l95bdh
	ld a,(0ca8fh)
	or a
	jr z,l95bdh
	dec a
	xor 001h
	inc a
	ld hl,0cb0eh
	cp (hl)
	ret z
l95bdh:
	ld a,(0cb00h)
	cp 00bh
	call z,sub_9364h
	ld a,(0ca41h)
	or a
	ret nz
	ld a,(0cb0eh)
	dec a
	call 0424dh

jt_95d1_start:
	defw 095d9h
	defw 09669h
	defw 096dfh
	defw 096fdh
jt_95d1_end:
	ld a,(0cb03h)
	cp 010h
	ret nc
	ld a,(0ca4ah)
	cp 007h
	jr nz,l95fah
	ld a,(0ca4bh)
	cp 012h
	jr nz,l95fah
	ld a,(0d880h)
	cp 0ffh
	jr z,l95fah
	ld a,001h
	ld (0cb0fh),a
	ret
l95fah:
	call sub_9606h
	call sub_9625h
	ld a,001h
	ld (0ca41h),a
	ret
sub_9606h:
	ld hl,0bf00h
	ld (0cb02h),hl
	ld a,(0ca4ah)
	or a
	ret nz
	ld h,054h
	ld a,(0ca4bh)
	cp 00ah
	jr z,l961fh
	ld h,034h
	cp 00ch
	ret nz
l961fh:
	ld l,000h
	ld (0cb04h),hl
	ret
sub_9625h:
	ld hl,0bf10h
l9628h:
	ld a,(0ca76h)
	cp 039h
	jr nz,l9635h
	ld a,(0ca4bh)
	dec a
	jr z,l965dh
l9635h:
	ld a,(0ca76h)
	or a
	ret nz
	call 0418eh
	call sub_9643h
	jp 040f0h
sub_9643h:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(0ca4ah)
	cp (hl)
	jr nz,l9663h
	inc hl
	ld a,(0ca4bh)
	cp (hl)
	jr nz,l9663h
	inc hl
	ld a,(0cb00h)
	cp (hl)
	jr nz,l9663h
	pop hl
l965dh:
	ld bc,00100h
	jp l9367h
l9663h:
	pop hl
	inc hl
	inc hl
	inc hl
	jr sub_9643h
	ld a,(0cb03h)
	cp 0c0h
	ret c
	ld a,(0ca4ah)
	cp 00ah
	jr nz,l9691h
	ld a,(0ca4bh)
	cp 004h
	jr nz,l9691h
	ld a,(0d7d5h)
	bit 4,a
	jr z,l9691h
	ld a,(0d7dah)
	bit 0,a
	jr nz,l9691h
	ld a,001h
	ld (0cb0fh),a
	ret
l9691h:
	call sub_96a2h
	call sub_969dh
	ld a,002h
	ld (0ca41h),a
	ret
sub_969dh:
	ld hl,0bf2fh
	jr l9628h
sub_96a2h:
	ld hl,01100h
	ld (0cb02h),hl
	ld a,(0ca4ah)
	or a
	jr z,l96c5h
	cp 009h
	ret nz
	ld a,(0ca4bh)
	cp 003h
	ret nz
	ld bc,04038h
	ld a,(0cb05h)
	cp 070h
	jr c,l96d4h
	ld b,090h
	jr l96d4h
l96c5h:
	ld bc,03808h
	ld a,(0ca4bh)
	cp 00ah
	jr z,l96d4h
	ld b,070h
	cp 00ch
	ret nz
l96d4h:
	ld h,b
	ld l,000h
	ld (0cb04h),hl
	ld h,c
	ld (0cb02h),hl
	ret
	ld b,009h
	ld hl,0b800h
	ld a,(0cb00h)
	cp 002h
	jr nz,l96efh
	ld b,011h
	ld h,0b7h
l96efh:
	ld a,(0cb05h)
	cp b
	ret nc
	ld (0cb04h),hl
	ld a,003h
	ld (0ca41h),a
	ret
	ld b,0b8h
	ld hl,00800h
	ld a,(0cb00h)
	cp 002h
	jr nz,l970dh
	ld b,0b0h
	ld h,008h
l970dh:
	ld a,(0cb05h)
	cp b
	ret c
	ld (0cb04h),hl
	ld a,004h
	ld (0ca41h),a
	ret
sub_971bh:
	xor a
	ld (0cb30h),a
	ld a,(0cb00h)
	cp 00bh
	ret z
	ld b,000h
	ld a,(0cb00h)
	cp 002h
	jr nz,l972fh
	inc b
l972fh:
	call 07eeeh
	ret nc
	call sub_975ch
	ret c
	call sub_9804h
	call sub_9756h
	ld a,001h
	ld (0cb0fh),a
	ret
	xor a
	ld (0cb30h),a
	ld b,a
	ld a,(0cb31h)
	or a
	jr z,l974fh
	inc b
l974fh:
	call 07edbh
	ret nc
	call sub_97f0h
sub_9756h:
	ld a,001h
	ld (0cb30h),a
	ret
sub_975ch:
	ld a,(0cb0eh)
	dec a
	call 0424dh

jt_9763_start:
	defw 0976bh
	defw 0976bh
	defw 0978bh
	defw 0978bh
jt_9763_end:
	ld de,0ff00h
	ld b,004h
l9770h:
	push bc
	call sub_97d0h
	pop bc
	jr nc,l97bdh
	dec d
	djnz l9770h
	ld de,00100h
	ld b,004h
l977fh:
	push bc
	call sub_97d0h
	pop bc
	jr nc,l97bdh
	inc d
	djnz l977fh
	and a
	ret
	ld de,000ffh
	ld b,004h
l9790h:
	push bc
	call sub_97d0h
	pop bc
	jr nc,l97bdh
	dec e
	djnz l9790h
	ld de,00001h
	ld b,004h
l979fh:
	push bc
	call sub_97d0h
	pop bc
	jr nc,l97bdh
	inc e
	djnz l979fh
	and a
	ret
	ld de,000fch
	call sub_97d0h
	jr nc,l97bdh
	ld de,00004h
	call sub_97d0h
	jr nc,l97bdh
	and a
	ret
l97bdh:
	call sub_9353h
	ld a,(0cb03h)
	add a,e
	ld (0cb03h),a
	ld a,(0cb05h)
	add a,d
	ld (0cb05h),a
	scf
	ret
sub_97d0h:
	push de
	call sub_97d6h
	pop de
	ret
sub_97d6h:
	ld a,(0cb03h)
	add a,e
	ld e,a
	ld a,(0cb05h)
	add a,d
	ld d,a
	ld b,000h
	ld a,(0cb00h)
	cp 002h
	jr nz,l97eah
	inc b
l97eah:
	ld a,(0cb0eh)
	jp 07ef6h
sub_97f0h:
	call sub_9353h
	ld a,(0ca8fh)
	or a
	ret z
l97f8h:
	dec a
	call 0424dh

jt_97fc_start:
	defw 0980ch
	defw 09824h
	defw 09831h
	defw 09838h
sub_9804h:
	defw 053cdh
jt_97fc_end:
	sub e
	ld a,(0cb0eh)
	jr l97f8h
	ld a,(0cb00h)
	cp 002h
	ld a,(0cb03h)
	jr z,l981eh
	and 0f8h
	add a,007h
	ld (0cb03h),a
	ret
l981eh:
	and 0f8h
	add a,005h
	jr l982dh
	ld a,(0cb03h)
	sub 004h
	and 0f8h
	add a,007h
l982dh:
	ld (0cb03h),a
	ret
	ld a,(0cb05h)
	add a,006h
	jr l983bh
	ld a,(0cb05h)
l983bh:
	and 0f8h
	ld (0cb05h),a
	ret
l9841h:
	ld hl,0cb1ah
	ld (hl),004h
	ld hl,0cb15h
	ld a,(0ca07h)
	and 00fh
	jr z,l9852h
	ld (hl),001h
l9852h:
	dec (hl)
	ret nz
	ld a,(0cb0ah)
	ld hl,0988ah
	call 04248h
	ld hl,0cb15h
	ld (hl),a
	ld a,(0cb13h)
	inc a
	and 003h
	ld (0cb13h),a
	ld a,(0cb13h)
	ld hl,l9888h
	call 04248h
	ld (0cb14h),a
	or a
	jr z,l987ch
	cp 002h
	ret nz
l987ch:
	ld a,(0cb00h)
	cp 009h
	ret nz
	call 0af05h
	jp 06ac6h
l9888h:
	nop
	ld bc,00102h
	inc b
	dec b
	dec b
	ld b,00ah
	ld bc,0073ah
	jp z,00fe6h
	jr nz,l98a9h
	ld hl,0cb18h
	ld a,(0cb0fh)
	or a
	jr z,l98a5h
	ld (hl),001h
	ret
l98a5h:
	dec (hl)
	ret nz
	ld (hl),003h
l98a9h:
	ld b,0f8h
	ld hl,0cb17h
	ld a,(hl)
	cp 00dh
	jr nc,l98b5h
	ld b,008h
l98b5h:
	add a,b
	ld (hl),a
	ret
l98b8h:
	ld b,001h
	call sub_990eh
	jr l98c2h
	call sub_98f0h
l98c2h:
	ld hl,l9915h
	ld a,b
	add a,a
	add a,b
	call 0423eh
	ld de,0cb00h
	ldi
	ldi
	ld a,(hl)
	ld (0cb0ah),a
	ld a,(0cb21h)
	cp 00ah
	jr z,l98ebh
	cp 00bh
	jr z,l98ebh
	cp 002h
	ret nz
	ld a,(0cb35h)
	ld (0cb01h),a
	ret
l98ebh:
	xor a
	ld (0cb16h),a
	ret
sub_98f0h:
	ld b,006h
	ld a,(0cb20h)
	cp 005h
	ret z
	dec b
	ld a,(0cb21h)
	cp 002h
	ret z
	dec b
	cp 00ah
	ret z
	dec b
	cp 00bh
	ret z
	dec b
	ld a,(0cb31h)
	or a
	ret nz
	dec b
sub_990eh:
	ld a,(0cb35h)
	or a
	ret nz
	dec b
	ret
l9915h:
	nop
	nop
	nop
	ld bc,00001h
	ld (bc),a
	ld (bc),a
	ld bc,00a09h
	nop
	ld a,(bc)
	dec bc
	rlca
	ld c,000h
	nop
	rlca
	ld bc,0cd00h
	ld (07899h),a
	ld (0cb35h),a
	ret
	ld b,001h
	ld a,(0cb20h)
	dec a
	ret z
	dec a
	ret z
	sub 003h
	ret z
	dec a
	ret z
	dec b
	ret
	call sub_995eh
	push hl
	call sub_9976h
	pop de
	jr nc,l995bh
	call sub_8b98h
	call sub_9955h
	jp 0af05h
sub_9955h:
	jp nc,06a19h
	jp 06acah
l995bh:
	jp 06a15h
sub_995eh:
	ld hl,l9980h
	ld a,(0cb0eh)
	dec a
	add a,a
	call 0423eh
	ld a,(0cb03h)
	add a,(hl)
	ld e,a
	inc hl
	ld a,(0cb05h)
	add a,(hl)
	ld d,a
	ex de,hl
	ret
sub_9976h:
	ld a,(0cb0eh)
	dec a
	jp z,07f3dh
	jp 07f88h
l9980h:
	jp po,00200h
	cp 0e7h
	or 0e7h
	ld a,(bc)
	ld hl,0ca8dh
	ld a,(hl)
	or a
	jr z,l9997h
	ld a,(0cb29h)
	cp 020h
	ret nz
	ld (hl),000h
l9997h:
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(0ca41h)
	or a
	ret nz
	call 04206h
	call sub_99aah
	jp 040f0h
sub_99aah:
	ld a,(0cb0eh)
	cp 003h
	ret nc
	ld hl,0be4bh
	ld a,(0ca76h)
	or a
	jr nz,l99c6h
	call sub_9a5bh
	ret c
	ld a,(0ca4ah)
	ld hl,0baa8h
	call 043f6h
l99c6h:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call sub_99e3h
	pop hl
	ld a,(0cb00h)
	cp 00bh
	ret z
	ld a,(0ca76h)
	or a
	ld a,006h
	jr z,l99deh
	inc a
l99deh:
	call 0423eh
	jr l99c6h
sub_99e3h:
	ld a,(0ca76h)
	or a
	jr z,l99ech
	cp (hl)
	ret nz
	inc hl
l99ech:
	ld a,(0ca4bh)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	ld (0cb2fh),a
	inc hl
	ld a,(hl)
	or a
	ld a,(0cb03h)
	jr z,l9a00h
	cp (hl)
	ret c
l9a00h:
	ld e,(hl)
	inc hl
	sub 008h
	jr nc,l9a07h
	xor a
l9a07h:
	cp (hl)
	ret nc
	ld d,(hl)
	ld a,(0cb28h)
	or a
	jr nz,l9a25h
	ld a,(0cb03h)
	sub 020h
	jr nc,l9a18h
	xor a
l9a18h:
	cp e
	ld a,(0cb0eh)
	jr c,l9a22h
	dec a
	ret nz
	jr l9a25h
l9a22h:
	cp 002h
	ret nz
l9a25h:
	inc hl
	ld a,(hl)
	inc hl
	sub (hl)
	ld b,a
	ld a,(0cb05h)
	cp b
	ret c
	ld a,b
	add a,(hl)
	add a,(hl)
	ld b,a
	ld a,(0cb05h)
	cp b
	ret nc
	ld (0cb2ah),de
	ld a,00bh
	ld (0cb00h),a
	ld a,002h
	ld (0cb01h),a
	xor a
	ld (0cb50h),a
	ld (0cb16h),a
	ld a,(hl)
	cp 008h
	ret nc
	xor a
	ld (0cb04h),a
	dec hl
	ld a,(hl)
	ld (0cb05h),a
	ret
sub_9a5bh:
	ld hl,0be92h
l9a5eh:
	ld a,(hl)
	cp 0ffh
	jr z,l9a94h
	push hl
	call sub_9a6fh
	pop hl
	ret c
	ld de,00006h
	add hl,de
	jr l9a5eh
sub_9a6fh:
	ld a,(0ca4ah)
	cp (hl)
	jr nz,l9a94h
	inc hl
	ld a,(0ca4bh)
	cp (hl)
	jr nz,l9a94h
	inc hl
	ld a,(0cb03h)
	cp (hl)
	jr c,l9a94h
	inc hl
	cp (hl)
	jr nc,l9a94h
	inc hl
	ld a,(0cb05h)
	cp (hl)
	jr c,l9a94h
	inc hl
	cp (hl)
	jr nc,l9a94h
	scf
	ret
l9a94h:
	and a
	ret
	call 041a0h
	call 0a14dh
	call 0a2aah
	call 0a139h
	jp 040f0h
	ld a,(0ca4ah)
	cp 006h
	ret nz
	call sub_9ab4h
	call sub_9ad3h
	jp l9b60h
sub_9ab4h:
	ld hl,0caaah
	ld a,(hl)
	or a
	jr z,l9ac4h
	ld a,(0ca07h)
	and 030h
	ret z
	ld (hl),000h
	ret
l9ac4h:
	ld a,(0ca08h)
	and 020h
	ret z
	ld a,(0ca07h)
	and 010h
	ret z
	ld (hl),001h
	ret
sub_9ad3h:
	ld hl,0cb3fh
	ld a,(hl)
	push af
	call sub_9af3h
	pop bc
	push bc
	call sub_9b31h
	pop bc
	ld a,(0cb3fh)
	or a
	jr z,l9aedh
	call sub_9ba4h
	jp l956bh
l9aedh:
	ld a,b
	or a
	ret z
	jp l98b8h
sub_9af3h:
	xor a
	ld (hl),a
	ld a,(0ca41h)
	or a
	ret nz
	ld a,(0ca76h)
	or a
	ret nz
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(0ca4bh)
	cp 007h
	ret z
	cp 010h
	ret z
	call sub_935bh
	call 07f69h
	ld hl,0cb3fh
	cp 090h
	ret c
	cp 0b4h
	jr c,l9b27h
	cp 0b8h
	ret c
	cp 0dch
	ret nc
	ld a,002h
	jr l9b29h
l9b27h:
	ld a,001h
l9b29h:
	ld (hl),a
	ld a,(0caaah)
	or a
	ret z
	inc (hl)
	ret
sub_9b31h:
	ld a,(0cb3fh)
	cp 002h
	jr c,l9b47h
	cp b
	ret z
	ccf
	ret nc
	ld a,001h
	ld (0cae2h),a
	call 07048h
	jp 0431eh
l9b47h:
	dec b
	dec b
	ld a,001h
	cp b
	ret nc
	call 04309h
	ld a,(0cac4h)
	ld (0cac5h),a
	ld a,040h
	ld (0cae6h),a
	xor a
	ld (0cae2h),a
	ret
l9b60h:
	ld hl,0ca98h
	ld a,(0cb3fh)
	cp 002h
	jr c,l9ba1h
	dec (hl)
	ret nz
	ld (hl),010h
	ld hl,0cac5h
	ld a,(hl)
	or a
	jr z,l9b7ah
	dec (hl)
	dec (hl)
	jp 0431eh
l9b7ah:
	call sub_9b80h
	jp 04288h
sub_9b80h:
	ld hl,0ca53h
	dec (hl)
	dec (hl)
	ld a,(hl)
	cp 0f0h
	jr c,l9b8ch
	xor a
	ld (hl),a
l9b8ch:
	ld a,(0ca53h)
	or a
	ret nz
	call sub_8bb8h
	ld a,(0ca53h)
	or a
	ret nz
	ld a,01bh
	ld (0cb00h),a
	jp 06ba0h
l9ba1h:
	ld (hl),010h
	ret
sub_9ba4h:
	call sub_8ae7h
	ld a,(0cb3fh)
	or a
	ret z
	ld de,00400h
	ld a,(0cb21h)
	cp 006h
	jr z,l9bbeh
	ld a,(0cb3fh)
	dec a
	jr nz,l9bbeh
	ld d,002h
l9bbeh:
	ld a,(0ca8fh)
	or a
	ret z
	dec a
	call 0424dh

jt_9bc7_start:
	defw 09bcfh
	defw 09bd2h
	defw 09bd5h
	defw 09bd8h
jt_9bc7_end:
	call 04442h
	jp sub_9339h
	call 04442h
	jp sub_9341h
sub_9bdbh:
	call 041a0h
	call 0a387h
	jp 040f0h
l9be4h:
	ld a,(0caa0h)
	or a
	ret z
	push de
	ld hl,0e0ach
	ld de,0e0afh
	ld bc,0002dh
	lddr
	pop de
	ld hl,0e080h
	ld (hl),e
	inc hl
	ld (hl),d
	inc hl
	ld a,(0cb0eh)
	ld (hl),a
	ret
	ld a,(0ca76h)
	cp 038h
	jr nz,l9c12h
	ld hl,0bd9bh
	ld a,(0ca4bh)
	dec a
	jr z,l9c27h
l9c12h:
	ld a,(0ca4ah)
	cp 012h
	ld hl,0bd7dh
	jr z,l9c22h
	ld hl,0bd8eh
	cp 013h
	ret nz
l9c22h:
	ld a,(0ca76h)
	or a
	ret nz
l9c27h:
	xor a
	ld (0e25eh),a
	call 041a0h
	call sub_9cf4h
	call 040f0h
	ld a,(0e25eh)
	or a
	ret z
	bit 1,a
	call nz,sub_9c5eh
	ld a,(0e25eh)
	rra
	ret nc
	ld a,(0cb21h)
	cp 020h
	jr nz,l9c50h
	ld a,(0cab6h)
	or a
	jr z,l9c65h
l9c50h:
	ld a,013h
	ld (0cb00h),a
	ld a,(0cb35h)
	and 001h
	ld (0cb01h),a
	ret
sub_9c5eh:
	xor a
	ld (0cb80h),a
	jp 06c6bh
l9c65h:
	call 06aceh
	call sub_9c9ch
	call sub_9cdah
	call sub_9c7ch
	ld hl,0d7d8h
	set 6,(hl)
	ld hl,0d7dfh
	res 3,(hl)
	ret
sub_9c7ch:
	ld hl,0d6b4h
	ld a,(hl)
	or a
	ret z
	push hl
	ld a,(0cb21h)
	call 0beb7h
	ld a,(0cb21h)
	call 0beb2h
	pop hl
	ret nc
	xor a
	ld (hl),a
	ld (0cb21h),a
	ld hl,0d8a4h
	jp sub_9319h
sub_9c9ch:
	push bc
	push de
	ld a,b
	and 00fh
	or a
	call z,sub_9ccdh
	push af
	call sub_9cb8h
	pop af
	add a,070h
	call 040f0h
	call 0b0d3h
	call 041a0h
	pop de
	pop bc
	ret
sub_9cb8h:
	cp 003h
	ret nc
	or a
	jr nz,l9cc4h
	ld hl,0d7deh
l9cc1h:
	set 0,(hl)
	ret
l9cc4h:
	ld hl,0d7e4h
	dec a
	jr nz,l9cc1h
	set 1,(hl)
	ret
sub_9ccdh:
	push hl
	ld hl,0d7f1h
	res 7,(hl)
	ld hl,0d7d8h
	set 5,(hl)
	pop hl
	ret
sub_9cdah:
	ld a,b
	rra
	rra
	rra
	rra
	and 00fh
	ld hl,0bd1bh
	call 041a0h
	call 043f6h
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	call 05094h
	jp 040f0h
sub_9cf4h:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(0ca4bh)
	cp (hl)
	jr nz,l9d2fh
	inc hl
	ld b,(hl)
	push bc
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	push de
	call sub_9d36h
	pop de
	pop bc
	ld hl,0e25eh
	ld a,(hl)
	or a
	jr z,l9d2fh
	ld a,b
	and 00fh
	add a,070h
	push bc
	push de
	call 040f0h
	call 0b0feh
	call 041a0h
	pop de
	pop bc
	pop hl
	ld hl,0e25eh
	ld a,(hl)
	ld (hl),000h
	ret nz
	ld (hl),a
	ret
l9d2fh:
	pop hl
	ld de,00004h
	add hl,de
	jr sub_9cf4h
sub_9d36h:
	ld a,b
	rra
	rra
	rra
	rra
	and 00fh
	cp 003h
	jr c,l9d43h
	sub 003h
l9d43h:
	add a,a
	ld hl,l9da2h
	call 0423eh
	push hl
	push de
	ld a,(0cb03h)
	ld (0d8f0h),a
	ld a,(0cb05h)
	ld (0d8f1h),a
	ld b,001h
	call sub_9d7ah
	pop de
	pop hl
	ld a,(0cb80h)
	cp 008h
	ret nz
	ld a,(0cb83h)
	ld (0d8f0h),a
	ld a,(0cb85h)
	ld (0d8f1h),a
	ld a,(0e25eh)
	or a
	ld b,002h
	jr z,sub_9d7ah
	inc b
sub_9d7ah:
	ld a,(0d8f0h)
	cp e
	ret c
	ld a,(0d8f1h)
	add a,002h
	cp d
	ret c
	call sub_9d9ah
	ld a,(0d8f0h)
	cp e
	ret nc
	ld a,(0d8f1h)
	sub 002h
	cp d
	ret nc
	ld a,b
	ld (0e25eh),a
	ret
sub_9d9ah:
	ld a,e
	add a,(hl)
	ld e,a
	inc hl
	ld a,d
	add a,(hl)
	ld d,a
	ret
l9da2h:
	jr nz,$+42
	jr nz,l9dc6h
	jr $+34
	call 041a0h
	call 0a330h
	jp 040f0h
sub_9db1h:
	call 06e0dh
	call 041a0h
	call 0a3c8h
	jp 040f0h
	ld b,000h
	ld a,(0ffa7h)
	cp 0c9h
	jr z,l9dc7h
l9dc6h:
	inc b
l9dc7h:
	ld a,(0c38ah)
	inc a
	jr z,l9dcfh
	set 1,b
l9dcfh:
	ld a,b
	ld (0c38bh),a
	ret
	ld bc,00400h
	ld hl,EXPTBL
l9ddah:
	push bc
	push hl
	ld a,(hl)
	bit 7,a
	jr nz,l9de7h
	ld a,c
	call sub_9e07h
	jr l9deah
l9de7h:
	call sub_9df7h
l9deah:
	pop hl
	pop bc
	ret c
	inc hl
	inc c
	djnz l9ddah
	ld a,0ffh
	ld (0c38ah),a
	ret
sub_9df7h:
	and 080h
	or c
	ld b,004h
l9dfch:
	push bc
	call sub_9e07h
	pop bc
	ret c
	add a,004h
	djnz l9dfch
	ret
sub_9e07h:
	ld (0c38ah),a
	ld hl,04010h
	call RDSLT
	cp 059h
	jr nz,l9e26h
	ld hl,04011h
	ld a,(0c38ah)
	call RDSLT
	cp 05ah
	jr nz,l9e26h
	ld a,(0c38ah)
	scf
	ret
l9e26h:
	ld a,(0c38ah)
	and a
	ret
	ld d,001h
	call 04be4h
	call 07206h
	call sub_8502h
	call 04276h
	call 04459h
	call 04606h
	call sub_82a2h
	call 04bech
	call 06ee9h
	call sub_85c2h
	ld hl,00701h
	ld (0ca50h),hl
	ld hl,0ca89h
	ld (hl),002h
	ld hl,0d7f1h
	set 7,(hl)
	ld hl,00000h
	ld (0ca5fh),hl
	xor a
	ld (0ca42h),a
	ld (0ca4ah),a
	ld (0caadh),a
	ld (0ca22h),a
	inc a
	ld (0cabah),a
	ld a,01ch
	ld (0e20bh),a
	ld a,005h
	ld (0ca7ah),a
	call 06f78h
	call sub_8c0ch
	call 0b0adh
	call sub_9e94h
	call 052d2h
	ld hl,l8a80h
	ld (0c702h),hl
	jp 04365h
sub_9e94h:
	ld a,(0ca97h)
	or a
	call z,sub_85b0h
	ld hl,0ffffh
	ld (0ca20h),hl
	xor a
	ld (0c68eh),a
	dec a
	ld (0d44ah),a
	ld hl,0d8d8h
	ld bc,00007h
	call 04236h
	call sub_8fb6h
	call sub_8ac6h
	call sub_8ad7h
	call sub_9ee5h
	call sub_9f02h
	call sub_9f23h
	call sub_9f50h
	call sub_9f65h
	call sub_8c04h
	call 04266h
	call 051cah
	call 05ba1h
	call sub_804eh
	call 05db3h
	call 05d9dh
	call 05afeh
	jp l8c14h
sub_9ee5h:
	ld a,(0d66ch)
	or a
	ret z
	ld hl,0ca7bh
	ld a,(0d7d7h)
	bit 5,a
	jr nz,l9efdh
	ld (hl),001h
	inc hl
	ld (hl),080h
	inc hl
	ld (hl),000h
	ret
l9efdh:
	ld (hl),003h
	jp l8af7h
sub_9f02h:
	ld a,(0d670h)
	or a
	ret z
	ld hl,0ca90h
	ld a,(0d7d7h)
	bit 3,a
	jr z,l9f18h
	ld b,004h
	ld de,00100h
	jr l9f1dh
l9f18h:
	ld b,001h
	ld de,00100h
l9f1dh:
	ld (hl),b
	inc hl
	ld (hl),e
	inc hl
	ld (hl),d
	ret
sub_9f23h:
	ld a,(0d674h)
	or a
	ret z
	ld hl,0ca89h
	ld a,(0d7d4h)
	bit 2,a
	jr nz,l9f47h
	bit 3,a
	jr nz,l9f3eh
	ld (hl),002h
	ld hl,0ca8ch
	ld (hl),010h
	ret
l9f3eh:
	ld (hl),000h
	ld hl,04000h
	ld (0ca8ah),hl
	ret
l9f47h:
	ld (hl),004h
	ld hl,00200h
	ld (0ca8ah),hl
	ret
sub_9f50h:
	ld a,(0d7d5h)
	bit 2,a
	ret nz
	bit 3,a
	ret z
	ld hl,0cb39h
	ld (hl),001h
	ld hl,00080h
	ld (0cb3ah),hl
	ret
sub_9f65h:
	ld hl,0d7feh
	ld a,(0d7deh)
	rra
	jr nc,l9f70h
	set 7,(hl)
l9f70h:
	ld a,(0d7e4h)
	rra
	jr nc,l9f78h
	set 5,(hl)
l9f78h:
	rra
	ret nc
	set 6,(hl)
	ret
	ld a,(0ca41h)
	or a
	ret nz
	ld hl,0d4f5h
	ld a,(0cb3fh)
	cp 002h
	jr c,l9f8eh
	ld a,002h
l9f8eh:
	cp (hl)
	ret z
	ld (hl),a
	jp 06ccah
	ld a,(0cb39h)
	or a
	ret z
	ld a,(0ca5fh)
	or a
	ret nz
	ld a,(0cb0fh)
	or a
	ret z
	ld a,(0cb3ch)
	or a
	ret nz
	ld a,(0cb3fh)
	or a
	jr nz,l9fd6h
	ld a,(0cb51h)
	dec a
	jr z,l9fddh
	ld hl,(0cb3ah)
	dec hl
	ld (0cb3ah),hl
	ld a,l
	or h
	ret nz
	ld hl,00100h
	ld (0cb3ah),hl
	ld hl,0cb51h
	inc (hl)
	ld a,(0cb03h)
	ld e,a
	ld a,(0cb05h)
	ld d,a
	call 079abh
	jp 06a8fh
l9fd6h:
	ld hl,00004h
	ld (0cb3ah),hl
	ret
l9fddh:
	call 0af05h
	ld hl,0cb51h
	ld (hl),000h
	ret
sub_9fe6h:
	ld a,(0cb00h)
	cp 014h
	ret z
	ld hl,0cb3dh
	ld a,(hl)
	or a
	ret nz
	inc (hl)
	inc hl
	ld (hl),010h
	ret
	ld hl,0cb3dh
	ld a,(hl)
	or a
	ret z
	inc hl
	dec (hl)
	ret nz

; --- bank 3 @ A000h ---

	dec hl
	ld (hl),000h
	ret
	ld b,b
	ld h,b
	dec c
	add hl,de
	jr $+32
	inc de
	jr $+33
	rrca
	cp 040h
	ld (hl),b
	dec e
	dec bc
	jr nz,la024h
	ret p
	ld d,019h
	dec bc
	ld c,0feh
	ld b,b
	add a,b
	rrca
	jr $+16
	rst 38h
	ld hl,(00006h)
la024h:
	inc h
	inc l
	ld c,h
	ld a,001h
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	ld b,a
	xor a
	ld c,h
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	rla
	jr nc,la07fh
	ld a,(0ca1ch)
	and a
	ret z
	ld c,h
	ld a,(0ffe7h)
	and 0fdh
	out (c),a
	ld a,088h
	out (c),a
	ld a,01fh
	out (c),a
	ld a,082h
	out (c),a
	ld c,h
	ld a,(0ca01h)
	sub 002h
	cp 003h
	ld a,(0fff6h)
	ld b,a
	jr nc,la06bh
	xor a
	ld b,008h
la06bh:
	out (c),a
	ld a,097h
	out (c),a
	ld a,0b4h
	add a,b
	jr nz,la077h
	inc a
la077h:
	out (c),a
	ld a,093h
	out (c),a
	xor a
	ret
la07fh:
	ld a,b
	rra
	ccf
	ret c
	ld a,(0ca1ch)
	and a
	jr z,la0b4h
la089h:
	ld c,h
	ld a,002h
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	bit 5,a
	jr z,la089h
	ld c,h
	ld a,(0ffe7h)
	or 002h
	out (c),a
	ld a,088h
	out (c),a
	ld a,03fh
	out (c),a
	ld a,082h
	out (c),a
	xor a
	out (c),a
	ld a,097h
	out (c),a
la0b4h:
	scf
	ret
	di
	call 0c2a0h
	jr nc,la0c1h
	call RDVDP
	ei
	ret
la0c1h:
	ld a,(0cac0h)
	and a
	jr nz,la0e5h
	ld hl,0ca18h
	ld a,(hl)
	and a
	jr z,la0cfh
	dec (hl)
la0cfh:
	ld hl,(0cb63h)
	ld a,l
	or h
	jr z,la0dah
	dec hl
	ld (0cb63h),hl
la0dah:
	ld hl,(0caf7h)
	ld a,h
	or l
	jr z,la0e2h
	dec hl
la0e2h:
	ld (0caf7h),hl
la0e5h:
	ld hl,0ca06h
	ld a,(hl)
	and a
	jr nz,la146h
	inc (hl)
	ld a,010h
	ld (05000h),a
	inc a
	ld (07000h),a
	inc a
	ld (09000h),a
	inc a
	ld (laffeh+2),a
	ei
	call 04006h
	di
	xor a
	ld (0ca06h),a
	di
	ld hl,0c380h
	ld a,(hl)
	ld (05000h),a
	inc hl
	ld a,(hl)
	ld (07000h),a
	inc hl
	ld a,(hl)
	ld (09000h),a
	inc hl
	ld a,(hl)
	ld (laffeh+2),a
	ld hl,0ca05h
	ld a,(hl)
	and a
	jr nz,la146h
	inc (hl)
	ei
	ld a,03fh
	ld (laffeh+2),a
	ld (0c383h),a
	call 0b800h
	ld a,003h
	ld (laffeh+2),a
	ld (0c383h),a
	jr c,la142h
	call 08045h
	call 0728eh
la142h:
	xor a
	ld (0ca05h),a
la146h:
	call RDVDP
	ei
	ret
	di
	push hl
	push de
	push bc
	push ix
	push af
	ld a,010h
	ld (05000h),a
	inc a
	ld (07000h),a
	inc a
	ld (09000h),a
	inc a
	ld (laffeh+2),a
	pop af
	push af
	call 04003h
	ld hl,0c380h
	ld a,(hl)
	ld (05000h),a
	inc hl
	ld a,(hl)
	ld (07000h),a
	inc hl
	ld a,(hl)
	ld (09000h),a
	inc hl
	ld a,(hl)
	ld (laffeh+2),a
	pop af
	pop ix
	pop bc
	pop de
	pop hl
	ei
	ret
	di
	push hl
	push de
	push bc
	push af
	ld a,010h
	ld (05000h),a
	inc a
	ld (07000h),a
	inc a
	ld (09000h),a
	inc a
	ld (laffeh+2),a
	call 04000h
	ld hl,0c380h
	ld a,(hl)
	ld (05000h),a
	inc hl
	ld a,(hl)
	ld (07000h),a
	inc hl
	ld a,(hl)
	ld (09000h),a
	inc hl
	ld a,(hl)
	ld (laffeh+2),a
	pop af
	pop bc
	pop de
	pop hl
	ei
	ret
	xor a
	ld (0ca58h),a
	inc a
	ld (0cb1ah),a
	ld (0cb15h),a
	ld (0cb1eh),a
	xor a
	call sub_a3a8h
	ld hl,00303h
	ld (0cb0dh),hl
	ld a,020h
	ld (0cb29h),a
	ld a,080h
	ld (0cb26h),a
	ret
	call sub_a20bh
	ld a,(0cb00h)
	cp 014h
	ret z
	cp 01bh
	ret nc
	ld a,(0cb21h)
	cp 002h
	ret z
	call 08bfch
	call 0642ch
	call 09aa5h
	call 09f7dh
	call 09f94h
	call 09ff7h
	call 09c02h
	call sub_ae4ah
	jp 09a96h
sub_a20bh:
	ld a,(0cb3ch)
	or a
	ret nz
	ld a,(0cb00h)
	call 0424dh

jt_a216_start:
	defw 0a276h
	defw 0a302h
	defw 0a3bdh
	defw 0a549h
	defw 0a301h
	defw 0a560h
	defw 0a5dfh
	defw 0a5f5h
	defw 0a5fch
	defw 0a61bh
	defw 0a634h
	defw 0a6aeh
	defw 0a9a4h
	defw 0a9d5h
	defw 0a9edh
	defw 0ab2bh
	defw 0ab3dh
	defw 0a931h
	defw 0a977h
	defw 0abafh
	defw 0ac48h
	defw 0acaeh
	defw 0acd8h
	defw 0ad47h
	defw 0ad58h
	defw 08b90h
	defw 0abdah
	defw 0a250h
	defw 0a260h
jt_a216_end:
	ld a,0e0h
	ld (0dc10h),a
	ld hl,0012ch
	ld (0cb63h),hl
	ld hl,0cb00h
	inc (hl)
	ret
	ld a,0e0h
	ld (0dc10h),a
	ld hl,(0cb63h)
	ld a,h
	or l
	ret nz
	xor a
	ld hl,0cb58h
	ld (hl),a
	ld (0ca40h),a
	jp 06a0dh
	ld a,(0ca58h)
	or a
	ret nz
	call sub_a29bh
	jp c,la388h
	ld a,(0cb16h)
	or a
	jp nz,la34ah
	ld a,(0ca07h)
	and 010h
	jp nz,la56ch
	ld a,(0ca07h)
	and 020h
	jp nz,la360h
	jp la34ah
sub_a29bh:
	ld a,(0d820h)
	cp 008h
	jr nz,la2b0h
	ld a,(0ca4bh)
	cp 005h
	jr nz,la2b0h
	ld a,(0d821h)
	cp 00fh
	jr c,la2c8h
la2b0h:
	ld a,(0ca4ah)
	cp 012h
	jr nz,la2cah
	ld a,(0ca4bh)
	cp 00ch
	jr z,la2c8h
	cp 002h
	jr nz,la2cah
	ld a,(0d8aah)
	or a
	jr z,la2cah
la2c8h:
	or a
	ret
la2cah:
	ld a,(0ca76h)
	cp 026h
	jr nz,la2d3h
	or a
	ret
la2d3h:
	ld a,(0d43bh)
	or a
	jr z,la2e0h
	ld a,(0d7d9h)
	rla
	rla
	ccf
	ret nc
la2e0h:
	ld a,(0cb3fh)
	or a
	ret nz
	ld a,(0cb37h)
	or a
	ret nz
	ld a,(0caa0h)
	or a
	ret nz
	ld a,(0cb4bh)
	or a
	ret nz
	ld a,(0ca08h)
	and 020h
	ret z
	ld a,(0ca07h)
	and 010h
	ret z
	scf
	ret
	call sub_a29bh
	jp c,la388h
	ld a,(0cb16h)
	or a
	jr nz,la33ch
	ld a,(0cb3fh)
	or a
	jr z,la31ah
	ld a,(0caaah)
	or a
	jr nz,la33ch
la31ah:
	ld a,(0ca08h)
	and 010h
	jr z,la33ch
	ld a,(0cb37h)
	or a
	jr z,la32eh
	ld a,(0cb29h)
	cp 00bh
	jr c,la33ch
la32eh:
	ld a,001h
	ld (0cb15h),a
	ld (0cb13h),a
	call 0986ah
	jp lae63h
la33ch:
	xor a
	ld (0d750h),a
	ld (0d751h),a
	ld a,(0ca07h)
	and 020h
	jr nz,la360h
la34ah:
	ld a,(0cb80h)
	cp 006h
	jr z,la35dh
	call 0889dh
	call 0936eh
	call 09402h
	call sub_ad60h
la35dh:
	jp 0ada6h
la360h:
	ld a,(0cb20h)
	cp 007h
	ret z
	ld a,(0cb0eh)
	add a,008h
	ld (0cb17h),a
	ld a,004h
	ld (0cb1dh),a
	ld a,003h
	call sub_a3a8h
	ld a,(0e220h)
	or a
	call z,09942h
	call sub_ae14h
	call 08bc8h
	jp 08bd0h
la388h:
	xor a
	ld (0cb2eh),a
	inc a
	ld (0cb31h),a
	call sub_a3afh
	ld a,002h
	call sub_a3a8h
	ld a,004h
	ld (0cb1eh),a
	ld a,001h
	ld (0cb0ah),a
	call sub_ae04h
	jp 06a3ch
sub_a3a8h:
	ld hl,0cb00h
	ld (hl),a
	inc l
	ld (hl),a
	ret
sub_a3afh:
	ld a,001h
	ld (0cb16h),a
	ld a,(0cb0eh)
	add a,004h
	ld (0cb17h),a
	ret
	ld a,(0cb4bh)
	or a
	jp nz,la4c5h
	ld a,(0ca4ah)
	cp 012h
	jr nz,la3d0h
	cp 00ch
	jp z,la4c5h
la3d0h:
	ld a,(0ca07h)
	and 030h
	jp nz,la4c5h
	ld a,(0cb2eh)
	call 0424dh

jt_a3de_start:
	defw 0a3e6h
	defw 0a3f0h
	defw 0a465h
	defw 0a506h
jt_a3de_end:
	ld hl,0cb1eh
	dec (hl)
	ret nz
sub_a3ebh:
	ld hl,0cb2eh
	inc (hl)
	ret
	call 09375h
	call sub_a3afh
	ld a,(0cb0eh)
	dec a
	ld hl,la45ah
	call 0423eh
	ld a,(0ca08h)
	and (hl)
	ret z
	call 09988h
	ld a,(0cb00h)
	cp 00bh
	jr z,la453h
	ld b,002h
	call sub_a45eh
	ret c
	call sub_a3ebh
	ld b,003h
	call sub_a45eh
	jr c,la447h
	ld b,004h
	call sub_a45eh
	jr c,la447h
	ld a,(0cb0eh)
	cp 003h
	jr nc,la43bh
	ld b,005h
	call sub_a45eh
	jr c,la447h
	ld b,006h
	call sub_a45eh
	jr c,la447h
la43bh:
	call la453h
	ld b,007h
	call 07eeeh
	ret nc
	jp la49bh
la447h:
	call sub_a3ebh
	call 09353h
	ld a,003h
	ld (0cb18h),a
	ret
la453h:
	xor a
	ld (0cb16h),a
	jp 0986ah
la45ah:
	ld bc,00402h
	ex af,af'
sub_a45eh:
	call 07eeeh
	ret c
	jp 08bb0h
	call 0936eh
	ld a,(0cb0eh)
	ld hl,0cb0dh
	cp (hl)
	jr nz,la487h
	call 09402h
	call sub_a53ah
	call 09988h
	ld a,(0ca41h)
	or a
	ret nz
	ld hl,0cb30h
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
la487h:
	ld hl,0cb2eh
	ld (hl),000h
	ld a,(0cb00h)
	cp 00bh
	ret z
	call sub_a3afh
	ld a,004h
	ld (0cb1eh),a
	ret
la49bh:
	ld hl,la4bdh
	call 09353h
	ld a,(0cb0eh)
	dec a
	add a,a
	call 0423eh
	ld a,(0cb03h)
	add a,(hl)
	and 0fch
	ld (0cb03h),a
	inc hl
	ld a,(0cb05h)
	add a,(hl)
	and 0fch
	ld (0cb05h),a
	ret
la4bdh:
	nop
	nop
	djnz la4c1h
la4c1h:
	nop
	ret m
	nop
	ex af,af'
la4c5h:
	ld a,(0ca9bh)
	or a
	jr nz,la4e7h
	ld a,(0ca8dh)
	or a
	jr nz,la4d6h
	ld a,(0cb29h)
	or a
	ret z
la4d6h:
	ld a,(0ca64h)
	or a
	ret nz
	ld a,(0ca76h)
	cp 039h
	jr nz,la4e7h
	ld a,(0ca4bh)
	or a
	ret nz
la4e7h:
	xor a
	ld (0cb31h),a
	call sub_a3afh
	ld a,004h
	ld (0cb1eh),a
	ld a,005h
	ld (0cb00h),a
	dec a
	ld (0cb01h),a
	xor a
	ld (0cb28h),a
	ld a,020h
	ld (0cb29h),a
	ret
	call 09375h
	ld a,(0cb0eh)
	ld hl,0cb0dh
	cp (hl)
	jr z,la518h
	ld hl,0cb2eh
	ld (hl),001h
	ret
la518h:
	call 09448h
	call sub_a53ah
	ld b,002h
	call sub_a45eh
	ret nc
	ld a,(0cb0eh)
	cp 003h
	jr nc,la537h
	ld a,(0cb03h)
	sub 002h
	and 0f8h
	add a,007h
	ld (0cb03h),a
la537h:
	jp la487h
sub_a53ah:
	ld a,(0ca65h)
	or a
	ret z
	ld b,0b0h
	ld hl,0cb03h
	ld a,(hl)
	cp b
	ret c
	ld (hl),b
	ret
	ld hl,0cb1dh
	dec (hl)
	ret nz
	ld a,(0cb75h)
	cp 002h
	jr nz,la55ah
	ld a,001h
	ld (0cb76h),a
la55ah:
	call 079b4h
	jp 098bfh
	ld hl,0cb1eh
	dec (hl)
	ret nz
	xor a
	ld (0cb16h),a
	jp 098bfh
la56ch:
	ld a,(0e040h)
	or a
	ret nz
	ld a,(0cb3ch)
	or a
	ret nz
	call lae63h
	ld a,(0d752h)
	or a
	ret z
	ld a,(0cb20h)
	cp 007h
	jr z,la5ceh
	cp 008h
	jr z,la5ceh
	cp 00bh
	jr z,la5ceh
	cp 009h
	jr z,la5ceh
	cp 00ch
	jr z,la5bdh
	ld a,(0cb80h)
	cp 003h
	jr z,la5adh
	cp 007h
	jr z,la5adh
	ld a,(0cb60h)
	or a
	jr nz,la5ceh
	ld a,(0cb61h)
	or a
	jr nz,la5ceh
	ret
la5adh:
	ld a,008h
	call sub_a3a8h
	ld a,001h
	ld (0cb17h),a
	ld a,004h
	ld (0cb25h),a
	ret
la5bdh:
	ld a,(0cb0eh)
	add a,008h
	ld (0cb17h),a
	ld hl,0cb00h
	ld (hl),018h
	inc l
	ld (hl),003h
	ret
la5ceh:
	call sub_a3afh
	ld a,004h
	ld (0cb1eh),a
	ld (0cb01h),a
	ld a,006h
	ld (0cb00h),a
	ret
	ld hl,0cb1eh
	dec (hl)
	ret nz
	xor a
	ld hl,00000h
	ld (0cb00h),hl
	ld (0cb16h),a
	ld hl,0cb60h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
	xor a
	ld (0cb16h),a
	jp lae63h
	ld hl,0cb25h
	ld a,(hl)
	or a
	jr z,la613h
	dec (hl)
	cp 002h
	ret nz
	ld hl,0cb81h
	inc (hl)
	ld a,002h
	ld (0cb17h),a
	jp 06a29h
la613h:
	xor a
	ld (0cb01h),a
	ld (0cb00h),a
	ret
	call sub_a68bh
	call la34ah
	ld hl,0cabch
	ld a,(0cb0fh)
	or a
	jr z,la631h
	ld a,(hl)
	or a
	ret nz
	inc (hl)
	jp 06ac6h
la631h:
	ld (hl),000h
	ret
	call sub_a68bh
	call la34ah
	ld a,(0ca5fh)
	or a
	ret nz
	call sub_a66ch
	ret c
	ld hl,0caf0h
	ld a,(hl)
	or a
	jr z,la64eh
	ld (hl),000h
	jr la65bh
la64eh:
	ld a,(0ca4ah)
	cp 00ah
	jr nz,la65bh
	ld a,(0ca4bh)
	cp 009h
	ret z
la65bh:
	call 09da8h
	ret nc
	ld hl,0cb04h
	ld (hl),000h
	inc hl
	ld (hl),a
	ld a,016h
	ld (0cb00h),a
	ret
sub_a66ch:
	ld a,(0ca4ah)
	cp 009h
	jr nz,la67ch
	ld a,(0d7dch)
	bit 1,a
	jr z,la689h
	scf
	ret
la67ch:
	cp 00bh
	jr nz,la689h
	ld a,(0d7d6h)
	bit 2,a
	jr nz,la689h
	scf
	ret
la689h:
	and a
	ret
sub_a68bh:
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld a,(0ca4bh)
	cp 00bh
	jr z,la6a3h
	cp 00ch
	jr z,la6a3h
	cp 010h
	jr z,la6a3h
	cp 011h
	ret nz
la6a3h:
	ld a,(0cb35h)
	call sub_a3a8h
	xor a
	ld (0cb0ah),a
	ret
	xor a
	ld (0cb16h),a
	ld a,(0ca41h)
	or a
	jr z,la6bdh
	ld a,001h
	ld (0cb50h),a
la6bdh:
	ld a,(0cb50h)
	or a
	jr z,la6cfh
	ld a,(0cb32h)
	or a
	jr z,la6cfh
	call 09364h
	jp la7e0h
la6cfh:
	ld a,(0cb0eh)
	dec a
	ld b,01ch
	jr z,la6d8h
	inc b
la6d8h:
	ld a,(0cb29h)
	cp b
	jr c,la6ffh
	ld a,(0ca08h)
	and 030h
	jr z,la6ffh
	ld a,(0cb0eh)
	dec a
	jr nz,la6f9h
	ld a,(0cb29h)
	cp 01fh
	jr nc,la6f9h
	ld hl,0cb03h
	ld a,(hl)
	sub 003h
	ld (hl),a
la6f9h:
	call sub_a881h
	jp la4e7h
la6ffh:
	call 0936eh
	call 09402h
	call sub_a713h
	call sub_a97eh
	call sub_a82fh
	call sub_a8a4h
	jr la72ah
sub_a713h:
	call sub_a746h
	ld a,(0ca41h)
	or a
	jp nz,la7b8h
	call sub_a76fh
	ret c
	ld a,(0cb00h)
	cp 00bh
	ret nz
	jp la7e9h
la72ah:
	ld a,(0ca08h)
	and 003h
	ret nz
	ld a,(0ca08h)
	and 00ch
	ret z
	ld hl,0cb28h
	ld a,(hl)
	or a
	jp z,la7cdh
	inc l
	ld a,(hl)
	cp 01ch
	ret c
	jp la7cdh
sub_a746h:
	ld b,009h
	ld a,(0ca4ah)
	or a
	jr z,la753h
	ld b,000h
	cp 009h
	ret nz
la753h:
	ld a,(0ca4bh)
	cp b
	ret nz
	ld a,(0cb0eh)
	dec a
	ret nz
	ld a,(0cb03h)
	cp 03ch
	ret nc
	ld a,001h
	ld (0ca41h),a
	ld hl,sub_beffh+1
	ld (0cb02h),hl
	ret
sub_a76fh:
	ld a,(0cb2fh)
	call 0424dh

jt_a775_start:
	defw 0a779h
	defw 0a787h
jt_a775_end:
	ld hl,(0cb2ah)
	ld a,(0cb03h)
	cp l
	jr c,la7b8h
	cp h
	jr nc,la7aeh
	and a
	ret
	ld hl,(0cb2ah)
	ld a,(0cb03h)
	sub 01ah
	jr nz,la792h
	xor a
la792h:
	cp l
	jr c,la79dh
	ld a,(0cb03h)
	cp h
	jr nc,la7aeh
	and a
	ret
la79dh:
	ld a,l
	add a,01ah
	ld h,a
	ld l,000h
	ld (0cb02h),hl
	ld bc,00200h
	call 09367h
	scf
	ret
la7aeh:
	sub h
	cp 008h
	jr nc,la7b8h
	call 09364h
	scf
	ret
la7b8h:
	call la7e0h
	ld a,(0ca4ah)
	or a
	ret nz
	ld a,(0ca4bh)
	cp 006h
	ret nz
	ld hl,0d7d0h
	res 5,(hl)
	scf
	ret
la7cdh:
	call 09364h
	call la7e0h
	ld a,(0cb0eh)
	dec a
	ret nz
	ld hl,0cb03h
	ld a,(hl)
	sub 004h
	ld (hl),a
	ret
la7e0h:
	ld a,002h
	call sub_a3a8h
	ld (0cb2eh),a
	ret
la7e9h:
	ld hl,(0cb2ah)
	ld a,(0cb03h)
	sub 020h
	jr nc,la7f4h
	xor a
la7f4h:
	sub l
	jr nc,la80fh
	neg
	cp 020h
	jr c,la802h
	ld bc,00020h
	jr la82ch
la802h:
	ld c,a
	ld a,(0cb2fh)
	dec a
	jr nz,la80bh
	ld c,000h
la80bh:
	ld b,002h
	jr la82ch
la80fh:
	ld a,h
	sub 020h
	ld b,a
	ld a,(0cb03h)
	sub b
	jr c,la829h
	jr z,la829h
	cp 020h
	jr c,la824h
	ld bc,00020h
	jr la82ch
la824h:
	ld c,a
	ld b,001h
	jr la82ch
la829h:
	ld bc,00100h
la82ch:
	jp 09367h
sub_a82fh:
	call sub_a88ah
	ret c
	ld a,(0ca41h)
	or a
	ret nz
	ld a,(0cb28h)
	or a
	jr z,la857h
	dec a
	ld a,(0cb0eh)
	jr nz,la84fh
	cp 002h
	ret nz
	ld a,(0cb29h)
	cp 00fh
	ret c
	jr la857h
la84fh:
	dec a
	ret nz
	ld a,(0cb29h)
	cp 010h
	ret c
la857h:
	ld b,001h
	call 07eeeh
	ret nc
	call 09804h
	ld a,(0cb0eh)
	cp 001h
	jr nz,la86fh
	ld a,(0cb03h)
	sub 010h
	ld (0cb03h),a
la86fh:
	ld a,001h
	ld (0cb0fh),a
	inc a
	ld (0cb00h),a
	ld (0cb2eh),a
	call sub_a881h
	jp la487h
sub_a881h:
	call 09364h
	xor a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	ret
sub_a88ah:
	ld a,(0ca4ah)
	or a
	jr nz,la899h
	ld a,(0ca4bh)
	cp 007h
	jr z,la8a2h
la897h:
	and a
	ret
la899h:
	cp 009h
	jr nz,la897h
	ld a,(0ca4bh)
	or a
	ret nz
la8a2h:
	scf
	ret
sub_a8a4h:
	ld a,(0ca4ah)
	cp 001h
	jr z,la8b2h
	cp 003h
	jr z,la8b2h
	cp 004h
	ret nz
la8b2h:
	ld a,(0ca50h)
	cp 005h
	ret nz
	ld a,(0ca51h)
	cp 008h
	ret nz
	ld a,(0cb03h)
	cp 038h
	ret nc
	ld a,(0cb0eh)
	cp 001h
	ret nz
	ld a,(0ca4ah)
	cp 002h
	ld a,001h
	jr c,la8d5h
	ld a,002h
la8d5h:
	ld (0cb5ah),a
	ld hl,0cb0dh
	ld a,002h
	ld (hl),a
	inc l
	ld (hl),a
	xor a
	ld (0e230h),a
	ld hl,0ce00h
	ld bc,005ffh
	call 04236h
	call 059efh
	call 04d2bh
	ld a,(0ca42h)
	call 04452h
	call 08511h
	call 08281h
	ld hl,0ca4ch
	ld (hl),000h
	inc hl
	ld (hl),001h
	ld hl,08050h
	ld de,08eb4h
	call 055b1h
	call 09364h
	ld hl,0cb02h
	xor a
	ld (hl),a
	inc hl
	ld (hl),020h
	inc hl
	ld (hl),a
	inc hl
	ld (hl),064h
	ld hl,0cb00h
	ld (hl),011h
	inc hl
	ld (hl),002h
	call 07cbbh
	call 06b12h
	jp 06ae2h
	ld a,002h
	ld (0cb01h),a
	ld hl,0cb03h
	ld a,(hl)
	add a,004h
	ld (hl),a
	cp 0beh
	ret c
	ld a,(0cb5ah)
	dec a
	jr z,la94ch
	ld (0cb5ah),a
	ld (hl),020h
	ret
la94ch:
	ld (hl),050h
	inc hl
	inc hl
	ld (hl),090h
	ld hl,0cb00h
	inc (hl)
	inc hl
	ld (hl),000h
	ld a,(0ca4ah)
	cp 013h
	jr z,la972h
	ld a,005h
	ld (0ca50h),a
	ld a,008h
	ld (0ca51h),a
	ld a,006h
	call 059a7h
	jp 06a3ch
la972h:
	ld a,012h
	jp 059a7h
	xor a
	ld (0cb31h),a
	jp 098b8h
sub_a97eh:
	ld a,(0ca4ah)
	or a
	ret nz
	ld a,(0ca4bh)
	cp 007h
	ret nz
	ld a,(0cb03h)
	cp 01ah
	ret c
	ld a,(0cb0eh)
	cp 002h
	ret nz
	ld a,00ch
	ld (0cb00h),a
	xor a
	ld (0cb01h),a
	ld (0cb02h),a
	jp 09364h
	ld a,001h
	ld (0cb14h),a
	ld a,(0cb03h)
	add a,006h
	ld (0cb03h),a
	cp 04ch
	ret c
	ld a,04ch
	ld (0cb03h),a
	ld a,00dh
	ld (0cb00h),a
	ld a,001h
	ld (0cb16h),a
	ld a,006h
	ld (0cb17h),a
	ld a,004h
	ld (0cb01h),a
	ld a,008h
	ld (0cb2ch),a
	jp 06a3ch
	ld hl,0cb2ch
	dec (hl)
	ret nz
	xor a
	ld (0cb16h),a
	ld (0cb17h),a
	ld (0cb31h),a
	ld (0cb0ah),a
	ld a,(0cb35h)
	jp sub_a3a8h
	ld hl,0cb53h
	ld a,(hl)
	or a
	jr z,la9f9h
	dec (hl)
	jp z,laacfh
	ret
la9f9h:
	ld hl,0e256h
	ld a,(0ca08h)
	and 00fh
	ret z
	ld b,a
	call sub_aa76h
	ret c
	ld a,(hl)
	or a
	ret nz
	ld a,030h
	ld (0cb53h),a
	ld a,b
	ld e,001h
	ld bc,00001h
	rra
	jr c,laa28h
	inc e
	ld c,0ffh
	rra
	jr c,laa28h
	inc e
	ld bc,0ff00h
	rra
	jr c,laa28h
	inc e
	ld b,001h
laa28h:
	ld a,(hl)
	cp e
	ret z
	ld a,e
	push de
	push bc
	call 07da9h
	pop bc
	pop de
	jp z,06c77h
	cp 081h
	jp nc,06c77h
	push af
	ld a,001h
	ld (0cb62h),a
	pop af
	ld hl,0e256h
	ld (hl),e
	call sub_ab20h
	push bc
	ld a,00dh
	ld (0cb01h),a
	call 04266h
	call 045d7h
	call 045f1h
	call sub_ab10h
	pop bc
	call 057f2h
	ld a,(0ca4bh)
	push af
	call 07bf1h
	call 07de2h
	pop af
	ld (0ca4bh),a
	call sub_aa8eh
	call 04606h
	jp 06afah
sub_aa76h:
	and 001h
	ret z
	ld a,(0ca4ah)
	or a
	jr z,laa85h
	cp 009h
	jr z,laa8ch
	or a
	ret
laa85h:
	ld a,(0ca4bh)
	cp 007h
	ccf
	ret
laa8ch:
	scf
	ret
sub_aa8eh:
	ld hl,0105fh
	call sub_aac3h
	ld hl,0985fh
	call sub_aac3h
	ld hl,02830h
	call sub_aac3h
	ld hl,08030h
	call sub_aac3h
	ld hl,0288eh
	call sub_aac3h
	ld hl,0808eh
	call sub_aac3h
	ld hl,02630h
	ld bc,00260h
	call sub_aac6h
	ld hl,09830h
	ld bc,00260h
	jr sub_aac6h
sub_aac3h:
	ld bc,01802h
sub_aac6h:
	ld a,(0ca42h)
	ld d,a
	ld a,077h
	jp 046ffh
laacfh:
	ld hl,0e256h
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	ld (0cb62h),a
	ld hl,(0ca70h)
	ld (0ca50h),hl
	call 045f1h
	call 04266h
	call 045d7h
	call sub_ab10h
	call 057e9h
	call sub_b4e0h
	call sub_b5b5h
	ld a,(0cb35h)
	or a
	ld b,000h
	jr z,laafeh
	inc b
laafeh:
	ld a,b
	ld (0cb01h),a
	ld a,030h
	ld (0cb53h),a
	call 07de2h
	call 04650h
	jp 04606h
sub_ab10h:
	ld a,(0ca76h)
	cp 026h
	ret nz
	call 06f78h
	ld a,(0cb21h)
	dec a
	jp z,08587h
sub_ab20h:
	ld a,(0ca70h)
	add a,c
	ld c,a
	ld a,(0ca71h)
	add a,b
	ld b,a
	ret
	call 09430h
	ld a,(0cb03h)
	ld h,078h
	cp h
	ret c
	ld l,000h
	ld (0cb02h),hl
	jp 098bfh
	ld a,(0cb21h)
	cp 00ah
	jr z,lab49h
	cp 00bh
	call nz,sub_ab9bh
lab49h:
	call sub_ab4fh
	jp lab65h
sub_ab4fh:
	ld hl,0cb03h
	inc (hl)
	inc (hl)
	ld hl,0cb05h
	dec (hl)
	dec (hl)
	ld a,(hl)
	cp 010h
	ret nc
	ld hl,0cb00h
	ld (hl),01bh
	jp 06ba0h
lab65h:
	ld a,(0cb03h)
	cp 0d6h
	jr nc,lab95h
	sub 0b7h
	ret c
	cp 020h
	jr c,lab74h
	xor a
lab74h:
	ld b,a
	ld a,020h
	sub b
	ld c,a
	call sub_ab81h
	ld b,002h
	jp 09367h
sub_ab81h:
	ld a,(0cb21h)
	cp 00ah
	jr z,lab90h
	cp 00bh
	ret nz
	ld a,c
	sub 010h
	ld c,a
	ret
lab90h:
	ld a,c
	sub 008h
	ld c,a
	ret
lab95h:
	ld bc,00200h
	jp 09367h
sub_ab9bh:
	ld b,003h
sub_ab9dh:
	ld a,(0ca03h)
	and b
	ret nz
	ld hl,0cb0eh
	ld a,(hl)
	inc a
	cp 005h
	jr c,labadh
	ld a,001h
labadh:
	ld (hl),a
	ret
	call 06c6bh
	call sub_ab9bh
	ld a,(0cb29h)
	or a
	jr z,labcch
	ld a,(0ca03h)
	rra
	ret c
	ld hl,0cb28h
	ld (hl),002h
	inc hl
	dec (hl)
	ld hl,0cb03h
	inc (hl)
	ret
labcch:
	ld hl,001e4h
labcfh:
	ld (0cb63h),hl
	ld hl,0cb00h
	ld (hl),01ch
	jp 06ba0h
	ld a,(0cb29h)
	or a
	jr z,labf3h
	ld hl,0cb28h
	ld (hl),002h
	inc hl
	ld a,(hl)
	sub 002h
	jr nc,labech
	xor a
labech:
	ld (hl),a
	ld hl,0cb03h
	inc (hl)
	inc (hl)
	ret
labf3h:
	ld a,(0ca4ah)
	cp 011h
	ld hl,00108h
	jr nz,labcfh
	ld hl,0018ch
	jr labcfh
lac02h:
	ld a,(0cb00h)
	cp 014h
	ret z
	ld a,0e0h
	ld (0dc10h),a
	ld hl,0cb40h
	ld (hl),040h
	inc hl
	xor a
	ld (hl),a
	ld (0cb28h),a
	ld (0cb01h),a
	ld (0cb16h),a
	ld a,014h
	ld (0cb00h),a
	ld a,002h
	ld (0cb0eh),a
	ld a,020h
	ld (0cb29h),a
	ld a,(0dfd8h)
	or a
	jr z,lac42h
	xor a
	ld (0dfd8h),a
	ld hl,0dc58h
	ld bc,0000fh
	ld a,0e0h
	call 04237h
lac42h:
	call 06f78h
	jp 06ba0h
	ld a,0e0h
	ld (0dc10h),a
	ld a,(0cb41h)
	call 0424dh

jt_ac53_start:
	defw 0ac59h
	defw 0ac7eh
	defw 0ac9dh
jt_ac53_end:
	ld b,00fh
	call sub_ab9dh
	ld hl,0cb40h
	dec (hl)
	ret nz
	ld (hl),020h
	ld a,004h
	ld (0cb01h),a
	ld a,001h
	ld (0cb16h),a
	ld a,006h
	ld (0cb17h),a
	ld a,002h
	ld (0cb0eh),a
lac79h:
	ld hl,0cb41h
	inc (hl)
	ret
	ld hl,0cb40h
	dec (hl)
	ret nz
	ld (hl),010h
	ld a,002h
	ld (0cb01h),a
	xor a
	ld (0cb16h),a
	ld a,(0cb3fh)
	or a
	jr nz,lac9bh
	ld hl,0cb03h
	ld a,(hl)
	add a,010h
	ld (hl),a
lac9bh:
	jr lac79h
	ld hl,0cb40h
	dec (hl)
	ret nz
	ld hl,00090h
	ld (0cb63h),hl
	ld hl,0cb00h
	ld (hl),01ch
	ret
	call 09430h
	ld a,(0cb03h)
	cp 0b8h
	jr nc,lacc8h
	ld hl,0b800h
	ld (0cb02h),hl
	xor a
	ld (0cb28h),a
	call 098bfh
	jp 05afeh
lacc8h:
	ld a,(0cb03h)
	sub 0c0h
	ret c
	ld b,a
	ld a,020h
	sub b
	ld c,a
	ld b,002h
	jp 09367h
	ld a,(0ca5fh)
	or a
	call nz,079a3h
	ld hl,0cb03h
	dec (hl)
	call sub_ad32h
	ld hl,0caa7h
	ld a,(0cb03h)
	cp (hl)
	ret nc
	ld a,(0caa5h)
	or a
	jr z,lad10h
	cp 004h
	jr z,lad2ah
	ld a,006h
	ld (0ca01h),a
	xor a
	ld (0e1f1h),a
	inc a
	ld (0e1f0h),a
lad05h:
	call 09364h
	ld a,00ah
	ld (0cb00h),a
	jp 05afeh
lad10h:
	ld hl,0ca50h
	ld (hl),002h
	inc hl
	ld (hl),008h
	ld a,00bh
	call 059a7h
	ld hl,09f00h
	ld (0cb02h),hl
	ld h,068h
	ld (0cb04h),hl
	jr lad05h
lad2ah:
	ld hl,02f00h
	ld (0cb02h),hl
	jr lad05h
sub_ad32h:
	ld a,(hl)
	ld hl,0caa6h
	sub (hl)
	ret nc
	ld b,a
	ld a,020h
	add a,b
	bit 7,a
	jr z,lad41h
	xor a
lad41h:
	ld c,a
	ld b,001h
	jp 09367h
	ld hl,0cb42h
	ld a,(hl)
	or a
	jp z,09430h
	xor a
	ld (hl),a
	inc a
	ld (0cb14h),a
	jp 098bfh
	ld a,(0cb44h)
	or a
	ret nz
	jp 098bfh
sub_ad60h:
	ld a,(0cb80h)
	or a
	ret nz
	ld a,(0cb20h)
	or a
	ret z
	cp 003h
	jr z,lad76h
	cp 00ah
	ret nz
	ld hl,0ad9eh
	jr lad79h
lad76h:
	ld hl,lad96h
lad79h:
	ld a,(0cb0eh)
	dec a
	add a,a
	call 0423eh
	ld a,(0cb03h)
	add a,(hl)
	ld (0cb22h),a
	inc hl
	ld a,(0cb05h)
	add a,(hl)
	ld (0cb23h),a
	ld a,001h
lad92h:
	ld (0cb5ch),a
	ret
lad96h:
	or b
	ret m
	jr nz,lad92h
	ret pe
	ret nz
	ret pe
	jr nc,$-54
	ret m
	ex af,af'
	ret m
	ret p
	ret c
	ret p
	jr $+60
	ret m
	rst 18h
	or a
	ret nz
	ld a,(0cb21h)
	dec a
	ret nz
	ld a,(0cb16h)
	or a
	ret nz
	ld a,(0cb00h)
	cp 014h
	jr z,sub_ae04h
	ld a,(0cb3fh)
	or a
	jr nz,sub_ae04h
	ld a,(0cb37h)
	or a
	jr nz,sub_ae04h
	call 08b68h
	jr nc,sub_ae04h
	ld hl,0cb26h
	dec (hl)
	jr z,sub_ae04h
	ld a,(hl)
	cp 060h
	jr z,lade9h
	cp 040h
	jr z,ladf4h
	cp 030h
	jr z,ladf8h
	cp 020h
	jr z,ladf4h
	cp 010h
	jr z,ladf8h
	ret
lade9h:
	ld a,001h
	ld (0cb27h),a
	ld a,009h
	ld (0cb01h),a
	ret
ladf4h:
	ld a,002h
	jr ladfah
ladf8h:
	ld a,003h
ladfah:
	ld (0cb27h),a
	ld a,(0cb00h)
	ld (0cb01h),a
	ret
sub_ae04h:
	ld a,(0cb00h)
	ld (0cb01h),a
	ld a,080h
	ld (0cb26h),a
	xor a
	ld (0cb27h),a
	ret
sub_ae14h:
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld a,(0ca4bh)
	cp 00eh
	ret nz
	ld a,(0cb03h)
	cp 028h
	ret c
	cp 030h
	ret nc
	ld a,(0cb0eh)
	dec a
	ret nz
	ld a,(0cb05h)
	cp 0a8h
	ret c
	cp 0b0h
	ret nc
	ld hl,0e1c0h
	ld a,(hl)
	or a
	jr z,lae42h
	ld (hl),002h
	jr lae47h
lae42h:
	ld (hl),001h
	call 08abeh
lae47h:
	jp 06c33h
sub_ae4ah:
	ld hl,0cb32h
	ld (hl),000h
	ld b,007h
	ld a,(0cb28h)
	or a
	ret z
	dec a
	jr z,lae5bh
	ld b,006h
lae5bh:
	ld a,(0cb29h)
	cp b
	ret nc
	ld (hl),001h
	ret
lae63h:
	xor a
	ld (0d752h),a
	call sub_ae9bh
	ld a,(0d752h)
	or a
	ret z
	call sub_ae8bh
	ld a,(0cb20h)
	cp 00ch
	ret z
	cp 005h
	ret z
	ld b,a
	ld a,(0cb75h)
	cp 002h
	ret z
	ld a,(0cb55h)
	or a
	ret nz
	ld a,b
	jp lbe60h
sub_ae8bh:
	ld hl,0cb52h
	ld (hl),000h
	ld a,(0cb20h)
	cp 002h
	ret c
	cp 00ch
	ret z
	ld (hl),a
	ret
sub_ae9bh:
	ld a,(0cb16h)
	or a
	ret nz
	ld a,(0cb20h)
	or a
	ret z
	ld a,(0cb20h)
	cp 006h
	jr nz,laeb2h
	ld a,(0df80h)
	and 07fh
	ret nz
laeb2h:
	ld a,(0cb3fh)
	cp 002h
	jp nc,06c77h
	ld a,(0cb20h)
	cp 00ch
	jr z,laee9h
	ld b,a
	ld a,(0cb55h)
	or a
	jr nz,laee9h
	ld a,(0cb75h)
	cp 002h
	jr z,laeech
	ld a,b
	call sub_be42h
	jr nc,laee9h
	ld a,(0cb20h)
	cp 003h
	jp nc,06c77h
	dec a
	jr nz,laee6h
	ld a,(0ca07h)
	and 010h
	ret z
laee6h:
	jp 06afah
laee9h:
	jp 07ff0h
laeech:
	ld a,001h
	ld (0cb76h),a
	jr laee6h
	push ix
	ld a,(0ca5fh)
	and a
	push af
	call z,sub_af12h
	pop af
	dec a
	call z,079bch
	pop ix
	ret
sub_af05h:
	push ix
	ld a,(0ca5fh)
	cp 002h
	call c,sub_af12h
	pop ix
	ret
sub_af12h:
	ld a,004h
	ld (0d446h),a
	ret
	call sub_af27h
	call sub_af5ch
	call sub_af73h
	call 08b2fh
	jp 08b60h
sub_af27h:
	ld ix,0cb80h
	ld b,006h
laf2dh:
	push bc
	ld a,(ix+000h)
	or a
	call nz,sub_af3eh
	ld de,00010h
	add ix,de
	pop bc
	djnz laf2dh
	ret
sub_af3eh:
	call 07ff9h
	call sub_af8ah
	call sub_b007h
	ld a,(ix+000h)
	or a
	ret z
	cp 003h
	jp z,lafeeh
	cp 007h
	jp z,lafeeh
	cp 005h
	ret z
	jp lafddh
sub_af5ch:
	ld ix,0cc00h
	ld b,008h
laf62h:
	push bc
	ld a,(ix+000h)
	or a
	call nz,08b80h
	ld de,00010h
	add ix,de
	pop bc
	djnz laf62h
	ret
sub_af73h:
	ld ix,0cc80h
	ld b,010h
laf79h:
	push bc
	ld a,(ix+000h)
	or a
	call nz,08b88h
	ld de,00008h
	add ix,de
	pop bc
	djnz laf79h
	ret
sub_af8ah:
	call sub_afb5h
	ret nc
	ld e,(ix+002h)
	ld d,(ix+003h)
	ld l,(ix+006h)
	ld h,(ix+007h)
	add hl,de
	ld (ix+002h),l
	ld (ix+003h),h
	ld e,(ix+004h)
	ld d,(ix+005h)
	ld l,(ix+008h)
	ld h,(ix+009h)
	add hl,de
	ld (ix+004h),l
	ld (ix+005h),h
	ret
sub_afb5h:
	ld a,(ix+000h)
	cp 003h
	jr z,lafd6h
	cp 004h
	jr z,lafd6h
	cp 007h
	jr z,lafd6h
	cp 008h
	jr z,lafcah
	scf
	ret
lafcah:
	ld a,(ix+00dh)
	or a
	ccf
	ret z
	xor a
	ld (ix+00dh),a
	and a
	ret
lafd6h:
	ld a,(ix+001h)
	or a
	ret z
	scf
	ret
lafddh:
	ld a,(ix+003h)
	cp 0b8h
	jp nc,lb096h
	ld a,(ix+005h)
	cp 0b8h
	jp nc,lb096h
	ret
lafeeh:
	ld a,(0cb22h)
	cp 0b8h
	jr c,laffeh
	ld a,(ix+003h)
	cp 0b8h
	jp nc,lb096h
	ret
laffeh:
	ld a,(ix+005h)
	cp 0c0h
	jp nc,lb096h
	ret
sub_b007h:
	call 0b07fh
	ret nc
	ld a,(0ca4ah)
	cp 003h
	jr nz,lb029h
	ld a,(0ca4bh)
	cp 006h
	jr nz,lb029h
	ld a,(0cb03h)
	sub 026h
	cp 084h
	ret c
	ld a,(0cb05h)
	sub 010h
	cp 098h
	ret c
lb029h:
	call sub_b045h
	call 07f88h
	ret nc
	ld b,(ix+000h)
	call sub_b0a4h
	ld a,b
	cp 006h
	ret nz
	ld l,(ix+003h)
	ld h,(ix+005h)
	ld c,000h
	jp lb1bah
sub_b045h:
	ld a,(ix+000h)
	cp 006h
	jr z,lb053h
	ld l,(ix+003h)
	ld h,(ix+005h)
	ret
lb053h:
	ld hl,lb077h
	ld a,(ix+00bh)
	dec a
	add a,a
	call 0423eh
	ld a,(ix+003h)
	add a,(hl)
	cp 0c0h
	jr c,lb068h
	ld a,0b8h
lb068h:
	ld b,a
	inc hl
	ld a,(ix+005h)
	add a,(hl)
	cp 0c0h
	jr c,lb074h
	ld a,0b8h
lb074h:
	ld h,a
	ld l,b
	ret
lb077h:
	nop
	inc b
	djnz $+6
	inc b
	nop
	inc b
	djnz $-33
	ld a,(hl)
	nop
	cp 008h
	jr z,lb094h
	cp 003h
	jr z,lb094h
	cp 007h
	jr z,lb094h
	cp 005h
	jr z,lb094h
	scf
	ret
lb094h:
	or a
	ret
lb096h:
	ld a,(ix+000h)
	cp 008h
	jr nz,sub_b0a4h
	call 06a6bh
	xor a
	ld (0d44fh),a
sub_b0a4h:
	xor a
	ld (ix+000h),a
	ld hl,0cb52h
	ld (hl),a
	ret
	ld de,0d7d0h
	ld hl,lb0b9h
	ld bc,00015h
	ldir
	ret
lb0b9h:
	ld hl,0e648h
	ld c,b
	nop
	inc bc
	ld de,00001h
	ld b,c
	nop
	inc e
	rst 18h
	rst 38h
	cp 0fbh
	ld l,d
	ld b,c
	pop bc
	add a,d
	inc b
sub_b0ceh:
	ld hl,0d8d8h
	jr lb0d6h
sub_b0d3h:
	ld hl,0d7f0h
lb0d6h:
	call sub_b0e1h
	or (hl)
	ld (hl),a
	ret
	ld hl,0d7d0h
	jr lb0d6h
sub_b0e1h:
	ld b,a
	rra
	rra
	rra
	and 01fh
	ld e,a
	ld d,000h
	add hl,de
	ld a,b
	and 007h
	or a
	ld a,080h
	ret z
lb0f2h:
	rrca
	djnz lb0f2h
	ret
	ld hl,0d7d0h
lb0f9h:
	call sub_b0e1h
	and (hl)
	ret
	ld hl,0d7f0h
	jr lb0f9h
	ld hl,0d8d8h
	jr lb0f9h
	ld a,(0ca97h)
	or a
	jr nz,lb113h
	ld hl,0d7bbh
	ld (hl),000h
lb113h:
	call 06361h
	ld a,(0ca9ch)
	or a
	ret z
	xor a
	jp lb11fh
lb11fh:
	push af
	call sub_b1a3h
	pop af
	ld hl,0e1e8h
	ld (hl),001h
	inc l
	ld (hl),a
	inc l
	ld (hl),000h
	inc l
	ld (hl),00eh
	ret
	ld hl,0e1e8h
	ld a,(hl)
	or a
	ret z
	inc hl
	ld a,(hl)
	or a
	jr nz,lb178h
	call sub_b152h
	ld a,(0ca97h)
	or a
	ret nz
	ld a,(0ca09h)
	and 008h
	ret z
	ld hl,0d7bbh
	ld (hl),001h
	jr lb19ah
sub_b152h:
	ld a,(0e1ebh)
	or a
	jr z,sub_b1a3h
	inc l
	dec (hl)
	ld a,(hl)
	and 003h
	jr nz,sub_b1a3h
	ld a,(hl)
	rra
	bit 3,a
	jr z,sub_b1a3h
	bit 1,a
	jr nz,sub_b1a3h
	push af
	call 07030h
	pop af
	and 001h
	ret nz
	ld hl,0e1ebh
	dec (hl)
	jp 06a64h
lb178h:
	ld a,(0e1ebh)
	or a
	jr z,sub_b1a3h
	inc l
	dec (hl)
	ld a,(hl)
	rra
	and 007h
	cp 004h
	jr nc,sub_b1a3h
	push hl
	push af
	call 0702bh
	pop af
	pop hl
	ld a,(hl)
	rra
	ret c
	and 007h
	cp 003h
	jp z,06c5bh
	ret
lb19ah:
	call sub_b1a3h
	ld hl,0e1e8h
	ld (hl),000h
	ret
sub_b1a3h:
	ld a,(0ca42h)
	ld d,a
	call sub_b1b0h
	ld a,(0ca42h)
	xor 001h
	ld d,a
sub_b1b0h:
	ld hl,0d000h
	ld bc,02014h
	xor a
	jp 046ffh
lb1bah:
	ld de,(0ca50h)
	ld a,(0ca4ah)
	cp 00ch
	jr z,lb1fdh
	cp 00fh
	jr nz,lb1dfh
	ld a,(0ca4bh)
	or a
	jr nz,lb1dfh
	ld a,h
	cp 048h
	jr c,lb1dfh
	cp 0a0h
	jr nc,lb1dfh
	ld a,l
	cp 060h
	jr nc,lb1dfh
	jr lb1f5h
lb1dfh:
	ld a,(0ca50h)
	cp e
	jr nz,lb1f5h
	ld a,(0ca51h)
	cp d
	jr nz,lb1f5h
	push bc
	push hl
	push de
	call 07f71h
	pop de
	pop hl
	pop bc
	ret c
lb1f5h:
	push ix
	call sub_b206h
	pop ix
	ret
lb1fdh:
	ld a,(0ca4bh)
	cp 004h
	jr c,lb1dfh
	jr lb1f5h
sub_b206h:
	ld ix,0df80h
	ld a,c
	ld b,001h
	or a
	jr z,lb212h
	ld b,008h
lb212h:
	ld a,(ix+000h)
	or a
	jr z,lb222h
	push de
	ld de,00008h
	add ix,de
	pop de
	djnz lb212h
	ret
lb222h:
	call sub_b25ah
	call sub_b230h
	push ix
	call sub_af05h
	pop ix
	ret
sub_b230h:
	ld a,(0ca50h)
	sub (ix+004h)
	jr z,lb247h
	jr nc,lb23ch
	neg
lb23ch:
	cp 002h
	ret nc
	ld a,(0ca51h)
	sub (ix+005h)
	jr z,lb250h
lb247h:
	ld a,(0ca51h)
	sub (ix+005h)
	jp z,06a44h
lb250h:
	jr nc,lb254h
	neg
lb254h:
	cp 002h
	ret nc
	jp 06a48h
sub_b25ah:
	call sub_b26dh
	call sub_b2aeh
	ret nz
	ld a,(ix+007h)
	and 00fh
	ret z
	call sub_b289h
	jp lb3a6h
sub_b26dh:
	ld (ix+000h),001h
	ld (ix+001h),000h
	ld (ix+002h),l
	ld (ix+003h),h
	ld (ix+006h),003h
	ld (ix+007h),c
	ld (ix+004h),e
	ld (ix+005h),d
	ret
sub_b289h:
	call sub_b28fh
	jp 0474dh
sub_b28fh:
	dec b
	ld a,b
	and 004h
	ld a,b
	ld e,090h
	jr z,lb29ah
	ld e,0a0h
lb29ah:
	ld a,b
	and 003h
	rlca
	rlca
	rlca
	rlca
	add a,0c0h
	ld d,a
	ld l,(ix+002h)
	ld h,(ix+003h)
	ld bc,01010h
	ret
sub_b2aeh:
	ld a,(0ca50h)
	cp (ix+004h)
	ret nz
	ld a,(0ca51h)
	cp (ix+005h)
	ret
	ld ix,0df80h
	ld b,008h
lb2c2h:
	ld a,(ix+000h)
	and 07fh
	jr z,lb2ceh
	push bc
	call sub_b2d6h
	pop bc
lb2ceh:
	ld de,00008h
	add ix,de
	djnz lb2c2h
	ret
sub_b2d6h:
	ld a,(0ca41h)
	or a
	jr z,lb2e1h
	ld (ix+000h),000h
	ret
lb2e1h:
	dec (ix+006h)
	jr nz,lb307h
	ld (ix+006h),003h
	ld a,(ix+001h)
	inc a
	cp 003h
	jr nc,lb314h
	ld (ix+001h),a
	ld a,(ix+007h)
	and 00fh
	ret z
	call sub_b2aeh
	ret nz
	push bc
	call sub_b322h
	pop bc
	jp lb3a6h
lb307h:
	ld a,(ix+007h)
	and 00fh
	ret z
	call sub_b2aeh
	ret nz
	jp lb3a6h
lb314h:
	ld (ix+000h),000h
	call sub_b2aeh
	ret nz
	ld a,(ix+007h)
	and 00fh
	ret z
sub_b322h:
	call sub_b28fh
	ex de,hl
	jp 0475ah
	ld ix,0df80h
	ld hl,0dc20h
	ld de,0da80h
	ld b,008h
lb335h:
	ld a,(ix+000h)
	and 07fh
	jr z,lb34dh
	ld a,(ix+007h)
	and 00fh
	jr nz,lb34dh
	call sub_b2aeh
	jr nz,lb34dh
	push bc
	call sub_b357h
	pop bc
lb34dh:
	push de
	ld de,00008h
	add ix,de
	pop de
	djnz lb335h
	ret
sub_b357h:
	call sub_b35ch
	jr lb378h
sub_b35ch:
	push de
	call sub_b36eh
	ld e,(ix+002h)
	ld d,(ix+003h)
	call 05d41h
	call 05d3dh
	pop de
	ret
sub_b36eh:
	ld a,(ix+001h)
	rlca
	rlca
	rlca
	add a,028h
	ld c,a
	ret
lb378h:
	push hl
	call sub_b392h
	push bc
	ld h,d
	ld l,e
	inc de
	ld (hl),b
	ld bc,0000fh
	ldir
	inc de
	inc hl
	pop bc
	ld (hl),c
	ld bc,0000fh
	ldir
	inc de
	pop hl
	ret
sub_b392h:
	ld a,(ix+001h)
	add a,a
	ld hl,lb3a0h
	call 0423eh
	ld b,(hl)
	inc hl
	ld c,(hl)
	ret
lb3a0h:
	rlca
	ld c,e
	ld a,(bc)
	ld c,e
	inc bc
	ld c,h
lb3a6h:
	ld e,(ix+002h)
	ld d,(ix+003h)
	ld a,(ix+001h)
	rlca
	rlca
	rlca
	rlca
	add a,068h
	ld h,a
	ld l,0b0h
	ld bc,01010h
	ld a,(0ca42h)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp 047edh
lb3c7h:
	call sub_b3e8h
	ld a,(0caa0h)
	cp 004h
	jr z,lb3e2h
	ld a,003h
	ld (0e240h),a
	ld a,(0caa0h)
	cp 002h
	ret c
	ld a,003h
	ld (0e248h),a
	ret
lb3e2h:
	ld a,003h
	ld (0dfd8h),a
	ret
sub_b3e8h:
	ld hl,0e080h
	ld a,(0cb03h)
	ld (hl),a
	inc l
	ld a,(0cb05h)
	ld (hl),a
	inc l
	ld a,(0cb0eh)
	ld (hl),a
	ld e,l
	ld d,h
	dec l
	dec l
	inc e
	ld bc,0002dh
	ldir
	ret
	ld a,(0caa0h)
	cp 003h
	jp z,lb4afh
	call sub_b425h
	call sub_b41ah
	ld hl,0dfd8h
	ld de,000c0h
	jr lb420h
sub_b41ah:
	ld hl,0e248h
	ld de,00080h
lb420h:
	ld bc,0e0a4h
	jr lb42eh
sub_b425h:
	ld hl,0e240h
	ld de,00100h
	ld bc,0e08ch
lb42eh:
	ld a,(hl)
	dec a
	jr z,lb439h
	dec a
	jr z,lb457h
	dec a
	jr z,lb441h
	ret
lb439h:
	ld a,007h
	call 0423eh
	xor a
	ld (hl),a
	ret
lb441h:
	ld a,(bc)
	inc l
	inc l
	inc l
	ld (hl),a
	inc bc
	ld a,(bc)
	inc l
	inc l
	ld (hl),a
	inc bc
	ld a,(bc)
	inc l
	ld (hl),a
	inc l
	ld a,(0cb14h)
	and 001h
	ld (hl),a
	ret
lb457h:
	push hl
	inc l
	inc l
	ld c,(hl)
	inc l
	ld b,(hl)
	inc l
	push bc
	ld c,(hl)
	inc l
	ld b,(hl)
	inc l
	ld a,(hl)
	ld l,c
	ld h,b
	pop bc
	call sub_b495h
	pop hl
	cp 003h
	ld a,002h
	jr c,lb473h
	ld a,004h
lb473h:
	push hl
	call 0423eh
	ld (hl),e
	inc l
	ld (hl),d
	pop hl
	ld a,007h
	call 0423eh
lb480h:
	ld a,(0ca03h)
	and 007h
	ret nz
	ld a,(hl)
	xor 001h
	ld (hl),a
	ret
	ld hl,0e247h
	jr lb480h
	ld hl,0e24fh
	jr lb480h
sub_b495h:
	push af
	dec a
	dec a
	jr z,lb4a3h
	dec a
	jr z,lb4a7h
	dec a
	jr z,lb4aah
	call 04442h
lb4a3h:
	ld l,c
	ld h,b
	jr lb4aah
lb4a7h:
	call 04442h
lb4aah:
	add hl,de
	ld d,h
	ld e,l
	pop af
	ret
lb4afh:
	ld a,(0cb0fh)
	or a
	ret nz
	ld a,(0cb0eh)
	cp 003h
	ret nc
	ld (0e24eh),a
	ld (0e246h),a
	ld hl,0e248h
	ld de,00080h
	call lb457h
	ld hl,0e240h
	ld de,000c0h
	jr lb457h
	ld hl,0caa0h
	ld a,(hl)
	or a
	ret z
	cp 003h
	jp nz,lb3c7h
	dec (hl)
	jp lb3c7h
sub_b4e0h:
	call sub_b4e6h
	jp lb563h
sub_b4e6h:
	ld a,(0e240h)
	or a
	ret z
	call sub_b4f6h
	ld a,(0e241h)
	or a
	call nz,sub_b53ch
	ret
sub_b4f6h:
	ld a,(0e241h)
	ld de,0dc70h
	ld hl,0e243h
	ld c,088h
lb501h:
	or a
	jr z,lb558h
	ld a,(hl)
	cp 0c0h
	jr nc,lb558h
	push de
	sub 020h
	ld e,a
	inc l
	inc l
	ld a,(hl)
	sub 008h
	ld d,a
	inc l
	ld b,(hl)
	inc l
	ld a,(hl)
	ld (0d8e5h),a
	ld a,c
lb51bh:
	add a,018h
	djnz lb51bh
	ld c,a
	pop hl
	ld b,002h
lb523h:
	call 05d41h
	call 05d3dh
	ld a,e
	add a,010h
	ld e,a
	ld a,(0d8e5h)
	rra
	ld a,004h
	jr nc,lb537h
	ld a,00ch
lb537h:
	add a,c
	ld c,a
	djnz lb523h
	ret
sub_b53ch:
	ld de,lbb46h+1
	ld a,(0e040h)
	cp 005h
	jr nz,lb549h
	ld de,lbb64h
lb549h:
	ld hl,0dbc0h
	call 06fd5h
	ld hl,0dbe0h
	ld de,lbb5fh
	jp 06fd5h
lb558h:
	ld h,d
	ld l,e
	inc de
	ld (hl),0e0h
	ld bc,0000fh
	ldir
	ret
lb563h:
	ld a,(0e248h)
	or a
	ret z
	call sub_b573h
	ld a,(0e249h)
	or a
	call nz,sub_b581h
	ret
sub_b573h:
	ld a,(0e249h)
	ld de,0dc60h
	ld hl,0e24bh
	ld c,028h
	jp lb501h
sub_b581h:
	ld de,0bb1ah
	ld hl,0db80h
	call 06fd5h
	ld de,0bb2ch
	ld hl,0dba0h
	jp 06fd5h
	ld a,(0dfd8h)
	or a
	ret z
	ld a,(0dfd9h)
	or a
	ret z
	ld a,(0dfdeh)
	dec a
	add a,a
	add a,0e8h
	ld c,a
	ld a,(0dfdfh)
	add a,c
	ld l,a
	ld h,000h
	ld d,001h
	ld e,0feh
	ld a,007h
	jp 047abh
sub_b5b5h:
	ld a,(0dfd8h)
	or a
	ret z
	ld de,0dc58h
	ld a,(0dfd9h)
	or a
	jr z,lb558h
	call sub_b5d8h
	ld de,lbb7fh
	ld hl,0db60h
	call 06fd5h
	ld de,0bb9eh
	ld hl,0db80h
	jp 06fd5h
sub_b5d8h:
	ld a,(0dfdbh)
	cp 0c0h
	jp nc,lb558h
	ex de,hl
	ld a,(0dfdbh)
	sub 020h
	ld e,a
	ld a,(0dfddh)
	sub 008h
	ld d,a
	ld c,0e0h
	call 05d41h
	call 05d3dh
	ld a,e
	add a,010h
	ld e,a
	call 05d3dh
	jp 05d3dh
	ld l,04ch
	jr lb612h
	ld l,00ch
	jr lb612h
	ld a,(0cb03h)
	cp 080h
	ld l,01ch
	jr nc,lb612h
	ld l,07ch
lb612h:
	ld h,004h
	ld a,l
	ld (0caa1h),a
	ld a,h
	ld (0caa2h),a
	ld de,000d8h
	call sub_b633h
	ld a,(0ca1ch)
	and a
	jr z,lb62dh
	ld a,(0d8a5h)
	add a,e
	ld e,a
lb62dh:
	ld a,(0ca42h)
	jp 04767h
sub_b633h:
	ld a,(0d8a8h)
	and a
	ld bc,0b828h
	ret nz
	ld b,0e0h
	ret
	ld hl,0caa1h
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,000d8h
	call sub_b633h
	ld a,(0ca1ch)
	and a
	jr z,lb655h
	ld a,(0d8a5h)
	add a,l
	ld l,a
lb655h:
	call sub_b675h
	xor a
	ld (0d8a8h),a
	ret
	ld hl,0caa1h
	ld e,(hl)
	inc hl
	ld d,(hl)
	push de
	ld h,d
	ld l,e
	ld bc,0c028h
	call 046fah
	pop de
	ld hl,lbed8h
	ld d,0c2h
	ld bc,02228h
sub_b675h:
	ld a,(0ca42h)
	rlca
	rlca
	jp 04767h
	xor a
	ld hl,0e270h
	ld (hl),002h
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),a
	ret
	ld hl,0e270h
	ld (hl),001h
	inc l
	ld c,e
	call sub_b69ah
	inc l
	ld c,d
sub_b69ah:
	call sub_b6abh
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),000h
	inc l
	ld (hl),b
	inc l
	ld (hl),b
	inc l
	ld (hl),0c0h
	ret
sub_b6abh:
	ld a,0c0h
	sub c
	cp c
	jr nc,lb6bah
	ld b,a
	ld a,c
	ld c,b
	call sub_b6c1h
	ld a,001h
	ret
lb6bah:
	call sub_b6c1h
	ld a,b
	ld b,001h
	ret
sub_b6c1h:
	ld b,000h
lb6c3h:
	inc b
	sub c
	jr nz,lb6c3h
	ret
	ld a,(0e270h)
	dec a
	jp z,lb7a1h
	ld a,(0e274h)
	ld hl,0e275h
	and (hl)
	cp 003h
	jp z,lb7dch
	ld hl,0e273h
	ld a,(hl)
	add a,004h
	ld (hl),a
	cp 0c0h
	jr c,lb6e8h
	ld (hl),0c0h
lb6e8h:
	call sub_b779h
	call sub_b78dh
	ld hl,0e271h
	ld e,(hl)
	inc hl
	ld d,(hl)
	push de
	ld a,(0e274h)
	bit 0,a
	call z,sub_b71ah
	pop de
	push de
	ld a,(0e274h)
	bit 1,a
	call z,sub_b72fh
	pop de
	push de
	ld a,(0e275h)
	bit 0,a
	call z,sub_b749h
	pop de
	ld a,(0e275h)
	bit 1,a
	ret nz
	jr lb75fh
sub_b71ah:
	ld h,d
	ld l,e
	ld a,(0e273h)
	ld b,a
	add a,h
	jr c,lb727h
	cp 0c0h
	jr c,lb72bh
lb727h:
	ld a,0c0h
	sub h
	ld b,a
lb72bh:
	ld c,002h
	jr lb75ch
sub_b72fh:
	ld a,(0e273h)
	add a,e
	sub 002h
	cp 0beh
	jr c,lb743h
	ld a,(0e274h)
	or 002h
	ld (0e274h),a
	ld a,0beh
lb743h:
	ld e,a
	cp 0c0h
	ret nc
	jr sub_b71ah
sub_b749h:
	ld h,d
	ld l,e
	ld a,(0e273h)
	ld c,a
	add a,l
	jr c,lb756h
	cp 0c1h
	jr c,lb75ah
lb756h:
	ld a,0c0h
	sub l
	ld c,a
lb75ah:
	ld b,002h
lb75ch:
	jp 0475ah
lb75fh:
	ld a,(0e273h)
	add a,d
	sub 002h
	cp 0beh
	jr c,lb773h
	ld a,(0e275h)
	or 002h
	ld (0e275h),a
	ld a,0beh
lb773h:
	ld d,a
	cp 0c0h
	ret nc
	jr sub_b749h
sub_b779h:
	ld a,(0e271h)
	sub 002h
	jr nc,lb789h
	ld a,(0e274h)
	or 001h
	ld (0e274h),a
	xor a
lb789h:
	ld (0e271h),a
	ret
sub_b78dh:
	ld a,(0e272h)
	sub 002h
	jr nc,lb79dh
	ld a,(0e275h)
	or 001h
	ld (0e275h),a
	xor a
lb79dh:
	ld (0e272h),a
	ret
lb7a1h:
	ld hl,0e271h
	ld b,002h
	call sub_b7e1h
	call c,sub_b7eeh
	ld hl,0e274h
	ld b,0feh
	call sub_b7e1h
	call c,sub_b7f9h
	ld hl,0e277h
	ld b,002h
	call sub_b7e1h
	call c,sub_b7fch
	ld hl,0e27ah
	ld b,0feh
	call sub_b7e1h
	call c,sub_b80bh
	ld a,(0e276h)
	ld b,a
	ld a,0c0h
	sub b
	ld b,a
	ld a,(0e273h)
	add a,b
	cp 0c0h
	ret c
lb7dch:
	xor a
	ld (0e270h),a
	ret
sub_b7e1h:
	or a
	dec (hl)
	ret nz
	ld d,h
	ld e,l
	inc l
	ldi
	ld a,(hl)
	add a,b
	ld (hl),a
	scf
	ret
sub_b7eeh:
	call sub_b807h
	ld l,a
lb7f2h:
	ld h,000h
	ld bc,0c002h
	jr lb811h
sub_b7f9h:
	ld l,(hl)
	jr lb7f2h
sub_b7fch:
	call sub_b807h
	ld l,000h
	ld h,a
	ld bc,002c0h
	jr lb811h
sub_b807h:
	ld a,(hl)
	dec a
	dec a
	ret
sub_b80bh:
	ld h,(hl)
	ld l,000h
	ld bc,002c0h
lb811h:
	jp 046fah
	cp 004h
	jr nz,lb81dh
	ld hl,0d7d2h
	res 1,(hl)
lb81dh:
	inc a
	ld c,a
	ld a,b
	rlca
	rlca
	rlca
	ld hl,0e260h
	call 0423eh
	ld (hl),c
	ld b,000h
	ld a,(0cad0h)
	or a
	jr z,lb838h
	ld a,d
	cp 060h
	jr c,lb838h
	inc b
lb838h:
	inc l
	ld (hl),b
	push bc
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	xor a
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),a
	pop bc
	ld a,b
	or a
	jr z,lb861h
	ld hl,0cad1h
	ld (hl),004h
	inc l
	ld (hl),000h
	inc l
	ld (hl),e
	ld a,e
	add a,02eh
	inc l
	ld (hl),a
	inc l
	ld (hl),d
	inc l
	ld (hl),000h
lb861h:
	ld a,c
	dec a
	jp 070aeh
lb866h:
	rlca
	rlca
	rlca
	ld hl,0e260h
	call 0423eh
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	inc l
	inc l
	ld e,(hl)
	inc l
	ld d,(hl)
	ld h,d
	ld l,e
	ld bc,02030h
	ld a,(0e040h)
	or a
	jr z,lb887h
	jp 046fah
lb887h:
	ld a,(0ca01h)
	cp 004h
	jr z,lb898h
	ld a,(0d8aah)
	or a
	ret nz
	ld a,(0d8a9h)
	or a
	ret nz
lb898h:
	xor a
	ld d,a
	push bc
	push hl
	call 046ffh
	pop hl
	pop bc
	ld a,(0ca2ch)
	or a
	ret nz
	xor a
	ld d,001h
	jp 046ffh
	ld a,(0ca03h)
	and 007h
	jr nz,lb8b7h
	ld hl,0cab9h
	inc (hl)
lb8b7h:
	ld hl,0e260h
	ld b,002h
lb8bch:
	ld a,(hl)
	or a
	push hl
	push bc
	call nz,sub_b8cch
	pop bc
	pop hl
	ld de,00008h
	add hl,de
	djnz lb8bch
	ret
sub_b8cch:
	inc hl
	ld a,(hl)
	dec a
	jr z,lb8e8h
	dec a
	jp z,lb94ch
	dec hl
	ld a,(hl)
	push af
	push hl
	call sub_b9a0h
	pop hl
	pop bc
	push bc
	push hl
	call sub_b9deh
	pop hl
	pop af
	jp lba39h
lb8e8h:
	ld d,h
	ld e,l
	ld hl,0cad1h
	dec (hl)
	ret nz
	ld a,(0cad6h)
	xor 001h
	inc a
	ld (hl),a
	push de
	call sub_b935h
	pop de
	ld hl,0cad2h
	inc (hl)
	ld a,(hl)
	cp 00ch
	jr nc,lb906h
	jr lb968h
lb906h:
	ld hl,0cad6h
	ld a,(hl)
	or a
	jr z,lb924h
	xor a
	ld hl,0cad0h
	ld (hl),a
	ld (de),a
	inc l
	ld (hl),002h
	inc l
	ld (hl),a
	inc l
	ld (hl),018h
	inc l
	ld (hl),046h
	inc l
	ld (hl),090h
	inc l
	ld (hl),a
	ret
lb924h:
	inc (hl)
	dec l
	ld (hl),090h
	dec l
	ld (hl),047h
	dec l
	ld (hl),019h
	dec l
	ld (hl),000h
	dec l
	ld (hl),001h
	ret
sub_b935h:
	inc l
	inc l
	ld e,(hl)
	inc l
	ld a,(hl)
	inc l
	ld d,(hl)
	push af
	push de
	call sub_b944h
	pop de
	pop af
	ld e,a
sub_b944h:
	ld l,e
	ld h,d
	ld bc,02001h
	jp 0475ah
lb94ch:
	ld d,h
	ld e,l
	ld hl,0cad1h
	dec (hl)
	ret nz
	ld a,(0cad6h)
	xor 001h
	inc a
	ld (hl),a
	push de
	call sub_b985h
	pop de
	ld hl,0cad2h
	inc (hl)
	ld a,(hl)
	cp 00ch
	jr nc,lb973h
lb968h:
	inc l
	ld a,(hl)
	add a,004h
	ld (hl),a
	inc l
	ld a,(hl)
	sub 004h
	ld (hl),a
	ret
lb973h:
	ld hl,0cad6h
	ld a,(hl)
	or a
	jr z,lb924h
	xor a
	ld hl,0cad0h
	ld (hl),a
	ld (de),a
	ld a,001h
	jp lb866h
sub_b985h:
	inc l
	inc l
	ld a,(hl)
	inc l
	ld d,(hl)
	inc l
	ld h,(hl)
	ld l,a
	push de
	push hl
	call sub_b995h
	pop hl
	pop de
	ld l,d
sub_b995h:
	ld a,(0ca42h)
	ld d,a
	xor a
	ld bc,02001h
	jp 046ffh
sub_b9a0h:
	ld a,(0e040h)
	cp 003h
	jr nz,lb9b8h
	ld a,(0e255h)
	or a
	jr z,lb9b8h
	ld a,(0caa3h)
	cp 07ch
	ld a,00ch
	ret z
	ld a,008h
	ret
lb9b8h:
	ld a,(0caa3h)
	ld b,000h
	ld hl,lb9ceh
lb9c0h:
	cp (hl)
	jr z,lb9cbh
	inc b
	inc hl
	bit 4,b
	jr z,lb9c0h
	ld b,000h
lb9cbh:
	ld a,b
	inc a
	ret
lb9ceh:
	halt
	ld (hl),a
	ld a,c
	ld a,d
	ld a,b
	ld a,e
	ld a,(hl)
	ld a,l
	ld a,a
	ld a,h
	call nc,0dedbh
	nop
	nop
	nop
sub_b9deh:
	ld e,a
	ld a,b
	or a
	ret z
	ld a,e
	ld e,000h
	cp b
	jr z,lb9eah
	ld e,001h
lb9eah:
	ld a,e
	ld (0d8e2h),a
	ld a,b
	dec a
	push af
	inc hl
	inc hl
	ld e,(hl)
	inc l
	ld d,(hl)
	ld hl,09535h
	call 06302h
	pop af
	push bc
	ld b,a
	ld a,(0cb21h)
	dec a
	ld a,b
	ld b,000h
	jr nz,lba0dh
	or a
	jr nz,lba0dh
	ld b,002h
lba0dh:
	ld a,(0d8e2h)
	or a
	ld a,000h
	jr nz,lba34h
	ld a,(0e221h)
	or a
	ld a,000h
	jr nz,lba34h
	ld a,(0caa3h)
	or a
	jr z,lba34h
	ld a,(0e228h)
	cp 040h
	jr nc,lba2dh
	xor a
	jr lba34h
lba2dh:
	ld a,(0ca03h)
	rra
	rra
	and 001h
lba34h:
	add a,b
	pop bc
	jp 070e4h
lba39h:
	inc hl
	inc hl
	ld e,(hl)
	inc l
	ld d,(hl)
	dec a
	ld (0d8e7h),a
	call 064d4h
	push af
	ld hl,09611h
	ld a,(0d8e7h)
	call 06302h
	pop af
	jp 070e4h
	xor a
	ld (0e1e8h),a
	ld (0dff0h),a
	ld a,(0cb3fh)
	or a
	jr nz,lba64h
	xor a
	ld (0cae2h),a
lba64h:
	ld a,(0ca76h)
	cp 02eh
	jr nz,lba76h
	ld a,(0ca5fh)
	or a
	jr z,lba76h
	ld a,001h
	jp lbb1bh
lba76h:
	ld hl,lbae8h
lba79h:
	ld a,(hl)
	cp 0ffh
	jr z,lba97h
	push hl
	ld a,(0ca4ah)
	cp (hl)
	jr nz,lba91h
	inc hl
	call sub_bac1h
	jr c,lba91h
	call sub_bacdh
	jp z,lbb16h
lba91h:
	pop hl
	inc hl
	inc hl
	inc hl
	jr lba79h
lba97h:
	ld a,(0ca76h)
	cp 031h
	jr nz,lbaa3h
	ld a,(0ca5fh)
	or a
	ret nz
lbaa3h:
	ld a,(0cb21h)
	cp 004h
	ld a,020h
	jr nz,lbaaeh
	ld a,040h
lbaaeh:
	ld (0ca55h),a
	ld a,040h
	ld (0cae5h),a
	call sub_b1a3h
	ld a,(0cb3fh)
	or a
	ret nz
	jp 04309h
sub_bac1h:
	ld a,(hl)
	and 00fh
	ret z
	ld a,(0ca5fh)
	and a
	ccf
	ret z
	and a
	ret
sub_bacdh:
	ld a,(hl)
	inc hl
	and 0f0h
	jr nz,lbad8h
lbad3h:
	ld a,(0ca4bh)
	cp (hl)
	ret
lbad8h:
	ld a,(0ca76h)
	cp 029h
	ret nz
	ld a,(0cae0h)
	dec a
	jr z,lbad3h
	xor a
	sub 0a0h
	ret
lbae8h:
	inc bc
	nop
	ld bc,00003h
	ld (bc),a
	inc bc
	nop
	rlca
	rlca
	djnz $+4
	rlca
	djnz lbafah
	rlca
	djnz lbafeh
lbafah:
	rlca
	djnz $+7
lbafdh:
	inc bc
lbafeh:
	ld bc,00303h
	ld bc,00304h
	ld bc,00308h
	ld bc,00309h
	ld bc,0030dh
	ld bc,0030eh
	ld bc,00311h
	ld bc,0ff12h
lbb16h:
	pop hl
	inc hl
	ld a,(hl)
	and 00fh
lbb1bh:
	ld (0cac8h),a
	ld hl,0dff0h
	ld (hl),001h
	call 08516h
	ld a,001h
	ld (0cae2h),a
	call lb11fh
	xor a
	ld (0dff1h),a
	ld (0dff3h),a
	call sub_bc07h
	call 07059h
	ld a,(0cb21h)
	cp 004h
	ld a,040h
	jr z,lbb46h
	ld a,020h
lbb46h:
	call 042b0h
	jp 04331h
	ld a,(0dff0h)
	or a
	jr z,lbb91h
	ld (0cae2h),a
	ld a,(0d8c0h)
	or a
	jr nz,lbb9ah
	ld a,(0cac8h)
	or a
lbb5fh:
	jr z,lbb76h
	ld a,(0ca5fh)
lbb64h:
	or a
	jr nz,lbb76h
	ld (0cae2h),a
	call 04309h
	call 08475h
	call sub_bbffh
	jp sub_b1a3h
lbb76h:
	ld a,(0ca53h)
	or a
	jr z,lbb87h
	call 0bc29h
lbb7fh:
	ld a,(0ca41h)
	or a
	jr nz,sub_bbffh
	jr lbbc7h
lbb87h:
	xor a
	ld (0dff0h),a
	call 08475h
	jp lac02h
lbb91h:
	ld hl,0e258h
	ld a,(hl)
	or a
	jr z,lbba2h
	ld (hl),000h
lbb9ah:
	call 04309h
	call sub_b1a3h
	jr sub_bbffh
lbba2h:
	ld a,(0ca5fh)
	cp 002h
	ret c
	ld a,(0ca76h)
	or a
	jr nz,lbbb4h
	ld hl,lbafdh
	jp lba79h
lbbb4h:
	ld a,(0ca76h)
	cp 00dh
	jr z,lbbc2h
	cp 02eh
	jr z,lbbc2h
	cp 031h
	ret nz
lbbc2h:
	ld a,001h
	jp lbb1bh
lbbc7h:
	ld a,(0cb3ch)
	or a
	ret nz
	ld hl,0dff2h
	dec (hl)
	ret nz
	call sub_bc07h
	ld a,(0ca55h)
	or a
	jr z,lbbebh
	call sub_bbe0h
	jp 04331h
sub_bbe0h:
	ld hl,0ca55h
sub_bbe3h:
	ld a,(hl)
	sub 002h
	jr nc,lbbe9h
	xor a
lbbe9h:
	ld (hl),a
	ret
lbbebh:
	call sub_bbf1h
	jp 04288h
sub_bbf1h:
	ld hl,0ca53h
	call sub_bbe3h
	ld a,(0ca53h)
	or a
	ret nz
	jp 08bb8h
sub_bbffh:
	xor a
	ld (0dff0h),a
	ld (0e1e8h),a
	ret
sub_bc07h:
	ld b,000h
	ld a,(0cb00h)
	cp 002h
	jr nz,lbc12h
	ld b,002h
lbc12h:
	ld a,(0cb21h)
	cp 004h
	jr nz,lbc1ah
	inc b
lbc1ah:
	ld a,b
	ld hl,lbc25h
	call 04248h
	ld (0dff2h),a
	ret
lbc25h:
	ex af,af'
	djnz lbc38h
	jr $+60
	inc bc
	jp z,0e647h
	inc bc
	ret nz
	ld a,b
	rra
	rra
	and 00fh
	jp z,08475h
lbc38h:
	ld b,000h
	cp 00ah
	jr z,lbc47h
	inc b
	cp 00ch
	jr z,lbc47h
	inc b
	cp 00eh
	ret nz
lbc47h:
	ld a,b
	jp 08516h
	ld a,(0cb21h)
	cp 002h
	ret z
	ld a,(0ca41h)
	or a
	ret nz
	call sub_bc7ch
	ret c
	ld ix,0d7c0h
	ld b,004h
lbc60h:
	call sub_bcb0h
	jr nz,lbc72h
	exx
	call sub_bcbah
	exx
	jr nc,lbc72h
	call 08bc0h
	call c,sub_bcdfh
lbc72h:
	exx
	ld de,00004h
	add ix,de
	exx
	djnz lbc60h
	ret
sub_bc7ch:
	ld a,(0ca4ah)
	cp 012h
	jr z,lbc9bh
	ld hl,0d7c0h
	ld b,004h
lbc88h:
	ld a,(hl)
	cp 023h
	jr z,lbc9dh
	cp 024h
	jr z,lbc9dh
	cp 029h
	jr z,lbc9dh
	ld de,00004h
	add hl,de
	djnz lbc88h
lbc9bh:
	and a
	ret
lbc9dh:
	ld hl,0df80h
	ld b,008h
	ld de,00008h
lbca5h:
	ld a,(hl)
	or a
	jr nz,lbcaeh
	add hl,de
	djnz lbca5h
	and a
	ret
lbcaeh:
	scf
	ret
sub_bcb0h:
	ld a,(ix+001h)
	rra
	jp nc,08bd8h
	jp 08be0h
sub_bcbah:
	ld a,(ix+000h)
	and a
	ret z
	ld a,(ix+002h)
	rra
	jr nc,lbccah
	ld a,(0cb31h)
	and a
	ret nz
lbccah:
	ld a,(ix+001h)
	and 0feh
	add a,010h
	ld l,a
	ld a,(ix+002h)
	and 0feh
	add a,008h
	ld h,a
	ld de,00810h
	scf
	ret
sub_bcdfh:
	push bc
	push ix
	pop hl
	ld a,(hl)
	push af
	ld e,l
	ld d,h
	inc de
	inc de
	inc de
	ld a,(de)
	rla
	push hl
	call nc,sub_bd7ah
	pop hl
	call sub_bcfdh
	pop af
	call sub_bcfah
	pop bc
	ret
sub_bcfah:
	jp 06a38h
sub_bcfdh:
	ld e,l
	ld d,h
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	ex de,hl
	bit 6,a
	jr nz,lbd15h
	and 03fh
	cp 03fh
	jr z,lbd20h
	push hl
	call sub_b0ceh
	pop hl
	jr lbd20h
lbd15h:
	and 03fh
	cp 009h
	jr z,lbd20h
	push hl
	call sub_b0d3h
	pop hl
lbd20h:
	ld a,(hl)
	ld (hl),000h
	call sub_bd86h
	push af
	call 08b78h
	pop af
	sub 01ch
	cp 006h
	ret nc
	call 0424dh

jt_bd33_start:
	defw 08aefh
	defw 08b27h
	defw 0bdb2h
	defw 0bd3fh
	defw 0bd4ch
	defw 0bd59h
jt_bd33_end:
	ld hl,0d684h
	call sub_bd66h
	ld bc,01417h
	ld e,011h
	jr lbd6ch
	ld hl,0d690h
	call sub_bd66h
	ld bc,0171ah
	ld e,012h
	jr lbd6ch
	ld hl,0d69ch
	call sub_bd66h
	ld bc,01a1dh
	ld e,013h
	jr lbd6ch
sub_bd66h:
	ld bc,0000bh
	jp 04236h
lbd6ch:
	ld a,(0cb21h)
	cp b
	ret c
	cp c
	ret nc
	ld a,e
	ld (0cb21h),a
	jp 08c1ch
sub_bd7ah:
	push hl
	call sub_bf55h
	pop hl
	jp 0929ah
	cp 032h
	jr nc,lbd9bh
sub_bd86h:
	push af
	dec a
	push af
	call sub_bdadh
	pop af
	call sub_bdb3h
	call sub_be0bh
	pop af
	push af
	dec a
	call sub_beceh
	pop af
	ret
lbd9bh:
	dec a
	call sub_beceh
	ld hl,0cac7h
	ld (hl),001h
	ret
	ld bc,00107h
	call sub_bdbch
	jr sub_be0bh
sub_bdadh:
	call sub_be03h
	ld (hl),001h
	ret
sub_bdb3h:
	ld c,a
	call 087e9h
	ld b,a
	cp 0ffh
	jr z,lbdf5h
sub_bdbch:
	ld a,c
sub_bdbdh:
	call sub_be03h
	inc hl
	ld (0d8f0h),hl
	ld a,(hl)
	add a,b
	daa
	ld (hl),a
	inc hl
	ld e,a
	ld d,(hl)
	jr nc,lbdd1h
	call sub_beach
	ld d,a
lbdd1h:
	ld a,c
	cp 00dh
	jr c,lbde4h
	cp 02dh
	ret c
	cp 030h
	ret nc
	ld hl,lbe8ch
	call 08847h
	jr lbde7h
lbde4h:
	call 0883ch
lbde7h:
	and a
	push hl
	sbc hl,de
	pop hl
	ret nc
	ex de,hl
	ld hl,(0d8f0h)
	ld (hl),e
	inc hl
	ld (hl),d
	ret
lbdf5h:
	xor a
	ld bc,05000h
	call sub_bdbdh
	ld a,001h
	ld bc,06001h
	jr sub_bdbdh
sub_be03h:
	ld hl,0d600h
	add a,a
	add a,a
	jp 0423eh
sub_be0bh:
	call sub_be10h
	jr lbe22h
sub_be10h:
	ld a,(0ca01h)
	or a
	ld a,(0cb20h)
	jr z,lbe1ch
	ld a,(0d704h)
lbe1ch:
	dec a
	ld de,0e088h
	jr lbe39h
lbe22h:
	ld a,(0ca01h)
	or a
	ld a,(0cb21h)
	jr z,lbe2eh
	ld a,(0d704h)
lbe2eh:
	cp 020h
	ret c
	cp 023h
	ret nc
	add a,00dh
	ld de,0e0b8h
lbe39h:
	call sub_be03h
	inc hl
	inc hl
	call 09331h
	ret
sub_be42h:
	ld de,0d600h
lbe45h:
	call sub_be93h
	ld a,(hl)
	or a
	ret nz
	inc hl
	ld a,(hl)
	or a
	ret nz
	scf
	ret
	ld de,0d600h
	call sub_be93h
	dec hl
	ld (hl),001h
	inc hl
	call sub_bea7h
	jr sub_be10h
lbe60h:
	push af
	ld de,0d600h
	call sub_be93h
	call sub_be9ch
	call sub_be10h
	pop af
	cp 002h
	ret z
	cp 001h
	ret z
	call sub_be42h
	ret nc
	dec hl
	dec hl
	xor a
	ld (hl),a
	ld (0cb20h),a
	ld (0cb00h),a
	ld (0cb01h),a
	ld (0cb35h),a
	ld a,(0d8a4h)
	or a
lbe8ch:
	ret nz
	ld hl,0d874h
	jp 09319h
sub_be93h:
	dec a
	ld l,a
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,de
	inc hl
	ret
sub_be9ch:
	call sub_bea1h
	inc hl
	ret nc
sub_bea1h:
	ld a,(hl)
	sub 001h
	daa
	ld (hl),a
	ret
sub_bea7h:
	call sub_beach
	inc hl
	ret nc
sub_beach:
	ld a,(hl)
	add a,001h
	daa
	ld (hl),a
	ret
	ld de,0d638h
	jr lbe45h
	push af
	ld de,0d638h
	call sub_be93h
	call sub_be9ch
	call lbe22h
	pop af
	call sub_be42h
	ret nc
	dec hl
	dec hl
	ld (hl),000h
	ret
sub_beceh:
	push af
	ld hl,0caa8h
	ld (hl),001h
	call sub_bee5h
	push hl
lbed8h:
	push bc
	call sub_bef4h
	pop bc
	pop hl
	call sub_beffh
	pop af
	jp 0631ah
sub_bee5h:
	ld hl,0300ch
	ld bc,06018h
	ld a,(0cb03h)
	cp 070h
	ret nc
	ld l,09ch
	ret
sub_bef4h:
	ld de,030e0h
	ld a,(0ca42h)
	and 001h
	jp 04767h
sub_beffh:
	ld a,(0ca42h)
	ld d,a
	ld a,099h
	push hl
	push bc
	call 046ffh
	pop de
	pop hl
	ld a,(0ca42h)
	ld c,007h
	jp 046bch
	ld hl,0cac7h
	ld a,(hl)
	cp 002h
	jr nz,lbf24h
	ld a,(0ca07h)
	and 03fh
	ret z
	jr lbf31h
lbf24h:
	ld a,(0ca08h)
	and 030h
	jr nz,lbf31h
	ld a,(0ca07h)
	and 03fh
	ret z
lbf31h:
	ld a,(hl)
	or a
	jr nz,lbf4ah
	xor a
	ld (0caa8h),a
	call sub_bee5h
	ld de,030e0h
	ex de,hl
	ld a,(0ca42h)
	rlca
	rlca
	and 00ch
	jp 04767h
lbf4ah:
	ld (hl),000h
	call sub_bee5h
	call sub_beffh
	jp 0634ch
sub_bf55h:
	ld a,(0cb21h)
	cp 003h
	jr z,lbf86h
	ld a,(0ca4ah)
	cp 003h
	jr nz,lbf88h
	ld a,(0ca76h)
	or a
	jr nz,lbf7fh
	ld hl,0cac9h
	ld a,(0ca4bh)
	or a
	jr z,lbfabh
	cp 005h
	jr z,lbfabh
	ld hl,0cacah
	cp 010h
	jr z,lbfabh
	or a
	ret
lbf7fh:
	ld hl,0cacbh
	cp 00ch
	jr z,lbfabh
lbf86h:
	or a
	ret
lbf88h:
	ld a,(0ca4ah)
	cp 004h
	jr nz,lbf86h
	ld a,(0ca76h)
	or a
	ret nz
	ld hl,0cacch
	ld a,(0ca4bh)
	cp 005h
	jr z,lbfabh
	ld hl,0cacdh
	cp 00eh
	jr z,lbfabh
	cp 013h
	jr z,lbfabh
	or a
	ret
lbfabh:
	ld a,(hl)
	or a
	ret z
	scf
	ret
	or a
	jr z,lbfe2h
	call 06bdch
	ld a,(0d8a4h)
	or a
	ret nz
	call 06de9h
	ld hl,04c58h
	ld de,0c000h
	ld bc,02810h
	push hl
	call 0474dh
	pop de
	ld hl,lbfd8h
	ld bc,00205h
	call 050c4h
	jp 0722ch
lbfd8h:
	ld a,(de)
	ld bc,01d0fh
	add hl,bc
	dec de
	ld (bc),a
	add hl,de
	ld e,00ah
lbfe2h:
	call 06bd8h
	ld a,(0d8a4h)
	or a
	ret nz
	ld hl,0c000h
	ld de,04c58h
	ld bc,02810h
	push hl
	call 0475ah
	pop hl
	ld e,l
	ld d,h
	ld bc,04010h
	jp 0474dh
