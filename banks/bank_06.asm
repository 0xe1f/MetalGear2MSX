; Bank 6 at A000h. page_a000_06 maps this window.
; A000h. The bosses kind must be 1 and cell0 must be 7 or 8. A matching cell within 40h on both axes clears the shots kind, hides the sprite at DC18h, and subtracts 8 from field 10h. A remaining count plays song 48h.
heli_stinger_hit:
	ld a,(bosses)
	cp 001h
	ret nz
	ld a,(cell0)
	sub 007h
	cp 002h
	ret nc
	ld a,(bosses+actor.state)
	cp 003h
	ret c
	ld a,(bosses+boss.can_hit)
	and a
	ret z
	ld a,(shots)
	cp fired_stinger
	ret nz
	ld a,(shots+actor.state)
	cp 003h
	ret nz
	ld hl,(stinger_aim)
	ld a,l
	call band_lo
	ld c,b
	ld l,a
	ld a,h
	call band_hi
	ld h,a
	ld de,(cell0)
	ld a,d
	add a,b
	ld d,a
	ld a,e
	add a,c
	ld e,a
	ld a,(bosses+actor.cell0)
	cp e
	ret nz
	ld a,(bosses+actor.cell1)
	cp d
	ret nz
	ld a,(bosses+actor.pos_y)
	sub l
	cp 040h
	ret nc
	ld a,(bosses+actor.pos_x)
	sub h
	cp 040h
	ret nc
	xor a
	ld (shots),a
	ld (drawn_weapon),a
	inc a
	ld (0caeah),a
	ld hl,sprite_attr+018h
	ld (hl),0e0h
	ld hl,bosses+actor.hits
	ld a,(hl)
	sub 008h
	ld (hl),a
	jr z,st_20
	jr nc,go_17
st_20:
	ld a,020h
	ld (bosses+actor.state),a
	ret
go_17:
	ld a,008h
	ld (heli_hit_flash),a
	jp sfx_damage_low
; A07Eh. B starts at FFh. A below 5 is incremented. Otherwise 5, then 6, are subtracted and B climbs. The byte is shifted left by 5 and 10h is subtracted.
band_hi:
	ld b,0ffh
	cp 005h
	jr c,band_hi_skip
	sub 005h
	inc b
	cp 006h
	jr c,mul_20
	sub 006h
	inc b
	jr mul_20
band_hi_skip:
	inc a
	jr mul_20
; A093h. B starts at 1 and counts down across those same bands. The byte is shifted left by 5 and 10h is subtracted.
band_lo:
	ld b,001h
	cp 005h
	jr c,mul_20
	sub 005h
	dec b
	cp 006h
	jr c,mul_20
	sub 006h
	dec b
mul_20:
	add a,a
	add a,a
	add a,a
	add a,a
	add a,a
	sub 010h
	ret
; A0ABh. Clears 40h bytes at CB00h and 10h bytes 40h after it, then sets act_enter and the position.
init_play:
	ld hl,player_state
	ld bc,0003fh
	call fill_byte
	ld hl,player_state+040h
	ld bc,0000fh
	call fill_byte
	xor a
	ld (0ca58h),a
	inc a
	ld hl,equip_recs
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,player_state
	ld (hl),act_enter
	inc l
	ld (hl),00dh
	ld hl,00303h
	ld (last_dir),hl
	ld a,010h
	ld (landing_wait),a
	ld a,020h
	ld (expose),a
	ld a,080h
	ld (smoke_wait),a
	ld hl,pos_y
	ld a,050h
	ld (hl),06eh
	inc l
	inc l
	ld (hl),0a5h
	ld a,001h
	ld (opening_on),a
	ld (opening_colors),a
	ret
; A0F9h. Inside an elevator: the car's 14h by 0Eh tiles go to cell_map. The rows below
; them, and two columns at the right of the doorway, become tile 45h, a wall.
car_to_map:
	ld hl,saved_map
	ld de,cell_map+3*018h+5
	ld bc,0140eh
car_to_map_row:
	push bc
	ld b,c
car_to_map_col:
	ld a,(hl)
	ld (de),a
	inc hl
	inc de
	djnz car_to_map_col
	ld a,018h
	sub c
	call add_de_a
	pop bc
	djnz car_to_map_row
	ld hl,cell_map+21*018h+0
	ld bc,0047h
	ld a,045h
	call fill_with
	ld hl,cell_map+17*018h+19
	call car_wall
	ld hl,cell_map+18*018h+19
	call car_wall
	ld hl,cell_map+19*018h+19
	call car_wall
	ld hl,cell_map+20*018h+19
; A133h. Two tiles of wall at HL.
car_wall:
	ld a,045h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; A139h. in_jungle set stores 6 at floor_sound. Otherwise on_swamp set stores 5.
arm_b:
	ld b,006h
	ld a,(in_jungle)
	or a
	jr nz,arm_b_skip
	dec b
	ld a,(on_swamp)
	or a
	ret z
arm_b_skip:
	ld a,b
	ld (floor_sound),a
	jr bit_go
; A14Dh. Clears story_on_loud_floor. A zone match sets it, stores C at floor_sound, and runs the stub when the actor is free.
clr_bit2:
	ld hl,story_flags+(story_on_loud_floor>>3)
	res 7-(story_on_loud_floor&7),(hl)
	ld a,(in_car)
	or a
	ret nz
	ld a,(near_id)
	or a
	ret nz
	call zone_c
	ret nc
	push hl
	ld hl,story_flags+(story_on_loud_floor>>3)
	set 7-(story_on_loud_floor&7),(hl)
	pop hl
	ld a,c
	ld (floor_sound),a
bit_go:
	ld a,(moved)
	or a
	ret nz
	ld a,(crouched)
	or a
	ret nz
	ld hl,floor_sounded
	ld a,(step_frame)
	or a
	jr z,bit_go_skip
	cp 002h
	jr z,bit_go_skip
	ld (hl),000h
	ret
bit_go_skip:
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	call floor_sound_play
	ld a,(floor_sound)
	cp 006h
	ret z
	jp phase_low_06
; A196h. floor_sound is the surface class from zone_c. Index 0 is the grating.
; Index 4 is the sand.
floor_sound_play:
	ld a,(floor_sound)
	call dispatch_a
	defw sfx_grating, sfx_step_hall_1, sfx_step_hall_4, sfx_step_hall_2, sfx_sand, sfx_step_swamp, sfx_step_jungle, sfx_step_hall_3
; A1ACh. The position goes to 7F69h. The pager and the screen then choose C, and carry means the zone matched.
zone_c:
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	call tile_at
	ld b,a
	ld a,(gfx_id)
	or a
	jr nz,zone_c_none
	ld a,(pager_index)
	dec a
	jr z,zone_c_01
	dec a
	jp z,zone_c_02
	cp 002h
	jr z,zone_c_04
	cp 005h
	jr z,zone_c_07
	cp 008h
	jr z,zone_c_0a
	cp 009h
	jr z,zone_c_0b
	cp 00ah
	jr z,zone_c_0c
	cp 00bh
	jp z,zone_c_0d
	cp 00ch
	jp z,zone_c_0e
	cp 00dh
	jp z,zone_c_0f
	cp 00eh
	jp z,zone_c_10
	cp 010h
	jr z,zone_c_12
	cp 011h
	jr z,zone_c_13
zone_c_none:
	and a
	ret
zone_c_01:
	ld c,000h
	ld de,08189h
	ld a,(screen_id)
	cp 00bh
	jr nz,zone_c_0b
	ld de,0010dh
	jr zone_c_range
zone_c_04:
	ld c,001h
	ld de,00810h
	ld a,(screen_id)
	cp 017h
	jr z,zone_c_range
	cp 00dh
	jp z,zone_c_carry
	cp 012h
	jp z,zone_c_carry
	and a
	ret
; Pager 7, screens 0Eh and 0Fh. Cells (5,7) and (6,7) on the rear path.
; Class 4, so every step plays sfx_sand.
zone_c_07:
	ld c,004h
	ld a,(screen_id)
	cp 00eh
	ccf
	ret nc
	cp 010h
	ret
zone_c_0b:
	ld c,000h
	ld de,08189h
zone_c_range:
	ld a,b
	cp d
	jr c,zone_c_none
	cp e
	ret
zone_c_0c:
	ld a,(screen_id)
	cp 004h
	ret nc
	ld c,000h
	ret
; Pager 0Ah. cell0 below 4 and cell1 below 8. Class 4, sfx_sand, when
; the tile is 11h..18h or 01h..02h. That window is screens 00h, 01h,
; 04h, and 05h..08h, and only those tiles.
zone_c_0a:
	ld a,(cell0)
	cp 004h
	ccf
	ret nc
	ld a,(cell1)
	cp 008h
	ccf
	ret nc
	ld c,004h
	ld de,01119h
	call zone_c_range
	ret c
	ld c,004h
	ld de,00103h
	jr zone_c_range
; Pager 2. Grating (class 0) when the 7F69h byte is in 01h..4Fh.
zone_c_02:
	ld c,000h
	ld de,0150h
	jr zone_c_range
zone_c_12:
	ld c,000h
	ld de,0818dh
	jr zone_c_range
zone_c_13:
	ld a,(screen_id)
	cp 004h
	ret nc
	ld c,001h
	or a
	jr z,zone_c_13_carry
	ld c,003h
	dec a
	jr z,zone_c_13_carry
	ld c,007h
	dec a
	jr z,zone_c_13_carry
	ld c,002h
zone_c_13_carry:
	scf
	ret
zone_c_0d:
	ld a,(screen_id)
	or a
	jr z,zone_c_10
	cp 005h
	ccf
	ret nc
zone_c_10:
	ld c,000h
	scf
	ret
zone_c_0e:
	ld a,(screen_id)
	cp 004h
	ret nc
	ld c,000h
	ret
zone_c_0f:
	ld a,(screen_id)
	or a
	ret nz
	scf
	ld c,000h
	ret
zone_c_carry:
	scf
	ret
; A2AAh. The refuse bar on B2 against Snake. pusher_block moves him, and once he is at X
; 20h to 3Fh he falls into the grinder pit (player_state 10h) and dies.
pusher_shove:
	ld a,(player_state)
	cp 010h
	ret z
	ld a,(pusher_on)
	or a
	ret z
	call pusher_block
	ld a,(pos_x)
	cp 040h
	ret nc
	cp 020h
	ret c
	cp 040h
	ld (pos_x),a
	ld a,010h
	ld (player_state),a
	ret
; A2CCh. Keeps Snake out of the bar. On its left it pushes him along, except on its way
; back. On its right he cannot pass it.
pusher_block:
	ld a,(pusher_x)
	add a,008h
	ld hl,pos_x
	cp (hl)
	jr nc,pusher_block_skip2
	ld a,(pusher_step)
	dec a
	ret z
	ld b,018h
	ld a,(op_id)
	cp 002h
	jr nz,pusher_block_skip
	ld a,(hold)
	or a
	jr nz,pusher_block_skip
	ld a,(dir)
	cp 003h
	jr c,pusher_block_skip
	ld b,020h
pusher_block_skip:
	ld a,(pusher_x)
	sub (hl)
	neg
	cp b
	ret nc
	ld a,(pusher_x)
	add a,b
	ld (pos_x),a
	ret
pusher_block_skip2:
	ld a,(pusher_step)
	cp 002h
	ret z
	ld b,006h
	ld a,(op_id)
	cp 002h
	jr nz,pusher_block_skip3
	ld a,(hold)
	or a
	jr nz,pusher_block_skip3
	ld a,(dir)
	cp 003h
	jr c,pusher_block_skip3
	ld b,00eh
pusher_block_skip3:
	ld a,(pusher_x)
	sub (hl)
	cp b
	ret nc
	ld a,(pusher_x)
	sub b
	ld (pos_x),a
	ret
; A330h. The belts in belt_list. Carry, with A snapped to (X1 - 10h) & F8h,
; means both axes hit. The three bytes after X1 are copied to belt_mode.
; Y0 is inclusive. Y1 and X1 are exclusive. A first byte of 32h matches
; gfx_id 32h, the tower floor 1 truck room, and the next byte is skipped.
; Any other first byte is the zone, and the byte after it is the screen.
belt_scan:
	ld hl,belt_list
belt_scan_loop:
	ld a,(hl)
	cp 0ffh
	jr z,belt_scan_none
	push hl
	cp 032h
	jr nz,belt_scan_zone
	ld a,(gfx_id)
	cp 032h
	jr nz,belt_scan_next
	inc hl
	jr belt_scan_box
belt_scan_zone:
	ld a,(pager_index)
	cp (hl)
	jr nz,belt_scan_next
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,belt_scan_next
belt_scan_box:
	inc hl
	ld a,(pos_y)
	cp (hl)
	jr c,belt_scan_next
	inc hl
	cp (hl)
	jr nc,belt_scan_next
	inc hl
	ld a,(pos_x)
	cp (hl)
	jr c,belt_scan_next
	inc hl
	cp (hl)
	jr nc,belt_scan_next
	ld a,(hl)
	sub 010h
	and 0f8h
	push af
	inc hl
	ld de,belt_mode
	ldi
	ldi
	ldi
	pop af
	pop hl
	scf
	ret
belt_scan_next:
	pop hl
	ld de,00009h
	add hl,de
	jr belt_scan_loop
belt_scan_none:
	and a
	ret
; A387h. Both axes below C0h walk the 6-byte screen records at BB76h.
span_6:
	ld a,(pos_y)
	cp 0c0h
	ret nc
	ld a,(pos_x)
	cp 0c0h
	ret nc
	xor a
	ld de,water_current
	ld (de),a
	ld hl,span_recs
span_6_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	ld a,(screen_id)
	cp (hl)
	ret c
	push hl
	call z,span_st
	pop hl
	ld a,(de)
	or a
	ret nz
	ld bc,00006h
	add hl,bc
	jr span_6_loop
; A3B2h. Stores the record byte when both axes sit inside the four limits.
span_st:
	inc hl
	ld a,(pos_y)
	cp (hl)
	ret c
	inc hl
	cp (hl)
	ret nc
	inc hl
	ld a,(pos_x)
	cp (hl)
	ret c
	inc hl
	cp (hl)
	ret nc
	inc hl
	ld a,(hl)
	ld (de),a
	ret
