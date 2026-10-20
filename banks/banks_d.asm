; Bank 0Dh at 8000h. page_pair_0d maps this window with bank 0E at A000h.


; 8000h. CA2Ch of 80h or more jumps to A2CFh. One less than that byte selects a handler.
cp_2c:
l8000h:
	ld de,0ca2ch
	ld a,(de)
	cp 080h
	jp nc,0a2cfh
	dec a
	call dispatch_a
	adc a,a
	add a,b
	and a
	add a,b
	or a
	add a,b
	cp (hl)
	add a,b
	call po,0fb80h
	add a,b
	add hl,bc
	add a,c
	ld hl,(05081h)
	add a,c
	ld (hl),a
	add a,c
	sbc a,h
	add a,c
	cp b
	add a,c
	call nz,0db81h
	add a,c
	ld (bc),a
	add a,d
	dec l
	add a,d
	ld b,a
	add a,d
	ld l,(hl)
	add a,d
	sbc a,c
	add a,d
	and (hl)
	add a,d
	xor l
	add a,d
	cp h
l8038h:
	add a,d
	ld a,(bc)
	add a,e
	scf
	add a,e
	ld a,083h
	ld c,(hl)
	add a,e
	ld a,d
	add a,e
	and h
	add a,e
	xor a
	add a,e
	or (hl)
	add a,e
	add a,083h
	ld hl,(03484h)
	add a,h
	ld b,d
	add a,h
	ld l,e
	add a,h
	sub d
	add a,h
	or a
	add a,h
	jp nz,0c984h
	add a,h
	exx
	add a,h
	ret po
	add a,h
	nop
l8060h:
	add a,l
	ld hl,(07785h)
	add a,l
	sub a
	add a,l
	or c
l8068h:
	add a,l
	ret c
	add a,l
	defb 0fdh,085h ;add a,iyl
	dec bc
	add a,(hl)
	ld (de),a
	add a,(hl)
	ld (04686h),hl
	add a,(hl)
	add a,b
	add a,(hl)
	jp m,00686h
	add a,a
	inc d
	add a,a
	inc (hl)
	add a,a
	dec sp
	add a,a
	ld b,d
	add a,a
	ld d,h
	add a,a
	add a,b
	add a,a
	or c
	add a,a
	rst 0
	add a,a
	call c,0e687h
	add a,a
; 808Fh. Calls stub_99 and 9152h. HL is E900h.
c_99:
	call 06ba4h
	call sub_9152h
	ld hl,0e900h
	call set_colors
	ld hl,l92b8h
	call list_lmmm
	ld de,00000h
	jp l8144h
; 80A7h. Calls 87F5h. DE is 9218h.
de_218:
	call sub_87f5h
	ld de,l9218h
	call sub_916fh
	ret nz
	ld de,00100h
	jp l8144h
; 80B7h. Calls 87F5h and returns when that is NZ.
nz_f5:
	call sub_87f5h
	ret nz
	jp l8148h
; 80BEh. Calls 90F7h and returns when that is NZ.
nz_f7:
	call sub_90f7h
	ret nz
	call blank_on
	call sub_9152h
	ld hl,0e900h
	call set_colors
	ld hl,l8068h
	ld de,0a040h
	ld bc,03040h
	call sub_880fh
	xor a
	ld (0ca30h),a
	ld (0ca31h),a
	jp l8148h
; 80E4h. Counts CA30h up, calls 8B28h, then calls 87F5h with DE of 9218h.
up_28:
	ld hl,0ca30h
	inc (hl)
	call sub_8b28h
	call sub_87f5h
	ld de,l9218h
	call sub_916fh
	ret nz
	ld de,00040h
	jp l8144h
; 80FBh. Counts CA30h up and calls 8B28h. Returns when 87F5h is NZ.
up_28b:
	ld hl,0ca30h
	inc (hl)
	call sub_8b28h
	call sub_87f5h
	ret nz
	jp l8148h
; 8109h. Counts CA30h up, calls 8B28h, then calls 8801h.
up_01:
	ld hl,0ca30h
	inc (hl)
	call sub_8b28h
	call sub_8801h
	ld a,(0ca30h)
	and 007h
	jr nz,l8126h
	ld hl,0ca31h
	ld a,(hl)
	add a,004h
	cp 018h
	jr c,l8125h
	xor a
l8125h:
	ld (hl),a
l8126h:
	xor a
	jp l8e2fh
; 812Ah. Calls clear_sprites and blank_on, then stores 38h at CA31h.
st_38:
	call clear_sprites
	call blank_on
	ld a,038h
	ld (0ca31h),a
	ld hl,00e3eh
	ld de,06c44h
	ld c,006h
	xor a
	call rect
	ld de,00100h
l8144h:
	ld (0ca2eh),de
l8148h:
	ld hl,0ca2ch
	inc (hl)
	inc hl
	ld (hl),000h
	ret
; 8150h. Calls 899Eh. CA31h set returns.
c_99e:
	call sub_899eh
	ld a,(0ca31h)
	and a
	ret nz
	ld b,005h
	ld hl,l8b9eh
	ld de,0dc00h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0004fh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	jp l8148h
; 8177h. DE is sprite_attr and B is 5. Counts CA30h up.
b_05s:
	ld de,0dc00h
	ld b,005h
	ld hl,0ca30h
	inc (hl)
	bit 3,(hl)
	jr z,l8194h
	ld a,(hl)
	and 030h
	ld hl,l8b9eh
	jr nz,l818fh
	ld hl,l8badh
l818fh:
	call sub_8b92h
	jr l8197h
; 8194h. Calls 8B88h with A of 1 and jumps to 8E2Fh.
a_01j:
l8194h:
	call sub_8b88h
l8197h:
	ld a,001h
	jp l8e2fh
; 819Ch. Calls clear_sprites and blank_on. HL is 8038h and DE is 2050h.
hl_38:
	call clear_sprites
	call blank_on
	ld hl,l8038h
	ld de,02050h
	ld bc,03830h
	call sub_880fh
	xor a
	ld (0ca30h),a
	call sub_8a3bh
	jp l8148h
; 81B8h. Counts CA30h up and calls 8A4Eh. A is 2.
up_4e:
	ld hl,0ca30h
	inc (hl)
	call sub_8a4eh
	ld a,002h
	jp l8e2fh
; 81C4h. Calls blank_on. HL is 8646h and DE is 6C44h.
de_44:
	call blank_on
	ld hl,l8646h
	ld de,06c44h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (0ca31h),a
	jp l8148h
; 81DBh. Calls 89D8h. CA31h set returns.
c_d8:
	call sub_89d8h
	ld a,(0ca31h)
	and a
	ret nz
	ld b,005h
	ld de,0dc00h
	ld hl,l8bbch
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0004fh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	jp l8148h
; 8202h. Counts CA30h up and calls 8814h. DE is sprite_attr.
up_14:
	ld hl,0ca30h
	inc (hl)
	call sub_8814h
	ld de,0dc00h
	ld b,005h
	ld hl,0ca30h
	bit 3,(hl)
	jr z,l8225h
	ld a,(hl)
	and 030h
	ld hl,l8bbch
	jr nz,l8220h
	ld hl,l8bcbh
l8220h:
	call sub_8b92h
	jr l8228h
; 8225h. Calls 8B88h with A of 3 and jumps to 8E2Fh.
a_03j:
l8225h:
	call sub_8b88h
l8228h:
	ld a,003h
	jp l8e2fh
; 822Dh. Calls clear_sprites and blank_on. HL is 0E3Eh and DE is 6444h.
hl_3e:
	call clear_sprites
	call blank_on
	ld hl,00e3eh
	ld de,06444h
	ld c,006h
	xor a
	call rect
	ld a,020h
	ld (0ca31h),a
	jp l8148h
; 8247h. Calls 89C5h. CA31h set returns.
c_c5:
	call sub_89c5h
	ld a,(0ca31h)
	and a
	ret nz
	ld b,005h
	ld de,0dc00h
	ld hl,l8bdah
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0004fh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	jp l8148h
; 826Eh. Counts CA30h up and calls 884Ah. DE is sprite_attr.
up_4a:
	ld hl,0ca30h
	inc (hl)
	call sub_884ah
	ld de,0dc00h
	ld b,005h
	ld hl,0ca30h
	bit 3,(hl)
	jr z,l8291h
	ld a,(hl)
	and 030h
	ld hl,l8bdah
	jr nz,l828ch
	ld hl,l8be9h
l828ch:
	call sub_8b92h
	jr l8294h
; 8291h. Calls 8B88h with A of 4 and jumps to 8E2Fh.
a_04j:
l8291h:
	call sub_8b88h
l8294h:
	ld a,004h
	jp l8e2fh
; 8299h. Calls clear_sprites. A is 0 and it calls 8CE0h.
a_00c:
	call clear_sprites
	xor a
	call sub_8ce0h
	ld de,00020h
	jp l8144h
; 82A6h. Calls 87F5h and returns when that is NZ.
nz_f5b:
	call sub_87f5h
	ret nz
	jp l8148h
; 82ADh. A is 0 and it calls 8DAAh. CA30h set returns.
a_00d:
	xor a
	call sub_8daah
	ld a,(0ca30h)
	and a
	ret nz
	ld de,00020h
	jp l8144h
; 82BCh. Calls 87F5h and returns when that is NZ, then calls screen_off.
nz_off:
	call sub_87f5h
	ret nz
	call screen_off
	call clear_sprites
	call clear_scroll
	ld de,04000h
	ld a,00eh
	call set_color
	ld b,002h
	ld de,0dc00h
	ld hl,l8c40h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0001fh
	ld (hl),007h
	ldir
	ld hl,00e3eh
	call sub_900ch
	ld hl,090d0h
	ld de,03050h
	ld bc,03030h
	ld a,0c8h
	call lmmm
	call screen_on
	xor a
	ld (0ca30h),a
	ld de,00080h
	jp l8144h
; 830Ah. Counts CA30h up. DE is sprite_attr and B is 2.
b_02s:
	ld hl,0ca30h
	inc (hl)
	ld de,0dc00h
	ld b,002h
	ld hl,0ca30h
	bit 3,(hl)
	jr nz,l8322h
	ld hl,l8c40h
	call sub_8b92h
	jr l8325h
; 8322h. Calls 8B88h. Returns when 87F5h is NZ.
c_88a:
l8322h:
	call sub_8b88h
l8325h:
	call sub_87f5h
	ret nz
	call clear_sprites
	ld a,001h
	call sub_8ce0h
	ld de,00020h
	jp l8144h
; 8337h. Calls 87F5h and returns when that is NZ.
nz_f5c:
	call sub_87f5h
	ret nz
	jp l8148h
; 833Eh. A is 1 and it calls 8DAAh. CA30h set returns.
a_01d:
	ld a,001h
	call sub_8daah
	ld a,(0ca30h)
	and a
	ret nz
	ld de,00020h
	jp l8144h
; 834Eh. Calls 87F5h and returns when that is NZ, then calls clear_sprites.
nz_clr:
	call sub_87f5h
	ret nz
	call clear_sprites
	ld hl,0c0c0h
	call sub_887eh
	ld b,002h
	ld de,0dc00h
	ld hl,l8c61h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	jp l8148h
; 837Ah. Counts CA30h up. That byte compared with 60h.
cp_60:
	ld hl,0ca30h
	inc (hl)
	ld a,(hl)
	cp 060h
	jr nz,l8385h
	ld (hl),000h
l8385h:
	call sub_8871h
	ld de,0dc00h
	ld b,002h
	ld hl,0ca30h
	bit 3,(hl)
	jr nz,l839ch
	ld hl,l8c61h
	call sub_8b92h
	jr l839fh
; 839Ch. Calls 8B88h with A of 5 and jumps to 8E2Fh.
a_05j:
l839ch:
	call sub_8b88h
l839fh:
	ld a,005h
	jp l8e2fh
; 83A4h. A is 2 and it calls 8CE0h.
a_02c:
	ld a,002h
	call sub_8ce0h
	ld de,00020h
	jp l8144h
; 83AFh. Calls 87F5h and returns when that is NZ.
nz_f5d:
	call sub_87f5h
	ret nz
	jp l8148h
; 83B6h. A is 2 and it calls 8DAAh. CA30h set returns.
a_02d:
	ld a,002h
	call sub_8daah
	ld a,(0ca30h)
	and a
	ret nz
	ld de,00020h
	jp l8144h
; 83C6h. Calls 87F5h and returns when that is NZ, then calls screen_off.
nz_offb:
	call sub_87f5h
	ret nz
	call screen_off
	call clear_sprites
	call clear_scroll
	ld hl,l8f5eh
	call set_colors
	ld hl,l8000h
	ld de,01050h
	ld bc,05838h
	ld a,001h
	call hmmm
	ld de,01850h
	xor a
	ld b,a
	call sub_9d01h
	ld de,04050h
	ld a,004h
	ld b,001h
	call sub_9d01h
	ld hl,01850h
	ld b,048h
	ld c,007h
	ld a,000h
	call line_x
	ld b,006h
	ld de,0dc00h
	ld hl,l8cc8h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0005fh
	ld (hl),005h
	ldir
	call screen_on
	xor a
	ld (0ca30h),a
	ld de,00020h
	jp l8144h
; 842Ah. Calls 90AEh, then 87F5h, and returns when that is NZ.
c_ae:
	call sub_90aeh
	call sub_87f5h
	ret nz
	jp l8148h
