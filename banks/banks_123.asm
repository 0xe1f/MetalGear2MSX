; Banks 1, 2, 3 at 6000h / 8000h / A000h. page_123 maps this window.
; slot_page2 finishes enable_page2 (ENASLT on page 2). cart_slot stores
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
	call fill_byte
sub_605fh:
	ld a,020h
	ld hl,bar_width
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
	ld a,(vram_page)
	ld d,a
	xor a
	ld hl,000c0h
	ld bc,0e014h
	jp hmmv
sub_6082h:
	ld hl,08000h
	call l43fch
	call lookup_word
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
	ld a,(pager_index)
	cp (hl)
	jr nz,l60f1h
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,l60f1h
	inc hl
	jr l60feh
l60e7h:
	inc hl
	ld a,(gfx_id)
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
	call page_123
	call test_d7d0
	call page_pair_30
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
	call add_hl_a
	jp l60b4h
sub_6172h:
	ld a,r
	ld c,a
	ld a,(tick)
	xor c
	rlca
	rlca
	rlca
	cp 064h
	ret c
	sub 064h
	ret
	ld hl,(0d7b9h)
	call page_pair_30
	call sub_61a6h
	call after_123_a000_09
	jr nc,l61a1h
	call page_pair_30
	ld a,(hl)
	ld (0d7b6h),a
	inc hl
	call sub_60a3h
	call after_123_a000_09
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
	jp z,page_pair_30
	jp page_pair_32
	call sub_61ceh
l61c3h:
	call page_pair_04
	jp page_a000_0e
	call sub_61dch
	jr l61c3h
sub_61ceh:
	ld a,001h
	ld (0d8a8h),a
	ex de,hl
	push hl
	call page_123
	call 0b612h
	pop de
sub_61dch:
	call page_pair_32
	ld a,d
	ld hl,08000h
	call l43fch
	call lookup_word
	call sub_6504h
	call after_123_pair_04
	ld a,(ix+actor.kind)
	cp 002h
	ret nz
	jp page_a000_0a
	call sub_6247h
	jp page_a000_0e
	call sub_658bh
	ld a,(0e220h)
	and a
	call after_123_pair_04
	jp page_a000_0a
	call sub_6247h
	jp page_a000_08
	ld a,001h
	ld (0d8a8h),a
	ld a,(pos0)
	cp 060h
	ld l,010h
	jr nc,l6221h
	ld l,090h
l6221h:
	call page_123
	push hl
	call 0b612h
	pop de
	call page_pair_32
	ld a,(ix+actor.kind)
	cp 016h
	ld a,(ix+actor.field_11)
	jr nz,l6238h
	ld a,00fh
l6238h:
	ld hl,08002h
	call l43fch
	call lookup_word
	call sub_6504h
	jp page_04_08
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
	call page_pair_30
	call l43fch
	call sub_636dh
	ld a,001h
	ld (0d7bbh),a
	call call_b68e
	ld a,004h
	ld (seq_id),a
l6275h:
	jp after_123_pair_04
	ld hl,0cab5h
	inc (hl)
	ld hl,bar_width
	ld a,(hl)
	add a,008h
	ld (hl),a
	ld hl,010c8h
	ld bc,06f08h
	ld a,(vram_page)
	ld d,a
	xor a
	call hmmv
	call draw_bar
	call bar_rect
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
	call add_de_a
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
	call page_pair_2c
	call lookup_word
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
	call page_pair_32
	call sub_6340h
	ld hl,08006h
	call l43fch
	push de
	call list_blit
	pop de
	ld a,e
	sub 008h
	ld e,a
	pop af
	ld hl,0800ah
	call l43fch
	call lookup_word
	call list_blit
l633dh:
	jp page_123
sub_6340h:
	ld de,03818h
	ld a,(pos0)
	cp 070h
	ret nc
	ld e,0a8h
	ret
	call page_pair_32
	call sub_6340h
	ld a,e
	sub 008h
	ld e,a
	ld hl,08008h
	call l43fch
	call list_blit
	jr l633dh
	call page_pair_30
	ld hl,0800eh
	call l43fch
	call page_123
sub_636dh:
	xor a
	ld (0ca9ch),a
	call page_pair_30
	call l608bh
	jr l633dh
sub_6379h:
	ld a,(0ca97h)
	or a
	jp z,page_pair_30
	jp page_pair_32
	call page_pair_30
	push hl
	pop bc
	exx
	ld b,000h
	exx
	ld hl,0800ch
	call l43fch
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
	call page_pair_30
	call sub_6082h
l63c6h:
	jp after_123_a000_09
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
	call page_pair_30
	call l43fch
	call sub_636dh
	jr l63c6h
	ld hl,0cc80h
	ld bc,0007fh
	call fill_byte
	ld hl,0cc00h
	ld bc,0007fh
	call fill_byte
	ld hl,0d760h
	ld bc,0000fh
	jp fill_byte
	push ix
	pop de
	ld a,006h
	jp add_de_a
	call after_123_a000_09
	call sub_63c9h
	ld a,001h
	ld (0d7bbh),a
	call 0b68eh
	ld a,004h
	ld (seq_id),a
l6421h:
	jp after_123_a000_0b
	call after_123_a000_07
	call 0bb10h
	jr l6421h
	ld a,(0cb4bh)
	or a
	ret z
	ld a,(busy)
	or a
	ret nz
	ld hl,0cb4eh
	dec (hl)
	ret nz
	ld (hl),010h
	ld hl,bar_level
	dec (hl)
	jr nz,l645dh
	ld hl,00140h
	ld (0cb63h),hl
	ld a,(seq_id)
	or a
	jr nz,l6459h
	ld hl,handler_index
	ld (hl),01ch
	call sub_6ba0h
	jr l645dh
l6459h:
	xor a
	ld (0ca40h),a
l645dh:
	jp draw_bar
	call page_pair_39
	ld de,000f0h
	ld bc,00112h
	call grid_page2_80
l646ch:
	jp after_123_pair_0d
	call page_pair_39
	ld a,(hl)
	cp 0ffh
	jr l646ch
	ld bc,00201h
	call page_a000_36
	call grid_lmmm3_both_c0
	jr l646ch
	call page_a000_36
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
	ld hl,bar_width
	ld (hl),a
	inc hl
	ld (hl),a
	ret
	call page_a000_38
	call lookup_word
	jp after_123_a000_0a
	call page_pair_32
	ld hl,08042h
	call l43fch
	ld a,(0d706h)
	call lookup_word
	jp after_123_pair_0d
	call page_pair_32
	call l43fch
	call list_lmmm
l64c0h:
	jp after_123_a000_0a
	call page_pair_32
	call l43fch
	call lookup_word
	ld de,00c94h
	call list_blit
	jr l64c0h
	call page_a000_06
	call 0a543h
	jp page_123
	ld de,01098h
	ld b,004h
	call sub_6546h
	jp page_pair_0d
	call page_pair_30
	ld hl,08016h
	call l43fch
	call after_123_a000_09
	ld de,01098h
	ld b,004h
	call sub_6546h
	jr l6501h
	call sub_6504h
l6501h:
	jp page_a000_09
sub_6504h:
	ld a,(0caa1h)
	add a,004h
	ld e,a
	jr l6517h
	ld a,(pos0)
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
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	push bc
	call hmmv
	pop de
	pop hl
	ld c,007h
	ld a,(vram_page)
	jp rect
sub_6546h:
	call sub_666ah
	call sub_654fh
	jp page_123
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
	jp page_a000_09
	call sub_658bh
	jp page_pair_0d
sub_658bh:
	ld hl,0e220h
	ld a,(hl)
	and a
	ret z
	ld b,a
	inc l
	ld a,(hl)
	call dispatch_a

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
	jp page_123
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
	call tile_blit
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
	call page_123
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
	ld a,(func_edge)
	and 020h
	jr nz,l6616h
	ld a,(input_edge)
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
	ld a,(vram_page)
	ld d,a
	ld a,099h
	call hmmv
	xor a
	ld (0e221h),a
	ld (0e22dh),a
	ret
l664ah:
	ld a,(tick)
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
	jp nz,page_pair_32
	ld a,(0caafh)
	or a
	jp nz,page_pair_32
	ld a,(seq_id)
	cp 004h
	jp z,page_pair_30
	jp page_pair_32
	ld hl,0e22dh
	ld a,(hl)
	and a
	jr nz,l66c4h
	ld a,(input_edge)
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
	ld a,(input_edge)
	and 030h
	jr nz,l6695h
	ld c,001h
	jr l66bah
	ld hl,0e22dh
	ld a,(hl)
	and a
	jr nz,l66c4h
	ld a,(input_edge)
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
	call tile_blit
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
	call page_pair_32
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
	call l43fch
	call lookup_word
l6739h:
	ld a,(hl)
	ld b,a
	inc b
	jr z,l6747h
	call tile_blit
	ld a,d
	add a,008h
	ld d,a
	jr l6739h
l6747h:
	ld d,030h
	ld a,0e2h
	jp tile_blit
l674eh:
	ld a,0e3h
	call tile_blit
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
	call tile_blit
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
	jp tile_blit
l67a8h:
	ex de,hl
	ld bc,00808h
	ld a,(vram_page)
	ld d,a
	ld a,(0caafh)
	or a
	ld a,099h
	jp z,hmmv
	xor a
	jp hmmv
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
flip_sat:
	ld hl,(sat_color)
	bit 2,h
	ld hl,0f600h
	ld de,0f400h
	ld bc,0e705h
	jr z,l67e5h
	ld hl,0f200h
	ld de,0f000h
	ld b,0efh
l67e5h:
	ld (sat_attr),hl
	ld (sat_color),de
	jp set_vreg
	call sub_67f5h
	jp page_a000_0f
sub_67f5h:
	call sub_69dah
	ld a,(0caa0h)
	or a
	jr z,l680eh
	ld a,(0e040h)
	cp 009h
	jr z,l680eh
	call page_a000_0b
	call 0b67dh
	jp page_123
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
	ld a,(pager_index)
	ld b,a
	cp 00fh
	jp z,l6993h
	ld a,(0d8aeh)
	and a
	jp nz,l68beh
	ld a,(phase)
	and a
	jr nz,l684eh
	ld a,(cell0)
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
	ld hl,(sat_color)
	xor a
	call vram_addr_w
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
	ld a,(dir)
	dec a
	jr z,l68f5h
	ld a,(0ca1ch)
	or a
	jp z,upload_sprites
l68beh:
	ld hl,sprite_color
	ld bc,00200h
	call sub_69d2h
	ld a,(00007h)
	ld c,a
	ld hl,(sat_attr)
	xor a
	call vram_addr_w
	ld hl,sprite_attr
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
	ld hl,(sat_color)
	ld de,00180h
	add hl,de
	ex de,hl
	ld hl,sprite_color
	ld bc,00080h
	call sub_69d6h
	ld a,(00007h)
	ld c,a
	ld hl,(sat_attr)
	xor a
	call vram_addr_w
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
	ld hl,sprite_attr
	ld b,020h
	jr l68e3h
l6935h:
	ld a,(dir)
	cp 002h
	jp z,upload_sprites
	jr l6954h
l693fh:
	ld a,(screen_id)
	cp 002h
	jp nz,upload_sprites
	ld a,(pos0)
	ld b,a
	ld a,(0d823h)
	cp b
	jp c,upload_sprites
	jr l6954h
l6954h:
	ld hl,0dbe0h
	ld de,(sat_color)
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
	call add_de_a
	pop bc
	djnz l695dh
	ld hl,0dc78h
	ld de,(sat_attr)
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
	call add_de_a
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
	ld hl,(sat_color)
	add hl,bc
	ex de,hl
	ld hl,sprite_color
	ld bc,000a0h
	call sub_69d6h
	ld hl,0dc28h
	ld de,(sat_attr)
	ld bc,00058h
	push bc
	call sub_69d6h
	pop bc
	ld hl,(sat_attr)
	add hl,bc
	ex de,hl
	ld hl,sprite_attr
	ld bc,00028h
	jr sub_69d6h
sub_69d2h:
	ld de,(sat_color)
sub_69d6h:
	xor a
	jp vram_write
sub_69dah:
	ld a,(pager_index)
	cp 012h
	ret nz
	ld a,(0d881h)
	inc a
	ret z
	ld hl,sprite_attr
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
	ld de,sprite_color
	add hl,de
	ld bc,0000fh
	call fill_byte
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
	ld (stub_ptr),hl
	pop hl
	ret
l6ce3h:
	call sub_6dbbh
	call page_pair_34
	ld hl,082b8h
	ld de,08000h
	call draw_00
	ld hl,08135h
	call draw_20
	ld hl,08195h
	call draw_40
	ld a,055h
	ld (0ca75h),a
	xor a
	ld (vram_page),a
	ld d,001h
	call clear_page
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
	call hline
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
	call vline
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
	call lmmm
	ld de,0bbcah
	ld hl,0f800h
	xor a
	call unpack_vram
	jp page_123
sub_6d65h:
	ld (idx0),de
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
	call nz,blit8_other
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
	call page_pair_34
	ld hl,08114h
	ld de,08000h
	call draw_00
	ld hl,0811fh
	call draw_60
	jr l6de6h
	call page_pair_34
	ld hl,0812ah
	ld de,08000h
	jr l6de3h
	call page_a000_3a
	ld de,0b567h
	ld hl,0b58bh
l6de3h:
	call draw_a0
l6de6h:
	jp page_123
sub_6de9h:
	call page_pair_34
	ld hl,08114h
	ld de,08000h
	jr l6de3h
	call page_pair_0d
	ld hl,0aa44h
	call set_colors
	jr l6de6h
	call page_pair_2e
	ld de,08000h
	ld hl,08037h
	call draw_a0
	jr l6de6h
	call page_pair_28
	ld de,0bba0h
	call unpack_vram_hdr
	jr l6de6h
sub_6e18h:
	call page_pair_2c
	ld hl,093e5h
	call lookup_word
	ld de,092b8h
	call draw_60
	jr l6de6h
	ld de,00820h
	call page_pair_39
	ld hl,08098h
	ld bc,0a840h
l6e35h:
	push bc
	push de
	xor a
	ld b,a
	call vram_write
	pop de
	pop bc
	ld a,080h
	call add_de_a
	djnz l6e35h
	jp page_pair_0d
l6e48h:
	call page_pair_3e
	ld de,00000h
	ld hl,08000h
	ld bc,l7050h
	call sub_6ed6h
	ld de,03800h
	ld hl,0a300h
	ld bc,08040h
	call sub_6ec9h
	call page_pair_3c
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
	call hmmm
	jp page_123
sub_6eadh:
	ld d,000h
	ld c,00fh
	jp glyph_run
sub_6eb4h:
	ld de,00050h
	ld hl,09c58h
	ld bc,0702ch
	jp sub_6ed6h
	call page_pair_3c
	call sub_6eb4h
	jp after_123_pair_0d
sub_6ec9h:
	push de
	push bc
	ex de,hl
	ld hl,0d000h
	push hl
	call unpack
	pop hl
	pop bc
	pop de
sub_6ed6h:
	push bc
	push de
	ld a,001h
	ld b,000h
	call vram_write
	pop de
	pop bc
	ld a,080h
	call add_de_a
	djnz sub_6ed6h
	ret
	call page_pair_2e
	ld de,0863dh
	ld hl,086a1h
	call draw_e0
	call page_pair_28
	ld de,0b905h
	ld hl,0b909h
	call draw_e0
	call page_123
	jp l6fe8h
	call page_pair_39
	ld de,00080h
	ld hl,0b093h
	ld bc,02605h
	call glyph_run
l6f16h:
	jp after_123_pair_0d
	call page_pair_34
	ld hl,08114h
	ld de,08000h
	call draw_e0
	jr l6f16h
	ld a,(0ca61h)
	or a
	ret z
	call page_pair_28
	dec a
	ld de,0bc04h
	call lookup_de
	call unpack_vram_hdr
	jp after_123_a000_0b
	call page_pair_2e
	ld de,09ea2h
	ld hl,09eb2h
	call draw_60
	jr l6f53h
	ld de,0a81bh
	call page_pair_2e
l6f50h:
	call unpack_vram_hdr
l6f53h:
	jp after_123_a000_09
	ld de,0ba0fh
	call page_pair_28
	jr l6f50h
	ld de,0a81bh
	call page_pair_2e
l6f64h:
	call unpack_vram_hdr
	jp after_123_pair_04
	ld de,0be79h
	call page_pair_2a
	jr l6f64h
	call sub_6f78h
	jp after_123_a000_09
sub_6f78h:
	call page_pair_24
	ld de,09638h
	ld hl,0e280h
	ld a,001h
	call unpack_vram
	call page_123
	ld hl,080d6h
	ld de,006e2h
	ld a,00fh
	jp ymmm
	ld hl,0b9c8h
l6f97h:
	ld de,0b9b2h
	call page_pair_2c
	call draw_60
	jp after_123_a000_09
	ld hl,0b9e1h
	jr l6f97h
	call sub_6faeh
	jp page_a000_0e
sub_6faeh:
	call page_pair_28
	ld de,0bc6eh
	ld hl,0fe00h
l6fb7h:
	xor a
	call unpack_vram
	jp after_123_pair_04
	call page_pair_28
	ld de,0bd99h
	ld hl,0fa00h
	jr l6fb7h
sub_6fc9h:
	call page_a000_38
	ld hl,0a1d8h
	call set_colors
	jp page_123
	call page_a000_08
	call unpack
	jr l703fh
sub_6fddh:
	call page_pair_2e
	ld hl,096abh
	call lookup_word
	jr l703fh
l6fe8h:
	call page_a000_38
	ld hl,0a412h
	ld de,00080h
	ld bc,00820h
	call grid_hmmm3_3_c0
	jr l703fh
	call page_pair_2e
	ld hl,0965dh
	ld de,008c0h
	ld bc,00203h
	call grid_hmmm3_both_40
	ld hl,09667h
	ld de,0c050h
	ld bc,00208h
	call grid_hmmm3_both_40
	ld hl,09677h
	ld de,0c868h
	ld bc,00606h
	call grid_hmmm3_both_40
	ld hl,09677h
	ld de,0c898h
	ld bc,00606h
	jr l703ch
	ld hl,0969bh
	jr l7033h
	ld hl,096a3h
l7033h:
	call page_pair_2e
	ld de,0d004h
	ld bc,00204h
l703ch:
	call grid_hmmm3_both_40
l703fh:
	jp page_123
	call sub_7048h
	jp after_123_a000_0a
sub_7048h:
	ld a,(0cae2h)
	or a
	ret z
	call sub_7064h
l7050h:
	jp rect_87_c4
	call sub_7059h
	jp after_123_a000_0a
sub_7059h:
	ld a,(0cae2h)
	or a
	ret z
	call sub_7064h
	jp rect_87_54
sub_7064h:
	call page_pair_2e
	ld hl,09663h
	ld de,080c0h
	ld bc,00202h
	jr l703ch
	call sub_708eh
	jp page_a000_08
	call sub_707eh
	jp page_a000_09
sub_707eh:
	ld hl,vram_page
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
	call page_pair_2e
	ld hl,0dd00h
	ld de,096bfh
	call unpack
	call page_123
	ld a,055h
	ld hl,00706h
	ld (0ca75h),a
	ld (idx0),hl
	call draw_7118
	jp draw_map
	ld hl,0d8e3h
	ld (hl),b
	push af
	push de
	call page_pair_2c
	ld hl,093fdh
	call lookup_word
	ld bc,00604h
	call sub_70f2h
	pop de
	pop af
	or a
	jp nz,page_123
	ld a,(active_id)
	dec a
	jp nz,page_123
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
	jp page_123
	push af
	xor a
	ld (0d8e3h),a
	pop af
	call page_pair_2c
	call lookup_word
	jr l70deh
sub_70f2h:
	ld a,(0d8e3h)
	or a
	jp z,grid_copy
	jp grid_hmmm2_other_c0
	call page_pair_2e
	ld hl,0a719h
	ld de,04000h
	ld bc,01308h
	jr l711bh
	ld hl,0a818h
	jr l7112h
	ld hl,0a815h
l7112h:
	call page_pair_2e
	ld de,l6040h
	ld bc,00103h
l711bh:
	call grid_copy
l711eh:
	jp after_123_a000_09
	call sub_7131h
	call grid_lmmm2_page_c0
	jr l711eh
	call sub_7131h
	call grid_lmmm2_other_c0
	jr l711eh
sub_7131h:
	call page_pair_2c
	ld hl,0b9d8h
	ld de,08894h
	ld bc,00303h
	ret
	call page_pair_2c
	ld hl,0b9e7h
	ld de,06837h
	ld bc,00202h
	call grid_lmmm2_page_c0
	jr l711eh
	call page_a000_38
	ld de,01068h
	ld bc,00a02h
	call grid_hmmm2_page_40
	jp after_123_a000_0b
	call page_a000_36
	ld de,0bb4ah
	ld hl,0e900h
	call unpack
	ld hl,0e900h
	ld de,04041h
	ld bc,00b10h
	call grid_lmmm2_other_80
	jp page_pair_0d
	call page_a000_36
	ld de,0bc95h
	ld hl,0e900h
	call unpack
	ld hl,0e900h
	ld de,05050h
	ld bc,0050ch
	jr l719ch
	call page_a000_36
	ld hl,0bbd5h
	ld de,04038h
	ld bc,00c10h
l719ch:
	call grid_copy
	jp page_pair_0d
	call page_pair_24
	ld de,0be74h
	ld hl,0e2c0h
	call unpack
	ld hl,0e2c0h
	ld de,02818h
	ld bc,0140eh
	call grid_copy
	call after_123_a000_06
	call 0a0f9h
	jr l71dah
	call page_pair_24
	ld a,(0d8cdh)
	add a,003h
	add a,a
	ld hl,0bf3eh
	call add_hl_a
	ld de,05820h
	ld bc,00102h
	call grid_copy
l71dah:
	jp after_123_a000_07
	push hl
	push de
	push bc
	call sub_71e9h
	pop bc
	pop de
	pop hl
	jp l62b1h
sub_71e9h:
	ld a,(pager_index)
	cp 006h
	jp z,grid_hmmm2_page_80
	jp grid_hmmm2_page_40
	call sub_6fddh
	jp after_123_a000_0a
	call page_a000_38
	ld hl,0bccfh
	call set_colors
	jp page_04_08
sub_7206h:
	ld d,003h
	call clear_page
	call page_pair_2e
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
	call page_pair_2c
	ld e,040h
	ld hl,0badbh
	ld b,080h
	call sub_723ch
	jp page_123
sub_723ch:
	ld c,007h
	ld d,000h
	jp glyph_run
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
	ld hl,tick
	inc (hl)
	ld bc,(0ca00h)
	ld a,c
	cp 003h
	jr nc,l729fh
	ld hl,l7747h
	push hl
l729fh:
	call dispatch_a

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
	call blank_on
	call page_pair_0d
	call 092d1h
	call page_123
	jp l7348h
l72c8h:
	call page_pair_0d
	call 0932fh
	call page_123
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
	call blank_on
	ld bc,00007h
	call WRTVDP
	call sprites_off
	call sub_7312h
	call clear_sprites
	call clear_sat
	call sprites_on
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
	call c,flip_sat
	call page_pair_0d
	call 08000h
	call page_123
	ld a,(0ca2ch)
	cp 080h
	call c,upload_sprites
	ld a,(0ca2ch)
	and a
	ret nz
	call 08427h
	xor a
l7345h:
	ld (0ca04h),a
l7348h:
	ld hl,seq_id
	inc (hl)
	ret
l734dh:
	call page_pair_0d
	call 0a196h
	call page_123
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
	call page_pair_0d
	call 0a299h
	call page_123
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
	call blank_0
	call open_room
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
	ld (seq_id),a
	ret
sub_73b0h:
	ld a,(pager_index)
	cp 012h
	jr nz,l73bdh
	ld a,(screen_id)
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
	call dispatch_a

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
	ld a,(edge_id)
	and a
	jp nz,l7348h
	ld a,(0ca97h)
	or a
	ret nz
	ld a,(0ca28h)
	and a
	ld a,009h
	jp nz,l73ach
	ld a,(busy)
	and a
	ret nz
	ld a,(func_edge)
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
	ld a,(handler_index)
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
	ld (vram_page),a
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
	ld a,(seq_id)
	cp 004h
	ret z
	call page_a000_09
	call 0b68eh
	call page_123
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
	call call_6be6_slot
	ld a,008h
	jp l73ach
	call 08096h
	xor a
	ld (edge_id),a
	jp l73abh
	call call_aed6
	call l7485h
	ld a,(0d706h)
	or a
	ret z
	jp l73abh
	call call_af30
	call l7485h
	ld a,(0d706h)
	or a
	ret z
	ld a,(active_id)
	cp 002h
	jp nz,l73abh
	ld a,00ch
	ld (seq_id),a
	ret
	call page_a000_09
	call 0b76dh
	call page_123
	ld a,(0d7b4h)
	or a
	ret z
	ld a,(0e040h)
	or a
	jp z,l73abh
	ld a,005h
	jp l73ach
	call page_a000_09
	call 0a5a9h
	call page_123
	ld a,(0e040h)
	or a
	ret nz
	jp l73abh
	call flip_sat
	call page_a000_08
	call 0bc53h
	call page_123
	call call_7688
	call sub_67f5h
	call page_123
	ld a,(0e1f0h)
	or a
	ret nz
	jp l73abh
	call flip_sat
	call call_76e9
	call vdp_wait
	call page_a000_08
	call 0ab7dh
	call page_123
	call call_7ddc
	call sub_67f5h
	ld a,(0d434h)
	and a
	ret nz
	jp l73abh
	call call_6055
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
	call page_a000_0e
	call 0b06bh
	call page_123
	call sub_6f78h
	call reset_room
	call sub_6488h
	call draw_chrome
	call page_a000_0e
	call 0afe1h
	call page_123
	call set_pager_open
	ld a,001h
	ld (0ca18h),a
	call page_a000_06
	call 0b3c9h
	call page_a000_0e
	call 0b06bh
	call 0b03ah
	jp page_123
	call flip_sat
	call call_76e9
	call vdp_wait
	call page_pair_04
	call 09cd5h
	call page_123
	call call_7ddc
	call sub_67f5h
	ld a,(0ca28h)
	and a
	ret nz
	jp l73abh
	call flip_sat
	call call_76e9
	call vdp_wait
	ld a,(tick)
	and 003h
	jp nz,sub_67f5h
	call page_a000_0f
	call 0a354h
	call page_123
	call sub_67f5h
	ld a,(0cae7h)
	and a
	ret nz
	jp l73abh
	call flip_sat
	call call_76e9
	call vdp_wait
	call 0b593h
	call 0a1deh
	call 0b4e0h
	call call_7688
	call sub_67f5h
	jp l7485h
	call sub_7fa7h
	ld a,(func_edge)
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
	call dispatch_a

jt_7659_start:
	defw 07661h
	defw 0768fh
	defw 076a5h
	defw 076e0h
jt_7659_end:
	call screen_off
	call sub_6bc8h
	xor a
	ld (0ca1ch),a
	ld (0ca29h),a
	call reset_sprites
	call 08502h
	ld bc,00f07h
	call WRTVDP
	call 045beh
	ld a,(0d8a4h)
	and a
	call nz,sub_6074h
	call sub_7714h
	call screen_on
	ld a,0c0h
	jp l7345h
	ld a,(tick)
	rra
	ret c
	ld hl,0ca04h
	dec (hl)
	ret nz
	ld hl,open_tiles
	call list_lmmm
	call sub_770bh
	jp l7348h
	call page_a000_06
	call 0ae62h
	call page_123
	ret nc
	ld a,(0ca29h)
	and a
	jr z,l76cfh
	dec a
	jr z,l76dah
	call screen_off
	call sub_6a0dh
	xor a
	ld (vram_page),a
	call show_page
	ld hl,0ca02h
	ld a,(hl)
	and 0bfh
	ld (hl),a
	jp l7380h
l76cfh:
	call call_6be6
	call call_61f8
	call call_6327
	jr l76ebh
l76dah:
	call call_6be6_slot
	jp l7348h
	call call_6055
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
	ld (seq_id),a
	call screen_off
	call sub_6de9h
	call sub_7714h
	ld hl,open_tiles
	call list_lmmm
	call screen_on
sub_770bh:
	call page_a000_06
	call 0ae89h
	jp page_123
sub_7714h:
	ld a,(vram_page)
	call clear_c0
	call page_a000_06
	call 0a5d6h
	call page_123
	jp l722ch
	call page_pair_0d
	call flip_sat
	call 09555h
	call upload_sprites
	call page_123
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
	call page_a000_06
	call 0b0c8h
	ld hl,0ca16h
	call 0b0c1h
	call page_123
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
	call page_pair_0d
	call 0a187h
	jp page_123
sub_7789h:
	call flip_sat
	call call_76e9
	call vdp_wait
	call 0b593h
	call vdp_wait
	ld hl,0cac0h
	ld a,(0ca97h)
	or a
	jr nz,l77b6h
	ld a,(busy)
	or a
	jr nz,l77b6h
	ld a,(func_edge)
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
	ld a,(pager_index)
	cp 012h
	jr nz,l77cah
	ld a,(screen_id)
	cp 00ch
	jp c,l7908h
