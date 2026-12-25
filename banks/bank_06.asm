; A Stinger in the air against the helicopter, on the two roof cells (cell0 7 or 8).
; When the sight on the radar is within 40h of it on both axes the missile is gone and
; it loses 8 hits, with sfx_damage_low. With none left it goes to state 20h.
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
	call stinger_sight_to_y
	ld c,b
	ld l,a
	ld a,h
	call stinger_sight_to_x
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
	jr z,heli_stinger_beaten
	jr nc,heli_stinger_hurt
heli_stinger_beaten:
	ld a,020h
	ld (bosses+actor.state),a
	ret
heli_stinger_hurt:
	ld a,008h
	ld (heli_hit_flash),a
	jp sfx_damage_low
; A07Eh. From the sight's X on the radar to a cell and a place on it. B is the cell from
; Snake's (-1, 0, 1), A the X there: 20h for each radar dot.
stinger_sight_to_x:
	ld b,0ffh
	cp 005h
	jr c,stinger_sight_left
	sub 005h
	inc b
	cp 006h
	jr c,stinger_sight_pixel
	sub 006h
	inc b
	jr stinger_sight_pixel
stinger_sight_left:
	inc a
	jr stinger_sight_pixel
; A093h. The same for its Y. Here B goes from 1 down to -1: a higher cell0 is further
; up.
stinger_sight_to_y:
	ld b,001h
	cp 005h
	jr c,stinger_sight_pixel
	sub 005h
	dec b
	cp 006h
	jr c,stinger_sight_pixel
	sub 006h
	dec b
stinger_sight_pixel:
	add a,a
	add a,a
	add a,a
	add a,a
	add a,a
	sub 010h
	ret
; A0ABh. A new game: clears Snake's block, gives him the cigarettes, and puts him at
; the start (act_enter), Y 6Eh and X A5h.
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
; A139h. The jungle's step sound (6) or the swamp's (5), where Snake is in one of them.
floor_sound_natural:
	ld b,006h
	ld a,(in_jungle)
	or a
	jr nz,floor_sound_natural_go
	dec b
	ld a,(on_swamp)
	or a
	ret z
floor_sound_natural_go:
	ld a,b
	ld (floor_sound),a
	jr floor_sound_step
; A14Dh. Whether Snake walks on a floor that sounds. It sets story_on_loud_floor and
; floor_sound. Not in an elevator, nor inside a truck.
floor_sound_tick:
	ld hl,story_flags+(story_on_loud_floor>>3)
	res 7-(story_on_loud_floor&7),(hl)
	ld a,(in_car)
	or a
	ret nz
	ld a,(in_truck)
	or a
	ret nz
	call loud_floor
	ret nc
	push hl
	ld hl,story_flags+(story_on_loud_floor>>3)
	set 7-(story_on_loud_floor&7),(hl)
	pop hl
	ld a,c
	ld (floor_sound),a
; One sound as each foot comes down (step_frame 0 and 2), unless he crouches or stands.
; On all but the jungle the guards may hear it (noise_make_06).
floor_sound_step:
	ld a,(stopped)
	or a
	ret nz
	ld a,(crouched)
	or a
	ret nz
	ld hl,floor_sounded
	ld a,(step_frame)
	or a
	jr z,floor_sound_foot
	cp 002h
	jr z,floor_sound_foot
	ld (hl),000h
	ret
floor_sound_foot:
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	call floor_sound_play
	ld a,(floor_sound)
	cp 006h
	ret z
	jp noise_make_06
; A196h. floor_sound is the surface class from loud_floor. Index 0 is the grating.
; Index 4 is the sand.
floor_sound_play:
	ld a,(floor_sound)
	call dispatch_a
	defw sfx_grating, sfx_step_hall_1, sfx_step_hall_4, sfx_step_hall_2, sfx_sand, sfx_step_swamp, sfx_step_jungle, sfx_step_hall_3
; A1ACh. Carry when the floor under Snake sounds, with its class in C for
; floor_sound_play. By zone, screen and tile. Never in a room.
loud_floor:
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	call tile_at
	ld b,a
	ld a,(gfx_id)
	or a
	jr nz,loud_floor_none
	ld a,(pager_index)
	dec a
	jr z,loud_floor_01
	dec a
	jp z,loud_floor_02
	cp 002h
	jr z,loud_floor_04
	cp 005h
	jr z,loud_floor_07
	cp 008h
	jr z,loud_floor_0a
	cp 009h
	jr z,loud_floor_0b
	cp 00ah
	jr z,loud_floor_0c
	cp 00bh
	jp z,loud_floor_0d
	cp 00ch
	jp z,loud_floor_0e
	cp 00dh
	jp z,loud_floor_0f
	cp 00eh
	jp z,loud_floor_10
	cp 010h
	jr z,loud_floor_12
	cp 011h
	jr z,loud_floor_13
loud_floor_none:
	and a
	ret
loud_floor_01:
	ld c,000h
	ld de,08189h
	ld a,(screen_id)
	cp 00bh
	jr nz,loud_floor_0b
	ld de,0010dh
	jr loud_floor_tiles
loud_floor_04:
	ld c,001h
	ld de,00810h
	ld a,(screen_id)
	cp 017h
	jr z,loud_floor_tiles
	cp 00dh
	jp z,loud_floor_yes
	cp 012h
	jp z,loud_floor_yes
	and a
	ret
; Pager 7, screens 0Eh and 0Fh. Cells (5,7) and (6,7) on the rear path.
; Class 4, so every step plays sfx_sand.
loud_floor_07:
	ld c,004h
	ld a,(screen_id)
	cp 00eh
	ccf
	ret nc
	cp 010h
	ret
loud_floor_0b:
	ld c,000h
	ld de,08189h
loud_floor_tiles:
	ld a,b
	cp d
	jr c,loud_floor_none
	cp e
	ret
loud_floor_0c:
	ld a,(screen_id)
	cp 004h
	ret nc
	ld c,000h
	ret
; Pager 0Ah. cell0 below 4 and cell1 below 8. Class 4, sfx_sand, when
; the tile is 11h..18h or 01h..02h. That window is screens 00h, 01h,
; 04h, and 05h..08h, and only those tiles.
loud_floor_0a:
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
	call loud_floor_tiles
	ret c
	ld c,004h
	ld de,00103h
	jr loud_floor_tiles
; Pager 2. Grating (class 0) when the 7F69h byte is in 01h..4Fh.
loud_floor_02:
	ld c,000h
	ld de,0150h
	jr loud_floor_tiles
loud_floor_12:
	ld c,000h
	ld de,0818dh
	jr loud_floor_tiles
loud_floor_13:
	ld a,(screen_id)
	cp 004h
	ret nc
	ld c,001h
	or a
	jr z,loud_floor_13_yes
	ld c,003h
	dec a
	jr z,loud_floor_13_yes
	ld c,007h
	dec a
	jr z,loud_floor_13_yes
	ld c,002h
loud_floor_13_yes:
	scf
	ret
loud_floor_0d:
	ld a,(screen_id)
	or a
	jr z,loud_floor_10
	cp 005h
	ccf
	ret nc
loud_floor_10:
	ld c,000h
	scf
	ret
loud_floor_0e:
	ld a,(screen_id)
	cp 004h
	ret nc
	ld c,000h
	ret
loud_floor_0f:
	ld a,(screen_id)
	or a
	ret nz
	scf
	ld c,000h
	ret
loud_floor_yes:
	scf
	ret
; A2AAh. The refuse bar on B2 against Snake. pusher_block moves him, and once he is at X
; 20h to 3Fh he falls into the grinder pit (player_state 10h) and dies.
pusher_shove:
	ld a,(player_state)
	cp act_pit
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
	ld a,act_pit
	ld (player_state),a
	ret