; A3C8h. Metal Gear is beaten and Snake has to throw everything away. Sets discard_mode
; and busy, and takes at once what the menus cannot throw: all weapons but the mat and
; the mice, the suppressor, the oxygen tank, both eggs, the spray, and the ammo slot.
discard_start:
	xor a
	ld hl,discard_mode
	ld (hl),001h
	inc l
	ld (hl),004h
	inc l
	ld (hl),a
	inc l
	ld (hl),010h
	ld (frozen),a                 ; clear the ration latch
	inc a
	ld (busy),a
	ld hl,pins_taken+1
	set 7,(hl)
	ld hl,pins_taken
	ld a,(hl)
	or 0fch
	ld (hl),a
	ld hl,weapon_recs
	ld bc,0001fh
	call fill_byte
	ld hl,rec_gas
	ld bc,00003h
	call fill_byte
	ld hl,rec_lighter
	ld bc,0000bh
	call fill_byte
	ld hl,rec_oxygen
	ld bc,00003h
	call fill_byte
	ld hl,rec_snake_egg
	ld bc,00007h
	call fill_byte
	ld hl,rec_spray
	ld bc,00007h
	call fill_byte
	ld hl,rec_ammo
	ld bc,00003h
	jp fill_byte
; A428h. near_id or phase set returns. Otherwise the 9-byte list at anim_list is walked.
anim_9:
	ld a,(near_id)
	or a
	ret nz
	ld a,(phase)
	or a
	ret nz
	ld a,(pager_index)
	cp 009h
	jr z,anim_9_skip
	cp 00bh
	jr nz,anim_9_start
	ld a,(story_flags+(story_crevasse_crossed>>3))
	bit 7-(story_crevasse_crossed&7),a
	ret z
	jr anim_9_start
anim_9_skip:
	ld a,(story_flags+(story_box_call_due>>3))
	bit 7-(story_box_call_due&7),a
	ret nz
anim_9_start:
	ld hl,anim_list
anim_9_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	cp 032h
	jr nz,anim_9_skip2
	ld a,(gfx_id)
	cp 032h
	jr nz,anim_9_next
	inc hl
	jr anim_9_hit
anim_9_skip2:
	ld a,(pager_index)
	cp (hl)
	jr nz,anim_9_next
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,anim_9_next
anim_9_hit:
	push hl
	call sfx_conveyor
	pop hl
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	ld c,a
	inc hl
	ld a,(tick)
	and 007h
	jr nz,anim_9_skip3
	ld a,(tick)
	bit 3,a
	jr z,anim_9_rows
	inc hl
	inc hl
	jr anim_9_rows
anim_9_next:
	pop hl
	ld de,00009h
	add hl,de
	jr anim_9_loop
anim_9_rows:
	push bc
	push hl
	ld a,c
	ld bc,0102h
	call mode_a
	pop hl
	pop bc
	djnz anim_9_rows
anim_9_skip3:
	pop hl
	ret
; A4ADh. A of 0, 1, or 2 jumps to the page-0, page-40h, or page-80h grid copy.
mode_a:
	or a
	jp z,grid_hmmm2_page_00
	dec a
	jp z,grid_hmmm2_page_40
	dec a
	jp z,grid_hmmm2_page_80
	ret
anim_list:
	defb 009h,002h,030h,078h,006h,0fch,0fdh,0feh
	defb 0ffh,001h,016h,078h,068h,015h,0c0h,0c1h
	defb 0c2h,0c3h,00ah,005h,060h,028h,014h,07ah
	defb 07bh,07ch,07dh,00ah,009h,030h,088h,014h
	defb 07ah,07bh,07ch,07dh,032h,0ffh,058h,068h
	defb 027h,070h,071h,072h,073h,0ffh
; A4E8h. in_car or gfx_id set returns. page_scf carry returns. Every 16th
; tick, and only for six of the sixteen high nibbles, it plays sfx_drip.
tick_gate:
	ld a,(in_car)
	or a
	ret nz
	ld a,(gfx_id)
	or a
	ret nz
	call page_scf
	ret c
	ld a,(tick)
	and 00fh
	or a
	ret nz
	ld a,(tick)
	rra
	rra
	rra
	rra
	and 00fh
	or a
	jr z,tick_gate_skip
	cp 001h
	jr z,tick_gate_skip
	cp 004h
	jr z,tick_gate_skip
	cp 009h
	jr z,tick_gate_skip
	cp 00ah
	jr z,tick_gate_skip
	cp 00bh
	ret nz
tick_gate_skip:
	jp sfx_drip
; A51Fh. Carry clear is the sfx_drip area. Pager 6, except screens 07h
; and 10h. Pager 8, screens 0Ah through 0Fh. Any other pager returns carry.
page_scf:
	ld a,(pager_index)
	cp 006h
	jr z,page_scf_skip2
	cp 008h
	jr z,page_scf_skip
page_scf_loop:
	scf
	ret
page_scf_skip:
	ld a,(screen_id)
	cp 00ah
	ret c
	cp 010h
	ccf
	ret
page_scf_skip2:
	ld a,(screen_id)
	cp 007h
	jr z,page_scf_loop
	cp 010h
	jr z,page_scf_loop
	and a
	ret
; A543h. Packs A into a bit index and returns those two bits of the selected byte.
nib_rot:
	ld c,a
	ld b,000h
	or a
	jr z,nib_rot_go
	ld b,020h
	rlca
	rlca
	rlca
	rlca
	add a,b
	ld b,a
	ld a,c
	cp 009h
	jr nz,nib_rot_go
	ld a,(scene_id)
	cp 005h
	jr nz,nib_rot_go
	ld a,(natasha_face_tick)
	ld hl,tile_rows_bf30
	jr nib_rot_loop
nib_rot_go:
	ld a,(portrait_tick)
	ld hl,tile_rows_beec
nib_rot_loop:
	add a,b
	ld b,a
	rra
	rra
	and 03fh
	call add_hl_a
	ld a,b
	and 003h
	inc a
	ld b,a
	ld a,(hl)
nib_rot_bits:
	rlca
	rlca
	djnz nib_rot_bits
	and 003h
	ld b,a
	ld a,c
	cp 009h
	ld a,b
	ret nz
	ld a,(scene_id)
	cp 005h
	ld a,b
	ret nz
	ld a,(natasha_face)
	or a
	ld a,b
	ret z
	ld a,(natasha_face)
	dec a
	ret
; A598h. follow_mode of 0 returns. One less selects the follower_a, follower_b, or follower_c record.
place_followers:
	ld a,(follow_mode)
	or a
	ret z
	dec a
	call dispatch_a
	defw place_follower_a, place_follower_ab, place_follower_ab, place_follower_c
; A5A9h. Fills the record at HL from the position and dir. The first use is follower_a.
place_follower_a:
	ld hl,follower_a
	jr rec_dfd_skip
; A5AEh. Fills follower_a, then fills the follower_b record from the position.
place_follower_ab:
	call place_follower_a
	ld hl,follower_b
	jr rec_dfd_skip
; A5B6h. Fills the follower_c record from the position.
place_follower_c:
	ld hl,follower_c
rec_dfd_skip:
	ld b,000h
	ld (hl),003h
	inc l
	ld (hl),001h
	inc l
	ld (hl),b
	inc l
	ld a,(pos_y)
	ld (hl),a
	inc l
	ld (hl),b
	inc l
	ld a,(pos_x)
	ld (hl),a
	inc l
	ld a,(dir)
	ld (hl),a
	inc hl
	ld (hl),b
	ret
; A5D6h. Walks rows_list. FEh starts a row and FFh ends it. Each cell is drawn twice, 10h apart.
rows_fe:
	ld hl,rows_list
rows_fe_loop:
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
rows_fe_loop2:
	ld a,(hl)
	ld c,a
	inc a
	ret z
	inc a
	jr z,rows_fe_skip2
	push hl
	ld a,c
	and a
	ld hl,0000h
	jr z,rows_fe_skip
	and 01fh
	add a,a
	add a,a
	add a,a
	ld h,a
	ld a,c
	and 0e0h
	rrca
	rrca
	add a,040h
	ld l,a
rows_fe_skip:
	ld a,0c0h
	call box_lmmm
	ld a,0d0h
	call box_lmmm
	ld a,d
	add a,009h
	ld d,a
	pop hl
	inc hl
	jr rows_fe_loop2
rows_fe_skip2:
	inc hl
	jr rows_fe_loop
; A60Fh. LMMM of 8 by 8. A is passed through.
box_lmmm:
	push hl
	push de
	push bc
	ld bc,00808h
	call lmmm
	pop bc
	pop de
	pop hl
	ret
rows_list:
	defb 03ch,038h,00ch,001h,014h,009h,000h,018h
	defb 021h,009h,01ah,0feh,03ch,040h,00dh,002h
	defb 015h,00ah,000h,019h,022h,00ah,01ch,0ffh
; A634h. read_pad, then set_moved.
pan_pad:
	call read_pad
	jr set_moved
; A639h. Masks input and input_edge. expose_side set, or act_span, keeps only up and down.
; The direction is stored at pad_dir and the held bits at pad_held.
read_pad:
	ld c,00fh
	ld a,(in_jungle)
	or a
	jr nz,read_pad_b
	ld a,(on_swamp)
	or a
	jr nz,read_pad_b
	ld a,(tile_kind)
	or a
	jr nz,read_pad_b
	ld a,(expose_side)
	or a
	jr nz,read_pad_a
	ld a,(player_state)
	cp 00bh
	jr nz,read_pad_b
read_pad_a:
	ld c,003h
read_pad_b:
	ld a,(input_edge)
	and c
	jr nz,read_pad_skip
	ld hl,pad_held
	ld a,(input)
	and c
	ld b,a
	and (hl)
	ld a,b
	jr nz,read_pad_skip3
	ld hl,pad_held_before
	ld a,(input)
	and c
	and (hl)
	ld a,b
	jr z,read_pad_skip3
	ld a,(hl)
	ld (hl),000h
	jr read_pad_skip2
read_pad_skip:
	ld a,(pad_held)
	ld (pad_held_before),a
	ld a,(input_edge)
	and c
	ld c,a
	and 001h
	jr nz,read_pad_skip2
	ld a,c
	and 002h
	jr nz,read_pad_skip2
	ld a,c
	and 004h
	jr nz,read_pad_skip2
	ld a,c
	and 008h
read_pad_skip2:
	ld (pad_held),a
read_pad_skip3:
	ld hl,pad_dir_tab
	call add_hl_a
	ld a,(hl)
	ld (pad_dir),a
	ret
pad_dir_tab:
	defb 000h,001h,002h,000h,003h,000h,000h,000h
	defb 004h,000h,000h,000h,000h,000h,000h,000h
; A6B8h. Copies dir. Input outside the mask sets moved. Otherwise moved is cleared and dir becomes pad_dir.
set_moved:
	ld a,(dir)
	ld (last_dir),a
	ld b,00fh
	ld a,(in_jungle)
	or a
	jr nz,set_moved_skip2
	ld a,(on_swamp)
	or a
	jr nz,set_moved_skip2
	ld a,(tile_kind)
	or a
	jr nz,set_moved_skip2
	ld a,(expose_side)
	or a
	jr nz,set_moved_skip
	ld a,(player_state)
	cp 00bh
	jr nz,set_moved_skip2
set_moved_skip:
	ld b,003h
set_moved_skip2:
	ld a,(input)
	and b
	jr nz,set_moved_skip3
	inc a
	ld (moved),a
	ret
set_moved_skip3:
	xor a
	ld (moved),a
	ld a,(pad_dir)
	and a
	ret z
	ld (dir),a
	ret
; A6F9h. class_tile and jolt_tick run. discard_mode set counts discard_blink_wait down and toggles discard_blink every four ticks.
tog_4:
	call class_tile
	call jolt_tick
	ld hl,discard_mode
	ld a,(hl)
	or a
	ret z
	inc l
	dec (hl)
	ret nz
	ld (hl),004h
	inc l
	ld a,(hl)
	xor 001h
	ld (hl),a
	ret
; A710h. The Zanzibar rear swamp. allow_1 keeps screens 02h, 03h, and 08h,
; screen 04h at pos_y >= 8Fh and pos_x >= 4Eh, and screen 09h at pos_y < A0h
; and pos_x >= 20h. A tile of 01h-03h, 06h-0Fh, or 17h-2Ah sets on_swamp.
; expose at least 11h becomes 10h and plays sfx_sinking. Every eighth tick
; after that counts expose down and plays it again. At 0, act_death and
; bgm_death. Tile 0 and the other ids call store_expose and play nothing.
class_tile:
	ld hl,scratch+2
	call allow_1
	ld a,(hl)
	or a
	ret nz
	xor a
	ld (on_swamp),a
	ld a,(edge_id)
	or a
	ret nz
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	call tile_at
	or a
	jr z,class_tile_skip3
	cp 001h
	jr z,class_tile_skip
	cp 004h
	jr c,class_tile_skip
	cp 006h
	jr c,class_tile_skip4
	cp 010h
	jr c,class_tile_skip
	cp 017h
	jr c,class_tile_skip4
	cp 02bh
	jr nc,class_tile_skip4
class_tile_skip:
	ld a,001h
	ld (on_swamp),a
	ld a,002h
	ld (expose_side),a
	ld a,(expose)
	or a
	ret z
	cp 011h
	jr nc,class_tile_skip2
	ld hl,sink_wait
	dec (hl)
	ret nz
	ld (hl),008h
	ld hl,expose
	dec (hl)
	ld a,(hl)
	or a
	jp nz,sfx_sinking
	ld hl,player_state
	ld (hl),act_death
	jp bgm_death
class_tile_skip2:
	ld hl,sink_wait
	ld (hl),001h
	ld a,010h
	ld (expose),a
	jp sfx_sinking
class_tile_skip3:
	ld a,001h
	ld (on_swamp),a
	ld c,01ah
	ld b,002h
	call store_expose
	ld hl,sink_wait
	ld (hl),001h
	ret
class_tile_skip4:
	ld bc,0020h
	jp store_expose
; A798h. Stores 0 or 1 at HL from gfx_id, the pager, the screen, and the position.
allow_1:
	ld (hl),000h
	ld a,(gfx_id)
	or a
	jr nz,allow_1_skip
	ld a,(pager_index)
	cp 007h
	jr nz,allow_1_skip
	ld a,(screen_id)
	cp 002h
	ret z
	cp 003h
	ret z
	cp 004h
	jr z,allow_1_skip2
	cp 008h
	ret z
	cp 009h
	jr nz,allow_1_skip
	ld a,(pos_y)
	cp 0a0h
	ret nc
	ld a,(pos_x)
	cp 020h
	ret c
allow_1_skip:
	ld (hl),001h
	ret
allow_1_skip2:
	ld a,(pos_y)
	cp 08fh
	ret c
	ld a,(pos_x)
	cp 04eh
	ret c
	ld (hl),001h
	ret
; A7D9h. jolt_on set counts jolt_left down and clears jolt_on at 0.
jolt_tick:
	ld a,(jolt_on)
	or a
	ret z
	ld hl,jolt_left
	dec (hl)
	ret nz
	ld hl,jolt_on
	ld (hl),000h
	ret
