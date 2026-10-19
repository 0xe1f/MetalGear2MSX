; Bank 0E at A000h. page_a000_0e maps this window.
la000h:
	inc b
la001h:
	ld b,030h
	ld (bc),a
	rlca
	ld (hl),a
	rlca
	ex af,af'
	ld (hl),b
	nop
	add hl,bc
	ld (hl),b
	inc bc
	ld a,(bc)
	ld b,h
	inc b
	dec bc
	ld (hl),b
	dec b
	dec c
	inc sp
	inc bc
	ld c,022h
	ld (bc),a
	rrca
	nop
	nop
	rst 38h
	ld bc,00240h
	ld (bc),a
	ld d,b
	ld (bc),a
	inc bc
	ld h,b
	ld (bc),a
	inc b
	ld (hl),b
	nop
	dec b
	dec b
	nop
	ld b,070h
	inc bc
	rlca
	ld (hl),a
	rlca
	ex af,af'
	ld (hl),b
	inc b
	add hl,bc
	ld (hl),b
	ld b,00ah
	ld (hl),e
	rlca
	dec bc
	rlca
	nop
	rst 38h
	nop
	nop
	nop
	ld bc,00111h
	ld (bc),a
	inc hl
	ld (bc),a
	inc bc
	inc (hl)
	inc bc
	inc b
	ld b,l
	inc b
	dec b
	ld d,(hl)
	dec b
	ld b,067h
	ld b,007h
	ld h,a
	ld b,008h
	inc (hl)
	inc bc
	add hl,bc
	ld b,l
	inc b
	ld a,(bc)
	ld d,(hl)
	dec b
	dec bc
	ld b,l
	inc b
	inc c
	inc (hl)
	inc bc
	dec c
	inc hl
	ld (bc),a
	ld c,012h
	ld bc,000ffh
	nop
	nop
la070h:
	ld bc,00777h
	ld (bc),a
	ld (de),a
	ld bc,03403h
	inc bc
	inc b
	ld b,l
	inc b
	dec b
	inc hl
	ld (bc),a
	ld b,045h
	inc b
	rlca
	ld h,a
	ld b,008h
	inc hl
	ld (bc),a
	add hl,bc
	inc hl
	ld (bc),a
	ld a,(bc)
	inc (hl)
	inc bc
	dec bc
	ld b,l
	inc b
	inc c
	ld d,(hl)
	dec b
	dec c
	ld h,a
	ld b,00eh
	ld d,l
	dec b
	rrca
	nop
	nop
	rst 38h
	nop
	nop
	nop
	ld bc,00223h
	ld (bc),a
	inc (hl)
	inc bc
	inc bc
	ld (de),a
	ld bc,03404h
	inc bc
	dec b
	ld b,l
	inc b
	ld b,056h
	dec b
	rlca
	ld h,a
	ld b,008h
	inc (hl)
	inc bc
	ld a,(bc)
	ld (de),a
	ld bc,0450bh
	inc b
	inc c
	inc hl
	ld (bc),a
	dec c
	inc hl
	ld (bc),a
	ld c,012h
	ld bc,0000fh
	nop
	rst 38h
	nop
	nop
	nop
	ld bc,00223h
	ld (bc),a
	inc (hl)
	inc bc
	inc bc
	ld (de),a
	ld bc,05604h
	dec b
	dec b
	ld b,l
	inc b
	ld b,056h
	dec b
	rlca
	ld h,a
	ld b,008h
	inc (hl)
	inc bc
	ld a,(bc)
	ld (de),a
	ld bc,0450bh
	inc b
	inc c
	inc hl
	ld (bc),a
	dec c
	inc (hl)
	inc bc
	ld c,023h
	ld (bc),a
	rrca
	nop
	nop
	rst 38h
	nop
	nop
	nop
	ld bc,00223h
	ld (bc),a
	inc hl
	ld (bc),a
	inc bc
	ld (de),a
	ld bc,04504h
	inc b
	dec b
	ld b,l
	inc b
	ld b,056h
	dec b
	rlca
	ld h,a
	ld b,008h
	inc (hl)
	inc bc
	ld a,(bc)
	ld (de),a
	ld bc,0340bh
	inc bc
	inc c
	ld (de),a
	ld bc,0230dh
	ld (bc),a
	ld c,012h
	ld bc,0000fh
	nop
	rst 38h
	nop
	nop
	nop
	ld bc,00223h
	ld (bc),a
	inc (hl)
	inc bc
	inc bc
	ld (de),a
	ld bc,05604h
	dec b
	dec b
	ld b,l
	inc b
	ld b,056h
	dec b
	rlca
	ld h,a
	ld b,008h
	inc (hl)
	inc bc
	ld a,(bc)
	ld (de),a
	ld bc,0450bh
	inc b
	inc c
	inc hl
	ld (bc),a
	dec c
	inc hl
	ld (bc),a
	ld c,012h
	ld bc,0000fh
	nop
	rst 38h
	nop
	nop
	nop
	ld bc,00000h
	ld (bc),a
	nop
	nop
	inc bc
	nop
	nop
	inc b
	nop
	nop
	dec b
	nop
	nop
	ld b,000h
	nop
	rlca
	nop
	nop
	ex af,af'
	nop
	nop
	add hl,bc
	nop
	nop
	ld a,(bc)
	nop
	nop
	dec bc
	nop
	nop
	inc c
	nop
	nop
	dec c
	nop
	nop
	ld c,000h
	nop
	rrca
	nop
	nop
	rst 38h
; A187h. Copies (0, 0) size D850h to (33h, 14h) from the other page, then draws the 8 by 8 list.
show_0:
	ld hl,00000h
	ld de,01433h
	ld bc,0d850h
	call hmmm_from_other
	jp row_8
; A196h. Dispatches CAFbh. Five handlers.
go_fb:
	ld a,(0cafbh)
	call dispatch_a
	defw set_0d, wipe_fd, reload_d, wipe_e, wipe_end
; A1A6h. Stores 0Dh at CAFCh, 1 at CAFDh and CAFAh, then advances CAFbh.
set_0d:
	ld a,00dh
	ld (0cafch),a
	ld a,001h
	ld (0cafdh),a
	ld (0cafah),a
; A1B3h. Advances CAFbh.
next_fb:
	ld hl,0cafbh
	inc (hl)
	ret
; A1B8h. Counts CAFDh down, then CAFCh. Zero copies (0, 0) to (40h, 14h). A wrap stores 10h at CAFCh.
wipe_fd:
	ld hl,0cafdh
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0cafch
	dec (hl)
	ld a,(hl)
	inc a
	jr z,la1d3h
	ld hl,00000h
	ld de,01440h
	ld bc,ov_ce+1
	jp band_c
la1d3h:
	ld a,010h
	ld (0cafch),a
	jr next_fb
; A1DAh. Counts CAFCh down. Zero stores 0Dh there and advances CAFbh.
reload_d:
	ld hl,0cafch
	dec (hl)
	ret nz
	ld a,00dh
	ld (0cafch),a
	jr next_fb
; A1E6h. Counts CAFDh down, then CAFCh. Zero copies BC00h to (40h, D0h), size 0D18h. A wrap stores 1Ch.
wipe_e:
	ld hl,0cafdh
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0cafch
	dec (hl)
	ld a,(hl)
	inc a
	jr z,la201h
	ld hl,0bc00h
	ld de,0d040h
	ld bc,0180dh
	jp band_c
la201h:
	ld a,01ch
	ld (0cafch),a
	jr next_fb
; A208h. Counts CAFDh down, then CAFCh. Zero copies (1Ah, 0) to (69h, 14h). A wrap calls 06AD6h, draws the list, and clears CAFAh.
wipe_end:
	ld hl,0cafdh
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0cafch
	dec (hl)
	ld a,(hl)
	inc a
	jr z,la223h
	ld hl,0001ah
	ld de,01469h
	ld bc,0d81ch
	jp band_c
la223h:
	call 06ad6h
	call row_8
	xor a
	ld (0cafah),a
	ret
; A22Eh. Draws the list at HL. FFh ends it. Each pair is an 8 by 8 LMMM with A = 80h, and the next byte is added to D.
row_8:
	ld de,060a0h
	ld hl,la24eh
la234h:
	ld a,(hl)
	inc a
	ret z
	ld a,(hl)
	inc hl
	push hl
	ld l,(hl)
	ld h,a
	ld bc,00808h
	ld a,080h
	push de
	call lmmm
	pop de
	pop hl
	inc hl
	ld a,(hl)
	add a,d
	ld d,a
	inc hl
	jr la234h
la24eh:
	jr la260h
	inc c
	ret pe
	ex af,af'
	ld b,090h
	ex af,af'
	dec b
	adc a,b
	ex af,af'
	ld b,030h
	ex af,af'
	dec b
	add a,b
	ex af,af'
	rlca
la260h:
	ld (hl),b
	ex af,af'
	ld b,0d0h
	ex af,af'
	inc b
	ret c
	ex af,af'
	dec b
	ret c
	ex af,af'
	dec b
	ret po
	ex af,af'
	ex af,af'
	rst 38h
; A270h. HL, DE, and C are a copy from the other page. The height becomes C minus CAFCh, then a second copy uses twice the original C.
band_c:
	push bc
	push hl
	push hl
	ld a,(0cafch)
	ld h,a
	ld a,c
	sub h
	ld (0cafeh),a
	ld c,a
	pop hl
	push de
	ld a,e
	sub c
	ld e,a
	call hmmm_from_other
	pop de
	pop hl
	pop bc
	ld a,c
	add a,a
	ld c,a
	ld a,(0cafeh)
	push af
	neg
	add a,c
	add a,l
	ld l,a
	pop af
	ld c,a
	jp hmmm_from_other
; A299h. Dispatches CAFbh. Four handlers.
go_fb2:
	ld a,(0cafbh)
	call dispatch_a
	defw call_f0, tick_20, dec_fc, clr_fa
; A2A7h. Calls 091F0h and advances CAFbh.
call_f0:
	call 091f0h
	jp next_fb
; A2ADh. Tick bit 0 returns. 09175h with DE = 9278h returns when it is nonzero. Otherwise CAFCh becomes 20h.
tick_20:
	ld a,(0ca03h)
	and 001h
	ret nz
	ld de,09278h
	call 09175h
	ret nz
	ld a,020h
	ld (0cafch),a
	jp next_fb
; A2C2h. Counts CAFCh down, then advances CAFbh.
dec_fc:
	ld hl,0cafch
	dec (hl)
	ret nz
	jp next_fb
; A2CAh. Clears CAFAh.
clr_fa:
	xor a
	ld (0cafah),a
	ret
; A2CFh. Dispatches CA2Ch minus 80h. Thirty-eight entries.
go_2c:
	ld a,(0ca2ch)
	sub 080h
	call dispatch_a
	defw open_0, arm_c0, nz_2e, step_65, y_38, nz_2e, step_80
	defw arm_c0, nz_2e, clr_64, arm_c0, nz_2e, step_6b, step_78
	defw nz_2e, step_6a, arm_c0, nz_2e, clr_6c, arm_c0, nz_2e
	defw step_6f, step_7a, nz_2e, step_6e, arm_c0, nz_2e, clr_6d
	defw step_73, nz_2e, step_72, arm_c0, nz_2e, clr_73, arm_c0
	defw nz_2e, clr_28, zero_2c
; A323h. Blacks the first colors, arms the list at A7DEh, clears page 0, and calls 06C27h.
open_0:
	call black_f
	ld hl,la7deh
	ld a,00ch
	ld de,02840h
	call arm_list
	ld d,000h
	call clear_page
	call 06c27h
	jp next_2c
; A33Ch. While the 10h blit returns carry, it stays. Then CA38h becomes 41h and the CA2Eh count becomes 00C0h.
arm_c0:
	call blit_10
	ret c
	call arm_41
	ld hl,000c0h
	ld (0ca2eh),hl
	jp next_2c
; A34Ch. While CA38h is counting, it stays. Then it copies the 8070h block, arms the 8000h list, and loads the palette.
step_65:
	call tick_f
	ret c
	call copy_70a
	ld hl,la800h
	ld a,008h
	ld de,00820h
	call arm_list
	ld de,la766h
	call arm_pal
	call vdp_wait
	call color_f
	jp next_2c
; A36Dh. Counts CA2Eh down. Zero advances CA2Ch.
nz_2e:
	call dec_2e
	ret nz
	jr next_2c
; A373h. While the blit is running and the Y at CA33h is below 38h, it fades the palette. Then CA2Eh becomes 0080h.
y_38:
	call blit_10
	jr nc,la384h
	ld a,(0ca33h)
	cp 038h
	ret c
	ld de,la766h
	jp fade_pal
la384h:
	ld hl,00080h
	ld (0ca2eh),hl
	call arm_41
	jr next_2c
; A38Fh. While CA38h is above 20h it stays, and at 20h it copies 8070h. Then it clears four rectangles and arms the next list.
step_80:
	call tick_f
	jr nc,la39dh
	ld a,(0ca38h)
	cp 020h
	ret nz
	jp copy_70
la39dh:
	call clear_a
	ld hl,la847h
	ld a,00ch
	ld de,00850h
	call arm_list
	call vdp_wait
	call color_f
	jr next_2c
; A3B3h. While CA38h is counting, it stays. Then it clears page 0 and arms the list at 85D0h.
clr_64:
	call tick_38
	ret c
	ld d,000h
	call clear_page
	ld hl,la85dh
	ld a,008h
	ld de,03840h
	call arm_list
	call vdp_wait
	call color_f
	jr next_2c
; A3CFh. While CA38h is counting, it stays. Then it copies 0018h, arms the list at 8700h, and loads that palette.
step_6b:
	call tick_f
	ret c
	call copy_18a
	ld hl,la870h
	ld a,008h
	ld de,00840h
	call arm_list
	ld de,la784h
	call arm_pal
	call color_f
; A3EAh. Advances CA2Ch.
next_2c:
	ld hl,0ca2ch
	inc (hl)
	ret
; A3EFh. Carry fades the palette at 7840h. Then CA2Eh becomes 0080h and CA38h becomes 41h.
step_78:
	call blit_10
	ld de,la784h
	jp c,fade_pal
	ld hl,00080h
	ld (0ca2eh),hl
	call arm_41
	jr next_2c
