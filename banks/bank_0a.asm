; A000h. Clears E1D5h. A nonzero near_id sets CA61h to 1 and a nonzero D8C0h sets it to 2. Otherwise it sets CAB2h to F0h and looks the room up in variant_rooms: a hit stores the third byte at CAB0h and returns, a miss stores 2 at CAB0h and sets CA61h to 1.
variant_select:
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
	ld hl,variant_rooms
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
; A054h. Records of (pager_index, screen_id, CAB0h). A second byte of 39h compares gfx_id with 39h instead. FFh ends.
variant_rooms:
	defb 00eh,004h,001h
	defb 00eh,005h,001h
	defb 013h,039h,001h
	defb 012h,008h,001h
	defb 001h,008h,001h
	defb 00dh,005h,000h
	defb 0ffh
; A067h. Returns when near_id, D8C0h or DFF8h is set. Dispatches CAB0h through jt_variant.
variant_tick:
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

jt_variant_start:
	defw variant_script
	defw variant_two
	defw variant_random
jt_variant_end:
; A082h. Sets CA61h to 2.
variant_two:
	ld hl,0ca61h
	ld (hl),002h
	ret
; A088h. Dispatches CAB1h through jt_variant_script.
variant_script:
	ld a,(0cab1h)
	call dispatch_a

jt_variant_script_start:
	defw variant_start
	defw variant_wait
	defw variant_mark
jt_variant_script_end:
; A094h. Sets CA61h to 2, adds 1 to CAB1h and sets CAB2h to FFh.
variant_start:
	ld hl,0ca61h
	ld (hl),002h
	ld hl,0cab1h
	inc (hl)
	inc hl
	ld (hl),0ffh
	ret
; A0A1h. Counts CAB2h down. At 0 it adds 1 to CAB1h and sets CA61h to 1.
variant_wait:
	ld hl,0cab2h
	dec (hl)
	ret nz
	ld hl,0cab1h
	inc (hl)
	ld hl,0ca61h
	ld (hl),001h
	ret
; A0B0h. Returns unless active_id is 1. Then sets E1D5h.
variant_mark:
	ld a,(0cb21h)
	dec a
	ret nz
	ld hl,0e1d5h
	ld (hl),001h
	ret
; A0BBh. Counts CAB2h down. At 0 it reloads F0h and sets CA61h to a random value from 1 to 4 made from tick and R.
variant_random:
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
; A0D3h. Calls room_init_9b. When CAB6h is clear it falls into room_init_8e.
room_init:
	call room_init_9b
	ld a,(0cab6h)
	or a
	ret nz
; A0DBh. Clears CA8Eh. On pager 4 only: screen 9 stores 2 there. gfx_id 11h stores 1, sets CAB6h, calls start_timer_b7 and icon_restore with HL 90A0h. Either way it stores 40h at CA8Ch.
room_init_8e:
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
	call start_timer_b7
	push hl
	ld hl,090a0h
	call icon_restore
	pop hl
	pop bc
la108h:
	ld (hl),b
	ld a,040h
	ld (0ca8ch),a
	ret
; A10Fh. Clears CA9Bh. On pager 0Ah only: screens 10h, 11h, 0Bh and 0Ch store 1 there. Otherwise cell0 of 3 or 6 stores 0 at CB28h and 20h at CB29h.
room_init_9b:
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
; A143h. Returns when bit 2 of D7D5h is set, bit 4 is clear, tile_kind is 0 or CB39h is set. Otherwise it sets CB39h and bit 3 of D7D5h and stores 1000h at CB3Ah.
arm_cb39:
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
start_timer_b7:
	ld de,01000h
	ld (0cab7h),de
	ret
; A170h. gfx_id 11h stores 1000h at CAB7h. Otherwise, when CAB6h is set (and it is not pager 4, screen 9), it counts the word CAB7h down. At 0 it clears CAB6h, calls room_init_8e and falls into icon_restore with HL 80A0h.
tick_timer_b7:
	ld a,(0ca76h)
	cp 011h
	jr z,start_timer_b7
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
	call room_init_8e
	ld hl,080a0h
; A19Eh. Returns unless active_id is 20h to 22h. Calls slot_d8a4, then copies a 10h by 10h block from HL to D8A4h with lmmm, taking the page from vram_page.
icon_restore:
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
; A1C1h. Sets CA7Bh to 1, CA7Ch to 0, CA7Dh to 2 and bit 7 of D7D7h.
timer_7b_start:
	ld hl,0ca7bh
	ld (hl),001h
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),002h
	ld hl,0d7d7h
	set 7,(hl)
	ret
; A1D2h. Returns when CA7Bh is 0 or 3. State 1 counts the word CA7Ch down, then moves to state 2 with 0200h. State 2 counts it down, then moves to state 3, calls icon_0e_draw and jumps to path_begin.
timer_7b_tick:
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
	call icon_0e_draw
	jr path_begin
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
; A204h. Returns unless active_id is 0Eh. Calls slot_d8a4, then copies a 10h by 10h block to D8A4h with lmmm from (90h, B0h) in states 0 and 1 of CA7Bh, (90h, C0h) in state 2 and (90h, D0h) in state 3.
icon_0e_draw:
	ld a,(0cb21h)
	cp 00eh
	ret nz
	call slot_d8a4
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
; A234h. Stores 1 at E1D8h, 80h at E1D9h and 18h at E1DAh and E1DBh. Sets bit 5 of D7D7h and clears bit 0 of D7E2h.
path_begin:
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
; A24Dh. Returns when E1D8h is 0. Counts E1D9h down; at 0 it stores 80h. At counts 3, 2 and 1 it takes the slot at D6BCh, D6B8h or D6B4h (ids 22h, 21h, 20h). A nonzero slot calls 092D2h and 092DBh. On carry it clears the slot and, when active_id equals the id, falls into slot_d8a4.
path_slots:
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
slot_d8a4:
	ld hl,0d8a4h
	jp sub_b3e5h