; 8434h. Calls 87F5h, then 90AEh, then tick_0d.
c_b55:
	call sub_87f5h
	call sub_90aeh
	call 07b55h
	ld a,006h
	jp l8e2fh
; 8442h. Calls clear_sprites and blank_on, then calls 7B5Dh with A of 0.
c_b5d:
	call clear_sprites
	call blank_on
	xor a
	call 07b5dh
	ld a,001h
	call 07b5dh
	ld hl,l8f83h
	call set_colors
	ld hl,l8646h
	ld de,06c44h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (0ca31h),a
	jp l8148h
; 846Bh. Calls 89F6h. CA31h set returns.
c_f6:
	call sub_89f6h
	ld a,(0ca31h)
	and a
	ret nz
	ld b,002h
	ld de,0dc00h
	ld hl,l8c55h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	jp l8148h
; 8492h. DE is sprite_attr and B is 2. Counts CA30h up.
b_02b:
	ld de,0dc00h
	ld b,002h
	ld hl,0ca30h
	inc (hl)
	bit 3,(hl)
	jr z,l84afh
	ld a,(hl)
	and 030h
	ld hl,l8c55h
	jr nz,l84aah
	ld hl,l8c5bh
l84aah:
	call sub_8b92h
	jr l84b2h
; 84AFh. Calls 8B88h with A of 7 and jumps to 8E2Fh.
a_07j:
l84afh:
	call sub_8b88h
l84b2h:
	ld a,007h
	jp l8e2fh
; 84B7h. A is 3 and it calls 8CE0h.
a_03c:
	ld a,003h
	call sub_8ce0h
	ld de,00020h
	jp l8144h
; 84C2h. Calls 87F5h and returns when that is NZ.
nz_f5e:
	call sub_87f5h
	ret nz
	jp l8148h
; 84C9h. A is 3 and it calls 8DAAh. CA30h set returns.
a_03d:
	ld a,003h
	call sub_8daah
	ld a,(0ca30h)
	and a
	ret nz
	ld de,00020h
	jp l8144h
; 84D9h. Calls 87F5h and returns when that is NZ.
nz_f5f:
	call sub_87f5h
	ret nz
	jp l8148h
; 84E0h. Calls clear_sprites and blank_on. HL is 8646h.
hl_46:
	call clear_sprites
	call blank_on
	ld hl,l8646h
	call sub_900ch
	ld hl,000a8h
	ld de,l9848h
	ld bc,05040h
	ld a,0c8h
	call lmmm
	ld de,00020h
	jp l8144h
; 8500h. B is 1 and DE is sprite_attr. HL is 8C46h.
b_01h:
	ld b,001h
	ld de,0dc00h
	ld hl,l8c46h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0000fh
	ld (hl),007h
	ldir
	call sub_87f5h
	ret nz
	xor a
	ld (0ca30h),a
	ld (0e900h),a
	dec a
	ld (0ca32h),a
	jp l8148h
; 852Ah. DE is sprite_attr and B is 1. Bit 3 of CA30h set jumps to 854Dh.
b_01s:
	ld de,0dc00h
	ld b,001h
	ld hl,0ca30h
	bit 3,(hl)
	jr nz,l854dh
	ld a,(0e900h)
	and a
	ld hl,l8c46h
	jr z,l8548h
	dec a
	ld hl,l8c49h
	jr z,l8548h
	ld hl,l8c4ch
l8548h:
	call sub_8b92h
	jr l8550h
; 854Dh. Calls 8B88h and counts CA30h up.
up_a9:
l854dh:
	call sub_8b88h
l8550h:
	ld hl,0ca30h
	inc (hl)
	call sub_88a9h
	ret nz
	ld b,002h
	ld de,0dc00h
	ld hl,l8c67h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	jp l8148h
; 8577h. DE is sprite_attr and B is 2. Bit 3 of CA30h set jumps to 858Bh.
b_02t:
	ld de,0dc00h
	ld b,002h
	ld hl,0ca30h
	bit 3,(hl)
	jr nz,l858bh
	ld hl,l8c67h
	call sub_8b92h
	jr l858eh
; 858Bh. Calls 8B88h and counts CA30h down. A is 8.
dn_30:
l858bh:
	call sub_8b88h
l858eh:
	ld hl,0ca30h
	dec (hl)
	ld a,008h
	jp l8e2fh
; 8597h. Calls clear_sprites and blank_on. HL is 0E3Eh and DE is 6444h.
hl_3eb:
	call clear_sprites
	call blank_on
	ld hl,00e3eh
	ld de,06444h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (0ca31h),a
	jp l8148h
; 85B1h. Calls 8A14h. CA31h set returns.
c_a14:
	call sub_8a14h
	ld a,(0ca31h)
	and a
	ret nz
	ld b,002h
	ld hl,l8bf8h
	ld de,0dc00h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	jp l8148h
; 85D8h. DE is sprite_attr and B is 2. Counts CA30h up.
b_02u:
	ld de,0dc00h
	ld b,002h
	ld hl,0ca30h
	inc (hl)
	bit 3,(hl)
	jr z,l85f5h
	ld a,(hl)
	and 030h
	ld hl,l8bf8h
	jr nz,l85f0h
	ld hl,l8bfeh
l85f0h:
	call sub_8b92h
	jr l85f8h
; 85F5h. Calls 8B88h with A of 9 and jumps to 8E2Fh.
a_09j:
l85f5h:
	call sub_8b88h
l85f8h:
	ld a,009h
	jp l8e2fh
; 85FDh. Calls clear_sprites. A is 4 and it calls 8CE0h.
a_04c:
	call clear_sprites
	ld a,004h
	call sub_8ce0h
	ld de,00020h
	jp l8144h
; 860Bh. Calls 87F5h and returns when that is NZ.
nz_f5g:
	call sub_87f5h
	ret nz
	jp l8148h
; 8612h. A is 4 and it calls 8DAAh. CA30h set returns.
a_04d:
	ld a,004h
	call sub_8daah
	ld a,(0ca30h)
	and a
	ret nz
	ld de,00020h
	jp l8144h
; 8622h. Calls 87F5h and returns when that is NZ, then calls clear_sprites.
nz_clrb:
	call sub_87f5h
	ret nz
	call clear_sprites
	call blank_on
	ld hl,00e3eh
	call sub_900ch
	ld hl,050a8h
	ld de,02848h
	ld bc,04828h
	ld a,0c8h
	call lmmm
	ld de,00020h
	jp l8144h
; 8646h. Calls 87F5h and returns when that is NZ. BC is 0014h.
nz_bc:
l8646h:
	call sub_87f5h
	ret nz
	ld bc,00014h
	ld hl,l8c04h
	ld de,0dc08h
	ldir
	ld hl,0da20h
	ld de,l8cb5h
	call unpack
	ld b,002h
	ld hl,l8c4fh
	ld de,0dc00h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	ld de,00000h
	jp l8144h
; 8680h. Calls 87F5h. CA2Fh compared with FFh.
cp_ff2:
	call sub_87f5h
	ld a,(0ca2fh)
	cp 0ffh
	ld c,003h
	jr nc,l868eh
	ld c,007h
l868eh:
	ld a,(0ca2eh)
	and c
	jr nz,l86a2h
	ld hl,0ca30h
	inc (hl)
	ld a,(hl)
	cp 003h
	jr nz,l869fh
	ld (hl),000h
l869fh:
	call sub_8984h
l86a2h:
	ld a,(0ca2fh)
	cp 0ffh
	jr c,l86d6h
	ld a,(0ca30h)
	ld hl,l8c04h
	ld de,l8cb5h
	and a
	jr z,l86c4h
	ld hl,l8c18h
	ld de,l8cbeh
	dec a
	jr z,l86c4h
	ld hl,l8c2ch
	ld de,l8cc3h
l86c4h:
	push de
	ld de,0dc08h
	ld bc,00014h
	ldir
	pop de
	ld hl,0da20h
	call unpack
	jr l86deh
; 86D6h. DE is DC08h and B is 5. Calls 8B88h.
de_08:
l86d6h:
	ld de,0dc08h
	ld b,005h
	call sub_8b88h
l86deh:
	ld de,0dc00h
	ld b,002h
	ld hl,0ca2eh
	bit 3,(hl)
	jr nz,l86f2h
	ld hl,l8c4fh
	call sub_8b92h
	jr l86f5h
; 86F2h. Calls 8B88h with A of 0Ah and jumps to 8E2Fh.
a_0aj:
l86f2h:
	call sub_8b88h
l86f5h:
	ld a,00ah
	jp l8e2fh
; 86FAh. Calls clear_sprites and blank_on. DE is 0040h.
de_40:
	call clear_sprites
	call blank_on
	ld de,00040h
	jp l8144h
; 8706h. Calls 87F5h and returns when that is NZ. Otherwise clears CA30h.
clr_30:
	call sub_87f5h
	ret nz
	xor a
	ld (0ca30h),a
	ld de,00000h
	jp l8144h
; 8714h. Calls 87F5h. CA2Eh masked to 0Fh set returns.
msk_2e:
	call sub_87f5h
	ld a,(0ca2eh)
	and 00fh
	ret nz
	ld hl,0ca30h
	ld a,(hl)
	cp 009h
	ld de,00080h
	jp z,l8144h
	call sub_9046h
	call sub_906fh
	ld hl,0ca30h
	inc (hl)
	ret
; 8734h. Calls 87F5h and returns when that is NZ.
nz_f5h:
	call sub_87f5h
	ret nz
	jp l8148h
; 873Bh. Calls 90F7h and returns when that is NZ.
nz_f7b:
	call sub_90f7h
	ret nz
	jp l8148h
; 8742h. Calls blank_on and 9152h. HL is E900h.
c_152:
	call blank_on
	call sub_9152h
	ld hl,0e900h
	call set_colors
	call sub_8a2dh
	jp l8148h
; 8754h. Calls 87F5h. DE is 9238h.
de_238:
	call sub_87f5h
	ld de,l9238h
	call sub_916fh
	ret nz
	ld b,00ch
	ld hl,08c6dh
	ld de,0dc00h
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,000bfh
	ld (hl),007h
	ldir
	xor a
	ld (0ca30h),a
	ld de,000ffh
	jp l8144h
; 8780h. DE is sprite_attr and B is 0Ch. CA2Eh compared with 40h.
b_0cs:
	ld de,0dc00h
	ld b,00ch
	ld a,(0ca2eh)
	cp 040h
	jr c,l87a4h
	ld hl,0ca30h
	inc (hl)
	bit 3,(hl)
	jr z,l87a4h
	ld a,(hl)
	and 030h
	ld hl,08c6dh
	jr nz,l879fh
	ld hl,l8c91h
l879fh:
	call sub_8b92h
	jr l87a7h
; 87A4h. Calls 8B88h. Returns when 87F5h is NZ.
c_f0:
l87a4h:
	call sub_8b88h
l87a7h:
	call sub_87f5h
	ret nz
	call sub_91f0h
	jp l8148h
; 87B1h. Returns when bit 0 of tick is set.
bit0_tk:
	ld a,(0ca03h)
	and 001h
	ret nz
	ld de,l9278h
	call sub_9175h
	ret nz
	call clear_sprites
	call 06e29h
	jp l8148h
; 87C7h. Returns when the low 3 bits of tick are set.
bit_07t:
	ld a,(0ca03h)
	and 007h
	ret nz
	ld de,l9298h
	ld a,001h
	call sub_9177h
	ret nz
	ld de,00100h
	jp l8144h
; 87DCh. Calls 87F5h and returns when that is NZ, then calls stub_f6.
c_be8:
	call sub_87f5h
	ret nz
	call 06be8h
	jp l8148h
; 87E6h. Returns when the low 2 bits of tick are set.
bit_03t:
	ld a,(0ca03h)
	and 003h
	ret nz
	call sub_90f7h
	ret nz
	xor a
	ld (0ca2ch),a
	ret
; 87F5h. Counts the word at CA2Eh down. Returns when it is 0.
dn_2e:
sub_87f5h:
	ld bc,(0ca2eh)
	dec bc
	ld (0ca2eh),bc
	ld a,b
	or c
	ret
; 8801h. L is CA31h plus 38h. H is B8h. DE is C870h. BC is 1010h.
hl_b8:
sub_8801h:
	ld a,(0ca31h)
	add a,038h
	ld l,a
	ld h,0b8h
	ld de,0c870h
	ld bc,01010h
; 880Fh. A is 1 and it jumps to hmmm.
a_hmm:
sub_880fh:
	ld a,001h
	jp hmmm
; 8814h. CA30h masked to 78h selects a word at 882Ah. DE is C85Fh. BC is 2028h.
msk_78:
sub_8814h:
	ld a,(0ca30h)
	and 078h
	rra
	rra
	rra
	ld hl,l882ah
	call lookup_word
	ld de,0c85fh
	ld bc,02028h
	jr sub_880fh
l882ah:
	ld c,b
	ret po
	ld c,b
	ret po
	ld c,b
	ret po
	ld c,b
	ret po
	ld c,b
	ret po
	ld c,b
	ret po
	ld c,b
	ret po
	ld (hl),b
	ret po
	ld (hl),b
	ret nz
	ld (hl),b
	ret nz
	ld (hl),b
	ret nz
l8840h:
	ld (hl),b
	ret nz
	ld (hl),b
	ret nz
	ld (hl),b
	ret nz
	ld (hl),b
	ret nz
l8848h:
	ld (hl),b
	ret po
