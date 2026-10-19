; Bank 0A at A000h. page_a000_0a maps this window.

; A000h. Clears E1D5h. near_id set stores 1 at CA61h.
clr_d5:
	xor a
	ld (0e1d5h),a
	ld a,(0ca65h)
	or a
	jr nz,la048h
	ld a,(0d8c0h)
	or a
	jr nz,la04eh
	ld hl,0cab2h
	ld (hl),0f0h
	ld hl,la054h
la018h:
	push hl
	ld a,(hl)
	cp 0ffh
	jr z,la042h
	ld a,(0ca4ah)
	cp (hl)
	jr nz,la03ah
	inc hl
	ld a,(hl)
	cp 039h
	ld a,(0ca76h)
	jr z,la030h
	ld a,(0ca4bh)
la030h:
	cp (hl)
	jr nz,la03ah
	inc hl
	ld a,(hl)
	ld (0cab0h),a
	pop hl
	ret
la03ah:
	pop hl
	ld a,003h
	call add_hl_a
	jr la018h
la042h:
	pop hl
	ld a,002h
	ld (0cab0h),a
la048h:
	ld hl,0ca61h
	ld (hl),001h
	ret
la04eh:
	ld hl,0ca61h
	ld (hl),002h
	ret
la054h:
	ld c,004h
	ld bc,0050eh
	ld bc,03913h
	ld bc,00812h
	ld bc,00801h
	ld bc,0050dh
	nop
	rst 38h
	ld a,(0ca65h)
	or a
	ret nz
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(0dff8h)
	or a
	ret nz
	ld a,(0cab0h)
	call dispatch_a
	adc a,b
	and b
	add a,d
	and b
	cp e
	and b
	ld hl,0ca61h
	ld (hl),002h
	ret
; A088h. Dispatches the byte at CAB1h.
go_b1:
	ld a,(0cab1h)
	call dispatch_a
	sub h
	and b
	and c
	and b
	or b
	and b
	ld hl,0ca61h
	ld (hl),002h
	ld hl,0cab1h
	inc (hl)
	inc hl
	ld (hl),0ffh
	ret
; A0A1h. Counts CAB2h down, then clears CAB1h.
dec_b2:
	ld hl,0cab2h
	dec (hl)
	ret nz
	ld hl,0cab1h
	inc (hl)
	ld hl,0ca61h
	ld (hl),001h
	ret
; A0B0h. Returns unless active_id is 1.
id_one:
	ld a,(0cb21h)
	dec a
	ret nz
	ld hl,0e1d5h
	ld (hl),001h
	ret
; A0BBh. Counts CAB2h down, then stores F0h.
dec_f0:
	ld hl,0cab2h
	dec (hl)
	ret nz
	ld (hl),0f0h
	ld a,(0ca03h)
	rra
	rra
	ld b,a
	ld a,r
	xor b
	rlca
	and 003h
	inc a
	ld (0ca61h),a
	ret
; A0D3h. Calls the CA9Bh clear.
call_9b:
	call sub_a10fh
	ld a,(0cab6h)
	or a
	ret nz
; A0DBh. Clears CA8Eh and compares the pager with 4.
clr_8e:
sub_a0dbh:
	ld hl,0ca8eh
	ld (hl),000h
	ld a,(0ca4ah)
	cp 004h
	ret nz
	ld b,002h
	ld a,(0ca4bh)
	cp 009h
	jr z,la108h
	ld a,(0ca76h)
	cp 011h
	ret nz
	dec b
	ld a,001h
	ld (0cab6h),a
	push bc
	call sub_a168h
	push hl
	ld hl,090a0h
	call sub_a19eh
	pop hl
	pop bc
la108h:
	ld (hl),b
	ld a,040h
	ld (0ca8ch),a
	ret
; A10Fh. Clears CA9Bh and compares the pager with 0Ah.
clr_9b:
sub_a10fh:
	ld hl,0ca9bh
	ld (hl),000h
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld a,(0ca4bh)
	cp 010h
	jr z,la140h
	cp 011h
	jr z,la140h
	cp 00bh
	jr z,la140h
	cp 00ch
	jr z,la140h
	ld a,(0ca50h)
	cp 003h
	jr z,la137h
	cp 006h
	ret nz
la137h:
	ld hl,0cb28h
	ld (hl),000h
	inc l
	ld (hl),020h
	ret
la140h:
	ld (hl),001h
	ret
; A143h. Returns when bit 2 of D7D5h is set.
bit2_d5:
	ld a,(0d7d5h)
	and 004h
	ret nz
	ld a,(0d7d5h)
	bit 4,a
	ret z
	ld a,(0cb3fh)
	or a
	ret z
	ld hl,0cb39h
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	ld hl,0d7d5h
	set 3,(hl)
	ld hl,01000h
	ld (0cb3ah),hl
	ret
; A168h. Stores 1000h at CAB7h.
st_1000:
sub_a168h:
	ld de,01000h
	ld (0cab7h),de
	ret
; A170h. gfx_id of 11h stores 1000h at CAB7h.
gfx_11:
	ld a,(0ca76h)
	cp 011h
	jr z,sub_a168h
	ld a,(0cab6h)
	or a
	ret z
	ld a,(0ca4ah)
	cp 004h
	jr nz,la18ah
	ld a,(0ca4bh)
	cp 009h
	jr z,la194h
la18ah:
	ld hl,(0cab7h)
	dec hl
	ld (0cab7h),hl
	ld a,h
	or l
	ret nz
la194h:
	xor a
	ld (0cab6h),a
	call sub_a0dbh
	ld hl,080a0h
; A19Eh. Returns when active_id is below 20h.
id_20:
sub_a19eh:
	ld a,(0cb21h)
	cp 020h
	ret c
	cp 023h
	ret nc
	push hl
	ld hl,0d8a4h
	call sub_b3e5h
	pop hl
	ld de,0d8a4h
	ld a,(0ca42h)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	ld bc,01010h
	jp lmmm
; A1C1h. Stores 1 at CA7Bh and 0 in the next byte.
set_7b:
	ld hl,0ca7bh
	ld (hl),001h
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),002h
	ld hl,0d7d7h
	set 7,(hl)
	ret
; A1D2h. Returns when CA7Bh is 0.
nz_7b:
	ld a,(0ca7bh)
	or a
	ret z
	cp 003h
	ret z
	dec a
	jr z,la1f0h
	ld hl,(0ca7ch)
	dec hl
	ld (0ca7ch),hl
	ld a,h
	or l
	ret nz
	ld hl,0ca7bh
	inc (hl)
	call sub_a204h
	jr la234h
la1f0h:
	ld hl,(0ca7ch)
	dec hl
	ld (0ca7ch),hl
	ld a,h
	or l
	ret nz
	ld hl,0ca7bh
	inc (hl)
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),002h
; A204h. Returns unless active_id is 0Eh.
id_0e:
sub_a204h:
	ld a,(0cb21h)
	cp 00eh
	ret nz
	call sub_a286h
	ld hl,0b090h
	ld a,(0ca7bh)
	or a
	jr z,la220h
	dec a
	jr z,la220h
	ld h,0c0h
	dec a
	jr z,la220h
	ld h,0d0h
la220h:
	ld de,0d8a4h
	ld a,(0ca42h)
	rlca
	rlca
	rlca
	rlca
	and 0f0h
	or 0c8h
	ld bc,01010h
	jp lmmm
la234h:
	ld hl,0e1d8h
	ld (hl),001h
	inc hl
	ld (hl),080h
	inc hl
	ld (hl),018h
	inc hl
	ld (hl),018h
	ld hl,0d7d7h
	set 5,(hl)
	ld hl,0d7e2h
	res 0,(hl)
	ret
; A24Dh. Returns when E1D8h is 0.
nz_d8:
	ld a,(0e1d8h)
	or a
	ret z
	ld hl,0e1d9h
	dec (hl)
	jr z,la28ch
	ld a,(hl)
	ld hl,0d6bch
	ld b,022h
	dec a
	jr z,la26eh
	ld hl,0d6b8h
	dec b
	dec a
	jr z,la26eh
	ld hl,0d6b4h
	dec b
	dec a
	ret nz
la26eh:
	ld a,(hl)
	or a
	ret z
	push hl
	push bc
	ld a,b
	call 092d2h
	pop af
	push af
	call 092dbh
	pop bc
	pop hl
	ret nc
	ld (hl),000h
	ld a,(0cb21h)
	cp b
	ret nz
; A286h. HL is D8A4h and it jumps to B3E5h.
hl_a4b:
sub_a286h:
	ld hl,0d8a4h
	jp sub_b3e5h
la28ch:
	ld (hl),080h
	ret
; A28Fh. Returns when E1D8h is 0.
z_d8b:
sub_a28fh:
	ld a,(0e1d8h)
	or a
	ret z
	call sub_a29dh
	call sub_a376h
	jp la31bh
; A29Dh. Returns to the short path when E1DCh is 0.
z_dc:
sub_a29dh:
	ld a,(0e1dch)
	or a
	jr z,la2ach
	ld hl,0e1d9h
	dec (hl)
	ret nz
	xor a
	ld (0e1dch),a
la2ach:
	ld a,(0e1d8h)
	dec a
	call dispatch_a
	in a,(0a2h)
	ret pe
	and d
	ret po
	and d
	ini
	in a,(0a2h)
	jp p,0e0a2h
	and d
	rst 30h
	and d
	in a,(0a2h)
	call m,0e0a2h
	and d
	ld bc,0dba3h
	and d
	ld b,0a3h
	ret po
	and d
	dec bc
	and e
	push de
	and d
	ld hl,0e1d8h
	ld (hl),001h
	ret
; A2DBh. BC is 0178h.
bc_178:
	ld bc,00178h
	jr la2e3h
; A2E0h. BC is FF18h and HL is E1DAh.
bc_n18:
	ld bc,0ff18h
la2e3h:
	ld hl,0e1dah
	jr la311h
; A2E8h. BC is 0138h.
bc_138:
	ld bc,00138h
	jr la30eh
; A2EDh. BC is 0158h.
bc_158:
	ld bc,00158h
	jr la30eh
; A2F2h. BC is 0178h.
bc_178b:
	ld bc,00178h
	jr la30eh
; A2F7h. BC is 0198h.
bc_198:
	ld bc,00198h
	jr la30eh
; A2FCh. BC is FF78h.
bc_n78:
	ld bc,0ff78h
	jr la30eh
; A301h. BC is FF58h.
bc_n58:
	ld bc,0ff58h
	jr la30eh
; A306h. BC is FF38h.
bc_n38:
	ld bc,0ff38h
	jr la30eh
; A30Bh. BC is FF18h and HL is E1DBh.
bc_n18b:
	ld bc,0ff18h
la30eh:
	ld hl,0e1dbh
la311h:
	ld a,(hl)
	add a,b
	ld (hl),a
	cp c
	ret nz
	ld hl,0e1d8h
	inc (hl)
	ret
la31bh:
	ld a,(0e1d8h)
	or a
	ret z
	call sub_a325h
	jr la361h
; A325h. Shifts tick twice. C starts at 0.
sh_tick:
sub_a325h:
	ld a,(0ca03h)
	ld c,000h
	rra
	rra
	rra
	jr c,la331h
	ld c,008h
la331h:
	ld a,(0e1d8h)
	cp 009h
	jr c,la33ch
	ld a,c
	add a,010h
	ld c,a
la33ch:
	ld a,(0e1dbh)
	ld d,a
	ld a,(0e1dah)
	ld e,a
	ld a,(0e1dch)
	or a
	jr z,la358h
	ld a,(0e1d9h)
	rra
	rra
	rra
	ld a,002h
	jr c,la356h
	ld a,0feh
la356h:
	add a,d
	ld d,a
la358h:
	ld hl,0dc00h
	call 05d41h
	jp put_edc
la361h:
	ld hl,0da00h
	ld bc,0000fh
	ld a,00dh
	call fill_with
	inc hl
	inc de
	ld bc,0000fh
	ld a,04eh
	jp fill_with
; A376h. Returns when E1DCh is set.
nz_dc:
sub_a376h:
	ld a,(0e1dch)
	or a
	ret nz
	call sub_a401h
	call sub_a45dh
	call sub_a467h
	ld a,(0d704h)
	cp 00eh
	ret nz
	ld a,(0ca07h)
	and 030h
	ret z
	ld hl,0ca84h
	call sub_a3d4h
	ret nc
	xor a
	ld (0ca7bh),a
	ld (0e1d8h),a
	ld hl,0d66ch
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,0d7d7h
	set 4,(hl)
	ld hl,0d7dfh
	res 7,(hl)
	ld hl,(0ca84h)
	ld bc,01010h
	ld a,(0ca42h)
	ld d,a
	xor a
	call hmmv
	ld a,00eh
	call sub_aff3h
	call sub_a471h
	ld hl,0dc00h
	ld a,0e0h
	ld bc,0000fh
	call fill_with
	jp sub_a286h
; A3D4h. Compares E1DBh with the byte at HL.
cmp_db:
sub_a3d4h:
	inc hl
	ld a,(0e1dbh)
	cp (hl)
	jr nz,la3efh
	dec hl
	ld a,(hl)
	sub 008h
	ld b,a
	ld a,(0e1dah)
	cp b
	jr c,la3efh
	ld a,b
	add a,020h
	ld b,a
	ld a,(0e1dah)
	cp b
	ret c