la28ch:
	ld (hl),080h
	ret
; A28Fh. Returns when E1D8h is 0. Calls path_step and path_check, then jumps to path_draw.
path_run:
	ld a,(0e1d8h)
	or a
	ret z
	call path_step
	call path_check
	jp path_draw
; A29Dh. When E1DCh is set it counts E1D9h down and clears E1DCh at 0, and does not return until then. Dispatches E1D8h minus 1 through jt_path.
path_step:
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

jt_path_start:
	defw walk_x_inc_78
	defw walk_y_inc_38
	defw walk_x_dec_18
	defw walk_y_inc_58
	defw walk_x_inc_78
	defw walk_y_inc_78
	defw walk_x_dec_18
	defw walk_y_inc_98
	defw walk_x_inc_78
	defw walk_y_dec_78
	defw walk_x_dec_18
	defw walk_y_dec_58
	defw walk_x_inc_78
	defw walk_y_dec_38
	defw walk_x_dec_18
	defw walk_y_dec_18
	defw path_restart
jt_path_end:
; A2D5h. Sets E1D8h to 1.
path_restart:
	ld hl,0e1d8h
	ld (hl),001h
	ret
; A2DBh. Adds 1 to X at E1DAh until it is 78h, then adds 1 to E1D8h.
walk_x_inc_78:
	ld bc,00178h
	jr la2e3h
; A2E0h. Adds FFh to X at E1DAh until it is 18h, then adds 1 to E1D8h.
walk_x_dec_18:
	ld bc,0ff18h
la2e3h:
	ld hl,0e1dah
	jr la311h
; A2E8h. Adds 1 to Y at E1DBh until it is 38h, then adds 1 to E1D8h.
walk_y_inc_38:
	ld bc,00138h
	jr la30eh
; A2EDh. Adds 1 to Y at E1DBh until it is 58h, then adds 1 to E1D8h.
walk_y_inc_58:
	ld bc,00158h
	jr la30eh
; A2F2h. Adds 1 to Y at E1DBh until it is 78h, then adds 1 to E1D8h.
walk_y_inc_78:
	ld bc,00178h
	jr la30eh
; A2F7h. Adds 1 to Y at E1DBh until it is 98h, then adds 1 to E1D8h.
walk_y_inc_98:
	ld bc,00198h
	jr la30eh
; A2FCh. Adds FFh to Y at E1DBh until it is 78h, then adds 1 to E1D8h.
walk_y_dec_78:
	ld bc,0ff78h
	jr la30eh
; A301h. Adds FFh to Y at E1DBh until it is 58h, then adds 1 to E1D8h.
walk_y_dec_58:
	ld bc,0ff58h
	jr la30eh
; A306h. Adds FFh to Y at E1DBh until it is 38h, then adds 1 to E1D8h.
walk_y_dec_38:
	ld bc,0ff38h
	jr la30eh
; A30Bh. Adds FFh to Y at E1DBh until it is 18h, then adds 1 to E1D8h.
walk_y_dec_18:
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
; A31Bh. Returns when E1D8h is 0. Calls path_sprite, then fills the colour rows at DA00h with 0Dh and DA10h with 4Eh.
path_draw:
	ld a,(0e1d8h)
	or a
	ret z
	call path_sprite
	jr la361h
; A325h. Builds the sprite at DC00h at X E1DAh, Y E1DBh. C is 0 when bit 2 of tick is set, else 8, plus 10h from E1D8h of 9. While E1DCh is set Y is offset by +2 or -2 from bit 2 of E1D9h.
path_sprite:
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
; A376h. Returns when E1DCh is set. Runs the three slot checks. When D704h is 0Eh and a trigger edge is set, it tests path_near against the pair at CA84h. On a hit it clears CA7Bh, E1D8h and D66Ch to D66Eh, sets bit 4 of D7D7h, clears bit 7 of D7DFh, clears the 10h block at CA84h with hmmv, calls owned_remove, call_b172_b8c4, clears DC00h and jumps to slot_d8a4.
path_check:
	ld a,(0e1dch)
	or a
	ret nz
	call path_slot_20
	call path_slot_21
	call path_slot_22
	ld a,(0d704h)
	cp 00eh
	ret nz
	ld a,(0ca07h)
	and 030h
	ret z
	ld hl,0ca84h
	call path_near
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
	call owned_remove
	call call_b172_b8c4
	ld hl,0dc00h
	ld a,0e0h
	ld bc,0000fh
	call fill_with
	jp slot_d8a4
; A3D4h. HL points at a (X, Y) pair. Carry when E1DBh equals Y and E1DAh is from X-8 up to X+17h.
path_near:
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
; A3F1h. HL points at a (X, Y) pair. Carry when E1DAh equals X and E1DBh equals Y.
path_at:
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
; A401h. Checks the slot at D6B4h (id 20h) against the pair at CA7Eh.
path_slot_20:
	ld hl,0ca7eh
	ld de,0d6b4h
	ld b,020h