; A7E9h. One enemy shot, by kind. Only the question mark, Red Blaster's grenade and the
; helicopter's round have a step. The others fly straight on.
enemy_shot_step:
	ld a,(ix+actor.kind)
	dec a
	call dispatch_a
	defw notice_step, enemy_shot_step_none, red_grenade_step, enemy_shot_step_none, enemy_shot_step_none, enemy_shot_step_none, heli_round_step, enemy_shot_step_none
; A800h. The question mark over a guard who heard a noise. It hops from side to side,
; four times, 2 frames each. Then sfx_notice, and without an alert he says something
; (bc_8418). It goes at once when he does something else.
notice_step:
	call notice_owner_gone
	ret z
	ld a,(de)
	inc de
	cp 00ah
	jr z,notice_sleeper
	cp 003h
	ld a,(de)
	ld c,a
	jr z,notice_beret
	sub 00ah
	cp 004h
	jr c,notice_hop
	ld a,(phase)
	dec a
	jr nz,notice_no_alert
	ld a,c
	sub 006h
	cp 002h
	jr c,notice_hop
	ld a,c
	sub 00ah
	cp 002h
	jr c,notice_hop
notice_no_alert:
	ld a,c
	sub 008h
	cp 002h
	jp c,enemy_shot_hide
	ld a,(phase)
	and a
	jp z,bank_04_05.enemy_shot_end
	ld a,c
	cp 006h
	ret nc
	jp bank_04_05.enemy_shot_end
notice_beret:
	sub 004h
	cp 002h
	jp nc,bank_04_05.enemy_shot_end
notice_hop:
	dec (ix+enemy_shot.wait)
	ret nz
	ld (ix+enemy_shot.wait),002h
	inc (ix+enemy_shot.hops)
	ld a,(ix+enemy_shot.hops)
	cp 004h
	ret nz
	call sfx_notice
	push ix
	ld e,(ix+enemy_shot.owner_lo)
	ld d,(ix+enemy_shot.owner_hi)
	push de
	pop ix
	ld a,(phase)
	and a
	call z,bank_04_05.bc_8418
	pop ix
; A86Fh. The kinds with no step.
enemy_shot_step_none:
	ret
; A870h. A sleeper: it goes when he is awake.
notice_sleeper:
	ld a,(de)
	and a
	jp z,bank_04_05.enemy_shot_end
	jr notice_hop
; A877h. Z when the guard is gone, and it with him.
notice_owner_gone:
	ld e,(ix+enemy_shot.owner_lo)
	ld d,(ix+enemy_shot.owner_hi)
	ld a,(de)
	and a
	ret nz
	call bank_04_05.enemy_shot_end
	xor a
	ret
; A885h. It falls until it is within 10h of land_y. Then it lies there and explodes for
; 10h frames.
red_grenade_step:
	ld a,(ix+actor.state)
	and a
	jr nz,red_grenade_bursting
	call red_grenade_blink
	ld a,(ix+actor.pos_y)
	sub (ix+grenade.land_y)
	cp 010h
	jr c,red_grenade_burst
	ld h,(ix+actor.dpos0)
	ld l,(ix+actor.dpos_y_frac)
	ld de,00c0h
	add hl,de
	ld (ix+actor.dpos0),h
	ld (ix+actor.dpos_y_frac),l
	ret
red_grenade_burst:
	inc (ix+actor.state)
	ld (ix+enemy_shot.wait),010h
	ld (ix+enemy_shot.picture),002h
	xor a
	ld (ix+actor.dpos0),a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos1),a
	ld (ix+actor.dpos_x_frac),a
	jp sfx_explosion
red_grenade_bursting:
	call red_grenade_blink
	ret nz
	jp bank_04_05.enemy_shot_drop
; A8CBh. Counts wait down, and changes the picture every other frame.
red_grenade_blink:
	dec (ix+enemy_shot.wait)
	ret z
	ld a,(ix+enemy_shot.wait)
	and 001h
	ret nz
	ld a,(ix+enemy_shot.picture)
	rra
	ccf
	rla
	ld (ix+enemy_shot.picture),a
	or 001h
	ret
; A8E1h. It is gone after 6 frames.
heli_round_step:
	dec (ix+enemy_shot.wait)
	ret nz
	jp bank_04_05.enemy_shot_drop
; A8E8h. Red Blaster's grenade, from his hand toward the Y where Snake stands. It takes
; two sprites.
red_grenade_new:
	call sfx_throw
	ld (hl),001h
	inc hl
	ld (hl),001h
	ld (iy+enemy_shot.slot),c
	ld a,(pos_y)
	sub 010h
	ld (iy+grenade.land_y),a
	ld (iy+actor.dpos_x_frac),030h
	ld (iy+actor.dpos0),0feh
	ld (iy+actor.kind),enemy_grenade
	ld a,(ix+actor.pos_y)
	sub 010h
	ld (iy+actor.pos_y),a
	ld a,(ix+actor.pos_x)
	sub 010h
	ld (iy+actor.pos_x),a
	ld a,007h
	push bc
	call bank_04_05.enemy_shot_color
	pop bc
	inc c
	ld a,048h
	jp bank_04_05.enemy_shot_color
; A924h. One round of the helicopter's burst, where the burst has got to.
heli_round_new:
	call sfx_heli_gun
	ld (hl),001h
	ld (iy+enemy_shot.slot),c
	ld (iy+actor.kind),enemy_heli_round
	ld (iy+enemy_shot.wait),006h
	ld hl,(scratch+6)
	ld (iy+actor.pos_y),h
	ld (iy+actor.pos_x),l
	ld a,007h
	jp bank_04_05.enemy_shot_color
; A942h. From a guard to the mouth of his gun, by the way he looks, into shot_offset.
gun_offset:
	ld a,(ix+actor.frame)
	rrca
	and 003h
	ld hl,gun_offsets
	call lookup_word
	ld (shot_offset),hl
	ret
gun_offsets:
	defw 00e8h, 00f0h, 0fae8h, 05eah
; A95Ah. The same for Predator, by his frame.
predator_gun_offset:
	ld a,(ix+actor.frame)
	and 007h
	ld hl,predator_gun_offsets
	call lookup_word
	ld (shot_offset),hl
	ret
predator_gun_offsets:
	defw 04eah, 0fc06h, 0f2feh, 0efeh, 0f2f8h, 0ef8h, 0f202h, 0e02h
; A979h. The sprites of one enemy shot. What Black Color throws has pattern B8h, the
; round of a guard or a boss 18h. The helicopter's is F0h, then F4h.
enemy_shot_draw:
	ld a,(ix+actor.kind)
	cp 003h
	jr z,red_grenade_draw
	dec a
	jp z,notice_draw
	call bank_04_05.enemy_shot_sprite
	ld a,(ix+actor.kind)
	cp 005h
	ld c,0b8h
	jp z,enemy_shot_put
	cp 007h
	ld c,018h
	jp nz,enemy_shot_put
	ld de,0fef8h
	ld a,(ix+enemy_shot.wait)
	cp 004h
	ld c,0f0h
	jp nc,enemy_shot_put_at
	ld c,0f4h
	jp enemy_shot_put_at
red_grenade_draw:
	ld a,(ix+enemy_shot.picture)
	ld hl,red_grenade_pictures
	call add_hl_a
	ld c,(hl)
	call bank_04_05.enemy_shot_sprite
	ld b,002h
red_grenade_draw_loop:
	call enemy_shot_put
	inc c
	inc c
	inc c
	inc c
	djnz red_grenade_draw_loop
	ret
red_grenade_pictures:
	defb 080h,088h,030h,038h
; A9C7h. One sprite with pattern C at its place.
enemy_shot_put:
	ld de,0000h
; The same, D and E off.
enemy_shot_put_at:
	ld a,(ix+actor.pos_y)
	add a,d
	ld (hl),a
	inc hl
	ld a,(ix+actor.pos_x)
	add a,e
	ld (hl),a
	inc hl
	ld (hl),c
	inc hl
	inc hl
	ret
; The question mark, pattern E0h, over the guard: left, middle, right, middle. Not at
; the edge of the screen.
notice_draw:
	ld a,(ix+enemy_shot.hops)
	and 003h
	ld bc,0f0e0h
	jr z,notice_draw_go
	ld b,008h
	rra
	jr nc,notice_draw_go
	ld bc,0fcd8h
notice_draw_go:
	ld d,0e0h
	push de
	call bank_04_05.enemy_shot_sprite
	ld e,(ix+enemy_shot.owner_lo)
	ld d,(ix+enemy_shot.owner_hi)
	inc de
	inc de
	inc de
	ld a,(de)
	add a,c
	ld c,a
	add a,008h
	cp 0b8h
	jr c,notice_draw_x
	ld c,0e0h
notice_draw_x:
	ld (hl),c
	inc de
	inc de
	ld a,(de)
	add a,b
	ld b,a
	cp 0b8h
	jr c,notice_draw_end
	ld (hl),0e0h
notice_draw_end:
	inc hl
	ld (hl),b
	inc hl
	pop af
	ld (hl),a
	ret
; AA18h. The slot and its sprites are free again.
enemy_shot_clear:
	ld c,(ix+actor.kind)
	ld (ix+actor.kind),000h
	call enemy_shot_hide
	ld hl,actor_flags
	ld a,b
	call add_hl_a
	ld (hl),000h
	ld a,c
	cp 003h
	ret nz
	inc hl
	ld (hl),000h
	ret
; AA33h. Off the screen, Y E0h.
enemy_shot_hide:
	call bank_04_05.enemy_shot_sprite
	ld b,(ix+enemy_shot.slot)
	ld d,0e0h
	ld (ix+actor.pos_y),d
	ld (hl),d
	ld a,c
	cp 003h
	ret nz
	inc hl
	inc hl
	inc hl
	inc hl
	ld (hl),d
	ret
; AA49h. Carry when F2 to F5 may open a menu. Not while the card of a beaten Ultrabox (7
; or green) or Running Man (3 or red) is still to be picked up, unless Metal Gear is
; beaten. Nor in the moving elevator car 5, with a pickup box on, gliding, in a
; cutscene, while the camera looks ahead, paused, or in the player states listed.
menu_allowed:
	ld a,(boss_progress+1)
	inc a
	jr z,can_go_b
	ld a,(boss_progress+10)
	inc a
	jr nz,menu_allowed_skip
	ld a,(rec_green)
	or a
	jr nz,menu_allowed_skip
	ld a,(rec_card7)
	or a
	jr z,can_go_clear
menu_allowed_skip:
	ld a,(boss_progress+3)
	inc a
	jr nz,can_go_b
	ld a,(rec_red)
	or a
	jr nz,can_go_b
	ld a,(rec_card3)
	or a
	jr z,can_go_clear
can_go_b:
	ld a,(elev_step)
	cp 013h
	jr z,can_go_clear
	ld a,(elev_slot)
	cp 005h
	jr nz,menu_allowed_skip2
	ld a,(elev_running)
	or a
	jr nz,can_go_clear
menu_allowed_skip2:
	ld a,(pickup_box_on)
	or a
	ret nz
	ld a,(glider_on)
	or a
	ret nz
	ld a,(cutscene_on)
	or a
	ret nz
	ld a,(pan_looking)
	or a
	ret nz
	ld a,(paused)
	or a
	ret nz
	ld a,(player_state)
	cp 010h
	jr z,can_go_clear
	cp 011h
	jr z,can_go_clear
	cp 018h
	jr z,can_go_carry
	cp act_enter
	jr z,can_go_carry
	cp 013h
	jr nc,can_go_clear
	ld a,(on_swamp)
	or a
	jr z,can_go_carry
	ld a,(expose_side)
	cp 002h
	ccf
	ret
can_go_carry:
	scf
	ret
can_go_clear:
	and a
	ret
; AAC8h. in_car clear and story_ultrabox_beaten set draws the 2 by 2 grid when scr_z matches.
grid_02:
	ld a,(in_car)
	or a
	ret nz
	ld a,(story_flags+(story_ultrabox_beaten>>3))
	bit 7-(story_ultrabox_beaten&7),a
	ret z
	ld a,(elev_slot)
	cp 005h
	ret z
	call scr_z
	ret nz
	ld de,02888h
	ld bc,00202h
	ld hl,scr_z_tiles_a
	jp grid_hmmm2_page_40
; AAE9h. Pager 0Bh, 0Dh, or 6 checks the screen. Pager 6 and screen 23h also copies a 2 by 2 grid.
scr_z:
	ld a,(pager_index)
	cp 00bh
	jr z,scr_z_skip2
	cp 00dh
	jr z,scr_z_skip
	cp 006h
	ret nz
	ld a,(screen_id)
	cp 023h
	ret nz
	ld de,02888h
	ld bc,00202h
	ld hl,scr_z_tiles_b
	call grid_copy
	xor a
	sub 0a0h
	ret
scr_z_skip:
	ld a,(screen_id)
	cp 003h
	ret
scr_z_skip2:
	ld a,(screen_id)
	cp 007h
	ret
scr_z_tiles_a:
	defb 0f5h,0f6h,0f7h,0f8h
scr_z_tiles_b:
	defb 0d5h,0d6h,0d7h,0d8h
; AB21h. Behind the Tower, screen 1. Once Natasha is dead the gate in the fence is gone:
; ground is drawn over it, and the four by four tiles can be walked.
tower_gate_gone:
	ld a,(story_flags+(story_natasha_dead>>3))
	rra
	ret nc
	ld a,(near_id)
	or a
	ret nz
	ld a,(gfx_id)
	or a
	ret nz
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(screen_id)
	dec a
	ret nz
	call tower_gate_erase
	ld hl,cell_map+16*018h+8
	ld b,004h
	ld a,001h
	ld de,00015h
tower_gate_gone_row:
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	add hl,de
	djnz tower_gate_gone_row
	ret
; AB53h. Draws ground over the gate, and two 8 by 8 tiles of the shadow beside it.
tower_gate_erase:
	ld hl,tower_gate_ground
	ld de,04080h
	ld bc,00504h
	call grid_hmmm2_page_40
	ld hl,040a0h
	ld de,060a0h
	call page_cmd
	ld hl,050a0h
	ld de,040a0h
; AB6Eh. HMMM of 8 by 8. vram_page supplies the page bits.
page_cmd:
	ld bc,00808h
	ld a,(vram_page)
	rlca
	rlca
	and 00ch
	or 002h
	jp hmmm
tower_gate_ground:
	defb 003h,003h,001h,002h,003h,002h,003h,003h
	defb 002h,001h,002h,002h,003h,002h,003h,001h
	defb 000h,003h,002h,001h
; AB91h. Copies the block at 80C0h, then YMMM from C060h and from 00C0h.
y_two:
	call blk_c0
	ld hl,0c060h
	ld d,074h
	ld e,l
	call y_page
	ld hl,000c0h
	ld d,010h
	ld e,l
