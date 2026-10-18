; ===========================================================================
;  Bank 0 at 4000h-5FFFh. Cartridge header, H.STKE boot, H.KEYI/H.TIMI,
;  and the Konami SCC pagers (7000h / 9000h / B000h). Page 4000h is
;  selected at 5000h and left on bank 0.
; ===========================================================================

; --- cartridge header (BIOS jumps to init; these bytes are not executed)
rom_header:
	defb "AB"
	defw init                       ; INIT
	defw 0                          ; STATEMENT
	defw 0                          ; DEVICE
	defw 0                          ; TEXT
	ds 6, 0
; 4010h: Konami "CD" marker, then bytes the boot path skips.
	defb 043h, 044h, 007h, 067h, 0ffh
	ds 19, 0
	defb 081h, 002h, 001h, 002h, 080h, 0f6h

init:
	di
	call cart_slot          ; cartridge slot id -> A
	di
	ld h,a                  ; RST 30h slot byte
	ld l,0f7h               ; RST 30h
	ld (H_STKE),hl          ; hook F7, slot
	ld hl,h_stke
	ld (H_STKE+2),hl        ; hook address; BIOS left RET
	ret                     ; BIOS runs H_STKE later

h_stke:
	di
	im 1
	ld sp,irq_ram
	ld hl,H_TIMI
	ld de,saved_htimi
	ld bc,00005h
	ldir                    ; save the BIOS timer hook
	ld a,0c9h               ; RET
	ld (H_KEYI),a           ; hold key interrupt
	ld (H_TIMI),a           ; hold timer interrupt
	call sub_5ff1h          ; enable our slot in page 2
	call cart_slot          ; slot id -> A and cart_slot_id
	call RSLREG
	ld (0c388h),a           ; primary slot register
	call 07243h
	ld (0c386h),a
	ld a,(0c388h)
	call WSLREG             ; restore slot register
	call 09dd4h
	ld a,(0ffa7h)
	cp 0c9h
	call nz,0602dh
	ld hl,0c400h
	ld bc,02cffh
	call fill_byte          ; zero C400h-F0FFh
	ld hl,0a0b6h
	ld de,irq_ram
	ld bc,000a0h
	ldir
	ld hl,0a021h
	ld de,0c2a0h
	ld bc,000a0h
	ldir
	ld hl,0a14bh
	ld de,0c340h
	ld bc,00040h
	ldir
	ld hl,0a186h
	ld de,0c000h
	ld bc,00040h
	ldir
	ld hl,bank_4000
	xor a
	ld (05000h),a           ; bank 0 at 4000h
	ld (hl),a
	inc a
	ld (07000h),a           ; bank 1 at 6000h
	inc hl
	ld (hl),a
	inc a
	ld (09000h),a           ; bank 2 at 8000h
	inc hl
	ld (hl),a
	inc a
	ld (0b000h),a           ; bank 3 at A000h
	inc hl
	ld (hl),a
	call 0803dh
	di
	ld a,0c3h               ; JP
	ld (H_KEYI),a
	ld hl,irq_ram
	ld (H_KEYI+1),hl        ; H.KEYI -> RAM copy
	ld hl,irq_ram
	ld (H_KEYI+1),hl        ; ROM writes the address twice
	ld a,(0c388h)
	call WSLREG
	xor a
	ld (CLIKSW),a           ; key click off
	call RDVDP
	ei
l40eeh:
	jr l40eeh               ; spin; interrupts run the frame

; Pagers. A is the first bank. Mirrors: bank_6000 / bank_8000 / bank_a000.
; page_triplet writes A, A+1, A+2 to 6000h / 8000h / A000h.
; page_pair writes A, A+1 to 8000h / A000h. page_6000 / page_8000 / page_a000
; write one page. after_123_* calls page_123 first. page_pair_in_a uses A.
page_123:
	push af
	ld a,001h               ; banks 1, 2, 3
page_triplet:
	di
	push hl
	ld hl,bank_6000
	ld (hl),a
	ld (07000h),a           ; 6000h-7FFFh
	inc a
	inc hl
	ld (hl),a
	ld (09000h),a           ; 8000h-9FFFh
	jr page_b000_next
page_triplet_20:
	push af
	ld a,020h
	jr page_triplet
page_triplet_23:
	push af
	ld a,023h
	jr page_triplet
page_triplet_18:
	push af
	ld a,018h
	jr page_triplet
page_pair_1b:
	push af
	ld a,01bh
	jr page_pair
page_pair_1d:
	push af
	ld a,01dh
	jr page_pair
page_pair_30:
	push af
	ld a,030h
	jr page_pair
page_pair_32:
	push af
	ld a,032h
	jr page_pair
page_pair_34:
	push af
	ld a,034h
	jr page_pair
page_pair_39:
	push af
	ld a,039h
	jr page_pair
page_pair_3c:
	push af
	ld a,03ch
	jr page_pair
page_pair_3e:
	push af
	ld a,03eh
	jr page_pair
page_pair_in_a:
	push af
	di
	jr page_pair
after_123_pair_04:
	call page_123
page_pair_04:
	push af
	ld a,004h
page_pair:
	di
	push hl
	ld hl,bank_8000
	ld (hl),a
	ld (09000h),a           ; 8000h-9FFFh
page_b000_next:
	inc a
	inc hl
	ld (hl),a
	ld (0b000h),a           ; A000h-BFFFh
	pop hl
	pop af
	ei
	ret
page_pair_24:
	push af
	ld a,024h
	jr page_pair
page_pair_26:
	push af
	ld a,026h
	jr page_pair
page_pair_28:
	push af
	ld a,028h
	jr page_pair
page_pair_2a:
	push af
	ld a,02ah
	jr page_pair
page_pair_2c:
	push af
	ld a,02ch
	jr page_pair
page_pair_2e:
	push af
	ld a,02eh
	jr page_pair
after_123_pair_0d:
	call page_123
page_pair_0d:
	push af
	ld a,00dh
	jr page_pair
page_a000_35:
	push af
	ld a,035h
	jr page_a000
page_a000_36:
	push af
	ld a,036h
	jr page_a000
page_pair_04_0c:
	call page_pair_04
	call page_6000_0c
page_a000_38:
	push af
	ld a,038h
	jr page_a000
page_a000_3a:
	push af
	ld a,03ah
	jr page_a000
page_a000_3f:
	push af
	ld a,03fh
	jr page_a000
after_123_a000_06:
	call page_123
page_a000_06:
	push af
	ld a,006h
page_a000:
	di
	ld (bank_a000),a
	ld (0b000h),a           ; A000h-BFFFh
	pop af
	ei
	ret
after_123_a000_07:
	call page_123
page_a000_07:
	push af
	ld a,007h
	jr page_a000
page_04_08:
	call after_123_pair_04
	jr page_a000_08
after_123_a000_08:
	call page_123
page_a000_08:
	push af
	ld a,008h
	jr page_a000
after_123_a000_09:
	call page_123
page_a000_09:
	push af
	ld a,009h
	jr page_a000
after_123_a000_0a:
	call page_123
page_a000_0a:
	push af
	ld a,00ah
	jr page_a000
after_123_a000_0b:
	call page_123
page_a000_0b:
	push af
	ld a,00bh
	jr page_a000
after_123_6000_0c:
	call page_123
page_6000_0c:
	push af
	ld a,00ch
page_6000:
	di
	ld (bank_6000),a
	ld (07000h),a           ; 6000h-7FFFh
	pop af
	ei
	ret
page_6000_01:
	push af
	ld a,001h
	jr page_6000
page_a000_0e:
	push af
	ld a,00eh
	jr page_a000
after_123_a000_0f:
	call page_123
page_a000_0f:
	push af
	ld a,00fh
	jr page_a000
page_a000_25:
	push af
	ld a,025h
	jr page_a000
page_a000_2f:
	push af
	ld a,02fh
	jr page_a000
page_a000_1e:
	push af
	ld a,01eh
	jr page_a000
page_a000_1f:
	push af
	ld a,01fh
	jr page_a000
page_a000_31:
	push af
	ld a,031h
	jr page_a000
page_a000_33:
	push af
	ld a,033h
	jr page_a000
page_8000_32:
	push af
	ld a,032h
	jr page_8000
page_8000_39:
	push af
	ld a,039h
	jr page_8000
page_8000_04:
	push af
	ld a,004h
	jr page_8000
page_8000_1b:
	push af
	ld a,01bh
page_8000:
	di
	ld (bank_8000),a
	ld (09000h),a           ; 8000h-9FFFh
	pop af
	ei
	ret
fill_byte:
	xor a
l4237h:
	ld d,h
	ld e,l
	inc de
	ld (hl),a
	ldir
	ret
sub_423eh:
	add a,l
	ld l,a
	ret nc
	inc h
	ret
sub_4243h:
	add a,e
	ld e,a
	ret nc
	inc d
	ret
sub_4248h:
	call sub_423eh          ; hl += a
	ld a,(hl)
	ret
sub_424dh:
	pop hl                  ; word table follows the call
	add a,a
	call sub_4248h          ; low byte
	inc hl
	ld h,(hl)
	ld l,a
	jp (hl)
	push bc
	ld a,(0ca03h)
	rrca
	rrca
	rrca
	rrca
	ld b,a
	ld a,r
	rlca
	rlca
	add a,b
	pop bc
	ret
sub_4266h:
	ld hl,0dc00h
	ld bc,0007fh
	ld a,0e0h
	jr l4237h
	call sub_4279h
	jp after_123_pair_04
sub_4276h:
	call 06dffh
sub_4279h:
	call sub_5f98h
	call sub_439dh
	call sub_437eh
	call 06ff9h
	call sub_42bch
sub_4288h:
	call sub_42d4h
	call sub_42e5h
	ld a,(0ca5fh)
	and a
	ret z
	call page_pair_04
	call 09889h
	jp page_123
	call sub_4288h
	jp after_123_a000_0a
	call sub_4288h
	jp after_123_pair_04
	ld a,(0cac4h)
	jr l42b0h
	ld a,(0ca54h)
l42b0h:
	ld b,a
	ld a,(0cae2h)
	or a
	ret z
	ld a,b
	ld hl,087cah
	jr l42c2h
sub_42bch:
	ld a,(0ca52h)
	ld hl,00fcah
l42c2h:
	ld e,005h
	add a,002h
	ld d,a
	ld c,007h
	ld a,(0ca42h)
	jp l46bch
sub_42cfh:
	ld hl,088cbh
	jr l42dah
sub_42d4h:
	ld a,(0ca52h)
	ld hl,010cbh
l42dah:
	ld b,a
	ld c,003h
	call sub_42feh
	ld d,a
	xor a
	jp l46ffh
sub_42e5h:
	ld a,(0ca53h)
	and 0feh
	or a
	ret z
	cp 080h
	ret nc
	ld hl,010cbh
l42f2h:
	ld b,a
	ld c,003h
	call sub_42feh
	ld d,a
	ld a,0aah
	jp l46ffh
sub_42feh:
	ld a,(0d8a4h)
	or a
	ld a,(0ca42h)
	ret z
	ld a,001h
	ret
	ld hl,080c0h
	ld bc,sub_5a0fh+1
	push hl
	push bc
	ld d,000h
	call sub_431ah
	pop bc
	pop hl
	ld d,001h