; A409h. B is the id, DE the slot and HL the pair. Returns when the slot is 0. Stores B at D8E5h and HL at D8E1h and tests path_at. On a hit it sets E1DCh, stores 30h at E1D9h, calls 092D2h and 092DBh and, on carry, clears the slot, clears a 10h block with hmmv, calls owned_remove and call_b172_b8c4, and runs slot_d8a4 when D704h is the id.
path_slot_check:
	ld a,(de)
	or a
	ret z
	ld a,b
	ld (0d8e5h),a
	ld (0d8e1h),hl
	push de
	call path_at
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
	call owned_remove
	call call_b172_b8c4
	ld a,(0d8e5h)
	ld b,a
	ld a,(0d704h)
	cp b
	ret nz
	jp slot_d8a4
; A45Dh. Checks the slot at D6B8h (id 21h) against the pair at CA80h.
path_slot_21:
	ld hl,0ca80h
	ld de,0d6b8h
	ld b,021h
	jr path_slot_check
; A467h. Checks the slot at D6BCh (id 22h) against the pair at CA82h.
path_slot_22:
	ld hl,0ca82h
	ld de,0d6bch
	ld b,022h
	jr path_slot_check
; A471h. Calls B172h and jumps to B8C4h.
call_b172_b8c4:
	call sub_b172h
	jp lb8c4h
; A477h. Clears E070h to E07Fh. Pager 10h returns unless CA43h is 6. Each spot_rooms record that matches pager_index and screen_id fills the next 8-byte slot at E070h, then E078h, with 1, 0, the high nibble plus 1, the low nibble times 16 and 10h.
spots_init:
	ld hl,0e070h
	ld bc,0000fh
	call fill_byte
	ld hl,spot_rooms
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
; A4C9h. Calls spot_restore for the slots at E070h and E078h.
spots_restore:
	ld hl,0e070h
	call spot_restore
	ld hl,0e078h
; A4D2h. Returns when the slot at HL is empty or its state is below 2. Copies the 20h by 20h block at E0A0h back to the slot position (bytes 2 and 3) with hmmm.
spot_restore:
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
; A4F1h. Calls spot_update for the slots at E070h and E078h, each with the other slot in DE.
spots_update:
	ld hl,0e070h
	ld de,0e078h
	push hl
	push de
	call spot_update
	pop hl
	pop de
; A4FEh. Updates the slot at HL; DE is the other slot. State 0 waits for in_box, copies a 20h by 20h block and advances. State 1 counts byte 3 down by 2 and redraws. A state of 2 or more tests in_box with BC 0418h and on a hit sets handler_index to 1Ah (pager 13h stores 20h at D821h instead) and clears the slot.
spot_update:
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
	jr z,spot_state_1
	jp nc,spot_state_2
	ld bc,00020h
	push hl
	call in_box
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
spot_next_state:
	ld a,l
	and 0f8h
	inc a
	ld l,a
	inc (hl)
	ret
spot_state_1:
	inc hl
	inc hl
	dec (hl)
	dec (hl)
	jr z,spot_state_1_end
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
	call strip_lmmm
	pop hl
	ld b,(hl)
	push hl
	xor a
	sub (hl)
	ld d,a
	ld h,0d0h
	call strip_lmmm
	call room_flag_carry
	pop hl
	ret c
	dec hl
spot_copy_pos:
	ld d,(hl)
	dec hl
	ld e,(hl)
	ld hl,0e090h
	ld bc,0201fh
	jp hmmm_from_other
; A578h. Returns carry when pager 3, screen 10h has CACAh set, or pager 4, screen 5 has CACCh set. active_id of 3 never sets it.
room_flag_carry:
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
spot_state_1_end:
	jp spot_next_state
; A5AAh. Steps HL by 2 and copies the 20h by 20h block at E090h with hmmm_from_other.
spot_copy_back:
	inc hl
	inc hl
	jr spot_copy_pos
; A5AEh. Returns when B is 0. Copies a strip from L of 90h with lmmm. The page flag from vram_page picks the source Y.
strip_lmmm:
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
spot_state_2:
	ld bc,00418h
	call in_box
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
; A5ECh. HL points at (X, Y), B is an offset and C the range. Calls in_box_actor first; when that does not return carry it tests the player position at CB03h and CB05h.
in_box:
	push hl
	call in_box_actor
	pop hl
	ld d,001h
	ret c
	ld a,(0cb05h)
	ld e,a
	ld a,(0cb03h)
	ld d,a
; A5FCh. D and E are the position. Carry when both axes minus B minus the byte at HL are below C.
box_compare:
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
; A609h. Returns NC unless the actor kind at CB80h is 8. Otherwise tests the actor position at CB83h and CB85h against the box.
in_box_actor:
	ld a,(0cb80h)
	cp 008h
	jp nz,la589h
	ld a,(0cb83h)
	ld d,a
	ld a,(0cb85h)
	ld e,a
	jr box_compare
; A61Bh. Records of (pager_index, screen_id, packed position). Position nibbles are X and Y in 16-pixel units. FFh ends.
spot_rooms:
	defb 003h,010h,042h
	defb 003h,010h,082h
	defb 003h,011h,068h
	defb 004h,005h,094h
	defb 004h,005h,099h
	defb 005h,000h,034h
	defb 005h,001h,042h
	defb 005h,003h,091h
	defb 005h,005h,033h
	defb 005h,007h,021h
	defb 005h,008h,066h
	defb 005h,008h,068h
	defb 008h,001h,017h
	defb 008h,003h,019h
	defb 008h,004h,095h
	defb 008h,006h,098h
	defb 00eh,004h,057h
	defb 010h,000h,054h
	defb 010h,001h,056h
	defb 011h,005h,077h
	defb 012h,010h,036h
	defb 013h,005h,074h
	defb 0ffh