l77cah:
	ld hl,0d431h
	ld a,(hl)
	and a
	jr z,l77deh
	dec (hl)
	jr nz,l77deh
	ld a,(pager_index)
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
	call sweep_frame
	call page_a000_07
	call 0ab44h
	call page_a000_06
	call 0a4e8h
	call page_pair_04
	call 0aa43h
	call 089c3h
	call after_123_a000_0f
	call 0a316h
	call page_123
	call 0a1deh
	xor a
	ld (0d4f1h),a
	call walk_acts
	call 0b2bch
	call 0b404h
	call page_a000_0e
	call 0b558h
	call 0ba62h
	call page_04_08
	call 0a842h
	call page_pair_04
	call 092c0h
	call 0952ch
	call 09372h
	call call_6ad4
	ld a,(active_id)
	cp 002h
	call nz,08000h
	call 0827bh
	call 09982h
	call page_123
	call call_bed4
	call page_a000_07
	call 0ac38h
	call page_a000_06
	call 0a000h
	call page_123
	call call_6ce0
	call page_a000_0b
	call 0a6e1h
	call 0bcd1h
	call page_123
	call sat_marks
	call 0b4e0h
	call call_7ddc
	call page_pair_04
	call 09a80h
	call page_123
	call 0bc4bh
	ld a,(0caa8h)
	or a
	jp nz,l7902h
	call call_a996
	call call_a009
	call page_a000_0b
	call 0bb1eh
	call 0bc0ch
	call page_123
	ld a,(active_id)
	cp 002h
	jr z,l78f7h
	call call_a3c4
	call 0bb4ch
	call page_a000_0e
	call 0b761h
	call page_a000_0a
	call 0a170h
	call 0a067h
	call 0a143h
	call 0a4f1h
	call 0a1d2h
	call 0a24dh
	call after_123_a000_0b
	call 0b8c2h
	call 0bb49h
	call page_123
	call call_b9c1
	call 0b132h
	call call_a000_09
	call call_a07b
	call call_a1a1
	call page_a000_06
	call 0a428h
	call 0ace2h
	call page_a000_0b
	ld a,(seq_id)
	or a
	jr nz,l78f4h
	call 0aec9h
	call 0a61eh
l78f4h:
	call page_123
l78f7h:
	call 089aah
	ld a,(active_id)
	cp 002h
	call nz,0b5b5h
l7902h:
	call call_7688
l7905h:
	jp sub_67f5h
l7908h:
	ld a,(0caa8h)
	or a
	jr z,l7914h
	call 0bf14h
	jp l797eh
l7914h:
	call sweep_frame
	call page_pair_04
	call 089c3h
	call after_123_a000_0f
	call 0a316h
	call page_123
	call 0a1deh
	xor a
	ld (0d4f1h),a
	call walk_acts
	call 0b2bch
	call page_pair_04
	call 09a80h
	call page_a000_0e
	call 0aa5eh
	call after_123_a000_0b
	call 0a6e1h
	call page_123
	call sat_marks
	ld a,(edge_id)
	or a
	jr nz,l7972h
	call page_a000_07
	call 0ad57h
	call 0ae57h
	call 0b037h
	call 0af64h
	call 0af39h
	call 0b309h
	call 0aff7h
	call 0b338h
	call 0be40h
	call page_123
l7972h:
	call 0bc4bh
	call 0b132h
	call call_6ce0
	call 089aah
l797eh:
	call call_7688
	call 08998h
	jp sub_67f5h
	ld b,a
	ld a,(0c383h)
	push af
	ld a,b
	call page_123
	call 08656h
	call page_pair_04
	pop af
	push af
	jp page_a000
	call page_pair_04
	call 096bah
	jr l79b1h
	call page_pair_04
	call 0924ch
	jr l79b1h
	call page_pair_04
	call 09ceeh
l79b1h:
	jp page_123
	call page_pair_0d
	call 0b43dh
	jr l79b1h
	call page_pair_04
	call 09949h
	jr l79b1h
	xor a
	jr l79c9h
sub_79c7h:
	ld a,001h
l79c9h:
	call page_123
	call sub_7a27h
	jr l79f7h
	call after_123_a000_08
	call 086c3h
	jr l79f7h
sub_79d9h:
	call page_123
	call 0b67dh
	jr l79f7h
sub_79e1h:
	call page_123
	call 0b6c8h
	jr l79f7h
	call page_123
	call 0b11fh
	jr l79f7h
	call page_123
	call 0b132h
l79f7h:
	jp page_pair_04
	call page_123
	call 0b19ah
	jr l79f7h
	call page_123
	call 0b68eh
	jr l79f7h
	call page_123
	call 0b1a3h
	jr l79f7h
	call sub_7c77h
	jr l79f7h
	call page_123
	call 0b1bah
	jr l79f7h
	call page_123
	call 08475h
	jr l79f7h
sub_7a27h:
	ld (0d8a8h),a
	jp 0b63eh
	call sub_79c7h
	jp page_a000_08
	call sub_79d9h
	jr l7a3bh
	call sub_79e1h
l7a3bh:
	jp page_a000_0a
	call sub_79c7h
	jr l7a3bh
	call sub_7c77h
	jr l7a4bh
	call sub_7c85h
l7a4bh:
	jp page_a000_0f
	call page_123
	call 08658h
	call after_123_pair_04
	jr l7a4bh
	call sub_79c7h
	jp page_a000_0e
	call page_123
	call 08475h
	jp page_04_08
	call page_123
	call 0a8d8h
	jr l7a98h
	call page_123
	call 0b108h
	jr l7a98h
	call page_123
	call 09319h
	jr l7a98h
	call page_123
	call call_a3c8
	jr l7a98h
	call sub_7ce6h
	jr l7a98h
	call page_123
	call 0bb38h
	jr l7a98h
	call set_pager
l7a98h:
	jp after_123_pair_04
	call sub_6e18h
	jr l7a98h
	call page_123
	call 0b814h
	jr l7a98h
	call page_123
	call 0b8ach
	jr l7a98h
	call page_123
	call 0b866h
	jr l7a98h
	call page_123
	call 08507h
	jr l7a98h
	call page_123
	call try_pin
	jr l7a98h
	call page_pair_04
	call 09ca1h
	jr l7af6h
	call page_pair_04
	call 0924ch
	jr l7af6h
	call page_pair_04
	call 09949h
	jr l7af6h
	call page_pair_04
	call 082fdh
	jr l7af6h
	call page_pair_04
	call 0834ch
	jr l7af6h
	call page_pair_04
	call 08326h
l7af6h:
	jp after_123_a000_07
	call page_pair_04
	call 08ebeh
	jr l7af6h
	call page_pair_04
	call call_b563
	jr l7af6h
	call after_123_pair_04
	call page_a000_0e
	call 0ab01h
	jr l7af6h
	call after_123_pair_0d
	call 09371h
	jr l7b2ah
	call after_123_pair_0d
	call 09387h
	jr l7b2ah
	call after_123_pair_0d
	call 093f7h
l7b2ah:
	jp after_123_a000_0b
	call after_123_pair_0d
	call 0941ah
	jr l7b2ah
	call page_pair_04
	call page_a000_08
	call 081c5h
	jr l7b2ah
	call page_pair_04
	call 08957h
	jr l7b6bh
	call sub_6e18h
	jr l7b6bh
	call page_123
	call 0b814h
	jr l7b6bh
	call page_123
	call 0b8ach
	jr l7b6bh
	call page_123
	call 0b866h
	jr l7b6bh
	call page_a000_08
	call 0a187h
l7b6bh:
	jp after_123_pair_0d
	call page_a000_08
	call 0a13bh
	jr l7b6bh
	call sub_7b98h
	call page_123
	jp page_a000_0e
	call page_pair_04
	call call_be42
	jr l7b8ah
	call sub_7b98h
l7b8ah:
	jp after_123_a000_09
	call page_pair_04
	call page_a000_0f
	call 0bdb8h
	jr l7b8ah
sub_7b98h:
	call sub_6a31h
	call page_pair_04
	jp ahead_tail
	call after_123_pair_04
	call 0924ch
	jp after_123_a000_0f
	ld hl,0d400h
	ld bc,00015h
	call fill_byte
	ld hl,0ce2eh
	ld b,018h
l7bb8h:
	push hl
	push bc
	ld bc,00011h
	call fill_byte
	pop bc
	pop hl
	ld a,040h
	call add_hl_a
	djnz l7bb8h
	ld a,(pager_index)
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
	call fill_byte
	ld hl,0d4c0h
	ld bc,0001fh
	jp fill_byte
	ld bc,(cell0)
	call sub_7bfch
	ld (screen_id),a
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
	call add_hl_a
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
	jp page_04_08
sub_7c20h:
	push ix
	ld de,0dd00h
	ld hl,0e2c0h
	call sub_7c14h
	call call_6b42
	ld hl,vram_page
	ld a,(hl)
	push af
	push hl
	xor 001h
	ld (hl),a
	call page_pair_04
	call 0bcf5h
	call page_a000_38
	call call_7462
	call page_a000_0f
	call 0a008h
	call page_123
	pop hl
	pop af
	ld (hl),a
	pop ix
	ret
	ld hl,0ca64h
	ld c,(hl)
	ld b,000h
	ld a,(pager_index)
	and a
	ld d,005h
	jr z,l7c66h
	cp 009h
	ld d,002h
	jr nz,l7c6fh
l7c66h:
	ld a,(cell0)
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
; HL is a stub address. A change is stored and the F4h stub runs;
; a match runs the F3h stub.
sub_7c85h:
	ld de,(stub_ptr)
	call DCOMPR
	jr z,l7c9fh
	ld (0ca20h),hl
	ld (stub_ptr),hl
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
	jp page_a000_07
	call sub_7cbbh
	jp page_a000_09
sub_7cbbh:
	ld hl,phase
	ld a,(hl)
	and a
	ret z
	ld (hl),000h
	call page_pair_04
	call 09431h
	call 094dah
	call page_123
	call fill_ee
	call draw_frame
	ld a,(handler_index)
	sub 011h
	cp 002h
	jp nc,strip_out
	jp strip_in
l7ce2h:
	ld hl,l6b8dh
	ret
sub_7ce6h:
	call page_a000_06
	call sub_7cefh
	jp page_123
sub_7cefh:
	ld a,(0d433h)
	and a
	jr nz,l7cfbh
	ld a,(0d430h)
	dec a
	jr z,l7ce2h
l7cfbh:
	ld a,(phase)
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
	call lookup_word
l7d22h:
	ld a,(hl)
	inc a
	jr z,l7d39h
	inc a
	jr z,l7d32h
	ld a,(pager_index)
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
	ld a,(pager_index)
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
	call hmmm_page3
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
	ld b,(ix+actor.cell1)
	ld c,(ix+actor.cell0)
	jr l7db5h
	ld b,a
	ld a,(0d433h)
	and a
	ld a,b
l7dafh:
	ret nz
	ld bc,(cell0)
	dec a
l7db5h:
	call dispatch_a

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
	call add_hl_a
	ld de,0d900h
	add hl,de
	ld a,(hl)
	inc a
	ret
	call sub_7de2h
	jp after_123_a000_09
sub_7de2h:
	call sub_7e0dh
	call after_123_a000_07
	call 0a4ebh
	call after_123_a000_0b
	call 0a20dh
	jp page_123
	ld a,(vram_page)
	push af
	xor 001h
	ld (vram_page),a
	call sub_7e0dh
	call after_123_a000_0b
	call 0a20dh
	pop af
	ld (vram_page),a
	jp page_123
sub_7e0dh:
	call call_ab44
	call sub_7e22h
	call sub_7e7eh
	call sub_7e3ch
	call page_a000_06
	call 0aac8h
	jp 0ab21h
sub_7e22h:
	call sub_7e29h
	ret nz
	jp 08535h
sub_7e29h:
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(screen_id)
	cp 004h
	ret nz
	ld a,(0d7dah)
	cpl
	bit 0,a
	ret
sub_7e3ch:
	ld a,(near_id)
	or a
	ret nz
	call page_a000_38
	call sub_7e4ah
	jp page_123
sub_7e4ah:
	ld bc,(cell0)
	call sub_7bfch
	ld c,a
	ld hl,0a7cdh
l7e55h:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(pager_index)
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
	jp grid_lmmm3_page_40
sub_7e7eh:
	ld hl,0bd9bh
	ld a,(gfx_id)
	cp 038h
	jr z,l7e98h
	ld hl,0bd7dh
	ld a,(pager_index)
	cp 012h
	jr z,l7e98h
	ld hl,0bd8eh
	cp 013h
	ret nz
l7e98h:
	call page_a000_06
l7e9bh:
	ld a,(hl)
	cp 0ffh
	jp z,page_123
	push hl
	call sub_7each
	pop hl
	ld de,00004h
	add hl,de
	jr l7e9bh
sub_7each:
	ld a,(screen_id)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	and 00fh
	add a,070h
	push hl
	call page_123
	call 0b0feh
	call page_a000_06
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
	call lookup_word
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	jp grid_lmmm2_page_00
	call load_pos
	ld a,(0ca8fh)
	or a
	ret z
	jr l7ef6h
; E = pos0, D = pos1
load_pos:
	ld a,(pos0)
	ld e,a
	ld a,(pos1)
	ld d,a
	ret
	call load_pos
	ld a,(dir)
	or a
	ret z
l7ef6h:
	call page_a000_38
	call sub_7effh
	jp page_123
sub_7effh:
	dec a
	add a,a
	ld c,a
	add a,a
	add a,c
	ld c,a
	ld a,b
	ld hl,0a30ah
	call lookup_word
	ld a,c
	call add_hl_a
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
	call map_blocked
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
	call add_hl_a
	ld (hl),c
	pop bc
	pop hl
	djnz l7f12h
	and a
	ret
	push hl
	call map_blocked
	pop hl
	ret
; Carry when the tile at HL is at or above its limit.
; Tiles below 81h use lim0. The rest use lim1.
map_blocked:
	call clamp_map
	call map_addr
	ld a,(hl)
	ld hl,lim0
	cp 081h
	jr c,map_cmp
	inc hl
map_cmp:
	cp (hl)
map_ret:
	ccf
	ret
; H and L at or above C0h become B8h when below E0h, and 0 otherwise.
clamp_map:
	ld a,h
	cp 0c0h
	call nc,clamp_h
	ld a,l
	cp 0c0h
	ret c
	cp 0e0h
	ld l,0b8h
	ret c
	ld l,000h
	ret
; H is at least C0h. Below E0h becomes B8h, otherwise 0.
clamp_h:
	cp 0e0h
	ld h,0b8h
	ret c
	ld h,000h
	ret
	call clamp_map
	call map_addr
	ld a,(hl)
	ret
	ld a,h
	cp 0c0h
	jr nc,map_ret
	ld a,l
	cp 0c0h
	jr nc,map_ret
	call map_addr
	ld a,(hl)
	or a
	jr z,map_ret
	cp 080h
	jr z,map_ret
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
	call map_blocked
	pop hl
	ret
sub_7fa7h:
	call flip_sat
	call call_76e9
	call vdp_wait
	call 0b593h
	call vdp_wait
	call 0a1deh
	call page_pair_04
	call 089c3h
	call page_123
	call call_bed4
	call page_a000_0b
	call 0a6e1h
	call 0bcd1h
	call 0a577h
	call 0a427h
	call page_123
	call call_7ddc
	call call_7688
	ld a,(0caa0h)
	or a
	jr nz,l7fedh
	ld a,(gfx_id)
	cp 026h
	jr nz,l7fedh
	call 0b5b5h
l7fedh:
	jp sub_67f5h
	call page_a000_0b
	call 08001h
	jp page_123
	call page_a000_0b
	call 08028h
	defb 018h

; --- bank 2 @ 8000h ---

; held_id, index base 1, selects one of 24 handlers. IX is the CB80h actor.
	push af
	ld ix,0cb80h
	ld a,(held_id)
	dec a
	call dispatch_a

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
	call page_a000_06
	call 0b066h
	jr l804bh
	call page_a000_06
	call load_d7d0
l804bh:
	jp page_123
sub_804eh:
	call page_a000_1e
	ld hl,0d900h
	ld bc,000ffh
	ld a,0ffh
	call fill_with
	ld a,(gfx_id)
	ld c,a
	and a
	ld hl,0b8a5h
	ld a,(pager_index)
	jr z,l806eh
	ld hl,0ba18h
	ld a,c
	dec a
l806eh:
	call lookup_word
	ex de,hl
	ld c,000h
l8074h:
	ld a,(de)
	inc a
	jr z,l8084h
	ld a,(de)
	ld hl,0d900h
	call add_hl_a
	ld (hl),c
	inc c
	inc de
	jr l8074h
l8084h:
	inc de
	ld a,(de)
	inc a
	jp z,page_123
	ld a,(de)
	ld hl,0d900h
	call add_hl_a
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
	ld de,cell0
	ld a,(edge_id)
	dec a
	call dispatch_a

jt_80b4_start:
	defw 080bch
	defw 0811eh
	defw 08169h
	defw 08171h
jt_80b4_end:
	ld a,(screen_id)
	ld c,a
	ld a,(pager_index)
	ld b,a
	cp 007h
	jr z,l80d9h
	cp 00fh
	jr z,l80edh
	cp 00dh
	jr nz,l80f8h
	ld a,(cell0)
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
	ld a,(phase)
	and a
	call z,sub_7c77h
	pop de
l8117h:
	ex de,hl
	inc (hl)
	call sub_8181h
	jr l8177h
	ld a,(screen_id)
	ld b,a
	ld a,(pager_index)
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
	ld a,(phase)
	and a
	call z,sub_7c77h
	pop de
l814fh:
	ex de,hl
	dec (hl)
	jr l8177h
l8153h:
	ld a,(cell0)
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
	ld a,(gfx_id)
	and a
	jp nz,rebuild_gfx_0
	jp rebuild_0
sub_8181h:
	ld a,(pager_index)
	and a
	ret nz
	ld a,(cell0)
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
	ld a,(pager_index)
	ld b,a
	sub 00dh
	cp 004h
	ret nc
	ld a,(screen_id)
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
	jp fill_byte
l81cfh:
	ld hl,l8212h
	jr l81f9h
sub_81d4h:
	ld a,(pager_index)
	ld b,a
	sub 00ch
	cp 005h
	ret nc
	ld a,(screen_id)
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
	djnz clamp_pos0
	adc a,l
	rst 38h
; B = pos0 clamped to 11h..BFh
clamp_pos0:
	ld b,a
	cp 011h
	jr nc,clamp_pos0_max
	ld b,012h
	ret
clamp_pos0_max:
	cp 0c0h
	ret c
	ld b,0bfh
	ret
; B = pos1 clamped to 09h..B7h
clamp_pos1:
	ld b,a
	cp 009h
	jr nc,clamp_pos1_max
	ld b,009h
	ret
clamp_pos1_max:
	cp 0b8h
	ret c
	ld b,0b7h
	ret
	call page_a000_38
	ld a,(pager_index)
	ld hl,0a713h
	call lookup_byte
	ld (0ca75h),a
	call page_123
	ld a,(gfx_id)
	cp 002h
	ret nz
	ld a,05dh
	ret
	ld a,(edge_id)
	dec a
	jr z,l8274h
	cp 002h
	ret nc
	ld hl,l827ah
	ld de,cell0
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
	ld hl,cell0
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
	call page_a000_06
	call 0ab91h
l828bh:
	pop af
	push af
	jp page_a000
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0abbbh
	jr l828bh
	ld a,(vram_page)
	jp clear_c0
sub_82a2h:
	call 06ddah
	call sub_850ch
	call sub_82bah
	call 06dcfh
	call page_a000_38
	call sub_831fh
	call page_123
	jp l722ch
sub_82bah:
	call page_a000_38
	ld hl,0a03ch
	ld de,03030h
	ld bc,00a0ch
	call grid_lmmm3_page_40
	ld b,0ffh
	call sub_82f2h
	ld hl,0a0b4h
l82d1h:
	ld a,(hl)
	cp 0ffh
	jp z,page_123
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
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp lmmm
l8315h:
	ld a,(vram_page)
	rlca
	rlca
	or 003h
	jp hmmm
sub_831fh:
	ld hl,0a000h
	ld de,068a8h
	ld bc,00204h
	call grid_lmmm3_page_40
	ld hl,0a008h
	ld de,l84a8h
	ld bc,00201h
	call grid_lmmm3_page_40
	ld hl,0a00ah
	ld de,l90a8h
	ld bc,00205h
	call grid_lmmm3_page_40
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
	ld a,(vram_page)
	and 003h
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	call lmmm
	pop hl
	ld de,00004h
	add hl,de
	pop bc
	djnz l8348h
	ret
	call page_a000_38
	ld de,idx0
	call apply_idx
	ld de,idx1
	call apply_idx
	call page_123
	ld a,(gfx_id)
	cp 002h
	ret nz
	ld a,001h
	ld (lim0),a
	ret
; DE points at an index. Store the byte at 0A727h + pager_index*8 + (DE) to DE+2.
apply_idx:
	ld a,(pager_index)
	add a,a
	add a,a
	add a,a
	ld hl,0a727h
	call add_hl_a
	ld a,(de)
	call add_hl_a
	inc e
	inc e
	ld a,(hl)
	ld (de),a
	ret
	ld c,000h
	ld a,(0d430h)
	cp 002h
	jr nc,l83c1h
	ld a,(pager_index)
	cp 007h
	jr nz,l83c1h
	ld a,(cell0)
	dec a
	cp 003h
	jr nc,l83c1h
	ld a,(cell1)
	sub 005h
	cp 002h
	jr nc,l83c1h
	inc c
l83c1h:
	ld a,c
	ld (0caa9h),a
	ret
	ld b,000h
	ld a,(pager_index)
	cp 004h
	jr nz,l83d7h
	ld a,(screen_id)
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
	ld a,(pager_index)
	dec a
	ld d,a
	cp 006h
	ret nc
	ld bc,(cell0)
	ld a,b
	cp 007h
	ret nz
	ld a,c
	cp 003h
	ret nz
	ld a,d
	ld hl,l8409h
	call lookup_word
	ld de,05888h
	ld a,l
	call lmmm8_other
	ld d,060h
	ld a,h
	jp lmmm8_other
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
	call fill_byte
	cp 008h
	ret nz
	jp 06a6bh
	xor a
	ld (vram_page),a
	ld (0cafbh),a
	call blank_on
	ld bc,00007h
	call set_vreg
	call page_a000_2f
	ld de,0aad9h
	ld hl,0aae7h
	call draw_00
	ld a,055h
	ld (0ca75h),a
	ld hl,00100h
	ld (idx0),hl
	ld d,h
	call clear_page
	ld d,l
	ld e,l
	ld hl,0bd48h
	ld bc,00a1bh
	call sub_6d8ah
	call sub_8502h
	call page_a000_38
	ld hl,0bc23h
	call set_colors
	call page_123
	jp sub_6dbbh
	call sub_8475h
	jp after_123_a000_0a
sub_8475h:
	call sub_8502h
	ld a,(near_id)
	or a
	jp nz,l84fah
	call page_a000_38
	ld a,(gfx_id)
	and a
	jr nz,l84c7h
	ld hl,0e740h
	ld a,(screen_id)
	ld d,a
	call add_hl_a
	ld b,(hl)
	ld a,(pager_index)
	ld c,a
	ld hl,0b76fh
	call lookup_word
	ld a,b
	call lookup_word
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
	call set_colors
	call page_123
	ld a,(0cadfh)
	or a
	ret z
	jp 06df4h
l84c7h:
	ld a,(gfx_id)
	ld hl,0b8a0h
	call lookup_word
	call set_colors
	ld a,(screen_id)
	dec a
	jp nz,page_123
	ld a,(gfx_id)
	cp 018h
	jr z,l84ebh
	cp 039h
	jp nz,page_123
	ld hl,0bb35h
	jr l84eeh
l84ebh:
	ld hl,0babeh
l84eeh:
	call set_colors
	jp page_123
	call l84fah
	jp page_a000_08
l84fah:
	ld hl,0b98ah
l84fdh:
	call page_a000_38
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
	call lookup_word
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
	call page_a000_38
	call set_colors
	jp after_123_a000_07
	call sub_8559h
	call grid_hmmm2_page_40
	call sub_8541h
	jp after_123_a000_09
sub_8541h:
	call sub_8559h
	jp l62b1h
	call sub_854dh
	jp page_a000_09
sub_854dh:
	call sub_8559h
	call grid_hmmm2_other_40
	call sub_8541h
	jp page_123
sub_8559h:
	call page_a000_38
	ld hl,0ae3bh
	ld de,06040h
	ld bc,00605h
	ret
	call page_a000_38
	ld hl,0ae59h
	ld de,04800h
	ld bc,0050ch
	call grid_lmmm2_other_c0
	jp after_123_a000_09
	call page_a000_25
	ld de,0b809h
	ld hl,0b845h
	call draw_60
	jp after_123_a000_07
	call sub_8593h
	jp page_123
	call sub_8593h
	jp after_123_a000_09
sub_8593h:
	call page_a000_25
	ld de,0b34ah
	ld hl,0e200h
	jr l85eeh
	call sub_85b0h
	jp page_a000_09
	call sub_85b0h
	jp after_123_a000_09
	call sub_85b0h
	jp after_123_a000_0a
sub_85b0h:
	ld de,0b007h
	call sub_85b9h
	ld de,0af4ch
sub_85b9h:
	call page_a000_25
	call unpack_vram_hdr
	jp page_123
sub_85c2h:
	ld de,0b7a1h
	jr sub_85b9h
	ld de,0b030h
l85cah:
	call page_a000_25
	call unpack_vram_hdr
	jp after_123_a000_0a
	ld de,0b04ah
	jr l85cah
	ld de,0b060h
	jr l85cah
	call page_a000_25
	ld de,0b078h
	jr l85ebh
	call page_a000_25
	ld de,0b159h
l85ebh:
	ld hl,0e000h
l85eeh:
	ld a,001h
	call unpack_vram
	jp after_123_a000_0a
	call page_a000_25
	ld de,0b1e6h
	jr l85ebh
	call page_a000_25
	ld de,0b2d5h
	call unpack_vram_hdr
	call after_123_a000_0a
	ld hl,0f800h
	ld de,0f890h
	ld c,004h
	jp vram_rev
	call sub_8621h
	jp after_123_a000_0a
	ld a,(0d7dah)
	bit 6,a
	ret z
sub_8621h:
	ld a,(pager_index)
	cp 012h
	ret nz
	ld a,(screen_id)
	cp 00ch
	ret nc
	call page_a000_2f
	ld de,0bf13h
	call unpack_vram_hdr
	ld de,0be56h
	call unpack_vram_hdr
	push ix
	ld ix,0bf0ah
	call walk_f800
	pop ix
	jp page_123
	call page_a000_25
	ld de,0b3a6h
	call unpack_vram_hdr
	jp after_123_a000_09
	ld b,000h
	push af
	ld a,b
	ld (0caceh),a
	pop af
	call page_a000_08
	call sub_8667h
	jp page_123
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
	call lookup_byte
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
	call page_a000_08
	call sub_872eh
	jp page_123
sub_872eh:
	cp 018h
	jr c,l8734h
	sub 018h
l8734h:
	push af
	ld de,0bfbdh
	call lookup_de
	ld hl,00000h
	push bc
l873fh:
	add hl,de
	djnz l873fh
	pop bc
	pop af
	push hl
	ld de,0bfc9h
	call lookup_de
	ld hl,00000h
l874eh:
	add hl,de
	djnz l874eh
	ex de,hl
	pop hl
	ret
	call page_a000_06
	call 0aa49h
	jp page_123
	ld a,01eh
	ld (0d417h),a
	ld hl,0ce00h
	ld bc,005ffh
	jp fill_byte
	call page_a000_38
	call sub_877fh
l8771h:
	call page_123
	jp page_a000_0e
	call page_a000_38
	call sub_87adh
	jr l8771h
sub_877fh:
	ld a,(hl)
	cp 0ffh
	ret z
	ld a,(gfx_id)
	or a
	jr nz,l8795h
	ld a,(screen_id)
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
	call lookup_word
	ld ix,0e280h
	ld b,001h
l87b9h:
	ld a,(hl)
	cp 0ffh
	ret z
	ld de,0a62eh
	add a,a
	add a,a
	call add_de_a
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
	call page_a000_38
	ld hl,0a67eh
	call lookup_byte
	jr l8810h
sub_87f4h:
	call page_a000_38
	ld l,a
	ld a,(gfx_id)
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
	call lookup_word
l8810h:
	jp page_123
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
	call page_a000_38
	dec a
	call lookup_word
	jp after_123_a000_0a
	call page_a000_06
	ld hl,0bdd2h
	call lookup_word
	jr l884ah
	call page_a000_06
l884ah:
	ld a,(0cab5h)
	call lookup_word
	jr l887bh
sub_8852h:
	ld hl,0beach
; One byte pair per dir (index base 1).
; actor.pos0 = pos0 + (0cb43h) + pair[0]; actor.pos1 = pos1 + pair[1].
; actor.pos0_frac and actor.pos1_frac are cleared.
sub_8855h:
	call page_a000_06
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(pos0)
	ld b,a
	ld a,(0cb43h)
	add a,b
	add a,(hl)
	ld (ix+actor.pos0),a
	inc hl
	ld a,(pos1)
	add a,(hl)
	ld (ix+actor.pos1),a
	xor a
	ld (ix+actor.pos0_frac),a
	ld (ix+actor.pos1_frac),a
l887bh:
	jp page_123
sub_887eh:
	ld a,(dir)
sub_8881h:
	call page_a000_06
	dec a
	add a,a
	add a,a
	call add_hl_a
	call 06406h
	ld bc,00004h
	ldir
	jr l887bh
	call page_a000_06
	call 0aebbh
	jp page_123
	ld a,(near_id)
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
	call add_hl_a
	djnz l88a9h
	ret
sub_88bdh:
	ld a,(active_id)
	cp 00ah
	ret z
	ld a,(dir)
	dec a
	ret nz
	ld b,(hl)
	inc l
	ld a,(pos0)
	sub (hl)
	cp 008h
	ret nc
	inc l
	ld a,(pos1)
	sub (hl)
	cp 010h
	ret nc
	ld a,b
	ld (near_id),a
	push af
	call sub_8982h
	call phase_refresh
	call sub_708eh
	ld a,(pos0)
	sub 020h
	ld (0e204h),a
	ld a,(pos1)
	ld (0e205h),a
	ld a,0aeh
	ld (pos0),a
	ld a,060h
	ld (pos1),a
	call 0b4d1h
	ld a,012h
	ld (lim0),a
	call sub_8281h
	call 059efh
	call l84fah
	call flip_page
	call phase_strip
	call call_6ab3
	pop af
	call page_a000_0a
	call 0a0d3h
	call page_123
	call pins_near
	scf
	ret