sub_431ah:
	xor a
	jp l46ffh
	ld a,(0cae2h)
	or a
	ret z
	ld a,(0cac4h)
	call sub_42cfh
	ld hl,0cac5h
	ld de,0cae6h
	jr l4342h
	ld a,(0cae2h)
	or a
	ret z
	ld a,(0ca54h)
	call sub_42cfh
	ld hl,0ca55h
	ld de,0cae5h
l4342h:
	push hl
	push de
	call sub_4352h
	pop de
	pop hl
	dec hl
	ld a,(hl)
	cp 040h
	ret nz
	inc hl
	ldi
	ret
sub_4352h:
	ld a,(hl)
	and 0feh
	or a
	ret z
	cp 080h
	ret nc
	ld hl,088cbh
	jr l42f2h
	call sub_4365h
	jp after_123_a000_07
sub_4365h:
	ld a,(0ca4ah)
	cp 012h
	jr nz,l4378h
	ld a,(0ca4bh)
	cp 008h
	jr nz,l4378h
	ld a,(0d8a4h)
	and a
	ret nz
l4378h:
	call sub_5f90h
	jp sub_439dh
sub_437eh:
	ld a,(0ca42h)
	and a
	ld a,004h
	jr nz,l4388h
	ld a,001h
l4388h:
	jr l4394h
l438ah:
	ld a,(0ca42h)
	and a
	ld a,004h
	jr z,l4394h
	ld a,001h
l4394h:
	ld hl,0c216h
	ld d,03ch
	ld e,l
	jp l47abh
sub_439dh:
	ld bc,03a0dh
	ld a,(0ca5fh)
	and a
	ld a,004h
	jr z,l43aah
	ld a,002h
l43aah:
	push bc
	push af
	call sub_43cch
	pop af
	pop bc
	ld hl,l43c8h
l43b4h:
	push af
	push hl
	ld h,(hl)
	ld l,016h
	ld a,(0ca42h)
	xor 001h
	call sub_46dah
	pop hl
	pop af
	inc hl
	dec a
	jr nz,l43b4h
	ret
l43c8h:
	jp 0d6fch
	jp (hl)
sub_43cch:
	ld hl,l43e3h
l43cfh:
	push af
	push hl
	ld l,(hl)
	ld h,0c3h
	ld a,(0ca42h)
	xor 001h
	call sub_46e6h
	pop hl
	pop af
	inc hl
	dec a
	jr nz,l43cfh
	ret
l43e3h:
	ld d,04fh
	add hl,hl
	inc a
l43e7h:
	push bc
	ld c,(hl)
	ld a,(de)
	ld (hl),a
	ld a,c
	ld (de),a
	inc hl
	inc de
	pop bc
	dec bc
	ld a,b
	or c
	jr nz,l43e7h
	ret
sub_43f6h:
	add a,a
	add a,l
	ld l,a
	jr nc,l43fch
	inc h
l43fch:
	push af
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	pop af
	ret
	add a,a
	add a,e
	ld e,a
	jr nc,l4409h
	inc d
l4409h:
	ld a,(de)
	inc de
	push af
	ld a,(de)
	ld d,a
	pop af
	ld e,a
	ret
	ld a,h
	rra
	rra
	rra
	and 01fh
	push af
	ld h,000h
	ld a,l
	rla
	rl h
	and 0f0h
	add a,l
	jr nc,l4424h
	inc h
l4424h:
	and 0f8h
	ld l,a
	pop af
	add a,l
	jr nc,l442ch
	inc h
l442ch:
	ld l,a
	ld a,(0d8a3h)
	and a
	ld a,0ddh
	jr z,l4437h
	ld a,0e5h
l4437h:
	add a,h
	ld h,a
	ret
	ld a,h
	cpl
	ld h,a
	ld a,l
	cpl
	ld l,a
	inc hl
	ret
	ld a,d
	cpl
	ld d,a
	ld a,e
	cpl
	ld e,a
	inc de
	ret
	ld bc,00000h
	jr l4455h
	ld a,(0ca42h)
l4452h:
	ld bc,0c0c0h
l4455h:
	ld d,a
	xor a
	jr l4462h
sub_4459h:
	ld bc,0c0c0h
	ld a,(0ca42h)
	ld d,a
	ld a,099h
l4462h:
	ld hl,00000h
	jp l46ffh
sub_4468h:
	call sub_4650h
	call sub_4503h
	call sub_447eh
	ex af,af'
	ld a,(00006h)
	ld c,a
	ex af,af'
l4477h:
	inir
	dec a
	jr nz,l4477h
	ex de,hl
	ret
sub_447eh:
	ex de,hl
	ld a,c
	or a
	ld a,b
	ld b,c
	ret z
	inc a
	ret
sub_4486h:
	call sub_4650h
	ex de,hl
	call sub_44e2h
	call sub_447eh
	ex af,af'
	ld a,(00007h)
	ld c,a
	ex af,af'
l4496h:
	otir
	dec a
	jr nz,l4496h
	ret
sub_449ch:
	call sub_4650h
	push de
	push af
	ld a,d
	call sub_44e2h
	ld d,c
	ld a,c
	or a
	jr z,l44abh
	inc b
l44abh:
	ld a,(00007h)
	ld c,a
	pop af
l44b0h:
	out (c),a
	dec d
	jr nz,l44b0h
	djnz l44b0h
	pop de
	ret
sub_44b9h:
	call sub_4650h
	push bc
	call sub_4503h
	ld a,(00006h)
	ld c,a
	in a,(c)
	pop bc
	ret
sub_44c8h:
	call sub_4650h
	push bc
	push af
	xor a
	jr l44d6h
	call sub_4650h
	push bc
	push af
	ld a,d
l44d6h:
	call sub_44e2h
	ld a,(00007h)
	ld c,a
	pop af
	out (c),a
	pop bc
	ret
sub_44e2h:
	push bc
	rra
	ld a,(00007h)
	inc a
	ld c,a
	ld a,h
	rla
	rla
	rla
	and 007h
	di
	out (c),a
	ld a,08eh
	out (c),a
	ld a,l
	out (c),a
	ld a,h
	and 03fh
	or 040h
	out (c),a
	pop bc
	ei
	ret
sub_4503h:
	push bc
	rra
	ld a,(00007h)
	inc a
	ld c,a
	ld a,h
	rla
	rla
	rla
	and 007h
	di
	out (c),a
	ld a,08eh
	out (c),a
	ld a,l
	out (c),a
	ld a,h
	and 03fh
	out (c),a
	pop bc
	ei
	ret
l4522h:
	ld a,c
	ex af,af'
	ld a,(00007h)
	inc a
	ld c,a
	ld a,b
	di
	out (c),a
	ex af,af'
	or 080h
	ei
	out (c),a
	ret
l4534h:
	ld c,000h
l4536h:
	ex de,hl
	ld a,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ex de,hl
l453eh:
	call sub_4650h
	call sub_44e2h
	exx
	ld a,(00007h)
	ld c,a
	exx
l454ah:
	ld a,(de)
	and a
	ret z
	inc de
	ld b,a
	and 07fh
	cp b
	jr z,l4563h
	and a
	jr z,l4534h
	ld b,a
l4558h:
	call sub_45a3h
	exx
	out (c),a
	exx
	djnz l4558h
	jr l454ah
l4563h:
	call sub_45a3h
l4566h:
	exx
	out (c),a
	exx
	djnz l4566h
	jr l454ah
sub_456eh:
	ld c,000h
	jr l453eh
	ld c,001h
	jr l4536h
	ld c,001h
	jr l453eh
l457ah:
	call sub_4586h
	ld a,020h
	call sub_4243h
	dec c
	jr nz,l457ah
	ret
sub_4586h:
	push de
l4587h:
	ld b,010h
l4589h:
	xor a
	call sub_44b9h
	call sub_45a8h
	ex de,hl
	call sub_44c8h
	ex de,hl
	inc e
	inc hl
	djnz l4589h
	ld a,e
	sub 020h
	ld e,a
	bit 4,e
	jr z,l4587h
	pop de
	ret
sub_45a3h:
	ld a,(de)
	inc de
	bit 0,c
	ret z
sub_45a8h:
	push bc
	ld c,a
	ld b,008h
l45ach:
	rr c
	rla
	djnz l45ach
	pop bc
	ret
	call sub_45d7h
	call sub_45f1h
sub_45b9h:
	ld d,000h
	call sub_4be4h
	ld b,000h
	ld c,017h
	jp l4522h
sub_45c5h:
	ld a,(0f3e0h)
	or 040h
	jr l45d1h
sub_45cch:
	ld a,(0f3e0h)
	and 0bfh
l45d1h:
	ld b,a
	ld c,001h
	jp l4522h
sub_45d7h:
	ld hl,0f600h
	ld bc,00080h
	ld d,000h
	ld a,0e0h
	call sub_449ch
	ld hl,0f200h
	ld d,000h
	ld a,0e0h
	ld bc,00080h
	jp sub_449ch
sub_45f1h:
	call sub_45cch
	jr l45f6h
l45f6h:
	ld a,(0ffe7h)
	or 002h
	jr l460eh
	call sub_45d7h
	call sub_45f1h
	call sub_45b9h
l4606h:
	call sub_45c5h
sub_4609h:
	ld a,(0ffe7h)
	and 0fdh
l460eh:
	ld b,a
	ld c,008h
	jp l4522h
sub_4614h:
	push bc
	push hl
	ld b,a
	ld a,(00007h)
	inc a
	ld c,a
	di
	out (c),b
	ld a,090h
	out (c),a
	inc c
	out (c),d
	push af
	pop af
	out (c),e
	dec c
	ld hl,0f680h
	ld a,b
	add a,a
	add a,l
	ld l,a
	xor a
	call sub_44e2h
	dec c
	out (c),d
	out (c),e
	pop hl
	pop bc
	ei
	ret
l463fh:
	call sub_4650h
	ld a,(hl)
	inc hl
	inc a
	ret z
	dec a
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	call sub_4614h
	jr l463fh
sub_4650h:
	push af
l4651h:
	ld a,002h
	call sub_465ch
	rra
	jp c,l4651h
	pop af
	ret
sub_465ch:
	push bc
	push hl
	ld hl,(00006h)
	inc h
	inc l
	ld c,h
	di
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	push af
	xor a
	ld c,h
	out (c),a
	ld a,08fh
	out (c),a
	pop af
	pop hl
	pop bc
	ei
	ret
sub_467ch:
	ld d,000h
	jr l4682h
sub_4680h:
	ld d,001h
l4682h:
	ex af,af'
	call sub_4650h
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	out (c),a
	pop hl
	xor a
	cp h
	jr nz,l46a7h
	inc a
l46a7h:
	dec h
	out (c),h
	out (c),a
	xor a
	out (c),a
	out (c),a
	out (c),l
	ld a,d
	out (c),a
	ld a,070h
	out (c),a
	ei
	ret
l46bch:
	ld b,e
	call sub_46dah
	ld b,d
	call sub_46e6h
	push hl
	push af
	ld a,l
	dec a
	add a,e
	ld l,a
	ld b,d
	pop af
	call sub_46e6h
	pop hl
	push af
	ld a,h
	dec a
	add a,d
	ld h,a
	ld b,e
	pop af
	jp sub_46dah
sub_46dah:
	push af
	push hl
	push de
	push bc
	call sub_4680h
	pop bc
	pop de
	pop hl
	pop af
	ret
sub_46e6h:
	push af
	push hl
	push de
	push bc
	call sub_467ch
	pop bc
	pop de
	pop hl
	pop af
	ret
	push af
	ld a,(0ca42h)
	ld d,a
	pop af
	jr l46ffh
	ld a,(0ca42h)
	ld d,a
	xor a
