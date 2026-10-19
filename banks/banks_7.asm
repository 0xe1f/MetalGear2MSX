; Bank 07 at A000h. page_a000_07 maps this window.

; A000h. Fills 14 bytes at D8C0h with 0.
fill_d8:
	ld hl,0d8c0h
	ld bc,0000dh
	jp fill_byte
; A009h. Calls the clear check. D8C1h selects one of twenty steps.
go_c1:
	call gate_c2
	ld a,(0d8c1h)
	call dispatch_a
	defw c1_0
	defw c1_1
	defw c1_2
	defw c1_3
	defw c1_4
	defw c1_5
	defw c1_6
	defw c1_7
	defw c1_8
	defw c1_9
	defw c1_a
	defw c1_b
	defw c1_c
	defw c1_d
	defw c1_e
	defw c1_f
	defw c1_g
	defw c1_h
	defw c1_i
	defw c1_j
; A03Ah. D8C2h clear returns. D8CEh or edge_id set clears D8C9h and D4E9h.
gate_c2:
	ld a,(0d8c2h)
	or a
	ret z
	ld a,(0d8ceh)
	or a
	jr nz,clr_49
	ld a,(0ca41h)
	or a
	ret z
clr_49:
	xor a
	ld (0d8c9h),a
	ld (0d4e9h),a
	jp wipe_c
; A054h. D8C2h clear returns. Otherwise it clears D8CEh and jumps to 6C33h.
c1_0:
	call set_cd
	call scan_ff
	ld a,(0d8c2h)
	or a
	ret z
	xor a
	ld (0d8ceh),a
	call wide_8
	ld b,006h
	call slot_hl
	ld (hl),001h
	call inc_c1
	call blit_c0
	jp 06c33h
; A076h. Increments D8C1h.
inc_c1:
	ld hl,0d8c1h
	inc (hl)
	ret
; A07Bh. Slot byte 5 matching the record copies three bytes and stores 20h at D8C3h.
c1_1:
	ld b,005h
	call slot_hl
	ld a,(0d8cdh)
	cp (hl)
	ret nz
	call copy_cb
	call inc_c1
	ld hl,0d8c3h
	ld (hl),020h
	jp 06a58h
; A093h. Copies three bytes from the slot to D8CBh.
copy_cb:
	ld b,003h
	call slot_hl
	ld de,0d8cbh
	ldi
	ldi
	ldi
	ret
; A0A2h. HL is DC80h plus 8 times D8C2h minus 1, plus B.
slot_hl:
	ld a,(0d8c2h)
	dec a
	add a,a
	add a,a
	add a,a
	add a,b
	ld hl,0dc80h
	jp add_hl_a
; A0B0h. Counts D8C3h down, stores 1 at D4E9h, and jumps to 6A4Ch.
c1_2:
	ld hl,0d8c3h
	dec (hl)
	ret nz
	call pic_8
	call inc_c1
	ld a,001h
	ld (0d4e9h),a
	call blit_c0
	jp 06a4ch
; A0C6h. Adds 2 to D8C9h. At 10h it stores 40h at D8C3h and clears D4E9h.
c1_3:
	ld a,(0d8c9h)
	add a,002h
	ld (0d8c9h),a
	call two_e5
	ld a,(0d8c9h)
	cp 010h
	ret nz
	ld a,040h
	ld (0d8c3h),a
	xor a
	ld (0d4e9h),a
	jr inc_c1
; A0E2h. A hit in the box calls 8D75h and advances D8C1h twice.
c1_4:
	call box_c8
	jr nc,miss_d
	call arm_40
	ld a,(0caa0h)
	or a
	jr nz,hit_d
	ld a,(0ca76h)
	cp 018h
	jr nz,hit_d
	ld a,027h
	call 08d7dh
	jr nz,hit_d
	ld a,001h
	ld (0caa0h),a
	ld hl,0d7d4h
	set 1,(hl)
	ld hl,0d7deh
	res 4,(hl)
hit_d:
	call 08d75h
	call inc_c1
	jp inc_c1
miss_d:
	ld hl,0d8c3h
	dec (hl)
	ret nz
	call inc_c1
	ld a,001h
	ld (0d4e9h),a
	call row_e0
	jp 06a4ch
; A129h. Returns carry when dir is 1 and the position sits in the D8C7h box.
box_c8:
	ld a,(0cb0eh)
	dec a
	jr nz,out_c8
	ld a,(0cb21h)
	cp 00ah
	jr z,out_c8
	cp 00bh
	jr z,out_c8
	ld a,(0d8c8h)
	ld b,a
	sub 004h
	ld c,a
	ld a,(0cb03h)
	cp b
	ret nc
	cp c
	jr c,out_c8
	ld a,(0d8c7h)
	ld b,a
	add a,020h
	ld c,a
	ld a,(0cb05h)
	cp b
	jr c,out_c8
	cp c
	ret
out_c8:
	and a
	ret
; A15Ah. Subtracts 2 from D8C9h. At 0 it clears the slot, D8C1h, and D8C2h.
c1_5:
	ld a,(0d8c9h)
	sub 002h
	ld (0d8c9h),a
	call two_e5
	ld a,(0d8c9h)
	or a
	ret nz
	ld b,006h
	call slot_hl
	xor a
	ld (hl),a
	ld (0d4e9h),a
	ld (0d8c1h),a
	ld (0d8c2h),a
	ret
; A17Bh. D8C1h below 0Dh and D8C4h set stores 10h at D8C9h and 2 at D8C3h.
c1_6:
	call reset_pos
	ld a,(0d8c1h)
	cp 00dh
	ret nc
	call arm_4
	ld a,(0d8c4h)
	or a
	ret z
	ld a,010h
	ld (0d8c9h),a
	ld a,002h
	ld (0d8c3h),a
	call inc_c1
	jp 06c33h
; A19Ch. Counts D8C3h down and subtracts 2 from D8C9h. At 0 it stores 2 at CA77h.
c1_7:
	ld hl,0d8c3h
	dec (hl)
	ret nz
	ld a,002h
	ld (hl),a
	ld a,(0d8c9h)
	sub 002h
	ld (0d8c9h),a
	call two_e5
	ld a,(0d8c9h)
	or a
	ret nz
	ld a,010h
	ld (0d8c3h),a
	ld a,002h
	ld (0ca77h),a
	jp inc_c1
; A1C1h. Counts D8C3h down. At 0 it stores 18h and calls 6B1Ah.
c1_8:
	ld hl,0d8c3h
	dec (hl)
	ret nz
	ld hl,0d8c3h
	ld (hl),018h
	call load_d2
	call 06b1ah
	jp inc_c1
; A1D4h. D8A0h set returns. Otherwise it steps D8CDh toward D8D2h.
c1_9:
	ld a,(0d8a0h)
	or a
	ret nz
	call sub_aba2h
	call copy_8
	ld hl,0d8c3h
	dec (hl)
	jr z,step_cd
	ld a,(hl)
	cp 008h
	ret nz
	ld a,(0d8c4h)
	ld b,0ffh
	dec a
	jr z,lo_d2
	ld b,001h
lo_d2:
	ld a,(0d8d2h)
	add a,b
	or a
	jr nz,eq_cd
	add a,b
eq_cd:
	ld hl,0d8cdh
	cp (hl)
	jp z,06a58h
	ret
step_cd:
	ld a,(0d8c4h)
	ld b,001h
	dec a
	jr z,neg_b
	ld b,0ffh
neg_b:
	ld hl,0d8cdh
	ld a,(hl)
	add a,b
	or a
	jr nz,store_cd
	add a,b
store_cd:
	ld (hl),a
	call 071c2h
	call id_13
	ld a,(0d8a0h)
	or a
	ret nz
	ld b,018h
	ld a,(0d8c2h)
	cp 004h
	jr c,b_18
	cp 007h
	jr nc,b_18
	ld b,00ch
b_18:
	ld hl,0d8c3h
	ld (hl),b
	ld a,(0d8cdh)
	ld hl,0d8d2h
	cp (hl)
	ret nz
	ld hl,0d8c3h
	ld (hl),008h
	call sub_ab9bh
	jp inc_c1
; A248h. D8CDh of 13h, with D658h set and D8C2h of 5, stores 0Fh at D8C1h.
id_13:
	ld a,(0d8cdh)
	cp 013h
	ret nz
	ld a,(0d658h)
	or a
	ret z
	ld a,(0d8c2h)
	cp 005h
	ret nz
	ld a,(0d8c4h)
	dec a
	ret nz
	ld a,002h
	ld (0d8c4h),a
	call load_d2
	ld a,00fh
	ld (0d8c1h),a
	call sub_ab96h
	ld hl,0d8c3h
	ld (hl),010h
	jp 06a58h
; A276h. Counts D8C3h down. At 0 it stores 20h and jumps to 6A54h.
c1_a:
	ld hl,0d8c3h
	dec (hl)
	jr z,set_20
	ld a,(hl)
	cp 005h
	ret nc
	jr low_5
set_20:
	ld (hl),020h
	call inc_c1
	call vdp_12
	jp 06a54h
low_5:
	ld a,(0d8c3h)
	dec a
	ld b,0e0h
	rra
	jr c,reg_c
; A296h. Writes 0 to VDP register 12.
vdp_12:
	ld b,000h
reg_c:
	ld c,012h
	jp WRTVDP
; A29Dh. D8C4h set stores 8 at D8C1h and 10h at D8C3h.
c1_b:
	ld hl,0d8c3h
	dec (hl)
	jr z,two_c3
	call arm_4
	ld a,(0d8c4h)
	or a
	ret z
	ld a,008h
	ld (0d8c1h),a
	ld a,010h
	ld (0d8c3h),a
	jp 06c33h
two_c3:
	ld a,002h
	ld (0d8c3h),a
	call inc_c1
	jp 06a4ch
; A2C3h. Adds 2 to D8C9h. At 10h it stores 1 at CA77h and 6 at D8C1h.
c1_c:
	ld hl,0d8c3h
	dec (hl)
	ret nz
	ld a,002h
	ld (0d8c3h),a
	ld a,(0d8c9h)
	add a,002h
	ld (0d8c9h),a
	call two_e5
	ld a,(0d8c9h)
	cp 010h
	ret nz
	ld a,001h
	ld (0ca77h),a
	ld a,006h
	ld (0d8c1h),a
	ret
; A2E9h. edge_id set clears the slot. Otherwise it subtracts 2 from D8C9h.
c1_d:
	ld a,(0ca41h)
	or a
	jr nz,wipe_c
	ld a,(0d8c9h)
	sub 002h
	ld (0d8c9h),a
	call two_e5
	ld a,(0d8c9h)
	or a
	ret nz
wipe_c:
	ld b,006h
	call slot_hl
	xor a
	ld (hl),a
	ld (0d8c1h),a
	ld (0d8c2h),a
	inc a
	ld (0d456h),a
	ld c,003h
	jp 08ddbh
; A315h. A hit in the box stores 6 at D8C1h. CAA0h set calls 8D75h.
c1_e:
	call box_c8
	ret nc
	call arm_40
	ld a,(0caa0h)
	or a
	call nz,08d75h
	ld a,006h
	ld (0d8c1h),a
	ret
; A329h. Counts D8C3h down. At 0 it stores 1 at D8A0h and advances.
c1_f:
	ld hl,0d8c3h
	dec (hl)
	jr z,zero_c3
	ld a,(hl)
	cp 004h
	ld b,0e0h
	jr z,reg_b
	cp 002h
	ld b,020h
	jr z,reg_b
	or a
	ret nz
zero_c3:
	call vdp_12
	xor a
	ld (0cb5fh),a
	inc a
	ld (0d8a0h),a
	ld hl,0d8c3h
	ld (hl),002h
	jp inc_c1
reg_b:
	ld c,012h
	jp WRTVDP
; A356h. D88Ah of FFh and D69Ch set counts D8CDh down toward D8D2h.
c1_g:
	ld a,(0d88ah)
	cp 0ffh
	ret nz
	ld a,(0d69ch)
	or a
	ret z
	ld hl,0cb5fh
	ld a,(hl)
	or a
	jr nz,do_39
	ld (hl),001h
	call 06b12h
	call 06caah