l8928h:
	ld a,(moved)
	and a
	ret nz
	ld a,(dir)
	dec a
	dec a
	ret nz
	ld a,(pos0)
	sub 0b0h
	cp 008h
	ret nc
	ld a,(pos1)
	sub 038h
	cp 050h
	ret nc
	ld hl,near_id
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
	ld (pos0),a
	ld d,a
	inc l
	ld a,(hl)
	add a,00ch
	ld (pos1),a
	ld e,a
	ld a,(0d416h)
	ld (0d451h),a
	ld (0d452h),de
	call sub_8982h
	ld c,002h
	call call_bdbd
	call show_list_go
	call 059efh
	jp rebuild_1
sub_8982h:
	xor a
	ld (0dff8h),a
	ld hl,0df80h
	ld bc,0003fh
	call fill_byte
	ld hl,0cb80h
	ld bc,0005fh
	jp fill_byte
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
	ld a,(busy)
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
	call call_b3e5
	call 06c33h
l8a12h:
	call sub_89c7h
	ld a,(phase)
	cp 002h
	jp nc,l8a9ah
	dec a
	jp z,079bch
	call sub_7ce6h
	ld a,(0ca64h)
	and a
	jr z,l8a2dh
	ld hl,06b89h
l8a2dh:
	ld (stub_ptr),hl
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
	ld hl,(stub_ptr)
	ld de,00000h
	ld (stub_ptr),de
	ld de,06a11h
	call DCOMPR
	jr nz,l8a5bh
	ld de,06b89h
	ld (stub_ptr),de
	ld a,0b4h
	ld (0ca18h),a
l8a5bh:
	ld a,(0ca77h)
	and a
	jr nz,l8a6fh
	ld a,(0ca64h)
	and a
	jr nz,l8a6fh
	ld a,(gfx_id)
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
	ld a,(phase)
	cp 002h
	jp c,l89f4h
l8a8bh:
	ld hl,00000h
	ld (stub_ptr),hl
	call sub_89c7h
	ld a,(0d430h)
	dec a
	jr z,l8aafh
l8a9ah:
	call 0799bh
	jp c,06b7dh
	ld a,(pager_index)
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
; Page bank 0A at A000h, call 0BC27h, and return through banks 1-3.
call_bc27:
	call page_a000_0a
	call 0bc27h
	jr ret_123a
; Page bank 07 at A000h, call 0A000h, and return through banks 1-3.
call_a000_07:
	call page_a000_07
	call 0a000h
ret_123a:
	jp page_123
; Page bank 07 at A000h, call 0A009h, and return through banks 1-3.
call_a009:
	call page_a000_07
	call 0a009h
	jr ret_123
; Page bank 07 at A000h, call 0A985h, and return through banks 1-3.
call_a985:
	call page_a000_07
	call 0a985h
	jr ret_123
; Page bank 07 at A000h, call 0A996h, and return through banks 1-3.
call_a996:
	call page_a000_07
	call 0a996h
	jr ret_123
; Page bank 07 at A000h, call call_a387, and return through banks 1-3.
call_9bdb:
	call page_a000_07
	call call_a387
	jr ret_123
; jt_bd33 entry 0. Page bank 0A at A000h, call 0A1C1h, and return through banks 1-3.
call_a1c1:
	call page_a000_0a
	call 0a1c1h
	jr ret_123
; Page bank 0A at A000h, call 0A234h, and return through banks 1-3.
call_a234:
	call page_a000_0a
	call 0a234h
	jr ret_123
; Page bank 0B at A000h, call 0A3C4h, and return through banks 1-3.
call_a3c4:
	call page_a000_0b
	call 0a3c4h
	jr ret_123
; Page bank 0B at A000h, call 0A389h, and return through banks 1-3.
call_a389:
	call page_a000_0b
	call 0a389h
	jr ret_123
; Page bank 09 at A000h, call 0A000h, and return through banks 1-3.
call_a000_09:
	call page_a000_09
	call 0a000h
	jr ret_123
; Page bank 09 at A000h, call 0A07Bh, and return through banks 1-3.
call_a07b:
	call page_a000_09
	call 0a07bh
	jr ret_123
; Page bank 09 at A000h, call 0B68Eh, and return through banks 1-3.
call_b68e:
	call page_a000_09
	call 0b68eh
	jr ret_123
; jt_bd33 entry 1. Page bank 0B at A000h, call 0BBFBh, and return through banks 1-3.
call_bbfb:
	call page_a000_0b
	call 0bbfbh
	jr ret_123
; Page bank 0B at A000h, call 0AF47h, and return through banks 1-3.
call_af47:
	call page_a000_0b
	call 0af47h
	jr ret_123
; Page bank 0B at A000h, call 0B056h, and return through banks 1-3.
call_b056:
	call page_a000_0b
	call 0b056h
	jr ret_123
; Page bank 0B at A000h, call 0AEE4h, and return through banks 1-3.
call_aee4:
	call page_a000_0b
	call 0aee4h
	jr ret_123
; Page bank 09 at A000h, call 0A163h, and return through banks 1-3.
call_a163:
	call page_a000_09
	call 0a163h
ret_123:
	jp page_123
; Page bank 09 at A000h, call 0A588h, and return through banks 1-3.
call_a588:
	call page_a000_09
	call 0a588h
	jr ret_123
; Page bank 09 at A000h, call 0A1A1h, and return through banks 1-3.
call_a1a1:
	call page_a000_09
	call 0a1a1h
	jr ret_123
; Page bank 0B at A000h, call 0B23Fh, and return through banks 1-3.
call_b23f:
	call page_a000_0b
	call 0b23fh
	jr ret_123
; Page bank 0B at A000h, call 0BD31h, and return through banks 1-3.
call_bd31:
	call page_a000_0b
	call 0bd31h
	jr ret_123
; Page bank 0E at A000h, call 0B712h, and return through banks 1-3.
call_b712:
	call page_a000_0e
	call 0b712h
	jr ret_123
; Page bank 0A at A000h, call 0A65Eh, and return through banks 1-3.
call_a65e:
	call page_a000_0a
	call 0a65eh
	jr ret_123
; Page bank 0B at A000h, call 0B494h, and return through banks 1-3.
call_b494:
	call page_a000_0b
	call 0b494h
	jr ret_123
; Page bank 0B at A000h, call 0B66Eh, and return through banks 1-3.
call_b66e:
	call page_a000_0b
	call 0b66eh
	jr ret_123
; jt_a216 handler. Page bank 0B at A000h, call 0A000h, and return through banks 1-3.
call_a000_0b:
	call page_a000_0b
	call 0a000h
	jr ret_123
; Page bank 0B at A000h, call 0A117h, and return through banks 1-3.
call_a117:
	call page_a000_0b
	call 0a117h
	jr ret_123
; Page bank 07 at A000h, call 0AB44h, and return through banks 1-3.
call_ab44:
	call page_a000_07
	call 0ab44h
	jr ret_123
; Page banks 1-3, then bank 0B at A000h. Call 0B9C1h and return through banks 1-3.
call_b9c1:
	call after_123_a000_0b
	call 0b9c1h
	jr ret_123
; Page banks 1-3, then bank 0B at A000h. Call 0BA03h and return through banks 1-3.
call_ba03:
	call after_123_a000_0b
	call 0ba03h
	jr ret_123
; Page bank 0A at A000h, call 0BFBCh, and return through banks 1-3.
call_bfbc:
	call page_a000_0a
	call 0bfbch
	jr ret_123
; Page bank 07 at A000h, call 0B5AFh, and return through banks 1-3.
call_b5af:
	call page_a000_07
	call 0b5afh
	jr ret_123
; Page banks 1-3, then bank 07 at A000h. Call 0AED1h and return through banks 1-3.
call_aed1:
	call after_123_a000_07
	call 0aed1h
	jr ret_123b
; Page banks 1-3, then bank 07 at A000h. Call 0AF0Dh and return through banks 1-3.
call_af0d:
	call after_123_a000_07
	call 0af0dh
	jr ret_123b
; Page banks 1-3, then bank 07 at A000h. Call 0B6CCh and return through banks 1-3.
; Bit 0 of pin.coord_l clear takes this path.
call_b6cc:
	call after_123_a000_07
	call 0b6cch
	jr ret_123b
; Page banks 1-3, then bank 07 at A000h. Call 0B5CCh and return through banks 1-3.
; Bit 0 of pin.coord_l set takes this path.
call_b5cc:
	call after_123_a000_07
	call 0b5cch
	jr ret_123b
; Page bank 0B at A000h, call 0BDBDh, and return through banks 1-3.
call_bdbd:
	call page_a000_0b
	call 0bdbdh
ret_123b:
	jp page_123
; Page bank 0A at A000h, call 0BED4h and 0BC59h, and return through banks 1-3.
call_bed4:
	call page_a000_0a
	call 0bed4h
	call 0bc59h
	jr ret_123b
; Page bank 06 at A000h, call 0A6F9h, and return through banks 1-3.
call_a6f9:
	call page_a000_06
	call 0a6f9h
	jr ret_123b
; Page bank 09 at A000h, call 0B62Fh, and return through banks 1-3.
call_b62f:
	call page_a000_09
	call 0b62fh
	jr ret_123b
; Page bank 06 at A000h, call 0A0ABh, and return through banks 1-3.
call_a0ab:
	call page_a000_06
	call 0a0abh
	jr ret_123b
; Page bank 06 at A000h, call 0A598h, and return through banks 1-3.
call_a598:
	call page_a000_06
	call 0a598h
	jr ret_123b
; Page bank 0A at A000h, call 0BA03h, and return through banks 1-3.
call_ba03_0a:
	call page_a000_0a
	call 0ba03h
	jr ret_123b
; Call l8a9ah. That routine jumps away, so the return through banks 1-3 and bank 09 is not reached.
call_8a9a:
	call l8a9ah
	jr back_09a
; Call sub_8475h with banks 1-3 mapped, then page them again and return through bank 09.
call_8475:
	call page_123
	call sub_8475h
back_09a:
	jp after_123_a000_09
; Page bank 0A at A000h, call 0BED4h and 0BC59h, and return through bank 09.
call_bed4_09:
	call page_a000_0a
	call 0bed4h
	call 0bc59h
	jr ret_09
; Call load_gfx and return through bank 09 at A000h.
load_gfx_09:
	call load_gfx
	jr ret_09
; Call call_b3e5 with banks 1-3 mapped, and return through bank 09.
call_9319:
	call page_123
	call call_b3e5
	jr ret_09
; Call 0B563h with banks 1-3 mapped, and return through bank 09.
call_b563:
	call page_123
	call 0b563h
	jr ret_09
; Call 0B4E6h with banks 1-3 mapped, and return through bank 09.
call_b4e6:
	call page_123
	call 0b4e6h
	jr ret_09
; Call 0B5B5h with banks 1-3 mapped, and return through bank 09.
call_b5b5:
	call page_123
	call 0b5b5h
	jr ret_09
; Call 0B593h with banks 1-3 mapped, and return through bank 09.
call_b593:
	call page_123
	call 0b593h
	jr ret_09
; Call 0B4E0h with banks 1-3 mapped, and return through bank 09.
call_b4e0:
	call page_123
	call 0b4e0h
	jr ret_09
; Call 0B404h with banks 1-3 mapped, and return through bank 09.
call_b404:
	call page_123
	call 0b404h
	jr ret_09
; Call 0B0DCh with banks 1-3 mapped, and return through bank 09.
call_b0dc:
	call page_123
	call 0b0dch
	jr ret_09
; Call 0B607h with banks 1-3 mapped, and return through bank 09.
call_b607:
	call page_123
	call 0b607h
	jr ret_09
; Call 0B610h with banks 1-3 mapped, and return through bank 09.
call_b610:
	call page_123
	call 0b610h
	jr ret_09
; Call 0B603h with banks 1-3 mapped, and return through bank 09.
call_b603:
	call page_123
	call 0b603h
	jr ret_09
; Call 0B5FFh with banks 1-3 mapped, and return through bank 09.
call_b5ff:
	call page_123
	call 0b5ffh
	jr ret_09
; Call 0B601h with banks 1-3 mapped, and return through bank 09.
call_b601:
	call page_123
	call 0b601h
	jr ret_09
; Call 0B63Eh with banks 1-3 mapped, and return through bank 09.
call_b63e:
	call page_123
	call 0b63eh
ret_09:
	jp page_a000_09
; Call commit_step with banks 1-3 mapped, and return through bank 09.
call_9430:
	call page_123
	call commit_step
	jr ret_09
; Call 0B6C8h with banks 1-3 mapped, and return through bank 09.
call_b6c8:
	call page_123
	call 0b6c8h
	jr ret_09
; Call 0B68Eh with banks 1-3 mapped, and return through bank 09.
call_b68e_09:
	call page_123
	call 0b68eh
	jr ret_09
; Call sub_8507h and return through bank 09 at A000h.
call_8507:
	call sub_8507h
	jr ret_09
; Call 0B67Dh with banks 1-3 mapped, and return through bank 09.
call_b67d:
	call page_123
	call 0b67dh
	jr ret_09
; Page banks 1-3, then bank 0A at A000h, call 0A6A4h, and return through bank 09.
call_a6a4:
	call after_123_a000_0a
	call 0a6a4h
	jr ret_09
; Page banks 1-3, then bank 0A at A000h, call 0A6C2h, and return through bank 09.
call_a6c2:
	call after_123_a000_0a
	call 0a6c2h
	jr ret_09
; Call 0B65Dh with banks 1-3 mapped, and return through bank 09.
call_b65d:
	call page_123
	call 0b65dh
	jr ret_09
; Call show_list and return through bank 09 at A000h.
show_list_09:
	call show_list
	jr ret_09
; Call 0B0F6h with banks 1-3 mapped, and return through bank 09.
call_b0f6:
	call page_123
	call test_d7d0
	jr ret_09
; Call 07C0Eh with banks 1-3 mapped, and return through bank 09.
call_7c0e:
	call page_123
	call 07c0eh
	jr ret_09
; Call sub_7c20h with banks 1-3 mapped, and return through bank 09.
call_7c20:
	call page_123
	call sub_7c20h
	jr ret_09
; Call map_123 with banks 1-3 mapped, and return through bank 09.
map_123_09:
	call page_123
	call map_123
	jr ret_09
; Call draw_map_page with banks 1-3 mapped, and return through bank 09.
draw_map_page_09:
	call page_123
	call draw_map_page
	jr ret_09
; Call draw_map with banks 1-3 mapped, and return through bank 09.
draw_map_09:
	call page_123
	call draw_map
	jr ret_09
; Call grid_copy and return through bank 09 at A000h.
grid_copy_09:
	call grid_copy
	jr ret_09
; Page banks 1-3, then bank 0A at A000h, call 0BCE4h, and return through banks 1-3 and bank 0F.
call_bce4:
	call after_123_a000_0a
	call 0bce4h
	jr ret_0f
; Call rebuild_1 and return through banks 1-3 and bank 0F.
rebuild_1_0f:
	call rebuild_1
	jr ret_0f
; Call rebuild_0 and return through banks 1-3 and bank 0F.
rebuild_0_0f:
	call rebuild_0
	jr ret_0f
; Call show_list_go and return through banks 1-3 and bank 0F.
show_list_go_0f:
	call show_list_go
	jr ret_0f
; Call rebuild_gfx_1 and return through banks 1-3 and bank 0F.
rebuild_gfx_1_0f:
	call rebuild_gfx_1
	jr ret_0f
; Call frame_other and return through banks 1-3 and bank 0F.
frame_other_0f:
	call frame_other
	jr ret_0f
; Call sub_804eh and return through banks 1-3 and bank 0F.
call_804e:
	call sub_804eh
	jr ret_0f
; Call pack_screens and return through banks 1-3 and bank 0F.
pack_screens_0f:
	call pack_screens
ret_0f:
	jp after_123_a000_0f
; Call draw_chrome and return through banks 1-3 and bank 0F.
draw_chrome_0f:
	call draw_chrome
	jr ret_0f
; Call set_pager and return through banks 1-3 and bank 0F.
set_pager_0f:
	call set_pager
	jr ret_0f
; Call sub_7c77h and return through banks 1-3 and bank 0F.
call_7c77_0f:
	call sub_7c77h
	jr ret_0f
; Page bank 0B at A000h, call 0BDBDh, and return through banks 1-3 and bank 0F.
call_bdbd_0f:
	call page_a000_0b
	call 0bdbdh
	jr ret_0f
; Page bank 0A at A000h, call 0B9E5h, and return through banks 1-3 and bank 0F.
call_b9e5:
	call page_a000_0a
	call 0b9e5h
	jr ret_0f
; Call 0B4D1h with banks 1-3 mapped, and return through bank 07.
call_b4d1:
	call page_123
	call 0b4d1h
	jr ret_07
; Call 0B0F6h with banks 1-3 mapped, and return through bank 07.
call_b0f6_07:
	call page_123
	call test_d7d0
ret_07:
	jp page_a000_07
; Call show_list and return through bank 07 at A000h.
show_list_07:
	call show_list
	jr ret_07
; Call sub_7c77h, then page banks 1-3 and return through bank 07.
call_7c77_07:
	call sub_7c77h
	jr ret_07a
; Call 0BDA5h with banks 1-3 mapped, then page them again and return through bank 07.
call_bda5:
	call page_123
	call 0bda5h
	jr ret_07a
; Call set_pager, then page banks 1-3 and return through bank 07.
set_pager_07:
	call set_pager
	jr ret_07a
; Page bank 0B at A000h, call 0AEE4h, then page banks 1-3 and return through bank 07.
call_aee4_07:
	call page_a000_0b
	call 0aee4h
	jr ret_07a
; Call 0BE51h with banks 1-3 mapped, then page them again and return through bank 07.
call_be51_07:
	call page_123
	call 0be51h
	jr ret_07a
; Page bank 0A at A000h, call 0BFBCh, then page banks 1-3 and return through bank 07.
call_bfbc_07:
	call page_a000_0a
	call 0bfbch
	jr ret_07a
; Call 0B1BEh with banks 1-3 mapped, then page them again and return through bank 07.
call_b1be:
	call page_123
	call 0b1beh
	jr ret_07a
; Call 0AC02h with banks 1-3 mapped, then page them again and return through bank 07.
call_ac02:
	call page_123
	call 0ac02h
ret_07a:
	jp after_123_a000_07
; Call draw_bar, then page banks 1-3 and return through bank 07.
draw_bar_07:
	call draw_bar
	jr ret_07a
; Call arm_cb3d with banks 1-3 mapped, then page them again and return through bank 07.
call_9fe6:
	call page_123
	call arm_cb3d
	jr ret_07a
; Call 0BD82h with banks 1-3 mapped, then page them again and return through bank 07.
call_bd82:
	call page_123
	call 0bd82h
	jr ret_07a
; Page bank 0B at A000h, call 0BDBDh, then page banks 1-3 and return through bank 07.
call_bdbd_07:
	call page_a000_0b
	call 0bdbdh
	jr ret_07a
; Call set_pager and return through banks 1-3 and bank 08.
set_pager_08:
	call set_pager
	jr ret_08
; Call 06FD5h with banks 1-3 mapped, then page them again and return through bank 08.
call_6fd5:
	call page_123
	call 06fd5h
	jr ret_08
; Call 0B603h with banks 1-3 mapped, then page them again and return through bank 08.
call_b603_08:
	call page_123
	call 0b603h
	jr ret_08
; Call 0B63Eh with banks 1-3 mapped, then page them again and return through bank 08.
call_b63e_08:
	call page_123
	call 0b63eh
ret_08:
	jp after_123_a000_08
; Call 0B67Dh with banks 1-3 mapped, then page them again and return through bank 08.
call_b67d_08:
	call page_123
	call 0b67dh
	jr ret_08
; Call 0B6C8h with banks 1-3 mapped, then page them again and return through bank 08.
call_b6c8_08:
	call page_123
	call 0b6c8h
	jr ret_08
; Call set_pager and return through banks 1-3 and bank 09.
set_pager_09:
	call set_pager
	jr ret_09b
; Call 0B814h with banks 1-3 mapped, then page them again and return through bank 09.
call_b814:
	call page_123
	call 0b814h
	jr ret_09b
; Call 0B8ACh with banks 1-3 mapped, then page them again and return through bank 09.
call_b8ac:
	call page_123
	call 0b8ach
	jr ret_09b
; Call 0B866h with banks 1-3 mapped, then page them again and return through bank 09.
call_b866:
	call page_123
	call 0b866h
	jr ret_09b
; Call sub_6e18h and return through banks 1-3 and bank 09.
call_6e18:
	call sub_6e18h
	jr ret_09b
; Page banks 1-3, then bank 0F at A000h, call 0A316h, and return through banks 1-3 and bank 09.
call_a316:
	call after_123_a000_0f
	call 0a316h
	jr ret_09b
; Call 06FD5h with banks 1-3 mapped, then page them again and return through bank 09.
call_6fd5_09:
	call page_123
	call 06fd5h
	jr ret_09b
; Page bank 06 at A000h, call 0AEFFh, then page banks 1-3 and return through bank 09.
call_aeff:
	call page_a000_06
	call 0aeffh
	jr ret_09b
; Call draw_pins with banks 1-3 mapped, then page them again and return through bank 09.
call_924d:
	call page_123
	call draw_pins
	jr ret_09b
; Call 0BE51h with banks 1-3 mapped, then page them again and return through bank 09.
call_be51_09:
	call page_123
	call 0be51h
	jr ret_09b
; Page banks 1-3, then bank 0B at A000h, call 0A601h, and return through banks 1-3 and bank 09.
call_a601:
	call after_123_a000_0b
	call 0a601h
	jr ret_09b
; Call sweep_frame and call_6ce0 with banks 1-3 mapped, and return through banks 1-3 and bank 09.
sweep_6ce0:
	call page_123
	call sweep_frame
	call call_6ce0
ret_09b:
	jp after_123_a000_09
; Call 0B3E8h with banks 1-3 mapped, then page them again and return through bank 09.
call_b3e8:
	call page_123
	call 0b3e8h
	jr ret_09b
; Call flip_sat and return through banks 1-3 and bank 09.
flip_sat_09:
	call flip_sat
	jr ret_09b
; Call sub_67f5h and return through banks 1-3 and bank 09.
call_67f5:
	call sub_67f5h
	jr ret_09b
; Call sub_7c77h and return through banks 1-3 and bank 09.
call_7c77_09:
	call sub_7c77h
	jr ret_09b
; Call l84fah with banks 1-3 mapped, then page them again and return through bank 09.
call_84fa:
	call page_123
	call l84fah
	jr ret_09b
; Page bank 0B at A000h, call 0BE0Fh, then page banks 1-3 and return through bank 09.
call_be0f:
	call page_a000_0b
	call 0be0fh
	jr ret_09b
; Page bank 0B at A000h, call 0BE6Bh, then page banks 1-3 and return through bank 09.
call_be6b:
	call page_a000_0b
	call 0be6bh
	jr ret_09b
; Page bank 0B at A000h, call 0BE94h, then page banks 1-3 and return through bank 09.
call_be94:
	call page_a000_0b
	call 0be94h
	jr ret_09b
; Page bank 0B at A000h, call 0BEA2h, then page banks 1-3 and return through bank 09.
call_bea2:
	call page_a000_0b
	call 0bea2h
	jr ret_09b
; Page banks 1-3, then bank 0B at A000h, call 0BF0Fh, and return through banks 1-3 and bank 09.
call_bf0f:
	call after_123_a000_0b
	call 0bf0fh
	jr ret_09b
; Call sub_7ce6h, page banks 1-3 and bank 09, store HL at CA20h, and jump to HL.
call_7ce6:
	call sub_7ce6h
	call after_123_a000_09
	ld (0ca20h),hl
	jp (hl)
; Call 0B4E0h with banks 1-3 mapped, then page them again and return through bank 0A.
call_b4e0_0a:
	call page_123
	call 0b4e0h
	jr ret_0a
; Call set_pager and return through banks 1-3 and bank 0A.
set_pager_0a:
	call set_pager
	jr ret_0a
; Call flip_sat and return through banks 1-3 and bank 0A.
flip_sat_0a:
	call flip_sat
	jr ret_0a
; Call sub_67f5h and return through banks 1-3 and bank 0A.
call_67f5_0a:
	call sub_67f5h
ret_0a:
	jp after_123_a000_0a
; Call upload_sprites and return through banks 1-3 and bank 0A.
upload_sprites_0a:
	call upload_sprites
	jr ret_0a
; Call 0B1A3h with banks 1-3 mapped, then page them again and return through bank 0A.
call_b1a3:
	call page_123
	call 0b1a3h
	jr ret_0a
; Call sub_89d2h and return through banks 1-3 and bank 0A.
call_89d2:
	call sub_89d2h
	jr ret_0a
; Call 0AF05h with banks 1-3 mapped, and return through bank 06.
call_af05_06:
	call page_123
	call 0af05h
ret_06:
	jp page_a000_06
; Call sub_7c77h and return through bank 06 at A000h.
call_7c77_06:
	call sub_7c77h
	jr ret_06
; Call call_a3c8 with banks 1-3 mapped, and return through bank 0E.
call_9db1:
	call page_123
	call call_a3c8
	jr ret_0e
; Call load_gfx and return through bank 0E at A000h.
load_gfx_0e:
	call load_gfx
	jr ret_0e
; Call 0AF05h with banks 1-3 mapped, and return through bank 0E.
call_af05_0e:
	call page_123
	call 0af05h
ret_0e:
	jp page_a000_0e
; Call call_b3e5 with banks 1-3 mapped, then page them again and return through bank 0B.
call_9319_0b:
	call page_123
	call call_b3e5
	jr ret_0b
; Call 07F37h with banks 1-3 mapped, then page them again and return through bank 0B.
call_7f37:
	call page_123
	call 07f37h
	jr ret_0b
; Call 0B1BEh with banks 1-3 mapped, then page them again and return through bank 0B.
call_b1be_0b:
	call page_123
	call 0b1beh
	jr ret_0b
; Call 0B1F5h with banks 1-3 mapped, then page them again and return through bank 0B.
call_b1f5:
	call page_123
	call 0b1f5h
	jr ret_0b
; Call 0B3A6h with banks 1-3 mapped, then page them again and return through bank 0B.
call_b3a6:
	call page_123
	call 0b3a6h
	jr ret_0b
; Call 0B289h with banks 1-3 mapped, then page them again and return through bank 0B.
call_b289:
	call page_123
	call 0b289h
	jr ret_0b
; Call 0B322h with banks 1-3 mapped, then page them again and return through bank 0B.
call_b322:
	call page_123
	call 0b322h
	jr ret_0b
; Call map_blocked with banks 1-3 mapped, then page them again and return through bank 0B.
map_blocked_0b:
	call page_123
	call map_blocked
	jr ret_0b
; Call sub_887eh and return through banks 1-3 and bank 0B.
call_887e:
	call sub_887eh
	jr ret_0b
; Call sub_8881h and return through banks 1-3 and bank 0B.
call_8881:
	call sub_8881h
	jr ret_0b
; Call sub_8855h and return through banks 1-3 and bank 0B.
call_8855:
	call sub_8855h
	jr ret_0b
; Call sub_8852h and return through banks 1-3 and bank 0B.
call_8852:
	call sub_8852h
ret_0b:
	jp after_123_a000_0b
; Call sub_8725h and return through banks 1-3 and bank 0B.
call_8725:
	call sub_8725h
	jr ret_0b
; Call 0B1BAh with banks 1-3 mapped, then page them again and return through bank 0B.
call_b1ba:
	call page_123
	call 0b1bah
	jr ret_0b
; Call 0AF05h with banks 1-3 mapped, then page them again and return through bank 0B.
call_af05_0b:
	call page_123
	call 0af05h
	jr ret_0b
; Call call_6e70 and return through banks 1-3 and bank 0B.
call_6e70_0b:
	call call_6e70
	jr ret_0b
; Call 0B19Ah with banks 1-3 mapped, then page them again and return through bank 0B.
call_b19a:
	call page_123
	call 0b19ah
	jr ret_0b
; Call 0B132h with banks 1-3 mapped, then page them again and return through bank 0B.
call_b132:
	call page_123
	call 0b132h
	jr ret_0b
; Call 0B11Fh with banks 1-3 mapped, then page them again and return through bank 0B.
call_b11f:
	call page_123
	call 0b11fh
	jr ret_0b
; Call 0BE60h with banks 1-3 mapped, then page them again and return through bank 0B.
call_be60:
	call page_123
	call 0be60h
	jr ret_0b
; Call 0B108h with banks 1-3 mapped, then page them again and return through bank 0B.
call_b108:
	call page_123
	call 0b108h
	jr ret_0b
; Page bank 07 at A000h, call 0BF5Ch, and return through banks 1-3 and bank 0B.
call_bf5c:
	call page_a000_07
	call 0bf5ch
	jr ret_0b
; Page bank 07 at A000h, call 0BB10h, and return through banks 1-3.
call_bb10:
	call page_a000_07
	call 0bb10h
	jp page_123
; Fill D770h with 10h bytes of FFh, then store 20h, 22h, A4h, and 21h
; at D771h, D776h, D77Bh, and D77Ch. Fill D780h with four FFh.
init_d770:
	ld hl,0d770h
	ld bc,0000fh
	ld a,0ffh
	call fill_with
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
	jp fill_with
; Clear the pins, then fill them for pager_index. Pager 10h uses the list at
; BB03h. Any other pager looks up B6D7h, matches screen_id, and on a match
; looks up that byte in B7F2h. Returns through banks 1-3.
pins_pager:
	call page_a000_06
	call clear_pins
	ld a,(pager_index)
	cp 010h
	jr z,pins_pager_10
	ld hl,0b6d7h
	call lookup_word
	call match_screen
	jp c,pins_rest
	ld hl,0b7f2h
	call lookup_word
	call list_pins