; A403h. While CA38h is above 20h it stays, and at 20h it copies 0018h. Then it clears four rectangles and arms the next list.
step_6a:
	call tick_f
	jr nc,la411h
	ld a,(0ca38h)
	cp 020h
	ret nz
	jp copy_18
la411h:
	call clear_b
	ld hl,la895h
	ld a,008h
	ld de,00820h
	call arm_list
	call vdp_wait
	call color_f
	jr next_2c
; A427h. While CA38h is counting, it stays. Then it clears page 0 and arms the list at 8EA0h.
clr_6c:
	call tick_38
	ret c
	ld d,000h
	call clear_page
	ld hl,la8eah
	ld a,00ch
	ld de,01838h
	call arm_list
	call vdp_wait
	call color_f
	jr next_2c
; A443h. While CA38h is counting, it stays. Then it copies 0070h, arms the list at 90C0h, and loads that palette.
step_6f:
	call tick_f
	ret c
	call copy_68a
	ld hl,la90ch
	ld a,008h
	ld de,00820h
	call arm_list
	ld de,la7a2h
	call arm_pal
	call vdp_wait
	call color_f
	jp next_2c
; A464h. Carry fades the palette at 7A20h. Then CA38h becomes 41h and CA2Eh becomes 0080h.
step_7a:
	call blit_10
	ld de,la7a2h
	jp c,fade_pal
	call arm_41
	ld hl,00080h
	ld (0ca2eh),hl
	jp next_2c
; A479h. While CA38h is above 20h it stays, and at 20h it copies 0070h. Then it clears four rectangles and arms the next list.
step_6e:
	call tick_f
	jr nc,la487h
	ld a,(0ca38h)
	cp 020h
	ret nz
	jp copy_68
la487h:
	call clear_c
	ld hl,la962h
	ld a,008h
	ld de,00838h
	call arm_list
	call vdp_wait
	call color_f
	jp next_2c
; A49Eh. While CA38h is counting, it stays. Then it copies A000h and arms the list at 9A10h with the palette at 7C00h.
clr_6d:
	call tick_38
	ret c
	call copy_a0a
	ld hl,la9a1h
	ld a,008h
	ld de,00820h
	call arm_list
	ld de,la7c0h
	call arm_pal
	call vdp_wait
	call color_f
	jp next_2c
; A4BFh. While the blit is running and the Y at CA33h is below 38h, it fades the palette. Then CA2Eh becomes 0080h.
step_73:
	call blit_10
	jr nc,la4d0h
	ld a,(0ca33h)
	cp 038h
	ret c
	ld de,la7c0h
	jp fade_pal
la4d0h:
	call arm_41
	ld hl,00080h
	ld (0ca2eh),hl
	jp next_2c
; A4DCh. While CA38h is above 20h it stays, and at 20h it copies A000h. Then it clears four rectangles and arms the next list.
step_72:
	call tick_f
	jr nc,la4eah
	ld a,(0ca38h)
	cp 020h
	ret nz
	jp copy_a0
la4eah:
	call clear_d
	ld hl,la9f9h
	ld a,008h
	ld de,00838h
	call arm_list
	call vdp_wait
	call color_f
	jp next_2c
; A501h. While CA38h is counting, it stays. Then it clears page 0 and arms the list at A280h.
clr_73:
	call tick_38
	ret c
	ld d,000h
	call clear_page
	ld hl,laa28h
	ld a,00ch
	ld de,01050h
la512h:
	call arm_list
	call arm_41
	call vdp_wait
	call color_f
	jp next_2c
; A521h. While CA38h is counting, it stays. Then it calls 06BE8h and advances CA2Ch.
clr_28:
	call tick_38
	ret c
la525h:
	call 06be8h
	jp next_2c
; A52Bh. Stores 0 at CA2Ch.
zero_2c:
	xor a
la52ch:
	ld (0ca2ch),a
	ret
; A530h. Counts the word at CA2Eh down. Zero is set when it hits 0.
dec_2e:
	ld bc,(0ca2eh)
	dec bc
	ld (0ca2eh),bc
	ld a,b
	or c
	ret
; A53Ch. Writes colors 0 through 0Eh as black, then color 0Fh as 7707h.
black_f:
	ld bc,00f00h
la53fh:
	ld a,c
	ld de,00000h
	call set_color
	inc c
	djnz la53fh
; A549h. Sets color 0Fh to 7707h.
color_f:
	ld a,00fh
	ld de,07707h
	jp set_color
; A551h. Stores the list at HL, the origin at DE, and the delay at A. The index is cleared and the first delay is 1.
arm_list:
	ld (0ca31h),hl
	ld (0ca33h),de
	ld (0ca36h),a
	xor a
	ld (0ca37h),a
	inc a
	ld (0ca35h),a
	ret
; A564h. Counts the delay down, then copies one 10h tile from the list. FFh returns clear. FEh steps Y by 18h. FDh stores the next byte at CA34h.
blit_10:
	ld hl,0ca35h
	dec (hl)
	ld a,(hl)
	and a
	scf
	ret nz
	ld a,(0ca36h)
	ld (hl),a
	ld hl,(0ca31h)
	ld a,(hl)
	inc hl
	ld (0ca31h),hl
	ld c,a
	inc a
	jr z,la5c3h
	inc a
	jr z,la5b1h
	inc a
	jr z,la5a9h
	ld a,c
	and 0f0h
	ld l,a
	ld a,c
	rrca
	rrca
	rrca
	rrca
	and 0f0h
	ld h,a
	ld a,(0ca37h)
	add a,a
	add a,a
	add a,a
	add a,a
	ld de,(0ca33h)
	add a,d
	ld d,a
	ld bc,01010h
	ld a,0c8h
	call lmmm
	ld hl,0ca37h
	inc (hl)
	scf
	ret
la5a9h:
	ld a,(hl)
	ld (0ca34h),a
	inc hl
	ld (0ca31h),hl
la5b1h:
	xor a
	ld (0ca37h),a
	ld de,(0ca33h)
	ld a,e
	add a,018h
	ld e,a
	ld (0ca33h),de
	scf
	ret
la5c3h:
	or a
	ret
; A5C5h. CA38h becomes 81h. E900h is cleared and then filled with 0 through 0Eh.
arm_pal:
	ld a,081h
	ld (0ca38h),a
	ld hl,0e900h
	ld de,0e901h
	ld bc,00030h
	ld (hl),000h
	ldir
	xor a
	ld b,00fh
	ld hl,0e900h
la5ddh:
	ld (hl),a
	inc hl
	inc hl
	inc hl
	inc a
	djnz la5ddh
	ld (hl),0ffh
	ret
; A5E7h. Counts CA38h down. Every 10h steps the palette at E901h toward the bytes at DE and sends it with set_colors.
fade_pal:
	ld hl,0ca38h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld a,(hl)
	and 00fh
	ret nz
	push de
	ld hl,0e901h
	ld b,00fh
la5f8h:
	push bc
	ld a,(de)
	and 0f0h
	ld b,a
	ld a,(hl)
	and 0f0h
	cp b
	jr z,la605h
	add a,010h
la605h:
	ld c,a
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	jr z,la611h
	inc a
la611h:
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
	jr z,la620h
	inc a
la620h:
	ld (hl),a
	inc hl
	inc hl
	inc de
	pop bc
	djnz la5f8h
	pop de
	ld hl,0e901h
	ld b,00fh
la62dh:
	ld a,(de)
	cp (hl)
	jr nz,la63ch
	inc de
	inc hl
	ld a,(de)
	cp (hl)
	jr nz,la63ch
	inc hl
	inc hl
	inc de
	djnz la62dh
la63ch:
	push af
	ld hl,0e900h
	call set_colors
	pop af
	ret
; A645h. Stores 41h at CA38h.
arm_41:
	ld a,041h
	ld (0ca38h),a
	ret
; A64Bh. Counts CA38h down. Every 8 it calls 090FDh. Zero or a mid-count returns carry.
tick_38:
	ld hl,0ca38h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld a,(hl)
	and 007h
	scf
	ret nz
	call 090fdh
	scf
	ret
; A65Ch. Counts CA38h down. Every 8 it calls 09135h with B = 0Fh and HL = F69Eh.
tick_f:
	ld hl,0ca38h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld a,(hl)
	and 007h
	scf
	ret nz
	ld b,00fh
	ld hl,0f69eh
	call 09135h
	scf
	ret
; A672h. HMMM of 8078h from (70h, 80h) to (40h, 68h), source page 2.
copy_70:
	ld hl,08070h
	ld de,06840h
	ld bc,08078h
	ld a,002h
	jp hmmm
; A680h. That copy, then four color-0 HMMVs.
copy_70a:
	call copy_70
; A683h. Four color-0 HMMVs, from (8, 8), (40h, 8), (40h, E8h), and (B8h, 68h).
clear_a:
	ld hl,00808h
	ld bc,0f038h
	xor a
	ld d,a
	call hmmv
	ld hl,00840h
	ld bc,06080h
	xor a
	ld d,a
	call hmmv
	ld hl,0e840h
	ld bc,01080h
	xor a
	ld d,a
	call hmmv
	ld hl,068b8h
	ld bc,08008h
	xor a
	ld d,a
	jp hmmv
; A6AFh. HMMM of A070h from (0, 0) to (18h, 18h), source page 2.
copy_18:
	ld hl,00000h
	ld de,01818h
	ld bc,la070h
	ld a,002h
	jp hmmm
; A6BDh. That copy, then four color-0 HMMVs.
copy_18a:
	call copy_18
; A6C0h. Four color-0 HMMVs, from (8, 8), (18h, 8), (18h, B8h), and (88h, 8).
clear_b:
	ld hl,00808h
	ld bc,0f010h
	xor a
	ld d,a
	call hmmv
	ld hl,00818h
	ld bc,01070h
	xor a
	ld d,a
	call hmmv
	ld hl,box_c
	ld bc,04070h
	xor a
	ld d,a
	call hmmv
	ld hl,00888h
	ld bc,0f038h
	xor a
	ld d,a
	jp hmmv
; A6ECh. HMMM of 8078h from (70h, 0) to (18h, 68h), source page 2.
copy_68:
	ld hl,00070h
	ld de,06818h
	ld bc,08078h
	ld a,002h
	jp hmmm
; A6FAh. That copy, then four color-0 HMMVs.
copy_68a:
	call copy_68
; A6FDh. Four color-0 HMMVs, from (8, 8), (18h, 8), (18h, E8h), and (90h, 8).
clear_c:
	ld hl,00808h
	ld bc,0f010h
	xor a
	ld d,a
	call hmmv
	ld hl,00818h
	ld bc,06078h
	xor a
	ld d,a
	call hmmv
	ld hl,0e818h
	ld bc,01078h
	xor a
	ld d,a
	call hmmv
	ld hl,00890h
	ld bc,0f030h
	xor a
	ld d,a
	jp hmmv
; A729h. HMMM of 5870h from (0, A0h) to (40h, 18h), source page 2.
copy_a0:
	ld hl,la000h
	ld de,01840h
	ld bc,05870h
	ld a,002h
	jp hmmm
; A737h. That copy, then four color-0 HMMVs.
copy_a0a:
	call copy_a0
; A73Ah. Four color-0 HMMVs, from (8, 8), (40h, 8), (40h, 70h), and (B0h, 18h).
clear_d:
	ld hl,00808h
	ld bc,0f038h
	xor a
	ld d,a
	call hmmv
	ld hl,00840h
	ld bc,01080h
	xor a
	ld d,a
	call hmmv
	ld hl,07040h
	ld bc,08880h
	xor a
	ld d,a
	call hmmv
	ld hl,018b0h
	ld bc,05810h
	xor a
	ld d,a
	jp hmmv
la766h:
	nop
	nop
	nop
	nop
	ld bc,01201h
	ld (bc),a
	inc hl
	inc bc
	inc (hl)
	inc b
	ld b,l
	dec b
	ld d,(hl)
	ld b,030h
	ld bc,00350h
	ld h,b
	ld b,074h
	rlca
	ld d,b
	nop
	ld (hl),a
	rlca
	nop
	nop
la784h:
	nop
	nop
	jr nz,$+3
	ld sp,04102h
	inc bc
	ld d,c
	inc b
	ld (hl),e
	ld b,010h
	ld (bc),a
	ld hl,03002h
	nop
	ld b,b
	nop
	ld d,c
	ld (bc),a
	inc bc
	ld bc,00204h
	ld b,h
	inc b
	halt
	rlca
la7a2h:
	nop
	nop
	ld bc,01201h
	ld (bc),a
	inc hl
	inc bc
	inc (hl)
	inc b
	ld b,l
	dec b
	ld d,(hl)
	ld b,065h
	ld b,030h
	ld bc,00120h
	halt
	rlca
	ld h,l
	ld b,000h
	nop
	ld b,b
	ld (bc),a
	jr nc,la7c2h
la7c0h:
	nop
	nop
la7c2h:
	ld (hl),a
	rlca
	jr nc,$+4
	ld bc,00203h
	dec b
	inc bc
	ld (bc),a
	ld b,005h
	ld (hl),a
	rlca
	ld bc,05202h
	inc bc
	ld h,e
	inc b
	ld (hl),h
	dec b
	ld (hl),l
	ld b,075h
	rlca
	ld b,h
la7ddh:
	inc b
la7deh:
	pop de
	jp nc,0d3d2h
	nop
	ld bc,00302h
	set 1,e
	set 7,(hl)
	inc b
	dec b
	adc a,l
	ld b,007h
	ex af,af'
	adc a,(hl)
	add hl,bc
	ld bc,00a8fh
	cp 091h
	sub d
	sub e
	sub h
	sub l
	sub (hl)
	sub a
	sbc a,b
	sbc a,0ffh
la800h:
	dec bc
	or (hl)
	rst 18h
	inc c
	or (hl)
	sbc a,c
	sbc a,d
	adc a,(hl)
	dec c
	ld c,00fh
	adc a,(hl)
	djnz la81fh
	sbc a,e
	cp 09ch
	ld (de),a
	sbc a,l
	sbc a,(hl)
	rst 18h
	inc de
	inc d
	adc a,(hl)
	inc d
	dec d
	ld d,017h
	sbc a,a
	jr $+19