; A2CCh. Keeps Snake out of the bar. On its left it pushes him along, except on its way
; back. On its right he cannot pass it.
pusher_block:
	ld a,(pusher_x)
	add a,008h
	ld hl,pos_x
	cp (hl)
	jr nc,pusher_block_left
	ld a,(pusher_step)
	dec a
	ret z
	ld b,018h
	ld a,(op_id)
	cp 002h
	jr nz,pusher_block_right
	ld a,(hold)
	or a
	jr nz,pusher_block_right
	ld a,(dir)
	cp 003h
	jr c,pusher_block_right
	ld b,020h
pusher_block_right:
	ld a,(pusher_x)
	sub (hl)
	neg
	cp b
	ret nc
	ld a,(pusher_x)
	add a,b
	ld (pos_x),a
	ret
pusher_block_left:
	ld a,(pusher_step)
	cp 002h
	ret z
	ld b,006h
	ld a,(op_id)
	cp 002h
	jr nz,pusher_block_left_set
	ld a,(hold)
	or a
	jr nz,pusher_block_left_set
	ld a,(dir)
	cp 003h
	jr c,pusher_block_left_set
	ld b,00eh
pusher_block_left_set:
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
; A387h. water_current from the first box of water_currents on this screen that Snake is
; in, or 0.
water_current_find:
	ld a,(pos_y)
	cp 0c0h
	ret nc
	ld a,(pos_x)
	cp 0c0h
	ret nc
	xor a
	ld de,water_current
	ld (de),a
	ld hl,water_currents
water_current_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	ld a,(screen_id)
	cp (hl)
	ret c
	push hl
	call z,water_current_test
	pop hl
	ld a,(de)
	or a
	ret nz
	ld bc,00006h
	add hl,bc
	jr water_current_loop
; A3B2h. Takes the way of the record at HL if Snake is in its box.
water_current_test:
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
; A428h. The conveyor belt of this screen, moving: two pictures, a change every 8
; frames, and sfx_conveyor. Not inside a truck or during an alert. The one outside the
; Tower stands still once story_box_call_due is set, and the ones on Tower floor 1 until
; the crevasse is crossed.
belts_draw:
	ld a,(in_truck)
	or a
	ret nz
	ld a,(phase)
	or a
	ret nz
	ld a,(pager_index)
	cp zone_tower_exterior
	jr z,belts_draw_exterior
	cp zone_tower_floor_1
	jr nz,belts_draw_all
	ld a,(story_flags+(story_crevasse_crossed>>3))
	bit 7-(story_crevasse_crossed&7),a
	ret z
	jr belts_draw_all
belts_draw_exterior:
	ld a,(story_flags+(story_box_call_due>>3))
	bit 7-(story_box_call_due&7),a
	ret nz
belts_draw_all:
	ld hl,belt_pictures
belts_draw_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	cp 032h
	jr nz,belts_draw_zone
	ld a,(gfx_id)
	cp 032h
	jr nz,belts_draw_next
	inc hl
	jr belts_draw_one
belts_draw_zone:
	ld a,(pager_index)
	cp (hl)
	jr nz,belts_draw_next
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,belts_draw_next
belts_draw_one:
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
	jr nz,belts_draw_end
	ld a,(tick)
	bit 3,a
	jr z,belts_draw_rows
	inc hl
	inc hl
	jr belts_draw_rows
belts_draw_next:
	pop hl
	ld de,00009h
	add hl,de
	jr belts_draw_loop
belts_draw_rows:
	push bc
	push hl
	ld a,c
	ld bc,0102h
	call belt_blit
	pop hl
	pop bc
	djnz belts_draw_rows
belts_draw_end:
	pop hl
	ret
; A4ADh. A row of the belt, from the tiles of band A: 0, 40h or 80h.
belt_blit:
	or a
	jp z,grid_hmmm2_page_00
	dec a
	jp z,grid_hmmm2_page_40
	dec a
	jp z,grid_hmmm2_page_80
	ret
; Zone (32h is the truck room, by gfx_id), screen, Y, X, rows and tile band, then two
; tiles for each of the two pictures.
belt_pictures:
	defb 009h,002h,030h,078h,006h,0fch,0fdh,0feh
	defb 0ffh,001h,016h,078h,068h,015h,0c0h,0c1h
	defb 0c2h,0c3h,00ah,005h,060h,028h,014h,07ah
	defb 07bh,07ch,07dh,00ah,009h,030h,088h,014h
	defb 07ah,07bh,07ch,07dh,032h,0ffh,058h,068h
	defb 027h,070h,071h,072h,073h,0ffh
; A4E8h. Water dripping: sfx_drip six times in 256 frames, uneven. Only on foot and
; outside the rooms.
drip_tick:
	ld a,(in_car)
	or a
	ret nz
	ld a,(gfx_id)
	or a
	ret nz
	call drip_area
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
	jr z,drip_play
	cp 001h
	jr z,drip_play
	cp 004h
	jr z,drip_play
	cp 009h
	jr z,drip_play
	cp 00ah
	jr z,drip_play
	cp 00bh
	ret nz
drip_play:
	jp sfx_drip
; A51Fh. No carry where water drips: Zanzibar B2, but for screens 07h and 10h, and B3
; screens 0Ah to 0Fh.
drip_area:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	jr z,drip_area_b2
	cp zone_zanzibar_b3
	jr z,drip_area_b3
no_drip:
	scf
	ret
drip_area_b3:
	ld a,(screen_id)
	cp 00ah
	ret c
	cp 010h
	ccf
	ret
drip_area_b2:
	ld a,(screen_id)
	cp 007h
	jr z,no_drip
	cp 010h
	jr z,no_drip
	and a
	ret
; A543h. The picture of portrait A's eyes, 0 to 3. eye_frames holds two bits for each
; step of portrait_tick, and each portrait starts 10h steps after the last, so they
; don't blink together. When Natasha dies (scene 5) hers come from natasha_eye_frames,
; or from natasha_face once that is set.
eye_frame:
	ld c,a
	ld b,000h
	or a
	jr z,eye_frame_table
	ld b,020h
	rlca
	rlca
	rlca
	rlca
	add a,b
	ld b,a
	ld a,c
	cp 009h
	jr nz,eye_frame_table
	ld a,(scene_id)
	cp 005h
	jr nz,eye_frame_table
	ld a,(natasha_face_tick)
	ld hl,natasha_eye_frames
	jr eye_frame_get
eye_frame_table:
	ld a,(portrait_tick)
	ld hl,eye_frames
eye_frame_get:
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
eye_frame_shift:
	rlca
	rlca
	djnz eye_frame_shift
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
; A598h. Puts the followers of follow_mode where Snake is, following him.
place_followers:
	ld a,(follow_mode)
	or a
	ret z
	dec a
	call dispatch_a
	defw place_follower_a, place_follower_ab, place_follower_ab, place_follower_c
; A5A9h. follower_a at Snake's place, looking his way.
place_follower_a:
	ld hl,follower_a
	jr place_follower_go
; A5AEh. Both Natasha and Pettrovich.
place_follower_ab:
	call place_follower_a
	ld hl,follower_b
	jr place_follower_go
; A5B6h. Holly.
place_follower_c:
	ld hl,follower_c
place_follower_go:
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
; A5D6h. GAME OVER above the continue menu, in letters two tiles high, on both pages.
; FEh starts a row, FFh ends the list.
game_over_draw:
	ld hl,game_over_cells
game_over_row:
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
game_over_letter:
	ld a,(hl)
	ld c,a
	inc a
	ret z
	inc a
	jr z,game_over_next_row
	push hl
	ld a,c
	and a
	ld hl,0000h
	jr z,game_over_blank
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
game_over_blank:
	ld a,0c0h
	call game_over_tile
	ld a,0d0h
	call game_over_tile
	ld a,d
	add a,009h
	ld d,a
	pop hl
	inc hl
	jr game_over_letter
game_over_next_row:
	inc hl
	jr game_over_row
; A60Fh. One 8 by 8 tile. A is the pages and the operation for LMMM.
game_over_tile:
	push hl
	push de
	push bc
	ld bc,00808h
	call lmmm
	pop bc
	pop de
	pop hl
	ret