pins_rest:
	call pin_from_rec
	call draw_pins
	jr pins_done
; Walk pairs at HL. FFh sets carry. A screen_id match returns the next byte in A.
match_screen:
	ld a,(hl)
	cp 0ffh
	jr nz,match_next
	scf
	ret
match_next:
	ld a,(screen_id)
	cp (hl)
	jr z,match_hit
	inc hl
	inc hl
	jr match_screen
match_hit:
	inc hl
	ld a,(hl)
	and a
	ret
pins_pager_10:
	ld hl,0bb03h
	call list_ca43
	call draw_pins
pins_done:
	jp page_123
; Return when near_id is 0. Otherwise clear the pins, look up near_id in
; B6FDh, and fill pins from that list. Returns through banks 1-3.
pins_near:
	call page_a000_06
	call clear_pins
	ld a,(near_id)
	or a
	ret z
	ld hl,0b6fdh
	call lookup_word
	call list_pins
	call draw_pins
	jr pins_done
; Clear the pins and fill them from the list for gfx_id - 1 at B719h.
; Returns through banks 1-3.
pins_gfx:
	call page_a000_06
	call clear_pins
	ld a,(gfx_id)
	dec a
	ld hl,0b719h
	call lookup_word
	call list_cells
	call sub_90ffh
	call draw_pins
	jr pins_done
; C, D, and E are the pin bytes. Clear bit 0 of D and of E. C below 23h
; or at least 2Ah calls call_bb10 first. Carry from place_pin jumps to pin_show.
try_pin:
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
	call call_bb10
	pop bc
	pop de
l9076h:
	push bc
	push de
	call note_pin
	pop de
	pop bc
	call place_pin
	ret nc
	jp pin_show
; Find an empty pin at D7C0h, four slots. Store C, E, and D.
; The fourth byte is 60h, 61h, 62h, or 3Fh when C is 23h, 24h, 29h, or anything else.
; Carry is set when a slot was free.
place_pin:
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
; gfx_id 29h packs cell0 and cell1 at D77Ah, then stores E and D.
; C = 23h stores C+80h at D770h and the pager and screen at D780h.
; C = 29h uses D775h and D782h. Any other C returns.
note_pin:
	ld a,(gfx_id)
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
	call store_ed
	ld a,(pager_index)
	ld (bc),a
	inc c
	ld a,(screen_id)
	ld (bc),a
	ret
l90e4h:
	ld hl,0d77ah
	ld a,(cell0)
	rlca
	rlca
	rlca
	rlca
	and 0f0h
	ld b,a
	ld a,(cell1)
	and 00fh
	or b
	ld (hl),a
	inc l
; Skip two bytes at HL, store E, then store D.
store_ed:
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
	jp cell_one
; Match pager_index and screen_id against D780h. On a match whose D770h
; byte is not FFh, write one pin into the first empty slot.
pin_from_rec:
	call find_rec
	ret nc
	ld a,(hl)
	cp 0ffh
	ret z
	ld de,0d7c0h
	ld b,000h
pin_slot:
	ld a,(de)
	or a
	jr z,write_pin
	inc b
	ld a,b
	cp 004h
	ret nc
	inc de
	inc de
	inc de
	inc de
	jr pin_slot
; Two records. D780h/D781h pair with D770h, and D782h/D783h pair with D775h.
; Carry returns HL at the matched D770h record.
find_rec:
	ld de,0d770h
	ld hl,0d780h
	ld b,002h
find_next:
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,find_skip
	inc l
	ld a,(screen_id)
	cp (hl)
	jr nz,find_skip
	pop hl
	ex de,hl
	scf
	ret
find_skip:
	pop hl
	inc l
	inc l
	inc e
	inc e
	inc e
	inc e
	inc e
	djnz find_next
	and a
	ret
; Zero the 16 bytes at D7C0h.
clear_pins:
	ld hl,0d7c0h
	ld bc,0000fh
	jp fill_byte
; Walk the list at HL until FFh and write each record into a pin slot.
list_pins:
	ld de,0d7c0h
	ld b,000h
l915ch:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call write_pin
	pop bc
	inc b
	jr l915ch
write_pin:
	call pin_kind
	jr c,skip_rec
store_pin:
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
skip_rec:
	inc hl
	inc hl
	inc hl
	ret
; Walk HL until FFh. Write a pin when the record matches cell0 and cell1.
list_cells:
	ld de,0d7c0h
	ld b,000h
cell_next:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call cell_one
	pop bc
	inc b
	jr cell_next
cell_one:
	call match_cell
	jr c,skip_rec
	call pin_kind
	jr c,skip_rec
	jr store_pin
; High nibble of (HL) is cell0 and the low nibble is cell1.
; A match steps HL. A miss steps past the record and sets carry.
; Bit 7 of the following byte skips one more byte.
match_cell:
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	ld b,a
	ld a,(cell0)
	cp b
	jr nz,cell_miss
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(cell1)
	cp b
	jr nz,cell_miss
	inc hl
	and a
	ret
cell_miss:
	inc hl
	bit 7,(hl)
	jr z,cell_skip
	inc hl
cell_skip:
	scf
	ret
; Walk HL until FFh. Write a pin when the high nibble matches CA43h
; and the low nibble matches screen_id.
list_ca43:
	ld de,0d7c0h
	ld b,000h
ca43_next:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call ca43_one
	pop bc
	inc b
	jr ca43_next
ca43_one:
	call match_ca43
	ret c
	call pin_kind
	jr c,skip_rec
	jr store_pin
; High nibble of (HL) is CA43h and the low nibble is screen_id.
; A match steps HL. A miss steps five bytes and sets carry.
match_ca43:
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	ld b,a
	ld a,(0ca43h)
	cp b
	jr nz,ca43_miss
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(screen_id)
	cp b
	jr nz,ca43_miss
	inc hl
	and a
	ret
ca43_miss:
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	scf
	ret
; C is the low 6 bits of (HL). Bit 6 sets B to 80h, otherwise B is 0.
; Bit 7 calls 0B0FEh. Clear calls 0B103h. Carry from that call skips the pin.
; Otherwise B is OR-ed with the record byte, and with 40h when bit 7 was set.
pin_kind:
	ld a,(hl)
	ld b,000h
	bit 6,a
	jr z,kind_lo
	ld b,080h
kind_lo:
	ld a,(hl)
	and 03fh
	ld c,a
	ld a,(hl)
	rla
	jr nc,kind_clear
	push bc
	push de
	call pin_b0fe
	pop de
	pop bc
	ret c
	ld a,(hl)
	or 040h
	or b
	ld b,a
	ret
; Page banks 1-3, call 0B0FEh with the next byte in A, and restore bank 06.
; Carry is set when that call returns non-zero.
pin_b0fe:
	inc hl
	ld a,(hl)
	push hl
	call page_123
	call 0b0feh
	call page_a000_06
	pop hl
	scf
	ret nz
	and a
	ret
kind_clear:
	push bc
	push de
	call pin_b103
	pop de
	pop bc
	ret c
	ld a,(hl)
	or b
	ld b,a
	ret
; Page banks 1-3, call 0B103h with the next byte in A, and restore bank 06.
; Carry is set when that call returns non-zero.
pin_b103:
	inc hl
	ld a,(hl)
	push hl
	call page_123
	call 0b103h
	call page_a000_06
	pop hl
	scf
	ret nz
	and a
	ret
; Save the rectangle under the new pin, then draw it.
pin_show:
	call save_pin
	jr pin_lmmm
; For each of the four pins, skip an empty kind and a field_03 with bit 7 set.
; Otherwise save the 20h by 10h rectangle and draw the pin.
draw_pins:
	ld hl,0d7c0h
	ld b,004h
draw_pin_next:
	ld a,(hl)
	or a
	jr z,draw_pin_step
	push hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	pop hl
	rla
	jr c,draw_pin_step
	push hl
	push bc
	call save_pin
	call pin_lmmm
	pop bc
	pop hl
draw_pin_step:
	ld de,00004h
	add hl,de
	djnz draw_pin_next
	ret
; Copy 20h by 10h from the pin coordinates on vram_page into that slot's pocket.
; B is 4 for the first pin and 1 for the last.
save_pin:
	push hl
	call pin_coords
	ld bc,02010h
	call hmmm_to_other
	pop hl
	ret
; HL is a pin. Return coord_h in H and coord_l in L. DE is the pocket word.
pin_coords:
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	push hl
	call pin_pocket
	pop hl
	ret
; DE is the word at pin_pockets + 2*(B-1).
pin_pocket:
	ld a,b
	dec a
	ld hl,pin_pockets
	call lookup_word
	ld e,l
	ld d,h
	ret
pin_pockets:
	defw 0c060h
	defw 0e060h
	defw 0c070h
	defw 0e070h
; HL is a pin. Carry clear copies 20h by 10h from the pocket back onto vram_page.
; Carry set clears that rectangle to color 0.
pin_box:
	push af
	call pin_coords
	ex de,hl
	ld bc,02010h
	pop af
	jr c,pin_box_clear
	jp hmmm_from_other
pin_box_clear:
	ld h,d
	ld l,e
	ld a,(vram_page)
	ld d,a
	xor a
	jp hmmv
; HL is a pin. Kind below 3 uses width 20h, otherwise 10h. Height is 10h.
; sub_87f4h looks up kind-1 and returns the source coordinates in HL.
; Destination is coord_h, coord_l. lmmm uses (vram_page << 4) or C8h.
pin_lmmm:
	ld a,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld bc,01010h
	and 03fh
	cp 003h
	jr nc,pin_blit
	ld b,020h
pin_blit:
	dec a
	call sub_87f4h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp lmmm
; Call 0BEB7h with banks 1-3 mapped, then page them again and return through bank 0A.
call_beb7:
	call page_123
	call 0beb7h
ret_0ab:
	jp after_123_a000_0a
; Call 0BEB2h with banks 1-3 mapped, then page them again and return through bank 0A.
call_beb2:
	call page_123
	call 0beb2h
	jr ret_0ab
; Call 0BE60h with banks 1-3 mapped, then page them again and return through bank 0A.
call_be60_0a:
	call page_123
	call 0be60h
	jr ret_0ab
; Call 0BE42h with banks 1-3 mapped, then page them again and return through bank 0A.
call_be42:
	call page_123
	call 0be42h
	jr ret_0ab
; Call redraw, then page banks 1-3 and return through bank 0A.
redraw_0a:
	call redraw
	jr ret_0ab
; Page banks 1-3, then bank 0A at A000h, call 0AED6h, and return through banks 1-3.
call_aed6:
	call after_123_a000_0a
	call 0aed6h
ret_123c:
	jp page_123
; Page banks 1-3, then bank 0A at A000h, call 0AF30h, and return through banks 1-3.
call_af30:
	call after_123_a000_0a
	call 0af30h
	jr ret_123c
; Page banks 1-3, then bank 0A at A000h, call 0AFF3h, and return through banks 1-3.
call_aff3:
	call after_123_a000_0a
	call 0aff3h
	jr ret_123c
; Page banks 1-3, then bank 0A at A000h, call 0B172h, and return through banks 1-3.
call_b172:
	call after_123_a000_0a
	call 0b172h
	jr ret_123c
; Page banks 1-3, then bank 0A at A000h, call 0B3E5h, and return through banks 1-3.
call_b3e5:
	call after_123_a000_0a
	call 0b3e5h
	jr ret_123c
; Page banks 1-3, then bank 0A at A000h, call 0B8C4h, and return through banks 1-3.
call_b8c4:
	call after_123_a000_0a
	call 0b8c4h
	jr ret_123c
; Page banks 1-3, then bank 0A at A000h, call 0B957h, and return through banks 1-3.
call_b957:
	call after_123_a000_0a
	call 0b957h
	jr ret_123c
; Page banks 1-3, then bank 0A at A000h, call 0B960h, and return through banks 1-3.
call_b960:
	call after_123_a000_0a
	call 0b960h
	jr ret_123c
; (pos0_frac) += DE. pos0 is the high byte.
add_pos0:
	ld hl,(pos0_frac)
	add hl,de
	ld (pos0_frac),hl
	ret
; (pos1_frac) += DE. pos1 is the high byte.
add_pos1:
	ld hl,(pos1_frac)
	add hl,de
	ld (pos1_frac),hl
	ret
; Zero the words at CB06h and CB08h.
clear_steps:
	ld hl,00000h
	ld (0cb06h),hl
	ld (0cb08h),hl
	ret
; Clear the fraction bytes. pos0 and pos1 stay.
clear_pos_frac:
	xor a
	ld (pos0_frac),a
	ld (pos1_frac),a
	ret
; Return pos0 in L and pos1 in H.
pos_hl:
	ld a,(pos0)
	ld l,a
	ld a,(pos1)
	ld h,a
	ret
; Store 00h at CB28h and 20h at CB29h.
reset_cb28:
	ld bc,00020h
; Store B at CB28h and C at CB29h.
store_cb28:
	ld hl,0cb28h
	ld (hl),b
	inc hl
	ld (hl),c
	ret
; Return unless input_edge changes dir within the same pair.
; Handlers 09h, 0Ah, and any other add 3, 1, or 5 to op_id.
; hold stays set for two passes, then op_id is restored.
check_hold:
	ld a,(hold)
	or a
	jp nz,hold_wait
hold_scan:
	call call_a634
	ld b,00fh
	ld a,(0ca9bh)
	or a
	jr nz,hold_edge
	ld a,(0cb37h)
	or a
	jr nz,hold_edge
	ld a,(tile_kind)
	or a
	jr nz,hold_edge
	ld a,(0cb28h)
	or a
	jr nz,hold_narrow
	ld a,(handler_index)
	cp 00bh
	jr nz,hold_edge
hold_narrow:
	ld b,003h
hold_edge:
	ld a,(input_edge)
	and b
	ret z
	ld hl,0cb0dh
	ld a,(dir)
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
	ld (hold),a
	ld hl,op_id
	ld a,(hl)
	ld (0cb12h),a
	ld b,003h
	ld a,(handler_index)
	cp 009h
	jr z,hold_op
	ld b,001h
	cp 00ah
	jr z,hold_op
	ld b,005h
hold_op:
	add a,b
	ld (hl),a
	ld a,002h
	ld (0cb18h),a
	ld hl,dir
	ld a,005h
	sub (hl)
	ld (0cb17h),a
	ret
hold_wait:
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
	ld (op_id),a
	ret
; Page bank 06 at A000h, call 0A634h, and return through banks 1-3.
call_a634:
	call page_a000_06
	call 0a634h
	jp page_123
; Return when hold is set. A set moved, carry from bound_pos0, or carry
; from call_ba03 counts down CB1Ah. Otherwise fall into commit_step.
; try_nudge runs first.
try_move:
	ld a,(hold)
	or a
	ret nz
	ld a,(moved)
	or a
	jr nz,move_wait
	call try_nudge
	ld a,(moved)
	or a
	jr nz,move_wait
	call bound_pos0
	jr c,move_wait
	call call_ba03
	jr nc,try_move_go
	ld a,001h
	ld (moved),a
	jr move_wait
try_move_go:
	call check_edge
	ld a,(moved)
	or a
	jr nz,move_wait
; Load the step, apply it, and jump to step_done.
commit_step:
	call load_step
	call apply_steps
	jp step_done
move_wait:
	ld hl,0cb1ah
	ld a,(hl)
	or a
	jr z,move_arm
	dec (hl)
	ret
move_arm:
	ld a,001h
	ld (0cb14h),a
	ret
; Like try_move, without the call to try_nudge. The commit jumps to step_alt.
try_move_alt:
	ld a,(moved)
	or a
	jr nz,move_wait
	call check_edge
	ld a,(moved)
	or a
	jr nz,move_wait
	call bound_pos0
	jr c,move_wait
	call call_ba03
	jr nc,commit_alt
	ld a,001h
	ld (moved),a
	jr move_wait
; Load the step, apply it, and jump to step_alt.
commit_alt:
	call load_step
	call apply_steps
	jp step_alt
; Bit 4 of D7D0h set and dir 2 clamps pos0 down to B4h.
; That bit clear, CB57h set, and dir 1 clamps pos0 up to 50h.
; A clamp clears pos0_frac and sets moved.
bound_pos0:
	ld a,(0d7d0h)
	bit 4,a
	jr z,bound_low
	ld a,(dir)
	cp 002h
	jr z,bound_high
	or a
	ret
bound_high:
	ld a,(pos0)
	cp 0b4h
	ccf
	ret nc
	ld a,0b4h
	jr bound_store
bound_low:
	ld a,(0cb57h)
	or a
	ret z
	ld a,(dir)
	dec a
	jr z,bound_50
	or a
	ret
bound_50:
	ld a,(pos0)
	cp 050h
	ret nc
	ld a,050h
bound_store:
	ld (pos0),a
	xor a
	ld (pos0_frac),a
	inc a
	ld (moved),a
	ret
; Look up CB0Ah in step_words. dir 0 returns. Bit 0 of dir calls 04442h.
; Store that word at CB06h when dir is below 3, otherwise at CB08h.
load_step:
	call pick_step
	ld a,(0cb0ah)
	ld de,step_words
	call lookup_de
	ld a,(dir)
	or a
	ret z
	rra
	call c,04442h
	call clear_steps
	ld a,(dir)
	ld hl,0cb06h
	cp 003h
	jr c,load_step_store
	ld hl,0cb08h
load_step_store:
	ld (hl),e
	inc hl
	ld (hl),d
	ret
; CB0Ah selects a step_words entry. tile_kind 0 and CB37h set uses CB29h:
; 2 at 12h or above, then 3, 4, 5, and 6 below 0Ch, 0Ah, and 08h.
; tile_kind 1 stores 2 when CA8Fh is 0, and 1 otherwise.
; Other cases store 0, except a value below 2 is left as it is.
pick_step:
	ld a,(tile_kind)
	or a
	jr nz,pick_kind
	ld a,(0cb37h)
	or a
	jr z,pick_keep
	ld b,002h
	ld a,(0cb29h)
	cp 012h
	jr nc,pick_store
	inc b
	cp 00ch
	jr nc,pick_store
	inc b
	cp 00ah
	jr nc,pick_store
	inc b
	cp 008h
	jr nc,pick_store
	inc b
pick_store:
	ld hl,0cb0ah
	ld (hl),b
	ret
pick_keep:
	ld a,(0cb0ah)
	cp 002h
	ret c
	jr pick_zero
pick_kind:
	ld a,(tile_kind)
	dec a
	jr z,pick_one
pick_zero:
	xor a
	ld (0cb0ah),a
	ret
pick_one:
	ld a,(0ca8fh)
	or a
	ld a,002h
	jr z,pick_one_store
	dec a
pick_one_store:
	ld (0cb0ah),a
	ret
; Addends for pos0_frac and pos1_frac. The high byte is whole pixels.
step_words:
	defw 00400h
	defw 00200h
	defw 00300h
	defw 00080h
	defw 00040h
	defw 00020h
	defw 00010h
	defw 00180h
; Add CB06h to pos0 and CB08h to pos1, then jump to log_pos.
; CB3Fh below 2 skips the dir test. CA8Fh of 1 or 2 returns when the
; other of those two values equals dir. CB37h set and CB29h below 8 returns.
apply_steps:
	ld a,(0cb3fh)
	cp 002h
	jr c,step_add
	ld a,(0ca8fh)
	or a
	jr z,step_add
	dec a
	xor 001h
	inc a
	ld hl,dir
	cp (hl)
	ret z
step_add:
	ld a,(0cb37h)
	or a
	jr z,step_go
	ld a,(0cb29h)
	cp 008h
	ret c
step_go:
	ld de,(0cb06h)
	call add_pos0
	ld de,(0cb08h)
	call add_pos1
	ld a,(pos0)
	ld e,a
	ld a,(pos1)
	ld d,a
	jp log_pos
; Return when busy, D4F1h, or edge_id is set, or when tile_kind or CA8Fh is 0.
; CA8Fh-1 selects one of the four edge handlers.
edge_kind:
	ld a,(busy)
	or a
	ret nz
	ld a,(0d4f1h)
	or a
	ret nz
	ld a,(edge_id)
	or a
	ret nz
	ld a,(tile_kind)
	or a
	ret z
	ld a,(0ca8fh)
	or a
	ret z
	dec a
	call dispatch_a

jt_9588_start:
	defw edge_pos0_lo
	defw edge_pos0_hi
	defw edge_pos1_lo
	defw edge_pos1_hi
jt_9588_end:
; Return when busy, D4F1h, or near_id is set, or when dir is 0.
; 07DA9h returning Z returns. tile_kind and CA8Fh both set return when
; the other of 1 and 2 equals dir. Handler 0Bh reloads CB28h.
; A set edge_id returns. Otherwise dir-1 selects an edge handler.
check_edge:
	ld a,(busy)
	or a
	ret nz
	ld a,(0d4f1h)
	or a
	ret nz
	ld a,(near_id)
	or a
	ret nz
	ld a,(dir)
	or a
	ret z
	call 07da9h
	ret z
	ld a,(tile_kind)
	or a
	jr z,edge_go
	ld a,(0ca8fh)
	or a
	jr z,edge_go
	dec a
	xor 001h
	inc a
	ld hl,dir
	cp (hl)
	ret z
edge_go:
	ld a,(handler_index)
	cp 00bh
	call z,reset_cb28
	ld a,(edge_id)
	or a
	ret nz
	ld a,(dir)
	dec a                       ; dir is 1..4
	call dispatch_a

jt_95d1_start:
	defw edge_pos0_lo
	defw edge_pos0_hi
	defw edge_pos1_lo
	defw edge_pos1_hi
jt_95d1_end:
; pos0 below 10h. Pager 07h, screen 12h, and D880h not FFh sets moved.
; Otherwise pos0 becomes BFh, the list at BF10h may run, and edge_id becomes 1.
edge_pos0_lo:
	ld a,(pos0)
	cp 010h
	ret nc
	ld a,(pager_index)
	cp 007h
	jr nz,edge_lo_set
	ld a,(screen_id)
	cp 012h
	jr nz,edge_lo_set
	ld a,(0d880h)
	cp 0ffh
	jr z,edge_lo_set
	ld a,001h
	ld (moved),a
	ret
edge_lo_set:
	call place_bf00
	call list_bf10
	ld a,001h
	ld (edge_id),a
	ret
; pos0 = BFh. Pager 0 and screen 0Ah sets pos1 to 54h. Screen 0Ch sets it to 34h.
place_bf00:
	ld hl,0bf00h
	ld (pos0_frac),hl
	ld a,(pager_index)
	or a
	ret nz
	ld h,054h
	ld a,(screen_id)
	cp 00ah
	jr z,place_bf00_y
	ld h,034h
	cp 00ch
	ret nz
place_bf00_y:
	ld l,000h
	ld (pos1_frac),hl
	ret
; Run edge_list on the records at BF10h.
list_bf10:
	ld hl,0bf10h
; gfx_id 39h and screen_id 1 stores 01h at CB28h.
; gfx_id 0 pages bank 38 and matches the 3-byte list at HL.
edge_list:
	ld a,(gfx_id)
	cp 039h
	jr nz,edge_list_gfx
	ld a,(screen_id)
	dec a
	jr z,match_hit_cb
edge_list_gfx:
	ld a,(gfx_id)
	or a
	ret nz
	call page_a000_38
	call match_room
	jp page_123
; Match (pager_index, screen_id, handler_index) against 3-byte records at HL.
; FFh ends the list. A match stores 01h at CB28h and 00h at CB29h.
match_room:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,match_skip
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,match_skip
	inc hl
	ld a,(handler_index)
	cp (hl)
	jr nz,match_skip
	pop hl
match_hit_cb:
	ld bc,00100h
	jp store_cb28
match_skip:
	pop hl
	inc hl
	inc hl
	inc hl
	jr match_room
; pos0 at least C0h. Pager 0Ah, screen 04h, bit 4 of D7D5h set, and bit 0
; of D7DAh clear sets moved. Otherwise pos0 becomes 11h, with the pager
; exceptions in place_1100, the list at BF2Fh may run, and edge_id becomes 2.
edge_pos0_hi:
	ld a,(pos0)
	cp 0c0h
	ret c
	ld a,(pager_index)
	cp 00ah
	jr nz,edge_hi_set
	ld a,(screen_id)
	cp 004h
	jr nz,edge_hi_set
	ld a,(0d7d5h)
	bit 4,a
	jr z,edge_hi_set
	ld a,(0d7dah)
	bit 0,a
	jr nz,edge_hi_set
	ld a,001h
	ld (moved),a
	ret
edge_hi_set:
	call place_1100
	call list_bf2f
	ld a,002h
	ld (edge_id),a
	ret
; Run edge_list on the records at BF2Fh.
list_bf2f:
	ld hl,0bf2fh
	jr edge_list
; pos0 = 11h. Pager 0 and screen 0Ah uses pos1 38h and pos0 08h.
; Screen 0Ch uses pos1 70h and pos0 08h. Pager 09h and screen 03h uses
; pos0 38h, and pos1 40h or 90h from pos1 below 70h.
place_1100:
	ld hl,01100h
	ld (pos0_frac),hl
	ld a,(pager_index)
	or a
	jr z,place_1100_p0
	cp 009h
	ret nz
	ld a,(screen_id)
	cp 003h
	ret nz
	ld bc,04038h
	ld a,(pos1)
	cp 070h
	jr c,place_1100_store
	ld b,090h
	jr place_1100_store
place_1100_p0:
	ld bc,03808h
	ld a,(screen_id)
	cp 00ah
	jr z,place_1100_store
	ld b,070h
	cp 00ch
	ret nz
place_1100_store:
	ld h,b
	ld l,000h
	ld (pos1_frac),hl
	ld h,c
	ld (pos0_frac),hl
	ret
; pos1 below 09h, or below 11h when handler_index is 2.
; Stores B800h or B700h and sets edge_id to 3.
edge_pos1_lo:
	ld b,009h
	ld hl,0b800h
	ld a,(handler_index)
	cp 002h
	jr nz,edge_pos1_lo_cmp
	ld b,011h
	ld h,0b7h
edge_pos1_lo_cmp:
	ld a,(pos1)
	cp b
	ret nc
	ld (pos1_frac),hl
	ld a,003h
	ld (edge_id),a
	ret
; pos1 at least B8h, or at least B0h when handler_index is 2.
; Stores 0800h and sets edge_id to 4.
edge_pos1_hi:
	ld b,0b8h
	ld hl,00800h
	ld a,(handler_index)
	cp 002h
	jr nz,edge_pos1_hi_cmp
	ld b,0b0h
	ld h,008h
edge_pos1_hi_cmp:
	ld a,(pos1)
	cp b
	ret c
	ld (pos1_frac),hl
	ld a,004h
	ld (edge_id),a
	ret
; Clear CB30h. Handler 0Bh returns. B is 1 when handler_index is 2.
; 07EEEh returning no carry returns. probe_dir returning carry returns.
; Otherwise snap from dir, set CB30h, and set moved.
try_nudge:
	xor a
	ld (0cb30h),a
	ld a,(handler_index)
	cp 00bh
	ret z
	ld b,000h
	ld a,(handler_index)
	cp 002h
	jr nz,nudge_call
	inc b
nudge_call:
	call 07eeeh
	ret nc
	call probe_dir
	ret c
	call snap_dir
	call set_cb30
	ld a,001h
	ld (moved),a
	ret
; Clear CB30h. B is 1 when CB31h is set. 07EDBh returning no carry returns.
; Otherwise snap from CA8Fh and set CB30h.
try_nudge_alt:
	xor a
	ld (0cb30h),a
	ld b,a
	ld a,(0cb31h)
	or a
	jr z,nudge_alt_call
	inc b
nudge_alt_call:
	call 07edbh
	ret nc
	call snap_ca8f
set_cb30:
	ld a,001h
	ld (0cb30h),a
	ret
; Dir 1 and 2 step D. Dir 3 and 4 step E. Carry means every probe was blocked.
probe_dir:
	ld a,(dir)
	dec a
	call dispatch_a

jt_9763_start:
	defw probe_d
	defw probe_d
	defw probe_e
	defw probe_e
jt_9763_end:
; Try D from -1 through -4, then from +1 through +4. The first free cell is applied.
probe_d:
	ld de,0ff00h
	ld b,004h
probe_d_lo:
	push bc
	call probe_keep
	pop bc
	jr nc,take_step
	dec d
	djnz probe_d_lo
	ld de,00100h
	ld b,004h
probe_d_hi:
	push bc
	call probe_keep
	pop bc
	jr nc,take_step
	inc d
	djnz probe_d_hi
	and a
	ret
; Try E from -1 through -4, then from +1 through +4.
probe_e:
	ld de,000ffh
	ld b,004h
probe_e_lo:
	push bc
	call probe_keep
	pop bc
	jr nc,take_step
	dec e
	djnz probe_e_lo
	ld de,00001h
	ld b,004h
probe_e_hi:
	push bc
	call probe_keep
	pop bc
	jr nc,take_step
	inc e
	djnz probe_e_hi
	and a
	ret
; Try E = -4, then E = +4.
probe_e4:
	ld de,000fch
	call probe_keep
	jr nc,take_step
	ld de,00004h
	call probe_keep
	jr nc,take_step
	and a
	ret
; Clear the fraction bytes, add E to pos0 and D to pos1, and set carry.
take_step:
	call clear_pos_frac
	ld a,(pos0)
	add a,e
	ld (pos0),a
	ld a,(pos1)
	add a,d
	ld (pos1),a
	scf
	ret
; Call probe_cell and restore DE.
probe_keep:
	push de
	call probe_cell
	pop de
	ret