; A65Eh. A is an id. 17h sets bit 6 of D7D6h. 2Ah sets bit 4 of D7D8h and clears bit 6 of D7D2h. 2Dh sets bit 5 of D7D9h. 0Ch sets bit 6 of D7DAh and clears bit 4 of D7DFh. 2Bh sets bit 5 of D7DAh and clears bit 4 of D7DFh. 16h clears bit 6 of D7E1h.
item_flags:
	cp 017h
la660h:
	jr z,flag_17
	cp 02ah
	jr z,flag_2a
	cp 02dh
	jr z,flag_2d
	cp 00ch
	jr z,flag_0c
	cp 02bh
	jr z,flag_2b
	cp 016h
	ret nz
	ld hl,0d7e1h
	res 6,(hl)
	ret
flag_17:
	ld hl,0d7d6h
	set 6,(hl)
	ret
flag_2a:
	ld hl,0d7d8h
	set 4,(hl)
	ld hl,0d7d2h
	res 6,(hl)
	ret
flag_2d:
	ld hl,0d7d9h
	set 5,(hl)
	ret
flag_0c:
	ld hl,0d7dah
	set 6,(hl)
flag_clr_df4:
	ld hl,0d7dfh
	res 4,(hl)
	ret
flag_2b:
	ld hl,0d7dah
	set 5,(hl)
	jr flag_clr_df4
; A6A4h. Stores 1 at E1F8h, 0 at E1F9h, 4 at E1FAh and 0 at E1FBh. Stores E and D at E1FCh and E1FDh and E0h at E1FEh and E1FFh. Stores E and D at E25Ch and E25Dh.
burst_start:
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
; A6C2h. Calls burst_step and jumps to burst_draw.
burst_run:
	call burst_step
	jp burst_draw
; A6C8h. Returns when E1F8h is 0. Counts E1FAh down and reloads 4. Each reload adds 1 to E1F9h. At 2 it fills E1FEh from burst_offsets_b. At 4 it clears E1F9h, adds 1 to E1FBh, ends at 6 and otherwise fills E1FCh from burst_offsets_a. Each point is E25Ch and E25Dh plus the offset word picked by E1FBh; at 5 it is E0h.
burst_step:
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
	ld hl,burst_offsets_a
	ld de,0e1fch
	jr la6feh
la6f3h:
	xor a
	ld (0e1f8h),a
	ret
la6f8h:
	ld hl,burst_offsets_b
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
; A71Ah. Five (Y, X) offset words added to the burst point E25Ch/E25Dh for E1FCh/E1FDh by E1FBh.
burst_offsets_a:
	defw 00000h,01008h,0f018h,0f810h,01008h
; A724h. Five (Y, X) offset words for E1FEh/E1FFh.
burst_offsets_b:
	defw 018f8h,0f0f0h,00400h,00815h,0f008h
; A72Eh. Fills DC28h to DC5Fh with E0h. When E1F8h is set it calls burst_sprites and burst_colors.
burst_draw:
	ld de,0dc29h
	ld hl,0dc28h
	ld (hl),0e0h
	ld bc,00037h
	ldir
	ld a,(0e1f8h)
	or a
	ret z
	call burst_sprites
	call burst_colors
	ret
; A747h. Draws the point at E1FCh and E1FDh with burst_points at DC28h, using E1F9h as the frame. Then the point at E1FEh and E1FFh at DC44h with the frame E1F9h plus 2, masked to 3.
burst_sprites:
	ld de,0dc28h
	exx
	ld a,(0e1fch)
	ld e,a
	ld a,(0e1fdh)
	ld d,a
	exx
	ld a,(0e1f9h)
	call burst_points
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
; A76Eh. A selects a list from burst_sprite_ptrs. The first byte is the first pattern. Each (dy, dx) pair added to the point in the shadow registers is stored at DE as a sprite attribute. The pattern goes up by 4 each time. FFh ends.
burst_points:
	ld hl,burst_sprite_ptrs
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
; A793h. Takes a list from burst_color_ptrs by E1F9h and fills a 10h-byte colour row at DAA0h for each byte until FFh.
burst_colors:
	ld a,(0e1f9h)
	ld hl,burst_color_ptrs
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
; A7B5h. Four lists for burst_points, one per frame.
burst_sprite_ptrs:
	defw burst_sprites_0,burst_sprites_1,burst_sprites_2,burst_sprites_3
; A7BDh. First pattern, then (dy, dx) pairs. FFh ends.
burst_sprites_0:
	defb 078h,008h,0f9h,008h,009h,008h,009h,0ffh
; A7C5h. First pattern, then (dy, dx) pairs. FFh ends.
burst_sprites_1:
	defb 084h,000h,000h,000h,010h,010h,000h,010h,010h,004h,006h,010h,002h,009h,010h,0ffh
; A7D5h. First pattern, then (dy, dx) pairs. FFh ends.
burst_sprites_2:
	defb 0a0h,000h,000h,000h,010h,010h,000h,010h,010h,010h,000h,010h,010h,000h,008h,0ffh
; A7E5h. First pattern, then (dy, dx) pairs. FFh ends.
burst_sprites_3:
	defb 0bch,00ah,003h,000h,008h,00bh,010h,009h,004h,004h,00ch,0ffh
; A7F1h. Four lists of colour bytes for burst_colors, one per frame.
burst_color_ptrs:
	defw burst_colors_0,burst_colors_1,burst_colors_2,burst_colors_3
; A7F9h. One colour byte per 10h-byte row at DAA0h. FFh ends.
burst_colors_0:
	defb 00ah,00ah,007h,000h,000h,000h,000h,003h,003h,003h,003h,00ah,00ah,00ah,0ffh