; ABA3h. YMMM. vram_page clear uses page 4, and any other value uses page 1.
y_page:
	ld a,(vram_page)
	and a
	ld a,001h
	jr nz,y_page_skip
	ld a,004h
y_page_skip:
	jp ymmm
; ABB0h. HMMM of 58h by 10h from 80C0h onto the other page.
blk_c0:
	ld hl,080c0h
	ld d,h
	ld e,l
	ld bc,05810h
	jp hmmm_to_other
; ABBBh. The tower stairs, on a screen of at least 2, draw a 2 by 2
; block from scr_10_grid. stair_step selects the flight.
scr_10:
	ld a,(pager_index)
	cp zone_tower_stairs
	ret nz
	ld a,(screen_id)
	cp 002h
	ret c
	ld b,004h
	ld de,04840h
	jr z,scr_10_skip
	ld b,000h
	ld d,068h
scr_10_skip:
	ld hl,00100h
	ld (idx0),hl
	ld a,(stair_step)
	add a,a
	add a,a
	add a,b
	ld hl,scr_10_grid
	call add_hl_a
	ld bc,00202h
scr_10_loop:
	push bc
	push de
scr_10_loop2:
	ld a,(hl)
	call hmmm8b_page2
	inc hl
	ld a,d
	add a,008h
	ld d,a
	dec c
	jr nz,scr_10_loop2
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz scr_10_loop
	ret
scr_10_grid:
	defb 0a1h,0a1h,0a4h,0a4h,0a1h,0a2h,0a4h,0a5h
	defb 0a1h,0a2h,0a4h,0a6h,0a1h,0a9h,0a4h,0a8h
	defb 0a1h,0aah,0a4h,0a6h,0a1h,0aah,0a4h,0a7h
	defb 0a1h,0a2h,0a4h,0a4h,0a1h,0a0h,0a4h,0a7h
	defb 0a1h,0a0h,0a4h,0a8h,0a2h,0a0h,0a5h,0a3h
; AC26h. Eight bubbles for a swamp screen of the Zanzibar rear (02h, 03h, 04h, 08h).
; None anywhere else.
bubbles_init:
	ld hl,bubbles
	ld bc,0003fh
	call fill_byte
	ld a,(pager_index)
	cp 007h
	ret nz
	ld hl,bubbles_screen_02
	ld a,(screen_id)
	cp 002h
	jr z,bubbles_init_go
	ld hl,bubbles_screen_03
	cp 003h
	jr z,bubbles_init_go
	ld hl,bubbles_screen_04
	cp 004h
	jr z,bubbles_init_go
	ld hl,bubbles_screen_08
	cp 008h
	ret nz
bubbles_init_go:
	ld ix,bubbles
	ld b,008h
	ld de,0008h
bubbles_init_loop:
	call bubble_init
	add ix,de
	djnz bubbles_init_loop
	ret
; AC64h. One bubble from three bytes at HL: period, Y, X. It starts with the bare swamp.
bubble_init:
	xor a
	ld (ix+bubble.frame),a
	ld (ix+bubble.rest),a
	inc a
	ld (ix+bubble.on),a
	ld a,(hl)
	inc hl
	ld (ix+bubble.period),a
	ld (ix+bubble.wait),a
	ld a,(hl)
	inc hl
	ld (ix+bubble.pos_y),a
	ld a,(hl)
	ld (ix+bubble.pos_x),a
	inc hl
	ret
bubbles_screen_02:
	defb 006h,05ah,084h,002h,0a8h,08ch,001h,09ch
	defb 042h,009h,048h,030h,010h,030h,0b2h,004h
	defb 064h,018h,008h,09ch,020h,00ch,070h,094h
bubbles_screen_03:
	defb 006h,09ah,064h,002h,020h,088h,001h,068h
	defb 094h,009h,042h,062h,010h,0a4h,02ch,004h
	defb 096h,006h,008h,062h,02ah,00ch,04ch,06eh
bubbles_screen_04:
	defb 006h,028h,052h,002h,030h,060h,001h,048h
	defb 090h,009h,030h,076h,010h,088h,030h,004h
	defb 06ch,00ch,008h,0a0h,020h,00ch,018h,02ch
bubbles_screen_08:
	defb 004h,038h,06ch,002h,048h,094h,006h,09ah
	defb 086h,007h,098h,038h,003h,028h,050h,010h
	defb 028h,0b4h,008h,058h,032h,00ch,08ah,0b2h
; ACE2h. Once a frame on the Zanzibar rear: steps the eight bubbles.
bubbles_tick:
	ld a,(pager_index)
	cp 007h
	ret nz
	ld ix,bubbles
	ld b,008h
bubbles_tick_loop:
	ld a,(ix+bubble.on)
	or a
	jr z,bubbles_tick_next
	push bc
	call bubble_step
	pop bc
bubbles_tick_next:
	ld de,0008h
	add ix,de
	djnz bubbles_tick_loop
	ret
; AD01h. After period frames a bubble grows and bursts, frames 1 to 4 for 2 frames each,
; then the swamp is bare again. Each change draws one 8 by 8 tile.
bubble_step:
	ld a,(ix+bubble.rest)
	dec a
	jr z,bubble_step_skip4
	dec (ix+bubble.wait)
	ret nz
	inc (ix+bubble.frame)
	ld a,(ix+bubble.frame)
	cp 005h
	jr c,bubble_step_skip
	ld (ix+bubble.frame),000h
	inc (ix+bubble.rest)
	ld a,(ix+bubble.period)
	ld (ix+bubble.wait),a
	jr bubble_step_skip2
bubble_step_skip:
	ld (ix+bubble.wait),002h
bubble_step_skip2:
	ld a,(ix+bubble.frame)
	ld e,(ix+bubble.pos_y)
	ld d,(ix+bubble.pos_x)
	ld hl,00800h
	rlca
	rlca
	rlca
	or a
	jr z,bubble_step_skip3
	add a,0d0h
	ld h,a
	ld l,018h
bubble_step_skip3:
	ld a,(vram_page)
	rlca
	rlca
	and 00ch
	or 002h
	ld bc,00808h
	jp hmmm
bubble_step_skip4:
	dec (ix+bubble.wait)
	ret nz
	ld (ix+bubble.wait),002h
	dec (ix+bubble.rest)
	ret
; AD5Ah. DISKVE points here while the game uses the disk, so a disk error runs
; disk_err_handler in place of the "Abort, Retry" prompt.
disk_err_ptr:
	defw disk_err_handler
; AD5Ch. Switches in the cartridge slot, calls bank_0c.disk_leave, restores the slot, and draws the list C selects.
disk_err_handler:
	push bc
	ld a,(cart_slot_id)
	ld h,040h
	call ENASLT
	call bank_0c.disk_leave
	ld a,001h
	ld (disk_error),a
	ld a,(cart_slot_id)
	ld h,040h
	call ENASLT
	pop bc
	ld a,c
	and 00eh
	rrca
	cp 002h
	jr c,msg_c4
	cp 006h
	jr c,msg_c0
	jr msg_c3
msg_c4:
	ld c,004h
	rrca
	jr nc,msg_have_c
msg_c3:
	ld c,003h
	jr msg_have_c
msg_c0:
	ld c,000h
msg_have_c:
	jp msg_draw
; AD92h. Nothing calls this entry, so DATATYPEERROR is never shown.
disk_err_type:
	ld c,006h
; AD94h. The disk code in bank 0C jumps here with C = message when a BDOS call fails.
; Swaps the disk work area back, draws the message, and returns through the saved stack.
disk_fail:
	push bc
	call bank_0c.disk_leave
	pop bc
msg_draw:
	ld a,c
	ld hl,msg_tab
	call lookup_word
	call list_lmmm
	ld hl,msg_head
	call list_lmmm
	call bank_0c.motor_off_ticks
	ld a,(disk_keyi)
	ld (H_KEYI),a
	ld a,002h
	ld (menu_result),a
	ld sp,(disk_sp)
	ret
; ADBCh. The same kind of vector for break_handler. No code stores it, so the handler never runs.
break_ptr:
	defw break_handler
; ADBEh. Swaps the page back, waits for the motor, restores the slot, SP and H_KEYI, and returns.
break_handler:
	call bank_0c.disk_leave
	ld a,(cart_slot_id)
	ld h,040h
	call ENASLT
	call bank_0c.motor_off_ticks
	ld a,(disk_keyi)
	ld (H_KEYI),a
	ld sp,(disk_sp)
	ret
; ADD7h. Seven list pointers indexed by C; the lists are position and tile bytes for list_lmmm.
msg_tab:
	defw msg_adf2,msg_ae02,msg_ae13,msg_ae1f,msg_ae30,msg_ae40,msg_ae52
msg_head:
	defb 040h,08ch,00eh,013h,01dh,015h,000h,00fh,01ch,01ch,019h,01ch,0ffh
msg_adf2:
	defb 038h,09ch,00eh,013h,01dh,015h,000h,013h,019h,000h,00fh,01ch,01ch,019h,01ch,0ffh
msg_ae02:
	defb 038h,09ch,010h,013h,016h,00fh,000h,018h,019h,01eh,000h,010h,019h,01fh,018h,00eh,0ffh
msg_ae13:
	defb 048h,09ch,00eh,013h,01dh,015h,000h,010h,01fh,016h,016h,0ffh
msg_ae1f:
	defb 030h,09ch,00eh,013h,01dh,015h,000h,018h,019h,01eh,000h,01ch,00fh,00bh,00eh,023h,0ffh
msg_ae30:
	defb 038h,09ch,021h,01ch,013h,01eh,00fh,000h,01ah,01ch,019h,01eh,00fh,00dh,01eh,0ffh
msg_ae40:
	defb 038h,09ch,01eh,019h,019h,000h,017h,00bh,018h,018h,023h,000h,010h,013h,016h,00fh,01dh,0ffh
msg_ae52:
	defb 038h,09ch,00eh,00bh,01eh,00bh,01eh,023h,01ah,00fh,00fh,01ch,01ch,019h,01ch,0ffh
; AE62h. input_edge bit 4 or 5 returns carry. Bit 0 steps continue_row up and bit 1 steps it down, then mark_38 draws it.
edge_29:
	ld hl,continue_row
	ld a,(input_edge)
	ld b,a
	and 030h
	scf
	ret nz
	ld a,b
	rra
	jr c,edge_29_down
	rra
	ret nc
	ld a,(hl)
	inc a
	cp 003h
	jr c,edge_29_store
	xor a
edge_29_store:
	ld (hl),a
	jr edge_29_draw
edge_29_down:
	ld a,(hl)
	dec a
	cp 0ffh
	jr nz,edge_29_put
	ld a,002h
edge_29_put:
	ld (hl),a
edge_29_draw:
	call sfx_cursor
; AE89h. Redraw the marker on the current row.
edge_29_redraw:
	xor a
	call mark_38
	ld a,001h
; AE8Fh. Draws the block at (38h, 60h) and the 8 by 8 on the continue_row row.
mark_38:
	ld hl,03860h
	ld bc,00828h
	push af
	ld d,a
	xor a
	call hmmv
	pop af
	push af
	ld a,(continue_row)
	add a,a
	add a,a
	add a,a
	add a,a
	add a,060h
	ld e,a
	ld d,038h
	ld hl,05038h
	ld bc,00808h
	pop af
	rrca
	rrca
	rrca
	rrca
	or 0c8h
	call lmmm
	or a
	ret
; AEBBh. Clears 20h bytes at truck_doors and copies the screen record from the pager list.
truck_doors_load:
	ld hl,truck_doors
	ld bc,0001fh
	call fill_byte
	ld hl,list_tab_bb13
	ld a,(pager_index)
	call lookup_word
	ld a,(screen_id)
	ld c,a
truck_doors_loop:
	ld a,(hl)
	ld b,a
	inc b
	ret z
	cp c
	inc hl
	push hl
	push bc
	call z,truck_door_add
	pop bc
	pop hl
	inc hl
	inc hl
	inc hl
	jr truck_doors_loop
; AEE3h. Copies three bytes into the first empty slot at truck_doors.
truck_door_add:
	ld c,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld e,(hl)
	ld hl,truck_doors
	ld b,008h
truck_door_loop:
	ld a,(hl)
	and a
	jr z,truck_door_put
	ld a,004h
	call add_hl_a
	djnz truck_door_loop
	ret
truck_door_put:
	ld (hl),c
	inc l
	ld (hl),d
	inc l
	ld (hl),e
	ret
; AEFFh. A selects one of the flag handlers.
flag_go:
	call dispatch_a
	defw mark_told_crawl, mark_met_holly, mark_petro_called, mark_mines_call, mark_holly_heard, mark_marv_called, mark_told_marv_czech, mark_told_hamster
	defw mark_told_cheese, mark_burning_call, mark_brooch_call, mark_card9_call, mark_wind_call, mark_terrace_call, mark_roof_call, mark_box_call
	defw mark_sand_call, mark_tap_call, mark_duct_call, mark_petro_thanks, mark_natasha_clue, mark_told_names, mark_told_chocolate, mark_told_wis_ohio
	defw mark_fox_call, mark_told_heli, mark_told_hind, radar_pointer_show, bgm_briefing, mark_told_pigeon, mark_carrie, flag_ret
	defw radar_pointer_hide, mark_night_sight_call, item_none, sfx_ultrabox_coming
; AF4Ah. Sets story_told_crawl and clears story_crawl_call_due.
mark_told_crawl:
	ld hl,story_flags
	set 7-(story_told_crawl&7),(hl)
	ld hl,story_flags+(story_crawl_call_due>>3)
	res 7-(story_crawl_call_due&7),(hl)
item_none:
	ret
; AF55h. Sets story_met_holly_radio and clears story_holly_call_due.
mark_met_holly:
	ld hl,story_flags
	set 7-(story_met_holly_radio&7),(hl)
	ld hl,story_flags+(story_holly_call_due>>3)
	res 7-(story_holly_call_due&7),(hl)
	ret
; AF60h. Sets story_petro_called, clears tap_code_on, sets call_song_on, and jumps through snd_stop_sfx.
mark_petro_called:
	ld hl,story_flags+(story_petro_called>>3)
	set 7-(story_petro_called&7),(hl)
	ld hl,tap_code_on
	ld (hl),000h
	ld hl,call_song_on
	ld (hl),001h
	call snd_stop_sfx
	jp bgm_confession
; AF75h. Clears story_mines_call_due and sets story_told_mines.
mark_mines_call:
	ld hl,story_flags+(story_mines_call_due>>3)
	res 7-(story_mines_call_due&7),(hl)
	ld hl,story_flags+(story_told_mines>>3)
	set 7-(story_told_mines&7),(hl)
	ret
