; Banks 4 and 5 at 8000h / A000h. page_pair_04 maps this window.

; --- bank 4 @ 8000h ---
	ld a,(phase)
	dec a
	jr nz,l800dh
	ld a,(0d42bh)
	and a
	call z,sub_831bh
l800dh:
	ld ix,0ce00h
	ld b,018h
l8013h:
	push bc
	ld a,(ix+actor.kind)
	ld b,a
	and a
	jr z,l8041h
	call sub_8061h
	dec b
	jr z,l8037h
	dec b
	jr z,l8041h
	ld a,(ix+actor.kind)
	cp 010h
	jr nc,l8030h
	call sub_804ah
	jr c,l8041h
l8030h:
	call sub_80c8h
	ld b,a
	call sub_83cfh
l8037h:
	call sub_810eh
	ld a,(ix+actor.move)
	and a
	call nz,sub_8085h
l8041h:
	ld de,00040h
	add ix,de
	pop bc
	djnz l8013h
	ret
sub_804ah:
	ld hl,0d443h
	ld a,(hl)
	ld c,a
	and a
	ret z
	call sub_8100h
	jr nz,l805fh
	dec c
	jr nz,l805dh
	inc (hl)
	call sub_9d12h
l805dh:
	scf
	ret
l805fh:
	or a
	ret
sub_8061h:
	call sub_806fh
	ld b,000h
	ret nc
	inc b
	ld a,(phase)
	and a
	ret z
	inc b
	ret
sub_806fh:
	push hl
	push de
	push bc
	call sub_80bbh
	pop bc
	pop de
	pop hl
	ret
sub_8079h:
	ld a,(pos0)
	ld l,a
	ld a,(pos1)
	ld h,a
	ret
	ld a,(ix+actor.move)
sub_8085h:
	push bc
	call sub_80aeh
	pop bc
	ret
	call sub_809eh
sub_808eh:
	ld d,(ix+actor.dpos1)
	ld e,(ix+actor.dpos1_frac)
	call 04442h
	ld (ix+actor.dpos1),d
	ld (ix+actor.dpos1_frac),e
	ret
sub_809eh:
	ld d,(ix+actor.dpos0)
	ld e,(ix+actor.dpos0_frac)
	call 04442h
	ld (ix+actor.dpos0),d
	ld (ix+actor.dpos0_frac),e
	ret
sub_80aeh:
	ld bc,(0c383h)
	push bc
	call page_a000_0e
	call 0ba36h
	jr l80e0h
sub_80bbh:
	ld bc,(0c383h)
	push bc
	call page_a000_0e
	call 0b9dch
	jr l80e0h
sub_80c8h:
	ld bc,(0c383h)
	push bc
	call page_a000_0e
	call 0b842h
	jr l80e0h
sub_80d5h:
	ld bc,(0c383h)
	push bc
	call page_a000_0e
	call 0b931h
l80e0h:
	pop bc
	push af
	ld a,c
	jp page_a000
sub_80e6h:
	ld bc,(0c383h)
	push bc
	call page_a000_0e
	call 0b88fh
	jr l80e0h
sub_80f3h:
	ld bc,(0c383h)
	push bc
	call page_a000_0e
	call 0ba17h
	jr l80e0h
; Match cell0/cell1 to ix+0Ah/ix+0Bh.
sub_8100h:
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
	ld a,(cell1)
	cp (ix+actor.cell1)
	ret
sub_810eh:
	ld a,(phase)
	ld b,a
	and a
	jr z,l8119h
	call sub_806fh
	ret c
l8119h:
	ld a,(ix+actor.kind)
	ld c,a
	cp 010h
	jr nc,l8137h
	ld a,b
	and a
	jr z,l8137h
	call sub_8100h
	jr z,l8137h
	ld a,c
	cp 00ah
	jr z,l8137h
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.state),a
	ret
l8137h:
	ld a,c
	and 07fh
	ld c,a
	call sub_8148h
	ld a,c
	ld hl,l8159h
	call 0424eh
l8145h:
	jp page_pair_04
sub_8148h:
	cp 003h
	jp z,page_a000_08
	cp 00ah
	jp nc,page_a000_08
	ret
sub_8153h:
	call page_a000_08
	call sub_81c5h
l8159h:
	jr l8145h
	add hl,sp
	sbc a,l
	add hl,sp
	sbc a,l
	jp p,039a1h
	sbc a,l
	add hl,sp
	sbc a,l
	add hl,sp
	sbc a,l
	add hl,sp
	sbc a,l
	add hl,sp
	sbc a,l
	add hl,sp
	sbc a,l
	dec bc
	xor a
	nop
	and b
	sub 0a1h
	nop
	nop
	nop
	nop
	nop
	nop
	dec sp
	xor d
	dec sp
	xor d
	ret nc
	xor b
	call pe,02aafh
	xor h
	ld b,e
	xor l
	ld bc,001a4h
	and h
	push hl
	xor e
	ld ix,0ce00h
	ld b,018h
l8191h:
	push bc
	ld a,(ix+actor.kind)
	ld c,a
	and a
	jr z,l81b6h
	cp 00ah
	jr z,l81b6h
	call sub_8100h
	jr nz,l81b6h
	ld a,c
	cp 015h
	jr nz,l81b3h
	ld a,(ix+actor.state)
	cp 003h
	jr nz,l81b3h
	call sub_9976h
	jr l81b6h
l81b3h:
	call sub_8153h
l81b6h:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz l8191h
	ret
	call sub_8153h
	jp page_a000_0e
sub_81c5h:
	call sub_820ah
	ld a,(ix+actor.kind)
	ld c,a
	ld hl,0b9fbh
	call lookup_word
	ld a,c
	cp 001h
	jr nz,l81e0h
	ld a,(0d437h)
	and a
	jr z,l81e0h
	ld hl,0ba2fh
l81e0h:
	call sub_8273h
	ex de,hl
	ld b,012h
l81e6h:
	ld a,(hl)
	and a
	ret z
	push hl
	push de
	push bc
	ld h,000h
	dec a
	ld l,a
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,0daa0h
	add hl,bc
	ex de,hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ex de,hl
	call unpack
	pop bc
	pop de
	pop hl
	inc hl
	inc de
	inc de
	djnz l81e6h
	ret
sub_820ah:
	call sub_8273h
	ex de,hl
	push hl
	ld bc,00011h
	call fill_byte
	pop de
	call sub_825dh
	ld a,c
	ex af,af'
	ld hl,0d400h
	ld bc,01600h
l8221h:
	ld a,(hl)
	and a
	jr nz,l823dh
	ld a,c
	rra
	jr c,l822dh
	ld a,l
	rra
	jr c,l823dh
l822dh:
	ld (hl),001h
	ld a,b
	sub 016h
	neg
	inc a
	ld (de),a
	inc e
	inc c
	ex af,af'
	cp c
	jr z,l8240h
	ex af,af'
l823dh:
	inc hl
	djnz l8221h
l8240h:
	ld a,(ix+actor.kind)
	cp 00bh
	ret nz
	ld hl,0d400h
	ld b,016h
l824bh:
	ld a,(hl)
	and a
	jr nz,l8259h
	ld (hl),001h
	ld a,b
	sub 016h
	neg
	inc a
	ld (de),a
	ret
l8259h:
	inc hl
	djnz l824bh
	ret
sub_825dh:
	ld a,(ix+actor.kind)
	and 07fh
	ld c,004h
	cp 010h
	ret c
	ld c,001h
	cp 017h
	ret z
	inc c
	cp 014h
	ret nz
	ld c,012h
	ret
sub_8273h:
	push ix
	pop de
	ld a,02eh
	jp add_de_a
	ld a,(pager_index)
	cp 004h
	jr nz,l8289h
	ld a,(screen_id)
	cp 009h
	jr z,l828eh
l8289h:
	ld a,(phase)
	and a
	ret z
l828eh:
	ld ix,0ce00h
	ld b,018h
l8294h:
	push bc
	ld a,(ix+actor.kind)
	ld b,a
	and a
	jr z,l82dfh
	rla
	jr c,l82dfh
	ld a,b
	cp 00bh
	jr z,l82dfh
	ld a,(ix+actor.field_1b)
	cp 002h
	ld c,0afh
	jr nz,l82afh
	ld c,0a7h
l82afh:
	ld a,(ix+actor.pos0)
	sub 010h
	cp c
	jr nc,l82c5h
	ld a,(ix+actor.pos1)
	sub 008h
	cp 0b5h
	jr nc,l82c5h
	call sub_80d5h
	jr nc,l82dfh
l82c5h:
	ld a,(phase)
	and a
	jr z,l82dfh
	ld a,(ix+actor.kind)
	cp 00ah
	jr z,l82dfh
	cp 015h
	jr z,l82dfh
	call sub_82fdh
	call sub_8273h
	call sub_8387h
l82dfh:
	ld bc,00040h
	add ix,bc
	pop bc
	ld a,e
	add a,008h
	ld e,a
	djnz l8294h
	ld a,(phase)
	cp 003h
	ret c
	ld a,(gfx_id)
	and a
	ret nz
	call sub_929ah
	ret c
	jp l924ch
sub_82fdh:
	push ix
	pop hl
	ld de,0d300h
	call DCOMPR
	ret c
	ld a,(phase)
	dec a
	ret nz
	ld a,(0d42bh)
	and a
	jr z,sub_831bh
	ld hl,phase_wait
	ld a,(hl)
	and a
	jr z,sub_831bh
	dec (hl)
	ret nz
sub_831bh:
	call sub_929ah
	ret c
	xor a
	ld (phase),a
	jp l94b2h
	ld a,(ix+actor.kind)
	push af
	call 06a2dh
	call sub_834ch
	call sub_92f4h
	pop af
	cp 003h
	ret nz
	ld hl,0d430h
	ld a,(hl)
	cp 002h
	ret nc
	xor a
	ld (hl),a
	ld (0d431h),a
	ld a,(ix+actor.field_19)
	cp 005h
	ret z
	jp 07a12h
sub_834ch:
	call sub_8273h
	ld a,(ix+actor.kind)
	push af
	call sub_838fh
	pop af
	cp 013h
	jr z,l836ah
	cp 00bh
	ret nz
	ld a,(phase)
	and a
	ret z
	xor a
	ld (0ca67h),a
	jp unpack_intro
l836ah:
	push ix
	pop hl
	ld de,0d200h
	or a
	sbc hl,de
	ld b,006h
l8375h:
	srl h
	rr l
	djnz l8375h
	ld a,l
	and 007h
	ld hl,0d4f8h
	call add_hl_a
	ld (hl),001h
	ret
sub_8387h:
	ld hl,0d426h
	ld a,(hl)
	and a
	jr z,sub_838fh
	dec (hl)
sub_838fh:
	push de
	push bc
	ld a,(ix+actor.kind)
	cp 00ah
	push de
	call z,sub_83b5h
	pop de
	ld (ix+actor.kind),000h
	ld hl,0d416h
	ld a,(hl)
	and a
	jr z,l83a7h
	dec (hl)
l83a7h:
	call sub_80f3h
	pop bc
	pop de
	ld a,(ix+actor.kind)
	cp 003h
	ret nz
	jp 07a12h
sub_83b5h:
	call sub_8100h
	ret nz
	ld (ix+actor.frame),005h
	ld a,(0c383h)
	push af
	call page_a000_08
	ld de,00001h
	call 0aebfh
	pop af
	push af
	jp page_a000
sub_83cfh:
	push bc
	ld a,(0cb80h)
	cp 008h
	call z,sub_8630h
	pop bc
	ld a,(0ca3ch)
	and a
	ret nz
	ld a,b
	inc a
	ret z
	ld a,(ix+actor.kind)
	and 07fh
	cp 015h
	jr z,l83f8h
	cp 010h
	ret nc
	cp 003h
	jr nz,l83feh
	ld a,(ix+actor.field_19)
	and a
	ret nz
	jr l83feh
l83f8h:
	ld a,(ix+actor.state)
	cp 003h
	ret z
l83feh:
	ld a,(edge_id)
	and a
	ret nz
	ld a,(phase)
	cp 002h
	ret nc
	ld a,(near_id)
	cp 00dh
	jr z,l841dh
	and a
	jr z,l8418h
	ld a,(phase)
	dec a
	ret nz
l8418h:
	ld a,(0cb32h)
	and a
	ret nz
l841dh:
	call sub_8100h
	ret nz
	xor a
	ld (0d450h),a
	ld a,(ix+actor.kind)
	and 07fh
	cp 015h
	jp z,l84b2h
	ld a,(ix+actor.state)
	cp 008h
	ret z
	call sub_84a4h
	ret c
	ld a,(phase)
	cp 002h
	jr nc,l8455h
	call sub_96bah
	jr c,l8455h
	ld a,(active_id)
	cp 00ah
	jr z,l845bh
	cp 00bh
	jr nz,l8455h
l8450h:
	ld a,(moved)
	and a
	ret nz
l8455h:
	call sub_9ce6h
	jp l9949h
l845bh:
	ld a,(ix+actor.kind)
	cp 00ah
	jr nc,l8450h
	ld a,(ix+actor.state)
	sub 025h
	cp 002h
	jr c,l8450h
	ld a,(pos0)
	sub (ix+actor.pos0)
	jr nc,l8475h
	neg
l8475h:
	cp 030h
	jr nc,l8450h
	ld a,(pos1)
	sub (ix+actor.pos1)
	jr nc,l8483h
	neg
l8483h:
	cp 030h
	jr nc,l8450h
	ld hl,0d42eh
	ld a,(hl)
	and a
	ret nz
	ld (hl),001h
	ld a,(ix+actor.move)
	ld (ix+actor.kept_move),a
	ld (ix+actor.move),000h
	ld a,(ix+actor.state)
	ld (ix+actor.kept_state),a
	ld (ix+actor.state),025h
	ret
sub_84a4h:
	xor a
	ld (0d450h),a
	push bc
	call sub_84f5h
	pop bc
	jp z,l8518h
	scf
	ret
l84b2h:
	ld a,(ix+actor.state)
	cp 003h
	ret nc
	ld a,b
	ld hl,l84edh
	call lookup_word
	ld a,l
	exx
	ld d,a
	ld e,000h
	ld a,(ix+actor.pos0)
	sub 008h
	ld h,a
	ld l,(ix+actor.pos0_frac)
	exx
	ld d,h
	ld e,000h
	ld h,(ix+actor.pos1)
	ld l,(ix+actor.pos1_frac)
	call sub_8571h
	ret c
	ld a,(active_id)
	sub 00ah
	cp 002h
	jp nc,l9949h
	ld a,(moved)
	and a
	ret nz
	jp l9949h
l84edh:
	ret m
	nop
	ex af,af'
	nop
	nop
	ret m
	nop
	ex af,af'
sub_84f5h:
	push bc
	call sub_84fch
	pop bc
	cp b
	ret
sub_84fch:
	call sub_8079h
sub_84ffh:
	ld d,(ix+actor.pos1)
	ld e,(ix+actor.pos0)
	call 079d1h
sub_8508h:
	ld a,(0ca5dh)
	add a,010h
	ld c,000h
l850fh:
	sub 020h
	jr c,l8516h
	inc c
	jr l850fh
l8516h:
	ld a,c
	ret
l8518h:
	call sub_8079h
	ex de,hl
sub_851ch:
	ld b,000h
	ld a,e
	sub (ix+actor.pos0)
	jr nc,l8528h
	neg
	set 0,b
l8528h:
	ld h,a
	ld l,000h
	ld a,d
	sub (ix+actor.pos1)
	jr nc,l8535h
	neg
	set 1,b
l8535h:
	ld d,a
	ld e,000h
	call DCOMPR
	ld c,000h
	jr nc,l8542h
	ld c,001h
	ex de,hl
l8542h:
	srl h
	rr l
	srl d
	rr e
	ld a,h
	cp 008h
	jr nc,l8542h
	ld a,c
	and a
	jr z,l8554h
	ex de,hl
l8554h:
	rr b
	call c,0443ah
	rr b
	call c,04442h
	push hl
	exx
	pop de
	ld a,(ix+actor.pos0)
	sub 010h
	ld h,a
	ld l,(ix+actor.pos0_frac)
	exx
	ld h,(ix+actor.pos1)
	ld l,(ix+actor.pos1_frac)
sub_8571h:
	xor a
	ld (0d8bdh),a
l8575h:
	ld c,000h
	add hl,de
	ld a,h
	cp 0c0h
	ccf
	ret c
	exx
	ld c,000h
	add hl,de
	ld a,h
	cp 0c0h
	ccf
	ret c
	exx
	push hl
	ld l,a
	ld (0d8bbh),hl
	exx
	ld a,d
	exx
	rla
	ld b,003h
	ld a,(0ca5dh)
	sub 008h
	and 01fh
	cp 010h
	jr nc,l859fh
	ld b,001h
l859fh:
	call sub_85dfh
	pop hl
	ret c
	push hl
	ld hl,(0d8bbh)
	call sub_85b4h
	ld hl,0d8bdh
	inc (hl)
	pop hl
	jr nc,l8575h
	or a
	ret
sub_85b4h:
	ld a,(0d450h)
	and a
	jr nz,l85ceh
	ld a,(pos0)
	sub 004h
	sub l
	cp 018h
	ret nc
	ld a,(pos1)
	sub 006h
	sub h
	neg
	cp 00ch
	ret
l85ceh:
	ld a,(0cb83h)
	sub l
	call sub_85dah
	ret nc
	ld a,(0cb85h)
	sub h
sub_85dah:
	add a,008h
	cp 010h
	ret
sub_85dfh:
	ld a,(0d840h)
	cp 00ah
	jr z,l85f9h
	ld a,(ix+actor.kind)
	and 07fh
	cp 015h
	jr z,l85f3h
	cp 00ah
	jr nz,l85f9h
l85f3h:
	push bc
	call sub_860fh
	pop bc
	ret nc
l85f9h:
	push bc
	call sub_8607h
	pop bc
	ret nc
	ld a,l
	add a,008h
	ld l,a
	djnz l85f9h
	scf
	ret
sub_8607h:
	ld a,l
	cp 0c0h
	ccf
	ret c
	jp 07f37h
sub_860fh:
	ld a,(ix+actor.kind)
	and 07fh
	cp 00ah
	ld b,003h
	jr z,l8624h
	ld a,(ix+actor.frame)
	ld b,001h
	dec a
	jr nz,l8624h
	ld b,005h
l8624h:
	ld a,(ix+actor.field_11)
	rla
	ccf
	ret nc
	ld a,(0d8bdh)
	cp b
	ccf
	ret
sub_8630h:
	ld a,(0d44fh)
	and a
	ret nz
	ld a,(phase)
	cp 002h
	ret nc
	ld a,(ix+actor.kind)
	and 07fh
	cp 010h
	ret nc
	call sub_8100h
	ret nz
	push bc
	ld a,(0cb83h)
	ld l,a
	ld a,(0cb85h)
	ld h,a
	push hl
	call sub_84ffh
	pop de
	pop bc
	cp b
	ret nz
	ld a,d
	add a,008h
	ld d,a
	ld a,e
	add a,008h
	ld e,a
	ld a,001h
	ld (0d450h),a
	call sub_851ch
	ret c
	ld a,001h
	ld (0d44fh),a
	jp l9cfeh
	ld hl,0ca26h
	ld a,(hl)
	and a
	ret nz
	xor a
	ld (0ca18h),a
	inc a
	ld (0ca26h),a
	ld hl,00000h
	ld (stub_ptr),hl
	ld a,(ix+actor.kind)
	ld hl,08698h
	call lookup_byte
	call dispatch_a          ; word table follows

jt_8691_start:
	defw 06b69h
	defw 06b6dh
	defw 06b71h
	defw 06c0bh
jt_8691_end:
	ld bc,00301h
	nop
	ld (bc),a
	inc bc
	nop
	inc bc
	inc bc
	nop
	inc bc
	ld hl,0ca26h
	ld a,(hl)
	and a
	ret z
	ld (hl),000h
	call 07a12h
	ld a,(ix+actor.kind)
	cp 001h
	jp z,page_a000_0f
	cp 002h
	jp z,page_a000_0a
	cp 006h
	jp z,page_a000_0a
	ret
	ld a,001h
	ld (0ca26h),a
	ld hl,00000h
	ld (stub_ptr),hl
	jp 06bd0h
	ld de,0c692h
	jr l86d8h
	ld de,0c693h
l86d8h:
	ld a,(de)
	and a
	ret z
	xor a
	ld (de),a
	jp (hl)
	ld b,001h
	inc (ix+actor.field_11)
	ld a,(ix+actor.field_11)
	and b
	ret nz
	call sub_902eh
	xor a
	ret
sub_86edh:
	ld a,(ix+actor.kind)
	cp 00bh
	ret nz
	ld a,(0d8a0h)
	cp 002h
	ret c
	call sub_87c1h
	call sub_87e1h
	push hl
	push ix
	pop hl
	ld de,0d800h
	or a
	sbc hl,de
	ld a,l
	srl a
	ld de,0dc28h
	call add_de_a
	pop hl
	call sub_8764h
	push ix
	pop hl
	ld de,0d800h
	or a
	sbc hl,de
	add hl,hl
	ld de,0daa0h
	add hl,de
	ex de,hl
	jp l880ah
sub_8728h:
	ld bc,0000fh
l872bh:
	ld hl,0dc28h
	ld a,0e0h
	jp fill_with
	call sub_8739h
	jp page_a000_0e
sub_8739h:
	call sub_8728h
	ld a,(ix+actor.kind)
	and a
	ret z
	call sub_8100h
	ret nz
	call sub_87c1h
	call sub_87e1h
	call sub_8761h
	jp l8807h
	call page_a000_0e
	call 0af96h
	jr l87beh
	call page_a000_0e
	call 0ae76h
	jr l87beh
sub_8761h:
	ld de,0dc28h
sub_8764h:
	call page_a000_38
	exx
	push de
	push bc
	ld a,(hl)
	ld de,0d8e0h
	push de
	ldi
	add a,004h
	ld (de),a
	inc de
	ld a,(hl)
	ldi
	add a,004h
	ld (de),a
	pop hl
	pop de
	pop bc
	exx
	push de
	exx
	pop de
	ld a,e
	add a,004h
	ld e,a
	exx
	ld b,002h
l8789h:
	ld a,(ix+actor.pos0)
	add a,(ix+actor.field_13)
	ld c,a
	ld a,(hl)
	add a,a
	ld a,0e0h
	jr z,l8798h
	ld a,(hl)
	add a,c