; X, Y, then the tiles: the upper halves, then the lower.
game_over_cells:
	defb 03ch,038h,00ch,001h,014h,009h,000h,018h
	defb 021h,009h,01ah,0feh,03ch,040h,00dh,002h
	defb 015h,00ah,000h,019h,022h,00ah,01ch,0ffh
; A634h. Reads the pad, then turns Snake.
pad_tick:
	call read_pad
	jr set_moved
; A639h. The way the pad points, into pad_dir. The newest key wins, and when it is let
; go the one before it counts again. Where Snake can only go up and down (expose_side
; set, or crawling) left and right are left out.
read_pad:
	ld c,00fh
	ld a,(in_jungle)
	or a
	jr nz,read_pad_mask
	ld a,(on_swamp)
	or a
	jr nz,read_pad_mask
	ld a,(tile_kind)
	or a
	jr nz,read_pad_mask
	ld a,(expose_side)
	or a
	jr nz,read_pad_up_down
	ld a,(player_state)
	cp act_span
	jr nz,read_pad_mask
read_pad_up_down:
	ld c,003h
read_pad_mask:
	ld a,(input_edge)
	and c
	jr nz,read_pad_new
	ld hl,pad_held
	ld a,(input)
	and c
	ld b,a
	and (hl)
	ld a,b
	jr nz,read_pad_dir
	ld hl,pad_held_before
	ld a,(input)
	and c
	and (hl)
	ld a,b
	jr z,read_pad_dir
	ld a,(hl)
	ld (hl),000h
	jr read_pad_keep
read_pad_new:
	ld a,(pad_held)
	ld (pad_held_before),a
	ld a,(input_edge)
	and c
	ld c,a
	and 001h
	jr nz,read_pad_keep
	ld a,c
	and 002h
	jr nz,read_pad_keep
	ld a,c
	and 004h
	jr nz,read_pad_keep
	ld a,c
	and 008h
read_pad_keep:
	ld (pad_held),a
read_pad_dir:
	ld hl,pad_dir_tab
	call add_hl_a
	ld a,(hl)
	ld (pad_dir),a
	ret
pad_dir_tab:
	defb 000h,001h,002h,000h,003h,000h,000h,000h
	defb 004h,000h,000h,000h,000h,000h,000h,000h
; A6B8h. stopped is 1 while no way is held. Otherwise dir becomes pad_dir.
set_moved:
	ld a,(dir)
	ld (last_dir),a
	ld b,00fh
	ld a,(in_jungle)
	or a
	jr nz,set_moved_mask
	ld a,(on_swamp)
	or a
	jr nz,set_moved_mask
	ld a,(tile_kind)
	or a
	jr nz,set_moved_mask
	ld a,(expose_side)
	or a
	jr nz,set_moved_up_down
	ld a,(player_state)
	cp act_span
	jr nz,set_moved_mask
set_moved_up_down:
	ld b,003h
set_moved_mask:
	ld a,(input)
	and b
	jr nz,set_moved_turn
	inc a
	ld (stopped),a
	ret
set_moved_turn:
	xor a
	ld (stopped),a
	ld a,(pad_dir)
	and a
	ret z
	ld (dir),a
	ret
; A6F9h. The swamp, the jolt of a blow, and while Snake throws his things away the mark
; that blinks every 4 frames.
ground_tick:
	call swamp_tick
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
; A710h. The swamp of the Zanzibar rear. On the hidden path (tile 0, swamp_path_lay)
; he wades. Beside it (tiles 01h to 03h, 06h to 0Fh, and 17h to 2Ah) he sinks: expose
; starts at 10h and falls every 8 frames, with sfx_sinking, and at 0 he is dead, about 120
; frames in all. Back on the path or on firm ground expose is filled up again, so a
; wrong step can be taken back. The other tiles are firm ground.
swamp_tick:
	ld hl,scratch+2
	call no_swamp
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
	jr z,swamp_wade
	cp 001h
	jr z,swamp_sink
	cp 004h
	jr c,swamp_sink
	cp 006h
	jr c,swamp_firm
	cp 010h
	jr c,swamp_sink
	cp 017h
	jr c,swamp_firm
	cp 02bh
	jr nc,swamp_firm
swamp_sink:
	ld a,001h
	ld (on_swamp),a
	ld a,002h
	ld (expose_side),a
	ld a,(expose)
	or a
	ret z
	cp 011h
	jr nc,swamp_sink_start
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
swamp_sink_start:
	ld hl,sink_wait
	ld (hl),001h
	ld a,010h
	ld (expose),a
	jp sfx_sinking
swamp_wade:
	ld a,001h
	ld (on_swamp),a
	ld c,01ah
	ld b,002h
	call store_expose
	ld hl,sink_wait
	ld (hl),001h
	ret
swamp_firm:
	ld bc,0020h
	jp store_expose
; A798h. 1 at HL where there is no swamp. It is on Zanzibar rear screens 02h, 03h and
; 08h, on 04h but for the lower right (Y 8Fh, X 4Eh and up), and on 09h from X 20h and
; above Y A0h.
no_swamp:
	ld (hl),000h
	ld a,(gfx_id)
	or a
	jr nz,no_swamp_yes
	ld a,(pager_index)
	cp zone_zanzibar_rear
	jr nz,no_swamp_yes
	ld a,(screen_id)
	cp 002h
	ret z
	cp 003h
	ret z
	cp 004h
	jr z,no_swamp_04
	cp 008h
	ret z
	cp 009h
	jr nz,no_swamp_yes
	ld a,(pos_y)
	cp 0a0h
	ret nc
	ld a,(pos_x)
	cp 020h
	ret c
no_swamp_yes:
	ld (hl),001h
	ret
no_swamp_04:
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
; (say_what_sound). It goes at once when he does something else.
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
	call z,bank_04_05.say_what_sound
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
	jr z,menu_allowed_car
	ld a,(boss_progress+10)
	inc a
	jr nz,menu_allowed_card3
	ld a,(rec_green)
	or a
	jr nz,menu_allowed_card3
	ld a,(rec_card7)
	or a
	jr z,menu_allowed_no
menu_allowed_card3:
	ld a,(boss_progress+3)
	inc a
	jr nz,menu_allowed_car
	ld a,(rec_red)
	or a
	jr nz,menu_allowed_car
	ld a,(rec_card3)
	or a
	jr z,menu_allowed_no
menu_allowed_car:
	ld a,(elev_step)
	cp 013h
	jr z,menu_allowed_no
	ld a,(elev_slot)
	cp 005h
	jr nz,menu_allowed_state
	ld a,(elev_running)
	or a
	jr nz,menu_allowed_no
menu_allowed_state:
	ld a,(pickup_box_on)
	or a
	ret nz
	ld a,(glider_on)
	or a
	ret nz
	ld a,(truck_ride_on)
	or a
	ret nz
	ld a,(pan_looking)
	or a
	ret nz
	ld a,(paused)
	or a
	ret nz
	ld a,(player_state)
	cp act_pit
	jr z,menu_allowed_no
	cp act_slide
	jr z,menu_allowed_no
	cp act_lighter
	jr z,menu_allowed_yes
	cp act_enter
	jr z,menu_allowed_yes
	cp act_sink
	jr nc,menu_allowed_no
	ld a,(on_swamp)
	or a
	jr z,menu_allowed_yes
	ld a,(expose_side)
	cp 002h
	ccf
	ret
menu_allowed_yes:
	scf
	ret
menu_allowed_no:
	and a
	ret
; AAC8h. A red and white board on the door of elevator 5 once Ultrabox is beaten: it is
; sealed for good. Not while Snake has just ridden in it (elev_slot 5).
elev5_sign_draw:
	ld a,(in_car)
	or a
	ret nz
	ld a,(story_flags+(story_ultrabox_beaten>>3))
	bit 7-(story_ultrabox_beaten&7),a
	ret z
	ld a,(elev_slot)
	cp 005h
	ret z
	call elev5_door_here
	ret nz
	ld de,02888h
	ld bc,00202h
	ld hl,elev5_sign_tower
	jp grid_hmmm2_page_40