; AF80h. Clears story_holly_free, sets story_holly_heard, and jumps to bgm_bad_call.
mark_holly_heard:
	ld hl,story_flags+(story_holly_free>>3)
	res 7-(story_holly_free&7),(hl)
	ld hl,story_flags+(story_holly_heard>>3)
	set 7-(story_holly_heard&7),(hl)
	ld hl,call_song_on
	ld (hl),001h
	jp bgm_bad_call
; AF92h. Sets story_marv_called and clears story_marv_uncalled.
mark_marv_called:
	ld hl,story_flags+(story_marv_called>>3)
	set 7-(story_marv_called&7),(hl)
	ld hl,story_flags+(story_marv_uncalled>>3)
	res 7-(story_marv_uncalled&7),(hl)
	ret
; AF9Dh. Sets story_told_marv_czech, stores 4 at area_music, and clears theme_outdoors_on.
mark_told_marv_czech:
	ld hl,story_flags+(story_told_marv_czech>>3)
	set 7-(story_told_marv_czech&7),(hl)
	ld a,004h
	ld (area_music),a
	xor a
	ld (theme_outdoors_on),a
	ret
; AFACh. Sets story_told_hamster and clears story_hamster_untold.
mark_told_hamster:
	ld hl,story_flags+(story_told_hamster>>3)
	set 7-(story_told_hamster&7),(hl)
	ld hl,story_flags+(story_hamster_untold>>3)
	res 7-(story_hamster_untold&7),(hl)
	ret
; AFB7h. Sets story_told_cheese.
mark_told_cheese:
	ld hl,story_flags+(story_told_cheese>>3)
	set 7-(story_told_cheese&7),(hl)
	ret
; AFBDh. Clears story_burning_call_due.
mark_burning_call:
	ld hl,story_flags+(story_burning_call_due>>3)
	res 7-(story_burning_call_due&7),(hl)
	ret
; AFC3h. Clears story_brooch_call_due.
mark_brooch_call:
	ld hl,story_flags+(story_brooch_call_due>>3)
	res 7-(story_brooch_call_due&7),(hl)
	ret
; AFC9h. Clears story_card9_call_due.
mark_card9_call:
	ld hl,story_flags+(story_card9_call_due>>3)
	res 7-(story_card9_call_due&7),(hl)
	ret
; AFCFh.. Clears story_night_sight_call_due.
mark_night_sight_call:
	ld hl,story_flags+(story_night_sight_call_due>>3)
	res 7-(story_night_sight_call_due&7),(hl)
	ret
; AFD5h.. Clears story_wind_call_due and story_wind_untold.
mark_wind_call:
	ld hl,story_flags+(story_wind_call_due>>3)
	res 7-(story_wind_call_due&7),(hl)
	ld hl,story_flags+(story_wind_untold>>3)
	res 7-(story_wind_untold&7),(hl)
	ret
; AFE0h.. Clears story_terrace_call_due.
mark_terrace_call:
	ld hl,story_flags+(story_terrace_call_due>>3)
	res 7-(story_terrace_call_due&7),(hl)
	ret
; AFE6h.. Clears story_roof_call_due.
mark_roof_call:
	ld hl,story_flags+(story_roof_call_due>>3)
	res 7-(story_roof_call_due&7),(hl)
	ret
; AFECh.. Clears story_box_call_due, sets story_freq_campbell_66, and stores 66h at codec_slots.
mark_box_call:
	ld hl,story_flags+(story_box_call_due>>3)
	res 7-(story_box_call_due&7),(hl)
	ld hl,story_flags+(story_freq_campbell_66>>3)
	set 7-(story_freq_campbell_66&7),(hl)
	ld hl,codec_slots
	ld (hl),066h
	ret
; AFFCh.. Clears story_sand_call_due.
mark_sand_call:
	ld hl,story_flags+(story_sand_call_due>>3)
	res 7-(story_sand_call_due&7),(hl)
	ret
; B002h.. Clears story_tap_call_due.
mark_tap_call:
	ld hl,story_flags+(story_tap_call_due>>3)
	res 7-(story_tap_call_due&7),(hl)
	ret
; B008h.. Clears story_duct_call_due.
mark_duct_call:
	ld hl,story_flags+(story_duct_call_due>>3)
	res 7-(story_duct_call_due&7),(hl)
	ret
; B00Eh.. Clears story_petro_unthanked.
mark_petro_thanks:
	ld hl,story_flags+(story_petro_unthanked>>3)
	res 7-(story_petro_unthanked&7),(hl)
	ret
; B014h.. Clears story_natasha_clue_due.
mark_natasha_clue:
	ld hl,story_flags+(story_natasha_clue_due>>3)
	res 7-(story_natasha_clue_due&7),(hl)
	ret
; B01Ah.. Clears story_names_untold.
mark_told_names:
	ld hl,story_flags+(story_names_untold>>3)
	res 7-(story_names_untold&7),(hl)
	ret
; B020h.. Sets story_told_chocolate and clears story_chocolate_untold.
mark_told_chocolate:
	ld hl,story_flags+(story_told_chocolate>>3)
	set 7-(story_told_chocolate&7),(hl)
	res 7-(story_chocolate_untold&7),(hl)
	ret
; B028h.. Clears story_wis_ohio_untold and sets story_told_wis_ohio.
mark_told_wis_ohio:
	ld hl,story_flags+(story_wis_ohio_untold>>3)
	res 7-(story_wis_ohio_untold&7),(hl)
	inc hl
	set 7-(story_told_wis_ohio&7),(hl)
	ret
; B031h.. Clears story_fox_call_due.
mark_fox_call:
	ld hl,story_flags+(story_fox_call_due>>3)
	res 7-(story_fox_call_due&7),(hl)
	ret
; B037h.. Clears story_heli_untold.
mark_told_heli:
	ld hl,story_flags+(story_heli_untold>>3)
	res 7-(story_heli_untold&7),(hl)
	ret
; B03Dh.. Sets story_told_hind.
mark_told_hind:
	ld hl,story_flags+(story_told_hind>>3)
	set 7-(story_told_hind&7),(hl)
	ret
; B043h.. Sets radar_pointer_on and clears frame_done.
radar_pointer_show:
	ld hl,radar_pointer_on
	ld (hl),001h
	ld hl,frame_done
	ld (hl),000h
	ret
; B04Eh.. Sets story_told_pigeon.
mark_told_pigeon:
	ld hl,story_flags+(story_told_pigeon>>3)
	set 7-(story_told_pigeon&7),(hl)
	ret
; B054h. Sets story_freq_norden_99 and stores 99h at codec_slots+1.
mark_carrie:
	ld hl,story_flags+(story_freq_norden_99>>3)
	set 7-(story_freq_norden_99&7),(hl)
	ld hl,codec_slots+1
	ld (hl),099h
	ret
; B05Fh. Returns.
flag_ret:
	ret
; B060h. Clears radar_pointer_on.
radar_pointer_hide:
	ld hl,radar_pointer_on
	ld (hl),000h
	ret
; B066h. Screen 5. Clears the four pages, writes the eight VDP registers, and turns sprites off.
mode_5:
	call sound_reset_ram
	call snd_silence
	ld a,005h
	call CHGMOD
	ld d,000h
	call clear_page
	ld d,001h
	call clear_page
	ld d,002h
	call clear_page
	ld d,003h
	call clear_page
	call vdp_wait
	ld b,008h
	ld hl,vdp_regs
vdp_8:
	push bc
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	push hl
	call WRTVDP
	pop hl
	pop bc
	djnz vdp_8
	jp sprites_off
; B09Dh. Eight VDP pairs. The first byte is the data and the second is the register.
vdp_regs:
	defb 000h,006h,001h,062h,005h,0efh,006h,01fh
	defb 008h,008h,009h,080h,00bh,001h,013h,0b4h
; B0ADh. Samples the joystick into input and the function keys into func.
poll_in:
	call password_keys
	call joy_or
	call edge_st
	call fn_bits
	ld hl,func
	jr rise
; B0BEh. Stores A at input and the rising bits at input_edge.
edge_st:
	ld hl,input
; B0C1h. (HL) becomes A. The byte before HL receives the bits that rose.
rise:
	ld c,(hl)
	ld (hl),a
	xor c
	and (hl)
	dec hl
	ld (hl),a
	ret
; B0C8h. Reads the joystick and ORs in SNSMAT rows 4 and 8. Held bits are 1.
; Row 8 bit 0 (space) is trigger A, the shoot button. Row 4 bits 2 and 3
; (M and N) are trigger B, the punch button. Joystick A and B are those
; same two bits.
joy_or:
	ld e,08fh
	ld a,00fh
	call WRTPSG
	ld a,00eh
	di
	call RDPSG
	ei
	cpl
	and 03fh
	push af
	ld a,004h
	call SNSMAT
	cpl
	rlca
	rlca
	ld b,a
	rlca
	and 020h
	ld e,a
	ld a,b
	and 020h
	or e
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
	pop bc
	or b
	ret
; B109h. SNSMAT rows 6 and 7. Returns the func mask in A.
fn_bits:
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
; B129h. Reads keyboard rows 0 to 5, for the password. Only in mode 5 step 8, the save
; menu of a running game. The continue menu opens the same menu in mode 6 step 3, so
; there LOAD, PASSWORD takes spaces and nothing else.
password_keys:
	ld hl,(game_mode)
	ld de,00805h
	call DCOMPR
	ret nz
	ld hl,kana_held
	ld de,kana_edge
	ld b,006h
password_keys_row:
	ld a,b
	sub 006h
	neg
	call SNSMAT
	cpl
	ld c,(hl)
	ld (hl),a
	xor c
	and (hl)
	ld (de),a
	inc hl
	inc de
	djnz password_keys_row
	ret
; B14Eh. Dispatches on (ix+0) minus 1. Eleven handlers.
boss_story:
	ld a,(ix+actor.kind)
	dec a
	call dispatch_a
	defw mark_heli_end, mark_metal_gear_end, mark_black_color_end, mark_running_man_end, mark_night_sight_end, mark_red_blaster_end, mark_predator_end
	defw mark_pettrovich_end, mark_grey_fox_end, mark_big_boss_end, mark_ultrabox_end
; B16Bh. Sets pin_flags+1 bit 6, clears story_heli_alive, sets story_heli_beaten, and stores 3 at area_music.
mark_heli_end:
	ld hl,pin_flags+1
	set 6,(hl)
	ld hl,story_flags+(story_heli_alive>>3)
	res 7-(story_heli_alive&7),(hl)
	ld hl,story_flags+(story_heli_beaten>>3)
	set 7-(story_heli_beaten&7),(hl)
	ld a,003h
	ld (area_music),a
	ret
; B180h. Sets story_metal_gear_beaten.
mark_metal_gear_end:
	ld hl,story_flags+(story_metal_gear_beaten>>3)
	set 7-(story_metal_gear_beaten&7),(hl)
	ret
; B186h. Clears story_black_color_alive and stores 1 at area_music.
mark_black_color_end:
	ld hl,story_flags+(story_black_color_alive>>3)
	res 7-(story_black_color_alive&7),(hl)
	ld a,001h
	ld (area_music),a
	ret
; B191h. Clears story_running_man_alive and stores 2 at area_music.
mark_running_man_end:
	ld hl,story_flags+(story_running_man_alive>>3)
	res 7-(story_running_man_alive&7),(hl)
	ld a,002h
	ld (area_music),a
	ret
; B19Ch. Clears story_night_sight_alive.
mark_night_sight_end:
	ld hl,story_flags+(story_night_sight_alive>>3)
	res 7-(story_night_sight_alive&7),(hl)
	ret
; B1A2h. Clears story_red_blaster_alive.
mark_red_blaster_end:
	ld hl,story_flags+(story_red_blaster_alive>>3)
	res 7-(story_red_blaster_alive&7),(hl)
	ret
; B1A8h. Clears story_predator_alive.
mark_predator_end:
	ld hl,story_flags+(story_predator_alive>>3)
	res 7-(story_predator_alive&7),(hl)
	ret
; B1AEh. Sets story_petro_beaten and stores 9 at area_music.
mark_pettrovich_end:
	ld hl,story_flags+(story_petro_beaten>>3)
	set 7-(story_petro_beaten&7),(hl)
	ld a,009h
	ld (area_music),a
	ret
; B1B9h. Clears story_grey_fox_alive.
mark_grey_fox_end:
	ld hl,story_flags+(story_grey_fox_alive>>3)
	res 7-(story_grey_fox_alive&7),(hl)
	ret
; B1BFh. Sets story_big_boss_beaten and clears story_big_boss_alive.
mark_big_boss_end:
	ld hl,story_flags+(story_big_boss_beaten>>3)
	set 7-(story_big_boss_beaten&7),(hl)
	ld hl,story_flags+(story_big_boss_alive>>3)
	res 7-(story_big_boss_alive&7),(hl)
	ret
; B1CAh. Clears story_ultrabox_alive, sets story_ultrabox_beaten, and stores 6 at area_music.
mark_ultrabox_end:
	ld hl,story_flags+(story_ultrabox_alive>>3)
	res 7-(story_ultrabox_alive&7),(hl)
	ld hl,story_flags+(story_ultrabox_beaten>>3)
	set 7-(story_ultrabox_beaten&7),(hl)
	ld a,006h
	ld (area_music),a
	ret
; B1DAh. Pager 7, with boss_progress+3 not FFh, gfx_id not 29h, and bosses+060h empty, stores 4 there when story_petro_called is set.
running_man_place:
	ld a,(pager_index)
	cp 007h
	ret nz
	ld a,(boss_progress+3)
	inc a
	ret z
	ld a,(gfx_id)
	cp 029h
	ret z
	ld hl,bosses+060h
	ld a,(hl)
	and a
	ret nz
	ld a,(story_flags+(story_petro_called>>3))
	and 080h>>(story_petro_called&7)
	ret z
	ld a,boss_running_man
	ld (bosses+060h),a
	ret
; B1FDh. Copies C0h by C0h from page 0 onto page 1. While the first door is not open,
; its six 8 by 8 tiles go on top.
copy_c0:
	ld h,000h
	ld l,h
	ld d,h
	ld e,h
	ld bc,00c0h
	ld a,004h
	call hmmm
	ld hl,0c0c0h
	ld bc,04014h
	ld d,001h
	xor a
	call hmmv
	ld a,(doors+door.state)
	cp 002h
	ret nc
	ld hl,0e838h
	ld de,048b8h
	ld b,006h
tile_n:
	push bc
	ld bc,00808h
	ld a,006h
	push hl
	push de
	call hmmm
	pop de
	pop hl
	ld a,d
	add a,008h
	ld d,a
	pop bc
	djnz tile_n
	ret
; B239h. Calls clear_scroll, then one row of 20h at C B3h from (0, 0) and one at C C8h from (B8h, 0).
rows_2:
	call clear_scroll
	ld c,0b3h
	ld de,0000h
	call row_32
	ld c,0c8h
	ld de,0b800h
