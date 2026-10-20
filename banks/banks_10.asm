; Bank 10h at 4000h. The three opening jumps select the fill, the range check, and 428Fh.


; 4000h. Jumps to the fill at C64Bh.
jp_09:
l4000h:
	jp l4009h
; 4003h. Jumps to the range check.
jp_24:
	jp l4024h
; 4006h. Jumps to 428Fh.
jp_8f:
	jp l428fh
; 4009h. Stores FFFFh at C64Bh and fills the next 0Fh bytes with 1.
fill_4b:
l4009h:
	ld hl,0ffffh
	ld (0c64bh),hl
	ld hl,0c64dh
	ld de,0c64eh
	ld (hl),001h
	ld bc,0000eh
	ldir
	call sub_532ch
	ld a,0bfh
	jp l51a4h
; 4024h. Saves A at C661h. Values from F0h upward take the bit paths.
save_c:
l4024h:
	ld c,a
	ld (0c661h),a
	call sub_4ce3h
	ld a,c
	cp 0f0h
	jp c,l4063h
	cp 0f3h
	jp z,l4146h
	cp 0f4h
	jp z,l4151h
	cp 0f6h
	jp z,l4159h
	cp 0f7h
	jp z,l4161h
	cp 0f8h
	jp z,l4169h
	cp 0f9h
	jp z,l4171h
	cp 0fbh
	jp z,l4270h
	cp 0fah
	jp z,l421fh
	cp 0f1h
	jp z,l417fh
	cp 0f2h
	call z,sub_41b8h
l4063h:
	ld hl,065a9h
	add a,c
	ld e,a
	ld d,000h
	jp nc,l406fh
	ld d,001h
l406fh:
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
	jp z,l413dh
	cp 030h
	jp nz,l40a1h
	ld a,(0c661h)
	cp 040h
	jp nz,l4092h
	ld a,(0c480h)
	cp 040h
	ret z
l4092h:
	ld a,c
	ld hl,0c481h
	cp (hl)
	ret c
	call sub_411ah
	ld hl,0c4c1h
	jp sub_411ah
; 40A1h. Compares C with the byte at C401h.
cp_401:
l40a1h:
	ld a,c
	ld hl,0c401h
	cp (hl)
	ret c
	ld a,(0c661h)
	cp 082h
	jp z,l40b4h
	cp 088h
	jp nz,l40bch
l40b4h:
	ld a,001h
	ld (0c697h),a
	jp l40c0h
; 40BCh. Clears C697h and calls 4146h.
clr_97b:
l40bch:
	xor a
	ld (0c697h),a
l40c0h:
	call l4146h
	ld a,b
	cp 0cfh
	jp nz,l40edh
	ld hl,0c401h
	call sub_411ah
	ld hl,0c441h
	call sub_411ah
	ld hl,0c501h
	call sub_411ah
	ld hl,0c541h
	call sub_411ah
	ld hl,0c581h
	call sub_411ah
	ld hl,0c5c1h
	jp sub_411ah
; 40EDh. Calls 411Ah for C401h, then uses C441h.
c_11a:
l40edh:
	ld hl,0c401h
	call sub_411ah
	ld hl,0c441h
	call sub_411ah
	ld hl,0c481h
	call sub_411ah
	ld hl,0c4c1h
	call sub_411ah
	ld hl,0c501h
	call sub_411ah
	ld hl,0c541h
	call sub_411ah
	ld hl,0c581h
	call sub_411ah
	ld hl,0c5c1h
; 411Ah. Stores C at HL and steps HL back.
st_c:
sub_411ah:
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
; 413Dh. Compares C with the byte at C4C1h.
cp_c1:
l413dh:
	ld a,c
	ld hl,0c4c1h
	cp (hl)
	ret c
	jp sub_411ah
; 4146h. Masks C640h to bits 1 and 2.
msk_06:
l4146h:
	ld a,(0c640h)
	and 006h
	ld (0c640h),a
	jp l4178h
; 4151h. Sets bit 4 of C640h.
set_b4:
l4151h:
	ld hl,0c640h
	set 4,(hl)
	jp l4176h
; 4159h. Sets bit 5 of C640h.
set_b5:
l4159h:
	ld hl,0c640h
	set 5,(hl)
	jp l4176h
; 4161h. Sets bit 6 of C640h.
set_b6:
l4161h:
	ld hl,0c640h
	set 6,(hl)
	jp l4176h
; 4169h. Sets bit 3 of C640h.
set_b3:
l4169h:
	ld hl,0c640h
	set 3,(hl)
	jp l4176h
; 4171h. Sets bit 7 and bit 0 of C640h.
set_b7:
l4171h:
	ld hl,0c640h
	set 7,(hl)
l4176h:
	set 0,(hl)
l4178h:
	ld hl,00000h
	ld (0c641h),hl
	ret
; 417Fh. Clears bit 1 of C640h.
res_b1:
l417fh:
	ld hl,0c640h
	res 1,(hl)
	bit 2,(hl)
	jp z,l418dh
	res 2,(hl)
	set 0,(hl)
l418dh:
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
	jp sub_532ch
; 41B8h. Sets bit 1 of C640h.
set_b1:
sub_41b8h:
	ld hl,0c640h
	set 1,(hl)
	bit 0,(hl)
	jp z,l41c6h
	res 0,(hl)
	set 2,(hl)
l41c6h:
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
; 421Fh. Stores 1 at C698h.
set_98:
l421fh:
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
; 4270h. Clears C698h.
clr_98:
l4270h:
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
	jp sub_532ch
; 428Fh. Calls 51A4h with the byte at C643h.
rd_43:
l428fh:
	ld a,(0c643h)
	call l51a4h
	call sub_4d3ah
	ld a,(0fda2h)
	ld hl,0c660h
	cp (hl)
	jp z,l42c6h
	ld ix,0c4c0h
	set 7,(ix+02bh)
	ld ix,0c500h
	set 7,(ix+02bh)
	ld ix,0c540h
	set 7,(ix+02bh)
	ld ix,0c580h
	set 7,(ix+02bh)
	ld a,(0fda2h)
	ld (hl),a
l42c6h:
	inc (hl)
	ld a,(hl)
	ld (0fda2h),a
	ld a,(0c698h)
	or a
	jp nz,l50cch
	ld hl,0c640h
	bit 1,(hl)
	jp nz,l435ah
	bit 0,(hl)
	call nz,sub_4b56h
	ld a,001h
	ld (0c644h),a
	ld ix,0c400h
	call sub_4369h
	ld a,002h
	ld (0c644h),a
	ld ix,0c440h
	call sub_4369h
	ld a,004h
	ld (0c644h),a
	ld ix,0c480h
	call sub_4369h
	ld a,008h
	ld (0c644h),a
	ld ix,0c4c0h
	call sub_4369h
	ld a,010h
	ld (0c644h),a
	ld ix,0c500h
	call sub_4369h
	ld a,020h
	ld (0c644h),a
	ld ix,0c540h
	call sub_4369h
	ld a,040h
	ld (0c644h),a
	ld ix,0c580h
	call sub_4369h
	ld a,(0ca5fh)
	cp 001h
	jp nz,l434bh
	ld (ix+03ch),009h
	ld (ix+03dh),01ch
	ld (ix+03eh),009h
	ld (ix+03fh),009h
l434bh:
	ld a,080h
	ld (0c644h),a
	ld ix,0c5c0h
	call sub_4369h
	jp l50cch
; 435Ah. Stores 8 at C644h. IX is C4C0h.
st_08b:
l435ah:
	ld a,008h
	ld (0c644h),a
	ld ix,0c4c0h
	call sub_4369h
	jp l50cch
; 4369h. Returns when byte 0 is 0.
z_byte0:
sub_4369h:
	ld a,(ix+000h)
	or a
	ret z
	dec (ix+004h)
	ld a,(ix+004h)
	cp 0ffh
	jp z,l4380h
	or a
	jp z,l4386h
	jp l46afh
; 4380h. Counts byte 1Fh down and jumps to 46AFh.
dn_1fb:
l4380h:
	dec (ix+01fh)
	jp l46afh
; 4386h. Jumps to 46AFh when byte 1Fh is set.
nz_1f:
l4386h:
	or (ix+01fh)
	jp nz,l46afh
	ld l,(ix+002h)
	ld h,(ix+003h)
l4392h:
	ld a,(hl)
	cp 0ffh
	jp z,l4c19h
	cp 0d0h
	jp c,l43a6h
	ex de,hl
	call sub_4d41h
	ex de,hl
	inc hl
	jp l4392h
; 43A6h. Bit 1 of byte 0Bh jumps to 45CBh.
bit1_0b:
l43a6h:
	ld a,(ix+00bh)
	bit 1,a
	jp nz,l45cbh
	and 01ch
	jp nz,l4626h
; 43B3h. Masks the byte at HL to 0Fh.
lo_nibl:
sub_43b3h:
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(ix+015h)
	jp z,l43c7h
	ld e,a
l43beh:
	add a,e
	jp nc,l43c5h
	inc (ix+01fh)
l43c5h:
	djnz l43beh
l43c7h:
	ld (ix+004h),a
	ld c,a
	push bc
	ld (ix+029h),004h
	ld bc,00000h
	ld e,000h
	ld d,(ix+026h)
l43d8h:
	srl d
	jp nc,l43e5h
	ld a,(ix+004h)
	add a,b
	ld b,a
	ld a,e
	adc a,c
	ld c,a
l43e5h:
	sla (ix+004h)
	rl e
	dec (ix+029h)
	jp nz,l43d8h
	srl c
	rr b
	srl c
	rr b
	srl c
	rr b
	srl c
	rr b
	ld (ix+029h),b
	pop bc
	ld (ix+004h),c
	ld a,(hl)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	inc hl
	ld (ix+002h),l
	ld (ix+003h),h
	bit 7,(ix+00bh)
	ret nz
	cp 00ch
	jp nc,l45b9h
	ld hl,l45beh
	ld e,a
	ld d,000h
	add hl,de
	ld l,(hl)
	ld h,000h
	ld a,(ix+017h)
	or a
	jp z,l4435h
	ld b,a
l4432h:
	add hl,hl
	djnz l4432h
l4435h:
	bit 4,(ix+03ah)
	jp z,l4475h
	bit 3,(ix+03ah)
	jp z,l444ah
	res 3,(ix+03ah)
	jp l4475h
; 444Ah. E is byte 11h and D is byte 12h.
de_1112:
l444ah:
	ld e,(ix+011h)
	ld d,(ix+012h)
	ld a,h
	cp d
	jp c,l4471h
	jp z,l445fh
l4458h:
	set 7,(ix+03ah)
	jp l4475h
; 445Fh. Compares L with E.
cp_le:
l445fh:
	ld a,l
	cp e
	jp c,l4471h
	jp z,l446ah
	jp l4458h
; 446Ah. Bit 2 of byte 3Ah set jumps to 4458h.
bit2_3a:
l446ah:
	bit 2,(ix+03ah)
	jp nz,l4458h
l4471h:
	res 7,(ix+03ah)
l4475h:
	ld (ix+011h),l
	ld (ix+012h),h
	bit 1,(ix+010h)
	jp z,l44a9h
	ld a,(ix+036h)
	bit 7,a
	jp nz,l4499h
	add a,(ix+011h)
	ld (ix+011h),a
	jp nc,l44a9h
	inc (ix+012h)
	jp l44a9h
; 4499h. Clears bit 7 of A.
res7_a:
l4499h:
	res 7,a
	ld c,a
	ld a,(ix+011h)
	sub c
	ld (ix+011h),a
	jp nc,l44a9h
	dec (ix+012h)
l44a9h:
	set 1,(ix+00fh)
	ld e,(ix+011h)
	ld d,(ix+012h)
	ld (ix+00ch),e
	ld (ix+00dh),d
	bit 5,(ix+03ah)
	jp z,l44e9h
	res 6,(ix+03ah)
	ld l,(ix+011h)
	ld h,(ix+012h)
	ld b,(ix+038h)
	ld d,000h
	ld e,(ix+037h)
	bit 7,(ix+03ah)
	jp nz,l44dfh
l44d9h:
	add hl,de
	djnz l44d9h
	jp l44e3h
; 44DFh. Subtracts DE from HL, B times.
sub_de:
l44dfh:
	sbc hl,de
	djnz l44dfh
l44e3h:
	ld (ix+00ch),l
	ld (ix+00dh),h
l44e9h:
	res 0,(ix+03ah)
	bit 7,(ix+031h)
	jp z,l450ch
	ld a,(ix+032h)
	inc a
	ld (ix+030h),a
	xor a
	ld (ix+02fh),a
	ld (ix+034h),a
	ld (ix+035h),a
	ld a,(ix+032h)
	or a
	call z,sub_4799h