; AAE9h. Z on the screens with its door: Tower floor 1 screen 07h, and floor 20 screen
; 03h. Zanzibar B2 screen 23h has other tiles, so it draws the board itself and returns
; NZ.
elev5_door_here:
	ld a,(pager_index)
	cp zone_tower_floor_1
	jr z,elev5_door_floor_1
	cp zone_tower_floor_20
	jr z,elev5_door_floor_20
	cp zone_zanzibar_b2
	ret nz
	ld a,(screen_id)
	cp 023h
	ret nz
	ld de,02888h
	ld bc,00202h
	ld hl,elev5_sign_b2
	call grid_copy
	xor a
	sub 0a0h
	ret
elev5_door_floor_20:
	ld a,(screen_id)
	cp 003h
	ret
elev5_door_floor_1:
	ld a,(screen_id)
	cp 007h
	ret
elev5_sign_tower:
	defb 0f5h,0f6h,0f7h,0f8h
elev5_sign_b2:
	defb 0d5h,0d6h,0d7h,0d8h
; AB21h. Behind the Tower, screen 1. Once Natasha is dead the gate in the fence is gone:
; ground is drawn over it, and the four by four tiles can be walked.
tower_gate_gone:
	ld a,(story_flags+(story_natasha_dead>>3))
	rra
	ret nc
	ld a,(in_truck)
	or a
	ret nz
	ld a,(gfx_id)
	or a
	ret nz
	ld a,(pager_index)
	cp zone_tower_rear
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
	call tower_gate_shadow
	ld hl,050a0h
	ld de,040a0h
; AB6Eh. One 8 by 8 tile, from the page 2 picture to the page shown.
tower_gate_shadow:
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
; AB91h. Copies the status panel to the other page: the column at the right, X C0h from
; Y 60h, and the strip at the bottom, Y C0h.
panel_copy:
	call panel_copy_strip
	ld hl,0c060h
	ld d,074h
	ld e,l
	call panel_copy_rows
	ld hl,000c0h
	ld d,010h
	ld e,l
; ABA3h. D rows from X H, Y L to the same place on the other page (YMMM).
panel_copy_rows:
	ld a,(vram_page)
	and a
	ld a,001h
	jr nz,panel_copy_go
	ld a,004h
panel_copy_go:
	jp ymmm
; ABB0h. The 58h by 10h pixels at X 80h, Y C0h.
panel_copy_strip:
	ld hl,080c0h
	ld d,h
	ld e,l
	ld bc,05810h
	jp hmmm_to_other
; ABBBh. The floor number on the wall of the Tower stairs, 11 to 20. Screens 03h and up
; show 11 plus stair_step, and screen 02h one more.
stair_sign_draw:
	ld a,(pager_index)
	cp zone_tower_stairs
	ret nz
	ld a,(screen_id)
	cp 002h
	ret c
	ld b,004h
	ld de,04840h
	jr z,stair_sign_go
	ld b,000h
	ld d,068h
stair_sign_go:
	ld hl,00100h
	ld (idx0),hl
	ld a,(stair_step)
	add a,a
	add a,a
	add a,b
	ld hl,stair_signs
	call add_hl_a
	ld bc,00202h
stair_sign_row:
	push bc
	push de
stair_sign_tile:
	ld a,(hl)
	call hmmm8b_page2
	inc hl
	ld a,d
	add a,008h
	ld d,a
	dec c
	jr nz,stair_sign_tile
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz stair_sign_row
	ret
; Two digits each, the upper halves and then the lower: 11, 12, and so on to 20.
stair_signs:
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
	cp zone_zanzibar_rear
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
	cp zone_zanzibar_rear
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
	jr z,bubble_step_rest
	dec (ix+bubble.wait)
	ret nz
	inc (ix+bubble.frame)
	ld a,(ix+bubble.frame)
	cp 005h
	jr c,bubble_step_grown
	ld (ix+bubble.frame),000h
	inc (ix+bubble.rest)
	ld a,(ix+bubble.period)
	ld (ix+bubble.wait),a
	jr bubble_step_draw
bubble_step_grown:
	ld (ix+bubble.wait),002h
bubble_step_draw:
	ld a,(ix+bubble.frame)
	ld e,(ix+bubble.pos_y)
	ld d,(ix+bubble.pos_x)
	ld hl,00800h
	rlca
	rlca
	rlca
	or a
	jr z,bubble_step_copy
	add a,0d0h
	ld h,a
	ld l,018h
bubble_step_copy:
	ld a,(vram_page)
	rlca
	rlca
	and 00ch
	or 002h
	ld bc,00808h
	jp hmmm
bubble_step_rest:
	dec (ix+bubble.wait)
	ret nz
	ld (ix+bubble.wait),002h
	dec (ix+bubble.rest)
	ret
; AD5Ah. DISKVE points here while the game uses the disk, so a disk error runs
; disk_err_handler in place of the "Abort, Retry" prompt.
disk_err_ptr:
	defw disk_err_handler
; AD5Ch. A disk error. Puts the game's memory and slots back, and shows a message: write
; protect, not ready, or an I/O error.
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
	jr c,disk_err_protect
	cp 006h
	jr c,disk_err_io
	jr disk_err_not_ready
disk_err_protect:
	ld c,004h
	rrca
	jr nc,disk_err_show
disk_err_not_ready:
	ld c,003h
	jr disk_err_show
disk_err_io:
	ld c,000h
disk_err_show:
	jp disk_err_draw
; AD92h. Nothing calls this entry, so DATATYPEERROR is never shown.
disk_err_type:
	ld c,006h
; AD94h. The disk code in bank 0C jumps here with C = message when a BDOS call fails.
; Swaps the disk work area back, draws the message, and returns through the saved stack.
disk_fail:
	push bc
	call bank_0c.disk_leave
	pop bc
disk_err_draw:
	ld a,c
	ld hl,disk_msgs
	call lookup_word
	call list_lmmm
	ld hl,disk_msg_head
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
; ADD7h. The seven messages, by C, for list_lmmm: X, Y and the text.
disk_msgs:
	defw disk_msg_io,disk_msg_not_found,disk_msg_full,disk_msg_not_ready,disk_msg_protect,disk_msg_files,disk_msg_type
disk_msg_head:
	defb 040h, 08ch
	text "DISK ERROR"
	defb 0ffh
disk_msg_io:
	defb 038h, 09ch
	text "DISK IO ERROR"
	defb 0ffh
disk_msg_not_found:
	defb 038h, 09ch
	text "FILE NOT FOUND"
	defb 0ffh
disk_msg_full:
	defb 048h, 09ch
	text "DISK FULL"
	defb 0ffh
disk_msg_not_ready:
	defb 030h, 09ch
	text "DISK NOT READY"
	defb 0ffh
disk_msg_protect:
	defb 038h, 09ch
	text "WRITE PROTECT"
	defb 0ffh
disk_msg_files:
	defb 038h, 09ch
	text "TOO MANNY FILES"
	defb 0ffh
disk_msg_type:
	defb 038h, 09ch
	text "DATATYPEERROR"
	defb 0ffh
; AE62h. Up and down step continue_row through the three rows, around the ends. Carry
; when a trigger is pressed.
continue_menu_move:
	ld hl,continue_row
	ld a,(input_edge)
	ld b,a
	and 030h
	scf
	ret nz
	ld a,b
	rra
	jr c,continue_menu_up
	rra
	ret nc
	ld a,(hl)
	inc a
	cp 003h
	jr c,continue_menu_put_down
	xor a
continue_menu_put_down:
	ld (hl),a
	jr continue_menu_moved
continue_menu_up:
	ld a,(hl)
	dec a
	cp 0ffh
	jr nz,continue_menu_put_up
	ld a,002h
continue_menu_put_up:
	ld (hl),a
continue_menu_moved:
	call sfx_cursor
; AE89h. Draws the cursor on both pages.
continue_cursor_show:
	xor a
	call continue_cursor_draw
	ld a,001h
