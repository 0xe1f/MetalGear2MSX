; Menu state at D700h. The scene code in bank 0D uses the same bytes for its own state, so these names stay in this bank.
menu_block:          equ 0d700h  ; copied from weapon_menu_init or equip_menu_init, 0Bh and 8 bytes
menu_open:           equ 0d701h  ; 1 once weapon_menu_open or equip_menu_open has built the menu, cleared by menu_close
menu_row:            equ 0d702h  ; cursor row, 0 to 6
menu_col:            equ 0d703h  ; cursor column, 0 to 1 in the weapon menu and 0 to 4 in the equipment menu
menu_item:           equ 0d704h  ; id of the item under the cursor, 0 for an empty cell
menu_cells:          equ 0d705h  ; cells filled so far while the menu is drawn
menu_done:           equ 0d706h  ; 0 while the menu is open, 1 once menu_close has run
menu_move:           equ 0d707h  ; last cursor move: 1 up, 2 down, 3 left, 4 right, 0 none
menu_id:             equ 0d708h  ; id of the record being drawn, counted from 1
item7_option:        equ 0d70ah  ; 0 or 1, the option shown for weapon 7
weapon_cursor:       equ 0d70bh  ; saved menu_row and menu_col of the weapon menu
equip_cursor:        equ 0d70dh  ; saved menu_row and menu_col of the equipment menu
owned_list:          equ 0d710h  ; one id per cell, column by column, 23h bytes
; A000h. Clears E1D5h. A nonzero near_id sets pic_variant to 1 and a nonzero in_car sets it to 2. Otherwise it sets variant_wait_count to F0h and looks the room up in variant_rooms: a hit stores the third byte at variant_kind and returns, a miss stores 2 at variant_kind and sets pic_variant to 1.
variant_select:
	xor a
	ld (0e1d5h),a
	ld a,(near_id)
	or a
	jr nz,variant_pic_1
	ld a,(in_car)
	or a
	jr nz,variant_pic_2
	ld hl,variant_wait_count
	ld (hl),0f0h
	ld hl,variant_rooms
variant_scan:
	push hl
	ld a,(hl)
	cp 0ffh
	jr z,variant_default
	ld a,(pager_index)
	cp (hl)
	jr nz,variant_next
	inc hl
	ld a,(hl)
	cp 039h
	ld a,(gfx_id)
	jr z,variant_match_screen
	ld a,(screen_id)
variant_match_screen:
	cp (hl)
	jr nz,variant_next
	inc hl
	ld a,(hl)
	ld (variant_kind),a
	pop hl
	ret
variant_next:
	pop hl
	ld a,003h
	call add_hl_a
	jr variant_scan
variant_default:
	pop hl
	ld a,002h
	ld (variant_kind),a
variant_pic_1:
	ld hl,pic_variant
	ld (hl),001h
	ret
variant_pic_2:
	ld hl,pic_variant
	ld (hl),002h
	ret
; A054h. Records of (pager_index, screen_id, variant_kind). A second byte of 39h compares gfx_id with 39h instead. FFh ends.
variant_rooms:
	defb 00eh,004h,001h
	defb 00eh,005h,001h
	defb 013h,039h,001h
	defb 012h,008h,001h
	defb 001h,008h,001h
	defb 00dh,005h,000h
	defb 0ffh
; A067h. Returns when near_id, in_car or DFF8h is set. Dispatches variant_kind through jt_variant.
variant_tick:
	ld a,(near_id)
	or a
	ret nz
	ld a,(in_car)
	or a
	ret nz
	ld a,(0dff8h)
	or a
	ret nz
	ld a,(variant_kind)
	call dispatch_a

jt_variant_start:
	defw variant_script
	defw variant_two
	defw variant_random
jt_variant_end:
; A082h. Sets pic_variant to 2.
variant_two:
	ld hl,pic_variant
	ld (hl),002h
	ret
; A088h. Dispatches variant_count through jt_variant_script.
variant_script:
	ld a,(variant_count)
	call dispatch_a

jt_variant_script_start:
	defw variant_start
	defw variant_wait
	defw variant_mark
jt_variant_script_end:
; A094h. Sets pic_variant to 2, adds 1 to variant_count and sets variant_wait_count to FFh.
variant_start:
	ld hl,pic_variant
	ld (hl),002h
	ld hl,variant_count
	inc (hl)
	inc hl
	ld (hl),0ffh
	ret
; A0A1h. Counts variant_wait_count down. At 0 it adds 1 to variant_count and sets pic_variant to 1.
variant_wait:
	ld hl,variant_wait_count
	dec (hl)
	ret nz
	ld hl,variant_count
	inc (hl)
	ld hl,pic_variant
	ld (hl),001h
	ret
; A0B0h. Returns unless the cigarettes are equipped. Then sets E1D5h.
variant_mark:
	ld a,(equipped_item)
	dec a                         ; cigarettes
	ret nz
	ld hl,0e1d5h
	ld (hl),001h
	ret
; A0BBh. Counts variant_wait_count down. At 0 it reloads F0h and sets pic_variant to a random value from 1 to 4 made from tick and R.
variant_random:
	ld hl,variant_wait_count
	dec (hl)
	ret nz
	ld (hl),0f0h
	ld a,(tick)
	rra
	rra
	ld b,a
	ld a,r
	xor b
	rlca
	and 003h
	inc a
	ld (pic_variant),a
	ret
; A0D3h. Calls room_init_9b. When frozen is clear it falls into room_init_8e.
room_init:
	call room_init_9b
	ld a,(frozen)
	or a
	ret nz
; A0DBh. Clears climate. Pager 4 screen 9 is the sauna and stores climate_heat.
; gfx_id 11h is the freezer: it stores climate_freeze, sets frozen, and
; draws the frozen ration icon. Either room stores 40h at brooch_step_wait.
room_init_8e:
	ld hl,climate
	ld (hl),000h
	ld a,(pager_index)
	cp 004h
	ret nz
	ld b,climate_heat
	ld a,(screen_id)
	cp 009h
	jr z,room_init_8e_set
	ld a,(gfx_id)
	cp 011h
	ret nz
	dec b                         ; climate_freeze
	ld a,001h
	ld (frozen),a
	push bc
	call start_timer_b7
	push hl
	ld hl,090a0h
	call icon_restore
	pop hl
	pop bc
room_init_8e_set:
	ld (hl),b
	ld a,040h
	ld (brooch_step_wait),a
	ret
; A10Fh. Clears in_jungle. On pager 0Ah only: screens 10h, 11h, 0Bh and 0Ch store 1 there. Otherwise cell0 of 3 or 6 stores 0 at expose_side and 20h at expose.
room_init_9b:
	ld hl,in_jungle
	ld (hl),000h
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(screen_id)
	cp 010h
	jr z,room_init_9b_one
	cp 011h
	jr z,room_init_9b_one
	cp 00bh
	jr z,room_init_9b_one
	cp 00ch
	jr z,room_init_9b_one
	ld a,(cell0)
	cp 003h
	jr z,room_init_cb28
	cp 006h
	ret nz
room_init_cb28:
	ld hl,expose_side
	ld (hl),000h
	inc l
	ld (hl),020h
	ret
room_init_9b_one:
	ld (hl),001h
	ret
; A143h. Returns when story_cold_cured is set, story_bridge_reached is clear, tile_kind is 0 or cold_on is set. Otherwise it sets cold_on and story_cold_caught and stores 1000h at sneeze_wait.
cold_catch:
	ld a,(story_flags+(story_cold_cured>>3))
	and 080h>>(story_cold_cured&7)
	ret nz
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	ret z
	ld a,(tile_kind)
	or a
	ret z
	ld hl,cold_on
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	ld hl,story_flags+(story_cold_caught>>3)
	set 7-(story_cold_caught&7),(hl)
	ld hl,01000h
	ld (sneeze_wait),hl
	ret
; A168h. Stores 1000h at thaw_timer.
start_timer_b7:
	ld de,01000h
	ld (thaw_timer),de
	ret
; A170h. The freezer restarts thaw_timer. Otherwise a frozen ration counts that
; word down, and the sauna clears it at once. At 0 it clears frozen, calls
; room_init_8e and falls into icon_restore with the thawed icon.
tick_timer_b7:
	ld a,(gfx_id)
	cp 011h
	jr z,start_timer_b7
	ld a,(frozen)
	or a
	ret z
	ld a,(pager_index)
	cp 004h
	jr nz,timer_b7_count
	ld a,(screen_id)
	cp 009h
	jr z,timer_b7_done
timer_b7_count:
	ld hl,(thaw_timer)
	dec hl
	ld (thaw_timer),hl
	ld a,h
	or l
	ret nz
timer_b7_done:
	xor a
	ld (frozen),a
	call room_init_8e
	ld hl,080a0h
; A19Eh. Returns unless a ration is equipped. Calls hud_equip_erase, then copies a 10h by 10h block from HL to D8A4h with lmmm, taking the page from vram_page.
icon_restore:
	ld a,(equipped_item)
	cp equip_ration1
	ret c
	cp equip_empty35
	ret nc
	push hl
	ld hl,0d8a4h
	call hud_slot_clear
	pop hl
	ld de,0d8a4h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	ld bc,01010h
	jp lmmm
; A1C1h. Sets snake_egg_state to 1, snake_egg_wait to 0200h, and story_has_snake_egg.
timer_7b_start:
	ld hl,snake_egg_state
	ld (hl),001h
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),002h
	ld hl,story_flags+(story_has_snake_egg>>3)
	set 7-(story_has_snake_egg&7),(hl)
	ret
; A1D2h. Returns when snake_egg_state is 0 or 3. State 1 counts the word snake_egg_wait down, then moves to state 2 with 0200h. State 2 counts it down, then moves to state 3, calls icon_0e_draw and jumps to path_begin.
timer_7b_tick:
	ld a,(snake_egg_state)
	or a
	ret z
	cp 003h
	ret z
	dec a
	jr z,timer_7b_wait_2
	ld hl,(snake_egg_wait)
	dec hl
	ld (snake_egg_wait),hl
	ld a,h
	or l
	ret nz
	ld hl,snake_egg_state
	inc (hl)
	call icon_0e_draw
	jr path_begin
timer_7b_wait_2:
	ld hl,(snake_egg_wait)
	dec hl
	ld (snake_egg_wait),hl
	ld a,h
	or l
	ret nz
	ld hl,snake_egg_state
	inc (hl)
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),002h
; A204h. Returns unless equipped_item is the snake egg. Calls hud_equip_erase, then copies a 10h by 10h block to D8A4h with lmmm from (90h, B0h) in states 0 and 1 of snake_egg_state, (90h, C0h) in state 2 and (90h, D0h) in state 3.
icon_0e_draw:
	ld a,(equipped_item)
	cp equip_snake_egg
	ret nz
	call hud_equip_erase
	ld hl,0b090h
	ld a,(snake_egg_state)
	or a
	jr z,icon_0e_blit
	dec a
	jr z,icon_0e_blit
	ld h,0c0h
	dec a
	jr z,icon_0e_blit
	ld h,0d0h
icon_0e_blit:
	ld de,0d8a4h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	and 0f0h
	or 0c8h
	ld bc,01010h
	jp lmmm
; A234h. Stores 1 at E1D8h, 80h at E1D9h and 18h at E1DAh and E1DBh. Sets story_snake_hatched and clears story_snake_egg_whole.
path_begin:
	ld hl,0e1d8h
	ld (hl),001h
	inc hl
	ld (hl),080h
	inc hl
	ld (hl),018h
	inc hl
	ld (hl),018h
	ld hl,story_flags+(story_snake_hatched>>3)
	set 7-(story_snake_hatched&7),(hl)
	ld hl,story_flags+(story_snake_egg_whole>>3)
	res 7-(story_snake_egg_whole&7),(hl)
	ret
; A24Dh. Returns when E1D8h is 0. Counts E1D9h down; at 0 it stores 80h. At counts 3, 2 and 1 it takes the slot at D6BCh, D6B8h or D6B4h (ids 22h, 21h, 20h). A nonzero slot calls 092D2h and 092DBh. On carry it clears the slot and, when equipped_item equals the id, falls into hud_equip_erase.
path_slots:
	ld a,(0e1d8h)
	or a
	ret z
	ld hl,0e1d9h
	dec (hl)
	jr z,path_slots_reset
	ld a,(hl)
	ld hl,0d6bch
	ld b,022h
	dec a
	jr z,path_slot_take
	ld hl,0d6b8h
	dec b
	dec a
	jr z,path_slot_take
	ld hl,0d6b4h
	dec b
	dec a
	ret nz
path_slot_take:
	ld a,(hl)
	or a
	ret z
	push hl
	push bc
	ld a,b
	call drop_equip_0a
	pop af
	push af
	call equip_empty_0a
	pop bc
	pop hl
	ret nc
	ld (hl),000h
	ld a,(equipped_item)
	cp b
	ret nz
; A286h. HL is D8A4h and it jumps to B3E5h.
hud_equip_erase:
	ld hl,0d8a4h
	jp hud_slot_clear
path_slots_reset:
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
	jr z,path_step_dispatch
	ld hl,0e1d9h
	dec (hl)
	ret nz
	xor a
	ld (0e1dch),a
path_step_dispatch:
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
	jr walk_x_apply
; A2E0h. Adds FFh to X at E1DAh until it is 18h, then adds 1 to E1D8h.
walk_x_dec_18:
	ld bc,0ff18h
walk_x_apply:
	ld hl,0e1dah
	jr walk_apply
; A2E8h. Adds 1 to Y at E1DBh until it is 38h, then adds 1 to E1D8h.
walk_y_inc_38:
	ld bc,00138h
	jr walk_y_apply
; A2EDh. Adds 1 to Y at E1DBh until it is 58h, then adds 1 to E1D8h.
walk_y_inc_58:
	ld bc,00158h
	jr walk_y_apply
; A2F2h. Adds 1 to Y at E1DBh until it is 78h, then adds 1 to E1D8h.
walk_y_inc_78:
	ld bc,00178h
	jr walk_y_apply
; A2F7h. Adds 1 to Y at E1DBh until it is 98h, then adds 1 to E1D8h.
walk_y_inc_98:
	ld bc,00198h
	jr walk_y_apply
; A2FCh. Adds FFh to Y at E1DBh until it is 78h, then adds 1 to E1D8h.
walk_y_dec_78:
	ld bc,0ff78h
	jr walk_y_apply
; A301h. Adds FFh to Y at E1DBh until it is 58h, then adds 1 to E1D8h.
walk_y_dec_58:
	ld bc,0ff58h
	jr walk_y_apply
; A306h. Adds FFh to Y at E1DBh until it is 38h, then adds 1 to E1D8h.
walk_y_dec_38:
	ld bc,0ff38h
	jr walk_y_apply
; A30Bh. Adds FFh to Y at E1DBh until it is 18h, then adds 1 to E1D8h.
walk_y_dec_18:
	ld bc,0ff18h
walk_y_apply:
	ld hl,0e1dbh
walk_apply:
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
	jr path_colors
; A325h. Builds the sprite at DC00h at X E1DAh, Y E1DBh. C is 0 when bit 2 of tick is set, else 8, plus 10h from E1D8h of 9. While E1DCh is set Y is offset by +2 or -2 from bit 2 of E1D9h.
path_sprite:
	ld a,(tick)
	ld c,000h
	rra
	rra
	rra
	jr c,path_sprite_frame
	ld c,008h
path_sprite_frame:
	ld a,(0e1d8h)
	cp 009h
	jr c,path_sprite_pos
	ld a,c
	add a,010h
	ld c,a
path_sprite_pos:
	ld a,(0e1dbh)
	ld d,a
	ld a,(0e1dah)
	ld e,a
	ld a,(0e1dch)
	or a
	jr z,path_sprite_put
	ld a,(0e1d9h)
	rra
	rra
	rra
	ld a,002h
	jr c,path_sprite_bob
	ld a,0feh
path_sprite_bob:
	add a,d
	ld d,a
path_sprite_put:
	ld hl,sprite_attr
	call put_sprite
	jp put_edc
path_colors:
	ld hl,sprite_color
	ld bc,0000fh
	ld a,00dh
	call fill_with
	inc hl
	inc de
	ld bc,0000fh
	ld a,04eh
	jp fill_with