do_39:
	call odd_12
	call sub_aba2h
	ld hl,0d8c3h
	dec (hl)
	ret nz
	ld (hl),002h
	ld hl,0d8cdh
	dec (hl)
	call 071c2h
	ld hl,0d8cdh
	ld a,(0d8d2h)
	cp (hl)
	ret nz
	call vdp_12
	call sub_ab9bh
	ld hl,0d8c3h
	ld (hl),008h
	call 06c97h
	jp inc_c1
; A39Dh. Odd D8C3h writes E0h to register 12. Even writes 0.
odd_12:
	ld a,(0d8c3h)
	ld b,0f0h
	rra
	jp c,reg_c
	jp vdp_12
; A3A9h. Counts D8C3h down, then turns the screen off and stores 20h.
c1_h:
	call reg_e0
	ld hl,0d8c3h
	dec (hl)
	ret nz
	call vdp_12
	ld hl,0d8c3h
	ld (hl),020h
	call screen_off
	jp inc_c1
; A3BFh. Odd D8C3h writes E0h to register 12. Even writes 20h.
reg_e0:
	ld a,(0d8c3h)
	rra
	ld b,0e0h
	jr c,b_20
	ld b,020h
b_20:
	ld c,012h
	jp WRTVDP
; A3CEh. Counts D8C3h down, stores 10h at D8C9h, and turns the screen on.
c1_i:
	call screen_off
	ld hl,0d8c3h
	dec (hl)
	ret nz
	ld a,010h
	ld (0d8c9h),a
	call two_e5
	ld hl,0cabdh
	ld (hl),000h
	call 08529h
	call screen_on
	call 06cd6h
	xor a
	ld (0cb5fh),a
	jp inc_c1
; A3F3h. CABDh set calls 8529h. D69Ch set reloads the position.
c1_j:
	ld hl,0cabdh
	ld a,(hl)
	or a
	jr z,no_bd
	ld (hl),000h
	call 08529h
no_bd:
	ld hl,0cb57h
	ld (hl),000h
	ld a,(0d69ch)
	or a
	jp nz,reset_pos
	inc (hl)
	ret
; A40Dh. Clears hold, the pins, and the CB80h block, then stores dir 2.
arm_40:
	xor a
	ld (0dff8h),a
	ld (0d8c4h),a
	ld (0cb16h),a
	inc a
	ld (0d8c0h),a
	ld (0ca77h),a
	ld hl,0d7c0h
	ld bc,0000fh
	call fill_byte
	call clr_df
	ld hl,0cb80h
	ld bc,0005fh
	call fill_byte
	call try_58
	call 08578h
	call 0875dh
	call 059efh
	call flip_c0
	call sub_ab96h
	ld hl,0ca4eh
	ld (hl),040h
	inc hl
	ld (hl),081h
	ld a,050h
	ld (0cb03h),a
	ld a,060h
	ld (0cb05h),a
	ld a,00fh
	ld (0cb00h),a
	ld a,(0cb31h)
	or a
	jr z,op_2
	ld a,002h
op_2:
	ld (0cb01h),a
	ld a,002h
	ld (0cb0eh),a
	ld (0cb0dh),a
	ret
; A470h. D8C2h of 5 or 9, with phase set, calls 7CAFh and 8D8Bh.
try_58:
	ld a,(0d8c2h)
	cp 005h
	jr nz,is_9
	ld a,(0d658h)
	or a
	ret z
	ld a,(0ca4ah)
	cp 00dh
	ret z
	ld a,(0ca5fh)
	or a
	ret z
do_af:
	call 07cafh
	jp 08d8bh
is_9:
	cp 009h
	ret nz
	ld a,(0ca4ah)
	cp 00ah
	ret nz
	ld a,(0ca5fh)
	or a
	ret z
	jr do_af
; A49Dh. Fills 40h bytes at DF80h with 0.
clr_df:
	ld hl,0df80h
	ld bc,0003fh
	jp fill_byte
; A4A6h. Clears both pages, flips vram_page, and turns the sprites on.
flip_c0:
	call sprites_off
	xor a
	call clear_c0
	ld a,001h
	call clear_c0
	call 08281h
	call refresh_07
	ld a,(0ca42h)
	xor 001h
	ld (0ca42h),a
	call strip_07
	call 08524h
	call 071a2h
	call blit_c0
	ld a,(0d8a0h)
	or a
	call z,box_2d
	call 071c2h
	ld a,(0ca42h)
	call show_page
	ld a,(0d7d5h)
	bit 7,a
	jr nz,on_spr
	ld hl,0e248h
	ld (hl),000h
on_spr:
	jp sprites_on
; A4EBh. active_id 2 and gfx_id 2Ah returns. D8C1h of 1 copies the picture.
id_02:
	ld a,(0cb21h)
	cp 002h
	jr nz,nz_02
	ld a,(0ca76h)
	cp 02ah
	ret z
	ld a,(0cb62h)
	or a
	ret nz
nz_02:
	ld a,(0d8c1h)
	or a
	ret z
	cp 001h
	call z,wide_8
	jp two_e5
; A50Ah. handler_index of 3 and dir of 1 walks the FFh-ended list.
scan_ff:
	ld a,(0cb00h)
	cp 003h
	ret nz
	ld a,(0cb0eh)
	dec a
	ret nz
	ld hl,laa83h
next_8:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call match_4a
	pop hl
	ld a,(0d8c2h)
	or a
	jr nz,stop_3
	ld de,00008h
	add hl,de
	jr next_8
stop_3:
	ld a,(0d8c2h)
	cp 003h
	ret nz
	ld a,(0d4f3h)
	or a
	ret nz
	ld a,(0d7d4h)
	bit 1,a
	ret nz
	xor a
	ld (0d8c2h),a
	ret
; A543h. Matches pager_index. A hit stores the record byte at D8CFh.
match_4a:
	ld a,(0ca4ah)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	cp 0ffh
	jr z,id_18
	cp 0feh
	jr z,id_2e
	jr id_sc
id_18:
	ld a,(0ca76h)
	cp 018h
	ret nz
	ld a,(0ca4bh)
	dec a
	ret nz
	jr hit_sc
id_2e:
	ld a,(0ca76h)
	cp 02eh
	ret nz
	jr hit_sc
id_sc:
	ld a,(0ca4bh)
	cp (hl)
	ret nz
hit_sc:
	inc hl
	ld a,(0d8c2h)
	cp (hl)
	ret z
	ld b,(hl)
	inc hl
	ld a,(hl)
	ld (0d8cfh),a
	ld a,(0cb03h)
	sub 01ch
	cp (hl)
	ret c
	ld a,(hl)
	add a,010h
	ld c,a
	ld a,(0cb03h)
	sub 01ch
	cp c
	ret nc
	inc hl
	ld a,(hl)
	ld (0d8d0h),a
	ld a,(0cb05h)
	add a,004h
	cp (hl)
	ret c
	ld a,(hl)
	add a,010h
	ld c,a
	ld a,(0cb05h)
	add a,004h
	cp c
	ret nc
	ld a,b
	ld (0d8c2h),a
	ld a,(0d7e2h)
	bit 5,a
	jr z,la5b8h
	ld a,b
	cp 005h
	jr nz,la5b8h
	xor a
	ld (0d8c2h),a
	ret
la5b8h:
	inc hl
	ld de,0d8c6h
	ldi
	ldi
	ldi
	ret
; A5C3h. Copies an 8 by 8 block from the picture pager_index selects.
pic_8:
	call src_hl
do_8:
	ld de,(0d8cfh)
	ld a,(0ca42h)
	rlca
	rlca
	or 002h
	ld bc,00808h
	jp hmmm
; A5D7h. Same copy, with the source X raised by 10h or 8.
wide_8:
	call src_hl
	ld a,(0ca4ah)
	cp 007h
	ld a,010h
	jr c,x_10
	ld a,008h
x_10:
	add a,h
	ld h,a
	jr do_8
; A5E9h. Returns the picture origin in HL from pager_index.
src_hl:
	ld a,(0ca4ah)
	ld hl,07028h
	cp 012h
	ret z
	cp 013h
	ret z
	ld hl,0e878h
	cp 00ch
	ret z
	cp 00dh
	ret z
	cp 00eh
	ret z
	ld hl,070a8h
	cp 00bh
	ret z
	ld l,0f8h
	cp 00ah
	ret z
	ld hl,0a830h
	cp 008h
	ret z
	ld hl,0c8f0h
	ld a,(0d8c2h)
	dec a
	ret z
	ld h,0d0h
	ret
; A61Dh. handler_index of 3 and dir of 1 stores 1 or 2 at D8C4h.
arm_4:
	xor a
	ld (0d8c4h),a
	ld a,(0cb00h)
	cp 003h
	ret nz
	ld a,(0cb0eh)
	dec a
	ret nz
	ld a,(0cb03h)
	cp 040h
	ret c
	cp 05ch
	ret nc
	ld a,(0cb05h)
	cp 03ch
	ret c
	cp 048h
	jr c,y_lo
	cp 077h
	ret c
	cp 080h
	ret nc
	ld hl,0d8cbh
	ld a,(0d8cch)
	cp (hl)
	ret nc
	ld a,001h
	ld (0d8c4h),a
	ret
y_lo:
	ld a,(0ca4ah)
	cp 012h
	ret z
	cp 011h
	ret z
	ld a,(0d8cch)
	or a
	ret z
	ld a,002h
	ld (0d8c4h),a
	ret
; A667h. Stores the pager's byte at D8CDh. Pager 6 uses the screen.
set_cd:
	ld a,(0ca4ah)
	cp 006h
	jr z,pg_6
	ld hl,tab_cd
	call lookup_byte
	ld (0d8cdh),a
	ret
pg_6:
	ld a,(0ca4bh)
	cp 023h
	ld a,0ffh
	jr z,ff_cd
	dec a
ff_cd:
	ld (0d8cdh),a
	ret
tab_cd:
	defb 000h,001h,002h,003h,004h,0ffh,0feh,001h,0fdh,001h,001h,001h,00ah,014h,01eh,01fh,001h,001h,0fdh,0ffh
; A69Ah. dir of 1 inside the box reloads pos0, pos1, and the slot.
reset_pos:
	ld a,(0cb0eh)
	dec a
	ret nz
	ld a,(0cb03h)
	cp 050h
	ret nc
	ld a,(0cb05h)
	cp 058h
	ret c
	cp 069h
	ret nc
	xor a
	ld (0d8c0h),a
	call clr_df
	ld hl,laa0fh
	ld a,(0d8c2h)
	dec a
	call lookup_word
	ld a,(0d8cch)
	add a,a
	add a,a
	inc a
	call add_hl_a
	ld b,(hl)
	inc hl
	ld a,(hl)
	ld (0cb03h),a
	inc hl
	ld a,(hl)
	ld (0cb05h),a
	ld a,002h
	ld (0cb0eh),a
	ld (0cb0dh),a
	xor a
	ld (0ca77h),a
	push bc
	call 059efh
	call 08d75h
	pop bc
	call cells_50
	call walk_list
	ld a,010h
	ld (0d8c9h),a
	call blit_c0
	call two_e5
	call arm_d
	ld b,001h
	call slot_hl
	ld (hl),000h
	inc hl
	inc hl
	ex de,hl
	ld hl,0d8cbh
	ldi
	ldi
	ldi
	ret
; A70Fh. D8C2h of 8 and D8CDh of 1 stores 0Eh at D8C1h. Otherwise 0Dh.
arm_d:
	ld a,(0d8c2h)
	cp 008h
	jr nz,set_d
	ld a,(0d8cdh)
	cp 001h
	jr nz,set_d
	ld a,00eh
	ld (0d8c1h),a
	ld hl,0d8c7h
	ld (hl),060h
	inc hl
	ld (hl),029h
	ret
set_d:
	ld a,00dh
	ld (0d8c1h),a
	ret
; A731h. Stores a cell0 pair chosen from D8C2h and D8CDh.
cells_50:
	ld a,(0ca4ah)
	sub 00bh
	cp 006h
	push bc
	call c,08d86h
	pop bc
	ld a,(0d8c2h)
	cp 003h
	jp z,la7d6h
	cp 005h
	jr z,la782h
	cp 007h
	jr z,la771h
	cp 008h
	jr z,la794h
	cp 009h
	jr z,la7b5h
	cp 00ah
	jp nz,la7e1h
	ld hl,0ca50h
	push bc
	ld a,(0d8cdh)
	cp 001h
	ld bc,00106h
	jr z,la76bh
	ld bc,00c07h