la3efh:
	and a
	ret
; A3F1h. Compares E1DBh with the next byte at HL.
cmp_db2:
sub_a3f1h:
	inc hl
	ld a,(0e1dbh)
	cp (hl)
	jr nz,la3efh
	dec hl
	ld a,(0e1dah)
	cp (hl)
	jr nz,la3efh
	scf
	ret
; A401h. Copies 20h bytes between CA7Eh and D6B4h.
cp_7e:
sub_a401h:
	ld hl,0ca7eh
	ld de,0d6b4h
	ld b,020h
la409h:
	ld a,(de)
	or a
	ret z
	ld a,b
	ld (0d8e5h),a
	ld (0d8e1h),hl
	push de
	call sub_a3f1h
	pop hl
	ret nc
	ld a,001h
	ld (0e1dch),a
	ld a,030h
	ld (0e1d9h),a
	push hl
	ld a,(0d8e5h)
	call 092d2h
	pop hl
	push hl
	ld a,(0d8e5h)
	call 092dbh
	pop hl
	ret nc
	xor a
	ld (hl),a
	ld hl,(0d8e1h)
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld bc,01010h
	ld a,(0ca42h)
	ld d,a
	xor a
	call hmmv
	ld a,(0d8e5h)
	call sub_aff3h
	call sub_a471h
	ld a,(0d8e5h)
	ld b,a
	ld a,(0d704h)
	cp b
	ret nz
	jp sub_a286h
; A45Dh. B is 21h. The copy is CA80h and D6B8h.
cp_80:
sub_a45dh:
	ld hl,0ca80h
	ld de,0d6b8h
	ld b,021h
	jr la409h
; A467h. B is 22h. The copy is CA82h and D6BCh.
cp_82:
sub_a467h:
	ld hl,0ca82h
	ld de,0d6bch
	ld b,022h
	jr la409h
; A471h. Calls B172h and jumps to B8C4h.
jp_c4:
sub_a471h:
	call sub_b172h
	jp lb8c4h
; A477h. Fills 10h bytes at E070h with 0.
fill_70:
	ld hl,0e070h
	ld bc,0000fh
	call fill_byte
	ld hl,la61bh
	ld de,0e070h
	ld a,(0ca4ah)
	cp 010h
	jr nz,la493h
	ld a,(0ca43h)
	cp 006h
	ret nz
la493h:
	ld a,(hl)
	inc a
	ret z
	ld a,(0ca4ah)
	cp (hl)
	inc hl
	jr nz,la4a6h
	ld a,(0ca4bh)
	cp (hl)
	inc hl
	jr z,la4aah
	jr la4a7h
la4a6h:
	inc hl
la4a7h:
	inc hl
	jr la493h
la4aah:
	ld a,001h
	ld (de),a
	inc de
	xor a
	ld (de),a
	inc de
	ld a,(hl)
	and 0f0h
	inc a
	ld (de),a
	inc de
	ld a,(hl)
	rlca
	rlca
	rlca
	rlca
	and 0f0h
	ld (de),a
	inc de
	ld a,010h
	ld (de),a
	ld de,0e078h
	inc hl
	jr la493h
; A4C9h. Checks the byte at E070h, then reads E078h.
rd_78:
	ld hl,0e070h
	call sub_a4d2h
	ld hl,0e078h
; A4D2h. Returns when the byte at HL is 0.
z_byte:
sub_a4d2h:
	ld a,(hl)
	and a
	ret z
	inc hl
	ld a,(hl)
	cp 002h
	ret c
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,0e0a0h
	ld bc,02020h
	ld a,(0ca42h)
	and a
	ld a,003h
	jr z,la4eeh
	ld a,007h
la4eeh:
	jp hmmm
; A4F1h. Compares the bytes at E070h and E078h.
cmp_70:
	ld hl,0e070h
	ld de,0e078h
	push hl
	push de
	call sub_a4feh
	pop hl
	pop de
; A4FEh. Returns when the byte at HL is 0.
z_pair:
sub_a4feh:
	ld a,(hl)
	and a
	ret z
	ld a,(de)
	and a
	jr z,la509h
	inc de
	ld a,(de)
	dec a
	ret z
la509h:
	inc hl
	ld a,(hl)
	inc hl
	cp 001h
	jr z,la535h
	jp nc,la5c2h
	ld bc,00020h
	push hl
	call sub_a5ech
	pop hl
	ret nc
	push hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld de,0c090h
	ld bc,02020h
	call hmmm_to_other
	pop hl
	call 06c2fh
la52eh:
	ld a,l
	and 0f8h
	inc a
	ld l,a
	inc (hl)
	ret
la535h:
	inc hl
	inc hl
	dec (hl)
	dec (hl)
	jr z,la5a7h
	push hl
	ld hl,0e0a0h
	ld de,02090h
	ld a,(0ca42h)
	and a
	ld a,007h
	jr z,la54ch
	ld a,003h
la54ch:
	call ymmm
	pop hl
	push hl
	ld b,(hl)
	ld a,0d0h
	sub (hl)
	ld h,a
	ld d,0e0h
	call sub_a5aeh
	pop hl
	ld b,(hl)
	push hl
	xor a
	sub (hl)
	ld d,a
	ld h,0d0h
	call sub_a5aeh
	call sub_a578h
	pop hl
	ret c
	dec hl
la56ch:
	ld d,(hl)
	dec hl
	ld e,(hl)
	ld hl,0e090h
	ld bc,0201fh
	jp hmmm_from_other
; A578h. active_id of 3 takes the short path.
id_03:
sub_a578h:
	ld a,(0cb21h)
	cp 003h
	jr z,la589h
	ld a,(0ca4ah)
	sub 003h
	jr z,la599h
	dec a
	jr z,la58bh
la589h:
	or a
	ret
la58bh:
	ld a,(0ca4bh)
	cp 005h
	jr nz,la589h
	ld a,(0cacch)
	or a
	ret z
la597h:
	scf
	ret
la599h:
	ld a,(0ca4bh)
	cp 010h
	jr nz,la589h
	ld a,(0cacah)
la5a3h:
	or a
	ret z
	jr la597h
la5a7h:
	jp la52eh
; A5AAh. Steps HL by 2.
hl_2:
	inc hl
	inc hl
	jr la56ch
; A5AEh. Returns when B is 0. E becomes 90h.
z_b90:
sub_a5aeh:
	ld a,b
	and a
	ret z
	ld e,090h
	ld l,e
	ld c,020h
	ld a,(0ca42h)
	and a
	ld a,050h
	jr z,la5bfh
	xor a
la5bfh:
	jp lmmm
la5c2h:
	ld bc,00418h
	call sub_a5ech
	ret nc
	ld a,d
	and a
	ret nz
	ld a,(0ca4ah)
	cp 013h
	jr z,la5e6h
	ld a,01ah
	ld (0cb00h),a
	xor a
	ld (0cb01h),a
	ld (0cb31h),a
	ld a,l
	and 0f8h
	ld l,a
	ld (hl),000h
	ret
la5e6h:
	ld a,020h
	ld (0d821h),a
	ret
; A5ECh. Calls the CB80h kind check.
push_09:
sub_a5ech:
	push hl
	call sub_a609h
	pop hl
	ld d,001h
	ret c
	ld a,(0cb05h)
	ld e,a
	ld a,(0cb03h)
	ld d,a
la5fch:
	ld a,d
	sub b
	sub (hl)
	cp c
	ld d,000h
	ret nc
	inc hl
	ld a,e
	sub b
	sub (hl)
	cp c
	ret
; A609h. Jumps away unless the byte at CB80h is 8.
knd_08:
sub_a609h:
	ld a,(0cb80h)
	cp 008h
	jp nz,la589h
	ld a,(0cb83h)
	ld d,a
	ld a,(0cb85h)
	ld e,a
	jr la5fch
la61bh:
	inc bc
	djnz la660h
	inc bc
	djnz la5a3h
	inc bc
	ld de,00468h
	dec b
	sub h
	inc b
	dec b
	sbc a,c
	dec b
	nop
	inc (hl)
	dec b
	ld bc,00542h
	inc bc
	sub c
	dec b
	dec b
	inc sp
	dec b
	rlca
	ld hl,00805h
	ld h,(hl)
	dec b
	ex af,af'
	ld l,b
	ex af,af'
	ld bc,00817h
	inc bc
	add hl,de
	ex af,af'
	inc b
	sub l
	ex af,af'
	ld b,098h
	ld c,004h
	ld d,a
	djnz la650h
la650h:
	ld d,h
	djnz la654h
	ld d,(hl)
la654h:
	ld de,07705h
	ld (de),a
	djnz $+56
	inc de
	dec b
	ld (hl),h
	rst 38h
	cp 017h
la660h:
	jr z,la67bh
	cp 02ah
	jr z,la681h
	cp 02dh
	jr z,la68ch
	cp 00ch
	jr z,la692h
	cp 02bh
	jr z,la69dh
	cp 016h
	ret nz
	ld hl,0d7e1h
	res 6,(hl)
	ret
la67bh:
	ld hl,0d7d6h
	set 6,(hl)
	ret
la681h:
	ld hl,0d7d8h
	set 4,(hl)
	ld hl,0d7d2h
	res 6,(hl)
	ret
la68ch:
	ld hl,0d7d9h
	set 5,(hl)
	ret
la692h:
	ld hl,0d7dah
	set 6,(hl)
la697h:
	ld hl,0d7dfh
	res 4,(hl)
	ret
la69dh:
	ld hl,0d7dah
	set 5,(hl)
	jr la697h
; A6A4h. Stores 1 at E1F8h.
set_f8:
	xor a
	ld hl,0e1f8h
	ld (hl),001h
	inc l
	ld (hl),a
	inc l
	ld (hl),004h
la6afh:
	inc l
	ld (hl),a
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	ld (hl),0e0h
	inc l
	ld (hl),0e0h
	ld hl,0e25ch
	ld (hl),e
	inc l
	ld (hl),d
	ret
; A6C2h. Calls the E1F8h check and jumps to A72Eh.
run_f8:
	call sub_a6c8h
	jp la72eh
; A6C8h. Returns when E1F8h is 0.
z_f8:
sub_a6c8h:
	ld a,(0e1f8h)
la6cbh:
	or a
	ret z
	ld hl,0e1fah
	dec (hl)
	ret nz
	ld (hl),004h
	ld hl,0e1f9h
	inc (hl)
	ld a,(hl)
	cp 002h
	jr z,la6f8h
	cp 004h
	ret c
	ld (hl),000h
	ld hl,0e1fbh
	inc (hl)
	ld a,(hl)
	cp 006h
	jr z,la6f3h
	ld hl,la71ah
	ld de,0e1fch
	jr la6feh
la6f3h:
	xor a
	ld (0e1f8h),a
	ret
la6f8h:
	ld hl,0a724h
	ld de,0e1feh
la6feh:
	ld a,(0e1fbh)
	cp 005h
	jr z,la714h
	call lookup_word
	ld a,(0e25ch)
	add a,l
	ld (de),a
	inc de
	ld a,(0e25dh)
	add a,h
	ld (de),a
	ret
la714h:
	ld a,0e0h
	ld (de),a
la717h:
	inc de
	ld (de),a
	ret
la71ah:
	nop
	nop
	ex af,af'
la71dh:
	djnz $+26
	ret p
	djnz la71ah
	ex af,af'
	djnz la71dh
	jr la717h
	ret p
	nop
	inc b
	dec d
	ex af,af'
	ex af,af'
	ret p
la72eh:
	ld de,0dc29h
	ld hl,0dc28h
	ld (hl),0e0h
	ld bc,00037h
	ldir
	ld a,(0e1f8h)
	or a
	ret z
	call sub_a747h
	call sub_a793h
	ret
; A747h. DE is DC28h.
de_28:
sub_a747h:
	ld de,0dc28h
	exx
	ld a,(0e1fch)
	ld e,a
	ld a,(0e1fdh)
	ld d,a
	exx
	ld a,(0e1f9h)
	call sub_a76eh
	ld de,0dc44h
	exx
	ld a,(0e1feh)
	ld e,a
	ld a,(0e1ffh)
	ld d,a
	exx
	ld a,(0e1f9h)
	add a,002h
	and 003h
; A76Eh. Looks up a word at A7B5h.
word_b5:
sub_a76eh:
	ld hl,la7b5h
	call lookup_word
	ld c,(hl)
	inc hl
la776h:
	ld a,(hl)
	cp 0ffh
	ret z
	ld b,a
	exx
	ld a,e
	exx
	add a,b
	ld (de),a
	inc de
	inc hl
	ld b,(hl)
	exx
	ld a,d
	exx
	add a,b
	ld (de),a
	inc hl
	inc de
	ld a,c
	ld (de),a
	add a,004h
	ld c,a
	inc de
	inc de
	jr la776h
; A793h. Looks up a word from the byte at E1F9h.
word_f9:
sub_a793h:
	ld a,(0e1f9h)
	ld hl,la7f1h
	call lookup_word
	ld b,h
	ld c,l
	ld de,0daa1h
la7a1h:
	ld hl,0daa0h
la7a4h:
	ld a,(bc)
	cp 0ffh
	ret z
	push bc
	ld bc,0000fh
	ld (hl),a
	ldir
	inc hl
	inc de
	pop bc
	inc bc
	jr la7a4h