; Add DE to pos0 and pos1, set B when handler_index is 2, and jump to l7ef6h.
probe_cell:
	ld a,(pos0)
	add a,e
	ld e,a
	ld a,(pos1)
	add a,d
	ld d,a
	ld b,000h
	ld a,(handler_index)
	cp 002h
	jr nz,probe_cell_go
	inc b
probe_cell_go:
	ld a,(dir)
	jp l7ef6h
; Clear the fraction bytes. CA8Fh 0 returns. Otherwise CA8Fh-1 selects a snap.
snap_ca8f:
	call clear_pos_frac
	ld a,(0ca8fh)
	or a
	ret z
snap_dispatch:
	dec a
	call dispatch_a

jt_97fc_start:
	defw snap_pos0
	defw snap_pos0_m4
	defw snap_pos1_p6
	defw snap_pos1
jt_97fc_end:
; Clear the fraction bytes and snap for dir-1.
snap_dir:
	call clear_pos_frac
	ld a,(dir)
	jr snap_dispatch
; pos0 becomes (pos0 & F8h) + 7, or + 5 when handler_index is 2.
snap_pos0:
	ld a,(handler_index)
	cp 002h
	ld a,(pos0)
	jr z,snap_pos0_h2
	and 0f8h
	add a,007h
	ld (pos0),a
	ret
snap_pos0_h2:
	and 0f8h
	add a,005h
	jr snap_pos0_store
; pos0 becomes ((pos0 - 4) & F8h) + 7.
snap_pos0_m4:
	ld a,(pos0)
	sub 004h
	and 0f8h
	add a,007h
snap_pos0_store:
	ld (pos0),a
	ret
; pos1 becomes (pos1 + 6) & F8h.
snap_pos1_p6:
	ld a,(pos1)
	add a,006h
	jr snap_pos1_store
; pos1 becomes pos1 & F8h.
snap_pos1:
	ld a,(pos1)
snap_pos1_store:
	and 0f8h
	ld (pos1),a
	ret
; 9841h. Set CB1Ah to 4. A direction edge stores 1 at CB15h, then CB15h
; counts down. At 0, reload it from step_by_cb0a indexed by CB0Ah, advance
; CB13h mod 4, and store step_pat[CB13h] at CB14h. That byte being 0 or 2
; with handler_index 09h calls 0AF05h and jumps to 06AC6h.
step_done:
	ld hl,0cb1ah
	ld (hl),004h
	ld hl,0cb15h
	ld a,(input_edge)
	and 00fh
	jr z,step_tick
	ld (hl),001h
step_tick:
	dec (hl)
	ret nz
	ld a,(0cb0ah)
	ld hl,step_by_cb0a
	call lookup_byte
	ld hl,0cb15h
	ld (hl),a
	ld a,(0cb13h)
	inc a
	and 003h
	ld (0cb13h),a
	ld a,(0cb13h)
	ld hl,step_pat
	call lookup_byte
	ld (0cb14h),a
	or a
	jr z,step_fire
	cp 002h
	ret nz
step_fire:
	ld a,(handler_index)
	cp 009h
	ret nz
	call 0af05h
	jp 06ac6h
; CB13h cycles through the first four bytes. CB0Ah indexes from the third.
step_pat:
	defb 000h, 001h
step_by_cb0a:
	defb 002h, 001h, 004h, 005h, 005h, 006h, 00ah, 001h
; 9892h. A direction edge only adjusts CB17h. Otherwise moved stores 1 at
; CB18h and returns. moved clear counts CB18h down, then stores 3.
; CB17h gains 8 when it is below 0Dh, and F8h otherwise.
step_alt:
	ld a,(input_edge)
	and 00fh
	jr nz,step_cb17
	ld hl,0cb18h
	ld a,(moved)
	or a
	jr z,step_wait
	ld (hl),001h
	ret
step_wait:
	dec (hl)
	ret nz
	ld (hl),003h
step_cb17:
	ld b,0f8h
	ld hl,0cb17h
	ld a,(hl)
	cp 00dh
	jr nc,step_nudge
	ld b,008h
step_nudge:
	add a,b
	ld (hl),a
	ret
; 98B8h. B is 1, or 0 when CB35h is 0. Copy that handler_rec.
load_handler:
	ld b,001h
	call rec_cb35
	jr copy_rec
; 98BFh. Pick B from the ids, then copy that handler_rec.
load_by_id:
	call pick_rec
; handler_rec[B] is handler_index, op_id, and CB0Ah.
; active_id 0Ah or 0Bh clears hold. active_id 2 stores CB35h at op_id.
copy_rec:
	ld hl,handler_rec
	ld a,b
	add a,a
	add a,b
	call add_hl_a
	ld de,handler_index
	ldi
	ldi
	ld a,(hl)
	ld (0cb0ah),a
	ld a,(active_id)
	cp 00ah
	jr z,load_hold
	cp 00bh
	jr z,load_hold
	cp 002h
	ret nz
	ld a,(0cb35h)
	ld (op_id),a
	ret
load_hold:
	xor a
	ld (hold),a
	ret
; 98F0h. B is 6 when held_id is 5, 5 when active_id is 2, 4 when it is 0Ah,
; 3 when it is 0Bh, and 2 when CB31h is set. Otherwise B is 1 or 0 from CB35h.
pick_rec:
	ld b,006h
	ld a,(held_id)
	cp 005h
	ret z
	dec b
	ld a,(active_id)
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
; 990Eh. Leave B when CB35h is set. Otherwise decrement it.
rec_cb35:
	ld a,(0cb35h)
	or a
	ret nz
	dec b
	ret
; One record is handler_index, op_id, CB0Ah. B is 0..6.
handler_rec:
	defb 000h, 000h, 000h
	defb 001h, 001h, 000h
	defb 002h, 002h, 001h
	defb 009h, 00ah, 000h
	defb 00ah, 00bh, 007h
	defb 00eh, 000h, 000h
	defb 007h, 001h, 000h
; 992Ah. Store held_slot's B at CB35h.
save_held:
	call held_slot
	ld a,b
	ld (0cb35h),a
	ret
; 9932h. B is 1 when held_id is 1, 2, 5, or 6. Otherwise 0.
held_slot:
	ld b,001h
	ld a,(held_id)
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
; 9942h. Probe the cell ahead of dir. Carry clear jumps to 06A15h.
; Carry set calls call_a117, then ahead_tail.
test_ahead:
	call ahead_pos
	push hl
	call ahead_tile
	pop de
	jr nc,ahead_free
	call call_a117
	call ahead_tail
	jp 0af05h
; 9955h. Carry clear jumps to 06A19h. Carry set jumps to 06ACAh.
ahead_tail:
	jp nc,06a19h
	jp 06acah
ahead_free:
	jp 06a15h
; 995Eh. HL is pos0 and pos1 plus the dir_off pair for dir.
ahead_pos:
	ld hl,dir_off
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(pos0)
	add a,(hl)
	ld e,a
	inc hl
	ld a,(pos1)
	add a,(hl)
	ld d,a
	ex de,hl
	ret
; 9976h. Dir 1 tests HL with map_blocked. Any other dir jumps to 07F88h.
ahead_tile:
	ld a,(dir)
	dec a
	jp z,map_blocked
	jp 07f88h
; Signed pos0, pos1 added for dir 1..4.
dir_off:
	defb 0e2h, 000h
	defb 002h, 0feh
	defb 0e7h, 0f6h
	defb 0e7h, 00ah
; 9988h. CA8Dh set returns unless CB29h is 20h, which clears it.
; D8C0h or edge_id set returns. Otherwise page bank 1E and walk the spans.
scan_ca8d:
	ld hl,0ca8dh
	ld a,(hl)
	or a
	jr z,scan_go
	ld a,(0cb29h)
	cp 020h
	ret nz
	ld (hl),000h
scan_go:
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(edge_id)
	or a
	ret nz
	call page_a000_1e
	call walk_spans
	jp page_123
; 99AAh. Dir 3 and 4 return. gfx_id 0 returns when in_rect hits, then takes
; the word at BAA8h for pager_index. Otherwise the list is at BE4Bh.
; FFh ends it. A record that sets handler_index to 0Bh stops the walk.
; gfx_id 0 steps 6 bytes. Any other gfx_id steps 7.
walk_spans:
	ld a,(dir)
	cp 003h
	ret nc
	ld hl,0be4bh
	ld a,(gfx_id)
	or a
	jr nz,span_one
	call in_rect
	ret c
	ld a,(pager_index)
	ld hl,0baa8h
	call lookup_word
span_one:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call match_span
	pop hl
	ld a,(handler_index)
	cp 00bh
	ret z
	ld a,(gfx_id)
	or a
	ld a,006h
	jr z,span_step
	inc a
span_step:
	call add_hl_a
	jr span_one
; 99E3h. The screen byte must match. A set gfx_id must also match the first byte.
; The next byte is stored at CB2Fh. pos0 must sit in the following range, and
; pos1 between the two bytes after that. A hit stores that range at CB2Ah,
; sets handler_index to 0Bh and op_id to 2, and clears hold. A height below
; 8 also clears pos1_frac and stores the record's pos1 base.
match_span:
	ld a,(gfx_id)
	or a
	jr z,span_screen
	cp (hl)
	ret nz
	inc hl
span_screen:
	ld a,(screen_id)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	ld (0cb2fh),a
	inc hl
	ld a,(hl)
	or a
	ld a,(pos0)
	jr z,span_pos0
	cp (hl)
	ret c
span_pos0:
	ld e,(hl)
	inc hl
	sub 008h
	jr nc,span_lo
	xor a
span_lo:
	cp (hl)
	ret nc
	ld d,(hl)
	ld a,(0cb28h)
	or a
	jr nz,span_pos1
	ld a,(pos0)
	sub 020h
	jr nc,span_dir
	xor a
span_dir:
	cp e
	ld a,(dir)
	jr c,span_dir2
	dec a
	ret nz
	jr span_pos1
span_dir2:
	cp 002h
	ret nz
span_pos1:
	inc hl
	ld a,(hl)
	inc hl
	sub (hl)
	ld b,a
	ld a,(pos1)
	cp b
	ret c
	ld a,b
	add a,(hl)
	add a,(hl)
	ld b,a
	ld a,(pos1)
	cp b
	ret nc
	ld (0cb2ah),de
	ld a,00bh
	ld (handler_index),a
	ld a,002h
	ld (op_id),a
	xor a
	ld (0cb50h),a
	ld (hold),a
	ld a,(hl)
	cp 008h
	ret nc
	xor a
	ld (pos1_frac),a
	dec hl
	ld a,(hl)
	ld (pos1),a
	ret
; 9A5Bh. Walk 6-byte rects at BE92h. Carry when pos0/pos1 is inside one.
in_rect:
	ld hl,0be92h
rect_next:
	ld a,(hl)
	cp 0ffh
	jr z,rect_miss
	push hl
	call rect_hit
	pop hl
	ret c
	ld de,00006h
	add hl,de
	jr rect_next
; 9A6Fh. Carry when pager, screen, and both axes sit inside this rect.
rect_hit:
	ld a,(pager_index)
	cp (hl)
	jr nz,rect_miss
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,rect_miss
	inc hl
	ld a,(pos0)
	cp (hl)
	jr c,rect_miss
	inc hl
	cp (hl)
	jr nc,rect_miss
	inc hl
	ld a,(pos1)
	cp (hl)
	jr c,rect_miss
	inc hl
	cp (hl)
	jr nc,rect_miss
	scf
	ret
rect_miss:
	and a
	ret
; 9A96h. Page bank 06, call 0A14Dh, 0A2AAh, and 0A139h, and restore banks 1–3.
call_a14d:
	call page_a000_06
	call 0a14dh
	call 0a2aah
	call 0a139h
	jp page_123
; 9AA5h. Pager 06h arms CAAAh, classifies the tile, and jumps to tick_meter.
pager_06:
	ld a,(pager_index)
	cp 006h
	ret nz
	call arm_caaa
	call apply_tile
	jp tick_meter
; 9AB4h. CAAAh set clears on a trigger edge. CAAAh clear sets when trigger B
; is held and trigger A rises.
arm_caaa:
	ld hl,0caaah
	ld a,(hl)
	or a
	jr z,caaa_arm
	ld a,(input_edge)
	and 030h
	ret z
	ld (hl),000h
	ret
caaa_arm:
	ld a,(input)
	and 020h
	ret z
	ld a,(input_edge)
	and 010h
	ret z
	ld (hl),001h
	ret
; 9AD3h. B is the previous tile_kind. A new kind slides and runs edge_kind.
; A new kind of 0 with a previous kind loads a handler record.
apply_tile:
	ld hl,tile_kind
	ld a,(hl)
	push af
	call classify_tile
	pop bc
	push bc
	call tile_change
	pop bc
	ld a,(tile_kind)
	or a
	jr z,tile_clear
	call slide_tile
	jp edge_kind
tile_clear:
	ld a,b
	or a
	ret z
	jp load_handler
; 9AF3h. Tile at pos0/pos1. 90h..B3h stores 1, B8h..DBh stores 2, otherwise 0.
; edge_id, gfx_id, D8C0h, screen 07h, and screen 10h leave it 0.
; CAAAh set increments the result. HL enters as tile_kind.
classify_tile:
	xor a
	ld (hl),a
	ld a,(edge_id)
	or a
	ret nz
	ld a,(gfx_id)
	or a
	ret nz
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(screen_id)
	cp 007h
	ret z
	cp 010h
	ret z
	call pos_hl
	call 07f69h
	ld hl,tile_kind
	cp 090h
	ret c
	cp 0b4h
	jr c,kind_one
	cp 0b8h
	ret c
	cp 0dch
	ret nc
	ld a,002h
	jr kind_store
kind_one:
	ld a,001h
kind_store:
	ld (hl),a
	ld a,(0caaah)
	or a
	ret z
	inc (hl)
	ret
; 9B31h. B is the previous tile_kind. A new kind of at least 2 that is
; greater stores 1 at CAE2h, calls sub_7048h, and jumps to meter_c4.
; A new kind below 2 with a previous kind of at least 4 calls clear_80c0,
; copies CAC4h to CAC5h, stores 40h at CAE6h, and clears CAE2h.
tile_change:
	ld a,(tile_kind)
	cp 002h
	jr c,kind_drop
	cp b
	ret z
	ccf
	ret nc
	ld a,001h
	ld (0cae2h),a
	call sub_7048h
	jp meter_c4
kind_drop:
	dec b
	dec b
	ld a,001h
	cp b
	ret nc
	call clear_80c0
	ld a,(0cac4h)
	ld (0cac5h),a
	ld a,040h
	ld (0cae6h),a
	xor a
	ld (0cae2h),a
	ret
; 9B60h. tile_kind below 2 stores 10h at CA98h. Otherwise CA98h counts
; down and reloads 10h. CAC5h nonzero counts down by 2 and jumps to
; meter_c4. CAC5h 0 drops the bar and jumps to draw_bar.
tick_meter:
	ld hl,0ca98h
	ld a,(tile_kind)
	cp 002h
	jr c,meter_hold
	dec (hl)
	ret nz
	ld (hl),010h
	ld hl,0cac5h
	ld a,(hl)
	or a
	jr z,meter_bar
	dec (hl)
	dec (hl)
	jp meter_c4
meter_bar:
	call drop_bar
	jp draw_bar
; 9B80h. Subtract 2 from bar_level. F0h or above stores 0. A remaining
; level returns. call_bfbc leaving it 0 sets handler_index to 1Bh and
; jumps to sub_6ba0h.
drop_bar:
	ld hl,bar_level
	dec (hl)
	dec (hl)
	ld a,(hl)
	cp 0f0h
	jr c,bar_empty
	xor a
	ld (hl),a
bar_empty:
	ld a,(bar_level)
	or a
	ret nz
	call call_bfbc
	ld a,(bar_level)
	or a
	ret nz
	ld a,01bh
	ld (handler_index),a
	jp sub_6ba0h
meter_hold:
	ld (hl),010h
	ret
; 9BA4h. tile_kind 0 returns. DE is 0400h, or 0200h when tile_kind is 1
; and active_id is not 6. CA8Fh 0 returns. CA8Fh-1 calls 04442h and adds
; pos0, adds pos0, calls 04442h and adds pos1, or adds pos1.
slide_tile:
	call call_9bdb
	ld a,(tile_kind)
	or a
	ret z
	ld de,00400h
	ld a,(active_id)
	cp 006h
	jr z,slide_go
	ld a,(tile_kind)
	dec a
	jr nz,slide_go
	ld d,002h
slide_go:
	ld a,(0ca8fh)
	or a
	ret z
	dec a
	call dispatch_a

jt_9bc7_start:
	defw slide_pos0_bit
	defw slide_pos0
	defw slide_pos1_bit
	defw slide_pos1
jt_9bc7_end:
slide_pos0_bit:
	call 04442h
slide_pos0:
	jp add_pos0
slide_pos1_bit:
	call 04442h
slide_pos1:
	jp add_pos1
; 9BDBh. Page bank 06, call 0A387h, and restore banks 1–3.
call_a387:
	call page_a000_06
	call 0a387h
	jp page_123
; 9BE4h. CAA0h set shifts the 2Dh bytes at E080h up by 3. E is pos0,
; D is pos1. Those two bytes and dir are stored at the front.
log_pos:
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
	ld a,(dir)
	ld (hl),a
	ret
; 9C02h. gfx_id 38h and screen 1 uses BD9Bh. Pager 12h with gfx_id 0
; uses BD7Dh. Pager 13h with gfx_id 0 uses BD8Eh. The walk's result in
; E25Eh: bit 1 calls clear_kind. Bit 0 with active_id 20h and CAB6h clear
; takes zone_take. Otherwise handler_index becomes 13h and op_id is bit 0
; of CB35h.
zone_scan:
	ld a,(gfx_id)
	cp 038h
	jr nz,zone_pager
	ld hl,0bd9bh
	ld a,(screen_id)
	dec a
	jr z,zone_go
zone_pager:
	ld a,(pager_index)
	cp 012h
	ld hl,0bd7dh
	jr z,zone_gfx
	ld hl,0bd8eh
	cp 013h
	ret nz
zone_gfx:
	ld a,(gfx_id)
	or a
	ret nz
zone_go:
	xor a
	ld (0e25eh),a
	call page_a000_06
	call walk_alert
	call page_123
	ld a,(0e25eh)
	or a
	ret z
	bit 1,a
	call nz,clear_kind
	ld a,(0e25eh)
	rra
	ret nc
	ld a,(active_id)
	cp 020h
	jr nz,zone_op
	ld a,(0cab6h)
	or a
	jr z,zone_take
zone_op:
	ld a,013h
	ld (handler_index),a
	ld a,(0cb35h)
	and 001h
	ld (op_id),a
	ret
; 9C5Eh. Clear the CB80h actor's kind and jump to 06C6Bh.
clear_kind:
	xor a
	ld (0cb80h),a
	jp 06c6bh
; 9C65h. Call 06ACEh, flag the nibble, blit it, and drop D6B4h.
; Set bit 6 of D7D8h and clear bit 3 of D7DFh.
zone_take:
	call 06aceh
	call flag_nibble
	call blit_zone
	call drop_held
	ld hl,0d7d8h
	set 6,(hl)
	ld hl,0d7dfh
	res 3,(hl)
	ret
; 9C7Ch. D6B4h 0 returns. 0BEB7h and 0BEB2h take active_id. Carry clears
; D6B4h and active_id and jumps to call_b3e5 with HL = D8A4h.
drop_held:
	ld hl,0d6b4h
	ld a,(hl)
	or a
	ret z
	push hl
	ld a,(active_id)
	call 0beb7h
	ld a,(active_id)
	call 0beb2h
	pop hl
	ret nc
	xor a
	ld (hl),a
	ld (active_id),a
	ld hl,0d8a4h
	jp call_b3e5
; 9C9Ch. B's low nibble. 0 calls mark_d7. The nibble selects a D7xxh bit,
; then nibble + 70h calls 0B0D3h with banks 1–3 mapped.
flag_nibble:
	push bc
	push de
	ld a,b
	and 00fh
	or a
	call z,mark_d7
	push af
	call set_d7bit
	pop af
	add a,070h
	call page_123
	call 0b0d3h
	call page_a000_06
	pop de
	pop bc
	ret
; 9CB8h. 0 sets bit 0 of D7DEh. 1 sets bit 0 of D7E4h. 2 sets bit 1 of D7E4h.
set_d7bit:
	cp 003h
	ret nc
	or a
	jr nz,d7_other
	ld hl,0d7deh
d7_bit0:
	set 0,(hl)
	ret
d7_other:
	ld hl,0d7e4h
	dec a
	jr nz,d7_bit0
	set 1,(hl)
	ret
; 9CCDh. Clear bit 7 of D7F1h and set bit 5 of D7D8h.
mark_d7:
	push hl
	ld hl,0d7f1h
	res 7,(hl)
	ld hl,0d7d8h
	set 5,(hl)
	pop hl
	ret
; 9CDAh. B's high nibble indexes BD1Bh in bank 06. B and C are the two
; bytes there. Draw that grid and restore banks 1–3.
blit_zone:
	ld a,b
	rra
	rra
	rra
	rra
	and 00fh
	ld hl,0bd1bh
	call page_a000_06
	call lookup_word
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	call grid_lmmm2_page_00
	jp page_123
; 9CF4h. Walk 4-byte records at HL until FFh. screen_id must match.
; alert_box takes B and DE from the record. E25Eh 0 steps to the next.
; Otherwise B's low nibble + 70h calls 0B0FEh. A nonzero E25Eh after that
; call is returned and the byte is cleared.
walk_alert:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(screen_id)
	cp (hl)
	jr nz,alert_next
	inc hl
	ld b,(hl)
	push bc
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	push de
	call alert_box
	pop de
	pop bc
	ld hl,0e25eh
	ld a,(hl)
	or a
	jr z,alert_next
	ld a,b
	and 00fh
	add a,070h
	push bc
	push de
	call page_123
	call 0b0feh
	call page_a000_06
	pop de
	pop bc
	pop hl
	ld hl,0e25eh
	ld a,(hl)
	ld (hl),000h
	ret nz
	ld (hl),a
	ret
alert_next:
	pop hl
	ld de,00004h
	add hl,de
	jr walk_alert
; 9D36h. B's high nibble, minus 3 when it is at least 3, picks a pair from
; box_off. Test pos0/pos1 with B = 1. Kind 8 at CB80h then tests that
; actor's pos0 and pos1 with B = 2, or 3 when E25Eh is already set.
alert_box:
	ld a,b
	rra
	rra
	rra
	rra
	and 00fh
	cp 003h
	jr c,box_idx
	sub 003h
box_idx:
	add a,a
	ld hl,box_off
	call add_hl_a
	push hl
	push de
	ld a,(pos0)
	ld (0d8f0h),a
	ld a,(pos1)
	ld (0d8f1h),a
	ld b,001h
	call hit_box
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
	jr z,hit_box
	inc b
; 9D7Ah. Store B at E25Eh when D8F0h is at least E and D8F1h + 2 is at
; least D, and after box_grow, D8F0h is below E and D8F1h - 2 is below D.
hit_box:
	ld a,(0d8f0h)
	cp e
	ret c
	ld a,(0d8f1h)
	add a,002h
	cp d
	ret c
	call box_grow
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
; Add the box_off pair at HL to DE.
box_grow:
	ld a,e
	add a,(hl)
	ld e,a
	inc hl
	ld a,d
	add a,(hl)
	ld d,a
	ret
; Added to DE. High nibbles 0 and 3, 1 and 4, 2 and 5 share a pair.
box_off:
	defb 020h, 028h
	defb 020h, 020h
	defb 018h, 020h
; 9DA8h. Page bank 06, call 0A330h, and restore banks 1–3.
call_a330:
	call page_a000_06
	call 0a330h
	jp page_123
; 9DB1h. Call 06E0Dh, page bank 06, call 0A3C8h, and restore banks 1–3.
call_a3c8:
	call 06e0dh
	call page_a000_06
	call 0a3c8h
	jp page_123
; 9DBDh. Bit 0 of B is set when FFA7h is not C9h. Bit 1 is set when C38Ah
; is not FFh. B is stored at C38Bh.
slot_bits:
	ld b,000h
	ld a,(0ffa7h)
	cp 0c9h
	jr z,slot_mark
	inc b
slot_mark:
	ld a,(0c38ah)
	inc a
	jr z,slot_store
	set 1,b
slot_store:
	ld a,b
	ld (0c38bh),a
	ret
; 9DD4h. Walk the four EXPTBL bytes. An expanded slot tries four subslots.
; 4010h and 4011h equal to 59h and 5Ah stores that slot id at C38Ah.
; No match stores FFh.
find_slot:
	ld bc,00400h
	ld hl,EXPTBL
find_slot_lp:
	push bc
	push hl
	ld a,(hl)
	bit 7,a
	jr nz,find_exp
	ld a,c
	call slot_yz
	jr slot_next
find_exp:
	call find_sub
slot_next:
	pop hl
	pop bc
	ret c
	inc hl
	inc c
	djnz find_slot_lp
	ld a,0ffh
	ld (0c38ah),a
	ret
; 9DF7h. A keeps bit 7. C is the primary slot. Try four subslots.
find_sub:
	and 080h
	or c
	ld b,004h
find_sub_lp:
	push bc
	call slot_yz
	pop bc
	ret c
	add a,004h
	djnz find_sub_lp
	ret
; 9E07h. Carry when RDSLT of 4010h is 59h and 4011h is 5Ah. The slot id
; stays at C38Ah.
slot_yz:
	ld (0c38ah),a
	ld hl,04010h
	call RDSLT
	cp 059h
	jr nz,slot_miss
	ld hl,04011h
	ld a,(0c38ah)
	call RDSLT
	cp 05ah
	jr nz,slot_miss
	ld a,(0c38ah)
	scf
	ret
slot_miss:
	ld a,(0c38ah)
	and a
	ret
; 9E2Bh. Clear page with D = 1, open the frame, and show it.
; cell0 = 01h, cell1 = 07h. phase, vram_page, and pager_index are 0.
; frame_done is 1. Ends at show_frame.
open_room:
	ld d,001h
	call clear_page
	call sub_7206h
	call sub_8502h
	call frame_open
	call fill_99
	call screen_on
	call sub_82a2h
	call full_list
	call 06ee9h
	call sub_85c2h
	ld hl,00701h
	ld (cell0),hl
	ld hl,0ca89h
	ld (hl),002h
	ld hl,0d7f1h
	set 7,(hl)
	ld hl,00000h
	ld (phase),hl
	xor a
	ld (vram_page),a
	ld (pager_index),a
	ld (0caadh),a
	ld (0ca22h),a
	inc a
	ld (frame_done),a
	ld a,01ch
	ld (0e20bh),a
	ld a,005h
	ld (0ca7ah),a
	call sub_6f78h
	call call_a0ab
	call load_d7d0
	call reset_room
	call rebuild_1
	ld hl,l8a80h
	ld (0c702h),hl
	jp show_frame
; 9E94h. CA20h becomes FFFFh and D44Ah becomes FFh. Fills 7 bytes at D8D8h,
; then the room calls, ending at call_a598.
reset_room:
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
	call fill_byte
	call init_d770
	call call_a000_07
	call call_a985
	call arm_d66c
	call arm_d670
	call arm_d674
	call arm_d7d5
	call copy_d7fe
	call call_b62f
	call clear_sprites
	call unpack_e740
	call walk_pagers
	call sub_804eh
	call call_68e3
	call call_6ba5
	call 05afeh
	jp call_a598
; 9EE5h. D66Ch 0 returns. Bit 5 of D7D7h clear stores 01h, 80h, 00h at
; CA7Bh. Bit 5 set stores 03h and jumps to call_a234.
arm_d66c:
	ld a,(0d66ch)
	or a
	ret z
	ld hl,0ca7bh
	ld a,(0d7d7h)
	bit 5,a
	jr nz,arm_d66c_on
	ld (hl),001h
	inc hl
	ld (hl),080h
	inc hl
	ld (hl),000h
	ret
arm_d66c_on:
	ld (hl),003h
	jp call_a234
; 9F02h. D670h 0 returns. Bit 3 of D7D7h set stores 4 at CA90h, otherwise 1.
; CA91h and CA92h are 00h and 01h either way.
arm_d670:
	ld a,(0d670h)
	or a
	ret z
	ld hl,0ca90h
	ld a,(0d7d7h)
	bit 3,a
	jr z,arm_d670_one
	ld b,004h
	ld de,00100h
	jr arm_d670_store
arm_d670_one:
	ld b,001h
	ld de,00100h
arm_d670_store:
	ld (hl),b
	inc hl
	ld (hl),e
	inc hl
	ld (hl),d
	ret
; 9F23h. D674h 0 returns. Bit 2 of D7D4h stores 4 at CA89h and 0200h at
; CA8Ah. Bit 3 stores 0 and 4000h. Neither stores 2 at CA89h and 10h at CA8Ch.
arm_d674:
	ld a,(0d674h)
	or a
	ret z
	ld hl,0ca89h
	ld a,(0d7d4h)
	bit 2,a
	jr nz,arm_d674_b2
	bit 3,a
	jr nz,arm_d674_b3
	ld (hl),002h
	ld hl,0ca8ch
	ld (hl),010h
	ret
arm_d674_b3:
	ld (hl),000h
	ld hl,04000h
	ld (0ca8ah),hl
	ret
arm_d674_b2:
	ld (hl),004h
	ld hl,00200h
	ld (0ca8ah),hl
	ret
; 9F50h. Bit 2 of D7D5h set returns. Bit 3 clear returns. Otherwise CB39h
; is 1 and CB3Ah is 0080h.
arm_d7d5:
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
; 9F65h. D7DEh bit 0 sets bit 7 of D7FEh. D7E4h bit 0 sets bit 5.
; D7E4h bit 1 sets bit 6.
copy_d7fe:
	ld hl,0d7feh
	ld a,(0d7deh)
	rra
	jr nc,d7fe_lo
	set 7,(hl)
d7fe_lo:
	ld a,(0d7e4h)
	rra
	jr nc,d7fe_hi
	set 5,(hl)