; A376h. Returns when E1DCh is set. Runs the three slot checks. When menu_item is the snake egg and a trigger edge is set, it tests path_near against the pair at menu_pos_snake_egg. On a hit it clears snake_egg_state, E1D8h and D66Ch to D66Eh, sets story_snake_gone, clears story_snake_loose, clears the 10h block at menu_pos_snake_egg with hmmv, calls owned_remove, caption_reset, clears DC00h and jumps to hud_equip_erase.
path_check:
	ld a,(0e1dch)
	or a
	ret nz
	call path_slot_20
	call path_slot_21
	call path_slot_22
	ld a,(menu_item)
	cp 00eh
	ret nz
	ld a,(input_edge)
	and 030h
	ret z
	ld hl,menu_pos_snake_egg
	call path_near
	ret nc
	xor a
	ld (snake_egg_state),a
	ld (0e1d8h),a
	ld hl,0d66ch
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,story_flags+(story_snake_gone>>3)
	set 7-(story_snake_gone&7),(hl)
	ld hl,story_flags+(story_snake_loose>>3)
	res 7-(story_snake_loose&7),(hl)
	ld hl,(menu_pos_snake_egg)
	ld bc,01010h
	ld a,(vram_page)
	ld d,a
	xor a
	call hmmv
	ld a,00eh
	call owned_remove
	call caption_reset
	ld hl,sprite_attr
	ld a,0e0h
	ld bc,0000fh
	call fill_with
	jp hud_equip_erase
; A3D4h. HL points at a (X, Y) pair. Carry when E1DBh equals Y and E1DAh is from X-8 up to X+17h.
path_near:
	inc hl
	ld a,(0e1dbh)
	cp (hl)
	jr nz,path_miss
	dec hl
	ld a,(hl)
	sub 008h
	ld b,a
	ld a,(0e1dah)
	cp b
	jr c,path_miss
	ld a,b
	add a,020h
	ld b,a
	ld a,(0e1dah)
	cp b
	ret c
path_miss:
	and a
	ret
; A3F1h. HL points at a (X, Y) pair. Carry when E1DAh equals X and E1DBh equals Y.
path_at:
	inc hl
	ld a,(0e1dbh)
	cp (hl)
	jr nz,path_miss
	dec hl
	ld a,(0e1dah)
	cp (hl)
	jr nz,path_miss
	scf
	ret
; A401h. Checks the slot at D6B4h (id 20h) against the pair at menu_pos_ration1.
path_slot_20:
	ld hl,menu_pos_ration1
	ld de,0d6b4h
	ld b,020h
; A409h. B is the id, DE the slot and HL the pair. Returns when the slot is 0. Stores B at scratch+5 and HL at scratch+1 and tests path_at. On a hit it sets E1DCh, stores 30h at E1D9h, calls 092D2h and 092DBh and, on carry, clears the slot, clears a 10h block with hmmv, calls owned_remove and caption_reset, and runs hud_equip_erase when D704h is the id.
path_slot_check:
	ld a,(de)
	or a
	ret z
	ld a,b
	ld (scratch+5),a
	ld (scratch+1),hl
	push de
	call path_at
	pop hl
	ret nc
	ld a,001h
	ld (0e1dch),a
	ld a,030h
	ld (0e1d9h),a
	push hl
	ld a,(scratch+5)
	call drop_equip_0a
	pop hl
	push hl
	ld a,(scratch+5)
	call equip_empty_0a
	pop hl
	ret nc
	xor a
	ld (hl),a
	ld hl,(scratch+1)
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld bc,01010h
	ld a,(vram_page)
	ld d,a
	xor a
	call hmmv
	ld a,(scratch+5)
	call owned_remove
	call caption_reset
	ld a,(scratch+5)
	ld b,a
	ld a,(menu_item)
	cp b
	ret nz
	jp hud_equip_erase
; A45Dh. Checks the slot at D6B8h (id 21h) against the pair at menu_pos_ration2.
path_slot_21:
	ld hl,menu_pos_ration2
	ld de,0d6b8h
	ld b,021h
	jr path_slot_check
; A467h. Checks the slot at D6BCh (id 22h) against the pair at menu_pos_ration3.
path_slot_22:
	ld hl,menu_pos_ration3
	ld de,0d6bch
	ld b,022h
	jr path_slot_check
; A471h. Calls caption_blank, then jumps to caption_blank_item.
caption_reset:
	call caption_blank
	jp caption_blank_item
; A477h. Clear the two collapse slots at E070h and E078h. The tower
; stairs return unless stair_step is 6. Each collapse_list record for
; this zone and screen fills the next slot: byte 0 active, byte 1 state
; 0, byte 2 the Y, byte 3 the X, byte 4 the count 10h. Y is the high
; nibble kept in place, plus 1. X is the low nibble times 16. The box
; is that point and 32 pixels on each axis. A third record overwrites
; the second slot. FFh ends the list. enter_gfx clears both slots.
collapse_init:
	ld hl,collapse_slots
	ld bc,0000fh
	call fill_byte
	ld hl,collapse_list
	ld de,collapse_slots
	ld a,(pager_index)
	cp zone_tower_stairs
	jr nz,collapse_scan
	ld a,(stair_step)
	cp 006h
	ret nz
collapse_scan:
	ld a,(hl)
	inc a
	ret z
	ld a,(pager_index)
	cp (hl)
	inc hl
	jr nz,collapse_skip2
	ld a,(screen_id)
	cp (hl)
	inc hl
	jr z,collapse_take
	jr collapse_skip1
collapse_skip2:
	inc hl
collapse_skip1:
	inc hl
	jr collapse_scan
collapse_take:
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
	jr collapse_scan
; A4C9h. An opened collapse is state 2 or more. Copy its picture back
; onto the floor. redraw calls this after the map.
collapse_restore:
	ld hl,collapse_slots
	call collapse_blit
	ld hl,0e078h
; A4D2h. The settled picture is the 32 by 32 at page 3 (E0h, A0h).
collapse_blit:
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
	ld a,(vram_page)
	and a
	ld a,003h
	jr z,collapse_blit_go
	ld a,007h
collapse_blit_go:
	jp hmmm
; A4F1h. Step both slots. A slot waits while the other is still opening.
collapse_run:
	ld hl,collapse_slots
	ld de,0e078h
	push hl
	push de
	call collapse_slot
	pop hl
	pop de
; A4FEh. State 0 waits for the 32 by 32. A hit saves that floor on the
; hidden page at (C0h, 90h), plays sfx_collapse, and starts the opening.
; State 1 is the opening. State 2 is the fall.
collapse_slot:
	ld a,(hl)
	and a
	ret z
	ld a,(de)
	and a
	jr z,collapse_go
	inc de
	ld a,(de)
	dec a
	ret z
collapse_go:
	inc hl
	ld a,(hl)
	inc hl
	cp 001h
	jr z,collapse_anim
	jp nc,collapse_fall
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
	call sfx_collapse
collapse_advance:
	ld a,l
	and 0f8h
	inc a
	ld l,a
	inc (hl)
	ret
; The count starts at 10h and drops by 2. While it is above 0 the hole
; picture is copied to the scratch at (E0h, 90h) and a strip of the saved
; floor, as wide as the count, is laid over each side. collapse_hidden
; then leaves that scratch off the screen. Night vision stamps it.
collapse_anim:
	inc hl
	inc hl
	dec (hl)
	dec (hl)
	jr z,collapse_anim_end
	push hl
	ld hl,0e0a0h
	ld de,02090h
	ld a,(vram_page)
	and a
	ld a,007h
	jr z,collapse_ymmm
	ld a,003h
collapse_ymmm:
	call ymmm
	pop hl
	push hl
	ld b,(hl)
	ld a,0d0h
	sub (hl)
	ld h,a
	ld d,0e0h
	call collapse_strip
	pop hl
	ld b,(hl)
	push hl
	xor a
	sub (hl)
	ld d,a
	ld h,0d0h
	call collapse_strip
	call collapse_hidden
	pop hl
	ret c
	dec hl
collapse_stamp:
	ld d,(hl)
	dec hl
	ld e,(hl)
	ld hl,0e090h
	ld bc,0201fh
	jp hmmm_from_other
; A578h. Carry when the opening stays off the screen. Night vision never
; carries. Otherwise 4F screen 05 carries while dark_4f_05 is set, and
; 3F screen 10h carries while dark_3f_10 is set. Both flags start from pager_arm:
; dark_4f_05 is 1, so this room's holes show only with the goggles.
; dark_3f_10 is 0, so the 3F holes show until that byte is set.
collapse_hidden:
	ld a,(equipped_item)
	cp equip_night
	jr z,collapse_nc
	ld a,(pager_index)
	sub 003h
	jr z,collapse_3f
	dec a
	jr z,collapse_4f
collapse_nc:
	or a
	ret
collapse_4f:
	ld a,(screen_id)
	cp 005h
	jr nz,collapse_nc
	ld a,(dark_4f_05)
	or a
	ret z
collapse_hide:
	scf
	ret
collapse_3f:
	ld a,(screen_id)
	cp 010h
	jr nz,collapse_nc
	ld a,(dark_3f_10)
	or a
	ret z
	jr collapse_hide
collapse_anim_end:
	jp collapse_advance
; A5AAh. No traced call enters here. Two steps, then the stamp.
collapse_stamp_x:
	inc hl
	inc hl
	jr collapse_stamp
; A5AEh. B is the strip width. Copy it on the hidden page at Y 90h.
collapse_strip:
	ld a,b
	and a
	ret z
	ld e,090h
	ld l,e
	ld c,020h
	ld a,(vram_page)
	and a
	ld a,050h
	jr z,collapse_strip_go
	xor a
collapse_strip_go:
	jp lmmm
; The inner box is inset by 4 and is 24 pixels on each axis. The mine
; at shots returns in D, and the fall does not run while it is inside.
; Prison B1 screen 05 stores 20h at bosses+020h+actor.state and leaves the slot open.
; Any other zone stores act_inch_2. On the 1Ah/1Bh floor expose is 0,
; so the next inch_2 goes straight to act_death_wait.
collapse_fall:
	ld bc,00418h
	call in_box
	ret nc
	ld a,d
	and a
	ret nz
	ld a,(pager_index)
	cp 013h
	jr z,collapse_prison
	ld a,act_inch_2
	ld (player_state),a
	xor a
	ld (op_id),a
	ld (crouched),a
	ld a,l
	and 0f8h
	ld l,a
	ld (hl),000h
	ret
collapse_prison:
	ld a,020h
	ld (bosses+020h+actor.state),a
	ret
; A5ECh. HL points at (Y, X). B is the inset and C the length. The mine
; is tested first. Carry and D = 1 mean the mine is inside. Otherwise D
; and E are the player, and carry means he is inside.
in_box:
	push hl
	call in_box_mine
	pop hl
	ld d,001h
	ret c
	ld a,(pos_x)
	ld e,a
	ld a,(pos_y)
	ld d,a
; A5FCh. D is Y and E is X. Carry when both axes, minus B, minus the
; byte at HL, are below C.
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
; A609h. Carry when the shots actor is the mine and its position is
; inside the box. The position bytes are actor.pos_y and actor.pos_x.
in_box_mine:
	ld a,(shots)
	cp weapon_mine
	jp nz,collapse_nc
	ld a,(shots+actor.pos_y)
	ld d,a
	ld a,(shots+actor.pos_x)
	ld e,a
	jr box_compare
; A61Bh. One collapse: zone, screen, packed point. The high nibble is Y
; in units of 16, then the loader adds 1. The low nibble times 16 is X.
; The comment is the loaded (Y, X). 4F screen 05 is the dark room: both
; boxes are on the open 1Ah/1Bh floor under the blocked stripe. 099h is
; the bottom-right one. FFh ends the list.
collapse_list:
	defb zone_zanzibar_3f,010h,042h       ; (41h, 20h)
	defb zone_zanzibar_3f,010h,082h       ; (81h, 20h)
	defb zone_zanzibar_3f,011h,068h       ; (61h, 80h)
	defb zone_zanzibar_4f,005h,094h       ; (91h, 40h) lower chamber
	defb zone_zanzibar_4f,005h,099h       ; (91h, 90h) bottom right
	defb zone_zanzibar_b1,000h,034h       ; (31h, 40h)
	defb zone_zanzibar_b1,001h,042h       ; (41h, 20h)
	defb zone_zanzibar_b1,003h,091h       ; (91h, 10h)
	defb zone_zanzibar_b1,005h,033h       ; (31h, 30h)
	defb zone_zanzibar_b1,007h,021h       ; (21h, 10h)
	defb zone_zanzibar_b1,008h,066h       ; (61h, 60h)
	defb zone_zanzibar_b1,008h,068h       ; (61h, 80h)
	defb zone_zanzibar_b3,001h,017h       ; (01h, 70h)
	defb zone_zanzibar_b3,003h,019h       ; (01h, 90h)
	defb zone_zanzibar_b3,004h,095h       ; (91h, 50h)
	defb zone_zanzibar_b3,006h,098h       ; (91h, 80h)
	defb zone_tower_floor_30,004h,057h    ; (51h, 70h)
	defb zone_tower_stairs,000h,054h      ; (51h, 40h) flight 6
	defb zone_tower_stairs,001h,056h      ; (51h, 60h) flight 6
	defb zone_prison_escape,005h,077h     ; (71h, 70h)
	defb zone_prison_b3,010h,036h         ; (31h, 60h)
	defb zone_prison_b1,005h,074h         ; (71h, 40h) stores bosses+020h+actor.state
	defb 0ffh
; A65Eh. A is an id. 17h sets story_has_glider. 2Ah sets story_has_card9 and clears story_card9_missing. 2Dh sets story_has_cartridge. 0Ch sets story_has_lighter and clears story_flame_unarmed. 2Bh sets story_has_spray and clears story_flame_unarmed. 16h clears story_detector_missing.
item_flags:
	cp 017h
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
	ld hl,story_flags+(story_detector_missing>>3)
	res 7-(story_detector_missing&7),(hl)
	ret
flag_17:
	ld hl,story_flags+(story_has_glider>>3)
	set 7-(story_has_glider&7),(hl)
	ret
flag_2a:
	ld hl,story_flags+(story_has_card9>>3)
	set 7-(story_has_card9&7),(hl)
	ld hl,story_flags+(story_card9_missing>>3)
	res 7-(story_card9_missing&7),(hl)
	ret
flag_2d:
	ld hl,story_flags+(story_has_cartridge>>3)
	set 7-(story_has_cartridge&7),(hl)
	ret
flag_0c:
	ld hl,story_flags+(story_has_lighter>>3)
	set 7-(story_has_lighter&7),(hl)
flag_clr_df4:
	ld hl,story_flags+(story_flame_unarmed>>3)
	res 7-(story_flame_unarmed&7),(hl)
	ret
flag_2b:
	ld hl,story_flags+(story_has_spray>>3)
	set 7-(story_has_spray&7),(hl)
	jr flag_clr_df4
; A6A4h. Stores 1 at E1F8h, 0 at E1F9h, 4 at E1FAh and 0 at E1FBh. Stores E and D at E1FCh and E1FDh and E0h at E1FEh and E1FFh. Stores E and D at burst_y and burst_x.
burst_start:
	xor a
	ld hl,0e1f8h
	ld (hl),001h
	inc l
	ld (hl),a
	inc l
	ld (hl),004h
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
	ld hl,burst_y
	ld (hl),e
	inc l
	ld (hl),d
	ret
; A6C2h. Calls burst_step and jumps to burst_draw.
burst_run:
	call burst_step
	jp burst_draw
; A6C8h. Returns when E1F8h is 0. Counts E1FAh down and reloads 4. Each reload adds 1 to E1F9h. At 2 it fills E1FEh from burst_offsets_b. At 4 it clears E1F9h, adds 1 to E1FBh, ends at 6 and otherwise fills E1FCh from burst_offsets_a. Each point is burst_y and burst_x plus the offset word picked by E1FBh; at 5 it is E0h.
burst_step:
	ld a,(0e1f8h)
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
	jr z,burst_b_setup
	cp 004h
	ret c
	ld (hl),000h
	ld hl,0e1fbh
	inc (hl)
	ld a,(hl)
	cp 006h
	jr z,burst_off
	ld hl,burst_offsets_a
	ld de,0e1fch
	jr burst_point_store