la7b5h:
	cp l
	and a
	push bc
	and a
	push de
	and a
	push hl
	and a
	ld a,b
	ex af,af'
	ld sp,hl
	ex af,af'
	add hl,bc
	ex af,af'
	add hl,bc
	rst 38h
	add a,h
	nop
	nop
	nop
	djnz la7dbh
	nop
	djnz la7deh
	inc b
	ld b,010h
	ld (bc),a
	add hl,bc
	djnz $+1
	and b
	nop
	nop
	nop
	djnz la7ebh
la7dbh:
	nop
	djnz la7eeh
la7deh:
	djnz la7e0h
la7e0h:
	djnz la7f2h
	nop
	ex af,af'
	rst 38h
	cp h
	ld a,(bc)
	inc bc
	nop
	ex af,af'
	dec bc
la7ebh:
	djnz la7f6h
	inc b
la7eeh:
	inc b
	inc c
	rst 38h
la7f1h:
	ld sp,hl
la7f2h:
	and a
	ex af,af'
	xor b
	dec d
la7f6h:
	xor b
	jr nz,la7a1h
	ld a,(bc)
	ld a,(bc)
	rlca
	nop
	nop
	nop
	nop
	inc bc
	inc bc
	inc bc
	inc bc
	ld a,(bc)
	ld a,(bc)
	ld a,(bc)
	rst 38h
	ld a,(bc)
	ld a,(bc)
	ld a,(bc)
	ld a,(bc)
	rlca
	rlca
	rlca
	inc bc
	inc bc
	inc bc
	ld a,(bc)
	ld a,(bc)
	rst 38h
	inc bc
	inc bc
	inc bc
	inc bc
	ld a,(bc)
	ld a,(bc)
	ld a,(bc)
	ld a,(bc)
	ld a,(bc)
	rlca
	rst 38h
	inc bc
	inc bc
	inc bc
	ld a,(bc)
	ld a,(bc)
	nop
	nop
	ld a,(bc)
	ld a,(bc)
	ld a,(bc)
	ld a,(bc)
	rlca
	rlca
	rlca
	rst 38h
	call sub_a83bh
	call sub_a877h
	call sub_a8afh
	jp laa56h
; A83Bh. Clears bit 4 of D7D2h.
clr_bit4:
sub_a83bh:
	ld hl,0d7d2h
	ld a,(hl)
	and 0efh
	ld (hl),a
	ld hl,0d7d5h
	ld a,(hl)
	and 0fdh
	ld (hl),a
	inc hl
	ld a,(hl)
	and 0f7h
	ld (hl),a
	ld hl,0d7d8h
	ld a,(hl)
	and 07fh
	ld (hl),a
	ld hl,0d7dbh
	ld a,(hl)
	and 01ch
	ld (hl),a
	ld hl,0d7dch
	ld a,(hl)
	and 0dfh
	ld (hl),a
	ld hl,0d7e0h
	ld a,(hl)
	and 0eah
	ld (hl),a
	inc hl
	ld a,(hl)
	and 05dh
	ld (hl),a
	ld hl,0d7e3h
	ld a,(hl)
	and 0abh
	ld (hl),a
	ret
; A877h. Returns when the pager is 0. HL is D7DBh.
pg_low:
sub_a877h:
	ld hl,0d7dbh
	ld a,(0ca4ah)
	cp 001h
	ret c
	cp 006h
	jr z,la896h
	cp 007h
	jr c,la893h
	cp 008h
	jr z,la8a6h
	cp 00bh
	ret c
	cp 010h
	jr c,la8a3h
la893h:
	set 6,(hl)
	ret
la896h:
	ld a,(0ca76h)
	or a
	jr nz,la8a3h
	ld a,(0ca4bh)
	cp 016h
	jr c,la893h
la8a3h:
	set 5,(hl)
	ret
la8a6h:
	ld a,(0ca4bh)
	cp 00fh
	jr z,la8a3h
	jr la893h
; A8AFh. Pager 0 takes the long path.
pg_zero:
sub_a8afh:
	ld a,(0ca4ah)
	or a
	jr z,la8f1h
	cp 001h
	jr z,la905h
	cp 007h
	jp z,la986h
	cp 008h
	jp z,la9e8h
	cp 00ah
	jp z,la910h
	cp 00bh
	jp z,la949h
	cp 00dh
	jp z,la9dch
	cp 00eh
	jp z,la95fh
	cp 00fh
	jp z,la96fh
	cp 010h
	jp z,la9eeh
	cp 011h
	jp z,la9f4h
	cp 012h
	jp z,laa00h
	cp 013h
	jp z,laa28h
	ret
la8f1h:
	ld a,(0ca4bh)
	cp 00ah
	ret c
	cp 00dh
	ret nc
	ld hl,0d7d0h
	set 2,(hl)
	ld hl,0d7ddh
	res 3,(hl)
	ret
la905h:
	ld hl,0d7d0h
	res 0,(hl)
	ld hl,0d7e2h
	set 3,(hl)
	ret
la910h:
	call sub_a931h
	ld hl,0d7e0h
	ld a,(0ca4bh)
	cp 009h
	ret c
	cp 00bh
	ret z
	cp 00ch
	ret z
	cp 010h
	ret z
	cp 011h
	ret z
	cp 015h
	ret z
	cp 019h
	ret nc
	set 2,(hl)
	ret
; A931h. Screen 0Bh is the short path. HL is D7E3h.
scr_0b:
sub_a931h:
	ld hl,0d7e3h
	ld a,(0ca4bh)
	cp 00bh
	jr z,la946h
	cp 00ch
	jr z,la946h
	cp 010h
	jr z,la946h
	cp 011h
	ret nz
la946h:
	set 2,(hl)
	ret
la949h:
	ld hl,0d7d2h
	set 0,(hl)
	ld hl,0d7dch
	res 0,(hl)
	ld a,(0ca4bh)
	cp 005h
	ret nz
	ld hl,0d7d3h
	set 7,(hl)
	ret
la95fh:
	ld hl,0d7e0h
	ld a,(0ca4bh)
	cp 004h
	jr z,la96ch
	cp 005h
	ret nz
la96ch:
	set 0,(hl)
	ret
la96fh:
	ld a,(0ca4bh)
	or a
	jr z,la980h
	ld hl,0d7e3h
	set 6,(hl)
	ld hl,0d7d3h
	set 0,(hl)
	ret
la980h:
	ld hl,0d7d3h
	set 2,(hl)
	ret
la986h:
	ld hl,0d7e3h
	set 4,(hl)
	call sub_a9b5h
	call sub_a9c4h
	ld hl,0d7dbh
	ld a,(0ca4bh)
	cp 00bh
	jr z,la9adh
	cp 00dh
	jr z,la9adh
	cp 00eh
	jr z,la9a6h
	cp 00fh
	ret nz
la9a6h:
	ld hl,0d7d2h
	set 4,(hl)
	jr la9afh
la9adh:
	set 7,(hl)
la9afh:
	ld hl,0d7e0h
	set 4,(hl)
	ret
; A9B5h. Returns when the screen is below 10h.
scr_10:
sub_a9b5h:
	ld hl,0d7e1h
	ld a,(0ca4bh)
	cp 010h
	ret c
	cp 014h
	ret nc
	set 7,(hl)
	ret
; A9C4h. Screen below 2 and screen 5 take different paths.
scr_lo:
sub_a9c4h:
	ld a,(0ca4bh)
	cp 002h
	jr c,la9d6h
	cp 005h
	jr z,la9d6h
	cp 006h
	jr z,la9d6h
	cp 00ah
	ret nz
la9d6h:
	ld hl,0d7e1h
	set 5,(hl)
	ret
la9dch:
	ld a,(0ca4bh)
	cp 005h
	ret nz
	ld hl,0d7d6h
	set 3,(hl)
	ret
la9e8h:
	ld hl,0d7d4h
	set 0,(hl)
	ret
la9eeh:
	ld hl,0d8e0h
	res 1,(hl)
	ret
la9f4h:
	ld a,(0ca4bh)
	cp 005h
	ret nz
	ld hl,0d7dah
	set 1,(hl)
	ret
laa00h:
	call sub_aa14h
	ld hl,0d7dbh
	ld a,(0ca4bh)
	cp 00eh
	jr nz,laa11h
	dec hl
	set 2,(hl)
	ret
laa11h:
	set 1,(hl)
	ret
; AA14h. Screen 5 and screen 7 are special.
scr_57:
sub_aa14h:
	ld a,(0ca4bh)
	cp 005h
	jr z,laa22h
	cp 007h
	jr z,laa22h
	cp 009h
	ret nz
laa22h:
	ld hl,0d7d8h
	set 7,(hl)
	ret
laa28h:
	ld hl,0d7e0h
	set 2,(hl)
	call sub_aa42h
	call sub_aa4eh
	ld hl,0d7dbh
	set 0,(hl)
	inc hl
	ld a,(0ca4bh)
	cp 004h
	ret nc
	set 5,(hl)
	ret
; AA42h. Returns unless the screen is 5.
scr_05:
sub_aa42h:
	ld a,(0ca4bh)
	cp 005h
	ret nz
	ld hl,0d7d5h
	set 1,(hl)
	ret
; AA4Eh. Screen 4 joins the screen-5 path.
scr_04:
sub_aa4eh:
	ld a,(0ca4bh)
	cp 004h
	jr z,laa22h
	ret
laa56h:
	ld a,(0ca76h)
	cp 039h
	jr z,laa6ch
	cp 029h
	ret nz
	ld a,(0ca4bh)
	cp 002h
	ret c
	ld hl,0d7e1h
	set 1,(hl)
	ret
laa6ch:
	ld a,(0ca4bh)
	cp 001h
	ret nz
	ld hl,0d7d8h
	set 1,(hl)
	ret
; AA78h. Returns when D8A4h is 0.
z_a4:
	ld a,(0d8a4h)
	and a
	ret z
	ld hl,06bcch
	call 086d0h
	call sub_aaa9h
	ld a,(ix+001h)
	ld hl,laa8fh
	call dispatch_a
laa8fh:
	cp b
	xor d
	in a,(0aah)
	ex de,hl
	xor d
	call m,026aah
	xor e
	and l
	xor e
	call nc,018abh
	xor h
	cp 0abh
	adc a,b
	xor h
	jp pe,003ach
	xor l
	inc c
	xor l
; AAA9h. CA1Ch set reads D8A5h.
nz_1c:
sub_aaa9h:
	ld a,(0ca1ch)
	and a
	jr z,laab2h
	ld a,(0d8a5h)
laab2h:
	ld b,a
	ld c,017h
	jp WRTVDP
; AAB8h. Clears CB39h and stub_ptr.
clr_39:
	xor a
	ld (0cb39h),a
	ld hl,00000h
	ld (0ca19h),hl
	ld hl,0d7d5h
	set 2,(hl)
	ld hl,0d7e0h
	res 6,(hl)
	inc a
	ld (0cb3ch),a
	ld de,06060h
	call 07a33h
	call 06b75h
	jr lab22h
; AADBh. Calls 07A38h and returns when E270h is set.
nz_270:
	call 07a38h
	ld a,(0e270h)
	and a
	ret nz
	ld de,00d10h
	call 061ceh
	jr lab22h
; AAEBh. Calls 061FEh and returns when that is NZ.
z_1fe:
	call 061feh
	ret nz
	call 07a3eh
	xor a
	ld (0d8a4h),a
; AAF6h. Clears busy.
clr_busy:
sub_aaf6h:
	xor a
	ld (0cb3ch),a
	jr lab22h
; AAFCh. Returns unless the screen is 8.
scr_08:
	ld a,(0ca4bh)
	cp 008h
	ret nz
	ld a,001h
	ld (0cb3ch),a
	ld (0ca1ch),a
	xor a
	ld (0d8a5h),a
	ld (ix+00dh),a
	inc a
	ld (ix+011h),a
	ld (ix+00eh),080h
	ld (ix+003h),000h
	ld a,060h
	ld (ix+005h),a
lab22h:
	inc (ix+001h)
	ret
; AB26h. Counts byte 0Eh down and steps byte 3.
dn_e3:
	dec (ix+00eh)
	jr z,lab4dh
	inc (ix+003h)
	ld hl,0d8a5h
	dec (hl)
	ld a,(ix+00eh)
	ld b,a
	add a,040h
	ld l,a
	ld h,000h
	add a,040h
	ld e,a
	ld d,030h
	ld bc,06001h
	ld a,002h
	call hmmm
	ld bc,00501h
	jr lab58h
lab4dh:
	call 06b75h
	ld de,00ec0h
lab53h:
	call 061ceh
	jr lab22h
lab58h:
	dec (ix+011h)
	ret nz
	ld (ix+011h),b
	ld a,(ix+00dh)
	add a,c
	and 003h
	ld (ix+00dh),a
	push af
	rr a
	jr nc,lab7ch
	ld a,(ix+001h)
	cp 004h
	jr nz,lab79h
	call 06cbah
	jr lab7ch
lab79h:
	call 06cb6h
lab7ch:
	pop af
	ld hl,lab9dh
	call lookup_word
	ld d,l
	ld l,040h
	ld e,0c8h
	ld b,038h