d7fe_hi:
	rra
	ret nc
	set 6,(hl)
	ret
; 9F7Dh. edge_id set returns. tile_kind is stored at D4F5h, clamped to 2.
; A changed value jumps to 06CCAh.
store_kind:
	ld a,(edge_id)
	or a
	ret nz
	ld hl,0d4f5h
	ld a,(tile_kind)
	cp 002h
	jr c,kind_cap
	ld a,002h
kind_cap:
	cp (hl)
	ret z
	ld (hl),a
	jp 06ccah
; 9F94h. CB39h 0, phase set, moved clear, or busy set returns. tile_kind
; set stores 0004h at CB3Ah. Otherwise CB3Ah counts down, reloads 0100h,
; and increments CB51h. CB51h already 1 calls 0AF05h and clears it.
tick_cb39:
	ld a,(0cb39h)
	or a
	ret z
	ld a,(phase)
	or a
	ret nz
	ld a,(moved)
	or a
	ret z
	ld a,(busy)
	or a
	ret nz
	ld a,(tile_kind)
	or a
	jr nz,cb39_kind
	ld a,(0cb51h)
	dec a
	jr z,cb39_done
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
	ld a,(pos0)
	ld e,a
	ld a,(pos1)
	ld d,a
	call 079abh
	jp 06a8fh
cb39_kind:
	ld hl,00004h
	ld (0cb3ah),hl
	ret
cb39_done:
	call 0af05h
	ld hl,0cb51h
	ld (hl),000h
	ret
; 9FE6h. Handler 14h returns. CB3Dh set returns. Otherwise CB3Dh becomes 1
; and CB3Eh becomes 10h.
arm_cb3d:
	ld a,(handler_index)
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
; 9FF7h. CB3Dh 0 returns. Otherwise CB3Eh counts down, and 0 clears CB3Dh.
tick_cb3d:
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
; list_lmmm positions and tile ids. FEh starts the next position. FFh ends.
open_tiles:
	defb 040h, 060h
	defb 00dh, 019h, 018h, 01eh, 013h, 018h, 01fh, 00fh
	defb 0feh
	defb 040h, 070h
	defb 01dh, 00bh, 020h, 00fh, 0f0h, 016h, 019h, 00bh, 00eh
	defb 0feh
	defb 040h, 080h
	defb 00fh, 018h, 00eh
	defb 0ffh
; A021h. Copied to C2A0h. The port pair comes from the word at 0006h.
; Status bit 7 with CA1Ch set clears R#8 bit 1, writes R#2 = 1Fh, then
; R#23 and R#19 from seq_id. The other path waits for status bit 5, sets
; R#8 bit 1, writes R#2 = 3Fh and R#23 = 0, and returns carry.
vdp_stat:
	ld hl,(00006h)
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
	jr nc,stat_low
	ld a,(0ca1ch)
	and a
	ret z
	ld c,h
	ld a,(RG8SAV)
	and 0fdh
	out (c),a
	ld a,088h
	out (c),a
	ld a,01fh
	out (c),a
	ld a,082h
	out (c),a
	ld c,h
	ld a,(seq_id)
	sub 002h
	cp 003h
	ld a,(0fff6h)
	ld b,a
	jr nc,stat_out
	xor a
	ld b,008h
stat_out:
	out (c),a
	ld a,097h
	out (c),a
	ld a,0b4h
	add a,b
	jr nz,stat_reg
	inc a
stat_reg:
	out (c),a
	ld a,093h
	out (c),a
	xor a
	ret
stat_low:
	ld a,b
	rra
	ccf
	ret c
	ld a,(0ca1ch)
	and a
	jr z,stat_carry
stat_wait:
	ld c,h
	ld a,002h
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	bit 5,a
	jr z,stat_wait
	ld c,h
	ld a,(RG8SAV)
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
stat_carry:
	scf
	ret
; A0B6h. Copied to irq_ram. Calls the status routine at C2A0h. Carry
; returns through RDVDP. CAC0h clear counts down CA18h, CB63h, and CAF7h.
; CA06h 0 pages banks 10h–13h and calls 4006h. CA05h 0 pages bank 3Fh,
; calls B800h, then pages bank 03h.
irq_src:
	di
	call 0c2a0h
	jr nc,irq_tick
	call RDVDP
	ei
	ret
irq_tick:
	ld a,(0cac0h)
	and a
	jr nz,irq_ca06
	ld hl,0ca18h
	ld a,(hl)
	and a
	jr z,irq_cb63
	dec (hl)
irq_cb63:
	ld hl,(0cb63h)
	ld a,l
	or h
	jr z,irq_caf7
	dec hl
	ld (0cb63h),hl
irq_caf7:
	ld hl,(0caf7h)
	ld a,h
	or l
	jr z,irq_caf7_st
	dec hl
irq_caf7_st:
	ld (0caf7h),hl
irq_ca06:
	ld hl,0ca06h
	ld a,(hl)
	and a
	jr nz,irq_ret
	inc (hl)
	ld a,010h
	ld (05000h),a
	inc a
	ld (07000h),a
	inc a
	ld (09000h),a
	inc a
	ld (0b000h),a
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
	ld (0b000h),a
	ld hl,0ca05h
	ld a,(hl)
	and a
	jr nz,irq_ret
	inc (hl)
	ei
	ld a,03fh
	ld (0b000h),a
	ld (0c383h),a
	call 0b800h
	ld a,003h
	ld (0b000h),a
	ld (0c383h),a
	jr c,irq_ca05
	call 08045h
	call 0728eh
irq_ca05:
	xor a
	ld (0ca05h),a
irq_ret:
	call RDVDP
	ei
	ret
; A14Bh. Copied to C340h. Pages banks 10h–13h, calls 4003h, restores the
; mapper bytes at C380h, and returns.
map_4003:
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
	ld (0b000h),a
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
	ld (0b000h),a
	pop af
	pop ix
	pop bc
	pop de
	pop hl
	ei
	ret
; A186h. Copied to C000h. Pages banks 10h–13h, calls 4000h, restores the
; mapper bytes at C380h, and returns.
map_c000:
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
	ld (0b000h),a
	call rom_header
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
	ld (0b000h),a
	pop af
	pop bc
	pop de
	pop hl
	ei
	ret
; A1BBh. Clear CA58h. CB1Ah, CB15h, and CB1Eh become 1. handler_index and
; op_id become 0. CB0Dh is 0303h, CB29h is 20h, and CB26h is 80h.
arm_idle:
	xor a
	ld (0ca58h),a
	inc a
	ld (0cb1ah),a
	ld (0cb15h),a
	ld (0cb1eh),a
	xor a
	call set_handler
	ld hl,00303h
	ld (0cb0dh),hl
	ld a,020h
	ld (0cb29h),a
	ld a,080h
	ld (0cb26h),a
	ret
; A1DEh. Handler 14h, handler at least 1Bh, or active_id 2 returns.
; Otherwise run the handler, the tile and zone checks, and call_a14d.
live_step:
	call dispatch_handler
	ld a,(handler_index)
	cp 014h
	ret z
	cp 01bh
	ret nc
	ld a,(active_id)
	cp 002h
	ret z
	call call_a6f9
	call 0642ch
	call pager_06
	call store_kind
	call tick_cb39
	call tick_cb3d
	call zone_scan
	call arm_cb32
	jp call_a14d
; A20Bh. busy set returns. handler_index selects one of 29 handlers.
dispatch_handler:
	ld a,(busy)
	or a
	ret nz
	ld a,(handler_index)
	call dispatch_a

jt_a216_start:
	defw idle_input
	defw move_input
	defw hold_input
	defw tick_turn
	defw handler_ret
	defw tick_h5
	defw tick_h6
	defw use_clear
	defw tick_cb25
	defw step_mark
	defw step_span
	defw span_input
	defw slide_4c
	defw tick_2c
	defw pan_move
	defw climb_78
	defw step_diag
	defw slide_be
	defw drop_cb31
	defw sink_pos
	defw vent_step
	defw floor_b8
	defw land_16
	defw step_42
	defw load_44
	defw call_a000_0b
	defw sink_fast
	defw blank_slot
	defw blank_done
jt_a216_end:
; A250h. Store E0h at DC10h, set CB63h to 012Ch, and advance handler_index.
blank_slot:
	ld a,0e0h
	ld (0dc10h),a
	ld hl,0012ch
	ld (0cb63h),hl
	ld hl,handler_index
	inc (hl)
	ret
; A260h. Return while CB63h is nonzero. Then clear CB58h and CA40h and
; jump to sub_6a0dh.
blank_done:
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
	jp sub_6a0dh
; A276h. CA58h set returns. both_trig carry starts a hold. hold set, or no
; trigger edge, steps the actor. Trigger A edge jumps to use_held. Trigger B
; edge turns.
idle_input:
	ld a,(0ca58h)
	or a
	ret nz
	call both_trig
	jp c,begin_hold
	ld a,(hold)
	or a
	jp nz,step_actor
	ld a,(input_edge)
	and 010h
	jp nz,use_held
	ld a,(input_edge)
	and 020h
	jp nz,turn_held
	jp step_actor
; A29Bh. Carry when trigger B is held and trigger A rises. Returns clear
; when D820h is 8, screen is 5, and D821h is below 0Fh. Pager 12h returns
; clear on screen 0Ch, and on screen 2 when D8AAh is set. gfx_id 26h, a set
; tile_kind, CB37h, CAA0h, or CB4Bh also return clear. D43Bh set returns
; clear when bit 6 of D7D9h is set.
both_trig:
	ld a,(0d820h)
	cp 008h
	jr nz,trig_pager
	ld a,(screen_id)
	cp 005h
	jr nz,trig_pager
	ld a,(0d821h)
	cp 00fh
	jr c,trig_clear
trig_pager:
	ld a,(pager_index)
	cp 012h
	jr nz,trig_gfx
	ld a,(screen_id)
	cp 00ch
	jr z,trig_clear
	cp 002h
	jr nz,trig_gfx
	ld a,(0d8aah)
	or a
	jr z,trig_gfx
trig_clear:
	or a
	ret
trig_gfx:
	ld a,(gfx_id)
	cp 026h
	jr nz,trig_d43b
	or a
	ret
trig_d43b:
	ld a,(0d43bh)
	or a
	jr z,trig_free
	ld a,(0d7d9h)
	rla
	rla
	ccf
	ret nc
trig_free:
	ld a,(tile_kind)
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
	ld a,(input)
	and 020h
	ret z
	ld a,(input_edge)
	and 010h
	ret z
	scf
handler_ret:
	ret
; A302h. both_trig carry starts a hold. hold set, or tile_kind set with
; CAAAh set, clears D750h and D751h. Trigger A held, with CB37h clear or
; CB29h at least 0Bh, stores 1 at CB15h and CB13h and jumps to use_item.
move_input:
	call both_trig
	jp c,begin_hold
	ld a,(hold)
	or a
	jr nz,move_clear
	ld a,(tile_kind)
	or a
	jr z,move_a
	ld a,(0caaah)
	or a
	jr nz,move_clear
move_a:
	ld a,(input)
	and 010h
	jr z,move_clear
	ld a,(0cb37h)
	or a
	jr z,move_go
	ld a,(0cb29h)
	cp 00bh
	jr c,move_clear
move_go:
	ld a,001h
	ld (0cb15h),a
	ld (0cb13h),a
	call 0986ah
	jp use_item
move_clear:
	xor a
	ld (0d750h),a
	ld (0d751h),a
	ld a,(input_edge)
	and 020h
	jr nz,turn_held
; A34Ah. Kind 6 at CB80h skips the four calls. Then jump to 0ADA6h.
step_actor:
	ld a,(0cb80h)
	cp 006h
	jr z,step_ada6
	call 0889dh
	call check_hold
	call try_move
	call place_held
step_ada6:
	jp tick_cb26
; A360h. held_id 7 returns. CB17h becomes dir + 8, CB1Dh becomes 4, and
; handler_index and op_id become 3. E220h 0 calls test_ahead.
turn_held:
	ld a,(held_id)
	cp 007h
	ret z
	ld a,(dir)
	add a,008h
	ld (0cb17h),a
	ld a,004h
	ld (0cb1dh),a
	ld a,003h
	call set_handler
	ld a,(0e220h)
	or a
	call z,test_ahead
	call gate_0a
	call call_aed1
	jp call_af0d
; A388h. Clear CB2Eh, set CB31h, and start a hold with handler 2.
; CB1Eh becomes 4 and CB0Ah becomes 1.
begin_hold:
	xor a
	ld (0cb2eh),a
	inc a
	ld (0cb31h),a
	call set_hold
	ld a,002h
	call set_handler
	ld a,004h
	ld (0cb1eh),a
	ld a,001h
	ld (0cb0ah),a
	call arm_cb26
	jp 06a3ch
; A3A8h. A is stored at handler_index and op_id.
set_handler:
	ld hl,handler_index
	ld (hl),a
	inc l
	ld (hl),a
	ret
; A3AFh. hold becomes 1. CB17h becomes dir + 4.
set_hold:
	ld a,001h
	ld (hold),a
	ld a,(dir)
	add a,004h
	ld (0cb17h),a
	ret
; A3BDh. CB4Bh set, or a trigger edge, jumps to hold_end. CB2Eh then selects
; one of four steps.
hold_input:
	ld a,(0cb4bh)
	or a
	jp nz,hold_end
	ld a,(pager_index)
	cp 012h
	jr nz,la3d0h
	cp 00ch
	jp z,hold_end
la3d0h:
	ld a,(input_edge)
	and 030h
	jp nz,hold_end
	ld a,(0cb2eh)
	call dispatch_a

jt_a3de_start:
	defw hold_count
	defw hold_probe
	defw hold_walk
	defw hold_dir
jt_a3de_end:
; A3E6h. Count CB1Eh down. At 0, advance CB2Eh.
hold_count:
	ld hl,0cb1eh
	dec (hl)
	ret nz
; A3EBh. Increment CB2Eh.
bump_phase:
	ld hl,0cb2eh
	inc (hl)
	ret
; A3F0h. The dir byte masks input: 01h, 02h, 04h, 08h for dir 1..4.
; No matching bit returns. handler 0Bh clears hold and jumps to 0986Ah.
; try_forward uses B = 2, 3, 4, and also 5 and 6 when dir is below 3.
; Carry bumps CB2Eh, clears the fraction bytes, and stores 3 at CB18h.
; No carry with B = 7 calls 07EEEh and, on carry, aligns the position.
hold_probe:
	call hold_scan
	call set_hold
	ld a,(dir)
	dec a
	ld hl,dir_mask
	call add_hl_a
	ld a,(input)
	and (hl)
	ret z
	call scan_ca8d
	ld a,(handler_index)
	cp 00bh
	jr z,probe_done
	ld b,002h
	call try_forward
	ret c
	call bump_phase
	ld b,003h
	call try_forward
	jr c,probe_bump
	ld b,004h
	call try_forward
	jr c,probe_bump
	ld a,(dir)
	cp 003h
	jr nc,probe_last
	ld b,005h
	call try_forward
	jr c,probe_bump
	ld b,006h
	call try_forward
	jr c,probe_bump
probe_last:
	call probe_done
	ld b,007h
	call 07eeeh
	ret nc
	jp align_pos
probe_bump:
	call bump_phase
	call clear_pos_frac
	ld a,003h
	ld (0cb18h),a
	ret
probe_done:
	xor a
	ld (hold),a
	jp 0986ah
; Bit tested in input for dir 1..4: up, down, left, right.
dir_mask:
	defb 001h, 002h, 004h, 008h
; A45Eh. 07EEEh returning carry returns carry. Otherwise jump to call_ba03.
try_forward:
	call 07eeeh
	ret c
	jp call_ba03
; A465h. Third hold_input step. dir different from CB0Dh jumps to hold_reset.
; A match runs try_move, caps pos0, and scans spans. A set edge_id returns.
; CB30h 0 returns. Otherwise CB30h is cleared and control falls into hold_reset.
hold_walk:
	call check_hold
	ld a,(dir)
	ld hl,0cb0dh
	cp (hl)
	jr nz,hold_reset
	call try_move
	call cap_near
	call scan_ca8d
	ld a,(edge_id)
	or a
	ret nz
	ld hl,0cb30h
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
; A487h. Clear CB2Eh. Handler 0Bh returns. Otherwise set hold and store 4 at CB1Eh.
hold_reset:
	ld hl,0cb2eh
	ld (hl),000h
	ld a,(handler_index)
	cp 00bh
	ret z
	call set_hold
	ld a,004h
	ld (0cb1eh),a
	ret
; A49Bh. Clear the fraction bytes. Add the dir pair and mask both
; positions with FCh. Pairs are (0, 0), (10h, 0), (0, F8h), (0, 08h).
align_pos:
	ld hl,align_off
	call clear_pos_frac
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(pos0)
	add a,(hl)
	and 0fch
	ld (pos0),a
	inc hl
	ld a,(pos1)
	add a,(hl)
	and 0fch
	ld (pos1),a
	ret
align_off:
	defb 000h, 000h
	defb 010h, 000h
	defb 000h, 0f8h
	defb 000h, 008h
; A4C5h. CA9Bh set skips the guards. CA8Dh clear and CB29h 0 returns.
; CA64h set returns. gfx_id 39h returns when the screen is not 0.
; Otherwise clear CB31h, start a hold, and set handler 5 with op 4.
; CB28h becomes 0 and CB29h becomes 20h.
hold_end:
	ld a,(0ca9bh)
	or a
	jr nz,arm_h5
	ld a,(0ca8dh)
	or a
	jr nz,hold_ca64
	ld a,(0cb29h)
	or a
	ret z
hold_ca64:
	ld a,(0ca64h)
	or a
	ret nz
	ld a,(gfx_id)
	cp 039h
	jr nz,arm_h5
	ld a,(screen_id)
	or a
	ret nz
arm_h5:
	xor a
	ld (0cb31h),a
	call set_hold
	ld a,004h
	ld (0cb1eh),a
	ld a,005h
	ld (handler_index),a
	dec a
	ld (op_id),a
	xor a
	ld (0cb28h),a
	ld a,020h
	ld (0cb29h),a
	ret
; A506h. dir different from CB0Dh stores 1 at CB2Eh and returns.
; A match runs try_move_alt and caps pos0. try_forward with B = 2
; returning no carry returns. dir of 3 or 4 jumps to hold_reset.
; A lower dir stores ((pos0 - 2) & F8h) + 7 at pos0 first.
hold_dir:
	call hold_scan
	ld a,(dir)
	ld hl,0cb0dh
	cp (hl)
	jr z,dir_eq
	ld hl,0cb2eh
	ld (hl),001h
	ret
dir_eq:
	call try_move_alt
	call cap_near
	ld b,002h
	call try_forward
	ret nc
	ld a,(dir)
	cp 003h
	jr nc,dir_snap
	ld a,(pos0)
	sub 002h
	and 0f8h
	add a,007h
	ld (pos0),a
dir_snap:
	jp hold_reset
; A53Ah. near_id 0 returns. pos0 at or above B0h is stored as B0h.
cap_near:
	ld a,(near_id)
	or a
	ret z
	ld b,0b0h
	ld hl,pos0
	ld a,(hl)
	cp b
	ret c
	ld (hl),b
	ret
; A549h. Handler 3. Count CB1Dh down. At 0, CB75h of 2 stores 1 at
; CB76h, then call 079B4h and load_by_id.
tick_turn:
	ld hl,0cb1dh
	dec (hl)
	ret nz
	ld a,(0cb75h)
	cp 002h
	jr nz,turn_flag
	ld a,001h
	ld (0cb76h),a
turn_flag:
	call 079b4h
	jp load_by_id
; A560h. Handler 5. Count CB1Eh down. At 0, clear hold and load_by_id.
tick_h5:
	ld hl,0cb1eh
	dec (hl)
	ret nz
	xor a
	ld (hold),a
	jp load_by_id
; A56Ch. E040h or busy set returns. D752h 0, after use_item, returns.
; held_id 7, 8, 0Bh, or 9 starts handler 6. held_id 0Ch sets handler 18h
; and op 3, and stores dir + 8 at CB17h. Kind 3 or 7 at CB80h sets
; handler 8, CB17h to 1, and CB25h to 4. CB60h or CB61h set also starts
; handler 6.
use_held:
	ld a,(0e040h)
	or a
	ret nz
	ld a,(busy)
	or a
	ret nz
	call use_item
	ld a,(0d752h)
	or a
	ret z
	ld a,(held_id)
	cp 007h
	jr z,use_h6
	cp 008h
	jr z,use_h6
	cp 00bh
	jr z,use_h6
	cp 009h
	jr z,use_h6
	cp 00ch
	jr z,use_0c
	ld a,(0cb80h)
	cp 003h
	jr z,use_h8
	cp 007h
	jr z,use_h8
	ld a,(0cb60h)
	or a
	jr nz,use_h6
	ld a,(0cb61h)
	or a
	jr nz,use_h6
	ret
use_h8:
	ld a,008h
	call set_handler
	ld a,001h
	ld (0cb17h),a
	ld a,004h
	ld (0cb25h),a
	ret
use_0c:
	ld a,(dir)
	add a,008h
	ld (0cb17h),a
	ld hl,handler_index
	ld (hl),018h
	inc l
	ld (hl),003h
	ret
use_h6:
	call set_hold
	ld a,004h
	ld (0cb1eh),a
	ld (op_id),a
	ld a,006h
	ld (handler_index),a
	ret
; A5DFh. Handler 6. Count CB1Eh down. At 0, clear handler_index, op_id,
; hold, CB60h, and CB61h.
tick_h6:
	ld hl,0cb1eh
	dec (hl)
	ret nz
	xor a
	ld hl,00000h
	ld (handler_index),hl
	ld (hold),a
	ld hl,0cb60h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; A5F5h. Handler 7. Clear hold and jump to use_item.
use_clear:
	xor a
	ld (hold),a
	jp use_item
; A5FCh. Handler 8. Count CB25h down. The pass that finds 2 increments
; CB81h, stores 2 at CB17h, and jumps to 06A29h. Reaching 0 clears
; handler_index and op_id.
tick_cb25:
	ld hl,0cb25h
	ld a,(hl)
	or a
	jr z,cb25_clr
	dec (hl)
	cp 002h
	ret nz
	ld hl,0cb81h
	inc (hl)
	ld a,002h
	ld (0cb17h),a
	jp 06a29h
cb25_clr:
	xor a
	ld (op_id),a
	ld (handler_index),a
	ret
; A61Bh. Handler 9. Step the actor. The first time moved is set, store 1
; at CABCh and jump to 06AC6h. moved clear stores 0 there.
step_mark:
	call arm_0a
	call step_actor
	ld hl,0cabch
	ld a,(moved)
	or a
	jr z,mark_clr
	ld a,(hl)
	or a
	ret nz
	inc (hl)
	jp 06ac6h
mark_clr:
	ld (hl),000h
	ret
; A634h. Handler 0Ah. phase set returns. span_skip returning carry returns.
; CAF0h set is cleared. Pager 0Ah on screen 9 returns. call_a330 returning
; no carry returns. Otherwise store 0 at pos1_frac, A at pos1, and set
; handler 16h.
step_span:
	call arm_0a
	call step_actor
	ld a,(phase)
	or a
	ret nz
	call span_skip
	ret c
	ld hl,0caf0h
	ld a,(hl)
	or a
	jr z,span_0a
	ld (hl),000h
	jr span_go
span_0a:
	ld a,(pager_index)
	cp 00ah
	jr nz,span_go
	ld a,(screen_id)
	cp 009h
	ret z
span_go:
	call call_a330
	ret nc
	ld hl,pos1_frac
	ld (hl),000h
	inc hl
	ld (hl),a
	ld a,016h
	ld (handler_index),a
	ret
; A66Ch. Carry for pager 9 when bit 1 of D7DCh is set, and for pager 0Bh
; when bit 2 of D7D6h is clear. Otherwise carry is clear.
span_skip:
	ld a,(pager_index)
	cp 009h
	jr nz,skip_0b
	ld a,(0d7dch)
	bit 1,a
	jr z,skip_nc
	scf
	ret
skip_0b:
	cp 00bh
	jr nz,skip_nc
	ld a,(0d7d6h)
	bit 2,a
	jr nz,skip_nc
	scf
	ret
skip_nc:
	and a
	ret
; A68Bh. Pager 0Ah on screen 0Bh, 0Ch, 10h, or 11h stores CB35h as the
; handler and op, and clears CB0Ah.
arm_0a:
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(screen_id)
	cp 00bh
	jr z,arm_set
	cp 00ch
	jr z,arm_set
	cp 010h
	jr z,arm_set
	cp 011h
	ret nz
arm_set:
	ld a,(0cb35h)
	call set_handler
	xor a
	ld (0cb0ah),a
	ret
; A6AEh. Handler 0Bh. Clear hold. A set edge_id stores 1 at CB50h.
; CB50h and CB32h both set reset CB28h and jump to arm_h2.
; Otherwise B is 1Ch for dir 1 and 1Dh for any other dir. CB29h below B,
; or neither trigger held, walks. dir 1 with CB29h below 1Fh subtracts 3
; from pos0, then clears the range and jumps to arm_h5.
span_input:
	xor a
	ld (hold),a
	ld a,(edge_id)
	or a
	jr z,span_set
	ld a,001h
	ld (0cb50h),a
span_set:
	ld a,(0cb50h)
	or a
	jr z,span_plain
	ld a,(0cb32h)
	or a
	jr z,span_plain
	call reset_cb28
	jp arm_h2
span_plain:
	ld a,(dir)
	dec a
	ld b,01ch
	jr z,span_b
	inc b
span_b:
	ld a,(0cb29h)
	cp b
	jr c,span_walk
	ld a,(input)
	and 030h
	jr z,span_walk
	ld a,(dir)
	dec a
	jr nz,span_nudge
	ld a,(0cb29h)
	cp 01fh
	jr nc,span_nudge
	ld hl,pos0
	ld a,(hl)
	sub 003h
	ld (hl),a
span_nudge:
	call clear_range
	jp arm_h5
span_walk:
	call check_hold
	call try_move
	call span_limit
	call door_07
	call span_fwd
	call warp_room
	jr span_axis
; A713h. A set edge_id jumps to range_out. span_range returning carry
; returns. Handler 0Bh jumps to span_store.
span_limit:
	call span_door
	ld a,(edge_id)
	or a
	jp nz,range_out
	call span_range
	ret c
	ld a,(handler_index)
	cp 00bh
	ret nz
	jp span_store
span_axis:
	ld a,(input)
	and 003h
	ret nz
	ld a,(input)
	and 00ch
	ret z
	ld hl,0cb28h
	ld a,(hl)
	or a
	jp z,range_back
	inc l
	ld a,(hl)
	cp 01ch
	ret c
	jp range_back
; A746h. Pager 0 uses screen 9. Pager 9 uses screen 0. Other pagers return.
; dir 1 and pos0 below 3Ch set edge_id and store BFh at pos0.
span_door:
	ld b,009h
	ld a,(pager_index)
	or a
	jr z,door_ok
	ld b,000h
	cp 009h
	ret nz
door_ok:
	ld a,(screen_id)
	cp b
	ret nz
	ld a,(dir)
	dec a
	ret nz
	ld a,(pos0)
	cp 03ch
	ret nc
	ld a,001h
	ld (edge_id),a
	ld hl,0bf00h
	ld (pos0_frac),hl
	ret
; A76Fh. CB2Fh selects one of two pos0 tests against the range at CB2Ah.
; Carry means the position was pushed back into range.
span_range:
	ld a,(0cb2fh)
	call dispatch_a

jt_a775_start:
	defw range_in
	defw range_off
jt_a775_end:
range_in:
	ld hl,(0cb2ah)
	ld a,(pos0)
	cp l
	jr c,range_out
	cp h
	jr nc,range_hi
	and a
	ret
range_off:
	ld hl,(0cb2ah)
	ld a,(pos0)
	sub 01ah
	jr nz,range_nz
	xor a
range_nz:
	cp l
	jr c,range_push
	ld a,(pos0)
	cp h
	jr nc,range_hi
	and a
	ret
range_push:
	ld a,l
	add a,01ah
	ld h,a
	ld l,000h
	ld (pos0_frac),hl
	ld bc,00200h
	call store_cb28
	scf
	ret
range_hi:
	sub h
	cp 008h
	jr nc,range_out
	call reset_cb28
	scf
	ret
range_out:
	call arm_h2
	ld a,(pager_index)
	or a
	ret nz
	ld a,(screen_id)
	cp 006h
	ret nz
	ld hl,0d7d0h
	res 5,(hl)
	scf
	ret
range_back:
	call reset_cb28
	call arm_h2
	ld a,(dir)
	dec a
	ret nz
	ld hl,pos0
	ld a,(hl)
	sub 004h
	ld (hl),a
	ret
; A7E0h. Set handler 2 and store 2 at CB2Eh.
arm_h2:
	ld a,002h
	call set_handler
	ld (0cb2eh),a
	ret
; A7E9h. Compare pos0 with the range at CB2Ah. Store the side in CB28h
; and the distance, clamped to 20h, in CB29h.
span_store:
	ld hl,(0cb2ah)
	ld a,(pos0)
	sub 020h
	jr nc,store_sub
	xor a
store_sub:
	sub l
	jr nc,store_hi
	neg
	cp 020h
	jr c,store_c
	ld bc,00020h
	jr store_go
store_c:
	ld c,a
	ld a,(0cb2fh)
	dec a
	jr nz,store_b2
	ld c,000h
store_b2:
	ld b,002h
	jr store_go
store_hi:
	ld a,h
	sub 020h
	ld b,a
	ld a,(pos0)
	sub b
	jr c,store_b0
	jr z,store_b0
	cp 020h
	jr c,store_b1
	ld bc,00020h
	jr store_go
store_b1:
	ld c,a
	ld b,001h
	jr store_go
store_b0:
	ld bc,00100h
