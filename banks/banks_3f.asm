; Bank 3Fh at A000h. page_a000_3f maps this window. The bytes through B7FFh are records.


	ld h,066h
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,a
	ld (hl),c
	ld de,01211h
	ld (02322h),hl
	ld (03323h),hl
	ld (02222h),hl
	ld (00021h),hl
	ld de,00000h
	nop
	ld b,011h
	ld b,d
	jr nz,la021h
la021h:
	nop
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	nop
	ld (de),a
	ld de,02231h
	ld (02222h),hl
	ld de,01111h
	nop
	nop
	nop
	nop
	ld bc,08811h
	jr z,$-118
	sbc a,b
	adc a,l
	xor 099h
	xor d
	xor d
	sbc a,l
	xor d
	xor d
	xor d
	xor c
	jp c,008a9h
	ld hl,00011h
	ld bc,02212h
	ld (02222h),hl
	ld h,066h
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,a
	ld (hl),a
	ld de,02211h
	ld (03333h),hl
	inc sp
	inc sp
	inc sp
	inc sp
	ld (02222h),hl
	jr nz,la068h
la068h:
	ld bc,00010h
	nop
	nop
	inc sp
	inc de
	nop
	nop
	nop
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,b
	ld bc,00321h
	ld (de),a
	ld (02122h),hl
	ld de,01111h
	nop
	djnz la083h
la083h:
	nop
	nop
	ld de,08218h
	adc a,b
	adc a,c
	adc a,b
	sbc a,0e9h
	sbc a,d
	xor d
	xor c
	xor d
	xor d
	xor d
	sbc a,l
	xor d
	sub b
	adc a,b
	ld hl,00010h
	ld de,02222h
	ld (02222h),hl
	ld h,066h
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,a
	ld (hl),a
	ld (hl),d
	inc hl
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	ld (02022h),hl
	nop
	ld bc,00011h
	nop
	inc bc
	inc (hl)
	jr nc,la0c0h
la0c0h:
	nop
	nop
	ld b,066h
	ld h,(hl)
	ld h,(hl)
	nop
	ld (de),a
	djnz la0dbh
	ld (01122h),hl
	ld de,01111h
	ld bc,01000h
	nop
	nop
	ld bc,08811h
	ld (09988h),hl
la0dbh:
	adc a,l
	xor 099h
	xor d
	xor d
	xor d
	xor d
	xor c
	jp c,020a9h
	add a,c
	ld (00100h),hl
	ld de,02222h
	ld (02222h),hl
	ld (06666h),hl
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (03333h),hl
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	ld (00022h),a
	nop
	nop
	nop
	nop
	nop
	nop
	ld b,h
	nop
	ld b,000h
	nop
	ld b,066h
	ld h,(hl)
	ld h,(hl)
	ld h,b
	ld bc,01322h
	ld (de),a
	ld hl,01111h
	ld de,01011h
	ld de,02000h
	ld de,00100h
	ld de,02882h
	adc a,b
	sbc a,b
	sbc a,0e9h
	sbc a,d
	xor d
	xor d
	xor d
	sbc a,l
	xor d
	sub b
	jr z,la148h
	jr nz,la139h
la139h:
	ld de,01211h
	ld (02222h),hl
	ld (06622h),hl
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld (hl),a
la148h:
	ld (hl),a
	ld (hl),a
	ld (hl),d
	ld (03333h),hl
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	ld (00022h),a
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	ld h,(hl)
	nop
	nop
	ld h,(hl)
	ld h,(hl)
	ld h,b
	nop
	nop
	ld (de),a
	jr nz,la19ch
	ld hl,01211h
	ld (01111h),hl
	djnz $+4
	ld bc,01011h
	nop
	ld de,08211h
	adc a,b
	adc a,c
	adc a,l
	sbc a,099h
	xor d
	xor d
	xor c
	jp c,080a9h
	ld hl,00012h
	ld bc,01111h
	ld de,02222h
	ld (02222h),hl
	ld h,066h
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld h,(hl)
	ld h,d
la19ch:
	ld (03333h),hl
	inc sp
	inc sp
	inc sp
	inc sp
	inc sp
	ld (00020h),hl
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	ld b,066h
	nop
	ld h,(hl)
	ld h,(hl)
	nop
	nop
	nop
	ld bc,00122h
	ld de,02212h
	ld (01122h),hl
	nop
	jr nz,$+20
	ld hl,00011h
	nop
	ld de,02218h
	adc a,b
	sbc a,b
	adc a,l
	xor 099h
	xor d
	sbc a,l
	xor d
	sbc a,b
	ex af,af'
	ld hl,00010h
	ld de,01111h
	ld de,02222h
	ld (02222h),hl
	scf
	halt
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld h,(hl)
	ld h,(hl)
	ld (03333h),hl
	inc sp
	inc sp
	inc sp
	inc sp
	ld (00022h),a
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
	ld b,060h
	ld b,000h
	nop
	nop
	nop
	nop
	ld (de),a
	djnz la23ch
	nop
	ld (de),a
	ld (00022h),hl
	ld de,01202h
	ld de,00011h
	nop
	ld bc,08211h
	ld (08889h),hl
	sbc a,0e9h
	xor c
	jp c,080a9h
	add a,c
	ld hl,00100h
	ld de,01111h
	ld de,02212h
	ld (02222h),hl
	inc sp
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld h,(hl)
	ld h,(hl)
la23ch:
	ld h,d
	inc hl
	inc sp
	inc sp
	inc sp
	inc sp
	ld (02222h),a
	nop
	nop
	nop
	nop
	ld b,060h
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
	ld bc,00300h
	nop
	nop
	ld (de),a
	ld (02001h),hl
	ld hl,01111h
	jr nz,$+19
	djnz la269h
la269h:
	ld de,08218h
	ld (08d99h),hl
	xor 09dh
	xor d
	sbc a,b
	ex af,af'
	ld hl,00010h
	ld de,01111h
	ld de,01211h
	ld (02222h),hl
	inc hl
	inc sp
	scf
sub_a283h:
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	halt
	ld h,(hl)
	ld h,(hl)
	ld h,d
	ld (03333h),hl
	inc sp
	inc sp
	inc sp
	ld (00020h),hl
	nop
	nop
	ld b,066h
	ld h,(hl)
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
	djnz la2ach
la2ach:
	djnz la2aeh
la2aeh:
	nop
	ld de,00112h
	ld (01211h),hl
	ld bc,01116h
	nop
	ld bc,08811h
	add a,d
	add hl,hl
	sbc a,b
	sbc a,0eah
	sbc a,c
	add a,b
	add a,d
	ld hl,00100h
	ld de,01111h
	ld de,01211h
	ld (02222h),hl
	inc sp
	inc sp
	inc sp
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld (hl),a
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld h,(hl)
	ld (03323h),hl
	inc sp
	inc sp
	inc sp
	ld (00010h),hl
	nop
	nop
	ld b,066h
	ld h,(hl)
	ld h,b
	nop
	ld de,00010h
	nop
	nop
	nop
	nop
la2f4h:
	nop
	nop
	nop
	nop
	nop
	nop
	ld bc,00300h
	nop
	nop
	ld bc,0cc7fh
	ld hl,(084cch)
	call nz,05545h
	ld d,h
la309h:
	dec sp
	call z,0c386h
	ld b,h
	ld d,(hl)
	ld h,(hl)
	ld h,l
	ld e,h
	ld a,(086cch)
	dec (hl)
	ld d,l
	ld h,(hl)
	ld h,l
	ld d,l
	ld b,l
	add hl,sp
	call z,0c388h
	ld d,h
	ld de,03633h
	ld h,l
	ld d,h
	inc a
	jr c,la2f4h
	adc a,b
	call nz,02211h
	ld b,h
	ld b,e
	ld (hl),044h
	ld (0cc39h),a
	add a,a
	ld (de),a
	inc (hl)
	ld b,h
	inc sp
	inc de
	ld h,d
	ld b,e
	jr c,la309h
	adc a,b
	pop bc
	inc hl
	ld b,l
	ld b,e
	ld (03521h),a
	ld (0cc38h),hl
	adc a,b
	ld de,05423h
	ld b,e
	ld (0c412h),a
	ld b,d
	scf
	call z,0c189h
	ld (de),a
	inc (hl)
	ld d,h
	inc sp
	ld hl,0c311h
	ld (0cc37h),hl
	adc a,c
	pop bc
	inc hl
	ld b,l
	ld b,e
	ld (01c21h),a
	inc e
	inc l
	scf
	call z,01189h
	inc hl
	ld d,h
	ld b,e
	ld (0cc11h),a
la373h:
	call z,0362ch
	call z,0c18ah
	ld (de),a
	inc (hl)
	ld h,h
	inc sp
	ld (0cc11h),hl
	call z,0361ch
	call z,0c18ah
	inc hl
	ld b,l
	ld b,e
	ld (01c21h),a
	call z,01ccch
	ld (hl),0cch
la391h:
	adc a,c
	ld de,06423h
	ld b,e
	ld (0cc11h),a
	call z,036c1h
	call z,0c18ah
	ld (de),a
	inc (hl)
	ld d,h
	inc sp
	ld (0cc11h),hl
	call z,0221ch
	call z,sub_a283h
	ld (hl),d
	and e
	ld de,08acch
	pop bc
	inc hl
	ld b,(hl)
	ld b,e
	ld (01c21h),a
	call z,01ccch
	ld hl,081cch
	ld (hl),e
	inc bc
	ld b,c
	add a,c
	ld (hl),e
	djnz la391h
	adc a,c
	ld de,05423h
	ld b,e
	ld (0cc11h),a
	call z,021c1h
	call z,07382h
	ld b,c
	inc bc
la3d5h:
	call z,04186h
	and e
	ld b,d
	rst 0
	inc a
	ld (hl),e
	ld a,(bc)
	call z,0c18ah
	ld (de),a
	inc (hl)
	ld h,h
	inc sp
	ld (0cc11h),hl
	call z,0201ch
	call z,0c182h
	ld b,c
	inc b
	call z,07288h
	ld b,c
	ld (hl),e
	ld (04111h),hl
	rla
	inc a
	ex af,af'
	call z,0c18ah
	inc de
	ld b,l
	ld b,e
	ld (01c21h),a
	call z,01ccch
	jr nz,la3d5h
	add a,c
	ld (hl),e
	inc bc
	call z,0c79bh
	ld sp,0cc41h
	ld b,c
	ld (hl),e
	call z,0c4cch
	ld de,0c773h
	daa
	daa
	inc a
	or d
	or e
	call z,02311h
	ld h,h
	ld b,e
	ld (0cc11h),a
	call z,021c1h
	call z,02186h
	call z,073cch
	inc d
	inc e
	inc bc
	call z,04182h
	ld (hl),e
la437h:
	inc bc
	call z,04181h
	inc bc
	inc d
	adc a,l
	ld de,04c41h
	pop bc
	ld de,06434h
	inc sp
	ld (0cc11h),hl
	call z,0201ch
	call z,0c785h
	inc a
	rst 0
	ld sp,00641h
	call z,page_a000_36
	rla
	inc a
	dec b
	call z,sub_b38dh
	srl h
	pop bc
	inc hl
	dec (hl)
	ld b,e
	ld (01c21h),a
	call z,01ccch
	jr nz,la437h
	add a,h
	jp nz,0141ch
	inc e
	ex af,af'
	call z,0c493h
	rla
	daa
	inc a
	ld (hl),e
	defb 0cbh,031h ;sli c
	ld b,c
	inc d
	call z,02311h
	ld d,h