; 884Ah. CA30h masked to 70h selects a word at 8861h. DE is 2850h. BC is 2020h.
msk_70:
sub_884ah:
	ld a,(0ca30h)
l884dh:
	and 070h
l884fh:
	rra
	rra
	rra
	rra
	ld hl,l8861h
	call lookup_word
	ld de,02850h
	ld bc,02020h
	jr sub_880fh
l8861h:
	jr nz,l887bh
	jr nz,$+26
	jr nz,$+26
	nop
	ret po
	jr nz,$-30
	jr nz,l884dh
	jr nz,l884fh
	nop
	ret po
; 8871h. CA30h masked to 3Ch selects a word at 8889h.
msk_3c:
sub_8871h:
	ld a,(0ca30h)
	and 03ch
	rra
	rra
	ld hl,l8889h
l887bh:
	call lookup_word
; 887Eh. DE is 1050h, BC is 2020h, and A is C8h. Jumps to lmmm.
de_1050:
sub_887eh:
	ld de,01050h
	ld bc,02020h
	ld a,0c8h
	jp lmmm
l8889h:
	ret nz
	ret nz
	ret po
	ret nz
	ret nz
	ret po
	ret po
	ret po
	ret nz
	ret po
	ret po
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
	ret nz
; 88A9h. CA30h masked to 7 set returns. Otherwise counts CA32h up and indexes 8903h.
msk_07:
sub_88a9h:
	ld a,(0ca30h)
	and 007h
	ret nz
	ld hl,0ca32h
	inc (hl)
	ld a,(hl)
	ld hl,l8903h
	call add_hl_a
	ld a,(hl)
	cp 0ffh
	ret z
	cp 005h
	call z,sub_88feh
	cp 006h
	call z,sub_88feh
	cp 008h
	call z,sub_88feh
	add a,a
	add a,a
	ld c,a
	add a,a
	add a,c
	ld hl,l8918h
	call add_hl_a
	call sub_88dbh
; 88DBh. A zero byte at HL jumps to 88F6h. Otherwise the record supplies B, C, D, E, and HL.
ld_rec:
sub_88dbh:
	ld a,(hl)
	and a
	jr z,l88f6h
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
	push hl
	ld h,(hl)
	ld l,a
	ld a,003h
	call hmmm
	pop hl
	inc hl
	xor a
	inc a
	ret
; 88F6h. Adds 6 to HL. A is 1.
add_6:
l88f6h:
	ld a,006h
	call add_hl_a
	xor a
	inc a
	ret
; 88FEh. Counts the byte at E900h up.
inc_e9:
sub_88feh:
	ld hl,0e900h
	inc (hl)
	ret
l8903h:
	nop
	ld bc,00302h
	inc b
	inc b
	inc b
	dec b
	nop
	ld bc,00302h
	inc b
	dec b
	ld b,000h
	ld bc,00702h
	ex af,af'
	rst 38h
l8918h:
	nop
	nop
	nop
	nop
	nop
	nop
	jr nz,$+66
	ld c,b
	and b
	ret nc
	ld d,b
	jr nz,l8966h
	ld c,b
	and b
	xor b
	ex af,af'
	ex af,af'
	ld b,b
	ld d,b
	and b
	sbc a,b
	ret nz
	ex af,af'
	ld b,b
	ld d,b
	and b
	or b
	ex af,af'
	jr nz,l8968h
	ld c,b
	or b
	and b
	ret z
	ex af,af'
	jr z,$+90
	or b
	ret po
	ld h,b
	ex af,af'
	jr z,l89a5h
	or b
	ret nz
	sbc a,b
	ex af,af'
	jr z,$+98
	or b
	cp b
	ret z
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	djnz l8964h
	ld (hl),b
	and b
	ret p
	jr nc,l8961h
l8961h:
	nop
	nop
	nop
l8964h:
	nop
	nop
l8966h:
	jr l8970h
l8968h:
	ld l,b
	and b
	ret pe
	jr nc,l896dh
l896dh:
	nop
	nop
	nop
l8970h:
	nop
	nop
	ex af,af'
	jr z,l89cdh
	or b
	ret z
	sbc a,b
	nop
	nop
	nop
	nop
	nop
	nop
	djnz l89b8h
	ld e,b
	and b
	ret p
	ld e,b
; 8984h. CA30h selects a word at 8998h. DE is 2850h, BC is 3018h, and A is 3.
word_98:
sub_8984h:
	ld a,(0ca30h)
	ld hl,l8998h
	call lookup_word
	ld de,02850h
	ld bc,03018h
	ld a,003h
	jp hmmm
l8998h:
	or b
	ld d,b
	ret pe
	nop
	xor b
	sbc a,b
; 899Eh. CA31h of 0 returns. Otherwise counts it down.
z_31:
sub_899eh:
	ld hl,0ca31h
	ld a,(hl)
	and a
	ret z
	dec (hl)
l89a5h:
	sub 038h
	neg
	ld b,a
	ld a,040h
	sub b
	jr nc,l89b0h
	xor a
l89b0h:
	ld h,a
	ld l,068h
	ld de,01040h
	ld a,040h
l89b8h:
	add a,b
	cp 068h
	jr c,l89bfh
	ld a,068h
l89bfh:
	ld b,a
	ld c,040h
	jp sub_880fh
; 89C5h. CA31h of 0 returns. Otherwise counts it down. H is that byte and L is 10h.
z_31b:
sub_89c5h:
	ld hl,0ca31h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld h,a
l89cdh:
	ld l,010h
	ld de,01040h
	ld bc,06040h
	jp sub_880fh
; 89D8h. CA31h of 0 returns. Otherwise counts it down and subtracts it from 28h.
z_31c:
sub_89d8h:
	ld hl,0ca31h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	sub 028h
	neg
	ld b,a
	ld a,040h
	sub b
	jr nc,l89eah
	xor a
l89eah:
	ld l,a
	ld h,018h
	ld de,l8848h
	ld bc,06840h
	jp sub_880fh
; 89F6h. CA31h of 0 returns. Otherwise counts it down and subtracts it from 28h.
z_31d:
sub_89f6h:
	ld hl,0ca31h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	sub 028h
	neg
	ld b,a
	ld a,020h
	sub b
	jr nc,l8a08h
	xor a
l8a08h:
	ld l,a
	ld h,000h
	ld de,0b048h
	ld bc,04040h
	jp sub_880fh
; 8A14h. CA31h of 0 returns. Otherwise counts it down. L is 28h minus that byte, plus 30h.
z_31e:
sub_8a14h:
	ld hl,0ca31h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld c,(hl)
	ld a,028h
	sub c
	add a,030h
	ld l,a
	ld h,010h
	ld de,01040h
	ld bc,06040h
	jp sub_880fh
; 8A2Dh. HL is 0. DE is 4010h. BC is 80A8h. A is 1 and it jumps to hmmm.
hl_0:
sub_8a2dh:
	ld hl,00000h
	ld de,04010h
	ld bc,080a8h
	ld a,001h
	jp hmmm
; 8A3Bh. Copies 14h byte pairs from 8B00h to E900h.
cp_14b:
sub_8a3bh:
	ld de,l8b00h
	ld hl,0e900h
	ld b,014h
l8a43h:
	ld a,(de)
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	ld (hl),a
	inc de
	inc hl
	djnz l8a43h
	ret
; 8A4Eh. Walks 0Ah pairs at E900h, then 0Ah more.
walk_0a:
sub_8a4eh:
	ld hl,0e900h
	push hl
	ld b,00ah
l8a54h:
	ld a,(hl)
	inc hl
	dec a
	jr z,l8a67h
	dec (hl)
	ld a,(hl)
	cp 001h
	jr nz,l8a73h
	dec hl
	ld (hl),001h
	inc hl
	ld (hl),003h
	jr l8a73h
l8a67h:
	inc (hl)
	ld a,(hl)
	cp 00fh
	jr nz,l8a73h
	dec hl
	ld (hl),000h
	inc hl
	ld (hl),00dh
l8a73h:
	inc hl
	djnz l8a54h
	ld b,00ah
l8a78h:
	ld a,(hl)
	inc hl
	dec a
	jr z,l8a8bh
	dec (hl)
	ld a,(hl)
	cp 001h
	jr nz,l8a97h
	dec hl
	ld (hl),001h
	inc hl
	ld (hl),003h
	jr l8a97h
l8a8bh:
	inc (hl)
	ld a,(hl)
	cp 016h
	jr nz,l8a97h
	dec hl
	ld (hl),000h
	inc hl
	ld (hl),014h
l8a97h:
	inc hl
	djnz l8a78h
	pop de
	inc de
	ld hl,04064h
	ld b,00ah
l8aa1h:
	push bc
	push de
	push hl
	ld a,(de)
	ld b,a
	ld c,002h
	ld a,0cch
	ld d,000h
	call hmmv
	pop hl
	pop de
	push de
	push hl
	ld a,(de)
	ld b,a
	add a,h
	ld h,a
	ld a,010h
	sub b
	ld b,a
	ld c,002h
	xor a
	ld d,000h
	call hmmv
	pop hl
	inc l
	inc l
	pop de
	inc de
	inc de
	pop bc
	djnz l8aa1h
	ld hl,02664h
	ld b,00ah
l8ad1h:
	push bc
	push de
	push hl
	ld a,(de)
	ld b,a
	ld a,018h
	sub b
	ld b,a
	ld c,002h
	xor a
	ld d,000h
	call hmmv
	pop hl
	pop de
	push de
	push hl
	ld a,(de)
	ld b,a
	ld a,018h
	add a,h
	sub b
	ld h,a
	ld c,002h
	ld a,0cch
	ld d,000h
	call hmmv
	pop hl
	inc l
	inc l
	pop de
	inc de
	inc de
	pop bc
	djnz l8ad1h
	ret
l8b00h:
	ld bc,00104h
	ld (bc),a
	ld bc,00106h
	ex af,af'
	ld bc,0010ah
	ex af,af'
	ld bc,00102h
	ld b,001h
	inc b
	ld bc,00106h
	inc c
	ld bc,0010ah
	djnz l8b1ch
	inc c
l8b1ch:
	ld bc,00114h
	ld b,001h
	inc c
	ld bc,00108h
	ld b,001h
	ex af,af'
; 8B28h. CA30h masked to 18h selects bytes at 8B53h and copies them to sprite_attr.
msk_18:
sub_8b28h:
	ld a,(0ca30h)
	and 018h
	rra
	rra
	rra
	add a,a
	add a,a
	ld b,a
	add a,a
	add a,b
	ld hl,l8b53h
	call add_hl_a
	ld de,0dc00h
	ld bc,004ffh
l8b41h:
	ldi
	ldi
	ldi
	inc de
	djnz l8b41h
	ld hl,0da00h
	ld de,l8b83h
	jp unpack
l8b53h:
	ld c,a
	cp l
	ld c,b
l8b56h:
	ld e,d
	or d
	ld c,b
	ld h,l
	call nz,06d78h
	xor c
	ld a,h
	ld d,d
	xor (hl)
	ld c,h
	ld e,b
	jp 06550h
	add a,070h
	ld l,d
l8b69h:
	or l
	ld (hl),h
	ld c,h
	xor a
	ld d,h
	ld e,(hl)
	jp nz,06458h
	jp nz,06a68h
	cp l
	ld l,h
l8b77h:
	ld c,e
	or l
	ld h,b
	ld e,(hl)
	cp e
	ld e,h
	ld h,h
l8b7eh:
	jp nz,0e064h
	nop
	nop
l8b83h:
	djnz $+6
l8b85h:
	jr nc,l8b8ah
	nop
; 8B88h. Stores E0h at DE and steps DE by 4, B times.
st_e0:
sub_8b88h:
	ld a,0e0h
l8b8ah:
	ld (de),a
	inc de
	inc de
l8b8dh:
	inc de
	inc de
	djnz l8b8ah
	ret
; 8B92h. Copies 3 bytes to DE and steps DE once more, B times.
ldi_3:
sub_8b92h:
	push bc
	ldi
	ldi
	ldi
	inc de
	pop bc
	djnz sub_8b92h
	ret
l8b9eh:
	ccf
	ld c,b
	and h
	ccf
	ld e,b
	xor b
	ld d,a
	ld l,b
	sub h
	ld h,a
	ld e,b
	sbc a,b
	ld h,a
	ld l,b
	sbc a,h
l8badh:
	ld c,b
	jr $-114
	ld b,a
	ld d,b
	sub b
	ld e,a
	jr z,l8b56h
	ret po
	nop
	nop
	ret po
	nop
	nop
l8bbch:
	ld b,a
	ret nc
	and h
	ld b,a
	ret po
	xor b
	ret po
	nop
	nop
	ret po
	nop
	nop
	ret po
	nop
	nop
l8bcbh:
	ld b,a
	or b
	and h
	ld b,a
l8bcfh:
	ret nz
	xor b
	ld l,a
	sub b
	and b
	ld h,a
	or b
	adc a,h
	ld h,a
	ret po
	and b
l8bdah:
	ld c,a
	jr z,l8b69h
	ld e,a
	jr nz,$-110
	ld e,a
	jr nc,l8b77h
	ld l,a
	jr nz,l8b7eh
	ld l,a
	jr nc,l8b85h
l8be9h:
	ld (hl),c
	rrca
	inc (hl)
	ld b,a
	ld d,b
	and h
	ld b,a
	ld h,b
	xor b
	ld h,a
	ld d,b
	adc a,h
	ret po
	nop
	nop