store_go:
	jp store_cb28
; A82Fh. span_room returning carry returns, as does a set edge_id.
; CB28h 0, or the dir and CB29h test, calls 07EEEh with B = 1.
; Carry snaps dir. dir 1 subtracts 10h from pos0. moved becomes 1,
; handler_index and CB2Eh become 2, then the range is cleared.
span_fwd:
	call span_room
	ret c
	ld a,(edge_id)
	or a
	ret nz
	ld a,(0cb28h)
	or a
	jr z,fwd_go
	dec a
	ld a,(dir)
	jr nz,fwd_dec
	cp 002h
	ret nz
	ld a,(0cb29h)
	cp 00fh
	ret c
	jr fwd_go
fwd_dec:
	dec a
	ret nz
	ld a,(0cb29h)
	cp 010h
	ret c
fwd_go:
	ld b,001h
	call 07eeeh
	ret nc
	call snap_dir
	ld a,(dir)
	cp 001h
	jr nz,fwd_pos
	ld a,(pos0)
	sub 010h
	ld (pos0),a
fwd_pos:
	ld a,001h
	ld (moved),a
	inc a
	ld (handler_index),a
	ld (0cb2eh),a
	call clear_range
	jp hold_reset
; A881h. Store 0 at CB28h and 20h at CB29h, then clear CB2Ah and CB2Bh.
clear_range:
	call reset_cb28
	xor a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; A88Ah. Carry for pager 0 on screen 7, and for pager 9 on screen 0.
span_room:
	ld a,(pager_index)
	or a
	jr nz,room_09
	ld a,(screen_id)
	cp 007h
	jr z,room_c
room_nc:
	and a
	ret
room_09:
	cp 009h
	jr nz,room_nc
	ld a,(screen_id)
	or a
	ret nz
room_c:
	scf
	ret
; A8A4h. Pager 1, 3, or 4, cell 5 and 8, pos0 below 38h, and dir 1.
; Pager 1 stores 1 at CB5Ah. Pager 3 or 4 stores 2. Both bytes at CB0Dh
; become 2. The actors at CE00h are cleared, the page is cleared, and
; pos0 becomes 20h and pos1 becomes 64h. handler_index becomes 11h and
; op_id becomes 2.
warp_room:
	ld a,(pager_index)
	cp 001h
	jr z,warp_cell
	cp 003h
	jr z,warp_cell
	cp 004h
	ret nz
warp_cell:
	ld a,(cell0)
	cp 005h
	ret nz
	ld a,(cell1)
	cp 008h
	ret nz
	ld a,(pos0)
	cp 038h
	ret nc
	ld a,(dir)
	cp 001h
	ret nz
	ld a,(pager_index)
	cp 002h
	ld a,001h
	jr c,warp_go
	ld a,002h
warp_go:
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
	call fill_byte
	call 059efh
	call 04d2bh
	ld a,(vram_page)
	call clear_c0
	call 08511h
	call 08281h
	ld hl,idx0
	ld (hl),000h
	inc hl
	ld (hl),001h
	ld hl,08050h
	ld de,08eb4h
	call 055b1h
	call reset_cb28
	ld hl,pos0_frac
	xor a
	ld (hl),a
	inc hl
	ld (hl),020h
	inc hl
	ld (hl),a
	inc hl
	ld (hl),064h
	ld hl,handler_index
	ld (hl),011h
	inc hl
	ld (hl),002h
	call sub_7cbbh
	call 06b12h
	jp 06ae2h
; A931h. Handler 11h. op_id becomes 2 and pos0 advances by 4 until it
; reaches BEh. CB5Ah above 1 reloads pos0 with 20h and counts down.
; At 0, pos0 becomes 50h and pos1 becomes 90h, and the handler advances.
; Pager 13h switches to pager 12h. Any other pager stores cell 5, 8 and
; switches to pager 6.
slide_be:
	ld a,002h
	ld (op_id),a
	ld hl,pos0
	ld a,(hl)
	add a,004h
	ld (hl),a
	cp 0beh
	ret c
	ld a,(0cb5ah)
	dec a
	jr z,slide_done
	ld (0cb5ah),a
	ld (hl),020h
	ret
slide_done:
	ld (hl),050h
	inc hl
	inc hl
	ld (hl),090h
	ld hl,handler_index
	inc (hl)
	inc hl
	ld (hl),000h
	ld a,(pager_index)
	cp 013h
	jr z,slide_12
	ld a,005h
	ld (cell0),a
	ld a,008h
	ld (cell1),a
	ld a,006h
	call set_pager
	jp 06a3ch
slide_12:
	ld a,012h
	jp set_pager
; A977h. Handler 12h. Clear CB31h and load the handler record.
drop_cb31:
	xor a
	ld (0cb31h),a
	jp load_handler
; A97Eh. Pager 0, screen 7, pos0 at least 1Ah, and dir 2 set handler 0Ch
; and clear op_id and pos0_frac.
door_07:
	ld a,(pager_index)
	or a
	ret nz
	ld a,(screen_id)
	cp 007h
	ret nz
	ld a,(pos0)
	cp 01ah
	ret c
	ld a,(dir)
	cp 002h
	ret nz
	ld a,00ch
	ld (handler_index),a
	xor a
	ld (op_id),a
	ld (pos0_frac),a
	jp reset_cb28
; A9A4h. Handler 0Ch. CB14h becomes 1 and pos0 advances by 6 until 4Ch.
; Then hold is set, handler becomes 0Dh, op_id becomes 4, CB17h becomes 6,
; and CB2Ch becomes 8.
slide_4c:
	ld a,001h
	ld (0cb14h),a
	ld a,(pos0)
	add a,006h
	ld (pos0),a
	cp 04ch
	ret c
	ld a,04ch
	ld (pos0),a
	ld a,00dh
	ld (handler_index),a
	ld a,001h
	ld (hold),a
	ld a,006h
	ld (0cb17h),a
	ld a,004h
	ld (op_id),a
	ld a,008h
	ld (0cb2ch),a
	jp 06a3ch
; A9D5h. Handler 0Dh. Count CB2Ch down. At 0, clear hold, CB17h, CB31h,
; and CB0Ah, and store CB35h as the handler and op.
tick_2c:
	ld hl,0cb2ch
	dec (hl)
	ret nz
	xor a
	ld (hold),a
	ld (0cb17h),a
	ld (0cb31h),a
	ld (0cb0ah),a
	ld a,(0cb35h)
	jp set_handler
; A9EDh. Handler 0Eh. CB53h counts down, and hitting 0 runs pan_back.
; A direction bit, other than the block from pan_block, stores 30h at
; CB53h. The new cell is rejected when 07DA9h returns Z or a tile of at
; least 81h. Otherwise the screen is rebuilt and the bars are drawn.
pan_move:
	ld hl,0cb53h
	ld a,(hl)
	or a
	jr z,pan_dir
	dec (hl)
	jp z,pan_back
	ret
pan_dir:
	ld hl,0e256h
	ld a,(input)
	and 00fh
	ret z
	ld b,a
	call pan_block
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
	jr c,pan_go
	inc e
	ld c,0ffh
	rra
	jr c,pan_go
	inc e
	ld bc,0ff00h
	rra
	jr c,pan_go
	inc e
	ld b,001h
pan_go:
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
	call add_ca70
	push bc
	ld a,00dh
	ld (op_id),a
	call clear_sprites
	call clear_sat
	call screen_off
	call gfx_26
	pop bc
	call screen_set
	ld a,(screen_id)
	push af
	call 07bf1h
	call sub_7de2h
	pop af
	ld (screen_id),a
	call pan_bars
	call screen_on
	jp 06afah
; AA76h. Carry when up is held on pager 9, or on pager 0 with screen at
; least 7. Up clear returns with carry clear.
pan_block:
	and 001h
	ret z
	ld a,(pager_index)
	or a
	jr z,block_p0
	cp 009h
	jr z,block_c
	or a
	ret
block_p0:
	ld a,(screen_id)
	cp 007h
	ccf
	ret
block_c:
	scf
	ret
; AA8Eh. Fill six 18h by 2 bars and two 2 by 60h bars, color 77h, on vram_page.
pan_bars:
	ld hl,0105fh
	call bar_wide
	ld hl,0985fh
	call bar_wide
	ld hl,02830h
	call bar_wide
	ld hl,08030h
	call bar_wide
	ld hl,0288eh
	call bar_wide
	ld hl,0808eh
	call bar_wide
	ld hl,02630h
	ld bc,00260h
	call bar_hmmv
	ld hl,09830h
	ld bc,00260h
	jr bar_hmmv
; AAC3h. Width 18h, height 2.
bar_wide:
	ld bc,01802h
; AAC6h. H is X, L is Y, B is width, C is height. Color is 77h. D is vram_page.
bar_hmmv:
	ld a,(vram_page)
	ld d,a
	ld a,077h
	jp hmmv
; AACFh. E256h 0 returns. Otherwise clear it and CB62h, restore cell0 from
; CA70h, rebuild the screen, and set op_id from CB35h. CB53h reloads to 30h.
pan_back:
	ld hl,0e256h
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	ld (0cb62h),a
	ld hl,(0ca70h)
	ld (cell0),hl
	call screen_off
	call clear_sprites
	call clear_sat
	call gfx_26
	call screen_keep
	call show_240
	call sub_b5b5h
	ld a,(0cb35h)
	or a
	ld b,000h
	jr z,pan_op
	inc b
pan_op:
	ld a,b
	ld (op_id),a
	ld a,030h
	ld (0cb53h),a
	call sub_7de2h
	call vdp_wait
	jp screen_on
; AB10h. gfx_id other than 26h returns. active_id 1 jumps to 08587h.
; Otherwise fall through into add_ca70.
gfx_26:
	ld a,(gfx_id)
	cp 026h
	ret nz
	call sub_6f78h
	ld a,(active_id)
	dec a
	jp z,08587h
; AB20h. Add C to CA70h and B to CA71h.
add_ca70:
	ld a,(0ca70h)
	add a,c
	ld c,a
	ld a,(0ca71h)
	add a,b
	ld b,a
	ret
; AB2Bh. Handler 0Fh. Run commit_step. pos0 below 78h returns.
; Otherwise store 78h at pos0 and load_by_id.
climb_78:
	call commit_step
	ld a,(pos0)
	ld h,078h
	cp h
	ret c
	ld l,000h
	ld (pos0_frac),hl
	jp load_by_id
; AB3Dh. Handler 10h. active_id 0Ah or 0Bh skips the dir spin.
step_diag:
	ld a,(active_id)
	cp 00ah
	jr z,diag_go
	cp 00bh
	call nz,spin_dir
diag_go:
	call diag_step
	jp diag_bar
; AB4Fh. Add 2 to pos0 and subtract 2 from pos1. pos1 below 10h sets
; handler 1Bh.
diag_step:
	ld hl,pos0
	inc (hl)
	inc (hl)
	ld hl,pos1
	dec (hl)
	dec (hl)
	ld a,(hl)
	cp 010h
	ret nc
	ld hl,handler_index
	ld (hl),01bh
	jp sub_6ba0h
; AB65h. pos0 at least D6h stores 0 at CB28h and 2 at CB29h.
; pos0 below B7h returns. Otherwise C is 20h minus the distance past B7h,
; clamped to 20h, and B is 2.
diag_bar:
	ld a,(pos0)
	cp 0d6h
	jr nc,diag_cap
	sub 0b7h
	ret c
	cp 020h
	jr c,diag_lo
	xor a
diag_lo:
	ld b,a
	ld a,020h
	sub b
	ld c,a
	call diag_trim
	ld b,002h
	jp store_cb28
; AB81h. active_id 0Ah subtracts 8 from C. active_id 0Bh subtracts 10h.
diag_trim:
	ld a,(active_id)
	cp 00ah
	jr z,trim_0a
	cp 00bh
	ret nz
	ld a,c
	sub 010h
	ld c,a
	ret
trim_0a:
	ld a,c
	sub 008h
	ld c,a
	ret
diag_cap:
	ld bc,00200h
	jp store_cb28
; AB9Bh. B is 3. Fall through into spin_tick.
spin_dir:
	ld b,003h
; AB9Dh. tick masked with B nonzero returns. Otherwise dir advances, and 5
; wraps to 1.
spin_tick:
	ld a,(tick)
	and b
	ret nz
	ld hl,dir
	ld a,(hl)
	inc a
	cp 005h
	jr c,spin_1
	ld a,001h
spin_1:
	ld (hl),a
	ret
; ABAFh. Handler 13h. CB29h 0 sets handler 1Ch with CB63h = 01E4h.
; On an even tick, CB28h becomes 2, CB29h counts down, and pos0 advances.
sink_pos:
	call 06c6bh
	call spin_dir
	ld a,(0cb29h)
	or a
	jr z,sink_done
	ld a,(tick)
	rra
	ret c
	ld hl,0cb28h
	ld (hl),002h
	inc hl
	dec (hl)
	ld hl,pos0
	inc (hl)
	ret
sink_done:
	ld hl,001e4h
sink_arm:
	ld (0cb63h),hl
	ld hl,handler_index
	ld (hl),01ch
	jp sub_6ba0h
; ABDAh. Handler 1Ah. CB29h 0 sets handler 1Ch. Pager 11h uses 018Ch for
; CB63h, and any other pager uses 0108h. Otherwise CB28h becomes 2, CB29h
; drops by 2, and pos0 advances by 2.
sink_fast:
	ld a,(0cb29h)
	or a
	jr z,sink_end
	ld hl,0cb28h
	ld (hl),002h
	inc hl
	ld a,(hl)
	sub 002h
	jr nc,sink_sub
	xor a
sink_sub:
	ld (hl),a
	ld hl,pos0
	inc (hl)
	inc (hl)
	ret
sink_end:
	ld a,(pager_index)
	cp 011h
	ld hl,00108h
	jr nz,sink_arm
	ld hl,0018ch
	jr sink_arm
; AC02h. Handler 14h returns. Otherwise store E0h at DC10h, set handler 14h,
; dir 2, and CB29h to 20h. DFD8h set fills 10h bytes at DC58h with E0h.
arm_14:
	ld a,(handler_index)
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
	ld (op_id),a
	ld (hold),a
	ld a,014h
	ld (handler_index),a
	ld a,002h
	ld (dir),a
	ld a,020h
	ld (0cb29h),a
	ld a,(0dfd8h)
	or a
	jr z,arm_14b
	xor a
	ld (0dfd8h),a
	ld hl,0dc58h
	ld bc,0000fh
	ld a,0e0h
	call fill_with
arm_14b:
	call sub_6f78h
	jp sub_6ba0h
; AC48h. Handler 14h. Store E0h at DC10h. CB41h selects one of three steps.
vent_step:
	ld a,0e0h
	ld (0dc10h),a
	ld a,(0cb41h)
	call dispatch_a

jt_ac53_start:
	defw vent_spin
	defw vent_hold
	defw vent_done
jt_ac53_end:
; AC59h. Spin dir against tick bit 0..3. Count CB40h down from 40h. At 0,
; reload 20h, set op 4, hold, CB17h to 6, and dir to 2, then advance CB41h.
vent_spin:
	ld b,00fh
	call spin_tick
	ld hl,0cb40h
	dec (hl)
	ret nz
	ld (hl),020h
	ld a,004h
	ld (op_id),a
	ld a,001h
	ld (hold),a
	ld a,006h
	ld (0cb17h),a
	ld a,002h
	ld (dir),a
vent_next:
	ld hl,0cb41h
	inc (hl)
	ret
; AC7Eh. Count CB40h down. At 0, reload 10h, set op 2, and clear hold.
; tile_kind 0 adds 10h to pos0. Then advance CB41h.
vent_hold:
	ld hl,0cb40h
	dec (hl)
	ret nz
	ld (hl),010h
	ld a,002h
	ld (op_id),a
	xor a
	ld (hold),a
	ld a,(tile_kind)
	or a
	jr nz,vent_skip
	ld hl,pos0
	ld a,(hl)
	add a,010h
	ld (hl),a
vent_skip:
	jr vent_next
; AC9Dh. Count CB40h down. At 0, store 0090h at CB63h and set handler 1Ch.
vent_done:
	ld hl,0cb40h
	dec (hl)
	ret nz
	ld hl,00090h
	ld (0cb63h),hl
	ld hl,handler_index
	ld (hl),01ch
	ret
; ACAEh. Handler 15h. pos0 below B8h is stored as B8h, CB28h is cleared,
; and the handler reloads. pos0 below C0h returns. Otherwise B is 2 and
; C is 20h minus the distance past C0h.
floor_b8:
	call commit_step
	ld a,(pos0)
	cp 0b8h
	jr nc,floor_hi
	ld hl,0b800h
	ld (pos0_frac),hl
	xor a
	ld (0cb28h),a
	call load_by_id
	jp 05afeh
floor_hi:
	ld a,(pos0)
	sub 0c0h
	ret c
	ld b,a
	ld a,020h
	sub b
	ld c,a
	ld b,002h
	jp store_cb28
; ACD8h. Handler 16h. phase set calls 079A3h. pos0 counts down. pos0 at or
; above CAA7h returns. CAA5h 0 switches to pager 0Bh. CAA5h 4 stores 2Fh
; at pos0. Otherwise seq_id becomes 6. The tail sets handler 0Ah.
land_16:
	ld a,(phase)
	or a
	call nz,079a3h
	ld hl,pos0
	dec (hl)
	call span_gap
	ld hl,0caa7h
	ld a,(pos0)
	cp (hl)
	ret nc
	ld a,(0caa5h)
	or a
	jr z,land_0b
	cp 004h
	jr z,land_2f
	ld a,006h
	ld (seq_id),a
	xor a
	ld (0e1f1h),a
	inc a
	ld (0e1f0h),a
land_go:
	call reset_cb28
	ld a,00ah
	ld (handler_index),a
	jp 05afeh
land_0b:
	ld hl,cell0
	ld (hl),002h
	inc hl
	ld (hl),008h
	ld a,00bh
	call set_pager
	ld hl,09f00h
	ld (pos0_frac),hl
	ld h,068h
	ld (pos1_frac),hl
	jr land_go
land_2f:
	ld hl,02f00h
	ld (pos0_frac),hl
	jr land_go
; AD32h. HL is pos0. pos0 at or above CAA6h returns. Otherwise store 1 at
; CB28h and 20h plus (pos0 - CAA6h), clamped at 0, at CB29h.
span_gap:
	ld a,(hl)
	ld hl,0caa6h
	sub (hl)
	ret nc
	ld b,a
	ld a,020h
	add a,b
	bit 7,a
	jr z,gap_lo
	xor a
gap_lo:
	ld c,a
	ld b,001h
	jp store_cb28
; AD47h. Handler 17h. CB42h 0 runs commit_step. Otherwise clear it, set
; CB14h, and load_by_id.
step_42:
	ld hl,0cb42h
	ld a,(hl)
	or a
	jp z,commit_step
	xor a
	ld (hl),a
	inc a
	ld (0cb14h),a
	jp load_by_id
; AD58h. Handler 18h. CB44h set returns. Otherwise load_by_id.
load_44:
	ld a,(0cb44h)
	or a
	ret nz
	jp load_by_id
; AD60h. Kind at CB80h set returns. held_id 3 uses off_03. held_id 0Ah
; uses off_0a. dir selects a pair added to pos0 and pos1, stored at
; CB22h and CB23h. CB5Ch becomes 1.
place_held:
	ld a,(0cb80h)
	or a
	ret nz
	ld a,(held_id)
	or a
	ret z
	cp 003h
	jr z,held_03
	cp 00ah
	ret nz
	ld hl,off_0a
	jr held_add
held_03:
	ld hl,off_03
held_add:
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(pos0)
	add a,(hl)
	ld (0cb22h),a
	inc hl
	ld a,(pos1)
	add a,(hl)
	ld (0cb23h),a
	ld a,001h
	ld (0cb5ch),a
	ret
; Added to pos0, pos1 for dir 1..4 when held_id is 3.
off_03:
	defb 0b0h, 0f8h
	defb 020h, 0f8h
	defb 0e8h, 0c0h
	defb 0e8h, 030h
; Added to pos0, pos1 for dir 1..4 when held_id is 0Ah.
off_0a:
	defb 0c8h, 0f8h
	defb 008h, 0f8h
	defb 0f0h, 0d8h
	defb 0f0h, 018h
; ADA6h. DFF8h set returns. active_id must be 1 and hold must be clear.
; Handler 14h, a set tile_kind, or CB37h set calls arm_cb26. call_bd31
; returning no carry does too. CB26h counts down, and hitting 0 calls
; arm_cb26. 60h stores 1 at CB27h and 9 at op_id. 40h and 20h store 2.
; 30h and 10h store 3, and those two copy handler_index to op_id.
tick_cb26:
	ld a,(0dff8h)
	or a
	ret nz
	ld a,(active_id)
	dec a
	ret nz
	ld a,(hold)
	or a
	ret nz
	ld a,(handler_index)
	cp 014h
	jr z,arm_cb26
	ld a,(tile_kind)
	or a
	jr nz,arm_cb26
	ld a,(0cb37h)
	or a
	jr nz,arm_cb26
	call call_bd31
	jr nc,arm_cb26
	ld hl,0cb26h
	dec (hl)
	jr z,arm_cb26
	ld a,(hl)
	cp 060h
	jr z,cb26_60
	cp 040h
	jr z,cb26_2
	cp 030h
	jr z,cb26_3
	cp 020h
	jr z,cb26_2
	cp 010h
	jr z,cb26_3
	ret
cb26_60:
	ld a,001h
	ld (0cb27h),a
	ld a,009h
	ld (op_id),a
	ret
cb26_2:
	ld a,002h
	jr cb26_op
cb26_3:
	ld a,003h
cb26_op:
	ld (0cb27h),a
	ld a,(handler_index)
	ld (op_id),a
	ret
; AE04h. Copy handler_index to op_id, store 80h at CB26h, and clear CB27h.
arm_cb26:
	ld a,(handler_index)
	ld (op_id),a
	ld a,080h
	ld (0cb26h),a
	xor a
	ld (0cb27h),a
	ret
; AE14h. Pager 0Ah, screen 0Eh, pos0 in 28h..2Fh, dir 1, and pos1 in
; A8h..AFh. E1C0h 0 stores 1 and calls call_bc27. Any other value stores 2.
; Then jump to 06C33h.
gate_0a:
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(screen_id)
	cp 00eh
	ret nz
	ld a,(pos0)
	cp 028h
	ret c
	cp 030h
	ret nc
	ld a,(dir)
	dec a
	ret nz
	ld a,(pos1)
	cp 0a8h
	ret c
	cp 0b0h
	ret nc
	ld hl,0e1c0h
	ld a,(hl)
	or a
	jr z,gate_1
	ld (hl),002h
	jr gate_go
gate_1:
	ld (hl),001h
	call call_bc27
gate_go:
	jp 06c33h
; AE4Ah. Clear CB32h. CB28h 0 returns. CB28h 1 compares CB29h with 7.
; Any other value compares it with 6. CB29h below that stores 1 at CB32h.
arm_cb32:
	ld hl,0cb32h
	ld (hl),000h
	ld b,007h
	ld a,(0cb28h)
	or a
	ret z
	dec a
	jr z,cb32_cmp
	ld b,006h
cb32_cmp:
	ld a,(0cb29h)
	cp b
	ret nc
	ld (hl),001h
	ret
; AE63h. Clear D752h and call try_held. D752h 0 returns. held_id 0Ch or 5
; returns, as does CB75h of 2 or a set CB55h. Otherwise jump to lbe60h.
use_item:
	xor a
	ld (0d752h),a
	call try_held
	ld a,(0d752h)
	or a
	ret z
	call copy_held
	ld a,(held_id)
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
; AE8Bh. Clear CB52h. held_id below 2, or held_id 0Ch, returns.
; Otherwise store held_id there.
copy_held:
	ld hl,0cb52h
	ld (hl),000h
	ld a,(held_id)
	cp 002h
	ret c
	cp 00ch
	ret z
	ld (hl),a
	ret
; AE9Bh. hold set or held_id 0 returns. held_id 6 returns when DF80h
; masked with 7Fh is set. tile_kind of at least 2 jumps to 06C77h.
; held_id 0Ch, a set CB55h, or sub_be42h returning no carry jumps to 07FF0h.
; CB75h of 2 stores 1 at CB76h. held_id 1 also requires a trigger A edge.
; The accepting path jumps to 06AFAh.
try_held:
	ld a,(hold)
	or a
	ret nz
	ld a,(held_id)
	or a
	ret z
	ld a,(held_id)
	cp 006h
	jr nz,held_go
	ld a,(0df80h)
	and 07fh
	ret nz
held_go:
	ld a,(tile_kind)
	cp 002h
	jp nc,06c77h
	ld a,(held_id)
	cp 00ch
	jr z,held_out
	ld b,a
	ld a,(0cb55h)
	or a
	jr nz,held_out
	ld a,(0cb75h)
	cp 002h
	jr z,held_75
	ld a,b
	call sub_be42h
	jr nc,held_out
	ld a,(held_id)
	cp 003h
	jp nc,06c77h
	dec a
	jr nz,held_ok
	ld a,(input_edge)
	and 010h
	ret z
held_ok:
	jp 06afah
held_out:
	jp 07ff0h
held_75:
	ld a,001h
	ld (0cb76h),a
	jr held_ok
; AEF4h. Save IX. phase 0 calls set_d446. phase 1 calls 079BCh.
phase_call:
	push ix
	ld a,(phase)
	and a
	push af
	call z,set_d446
	pop af
	dec a
	call z,079bch
	pop ix
	ret
; AF05h. phase below 2 calls set_d446. IX is saved.
phase_lt2:
	push ix
	ld a,(phase)
	cp 002h
	call c,set_d446
	pop ix
	ret
; AF12h. Store 4 at D446h.
set_d446:
	ld a,004h
	ld (0d446h),a
	ret
; AF18h. Walk the actors at CB80h, CC00h, and CC80h.
walk_acts:
	call walk_cb80
	call walk_cc00
	call walk_cc80
	call call_af47
	jp call_b23f
; AF27h. Six 10h-byte actors at CB80h. A set kind calls act_one.
walk_cb80:
	ld ix,0cb80h
	ld b,006h
walk_slot:
	push bc
	ld a,(ix+actor.kind)
	or a
	call nz,act_one
	ld de,00010h
	add ix,de
	pop bc
	djnz walk_slot
	ret
; AF3Eh. Run 07FF9h, add the deltas, and call actor_hit. Kind 0 or 5
; returns. Kind 3 or 7 tests CB22h. Any other kind tests the actor position.
act_one:
	call 07ff9h
	call add_dpos
	call actor_hit
	ld a,(ix+actor.kind)
	or a
	ret z
	cp 003h
	jp z,bound_c0
	cp 007h
	jp z,bound_c0
	cp 005h
	ret z
	jp bound_hi
; AF5Ch. Eight 10h-byte actors at CC00h. A set kind calls call_b494.
walk_cc00:
	ld ix,0cc00h
	ld b,008h
walk_cc:
	push bc
	ld a,(ix+actor.kind)
	or a
	call nz,call_b494
	ld de,00010h
	add ix,de
	pop bc
	djnz walk_cc
	ret
; AF73h. Sixteen 8-byte slots at CC80h. Byte 0 set calls call_b66e.
walk_cc80:
	ld ix,0cc80h
	ld b,010h
walk_c8:
	push bc
	ld a,(ix+000h)
	or a
	call nz,call_b66e
	ld de,00008h
	add ix,de
	pop bc
	djnz walk_c8
	ret
; AF8Ah. When dpos_ok returns carry, add dpos0 into the pos0 word and
; dpos1 into the pos1 word. The high byte is the position.
add_dpos:
	call dpos_ok
	ret nc
	ld e,(ix+actor.pos0_frac)
	ld d,(ix+actor.pos0)
	ld l,(ix+actor.dpos0_frac)
	ld h,(ix+actor.dpos0)
	add hl,de
	ld (ix+actor.pos0_frac),l
	ld (ix+actor.pos0),h
	ld e,(ix+actor.pos1_frac)
	ld d,(ix+actor.pos1)
	ld l,(ix+actor.dpos1_frac)
	ld h,(ix+actor.dpos1)
	add hl,de
	ld (ix+actor.pos1_frac),l
	ld (ix+actor.pos1),h
	ret
; AFB5h. Kind 3, 4, or 7 returns carry when state is set. Kind 8 returns
; carry when frame is 0, and clears a set frame with carry clear.
; Any other kind returns carry.
dpos_ok:
	ld a,(ix+actor.kind)
	cp 003h
	jr z,dpos_st
	cp 004h
	jr z,dpos_st
	cp 007h
	jr z,dpos_st
	cp 008h
	jr z,dpos_fr
	scf
	ret
dpos_fr:
	ld a,(ix+actor.frame)
	or a
	ccf
	ret z
	xor a
	ld (ix+actor.frame),a
	and a
	ret
dpos_st:
	ld a,(ix+actor.state)
	or a
	ret z
	scf
	ret
bound_hi:
	ld a,(ix+actor.pos0)
	cp 0b8h
	jp nc,drop_actor
	ld a,(ix+actor.pos1)
	cp 0b8h
	jp nc,drop_actor
	ret
bound_c0:
	ld a,(0cb22h)
	cp 0b8h
	jr c,bound_p1
	ld a,(ix+actor.pos0)
	cp 0b8h
	jp nc,drop_actor
	ret
bound_p1:
	ld a,(ix+actor.pos1)
	cp 0c0h
	jp nc,drop_actor
	ret
; B007h. kind_carry clear returns. Pager 3, screen 6, returns when pos0
; is inside 26h..A9h and pos1 is inside 10h..A7h. Otherwise 07F88h
; returning no carry returns. The kind is cleared. Kind 6 then jumps
; to spawn_mark with C = 0 and HL = pos0, pos1.
actor_hit:
	call kind_carry
	ret nc
	ld a,(pager_index)
	cp 003h
	jr nz,hit_go
	ld a,(screen_id)
	cp 006h
	jr nz,hit_go
	ld a,(pos0)
	sub 026h
	cp 084h
	ret c
	ld a,(pos1)
	sub 010h
	cp 098h
	ret c