burst_off:
	xor a
	ld (0e1f8h),a
	ret
burst_b_setup:
	ld hl,burst_offsets_b
	ld de,0e1feh
burst_point_store:
	ld a,(0e1fbh)
	cp 005h
	jr z,burst_hide
	call lookup_word
	ld a,(burst_y)
	add a,l
	ld (de),a
	inc de
	ld a,(burst_x)
	add a,h
	ld (de),a
	ret
burst_hide:
	ld a,0e0h
	ld (de),a
	inc de
	ld (de),a
	ret
; A71Ah. Five (Y, X) offset words added to the burst point burst_y/burst_x for E1FCh/E1FDh by E1FBh.
burst_offsets_a:
	defw 00000h,01008h,0f018h,0f810h,01008h
; A724h. Five (Y, X) offset words for E1FEh/E1FFh.
burst_offsets_b:
	defw 018f8h,0f0f0h,00400h,00815h,0f008h
; A72Eh. Fills DC28h to DC5Fh with E0h. When E1F8h is set it calls burst_sprites and burst_colors.
burst_draw:
	ld de,sprite_attr+029h
	ld hl,sprite_attr+028h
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
	ld de,sprite_attr+028h
	exx
	ld a,(0e1fch)
	ld e,a
	ld a,(0e1fdh)
	ld d,a
	exx
	ld a,(0e1f9h)
	call burst_points
	ld de,sprite_attr+044h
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
burst_points_next:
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
	jr burst_points_next
; A793h. Takes a list from burst_color_ptrs by E1F9h and fills a 10h-byte colour row at DAA0h for each byte until FFh.
burst_colors:
	ld a,(0e1f9h)
	ld hl,burst_color_ptrs
	call lookup_word
	ld b,h
	ld c,l
	ld de,sprite_color+0a1h
	ld hl,sprite_color+0a0h
burst_colors_next:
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
	jr burst_colors_next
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
; A82Fh. Calls area_flags_clear, area_flags_building and area_flags_pager, then jumps to area_flags_gfx.
area_flags:
	call area_flags_clear
	call area_flags_building
	call area_flags_pager
	jp area_flags_gfx
; A83Bh. Clears every "place" flag in story.inc, so area_flags can set the ones that fit this screen.
area_flags_clear:
	ld hl,story_flags+(story_at_sand>>3)
	ld a,(hl)
	and 0ffh-(080h>>(story_at_sand&7))
	ld (hl),a
	ld hl,story_flags+(story_at_petro_fight>>3)
	ld a,(hl)
	and 0ffh-(080h>>(story_at_petro_fight&7))
	ld (hl),a
	inc hl
	ld a,(hl)
	and 0ffh-(080h>>(story_at_terrace&7))
	ld (hl),a
	ld hl,story_flags+(story_at_acid>>3)
	ld a,(hl)
	and 0ffh-(080h>>(story_at_acid&7))
	ld (hl),a
	ld hl,story_flags+(story_at_minefield>>3)
	ld a,(hl)
	and 01ch                ; not at_minefield, in_zanzibar, in_tower, in_prison_b3, in_prison_b1
	ld (hl),a
	ld hl,story_flags+(story_at_night_sight>>3)
	ld a,(hl)
	and 0ffh-(080h>>(story_at_night_sight&7))
	ld (hl),a
	ld hl,story_flags+(story_at_rear_path>>3)
	ld a,(hl)
	and 0eah                ; not at_rear_path, at_prison, at_red_blaster
	ld (hl),a
	inc hl
	ld a,(hl)
	and 05dh                ; not at_heli, at_forest, at_running_man
	ld (hl),a
	ld hl,story_flags+(story_on_roof>>3)
	ld a,(hl)
	and 0abh                ; not on_roof, at_rear, at_jungle
	ld (hl),a
	ret
; A877h. Sets story_in_zanzibar or story_in_tower from pager_index. Pagers 1 to 5 and 10h up are Zanzibar, 0Bh to 0Fh the tower. On pager 6 every room and screens 16h up count as the tower, and on pager 8 screen 0Fh does. Pagers 0, 7, 9 and 0Ah set nothing.
area_flags_building:
	ld hl,story_flags+(story_in_zanzibar>>3)
	ld a,(pager_index)
	cp 001h
	ret c
	cp 006h
	jr z,area_building_b2
	cp 007h
	jr c,area_in_zanzibar
	cp 008h
	jr z,area_building_b3
	cp 00bh
	ret c
	cp 010h
	jr c,area_in_tower
area_in_zanzibar:
	set 7-(story_in_zanzibar&7),(hl)
	ret
area_building_b2:
	ld a,(gfx_id)
	or a
	jr nz,area_in_tower
	ld a,(screen_id)
	cp 016h
	jr c,area_in_zanzibar
area_in_tower:
	set 7-(story_in_tower&7),(hl)
	ret
area_building_b3:
	ld a,(screen_id)
	cp 00fh
	jr z,area_in_tower
	jr area_in_zanzibar
; A8AFh. Jumps to the per-pager routine for pager_index. Pagers 2 to 6, 9 and 0Ch return.
area_flags_pager:
	ld a,(pager_index)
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
; A8F1h. Pager 0. Screens 0Ah to 0Ch set story_row_5 and clear story_row_5_ahead.
area_flags_00:
	ld a,(screen_id)
	cp 00ah
	ret c
	cp 00dh
	ret nc
	ld hl,story_flags
	set 7-(story_row_5&7),(hl)
	ld hl,story_flags+(story_row_5_ahead>>3)
	res 7-(story_row_5_ahead&7),(hl)
	ret
; A905h. Pager 1. Clears story_outside and sets story_entered_1f.
area_flags_01:
	ld hl,story_flags
	res 7-(story_outside&7),(hl)
	ld hl,story_flags+(story_entered_1f>>3)
	set 7-(story_entered_1f&7),(hl)
	ret
; A910h. Pager 0Ah. Calls set_at_jungle. Screens 9 to 18h except 0Bh, 0Ch, 10h, 11h and 15h set story_at_prison.
area_flags_0a:
	call set_at_jungle
	ld hl,story_flags+(story_at_prison>>3)
	ld a,(screen_id)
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
	set 7-(story_at_prison&7),(hl)
	ret
; A931h. Sets story_at_jungle when screen_id is 0Bh, 0Ch, 10h or 11h.
set_at_jungle:
	ld hl,story_flags+(story_at_jungle>>3)
	ld a,(screen_id)
	cp 00bh
	jr z,set_at_jungle_hl
	cp 00ch
	jr z,set_at_jungle_hl
	cp 010h
	jr z,set_at_jungle_hl
	cp 011h
	ret nz
set_at_jungle_hl:
	set 7-(story_at_jungle&7),(hl)
	ret
; A949h. Pager 0Bh. Sets story_reached_tower and clears story_tower_ahead. Screen 5 also sets story_at_holly_caught.
area_flags_0b:
	ld hl,story_flags+(story_reached_tower>>3)
	set 7-(story_reached_tower&7),(hl)
	ld hl,story_flags+(story_tower_ahead>>3)
	res 7-(story_tower_ahead&7),(hl)
	ld a,(screen_id)
	cp 005h
	ret nz
	ld hl,story_flags+(story_at_holly_caught>>3)
	set 7-(story_at_holly_caught&7),(hl)
	ret
; A95Fh. Pager 0Eh. Screens 4 and 5 set story_at_red_blaster.
area_flags_0e:
	ld hl,story_flags+(story_at_red_blaster>>3)
	ld a,(screen_id)
	cp 004h
	jr z,area_flags_0e_set
	cp 005h
	ret nz
area_flags_0e_set:
	set 7-(story_at_red_blaster&7),(hl)
	ret
; A96Fh. Pager 0Fh. Screen 0 sets story_reached_roof_door. Other screens set story_on_roof and story_reached_roof.
area_flags_0f:
	ld a,(screen_id)
	or a
	jr z,area_flags_0f_s0
	ld hl,story_flags+(story_on_roof>>3)
	set 7-(story_on_roof&7),(hl)
	ld hl,story_flags+(story_reached_roof>>3)
	set 7-(story_reached_roof&7),(hl)
	ret
area_flags_0f_s0:
	ld hl,story_flags+(story_reached_roof_door>>3)
	set 7-(story_reached_roof_door&7),(hl)
	ret
; A986h. Pager 7. Sets story_at_rear and calls set_at_heli and set_at_forest. Screens 0Bh and 0Dh set story_at_minefield, screens 0Eh and 0Fh set story_at_sand, and all four set story_at_rear_path.
area_flags_07:
	ld hl,story_flags+(story_at_rear>>3)
	set 7-(story_at_rear&7),(hl)
	call set_at_heli
	call set_at_forest
	ld hl,story_flags+(story_at_minefield>>3)
	ld a,(screen_id)
	cp 00bh
	jr z,area_flags_07_mines
	cp 00dh
	jr z,area_flags_07_mines
	cp 00eh
	jr z,area_flags_07_sand
	cp 00fh
	ret nz
area_flags_07_sand:
	ld hl,story_flags+(story_at_sand>>3)
	set 7-(story_at_sand&7),(hl)
	jr area_flags_07_path
area_flags_07_mines:
	set 7-(story_at_minefield&7),(hl)
area_flags_07_path:
	ld hl,story_flags+(story_at_rear_path>>3)
	set 7-(story_at_rear_path&7),(hl)
	ret
; A9B5h. Sets story_at_heli when screen_id is 10h to 13h.
set_at_heli:
	ld hl,story_flags+(story_at_heli>>3)
	ld a,(screen_id)
	cp 010h
	ret c
	cp 014h
	ret nc
	set 7-(story_at_heli&7),(hl)
	ret
; A9C4h. Sets story_at_forest when screen_id is 0, 1, 5, 6 or 0Ah.
set_at_forest:
	ld a,(screen_id)
	cp 002h
	jr c,set_at_forest_hl
	cp 005h
	jr z,set_at_forest_hl
	cp 006h
	jr z,set_at_forest_hl
	cp 00ah
	ret nz
set_at_forest_hl:
	ld hl,story_flags+(story_at_forest>>3)
	set 7-(story_at_forest&7),(hl)
	ret
; A9DCh. Pager 0Dh. Screen 5 sets story_at_terrace.
area_flags_0d:
	ld a,(screen_id)
	cp 005h
	ret nz
	ld hl,story_flags+(story_at_terrace>>3)
	set 7-(story_at_terrace&7),(hl)
	ret
; A9E8h. Pager 8. Sets story_reached_b3.
area_flags_08:
	ld hl,story_flags+(story_reached_b3>>3)
	set 7-(story_reached_b3&7),(hl)
	ret
; A9EEh. Pager 10h. Clears bit 1 of scratch.
area_flags_10:
	ld hl,scratch
	res 1,(hl)
	ret
; A9F4h. Pager 11h. Screen 5 sets story_at_escape_5.
area_flags_11:
	ld a,(screen_id)
	cp 005h
	ret nz
	ld hl,story_flags+(story_at_escape_5>>3)
	set 7-(story_at_escape_5&7),(hl)
	ret
; AA00h. Pager 12h. Calls set_at_acid_b3. Screen 0Eh sets story_at_b3_0e, other screens set story_in_prison_b3.
area_flags_12:
	call set_at_acid_b3
	ld hl,story_flags+(story_in_prison_b3>>3)
	ld a,(screen_id)
	cp 00eh
	jr nz,area_flags_12_rest
	dec hl
	set 7-(story_at_b3_0e&7),(hl)
	ret
area_flags_12_rest:
	set 7-(story_in_prison_b3&7),(hl)
	ret
; AA14h. Sets story_at_acid when screen_id is 5, 7 or 9.
set_at_acid_b3:
	ld a,(screen_id)
	cp 005h
	jr z,set_at_acid_hl
	cp 007h
	jr z,set_at_acid_hl
	cp 009h
	ret nz
set_at_acid_hl:
	ld hl,story_flags+(story_at_acid>>3)
	set 7-(story_at_acid&7),(hl)
	ret
; AA28h. Pager 13h. Sets story_at_prison, calls set_at_petro_fight and set_at_acid_b1 and sets story_in_prison_b1. Screens below 4 set story_at_night_sight.
area_flags_13:
	ld hl,story_flags+(story_at_prison>>3)
	set 7-(story_at_prison&7),(hl)
	call set_at_petro_fight
	call set_at_acid_b1
	ld hl,story_flags+(story_in_prison_b1>>3)
	set 7-(story_in_prison_b1&7),(hl)
	inc hl
	ld a,(screen_id)
	cp 004h
	ret nc
	set 7-(story_at_night_sight&7),(hl)
	ret
; AA42h. Sets story_at_petro_fight when screen_id is 5.
set_at_petro_fight:
	ld a,(screen_id)
	cp 005h
	ret nz
	ld hl,story_flags+(story_at_petro_fight>>3)
	set 7-(story_at_petro_fight&7),(hl)
	ret
; AA4Eh. Sets story_at_acid when screen_id is 4.
set_at_acid_b1:
	ld a,(screen_id)
	cp 004h
	jr z,set_at_acid_hl
	ret
; AA56h. gfx_id 39h: screen 1 sets story_at_hamsters. gfx_id 29h: screen 2 or more sets story_at_running_man.
area_flags_gfx:
	ld a,(gfx_id)
	cp 039h
	jr z,area_flags_gfx_39
	cp 029h
	ret nz
	ld a,(screen_id)
	cp 002h
	ret c
	ld hl,story_flags+(story_at_running_man>>3)
	set 7-(story_at_running_man&7),(hl)
	ret
area_flags_gfx_39:
	ld a,(screen_id)
	cp 001h
	ret nz
	ld hl,story_flags+(story_at_hamsters>>3)
	set 7-(story_at_hamsters&7),(hl)
	ret
; AA78h. Returns when b3_arrival is 0. pager_arm sets that byte on entering
; pager 12h. Kind 2's kind-1 handler is this, so the prison B3 actor at
; bosses runs it. Calls bank_04_05.once_c692 with HL 06BCCh and scroll_apply, then
; dispatches ix+1 through jt_scroll.
scroll_actor_run:
	ld a,(b3_arrival)
	and a
	ret z
	ld hl,stub_84
	call bank_04_05.once_c692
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
; AAA9h. Writes R#23 with split_scroll when split_on is set, otherwise with 0.
scroll_apply:
	ld a,(split_on)
	and a
	jr z,scroll_apply_write
	ld a,(split_scroll)
scroll_apply_write:
	ld b,a
	ld c,017h
	jp WRTVDP
; AAB8h. Step 0. Clears cold_on and stub_ptr, sets story_cold_cured, clears story_cold_uncured and sets busy to 1. Calls box_0a with DE 6060h and stub_a1, then goes to the next step.
scroll_00_start:
	xor a
	ld (cold_on),a
	ld hl,00000h
	ld (stub_ptr),hl
	ld hl,story_flags+(story_cold_cured>>3)
	set 7-(story_cold_cured&7),(hl)
	ld hl,story_flags+(story_cold_uncured>>3)
	res 7-(story_cold_uncured&7),(hl)
	inc a
	ld (busy),a
	ld de,06060h
	call box_0a
	call stub_a1
	jr scroll_next
; AADBh. Step 1. Calls tick_0a and returns while pop_box is set. Then calls text_box_open with DE 0D10h and goes to the next step.
scroll_01_wait:
	call tick_0a
	ld a,(pop_box)
	and a
	ret nz
	ld de,00d10h
	call text_box_open
	jr scroll_next
; AAEBh. Step 2. Calls run_0a and returns while that is NZ. Then calls text_box_close_0a, clears b3_arrival and falls into clear_busy.
scroll_02_end:
	call run_0a
	ret nz
	call text_box_close_0a
	xor a
	ld (b3_arrival),a
; AAF6h. Clears busy and goes to the next step.
clear_busy:
	xor a
	ld (busy),a
	jr scroll_next