l8bf8h:
	ld c,a
	ld b,b
	and h
	ld c,a
	ld d,b
	xor b
l8bfeh:
	ld d,a
	djnz l8b8dh
	ld e,a
	ld c,b
	sub b
l8c04h:
	ld c,l
	ld a,(de)
	nop
	nop
	ld c,e
	jr nz,l8c0fh
	nop
	ld c,l
	jr nz,l8c17h
l8c0fh:
	nop
	ld (hl),b
	ld h,c
	djnz l8c14h
l8c14h:
	ld (hl),b
	ld h,c
	inc d
l8c17h:
	nop
l8c18h:
	ld c,l
	dec e
	inc c
	nop
	ld (hl),h
	ld e,a
	jr l8c20h
l8c20h:
	ld (hl),h
	ld e,a
	inc e
	nop
	ret po
	nop
	nop
	nop
	ret po
	nop
	nop
	nop
l8c2ch:
	ld a,d
	ld e,l
	jr nz,l8c30h
l8c30h:
	ld a,d
	ld e,l
	inc h
	nop
	ret po
	nop
	nop
	nop
	ret po
	nop
	nop
	nop
	ret po
	nop
	nop
	nop
l8c40h:
	ld d,a
	jr nc,l8bcfh
	ld c,a
	ld c,b
	xor b
l8c46h:
	ld h,(hl)
	sub b
	adc a,h
l8c49h:
	ld e,h
	sub b
	adc a,h
l8c4ch:
	ld d,b
	sub b
	adc a,h
l8c4fh:
	ld h,(hl)
	djnz l8c82h
	halt
	djnz l8c89h
l8c55h:
	ld c,a
	ret nz
	and b
	ret po
	nop
	nop
l8c5bh:
	ld l,c
	add a,a
	jr nc,l8cd8h
	add a,a
	inc (hl)
l8c61h:
	ld h,(hl)
	ld h,l
	jr nc,l8cdbh
	ld h,l
	inc (hl)
l8c67h:
	ld l,l
	defb 0ddh,030h,07dh ;illegal sequence
	inc (ix+027h)
	xor b
	inc (hl)
	cpl
	ld e,b
	adc a,h
	ccf
	ld d,b
	sub b
	ccf
	ld h,b
	sub h
	ld c,a
	ld d,b
	sbc a,b
	ld c,a
	ld h,b
	sbc a,h
	ld d,a
	add a,b
	and b
l8c82h:
	ld (hl),a
	add a,b
	and h
	ld (hl),a
	sub b
	xor b
	adc a,a
l8c89h:
	and b
	sub h
	sbc a,a
	sub b
	sbc a,b
	sbc a,a
	and b
	sbc a,h
l8c91h:
	rla
	ld d,b
l8c93h:
	and b
	daa
	add a,b
l8c96h:
	and h
	daa
	sub b
l8c99h:
	xor b
	ld b,a
	add a,b
l8c9ch:
	adc a,h
	ld b,a
	or b
	and b
	ld c,a
	ld b,b
	inc (hl)
	ld (hl),a
	and b
	and b
	add a,b
	ld d,b
	adc a,h
	adc a,b
	adc a,b
	sub b
	sbc a,b
	ld c,b
	sub b
l8cafh:
	sbc a,b
	xor b
	and b
	ret po
	nop
	nop
l8cb5h:
	jr nz,l8cc2h
	djnz l8cc0h
	djnz $+13
	djnz l8d04h
	nop
l8cbeh:
	jr nz,$+13
l8cc0h:
	djnz l8d09h
l8cc2h:
	nop
l8cc3h:
	djnz l8cd0h
	djnz l8d0eh
	nop
l8cc8h:
	ld d,d
	dec sp
	jr nc,l8d2ch
	dec sp
	inc (hl)
	ld c,b
	ld c,b
l8cd0h:
	jr c,$+72
	ld d,h
	inc a
	ld d,l
	ld c,b
	ld b,b
	ld d,l
l8cd8h:
	ld d,h
	ld b,h
l8cdah:
	ld (hl),a
l8cdbh:
	djnz l8d11h
	ret po
	nop
	nop
; 8CE0h. A selects a word at 8D05h. Clears CA31h and stores the next byte at CA30h.
word_05:
sub_8ce0h:
	ld hl,l8d05h
	call lookup_word
	xor a
	ld (0ca31h),a
	ld a,(hl)
	ld (0ca30h),a
	inc hl
	ld de,0dc00h
	ld b,00ah
l8cf4h:
	call sub_8b92h
	ld hl,0da00h
	ld de,0da01h
	ld bc,0009fh
	ld (hl),007h
	ldir
l8d04h:
	ret
l8d05h:
	rrca
	adc a,l
	ld l,08dh
l8d09h:
	ld c,l
	adc a,l
	ld l,h
	adc a,l
	adc a,e
l8d0eh:
	adc a,l
	ex af,af'
	ccf
l8d11h:
	jr l8c93h
	ld c,a
	jr l8c96h
	ld e,a
	jr l8c99h
	ld l,a
	jr l8c9ch
	ccf
	ld e,b
	add a,b
	ld c,a
	ld e,b
	add a,b
	ld e,a
	ld e,b
	add a,b
	ld l,a
	ld e,b
	add a,b
	ccf
	jr nc,l8cafh
	ld l,a
l8d2ch:
	jr nc,$-118
	ex af,af'
	ld c,a
	inc e
	add a,b
	ld e,a
	inc e
	add a,b
	ld l,a
	inc e
	add a,b
	ld a,a
	inc e
	add a,b
	ld c,a
	ld e,h
	add a,b
	ld e,a
	ld e,h
	add a,b
	ld l,a
	ld e,h
	add a,b
	ld a,a
	ld e,h
	add a,b
	ld c,a
	inc (hl)
	add a,h
	ld a,a
	inc (hl)
	adc a,b
	rlca
	ccf
	nop
	add a,b
	ld c,a
	nop
	add a,b
	ld e,a
	nop
	add a,b
	ld l,a
	nop
	add a,b
	ccf
	ld b,b
	add a,b
	ld c,a
	ld b,b
	add a,b
	ld e,a
	ld b,b
	add a,b
	ld l,a
	ld b,b
	add a,b
	ccf
	jr $-122
	ld l,a
	jr l8cf4h
	ex af,af'
	ccf
	sbc a,b
	add a,b
	ld c,a
	sbc a,b
	add a,b
	ld e,a
	sbc a,b
	add a,b
	ld l,a
	sbc a,b
	add a,b
	ccf
	ret pe
	add a,b
	ld c,a
	ret pe
	add a,b
	ld e,a
	ret pe
	add a,b
	ld l,a
	ret pe
	add a,b
	cpl
	cp b
	add a,h
	ld a,a
	cp b
	adc a,b
	rlca
	ccf
	add hl,de
	add a,b
	ld c,a
	add hl,de
	add a,b
	ld e,a
	add hl,de
	add a,b
	ld l,a
	add hl,de
	add a,b
	ccf
	ld h,c
	add a,b
	ld c,a
	ld h,c
	add a,b
	ld e,a
	ld h,c
	add a,b
	ld l,a
	ld h,c
	add a,b
	ccf
	dec (hl)
	add a,h
	ld l,a
	dec (hl)
	adc a,b
; 8DAAh. Counts CA31h down. Bit 2 clear fills A0h bytes of sprite_color with 0, otherwise with 7.
dn_31g:
sub_8daah:
	ld c,a
	ld hl,0ca31h
	dec (hl)
	ld a,(hl)
	bit 2,a
	ld a,007h
	jr nz,l8db7h
	xor a
l8db7h:
	ld hl,0da00h
	ld de,0da01h
	ld bc,0009fh
	ld (hl),a
	ldir
	ld a,(0ca31h)
	and 01fh
	ret nz
	ld hl,0ca30h
	dec (hl)
	ld a,(hl)
	cp 004h
	ret c
	ld a,c
	ld hl,l8dedh
	call lookup_word
	ld de,0dc00h
	ld b,00ah
l8dddh:
	ld a,(de)
	add a,(hl)
	ld (de),a
	inc de
	inc hl
	ld a,(de)
	add a,(hl)
	ld (de),a
	inc de
	inc de
	inc de
	inc hl
	dec b
	jr nz,l8dddh
	ret
l8dedh:
	rst 30h
	adc a,l
	dec bc
	adc a,(hl)
	rst 30h
	adc a,l
	dec de
	adc a,(hl)
	dec bc
	adc a,(hl)
	inc b
	inc b
	ld (bc),a
	inc b
	cp 004h
	call m,00404h
	call m,0fc02h
	cp 0fch
	call m,004fch
	nop
	call m,00400h
	ex af,af'
	nop
	ex af,af'
	call m,00408h
	ret m
	nop
	ret m
	call m,004f8h
	nop
	call m,00200h
	ld (bc),a
	ld bc,0ff02h
	ld (bc),a
	cp 002h
	ld (bc),a
	cp 001h
	cp 0ffh
	cp 0feh
	cp 002h
	nop
	cp 000h
; 8E2Fh. Stores A at CA3Bh and dispatches on CA2Dh.
st_3b:
l8e2fh:
	ld (0ca3bh),a
	ld a,(0ca2dh)
	call dispatch_a
	ld b,h
	adc a,(hl)
	ld c,e
	adc a,(hl)
	ld e,c
	adc a,(hl)
	ld l,c
	adc a,(hl)
	ld a,c
	adc a,(hl)
	add a,c
	adc a,(hl)
; 8E44h. Calls 8E88h. A is 40h.
c_88:
	call sub_8e88h
	ld a,040h
	jr l8e51h
; 8E4Bh. Counts CA32h down. Returns when it is not 0.
dn_32:
	ld hl,0ca32h
	dec (hl)
	ret nz
	xor a
l8e51h:
	ld (0ca32h),a
l8e54h:
	ld hl,0ca2dh
	inc (hl)
	ret
; 8E59h. Counts CA32h up. The low 2 bits set returns.
up_32:
	ld hl,0ca32h
	inc (hl)
	ld a,(hl)
	and 003h
	ret nz
	call sub_8eb9h
	ret nz
	xor a
	jp l8e51h
; 8E69h. Counts CA32h up. The low 3 bits set returns.
up_32b:
	ld hl,0ca32h
	inc (hl)
	ld a,(hl)
	and 007h
	ret nz
	call sub_8ed6h
	ret nz
	xor a
	jp l8e51h
; 8E79h. Counts CA32h down and jumps to 8E54h when it hits 0.
dn_32b:
	ld hl,0ca32h
	dec (hl)
	ret nz
	jp l8e54h
; 8E81h. Calls 8EF2h and returns when that is carry.
c_f2:
	call sub_8ef2h
	ret c
	jp l8148h
; 8E88h. CA3Bh selects the words at 8FB4h and 8FE0h.
word_b4:
sub_8e88h:
	ld a,(0ca3bh)
	ld hl,l8fb4h
	call lookup_word
	ld (0ca33h),hl
	ld a,(0ca3bh)
	ld hl,l8fe0h
	call lookup_word
	ld (0ca35h),hl
	ld a,(0ca3bh)
	ld hl,l8fcah
	call lookup_word
	ld (0ca37h),hl
	ld a,(0ca3bh)
	ld hl,l8ff6h
	call lookup_word
	ld (0ca39h),hl
	ret
; 8EB9h. DE is the word at CA33h and HL is the word at CA35h. Pages bank 35h.
de_33:
sub_8eb9h:
	ld de,(0ca33h)
	ld hl,(0ca35h)
	call page_a000_35
	call sub_8ef4h
	ld a,(hl)
	inc a
	jp z,page_pair_0d
	inc hl
	ld (0ca35h),hl
	ld (0ca33h),de
	jp page_pair_0d
; 8ED6h. DE is the word at CA37h and HL is the word at CA39h. Pages bank 35h.
de_37:
sub_8ed6h:
	ld de,(0ca37h)
	ld hl,(0ca39h)
	call page_a000_35
	call sub_8f22h
	ld a,(hl)
	inc a
	jp z,page_pair_0d
	ld (0ca39h),hl
	ld (0ca37h),de
	jp page_pair_0d
; 8EF2h. Clears A and returns.
a_0:
sub_8ef2h:
	xor a
	ret
; 8EF4h. BC is 0808h and A is 2. Calls hmmm.
box_2:
sub_8ef4h:
	push hl
	push de
	call sub_8f0ah
	pop de
	push de
	ld bc,00808h
	ld a,002h
	call hmmm
	pop de
	pop hl
	inc hl
	ld a,(hl)
	add a,d
	ld d,a
	ret
; 8F0Ah. The high 3 bits of the byte at HL, shifted right twice, are D. CA2Ch of 21h subtracts 40h.
msk_e0:
sub_8f0ah:
	ld a,(hl)
	and 0e0h
	rra
	rra
	ld d,a
	ld a,(0ca2ch)
	cp 021h
	ld a,d
	jr nz,l8f1ah
	sub 040h
l8f1ah:
	ld e,a
	ld a,(hl)
	add a,a
	add a,a
	add a,a
	ld d,a
	ex de,hl
	ret