la76bh:
	ld (hl),b
	inc hl
	ld (hl),c
	pop bc
	jr la7e1h
la771h:
	ld a,(0d8cdh)
	cp 001h
	jr nz,la7e1h
	ld hl,0ca50h
	ld (hl),001h
	inc hl
	ld (hl),009h
	jr la7e1h
la782h:
	ld hl,0ca50h
	ld (hl),004h
	ld a,(0d8cdh)
	rla
	jr nc,la78fh
	ld (hl),00ch
la78fh:
	inc hl
	ld (hl),007h
	jr la7e1h
la794h:
	ld a,(0d8cdh)
	rla
	jr nc,la7a4h
	ld hl,0ca50h
	ld (hl),005h
	inc hl
	ld (hl),005h
	jr la7e1h
la7a4h:
	ld hl,0ca50h
	ld (hl),001h
	inc hl
	ld (hl),008h
	ld a,02ah
	ld (0ca76h),a
	ld a,b
	jp 08d98h
la7b5h:
	ld a,(0d8cdh)
	rla
	jr nc,la7c5h
	ld hl,0ca50h
	ld (hl),002h
	inc hl
	ld (hl),007h
	jr la7e1h
la7c5h:
	ld hl,0ca50h
	ld (hl),001h
	inc hl
	ld (hl),007h
	ld a,02eh
	ld (0ca76h),a
	ld a,b
	jp 08d98h
la7d6h:
	ld a,(0d8cdh)
	rla
	jr nc,la7fdh
	ld a,007h
	ld (0ca51h),a
la7e1h:
	xor a
	ld (0ca76h),a
	ld a,(0ca5fh)
	and a
	ld a,b
	jr z,la7fah
	push af
	cp 00ch
	call z,07ad0h
	pop af
	push af
	cp 006h
	call z,07ad0h
	pop af
la7fah:
	jp 08d98h
la7fdh:
	ld a,008h
	ld (0ca51h),a
	ld a,018h
	ld (0ca76h),a
	ld a,b
	jp 08d98h
; A80Bh. Walks the FFh-ended list and copies a hit into D8C6h.
walk_list:
	ld hl,laa83h
next_ff:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call match_pg
	pop hl
	ret c
	ld de,00008h
	add hl,de
	jr next_ff
; A81Eh. pager_index and D8C2h matching the record returns carry.
match_pg:
	ld a,(0ca4ah)
	cp (hl)
	jr nz,no_pg
	inc hl
	inc hl
	ld a,(0d8c2h)
	cp (hl)
	jr nz,no_pg
	inc hl
	inc hl
	inc hl
	ld de,0d8c6h
	ldi
	ldi
	scf
	ret
no_pg:
	or a
	ret
; A83Ah. Draws the frame rows, then copies four 10h squares.
blit_c0:
	call both_row
	ld hl,0c0e0h
	ld de,c1_2
	call wide_c
	ld hl,0c0f0h
	ld de,lb0b0h
	call wide_c
	ld hl,0f0e0h
	ld de,0c0b0h
	call wide_c
	ld hl,0f0f0h
	ld de,0d0b0h
; A85Eh. Copies a 10h square with A equal to 0Ch.
wide_c:
	ld a,00ch
	jr sq_10
; A862h. Clears the 40h by 20h block at (C0h, E0h) and copies four squares.
row_e0:
	ld hl,0c0e0h
	ld bc,04020h
	xor a
	ld d,a
	call hmmv
	ld de,0c0e0h
	ld hl,c1_2
	call row_3
	ld de,0c0f0h
	ld hl,lb0b0h
	call row_3
	ld de,0f0e0h
	ld hl,0c0b0h
	call row_3
	ld de,0f0f0h
	ld hl,0d0b0h
; A88Eh. Copies a 10h square with A equal to 3.
row_3:
	ld a,003h
sq_10:
	ld bc,01010h
go_hm:
	jp hmmm
; A896h. Clears the block and copies two rows from the D8C7h origin.
both_row:
	call blk_2c
	ld b,000h
	call origin_7
	ex de,hl
	ld de,0c0e5h
	push de
	push hl
	call blk_1a
	pop hl
	pop de
	ld a,h
	add a,010h
	ld h,a
	ld a,d
	add a,030h
	ld d,a
; A8B1h. Copies a 10h by 1Ah block on vram_page.
blk_1a:
	ld bc,0101ah
	ld a,(0ca42h)
	jr go_hm
; A8B9h. Fills (C0h, D4h), size 40h by 2Ch, with color 0.
blk_2c:
	ld hl,0c0d4h
	ld bc,0402ch
	xor a
	ld d,a
	jr do_v
; A8C3h. Fills (50h, 2Dh), size 20h by 19h, with color 0 on vram_page.
box_2d:
	ld hl,0502dh
	ld bc,02019h
	ld a,(0ca42h)
	ld d,a
	xor a
do_v:
	jp hmmv
; A8D1h. Copies the row at D8C9h and the row 30h below it.
two_e5:
	call row_e5
	jr src_c0
; A8D6h. Copies a 10h by 1Ah row from the D8C9h source.
row_e5:
	ld a,(0d8c9h)
	ld b,a
	ld a,0f0h
	sub b
	ld h,a
	ld l,0e5h
	ld b,010h
	call origin_7
do_hm:
	ld bc,0101ah
	ld a,(0ca42h)
	rlca
	rlca
	jp hmmm
src_c0:
	ld a,(0d8c9h)
	add a,0c0h
	ld h,a
	ld l,0e5h
	ld b,000h
	call origin_7
	jr do_hm
; A8FFh. D8C0h clear uses D8C6h. Otherwise the origin is (50h, 28h).
origin_7:
	ld a,(0d8c7h)
	ld d,a
	ld a,(0d8c6h)
	ld e,a
	ld a,(0d8c0h)
	or a
	jr z,at_28
	ld de,05028h
at_28:
	ld a,d
	add a,b
	ld d,a
	ld a,e
	add a,005h
	ld e,a
	ret
; A918h. Steps D8CCh and stores the looked-up byte at D8D2h.
load_d2:
	call step_cc
	ld hl,laa0fh
	ld a,(0d8c2h)
	dec a
	call lookup_word
	ld a,(0d8cch)
	add a,a
	add a,a
	call lookup_byte
	ld (0d8d2h),a
	ret
; A931h. D8C4h of 1 adds 1 to D8CCh. 2 subtracts 1.
step_cc:
	ld a,(0d8c4h)
	or a
	ret z
	ld b,001h
	dec a
	ld a,(0d8cch)
	jr z,add_cc
	ld b,0ffh
add_cc:
	add a,b
	ld (0d8cch),a
	ret
; A945h. D8C2h clear returns. Otherwise it stores the looked-up byte at D8CDh.
load_cd:
	ld a,(0d8c2h)
	or a
	ret z
	dec a
	ld hl,laa0fh
	call lookup_word
	ld a,(0d8cch)
	add a,a
	add a,a
	call lookup_byte
	ld (0d8cdh),a
	ret
; A95Dh. Copies an 8 by 8 block. D8C4h of 1 uses the high source.
copy_8:
	ld hl,0e8d0h
	ld de,07830h
	ld a,(0d8c4h)
	dec a
	jr z,src_e0
	ld h,0e0h
	ld d,040h
src_e0:
	ld a,(0d8c3h)
	rra
	rra
	jr nc,add_10
	ld bc,01000h
	add hl,bc
add_10:
	ld bc,00808h
	ld a,(0ca42h)
	rlca
	rlca
	or 002h
	jp hmmm
; A985h. Copies 50h bytes from 8000h to DC80h and returns through bank 07.
load_80:
	call page_8000_39
	ld de,0dc80h
	ld hl,08000h
	ld bc,00050h
	ldir
	jp after_123_a000_07
; A996h. Walks the sixteen 8-byte records at DC80h.
walk_80:
	ld ix,0dc80h
	ld b,010h
slot_i:
	ld a,(ix+000h)
	or a
	jr z,next_i
	cp 00ah
	jr nz,do_ba
	ld a,(0d8c2h)
	cp 00ah
	jr nz,next_i
do_ba:
	push bc
	call tick_20
	pop bc
next_i:
	ld de,00008h
	add ix,de
	djnz slot_i
	ret
; A9BAh. Counts byte 2 down. At 0 it reloads 20h and steps the record.
tick_20:
	dec (ix+002h)
	ret nz
	ld (ix+002h),020h
	call step_ix
	call kind_0
	ret
; A9C9h. Steps byte 4. Byte 6 clear picks the direction from R.
step_ix:
	ld a,(ix+006h)
	or a
	jr z,rnd_4
	ld a,(ix+005h)
	add a,010h
	ld b,a
	ld a,(0d8cdh)
	add a,010h
	cp b
	ret z
	jr c,dec_4
	jr inc_4
rnd_4:
	ld a,r
	rra
	jr c,inc_4
dec_4:
	ld a,(ix+004h)
	or a
	ret z
	dec (ix+004h)
	ret
inc_4:
	ld a,(ix+004h)
	cp (ix+003h)
	ret z
	inc (ix+004h)
	ret
; A9F9h. Byte 0 selects the word and byte 4 selects the byte stored at byte 5.
kind_0:
	ld a,(ix+000h)
	dec a
	ld hl,laa0fh
	call lookup_word
	ld a,(ix+004h)
	add a,a
	add a,a
	call lookup_byte
	ld (ix+005h),a
	ret
laa0fh:
	inc hl
	xor d
	cpl
	xor d
	ccf
	xor d
	ld b,a
	xor d
	ld c,a
	xor d
	ld e,e
	xor d
	ld h,e
	xor d
	ld l,e
	xor d
	ld (hl),e
	xor d
	ld a,e
	xor d
	cp 006h
	xor h
	ld b,b
	rst 38h
	dec b
	xor h
	ld b,b
	ld (bc),a
	ld (bc),a
	xor h
	ld b,b
	ld bc,lac01h
	add a,b
	ld (bc),a
	ld (bc),a
	xor h
	add a,b
	inc bc
	inc bc
	xor h
	add a,b
laa3bh:
	inc b
	inc b
	xor h
	add a,b
	defb 0fdh,008h,06ch ;illegal sequence
	add a,b
	inc b
	inc b
	ld c,h
	sub b
	ld bc,04c0bh
	ld d,b
	ld e,00eh
	ld c,h
	ld d,b
	rst 38h
laa50h:
	ld b,0ach
	jr nc,laa55h
	dec bc
laa55h:
	xor h
	jr nc,$+22
	dec c
	xor h
	jr nc,laa5dh
	dec bc
laa5dh:
	ld c,h
	sub b
	ld a,(bc)
	inc c
	ld c,h
	sub b
laa63h:
	defb 0fdh,008h,06ch ;illegal sequence
	ld h,b
	ld bc,08c0ah
	ld h,b
laa6bh:
	defb 0fdh,008h,06ch ;illegal sequence
	ld h,b
	ld bc,02907h
	ld (hl),b
laa73h:
	rst 38h
	inc de
	inc l
	ld h,b
	ld bc,02c0ah
	ld h,b
	defb 0fdh,012h,070h ;illegal sequence
	ld d,b
	ld bc,07011h
	ld d,b
laa83h:
	ld bc,0020bh
	adc a,b
	sub b
	ld a,a
	ld (hl),b
	xor b
	ld (bc),a
	inc b
	ld bc,02888h
	ld a,a
	jr nc,laa3bh
	ld (bc),a
	inc b
	ld (bc),a
	adc a,b
	sub b
	ld a,a
	ld (hl),b
	xor b
	inc bc
	ld a,(bc)
	ld (bc),a
	adc a,b
	sub b
	ld a,a
	ld (hl),b
	xor b
	inc b
	inc c
	ld (bc),a
	adc a,b
	sub b
	ld a,a
	ld (hl),b
	xor b
	inc b
	rst 38h
	inc bc
	jr z,laa50h
	rra
	add a,b
	ld c,b
laab3h:
	dec b
	inc b
	ld bc,02888h
	ld a,a
	jr nc,laa63h
	ld b,007h
	ld bc,02888h
	ld a,a
	jr nc,laa6bh
	ld b,023h
	dec b
	adc a,b
	ld b,b
	ld a,a
	jr nz,laa73h