la480h:
	ld b,e
	ld (0cc11h),a
	call z,021c1h
	call z,07302h
	dec bc
	call z,0c486h
	inc d
	ld de,01441h
	inc e
	inc bc
	call z,01289h
	inc sp
	ld d,h
	inc sp
	ld (0cc11h),hl
	call z,0201ch
	call z,0c783h
	ld b,c
	ld b,c
	inc de
	call z,0c18ah
	inc hl
	ld b,l
	ld b,e
	ld (01c21h),a
	call z,01ccch
	jr nz,la480h
	add a,d
	pop bc
	inc e
	dec bc
	call z,0c182h
	ld de,0cc06h
	ld (bc),a
	ld de,02488h
	ld b,h
	ld b,e
	ld (0cc11h),a
	call z,020c1h
	call z,0c783h
	scf
	inc a
	ld a,(bc)
	call z,0c185h
	ld (de),a
	ld (04325h),hl
	inc bc
	call z,0138bh
	ld (01111h),hl
	inc sp
	ld (01122h),a
	call z,01ccch
	rra
	call z,0c784h
	inc h
	inc d
	inc e
	dec bc
	call z,01102h
	adc a,c
	inc h
	ld b,h
	ld b,h
	ld b,d
	ld hl,05434h
	ld b,e
	inc sp
	inc bc
	ld de,01c85h
	call z,01ccch
	or e
	ld e,0cch
	add a,e
	call nz,0731ch
	dec c
	call z,01192h
	inc e
	jp 02233h
	inc de
	ld b,l
	ld b,l
	ld b,h
	ld b,h
	ld b,e
	ld sp,0cc11h
	call z,0ccc1h
	ld b,c
	dec bc
	call z,sub_b383h
	rst 0
	inc a
	rrca
	call z,07384h
	inc e
	call z,01241h
	call z,0c29bh
	ld (04533h),hl
	ld b,l
	ld b,h
	ld b,d
	inc e
	call z,01ccch
	call z,073cch
	rst 0
	inc a
	call z,073cch
	srl h
	call z,031c7h
	ld b,c
	inc d
	inc e
	rrca
	call z,04184h
	call z,01ccch
	dec c
	call z,0c202h
	add a,c
	ld c,h
	inc b
	call z,0c29ah
	ld (04523h),hl
	ld b,d
	ld hl,0cccch
	inc e
	call z,041cch
	inc d
	ld de,07372h
	ld b,c
	inc d
	inc e
	rst 0
	ld (0cca3h),hl
	call z,03cc7h
la572h:
	inc c
	call z,0c786h
	ld sp,0cccch
	rst 0
	inc a
	dec c
	call z,0c183h
	inc (hl)
	inc l
	ld b,0cch
	add a,(hl)
	jp nz,02222h
	inc sp
	inc e
	pop bc
	inc b
	call z,0738eh
	call z,04121h
	call z,073cch
	inc d
	inc e
	ld b,c
	call z,0c4cch
	inc e
	inc c
	call z,0c486h
	inc e
	call z,0c2cch
	inc e
	jr la572h
	add a,e
	ld (de),a
	inc (hl)
	ld b,c
	dec b
	call z,04187h
	scf
	inc a
	call z,072cch
la5b3h:
	ld b,c
	inc bc
	call z,06385h
	call z,0c7cch
	inc a
	ld a,(bc)
	call z,07382h
	inc e
	inc bc
	call z,07381h
	add hl,de
	call z,0c184h
	inc hl
	ld b,h
	ld de,0cc05h
	adc a,(hl)
	call nz,04c17h
	call z,0cc21h
	call z,03cc7h
	ld b,d
	call z,0c4cch
	inc e
	ld a,(bc)
	call z,04181h
	inc b
	call z,02181h
	djnz la5b3h
	inc bc
	ld de,01c81h
	ld b,0cch
	add a,h
	ld (de),a
	dec (hl)
	ld b,h
	ld de,0cc05h
	adc a,l
	call nz,0c71ch
	ld c,h
	call z,01473h
	dec de
	ld hl,(0cc3ch)
	call z,0091ch
	call z,07381h
	inc b
	call z,0c782h
	inc a
	rrca
	call z,0c187h
	ld (de),a
	ld (02122h),hl
	ld de,00411h
	call z,0c186h
	inc hl
	ld d,l
	ld b,h
	ld de,0041ch
	call z,sub_b48ch
	call nz,0cc1ch
	ld hl,0c4cch
	inc d
	inc e
	call z,073cch
	add hl,bc
	call z,04181h
	inc b
	call z,0c282h
	inc e
	rrca
	call z,0c184h
	ld (01212h),hl
	inc bc
	ld (01102h),hl
	inc bc
	call z,01186h
	inc sp
	ld d,l
	ld b,h
	ld b,c
	inc e
	inc bc
	call z,0418ch
	ld (hl),d
	call z,03cc7h
	call z,0cacch
	inc a
	call z,041cch
	ex af,af'
	call z,07381h
	dec b
	call z,0a381h
	djnz $-50
	add a,l
	ld (de),a
	ld (04131h),hl
	ld hl,02204h
	adc a,c
	ld de,0cc1ch
	call z,03311h
	ld d,l
	ld h,h
	ld b,c
	inc bc
	call z,0c18ch
	ld hl,0c4cch
	inc e
	call z,024c7h
	inc e
	call z,0c1cch
	ex af,af'
	call z,04181h
	dec b
	call z,02181h
	rrca
	call z,0c19eh
	ld (de),a
	ld (02423h),hl
	inc h
	ld de,01221h
	ld (02122h),hl
	inc e
	call z,011cch
	inc de
	dec (hl)
	ld d,e
	inc e
	call z,0c7cch
	inc a
	call z,0ccc1h
	call z,011c4h
	inc bc
	call z,0c782h
	inc a
	ld b,0cch
	add a,c
	ld (hl),e
	dec b
	call z,0c782h
	inc a
	rrca
	call z,0c283h
	inc sp
	inc sp
	inc bc
	ld (04487h),hl
	ld hl,02241h
	inc sp
	ld (00321h),a
	call z,0c18eh
	inc de
	inc sp
	ld sp,0cccch
	call nz,0cc1ch
	rst 0
	daa
	dec hl
	inc l
	and e
	inc bc
	call z,0c482h
	inc e
	ld b,0cch
	add a,c
	ld hl,0cc05h
	add a,d
	jp nz,00f1ch
	call z,0238dh
	ld (02322h),hl
	inc sp
	inc sp
	ld (02423h),hl
	inc hl
	inc sp
	ld b,h
	ld d,h
	dec b
	call z,0118ch
	inc de
	call z,0c1cch
	and e
	rst 0
	inc (hl)
	inc d
	inc d
	inc e
	ld b,c
	inc b
	call z,01c81h
	dec b
	call z,0c782h
	inc a
	dec b
	call z,07381h
	rrca
	call z,0c384h
	ld b,l
	ld d,l
	ld d,d
	inc bc
	ld (0348bh),hl
	ld b,h
	inc sp
	inc sp
	inc (hl)
	ld b,l
	ld b,d
	call z,01ccch
	inc d
	inc b
	call z,0cb88h
	inc a
	ld b,c
	call nz,0721ch
	call z,004a4h
	call z,0c782h
	inc a
	dec b
	call z,0c482h
	inc e
	dec b
	call z,02181h
	rrca
	call z,0c384h
	ld h,l
	ld h,l
	ld (03303h),hl
	adc a,h
	ld (04421h),hl
	ld b,e
	ld b,h
	ld d,h
	ld hl,0cccch
	jp nz,02c53h
	inc bc
	call z,0c488h
	inc e
	jp z,0cc3ch
	ld hl,041a2h
	inc b
	call z,0c282h
	inc e
	dec b
	call z,0c181h
	dec b
	call z,0ca82h
	inc a
	rrca
	call z,0c28eh
	ld b,(hl)
	ld h,l
	inc hl
	inc (hl)
	inc de
	inc sp
	inc sp
	inc (hl)
	ld (04514h),hl
	ld b,h
	inc l
	inc bc
	call z,02c81h
	inc bc
	call z,0c788h
	inc a
	call z,016c2h
	inc a
	and e
	ld b,c
	dec b
	call z,07381h
	ld b,0cch
	add a,c
	ld (hl),e
	dec b
	call z,0c282h
	inc e
	ld c,0cch
	adc a,a
	call nz,0265ch
	ld d,d
	inc sp
	ld b,e
	ld (03333h),a
	ld b,e
	ld b,h
	ld (04224h),a
	inc e
	rlca
	call z,0c488h
	inc e
	call z,0c473h
	inc e
	ld b,c
	inc e
	dec b
	call z,02181h
	ld b,0cch
	add a,c
	ld hl,0cc04h
	add a,d
	jp z,00f3ch
	call z,0c588h
	ld h,l
	ld h,l
	ld (03133h),hl
	inc sp
	inc sp
	inc bc
	inc (hl)
	add a,e
	ld b,e
	ld h,h
	ld b,d
	ld b,0cch
	add a,(hl)
	pop bc
	rla
	inc a
	call z,041cch
	inc bc
	call z,0cb82h
	inc a
	inc bc
	call z,0c782h
	inc a
	ld b,0cch
	add a,c
	ld (hl),e
	inc b
	call z,0c482h
	inc e
	rrca
	call z,0c28eh
	ld b,(hl)
	ld h,l
	inc hl
	inc (hl)
	inc sp
	inc hl
	inc sp
	ld b,e
	ld b,e
	inc (hl)
	ld b,e
	ld d,h
	ld hl,0cc06h
	add a,l
	and e
	inc d
	inc e
	call z,00473h
	call z,0c482h
	inc e
	inc bc
	call z,0c482h
	inc e
	ld b,0cch
	add a,c
	ld b,c
	inc bc
	call z,0c782h
	inc a
	rrca
	call z,0c48fh
	ld e,h
	ld h,052h
	inc sp
	inc sp
	inc hl
	inc sp
	inc (hl)
	inc (hl)
	inc sp
	inc (hl)
	inc (hl)
	ld h,l
	inc a
	inc b
	call z,0c683h
	ld sp,00341h
	call z,04181h
	dec b
	call z,0c785h
	inc a
	call z,03cc7h
	rlca
	call z,0c786h
	inc a
	call z,024cah
	inc e
	rrca
	call z,0c58fh
	ld h,l
	ld h,l
	inc hl
	inc sp
	ld b,c
	ld (04333h),a
	ld b,e
	inc sp
	ld b,h
	dec (hl)
	ld h,(hl)
	ld c,h
	inc b
	call z,0c482h
	inc e
	inc bc
	call z,07381h
	ld b,0cch
	add a,l
	call nz,02717h
la871h:
	inc h
	inc e
	rlca
	call z,0c485h
	rla
	daa
	inc h
	inc e
	djnz $-50
	adc a,a
	jp nz,06546h
	inc hl
	inc sp
	ld (03433h),a
	inc (hl)
	inc sp
	inc (hl)
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld e,h
	inc bc
	call z,0ca87h
	inc a
	call z,03cc7h
	ld (hl),d
	ld b,c
	rlca
	call z,0c483h
	inc d
	inc e
	add hl,bc
	call z,0c483h
	inc d
	inc e
	djnz la871h
	add a,h
	call nz,0265ch
	ld d,d
	inc b
	inc sp
	adc a,b
	ld b,e
	inc sp
	inc sp
	inc (hl)
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld e,h
	inc bc
	call z,0c489h
	inc e
	ld (hl),e
	inc d
	ld de,0c941h
	sbc a,c
	sbc a,h
	inc h
	call z,0c586h
	ld h,l
	ld h,l
	inc hl
	inc (hl)
	inc hl
	dec b
	inc sp
	add a,l