; B249h. Calls blit8_other 20h times. A is C, and E gains 8 each pass.
row_32:
	ld b,020h
step_e:
	ld a,c
	call blit8_other
	ld a,e
	add a,008h
	ld e,a
	djnz step_e
	ret
; B256h. walk_de, then L is kept inside 8..B7h.
bound_l:
	call walk_de
	ld a,l
	cp 008h
	jr c,lo_8
	cp 0b7h
	ret c
	ld l,0b7h
	ret
lo_8:
	ld l,008h
	ret
; B267h. A selects one of four words in DE. H gains D while a map bit is clear, H stays in 20h..B7h, and C from noise_y is on the matching side of H. L then gains E on the same tests against B, inside 8..B6h.
walk_de:
	ld hl,step_4
	call lookup_word
	ex de,hl
	ld bc,(noise_y)
step_h:
	ld a,d
	and a
	jr z,step_l
	call map_c
	push bc
	bit 7,d
	ld b,002h
	jr z,bit_h
	ld b,001h
bit_h:
	and b
	pop bc
	ret nz
	ld a,h
	sub 020h
	cp 098h
	ret nc
	ld a,e
	rla
	ld a,c
	jr c,hi_nc
	cp h
	ret c
	jr add_h
hi_nc:
	cp h
	ret nc
add_h:
	ld a,h
	add a,d
	ld h,a
	jr step_h
step_l:
	call map_c
	push bc
	bit 7,e
	ld b,008h
	jr z,bit_l
	ld b,004h
bit_l:
	and b
	pop bc
	ret nz
	ld a,l
	sub 008h
	cp 0afh
	ret nc
	ld a,e
	rla
	ld a,b
	jr c,lo_nc
	cp l
	ret c
	jr add_l
lo_nc:
	cp l
	ret nc
add_l:
	ld a,l
	add a,e
	ld l,a
	jr step_h
; B2C0h. Swaps H with L, calls bank_04_05.probe_4_hl, and returns C in A.
map_c:
	push hl
	push de
	push bc
	ld a,h
	ld h,l
	ld l,a
	call bank_04_05.probe_4_hl
	ld a,c
	pop bc
	pop de
	pop hl
	ret
; B2CEh. Four step words. The low byte steps L and the high byte steps H.
step_4:
	defw 0fe00h, 00200h, 000feh, 00002h
; B2D6h. The helicopter is beaten. Six pieces take the place of the enemy shots.
heli_debris_start:
	ld hl,enemy_shots
	ld bc,005fh
	call fill_byte
	ld a,001h
	ld (boss_debris_on),a
	ld de,enemy_shots
	ld hl,heli_debris_pieces
	ld b,006h
heli_debris_start_loop:
	push de
	push bc
	ld a,001h
	ld (de),a
	inc de
	inc de
	ldi
	ldi
	ldi
	pop bc
	pop de
	ld a,010h
	call add_de_a
	djnz heli_debris_start_loop
	ld hl,sprite_color+0a0h
	ld de,heli_debris_colors
	jp unpack
; B30Bh. For each piece X, its speed and its frames. All start at Y 0.
heli_debris_pieces:
	defb 020h,008h,010h,038h,005h,013h,050h,00eh
	defb 008h,068h,009h,00eh,080h,00ch,005h,098h
	defb 00bh,00ch
; B31Dh. Carry while pieces fall.
heli_debris_run:
	call heli_debris_any
	ret nc
	call heli_debris_step
heli_debris_yes:
	scf
	ret
; B326h. Carry when one is left. Without any, boss_debris_on is cleared.
heli_debris_any:
	ld hl,enemy_shots
	ld b,006h
heli_debris_any_loop:
	ld a,(hl)
	and a
	jr nz,heli_debris_yes
	ld a,010h
	call add_hl_a
	djnz heli_debris_any_loop
	xor a
	ld (boss_debris_on),a
	ret
; B33Bh. Moves and draws the six.
heli_debris_step:
	ld ix,enemy_shots
	ld bc,00600h
heli_debris_step_loop:
	ld a,(ix+debris.on)
	and a
	jr z,heli_debris_step_next
	call heli_debris_fall
	call heli_debris_draw
heli_debris_step_next:
	ld de,0010h
	add ix,de
	inc c
	djnz heli_debris_step_loop
	ret
; B357h. 4 frames before the first piece is gone comes song 54h.
heli_debris_fall:
	push ix
	pop hl
	ld de,enemy_shots
	call DCOMPR
	jr nz,heli_debris_fall_go
	ld a,(ix+debris.left)
	cp 004h
	call z,sfx_heli_crash
heli_debris_fall_go:
	dec (ix+debris.left)
	jr z,heli_debris_gone
	ld a,(ix+debris.pos_y)
	add a,(ix+debris.fall)
	ld (ix+debris.pos_y),a
	ret
heli_debris_gone:
	ld (ix+debris.on),000h
	ret
; B37Eh. Two sprites, one over the other.
heli_debris_draw:
	ld a,c
	add a,a
	add a,a
	add a,a
	ld hl,sprite_attr+028h
	call add_hl_a
	ld d,h
	ld a,l
	add a,004h
	ld e,a
	ld a,(ix+debris.pos_y)
	ld (hl),a
	ld (de),a
	inc hl
	inc de
	ld a,(ix+debris.pos_x)
	ld (hl),a
	ld (de),a
	inc hl
	inc de
	ld a,c
	push hl
	ld hl,heli_debris_pictures
	call add_hl_a
	ld a,(hl)
	pop hl
	ld (hl),a
	add a,004h
	ld (de),a
	ret
; B3AAh. A pattern for each piece.
heli_debris_pictures:
	defb 040h,050h,060h,058h,048h,040h
; B3B0h. Their colors, for unpack.
heli_debris_colors:
	defb 010h,007h,010h,048h,010h,007h,010h,048h
	defb 010h,007h,010h,048h,010h,007h,010h,048h
	defb 010h,007h,010h,048h,010h,007h,010h,048h
	defb 000h
; B3C9h. Continuing in the tap code room, gfx_id 2Ah: elevator 8 stands there with its
; doors open, waiting for Snake.
tap_room_elevator:
	ld a,(gfx_id)
	cp 02ah
	ret nz
	ld a,(cell1)
	cp 008h
	ret nz
	ld de,in_car
	ld hl,tap_room_elev
	ld bc,0018h
	ldir
	ld de,cars+7*008h
	ld hl,tap_room_car
	ld bc,0008h
	ldir
	ret
; B3ECh. The elevator block for that, from in_car on: slot 8, elev_step 0Eh, door_open
; 10h.
tap_room_elev:
	defb 000h,00eh,008h,002h,000h,000h,000h,060h
	defb 029h,010h,000h,001h,001h,001h,000h,048h
	defb 040h,000h,001h,000h,000h,000h,000h,000h
; B404h. Its car: list 8, called to floor 1.
tap_room_car:
	defb 008h,000h,007h,001h,001h,001h,001h,000h
; B40Ch. One word per area_music value. list_go walks the list for the theme to resume.
; A list is a run of pagers, FEh, and the routine that starts their theme, as often as needed. FFh and
; one more routine end it, for every pager not named.
theme_lists:
	defw theme_list_b422, theme_list_b449, theme_list_b45b, theme_list_b46e
	defw theme_list_b489, theme_list_b4a6, theme_list_b4c2, theme_list_b4db
	defw theme_list_b4f8, theme_list_b513, theme_list_b437
; area_music 0.
theme_list_b422:
	defb 000h,0feh
	defw bgm_zanzibar
	defb 001h,0feh
	defw bgm_facility
	defb 002h,005h,0feh
	defw bgm_zanzibar_2f_b1
	defb 003h,004h,0feh
	defw bgm_zanzibar_3f_4f
	defb 0ffh
	defw bgm_zanzibar_b2
; area_music 10.
theme_list_b437:
	defb 000h,001h,0feh
	defw bgm_facility
	defb 002h,005h,0feh
	defw bgm_zanzibar_2f_b1
	defb 003h,004h,0feh
	defw bgm_zanzibar_3f_4f
	defb 0ffh
	defw bgm_zanzibar_b2
; area_music 1.
theme_list_b449:
	defb 000h,001h,003h,004h,0feh
	defw bgm_zanzibar_late
	defb 002h,0feh
	defw bgm_zanzibar_2f_b1
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 0ffh
	defw bgm_zanzibar_3f_4f
; area_music 2.
theme_list_b45b:
	defb 000h,0feh
	defw bgm_zanzibar_late
	defb 001h,002h,003h,004h,005h,0feh
	defw bgm_zanzibar_3f_4f
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 0ffh
	defw bgm_facility
; area_music 3.
theme_list_b46e:
	defb 000h,001h,002h,003h,004h,005h,0feh
	defw bgm_zanzibar_late
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 008h,00ch,0feh
	defw bgm_zanzibar_3f_4f
	defb 007h,009h,00ah,0feh
	defw bgm_facility
	defb 0ffh
	defw bgm_tower
; area_music 4.
theme_list_b489:
	defb 000h,001h,002h,005h,0feh
	defw bgm_zanzibar_late
	defb 003h,004h,0feh
	defw bgm_tower_late
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 007h,009h,0feh
	defw bgm_facility
	defb 008h,00ah,0feh
	defw bgm_waterway
	defb 0ffh
	defw bgm_zanzibar_late
; area_music 5.
theme_list_b4a6:
	defb 000h,002h,003h,004h,005h,0feh
	defw bgm_zanzibar_late
	defb 001h,0feh
	defw bgm_zanzibar
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 008h,0feh
	defw bgm_zanzibar_3f_4f
	defb 007h,009h,0feh
	defw bgm_facility
	defb 0ffh
	defw bgm_tower_late
; area_music 6.
theme_list_b4c2:
	defb 000h,002h,003h,004h,005h,0feh
	defw bgm_zanzibar_late
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 008h,0feh
	defw bgm_zanzibar_3f_4f
	defb 001h,007h,009h,0feh
	defw bgm_facility
	defb 0ffh
	defw bgm_tower
; area_music 7.
theme_list_b4db:
	defb 000h,001h,002h,003h,004h,005h,0feh
	defw bgm_zanzibar_late
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 007h,009h,0feh
	defw bgm_facility
	defb 008h,0feh
	defw bgm_outdoors
	defb 013h,0feh
	defw bgm_zanzibar_b2
	defb 0ffh
	defw bgm_tower
; area_music 8.
theme_list_b4f8:
	defb 000h,001h,002h,003h,004h,005h,0feh
	defw bgm_zanzibar
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 008h,0feh
	defw bgm_zanzibar_late
	defb 007h,009h,00ah,013h,0feh
	defw bgm_facility
	defb 0ffh
	defw bgm_tower
; area_music 9.
theme_list_b513:
	defb 000h,001h,002h,003h,005h,0feh
	defw bgm_zanzibar_late
	defb 006h,0feh
	defw bgm_zanzibar_b2
	defb 008h,0feh
	defw bgm_zanzibar_3f_4f
	defb 004h,007h,009h,00ah,012h,0feh
	defw bgm_facility
	defb 013h,0feh
	defw bgm_tower
	defb 0ffh
	defw bgm_tower_late
; B532h. Phase 0 returns with bit 0 set. A matching pager and screen among the four pairs returns zero.
ph_hit:
	ld a,(phase)
	and a
	jr z,ph_nz
	ld b,004h
	ld de,pairs_4
pair_n:
	ld h,d
	ld l,e
	ld a,(pager_index)
	cp (hl)
	jr nz,pair_sk
	inc hl
	ld a,(screen_id)
	cp (hl)
	ret z
pair_sk:
	inc de
	inc de
	djnz pair_n
ph_nz:
	or 001h
	ret
; B552h. Four pager and screen pairs.
pairs_4:
	defb 004h,005h,007h,008h,00ah,00bh,00ch,007h
; B55Ah. Carry when a guard is on Snake's screen: a kind below 10h, not one an alert
; sent, in the same kind of place, and not a sleeper who still sleeps.
guard_on_screen:
	push ix
	ld ix,actors
	ld b,018h
guard_on_screen_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,guard_on_screen_next
	cp 010h
	jr nc,guard_on_screen_next
	rla
	jr c,guard_on_screen_next
	call bank_04_05.save_b9dc
	jr c,guard_on_screen_next
	ld a,(ix+actor.kind)
	cp kind_guard_sleep
	jr nz,guard_on_screen_cell
	ld a,(ix+actor.state)
	and a
	jr z,guard_on_screen_next
guard_on_screen_cell:
	call bank_04_05.actor_cell
	scf
	jr z,guard_on_screen_end
guard_on_screen_next:
	ld de,00040h
	add ix,de
	djnz guard_on_screen_loop
	or a
guard_on_screen_end:
	pop ix
	ret
; B592h. Phase 1, 2, and 3 pass that record to 08E40h. Any other phase indexes 10h-byte records by field 19h, except a field of 3 or more whose kind is not 3, which clears the four dpos bytes. frame becomes C times 2. C is 0 up, 1 down, 2 left, 3 right, from anim_recs.
anim_ph:
	ld c,a
	ld a,(phase)
	ld de,anim_rec_3
	dec a
	jr z,ph_rec
	ld de,anim_rec_4
	dec a
	jr z,ph_rec
	dec a
	jr z,ph_rec
	ld a,(ix+guard.speed)
	ld b,a
	cp 003h
	jr c,idx_10
	ld a,(ix+actor.kind)
	cp 003h
	jr z,use_b
	xor a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos0),a
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.dpos1),a
	ld a,(pager_index)
	cp 00ch
	ld c,001h
	jr nz,st_2c
	ld c,003h
	jr st_2c
use_b:
	ld a,b
idx_10:
	add a,a
	add a,a
	add a,a
	add a,a
	ld de,anim_recs
	call add_de_a
ph_rec:
	call bank_04_05.load_dpos
st_2c:
	ld a,c
	add a,a
	ld (ix+actor.frame),a
	ret
; B5E2h. frame selects a byte. One past that byte, wrapping at 0Ch, selects the byte stored back to frame.
cyc_0d:
	ld a,(ix+actor.frame)
	ld hl,frame_step_tab
	call lookup_byte
	inc a
	cp 00ch
	jr c,cyc_w
	xor a
cyc_w:
	ld hl,step_frame_tab
	call lookup_byte
	ld (ix+actor.frame),a
	ret
; B5FBh. state of 8 or 9 returns. Otherwise the state is saved, state becomes 8, wait becomes 3Ch, and move is cleared.
snap_8:
	ld a,(ix+actor.state)
	ld c,a
	sub 008h
	cp 002h
	ret c
	ld (ix+actor.kept_state),c
	ld (ix+actor.state),008h
	ld a,03ch
	ld (ix+actor.wait),a
	ld a,(ix+actor.move)
	ld (ix+actor.kept_move),a
	ld a,(ix+actor.frame)
	and 007h
	ld (ix+guard.kept_frame),a
	ld (ix+actor.frame),a
	ld (ix+actor.move),000h
	ret