; A808h. One colour byte per row. FFh ends.
burst_colors_1:
	defb 00ah,00ah,00ah,00ah,007h,007h,007h,003h,003h,003h,00ah,00ah,0ffh
; A815h. One colour byte per row. FFh ends.
burst_colors_2:
	defb 003h,003h,003h,003h,00ah,00ah,00ah,00ah,00ah,007h,0ffh
; A820h. One colour byte per row. FFh ends.
burst_colors_3:
	defb 003h,003h,003h,00ah,00ah,000h,000h,00ah,00ah,00ah,00ah,007h,007h,007h,0ffh
; A82Fh. Calls area_flags_clear, area_flags_db and area_flags_pager, then jumps to area_flags_gfx.
area_flags:
	call area_flags_clear
	call area_flags_db
	call area_flags_pager
	jp area_flags_gfx
; A83Bh. ANDs the flag bytes: D7D2h with EFh, D7D5h FDh, D7D6h F7h, D7D8h 7Fh, D7DBh 1Ch, D7DCh DFh, D7E0h EAh, D7E1h 5Dh and D7E3h ABh.
area_flags_clear:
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
; A877h. Sets bit 6 or bit 5 of D7DBh from pager_index. Pagers 1 to 5 and 10h up set bit 6, 0Bh to 0Fh set bit 5. Pager 6 and 8 also read screen_id and gfx_id. Pagers 0, 7, 9 and 0Ah set nothing.
area_flags_db:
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
; A8AFh. Jumps to the per-pager routine for pager_index. Pagers 2 to 6, 9 and 0Ch return.
area_flags_pager:
	ld a,(0ca4ah)
	or a
	jr z,area_flags_00
	cp 001h
	jr z,area_flags_01
	cp 007h
	jp z,area_flags_07
	cp 008h
	jp z,area_flags_08
	cp 00ah
	jp z,area_flags_0a
	cp 00bh
	jp z,area_flags_0b
	cp 00dh
	jp z,area_flags_0d
	cp 00eh
	jp z,area_flags_0e
	cp 00fh
	jp z,area_flags_0f
	cp 010h
	jp z,area_flags_10
	cp 011h
	jp z,area_flags_11
	cp 012h
	jp z,area_flags_12
	cp 013h
	jp z,area_flags_13
	ret
; A8F1h. Pager 0. Screens 0Ah to 0Ch set bit 2 of D7D0h and clear bit 3 of D7DDh.
area_flags_00:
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
; A905h. Pager 1. Clears bit 0 of D7D0h and sets bit 3 of D7E2h.
area_flags_01:
	ld hl,0d7d0h
	res 0,(hl)
	ld hl,0d7e2h
	set 3,(hl)
	ret
; A910h. Pager 0Ah. Calls set_e3_bit2. Screens 9 to 18h except 0Bh, 0Ch, 10h, 11h and 15h set bit 2 of D7E0h.
area_flags_0a:
	call set_e3_bit2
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
; A931h. Sets bit 2 of D7E3h when screen_id is 0Bh, 0Ch, 10h or 11h.
set_e3_bit2:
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
; A949h. Pager 0Bh. Sets bit 0 of D7D2h and clears bit 0 of D7DCh. Screen 5 also sets bit 7 of D7D3h.
area_flags_0b:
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
; A95Fh. Pager 0Eh. Screens 4 and 5 set bit 0 of D7E0h.
area_flags_0e:
	ld hl,0d7e0h
	ld a,(0ca4bh)
	cp 004h
	jr z,la96ch
	cp 005h
	ret nz
la96ch:
	set 0,(hl)
	ret
; A96Fh. Pager 0Fh. Screen 0 sets bit 2 of D7D3h. Other screens set bit 6 of D7E3h and bit 0 of D7D3h.
area_flags_0f:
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
; A986h. Pager 7. Sets bit 4 of D7E3h and calls set_e1_bit7 and set_e1_bit5. Screens 0Bh and 0Dh set bit 7 of D7DBh, screens 0Eh and 0Fh set bit 4 of D7D2h, and all four set bit 4 of D7E0h.
area_flags_07:
	ld hl,0d7e3h
	set 4,(hl)
	call set_e1_bit7
	call set_e1_bit5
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
; A9B5h. Sets bit 7 of D7E1h when screen_id is 10h to 13h.
set_e1_bit7:
	ld hl,0d7e1h
	ld a,(0ca4bh)
	cp 010h
	ret c
	cp 014h
	ret nc
	set 7,(hl)
	ret
; A9C4h. Sets bit 5 of D7E1h when screen_id is 0, 1, 5, 6 or 0Ah.
set_e1_bit5:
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
; A9DCh. Pager 0Dh. Screen 5 sets bit 3 of D7D6h.
area_flags_0d:
	ld a,(0ca4bh)
	cp 005h
	ret nz
	ld hl,0d7d6h
	set 3,(hl)
	ret
; A9E8h. Pager 8. Sets bit 0 of D7D4h.
area_flags_08:
	ld hl,0d7d4h
	set 0,(hl)
	ret
; A9EEh. Pager 10h. Clears bit 1 of D8E0h.
area_flags_10:
	ld hl,0d8e0h
	res 1,(hl)
	ret
; A9F4h. Pager 11h. Screen 5 sets bit 1 of D7DAh.
area_flags_11:
	ld a,(0ca4bh)
	cp 005h
	ret nz
	ld hl,0d7dah
	set 1,(hl)
	ret