la8cdh:
	ld b,h
	dec (hl)
	ld h,(hl)
	ld h,l
	inc l
	inc bc
	call z,0c18ah
	call z,0cc41h
	call z,09819h
	adc a,b
	adc a,c
	sbc a,c
	inc hl
	call z,0c286h
	ld b,(hl)
	ld h,l
	inc hl
	ld b,d
	ld (de),a
	inc b
	inc sp
	add a,(hl)
	inc (hl)
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,l
	inc e
	inc bc
	call z,07386h
	rst 0
	call z,019cch
	sbc a,b
	inc b
	adc a,b
	add a,d
	sbc a,c
	sbc a,h
	jr nz,la8cdh
	add a,a
	call nz,0265ch
	ld d,d
	inc sp
	ld hl,00414h
	inc sp
	add a,l
	ld b,h
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	inc b
	call z,0218dh
	pop bc
	call z,0883ch
	defb 0ddh,0d8h,088h ;illegal sequence
	exx
	sbc a,c
	adc a,b
	sbc a,c
	sbc a,h
	rra
	call z,0c587h
	ld h,l
	ld h,l
	inc hl
	inc (hl)
	ld de,00324h
	inc sp
	add a,(hl)
	inc (hl)
	ld b,h
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	inc bc
	call z,0c78fh
	ld sp,la373h
	call z,0cc8dh
	call 0d188h
	ld de,08899h
	sbc a,c
	sbc a,h
	ld e,0cch
	add a,a
	jp nz,06546h
	inc hl
	ld b,d
	ld (de),a
	ld b,e
	inc bc
	inc sp
	add a,(hl)
	ld b,h
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	inc bc
	call z,02490h
	inc e
	ld d,c
	ld b,c
	ld h,e
	and h
	dec h
	call z,0d188h
	ld (09911h),hl
	adc a,b
	sbc a,c
	sbc a,h
	inc e
	call z,0c487h
	ld e,h
	ld h,052h
	inc sp
	ld hl,00314h
	inc sp
	inc bc
	inc (hl)
	ld (bc),a
	ld h,(hl)
	add a,c
	ld d,c
	inc bc
	call z,0c792h
	inc a
	call z,032cch
	adc a,(hl)
	ld d,d
	ld (hl),c
	ld l,h
	adc a,b
	pop de
	ld (01142h),hl
	sbc a,c
	adc a,b
	sbc a,c
	sbc a,h
	dec de
	call z,0c587h
	ld h,l
	ld h,l
	inc hl
	inc (hl)
	ld hl,00324h
	inc sp
	add a,(hl)
	ld b,e
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	inc bc
	call z,01493h
	inc e
	call z,028cch
	pop hl
	ld de,0514ch
	adc a,b
	pop de
la9b4h:
	ld hl,03314h
	ld de,08899h
	sbc a,c
	sbc a,h
	ld a,(de)
	call z,0c294h
	ld b,(hl)
	ld h,l
	inc hl
	ld b,d
	ld (de),a
	ld b,e
	inc sp
	inc sp
	inc (hl)
	inc sp
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	call z,0c7cch
	inc a
	inc bc
	call z,01890h
	pop hl
	ld d,h
	call nz,08d11h
	ld (de),a
	inc d
	ld b,c
	ld b,e
	ld (09911h),hl
	adc a,b
	sbc a,c
	sbc a,h
	jr la9b4h
	add a,a
	call nz,0265ch
	ld d,d
	inc sp
	ld hl,00314h
	inc sp
	add a,(hl)
	ld b,e
	inc (hl)
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	inc bc
	call z,0c282h
	inc e
	inc bc
	call z,09891h
	pop hl
	ld sp,02111h
	adc a,(hl)
	ld (de),a
	inc d
	inc sp
	ld (02232h),a
	ld de,08899h
	sbc a,c
	sbc a,h
	rla
	call z,0c590h
	ld h,l
	ld h,l
	inc hl
	inc (hl)
	ld hl,03324h
	inc sp
	inc (hl)
	inc sp
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	inc bc
	call z,0a381h
	inc bc
	call z,0c193h
	sbc a,c
	pop hl
	ld d,e
	ld sp,08e1dh
	ld (de),a
	ld e,h
	ld h,c
	ld d,e
	ld (03231h),a
	ld de,08899h
	sbc a,c
	sbc a,h
	ld d,0cch
	add a,a
	jp nz,06546h
	inc hl
	ld b,d
	ld (de),a
	ld b,e
	inc b
	inc sp
	add a,l
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	inc bc
	call z,04181h
	inc bc
	call z,0c194h
	adc a,c
	adc a,(hl)
	ld de,0d81dh
	pop hl
	inc h
	inc sp
	ld e,h
	jp 031c3h
	ld b,e
	ld (09921h),a
	adc a,b
	sbc a,c
	sbc a,h
	inc d
	call z,0c487h
	ld e,h
	ld h,052h
	inc sp
	ld hl,00414h
	inc sp
	ld (bc),a
	inc (hl)
	ld (bc),a
	ld h,(hl)
	add a,c
	ld d,c
	inc b
	call z,01c81h
	inc bc
	call z,0c194h
	adc a,c
	sbc a,b
	xor 0e8h
	adc a,b
	pop hl
	ld d,c
	inc de
	dec (hl)
	inc sp
	jp page_a000_09
	ld b,e
	ld (09911h),a
	adc a,c
	sbc a,c
	inc d
	call z,0c587h
	ld h,l
	ld h,l
	inc hl
	inc (hl)
	ld hl,00424h
	inc sp
	add a,l
	ld b,h
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	inc bc
	call z,0ca82h
	inc a
	inc bc
	call z,0c881h
	inc bc
sub_aab5h:
	sbc a,c
	add a,h
	sbc a,b
	xor 012h
	ld (hl),c
	inc bc
	inc sp
	adc a,d
	ld d,e
	jp 0c414h
	inc hl
	ld sp,09811h
	sbc a,c
	sbc a,h
	inc de
	call z,0c287h
	ld b,(hl)
	ld h,l
	inc hl
	ld b,d
	ld (de),a
	ld b,e
	inc bc
	inc sp
	add a,(hl)
	inc (hl)
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	inc bc
	call z,0c482h
	inc e
	inc bc
	call z,0c895h
	sbc a,c
	sbc a,c
	sbc a,b
	adc a,b
	pop hl
	inc h
	ld h,c
	jp 03331h
	inc sp
	ld h,e
	ld a,h
	inc sp
	ld b,d
	ld (01911h),hl
	adc a,c
	sbc a,c
	ld (de),a
	call z,0c487h
	ld e,h
	ld h,052h
	inc sp
	ld hl,00414h
	inc sp
	add a,l
	ld b,h
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	dec b
	call z,01c99h
	call z,099cch
	ret z
	sbc a,c
	sbc a,b
	adc a,b
	xor 012h
	ld b,h
	ld d,(hl)
	ld d,e
	inc de
	ld sp,03333h
	dec (hl)
	inc sp
	ld de,02132h
	ld de,09998h
	ld (de),a
	call z,0c587h
	ld h,l
	ld h,(hl)
	inc hl
	inc (hl)
	ld hl,00324h
	inc sp
	ld (bc),a
	inc (hl)
	add a,h
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	dec b
	call z,0639ah
	ret
	sbc a,c
	sbc a,c
	ret z
	sbc a,c
	sbc a,(hl)
	xor 011h
	inc h
	ld b,h
	ld b,h
	ld b,e
	ld d,e
	call nz,01313h
	inc sp
	inc sp
	ld d,l
	ld (01111h),a
lab53h:
	sbc a,b
	sbc a,c
	sbc a,h
	ld de,087cch
	jp nz,06546h
	inc hl
	ld b,d
	ld (de),a
	ld b,e
	inc b
	inc sp
	add a,l
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	dec b
	call z,0419ah
	ret z
	sbc a,c
	sbc a,h
	ret z
	sbc a,c
	sbc a,l
	ld de,04422h
	ld b,h
	ld b,e
	inc sp
	inc (hl)
	ld e,h
	inc sp
	jp 03313h
	ld (01122h),a
	ld de,08919h
	sbc a,h
	djnz lab53h
	add a,a
	call nz,0265ch
	ld d,d
	inc sp
	ld hl,00314h
	inc sp
	inc bc
	inc (hl)
	ld (bc),a
	ld h,(hl)
	add a,c
	ld d,c
	ld b,0cch
	sbc a,d
	pop bc
	ld a,h
	ld de,0cc2ch
	adc a,c
	sbc a,c
	add a,d
	ld b,h
	ld b,h
	ld b,l
	ld h,h
	inc sp
	inc sp
	ld b,l
	inc a
	dec (hl)
	inc de
	inc sp
	ld b,e
	ld (01122h),hl
	add hl,de
	adc a,c
labb3h:
	sbc a,h
	djnz $-50
	add a,a
	push bc
	ld b,l
	ld d,l
	inc hl
	inc (hl)
	ld hl,00324h
	inc sp
	add a,(hl)
	ld b,e
	ld b,h
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	dec b
	call z,0c99bh
	ret c
	pop bc
	inc sp
	inc e
	call z,099d8h
	sbc a,b
	ld (04444h),hl
	ld (hl),063h
	inc sp
	inc sp
	ld (hl),036h
	call z,01341h
	ld (01122h),hl
	add hl,de
	adc a,c
labe4h:
	sbc a,h
	djnz labb3h
	sub b
	jp nz,page_gfx18
	inc hl
	ld (05312h),a
	inc sp
	inc sp
	inc (hl)
	inc (hl)
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	dec b
	call z,09d02h
	sub d
	jp 0525ch
	call z,089cdh
	sbc a,c
	adc a,b
	ld (04443h),hl
	dec (hl)
	ld h,e
	inc sp
	inc sp
	inc (hl)
	ld (hl),e
	ld d,c
	inc bc
	ld (01184h),hl
	add hl,de
	adc a,c
	sbc a,h
	djnz labe4h
	add a,(hl)
	ld b,d
	inc h
	ld d,d
	inc sp
	dec (hl)
	ld b,h
	inc bc
	inc sp
	add a,(hl)
	ld b,e
	ld b,h
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	dec b
	call z,0c991h
	exx
	call c,0ccc3h
	ld d,d
	inc e
	call z,089d8h
	sbc a,c
	adc a,b
	ld (03333h),hl
	dec (hl)
	ld d,e
	inc bc
	inc sp
	add a,c
	dec (hl)
	inc bc
	ld (01184h),hl
	add hl,de
	adc a,c
	sbc a,h
	rrca
	call z,0c284h
	ld d,h
	ld b,h
	ld b,d
	ld b,033h
	add a,(hl)
	inc (hl)
	ld b,h
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	dec b
	call z,0c990h
	exx
	call c,03411h
	ld (0991ch),hl
	call 089d8h
	sbc a,c
	adc a,b
	ld (03433h),hl
	inc b
	inc sp
	adc a,b
	inc hl
	ld (01211h),hl
	ld hl,09918h
	sbc a,h
	rrca
	call z,0c284h
	ld b,l
	ld b,h
	inc hl
	ld b,033h
	add a,(hl)
	ld b,h
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	dec b
	call z,09d02h
	sbc a,c
	pop bc
	ld sp,02312h
	add hl,de
	sbc a,c
	inc e
	call 089d8h
	sbc a,c
	adc a,b
	ld (04333h),hl
	inc sp
	ld b,e
	jp 02232h
lac9eh:
	ld de,02111h
	sbc a,l
	sbc a,c
	ld de,083cch
	dec (hl)
	ld b,h
	inc hl
	dec b
	inc sp
	add a,(hl)
	inc (hl)
	ld b,h
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	ld b,0cch
	ld (bc),a
	sbc a,l
	adc a,a
	ld de,03313h
	ld de,08199h
	ld de,0cd1ch
	ret c
	adc a,c
	sbc a,c
	adc a,b
	ld (00333h),hl
	ld b,e
	add a,a
	jp 02131h
	ld (08911h),hl
	sbc a,c
	djnz lac9eh
	add a,h
	call nz,map_row
	inc hl
	dec b
	inc sp
	add a,(hl)
	ld b,h
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	dec b
	call z,0c99ch
	exx
	adc a,h
	pop de
	ld de,08911h
	sbc a,c
	inc d
	call z,01c11h
	call 089d8h
	sbc a,c
	adc a,b
	ld (0c334h),hl
	dec (hl)
	ld d,e
	jp 02231h
	add hl,de