lab8ah:
	push hl
	push de
	push bc
	ld a,002h
	ld bc,02801h
	call hmmm
	pop bc
	pop de
	pop hl
	inc l
	inc e
	djnz lab8ah
	ret
lab9dh:
	jr nc,$+98
	ld l,b
	adc a,b
	jr nc,lab53h
	ld l,b
	ret c
	call 061feh
	ret nz
	call 07a3eh
	ld a,(0d8a5h)
	add a,0d8h
	ld e,a
	xor a
	ld l,a
	ld h,a
	ld d,a
	ld bc,0c028h
	call hmmm
	ld (ix+00fh),0a0h
	ld a,001h
	ld (ix+011h),a
	ld (ix+016h),a
	ld (ix+016h),a
	call sub_aaf6h
	call 06b12h
	jp 08685h
; ABD4h. Calls the BC check and returns on carry.
c_e6:
	call sub_abe6h
	ret c
labd8h:
	ld (ix+00eh),031h
	xor a
	ld (ix+00fh),a
	ld (ix+018h),a
	jp lab22h
; ABE6h. BC is 0201h.
bc_201:
sub_abe6h:
	ld bc,00201h
	call lab58h
	inc (ix+003h)
	inc (ix+003h)
	ld hl,0d8a5h
	dec (hl)
	dec (hl)
	ld a,(ix+003h)
	cp (ix+00fh)
	ret
; ABFEh. Calls AC04h and returns when that is NC.
nc_04:
	call sub_ac04h
	ret nc
	jr labd8h
; AC04h. BC is 04FFh, then byte 3 steps down.
bc_4ff:
sub_ac04h:
	ld bc,004ffh
	call lab58h
	dec (ix+003h)
	ld hl,0d8a5h
	inc (hl)
	ld a,(ix+003h)
	cp (ix+00fh)
	ret
; AC18h. Counts byte 0Eh down. A zero count joins the other path.
dn_18:
	dec (ix+00eh)
	jr z,lac4bh
	ld a,(ix+00eh)
	and 007h
	ret nz
	ld a,(0cb03h)
	ld l,a
	ld a,(0cb05h)
	ld h,a
	sub 050h
	cp 020h
	jr nc,lac3ah
	ld a,(ix+003h)
	sub l
	add a,008h
	cp 028h
	ret c
lac3ah:
	ld a,(ix+00fh)
	inc (ix+00fh)
	add a,a
	add a,a
	add a,00ch
	add a,h
	sub 010h
	ld h,a
	jp 09b30h
lac4bh:
	ld (ix+011h),001h
	ld a,(ix+001h)
	cp 007h
	jr nz,lac6eh
	ld a,(ix+00dh)
	dec a
	and 003h
	ld (ix+00dh),a
	call 04256h
	and 01fh
	add a,060h
	ld (ix+00fh),a
	ld (ix+001h),008h
	ret
lac6eh:
	ld a,(ix+00dh)
	inc a
	and 003h
	ld (ix+00dh),a
	call 04256h
	and 01fh
	neg
	add a,0b4h
	ld (ix+00fh),a
	ld (ix+001h),006h
	ret
; AC88h. Counts byte 0Eh down. Otherwise A is the count plus 4.
dn_88:
	dec (ix+00eh)
	jr z,lac4bh
	ld a,(ix+00eh)
	add a,004h
	and 00fh
	ret nz
	inc (ix+018h)
	ld a,(ix+018h)
	cp 003h
	ret nc
	rra
	ld a,(ix+003h)
	jr nc,lacabh
	sub 058h
	ld e,a
	ld d,038h
	jr lacb0h
lacabh:
	sub 048h
	ld e,a
	ld d,080h
lacb0h:
	ld hl,0d4c0h
	ld bc,00200h
lacb6h:
	ld a,(hl)
	and a
	jr z,lacc4h
	ld a,010h
	call add_hl_a
	inc c
	inc c
	djnz lacb6h
	ret
lacc4h:
	push hl
	push de
	push bc
	ld bc,0000fh
	call fill_byte
	pop bc
	pop de
	pop hl
	ld (hl),001h
	inc l
	inc l
	inc l
	ld (hl),e
	inc l
	inc l
	ld (hl),d
	inc l
	inc l
	dec a
	ld a,003h
	jr z,lace1h
	inc a
lace1h:
	ld (hl),a
	ld a,007h
	add a,l
	ld l,a
	ld (hl),c
	jp 06a6fh
; ACEAh. Stores 1 at busy and 88h in byte 0Fh.
set_busy:
	ld a,001h
	ld (0cb3ch),a
	ld (ix+00fh),088h
	ld a,(ix+003h)
	cp 088h
	jr z,lad07h
	ld a,00ch
	jp c,lab22h
	ld (ix+001h),a
	ret
; AD03h. Calls the 0201h check and returns on carry.
c_201b:
	call sub_abe6h
	ret c
lad07h:
	ld (ix+001h),020h
	ret
; AD0Ch. Calls the 04FFh check and returns when that is NC.
nc_04b:
	call sub_ac04h
	ret nc
	jr lad07h
; AD12h. Calls the nibble step, then increments byte 0Fh.
c_nib:
	call sub_ad21h
	inc (ix+00fh)
	ld a,(ix+00fh)
	and 007h
	ret nz
	jp 06a48h
; AD21h. Masks byte 0Fh to 0Ch and doubles it.
nib_0c:
sub_ad21h:
	ld a,(ix+00fh)
	and 00ch
	add a,a
	ld hl,lad8eh
	call add_hl_a
	ld de,0dc28h
	ldi
	ldi
	inc de
	inc de
	dec hl
	dec hl
	ldi
	ldi
	inc de
	inc de
	ldi
	ldi
	inc de
	inc de
	dec hl
	dec hl
	ldi
	ldi
	inc de
	inc de
	ldi
	ldi
	inc de
	inc de
	dec hl
	dec hl
	ldi
	ldi
	inc de
	inc de
	ldi
	ldi
	inc de
	inc de
	dec hl
	dec hl
	ldi
	ldi
	ld a,(ix+00fh)
	and 003h
	ld hl,ladaeh
	call add_hl_a
	ld de,0dc2ah
	ld b,004h
lad76h:
	ld a,(hl)
	ld (de),a
	inc de
	inc de
	inc de
	inc de
	add a,004h
	ld (de),a
	inc de
	inc de
	inc de
	inc de
	djnz lad76h
	ld hl,0daa0h
	ld de,ladb2h
	jp unpack
lad8eh:
	ld a,b
	jr nc,ladf9h
	ld b,b
	ld l,b
	ld (hl),b
	ld c,b
	ld (hl),b
	ld a,b
	ld b,b
	ld e,b
	ld b,b
	ld a,b
	ld (hl),b
	ld h,b
	ld (hl),b
	ld (hl),b
	ld b,b
	ld d,b
	ld b,b
	ld a,b
	add a,b
	ld e,b
	ld (hl),b
	ld l,b
	jr c,$+74
	ld b,b
	ld l,b
	ld a,b
	ld d,b
	ld (hl),b
ladaeh:
	jr z,lade0h
	jr c,$+62
ladb2h:
	djnz $+9
	djnz $+76
	djnz $+9
	djnz lae04h
	djnz ladc3h
	djnz lae08h
	djnz ladc7h
	djnz lae0ch
	nop
ladc3h:
	ld a,(ix+00fh)
	rrca
ladc7h:
	rrca
	and 007h
	ld hl,lae8ch
	call lookup_word
	ex de,hl
	call lade0h
	ld a,(ix+00fh)
	inc (ix+00fh)
	and 007h
	jp z,06a44h
	ret
lade0h:
	push de
	ld hl,0dc28h
	ld bc,0001fh
	ld a,0e0h
	call fill_with
	pop de
	ld a,(ix+00fh)
	and 003h
	ld hl,lae28h
	call lookup_word
	ld b,(hl)
ladf9h:
	inc hl
	exx
	ld hl,0dc28h
	ld de,0daa0h
	exx
lae02h:
	ld a,(hl)
	add a,e
lae04h:
	exx
	ld (hl),a
	inc hl
	exx
lae08h:
	inc hl
	ld a,(hl)
	add a,d
	exx
lae0ch:
	ld (hl),a
	inc hl
	exx
	inc hl
	ld a,(hl)
	exx
	ld (hl),a
	inc hl
	inc hl
	exx
lae16h:
	inc hl
	ld a,(hl)
	exx
	push hl
	ex de,hl
	ld bc,0000fh
	call fill_with
	pop hl
	inc de
	exx
	inc hl
	djnz lae02h
	ret
lae28h:
	jr nc,$-80
	dec a
	xor (hl)
	ld e,d
	xor (hl)
	ld (hl),a
	xor (hl)
	inc bc
	ex af,af'
	add hl,bc
	add a,b
	rlca
	ex af,af'
	add hl,bc
	ld a,h
	ld a,(bc)
	ex af,af'
	nop
	ld a,b
	ld a,(bc)
	rlca
	add hl,bc
	djnz $-98
	rlca
	djnz lae46h
	sbc a,b
	rlca
lae46h:
	inc bc
lae47h:
	ld b,094h
	rlca
	djnz lae5ch
	sub b
	ld a,(bc)
	djnz lae50h
lae50h:
	adc a,h
	ld a,(bc)
	nop
	djnz $-118
	ld a,(bc)
	nop
	nop
	add a,h
	ld a,(bc)
	rlca
	nop
lae5ch:
	ex af,af'
	cp b
	ld a,(bc)
	djnz $+18
	or h
	ld a,(bc)
	djnz lae65h
lae65h:
	or b
	ld a,(bc)
	djnz lae79h
	xor h
	inc bc
	djnz lae6dh
lae6dh:
	xor b
	inc bc
	nop
	djnz lae16h
	inc bc
	nop
	nop
	and b
	inc bc
	dec b
	add hl,bc
lae79h:
	inc b
	call z,0040ah
	inc c
	ret z
	ld a,(bc)
	dec bc
	djnz lae47h
	inc bc
	nop
	ex af,af'
	ret nz
	inc bc
	ld a,(bc)
	inc bc
	cp h
	inc bc
lae8ch:
	jr z,laef6h
	nop
	jr z,lae91h
lae91h:
	ld e,b
	jr nz,$+66
	ld c,b
	ld d,b
	jr laec8h
; AE98h. Sets HL to 3080h and sums byte 0Eh.
hl_3080:
	jr nz,$+90
	jr nc,laedch
	ld hl,03080h
	ld c,(ix+00eh)
	srl c
	ld b,00bh
	xor a
laea7h:
	add a,c
	cp 060h
	jr c,laeaeh
	sub 060h
laeaeh:
	djnz laea7h
	ld c,h
	add a,h
	ld h,a
	ld a,c
	add a,060h
	ld c,a
	ld b,044h
laeb9h:
	push hl
	push bc
	ld a,(0ca42h)
	ld d,a
	xor a
	ld bc,00202h
	call hmmv
	pop bc
	pop hl
laec8h:
	inc l
	inc l
	ld a,h
	add a,01bh
	cp c
	jr c,laed2h
	sub 060h
laed2h:
	ld h,a
	djnz laeb9h
	ret
; AED6h. Calls 0642Ch, then the CB4Bh check.
c_642:
	call 0642ch
	call sub_bbddh
laedch:
	ld a,(0d701h)
	dec a
	jp z,lb185h
	ld hl,0cb52h
	ld (hl),000h
	ld hl,0cb5ch
	ld (hl),000h
	call vdp_wait
	call screen_off
	call sub_af27h
laef6h:
	call 045beh
	ld bc,00f07h
	call WRTVDP
	call 0846fh
	call clear_sprites
	call clear_sat
	call sub_afb2h
	call sub_af88h
	ld c,007h
	call sub_b880h
	ld (0d704h),a
	call sub_b3f9h
	call sub_b8c7h
	ld hl,0cabdh
	ld (hl),001h
	call vdp_wait
	jp screen_on
; AF27h. Fills 40h bytes at DF80h with 0.
clr_df:
sub_af27h:
	ld hl,0df80h
	ld bc,0003fh
	jp fill_byte
; AF30h. Calls 0642Ch, then the CB4Bh check.
c_642b:
	call 0642ch
	call sub_bbddh
	ld a,(0d701h)
	dec a
	jp z,lb1dfh
	ld hl,0cb52h
	ld (hl),000h
	call vdp_wait
	call screen_off
	call sub_af27h
	call 045beh
	ld bc,00f07h
	call WRTVDP
	call 0846fh
	call clear_sprites
	call clear_sat
	call sub_afcdh
	call sub_afa0h
	ld c,007h
	call sub_b880h
	ld (0d704h),a
	call sub_b401h
	call sub_b926h
	call sub_b17dh
	call 08ed8h
	ld hl,(0ca50h)
	ld (0ca70h),hl
	ld hl,0cabdh
	ld (hl),001h
	call vdp_wait
	jp screen_on
; AF88h. Calls B161h, B002h, and B36Fh.
trio_02:
sub_af88h:
	call sub_b161h
	call sub_b002h
	call sub_b36fh
	call sub_b00eh
	call sub_b13ah
	call sub_b145h
	call sub_b38fh
	jp lb150h
; AFA0h. Calls B161h, B008h, and B374h.
trio_08:
sub_afa0h:
	call sub_b161h
	call sub_b008h
	call sub_b374h
	call sub_b042h
	call sub_b13ah
	jp lb3c1h