; AA00h. Pager 12h. Calls set_d8_bit7. Screen 0Eh sets bit 2 of D7DAh, other screens set bit 1 of D7DBh.
area_flags_12:
	call set_d8_bit7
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
; AA14h. Sets bit 7 of D7D8h when screen_id is 5, 7 or 9.
set_d8_bit7:
	ld a,(0ca4bh)
	cp 005h
	jr z,set_d8_bit7_hl
	cp 007h
	jr z,set_d8_bit7_hl
	cp 009h
	ret nz
set_d8_bit7_hl:
	ld hl,0d7d8h
	set 7,(hl)
	ret
; AA28h. Pager 13h. Sets bit 2 of D7E0h, calls set_d5_bit1 and set_d8_bit7_s4 and sets bit 0 of D7DBh. Screens below 4 set bit 5 of D7DCh.
area_flags_13:
	ld hl,0d7e0h
	set 2,(hl)
	call set_d5_bit1
	call set_d8_bit7_s4
	ld hl,0d7dbh
	set 0,(hl)
	inc hl
	ld a,(0ca4bh)
	cp 004h
	ret nc
	set 5,(hl)
	ret
; AA42h. Sets bit 1 of D7D5h when screen_id is 5.
set_d5_bit1:
	ld a,(0ca4bh)
	cp 005h
	ret nz
	ld hl,0d7d5h
	set 1,(hl)
	ret
; AA4Eh. Sets bit 7 of D7D8h when screen_id is 4.
set_d8_bit7_s4:
	ld a,(0ca4bh)
	cp 004h
	jr z,set_d8_bit7_hl
	ret
; AA56h. gfx_id 39h: screen 1 sets bit 1 of D7D8h. gfx_id 29h: screen 2 or more sets bit 1 of D7E1h.
area_flags_gfx:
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
; AA78h. Returns when D8A4h is 0. Calls 086D0h with HL 06BCCh and scroll_apply, then dispatches ix+1 through jt_scroll.
scroll_actor_run:
	ld a,(0d8a4h)
	and a
	ret z
	ld hl,06bcch
	call 086d0h
	call scroll_apply
	ld a,(ix+001h)
	ld hl,jt_scroll_start
	call dispatch_a
jt_scroll_start:
	defw scroll_00_start
	defw scroll_01_wait
	defw scroll_02_end
	defw scroll_03_enter
	defw scroll_04_run
	defw scroll_05_end
	defw scroll_06_down
	defw scroll_07_hold
	defw scroll_08_up
	defw scroll_09_wait
	defw scroll_0a_hold
	defw scroll_0b_down
	defw scroll_0c_up
; AAA9h. Writes R#23 with D8A5h when CA1Ch is set, otherwise with 0.
scroll_apply:
	ld a,(0ca1ch)
	and a
	jr z,laab2h
	ld a,(0d8a5h)
laab2h:
	ld b,a
	ld c,017h
	jp WRTVDP
; AAB8h. Step 0. Clears CB39h and stub_ptr, sets bit 2 of D7D5h, clears bit 6 of D7E0h and sets busy to 1. Calls 07A33h with DE 6060h and 06B75h, then goes to the next step.
scroll_00_start:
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
	jr scroll_next
; AADBh. Step 1. Calls 07A38h and returns while E270h is set. Then calls 061CEh with DE 0D10h and goes to the next step.
scroll_01_wait:
	call 07a38h
	ld a,(0e270h)
	and a
	ret nz
	ld de,00d10h
	call 061ceh
	jr scroll_next
; AAEBh. Step 2. Calls 061FEh and returns while that is NZ. Then calls 07A3Eh, clears D8A4h and falls into clear_busy.
scroll_02_end:
	call 061feh
	ret nz
	call 07a3eh
	xor a
	ld (0d8a4h),a
; AAF6h. Clears busy and goes to the next step.
clear_busy:
	xor a
	ld (0cb3ch),a
	jr scroll_next
; AAFCh. Step 3. Returns unless screen_id is 8. Sets busy and CA1Ch to 1 and clears D8A5h. Sets ix+0Dh to 0, ix+11h to 1, ix+0Eh to 80h, ix+3 to 0 and ix+5 to 60h, then goes to the next step.
scroll_03_enter:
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
; AB22h. Adds 1 to ix+1.
scroll_next:
	inc (ix+001h)
	ret
; AB26h. Step 4. Counts ix+0Eh down. While it runs it adds 1 to ix+3, takes 1 from D8A5h, copies a strip with hmmm and calls scroll_anim with BC 0501h. At 0 it calls 06B75h and 061CEh with DE 0EC0h and goes to the next step.
scroll_04_run:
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
	jr scroll_anim
lab4dh:
	call 06b75h
	ld de,00ec0h
lab53h:
	call 061ceh
	jr scroll_next
; AB58h. B reloads ix+11h and C steps the frame ix+0Dh. Counts ix+11h down. At 0 it reloads B, adds C to ix+0Dh (mod 4), calls 06CBAh when bit 0 of the frame is set in step 4 and 06CB6h otherwise, then draws 38h rows from scroll_src with hmmm.
scroll_anim:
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
	ld hl,scroll_src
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
; AB9Dh. Four source words for scroll_anim. The low byte is the source X.
scroll_src:
	defw 06030h,08868h,0b030h,0d868h
; ABA5h. Step 5. Calls 061FEh and returns while that is NZ. Then calls 07A3Eh, clears a block with hmmm, sets ix+0Fh to A0h and ix+11h and ix+16h to 1, calls clear_busy and 06B12h and jumps to 08685h.
scroll_05_end:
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
	call clear_busy
	call 06b12h
	jp 08685h