la81fh:
	cp 019h
	jr $-98
	jp po,0df97h
	sbc a,a
	adc a,l
	and c
	ld a,(de)
	inc b
	dec de
	adc a,a
	inc e
	sbc a,l
	cp 0a2h
	sbc a,b
	ret po
	dec e
	adc a,(hl)
	ld e,01fh
	pop hl
	sbc a,a
	jr nz,$+35
	adc a,(hl)
	ld (09423h),hl
	cp 008h
	sub l
	sub (hl)
	sub a
	sbc a,b
	sbc a,0ffh
la847h:
	sub l
	sub b
	sub l
	rst 18h
	inc h
	jr la7ddh
	dec h
	sbc a,l
	sbc a,c
	sub a
	ld h,098h
	and e
	sbc a,a
	cp 097h
	sbc a,b
	set 1,e
	set 7,a
la85dh:
	inc c
	daa
	and h
	jr z,la88bh
	sbc a,c
	ld hl,(zero_2c)
	defb 0fdh,048h,02ch ;illegal sequence
	sbc a,l
	and (hl)
	sub (hl)
	sub a
	sbc a,b
	sbc a,0ffh
la870h:
	or (hl)
	dec l
	rst 18h
	inc c
	ld c,0dfh
	inc c
	ld l,027h
	sbc a,h
	cpl
	jr nc,$-87
	xor b
	ld sp,00efeh
	rst 18h
	or a
	cp b
	cp c
	cp d
	cp e
	cp h
	cp b
	cp l
	sbc a,h
la88bh:
	ld (03433h),a
	dec (hl)
	cp 0a5h
	ld (hl),037h
	sbc a,0ffh
la895h:
	or a
	cp b
	cp c
	cp d
	cp e
	cp h
	cp b
	cp l
	adc a,l
	inc b
	dec b
	inc de
	ld c,08eh
	ret po
	cp 038h
	add hl,sp
	ld a,(03b1dh)
	inc a
	dec a
	ld a,03fh
	pop hl
	adc a,a
	ld b,b
	ld b,c
	rst 18h
	ld b,d
	cp 038h
	add hl,sp
	and h
	xor c
	and (hl)
	sbc a,b
	dec e
	dec sp
	inc a
	adc a,a
	ld b,e
	sub a
	rst 18h
	inc b
	dec b
	cp 0a4h
	ld b,h
	ld b,l
	adc a,(hl)
	dec e
	ld b,(hl)
	ld b,a
	adc a,a
	ld c,b
	xor d
	sbc a,b
	ld (bc),a
	rst 18h
	cpl
	ld c,0feh
	sbc a,h
	ld c,c
	sub l
	sub (hl)
	ld c,d
	ld c,e
	ld c,h
	ld c,l
	ld c,(hl)
	adc a,a
	ld c,a
	ld (de),a
	sub l
	sbc a,b
	adc a,(hl)
	cp 0a4h
	xor c
	xor b
	sbc a,0ffh
la8eah:
	dec e
	ld d,b
	ld d,c
	adc a,a
	ld d,d
	add hl,sp
	sub l
	sbc a,b
	inc b
	dec b
	sbc a,h
	ld d,e
	xor e
	cp 0e0h
	dec e
	adc a,(hl)
	ld e,01fh
	pop hl
	and l
	ld d,h
	adc a,a
	ld d,l
	xor h
	sub e
	sub h
	cp 095h
	sub (hl)
	sub a
	sbc a,b
	sbc a,0ffh
la90ch:
	ld b,l
	ld d,(hl)
	rst 18h
	call nc,000d3h
	adc a,l
	and b
	xor l
	sub h
	ld d,a
	xor (hl)
	xor a
	sbc a,b
	inc d
	cp 058h
	adc a,(hl)
	ld e,c
	ld e,d
	ld e,e
	ld e,h
	adc a,(hl)
	ld e,l
	ld e,(hl)
	and l
	ld e,a
	ld h,b
	ld h,c
	ld h,d
	sbc a,h
	cp 063h
	or b
	ld h,h
	xor a
	rst 18h
	ld e,c
	ld e,d
	sbc a,h
	ld h,l
	xor (hl)
	xor b
	ld b,066h
	sbc a,c
	ld bc,067feh
	cp (hl)
	cp a
	ret nz
	pop bc
	cp e
	and l
	ld l,b
	or c
	xor a
	sbc a,c
	sub a
	sbc a,l
	sbc a,l
	inc b
	cp 005h
	adc a,l
	ld l,c
	ld l,d
	sbc a,c
	cp (hl)
	cp a
	ret nz
	pop bc
	cp e
	ld l,e
	ld l,h
	sbc a,h
	ld l,l
	ld l,(hl)
	cp 095h
	sub (hl)
	sub a
	sbc a,b
	sbc a,0ffh
la962h:
	xor h
	or d
	sbc a,c
	inc c
	rst 18h
	jp nz,0c4c3h
	adc a,(hl)
	ld l,a
	inc hl
	ld (hl),b
	ld h,0dfh
	cp 0d5h
	sub 0d7h
	ret p
	ret c
	exx
	jp c,071dbh
	ld (hl),d
	sbc a,h
	sub d
	and (hl)
	sub (hl)
	inc l
	cp 073h
	ld (hl),h
	adc a,(hl)
	ld e,c
	ld e,d
	adc a,a
	ld (hl),l
	halt
	and a
	xor b
	sub h
	sub a
	sub e
	ld (hl),a
	ld l,a
	cp 023h
	ret po
	rst 10h
	sub 0dch
	sub 0ddh
	pop hl
	and l
	ld a,b
	ld a,c
	or e
	xor a
	sbc a,b
	sbc a,0ffh
la9a1h:
	ret po
	rst 10h
	sub 0dch
	sub 0ddh
	pop hl
	adc a,a
	ld a,d
	and (hl)
	sub (hl)
	inc b
	dec b
	adc a,l
	ld d,e
	cp 0abh
	rst 18h
	ld a,e
	ld a,h
	ld a,l
	ld a,(hl)
	sbc a,h
	ld a,a
	add a,b
	sbc a,0c5h
	add a,0c7h
	ret z
	adc a,(hl)
	cp 070h
	add a,c
	sbc a,h
	ld d,l
	add a,d
	and a
	xor b
	sbc a,b
	or h
	sbc a,h
	rst 18h
	jp nz,0c4c3h
	adc a,a
	cp 083h
	xor a
	sbc a,b
	ret
	jp z,0cccbh
	ret nz
	call 0848dh
	dec bc
	add a,l
	inc c
	rst 18h
	cp 0b7h
	cp b
	cp c
	cp d
	cp e
	cp h
	cp b
	cp l
	sbc a,h
	sub d
	and (hl)
	sub (hl)
	add a,(hl)
	add a,a
	or e
	cp 0afh
	sub (hl)
	sub l
	sbc a,l
	and (hl)
	sbc a,b
	sbc a,0ffh
la9f9h:
	or a
	cp b
	cp c
	cp d
	cp e
	cp h
	cp b
	cp l
	adc a,l
	dec e
	dec sp
	inc a
	sub h
	ret po
	rst 10h
	cp 0d6h
	call c,0ddd6h
	pop hl
	sbc a,h
	sub d
	and (hl)
	sub (hl)
	ld (08833h),a
	adc a,c
	adc a,a
	adc a,d
	cp 050h
	sub l
	sub d
	sub e
	sub h
	sub l
	sub (hl)
	sub a
	xor b
	adc a,(hl)
	and h
	xor c
	xor b
	sbc a,0ffh
laa28h:
	xor (hl)
	or l
	sub b
	adc a,e
	adc a,0cfh
	ret nc
	cp b
	adc a,(hl)
	ld (hl),a
	ld l,a
	inc hl
	and l
	cp 004h
	dec b
	adc a,a
	adc a,h
	sub b
	xor h
	sub e
	sub h
	sub l
	sub (hl)
	sub a
	xor b
	sbc a,0ffh
	inc b
	nop
	nop
	dec b
	nop
	nop
	ld b,000h
	nop
	ex af,af'
	nop
	nop
	rst 38h
	inc b
	ld de,00501h
	ld (00602h),hl
	inc sp
	inc bc
	ex af,af'
	inc sp
	inc bc
	rst 38h
; AA5Eh. Pager 12h and screen 8 step the two slots at D4C0h.
walk_d4:
	ld a,(0ca4ah)
	cp 012h
	ret nz
	ld a,(0ca4bh)
	cp 008h
	ret nz
	ld ix,0d4c0h
	ld b,002h
laa70h:
	push bc
	ld a,(ix+000h)
	and a
	jr z,laa85h
	call step_d4
	ld a,003h
	call 08085h
	call out_3
	call put_d4
laa85h:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz laa70h
	ret
; AA8Eh. Dispatches the state. Four handlers.
step_d4:
	ld a,(ix+001h)
	call dispatch_a
	defw near_p, wait_c, ret_st, flick_f
; AA9Ch. When pos0 is within 20h and pos1 is on one side, stores a dpos pair and a move of 4.
near_p:
	ld a,(0cb03h)
	sub 020h
	cp (ix+003h)
	ret nc
	ld a,(0cb05h)
	cp (ix+005h)
	ld b,001h
	ld de,00303h
	jr nc,laab6h
	ld d,0fdh
	ld b,004h
laab6h:
	ld (ix+00fh),b
	ld (ix+007h),e
	ld (ix+009h),d
	ld (ix+00ch),004h
	jr inc_st
; AAC5h. Counts move down. Zero clears the dpos0 word and increments field 0Fh.
wait_c:
	dec (ix+00ch)
	ret nz
	ld (ix+007h),000h
	ld (ix+006h),000h
	inc (ix+00fh)
; AAD4h. Advances the state.
inc_st:
	inc (ix+001h)
; AAD7h. Returns.
ret_st:
	ret
; AAD8h. Counts move down. Zero clears the slot. Otherwise field 0Fh flips between 6 and 7.
flick_f:
	dec (ix+00ch)
	jr z,hide_d4
	ld a,(ix+00ch)
	rra
	rra
	ld a,006h
	jr c,laae7h
	inc a
laae7h:
	ld (ix+00fh),a
	ret
; AAEBh. State 3 returns. pos0 of C0h or more, or pos1 outside 10h..AFh, sets state 3, clears both dpos words, and calls 06A48h.
out_3:
	ld a,(ix+001h)
	cp 003h
	ret z
	ld a,(ix+003h)
	ld l,a
	cp 0c0h
	jr nc,lab01h
	ld a,(ix+005h)
	sub 010h
	cp 0a0h
	ret c
lab01h:
	ld (ix+001h),003h
	ld (ix+00ch),010h
	xor a
	ld (ix+007h),a
	ld (ix+006h),a
	ld (ix+009h),a
	ld (ix+008h),a
	jp 06a48h
; AB19h. Clears the kind, writes E0h to both sprites at DC28h, and clears the pair at D400h.
hide_d4:
	ld (ix+000h),000h
	ld a,(ix+00eh)
	ld b,a
	add a,a
	add a,a
	ld hl,0dc28h
	call add_hl_a
	ld d,h
	ld a,l
	add a,004h
	ld e,a
	ld a,0e0h
	ld (ix+003h),a
	ld (hl),a
	ld (de),a
	ld hl,0d400h
	ld a,b
	call add_hl_a
	xor a
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; AB41h. Writes pos0, pos1 minus 8, and a pattern to the two sprites. State 3 uses pattern bytes 4Ah and 47h. Any other state uses 07h and 0Dh. Both patterns are filled into DAA0h.
put_d4:
	ld a,(ix+00eh)
	add a,a
	add a,a
	ld hl,0dc28h
	call add_hl_a
	ld b,h
	ld a,l
	add a,004h
	ld c,a
	ld a,(ix+003h)
	ld (hl),a
	ld (bc),a
	inc l
	inc c
	ld a,(ix+005h)
	sub 008h
	ld (hl),a
	ld (bc),a
	inc l
	inc c
	ld a,(ix+00fh)
	ld de,lab96h
	call add_de_a
	ld a,(de)
	ld (hl),a
	add a,004h
	ld (bc),a
	ld a,(ix+001h)
	cp 003h
	ld bc,00d47h
	jr nz,lab7ch
	ld bc,0074ah
lab7ch:
	ld l,(ix+00eh)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld de,0daa0h
	add hl,de
	ld a,b
	push bc
	call fill_f
	pop bc
	ld a,c
; AB90h. Fills 10h bytes at HL with A.
fill_f:
	ld bc,0000fh
	jp fill_with
lab96h:
	ld b,b
	ld c,b
	ld d,b
	ld e,b
	ld h,b
	ld l,b
	jr nc,$+58
; AB9Eh. CA77h set jumps to 086A4h. Otherwise it dispatches the state through the word table that follows the call.
step_77:
	ld a,(0ca77h)
	and a
	jp nz,086a4h
	ld hl,06bcch
	call 086d5h
	ld a,(ix+001h)
	ld hl,labc5h
	call 0424eh
	ld a,(ix+00ch)
	call 08085h
	ld a,(ix+001h)
	sub 005h
	cp 004h
	ret nc
	jp 08671h
labc5h:
	rst 10h
	xor e
	xor 0abh
	rst 38h
	xor e
	ex af,af'
	xor h
	ld h,0ach
	jr nc,$-82
	ld l,e
	xor h
	defb 0edh ;next byte illegal after ed
	xor h
	cp 0ach
	ld a,(0ca50h)
	cp (ix+00ah)
	ret nz
	ld a,001h
	ld (0cb3ch),a
	ld hl,0d7d3h
	set 4,(hl)
	ld (ix+00eh),01eh
	jr labfbh
; ABEEh. Counts the timer down. Zero calls 086C2h and 061C0h with DE = 0A80h, then advances the state.
dec_e:
	dec (ix+00eh)
	ret nz
	call 086c2h
	ld de,00a80h
	call 061c0h
labfbh:
	inc (ix+001h)
	ret