laacbh:
	rlca
	ret nc
	ex af,af'
	ret po
	ret po
	nop
	ld h,b
	add hl,hl
	ex af,af'
	rlca
	ex af,af'
	ld c,b
	ld b,b
	ccf
	ld d,b
	ld l,b
	ex af,af'
	rrca
	rlca
	ld c,b
	ld b,b
	ccf
	ld d,b
	ld l,b
	ex af,af'
	nop
	inc bc
	ld c,b
	ld h,b
	ccf
	ld (hl),b
	ld l,b
	ld a,(bc)
	ret nc
	rlca
	ret po
	ret po
	ld e,a
	ld d,b
	adc a,b
	ld a,(bc)
	cp 009h
	ex af,af'
	ld (hl),b
	nop
	ld d,b
	jr z,lab07h
	inc b
	inc b
	jr z,$+106
	rra
	ld b,b
	ld c,b
	dec bc
	rlca
	dec b
	adc a,b
lab07h:
	ld c,b
	ld a,a
	jr nz,laab3h
	dec bc
	rlca
	ld b,028h
	xor b
	rra
	add a,b
	ld c,b
	inc c
	rlca
	ld b,028h
	and b
	rra
	add a,b
	ld c,b
	dec c
	inc bc
	dec b
	adc a,b
	ld b,b
	ld a,a
	jr nz,laacbh
	ld c,005h
	inc b
	jr z,lab88h
	rra
	ld b,b
	ld c,b
	ld de,00ad0h
	ret po
	ret po
	ccf
	ld b,b
	ld l,b
	ld (de),a
	inc de
	ld a,(bc)
	ld c,b
	ld a,b
	ccf
	ld d,b
	ld l,b
	inc de
	ld (bc),a
	add hl,bc
	ex af,af'
	ld a,b
	nop
	ld d,b
	jr z,$+1
	ld a,(0d8c0h)
	or a
	ret nz
	ld a,(0ca4ah)
	or a
	ret z
	cp 007h
	ret nc
	ld a,(0ca50h)
	cp 003h
	ret nz
	ld a,(0ca51h)
	cp 007h
	ret nz
	call page_8000_39
	call grid_85
	jp after_123_a000_07
; AB66h. DC85h set draws a row at (30h, 7Ch). DC8Dh set draws one at (70h, 7Ch).
grid_85:
	ld a,(0dc85h)
	or a
	jr z,lab75h
	call sub_ab86h
	ld de,0307ch
	call sub_ab80h
lab75h:
	ld a,(0dc8dh)
	or a
	ret z
	call sub_ab86h
	ld de,0707ch
sub_ab80h:
	ld bc,00104h
	jp grid_copy
sub_ab86h:
	bit 7,a
lab88h:
	ld b,001h
	jr z,lab8dh
	inc b
lab8dh:
	add a,b
	ld hl,08080h
	add a,a
	add a,a
	jp add_hl_a
sub_ab96h:
	xor a
	ld (0d8d1h),a
	ret
sub_ab9bh:
	ld a,(0d8d1h)
	ld c,000h
	jr lababh
sub_aba2h:
	call sub_ab9bh
	call sub_ac0ch
	ld a,(hl)
	ld c,002h
lababh:
	call page_8000_39
	call sub_abb4h
	jp after_123_a000_07
sub_abb4h:
	add a,a
	add a,a
	add a,a
	ld hl,08050h
	call add_hl_a
	push hl
	call sub_ac33h
	ld b,018h
	call lac01h
	ld b,02ch
	call sub_abf7h
	pop hl
	inc hl
	inc hl
	push hl
	call sub_ac33h
	ld b,018h
	ld a,h
	sub b
	ld h,a
	call lac01h
	ld b,02ch
	ld a,h
	add a,018h
	ld h,a
	call sub_abf7h
	pop hl
	inc hl
	inc hl
	push hl
	call sub_ac33h
	ld b,020h
	call sub_abf7h
	pop hl
	inc hl
	inc hl
	call sub_ac33h
	ld b,020h
sub_abf7h:
	ld a,(0ca42h)
	push bc
	push hl
	call line_y
	jr lac09h
lac01h:
	ld a,(0ca42h)
	push bc
	push hl
	call line_x
lac09h:
	pop hl
	pop bc
	ret
sub_ac0ch:
	ld hl,0d8d1h
	ld a,(0d8c1h)
	cp 00fh
	jr c,lac19h
	ld a,(hl)
	jr lac22h
lac19h:
	ld a,(0d8c4h)
	or a
	ret z
	dec a
	ld a,(hl)
	jr z,lac2ah
lac22h:
	inc a
	cp 006h
	jr c,lac28h
	xor a
lac28h:
	ld (hl),a
	ret
lac2ah:
	dec a
	cp 0ffh
	jr nz,lac28h
	ld a,005h
	ld (hl),a
	ret
sub_ac33h:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ret
	ld a,(0ca41h)
	or a
	ret nz
	call sub_ac6ah
	call sub_ad57h
	call sub_ad8ch
	call sub_ae07h
	call sub_ae57h
	call sub_ae84h
	call sub_af64h
	call sub_af8ah
	call sub_aff7h
	call sub_b037h
	call sub_b085h
	call sub_b0e5h
	call sub_b258h
	call sub_b149h
	jp lb1e0h
sub_ac6ah:
	ld a,(0ca8dh)
	or a
	jp nz,lad1eh
	ld a,(0ca4ah)
	cp 00fh
	jr nz,lac7eh
	call sub_b5cch
	ret nz
	jr lac82h
lac7eh:
	call sub_b670h
	ret nz
lac82h:
	ld ix,0ce00h
	ld b,018h
lac88h:
	exx
	call sub_b8c5h
	exx
	jr nz,lacd9h
	call sub_b5afh
	jr nc,lacd9h
	ld a,(ix+000h)
	and 07fh
	ld c,a
	cp 018h
	jr z,lacd9h
	cp 016h
	jr z,lace3h
	cp 00ah
	jr z,lacd9h
	sub 010h
	cp 002h
	jr c,lad08h
	ld a,c
	cp 013h
	ld c,004h
	jr nz,lacb9h
	ld (ix+001h),002h
	ld c,00ch
lacb9h:
	xor a
	call sub_b377h
	ld a,(ix+000h)
	and 07fh
	cp 010h
	jr nc,lacd9h
	ld a,(0ca5fh)
	cp 002h
	jr nc,lacd9h
	ld a,(0cb21h)
	sub 00ah
	cp 002h
	push bc
	call nc,07ad8h
	pop bc
lacd9h:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz lac88h
	ret
lace3h:
	ld a,(0cb21h)
	cp 021h
	jr nz,lacd9h
	ld a,(ix+001h)
	cp 003h
	jr nz,lacd9h
	ld a,(ix+021h)
	and a
	jr nz,lacd9h
	ld a,001h
	ld (0d43fh),a
	ld hl,0d7d4h
	set 6,(hl)
	ld hl,0d7e0h
	res 5,(hl)
	jr lad0eh
lad08h:
	ld a,(ix+021h)
	and a
	jr nz,lacd9h
lad0eh:
	ld a,001h
	ld (0d434h),a
	push ix
	pop hl
	ld (0d435h),hl
	ld (ix+021h),03ch
	ret
lad1eh:
	call sub_b5cch
	ret nz
	ld ix,0ce00h
	ld b,018h
lad28h:
	exx
	call sub_b90ah
	exx
	jr nz,lad4dh
	call sub_b5afh
	jr nc,lad4dh
	ld a,(ix+000h)
	and 07fh
	cp 016h
	jr z,lad4dh
	cp 00ah
	jr z,lad4dh
	sub 010h
	cp 002h
	jr c,lad4dh
	ld c,004h
	xor a
	call sub_b377h
lad4dh:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz lad28h
	ret
sub_ad57h:
	ld a,(0ca8dh)
	or a
	ret nz
	ld a,(0d445h)
	and a
	ret nz
	call sub_b5cch
	ret nz
	ld ix,0d460h
	ld b,006h
lad6bh:
	exx
	call sub_ba3ah
	exx
	jr nz,lad82h
	call sub_b5afh
	jr nc,lad82h
	call sub_b53dh
	ld a,001h
	call sub_b377h
	call sub_b44eh
lad82h:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz lad6bh
	ret
sub_ad8ch:
	ld iy,0cb80h
	exx
	ld b,006h
lad93h:
	exx
	call sub_b734h
	jr nz,ladfdh
	ld ix,0ce00h
	ld b,018h
lad9fh:
	ld a,(ix+000h)
	cp 014h
	jr z,ladadh
	ld a,(iy+000h)
	cp 008h
	jr z,ladf4h
ladadh:
	exx
	call sub_b90ah
	exx
	jr nz,ladf4h
	call sub_b5afh
	jr nc,ladf4h
	ld a,(iy+000h)
	cp 006h
	jr nz,ladcch
	xor a
	ld (iy+000h),a
	ld (0cb52h),a
	call sub_ae3dh
	jr ladfdh
ladcch:
	ld a,(ix+000h)
	and 07fh
	sub 016h
	cp 002h
	jr c,ladf4h
	xor a
	ld (iy+000h),a
	ld (0cb52h),a
	ld a,(ix+000h)
	and 07fh
	sub 010h
	cp 002h
	jr nc,ladefh
	ld c,010h
	xor a
	call sub_b377h
ladefh:
	call sub_b456h
	jr ladfdh
ladf4h:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz lad9fh
ladfdh:
	ld de,00010h
	add iy,de
	exx
	djnz lad93h
	exx
	ret
sub_ae07h:
	ld a,(0cacfh)
	or a
	ret z
	call sub_b5cch
	ret nz
	ld iy,0cb80h
	ld b,006h
lae16h:
	exx
	call sub_b734h
	exx
	jr nz,lae33h
	call sub_b5afh
	jr nc,lae33h
	ld a,(iy+000h)
	cp 006h
	jr nz,lae33h
	xor a
	ld (iy+000h),a
	ld (0cb52h),a
	call sub_ae3dh
lae33h:
	exx
	ld de,00010h
	add iy,de
	exx
	djnz lae16h
	ret
sub_ae3dh:
	push de
	push bc
	push hl
	ld a,(0ca50h)
	ld e,a
	ld a,(0ca51h)
	ld d,a
	ld c,080h
	ld l,(iy+003h)
	ld h,(iy+005h)
	call 08db5h
	pop hl
	pop bc
	pop de
	ret
sub_ae57h:
	call sub_b5cch
	ret nz
	ld ix,0d800h
	ld b,004h
lae61h:
	exx
	call sub_b97ah
	exx
	jr nz,lae7ah
	ld a,(ix+000h)
	cp 009h
	jr z,lae7ah
	call sub_b5afh
	jr nc,lae7ah
	ld c,004h
	xor a
	call sub_b377h
lae7ah:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz lae61h
	ret
sub_ae84h:
	ld iy,0cb80h
	exx
	ld b,006h
lae8bh:
	exx
	call sub_b734h
	jr nz,laec7h
	ld ix,0d800h
	ld b,020h
lae97h:
	exx
	call sub_b9b5h
	exx
	jr nz,laebeh
	call sub_b5afh
	jr nc,laebeh
	ld a,(iy+000h)
	ld c,a
	xor a
	ld (iy+000h),a
	ld (0cb52h),a
	ld a,c
	cp 006h
	jr nz,laeb8h
	call sub_ae3dh
	jr laebeh
laeb8h:
	call 0b52ch
	call sub_b469h
laebeh:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz lae97h
laec7h:
	ld de,00010h
	add iy,de
	exx
	djnz lae8bh
	exx
	ret
	call sub_b70fh
	ret nz
	ld ix,0ce00h
	ld b,018h
laedbh:
	exx
	call sub_b90ah
	exx
	jr nz,laf03h
	call sub_b5afh
	jr nc,laf03h
	ld a,(ix+000h)
	and 07fh
	cp 00ah
	jr z,laf03h
	cp 010h
	jr c,laf00h
	sub 010h
	cp 002h
	jr nc,laf03h
	ld c,004h
	xor a
	call sub_b377h
laf00h:
	call sub_b3dah
laf03h:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz laedbh
	ret
	call sub_b70fh
	ret nz
	ld ix,0d800h
	ld b,004h
laf17h:
	ld a,(ix+000h)
	cp 00ah
	jr z,laf2fh
	exx
	call sub_b9b5h
	exx
	jr nz,laf2fh
	call sub_b5afh
	jr nc,laf2fh
	ld c,001h
	call sub_b469h