; AAFCh. Step 3. Returns unless screen_id is 8. Sets busy and split_on to 1 and clears split_scroll. Sets ix+0Dh to 0, ix+11h to 1, ix+0Eh to 80h, ix+3 to 0 and ix+5 to 60h, then goes to the next step.
scroll_03_enter:
	ld a,(screen_id)
	cp 008h
	ret nz
	ld a,001h
	ld (busy),a
	ld (split_on),a
	xor a
	ld (split_scroll),a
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
; AB26h. Step 4. Counts ix+0Eh down. While it runs it adds 1 to ix+3, takes 1 from split_scroll, copies a strip with hmmm and calls scroll_anim with BC 0501h. At 0 it calls stub_a1 and text_box_open with DE 0EC0h and goes to the next step.
scroll_04_run:
	dec (ix+00eh)
	jr z,scroll_04_end
	inc (ix+003h)
	ld hl,split_scroll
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
scroll_04_end:
	call stub_a1
	ld de,00ec0h
	call text_box_open
	jr scroll_next
; AB58h. B reloads ix+11h and C steps the frame ix+0Dh. Counts ix+11h down. At 0 it reloads B, adds C to ix+0Dh (mod 4), calls stub_97 when bit 0 of the frame is set in step 4 and stub_65 otherwise, then draws 38h rows from scroll_src with hmmm.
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
	jr nc,scroll_anim_draw
	ld a,(ix+001h)
	cp 004h
	jr nz,scroll_anim_b6
	call stub_97
	jr scroll_anim_draw
scroll_anim_b6:
	call stub_65
scroll_anim_draw:
	pop af
; AB7Dh. Draw frame A, 38h rows from scroll_src.
scroll_draw:
	ld hl,scroll_src
	call lookup_word
	ld d,l
	ld l,040h
	ld e,0c8h
	ld b,038h
scroll_anim_row:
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
	djnz scroll_anim_row
	ret
; AB9Dh. Four source words for scroll_anim. The low byte is the source X.
scroll_src:
	defw 06030h,08868h,0b030h,0d868h
; ABA5h. Step 5. Calls run_0a and returns while that is NZ. Then calls text_box_close_0a, clears a block with hmmm, sets ix+0Fh to A0h and ix+11h and ix+16h to 1, calls clear_busy and stub_05 and jumps to 08685h.
scroll_05_end:
	call run_0a
	ret nz
	call text_box_close_0a
	ld a,(split_scroll)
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
	call stub_05
	jp bank_04_05.kind_ld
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
; ABE6h. Calls scroll_anim with BC 0201h, adds 2 to ix+3, takes 2 from split_scroll and compares ix+3 with ix+0Fh.
scroll_down_2:
	ld bc,00201h
	call scroll_anim
	inc (ix+003h)
	inc (ix+003h)
	ld hl,split_scroll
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
; AC04h. Calls scroll_anim with BC 04FFh, takes 1 from ix+3, adds 1 to split_scroll and compares ix+3 with ix+0Fh.
scroll_up_1:
	ld bc,004ffh
	call scroll_anim
	dec (ix+003h)
	ld hl,split_scroll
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
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	sub 050h
	cp 020h
	jr nc,scroll_07_drop
	ld a,(ix+003h)
	sub l
	add a,008h
	cp 028h
	ret c
scroll_07_drop:
	ld a,(ix+00fh)
	inc (ix+00fh)
	add a,a
	add a,a
	add a,00ch
	add a,h
	sub 010h
	ld h,a
	jp bank_04_05.b6_e0
; AC4Bh. Sets ix+11h to 1. From step 7 it takes 1 off ix+0Dh, sets ix+0Fh to 60h plus a random 0 to 1Fh and goes to step 8. Otherwise it adds 1 to ix+0Dh, sets ix+0Fh to B4h minus a random 0 to 1Fh and goes to step 6.
scroll_turn:
	ld (ix+011h),001h
	ld a,(ix+001h)
	cp 007h
	jr nz,scroll_turn_down
	ld a,(ix+00dh)
	dec a
	and 003h
	ld (ix+00dh),a
	call rand_byte
	and 01fh
	add a,060h
	ld (ix+00fh),a
	ld (ix+001h),008h
	ret
scroll_turn_down:
	ld a,(ix+00dh)
	inc a
	and 003h
	ld (ix+00dh),a
	call rand_byte
	and 01fh
	neg
	add a,0b4h
	ld (ix+00fh),a
	ld (ix+001h),006h
	ret
; AC88h. Step 9. Counts ix+0Eh down; at 0 it goes to scroll_turn. Every 16th count it adds 1 to ix+18h, up to 3, and starts an object in the first free of two 10h-byte slots at metal_gear_shots, then jumps to 06A6Fh. An odd count uses X-58h and Y 38h, an even count X-48h and Y 80h.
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
	jr nc,scroll_09_even
	sub 058h
	ld e,a
	ld d,038h
	jr scroll_obj_place
scroll_09_even:
	sub 048h
	ld e,a
	ld d,080h
scroll_obj_place:
	ld hl,metal_gear_shots
	ld bc,00200h
scroll_obj_find:
	ld a,(hl)
	and a
	jr z,scroll_obj_start
	ld a,010h
	call add_hl_a
	inc c
	inc c
	djnz scroll_obj_find
	ret
scroll_obj_start:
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
	jr z,scroll_obj_pattern
	inc a
scroll_obj_pattern:
	ld (hl),a
	ld a,007h
	add a,l
	ld l,a
	ld (hl),c
	jp sfx_mg_shot
; ACEAh. Step 0Ah. Sets busy and ix+0Fh to 88h. ix+3 of 88h goes to step 20h, below 88h to step 0Bh and above to step 0Ch.
scroll_0a_hold:
	ld a,001h
	ld (busy),a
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
	jp stub_15
; AD21h. Takes ix+0Fh and 0Ch, doubled, as the group in blast_offsets and copies its 4 (Y, X) pairs to DC28h at a stride of 4. Stores the pattern from blast_patterns by ix+0Fh and 3, and 4 more on every other sprite, at DC2Ah. Unpacks blast_colors to DAA0h.
blast_pos:
	ld a,(ix+00fh)
	and 00ch
	add a,a
	ld hl,blast_offsets
	call add_hl_a
	ld de,sprite_attr+028h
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
	ld de,sprite_attr+02ah
	ld b,004h
blast_pattern_next:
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
	djnz blast_pattern_next
	ld hl,sprite_color+0a0h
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
	rrca
	and 007h
	ld hl,blast_ring
	call lookup_word
	ex de,hl
	call blast_sprites
	ld a,(ix+00fh)
	inc (ix+00fh)
	and 007h
	jp z,stub_14
	ret
; ADE0h. DE is a (dy, dx) offset. Fills DC28h with E0h for 20h bytes. Picks a list from blast_list_ptrs by ix+0Fh and 3. For each entry it stores Y, X and pattern in the sprite table and fills a colour row of 10h bytes at DAA0h.
blast_sprites:
	push de
	ld hl,sprite_attr+028h
	ld bc,0001fh
	ld a,0e0h
	call fill_with
	pop de
	ld a,(ix+00fh)
	and 003h
	ld hl,blast_list_ptrs
	call lookup_word
	ld b,(hl)
	inc hl
	exx
	ld hl,sprite_attr+028h
	ld de,sprite_color+0a0h
	exx
blast_sprite_next:
	ld a,(hl)
	add a,e
	exx
	ld (hl),a
	inc hl
	exx
	inc hl
	ld a,(hl)
	add a,d
	exx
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
	djnz blast_sprite_next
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
wipe_next:
	add a,c
	cp 060h
	jr c,wipe_wrapped
	sub 060h
wipe_wrapped:
	djnz wipe_next
	ld c,h
	add a,h
	ld h,a
	ld a,c
	add a,060h
	ld c,a
	ld b,044h
wipe_block:
	push hl
	push bc
	ld a,(vram_page)
	ld d,a
	xor a
	ld bc,00202h
	call hmmv
	pop bc
	pop hl
wipe_advance:
	inc l
	inc l
	ld a,h
	add a,01bh
	cp c
	jr c,wipe_x_wrapped
	sub 060h
wipe_x_wrapped:
	ld h,a
	djnz wipe_block
	ret
; AED6h. Opens or runs the weapon menu, once a frame. Calls bar_tick and discard_check. menu_open of 1 jumps to weapon_menu_tick. Otherwise it clears drawn_weapon and throw_ready, blanks the screen, calls clear_marks, sets R#7 to 0Fh, clears the sprites and the SAT and calls weapon_menu_reset and weapon_menu_draw. item_at_cursor with C 7 sets menu_item. Then weapon_count_show and weapon_caption, elev_colors_due is set and the screen is shown.
weapon_menu_open:
	call bar_tick
	call discard_check
weapon_menu_check:
	ld a,(menu_open)
	dec a
	jp z,weapon_menu_tick
	ld hl,drawn_weapon
	ld (hl),000h
	ld hl,throw_ready
	ld (hl),000h
	call vdp_wait
	call screen_off
	call clear_marks
weapon_menu_setup:
	call scroll_zero
	ld bc,00f07h
	call WRTVDP
	call colors_0a
	call clear_sprites
	call clear_sat
	call weapon_menu_reset
	call weapon_menu_draw
	ld c,007h
	call item_at_cursor
	ld (menu_item),a
	call weapon_count_show
	call weapon_caption
	ld hl,elev_colors_due
	ld (hl),001h
	call vdp_wait
	jp screen_on
; AF27h. Fills 40h bytes at DF80h with 0.
clear_marks:
	ld hl,marks
	ld bc,0003fh
	jp fill_byte
; AF30h. Like weapon_menu_open for the equipment menu. menu_open of 1 jumps to equip_menu_tick. It clears drawn_weapon, calls equip_menu_reset and equip_menu_draw, then equip_count_show, equip_caption, path_gfx and upload_sprites_0a, copies cell0 and cell1 to home_cell0 and shows the screen.
equip_menu_open:
	call bar_tick
	call discard_check
	ld a,(menu_open)
	dec a
	jp z,equip_menu_tick
	ld hl,drawn_weapon
	ld (hl),000h
	call vdp_wait
	call screen_off
	call clear_marks
	call scroll_zero
	ld bc,00f07h
	call WRTVDP
	call colors_0a
	call clear_sprites
	call clear_sat
	call equip_menu_reset
	call equip_menu_draw
	ld c,007h
	call item_at_cursor
	ld (menu_item),a
	call equip_count_show
	call equip_caption
	call path_gfx
	call upload_sprites_0a
	ld hl,(cell0)
	ld (home_cell0),hl
	ld hl,elev_colors_due
	ld (hl),001h
	call vdp_wait
	jp screen_on
; AF88h. Draws the weapon menu: menu_clear, weapon_frame_draw, cursor_draw_weapon, weapon_items_draw, caption_frame_draw, extra_box_draw and weapon_hud_draw, then jumps to extra_icon_draw.
weapon_menu_draw:
	call menu_clear
	call weapon_frame_draw
	call cursor_draw_weapon
	call weapon_items_draw
	call caption_frame_draw
	call extra_box_draw
	call weapon_hud_draw
	jp extra_icon_draw
; AFA0h. Draws the equipment menu: menu_clear, equip_frame_draw, cursor_draw_equip, equip_items_draw and caption_frame_draw, then jumps to equip_hud_draw.
equip_menu_draw:
	call menu_clear
	call equip_frame_draw
	call cursor_draw_equip
	call equip_items_draw
	call caption_frame_draw
	jp equip_hud_draw
; AFB2h. Copies 0Bh bytes from weapon_menu_init to menu_block, copies weapon_cursor to menu_row and menu_col, and clears owned_list.
weapon_menu_reset:
	ld de,menu_block
	ld hl,weapon_menu_init
	ld bc,0000bh
	ldir
	ld hl,weapon_cursor
	jr menu_reset_tail
; AFC2h. Initial D700h block for weapon_menu_reset.
weapon_menu_init:
	defb 000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h
; AFCDh. Copies 8 bytes from equip_menu_init to menu_block, copies equip_cursor to menu_row and menu_col, and clears owned_list.
equip_menu_reset:
	ld de,menu_block
	ld hl,equip_menu_init
	ld bc,00008h
	ldir
	ld hl,equip_cursor
; AFDBh. Copies two bytes from HL to menu_row and menu_col, then clears 40h bytes at owned_list.
menu_reset_tail:
	ld de,menu_row
	ldi
	ldi
	ld hl,owned_list
	ld bc,0003fh
	jp fill_byte
; AFEBh. Initial D700h block for equip_menu_reset.
equip_menu_init:
	defb 001h,001h,000h,000h,000h,000h,000h,000h
; AFF3h. Walks the 23h bytes of owned_list and clears the first one equal to A.
owned_remove:
	ld hl,owned_list
	ld b,023h
owned_scan:
	cp (hl)
	jr z,owned_clear
	inc hl
	djnz owned_scan
	ret
owned_clear:
	ld (hl),000h
	ret
; B002h. Draws the tile list at 8044h from bank 32 with lmmm_32: the frame of the weapon menu.
weapon_frame_draw:
	ld hl,bank_32_33.slots_8042+2
	jp lmmm_32
; B008h. Draws the tile list at 804Ah from bank 32: the frame of the equipment menu.
equip_frame_draw:
	ld hl,bank_32_33.slots_8042+8
	jp lmmm_32
; B00Eh. Walks the 0Dh weapon records at D600h, 4 bytes each, with menu_id counting from 1. A record whose first byte is set goes to weapon_item_draw.
weapon_items_draw:
	ld ix,weapon_recs
	ld b,00dh
	ld a,001h
	ld (menu_id),a
weapon_items_next:
	push bc
	ld a,(ix+000h)
	or a
	call nz,weapon_item_draw
	ld de,00004h
	add ix,de
	ld hl,menu_id
	inc (hl)
	pop bc
	djnz weapon_items_next
	ret
; B02Eh. Draws one weapon icon and adds its id to owned_list. The cell comes from cell_xy: origin (18h, 18h), columns 38h apart, 7 rows. menu_cells counts up.
weapon_item_draw:
	ld de,01818h
	ld hl,03807h
	call cell_xy
	call weapon_icon_draw
	call owned_add
	ld hl,menu_cells
	inc (hl)
	ret
; B042h. Walks the 22h equipment records at D638h with menu_id counting from 1. A record whose first byte is set goes to equip_item_draw.
equip_items_draw:
	ld ix,equip_recs
	ld b,022h
	ld a,001h
	ld (menu_id),a
equip_items_next:
	push bc
	ld a,(ix+000h)
	or a
	call nz,equip_item_draw
	ld de,00004h
	add ix,de
	ld hl,menu_id
	inc (hl)
	pop bc
	djnz equip_items_next
	ret
; B062h. Draws one equipment icon and adds its id to owned_list. Cells are 20h apart. For ids 0Eh, 20h, 21h and 22h the cell origin is also stored at menu_pos_snake_egg, menu_pos_ration1, menu_pos_ration2 and menu_pos_ration3.
equip_item_draw:
	ld de,01818h
	ld hl,02007h
	call cell_xy
	push de
	call equip_icon_draw
	call owned_add
	ld hl,menu_cells
	inc (hl)
	pop de
	ld hl,menu_pos_snake_egg
	ld a,(menu_id)
	cp 00eh
	jr z,item_pos_store
	ld hl,menu_pos_ration1
	cp 020h
	jr z,item_pos_store
	ld hl,menu_pos_ration2
	cp 021h
	jr z,item_pos_store
	ld hl,menu_pos_ration3
	cp 022h
	ret nz
item_pos_store:
	ld (hl),e
	inc hl
	ld (hl),d
item_pos_done:
	ret
; B099h. Stores menu_id in owned_list at slot menu_cells.
owned_add:
	ld a,(menu_cells)
	ld hl,owned_list
	call add_hl_a
	ld a,(menu_id)
	ld (hl),a
	ret
; B0A7h. DE is the origin, H the column step and L the rows per column. Returns the origin of cell menu_cells in DE, 10h pixels per row.
cell_xy:
	ld a,(menu_cells)
cell_xy_column:
	sub l
	jr c,cell_xy_row
	ld c,a
	ld a,d
	add a,h
	ld d,a
	ld a,c
	jr cell_xy_column
cell_xy_row:
	add a,l
	rla
	rla
	rla
	rla
	and 0f0h
	add a,e
	ld e,a
	ret