l450ch:
	ld a,(0c644h)
	cp 010h
	jp nz,l4551h
	ld a,(0c68bh)
	bit 0,a
	jp z,l4551h
	ld a,(0c68bh)
	bit 6,a
	jp z,l452bh
	bit 7,a
	jp nz,l4551h
	set 7,a
l452bh:
	res 1,a
	res 5,a
	ld (0c68bh),a
	ld a,(0c68ah)
	ld (0c689h),a
	ld a,(0c688h)
	ld (0c687h),a
	set 7,(ix+02bh)
	ld hl,0c683h
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,0c663h
	ld bc,00020h
	ldir
l4551h:
	ld a,(ix+03bh)
	bit 4,a
	jp z,l456bh
	and 01fh
	ld (ix+03bh),a
	ld a,(ix+02ah)
	or a
l4562h:
	jp nz,l456bh
	ld a,(ix+03ch)
	call sub_5035h
l456bh:
	ld a,(ix+02ah)
	or a
	jp z,l4586h
	ld (ix+022h),000h
	ld (ix+023h),000h
	ld (ix+024h),000h
	call sub_4961h
	res 7,(ix+02ah)
	ret
; 4586h. Clears bits 2 and 3 of byte 2Bh.
res_2b:
l4586h:
	res 2,(ix+02bh)
	res 3,(ix+02bh)
	ld (ix+025h),000h
	ld (ix+024h),000h
	ld e,(ix+016h)
	ld a,(0c640h)
	and 001h
	call nz,sub_4bd5h
	ld (ix+013h),e
	ld (ix+00eh),e
	bit 5,(ix+02bh)
	ret z
	set 1,(ix+02bh)
	ld a,(ix+02eh)
	and 00fh
	ld (ix+00eh),a
	ret
; 45B9h. Clears bit 1 of byte 0Fh.
res1_0f:
l45b9h:
	res 1,(ix+00fh)
	ret
l45beh:
	ld l,d
	ld h,h
	ld e,(hl)
	ld e,c
	ld d,h
	ld c,a
	ld c,d
	ld b,(hl)
	ld b,d
	ccf
	dec sp
	jr c,$+55
l45cbh:
	ld a,(ix+00fh)
	and 003h
	jp z,l4613h
	cp 001h
	jp z,l45efh
	ld a,(hl)
	and 0f0h
	ld e,a
	xor (hl)
	ld d,a
	inc hl
	ld a,(hl)
	ld (ix+00ch),a
	ld (ix+00dh),d
	ld a,e
	rrca
	rrca
	rrca
	rrca
	ld e,a
	jp l45f3h
; 45EFh. Masks the byte at HL to 0Fh into E.
lo_e:
l45efh:
	ld a,(hl)
	and 00fh
	ld e,a
l45f3h:
	ld a,(0c644h)
	cp 008h
	jp nc,l4604h
	bit 2,(ix+00fh)
	jp z,l4604h
	ld e,010h
l4604h:
	inc e
	inc e
	ld a,(0c640h)
	and 001h
	push hl
	call nz,sub_4bd5h
	pop hl
	ld (ix+00eh),e
l4613h:
	bit 7,(ix+00bh)
	ret nz
	inc hl
	ld (ix+002h),l
	ld (ix+003h),h
	ld a,(ix+014h)
	ld (ix+004h),a
	ret
; 4626h. Sets bit 7 of byte 0Bh and calls 43B3h.
set7_0b:
l4626h:
	set 7,(ix+00bh)
	call sub_43b3h
	ld b,a
	ld a,(0c580h)
	cp 074h
	jp nz,l4645h
	ld a,(0ca5fh)
	cp 001h
	jp nz,l4645h
	xor a
	ld hl,l5486h
	jp l4649h
; 4645h. Calls 4674h and doubles B.
c_4674:
l4645h:
	call sub_4674h
	ld a,b
l4649h:
	add a,a
	ld e,a
	ld d,000h
	add hl,de
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld a,(hl)
; 4653h. Sets bit 1 of byte 0Bh and calls 4392h.
set1_0b:
sub_4653h:
	set 1,(ix+00bh)
	call l4392h
	res 1,(ix+00bh)
	res 7,(ix+00bh)
	ld a,(ix+014h)
	ld (ix+01ah),a
	inc hl
	ld (ix+018h),l
	ld (ix+019h),h
	set 0,(ix+010h)
	ret
; 4674h. Bit 3 of byte 0Bh set jumps to 4691h.
bit3_0b:
sub_4674h:
	bit 3,(ix+00bh)
	jp nz,l4691h
	bit 4,(ix+00bh)
	jp nz,l46a0h
	ld a,(ix+017h)
	or a
	jp nz,l468dh
	ld hl,l5486h
	ret
; 468Dh. HL is 549Eh.
hl_549e:
l468dh:
	ld hl,l549eh
	ret
; 4691h. Byte 17h set jumps to 469Ch.
nz_17:
l4691h:
	ld a,(ix+017h)
	or a
	jp nz,l469ch
	ld hl,l54b6h
	ret
; 469Ch. HL is 54B6h.
hl_54b6:
l469ch:
	ld hl,l54b6h
	ret
; 46A0h. Byte 17h set jumps to 46ABh.
nz_17b:
l46a0h:
	ld a,(ix+017h)
	or a
	jp nz,l46abh
	ld hl,l54ceh
	ret
; 46ABh. HL is 54CEh.
hl_54ce:
l46abh:
	ld hl,l54ceh
	ret
; 46AFh. Returns when bit 1 of byte 0Bh is set.
bit1_ret:
l46afh:
	bit 1,(ix+00bh)
	ret nz
	bit 0,(ix+010h)
	jp nz,l46f4h
	bit 5,(ix+03ah)
	call nz,sub_471dh
	bit 0,(ix+03ah)
	call nz,sub_4767h
	bit 7,(ix+031h)
	call nz,sub_4792h
	ld a,(ix+02ah)
	or a
	call nz,sub_4944h
	ld a,(ix+02ah)
	or a
	jp nz,l46e5h
	bit 0,(ix+02bh)
	call nz,sub_4862h
l46e5h:
	ld a,(0c644h)
	cp 010h
	ret nz
	ld a,(0c68bh)
	bit 0,a
	call nz,sub_4a43h
	ret
; 46F4h. Counts byte 1Ah down.
dn_1a:
l46f4h:
	dec (ix+01ah)
	ret nz
	ld l,(ix+018h)
	ld h,(ix+019h)
	ld a,(hl)
	cp 0ffh
	jp z,l470ch
	set 7,(ix+00bh)
	call sub_4653h
	ret
; 470Ch. Clears bit 0 of byte 10h and clears byte 0Eh.
res0_10:
l470ch:
	res 0,(ix+010h)
	xor a
	ld (ix+00eh),a
	ld a,(ix+00fh)
	and 0f0h
	ld (ix+00fh),a
	ret
; 471Dh. Returns when bit 6 of byte 3Ah is set.
bit6_3a:
sub_471dh:
	bit 6,(ix+03ah)
	ret nz
	bit 7,(ix+03ah)
	jp nz,l473ah
	ld a,(ix+00ch)
	ld h,(ix+00dh)
	sbc a,(ix+037h)
	ld l,a
	jp nc,l4746h
	dec h
	jp l4746h
; 473Ah. L is byte 0Ch and H is byte 0Dh.
hl_0c:
l473ah:
	ld l,(ix+00ch)
	ld h,(ix+00dh)
	ld d,000h
	ld e,(ix+037h)
	add hl,de
l4746h:
	ld (ix+00ch),l
	ld (ix+00dh),h
	dec (ix+038h)
	ret nz
	set 6,(ix+03ah)
	ld l,(ix+011h)
	ld h,(ix+012h)
	ld (ix+00ch),l
	ld (ix+00dh),h
	ld a,(ix+039h)
	ld (ix+038h),a
	ret
; 4767h. Bit 7 of byte 3Ah set jumps to 477Fh.
bit7_3a:
sub_4767h:
	bit 7,(ix+03ah)
	jp nz,l477fh
	ld a,(ix+00ch)
	ld h,(ix+00dh)
	sbc a,(ix+037h)
	ld l,a
	jp nc,l478bh
	dec h
	jp l478bh
; 477Fh. L is byte 0Ch and H is byte 0Dh.
hl_0cb:
l477fh:
	ld l,(ix+00ch)
	ld h,(ix+00dh)
	ld d,000h
	ld e,(ix+037h)
	add hl,de
l478bh:
	ld (ix+00ch),l
	ld (ix+00dh),h
	ret
; 4792h. Counts byte 30h down.
dn_30:
sub_4792h:
	dec (ix+030h)
	ret nz
	inc (ix+030h)
; 4799h. Saves HL and masks byte 31h to 7Fh.
msk_31:
sub_4799h:
	push hl
	ld a,(ix+031h)
	and 07fh
	add a,a
	ld hl,06475h
	add a,l
	ld l,a
	jp nc,l47a9h
	inc h
l47a9h:
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld e,(ix+02fh)
	ld d,000h
	add hl,de
	ld a,(hl)
	ld (0c662h),a
	ex de,hl
	pop hl
	cp 0f5h
	jp nc,l4824h
	srl a
	srl a
	srl a
	srl a
	ld (ix+030h),a
	inc (ix+02fh)
	ld a,(0c662h)
	and 00fh
	bit 3,a
	jp nz,l47e0h
	call sub_47eeh
	call sub_47ffh
	call sub_480fh
	ret
; 47E0h. C becomes A. A becomes 10h minus C.
sub_10:
l47e0h:
	ld c,a
	ld a,010h
	sub c
	call sub_47eeh
	call sub_4807h
	call sub_480fh
	ret
; 47EEh. C is byte 33h.
c_33:
sub_47eeh:
	ld c,(ix+033h)
	ld d,a
l47f2h:
	dec c
	jp z,l47fah
	add a,d
	jp l47f2h
; 47FAh. C is A and D is byte 12h.
d_12:
l47fah:
	ld c,a
	ld d,(ix+012h)
	ret
; 47FFh. Adds byte 11h to C.
add_11:
sub_47ffh:
	ld a,c
	add a,(ix+011h)
	ld e,a
	ret nc
	inc d
	ret
; 4807h. Subtracts C from byte 11h.
sub_11:
sub_4807h:
	ld a,(ix+011h)
	sub c
	ld e,a
	ret nc
	dec d
	ret
; 480Fh. Returns when bit 0 of byte 3Ah is set.
bit0_3a:
sub_480fh:
	ld a,(ix+03ah)
	bit 0,a
	ret nz
	bit 5,a
	jp z,l481dh
	bit 6,a
	ret z
l481dh:
	ld (ix+00ch),e
	ld (ix+00dh),d
	ret
; 4824h. FBh jumps to 4838h.
cp_fb:
l4824h:
	cp 0fbh
	jp z,l4838h
	jp nc,l485dh
	inc (ix+02fh)
	ld a,(ix+02fh)
	ld (ix+034h),a
	jp sub_4799h
; 4838h. Steps DE and counts byte 24h up.
inc_24:
l4838h:
	inc de
	inc (ix+024h)
	ld a,(de)
	cp (ix+035h)
	jp nz,l4854h
	ld (ix+035h),000h
	ld (ix+034h),000h
	inc (ix+02fh)
	inc (ix+02fh)
	jp sub_4799h
; 4854h. Copies byte 34h to byte 2Fh.
cp_34:
l4854h:
	ld a,(ix+034h)
	ld (ix+02fh),a
	jp sub_4799h
; 485Dh. Stores FFh in byte 30h.
st_ff30:
l485dh:
	ld (ix+030h),0ffh
	ret
; 4862h. Returns when bit 2 of byte 0Fh is set.
bit2_0f:
sub_4862h:
	bit 2,(ix+00fh)
	ret nz
	call sub_486eh
	ld (ix+00eh),e
	ret
; 486Eh. E is byte 0Eh. Counts byte 25h up.
e_0e:
sub_486eh:
	ld e,(ix+00eh)
	inc (ix+025h)
	ld b,(ix+025h)
	ld a,(ix+026h)
	or a
	jp z,l4887h
	ld a,(ix+029h)
	cp (ix+004h)
	jp nc,l491ch
l4887h:
	bit 3,(ix+02bh)
	jp nz,l48cah
	bit 1,(ix+02bh)
	jp z,l48b7h
	dec (ix+02dh)
	ret nz
	ld a,(ix+02eh)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+02dh),a
	inc e
	ld a,e
	cp (ix+013h)
	ret c
	res 1,(ix+02bh)
	ld e,(ix+013h)
	ld (ix+025h),000h
	ret