l8798h:
	ld (de),a
	exx
	ld (de),a
	inc de
	exx
	inc hl
	inc de
	ld a,(ix+actor.pos1)
	add a,(hl)
	ld (de),a
	exx
	ld (de),a
	inc de
	exx
	inc hl
	inc de
	exx
	ld a,(hl)
	inc hl
	exx
	ld (de),a
	exx
	ld a,(hl)
	inc hl
	ld (de),a
	ld a,e
	add a,006h
	ld e,a
	exx
	ld a,e
	add a,006h
	ld e,a
	djnz l8789h
l87beh:
	jp page_pair_04
sub_87c1h:
	call page_a000_38
	exx
	ld a,(ix+actor.kind)
	ld hl,0abe5h
	call lookup_word
	ld a,(ix+actor.frame)
	cp 080h
	jr c,l87d8h
	ld hl,0acddh
l87d8h:
	and 07fh
	add a,a
	call add_hl_a
	exx
	jr l87beh
sub_87e1h:
	call page_a000_38
	ld a,(ix+actor.kind)
	ld hl,0ab35h
	call lookup_word
	ld a,(ix+actor.frame)
	cp 080h
	jr c,l87f7h
	ld hl,0ab9ch
l87f7h:
	and 07fh
	call add_hl_a
	ld a,(hl)
	ld hl,0ab9fh
	add a,a
	add a,a
	call add_hl_a
	jr l87beh
l8807h:
	ld de,0daa0h
l880ah:
	call page_a000_38
	ld a,(ix+actor.frame)
	ld b,a
	cp 082h
	ld hl,0ae23h
	jr c,l881bh
	ld hl,0ae2ch
l881bh:
	ld a,b
	cp 080h
	jr nc,l8861h
	ld a,(ix+actor.kind)
	ld b,a
	ld hl,0ace1h
	call lookup_word
	ld a,b
	cp 003h
	jr z,l8857h
	cp 004h
	jr z,l884bh
	cp 00ah
	jr nz,l8861h
	ld a,(ix+actor.frame)
	cp 014h
	jr c,l8861h
	ld a,(ix+actor.timer)
	and 003h
	ld hl,0ade2h
	call lookup_word
	jr l8861h
l884bh:
	ld a,(ix+actor.frame)
	cp 008h
	jr c,l8861h
	ld hl,0ad6ch
	jr l8861h
l8857h:
	ld a,(ix+actor.frame)
	cp 012h
	jr nz,l8861h
	ld hl,0ad89h
l8861h:
	ld a,(ix+actor.field_17)
	ld b,a
	and a
	jr z,l8892h
	ld a,(ix+actor.kind)
	cp 005h
	jr z,l8892h
	ld a,b
	rra
	jr c,l8892h
	ld a,(ix+actor.kind)
	ld c,018h
	cp 006h
	jr z,l8886h
	cp 00ah
	jr z,l8886h
	cp 008h
	jr z,l8886h
	ld c,008h
l8886h:
	ld a,(ix+actor.field_10)
	cp c
	ld hl,0ae35h
	jr nc,l8892h
	ld hl,0ae38h
l8892h:
	ex de,hl
	call unpack
	call page_pair_04
	ld a,(ix+actor.kind)
	cp 007h
	ret nz
	ld a,(ix+actor.frame)
	cp 008h
	ret nz
	ld hl,0daa8h
	ld bc,00007h
	call fill_byte
	ld hl,0dab8h
	ld bc,00027h
	jp fill_byte
	ld a,(0d800h)
	dec a
	jp z,l8947h
	dec a
	ret nz
	call sub_8940h
	ret nz
	ld hl,0d8a6h
	ld a,(hl)
	and a
	jr nz,l8915h
	inc (hl)
	xor a
	ld h,a
	ld l,a
	ld bc,00080h
	ld d,001h
	call hmmv
	call page_a000_38
	ld hl,00302h
	ld (idx0),hl
	ld de,0aa35h
	ld hl,0e900h
	call unpack
	ld hl,0e900h
	ld de,00000h
l88efh:
	ld a,(hl)
	ld b,a
	inc b
	jr z,l8904h
	call blit8_other
	inc hl
	ld a,d
	add a,008h
	ld d,a
	jr nc,l88efh
	ld a,e
	add a,008h
	ld e,a
	jr l88efh
l8904h:
	call page_pair_04
	ld h,000h
	ld l,h
	ld d,h
	ld b,h
	ld e,040h
	ld c,080h
	ld a,009h
	call hmmm
l8915h:
	call sub_89b4h
	ld a,(0d801h)
	cp 006h
	ret c
	ld hl,00040h
	ld de,03080h
	ld bc,06080h
	ld a,002h
	call hmmm
	call page_a000_0a
	ld a,(0d80dh)
	push af
	call 0ab7dh
	pop af
	dec a
	and 003h
	call 0ab7dh
	jp page_pair_04
sub_8940h:
	ld ix,0d800h
	jp sub_8100h
l8947h:
	call sub_8940h
	ret nz
	ld hl,04800h
	ld de,00000h
	ld bc,03060h
	call hmmm_to_other
	ld de,03000h
l895ah:
	call page_a000_38
	ld hl,00303h
	ld (idx0),hl
	ld hl,0a9edh
	ld bc,00c06h
	call sub_896fh
	jp page_pair_04
sub_896fh:
	push bc
	push de
	ld b,c
l8972h:
	ld a,(hl)
	call blit8_other
	inc hl
	ld a,d
	add a,008h
	ld d,a
	djnz l8972h
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz sub_896fh
	ret
	ld a,(pager_index)
	cp 007h
	ret nz
	ld hl,(cell0)
	ld a,l
	cp 008h
	ret nz
	ld a,h
	cp 007h
	ret nz
	ld hl,0d800h
	ld a,(hl)
	cp 001h
	ret nz
	inc hl
	ld a,(hl)
	and a
	ld de,04800h
	jp z,l895ah
	ret
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0b239h
	jr l89beh
sub_89b4h:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0b1fdh
l89beh:
	pop af
	push af
	jp page_a000
	call sub_8c77h
	ld ix,0d800h
	ld a,(0d8a0h)
	and a
	jr nz,l8a34h
	ld a,(ix+actor.kind)
	cp 006h
	jr z,l89e0h
	cp 005h
	jr z,l89e0h
	ld a,(0ca77h)
	and a
	ret nz
l89e0h:
	ld a,(gfx_id)
	and a
	ld b,003h
	jr z,l8a36h
	ld ix,0d860h
sub_89ech:
	ld a,(ix+actor.kind)
	and a
	ret z
	call sub_8a4bh
	ld a,(ix+actor.field_17)
	and a
	ret z
	dec (ix+actor.field_17)
	jr nz,l8a24h
	ld a,(ix+actor.kind)
	ld c,a
	cp 005h
	ret z
	cp 009h
	jr nz,l8a0dh
	ld (ix+actor.field_13),000h
l8a0dh:
	ld a,(ix+actor.field_10)
	and a
	ret z
	ld a,c
	cp 00bh
	jr nz,l8a1fh
	ld a,(ix+actor.state)
	sub 003h
	cp 004h
	ret nc
l8a1fh:
	ld (ix+actor.field_16),001h
	ret
l8a24h:
	ld a,(ix+actor.kind)
	cp 002h
	jr z,l8a2eh
	cp 004h
	ret nz
l8a2eh:
	ld a,(ix+actor.field_17)
	jp l8d48h
l8a34h:
	ld b,004h
l8a36h:
	push bc
	call sub_89ech
	ld a,(ix+actor.kind)
	cp 00bh
	call z,sub_86edh
	ld bc,00020h
	add ix,bc
	pop bc
	djnz l8a36h
	ret
sub_8a4bh:
	ld a,(handler_index)
	cp 00eh
	jr z,l8a69h
	ld a,(ix+actor.state)
	sub 020h
	ld hl,l8ad8h
	jp nc,0424eh
	ld a,(ix+actor.kind)
	dec a
	ld hl,l8a8dh
	call 0424eh
	jr l8a6fh
l8a69h:
	ld a,(ix+actor.state)
	cp 020h
	ret nc
l8a6fh:
	ld a,(ix+actor.kind)
	call dispatch_a          ; word table follows

jt_8a75_start:
	defw 08bdfh
	defw 08ad0h
	defw 08bdfh
	defw 08739h
	defw 08739h
	defw 08bdfh
	defw 08ac8h
	defw 0b2cdh
	defw 0bd3bh
	defw 08739h
	defw 0b56ah
	defw 08bdfh
l8a8dh:
	defw 08aabh
	defw 08aa3h
	defw 0a5f3h
	defw 0ac1fh
	defw 0afa4h
	defw 08ab3h
	defw 0b2b2h
	defw 0bd46h
	defw 0b923h
	defw 0b573h
	defw 08abch
jt_8a75_end:
	call page_a000_0a
	call 0aa78h
	jr l8ab9h
	call page_a000_0f
	call 0b8ech
	jr l8ab9h
	call page_a000_0e
	call 0ab9eh
l8ab9h:
	jp page_pair_04
	call page_a000_0e
	call 0ad0fh
	jr l8ab9h
	call 07a88h
	jp (hl)
	ld a,(0ca77h)
	and a
	ret nz
	jp sub_8739h
	call page_a000_0f
	call 0b800h
	jr l8ab9h
l8ad8h:
	call p,0528ah
	adc a,e
	ld (hl),d
	adc a,e
	pop af
	adc a,e
	or (hl)
	adc a,e
	ret po
	adc a,e
	add a,e
	adc a,h
	and d
	adc a,h
	ld (hl),d
	adc a,e
	push bc
	adc a,h
	ld b,b
	adc a,l
	ld e,e
	adc a,l
	ld (hl),d
	adc a,e
	ld l,(hl)
	adc a,l
	call sub_8c59h
	xor a
	ld (ix+actor.field_0f),a
	ld (ix+actor.move),a
	inc a
	ld (0d8aeh),a
	ld (busy),a
	ld a,(ix+actor.kind)
	cp 001h
	jr z,l8b30h
	cp 002h
	jr z,l8b27h
	cp 008h
	jr z,l8b41h
	ld (ix+actor.timer),00ch
	ld (ix+actor.frame),080h
	call sub_6faeh
	call sub_8c68h
	call sub_8bdch
	jr l8b3bh
l8b27h:
	ld (ix+actor.timer),048h
	ld (ix+actor.state),026h
	ret
l8b30h:
	ld (ix+actor.timer),018h
	ld (ix+actor.state),02ah
	call sub_8100h
l8b3bh:
	call 06b12h
	jp 06c3fh
l8b41h:
	call sub_8d78h
	ld a,003h
	ld (0cb5ah),a
	call 07a68h
	ld a,00dh
	ld (op_id),a
	ret
	dec (ix+actor.timer)
	jr z,l8b64h
	ld a,(ix+actor.timer)
	and 003h
	jr nz,l8b61h
	inc (ix+actor.frame)
l8b61h:
	jp sub_8739h
l8b64h:
	xor a
	ld (0d8aeh),a
	call sub_8728h
l8b6bh:
	ld (ix+actor.timer),018h
	jp sub_8bdch
	dec (ix+actor.timer)
	ret nz
	call sub_8b90h
	call sub_8728h
	ld a,(ix+actor.kind)
	cp 005h
	jr z,l8b8bh
	cp 00ah
	jr z,l8b8bh
	cp 006h
	jr nz,l8b6bh
l8b8bh:
	ld (ix+actor.state),024h
	ret
sub_8b90h:
	ld a,(ix+actor.kind)
	ld hl,08baah
	call lookup_byte
	and a
	jr nz,l8ba2h
	call 06278h
	call 06c53h
l8ba2h:
	ld a,(bar_width)
	ld (bar_level),a
	jp 042a2h
	nop
	ld bc,00000h
	nop
	nop
	nop
	ld bc,00101h
	nop
	xor a
	ld (busy),a
	ld (ix+actor.field_16),a
	ld a,(ix+actor.kind)
	cp 00ah
	ld b,00ah
	jr z,l8bd2h
	cp 009h
	ld b,002h
	jr z,l8bd2h
	inc b
	cp 006h
	jr nz,l8bd2h
	inc b
l8bd2h:
	ld a,(screen_id)
	cp b
	ret nz
	ld a,001h
	ld (busy),a
sub_8bdch:
	inc (ix+actor.state)
	ret
	ld a,(ix+actor.kind)
	cp 00ah
	ld hl,0d509h
	jr nz,l8bedh
	ld hl,0d529h
l8bedh:
	ld (hl),001h
	jr l8c14h
	dec (ix+actor.timer)
	ret nz
	ld a,(ix+actor.kind)
	cp 003h
	ld c,023h
	jr z,l8c0eh
	inc c
	cp 004h
	jr z,l8c0eh
	cp 007h
	ld c,029h
	jr z,l8c0eh
	cp 009h
	ld c,02dh
	ret nz
l8c0eh:
	call 06c3bh
	call sub_8c4ah
l8c14h:
	ld a,(ix+actor.kind)
	ld b,a
	cp 009h
	jr nz,l8c26h
	ld a,001h
	ld (0d8a9h),a
	ld a,00ah
	ld (0d840h),a
l8c26h:
	ld a,b
	cp 005h
	jr nz,l8c30h
	ld a,008h
	ld (0d820h),a
l8c30h:
	xor a
	ld (0ca26h),a
	ld (ix+actor.kind),a
	ld (ix+actor.state),a
	ld (busy),a
	ld a,b
	cp 001h
	ret z
	cp 008h
	ret z
	ld bc,0000fh
	jp l872bh
sub_8c4ah:
	ld a,(ix+actor.pos1)
	sub 008h
	ld d,a
	ld a,(ix+actor.pos0)
	sub 008h
	ld e,a
	jp 07ac0h
sub_8c59h:
	ld a,(ix+actor.kind)
	ld hl,0d87fh
	call add_hl_a
	ld (hl),0ffh
	ret
	call sub_8c59h
sub_8c68h:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0b14eh
l8c72h:
	pop af
	push af
	jp page_a000
sub_8c77h:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0b1dah
	jr l8c72h
	call page_a000_0a
	call 0ad12h
	call page_pair_04
	dec (ix+actor.timer)
	ret nz
	call 06f5eh
	ld (ix+actor.timer),060h
	xor a
	ld (ix+actor.field_0f),a
	inc a
	ld (0d8bah),a
	jp sub_8bdch
	call page_a000_0a
	call 0adc3h
	call 0ae9ch
	call page_pair_04
	dec (ix+actor.timer)
	jp nz,l8d45h
	xor a
	call l8d48h
	call l8b3bh
	call screen_off
	ld (ix+actor.timer),030h
	jp sub_8bdch
	push ix
	call 045beh
	xor a
	ld (0d8aeh),a
	ld (0ca1ch),a
	ld (0d8a5h),a
	ld (0d8a4h),a
	ld (0d6b0h),a
	ld (active_id),a
	ld (held_id),a
	ld (0cb35h),a
	ld (handler_index),a
	ld (op_id),a
	ld (0d760h),a
	inc a
	ld (busy),a
	ld hl,0cc80h
	ld bc,0007fh
	call fill_byte
	ld a,009h
	ld (0d820h),a
	call sub_8d78h
	ld d,000h
	call clear_page
	ld d,001h
	call clear_page
	call 07a80h
	call redraw_pair04
	call chrome_04
	ld a,001h
	call l8d48h
	ld a,060h
	ld (pos0),a
	ld (pos1),a
	ld a,002h
	ld (dir),a
	call 05010h
	call refresh_04
	call strip_in
	call vdp_wait
	ld bc,00600h
	call WRTVDP
	call 06caeh
	pop ix
	jp screen_on
	dec (ix+actor.timer)
	jr z,l8d52h
l8d45h:
	ld a,(ix+actor.timer)
l8d48h:
	rra
	ld bc,00f07h
	jr c,l8d4fh
	ld b,c
l8d4fh:
	jp WRTVDP
l8d52h:
	ld bc,0001fh
	call l872bh
	jp sub_8bdch
	xor a
	ld (0d8aeh),a
	call 06fbeh
	call page_a000_06
	call 0b2d6h
	call page_pair_04
	jp l8b6bh
	call page_a000_06
	call 0b31dh
	call page_pair_04
	ret c
sub_8d78h:
	call sub_8c68h
	jp l8c14h
	call page_a000_08
	call sub_8d99h
	call sub_8e19h
	call sub_8e33h
	call sub_8e65h
	call page_pair_04
	ld a,003h
	ld (ix+actor.field_0f),a
l8d95h:
	inc (ix+actor.state)
	ret
sub_8d99h:
	ld a,(pager_index)
	ld hl,0b050h
	call lookup_word
	ld a,(ix+actor.field_11)
	jp lookup_word
	call page_a000_08
	call 0a13bh
	jr l8ddbh
	call page_a000_08
	call sub_8d99h
	ld d,h
	ld e,l
	ld a,(ix+actor.field_0f)
	call lookup_byte
	inc a
	call z,sub_8ddeh
	ld a,(hl)
	rla
	jr c,l8de4h
	call sub_8e19h
	call sub_8e33h
	call sub_8e65h
	ld a,(ix+actor.field_0f)
	add a,003h
	ld (ix+actor.field_0f),a
	ld (ix+actor.state),001h
l8ddbh:
	jp page_pair_04
sub_8ddeh:
	ld (ix+actor.field_0f),000h
	ex de,hl
	ret
l8de4h:
	ld a,(hl)
	and 003h
	add a,a
	ld (ix+actor.frame),a
	ld (ix+actor.field_15),a
	call page_pair_04
	ld (ix+actor.move),000h
	ld (ix+actor.timer),080h
	inc (ix+actor.field_0f)
	ld a,(ix+actor.kind)
	cp 006h
	jp nz,l8d95h
	ld (ix+actor.timer),020h
	ld a,(ix+actor.field_2d)
	inc (ix+actor.field_2d)
	rra
	ld a,010h
	jr nc,l8e15h
	ld a,013h
l8e15h:
	ld (ix+actor.state),a
	ret
sub_8e19h:
	ld a,(hl)
	rla
	rla
	ld a,000h
	jr nc,l8e21h
	inc a
l8e21h:
	ld (ix+actor.field_1a),a
	ret
sub_8e25h:
	call sub_8e37h
	jr l8ddbh
	call sub_8e37h
	call after_123_pair_04
	jp page_a000_0e
sub_8e33h:
	ld a,(hl)
	and 003h
	inc hl
sub_8e37h:
	call page_a000_06
	call 0b592h
	jp page_a000_08
	ld a,c
	add a,a
	add a,a
	call add_de_a
	ld a,(de)
	ld (ix+actor.dpos0_frac),a
	inc de
	ld a,(de)
	ld (ix+actor.dpos0),a
	inc de
	ld a,(de)
	ld (ix+actor.dpos1_frac),a
	inc de
	ld a,(de)
	ld (ix+actor.dpos1),a
	ld a,c
	cp 002h
	ld a,001h
	jr c,l8e61h
	inc a
l8e61h:
	ld (ix+actor.move),a
	ret
sub_8e65h:
	ld a,(hl)
	call sub_8e75h
	ld (ix+actor.field_12),e
	ld (ix+actor.field_13),d
	inc hl
	ld a,(hl)
	ld (ix+actor.field_14),a
	ret
sub_8e75h:
	push af
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld e,a
	pop af
	and 00fh
	ld d,a
	ret
	ld a,(ix+actor.cell0)
	cp (ix+actor.field_12)
	jr nz,l8eb9h
	ld a,(ix+actor.cell1)
	cp (ix+actor.field_13)
	jr nz,l8eb9h
	ld a,(ix+actor.move)
	rra
	ld a,(ix+actor.pos0)
	ld b,(ix+actor.dpos0)
	jr c,l8ea4h
	ld a,(ix+actor.pos1)
	ld b,(ix+actor.dpos1)
l8ea4h:
	ld c,(ix+actor.field_14)
	rl b
	jr c,l8eb7h
	neg
	sub 040h
	ld b,a
	ld a,c
	neg
	sub 040h
	ld c,a
	ld a,b
l8eb7h:
	cp c
	ret c
l8eb9h:
	call sub_80e6h
	or a
	ret
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0b5fbh
l8ec8h:
	pop af
	push af
	jp page_a000
l8ecdh:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0b626h
	jr l8ec8h
l8ed9h:
	ld a,(ix+actor.kind)
	cp 00bh
	jr z,l8ef2h
	cp 00ch
	jr z,l8ef2h
	dec (ix+actor.timer)
	jr z,l8ef2h
l8ee9h:
	ld a,(tick)
	and 007h
	ret nz
	jp l8f0dh
l8ef2h:
	ld a,(ix+actor.kept_move)
	ld (ix+actor.move),a
	ld a,(ix+actor.kept_state)
	ld (ix+actor.state),a
	ld a,(ix+actor.field_15)
	ld (ix+actor.frame),a
	ld (ix+actor.field_10),003h
	ld (ix+actor.timer),010h
	ret
l8f0dh:
	call page_a000_06
	call 0b5e2h
	jp page_pair_04
l8f16h:
	call sub_806fh
	ret c
	ld a,(ix+actor.state)
	cp 008h
	jp z,l8ecdh
	cp 009h
	jp z,l8ed9h
	call dispatch_a          ; word table follows

jt_8f2a_start:
	defw 08f32h
	defw 08f56h
	defw 08fadh
	defw 08fbbh
jt_8f2a_end:
	ld a,(ix+actor.wait)
	and a
	jr z,l8f3ch
	dec (ix+actor.wait)
	ret nz
l8f3ch:
	call sub_90a9h
	call sub_908ch
	and b
	call sub_907ah
	call sub_8e37h
	call 04256h
	and 00fh
	add a,008h
	ld (ix+actor.timer),a
	jp l8d95h
	call sub_90c8h
	ld a,(ix+actor.frame)
	rrca
	and 003h
	ld b,001h
	jr z,l8f70h
	dec a
	ld b,002h
	jr z,l8f70h
	dec a
	ld b,004h
	jr z,l8f70h
	dec a
	ld b,008h
l8f70h:
	ld a,b
	and c
	jr nz,l8f79h
	dec (ix+actor.timer)
	jr nz,l8f95h
l8f79h:
	call sub_8fd4h
	push af
	call sub_8f9ah
	pop af
	call sub_8e37h
	ld (ix+actor.timer),004h
	ld a,(ix+actor.move)
	ld (ix+actor.field_16),a
	ld (ix+actor.move),000h
	jp l8d95h