laf2fh:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz laf17h
	ret
	ld a,(0ca4ah)
	cp 012h
	ret nz
	call sub_b84ah
	ret nz
	ld ix,0d800h
	ld b,004h
laf49h:
	exx
	call sub_b9b5h
	exx
	jr nz,laf5ah
	call sub_b5afh
	jr nc,laf5ah
	ld c,006h
	call sub_b469h
laf5ah:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz laf49h
	ret
sub_af64h:
	call sub_b6cch
	ret nz
	ld iy,0df80h
	ld b,008h
laf6eh:
	exx
	call sub_b790h
	exx
	jr nz,laf80h
	call sub_b5afh
	jr nc,laf80h
	ld c,012h
	xor a
	call sub_b377h
laf80h:
	exx
	ld de,00008h
	add iy,de
	exx
	djnz laf6eh
	ret
sub_af8ah:
	ld iy,0df80h
	exx
	ld b,008h
laf91h:
	exx
	call sub_b787h
	jr nz,lafedh
	ld ix,0ce00h
	ld b,018h
laf9dh:
	exx
	call sub_b8e4h
	exx
	jr nz,lafe4h
	ld a,(0ca4ah)
	cp 00ch
	jr nz,lafc0h
	ld a,(ix+00ah)
	cp 003h
	jr nz,lafc0h
	ld a,(ix+00bh)
	cp 006h
	jr nz,lafc0h
	ld a,(0ca4bh)
	cp 003h
	jr nz,lafe4h
lafc0h:
	call sub_b5afh
	jr nc,lafe4h
	ld a,(ix+000h)
	and 07fh
	sub 016h
	cp 002h
	jr c,lafe4h
	ld a,(ix+000h)
	and 07fh
	sub 010h
	cp 002h
	jr nc,lafe1h
	ld c,010h
	xor a
	call sub_b377h
lafe1h:
	call sub_b456h
lafe4h:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz laf9dh
lafedh:
	ld de,00008h
	add iy,de
	exx
	djnz laf91h
	exx
	ret
sub_aff7h:
	ld iy,0df80h
	exx
	ld b,008h
laffeh:
	exx
	call sub_b787h
	jr nz,lb02dh
	ld ix,0d800h
	ld b,004h
lb00ah:
	exx
	call sub_b991h
	exx
	jr nz,lb024h
	call sub_b5afh
	jr nc,lb024h
	ld a,(ix+007h)
	ld c,003h
	and 080h
	jr nz,lb021h
	ld c,006h
lb021h:
	call sub_b469h
lb024h:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz lb00ah
lb02dh:
	ld de,00008h
	add iy,de
	exx
	djnz laffeh
	exx
	ret
sub_b037h:
	ld a,(0e1d0h)
	or a
	ret nz
	call sub_b6cch
	ret nz
	ld iy,0cc80h
	ld b,030h
lb046h:
	exx
	call sub_b7bfh
	exx
	jr nz,lb060h
	call sub_b5afh
	jr nc,lb060h
	ld a,(0cb00h)
	cp 002h
	jr z,lb06ah
	cp 00bh
	jr z,lb06ah
	call sub_b563h
lb060h:
	exx
	ld de,00008h
	add iy,de
	exx
	djnz lb046h
	ret
lb06ah:
	call sub_b5a4h
	xor a
	ld (iy+000h),a
	ld (0cb52h),a
	push bc
	push hl
	push de
	ld hl,0d61ch
	ld (hl),001h
	call 08d90h
	pop de
	pop hl
	pop bc
	jp 06a38h
sub_b085h:
	ld iy,0cc80h
	exx
	ld b,030h
lb08ch:
	exx
	call sub_b7b6h
	jr nz,lb0dbh
	ld ix,0ce00h
	ld b,018h
lb098h:
	ld a,(iy+000h)
	cp 001h
	jr z,lb0a8h
	cp 004h
	jr z,lb0a8h
	cp (ix+01bh)
	jr z,lb0d2h
lb0a8h:
	ld a,(ix+00ah)
	cp (iy+004h)
	jr nz,lb0d2h
lb0b0h:
	ld a,(ix+00bh)
	cp (iy+005h)
	jr nz,lb0d2h
	exx
	call sub_b8ech
	exx
	jr nz,lb0d2h
	call sub_b5afh
	jr nc,lb0d2h
	ld a,(ix+000h)
	and 07fh
	sub 016h
	cp 002h
	jr c,lb0d2h
	call sub_b563h
lb0d2h:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz lb098h
lb0dbh:
	ld de,00008h
	add iy,de
	exx
	djnz lb08ch
	exx
	ret
sub_b0e5h:
	ld iy,0cc80h
	exx
	ld b,010h
lb0ech:
	exx
	call sub_b7b6h
	jr nz,lb13fh
	ld ix,0d800h
	ld b,004h
lb0f8h:
	exx
	call sub_b999h
	exx
	jr nz,lb136h
	ld a,(iy+000h)
	cp 001h
	jr z,lb117h
	cp 004h
	jr z,lb117h
	cp 002h
	jr z,lb136h
	ld a,(ix+000h)
	cp 00bh
	jr nz,lb136h
	jr lb11eh
lb117h:
	ld a,(ix+000h)
	cp 00bh
	jr z,lb136h
lb11eh:
	ld a,(ix+00ah)
	cp (iy+004h)
	jr nz,lb136h
	ld a,(ix+00bh)
	cp (iy+005h)
	jr nz,lb136h
	call sub_b5afh
	jr nc,lb136h
	call sub_b563h
lb136h:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz lb0f8h
lb13fh:
	ld de,00008h
	add iy,de
	exx
	djnz lb0ech
	exx
	ret
sub_b149h:
	ld a,(0dff8h)
	or a
	ret z
	call sub_b156h
	call sub_b170h
	jr lb1b1h
sub_b156h:
	ld a,(0cb21h)
	cp 004h
	ret z
	call sub_b5cch
	ret nz
	exx
	call 0b889h
	exx
	ret nz
	call sub_b5afh
	ret nc
	ld c,010h
	xor a
	jp sub_b377h
sub_b170h:
	ld a,(0d437h)
	or a
	ret nz
	call 0b889h
	ld ix,0ce00h
	ld b,018h
lb17eh:
	exx
	call sub_b90ah
	exx
	jr nz,lb1a7h
	call sub_b5afh
	jr nc,lb1a7h
	ld a,(ix+000h)
	and 07fh
	cp 013h
	jr nc,lb1a7h
	ld a,(ix+000h)
	and 07fh
	sub 010h
	cp 002h
	jr nc,lb1a4h
	ld c,006h
	xor a
	call sub_b377h
lb1a4h:
	call sub_b456h
lb1a7h:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz lb17eh
	ret
lb1b1h:
	call 0b889h
	ld ix,0d800h
	ld b,004h
lb1bah:
	exx
	call sub_b9b5h
	exx
	jr nz,lb1d6h
	ld a,(ix+000h)
	cp 008h
	jr z,lb1cch
	cp 005h
	jr nz,lb1d6h
lb1cch:
	call sub_b5afh
	jr nc,lb1d6h
	ld c,003h
	call sub_b469h
lb1d6h:
	exx
	ld de,00020h
	add ix,de
	exx
	djnz lb1bah
	ret
lb1e0h:
	ld a,(0d881h)
	inc a
	jr z,lb208h
	ld a,(0d88ah)
	inc a
	jr nz,lb1f7h
	ld a,(0d680h)
	or a
	jr nz,lb1f7h
	ld a,(0d69ch)
	or a
	ret z
lb1f7h:
	ld a,(0d883h)
	inc a
	jr nz,lb208h
	ld a,(0d678h)
	or a
	jr nz,lb208h
	ld a,(0d68ch)
	or a
	ret z
lb208h:
	ld a,(0ca8dh)
	or a
	ret nz
	call sub_b23ah
	ret nz
	ld a,(0cb00h)
	cp 00bh
	ret z
	cp 002h
	jr nz,lb221h
	ld a,(0cb0eh)
	cp 003h
	ret c
lb221h:
	call sub_b6cch
	ret nz
	exx
	call sub_b804h
	exx
	ret nz
	call sub_b5afh
	ret nc
	call 06a38h
	call 08d9dh
	ld a,009h
	jp 08da5h
sub_b23ah:
	ld b,003h
	ld a,(0d8c0h)
	or a
	jr nz,lb253h
	dec b
	ld a,(0ca65h)
	or a
	jr nz,lb253h
	ld b,004h
	ld a,(0ca76h)
	or a
	jr nz,lb253h
	ld b,001h
lb253h:
	ld a,(0d760h)
	cp b
	ret
sub_b258h:
	call sub_b25dh
	jr lb29ah
sub_b25dh:
	call sub_b6cch
	ret nz
	ld ix,0ce00h
	ld b,018h
lb267h:
	exx
	call sub_b90ah
	exx
	jr nz,lb290h
	ld a,(ix+000h)
	and 07fh
	cp 018h
	jr nz,lb290h
	call sub_b5afh
	jr nc,lb290h
	push ix
	push de
	push bc
	push hl
	call 06a38h
	call 07ae8h
	call sub_b2c0h
	pop hl
	pop bc
	pop de
	pop ix
	ret
lb290h:
	exx
	ld de,00040h
	add ix,de
	exx
	djnz lb267h
	ret
lb29ah:
	ld a,(0e060h)
	or a
	ret z
	call sub_b6cch
	ret nz
	exx
	call 0b2f9h
	exx
	call sub_b5afh
	ret nc
	call 06a38h
	xor a
	ld (0e060h),a
	ld hl,0dc70h
	ld de,0dc71h
	ld (hl),0e0h
	ld bc,00007h
	ldir
sub_b2c0h:
	ld l,00fh
	ld a,(0cb73h)
	cp 003h
	jr c,lb2cbh
	ld l,007h
lb2cbh:
	ld a,r
	and l
	ld hl,lb2e9h
	call add_hl_a
	ld a,(hl)
	push af
	cp 031h
	jr nc,lb2e5h
	ld a,(0cb73h)
	cp 003h
	jr nc,lb2e5h
	inc a
	ld (0cb73h),a
lb2e5h:
	pop af
	jp 08dd3h
lb2e9h:
	ld (03337h),a
	inc (hl)
	dec (hl)
	dec sp
	dec (hl)
	ld (hl),02eh
	ld l,038h
	ld a,(0392fh)
	cpl
	jr nc,lb334h
	ld h,e
	ret po
	add a,010h
	ld l,a
	ld a,(0e065h)
	add a,008h
	ld h,a
	ld de,00810h
	ret
	call sub_b5cch
	ret nz
	ld ix,0d4c0h
	ld b,002h
lb313h:
	exx
	call sub_ba1dh
	exx
	jr nz,lb32eh
	call sub_b5afh
	jr nc,lb32eh
	ld c,018h
	xor a
	call sub_b393h
	push hl
	push de
	push bc
	call 07b09h
	pop bc
	pop de
	pop hl
lb32eh:
	exx
	ld de,00010h
	add ix,de
lb334h:
	exx
	djnz lb313h
	ret
	ld a,(0ca4bh)
	cp 002h
	ret nz
	ld ix,0d820h
	ld a,(ix+000h)
	cp 009h
	ret nz
	ld a,(ix+00dh)
	sub 008h
	cp 004h
	ret nc
	call sub_b5cch
	exx
	call sub_ba71h
	exx
	call sub_b5afh
	ret nc
	ld c,004h
	call sub_b371h
	ld a,(0cb54h)
	or a
	ret nz
	ld a,001h
	ld (0cb54h),a
	ld a,009h
	ld (0cb56h),a
	ret
sub_b371h:
	xor a
	ld (0d4e7h),a
	jr sub_b393h
sub_b377h:
	ld (0d4e7h),a
	ld a,(0ca41h)
	and a
	ret nz
	ld a,(0cb3ch)
	or a
	ret nz
	ld a,(ix+000h)
	and 07fh
	cp 014h
	jp z,08dbdh
	cp 012h
	jp z,08dbdh
sub_b393h:
	push hl
	push de
	push bc
	call sub_b3a5h
	call 08dc6h
	call 08dcbh
	pop bc
	pop de
	pop hl
	jp 06b16h