; ABFFh. 061F8h returning nonzero returns. Otherwise it aims and advances the state.
nz_f8:
	call 061f8h
	ret nz
	call aim_2
	jr labfbh
; AC08h. pos1 of 60h or more clears move and frame, calls 061C9h with D = 0Bh, and advances the state.
y_60:
	call clamp_y
	call 0902eh
	call 08107h
	ret nz
	ld a,(ix+005h)
	cp 060h
	ret c
	xor a
	ld (ix+00ch),a
	ld (ix+00dh),a
	ld d,00bh
	call 061c9h
	jr labfbh
; AC26h. 061F8h returning nonzero returns. Otherwise it calls 07A59h and advances the state.
nz_26:
	call 061f8h
	ret nz
	call 07a59h
	jp labfbh
; AC30h. Clears busy and field 11h, sets field 16h, stores a timer of 20h, and aims.
clr_3c:
	call 08685h
	xor a
	ld (0cb3ch),a
	ld (ix+011h),a
	inc a
	ld (ix+016h),a
	ld (ix+00eh),020h
	call aim_2
	jp labfbh
; AC48h. Calls 08107h with DE = 0200h. The sign picks the dpos1 word, and move becomes 2.
aim_2:
	ld de,00200h
	call 08107h
	jr z,lac54h
	jr nc,lac5fh
	jr lac5ch
lac54h:
	ld a,(0cb05h)
	cp (ix+005h)
	jr nc,lac5fh
lac5ch:
	call 04442h
lac5fh:
	ld (ix+009h),d
	ld (ix+008h),e
	ld (ix+00ch),002h
	jr lacd8h
; AC6Bh. Clamps pos1, steps field 11h, and re-aims while the timer lasts. Within 8 of pos1 it advances the state.
tick_11:
	call clamp_y
	call dir_b
	inc (ix+011h)
	ld a,(ix+011h)
	and 003h
	call z,0902eh
	ld a,(ix+00eh)
	and a
	jr nz,lac87h
	call 08107h
	jr z,lac8eh
lac87h:
	dec (ix+00eh)
	ret nz
	jp aim_2
lac8eh:
	ld a,(0cb05h)
	sub (ix+005h)
	jr nc,lac98h
	neg
lac98h:
	cp 008h
	ret nc
	ld (ix+00ch),000h
	ld (ix+00dh),002h
	ld (ix+00eh),004h
	jp labfbh
; ACAAh. pos1 below 10h becomes B0h and field 0Bh decreases. pos1 of B1h or more becomes 10h and field 0Bh increases.
clamp_y:
	ld a,(ix+005h)
	cp 010h
	jr c,lacbch
	cp 0b1h
	ret c
	ld (ix+005h),010h
	inc (ix+00bh)
	ret
lacbch:
	ld (ix+005h),0b0h
	dec (ix+00bh)
	ret
; ACC4h. field 0Bh of 6 with pos1 below 14h, or any pos1 of ACh or more, reloads the timer and calls 0808Eh. frame follows the sign of dpos1.
dir_b:
	ld a,(ix+00bh)
	cp 006h
	jr z,lace5h
	ld a,(ix+005h)
	cp 0ach
	ret c
lacd1h:
	ld (ix+00eh),010h
	call 0808eh
lacd8h:
	ld a,(ix+009h)
	rla
	ld a,004h
	jr c,lace1h
	xor a
lace1h:
	ld (ix+00dh),a
	ret
lace5h:
	ld a,(ix+005h)
	cp 014h
	ret nc
	jr lacd1h
; ACEDh. Counts the timer down. Zero increments frame, reloads 4, calls 09AF8h, and advances the state.
wait_ed:
	dec (ix+00eh)
	ret nz
	inc (ix+00dh)
	ld (ix+00eh),004h
	call 09af8h
	jp labfbh
; ACFEh. Counts the timer down. Zero stores 8, sets the state to 6, and aims.
wait_fe:
	dec (ix+00eh)
	ret nz
	ld (ix+00eh),008h
	ld (ix+001h),006h
	call aim_2
	jr lacd8h
; AD0Fh. D8A0h set returns. field 17h clear and a state of 3 or 4 stores 0 at field 16h. Any other state stores 1. Then it dispatches the state.
gate_a0:
	ld a,(0d8a0h)
	and a
	ret z
	ld a,(ix+001h)
	ld b,a
	ld a,(ix+017h)
	and a
	jr nz,lad27h
	ld a,b
	sub 003h
	cp 002h
	ld a,001h
	jr c,lad28h
lad27h:
	xor a
lad28h:
	ld (ix+016h),a
	ld a,b
	ld hl,lad38h
	call 0424eh
	ld a,(ix+00ch)
	jp 08085h
lad38h:
	ld c,b
	xor l
	ld c,l
	xor l
	sub (hl)
	xor l
	ld (00faeh),a
	xor a
	scf
	xor a
	ld (hl),a
	xor a
	xor e
	xor a
	ld (ix+016h),000h
	ret
; AD4Dh. field 1Ah selects four bytes at AD86h for the two dpos words and the timer. move becomes 3.
load_4:
	ld a,(ix+01ah)
	add a,a
	add a,a
	ld hl,lad86h
	call add_hl_a
	ld a,(hl)
	ld (ix+007h),a
	inc hl
	ld a,(hl)
	ld (ix+008h),a
	inc hl
	ld a,(hl)
	ld (ix+009h),a
	inc hl
	ld a,(hl)
	ld (ix+00eh),a
	xor a
	ld (ix+006h),a
	ld (ix+019h),a
	ld (ix+018h),080h
	ld (ix+011h),a
	ld (ix+00fh),a
	ld (ix+00ch),003h
	call 06b59h
	jp adv_st
lad86h:
	cp 000h
	nop
	inc d
	defb 0fdh,000h,000h ;illegal sequence
	ex af,af'
	cp 080h
	ld bc,0fe0fh
	add a,b
	cp 00fh
; AD96h. Counts the timer down. Zero saves the dpos words, clamps pos0 to 4Ah..A8h, and stores a new timer of 0..1Fh.
drift:
	dec (ix+00eh)
	jr z,ladafh
lad9bh:
	ld h,(ix+007h)
	ld l,(ix+006h)
	ld d,(ix+019h)
	ld e,(ix+018h)
	add hl,de
	ld (ix+007h),h
	ld (ix+006h),l
	ret
ladafh:
	ld a,(ix+006h)
	ld (ix+01bh),a
	ld a,(ix+007h)
	ld (ix+01ch),a
	ld a,(ix+008h)
	ld (ix+01dh),a
	ld a,(ix+009h)
	ld (ix+01eh),a
	call kind_1a
	ld a,(ix+003h)
	ld b,0a8h
	cp b
	jr c,ladd3h
	ld a,b
ladd3h:
	ld b,04ah
	cp b
	jr nc,ladd9h
	ld a,b
ladd9h:
	ld (ix+003h),a
	call 04256h
	and 01fh
	ld (ix+00eh),a
	call 06b5dh
; ADE7h. Advances the state.
adv_st:
	inc (ix+001h)
	ret
; ADEBh. field 1Ah below 2 chases on pos1. Otherwise it chases on pos0. The sign picks the dpos word and move.
kind_1a:
	ld a,(ix+01ah)
	cp 002h
	jr c,lae12h
	ld a,(0cb03h)
	cp (ix+003h)
	ld de,00400h
	ld b,002h
	jr nc,lae04h
	call 04442h
	ld b,000h
lae04h:
	ld (ix+00dh),b
	ld (ix+006h),e
	ld (ix+007h),d
	ld (ix+00ch),001h
	ret
lae12h:
	ld a,(0cb05h)
	cp (ix+005h)
	ld de,00400h
	ld b,006h
	jr nc,lae24h
	call 04442h
	ld b,004h
lae24h:
	ld (ix+00dh),b
	ld (ix+008h),e
	ld (ix+009h),d
	ld (ix+00ch),002h
	ret
; AE32h. 086DEh, then a carry from the D800h test reverses the saved dpos and reloads the timer. Otherwise it turns at the edge.
turn_a:
	call 086deh
	call near_d8
	jr c,lae76h
	ld a,(ix+00eh)
	and a
	jr z,lae45h
	dec (ix+00eh)
	jr lae4bh
lae45h:
	call near_8
	jp c,laebeh
lae4bh:
	ld a,(ix+01ah)
	cp 002h
	jr c,lae5fh
	ld a,(ix+003h)
	sub 050h
	cp 058h
	ret c
	call 0809eh
	jr lae6ah
lae5fh:
	ld a,(ix+005h)
	sub 038h
	cp 050h
	ret c
	call 0808eh
lae6ah:
	ld a,(ix+00dh)
	rra
	rra
	ccf
	rla
	rla
	ld (ix+00dh),a
	ret
lae76h:
	ld e,(ix+01bh)
	ld d,(ix+01ch)
	call 04442h
	ld (ix+006h),e
	ld (ix+007h),d
	ld e,(ix+01dh)
	ld d,(ix+01eh)
	call 04442h
	ld (ix+008h),e
	ld (ix+009h),d
	ld a,(ix+01ah)
	inc a
	add a,a
	add a,a
	ld hl,lad86h
	call add_hl_a
	dec hl
	ld a,(hl)
	ld (ix+00eh),a
	ld (ix+00ch),003h
	ld (ix+001h),005h
	call 06b59h
	ld hl,laf6fh
; AEB3h. field 1Ah selects the byte at HL, and that byte is stored as frame.
byte_1a:
	ld a,(ix+01ah)
	call add_hl_a
	ld a,(hl)
	ld (ix+00dh),a
	ret
laebeh:
	call near_d8
	jr c,lae76h
	ld hl,laf73h
	call byte_1a
	ld (ix+00ch),000h
	ld (ix+00eh),018h
	jp adv_st
; AED4h. The matching position minus this slot, minus FCh, compared with 8. The flags return.
near_8:
	ld a,(ix+01ah)
	cp 002h
	jr c,laee3h
	ld a,(0cb03h)
	sub (ix+003h)
	jr laee9h
laee3h:
	ld a,(0cb05h)
	sub (ix+005h)
laee9h:
	sub 0fch
	cp 008h
	ret
; AEEEh. Counts the live D800h slots. One live slot returns zero. field 17h set returns carry. Otherwise both axes must be inside 40h of 08079h.
near_d8:
	call count_d8
	or a
	dec c
	ret z
	ld a,(ix+017h)
	and a
	scf
	ret nz
	call 08079h
	ld a,l
	sub (ix+003h)
	sub 0e0h
	cp 040h
	ret nc
	ld a,h
	sub (ix+005h)
	sub 0e0h
	cp 040h
	ret
; AF0Fh. Counts the timer down. Every 8 it calls 09B3Bh. At 0, field 0Fh of 2 or more reverses the chase. Otherwise it reloads a timer of 0..1Fh.
tick_f0:
	dec (ix+00eh)
	jr z,laf1dh
	ld a,(ix+00eh)
	and 007h
	jp z,09b3bh
	ret
laf1dh:
	inc (ix+00fh)
	ld a,(ix+00fh)
	cp 002h
	jp nc,lae76h
	call kind_1a
	call 04256h
	and 01fh
	ld (ix+00eh),a
	dec (ix+001h)
	ret
; AF37h. Counts the timer down and keeps adding the saved delta. At 0, field 1Ah selects a 3-byte record and the state returns to 0.
pick_3:
	dec (ix+00eh)
	jp nz,lad9bh
	ld a,(ix+01ah)
	ld b,a
	add a,a
	add a,b
	ld hl,lafd5h
	call add_hl_a
	ld a,(ix+01ah)
	cp 002h
	jr nc,laf57h
	ld a,(hl)
	ld (ix+003h),a
	inc hl
	jr laf5ch
laf57h:
	inc hl
	ld a,(hl)
	ld (ix+005h),a
laf5ch:
	inc hl
	ld a,(hl)
	ld (ix+00dh),a
	xor a
	ld (ix+002h),a
	ld (ix+004h),a
	ld (ix+00ch),a
	ld (ix+001h),a
	ret
laf6fh:
	ex af,af'
	add hl,bc
	ld a,(bc)
	dec bc
laf73h:
	ld (bc),a
	nop
	ld b,004h
	ld (ix+00eh),00ch
	ld (ix+00dh),080h
	ld (ix+00ch),000h
	call 06fa8h
	call adv_st
	call count_d8
	dec c
	jp nz,06a44h
	call 06b12h
	jp 06c3fh
count_d8:
	ld hl,0d800h
	ld bc,00400h
laf9ch:
	ld a,(hl)
	and a
	jr z,lafa3h
	inc c
	ld d,h
	ld e,l
lafa3h:
	ld a,020h
	call add_hl_a
	djnz laf9ch
	ret
; AFABh. Counts the timer down. Every 4 it increments frame. At 0 the slot is cleared and its sprite is filled with E0h.
tick_e:
	dec (ix+00eh)
	jr z,hide_8
	ld a,(ix+00eh)
	and 003h
	ret nz
	inc (ix+00dh)
	ret
; AFBAh. Clears the kind and fills 10h bytes at the sprite with E0h.
hide_8:
	ld (ix+000h),000h
	push ix
	pop hl
	ld de,0d800h
	or a
	sbc hl,de
	srl l
	ld de,0dc28h
	add hl,de
	ld a,0e0h
	ld bc,0000fh
	jp fill_with
lafd5h:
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
	ld a,003h
	ld (0caadh),a
	ld a,(0ca4ah)
	ld b,a
	and a
	jr nz,lb012h
	ld a,(0ca50h)
	ld c,a
	dec a
	jr nz,laff8h
	xor a
	ld (0caadh),a
laff8h:
	ld a,c
	cp 005h
	jr c,lb012h
	xor a
	ld (0cb2eh),a
	inc a
	ld (0cb31h),a
	ld (0cb0ah),a
	ld (0cb15h),a
	inc a
	ld (0cb00h),a
	ld (0cb01h),a
lb012h:
	ld a,002h
	ld (0cb0eh),a
	ld a,b
	cp 013h
	jr nz,lb038h
	ld a,(0d7d9h)
	and 020h
	jr z,lb038h
	ld a,032h
	ld (0cb03h),a
	ld a,052h
	ld (0cb05h),a
	ld hl,00804h
	ld (0ca50h),hl
	ld a,005h
	ld (0ca4bh),a