; AFB2h. Copies 0Bh bytes from AFC2h to D700h.
cp_0b:
sub_afb2h:
	ld de,0d700h
	ld hl,lafc2h
	ld bc,0000bh
	ldir
	ld hl,0d70bh
	jr lafdbh
lafc2h:
	nop
	ld bc,00000h
	nop
	nop
	nop
	nop
	nop
	nop
	nop
; AFCDh. Copies 8 bytes from AFEBh to D700h.
cp_08b:
sub_afcdh:
	ld de,0d700h
	ld hl,lafebh
	ld bc,00008h
	ldir
	ld hl,0d70dh
lafdbh:
	ld de,0d702h
	ldi
	ldi
	ld hl,0d710h
	ld bc,0003fh
	jp fill_byte
lafebh:
	ld bc,00001h
	nop
	nop
	nop
	nop
	nop
; AFF3h. Walks 23h bytes at D710h.
scan_23:
sub_aff3h:
	ld hl,0d710h
	ld b,023h
laff8h:
	cp (hl)
	jr z,lafffh
	inc hl
	djnz laff8h
	ret
lafffh:
	ld (hl),000h
	ret
; B002h. HL is 8044h and it jumps to 064B7h.
hl_44:
sub_b002h:
	ld hl,08044h
	jp 064b7h
; B008h. HL is 804Ah and it jumps to 064B7h.
hl_4a:
sub_b008h:
	ld hl,0804ah
	jp 064b7h
; B00Eh. IX is D600h. B is 0Dh. A starts at 1.
ix_600:
sub_b00eh:
	ld ix,0d600h
	ld b,00dh
	ld a,001h
	ld (0d708h),a
lb019h:
	push bc
	ld a,(ix+000h)
	or a
	call nz,sub_b02eh
	ld de,00004h
	add ix,de
	ld hl,0d708h
	inc (hl)
	pop bc
	djnz lb019h
	ret
; B02Eh. DE is 1818h and HL is 3807h.
de_1818:
sub_b02eh:
	ld de,01818h
	ld hl,03807h
	call sub_b0a7h
	call sub_b0beh
	call sub_b099h
	ld hl,0d705h
	inc (hl)
	ret
; B042h. IX is D638h. B is 22h. A starts at 1.
ix_638:
sub_b042h:
	ld ix,0d638h
	ld b,022h
	ld a,001h
	ld (0d708h),a
lb04dh:
	push bc
	ld a,(ix+000h)
	or a
	call nz,sub_b062h
	ld de,00004h
	add ix,de
	ld hl,0d708h
	inc (hl)
	pop bc
	djnz lb04dh
	ret
; B062h. DE is 1818h and HL is 2007h.
de_2007:
sub_b062h:
	ld de,01818h
	ld hl,02007h
	call sub_b0a7h
	push de
	call sub_b0dch
	call sub_b099h
	ld hl,0d705h
	inc (hl)
	pop de
	ld hl,0ca84h
	ld a,(0d708h)
	cp 00eh
	jr z,lb095h
	ld hl,0ca7eh
	cp 020h
	jr z,lb095h
	ld hl,0ca80h
	cp 021h
	jr z,lb095h
	ld hl,0ca82h
	cp 022h
	ret nz
lb095h:
	ld (hl),e
	inc hl
	ld (hl),d
lb098h:
	ret
; B099h. Indexes D710h by the byte at D705h.
idx_05:
sub_b099h:
	ld a,(0d705h)
	ld hl,0d710h
	call add_hl_a
	ld a,(0d708h)
	ld (hl),a
	ret
; B0A7h. Subtracts L from the byte at D705h.
sub_05:
sub_b0a7h:
	ld a,(0d705h)
lb0aah:
	sub l
	jr c,lb0b4h
	ld c,a
	ld a,d
	add a,h
	ld d,a
	ld a,c
	jr lb0aah
lb0b4h:
	add a,l
	rla
	rla
	rla
	rla
	and 0f0h
	add a,e
	ld e,a
	ret
; B0BEh. Calls 08813h.
c_813:
sub_b0beh:
	call 08813h
	push hl
	ld a,(0d708h)
	dec a
	ld bc,01010h
	cp 002h
	jr nc,lb0cfh
	ld b,020h
lb0cfh:
	ld a,b
	cp 010h
	jr nz,lb0d8h
	ld a,d
	add a,008h
	ld d,a
lb0d8h:
	pop hl
	jp hmmm_page3
; B0DCh. Compares the byte at D708h with 0Eh.
cp_0e:
sub_b0dch:
	ld a,(0d708h)
	cp 00eh
	jr z,lb0f4h
	cp 00fh
	jr z,lb10bh
	cp 010h
	jr z,lb125h
	call 0881bh
lb0eeh:
	ld bc,01010h
	jp hmmm_page3
lb0f4h:
	call sub_b0f9h
	jr lb0eeh
; B0F9h. HL is B090h. CA7Bh of 0 takes the other path.
z_7b2:
sub_b0f9h:
	ld hl,0b090h
	ld a,(0ca7bh)
	or a
	ret z
	dec a
	ret z
	dec a
	ld h,0c0h
	ret z
	dec a
	ld h,0d0h
	ret
lb10bh:
	call sub_b110h
	jr lb0eeh
; B110h. Looks up a word from CA90h.
word_90:
sub_b110h:
	ld a,(0ca90h)
	ld hl,lb119h
	jp lookup_word
lb119h:
	sub b
	or b
	sub b
	or b
	sub b
	ret nz
	sub b
	ret nc
	and b
	or b
	and b
	ret nz
lb125h:
	ld a,(0ca89h)
	ld hl,lb130h
	call lookup_word
	jr lb0eeh
lb130h:
	and b
	djnz $-110
	ret p
	sub b
	ret po
	sub b
	ret p
	and b
	nop
; B13Ah. Calls B16Ah. HL is 068Eh.
c_16a:
sub_b13ah:
	call sub_b16ah
	ld hl,0068eh
	ld de,lb42ch
	jr lb14bh
; B145h. HL is 886Ah. DE is 3020h. C is 7.
hl_886a:
sub_b145h:
	ld hl,0886ah
	ld de,03020h
lb14bh:
	ld c,007h
	jp lb8beh
lb150h:
	ld a,(0d634h)
	or a
	ret z
	ld hl,0e080h
	ld de,09872h
	ld bc,01010h
	jp hmmm_page3
; B161h. HL is 0. BC is C0C2h. Jumps to 046FAh.
box_c2:
sub_b161h:
	ld hl,00000h
	ld bc,0c0c2h
	jp 046fah
; B16Ah. HL is 068Eh.
hl_68e:
sub_b16ah:
	ld hl,0068eh
	ld bc,lb42ch
	jr lb178h
; B172h. HL is 0890h. A is 99h.
hl_890:
sub_b172h:
	ld hl,00890h
	ld bc,0b028h
lb178h:
	ld a,099h
	jp 046f2h
; B17Dh. Returns when E1D8h is 0.
z_e1:
sub_b17dh:
	ld a,(0e1d8h)
	and a
	ret z
	jp 085feh
lb185h:
	call 08ecdh
	call sub_ba51h
	call sub_b191h
	jp 08ed2h
; B191h. Masks CA09h to 1Fh.
m_09a:
sub_b191h:
	ld a,(0ca09h)
	and 01fh
	jp nz,lb44dh
	ld de,00106h
	call sub_b2f4h
	ld a,(0d707h)
	or a
	jr z,lb1c2h
	call sub_b172h
	call sub_b33bh
	call sub_b359h
	call sub_b36fh
	call sub_b38fh
	ld c,007h
	call sub_b880h
	ld (0d704h),a
	call sub_b3f9h
	jp sub_b8c7h
lb1c2h:
	call sub_bb2bh
	ld a,(0d704h)
	cp 007h
	ret nz
	ld a,(0ca07h)
	and 010h
	ret z
	ld a,(0d70ah)
	xor 001h
	ld (0d70ah),a
	call sub_b8f8h
	jp stub_11
lb1dfh:
	call 08ecdh
	ld a,(0d704h)
	cp 00dh
	jr z,lb1f2h
	ld a,(0d443h)
	or a
	jr z,lb1f2h
	call 08ee5h
lb1f2h:
	call sub_bab3h
	call sub_b204h
	ld a,(0d706h)
	or a
	jr nz,lb201h
	call sub_a28fh
lb201h:
	jp 08ed2h
; B204h. Masks CA09h to 1Fh and jumps to B57Bh when that is NZ.
m_09b:
sub_b204h:
	ld a,(0ca09h)
	and 01fh
	jp nz,lb57bh
	ld de,00406h
	call sub_b2f4h
	ld a,(0d707h)
	or a
	jr z,lb235h
	call sub_b172h
	call sub_b340h
	call sub_b359h
	call sub_b374h
	call lb3c1h
	ld c,007h
	call sub_b880h
	ld (0d704h),a
	call sub_b401h
	jp sub_b926h
lb235h:
	call sub_bb50h
	ld a,(0ca07h)
	and 010h
	ret z
	ld a,(0d704h)
	cp 00ch
	jp z,lb2cbh
	ld hl,0d6b4h
	ld a,(0d704h)
	cp 020h
	jr z,lb25dh
	ld hl,0d6b8h
	cp 021h
	jr z,lb25dh
	ld hl,0d6bch
	cp 022h
	ret nz
lb25dh:
	ld a,(0cab6h)
	or a
	jr nz,lb28eh
	push hl
	ld hl,0ca52h
	ld a,(hl)
	inc hl
	ld l,(hl)
	cp l
	pop hl
	jr z,lb28eh
	ld a,(hl)
	or a
	ret z
	push hl
	ld a,(0d704h)
	call 092d2h
	ld a,(0d704h)
	call 092dbh
	pop hl
	call c,sub_b296h
	ld a,(0ca52h)
	ld (0ca53h),a
	call bar_0a
	jp 06c53h
lb28eh:
	ld a,(0cb4bh)
	or a
	ret nz
lb293h:
	jp 06c77h
; B296h. Stores 0 at HL. DE is 0E1Ch. BC is 2010h.
st_zero:
sub_b296h:
	ld (hl),000h
	ld de,00e1ch
	ld bc,02010h
	call lb42ch
	ld a,e
	sub 004h
	ld l,a
	ld a,d
	add a,00ah
	ld h,a
	ld bc,01010h
	call 046fah
	ld a,(0d8a4h)
	or a
	jr nz,lb2bbh
	ld hl,0d8a4h
	call sub_b3e5h
lb2bbh:
	ld a,(0d704h)
	call sub_aff3h
	xor a
	ld (0d704h),a
	call sub_b172h
	jp lb8c4h
lb2cbh:
	ld a,(0cb39h)
	or a
	jr z,lb293h
	ld a,(0d704h)
	call 092d2h
	ld a,(0d704h)
	call 092dbh
	ld hl,0d664h
	call c,sub_b296h
	xor a
	ld (0cb39h),a
	ld hl,0d7d5h
	set 2,(hl)
	ld hl,0d7e0h
	res 6,(hl)
	jp 06a83h
; B2F4h. Clears D707h, then reads input_edge.
clr_707:
sub_b2f4h:
	xor a
	ld (0d707h),a
	ld a,(0ca07h)
	and 00fh
	ret z
	rra
	jr c,lb314h
	rra
	jr c,lb321h
	rra
	jr c,lb32eh
	ld a,(0d703h)
	cp d
	ret nc
	ld a,004h
	ld (0d707h),a
	jp stub_11
lb314h:
	ld a,(0d702h)
	or a
	ret z
	ld a,001h
	ld (0d707h),a
	jp stub_11
lb321h:
	ld a,(0d702h)
	cp e
	ret nc
	ld a,002h
	ld (0d707h),a
	jp stub_11
lb32eh:
	ld a,(0d703h)
	or a
	ret z
	ld a,003h
	ld (0d707h),a
	jp stub_11
; B33Bh. BC is 3810h.
bc_3810:
sub_b33bh:
	ld bc,03810h
	jr lb343h
; B340h. BC is 2010h. DE is 0E1Ch.
bc_2010:
sub_b340h:
	ld bc,02010h
lb343h:
	ld de,00e1ch
	call lb42ch
	ld hl,00000h
	ld a,(0ca42h)
	ld b,a
	rlca
	rlca
	or b
	ld bc,00808h
	jp hmmm
; B359h. Steps the byte at D707h down. HL is D702h.
dec_707:
sub_b359h:
	ld hl,0d702h
	ld a,(0d707h)
	dec a
	jr z,lb36dh
	dec a
	jr z,lb36bh
	ld hl,0d703h
	dec a
	jr z,lb36dh
lb36bh:
	inc (hl)
	ret
lb36dh:
	dec (hl)
	ret
; B36Fh. BC is 3810h.
bc_3810b:
sub_b36fh:
	ld bc,03810h
	jr lb377h
; B374h. BC is 2010h. DE is 0E1Ch.
bc_2010b:
sub_b374h:
	ld bc,02010h
lb377h:
	ld de,00e1ch
	call lb42ch
lb37dh:
	ld a,(0ca42h)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	ld bc,00808h
	ld hl,05038h
	jp lmmm