l8f95h:
	ld b,004h
	jp l9022h
sub_8f9ah:
	ld a,(ix+actor.move)
	ld b,a
	rra
	jr nc,l8fa6h
	call sub_809eh
	jr l8fa9h
l8fa6h:
	call sub_808eh
l8fa9h:
	ld a,b
	jp sub_8085h
	dec (ix+actor.timer)
	ret nz
	call sub_9b4dh
	ld (ix+actor.timer),002h
	jp l8d95h
	dec (ix+actor.timer)
	ret nz
	call 04256h
	and 01fh
	or 010h
	ld (ix+actor.timer),a
	ld a,(ix+actor.field_16)
	ld (ix+actor.move),a
	ld (ix+actor.state),001h
	ret
sub_8fd4h:
	call sub_90c8h
	call sub_90a9h
	call sub_908ch
	and b
	ld d,a
	ld e,c
	ld hl,00400h
l8fe3h:
	xor a
	rr e
	rla
	rr d
	jr nc,l8ff0h
	and a
	jr nz,l8ff0h
	ld a,l
	ret
l8ff0h:
	dec h
	inc l
	jr nz,l8fe3h
	call 04256h
	and 001h
	inc a
	ld d,a
	ld a,c
	ld b,003h
	ld e,000h
l9000h:
	rra
	jr c,l9006h
	dec d
	jr z,l9009h
l9006h:
	inc e
	djnz l9000h
l9009h:
	ld a,e
	ret
sub_900bh:
	ld a,(ix+actor.field_19)
	and a
	ld b,004h
	jr z,l9022h
	dec b
	dec a
	jr z,l9022h
	dec b
	dec a
	jr z,l9022h
	dec b
	ld a,(ix+actor.kind)
	cp 003h
	ret nz
l9022h:
	inc (ix+actor.field_18)
	ld a,(ix+actor.field_18)
	cp b
	ret c
	ld (ix+actor.field_18),000h
sub_902eh:
	ld a,(ix+actor.frame)
	rra
	ccf
	rla
	ld (ix+actor.frame),a
	ret
	call sub_90c8h
	ld a,(ix+actor.move)
	rra
	ld a,003h
	jr c,l9045h
	ld a,00ch
l9045h:
	and c
	ret
	exx
	ld hl,0d41ch
	ld de,0d41dh
	exx
	ld a,(ix+actor.move)
	rra
	ld bc,020a0h
	ld d,(ix+actor.dpos0)
	ld e,(ix+actor.pos0)
	jr c,l906ah
	ld bc,008b0h
	ld d,(ix+actor.dpos1)
	ld e,(ix+actor.pos1)
	exx
	ex de,hl
	exx
l906ah:
	ld a,e
	sub b
	cp c
	ret nc
	rl d
	exx
	ld a,(hl)
	exx
	jr c,l9078h
	cp e
	ccf
	ret
l9078h:
	cp e
	ret
sub_907ah:
	ld bc,00300h
l907dh:
	rra
	jr c,l9083h
	inc c
	djnz l907dh
l9083h:
	ld a,c
	ret
sub_9085h:
	call sub_8079h
	ld a,h
	ld h,l
	ld l,a
	ret
sub_908ch:
	call sub_9085h
sub_908fh:
	ld d,(ix+actor.pos0)
	ld e,(ix+actor.pos1)
sub_9095h:
	ld a,h
	sub d
	jr nc,l909bh
	neg
l909bh:
	ld h,a
	ld a,l
	sub e
	jr nc,l90a2h
	neg
l90a2h:
	cp h
	ld a,003h
	ret c
	ld a,00ch
	ret
sub_90a9h:
	call sub_9085h
sub_90ach:
	ld d,(ix+actor.pos0)
	ld e,(ix+actor.pos1)
sub_90b2h:
	ld b,000h
	ld a,h
	sub d
	jr nc,l90bch
	set 0,b
	jr l90beh
l90bch:
	set 1,b
l90beh:
	ld a,l
	sub e
	jr nc,l90c5h
	set 2,b
	ret
l90c5h:
	set 3,b
	ret
sub_90c8h:
	ld h,(ix+actor.pos1)
	ld l,(ix+actor.pos0)
	ld c,000h
	call sub_9120h
	push hl
	push ix
	pop hl
	ld de,0d800h
	call DCOMPR
	ld de,l915ch
	jr c,l90e5h
	ld de,l9164h
l90e5h:
	pop hl
	xor a
	ld (0d4e6h),a
l90eah:
	ld b,004h
l90ech:
	push hl
	push bc
	ld a,(de)
	add a,l
	ld l,a
	inc de
	ld a,(de)
	add a,h
	ld h,a
	inc de
	push de
	call sub_913ah
	pop de
	pop bc
	pop hl
	call c,sub_9104h
	djnz l90ech
	or a
	ret
sub_9104h:
	ld a,(0d4e6h)
	and a
	jr nz,l9115h
	ld a,b
	cp 003h
	jr c,l9112h
	set 0,c
	ret
l9112h:
	set 1,c
	ret
l9115h:
	ld a,b
	cp 003h
	jr c,l911dh
	set 2,c
	ret
l911dh:
	set 3,c
	ret
sub_9120h:
	push hl
	push ix
	pop hl
	ld de,0d800h
	call DCOMPR
	ld de,l916ch
	jr c,l9132h
	ld de,l9174h
l9132h:
	pop hl
	ld a,001h
	ld (0d4e6h),a
	jr l90eah
sub_913ah:
	ld de,(lim0)
	push de
	ld a,(pager_index)
	cp 007h
	jr nz,l914fh
	ld a,(screen_id)
	cp 009h
	jr nz,l914fh
	ld e,030h
l914fh:
	ld (lim0),de
	call map_blocked
	pop de
	ld (lim0),de
	ret
l915ch:
	ret m
	call m,003f8h
	ld (bc),a
	call m,00302h
l9164h:
	or 0fch
	or 003h
	inc b
	call m,00304h
l916ch:
	jp m,0fef8h
	ret m
	jp m,0fe07h
	rlca
l9174h:
	jp m,000f5h
	push af
	jp m,00009h
	add hl,bc
	ld a,(0caa0h)
	cp 004h
	jp z,set_counts
	ld a,(pager_index)
	cp 010h
	jp nc,set_counts
	cp 00ch
	jr nz,l919bh
	ld a,(screen_id)
	cp 003h
	jp c,set_counts
	call set_counts
l919bh:
	ld a,(phase)
	and a
	ret z
	dec a
	jr z,l921dh
	dec a
	jr z,l91afh
	ld a,(gfx_id)
	cp 031h
	ret z
	jp l924ch
l91afh:
	call sub_9278h
	ret z
	call sub_926ch
	jp z,l924ch
	call sub_9256h
	ld ix,0ce00h
	ld bc,01800h
	ld de,00040h
l91c6h:
	ld a,(ix+actor.kind)
	and a
	jr z,l91fdh
	call sub_806fh
	jr c,l91fdh
	call sub_8100h
	jr nz,l91fdh
	ld a,(ix+actor.kind)
	and 07fh
	cp 015h
	jr z,l9210h
	cp 010h
	jr nc,l91fdh
	cp 00ch
	jr z,l91f5h
	cp 00ah
	jr z,l91f9h
	sub 002h
	cp 002h
	ld a,001h
	jr nc,l91f5h
	ld a,002h
l91f5h:
	ld (ix+actor.state),000h
l91f9h:
	ld (ix+actor.kind),a
	inc c
l91fdh:
	add ix,de
	djnz l91c6h
	call sub_96bah
	ret c
	call set_counts_c
	ld a,c
	and a
	ret nz
	ld hl,scan_empty
	inc (hl)
	ret
l9210h:
	push ix
	push bc
	push de
	call sub_9976h
	pop de
	pop bc
	pop ix
	jr l91fdh
l921dh:
	call sub_9278h
	ret z
	call sub_926ch
	jp z,l924ch
	ld hl,0d42ah
	ld a,(hl)
	and a
	jr z,l9232h
	ld (hl),000h
	jr l924ch
l9232h:
	ld hl,(cell0)
	ld de,(0d428h)
	ld a,h
	sub d
	jr nc,l923fh
	neg
l923fh:
	cp 002h
	jr nc,l924ch
	ld a,l
	sub e
	jr nc,l9249h
	neg
l9249h:
	cp 002h
	ret c
l924ch:
	call sub_9431h
	xor a
	ld (phase),a
	jp l94b2h
sub_9256h:
	ld a,(pager_index)
	cp 004h
	ret nz
	ld a,(screen_id)
	cp 006h
	ret nz
	ld hl,phase
	ld a,(hl)
	cp 003h
	ret nc
	ld (hl),003h
	ret
sub_926ch:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0b532h
	jr l92a4h
sub_9278h:
	call sub_928bh
	ld a,b
	dec b
	jp z,l924ch
	dec b
	jp z,l94a2h
	dec b
	jp z,l9488h
	or 001h
	ret
sub_928bh:
	ld a,(0c383h)
	push af
	call page_a000_0f
	call 0bdb8h
l9295h:
	pop af
l9296h:
	push af
	jp page_a000
sub_929ah:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0b55ah
l92a4h:
	pop bc
	ld a,b
	jr l9296h
sub_92a8h:
	ld a,(0c383h)
	push af
	call page_a000_0f
	call 0be48h
	jr l9295h
sub_92b4h:
	ld a,(0c383h)
	push af
	call page_a000_0f
	call 0be64h
	jr l92a4h
	call sub_92c7h
	ret nz
	jp l924ch
sub_92c7h:
	ld a,(0c383h)
	push af
	call page_a000_0f
	call 0bed7h
	jr l92a4h
sub_92d3h:
	ld a,(0c383h)
	push af
	call page_a000_0f
	call 0bf5bh
	jr l9295h
sub_92dfh:
	ld a,(0c383h)
	push af
	call page_a000_0f
	call 0bf0dh
	jr l9295h
	push hl
	call sub_929ah
	pop hl
	ret c
	ld (hl),002h
	ret
sub_92f4h:
	ld a,(0caa0h)
	cp 004h
	ret z
	call sub_96bah
	ret c
	ld a,(phase)
	cp 002h
	ret c
	jr z,l930dh
l9306h:
	call sub_929ah
	ret c
	jp l924ch
l930dh:
	call sub_96bah
	ret c
	ld a,(pager_index)
	cp 011h
	ret z
	cp 004h
	jr nz,l9322h
	ld a,(screen_id)
	cp 009h
	jr z,l9306h
l9322h:
	ld hl,0d425h
	inc (hl)
	ld a,(hl)
	inc hl
	inc hl
	cp (hl)
	ret c
	call sub_929ah
	ret c
	ld a,(gfx_id)
	and a
	ld hl,0d41eh
	jr z,l933bh
	ld hl,0d449h
l933bh:
	ld a,(0d4f4h)
	ld (hl),a
	ld a,01eh
	ld (0d417h),a
	ld a,002h
	ld (spawn_left),a
	ld (phase_wait),a
l934ch:
	call sub_9961h
	xor a
	ld (0d416h),a
	ld (0d42ah),a
	inc a
	ld (phase),a
	call sub_92a8h
	call sub_936bh
	call sub_982fh
	ld a,(0c697h)
	and a
	ret nz
	jp 06bech
sub_936bh:
	ld hl,(cell0)
	ld (0d428h),hl
	ret
	ld a,(phase)
	dec a
	ret nz
	ld hl,(0d42bh)
	ld a,h
	or l
	jp z,l9306h
	call sub_946fh
	ret z
	ld hl,0d417h
	ld a,(hl)
	and a
	jr z,l9393h
	dec (hl)
	ret nz
	xor a
	ld (0d416h),a
	jp sub_9431h
l9393h:
	ld a,(0d443h)
	and a
	ret nz
	ld hl,0d43eh
	inc (hl)
	ld a,(hl)
	and 03fh
	ret nz
	ld a,(0ca77h)
	and a
	jr z,l93b2h
	dec a
	ret nz
	ld b,001h
	ld c,003h
	ld de,05460h
	jp l9786h
l93b2h:
	ld a,(near_id)
	and a
	jr z,l93c2h
	ld b,000h
	ld c,002h
	ld de,0b060h
	jp l9786h
l93c2h:
	ld a,(gfx_id)
	and a
	jr z,l93dah
	call sub_941eh
	jp z,l9306h
	ld de,(0d447h)
	ld a,(0d449h)
	ld b,a
	ld c,001h
	jr l93f9h
l93dah:
	call sub_92b4h
	jp c,l9306h
	call sub_941eh
	jp z,l924ch
	ld hl,(0d418h)
	call map_blocked
	jp c,l9306h
	ld de,(0d418h)
	ld a,(0d41eh)
	ld b,a
	ld c,000h
l93f9h:
	ld hl,spawn_left
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld a,e
	ld e,d
	ld d,a
	ld a,b
	cp 003h
	ld b,e
	jr c,l940ah
	ld b,d
l940ah:
	push af
	ld a,b
	add a,004h
	and 0f8h
	ld b,a
	pop af
	jr c,l9417h
	ld d,b
	jr l9418h
l9417h:
	ld e,b
l9418h:
	call sub_936bh
	jp l9786h
sub_941eh:
	ld a,(0d44ah)
	cp 0ffh
	jp z,l942eh
	ld hl,0d580h
	call lookup_byte
	and a
	ret
l942eh:
	or 001h
	ret
sub_9431h:
	push ix
	ld ix,0ce00h
	ld b,018h
l9439h:
	ld a,(ix+actor.kind)
	and a
	jr z,l9465h
	cp 010h
	jr nc,l9465h
	cp 00ah
	jr nz,l945ch
	ld a,(phase)
	cp 002h
	jr nc,l9465h
	ld a,(ix+actor.state)
	dec a
	cp 003h
	jr c,l9465h
	ld (ix+actor.state),000h
	jr l9465h
l945ch:
	call sub_8100h
	jr z,l9465h
	ld (ix+actor.kind),000h
l9465h:
	ld de,00040h
	add ix,de
	djnz l9439h
	pop ix
	ret
sub_946fh:
	ld hl,(0d42bh)
	dec hl
	ld (0d42bh),hl
	push hl
	call sub_9877h
	pop hl
	ld a,h
	or l
	ret nz
	ld a,001h
	ld (0d42ah),a
	call 06a60h
	xor a
	ret
l9488h:
	call strip_in
	call l94a2h
	call draw_frame
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call draw_frame
	pop af
	pop hl
	ld (hl),a
	xor a
	ret
l94a2h:
	call sub_9431h
	xor a
	ld (phase),a
	push ix
	call sub_94dah
	pop ix
	xor a
	ret
l94b2h:
	push ix
	call sub_94dah
	ld a,(0c697h)
	and a
	jr nz,l94cbh
	call 07a88h
	ld (stub_ptr),hl
	ld a,0b4h
	ld (0ca18h),a
	call l6be4h
l94cbh:
	call sub_94d2h
	pop ix
	xor a
	ret
sub_94d2h:
	ld a,005h
	ld (0ca7ah),a
	jp l983eh
sub_94dah:
	ld ix,0ce00h
	ld b,018h
l94e0h:
	ld a,(ix+actor.kind)
	and a
	jr z,l94fdh
	res 7,(ix+actor.kind)
	ld a,(ix+actor.kind)
	cp 010h
	jr nc,l94fdh
	ld a,(ix+actor.field_17)
	ld (ix+actor.frame),a
	ld a,(ix+actor.field_16)
	ld (ix+actor.move),a
l94fdh:
	ld de,00040h
	add ix,de
	djnz l94e0h
	xor a
	ld (0d444h),a
	dec a
	ld (0d44ah),a
	call sub_9518h
	call page_pair_04_0c
	call 0685fh
	jp after_123_pair_04
sub_9518h:
	ld hl,0d300h
	ld b,004h
l951dh:
	ld a,(hl)
	cp 010h
	jr nc,l9524h
	ld (hl),000h
l9524h:
	ld a,040h
	call add_hl_a
	djnz l951dh
	ret
	ld a,(0cb75h)
	and a
	ret nz
	ld a,(phase)
	cp 002h
	ret nz
	ld a,(0ca67h)
	and a
	ret nz
	ld a,(gfx_id)
	and a
	jr z,l954ch
	ld a,(0d300h)
	sub 010h
	cp 002h
	jp c,l924ch
l954ch:
	ld hl,0d417h
	ld a,(hl)
	and a
	jr z,l957ah
	dec (hl)
	ret nz
	call sub_9431h
	ld hl,scan_empty
	ld a,(hl)
	and a
	ld (hl),000h
	ret z
	ld a,(0d300h)
	sub 010h
	cp 002h
	jp c,l924ch
	call sub_941eh
	jp z,l924ch
	ld a,(0d456h)
	and a
	jp nz,l924ch
	jp l934ch
l957ah:
	ld a,(0d443h)
	and a
	ret nz
	ld a,(0d7dah)
	and 008h
	ld b,004h
	jr z,l9589h
	dec b
l9589h:
	ld a,(0d416h)
	cp b
	ret nc
	ld hl,0d43eh
	inc (hl)
	ld a,(hl)
	and 00fh
	ret nz
	call sub_96bah
	jp c,l96e0h
	ld a,(pager_index)
	ld b,a
	cp 011h
	jr c,l95d9h
	ld a,(screen_id)
	and a
	ld de,078b8h
	jp z,l9784h
	cp 005h
	jr nz,l95c1h
	ld a,(0d43eh)
	and 010h
	ld de,0be48h
	jr z,l95beh
	ld e,058h
l95beh:
	jp l9784h
l95c1h:
	cp 013h
	jp nz,l967fh
	ld a,(0ca77h)
	ld c,003h
	cp 001h
	ld de,05460h
	jp z,l9786h
	ld de,0be70h
	jp l9784h
l95d9h:
	ld a,b
	cp 004h
	jr nz,l95e9h
	ld a,(screen_id)
	cp 009h
	ld de,020a0h
	jp z,l9784h
l95e9h:
	call sub_980dh
	ret nc
	ld a,(near_id)
	and a
	jr nz,l9602h
	ld hl,0d451h
	ld a,(hl)
	and a
	jr z,l9602h
	dec (hl)
	ld de,(0d452h)
	jp l9784h
l9602h:
	call 04256h
	rra
	ld de,0b050h
	jr c,l960dh
	ld e,070h
l960dh:
	ld a,(near_id)
	and a
	ld c,002h
	jp nz,l9786h
	ld a,(0ca77h)
	inc c
	cp 001h
	ld de,05460h
	jp z,l9786h
	ret nc
	ld a,(gfx_id)
	and a
	jr z,l9648h
	call sub_929ah
	ret c
	call sub_96e6h
	jp nz,l924ch
	ld de,(0d447h)
	push de
	ex de,hl
	call map_blocked
	pop de
	ld c,001h
	ld a,d
	ld d,e
	ld e,a
	jp nc,l9786h
	jp l924ch
l9648h:
	ld a,(0d444h)
	and a
	jr z,l9654h
	call sub_96e6h
	jp nz,l924ch
l9654h:
	ld hl,(0d418h)
	call map_blocked
	jr c,l968ah
	ld a,(0d444h)
	and a
	jr nz,l966fh
	ld a,(0d416h)
	rra
	jr c,l968ah
	ld hl,spawn_left
	ld a,(hl)
	and a
	jr z,l968ah
l966fh:
	call sub_941eh
	jr z,l968ah
	ld a,(0d456h)
	and a
	jr nz,l968ah
	call sub_92b4h
	jr c,l968ah
l967fh:
	ld hl,spawn_left
	dec (hl)
	dec hl
	ld e,(hl)
	dec hl
	ld d,(hl)
	jp l9784h
l968ah:
	ld a,(0d444h)
	and a
	jp nz,l9306h
	call 04256h
	and 003h
	ld c,a
	ld b,004h
l9699h:
	push bc
	ld a,c
	inc a
	push bc
	call 07da9h
	pop bc
	scf
	jr z,l96abh
	ld a,c
	ld hl,l96ffh
	call 0424eh
l96abh:
	pop bc
	ret nc
	ld a,c
	inc a
	and 003h
	ld c,a
	djnz l9699h
	ld a,001h
	ld (0d444h),a
	ret
sub_96bah:
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(pager_index)
	cp 010h
	jr z,l96dch
	cp 00ch
	jr z,l96d6h
	cp 00dh
	jr nz,l96deh
	ld a,(screen_id)
	and a
	jr nz,l96deh
	jr l96dch
l96d6h:
	ld a,(screen_id)
	cp 004h
	ret nc
l96dch:
	scf
	ret
l96deh:
	or a
	ret
l96e0h:
	call sub_92d3h
	jp l9784h
sub_96e6h:
	ld hl,0d500h
	ld b,008h
l96ebh:
	ld a,(hl)
	and a
	jr z,l96f5h
	inc hl
	ld a,(hl)
	cp 002h
	ret z
	dec hl
l96f5h:
	ld a,010h
	call add_hl_a
	djnz l96ebh
	or 001h
	ret
l96ffh:
	rlca
	sub a
	res 2,a
	pop hl
	sub a
	rst 38h
	sub a
	ld hl,0dd00h
	ld de,0df40h
	ld bc,00018h
	ldir
	call sub_97adh
	ld de,01200h
	ld a,002h
l971ah:
	ld (0d41eh),a
	ld hl,0df40h
	ld bc,01800h
l9723h:
	ld a,(hl)
	cp 081h
	exx
	ld hl,lim0
	jr c,l972dh
	inc hl
l972dh:
	cp (hl)
	exx
	jr nc,l9732h
	inc c
l9732h:
	inc hl
	djnz l9723h
	ld a,c
	cp 002h
	ret c
	call 04256h
	and 01fh
	cp 017h
	jr c,l9743h
	xor a
l9743h:
	ld c,a
	ld hl,0df40h
	call add_hl_a
	ld b,017h
l974ch:
	call sub_9768h
	jr nc,l9758h
	inc hl
	call sub_9768h
	jr c,l9775h
	dec hl
l9758h:
	inc hl
	inc c
	ld a,c
	cp 017h
	jr c,l9764h
	ld hl,0df40h
	ld c,000h
l9764h:
	djnz l974ch
	scf
	ret
sub_9768h:
	ld a,(hl)
	cp 081h
	exx
	ld hl,lim0
	jr c,l9772h
	inc hl
l9772h:
	cp (hl)
	exx
	ret