sub_b3a5h:
	ld a,(0cb3dh)
	or a
	ret nz
	ld a,(0cb00h)
	cp 014h
	ret z
	ld a,(0d4e7h)
	or a
	jr z,lb3c2h
	ld a,(0cb21h)
	cp 005h
	jr nz,lb3c2h
	ld a,c
	rra
	and 07fh
	ld c,a
lb3c2h:
	ld hl,0ca53h
	ld a,(hl)
	sub c
	jr z,lb3cdh
	jr c,lb3cdh
	ld (hl),a
	ret
lb3cdh:
	ld (hl),000h
	call 08dadh
	ld a,(0ca53h)
	or a
	jp z,08dbdh
	ret
sub_b3dah:
	push hl
	push de
	push bc
	call sub_b3e3h
	jp lb465h
sub_b3e3h:
	ld a,(ix+010h)
	cp 0ffh
	ret z
	call 06a40h
	ld (ix+01fh),004h
	dec (ix+010h)
	jr z,lb3f8h
	jp 07af9h
lb3f8h:
	call sub_b401h
	call 07af0h
	jp 07ae0h
sub_b401h:
	ld a,(0ca5fh)
	and a
	ret nz
	ld a,(ix+000h)
	and 07fh
	cp 00ah
	ret nc
	ld a,(0cab5h)
	ld hl,lb447h
	call add_hl_a
	ld a,(0ca03h)
	ld b,a
	add a,a
	add a,a
	cp (hl)
	ret c
	ld a,b
	and 00fh
	ld c,000h
	cp 004h
	jr c,lb433h
	inc c
	cp 008h
	jr c,lb433h
	inc c
	cp 00ch
	jr c,lb433h
	inc c
lb433h:
	ld a,c
	add a,02eh
	ld c,a
	cp 031h
	jr nz,lb444h
	ld a,(0d600h)
	ld b,a
	ld a,(0d604h)
	or b
	ret z
lb444h:
	jp 07b01h
lb447h:
	or b
	cp b
	ret z
	ret nc
	ret c
	ret po
	ret pe
sub_b44eh:
	push hl
	push de
	push bc
	call 07ac8h
	jr lb465h
sub_b456h:
	ld a,(ix+010h)
	cp 0ffh
	ret z
	push hl
	push de
	push bc
	call 07af0h
	call 07ae0h
lb465h:
	pop bc
	pop de
	pop hl
	ret
sub_b469h:
	push hl
	push de
	push bc
	call sub_b471h
	jr lb465h
sub_b471h:
	push bc
	call sub_b502h
	pop bc
	ld a,(ix+010h)
	sub c
	jr nc,lb47dh
	xor a
lb47dh:
	ld (ix+010h),a
	and a
	jr z,lb4c0h
	push bc
	call sub_b4a3h
	pop bc
	ld (ix+016h),000h
	ld a,c
	add a,a
	add a,a
	cp 00ah
	jr nc,lb495h
	ld a,00ah
lb495h:
	ld (ix+017h),a
	ld a,(ix+000h)
	cp 009h
	ret nz
	ld (ix+013h),0fdh
	ret
sub_b4a3h:
	ld a,(ix+000h)
	ld c,018h
	cp 006h
	jr z,lb4b6h
	cp 00ah
	jr z,lb4b6h
	cp 008h
	jr z,lb4b6h
	ld c,008h
lb4b6h:
	ld a,(ix+010h)
	cp c
	jp nc,06c17h
	jp 06c57h
lb4c0h:
	ld hl,lb520h
	ld a,(ix+000h)
	call add_hl_a
	ld a,(hl)
	ld (ix+001h),a
	ld (ix+016h),000h
	ld (ix+017h),004h
lb4d5h:
	ld hl,0d460h
	ld bc,0005fh
	call fill_byte
	ld hl,0d4c0h
	ld bc,0001fh
	call fill_byte
	ld hl,0dc68h
	ld bc,00017h
	ld a,0e0h
	call fill_with
	ld a,(0d8a4h)
	and a
	ret z
	ld hl,0dc28h
	ld bc,0000fh
	ld a,0e0h
	jp fill_with
sub_b502h:
	ld a,(ix+000h)
	cp 005h
	ret nz
	ld (ix+018h),006h
	ld a,(ix+00ch)
	ld (ix+015h),a
	ld a,(ix+00dh)
	ld (ix+01dh),a
	xor a
	ld (ix+00ch),a
	ld (ix+016h),a
	or a
lb520h:
	ret
	nop
	nop
	dec c
	rrca
	jr nz,$+34
	jr nz,lb538h
	djnz lb537h
	ld b,079h
	ld hl,lb534h
	call add_hl_a
	ld c,(hl)
lb534h:
	ret
	ld (bc),a
	ld (bc),a
lb537h:
	inc b
lb538h:
	nop
	inc b
	inc b
	nop
	nop
sub_b53dh:
	ld a,(0d8a0h)
	and a
	ld c,00ah
	ld a,001h
	ret nz
	ld a,(0d840h)
	cp 00ah
	ld c,010h
	ld a,001h
	ret z
	ld a,(ix+000h)
	ld hl,lb55ah
	call add_hl_a
	ld c,(hl)
lb55ah:
	ret
	nop
	nop
	ld (de),a
	ld b,006h
	ld b,018h
	ld a,(bc)
sub_b563h:
	push hl
	push de
	push bc
	push iy
	pop hl
	call call_6e6c_07
	xor a
	ld (iy+000h),a
	ld (0cb52h),a
	ld a,c
	ld e,(iy+004h)
	ld d,(iy+005h)
	ld c,001h
	ld a,(iy+002h)
	sub 004h
	jr nc,lb584h
	xor a
lb584h:
	and 0feh
	cp 0b0h
	jr c,lb58ch
	ld a,0b0h
lb58ch:
	ld l,a
	ld a,(iy+003h)
	sub 004h
	jr nc,lb595h
	xor a
lb595h:
	and 0feh
	cp 0b0h
	jr c,lb59dh
	ld a,0b0h
lb59dh:
	ld h,a
	call 08db5h
lb5a1h:
	jp lb465h
sub_b5a4h:
	push hl
	push de
	push bc
	push iy
	pop hl
	call call_6e6c_07
	jr lb5a1h
sub_b5afh:
	exx
	ld a,d
	exx
	add a,d
	ld c,a
	exx
	ld a,h
	exx
	sub h
	jr nc,lb5bch
	neg
lb5bch:
	cp c
	ret nc
	exx
	ld a,l
	exx
	sub l
	jr c,lb5c8h
	exx
	cp e
	exx
	ret
lb5c8h:
	neg
	cp e
	ret
sub_b5cch:
	ld a,(0ca4ah)
	cp 00ah
	jr nz,lb5e6h
	ld a,(0ca4bh)
	cp 00bh
	jr z,lb5f2h
	cp 00ch
	jr z,lb5f2h
	cp 010h
	jr z,lb5f2h
	cp 011h
	jr z,lb5f2h
lb5e6h:
	ld a,(0ca8dh)
	or a
	jr nz,lb5f2h
	ld a,(0cb32h)
	or a
	jr nz,lb646h
lb5f2h:
	call sub_b624h
	ld a,(0ca8dh)
	or a
	jr z,lb5fdh
	xor a
	ret
lb5fdh:
	push af
	ld a,(0cb43h)
	add a,l
	ld l,a
	call sub_b608h
	pop af
	ret
sub_b608h:
	ld a,(0cb28h)
	or a
	ret z
	dec a
	jr z,lb61fh
	ld a,(0cb29h)
	ld c,a
	sub 004h
	ld e,a
	ld a,020h
	sub c
	ld c,a
	ld a,l
	sub c
	ld l,a
	ret
lb61fh:
	ld a,(0cb29h)
	ld e,a
	ret
sub_b624h:
	ld a,(0cb01h)
	cp 00ch
	jr nc,lb646h
	call dispatch_a
	ld c,c
	or (hl)
	ld c,c
	or (hl)
	ld d,b
	or (hl)
	ld c,c
	or (hl)
	ld h,d
	or (hl)
	ld c,c
	or (hl)
	ld c,c
	or (hl)
	ld h,d
	or (hl)
	ld c,c
	or (hl)
	ld c,c
	or (hl)
	ld c,c
	or (hl)
	ld l,c
	or (hl)
lb646h:
	or 001h
	ret
	call sub_b8bbh
	ld de,0061ch
	ret
	call sub_b8bbh
	ld de,00e06h
	ld a,(0cb0eh)
	cp 003h
	jr nc,lb660h
	ld de,0080dh
lb660h:
	xor a
	ret
	call sub_b8bbh
	ld de,00614h
	ret
	call sub_b8bbh
	ld de,00810h
	ret
sub_b670h:
	ld a,(0ca4ah)
	cp 00ah
	jr nz,lb68ah
	ld a,(0ca4bh)
	cp 00bh
	jr z,lb690h
	cp 00ch
	jr z,lb690h
	cp 010h
	jr z,lb690h
	cp 011h
	jr z,lb690h
lb68ah:
	ld a,(0cb32h)
	or a
	jr nz,lb646h
lb690h:
	call sub_b69bh
	push af
	ld a,(0cb43h)
	add a,l
	ld l,a
	pop af
	ret
sub_b69bh:
	ld a,(0cb01h)
	cp 00ch
	jr nc,lb646h
	call dispatch_a
	cp l
	or (hl)
	cp l
	or (hl)
	ld d,b
	or (hl)
	cp l
	or (hl)
	ld h,d
	or (hl)
	cp l
	or (hl)
	cp l
	or (hl)
	ld h,d
	or (hl)
	cp l
	or (hl)
	cp l
	or (hl)
	cp l
	or (hl)
	ld l,c
	or (hl)
	ld a,(0cb03h)
	sub 00ch
	ld l,a
	ld a,(0cb05h)
	ld h,a
	ld de,00508h
	xor a
	ret
sub_b6cch:
	ld a,(0cb32h)
	or a
	jp nz,lb646h
	call sub_b6deh
	push af
	ld a,(0cb43h)
	add a,l
	ld l,a
	pop af
	ret
sub_b6deh:
	ld a,(0cb01h)
	cp 00ch
	jp nc,lb646h
	call dispatch_a
	ld bc,001b7h
	or a
	ld d,b
	or (hl)
	ld bc,001b7h
	or a
	ld bc,001b7h
	or a
	ld bc,001b7h
	or a
	ld bc,001b7h
	or a
	ex af,af'
	or a
	call sub_b8bbh
	ld de,00604h
	ret
	call sub_b8bbh
	ld de,00808h
	ret
sub_b70fh:
	ld de,00204h
	ld a,(0cb0eh)
	dec a
	ld hl,lb72ch
	add a,a
	call add_hl_a
	call sub_ac33h
	ld a,(0cb03h)
	add a,l
	ld l,a
	ld a,(0cb05h)
	add a,h
	ld h,a
	xor a
	ret
lb72ch:
	ret po
	nop
	nop
	nop
	call po,0e4f6h
	ld a,(bc)
sub_b734h:
	ld a,(iy+000h)
	call dispatch_a
	ld b,(hl)
	or (hl)
	ld c,(hl)
	or a
	ld c,(hl)
	or a
	ld b,(hl)
	or (hl)
	ld b,(hl)
	or (hl)
	ld b,(hl)
	or (hl)
	ld e,(hl)
	or a
	ld b,(hl)
	or (hl)
	ld b,(hl)
	or (hl)
	ld c,(hl)
	or a
	ld a,(iy+003h)
	add a,002h
	ld l,a
	ld a,(iy+005h)
	inc a
	ld h,a
	ld de,00102h
	xor a
	ret
	ld a,(iy+00bh)
	cp 002h
	jr c,lb776h
	ld de,00806h
	ld a,(iy+003h)
	add a,006h
	ld l,a
	ld a,(iy+005h)
	add a,008h
	ld h,a
	xor a
	ret
lb776h:
	ld de,00310h
	ld a,(iy+003h)
	add a,010h
	ld l,a
	ld a,(iy+005h)
	add a,003h
	ld h,a
	xor a
	ret
sub_b787h:
	ld a,(iy+000h)
	or a
	jp z,lb646h
	jr lb7a5h
sub_b790h:
	ld a,(iy+000h)
	or a
	jp z,lb646h
	ld a,(0ca50h)
	cp (iy+004h)
	ret nz
	ld a,(0ca51h)
	cp (iy+005h)
	ret nz