; ABD4h. Step 6. Calls scroll_down_2 and returns on carry. Then falls into scroll_06_tail.
scroll_06_down:
	call scroll_down_2
	ret c
; ABD8h. Sets ix+0Eh to 31h, clears ix+0Fh and ix+18h and goes to the next step.
scroll_06_tail:
	ld (ix+00eh),031h
	xor a
	ld (ix+00fh),a
	ld (ix+018h),a
	jp scroll_next
; ABE6h. Calls scroll_anim with BC 0201h, adds 2 to ix+3, takes 2 from D8A5h and compares ix+3 with ix+0Fh.
scroll_down_2:
	ld bc,00201h
	call scroll_anim
	inc (ix+003h)
	inc (ix+003h)
	ld hl,0d8a5h
	dec (hl)
	dec (hl)
	ld a,(ix+003h)
	cp (ix+00fh)
	ret
; ABFEh. Step 8. Calls scroll_up_1 and returns while that is NC, then jumps to scroll_06_tail.
scroll_08_up:
	call scroll_up_1
	ret nc
	jr scroll_06_tail
; AC04h. Calls scroll_anim with BC 04FFh, takes 1 from ix+3, adds 1 to D8A5h and compares ix+3 with ix+0Fh.
scroll_up_1:
	ld bc,004ffh
	call scroll_anim
	dec (ix+003h)
	ld hl,0d8a5h
	inc (hl)
	ld a,(ix+003h)
	cp (ix+00fh)
	ret
; AC18h. Step 7. Counts ix+0Eh down; at 0 it goes to scroll_turn. Every 8th count, unless the player is inside the box around ix+3, it adds 1 to ix+0Fh and calls 09B30h.
scroll_07_hold:
	dec (ix+00eh)
	jr z,scroll_turn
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
; AC4Bh. Sets ix+11h to 1. From step 7 it takes 1 off ix+0Dh, sets ix+0Fh to 60h plus a random 0 to 1Fh and goes to step 8. Otherwise it adds 1 to ix+0Dh, sets ix+0Fh to B4h minus a random 0 to 1Fh and goes to step 6.
scroll_turn:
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
; AC88h. Step 9. Counts ix+0Eh down; at 0 it goes to scroll_turn. Every 16th count it adds 1 to ix+18h, up to 3, and starts an object in the first free of two 10h-byte slots at D4C0h, then jumps to 06A6Fh. An odd count uses X-58h and Y 38h, an even count X-48h and Y 80h.
scroll_09_wait:
	dec (ix+00eh)
	jr z,scroll_turn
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
; ACEAh. Step 0Ah. Sets busy and ix+0Fh to 88h. ix+3 of 88h goes to step 20h, below 88h to step 0Bh and above to step 0Ch.
scroll_0a_hold:
	ld a,001h
	ld (0cb3ch),a
	ld (ix+00fh),088h
	ld a,(ix+003h)
	cp 088h
	jr z,scroll_to_20
	ld a,00ch
	jp c,scroll_next
	ld (ix+001h),a
	ret
; AD03h. Step 0Bh. Calls scroll_down_2 and returns on carry. Then goes to step 20h.
scroll_0b_down:
	call scroll_down_2
	ret c
; AD07h. Stores 20h in ix+1.
scroll_to_20:
	ld (ix+001h),020h
	ret
; AD0Ch. Step 0Ch. Calls scroll_up_1 and returns while that is NC, then goes to step 20h.
scroll_0c_up:
	call scroll_up_1
	ret nc
	jr scroll_to_20
; AD12h. Calls blast_pos and adds 1 to ix+0Fh. Every 8th count it jumps to 06A48h.
blast_step_a:
	call blast_pos
	inc (ix+00fh)
	ld a,(ix+00fh)
	and 007h
	ret nz
	jp 06a48h
; AD21h. Takes ix+0Fh and 0Ch, doubled, as the group in blast_offsets and copies its 4 (Y, X) pairs to DC28h at a stride of 4. Stores the pattern from blast_patterns by ix+0Fh and 3, and 4 more on every other sprite, at DC2Ah. Unpacks blast_colors to DAA0h.
blast_pos:
	ld a,(ix+00fh)
	and 00ch
	add a,a
	ld hl,blast_offsets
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
	ld hl,blast_patterns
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
	ld de,blast_colors
	jp unpack
; AD8Eh. Four groups of four (Y, X) pairs. blast_pos copies one group by ix+0Fh and 0Ch.
blast_offsets:
	defb 078h,030h,068h,040h,068h,070h,048h,070h
	defb 078h,040h,058h,040h,078h,070h,060h,070h
	defb 070h,040h,050h,040h,078h,080h,058h,070h
	defb 068h,038h,048h,040h,068h,078h,050h,070h
; ADAEh. Four sprite patterns for blast_pos, 28h to 3Ch.
blast_patterns:
	defb 028h,030h,038h,03ch
; ADB2h. Unpack stream for the colour rows at DAA0h.
blast_colors:
	defb 010h,007h,010h,04ah,010h,007h,010h,04ah,010h,007h,010h,04ah,010h,007h,010h,04ah,000h
; ADC3h. Takes bits 2 to 4 of ix+0Fh to pick a word of blast_ring and calls blast_sprites with it. Adds 1 to ix+0Fh and, every 8th count, jumps to 06A44h.
blast_step_b:
	ld a,(ix+00fh)
	rrca
ladc7h:
	rrca
	and 007h
	ld hl,blast_ring
	call lookup_word
	ex de,hl
	call blast_sprites
	ld a,(ix+00fh)
	inc (ix+00fh)
	and 007h
	jp z,06a44h
	ret