l9775h:
	ld a,c
	add a,a
	add a,a
	add a,a
	add a,008h
	ld b,a
	ld a,d
	and a
	jr z,l9783h
	ld e,b
	jr l9784h
l9783h:
	ld d,b
l9784h:
	ld c,000h
l9786h:
	ld hl,0d416h
	inc (hl)
	ld hl,0d426h
	inc (hl)
	ld ix,0d300h
	ld b,004h
l9794h:
	ld a,(ix+actor.kind)
	and a
	jr z,l97a5h
	exx
	ld de,00040h
	add ix,de
	exx
	djnz l9794h
	or a
	ret
l97a5h:
	call sub_92dfh
	call sub_8153h
	or a
	ret
sub_97adh:
	ld a,(pager_index)
	dec a
	ret nz
	ld a,(cell1)
	cp 005h
	ret nz
	ld a,(cell0)
	sub 002h
	cp 003h
	ret nc
	ld hl,0df48h
	ld bc,0000bh
	ld a,081h
	jp fill_with
	ld hl,0df28h
	ld de,0df40h
	ld bc,00018h
	ldir
	call sub_97adh
	ld de,0c000h
	ld a,001h
	jp l971ah
	ld hl,0dd00h
	call sub_97efh
	ld de,00008h
	ld a,004h
	jp l971ah
sub_97efh:
	ld de,0df40h
	ld b,018h
l97f4h:
	ld a,(hl)
	ld (de),a
	inc de
	ld a,018h
	call add_hl_a
	djnz l97f4h
	ret
	ld hl,0dd17h
	call sub_97efh
	ld de,000b8h
	ld a,003h
	jp l971ah
sub_980dh:
	ld hl,0d426h
	ld a,(hl)
	inc hl
	cp (hl)
	ret
	call sub_981ah
	jp page_a000_0e
sub_981ah:
	ld hl,00800h
	ld (0e208h),hl
	ld a,(vram_page)
	ld d,a
	ld a,0ffh
	call page_6000_0c
	call 06f49h
	call after_123_pair_04
sub_982fh:
	call sub_984ch
	call sub_98fbh
	call page_6000_0c
	call 06ffeh
	jp after_123_pair_04
l983eh:
	ld hl,00000h
	ld (0e202h),hl
	ld a,01ch
	ld (0e20bh),a
	jp draw_frame
sub_984ch:
	ld hl,l98e0h
	call sub_98beh
	ld a,(phase)
	dec a
	ld hl,098e9h
	jr nz,l985eh
	ld hl,l98f2h
l985eh:
	call sub_98beh
	ld a,(phase)
	inc a
	cp 003h
	jr c,l986bh
	ld a,003h
l986bh:
	ld de,0e62bh
	call sub_98b1h
	ld a,(phase)
	dec a
	jr nz,l9889h
sub_9877h:
	ld hl,(0d42bh)
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	ld a,l
	jr l9892h
l9889h:
	ld a,(phase)
	cp 002h
	ret c
	ld a,(bar_level)
l9892h:
	push af
	ld hl,0ce3fh
	ld bc,01008h
	ld a,(vram_page)
	ld d,a
	ld a,0ffh
	call hmmv
	pop af
	ld bc,(0c382h)
	push bc
	call page_a000_0f
	call 0bf98h
l98aeh:
	jp l9295h
sub_98b1h:
	ld bc,(0c382h)
	push bc
	call page_a000_0f
	call 0bfbfh
	jr l98aeh
sub_98beh:
	ld b,003h
	ld a,(vram_page)
	and a
	ld c,003h
	jr z,l98cah
	ld c,007h
l98cah:
	push bc
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,070h
	ld a,c
	ld bc,01808h
	call hmmm
	pop hl
	inc hl
	pop bc
	djnz l98cah
	ret
l98e0h:
	ret po
	inc e
	nop
	ret po
	inc h
	jr $-30
	inc l
	jr nc,$-54
	inc sp
	ld c,b
	ret z
	dec sp
	ld h,b
	ret z
	ld b,e
	ld a,b
l98f2h:
	ret z
	inc sp
	sub b
	ret z
	dec sp
	xor b
	ret z
	ld b,e
	ld a,b
sub_98fbh:
	call page_6000_0c
	call page_a000_38
	ld a,(phase)
	dec a
	ld hl,0a242h
	jr z,l990eh
	dec a
	ld hl,0a2a6h
l990eh:
	ld bc,06407h
	call 06fc4h
	ld de,0ea00h
	ld hl,00fe6h
	call sub_9929h
	ld de,0eac8h
	ld hl,019f0h
	call sub_9929h
	jp after_123_pair_04
sub_9929h:
	ld a,(vram_page)
	and a
	ld bc,00000h
	jr z,l9934h
	ld b,080h
l9934h:
	add hl,bc
	ex de,hl
	ld b,014h
l9938h:
	push bc
	xor a
	ld bc,0000ah
	call vram_write
	ld a,080h
	call add_de_a
	pop bc
	djnz l9938h
	ret
l9949h:
	ld a,(0c383h)
	push af
	call page_a000_0e
	call 0b128h
	jr l9971h
	ld a,(0c383h)
	push af
	call page_a000_0e
	call 0b176h
	jr l9971h
sub_9961h:
	ld a,0ffh
	ld (0d43eh),a
	ret
	ld a,(0c383h)
	push af
	call page_a000_0e
	call 0b284h
l9971h:
	pop af
	push af
	jp page_a000
sub_9976h:
	ld a,(0c383h)
	push af
	call page_a000_0e
	call 0b34fh
	jr l9971h
	ld hl,0d446h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ret nz
	ld a,(phase)
	cp 002h
	ret nc
	call sub_8079h
	ex de,hl
	ld hl,0d41ch
	ld (hl),e
	inc hl
	ld (hl),d
	ld ix,0ce00h
	ld b,018h
l99a0h:
	ld a,(ix+actor.kind)
	and a
	jr z,l99b6h
	cp 004h
	jr z,l99b6h
	cp 005h
	jr z,l99b6h
	call sub_806fh
	push bc
	call nc,sub_99beh
	pop bc
l99b6h:
	ld de,00040h
	add ix,de
	djnz l99a0h
	ret
sub_99beh:
	ld a,(ix+actor.kind)
	cp 003h
	jp z,l9a11h
	cp 00ah
	jp z,l9a2bh
	cp 00ch
	ret nc
	call sub_8100h
	ret nz
	ld a,(ix+actor.field_1f)
	and a
	ret nz
	ld a,(ix+actor.state)
	cp 021h
	jr z,l99e1h
	cp 006h
	ret nc
l99e1h:
	ld (ix+actor.saved_state),a
	ld a,(phase)
	and a
	ld a,00ah
	jr z,l99eeh
	ld a,006h
l99eeh:
	ld (ix+actor.state),a
	ld a,(ix+actor.pos0)
	ld (ix+actor.saved0),a
	ld a,(ix+actor.pos1)
	ld (ix+actor.saved1),a
	ld a,(ix+actor.frame)
	rrca
	and 007h
	ld (ix+actor.field_1e),a
	ld a,(ix+actor.move)
	ld (ix+actor.saved_move),a
	call sub_9a3ah
	jr l9a28h
l9a11h:
	call sub_8100h
	ret nz
	ld a,(ix+actor.field_19)
	cp 005h
	ret nc
	ld a,(ix+actor.state)
	cp 001h
	ret nz
	ld (ix+actor.saved_state),a
	ld (ix+actor.state),004h
l9a28h:
	jp l9b02h
l9a2bh:
	call sub_8100h
	ret nz
	ld a,(ix+actor.state)
	and a
	ret nz
	ld (ix+actor.state),001h
	jr l9a28h
sub_9a3ah:
	ld l,(ix+actor.pos1)
	ld h,(ix+actor.pos0)
	ld (ix+actor.saved0),h
	ld (ix+actor.saved1),l
	call sub_9a59h
	ld (ix+actor.field_26),h
	ld (ix+actor.field_27),l
	call sub_9a59h
	ld (ix+actor.field_28),h
	ld (ix+actor.field_29),l
	ret
sub_9a59h:
	ex de,hl
	push de
	ld hl,(0d41ch)
	ld a,h
	ld h,l
	ld l,a
	push hl
	call sub_90b2h
	pop hl
	pop de
	push de
	call sub_9095h
	and b
	call sub_907ah
	pop de
	ld bc,(0c382h)
	push bc
	call page_a000_06
	call 0b256h
	pop af
	push af
	jp page_a000
	ld a,(0d445h)
	and a
	ret nz
	ld ix,0d460h
	ld b,006h
l9a8bh:
	push bc
	ld a,(ix+actor.kind)
	and a
	jr z,l9aa0h
	call sub_9ac4h
	ld a,003h
	call sub_8085h
	call sub_9c82h
	call sub_9adch
l9aa0h:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz l9a8bh
	ret
l9aa9h:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0a8e8h
	jr l9abfh
l9ab5h:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0a924h
l9abfh:
	pop af
	push af
	jp page_a000
sub_9ac4h:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0a7e9h
	jr l9abfh
sub_9ad0h:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0a942h
	jr l9abfh
sub_9adch:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0a979h
	jr l9abfh
sub_9ae8h:
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0a95ah
	jr l9abfh
	ld b,007h
	jr l9b55h
	ld b,003h
	jr l9b52h
	call l9b02h
	jp page_a000_08
l9b02h:
	ld b,001h
	jr l9b52h
	call sub_9ad0h
	ld b,005h
	jr l9b52h
	cp 00ah
	call sub_9ad0h
	ld (0d43ch),hl
	ld b,008h
	jr l9b52h
	ld b,008h
	call sub_9ae8h
	jr l9b28h
	ld hl,000f0h
	ld (0d43ch),hl
	ld b,006h
l9b28h:
	ld h,(ix+actor.field_19)
	ld l,(ix+actor.field_18)
	jr l9b55h
	ld bc,000e0h
	ld (0d43ch),bc
	ld b,006h
	jr l9b55h
	call sub_9ad0h
	jr l9b49h
	ld a,(ix+actor.kind)
	ld hl,000f0h
	ld (0d43ch),hl
l9b49h:
	ld b,006h
	jr l9b52h
sub_9b4dh:
	call sub_9ad0h
	ld b,004h
l9b52h:
	call sub_8079h
l9b55h:
	ld (0d8e6h),hl
	ld a,b
	ld (0d8e8h),a
	ld iy,0d460h
	ld b,006h
l9b62h:
	ld a,(iy+000h)
	and a
	jr z,l9b70h
	ld de,00010h
	add iy,de
	djnz l9b62h
	ret
l9b70h:
	ld hl,0d410h
	ld a,(0d8e8h)
	cp 003h
	ld bc,00610h
	ld d,001h
	jr nz,l9b82h
	ld b,003h
	inc d
l9b82h:
	ld a,(hl)
	and a
	jr z,l9b8fh
	ld a,l
	add a,d
	ld l,a
	ld a,c
	add a,d
	ld c,a
	djnz l9b82h
	ret
l9b8fh:
	exx
	push iy
	pop hl
	ld bc,0000fh
	call fill_byte
	exx
	ld a,c
	ex af,af'
	ld a,(0d8e8h)
	cp 003h
	jp z,l9aa9h
	cp 007h
	jp z,l9ab5h
	cp 004h
	jp c,l9c3eh
	push hl
	push bc
	ld hl,(0d43ch)
	ld a,(ix+actor.pos1)
	add a,h
	ld d,a
	ld a,(ix+actor.pos0)
	add a,l
	ld e,a
	ld (0d8e4h),de
	ld hl,(0d8e6h)
	ld a,l
	add a,0ech
	ld l,a
	ld a,(0d8e8h)
	cp 008h
	ld b,0f0h
	jr z,l9bd9h
	cp 006h
	ld b,0e0h
	jr nz,l9bd9h
	ld b,0c0h
l9bd9h:
	ld a,b
	call 07987h
	ld (0d8e0h),hl
	ld (0d8e2h),de
	call sub_9c6ch
	pop bc
	pop hl
	ret z
	ld (hl),001h
	ld a,(0d8e8h)
	ld (iy+000h),a
	inc (iy+001h)
	ld (iy+00eh),c
	ld bc,(0d8e4h)
	ld (iy+003h),c
	ld (iy+005h),b
	ld bc,(0d8e2h)
	ld (iy+007h),b
	ld (iy+006h),c
	ld bc,(0d8e0h)
	ld (iy+009h),b
	ld (iy+008h),c
	ex af,af'
	ld c,a
	ld a,(0d8e8h)
	cp 005h
	ld a,00fh
	jr z,l9c23h
	ld a,007h
l9c23h:
	call sub_9c5bh
	ld a,(0d800h)
	cp 005h
	jp z,06c4fh
	cp 002h
	jp z,06a6fh
	ld a,(0d8e8h)
	cp 005h
	jp z,06c1fh
	jp 06a5ch
l9c3eh:
	ld (hl),001h
	ld a,(0d8e8h)
	ld (iy+000h),a
	ld (iy+00eh),c
	push ix
	pop de
	ld (iy+00ah),e
	ld (iy+00bh),d
	ld (iy+00ch),002h
	inc (iy+001h)
	ld a,007h
sub_9c5bh:
	ld l,c
	ld h,000h
	ld bc,0daa0h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,bc
	ld bc,0000fh
	jp fill_with
sub_9c6ch:
	ld a,(0d8e8h)
	cp 004h
	ret nz
	call sub_80c8h
	push af
	call sub_8508h
	pop bc
	cp b
	jr z,l9c7fh
	xor a
	ret
l9c7fh:
	or 001h
	ret
sub_9c82h:
	ld a,(ix+actor.kind)
	cp 004h
	ret c
	cp 005h
	jp z,l9cc2h
	ld a,(ix+actor.pos0)
	ld l,a
	cp 0c0h
	jr nc,l9ca1h
	ld a,(ix+actor.pos1)
	ld h,a
	cp 0c0h
	jr nc,l9ca1h
	call 07f88h
	ret nc
l9ca1h:
	ld a,(ix+actor.kind)
	cp 003h
	ret z
	cp 007h
	ret z
	ld a,(0c383h)
	push af
	call page_a000_06
	call 0aa18h
	jp l9abfh
	ld a,(ix+actor.timer)
	add a,a
	add a,a
	ld hl,0dc28h
	jp add_hl_a
l9cc2h:
	ld a,(ix+actor.pos0)
	sub 018h
	cp 0a0h
	jr nc,l9ca1h
	ld a,(ix+actor.pos1)
	sub 008h
	cp 0b0h
	jr nc,l9ca1h
	ret
	call page_6000_0c
	call 074bch
	jr l9ce3h
	call page_6000_0c
	call 074cbh
l9ce3h:
	jp page_6000_01
sub_9ce6h:
	call page_6000_0c
	call 0758dh
	jr l9ce3h
	ld bc,00820h
l9cf1h:
	ld a,001h
	ld (0ca28h),a
	call page_6000_0c
	call 075c3h
	jr l9ce3h
l9cfeh:
	ld bc,08318h
	jr l9cf1h
	ld bc,l8418h
	jr l9cf1h
sub_9d08h:
	ld bc,00520h
	jr l9cf1h
l9d0dh:
	ld bc,00620h
	jr l9cf1h
sub_9d12h:
	call sub_8100h
	ret nz
	ld bc,00730h
	jr l9cf1h
	ld bc,08220h
	jr l9cf1h
	ld bc,00918h
	jr l9cf1h
	ld bc,08b20h
	jr l9cf1h
	ld bc,00a30h
	jr l9cf1h
	ld bc,l8c30h
	jr l9cf1h
	ld bc,08d30h
	jr l9cf1h
	ld a,(ix+actor.kind)
	rla
	jp c,l8ee9h
	ld a,(phase)
	and a
	jr z,l9d53h
	cp 001h
	jp z,0a2adh
	ld a,(ix+actor.state)
	cp 015h
	jp c,l8f16h
l9d53h:
	call 0a019h
	ld a,(ix+actor.state)
	call dispatch_a          ; word table follows

jt_9d5c_start:
	defw 08d7eh
	defw 0a250h
	defw 0a265h
	defw 0a27fh
	defw 08db0h
	defw 0a2a6h
	defw 0a0e1h
	defw 0a118h
	defw 08ecdh
	defw 08ed9h
	defw 09db0h
	defw 09dc2h
	defw 09e05h
	defw 09e31h
	defw 09e5ah
	defw 09e6fh
	defw 0a1c5h
	defw 0a1e5h
	defw 0a20ch
	defw 0a23fh
	defw 0a236h
	defw 0a14bh
	defw 0a161h
	defw 0a188h
	defw 0a1a7h
	defw 0a1a0h
	defw 0a1b6h
	defw 0a12fh
	defw 0a062h
	defw 0a080h
	defw 0a09ah
	defw 0a0aah
	defw 0a0bch
	defw 0a0dbh
	defw 09fa7h
	defw 09febh
	defw 0a001h
	defw 09e9ah
	defw 09ea4h
	defw 09ec1h
	defw 09efdh
	defw 0a071h
jt_9d5c_end:
	ld h,(ix+actor.field_26)
	ld l,(ix+actor.field_27)
	jp l9e41h
sub_9db9h:
	ld hl,0d44fh
	ld a,(hl)
	dec a
	ret nz
	ld (hl),002h
	ret
	call sub_9db9h
	jr nz,l9dceh
	ld (ix+actor.state),00eh
	jp l9e66h
l9dceh:
	ld d,(ix+actor.field_26)
	ld e,(ix+actor.field_27)
	call sub_9de9h
	jr nc,l9ddeh
	call sub_900bh
	or a
	ret
l9ddeh:
	ld h,(ix+actor.field_28)
	ld l,(ix+actor.field_29)
	call l9e41h
	scf
	ret
sub_9de9h:
	ld a,(ix+actor.move)
	rra
	ld b,(ix+actor.dpos0)
	ld a,(ix+actor.pos0)
	jr c,l9dfch
	ld b,(ix+actor.dpos1)
	ld a,(ix+actor.pos1)
	ld d,e
l9dfch:
	rl b
	jr nc,l9e03h
	ld e,a
	ld a,d
	ld d,e
l9e03h:
	cp d
	ret
	call sub_9db9h
	jr nz,l9e1ah
	ld a,(phase)
	and a
	ld a,00dh
	jr z,l9e14h
	ld a,001h
l9e14h:
	ld (ix+actor.state),a
	jp l9e3bh
l9e1ah:
	ld d,(ix+actor.field_28)
	ld e,(ix+actor.field_29)
	call sub_9de9h
	jp c,sub_900bh
	ld (ix+actor.move),000h
	ld (ix+actor.timer),07fh
	jp 0a27bh
	call sub_9db9h
	jr z,l9e3bh
	dec (ix+actor.timer)
	jr nz,l9e51h
l9e3bh:
	ld h,(ix+actor.field_26)
	ld l,(ix+actor.field_27)
l9e41h:
	call sub_90ach
	call sub_908fh
	and b
	call sub_907ah
	call sub_8e25h
	jp 0a27bh
l9e51h:
	ld a,(ix+actor.timer)
	and 00fh
	ret nz
	jp l8f0dh
	ld d,(ix+actor.field_26)
	ld e,(ix+actor.field_27)
	call sub_9de9h
	jp c,sub_900bh
l9e66h:
	ld h,(ix+actor.saved0)
	ld l,(ix+actor.saved1)
	jp l9e41h
	ld d,(ix+actor.saved0)
	ld e,(ix+actor.saved1)
	call sub_9de9h
	jp c,sub_900bh
	ld a,(ix+actor.field_1e)
	call sub_8e25h
	ld a,(ix+actor.saved0)
	ld (ix+actor.pos0),a
	ld a,(ix+actor.saved1)
	ld (ix+actor.pos1),a
	ld a,(ix+actor.saved_state)
	ld (ix+actor.state),a
	ld a,(ix+actor.saved_move)
	ld (ix+actor.move),a
	ret
	call sub_9d08h
	ld (ix+actor.wait),020h
	jp 0a27bh
	dec (ix+actor.wait)
	jr z,l9eb2h
	ld a,(ix+actor.wait)
	and 003h
	ret nz
	jp sub_9b4dh
l9eb2h:
	ld a,(ix+actor.kept_move)
	ld (ix+actor.move),a
	ld a,(ix+actor.kept_state)
	ld (ix+actor.state),a
	jp l9d0dh
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.field_1b),001h
	ld (ix+actor.pos0),0b4h
	ld (ix+actor.pos1),070h
	ld bc,00107h
	ld a,(gfx_id)
	cp 018h
	jr z,l9eeeh
l9edbh:
	call sub_8100h
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	jp nz,0a23ah
	push bc
	call sub_9fc0h
	pop bc
	jr l9efah
l9eeeh:
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	call sub_8100h
	call z,sub_8153h
l9efah:
	jp 0a23ah
	ld (ix+actor.field_1b),000h
	ld (ix+actor.pos0),068h
	ld (ix+actor.pos1),030h
	ld (ix+actor.frame),002h
	ld bc,00109h
	ld a,(gfx_id)
	cp 018h
	jr z,l9edbh
	and a
	jr z,l9eeeh
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	jr l9efah
	ld bc,00927h
	ld hl,0d500h
	ld a,(ix+actor.field_1b)
	and a
	jr nz,l9f32h
	ld d,00bh
	jr l9f73h
l9f32h:
	inc c
	ld a,(ix+actor.kind)
	cp b
	ret nz
	ld a,(ix+actor.cell0)
	dec a
	ret nz
	ld a,(ix+actor.cell1)
	cp 007h
	ret nz
	ld a,(ix+actor.pos0)
	cp 0b4h
	jr c,l9f68h
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.state),c
	ld a,(gfx_id)
	cp 018h
	jr z,l9f61h
	ld a,(screen_id)
	cp 004h
	jr z,l9f9eh
	xor a
	ret
l9f61h:
	ld a,(screen_id)
	and a
	jr z,l9f9eh
	ret
l9f68h:
	or 001h
	ret
	ld bc,00822h
	ld hl,0d510h
	ld d,00ch
l9f73h:
	ld a,(ix+actor.kind)
	cp b
	ret nz
	ld a,(ix+actor.cell0)
	dec a
	ret nz
	ld a,(ix+actor.cell1)
	cp 009h
	ret nz
	ld a,(ix+actor.pos0)
	cp 064h
	jr nc,l9f68h
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),008h
	ld (ix+actor.state),c
	call sub_8100h
	jr nz,l9fa5h
	ld a,(hl)
	cp d
	jr nz,l9fa5h