l46ffh:
	ex af,af'
	call sub_4650h
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	out (c),d
	pop hl
	out (c),h
	cp h
	jr nz,l4724h
	inc a
l4724h:
	out (c),a
	xor a
	out (c),l
	cp l
	jr nz,l472dh
	inc a
l472dh:
	out (c),a
	ex af,af'
	out (c),a
	xor a
	out (c),a
	ld a,0c0h
	out (c),a
	ei
	ret
	ld a,(0ca42h)
	rlca
	rlca
	or 003h
	jr l4767h
	ld a,(0ca42h)
	rlca
	rlca
	or 002h
	jr l4767h
	push bc
	ld a,(0ca42h)
	ld b,a
	xor 001h
	rlca
	rlca
	or b
	pop bc
	jr l4767h
l475ah:
	push bc
	ld a,(0ca42h)
	xor 001h
	ld b,a
	xor 001h
	rlca
	rlca
	or b
	pop bc
l4767h:
	ex af,af'
	call sub_4650h
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,020h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	ld l,a
	and 003h
	out (c),a
	out (c),d
	xor a
	out (c),a
	out (c),e
	ld a,l
	rra
	rra
	and 003h
	out (c),a
	pop hl
	out (c),h
	xor a
	out (c),a
	out (c),l
	out (c),a
	out (c),a
	out (c),a
	ld a,0d0h
	out (c),a
	ei
	ret
l47abh:
	ex af,af'
	call sub_4650h
	ld a,(00007h)
	inc a
	ld c,a
	ld a,022h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),l
	ex af,af'
	ld l,a
	and 003h
	out (c),a
	out (c),h
	xor a
	out (c),a
	out (c),e
	ld a,l
	rra
	rra
	and 003h
	out (c),a
	xor a
	out (c),a
	out (c),a
	out (c),d
	cp d
	jr nz,l47e0h
	inc a
l47e0h:
	out (c),a
	xor a
	out (c),a
	out (c),a
	ld a,0e0h
	out (c),a
	ei
	ret
sub_47edh:
	ex af,af'
	call sub_4650h
	push bc
	ld a,(00007h)
	inc a
	ld c,a
	ld a,020h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	ex af,af'
	rlca
	rlca
	ld l,a
	and 003h
	out (c),a
	out (c),d
	xor a
	out (c),a
	out (c),e
	ld a,l
	ld e,a
	rlca
	rlca
	and 003h
	out (c),a
	pop hl
	ld a,h
	and a
	ld a,000h
	jr nz,l4828h
	inc a
l4828h:
	out (c),h
	out (c),a
	out (c),l
	xor a
	out (c),a
	out (c),a
	out (c),a
	ld a,e
	rra
	rra
l4838h:
	and 00fh
	or 090h
	out (c),a
	ei
	ret
l4840h:
	ex af,af'
	call sub_4650h
	ld a,(00007h)
	inc a
	ld c,a
	ld a,024h
	di
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	out (c),h
	xor a
	out (c),a
	out (c),l
	out (c),d
	ld a,(00007h)
	inc a
	ld c,a
	ld a,02ch
	out (c),a
	ld a,091h
	out (c),a
	inc c
	inc c
	ex af,af'
	out (c),a
	xor a
	out (c),a
	ld a,050h
	or e
	out (c),a
	ei
	ret
l4879h:
	ld (0faf5h),a
	add a,a
	add a,a
	add a,a
	add a,a
	ld e,a
	add a,a
	ld h,a
	ld a,(0f3e1h)
	and 01fh
	or h
	ld b,a
	ld c,002h
	call l4522h
	ld a,(0f3e3h)
	and 00fh
	or e
	ld b,a
	ld c,004h
	call l4522h
	ret
l489ch:
	call sub_48cbh
	call sub_4af9h
	djnz l489ch
	ret
sub_48a5h:
	ld b,008h
	ld de,0e7c0h
l48aah:
	push bc
	push hl
	ex de,hl
	ld a,(de)
	ld d,a
	ld b,004h
l48b1h:
	ld a,c
	rl d
	jr c,l48b7h
	xor a
l48b7h:
	rld
	ld a,c
	rl d
	jr c,l48bfh
	xor a
l48bfh:
	rld
	inc hl
	djnz l48b1h
	ex de,hl
	pop hl
	inc hl
	pop bc
	djnz l48aah
	ret
sub_48cbh:
	push bc
	push de
	push hl
	push de
	call sub_48a5h
	pop de
	ld b,d
	ld d,e
	ld e,b
	srl d
	rr e
	ld a,d
	add a,080h
	ld d,a
	ld hl,0e7c0h
	call sub_48ech
	pop hl
	ld bc,00008h
	add hl,bc
	pop de
	pop bc
	ret
sub_48ech:
	push de
	ld b,008h
l48efh:
	push bc
	ld bc,00004h
	ld a,001h
	call sub_4486h
	ex de,hl
	ld bc,00080h
	add hl,bc
	ex de,hl
	pop bc
	djnz l48efh
	pop de
	ret
l4903h:
	push bc
	call sub_48ech
	ld a,004h
	add a,e
	cp 080h
	jr nz,l4913h
	ld a,004h
	add a,d
	ld d,a
	xor a
l4913h:
	ld e,a
	pop bc
	djnz l4903h
	ret
l4918h:
	ld c,0ffh
	jr l491eh
	ld c,000h
l491eh:
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
l4922h:
	ld a,(hl)
	inc hl
	ld b,a
	inc b
	ret z
	inc b
	jr z,l4918h
	and c
	call sub_49c1h
	ld a,d
	add a,008h
	ld d,a
	jr l4922h
l4934h:
	ld c,0ffh
	jr l493ah
	ld c,000h
l493ah:
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
l493eh:
	ld a,(hl)
	inc hl
	ld b,a
	inc b
	ret z
	inc b
	jr z,l4934h
	and c
	call sub_498dh
	ld a,d
	add a,008h
	ld d,a
	jr l493eh
l4950h:
	push de
l4951h:
	ld a,(hl)
	ld b,a
	inc b
	jr z,l4962h
	inc b
	jr z,l4964h
	call sub_5d18h
	ld a,d
	add a,008h
	ld d,a
	jr l4951h
l4962h:
	pop de
	ret
l4964h:
	pop de
	ld a,e
	add a,009h
	ld e,a
	inc hl
	jr l4950h
	push af
	ld a,(0ca42h)
	xor 001h
	rlca
	rlca
	or 002h
l4976h:
	ld (0ca1bh),a
	pop af
	push bc
	push hl
	push de
	call sub_4ae8h
	ld bc,00808h
	ld a,(0ca1bh)
	call l4767h
	pop de
	pop hl
	pop bc
	ret
sub_498dh:
	push af
	ld a,(0ca42h)
	xor 001h
	rlca
	rlca
	or 003h
	jr l4976h
	push af
	ld a,(0ca42h)
	and a
	ld a,003h
	jr z,l49a4h
	ld a,007h
l49a4h:
	jr l4976h
	push bc
	push hl
	push de
	call sub_4ae8h
	ld a,l
	add a,060h
	ld l,a
	ld bc,00808h
	ld a,(0ca42h)
	rlca
	rlca
	or 003h
	call l4767h
	pop de
	pop hl
	pop bc
	ret
sub_49c1h:
	push bc
	push hl
	push de
	call sub_4ae8h
	ld bc,00808h
	ld a,(0ca42h)
	rrca
	rrca
	rrca
	rrca
	or 0c8h
	call sub_47edh
	pop de
	pop hl
	pop bc
	ret
	push af
	ld a,(0ca42h)
	xor 001h
	rlca
	rlca
	or 002h
l49e4h:
	ld (0ca1bh),a
	pop af
	push bc
	push hl
	push de
	call sub_4ae4h
	ld bc,00808h
	ld a,(0ca1bh)
	call l4767h
	pop de
	pop hl
	pop bc
	ret
	push af
	ld a,00fh
	ld (0ca1bh),a
	jr l49e4h
l4a03h:
	push af
	ld a,00bh
	ld (0ca1bh),a
	jr l4a6dh
sub_4a0bh:
	push af
	ld a,(0ca42h)
	xor 001h
	rlca
	rlca
	or 002h
l4a15h:
	ld (0ca1bh),a
	pop af
	push bc
	push hl
	push de
	call sub_4a36h
	ld bc,00808h
	ld a,(0ca1bh)
	call l4767h
	pop de
	pop hl
	pop bc
	ret
sub_4a2ch:
	push af
	ld a,(0ca42h)
	rlca
	rlca
	or 002h
	jr l4a15h
sub_4a36h:
	ld c,000h
	ld b,a
	and 01fh
	add a,a
	add a,a
	add a,a
	ld h,a
	ld a,b
	and 0e0h
	rrca
	rrca
	add a,c
	ld l,a
	push hl
	cp 020h
	ld hl,0ca4ch
	jr c,l4a4fh
	inc hl
l4a4fh:
	ld a,(hl)
	ld b,a
	inc b
	add a,a
	add a,a
	add a,a
	add a,a
	add a,a
	ld c,a
	ld a,(0ca75h)
l4a5bh:
	rla
	djnz l4a5bh
	ld a,c
	jr nc,l4a63h
	sub 020h
l4a63h:
	pop hl
	add a,l
	ld l,a
	ret
l4a67h:
	push af
	ld a,b
	rlca
	rlca
	or 002h
l4a6dh:
	ld (0ca1bh),a
	pop af
	push bc
	push hl
	push de
	call sub_4ad2h
	ld bc,00808h
	ld a,(0ca1bh)
	call l4767h
	pop de
	pop hl
	pop bc
	ret
sub_4a84h:
	push af
	ld a,b
	rlca
	rlca
	or 003h
	jr l4a6dh
	push bc
	push hl
	push de
	call sub_4a36h
	ld bc,00808h
	ld a,(0ca42h)
	xor 001h
	rlca
	rlca
	rlca
	rlca
	or 088h
	call sub_47edh
	pop de
	pop hl
	pop bc
	ret
l4aa7h:
	push af
	ld a,b
	rlca
	rlca
	rlca
	rlca
	or 080h
l4aafh:
	or 008h
	ld (0ca1bh),a
	pop af
	push bc
	push hl
	push de
	call sub_4ad2h
	ld bc,00808h
	ld a,(0ca1bh)
	call sub_47edh
	pop de
	pop hl
	pop bc
	ret
sub_4ac8h:
	push af
	ld a,b
	rlca
	rlca
	rlca
	rlca
	or 0c0h
	jr l4aafh
sub_4ad2h:
	push bc
	push af
	ld a,c
	rrca
	rrca
	and 0c0h
	ld c,a
	pop af
	call sub_4aeah
	pop bc
	ret
	ld c,0c0h
	jr sub_4aeah
sub_4ae4h:
	ld c,000h
	jr sub_4aeah
sub_4ae8h:
	ld c,000h
sub_4aeah:
	ld b,a
	and 01fh
	add a,a
	add a,a
	add a,a
	ld h,a
	ld a,b
	and 0e0h
	rrca
	rrca
	add a,c
	ld l,a
	ret
sub_4af9h:
	ld a,d
	add a,008h
	ld d,a
	ret nz
	ld a,e
	add a,008h
	ld e,a
	ret
l4b03h:
	push bc
	push de
	exx
	ld hl,0e900h
	exx