; B0BEh. Copies the icon for menu_id from page 3 to DE, with the source from word_d708. Ids 1 and 2 are 32 wide, the rest 16, and those move 8 pixels right.
weapon_icon_draw:
	call word_d708
	push hl
	ld a,(menu_id)
	dec a
	ld bc,01010h
	cp 002h
	jr nc,icon_check_width
	ld b,020h
icon_check_width:
	ld a,b
	cp 010h
	jr nz,icon_copy
	ld a,d
	add a,008h
	ld d,a
icon_copy:
	pop hl
	jp hmmm_page3
; B0DCh. Copies the icon for menu_id. The snake egg, the owl egg and the brooch take the source from snake_egg_state, owl_egg_state and brooch_frame. Any other id uses word_a6cb.
equip_icon_draw:
	ld a,(menu_id)
	cp 00eh
	jr z,icon_0e
	cp 00fh
	jr z,icon_0f
	cp 010h
	jr z,icon_10
	call word_a6cb
icon_copy_16:
	ld bc,01010h
	jp hmmm_page3
icon_0e:
	call icon_0e_source
	jr icon_copy_16
; B0F9h. HL is the icon source: B090h for snake_egg_state of 0 or 1, C090h for 2, D090h for 3 or more.
icon_0e_source:
	ld hl,0b090h
	ld a,(snake_egg_state)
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
icon_0f:
	call icon_0f_source
	jr icon_copy_16
; B110h. Returns the word at icon_0f_table indexed by owl_egg_state.
icon_0f_source:
	ld a,(owl_egg_state)
	ld hl,icon_0f_table
	jp lookup_word
; B119h. Icon sources (X, Y) for the owl egg.
icon_0f_table:
	defw 0b090h,0b090h,0c090h,0d090h,0b0a0h,0c0a0h
icon_10:
	ld a,(brooch_frame)
	ld hl,icon_10_table
	call lookup_word
	jr icon_copy_16
; B130h. Icon sources (X, Y), indexed by brooch_frame.
; 0 is (10h, A0h), the freezer key. 1 and 3 are (F0h, 90h), the shape
; in between. 2 is (E0h, 90h), the brooch. 4 is (00h, A0h), the sauna key.
icon_10_table:
	defw 010a0h,0f090h,0e090h,0f090h,000a0h
; B13Ah. Fills the caption frame with 99h, then outlines it in color 7: (6, 8Eh), B4h by 2Ch.
caption_frame_draw:
	call caption_frame_fill
	ld hl,0068eh
	ld de,0b42ch
	jr frame_rect
; B145h. Outlines the box at (88h, 6Ah), 30h by 20h, in color 7.
extra_box_draw:
	ld hl,0886ah
	ld de,03020h
frame_rect:
	ld c,007h
	jp rect_page
; B150h. Returns when suppressor is clear. Otherwise copies the 16 by 16 icon at (E0h, 80h) on page 3 to (98h, 72h), inside extra_box_draw.
extra_icon_draw:
	ld a,(suppressor)
	or a
	ret z
	ld hl,pos_log
	ld de,09872h
	ld bc,01010h
	jp hmmm_page3
; B161h. Fills (0, 0), C0h by C2h, with color 0 on vram_page.
menu_clear:
	ld hl,00000h
	ld bc,0c0c2h
	jp hmmv_clear
; B16Ah. Fills the caption frame, (6, 8Eh) B4h by 2Ch, with 99h.
caption_frame_fill:
	ld hl,0068eh
	ld bc,0b42ch
	jr fill_caption_rect
; B172h. Fills the caption text area, (8, 90h) B0h by 28h, with 99h.
caption_blank:
	ld hl,00890h
	ld bc,0b028h
fill_caption_rect:
	ld a,099h
	jp hmmv_color
; B17Dh. Returns when E1D8h is 0. Otherwise jumps to rev_pair.
path_gfx:
	ld a,(0e1d8h)
	and a
	ret z
	jp rev_pair
; B185h. Per frame while the weapon menu is open: flip_sat_0a, discard_marks_weapon, weapon_menu_input, then upload_sat.
weapon_menu_tick:
	call flip_sat_0a
	call discard_marks_weapon
	call weapon_menu_input
	jp upload_sat_0a
; B191h. An F1 to F5 edge confirms the item under the cursor at weapon_confirm. Otherwise cursor_input runs with D 1 and E 6. After a move it blanks the caption, erases and steps the cursor, draws it again, refreshes the HUD copy and the count, and shows the caption of the new item. With no move it runs weapon_menu_idle.
weapon_menu_input:
	ld a,(func_edge)
	and 01fh
	jp nz,weapon_confirm
	ld de,00106h
	call cursor_input
	ld a,(menu_move)
	or a
	jr z,weapon_menu_idle
	call caption_blank
	call cursor_erase_weapon
	call cursor_step
	call cursor_draw_weapon
	call weapon_hud_draw
	ld c,007h
	call item_at_cursor
	ld (menu_item),a
	call weapon_count_show
	jp weapon_caption
; B1C2h. Runs discard_weapon. Trigger A on item 7 flips item7_option, moves the marker and plays sfx_cursor.
weapon_menu_idle:
	call discard_weapon
	ld a,(menu_item)
	cp 007h
	ret nz
	ld a,(input_edge)
	and 010h
	ret z
	ld a,(item7_option)
	xor 001h
	ld (item7_option),a
	call option_marker_draw
	jp sfx_cursor
; B1DFh. Per frame while the equipment menu is open: flip_sat_0a, clear_anthem_done_0a when menu_item is not 0Dh and anthem_hold is set, discard_marks_equip, equip_menu_input, path_run while menu_done is 0, then upload_sat.
equip_menu_tick:
	call flip_sat_0a
	ld a,(menu_item)
	cp 00dh
	jr z,equip_menu_marks
	ld a,(anthem_hold)
	or a
	jr z,equip_menu_marks
	call clear_anthem_done_0a
equip_menu_marks:
	call discard_marks_equip
	call equip_menu_input
	ld a,(menu_done)
	or a
	jr nz,equip_menu_upload
	call path_run
equip_menu_upload:
	jp upload_sat_0a
; B204h. Like weapon_menu_input with D 4 and E 6. An F1 to F5 edge confirms at equip_confirm.
equip_menu_input:
	ld a,(func_edge)
	and 01fh
	jp nz,equip_confirm
	ld de,00406h
	call cursor_input
	ld a,(menu_move)
	or a
	jr z,equip_menu_idle
	call caption_blank
	call cursor_erase_equip
	call cursor_step
	call cursor_draw_equip
	call equip_hud_draw
	ld c,007h
	call item_at_cursor
	ld (menu_item),a
	call equip_count_show
	jp equip_caption
; B235h. Runs discard_equip. Trigger A uses item 0Ch (item_0c_use) or one of the items 20h to 22h (heal_use).
equip_menu_idle:
	call discard_equip
	ld a,(input_edge)
	and 010h
	ret z
	ld a,(menu_item)
	cp 00ch
	jp z,item_0c_use
	ld hl,0d6b4h
	ld a,(menu_item)
	cp 020h
	jr z,heal_use
	ld hl,0d6b8h
	cp 021h
	jr z,heal_use
	ld hl,0d6bch
	cp 022h
	ret nz
; B25Dh. HL is the count byte of a ration. Refused at use_refused when frozen is set or player_health equals player_health_max. Otherwise it drops one with drop_equip_0a, removes the item when its count is empty, sets player_health to player_health_max, calls bar_0a and plays sfx_recover.
heal_use:
	ld a,(frozen)
	or a
	jr nz,use_refused
	push hl
	ld hl,player_health_max
	ld a,(hl)
	inc hl
	ld l,(hl)
	cp l
	pop hl
	jr z,use_refused
	ld a,(hl)
	or a
	ret z
	push hl
	ld a,(menu_item)
	call drop_equip_0a
	ld a,(menu_item)
	call equip_empty_0a
	pop hl
	call c,item_exhausted
	ld a,(player_health_max)
	ld (player_health),a
	call bar_0a
	jp sfx_recover
; B28Eh. Returns when discard_mode is set. Otherwise plays sfx_refuse.
use_refused:
	ld a,(discard_mode)
	or a
	ret nz
use_refused_sound:
	jp sfx_refuse
; B296h. HL is the record byte, cleared here. Blanks the item cell, clears the HUD slot when b3_arrival is 0, and continues into item_forget.
item_exhausted:
	ld (hl),000h
	ld de,00e1ch
	ld bc,02010h
	call cell_pos
	ld a,e
	sub 004h
	ld l,a
	ld a,d
	add a,00ah
	ld h,a
	ld bc,01010h
	call hmmv_clear
	ld a,(b3_arrival)
	or a
	jr nz,item_forget
	ld hl,0d8a4h
	call hud_slot_clear
; B2BBh. Removes menu_item from owned_list, clears menu_item and blanks the caption.
item_forget:
	ld a,(menu_item)
	call owned_remove
	xor a
	ld (menu_item),a
	call caption_blank
	jp caption_blank_item
; B2CBh. Item 0Ch. Refused with sfx_refuse when cold_on is 0. Otherwise it drops one at D664h, clears cold_on, sets story_cold_cured, clears story_cold_uncured and plays sfx_select.
item_0c_use:
	ld a,(cold_on)
	or a
	jr z,use_refused_sound
	ld a,(menu_item)
	call drop_equip_0a
	ld a,(menu_item)
	call equip_empty_0a
	ld hl,0d664h
	call c,item_exhausted
	xor a
	ld (cold_on),a
	ld hl,story_flags+(story_cold_cured>>3)
	set 7-(story_cold_cured&7),(hl)
	ld hl,story_flags+(story_cold_uncured>>3)
	res 7-(story_cold_uncured&7),(hl)
	jp sfx_select
; B2F4h. Clears menu_move, then reads input_edge. D is the highest column and E the highest row. A direction that can move stores 1 up, 2 down, 3 left or 4 right in menu_move and plays sfx_cursor.
cursor_input:
	xor a
	ld (menu_move),a
	ld a,(input_edge)
	and 00fh
	ret z
	rra
	jr c,move_up
	rra
	jr c,move_down
	rra
	jr c,move_left
	ld a,(menu_col)
	cp d
	ret nc
	ld a,004h
	ld (menu_move),a
	jp sfx_cursor
move_up:
	ld a,(menu_row)
	or a
	ret z
	ld a,001h
	ld (menu_move),a
	jp sfx_cursor
move_down:
	ld a,(menu_row)
	cp e
	ret nc
	ld a,002h
	ld (menu_move),a
	jp sfx_cursor
move_left:
	ld a,(menu_col)
	or a
	ret z
	ld a,003h
	ld (menu_move),a
	jp sfx_cursor
; B33Bh. BC is 3810h, the weapon cell pitch.
cursor_erase_weapon:
	ld bc,03810h
	jr cursor_erase
; B340h. BC is 2010h, the equipment cell pitch.
cursor_erase_equip:
	ld bc,02010h
; B343h. Copies the 8 by 8 block at (0, 0) over the cursor arrow, at cell_pos from (0Eh, 1Ch).
cursor_erase:
	ld de,00e1ch
	call cell_pos
	ld hl,00000h
	ld a,(vram_page)
	ld b,a
	rlca
	rlca
	or b
	ld bc,00808h
	jp hmmm
; B359h. Applies menu_move to menu_row and menu_col.
cursor_step:
	ld hl,menu_row
	ld a,(menu_move)
	dec a
	jr z,cursor_dec
	dec a
	jr z,cursor_inc
	ld hl,menu_col
	dec a
	jr z,cursor_dec
cursor_inc:
	inc (hl)
	ret
cursor_dec:
	dec (hl)
	ret
; B36Fh. BC is 3810h.
cursor_draw_weapon:
	ld bc,03810h
	jr cursor_draw
; B374h. BC is 2010h.
cursor_draw_equip:
	ld bc,02010h
; B377h. Draws the arrow at cell_pos from (0Eh, 1Ch).
cursor_draw:
	ld de,00e1ch
	call cell_pos
; B37Dh. Transparent 8 by 8 copy of the arrow at (50h, 38h) on page 3 to DE.
arrow_blit:
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	ld bc,00808h
	ld hl,05038h
	jp lmmm
; B38Fh. Returns when b3_arrival is set. Clears the HUD slot at (D8h, 74h), then copies the icon of the cursor cell, 20h by 10h, to (D0h, 74h).
weapon_hud_draw:
	ld a,(b3_arrival)
	or a
	ret nz
	ld hl,0d874h
	call hud_slot_clear
	ld de,00e1ch
	ld bc,03810h
	call cell_pos
	ld a,d
	add a,00ah
	ld h,a
	ld a,e
	sub 004h
	ld l,a
	ld de,0d074h
	ld bc,02010h
hud_blit_cell:
	push bc
	ld a,(vram_page)
	rrca
	rrca
	ld b,a
	rrca
	rrca
	or b
	or 008h
	pop bc
	jp lmmm
; B3C1h. Returns when b3_arrival is set. Clears the HUD slot at (D8h, A4h), then copies the icon of the cursor cell, 10h by 10h, to it.
equip_hud_draw:
	ld a,(b3_arrival)
	or a
	ret nz
	ld hl,0d8a4h
	call hud_slot_clear
	ld de,00e1ch
	ld bc,02010h
	call cell_pos
	ld a,d
	add a,00ah
	ld h,a
	ld a,e
	sub 004h
	ld l,a
	ld de,0d8a4h
	ld bc,01010h
	jr hud_blit_cell
; B3E5h. HL is X, Y. Fills 18h by 10h there, and 8 by 10h starting 8 pixels to the left, with 99h.
hud_slot_clear:
	push hl
	ld bc,01810h
	call fill_rect_99
	pop hl
	ld a,h
	sub 008h
	ld h,a
	ld bc,00810h
; B3F4h. Fills the rectangle HL, BC with 99h on vram_page.
fill_rect_99:
	ld a,099h
	jp hmmv_color
; B3F9h. Shows the count of menu_item: count_show with HL D600h and DE E088h.
weapon_count_show:
	ld hl,weapon_recs
	ld de,0e088h
	jr count_show
; B401h. DE is E0B8h. Ids outside 20h to 22h clear the count area. Otherwise HL is D638h and it runs count_show.
equip_count_show:
	ld de,0e0b8h
	ld a,(menu_item)
	cp 020h
	jp c,count_clear
	cp 023h
	jp nc,count_clear
	ld hl,equip_recs
count_show:
	ld a,(menu_item)
; B417h. A is the 1-based record and HL the table. Draws the BCD count with bcd_draw at DE on vram_page, then copies that 20h by 8 strip to the other page.
count_draw:
	dec a
	add a,a
	add a,a
	call add_hl_a
	inc hl
	inc hl
	push de
	call bcd_draw
	pop de
	ld h,d
	ld l,e
	ld bc,02008h
	jp hmmm_to_other
; B42Ch. DE is the origin of cell (0, 0), B the column pitch and C the row pitch. Adds menu_col * B to D and menu_row * C to E.
cell_pos:
	ld a,(menu_row)
	ld l,a
	ld a,(menu_col)
	ld h,a
	call cell_pos_x
	jr cell_pos_y
; B439h. Adds B to D, H times.
cell_pos_x:
	ld a,h
	or a
	ret z
	ld a,d
cell_pos_x_loop:
	add a,b
	dec h
	jr nz,cell_pos_x_loop
	ld d,a
	ret
; B443h. Adds C to E, L times.
cell_pos_y:
	ld a,l
	or a
	ret z
	ld a,e
cell_pos_y_loop:
	add a,c
	dec l
	jr nz,cell_pos_y_loop
	ld e,a
	ret
; B44Dh. An F1 to F5 edge in the weapon menu. Reads the item under the cursor. The three weapon vetoes can refuse it with sfx_refuse. Otherwise it saves the cursor, stores the item in equipped_weapon, calls save_held and load_handler, copies item7_option to plastic_timer, runs weapon_apply and closes the menu.
weapon_confirm:
	ld c,007h
	call item_at_cursor
	ld (menu_item),a
	call weapon_veto
	jp c,sfx_refuse
	call weapon_veto_active
	jp c,sfx_refuse
	call weapon_veto_state
	jp c,sfx_refuse
	ld de,weapon_cursor
	ld hl,menu_row
	ldi
	ldi
	ld de,equipped_weapon
	call item_store
	call save_held
	call load_handler
	ld a,(item7_option)
	ld (plastic_timer),a
	call weapon_apply
	ld a,(equipped_weapon)
	jp menu_close