lacfdh:
	exx
	sbc a,c
	djnz $-50
	add a,h
	dec h
	ld b,h
	ld b,h
	inc hl
	inc b
	inc sp
	ld (bc),a
	inc (hl)
	add a,l
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	dec b
	call z,0c99ch
	exx
	adc a,b
	call z,08888h
	sbc a,c
	sub c
	ld c,h
	ld de,011c1h
	inc e
	call 089d8h
	sbc a,c
	adc a,b
	ld (04143h),hl
	inc (hl)
	ld d,d
	ld (de),a
	ld (0991dh),hl
	sbc a,h
	djnz lacfdh
	add a,h
	inc h
	ld d,h
	ld b,h
	inc hl
	inc b
	inc sp
	add a,(hl)
	ld b,e
	inc (hl)
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	ld b,0cch
	adc a,c
	ret
	exx
	adc a,b
	adc a,b
	adc a,c
	sbc a,c
	ld de,04c11h
	inc b
	ld de,01c8eh
	call 089d8h
	sbc a,c
	adc a,b
	call z,01313h
	inc hl
	ld (0d921h),hl
	sbc a,c
	ld de,083cch
	inc hl
	ld d,h
	ld b,d
	inc b
	inc sp
	add a,a
	inc (hl)
	inc sp
	ld b,h
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	ld b,0cch
	sbc a,e
	ret
	exx
	adc a,c
	sbc a,c
	sub c
	ld de,02211h
	ld h,0c2h
	inc e
	ld de,01911h
	sbc a,h
	call 089d8h
	sbc a,c
	adc a,b
	ld (02223h),hl
	ld hl,0991dh
	sbc a,c
	ld de,083cch
	jp nz,04244h
	inc b
	inc sp
	add a,a
	ld b,e
	inc (hl)
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	ld b,0cch
	sbc a,e
	ret
	exx
	add a,c
	ld de,01312h
	ld (0224ch),hl
	inc h
	pop bc
	pop bc
	ld (de),a
	add hl,hl
	sbc a,c
	sbc a,h
	call 089d8h
	sbc a,c
	adc a,b
	add a,d
	ld hl,0d918h
	sbc a,c
	adc a,h
	ld de,083cch
	ld c,h
	ld b,h
	ld b,d
	inc bc
	inc sp
	add a,a
	inc (hl)
	inc sp
	ld b,h
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	rlca
	call z,0c99ah
	exx
	adc a,c
	ld de,02213h
	inc h
	jp nz,024c2h
	call z,01111h
	add hl,hl
	adc a,c
	sbc a,c
	call z,0d8cdh
	adc a,c
	sbc a,c
	sbc a,b
	adc a,b
	adc a,c
	sbc a,c
	sbc a,b
	ld de,084cch
	jp nz,04454h
	ld b,d
	inc b
	inc sp
	ld (bc),a
	inc (hl)
	add a,h
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	rlca
	call z,0c995h
	exx
	adc a,c
	sub c
	ld de,01421h
	jp nz,02222h
	ld b,d
	call z,01211h
	sbc a,b
	sbc a,c
	sbc a,h
	call z,0d8cdh
	adc a,b
	inc bc
	sbc a,c
	add a,d
	sbc a,b
	adc a,h
	ld de,084cch
	jp nz,04445h
	inc hl
	inc b
	inc sp
	ld (bc),a
	ld b,e
	add a,h
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	ex af,af'
	call z,09d83h
	sbc a,b
	sub c
	inc bc
	ld de,06c8eh
	ld (05cc2h),hl
	ld de,02211h
	sbc a,b
	sbc a,c
	sbc a,h
	call z,0cdcch
	defb 0ddh,003h,088h ;illegal sequence
	add a,c
	adc a,l
	ld (de),a
	call z,0c284h
	dec (hl)
	ld b,h
	inc hl
	inc bc
	inc sp
	inc bc
	inc (hl)
	ld (bc),a
	ld h,(hl)
	add a,c
	ld d,c
	add hl,bc
	call z,09d90h
	sbc a,b
	sbc a,c
	ld de,02112h
	ld (0c22ch),hl
	ld (011c2h),hl
	ld (08929h),hl
	sbc a,c
	inc b
	call z,0dd03h
	inc de
	call z,04c84h
	inc h
	ld b,h
	inc hl
	inc bc
	inc sp
	add a,(hl)
	ld b,e
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	add hl,bc
	call z,0c990h
	exx
	adc a,c
lae79h:
	ld de,02222h
	ld h,0c2h
	inc l
	ld h,0c2h
	inc e
	ld (08929h),hl
	sbc a,c
	add hl,de
	call z,0c284h
	ld d,h
	ld b,h
	ld b,d
	dec b
	inc sp
	add a,a
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	call z,0070ch
	call z,0c984h
	exx