l4b0ah:
	push bc
	call sub_4b19h
	pop bc
	djnz l4b0ah
	pop de
	pop bc
	ld hl,0e900h
	jp l4903h
sub_4b19h:
	ld b,008h
l4b1bh:
	ld e,(hl)
	inc hl
	push bc
	call sub_4b25h
	pop bc
	djnz l4b1bh
	ret
sub_4b25h:
	ld b,004h
l4b27h:
	xor a
	rl e
	rla
	exx
	ld e,a
	ld d,0e8h
	ld a,(de)
	add a,a
	add a,a
	add a,a
	add a,a
	ld c,a
	exx
	xor a
	rl e
	rla
	exx
	ld e,a
	ld d,0e8h
	ld a,(de)
	or c
	ld (hl),a
	inc hl
	exx
	djnz l4b27h
	ret
l4b46h:
	push bc
	push de
	exx
	ld hl,0e900h
	exx
l4b4dh:
	push bc
	call sub_4b5ch
	pop bc
	djnz l4b4dh
	pop de
	pop bc
	ld hl,0e900h
	jp l4903h
sub_4b5ch:
	ld b,008h
l4b5eh:
	push bc
	call sub_4b66h
	pop bc
	djnz l4b5eh
	ret
sub_4b66h:
	ld b,004h
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
l4b6ch:
	xor a
	rl d
	rla
	rl e
	rla
	exx
	ld e,a
	ld d,0e8h
	ld a,(de)
	add a,a
	add a,a
	add a,a
	add a,a
	ld c,a
	exx
	xor a
	rl d
	rla
	rl e
	rla
	exx
	ld e,a
	ld d,0e8h
	ld a,(de)
	or c
	ld (hl),a
	inc hl
	exx
	djnz l4b6ch
	ret
l4b91h:
	push bc
	push de
	exx
	ld hl,0e900h
	exx
l4b98h:
	push bc
	call sub_4ba7h
	pop bc
	djnz l4b98h
	pop de
	pop bc
	ld hl,0e900h
	jp l4903h
sub_4ba7h:
	ld b,008h
l4ba9h:
	push bc
	call sub_4bb1h
	pop bc
	djnz l4ba9h
	ret
sub_4bb1h:
	ld b,004h
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld c,(hl)
	inc hl
l4bb9h:
	xor a
	rl c
	rla
	rl d
	rla
	rl e
	rla
	exx
	ld e,a
	ld d,0e8h
	ld a,(de)
	add a,a
	add a,a
	add a,a
	add a,a
	ld c,a
	exx
	xor a
	rl c
	rla
	rl d
	rla
	rl e
	rla
	exx
	ld e,a
	ld d,0e8h
	ld a,(de)
	or c
	ld (hl),a
	inc hl
	exx
	djnz l4bb9h
	ret
sub_4be4h:
	xor a
	ld h,a
	ld l,a
	ld b,a
	ld c,a
	jp l46ffh
l4bech:
	ld d,002h
	call sub_4be4h
	call page_triplet_20
	call sub_4c0fh
	ld c,000h
	call sub_4bffh
	jp page_123
sub_4bffh:
	call sub_4c58h
	ld a,(0ca4ah)
	ld hl,06000h
	call sub_43f6h
	ld a,c
	jp l4d5ah
sub_4c0fh:
	call page_triplet_20
	ld a,(0ca4ah)
	ld hl,06e4dh
	call sub_43f6h
l4c1bh:
	ld a,(hl)
	cp 0ffh
	jp z,page_123
	call sub_4c26h
	jr l4c1bh
sub_4c26h:
	push hl
	call sub_4c65h
	pop hl
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld a,(hl)
	push hl
	ld h,b
	ld l,c
	call sub_4c3eh
	pop hl
	inc hl
	ret
sub_4c3eh:
	ld b,a
	rla
	ld c,010h
	jr c,l4c4bh
	rla
	ld c,0f0h
	jr c,l4c4bh
	ld c,000h
l4c4bh:
	ld a,b
	and 03fh
	add a,a
	add a,a
	add a,a
	add a,a
	add a,a
	add a,c
	ld b,a
	jp l4d92h
sub_4c58h:
	call page_triplet_20
	ld a,(0ca4ah)
	ld b,a
	ld hl,l4c77h
	call sub_4248h          ; A = l4c77h[(0ca4ah)]
sub_4c65h:
	ld hl,l4c6bh
	call sub_424dh          ; pager from l4c6bh[A]
l4c6bh:
	defw page_triplet_20
	defw page_triplet_23
	defw page_pair_26
	defw page_pair_28
	defw page_pair_2a
	defw page_pair_2c
l4c77h:
	defb 000h, 002h, 002h, 003h, 003h, 004h, 004h, 004h, 005h, 000h
	defb 000h, 003h, 003h, 003h, 003h, 003h, 003h, 004h, 000h, 005h
	call sub_4c97h
	jp after_123_a000_09
	call sub_4c97h
	jp after_123_a000_0a
sub_4c97h:
	call sub_4c58h
	ld hl,0ae19h
	ld de,06648h
	call sub_4d56h
	jp after_123_a000_09
	call page_triplet_20
	call page_pair_2a
	ld hl,0a34bh
	ld de,0649ch
	call sub_4d4eh
	jp after_123_pair_0d
sub_4cb8h:
	ld a,(0ca77h)
	and a
	jp nz,08578h
	ld a,(0ca4ah)
	ld c,a
	ld a,(0ca4bh)
	ld b,a
	ld a,c
	cp 004h
	jr nz,l4ccch
l4ccch:
	ld a,(0ca4ah)
	cp 00ah
	jr nz,l4cdbh
	ld a,(0ca4bh)
	cp 01bh
	jp z,l4bech
l4cdbh:
	ld c,001h
	call sub_4bffh
	ld hl,000e0h
	ld bc,00808h
	ld d,002h
	xor a
	call l46ffh
	call sub_4cf2h
	jp page_123
sub_4cf2h:
	ld a,(0ca4ah)
	ld hl,06e4dh
	call sub_43f6h
l4cfbh:
	ld a,(hl)
	cp 0ffh
	jp z,page_123
	ld d,h
	ld e,l
	ld a,005h
	call sub_4248h
	cp 003h
	jr z,l4d0fh
	inc hl
	jr l4cfbh
l4d0fh:
	ex de,hl
	ld a,(hl)
	call sub_4c26h
	jr l4cfbh
	call sub_4d1ch
	jp page_a000_08
sub_4d1ch:
	call page_triplet_20
	ld de,06112h
	ld hl,07118h
	call sub_4d56h
	jp page_123
	call page_triplet_20
	ld de,06112h
	ld hl,070f9h
	call sub_4d4ah
	jp page_123
	ld b,080h
	jr l4d92h
	ld b,0a0h
	jr l4d92h
	ld b,0c0h
	jr l4d92h
	ld b,0e0h
	jr l4d92h
sub_4d4ah:
	ld b,000h
	jr l4d92h
sub_4d4eh:
	ld b,020h
	jr l4d92h
	ld b,040h
	jr l4d92h
sub_4d56h:
	ld b,060h
	jr l4d92h
l4d5ah:
	ld (0d8e0h),a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld bc,00800h
l4d64h:
	ld a,(hl)
	inc hl
	or (hl)
	jr z,l4d8dh
	dec hl
	ld a,c
	cp 006h
	jr nc,l4d78h
	ld a,(0d8e0h)
	and a
	jr z,l4d78h
	inc hl
	jr l4d8dh
l4d78h:
	ld a,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,a
	push bc
	push de
	ld a,c
	and 006h
	rlca
	rlca
	rlca
	rlca
	ld b,a
	call l4d92h
	pop de
	pop bc
	pop hl
l4d8dh:
	inc hl
	inc c
	djnz l4d64h
	ret
l4d92h:
	ld c,000h
	ld (0ca46h),bc
l4d98h:
	ld a,(hl)
	ld c,a
	inc a
	ret z
	push de
	inc hl
	ld a,(hl)
	ex de,hl
	call sub_43f6h
	push de
	push bc
	ld a,c
	rlca
	rlca
	rlca
	and 006h
	jr nz,l4dafh
	ld a,001h
l4dafh:
	ld b,a
	ld de,0e800h
l4db3h:
	ld a,(hl)
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld (de),a
	inc de
	ld a,(hl)
	and 00fh
	ld (de),a
	inc de
	inc hl
	djnz l4db3h
	pop bc
	pop hl
	inc hl
	push hl
	ld a,(hl)
	ld b,a
	and 0e0h
	ld h,000h
	ld l,a
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld de,(0ca46h)
	add hl,de
	ld a,b
	and 01fh
	add a,a
	add a,a
	call sub_423eh
	ex de,hl
	pop hl
	ld a,c
	and 03fh
	ld b,a
	inc hl
	ld a,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,a
	call sub_4df5h
	pop hl
	pop de
	inc hl
	jr l4d98h
sub_4df5h:
	ld a,c
	rla
	jp c,l4b91h
	rla
	jp c,l4b46h
	jp l4b03h
	call page_triplet_23
	ld de,06517h
	ld hl,0fc00h
l4e0ah:
	xor a
	call sub_456eh
	jp after_123_a000_09
	call page_triplet_23
	ld de,0935dh
	ld hl,0ff00h
	jr l4e0ah
	call sub_4e22h
	jp after_123_a000_09
sub_4e22h:
	ld a,(0e1d0h)
	or a
	ret nz
	ld a,(0cb4bh)
	or a
	ret nz
	ld a,(0caa0h)
	and a
	jr z,l4e44h
	ld a,(0ca4ah)
	cp 008h
	jr nz,l4e44h
	call sub_4f18h
	ld a,(0caa0h)
	cp 002h
	jp nc,l4efah
l4e44h:
	call page_triplet_23
	ld a,(0ca4ah)
	ld hl,06000h
	call sub_43f6h
	ld c,000h
l4e52h:
	ld de,00001h
	ld b,(hl)
	inc b
	jr z,l4e6dh
	ld a,(0ca4bh)
	cp (hl)
	jr z,l4e63h
	inc hl
	inc hl
	jr l4e52h
l4e63h:
	inc hl
	ld c,(hl)
	ld a,c
	ld hl,060b7h
	call sub_43f6h
	ex de,hl
l4e6dh:
	ld a,e
	cp 014h
	jr nz,l4e7bh
	ld a,(0d880h)
	inc a
	jr nz,l4e7bh
	ld de,00001h
l4e7bh:
	ld a,e
	cp 010h
	jr nz,l4e89h
	ld a,(0d881h)
	inc a
	jr nz,l4e89h
	ld de,00013h
l4e89h:
	ld a,e
	cp 01ah
	jp z,l4f05h
	push de
	ld a,e
	ld de,0fa00h
	call sub_4f4ch
	pop de
	ld a,e
	cp 001h
	jr z,l4eaeh
	cp 004h
	jr nz,l4ed6h
	push de
	ld de,0668fh
	ld hl,0ff00h
	call sub_4f55h
	pop de
	jr l4ed6h
l4eaeh:
	push de
	ld de,06113h
	ld hl,0fb80h
	call sub_4f55h
	ld c,000h
	ld a,(0ca4ah)
	cp 003h
	jr z,l4ecch
	cp 00ah
	jr nz,l4ed1h
	ld a,(0ca50h)
	cp 004h
	jr c,l4ed1h
l4ecch:
	call sub_4f27h
	ld c,001h