l9f9eh:
	ld a,009h
	call add_hl_a
	ld (hl),001h
l9fa5h:
	xor a
	ret
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),0c0h
	xor a
	ld (0d514h),a
	inc a
	ld (0d441h),a
	call sub_8100h
	call z,sub_9fc0h
	jp 0a27bh
sub_9fc0h:
	ld a,(ix+actor.field_2e)
	call sub_9fd5h
	ld a,(ix+actor.field_2f)
	call sub_9fd5h
	ld a,(ix+actor.field_30)
	call sub_9fd5h
	ld a,(ix+actor.field_31)
sub_9fd5h:
	dec a
	ld b,a
	ld de,0d400h
	call add_de_a
	xor a
	ld (de),a
	ld a,b
	add a,a
	add a,a
	ld hl,0dc28h
	call add_hl_a
	ld (hl),0e0h
	ret
	ld hl,0d519h
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),008h
	call sub_8100h
	jp nz,0a27bh
	ld (hl),001h
	defb 0c3h,07bh

; --- bank 5 @ A000h ---

	and d
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (0d441h),a
	call 08100h
	jr nz,la016h
	call 08153h
	ld a,0ffh
	ld (0d514h),a
la016h:
	jp la23ah
	ld a,(screen_id)
	cp 00eh
	ret nz
	ld a,(0e1c0h)
	and a
	ret z
	ld a,(ix+actor.kind)
	cp 007h
	ret nz
	ld a,(ix+actor.state)
	cp 029h
	ret z
	sub 01ch
	cp 005h
	ret c
	ld a,(screen_id)
	cp 00eh
	ret nz
	ld a,(active_id)
	cp 00fh
	ret nz
	ld a,(0ca90h)
	cp 005h
	ret nz
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),010h
	ld a,(ix+actor.state)
	cp 021h
	ld a,01ch
	jr nz,la05eh
	ld (ix+actor.frame),000h
	ld a,029h
la05eh:
	ld (ix+actor.state),a
	ret
	dec (ix+actor.timer)
	ret nz
	call 09d25h
	ld a,003h
	call 08e25h
	jp la27bh
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),010h
	ld (ix+actor.state),020h
	jp 09d25h
	ld b,098h
	call sub_a08ah
	ret c
	xor a
	jp 08e25h
sub_a08ah:
	ld a,(ix+actor.pos1)
	cp b
	jr c,la095h
	call la27bh
	or a
	ret
la095h:
	call 0900bh
	scf
	ret
	ld a,(ix+actor.pos0)
	cp 02ah
	jp nc,0900bh
	ld a,003h
	call 08e25h
	jp la27bh
	ld b,0aah
	call sub_a08ah
	ret c
	xor a
	ld (ix+actor.frame),a
	ld (ix+actor.move),a
	ld (ix+actor.timer),010h
	ret
	dec (ix+actor.timer)
	ret nz
	ld a,002h
	ld (0e1c0h),a
	ld hl,0ca22h
	ld a,(hl)
	cp 008h
	jr nc,la0d5h
	ld a,008h
	ld (0ca22h),a
	call 07a12h
la0d5h:
	call 06c33h
	jp la27bh
	inc (ix+actor.timer)
	jp 09e51h
	call 0900bh
	ld a,(ix+actor.pos0)
	cp 030h
	ret nc
	jr la10ah
la0ech:
	and a
	ret
sub_a0eeh:
	ld a,(0d430h)
	cp 002h
	jr z,la0ech
	ld a,(ix+actor.kind)
	cp 002h
	jr nz,la0ech
	call 08100h
	jr nz,la0ech
	ld a,(ix+actor.dpos0)
	and a
	ld bc,00006h
	jr nz,la10dh
la10ah:
	ld bc,00207h
la10dh:
	ld a,b
	push bc
	call 08e25h
	pop bc
	ld (ix+actor.state),c
	scf
	ret
	call 0900bh
	call 080e6h
	ld a,(ix+actor.cell1)
	cp 005h
	ret nz
	ld a,(ix+actor.pos1)
	cp 090h
	ret nc
	ld bc,0001bh
	jr la10dh
	call 0900bh
	ld a,(ix+actor.pos0)
	cp 018h
	ret nc
	xor a
	ld (ix+actor.kind),a
	inc a
	ld (0d430h),a
	ld a,040h
	ld (0d431h),a
	call 08273h
	jp 080f3h
	call 0900bh
	ld a,(ix+actor.pos1)
	cp 070h
	ret nc
	ld (ix+actor.state),017h
sub_a158h:
	ld (ix+actor.frame),002h
	ld a,001h
	jp 08e25h
	call 0900bh
	ld a,(ix+actor.pos1)
	cp 048h
	ret nc
	ld hl,0cac9h
la16dh:
	xor a
	ld (ix+actor.state),a
	ld (ix+actor.frame),a
	ld (ix+actor.move),a
	inc a
	ld (hl),a
	ld a,008h
	ld (ix+actor.wait),a
	call 08100h
	ret nz
	call 06c33h
	jp 08da8h
	ld de,01604h
	ld c,002h
la18dh:
	call 0900bh
	ld a,(ix+actor.pos0)
	cp 0b0h
	ret c
	ld (ix+actor.state),d
	ld (ix+actor.frame),e
	ld a,c
	jp 08e25h
	ld de,01a06h
	ld c,003h
	jr la18dh
	call 0900bh
	ld a,(ix+actor.pos1)
	cp 050h
	ret nc
	call sub_a158h
	jp la27bh
	call 0900bh
	ld a,(ix+actor.pos1)
	cp 0b0h
	ret c
	ld hl,0cacah
	jp la16dh
	dec (ix+actor.timer)
	ret nz
	ld a,(0d521h)
	and a
	jr nz,la1deh
	call 08100h
	ld a,001h
	jr nz,la1dbh
	ld (0d529h),a
	jr la1deh
la1dbh:
	ld (0d599h),a
la1deh:
	ld (ix+actor.timer),008h
	jp la27bh
	dec (ix+actor.timer)
	ret nz
	ld hl,0d2c0h
	ld bc,0003fh
	call fill_byte
	push ix
	ld ix,0d2c0h
	ld (ix+actor.kind),018h
	ld (ix+actor.field_10),0ffh
	call 08153h
	pop ix
	ld (ix+actor.timer),008h
	jp la27bh
	dec (ix+actor.timer)
	ret nz
	call la23ah
	xor a
	ld (0d521h),a
	ld (0d529h),a
	ld (0d599h),a
	call 08100h
	ret nz
	ld hl,04840h
	ld de,02840h
	ld bc,01820h
	ld a,(vram_page)
	and a
	ld a,005h
	jr nz,la233h
	xor a
la233h:
	jp hmmm
	dec (ix+actor.timer)
	ret nz
la23ah:
	ld (ix+actor.state),004h
	ret
	push ix
	ld ix,0d2c0h
	ld (ix+actor.kind),000h
	call 0834ch
	pop ix
	jr la27bh
	call sub_a0eeh
	ret c
	call 09f6bh
	ret z
	call 09f22h
	ret z
	call 08e82h
	jp c,la27bh
	jp 0900bh
	ld a,(ix+actor.field_1a)
	and a
	jr z,la2aah
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+actor.field_15),a
	ld (ix+actor.move),000h
	ld (ix+actor.timer),080h
la27bh:
	inc (ix+actor.state)
	ret
	call sub_a285h
	jr z,la27bh
	ret
sub_a285h:
	dec (ix+actor.timer)
	ret z
	ld b,000h
	bit 4,(ix+actor.timer)
	jr z,la29ah
	ld b,008h
	bit 5,(ix+actor.timer)
	jr z,la29ah
	inc b
la29ah:
	ld a,(ix+actor.field_15)
	and 0feh
	add a,b
	ld (ix+actor.frame),a
	or 001h
	ret
	call sub_a285h
	ret nz
la2aah:
	jp la23ah
	ld a,(ix+actor.state)
	cp 025h
	jp z,09e9ah
	cp 026h
	jp z,09ea4h
	call dispatch_a          ; word table follows

jt_a2bd_start:
	defw 0a2d5h
	defw 0a309h
	defw 0a47bh
	defw 0a49dh
	defw 0a4a9h
	defw 0900bh
	defw 09db0h
	defw 0a5eah
	defw 08ecdh
	defw 08ed9h
	defw 09e05h
	defw 0a490h
jt_a2bd_end:
	call la27bh
	xor a
	ld (ix+actor.field_0f),a
	ld (ix+actor.field_2a),a
	ld a,(gfx_id)
	and a
	ld a,(0d41eh)
	jr z,la2ebh
	ld a,(0d449h)
la2ebh:
	dec a
la2ech:
	ld (ix+actor.field_1d),a
	call 08e25h
	push ix
	pop hl
	ld a,l
	and 010h
	ld bc,03f20h
	jr z,la300h
	ld bc,01f18h
la300h:
	call 04256h
	and b
	add a,c
	ld (ix+actor.timer),a
	ret
	ld a,(0d42ah)
	and a
	jr nz,la367h
	call sub_a45dh
	jr nc,la33eh
	call 09038h
	jr nz,la33eh
	call sub_a3c0h
	jr c,la33eh
	dec (ix+actor.timer)
	jp nz,0900bh
	inc (ix+actor.field_0f)
	ld a,(ix+actor.field_0f)
	and 003h
	jr z,la35ch
la32eh:
	ld a,(ix+actor.field_1d)
	xor 002h
	and 002h
	ld b,a
	call sub_a3eah
	and 001h
	or b
	jr la2ech
la33eh:
	call 08f9ah
	inc (ix+actor.field_0f)
	ld a,(ix+actor.field_0f)
	and 003h
	jr z,la35ch
	ld a,(ix+actor.field_1d)
	cp 002h
	jr nc,la357h
	call sub_a3f3h
	jr la2ech
la357h:
	call sub_a442h
	jr la2ech
la35ch:
	ld (ix+actor.move),000h
	ld (ix+actor.timer),0c0h
	jp la27bh
la367h:
	call 09d1bh
	ld (ix+actor.state),003h
	call 04256h
	and 003h
	jp 08e25h
	ld (ix+actor.move),000h
	ld (ix+actor.state),00bh
	ld a,(ix+actor.pos0)
	sub 030h
	jr nc,la386h
	xor a
la386h:
	ld l,a
	ld a,(ix+actor.pos1)
	sub 030h
	ld h,000h
	jr c,la396h
	ld h,068h
	cp h
	jr nc,la396h
	ld h,a
la396h:
	ld (0d439h),hl
	ld de,000e0h
	ld bc,05810h
	ld a,(vram_page)
	push hl
	call hmmm
	pop hl
	ld bc,0580ch
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	call hmmv
	pop hl
	ld de,0580ch
	ld c,007h
	ld a,(vram_page)
	jp rect
sub_a3c0h:
	ld a,(0d42bh)
	and a
	ret z
	ld hl,0d300h
	ld de,0d340h
	ld a,(de)
	and (hl)
	ret z
	inc hl
	inc hl
	inc hl
	inc de
	inc de
	inc de
	ld a,(de)
	sub (hl)
	jr nc,la3dah
	neg
la3dah:
	cp 010h
	ret nc
	inc hl
	inc hl
	inc de
	inc de
	ld a,(de)
	sub (hl)
	jr nc,la3e7h
	neg
la3e7h:
	cp 00ch
	ret
sub_a3eah:
	push ix
	pop hl
	ld a,l
	rrca
	rrca
	rrca
	rrca
	ret
sub_a3f3h:
	ld c,008h
	call sub_a419h
	push bc
	ld c,0f8h
	call sub_a419h
	ld a,b
	ld d,b
	pop bc
	add a,b
	cp 004h
	jr c,la40eh
	ld a,d
	cp b
	ld a,002h
	ret nc
	ld a,003h
	ret
la40eh:
	ld a,(ix+actor.field_1d)
	rra
	ccf
	rla
	ret
sub_a415h:
	ld d,001h
	jr la41bh
sub_a419h:
	ld d,000h
la41bh:
	ld h,(ix+actor.pos1)
	ld a,(ix+actor.pos0)
	sub 006h
	ld l,a
	ld b,000h
la426h:
	push hl
	push de
	push bc
	call map_blocked
	pop bc
	pop de
	pop hl
	ret c
	ld a,d
	and a
	jr nz,la439h
	ld a,h
	add a,c
	ld h,a
	jr la43ch
la439h:
	ld a,l
	add a,c
	ld l,a
la43ch:
	cp 0c0h
	ret nc
	inc b
	jr la426h
sub_a442h:
	ld c,008h
	call sub_a415h
	push bc
	ld c,0f8h
	call sub_a415h
	ld a,b
	ld d,b
	pop bc
	add a,b
	cp 004h
	jr c,la40eh
	ld a,d
	cp b
	ld a,000h
	ret nc
	ld a,001h
	ret
sub_a45dh:
	ld a,(ix+actor.move)
	rra
	ld bc,010b0h
	ld a,(ix+actor.pos0)
	jr c,la478h
	ld a,(ix+actor.dpos1)
	rla
	ld a,(ix+actor.pos1)
	ld bc,000b4h
	jr nc,la478h
	ld bc,010b0h
la478h:
	sub b
	cp c
	ret
	ld a,(0d42ah)
	and a
	jp nz,la367h
	dec (ix+actor.timer)
	jr z,la496h
	ld a,(ix+actor.timer)
	and 00fh
	ret nz
	jp 08f0dh
	dec (ix+actor.timer)
	jp nz,09e51h
la496h:
	ld (ix+actor.state),001h
	jp la32eh
	call 09038h
	jp z,0900bh
	call la27bh
	jp la57ch
	ld a,(ix+actor.move)
	rra
	jr nc,la4c0h
	ld a,(ix+actor.dpos0)
	rla
	ld a,000h
	ld de,00101h
	jr c,la4cfh
	inc a
	ld de,01002h
	jr la4cfh
la4c0h:
	ld a,(ix+actor.dpos1)
	rla
	ld a,002h
	ld de,00104h
	jr c,la4cfh
	inc a
	ld de,01008h
la4cfh:
	push de
	ld (ix+actor.field_1d),a
	ld hl,la59bh
	call 0424eh
	pop de
	ld a,c
	and 00eh
	jr nz,la4e3h
	ld a,c
	and d
	jr nz,la4f4h
la4e3h:
	push de
	call 090c8h
	pop de
	ld a,e
	and c
	jp z,0900bh
	xor a
	ld (ix+actor.field_2a),a
	jp la57ch
la4f4h:
	inc (ix+actor.field_2a)
	ld a,(pager_index)
	cp 00ah
	ld b,005h
	jr nz,la509h
	ld a,(cell0)
	cp 004h
	jr nc,la509h
	ld b,003h
la509h:
	ld a,(ix+actor.field_2a)
	cp b
	jp nc,0900bh
	ld h,(ix+actor.pos1)
	ld l,(ix+actor.pos0)
	ld a,(ix+actor.move)
	rra
	jr nc,la54bh
	ld a,(ix+actor.dpos0)
	rla
	ld b,008h
	jr nc,la526h
	ld b,0f8h
la526h:
	ld a,l
	cp 0c0h
	jp nc,la27bh
	push hl
	push bc
	ld a,h
	sub 004h
	ld h,a
	call map_blocked
	pop bc
	pop hl
	jr c,la577h
	push hl
	push bc
	ld a,h
	add a,003h
	ld h,a
	call map_blocked
	pop bc
	pop hl
	jr c,la577h
	ld a,l
	add a,b
	ld l,a
	jr la526h
la54bh:
	ld a,(ix+actor.dpos1)
	rla
	ld b,008h
	jr nc,la555h
	ld b,0f8h
la555h:
	ld a,h
	cp 0c0h
	jp nc,la27bh
	push hl
	push bc
	dec l
	call map_blocked
	pop bc
	pop hl
	jr c,la577h
	push hl
	push bc
	ld a,l
	sub 004h
	ld l,a
	call map_blocked
	pop bc
	pop hl
	jr c,la577h
	ld a,h
	add a,b
	ld h,a
	jr la555h
la577h:
	ld hl,0a5e6h
	jr la57fh
la57ch:
	ld hl,la5e2h
la57fh:
	ld a,(ix+actor.field_1d)
	call lookup_byte
	ld (ix+actor.field_1d),a
	push af
	call 090c8h
	pop af
	ld b,a
	inc b
	ld a,c
la590h:
	rra
	djnz la590h
	jr c,la57ch
	ld a,(ix+actor.field_1d)
	jp 08e25h
la59bh:
	and e
	and l
	jp z,0d2a5h
	and l
	jp c,011a5h
	ld b,000h
	ld bc,00beeh
la5a9h:
	ld a,(ix+actor.pos0)
	add a,c
	ld l,a
	ld a,(ix+actor.pos1)
	add a,b
	ld h,a
	ld bc,00500h
la5b6h:
	push hl
	push de
	push bc
	call map_blocked
la5bch:
	pop bc
	pop de
	pop hl
	rl c
	ld a,h
	add a,d
	ld h,a
	ld a,l
	add a,e
	ld l,a
	djnz la5b6h
	ret
	ld de,00006h
	ld bc,0f3eeh
	jr la5a9h
	ld de,00600h
	ld bc,0f3eeh
	jr la5a9h
	ld de,00600h
	ld bc,0f406h
	jr la5a9h
la5e2h:
	ld (bc),a
	inc bc
	ld bc,00300h
	ld (bc),a
	nop
	ld bc,0cecdh
	sbc a,l
	ret nc
	ld (ix+actor.state),00ah
	ret
	call 08100h
	jp nz,086a4h
	ld hl,06bcch
	call 086d5h
	ld a,(ix+actor.state)
	ld hl,la614h
	call 0424eh
	call 08082h
	ld a,(ix+actor.state)
	cp 006h
	ret c
	jp 08671h
la614h:
	jr c,la5bch
	inc a
	and (hl)
	ld e,a
	and (hl)
	ld l,h
	and (hl)
	adc a,d
	and (hl)
	ei
	and (hl)
	inc b
	and a
	jr $-87
	jp 0dea7h
	xor b
	ld a,(bc)
	xor c
	add hl,de
	xor c
	add hl,de
	xor c
	ld b,e
	xor c
	sbc a,b
	xor c
	call po,026a9h
	xor d
	ld (hl),0aah
sub_a638h:
	inc (ix+actor.state)
	ret
	call 08079h
	ld a,l
	sub 050h
	cp 030h
	ret nc
	ld a,h
	sub 078h
	cp 008h
	ret nc
	ld hl,0d7d1h
	set 7,(hl)
	ld a,001h
	ld (busy),a
	ld (ix+actor.timer),020h
	call sub_a638h
	jp 086c2h
	dec (ix+actor.timer)
	ret nz
	ld de,00010h
la666h:
	call sub_61ceh
	jp sub_a638h
	ld c,040h
	call sub_a675h
	ret nc
	jp 06c47h
sub_a675h:
	push bc
	call sub_6247h
	pop bc
	ret nz
	ld (ix+actor.wait),000h
	ld (ix+actor.timer),c
	call sub_79c7h
	call sub_a638h
	scf
	ret
	call sub_a6afh
	dec (ix+actor.timer)
	jr z,la6a7h
	ld a,(ix+actor.timer)
	cp 01dh
	call z,sub_a6a2h
	cp 010h
	ret nz
	ld (ix+actor.frame),007h
	ret
sub_a6a2h:
	ld (ix+actor.frame),002h
	ret
la6a7h:
	call sub_a6f0h
	ld de,00110h
	jr la666h
sub_a6afh:
	ld hl,0dc60h
	ld b,003h
	ld d,060h
la6b6h:
	ld (hl),d
	inc hl
	ld (hl),058h
	inc hl
	ld a,(ix+actor.timer)
	rra
	ld a,028h
	ld e,02ch
	jr c,la6c9h
	ld a,030h
	ld e,034h
la6c9h:
	ld (hl),a
	inc hl
	inc hl
	ld (hl),d
	inc hl
	ld (hl),058h
	inc hl
	ld (hl),e
	inc hl
	inc hl
	ld a,d
	sub 00ah
	ld d,a
	djnz la6b6h
	ld hl,0db80h
	ld de,la6e3h
	jp unpack
la6e3h:
	djnz $+9
	djnz la6efh
	djnz sub_a6f0h
	djnz la6f3h
	djnz $+9
	djnz $+10
la6efh:
	nop
sub_a6f0h:
	ld hl,0dc60h
la6f3h:
	ld bc,0001fh
	ld a,0e0h
	jp fill_with
	ld c,000h
	call sub_a675h
	ret nc
	jp 08685h
	xor a
	ld (busy),a
	ld (ix+actor.field_11),a
	ld (ix+actor.timer),a
la70eh:
	ld (ix+actor.frame),a
	inc a
	ld (ix+actor.field_16),a
	jp sub_a638h
	ld a,(ix+actor.field_17)
	dec a
	jr z,la73ch
	call sub_a767h
	jr c,la73ch
	ld a,(ix+actor.dpos0)
	and a
	jr nz,la731h
	ld a,(ix+actor.pos1)
	cp 080h
	jp nc,la8bfh
la731h:
	call sub_a803h
	ld a,(ix+actor.timer)
	and a
	ret nz
	jp la7e6h
la73ch:
	ld (ix+actor.state),009h
	ld hl,la75fh
sub_a743h:
	call 04256h
	and 003h
	call lookup_word
	ld (ix+actor.field_18),l
	ld (ix+actor.field_19),h
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_16),a
	ld (ix+actor.timer),008h
	jp 06c4bh
la75fh:
	jr nc,$+26
	jr nc,la7d3h
	xor b
	jr la70eh
	ld (hl),b
sub_a767h:
	call 08079h
	ex de,hl
	ld a,d
	sub 038h
	cp 090h
	ret nc
	ld a,e
	sub 050h
	cp 030h
	ret
sub_a777h:
	ld a,(ix+actor.frame)
	rrca
	and 003h
sub_a77dh:
	ld b,a
	ld a,(ix+actor.kind)
sub_a781h:
	ld hl,0a7adh
	call lookup_word
	ex de,hl
	ld a,b
	ld hl,la79ch
	call 0424eh
	call 08097h
	ex de,hl
	call 080a7h
	ld a,003h
	ld (ix+actor.move),a
	ret