; 8F22h. Draws two 0808h blocks with A of 2.
two_8:
sub_8f22h:
	push de
	push hl
	push de
	call sub_8f0ah
	pop de
	push de
	ld bc,00808h
	ld a,002h
	call hmmm
	pop de
	pop hl
	inc hl
	ld a,e
	add a,008h
	ld e,a
	push hl
	push de
	call sub_8f0ah
	pop de
	push de
	ld bc,00808h
	ld a,002h
	call hmmm
	pop de
	pop hl
	inc hl
	pop de
	ld a,(hl)
	cp 0ffh
	jr z,l8f5bh
	bit 7,a
	ld a,008h
	jr z,l8f5bh
	ld a,(hl)
	and 07fh
	inc hl
l8f5bh:
	add a,d
	ld d,a
	ret
l8f5eh:
	ld (bc),a
	ld b,b
	nop
	inc bc
	jr nz,l8f64h
l8f64h:
	inc b
	ld h,b
	nop
	dec b
	ld (hl),a
	rlca
	rlca
	ld (hl),b
	nop
	ex af,af'
	ld b,b
	nop
	ld a,(bc)
	ld (hl),b
	nop
	dec bc
	ld d,b
	nop
	inc c
	jr nc,l8f79h
l8f79h:
	dec c
	jr nc,l8f7ch
l8f7ch:
	ld c,020h
	nop
	rrca
	nop
	nop
	rst 38h
l8f83h:
	nop
	nop
	nop
	ld bc,00403h
	ld (bc),a
	inc b
	dec b
	inc bc
	ld b,007h
	inc b
	ld b,a
	ld b,005h
	nop
	dec b
	ld b,000h
	inc bc
	rlca
	ld (hl),a
	rlca
	ex af,af'
	ld (de),a
	ld (bc),a
	add hl,bc
	ld b,000h
	ld a,(bc)
	ld (hl),b
	nop
	dec bc
	ld (hl),b
	rlca
	inc c
	ld (hl),b
	inc bc
	dec c
	ld b,h
	inc b
	ld c,033h
	inc bc
	rrca
	nop
	nop
	rst 38h
l8fb4h:
	ld d,h
	ld l,054h
	sbc a,l
	ld d,h
	sbc a,h
	ld d,h
	ld hl,0a054h
	ld d,h
	sbc a,h
	ld d,h
	xor c
	ld d,h
	ld hl,03154h
	ld d,h
	sbc a,a
	ld d,h
	and b
l8fcah:
	ld l,b
	ld hl,(l9068h)
	ld l,b
	adc a,d
	ld l,b
	inc c
	ld l,b
	and b
	ld l,b
	adc a,h
	ld l,b
	adc a,h
	ld l,b
	inc c
	ld l,b
	inc c
	ld l,b
	add a,b
	ld l,b
	adc a,b
l8fe0h:
	dec (hl)
	cp a
	dec (hl)
	cp a
	ld d,e
	cp a
	adc a,c
	cp a
	adc a,c
	cp a
	and a
	cp a
	dec h
	cp a
	in a,(0bfh)
	ld (hl),c
	cp a
	rrca
	cp a
	rst 0
	cp a
l8ff6h:
	ld (de),a
	cp (hl)
	daa
	cp (hl)
	ld b,d
	cp (hl)
	ld e,a
	cp (hl)
	cp h
	cp (hl)
	ld a,h
	cp (hl)
	rst 30h
	cp l
	sbc a,d
	cp (hl)
	ex de,hl
	cp (hl)
	call z,0f7beh
	cp l
; 900Ch. Saves HL and DE. Calls rect with DE of 6848h, C of 6, and A of 0.
rect_48:
sub_900ch:
	push hl
	push de
	ld de,06848h
	ld c,006h
	xor a
	call rect
	pop de
	pop hl
	push hl
	ld b,008h
l901ch:
	push bc
	ld a,l
	add a,008h
	ld l,a
	push hl
	ld b,068h
	ld c,006h
	ld a,000h
	call line_x
	pop hl
	pop bc
	djnz l901ch
	pop hl
	ld b,00ch
l9032h:
	push bc
	ld a,h
	add a,008h
	ld h,a
	push hl
	ld b,048h
	ld c,006h
l903ch:
	ld a,000h
	call line_y
	pop hl
	pop bc
	djnz l9032h
	ret
; 9046h. Twice CA30h selects a byte pair at 905Dh.
dbl_30:
sub_9046h:
	ld a,(0ca30h)
	add a,a
	ld hl,l905dh
	call add_hl_a
	ld a,(hl)
	inc hl
	ld l,(hl)
	ld h,a
	ld de,04434h
	ld c,006h
	xor a
	jp rect
l905dh:
	ld d,00eh
	ld e,(hl)
l9060h:
	ld c,0a6h
	ld c,016h
	ld c,(hl)
	ld e,(hl)
	ld c,(hl)
	and (hl)
l9068h:
	ld c,(hl)
	ld d,08eh
	ld e,(hl)
	adc a,(hl)
	and (hl)
	adc a,(hl)
; 906Fh. Four times CA30h selects a record at 908Ah. BC is 4030h and A is 1.
quad_30:
sub_906fh:
	ld a,(0ca30h)
	add a,a
	add a,a
	ld hl,l908ah
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld bc,04030h
	ld a,001h
	jp hmmm
l908ah:
	djnz $+26
	nop
	nop
	djnz $+98
	djnz $+66
	djnz l903ch
	nop
	jr nc,l90e7h
	jr l90d9h
	jr nc,l90ebh
	ld h,b
	jr nc,l90a6h
	ld d,b
	xor b
l90a0h:
	ld b,b
	ld b,b
	sub b
	jr l9105h
	nop
l90a6h:
	sub b
	ld h,b
	ld l,b
	jr nz,$-110
	xor b
	ld h,b
	ld b,b
; 90AEh. The top 3 bits of CA2Eh select a pair at 90E7h and add it into sprite_attr.
msk_e0b:
sub_90aeh:
	ld hl,(0ca2eh)
	ld a,l
	and 0e0h
	rra
	rra
	rra
	rra
	ld de,l90e7h
	call add_de_a
	ld b,004h
	ld hl,0dc08h
l90c3h:
	ld a,(de)
	add a,(hl)
	ld (hl),a
	inc de
	inc hl
	ld a,(de)
	add a,(hl)
	ld (hl),a
	dec de
	inc hl
	inc hl
	inc hl
	djnz l90c3h
	ld de,0dc00h
	ld b,002h
	ld hl,0ca2eh
l90d9h:
	bit 2,(hl)
	ld hl,l8cc8h
	jp nz,sub_8b92h
	ld hl,l8cdah
	jp sub_8b92h
l90e7h:
	ld (bc),a
	cp 000h
	ld (bc),a
l90ebh:
	cp 0feh
	ld (bc),a
	nop
	cp 002h
	ld (bc),a
	nop
	nop
	cp 0feh
	ld (bc),a
; 90F7h. CA2Eh masked to 3 set returns. Otherwise walks 10h words at F680h.
msk_03:
sub_90f7h:
	ld a,(0ca2eh)
	and 003h
	ret nz
	ld hl,0f680h
	ld b,000h
	ld e,000h
l9104h:
	push hl
l9105h:
	push de
	push bc
	call sub_9135h
	ld a,e
	or d
	pop bc
	pop de
	or e
	ld e,a
	pop hl
	inc hl
	inc hl
	inc b
	ld a,b
	cp 010h
	jr nz,l9104h
	ld a,e
	and a
	ret
; 911Ch. The high nibble of E, minus 10h when it is set, becomes D.
hi_e:
sub_911ch:
	ld a,e
	and 0f0h
	jr z,l9123h
	sub 010h
l9123h:
	ld d,a
	ld a,e
	and 00fh
	jr z,l912ah
	dec a
l912ah:
	or d
	ld d,a
	ret
; 912Dh. The low nibble of E, minus 1 when it is set, becomes E.
lo_ed:
sub_912dh:
	ld a,e
	and 00fh
	jr z,l9133h
	dec a
l9133h:
	ld e,a
	ret
; 9135h. Saves BC. Reads two VRAM bytes into E and B.
rd_2:
sub_9135h:
	push bc
	xor a
	call vram_read1
	ld e,a
	inc hl
	xor a
	call vram_read1
	ld b,a
	call sub_911ch
	ld e,b
	call sub_912dh
	pop bc
	push bc
	ld a,b
	push de
	call set_color
	pop de
	pop bc
	ret
; 9152h. Clears 30h bytes at E900h, then writes 10h index bytes and an FFh.
clr_e9:
sub_9152h:
	ld hl,0e900h
	ld de,0e901h
	ld bc,00030h
	ld (hl),000h
	ldir
	xor a
	ld b,010h
	ld hl,0e900h
l9165h:
	ld (hl),a
	inc hl
	inc hl
	inc hl
	inc a
	djnz l9165h
	ld (hl),0ffh
	ret
; 916Fh. CA2Eh masked to 7 set returns.
msk_07b:
sub_916fh:
	ld a,(0ca2eh)
	and 007h
	ret nz
; 9175h. Clears CA2Bh and walks the 10h nibbles at E901h.
clr_2b:
sub_9175h:
	ld a,000h
; 9177h. Stores A at CA2Bh and walks the 10h nibbles at E901h.
st_2b:
sub_9177h:
	ld (0ca2bh),a
	push de
	ld hl,0e901h
	ld b,010h
l9180h:
	push bc
	ld a,(de)
	and 0f0h
	ld b,a
	ld a,(hl)
	and 0f0h
	cp b
	jr z,l9198h
	push af
	ld a,(0ca2bh)
	and a
	ld b,010h
	jr z,l9196h
	ld b,0f0h
l9196h:
	pop af
	add a,b
l9198h:
	ld c,a
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	jr z,l91b0h
	push af
	ld a,(0ca2bh)
	and a
	ld b,001h
	jr z,l91aeh
	ld b,0ffh
l91aeh:
	pop af
	add a,b
l91b0h:
	or c
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	jr z,l91cbh
	push af
	ld a,(0ca2bh)
	and a
	ld b,001h
	jr z,l91c9h
	ld b,0ffh
l91c9h:
	pop af
	add a,b
l91cbh:
	ld (hl),a
	inc hl
	inc hl
	inc de
	pop bc
	djnz l9180h
	pop de
	ld hl,0e901h
	ld b,010h
l91d8h:
	ld a,(de)
	cp (hl)
	jr nz,l91e7h
	inc de
	inc hl
	ld a,(de)
	cp (hl)
	jr nz,l91e7h
	inc hl
	inc hl
	inc de
	djnz l91d8h
l91e7h:
	push af
	ld hl,0e900h
	call set_colors
	pop af
	ret
; 91F0h. Clears 30h bytes at E900h, then fills 10h records from 9258h.
fill_58:
sub_91f0h:
	ld hl,0e900h
	ld de,0e901h
	ld bc,00030h
	ld (hl),000h
	ldir
	xor a
	ld b,010h
	ld hl,0e900h
	ld de,l9258h
l9206h:
	ld (hl),a
	push af
	inc hl
	ld a,(de)
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	ld (hl),a
	inc de
	inc hl
	pop af
	inc a
	djnz l9206h
	ld (hl),0ffh
	ret
l9218h:
	nop
	nop
	inc bc
	inc b
	inc b
	dec b
	ld b,007h
	ld b,a
	ld b,000h
	dec b
	nop
	inc bc
	ld (hl),a
	rlca
	ld (de),a
	ld (bc),a
	ld b,000h
	ld (hl),b
	nop
	ld (hl),b
	rlca
	ld (hl),b
	inc bc
	ld b,h
	inc b
	inc sp
	inc bc
	nop
	nop
l9238h:
	nop
	nop
	inc bc
	inc b
	inc b
	dec b
	ld b,007h
	ld b,a
	ld b,000h
	dec b
	nop
	inc bc
	ld (hl),a
	rlca
	ld (de),a
	ld (bc),a
	ld b,000h
	ld (hl),b
	nop
	ld (hl),b
	rlca
	ld (hl),b
	inc bc
	ld b,h
	inc b
	inc sp
	inc bc
	nop
	nop
l9258h:
	nop
	nop
	ld de,06001h
	inc b
	jr nc,l9262h
	nop
	nop
l9262h:
	nop
	nop
	ld h,a
	rlca
	nop
	nop
	daa
	dec b
	rlca
	inc bc
	ld (hl),b
	nop
	ld h,h
	dec b
	ld d,b
	inc bc
	ld (bc),a
	inc b
	ld bc,00002h
	nop
l9278h:
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
	ld (hl),a
	rlca
l9298h:
	nop
	nop
	ld bc,00101h
	ld (bc),a
	ld (bc),a
	inc bc
	inc bc
	inc b
	inc b
	ld b,055h
	rlca
	ld h,(hl)
	ld b,044h
	inc b
	nop
	ld b,070h
	nop
	ld (hl),b
	rlca
	ld h,b
	inc b
	ld h,b
	inc bc
	jr nc,l92b8h
	nop
	nop
l92b8h:
	ld b,h
	ld d,b
	dec d
	add hl,de
	jr l92c9h
	rla
	inc de
	ret p
	ld a,(de)
	inc e
	rrca
	dec e
	rrca
	jr $+32
	dec e