l4ed1h:
	ld a,c
	ld (0d437h),a
	pop de
l4ed6h:
	ld a,d
	and a
	jr z,l4ee0h
	ld de,0ff80h
	call sub_4f4ch
l4ee0h:
	call sub_5023h
	call page_123
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld a,(0caa0h)
	and a
	ret z
	ld a,(0ca4bh)
	cp 005h
	ret nc
l4ef7h:
	call sub_4f18h
l4efah:
	call page_triplet_23
	ld de,08a5dh
	ld hl,0fa00h
	jr l4f21h
l4f05h:
	push de
	call page_a000_3a
	ld de,0b1c3h
	ld hl,0fa00h
	call sub_4f55h
	call page_triplet_23
	pop de
	jr l4ed6h
sub_4f18h:
	call page_triplet_23
	ld de,08c91h
	ld hl,0fd00h
l4f21h:
	call sub_4f55h
	jp page_123
sub_4f27h:
	ld de,093e6h
	ld hl,0fd00h
	call sub_4f55h
	ld de,0956fh
	ld hl,0fa00h
	xor a
	call sub_456eh
	ld de,095b0h
	ld hl,0fac0h
	xor a
	call sub_456eh
	ld de,095f2h
	ld hl,0fc40h
	jr sub_4f55h
sub_4f4ch:
	and a
	ret z
	ld hl,060dbh
	call sub_43f6h
	ex de,hl
sub_4f55h:
	push ix
	xor a
	call sub_456eh
	inc de
	push de
	pop ix
	call sub_5223h
	pop ix
	ret
l4f65h:
	call page_triplet_23
	ld de,06517h
	ld hl,0fa00h
	xor a
	call sub_456eh
	ld de,06113h
	ld hl,0fb80h
	call sub_4f55h
	jp after_123_pair_04
	ld hl,0dc28h
	ld bc,00057h
	jr l4f8ch
	ld hl,0dc70h
	ld bc,0000fh
l4f8ch:
	push af
	ld a,0e0h
	call l4237h
	call sub_4f97h
	pop af
	ret
sub_4f97h:
	ld hl,0da00h
	ld de,(0ca0ch)
	ld bc,00280h
	xor a
	jp sub_4486h
sub_4fa5h:
	call sub_4fabh
	jp page_123
sub_4fabh:
	ld bc,(0ca4bh)
	ld a,(0ca76h)
	cp 02ah
	jp z,l4ef7h
	cp 029h
	jr z,l5004h
	cp 02dh
	jr z,l4fffh
	cp 031h
	jr z,l4fefh
	cp 039h
	jr z,l4ffah
	cp 018h
	jr nz,l4fd6h
	ld a,(0ca51h)
	cp 007h
	jp z,l4f65h
	jp l4ef7h
l4fd6h:
	ld hl,l4fe2h
l4fd9h:
	ld b,(hl)
	inc b
	ret z
	cp (hl)
	jr z,l501eh
	inc hl
	jr l4fd9h
l4fe2h:
	add hl,bc
	rrca
	djnz $+21
	inc d
	dec d
	ld h,02bh
	cpl
	jr nc,sub_5023h
	scf
	rst 38h
l4fefh:
	ld de,064dbh
	ld hl,0ff80h
	call sub_4650h
	jr l5043h
l4ffah:
	ld de,07463h
	jr l503dh
l4fffh:
	ld de,0914bh
	jr l503dh
l5004h:
	ld a,(0ca4bh)
	cp 002h
	jr c,l501eh
	ld de,07ad8h
	jr l503dh
	ld de,07762h
	call l503dh
	jp after_123_pair_04
	ld de,08773h
	jr l5037h
l501eh:
	ld de,07ec6h
	jr l503dh
sub_5023h:
	ld a,(0d882h)
	inc a
	ret z
	ld a,(0ca4ah)
	cp 003h
	ret nz
	ld a,(0ca4bh)
	cp 006h
	ret nz
	ld de,06a5dh
l5037h:
	call l503dh
	jp page_pair_04
l503dh:
	call sub_4650h
	ld hl,0fa00h
l5043h:
	call page_triplet_23
	call sub_4f55h
	jp page_123
	ld de,0670eh
	call l5037h
	call page_triplet_23
	xor a
	ld de,06a29h
	ld hl,0ff80h
	call sub_456eh
	call after_123_pair_04
	jp page_a000_0f
	ld de,06860h
	call l5037h
	jp page_a000_0f
	ld de,0858dh
	ld hl,0fc80h
	call l5043h
	jp page_pair_04
	push bc
	ld bc,0030ch
	jp l510ah
	push bc
	ld bc,0020bh
	jp l510ah
	push bc
	ld bc,00002h
	jr l510ah
	push bc
	ld bc,00007h
	jr l510ah
	push bc
	ld bc,00008h
	jr l510ah
	push bc
	ld bc,00101h
	jr l510ah
	push bc
	ld bc,00102h
	jr l510ah
	push bc
	ld bc,00105h
	jr l510ah
	push bc
	ld bc,00106h
	jr l510ah
	push bc
	ld bc,00107h
	jr l510ah
	push bc
	ld bc,00108h
	jr l510ah
	push bc
	ld bc,00109h
	jr l510ah
	push bc
	ld bc,0010ah
	jr l510ah
	push bc
	ld bc,00200h
	jr l510ah
	push bc
	ld bc,00201h
	jr l510ah
	push bc
	ld bc,00202h
	jr l510ah
	push bc
	ld bc,00205h
	jr l510ah
	push bc
	ld bc,00207h
	jr l510ah
sub_50e8h:
	push bc
	ld bc,00302h
	jr l510ah
	push bc
	ld bc,00303h
	jr l510ah
	push bc
	ld bc,00304h
	jr l510ah
	push bc
	ld bc,00305h
	jr l510ah
	push bc
	ld bc,00307h
	jr l510ah
	push bc
	ld bc,00308h
l510ah:
	ld (0ca48h),bc
	pop bc
l510fh:
	push bc
	push de
	ld b,c
l5112h:
	ld a,(hl)
	push hl
	push bc
	push de
	call sub_512ch
	pop de
	pop bc
	pop hl
	ld a,d
	add a,008h
	ld d,a
	inc hl
	djnz l5112h
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz l510fh
	ret
sub_512ch:
	push af
	ld bc,(0ca48h)
	ld a,c
	ld c,b
	dec a
	jr z,l5164h
	dec a
	jr z,l5174h
	dec a
	jr z,l517bh
	dec a
	jr z,l5181h
	dec a
	jr z,l5187h
	dec a
	jr z,l518eh
	dec a
	jr z,l5195h
	dec a
	jr z,l519ch
	dec a
	jr z,l51a3h
	dec a
	jr z,l51aah
	dec a
	jr z,l51b1h
	pop af
	ld b,000h
	push de
	push bc
	push af
	call sub_4ac8h
	pop af
	pop bc
	pop de
	inc b
	jp sub_4ac8h
l5164h:
	pop af
	ld b,000h
	push de
	push bc
	push af
	call sub_4a84h
	pop af
	pop bc
	pop de
	inc b
	jp sub_4a84h
l5174h:
	call sub_51beh
	pop af
	jp l4a67h
l517bh:
	pop af
	ld b,000h
	jp l4a67h
l5181h:
	pop af
	ld b,003h
	jp sub_4a84h
l5187h:
	call sub_51c3h
	pop af
	jp l4a67h
l518eh:
	call sub_51c3h
	pop af
	jp sub_4a84h
l5195h:
	call sub_51c3h
	pop af
	jp l4aa7h
l519ch:
	call sub_51beh
	pop af
	jp l4aa7h
l51a3h:
	call sub_51c3h
	pop af
	jp sub_4ac8h
l51aah:
	call sub_51beh
	pop af
	jp sub_4ac8h
l51b1h:
	call sub_51beh
	pop af
	jp l4a03h
	pop af
	ld b,000h
	jp sub_4a84h
sub_51beh:
	ld a,(0ca42h)
	ld b,a
	ret
sub_51c3h:
	ld a,(0ca42h)
	xor 001h
	ld b,a
	ret
sub_51cah:
	call page_a000_38
	ld a,(0ca4ah)
	ld hl,0b747h
	call sub_43f6h
	ex de,hl
	ld hl,0e740h
	call sub_51e0h
	jp page_123
sub_51e0h:
	ld c,000h
l51e2h:
	ld a,(de)
	and a
	ret z
	inc de
	ld b,a
	and 07fh
	cp b
	jr z,l51f5h
	ld b,a
l51edh:
	ld a,(de)
	ld (hl),a
	inc de
	inc hl
	djnz l51edh
	jr l51e2h
l51f5h:
	ld a,(de)
	inc de
l51f7h:
	ld (hl),a
	inc hl
	djnz l51f7h
	jr l51e2h
	call page_pair_2e
	push af
	ld hl,0a7b1h
	call sub_43f6h
	ld de,l4838h
	ld bc,00106h
	call sub_50e8h
	pop af
	ld hl,0a7c5h
	call sub_43f6h
	ld de,l4840h
	ld bc,00102h
	call sub_50e8h
	jp after_123_a000_09
sub_5223h:
	ld a,(ix+000h)
	and a
	ret z
	dec a
	push af
	call z,sub_5238h
	pop af
	call nz,sub_52abh
	ld bc,00004h
	add ix,bc
	jr sub_5223h
sub_5238h:
	ld a,(ix+001h)
	or a
	ret z
	ld (0d8f0h),a
	ld l,(ix+002h)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,0f800h
	add hl,bc
	ld (0d8f2h),hl
	ld l,(ix+003h)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,bc
	ld (0d8f4h),hl
l525bh:
	ld hl,(0d8f2h)
	ld de,0e780h
	ld bc,00020h
	xor a
	call sub_4468h
	call sub_5291h
	ld de,(0d8f4h)
	ld hl,0e7a0h
	ld bc,00020h
	xor a
	call sub_4486h
	ld bc,00020h
	ld hl,(0d8f2h)
	add hl,bc
	ld (0d8f2h),hl
	ld hl,(0d8f4h)
	add hl,bc
	ld (0d8f4h),hl
	ld hl,0d8f0h
	dec (hl)
	jr nz,l525bh
	ret
sub_5291h:
	ld hl,0e780h
	ld de,0e7afh
	ld b,010h
	call sub_52a4h
	ld hl,0e790h
	ld de,0e7bfh
	ld b,010h
sub_52a4h:
	ld a,(hl)
	ld (de),a
	inc hl
	dec de
	djnz sub_52a4h
	ret
sub_52abh:
	ld a,(ix+001h)
	or a
	ret z
	ld l,(ix+003h)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,0f810h
	add hl,bc
	ex de,hl
	ld l,(ix+002h)
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,0f800h
	add hl,bc
	ld c,(ix+001h)
	jp l457ah
	xor a
	jr l52d4h
	ld a,001h
l52d4h:
	ld (0d440h),a
	ld a,(0d8a4h)
	and a
	jp nz,l54b4h
	ld a,(0d433h)
	and a
	jr nz,l52f0h
	call 07bf1h
	cp 080h
	jr c,l52f0h
	call sub_5a25h
	jr l5310h
l52f0h:
	ld a,(0d430h)
	cp 002h
	jr z,l5310h
	ld a,(0ca4ah)
	cp 007h
	jr nz,l5310h
	ld bc,(0ca50h)
	ld a,c
	dec a
	cp 004h
	jr nc,l5310h
	ld a,b
	sub 005h
	cp 003h
	jp c,l551dh