; 48B7h. Steps E down and calls 4923h.
dn_e:
l48b7h:
	dec e
	call sub_4923h
	ld a,(ix+02ch)
	cp b
	ret nc
	ld (ix+025h),001h
	ld b,001h
	set 3,(ix+02bh)
l48cah:
	bit 2,(ix+02bh)
	jp nz,l492fh
	ld a,(ix+022h)
	or a
	jp z,l490eh
	bit 4,(ix+03bh)
	jp z,l48f0h
	bit 5,(ix+03bh)
	jp nz,l48f0h
	set 5,(ix+03bh)
	ld a,(ix+03dh)
	call sub_5035h
l48f0h:
	bit 4,(ix+02bh)
	jp nz,l4913h
	ld a,b
	cp (ix+022h)
	ret nz
	dec e
l48fdh:
	call sub_4923h
	ld (ix+025h),000h
	inc (ix+024h)
	ld a,(ix+024h)
	cp (ix+023h)
	ret nz
l490eh:
	set 2,(ix+02bh)
	ret
; 4913h. D is byte 22h. A is E minus D.
sub_22:
l4913h:
	ld d,(ix+022h)
	ld a,e
	sub d
	ld e,a
	jp l48fdh
; 491Ch. Calls 49F2h. E is byte 0Eh.
c_49f2:
l491ch:
	call sub_49f2h
	ld e,(ix+00eh)
	ret
; 4923h. A negative value jumps to 492Bh.
jp_m:
sub_4923h:
	jp m,l492bh
	ld a,e
	cp (ix+021h)
	ret nc
l492bh:
	ld e,(ix+021h)
	ret
; 492Fh. Returns when bit 4 of byte 3Bh is clear.
bit4_3b:
l492fh:
	bit 4,(ix+03bh)
	ret z
	bit 6,(ix+03bh)
	ret nz
	set 6,(ix+03bh)
	ld a,(ix+03eh)
	call sub_5035h
	ret
; 4944h. Byte 26h of 0 jumps to 4954h.
z_26:
sub_4944h:
	ld a,(ix+026h)
	or a
	jp z,l4954h
	ld a,(ix+029h)
	cp (ix+004h)
	jp nc,l49eeh
l4954h:
	bit 7,(ix+02ah)
	ret nz
	dec (ix+025h)
	ret nz
	res 7,(ix+02ah)
; 4961h. Saves HL and masks byte 2Ah to 7Fh.
msk_2a:
sub_4961h:
	push hl
	ld a,(ix+02ah)
	and 07fh
	add a,a
	ld hl,06430h
	add a,l
	ld l,a
	jp nc,l4971h
	inc h
l4971h:
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld e,(ix+022h)
	ld d,000h
	add hl,de
	ld a,(hl)
	ld (0c662h),a
	ex de,hl
	pop hl
	cp 0f5h
	jp nc,l49b0h
	srl a
	srl a
	srl a
	srl a
	ld (ix+025h),a
	inc (ix+022h)
	ld a,(0c662h)
	and 00fh
	or a
	sbc a,(ix+016h)
l499dh:
	jp c,l49abh
	ld b,(ix+021h)
	cp b
	jp nc,l49ach
	ld (ix+00eh),b
	ret
; 49ABh. Clears byte 0Eh.
clr_0e:
l49abh:
	xor a
l49ach:
	ld (ix+00eh),a
	ret
; 49B0h. FBh jumps to 49C4h.
cp_fbb:
l49b0h:
	cp 0fbh
	jp z,l49c4h
	jp nc,l49e9h
	inc (ix+022h)
	ld a,(ix+022h)
	ld (ix+023h),a
	jp sub_4961h
; 49C4h. Steps DE and counts byte 24h up.
inc_24b:
l49c4h:
	inc de
	inc (ix+024h)
	ld a,(de)
	cp (ix+024h)
	jp nz,l49e0h
	ld (ix+024h),000h
	ld (ix+023h),000h
	inc (ix+022h)
	inc (ix+022h)
	jp sub_4961h
; 49E0h. Copies byte 23h to byte 22h.
cp_23:
l49e0h:
	ld a,(ix+023h)
	ld (ix+022h),a
	jp sub_4961h
; 49E9h. Sets bit 7 of byte 2Ah.
set7_2a:
l49e9h:
	set 7,(ix+02ah)
	ret
; 49EEh. Clears bit 7 of byte 2Ah.
res7_2a:
l49eeh:
	res 7,(ix+02ah)
; 49F2h. Bit 1 of byte 3Ah clear jumps to 49FDh.
bit1_3a:
sub_49f2h:
	bit 1,(ix+03ah)
	jp z,l49fdh
	set 0,(ix+03ah)
l49fdh:
	bit 4,(ix+03bh)
	jp z,l4a15h
	bit 7,(ix+03bh)
	jp nz,l4a15h
	set 7,(ix+03bh)
	ld a,(ix+03fh)
	call sub_5035h
l4a15h:
	ld a,(ix+028h)
	and 0f0h
	jp nz,l4a26h
	ld a,(ix+028h)
	and 00fh
	ld (ix+00eh),a
	ret
; 4A26h. Counts byte 27h down.
dn_27:
l4a26h:
	dec (ix+027h)
	ret nz
	ld a,(ix+028h)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+027h),a
	ld a,(ix+028h)
	and 00fh
	ld b,a
	ld a,(ix+00eh)
	sub b
	jp l499dh
; 4A43h. Returns when bit 1 of C68Bh is set.
bit1_8b:
sub_4a43h:
	ld a,(0c68bh)
	bit 1,a
	ret nz
	ld a,(0c689h)
	dec a
	ld (0c689h),a
	ret nz
	ld a,(0c68ah)
	ld (0c689h),a
	set 7,(ix+02bh)
	ld a,(0c688h)
	or a
	jp z,l4b26h
	cp 00fh
	jp z,l4b3eh
	ld a,(0c687h)
	inc a
	ld (0c687h),a
	cp 010h
	jp z,l4a8ch
	ld a,(0c68bh)
	bit 2,a
	jp z,l4a86h
	bit 5,a
	jp z,l4a86h
	ld hl,0c683h
	jp l4abbh
; 4A86h. HL is C685h.
hl_c685:
l4a86h:
	ld hl,0c685h
	jp l4abbh
; 4A8Ch. Bit 2 of C68Bh clear jumps to 4B3Eh.
bit2_8b:
l4a8ch:
	ld a,(0c68bh)
	bit 2,a
l4a91h:
	jp z,l4b3eh
	ld a,(0c688h)
	ld (0c687h),a
	ld a,(0c68bh)
	bit 5,a
	jp z,l4ab0h
	call sub_4b2eh
	ld hl,0c685h
	res 5,a
	ld (0c68bh),a
	jp l4abbh
; 4AB0h. Calls 4B46h. HL is C683h.
c_4b46:
l4ab0h:
	call sub_4b46h
	ld hl,0c683h
	set 5,a
	ld (0c68bh),a
l4abbh:
	push ix
	ld ix,0c663h
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,0c663h
	ld b,020h
l4ac9h:
	ld a,(hl)
	add a,080h
	ld c,a
	ld a,(de)
	add a,080h
	cp c
	jp z,l4b12h
	ld (ix+000h),c
	jp c,l4af5h
	sub c
	call sub_4b1bh
	push bc
	ld c,a
	ld a,(0c688h)
	ld b,a
	ld a,c
l4ae5h:
	add a,a
	djnz l4ae5h
	pop bc
	add a,(ix+000h)
	ld c,080h
	sub c
	ld (ix+000h),a
	jp l4b12h
; 4AF5h. Subtracts C from A.
sub_c:
l4af5h:
	sub c
	ld c,a
	xor a
	sub c
	call sub_4b1bh
	push bc
	ld c,a
	ld a,(0c688h)
	ld b,a
	ld a,c
l4b03h:
	add a,a
	djnz l4b03h
	pop bc
	ld c,a
	ld a,(ix+000h)
	sub c
	ld c,080h
	sub c
	ld (ix+000h),a
l4b12h:
	inc hl
	inc de
	inc ix
	djnz l4ac9h
	pop ix
	ret
; 4B1Bh. Masks A to F0h and shifts it right twice.
hi_nib:
sub_4b1bh:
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
set1_8b:
l4b26h:
	ld a,(0c68bh)
	set 1,a
	ld (0c68bh),a
; 4B2Eh. E is the byte at C683h.
e_c683:
sub_4b2eh:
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
set1_8bb:
l4b3eh:
	ld a,(0c68bh)
	set 1,a
	ld (0c68bh),a
; 4B46h. E is the byte at C685h.
e_c685:
sub_4b46h:
	ld hl,0c685h
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,0c663h
	ld bc,00020h
	ldir
	ret
; 4B56h. Counts C641h up.
inc_41:
sub_4b56h:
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
	jp nz,l4bb9h
	bit 6,a
	jp nz,l4b99h
	bit 3,a
	jp nz,l4bcbh
	bit 4,a
	jp nz,l4b8bh
	ld ix,0c480h
	call l4c19h
	ld ix,0c4c0h
	call l4c19h
l4b8bh:
	ld ix,0c400h
	call l4c19h
	ld ix,0c580h
	call l4c19h
l4b99h:
	ld ix,0c540h
	call l4c19h
l4ba0h:
	ld ix,0c440h
	call l4c19h
	ld ix,0c500h
	call l4c19h
	ld ix,0c5c0h
	call l4c19h
	call l4146h
	ret
; 4BB9h. IX is C480h, then it calls 4C19h.
ix_480:
l4bb9h:
	ld ix,0c480h
	call l4c19h
	ld ix,0c4c0h
	call l4c19h
	call l4146h
	ret
; 4BCBh. IX is C580h, then it calls 4C19h.
ix_580:
l4bcbh:
	ld ix,0c580h
	call l4c19h
	jp l4ba0h
; 4BD5h. Bit 5 of C640h set jumps to 4C04h.
bit5_40:
sub_4bd5h:
	ld hl,0c640h
	bit 5,(hl)
	jp nz,l4c04h
	ld a,(0c644h)
	bit 7,(hl)
	jp nz,l4bf5h
	bit 6,(hl)
	jp nz,l4bfbh
	bit 3,(hl)
	jp nz,l4c01h
	and 0f3h
	ret z
	jp l4c04h
; 4BF5h. Returns when bits 2 and 3 of A are clear.
z_0c:
l4bf5h:
	and 00ch
	ret z
	jp l4c04h
; 4BFBh. Returns when A masked with B2h is 0.
z_b2:
l4bfbh:
	and 0b2h
	ret z
	jp l4c04h
; 4C01h. Returns when A masked with D3h is 0.
z_d3:
l4c01h:
	and 0d3h
	ret z
l4c04h:
	bit 2,(ix+00fh)
	jp nz,l4c16h
	ld a,(0c642h)
	ld b,a
	ld a,e
	sub b
	ld e,000h
	ret m
	ld e,a
	ret
; 4C16h. E is 0.
e_00:
l4c16h:
	ld e,000h
	ret
; 4C19h. C644h other than 1 jumps to 4C88h.
cp_01b:
l4c19h:
	ld a,(0c644h)
	cp 001h
	jp nz,l4c88h
	ld a,(ix+000h)
	cp 082h
	jp z,l4c2eh
	cp 088h
	jp nz,l4c3ah
l4c2eh:
	ld a,001h
	ld (0c690h),a
	xor a
	ld (0c697h),a
	jp l4ca2h
; 4C3Ah. A other than A6h takes the other path.
cp_a6:
l4c3ah:
	cp 0a6h
	jp nz,l4c47h
	ld a,001h
	ld (0c693h),a
	jp l4ca2h
; 4C47h. A other than A1h takes the other path.
cp_a1:
l4c47h:
	cp 0a1h
	jp nz,l4c54h
	ld a,001h
	ld (0c692h),a
	jp l4ca2h
; 4C54h. A other than 86h takes the other path.
cp_86:
l4c54h:
	cp 086h
	jp nz,l4c61h
	ld a,001h
	ld (0c694h),a
	jp l4ca2h
; 4C61h. A other than 94h takes the other path.
cp_94:
l4c61h:
	cp 094h
	jp nz,l4c6eh
	ld a,001h
	ld (0c695h),a
	jp l4ca2h
; 4C6Eh. A other than 73h takes the other path.
cp_73:
l4c6eh:
	cp 073h
	jp nz,l4c7bh
	ld a,001h
	ld (0c696h),a
	jp l4ca2h