; B48Ch. Dispatches equipped_weapon through jt_weapon_gfx.
weapon_apply:
	ld a,(equipped_weapon)
	call dispatch_a
; B492h. equipped_weapon 0 to 14. The loader in bank 2 for that weapon's graphics. The grenade and the gas share one.
jt_weapon_gfx:
	defw weapon_gfx_none,weapon_gfx_none,weapon_gfx_none,hdr_b030,weapon_gfx_none
	defw raw_b078,raw_b159,hdr_b04a,hdr_b060,weapon_gfx_none
	defw hdr_b030,raw_b1e6,room_0a,weapon_gfx_none,weapon_gfx_none
weapon_gfx_none:
	ret
; B4B1h. Carry set refuses the weapon in menu_item. The first situation that matches decides: discard_mode refuses 9, handler 0Bh or in_car refuse 0Ah and 5, in_jungle refuses 7 to 9, b3_arrival refuses 4 and up, near_id refuses 5, tile_kind or on_swamp refuse 3, 5 and 7 up, gfx_id 39h refuses 5, and pager 13h screen 5 with bosses+020h+actor.state 0Dh refuses 9.
weapon_veto:
	ld a,(discard_mode)
	or a
	jr nz,veto_9
	ld a,(player_state)
	cp 00bh
	jr z,veto_a_5
	ld a,(in_jungle)
	or a
	jr nz,veto_7_to_9
	ld a,(b3_arrival)
	or a
	jp nz,veto_from_4
	ld a,(in_car)
	or a
	jr nz,veto_a_5
	ld a,(near_id)
	or a
	jr nz,veto_5_near
	ld a,(tile_kind)
	and a
	jr nz,veto_tile
	ld a,(on_swamp)
	and a
	jr nz,veto_tile
	ld a,(gfx_id)
	cp 039h
	jr z,veto_5
	ld a,(pager_index)
	cp 013h
	jr nz,veto_allow
	ld a,(screen_id)
	cp 005h
	jr nz,veto_allow
	ld a,(bosses+020h+actor.state)
	cp 00dh
	jr z,veto_9
veto_allow:
	and a
	ret
; B501h. Carry set when equipped_item is 0Ah or 0Bh and menu_item is 5.
weapon_veto_active:
	ld a,(equipped_item)
	cp equip_box
	jr z,veto_5
	cp equip_bucket
	jr z,veto_5
	and a
	ret
veto_5:
	ld a,(menu_item)
	cp 005h
	jr nz,veto_allow
	scf
	ret
veto_9:
	ld a,(menu_item)
	cp 009h
	jr nz,veto_allow
	scf
	ret
veto_a_5:
	ld a,(menu_item)
	cp 00ah
	jr z,veto_refuse
veto_5_near:
	ld a,(menu_item)
	cp 005h
	jr z,veto_refuse
	and a
	ret
veto_7_to_9:
	ld a,(menu_item)
	cp 007h
	jr c,veto_allow_b
	cp 00ah
	jr nc,veto_allow_b
	ret
veto_tile:
	ld a,(menu_item)
	cp 003h
	jr z,veto_refuse
	cp 005h
	jr z,veto_refuse
	cp 007h
	jr nc,veto_refuse
veto_allow_b:
	and a
	ret
veto_refuse:
	scf
	ret
veto_from_4:
	ld a,(menu_item)
	cp 004h
	jr c,veto_allow_b
	scf
	ret
; B558h. Carry set when menu_item is 5 and crouched is set, player_state is act_crouch or 0Bh, or op_id is 4.
weapon_veto_state:
	ld a,(crouched)
	or a
	jr nz,state_veto_5
	ld a,(player_state)
	cp act_crouch
	jr z,state_veto_5
	cp 00bh
	jr z,state_veto_5
	ld a,(op_id)
	cp 004h
	jr z,state_veto_5
state_allow:
	and a
	ret
state_veto_5:
	ld a,(menu_item)
	cp 005h
	jr nz,state_allow
	scf
	ret
; B57Bh. An F1 to F5 edge in the equipment menu. Same steps as weapon_confirm with the five equipment vetoes and equipped_item as the target, then active_1_gfx, meters_set, two_0a unless equipped_weapon is 0Ch, and menu_close.
equip_confirm:
	ld c,007h
	call item_at_cursor
	ld (menu_item),a
	call equip_veto
	jp c,sfx_refuse
	call equip_veto_held
	jp c,sfx_refuse
	call equip_veto_room
	jp c,sfx_refuse
	call equip_veto_item2
	jp c,sfx_refuse
	call equip_veto_flag
	jp c,sfx_refuse
	ld de,equip_cursor
	ld hl,menu_row
	ldi
	ldi
	ld de,equipped_item
	call item_store
	call load_handler
	call active_1_gfx
	call meters_set
	ld a,(equipped_weapon)
	cp weapon_lighter
	call nz,two_0a
	ld a,(equipped_item)
	jp menu_close
; B5C8h. Returns when player_state is 0Bh. Otherwise jumps to load_by_id.
load_handler:
	ld a,(player_state)
	cp 00bh
	ret z
	jp load_by_id
; B5D1h. Carry set refuses menu_item. Item 9 is allowed only on pager 0Dh screen 5, and item 0Dh goes to veto_0d. For the rest the situation (gfx_id 39h, discard_mode, handler 0Bh, row_lock, in_car, near_id, in_jungle, tile_kind, on_swamp, pager) picks the refuse_* label whose chain of refused ids applies.
equip_veto:
	ld a,(menu_item)
	cp 009h
	jp z,veto_9_room
	cp 00dh
	jp z,veto_0d
	ld a,(gfx_id)
	cp 039h
	jr nz,equip_veto_free
	ld a,(screen_id)
	or a
	jp z,refuse_2
	jp refuse_2_a_b
equip_veto_free:
	ld a,(discard_mode)
	or a
	jp nz,refuse_1_c_2_a_b
	ld a,(player_state)
	cp 00bh
	jr z,refuse_2_1_a_b
	ld a,(row_lock)
	or a
	jr nz,refuse_d_2_1_a_b
	ld a,(in_car)
	or a
	jp nz,refuse_2
	ld a,(near_id)
	or a
	jp nz,refuse_2
	ld a,(in_jungle)
	or a
	jr nz,refuse_a_b
	ld a,(tile_kind)
	and a
	jr nz,refuse_1_a_b
	ld a,(on_swamp)
	and a
	jr nz,refuse_1_a_b
	ld a,(pager_index)
	cp 012h
	jr z,refuse_1_2
	cp 007h
	jr nz,equip_veto_pager13
	ld a,(story_flags+(story_forest_crossed>>3))
	bit 7-(story_forest_crossed&7),a
	jr z,refuse_2
equip_veto_pager13:
	cp 013h
	jr nz,equip_allow
	ld a,(screen_id)
	cp 005h
	jr nz,equip_allow
	ld a,(bosses+020h+actor.state)
	cp 00dh
	jr z,refuse_a_b
equip_allow:
	and a
	ret
; B649h. Carry set when the stinger is held and menu_item is 2, 0Ah or 0Bh.
equip_veto_held:
	ld a,(equipped_weapon)
	cp weapon_stinger
	jr nz,equip_allow
	ld a,(menu_item)
	cp 002h
	jr z,refuse
	cp 00ah
	jr z,refuse
	cp 00bh
	jr z,refuse
	and a
	ret
refuse_d_2_1_a_b:
	ld a,(menu_item)
	cp 00dh
	jr z,refuse
refuse_2_1_a_b:
	ld a,(menu_item)
	cp 002h
	jr z,refuse
refuse_1_a_b:
	ld a,(menu_item)
	dec a
	jr z,refuse
refuse_a_b:
	ld a,(menu_item)
	cp 00ah
	jr z,refuse
	cp 00bh
	jr z,refuse
	and a
	ret
refuse_1_c_2_a_b:
	ld a,(menu_item)
	cp 001h
	jr z,refuse
	cp 00ch
	jr z,refuse
refuse_2_a_b:
	ld a,(menu_item)
	cp 002h
	jr z,refuse
	cp 00ah
	jr z,refuse
	cp 00bh
	jr z,refuse
	and a
	ret
refuse_1_2:
	ld a,(menu_item)
	dec a
	jr z,refuse
refuse_2:
	ld a,(menu_item)
	cp 002h
	jr z,refuse
	and a
	ret
refuse:
	scf
	ret
veto_9_room:
	ld a,(pager_index)
	cp 00dh
	jr nz,refuse
	ld a,(screen_id)
	cp 005h
	jr nz,refuse
allow:
	and a
	ret
; B6BFh. Item 0Dh. Refused when row_lock is set, when item_0d_veto refuses, or when tape_uses has reached 0Ah. Otherwise it counts tape_uses up, clears tape_step and sets tape_on.
veto_0d:
	ld a,(row_lock)
	or a
	jr nz,refuse
	call item_0d_veto
	ret c
	ld a,(tape_uses)
	cp 00ah
	jr nc,refuse
	inc a
	ld (tape_uses),a
	xor a
	ld (tape_step),a
	ld a,001h
	ld (tape_on),a
	and a
	ret
; B6DFh. Carry set refuses item 0Dh here. tape_on, ultrabox_step, gfx_id 29h or 2, Prison B3, Prison B1, and Tower floor 30 refuse it. Zanzibar 3F, the Zanzibar rear, and the Tower rear refuse it on some screens.
item_0d_veto:
	ld a,(tape_on)
	or a
	jr nz,refuse
	ld a,(ultrabox_step)
	or a
	jr nz,refuse
	ld a,(gfx_id)
	cp 029h
	jr z,refuse
	cp 002h
	jr z,refuse
	ld a,(pager_index)
	cp zone_prison_b3
	jr z,refuse
	cp zone_prison_b1
	jr z,refuse
	cp zone_tower_floor_30
	jr z,refuse
	cp zone_zanzibar_3f
	jr z,veto_zanzibar_3f
	cp zone_zanzibar_rear
	jr z,veto_zanzibar_rear
	cp zone_tower_rear
	jr z,veto_tower_rear
	and a
	ret
veto_zanzibar_3f:
	ld a,(screen_id)
	cp 006h
	jr z,refuse
	and a
	ret
veto_zanzibar_rear:
	ld a,(screen_id)
	cp 010h
	jr c,allow
	cp 014h
	ret
veto_tower_rear:
	ld a,(screen_id)
	cp 00bh
	jr c,allow
	cp 00dh
	ret c
	cp 010h
	jr c,allow
	cp 012h
	ret
; B737h. Applies to item 2 only. Calls bank_04_05.spawn_block with bank 04 paged, and carry from it refuses. Tower floor 30 then refuses screens below 4 and the Tower roof refuses screen 0.
equip_veto_room:
	call refuse_2
	ret nc
	call page_8000_04
	call bank_04_05.spawn_block
	call after_123_a000_0a
	ret c
	ld b,004h
	ld a,(pager_index)
	cp zone_tower_floor_30
	jr z,veto_room_screen
	ld b,001h
	cp zone_tower_roof
	jr z,veto_room_screen
	and a
	ret
veto_room_screen:
	ld a,(screen_id)
	cp b
	ret
; B75Bh. Carry set for item 2 when gfx_id is 18h and screen_id is not 0.
equip_veto_item2:
	ld a,(menu_item)
	cp 002h
	jr nz,allow_b
	ld a,(gfx_id)
	cp 018h
	jr nz,allow_b
	ld a,(screen_id)
	or a
	jr z,allow_b
refuse_b:
	scf
	ret
allow_b:
	and a
	ret
; B773h. When story_bridge_reached is set and story_natasha_dead is clear, the binoculars and the cassette tape are refused.
equip_veto_flag:
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	jr z,allow_b
	ld a,(story_flags+(story_natasha_dead>>3))
	rra
	ccf
	ret nc
	ld a,(menu_item)
	cp 002h
	jr z,refuse_b
	cp 00dh
	jr z,refuse_b
	and a
	ret
; B78Dh. The gas mask goes to meters_item4 and the oxygen tank to meters_item7. Any other id converts player_oxygen_max with meter_to_20 and redraws it when DFF0h is clear (meter_c4 on pager 6), then does the same for the meter at gas_left_max when tile_kind is below 2 (meter_54 off pager 6).
meters_set:
	ld a,(equipped_item)
	cp equip_mask
	jp z,meters_item4
	cp equip_oxygen
	jr z,meters_item7
	ld hl,player_oxygen_max
	call meter_to_20
	ld a,(0dff0h)
	or a
	jr nz,meters_second
	call meter_redraw
	ld a,(pager_index)
	cp 006h
	call z,meter_c4
meters_second:
	ld hl,gas_left_max
	call meter_to_20
	ld a,(tile_kind)
	cp 002h
	ret nc
	call meter_redraw
	ld a,(pager_index)
	cp 006h
	jp nz,meter_54
	ret
; B7C8h. Returns when the type byte at HL is 20h. Otherwise stores 20h there and halves the next byte in steps of 2, to at least 2.
meter_to_20:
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
	jr nz,meter_store
	ld a,002h
meter_store:
	ld (hl),a
	ret
; B7DDh. Calls clear_80c0 and meter_frame, then rect_87 with A 20h.
meter_redraw:
	call clear_80c0
	call meter_frame
	ld a,020h
	jp rect_87
; B7E8h. Pager 6 jumps to rect_c4_0a. Any other pager jumps to rect_54_0a.
meter_frame:
	ld a,(pager_index)
	cp 006h
	jp nz,rect_54_0a
	jp rect_c4_0a
meters_item7:
	ld a,(tile_kind)
	cp 002h
	jr c,meters_item7_a
	ld hl,player_oxygen_max
	call meter_to_40
	call clear_80c0
	call rect_c4_0a
	call rect_87_c4
	jp meter_c4
meters_item7_a:
	ld a,040h
	ld hl,player_oxygen_max
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,gas_left_max
	ld a,(0dff0h)
	or a
	jr nz,meters_item7_b
	ld a,020h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
meters_item7_b:
	call meter_to_20
	call meter_redraw
	jp meter_54
; B82Ch. Returns when the type byte at HL is 40h. Otherwise stores 40h there and doubles the next byte, clearing bit 0.
meter_to_40:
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
meters_item4:
	ld a,(0dff0h)
	or a
	jr z,meters_item4_a
	ld hl,gas_left_max
	call meter_to_40
	call clear_80c0
	call rect_54_0a
	call rect_87_54
	jp meter_54
meters_item4_a:
	ld a,040h
	ld hl,gas_left_max
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,player_oxygen_max
	ld a,(tile_kind)
	cp 002h
	jr nc,meters_item4_b
	ld a,020h
	ld (hl),a
	inc hl
	ld (hl),a
	ret
meters_item4_b:
	call meter_to_20
	call meter_redraw
	jp meter_c4
; B872h. equipped_item of 1 jumps to unpack_lists_e200.
active_1_gfx:
	ld a,(equipped_item)
	cp equip_cigarettes
	jp z,unpack_lists_e200
	ret
; B87Bh. Stores menu_item at DE.
item_store:
	ld a,(menu_item)
	ld (de),a
	ret
; B880h. C is the rows per column. Returns in A and HL the id in owned_list at column menu_col and row menu_row.
item_at_cursor:
	ld a,(menu_col)
	or a
	jr z,item_index_add
	ld b,a
	xor a
item_index_loop:
	add a,c
	djnz item_index_loop
item_index_add:
	ld hl,menu_row
	add a,(hl)
	ld hl,owned_list
	call add_hl_a
	ld a,(hl)
	ret
; B897h. A is the chosen id. A nonzero id plays sfx_select. Then it redraws with redraw_0a, clears the actors at shots, menu_block and menu_open, clears hold, and sets menu_done, beam_timer and sonar_save to 1. beam_timer of 1 makes the next beam tick change pattern. sonar_save asks the next sonar tick to copy the background again. equipped_item 2 jumps to draw_followers_0a.
menu_close:
	or a
	call nz,sfx_select
	call redraw_0a
	call actors_clear
	xor a
	ld (menu_block),a
	ld (menu_open),a
	ld (hold),a
	inc a
	ld (menu_done),a
	ld (beam_timer),a
	ld (sonar_save),a
	ld a,(equipped_item)
	cp equip_binoculars
	jp z,draw_followers_0a
	ret