l5310h:
	call 07c52h
	call 0839fh
	call 083c6h
	call 0823ch
	call sub_5726h
	xor a
	ld (0dff8h),a
	call page_123
	call 07df4h
	call 08415h
	call 08281h
	call 0b1a3h
	call 08894h
	call 08290h
	call 083dch
	call 0836ch
	call page_pair_04_0c
	call 0685ah
	call 069cch
	call sub_5fbfh
	call after_123_pair_04
	call 0bcf5h
	call page_a000_08
	call 0ae7bh
	call page_123
	call sub_5488h
	call l45f6h
	call 0861bh
	call sub_4e22h
	call 08475h
	call page_04_08
	call 0a0e6h
	call page_123
	call sub_5437h
	call 0ba53h
	call 08b47h
	call sub_4609h
	call sub_5777h
	ld a,(0cabah)
	and a
	call z,sub_54a4h
	call page_pair_04
	call 0917ch
	call 088b7h
	call after_123_a000_0a
	call 0a0d3h
	call 0a000h
	call 0a477h
	call page_123
	call 0b4d1h
	call page_a000_0a
	call 0a82fh
	call after_123_a000_06
	call 0ac26h
	call page_a000_0b
	call 0a601h
	call page_123
	call 0b108h
	call 08fdfh
	call page_a000_0e
	call 0b4b9h
	call 0b6c3h
	call after_123_a000_0f
	call 0bcb4h
	call page_123
	call 08b07h
	call sub_53ffh
	ld a,(0ca5fh)
	and a
	ld b,000h
	jr z,l53dfh
	ld b,002h
l53dfh:
	ld hl,0d41ah
	ld a,(hl)
	cp 001h
	jr nz,l53e8h
	ld b,a
l53e8h:
	ld (hl),b
	ld a,b
	ld (0d41fh),a
	call page_pair_04
	call 0818bh
	call after_123_a000_0a
	call 0be6dh
	call 0bc1eh
	jp page_123
sub_53ffh:
	ld a,(0cb03h)
	call 08220h
	ld d,b
	ld a,(0cb05h)
	call 0822eh
	ld e,b
	ld a,(0d440h)
	and a
	ld a,(0cb0eh)
	ld (0d4f4h),a
	jr nz,l5421h
	ld hl,0d418h
	ld (0d41eh),a
	jr l5427h
l5421h:
	ld hl,0d447h
	ld (0d449h),a
l5427h:
	ld (hl),d
	inc hl
	ld (hl),e
	ret
sub_542bh:
	call l45f6h
	call sub_4266h
	call sub_45d7h
	jp sub_4609h
sub_5437h:
	call sub_542bh
	ld hl,0ca42h
	ld a,(hl)
	xor 001h
	ld (hl),a
	jp l4879h
sub_5444h:
	call page_triplet_18
	ld a,(0ca4ah)
	ld hl,l545ch
	call sub_4248h          ; A = l545ch[(0ca4ah)]
	and a
	ret z                   ; 0: leave banks 18-1A mapped
	dec a
	call sub_424dh          ; 1..3 select the pager below
	defw page_pair_1b
	defw page_pair_1d
	defw page_a000_1f
l545ch:
	defb 000h, 001h, 000h, 002h, 001h, 002h, 002h, 000h, 003h, 000h
	defb 000h, 003h, 002h, 002h, 002h, 002h, 002h, 000h, 001h, 003h
	call sub_5488h
	jp after_123_a000_07
	call sub_5488h
	jp after_123_pair_04
	call sub_54a4h
	jp after_123_a000_07
	call sub_54a4h
	jp after_123_pair_04
sub_5488h:
	ld a,(0ca5fh)
	and a
	jr nz,l549bh
	ld a,(0cabah)
	and a
	call z,sub_4365h
	call sub_5fa0h
	jp l5f68h
l549bh:
	call sub_5fafh
	call l5f68h
	jp l54eah
sub_54a4h:
	ld a,(0ca5fh)
	and a
	jp z,l438ah
	call sub_4365h
	call sub_5fafh
	jp l5f68h
l54b4h:
	call 07bf1h
	call 0823ch
	call sub_5726h
	call page_123
	call 0836ch
	call sub_576eh
	call l45f6h
	call sub_4e22h
	call 08475h
	call sub_5437h
	call sub_4609h
	call page_pair_04
	call 088b7h
	jp page_123
	call l54eah
	jp page_a000_07
	call l54eah
	jp page_a000_07
l54eah:
	ld hl,0ca42h
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call sub_54fah
	pop af
	pop hl
	ld (hl),a
	ret
sub_54fah:
	ld a,(0ca5fh)
	and a
	ret z
	exx
	ld a,(0ca42h)
	ld d,a
	ld a,0ffh
	ld hl,0c417h
	ld bc,03838h
	call l46ffh
	call page_pair_04
	call 0984ch
	call 098fbh
	call page_123
	exx
	ret
l551dh:
	ld a,(0d433h)
	and a
	jp nz,l55b6h
	ld hl,0d431h
	ld a,(hl)
	and a
	jr z,l5560h
	inc hl
	ld a,(0ca41h)
	cp (hl)
	jr nz,l5560h
	ld a,(0ca50h)
	cp 004h
	jr c,l555ah
	ld a,002h
	ld (0d430h),a
	push hl
	ld hl,0d7d1h
	set 4,(hl)
	res 3,(hl)
	ld a,001h
	ld (0d4e3h),a
	ld hl,06b85h
	ld (0ca19h),hl
	ld a,0b4h
	ld (0ca18h),a
	call 06be4h
	pop hl
l555ah:
	dec hl
	ld (hl),000h
	jp l5310h
l5560h:
	ld a,(0d433h)
	and a
	jr nz,l5570h
	ld hl,0d430h
	ld a,(hl)
	and a
	ld (hl),000h
	call nz,07c77h
l5570h:
	xor a
	ld (0d300h),a
	inc a
	ld (0d433h),a
	ld hl,0cc00h
	ld bc,0007fh
	call fill_byte
	call sub_55a0h
	call 08281h
	call sub_5444h
	ld de,09ee4h
	ld hl,07af8h
l5590h:
	ld (0ca44h),de
	call sub_58ddh
	call sub_57aeh
	call page_123
	jp sub_5437h
sub_55a0h:
	ld a,(0cb0eh)
	cp 003h
	ld a,088h
	jr c,l55adh
	ld (0cb03h),a
	ret
l55adh:
	ld (0cb05h),a
	ret
	call page_triplet_18
	jr l5590h
l55b6h:
	ld a,(0ca41h)
	sub 002h
	cp 002h
	jr nc,l5560h
	xor a
	ld (0d433h),a
	ld (0ca4bh),a
	ld hl,00501h
	ld (0ca50h),hl
	jp l5310h
	xor a
	jr l55d4h
	ld a,001h
l55d4h:
	ld (0d440h),a
	call 07bf1h
l55dah:
	call sub_5488h
	call 0823ch
	call sub_565fh
	ld (0ca4ch),hl
	call sub_5694h
	call sub_576eh
	xor a
	ld (0dff8h),a
	call 07df4h
	call 08415h
	call l45f6h
	call sub_4fa5h
	call l5f68h
	call 08281h
	call 0836ch
	call 08475h
	call page_04_08
	call 0a0e6h
	call page_123
	call sub_5437h
	call sub_54a4h
	call 0ba53h
	call 08b47h
	call sub_4609h
	call 0b4d1h
	call page_a000_0a
	call 0a0d3h
	call 0a000h
	call 0a82fh
	call after_123_a000_0b
	call 0a601h
	call page_123
	call 0b108h
	call page_a000_0e
	call 0b6c3h
	call page_pair_04
	call 0917ch
	call 0818bh
	call page_a000_08
	call 0a7dah
	call after_123_a000_0a
	call 0be6dh
	call page_123
	call sub_53ffh
	jp 09043h
sub_565fh:
	call page_a000_38
	call sub_5668h
	jp page_123
sub_5668h:
	ld a,(0ca76h)
	ld c,a
	ld hl,0be63h
	call sub_4248h
	ld b,a
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld l,a
	ld a,b
	and 00fh
	ld h,a
	ld a,(0ca50h)
	cp 002h
	ret nz
	ld a,c
	cp 00fh
	jr z,l5690h
	cp 039h
	ret nz
	ld hl,00504h
	ret
l5690h:
	ld hl,00100h
	ret
sub_5694h:
	ld a,(0ca4bh)
	ld b,a
	call sub_569eh
	jp sub_57aeh
sub_569eh:
	call sub_5444h
	push bc
	call sub_56bbh
	pop bc
	ld (0ca44h),hl
	ld l,b
	ld h,000h
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,de
	ld de,0e780h
	add hl,de
	jp sub_58ddh
sub_56bbh:
	ld a,(0ca76h)
	ld hl,064b6h
	call sub_43f6h
	ld de,0e780h
	ex de,hl
	call sub_51e0h
	ld a,(0ca4ah)
	ld b,a
	cp 004h
	jr z,l56dah
l56d3h:
	ld a,b
	ld hl,l56efh
	jp sub_43f6h
l56dah:
	ld a,(0ca76h)
	cp 00fh
	jr z,l56ebh
	cp 010h
	jr z,l56ebh
	sub 012h
	cp 003h
	jr nc,l56d3h
l56ebh:
	ld hl,089f9h
	ret
l56efh:
	xor 056h
	xor c
	or b
	ld d,c
	ld l,e
	dec b
	adc a,(hl)
	add hl,bc
	sbc a,c
	ld d,c
	ld l,e
	ld d,l
	and (hl)
	ld d,c
	ld l,e
	xor 056h
	xor 056h
	call nz,080b9h
	xor e
	dec b
	adc a,(hl)
	dec b
	adc a,(hl)
	xor 056h
	xor 056h
	xor 056h
	xor 056h
	cp c
	or e
	jr nc,$-75
	call page_123
	call sub_4276h
	call sub_589dh
	call sub_57e5h
	jp after_123_pair_04
sub_5726h:
	ld a,(0ca4bh)
	ld b,a
	call sub_589dh
	ld a,(0ca4ah)
	cp 012h
	jr nz,l576bh
	ld a,(0d888h)
	inc a
	jr z,l5741h
	ld a,(0ca4bh)
	cp 002h
	jr z,l575ah
l5741h:
	ld a,(0d881h)
	inc a
	jr z,l576bh
	ld a,(0ca4bh)
	cp 008h
	jr z,l5762h
	cp 003h
	jr nz,l576bh
	ld hl,0caaeh
	ld a,(hl)
	and a
	jr nz,l576bh
	inc (hl)
l575ah:
	ld a,(0ca42h)
	xor 001h
	jp l4452h
l5762h:
	call page_pair_04
	call 089a8h
	jp page_123
l576bh:
	call sub_57aeh
sub_576eh:
	call page_a000_0f
	call 0a005h
	jp page_123
sub_5777h:
	ld a,(0ca4ah)
	cp 012h
	ret nz
	ld a,(0ca4bh)
	ld b,a
	cp 002h
	jr z,l578fh
	cp 003h
	ret nz
	ld a,(0d881h)
	inc a
	ret z
	jr l5794h
l578fh:
	ld a,(0d888h)
	inc a
	ret z
l5794h:
	call sub_589dh
	call sub_57aeh
	call sub_576eh
	ld a,(0ca4bh)
	cp 002h
	ret nz
	ld hl,04050h
	ld d,h
	ld e,l
	ld bc,04020h
	jp l475ah