; 4C7Bh. A other than 8Dh takes the other path.
cp_8d:
l4c7bh:
	cp 08dh
	jp nz,l4ca2h
	ld a,001h
	ld (0cb58h),a
	jp l4ca2h
; 4C88h. C644h other than 40h jumps to 4CA2h.
cp_40c:
l4c88h:
	ld a,(0c644h)
	cp 040h
	jp nz,l4ca2h
	ld a,(ix+000h)
	cp 08ch
	jp z,l4c9dh
	cp 08eh
	jp nz,l4ca2h
l4c9dh:
	ld a,001h
	ld (0c68eh),a
l4ca2h:
	xor a
	ld (ix+000h),a
	ld (ix+001h),a
	ld (ix+005h),a
	ld (ix+006h),a
	ld (ix+00ch),a
	ld (ix+00dh),a
	ld (ix+00eh),a
	ld (ix+00fh),a
	ld (ix+010h),a
	ld (ix+02bh),a
	ld a,(0c644h)
	cp 008h
	ret nc
	cp 004h
	ld hl,0c647h
	jp nz,l4cdeh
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
res_hl:
l4cdeh:
	res 2,(hl)
	res 3,(hl)
	ret
; 4CE3h. Returns when A is below 6Ah.
cp_6a:
sub_4ce3h:
	cp 06ah
	ret c
	cp 0f0h
	ret nc
	sub 06ah
	ld hl,l4cf9h
	add a,l
	ld l,a
	jp nc,l4cf4h
	inc h
l4cf4h:
	ld a,(hl)
	ld (0c68fh),a
	ret
; 4CF9h. Steps D twice and sets carry.
inc_d:
l4cf9h:
	inc d
	inc d
	scf
	scf
	scf
	scf
	scf
	scf
	scf
	scf
	inc de
	inc d
	dec sp
	ld d,03bh
	inc d
	rla
	inc d
	inc de
	inc de
	scf
	dec sp
	dec d
	inc de
	inc d
	inc de
	dec d
	inc de
	inc de
	inc de
	inc de
	dec d
	inc d
	inc de
	dec sp
	inc d
	dec d
	dec d
	dec d
	dec d
	dec d
	inc d
	inc de
	inc de
	dec d
	dec d
	inc d
	dec d
	dec sp
	dec d
	dec d
	inc de
	dec sp
	dec d
	inc d
	dec d
	ld d,016h
	rla
	inc d
	inc de
	rla
	rla
	rla
	inc de
; 4D3Ah. Stores the byte at C68Fh at B000h.
st_b000:
sub_4d3ah:
	ld a,(0c68fh)
	ld (0b000h),a
	ret
; 4D41h. Indexes the word table at 4D52h by A minus D0h and jumps there.
go_d0:
sub_4d41h:
	sub 0d0h
	ld hl,l4d52h
	add a,a
	add a,l
	ld l,a
	jp nc,l4d4dh
	inc h
l4d4dh:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	jp (hl)
l4d52h:
	or b
	ld c,l
	or b
	ld c,l
	or b
	ld c,l
	or b
	ld c,l
	or b
	ld c,l
	or b
	ld c,l
	or a
	ld c,l
	ret
	ld c,l
	ret nc
	ld c,l
	push de
	ld c,l
	jp pe,0ff4dh
	ld c,l
	dec b
	ld c,(hl)
	ld a,(bc)
	ld c,(hl)
	ld (de),a
	ld c,(hl)
	scf
	ld c,(hl)
	inc a
	ld c,(hl)
	ld d,c
	ld c,(hl)
	inc a
	ld c,(hl)
	ld d,c
	ld c,(hl)
	ld (hl),b
	ld c,(hl)
	sbc a,d
	ld c,(hl)
	xor d
	ld c,(hl)
	or (hl)
	ld c,(hl)
	rst 0
	ld c,(hl)
	push de
	ld c,(hl)
	rst 18h
	ld c,(hl)
	rst 20h
	ld c,(hl)
	ld l,04fh
	scf
	ld c,a
	ld b,(hl)
	ld c,a
	ld d,b
	ld c,a
	ld d,l
	ld c,a
	adc a,l
	ld c,a
	sub 04fh
	ex de,hl
	ld c,a
	nop
	ld d,b
	add hl,de
	ld d,b
	jr nz,l4df0h
	dec h
	ld d,b
	cpl
	ld d,b
	ld c,l
	ld d,b
	ld d,a
	ld d,b
	ld e,(hl)
	ld d,b
	ld (hl),a
	ld d,b
	sub h
	ld d,b
	sub a
	ld d,b
; 4DB0h. Masks the byte at DE to 0Fh and stores it in byte 17h.
lo_de:
	ld a,(de)
	and 00fh
	ld (ix+017h),a
	ret
; 4DB7h. Stores 20h in byte 3Ah.
st_20:
	ld (ix+03ah),020h
l4dbbh:
	inc de
	ld a,(de)
	ld (ix+037h),a
	inc de
	ld a,(de)
	ld (ix+038h),a
	ld (ix+039h),a
	ret
; 4DC9h. Stores A0h in byte 3Ah.
st_a0:
	ld (ix+03ah),0a0h
	jp l4dbbh
; 4DD0h. Clears byte 3Ah.
clr_3a:
	xor a
	ld (ix+03ah),a
	ret
; 4DD5h. The byte after DE compared with D7h.
cp_d7:
	inc de
	ld a,(de)
	cp 0d7h
	jp z,l4de3h
	ld (ix+03ah),038h
	jp l4dbbh
; 4DE3h. Stores BCh in byte 3Ah.
st_bc:
l4de3h:
	ld (ix+03ah),0bch
	jp l4dbbh
; 4DEAh. Stores 2 in byte 3Ah.
st_02:
	ld (ix+03ah),002h
	inc de
	ld a,(de)
l4df0h:
	cp 0d6h
	jp z,l4df9h
	set 7,(ix+03ah)
l4df9h:
	inc de
	ld a,(de)
	ld (ix+037h),a
	ret
; 4DFFh. Stores the next byte in byte 21h.
st_21:
	inc de
	ld a,(de)
	ld (ix+021h),a
	ret
; 4E05h. Clears byte 21h.
clr_21:
	xor a
	ld (ix+021h),a
	ret
; 4E0Ah. Sets bit 2 of D7D1h.
set2_d1:
	push hl
	ld hl,0d7d1h
	set 2,(hl)
	pop hl
	ret
; 4E12h. Stores the next byte in byte 2Ah.
st_2a:
	inc de
	ld a,(de)
	ld (ix+02ah),a
	inc de
	ld a,(de)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+016h),a
l4e22h:
	ld a,(de)
	and 00fh
	ld (ix+026h),a
	inc de
	ld a,(de)
	ld (ix+028h),a
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+027h),a
	ret
; 4E37h. Clears bit 7 of byte 10h.
res7_10:
	res 7,(ix+010h)
	ret
; 4E3Ch. Clears bit 7 of byte 10h, then masks the byte at DE to 3.
res7_10b:
l4e3ch:
	res 7,(ix+010h)
	ld a,(de)
	and 003h
	ld (ix+00fh),a
	ld b,a
	inc de
	ld a,(de)
	ld (ix+014h),a
	ld a,b
	or a
	ret nz
	dec de
	ret
; 4E51h. Compares C644h with 4.
cp_04c:
	ld a,(0c644h)
	cp 004h
	ld a,(0c647h)
	jp nz,l4e66h
	set 0,a
	res 1,a
	ld (0c647h),a
	jp l4e3ch
; 4E66h. Sets bit 2 of A, clears bit 3, and stores it at C647h.
set2_47:
l4e66h:
	set 2,a
	res 3,a
	ld (0c647h),a
	jp l4e3ch
; 4E70h. Masks the next byte to 1Fh.
and_1f:
	inc de
	ld a,(de)
	and 01fh
	ld b,a
	ld a,(0c644h)
	cp 004h
	ld a,b
	jp nz,l4e8ch
	ld (0c645h),a
	ld a,(0c647h)
	set 0,a
	res 1,a
	ld (0c647h),a
	ret
; 4E8Ch. Stores A at C646h and sets bit 2 of C647h.
st_46:
l4e8ch:
	ld (0c646h),a
	ld a,(0c647h)
	set 2,a
	res 3,a
	ld (0c647h),a
	ret
; 4E9Ah. Clears bit 3 of byte 0Fh.
res3_0f:
	inc de
	res 3,(ix+00fh)
	ld a,(de)
	ld (0c648h),a
	ld hl,0c647h
	ld a,(hl)
	set 5,a
	ld (hl),a
	inc de
	ld a,(de)
	ld (0c64ah),a
	ld hl,0c647h
	ld a,(hl)
	set 6,a
	ld (hl),a
	inc de
	ld a,(de)
	ld (0c649h),a
	ld hl,0c647h
	ld a,(hl)
	set 7,a
	ld (hl),a
	set 2,(ix+00fh)
	ret
; 4EC7h. Clears C647h.
clr_47:
	ld hl,0c647h
	xor a
	ld (hl),a
	ld a,(ix+00fh)
	and 0f3h
	ld (ix+00fh),a
	ret
; 4ED5h. Stores the next byte in byte 15h.
st_15:
	inc de
	ld a,(de)
	ld (ix+015h),a
	xor a
	ld (ix+01fh),a
	ret
; 4EDFh. Masks the next byte to 0Fh.
and_0f:
	inc de
	ld a,(de)
	and 00fh
	ld (ix+016h),a
	ret
; 4EE7h. Clears byte 2Ah.
clr_2a:
	inc de
	ld (ix+02ah),000h
	ld a,(ix+02bh)
	and 080h
	or 001h
	ld (ix+02bh),a
	ld a,(de)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	cp 008h
	jp c,l4f0ch
	set 1,(ix+02bh)
	set 5,(ix+02bh)
	res 3,a
l4f0ch:
	ld (ix+02ch),a
	ld a,(de)
	and 00fh
	cp 008h
	jp c,l4f1dh
	set 4,(ix+02bh)
	res 3,a
l4f1dh:
	ld (ix+022h),a
	inc de
	ld a,(de)
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+023h),a
	jp l4e22h
; 4F2Eh. Masks byte 2Bh to C0h.
and_c0:
	ld a,(ix+02bh)
	and 0c0h
	ld (ix+02bh),a
	ret
; 4F37h. Stores the next byte in byte 2Eh.
st_2e:
	inc de
	ld a,(de)
	ld (ix+02eh),a
	and 0f0h
	rrca
	rrca
	rrca
	rrca
	ld (ix+02dh),a
	ret
; 4F46h. Stores the next byte in byte 36h.
st_36:
	inc de
	ld a,(de)
	ld (ix+036h),a
	set 1,(ix+010h)
	ret
; 4F50h. Clears bit 1 of byte 10h.
res1_10:
	res 1,(ix+010h)
	ret
; 4F55h. Stores the next byte in byte 31h.
st_31:
	inc de
	ld a,(de)
	ld (ix+031h),a
	or a
	ret z
	set 7,(ix+031h)
	inc de
	ld a,(de)
	srl a
	srl a
	srl a
	srl a
	or a
	jp z,l4f7dh
	dec a
	jp z,l4f87h
	ld c,a
	ld a,(ix+00eh)
l4f76h:
	add a,(ix+015h)
	dec c
	jp nz,l4f76h
l4f7dh:
	ld (ix+032h),a
	ld a,(de)
	and 00fh
	ld (ix+033h),a
	ret
; 4F87h. Jumps to 4F7Dh with byte 15h in A.
jp_7d:
l4f87h:
	ld a,(ix+015h)
	jp l4f7dh
; 4F8Dh. Clears bit 4 of byte 3Bh and stores 1 at C68Bh.
res4_3b:
	res 4,(ix+03bh)
	ld a,001h
	ld (0c68bh),a
	inc de
	ld a,(de)
	bit 7,a
	jp z,l4fa6h
	res 7,a
	ld c,a
	ld a,005h
	ld (0c68bh),a
	ld a,c
l4fa6h:
	call sub_4fcdh
	ld a,(hl)
	ld (0c683h),a
	inc hl
	ld a,(hl)
	ld (0c684h),a
	inc de
	ld a,(de)
	call sub_4fcdh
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
; 4FCDh. HL is 583Eh plus twice A.
hl_583e:
sub_4fcdh:
	ld hl,l583eh
	add a,a
	add a,l
	ld l,a
	ret nc
	inc h
	ret
; 4FD6h. The next byte of 0 takes the other path.
z_de:
	inc de
	ld a,(de)
	or a
	ld a,(0c68bh)
	jp z,l4fe5h
	set 3,a
	ld (0c68bh),a
	ret