; B8BEh. Draws the rectangle HL, DE in color C on vram_page.
rect_page:
	ld a,(vram_page)
	jp rect
; B8C4h. Shows the caption of id 0.
caption_blank_item:
	xor a
	jr caption_blit
; B8C7h. Shows the caption of menu_item, then the options when it is 7.
weapon_caption:
	call weapon_caption_text
	jr weapon_options_draw
; B8CCh. Blits the caption of menu_item from the list table at 8046h.
weapon_caption_text:
	ld a,(menu_item)
caption_blit:
	ld hl,bank_32_33.slots_8042+4
	jp blit_c94
; B8D5h. Item 7 only. Outlines the box at (70h, 94h), 44h by 20h, draws the two option texts and the marker.
weapon_options_draw:
	ld a,(menu_item)
	cp 007h
	ret nz
	ld hl,07094h
	ld de,04420h
	ld c,007h
	call rect_page
	ld hl,option_text_a
	ld de,0809ah
	call list_blit
	ld hl,option_text_b
	ld de,080a6h
	call list_blit
; B8F8h. Copies the 8 by 18h strip at (62h, 9Ah) to (74h, 9Ah), then draws the arrow beside the option chosen by item7_option, at Y 9Ah or A6h.
option_marker_draw:
	ld a,(vram_page)
	ld b,a
	rlca
	rlca
	or b
	ld hl,0629ah
	ld de,0749ah
	ld bc,00818h
	call hmmm
	ld a,(item7_option)
	ld de,0749ah
	or a
	jr z,option_marker_blit
	ld e,0a6h
option_marker_blit:
	jp arrow_blit
option_text_a:
	defb 01dh,021h,013h,01eh,00dh,012h,0ffh
option_text_b:
	defb 01eh,013h,017h,00fh,01ch,0ffh
; B926h. Shows the caption of menu_item and, for ids 14h to 1Ch, the mark.
equip_caption:
	call equip_caption_text
	jr equip_mark_draw
; B92Bh. Blits the caption of menu_item from the list table at 8048h.
equip_caption_text:
	ld a,(menu_item)
	ld hl,bank_32_33.slots_8042+6
	jp blit_c94
; B934h. Ids 14h to 1Ch only. Copies the 8 by 8 block at (10h + 8 * (id - 14h), 0) to (3Ch, 94h).
equip_mark_draw:
	ld a,(menu_item)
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
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	ld bc,00808h
	ld de,03c94h
	jp lmmm
; B957h. Fills 60h bytes at shots with 0.
actors_clear:
	ld hl,shots
	ld bc,0005fh
	jp fill_byte
; B960h. HL is the record + 2, DE the position. The hundreds digit is the low nibble at HL, tens and units the byte before it. Leading zeros leave a gap. The record at D62Ch and b3_arrival set show no count (count_clear).
bcd_draw:
	push hl
	push de
	dec hl
	dec hl
	ld de,0d62ch
	and a
	sbc hl,de
	pop de
	pop hl
	jr z,count_clear
	ld a,(b3_arrival)
	or a
	jr nz,count_clear
	ld a,(hl)
	or a
	jr nz,bcd_hundreds
	dec hl
	ld a,(hl)
	or a
	jr z,count_clear
	inc hl
bcd_hundreds:
	ld a,(hl)
	or a
	jr nz,bcd_three
	push hl
	push de
	call count_clear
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
	jr nz,bcd_tens
	ld a,d
	add a,008h
	ld d,a
	ld a,(hl)
	jr digit_draw
bcd_tens:
	call digit_draw
	ld a,(hl)
	jr digit_draw
bcd_three:
	call digit_draw
	dec hl
	ld a,(hl)
	rra
	rra
	rra
	rra
	call digit_draw
	ld a,(hl)
	jr digit_draw
; B9B4h. Fills 18h by 10h at DE with 99h.
count_clear:
	ex de,hl
	ld bc,01810h
	jp hmmv_clear
; B9BBh. A is the digit, in the low nibble. Draws it at DE with digit_glyph and moves DE 8 pixels right.
digit_draw:
	and 00fh
	push hl
	call digit_glyph
	pop hl
	ld a,d
	add a,008h
	ld d,a
	ret
; B9C7h. Gets the glyph word for A from word_0a and draws it at DE with glyph_pair.
digit_glyph:
	push de
	call word_0a
	call glyph_pair
	pop de
	ret
; B9D0h. HL is the glyph word. Draws the half selected by L at DE, then the half selected by H 8 rows lower.
glyph_pair:
	push hl
	ld h,l
	call glyph_half
	pop hl
	ld a,e
	add a,008h
	ld e,a
; B9DAh. H is the source X. Copies the 8 by 8 block at (H, 68h) from page 3 to DE.
glyph_half:
	push de
	ld l,068h
	ld bc,00808h
	call hmmm_page3
	pop de
	ret
; B9E5h. equipped_weapon of 0 skips to hud_equip_draw. Otherwise it takes the icon source from the table at A6AFh in bank 38, draws it with hud_weapon_blit and the count at E088h, and continues at hud_equip_draw.
hud_weapon_draw:
	ld a,(equipped_weapon)
	or a
	jr z,hud_equip_draw
	dec a
	ld hl,bank_38.words_a6af
	call word_38
	call hud_weapon_blit
	ld a,(equipped_weapon)
	ld hl,weapon_recs
	ld de,0e088h
	call count_draw
	jr hud_equip_draw
; BA03h. Clears the HUD slot at (D8h, A4h), then runs hud_equip_draw.
hud_equip_redraw:
	ld hl,0d8a4h
	call hud_slot_clear
; BA09h. Returns when nothing is equipped. The icon source comes from the table at A6CBh in bank 38 and is drawn with hud_equip_blit. A ration also shows the count at E0B8h.
hud_equip_draw:
	ld a,(equipped_item)
	or a
	ret z
	dec a
	ld hl,bank_38.words_a6af+28
	call word_38
	call hud_equip_blit
	ld a,(equipped_item)
	ld de,0e0b8h
	cp equip_ration1
	ret c
	cp equip_empty35
	ret nc
	ld hl,equip_recs
	jp count_draw
; BA2Ah. HL is the icon source. Copies 10h by 10h to (D8h, A4h).
hud_equip_blit:
	ld de,0d8a4h
	ld bc,01010h
	jr hud_blit
; BA32h. HL is the icon source. Below the grenade it copies 20h by 10h to (D0h, 74h). Otherwise it copies 10h by 10h to (D8h, 74h).
hud_weapon_blit:
	ld de,0d074h
	ld bc,02010h
	ld a,(equipped_weapon)
	cp weapon_grenade
	jr c,hud_blit
	ld b,010h
	ld d,0d8h
hud_blit:
	ld a,(vram_page)
	rrca
	rrca
	rrca
	rrca
	and 030h
	or 0c8h
	jp lmmm
; BA51h. Returns when discard_mode is 0. Otherwise it runs blink_tick, clears the sprites, and checks the first two cells of owned_list, 10h pixels apart from (24h, 10h), with discard_mark_9.
discard_marks_weapon:
	ld hl,discard_mode
	ld a,(hl)
	or a
	ret z
	call blink_tick
	call clear_sprites
	ld b,002h
	ld de,02410h
	ld hl,owned_list
discard_marks_weapon_loop:
	push bc
	push de
	push hl
	ld a,(hl)
	or a
	call nz,discard_mark_9
	pop hl
	pop de
	pop bc
	inc hl
	ld a,e
	add a,010h
	ld e,a
	djnz discard_marks_weapon_loop
	ret
; BA78h. Returns unless A is 9. Puts the blink sprite in the DC00h table with mark_sprite_put and sets its colors in DA00h with mark_colors.
discard_mark_9:
	cp 009h
	ret nz
	ld hl,sprite_attr
	call mark_sprite_put
	ld hl,sprite_color
	jr mark_colors
; BA86h. HL is the sprite attribute slot. C is F0h or F8h by the blink phase in discard_blink. Calls put_sprite and put_edc.
mark_sprite_put:
	ld a,(discard_blink)
	or a
	ld c,0f0h
	jr z,mark_sprite_put_b
	ld c,0f8h
mark_sprite_put_b:
	call put_sprite
	jp put_edc
; BA96h. Fills the 16 color lines at HL with 0Ah, then the next 16 with 0Bh.
mark_colors:
	ld a,00ah
	ld bc,0000fh
	call fill_with
	inc hl
	inc de
	ld a,00bh
	ld bc,0000fh
	jp fill_with
; BAA8h. HL is discard_mode. Counts discard_blink_wait down. Every 4 ticks it reloads it and flips bit 0 of discard_blink.
blink_tick:
	inc l
	dec (hl)
	ret nz
	ld (hl),004h
	inc l
	ld a,(hl)
	xor 001h
	ld (hl),a
	ret
; BAB3h. Returns when discard_mode is 0. Otherwise it runs blink_tick, clears the sprites and walks the 23h cells of owned_list from (1Ch, 10h), marking each owned item with mark_slot. The sprite slots at DC00h and DA00h are kept in the shadow registers.
discard_marks_equip:
	ld hl,discard_mode
	ld a,(hl)
	or a
	ret z
	call blink_tick
	call clear_sprites
	exx
	ld hl,sprite_attr
	ld de,sprite_color
	exx
	ld b,000h
	ld de,01c10h
	ld hl,owned_list
discard_marks_equip_loop:
	ld a,(hl)
	or a
	push bc
	push de
	push hl
	call nz,mark_slot
	pop hl
	pop de
	pop bc
	inc hl
	inc b
	call mark_next
	ld a,b
	cp 023h
	jr c,discard_marks_equip_loop
	ret
; BAE5h. Adds 10h to E. After cells 7, 0Eh, 15h and 1Ch it adds 20h to D and sets E to 10h.
mark_next:
	ld a,e
	add a,010h
	ld e,a
	ld a,b
	cp 007h
	jr z,mark_next_column
	cp 00eh
	jr z,mark_next_column
	cp 015h
	jr z,mark_next_column
	cp 01ch
	ret nz
mark_next_column:
	ld a,d
	add a,020h
	ld d,a
	ld e,010h
	ret
; BB00h. A is the id. Ids 2, 3, 5, 8, 0Bh, 10h and 20h up get no mark. Otherwise it puts the mark sprite and colors at the next free slots and advances them.
mark_slot:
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
	call mark_sprite_put
	push hl
	exx
	pop hl
	push de
	exx
	pop hl
	call mark_colors
	inc hl
	push hl
	exx
	pop de
	exx
	ret
; BB2Bh. Returns when discard_mode is 0 or there is no trigger A edge. Items 9 and 0Bh play sfx_select and go to discard_apply with HL at D621h or D629h.
discard_weapon:
	ld a,(discard_mode)
	or a
	ret z
	ld a,(input_edge)
	and 010h
	ret z
	ld a,(menu_item)
	cp 009h
	jr z,discard_weapon_9
	cp 00bh
	ret nz
	call sfx_select
	ld hl,0d629h
	jr discard_apply
discard_weapon_9:
	call sfx_select
	ld hl,0d621h
	jr discard_apply
; BB50h. Returns when discard_mode is 0 or there is no trigger A edge. HL is the record of menu_item at D638h. Items 20h to 22h need player_health to equal player_health_max.
discard_equip:
	ld a,(discard_mode)
	or a
	ret z
	ld a,(input_edge)
	and 010h
	ret z
	ld a,(menu_item)
	dec a
	ld hl,equip_recs
	add a,a
	add a,a
	call add_hl_a
	ld a,(menu_item)
	cp 020h
	jr c,discard_apply_equip
	cp 023h
	jr nc,discard_apply_equip
	ld a,(player_health)
	ld b,a
	ld a,(player_health_max)
	cp b
	ret nz
	jr discard_apply_equip
; BB7Dh. HL is the record byte. Drops one with clear_held_0a. When the record is empty it clears the byte and erases the cell with discard_erase, HL D874h and BC 3810h.
discard_apply:
	push hl
	ld a,(menu_item)
	call clear_held_0a
	ld a,(menu_item)
	call slot_empty_0a
	pop hl
	ret nc
	ld (hl),000h
	ld hl,0d874h
	ld bc,03810h
	jr discard_erase
; BB96h. Plays sfx_select for a nonzero item, drops one with drop_equip_0a and tests it with equip_empty_0a. When the record is empty it clears the byte and erases the cell with discard_erase, HL D8A4h and BC 2010h.
discard_apply_equip:
	push hl
	ld a,(menu_item)
	or a
	call nz,sfx_select
	ld a,(menu_item)
	call drop_equip_0a
	ld a,(menu_item)
	call equip_empty_0a
	pop hl
	ret nc
	ld (hl),000h
	ld hl,0d8a4h
	ld bc,02010h
; BBB4h. HL is the HUD slot, BC the cell size. Blanks the cell, clears the HUD slot, removes menu_item from owned_list, clears menu_item, blanks the caption and shows the caption of id 0.
discard_erase:
	ld de,00e1ch
	push hl
	call cell_pos
	ld a,e
	sub 004h
	ld l,a
	ld a,d
	add a,00ah
	ld h,a
	ld bc,02010h
	call hmmv_clear
	pop hl
	call hud_slot_clear
	ld a,(menu_item)
	call owned_remove
	xor a
	ld (menu_item),a
	call caption_blank
	jp caption_blank_item
; BBDDh. Returns when discard_mode is 0 or any of the 31h records at D600h has its first byte set. Otherwise it ends the mode: sets story_gear_dropped, clears story_gear_burning, discard_mode, E1E8h and D7BBh, sets gear_dropped to FFh, clears the sprites and jumps to clear_pages_0a.
discard_check:
	ld a,(discard_mode)
	or a
	ret z
	ld hl,weapon_recs
	ld de,00004h
	ld b,031h
discard_check_loop:
	ld a,(hl)
	or a
	ret nz
	add hl,de
	djnz discard_check_loop
	ld hl,story_flags+(story_gear_dropped>>3)
	set 7-(story_gear_dropped&7),(hl)
	ld hl,story_flags+(story_gear_burning>>3)
	res 7-(story_gear_burning&7),(hl)
	xor a
	ld (discard_mode),a
	ld (0e1e8h),a
	ld (incoming_call),a
	ld hl,gear_dropped
	ld (hl),0ffh
	call clear_sprites
	jp clear_pages_0a
; BC0Fh. Pager 0Ah only. Sets E1C0h and E1C1h to 1.
cycle_start:
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld hl,0e1c0h
	ld (hl),001h
	inc hl
	ld (hl),001h
	ret
; BC1Eh. Pager 0Ah screen 0Eh only, with E1C0h set. Saves the 8 map cells at DE70h to E1C8h and fills them with 80h. Copies the 40h by 18h block at (40h, 68h) to (0, 0) on the other page and draws the three lines in color 0Eh.
cycle_save:
	call cycle_room
	ret nz
	ld a,(0e1c0h)
	and a
	ret z
; BC27h. Entry that skips the checks.
cycle_save_now:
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
	jp cycle_lines
; BC4Dh. Returns Z for pager 0Ah screen 0Eh.
cycle_room:
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(screen_id)
	cp 00eh
	ret
; BC59h. Pager 0Ah screen 0Eh only. E1C0h of 0 returns. 1 steps E1C1h through 1 to 0Eh and redraws the three lines in that color. Anything above 1 clears E1C0h, restores the map cells at DE70h from E1C8h and copies the block back from the other page.
cycle_tick:
	call cycle_room
	ret nz
	ld hl,0e1c0h
	ld a,(hl)
	cp 001h
	ret c
	jr z,cycle_color
	ld (hl),000h
	ld de,0de70h
	ld hl,0e1c8h
	ld bc,00008h
	ldir
	ld de,04068h
	ld hl,00000h
	ld bc,04018h
	jp hmmm_from_other
cycle_color:
	inc hl
	ld a,(hl)
	ld c,a
	inc a
	cp 00fh
	jr c,cycle_color_store
	ld a,001h
cycle_color_store:
	ld (hl),a