lb038h:
	ld a,b
	ret
	ld a,(0ca4ah)
	cp 00ah
	jr nz,lb053h
	ld a,(0ca4bh)
	cp 009h
	jr nz,lb053h
	ld hl,00c30h
	ld (0d418h),hl
	ld a,004h
	ld (0d41eh),a
lb053h:
	ld hl,0d820h
	ld a,(hl)
	cp 008h
	ret nz
	ld a,(0d88bh)
	inc a
	ret nz
	inc hl
	ld (hl),011h
	inc hl
	inc hl
	ld (hl),060h
	inc hl
	inc hl
	ld (hl),070h
	ret
	ld a,(0ca4ah)
	cp 011h
	jr nz,lb07ch
	ld a,012h
	ld (0c700h),a
	ld (0ca4ah),a
	jr lb090h
lb07ch:
	cp 012h
	ret nz
	ld a,(0d881h)
	inc a
	ret nz
	ld a,(0d888h)
	inc a
	jr nz,lb0bah
	ld a,(0d889h)
	inc a
	jr nz,lb104h
lb090h:
	ld hl,0d7d0h
	res 4,(hl)
	inc hl
	res 5,(hl)
	ld hl,0d7dah
	res 3,(hl)
	xor a
	ld (0caa0h),a
	ld (0d600h),a
	ld (0d601h),a
	ld (0d602h),a
	ld hl,0d8d8h
	ld (hl),0feh
	inc hl
	ld (hl),0ffh
	ld hl,00704h
	ld bc,la001h
	jr lb0f3h
lb0bah:
	ld a,001h
	ld (0d8aah),a
	ld (0d4f0h),a
	ld a,009h
	ld (0d820h),a
	ld a,(0d88ch)
	inc a
	jr z,lb0d7h
	call 08ef8h
	ld hl,00903h
	ld c,002h
	jr lb0f1h
lb0d7h:
	ld a,005h
	ld (0d821h),a
	ld hl,00802h
	ld (0d82ah),hl
	ld a,060h
	ld (0d823h),a
	ld a,050h
	ld (0d825h),a
	ld hl,00902h
lb0efh:
	ld c,003h
lb0f1h:
	ld b,068h
lb0f3h:
	ld (0ca50h),hl
	ld a,b
	ld (0cb03h),a
	ld a,060h
	ld (0cb05h),a
	ld a,c
	ld (0cb0eh),a
	ret
lb104h:
	ld hl,0d600h
	ld bc,000ffh
	call fill_byte
	ld hl,0d7f0h
	ld bc,0000fh
	call fill_byte
	ld a,001h
	ld (0d8a9h),a
	ld (0d6b0h),a
	ld a,00ah
	ld (0d840h),a
	ld hl,00802h
	jr lb0efh
	ld a,(0cb00h)
	cp 014h
	ret z
	sub 01bh
	ret nc
	call 09961h
	call clr_slot
	xor a
	ld (0caf6h),a
	ld a,(0ca76h)
	and a
	ld a,(0d41eh)
	jr z,lb147h
	ld a,(0d449h)
lb147h:
	ld (0d4f4h),a
	ld a,(ix+000h)
	cp 003h
	jp z,k_03
	cp 004h
	jp z,k_04
	cp 005h
	jp z,k_05
lb15ch:
	ld a,(0cb00h)
	cp 014h
	ret z
	sub 01bh
	ret nc
	ld a,(ix+000h)
	cp 015h
	jr z,lb171h
	call 06b99h
	jr lb185h
lb171h:
	call 06a31h
	jr lb185h
	ld a,(0ca76h)
	and a
	ld a,(0d41eh)
	jr z,lb182h
	ld a,(0d449h)
lb182h:
	ld (0d4f4h),a
lb185h:
	call walk_ce
	xor a
	ld (0ca18h),a
	ld h,a
	ld l,a
	ld (0ca19h),hl
	ld (0d425h),a
	ld a,(0d416h)
	ld (0d426h),a
	ld a,(0ca4bh)
	ld c,a
	ld a,(0ca4ah)
	ld b,a
	cp 007h
	jr nz,lb1afh
	ld a,c
	cp 009h
	jr z,lb208h
	cp 00ch
	jr z,lb208h
lb1afh:
	ld a,b
	cp 00ah
	jr nz,lb1b9h
	ld a,c
	cp 015h
	jr z,lb208h
lb1b9h:
	ld a,b
	dec a
	jr nz,lb1c2h
	ld a,c
	cp 016h
	jr z,lb208h
lb1c2h:
	ld a,b
	cp 003h
	jr nz,lb1d7h
	ld a,c
	and a
	jr z,lb208h
	cp 005h
	jr z,lb208h
	cp 00ch
	jr z,lb208h
	cp 010h
	jr z,lb208h
lb1d7h:
	ld a,b
	cp 004h
	jr nz,lb1e1h
	ld a,c
	cp 006h
	jr z,lb208h
lb1e1h:
	ld a,b
	cp 00bh
	jr nz,lb1ebh
	ld a,c
	cp 002h
	jr z,lb208h
lb1ebh:
	ld b,002h
	ld a,(0ca76h)
	cp 002h
	jr z,lb208h
	cp 00dh
	jr z,lb208h
	cp 018h
	jr z,lb208h
	cp 02eh
	jr z,lb208h
	cp 031h
	jr z,lb208h
	cp 032h
	jr nz,lb20ah
lb208h:
	ld b,003h
lb20ah:
	ld a,b
	ld (0ca5fh),a
	call count_ce
	jp 09814h
; B214h. Of the four slots at D300h, a kind of 15h, or a kind below 10h, is kept. Any other kind is cleared for 40h bytes.
clr_slot:
	ld hl,0d300h
	ld b,004h
lb219h:
	push bc
	push hl
	ld a,(hl)
	cp 015h
	jr z,lb22ah
	cp 010h
	jr c,lb22ah
	ld bc,0003fh
	call fill_byte
lb22ah:
	pop hl
	ld bc,00040h
	add hl,bc
	pop bc
	djnz lb219h
	ret
; B233h. CAB5h masked to 3 bits selects a base count. Each live actor at CE00h that 08100h matches adds one. The total is stored at D427h.
count_ce:
	ld a,(0cab5h)
	and 007h
	ld hl,lb261h
	call add_hl_a
	ld c,(hl)
	push ix
	ld ix,0ce00h
	ld b,018h
lb247h:
	ld a,(ix+000h)
	and a
	jr z,lb253h
	call 08100h
	jr nz,lb253h
	inc c
lb253h:
	ld de,00040h
	add ix,de
	djnz lb247h
	pop ix
	ld a,c
	ld (0d427h),a
	ret
lb261h:
	inc bc
	inc bc
	inc b
	dec b
	ld b,007h
	ex af,af'
	ex af,af'
; B269h. Calls 09CA1h for each live slot of the six at D460h.
step_46:
	ld ix,0d460h
	ld b,006h
lb26fh:
	ld a,(ix+000h)
	and a
	jr z,lb27ch
	push bc
	push bc
	call 09ca1h
	pop bc
	pop bc
lb27ch:
	ld de,00010h
	add ix,de
	djnz lb26fh
	ret
; B284h. Clears D416h and D451h, steps the six D460h slots, then steps each live actor at CE00h.
walk_ce:
	push ix
	xor a
	ld (0d416h),a
	ld (0d451h),a
	call step_46
	ld ix,0ce00h
	ld b,018h
lb296h:
	ld a,(ix+000h)
	and a
	push hl
	push bc
	call nz,kind_ce
	pop bc
	pop hl
	ld de,00040h
	add ix,de
	djnz lb296h
	pop ix
	ret
; B2ABh. Masks the kind with 7Fh. Kind 0Ah jumps to k_0a, kind 0Bh sets state 7, and a kind below 10h goes to mark_lo. A kind from 10h dispatches on kind minus 10h.
kind_ce:
	and 07fh
	cp 00ah
	jp z,k_0a
	cp 00bh
	jr z,st_07
	cp 010h
	jr c,mark_lo
	sub 010h
	call dispatch_a
	defw k_ret, k_ret, k_ret, k_ret, k_ret, save_3, k_ret, k_ret, k_ret
; B2D1h. Kind 0Bh stores 7 in state.
st_07:
	ld (ix+001h),007h
	ret
; B2D6h. When phase is 0, copies frame and move to field_17 and field_16. Clears move. Sets kind bit 7 unless 806Fh returns carry-clear and 8100h returns Z. Then clears that bit, stores state 0 and wait 4, and increments D416h. Kinds 2 and 3 return; any other kind becomes 1.
mark_lo:
	ld a,(0ca5fh)
	and a
	jr nz,no_ph
	ld a,(ix+00dh)
	ld (ix+017h),a
	ld a,(ix+00ch)
	ld (ix+016h),a
no_ph:
	ld (ix+00ch),000h
	call 0806fh
	jr c,set_k7
	call 08100h
	jr z,clr_k7
set_k7:
	set 7,(ix+000h)
	ret
clr_k7:
	res 7,(ix+000h)
	ld (ix+001h),000h
	ld hl,0d416h
	inc (hl)
	ld (ix+01ch),004h
	ld a,(ix+000h)
	sub 002h
	cp 002h
	ret c
	ld (ix+000h),001h
; B317h. Returns. The kind dispatch uses this for every index except 5.
k_ret:
	ret
; B318h. Kind 0Ah stores state 4, or 5 when 8100h returns Z, and increments D416h when the second call also returns Z.
k_0a:
	call 08100h
	ld a,004h
	jr nz,st_4
	inc a
st_4:
	ld (ix+001h),a
	call 08100h
	ret nz
	ld hl,0d416h
	inc (hl)
	ret
; B32Ch. Kind 15h. When state is below 3, saves it at field_28, copies move and frame to field_16 and field_17, and stores state 3. On Z from 8100h, calls 8273h and 80F3h.
save_3:
	ld a,(ix+001h)
	cp 003h
	ret nc
	ld (ix+028h),a
	ld a,(ix+00ch)
	ld (ix+016h),a
	ld a,(ix+00dh)
	ld (ix+017h),a
	ld (ix+001h),003h
	call 08100h
	ret nz
	call 08273h
	call 080f3h
; B34Fh. Copies a 10h by 10h rectangle through lmmm. Source X is frame times 16 plus 28h and source Y is B0h. Destination is pos1 minus 8 and pos0 minus 0Fh. The page byte is C8h when vram_page is 0 and D8h otherwise.
blit_fr:
	ld a,(ix+00dh)
	add a,a
	add a,a
	add a,a
	add a,a
	add a,028h
	ld h,a
	ld l,0b0h
	ld a,(ix+005h)
	sub 008h
	ld d,a
	ld a,(ix+003h)
	sub 00fh
	ld e,a
	ld bc,01010h
	ld a,(0ca42h)
	and a
	ld a,0c8h
	jr z,page_d8
	ld a,0d8h
page_d8:
	jp lmmm
; B377h. Walks the 18h actors at CE00h. Kind 15h in state 3 is drawn by blit_fr when 8100h returns Z.
scan_15:
	ld ix,0ce00h
	ld b,018h
ce_n:
	ld a,(ix+000h)
	cp 015h
	jr nz,ce_nx
	call 08100h
	jr nz,ce_nx
	ld a,(ix+001h)
	cp 003h
	call z,blit_fr
ce_nx:
	ld de,00040h
	add ix,de
	djnz ce_n
	ret
; B399h. Kind 3. Returns when field_19 is 5. Screen 0Ch rewrites the kind. Otherwise calls 6B99h, stores 5 in field_19, and jumps to 8E2Ah with the frame shifted right by 1.
k_03:
	ld a,(ix+019h)
	cp 005h
	ret z
	ld a,(0ca4bh)
	cp 00ch
	jr z,id_0c
	call 06b99h
	ld a,005h
	ld (ix+019h),a
	ld a,(ix+001h)
	dec a
	jr z,rra_3
	ld (ix+00eh),001h
	cp 008h
	ret nz
	ld a,(ix+015h)
	ld (ix+00dh),a
rra_3:
	ld a,(ix+00dh)
	rra
	and 003h
	jp 08e2ah
id_0c:
	ld a,(ix+000h)
	and 07fh
	cp 00ah
	jr z,st_k
	sub 002h
	cp 002h
	ld a,002h
	jr c,st_k
	ld a,001h
st_k:
	ld (ix+000h),a
	jp lb15ch
; B3E3h. Kind 4. Jumps to B15Ch when CAC9h is set. Otherwise aims with HL 1504h, DE 1604h, and B 17h.
k_04:
	ld a,(0cac9h)
	and a
	jp nz,lb15ch
	ld hl,01504h
	ld de,01604h
	ld b,017h
	jr aim_k
; B3F4h. Kind 5. Jumps to B15Ch when CACAh is set. Otherwise aims with HL 1804h, DE 1A06h, and B 19h.
k_05:
	ld a,(0cacah)
	and a
	jp nz,lb15ch
	ld hl,01804h
	ld de,01a06h
	ld b,019h
; B403h. Calls 6B99h and walk_ce, stores 3 in phase, and calls 9814h. Then picks an aim state and frame from which side of the span pos0 is on.
aim_k:
	push hl
	push de
	push bc
	call 06b99h
	call walk_ce
	ld a,003h
	ld (0ca5fh),a
	call 09814h
	pop bc
	pop de
	pop hl
	ld a,(ix+007h)
	and a
	jr nz,x_b0
x_60:
	ld a,(ix+003h)
	cp 060h
	jr c,use_de
	ex de,hl
use_de:
	ld (ix+001h),h
	ld (ix+00dh),l
	jr rra_3
x_b0:
	ld a,(ix+003h)
	cp 0b0h
	jr nc,x_60
	ld (ix+001h),b
	ld (ix+00dh),002h
	jr rra_3
; B43Dh. Returns unless dir is 1. Walks rec_5 and toggles the byte at CAC9h plus the record index. A set bit jumps to 7B6Eh, and a clear bit jumps to 7B65h.
scan_cb:
	ld a,(0cb0eh)
	dec a
	ret nz
	ld hl,rec_5