; 4FE5h. Clears bit 3 of A and stores it at C68Bh.
res3_8b:
l4fe5h:
	res 3,a
	ld (0c68bh),a
	ret
; 4FEBh. The next byte of 0 takes the other path.
z_deb:
	inc de
	ld a,(de)
	or a
	ld a,(0c68bh)
	jp z,l4ffah
	set 6,a
	ld (0c68bh),a
	ret
; 4FFAh. Clears bit 6 of A and stores it at C68Bh.
res6_8b:
l4ffah:
	res 6,a
	ld (0c68bh),a
	ret
; 5000h. Sets bit 4 of byte 3Bh.
set4_3b:
	set 4,(ix+03bh)
	inc de
	ld a,(de)
	ld (ix+03ch),a
	inc de
	ld a,(de)
	ld (ix+03dh),a
	inc de
	ld a,(de)
	ld (ix+03eh),a
	inc de
	ld a,(de)
	ld (ix+03fh),a
	ret
; 5019h. Stores DE in bytes 7 and 8.
st_de78:
	ld (ix+007h),e
	ld (ix+008h),d
	ret
; 5020h. Clears C68Bh.
clr_8b:
	xor a
	ld (0c68bh),a
	ret
; 5025h. Sets bit 7 of byte 10h.
set7_10:
	set 7,(ix+010h)
	inc de
	ld a,(de)
	ld (ix+020h),a
	ret
; 502Fh. Clears bit 4 of byte 3Bh.
res4_3bb:
	res 4,(ix+03bh)
	inc de
	ld a,(de)
; 5035h. Sets bit 7 of byte 2Bh. HL is 583Eh plus twice A.
set7_2b:
sub_5035h:
	set 7,(ix+02bh)
	ld hl,l583eh
	add a,a
	add a,l
	ld l,a
	jp nc,l5043h
	inc h
l5043h:
	ld a,(hl)
	ld (ix+01bh),a
	inc hl
	ld a,(hl)
	ld (ix+01ch),a
	ret
; 504Dh. Calls 5084h and stores HL in bytes 9 and 0Ah.
c_5084:
	call sub_5084h
	ld (ix+009h),l
	ld (ix+00ah),h
	ret
; 5057h. E is byte 9 and D is byte 0Ah.
de_090a:
	ld e,(ix+009h)
	ld d,(ix+00ah)
	ret
; 505Eh. B is byte 5 plus 1.
b_05:
	inc de
	ld b,(ix+005h)
	inc b
	ld a,(de)
	cp b
	jp z,l5072h
	ld (ix+005h),b
	ld e,(ix+007h)
	ld d,(ix+008h)
	ret
; 5072h. Clears byte 5.
clr_05:
l5072h:
	ld (ix+005h),000h
	ret
; 5077h. B is byte 6 plus 1.
b_06:
	inc de
	ld b,(ix+006h)
	inc b
	ld a,(de)
	cp b
	jp z,l508dh
	ld (ix+006h),b
; 5084h. L is the next byte.
ld_l:
sub_5084h:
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
clr_06:
l508dh:
	inc de
	inc de
	ld (ix+006h),000h
	ret
; 5094h. Jumps to 5084h.
jp_84:
	jp sub_5084h
; 5097h. B is byte 0Bh.
b_0b:
	inc de
	ld b,(ix+00bh)
	ld a,(de)
	ld (ix+00bh),a
	cp 001h
	ld a,b
	jp z,l50bch
	cp 001h
	ret nz
	ld a,(ix+010h)
	ld (ix+01dh),a
	ld a,(ix+02bh)
	ld (ix+01eh),a
	xor a
	ld (ix+010h),a
	ld (ix+02bh),a
	ret
; 50BCh. Returns when A is 1.
a_01:
l50bch:
	cp 001h
	ret z
	ld a,(ix+01dh)
	ld (ix+010h),a
	ld a,(ix+01eh)
	ld (ix+02bh),a
	ret
; 50CCh. Calls 50E7h, 50FBh, and 512Ch.
trio_e7:
l50cch:
	call sub_50e7h
	call sub_50fbh
	call sub_512ch
	call sub_5154h
	call sub_5181h
	call sub_51c0h
	call sub_52d4h
	call sub_532ch
	jp l53cfh
; 50E7h. Returns when bit 0 of C40Fh is clear.
bit0_0f:
sub_50e7h:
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
; 50FBh. B is 0 and C is 8. HL is C40Ch.
bc_0008:
sub_50fbh:
	ld b,000h
	ld c,008h
	ld hl,0c40ch
	call sub_510eh
	ld hl,0c44ch
	call sub_510eh
	ld hl,0c48ch
; 510Eh. Calls 547Eh with B in A.
c_547e:
sub_510eh:
	ld e,(hl)
	ld a,b
	call sub_547eh
	inc hl
	inc b
	ld e,(hl)
	ld a,b
	call sub_547eh
	inc hl
	ld e,(hl)
	ld a,c
	inc b
	inc c
	inc hl
	bit 3,(hl)
	ret nz
	call sub_547eh
	bit 2,(hl)
	ret z
	set 3,(hl)
	ret
; 512Ch. Bit 0 of C647h clear jumps to 5141h.
bit0_47:
sub_512ch:
	ld hl,0c647h
	bit 0,(hl)
	jp z,l5141h
	res 0,(hl)
	set 1,(hl)
	ld a,(0c645h)
	ld e,a
	ld a,006h
	jp l5151h
; 5141h. Returns when bit 1 of the byte at HL is set.
bit1_hl:
l5141h:
	bit 1,(hl)
	ret nz
	bit 2,(hl)
	ret z
	res 2,(hl)
	set 3,(hl)
	ld a,(0c646h)
	ld e,a
	ld a,006h
l5151h:
	jp sub_547eh
; 5154h. Returns when bit 7 of C647h is clear.
bit7_47:
sub_5154h:
	ld hl,0c647h
	bit 7,(hl)
	ret z
	res 7,(hl)
	ld a,(0c649h)
	ld e,a
	ld a,00bh
	call sub_547eh
	bit 6,(hl)
	ret z
	res 6,(hl)
	ld a,(0c64ah)
	ld e,a
	ld a,00ch
	call sub_547eh
	bit 5,(hl)
	ret z
	res 5,(hl)
	ld a,(0c648h)
	ld e,a
	ld a,00dh
	jp sub_547eh
; 5181h. Reads C40Fh and indexes the byte list at 51B4h.
idx_b4:
sub_5181h:
	ld hl,0c40fh
	ld a,(hl)
	ld hl,l51b4h
	call sub_51adh
	ld b,(hl)
	ld hl,0c44fh
	ld a,(hl)
	ld hl,l51b8h
	call sub_51adh
	ld c,(hl)
	ld hl,0c48fh
	ld a,(hl)
	ld hl,l51bch
	call sub_51adh
	ld a,(hl)
	or b
	or c
l51a4h:
	ld e,a
	ld (0c643h),a
	ld a,007h
	jp sub_547eh
; 51ADh. Masks A to 3 and adds it to HL.
add_3:
sub_51adh:
	and 003h
	ld e,a
	ld d,000h
	add hl,de
	ret
l51b4h:
	adc a,c
	add a,c
	adc a,b
	add a,b
l51b8h:
	sub d
	add a,d
	sub b
	add a,b
l51bch:
	and h
	add a,h
	and b
	add a,b
; 51C0h. IX is C64Bh. BC is C657h. DE is C64Dh.
ix_64b:
sub_51c0h:
	ld ix,0c64bh
	ld bc,0c657h
	ld de,0c64dh
	ld hl,0c4cch
	ld a,(de)
	res 0,(ix+000h)
	cp (hl)
	jp z,l51dch
	set 0,(ix+000h)
	ld a,(hl)
	ld (de),a
l51dch:
	inc de
	inc hl
	ld a,(de)
	res 1,(ix+000h)
	cp (hl)
	jp z,l51edh
	set 1,(ix+000h)
	ld a,(hl)
	ld (de),a
l51edh:
	inc de
	inc hl
	res 2,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,l51feh
	set 2,(ix+001h)
	ld a,(hl)
	ld (bc),a
l51feh:
	inc bc
	ld hl,0c50ch
	ld a,(de)
	res 2,(ix+000h)
	cp (hl)
	jp z,l5211h
	set 2,(ix+000h)
	ld a,(hl)
	ld (de),a
l5211h:
	inc de
	inc hl
	ld a,(de)
	res 3,(ix+000h)
	cp (hl)
	jp z,l5222h
	set 3,(ix+000h)
	ld a,(hl)
	ld (de),a
l5222h:
	inc de
	inc hl
	res 3,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,l5233h
	set 3,(ix+001h)
	ld a,(hl)
	ld (bc),a
l5233h:
	inc bc
	ld hl,0c54ch
	ld a,(de)
	res 4,(ix+000h)
	cp (hl)
	jp z,l5246h
	set 4,(ix+000h)
	ld a,(hl)
	ld (de),a
l5246h:
	inc de
	inc hl
	ld a,(de)
	res 5,(ix+000h)
	cp (hl)
	jp z,l5257h
	set 5,(ix+000h)
	ld a,(hl)
	ld (de),a
l5257h:
	inc de
	inc hl
l5259h:
	res 4,(ix+001h)
l525dh:
	ld a,(bc)
l525eh:
	cp (hl)
l525fh:
	jp z,l5268h
l5262h:
	set 4,(ix+001h)
	ld a,(hl)
	ld (bc),a
l5268h:
	inc bc
	ld hl,0c58ch
	ld a,(de)
	res 6,(ix+000h)
	cp (hl)
	jp z,l527bh
	set 6,(ix+000h)
	ld a,(hl)
	ld (de),a
l527bh:
	inc de
	inc hl
	ld a,(de)
	res 7,(ix+000h)
	cp (hl)
	jp z,l528ch
	set 7,(ix+000h)
	ld a,(hl)
	ld (de),a
l528ch:
	inc de
	inc hl
	res 5,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,l529dh
	set 5,(ix+001h)
	ld a,(hl)
	ld (bc),a
l529dh:
	inc bc
	ld hl,0c5cch
	ld a,(de)
	res 0,(ix+001h)
	cp (hl)
	jp z,l52b0h
	set 0,(ix+001h)
	ld a,(hl)
	ld (de),a
l52b0h:
	inc de
	inc hl
	ld a,(de)
	res 1,(ix+001h)
	cp (hl)
	jp z,l52c1h
	set 1,(ix+001h)
	ld a,(hl)
	ld (de),a
l52c1h:
	inc de
	inc hl
	res 6,(ix+001h)
	ld a,(bc)
	cp (hl)
	jp z,l52d2h
	set 6,(ix+001h)
	ld a,(hl)
	ld (bc),a
l52d2h:
	inc bc
	ret
; 52D4h. E is 0. HL is C4CFh. C is 1.
e_00b:
sub_52d4h:
	ld e,000h
	ld hl,0c4cfh
	ld c,001h
	ld a,(hl)
	or a
	jp z,l52e1h
	ld a,c
l52e1h:
	or e
	ld e,a
	ld hl,0c50fh
	sla c
	ld a,(hl)
	or a
	jp z,l52eeh
	ld a,c
l52eeh:
	or e
	ld e,a
	ld hl,0c54fh
	sla c
	ld a,(hl)
	or a
	jp z,l52fbh
	ld a,c
l52fbh:
	or e
	ld e,a
	ld hl,0c58fh
	sla c
	ld a,(hl)
	or a
	jp z,l5308h
	ld a,c
l5308h:
	or e
	ld e,a
	ld hl,0c5cfh
	sla c
	ld a,(hl)
	or a
	jp z,l5315h
	ld a,c
l5315h:
	or e
	ld e,a
	ld hl,0c65ch
	ld a,(hl)
	cp e
	jp z,l5326h
	ld (hl),e
	ld hl,0c64ch
	set 7,(hl)
	ret
; 5326h. Clears bit 7 of C64Ch.
res7_4c:
l5326h:
	ld hl,0c64ch
	res 7,(hl)
	ret