la79ch:
	and h
	and a
	and a
	and a
	xor h
	and a
	xor a
	and a
	call 04442h
	ex de,hl
	ld de,00000h
	ret
	call 04442h
	ld hl,00000h
	ret
	nop
	inc b
	nop
	inc b
	nop
	ld (bc),a
	nop
	inc bc
	add a,b
	inc bc
	add a,b
	ld bc,00380h
	add a,b
	ld (bc),a
	ld a,(ix+actor.field_17)
	dec a
	jp z,la862h
	call sub_a767h
	jp nc,la862h
	ld a,(ix+actor.dpos0)
la7d3h:
	and a
	jr nz,la7deh
	ld a,(ix+actor.pos1)
	cp 090h
	jp nc,la8bfh
la7deh:
	call sub_a803h
	ld a,(ix+actor.timer)
	and a
	ret nz
la7e6h:
	ld a,(ix+actor.frame)
	ld (ix+actor.field_1b),a
	call sub_a8d2h
	ld bc,00c0bh
	ld (ix+actor.timer),b
	ld (ix+actor.move),000h
	ld a,(ix+actor.state)
	ld (ix+actor.field_1a),a
	ld (ix+actor.state),c
	ret
sub_a803h:
	call 086deh
	ld (ix+actor.field_0f),000h
	dec (ix+actor.timer)
	ret z
	ld a,(ix+actor.pos0)
	sub 020h
	cp 0a0h
	jr nc,la82fh
	ld a,(ix+actor.pos1)
	sub 008h
	cp 0b0h
	jr nc,la82fh
	call 090c8h
	ld a,(ix+actor.move)
	rra
	ld a,003h
	jr c,la82dh
	ld a,00ch
la82dh:
	and c
	ret z
la82fh:
	ld (ix+actor.timer),000h
	ld (ix+actor.field_0f),001h
	call 0808bh
	ld a,003h
	jp 08085h
la83fh:
	call sub_a875h
	jr la847h
la844h:
	call sub_a894h
la847h:
	call sub_a777h
	call 04256h
	and 007h
	add a,008h
	ld (ix+actor.timer),a
	ld c,a
	ld a,(ix+actor.kind)
	cp 005h
	ret nz
	ld a,c
	add a,010h
	ld (ix+actor.timer),a
	ret
la862h:
	ld hl,la86dh
	call sub_a743h
	ld (ix+actor.state),00ah
	ret
la86dh:
	ld h,b
	ld c,b
	ld h,b
	ld l,b
	ld a,b
	ld c,b
	ld a,b
	ld l,b
sub_a875h:
	call 04256h
	ld d,a
	ld a,(ix+actor.frame)
	cp 004h
	jr nc,la88ah
	ld a,d
	rra
	ld d,004h
	jr c,la89ch
	ld d,006h
	jr la89ch
la88ah:
	ld a,d
	rra
	ld d,000h
	jr c,la89ch
	ld d,002h
	jr la89ch
sub_a894h:
	call 04256h
	rlca
	rlca
	and 006h
	ld d,a
la89ch:
	call sub_a8b0h
	jr nc,la8ach
	ld a,d
	rrca
	and 003h
	ld hl,la8bbh
	call add_hl_a
	ld d,(hl)
la8ach:
	ld (ix+actor.frame),d
	ret
sub_a8b0h:
	ld a,d
	rrca
	and 003h
	ld b,a
	inc b
	ld a,c
la8b7h:
	rra
	djnz la8b7h
	ret
la8bbh:
	ld (bc),a
	nop
	ld b,004h
la8bfh:
	ld a,(ix+actor.frame)
	and 0feh
	cp 004h
	ld a,006h
	jr z,la8cch
	ld a,004h
la8cch:
	ld (ix+actor.frame),a
	jp sub_a777h
sub_a8d2h:
	call sub_b4e1h
	ld a,b
	add a,a
	add a,008h
	inc a
	ld (ix+actor.frame),a
	ret
	call sub_a8edh
	ret nz
	ld (ix+actor.field_16),001h
	ld (ix+actor.state),008h
	jp sub_a777h
sub_a8edh:
	dec (ix+actor.timer)
	ret z
	ld a,(ix+actor.pos0)
	ld b,(ix+actor.field_18)
	ld (ix+actor.pos0),b
	ld (ix+actor.field_18),a
	ld a,(ix+actor.pos1)
	ld b,(ix+actor.field_19)
	ld (ix+actor.pos1),b
	ld (ix+actor.field_19),a
	ret
	call sub_a8edh
	ret nz
	ld (ix+actor.field_16),001h
	ld (ix+actor.state),007h
	jp sub_a777h
	dec (ix+actor.timer)
	jr z,la92ah
	ld a,(ix+actor.timer)
	and 003h
	ret z
	cp 002h
	ret nz
	jp 09b06h
la92ah:
	ld a,(ix+actor.field_1a)
	ld (ix+actor.state),a
	call 090c8h
	ld a,(ix+actor.field_0f)
	and a
	jp z,la844h
	ld a,(ix+actor.field_1b)
	ld (ix+actor.frame),a
	jp la83fh
	call sub_a638h
	ld a,001h
	ld (busy),a
	ld (ix+actor.timer),018h
	ld de,00100h
	ld a,(ix+actor.pos0)
	cp 040h
	jr c,la968h
	cp 090h
	jr nc,la968h
	ld a,(ix+actor.pos1)
	cp 028h
	jr c,la980h
	cp 098h
	jr nc,la980h
la968h:
	ld (ix+actor.move),002h
	ld b,006h
	ld a,(ix+actor.pos1)
	cp 080h
	jr c,la97ah
	call nc,04442h
	ld b,004h
la97ah:
	ld (ix+actor.frame),b
	jp 08097h
la980h:
	ld (ix+actor.move),001h
	ld b,002h
	ld a,(ix+actor.pos0)
	cp 060h
	jr c,la992h
	call 04442h
	ld b,000h
la992h:
	ld (ix+actor.frame),b
	jp 080a7h
	dec (ix+actor.timer)
	jp nz,086deh
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),020h
	ld (ix+actor.frame),010h
	call sub_a9b9h
	call 06c1bh
	ld hl,06c37h
	call sub_7c85h
	jp sub_a638h
sub_a9b9h:
	ld a,(ix+actor.pos0)
	ld b,a
	sub 040h
	cp 058h
	ret nc
	ld a,(ix+actor.pos1)
	cp 030h
	ld c,018h
	jr c,la9e0h
	cp 048h
	ld c,048h
	jr c,la9e0h
	cp 098h
	ld c,0a8h
	jr nc,la9e0h
	cp 078h
	ret c
	ld a,b
	sub 070h
	cp 010h
	ret nc
la9e0h:
	ld (ix+actor.pos1),c
	ret
	dec (ix+actor.timer)
	ret nz
	call 06bach
	ld (ix+actor.field_11),000h
	ld b,000h
	ld a,(pos0)
	cp 040h
	jr c,la9feh
	inc b
	cp 080h
	jr c,la9feh
	inc b
la9feh:
	ld a,(ix+actor.pos0)
	ld c,000h
	cp 040h
	jr c,laa0dh
	inc c
	cp 080h
	jr c,laa0dh
	inc c
laa0dh:
	ld a,b
	add a,a
	add a,b
	add a,c
	ld hl,laa1dh
	call add_hl_a
	ld e,(hl)
	ld d,002h
	jp la666h
laa1dh:
	ld d,b
	sub b
	ld d,b
	sub b
	djnz laa33h
	ld d,b
	djnz $+82
	ld c,020h
	call sub_a675h
	ret nc
	ld (ix+actor.timer),010h
	inc (ix+actor.frame)
laa33h:
	jp 06c1bh
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (busy),a
	ld (ix+actor.state),020h
	ret
	ld de,0d8a0h
	ld a,(de)
	and a
	ret z
	dec a
	call dispatch_a          ; word table follows

jt_aa4d_start:
	defw 0aa90h
	defw 0aafbh
	defw 0ab95h
	defw 0aa7bh
	defw 0aa59h
	defw 0aa64h
jt_aa4d_end:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	ld (hl),010h
	dec hl
	inc (hl)
	jp call_a000_0b
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	dec hl
	ld (hl),000h
	ld c,028h
	ld de,06070h
	call 07ac0h
	ld a,001h
	ld (0d4ebh),a
	jp 06c3bh
	ex de,hl
	inc (hl)
	inc hl
	ld (hl),010h
	ld ix,0d800h
	ld (ix+actor.kind),00bh
	call 08c65h
	ld (ix+actor.kind),000h
	ret
	ex de,hl
	inc (hl)
	inc hl
	ld (hl),040h
	inc hl
	xor a
	ld (hl),a
	ld (0d8ach),a
	ld hl,0d800h
	ld bc,0007fh
	call fill_byte
	ld hl,0d7d6h
	set 5,(hl)
	ld hl,laaefh
	ld ix,0d800h
	ld bc,00400h
laab3h:
	ld (ix+actor.kind),00bh
	ld a,(hl)
	ld (ix+actor.pos0),a
	inc hl
	ld a,(hl)
	ld (ix+actor.pos1),a
	inc hl
	ld a,(hl)
	ld (ix+actor.frame),a
	inc hl
	ld (ix+actor.field_1a),c
	ld de,(cell0)
	ld (ix+actor.cell0),e
	ld (ix+actor.cell1),d
	ld (ix+actor.field_10),020h
	ld de,00020h
	add ix,de
	inc c
	djnz laab3h
	xor a
	ld (0d800h),a
	ld (0d820h),a
	ld (0d840h),a
	ld (0d860h),a
	jp 05019h
laaefh:
	inc e
	ld h,b
	add hl,bc
	or b
	ld h,b
	ex af,af'
	ld (hl),b
	inc h
	dec bc
	ld (hl),b
	sbc a,h
	ld a,(bc)
	ld hl,06bcch
	call 086d5h
	ld de,0d8ach
	ld a,(de)
	call dispatch_a          ; word table follows

jt_ab08_start:
	defw 0ab18h
	defw 0ab23h
	defw 0ab32h
	defw 0ab4ah
	defw 0ab53h
	defw 0ab68h
	defw 0ab74h
	defw 0ab80h
jt_ab08_end:
	ex de,hl
	ld a,001h
	ld (busy),a
	inc (hl)
	inc hl
	ld (hl),020h
	ret
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	ld (hl),040h
	dec hl
	inc (hl)
	call 06b95h
	xor a
	jp 079e9h
	push de
	call 079f1h
	pop hl
	inc hl
	dec (hl)
	ret nz
	ld (hl),020h
	dec hl
	inc (hl)
	ld a,001h
	ld (0e25ah),a
	call 079fah
	xor a
	jp 06250h
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	dec hl
	inc (hl)
	jp 06bd0h
	xor a
	ld (0e25ah),a
	ex de,hl
	inc (hl)
	inc hl
	ld (hl),008h
	ld a,00bh
	ld (0d820h),a
	ld (0d840h),a
	ld (0d860h),a
	ret
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	dec hl
	inc (hl)
	ld de,00810h
	jp sub_61ceh
	call sub_6247h
	ret nz
	call sub_79c7h
	ld hl,0d8ach
	inc (hl)
	ret
	ld a,003h
	ld (0d8a0h),a
	xor a
	ld (busy),a
	ld a,00bh
	ld (0d800h),a
	ld ix,0d800h
	jp 08685h
	push de
	call sub_abd6h
	pop hl
	ret z
	dec c
	jr nz,laba2h
	inc de
	ld a,(de)
	and a
	ret nz
laba2h:
	inc hl
	dec (hl)
	ret nz
	ld (hl),004h
	inc hl
	inc (hl)
	ld a,(hl)
	and 01fh
	jr z,lac01h
	call 08079h
	ex de,hl
	ld hl,0d800h
	ld bc,00400h
labb8h:
	push bc
	push hl
	ld a,(hl)
	and a
	jr z,labcch
	inc hl
	ld a,(hl)
	and a
	jr nz,labcch
	push hl
	call sub_abe3h
	pop hl
	jr nc,labcch
	ld (hl),001h
labcch:
	pop hl
	ld bc,00020h
	add hl,bc
	pop bc
	inc c
	djnz labb8h
	ret
sub_abd6h:
	call 08751h
	ld a,c
	and a
	ret nz
	ld a,004h
	ld (0d8a0h),a
	xor a
	ret
sub_abe3h:
	ld a,c
	call dispatch_a          ; word table follows

jt_abe7_start:
	defw 0abefh
	defw 0abf4h
	defw 0abf8h
	defw 0abfdh
jt_abe7_end:
	ld a,e
	cp 060h
	ccf
	ret
	ld a,e
	cp 080h
	ret
	ld a,d
	cp 050h
	ccf
	ret
	ld a,d
	cp 070h
	ret
lac01h:
	ld ix,0d800h
	ld b,004h
lac07h:
	ld a,(ix+actor.kind)
	and a
	jr z,lac17h
	ld a,(ix+actor.state)
	sub 003h
	cp 002h
	call c,08759h
lac17h:
	ld de,00020h
	add ix,de
	djnz lac07h
	ret
	ld a,(gfx_id)
	cp 029h
	jp nz,086a4h
	ld hl,06bcch
	call 086d5h
	ld a,(ix+actor.state)
	ld hl,lac48h
	call 0424eh
	call 08082h
	ld a,(screen_id)
	cp 002h
	ret c
	ld a,(ix+actor.state)
	cp 00fh
	ret nc
	jp 08671h
lac48h:
	ld l,(hl)
	xor h
	sub l
	xor h
	pop bc
	xor h
	rst 18h
	xor h
	defb 0fdh,0ach ;xor iyh
	dec c
	xor l
	add hl,de
	xor l
	sub l
	xor h
	pop bc
	xor h
	cpl
	xor l
	ld d,d
	xor l
	ld (hl),h
	xor l
	add a,h
	xor l
	exx
	xor l
	call p,032aeh
	xor a
	ld e,c
	xor a
	add a,(hl)
	xor a
	sub b
	xor a
	ld a,(screen_id)
	cp 002h
	ret c
	ld a,001h
	ld (busy),a
	inc a
	call sub_aecbh
	ld hl,0d7d1h
	set 0,(hl)
	call 086c2h
	jp lad80h
sub_ac88h:
	call 086deh
	ret nz
	call 08100h
	jp z,06c63h
	jp 06c67h
	call sub_ac88h
	ld l,007h
	ld e,064h
	ld b,001h
lac9eh:
	ld h,(ix+actor.cell1)
	ld d,(ix+actor.pos1)
	call sub_acabh
	ret nc
	jp lad80h
sub_acabh:
	exx
	call sub_ae5ch
	exx
	ld a,h
	cp l
	jr nz,lacbfh
	ld a,d
	sub e
	cp 008h
	ret nc
	ld a,b
	call sub_aecbh
	scf
	ret
lacbfh:
	or a
	ret
	call sub_ac88h
	ld h,(ix+actor.cell0)
	ld l,002h
	ld d,(ix+actor.pos0)
	ld e,038h
	ld b,001h
	call sub_acabh
	ret nc
	ld (ix+actor.move),000h
	ld (ix+actor.timer),010h
	jp lad80h
	ld a,(ix+actor.timer)
	and a
	jr z,lacefh
	dec (ix+actor.timer)
	ret nz
	ld de,00350h
	jp sub_61ceh
lacefh:
	call sub_6247h
	ret nz
	call sub_79c7h
	ld (ix+actor.move),003h
	jp lad80h
	call sub_ac88h
	ld a,(ix+actor.pos0)
	cp 070h
	ret c
	ld a,003h
	call sub_aecbh
	jr lad80h
	call sub_ac88h
	ld l,008h
	ld e,064h
	ld b,000h
	jp lac9eh
	call sub_ac88h
	ld l,003h
	ld e,064h
	ld b,002h
	ld h,(ix+actor.cell0)
	ld d,(ix+actor.pos0)
	call sub_acabh
	ret nc
	jp lad80h
	ld a,(ix+actor.timer)
	and a
	jr z,lad3fh
	dec (ix+actor.timer)
	ret nz
	ld de,00450h
	jp sub_61ceh
lad3fh:
	call sub_6247h
	ret nz
	call sub_79c7h
	call 06a87h
	ld de,00550h
lad4ch:
	call sub_61ceh
	jp lad80h
	call sub_6247h
	ret nz
	call sub_79c7h
	call 08685h
	xor a
	ld (0cac8h),a
	inc a
	ld (0dff0h),a
	ld (0cae0h),a
	ld (0cae2h),a
	ld a,010h
	ld (0dff2h),a
	call 07a8dh
	jr lad80h
	ld (ix+actor.field_16),001h
	ld a,003h
	call sub_aecbh
	call expand_actor
lad80h:
	inc (ix+actor.state)
	ret
	call sub_adb2h
	ld a,b
	and a
	jr nz,lad98h
	ld hl,0d8a3h
	ld (hl),001h
	push hl
	call sub_adach
	pop hl
	ld (hl),000h
	ret
lad98h:
	ld a,b
	ld hl,ladcfh
	call lookup_word
	ld (ix+actor.field_19),l
	ld (ix+actor.field_1a),h
	ld (ix+actor.state),00dh
	jp lae9eh
sub_adach:
	call sub_ac88h
	jp lb125h
sub_adb2h:
	ld b,000h
	ld a,(cell1)
	cp (ix+actor.cell1)
	jr nz,ladc3h
	cp 008h
	ld b,003h
	ret z
	inc b
	ret
ladc3h:
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
	cp 002h
	ld b,001h
	ret z
ladcfh:
	inc b
	ret
	nop
	ld l,(hl)
	ret nz
	ld l,(hl)
	ld l,(hl)
	nop
	ld l,(hl)
	ret nz
	call sub_ae5ch
	jp nc,lad80h
	call sub_ac88h
	ld a,(ix+actor.field_1b)
	call sub_ae36h
	jr c,lae11h
	ld a,(ix+actor.field_1b)
	cp 002h
	jr c,lae06h
	ld a,(ix+actor.cell0)
	cp 007h
	ld b,03ch
	jr z,ladfch
	ld b,06ch
ladfch:
	ld a,(ix+actor.pos1)
	sub b
	cp 008h
	ret nc
	jp lae9eh
lae06h:
	ld a,(ix+actor.pos0)
	sub 06eh
	cp 008h
	ret nc
	jp lae9eh
lae11h:
	ld a,(ix+actor.field_1b)
	cp 002h
	jr c,lae27h
	ld a,(ix+actor.pos0)
	sub (ix+actor.field_19)
	ld a,000h
	jp nc,sub_aecbh
	inc a
	jp sub_aecbh
lae27h:
	ld a,(ix+actor.pos1)
	sub (ix+actor.field_1a)
	ld a,002h
	jp nc,sub_aecbh
	inc a
	jp sub_aecbh
sub_ae36h:
	ld de,lae54h
	ld hl,0d8a3h
	ld (hl),001h
	push hl
	ex de,hl
	call lookup_word
	ld a,(ix+actor.pos0)
	add a,l
	ld l,a
	ld a,(ix+actor.pos1)
	add a,h
	ld h,a
	call map_blocked
	pop hl
	ld (hl),000h
	ret
lae54h:
	ret p
	nop
	ex af,af'
	nop
	nop
	push af
	nop
	inc c
sub_ae5ch:
	ld de,020c1h
	ld hl,008b9h
	call sub_ae6bh
	ret c
	call expand_actor
	or a
	ret
sub_ae6bh:
	ld a,(ix+actor.pos0)
	cp d
	jr c,lae84h
	cp e
	jr nc,lae8dh
	ld a,(ix+actor.pos1)
	cp h
	jr c,lae95h
	cp l
	ret c
	inc (ix+actor.cell1)
	ld (ix+actor.pos1),h
	jr lae9ch
lae84h:
	inc (ix+actor.cell0)
	dec e
	ld (ix+actor.pos0),e
	jr lae9ch
lae8dh:
	dec (ix+actor.cell0)
	ld (ix+actor.pos0),d
	jr lae9ch
lae95h:
	dec (ix+actor.cell1)
	dec l
	ld (ix+actor.pos1),l
lae9ch:
	or a
	ret
lae9eh:
	ld de,00000h
	ld a,(ix+actor.pos0)
	sub (ix+actor.field_19)
	jr nc,laeach
	inc d
	neg
laeach:
	ld b,a
	ld a,(ix+actor.pos1)
	sub (ix+actor.field_1a)
	jr nc,laeb8h
	inc e
	neg
laeb8h:
	cp b
	jr nc,laec4h
	ld a,d
	and a
	ld a,000h
	jr z,sub_aecbh
	inc a
	jr sub_aecbh
laec4h:
	ld a,e
	and a
	ld a,002h
	jr z,sub_aecbh
	inc a
sub_aecbh:
	ld (ix+actor.field_1b),a
	ld b,a
	add a,a
	ld (ix+actor.frame),a
	ld a,b
	ld hl,laeech
	call lookup_word
	xor a
	ld (ix+actor.dpos0),l
	ld (ix+actor.dpos0_frac),a
	ld (ix+actor.dpos1),h
	ld (ix+actor.dpos1_frac),a
	ld (ix+actor.move),003h
	ret
laeech:
	jp m,00600h
	nop
	nop
	jp m,00600h
	call sub_ac88h
	call sub_adb2h
	ld a,b
	and a
	jp nz,lad98h
	ld d,(ix+actor.pos0)
	ld e,(ix+actor.pos1)
	ld a,(ix+actor.field_1b)
	ld hl,laf18h
	call 0424eh
	ret nc
	xor a
	ld (busy),a
	ld (ix+actor.state),00ch
	ret
laf18h:
	jr nz,$-79
	inc h
	xor a
	add hl,hl
	xor a
	dec l
	xor a
	ld a,d
	cp 070h
	ret
	ld a,d
	cp 070h
	ccf
	ret
	ld a,e
	cp 070h
	ret
	ld a,e
	cp 070h
	ccf
	ret
	ld (ix+actor.frame),008h
	xor a
	ld (ix+actor.move),a
	ld (0dff0h),a
	inc a
	ld (0e258h),a
	ld (0d4f2h),a
	inc a
	ld (0cae0h),a
	call 07a0ah
	call 06c1bh
	ld (ix+actor.pos0),080h
	ld (ix+actor.pos1),060h
	jp lad80h
	call 08100h
	ret nz
	ld a,(pos1)
	sub (ix+actor.pos1)
	jr nc,laf67h
	neg