l92c9h:
	cp 070h
	ld h,b
	ld (bc),a
	ld a,(bc)
	ld a,(bc)
	ld bc,0cdffh
	pop af
	ld b,l
	call page_a000_38
	ld hl,0ae95h
	call set_colors
	ld b,00fh
	ld c,007h
	call WRTVDP
	ld hl,02840h
	ld bc,0a848h
	xor a
	ld d,003h
	call hmmv
	ld hl,0aee6h
	ld de,00800h
	ld bc,00d01h
	call glyph_run
	ld hl,0af4eh
	ld de,07000h
	ld bc,00d02h
	call glyph_run
	ld hl,0afb6h
	ld de,0d800h
	ld bc,01a03h
	call glyph_run
	ld de,04040h
	ld hl,0aea5h
	call sub_9351h
	call page_a000_0e
	call screen_on
	ld hl,0ca12h
	ld (hl),03ch
	inc hl
	ld (hl),031h
	inc hl
	ld (hl),000h
	ret
; 932Fh. Counts CA12h down. Bit 0 set returns.
dn_12:
	ld hl,0ca12h
	dec (hl)
	ld a,(hl)
	and 001h
	ret nz
	inc hl
	dec (hl)
	jr nz,l9341h
	ld a,001h
	ld (0ca14h),a
	ret
; 9341h. A is 31h minus the byte at HL. B is A8h. A is 3 and it jumps to hmmm.
sub_31:
l9341h:
	ld a,031h
	sub (hl)
	ld c,a
	ld b,0a8h
	ld hl,02840h
	ld d,h
	ld e,l
	ld a,003h
	jp hmmm
; 9351h. Saves DE. A byte of FFh at HL pops DE and returns.
walk_ff:
sub_9351h:
	push de
l9352h:
	ld a,(hl)
	inc hl
	ld c,a
	inc a
	jr z,l936fh
	inc a
	jr nz,l9366h
	pop de
	ld a,(hl)
	inc hl
	add a,d
	ld d,a
	ld a,008h
	add a,e
	ld e,a
	jr sub_9351h
l9366h:
	ld a,c
	call hmmm8_page33
	call step_xy8
	jr l9352h
; 936Fh. Pops DE and returns.
pop_de:
l936fh:
	pop de
	ret
; 9371h. Stores 1 at CADAh and C at CADBh. Copies 31h bytes to E900h.
st_01da:
sub_9371h:
	ld a,001h
	ld (0cadah),a
	ld a,c
	ld (0cadbh),a
	xor a
	ld (0cadch),a
	ld de,0e900h
	ld bc,00031h
	ldir
	ret
; 9387h. CADAh of 0 returns. Otherwise counts CADBh down.
z_da:
sub_9387h:
	ld a,(0cadah)
	or a
	ret z
	ld hl,0cadbh
	dec (hl)
	ret nz
	ld (hl),c
	ld hl,0e900h
	ld b,010h
l9397h:
	ld a,(hl)
	cp 0ffh
	jr z,l93aeh
	inc hl
	push hl
	push bc
	call sub_93bch
	ld hl,0e900h
	call set_colors
	pop bc
	pop hl
	inc hl
	inc hl
	djnz l9397h
l93aeh:
	call sub_93ddh
	ld hl,0cadch
	inc (hl)
	ld a,(hl)
	cp 003h
	ret c
	ld (hl),000h
	ret
; 93BCh. Calls 93C4h and 93D2h.
nib_both:
sub_93bch:
	call sub_93c4h
	call sub_93d2h
	jr l93dah
; 93C4h. The high nibble of the byte at HL of 0 returns. Otherwise subtracts 10h.
hi_10:
sub_93c4h:
	ld a,(hl)
	and 0f0h
	ret z
	ld a,(hl)
	sub 010h
	ld b,a
	ld a,(hl)
	and 00fh
	or b
	ld (hl),a
	ret
; 93D2h. The low nibble of the byte at HL of 0 returns. Otherwise counts it down.
lo_1:
sub_93d2h:
	ld a,(hl)
	and 00fh
	ret z
	ld a,(hl)
	dec a
	ld (hl),a
	ret
; 93DAh. Steps HL and jumps to 93D2h.
step_d2:
l93dah:
	inc hl
	jr sub_93d2h
; 93DDh. Walks 11h records at E900h. A zero pair clears CADAh.
scan_11:
sub_93ddh:
	ld hl,0e900h
	ld b,011h
l93e2h:
	ld a,(hl)
	cp 0ffh
	jr z,l93f2h
	inc hl
	ld a,(hl)
	or a
	ret nz
	inc hl
	ld a,(hl)
	or a
	ret nz
	inc hl
	djnz l93e2h
l93f2h:
	xor a
	ld (0cadah),a
	ret
; 93F7h. Stores 2 at CADAh and C at CADBh. Copies 31h bytes to E900h.
st_02da:
l93f7h:
	ld a,002h
	ld (0cadah),a
	ld a,c
	ld (0cadbh),a
	xor a
	ld (0cadch),a
	ld de,0e900h
	ld bc,00031h
	ldir
	ld b,010h
	xor a
	ld hl,0e900h
l9412h:
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	djnz l9412h
	ret
; 941Ah. Returns unless CADAh is 2. Counts CADBh down.
cp_02da:
sub_941ah:
	ld a,(0cadah)
	cp 002h
	ret nz
	ld hl,0cadbh
	dec (hl)
	ret nz
	ld (hl),c
	push de
	ld hl,0e900h
	ld b,010h
l942ch:
	ld a,(hl)
	cp 0ffh
	jr z,l9448h
	inc hl
	inc de
	push hl
	push de
	push bc
	call sub_9457h
	ld hl,0e900h
	call set_colors
	pop bc
	pop de
	pop hl
	inc hl
	inc hl
	inc de
	inc de
	djnz l942ch
l9448h:
	pop de
	call sub_948eh
	ld hl,0cadch
	inc (hl)
	ld a,(hl)
	cp 003h
	ret c
	ld (hl),000h
	ret
; 9457h. Calls 945Fh and 9475h.
both_nib:
sub_9457h:
	call sub_945fh
	call sub_9475h
	jr l948ah
; 945Fh. Compares the high nibbles at DE and HL. The byte at HL steps toward DE.
hi_cmp:
sub_945fh:
	ld a,(de)
	and 0f0h
	ld b,a
	ld a,(hl)
	and 0f0h
	cp b
	ret z
	add a,010h
	cp b
	jr c,l946eh
	ld a,b
l946eh:
	ld b,a
	ld a,(hl)
	and 00fh
	or b
	ld (hl),a
	ret
; 9475h. Compares the low nibbles at DE and HL. The byte at HL steps toward DE.
lo_cmp:
sub_9475h:
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	ret z
	inc a
	cp b
	jr c,l9483h
	ld a,b
l9483h:
	ld b,a
	ld a,(hl)
	and 0f0h
	or b
	ld (hl),a
	ret
; 948Ah. Steps HL and DE and jumps to 9475h.
step_75:
l948ah:
	inc hl
	inc de
	jr sub_9475h
; 948Eh. Compares 31h bytes at E900h with DE. A match clears CADAh.
scan_31:
sub_948eh:
	ld hl,0e900h
	ld b,031h
l9493h:
	ld a,(de)
	cp 0ffh
	jr z,l949eh
	cp (hl)
	ret nz
	inc hl
	inc de
	djnz l9493h
l949eh:
	xor a
	ld (0cadah),a
	ret
; 94A3h. Stores 3 at CADAh and C at CADBh. Copies 31h bytes to E900h.
st_03da:
sub_94a3h:
	ld a,003h
	ld (0cadah),a
	ld a,c
	ld (0cadbh),a
	ld de,0e900h
	ld bc,00031h
	ldir
	ret
; 94B5h. Returns unless CADAh is 3. Counts CADBh down.
cp_03da:
sub_94b5h:
	ld a,(0cadah)
	cp 003h
	ret nz
	ld hl,0cadbh
	dec (hl)
	ret nz
	ld (hl),c
	ld hl,0e900h
	ld b,010h
l94c6h:
	ld a,(hl)
	cp 0ffh
	jr z,l94ddh
	inc hl
	push hl
	push bc
	call sub_94e1h
	ld hl,0e900h
	call set_colors
	pop bc
	pop hl
	inc hl
	inc hl
	djnz l94c6h
l94ddh:
	call sub_9506h
	ret
; 94E1h. Calls 94E9h and 94F9h.
both_79:
sub_94e1h:
	call sub_94e9h
	call sub_94f9h
	jr l9503h
; 94E9h. The high nibble of 7 returns. Otherwise adds 10h to the byte at HL.
hi_70:
sub_94e9h:
	ld a,(hl)
	and 0f0h
	cp 070h
	ret z
	ld a,(hl)
	add a,010h
	ld b,a
	ld a,(hl)
	and 00fh
	or b
	ld (hl),a
	ret
; 94F9h. The low nibble of 7 returns. Otherwise counts the byte at HL up.
lo_7:
sub_94f9h:
	ld a,(hl)
	and 00fh
	cp 007h
	ret z
	ld a,(hl)
	inc a
	ld (hl),a
	ret
; 9503h. Steps HL and jumps to 94F9h.
step_f9:
l9503h:
	inc hl
	jr sub_94f9h
; 9506h. Walks 11h records at E900h. Bytes 77h and 07h clear CADAh.
scan_77:
sub_9506h:
	ld hl,0e900h
	ld b,011h
l950bh:
	ld a,(hl)
	cp 0ffh
	jr z,l951dh
	inc hl
	ld a,(hl)
	cp 077h
	ret nz
	inc hl
	ld a,(hl)
	cp 007h
	ret nz
	inc hl
	djnz l950bh
l951dh:
	xor a
l951eh:
	ld (0cadah),a
	ret
; 9522h. Pages bank 36h. Draws the lists at BF21h and BF8Bh.
pg_36:
sub_9522h:
	call page_a000_36
	ld de,0bea0h
	ld hl,0bf21h
	call draw_40
	ld de,0bea0h
	ld hl,0bf8bh
	call draw_60
	jp page_pair_0d
; 953Ah. Pages bank 36h and draws the list at BFCDh.
pg_36b:
sub_953ah:
	call page_a000_36
	ld de,0bea0h
	ld hl,0bfcdh
	call draw_60
	jp page_pair_0d
; 9549h. Pages bank 36h and unpacks the header at A188h.
pg_36c:
sub_9549h:
	call page_a000_36
	ld de,0a188h
	call unpack_vram_hdr
	jp page_pair_0d
; 9555h. Counts D705h up and dispatches on D701h.
up_05:
	ld hl,0d705h
	inc (hl)
	ld a,(0d701h)
	call dispatch_a
	sbc a,l
	sub l
	or b
	sub l
	sub 095h
	ld b,b
	sub (hl)
	and e
	sub (hl)
	cp c
	sub (hl)
	rst 20h
	sub (hl)
	ld sp,hl
	sub (hl)
	dec d
	sub a
	ld b,c
	sub a
	ld c,(hl)
	sub a
	ld l,e
	sub a
	add a,097h
	adc a,097h
	sbc a,097h
	rra
	sbc a,b
	and c
	sbc a,b
	or h
	sbc a,b
	djnz l951eh
	ld a,(de)
	sbc a,c
	ld (0ce99h),hl
	sbc a,c
	ex (sp),hl
	sbc a,c
	ld bc,01f9ah
	sbc a,d
	add hl,hl
	sbc a,d
	ld b,(hl)
	sbc a,d
	ld e,e
	sbc a,d
	adc a,09ch
	call c,0ee9ch
	sbc a,h
; 959Dh. Writes VDP register 1 with B of 6. C is 1.
vdp_01:
	ld bc,00600h
	call WRTVDP
	ld c,001h
	ld hl,l9fc1h
	call sub_9371h
	call 06be8h
	jr l960eh
; 95B0h. C is 1 and it calls 9387h. CADAh set returns.
c_01da:
	ld c,001h
	call sub_9387h
	ld a,(0cadah)
	or a
	ret nz
	ld hl,001a4h
	ld (0d713h),hl
	call screen_off
	xor a
	ld hl,0ca42h
	ld (hl),a
	call show_page
	call sub_9620h
	call clear_sprites
	call clear_sat
	jr l960eh
; 95D6h. Calls 9613h and counts the word at D713h down.
dn_13:
	call sub_9613h
	ld hl,(0d713h)
	dec hl
	ld (0d713h),hl
	ld a,h
	or l
	ret nz
	call screen_off
	call sub_962eh
	ld hl,l9ff2h
	call set_colors
	call screen_on
	call 06f07h
	call 06f19h
	call sub_9522h
	call 0715eh
	call sub_9549h
	ld hl,0d703h
	ld (hl),006h
	ld hl,0d70bh
	ld (hl),001h
	inc l
	ld (hl),000h
l960eh:
	ld hl,0d701h
	inc (hl)
	ret
; 9613h. The word at D713h equal to 00B4h jumps to 6CB2h.
cp_b4:
sub_9613h:
	ld hl,(0d713h)
	ld de,000b4h
	and a
	sbc hl,de
	jp z,06cb2h
	ret
; 9620h. A is 2 and it calls hmmv_00.
a_02hm:
sub_9620h:
	ld a,002h
	call hmmv_00
; 9625h. A is 1 and it calls hmmv_00.
a_01hm:
sub_9625h:
	ld a,001h
	call hmmv_00
; 962Ah. A is 0 and it jumps to hmmv_00.
a_00hm:
sub_962ah:
	xor a
	jp hmmv_00
; 962Eh. A is 0 and it calls 9634h.
a_00r:
sub_962eh:
	xor a
	call sub_9634h
; 9632h. A is 1. HL is 4040h and BC is 8058h.
a_01r:
sub_9632h:
	ld a,001h