hit_go:
	call actor_pos
	call 07f88h
	ret nc
	ld b,(ix+actor.kind)
	call clear_actor
	ld a,b
	cp 006h
	ret nz
	ld l,(ix+actor.pos0)
	ld h,(ix+actor.pos1)
	ld c,000h
	jp spawn_mark
; B045h. Kind other than 6 returns pos0 in L and pos1 in H. Kind 6 adds
; the cell1 pair and clamps each axis below C0h, or to B8h.
actor_pos:
	ld a,(ix+actor.kind)
	cp 006h
	jr z,pos_off
	ld l,(ix+actor.pos0)
	ld h,(ix+actor.pos1)
	ret
pos_off:
	ld hl,actor_off
	ld a,(ix+actor.cell1)
	dec a
	add a,a
	call add_hl_a
	ld a,(ix+actor.pos0)
	add a,(hl)
	cp 0c0h
	jr c,pos_0
	ld a,0b8h
pos_0:
	ld b,a
	inc hl
	ld a,(ix+actor.pos1)
	add a,(hl)
	cp 0c0h
	jr c,pos_1
	ld a,0b8h
pos_1:
	ld h,a
	ld l,b
	ret
; Added to pos0, pos1 for kind 6, indexed by cell1 - 1.
actor_off:
	defb 000h, 004h
	defb 010h, 004h
	defb 004h, 000h
	defb 004h, 010h
; B07Fh. Carry clear for kind 8, 3, 7, or 5. Any other kind returns carry.
kind_carry:
	ld a,(ix+actor.kind)
	cp 008h
	jr z,kind_nc
	cp 003h
	jr z,kind_nc
	cp 007h
	jr z,kind_nc
	cp 005h
	jr z,kind_nc
	scf
	ret
kind_nc:
	or a
	ret
; B096h. Kind 8 calls 06A6Bh and clears D44Fh. Then clear the kind.
drop_actor:
	ld a,(ix+actor.kind)
	cp 008h
	jr nz,clear_actor
	call 06a6bh
	xor a
	ld (0d44fh),a
; B0A4h. Clear actor.kind and CB52h.
clear_actor:
	xor a
	ld (ix+actor.kind),a
	ld hl,0cb52h
	ld (hl),a
	ret
; B0ADh. Copy 15h bytes to D7D0h.
load_d7d0:
	ld de,0d7d0h
	ld hl,d7d0_src
	ld bc,00015h
	ldir
	ret
d7d0_src:
	defb 021h, 048h, 0e6h, 048h, 000h, 003h
	defb 011h, 001h, 000h, 041h, 000h, 01ch
	defb 0dfh, 0ffh, 0feh, 0fbh, 06ah, 041h
	defb 0c1h, 082h, 004h
; B0CEh. Set bit A in the array at D8D8h.
set_d8d8:
	ld hl,0d8d8h
	jr set_bit
; B0D3h. Set bit A in the array at D7F0h.
set_d7f0:
	ld hl,0d7f0h
set_bit:
	call bit_mask
	or (hl)
	ld (hl),a
	ret
; B0DCh. Set bit A in the array at D7D0h.
set_d7d0:
	ld hl,0d7d0h
	jr set_bit
; B0E1h. A is a bit index into the array at HL. Return that byte in HL and
; its mask in A. Bit 0 of a byte is 80h.
bit_mask:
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
bit_rot:
	rrca
	djnz bit_rot
	ret
; B0F6h. Test bit A in the array at D7D0h. A is the masked byte.
test_d7d0:
	ld hl,0d7d0h
test_and:
	call bit_mask
	and (hl)
	ret
; B0FEh. Test bit A in the array at D7F0h.
test_d7f0:
	ld hl,0d7f0h
	jr test_and
; B103h. Test bit A in the array at D8D8h.
test_d8d8:
	ld hl,0d8d8h
	jr test_and
; B108h. CA97h 0 clears D7BBh. Call 06361h. CA9Ch 0 returns.
; Otherwise jump to start_e1 with A = 0.
arm_ca9c:
	ld a,(0ca97h)
	or a
	jr nz,ca9c_call
	ld hl,0d7bbh
	ld (hl),000h
ca9c_call:
	call 06361h
	ld a,(0ca9ch)
	or a
	ret z
	xor a
	jp start_e1
; B11Fh. A is stored at E1E9h. E1E8h becomes 1, E1EAh becomes 0, and
; E1EBh becomes 0Eh. Both pages of the D0h rectangle are cleared first.
start_e1:
	push af
	call clear_both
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
; B133h. E1E8h 0 returns. E1E9h 0 counts E1EA. CA97h 0 and func_edge bit 3
; set stores 1 at D7BBh and clears E1E8h. E1E9h set counts E1EA the other way.
tick_e1:
	ld hl,0e1e8h
	ld a,(hl)
	or a
	ret z
	inc hl
	ld a,(hl)
	or a
	jr nz,e1_on
	call e1_count
	ld a,(0ca97h)
	or a
	ret nz
	ld a,(func_edge)
	and 008h
	ret z
	ld hl,0d7bbh
	ld (hl),001h
	jr e1_stop
; B152h. HL is E1E9h. E1EBh 0 clears both pages. Otherwise count the next
; byte down. The low 2 bits, bit 3 after a shift, or bit 1 also clear the
; pages. Bit 0 of that shift returns. Otherwise decrement E1EBh.
e1_count:
	ld a,(0e1ebh)
	or a
	jr z,clear_both
	inc l
	dec (hl)
	ld a,(hl)
	and 003h
	jr nz,clear_both
	ld a,(hl)
	rra
	bit 3,a
	jr z,clear_both
	bit 1,a
	jr nz,clear_both
	push af
	call 07030h
	pop af
	and 001h
	ret nz
	ld hl,0e1ebh
	dec (hl)
	jp 06a64h
e1_on:
	ld a,(0e1ebh)
	or a
	jr z,clear_both
	inc l
	dec (hl)
	ld a,(hl)
	rra
	and 007h
	cp 004h
	jr nc,clear_both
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
e1_stop:
	call clear_both
	ld hl,0e1e8h
	ld (hl),000h
	ret
; B1A3h. Clear the 20h by 14h rectangle at (D0h, 0) on both pages.
clear_both:
	ld a,(vram_page)
	ld d,a
	call clear_d0
	ld a,(vram_page)
	xor 001h
	ld d,a
; B1B0h. D is the page. Color 0. Width 20h, height 14h, at X D0h, Y 0.
clear_d0:
	ld hl,0d000h
	ld bc,02014h
	xor a
	jp hmmv
; B1BAh. DE is cell0. HL is a position and C selects the slot count.
; Pager 0Ch with screen at least 4, and pager 0Fh on screen 0 inside the
; H/L box, skip the cell test. Matching cell0 and cell1 call 07F71h and
; return on carry. Otherwise find an empty mark.
spawn_mark:
	ld de,(cell0)
	ld a,(pager_index)
	cp 00ch
	jr z,mark_0c
	cp 00fh
	jr nz,mark_same
	ld a,(screen_id)
	or a
	jr nz,mark_same
	ld a,h
	cp 048h
	jr c,mark_same
	cp 0a0h
	jr nc,mark_same
	ld a,l
	cp 060h
	jr nc,mark_same
	jr mark_new
mark_same:
	ld a,(cell0)
	cp e
	jr nz,mark_new
	ld a,(cell1)
	cp d
	jr nz,mark_new
	push bc
	push hl
	push de
	call 07f71h
	pop de
	pop hl
	pop bc
	ret c
mark_new:
	push ix
	call find_mark
	pop ix
	ret
mark_0c:
	ld a,(screen_id)
	cp 004h
	jr c,mark_same
	jr mark_new
; B206h. C 0 searches one mark. Any other C searches eight. The first
; empty flags byte is filled, tested, and phase_lt2 runs.
find_mark:
	ld ix,0df80h
	ld a,c
	ld b,001h
	or a
	jr z,mark_lp
	ld b,008h
mark_lp:
	ld a,(ix+mark.flags)
	or a
	jr z,mark_use
	push de
	ld de,00008h
	add ix,de
	pop de
	djnz mark_lp
	ret
mark_use:
	call fill_mark
	call mark_near
	push ix
	call phase_lt2
	pop ix
	ret
; B230h. An exact cell match jumps to 06A44h. A difference under 2 on
; both axes jumps to 06A48h.
mark_near:
	ld a,(cell0)
	sub (ix+mark.cell0)
	jr z,near_same
	jr nc,near_abs
	neg
near_abs:
	cp 002h
	ret nc
	ld a,(cell1)
	sub (ix+mark.cell1)
	jr z,near_one
near_same:
	ld a,(cell1)
	sub (ix+mark.cell1)
	jp z,06a44h
near_one:
	jr nc,near_abs2
	neg
near_abs2:
	cp 002h
	ret nc
	jp 06a48h
; B25Ah. Store the mark. Differing cells return. field_07 low nibble 0
; returns. Otherwise copy the rectangle onto the other page.
fill_mark:
	call init_mark
	call mark_cell
	ret nz
	ld a,(ix+mark.field_07)
	and 00fh
	ret z
	call blit_mark
	jp mark_lmmm
; B26Dh. flags becomes 1, step becomes 0, and delay becomes 3.
; L and H are the origin. C is field_07. E and D are the cells.
init_mark:
	ld (ix+mark.flags),001h
	ld (ix+mark.step),000h
	ld (ix+mark.origin_lo),l
	ld (ix+mark.origin_hi),h
	ld (ix+mark.delay),003h
	ld (ix+mark.field_07),c
	ld (ix+mark.cell0),e
	ld (ix+mark.cell1),d
	ret
; B289h. Copy the 10h square from this page onto the other page.
blit_mark:
	call mark_rect
	jp hmmm_to_other
; B28Fh. B - 1. Bit 2 selects source Y 90h or A0h. The low 2 bits, shifted
; up 4 and added to C0h, are source X. HL is the origin. Size is 10h by 10h.
mark_rect:
	dec b
	ld a,b
	and 004h
	ld a,b
	ld e,090h
	jr z,rect_90
	ld e,0a0h
rect_90:
	ld a,b
	and 003h
	rlca
	rlca
	rlca
	rlca
	add a,0c0h
	ld d,a
	ld l,(ix+mark.origin_lo)
	ld h,(ix+mark.origin_hi)
	ld bc,01010h
	ret
; B2AEh. Z when cell0 and cell1 match the mark.
mark_cell:
	ld a,(cell0)
	cp (ix+mark.cell0)
	ret nz
	ld a,(cell1)
	cp (ix+mark.cell1)
	ret
; B2BCh. Eight marks. flags with bit 7 ignored, nonzero, calls step_one.
step_marks:
	ld ix,0df80h
	ld b,008h
step_lp:
	ld a,(ix+mark.flags)
	and 07fh
	jr z,step_next
	push bc
	call step_one
	pop bc
step_next:
	ld de,00008h
	add ix,de
	djnz step_lp
	ret
; B2D6h. A set edge_id clears flags. delay counts down and reloads 3.
; step advances until 3, which clears flags. field_07 low nibble 0 skips
; the copy. Matching cells restore the rectangle or jump to mark_lmmm.
step_one:
	ld a,(edge_id)
	or a
	jr z,step_delay
	ld (ix+mark.flags),000h
	ret
step_delay:
	dec (ix+mark.delay)
	jr nz,step_hold
	ld (ix+mark.delay),003h
	ld a,(ix+mark.step)
	inc a
	cp 003h
	jr nc,step_end
	ld (ix+mark.step),a
	ld a,(ix+mark.field_07)
	and 00fh
	ret z
	call mark_cell
	ret nz
	push bc
	call mark_back
	pop bc
	jp mark_lmmm
step_hold:
	ld a,(ix+mark.field_07)
	and 00fh
	ret z
	call mark_cell
	ret nz
	jp mark_lmmm
step_end:
	ld (ix+mark.flags),000h
	call mark_cell
	ret nz
	ld a,(ix+mark.field_07)
	and 00fh
	ret z
; B322h. Copy the 10h square from the other page back onto this page.
mark_back:
	call mark_rect
	ex de,hl
	jp hmmm_from_other
; B329h. Eight marks. HL starts at DC20h and DE at DA80h. A mark whose
; flags byte is nonzero, ignoring bit 7, whose field_07 low nibble is 0,
; and whose cells match, is painted. DE advances. HL stays.
sat_marks:
	ld ix,0df80h
	ld hl,0dc20h
	ld de,0da80h
	ld b,008h
sat_lp:
	ld a,(ix+mark.flags)
	and 07fh
	jr z,sat_next
	ld a,(ix+mark.field_07)
	and 00fh
	jr nz,sat_next
	call mark_cell
	jr nz,sat_next
	push bc
	call sat_paint
	pop bc
sat_next:
	push de
	ld de,00008h
	add ix,de
	pop de
	djnz sat_lp
	ret
; B357h. Place the origin, then fill two 16-byte color runs.
sat_paint:
	call sat_origin
	jr sat_fill
; B35Ch. C is step * 8 + 28h. DE is the mark origin. Call 05D41h and 05D3Dh.
sat_origin:
	push de
	call step_base
	ld e,(ix+mark.origin_lo)
	ld d,(ix+mark.origin_hi)
	call 05d41h
	call 05d3dh
	pop de
	ret
; B36Eh. C becomes step * 8 + 28h.
step_base:
	ld a,(ix+mark.step)
	rlca
	rlca
	rlca
	add a,028h
	ld c,a
	ret
; B378h. Write 16 bytes of B, skip one, and write 16 bytes of C at DE.
sat_fill:
	push hl
	call sat_pair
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
; B392h. step selects a color pair: (07h, 4Bh), (0Ah, 4Bh), (03h, 4Ch).
sat_pair:
	ld a,(ix+mark.step)
	add a,a
	ld hl,sat_colors
	call add_hl_a
	ld b,(hl)
	inc hl
	ld c,(hl)
	ret
sat_colors:
	defb 007h, 04bh
	defb 00ah, 04bh
	defb 003h, 04ch
; B3A6h. lmmm a 10h square. Source Y is B0h. Source X is step * 16 + 68h.
; DE is the origin. A is vram_page shifted up 4, with C8h set.
mark_lmmm:
	ld e,(ix+mark.origin_lo)
	ld d,(ix+mark.origin_hi)
	ld a,(ix+mark.step)
	rlca
	rlca
	rlca
	rlca
	add a,068h
	ld h,a
	ld l,0b0h
	ld bc,01010h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp lmmm
; B3C7h. Push the position log. CAA0h 4 stores 3 at DFD8h.
; Otherwise store 3 at E240h, and also at E248h when CAA0h is at least 2.
arm_trail:
	call push_log
	ld a,(0caa0h)
	cp 004h
	jr z,trail_d8
	ld a,003h
	ld (0e240h),a
	ld a,(0caa0h)
	cp 002h
	ret c
	ld a,003h
	ld (0e248h),a
	ret
trail_d8:
	ld a,003h
	ld (0dfd8h),a
	ret
; B3E8h. Store pos0, pos1, and dir at E080h, then shift 2Dh bytes three
; bytes forward.
push_log:
	ld hl,0e080h
	ld a,(pos0)
	ld (hl),a
	inc l
	ld a,(pos1)
	ld (hl),a
	inc l
	ld a,(dir)
	ld (hl),a
	ld e,l
	ld d,h
	dec l
	dec l
	inc e
	ld bc,0002dh
	ldir
	ret
; B404h. CAA0h 3 jumps to trail_dir. Otherwise step the E240h record, the
; E248h record, and the DFD8h record. DFD8h uses DE = 00C0h and BC = E0A4h.
trail_run:
	ld a,(0caa0h)
	cp 003h
	jp z,trail_dir
	call trail_240
	call trail_248
	ld hl,0dfd8h
	ld de,000c0h
	jr trail_bc
; B41Ah. Step the record at E248h. DE is 0080h and BC is E0A4h.
trail_248:
	ld hl,0e248h
	ld de,00080h
trail_bc:
	ld bc,0e0a4h
	jr trail_dec
; B425h. Step the record at E240h. DE is 0100h and BC is E08Ch.
trail_240:
	ld hl,0e240h
	ld de,00100h
	ld bc,0e08ch
; B42Eh. The record byte, minus 1, selects the step. 1 clears the byte at
; HL + 7. 2 moves. 3 copies three bytes from BC and stores bit 0 of CB14h.
trail_dec:
	ld a,(hl)
	dec a
	jr z,trail_clr
	dec a
	jr z,trail_move
	dec a
	jr z,trail_copy
	ret
trail_clr:
	ld a,007h
	call add_hl_a
	xor a
	ld (hl),a
	ret
trail_copy:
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
; B457h. Read two words and a count from the record, combine them with DE,
; and store the sum. A count below 3 stores it at HL + 2. Otherwise at HL + 4.
; Then flip the byte at HL + 7 when tick is a multiple of 8.
trail_move:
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
	call trail_sum
	pop hl
	cp 003h
	ld a,002h
	jr c,trail_st
	ld a,004h
trail_st:
	push hl
	call add_hl_a
	ld (hl),e
	inc l
	ld (hl),d
	pop hl
	ld a,007h
	call add_hl_a
; B480h. When the low 3 bits of tick are 0, flip bit 0 of (HL).
trail_flip:
	ld a,(tick)
	and 007h
	ret nz
	ld a,(hl)
	xor 001h
	ld (hl),a
	ret
; B48Bh. Flip bit 0 of E247h on the same tick test.
flip_247:
	ld hl,0e247h
	jr trail_flip
; B490h. Flip bit 0 of E24Fh on the same tick test.
flip_24f:
	ld hl,0e24fh
	jr trail_flip
; B495h. A selects the sum. 2 adds DE to BC. 3 calls 04442h first.
; 4 adds DE to HL. Any other A calls 04442h and then adds DE to BC.
; The sum returns in DE.
trail_sum:
	push af
	dec a
	dec a
	jr z,sum_bc
	dec a
	jr z,sum_442
	dec a
	jr z,sum_add
	call 04442h
sum_bc:
	ld l,c
	ld h,b
	jr sum_add
sum_442:
	call 04442h
sum_add:
	add hl,de
	ld d,h
	ld e,l
	pop af
	ret
; B4AFh. moved set returns. dir of 3 or 4 returns. Store dir at E24Eh
; and E246h, then move the E248h record with DE = 0080h and the E240h
; record with DE = 00C0h.
trail_dir:
	ld a,(moved)
	or a
	ret nz
	ld a,(dir)
	cp 003h
	ret nc
	ld (0e24eh),a
	ld (0e246h),a
	ld hl,0e248h
	ld de,00080h
	call trail_move
	ld hl,0e240h
	ld de,000c0h
	jr trail_move
; B4D1h. CAA0h 0 returns. 3 counts it down. Either way call arm_trail.
tick_caa0:
	ld hl,0caa0h
	ld a,(hl)
	or a
	ret z
	cp 003h
	jp nz,arm_trail
	dec (hl)
	jp arm_trail
; B4E0h. Draw the E240h record, then the E248h record.
show_240:
	call show_row
	jp show_248
; B4E6h. E240h 0 returns. Place the row from E243h. E241h set copies patterns.
show_row:
	ld a,(0e240h)
	or a
	ret z
	call sat_row
	ld a,(0e241h)
	or a
	call nz,sat_pat
	ret
; B4F6h. A is the count at E241h. DE is DC70h, HL is E243h, and C is 88h.
sat_row:
	ld a,(0e241h)
	ld de,0dc70h
	ld hl,0e243h
	ld c,088h
; B501h. A 0, or the byte at HL at least C0h, fills 16 bytes at DE with E0h.
; Otherwise Y is that byte minus 20h, X is the byte two ahead minus 8, and
; the next byte is a count added to C as 18h each. Two calls of 05D41h and
; 05D3Dh follow, stepping Y by 10h. Bit 0 of the byte after the count adds
; 4 or 0Ch to C.
sat_slot:
	or a
	jr z,sat_blank
	ld a,(hl)
	cp 0c0h
	jr nc,sat_blank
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
sat_add:
	add a,018h
	djnz sat_add
	ld c,a
	pop hl
	ld b,002h
sat_two:
	call 05d41h
	call 05d3dh
	ld a,e
	add a,010h
	ld e,a
	ld a,(0d8e5h)
	rra
	ld a,004h
	jr nc,sat_4
	ld a,00ch
sat_4:
	add a,c
	ld c,a
	djnz sat_two
	ret
; B53Ch. E040h 5 uses lbb64h. Otherwise the source is lbb46h + 1.
; Copy to DBC0h, then copy lbb5fh to DBE0h.
sat_pat:
	ld de,lbb46h+1
	ld a,(0e040h)
	cp 005h
	jr nz,pat_src
	ld de,lbb64h
pat_src:
	ld hl,0dbc0h
	call 06fd5h
	ld hl,0dbe0h
	ld de,lbb5fh
	jp 06fd5h
; B558h. Fill 16 bytes at DE with E0h.
sat_blank:
	ld h,d
	ld l,e
	inc de
	ld (hl),0e0h
	ld bc,0000fh
	ldir
	ret
; B563h. E248h 0 returns. Place the row from E24Bh. E249h set copies patterns.
show_248:
	ld a,(0e248h)
	or a
	ret z
	call row_248
	ld a,(0e249h)
	or a
	call nz,pat_248
	ret
; B573h. Same row as sat_slot, from E249h and E24Bh, at DC60h, with C = 28h.
row_248:
	ld a,(0e249h)
	ld de,0dc60h
	ld hl,0e24bh
	ld c,028h
	jp sat_slot
; B581h. Copy 0BB1Ah to DB80h and 0BB2Ch to DBA0h.
pat_248:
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
	jp ymmm
sub_b5b5h:
	ld a,(0dfd8h)
	or a
	ret z
	ld de,0dc58h
	ld a,(0dfd9h)
	or a
	jr z,sat_blank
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
	jp nc,sat_blank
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
	ld a,(pos0)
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
	ld a,(vram_page)
	jp hmmm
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
	ld a,(vram_page)
	rlca
	rlca
	jp hmmm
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
	jp hmmm_from_other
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
	call add_hl_a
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
	call add_hl_a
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
	ld a,(seq_id)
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
	call hmmv
	pop hl
	pop bc
	ld a,(0ca2ch)
	or a
	ret nz
	xor a
	ld d,001h
	jp hmmv
	ld a,(tick)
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
	jp hmmm_from_other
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
	ld a,(vram_page)
	ld d,a
	xor a
	ld bc,02001h
	jp hmmv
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
	ld a,(active_id)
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
	ld a,(tick)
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
	ld a,(tile_kind)
	or a
	jr nz,lba64h
	xor a
	ld (0cae2h),a
lba64h:
	ld a,(gfx_id)
	cp 02eh
	jr nz,lba76h
	ld a,(phase)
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
	ld a,(pager_index)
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
	ld a,(gfx_id)
	cp 031h
	jr nz,lbaa3h
	ld a,(phase)
	or a
	ret nz
lbaa3h:
	ld a,(active_id)
	cp 004h
	ld a,020h
	jr nz,lbaaeh
	ld a,040h
lbaaeh:
	ld (0ca55h),a
	ld a,040h
	ld (0cae5h),a
	call clear_both
	ld a,(tile_kind)
	or a
	ret nz
	jp clear_80c0
sub_bac1h:
	ld a,(hl)
	and 00fh
	ret z
	ld a,(phase)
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
	ld a,(screen_id)
	cp (hl)
	ret
lbad8h:
	ld a,(gfx_id)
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
	call start_e1
	xor a
	ld (0dff1h),a
	ld (0dff3h),a
	call sub_bc07h
	call sub_7059h
	ld a,(active_id)
	cp 004h
	ld a,040h
	jr z,lbb46h
	ld a,020h
lbb46h:
	call rect_87
	jp meter_54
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
	ld a,(phase)
lbb64h:
	or a
	jr nz,lbb76h
	ld (0cae2h),a
	call clear_80c0
	call 08475h
	call sub_bbffh
	jp clear_both
lbb76h:
	ld a,(bar_level)
	or a
	jr z,lbb87h
	call 0bc29h
lbb7fh:
	ld a,(edge_id)
	or a
	jr nz,sub_bbffh
	jr lbbc7h
lbb87h:
	xor a
	ld (0dff0h),a
	call 08475h
	jp arm_14
lbb91h:
	ld hl,0e258h
	ld a,(hl)
	or a
	jr z,lbba2h
	ld (hl),000h
lbb9ah:
	call clear_80c0
	call clear_both
	jr sub_bbffh
lbba2h:
	ld a,(phase)
	cp 002h
	ret c
	ld a,(gfx_id)
	or a
	jr nz,lbbb4h
	ld hl,lbafdh
	jp lba79h
lbbb4h:
	ld a,(gfx_id)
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
	ld a,(busy)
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
	jp meter_54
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
	jp draw_bar
sub_bbf1h:
	ld hl,bar_level
	call sub_bbe3h
	ld a,(bar_level)
	or a
	ret nz
	jp call_bfbc
sub_bbffh:
	xor a
	ld (0dff0h),a
	ld (0e1e8h),a
	ret
sub_bc07h:
	ld b,000h
	ld a,(handler_index)
	cp 002h
	jr nz,lbc12h
	ld b,002h
lbc12h:
	ld a,(active_id)
	cp 004h
	jr nz,lbc1ah
	inc b
lbc1ah:
	ld a,b
	ld hl,lbc25h
	call lookup_byte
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
	ld a,(active_id)
	cp 002h
	ret z
	ld a,(edge_id)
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
	call call_b5af
	call c,sub_bcdfh
lbc72h:
	exx
	ld de,00004h
	add ix,de
	exx
	djnz lbc60h
	ret
sub_bc7ch:
	ld a,(pager_index)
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
; Bit 0 of coord_l clear calls call_b6cc. Set calls call_b5cc.
sub_bcb0h:
	ld a,(ix+pin.coord_l)
	rra
	jp nc,call_b6cc
	jp call_b5cc
; kind 0 is empty. Bit 0 of coord_h returns when CB31h is set.
; The even bytes, plus 10h and 8, become L and H.
sub_bcbah:
	ld a,(ix+pin.kind)
	and a
	ret z
	ld a,(ix+pin.coord_h)
	rra
	jr nc,lbccah
	ld a,(0cb31h)
	and a
	ret nz
lbccah:
	ld a,(ix+pin.coord_l)
	and 0feh
	add a,010h
	ld l,a
	ld a,(ix+pin.coord_h)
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
	rla                     ; bit 7 set skips sub_bd7ah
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
; Byte 3: bit 6 selects the call, and the low 6 bits are the compare.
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
	call set_d8d8
	pop hl
	jr lbd20h
lbd15h:
	and 03fh
	cp 009h
	jr z,lbd20h
	push hl
	call set_d7f0
	pop hl
lbd20h:
	ld a,(hl)
	ld (hl),000h
	call sub_bd86h
	push af
	call call_a65e
	pop af
	sub 01ch
	cp 006h
	ret nc
	call dispatch_a

jt_bd33_start:
	defw call_a1c1
	defw call_bbfb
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
	jp fill_byte
lbd6ch:
	ld a,(active_id)
	cp b
	ret c
	cp c
	ret nc
	ld a,e
	ld (active_id),a
	jp call_ba03_0a
sub_bd7ah:
	push hl
	call sub_bf55h
	pop hl
	jp pin_box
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
	jp add_hl_a
sub_be0bh:
	call sub_be10h
	jr lbe22h
sub_be10h:
	ld a,(seq_id)
	or a
	ld a,(held_id)
	jr z,lbe1ch
	ld a,(0d704h)
lbe1ch:
	dec a
	ld de,0e088h
	jr lbe39h
lbe22h:
	ld a,(seq_id)
	or a
	ld a,(active_id)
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
	call call_b960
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
; Ids 1 and 2 stay selected. Any other id is cleared, with handler_index
; and op_id, when the D600h count is 0.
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
	ld (held_id),a
	ld (handler_index),a
	ld (op_id),a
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
	ld a,(pos0)
	cp 070h
	ret nc
	ld l,09ch
	ret
sub_bef4h:
	ld de,030e0h
	ld a,(vram_page)
	and 001h
	jp hmmm
sub_beffh:
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	push bc
	call hmmv
	pop de
	pop hl
	ld a,(vram_page)
	ld c,007h
	jp rect
	ld hl,0cac7h
	ld a,(hl)
	cp 002h
	jr nz,lbf24h
	ld a,(input_edge)
	and 03fh
	ret z
	jr lbf31h
lbf24h:
	ld a,(input)
	and 030h
	jr nz,lbf31h
	ld a,(input_edge)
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
	ld a,(vram_page)
	rlca
	rlca
	and 00ch
	jp hmmm
lbf4ah:
	ld (hl),000h
	call sub_bee5h
	call sub_beffh
	jp 0634ch
sub_bf55h:
	ld a,(active_id)
	cp 003h
	jr z,lbf86h
	ld a,(pager_index)
	cp 003h
	jr nz,lbf88h
	ld a,(gfx_id)
	or a
	jr nz,lbf7fh
	ld hl,0cac9h
	ld a,(screen_id)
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
	ld a,(pager_index)
	cp 004h
	jr nz,lbf86h
	ld a,(gfx_id)
	or a
	ret nz
	ld hl,0cacch
	ld a,(screen_id)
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
	call sub_6de9h
	ld hl,04c58h
	ld de,0c000h
	ld bc,02810h
	push hl
	call hmmm_to_other
	pop de
	ld hl,lbfd8h
	ld bc,00205h
	call grid_lmmm3_page_40
	jp l722ch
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
	call hmmm_from_other
	pop hl
	ld e,l
	ld d,h
	ld bc,04010h
	jp hmmm_to_other