; B38Fh. Returns when D8A4h is set.
nz_a4b:
sub_b38fh:
	ld a,(0d8a4h)
	or a
	ret nz
	ld hl,0d874h
	call sub_b3e5h
	ld de,00e1ch
	ld bc,03810h
	call lb42ch
	ld a,d
	add a,00ah
	ld h,a
	ld a,e
	sub 004h
	ld l,a
	ld de,0d074h
	ld bc,02010h
lb3b1h:
	push bc
	ld a,(0ca42h)
	rrca
	rrca
	ld b,a
	rrca
	rrca
	or b
	or 008h
	pop bc
	jp lmmm
lb3c1h:
	ld a,(0d8a4h)
	or a
	ret nz
	ld hl,0d8a4h
	call sub_b3e5h
	ld de,00e1ch
	ld bc,02010h
	call lb42ch
	ld a,d
	add a,00ah
	ld h,a
	ld a,e
	sub 004h
	ld l,a
	ld de,0d8a4h
	ld bc,01010h
	jr lb3b1h
; B3E5h. Saves HL. BC is 1810h.
sav_hl:
sub_b3e5h:
	push hl
	ld bc,01810h
	call sub_b3f4h
	pop hl
	ld a,h
	sub 008h
	ld h,a
	ld bc,00810h
; B3F4h. A is 99h and it jumps to 046F2h.
a_99:
sub_b3f4h:
	ld a,099h
	jp 046f2h
; B3F9h. Copies D600h toward E088h.
to_088:
sub_b3f9h:
	ld hl,0d600h
	ld de,0e088h
	jr lb414h
; B401h. DE is E0B8h. Compares D704h with 20h.
to_0b8:
sub_b401h:
	ld de,0e0b8h
	ld a,(0d704h)
	cp 020h
	jp c,lb9b4h
	cp 023h
	jp nc,lb9b4h
	ld hl,0d638h
lb414h:
	ld a,(0d704h)
; B417h. Decrements A and shifts it left twice.
shl2:
sub_b417h:
	dec a
	add a,a
	add a,a
	call add_hl_a
	inc hl
	inc hl
	push de
	call sub_b960h
	pop de
	ld h,d
	ld l,e
	ld bc,02008h
	jp hmmm_to_other
lb42ch:
	ld a,(0d702h)
	ld l,a
	ld a,(0d703h)
	ld h,a
	call sub_b439h
	jr lb443h
; B439h. Returns when H is 0.
z_horg:
sub_b439h:
	ld a,h
	or a
	ret z
	ld a,d
lb43dh:
	add a,b
	dec h
	jr nz,lb43dh
	ld d,a
	ret
lb443h:
	ld a,l
	or a
	ret z
	ld a,e
lb447h:
	add a,c
	dec l
	jr nz,lb447h
	ld e,a
	ret
lb44dh:
	ld c,007h
	call sub_b880h
	ld (0d704h),a
	call sub_b4b1h
	jp c,06c77h
	call sub_b501h
	jp c,06c77h
	call sub_b558h
	jp c,06c77h
	ld de,0d70bh
	ld hl,0d702h
	ldi
	ldi
	ld de,0cb20h
	call sub_b87bh
	call 0992ah
	call sub_b5c8h
	ld a,(0d70ah)
	ld (0cb24h),a
	call sub_b48ch
	ld a,(0cb20h)
	jp lb897h
; B48Ch. Dispatches held_id.
go_held:
sub_b48ch:
	ld a,(0cb20h)
	call dispatch_a
	or b
	or h
	or b
	or h
	or b
	or h
	rst 0
	add a,l
	or b
	or h
	defb 0ddh,085h ;add a,ixl
	push hl
	add a,l
	out (085h),a
	ret c
	add a,l
	or b
	or h
	rst 0
	add a,l
	or 085h
	dec d
	add a,(hl)
	or b
	or h
	or b
	or h
	ret
; B4B1h. CB4Bh set takes the other path.
nz_4b:
sub_b4b1h:
	ld a,(0cb4bh)
	or a
	jr nz,lb517h
	ld a,(0cb00h)
	cp 00bh
	jr z,lb520h
	ld a,(0ca9bh)
	or a
	jr nz,lb530h
	ld a,(0d8a4h)
	or a
	jp nz,lb54fh
	ld a,(0d8c0h)
	or a
	jr nz,lb520h
	ld a,(0ca65h)
	or a
	jr nz,lb527h
	ld a,(0cb3fh)
	and a
	jr nz,lb53ch
	ld a,(0cb37h)
	and a
	jr nz,lb53ch
	ld a,(0ca76h)
	cp 039h
	jr z,lb50eh
	ld a,(0ca4ah)
	cp 013h
	jr nz,lb4ffh
	ld a,(0ca4bh)
	cp 005h
	jr nz,lb4ffh
	ld a,(0d821h)
	cp 00dh
	jr z,lb517h
lb4ffh:
	and a
	ret
; B501h. active_id of 0Ah takes the other path.
id_0a:
sub_b501h:
	ld a,(0cb21h)
	cp 00ah
	jr z,lb50eh
	cp 00bh
	jr z,lb50eh
	and a
	ret
lb50eh:
	ld a,(0d704h)
	cp 005h
	jr nz,lb4ffh
	scf
	ret
lb517h:
	ld a,(0d704h)
	cp 009h
	jr nz,lb4ffh
	scf
	ret
lb520h:
	ld a,(0d704h)
	cp 00ah
	jr z,lb54dh
lb527h:
	ld a,(0d704h)
	cp 005h
	jr z,lb54dh
	and a
	ret
lb530h:
	ld a,(0d704h)
	cp 007h
	jr c,lb54bh
	cp 00ah
	jr nc,lb54bh
	ret
lb53ch:
	ld a,(0d704h)
	cp 003h
	jr z,lb54dh
	cp 005h
	jr z,lb54dh
	cp 007h
	jr nc,lb54dh
lb54bh:
	and a
	ret
lb54dh:
	scf
	ret
lb54fh:
	ld a,(0d704h)
	cp 004h
	jr c,lb54bh
	scf
	ret
; B558h. CB31h set takes the other path.
nz_31:
sub_b558h:
	ld a,(0cb31h)
	or a
	jr nz,lb572h
	ld a,(0cb00h)
	cp 002h
	jr z,lb572h
	cp 00bh
	jr z,lb572h
	ld a,(0cb01h)
	cp 004h
	jr z,lb572h
lb570h:
	and a
	ret
lb572h:
	ld a,(0d704h)
	cp 005h
	jr nz,lb570h
	scf
	ret
lb57bh:
	ld c,007h
	call sub_b880h
	ld (0d704h),a
	call sub_b5d1h
	jp c,06c77h
	call sub_b649h
	jp c,06c77h
	call sub_b737h
	jp c,06c77h
	call sub_b75bh
	jp c,06c77h
	call sub_b773h
	jp c,06c77h
	ld de,0d70dh
	ld hl,0d702h
	ldi
	ldi
	ld de,0cb21h
	call sub_b87bh
	call sub_b5c8h
	call sub_b872h
	call sub_b78dh
	ld a,(0cb20h)
	cp 00ch
	call nz,085aah
	ld a,(0cb21h)
	jp lb897h
; B5C8h. Returns when handler_index is 0Bh.
h_0b:
sub_b5c8h:
	ld a,(0cb00h)
	cp 00bh
	ret z
	jp 098bfh
; B5D1h. D704h of 9 jumps to B6AFh.
cp_9d:
sub_b5d1h:
	ld a,(0d704h)
	cp 009h
	jp z,lb6afh
	cp 00dh
	jp z,lb6bfh
	ld a,(0ca76h)
	cp 039h
	jr nz,lb5efh
	ld a,(0ca4bh)
	or a
	jp z,lb6a4h
	jp lb68dh
lb5efh:
	ld a,(0cb4bh)
	or a
	jp nz,lb682h
	ld a,(0cb00h)
	cp 00bh
	jr z,lb668h
	ld a,(0ca64h)
	or a
	jr nz,lb661h
	ld a,(0d8c0h)
	or a
	jp nz,lb6a4h
	ld a,(0ca65h)
	or a
	jp nz,lb6a4h
	ld a,(0ca9bh)
	or a
	jr nz,lb675h
	ld a,(0cb3fh)
	and a
	jr nz,lb66fh
	ld a,(0cb37h)
	and a
	jr nz,lb66fh
	ld a,(0ca4ah)
	cp 012h
	jr z,lb69eh
	cp 007h
	jr nz,lb635h
	ld a,(0d7d1h)
	bit 4,a
	jr z,lb6a4h
lb635h:
	cp 013h
	jr nz,lb647h
	ld a,(0ca4bh)
	cp 005h
	jr nz,lb647h
	ld a,(0d821h)
	cp 00dh
	jr z,lb675h
lb647h:
	and a
	ret
; B649h. held_id other than 5 takes the other path.
held_05:
sub_b649h:
	ld a,(0cb20h)
	cp 005h
	jr nz,lb647h
	ld a,(0d704h)
	cp 002h
	jr z,lb6adh
	cp 00ah
	jr z,lb6adh
	cp 00bh
	jr z,lb6adh
	and a
	ret
lb661h:
	ld a,(0d704h)
	cp 00dh
	jr z,lb6adh
lb668h:
	ld a,(0d704h)
	cp 002h
	jr z,lb6adh
lb66fh:
	ld a,(0d704h)
	dec a
	jr z,lb6adh
lb675h:
	ld a,(0d704h)
	cp 00ah
	jr z,lb6adh
	cp 00bh
	jr z,lb6adh
	and a
	ret
lb682h:
	ld a,(0d704h)
	cp 001h
	jr z,lb6adh
	cp 00ch
	jr z,lb6adh
lb68dh:
	ld a,(0d704h)
	cp 002h
	jr z,lb6adh
	cp 00ah
	jr z,lb6adh
	cp 00bh
	jr z,lb6adh
	and a
	ret
lb69eh:
	ld a,(0d704h)
	dec a
	jr z,lb6adh
lb6a4h:
	ld a,(0d704h)
	cp 002h
	jr z,lb6adh
	and a
	ret
lb6adh:
	scf
	ret
lb6afh:
	ld a,(0ca4ah)
	cp 00dh
	jr nz,lb6adh
	ld a,(0ca4bh)
	cp 005h
	jr nz,lb6adh
lb6bdh:
	and a
	ret
lb6bfh:
	ld a,(0ca64h)
	or a
	jr nz,lb6adh
	call sub_b6dfh
	ret c
	ld a,(0caf5h)
	cp 00ah
	jr nc,lb6adh
	inc a
	ld (0caf5h),a
	xor a
	ld (0caf2h),a
	ld a,001h
	ld (0caf1h),a
	and a
	ret
; B6DFh. CAF1h set takes the other path.
nz_f1:
sub_b6dfh:
	ld a,(0caf1h)
	or a
	jr nz,lb6adh
	ld a,(0d8a0h)
	or a
	jr nz,lb6adh
	ld a,(0ca76h)
	cp 029h
	jr z,lb6adh
	cp 002h
	jr z,lb6adh
	ld a,(0ca4ah)
	cp 012h
	jr z,lb6adh
	cp 013h
	jr z,lb6adh
	cp 00eh
	jr z,lb6adh
	cp 003h
	jr z,lb713h
	cp 007h
	jr z,lb71ch
	cp 00ah
	jr z,lb726h
	and a
	ret
lb713h:
	ld a,(0ca4bh)
	cp 006h
	jr z,lb6adh
	and a
	ret
lb71ch:
	ld a,(0ca4bh)
	cp 010h
	jr c,lb6bdh
	cp 014h
	ret
lb726h:
	ld a,(0ca4bh)
	cp 00bh
	jr c,lb6bdh
	cp 00dh
	ret c
	cp 010h
	jr c,lb6bdh
	cp 012h
	ret
; B737h. Calls B6A4h and returns when that is NC.
nc_6a4:
sub_b737h:
	call lb6a4h
	ret nc
	call page_8000_04
	call 096bah
	call after_123_a000_0a
	ret c
	ld b,004h
	ld a,(0ca4ah)
	cp 00eh
	jr z,lb756h
	ld b,001h
	cp 00fh
	jr z,lb756h
	and a
	ret
lb756h:
	ld a,(0ca4bh)
	cp b
	ret
; B75Bh. D704h other than 2 takes the other path.
cp_02d:
sub_b75bh:
	ld a,(0d704h)
	cp 002h
	jr nz,lb771h
	ld a,(0ca76h)
	cp 018h
	jr nz,lb771h
	ld a,(0ca4bh)
	or a
	jr z,lb771h
lb76fh:
	scf
	ret
lb771h:
	and a
	ret
; B773h. Bit 4 of D7D5h clear takes the other path.
bit4:
sub_b773h:
	ld a,(0d7d5h)
	bit 4,a
	jr z,lb771h
	ld a,(0d7dah)
	rra
	ccf
	ret nc
	ld a,(0d704h)
	cp 002h
	jr z,lb76fh
	cp 00dh
	jr z,lb76fh
	and a
	ret
; B78Dh. active_id of 4 jumps to B839h.
id_04b:
sub_b78dh:
	ld a,(0cb21h)
	cp 004h
	jp z,lb839h
	cp 007h
	jr z,lb7f3h
	ld hl,0cac4h
	call sub_b7c8h
	ld a,(0dff0h)
	or a
	jr nz,lb7b0h
	call sub_b7ddh
	ld a,(0ca4ah)
	cp 006h
	call z,meter_c4