rec_n:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(0ca4ah)
	cp (hl)
	jr nz,skip_5
scr_b:
	inc hl
	ld a,(hl)
	cp 0ffh
	ld b,a
	ld a,(0ca4bh)
	jr nz,id_b
	ld b,00ch
	ld a,(0ca76h)
id_b:
	cp b
	jr nz,skip_5
	inc hl
	ld a,(0cb03h)
	cp (hl)
	jr c,skip_5
	ld a,(hl)
	add a,014h
	ld b,a
	ld a,(0cb03h)
	cp b
	jr nc,skip_5
	inc hl
	ld a,(0cb05h)
	cp (hl)
	jr c,skip_5
	ld a,(hl)
	add a,010h
	ld b,a
	ld a,(0cb05h)
	cp b
	jr nc,skip_5
	inc hl
	ld e,(hl)
	pop hl
	ld hl,0cac9h
	ld d,000h
	add hl,de
	ld a,(hl)
	xor 001h
	ld (hl),a
	push af
	call 06c33h
	pop af
	jp z,07b65h
	jp 07b6eh
skip_5:
	pop hl
	ld a,005h
	call add_hl_a
	jr rec_n
rec_5:
	defb 003h, 000h, 0a4h, 047h, 000h
	defb 003h, 010h, 0a4h, 0a7h, 001h
	defb 003h, 0ffh, 044h, 087h, 002h
	defb 004h, 00eh, 064h, 010h, 004h
	defb 0ffh
; B4B9h. Returns when gfx_id, CA65h, or phase is set, or when active_id is 2. Walks rec_4. A match stores the record word and continues at got_4.
gate_e2:
	xor a
	ld (0e230h),a
	ld a,(0ca76h)
	or a
	ret nz
	ld a,(0ca65h)
	or a
	ret nz
	ld a,(0ca5fh)
	or a
	ret nz
	ld a,(0cb21h)
	cp 002h
	ret z
	ld hl,rec_4
rec_n4:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call hit_4
	pop hl
	ld a,(0e230h)
	or a
	jr nz,got_4
	ld de,00004h
	add hl,de
	jr rec_n4
; B4EAh. Returns unless the record matches pager_index and screen_id. Stores the record's word and increments E230h.
hit_4:
	ld a,(0ca4ah)
	cp (hl)
	ret nz
	inc hl
	ld a,(0ca4bh)
	cp (hl)
	ret nz
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,0e230h
	inc (hl)
	ret
rec_4:
	defb 003h, 003h, 068h, 050h
	defb 003h, 004h, 078h, 070h
	defb 003h, 013h, 068h, 070h
	defb 004h, 00bh, 068h, 050h
	defb 00ah, 009h, 048h, 050h
	defb 00ah, 00ah, 048h, 030h
	defb 00ch, 006h, 048h, 040h
	defb 0ffh
got_4:
	call arm_e2
	call copy_sq
	call show_sq
	jp 06af6h
; B527h. Fills the six bytes at E231h from the matched word, with a count of 2.
arm_e2:
	ld hl,0e231h
	xor a
	ld (hl),a
	inc hl
	ld (hl),002h
	inc hl
	ld (hl),e
	inc hl
	ld (hl),d
	inc hl
	ld (hl),004h
	inc hl
	ld (hl),a
	ret
; B539h. Copies the square onto the other page. The side is 62h, or C4h with Y forced to 18h when the pager is 0Ch. The origin is the matched point minus 30h.
copy_sq:
	ld a,(0e233h)
	sub 030h
	ld l,a
	ld a,(0e234h)
	sub 030h
	ld h,a
	ld b,062h
	ld c,b
	ld a,(0ca4ah)
	cp 00ch
	jr nz,wide_c
	ld c,0c4h
	ld l,018h
wide_c:
	ld d,h
	ld e,l
	jp hmmm_to_other
; B558h. Returns when gfx_id, CA65h, or DFE8h is set, or when E230h is clear. Steps the square, and hides it when phase is set or the player is inside it.
run_e2:
	ld a,(0ca76h)
	or a
	ret nz
	ld a,(0ca65h)
	or a
	ret nz
	ld a,(0dfe8h)
	or a
	ret nz
	ld a,(0e230h)
	or a
	ret z
	ld hl,0e236h
	ld a,(hl)
	or a
	jr nz,clr_rad
	ld a,(0cb21h)
	cp 002h
	ret z
	ld a,(0ca73h)
	or a
	jr nz,dec_74
	call step_e2
	jp near_pl
clr_rad:
	ld (hl),000h
	jr copy_sq
dec_74:
	ld hl,0ca74h
	dec (hl)
	ret nz
	ld a,030h
	ld (0e235h),a
	call hide_sq
	xor a
	ld (0ca73h),a
	ld (0e230h),a
	call 07b76h
	jp 08f00h
; B5A3h. Advances the radius in E235h and the state in E231h. Pager 0Ch flips the X byte at E233h.
step_e2:
	ld a,(0e231h)
	dec a
	jr z,st_1
	dec a
	jr z,st_2b
	ld hl,0e232h
	dec (hl)
	ret nz
	ld (hl),002h
	ld a,(0e235h)
	add a,008h
	ld (0e235h),a
	cp 031h
	jr nc,rad_31
	jr show_sq
rad_31:
	ld a,004h
	ld (0e235h),a
	ld hl,0e231h
	inc (hl)
	ret
st_1:
	ld hl,0e232h
	dec (hl)
	ret nz
	ld (hl),002h
	ld a,(0e235h)
	add a,008h
	ld (0e235h),a
	cp 031h
	jr nc,st_2
	jr hide_sq
st_2:
	call rad_31
	ld a,030h
	ld (0e232h),a
	ld a,(0ca4ah)
	cp 00ch
	ret nz
	ld a,(0e233h)
	xor 0c0h
	ld (0e233h),a
	ret
st_2b:
	ld hl,0e232h
	ld a,(0ca4ah)
	cp 00ch
	jr z,no_dec
	dec (hl)
	ret nz
no_dec:
	ld (hl),002h
	xor a
	ld (0e231h),a
	call show_sq
	jp 06af6h
; B60Fh. Copies the square back from the other page. The side is twice the radius plus 2.
hide_sq:
	call box_xy
	ld d,h
	ld e,l
	ld a,b
	add a,a
	add a,002h
	ld b,a
	ld c,a
	jp hmmm_from_other
; B61Dh. Draws the square with rect. The side is twice the radius, and the page byte is vram_page.
show_sq:
	call box_xy
	ld a,b
	add a,a
	ld d,a
	ld e,a
	ld c,00ah
	ld a,(0ca42h)
	jp rect
; B62Ch. Returns the square's top-left in HL. X and Y are E233h and E234h minus the radius in E235h.
box_xy:
	ld a,(0e235h)
	ld b,a
	ld a,(0e233h)
	sub b
	ld l,a
	ld a,(0e234h)
	sub b
	ld h,a
	ret
hide_z:
	ld a,030h
	ld (0e235h),a
	call hide_sq
	xor a
	ld (0e230h),a
	ret
; B648h. Hides the square when phase is set or E231h is 2. Otherwise tests the player, then the CB80h actor, against the radius.
near_pl:
	ld a,(0ca5fh)
	or a
	jr nz,hide_z
	ld a,(0e231h)
	cp 002h
	ret z
	call near_cb
	ld a,(0ca73h)
	or a
	ret nz
	call rad_e2
	ld c,a
	ld a,(0cb03h)
	sub 008h
	ld e,a
	ld a,(0cb05h)
	ld d,a
	ld a,(0e233h)
	sub e
	jr nc,abs_x
	neg
abs_x:
	cp c
	ret nc
	ld a,(0e234h)
	sub d
	jr nc,abs_y
	neg
abs_y:
	cp c
	ret nc
mark_73:
	ld hl,0ca73h
	ld (hl),001h
	inc hl
	ld (hl),004h
	ret
; B687h. When the actor at CB80h has kind 8 or 6, marks CA73h if that actor is inside the radius.
near_cb:
	ld a,(0cb80h)
	cp 008h
	jr z,cb_ok
	cp 006h
	ret nz
cb_ok:
	call rad_e2
	ld c,a
	ld hl,0cb83h
	ld a,(hl)
	sub 008h
	ld e,a
	inc hl
	inc hl
	ld a,(hl)
	add a,010h
	ld d,a
	ld a,(0e233h)
	sub e
	jr nc,abs_cx
	neg
abs_cx:
	cp c
	ret nc
	ld a,(0e234h)
	sub d
	jr nc,abs_cy
	neg
abs_cy:
	cp c
	ret nc
	jr mark_73
; B6B8h. Returns 30h when E231h is 1, and the radius in E235h otherwise.
rad_e2:
	ld a,(0e231h)
	dec a
	ld a,030h
	ret z
	ld a,(0e235h)
	ret
; B6C3h. Clears CA68h and D7E2h bit 1, then clears the E280h block. Pager 3, gfx_id 0Dh, and gfx_id 31h each arm a list and set that bit.
arm_68:
	xor a
	ld (0ca68h),a
	ld hl,0d7e2h
	res 1,(hl)
	call clr_e28
	ld a,(0ca5fh)
	or a
	ret nz
	ld a,(0ca76h)
	or a
	jr nz,id_31
	ld a,(0ca4ah)
	ld hl,la512h
	cp 003h
	ret nz
set_b1:
	call 0876bh
	ld hl,0d7e2h
	set 1,(hl)
	jr walk_e28
id_31:
	cp 00dh
	ld hl,dec_2e+3
	jr z,set_b1
	cp 031h
	ret nz
	ld a,(0ca51h)
	cp 007h
	ret z
	cp 006h
	ld hl,la525h
	jr z,set_b1
	ld hl,la52ch
	jr set_b1
; B709h. Clears 40h bytes at E280h.
clr_e28:
	ld hl,0e280h
	ld bc,0003fh
	jp fill_byte
; B712h. Returns unless active_id is 1. Draws each live slot at E280h.
walk_e28:
	ld a,(0cb21h)
	dec a
	ret nz
	ld ix,0e280h
	ld b,008h
slot_8:
	ld a,(ix+000h)
	or a
	ret z
	push bc
	call draw_ln
	pop bc
	ld de,00008h
	add ix,de
	djnz slot_8
	ret
; B72Fh. Saves the slot's rectangle on the other page, then draws it with line_y when byte 5 is at least 3 and with line_x otherwise.
draw_ln:
	call span_ln
	call hmmm_to_other
	ld l,(ix+003h)
	ld h,(ix+004h)
	ld c,00ah
	ld a,(ix+005h)
	cp 003h
	ld b,a
	ld a,(0ca42h)
	jp nc,line_y
	ld b,(ix+006h)
	jp line_x
; B74Fh. Returns the slot's origin in HL and DE and its size in BC.
span_ln:
	ld l,(ix+003h)
	ld h,(ix+004h)
	ld c,(ix+005h)
	inc c
	ld b,(ix+006h)
	inc b
	inc b
	ld e,l
	ld d,h
	ret
; B761h. Returns when CA68h is clear. While phase is 0, counts CA69h down, cycles CA6Ah, and redraws the lines.
tick_68:
	ld a,(0ca68h)
	or a
	ret z
	ld a,(0ca5fh)
	or a
	jr nz,ph_68
	call step_ln
	ld hl,0ca69h
	dec (hl)
	ret nz
	ld (hl),020h
	call wipe_ln
	call clr_e28
	call cyc_6a
	ld hl,0ca6bh
	call add_hl_a
	ld a,(hl)
	call 08777h
	jp walk_e28
; B78Ch. Increments CA6Ah and keeps the low 2 bits.
cyc_6a:
	ld hl,0ca6ah
	ld a,(hl)
	inc a
	and 003h
	ld (hl),a
	ret
ph_68:
	call wipe_ln
	call clr_e28
	xor a
	ld (0ca68h),a
	ld hl,0ca69h
	ld (hl),001h
	ret
; B7A5h. Copies each live E280h slot back from the other page.
wipe_ln:
	ld a,(0cb21h)
	dec a
	ret nz
	ld ix,0e280h
	ld b,008h
wipe_n:
	ld a,(ix+000h)
	or a
	ret z
	push bc
	call span_ln
	call hmmm_from_other
	pop bc
	ld de,00008h
	add ix,de
	djnz wipe_n
	ret
; B7C5h. Returns when phase or CA41h is set. Steps each live E280h slot and tests it against the player.
step_ln:
	ld a,(0ca5fh)
	or a
	ret nz
	ld a,(0ca41h)
	or a
	ret nz
	ld ix,0e280h
	ld b,008h
step_n:
	ld a,(0ca5fh)
	or a
	ret nz
	ld a,(ix+000h)
	or a
	ret z
	push bc
	call ov_ce
	call box_cb
	pop bc
	ld de,00008h
	add ix,de
	djnz step_n
	ret
; B7EFh. When the actor at CB80h has kind 8 or 6, tests that actor's box against the slot.
box_cb:
	ld a,(0cb80h)
	cp 008h
	jr z,cb_86
	cp 006h
	ret nz
cb_86:
	ld hl,0cb83h
	ld a,(hl)
	inc hl
	inc hl
	add a,010h
	ld e,a
	ld a,(hl)
	add a,010h
	ld d,a
	ld b,010h
	ld c,010h
	jr box_wh
; B80Ch. Tests the player's box, or the box passed in DE and BC, against the slot. A hit calls 7B76h and jumps to 8F00h.
ov_ce:
	ld a,(0cb05h)
	add a,006h
	ld d,a
	ld a,(0cb03h)
	ld e,a
	ld b,00ch
box_c:
	ld c,018h
box_wh:
	ld l,(ix+003h)
	ld h,(ix+004h)
	ld a,e
	cp l
	ret c
	ld a,d
	cp h
	ret c
	ld a,l
	add a,(ix+005h)
	ld l,a
	ld a,h
	add a,(ix+006h)
	ld h,a
	ld a,d
	sub b
	ld d,a
	ld a,e
	sub c
	ld e,a
	ld a,l
	cp e
	ret c
	ld a,h
	cp d
	ret c
	call 07b76h
	jp 08f00h