; AE8Fh. On page A: wipes the column at X 38h, Y 60h, and draws the cursor beside
; continue_row.
continue_cursor_draw:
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
; AEBBh. The truck doors of this screen, from the zone's list, into truck_doors.
truck_doors_load:
	ld hl,truck_doors
	ld bc,0001fh
	call fill_byte
	ld hl,truck_door_lists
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
; AEFFh. What a radio call does when it ends, by A: sets a story flag, starts a sound,
; or shows the pointer on the radar.
call_mark:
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
; B054h. Miller is on 140.99 from now on. Nothing starts Carrie's script, so this
; never runs (docs/UNUSED.md).
mark_carrie:
	ld hl,story_flags+(story_freq_miller_99>>3)
	set 7-(story_freq_miller_99&7),(hl)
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
; B066h. Silence, screen 5, four clean pages, eight VDP registers, and no sprites.
screen_init:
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
screen_init_regs:
	push bc
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	push hl
	call WRTVDP
	pop hl
	pop bc
	djnz screen_init_regs
	jp sprites_off
; B09Dh. Eight VDP pairs. The first byte is the data and the second is the register.
vdp_regs:
	defb 000h,006h,001h,062h,005h,0efh,006h,01fh
	defb 008h,008h,009h,080h,00bh,001h,013h,0b4h
; B0ADh. Once a frame: the joystick and the keys into input, the function keys into
; func, and the password's keys.
input_poll:
	call password_keys
	call input_read
	call input_store
	call func_read
	ld hl,func
	jr input_store_at
; B0BEh. Stores A at input, and what is newly pressed at input_edge.
input_store:
	ld hl,input
; B0C1h. The same for the pair at HL: the new keys go in the byte before it.
input_store_at:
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
input_read:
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
; B109h. The function keys and their neighbours, SNSMAT rows 6 and 7, as the bits of
; func.
func_read:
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
; B14Eh. What the story remembers when the boss in IX is beaten.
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
; B1DAh. Running Man waits on the Zanzibar rear once story_petro_called is set, until he
; is beaten.
running_man_place:
	ld a,(pager_index)
	cp zone_zanzibar_rear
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
; B1FDh. In the fight with Metal Gear: copies the C0h square from page 0 to page 1,
; where he is then drawn. While the door is shut its six tiles go on top.
metal_gear_ground:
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
metal_gear_ground_door:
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
	djnz metal_gear_ground_door
	ret
; B239h. The walls at the left and the right of the room of the fight, over the whole
; height that scrolls.
metal_gear_walls:
	call clear_scroll
	ld c,0b3h
	ld de,0000h
	call metal_gear_wall
	ld c,0c8h
	ld de,0b800h
; B249h. 20h tiles C, one below the other, from X D.
metal_gear_wall:
	ld b,020h
metal_gear_wall_loop:
	ld a,c
	call blit8_other
	ld a,e
	add a,008h
	ld e,a
	djnz metal_gear_wall_loop
	ret
; B256h. The next point a guard walks to after a noise. From HL (X, Y) the way A, until
; a wall or the noise, kept inside Y 8 to B7h.
look_point:
	call look_point_walk
	ld a,l
	cp 008h
	jr c,look_point_top
	cp 0b7h
	ret c
	ld l,0b7h
	ret
look_point_top:
	ld l,008h
	ret
; B267h. Steps HL by 2 the way A until a wall is ahead, or it is past noise_x or
; noise_y, or at the edge of the screen.
look_point_walk:
	ld hl,look_point_steps
	call lookup_word
	ex de,hl
	ld bc,(noise_y)
look_point_x:
	ld a,d
	and a
	jr z,look_point_y
	call look_point_probe
	push bc
	bit 7,d
	ld b,002h
	jr z,look_point_x_wall
	ld b,001h
look_point_x_wall:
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
	jr c,look_point_x_left
	cp h
	ret c
	jr look_point_x_step
look_point_x_left:
	cp h
	ret nc
look_point_x_step:
	ld a,h
	add a,d
	ld h,a
	jr look_point_x
look_point_y:
	call look_point_probe
	push bc
	bit 7,e
	ld b,008h
	jr z,look_point_y_wall
	ld b,004h
look_point_y_wall:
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
	jr c,look_point_y_up
	cp l
	ret c
	jr look_point_y_step
look_point_y_up:
	cp l
	ret nc
look_point_y_step:
	ld a,l
	add a,e
	ld l,a
	jr look_point_x
; B2C0h. A is the walls around HL (walls_around_at).
look_point_probe:
	push hl
	push de
	push bc
	ld a,h
	ld h,l
	ld l,a
	call bank_04_05.walls_around_at
	ld a,c
	pop bc
	pop de
	pop hl
	ret
; B2CEh. Up, down, left, right by the bit that lowest_bit found. The low byte steps Y and
; the high byte X.
look_point_steps:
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
; B40Ch. One word per area_music value. area_song_list walks the list for the theme to resume.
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
; B532h. Z on four screens where an alert is over as soon as Snake enters: Zanzibar 4F
; 05h, the Zanzibar rear 08h, the Tower rear 0Bh, and Tower floor 10 07h.
alert_ends_here:
	ld a,(phase)
	and a
	jr z,alert_ends_no
	ld b,004h
	ld de,alert_end_screens
alert_ends_loop:
	ld h,d
	ld l,e
	ld a,(pager_index)
	cp (hl)
	jr nz,alert_ends_next
	inc hl
	ld a,(screen_id)
	cp (hl)
	ret z
alert_ends_next:
	inc de
	inc de
	djnz alert_ends_loop
alert_ends_no:
	or 001h
	ret
; B552h. Zone and screen.
alert_end_screens:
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
	call bank_04_05.place_test_keep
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
; B592h. Sets a guard walking the way A: 0 up, 1 down, 2 left, 3 right. The speed is
; walk_speeds by guard.speed, walk_speed_search in phase 1, and walk_speed_alert in
; phases 2 and 3. With a speed of 3 or more any kind but kind_guard_green stands still,
; looking down, or right on Tower floor 10.
guard_walk:
	ld c,a
	ld a,(phase)
	ld de,walk_speed_search
	dec a
	jr z,guard_walk_go
	ld de,walk_speed_alert
	dec a
	jr z,guard_walk_go
	dec a
	jr z,guard_walk_go
	ld a,(ix+guard.speed)
	ld b,a
	cp 003h
	jr c,guard_walk_speed
	ld a,(ix+actor.kind)
	cp 003h
	jr z,guard_walk_beret
	xor a
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos0),a
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.dpos1),a
	ld a,(pager_index)
	cp zone_tower_floor_10
	ld c,001h
	jr nz,guard_walk_frame
	ld c,003h
	jr guard_walk_frame
guard_walk_beret:
	ld a,b
guard_walk_speed:
	add a,a
	add a,a
	add a,a
	add a,a
	ld de,walk_speeds
	call add_de_a
guard_walk_go:
	call bank_04_05.dpos_load
guard_walk_frame:
	ld a,c
	add a,a
	ld (ix+actor.frame),a
	ret
; B5E2h. Turns him to the next of the 12 pictures on the way round.
guard_turn_step:
	ld a,(ix+actor.frame)
	ld hl,turn_order_of
	call lookup_byte
	inc a
	cp 00ch
	jr c,guard_turn_put
	xor a
guard_turn_put:
	ld hl,turn_order
	call lookup_byte
	ld (ix+actor.frame),a
	ret
; B5FBh. A blow, but he is not dead. Keeps what he was doing and starts state 8 for 3Ch
; frames.
guard_reel:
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
; B626h. State 8: he shakes on the spot, except kind 0Bh. After that he carries on at
; once in an alert, or else goes to state 9 and looks round for 48h.
guard_reel_tick:
	dec (ix+actor.wait)
	jr z,guard_reel_end
	ld a,(ix+actor.kind)
	cp 00bh
	ret z
	ld a,(ix+actor.wait)
	rra
	ld b,000h
	jr nc,guard_reel_frame
	rra
	ld b,008h
	jr c,guard_reel_frame
	inc b