lb7b0h:
	ld hl,0ca54h
	call sub_b7c8h
	ld a,(0cb3fh)
	cp 002h
	ret nc
	call sub_b7ddh
	ld a,(0ca4ah)
	cp 006h
	jp nz,meter_54
	ret
; B7C8h. Returns when the byte at HL is 20h.
cp_20h:
sub_b7c8h:
	ld a,(hl)
	cp 020h
	ret z
	ld (hl),020h
	inc hl
	ld a,(hl)
	cp 002h
	ret c
	rra
	and 07eh
	or a
	jr nz,lb7dbh
	ld a,002h
lb7dbh:
	ld (hl),a
	ret
; B7DDh. Calls clear_80c0, then the pager check.
clr_c0b:
sub_b7ddh:
	call clear_80c0
	call sub_b7e8h
	ld a,020h
	jp rect_87
; B7E8h. A pager other than 6 jumps to 07053h.
pg_06b:
sub_b7e8h:
	ld a,(0ca4ah)
	cp 006h
	jp nz,07053h
	jp 07042h
lb7f3h:
	ld a,(0cb3fh)
	cp 002h
	jr c,lb80ch
	ld hl,0cac4h
	call sub_b82ch
	call clear_80c0
	call 07042h
	call rect_87_c4
	jp meter_c4
lb80ch:
	ld a,040h
	ld hl,0cac4h
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,0ca54h
	ld a,(0dff0h)
	or a
	jr nz,lb823h
	ld a,020h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
lb823h:
	call sub_b7c8h
	call sub_b7ddh
	jp meter_54
; B82Ch. Returns when the byte at HL is 40h.
cp_40h:
sub_b82ch:
	ld a,(hl)
	cp 040h
	ret z
	ld (hl),040h
	inc hl
	ld a,(hl)
	rla
	and 0feh
	ld (hl),a
	ret
lb839h:
	ld a,(0dff0h)
	or a
	jr z,lb851h
	ld hl,0ca54h
	call sub_b82ch
	call clear_80c0
	call 07053h
	call rect_87_54
	jp meter_54
lb851h:
	ld a,040h
	ld hl,0ca54h
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,0cac4h
	ld a,(0cb3fh)
	cp 002h
	jr nc,lb869h
	ld a,020h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
lb869h:
	call sub_b7c8h
	call sub_b7ddh
	jp meter_c4
; B872h. active_id of 1 jumps to 08593h.
id_01b:
sub_b872h:
	ld a,(0cb21h)
	cp 001h
	jp z,08593h
	ret
; B87Bh. Stores the byte at D704h through DE.
st_d4:
sub_b87bh:
	ld a,(0d704h)
	ld (de),a
	ret
; B880h. D703h of 0 takes the short path.
z_d3:
sub_b880h:
	ld a,(0d703h)
	or a
	jr z,lb88bh
	ld b,a
	xor a
lb888h:
	add a,c
	djnz lb888h
lb88bh:
	ld hl,0d702h
	add a,(hl)
	ld hl,0d710h
	call add_hl_a
	ld a,(hl)
	ret
lb897h:
	or a
	call nz,06a83h
	call 092f3h
	call sub_b957h
	xor a
	ld (0d700h),a
	ld (0d701h),a
	ld (0cb16h),a
	inc a
	ld (0d706h),a
	ld (0ca69h),a
	ld (0e236h),a
	ld a,(0cb21h)
	cp 002h
	jp z,08ec0h
	ret
lb8beh:
	ld a,(0ca42h)
	jp rect
lb8c4h:
	xor a
	jr lb8cfh
; B8C7h. Calls the 8046h store.
c_46:
sub_b8c7h:
	call sub_b8cch
	jr lb8d5h
; B8CCh. Stores D704h through HL of 8046h and jumps to 064C3h.
hl_46:
sub_b8cch:
	ld a,(0d704h)
lb8cfh:
	ld hl,08046h
	jp 064c3h
lb8d5h:
	ld a,(0d704h)
	cp 007h
	ret nz
	ld hl,07094h
	ld de,04420h
	ld c,007h
	call lb8beh
	ld hl,lb919h
	ld de,0809ah
	call list_blit
	ld hl,lb920h
	ld de,080a6h
	call list_blit
; B8F8h. B is vram_page.
page_rl:
sub_b8f8h:
	ld a,(0ca42h)
	ld b,a
	rlca
	rlca
	or b
	ld hl,0629ah
	ld de,0749ah
	ld bc,00818h
	call hmmm
	ld a,(0d70ah)
	ld de,0749ah
	or a
	jr z,lb916h
	ld e,0a6h
lb916h:
	jp lb37dh
lb919h:
	dec e
	ld hl,01e13h
	dec c
	ld (de),a
	rst 38h
lb920h:
	ld e,013h
	rla
	rrca
	inc e
	rst 38h
; B926h. Calls the 8048h store.
c_48:
sub_b926h:
	call sub_b92bh
	jr lb934h
; B92Bh. Stores D704h through HL of 8048h and jumps to 064C3h.
hl_48:
sub_b92bh:
	ld a,(0d704h)
	ld hl,08048h
	jp 064c3h
lb934h:
	ld a,(0d704h)
	sub 014h
	ret c
	cp 009h
	ret nc
	ld hl,01000h
	rlca
	rlca
	rlca
	add a,h
	ld h,a
	ld a,(0ca42h)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	ld bc,00808h
	ld de,03c94h
	jp lmmm
; B957h. Fills 60h bytes at CB80h with 0.
clr_cb:
sub_b957h:
	ld hl,0cb80h
	ld bc,0005fh
	jp fill_byte
; B960h. Saves HL and DE, then steps HL back.
pop2:
sub_b960h:
	push hl
	push de
	dec hl
	dec hl
	ld de,0d62ch
	and a
	sbc hl,de
	pop de
	pop hl
	jr z,lb9b4h
	ld a,(0d8a4h)
	or a
	jr nz,lb9b4h
	ld a,(hl)
	or a
	jr nz,lb97eh
	dec hl
	ld a,(hl)
	or a
	jr z,lb9b4h
	inc hl
lb97eh:
	ld a,(hl)
	or a
	jr nz,lb9a5h
	push hl
	push de
	call lb9b4h
	pop de
	pop hl
	ld a,d
	add a,008h
	ld d,a
	dec hl
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	or a
	jr nz,lb99fh
	ld a,d
	add a,008h
	ld d,a
	ld a,(hl)
	jr lb9bbh
lb99fh:
	call lb9bbh
	ld a,(hl)
	jr lb9bbh
lb9a5h:
	call lb9bbh
	dec hl
	ld a,(hl)
	rra
	rra
	rra
	rra
	call lb9bbh
	ld a,(hl)
	jr lb9bbh
lb9b4h:
	ex de,hl
	ld bc,01810h
	jp 046fah
lb9bbh:
	and 00fh
	push hl
	call sub_b9c7h
	pop hl
	ld a,d
	add a,008h
	ld d,a
	ret
; B9C7h. Saves DE and calls 071F4h.
c_71f4:
sub_b9c7h:
	push de
	call 071f4h
	call sub_b9d0h
	pop de
	ret
; B9D0h. H becomes L.
h_from_l:
sub_b9d0h:
	push hl
	ld h,l
	call sub_b9dah
	pop hl
	ld a,e
	add a,008h
	ld e,a
; B9DAh. L is 68h. BC is 0808h.
box_88:
sub_b9dah:
	push de
	ld l,068h
	ld bc,00808h
	call hmmm_page3
	pop de
	ret
; B9E5h. held_id of 0 takes the other path.
z_held:
	ld a,(0cb20h)
	or a
	jr z,lba09h
	dec a
	ld hl,la6afh
	call 0649ch
	call sub_ba32h
	ld a,(0cb20h)
	ld hl,0d600h
	ld de,0e088h
	call sub_b417h
	jr lba09h
; BA03h. HL is D8A4h and it calls B3E5h.
hl_a4c:
	ld hl,0d8a4h
	call sub_b3e5h
lba09h:
	ld a,(0cb21h)
	or a
	ret z
	dec a
	ld hl,la6cbh
	call 0649ch
	call sub_ba2ah
	ld a,(0cb21h)
	ld de,0e0b8h
	cp 020h
	ret c
	cp 023h
	ret nc
	ld hl,0d638h
	jp sub_b417h
; BA2Ah. DE is D8A4h. BC is 1010h.
box_1010:
sub_ba2ah:
	ld de,0d8a4h
	ld bc,01010h
	jr lba43h
; BA32h. DE is D074h. BC is 2010h.
box_2010:
sub_ba32h:
	ld de,0d074h
	ld bc,02010h
	ld a,(0cb20h)
	cp 003h
	jr c,lba43h
	ld b,010h
	ld d,0d8h
lba43h:
	ld a,(0ca42h)
	rrca
	rrca
	rrca
	rrca
	and 030h
	or 0c8h
	jp lmmm
; BA51h. Returns when CB4Bh is 0.
z_4b0:
sub_ba51h:
	ld hl,0cb4bh
	ld a,(hl)
	or a
	ret z
	call sub_baa8h
	call clear_sprites
	ld b,002h
	ld de,02410h
	ld hl,0d710h
lba65h:
	push bc
	push de
	push hl
	ld a,(hl)
	or a
	call nz,sub_ba78h
	pop hl
	pop de
	pop bc
	inc hl
	ld a,e
	add a,010h
	ld e,a
	djnz lba65h
	ret
; BA78h. Returns unless A is 9.
a_09:
sub_ba78h:
	cp 009h
	ret nz
	ld hl,0dc00h
	call sub_ba86h
	ld hl,0da00h
	jr lba96h
; BA86h. C becomes F0h. CB4Dh selects the path.
c_f0b:
sub_ba86h:
	ld a,(0cb4dh)
	or a
	ld c,0f0h
	jr z,lba90h
	ld c,0f8h
lba90h:
	call 05d41h
	jp put_edc
lba96h:
	ld a,00ah
	ld bc,0000fh
	call fill_with
	inc hl
	inc de
	ld a,00bh
	ld bc,0000fh
	jp fill_with
; BAA8h. Counts the byte at HL down.
dn_hl:
sub_baa8h:
	inc l
	dec (hl)
	ret nz
	ld (hl),004h
	inc l
	ld a,(hl)
	xor 001h
	ld (hl),a
	ret
; BAB3h. Returns when CB4Bh is 0.
z_4b1:
sub_bab3h:
	ld hl,0cb4bh
	ld a,(hl)
	or a
	ret z
	call sub_baa8h
	call clear_sprites
	exx
	ld hl,0dc00h
	ld de,0da00h
	exx
	ld b,000h
	ld de,01c10h
	ld hl,0d710h
lbacfh:
	ld a,(hl)
	or a
	push bc
	push de
	push hl
	call nz,sub_bb00h
	pop hl
	pop de
	pop bc
	inc hl
	inc b
	call sub_bae5h
	ld a,b
	cp 023h
	jr c,lbacfh
	ret
; BAE5h. Adds 10h to E.
e_plus:
sub_bae5h:
	ld a,e
	add a,010h
	ld e,a
	ld a,b
	cp 007h
	jr z,lbaf9h
	cp 00eh
	jr z,lbaf9h
	cp 015h
	jr z,lbaf9h
	cp 01ch
	ret nz
lbaf9h:
	ld a,d
	add a,020h
	ld d,a
	ld e,010h
	ret
; BB00h. Returns when A is 2.
cp_2:
sub_bb00h:
	cp 002h
	ret z
	cp 003h
	ret z
	cp 005h
	ret z
	cp 008h
	ret z
	cp 00bh
	ret z
	cp 010h
	ret z
	cp 020h
	ret nc
	exx
	push hl
	exx
	pop hl
	call sub_ba86h
	push hl
	exx
	pop hl
	push de
	exx
	pop hl
	call lba96h
	inc hl
	push hl
	exx
	pop de
	exx
	ret
; BB2Bh. Returns when CB4Bh is 0.
z_4b2:
sub_bb2bh:
	ld a,(0cb4bh)
	or a
	ret z
	ld a,(0ca07h)
	and 010h
	ret z
	ld a,(0d704h)
	cp 009h
	jr z,lbb48h
	cp 00bh
	ret nz
	call 06a83h
	ld hl,0d629h
	jr lbb7dh
lbb48h:
	call 06a83h
	ld hl,0d621h
	jr lbb7dh
; BB50h. Returns when CB4Bh is 0.
z_4b3:
sub_bb50h:
	ld a,(0cb4bh)
	or a
	ret z
	ld a,(0ca07h)
	and 010h
	ret z
	ld a,(0d704h)
	dec a
	ld hl,0d638h
	add a,a
	add a,a
	call add_hl_a
	ld a,(0d704h)
	cp 020h
	jr c,lbb96h
	cp 023h
	jr nc,lbb96h
	ld a,(0ca53h)
	ld b,a
	ld a,(0ca52h)
	cp b
	ret nz
	jr lbb96h
lbb7dh:
	push hl
	ld a,(0d704h)
	call 092e3h
	ld a,(0d704h)
	call 092ebh
	pop hl
	ret nc
	ld (hl),000h
	ld hl,0d874h
	ld bc,03810h
	jr lbbb4h