lae9ch:
	adc a,c
	sub d
	inc bc
	ld (0438ah),hl
	jp nz,02c22h
	jp nz,03323h
	sbc a,b
	sbc a,c
	sbc a,h
	jr lae79h
	add a,h
	jp nz,04445h
	ld b,d
	inc bc
	inc sp
	add a,(hl)
	ld b,e
	inc (hl)
	inc (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	dec bc
	call z,09d90h
laebfh:
	sbc a,b
	sub d
	ld (03222h),hl
	ld l,h
	call z,02c33h
	ld b,h
	ld b,e
	inc sp
	sbc a,b
	sbc a,c
	sbc a,h
	jr lae9ch
	adc a,l
	jp nz,04435h
	inc hl
	inc sp
	inc sp
	inc (hl)
	inc sp
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	dec bc
	call z,09d84h
	sbc a,b
	sbc a,c
	ld (03303h),hl
	adc a,c
	ld (hl),0c4h
	ld (hl),0c4h
	jp 03933h
	adc a,c
	sbc a,c
	jr laebfh
	adc a,l
	ld c,h
	inc h
	ld b,h
	inc hl
	inc sp
	inc sp
	ld b,e
	inc sp
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	dec bc
	call z,0c990h
	exx
	adc a,c
	ld (03333h),hl
	ld (hl),06ch
	ld b,h
	ld (0c32ch),a
	inc (hl)
	add hl,sp
	adc a,c
	sbc a,c
	rla
	call z,0c28dh
	ld d,h
	ld b,h
	ld b,d
	inc sp
	inc sp
	inc (hl)
	inc sp
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	inc c
	call z,0c991h
	exx
	adc a,c
	sub d
	inc sp
	inc sp
	ld b,h
	push bc
	ld c,h
	ld b,h
	inc l
	ld c,h
	inc d
	ld b,d
	sbc a,b
	sbc a,c
	sbc a,h
	ld d,0cch
	adc a,l
	jp nz,04445h
	ld b,d
	inc sp
	inc sp
	ld b,e
	inc sp
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,l
	inc e
	dec c
	call z,09d90h
	sbc a,b
	sub d
	inc sp
	ld b,h
	ld d,l
	ld b,a
	push bc
	call nz,0cc32h
	inc d
	ld b,d
	sbc a,b
	sbc a,c
	sbc a,h
	rla
	call z,0358ch
	ld b,h
	inc hl
	inc sp
	inc (hl)
	inc sp
	inc sp
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,h
	inc e
	dec c
	call z,09d90h
	sbc a,b
	sbc a,c
	ld (05645h),hl
	ld h,(hl)
	ld d,l
	call nz,02243h
	inc (hl)
	ld b,h
	add hl,hl
	adc a,c
	sbc a,c
	dec d
	call z,0c28dh
	ld c,h
	inc h
	ld b,h
	inc hl
	inc sp
	ld b,e
	inc sp
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	ld c,0cch
	sub b
	ret
	exx
	adc a,c
	inc h
	ld d,l
	ld h,(hl)
	ld h,a
	call z,hmmv_origin
	inc sp
	inc (hl)
	ld b,h
	add hl,hl
laf9eh:
	adc a,c
	sbc a,c
	dec d
	call z,0c284h
	ld b,h
	ld b,h
	ld b,d
	inc b
	inc sp
	add a,l
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld h,l
	inc e
	ld c,0cch
	adc a,c
	ret
	exx
	adc a,c
	sub d
	ld b,l
	ld h,(hl)
	ld (hl),h
	ld d,l
	ld l,h
	inc b
	ld b,h
	add a,e
	ld b,d
lafbfh:
	sbc a,b
	sbc a,c
	dec d
	call z,02484h
	ld d,h
	ld b,h
	ld d,d
	inc bc
	inc sp
	add a,l
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,(hl)
	ld d,c
	djnz laf9eh
	adc a,a
	sbc a,l
	sbc a,b
	sub d
	inc (hl)
	ld d,(hl)
	ld h,a
	ld h,(hl)
	push bc
	ld d,h
	ld b,h
	inc sp
	ld b,h
	ld b,d
	sbc a,b
	sbc a,c
	dec d
	call z,0248ch
	ld d,h
	ld b,l
	inc hl
	inc (hl)
	inc sp
	inc sp
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,l
	inc e
	djnz lafbfh
	adc a,a
	sbc a,l
	sbc a,b
	sbc a,c
	ld h,0cch
	ld d,(hl)
	ld h,a
	push bc
	ld b,h
	ld b,e
	inc sp
	ld b,h
	ld b,d
	sbc a,b
	sbc a,c
	inc d
	call z,0c28ch
	ld b,l
	ld b,h
	ld d,d
	inc sp
	ld b,e
	inc sp
	inc sp
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld d,c
	ld de,088cch
	ret
	exx
	adc a,c
	inc l
	ld d,h
	push bc
	ld d,l
	ld a,h
	inc b
	ld b,h
	add a,e
	ld b,d
	sbc a,b
	sbc a,c
	inc d
	call z,0c284h
	ld b,h
	ld b,h
	ld d,d
	inc bc
	inc sp
	add a,l
	inc (hl)
	dec (hl)
	ld h,(hl)
	ld h,l
	ld b,c
	ld de,08fcch
	ret
	exx
	adc a,c
	sub d
	ld b,l
	jp 04454h
	ld b,h
	ld d,l
	ld d,h
	ld b,h
	add hl,hl
	adc a,c
	adc a,c
	inc d
	call z,02384h
	ld d,h
	ld b,l
	inc hl
	inc bc
	inc sp
	add a,l
	ld b,e
	ld d,(hl)
	ld h,(hl)
	ld d,h
	inc e
	ld (de),a
	call z,09d8eh
	sbc a,b
	sub d
	call nz,03355h
	ld b,h
	ld d,l
	ld d,h
	ld b,h
	ld b,h
	add hl,hl
	adc a,c
	adc a,c
	inc de
	call z,0c284h
	inc (hl)
	ld b,h
	ld d,d
	inc bc
	inc sp
	add a,l
	ld b,h
	dec (hl)
	ld h,(hl)
	ld h,l
	ld b,c
	inc de
	call z,09d86h
	sbc a,b
	sbc a,c
	inc l
	call z,00443h
	ld b,h
	add a,h
	ld b,d
	add hl,hl
	adc a,c
	adc a,h
	inc de
	call z,0c28ch
	ld b,l
	ld b,l
	inc hl
	inc sp
	inc sp
	inc (hl)
	inc sp
	ld b,(hl)
	ld h,(hl)
	ld d,c
	inc e
	inc de
	call z,0c98eh
	exx
	adc a,c
	dec h
	ld c,h
	ld b,e
	inc (hl)
	ld b,h
	ld b,h
	ld d,l
	ld (09d98h),a
	sbc a,h
	inc de
	call z,0238bh
	ld b,h
	ld b,l
	inc hl
	inc sp
	inc sp
	ld b,e
	ld b,l
	ld h,(hl)
	ld h,l
	inc e
	inc d
	call z,0c98eh
	exx
	adc a,c
	sub d
	call nz,03333h
	inc (hl)
	ld b,l
	inc sp
	add hl,hl
	adc a,b
	sbc a,l
	sbc a,h
	ld (de),a
	call z,0c28bh
	inc (hl)
	ld b,h
	ld d,d
	inc sp
	inc sp
	inc (hl)
	inc (hl)
	ld h,(hl)
	ld h,l
	ld b,c
	ld d,0cch
	adc a,h
	sbc a,l
	sbc a,b
	sub d
	inc sp
	inc (hl)
	ld b,h
	inc (hl)
	ld b,e
	ld (08998h),hl
	exx
	inc de
	call z,0c28bh
	ld b,h
	ld b,l
	inc hl
	inc sp
	inc (hl)
	ld b,e
	ld b,(hl)
	ld h,(hl)
	ld d,h
	inc e
	ld d,0cch
	adc a,h
	sbc a,l
	sbc a,b
	adc a,c
lb0f3h:
	ld (03434h),hl
	ld b,e
	ld (08899h),hl
	sbc a,l
	adc a,c
	inc de
	call z,0238ah
	ld b,h
	ld d,d
	inc sp
	inc (hl)
	ld b,e
	inc (hl)
	ld h,(hl)
	ld h,l
	ld de,0cc17h
	add a,h
	ret
	exx
	adc a,b
	sbc a,c
	inc bc
	ld (09985h),hl
	adc a,b
	adc a,c
	ret c
	sbc a,h
	ld (de),a
	call z,0c28ah
	inc (hl)
	ld b,l
	ld (04333h),hl
	inc (hl)
	ld d,(hl)
	ld h,l
	ld b,c
	jr lb0f3h
	add a,h
	ret
	adc a,l
	sbc a,c
	adc a,b
	inc bc
	sbc a,c
	add a,h
	adc a,b
	adc a,c
	sbc a,l
	adc a,c
	inc de
	call z,0238ah
	ld b,h
	ld d,d
	inc hl
	inc sp
	ld (06556h),a
	ld d,h
	inc e
	add hl,de
	call z,09883h
	defb 0ddh,099h,003h ;illegal sequence
	adc a,b
	add a,h
	sbc a,c
	sbc a,l
	exx
	sbc a,h
	inc de
	call z,02489h
	ld b,l
	ld (03233h),hl
	ld d,l
	ld h,l
	ld d,h
	ld de,0cc1ah
	add a,e
	ret
	sbc a,b
	defb 0ddh,003h,099h ;illegal sequence
	add a,e
	defb 0ddh,0d8h,09ch ;illegal sequence
	inc de
	call z,0c289h
	inc (hl)
	ld d,d
	inc sp
	ld (06655h),hl
	ld d,l
	ld b,c
	inc e
	call z,0c982h
	sbc a,b
	inc bc
	defb 0ddh,082h,089h ;illegal sequence
	sbc a,c
	inc d
	call z,02389h
	ld b,l
	inc hl
	ld (06655h),hl
	ld d,l
	ld b,c
	inc e
	dec e
	call z,0c981h
	inc bc
	sbc a,c
	add a,c
	sbc a,h
	inc d
	call z,0c289h
	inc (hl)
	ld d,d
	ld (06655h),hl
	ld d,l
	ld b,c
	inc e
	scf
	call z,02388h
	ld b,l
	ld (06656h),hl
	ld d,l
	ld b,c
	inc e
	jr c,$-50
	add a,a
	inc h
	ld d,l
	ld h,(hl)
	ld h,(hl)
	ld d,h
	ld sp,0381ch
	call z,0c286h
	ld b,l
	ld d,l
	ld d,h
	ld b,e
	ld de,0cc3ah
	add a,l
	inc h
	ld d,h
	ld b,e
	ld sp,03b1ch
	call z,01383h
	ld sp,07f1ch
	call z,0cc3bh
	nop
	jp po,002b1h
	or d
	ld (0fab2h),hl
	or c
	ld a,(de)
	or d
	ld a,(010b2h)
	ld a,(de)
	djnz lb1f6h
	ld de,0121ah
	ld a,(de)
	inc de
	add hl,de
	nop
	nop
	ld bc,00001h
	nop
	ld (bc),a
	nop
	inc bc
	ld bc,00002h
	inc b
	ld (bc),a
	dec b
	ld bc,00306h
	inc b
	ld (bc),a
lb1f6h:
	dec b
	ld bc,00306h
	ld bc,00301h
	ld bc,00105h
	dec b
	ld bc,00007h
	ex af,af'
	inc bc
	rlca
	nop
	add hl,bc
	inc b
	ld a,(bc)
	dec b
	add hl,bc
	inc b
	dec bc
	ld (bc),a
	inc c
	ld bc,0030bh
	dec c
	ld (bc),a
	ld c,001h
	dec c
	inc bc
	ex af,af'
	inc bc
	ld a,(bc)
	dec b
	inc c
	ld bc,0010eh
	rrca
	ld b,010h
	ld b,00fh
	ld b,012h
	inc d
	ld (de),a
	dec d
	ld (de),a
	inc d
	inc de
	ex af,af'
	inc d
	ex af,af'
	dec d
	ex af,af'
	inc hl
	ld d,023h
	rla
	inc hl
	jr lb24bh
	ld b,012h
	dec d
	inc d
	ex af,af'
	ex af,af'
	inc d
	inc h
	nop
	inc h
	ld bc,00024h
	inc h
	nop
	inc h
lb24bh:
	ld bc,00024h
	inc h
	ld (bc),a
	inc h
	ld bc,00324h
	inc h
	ld (bc),a
	inc h
	ld bc,00324h
	ld d,009h
	rla
	ld a,(bc)
	jr lb26bh
	jr lb26dh
	dec h
	dec c
	ld h,00eh
	daa
	rrca
	daa
	rrca
	add hl,de
lb26bh:
	inc bc
	ld a,(de)
lb26dh:
	inc c
	dec de
	inc c
	inc e
	inc c
	dec e
	inc bc
	ld e,00ch
	rra
	inc c
	jr nz,lb286h
	ld hl,02201h
	ld bc,00111h
	ld de,0d201h
	or d
	jp (hl)
	or d
lb286h:
	nop
	or e
	ld d,0b3h
	ld sp,04cb3h
	or e
	ld h,(hl)
	or e
	ld a,(hl)
	or e
	sub b
	or e
	and d
	or e
	cp h
	or e
	ret c
	or e
	call p,011b3h
	or h
	dec l
	or h
	ld c,c
	or h
	ld d,(hl)
	or h
	ld h,e
	or h
	ld a,h
	or h
	adc a,c
	or h
	sbc a,(hl)
	or h
	or e
	or h
	ret z
	or h
	sub 0b4h
	push hl
	or h
	call p,004b4h
	or l
	dec de
	or l
	inc sp
	or l
	ld c,(hl)
	or l
	ld h,l
	or l
	ld a,l
	or l
	sbc a,c
	or l
	or (hl)
	or l
	call sub_aab5h
	or (hl)
	and 0b5h
	ex de,hl
	or l
	jp m,00db5h
	or (hl)
	dec b
	inc bc
	adc a,e
	dec c
	dec bc
	dec c
	dec c
	inc bc
	dec bc
	dec bc
	inc bc
	inc bc
	dec c
	dec c
	dec b
	ld c,h
	rlca
	ld c,(hl)
	ld (bc),a
	ld c,h
	ld (bc),a
	ld c,(hl)
	nop
	inc b
	inc bc
	add a,d
	dec c
	inc bc
	inc b
	dec c
	add a,(hl)
	inc bc
	dec bc
	inc bc
	inc bc
	dec c
	dec c
	inc b
	ld c,h
	rlca
	ld c,(hl)
	ld (bc),a
	ld c,h
	inc bc
	ld c,(hl)
	nop
	dec b
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	dec c
	inc b
	dec bc
	add a,e
	inc bc
	dec c
	dec c
	dec b
	ld c,h
	ex af,af'
	ld c,(hl)
	add a,e
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	inc b
	inc bc
	adc a,h
	dec c
	dec bc
	dec bc
	dec c
	dec bc
	dec c
	dec c
	inc bc
	dec bc
	inc bc
	dec bc
	dec bc
	inc b
	ld c,h
	add a,d
	ld c,(hl)
	ld c,h
	rlca
	ld c,(hl)
	ld (bc),a
	ld c,h
	add a,c
	ld c,(hl)
	nop
	dec b
	inc bc
	add a,(hl)
	dec c
	dec bc
	dec bc
	inc bc
	dec c
	dec c
	inc bc
	dec bc
	add a,d
	inc bc
	dec c
	dec b
	ld c,h
	inc bc
	ld c,(hl)
	add a,c
	ld c,h
	inc b
	ld c,(hl)
	ld (bc),a
	ld c,h
	add a,c
	ld c,(hl)
	nop
	inc b
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	inc bc
	inc bc
	dec c
	add a,c
	inc bc
	inc b
	dec bc
	inc b
	ld c,h
	inc bc
	ld c,(hl)
	add a,c
	ld c,h
	dec b
	ld c,(hl)
	ld (bc),a
	ld c,h
	add a,c
	ld c,(hl)
	nop
	dec b
	inc bc
	add a,(hl)
	dec c
	dec bc
	dec bc
	inc bc
	dec c
	dec c
	dec b
	dec bc
	dec b
	ld c,h
	inc bc
	ld c,(hl)
	add a,c
	ld c,h
	inc b
	ld c,(hl)
	ld (bc),a
	ld c,h
	add a,c
	ld c,(hl)
	nop
	dec b
	inc bc
	dec b
	dec c
	add a,d
sub_b383h:
	dec bc
	inc bc
	inc b
	dec c
	dec b
	ld c,h
	ld b,04eh
	add a,c
	ld c,h
sub_b38dh:
	inc b
	ld c,(hl)
	nop
	inc b
	inc bc
	dec b
	dec c
	add a,d
	dec bc
	inc bc
	dec b
	dec c
	inc b
	ld c,h
	ld b,04eh
	add a,c
	ld c,h
	dec b
	ld c,(hl)
	nop
	inc b
	inc bc
	add a,a
	dec c
	dec bc
	dec bc
	dec c
	dec c
	add hl,bc
	add hl,bc
	inc bc
	dec bc
	ld (bc),a
	add hl,bc
	inc b
	ld c,h
	add a,d
	ld c,(hl)
	ld c,h
	dec b
	ld c,(hl)
	inc bc
	ld c,h
	ld (bc),a
	ld c,(hl)
	nop
	inc bc
	inc bc
	add a,a
	dec c
	dec bc
	dec bc
	dec c
	dec c
	add hl,bc
	add hl,bc
	inc bc
	dec bc
	ld (bc),a
	add hl,bc
	add a,c
	dec c
	inc bc
	ld c,h
	add a,d
	ld c,(hl)
	ld c,h
	dec b
	ld c,(hl)
	inc bc
	ld c,h
	inc bc
	ld c,(hl)
	nop
	inc b
	inc bc
	adc a,h
	dec c
	dec bc
	dec bc
	dec c
	inc bc
	dec c
	dec c
	add hl,bc
	dec bc
	dec bc
	inc bc
	dec c
	inc b
	ld c,h
	inc b
	ld c,(hl)
	add a,c
	ld c,h
	inc bc
	ld c,(hl)
	inc bc
	ld c,h
	add a,c
	ld c,(hl)
	nop
	inc bc
	inc bc
	adc a,l
	dec c
	dec bc
	dec bc
	dec c
	inc bc
	dec c
	dec c
	add hl,bc
	dec bc
	dec bc
	inc bc
	dec c
	dec c
	inc bc
	ld c,h
	inc b
	ld c,(hl)
	add a,c
	ld c,h
	inc bc
	ld c,(hl)
	inc bc
	ld c,h
	ld (bc),a
	ld c,(hl)
	nop
	inc b
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	inc bc
	inc bc
	dec c
	add a,c
	add hl,bc
	inc bc
	dec bc
	add a,c
	dec c
	inc b
	ld c,h
	inc bc
	ld c,(hl)
	add a,c
	ld c,h
	inc b
	ld c,(hl)
	inc bc
	ld c,h
	add a,c
	ld c,(hl)
	nop
	inc bc
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	inc bc
	inc bc
	dec c
	add a,c
	add hl,bc
	inc bc
	dec bc
	ld (bc),a
	dec c
	inc bc
	ld c,h
	inc bc
	ld c,(hl)
	add a,c
	ld c,h
	inc b
	ld c,(hl)
	inc bc
	ld c,h
	ld (bc),a
	ld c,(hl)
	nop
	ld b,003h
	inc b
	dec c
	ld (bc),a
	inc bc
	inc b
	dec c
	ld b,04ch
	ld a,(bc)
	ld c,(hl)
	nop
	rlca
	inc bc
	inc b
	dec c
	ld (bc),a
	inc bc
	inc bc
	dec c
	rlca
	ld c,h
	add hl,bc
	ld c,(hl)
	nop
	inc b
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	inc bc
	dec b
	dec bc
	add a,e
	dec c
	inc bc
	dec c
	inc b
	ld c,h
	inc bc
	ld c,(hl)
	add a,c
	ld c,h
	ld b,04eh
	add a,d
	ld c,h
	ld c,(hl)
	nop
	inc b
	dec c
	dec b
	inc bc
	inc bc
	dec c
	ld (bc),a
	inc bc
	ld (bc),a
	dec c
	djnz lb4d6h
	nop
	dec b
	inc bc
	add a,c
sub_b48ch:
	dec c
	inc bc
	dec bc
	inc bc
	dec c
	inc bc
	dec bc
	add a,c
	dec c
	dec b
	ld c,h
	rlca
	ld c,(hl)
	inc bc
	ld c,h
	add a,c
	ld c,(hl)
	nop
	dec b
	inc bc
	add a,c
	dec c
	inc bc
	dec bc
	inc bc
	dec c
	inc bc
	dec bc
	add a,c
	dec c
	dec b
	ld c,h
	rlca
	ld c,(hl)
	inc bc
	ld c,h
	add a,c
	ld c,(hl)
	nop
	dec b
	inc bc
	add a,a
	dec c
	dec bc
	dec bc
	dec c
	dec bc
	dec c
	inc bc
	inc b
	dec c
	dec b
	ld c,h
	dec b
	ld c,(hl)
	add a,c
	ld c,e
	dec b
	ld c,(hl)
	nop
	inc c
	dec c
	ld (bc),a
	inc bc
	add a,d
	dec c
	inc bc
	inc c
	ld c,(hl)
	ld (bc),a
	ld c,h
	ld (bc),a
	ld c,(hl)
	nop
lb4d6h:
	inc c
	dec c
	add a,h
	inc bc
	dec c
	inc c
	dec bc
	inc c
	ld c,(hl)
	add a,h
	ld c,h
	ld c,(hl)
	ld c,e
	ld c,(hl)
	nop
	inc c
	dec c
	add a,h
	inc bc
	dec c
	inc c
	inc c
	inc c
	ld c,(hl)
	add a,h
	ld c,h
	ld c,(hl)
	ld c,e
	ld c,e
	nop
	dec b
	dec bc
	add a,d
	dec c
	inc bc
	ld b,00dh
	add a,e
	dec bc
	inc bc
	dec c
	dec b
	ld c,h
	dec bc
	ld c,(hl)
	nop
	dec b
	inc bc
	adc a,e
	dec c
	dec bc
	dec bc
	dec c
	dec c
	dec bc
	dec bc
	inc c
	inc c
	dec bc
	dec c
	dec b
	ld c,h
	rlca
	ld c,(hl)
	ld (bc),a
	ld c,e
	ld (bc),a
	ld c,(hl)
	nop
	inc b
	inc bc
	add a,c
	dec c
	inc bc
	dec bc
	adc a,b
	dec c
	inc bc
	dec bc
	dec bc
	inc bc
	inc bc
	dec c
	dec c
	inc b
	ld c,h
	add hl,bc
	ld c,(hl)
	add a,e
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	inc b
	inc bc
	add a,l
	dec c
	dec bc
	inc bc
	dec bc
	dec bc
	inc b
	dec c
	add a,e
	inc bc
	dec c
	dec c
	inc b
	ld c,h
	ld (bc),a
	ld c,(hl)
	add a,c
	ld c,h
	ld b,04eh
	add a,e
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	dec b
	inc bc
	add a,c
	dec bc
	inc bc
	dec c
	ld (bc),a
	dec bc
	add a,l
	inc bc
	dec c
	inc bc
	dec c
	dec c
	ld b,04ch
	rlca
	ld c,(hl)
	add a,e
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	ld (bc),a
	dec bc
	ld (bc),a
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	dec c
	inc b
	dec bc
	add a,c
	inc bc
	inc bc
	dec c
	inc b
	ld c,h
	ex af,af'
	ld c,(hl)
	add a,c
	ld c,h
	inc bc
	ld c,(hl)
	nop
	inc bc
	dec bc
	add a,a
	inc bc
	dec c
	dec bc
	dec c
	inc bc
	dec bc
	dec bc
	inc bc
	dec c
	add a,e
	inc bc
	dec c
	dec c
	inc b
	ld c,h
	ld b,04eh
	add a,(hl)
	ld b,e
	ld c,(hl)
	ld c,(hl)
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	inc bc
	dec bc
	adc a,l
	inc bc
	dec c
	dec bc
	dec bc
	dec c
	dec bc
	dec c
	dec bc
	dec c
	dec c
	inc bc
	dec c
	dec c
	inc b
	ld c,h
	dec b
	ld c,(hl)
	add a,c
	ld c,e
	inc bc
	ld c,(hl)
	add a,e
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	inc b
	inc bc
	adc a,c
	dec c
	inc bc
	dec c
	dec c
	inc bc
	inc bc
	dec bc
	inc bc
	inc bc
	inc bc
	dec c
	inc b
	ld c,h
	rlca
	ld c,(hl)
	ld (bc),a
	ld c,h
	inc bc
	ld c,(hl)
	nop
	inc b
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	dec c
	dec b
	dec bc
	add a,e
	inc bc
	dec c
	dec c
	inc b
	ld c,h
	add a,d
	ld c,(hl)
	ld c,h
	rlca
	ld c,(hl)
	add a,e
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	djnz lb5efh
	djnz lb632h
	nop
	ld a,(bc)
	dec c
	inc bc
	inc bc
lb5efh:
	add a,e
	dec c
	inc bc
	dec c
	ld a,(bc)
	ld c,(hl)
	inc bc
	ld c,h
lb5f7h:
	inc bc
	ld c,(hl)
	nop
	ld a,(bc)
	dec c
	ld (bc),a
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	dec c
	ld a,(bc)
	ld c,(hl)
	ld (bc),a
	ld c,h
	add a,h
	ld c,(hl)
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	ld a,(bc)
	dec c
	ld (bc),a
	inc bc
	add a,h
	dec c
	dec bc
	dec bc
	dec c
	ld a,(bc)
	ld c,(hl)
	ld (bc),a
	ld c,h
	add a,h
	ld c,(hl)
	ld c,h
	ld c,h
	ld c,(hl)
	nop
	ld d,(hl)
	or (hl)
	ld h,e
	or (hl)
	ld l,h
	or (hl)
	ld (hl),l
	or (hl)
	ld a,(hl)
	or (hl)
	adc a,e
	or (hl)
	sub h
	or (hl)
	sbc a,l
	or (hl)
	xor d
	or (hl)
lb632h:
	cp e
	or (hl)
	out (0b6h),a
	jp (hl)
	or (hl)
	call m,005b6h
	or a
	dec de
	or a
	jr nc,lb5f7h
	ld b,c
	or a
	ld d,b
	or a
	ld h,d
	or a
	halt
	or a
	add a,h
	or a
	sbc a,e
	or a
	adc a,c
	or h
	sbc a,(hl)
	or h
	or e
	or h
	or c
	or a
	cp h
	or a
	inc b
	dec c
	inc bc
	inc bc
	inc b
	dec c
	dec b
	inc bc
	dec bc
	ld c,(hl)
	dec b
	ld c,h
	nop
	ld a,(bc)
	dec c
	ld b,003h
	ld a,(bc)
	ld c,(hl)
	ld b,04ch
	nop
	ex af,af'
	dec c
	ex af,af'
	inc bc
	add hl,bc
	ld c,(hl)
	rlca
	ld c,h
	nop
	ex af,af'
	dec c
	ex af,af'
	inc bc
	ld a,(bc)
	ld c,(hl)
	ld b,04ch
	nop
	ld b,00dh
	add a,c
	inc bc
	inc b
	dec c
	dec b
	inc bc
	dec bc
	ld c,(hl)
	dec b
	ld c,h
	nop
	rlca
	dec c
	add hl,bc
	inc bc
	add hl,bc
	ld c,(hl)
	rlca
	ld c,h
	nop
	dec b
	dec c
	dec bc
	inc bc
	rlca
	ld c,(hl)
	add hl,bc
	ld c,h
	nop
	inc b
	dec c
	dec b
	inc bc
	inc bc
	dec c
	ld (bc),a
	inc bc
	ld (bc),a
	dec c
	djnz lb6f7h
	nop
	ex af,af'
	inc bc
	add a,l
	dec c
	dec c
	inc bc
	dec c
	dec bc
	inc bc
	dec c
	dec bc
	ld c,(hl)
	add a,c
	ld b,e
	inc b
	ld c,(hl)
	nop
	ld (bc),a
	dec c
	add a,(hl)
	dec bc
	dec c
	inc bc
	dec bc
	dec bc
	dec c
	ex af,af'
	inc bc
	dec b
	ld c,(hl)
	ld (bc),a
	ld c,h
	add a,c
	ld b,e
	dec b
	ld c,(hl)
	add a,e
	ld c,h
	ld c,(hl)
	ld c,(hl)
	nop
	adc a,b
	dec c
	dec bc
	dec c
	inc bc
	dec bc
	dec bc
	dec c
	inc bc
	inc bc
	dec c
	dec b
	inc bc
	ld b,04eh
	add a,c
	ld c,e
	inc b
	ld c,(hl)
	dec b
	ld c,h
	nop
	dec b
	dec c
	add a,l
	dec bc
	dec c
	dec bc
	inc bc
	dec c
	ld b,003h
	inc b
	ld c,(hl)
	add a,e
	ld b,e
lb6f7h:
	ld c,(hl)
	ld c,e
	add hl,bc
	ld c,(hl)
	nop
	ld b,00dh
	ld a,(bc)
	inc bc
	add hl,bc
	ld c,(hl)
	rlca
	ld c,h
	nop
	adc a,b
	dec c
	dec bc
	dec c
	inc bc
	dec bc
	dec bc
	dec c
	dec c
	ex af,af'
	inc bc
	inc b
	ld c,(hl)
	ld (bc),a
	ld c,h
	add a,e
	ld b,e
	ld c,(hl)
	ld c,(hl)
	rlca
	ld c,h
	nop
	ld (bc),a
	dec c
	add a,l
	inc bc
	dec bc
	dec bc
	dec c
	inc bc
	inc bc
	dec c
	ld b,003h
	dec b
	ld c,(hl)
	add a,c
	ld c,e
	inc b
	ld c,(hl)
	ld b,04ch
	nop
	inc bc
	dec c
	add a,c
	inc bc
	inc bc
	dec bc
	add a,e
	inc bc
	dec c
	dec c
	ld b,003h
	dec bc
	ld c,(hl)
	dec b
	ld c,h
	nop
	ex af,af'
	inc bc
	add a,c
	dec bc
	rlca
	inc bc
	dec b
	ld c,h
	inc b
	ld c,(hl)
	add a,c
	ld c,h
	ld b,04eh
	nop
	inc bc
	dec bc
	add a,(hl)
	inc bc
	dec c
	dec bc
	dec bc
	inc bc
	inc bc
	inc b
	dec bc
	inc bc
	dec c
	inc b
	ld c,h
	inc c
	ld c,(hl)
	nop
	ld (bc),a
	inc bc
	adc a,b
	dec c
	dec bc
	dec bc
	inc bc
	dec bc
	dec bc
	dec c
	dec c
	inc bc
	dec bc
	inc bc
	dec c
	ld (bc),a
	ld c,h
	ld c,04eh
	nop
	ld a,(bc)
	inc bc
	add a,(hl)
	dec c
	dec bc
	dec bc
	inc bc
	dec c
	dec bc
	ld a,(bc)
	ld c,h
	ld b,04eh
	nop
	add a,h
	dec c
	inc bc
	inc bc
	dec c
	inc b
	dec bc
	add a,h
	inc bc
	dec bc
	dec bc
	inc c
	inc b
	inc bc
	ex af,af'
	ld c,(hl)
	inc bc
	ld c,h
	add a,c
	ld b,e
	inc b
	ld c,h
	nop
	ld (bc),a
	inc bc
	add a,l
	dec c
	dec bc
	dec bc
	dec c
	inc bc
	inc bc
	dec bc
	ld b,00dh
	ld b,04eh
	ld (bc),a
	ld c,h
	add a,d
	ld c,(hl)
	ld c,h
	ld b,04eh
	nop
	add a,e
	dec bc
	dec c
	dec c
	dec b
	dec bc
	ex af,af'
	inc bc
	djnz $+80
	nop
	jr nz,lb7beh
lb7beh:
	nop
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
; B800h. Clears carry and returns.
clr_cy:
	or a
	ret
; B802h. Calls BDFFh, BEE1h, BF2Fh, BEF8h, BF0Eh, BF21h, BF50h, and BAD0h.
eight:
	call sub_bdffh
	call sub_bee1h
	call sub_bf2fh
	call sub_bef8h
	call sub_bf0eh
	call sub_bf21h
	call sub_bf50h
	call sub_bad0h
	call sub_b94dh
	ld a,(0ca3eh)
	and a
	jp nz,lb95bh
	ld a,007h
	call SNSMAT
	cpl
	and 010h
	jp z,lb837h
	ld hl,00001h
	ld (0ca3eh),hl
	scf
	ret
; B837h. HL is edge_id. DE is D900h. BC is cell0 and cell1.
hl_edge:
lb837h:
	ld hl,0ca41h
	ld de,0d900h
	ld bc,(0ca50h)
	ld a,000h
	push bc
	call SNSMAT
	pop bc
	cpl
	and a
	jp nz,lb8f9h
	ld a,001h
	push bc
	call SNSMAT
	pop bc
	cpl
	and 003h
	jp nz,lb91bh
	ld a,002h
	push bc
	call SNSMAT
	pop bc
	cpl
	and 0c0h
	jp nz,lb924h
	ld a,003h
	push bc
	call SNSMAT
	pop bc
	cpl
	and a
	jp nz,lb92dh
	ld a,001h
	push bc
	call SNSMAT
	pop bc
	rla
	jp nc,lb8cbh
	ld a,002h
	push bc
	call SNSMAT
	pop bc
	rra
	jp nc,lb8d4h
	ld a,009h
	push bc
	call SNSMAT
	pop bc
	cpl
	rla
	jr c,lb8b9h
	rla
	rla
	jr c,lb8b0h
	ld a,00ah
	push bc
	call SNSMAT
	pop bc
	cpl
	rra
	rra
	jr c,lb8c2h
	rra
	rra
	ret nc
	inc c
	call sub_b93ch
	ret z
	ld (hl),001h
	or a
	ret
; B8B0h. Counts C down and calls B93Ch. Returns when that is Z.
dec_cg:
lb8b0h:
	dec c
	call sub_b93ch
	ret z
	ld (hl),002h
	or a
	ret
; B8B9h. Counts B down and calls B93Ch. Returns when that is Z.
dec_bg:
lb8b9h:
	dec b
	call sub_b93ch
	ret z
	ld (hl),003h
	or a
	ret
; B8C2h. Counts B up and calls B93Ch. Returns when that is Z.
inc_bg:
lb8c2h:
	inc b
	call sub_b93ch
	ret z
	ld (hl),004h
	or a
	ret
; B8CBh. The byte at CA22h compared with 8.
cp_08g:
lb8cbh:
	ld hl,0ca22h
	ld a,(hl)
	cp 008h
	ret nc
	inc (hl)
	ret
; B8D4h. The byte at CA22h of 0 takes the other path.
z_22:
lb8d4h:
	ld hl,0ca22h
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ret
; B8DCh. The byte at DE compared with 87h.
cp_87:
lb8dch:
	ld a,(de)
	cp 087h
	ld hl,00501h
	jr z,lb8f5h
	cp 086h
	ld hl,00702h
	jr z,lb8f5h
	cp 08fh
	ld hl,00602h
	jr z,lb8f5h
	ld hl,00701h
lb8f5h:
	ld (0ca50h),hl
	ret
; B8F9h. B is 7 and C is 0.
b_07:
lb8f9h:
	push bc
	ld b,007h
	ld c,000h
lb8feh:
	rra
	jr c,lb904h
	inc c
	djnz lb8feh
lb904h:
	ld a,c
	pop bc
lb906h:
	push af
	ld a,c
	inc a
	add a,a
	add a,a
	add a,a
	add a,a
	add a,b
	call sub_b948h
	pop af
	set 7,a
	ld (de),a
	ld a,001h
	ld (hl),a
	jp lb8dch
; B91Bh. Rotates A right. Carry selects A of 8.
rra_8:
lb91bh:
	rra
	ld a,008h
	jr c,lb922h
	ld a,009h
lb922h:
	jr lb906h
; B924h. Rotates A left. Carry selects A of 0Bh.
rla_b:
lb924h:
	rla
	ld a,00bh
	jr c,lb92bh
	ld a,00ah
lb92bh:
	jr lb906h
; B92Dh. B is 7 and C is 0Ch.
b_07c:
lb92dh:
	push bc
	ld b,007h
	ld c,00ch
	rra
	jr c,lb904h
	inc c
	djnz lb8feh
	ld a,c
	pop bc
	jr lb906h
; B93Ch. Shifts C left twice into A.
shl_c:
sub_b93ch:
	ld a,c
	add a,a
	add a,a
	add a,a
	add a,a
	add a,b
	call sub_b948h
	ld a,(de)
	inc a
	ret
; B948h. Adds A to E.
add_eg:
sub_b948h:
	add a,e
	ld e,a
	ret nc
	inc d
	ret
; B94Dh. Reads keyboard row 0Ah and tests bit 7.
row_0a:
sub_b94dh:
	ld a,00ah
	call SNSMAT
	bit 7,a
	ret nz
	ld a,001h
	ld (0e257h),a
	ret
; B95Bh. Reads keyboard row 7 and complements it.
row_07:
lb95bh:
	ld a,007h
	call SNSMAT
	cpl
	and 004h
	jp nz,lb9c4h
	ld a,(0ca3eh)
	cp 002h
	jp z,lba92h
	cp 003h
	jp z,lbaf0h
	ld a,007h
	call SNSMAT
	cpl
	and 008h
	jp nz,lba12h
	ld a,008h
	call SNSMAT
	bit 1,a
	jp z,lba80h
	xor a
	call SNSMAT
	cpl
	rra
	jp c,lb9b4h
	rra
	jp c,lb9b8h
	rra
	jp c,lb9bdh
	rra
	jp c,lb9afh
	ld a,008h
	call SNSMAT
	cpl
	rla
	rla
	ld hl,0ca3fh
	jr c,lba09h
	rla
	jr c,lba06h
	scf
	ret
; B9AFh. A is 3 and it jumps to B9BFh.
a_03g:
lb9afh:
	ld a,003h
	jp lb9bfh
; B9B4h. A is 0 and it jumps to B9BFh.
a_00g:
lb9b4h:
	xor a
	jp lb9bfh
; B9B8h. A is 1 and it jumps to B9BFh.
a_01g:
lb9b8h:
	ld a,001h
	jp lb9bfh
; B9BDh. A is 2 and it calls BB4Bh.
a_02g:
lb9bdh:
	ld a,002h
lb9bfh:
	call sub_bb4bh
	scf
	ret
; B9C4h. Writes VDP register 17h with B of 0.
vdp_17:
lb9c4h:
	ld b,000h
	ld c,017h
	call WRTVDP
	ld a,(0ca3eh)
	cp 002h
	jr nz,lb9fah
	ld bc,06201h
	call WRTVDP
	ld de,0da00h
	ld hl,0e800h
	ld bc,00020h
	ldir
	ld de,0dc00h
	ld hl,0e820h
	ld bc,00009h
	ldir
	ld hl,0c060h
	ld de,0c060h
	ld bc,04060h
	call sub_bb8ch
lb9fah:
	xor a
	ld (0ca3eh),a
	ld a,(0ca42h)
	call sub_bb4bh
	or a
	ret
; BA06h. Counts the byte at HL down.
dn_hlg:
lba06h:
	dec (hl)
	jr lba0ah
; BA09h. Counts the byte at HL up. C is 17h.
up_hlg:
lba09h:
	inc (hl)
lba0ah:
	ld b,(hl)
	ld c,017h
	call WRTVDP
	scf
	ret
; BA12h. Stores 2 at CA3Eh. BC is 6301h.
st_3e:
lba12h:
	ld a,002h
	ld (0ca3eh),a
	ld bc,06301h
	call WRTVDP
	ld hl,0da00h
	ld de,0e800h
	ld bc,00020h
	ldir
	ld hl,0dc00h
	ld de,0e820h
	ld bc,00009h
	ldir
	ld hl,0da00h
	ld de,0da01h
	ld bc,0001fh
	ld (hl),007h
	ldir
	ld de,0dc00h
	ld hl,lba77h
	ld bc,00009h
	ldir
	ld hl,0c060h
	ld bc,04060h
	ld a,(0ca42h)
	ld d,a
	ld a,0ffh
	call sub_bbddh
	ld hl,0c868h
	call sub_ba6bh
	ld hl,0c890h
	call sub_ba6bh
	ld hl,0dc03h
	jr lbab9h
; BA6Bh. DE is 2020h and C is 0Dh. A is vram_page.
de_2020:
sub_ba6bh:
	ld de,02020h
	ld c,00dh
	ld a,(0ca42h)
	call sub_bc8ah
	ret
lba77h:
	ld l,b
	ret z
	nop
	nop
	sub b
	ret z
	inc b
	nop
	ret c
lba80h:
	ld a,003h
	ld (0ca3eh),a
	ld a,060h
	ld (0dc10h),a
	ld (0dc11h),a
	xor a
	ld (0dc13h),a
	ret
; BA92h. Calls BCBEh and BD41h. HL is DC02h.
c_dc02:
lba92h:
	call sub_bcbeh
	call sub_bd41h
	ld hl,0dc02h
	ld de,0dc06h
	ld a,(0ca07h)
	rra
	jr c,lbab1h
	rra
	jr nc,lbacbh
	ld a,(hl)
	sub 008h
	ld (hl),a
	ld a,(de)
	sub 008h
	ld (de),a
	jr lbab9h
; BAB1h. Adds 8 to the byte at HL.
add_08g:
lbab1h:
	ld a,(hl)
	add a,008h
	ld (hl),a
	ld a,(de)
	add a,008h
	ld (de),a
lbab9h:
	ld b,001h
	push de
	ld de,0ec74h
	call sub_bceeh
	pop hl
	ld b,001h
	ld de,0ec9ch
	call sub_bceeh
lbacbh:
	call sub_bce0h
	scf
	ret
; BAD0h. E25Fh of 0 takes the other path.
z_e25f:
sub_bad0h:
	ld a,(0e25fh)
	or a
	jr z,lbae2h
	call sub_bcbeh
	ld hl,0cb03h
	ld de,0cb05h
	jp lbab9h
; BAE2h. Reads keyboard row 4 and tests bit 5.
row_04:
lbae2h:
	ld a,004h
	call SNSMAT
	bit 5,a
	ret nz
	ld a,001h
	ld (0e25fh),a
	ret
; BAF0h. Calls BCBEh and stores 18h at DC12h.
st_dc12:
lbaf0h:
	call sub_bcbeh
	ld a,018h
	ld (0dc12h),a
	call sub_bb23h
	call sub_bb0dh
	ld hl,0dc10h
	inc (hl)
	ld de,0dc11h
	call lbab9h
	ld hl,0dc10h
	dec (hl)
	ret
; BB0Dh. Counts DC13h up and masks it to 0Fh.
msk_13:
sub_bb0dh:
	ld a,(0dc13h)
	inc a
	and 00fh
	ld (0dc13h),a
	ld hl,0da40h
	ld de,0da41h
	ld (hl),a
	ld bc,0000fh
	ldir
	ret
; BB23h. Reads keyboard row 8 and complements it.
row_08:
sub_bb23h:
	ld a,008h
	call SNSMAT
	cpl
	and 0f0h
	ret z
	call sub_bb33h
	ld a,(hl)
	add a,b
	ld (hl),a
	ret
; BB33h. HL is DC10h. B is FFh.
hl_dc10:
sub_bb33h:
	ld hl,0dc10h
	ld b,0ffh
	bit 5,a
	ret nz
	ld b,001h
	bit 6,a
	ret nz
	ld hl,0dc11h
	ld b,0ffh
	bit 4,a
	ret nz
	ld b,001h
	ret
; BB4Bh. Stores A at FAF5h and shifts it left twice.
st_faf5:
sub_bb4bh:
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
	call sub_bb6eh
	ld a,(0f3e3h)
	and 00fh
	or e
	ld b,a
	ld c,004h
	call sub_bb6eh
	ret
; BB6Eh. A is C. The byte at 0007h plus 1 becomes the port.
out_port:
sub_bb6eh:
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
; BB80h. A is 2 and it calls BDDFh.
a_02p:
sub_bb80h:
	push af
lbb81h:
	ld a,002h
	call sub_bddfh
	rra
	jp c,lbb81h
	pop af
	ret
; BB8Ch. Saves BC and flips bit 0 of vram_page.
flip_pg:
sub_bb8ch:
	push bc
	ld a,(0ca42h)
	xor 001h
	ld b,a
	xor 001h
	rlca
	rlca
	or b
	pop bc
; BB99h. Saves AF' and calls BB80h.
c_b80:
sub_bb99h:
	ex af,af'
	call sub_bb80h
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
; BBDDh. Saves AF' and calls BB80h.
c_b80b:
sub_bbddh:
	ex af,af'
	call sub_bb80h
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
	jr nz,lbc02h
	inc a
lbc02h:
	out (c),a
	xor a
	out (c),l
	cp l
	jr nz,lbc0bh
	inc a
lbc0bh:
	out (c),a
	ex af,af'
	out (c),a
	xor a
	out (c),a
	ld a,0c0h
	out (c),a
	ei
	ret
; BC19h. Saves AF' and calls BB80h.
c_b80c:
sub_bc19h:
	ex af,af'
	call sub_bb80h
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
	out (c),h
	xor a
	cp h
	jr nz,lbc40h
	inc a
lbc40h:
	out (c),a
	xor a
	out (c),a
	out (c),a
	out (c),l
	out (c),a
	ld a,070h
	out (c),a
	ei
	ret
; BC51h. Saves AF' and calls BB80h.
c_b80d:
sub_bc51h:
	ex af,af'
	call sub_bb80h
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
	out (c),h
	xor a
	cp h
	jr nz,lbc78h
	inc a
lbc78h:
	out (c),a
	xor a
	out (c),a
	out (c),a
	out (c),l
	inc a
	out (c),a
	ld a,070h
	out (c),a
	ei
	ret
; BC8Ah. B is E and it calls BCA6h.
b_frome:
sub_bc8ah:
	ld b,e
	call sub_bca6h
	ld b,d
	call sub_bcb2h
	push hl
	push af
	ld a,l
	add a,e
	ld l,a
	ld b,d
	pop af
	call sub_bcb2h
	pop hl
	push af
	ld a,h
	add a,d
	ld h,a
	ld b,e
	pop af
	jp sub_bca6h
; BCA6h. Saves AF, HL, DE, and BC, then calls BC51h.
sav_4:
sub_bca6h:
	push af
	push hl
	push de
	push bc
	call sub_bc51h
	pop bc
	pop de
	pop hl
	pop af
	ret
; BCB2h. Saves AF, HL, DE, and BC, then calls BC19h.
sav_19:
sub_bcb2h:
	push af
	push hl
	push de
	push bc
	call sub_bc19h
	pop bc
	pop de
	pop hl
	pop af
	ret
; BCBEh. Bit 2 of sat_color selects the F000h or F400h sprite tables.
sat_flip:
sub_bcbeh:
	ld hl,(0ca0ch)
	bit 2,h
	ld hl,0f600h
	ld de,0f400h
	ld bc,0e705h
	jr z,lbcd6h
	ld hl,0f200h
	ld de,0f000h
	ld b,0efh
lbcd6h:
	ld (0ca0eh),hl
	ld (0ca0ch),de
	jp sub_bb6eh
; BCE0h. Copies 280h bytes from sprite_color to sat_color.
spr_280:
sub_bce0h:
	ld hl,0da00h
	ld de,(0ca0ch)
	ld bc,00280h
	xor a
	jp lbda0h
; BCEEh. Walks B bytes. Each nibble is passed to BD06h.
two_nib:
sub_bceeh:
	ld c,000h
lbcf0h:
	dec b
	jr nz,lbcf5h
	ld c,0ffh
lbcf5h:
	inc b
	ld a,(hl)
	rra
	rra
	rra
	rra
	call sub_bd06h
	ld a,(hl)
	call sub_bd06h
	dec hl
	djnz lbcf0h
	ret
; BD06h. A zero nibble leaves C. Any other sets C to FFh, then calls BD16h and adds 8 to D.
nib_d:
sub_bd06h:
	and 00fh
	jr z,lbd0ch
	ld c,0ffh
lbd0ch:
	inc a
	and c
	call sub_bd16h
	ld a,d
	add a,008h
	ld d,a
	ret
; BD16h. BC is 0808h. vram_page of 0 selects A of 3, otherwise 7.
box_pg:
sub_bd16h:
	push bc
	push hl
	push de
	call sub_bd30h
	ld bc,00808h
	ld a,(0ca42h)
	and a
	ld a,003h
	jr z,lbd29h
	ld a,007h
lbd29h:
	call sub_bb99h
	pop de
	pop hl
	pop bc
	ret
; BD30h. The low 5 bits of A times 8 are H. The high 3 bits shifted right twice are L.
xy_a:
sub_bd30h:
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
	ret
; BD41h. Reads the direction keys into input and the function keys into func.
read_keys:
sub_bd41h:
	call sub_bd59h
	call sub_bd4fh
	call sub_bd80h
	ld hl,0ca0ah
	jr lbd52h
; BD4Fh. HL is input. Stores A there and the rising edge at input_edge.
st_edge:
sub_bd4fh:
	ld hl,0ca08h
lbd52h:
	ld c,(hl)
	ld (hl),a
	xor c
	and (hl)
	dec hl
	ld (hl),a
	ret
; BD59h. Builds input from keyboard rows 4 and 8: directions, space, and M.
key_dir:
sub_bd59h:
	ld a,004h
	call SNSMAT
	cpl
	rlca
	rlca
	rlca
	and 020h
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
	ret
; BD80h. Builds func from rows 6 and 7: F1 through F5, and Return.
key_fn:
sub_bd80h:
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
; BDA0h. Sets the VDP write address and sends BC bytes to the data port.
vram_ot:
lbda0h:
	call sub_bb80h
	ex de,hl
	call sub_bdb6h
	call sub_bdd7h
	ex af,af'
	ld a,(00007h)
	ld c,a
	ex af,af'
lbdb0h:
	otir
	dec a
	jr nz,lbdb0h
	ret
; BDB6h. Sets the VDP write address from HL.
set_vram:
sub_bdb6h:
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
; BDD7h. When C is 0, A is B. Otherwise A is B plus 1 and B becomes C.
bc_adj:
sub_bdd7h:
	ex de,hl
	ld a,c
	or a
	ld a,b
	ld b,c
	ret z
	inc a
	ret
; BDDFh. Reads VDP status register A, then selects status register 0.
rd_st:
sub_bddfh:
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
; BDFFh. The Z key copies C4h bytes to D600h and stores 1 at CA61h.
key_z:
sub_bdffh:
	ld a,005h
	call SNSMAT
	cpl
	and 080h
	ret z
	call sub_be11h
	ld a,001h
	ld (0ca61h),a
	ret
sub_be11h:
	ld hl,lbe1dh
	ld de,0d600h
	ld bc,000c4h
	ldir
	ret
lbe1dh:
	ld bc,00999h
	nop
	ld bc,00999h
	nop
	ld bc,00999h
	nop
	nop
	nop
	nop
	nop
	ld bc,00999h
	nop
	ld bc,00999h
	nop
	ld bc,00999h
	nop
	ld bc,00999h
	nop
	ld bc,00001h
	nop
	ld bc,00999h
	nop
	ld bc,00010h
	nop
	ld bc,00001h
	nop
	nop
	nop
	nop
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	nop
	nop
	nop
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
	nop
	ld bc,00001h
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
	ld bc,00001h
	nop
	nop
	nop
	nop
	nop
	ld bc,00001h
	nop
	ld bc,00010h
	nop
	ld bc,00010h
	nop
	ld bc,00010h
	nop
	ld bc,00099h
	nop
; BEE1h. The X key fills 30h bytes at D678h with 1.
key_x:
sub_bee1h:
	ld a,005h
	call SNSMAT
	cpl
	and 020h
	ret z
	ld hl,0d678h
	ld de,0d679h
	ld (hl),001h
	ld bc,0002fh
	ldir
	ret
; BEF8h. INS stores 1 at CA3Ch. DEL stores 0.
ins_del:
sub_bef8h:
	ld a,008h
	call SNSMAT
	cpl
	rra
	rra
	rra
	ld c,001h
	jr c,lbf09h
	rra
	ret nc
	ld c,000h
lbf09h:
	ld a,c
	ld (0ca3ch),a
	ret
; BF0Eh. Backspace stores 2 at D430h and sets bit 4 of D7D1h.
key_bs:
sub_bf0eh:
	ld a,007h
	call SNSMAT
	bit 5,a
	ret nz
	ld a,002h
	ld (0d430h),a
	ld hl,0d7d1h
	set 4,(hl)
	ret
; BF21h. The T key stores 1 at CA8Eh.
key_t:
sub_bf21h:
	ld a,005h
	call SNSMAT
	bit 1,a
	ret nz
	ld a,001h
	ld (0ca8eh),a
	ret
; BF2Fh. The R key writes the three pairs at D6B4h, D6B8h, and D6BCh.
key_r:
sub_bf2fh:
	ld a,004h
	call SNSMAT
	bit 7,a
	ret nz
	ld hl,0d6b4h
	ld (hl),001h
	inc hl
	ld (hl),020h
	ld hl,0d6b8h
	ld (hl),001h
	inc hl
	ld (hl),040h
	ld hl,0d6bch
	ld (hl),001h
	inc hl
	ld (hl),060h
	ret
; BF50h. The = key clears 20h bytes at D700h and stores 1 at CAAFh.
key_eq:
sub_bf50h:
	ld a,001h
	call SNSMAT
	bit 3,a
	ret nz
	ld hl,0d700h
	ld de,0d701h
	ld (hl),000h
	ld bc,0001fh
	ldir
	ld a,001h
	ld (0caafh),a
	ret
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
	rst 38h