; ADE0h. DE is a (dy, dx) offset. Fills DC28h with E0h for 20h bytes. Picks a list from blast_list_ptrs by ix+0Fh and 3. For each entry it stores Y, X and pattern in the sprite table and fills a colour row of 10h bytes at DAA0h.
blast_sprites:
	push de
	ld hl,0dc28h
	ld bc,0001fh
	ld a,0e0h
	call fill_with
	pop de
	ld a,(ix+00fh)
	and 003h
	ld hl,blast_list_ptrs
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
; AE28h. Four lists for blast_sprites, picked by ix+0Fh and 3.
blast_list_ptrs:
	defw blast_list_0,blast_list_1,blast_list_2,blast_list_3
; AE30h. Count, then (dy, dx, pattern, colour) entries.
blast_list_0:
	defb 003h,008h,009h,080h,007h,008h,009h,07ch,00ah,008h,000h,078h,00ah
; AE3Dh. Count, then (dy, dx, pattern, colour) entries.
blast_list_1:
	defb 007h,009h,010h,09ch,007h,010h,002h,098h,007h,003h,006h,094h,007h,010h,010h,090h
	defb 00ah,010h,000h,08ch,00ah,000h,010h,088h,00ah,000h,000h,084h,00ah
; AE5Ah. Count, then (dy, dx, pattern, colour) entries.
blast_list_2:
	defb 007h,000h,008h,0b8h,00ah,010h,010h,0b4h,00ah,010h,000h,0b0h,00ah,010h,010h,0ach
	defb 003h,010h,000h,0a8h,003h,000h,010h,0a4h,003h,000h,000h,0a0h,003h
; AE77h. Count, then (dy, dx, pattern, colour) entries.
blast_list_3:
	defb 005h,009h,004h,0cch,00ah,004h,00ch,0c8h,00ah,00bh,010h,0c4h,003h,000h,008h,0c0h
	defb 003h,00ah,003h,0bch,003h
; AE8Ch. Eight (dy, dx) offset words for blast_step_b, picked by bits 2 to 4 of ix+0Fh.
blast_ring:
	defw 06828h,02800h,05800h,04020h,05048h,03018h,05820h,04030h
; AE9Ch. Walks 44h positions from (80h, 30h), stepped by ix+0Eh divided by 2 times 11 modulo 60h, and clears a 2 by 2 block with hmmv on each.
blast_wipe:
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
; AED6h. Calls 0642Ch and the CB4Bh check. D701h of 1 jumps to B185h. Otherwise it clears CB52h and CB5Ch, blanks the screen, calls clear_marks, sets R#7 to 0Fh, clears the sprites and the SAT and calls weapon_menu_reset and weapon_menu_draw. Stores the result of B880h with C 7 at D704h, calls B3F9h and B8C7h, sets CABDh and shows the screen.
weapon_menu_open:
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
	call clear_marks
laef6h:
	call 045beh
	ld bc,00f07h
	call WRTVDP
	call 0846fh
	call clear_sprites
	call clear_sat
	call weapon_menu_reset
	call weapon_menu_draw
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
clear_marks:
	ld hl,0df80h
	ld bc,0003fh
	jp fill_byte
; AF30h. Like weapon_menu_open for the second menu. D701h of 1 jumps to B1DFh. It clears CB52h, calls equip_menu_reset and equip_menu_draw, B401h, B926h, B17Dh and 08ED8h, copies cell0 and cell1 to CA70h and shows the screen.
equip_menu_open:
	call 0642ch
	call sub_bbddh
	ld a,(0d701h)
	dec a
	jp z,lb1dfh
	ld hl,0cb52h
	ld (hl),000h
	call vdp_wait
	call screen_off
	call clear_marks
	call 045beh
	ld bc,00f07h
	call WRTVDP
	call 0846fh
	call clear_sprites
	call clear_sat
	call equip_menu_reset
	call equip_menu_draw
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
; AF88h. Calls B161h, B002h, B36Fh, B00Eh, B13Ah, B145h and B38Fh, then jumps to B150h.
weapon_menu_draw:
	call sub_b161h
	call sub_b002h
	call sub_b36fh
	call sub_b00eh
	call sub_b13ah
	call sub_b145h
	call sub_b38fh
	jp lb150h
; AFA0h. Calls B161h, B008h, B374h, B042h and B13Ah, then jumps to B3C1h.
equip_menu_draw:
	call sub_b161h
	call sub_b008h
	call sub_b374h
	call sub_b042h
	call sub_b13ah
	jp lb3c1h
; AFB2h. Copies 0Bh bytes from weapon_menu_init to D700h, copies D70Bh and D70Ch to D702h and D703h, and clears 40h bytes at D710h.
weapon_menu_reset:
	ld de,0d700h
	ld hl,weapon_menu_init
	ld bc,0000bh
	ldir
	ld hl,0d70bh
	jr lafdbh
; AFC2h. Initial D700h block for weapon_menu_reset.
weapon_menu_init:
	defb 000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h
; AFCDh. Copies 8 bytes from equip_menu_init to D700h, copies D70Dh and D70Eh to D702h and D703h, and clears 40h bytes at D710h.
equip_menu_reset:
	ld de,0d700h
	ld hl,equip_menu_init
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
; AFEBh. Initial D700h block for equip_menu_reset.
equip_menu_init:
	defb 001h,001h,000h,000h,000h,000h,000h,000h
; AFF3h. Walks 23h bytes at D710h and clears the first one equal to A.
owned_remove:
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
	call path_run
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
	call owned_remove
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
	call owned_remove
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