guard_reel_frame:
	ld a,(ix+guard.kept_frame)
	and 006h
	add a,b
	ld (ix+actor.frame),a
	or 001h
	ret
guard_reel_end:
	ld a,(phase)
	cp phase_alert
	jp nc,bank_04_05.guard_reel_over
	ld (ix+actor.timer),048h
	inc (ix+actor.state)
	ret
; The Y and X speed, two words, for up, down, left and right. Three sets for guard.speed
; 0 to 2: 1.5, 1.75 and 2.25 pixels.
walk_speeds:
	defb 080h,0feh,000h,000h,080h,001h,000h,000h,000h,000h,080h,0feh,000h,000h,080h,001h
	defb 040h,0feh,000h,000h,0c0h,001h,000h,000h,000h,000h,040h,0feh,000h,000h,0c0h,001h
	defb 0c0h,0fdh,000h,000h,040h,002h,000h,000h,000h,000h,0c0h,0fdh,000h,000h,040h,002h
; 2.75 pixels.
walk_speed_search:
	defb 040h,0fdh,000h,000h,0c0h,002h,000h,000h,000h,000h,040h,0fdh,000h,000h,0c0h,002h
; 3.5 pixels. The set after it, 4.75, is guard.speed 5, which only the green beret has.
walk_speed_alert:
	defb 080h,0fch,000h,000h,080h,003h,000h,000h,000h,000h,080h,0fch,000h,000h,080h,003h
	defb 040h,0fbh,000h,000h,0c0h,004h,000h,000h,000h,000h,040h,0fbh,000h,000h,0c0h,004h
; The place of a picture in the turn.
turn_order_of:
	defb 000h,000h,006h,006h,009h,009h,003h,003h,00fh,001h,005h,007h,008h,00ah,002h,004h
; The 12 pictures on the way round.
turn_order:
	defb 000h,009h,00eh,006h,00fh,00ah,002h,00bh,00ch,004h,00dh,008h
; For each zone the screens that have pins: the screen and an index into screen_pins.
; FFh ends it.
zone_pins:
	defw zone_pins_00,zone_pins_01,zone_pins_02,zone_pins_03,zone_pins_04,zone_pins_05,zone_pins_06,zone_pins_07
	defw zone_pins_08,zone_pins_09,zone_pins_0a,zone_pins_0b,zone_pins_0c,zone_pins_0d,zone_pins_0e,zone_pins_0e
	defw zone_pins_0e,zone_pins_11,zone_pins_12,zone_pins_13
; B6FFh. The pins inside the trucks, by in_truck, from 1.
near_pins:
	defw near_pins_01,near_pins_02,near_pins_03,near_pins_04
	defw near_pins_05,near_pins_06,near_pins_07,near_pins_08,near_pins_09,near_pins_0a,near_pins_0b,near_pins_0c
	defw near_pins_0d
; B719h. The pins in the rooms, by gfx_id, from 1. The cell comes first in each record.
room_pins:
	defw room_pins_01,room_pins_02,room_pins_03,room_pins_04,room_pins_05,room_pins_06,room_pins_07
	defw room_pins_08,room_pins_09,room_pins_0a,room_pins_0b,room_pins_0c,room_pins_0d,room_pins_0e,room_pins_0f
	defw room_pins_0f,room_pins_11,room_pins_12,room_pins_13,room_pins_13,room_pins_13,room_pins_13,room_pins_17
	defw room_pins_18,room_pins_19,room_pins_1a,room_pins_1b,room_pins_1c,room_pins_1d,room_pins_1e,room_pins_1f
	defw room_pins_20,room_pins_21,room_pins_22,room_pins_23,room_pins_24,room_pins_25,room_pins_26,room_pins_27
	defw room_pins_28,room_pins_29,room_pins_2a,room_pins_2a,room_pins_2c,room_pins_2d,room_pins_2d,room_pins_2d
	defw room_pins_2d,room_pins_31,room_pins_32,room_pins_33,room_pins_34,room_pins_35,room_pins_36,room_pins_36
	defw room_pins_38,room_pins_39,room_pins_3a,room_pins_3a,room_pins_3a,room_pins_3a,room_pins_3a,room_pins_3a
	defw room_pins_3a,room_pins_3a,room_pins_3a,room_pins_3a,room_pins_3a
zone_pins_00:
	defb 00ah,012h,0ffh
zone_pins_01:
	defb 004h,015h,0ffh
zone_pins_02:
	defb 000h,016h,008h,024h,0ffh
zone_pins_03:
	defb 000h,01eh,005h,000h,00eh,001h,010h,002h,011h,003h,012h,004h
zone_pins_04:
	defb 0ffh
zone_pins_05:
	defb 000h,013h,003h,014h,0ffh
zone_pins_06:
	defb 021h,008h,0ffh
zone_pins_07:
	defb 013h,020h,0ffh
zone_pins_08:
	defb 001h,009h,0ffh
zone_pins_09:
	defb 004h,005h,0ffh
zone_pins_0a:
	defb 00ch,007h,011h,006h,008h,00ah,018h,00fh,016h,010h,010h,017h,00bh,018h,0ffh
zone_pins_0b:
	defb 003h,01ch,005h,01bh,0ffh
zone_pins_0c:
	defb 0ffh
zone_pins_0d:
	defb 005h,01dh
zone_pins_0e:
	defb 0ffh
zone_pins_11:
	defb 000h,023h,0ffh
zone_pins_12:
	defb 000h,00ch,004h,00dh,007h,021h,009h,00eh,00bh,022h,011h,019h
zone_pins_13:
	defb 0ffh
; The pins of a screen: kind, a bit in pin_flags (80h set in the kind) or in pins_taken,
; Y, and X. FFh ends the list. With 40h in the kind draw_pins leaves the pin out: it
; is hidden under a desk, a truck or a shelf, or in the jungle, and he finds it by
; crawling there.
screen_pins:
	defw screen_pins_00,screen_pins_01,screen_pins_02,screen_pins_03,screen_pins_04,screen_pins_05,screen_pins_06,screen_pins_07
	defw screen_pins_08,screen_pins_09,screen_pins_0a,screen_pins_0b,screen_pins_0c,screen_pins_0d,screen_pins_0e,screen_pins_0f
	defw screen_pins_10,screen_pins_11,screen_pins_11,screen_pins_13,screen_pins_14,screen_pins_15,screen_pins_16,screen_pins_17
	defw screen_pins_18,screen_pins_19,screen_pins_1a,screen_pins_1b,screen_pins_1c,screen_pins_1d,screen_pins_1e,screen_pins_1f
	defw screen_pins_20,screen_pins_21,screen_pins_22,screen_pins_23,screen_pins_24
screen_pins_00:
	defb pin_ammo|040h, 000h, 0b0h, 068h
	defb 0ffh
screen_pins_01:
	defb pin_mouse, 007h, 063h, 029h
	defb 0ffh
screen_pins_02:
	defb pin_night|080h, 002h, 030h, 030h
	defb 0ffh
screen_pins_03:
	defb pin_mouse, 008h, 053h, 029h
	defb 0ffh
screen_pins_04:
	defb pin_ration1|040h, 001h, 028h, 028h
	defb 0ffh
screen_pins_05:
	defb pin_ration2, 000h, 080h, 08ah
	defb 0ffh
screen_pins_06:
	defb pin_card9|0c0h, 008h, 050h, 0a2h
	defb 0ffh
screen_pins_07:
	defb pin_ammo|040h, 000h, 0b0h, 0a2h
	defb 0ffh
screen_pins_08:
	defb pin_ration1, 000h, 02eh, 02eh
	defb 0ffh
screen_pins_09:
	defb pin_ammo, 000h, 028h, 08eh
	defb 0ffh
screen_pins_0a:
	defb pin_ration2|040h, 001h, 040h, 03eh
	defb pin_plastic|040h, 002h, 040h, 080h
	defb 0ffh
screen_pins_0b:
	defb 0ffh