lb7a5h:
	ld a,(iy+002h)
	add a,020h
	ld l,a
	ld a,(iy+003h)
	add a,008h
	ld h,a
	ld de,01830h
	xor a
	ret
sub_b7b6h:
	ld a,(iy+000h)
	or a
	jp z,lb646h
	jr lb7f3h
sub_b7bfh:
	ld a,(iy+000h)
	ld e,a
	or a
	jp z,lb646h
	ld d,004h
	ld a,(0ca76h)
	or a
	jr nz,lb7e0h
	dec d
	ld a,(0ca77h)
	and a
	jr nz,lb7e0h
	dec d
	ld a,(0ca65h)
	ld d,002h
	and a
	jr nz,lb7e0h
	dec d
lb7e0h:
	ld a,e
	cp d
	jp nz,lb646h
	ld de,(0ca50h)
	ld a,e
	cp (iy+004h)
	ret nz
	ld a,d
	cp (iy+005h)
	ret nz
lb7f3h:
	ld a,(iy+002h)
	add a,00ah
	ld l,a
	ld a,(iy+003h)
	add a,004h
	ld h,a
	ld de,0060ch
	xor a
	ret
sub_b804h:
	ld ix,0d760h
	ld a,(ix+000h)
	or a
	jp z,lb646h
	ld b,004h
	ld a,(0ca76h)
	or a
	jr nz,lb826h
	dec b
	ld a,(0d8c0h)
	or a
	jr nz,lb826h
	dec b
	ld a,(0ca65h)
	or a
	jr nz,lb826h
	dec b
lb826h:
	ld a,b
	cp (ix+000h)
	ret nz
	ld a,(0ca50h)
	cp (ix+004h)
	ret nz
	ld a,(0ca51h)
	cp (ix+005h)
	ret nz
	ld a,(ix+002h)
	add a,020h
	ld l,a
	ld a,(ix+003h)
	add a,008h
	ld h,a
	ld de,00820h
	xor a
	ret
sub_b84ah:
	ld a,(0cb44h)
	or a
	jp z,lb646h
	ld a,(0cb46h)
	cp 004h
	jp c,lb646h
	ld a,(0cb0eh)
	dec a
	add a,a
	add a,a
	ld hl,lb879h
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld a,(0cb03h)
	add a,l
	ld l,a
lb872h:
	ld a,(0cb05h)
	add a,h
	ld h,a
	xor a
	ret
lb879h:
	ld b,b
	inc b
	ret po
	nop
	ld b,b
	inc b
lb87fh:
	jr nc,lb87fh
	djnz lb8a3h
	jp pe,010d8h
	jr nz,lb872h
	jr z,lb8c4h
	ret m
	rst 18h
	or a
	jp z,lb646h
	ld a,(0ca61h)
	or a
	jp z,lb646h
	dec a
	call dispatch_a
	and e
	cp b
	and e
	cp b
	xor (hl)
	cp b
	xor (hl)
	cp b
lb8a3h:
	ld a,(0dffdh)
	ld l,a
	ld h,060h
	ld de,06010h
	xor a
	ret
	ld a,(0dffeh)
	add a,008h
	ld h,a
	ld l,0c0h
	ld de,008c0h
	xor a
	ret
sub_b8bbh:
	ld a,(0cb03h)
	ld l,a
	ld a,(0cb05h)
	ld h,a
	xor a
lb8c4h:
	ret
sub_b8c5h:
	ld de,(0ca50h)
	ld a,(ix+000h)
	and 07fh
	cp 010h
	ld hl,0ba95h
	jr nc,lb91dh
	ld a,(ix+001h)
	sub 008h
	cp 002h
	jp c,lb977h
	ld hl,lba92h
	jr lb91dh
sub_b8e4h:
	ld d,(iy+005h)
	ld e,(iy+004h)
	jr lb90eh
sub_b8ech:
	ld d,(iy+005h)
	ld e,(iy+004h)
	ld a,(ix+000h)
	and 07fh
	cp 014h
	ld hl,0babfh
	jr z,lb91dh
	cp 010h
	ld hl,lbad1h
	jr nc,lb91dh
	ld hl,0baceh
	jr lb91dh
sub_b90ah:
	ld de,(0ca50h)
lb90eh:
	ld a,(ix+000h)
	and 07fh
	cp 010h
	ld hl,0bab3h
	jr nc,lb91dh
	ld hl,lbab0h
lb91dh:
	ld a,(ix+000h)
	and 07fh
	ld c,a
	and a
	jr z,lb977h
	cp 008h
	jr nz,lb930h
	ld a,(0d441h)
	and a
	jr nz,lb977h
lb930h:
	call page_6000_0c
	push de
	call 07e35h
	pop de
	call after_123_a000_07
	jr c,lb977h
	ld a,e
	cp (ix+00ah)
	jr nz,lb977h
	ld a,d
	cp (ix+00bh)
	jr nz,lb977h
	ld a,(ix+000h)
	and 07fh
	ld c,a
	cp 013h
	jr nz,lb95ah
	ld a,(ix+001h)
	cp 002h
	jr nc,lb977h
lb95ah:
	ld a,c
	sub 010h
	jr c,lb965h
	ld c,a
	add a,a
	add a,c
	call add_hl_a
lb965h:
	ld a,(hl)
	and a
	jr z,lb977h
	ld e,a
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	add a,(ix+003h)
	ld l,a
	ld h,(ix+005h)
	xor a
	ret
lb977h:
	or 001h
	ret
sub_b97ah:
	ld de,(0ca50h)
	ld a,(ix+000h)
	sub 003h
	jr c,lb977h
	cp 007h
	ld hl,lba92h
	jr nz,lb9cah
	ld hl,0ba95h
	jr lb9cah
sub_b991h:
	ld d,(iy+005h)
	ld e,(iy+004h)
	jr lb9b9h
sub_b999h:
	ld d,(iy+005h)
	ld e,(iy+004h)
	ld a,(ix+000h)
	and a
	jr z,lb977h
	cp 003h
	jr c,lb977h
	cp 007h
	ld hl,0baceh
	jr nz,lb9cah
	ld hl,lbad1h
	jr lb9cah
sub_b9b5h:
	ld de,(0ca50h)
lb9b9h:
	ld a,(ix+000h)
	cp 003h
	jr c,lb977h
	cp 007h
	ld hl,lbab0h
	jr nz,lb9cah
	ld hl,0bab3h
lb9cah:
	ld a,(ix+016h)
	and a
	jr z,lb977h
	ld a,(0ca76h)
	and a
	jr z,lb9ddh
	ld a,(ix+012h)
	cp 029h
	jr nz,lb977h
lb9ddh:
	ld a,e
	cp (ix+00ah)
	jr nz,lb977h
	ld a,d
	cp (ix+00bh)
	jr nz,lb977h
	ld a,(ix+000h)
	cp 007h
	jr nz,lb9ffh
	ld a,(ix+014h)
	and a
	jp nz,lb977h
	ld a,(ix+00dh)
	cp 008h
	jp z,lb977h
lb9ffh:
	ld a,(ix+000h)
	cp 00bh
	jr z,lba0dh
	ld a,(0ca77h)
	and a
	jp nz,lb977h
lba0dh:
	ld a,(hl)
	ld e,a
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	add a,(ix+003h)
	ld c,a
	ld h,(ix+005h)
	ld l,c
	xor a
	ret
sub_ba1dh:
	ld a,(ix+000h)
	and a
	jp z,lb977h
	ld a,(ix+001h)
	cp 003h
	jp nc,lb977h
	ld a,(ix+00fh)
	cp 003h
	jr c,lba35h
	sub 003h
lba35h:
	ld hl,lbb04h
	jr lba4dh
sub_ba3ah:
	ld a,(ix+000h)
	and a
	jp z,lb977h
	cp 003h
	jp c,lb977h
	jr z,lba65h
	sub 004h
	ld hl,lbaech
lba4dh:
	add a,a
	add a,a
	call add_hl_a
lba52h:
	ld a,(hl)
	ld e,a
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	add a,(ix+003h)
	ld c,a
	inc hl
	ld a,(hl)
	add a,(ix+005h)
	ld h,a
	ld l,c
	xor a
	ret
lba65h:
	ld a,(ix+001h)
	and a
	jp z,lb977h
	ld hl,0bb00h
	jr lba52h
sub_ba71h:
	ld a,(ix+00dh)
	sub 008h
	ld hl,lba8ah
	call lookup_word
	ld a,(ix+005h)
	add a,h
	ld h,a
	ld a,(ix+003h)
	add a,l
	ld l,a
	ld de,00204h
	ret
lba8ah:
	jp po,0f200h
	nop
	xor 0f5h
	xor 00ah
lba92h:
	ex af,af'
	dec b
	call p,00506h
	ei
	ld b,005h
	ei
	ld b,005h
	ei
	ld b,005h
	ei
	jr nz,lbab7h
	djnz lbaa5h
lbaa5h:
	nop
	nop
	ld b,005h
	ei
	nop
	nop
	nop
	ld b,005h
	ei
lbab0h:
	inc e
	dec b
	call m,00518h
	cp 018h
lbab7h:
	dec b
	cp 00eh
	dec b
	cp 00eh
	dec b
	cp 030h
	jr lbadah
	nop
	nop
	nop
	jr $+7
	cp 000h
	nop
	nop
	ld c,005h
	cp 004h
	ld b,000h
lbad1h:
	inc b
	dec b
	nop
	inc b
	dec b
	nop
	inc b
	dec b
	nop
lbadah:
	inc b
	dec b
	nop
	jr $+18
	ret m
	nop
	nop
	nop
	inc b
	dec b
	nop
	nop
	nop
	nop
	inc b
	dec b
	nop
lbaech:
	ld (bc),a
	ld bc,00102h
	inc bc
	inc bc
	inc bc
	ld bc,00102h
	ld (bc),a
	ld bc,00204h
	inc b
	ld bc,00102h
	ld (bc),a
	ld bc,00810h
	djnz lbb08h
lbb04h:
	ex af,af'
	ld (bc),a
	inc c
	ex af,af'
lbb08h:
	ex af,af'
	ex af,af'
	inc c
	ex af,af'
	inc b
	inc b
	ld b,008h
	push ix
	call sub_bbc5h
	jr c,lbb52h
	call sub_bb55h
	jr c,lbb52h
	call sub_bb71h
	jr c,lbb52h
	call sub_bb8dh
	jr c,lbb52h
	call sub_bc03h
	jr c,lbb52h
	call sub_bc1ch
	jr c,lbb52h
	call sub_bc2ch
	jr c,lbb52h
	call sub_bc95h
	jr c,lbb52h
	call sub_bcd1h
	jr c,lbb52h
	call sub_bd08h
	jr c,lbb52h
	ld a,(0ca76h)
	or a
	jr nz,lbb4fh
	call sub_bbe1h
	jr c,lbb52h
lbb4fh:
	call sub_bba9h
lbb52h:
	pop ix
	ret
sub_bb55h:
	ld ix,0cc00h
	ld b,008h
lbb5bh:
	exx
	call sub_bd78h
	exx
	jr nc,lbb66h
	call sub_b5afh
	ret c
lbb66h:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz lbb5bh
	or a
	ret
sub_bb71h:
	ld ix,0cc80h
	ld b,030h
lbb77h:
	exx
	call sub_bda1h
	exx
	jr nc,lbb82h
	call sub_b5afh
	ret c
lbb82h:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz lbb77h
	or a
	ret
sub_bb8dh:
	ld ix,0d760h
	ld b,001h
lbb93h:
	exx
	call sub_bdc8h
	exx
	jr nc,lbb9eh
	call sub_b5afh
	ret c
lbb9eh:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz lbb93h
	or a
	ret
sub_bba9h:
	ld ix,0df80h
	ld b,008h
lbbafh:
	exx
	call sub_bdefh
	exx
	jr nc,lbbbah
	call sub_b5afh
	ret c
lbbbah:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz lbbafh
	or a
	ret
sub_bbc5h:
	ld ix,0d7c0h
	ld b,004h
lbbcbh:
	exx
	call sub_be16h
	exx
	jr nc,lbbd6h
	call sub_b5afh
	ret c