; 9634h. HL is 4040h, BC is 8058h, and D is A. A is 77h and it jumps to hmmv.
hl_4040:
sub_9634h:
	ld hl,04040h
	ld bc,08058h
	ld d,a
	ld a,077h
	jp hmmv
; 9640h. Calls 9EC8h, 9DA7h, and 9D0Dh. Counts D703h down.
dn_03:
	call sub_9ec8h
	call sub_9da7h
	call sub_9d0dh
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),004h
	call sub_9668h
	call sub_9674h
	call sub_9685h
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
	cp 058h
	ret c
	ld hl,0d703h
	ld (hl),000h
	jr l960eh
; 9668h. Writes VDP register 17h. B is D706h.
vdp_17b:
sub_9668h:
	call vdp_wait
	ld a,(0d706h)
	ld b,a
	ld c,017h
	jp WRTVDP
; 9674h. E is D706h plus 40h. D is 1 and A is 1.
e_40:
sub_9674h:
	ld a,040h
	ld hl,0d706h
	add a,(hl)
	ld e,a
	ld hl,04000h
	ld d,001h
	ld a,001h
	jp ymmm
; 9685h. E is D706h. D is 1 and A is 1.
e_06:
sub_9685h:
	ld hl,0d706h
	ld e,(hl)
	ld a,e
	ld b,e
	cp 058h
	jr c,l9692h
	sub 058h
	ld b,a
l9692h:
	ld a,040h
	add a,b
	ld l,a
	ld h,040h
	ld d,001h
	ld a,098h
	add a,e
	ld e,a
	ld a,001h
	jp ymmm
; 96A3h. Calls 9EC8h, 9DA7h, and 9D0Dh. Counts D703h down and reloads it with 2.
dn_03b:
	call sub_9ec8h
	call sub_9da7h
	call sub_9d0dh
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),002h
	call sub_9632h
	jp l960eh
; 96B9h. Calls 9EC8h, 9DA7h, and 9D0Dh. Counts D703h down.
dn_03c:
	call sub_9ec8h
	call sub_9da7h
	call sub_9d0dh
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),002h
	call sub_9668h
	call sub_9674h
	call sub_9685h
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
	cp 084h
	jp z,06be8h
	cp 0b0h
	ret c
	ld hl,0d703h
	ld (hl),040h
	jp l960eh
; 96E7h. Calls 9DA7h. Counts D703h down and reloads it with 8.
dn_03d:
	call sub_9da7h
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),008h
	ld hl,0d706h
	ld (hl),007h
	jp l960eh
; 96F9h. Counts D703h down. Reloads it with 6 and counts D706h down.
dn_03e:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d706h
	dec (hl)
	ld a,(hl)
	call z,l960eh
l9708h:
	ld e,a
	ld d,a
	rlca
	rlca
	rlca
	rlca
	or d
	ld d,a
	ld a,007h
	jp set_color
; 9715h. Calls screen_off and 962Ah. Writes VDP register 17h with B of 0.
off_00:
	call screen_off
	call sub_962ah
	ld b,000h
	ld c,017h
	call WRTVDP
	call clear_sprites
	ld hl,0a01dh
	call set_colors
	call 07190h
	call screen_on
	call 06bc0h
	ld a,0c0h
	ld (0d709h),a
	ld hl,0d703h
	ld (hl),080h
	jp l960eh
	call sub_9f4ch
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),004h
	jp l960eh
	call sub_9efdh
	call sub_9f4ch
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),004h
	ld hl,0d709h
	dec (hl)
	ld a,(hl)
	cp 080h
	ret nc
	ld hl,0d70ah
	ld (hl),000h
	jp l960eh
	call sub_9f29h
	call sub_9f4ch
	ld hl,0d703h
	dec (hl)
	ret nz
	ld a,(0d70ah)
	cp 006h
	ld a,012h
	jr nc,l9781h
	ld a,006h
l9781h:
	ld (hl),a
	call sub_9799h
	ld a,c
	cp 006h
	jr nc,l978eh
	ld hl,0d709h
	dec (hl)
l978eh:
	cp 009h
	ret c
	ld hl,0d70ah
	ld (hl),009h
	jp l960eh
sub_9799h:
	call sub_97a9h
	ld hl,0d70ah
	ld a,c
	cp 006h
	jr nc,l97a6h
	ld (hl),c
	ret
l97a6h:
	inc (hl)
	ld c,(hl)
	ret
sub_97a9h:
	ld a,(0d709h)
	cp 07ch
	ret nc
	ld c,001h
	cp 078h
	ret nc
	inc c
	cp 074h
	ret nc
	inc c
	cp 070h
	ret nc
	inc c
	cp 06eh
	ret nc
	inc c
	cp 06ch
	ret nc
	inc c
	ret
	ld hl,0d703h
	ld (hl),080h
	jp l960eh
	call sub_9f29h
	call sub_9f4ch
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),080h
	jp l960eh
	call sub_9f4ch
	ld hl,0d703h
	dec (hl)
	ret nz
	call clear_sprites
	ld hl,0d706h
	ld (hl),000h
	ld hl,04038h
	ld de,00000h
	ld bc,l8060h
	ld a,008h
	call hmmm
	ld hl,00060h
	ld d,002h
	ld bc,l90a0h
	xor a
	call hmmv
	xor a
	ld hl,0d70fh
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld de,0aa98h
	ld (hl),e
	inc l
	ld (hl),d
	ld hl,0aa98h
	call 06460h
	jp l960eh
	ld hl,0d70fh
	inc (hl)
	ld a,(hl)
	and 00fh
	call z,sub_9871h
	ld a,(0d710h)
	xor 001h
	ld (0d710h),a
	ld hl,03838h
	ld bc,l9060h
	ld d,a
	push af
	xor a
	call hmmv
	pop af
	ld hl,00000h
	ld de,04038h
	ld bc,l8060h
	rlca
l9848h:
	rlca
	or 002h
	call hmmm
	ld hl,00090h
	ld a,(0d70fh)
	add a,l
	ld l,a
	ld de,03838h
	ld a,(0d710h)
	rlca
	rlca
	rlca
	rlca
	or 088h
	ld bc,l9060h
	call lmmm
	call vdp_wait
	ld a,(0d710h)
	jp show_page
sub_9871h:
	ld (hl),000h
	ld hl,000a0h
	ld de,00090h
	ld bc,l9060h
	ld a,00ah
	call hmmm
	ld hl,(0d711h)
	ld de,00012h
	add hl,de
	ld (0d711h),hl
	call 0646fh
	jr z,l9896h
	ld hl,(0d711h)
	jp 06460h
l9896h:
	ld hl,0d703h
	ld (hl),0ffh
	call sub_953ah
	jp l960eh
	ld hl,0d703h
	dec (hl)
	ret nz
	ld c,001h
	ld hl,0a01dh
	call sub_9371h
	call 06be8h
	jp l960eh
	ld c,001h
	call sub_9387h
	ld a,(0cadah)
	or a
	ret nz
	call screen_off
	call clear_sprites
	call sub_9625h
	xor a
	ld (0ca42h),a
	call show_page
	call screen_on
	ld hl,0a01dh
	call set_colors
	call sub_98eah
	xor a
	ld hl,0d706h
	ld (hl),a
	ld hl,0d702h
	ld (hl),a
	xor a
	ld (0d703h),a
	jp l960eh
sub_98eah:
	ld hl,05030h
	ld bc,07040h
	ld a,0bbh
	ld d,001h
	call hmmv
	ld hl,0c030h
	ld bc,04040h
	xor a
	ld d,001h
	call hmmv
	ld a,001h
	ld (0ca42h),a
	call 07179h
	xor a
	ld (0ca42h),a
	ret
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),0f0h
	jp l960eh
	ld hl,0d703h
	dec (hl)
	ret nz
	jp l960eh
	ld a,(0d702h)
	call dispatch_a
	jr nc,$-101
	dec sp
	sbc a,c
	ld c,d
	sbc a,c
	and h
	sbc a,c
	call 064a5h
	call 064ddh
l9936h:
	ld hl,0d702h
	inc (hl)
	ret
	call 06585h
	ld a,(0e220h)
	or a
	ret nz
	ld hl,0d703h
	ld (hl),0c0h
	jr l9936h
	ld hl,0d703h
	dec (hl)
	ret nz
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
	ld hl,0d702h
	ld (hl),000h
	cp 006h
	push af
	call z,sub_998ah
	ld hl,00898h
	ld bc,0e828h
	xor a
	ld d,a
	call hmmv
	pop af
	cp 013h
	ret nz
	ld hl,000c0h
	ld bc,00040h
	xor a
	ld d,002h
	call hmmv
	ld hl,0a01dh
	ld c,001h
	call sub_9371h
	ld hl,0d702h
	xor a
	ld (hl),a
	jp l960eh
sub_998ah:
	ld hl,0d702h
	ld (hl),003h
	ld hl,0d717h
	ld (hl),000h
	ld hl,04030h
	ld bc,l8060h
	ld a,0bbh
	ld d,000h
	call hmmv
	jp stub_3f
	ld hl,0d717h
	inc (hl)
	ld a,(hl)
	cp 021h
	jr nc,l99bah
	ld hl,05030h
	add a,l
	ld l,a
	ld de,02048h
	ld a,001h
	jp ymmm
l99bah:
	ld hl,06070h
	ld de,06068h
	ld bc,04808h
	ld a,001h
	call hmmm
	ld hl,0d702h
	ld (hl),000h
	ret
	ld c,001h
	call sub_9387h
	ld a,(0cadah)
	or a
	ret nz
	call sub_962ah
	ld hl,0d703h
	ld (hl),040h
	jp l960eh
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d706h
	ld (hl),000h
	ld hl,0bcd3h
	ld de,07055h
	ld bc,00204h
	call 0647ah
	call l960eh
	jp 06bc4h
	ld hl,0d703h
l9a04h:
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
l9a0dh:
	cp 007h
	push af
	call z,sub_9a17h
	pop af
	jp l9708h
sub_9a17h:
	ld hl,0d703h
	ld (hl),080h
	jp l960eh
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	jp l960eh
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d706h
	dec (hl)
	ld a,(hl)
	or a
	jr z,l9a3bh
	jp l9708h
l9a3bh:
	call sub_9625h
	ld hl,0d703h
	ld (hl),040h
	jp l960eh
	ld hl,0d703h
	dec (hl)
	ret nz
	ld de,06706h
	ld a,007h
	call set_color
	ld hl,0d71dh
	ld (hl),000h
	jp l960eh
	ld a,(0d702h)
	call dispatch_a
	ld (hl),e
	sbc a,d
	call c,0fb9ah
	sbc a,d
	jr z,l9a04h
	ld a,h
	sbc a,e
	cp e
	sbc a,e
	ld (bc),a
	sbc a,h
	jr nz,l9a0dh
	ld hl,(0cd9ch)
	ld (hl),099h
	ld hl,0a156h
	call set_colors
	ld a,(0d706h)
	cp 00ah
	jr z,l9aach
	cp 00bh
	jr z,l9abch
	cp 00ch
	jr z,l9acch
	ld b,a
	add a,a
	add a,b
	ld hl,l9c59h
	call add_hl_a
	ld a,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld b,000h
	call sub_9d01h
l9a9eh:
	ld a,(0d706h)
	ld hl,l9cb4h
	call lookup_word
	ld c,001h
	jp l93f7h
l9aach:
	ld hl,02000h
	ld de,l8840h
	ld bc,04058h
	ld a,001h
	call hmmm
	jr l9a9eh
l9abch:
	ld hl,00000h
	ld de,01010h
	ld bc,080a8h
	ld a,001h
	call hmmm
	jr l9a9eh
l9acch:
	ld hl,0a000h
	ld de,02030h
	ld bc,05870h
	ld a,002h
	call hmmm
	jr l9a9eh
	call 07b55h
	ld a,(0d706h)
	ld de,l9cb4h
	call lookup_de
	ld c,001h
	call sub_941ah
	ld a,(0cadah)
	or a
	ret nz
	call l9936h
	ld hl,0d703h
	ld (hl),020h
	ret
	call 07b55h
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),008h
	ld a,(0d706h)
	ld hl,l9c80h
	call lookup_word
	ld (0d718h),hl
	ld hl,l9c9ah
	ld a,(0d706h)
	add a,a
	ld e,a
	ld d,000h
	add hl,de
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,0d71bh
	ld (hl),e
	inc l
	ld (hl),d
	jp l9936h
	call 07b55h
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),008h
	ld hl,0d71bh
	ld e,(hl)
	inc l
	ld d,(hl)
	ld hl,(0d718h)
	call 06477h
	ld hl,(0d718h)
	inc hl
	inc hl
	call 06482h
	cp 0ffh
	jr z,l9b54h
	inc hl
	ld (0d718h),hl
	ld hl,0d71ch
	add a,(hl)
	ld (hl),a
	ret
l9b54h:
	ld a,(0d706h)
	cp 007h
	jr nz,l9b74h
	ld hl,0d71dh
	inc (hl)
	ld a,(hl)
	cp 002h
	jr nc,l9b74h
	ld hl,0be19h
	ld de,03840h
	ld (0d718h),hl
	ld hl,0d71bh
	ld (hl),e
	inc l
	ld (hl),d
	ret