; B626h. Counts wait down. Kind 0Bh returns. The low bits of wait change frame. At 0, phase of 2 or more jumps to 08EF2h. Below that, timer becomes 48h and state increments.
tick_w:
	dec (ix+actor.wait)
	jr z,hold_done
	ld a,(ix+actor.kind)
	cp 00bh
	ret z
	ld a,(ix+actor.wait)
	rra
	ld b,000h
	jr nc,bit_f
	rra
	ld b,008h
	jr c,bit_f
	inc b
bit_f:
	ld a,(ix+guard.kept_frame)
	and 006h
	add a,b
	ld (ix+actor.frame),a
	or 001h
	ret
hold_done:
	ld a,(phase)
	cp 002h
	jp nc,bank_04_05.kept_ld
	ld (ix+actor.timer),048h
	inc (ix+actor.state)
	ret
anim_recs:
	defb 080h,0feh,000h,000h,080h,001h,000h,000h,000h,000h,080h,0feh,000h,000h,080h,001h
	defb 040h,0feh,000h,000h,0c0h,001h,000h,000h,000h,000h,040h,0feh,000h,000h,0c0h,001h
	defb 0c0h,0fdh,000h,000h,040h,002h,000h,000h,000h,000h,0c0h,0fdh,000h,000h,040h,002h
anim_rec_3:
	defb 040h,0fdh,000h,000h,0c0h,002h,000h,000h,000h,000h,040h,0fdh,000h,000h,0c0h,002h
anim_rec_4:
	defb 080h,0fch,000h,000h,080h,003h,000h,000h,000h,000h,080h,0fch,000h,000h,080h,003h
	defb 040h,0fbh,000h,000h,0c0h,004h,000h,000h,000h,000h,040h,0fbh,000h,000h,0c0h,004h
frame_step_tab:
	defb 000h,000h,006h,006h,009h,009h,003h,003h,00fh,001h,005h,007h,008h,00ah,002h,004h
step_frame_tab:
	defb 000h,009h,00eh,006h,00fh,00ah,002h,00bh,00ch,004h,00dh,008h
list_tab_b6d7:
	defw list_b7a1,list_b7a4,list_b7a7,list_b7ac,list_b7b8,list_b7b9,list_b7be,list_b7c1
	defw list_b7c4,list_b7c7,list_b7ca,list_b7d9,list_b7de,list_b7df,list_b7e1,list_b7e1
	defw list_b7e1,list_b7e2,list_b7e5,list_b7f1
; B6FFh. The same for near_id, from 1.
near_pins:
	defw list_b900,list_b905,list_b90a,list_b913
	defw list_b918,list_b91d,list_b92a,list_b933,list_b940,list_b949,list_b952,list_b963
	defw list_b970
; B719h. The same for the rooms, from gfx_id 1.
room_pins:
	defw list_b975,list_b97a,list_b97b,list_b981,list_b991,list_b997,list_b9a2
	defw list_b9a8,list_b9ad,list_b9ae,list_b9b4,list_b9b9,list_b9ba,list_b9c0,list_b9c5
	defw list_b9c5,list_b9c6,list_b9d1,list_b9d6,list_b9d6,list_b9d6,list_b9d6,list_b9d7
	defw list_b9dd,list_b9e3,list_b9ee,list_b9fe,list_ba04,list_ba0f,list_ba1a,list_ba25
	defw list_ba35,list_ba40,list_ba46,list_ba4c,list_ba5c,list_ba62,list_ba6d,list_ba6e
	defw list_ba79,list_ba84,list_ba85,list_ba85,list_ba86,list_ba96,list_ba96,list_ba96
	defw list_ba96,list_ba97,list_baa2,list_baa3,list_bab3,list_bac3,list_bad3,list_bad3
	defw list_bad4,list_bafd,list_bb02,list_bb02,list_bb02,list_bb02,list_bb02,list_bb02
	defw list_bb02,list_bb02,list_bb02,list_bb02,list_bb02
list_b7a1:
	defb 00ah,012h,0ffh
list_b7a4:
	defb 004h,015h,0ffh
list_b7a7:
	defb 000h,016h,008h,024h,0ffh
list_b7ac:
	defb 000h,01eh,005h,000h,00eh,001h,010h,002h,011h,003h,012h,004h
list_b7b8:
	defb 0ffh
list_b7b9:
	defb 000h,013h,003h,014h,0ffh
list_b7be:
	defb 021h,008h,0ffh
list_b7c1:
	defb 013h,020h,0ffh
list_b7c4:
	defb 001h,009h,0ffh
list_b7c7:
	defb 004h,005h,0ffh
list_b7ca:
	defb 00ch,007h,011h,006h,008h,00ah,018h,00fh,016h,010h,010h,017h,00bh,018h,0ffh
list_b7d9:
	defb 003h,01ch,005h,01bh,0ffh
list_b7de:
	defb 0ffh
list_b7df:
	defb 005h,01dh
list_b7e1:
	defb 0ffh
list_b7e2:
	defb 000h,023h,0ffh
list_b7e5:
	defb 000h,00ch,004h,00dh,007h,021h,009h,00eh,00bh,022h,011h,019h
list_b7f1:
	defb 0ffh
list_tab_b7f2:
	defw list_b83c,list_b841,list_b846,list_b84b,list_b850,list_b855,list_b85a,list_b85f
	defw list_b864,list_b869,list_b86e,list_b877,list_b878,list_b889,list_b896,list_b89b
	defw list_b8a0,list_b8a5,list_b8a5,list_b8aa,list_b8af,list_b8b4,list_b8b9,list_b8be
	defw list_b8c3,list_b8c8,list_b8cd,list_b8ce,list_b8d3,list_b8d8,list_b8dd,list_b8e2
	defw list_b8e7,list_b8ec,list_b8f1,list_b8f6,list_b8fb
list_b83c:
	defb 071h,000h,0b0h,068h,0ffh
list_b841:
	defb 00bh,007h,063h,029h,0ffh
list_b846:
	defb 091h,002h,030h,030h,0ffh
list_b84b:
	defb 00bh,008h,053h,029h,0ffh
list_b850:
	defb 06eh,001h,028h,028h,0ffh
list_b855:
	defb 02fh,000h,080h,08ah,0ffh
list_b85a:
	defb 0eah,008h,050h,0a2h,0ffh
list_b85f:
	defb 071h,000h,0b0h,0a2h,0ffh
list_b864:
	defb 02eh,000h,02eh,02eh,0ffh
list_b869:
	defb 031h,000h,028h,08eh,0ffh
list_b86e:
	defb 06fh,001h,040h,03eh,047h,002h,040h,080h,0ffh
list_b877:
	defb 0ffh
list_b878:
	defb 06fh,000h,050h,02ah,02fh,001h,060h,088h,031h,002h,080h,078h,031h,003h,08eh,058h
	defb 0ffh
list_b889:
	defb 003h,004h,080h,080h,003h,005h,040h,070h,003h,008h,058h,070h,0ffh
list_b896:
	defb 02eh,006h,024h,026h,0ffh
list_b89b:
	defb 02eh,003h,04eh,08eh,0ffh
list_b8a0:
	defb 02eh,004h,020h,01ch,0ffh
list_b8a5:
	defb 031h,000h,084h,02eh,0ffh
list_b8aa:
	defb 031h,000h,0a8h,010h,0ffh
list_b8af:
	defb 031h,001h,02eh,010h,0ffh
list_b8b4:
	defb 031h,001h,0a8h,0a4h,0ffh
list_b8b9:
	defb 031h,000h,07eh,02ch,0ffh
list_b8be:
	defb 071h,005h,088h,040h,0ffh
list_b8c3:
	defb 043h,006h,090h,014h,0ffh
list_b8c8:
	defb 02eh,007h,02ah,048h,0ffh
list_b8cd:
	defb 0ffh
list_b8ce:
	defb 06fh,000h,06ah,058h,0ffh
list_b8d3:
	defb 070h,001h,088h,0a6h,0ffh
list_b8d8:
	defb 02fh,003h,0a0h,010h,0ffh
list_b8dd:
	defb 06eh,006h,056h,082h,0ffh
list_b8e2:
	defb 048h,002h,06fh,052h,0ffh
list_b8e7:
	defb 071h,003h,07eh,08ah,0ffh
list_b8ec:
	defb 02eh,009h,080h,090h,0ffh
list_b8f1:
	defb 02eh,00ah,036h,044h,0ffh
list_b8f6:
	defb 02eh,000h,090h,050h,0ffh
list_b8fb:
	defb 02fh,001h,030h,080h,0ffh
list_b900:
	defb 02eh,001h,050h,058h,0ffh
list_b905:
	defb 081h,000h,050h,050h,0ffh
list_b90a:
	defb 031h,000h,050h,04ah,031h,001h,080h,070h,0ffh
list_b913:
	defb 02eh,004h,050h,058h,0ffh
list_b918:
	defb 098h,013h,050h,058h,0ffh
list_b91d:
	defb 008h,00ah,050h,046h,008h,00bh,070h,05ah,008h,00ch,050h,076h,0ffh
list_b92a:
	defb 006h,00dh,050h,054h,00ah,00eh,050h,074h,0ffh
list_b933:
	defb 031h,00fh,050h,054h,031h,010h,050h,074h,031h,011h,068h,060h,0ffh
list_b940:
	defb 003h,012h,050h,046h,003h,013h,070h,05ah,0ffh
list_b949:
	defb 007h,014h,050h,046h,02eh,015h,070h,05ah,0ffh
list_b952:
	defb 031h,016h,050h,046h,031h,017h,070h,05ah,031h,01bh,060h,050h,031h,01ch,080h,06ah
	defb 0ffh
list_b963:
	defb 003h,018h,050h,046h,00ah,019h,070h,05ah,02eh,01dh,080h,070h,0ffh
list_b970:
	defb 030h,01ah,050h,05eh,0ffh
list_b975:
	defb 017h,085h,009h,058h,058h
list_b97a:
	defb 0ffh
list_b97b:
	defb 017h,097h,00ah,058h,058h,0ffh
list_b981:
	defb 016h,0a0h,00bh,058h,058h,017h,09fh,00ch,058h,058h,018h,0a1h,00dh,058h,058h,0ffh
list_b991:
	defb 017h,08eh,007h,058h,058h,0ffh
list_b997:
	defb 017h,0a2h,006h,058h,058h,027h,090h,003h,058h,058h,0ffh
list_b9a2:
	defb 017h,008h,002h,058h,058h,0ffh
list_b9a8:
	defb 017h,006h,003h,058h,058h
list_b9ad:
	defb 0ffh
list_b9ae:
	defb 017h,030h,004h,058h,058h,0ffh
list_b9b4:
	defb 017h,00ah,005h,058h,058h
list_b9b9:
	defb 0ffh
list_b9ba:
	defb 017h,092h,004h,068h,058h,0ffh
list_b9c0:
	defb 017h,096h,00eh,068h,058h
list_b9c5:
	defb 0ffh
list_b9c6:
	defb 017h,02fh,000h,04eh,050h,017h,030h,001h,06ah,068h,0ffh
list_b9d1:
	defb 017h,09ah,00fh,048h,058h
list_b9d6:
	defb 0ffh
list_b9d7:
	defb 017h,09bh,010h,068h,058h,0ffh
list_b9dd:
	defb 017h,099h,005h,08eh,00ch,0ffh
list_b9e3:
	defb 017h,007h,002h,050h,058h,017h,007h,003h,070h,040h,0ffh
list_b9ee:
	defb 017h,031h,004h,050h,058h,017h,031h,005h,070h,040h,017h,031h,006h,070h,080h,0ffh
list_b9fe:
	defb 017h,082h,011h,050h,050h,0ffh
list_ba04:
	defb 017h,003h,007h,063h,036h,017h,003h,008h,054h,080h,0ffh
list_ba0f:
	defb 017h,00bh,009h,050h,058h,017h,095h,01fh,074h,078h,0ffh
list_ba1a:
	defb 017h,006h,00ah,050h,058h,017h,006h,00bh,070h,078h,0ffh
list_ba25:
	defb 017h,031h,00ch,046h,040h,017h,005h,00dh,05ah,060h,017h,031h,00eh,046h,080h,0ffh
list_ba35:
	defb 017h,00ah,00fh,060h,050h,017h,00ah,010h,080h,040h,0ffh
list_ba40:
	defb 017h,009h,011h,064h,054h,0ffh
list_ba46:
	defb 017h,081h,000h,060h,054h,0ffh
list_ba4c:
	defb 017h,031h,012h,070h,034h,017h,031h,013h,070h,074h,017h,031h,014h,080h,058h,0ffh
list_ba5c:
	defb 017h,093h,012h,040h,058h,0ffh
list_ba62:
	defb 017h,003h,015h,054h,044h,017h,003h,016h,060h,076h,0ffh
list_ba6d:
	defb 0ffh
list_ba6e:
	defb 017h,007h,001h,060h,044h,017h,007h,002h,07ah,080h,0ffh
list_ba79:
	defb 017h,031h,003h,064h,044h,017h,031h,004h,064h,070h,0ffh
list_ba84:
	defb 0ffh
list_ba85:
	defb 0ffh
list_ba86:
	defb 017h,031h,007h,044h,040h,017h,003h,008h,060h,060h,017h,007h,009h,080h,080h,0ffh
list_ba96:
	defb 0ffh
list_ba97:
	defb 026h,09dh,014h,070h,05ch,028h,09ch,015h,070h,05ch,0ffh
list_baa2:
	defb 0ffh
list_baa3:
	defb 017h,003h,000h,064h,044h,017h,003h,001h,064h,070h,017h,003h,005h,078h,048h,0ffh
list_bab3:
	defb 017h,02fh,002h,080h,040h,017h,007h,003h,054h,044h,017h,031h,004h,064h,080h,0ffh
list_bac3:
	defb 017h,031h,000h,060h,038h,017h,031h,001h,064h,080h,017h,031h,002h,054h,058h,0ffh
list_bad3:
	defb 0ffh
list_bad4:
	defb 017h,0e4h,017h,020h,046h,017h,0a7h,018h,034h,08ch,017h,0abh,019h,084h,038h,017h
	defb 0a2h,01ah,090h,080h,018h,0a6h,01bh,040h,040h,018h,0a3h,01ch,040h,06ch,018h,0a5h
	defb 01dh,084h,020h,018h,08ch,01eh,084h,09eh,0ffh
list_bafd:
	defb 027h,0adh,016h,030h,05eh
list_bb02:
	defb 0ffh