laf67h:
	cp 020h
	ret nc
	ld a,(pos0)
	add a,028h
	sub (ix+actor.pos0)
	cp 050h
	ret nc
	ld a,001h
	ld (busy),a
	ld hl,06bach
	call sub_7c85h
	ld de,00610h
	jp lad4ch
	call sub_6247h
	ret nz
	call sub_79c7h
	jp lad80h
	ld (ix+actor.state),020h
	xor a
	ld (0d4f2h),a
	ld a,(screen_id)
	cp 002h
	ret nz
	ld a,002h
	ld (0d500h),a
	ret
	ld a,(0ca77h)
	and a
	jp nz,086a4h
	ld hl,0d8a7h
	ld a,(hl)
	and a
	jp z,lafcbh
	cp 002h
	jr nz,lafbdh
	dec (hl)
	call sub_b161h
	jr lafc5h
lafbdh:
	ld a,(edge_id)
	and a
	jr z,lafc5h
	ld (hl),002h
lafc5h:
	ld a,(ix+actor.field_18)
	and a
	jr nz,lafe6h
lafcbh:
	ld a,(ix+actor.field_1f)
	and a
	jr z,lafdah
	dec (ix+actor.field_1f)
	jr nz,lafdah
	ld (ix+actor.field_16),001h
lafdah:
	ld a,(ix+actor.state)
	ld hl,lb032h
	call 0424eh
	call 08082h
lafe6h:
	ld a,(ix+actor.state)
	sub 003h
	cp 004h
	call c,08671h
	ld a,(ix+actor.state)
	cp 009h
	jp nc,08728h
	ld a,(ix+actor.field_18)
	and a
	jp z,08728h
	call sub_b020h
	dec (ix+actor.field_18)
	call z,sub_b00bh
	jp 08739h
sub_b00bh:
	ld (ix+actor.field_1f),008h
	ld (ix+actor.field_16),000h
	ld a,(ix+actor.field_15)
	ld (ix+actor.move),a
	ld a,(ix+actor.field_1d)
	ld (ix+actor.frame),a
	ret
sub_b020h:
	ld b,(ix+actor.field_1d)
	ld a,(ix+actor.field_18)
	sub 002h
	cp 003h
	jr nc,lb02dh
	inc b
lb02dh:
	ld a,b
	ld (ix+actor.frame),a
	ret
lb032h:
	ld b,b
	or b
	ld e,e
	or b
	add a,b
	or b
	adc a,l
	or b
	ld (bc),a
	or c
	sbc a,a
	or c
	ld a,l
	or d
	ld (ix+actor.timer),030h
	ld a,001h
	ld (busy),a
	ld hl,0d7d7h
	set 1,(hl)
	ld hl,00000h
	ld (stub_ptr),hl
	xor a
	call 079e9h
	jp lb0b5h
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 020h
	ret nc
	call 079f1h
	ld a,(ix+actor.timer)
	and a
	ret nz
	call 079fah
	call 06b95h
	ld a,001h
	ld (0d8a7h),a
	ld (0e25ah),a
	call 06250h
	jp lb0b5h
	xor a
	ld (0e25ah),a
	ld (busy),a
	call 08685h
	jp lb0b5h
	call sub_b0cbh
	ld a,(ix+actor.field_1f)
	and a
	jr nz,lb09ah
	ld (ix+actor.field_16),001h
lb09ah:
	ld (ix+actor.wait),010h
	call sub_b161h
	ld a,(ix+actor.field_1b)
	and a
	jr nz,lb0b9h
	call 04256h
	and 007h
	ld (ix+actor.frame),a
	call sub_a777h
	call sub_b29dh
lb0b5h:
	inc (ix+actor.state)
	ret
lb0b9h:
	call 05955h
lb0bch:
	ld a,(ix+actor.field_1b)
	dec a
	add a,a
	ld (ix+actor.frame),a
	ld (ix+actor.state),005h
	jp sub_a777h
sub_b0cbh:
	call 04256h
	and 03fh
	add a,030h
	ld (ix+actor.field_1e),a
	ret
sub_b0d6h:
	dec (ix+actor.field_1e)
	jr z,sub_b0cbh
	ld a,(ix+actor.field_1e)
	cp 018h
	ret c
	ld a,(tick)
	and 003h
	ret nz
	ld a,(ix+actor.cell0)
	dec a
	add a,a
	ld b,a
	ld a,(ix+actor.cell1)
	sub 007h
	add a,b
	ld hl,lb0fah
	call lookup_word
	jp (hl)
lb0fah:
	ld b,06bh
	ld c,06bh
	sub e
	ld l,h
	ld a,(bc)
	ld l,e
	call sub_b0d6h
	ld a,(ix+actor.field_1b)
	and a
	jr nz,lb0bch
	call lb125h
	dec (ix+actor.wait)
	ret nz
	call 08100h
	jp nz,lb295h
	ld (ix+actor.move),000h
	ld (ix+actor.wait),018h
	ld (ix+actor.state),006h
	ret
lb125h:
	call sub_a803h
	ld a,(ix+actor.kind)
	cp 005h
	jr nz,lb137h
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+actor.frame),a
lb137h:
	ld a,(ix+actor.pos0)
	sub 018h
	cp 0a0h
	jr nc,lb159h
	ld a,(ix+actor.pos1)
	sub 008h
	cp 0b0h
	jr nc,lb159h
	call 090c8h
	ld a,c
	and a
	jp nz,la844h
	ld a,(ix+actor.timer)
	and a
	ret nz
	jp la83fh
lb159h:
	call 0808bh
	ld (ix+actor.timer),010h
	ret
sub_b161h:
	ld h,000h
	ld c,(ix+actor.cell0)
	ld b,(ix+actor.cell1)
	ld de,(cell0)
	ld a,e
	cp c
	jr z,lb177h
	call nc,sub_b196h
	call c,sub_b199h
lb177h:
	ld a,d
	cp b
	jr z,lb181h
	call c,sub_b19ch
	call nc,sub_b193h
lb181h:
	ld a,h
	and a
	ld bc,00300h
	jr z,lb18fh
	inc c
lb189h:
	rra
	jr c,lb18fh
	inc c
	djnz lb189h
lb18fh:
	ld (ix+actor.field_1b),c
	ret
sub_b193h:
	set 3,h
	ret
sub_b196h:
	set 0,h
	ret
sub_b199h:
	set 1,h
	ret
sub_b19ch:
	set 2,h
	ret
	call sub_b0d6h
	ld a,(ix+actor.field_1b)
	and a
	jp z,lb295h
	ld a,(ix+actor.pos0)
	sub 018h
	cp 0a7h
	jp nc,lb247h
	ld a,(ix+actor.pos1)
	sub 008h
	cp 0b0h
	jp nc,lb25eh
	ld a,(ix+actor.dpos0)
	and a
	ld a,(ix+actor.field_1b)
	jr z,lb1edh
	cp 003h
	jr c,lb213h
	ld a,(ix+actor.cell0)
	dec a
	ld c,048h
	jr z,lb1d4h
	ld c,068h
lb1d4h:
	ld a,(ix+actor.pos0)
	sub c
	cp 010h
	jr nc,lb213h
	ld a,(ix+actor.cell1)
	cp 007h
	ld a,006h
	jr z,lb1e7h
	ld a,004h
lb1e7h:
	ld (ix+actor.frame),a
	jp sub_a777h
lb1edh:
	cp 003h
	jr nc,lb213h
	ld a,(ix+actor.cell1)
	cp 007h
	ld bc,08c08h
	jr z,lb1fdh
	ld b,02ch
lb1fdh:
	ld a,(ix+actor.pos1)
	sub b
	cp c
	jr nc,lb213h
	ld a,(ix+actor.cell0)
	dec a
	ld a,002h
	jr nz,lb20dh
	xor a
lb20dh:
	ld (ix+actor.frame),a
	jp sub_a777h
lb213h:
	ld hl,0d8a3h
	ld (hl),001h
	push hl
	call 090c8h
	pop hl
	ld (hl),000h
	ld a,c
	and a
	ret z
	ld a,(ix+actor.dpos0)
	and a
	ld a,003h
	ld d,(ix+actor.pos1)
	ld e,003h
	jr nz,lb236h
	ld a,00ch
	ld d,(ix+actor.pos0)
	ld e,001h
lb236h:
	and c
	ret z
	ld a,d
	cp 060h
	jr nc,lb23eh
	inc e
lb23eh:
	ld a,e
	dec a
	add a,a
	ld (ix+actor.frame),a
	jp sub_a777h
lb247h:
	ld a,(ix+actor.dpos0)
	rla
	jr c,lb254h
	dec (ix+actor.cell0)
	ld a,021h
	jr lb259h
lb254h:
	inc (ix+actor.cell0)
	ld a,0bfh
lb259h:
	ld (ix+actor.pos0),a
	jr lb273h
lb25eh:
	ld a,(ix+actor.dpos1)
	rla
	jr c,lb26bh
	inc (ix+actor.cell1)
	ld a,00ah
	jr lb270h
lb26bh:
	dec (ix+actor.cell1)
	ld a,0b6h
lb270h:
	ld (ix+actor.pos1),a
lb273h:
	ld (ix+actor.timer),020h
	call 05955h
	jp sub_b161h
	ld a,(ix+actor.field_18)
	and a
	ret nz
	call 08100h
	jr nz,lb295h
	ld a,(ix+actor.wait)
	dec (ix+actor.wait)
	jr z,lb295h
	and 003h
	ret nz
	jp 09b40h
lb295h:
	ld (ix+actor.state),003h
	ld (ix+actor.move),003h
sub_b29dh:
	call 04256h
	and 01fh
	add a,010h
	ld (ix+actor.wait),a
	ret
sub_b2a8h:
	call 08079h
	ld (ix+actor.field_18),l
	ld (ix+actor.field_19),h
	ret
	call sub_b2d8h
	jp nc,086a4h
	ld hl,06bcch
	call 086d5h
	ld a,(ix+actor.state)
	ld hl,lb2e8h
	call 0424eh
	call 08082h
	jp 08671h
	call 08728h
	ld a,(ix+actor.field_14)
	and a
	jp z,0873ch
	ret
sub_b2d8h:
	ld a,(cell0)
	sub 004h
	cp 002h
	ret nc
	ld a,(cell1)
	sub 004h
	cp 002h
	ret
lb2e8h:
	ret m
	or d
	inc d
	or e
	ld c,(hl)
	or e
	ld e,a
	or e
	adc a,c
	or e
	inc b
	or l
	dec (hl)
	or l
	ld b,(hl)
	or l
	ld a,001h
	ld (busy),a
	ld (ix+actor.frame),008h
	ld hl,0d7d6h
	set 1,(hl)
	ld (ix+actor.move),a
	ld (ix+actor.dpos0),002h
	call 086c2h
lb310h:
	inc (ix+actor.state)
	ret
	call sub_b3e3h
	call sub_b341h
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
	ld a,(ix+actor.pos0)
	cp 018h
	call nc,sub_b33ch
	cp 030h
	ret c
	ld (ix+actor.move),000h
	ld (ix+actor.frame),001h
	ld de,00c50h
	call sub_61ceh
	jr lb310h
sub_b33ch:
	ld (ix+actor.field_14),000h
	ret
sub_b341h:
	ld de,010c1h
	ld hl,00cb5h
lb347h:
	call sub_ae6bh
	ret c
	jp 05955h
	call sub_6247h
	ld a,(0e220h)
	and a
	ret nz
	xor a
	ld (busy),a
	call sub_79c7h
	jr lb310h
	ld a,001h
	ld (ix+actor.field_16),a
	call sub_a77dh
	ld (ix+actor.move),001h
	call lb310h
	call 05955h
	call 08685h
sub_b374h:
	ld a,(ix+actor.kind)
	cp 00ah
	ld b,010h
	jr nz,lb37fh
	ld b,004h
lb37fh:
	call 04256h
	and 00fh
	add a,b
	ld (ix+actor.timer),a
	ret
	call sub_b46ch
	jp c,lb43bh
	call sub_b3e3h
	call sub_b49ch
	ld a,(ix+actor.frame)
	cp 002h
	ld a,003h
	jr c,lb3a0h
	ld a,00ch
lb3a0h:
	and c
	jr nz,lb407h
	dec (ix+actor.timer)
	jr z,lb407h
	call sub_b42dh
	call sub_b341h
	dec (ix+actor.wait)
	jr z,lb3f5h
	ld a,(ix+actor.wait)
	cp 010h
	ret nz
	ld a,(ix+actor.field_14)
	and a
	ret z
lb3beh:
	call sub_b563h
	ld a,001h
lb3c3h:
	ld (ix+actor.field_1e),a
	ld a,(ix+actor.frame)
	ld (ix+actor.field_1d),a
	ld (ix+actor.frame),008h
	ld (ix+actor.move),000h
	ld (ix+actor.timer),004h
	ld (ix+actor.state),007h
	ret
lb3ddh:
	xor a
	ld (ix+actor.field_14),a
	jr lb3c3h
sub_b3e3h:
	call 08100h
	ret nz
	ld a,(ix+actor.field_14)
	and a
	ret nz
	ld a,(tick)
	and 003h
	ret nz
	jp 06a73h
lb3f5h:
	call 04256h
	and 01fh
	add a,010h
	ld (ix+actor.wait),a
lb3ffh:
	ld a,(ix+actor.field_14)
	and a
	jr z,lb3beh
	jr lb3ddh
lb407h:
	call sub_b374h
	ld a,(0cb31h)
	and a
	jr z,lb41eh
	call 04256h
	and 003h
	ld b,a
	call sub_b4ach
	call sub_b426h
	jr lb3beh
lb41eh:
	call sub_b4a9h
	call sub_b426h
	jr lb3ffh
sub_b426h:
	ld (ix+actor.frame),c
	ld a,c
	jp sub_a77dh
sub_b42dh:
	ld a,(tick)
	and 004h
	ld a,0ffh
	jr z,lb437h
	xor a
lb437h:
	ld (ix+actor.field_13),a
	ret
lb43bh:
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),020h
	call lb310h
	call sub_b450h
	ld a,(ix+actor.field_14)
	and a
	ret z
	jr lb3ddh
sub_b450h:
	call sub_b4f8h
	add a,010h
	rlca
	rlca
	rlca
	and 007h
	ld hl,lb464h
	call lookup_byte
	ld (ix+actor.frame),a
	ret
lb464h:
	inc bc
	rlca
	ld bc,00206h
	inc b
	nop
	dec b
sub_b46ch:
	ld a,(ix+actor.field_1b)
	and a
	jr z,lb477h
	dec (ix+actor.field_1b)
	jr lb49ah
lb477h:
	call 08100h
	jr nz,lb49ah
	ld a,(0cb31h)
	and a
	ret nz
	call 08079h
	ld a,l
	sub (ix+actor.pos0)
	jr nc,lb48ch
	neg
lb48ch:
	cp 060h
	ret nc
	ld a,h
	sub (ix+actor.pos1)
	jr nc,lb497h
	neg
lb497h:
	cp 060h
	ret
lb49ah:
	or a
	ret
sub_b49ch:
	ld hl,0d8a3h
	ld (hl),001h
	push hl
	call 090c8h
	pop hl
	ld (hl),000h
	ret
sub_b4a9h:
	call sub_b4cah
sub_b4ach:
	push bc
	call sub_b49ch
	ld a,c
	pop bc
	ld c,b
	inc b
lb4b4h:
	rra
	djnz lb4b4h
	ret nc
	ld a,c
	add a,002h
	and 003h
	ld b,a
	ld a,r
	rra
	jr c,sub_b4ach
	rr b
	ccf
	rl b
	jr sub_b4ach
sub_b4cah:
	ld a,(cell0)
	cp (ix+actor.cell0)
	jr z,lb4d7h
	ld b,001h
	ret c
	dec b
	ret
lb4d7h:
	call 08107h
	jr z,sub_b4e1h
	ld b,002h
	ret c
	inc b
	ret
sub_b4e1h:
	call sub_b4f8h
	ld b,003h
	cp 020h
	ret c
	cp 0e0h
	ret nc
	ld b,001h
	cp 060h
	ret c
	inc b
	cp 0a0h
	ret c
	ld b,000h
	ret
sub_b4f8h:
	ld d,(ix+actor.pos1)
	ld e,(ix+actor.pos0)
	call 08079h
	jp 079d1h
	call 08100h
	jr nz,lb53fh
	dec (ix+actor.timer)
	jr z,lb52fh
	call sub_b46ch
	jr nc,lb528h
	ld a,(ix+actor.field_17)
	and a
	jr nz,lb52fh
	call sub_b450h
	call sub_b2a8h
lb51fh:
	ld a,(tick)
	and 003h
	ret nz
	jp 09b19h
lb528h:
	ld (ix+actor.timer),020h
	jp lb310h
lb52fh:
	ld (ix+actor.field_1b),010h
	jr lb53fh
	call 08100h
	jr nz,lb53fh
	dec (ix+actor.timer)
	jr nz,lb51fh
lb53fh:
	ld (ix+actor.state),004h
	jp lb41eh
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.move),003h
	ld a,(ix+actor.field_1d)
	ld (ix+actor.frame),a
	ld (ix+actor.state),004h
	ld a,(ix+actor.field_1e)
	and a
	jr z,sub_b563h
	ld (ix+actor.field_14),001h
	ret
sub_b563h:
	call 08100h
	ret nz
	jp 06cd2h
	ld a,(ix+actor.state)
	cp 005h
	ret c
	jp 08739h
	ld a,(0d8a9h)
	and a
	ret z
	ld hl,06bcch
	call 086d5h
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(ix+actor.state)
	ld hl,lb58fh
	call 0424eh
	jp 08082h
lb58fh:
	or l
	or l
	ret z
	or l
	ex (sp),hl
	or l
	call nc,008b5h
	or (hl)
	inc (hl)
	or (hl)
	ld c,c
	or (hl)
	sbc a,e
	or (hl)
	ret c
	or (hl)
	ld h,c
	or a
	sub a
	or a
	add a,0b7h
	pop hl
	or a
	ld de,01db8h
	cp b
	add a,d
	cp b
	jp pe,00ab8h
	cp c
	ld a,(de)
	cp c
	ld a,(0d6b0h)
	and a
	ret z
	call l6ca6h
	ld (ix+actor.timer),008h
	ld a,001h
	ld (busy),a
	jr lb5dfh
	ld a,(ix+actor.timer)
	and a
	jr z,lb5d4h
	dec (ix+actor.timer)
	ret nz
	jr lb5f0h
lb5d4h:
	call sub_b5f6h
	ret nz
	ld (busy),a
	inc a
	ld (0d509h),a
lb5dfh:
	inc (ix+actor.state)
	ret
	ld a,(screen_id)
	dec a
	ret nz
	ld a,001h
	ld (busy),a
	call lb5dfh
lb5f0h:
	ld de,01110h
	jp sub_61ceh
sub_b5f6h:
	call sub_6247h
	ret nz
	call sub_79c7h
	xor a
	ret
sub_b5ffh:
	call sub_6247h
	ret nz
	call 079c4h
	xor a
	ret
	ld a,(screen_id)
	cp 006h
	ret nz
	ld (ix+actor.frame),004h
	ld a,001h
	ld (busy),a
	ld (ix+actor.field_16),a
	ld hl,0d7dah
	set 7,(hl)
	ld (ix+actor.timer),020h
	ld (ix+actor.move),002h
	ld (ix+actor.dpos1),0ffh
	ld (ix+actor.dpos1_frac),000h
	call 06bd0h
	jr lb5dfh
	call 086deh
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.move),000h
	ld (ix+actor.frame),002h
	ld (ix+actor.timer),020h
	jr lb5dfh
	ld a,(ix+actor.timer)
	and a
	jr z,lb659h
	dec (ix+actor.timer)
	ret nz
	ld de,0126ch
	jp 061d3h
lb659h:
	call sub_b5ffh
	ret nz
	call 07a9bh
	ld a,00ah
	call 07a9bh
	ld hl,00000h
	ld de,00000h
	ld bc,0c0c0h
	call hmmm_to_other
	ld a,(vram_page)
	call clear_c0
	call vdp_wait
	call 07ab8h
	ld de,02020h
	xor a
	ld b,a
	call 07aa0h
	ld de,08020h
	ld a,00ah
	ld b,001h
	call 07aa0h
	call sprites_off
	ld de,00770h
	call 061d3h
	jp lb5dfh
	call 07aa8h
	call sub_b5ffh
	ret nz
	call screen_off
	xor a
	ld (busy),a
	ld (ix+actor.field_0f),a
	call 07ab0h
	ld a,001h
	call 07ab0h
	call 07a1fh
	ld hl,00000h
	ld de,00000h
	ld bc,0c0c0h
	call hmmm_from_other
	call vdp_wait
	call screen_on
	call 05955h
	call sub_b374h
	call sub_a777h
	call 08685h
	jp lb5dfh
	call sub_b73dh
	jp nc,lb736h
	call 086deh
	call sub_b49ch
	ld a,(ix+actor.frame)
	rrca
	and 003h
	inc a
	ld b,a
lb6ech:
	rr c
	djnz lb6ech
	jr c,lb700h
	dec (ix+actor.timer)
	jr z,lb700h
	ld de,020c1h
	ld hl,008b9h
	jp lb347h
lb700h:
	call sub_b728h
	call 08100h
	ret nz
	inc (ix+actor.field_0f)
	ld a,(ix+actor.field_0f)
	and 003h
	ret nz
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_18),a
	ld (ix+actor.timer),020h
	ld (ix+actor.state),00ah
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+actor.field_1b),a
	ret
sub_b728h:
	call sub_b4a9h
	ld a,c
	add a,a
	ld (ix+actor.frame),a
sub_b730h:
	call sub_b374h
	jp sub_a777h
lb736h:
	ld (ix+actor.move),000h
	jp lb5dfh
sub_b73dh:
	call 08100h
	jr nz,lb74fh
	ld a,(ix+actor.frame)
	ld hl,lb751h
	call add_hl_a
	ld b,(hl)
	jp 084a4h
lb74fh:
	scf
	ret
lb751h:
	ld b,006h
	ld (bc),a
	ld (bc),a
	inc b
	inc b
	nop
	nop
	dec b
	rlca
	inc bc
	ld bc,00305h
	ld bc,0dd07h
	ld a,(hl)
	rla
	and a
	jr z,lb781h
lb767h:
	ld a,(ix+actor.frame)
	and 007h
	ld b,004h
	cp b
	jr c,lb773h
	ld b,000h
lb773h:
	call 04256h
	and 002h
	add a,b
	ld (ix+actor.frame),a
	call sub_b730h
	jr lb78fh