l9b74h:
	ld hl,0d703h
	ld (hl),0ffh
	jp l9936h
	call 07b55h
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld a,(0d706h)
	cp 00ch
	jp nc,l9c56h
	call l9936h
	call sub_9ba3h
	ld a,(0d706h)
	dec a
	ld hl,l9cb4h
	call lookup_word
	ld c,001h
	jp sub_9371h
sub_9ba3h:
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
	cp 00bh
	jr z,l9bb5h
	cp 00ah
	ret nz
	call draw_a34b
	jp 07b40h
l9bb5h:
	ld de,l8000h
	jp 06e2ch
	call 07b55h
	ld c,001h
	call sub_9387h
	ld a,(0cadah)
	or a
	ret nz
	call screen_off
	call sub_962ah
	xor a
	call 07b5dh
	ld a,001h
	call 07b5dh
	call screen_on
	ld a,(0d706h)
	cp 00ch
	jr z,l9be6h
	xor a
	ld (0d702h),a
	ret
l9be6h:
	ld de,00000h
	ld a,007h
	call set_color
	ld hl,0d717h
	ld (hl),000h
	ld hl,0bcdbh
	ld de,07458h
	ld bc,00203h
	call 0647ah
	jp l9936h
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d717h
	inc (hl)
	ld a,(hl)
	cp 007h
	push af
	call z,sub_9c18h
	pop af
	jp l9708h
sub_9c18h:
	ld hl,0d703h
	ld (hl),080h
	jp l9936h
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	jp l9936h
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d717h
	dec (hl)
	ld a,(hl)
	or a
l9c37h:
	jr z,l9c3ch
	jp l9708h
l9c3ch:
	call screen_off
	call sub_9625h
	call 06ec0h
	call screen_on
	call vdp_wait
	ld hl,0d702h
	ld (hl),000h
	ld hl,0a06dh
l9c53h:
	jp set_colors
l9c56h:
	jp l960eh
l9c59h:
	ld bc,01020h
	inc b
	add a,b
	ret nc
	dec b
	jr nz,$-46
	ld b,080h
	djnz l9c69h
	sub b
l9c67h:
	ret nc
	ld (bc),a
l9c69h:
	jr nz,l9c7bh
	rlca
	jr nz,$-46
	ex af,af'
	jr nz,l9c81h
	dec bc
	sub b
	ret nc
	ld a,(bc)
	add a,b
	djnz l9c78h
l9c78h:
	nop
	nop
	nop
l9c7bh:
	nop
	nop
	nop
	nop
	nop
l9c80h:
	ld h,d
l9c81h:
	cp l
	ld b,h
	cp l
	ld e,(hl)
	cp (hl)
	ld l,0beh
	inc d
	cp l
	xor d
	cp l
	pop hl
	cp h
	ret m
	cp l
	adc a,0bdh
	sub l
	cp l
	dec (hl)
	cp l
	or 0bch
	add a,d
	cp (hl)
l9c9ah:
	ld b,b
	jr c,$-94
	ld (hl),b
	ld b,b
	ld h,b
	and b
	jr c,l9c53h
	ld l,b
	ld b,b
	jr c,$+66
	adc a,b
	jr nz,$+58
	or b
	ld d,b
	and b
	jr c,l9c37h
	ld e,b
	adc a,b
	sub b
	add a,b
	adc a,b
l9cb4h:
	sbc a,(hl)
	and b
	call z,sub_9ea0h
	and b
	sbc a,(hl)
	and b
	sbc a,(hl)
	and b
	sbc a,(hl)
	and b
	jp m,sub_9ea0h
	and b
	jr z,l9c67h
	sbc a,(hl)
	and b
	sbc a,(hl)
	and b
	ccf
	and b
	ld l,l
	and b
	ld c,002h
	ld hl,0a06dh
	call sub_94a3h
	call 06be8h
	jp l960eh
	ld c,002h
	call sub_94b5h
	ld a,(0cadah)
	or a
	ret nz
	ld hl,0d703h
	ld (hl),0ffh
	jp l960eh
	ld hl,0d703h
	dec (hl)
	ret nz
	xor a
	ld (0ca00h),a
	ld (0ca01h),a
	ld (0caafh),a
	ld (0d700h),a
	ret
sub_9d01h:
	push bc
	push de
	push af
	call 07b48h
	pop af
	pop de
	pop bc
	jp 07b4dh
sub_9d0dh:
	call sub_9d18h
	call sub_9d3ah
	call sub_9d5dh
	jr l9d85h
sub_9d18h:
	ld a,(0d706h)
	cp 010h
	ret c
	cp 060h
	ret nc
	ld a,(0d705h)
	rra
	rra
	rra
	rra
	ld a,055h
	jr nc,l9d2dh
	inc a
l9d2dh:
	ld hl,0d70dh
	ld (hl),a
	ld de,0a0a1h
	ld bc,00101h
	jp grid_hmmm2_page_80
sub_9d3ah:
	ld a,(0d706h)
	cp 038h
	ret c
	cp 088h
	ret nc
	ld a,(0d705h)
	rra
	rra
	rra
	rra
	ld a,05ch
	jr c,l9d50h
	ld a,05fh
l9d50h:
	ld hl,0d70dh
	ld (hl),a
	ld de,048c9h
	ld bc,00101h
	jp grid_hmmm2_page_80
sub_9d5dh:
	ld a,(0d706h)
	cp 038h
	ret c
	cp 088h
	ret nc
	ld a,(0d705h)
	rra
	rra
	rra
	rra
	ld de,05d5eh
	jr c,l9d75h
	ld de,06061h
l9d75h:
	ld hl,0d70dh
	ld (hl),d
	inc hl
	ld (hl),e
	dec hl
	ld de,0a8c9h
	ld bc,00102h
	jp grid_hmmm2_page_80
l9d85h:
	ld a,(0d706h)
	cp 040h
	ret c
	cp 090h
	ret nc
	ld a,(0d705h)
	rra
	rra
	rra
	rra
	ld a,057h
	jr nc,l9d9ah
	inc a
l9d9ah:
	ld hl,0d70dh
	ld (hl),a
	ld de,058d1h
	ld bc,00101h
	jp grid_hmmm2_page_80
sub_9da7h:
	call sub_9e3bh
	call sub_9db1h
	call sub_9dfbh
	ret
sub_9db1h:
	ld ix,0cb00h
	ld b,016h
l9db7h:
	ld a,(ix+000h)
	or a
	jr z,l9dc0h
	call sub_9dc8h
l9dc0h:
	ld de,00010h
	add ix,de
	djnz l9db7h
	ret
sub_9dc8h:
	ld l,(ix+005h)
	ld h,(ix+006h)
	ld e,(ix+001h)
	ld d,(ix+002h)
	add hl,de
	ld (ix+001h),l
	ld (ix+002h),h
	ld l,(ix+007h)
	ld h,(ix+008h)
	ld e,(ix+003h)
	ld d,(ix+004h)
	add hl,de
	ld (ix+003h),l
	ld (ix+004h),h
	ld a,h
	cp 040h
	jr c,l9df6h
	cp 0c0h
	ret c
l9df6h:
	xor a
	ld (ix+000h),a
	ret
sub_9dfbh:
	ld hl,0dc28h
	ld bc,00058h
	call fill_byte
	ld ix,0cb00h
	ld b,016h
	ld hl,0dc28h
l9e0dh:
	ld a,(ix+000h)
	or a
	jr z,l9e18h
	push bc
	call sub_9e2ah
	pop bc
l9e18h:
	ld de,00010h
	add ix,de
	djnz l9e0dh
	ld hl,0daa0h
	ld a,00fh
	ld bc,0015fh
	jp fill_with
sub_9e2ah:
	ld e,(ix+002h)
	ld a,(0d706h)
	add a,e
	ld e,a
	ld d,(ix+004h)
	ld c,(ix+009h)
	jp 05d41h
sub_9e3bh:
	ld a,(0d70ch)
	inc a
	and 007h
	ld (0d70ch),a
	ld ix,0cb00h
	ld b,016h
l9e4ah:
	ld a,(ix+000h)
	or a
	jr z,l9e58h
	ld de,00010h
	add ix,de
	djnz l9e4ah
	ret
l9e58h:
	call sub_9e5dh
	jr l9e7ah
sub_9e5dh:
	xor a
	ld (ix+001h),a
	ld (ix+003h),a
	inc a
	ld (ix+000h),a
	ld (ix+002h),090h
	ld a,(0d705h)
	rla
	rla
	rla
	and 078h
	add a,030h
	ld (ix+004h),a
	ret
l9e7ah:
	ld a,(0d70ch)
	ld b,a
	add a,a
	add a,a
	add a,b
	ld hl,sub_9ea0h
	call add_hl_a
	ld a,(hl)
	ld (ix+005h),a
	inc hl
	ld a,(hl)
	ld (ix+006h),a
	inc hl
	ld a,(hl)
	ld (ix+007h),a
	inc hl
	ld a,(hl)
	ld (ix+008h),a
	inc hl
	ld a,(hl)
	ld (ix+009h),a
	ret
sub_9ea0h:
	nop
	defb 0fdh,000h,0fch ;illegal sequence
	ld c,b
	nop
	rst 38h
	nop
	ex af,af'
	ld c,h
	nop
	defb 0fdh,000h,004h ;illegal sequence
	inc a
	nop
	defb 0fdh,000h,0f8h ;illegal sequence
	ld b,b
	nop
	call m,00400h
	ld c,b
	nop
	rst 38h
	nop
	ret m
	ld c,h
	nop
	defb 0fdh,000h,008h ;illegal sequence
	ld b,h
	nop
	call m,0fc00h
	ld c,b
sub_9ec8h:
	ld hl,0dc00h
	ld (0d707h),hl
	ld a,(0ca03h)
	rra
	rra
	ld hl,l9f85h
	jr c,l9edbh
	ld hl,l9fa3h
l9edbh:
	ld b,00ah
l9eddh:
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld c,(hl)
	inc hl
	push bc
	push hl
	ld hl,(0d707h)
	call 05d41h
	ld (0d707h),hl
	pop hl
	pop bc
	djnz l9eddh
	ld hl,0da00h
	ld a,00fh
	ld bc,0009fh
	jp fill_with
sub_9efdh:
	call sub_9f1eh
	ld a,(0ca03h)
	rra
	rra
	ld c,050h
	jr c,l9f0bh
	ld c,058h
l9f0bh:
	ld a,(0d709h)
	ld d,a
	ld e,068h
	ld hl,0dc00h
sub_9f14h:
	call 05d41h
	ld a,d
	add a,010h
	ld d,a
	jp put_edc
sub_9f1eh:
	ld hl,0da00h
	ld a,00fh
	ld bc,0001fh
	jp fill_with
sub_9f29h:
	call sub_9f1eh
	call sub_9f6bh
	ld a,(0d709h)
	ld d,a
l9f33h:
	ld e,068h
	ld hl,0dc00h
	call 05d41h
	ld a,c
	add a,004h
	ld c,a
	cp 080h
	jr c,l9f45h
	ld c,000h
l9f45h:
	ld a,d
	add a,010h
	ld d,a
	jp 05d41h
sub_9f4ch:
	ld a,(0ca03h)
	rra
	rra
	ld c,098h
	jr c,l9f57h
	ld c,0a0h
l9f57h:
	ld hl,0dc08h
	ld de,07087h
	call sub_9f14h
	ld hl,0da20h
	ld a,007h
	ld bc,0001fh
	jp fill_with
sub_9f6bh:
	ld a,(0d70ah)
	cp 004h
	jr nc,l9f7bh
	rla
	rla
	rla
	and 0f8h
	add a,060h
	ld c,a
	ret
l9f7bh:
	sub 004h
	rla
	rla
	and 0fch
	add a,080h
	ld c,a
	ret
l9f85h:
	sbc a,b
	ld b,b
	inc b
	sbc a,b
	ld d,b
	inc b
	sbc a,b
	ld h,b
	ex af,af'
	sbc a,b
	ld (hl),b
	inc c
	sbc a,b
	add a,b
	djnz $-102
	sub b
	inc d
	sbc a,b
	and b
	jr l9f33h
	or b
l9f9ch:
	inc b
	xor b
	and b
	jr nc,$-70
	and b
	inc (hl)
l9fa3h:
	sbc a,b
	ld b,b
	inc e
	sbc a,b
	ld d,b
	inc b
	sbc a,b
	ld h,b
	jr nz,l9f45h
	ld (hl),b
	inc h
	sbc a,b
	add a,b
	jr z,$-102
	sub b
	inc b
	sbc a,b
	and b
	inc l
	xor b
	and b
	jr c,l9f9ch
	ret po
	nop
	ret po
	ret po
	nop
l9fc1h:
	nop
	nop
	nop
	ld bc,00101h
	ld (bc),a
	inc sp
	inc bc
	inc bc
	jr nc,$+4
	inc b
	jr nc,$+5
	dec b
	ld (00603h),hl
	inc hl
	inc b
	rlca
	ld (hl),a
	rlca
	ex af,af'
	ld b,h
	inc b
	add hl,bc
	ld b,002h
	ld a,(bc)
	ld (hl),b
	nop
	dec bc
	ld h,h
	dec b
	inc c
	ld d,b
	inc bc
	dec c
	ld (bc),a
	inc b
	ld c,001h
	ld (bc),a
	rrca
	nop
	nop
	rst 38h
l9ff2h:
	ld bc,00100h
	ld (bc),a
	ld bc,00302h
	ld bc,00403h
	ld (bc),a
	inc b
	dec b
	ld (hl),e