sub_57aeh:
	ld c,000h
l57b0h:
	xor a
	ld (0d458h),a
	ld (0ca28h),a
	ld (0d446h),a
	ld hl,0dd00h
	ld de,00000h
	ld b,018h
l57c2h:
	push bc
	ld b,018h
	push de
l57c6h:
	push bc
	ld a,(hl)
	rr c
	jr c,l57d1h
	call sub_4a0bh
	jr l57d4h
l57d1h:
	call sub_4a2ch
l57d4h:
	inc hl
	ld a,d
	add a,008h
	ld d,a
	pop bc
	djnz l57c6h
	pop de
	pop bc
	ld a,e
	add a,008h
	ld e,a
	djnz l57c2h
	ret
sub_57e5h:
	ld c,001h
	jr l57b0h
	call 07baah
	ld bc,(0ca50h)
	jr l57feh
	push bc
	ld (0ca50h),bc
	call 07c0eh
	call 07baah
	pop bc
l57feh:
	call 07bf5h
	push af
	call sub_5444h
	pop bc
	push bc
	call sub_588ch
	call sub_57e5h
	call page_123
	call sub_4266h
	call sub_5882h
	call 08475h
	pop bc
	ld a,(0ca4bh)
	push af
	ld a,b
	ld (0ca4bh),a
	call sub_5878h
	pop af
	ld (0ca4bh),a
	call 08b50h
	ld a,(0ca76h)
	or a
	call nz,08b47h
	ld hl,0ca42h
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call sub_5fa0h
	call page_a000_0f
	call 0a000h
	call page_pair_04_0c
	call sub_5fbfh
	call after_123_pair_04
	call 08986h
	call page_04_08
	call 0ae7bh
	call 0a0e6h
	call page_123
	call 08290h
	call 083dch
	pop af
	pop hl
	ld (hl),a
	call page_a000_0a
	call 0be6dh
	call page_pair_04
	call 0818bh
	call page_123
	jp 07c20h
sub_5878h:
	ld a,(0ca76h)
	or a
	jp z,08fdfh
	jp 09043h
sub_5882h:
	ld a,(0ca76h)
	or a
	jp nz,sub_4fa5h
	jp sub_4e22h
sub_588ch:
	ld a,(0ca76h)
	or a
	jr z,sub_589dh
	push bc
	call sub_565fh
	pop bc
	ld (0ca4ch),hl
	jp sub_569eh
sub_589dh:
	call page_a000_38
	ld a,(0ca4ah)
	ld c,a
	ld hl,0bd28h
	call sub_43f6h
	ld a,b
	call sub_4248h
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld de,0ca4ch
	ld (de),a
	ld a,(hl)
	and 00fh
	inc e
	ld (de),a
	call sub_5444h
	call sub_5998h
	ex de,hl
	ld a,c
	ld hl,06000h
	call sub_43f6h
	add hl,de
	ex de,hl
	ld a,c
	ld hl,06028h
	call sub_43f6h
	ld a,(de)
	call sub_43f6h
	ld (0ca44h),hl
	ex de,hl
	inc hl
sub_58ddh:
	ld de,0dd00h
sub_58e0h:
	ld a,006h
l58e2h:
	ex af,af'
	ld b,006h
l58e5h:
	ld a,(hl)
	push de
	exx
	ld bc,(0ca44h)
	ld h,000h
	ld l,a
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,bc
	ld bc,004ffh
	pop de
l58f8h:
	ldi
	ldi
	ldi
	ldi
	ld a,014h
	add a,e
	ld e,a
	jr nc,l5907h
	inc d
l5907h:
	djnz l58f8h
	exx
	inc hl
	inc e
	inc e
	inc e
	inc de
	djnz l58e5h
	ex de,hl
	ld bc,00048h
	add hl,bc
	ex de,hl
	ex af,af'
	dec a
	jp nz,l58e2h
	ret
	ld hl,077efh
	ld de,09ee4h
	call sub_5978h
	jp page_04_08
	ld c,(ix+00ah)
	ld b,(ix+00bh)
	call 07bfch
	ld l,a
	push hl
	call sub_5444h
	call sub_56bbh
	ld (0ca44h),hl
	pop hl
	ld h,000h
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,de
	ld de,0e780h
	add hl,de
	ld de,0e500h
	call sub_58e0h
	jp after_123_pair_04
	ld a,(0ca4ah)
	cp 012h
	ld hl,086cbh
	ld de,0b3b9h
	jr z,l5972h
	cp 00ah
	ld hl,07bd5h
	ld de,0a994h
	jr z,l5972h
	ld hl,0a3c2h
	ld de,0b330h
l5972h:
	call sub_5978h
	jp after_123_pair_04
sub_5978h:
	push de
	push hl
	ld c,(ix+00ah)
	ld b,(ix+00bh)
	call 07bfch
	ld b,a
	call sub_5444h
	call sub_5998h
	pop de
	add hl,de
	inc hl
	pop de
	ld (0ca44h),de
	ld de,0e500h
	jp sub_58e0h
sub_5998h:
	xor a
	ld h,a
	ld l,b
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,de
	ld e,b
	ld d,a
	add hl,de
	ret
	push af
	call sub_59ddh
	pop af
	ld hl,0ca4ah
	ld c,(hl)
	cp (hl)
	jr z,l59c0h
	ld (hl),a
	sub 00bh
	cp 006h
	jr c,l59bbh
	ld c,(hl)
l59bbh:
	call sub_5a52h
	jr l59cch
l59c0h:
	call sub_5488h
	call sub_4cb8h
	call sub_5a7bh
	call sub_54a4h
l59cch:
	xor a
	ld (0cb73h),a
	ld a,(0ca76h)
	and a
	jp z,l5310h
	call sub_5caeh
	jp l55dah
sub_59ddh:
	ld hl,0d8d8h
	ld bc,00007h
	call fill_byte
	call l45f6h
	call sub_4266h
	call sub_45d7h
	call l45f6h
	ld hl,0dc10h
	ld bc,0006fh
	ld a,0e0h
	call l4237h
	call 07baah
	ld hl,0d300h
	ld bc,000ffh
	call fill_byte
	call sub_5a0fh
	jp sub_4609h
sub_5a0fh:
	ld c,000h
	ld a,002h
	ld (0d41ah),a
	ld (0d41fh),a
	ld a,c
	ld (0d416h),a
	ld (0d426h),a
	xor a
	ld (0ca60h),a
	ret
sub_5a25h:
	call sub_59ddh
	ld hl,0ca4ah
	ld c,(hl)
	ld a,(0ca4bh)
	and 07fh
	ld (hl),a
	ld b,a
	ld a,(0d430h)
	cp 002h
	jr nc,l5a4dh
	ld a,b
	dec a
	jr nz,l5a44h
	xor a
	ld (0d430h),a
	jr l5a4dh
l5a44h:
	ld a,b
	cp 007h
	jr nz,l5a4dh
	xor a
	ld (0ca5fh),a
l5a4dh:
	push bc
	call 08257h
	pop bc
sub_5a52h:
	ld a,c
	sub 00bh
	cp 006h
	jr c,l5a6fh
	call sub_4459h
	call sub_5b78h
	call 082a2h
	call l4bech
	call sub_5ba1h
	ld a,(0ca64h)
	and a
	call nz,06a6bh
l5a6fh:
	call sub_51cah
	call page_a000_0f
	call 0a2ebh
	call page_123
sub_5a7bh:
	call 0804eh
	ld hl,00000h
	ld (0cac9h),hl
	ld a,001h
	ld (0cacbh),a
	ld (0cacch),a
	ld (0cacdh),a
	ld a,0ffh
	ld (0d44ah),a
	ld a,(0ca4ah)
	ld b,a
	dec a
	jr nz,l5aa4h
	ld hl,0ca22h
	ld a,(hl)
	and a
	jr nz,l5aa4h
	ld (hl),00ah
l5aa4h:
	ld a,b
	sub 00ch
	ld c,000h
	jr z,l5ab0h
	dec a
	ld c,008h
	jr nz,l5ab4h
l5ab0h:
	ld a,c
	ld (0ca43h),a
l5ab4h:
	call page_6000_0c
	call 067e1h
	call after_123_a000_0a
	call 0bca2h
	call 0bc0fh
	call page_pair_04_0c
	call 068e3h
	call sub_5d9dh
	call page_123
	call 063ebh
	ld a,(0ca4ah)
	cp 012h
	jr nz,l5af8h
	ld a,(0d881h)
	inc a
	jr z,l5af8h
	ld a,001h
	ld (0d8a4h),a
	ld hl,00902h
	ld (0ca50h),hl
	ld a,060h
	ld (0cb03h),a
	ld (0cb05h),a
	ld a,(0ca42h)
	call l4452h
l5af8h:
	call 07bf1h
	call sub_5b33h
	ld a,(0ca4ah)
	cp 010h
	ret z
	ld hl,0c700h
	ld (hl),a
	inc hl
	ld a,(0ca76h)
	ld (hl),a
	inc hl
	ld a,(0cb03h)
	ld (hl),a
	inc hl
	ld a,(0cb05h)
	ld (hl),a
	inc hl
	ld de,(0ca50h)
	ld (hl),e
	inc hl
	ld (hl),d
	ld a,(0ca4ah)
	dec a
	ret nz
	ld a,(0ca4bh)
	and a
	jr z,l5b2dh
	dec a
	dec a
	ret nz
l5b2dh:
	ld a,095h
	ld (0c702h),a
	ret
sub_5b33h:
	xor a
	ld (0d4e2h),a
	ld (0d4e3h),a
	ld (0d4e4h),a
	ld a,(0ca64h)
	and a
	ret nz
	ld a,(0ca5fh)
	and a
	ret nz
sub_5b47h:
	ld a,(0c697h)
	and a
	ret nz
	call 07ce6h
	push hl
	ld de,(0ca20h)
	call 00020h
	pop hl
	ld (0ca20h),hl
	ret z
	ld (0ca19h),hl
	ld a,(0d4ebh)
	and a
	ld a,0b4h
	jr z,l5b6ch
	xor a
	ld (0d4ebh),a
	inc a
l5b6ch:
	ld (0ca18h),a
	jp 06be4h
	call sub_5b47h
	jp after_123_a000_09
sub_5b78h:
	ld hl,0ca42h
	push hl
	ld a,(hl)
	push af
	xor 001h
	ld (hl),a
	call sub_5f98h
	call sub_439dh
	pop af
	pop hl
	ld (hl),a
	ret
sub_5b8bh:
	ld a,(0ca4bh)
	ld b,a
	ld a,(0ca76h)
	and a
	jr nz,l5b9bh
	call sub_589dh
	jp page_123
l5b9bh:
	call sub_569eh
	jp page_123
sub_5ba1h:
	ld de,08000h
	ld hl,0ca4ah
	ld a,(hl)
	sub 00bh
	cp 006h
	jr nc,l5bbfh
	ld c,(hl)
	ld (hl),00bh
	ld b,006h
l5bb3h:
	push hl
	push bc
	call l5bbfh
	pop bc
	pop hl
	inc (hl)
	djnz l5bb3h
	ld (hl),c
	ret
l5bbfh:
	ld a,(0ca4ah)
	ld hl,l5bfeh
	call sub_423eh
	ld b,(hl)
	ld c,000h