screen_pins_0c:
	defb pin_ration2|040h, 000h, 050h, 02ah
	defb pin_ration2, 001h, 060h, 088h
	defb pin_ammo, 002h, 080h, 078h
	defb pin_ammo, 003h, 08eh, 058h
	defb 0ffh
screen_pins_0d:
	defb pin_grenade, 004h, 080h, 080h
	defb pin_grenade, 005h, 040h, 070h
	defb pin_grenade, 008h, 058h, 070h
	defb 0ffh
screen_pins_0e:
	defb pin_ration1, 006h, 024h, 026h
	defb 0ffh
screen_pins_0f:
	defb pin_ration1, 003h, 04eh, 08eh
	defb 0ffh
screen_pins_10:
	defb pin_ration1, 004h, 020h, 01ch
	defb 0ffh
screen_pins_11:
	defb pin_ammo, 000h, 084h, 02eh
	defb 0ffh
screen_pins_13:
	defb pin_ammo, 000h, 0a8h, 010h
	defb 0ffh
screen_pins_14:
	defb pin_ammo, 001h, 02eh, 010h
	defb 0ffh
screen_pins_15:
	defb pin_ammo, 001h, 0a8h, 0a4h
	defb 0ffh
screen_pins_16:
	defb pin_ammo, 000h, 07eh, 02ch
	defb 0ffh
screen_pins_17:
	defb pin_ammo|040h, 005h, 088h, 040h
	defb 0ffh
screen_pins_18:
	defb pin_grenade|040h, 006h, 090h, 014h
	defb 0ffh
screen_pins_19:
	defb pin_ration1, 007h, 02ah, 048h
	defb 0ffh
screen_pins_1a:
	defb 0ffh
screen_pins_1b:
	defb pin_ration2|040h, 000h, 06ah, 058h
	defb 0ffh
screen_pins_1c:
	defb pin_ration3|040h, 001h, 088h, 0a6h
	defb 0ffh
screen_pins_1d:
	defb pin_ration2, 003h, 0a0h, 010h
	defb 0ffh
screen_pins_1e:
	defb pin_ration1|040h, 006h, 056h, 082h
	defb 0ffh
; No screen has this list (docs/UNUSED.md).
screen_pins_1f:
	defb pin_mine|040h, 002h, 06fh, 052h
	defb 0ffh
screen_pins_20:
	defb pin_ammo|040h, 003h, 07eh, 08ah
	defb 0ffh
screen_pins_21:
	defb pin_ration1, 009h, 080h, 090h
	defb 0ffh
screen_pins_22:
	defb pin_ration1, 00ah, 036h, 044h
	defb 0ffh
screen_pins_23:
	defb pin_ration1, 000h, 090h, 050h
	defb 0ffh
screen_pins_24:
	defb pin_ration2, 001h, 030h, 080h
	defb 0ffh
near_pins_01:
	defb pin_ration1, 001h, 050h, 058h
	defb 0ffh
near_pins_02:
	defb pin_handgun|080h, 000h, 050h, 050h
	defb 0ffh
near_pins_03:
	defb pin_ammo, 000h, 050h, 04ah
	defb pin_ammo, 001h, 080h, 070h
	defb 0ffh
near_pins_04:
	defb pin_ration1, 004h, 050h, 058h
	defb 0ffh
near_pins_05:
	defb pin_cardboard|080h, 013h, 050h, 058h
	defb 0ffh
near_pins_06:
	defb pin_mine, 00ah, 050h, 046h
	defb pin_mine, 00bh, 070h, 05ah
	defb pin_mine, 00ch, 050h, 076h
	defb 0ffh
near_pins_07:
	defb pin_remote, 00dh, 050h, 054h
	defb pin_gas, 00eh, 050h, 074h
	defb 0ffh
near_pins_08:
	defb pin_ammo, 00fh, 050h, 054h
	defb pin_ammo, 010h, 050h, 074h
	defb pin_ammo, 011h, 068h, 060h
	defb 0ffh
near_pins_09:
	defb pin_grenade, 012h, 050h, 046h
	defb pin_grenade, 013h, 070h, 05ah
	defb 0ffh
near_pins_0a:
	defb pin_plastic, 014h, 050h, 046h
	defb pin_ration1, 015h, 070h, 05ah
	defb 0ffh
near_pins_0b:
	defb pin_ammo, 016h, 050h, 046h
	defb pin_ammo, 017h, 070h, 05ah
	defb pin_ammo, 01bh, 060h, 050h
	defb pin_ammo, 01ch, 080h, 06ah
	defb 0ffh
near_pins_0c:
	defb pin_grenade, 018h, 050h, 046h
	defb pin_gas, 019h, 070h, 05ah
	defb pin_ration1, 01dh, 080h, 070h
	defb 0ffh
near_pins_0d:
	defb pin_ration3, 01ah, 050h, 05eh
	defb 0ffh
room_pins_01:
	defb 017h, pin_stinger|080h, 009h, 058h, 058h
room_pins_02:
	defb 0ffh
room_pins_03:
	defb 017h, pin_glider|080h, 00ah, 058h, 058h
	defb 0ffh
room_pins_04:
	defb 016h, pin_blue|080h, 00bh, 058h, 058h
	defb 017h, pin_red|080h, 00ch, 058h, 058h
	defb 018h, pin_green|080h, 00dh, 058h, 058h
	defb 0ffh
room_pins_05:
	defb 017h, pin_suppressor|080h, 007h, 058h, 058h
	defb 0ffh
room_pins_06:
	defb 017h, pin_card1|080h, 006h, 058h, 058h
	defb 027h, pin_binoculars|080h, 003h, 058h, 058h
	defb 0ffh
room_pins_07:
	defb 017h, pin_mine, 002h, 058h, 058h
	defb 0ffh
room_pins_08:
	defb 017h, pin_remote, 003h, 058h, 058h
room_pins_09:
	defb 0ffh
room_pins_0a:
	defb 017h, pin_ration3, 004h, 058h, 058h
	defb 0ffh
room_pins_0b:
	defb 017h, pin_gas, 005h, 058h, 058h
room_pins_0c:
	defb 0ffh
room_pins_0d:
	defb 017h, pin_mask|080h, 004h, 068h, 058h
	defb 0ffh
room_pins_0e:
	defb 017h, pin_detector|080h, 00eh, 068h, 058h
room_pins_0f:
	defb 0ffh
room_pins_11:
	defb 017h, pin_ration2, 000h, 04eh, 050h
	defb 017h, pin_ration3, 001h, 06ah, 068h
	defb 0ffh
room_pins_12:
	defb 017h, pin_medicine|080h, 00fh, 048h, 058h
room_pins_13:
	defb 0ffh
room_pins_17:
	defb 017h, pin_tape|080h, 010h, 068h, 058h
	defb 0ffh
room_pins_18:
	defb 017h, pin_bucket|080h, 005h, 08eh, 00ch
	defb 0ffh
room_pins_19:
	defb 017h, pin_plastic, 002h, 050h, 058h
	defb 017h, pin_plastic, 003h, 070h, 040h
	defb 0ffh
room_pins_1a:
	defb 017h, pin_ammo, 004h, 050h, 058h
	defb 017h, pin_ammo, 005h, 070h, 040h
	defb 017h, pin_ammo, 006h, 070h, 080h
	defb 0ffh
room_pins_1b:
	defb 017h, pin_smg|080h, 011h, 050h, 050h
	defb 0ffh
room_pins_1c:
	defb 017h, pin_grenade, 007h, 063h, 036h
	defb 017h, pin_grenade, 008h, 054h, 080h
	defb 0ffh
room_pins_1d:
	defb 017h, pin_mouse, 009h, 050h, 058h
	defb 017h, pin_oxygen|080h, 01fh, 074h, 078h
	defb 0ffh
room_pins_1e:
	defb 017h, pin_remote, 00ah, 050h, 058h
	defb 017h, pin_remote, 00bh, 070h, 078h
	defb 0ffh
room_pins_1f:
	defb 017h, pin_ammo, 00ch, 046h, 040h
	defb 017h, pin_stinger, 00dh, 05ah, 060h
	defb 017h, pin_ammo, 00eh, 046h, 080h
	defb 0ffh