; B842h. Returns the frame byte for this kind. Kind 15h reads fr_15, kind 10h returns FFh, kind 0Bh reads fr_0b, kind 0Ah reads fr_0a, and any other kind reads fr_lo.
byte_fr:
	ld a,(ix+000h)
	and 07fh
	ld hl,fr_15
	cp 015h
	jr z,fr_a
	cp 010h
	jr z,fr_ff
	ld hl,fr_0b
	cp 00bh
	jr z,fr_a
	ld hl,fr_0a
	cp 00ah
	jr z,fr_a
	ld hl,fr_lo
fr_a:
	ld a,(ix+00dh)
	call add_hl_a
	ld a,(hl)
	ret
fr_ff:
	ld a,0ffh
	ret
fr_lo:
	defb 006h, 006h, 002h, 002h, 004h, 004h, 000h, 000h
	defb 005h, 007h, 001h, 003h, 003h, 005h, 007h, 001h
fr_0b:
	defb 006h, 006h, 002h, 002h, 004h, 005h, 003h
fr_0a:
	defb 0ffh, 002h, 003h, 002h, 001h, 0ffh
fr_15:
	defb 000h, 001h, 002h, 003h
; B88Fh. Wraps pos0 and pos1 at the edges and steps cell0 or cell1. Kind 14h uses the limits 0 and C0h.
wrap_ce:
	ld a,(ix+000h)
	ld d,a
	cp 014h
	ld b,002h
	jr z,x_ok
	ld b,010h
x_ok:
	ld a,(ix+003h)
	cp b
	jr c,x_lo
	cp 0c0h
	jr nc,x_hi
	ld a,(ix+000h)
	cp 014h
	ld bc,009b9h
	jr nz,y_lim
	ld bc,002c0h
y_lim:
	ld a,(ix+005h)
	cp b
	jr c,y_hi
	cp c
	ret c
	ld a,d
	cp 014h
	jr nz,y_z
	ld b,000h
y_z:
	ld (ix+005h),b
	ld (ix+004h),000h
	inc (ix+00bh)
	jr bumped
y_hi:
	ld (ix+005h),c
	ld (ix+004h),000h
	dec (ix+00bh)
	jr bumped
x_hi:
	ld a,d
	cp 014h
	jr nz,x_z
	ld b,000h
x_z:
	ld (ix+003h),b
	ld (ix+002h),000h
	dec (ix+00ah)
	jr bumped
x_lo:
	ld (ix+003h),0c0h
	ld (ix+002h),000h
	inc (ix+00ah)
bumped:
	call 08273h
	ld a,(de)
	and a
	jr z,none_z
	ld b,012h
clr_n:
	ld a,(de)
	push bc
	push de
	call clr_one
	pop de
	xor a
	ld (de),a
	inc e
	pop bc
	djnz clr_n
	or a
	ret
; B90Fh. A of 0 returns. Otherwise clears one D400h byte and writes E0h at the matching DC28h slot.
clr_one:
	and a
	ret z
	dec a
	ld b,a
	ld hl,0d400h
	call add_hl_a
	xor a
	ld (hl),a
	ld a,b
	add a,a
	add a,a
	ld hl,0dc28h
	call add_hl_a
	ld (hl),0e0h
	ret
none_z:
	call 08100h
	jr nz,or_clr
	call 081bfh
or_clr:
	or a
	ret
; B931h. Returns carry when IX is below D300h. When phase is set, returns carry if a D500h slot in state 2 overlaps IX.
near_50:
	push ix
	pop hl
	ld de,0d300h
	call DCOMPR
	ccf
	ret nc
	ld a,(0ca5fh)
	and a
	ret z
	ld iy,0d500h
	ld b,008h
d5_n:
	ld a,(iy+000h)
	and a
	jr z,d5_nx
	ld a,(iy+001h)
	cp 002h
	jr nz,d5_nx
	ld d,(iy+003h)
	ld e,(iy+002h)
	call hit_d5
	ret c
d5_nx:
	ld de,00010h
	add iy,de
	djnz d5_n
	or a
	ret
; B967h. The slot kind selects a byte from idx_d5. Kind 1 reads the first byte. That byte picks the overlap test.
hit_d5:
	ld a,(iy+000h)
	ld hl,idx_d5-1
	call add_hl_a
	ld a,(hl)
	call dispatch_a
	defw hit_y0, hit_x4, hit_x18, hit_d12
idx_d5:
	defb 000h, 001h, 002h, 003h, 000h, 001h, 000h, 001h
	defb 000h, 000h, 000h, 000h, 000h, 001h, 001h, 001h
	defb 000h, 000h, 000h, 001h, 000h
; B991h. Returns carry when IX is within 8 pixels in X and within 20h in Y of the slot, after the slot's bytes 7 and 8.
hit_y0:
	ld a,e
	add a,(iy+007h)
	sub (ix+003h)
	cp 008h
	ret nc
y_20:
	ld a,d
	add a,(iy+008h)
	sub (ix+005h)
	cp 020h
	ret
; B9A5h. Same Y test as hit_y0. X is E plus 4, negated, and within 8.
hit_x4:
	ld a,e
	add a,004h
	sub (ix+003h)
	neg
	cp 008h
	ret nc
	jr y_20
; B9B2h. Returns carry when X, from E plus 18h negated, is within 20h and Y, from D negated, is within 0Ch.
hit_x18:
	ld a,e
	add a,018h
	sub (ix+003h)
	neg
	cp 020h
	ret nc
	ld a,d
	sub (ix+005h)
	neg
	cp 00ch
	ret
; B9C6h. Returns carry when X, from E plus 18h negated, is within 20h and Y, from D minus 0Ch negated, is within 0Ch.
hit_d12:
	ld a,e
	add a,018h
	sub (ix+003h)
	neg
	cp 020h
	ret nc
	ld a,d
	sub 00ch
	sub (ix+005h)
	neg
	cp 00ch
	ret
; B9DCh. Returns carry when field_1b does not match the gate from gfx_id, CA65h, and CA77h. Kind 9 returns carry unless gfx_id is 0 or 18h.
gate_1b:
	ld a,(0ca76h)
	ld b,a
	cp 018h
	jr z,id_18
	and a
	jr z,id_18
	ld a,(ix+000h)
	and 07fh
	cp 009h
	jr z,carry_1
id_18:
	ld a,b
	and a
	ld c,001h
	jr nz,sub_c
	ld a,(0ca65h)
	and a
	ld c,002h
	jr nz,sub_c
	ld a,(0ca77h)
	and a
	ld c,003h
	jr nz,sub_c
	ld a,(ix+01bh)
	and a
	ret z
	scf
	ret
sub_c:
	ld a,(ix+01bh)
	sub c
	jr z,ok_1b
carry_1:
	scf
	ret
ok_1b:
	or a
	ret
; BA17h. Clears up to 12h slots from DE. Each byte selects a D400h entry and writes E0h at the matching DC28h slot.
clr_12:
	ld b,012h
clr_n2:
	ld a,(de)
	and a
	ret z
	dec a
	ld c,a
	add a,a
	add a,a
	ld hl,0dc28h
	call add_hl_a
	ld (hl),0e0h
	ld hl,0d400h
	ld a,c
	call add_hl_a
	xor a
	ld (hl),a
	ld (de),a
	inc de
	djnz clr_n2
	ret
; BA36h. Adds dpos0 into the pos0 word when bit 0 of A was set, then adds dpos1 into the pos1 word when the next bit was set.
add_dxy:
	rra
	jr nc,y_bit
	ld l,(ix+002h)
	ld h,(ix+003h)
	ld e,(ix+006h)
	ld d,(ix+007h)
	add hl,de
	ld (ix+002h),l
	ld (ix+003h),h
y_bit:
	rra
	ret nc
	ld l,(ix+004h)
	ld h,(ix+005h)
	ld e,(ix+008h)
	ld d,(ix+009h)
	add hl,de
	ld (ix+004h),l
	ld (ix+005h),h
	ret
; BA62h. Returns unless gfx_id is 2 and CAF6h is 1 or 2. Value 1 waits on word_f7, stores 0B4h at CAF7h, and jumps to 6BE4h. Value 2 waits on word_f7, stores 1 at D443h, and jumps to 6ABFh.
tick_f6:
	ld a,(0ca76h)
	cp 002h
	ret nz
	ld hl,0caf6h
	ld a,(hl)
	and a
	ret z
	dec a
	jr z,f6_1
	dec a
	jr z,f6_2
	ret
f6_1:
	call word_f7
	ret nz
	inc (hl)
	ld bc,000b4h
	ld (0caf7h),bc
	jp 06be4h
f6_2:
	call word_f7
	ret nz
	ld a,001h
	ld (0d443h),a
	inc (hl)
	jp 06abfh
; BA91h. Returns Z when the word at CAF7h is 0.
word_f7:
	ld bc,(0caf7h)
	ld a,b
	or c
	ret
; BA98h. Clears E900h and the C7C0h block, packs the C800h bytes into E900h, and copies the packed rows to C900h.
pack_c7:
	ld hl,0e900h
	ld bc,004ffh
	call fill_byte
	ld hl,0c7c0h
	ld bc,0023fh
	call fill_byte
	ld a,(0ca03h)
	ld (0c7c1h),a
	call pack_rl
	ld hl,(0d8e5h)
	ld de,0c804h
	or a
	sbc hl,de
	ld a,l
	inc a
	ld (0c7c0h),a
	call put_sum
	ld hl,0c800h
	ld a,(0c7c1h)
	ld (hl),a
	inc hl
	ld de,(0c7c2h)
	ld (hl),d
	inc hl
	ld (hl),e
	inc hl
	ld a,(0c7c0h)
	ld (hl),a
	call add_c8
	ld a,(0c7c0h)
	add a,004h
	ld c,a
	ld de,0c800h
	ld hl,0e900h
bit_8:
	ld b,008h
	ld a,(de)
rl_n:
	rl a
	rl (hl)
	inc hl
	djnz rl_n
	inc de
	dec c
	jr nz,bit_8
	ld (hl),0ffh
	ld de,0e900h
	ld hl,0c900h
row_6:
	ld b,006h
rr_n:
	ld a,(de)
	inc a
	jr z,pad_z
	ld a,(de)
	rra
	rl (hl)
	inc de
	djnz rr_n
	inc hl
	jr row_6
pad_z:
	ld a,b
	cp 006h
	jr z,put_ff
pad_n:
	or a
	rl (hl)
	djnz pad_n
	inc hl
put_ff:
	ld (hl),0ffh
	jp walk_c9
; BB1Dh. Adds the saved tick and eight times the remaining count into each byte at C804h.
add_c8:
	ld hl,0c804h
	ld a,(0c7c0h)
	ld b,a
add_n:
	ld a,b
	add a,a
	add a,a
	add a,a
	ld c,a
	ld a,(0c7c1h)
	add a,c
	add a,(hl)
	ld (hl),a
	inc hl
	djnz add_n
	ret
; BB33h. Stores the sum_c8 word at C7C2h.
put_sum:
	call sum_c8
	ld (0c7c2h),hl
	ret
; BB3Ah. Returns a checksum of the C804h bytes in HL.
sum_c8:
	ld hl,0c804h
	ld a,(0c7c0h)
	ld b,a
	push hl
	push bc
	xor a
sum0:
	add a,(hl)
	inc hl
	djnz sum0
	pop bc
	pop hl
	push hl
	push bc
sum1:
	add a,(hl)
	inc hl
	dec b
	jr z,sum1e
	inc hl
	djnz sum1
sum1e:
	ld d,a
	pop bc
	pop hl
	inc hl
	push hl
	push bc
	xor a
sum2:
	add a,(hl)
	inc hl
	dec b
	jr z,sum2e
	inc hl
	dec b
	jr z,sum2e
	inc hl
	djnz sum2
sum2e:
	pop bc
	pop hl
sum3:
	add a,(hl)
	inc hl
	dec b
	jr z,sum3e
	inc hl
	dec b
	jr z,sum3e
	inc hl
	dec b
	jr z,sum3e
	inc hl
	djnz sum3
sum3e:
	ld e,a
	ex de,hl
	ret
nib_l:
	ld a,(hl)
	sub 010h
	jr nc,put_hl
	add a,0b0h
	jr put_hl
nib_r:
	ld a,(hl)
	add a,010h
	cp 0b0h
	jr c,put_hl
	sub 0b0h
	jr put_hl
nib_d:
	ld a,(hl)
	ld c,a
	and 0f0h
	ld b,a
	ld a,c
	dec a
	and 00fh
	or b
	jr put_hl
nib_u:
	ld a,(hl)
	ld c,a
	and 0f0h
	ld b,a
	ld a,c
	inc a
	and 00fh
	or b
put_hl:
	ld (hl),a
; BBA7h. Draws 0Bh bars from (12h, 44h) and the marker for the byte at C7C4h.
bars_b:
	ld d,00bh
	ld hl,01244h
	ld bc,09c09h
bar_n:
	ld a,(0ca42h)
	call hline
	ld a,l
	add a,00ch
	ld l,a
	dec d
	jr nz,bar_n
	ld de,04412h
	ld a,(0c7c4h)
	call xy_nib
	ld bc,0080ah
	ld a,(0ca42h)
	jp line_x
; BBCEh. Turns the byte in A into a point. D and E are the base. The high nibble sets X and the low nibbles set Y.
xy_nib:
	ld c,a
	and 0f0h
	rrca
	ld b,a
	rrca
	add a,b
	add a,d
	ld l,a
	ld a,c
	and 003h
	ld b,a
	add a,a
	add a,a
	add a,a
	add a,b
	ld b,a
	ld a,c
	and 00ch
	add a,a
	ld c,a
	add a,a
	add a,a
	add a,c
	add a,b
	add a,e
	ld h,a
	ret
; BBECh. Steps the byte at C7C4h from input_edge. Return in func_edge redraws through keep_40, then pick_7e chooses the tile.
step_c7:
	ld hl,0c7c4h
	ld a,(0ca07h)
	rra
	jr c,nib_l
	rra
	jr c,nib_r
	rra
	jr c,nib_d
	rra
	jr c,nib_u
	rra
	jr c,b_78
	ld a,(0ca09h)
	and 020h
	jp nz,keep_40
	call pick_7e
	and a
	ret z
	ld hl,0c7c4h
	ld de,0c900h
	ld b,a
	inc a
	jr nz,put_b
	ld a,(hl)
	dec a
	cp 0ffh
	jr nz,dec_af
	ld a,0afh