; BC8Ah. C is the color. Draws cycle_line at Y 6Ch, 74h and 7Ch.
cycle_lines:
	ld l,06ch
	call cycle_line
	ld l,074h
	call cycle_line
	ld l,07ch
; BC96h. L is Y. Draws 40h pixels from X 40h in color C on vram_page with line_x.
cycle_line:
	ld h,040h
	ld b,h
	ld a,(vram_page)
	push bc
	call line_x
	pop bc
	ret
; BCA2h. Clears the 16 slots at roadblock_slots. Zanzibar B1, tower
; floor 20, tower floor 30, the prison escape, or the tower stairs
; selects list 0 to 4. Floor 30 with boss_progress+5 of FFh loads none. boss_progress+5
; is byte 5 of the boss_progress block pack_8 saves, and no store of it is
; in the disassembly. door_load_p0e unlocks a door on that same
; value. Each record is 0Ah bytes, copied until FFh. The two bytes
; between records stay 0.
roadblock_load:
	ld hl,roadblock_slots
	ld bc,000bfh
	call fill_byte
	ld c,000h
	ld a,(pager_index)
	cp zone_zanzibar_b1
	jr z,roadblock_copy
	inc c
	cp zone_tower_floor_20
	jr z,roadblock_copy
	inc c
	cp zone_tower_floor_30
	jr z,roadblock_pick_0e
	inc c
	cp zone_prison_escape
	jr z,roadblock_copy
roadblock_pick_10:
	inc c
	cp zone_tower_stairs
	jr z,roadblock_copy
	ret
roadblock_pick_0e:
	ld a,(boss_progress+5)
	inc a
	ret z
roadblock_copy:
	ld a,c
	ld hl,roadblock_lists
	call lookup_word
	ld de,roadblock_slots
roadblock_copy_loop:
	ld a,(hl)
	inc a
	ret z
	ld bc,0000ah
	ldir
	inc de
	inc de
	jr roadblock_copy_loop
; BCE4h. Tower rear with gfx_id 31h clears the slots and loads list 5.
roadblock_load_0a:
	ld a,(pager_index)
	cp zone_tower_rear
	ret nz
	ld hl,roadblock_slots
	ld bc,000bfh
	call fill_byte
	ld a,(gfx_id)
	cp 031h
	ret nz
	ld c,005h
	jr roadblock_copy
; BCFDh. Six lists of roadblock records, ended by FFh. The bytes are
; the roadblock fields through save_x. Kind 1 runs down from y.
; Kind 2 runs right from x. Four hits clear a line.
; roadblock_show draws each one over the floor.
roadblock_lists:
	defw roadblock_p05,roadblock_p0d,roadblock_p0e,roadblock_p11,roadblock_p10,roadblock_p0a
; BD09h. Zanzibar B1. Screens 00, 03, and 06, the left column.
roadblock_p05:
; Screen 00, cell (2, 6). The lower passage.
	defb 001h,098h,090h,002h,006h,020h,004h,004h,000h,000h	; vertical, X 90h, Y 98h, 20h down
; Screen 03, cell (3, 6). The upper corridor.
	defb 001h,018h,050h,003h,006h,028h,004h,004h,000h,000h	; vertical, X 50h, Y 18h, 28h down
; The right passage.
	defb 001h,058h,090h,003h,006h,028h,004h,004h,000h,002h	; vertical, X 90h, Y 58h
; Screen 06, cell (4, 6). The upper corridor.
	defb 001h,018h,050h,004h,006h,028h,004h,004h,000h,000h	; vertical, X 50h, Y 18h
; The right shaft.
	defb 002h,070h,0a8h,004h,006h,018h,004h,004h,000h,002h	; horizontal, Y 70h, X A8h, 18h right
	defb 002h,080h,0a8h,004h,006h,018h,004h,004h,002h,002h	; horizontal, Y 80h
	defb 002h,090h,0a8h,004h,006h,018h,004h,004h,004h,002h	; horizontal, Y 90h
	defb 0ffh
; BD50h. Tower floor 20. Screens 01 through 04.
roadblock_p0d:
; Screen 01, cell (3, 7). The upper corridor.
	defb 001h,038h,060h,003h,007h,028h,004h,004h,000h,002h	; vertical, X 60h, Y 38h, 28h down
; Screen 02, cell (4, 6). The upper corridor.
	defb 001h,018h,050h,004h,006h,028h,004h,004h,000h,002h	; vertical, X 50h, Y 18h
; The lower corridor.
	defb 001h,098h,058h,004h,006h,020h,004h,004h,000h,008h	; vertical, X 58h, Y 98h, 20h down
; Screen 03, cell (4, 7). The lower corridor.
	defb 001h,098h,058h,004h,007h,020h,004h,004h,000h,004h	; vertical, X 58h, Y 98h
; Screen 04, cell (4, 8). The left corridor.
	defb 001h,038h,030h,004h,008h,028h,004h,004h,000h,002h	; vertical, X 30h, Y 38h, 28h down
	defb 0ffh
; BD83h. Tower floor 30. Screens 04 and 05, cells (3, 6) and
; (3, 7). White lines across the openings in those two rooms.
; The door between the rooms is open floor. Each line is 4 hits.
roadblock_p0e:
; Screen 05, cell (3, 7). Upper corridor.
	defb 001h,038h,018h,003h,007h,028h,004h,004h,000h,000h	; vertical, X 18h, Y 38h, 28h down
	defb 001h,038h,070h,003h,007h,028h,004h,004h,000h,002h	; vertical, X 70h
	defb 001h,038h,0b0h,003h,007h,028h,004h,004h,000h,004h	; vertical, X B0h
; Lower corridor.
	defb 001h,098h,018h,003h,007h,020h,004h,004h,000h,006h	; vertical, X 18h, Y 98h, 20h down
	defb 001h,098h,060h,003h,007h,020h,004h,004h,000h,008h	; vertical, X 60h
	defb 001h,098h,0b0h,003h,007h,020h,004h,004h,000h,00ah	; vertical, X B0h
; The two passages between those corridors.
	defb 002h,080h,024h,003h,007h,018h,004h,004h,002h,010h	; horizontal, Y 80h, X 24h, 18h right
	defb 002h,080h,084h,003h,007h,018h,004h,004h,004h,010h	; horizontal, X 84h
; Screen 04, cell (3, 6). Upper corridor.
	defb 001h,038h,040h,003h,006h,028h,004h,004h,000h,000h	; vertical, X 40h, Y 38h, 28h down
	defb 001h,038h,0b0h,003h,006h,028h,004h,004h,000h,002h	; vertical, X B0h
; Lower corridor.
	defb 001h,098h,040h,003h,006h,020h,004h,004h,000h,004h	; vertical, X 40h, Y 98h, 20h down
	defb 001h,098h,0b0h,003h,006h,020h,004h,004h,000h,006h	; vertical, X B0h
; The left shaft, then the middle passage.
	defb 002h,080h,004h,003h,006h,018h,004h,004h,002h,010h	; horizontal, Y 80h, X 04h, 18h right
	defb 002h,080h,064h,003h,006h,038h,004h,004h,004h,010h	; horizontal, X 64h, 38h right
	defb 0ffh
; BE10h. The prison escape. Screens 02, 03, and 04, the right column.
roadblock_p11:
; Screen 02, cell (2, 7). The upper opening.
	defb 002h,020h,05ch,002h,007h,028h,004h,004h,000h,000h	; horizontal, Y 20h, X 5Ch, 28h right
; Screen 03, cell (3, 7). The upper opening.
	defb 002h,028h,05ch,003h,007h,028h,004h,004h,002h,000h	; horizontal, Y 28h, X 5Ch
; The middle opening.
	defb 002h,070h,07ch,003h,007h,028h,004h,004h,004h,000h	; horizontal, Y 70h, X 7Ch
; Screen 04, cell (4, 7). The upper opening.
	defb 002h,048h,03ch,004h,007h,028h,004h,004h,006h,000h	; horizontal, Y 48h, X 3Ch
	defb 0ffh
; BE39h. The tower stairs. Drawn while stair_step is 2.
roadblock_p10:
; Screen 00, cell (2, 5). The shaft.
	defb 001h,038h,068h,002h,005h,058h,004h,004h,000h,000h	; vertical, X 68h, Y 38h, 58h down
; Screen 01, cell (2, 6). The corridor.
	defb 002h,050h,040h,002h,006h,060h,004h,004h,002h,000h	; horizontal, Y 50h, X 40h, 60h right
	defb 0ffh
; BE4Eh. Tower rear, gfx_id 31h, cell (2, 7): room 31 screen 2.
; The upper corridor. The infrared beams are the beam slots on
; screens 1 and 3.
roadblock_p0a:
	defb 001h,018h,030h,002h,007h,028h,004h,004h,000h,000h	; vertical, X 30h, Y 18h, 28h down
	defb 001h,018h,060h,002h,007h,028h,004h,004h,000h,002h	; vertical, X 60h
	defb 001h,018h,090h,002h,007h,028h,004h,004h,000h,004h	; vertical, X 90h
	defb 0ffh
; BE6Dh. Draws the white lines on the current screen. Returns when
; car_phase is set or player_state is act_inch_2. The tower stairs
; draw only while stair_step is 2. Walks the 16 slots.
roadblock_show:
	ld a,(car_phase)
	and a
	ret nz
	ld a,(player_state)
	cp act_inch_2
	ret z
	ld a,(pager_index)
	cp zone_tower_stairs
	jr nz,roadblock_show_scan
	ld a,(stair_step)
	cp 002h
	ret nz
roadblock_show_scan:
	ld ix,roadblock_slots
	ld b,010h
roadblock_show_loop:
	push bc
	ld a,(ix+roadblock.kind)
	and a
	call nz,roadblock_show_slot
	ld bc,0000ch
	add ix,bc
	pop bc
	djnz roadblock_show_loop
	ret
; BE9Ch. IX is a slot. Returns unless its cell is the player's.
; Keeps a 2-pixel strip of the floor on the other page, then draws
; the line in color 7, white. Kind 1 is line_y.
; Kind 2 is line_x.
roadblock_show_slot:
	ld bc,(cell0)
	ld a,(ix+roadblock.cell1)
	cp b
	ret nz
	ld a,(ix+roadblock.cell0)
	cp c
	ret nz
	call roadblock_rect
	ex de,hl
	ld b,002h
	ld a,(ix+roadblock.kind)
	dec a
	jr z,roadblock_show_draw
	ld a,b
	ld b,c
	ld c,a
roadblock_show_draw:
	call hmmm_to_other
	ld h,(ix+roadblock.x)
	ld l,(ix+roadblock.y)
	ld b,(ix+roadblock.length)
	ld c,007h
	ld a,(ix+roadblock.kind)
	dec a
	ld a,(vram_page)
	jp z,line_y
	jp line_x
; BED4h. Pushes Snake out of a line on this screen. Returns when
; edge_id or car_phase is set. The tower stairs push only while
; stair_step is 2. A slot whose cell matches goes to roadblock_hit_slot.
roadblock_hit:
	ld a,(edge_id)
	and a
	ret nz
	ld a,(car_phase)
	and a
	ret nz
	ld a,(pager_index)
	cp zone_tower_stairs
	jr nz,roadblock_hit_scan
	ld a,(stair_step)
	cp 002h
	ret nz
roadblock_hit_scan:
	ld ix,roadblock_slots
	ld b,010h
roadblock_hit_loop:
	push bc
	ld a,(ix+roadblock.kind)
	and a
	jr z,roadblock_hit_next
	ld de,(cell0)
	ld a,(ix+roadblock.cell0)
	cp e
	jr nz,roadblock_hit_next
	ld a,(ix+roadblock.cell1)
	cp d
	jr nz,roadblock_hit_next
	call roadblock_hit_slot
roadblock_hit_next:
	ld bc,0000ch
	add ix,bc
	pop bc
	djnz roadblock_hit_loop
	ret
; BF14h. IX is the slot. Kind 2 goes to roadblock_hit_row. Kind 1
; returns unless pos_y lies on the line. Standing, pos_x within 6
; of the line is pushed 6 away. Crouched, the reach is 0Eh and the
; push is still 6. The push usually leaves him outside that reach,
; so the next frame does not count unless he walks in again.
; delay counts each such frame. At 0 it reloads with 4, plays
; sfx_roadblock, and spends one hit. phase below 2 also stores 2
; at noise_wait. The fourth hit plays sfx_roadblock_break, clears
; the slot, and puts the saved strip back.
roadblock_hit_slot:
	ld a,(ix+roadblock.kind)
	dec a
	jp nz,roadblock_hit_row
	ld a,(pos_y)
	sub (ix+roadblock.y)
	cp (ix+roadblock.length)
	ret nc
	ld a,(crouched)
	and a
	ld de,0060ch
	jr z,roadblock_margin
	ld de,00e14h
roadblock_margin:
	ld a,(pos_x)
	ld b,(ix+roadblock.x)
	cp b
	jr nc,roadblock_far_side
	add a,d
	cp b
	ret c
	sub e
	jr roadblock_push_store
roadblock_far_side:
	sub d
	cp b
	ret nc
	add a,e
roadblock_push_store:
	ld (pos_x),a
roadblock_damage:
	dec (ix+roadblock.delay)
	ret nz
	ld (ix+roadblock.delay),004h
	call sfx_roadblock
	ld a,(phase)
	cp 002h
	jr nc,roadblock_break
	ld a,002h
	ld (noise_wait),a
roadblock_break:
	dec (ix+roadblock.hits)
	ret nz
	call sfx_roadblock_break
	ld a,(ix+roadblock.kind)
	ld (ix+roadblock.kind),000h
	call roadblock_rect
	ld b,002h
	dec a
	jr z,roadblock_restore
	ld a,b
	ld b,c
	ld c,a
roadblock_restore:
	jp hmmm_from_other
; BF7Ah. IX is a slot. D is x, E is y, H is save_x, L is save_y,
; and C is the length.
roadblock_rect:
	ld d,(ix+roadblock.x)
	ld e,(ix+roadblock.y)
	ld h,(ix+roadblock.save_x)
	ld l,(ix+roadblock.save_y)
	ld c,(ix+roadblock.length)
	ret
; BF8Ah. Kind 2. Returns unless pos_x lies on the line. Above the
; line, within 4, pos_y is pushed up 6. Below it, within 8, pos_y
; is pushed down 8. Crouched or standing, those margins stay.
; The hit then continues at roadblock_damage.
roadblock_hit_row:
	ld a,(pos_x)
	sub (ix+roadblock.x)
	cp (ix+roadblock.length)
	ret nc
	ld a,(crouched)
	and a
	ld de,00c10h
	jr z,roadblock_row_side
	ld de,01c20h
roadblock_row_side:
	ld a,(pos_y)
	ld b,(ix+roadblock.y)
	cp b
	jr nc,roadblock_row_far
	add a,004h
	cp b
	ret c
	sub 00ah
	jr roadblock_row_store
roadblock_row_far:
	sub 008h
	cp b
	ret nc
	add a,010h
roadblock_row_store:
	ld (pos_y),a
	jr roadblock_damage
; BFBCh. Called when player_health reaches 0. Returns when frozen is set. A ration selects HL as D6B4h, D6B8h or D6BCh, and any other id returns. Sets player_health to player_health_max. When the count is set it drops one with drop_equip_0a and equip_empty_0a, and when that empties the item it clears its count byte and equipped_item and clears the HUD slot.
heal_auto:
	ld a,(frozen)
	or a
	ret nz
	ld a,(equipped_item)
	ld b,equip_ration1
	cp b
	ld hl,0d6b4h
	jr z,heal_auto_use
	ld hl,0d6b8h
	inc b
	cp b
	jr z,heal_auto_use
	ld hl,0d6bch
	inc b
	cp b
	ret nz
heal_auto_use:
	ld a,(player_health_max)
	ld (player_health),a
	ld a,(hl)
	or a
	ret z
	push hl
	push bc
	ld a,b
	call drop_equip_0a
	pop af
	push af
	call equip_empty_0a
	pop bc
	pop hl
	ret nc
	xor a
	ld (hl),a
	ld (equipped_item),a
	ld a,(b3_arrival)
	or a
	ret nz
	ld hl,0d8a4h
	jp hud_slot_clear