room_pins_20:
	defb 017h, pin_gas, 00fh, 060h, 050h
	defb 017h, pin_gas, 010h, 080h, 040h
	defb 0ffh
room_pins_21:
	defb 017h, pin_camo, 011h, 064h, 054h
	defb 0ffh
room_pins_22:
	defb 017h, pin_handgun|080h, 000h, 060h, 054h
	defb 0ffh
room_pins_23:
	defb 017h, pin_ammo, 012h, 070h, 034h
	defb 017h, pin_ammo, 013h, 070h, 074h
	defb 017h, pin_ammo, 014h, 080h, 058h
	defb 0ffh
room_pins_24:
	defb 017h, pin_armor|080h, 012h, 040h, 058h
	defb 0ffh
room_pins_25:
	defb 017h, pin_grenade, 015h, 054h, 044h
	defb 017h, pin_grenade, 016h, 060h, 076h
	defb 0ffh
room_pins_26:
	defb 0ffh
room_pins_27:
	defb 017h, pin_plastic, 001h, 060h, 044h
	defb 017h, pin_plastic, 002h, 07ah, 080h
	defb 0ffh
room_pins_28:
	defb 017h, pin_ammo, 003h, 064h, 044h
	defb 017h, pin_ammo, 004h, 064h, 070h
	defb 0ffh
room_pins_29:
	defb 0ffh
room_pins_2a:
	defb 0ffh
room_pins_2c:
	defb 017h, pin_ammo, 007h, 044h, 040h
	defb 017h, pin_grenade, 008h, 060h, 060h
	defb 017h, pin_plastic, 009h, 080h, 080h
	defb 0ffh
room_pins_2d:
	defb 0ffh
room_pins_31:
	defb 026h, pin_owl_egg|080h, 014h, 070h, 05ch
	defb 028h, pin_snake_egg|080h, 015h, 070h, 05ch
	defb 0ffh
room_pins_32:
	defb 0ffh
room_pins_33:
	defb 017h, pin_grenade, 000h, 064h, 044h
	defb 017h, pin_grenade, 001h, 064h, 070h
	defb 017h, pin_grenade, 005h, 078h, 048h
	defb 0ffh
room_pins_34:
	defb 017h, pin_ration2, 002h, 080h, 040h
	defb 017h, pin_plastic, 003h, 054h, 044h
	defb 017h, pin_ammo, 004h, 064h, 080h
	defb 0ffh
room_pins_35:
	defb 017h, pin_ammo, 000h, 060h, 038h
	defb 017h, pin_ammo, 001h, 064h, 080h
	defb 017h, pin_ammo, 002h, 054h, 058h
	defb 0ffh
room_pins_36:
	defb 0ffh
room_pins_38:
	defb 017h, pin_card3|0c0h, 017h, 020h, 046h
	defb 017h, pin_card6|080h, 018h, 034h, 08ch
	defb 017h, pin_spray|080h, 019h, 084h, 038h
	defb 017h, pin_card1|080h, 01ah, 090h, 080h
	defb 018h, pin_card5|080h, 01bh, 040h, 040h
	defb 018h, pin_card2|080h, 01ch, 040h, 06ch
	defb 018h, pin_card4|080h, 01dh, 084h, 020h
	defb 018h, pin_lighter|080h, 01eh, 084h, 09eh
	defb 0ffh
room_pins_39:
	defb 027h, pin_cartridge|080h, 016h, 030h, 05eh
room_pins_3a:
	defb 0ffh
; BB03h. The tower stairs. 5-byte records: stair_step and screen in one byte, then the pin. FFh ends the list.
stair_pins:
	defb 051h, pin_ammo, 000h, 078h, 08ch
	defb 051h, pin_ammo, 001h, 070h, 068h
	defb 080h, pin_ammo, 002h, 078h, 048h
	defb 0ffh
; The truck doors of each zone: screen, in_truck, Y, and X.
truck_door_lists:
	defw truck_doors_00,truck_doors_01,truck_doors_01,truck_doors_01,truck_doors_01,truck_doors_01,truck_doors_01,truck_doors_07
	defw truck_doors_08,truck_doors_09,truck_doors_0a,truck_doors_0b,truck_doors_0b,truck_doors_0b,truck_doors_0b,truck_doors_0b
	defw truck_doors_0b,truck_doors_0b,truck_doors_0b,truck_doors_0b,truck_doors_0b
truck_doors_00:
	defb 003h,001h,078h,048h,009h,002h,098h,0a0h
truck_doors_01:
	defb 0ffh
truck_doors_07:
	defb 00eh,003h,068h,018h,00eh,004h,020h,098h
truck_doors_08:
	defb 0ffh
truck_doors_09:
	defb 002h,005h,0a8h,048h,0ffh
truck_doors_0a:
	defb 000h,006h,088h,028h,001h,007h,050h,028h,001h,008h,050h,048h,001h,009h,050h,068h
	defb 001h,00ah,050h,088h,008h,00bh,068h,038h,008h,00ch,068h,078h,00ah,00dh,088h,068h
	defb 0ffh
truck_doors_0b:
	defb 0ffh
; The water of Zanzibar B2: screen, Y from and to, X from and to, and the way it pushes
; (1 up, 2 down, 3 left, 4 right). The screens are in order, and FFh ends the list.
water_currents:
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
; The picture of the ground that sinks, by the high nibble of the flag byte in
; sink_grids: rows, columns, and the tiles.
sink_tiles:
	defw sink_tiles_01,sink_tiles_01,sink_tiles_2,sink_tiles_3,sink_tiles_4,sink_tiles_5
sink_tiles_01:
	defb 004h,004h,041h,042h,043h,044h,045h,040h,040h,046h,045h,040h,040h,046h,000h,047h
	defb 048h,000h
sink_tiles_2:
	defb 003h,004h,041h,042h,043h,044h,045h,040h,040h,046h,000h,047h,048h,000h
sink_tiles_3:
	defb 004h,005h,049h,04ah,04ah,04bh,04ch,045h,040h,040h,040h,046h,045h,040h,040h,040h
	defb 046h,000h,047h,040h,048h,000h
sink_tiles_4:
	defb 004h,004h,049h,04ah,04bh,04ch,045h,040h,040h,046h,045h,040h,040h,046h,000h,047h
	defb 048h,000h
sink_tiles_5:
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
; ride stores (40h, 90h), which is inside this box, and act_box then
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
; From Snake to the mouth of his gun, Y and X for each dir.
muzzle_off:
	defb 0e3h,0feh,0f8h,0feh,0e9h,0f9h,0e9h,005h
; The same for what he throws.
thrown_off:
	defb 0e4h,002h,0dch,0f7h,0dch,002h,0dch,0fah
; BEBCh. dy, dx pairs per dir, for the robot mouse.
mouse_off:
	defb 000h,0f8h,000h,000h,000h,008h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,008h
; BECCh. dy, dx pairs per dir, for the remote missile (copy4_dir and shot_speed_set).
remote_off:
	defb 000h,0f8h,000h,000h,000h,008h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,008h
; BEDCh. The same, for the handgun shot.
handgun_off:
	defb 000h,0f8h,000h,000h,000h,008h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,008h
; Two bits a step, which picture of the eyes. eye_frame adds 10h steps a portrait.
eye_frames:
	defb 040h,000h,000h,011h,000h,000h,000h,000h,014h,000h,000h,000h,014h,0a8h,000h,000h
	defb 000h,000h,000h,000h,014h,000h,000h,000h,000h,000h,004h,000h,000h,010h,000h,000h
	defb 028h,000h,010h,000h,000h,010h,000h,000h,010h,000h,000h,010h,001h,000h,004h,000h
	defb 000h,040h,000h,001h,001h,0a0h,000h,004h,000h,000h,010h,000h,004h,000h,068h,001h
	defb 000h,010h,000h,004h
; Natasha's while she dies.
natasha_eye_frames:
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