; 532Ch. IX is C64Bh. The source is 9880h.
cp_9880:
sub_532ch:
	ld ix,0c64bh
	ld hl,0c64dh
	ld de,09880h
	bit 0,(ix+000h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 1,(ix+000h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 2,(ix+000h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 3,(ix+000h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 4,(ix+000h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 5,(ix+000h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 6,(ix+000h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 7,(ix+000h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 0,(ix+001h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 1,(ix+001h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 2,(ix+001h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 3,(ix+001h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 4,(ix+001h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 5,(ix+001h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 6,(ix+001h)
	call nz,sub_53c2h
	inc hl
	inc de
	bit 7,(ix+001h)
	ret z
; 53C2h. Stores 3Fh at 9000h, which enables the SCC.
scc_on:
sub_53c2h:
	ld a,03fh
	ld (09000h),a
	ld a,(hl)
	ld (de),a
	ld a,012h
	ld (09000h),a
	ret
; 53CFh. IX is C4C0h. Bit 7 of byte 2Bh clear jumps to 53EAh.
z_2bc:
l53cfh:
	ld ix,0c4c0h
	bit 7,(ix+02bh)
	jp z,l53eah
	res 7,(ix+02bh)
	ld l,(ix+01bh)
	ld h,(ix+01ch)
	ld de,09800h
	call sub_5461h
l53eah:
	ld a,(0c68bh)
	res 4,a
	ld (0c68bh),a
	ld ix,0c500h
	bit 7,(ix+02bh)
	jp z,l541dh
	res 7,(ix+02bh)
	bit 0,a
	jp z,l5411h
	set 4,a
	ld (0c68bh),a
	ld hl,0c663h
	jp l5417h
; 5411h. L and H are bytes 1Bh and 1Ch. DE is 9820h.
de_9820:
l5411h:
	ld l,(ix+01bh)
	ld h,(ix+01ch)
l5417h:
	ld de,09820h
	call sub_5461h
l541dh:
	ld a,(0c68bh)
	bit 3,a
	jp z,l5430h
	bit 4,a
	jp z,l544bh
	ld hl,0c663h
	jp l5445h
; 5430h. IX is C540h. Bit 7 of byte 2Bh clear jumps to 544Bh.
z_2b4:
l5430h:
	ld ix,0c540h
	bit 7,(ix+02bh)
	jp z,l544bh
	res 7,(ix+02bh)
	ld l,(ix+01bh)
	ld h,(ix+01ch)
l5445h:
	ld de,09840h
	call sub_5461h
l544bh:
	ld ix,0c580h
	bit 7,(ix+02bh)
	ret z
	res 7,(ix+02bh)
	ld l,(ix+01bh)
	ld h,(ix+01ch)
	ld de,09860h
; 5461h. Stores 3Fh at 9000h and clears A.
scc_onb:
sub_5461h:
	ld a,03fh
	ld (09000h),a
	xor a
	ld (0988fh),a
	ld b,020h
l546ch:
	ld a,(hl)
	ld (de),a
	inc hl
	inc de
	djnz l546ch
	ld a,(0c65ch)
	ld (0988fh),a
	ld a,012h
	ld (09000h),a
	ret
; 547Eh. Writes A to port A0h and E to port A1h.
out_a0:
sub_547eh:
	out (0a0h),a
	ex af,af'
	ld a,e
	out (0a1h),a
	ex af,af'
	ret
l5486h:
	and 054h
	rst 28h
	ld d,h
	ex af,af'
	ld d,l
	dec e
	ld d,l
	ld (04755h),a
	ld d,l
	ld h,b
	ld d,l
	add a,h
	ld d,l
	sub l
	ld d,l
	cp (hl)
	ld d,l
	call nc,0f255h
	ld d,l
l549eh:
	inc d
	ld d,(hl)
	dec (hl)
	ld d,(hl)
	ld d,e
	ld d,(hl)
	ld l,h
	ld d,(hl)
	add a,l
	ld d,(hl)
	and b
	ld d,(hl)
	cp l
	ld d,(hl)
	sbc a,056h
	rst 38h
	ld d,(hl)
	jr nz,l5509h
	ld b,c
	ld d,a
	ld b,c
	ld d,a
l54b6h:
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
	ld b,d
	ld d,a
l54ceh:
	ld b,e
	ld d,a
	ld c,c
	ld d,a
	ld c,a
	ld d,a
	ld h,e
	ld d,a
	add a,d
	ld d,a
	sub l
	ld d,a
	xor b
	ld d,a
	cp l
	ld d,a
	jp nc,0ee57h
	ld d,a
	ld a,(bc)
	ld e,b
	add hl,de
	ld e,b
	ex (sp),hl
	ld bc,000e4h
	ld (hl),b
	dec bc
	ld d,b
	ld a,(bc)
	rst 38h
	ex (sp),hl
	ld bc,000e4h
	ld (hl),b
	ld a,(bc)
	ld d,b
	add hl,bc
	jp po,00008h
	nop
	ex (sp),hl
	ld bc,00910h
	jp po,00008h
	nop
	ex (sp),hl
	ld bc,00900h
	rst 38h
	ex (sp),hl
l5509h:
	ld bc,003e4h
	add a,b
	dec bc
	ex (sp),hl
	inc b
	call po,06001h
	ld a,(bc)
	ld d,b
	ld a,(bc)
	ld b,b
	ld a,(bc)
	jr nc,l5524h
	jr nz,l5525h
	rst 38h
	jp po,0e501h
	inc b
	nop
	ld (hl),b
	nop
l5524h:
	nop
l5525h:
	ret pe
	pop hl
	ld bc,001e4h
	rlca
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	ld bc,0e2ffh
	ld bc,00ae5h
	nop
	ld (hl),b
	nop
	nop
	ret pe
	pop hl
	ld bc,004e4h
	rlca
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	ld bc,0e2ffh
	ld bc,00ae5h
	nop
	ld b,d
	pop bc
	or b
	ret pe
	pop hl
	ld bc,008e4h
	ex af,af'
	rlca
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	ld (bc),a
	ld bc,00001h
	rst 38h
	jp po,0e501h
	ld a,(bc)
	nop
	ld (de),a
	call nz,0e800h
	pop hl
	ld bc,008e4h
	add hl,bc
	ex af,af'
	rlca
	ld b,005h
	call po,0e10ah
	ld (bc),a
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	ld bc,0e100h
	ld b,0e4h
	dec bc
	ld bc,0ff00h
	jp po,0a101h
	add a,b
	pop hl
	ld bc,004e4h
	rlca
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	ld bc,0ff00h
	jp po,0e501h
	ld a,(bc)
	nop
	ld h,b
	nop
	nop
	ret pe
	pop hl
	ld bc,008e4h
	add hl,bc
	ex (sp),hl
	ld (bc),a
	call po,07005h
	ld c,060h
	dec c
	ld d,b
	inc c
	ld b,b
	dec bc
	jr nc,l55bbh
	jr nz,l55bch
	djnz l55bdh
	call po,02002h
	dec bc
	djnz l55c5h
l55bbh:
	nop
l55bch:
	add hl,bc
l55bdh:
	rst 38h
	jp po,0e502h
	add hl,bc
	nop
	and b
	and d
l55c5h:
	add a,b
	pop hl
	ld bc,008e4h
	ld b,0e4h
	inc bc
	dec b
	inc b
	inc bc
	ld (bc),a
	ld bc,0ff00h
	jp po,0e501h
	ex af,af'
	ld bc,00000h
	ld bc,064e8h
	nop
	ld d,h
	add a,b
	ld b,l
	nop
	jp po,00503h
	nop
	jp po,00401h
	nop
	inc b
	add a,b
	dec b
	nop
	ld b,000h
	rst 38h
	jp po,0e501h
	ex af,af'
	ld bc,09780h
	nop
	sbc a,b
	nop
	ret pe
	jp po,06401h
	nop
	ld d,h
	add a,b
	ld b,l
	nop
	jp po,00503h
	nop
	jp po,00401h
	nop
	inc b
	add a,b
	dec b
	nop
	ld b,000h
	rst 38h
	jp po,09101h
	ret nz
	pop hl
	ld bc,004e4h
	rlca
	ld b,005h
	inc b
	inc bc
	pop hl
	ld (bc),a
	call po,00403h
	inc bc
	ld (bc),a
	ld bc,002e4h
	ld (bc),a
	ld bc,0e100h
	inc bc
	call po,00101h
	nop
	rst 38h
	jp po,08001h
	ld b,(hl)
	pop hl
	ld bc,001e4h
	add hl,bc
	ex af,af'
	rlca
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	ld bc,003e1h
	inc b
l5649h:
	inc bc
	ld (bc),a
	ld bc,00ae1h
	call po,00100h
	nop
	rst 38h
	jp po,0a101h
	ld hl,(l4a91h)
	add a,c
	ld d,l
	ld (hl),c
	ld h,b
	ld h,c
	ld l,d
	ld d,c
	ld (hl),l
	ld b,c
	add a,b
	ld sp,0218ah
	sub l
	ld de,001a0h
	or b
	rst 38h
	jp po,0b101h
	ld e,d
	sub c
	add a,b
	add a,c
	adc a,d
	ld (hl),c
	sub l
	ld h,c
	and b
	ld d,c
	xor d
	ld b,c
	or l
	ld sp,021c0h
	jp z,0d511h
	ld bc,0ffe0h
	jp po,0b101h
	sub l
	and c
	ret nz
	sub c
	jp z,0d5b1h
	ld (hl),c
	ret po
	ld h,c
	jp pe,0f551h
	ld b,d
	nop
	ld (0220ah),a
	dec d
	ld (de),a
	jr nz,l56a0h
	jr nc,$+1
l56a0h:
	jp po,0c101h
	ret po
	or d
	djnz l5649h
	ld a,(de)
	sub d
	dec h
	add a,d
	jr nc,l571fh
	ld a,(l4562h)
	ld d,d
	ld d,b
	ld b,d
	ld e,d
	ld (02265h),a
	ld (hl),b
	ld (de),a
	ld a,d
	ld (bc),a
	add a,l
	rst 38h
	jp po,06101h
	ret m
	pop hl
	ld bc,004e4h
	dec b
	inc b
	inc bc
	ld (bc),a
	ld bc,002e1h
	call po,00203h
	ld bc,00000h
	call po,00002h
	nop
	nop
	pop hl
	inc bc
	call po,00001h
	nop
	rst 38h
	jp po,07101h
	ret m
	pop hl
	ld bc,004e4h
	dec b
	inc b
	inc bc
	ld (bc),a
	ld bc,002e1h
	call po,00203h
	ld bc,00001h
	call po,00102h
	nop
	nop
	pop hl
	inc bc
	call po,00001h
	nop
	rst 38h
	jp po,08101h
	ret m
	pop hl
	ld bc,004e4h
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	pop hl
	ld (bc),a
	call po,00303h
	ld (bc),a
	ld bc,0e400h
	ld (bc),a
	ld bc,00000h
	pop hl
	inc bc
	call po,00001h
	nop
l571fh:
	rst 38h
	jp po,09101h
	ret m
	pop hl
	ld bc,004e4h
	rlca
	ld b,005h
	inc b
	inc bc
	pop hl
	ld (bc),a
	call po,00403h
	inc bc
	ld (bc),a
	ld bc,002e4h
	ld (bc),a
	ld bc,0e100h
	inc bc
	call po,00101h
	nop
	rst 38h
	rst 38h
	rst 38h
	pop hl
	ld bc,001e4h
	add hl,bc
	rst 38h
	pop hl
	ld bc,001e4h
	rlca
	rst 38h
	pop hl
	ld bc,005e4h
	dec b
	call po,00702h
	call po,00800h
	pop hl
	inc b
	rlca
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	rst 38h
	ex (sp),hl
	ld bc,005e4h
	ld (hl),b
	dec c
	call po,08002h
	dec bc
	call po,09000h
	add hl,bc
	ex (sp),hl
	inc b
	add a,b
	dec bc
	ld (hl),b
	dec bc
	ld h,b
	dec bc
	ld d,b
	dec bc
	ld b,b
	dec bc
	jr nc,l578ah
	jr nz,l578ch
	rst 38h
	pop hl
	ld bc,014e4h
	dec b
	jp po,05201h
l578ah:
	nop
	pop hl
l578ch:
	ld bc,010e4h
	inc b
	inc bc
	call po,00206h
	rst 38h
	pop hl
	ld bc,014e4h
	ld b,0e2h
	ld bc,00062h
	pop hl
	ld bc,010e4h
	dec b
l57a3h:
	inc b
	call po,00206h
	rst 38h
	jp po,07201h
	jr nc,$-29
	ld (bc),a
	call po,00705h
	pop hl
	ld (bc),a
	call po,00706h
	call po,00508h
	call po,00404h
	rst 38h
	jp po,08201h
	jr nc,l57a3h
	ld (bc),a
	call po,00805h
	pop hl
	ld (bc),a
	call po,00806h
	call po,00608h
	call po,00504h
	rst 38h
	jp po,09201h
	jr nc,$-29
	ld bc,005e4h
	ld a,(bc)
	call po,00806h
	call po,00708h
	call po,00604h
	pop hl
	dec b
	call po,0050ah
	inc b
	inc bc
	ld (bc),a
	ld bc,0e2ffh
	ld bc,030a2h
	pop hl
	ld bc,005e4h
	ld a,(bc)
	call po,00906h
	call po,00808h
	call po,00704h
	pop hl
	dec b
	call po,0050ah
	inc b
	inc bc
	ld (bc),a
	ld bc,0e2ffh
	ld bc,009e5h
	ld bc,094a0h
	ld d,b
	sub (hl)
	nop
	sub a
	nop
	sbc a,b
	nop
	rst 38h
	pop hl
	ld bc,008e4h
	dec b
	call po,00807h
	call po,00706h
	call po,00805h
	call po,00804h
	call po,00804h
	call po,00803h
	call po,00802h
	pop hl
	ld bc,001e4h
	rlca
	ld b,005h
	inc b
	inc bc
	ld (bc),a
	rst 38h
l583eh:
	jp p,01258h
	ld e,c
	ld (l5259h),a
	ld e,c
	ld (hl),d
	ld e,c
	sub d
	ld e,c
	or d
	ld e,c
	jp nc,0f259h
	ld e,c
	ld (de),a
	ld e,d
	ld (l5259h+1),a
	ld e,d
	ld (hl),d
	ld e,d
	sub d
	ld e,d
	or d
	ld e,d
	jp nc,0f25ah
	ld e,d
	ld (de),a
	ld e,e
	ld (l5259h+2),a
	ld e,e
	ld (hl),d
	ld e,e
	sub d
	ld e,e
	or d
	ld e,e
	jp nc,0f25bh
	ld e,e
	ld (de),a
	ld e,h
	ld (l5259h+3),a
	ld e,h
	ld (hl),d
	ld e,h
	sub d
	ld e,h
	or d
	ld e,h
	jp nc,0f25ch
	ld e,h
	ld (de),a
	ld e,l
	ld (l525dh),a
	ld e,l
	ld (hl),d
	ld e,l
	sub d
	ld e,l
	or d
	ld e,l
	jp nc,0f25dh
	ld e,l
	ld (de),a
	ld e,(hl)
	ld (l525eh),a
	ld e,(hl)
	ld (hl),d
	ld e,(hl)
	sub d
	ld e,(hl)
	or d
	ld e,(hl)
	jp nc,0f25eh
	ld e,(hl)
	ld (de),a
	ld e,a
	ld (l525fh),a
	ld e,a
	ld (hl),d
	ld e,a
	sub d
	ld e,a
	or d
	ld e,a
	jp nc,0f25fh
	ld e,a
	ld (de),a
	ld h,b
	ld (l525fh+1),a
	ld h,b
	ld (hl),d
	ld h,b
	sub d
	ld h,b
	or d
	ld h,b
	jp nc,0f260h
	ld h,b
	ld (de),a
	ld h,c
	ld (l525fh+2),a
	ld h,c
	ld (hl),d
	ld h,c
	sub d
	ld h,c
	or d
	ld h,c
	jp nc,0f261h
	ld h,c
	ld (de),a
	ld h,d
	ld (l5262h),a
	ld h,d
	ld (hl),d
	ld h,d
	sub d
	ld h,d
	or d
	ld h,d
	jp nc,0f262h
	ld h,d
	ld (de),a
	ld h,e
	ld (l5262h+1),a
	ld h,e
	ld (hl),d
	ld h,e
	sub d
	ld h,e
	or d
	ld h,e
	jp nc,0f263h
	ld h,e
	ld (de),a
	ld h,h
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	nop
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	nop
	ret m
	ret p
	ret pe
	ret po
	ret c
	ret nc
	ret z
	ret nz
	cp b
	or b
	xor b
	and b
	sbc a,b
	sub b
	adc a,b
	add a,b
	ld a,b
	ld (hl),b
	ld l,b
	ld h,b
	ld e,b
	ld d,b
	ld c,b
	ld b,b
	jr c,l597dh
	jr z,l596fh
	jr l5961h
	ex af,af'
	nop
	ret p
	ret po
	ret nc
	ret nz
	or b
	and b
	sub b
	add a,b
	ld (hl),b
	ld h,b
	ld d,b
	ld b,b
	jr nc,l5981h
l5961h:
	djnz l5963h
l5963h:
	ret p
	ret po
	ret nc
	ret nz
	or b
	and b
	sub b
	add a,b
	ld (hl),b
	ld h,b
	ld d,b
	ld b,b
l596fh:
	jr nc,l5991h
	djnz l5973h
l5973h:
	ld c,(hl)
	ld h,d
	ld l,l
	ld (hl),l
	ld a,d
	ld a,l
	ld a,(hl)
	ld a,a
	ld a,(hl)
	ld a,l
l597dh:
	ld a,d
	ld (hl),l
	ld l,l
	ld h,d
l5981h:
	ld c,(hl)
	nop
	or c
	sbc a,l
	sub d
	adc a,d
	add a,l
	add a,d
	add a,c
	add a,b
	add a,c
	add a,d
	add a,l
	adc a,d
	sub d
	sbc a,l
l5991h:
	or c
	nop
	add hl,de
	ld sp,l5a47h
	ld l,d
	ld (hl),l
	ld a,l
	ld a,a
	ld a,l
	ld (hl),l
	ld l,d
	ld e,d
	ld b,a
	ld sp,00019h
	rst 20h
	rst 8
	cp c
	and (hl)
	sub (hl)
	adc a,e
	add a,e
	add a,b
	add a,e
	adc a,e
	sub (hl)
	and (hl)
	cp c
	rst 8
	rst 20h
	nop
	ret p
	ret po
	ret nc
	ret nz
	or b
	and b
	sub b
	add a,b
	sub b
	and b
	or b
	ret nz
	ret nc
	ret po
	ret p
	nop
	djnz l59e5h
	jr nc,l5a07h
	ld d,b
	ld h,b
	ld (hl),b
	ld a,a
	ld (hl),b
	ld h,b
	ld d,b
	ld b,b
	jr nc,l59f1h
	djnz l59d3h
l59d3h:
	ret po
	ret nz
	and b
	add a,b
	and b
	ret nz
	ret po
	nop
	jr nz,l5a1dh
	ld h,b
	ld a,a
	ld h,b
	ld b,b
	jr nz,l59e3h
l59e3h:
	ret po
	ret nz
l59e5h:
	and b
	add a,b
	and b
	ret nz
	ret po
	nop
	jr nz,l5a2dh
	ld h,b
	ld a,a
	ld h,b
	ld b,b
l59f1h:
	jr nz,l59f3h
l59f3h:
	add hl,de
	ld sp,l5a47h
	ld l,d
	ld (hl),l
	ld a,l
	ld a,a
	ld a,l
	ld (hl),l
	ld l,d
	ld e,d
	ld b,a
	ld sp,00019h
	ret p
	ret po
	ret nc
	ret nz
l5a07h:
	or b
	and b
	sub b
	add a,b
	sub b
	and b
	or b
	ret nz
	ret nc
	ret po
	ret p
	nop
	add hl,de
	ld sp,l5a47h
	ld l,d
	ld (hl),l
	ld a,l
	ld a,a
	ld a,l
	ld (hl),l
l5a1dh:
	ld l,d
	ld e,d
	ld b,a
	ld sp,00019h
	ret po
	ret nz
	and b
	add a,b
	and b
	ret nz
	ret po
	nop
	jr nz,l5a6dh
l5a2dh:
	ld h,b
	ld a,a
	ld h,b
	ld b,b
	jr nz,l5a33h
l5a33h:
	add hl,de
	ld sp,l5a47h
	ld l,d
	ld (hl),l
	ld a,l
	ld a,a
	ld a,l
	ld (hl),l
	ld l,d
	ld e,d
	ld b,a
	ld sp,08019h
	sub b
	and b
	or b
	ret nz
l5a47h:
	ret nc
	ret po
	ret p
	nop
	djnz l5a6dh
	jr nc,l5a8fh
	ld d,b
	ld h,b
	ld (hl),b
	nop
	add hl,de
	ld sp,l5a47h
	ld l,d
	ld (hl),l
	ld a,l
	ld a,a
	ld a,l
	ld (hl),l
	ld l,d
	ld e,d
	ld b,a
	ld sp,08019h
	and b
	ret nz
	ret po
	nop
	jr nz,$+66
	ld h,b
	add a,b
	and b
	ret nz
l5a6dh:
	ret po
	nop
	jr nz,l5ab1h
	ld h,b
	ld bc,0402ah
	ld d,b
	ld e,h
	ld l,b
	ld (hl),b
	ld a,b
	ld a,a
	ld a,b
	ld (hl),b
	ld l,b
	ld e,h
	ld d,b
	ld b,b
	ld hl,(0d6ffh)
	ret nz
	or b
	and h
	sbc a,b
	sub b
	adc a,b
	add a,c
	adc a,b
	sub b
	sbc a,b
	and h
l5a8fh:
	or b
	ret nz
	sub 000h
	ld b,b
	ld a,a
	ld b,b
	ld bc,081c0h
	ret nz
	ld bc,07f40h
	ld b,b
	ld bc,001c0h
	ld b,b
	ld bc,001e0h
	jr nz,l5aa8h
	ret p
l5aa8h:
	ld bc,00110h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	ld b,b
	ld b,b
l5ab1h:
	ld b,b
	ld a,b
	ld (hl),b
	ld l,b
	ld h,b
	ld e,b
	ld d,b
	ld c,b
	ld b,b
	jr c,l5aech
	jr z,l5adeh
	jr l5ad0h
	ex af,af'
	nop
	ld a,b
	ld (hl),b
	ld l,b
	ld h,b
	ld e,b
	ld d,b
	ld c,b
	ld b,b
	jr c,l5afch
	jr z,l5aeeh
	jr l5ae0h
l5ad0h:
	ex af,af'
	nop
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
l5adeh:
	add a,b
	add a,b
l5ae0h:
	add a,b
	add a,b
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
l5aech:
	nop
	nop
l5aeeh:
	nop
	nop
	nop
	nop
	nop
	ld b,b
	ld a,a
	ld b,b
	ld bc,02010h
	dec l
	scf
	ld b,h
l5afch:
	ld c,(hl)
	ld e,c
	ld h,e
	ld l,h
	ld (hl),e
	ld a,b
	ld a,h
	ld a,a
	ld a,h
	ld a,b
	ld (hl),e
	ld l,h
	ld e,c
	ld c,(hl)
	ld b,h
	scf
	dec l
	jr nz,l5b1fh
	inc bc
	ld (bc),a
	ld bc,l4000h
	ld a,a
	ld b,b
	djnz $+3
	jp pe,0c3d6h
	cp c
	xor a
	and h
	sbc a,h
l5b1fh:
	sub l
	adc a,a
	adc a,d
	add a,(hl)
	add a,e
	add a,c
	add a,e
	add a,(hl)
	adc a,d
	adc a,a
	sub l
	sbc a,h
	and h
	xor a
	cp c
	jp 0ead6h
	rst 38h
	nop
	ld b,b
	ld a,a
	ld b,b
	nop
	ret nz
	rst 38h
	ret nz
	dec b
	ex de,hl
	sub 0c3h
	cp c
	xor a
	and h
	sbc a,h
	sub l
	adc a,a
	adc a,c
	add a,h
	add a,c
	add a,h
	adc a,c
	adc a,a
	sub l
	sbc a,h
	and h
	xor a
	cp c
	jp 0ead6h
	nop
	ret p
	ret po
	ret nc
	ret nz
	or b
	and b
	sub b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
l5b66h:
	add a,b
	add a,b
	add a,b
	add a,b
	ld a,a
	ld (hl),b
	ld h,b
	ld d,b
	ld b,b
	jr nc,l5b91h
	djnz l5b73h
l5b73h:
	jr nc,$+82
	ld h,b
	ld (hl),b
	ld h,b
	ld d,b
	jr nc,l5b7bh
l5b7bh:
	ret nc
	or b
	and b
	sub b
	and b
	or b
	ret nc
	nop
	ld b,b
	ld h,b
	ld (hl),b
	ld h,b
	ld b,b
	nop
	ret nz
	and b
	sub b
	and b
	ret nz
	nop
l5b8fh:
	ld (hl),b
	nop
l5b91h:
	sub b
	jr nc,l5be4h
	ld d,b
	jr nc,l5b97h
l5b97h:
	nop
	djnz l5bdah
	ld h,b
	ld (hl),b
	ld h,b
	jr nc,l5b8fh
	ret po
	ret po
	nop
	jr nz,l5bc4h
	djnz l5b66h
	and b
	sub b
	and b
	ret nz
	nop
	nop
	ret nc
	or b
	or b
	ret nc
	nop
	nop
	and b
	sub b
	sub b
	and b
	and b
	or b
	or b
	or b
	ret nz
	ret nz
	ret nc
	ret nc
	ret po
	ret po
	ret p
	ret p
	nop
	nop
l5bc4h:
	djnz l5bd6h
	jr nz,l5be8h
	jr nc,l5bfah
	ld b,b
	ld b,b
	ld d,b
	ld d,b
	ld h,b
	ld h,b
	ld h,b
	ld d,b
	nop
	ld a,a
	nop
	add a,b
l5bd6h:
	and b
	ret nz
	ret c
	ret p
l5bdah:
	ex af,af'
	jr nz,l5c0dh
	ld b,b
	ld d,b
	ld h,b
	ld (hl),b
	ld a,b
	ld a,h
	ld a,a
l5be4h:
	ld a,h
	ld a,b
	ld (hl),b
	ld h,b
l5be8h:
	ld d,b
	ld b,b
	jr nc,l5c0ch
	ex af,af'
	ret p
	ret c
	ret nz
	and b
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
l5bfah:
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
l5c0ch:
	ld a,a
l5c0dh:
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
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
	nop
	nop
	nop
	nop
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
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
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	nop
	nop
l5c6ch:
	nop
	nop
	nop
	nop
	nop
	nop
	add a,b
	adc a,(hl)
	and b
	ret nz
	ret po
	nop
	jr nz,l5cb9h
	ld a,03ch
	ld a,(03137h)
	add hl,hl
	jr nz,$+30
	djnz l5c84h
l5c84h:
	and 0c0h
	ret nc
	nop
	jr nz,$+65
	djnz l5c6ch
	add a,b
l5c8dh:
	ret nz
	nop
	jr nz,l5c91h
l5c91h:
	sub b
	nop
	ld (hl),b
	ld d,b
	jr nz,l5ce7h
	ld (hl),b
	jr nc,l5c9ah
l5c9ah:
	ld d,b
	ld a,a
	ld h,b
	djnz l5ccfh
	ld b,b
	nop
	or b
	djnz l5d04h
	nop
	ret po
	ret p
	nop
	or b
	sub b
	ret nz
	djnz l5c8dh
	and b
	ret nz
	ret p
	ret nz
	and b
	add a,b
	adc a,b
	sub b
	sbc a,b
	and b
	or b
	or b
l5cb9h:
	cp b
	ret nz
	ret z
	ret nc
	ret c
	ret po
	ret pe
	ret p
	ret m
	nop
	ex af,af'
	djnz l5cdeh
	jr nz,l5cf0h
	jr nc,l5d02h
	ld b,b
	ld c,b
	ld d,b
	ld e,b
	ld h,b
l5ccfh:
	ld l,b
	ld (hl),b
	ld a,b
	nop
	jr nz,l5d05h
	ld b,b
	ld d,b
	ld h,b
	ld l,b
	ld (hl),b
	ld a,b
	ld (hl),b
	ld l,b
	ld h,b
l5cdeh:
	ld d,b
	ld b,b
	jr nc,l5d02h
	nop
	ret po
	ret nc
	ret nz
	or b
l5ce7h:
	and b
	sbc a,b
	sub b
	adc a,b
	sub b
	sbc a,b
	and b
	or b
	ret nz
l5cf0h:
	ret nc
	ret po
	nop
	nop
	nop
	nop
	nop
	ld a,b
	ld a,b
	nop
	nop
	add a,b
	add a,b
	add a,b
	nop
	nop
	nop
	nop
l5d02h:
	ld a,b
	ld a,b
l5d04h:
	ld a,b
l5d05h:
	nop
	add a,b
	add a,b
	nop
	nop
	nop
	nop
	ld a,b
	ld a,b
	nop
	nop
	add a,b
	add a,b
	ld a,b
	ld a,b
	ld a,b
	ld a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	ld a,b
	ld a,b
	ld a,b
	ld a,b
	ld a,b
	ld a,b
	ld a,b
	ld a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	or b
	ret nz
	djnz l5d71h
	ld hl,(01a2ch)
	nop
	ret po
	ret nc
	ret po
	ld (07053h),hl
	ld (hl),l
	ld (hl),b
	ld sp,080eah
	adc a,b
	adc a,d
	adc a,h
	adc a,(hl)
	nop
	ld a,a
	ld (hl),l
	ld (hl),e
	ld h,d
	nop
	ret nz
l5d71h:
	sub b
	nop
	jr nz,l5da5h
	ld b,b
	ld d,b
	ld e,b
	ld h,b
	ld l,b
	ld (hl),b
	ld l,b
	ld h,b
	ld e,b
	ld d,b
	ld b,b
	jr nc,l5da2h
	nop
	ret po
	ret nc
	ret nz
	or b
	and b
	sbc a,b
	sub b
	adc a,b
	sub b
	sbc a,b
	and b
	or b
	ret nz
	ret nc
	ret po
	nop
	nop
	nop
	nop
	nop
	ld (hl),b
	ld (hl),b
	nop
	nop
	add a,b
	add a,b
	add a,b
	nop
	nop
	nop
	nop
l5da2h:
	ld (hl),b
	ld (hl),b
	ld (hl),b
l5da5h:
	nop
	add a,b
	add a,b
	nop
	nop
	nop
	nop
	ld (hl),b
	ld (hl),b
	nop
	nop
	add a,b
	add a,b
	nop
	nop
	nop
	add a,b
	nop
	ld (hl),b
	ld (hl),b
	ld (hl),b
	nop
	nop
	nop
	add a,b
l5dbeh:
	nop
	nop
	nop
	add a,b
	add a,b
	add a,b
	add a,b
l5dc5h:
	nop
l5dc6h:
	add a,b
	nop
	nop
	nop
	nop
	add a,b
	add a,b
	add a,b
	nop
	add a,b
	add a,b
	add a,b
	nop
	jr nc,l5dc5h
	jr nc,l5e17h
	ld d,b
	ld h,b
	ld h,b
	ld (hl),b
	ld a,c
	ld (hl),b
	ld a,b
	ld b,b
	nop
	nop
	ld c,070h
	add a,e
	ld h,b
	ld d,b
	nop
	nop
	nop
	ld h,074h
	add a,d
	add a,h
	ld h,l
	ld h,h
	call po,08493h
	ld (hl),b
	ld (hl),b
	ld (hl),b
	ld (hl),b
	ld (hl),b
	ld (hl),b
	ld (hl),b
	ld (hl),b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	ld (hl),b
	ld (hl),b
	ld (hl),b
	add a,b
	add a,b
	add a,b
	ld (hl),b
	ld (hl),b
	ld (hl),b
	ld (hl),b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	and b
	sub b
	sub b
	sub b
	and b
l5e17h:
	and b
	or b
	or b
	ret nz
	ret nz
	ret nc
	ret nc
	ret po
	ret po
	ret p
	ret p
	nop
	nop
	djnz l5e36h
	jr nz,l5e48h
	jr nc,l5e5ah
	ld b,b
	ld b,b
	ld d,b
	ld d,b
	ld h,b
	ld h,b
	ld h,b
	ld d,b
	ld (hl),b
	ld (hl),b
	ld h,b
	add a,b
l5e36h:
	sub b
	sub b
	add a,b
	add a,b
	ld b,b
	ld b,b
	jr nc,l5dbeh
	sub b
	sub b
	add a,b
	add a,b
	jr nz,l5e64h
	djnz l5dc6h
	sub b
	sub b
l5e48h:
	add a,b
	add a,b
	nop
	nop
	ret p
	add a,b
	sub b
	sub b
	add a,b
	add a,b
	nop
l5e53h:
	ret m
	ret p
	ret pe
	ret po
	ret c
	ret nc
	ret z
l5e5ah:
	ret nz
	cp b
	or b
	xor b
	and b
	sbc a,b
	sub b
	adc a,b
	add a,b
	adc a,b
l5e64h:
	sub b
	sbc a,b
	and b
	xor b
	or b
	cp b
	ret nz
	ret z
	ret nc
	ret c
	ret po
	ret pe
	ret p
	ret m
	ld a,b
	ld (hl),b
	ld l,b
	ld h,b
	ld e,b
	ld d,b
	ld b,b
	ld b,b
	jr c,l5each
	jr z,l5e9eh
	jr l5e90h
	ex af,af'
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
	nop
	nop
	nop
l5e90h:
	nop
	nop
	ret m
	ret p
	ret pe
	ret po
	ret c
	ret nc
	ret z
	ret nz
	cp b
	or b
	xor b
	and b
l5e9eh:
	sbc a,b
	sub b
	adc a,b
	add a,b
	ld a,b
	ld (hl),b
	ld l,b
	ld h,b
	ld e,b
	ld d,b
	ld c,b
	ld b,b
	jr c,l5edch
l5each:
	jr z,l5eceh
	jr l5ec0h
	ex af,af'
	nop
	nop
	dec b
	ld a,(bc)
	djnz l5ecch
	ld a,(de)
	jr nz,l5edfh
	jr nc,l5ef1h
	ld a,(04540h)
	ld c,d
l5ec0h:
	ld d,b
	ld d,l
	ld h,b
	ld h,l
	ld l,d
	ld h,l
	ld l,d
	ld (hl),b
	ld (hl),l
	ld a,d
	ld a,a
	ld (hl),b
l5ecch:
	ld h,b
	ld d,b
l5eceh:
	ld b,b
	jr nc,l5ef1h
	djnz l5e53h
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	nop
	nop
l5edch:
	nop
	nop
	nop
l5edfh:
	nop
	nop
	nop
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	nop
	nop
	nop
	nop
	nop
	nop
	nop
l5ef1h:
	nop
	nop
	ld a,(bc)
	dec d
	jr nz,l5f21h
	dec (hl)
	ld b,b
	ld c,d
	ld d,l
	ld h,b
	ld l,d
	ld (hl),l
	ld a,a
	ld h,b
	ld b,b
	jr nz,l5f03h
l5f03h:
	ret po
	ret nz
	and b
	add a,b
	adc a,d
	sub l
	and b
	xor d
	or l
	ret nz
	jp z,0e0d5h
	jp pe,080f5h
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
l5f1fh:
	add a,b
	add a,b
l5f21h:
	add a,b
	ld a,a
l5f23h:
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	ld a,a
	add a,b
l5f4bh:
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	nop
	ld a,a
	nop
	add a,b
l5f56h:
	and b
	ret nz
	ret c
	ret p
	ex af,af'
	jr nz,l5f8dh
	ld b,b
	ld d,b
	ld h,b
	ld (hl),b
	ld a,b
l5f62h:
	ld a,h
	ld a,a
	ld a,h
	ld a,b
	ld (hl),b
	ld h,b
	ld d,b
	ld b,b
	jr nc,l5f8ch
	ex af,af'
	ret p
	ret c
	ret nz
	and b
	add a,b
	nop
	ld a,a
	ld (hl),b
	ld (hl),b
	ld h,b
	ld h,b
	ld b,b
	jr nz,l5f7bh
l5f7bh:
	ret po
	ret nz
	and b
	and b
	sub b
	sub b
	add a,b
	nop
	ld a,a
	ld (hl),b
	ld (hl),b
	ld h,b
	ld h,b
	ld b,b
	jr nz,l5f8bh
l5f8bh:
	ret po
l5f8ch:
	ret nz
l5f8dh:
	and b
	and b
	sub b
	sub b
	nop
	add a,b
	ld a,a
	add a,b
	ld (hl),b
	add a,b
	ld h,b
	add a,b
	ld d,b
	add a,b
	ld b,b
	add a,b
	jr nc,l5f1fh
	jr nz,l5f21h
	djnz l5f23h
	nop
	add a,b
	ret p
	add a,b
	ret po
	add a,b
	ret nc
	add a,b
	ret nz
	add a,b
	or b
	add a,b
	and b
	add a,b
	sub b
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld a,a
	add a,b
	ld h,b
	add a,b
	ld b,b
	add a,b
	djnz l5f4bh
	ret p
	add a,b
	ret nc
	add a,b
	or b
	add a,b
	sub b
	nop
	add a,b
	jr nz,l5f56h
	ld b,b
	add a,b
	ld h,b
	add a,b
	ld a,a
	add a,b
	ld h,b
	add a,b
	ld b,b
	add a,b
	jr nz,l5f62h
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
	djnz $-126
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
	add a,b