l5bcbh:
	push bc
	push de
	push bc
	ld b,c
	call sub_589dh
	call page_123
	pop bc
	ld a,c
	ld (0ca4bh),a
	call 0836ch
	call 05c12h
	ld a,(0c386h)
	ld h,080h
	call 00024h
	di
	pop de
	ld hl,0e900h
	ld bc,00029h
	ldir
	ld a,(0c388h)
	call 0013bh
	ei
	pop bc
	inc c
	djnz l5bcbh
	ret
l5bfeh:
	dec c
	rla
	add hl,bc
	dec d
	jr $+11
	inc h
	dec d
	djnz $+7
	add hl,de
	add hl,bc
	add hl,bc
	rlca
	ld b,005h
	inc b
	ld b,014h
	ld b,0d9h
	ld hl,0e900h
	ld de,(0ca4eh)
	exx
	ld de,0dd00h
	xor a
	ld (0e207h),a
	ld b,018h
l5c24h:
	ld c,018h
l5c26h:
	ld a,(de)
	exx
	cp 081h
	ld c,e
	jr c,l5c2eh
	ld c,d
l5c2eh:
	cp c
	ccf
	call sub_5c9bh
	exx
	inc de
	dec c
	jr nz,l5c26h
	djnz l5c24h
	ld hl,0e900h
	ld de,0e980h
	ld b,018h
l5c42h:
	push bc
	ldi
	ldi
	ldi
	ld a,003h
l5c4bh:
	ex af,af'
	ld b,h
	ld a,l
	add a,003h
	ld c,a
	ld a,(bc)
	and (hl)
	ld (de),a
	inc hl
	inc de
	ex af,af'
	dec a
	jr nz,l5c4bh
	inc hl
	inc hl
	inc hl
	ldi
	ldi
	ldi
	pop bc
	djnz l5c42h
	exx
	ld hl,0e900h
	ld de,0e980h
	exx
	xor a
	ld (0e207h),a
	ld b,037h
l5c74h:
	ld a,006h
l5c76h:
	dec a
	push af
	exx
	ld bc,l5c8fh
	add a,c
	ld c,a
	jr nc,l5c81h
	inc b
l5c81h:
	ld a,(bc)
	call sub_5c95h
	exx
	pop af
	jr nz,l5c76h
	exx
	inc de
	exx
	djnz l5c74h
	ret
l5c8fh:
	ld bc,00806h
	djnz l5cf4h
	add a,b
sub_5c95h:
	ex de,hl
	and (hl)
	ex de,hl
	jr z,sub_5c9bh
	scf
sub_5c9bh:
	rl (hl)
	push hl
	ld hl,0e207h
	inc (hl)
	ld a,(hl)
	cp 008h
	jr c,l5cach
	ld (hl),000h
	pop hl
	inc hl
	ret
l5cach:
	pop hl
	ret
sub_5caeh:
	call sub_5cefh
	ld c,000h
	ld de,08c00h
l5cb6h:
	push bc
	push de
	push bc
	ld b,c
	ld a,c
	ld (0ca4bh),a
	push bc
	call sub_565fh
	pop bc
	ld (0ca4ch),hl
	call sub_569eh
	call page_123
	pop bc
	call 0836ch
	call 05c12h
	ld a,(0c386h)
	ld h,080h
	call 00024h
	pop de
	ld hl,0e900h
	ld bc,00029h
	ldir
	ld a,(0c388h)
	call 0013bh
	pop bc
	inc c
	djnz l5cb6h
	ret
sub_5cefh:
	ld a,(0ca76h)
	ld b,001h
l5cf4h:
	ld hl,l5d03h
l5cf7h:
	ld c,(hl)
	inc c
	ret z
	cp (hl)
	inc hl
	jr z,l5d01h
	inc hl
	jr l5cf7h
l5d01h:
	ld b,(hl)
	ret
l5d03h:
	inc b
	inc bc
	ld b,002h
	jr l5d0bh
	ld h,003h
l5d0bh:
	add hl,hl
	ld b,02ah
	ld (bc),a
	dec l
	ld (bc),a
	ld sp,03804h
	ld (bc),a
	add hl,sp
	ld (bc),a
	rst 38h
sub_5d18h:
	inc hl
	ld c,000h
	cp 0f8h
	jr nz,l5d23h
	ld a,(hl)
	ld c,040h
	inc hl
l5d23h:
	push hl
	push de
	push bc
	call sub_4aeah
	ld bc,00808h
	ld a,(0ca42h)
	and a
	ld a,0c8h
	jr z,l5d36h
	ld a,0d8h
l5d36h:
	call sub_47edh
	pop bc
	pop de
	pop hl
	ret
	ld a,c
	add a,004h
	ld c,a
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	ld (hl),c
	inc l
	inc l
	ret
sub_5d49h:
	call page_a000_06
	jp page_6000_0c
	call page_pair_04_0c
	call 06b42h
	call after_123_pair_04
	ld hl,0d400h
	ld bc,00015h
	call fill_byte
	call 0818bh
	jr l5d82h
	call page_6000_0c
	call 06be6h
	jr l5d82h
	call sub_5d49h
	call 06be6h
	call 06000h
	call 08502h
	jr l5d82h
	call sub_5d49h
	call 06055h
l5d82h:
	jp page_123
	call sub_5d49h
	call 061f8h
	jr l5d82h
	call sub_5d49h
	call 06327h
	jr l5d82h
l5d95h:
	call page_a000_07
	call 0a4a6h
	jr l5d82h
sub_5d9dh:
	call page_pair_04
	call page_a000_38
	call page_6000_0c
	call 06ba5h
	jr l5d82h
	call page_pair_04_0c
	call 07ddch
	jr l5d82h
	call page_pair_04_0c
	call 068e3h
	jr l5d82h
	call page_pair_04_0c
	call 06ab3h
	jr l5d82h
	call after_123_6000_0c
	call 07688h
	jr l5d82h
	call after_123_6000_0c
	call 076e9h
	jr l5d82h
	call after_123_6000_0c
	call 076e9h
	call sub_4650h
	call 07688h
	jp after_123_pair_04
	call page_123
	call sub_5dfdh
	jp page_6000_0c
	call page_123
	call sub_5dfdh
	jp page_04_08
	call page_123
	call sub_5dfdh
	jp after_123_pair_04
sub_5dfdh:
	ld hl,(0ca4ch)
	push hl
	call sub_5e09h
	pop hl
	ld (0ca4ch),hl
	ret
sub_5e09h:
	call sub_45f1h
	call sub_4266h
	call sub_45d7h
	call 07c0eh
	call sub_5b8bh
	ld a,(0d8a4h)
	and a
	jr nz,l5e8ch
	call 08475h
	ld a,(0d433h)
	and a
	jp nz,l5ebch
	call sub_5ef0h
	call 07de2h
	ld a,(0d8c0h)
	and a
	jr nz,l5e6dh
	ld a,(0ca65h)
	and a
	jr nz,l5e6dh
	call page_pair_04
	call page_a000_0e
	call 0b377h
	call after_123_a000_0a
	call 0be6dh
	call 0bc1eh
	call 0a4c9h
	ld hl,0ca42h
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call page_04_08
	call 0a0e6h
	call 0ae7bh
	call page_123
	call 08290h
	call 083dch
	pop af
	pop hl
	ld (hl),a
l5e6dh:
	call sub_5ed4h
	ld a,(0d8c0h)
	or a
	call z,07c20h
	ld a,(0cb21h)
	dec a
	call z,08b70h
	call 0924dh
	call page_a000_0b
	call 0a601h
	call page_123
	jr l5eb6h
l5e8ch:
	call page_a000_0a
	call 0aaa9h
	call page_123
	ld hl,(0c382h)
	push hl
	call page_pair_04
	ld hl,0ca42h
	ld a,(hl)
	push af
	push hl
	xor 001h
	ld (hl),a
	call 089a8h
	pop hl
	pop af
	ld (hl),a
	call 088b7h
	pop hl
	ld a,l
	call page_pair_in_a
	call 07c20h
l5eb6h:
	call sub_4650h
	jp l4606h
l5ebch:
	call sub_5444h
	ld de,09ee4h
	ld hl,07af8h
	ld (0ca44h),de
	call sub_58ddh
	call sub_57e5h
	call page_123
	jr l5eb6h
sub_5ed4h:
	ld a,(0ca4ah)
	cp 012h
	ret z
	ld a,(0ca76h)
	cp 029h
	ret z
	ld a,(0d433h)
	and a
	ret nz
	ld a,(0cb21h)
	cp 008h
	jp nz,l5f70h
	jp l5f78h
sub_5ef0h:
	ld a,(0d8c0h)
	and a
	jp nz,l5d95h
	ld a,(0ca65h)
	and a
	jp nz,0707eh
	jp sub_57e5h
	call page_6000_0c
	call 067e1h
l5f07h:
	jp after_123_a000_0f
	call page_pair_04_0c
	call 069e0h
	jr l5f07h
	call page_pair_04_0c
	call 06ad4h
	jp after_123_pair_04
	call page_123
	call sub_5ef0h
	jr l5f31h
	call page_123
	call sub_5dfdh
	jr l5f31h
	call after_123_6000_0c
	call 07688h
l5f31h:
	jp after_123_a000_09
	call after_123_6000_0c
	call 076e9h
	jr l5f31h
	ld a,008h
l5f3eh:
	jp 0c340h
	ld a,0fah
	jr l5f3eh
	ld a,0fbh
	jr l5f3eh
	ld a,011h
	jr l5f3eh
	ld a,03fh
	jr l5f3eh
	call sub_5f5fh
	jp page_a000_09
	call page_6000_0c
	call 06ce0h
	jr l5f65h
sub_5f5fh:
	call page_6000_0c
	call 06d78h
l5f65h:
	jp page_123
l5f68h:
	call page_6000_0c
	call 06e3ah
	jr l5f65h
l5f70h:
	call page_6000_0c
	call 06e4bh
	jr l5f65h
l5f78h:
	call page_6000_0c
	call 06e4fh
	jr l5f65h
sub_5f80h:
	call page_6000_0c
	call 06e6ch
	jr l5f65h
sub_5f88h:
	call page_6000_0c
	call 06e70h
	jr l5f65h
sub_5f90h:
	call page_6000_0c
	call 06ec8h
	jr l5f65h
sub_5f98h:
	call page_6000_0c
	call 06f41h
	jr l5f65h
sub_5fa0h:
	call page_a000_38
	call page_6000_0c
	xor a
	ld (0d455h),a
	call 072a1h
	jr l5f65h
sub_5fafh:
	call page_a000_38
	call page_6000_0c
	ld a,001h
	ld (0d455h),a
	call 072a1h
	jr l5f65h
sub_5fbfh:
	call page_6000_0c
	call page_a000_38
	call 0746bh
	jr l5f65h
	call page_6000_0c
	call page_a000_38
	call 07462h
	jr l5f65h
	call sub_5f88h
	jr l5fddh
	call sub_5f80h
l5fddh:
	jp page_pair_04
	call sub_5f80h
l5fe3h:
	jp page_a000_07
	call sub_5f98h
	jr l5fe3h
	call sub_5f98h
	jp page_a000_08
sub_5ff1h:
	call RSLREG                     ; primary slot register
	rrca                            ; page 1 slot is bits 2-3
	rrca
	and 003h
	ld c,a
	ld b,000h
	ld hl,EXPTBL                    ; expanded-slot flag for that primary
	add hl,bc
	ld a,(hl)                       ; slot_page2 enables page 2 and returns