; BB03h. The tower stairs. 5-byte records: stair_step and screen in one byte, then the pin. FFh ends the list.
stair_pins:
	defb 051h,031h,000h,078h,08ch,051h,031h,001h,070h,068h,080h,031h,002h,078h,048h,0ffh
list_tab_bb13:
	defw list_bb3d,list_bb45,list_bb45,list_bb45,list_bb45,list_bb45,list_bb45,list_bb46
	defw list_bb4e,list_bb4f,list_bb54,list_bb75,list_bb75,list_bb75,list_bb75,list_bb75
	defw list_bb75,list_bb75,list_bb75,list_bb75,list_bb75
list_bb3d:
	defb 003h,001h,078h,048h,009h,002h,098h,0a0h
list_bb45:
	defb 0ffh
list_bb46:
	defb 00eh,003h,068h,018h,00eh,004h,020h,098h
list_bb4e:
	defb 0ffh
list_bb4f:
	defb 002h,005h,0a8h,048h,0ffh
list_bb54:
	defb 000h,006h,088h,028h,001h,007h,050h,028h,001h,008h,050h,048h,001h,009h,050h,068h
	defb 001h,00ah,050h,088h,008h,00bh,068h,038h,008h,00ch,068h,078h,00ah,00dh,088h,068h
	defb 0ffh
list_bb75:
	defb 0ffh
span_recs:
	defb 000h,000h,08ch,017h,091h,002h
	defb 000h,08ch,0c0h,017h,0c0h,004h
	defb 000h,077h,08ch,091h,0c0h,004h
	defb 001h,077h,0c0h,000h,0c0h,004h
	defb 002h,077h,0c0h,000h,0c0h,004h
	defb 003h,082h,0c0h,000h,0c0h,004h
	defb 003h,077h,082h,000h,030h,004h
	defb 003h,000h,082h,030h,031h,001h
	defb 003h,077h,082h,031h,070h,004h
	defb 003h,000h,082h,070h,071h,001h
	defb 003h,077h,082h,071h,0c0h,004h
	defb 004h,000h,077h,000h,0c0h,001h
	defb 004h,077h,0c0h,000h,05fh,004h
	defb 004h,077h,0c0h,05fh,0c0h,001h
	defb 005h,000h,0c0h,000h,0c0h,002h
	defb 008h,000h,0c0h,028h,072h,001h
	defb 009h,000h,0c0h,000h,0c0h,001h
	defb 00ah,000h,0c0h,000h,0c0h,002h
	defb 00dh,060h,0c0h,030h,031h,001h
	defb 00dh,057h,060h,030h,0c0h,004h
	defb 00dh,0a0h,0c0h,070h,071h,001h
	defb 00dh,097h,0a0h,070h,0c0h,004h
	defb 00eh,057h,060h,000h,03bh,004h
	defb 00eh,097h,0a0h,000h,03bh,004h
	defb 00eh,000h,057h,000h,03bh,001h
	defb 00eh,060h,097h,000h,03bh,001h
	defb 00eh,0a0h,0c0h,000h,03bh,001h
	defb 00eh,000h,0c0h,03bh,0c0h,001h
	defb 00fh,000h,0c0h,000h,0c0h,002h
	defb 011h,000h,0c0h,000h,0c0h,001h
	defb 012h,000h,0c0h,000h,0c0h,002h
	defb 013h,000h,0c0h,000h,0c0h,001h
	defb 014h,000h,0c0h,000h,0c0h,002h
	defb 015h,000h,0c0h,000h,0c0h,001h
	defb 016h,000h,0c0h,000h,0c0h,002h
	defb 017h,000h,0c0h,000h,0c0h,001h
	defb 018h,000h,0c0h,000h,0c0h,002h
	defb 019h,000h,0c0h,000h,0c0h,001h
	defb 01ah,000h,0c0h,000h,0c0h,002h
	defb 01bh,000h,0c0h,000h,0c0h,001h
	defb 01ch,000h,077h,050h,051h,002h
	defb 01ch,077h,080h,050h,0c0h,003h
	defb 01ch,080h,0c0h,000h,051h,002h
	defb 01ch,047h,0c0h,000h,050h,002h
	defb 01ch,0a7h,0c0h,051h,0c0h,003h
	defb 01dh,077h,0c0h,0b4h,0c0h,003h
	defb 01dh,077h,080h,000h,0b4h,003h
	defb 01dh,0a7h,0c0h,000h,0b4h,003h
	defb 01dh,080h,096h,0b0h,0b4h,001h
	defb 01dh,096h,0a8h,0b0h,0b4h,002h
	defb 01eh,077h,0c0h,000h,071h,003h
	defb 01eh,0a7h,0c0h,071h,0c0h,003h
	defb 01eh,077h,080h,071h,0c0h,003h
	defb 01eh,057h,078h,091h,0c0h,003h
	defb 01eh,063h,078h,090h,091h,002h
	defb 01eh,000h,063h,090h,091h,001h
	defb 01fh,057h,0c0h,074h,0c0h,003h
	defb 01fh,057h,060h,000h,074h,003h
	defb 01fh,060h,080h,000h,031h,003h
	defb 01fh,0a7h,0c0h,000h,074h,003h
	defb 01fh,060h,084h,070h,074h,001h
	defb 01fh,084h,0a7h,070h,074h,002h
	defb 020h,084h,0c0h,030h,0c0h,001h
	defb 020h,057h,084h,000h,0c0h,003h
	defb 020h,057h,0c0h,000h,030h,003h
	defb 021h,037h,040h,051h,0c0h,003h
	defb 021h,037h,0c0h,050h,051h,002h
	defb 022h,037h,040h,000h,0c0h,003h
	defb 023h,037h,040h,000h,091h,003h
	defb 023h,040h,0c0h,090h,091h,001h
	defb 0ffh
tile_list_tab:
	defw tiles_bd27,tiles_bd27,tiles_bd39,tiles_bd47,tiles_bd5d,tiles_bd6f
tiles_bd27:
	defb 004h,004h,041h,042h,043h,044h,045h,040h,040h,046h,045h,040h,040h,046h,000h,047h
	defb 048h,000h
tiles_bd39:
	defb 003h,004h,041h,042h,043h,044h,045h,040h,040h,046h,000h,047h,048h,000h
tiles_bd47:
	defb 004h,005h,049h,04ah,04ah,04bh,04ch,045h,040h,040h,040h,046h,045h,040h,040h,040h
	defb 046h,000h,047h,040h,048h,000h
tiles_bd5d:
	defb 004h,004h,049h,04ah,04bh,04ch,045h,040h,040h,046h,045h,040h,040h,046h,000h,047h
	defb 048h,000h
tiles_bd6f:
	defb 003h,004h,049h,04ah,04bh,04ch,045h,040h,040h,046h,000h,047h,048h,000h
; BD7Dh. Prison B3 (zone 12h). 4-byte records: screen, tile grid and pin_flags flag in one byte, Y, X. FFh ends the list.
sink_grids_b3:
	defb 005h,043h
	defb 060h,080h,007h,024h,020h,080h,007h,015h,080h,060h,009h,026h,060h,060h,0ffh
; BD8Eh. Prison B1 (zone 13h).
sink_grids_b1:
	defb 004h,030h,020h,090h,004h,041h,040h,040h,004h,052h,0a0h,040h,0ffh
; BD9Bh. Room 38h.
sink_grids_room_38:
	defb 001h,027h,030h,020h,001h,028h,090h,080h,0ffh
; BDA4h. One belt. Zone, screen, Y0, Y1, X0, X1, then belt_mode,
; belt_cover, and belt_stop. Y0 is inclusive. Y1 and X1 are exclusive.
; The snap X belt_scan returns is (X1 - 10h) & F8h. A zone byte of 32h
; matches gfx_id 32h and the screen byte is not tested.
belt_list:
; Tower rear screen 05. The box is the left side of the screen, at the
; back of that truck. Snap X is 30h. Mode 3 starts the ride, which lands
; on the tower exterior belt.
	defb 00ah,005h,076h,08ah,01eh,042h,003h,06bh,050h
; Tower exterior screen 02, the north-facing truck. The box is one strip,
; Y 57h..60h and X 6Eh..92h. Snap X is 80h. Mode 0 warps to tower floor 1
; screen 02 at (9Fh, 68h). The other rides land in this strip, so the scan
; after the ride takes this and the warp follows.
	defb 009h,002h,057h,060h,06eh,092h,000h,040h,024h
; Zanzibar 1F screen 16h. The box is the conveyor at the bottom of the
; screen. Snap X is 70h. Mode 1 starts the ride to the exterior belt.
	defb 001h,016h,08eh,0abh,05eh,082h,001h,082h,06ch
; Room 32, the truck on tower floor 1. The screen byte is unused.
; Y 6Eh..9Bh and X 5Eh..82h is the conveyor under the truck. Snap X is
; 70h. Mode 2 starts the ride, which lands on the tower rear screen 09 belt.
	defb 032h,000h,06eh,09bh,05eh,082h,002h,063h,044h
; Tower rear screen 09. The box is the right side of the screen, at the
; back of that truck. Snap X is 90h. Mode 4 sets pos_y to 2Fh. The room 32
; ride stores (40h, 90h), which is inside this box, and handler 0Ah then
; returns on this screen, so the belt runs only for that landing scan.
	defb 00ah,009h,034h,04fh,07eh,0a2h,004h,01fh,031h
	defb 0ffh
; BDD2h. The most he can carry, one list per weapon slot. rank selects one of the eight
; BCD words. item_count_add stores it when the sum is larger.
item_caps:
	defw cap_handgun,cap_smg,cap_grenade,cap_grenade,cap_stinger,cap_remote,cap_plastic,cap_mine
	defw cap_one,cap_gas,cap_mouse,cap_one,cap_empty13
; Slot 0, the handgun. Rank 0 is 60h. The screen 0Ah ammo pin stopped here.
cap_handgun:
	defw 00060h,00090h,00120h,00150h,00200h,00250h,00300h,00400h
; Slot 1, the submachine gun. Rank 0 is 100h. The same pin stored 60h, under this cap.
cap_smg:
	defw 00100h,00150h,00200h,00250h,00300h,00400h,00500h,00600h
cap_grenade:
	defw 00020h,00020h,00030h,00040h,00050h,00060h,00060h,00060h
cap_gas:
	defw 00003h,00003h,00006h,00009h,00012h,00015h,00020h,00030h
cap_remote:
	defw 00005h,00010h,00015h,00020h,00025h,00030h,00035h,00040h
cap_stinger:
	defw 00006h,00006h,00006h,00006h,00008h,00008h,00008h,00008h
cap_plastic:
	defw 00005h,00010h,00015h,00020h,00025h,00030h,00035h,00040h
cap_mine:
	defw 00010h,00015h,00020h,00025h,00030h,00035h,00040h,00045h
cap_mouse:
	defw 00010h,00010h,00015h,00020h,00025h,00030h,00035h,00040h
; Slot 0Ch. Eight rank caps.
cap_empty13:
	defw 00000h,00000h,00005h,00010h,00015h,00020h,00025h,00030h
; BE8Ch. The three rations, slots 2Dh..2Fh. Ranks 0..7 carry 1, 1, 2, 2, 3, 3, 4, 4.
cap_ration:
	defw 00001h,00001h,00002h,00002h,00003h,00003h,00004h,00004h
cap_one:
	defw 00001h,00001h,00001h,00001h,00001h,00001h,00001h,00001h
bytes_beac:
	defb 0e3h,0feh,0f8h,0feh,0e9h,0f9h,0e9h,005h
thrown_off_beb4:
	defb 0e4h,002h,0dch,0f7h,0dch,002h,0dch,0fah
; BEBCh. dy, dx pairs per dir, for the robot mouse.
mouse_off:
	defb 000h,0f8h,000h,000h,000h,008h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,008h
; BECCh. dy, dx pairs per dir, for the remote missile (copy4_dir and copy4_a).
remote_off:
	defb 000h,0f8h,000h,000h,000h,008h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,008h
; BEDCh. The same, for the handgun shot.
handgun_off:
	defb 000h,0f8h,000h,000h,000h,008h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,008h
tile_rows_beec:
	defb 040h,000h,000h,011h,000h,000h,000h,000h,014h,000h,000h,000h,014h,0a8h,000h,000h
	defb 000h,000h,000h,000h,014h,000h,000h,000h,000h,000h,004h,000h,000h,010h,000h,000h
	defb 028h,000h,010h,000h,000h,010h,000h,000h,010h,000h,000h,010h,001h,000h,004h,000h
	defb 000h,040h,000h,001h,001h,0a0h,000h,004h,000h,000h,010h,000h,004h,000h,068h,001h
	defb 000h,010h,000h,004h
tile_rows_bf30:
	defb 055h,055h,055h,055h,055h,055h,014h,055h,055h,055h,051h,055h,055h,055h,055h,000h
	defb 055h,055h,055h,055h,055h,055h,055h,044h,055h,055h,055h,055h,014h,045h,055h,051h
	defb 055h,055h,045h,055h,055h,055h,055h,005h,055h,054h,055h,055h,051h,055h,045h,055h
	defb 055h,055h,055h,055h,055h,055h,044h,055h,054h,055h,055h,055h,051h,055h,015h,050h
	defb 055h,055h,055h,055h
; list_lmmm lists for the save menu (bank 0C). X, Y, tiles.
save_menu_list:
	defb 020h,008h
	defb 0ebh
	text "DATA"
	defb 0f0h
	text "SAVE"
	defb 0f0h
	text "LOAD"
	defb 0ebh
	defb 0feh
	defb 020h,01ch
	text "SAVE"
	defb 0feh
	defb 020h,028h
	text "LOAD"
	defb 0ffh
save_device_list:
	defb 068h,01ch
	text "PASSWORD"
	defb 0ffh
save_disk_list:
	defb 068h,028h
	text "DISK"
	defb 0ffh
save_slot_list:
	defb 068h,054h
	text "SNAKE1"
	defb 0feh
	defb 068h,064h
	text "SNAKE2"
	defb 0feh
	defb 068h,074h
	text "SNAKE3"
	defb 0ffh
save_complete_list:
	defb 038h,09ch
	text "SAVE"
	defb 0f0h
	text "COMPLETE"
	defb 0ffh
; BFD2h. Bank tail: the same bytes end another bank (game-notes "Bank tails"). Was sine_tab.
tail_bfd2:
	defb 0ffh,009h,0ffh,000h,0ffh,009h,0ffh,023h,0ffh,04bh,0ffh,080h,0ffh,0beh,0ffh,000h
	defb 000h,042h,000h,080h,000h,0b5h,000h,0ddh,000h,0f7h,000h,000h,001h,0f7h,000h,0ddh
	defb 000h,0b5h,000h,080h,000h,042h,000h,0c0h,021h,0a4h,0d8h,0c3h,0e5h,0b3h