lbb96h:
	push hl
	ld a,(0d704h)
	or a
	call nz,06a83h
	ld a,(0d704h)
	call 092d2h
	ld a,(0d704h)
	call 092dbh
	pop hl
	ret nc
	ld (hl),000h
	ld hl,0d8a4h
	ld bc,02010h
lbbb4h:
	ld de,00e1ch
	push hl
	call lb42ch
	ld a,e
	sub 004h
	ld l,a
	ld a,d
	add a,00ah
	ld h,a
	ld bc,02010h
	call 046fah
	pop hl
	call sub_b3e5h
	ld a,(0d704h)
	call sub_aff3h
	xor a
	ld (0d704h),a
	call sub_b172h
	jp lb8c4h
; BBDDh. Returns when CB4Bh is 0.
z_4b4:
sub_bbddh:
	ld a,(0cb4bh)
	or a
	ret z
	ld hl,0d600h
	ld de,00004h
	ld b,031h
lbbeah:
	ld a,(hl)
	or a
	ret nz
	add hl,de
	djnz lbbeah
	ld hl,0d7d9h
	set 2,(hl)
	ld hl,0d7d5h
	res 0,(hl)
	xor a
	ld (0cb4bh),a
	ld (0e1e8h),a
	ld (0d7bbh),a
	ld hl,0d88ch
	ld (hl),0ffh
	call clear_sprites
	jp 08eddh
; BC0Fh. Returns unless the pager is 0Ah.
pg_0a:
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld hl,0e1c0h
	ld (hl),001h
	inc hl
	ld (hl),001h
	ret
; BC1Eh. Calls the pager check and returns when that is NZ.
nz_pg:
	call sub_bc4dh
	ret nz
	ld a,(0e1c0h)
	and a
	ret z
	ld hl,0de70h
	ld de,0e1c8h
	ld bc,00008h
	push hl
	ldir
	pop hl
	ld a,080h
	ld bc,00007h
	call fill_with
	ld hl,04068h
	ld de,00000h
	ld bc,04018h
	call hmmm_to_other
	ld c,00eh
	jp lbc8ah
; BC4Dh. Returns unless the pager is 0Ah.
pg_0ab:
sub_bc4dh:
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld a,(0ca4bh)
	cp 00eh
	ret
; BC59h. Calls the pager check and returns when that is NZ. HL is E1C0h.
nz_pgb:
	call sub_bc4dh
	ret nz
	ld hl,0e1c0h
	ld a,(hl)
	cp 001h
	ret c
	jr z,lbc7fh
	ld (hl),000h
	ld de,0de70h
	ld hl,0e1c8h
	ld bc,00008h
	ldir
	ld de,04068h
	ld hl,00000h
	ld bc,04018h
	jp hmmm_from_other
lbc7fh:
	inc hl
	ld a,(hl)
	ld c,a
	inc a
	cp 00fh
	jr c,lbc89h
	ld a,001h
lbc89h:
	ld (hl),a
lbc8ah:
	ld l,06ch
	call sub_bc96h
	ld l,074h
	call sub_bc96h
	ld l,07ch
; BC96h. H and B are 40h. A is vram_page, and it calls line_x.
line_40:
sub_bc96h:
	ld h,040h
	ld b,h
	ld a,(0ca42h)
	push bc
	call line_x
	pop bc
	ret
; BCA2h. Fills C0h bytes at E100h with 0. The pager picks which list is copied in.
fill_e1:
	ld hl,0e100h
	ld bc,000bfh
	call fill_byte
	ld c,000h
	ld a,(0ca4ah)
	cp 005h
	jr z,lbcceh
	inc c
	cp 00dh
	jr z,lbcceh
	inc c
	cp 00eh
	jr z,lbcc9h
	inc c
	cp 011h
	jr z,lbcceh
lbcc3h:
	inc c
	cp 010h
	jr z,lbcceh
	ret
lbcc9h:
	ld a,(0d885h)
	inc a
	ret z
lbcceh:
	ld a,c
	ld hl,rec_fd
	call lookup_word
	ld de,0e100h
lbcd8h:
	ld a,(hl)
	inc a
	ret z
	ld bc,0000ah
	ldir
	inc de
	inc de
	jr lbcd8h
; BCE4h. Returns unless the pager is 0Ah. gfx_id of 31h copies list 5.
pg_31:
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld hl,0e100h
	ld bc,000bfh
	call fill_byte
	ld a,(0ca76h)
	cp 031h
	ret nz
	ld c,005h
	jr lbcceh
; BCFDh. C selects a list of 0Ah-byte records. FFh ends the list.
rec_fd:
	defw rec_09,rec_50,rec_83,rec_10,rec_39,rec_4e
rec_09:
	defb 001h,098h,090h,002h,006h,020h,004h,004h,000h,000h
	defb 001h,018h,050h,003h,006h,028h,004h,004h,000h,000h
	defb 001h,058h,090h,003h,006h,028h,004h,004h,000h,002h
	defb 001h,018h,050h,004h,006h,028h,004h,004h,000h,000h
	defb 002h,070h,0a8h,004h,006h,018h,004h,004h,000h,002h
	defb 002h,080h,0a8h,004h,006h,018h,004h,004h,002h,002h
	defb 002h,090h,0a8h,004h,006h,018h,004h,004h,004h,002h
	defb 0ffh
rec_50:
	defb 001h,038h,060h,003h,007h,028h,004h,004h,000h,002h
	defb 001h,018h,050h,004h,006h,028h,004h,004h,000h,002h
	defb 001h,098h,058h,004h,006h,020h,004h,004h,000h,008h
	defb 001h,098h,058h,004h,007h,020h,004h,004h,000h,004h
	defb 001h,038h,030h,004h,008h,028h,004h,004h,000h,002h
	defb 0ffh
rec_83:
	defb 001h,038h,018h,003h,007h,028h,004h,004h,000h,000h
	defb 001h,038h,070h,003h,007h,028h,004h,004h,000h,002h
	defb 001h,038h,0b0h,003h,007h,028h,004h,004h,000h,004h
	defb 001h,098h,018h,003h,007h,020h,004h,004h,000h,006h
	defb 001h,098h,060h,003h,007h,020h,004h,004h,000h,008h
	defb 001h,098h,0b0h,003h,007h,020h,004h,004h,000h,00ah
	defb 002h,080h,024h,003h,007h,018h,004h,004h,002h,010h
	defb 002h,080h,084h,003h,007h,018h,004h,004h,004h,010h
	defb 001h,038h,040h,003h,006h,028h,004h,004h,000h,000h
	defb 001h,038h,0b0h,003h,006h,028h,004h,004h,000h,002h
	defb 001h,098h,040h,003h,006h,020h,004h,004h,000h,004h
	defb 001h,098h,0b0h,003h,006h,020h,004h,004h,000h,006h
	defb 002h,080h,004h,003h,006h,018h,004h,004h,002h,010h
	defb 002h,080h,064h,003h,006h,038h,004h,004h,004h,010h
	defb 0ffh
rec_10:
	defb 002h,020h,05ch,002h,007h,028h,004h,004h,000h,000h
	defb 002h,028h,05ch,003h,007h,028h,004h,004h,002h,000h
	defb 002h,070h,07ch,003h,007h,028h,004h,004h,004h,000h
	defb 002h,048h,03ch,004h,007h,028h,004h,004h,006h,000h
	defb 0ffh
rec_39:
	defb 001h,038h,068h,002h,005h,058h,004h,004h,000h,000h
	defb 002h,050h,040h,002h,006h,060h,004h,004h,002h,000h
	defb 0ffh
rec_4e:
	defb 001h,018h,030h,002h,007h,028h,004h,004h,000h,000h
	defb 001h,018h,060h,002h,007h,028h,004h,004h,000h,002h
	defb 001h,018h,090h,002h,007h,028h,004h,004h,000h,004h
	defb 0ffh
; BE6Dh. Returns when CA77h is set or handler_index is 1Ah. Walks the slots at E100h.
nz_77:
lbe6dh:
	ld a,(0ca77h)
	and a
	ret nz
	ld a,(0cb00h)
	cp 01ah
	ret z
	ld a,(0ca4ah)
	cp 010h
	jr nz,lbe85h
	ld a,(0ca43h)
	cp 002h
	ret nz
lbe85h:
	ld ix,0e100h
	ld b,010h
lbe8bh:
	push bc
	ld a,(ix+000h)
	and a
	call nz,sub_be9ch
	ld bc,0000ch
	add ix,bc
	pop bc
	djnz lbe8bh
	ret
; BE9Ch. Returns unless byte 4 is cell1 and byte 3 is cell0.
hit_cell:
sub_be9ch:
	ld bc,(0ca50h)
	ld a,(ix+004h)
	cp b
	ret nz
	ld a,(ix+003h)
	cp c
	ret nz
	call sub_bf7ah
	ex de,hl
	ld b,002h
	ld a,(ix+000h)
	dec a
	jr z,lbeb9h
	ld a,b
	ld b,c
	ld c,a
lbeb9h:
	call hmmm_to_other
	ld h,(ix+002h)
	ld l,(ix+001h)
	ld b,(ix+005h)
	ld c,007h
	ld a,(ix+000h)
	dec a
	ld a,(0ca42h)
	jp z,line_y
	jp line_x
; BED4h. Returns when edge_id is set. Walks the slots at E100h for this cell.
nz_edge:
	ld a,(0ca41h)
	and a
	ret nz
	ld a,(0ca77h)
	and a
	ret nz
	ld a,(0ca4ah)
	cp 010h
	jr nz,lbeebh
	ld a,(0ca43h)
	cp 002h
	ret nz
lbeebh:
	ld ix,0e100h
	ld b,010h
lbef1h:
	push bc
	ld a,(ix+000h)
	and a
	jr z,lbf0bh
	ld de,(0ca50h)
	ld a,(ix+003h)
	cp e
	jr nz,lbf0bh
	ld a,(ix+004h)
	cp d
	jr nz,lbf0bh
	call sub_bf14h
lbf0bh:
	ld bc,0000ch
	add ix,bc
	pop bc
	djnz lbef1h
	ret
; BF14h. A kind other than 1 jumps to the pos0 path. Kind 1 may store a new pos1.
knd_1:
sub_bf14h:
	ld a,(ix+000h)
	dec a
	jp nz,lbf8ah
	ld a,(0cb03h)
	sub (ix+001h)
	cp (ix+005h)
	ret nc
	ld a,(0cb31h)
	and a
	ld de,0060ch
	jr z,lbf31h
	ld de,00e14h
lbf31h:
	ld a,(0cb05h)
	ld b,(ix+002h)
	cp b
	jr nc,lbf40h
	add a,d
	cp b
	ret c
	sub e
	jr lbf44h
lbf40h:
	sub d
	cp b
	ret nc
	add a,e
lbf44h:
	ld (0cb05h),a
lbf47h:
	dec (ix+007h)
	ret nz
	ld (ix+007h),004h
	call 06ae6h
	ld a,(0ca5fh)
	cp 002h
	jr nc,lbf5eh
	ld a,002h
	ld (0d446h),a
lbf5eh:
	dec (ix+006h)
	ret nz
	call 06b49h
	ld a,(ix+000h)
	ld (ix+000h),000h
	call sub_bf7ah
	ld b,002h
	dec a
	jr z,lbf77h
	ld a,b
	ld b,c
	ld c,a
lbf77h:
	jp hmmm_from_other
; BF7Ah. D is byte 2, E is byte 1, H is byte 9, L is byte 8, and C is byte 5.
xy_ix:
sub_bf7ah:
	ld d,(ix+002h)
	ld e,(ix+001h)
	ld h,(ix+009h)
	ld l,(ix+008h)
	ld c,(ix+005h)
	ret
; BF8Ah. Returns when pos1 is past the span. Otherwise it may store a new pos0.
y_span:
lbf8ah:
	ld a,(0cb05h)
	sub (ix+002h)
	cp (ix+005h)
	ret nc
	ld a,(0cb31h)
	and a
	ld de,00c10h
	jr z,lbfa0h
	ld de,01c20h
lbfa0h:
	ld a,(0cb03h)
	ld b,(ix+001h)
	cp b
	jr nc,lbfb1h
	add a,004h
	cp b
	ret c
	sub 00ah
	jr lbfb7h
lbfb1h:
	sub 008h
	cp b
	ret nc
	add a,010h
lbfb7h:
	ld (0cb03h),a
	jr lbf47h
; BFBCh. Returns when CAB6h is set. active_id of 20h, 21h, or 22h selects a word at D6B4h.
nz_b6:
	ld a,(0cab6h)
	or a
	ret nz
	ld a,(0cb21h)
	ld b,020h
	cp b
	ld hl,0d6b4h
	jr z,lbfd9h
	ld hl,0d6b8h
	inc b
	cp b
	jr z,lbfd9h
	ld hl,0d6bch
	inc b
	cp b
	ret nz
lbfd9h:
	ld a,(0ca52h)
	ld (0ca53h),a
	ld a,(hl)
	or a
	ret z
	push hl
	push bc
	ld a,b
	call 092d2h
	pop af
	push af
	call 092dbh
	pop bc
	pop hl
	ret nc
	xor a
	ld (hl),a
	ld (0cb21h),a
	ld a,(0d8a4h)
	or a
	ret nz
	ld hl,0d8a4h
	jp sub_b3e5h