dec_af:
	call add_de_a
	ld a,(de)
	ld c,a
	sub 005h
	cp 00fh
	jr nc,sub_19
	ld a,04eh
	jr add_b
sub_19:
	ld a,c
	sub 019h
	cp 005h
	ret nc
	ld a,049h
add_b:
	add a,c
	ld b,a
	dec (hl)
	ld a,(hl)
	cp 0ffh
	jr nz,put_b
	ld (hl),0afh
	jr put_b
b_78:
	ld b,078h
put_b:
	ld a,(hl)
	push af
	inc (hl)
	ld a,(hl)
	cp 0b0h
	jr c,wrap_0
	ld (hl),000h
wrap_0:
	pop af
	ld hl,0c900h
	call add_hl_a
	ld a,b
	cp 051h
	jr c,sub_2
	sub 002h
sub_2:
	sub 025h
	ld (hl),a
	call bars_b
	ld de,03c12h
	ld a,(0c7c4h)
	dec a
	cp 0ffh
	jr nz,y_af
	ld a,0afh
y_af:
	push af
	call xy_nib
	ex de,hl
	pop af
	ld hl,0c900h
	call add_hl_a
	jp tile_c9
; BC7Fh. Draws each C900h byte as an 8 by 8 tile. FFh ends the list, and the column wraps every 10h entries.
walk_c9:
	ld hl,0c900h
	ld c,000h
	ld de,0123ch
cell_n:
	ld a,(hl)
	inc a
	ret z
	push bc
	push de
	push hl
	call tile_c9
	pop hl
	pop de
	pop bc
	inc c
	ld a,c
	cp 010h
	jr nc,row_10
	and 003h
	ld a,009h
	jr nz,d_9
	ld a,00dh
d_9:
	add a,d
	ld d,a
	jr next_c
row_10:
	ld c,000h
	ld d,012h
	ld a,e
	add a,00ch
	ld e,a
next_c:
	inc hl
	jr cell_n
; BCB0h. Copies an 8 by 8 from (50h, 60h), then the tile id plus 25h from page 3. vram_page selects the logical operation.
tile_c9:
	push hl
	push de
	ld hl,05060h
	ld bc,00808h
	ld a,(0ca42h)
	and a
	ld a,0c0h
	jr z,op_d0
	ld a,0d0h
op_d0:
	call lmmm
	pop de
	pop hl
	ld a,(hl)
	add a,025h
	cp 051h
	jr c,id_51
	add a,002h
id_51:
	jp lmmm8_page3
; BCD3h. Keeps the C900h bytes that are below 40h. When the packed form still matches, unpacks C804h to C700h. Otherwise draws the failure list.
keep_40:
	call len_c9
	jr c,show_3f
	ld de,0c900h
	ld hl,0e900h
	ld c,000h
keep_n:
	ld a,(de)
	inc a
	jr z,kept
	ld a,(de)
	cp 040h
	jr nc,skip_n
	ld (hl),a
	inc hl
	inc c
skip_n:
	inc de
	jr keep_n
kept:
	ld (hl),0ffh
	inc c
	ld b,000h
	ld hl,0e900h
	ld de,0c900h
	ldir
	ld hl,0e900h
	ld bc,004ffh
	call fill_byte
	call bits_c9
	call load_c8
	call cmp_c8
	jr nz,show_3f
	ld a,001h
	ld (0c3a1h),a
	ld de,0c804h
	ld hl,0c700h
	jp unpack
; BD1Eh. Calls stub_3f, stores 2 at C3A1h, and draws list_35.
show_3f:
	call stub_3f
	ld a,002h
	ld (0c3a1h),a
	ld hl,03074h
	ld bc,06010h
	call 0603ch
	ld hl,list_35
	jp list_lmmm
list_35:
	defb 034h, 078h, 0c3h, 08ch, 0abh, 0ebh, 0bch
	defb 053h, 035h, 053h, 026h, 043h, 031h, 0ffh
; BD43h. Counts bytes at C900h until FFh. Returns carry when the count is below 4.
len_c9:
	ld hl,0c900h
	ld c,000h
cnt_n:
	ld a,(hl)
	inc a
	jr z,cnt_4
	inc hl
	inc c
	jr cnt_n
cnt_4:
	ld a,c
	cp 004h
	ret
; BD54h. Packs the C900h bytes into bits at E900h, then expands those bits into C800h.
bits_c9:
	ld de,0c900h
	ld hl,0e900h
	ld c,000h
rl6:
	ld a,(de)
	inc a
	jr z,rr_go
	ld a,(de)
	rla
	rla
	ld b,006h
rl_b:
	rla
	rl (hl)
	inc hl
	djnz rl_b
	inc de
	jr rl6
rr_go:
	ld (hl),0ffh
	ld de,0e900h
	ld hl,0c800h
rr8:
	ld b,008h
rr_b:
	ld a,(de)
	inc a
	jr z,pad8
	ld a,(de)
	rra
	rl (hl)
	inc de
	djnz rr_b
	inc hl
	jr rr8
pad8:
	ld a,b
	cp 008h
	ret z
pad_b:
	or a
	rl (hl)
	djnz pad_b
	ret
; BD90h. Reloads C7C0h, C7C1h, and C7C2h from C800h and subtracts them back out of the following bytes.
load_c8:
	ld hl,0c800h
	ld a,(hl)
	ld (0c7c1h),a
	inc hl
	ld d,(hl)
	inc hl
	ld e,(hl)
	ld (0c7c2h),de
	inc hl
	ld a,(hl)
	ld (0c7c0h),a
	inc hl
	ld b,a
sub_n:
	ld a,b
	add a,a
	add a,a
	add a,a
	ld c,a
	ld a,(0c7c1h)
	add a,c
	ld c,a
	ld a,(hl)
	sub c
	ld (hl),a
	inc hl
	djnz sub_n
	ret
; BDB7h. Compares the sum_c8 word with the word at C7C2h.
cmp_c8:
	call sum_c8
	ld de,(0c7c2h)
	jp DCOMPR
; BDC1h. Scans C7E0h for a set bit and returns the byte from tab_f7 or tab_27. FCAD of 0 selects tab_27.
pick_7e:
	ld hl,0c7e0h
	ld bc,00600h
z_n:
	ld a,(hl)
	and a
	jr nz,bit_b
	inc hl
	inc c
	djnz z_n
	xor a
	ret
bit_b:
	ld b,a
	ld a,(0fcadh)
	and a
	ld hl,tab_27
	jr z,use_t
	ld hl,tab_f7
use_t:
	ld a,c
	add a,a
	add a,a
	add a,a
	call add_hl_a
	ld a,b
	ld bc,00800h
bit_i:
	rla
	jr c,got_b
	inc c
	djnz bit_i
	xor a
	ret
got_b:
	ld a,c
	call add_hl_a
	ld a,(hl)
	ret
tab_f7:
	defb 048h, 029h, 028h, 027h, 025h, 040h, 03bh, 050h
	defb 04eh, 000h, 0ffh, 000h, 041h, 042h, 04ah, 049h
	defb 02eh, 035h, 04fh, 046h, 04dh, 03ch, 045h, 02dh
	defb 043h, 03ah, 02ch, 02bh, 03eh, 026h, 030h, 033h
	defb 031h, 034h, 032h, 04bh, 044h, 047h, 04ch, 03dh
	defb 036h, 000h, 02fh, 037h, 03fh, 039h, 02ah, 038h
tab_27:
	defb 03ah, 039h, 029h, 028h, 027h, 026h, 025h, 03dh
	defb 047h, 04fh, 04eh, 04dh, 04ch, 04bh, 03ch, 03bh
	defb 038h, 02fh, 000h, 000h, 050h, 04ah, 000h, 0ffh
	defb 044h, 040h, 043h, 033h, 032h, 02ch, 031h, 036h
	defb 02dh, 02ah, 042h, 041h, 048h, 049h, 046h, 045h
	defb 034h, 03eh, 035h, 02bh, 037h, 03fh, 02eh, 030h
; BE57h. Packs the bytes at C700h into runs at C804h and stores the end pointer at D8E5h.
pack_rl:
	ld hl,0d8e0h
	ld bc,00006h
	call fill_byte
	ld hl,0c700h
	ld de,0c773h
	ld (0d8e3h),de
	ld de,0c804h
run_n:
	ld a,081h
	ld (0d8e0h),a
	ld c,(hl)
	ld (0d8e1h),de
	inc de
	ld a,c
	ld (de),a
	inc hl
	inc de
	call span_e3
	jp z,st_0
	ld a,c
	cp (hl)
	jr z,run_2
	ld a,001h
	ld (0d8e0h),a
run_1:
	ld c,(hl)
	inc hl
	ld a,c
	ld (de),a
	inc de
	call span_e3
	jp z,end_80
	cp (hl)
	jr nz,run_inc
	inc hl
	call span_e3
	jr z,last_b
	cp (hl)
	dec hl
	jr nz,run_inc
mark_80:
	dec hl
	dec de
	push hl
	ld hl,(0d8e1h)
	ld a,(0d8e0h)
	set 7,a
	ld (hl),a
	pop hl
	ld (0d8e1h),de
	jr run_n
run_inc:
	ld a,(0d8e0h)
	cp 07fh
	jr z,mark_80
	inc a
	ld (0d8e0h),a
	jr run_1
run_2:
	ld a,002h
	ld (0d8e0h),a
run_eq:
	inc hl
	call span_e3
	jr z,st_0
	ld a,c
	cp (hl)
	jr z,run_7f
store_n:
	ld de,(0d8e1h)
	ld a,(0d8e0h)
	ld (de),a
	inc de
	inc de
	ld (0d8e1h),de
	jp run_n
run_7f:
	ld a,(0d8e0h)
	cp 07fh
	jr z,store_n
	inc a
	ld (0d8e0h),a
	jr run_eq
; BEF0h. Compares HL with the end word at D8E3h.
span_e3:
	push hl
	push de
	ld de,(0d8e3h)
	and a
	sbc hl,de
	pop de
	pop hl
	ret
last_b:
	dec hl
	ld a,(hl)
	ld (de),a
	inc de
	ld a,(0d8e0h)
	inc a
	ld (0d8e0h),a
end_80:
	ld a,(0d8e0h)
	inc a
	set 7,a
	cp 080h
	jr nz,st_80
	ld hl,(0d8e1h)
	ld (hl),0ffh
	ex de,hl
	dec hl
	ld a,(hl)
	ld (hl),081h
	inc hl
	ld (hl),a
	inc hl
	ld (hl),000h
	ex de,hl
	ld a,081h
	jr st_de
st_80:
	ld (0d8e0h),a
st_0:
	xor a
	ld (de),a
	ld a,(0d8e0h)
	ld hl,(0d8e1h)
	ld (hl),a
st_de:
	ld (0d8e5h),de
	ret
; BF36h. Returns when pager_index is 12h or higher. Sets a pair of bytes when D882h, D883h, D886h, or D88Ah is FFh.
open_12:
	ld a,(0ca4ah)
	cp 012h
	ret nc
	call bit6_d6
	call bit5_d6
	call bit_0b
	ld a,(0d882h)
	cp 0ffh
	ret nz
	ld hl,0d7f4h
	bit 7,(hl)
	ret nz
	set 7,(hl)
	ld hl,0d688h
both_1:
	ld a,001h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; BF5Ch. When D883h is FFh, sets D7F4h bit 6 and stores 1 at D68Ch and D68Dh.
bit6_d6:
	ld a,(0d883h)
	cp 0ffh
	ret nz
	ld hl,0d7f4h
	bit 6,(hl)
	ret nz
	set 6,(hl)
	ld hl,0d68ch
	jr both_1
; BF6Fh. When D886h is FFh, sets D7F4h bit 5 and stores 1 at D6A0h and D6A1h.
bit5_d6:
	ld a,(0d886h)
	cp 0ffh
	ret nz
	ld hl,0d7f4h
	bit 5,(hl)
	ret nz
	set 5,(hl)
	ld hl,0d6a0h
	jr both_1
; BF82h. When D88Ah is FFh and the pager is 0Bh, stores 1 at D69Ch and D69Dh.
bit_0b:
	ld a,(0d88ah)
	cp 0ffh
	ret nz
	ld a,(0ca4ah)
pg_0b:
	cp 00bh
	ret nz
	ld hl,0d69ch
	jr both_1
	ret po
	jr z,pg_0b
	ld sp,hl
	ld h,080h
	ei
	inc b
lbf9bh:
	ret po
	ld d,b
	push af
	ld sp,hl
	ld h,080h
	ei
	rlca
	ret po
	jr z,lbf9bh
	ld sp,hl
	ld h,080h
	ei
	dec b
lbfabh:
	ret po
	ld d,b
	push af
	ld sp,hl
	ld h,080h
	ei
	ld b,0e0h
	jr z,lbfabh
	ld sp,hl
	ld h,080h
	ei
	ld (bc),a
lbfbbh:
	ret po
	ld d,b
	push af
	ld sp,hl
	ld h,080h
	ei
	ld b,0e0h
	jr z,lbfbbh
	ld sp,hl
	ld h,080h
	ei
	inc b
	ret po
	ret nz
	ret po
	ret nz
	ld a,(iy+07fh)
	cp 002h
	push af
	ld sp,hl
lbfd6h:
	ld b,a
	add a,b
	ei
	ld b,0e0h
	jr z,lbfd6h
	ld b,a
	add a,b
lbfdfh:
	ret po
	ld d,b
	push af
	ld sp,hl
	ld b,a
	add a,b
	ei
	ld b,0e0h
	jr z,lbfdfh
	ld sp,hl
	ld b,a
	add a,b
	ei
	inc b
lbfefh:
	ret po
	ld d,b
	push af
	ld sp,hl
	ld b,a
	add a,b
	ei
	rlca
	ret po
	jr z,lbfefh
	ld sp,hl
	ld b,a
	add a,b
	ei
	dec b
	ret po