lb781h:
	call sub_b73dh
	jr c,lb78fh
	ld a,(tick)
	and 003h
	ret nz
	jp 09b0dh
lb78fh:
	ld (ix+actor.move),003h
	dec (ix+actor.state)
	ret
	ld a,(ix+actor.field_17)
	and a
	jr nz,lb767h
	call sub_b73dh
	jr nc,lb736h
	dec (ix+actor.timer)
	jr z,lb7dah
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	ld a,(ix+actor.field_18)
	inc (ix+actor.field_18)
	rra
	ld b,000h
	jr nc,lb7beh
	rra
	ld b,008h
	jr nc,lb7beh
	inc b
lb7beh:
	ld a,(ix+actor.field_1b)
	add a,b
	ld (ix+actor.frame),a
	ret
	ld a,(ix+actor.field_17)
	and a
	jr nz,lb767h
	call sub_b73dh
	jr c,lb7dah
	ld a,(tick)
	and 003h
	ret nz
	jp 09b0dh
lb7dah:
	ld (ix+actor.state),008h
	jp sub_b728h
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_16),a
	ld (op_id),a
	ld (handler_index),a
	ld (hold),a
	ld (0cb44h),a
	inc a
	ld (busy),a
	ld (0cb14h),a
	ld (ix+actor.timer),00ch
	ld (ix+actor.frame),080h
	ld hl,0dc10h
	ld bc,00010h
	ld a,0e0h
	call fill_with
	jp lb5dfh
	call sub_6faeh
	call 06a44h
	call lb5dfh
	jp call_76e9_7688
	dec (ix+actor.timer)
	jr z,lb82ch
	ld a,(ix+actor.timer)
	and 003h
	ret nz
	inc (ix+actor.frame)
	ret
lb82ch:
	push ix
	call unpack_fc80
	pop ix
	call 090c8h
	call sub_b84eh
	ld (ix+actor.move),003h
	ld (ix+actor.frame),014h
	ld (ix+actor.timer),0c0h
	call lb5dfh
	call 06caeh
	jp 09d2ah
sub_b84eh:
	call 04256h
	rrca
	rrca
	and 003h
	ld d,a
lb856h:
	ld b,a
	inc b
	ld a,c
lb859h:
	rra
	djnz lb859h
	jr nc,lb865h
	ld a,d
	inc a
	and 003h
	ld d,a
	jr lb856h
lb865h:
	ld a,d
	ld hl,lb87ah
	call lookup_word
	xor a
	ld (ix+actor.dpos1_frac),a
	ld (ix+actor.dpos1),l
	ld (ix+actor.dpos0_frac),a
	ld (ix+actor.dpos0),h
	ret
lb87ah:
	rst 38h
	nop
	ld bc,00000h
	rst 38h
	nop
	ld bc,0decdh
	add a,(hl)
	ld a,(ix+actor.dpos0)
	and a
	jr z,lb897h
	ld a,(ix+actor.pos0)
	sub 018h
	cp 0a4h
	jp nc,0809eh
	jr lb8a1h
lb897h:
	ld a,(ix+actor.pos1)
	sub 00ch
	cp 0a8h
	jp nc,0808eh
lb8a1h:
	call 090c8h
	ld a,(ix+actor.dpos0)
	and a
	jr z,lb8b5h
	rla
	ld a,001h
	jr c,lb8b1h
	ld a,002h
lb8b1h:
	ld b,00ch
	jr lb8c1h
lb8b5h:
	ld a,(ix+actor.dpos1)
	rla
	ld a,004h
	jr c,lb8bfh
	ld a,008h
lb8bfh:
	ld b,003h
lb8c1h:
	and c
	jr nz,lb8d1h
	ld a,(ix+actor.timer)
	and 01fh
	jr nz,lb8d4h
	ld c,b
	call sub_b84eh
	jr lb8d4h
lb8d1h:
	call 0808bh
lb8d4h:
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 060h
	jp z,09d2fh
	and a
	ret nz
	call 09d2fh
	ld (ix+actor.move),000h
	jr lb8ffh
	dec (ix+actor.timer)
	jr z,lb8ffh
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	ld a,(ix+actor.frame)
	rra
	ccf
	rla
	ld (ix+actor.frame),a
	ret
lb8ffh:
	ld (ix+actor.frame),016h
	ld (ix+actor.timer),040h
lb907h:
	jp lb5dfh
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 020h
	jp z,09d34h
	and a
	ret nz
	jp lb5dfh
	xor a
	ld (busy),a
	ld (ix+actor.state),020h
	ret
	ld a,(0d8aah)
	and a
	ret z
	ld a,(ix+actor.state)
	ld hl,lb934h
	call 0424eh
	jp 08082h
lb934h:
	ld h,b
	cp c
	ld l,a
	cp c
	ld a,b
	cp c
	sub b
	cp c
	cp b
	cp c
	di
	cp c
	inc c
	cp d
	dec h
	cp d
	ld b,l
	cp d
	ld e,b
	cp d
	sub b
	cp d
	jr c,lb907h
	ld h,e
	cp e
	ld d,a
	cp d
	ld d,a
	cp d
	ld d,a
	cp d
	and d
	cp e
	pop bc
	cp e
	exx
	cp e
	ld c,d
	cp h
	or l
	cp h
	ret pe
	cp h
	xor a
	ld (ix+actor.frame),a
	inc a
	ld (busy),a
	ld (ix+actor.timer),018h
	jp lba54h
	dec (ix+actor.timer)
	ret nz
	ld d,009h
	jp lba4fh
	call sub_b5f6h
	ret nz
	ld (ix+actor.timer),a
	inc a
	ld (0d509h),a
	ld (busy),a
	ld (ix+actor.frame),002h
	call sub_a777h
	jp lba54h
	call sub_b9dah
	call 086deh
	call sub_b9afh
	ld a,(ix+actor.cell0)
	cp 002h
	ret nz
	ld a,(ix+actor.pos0)
	cp 05eh
	ret c
	ld (ix+actor.frame),004h
	call sub_a777h
	jp lba54h
sub_b9afh:
	ld de,020c1h
	ld hl,008b9h
	jp sub_ae6bh
	call sub_b9dah
	call sub_b9afh
	ld a,(ix+actor.cell1)
	cp 008h
	ret nz
	ld a,(ix+actor.pos1)
	cp 050h
	ret nc
	xor a
	ld (ix+actor.move),a
	ld (busy),a
	ld (ix+actor.frame),006h
	call 07a70h
	jr lba54h
sub_b9dah:
	ld a,(0d88ch)
	inc a
	jr z,lb9edh
	inc (ix+actor.timer)
	ld a,(ix+actor.timer)
	and 007h
	ld bc,00a07h
	jr z,lb9f0h
lb9edh:
	ld bc,00f07h
lb9f0h:
	jp WRTVDP
	call sub_b9dah
	ld a,(0d88ch)
	inc a
	ret nz
	ld a,(screen_id)
	cp 003h
	ret nz
	ld a,001h
	ld (0d509h),a
	ld (ix+actor.frame),006h
	jr lba54h
	ld a,(screen_id)
	cp 002h
	ret nz
	ld a,001h
	ld (busy),a
	ld hl,0d7d9h
	set 1,(hl)
	call 06b95h
	ld (ix+actor.timer),010h
	jr lba54h
	ld a,(ix+actor.timer)
	and a
	jr z,lba35h
	dec (ix+actor.timer)
	ret nz
	ld de,00f10h
	jp sub_61ceh
lba35h:
	call sub_b5f6h
	ret nz
	ld (ix+actor.field_16),001h
	ld de,06060h
	call sub_79d9h
	jr lba54h
	call sub_79e1h
	ld a,(0e270h)
	and a
	ret nz
	ld d,013h
lba4fh:
	ld e,010h
	call sub_61ceh
lba54h:
	inc (ix+actor.state)
	ret
	call sub_b5f6h
	ret nz
	ld (busy),a
	ld (ix+actor.field_11),a
	ld (ix+actor.field_0f),a
	call 08685h
	call 07a70h
	call lba54h
lba6eh:
	xor a
	jr lba73h
sub_ba71h:
	ld a,001h
lba73h:
	call sub_ba7ah
	ld a,b
	jp sub_a77dh
sub_ba7ah:
	push af
	call sub_b4e1h
	pop af
	and a
	jr z,lba87h
	rr b
	ccf
	rl b
lba87h:
	ld (ix+actor.field_18),b
	ld a,b
	add a,a
	ld (ix+actor.frame),a
	ret
	call sub_bb08h
	ret nz
	call 090c8h
	ld a,(ix+actor.dpos0)
	and a
	ld a,003h
	jr nz,lbaa1h
	ld a,00ch
lbaa1h:
	and c
	jr nz,lba6eh
	call 086deh
	call sub_baf1h
	ld a,(ix+actor.dpos0)
	and a
	ld bc,00c06h
	jr nz,lbab7h
	ex de,hl
	ld bc,0060ch
lbab7h:
	ld a,h
	sub l
	jr nc,lbabdh
	neg
lbabdh:
	cp b
	jr nc,lbac9h
	ld a,d
	sub e
	jr nc,lbac6h
	neg
lbac6h:
	cp c
	jr c,lbae3h
lbac9h:
	call sub_baf1h
	ld a,(ix+actor.field_18)
	cp 002h
	jr c,lbad7h
	ld a,h
	sub l
	jr lbad9h
lbad7h:
	ld a,d
	sub e
lbad9h:
	jr nc,lbaddh
	neg
lbaddh:
	cp 004h
	ret nc
	jp lba6eh
lbae3h:
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_0f),a
	ld (ix+actor.timer),018h
	jp lba54h
sub_baf1h:
	call 08079h
	ld d,l
	ld l,(ix+actor.pos1)
	ld e,(ix+actor.pos0)
	ret
lbafch:
	call sub_b4e1h
	ld a,008h
	add a,b
	ld (ix+actor.frame),a
	jp 06a15h
sub_bb08h:
	ld a,(ix+actor.field_17)
	and a
	ret z
	ld (ix+actor.state),00ch
	call sub_bb2eh
	ld a,(ix+actor.frame)
	cp 008h
	jr nc,lbb2ah
	srl a
lbb1dh:
	add a,002h
	and 003h
	ld b,a
	add a,a
	ld (ix+actor.frame),a
	ld a,b
	jp sub_a77dh
lbb2ah:
	sub 008h
	jr lbb1dh
sub_bb2eh:
	call 04256h
	and 003h
	inc a
	ld (ix+actor.field_0f),a
	ret
	call sub_bb08h
	ret nz
	dec (ix+actor.timer)
	jr z,lbb54h
	ld a,(ix+actor.timer)
	and 003h
	ret nz
	ld a,(ix+actor.field_0f)
	inc (ix+actor.field_0f)
	rra
	jr nc,lbafch
	xor a
	jp sub_ba7ah
lbb54h:
	call 04256h
	rra
	jr c,$+47
	call sub_ba71h
	call sub_bb2eh
	jp lba54h
	call 086deh
	call sub_bb8eh
	ret c
	dec (ix+actor.field_0f)
	jr z,$+26
	ld a,(ix+actor.frame)
	rrca
	and 003h
	ld hl,lbb83h
	call lookup_byte
	add a,a
	ld (ix+actor.frame),a
	ld a,(hl)
	jp sub_a77dh
lbb83h:
	ld (bc),a
	inc bc
	ld bc,0dd00h
	ld (hl),001h
	ld a,(bc)
	jp lba6eh
sub_bb8eh:
	ld a,(ix+actor.dpos0)
	and a
	ld a,(ix+actor.pos0)
	ld b,058h
	jr nz,lbb9eh
	ld b,048h
	ld a,(ix+actor.pos1)
lbb9eh:
	sub b
	cp 030h
	ret
	xor a
	ld (ix+actor.move),a
	ld (0e1e8h),a
	ld (0d7bbh),a
	inc a
	ld (busy),a
	ld (ix+actor.frame),00ch
	ld (ix+actor.timer),020h
	call 07a0ah
	call 06c1bh
	jp lba54h
	dec (ix+actor.timer)
	ret nz
	ld h,000h
	ld l,h
	ld d,h
	ld e,h
	ld bc,0c0c0h
	call hmmm_to_other
	ld de,06060h
	call 07a02h
	jp lba54h
	call sub_79e1h
	ld a,(0e270h)
	and a
	ret nz
	call 06cc2h
	call sprites_off
	ld a,002h
	ld (0d8aah),a
	call clear_sat
	call 06f6ah
	ld a,0d8h
	ld (0dc70h),a
	ld hl,0dc78h
	ld (hl),027h
	inc hl
	ld (hl),088h
	inc hl
	ld (hl),0f8h
	inc hl
	inc hl
	ld (hl),037h
	inc hl
	ld (hl),090h
	inc hl
	ld (hl),0fch
	ld hl,0dbe0h
	ld bc,0001fh
	ld a,00ah
	call fill_with
	xor a
	call 07a9bh
	ld a,008h
	call 07a9bh
	ld a,(vram_page)
	call clear_c0
	call vdp_wait
	call 07ab8h
	call sprites_on
	ld de,02020h
	xor a
	ld b,a
	call 07aa0h
	ld de,08020h
	ld a,008h
	ld b,001h
	call 07aa0h
	ld de,01070h
	call 061d3h
	jp lba54h
	call 07aa8h
	call sub_b5ffh
	ret nz
	call screen_off
	ld hl,0cd00h
	ld bc,000ffh
	call fill_byte
	xor a
	call sub_bc9fh
	ld a,001h
	call sub_bc9fh
	xor a
	ld (ix+actor.field_0f),a
	ld (op_id),a
	ld (handler_index),a
	ld (hold),a
	inc a
	ld (0cb14h),a
	call call_76e9_7688
	call 07ab0h
	ld a,001h
	call 07ab0h
	call 07a1fh
	call clear_c0_page
	ld de,06060h
	call sub_79d9h
	call display_on
	ld hl,0dc70h
	ld bc,0000fh
	ld a,0e0h
	call fill_with
	jp lba54h
sub_bc9fh:
	ld d,a
	push af
	ld hl,0dc30h
	ld bc,00a08h
	xor a
	call hmmv
	pop af
	ld hl,0db30h
	ld bc,00800h
	jp line_y
	call sub_79e1h
	ld a,(0e270h)
	and a
	ret nz
	ld a,068h
	ld (pos0),a
	ld (ix+actor.pos0),a
	ld a,070h
	ld (pos1),a
	ld a,003h
	ld (dir),a
	ld (ix+actor.pos1),050h
	ld (ix+actor.timer),010h
	ld a,001h
	ld (0d8aah),a
	call clear_sat
	call clear_sprites
	call sprites_on
	jp lba54h
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (0d8aah),a
	ld (ix+actor.state),020h
	ret
	ld a,(pager_index)
	cp 013h
	ret nz
	ld a,(screen_id)
	cp 005h
	ret nz
	call page_6000_0c
	ld hl,00706h
	ld (idx0),hl
	ld hl,07435h
	ld de,08418h
	call 0741bh
	ld a,(0d821h)
	cp 00fh
	push ix
	ld ix,0d820h
	call nc,sub_bd26h
	pop ix
	jp after_123_pair_04
sub_bd26h:
	ld a,(ix+actor.pos1)
	sub 010h
	ld d,a
	ld a,(ix+actor.pos0)
	sub 010h
	ld e,a
	ld hl,0743dh
	ld bc,00402h
	jp 0741eh
	ld a,(ix+actor.state)
	cp 00fh
	jp nc,08728h
	jp 08739h
	ld a,(screen_id)
	cp 005h
	ret nz
	ld a,(ix+actor.state)
	ld hl,lbd58h
	call 0424eh
	jp 08082h
lbd58h:
	add a,h
	cp l
	xor h
	cp l
	cp d
	cp l
	exx
	cp l
	defb 0fdh,0bdh ;cp iyl
	ld a,(bc)
	cp (hl)
	inc e
	cp (hl)
	jr z,sub_bd26h
	dec sp
	cp (hl)
	ld c,a
	cp (hl)
	ld h,h
	cp (hl)
	ld l,h
	cp (hl)
	add a,0beh
	ex af,af'
	cp a
	ld b,c
	cp a
	ld c,b
	cp a
	add a,(hl)
	cp a
	sbc a,h
	cp a
	cp b
	cp a
	call nc,0dabfh
	cp a
	ex de,hl
	cp a
	xor a
	ld (0e070h),a
	ld (0d500h),a
	ld (0d510h),a
	inc a
	ld (busy),a
	ld hl,0d7d8h
	set 3,(hl)
	ld (ix+actor.timer),010h
	ld (ix+actor.frame),004h
	ld hl,06bb8h
	call sub_7c85h
	ld a,0b4h
	ld (0ca18h),a
	jr lbdf9h
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),009h
	ld (ix+actor.field_0f),000h
	jr lbdf9h
	dec (ix+actor.timer)
	jr z,lbdd0h
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	inc (ix+actor.field_0f)
	ld a,(ix+actor.field_0f)
	add a,a
	ld (ix+actor.frame),a
	ret
lbdd0h:
	ld d,014h
lbdd2h:
	ld e,060h
lbdd4h:
	call sub_61ceh
	jr lbdf9h
	call sub_6247h
	ret nz
	call sub_79c7h
	ld a,017h
	ld (handler_index),a
	xor a
	ld (busy),a
	inc a
	ld (0d8abh),a
	inc a
	ld (ix+actor.frame),a
	call sub_a777h
	ld a,004h
lbdf6h:
	ld (dir),a
lbdf9h:
	inc (ix+actor.state)
	ret
	call sub_be95h
	ld a,(pos1)
	cp 098h
	ret c
	ld a,001h
	jr lbdf6h
	call sub_be95h
	ld a,(pos0)
	cp 038h
	ret nc
	ld a,001h
	ld (0cb42h),a
	ld a,003h
	jr lbdf6h
	call sub_be95h
	ld a,001h
	ld (busy),a
	ld d,015h
	jr lbdd2h
	call sub_be95h
	call sub_6247h
	ret nz
	call sub_79c7h
	ld (ix+actor.timer),05ah
	call 06be8h
	jr lbdf9h
	dec (ix+actor.timer)
	ret nz
	xor a
	call 079e9h
	call 06b12h
	call 06b95h
	ld (ix+actor.timer),020h
	jr lbdf9h
	call 079f1h
	dec (ix+actor.timer)
	ret nz
	call 079fah
	ld a,001h
	ld (0e25ah),a
	inc a
	call 06250h
	jr lbdf9h
	call 06bcch
	ld d,016h
	jp lbdd2h
	call sub_6247h
	ret nz
	call sub_79c7h
	ld (ix+actor.timer),020h
	ld a,017h
	ld (handler_index),a
	xor a
	ld (busy),a
	ld (ix+actor.frame),006h
	ld a,003h
	ld b,a
	call sub_a781h
	ld a,002h
	call lbdf6h
	call 06b12h
	jp 08685h
sub_be95h:
	ld a,(0d8abh)
	and a
	ret z
	dec a
	jr nz,lbeb1h
	call 086deh
	ld a,(ix+actor.pos0)
	cp 050h
	ret c
	ld hl,0d8abh
	inc (hl)
	ld (ix+actor.frame),004h
	jp sub_a777h
lbeb1h:
	call 086deh
	ld a,(ix+actor.pos1)
	cp 070h
	ret nc
	ld (ix+actor.frame),006h
	xor a
	ld (ix+actor.move),a
	ld (0d8abh),a
	ret
	ld a,(pos1)
	sub (ix+actor.pos1)
	jr nc,lbed0h
	neg
lbed0h:
	cp 005h
	ret nc
	xor a
	ld (ix+actor.field_11),a
	ld (busy),a
	inc a
	ld (0cb42h),a
	ld (ix+actor.field_16),a
	call sub_bee7h
	jp lbdf9h
sub_bee7h:
	ld hl,active_id
	ld a,(hl)
	sub 00ah
	cp 002h
	ret nc
	ld (hl),000h
	ld a,(0cb35h)
	and 001h
	ld (handler_index),a
	ld (op_id),a
	ld hl,0d8a4h
	ld bc,01810h
	ld a,099h
	jp 046f2h
	ld a,(ix+actor.field_11)
	inc (ix+actor.field_11)
	and 03fh
	jr nz,lbf19h
	ld a,(bar_level)
	and a
	call nz,09d20h
lbf19h:
	ld a,(dir)
	ld b,a
	ld hl,0bf37h
	call lookup_word
	ex de,hl
	call 08079h
	ld a,e
	add a,l
	ld (ix+actor.pos0),a
	ld a,d
	add a,h
	ld (ix+actor.pos1),a
	ld a,b
	dec a
	add a,008h
	ld (ix+actor.frame),a
	ret
	nop
	jp m,RIGHTC
	cp 003h
	cp 0f6h
	call 08100h
	ret nz
	jp lbdf9h
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_16),a
	ld (ix+actor.timer),018h
	ld a,002h
	ld (0d500h),a
	ld a,00dh
	ld (0d510h),a
	ld hl,0d7d6h
	set 7,(hl)
	jp lbdf9h
sub_bf65h:
	ld hl,00706h
	ld (idx0),hl
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call page_6000_0c
	call sub_bd26h
	call after_123_pair_04
	pop af
	pop hl
	ld (hl),a
	ld a,0ffh
	ld (0d88bh),a
	ret
	dec (ix+actor.timer)
	ret nz
	call 06c1bh
	call 07a88h
	call sub_7c85h
	call 08728h
	call sub_bf65h
	jp lbdf9h
	xor a
	ld (0e070h),a
	ld a,(0d7d9h)
	and 020h
	ret z
	ld hl,0d7d9h
	set 4,(hl)
	ld a,002h
	ld (dir),a
	ld a,017h
	ld (handler_index),a
	jp lbdf9h
	ld a,(pos0)
	cp 080h
	ret c
	ld a,001h
	ld (busy),a
	ld (0cb42h),a
	ld a,004h
	ld (dir),a
	ld hl,06bb0h
	call sub_7c85h
	jp lbdf9h
	ld de,01718h
	jp lbdd4h
	call sub_6247h
	ret nz
	call sub_79c7h
	call 06be8h
	ld (ix+actor.timer),020h
	jp lbdf9h
	ld a,(ix+actor.timer)
	and a
	jr z,lbff8h
	dec (ix+actor.timer)
	ret nz
	jp 06b12h
lbff8h:
	ld a,001h
	ld (0e070h),a
	jp 08c65h