lbbd6h:
	exx
	ld de,00004h
	add ix,de
	exx
	djnz lbbcbh
	or a
	ret
sub_bbe1h:
	ld ix,0e070h
	ld b,002h
lbbe7h:
	ld a,(ix+000h)
	or a
	jr z,lbbf8h
	exx
	call sub_be2dh
	exx
	jr nc,lbbf8h
	call sub_b5afh
	ret c
lbbf8h:
	exx
	ld de,00008h
	add ix,de
	exx
	djnz lbbe7h
lbc01h:
	or a
	ret
sub_bc03h:
	ld a,(0ca4ah)
	cp 00ah
	jr nz,lbc01h
	ld a,(0ca4bh)
	cp 00eh
	jr nz,lbc01h
	exx
	ld de,02018h
	ld hl,06080h
	exx
	jp sub_b5afh
sub_bc1ch:
	ld a,(0d8c0h)
	or a
	ret z
	exx
	ld de,01218h
	ld hl,06046h
	exx
	jp sub_b5afh
sub_bc2ch:
	ld a,(0d8c0h)
	or a
	ret nz
	call sub_bc38h
	ret nc
	jp sub_b5afh
sub_bc38h:
	exx
	push bc
	ld hl,laa83h
lbc3dh:
	push hl
	ld a,(0ca4ah)
	cp (hl)
	jr nz,lbc87h
	inc hl
	ld a,(hl)
	cp 0d0h
	jr z,lbc87h
	cp 0ffh
	jr nz,lbc5dh
	ld a,(0ca76h)
	cp 018h
	jr nz,lbc87h
	ld a,(0ca4bh)
	dec a
	jr nz,lbc87h
	jr lbc70h
lbc5dh:
	cp 0feh
	jr nz,lbc6ah
	ld a,(0ca76h)
	cp 02eh
	jr nz,lbc87h
	jr lbc70h
lbc6ah:
	ld a,(0ca4bh)
	cp (hl)
	jr nz,lbc87h
lbc70h:
	pop hl
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	add a,020h
	ld c,a
	inc hl
	ld a,(hl)
	add a,010h
	ld h,a
	ld l,c
	ld de,01220h
	pop bc
	exx
	scf
	ret
lbc87h:
	pop hl
	ld de,00008h
	add hl,de
	ld a,(hl)
	cp 0ffh
	jr nz,lbc3dh
	pop bc
	exx
	and a
	ret
sub_bc95h:
	ld ix,0d500h
	ld b,008h
lbc9bh:
	ld a,(ix+000h)
	or a
	jr z,lbcbah
	exx
	ld a,(ix+008h)
	rra
	and 07fh
	ld d,a
	add a,(ix+003h)
	ld h,a
	call sub_bcc5h
	ld e,a
	add a,(ix+002h)
	ld l,a
	exx
	call sub_b5afh
	ret c
lbcbah:
	exx
	ld de,00010h
	add ix,de
	exx
	djnz lbc9bh
	and a
	ret
sub_bcc5h:
	ld a,(ix+008h)
	cp 008h
	ld a,(ix+007h)
	ret nz
	add a,012h
	ret
sub_bcd1h:
	ld a,(0ca4ah)
	cp 013h
	jr nz,lbcfah
	ld a,(0ca4bh)
	cp 004h
	jr nz,lbcfah
	ld b,003h
lbce1h:
	ld a,b
	exx
	dec a
	add a,a
	add a,a
	ld hl,lbcfch
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	call sub_ac33h
	exx
	call sub_b5afh
	ret c
	djnz lbce1h
lbcfah:
	and a
	ret
lbcfch:
	inc h
	ld (de),a
	ld b,b
	and d
lbd00h:
	inc h
	djnz lbd63h
	ld d,b
	inc e
	djnz $-70
	ld c,h
sub_bd08h:
	ld a,(0ca4ah)
	cp 004h
	jr nz,lbcfah
	call sub_bd2fh
	jr nz,lbcfah
lbd14h:
	ld a,b
	exx
	dec a
	add a,a
	call add_hl_a
	call sub_ac33h
	ld de,00c38h
	exx
	call sub_b5afh
	ret c
	push bc
	call sub_bd2fh
	pop bc
	djnz lbd14h
	and a
	ret
sub_bd2fh:
	ld b,002h
	exx
	ld hl,lbd62h
	exx
	ld a,(0ca4bh)
	cp 017h
	ret z
	exx
	ld hl,lbd6ch
	exx
	cp 013h
	ret z
	ld b,004h
	exx
	ld hl,lbd66h
	exx
	cp 012h
	ret z
	exx
	ld hl,lbd5eh
	exx
	cp 00dh
	ret z
	exx
	ld hl,lbd70h
	exx
	cp 00eh
	ret
lbd5eh:
	jr c,$+78
	jr c,lbdd6h
lbd62h:
	sbc a,b
lbd63h:
	ld c,h
	sbc a,b
	ld (hl),h
lbd66h:
	ld e,b
	ld c,h
	ld e,b
	ld (hl),h
	ret z
	ld (hl),h
lbd6ch:
	ret z
	ld c,h
	ret z
	adc a,h
lbd70h:
	jr c,$+78
	jr c,lbd00h
	sbc a,b
	ld c,h
	sbc a,b
	adc a,h
sub_bd78h:
	ld a,(ix+000h)
	or a
	jr z,lbd9fh
	ld a,(0ca50h)
	cp (ix+004h)
	jr nz,lbd9fh
	ld a,(0ca51h)
	cp (ix+005h)
	jr nz,lbd9fh
	ld a,(ix+002h)
	add a,00ch
	ld l,a
	ld a,(ix+003h)
	add a,004h
	ld h,a
	ld de,00810h
	scf
	ret
lbd9fh:
	or a
	ret
sub_bda1h:
	ld a,(ix+000h)
	or a
	jr z,lbd9fh
	ld a,(0ca50h)
	cp (ix+004h)
	jr nz,lbd9fh
	ld a,(0ca51h)
	cp (ix+005h)
	jr nz,lbd9fh
	ld a,(ix+002h)
	add a,00ch
	ld l,a
	ld a,(ix+003h)
	add a,004h
	ld h,a
	ld de,00810h
	scf
	ret
sub_bdc8h:
	ld a,(ix+000h)
	or a
	jr z,lbd9fh
	ld a,(0ca50h)
	cp (ix+004h)
	jr nz,lbd9fh
lbdd6h:
	ld a,(0ca51h)
	cp (ix+005h)
	jr nz,lbd9fh
	ld a,(ix+002h)
	add a,022h
	ld l,a
	ld a,(ix+003h)
	add a,009h
	ld h,a
	ld de,00a23h
	scf
	ret
sub_bdefh:
	ld a,(ix+000h)
	or a
	jr z,lbd9fh
	ld a,(0ca50h)
	cp (ix+004h)
	jr nz,lbd9fh
	ld a,(0ca51h)
	cp (ix+005h)
	jr nz,lbd9fh
	ld a,(ix+002h)
	add a,010h
	ld l,a
	ld a,(ix+003h)
	add a,008h
	ld h,a
	ld de,00a12h
	scf
	ret
sub_be16h:
	ld a,(ix+000h)
	or a
	jr z,lbd9fh
	ld a,(ix+001h)
	add a,010h
	ld l,a
	ld a,(ix+002h)
	add a,008h
	ld h,a
	ld de,00a12h
	scf
	ret
sub_be2dh:
	ld a,(ix+002h)
	add a,020h
	ld l,a
	ld a,(ix+003h)
	add a,010h
	ld h,a
	ld de,01020h
	scf
	ret
	and a
	ret
	ld a,(0d800h)
	cp 002h
	ret nz
	ld a,(0ca4bh)
	cp 008h
	ret nz
	ld a,(0d816h)
	and a
	ret z
	ld a,(0d801h)
	cp 00ah
	ret nc
	call sub_be8eh
	call sub_bed8h
	ld ix,0cb80h
	ld b,006h
lbe63h:
	push bc
	ld a,(ix+000h)
	and a
	jr z,lbe79h
	ld b,(ix+005h)
	ld c,(ix+003h)
	call sub_be82h
	jr nc,lbe79h
	ld (ix+000h),000h
lbe79h:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz lbe63h
	ret
sub_be82h:
	ld a,(ix+000h)
	cp 006h
	jr z,lbe9fh
	cp 003h
	jr c,lbe9fh
	ret
sub_be8eh:
	ld a,(0cb05h)
	sub 004h
	ld b,a
	ld a,(0cb03h)
	ld c,a
	call lbe9fh
	ret nc
	jp 08dbdh
lbe9fh:
	ld a,(0d803h)
	sub c
	cp 080h
	ret nc
	srl a
	srl a
	srl a
	sub 00fh
	neg
	cp 00ch
	jr nc,lbebeh
	ld hl,lbf2ch
	call lookup_word
sub_bebah:
	ld a,b
	sub l
	cp h
	ret
lbebeh:
	sub 00ch
	add a,a
	add a,a
	ld hl,0bf4ch
sub_bec5h:
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	push de
	call sub_bebah
	pop hl
	ret c
	jr sub_bebah
sub_bed8h:
	ld a,(0d816h)
	and a
	ret z
	ld a,(0df80h)
	and a
	ret z
	ld a,(0df87h)
	and a
	ret nz
	ld hl,(0df82h)
	ld bc,00808h
	add hl,bc
	ld b,h
	ld c,l
	ld a,(0d803h)
	sub c
	cp 080h
	ret nc
	srl a
	srl a
	srl a
	sub 00fh
	neg
	cp 00ah
	ret c
	push bc
	sub 00ah
	add a,a
	add a,a
	ld hl,lbf44h
	call sub_bec5h
	pop bc
	ret nc
	call 06c17h
	ld hl,0d810h
	dec (hl)
	jr nz,lbf22h
	ld a,00ah
	ld (0d801h),a
	jp lb4d5h
lbf22h:
	xor a
	ld (0d816h),a
	ld a,010h
	ld (0d817h),a
	ret
lbf2ch:
	jr nc,$+87
	jr nc,lbf85h
	jr nc,lbf82h
	jr nc,$+74
	jr nc,$+87
	jr nc,lbf98h
	jr nc,$+87
lbf3ah:
	ld b,b
	ld b,l
	ld b,b
	ld b,b
	ld b,b
	ld b,b
	ld b,b
	ld b,b
	ld b,b
	ld b,b
lbf44h:
	ld b,b
	jr nz,$+114
	jr $+66
	jr nz,$+114
	jr lbf8dh
	jr nz,lbfbfh
	jr $+58
	jr nz,lbfc3h
	jr lbf8dh
	jr lbfc7h
	jr nz,lbf99h
	ex af,af'
	ld a,b
	jr lbf3ah
	push hl
	call sub_bf64h
	pop ix
	ret
sub_bf64h:
	push de
	push hl
	call sub_bf94h
	pop hl
	pop de
	ret c
	push de
	push hl
	call sub_bfaah
	pop hl
	pop de
	ret c
	call page_6000_0c
	call sub_bf7dh
	jp after_123_a000_07
sub_bf7dh:
	ld hl,0cb74h
	ld (hl),000h
lbf82h:
	call 07f25h
lbf85h:
	ld a,(0cb74h)
	cp 0ffh
	jr nz,lbf8eh
lbf8ch:
	or a
lbf8dh:
	ret
lbf8eh:
	call sub_b5afh
	jr nc,lbf82h
	ret
sub_bf94h:
	ld a,(0e230h)
	or a
lbf98h:
	ret z
lbf99h:
	exx
	ld a,(0e233h)
	add a,032h
	ld l,a
	ld e,034h
	ld a,(0e234h)
	ld h,a
	ld d,032h
	jr lbfbfh
sub_bfaah:
	ld a,(0ca4ah)
	cp 00ch
	jr nz,lbf8ch
	ld a,(0ca4bh)
	cp 006h
	jr nz,lbf8ch
	exx
	ld de,030b0h
	ld hl,040b8h
lbfbfh:
	exx
	jp sub_b5afh
lbfc3h:
	or l
	nop
	add a,b
	nop
lbfc7h:
	ld b,d
	nop
	nop
	nop
	cp (hl)
	rst 38h
	add a,b
	rst 38h
	ld c,e
	rst 38h
	inc hl
	rst 38h
	add hl,bc
	rst 38h
	nop
	rst 38h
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
	jp sub_b3e3h+2
