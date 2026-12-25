; Banks 4 and 5 at 8000h / A000h. page_pair_04 maps this window.

; Every actor, once a frame: whether he sees Snake (guard_sight), then his step, then
; his move. One who is in another kind of place than Snake (actor_elsewhere) only takes
; his step, and in an alert not even that. Guards at attention for the anthem are left
; out. A search whose time is over ends here.
actors_step:
	ld a,(phase)
	dec a
	jr nz,actors_step_all
	ld a,(search_left)
	and a
	call z,alert_off
actors_step_all:
	ld ix,actors
	ld b,018h
actors_step_loop:
	push bc
	ld a,(ix+actor.kind)
	ld b,a
	and a
	jr z,actors_step_next
	call actor_elsewhere
	dec b
	jr z,actors_step_go			; elsewhere, no alert
	dec b
	jr z,actors_step_next			; elsewhere, in an alert
	ld a,(ix+actor.kind)
	cp kind_boy
	jr nc,actors_step_see
	call at_attention
	jr c,actors_step_next
actors_step_see:
	call look_sector_far
	ld b,a
	call guard_sight
actors_step_go:
	call actor_run
	ld a,(ix+actor.move)
	and a
	call nz,actor_move_by
actors_step_next:
	ld de,00040h
	add ix,de
	pop bc
	djnz actors_step_loop
	ret
; 804Ah. Carry while the anthem plays (anthem_hold) and he is on Snake's screen. The
; first of them calls "attention".
at_attention:
	ld hl,anthem_hold
	ld a,(hl)
	ld c,a
	and a
	ret z
	call actor_cell
	jr nz,at_attention_no
	dec c
	jr nz,at_attention_yes
	inc (hl)
	call say_attention
at_attention_yes:
	scf
	ret
at_attention_no:
	or a
	ret
; 8061h. B is 0 when he is in the same kind of place as Snake. Otherwise it is 1, or 2
; in an alert.
actor_elsewhere:
	call place_test_keep
	ld b,000h
	ret nc
	inc b
	ld a,(phase)
	and a
	ret z
	inc b
	ret
; 806Fh. place_test with HL, DE and BC kept.
place_test_keep:
	push hl
	push de
	push bc
	call place_test_far
	pop bc
	pop de
	pop hl
	ret
; 8079h. L is pos_y and H is pos_x.
snake_pos:
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	ret
; 8082h. Moves him by his own move. Falls into actor_move_by.
actor_move_now:
	ld a,(ix+actor.move)
; 8085h. Moves him: bit 0 of A by dpos0, bit 1 by dpos1. BC is kept.
actor_move_by:
	push bc
	call actor_move_far
	pop bc
	ret
; 808Bh. Turns him right round: both words of his speed negated.
dpos_negate:
	call dpos_y_negate
; 808Eh. Negate the dpos1 word through 4442h.
dpos_x_negate:
	ld d,(ix+actor.dpos1)
	ld e,(ix+actor.dpos_x_frac)
	call negate_de
; 8097h. DE is stored in the dpos1 word.
dpos_x_put:
	ld (ix+actor.dpos1),d
	ld (ix+actor.dpos_x_frac),e
	ret
; 809Eh. Negate the dpos0 word through 4442h.
dpos_y_negate:
	ld d,(ix+actor.dpos0)
	ld e,(ix+actor.dpos_y_frac)
	call negate_de
; 80A7h. DE is stored in the dpos0 word.
dpos_y_put:
	ld (ix+actor.dpos0),d
	ld (ix+actor.dpos_y_frac),e
	ret
; 80AEh. Page bank 0E, call bank_0e.actor_move_word, and restore the A000 bank.
actor_move_far:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.actor_move_word
	jr a000_back
; 80BBh. Page bank 0E, call bank_0e.place_test, and restore the A000 bank.
place_test_far:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.place_test
	jr a000_back
; 80C8h. Page bank 0E, call bank_0e.look_sector, and restore the A000 bank. A is kept.
look_sector_far:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.look_sector
	jr a000_back
; 80D5h. Page bank 0E, call bank_0e.guard_at_open_door, and restore the A000 bank.
guard_at_open_door_far:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.guard_at_open_door
; 80E0h. The bank number saved in C is written back to the A000 slot.
a000_back:
	pop bc
	push af
	ld a,c
	jp page_a000
; 80E6h. Page bank 0E, call bank_0e.actor_cross_edge, and restore the A000 bank.
actor_cross_edge_far:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.actor_cross_edge
	jr a000_back
; 80F3h. Page bank 0E, call bank_0e.sprite_slots_free, and restore the A000 bank.
sprite_slots_free_far:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.sprite_slots_free
	jr a000_back
; 8100h. Z when cell0 and cell1 both match the actor.
actor_cell:
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
; 8107h. Z when cell1 alone matches the actor.
actor_cell1:
	ld a,(cell1)
	cp (ix+actor.cell1)
	ret
; 810Eh. One step of an actor, by kind. In an alert those in another kind of place do
; nothing, and a guard on another screen forgets what he was doing (move and state 0).
; Not the sleepers.
actor_run:
	ld a,(phase)
	ld b,a
	and a
	jr z,actor_run_here
	call place_test_keep
	ret c
actor_run_here:
	ld a,(ix+actor.kind)
	ld c,a
	cp kind_boy
	jr nc,actor_run_go
	ld a,b
	and a
	jr z,actor_run_go
	call actor_cell
	jr z,actor_run_go
	ld a,c
	cp kind_guard_sleep
	jr z,actor_run_go
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.state),a
	ret
actor_run_go:
	ld a,c
	and 07fh
	ld c,a
	call kind_page
	ld a,c
	ld hl,kind_handlers-2
	call dispatch_hl
pair_04_back:
	jp page_pair_04
; 8148h. kind_guard_green, or a kind of 0Ah or above, pages bank 08. Any other kind returns with the bank as it was.
kind_page:
	cp kind_guard_green
	jp z,page_a000_08
	cp 00ah
	jp nc,page_a000_08
	ret
; 8153h. Colors of his sprites, with bank 08 paged. Returns through pair 04.
actor_colors_load:
	call page_a000_08
	call actor_colors
actor_colors_ret:
	jr pair_04_back
; 815Bh. One handler per kind, index base 1. Kind 3 and kinds 0Ah and up run
; with bank 08 at A000h (kind_page). The rest are guard_run. The three zero words
; are kinds nothing makes (docs/UNUSED.md).
kind_handlers:
	defw guard_run                 ; kind_guard
	defw guard_run                 ; kind_guard_tail
	defw bank_08.beret_run      ; kind_guard_green
	defw guard_run                 ; kind_mask_z3f
	defw guard_run                 ; kind_mask_z3f_2
	defw guard_run                 ; kind_guard_4f16
	defw guard_run                 ; kind_mask_prison
	defw guard_run                 ; kind_guard_4f02
	defw guard_run                 ; kind_guard_4f08
	defw bank_08.sleeper_run      ; kind_guard_sleep
	defw bank_08.sauna_man_run       ; kind_sauna_man
	defw bank_08.still_guard_run     ; kind_guard_still
	defw 0                       ; kind_unused_0d
	defw 0                       ; kind_unused_0e
	defw 0                       ; kind_unused_0f
	defw bank_08.child_run   ; kind_boy
	defw bank_08.child_run   ; kind_girl
	defw bank_08.hamster_run     ; kind_hamster
	defw bank_08.naval_mine_run      ; kind_naval_mine
	defw bank_08.tank_run      ; kind_tank
	defw bank_08.camera_y        ; kind_camera
	defw bank_08.pigeon_run      ; kind_pigeon
	defw bank_08.pigeon_run      ; kind_pigeon_shadow
	defw bank_08.bag_follow      ; kind_trash_bag
; 818Bh. The sprite colors of every actor on Snake's screen. A camera held in place is
; drawn into the map instead. The sleepers have no sprites.
actors_colors_all:
	ld ix,actors
	ld b,018h
actors_draw_loop:
	push bc
	ld a,(ix+actor.kind)
	ld c,a
	and a
	jr z,actors_draw_next
	cp kind_guard_sleep
	jr z,actors_draw_next
	call actor_cell
	jr nz,actors_draw_next
	ld a,c
	cp kind_camera
	jr nz,actors_draw_colors
	ld a,(ix+actor.state)
	cp 003h
	jr nz,actors_draw_colors
	call camera_draw_far
	jr actors_draw_next
actors_draw_colors:
	call actor_colors_load
actors_draw_next:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz actors_draw_loop
	ret
; 81BFh. Unpack the pattern and return through bank 0E.
actor_colors_load_0e:
	call actor_colors_load
	jp page_a000_0e
; 81C5h. Claims his sprite slots and unpacks the colors of each into sprite_color, from
; the list of his kind. Guards with gas masks (guards_masked) have another.
actor_colors:
	call sprite_slots_claim
	ld a,(ix+actor.kind)
	ld c,a
	ld hl,bank_08.kind_colors-2
	call lookup_word
	ld a,c
	cp 001h
	jr nz,actor_colors_slots
	ld a,(guards_masked)
	and a
	jr z,actor_colors_slots
	ld hl,bank_08.guard_colors_masked
actor_colors_slots:
	call sprite_slots_addr
	ex de,hl
	ld b,012h
actor_colors_loop:
	ld a,(hl)
	and a
	ret z
	push hl
	push de
	push bc
	ld h,000h
	dec a
	ld l,a
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,sprite_color+0a0h
	add hl,bc
	ex de,hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ex de,hl
	call unpack
	pop bc
	pop de
	pop hl
	inc hl
	inc de
	inc de
	djnz actor_colors_loop
	ret
; 820Ah. Claims free slots of actor_flags, as many as his kind needs, and writes their
; numbers (from 1) to his sprite_slots. The first of an even number is at an even
; address, so pairs stay together. The nude man takes one more, for the black dot.
sprite_slots_claim:
	call sprite_slots_addr
	ex de,hl
	push hl
	ld bc,00011h
	call fill_byte
	pop de
	call sprite_slots_count
	ld a,c
	ex af,af'
	ld hl,actor_flags
	ld bc,01600h
sprite_slots_loop:
	ld a,(hl)
	and a
	jr nz,sprite_slots_next
	ld a,c
	rra
	jr c,sprite_slots_take
	ld a,l
	rra
	jr c,sprite_slots_next
sprite_slots_take:
	ld (hl),001h
	ld a,b
	sub 016h
	neg
	inc a
	ld (de),a
	inc e
	inc c
	ex af,af'
	cp c
	jr z,sprite_slots_dot
	ex af,af'
sprite_slots_next:
	inc hl
	djnz sprite_slots_loop
sprite_slots_dot:
	ld a,(ix+actor.kind)
	cp kind_sauna_man
	ret nz
	ld hl,actor_flags
	ld b,016h
sprite_slots_dot_loop:
	ld a,(hl)
	and a
	jr nz,sprite_slots_dot_next
	ld (hl),001h
	ld a,b
	sub 016h
	neg
	inc a
	ld (de),a
	ret
sprite_slots_dot_next:
	inc hl
	djnz sprite_slots_dot_loop
	ret
; 825Dh. C is how many sprites he has: 4 for the kinds below 10h, 12h for the tank, 1
; for the pigeon's shadow, 2 for the others.
sprite_slots_count:
	ld a,(ix+actor.kind)
	and 07fh
	ld c,004h
	cp 010h
	ret c
	ld c,001h
	cp 017h
	ret z
	inc c
	cp kind_tank
	ret nz
	ld c,012h
	ret
; 8273h. DE is IX+2Eh.
sprite_slots_addr:
	push ix
	pop de
	ld a,02eh
	jp add_de_a
; 827Bh. In an alert, a guard who gets to the edge of the screen or to an open door is
; gone. The last test ends a lasting alert (phase 3) on the map when no guard is on the
; screen. Zanzibar 4F screen 09h makes the test of the open door without an alert too.
guards_leave:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	jr nz,guards_leave_alert
	ld a,(screen_id)
	cp 009h
	jr z,guards_leave_all
guards_leave_alert:
	ld a,(phase)
	and a
	ret z
guards_leave_all:
	ld ix,actors
	ld b,018h
guards_leave_loop:
	push bc
	ld a,(ix+actor.kind)
	ld b,a
	and a
	jr z,guards_leave_next
	rla
	jr c,guards_leave_next
	ld a,b
	cp kind_sauna_man
	jr z,guards_leave_next
	ld a,(ix+guard.place)
	cp 002h
	ld c,0afh
	jr nz,guards_leave_edge
	ld c,0a7h
guards_leave_edge:
	ld a,(ix+actor.pos_y)
	sub 010h
	cp c
	jr nc,guards_leave_now
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b5h
	jr nc,guards_leave_now
	call guard_at_open_door_far
	jr nc,guards_leave_next
guards_leave_now:
	ld a,(phase)
	and a
	jr z,guards_leave_next
	ld a,(ix+actor.kind)
	cp kind_guard_sleep
	jr z,guards_leave_next
	cp kind_camera
	jr z,guards_leave_next
	call hunter_gone
	call sprite_slots_addr
	call guard_left
guards_leave_next:
	ld bc,00040h
	add ix,bc
	pop bc
	ld a,e
	add a,008h
	ld e,a
	djnz guards_leave_loop
	ld a,(phase)
	cp phase_lock
	ret c
	ld a,(gfx_id)
	and a
	ret nz
	call guard_on_screen_far
	ret c
	jp alert_end
; 82FDh. One of the guards an alert sent has left. When phase_wait of them have gone in
; a search, or its time is up, the search is over.
hunter_gone:
	push ix
	pop hl
	ld de,beam_actors
	call DCOMPR
	ret c
	ld a,(phase)
	dec a
	ret nz
	ld a,(search_left)
	and a
	jr z,alert_off
	ld hl,phase_wait
	ld a,(hl)
	and a
	jr z,alert_off
	dec (hl)
	ret nz
; 831Bh. Ends the alert, unless a guard is on Snake's screen.
alert_off:
	call guard_on_screen_far
	ret c
	xor a
	ld (phase),a
	jp area_song_back
; 8326h. A guard is killed: the sound, his slot freed, and one more loss in the alert
; (alert_guard_down). If it was the green beret Snake follows, the trail is lost too.
guard_killed:
	ld a,(ix+actor.kind)
	push af
	call sfx_knockout
	call actor_remove
	call alert_guard_down
	pop af
	cp kind_guard_green
	ret nz
	ld hl,beret_trail
	ld a,(hl)
	cp 002h
	ret nc
	xor a
	ld (hl),a
	ld (beret_trail_left),a
	ld a,(ix+guard.speed)
	cp 005h
	ret z
	jp area_song_start_04
; 834Ch. Frees the actor. A naval mine is marked in naval_mines_gone. The nude man, in
; an alert, clears sauna_man_room.
actor_remove:
	call sprite_slots_addr
	ld a,(ix+actor.kind)
	push af
	call actor_free
	pop af
	cp kind_naval_mine
	jr z,actor_remove_mine
	cp kind_sauna_man
	ret nz
	ld a,(phase)
	and a
	ret z
	xor a
	ld (sauna_man_room),a
	jp guard_sprites_load
actor_remove_mine:
	push ix
	pop hl
	ld de,naval_mines
	or a
	sbc hl,de
	ld b,006h
actor_remove_mine_loop:
	srl h
	rr l
	djnz actor_remove_mine_loop
	ld a,l
	and 007h
	ld hl,naval_mines_gone
	call add_hl_a
	ld (hl),001h
	ret
; 8387h. One of the guards sent has left, so another may come. Falls into actor_free.
guard_left:
	ld hl,alert_guards
	ld a,(hl)
	and a
	jr z,actor_free
	dec (hl)
; 838Fh. Frees his slot and his sprites. A sleeper's bed is drawn empty.
actor_free:
	push de
	push bc
	ld a,(ix+actor.kind)
	cp kind_guard_sleep
	push de
	call z,bed_draw_empty
	pop de
	ld (ix+actor.kind),000h
	ld hl,guards_here
	ld a,(hl)
	and a
	jr z,actor_free_slots
	dec (hl)
actor_free_slots:
	call sprite_slots_free_far
	pop bc
	pop de
	ld a,(ix+actor.kind)
	cp kind_guard_green
	ret nz
	jp area_song_start_04
; 83B5h. The empty bed (frame 5), if he is on Snake's screen.
bed_draw_empty:
	call actor_cell
	ret nz
	ld (ix+actor.frame),005h
	ld a,(bank_a000)
	push af
	call page_a000_08
	ld de,00001h
	call bank_08.sleeper_draw_other_lit
	pop af
	push af
	jp page_a000
; 83CFh. Whether this actor sees Snake, and raises the alert if so. B is the way he
; looks (look_sector). Not if he is on another screen, if Snake is hidden, on his way to
; the next screen or in a truck, if the alert is on already, or with the debug menu's
; flag. The mouse is looked for first (mouse_sight). A Snake in the box or the bucket
; who stands still goes unnoticed, but a guard within 30h of the box stops once per
; screen to test it (state 25h).
guard_sight:
	push bc
	ld a,(shots)
	cp fired_mouse
	call z,mouse_sight
	pop bc
	ld a,(dbg_unseen)
	and a
	ret nz
	ld a,b
	inc a
	ret z
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_camera
	jr z,guard_sight_camera
	cp 010h
	ret nc
	cp kind_guard_green
	jr nz,guard_sight_go
	ld a,(ix+guard.speed)
	and a
	ret nz
	jr guard_sight_go
; State 3 is the hold. The camera does not look.
guard_sight_camera:
	ld a,(ix+actor.state)
	cp 003h
	ret z
guard_sight_go:
	ld a,(edge_id)
	and a
	ret nz
	ld a,(phase)
	cp phase_alert
	ret nc
	ld a,(in_truck)
	cp 00dh
	jr z,guard_sight_cell
	and a
	jr z,guard_sight_hidden
	ld a,(phase)
	dec a
	ret nz
guard_sight_hidden:
	ld a,(hidden)
	and a
	ret nz
guard_sight_cell:
	call actor_cell
	ret nz
	xor a
	ld (ray_to_mouse),a
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_camera
	jp z,camera_sight
	ld a,(ix+actor.state)
	cp 008h
	ret z
	call guard_sight_ray
	ret c
	ld a,(phase)
	cp phase_alert
	jr nc,guard_sight_alert
	call no_hunters_here
	jr c,guard_sight_alert
	ld a,(equipped_item)
	cp equip_box
	jr z,guard_sight_box
	cp equip_bucket
	jr nz,guard_sight_alert
guard_sight_moved:
	ld a,(stopped)
	and a
	ret nz
guard_sight_alert:
	call box_mark_04
	jp raise_alert_far
guard_sight_box:
	ld a,(ix+actor.kind)
	cp 00ah
	jr nc,guard_sight_moved
	ld a,(ix+actor.state)
	sub 025h
	cp 002h
	jr c,guard_sight_moved
	ld a,(pos_y)
	sub (ix+actor.pos_y)
	jr nc,guard_sight_box_x
	neg
guard_sight_box_x:
	cp 030h
	jr nc,guard_sight_moved
	ld a,(pos_x)
	sub (ix+actor.pos_x)
	jr nc,guard_sight_box_near
	neg
guard_sight_box_near:
	cp 030h
	jr nc,guard_sight_moved
	ld hl,box_checked
	ld a,(hl)
	and a
	ret nz
	ld (hl),001h
	ld a,(ix+actor.move)
	ld (ix+actor.kept_move),a
	ld (ix+actor.move),000h
	ld a,(ix+actor.state)
	ld (ix+actor.kept_state),a
	ld (ix+actor.state),025h
	ret
; 84A4h. No carry when Snake is in the way he looks, and nothing is between them.
guard_sight_ray:
	xor a
	ld (ray_to_mouse),a
	push bc
	call snake_in_sector
	pop bc
	jp z,ray_to_snake
	scf
	ret
; A camera looks straight ahead. The box and the bucket fool it while Snake stands
; still.
camera_sight:
	ld a,(ix+actor.state)
	cp 003h
	ret nc
	ld a,b
	ld hl,camera_sight_steps
	call lookup_word
	ld a,l
	exx
	ld d,a
	ld e,000h
	ld a,(ix+actor.pos_y)
	sub 008h
	ld h,a
	ld l,(ix+actor.pos_y_frac)
	exx
	ld d,h
	ld e,000h
	ld h,(ix+actor.pos_x)
	ld l,(ix+actor.pos_x_frac)
	call step_ray
	ret c
	ld a,(equipped_item)
	sub equip_box
	cp 002h                       ; box or bucket
	jp nc,raise_alert_far
	ld a,(stopped)
	and a
	ret nz
	jp raise_alert_far
; Up, down, left, right. The low byte is the Y step and the high byte is the X step.
camera_sight_steps:
	defw 00f8h
	defw 0008h
	defw 0f800h
	defw 0800h
; 84F5h. A is the aim_ang sector. Z when it equals B.
snake_in_sector:
	push bc
	call snake_sector
	pop bc
	cp b
	ret
; 84FCh. HL is pos_y and pos_x. Falls into point_sector.
snake_sector:
	call snake_pos
; 84FFh. DE is the actor position. aim_angle_04 runs, then aim_sector returns the band.
point_sector:
	ld d,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	call aim_angle_04
; 8508h. aim_ang+10h divided by 20h. Eight sectors of 45 degrees, each
; centered on a compass point. 0 is right, 2 down, 4 left, and 6 up. The
; odd sectors are the diagonals between those.
aim_sector:
	ld a,(aim_ang)
	add a,010h
	ld c,000h
aim_sector_loop:
	sub 020h
	jr c,aim_sector_end
	inc c
	jr aim_sector_loop
aim_sector_end:
	ld a,c
	ret
ray_to_snake:
	call snake_pos
	ex de,hl
; 851Ch. The point is E (Y) and D (X). The step is halved until its longer part is below
; 8, then signed toward it. The ray starts at the actor's pos_x and pos_y-10h and falls
; into step_ray.
ray_to_point:
	ld b,000h
	ld a,e
	sub (ix+actor.pos_y)
	jr nc,ray_to_point_y
	neg
	set 0,b
ray_to_point_y:
	ld h,a
	ld l,000h
	ld a,d
	sub (ix+actor.pos_x)
	jr nc,ray_to_point_x
	neg
	set 1,b
ray_to_point_x:
	ld d,a
	ld e,000h
	call DCOMPR
	ld c,000h
	jr nc,ray_to_point_halve
	ld c,001h
	ex de,hl
ray_to_point_halve:
	srl h
	rr l
	srl d
	rr e
	ld a,h
	cp 008h
	jr nc,ray_to_point_halve
	ld a,c
	and a
	jr z,ray_to_point_sign
	ex de,hl
ray_to_point_sign:
	rr b
	call c,negate_hl
	rr b
	call c,negate_de
	push hl
	exx
	pop de
	ld a,(ix+actor.pos_y)
	sub 010h
	ld h,a
	ld l,(ix+actor.pos_y_frac)
	exx
	ld h,(ix+actor.pos_x)
	ld l,(ix+actor.pos_x_frac)
; 8571h. Steps until the point reaches the player, a blocked tile, or
; coordinate C0h. A blocked tile or C0h returns carry, a miss. Reaching
; the player box returns carry clear. Near the middle of the sector one
; tile is tested; toward either edge, three tiles 8 apart in Y. A soldier
; has no shorter limit.
step_ray:
	xor a
	ld (ray_steps),a
step_ray_loop:
	ld c,000h
	add hl,de
	ld a,h
	cp 0c0h
	ccf
	ret c
	exx
	ld c,000h
	add hl,de
	ld a,h
	cp 0c0h
	ccf
	ret c
	exx
	push hl
	ld l,a
	ld (ray_point),hl
	exx
	ld a,d
	exx
	rla
	ld b,003h
	ld a,(aim_ang)
	sub 008h
	and 01fh
	cp 010h
	jr nc,step_ray_width
	ld b,001h
step_ray_width:
	call ray_span
	pop hl
	ret c
	push hl
	ld hl,(ray_point)
	call ray_hit
	ld hl,ray_steps
	inc (hl)
	pop hl
	jr nc,step_ray_loop
	or a
	ret
; 85B4h. ray_to_mouse clear compares L with pos_y-4, within 18h, and H with
; pos_x-6, within 0Ch. Otherwise both axes are compared with pos_y and
; pos_x of the first shot through within_8.
ray_hit:
	ld a,(ray_to_mouse)
	and a
	jr nz,ray_hit_mouse
	ld a,(pos_y)
	sub 004h
	sub l
	cp 018h
	ret nc
	ld a,(pos_x)
	sub 006h
	sub h
	neg
	cp 00ch
	ret
ray_hit_mouse:
	ld a,(shots+actor.pos_y)
	sub l
	call within_8
	ret nc
	ld a,(shots+actor.pos_x)
	sub h
; 85DAh. Carry when A+8 is below 10h.
within_8:
	add a,008h
	cp 010h
	ret
; 85DFh. bosses+040h of boss_big_boss, kind_camera, or kind_guard_sleep calls ray_wall_counts first, and
; carry clear returns. tile_blocked is then called B times, adding 8 to L.
; Carry means every call hit.
ray_span:
	ld a,(bosses+040h)
	cp 00ah
	jr z,ray_span_loop
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_camera
	jr z,ray_span_near
	cp kind_guard_sleep
	jr nz,ray_span_loop
ray_span_near:
	push bc
	call ray_wall_counts
	pop bc
	ret nc
ray_span_loop:
	push bc
	call ray_blocked
	pop bc
	ret nc
	ld a,l
	add a,008h
	ld l,a
	djnz ray_span_loop
	scf
	ret
; 8607h. L at or above C0h returns carry. Otherwise the jump is to tile_blocked.
ray_blocked:
	ld a,l
	cp 0c0h
	ccf
	ret c
	jp tile_blocked
; 860Fh. Carry when a wall stops this ray. Near him it does not: for the first 3 steps
; of a sleeper, 5 of a camera that looks down, and 1 of the other cameras. With bit 7 of
; route set it never does.
ray_wall_counts:
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_guard_sleep
	ld b,003h
	jr z,ray_wall_counts_test
	ld a,(ix+actor.frame)
	ld b,001h
	dec a
	jr nz,ray_wall_counts_test
	ld b,005h
ray_wall_counts_test:
	ld a,(ix+guard.route)
	rla
	ccf
	ret nc
	ld a,(ray_steps)
	cp b
	ccf
	ret
; 8630h. A guard looks at the mouse Snake let go. If he sees it, he is fooled: "it's
; only a mouse". Once per mouse.
mouse_sight:
	ld a,(mouse_noticed)
	and a
	ret nz
	ld a,(phase)
	cp phase_alert
	ret nc
	ld a,(ix+actor.kind)
	and 07fh
	cp 010h
	ret nc
	call actor_cell
	ret nz
	push bc
	ld a,(shots+actor.pos_y)
	ld l,a
	ld a,(shots+actor.pos_x)
	ld h,a
	push hl
	call point_sector
	pop de
	pop bc
	cp b
	ret nz
	ld a,d
	add a,008h
	ld d,a
	ld a,e
	add a,008h
	ld e,a
	ld a,001h
	ld (ray_to_mouse),a
	call ray_to_point
	ret c
	ld a,001h
	ld (mouse_noticed),a
	jp say_a_mouse
; 8671h. alert_theme_on set returns. song_wait is cleared, alert_theme_on is set, and song_due
; is cleared. The kind byte at 8698h selects bgm_boss_fight_1 through bgm_boss_fight_4.
alert_theme_arm:
	ld hl,alert_theme_on
	ld a,(hl)
	and a
	ret nz
	xor a
	ld (song_wait),a
	inc a
	ld (alert_theme_on),a
	ld hl,00000h
	ld (song_due),hl
; 8685h. The song of the fight, by the kind of the boss. Played when the boss has had his say,
; and by alert_theme_arm when Snake comes back to a fight he left.
boss_fight_theme:
	ld a,(ix+actor.kind)
	ld hl,boss_fight_songs-1
	call lookup_byte
	call dispatch_a          ; word table follows

boss_fight_themes:
	defw bgm_boss_fight_1
	defw bgm_boss_fight_2
	defw bgm_boss_fight_3
	defw bgm_boss_fight_4
; The index above. It is read with the kind itself, index base 1.
boss_fight_songs:
	defb 001h,001h,003h,000h,002h,003h,000h,003h,003h,000h,003h
; 86A4h. alert_theme_on clear returns. It is cleared and 7A12h runs. Kind 1 returns
; through bank 0F. Kind 2 or 6 returns through bank 0A.
alert_theme_clear:
	ld hl,alert_theme_on
	ld a,(hl)
	and a
	ret z
	ld (hl),000h
	call area_song_start_04
	ld a,(ix+actor.kind)
	cp 001h
	jp z,page_a000_0f
	cp 002h
	jp z,page_a000_0a
	cp 006h
	jp z,page_a000_0a
	ret
; 86C2h. alert_theme_on is set, song_due is cleared, and the jump is to bgm_boss_intro.
alert_theme_set:
	ld a,001h
	ld (alert_theme_on),a
	ld hl,00000h
	ld (song_due),hl
	jp bgm_boss_intro
; 86D0h. When song A1h has ended, plays the song at HL, once.
song_a1_once:
	ld de,song_a1_over
	jr flag_once
; 86D5h. When the boss intro, song A6h, has ended, plays the song at HL, once: bgm_boss_talk,
; or bgm_helicopter for the helicopter.
boss_intro_once:
	ld de,boss_intro_over
flag_once:
	ld a,(de)
	and a
	ret z
	xor a
	ld (de),a
	jp (hl)
; 86DEh. Every second frame the walk picture changes. A is 0 then, otherwise not.
boss_anim_step:
	ld b,001h
	inc (ix+boss.anim)
	ld a,(ix+boss.anim)
	and b
	ret nz
	call walk_frame_flip
	xor a
	ret
; 86EDh. Kind must be 0Bh. ultrabox_step below 2 returns. The frame words are
; loaded, the record is written at sprite_attr+28h plus half the distance from
; bosses, and the pattern is unpacked at sprite_color+0A0h plus twice that distance.
ultrabox_draw_one:
	ld a,(ix+actor.kind)
	cp 00bh
	ret nz
	ld a,(ultrabox_step)
	cp 002h
	ret c
	call boss_patterns_find
	call boss_record_find
	push hl
	push ix
	pop hl
	ld de,bosses
	or a
	sbc hl,de
	ld a,l
	srl a
	ld de,sprite_attr+028h
	call add_de_a
	pop hl
	call boss_attr_put
	push ix
	pop hl
	ld de,bosses
	or a
	sbc hl,de
	add hl,hl
	ld de,sprite_color+0a0h
	add hl,de
	ex de,hl
	jp boss_colors
; 8728h. Takes his four sprites off the screen.
boss_sprites_hide:
	ld bc,0000fh
sprites_hide_4:
	ld hl,sprite_attr+028h
	ld a,0e0h
	jp fill_with
; 8733h. boss_sprites runs and the return is through bank 0E.
boss_sprites_0e:
	call boss_sprites
	jp page_a000_0e
; 8739h. sprite_attr+28h is filled with E0h. Kind 0 returns. A cell mismatch
; returns. The frame words are loaded and the pattern is unpacked at sprite_color+0A0h.
boss_sprites:
	call boss_sprites_hide
; 873Ch. The same without hiding the sprite_attr+28h sprites first.
boss_sprites_draw:
	ld a,(ix+actor.kind)
	and a
	ret z
	call actor_cell
	ret nz
	call boss_patterns_find
	call boss_record_find
	call boss_attr_draw
	jp boss_colors_draw
; 8751h. Bank 0E calls bank_0e.ultrabox_count and the return is through pair 04.
ultrabox_count_04:
	call page_a000_0e
	call bank_0e.ultrabox_count
	jr pair_04_ret
; 8759h. Bank 0E calls bank_0e.ultrabox_jump_back and the return is through pair 04.
ultrabox_jump_back_04:
	call page_a000_0e
	call bank_0e.ultrabox_jump_back
	jr pair_04_ret
; 8761h. DE is sprite_attr+28h. Falls into boss_attr_put.
boss_attr_draw:
	ld de,sprite_attr+028h
; 8764h. His four sprites, in two rows, from the record at HL. Written to DE and, for
; the flicker, to both picture numbers in scratch.
boss_attr_put:
	call page_a000_38
	exx
	push de
	push bc
	ld a,(hl)
	ld de,scratch
	push de
	ldi
	add a,004h
	ld (de),a
	inc de
	ld a,(hl)
	ldi
	add a,004h
	ld (de),a
	pop hl
	pop de
	pop bc
	exx
	push de
	exx
	pop de
	ld a,e
	add a,004h
	ld e,a
	exx
	ld b,002h
boss_attr_row:
	ld a,(ix+actor.pos_y)
	add a,(ix+boss.draw_dy)
	ld c,a
	ld a,(hl)
	add a,a
	ld a,0e0h
	jr z,boss_attr_y
	ld a,(hl)
	add a,c
boss_attr_y:
	ld (de),a
	exx
	ld (de),a
	inc de
	exx
	inc hl
	inc de
	ld a,(ix+actor.pos_x)
	add a,(hl)
	ld (de),a
	exx
	ld (de),a
	inc de
	exx
	inc hl
	inc de
	exx
	ld a,(hl)
	inc hl
	exx
	ld (de),a
	exx
	ld a,(hl)
	inc hl
	ld (de),a
	ld a,e
	add a,006h
	ld e,a
	exx
	ld a,e
	add a,006h
	ld e,a
	djnz boss_attr_row
pair_04_ret:
	jp page_pair_04
; 87C1h. HL' is the two patterns of this frame: a list by kind, or boss_patterns_80 for
; the explosion (frames 80h and up).
boss_patterns_find:
	call page_a000_38
	exx
	ld a,(ix+actor.kind)
	ld hl,bank_38.boss_pattern_lists-6
	call lookup_word
	ld a,(ix+actor.frame)
	cp 080h
	jr c,boss_patterns_frame
	ld hl,bank_38.boss_patterns_80
boss_patterns_frame:
	and 07fh
	add a,a
	call add_hl_a
	exx
	jr pair_04_ret
; 87E1h. HL is where the sprites of this frame lie, by kind, or for the explosion: a
; record of boss_frame_offsets.
boss_record_find:
	call page_a000_38
	ld a,(ix+actor.kind)
	ld hl,bank_38.boss_frame_lists-6
	call lookup_word
	ld a,(ix+actor.frame)
	cp 080h
	jr c,boss_record_frame
	ld hl,bank_38.boss_frames_80
boss_record_frame:
	and 07fh
	call add_hl_a
	ld a,(hl)
	ld hl,bank_38.boss_frame_offsets
	add a,a
	add a,a
	call add_hl_a
	jr pair_04_ret
; 8807h. DE is sprite_color+0A0h. Falls into boss_colors.
boss_colors_draw:
	ld de,sprite_color+0a0h
; 880Ah. The colors of a boss's sprites, unpacked at DE. By kind, except: frames 80h and
; up are the explosion, Black Color has Pettrovich's in frame 12h, Running Man his own
; from frame 8 on, and Big Boss flickers in flames from 14h on. Every other frame of a
; flash they are all white, or red with few hits left: below 18h for Red Blaster,
; Pettrovich and Big Boss, below 8 for the others. Night Sight does not flash.
; Predator's pose, frame 8, is drawn in black.
boss_colors:
	call page_a000_38
	ld a,(ix+actor.frame)
	ld b,a
	cp 082h
	ld hl,bank_38.sprite_colors_boss_frame_80
	jr c,boss_colors_kind
	ld hl,bank_38.sprite_colors_boss_frame_82
boss_colors_kind:
	ld a,b
	cp 080h
	jr nc,boss_colors_flash
	ld a,(ix+actor.kind)
	ld b,a
	ld hl,bank_38.boss_color_streams-2
	call lookup_word
	ld a,b
	cp boss_black_color
	jr z,boss_colors_black_color
	cp boss_running_man
	jr z,boss_colors_running_man
	cp boss_big_boss
	jr nz,boss_colors_flash
	ld a,(ix+actor.frame)
	cp 014h
	jr c,boss_colors_flash
	ld a,(ix+actor.timer)
	and 003h
	ld hl,bank_38.sprite_colors_flames
	call lookup_word
	jr boss_colors_flash
boss_colors_running_man:
	ld a,(ix+actor.frame)
	cp 008h
	jr c,boss_colors_flash
	ld hl,bank_38.sprite_colors_running_man_8
	jr boss_colors_flash
boss_colors_black_color:
	ld a,(ix+actor.frame)
	cp 012h
	jr nz,boss_colors_flash
	ld hl,bank_38.sprite_colors_pettrovich
boss_colors_flash:
	ld a,(ix+boss.flash)
	ld b,a
	and a
	jr z,boss_colors_put
	ld a,(ix+actor.kind)
	cp boss_night_sight
	jr z,boss_colors_put
	ld a,b
	rra
	jr c,boss_colors_put
	ld a,(ix+actor.kind)
	ld c,018h
	cp 006h
	jr z,boss_colors_hits
	cp boss_big_boss
	jr z,boss_colors_hits
	cp boss_pettrovich
	jr z,boss_colors_hits
	ld c,008h
boss_colors_hits:
	ld a,(ix+actor.hits)
	cp c
	ld hl,bank_38.sprite_colors_boss_flash
	jr nc,boss_colors_put
	ld hl,bank_38.sprite_colors_boss_flash_low
boss_colors_put:
	ex de,hl
	call unpack
	call page_pair_04
	ld a,(ix+actor.kind)
	cp boss_predator
	ret nz
	ld a,(ix+actor.frame)
	cp 008h
	ret nz
	ld hl,sprite_color+0a8h
	ld bc,00007h
	call fill_byte
	ld hl,sprite_color+0b8h
	ld bc,00027h
	jp fill_byte
; 88B7h. boss_heli draws the page-38 block. Any value other than
; boss_metal_gear returns. A cell mismatch returns. metal_gear_drawn set skips the first
; draw. Otherwise it is set, an 80h by 1 HMMV is issued on page 1, AA35h is
; unpacked to E900h, and the bytes are blitted until FFh. A 40h by 80h copy
; follows. bosses+actor.state below 6 returns. Otherwise a second copy runs and bank_0a.metal_gear_legs_put is
; called twice under bank 0A.
metal_gear_draw:
	ld a,(bosses)
	dec a
	jp z,heli_picture_draw
	dec a
	ret nz
	call boss_cell
	ret nz
	ld hl,metal_gear_drawn
	ld a,(hl)
	and a
	jr nz,metal_gear_put
	inc (hl)
	xor a
	ld h,a
	ld l,a
	ld bc,00080h
	ld d,001h
	call hmmv
	call page_a000_38
	ld hl,00302h
	ld (idx0),hl
	ld de,bank_38.metal_gear_cells_stream
	ld hl,unpack_buf
	call unpack
	ld hl,unpack_buf
	ld de,00000h
metal_gear_blit:
	ld a,(hl)
	ld b,a
	inc b
	jr z,metal_gear_copy
	call blit8_other
	inc hl
	ld a,d
	add a,008h
	ld d,a
	jr nc,metal_gear_blit
	ld a,e
	add a,008h
	ld e,a
	jr metal_gear_blit
metal_gear_copy:
	call page_pair_04
	ld h,000h
	ld l,h
	ld d,h
	ld b,h
	ld e,040h
	ld c,080h
	ld a,009h
	call hmmm
metal_gear_put:
	call metal_gear_ground_far
	ld a,(bosses+actor.state)
	cp 006h
	ret c
	ld hl,00040h
	ld de,03080h
	ld bc,06080h
	ld a,002h
	call hmmm
	call page_a000_0a
	ld a,(bosses+actor.frame)
	push af
	call bank_0a.metal_gear_legs_put
	pop af
	dec a
	and 003h
	call bank_0a.metal_gear_legs_put
	jp page_pair_04
; 8940h. IX is bosses. Z when the cells match.
boss_cell:
	ld ix,bosses
	jp actor_cell
; Copies the picture heli_picture_prepare made to the screen, on the helicopter's
; screen.
heli_picture_draw:
	call boss_cell
	ret nz
	ld hl,04800h
	ld de,00000h
	ld bc,03060h
	call hmmm_to_other
; 8957h. Draw heli_picture_cells, 6 columns by 0Ch rows, at (30h, 0).
heli_picture_build:
	ld de,03000h
; The helicopter's picture, 30h by 60h, in tiles at DE on the other page.
heli_picture_build_at:
	call page_a000_38
	ld hl,00303h
	ld (idx0),hl
	ld hl,bank_38.heli_picture_cells
	ld bc,00c06h
	call tiles_draw_grid
	jp page_pair_04
; 896Fh. C is the row length and B is the row count. Each byte is blitted
; 8 pixels to the right, and each row steps Y by 8.
tiles_draw_grid:
	push bc
	push de
	ld b,c
tiles_draw_grid_loop:
	ld a,(hl)
	call blit8_other
	inc hl
	ld a,d
	add a,008h
	ld d,a
	djnz tiles_draw_grid_loop
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz tiles_draw_grid
	ret
; 8986h. On the Zanzibar rear screen where the helicopter waits, before the fight, its
; picture is built at X 48h.
heli_picture_prepare:
	ld a,(pager_index)
	cp zone_zanzibar_rear
	ret nz
	ld hl,(cell0)
	ld a,l
	cp 008h
	ret nz
	ld a,h
	cp 007h
	ret nz
	ld hl,bosses
	ld a,(hl)
	cp 001h
	ret nz
	inc hl
	ld a,(hl)
	and a
	ld de,04800h
	jp z,heli_picture_build_at
	ret
; 89A8h. Bank 06 calls bank_06.metal_gear_walls and the A000 bank is restored.
metal_gear_walls_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.metal_gear_walls
	jr a000_back_2
; 89B4h. Bank 06 calls bank_06.metal_gear_ground and the A000 bank is restored.
metal_gear_ground_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.metal_gear_ground
a000_back_2:
	pop af
	push af
	jp page_a000
; 89C3h. Every boss, once a frame. In a room there is one, in the fourth slot, and
; Ultrabox has all four. Red Blaster and Night Sight go on while Snake rides the
; elevator.
bosses_step:
	call running_man_place_far
	ld ix,bosses
	ld a,(ultrabox_step)
	and a
	jr nz,bosses_step_all
	ld a,(ix+actor.kind)
	cp 006h
	jr z,bosses_step_room
	cp boss_night_sight
	jr z,bosses_step_room
	ld a,(car_phase)
	and a
	ret nz
bosses_step_room:
	ld a,(gfx_id)
	and a
	ld b,003h
	jr z,bosses_step_loop
	ld ix,bosses+060h
; 89ECh. One boss for one frame. Then flash counts down, and at 0 he can be hit again:
; not Night Sight, who has guard_wait, nor a boss with no hits left, nor an Ultrabox
; that is not on the floor. Metal Gear and Running Man flash the whole screen.
boss_slot_run:
	ld a,(ix+actor.kind)
	and a
	ret z
	call boss_run
	ld a,(ix+boss.flash)
	and a
	ret z
	dec (ix+boss.flash)
	jr nz,boss_flashing
	ld a,(ix+actor.kind)
	ld c,a
	cp boss_night_sight
	ret z
	cp 009h
	jr nz,boss_flash_over
	ld (ix+boss.draw_dy),000h
boss_flash_over:
	ld a,(ix+actor.hits)
	and a
	ret z
	ld a,c
	cp 00bh
	jr nz,boss_can_hit_again
	ld a,(ix+actor.state)
	sub 003h
	cp 004h
	ret nc
boss_can_hit_again:
	ld (ix+boss.can_hit),001h
	ret
boss_flashing:
	ld a,(ix+actor.kind)
	cp 002h
	jr z,boss_flash_screen
	cp boss_running_man
	ret nz
boss_flash_screen:
	ld a,(ix+boss.flash)
	jp screen_flash
bosses_step_all:
	ld b,004h
bosses_step_loop:
	push bc
	call boss_slot_run
	ld a,(ix+actor.kind)
	cp 00bh
	call z,ultrabox_draw_one
	ld bc,00020h
	add ix,bc
	pop bc
	djnz bosses_step_loop
	ret
; 8A4Bh. From state 20h on he is beaten, and boss_end_handlers runs. Below that
; boss_run_handlers does, by kind. Then he is drawn.
boss_run:
	ld a,(player_state)
	cp act_look
	jr z,boss_run_choking
	ld a,(ix+actor.state)
	sub 020h
	ld hl,boss_end_handlers
	jp nc,dispatch_hl
	ld a,(ix+actor.kind)
	dec a
	ld hl,boss_run_handlers
	call dispatch_hl
	jr boss_draw_kind
boss_run_choking:
	ld a,(ix+actor.state)
	cp 020h
	ret nc
boss_draw_kind:
	ld a,(ix+actor.kind)
	call dispatch_a          ; word table follows
; Indexed by the kind itself, so the first word is an empty slot.
boss_draw_handlers:
	defw boss_no_draw
	defw heli_draw
	defw boss_no_draw
	defw boss_sprites
	defw boss_sprites
	defw boss_no_draw
	defw red_blaster_draw
	defw predator_draw
	defw pettrovich_draw
	defw boss_sprites
	defw big_boss_draw
	defw boss_no_draw
; 8A8Dh. Indexed by the kind minus one.
boss_run_handlers:
	defw heli_run			; boss_heli
	defw metal_gear_run			; boss_metal_gear
	defw black_color_run			; boss_black_color
	defw running_man_run			; boss_running_man
	defw night_sight_run			; boss_night_sight
	defw red_blaster_run			; boss_red_blaster
	defw predator_run			; boss_predator
	defw pettrovich_run			; boss_pettrovich
	defw grey_fox_run			; boss_grey_fox
	defw big_boss_run			; boss_big_boss
	defw ultrabox_run			; boss_ultrabox
; 8AA3h. Bank 0A calls bank_0a.metal_gear_step and the return is through pair 04.
metal_gear_run:
	call page_a000_0a
	call bank_0a.metal_gear_step
	jr pair_04_ret_2
; 8AABh. Bank 0F calls bank_0f.heli_step and the return is through pair 04.
heli_run:
	call page_a000_0f
	call bank_0f.heli_step
	jr pair_04_ret_2
; 8AB3h. Bank 0E calls bank_0e.red_blaster_step and the return is through pair 04.
red_blaster_run:
	call page_a000_0e
	call bank_0e.red_blaster_step
pair_04_ret_2:
	jp page_pair_04
; 8ABCh. Bank 0E calls bank_0e.ultrabox_step_one and the return is through pair 04.
ultrabox_run:
	call page_a000_0e
	call bank_0e.ultrabox_step_one
	jr pair_04_ret_2
; 8AC4h. area_song_find_04 runs and HL is called.
area_song_play:
	call area_song_find_04
	jp (hl)
; 8AC8h. car_phase set returns. Otherwise boss_sprites runs.
red_blaster_draw:
	ld a,(car_phase)
	and a
	ret nz
	jp boss_sprites
; 8AD0h. Bank 0F calls bank_0f.heli_parts_draw and the return is through pair 04.
heli_draw:
	call page_a000_0f
	call bank_0f.heli_parts_draw
	jr pair_04_ret_2
boss_end_handlers:
	defw boss_beaten               ; state 20h
	defw boss_burst                ; state 21h
	defw boss_burst_wait                ; state 22h
	defw boss_end_drop                ; state 23h
	defw boss_end_free                ; state 24h
	defw boss_gone_door                 ; state 25h
	defw metal_gear_blast_1                 ; state 26h
	defw metal_gear_blast_2                 ; state 27h
	defw boss_burst_wait                ; state 28h
	defw metal_gear_blast_over               ; state 29h
	defw heli_flash               ; state 2Ah
	defw heli_explode                 ; state 2Bh
	defw boss_burst_wait                ; state 2Ch
	defw heli_debris                 ; state 2Dh
; 8AF4h. goal and move are cleared. boss_burst_on and busy are set. Kind 2
; sets the timer to 48h and the state to 26h. Kind 1 sets the timer to 18h
; and the state to 2Ah. boss_pettrovich stores 3 at slide_screens, calls warp_reset_04, and sets
; op_id to 0Dh. Any other kind sets the timer to 0Ch and the frame to 80h,
; unpacks FE00h, and calls boss_mark_beaten, boss_story_far, and boss_state_up. snd_stop_sfx runs
; and the jump is to bgm_boss_explosion, except for kind 2 and boss_pettrovich.
boss_beaten:
	call boss_mark_beaten
	xor a
	ld (ix+metal_gear.goal),a
	ld (ix+actor.move),a
	inc a
	ld (boss_burst_on),a
	ld (busy),a
	ld a,(ix+actor.kind)
	cp 001h
	jr z,boss_beaten_heli
	cp 002h
	jr z,boss_beaten_metal_gear
	cp boss_pettrovich
	jr z,boss_beaten_pettrovich
	ld (ix+actor.timer),00ch
	ld (ix+actor.frame),080h
	call boss_burst_load
	call boss_story_far
	call boss_state_up
	jr boss_explosion_song
boss_beaten_metal_gear:
	ld (ix+actor.timer),048h
	ld (ix+actor.state),026h
	ret
boss_beaten_heli:
	ld (ix+actor.timer),018h
	ld (ix+actor.state),02ah
	call actor_cell
boss_explosion_song:
	call snd_stop_sfx
	jp bgm_boss_explosion
boss_beaten_pettrovich:
	call boss_over
	ld a,003h
	ld (slide_screens),a
	call warp_reset_04
	ld a,00dh
	ld (op_id),a
	ret
; 8B52h. The timer counts down. While it is set, bits 0 and 1 both clear
; increments the frame, and boss_sprites runs. At 0, boss_burst_on is cleared, sprite_attr+28h
; is filled with E0h, the timer becomes 18h, and the state increments.
boss_burst:
	dec (ix+actor.timer)
	jr z,boss_burst_over
	ld a,(ix+actor.timer)
	and 003h
	jr nz,boss_burst_draw
	inc (ix+actor.frame)
boss_burst_draw:
	jp boss_sprites
boss_burst_over:
	xor a
	ld (boss_burst_on),a
	call boss_sprites_hide
boss_wait_18:
	ld (ix+actor.timer),018h
	jp boss_state_up
; 8B72h. The timer counts down and returns until it hits 0. boss_reward runs
; and sprite_attr+28h is filled. boss_night_sight, 0Ah, or 6 sets the state to 24h. Any other
; kind reloads the timer with 18h and increments the state.
boss_burst_wait:
	dec (ix+actor.timer)
	ret nz
	call boss_reward
	call boss_sprites_hide
	ld a,(ix+actor.kind)
	cp boss_night_sight
	jr z,boss_burst_no_drop
	cp 00ah
	jr z,boss_burst_no_drop
	cp 006h
	jr nz,boss_wait_18
boss_burst_no_drop:
	ld (ix+actor.state),024h
	ret
; 8B90h. The kind byte at 8BAAh selects the path. A zero byte calls
; bar_step and sfx_recover, so that kind raises rank. player_health is set
; from player_health_max, and the jump is to life_bar_draw_04.
boss_reward:
	ld a,(ix+actor.kind)
	ld hl,boss_no_rank-1
	call lookup_byte
	and a
	jr nz,boss_reward_health
	call bar_step
	call sfx_recover
boss_reward_health:
	ld a,(player_health_max)
	ld (player_health),a
	jp life_bar_draw_04
; One byte per boss kind, index base 1. 0 raises the rank as well as healing.
boss_no_rank:
	defb 000h,001h,000h,000h,000h,000h,000h,001h,001h,001h,000h
; 8BB6h. busy and can_hit are cleared. boss_big_boss compares screen_id
; with 0Ah, kind 9 with 2, kind 6 with 4, and any other kind with 3. A
; match stores 1 at busy. The state increments.
boss_end_free:
	xor a
	ld (busy),a
	ld (ix+boss.can_hit),a
	ld a,(ix+actor.kind)
	cp boss_big_boss
	ld b,00ah
	jr z,boss_end_free_test
	cp 009h
	ld b,002h
	jr z,boss_end_free_test
	inc b
	cp 006h
	jr nz,boss_end_free_test
	inc b
boss_end_free_test:
	ld a,(screen_id)
	cp b
	ret nz
	ld a,001h
	ld (busy),a
; 8BDCh. The state increments.
boss_state_up:
	inc (ix+actor.state)
; 8BDFh. Bosses with nothing to draw here.
boss_no_draw:
	ret
; 8BE0h. The boss is gone, and the way on opens: the third door for boss_big_boss, the
; first for any other.
boss_gone_door:
	ld a,(ix+actor.kind)
	cp boss_big_boss
	ld hl,doors+door.open_now
	jr nz,boss_gone_open
	ld hl,doors+020h+door.open_now
boss_gone_open:
	ld (hl),001h
	jr boss_gone
; 8BF1h. The timer counts down and returns until it hits 0. boss_black_color
; drops pin_card2, boss_running_man drops pin_card3, boss_predator drops
; pin_card8, and boss_grey_fox drops pin_cartridge. Any other kind returns.
; sfx_item_drop and boss_drop_pin run, then the kind is cleared. Clearing
; boss_grey_fox stores boss_big_boss at bosses+040h. Clearing boss_night_sight
; stores boss_pettrovich at bosses+020h.
boss_end_drop:
	dec (ix+actor.timer)
	ret nz
	ld a,(ix+actor.kind)
	cp boss_black_color
	ld c,pin_card2
	jr z,boss_end_drop_go
	inc c                       ; pin_card3
	cp boss_running_man
	jr z,boss_end_drop_go
	cp boss_predator
	ld c,pin_card8
	jr z,boss_end_drop_go
	cp boss_grey_fox
	ld c,pin_cartridge
	ret nz
boss_end_drop_go:
	call sfx_item_drop
	call boss_drop_pin
; His slot is free, and Snake can move. After Grey Fox comes Big Boss, and after Night
; Sight, Pettrovich.
boss_gone:
	ld a,(ix+actor.kind)
	ld b,a
	cp boss_grey_fox
	jr nz,boss_gone_night_sight
	ld a,001h
	ld (big_boss_on),a
	ld a,boss_big_boss
	ld (bosses+040h),a
boss_gone_night_sight:
	ld a,b
	cp boss_night_sight
	jr nz,boss_gone_clear
	ld a,boss_pettrovich
	ld (bosses+020h),a
boss_gone_clear:
	xor a
	ld (alert_theme_on),a
	ld (ix+actor.kind),a
	ld (ix+actor.state),a
	ld (busy),a
	ld a,b
	cp 001h
	ret z
	cp boss_pettrovich
	ret z
	ld bc,0000fh
	jp sprites_hide_4
; 8C4Ah. D is pos_x-8 and E is pos_y-8. The jump is to pin_04.
boss_drop_pin:
	ld a,(ix+actor.pos_x)
	sub 008h
	ld d,a
	ld a,(ix+actor.pos_y)
	sub 008h
	ld e,a
	jp pin_04
; 8C59h. The byte at boss_progress-1 plus the kind is set to FFh.
boss_mark_beaten:
	ld a,(ix+actor.kind)
	ld hl,boss_progress-1
	call add_hl_a
	ld (hl),0ffh
	ret
; 8C65h. boss_mark_beaten runs and falls into boss_story_far.
boss_beaten_story:
	call boss_mark_beaten
; 8C68h. Bank 06 calls bank_06.boss_story and the A000 bank is restored.
boss_story_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.boss_story
a000_back_3:
	pop af
	push af
	jp page_a000
; 8C77h. Bank 06 calls bank_06.running_man_place and the A000 bank is restored.
running_man_place_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.running_man_place
	jr a000_back_3
; 8C83h. Bank 0A calls bank_0a.blast_1_step. The timer counts down and returns until it
; hits 0. hdr_a81b_04 runs, the timer becomes 60h, goal is cleared,
; fox_fight_due is set, and the state increments.
metal_gear_blast_1:
	call page_a000_0a
	call bank_0a.blast_1_step
	call page_pair_04
	dec (ix+actor.timer)
	ret nz
	call hdr_a81b_04
	ld (ix+actor.timer),060h
	xor a
	ld (ix+metal_gear.goal),a
	inc a
	ld (fox_fight_due),a
	jp boss_state_up
; 8CA2h. Bank 0A calls bank_0a.blast_2_step and AE9Ch. While the timer is set, bit 0 of
; it selects the R#7 color. At 0 the color write runs with A clear, snd_stop_sfx
; and bgm_boss_explosion run, the screen turns off, the timer becomes 30h, and the
; state increments.
metal_gear_blast_2:
	call page_a000_0a
	call bank_0a.blast_2_step
	call bank_0a.metal_gear_wipe
	call page_pair_04
	dec (ix+actor.timer)
	jp nz,heli_flash_color
	xor a
	call screen_flash
	call boss_explosion_song
	call screen_off
	ld (ix+actor.timer),030h
	jp boss_state_up
; 8CC5h. IX is saved. The play bytes are cleared, busy is set, 80h bytes
; at CC80h are zeroed, and both pages are cleared. The screen is rebuilt
; with pos_y and pos_x at 60h and dir 2. sfx_catch_fire runs and the screen turns on.
metal_gear_blast_over:
	push ix
	call scroll_zero
	xor a
	ld (boss_burst_on),a
	ld (split_on),a
	ld (split_scroll),a
	ld (b3_arrival),a
	ld (rec_cartridge),a
	ld (equipped_item),a
	ld (equipped_weapon),a
	ld (resume_state),a
	ld (player_state),a
	ld (op_id),a
	ld (camo_mat),a
	inc a
	ld (busy),a
	ld hl,mines
	ld bc,0007fh
	call fill_byte
	ld a,boss_grey_fox
	ld (bosses+020h),a
	call boss_over
	ld d,000h
	call clear_page
	ld d,001h
	call clear_page
	call discard_start_04
	call redraw_04
	call panel_draw_04
	ld a,001h
	call screen_flash
	ld a,060h
	ld (pos_y),a
	ld (pos_x),a
	ld a,002h
	ld (dir),a
	call grey_fox_sprites_load
	call radar_draw_04
	call radar_column_in
	call vdp_wait
	ld bc,00600h
	call WRTVDP
	call sfx_catch_fire
	pop ix
	jp screen_on
; 8D40h. The timer counts down. Until it hits 0, bit 0 picks R#7 color
; 0Fh or 07h. At 0, 20h bytes at sprite_attr+28h are filled with E0h and the state
; increments.
heli_flash:
	dec (ix+actor.timer)
	jr z,heli_flash_over
heli_flash_color:
	ld a,(ix+actor.timer)
screen_flash:
	rra
	ld bc,00f07h
	jr c,screen_flash_put
	ld b,c
screen_flash_put:
	jp WRTVDP
heli_flash_over:
	ld bc,0001fh
	call sprites_hide_4
	jp boss_state_up
; 8D5Bh. boss_burst_on is cleared, FA00h is unpacked, bank 06 calls bank_06.heli_debris_start, and
; the timer reload runs.
heli_explode:
	xor a
	ld (boss_burst_on),a
	call heli_debris_load
	call page_a000_06
	call bank_06.heli_debris_start
	call page_pair_04
	jp boss_wait_18
; 8D6Eh. Bank 06 calls bank_06.heli_debris_run. Carry returns. Otherwise boss_mark_beaten runs and
; the kind is cleared.
heli_debris:
	call page_a000_06
	call bank_06.heli_debris_run
	call page_pair_04
	ret c
; 8D78h. boss_story_far runs and the kind is cleared.
boss_over:
	call boss_story_far
	jp boss_gone
; 8D7Eh. State 0. The first leg of his route.
route_start:
	call page_a000_08
	call route_find
	call route_pause
	call route_way
	call route_goal
	call page_pair_04
	ld a,003h
	ld (ix+guard.route_pos),a
actor_state_up:
	inc (ix+actor.state)
	ret
; 8D99h. The pager word at B050h is the list. route selects the word
; returned in HL.
route_find:
	ld a,(pager_index)
	ld hl,bank_08.guard_routes
	call lookup_word
	ld a,(ix+guard.route)
	jp lookup_word
; 8DA8h. Bank 08 calls bank_08.dark_screen_draw and the return is through pair 04.
dark_screen_draw_far:
	call page_a000_08
	call bank_08.dark_screen_draw
	jr route_back
; 8DB0h. State 4. The next leg of his route: three bytes, the way with the pause bit,
; the screen, and the place on it. At FFh the route starts again. A byte with bit 7 is a
; stop: he turns that way and looks about for 80h frames. The guard with the trash bag
; goes on with states 10h or 13h there.
route_next:
	call page_a000_08
	call route_find
	ld d,h
	ld e,l
	ld a,(ix+guard.route_pos)
	call lookup_byte
	inc a
	call z,route_again
	ld a,(hl)
	rla
	jr c,route_stop
	call route_pause
	call route_way
	call route_goal
	ld a,(ix+guard.route_pos)
	add a,003h
	ld (ix+guard.route_pos),a
	ld (ix+actor.state),001h
route_back:
	jp page_pair_04
; 8DDEh. route_pos is cleared and HL is exchanged with DE.
route_again:
	ld (ix+guard.route_pos),000h
	ex de,hl
	ret
route_stop:
	ld a,(hl)
	and 003h
	add a,a
	ld (ix+actor.frame),a
	ld (ix+guard.kept_frame),a
	call page_pair_04
	ld (ix+actor.move),000h
	ld (ix+actor.timer),080h
	inc (ix+guard.route_pos)
	ld a,(ix+actor.kind)
	cp 006h
	jp nz,actor_state_up
	ld (ix+actor.timer),020h
	ld a,(ix+guard.bag_trip)
	inc (ix+guard.bag_trip)
	rra
	ld a,010h
	jr nc,route_bag_put
	ld a,013h
route_bag_put:
	ld (ix+actor.state),a
	ret
; 8E19h. pause is 1 when bit 6 of the byte at HL is set.
route_pause:
	ld a,(hl)
	rla
	rla
	ld a,000h
	jr nc,route_pause_put
	inc a
route_pause_put:
	ld (ix+guard.pause),a
	ret
; 8E25h. guard_walk_08 runs and the return is through pair 04.
guard_walk_04:
	call guard_walk_08
	jr route_back
; 8E2Ah. guard_walk_08 runs. The return goes through banks 1-3 and pair 04,
; then through bank 0E.
guard_walk_0e:
	call guard_walk_08
	call after_123_pair_04
	jp page_a000_0e
; 8E33h. A is the low 2 bits of the byte at HL, and HL steps. Falls into
; guard_walk_08.
route_way:
	ld a,(hl)
	and 003h
	inc hl
; 8E37h. Bank 06 calls bank_06.guard_walk with A, and bank 08 is left mapped.
guard_walk_08:
	call page_a000_06
	call bank_06.guard_walk
	jp page_a000_08
; 8E40h. C selects a 4-byte record at DE. The bytes fill the dpos0 and
; dpos1 words. C below 2 sets move to 1. Any other C sets move to 2.
dpos_load:
	ld a,c
	add a,a
	add a,a
	call add_de_a
	ld a,(de)
	ld (ix+actor.dpos_y_frac),a
	inc de
	ld a,(de)
	ld (ix+actor.dpos0),a
	inc de
	ld a,(de)
	ld (ix+actor.dpos_x_frac),a
	inc de
	ld a,(de)
	ld (ix+actor.dpos1),a
	ld a,c
	cp 002h
	ld a,001h
	jr c,dpos_load_move
	inc a
dpos_load_move:
	ld (ix+actor.move),a
	ret
; 8E65h. The byte at HL is split into nibbles. goal_cell0 is the high
; nibble and goal_cell1 is the low nibble. The next byte is stored at
; goal.
route_goal:
	ld a,(hl)
	call split_nibble_de
	ld (ix+guard.goal_cell0),e
	ld (ix+guard.goal_cell1),d
	inc hl
	ld a,(hl)
	ld (ix+guard.goal),a
	ret
; 8E75h. E is the high nibble of A and D is the low nibble.
split_nibble_de:
	push af
	rrca
	rrca
	rrca
	rrca
	and 00fh
	ld e,a
	pop af
	and 00fh
	ld d,a
	ret
; 8E82h. Carry when he is on the screen of his goal and has come to it or past it.
; Otherwise he may cross to the next screen.
goal_reached:
	ld a,(ix+actor.cell0)
	cp (ix+guard.goal_cell0)
	jr nz,goal_not_reached
	ld a,(ix+actor.cell1)
	cp (ix+guard.goal_cell1)
	jr nz,goal_not_reached
	ld a,(ix+actor.move)
	rra
	ld a,(ix+actor.pos_y)
	ld b,(ix+actor.dpos0)
	jr c,goal_reached_axis
	ld a,(ix+actor.pos_x)
	ld b,(ix+actor.dpos1)
goal_reached_axis:
	ld c,(ix+guard.goal)
	rl b
	jr c,goal_reached_test
	neg
	sub 040h
	ld b,a
	ld a,c
	neg
	sub 040h
	ld c,a
	ld a,b
goal_reached_test:
	cp c
	ret c
goal_not_reached:
	call actor_cross_edge_far
	or a
	ret
; 8EBEh. Bank 06 calls bank_06.guard_reel and the A000 bank is restored.
guard_reel_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.guard_reel
a000_back_4:
	pop af
	push af
	jp page_a000
; 8ECDh. Bank 06 calls bank_06.guard_reel_tick and the A000 bank is restored.
guard_reel_tick_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.guard_reel_tick
	jr a000_back_4
; 8ED9h. kind_sauna_man or kind 0Ch, or a timer that hits 0, restores move, state,
; and frame from the saved bytes. hits becomes 3 and the timer
; becomes 10h. Otherwise, when tick is a multiple of 8, bank 06 calls
; guard_turn_step and the return is through pair 04.
guard_dazed:
	ld a,(ix+actor.kind)
	cp kind_sauna_man
	jr z,guard_reel_over
	cp 00ch
	jr z,guard_reel_over
	dec (ix+actor.timer)
	jr z,guard_reel_over
guard_turn_tick:
	ld a,(tick)
	and 007h
	ret nz
	jp guard_turn_step_04
guard_reel_over:
	ld a,(ix+actor.kept_move)
	ld (ix+actor.move),a
	ld a,(ix+actor.kept_state)
	ld (ix+actor.state),a
	ld a,(ix+guard.kept_frame)
	ld (ix+actor.frame),a
	ld (ix+actor.hits),003h
	ld (ix+actor.timer),010h
	ret
guard_turn_step_04:
	call page_a000_06
	call bank_06.guard_turn_step
	jp page_pair_04
; 8F16h. A guard in an alert, on Snake's screen. States 0 to 3: he runs, fires, runs.
guard_attack:
	call place_test_keep
	ret c
	ld a,(ix+actor.state)
	cp 008h
	jp z,guard_reel_tick_far
	cp 009h
	jp z,guard_dazed
	call dispatch_a          ; word table follows

guard_attack_states:
	defw attack_start
	defw attack_run
	defw attack_fire
	defw attack_go_on
guard_attack_states_end:
; 8F32h. State 0. After wait he runs toward Snake, along the longer way, for 8 to 17h
; frames.
attack_start:
	ld a,(ix+actor.wait)
	and a
	jr z,attack_start_go
	dec (ix+actor.wait)
	ret nz
attack_start_go:
	call snake_side
	call snake_axis
	and b
	call lowest_bit
	call guard_walk_08
	call rand_byte
	and 00fh
	add a,008h
	ld (ix+actor.timer),a
	jp actor_state_up
; 8F56h. State 1. At a wall, or when the time is up, he turns toward Snake and stops.
attack_run:
	call walls_around
	ld a,(ix+actor.frame)
	rrca
	and 003h
	ld b,001h
	jr z,attack_run_test
	dec a
	ld b,002h
	jr z,attack_run_test
	dec a
	ld b,004h
	jr z,attack_run_test
	dec a
	ld b,008h
attack_run_test:
	ld a,b
	and c
	jr nz,attack_run_turn
	dec (ix+actor.timer)
	jr nz,attack_run_on
attack_run_turn:
	call attack_way
	push af
	call step_back
	pop af
	call guard_walk_08
	ld (ix+actor.timer),004h
	ld a,(ix+actor.move)
	ld (ix+guard.route_move),a
	ld (ix+actor.move),000h
	jp actor_state_up
attack_run_on:
	ld b,004h
	jp walk_frame_tick_b
; 8F9Ah. A step back: his speed is negated and added once.
step_back:
	ld a,(ix+actor.move)
	ld b,a
	rra
	jr nc,step_back_x
	call dpos_y_negate
	jr step_back_go
step_back_x:
	call dpos_x_negate
step_back_go:
	ld a,b
	jp actor_move_by
; 8FADh. State 2. Four frames later he fires.
attack_fire:
	dec (ix+actor.timer)
	ret nz
	call guard_fire
	ld (ix+actor.timer),002h
	jp actor_state_up
; 8FBBh. State 3. Two frames later he runs on, for 10h to 1Fh frames.
attack_go_on:
	dec (ix+actor.timer)
	ret nz
	call rand_byte
	and 01fh
	or 010h
	ld (ix+actor.timer),a
	ld a,(ix+guard.route_move)
	ld (ix+actor.move),a
	ld (ix+actor.state),001h
	ret
; 8FD4h. A is the way to run: toward Snake on the longer axis if there is no wall, and
; otherwise the first or the second free way.
attack_way:
	call walls_around
	call snake_side
	call snake_axis
	and b
	ld d,a
	ld e,c
	ld hl,00400h
attack_way_loop:
	xor a
	rr e
	rla
	rr d
	jr nc,attack_way_next
	and a
	jr nz,attack_way_next
	ld a,l
	ret
attack_way_next:
	dec h
	inc l
	jr nz,attack_way_loop
	call rand_byte
	and 001h
	inc a
	ld d,a
	ld a,c
	ld b,003h
	ld e,000h
attack_way_free:
	rra
	jr c,attack_way_wall
	dec d
	jr z,attack_way_end
attack_way_wall:
	inc e
	djnz attack_way_free
attack_way_end:
	ld a,e
	ret
; 900Bh. The next walking picture, every 4, 3 or 2 frames by speed. The green beret's
; changes every frame when he runs. Falls into walk_frame_flip.
walk_frame_tick:
	ld a,(ix+guard.speed)
	and a
	ld b,004h
	jr z,walk_frame_tick_b
	dec b
	dec a
	jr z,walk_frame_tick_b
	dec b
	dec a
	jr z,walk_frame_tick_b
	dec b
	ld a,(ix+actor.kind)
	cp kind_guard_green
	ret nz
walk_frame_tick_b:
	inc (ix+guard.pace)
	ld a,(ix+guard.pace)
	cp b
	ret c
	ld (ix+guard.pace),000h
; 902Eh. Bit 0 of the frame toggles.
walk_frame_flip:
	ld a,(ix+actor.frame)
	rra
	ccf
	rla
	ld (ix+actor.frame),a
	ret
; 9038h. NZ when there is a wall ahead of him or behind him.
walls_on_axis:
	call walls_around
	ld a,(ix+actor.move)
	rra
	ld a,003h
	jr c,walls_on_axis_test
	ld a,00ch
walls_on_axis_test:
	and c
	ret
; 9047h. Move bit 0 uses pos_y, dpos0, and noise_y, inside A0h..BFh. Any other move uses pos_x, dpos1, and noise_x, inside B0h..B7h. Outside that window the return is carry clear. Inside it, dpos bit 7 set returns carry when the saved byte is below the position. Bit 7 clear returns carry when the saved byte is at or above it.
edge_cmp:
	exx
	ld hl,noise_y
	ld de,noise_x
	exx
	ld a,(ix+actor.move)
	rra
	ld bc,020a0h
	ld d,(ix+actor.dpos0)
	ld e,(ix+actor.pos_y)
	jr c,edge_in
	ld bc,008b0h
	ld d,(ix+actor.dpos1)
	ld e,(ix+actor.pos_x)
	exx
	ex de,hl
	exx
edge_in:
	ld a,e
	sub b
	cp c
	ret nc
	rl d
	exx
	ld a,(hl)
	exx
	jr c,edge_ge
	cp e
	ccf
	ret
edge_ge:
	cp e
	ret
; 907Ah. A is the index of the lowest set bit in the low 3 bits. None set returns 3.
lowest_bit:
	ld bc,00300h
lowest_bit_loop:
	rra
	jr c,lowest_bit_end
	inc c
	djnz lowest_bit_loop
lowest_bit_end:
	ld a,c
	ret
; 9085h. H is pos_y and L is pos_x.
snake_yx:
	call snake_pos
	ld a,h
	ld h,l
	ld l,a
	ret
; 908Ch. A is 3 when the pos_x distance is below the pos_y distance, and 0Ch otherwise.
snake_axis:
	call snake_yx
; 908Fh. DE is the actor pos_y and pos_x. A is 3 when the pos_x distance is below the pos_y distance, and 0Ch otherwise.
point_axis:
	ld d,(ix+actor.pos_y)
	ld e,(ix+actor.pos_x)
; 9095h. H and L are the distances from D and E. A is 3 when L is below H, and 0Ch otherwise.
longer_axis:
	ld a,h
	sub d
	jr nc,longer_axis_x
	neg
longer_axis_x:
	ld h,a
	ld a,l
	sub e
	jr nc,longer_axis_test
	neg
longer_axis_test:
	cp h
	ld a,003h
	ret c
	ld a,00ch
	ret
; 90A9h. Bit 0 of B is set when pos_y is below the actor, and bit 1 when it is not. Bit 2 is set when pos_x is below the actor, and bit 3 when it is not.
snake_side:
	call snake_yx
; 90ACh. H is pos_y and L is pos_x. The side bits are the same as snake_side.
point_side:
	ld d,(ix+actor.pos_y)
	ld e,(ix+actor.pos_x)
; 90B2h. D and E are the actor axes. The side bits are the same as snake_side.
point_side_from:
	ld b,000h
	ld a,h
	sub d
	jr nc,point_side_down
	set 0,b
	jr point_side_x
point_side_down:
	set 1,b
point_side_x:
	ld a,l
	sub e
	jr nc,point_side_right
	set 2,b
	ret
point_side_right:
	set 3,b
	ret
; 90C8h. C has a bit for each side of him with a wall: 1 up, 2 down, 4 left, 8 right.
; Two points are tested on each side. The bosses have their own points.
walls_around:
	ld h,(ix+actor.pos_x)
	ld l,(ix+actor.pos_y)
; 90CEh. The same around the point in H (X) and L (Y).
walls_around_at:
	ld c,000h
	call walls_beside
	push hl
	push ix
	pop hl
	ld de,bosses
	call DCOMPR
	ld de,wall_points
	jr c,walls_around_go
	ld de,wall_points_boss
walls_around_go:
	pop hl
	xor a
	ld (probe_wide),a
walls_test:
	ld b,004h
walls_test_loop:
	push hl
	push bc
	ld a,(de)
	add a,l
	ld l,a
	inc de
	ld a,(de)
	add a,h
	ld h,a
	inc de
	push de
	call wall_at
	pop de
	pop bc
	pop hl
	call c,walls_put
	djnz walls_test_loop
	or a
	ret
; 9104h. probe_wide clear uses bits 0 and 1. Set uses bits 2 and 3. B of 3 or more sets the first of the pair.
walls_put:
	ld a,(probe_wide)
	and a
	jr nz,walls_put_side
	ld a,b
	cp 003h
	jr c,walls_put_down
	set 0,c
	ret
walls_put_down:
	set 1,c
	ret
walls_put_side:
	ld a,b
	cp 003h
	jr c,walls_put_right
	set 2,c
	ret
walls_put_right:
	set 3,c
	ret
; 9120h. The left and right half of walls_around.
walls_beside:
	push hl
	push ix
	pop hl
	ld de,bosses
	call DCOMPR
	ld de,wall_points_side
	jr c,walls_beside_go
	ld de,wall_points_side_boss
walls_beside_go:
	pop hl
	ld a,001h
	ld (probe_wide),a
	jr walls_test
; 913Ah. Carry when the point at H (X) and L (Y) is closed. On Zanzibar rear screen 09h
; the limit is 30h.
wall_at:
	ld de,(lim0)
	push de
	ld a,(pager_index)
	cp zone_zanzibar_rear
	jr nz,wall_at_go
	ld a,(screen_id)
	cp 009h
	jr nz,wall_at_go
	ld e,030h
wall_at_go:
	ld (lim0),de
	call map_blocked
	pop de
	ld (lim0),de
	ret
; Four pairs added to actor pos_y then pos_x. IX below bosses uses the first list.
wall_points:
	defb 0f8h, 0fch, 0f8h, 003h, 002h, 0fch, 002h, 003h
wall_points_boss:
	defb 0f6h, 0fch, 0f6h, 003h, 004h, 0fch, 004h, 003h
; Same layout, used when probe_wide is set.
wall_points_side:
	defb 0fah, 0f8h, 0feh, 0f8h, 0fah, 007h, 0feh, 007h
wall_points_side_boss:
	defb 0fah, 0f5h, 000h, 0f5h, 0fah, 009h, 000h, 009h
; 917Ch. Snake has come to another screen. In the prison, on the stairs, on the first
; screens of Tower floor 10, and with Holly, the counters are set anew. Without an alert
; there is nothing more. A search ends once he is two screens from where it began. A
; lasting alert (phase 3) ends, but not in room 31h. An alert follows him: the guards of
; the new screen come for him, and more are sent.
alert_new_screen:
	ld a,(follow_mode)
	cp 004h
	jp z,guard_counts_clear
	ld a,(pager_index)
	cp zone_tower_stairs
	jp nc,guard_counts_clear
	cp zone_tower_floor_10
	jr nz,alert_new_screen_phase
	ld a,(screen_id)
	cp 003h
	jp c,guard_counts_clear
	call guard_counts_clear
alert_new_screen_phase:
	ld a,(phase)
	and a
	ret z
	dec a
	jr z,alert_new_screen_search
	dec a
	jr z,alert_new_screen_alert
	ld a,(gfx_id)
	cp 031h
	ret z
	jp alert_end
alert_new_screen_alert:
	call boss_ends_alert
	ret z
	call alert_ends_here_far
	jp z,alert_end
	call alert_lasts_4f06
	ld ix,actors
	ld bc,01800h
	ld de,00040h
alert_wake_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,alert_wake_next
	call place_test_keep
	jr c,alert_wake_next
	call actor_cell
	jr nz,alert_wake_next
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_camera
	jr z,alert_wake_camera
	cp 010h
	jr nc,alert_wake_next
	cp 00ch
	jr z,alert_wake
	cp 00ah
	jr z,alert_wake_kind
	sub 002h
	cp 002h
	ld a,001h
	jr nc,alert_wake
	ld a,002h
alert_wake:
	ld (ix+actor.state),000h
alert_wake_kind:
	ld (ix+actor.kind),a
	inc c
alert_wake_next:
	add ix,de
	djnz alert_wake_loop
	call no_hunters_here
	ret c
	call guard_counts_set
	ld a,c
	and a
	ret nz
	ld hl,scan_empty
	inc (hl)
	ret
; The alert retag leaves the camera in place and blits its frame into the map.
alert_wake_camera:
	push ix
	push bc
	push de
	call camera_draw_far
	pop de
	pop bc
	pop ix
	jr alert_wake_next
alert_new_screen_search:
	call boss_ends_alert
	ret z
	call alert_ends_here_far
	jp z,alert_end
	ld hl,search_over
	ld a,(hl)
	and a
	jr z,search_cell_check
	ld (hl),000h
	jr alert_end
search_cell_check:
	ld hl,(cell0)
	ld de,(search_cell)
	ld a,h
	sub d
	jr nc,search_cell_y
	neg
search_cell_y:
	cp 002h
	jr nc,alert_end
	ld a,l
	sub e
	jr nc,search_cell_x
	neg
search_cell_x:
	cp 002h
	ret c
; 924Ch. The alert is over: the guards sent are gone, the others go back to their
; routes, and the music of the place comes back.
alert_end:
	call far_guards_clear
	xor a
	ld (phase),a
	jp area_song_back
; 9256h. Pager 4 and screen 6 store 3 at phase when it is below 3.
alert_lasts_4f06:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	ret nz
	ld a,(screen_id)
	cp 006h
	ret nz
	ld hl,phase
	ld a,(hl)
	cp 003h
	ret nc
	ld (hl),003h
	ret
; 926Ch. Bank 06 calls alert_ends_here. The flags come back and the A000 bank is restored.
alert_ends_here_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.alert_ends_here
	jr a000_back_flags
; 9278h. A boss fight on this screen ends the alert, in one of three ways. A is not 0
; when there is none.
boss_ends_alert:
	call boss_probe_far
	ld a,b
	dec b
	jp z,alert_end
	dec b
	jp z,alert_off_quiet
	dec b
	jp z,alert_off_redraw
	or 001h
	ret
; 928Bh. Bank 0F runs boss_probe and the A000 bank is restored. Was call_bdb8.
boss_probe_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.boss_probe
a000_back_5:
	pop af
a000_put:
	push af
	jp page_a000
; 929Ah. Bank 06 calls bank_06.guard_on_screen. The flags come back and the A000 bank is restored.
guard_on_screen_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.guard_on_screen
a000_back_flags:
	pop bc
	ld a,b
	jr a000_put
; 92A8h. Bank 0F calls bank_0f.search_time_set and the A000 bank is restored.
search_time_set_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.search_time_set
	jr a000_back_5
; 92B4h. Bank 0F calls bank_0f.entry_no_followers. The flags come back and the A000 bank is restored.
entry_no_followers_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.entry_no_followers
	jr a000_back_flags
; 92C0h. Ends the alert where alert_guards_left says there can be none.
alert_place_test:
	call alert_guards_left_far
	ret nz
	jp alert_end
; 92C7h. Bank 0F calls bank_0f.alert_guards_left. The flags come back and the A000 bank is restored.
alert_guards_left_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.alert_guards_left
	jr a000_back_flags
; 92D3h. Bank 0F calls bank_0f.hunter_spot_pick and the A000 bank is restored.
hunter_spot_pick_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.hunter_spot_pick
	jr a000_back_5
; 92DFh. Bank 0F calls bank_0f.hunter_init and the A000 bank is restored.
hunter_init_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.hunter_init
	jr a000_back_5
; 92EBh. HL is kept. guard_on_screen_far returning carry returns. Otherwise 2 is stored at HL.
store_2_if_clear:
	push hl
	call guard_on_screen_far
	pop hl
	ret c
	ld (hl),002h
	ret
; 92F4h. A guard was killed in an alert. Once enough are down and nobody is left on the
; screen, the search begins: two more come the way Snake came in.
alert_guard_down:
	ld a,(follow_mode)
	cp 004h
	ret z
	call no_hunters_here
	ret c
	ld a,(phase)
	cp phase_alert
	ret c
	jr z,alert_guard_down_count
alert_end_if_clear:
	call guard_on_screen_far
	ret c
	jp alert_end
alert_guard_down_count:
	call no_hunters_here
	ret c
	ld a,(pager_index)
	cp zone_prison_escape
	ret z
	cp zone_zanzibar_4f
	jr nz,alert_guard_down_go
	ld a,(screen_id)
	cp 009h
	jr z,alert_end_if_clear
alert_guard_down_go:
	ld hl,alert_losses
	inc (hl)
	ld a,(hl)
	inc hl
	inc hl
	cp (hl)
	ret c
	call guard_on_screen_far
	ret c
	ld a,(gfx_id)
	and a
	ld hl,entry_dir
	jr z,alert_guard_down_dir
	ld hl,room_entry_dir
alert_guard_down_dir:
	ld a,(entry_dir_kept)
	ld (hl),a
	ld a,01eh
	ld (spawn_delay),a
	ld a,002h
	ld (spawn_left),a
	ld (phase_wait),a
; 934Ch. Phase 1. The number on the radar counts search_left down.
search_begin:
	call send_soon
	xor a
	ld (guards_here),a
	ld (search_over),a
	inc a
	ld (phase),a
	call search_time_set_far
	call search_cell_set
	call alert_panel_draw
	ld a,(anthem_run)
	and a
	ret nz
	jp snd_fade_f7
; 936Bh. The cell0 word is stored at search_cell.
search_cell_set:
	ld hl,(cell0)
	ld (search_cell),hl
	ret
; 9372h. The search, once a frame. It ends when search_left is 0. After spawn_delay a
; guard comes every 40h frames, spawn_left of them, through the door or the edge Snake
; came by. If that door has shut again, it ends.
search_tick:
	ld a,(phase)
	dec a
	ret nz
	ld hl,(search_left)
	ld a,h
	or l
	jp z,alert_end_if_clear
	call search_count
	ret z
	ld hl,spawn_delay
	ld a,(hl)
	and a
	jr z,search_send
	dec (hl)
	ret nz
	xor a
	ld (guards_here),a
	jp far_guards_clear
search_send:
	ld a,(anthem_hold)
	and a
	ret nz
	ld hl,spawn_tick
	inc (hl)
	ld a,(hl)
	and 03fh
	ret nz
	ld a,(car_phase)
	and a
	jr z,search_send_truck
	dec a
	ret nz
	ld b,001h
	ld c,003h
	ld de,05460h
	jp send_hunter
search_send_truck:
	ld a,(in_truck)
	and a
	jr z,search_send_room
	ld b,000h
	ld c,002h
	ld de,0b060h
	jp send_hunter
search_send_room:
	ld a,(gfx_id)
	and a
	jr z,search_send_map
	call entry_door_shut
	jp z,alert_end_if_clear
	ld de,(room_entry_pos)
	ld a,(room_entry_dir)
	ld b,a
	ld c,001h
	jr search_send_go
search_send_map:
	call entry_no_followers_far
	jp c,alert_end_if_clear
	call entry_door_shut
	jp z,alert_end
	ld hl,(entry_pos)
	call map_blocked
	jp c,alert_end_if_clear
	ld de,(entry_pos)
	ld a,(entry_dir)
	ld b,a
	ld c,000h
search_send_go:
	ld hl,spawn_left
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld a,e
	ld e,d
	ld d,a
	ld a,b
	cp 003h
	ld b,e
	jr c,search_send_align
	ld b,d
search_send_align:
	push af
	ld a,b
	add a,004h
	and 0f8h
	ld b,a
	pop af
	jr c,search_send_y
	ld d,b
	jr search_send_end
search_send_y:
	ld e,b
search_send_end:
	call search_cell_set
	jp send_hunter
; 941Eh. Z when the door Snake came by has shut again. NZ while it is open, or when he
; came by none.
entry_door_shut:
	ld a,(entry_door)
	cp 0ffh
	jp z,entry_door_none
	ld hl,door_flags
	call lookup_byte
	and a
	ret
entry_door_none:
	or 001h
	ret
; 9431h. Frees the guards who are not on Snake's screen. Sleepers go back to sleep.
far_guards_clear:
	push ix
	ld ix,actors
	ld b,018h
far_guards_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,far_guards_next
	cp 010h
	jr nc,far_guards_next
	cp kind_guard_sleep
	jr nz,far_guards_other
	ld a,(phase)
	cp phase_alert
	jr nc,far_guards_next
	ld a,(ix+actor.state)
	dec a
	cp 003h
	jr c,far_guards_next
	ld (ix+actor.state),000h
	jr far_guards_next
far_guards_other:
	call actor_cell
	jr z,far_guards_next
	ld (ix+actor.kind),000h
far_guards_next:
	ld de,00040h
	add ix,de
	djnz far_guards_loop
	pop ix
	ret
; 946Fh. The word at search_left counts down. Hitting 0 sets search_over, plays
; sfx_search_end, and returns Z. alert_new_screen_search then clears phase.
search_count:
	ld hl,(search_left)
	dec hl
	ld (search_left),hl
	push hl
	call search_left_draw
	pop hl
	ld a,h
	or l
	ret nz
	ld a,001h
	ld (search_over),a
	call sfx_search_end
	xor a
	ret
; 9488h. radar_column_in runs, phase is cleared, and the frame is drawn on both pages.
alert_off_redraw:
	call radar_column_in
	call alert_off_quiet
	call radar_frame_draw
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call radar_frame_draw
	pop af
	pop hl
	ld (hl),a
	xor a
	ret
; 94A2h. far_guards_clear runs, phase is cleared, and each actor's move and frame are restored.
alert_off_quiet:
	call far_guards_clear
	xor a
	ld (phase),a
	push ix
	call guards_to_routes
	pop ix
	xor a
	ret
; 94B2h. The guards go back to their routes, the music fades, and the song of the place
; starts B4h frames later. Not while the anthem runs. The radar comes back.
area_song_back:
	push ix
	call guards_to_routes
	ld a,(anthem_run)
	and a
	jr nz,area_song_back_radar
	call area_song_find_04
	ld (song_due),hl
	ld a,0b4h
	ld (song_wait),a
	call snd_fade_music
area_song_back_radar:
	call radar_back
	pop ix
	xor a
	ret
; 94D2h. radar_count becomes 5 and the frame whose base is sweep_dir is drawn. The sweep then runs until the count hits 0.
radar_back:
	ld a,005h
	ld (radar_count),a
	jp radar_sweep_start
; 94DAh. After an alert: each guard has the move and the picture from before, the guards
; sent are gone, and the ones killed or missing are placed again.
guards_to_routes:
	ld ix,actors
	ld b,018h
guards_to_routes_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,guards_to_routes_next
	res 7,(ix+actor.kind)
	ld a,(ix+actor.kind)
	cp 010h
	jr nc,guards_to_routes_next
	ld a,(ix+guard.route_frame)
	ld (ix+actor.frame),a
	ld a,(ix+guard.route_move)
	ld (ix+actor.move),a
guards_to_routes_next:
	ld de,00040h
	add ix,de
	djnz guards_to_routes_loop
	xor a
	ld (spawn_blocked),a
	dec a
	ld (entry_door),a
	call hunters_clear
	call page_pair_04_0c
	call bank_0c.spawns_refill_go
	jp after_123_pair_04
; 9518h. In each of the four slots at D300h, a kind below 10h is cleared.
hunters_clear:
	ld hl,beam_actors
	ld b,004h
hunters_clear_loop:
	ld a,(hl)
	cp 010h
	jr nc,hunters_clear_next
	ld (hl),000h
hunters_clear_next:
	ld a,040h
	call add_hl_a
	djnz hunters_clear_loop
	ret
; 952Ch. The alert, once a frame. While spawn_delay runs nobody comes. When it ends and
; the new screen had no guards, the search begins. After that there are up to 4 guards
; here (3 once Holly is back), one every 10h frames: out of a truck, by the way Snake
; came, or from any open edge.
alert_tick:
	ld a,(helicopter_state)
	and a
	ret nz
	ld a,(phase)
	cp phase_alert
	ret nz
	ld a,(sauna_man_room)
	and a
	ret nz
	ld a,(gfx_id)
	and a
	jr z,alert_tick_delay
	ld a,(beam_actors)
	sub 010h
	cp 002h
	jp c,alert_end
alert_tick_delay:
	ld hl,spawn_delay
	ld a,(hl)
	and a
	jr z,alert_send
	dec (hl)
	ret nz
	call far_guards_clear
	ld hl,scan_empty
	ld a,(hl)
	and a
	ld (hl),000h
	ret z
	ld a,(beam_actors)
	sub 010h
	cp 002h
	jp c,alert_end
	call entry_door_shut
	jp z,alert_end
	ld a,(elev_shut)
	and a
	jp nz,alert_end
	jp search_begin
alert_send:
	ld a,(anthem_hold)
	and a
	ret nz
	ld a,(story_flags+(story_holly_back>>3))
	and 080h>>(story_holly_back&7)
	ld b,004h
	jr z,alert_send_count
	dec b
alert_send_count:
	ld a,(guards_here)
	cp b
	ret nc
	ld hl,spawn_tick
	inc (hl)
	ld a,(hl)
	and 00fh
	ret nz
	call no_hunters_here
	jp c,alert_send_no_edge
	ld a,(pager_index)
	ld b,a
	cp 011h
	jr c,alert_send_4f09
	ld a,(screen_id)
	and a
	ld de,078b8h
	jp z,send_hunter_map
	cp 005h
	jr nz,alert_send_escape
	ld a,(spawn_tick)
	and 010h
	ld de,0be48h
	jr z,alert_send_put
	ld e,058h
alert_send_put:
	jp send_hunter_map
alert_send_escape:
	cp 013h
	jp nz,alert_send_entry_go
	ld a,(car_phase)
	ld c,003h
	cp 001h
	ld de,05460h
	jp z,send_hunter
	ld de,0be70h
	jp send_hunter_map
alert_send_4f09:
	ld a,b
	cp 004h
	jr nz,alert_send_quota
	ld a,(screen_id)
	cp 009h
	ld de,020a0h
	jp z,send_hunter_map
alert_send_quota:
	call alert_quota_left
	ret nc
	ld a,(in_truck)
	and a
	jr nz,alert_send_truck
	ld hl,truck_guards_left
	ld a,(hl)
	and a
	jr z,alert_send_truck
	dec (hl)
	ld de,(truck_exit_pos)
	jp send_hunter_map
alert_send_truck:
	call rand_byte
	rra
	ld de,0b050h
	jr c,alert_send_car
	ld e,070h
alert_send_car:
	ld a,(in_truck)
	and a
	ld c,002h
	jp nz,send_hunter
	ld a,(car_phase)
	inc c
	cp 001h
	ld de,05460h
	jp z,send_hunter
	ret nc
	ld a,(gfx_id)
	and a
	jr z,alert_send_map
	call guard_on_screen_far
	ret c
	call any_door_open
	jp nz,alert_end
	ld de,(room_entry_pos)
	push de
	ex de,hl
	call map_blocked
	pop de
	ld c,001h
	ld a,d
	ld d,e
	ld e,a
	jp nc,send_hunter
	jp alert_end
alert_send_map:
	ld a,(spawn_blocked)
	and a
	jr z,alert_send_entry
	call any_door_open
	jp nz,alert_end
alert_send_entry:
	ld hl,(entry_pos)
	call map_blocked
	jr c,alert_send_edge
	ld a,(spawn_blocked)
	and a
	jr nz,alert_send_entry_test
	ld a,(guards_here)
	rra
	jr c,alert_send_edge
	ld hl,spawn_left
	ld a,(hl)
	and a
	jr z,alert_send_edge
alert_send_entry_test:
	call entry_door_shut
	jr z,alert_send_edge
	ld a,(elev_shut)
	and a
	jr nz,alert_send_edge
	call entry_no_followers_far
	jr c,alert_send_edge
alert_send_entry_go:
	ld hl,spawn_left
	dec (hl)
	dec hl
	ld e,(hl)
	dec hl
	ld d,(hl)
	jp send_hunter_map
alert_send_edge:
	ld a,(spawn_blocked)
	and a
	jp nz,alert_end_if_clear
	call rand_byte
	and 003h
	ld c,a
	ld b,004h
alert_send_edge_loop:
	push bc
	ld a,c
	inc a
	push bc
	call snake_neighbor
	pop bc
	scf
	jr z,alert_send_edge_next
	ld a,c
	ld hl,edge_seekers
	call dispatch_hl
alert_send_edge_next:
	pop bc
	ret nc
	ld a,c
	inc a
	and 003h
	ld c,a
	djnz alert_send_edge_loop
	ld a,001h
	ld (spawn_blocked),a
	ret
; 96BAh. Carry where no guards are sent: the stairs, Tower floor 10 screens 00h to 03h,
; and Tower floor 20 screen 00h.
no_hunters_here:
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(pager_index)
	cp zone_tower_stairs
	jr z,no_hunters_yes
	cp zone_tower_floor_10
	jr z,no_hunters_floor_10
	cp zone_tower_floor_20
	jr nz,no_hunters_no
	ld a,(screen_id)
	and a
	jr nz,no_hunters_no
	jr no_hunters_yes
no_hunters_floor_10:
	ld a,(screen_id)
	cp 004h
	ret nc
no_hunters_yes:
	scf
	ret
no_hunters_no:
	or a
	ret
alert_send_no_edge:
	call hunter_spot_pick_far
	jp send_hunter_map
; 96E6h. Z when a door of this screen is open.
any_door_open:
	ld hl,doors
	ld b,008h
any_door_loop:
	ld a,(hl)
	and a
	jr z,any_door_on
	inc hl
	ld a,(hl)
	cp 002h
	ret z
	dec hl
any_door_on:
	ld a,010h
	call add_hl_a
	djnz any_door_loop
	or 001h
	ret
; 96FFh. Four cell searches, index in C.
edge_seekers:
	defw edge_seek_top
	defw edge_seek_bottom
	defw edge_seek_left
	defw edge_seek_right
; 9707h. A guard comes in from the top: the first row of cell_map. Falls into the
; search.
edge_seek_top:
	ld hl,cell_map
	ld de,edge_row
	ld bc,00018h
	ldir
	call edge_row_block
	ld de,01200h
	ld a,002h
; 971Ah. Looks along edge_row for a place to come in: two open tiles side by side, from
; a random start. A is the side (entry_dir). DE gives the fixed coordinate, and the
; place found gives the other. Carry when there is none.
edge_seek_cell:
	ld (entry_dir),a
	ld hl,edge_row
	ld bc,01800h
edge_seek_count:
	ld a,(hl)
	cp 081h
	exx
	ld hl,lim0
	jr c,edge_seek_count_test
	inc hl
edge_seek_count_test:
	cp (hl)
	exx
	jr nc,edge_seek_count_next
	inc c
edge_seek_count_next:
	inc hl
	djnz edge_seek_count
	ld a,c
	cp 002h
	ret c
	call rand_byte
	and 01fh
	cp 017h
	jr c,edge_seek_start
	xor a
edge_seek_start:
	ld c,a
	ld hl,edge_row
	call add_hl_a
	ld b,017h
edge_seek_loop:
	call tile_is_open
	jr nc,edge_seek_step
	inc hl
	call tile_is_open
	jr c,edge_seek_found
	dec hl
edge_seek_step:
	inc hl
	inc c
	ld a,c
	cp 017h
	jr c,edge_seek_wrap
	ld hl,edge_row
	ld c,000h
edge_seek_wrap:
	djnz edge_seek_loop
	scf
	ret
; 9768h. Carry when the byte at HL is below lim0, or below lim1 when the byte is 81h or above.
tile_is_open:
	ld a,(hl)
	cp 081h
	exx
	ld hl,lim0
	jr c,tile_is_open_test
	inc hl
tile_is_open_test:
	cp (hl)
	exx
	ret
edge_seek_found:
	ld a,c
	add a,a
	add a,a
	add a,a
	add a,008h
	ld b,a
	ld a,d
	and a
	jr z,edge_seek_found_side
	ld e,b
	jr send_hunter_map
edge_seek_found_side:
	ld d,b
; 9784h. C is 0. Falls into the spawn.
send_hunter_map:
	ld c,000h
; 9786h. One guard is sent, at D (X) and E (Y), looking the way B. C is the kind of
; place. He takes the first free one of four slots at beam_actors. With none free nobody
; comes.
send_hunter:
	ld hl,guards_here
	inc (hl)
	ld hl,alert_guards
	inc (hl)
	ld ix,beam_actors
	ld b,004h
send_hunter_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,send_hunter_go
	exx
	ld de,00040h
	add ix,de
	exx
	djnz send_hunter_loop
	or a
	ret
send_hunter_go:
	call hunter_init_far
	call actor_colors_load
	or a
	ret
; 97ADh. On Zanzibar 1F, cell1 5 and cell0 2 to 4, closes 0Ch tiles of the row, so that
; nobody comes in there.
edge_row_block:
	ld a,(pager_index)
	dec a
	ret nz
	ld a,(cell1)
	cp 005h
	ret nz
	ld a,(cell0)
	sub 002h
	cp 003h
	ret nc
	ld hl,edge_row+8
	ld bc,0000bh
	ld a,081h
	jp fill_with
; 97CBh. From the bottom: the last row of cell_map.
edge_seek_bottom:
	ld hl,cell_map+017h*018h
	ld de,edge_row
	ld bc,00018h
	ldir
	call edge_row_block
	ld de,0c000h
	ld a,001h
	jp edge_seek_cell
; 97E1h. From the left: the first column.
edge_seek_left:
	ld hl,cell_map
	call edge_row_from_column
	ld de,00008h
	ld a,004h
	jp edge_seek_cell
; 97EFh. Copies a column of cell_map at HL to edge_row.
edge_row_from_column:
	ld de,edge_row
	ld b,018h
edge_row_from_column_loop:
	ld a,(hl)
	ld (de),a
	inc de
	ld a,018h
	call add_hl_a
	djnz edge_row_from_column_loop
	ret
; 97FFh. From the right: the last column.
edge_seek_right:
	ld hl,cell_map+017h
	call edge_row_from_column
	ld de,000b8h
	ld a,003h
	jp edge_seek_cell
; 980Dh. Carry when alert_guards is below the next byte.
alert_quota_left:
	ld hl,alert_guards
	ld a,(hl)
	inc hl
	cp (hl)
	ret
; 9814h. radar_reset runs and the return is through bank 0E.
radar_reset_0e:
	call radar_reset
	jp page_a000_0e
; 981Ah. blink_phase and blink_wait become 0 and 8. bank_0c.fill_radar_a is fill_radar
; after the page select, so the EE square is painted on vram_page.
; Falls into alert_panel_draw.
radar_reset:
	ld hl,00800h
	ld (blink_phase),hl
	ld a,(vram_page)
	ld d,a
	ld a,0ffh
	call page_6000_0c
	call bank_0c.fill_radar_a
	call after_123_pair_04
; 982Fh. The sign that takes the radar's place, its words and its number, and the
; corners of the frame.
alert_panel_draw:
	call alert_level_draw
	call alert_sign_draw
	call page_6000_0c
	call bank_0c.paint_corners
	jp after_123_pair_04
; 983Eh. sweep_dir and sweep_col are cleared. dot_wait becomes 1Ch,
; and the frame is drawn.
radar_sweep_start:
	ld hl,00000h
	ld (sweep_dir),hl
	ld a,01ch
	ld (dot_wait),a
	jp radar_frame_draw
; 984Ch. The words beside the radar and the level, 1 to 3. A search shows the time left
; and an alert Snake's life.
alert_level_draw:
	ld hl,hud_words_level
	call hud_words_draw
	ld a,(phase)
	dec a
	ld hl,hud_words_life
	jr nz,alert_level_words
	ld hl,hud_words_time
alert_level_words:
	call hud_words_draw
	ld a,(phase)
	inc a
	cp 003h
	jr c,alert_level_number
	ld a,003h
alert_level_number:
	ld de,0e62bh
	call digit_blit_far
	ld a,(phase)
	dec a
	jr nz,alert_life_draw
; 9877h. The search_left word is shifted right 3. The bar is cleared and bank_0f.number_draw draws that value.
search_left_draw:
	ld hl,(search_left)
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	ld a,l
	jr alert_number_draw
alert_life_draw:
	ld a,(phase)
	cp phase_alert
	ret c
	ld a,(player_health)
alert_number_draw:
	push af
	ld hl,0ce3fh
	ld bc,01008h
	ld a,(vram_page)
	ld d,a
	ld a,0ffh
	call hmmv
	pop af
	ld bc,(bank_8000)
	push bc
	call page_a000_0f
	call bank_0f.number_draw
a000_back_6:
	jp a000_back_5
; 98B1h. Bank 0F calls bank_0f.digit_blit with DE and the A000 bank is restored.
digit_blit_far:
	ld bc,(bank_8000)
	push bc
	call page_a000_0f
	call bank_0f.digit_blit
	jr a000_back_6
; 98BEh. B is 3. Each record at HL supplies D, E, and the source X. L is 70h. The copy is 18h by 8, in color 3 on page 0 and color 7 on any other page.
hud_words_draw:
	ld b,003h
	ld a,(vram_page)
	and a
	ld c,003h
	jr z,hud_words_loop
	ld c,007h
hud_words_loop:
	push bc
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,070h
	ld a,c
	ld bc,01808h
	call hmmm
	pop hl
	inc hl
	pop bc
	djnz hud_words_loop
	ret
; Three records of D, E, and the source X. hud_words_draw reads three of them.
hud_words_level:
	defb 0e0h, 01ch, 000h, 0e0h, 024h, 018h, 0e0h, 02ch, 030h
hud_words_life:
	defb 0c8h, 033h, 048h, 0c8h, 03bh, 060h, 0c8h, 043h, 078h
hud_words_time:
	defb 0c8h, 033h, 090h, 0c8h, 03bh, 0a8h, 0c8h, 043h, 078h
; 98FBh. Phase 1 uses A242h. Any other phase uses A2A6h. bank_0c.expand_bits runs, two 14h-row spans are cleared, and the return is through banks 1-3 and pair 04.
alert_sign_draw:
	call page_6000_0c
	call page_a000_38
	ld a,(phase)
	dec a
	ld hl,bank_38.alert_sign_evasion
	jr z,alert_sign_go
	dec a
	ld hl,bank_38.alert_sign_danger
alert_sign_go:
	ld bc,06407h
	call bank_0c.expand_bits
	ld de,0ea00h
	ld hl,00fe6h
	call vram_rows_clear
	ld de,0eac8h
	ld hl,019f0h
	call vram_rows_clear
	jp after_123_pair_04
; 9929h. Page 0 uses X 0. Any other page uses X 80h. 14h rows of 0Ah zero bytes are written at DE, and DE steps by 80h.
vram_rows_clear:
	ld a,(vram_page)
	and a
	ld bc,00000h
	jr z,vram_rows_page
	ld b,080h
vram_rows_page:
	add hl,bc
	ex de,hl
	ld b,014h
vram_rows_loop:
	push bc
	xor a
	ld bc,0000ah
	call vram_write
	ld a,080h
	call add_de_a
	pop bc
	djnz vram_rows_loop
	ret
; 9949h. Bank 0E calls raise_alert and the A000 bank is restored.
raise_alert_far:
	ld a,(bank_a000)
	push af
	call page_a000_0e
	call bank_0e.raise_alert
	jr a000_back_7
; 9955h. Bank 0E enters alert_tail and the A000 bank is restored.
; alert_by_sensor jumps here after paging pair 04.
alert_tail_far:
	ld a,(bank_a000)
	push af
	call page_a000_0e
	call bank_0e.alert_tail
	jr a000_back_7
; 9961h. spawn_tick becomes FFh.
send_soon:
	ld a,0ffh
	ld (spawn_tick),a
	ret
; 9967h. Bank 0E calls bank_0e.actors_alert and the A000 bank is restored.
actors_alert_far:
	ld a,(bank_a000)
	push af
	call page_a000_0e
	call bank_0e.actors_alert
a000_back_7:
	pop af
	push af
	jp page_a000
; 9976h. Bank 0E calls bank_0e.camera_draw and the A000 bank is restored.
camera_draw_far:
	ld a,(bank_a000)
	push af
	call page_a000_0e
	call bank_0e.camera_draw
	jr a000_back_7
; 9982h. A noise Snake made: noise_wait frames later every guard on his screen hears it,
; and the place is kept in noise_y and noise_x. The two masked men on Zanzibar 3F don't.
noise_tick:
	ld hl,noise_wait
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ret nz
	ld a,(phase)
	cp phase_alert
	ret nc
	call snake_pos
	ex de,hl
	ld hl,noise_y
	ld (hl),e
	inc hl
	ld (hl),d
	ld ix,actors
	ld b,018h
noise_tick_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,noise_tick_next
	cp kind_mask_z3f
	jr z,noise_tick_next
	cp kind_mask_z3f_2
	jr z,noise_tick_next
	call place_test_keep
	push bc
	call nc,guard_hears
	pop bc
noise_tick_next:
	ld de,00040h
	add ix,de
	djnz noise_tick_loop
	ret
; 99BEh. A guard who walks his route, or stands at the laser switch (state 21h), goes to
; look: state 0Ah, or 6 in a search. What he was doing is kept.
guard_hears:
	ld a,(ix+actor.kind)
	cp kind_guard_green
	jp z,beret_hears
	cp kind_guard_sleep
	jp z,sleeper_hears
	cp 00ch
	ret nc
	call actor_cell
	ret nz
	ld a,(ix+guard.shake)
	and a
	ret nz
	ld a,(ix+actor.state)
	cp 021h
	jr z,guard_hears_go
	cp 006h
	ret nc
guard_hears_go:
	ld (ix+actor.saved_state),a
	ld a,(phase)
	and a
	ld a,00ah
	jr z,guard_hears_state
	ld a,006h
guard_hears_state:
	ld (ix+actor.state),a
	ld a,(ix+actor.pos_y)
	ld (ix+actor.saved0),a
	ld a,(ix+actor.pos_x)
	ld (ix+actor.saved1),a
	ld a,(ix+actor.frame)
	rrca
	and 007h
	ld (ix+guard.kept_dir),a
	ld a,(ix+actor.move)
	ld (ix+actor.saved_move),a
	call look_points_set
	jr guard_hears_notice
beret_hears:
	call actor_cell
	ret nz
	ld a,(ix+guard.speed)
	cp 005h
	ret nc
	ld a,(ix+actor.state)
	cp 001h
	ret nz
	ld (ix+actor.saved_state),a
	ld (ix+actor.state),004h
guard_hears_notice:
	jp notice_show
sleeper_hears:
	call actor_cell
	ret nz
	ld a,(ix+actor.state)
	and a
	ret nz
	ld (ix+actor.state),001h
	jr guard_hears_notice
; 9A3Ah. saved0 and saved1 take pos_y and pos_x. Two steps through look_point_next are stored at look1_y and look2_y.
look_points_set:
	ld l,(ix+actor.pos_x)
	ld h,(ix+actor.pos_y)
	ld (ix+actor.saved0),h
	ld (ix+actor.saved1),l
	call look_point_next
	ld (ix+guard.look1_y),h
	ld (ix+guard.look1_x),l
	call look_point_next
	ld (ix+guard.look2_y),h
	ld (ix+guard.look2_x),l
	ret
; 9A59h. HL is swapped with the noise_y word. point_side_from, longer_axis, and lowest_bit run. Bank 06 calls bank_06.look_point and the A000 bank is restored. H and L come back from that call.
look_point_next:
	ex de,hl
	push de
	ld hl,(noise_y)
	ld a,h
	ld h,l
	ld l,a
	push hl
	call point_side_from
	pop hl
	pop de
	push de
	call longer_axis
	and b
	call lowest_bit
	pop de
	ld bc,(bank_8000)
	push bc
	call page_a000_06
	call bank_06.look_point
	pop af
	push af
	jp page_a000
; 9A80h. Every enemy shot, once a frame: step, move, bounds, draw. Not while the
; helicopter's pieces fall.
enemy_shots_walk:
	ld a,(boss_debris_on)
	and a
	ret nz
	ld ix,enemy_shots
	ld b,006h
enemy_shots_loop:
	push bc
	ld a,(ix+actor.kind)
	and a
	jr z,enemy_shots_next
	call enemy_shot_step_far
	ld a,003h
	call actor_move_by
	call enemy_shot_bounds
	call enemy_shot_draw_far
enemy_shots_next:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz enemy_shots_loop
	ret
; 9AA9h. Bank 06 calls bank_06.red_grenade_new and the A000 bank is restored.
red_grenade_new_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.red_grenade_new
	jr a000_back_8
; 9AB5h. Bank 06 calls bank_06.heli_round_new and the A000 bank is restored.
heli_round_new_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.heli_round_new
a000_back_8:
	pop af
	push af
	jp page_a000
; 9AC4h. Bank 06 calls bank_06.enemy_shot_step and the A000 bank is restored.
enemy_shot_step_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.enemy_shot_step
	jr a000_back_8
; 9AD0h. Bank 06 calls bank_06.gun_offset and the A000 bank is restored.
gun_offset_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.gun_offset
	jr a000_back_8
; 9ADCh. Bank 06 calls bank_06.enemy_shot_draw and the A000 bank is restored.
enemy_shot_draw_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.enemy_shot_draw
	jr a000_back_8
; 9AE8h. Bank 06 calls bank_06.predator_gun_offset and the A000 bank is restored.
predator_gun_offset_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.predator_gun_offset
	jr a000_back_8
; 9AF4h. The helicopter's round, at HL.
heli_round_fire:
	ld b,007h
	jr enemy_shot_new
; 9AF8h. Red Blaster's grenade.
red_grenade_fire:
	ld b,003h
	jr enemy_shot_at_snake
; 9AFCh. notice_show, for bank 08.
notice_show_08:
	call notice_show
	jp page_a000_08
; 9B02h. The question mark over the guard at IX.
notice_show:
	ld b,001h
	jr enemy_shot_at_snake
; 9B06h. What Black Color throws, at Snake.
black_color_fire:
	call gun_offset_far
	ld b,005h
	jr enemy_shot_at_snake
; 9B0Dh. Big Boss's round, at Snake.
big_boss_fire:
	cp 00ah
	call gun_offset_far
	ld (shot_offset),hl
	ld b,008h
	jr enemy_shot_at_snake
; 9B19h. Predator's round, at ray_to_point_x and ray_to_point_y.
predator_fire:
	ld b,008h
	call predator_gun_offset_far
	jr predator_fire_at
; 9B20h. Shot kind 6 with the offset 00F0h, at the same place.
shot_6_unused:
	ld hl,000f0h
	ld (shot_offset),hl
	ld b,006h
predator_fire_at:
	ld h,(ix+predator.aim_x)
	ld l,(ix+predator.aim_y)
	jr enemy_shot_new
; 9B30h. Metal Gear's round, at HL.
metal_gear_fire:
	ld bc,000e0h
	ld (shot_offset),bc
	ld b,006h
	jr enemy_shot_new
; 9B3Bh. Ultrabox's round, at Snake.
ultrabox_fire:
	call gun_offset_far
	jr boss_round_fire
; 9B40h. Night Sight's round, at Snake.
night_sight_fire:
	ld a,(ix+actor.kind)
	ld hl,000f0h
	ld (shot_offset),hl
boss_round_fire:
	ld b,006h
	jr enemy_shot_at_snake
; 9B4Dh. A guard's round, at Snake. Only when Snake is in the quarter he looks into
; (guard_shot_ahead).
guard_fire:
	call gun_offset_far
	ld b,004h
enemy_shot_at_snake:
	call snake_pos
; An enemy shot of kind B from the actor at IX toward HL. It needs a free slot and a
; free sprite, two for the grenade. Without them there is no shot. The speed comes from
; the angle, and is C0h, F0h or E0h by kind.
enemy_shot_new:
	ld (scratch+6),hl
	ld a,b
	ld (scratch+8),a
	ld iy,enemy_shots
	ld b,006h
enemy_shot_find:
	ld a,(iy+actor.kind)
	and a
	jr z,enemy_shot_free
	ld de,00010h
	add iy,de
	djnz enemy_shot_find
	ret
enemy_shot_free:
	ld hl,actor_flags+10h
	ld a,(scratch+8)
	cp 003h
	ld bc,00610h
	ld d,001h
	jr nz,enemy_shot_sprite_find
	ld b,003h
	inc d
enemy_shot_sprite_find:
	ld a,(hl)
	and a
	jr z,enemy_shot_make
	ld a,l
	add a,d
	ld l,a
	ld a,c
	add a,d
	ld c,a
	djnz enemy_shot_sprite_find
	ret
enemy_shot_make:
	exx
	push iy
	pop hl
	ld bc,0000fh
	call fill_byte
	exx
	ld a,c
	ex af,af'
	ld a,(scratch+8)
	cp 003h
	jp z,red_grenade_new_far
	cp 007h
	jp z,heli_round_new_far
	cp 004h
	jp c,notice_new
	push hl
	push bc
	ld hl,(shot_offset)
	ld a,(ix+actor.pos_x)
	add a,h
	ld d,a
	ld a,(ix+actor.pos_y)
	add a,l
	ld e,a
	ld (scratch+4),de
	ld hl,(scratch+6)
	ld a,l
	add a,0ech
	ld l,a
	ld a,(scratch+8)
	cp 008h
	ld b,0f0h
	jr z,enemy_shot_speed
	cp 006h
	ld b,0e0h
	jr nz,enemy_shot_speed
	ld b,0c0h
enemy_shot_speed:
	ld a,b
	call aim_loose_04
	ld (scratch),hl
	ld (scratch+2),de
	call guard_shot_ahead
	pop bc
	pop hl
	ret z
	ld (hl),001h
	ld a,(scratch+8)
	ld (iy+actor.kind),a
	inc (iy+actor.state)
	ld (iy+enemy_shot.slot),c
	ld bc,(scratch+4)
	ld (iy+actor.pos_y),c
	ld (iy+actor.pos_x),b
	ld bc,(scratch+2)
	ld (iy+actor.dpos0),b
	ld (iy+actor.dpos_y_frac),c
	ld bc,(scratch)
	ld (iy+actor.dpos1),b
	ld (iy+actor.dpos_x_frac),c
	ex af,af'
	ld c,a
	ld a,(scratch+8)
	cp 005h
	ld a,00fh
	jr z,enemy_shot_colored
	ld a,007h
enemy_shot_colored:
	call enemy_shot_color
	ld a,(bosses)
	cp 005h
	jp z,sfx_night_sight_shot
	cp 002h
	jp z,sfx_mg_shot
	ld a,(scratch+8)
	cp 005h
	jp z,sfx_star
	jp sfx_gunfire
notice_new:
	ld (hl),001h
	ld a,(scratch+8)
	ld (iy+actor.kind),a
	ld (iy+enemy_shot.slot),c
	push ix
	pop de
	ld (iy+enemy_shot.owner_lo),e
	ld (iy+enemy_shot.owner_hi),d
	ld (iy+enemy_shot.wait),002h
	inc (iy+actor.state)
	ld a,007h
; 9C5Bh. One color, A, for sprite C.
enemy_shot_color:
	ld l,c
	ld h,000h
	ld bc,sprite_color+0a0h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,bc
	ld bc,0000fh
	jp fill_with
; 9C6Ch. scratch+8 must be 4. The sector look_sector returns is compared with the
; aim_ang sector. A match returns that sector with bit 0 set. A mismatch
; returns 0.
guard_shot_ahead:
	ld a,(scratch+8)
	cp 004h
	ret nz
	call look_sector_far
	push af
	call aim_sector
	pop bc
	cp b
	jr z,band_eq
	xor a
	ret
band_eq:
	or 001h
	ret
; 9C82h. A round is gone at a wall or the edge of the screen. The question mark, the
; grenade and the helicopter's round have their own end.
enemy_shot_bounds:
	ld a,(ix+actor.kind)
	cp 004h
	ret c
	cp enemy_star
	jp z,black_color_shot_bounds
	ld a,(ix+actor.pos_y)
	ld l,a
	cp 0c0h
	jr nc,enemy_shot_end
	ld a,(ix+actor.pos_x)
	ld h,a
	cp 0c0h
	jr nc,enemy_shot_end
	call column_blocked
	ret nc
enemy_shot_end:
	ld a,(ix+actor.kind)
	cp 003h
	ret z
	cp 007h
	ret z
; 9CAAh. Bank 06 clears the actor (actor_drop), and the A000 bank is restored.
enemy_shot_drop:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.enemy_shot_clear
	jp a000_back_8
; 9CB7h. HL is its sprite.
enemy_shot_sprite:
	ld a,(ix+actor.timer)
	add a,a
	add a,a
	ld hl,sprite_attr+028h
	jp add_hl_a
black_color_shot_bounds:
	ld a,(ix+actor.pos_y)
	sub 018h
	cp 0a0h
	jr nc,enemy_shot_end
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jr nc,enemy_shot_end
	ret
; 9CD5h. Bank 0C at 6000h calls bank_0c.box_tick. The return is through bank 01.
box_tick_04:
	call page_6000_0c
	call bank_0c.box_tick
	jr box_back_04
; 9CDDh. Bank 0C at 6000h calls bank_0c.box_close. The return is through bank 01.
box_close_04:
	call page_6000_0c
	call bank_0c.box_close
box_back_04:
	jp page_6000_01
; 9CE6h. Bank 0C at 6000h calls bank_0c.box_mark. The return is through bank 01.
box_mark_04:
	call page_6000_0c
	call bank_0c.box_mark
	jr box_back_04
; 9CEEh. Snake sneezes.
say_achoo:
	ld bc,00820h
; Opens a speech box with line B for C frames. Bit 7 of B makes the box wide. The lines
; are speech_lines in bank 0C.
say_line:
	ld a,001h
	ld (box_on),a
	call page_6000_0c
	call bank_0c.box_say
	jr box_back_04
; 9CFEh. "It's only a mouse."
say_a_mouse:
	ld bc,08318h
	jr say_line
; 9D03h. "What was that sound!" From notice_step, without an alert.
say_what_sound:
	ld bc,08418h
	jr say_line
; 9D08h. "What's this?" The guard at the box.
say_whats_this:
	ld bc,00520h
	jr say_line
; 9D0Dh. "Nothing wrong." He has shot at the box and goes on.
say_nothing_wrong:
	ld bc,00620h
	jr say_line
; 9D12h. "Attention!" At the start of the anthem, if he is on Snake's screen.
say_attention:
	call actor_cell
	ret nz
	ld bc,00730h
	jr say_line
; 9D1Bh. "He doesn't seem to be here." The search is over.
say_not_here:
	ld bc,08220h
	jr say_line
; 9D20h. "I can't breathe!" Snake, choked by Pettrovich.
say_cant_breathe:
	ld bc,00918h
	jr say_line
; 9D25h. "Is it that late already?" The guard who hears the owl.
say_so_late:
	ld bc,08b20h
	jr say_line
; 9D2Ah. "Snake!!" Big Boss, when he catches fire.
say_snake:
	ld bc,00a30h
	jr say_line
; 9D2Fh. "Not yet.. not yet.." Big Boss in flames.
say_not_yet:
	ld bc,08c30h
	jr say_line
; 9D34h. "Snake.. S.. na.." His last word.
say_snake_last:
	ld bc,08d30h
	jr say_line
; 9D39h. The step of the guards, by state and phase: a search has its own states
; (guard_search_run), and so has an alert (guard_attack), except for the states from 15h
; on, which go on through both. A guard with bit 7 in his kind stays where he is and
; only turns.
guard_run:
	ld a,(ix+actor.kind)
	rla
	jp c,guard_turn_tick
	ld a,(phase)
	and a
	jr z,guard_patrol_run
	cp 001h
	jp z,guard_search_run
	ld a,(ix+actor.state)
	cp 015h
	jp c,guard_attack
guard_patrol_run:
	call laser_guard_owl
	ld a,(ix+actor.state)
	call dispatch_a          ; word table follows

guard_patrol_states:
	defw route_start
	defw route_walk
	defw route_pause_start
	defw route_look
	defw route_next
	defw route_stop_look
	defw beret_trail_up
	defw beret_trail_left_go
	defw guard_reel_tick_far
	defw guard_dazed
	defw noise_go
	defw noise_walk_1
	defw noise_walk_2
	defw noise_look
	defw noise_back_1
	defw noise_back_2
	defw bag_door_open
	defw bag_take
	defw bag_door_shut
	defw bag_put_down
	defw route_wait
	defw lights_00_left
	defw lights_00_off
	defw lights_00_down
	defw lights_10_left
	defw lights_10_down
	defw lights_10_off
	defw beret_trail_out
	defw laser_guard_so_late
	defw laser_guard_right
	defw laser_guard_up
	defw laser_guard_to_switch
	defw laser_guard_switch_off
	defw laser_guard_stay
	defw natasha_in_toilet
	defw natasha_door_again
	defw natasha_comes_out
	defw box_test
	defw box_shoot
	defw guard_in_toilet
	defw guard_out_of_toilet
	defw laser_guard_at_switch
guard_patrol_states_end:
; 9DB0h. State 0Ah. He heard a noise and goes to the first of two points on the way to
; it.
noise_go:
	ld h,(ix+guard.look1_y)
	ld l,(ix+guard.look1_x)
	jp go_to_point
; 9DB9h. Z once when he has just seen the mouse. Then he goes back.
mouse_just_seen:
	ld hl,mouse_noticed
	ld a,(hl)
	dec a
	ret nz
	ld (hl),002h
	ret
; 9DC2h. State 0Bh. To the first point, then on to the second.
noise_walk_1:
	call mouse_just_seen
	jr nz,noise_walk_1_go
	ld (ix+actor.state),00eh
	jp noise_back_to_start
noise_walk_1_go:
	ld d,(ix+guard.look1_y)
	ld e,(ix+guard.look1_x)
	call point_ahead
	jr nc,noise_walk_1_end
	call walk_frame_tick
	or a
	ret
noise_walk_1_end:
	ld h,(ix+guard.look2_y)
	ld l,(ix+guard.look2_x)
	call go_to_point
	scf
	ret
; 9DE9h. Carry while the point at D (Y) and E (X) is still ahead of him.
point_ahead:
	ld a,(ix+actor.move)
	rra
	ld b,(ix+actor.dpos0)
	ld a,(ix+actor.pos_y)
	jr c,point_ahead_way
	ld b,(ix+actor.dpos1)
	ld a,(ix+actor.pos_x)
	ld d,e
point_ahead_way:
	rl b
	jr nc,point_ahead_test
	ld e,a
	ld a,d
	ld d,e
point_ahead_test:
	cp d
	ret
; 9E05h. State 0Ch. To the second point. There he stands.
noise_walk_2:
	call mouse_just_seen
	jr nz,noise_walk_2_go
	ld a,(phase)
	and a
	ld a,00dh
	jr z,noise_walk_2_back
	ld a,001h
noise_walk_2_back:
	ld (ix+actor.state),a
	jp noise_return
noise_walk_2_go:
	ld d,(ix+guard.look2_y)
	ld e,(ix+guard.look2_x)
	call point_ahead
	jp c,walk_frame_tick
	ld (ix+actor.move),000h
	ld (ix+actor.timer),07fh
	jp guard_state_up
; 9E31h. State 0Dh. He looks about for 7Fh frames and goes back to the first point.
noise_look:
	call mouse_just_seen
	jr z,noise_return
	dec (ix+actor.timer)
	jr nz,turn_every_16
noise_return:
	ld h,(ix+guard.look1_y)
	ld l,(ix+guard.look1_x)
; 9E41h. point_side, point_axis, and lowest_bit pick a bit. guard_walk_04 runs with that bit and the state increments.
go_to_point:
	call point_side
	call point_axis
	and b
	call lowest_bit
	call guard_walk_04
	jp guard_state_up
turn_every_16:
	ld a,(ix+actor.timer)
	and 00fh
	ret nz
	jp guard_turn_step_04
; 9E5Ah. State 0Eh. Back at the first point he goes on to the place he came from.
noise_back_1:
	ld d,(ix+guard.look1_y)
	ld e,(ix+guard.look1_x)
	call point_ahead
	jp c,walk_frame_tick
noise_back_to_start:
	ld h,(ix+actor.saved0)
	ld l,(ix+actor.saved1)
	jp go_to_point
; 9E6Fh. State 0Fh. Back where he was, he does what he was doing before.
noise_back_2:
	ld d,(ix+actor.saved0)
	ld e,(ix+actor.saved1)
	call point_ahead
	jp c,walk_frame_tick
	ld a,(ix+guard.kept_dir)
	call guard_walk_04
	ld a,(ix+actor.saved0)
	ld (ix+actor.pos_y),a
	ld a,(ix+actor.saved1)
	ld (ix+actor.pos_x),a
	ld a,(ix+actor.saved_state)
	ld (ix+actor.state),a
	ld a,(ix+actor.saved_move)
	ld (ix+actor.move),a
	ret
; 9E9Ah. State 25h. He stands before the box: "what's this?"
box_test:
	call say_whats_this
	ld (ix+actor.wait),020h
	jp guard_state_up
; 9EA4h. State 26h. He shoots at it for 20h frames, every fourth one. Then nothing was
; wrong, and he goes on.
box_shoot:
	dec (ix+actor.wait)
	jr z,box_shoot_end
	ld a,(ix+actor.wait)
	and 003h
	ret nz
	jp guard_fire
box_shoot_end:
	ld a,(ix+actor.kept_move)
	ld (ix+actor.move),a
	ld a,(ix+actor.kept_state)
	ld (ix+actor.state),a
	jp say_nothing_wrong
; 9EC1h. Puts the guard inside, in room 18h.
guard_in_toilet:
	dec (ix+actor.timer)
	ret nz
	ld (ix+guard.place),001h
	ld (ix+actor.pos_y),0b4h
	ld (ix+actor.pos_x),070h
	ld bc,00107h
	ld a,(gfx_id)
	cp 018h
	jr z,guard_toilet_come
guard_toilet_leave:
	call actor_cell
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	jp nz,route_go_on
	push bc
	call sprite_slots_free_4
	pop bc
	jr guard_toilet_end
guard_toilet_come:
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	call actor_cell
	call z,actor_colors_load
guard_toilet_end:
	jp route_go_on
; 9EFDh. Puts the guard outside, before the men's toilet.
guard_out_of_toilet:
	ld (ix+guard.place),000h
	ld (ix+actor.pos_y),068h
	ld (ix+actor.pos_x),030h
	ld (ix+actor.frame),002h
	ld bc,00109h
	ld a,(gfx_id)
	cp 018h
	jr z,guard_toilet_leave
	and a
	jr z,guard_toilet_come
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	jr guard_toilet_end
; 9F22h. The same for kind_guard_4f08 and the men's toilet, both ways: place is set
; while he is inside, room 18h.
guard_at_toilet:
	ld bc,00927h
	ld hl,doors
	ld a,(ix+guard.place)
	and a
	jr nz,guard_leaves_toilet
	ld d,00bh
	jr toilet_door_test
guard_leaves_toilet:
	inc c
	ld a,(ix+actor.kind)
	cp b
	ret nz
	ld a,(ix+actor.cell0)
	dec a
	ret nz
	ld a,(ix+actor.cell1)
	cp 007h
	ret nz
	ld a,(ix+actor.pos_y)
	cp 0b4h
	jr c,guard_toilet_no
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.state),c
	ld a,(gfx_id)
	cp 018h
	jr z,guard_leaves_toilet_room
	ld a,(screen_id)
	cp 004h
	jr z,door_opens_itself
	xor a
	ret
guard_leaves_toilet_room:
	ld a,(screen_id)
	and a
	jr z,door_opens_itself
	ret
guard_toilet_no:
	or 001h
	ret
; 9F6Bh. Natasha in uniform at the women's toilet, Zanzibar 4F cell (1,9). She stops,
; and the door opens for her.
natasha_at_toilet:
	ld bc,00822h
	ld hl,doors+010h
	ld d,00ch
toilet_door_test:
	ld a,(ix+actor.kind)
	cp b
	ret nz
	ld a,(ix+actor.cell0)
	dec a
	ret nz
	ld a,(ix+actor.cell1)
	cp 009h
	ret nz
	ld a,(ix+actor.pos_y)
	cp 064h
	jr nc,guard_toilet_no
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),008h
	ld (ix+actor.state),c
	call actor_cell
	jr nz,toilet_door_yes
	ld a,(hl)
	cp d
	jr nz,toilet_door_yes
door_opens_itself:
	ld a,009h
	call add_hl_a
	ld (hl),001h
toilet_door_yes:
	xor a
	ret
; 9FA7h. She is in: not drawn (natasha_away) for C0h frames, and the women's toilet
; needs no card, so Snake can follow her.
natasha_in_toilet:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),0c0h
	xor a
	ld (doors+010h+door.card),a
	inc a
	ld (natasha_away),a
	call actor_cell
	call z,sprite_slots_free_4
	jp guard_state_up
; 9FC0h. Frees the first four of sprite_slots.
sprite_slots_free_4:
	ld a,(ix+actor.sprite_slots)
	call sprite_slot_free
	ld a,(ix+actor.sprite_slots+1)
	call sprite_slot_free
	ld a,(ix+actor.sprite_slots+2)
	call sprite_slot_free
	ld a,(ix+actor.sprite_slots+3)
; 9FD5h. A is a 1-based index. The byte at actor_flags plus that index minus 1 is cleared, and the byte at sprite_attr+28h plus 4 times that index becomes E0h.
sprite_slot_free:
	dec a
	ld b,a
	ld de,actor_flags
	call add_de_a
	xor a
	ld (de),a
	ld a,b
	add a,a
	add a,a
	ld hl,sprite_attr+028h
	call add_hl_a
	ld (hl),0e0h
	ret
; 9FEBh. The door opens once more, for her to come out. If Snake is on another screen it
; does not matter.
natasha_door_again:
	ld hl,doors+010h+door.open_now
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),008h
	call actor_cell
	jp nz,guard_state_up
	ld (hl),001h
	jp guard_state_up		; the high byte is the first byte of bank 5

; --- bank 5 @ A000h ---

; A001h. She is back outside, and no card opens the door.
natasha_comes_out:
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (natasha_away),a
	call actor_cell
	jr nz,natasha_out_done
	call actor_colors_load
	ld a,0ffh
	ld (doors+010h+door.card),a
natasha_out_done:
	jp route_go_on
; A019h. The guard (kind 7) of the hut on screen 0Eh, with the laser fence on. When the
; owl egg is equipped and hoots (owl_egg_state 5), he takes it for night and goes to
; switch the fence off (states 1Ch on).
laser_guard_owl:
	ld a,(screen_id)
	cp 00eh
	ret nz
	ld a,(laser_fence_on)
	and a
	ret z
	ld a,(ix+actor.kind)
	cp 007h
	ret nz
	ld a,(ix+actor.state)
	cp 029h
	ret z
	sub 01ch
	cp 005h
	ret c
	ld a,(screen_id)
	cp 00eh
	ret nz
	ld a,(equipped_item)
	cp equip_owl_egg
	ret nz
	ld a,(owl_egg_state)
	cp 005h
	ret nz
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),010h
	ld a,(ix+actor.state)
	cp 021h
	ld a,01ch
	jr nz,laser_guard_owl_put
	ld (ix+actor.frame),000h
	ld a,029h
laser_guard_owl_put:
	ld (ix+actor.state),a
	ret
; A062h. State 1Ch. "Is it that late already?" He goes right.
laser_guard_so_late:
	dec (ix+actor.timer)
	ret nz
	call say_so_late
	ld a,003h
	call guard_walk_04
	jp guard_state_up
; A071h. State 29h. The same, when he stands at the switch already.
laser_guard_at_switch:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),010h
	ld (ix+actor.state),020h
	jp say_so_late
; A080h. State 1Dh. Right, to X 98h, then up.
laser_guard_right:
	ld b,098h
	call walk_right_to
	ret c
	xor a
	jp guard_walk_04
; A08Ah. Walks on to X B. Carry until he is there. Then the next state.
walk_right_to:
	ld a,(ix+actor.pos_x)
	cp b
	jr c,walk_right_on
	call guard_state_up
	or a
	ret
walk_right_on:
	call walk_frame_tick
	scf
	ret
; A09Ah. State 1Eh. Up, to Y 2Ah, then right.
laser_guard_up:
	ld a,(ix+actor.pos_y)
	cp 02ah
	jp nc,walk_frame_tick
	ld a,003h
	call guard_walk_04
	jp guard_state_up
; A0AAh. State 1Fh. To X AAh. There he looks up at the switch for 10h frames.
laser_guard_to_switch:
	ld b,0aah
	call walk_right_to
	ret c
	xor a
	ld (ix+actor.frame),a
	ld (ix+actor.move),a
	ld (ix+actor.timer),010h
	ret
; A0BCh. At the switch: the fence goes out. area_music becomes 8 if it was below.
laser_guard_switch_off:
	dec (ix+actor.timer)
	ret nz
	ld a,002h
	ld (laser_fence_on),a
	ld hl,area_music
	ld a,(hl)
	cp 008h
	jr nc,laser_guard_switch_off_go
	ld a,008h
	ld (area_music),a
	call area_song_start_04
laser_guard_switch_off_go:
	call sfx_switch
	jp guard_state_up
; A0DBh. State 21h. He stays there and turns now and then.
laser_guard_stay:
	inc (ix+actor.timer)
	jp turn_every_16
; A0E1h. State 6. Up, to Y 30h, then left.
beret_trail_up:
	call walk_frame_tick
	ld a,(ix+actor.pos_y)
	cp 030h
	ret nc
	jr beret_trail_go_left
beret_trail_no:
	and a
	ret
; A0EEh. Once Snake is on the screen of kind_guard_tail, he leaves his route and goes:
; up (state 6) or left (state 7). Carry when he does.
beret_trail_start:
	ld a,(beret_trail)
	cp 002h
	jr z,beret_trail_no
	ld a,(ix+actor.kind)
	cp 002h
	jr nz,beret_trail_no
	call actor_cell
	jr nz,beret_trail_no
	ld a,(ix+actor.dpos0)
	and a
	ld bc,00006h
	jr nz,beret_trail_go
beret_trail_go_left:
	ld bc,00207h
beret_trail_go:
	ld a,b
	push bc
	call guard_walk_04
	pop bc
	ld (ix+actor.state),c
	scf
	ret
; A118h. State 7. Left, over the edge, to X 90h on the screens at cell1 5. Then up.
beret_trail_left_go:
	call walk_frame_tick
	call actor_cross_edge_far
	ld a,(ix+actor.cell1)
	cp 005h
	ret nz
	ld a,(ix+actor.pos_x)
	cp 090h
	ret nc
	ld bc,0001bh
	jr beret_trail_go
; A12Fh. State 1Bh. Up, to Y 18h, and out. From now on the green beret is ahead
; (beret_trail 1).
beret_trail_out:
	call walk_frame_tick
	ld a,(ix+actor.pos_y)
	cp 018h
	ret nc
	xor a
	ld (ix+actor.kind),a
	inc a
	ld (beret_trail),a
	ld a,040h
	ld (beret_trail_left),a
	call sprite_slots_addr
	jp sprite_slots_free_far
; A14Bh. State 15h. The masked man of Zanzibar 3F screen 00h has seen Snake and goes to
; put out the light: left to X 70h, then down.
lights_00_left:
	call walk_frame_tick
	ld a,(ix+actor.pos_x)
	cp 070h
	ret nc
	ld (ix+actor.state),017h
; A158h. The frame becomes 2 and guard_walk_04 runs with A of 1.
walk_down:
	ld (ix+actor.frame),002h
	ld a,001h
	jp guard_walk_04
; A161h. State 16h. Left to X 48h, the switch.
lights_00_off:
	call walk_frame_tick
	ld a,(ix+actor.pos_x)
	cp 048h
	ret nc
	ld hl,dark_3f_00
; He stands at the switch. The room at HL goes dark, with a click if Snake is there.
lights_off:
	xor a
	ld (ix+actor.state),a
	ld (ix+actor.frame),a
	ld (ix+actor.move),a
	inc a
	ld (hl),a
	ld a,008h
	ld (ix+actor.wait),a
	call actor_cell
	ret nz
	call sfx_switch
	jp dark_screen_draw_far
; A188h. State 17h. Down to Y B0h, then left.
lights_00_down:
	ld de,01604h
	ld c,002h
lights_down_to:
	call walk_frame_tick
	ld a,(ix+actor.pos_y)
	cp 0b0h
	ret c
	ld (ix+actor.state),d
	ld (ix+actor.frame),e
	ld a,c
	jp guard_walk_04
; A1A0h. State 19h. Down to Y B0h, then right.
lights_10_down:
	ld de,01a06h
	ld c,003h
	jr lights_down_to
; A1A7h. State 18h. The other one, on screen 10h: left to X 50h, then down.
lights_10_left:
	call walk_frame_tick
	ld a,(ix+actor.pos_x)
	cp 050h
	ret nc
	call walk_down
	jp guard_state_up
; A1B6h. State 1Ah. Right to X B0h, the switch.
lights_10_off:
	call walk_frame_tick
	ld a,(ix+actor.pos_x)
	cp 0b0h
	ret c
	ld hl,dark_3f_10
	jp lights_off
; A1C5h. The guard with the trash bag opens the middle of the three doors of Zanzibar 4F
; screen 16h, id 19h. If Snake is elsewhere only its flag is set.
bag_door_open:
	dec (ix+actor.timer)
	ret nz
	ld a,(doors+020h+door.state)
	and a
	jr nz,bag_door_done
	call actor_cell
	ld a,001h
	jr nz,bag_door_flag
	ld (doors+020h+door.open_now),a
	jr bag_door_done
bag_door_flag:
	ld (door_flags+019h),a
bag_door_done:
	ld (ix+actor.timer),008h
	jp guard_state_up
; A1E5h. State 11h. He has the bag: kind_trash_bag comes up at bag_slot.
bag_take:
	dec (ix+actor.timer)
	ret nz
	ld hl,bag_slot
	ld bc,0003fh
	call fill_byte
	push ix
	ld ix,bag_slot
	ld (ix+actor.kind),kind_trash_bag
	ld (ix+actor.hits),0ffh
	call actor_colors_load
	pop ix
	ld (ix+actor.timer),008h
	jp guard_state_up
; A20Ch. Shuts that door behind him: state, open_now and flag cleared, and the picture
; of a shut door copied over it.
bag_door_shut:
	dec (ix+actor.timer)
	ret nz
	call route_go_on
	xor a
	ld (doors+020h+door.state),a
	ld (doors+020h+door.open_now),a
	ld (door_flags+019h),a
	call actor_cell
	ret nz
	ld hl,04840h
	ld de,02840h
	ld bc,01820h
	ld a,(vram_page)
	and a
	ld a,005h
	jr nz,bag_door_shut_copy
	xor a
bag_door_shut_copy:
	jp hmmm
; A236h. State 14h. Goes on with his route when timer is 0.
route_wait:
	dec (ix+actor.timer)
	ret nz
; A23Ah. The state becomes 4.
route_go_on:
	ld (ix+actor.state),004h
	ret
; A23Fh. State 13h. The bag is gone.
bag_put_down:
	push ix
	ld ix,bag_slot
	ld (ix+actor.kind),000h
	call actor_remove
	pop ix
	jr guard_state_up
; A250h. State 1. He walks this leg of his route. The one Snake may follow, Natasha and
; the guard at the toilet have their own places to turn off.
route_walk:
	call beret_trail_start
	ret c
	call natasha_at_toilet
	ret z
	call guard_at_toilet
	ret z
	call goal_reached
	jp c,guard_state_up
	jp walk_frame_tick
; A265h. State 2, the end of a leg. With pause set he looks about for 80h frames first.
route_pause_start:
	ld a,(ix+guard.pause)
	and a
	jr z,route_look_end
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+guard.kept_frame),a
	ld (ix+actor.move),000h
	ld (ix+actor.timer),080h
; A27Bh. The state increments.
guard_state_up:
	inc (ix+actor.state)
	ret
; A27Fh. State 3. He looks about.
route_look:
	call look_about
	jr z,guard_state_up
	ret
; A285h. Ahead and to either side by turns, 10h frames each. Z when timer is 0.
look_about:
	dec (ix+actor.timer)
	ret z
	ld b,000h
	bit 4,(ix+actor.timer)
	jr z,look_about_put
	ld b,008h
	bit 5,(ix+actor.timer)
	jr z,look_about_put
	inc b
look_about_put:
	ld a,(ix+guard.kept_frame)
	and 0feh
	add a,b
	ld (ix+actor.frame),a
	or 001h
	ret
; A2A6h. State 5. He looks about at a stop of the route.
route_stop_look:
	call look_about
	ret nz
route_look_end:
	jp route_go_on
; A2ADh. A guard in a search, by state.
guard_search_run:
	ld a,(ix+actor.state)
	cp 025h
	jp z,box_test
	cp 026h
	jp z,box_shoot
	call dispatch_a          ; word table follows

guard_search_states:
	defw search_start
	defw search_walk
	defw search_stand
	defw leave_walk
	defw leave_find
	defw walk_frame_tick
	defw noise_go
	defw black_color_unused
	defw guard_reel_tick_far
	defw guard_dazed
	defw noise_walk_2
	defw search_stand_2
guard_search_states_end:
; A2D5h. State 0. He comes in the way Snake did and walks on for 18h to 5Fh frames.
search_start:
	call guard_state_up
	xor a
	ld (ix+hunter.turns),a
	ld (ix+guard.blocked),a
	ld a,(gfx_id)
	and a
	ld a,(entry_dir)
	jr z,search_start_way
	ld a,(room_entry_dir)
search_start_way:
	dec a
search_turn:
	ld (ix+guard.heading),a
	call guard_walk_04
	push ix
	pop hl
	ld a,l
	and 010h
	ld bc,03f20h
	jr z,search_turn_time
	ld bc,01f18h
search_turn_time:
	call rand_byte
	and b
	add a,c
	ld (ix+actor.timer),a
	ret
; A309h. State 1. Walks about the screen. At a wall, at the edge, near the other one, or
; when his time is up he takes another way, and every fourth time he stands. When the
; search is over he leaves.
search_walk:
	ld a,(search_over)
	and a
	jr nz,search_leave
	call inside_screen
	jr nc,search_walk_wall
	call walls_on_axis
	jr nz,search_walk_wall
	call hunters_meet
	jr c,search_walk_wall
	dec (ix+actor.timer)
	jp nz,walk_frame_tick
	inc (ix+hunter.turns)
	ld a,(ix+hunter.turns)
	and 003h
	jr z,search_walk_stand
search_turn_back:
	ld a,(ix+guard.heading)
	xor 002h
	and 002h
	ld b,a
	call slot_odd
	and 001h
	or b
	jr search_turn
search_walk_wall:
	call step_back
	inc (ix+hunter.turns)
	ld a,(ix+hunter.turns)
	and 003h
	jr z,search_walk_stand
	ld a,(ix+guard.heading)
	cp 002h
	jr nc,search_walk_side
	call room_beside
	jr search_turn
search_walk_side:
	call room_above_below
	jr search_turn
search_walk_stand:
	ld (ix+actor.move),000h
	ld (ix+actor.timer),0c0h
	jp guard_state_up
; A367h. "He doesn't seem to be here." Then he goes, some way or other (state 3).
search_leave:
	call say_not_here
	ld (ix+actor.state),003h
	call rand_byte
	and 003h
	jp guard_walk_04
; A376h. The move is cleared and the state becomes 0Bh. pos_y and pos_x below 30h are raised to 30h, and pos_x is capped at 68h. The pair is stored at D439h. A 58h by 10h rectangle is copied, a 58h by 0Ch block is filled with 99h, and rect draws it in color 7.
paint_box:
	ld (ix+actor.move),000h
	ld (ix+actor.state),00bh
	ld a,(ix+actor.pos_y)
	sub 030h
	jr nc,paint_box_y
	xor a
paint_box_y:
	ld l,a
	ld a,(ix+actor.pos_x)
	sub 030h
	ld h,000h
	jr c,paint_box_go
	ld h,068h
	cp h
	jr nc,paint_box_go
	ld h,a
paint_box_go:
	ld (0d439h),hl
	ld de,000e0h
	ld bc,05810h
	ld a,(vram_page)
	push hl
	call hmmm
	pop hl
	ld bc,0580ch
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	call hmmv
	pop hl
	ld de,0580ch
	ld c,007h
	ld a,(vram_page)
	jp rect
; A3C0h. Carry when two alert guards stand within 10h in Y and 0Ch in X of each other:
; the first two of beam_actors. Z when search_left is 0 or one is missing.
hunters_meet:
	ld a,(search_left)
	and a
	ret z
	ld hl,beam_actors
	ld de,beam_actors+040h
	ld a,(de)
	and (hl)
	ret z
	inc hl
	inc hl
	inc hl
	inc de
	inc de
	inc de
	ld a,(de)
	sub (hl)
	jr nc,hunters_meet_y
	neg
hunters_meet_y:
	cp 010h
	ret nc
	inc hl
	inc hl
	inc de
	inc de
	ld a,(de)
	sub (hl)
	jr nc,hunters_meet_x
	neg
hunters_meet_x:
	cp 00ch
	ret
; A3EAh. Bit 0 of A is 1 for every other slot, so that two guards don't do the same.
slot_odd:
	push ix
	pop hl
	ld a,l
	rrca
	rrca
	rrca
	rrca
	ret
; A3F3h. A is 2 (left) or 3 (right), whichever has more room, or his way turned round if
; there are fewer than 4 open tiles.
room_beside:
	ld c,008h
	call room_count_x
	push bc
	ld c,0f8h
	call room_count_x
	ld a,b
	ld d,b
	pop bc
	add a,b
	cp 004h
	jr c,way_turned_round
	ld a,d
	cp b
	ld a,002h
	ret nc
	ld a,003h
	ret
way_turned_round:
	ld a,(ix+guard.heading)
	rra
	ccf
	rla
	ret
; A415h. The step in C is added to pos_y. B counts cells until one is blocked or the coordinate reaches C0h.
room_count_y:
	ld d,001h
	jr room_count
; A419h. The step in C is added to pos_x. B counts cells until one is blocked or the coordinate reaches C0h.
room_count_x:
	ld d,000h
room_count:
	ld h,(ix+actor.pos_x)
	ld a,(ix+actor.pos_y)
	sub 006h
	ld l,a
	ld b,000h
room_count_loop:
	push hl
	push de
	push bc
	call map_blocked
	pop bc
	pop de
	pop hl
	ret c
	ld a,d
	and a
	jr nz,room_count_down
	ld a,h
	add a,c
	ld h,a
	jr room_count_next
room_count_down:
	ld a,l
	add a,c
	ld l,a
room_count_next:
	cp 0c0h
	ret nc
	inc b
	jr room_count_loop
; A442h. The same for 0 (up) and 1 (down).
room_above_below:
	ld c,008h
	call room_count_y
	push bc
	ld c,0f8h
	call room_count_y
	ld a,b
	ld d,b
	pop bc
	add a,b
	cp 004h
	jr c,way_turned_round
	ld a,d
	cp b
	ld a,000h
	ret nc
	ld a,001h
	ret
; A45Dh. Move bit 0 returns carry when pos_y is in B0h..BFh. Otherwise dpos1 bit 7 set uses that window on pos_x, and bit 7 clear returns carry when pos_x is below B4h.
inside_screen:
	ld a,(ix+actor.move)
	rra
	ld bc,010b0h
	ld a,(ix+actor.pos_y)
	jr c,inside_screen_test
	ld a,(ix+actor.dpos1)
	rla
	ld a,(ix+actor.pos_x)
	ld bc,000b4h
	jr nc,inside_screen_test
	ld bc,010b0h
inside_screen_test:
	sub b
	cp c
	ret
; A47Bh. State 2. He stands and turns for C0h frames.
search_stand:
	ld a,(search_over)
	and a
	jp nz,search_leave
	dec (ix+actor.timer)
	jr z,search_stand_end
	ld a,(ix+actor.timer)
	and 00fh
	ret nz
	jp guard_turn_step_04
; A490h. State 0Bh. The same after a noise.
search_stand_2:
	dec (ix+actor.timer)
	jp nz,turn_every_16
search_stand_end:
	ld (ix+actor.state),001h
	jp search_turn_back
; A49Dh. State 3. Leaving: straight on, until there is a wall. Then he turns.
leave_walk:
	call walls_on_axis
	jp z,walk_frame_tick
	call guard_state_up
	jp leave_turn
; A4A9h. State 4. Leaving: he follows the wall until he finds a way that is open to the
; edge of the screen (state 5).
leave_find:
	ld a,(ix+actor.move)
	rra
	jr nc,leave_find_side
	ld a,(ix+actor.dpos0)
	rla
	ld a,000h
	ld de,00101h
	jr c,leave_find_scan
	inc a
	ld de,01002h
	jr leave_find_scan
leave_find_side:
	ld a,(ix+actor.dpos1)
	rla
	ld a,002h
	ld de,00104h
	jr c,leave_find_scan
	inc a
	ld de,01008h
leave_find_scan:
	push de
	ld (ix+guard.heading),a
	ld hl,side_scans
	call dispatch_hl
	pop de
	ld a,c
	and 00eh
	jr nz,leave_find_wall
	ld a,c
	and d
	jr nz,leave_find_open
leave_find_wall:
	push de
	call walls_around
	pop de
	ld a,e
	and c
	jp z,walk_frame_tick
	xor a
	ld (ix+guard.blocked),a
	jp leave_turn
leave_find_open:
	inc (ix+guard.blocked)
	ld a,(pager_index)
	cp zone_tower_rear
	ld b,005h
	jr nz,leave_find_count
	ld a,(cell0)
	cp 004h
	jr nc,leave_find_count
	ld b,003h
leave_find_count:
	ld a,(ix+guard.blocked)
	cp b
	jp nc,walk_frame_tick
	ld h,(ix+actor.pos_x)
	ld l,(ix+actor.pos_y)
	ld a,(ix+actor.move)
	rra
	jr nc,leave_find_x
	ld a,(ix+actor.dpos0)
	rla
	ld b,008h
	jr nc,leave_find_y_loop
	ld b,0f8h
leave_find_y_loop:
	ld a,l
	cp 0c0h
	jp nc,guard_state_up
	push hl
	push bc
	ld a,h
	sub 004h
	ld h,a
	call map_blocked
	pop bc
	pop hl
	jr c,leave_turn_other
	push hl
	push bc
	ld a,h
	add a,003h
	ld h,a
	call map_blocked
	pop bc
	pop hl
	jr c,leave_turn_other
	ld a,l
	add a,b
	ld l,a
	jr leave_find_y_loop
leave_find_x:
	ld a,(ix+actor.dpos1)
	rla
	ld b,008h
	jr nc,leave_find_x_loop
	ld b,0f8h
leave_find_x_loop:
	ld a,h
	cp 0c0h
	jp nc,guard_state_up
	push hl
	push bc
	dec l
	call map_blocked
	pop bc
	pop hl
	jr c,leave_turn_other
	push hl
	push bc
	ld a,l
	sub 004h
	ld l,a
	call map_blocked
	pop bc
	pop hl
	jr c,leave_turn_other
	ld a,h
	add a,b
	ld h,a
	jr leave_find_x_loop
leave_turn_other:
	ld hl,leave_turns_other
	jr leave_turn_go
leave_turn:
	ld hl,leave_turns
leave_turn_go:
	ld a,(ix+guard.heading)
	call lookup_byte
	ld (ix+guard.heading),a
	push af
	call walls_around
	pop af
	ld b,a
	inc b
	ld a,c
leave_turn_wall:
	rra
	djnz leave_turn_wall
	jr c,leave_turn
	ld a,(ix+guard.heading)
	jp guard_walk_04
; Four five-cell probes. heading picks the step and the mask.
side_scans:
	defw side_scan_up
	defw side_scan_down
	defw side_scan_left
	defw side_scan_right
; A5A3h. DE is 0006h and BC is 0BEEh.
side_scan_up:
	ld de,00006h
	ld bc,00beeh
side_scan:
	ld a,(ix+actor.pos_y)
	add a,c
	ld l,a
	ld a,(ix+actor.pos_x)
	add a,b
	ld h,a
	ld bc,00500h
side_scan_loop:
	push hl
	push de
	push bc
	call map_blocked
side_scan_next:
	pop bc
	pop de
	pop hl
	rl c
	ld a,h
	add a,d
	ld h,a
	ld a,l
	add a,e
	ld l,a
	djnz side_scan_loop
	ret
; A5CAh. DE is 0006h and BC is 0F3EEh. Five cells are probed.
side_scan_down:
	ld de,00006h
	ld bc,0f3eeh
	jr side_scan
; A5D2h. DE is 0600h and BC is 0F3EEh. Five cells are probed.
side_scan_left:
	ld de,00600h
	ld bc,0f3eeh
	jr side_scan
; A5DAh. DE is 0600h and BC is 0F406h. Five cells are probed.
side_scan_right:
	ld de,00600h
	ld bc,0f406h
	jr side_scan
; heading picks one byte. leave_turns_other is the same list shifted by 4.
leave_turns:
	defb 002h, 003h, 001h, 000h
leave_turns_other:
	defb 003h, 002h, 000h, 001h
; A5EAh. noise_walk_1_go returning carry sets the state to 0Ah.
black_color_unused:
	call noise_walk_1_go
	ret nc
	ld (ix+actor.state),00ah
	ret
; A5F3h. Black Color. Only while Snake is on his screen.
black_color_run:
	call actor_cell
	jp nz,alert_theme_clear
	ld hl,bgm_boss_talk
	call boss_intro_once
	ld a,(ix+actor.state)
	ld hl,black_color_states
	call dispatch_hl
	call actor_move_now
	ld a,(ix+actor.state)
	cp 006h
	ret c
	jp alert_theme_arm
; State picks one handler.
black_color_states:
	defw black_color_next
	defw black_color_meet
	defw black_color_talk
	defw black_color_talk_run
	defw black_color_change
	defw black_color_talk_2
	defw black_color_fight
	defw black_color_middle
	defw black_color_corner
	defw black_color_flicker_out
	defw black_color_flicker_in
	defw black_color_throwing
	defw black_color_throwing
	defw black_color_leave
	defw black_color_kneel
	defw black_color_last_talk
	defw black_color_last_talk_run
	defw black_color_over
; A638h. The state increments.
black_color_next:
	inc (ix+actor.state)
	ret
; A63Ch. State 1. Snake has come to the middle of the room.
black_color_meet:
	call snake_pos
	ld a,l
	sub 050h
	cp 030h
	ret nc
	ld a,h
	sub 078h
	cp 008h
	ret nc
	ld hl,story_flags+(story_black_color_met>>3)
	set 7-(story_black_color_met&7),(hl)
	ld a,001h
	ld (busy),a
	ld (ix+actor.timer),020h
	call black_color_next
	jp alert_theme_set
; A65Fh. State 2. His first words, after 20h frames.
black_color_talk:
	dec (ix+actor.timer)
	ret nz
	ld de,00010h
; Opens the text box for DE and goes to the next state.
black_color_say:
	call text_box_open
	jp black_color_next
; A66Ch. State 3. The rest of that text. Then song 4Ah, and 40h frames for the change.
black_color_talk_run:
	ld c,040h
	call black_color_talk_step
	ret nc
	jp sfx_black_color_change
; A675h. Runs the text box. At its end the timer is C, the next state comes, and carry
; is set.
black_color_talk_step:
	push bc
	call text_step_04
	pop bc
	ret nz
	ld (ix+actor.wait),000h
	ld (ix+actor.timer),c
	call text_box_close
	call black_color_next
	scf
	ret
; A68Ah. State 4. A flickering column of sprites stands over him while his picture
; changes: frame 2, then 7. Then he speaks again.
black_color_change:
	call black_color_column
	dec (ix+actor.timer)
	jr z,black_color_change_end
	ld a,(ix+actor.timer)
	cp 01dh
	call z,black_color_change_frame
	cp 010h
	ret nz
	ld (ix+actor.frame),007h
	ret
; A6A2h. The frame becomes 2.
black_color_change_frame:
	ld (ix+actor.frame),002h
	ret
black_color_change_end:
	call column_sprites_hide
	ld de,00110h
	jr black_color_say
; A6AFh. Three pairs of sprites one above the other at X 58h, with two patterns by
; turns.
black_color_column:
	ld hl,sprite_attr+060h
	ld b,003h
	ld d,060h
black_color_column_loop:
	ld (hl),d
	inc hl
	ld (hl),058h
	inc hl
	ld a,(ix+actor.timer)
	rra
	ld a,028h
	ld e,02ch
	jr c,black_color_column_pat
	ld a,030h
	ld e,034h
black_color_column_pat:
	ld (hl),a
	inc hl
	inc hl
	ld (hl),d
	inc hl
	ld (hl),058h
	inc hl
	ld (hl),e
	inc hl
	inc hl
	ld a,d
	sub 00ah
	ld d,a
	djnz black_color_column_loop
	ld hl,sprite_color+0180h
	ld de,black_color_column_colors
	jp unpack
black_color_column_colors:
	defb 010h, 007h, 010h, 008h, 010h, 007h, 010h, 008h
	defb 010h, 007h, 010h, 008h, 000h
; A6F0h. HL is sprite_attr+60h. 20h bytes there are filled with E0h.
column_sprites_hide:
	ld hl,sprite_attr+060h
sprites_hide_8:
	ld bc,0001fh
	ld a,0e0h
	jp fill_with
; A6FBh. State 5. That text, then the song of the fight.
black_color_talk_2:
	ld c,000h
	call black_color_talk_step
	ret nc
	jp boss_fight_theme
; A704h. State 6. Snake can move again, and he can be hit.
black_color_fight:
	xor a
	ld (busy),a
	ld (ix+boss.anim),a
	ld (ix+actor.timer),a
black_color_fight_frame:
	ld (ix+actor.frame),a
	inc a
	ld (ix+boss.can_hit),a
	jp black_color_next
; A718h. State 7. Snake is away from the middle of the room, and he walks about there.
; When Snake comes in, or he was hit, he goes to a corner.
black_color_middle:
	ld a,(ix+boss.flash)
	dec a
	jr z,black_color_to_corner
	call snake_in_middle
	jr c,black_color_to_corner
	ld a,(ix+actor.dpos0)
	and a
	jr nz,black_color_middle_go
	ld a,(ix+actor.pos_x)
	cp 080h
	jp nc,boss_turn_side
black_color_middle_go:
	call boss_roam_step
	ld a,(ix+actor.timer)
	and a
	ret nz
	jp black_color_throw
; State 9 takes him to one of the four corners, picked at random.
black_color_to_corner:
	ld (ix+actor.state),009h
	ld hl,black_color_corners
; A743h. One of the four places at HL, at random, becomes other_y and other_x. For 8
; frames nothing hits him.
black_color_pick_spot:
	call rand_byte
	and 003h
	call lookup_word
	ld (ix+black_color.other_y),l
	ld (ix+black_color.other_x),h
	xor a
	ld (ix+actor.move),a
	ld (ix+boss.can_hit),a
	ld (ix+actor.timer),008h
	jp sfx_black_color_move
black_color_corners:
	defw 1830h, 7030h, 18a8h, 70a8h
; A767h. Carry when Snake is in the middle of the room: X 38h to C7h, Y 50h to 7Fh.
snake_in_middle:
	call snake_pos
	ex de,hl
	ld a,d
	sub 038h
	cp 090h
	ret nc
	ld a,e
	sub 050h
	cp 030h
	ret
; A777h. Sets his speed for the way his frame looks.
boss_walk_frame:
	ld a,(ix+actor.frame)
	rrca
	and 003h
; A77Dh. The same, for way A: 0 up, 1 down, 2 left, 3 right.
boss_walk_dir:
	ld b,a
	ld a,(ix+actor.kind)
; A781h. Speed from boss_speeds by kind A, and way B.
boss_walk_set:
	ld hl,boss_speeds-6
	call lookup_word
	ex de,hl
	ld a,b
	ld hl,boss_walk_dirs
	call dispatch_hl
	call dpos_x_put
	ex de,hl
	call dpos_y_put
	ld a,003h
	ld (ix+actor.move),a
	ret
boss_walk_dirs:
	defw boss_walk_up, boss_walk_down, boss_walk_left, boss_walk_right
; A7A4h. DE is negated. HL keeps that word and DE becomes 0.
boss_walk_up:
	call negate_de
; A7A7h. HL keeps DE and DE becomes 0.
boss_walk_down:
	ex de,hl
	ld de,00000h
	ret
; A7ACh. DE is negated and HL becomes 0.
boss_walk_left:
	call negate_de
; A7AFh. HL becomes 0. DE is unchanged.
boss_walk_right:
	ld hl,00000h
	ret
; A7B3h. Speeds by kind, from boss_black_color on. boss_walk_set reads them from 6 bytes
; before, so kinds 1 and 2 would read code.
boss_speeds:
	defb 000h, 004h, 000h, 004h, 000h, 002h, 000h, 003h
	defb 080h, 003h, 080h, 001h, 080h, 003h, 080h, 002h
; A7C3h. State 8. Snake is in the middle, and he walks about outside it. When Snake
; leaves it, or he was hit, he goes back in.
black_color_corner:
	ld a,(ix+boss.flash)
	dec a
	jp z,black_color_to_middle
	call snake_in_middle
	jp nc,black_color_to_middle
	ld a,(ix+actor.dpos0)
black_color_corner_way:
	and a
	jr nz,black_color_corner_go
	ld a,(ix+actor.pos_x)
	cp 090h
	jp nc,boss_turn_side
black_color_corner_go:
	call boss_roam_step
	ld a,(ix+actor.timer)
	and a
	ret nz
; A7E6h. He stops, turns to Snake and throws. State 0Bh does it.
black_color_throw:
	ld a,(ix+actor.frame)
	ld (ix+black_color.kept_frame),a
	call boss_face_throw
	ld bc,00c0bh
	ld (ix+actor.timer),b
	ld (ix+actor.move),000h
	ld a,(ix+actor.state)
	ld (ix+black_color.kept_state),a
	ld (ix+actor.state),c
	ret
; A803h. One step of a walk at random. At the edge of the screen or at a wall he turns
; back, at_wall is set and the timer is 0.
boss_roam_step:
	call boss_anim_step
	ld (ix+black_color.at_wall),000h
	dec (ix+actor.timer)
	ret z
	ld a,(ix+actor.pos_y)
	sub 020h
	cp 0a0h
	jr nc,boss_roam_back
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jr nc,boss_roam_back
	call walls_around
	ld a,(ix+actor.move)
	rra
	ld a,003h
	jr c,boss_roam_walls
	ld a,00ch
boss_roam_walls:
	and c
	ret z
boss_roam_back:
	ld (ix+actor.timer),000h
	ld (ix+black_color.at_wall),001h
	call dpos_negate
	ld a,003h
	jp actor_move_by
; A83Fh. Turns left or right of the way he goes, at random, for a new walk.
boss_turn:
	call boss_pick_side
	jr boss_turn_go
; A844h. Any way that is free, at random, for a new walk.
boss_turn_any:
	call boss_pick_any
boss_turn_go:
	call boss_walk_frame
	call rand_byte
	and 007h
	add a,008h
	ld (ix+actor.timer),a
	ld c,a
	ld a,(ix+actor.kind)
	cp 005h
	ret nz
	ld a,c
	add a,010h
	ld (ix+actor.timer),a
	ret
; A862h. State 0Ah takes him to one of four places in the middle.
black_color_to_middle:
	ld hl,black_color_middles
	call black_color_pick_spot
	ld (ix+actor.state),00ah
	ret
black_color_middles:
	defw 4860h, 6860h, 4878h, 6878h
; A875h. Up or down when he goes left or right, and the other way round.
boss_pick_side:
	call rand_byte
	ld d,a
	ld a,(ix+actor.frame)
	cp 004h
	jr nc,boss_pick_side_hi
	ld a,d
	rra
	ld d,004h
	jr c,boss_pick_open
	ld d,006h
	jr boss_pick_open
boss_pick_side_hi:
	ld a,d
	rra
	ld d,000h
	jr c,boss_pick_open
	ld d,002h
	jr boss_pick_open
; A894h. A way at random.
boss_pick_any:
	call rand_byte
	rlca
	rlca
	and 006h
	ld d,a
boss_pick_open:
	call boss_way_blocked
	jr nc,boss_pick_put
	ld a,d
	rrca
	and 003h
	ld hl,boss_way_back
	call add_hl_a
	ld d,(hl)
boss_pick_put:
	ld (ix+actor.frame),d
	ret
; A8B0h. Carry when way D has a wall. C has the bits of walls_around.
boss_way_blocked:
	ld a,d
	rrca
	and 003h
	ld b,a
	inc b
	ld a,c
boss_way_blocked_loop:
	rra
	djnz boss_way_blocked_loop
	ret
boss_way_back:
	defb 002h, 000h, 006h, 004h
; A8BFh. Turns him left, or right if he goes left already.
boss_turn_side:
	ld a,(ix+actor.frame)
	and 0feh
	cp 004h
	ld a,006h
	jr z,boss_turn_side_put
	ld a,004h
boss_turn_side_put:
	ld (ix+actor.frame),a
	jp boss_walk_frame
; A8D2h. The throwing picture that looks at Snake.
boss_face_throw:
	call boss_snake_quarter
	ld a,b
	add a,a
	add a,008h
	inc a
	ld (ix+actor.frame),a
	ret
; A8DEh. State 9. For 8 frames he is seen at both places by turns. Then he is in the
; corner, state 8.
black_color_flicker_out:
	call black_color_swap
	ret nz
	ld (ix+boss.can_hit),001h
	ld (ix+actor.state),008h
	jp boss_walk_frame
; A8EDh. Changes his place with the other one. Z at the end of the 8 frames.
black_color_swap:
	dec (ix+actor.timer)
	ret z
	ld a,(ix+actor.pos_y)
	ld b,(ix+black_color.other_y)
	ld (ix+actor.pos_y),b
	ld (ix+black_color.other_y),a
	ld a,(ix+actor.pos_x)
	ld b,(ix+black_color.other_x)
	ld (ix+actor.pos_x),b
	ld (ix+black_color.other_x),a
	ret
; A90Ah. State 0Ah. The same into the middle, then state 7.
black_color_flicker_in:
	call black_color_swap
	ret nz
	ld (ix+boss.can_hit),001h
	ld (ix+actor.state),007h
	jp boss_walk_frame
; A919h. States 0Bh and 0Ch. Throws every fourth frame, three times. Then he goes on as
; before, and turns if a wall had stopped him.
black_color_throwing:
	dec (ix+actor.timer)
	jr z,black_color_throw_end
	ld a,(ix+actor.timer)
	and 003h
	ret z
	cp 002h
	ret nz
	jp black_color_fire
black_color_throw_end:
	ld a,(ix+black_color.kept_state)
	ld (ix+actor.state),a
	call walls_around
	ld a,(ix+black_color.at_wall)
	and a
	jp z,boss_turn_any
	ld a,(ix+black_color.kept_frame)
	ld (ix+actor.frame),a
	jp boss_turn
; A943h. State 0Dh, beaten. He walks away from the edge of the room for 18h frames.
black_color_leave:
	call black_color_next
	ld a,001h
	ld (busy),a
	ld (ix+actor.timer),018h
	ld de,00100h
	ld a,(ix+actor.pos_y)
	cp 040h
	jr c,black_color_leave_x
	cp 090h
	jr nc,black_color_leave_x
	ld a,(ix+actor.pos_x)
	cp 028h
	jr c,black_color_leave_y
	cp 098h
	jr nc,black_color_leave_y
black_color_leave_x:
	ld (ix+actor.move),002h
	ld b,006h
	ld a,(ix+actor.pos_x)
	cp 080h
	jr c,black_color_leave_x_put
	call nc,negate_de
	ld b,004h
black_color_leave_x_put:
	ld (ix+actor.frame),b
	jp dpos_x_put
black_color_leave_y:
	ld (ix+actor.move),001h
	ld b,002h
	ld a,(ix+actor.pos_y)
	cp 060h
	jr c,black_color_leave_y_put
	call negate_de
	ld b,000h
black_color_leave_y_put:
	ld (ix+actor.frame),b
	jp dpos_y_put
; A998h. State 0Eh. Then frame 10h, and song 93h.
black_color_kneel:
	dec (ix+actor.timer)
	jp nz,boss_anim_step
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),020h
	ld (ix+actor.frame),010h
	call black_color_step_aside
	call bgm_boss_down
	ld hl,snd_stop_music
	call area_song_change
	jp black_color_next
; A9B9h. Moves his X to one of three columns when he stopped at certain places of the
; room.
black_color_step_aside:
	ld a,(ix+actor.pos_y)
	ld b,a
	sub 040h
	cp 058h
	ret nc
	ld a,(ix+actor.pos_x)
	cp 030h
	ld c,018h
	jr c,black_color_step_aside_put
	cp 048h
	ld c,048h
	jr c,black_color_step_aside_put
	cp 098h
	ld c,0a8h
	jr nc,black_color_step_aside_put
	cp 078h
	ret c
	ld a,b
	sub 070h
	cp 010h
	ret nc
black_color_step_aside_put:
	ld (ix+actor.pos_x),c
	ret
; A9E4h. State 0Fh. His last words. The box is put where it covers neither him nor
; Snake.
black_color_last_talk:
	dec (ix+actor.timer)
	ret nz
	call bgm_confession
	ld (ix+boss.anim),000h
	ld b,000h
	ld a,(pos_y)
	cp 040h
	jr c,black_color_talk_row
	inc b
	cp 080h
	jr c,black_color_talk_row
	inc b
black_color_talk_row:
	ld a,(ix+actor.pos_y)
	ld c,000h
	cp 040h
	jr c,black_color_talk_put
	inc c
	cp 080h
	jr c,black_color_talk_put
	inc c
black_color_talk_put:
	ld a,b
	add a,a
	add a,b
	add a,c
	ld hl,black_color_talk_rows
	call add_hl_a
	ld e,(hl)
	ld d,002h
	jp black_color_say
; Where that box goes, by the third of the screen Snake is in, then the one he is in.
black_color_talk_rows:
	defb 050h, 090h, 050h, 090h, 010h, 010h, 050h, 010h, 050h
; AA26h. State 10h. The rest of that text.
black_color_last_talk_run:
	ld c,020h
	call black_color_talk_step
	ret nc
	ld (ix+actor.timer),010h
	inc (ix+actor.frame)
	jp bgm_boss_down
; AA36h. State 11h. Then he goes to the common end of a boss, state 20h.
black_color_over:
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (busy),a
	ld (ix+actor.state),020h
	ret
; AA43h. The byte at ultrabox_step of 0 returns. Otherwise it is decremented and dispatched.
ultrabox_fight_run:
	ld de,ultrabox_step
	ld a,(de)
	and a
	ret z
	dec a
	call dispatch_a          ; word table follows

ultrabox_fight_states:
	defw ultrabox_begin
	defw ultrabox_intro_run
	defw ultrabox_watch
	defw ultrabox_beaten
	defw ultrabox_card_wait
	defw ultrabox_card_drop
ultrabox_fight_states_end:
; AA59h. Step 5. A wait, then the reward.
ultrabox_card_wait:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	ld (hl),010h
	dec hl
	inc (hl)
	jp boss_reward
; AA64h. Step 6. The card falls, and the fight is over.
ultrabox_card_drop:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	dec hl
	ld (hl),000h
	ld c,pin_card7
	ld de,06070h
	call pin_04
	ld a,001h
	ld (theme_at_once),a
	jp sfx_item_drop
; AA7Bh. Step 4. All four are gone. The beaten boss is marked and its story flags set.
ultrabox_beaten:
	ex de,hl
	inc (hl)
	inc hl
	ld (hl),010h
	ld ix,bosses
	ld (ix+actor.kind),boss_ultrabox
	call boss_beaten_story
	ld (ix+actor.kind),000h
	ret
; AA90h. Step 1. Clears the four slots and puts the four at the sides of the car, unseen
; yet.
ultrabox_begin:
	ex de,hl
	inc (hl)
	inc hl
	ld (hl),040h
	inc hl
	xor a
	ld (hl),a
	ld (ultrabox_intro),a
	ld hl,bosses
	ld bc,0007fh
	call fill_byte
	ld hl,story_flags+(story_ultrabox_met>>3)
	set 7-(story_ultrabox_met&7),(hl)
	ld hl,ultrabox_spots
	ld ix,bosses
	ld bc,00400h
ultrabox_begin_loop:
	ld (ix+actor.kind),boss_ultrabox
	ld a,(hl)
	ld (ix+actor.pos_y),a
	inc hl
	ld a,(hl)
	ld (ix+actor.pos_x),a
	inc hl
	ld a,(hl)
	ld (ix+actor.frame),a
	inc hl
	ld (ix+ultrabox.number),c
	ld de,(cell0)
	ld (ix+actor.cell0),e
	ld (ix+actor.cell1),d
	ld (ix+actor.hits),020h
	ld de,00020h
	add ix,de
	inc c
	djnz ultrabox_begin_loop
	xor a
	ld (bosses),a
	ld (bosses+020h),a
	ld (bosses+040h),a
	ld (bosses+060h),a
	jp ultrabox_sprites_load
; Y, X and frame of the four: top, bottom, left, right.
ultrabox_spots:
	defb 01ch, 060h, 009h, 0b0h, 060h, 008h
	defb 070h, 024h, 00bh, 070h, 09ch, 00ah
; AAFBh. Step 2. The scene before the fight, by ultrabox_intro.
ultrabox_intro_run:
	ld hl,bgm_boss_talk
	call boss_intro_once
	ld de,ultrabox_intro
	ld a,(de)
	call dispatch_a          ; word table follows

ultrabox_intro_states:
	defw ultrabox_intro_1
	defw ultrabox_intro_2
	defw ultrabox_intro_3
	defw ultrabox_intro_4
	defw ultrabox_intro_5
	defw ultrabox_intro_talk
	defw ultrabox_intro_talk_run
	defw ultrabox_all_in
ultrabox_intro_states_end:
; AB18h. The radio mark comes up next, after 20h frames.
ultrabox_intro_1:
	ex de,hl
	ld a,001h
	ld (busy),a
	inc (hl)
	inc hl
	ld (hl),020h
	ret
; AB23h. Song 81h, and the mark appears.
ultrabox_intro_2:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	ld (hl),040h
	dec hl
	inc (hl)
	call bgm_bad_call
	xor a
	jp corner_mark_start_04
; AB32h. The mark blinks for 40h frames, then the call starts.
ultrabox_intro_3:
	push de
	call corner_mark_tick_04
	pop hl
	inc hl
	dec (hl)
	ret nz
	ld (hl),020h
	dec hl
	inc (hl)
	ld a,001h
	ld (script_call),a
	call corner_mark_stop_04
	xor a
	jp boss_call_start
; AB4Ah. After the call, the boss song.
ultrabox_intro_4:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	dec hl
	inc (hl)
	jp bgm_boss_intro
; AB53h. Three of the four are there.
ultrabox_intro_5:
	xor a
	ld (script_call),a
	ex de,hl
	inc (hl)
	inc hl
	ld (hl),008h
	ld a,00bh
	ld (bosses+020h),a
	ld (bosses+040h),a
	ld (bosses+060h),a
	ret
; AB68h. They speak.
ultrabox_intro_talk:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	dec hl
	inc (hl)
	ld de,00810h
	jp text_box_open
; AB74h. The rest of that text.
ultrabox_intro_talk_run:
	call text_step_04
	ret nz
	call text_box_close
	ld hl,ultrabox_intro
	inc (hl)
	ret
; AB80h. The fourth one comes, and the fight starts.
ultrabox_all_in:
	ld a,003h
	ld (ultrabox_step),a
	xor a
	ld (busy),a
	ld a,00bh
	ld (bosses),a
	ld ix,bosses
	jp boss_fight_theme
; AB95h. Step 3, the fight. Every fourth frame, each one still at its side may jump in
; when Snake is on the other half of the car. Every 80h frames all of them on the floor
; jump back.
ultrabox_watch:
	push de
	call ultrabox_any_left
	pop hl
	ret z
	dec c
	jr nz,ultrabox_watch_tick
	inc de
	ld a,(de)
	and a
	ret nz
ultrabox_watch_tick:
	inc hl
	dec (hl)
	ret nz
	ld (hl),004h
	inc hl
	inc (hl)
	ld a,(hl)
	and 01fh
	jr z,ultrabox_all_back
	call snake_pos
	ex de,hl
	ld hl,bosses
	ld bc,00400h
ultrabox_watch_loop:
	push bc
	push hl
	ld a,(hl)
	and a
	jr z,ultrabox_watch_next
	inc hl
	ld a,(hl)
	and a
	jr nz,ultrabox_watch_next
	push hl
	call ultrabox_may_jump
	pop hl
	jr nc,ultrabox_watch_next
	ld (hl),001h
ultrabox_watch_next:
	pop hl
	ld bc,00020h
	add hl,bc
	pop bc
	inc c
	djnz ultrabox_watch_loop
	ret
; ABD6h. Z when all four are beaten, and step 4 comes.
ultrabox_any_left:
	call ultrabox_count_04
	ld a,c
	and a
	ret nz
	ld a,004h
	ld (ultrabox_step),a
	xor a
	ret
; ABE3h. Carry when number C may jump in: Snake is not close to its side.
ultrabox_may_jump:
	ld a,c
	call dispatch_a          ; word table follows

ultrabox_may_jump_ways:
	defw ultrabox_top_may
	defw ultrabox_bottom_may
	defw ultrabox_left_may
	defw ultrabox_right_may
ultrabox_may_jump_ways_end:
; ABEFh. Carry when E is at or above 60h.
ultrabox_top_may:
	ld a,e
	cp 060h
	ccf
	ret
; ABF4h. Carry when E is below 80h.
ultrabox_bottom_may:
	ld a,e
	cp 080h
	ret
; ABF8h. Carry when D is at or above 50h.
ultrabox_left_may:
	ld a,d
	cp 050h
	ccf
	ret
; ABFDh. Carry when D is below 70h.
ultrabox_right_may:
	ld a,d
	cp 070h
	ret
; AC01h. Those that walk or shoot jump back to their sides.
ultrabox_all_back:
	ld ix,bosses
	ld b,004h
ultrabox_all_back_loop:
	ld a,(ix+actor.kind)
	and a
	jr z,ultrabox_all_back_next
	ld a,(ix+actor.state)
	sub 003h
	cp 002h
	call c,ultrabox_jump_back_04
ultrabox_all_back_next:
	ld de,00020h
	add ix,de
	djnz ultrabox_all_back_loop
	ret
; AC1Fh. Running Man. Only in his rooms, gfx_id 29h.
running_man_run:
	ld a,(gfx_id)
	cp 029h
	jp nz,alert_theme_clear
	ld hl,bgm_boss_talk
	call boss_intro_once
	ld a,(ix+actor.state)
	ld hl,running_man_states
	call dispatch_hl
	call actor_move_now
	ld a,(screen_id)
	cp 002h
	ret c
	ld a,(ix+actor.state)
	cp 00fh
	ret nc
	jp alert_theme_arm
running_man_states:
	defw running_man_meet, running_man_to_col_7, running_man_to_row_2, running_man_talk, running_man_on, running_man_to_col_8, running_man_to_row_3
	defw running_man_to_col_7, running_man_to_row_2, running_man_talk_2, running_man_gas_start, running_man_fight, running_man_roam
	defw running_man_run_out, running_man_run_in, running_man_fall, running_man_last_talk, running_man_last_talk_run, running_man_over
; AC6Eh. State 0. Snake has come to screen 2 or further. He starts to run.
running_man_meet:
	ld a,(screen_id)
	cp 002h
	ret c
	ld a,001h
	ld (busy),a
	inc a
	call running_man_go
	ld hl,story_flags+(story_running_man_met>>3)
	set 7-(story_running_man_met&7),(hl)
	call alert_theme_set
	jp running_man_next
; AC88h. His walk, and his footsteps: song 51h on Snake's screen, 52h on another.
running_man_steps:
	call boss_anim_step
	ret nz
	call actor_cell
	jp z,sfx_run
	jp sfx_run_far
; AC95h. States 1 and 7. Runs on to the screens at cell1 7.
running_man_to_col_7:
	call running_man_steps
	ld l,007h
	ld e,064h
	ld b,001h
; AC9Eh. Next state once he is at X E on the column of screens L. He then turns to way
; B.
running_man_at_x:
	ld h,(ix+actor.cell1)
	ld d,(ix+actor.pos_x)
	call running_man_at
	ret nc
	jp running_man_next
; ACABh. Carry when screen H is L and D is from E to E+7. He then turns to way B.
running_man_at:
	exx
	call running_man_cross
	exx
	ld a,h
	cp l
	jr nz,running_man_at_no
	ld a,d
	sub e
	cp 008h
	ret nc
	ld a,b
	call running_man_go
	scf
	ret
running_man_at_no:
	or a
	ret
; ACC1h. States 2 and 8. Runs to the screens at cell0 2 and stops.
running_man_to_row_2:
	call running_man_steps
	ld h,(ix+actor.cell0)
	ld l,002h
	ld d,(ix+actor.pos_y)
	ld e,038h
	ld b,001h
	call running_man_at
	ret nc
	ld (ix+actor.move),000h
	ld (ix+actor.timer),010h
	jp running_man_next
; ACDFh. State 3. What he says there. Then he runs on.
running_man_talk:
	ld a,(ix+actor.timer)
	and a
	jr z,running_man_talk_run
	dec (ix+actor.timer)
	ret nz
	ld de,00350h
	jp text_box_open
running_man_talk_run:
	call text_step_04
	ret nz
	call text_box_close
	ld (ix+actor.move),003h
	jp running_man_next
; ACFDh. State 4. Runs to Y 70h, then right.
running_man_on:
	call running_man_steps
	ld a,(ix+actor.pos_y)
	cp 070h
	ret c
	ld a,003h
	call running_man_go
	jr running_man_next
; AD0Dh. State 5. Runs to the screens at cell1 8, then up.
running_man_to_col_8:
	call running_man_steps
	ld l,008h
	ld e,064h
	ld b,000h
	jp running_man_at_x
; AD19h. State 6. Runs to the screens at cell0 3, then left.
running_man_to_row_3:
	call running_man_steps
	ld l,003h
	ld e,064h
	ld b,002h
	ld h,(ix+actor.cell0)
	ld d,(ix+actor.pos_y)
	call running_man_at
	ret nc
	jp running_man_next
; AD2Fh. State 9. Tells Snake of the gas, which hisses.
running_man_talk_2:
	ld a,(ix+actor.timer)
	and a
	jr z,running_man_talk_2_run
	dec (ix+actor.timer)
	ret nz
	ld de,00450h
	jp text_box_open
running_man_talk_2_run:
	call text_step_04
	ret nz
	call text_box_close
	call sfx_gas
	ld de,00550h
; AD4Ch. text_box_open runs and the state increments.
running_man_say:
	call text_box_open
	jp running_man_next
; AD52h. State 0Ah. The gas is on in his rooms, with its meter, and the song of the
; fight starts.
running_man_gas_start:
	call text_step_04
	ret nz
	call text_box_close
	call boss_fight_theme
	xor a
	ld (gas_alert_only),a
	inc a
	ld (gas_room_on),a
	ld (running_man_gas),a
	ld (gauge_on),a
	ld a,010h
	ld (gas_wait),a
	call draw_gas_meter_04
	jr running_man_next
; AD74h. State 0Bh. He can be hit from now on.
running_man_fight:
	ld (ix+boss.can_hit),001h
	ld a,003h
	call running_man_go
	call actor_map_room
; AD80h. The state increments.
running_man_next:
	inc (ix+actor.state)
	ret
; AD84h. State 0Ch. Walks about on a screen of his own. When Snake is on a screen in
; line with his, he runs for the way out.
running_man_roam:
	call running_man_in_line
	ld a,b
	and a
	jr nz,running_man_flee
	ld hl,use_map_copy
	ld (hl),001h
	push hl
	call running_man_roam_step
	pop hl
	ld (hl),000h
	ret
; Way out B. State 0Dh runs there.
running_man_flee:
	ld a,b
	ld hl,running_man_in_line_below
	call lookup_word
	ld (ix+running_man.goal_y),l
	ld (ix+running_man.goal_x),h
	ld (ix+actor.state),00dh
	jp running_man_toward_goal
; ADACh. running_man_steps runs, then the jump is to B125h.
running_man_roam_step:
	call running_man_steps
	jp boss_roam
; ADB2h. B is 0 when he and Snake share neither row nor column of screens. Otherwise it
; is the way out that leaves it: 1 up, 2 down, 3 left, 4 right.
running_man_in_line:
	ld b,000h
	ld a,(cell1)
	cp (ix+actor.cell1)
	jr nz,running_man_in_line_row
	cp 008h
	ld b,003h
	ret z
	inc b
	ret
running_man_in_line_row:
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
	cp 002h
	ld b,001h
	ret z
running_man_in_line_below:
	inc b
	ret
running_man_ways_out:
	defw 06e00h, 06ec0h, 0006eh, 0c06eh
; ADD9h. State 0Dh. Runs until he has left the screen. In the middle of a wall, or at
; one, he turns to the way out again.
running_man_run_out:
	call running_man_cross
	jp nc,running_man_next
	call running_man_steps
	ld a,(ix+running_man.way)
	call running_man_wall_ahead
	jr c,running_man_blocked
	ld a,(ix+running_man.way)
	cp 002h
	jr c,running_man_row_mid
	ld a,(ix+actor.cell0)
	cp 007h
	ld b,03ch
	jr z,running_man_col_mid
	ld b,06ch
running_man_col_mid:
	ld a,(ix+actor.pos_x)
	sub b
	cp 008h
	ret nc
	jp running_man_toward_goal
running_man_row_mid:
	ld a,(ix+actor.pos_y)
	sub 06eh
	cp 008h
	ret nc
	jp running_man_toward_goal
running_man_blocked:
	ld a,(ix+running_man.way)
	cp 002h
	jr c,running_man_blocked_x
	ld a,(ix+actor.pos_y)
	sub (ix+running_man.goal_y)
	ld a,000h
	jp nc,running_man_go
	inc a
	jp running_man_go
running_man_blocked_x:
	ld a,(ix+actor.pos_x)
	sub (ix+running_man.goal_x)
	ld a,002h
	jp nc,running_man_go
	inc a
	jp running_man_go
; AE36h. Carry when there is a wall ahead of him.
running_man_wall_ahead:
	ld de,running_man_ahead
	ld hl,use_map_copy
	ld (hl),001h
	push hl
	ex de,hl
	call lookup_word
	ld a,(ix+actor.pos_y)
	add a,l
	ld l,a
	ld a,(ix+actor.pos_x)
	add a,h
	ld h,a
	call map_blocked
	pop hl
	ld (hl),000h
	ret
running_man_ahead:
	defw 00f0h, 0008h, 0f500h, 0c00h
; AE5Ch. Goes to the next screen at an edge. Carry when he is still on his own.
running_man_cross:
	ld de,020c1h
	ld hl,008b9h
	call boss_cross
	ret c
	call actor_map_room
	or a
	ret
; AE6Bh. The same with the edges in DE (top, bottom) and HL (left, right). cell0 grows
; upward.
boss_cross:
	ld a,(ix+actor.pos_y)
	cp d
	jr c,boss_cross_up
	cp e
	jr nc,boss_cross_down
	ld a,(ix+actor.pos_x)
	cp h
	jr c,boss_cross_left
	cp l
	ret c
	inc (ix+actor.cell1)
	ld (ix+actor.pos_x),h
	jr boss_crossed
boss_cross_up:
	inc (ix+actor.cell0)
	dec e
	ld (ix+actor.pos_y),e
	jr boss_crossed
boss_cross_down:
	dec (ix+actor.cell0)
	ld (ix+actor.pos_y),d
	jr boss_crossed
boss_cross_left:
	dec (ix+actor.cell1)
	dec l
	ld (ix+actor.pos_x),l
boss_crossed:
	or a
	ret
; AE9Eh. Turns to the goal, first along the longer way.
running_man_toward_goal:
	ld de,00000h
	ld a,(ix+actor.pos_y)
	sub (ix+running_man.goal_y)
	jr nc,running_man_goal_x
	inc d
	neg
running_man_goal_x:
	ld b,a
	ld a,(ix+actor.pos_x)
	sub (ix+running_man.goal_x)
	jr nc,running_man_goal_way
	inc e
	neg
running_man_goal_way:
	cp b
	jr nc,running_man_goal_side
	ld a,d
	and a
	ld a,000h
	jr z,running_man_go
	inc a
	jr running_man_go
running_man_goal_side:
	ld a,e
	and a
	ld a,002h
	jr z,running_man_go
	inc a
; AECBh. Runs way A.
running_man_go:
	ld (ix+running_man.way),a
	ld b,a
	add a,a
	ld (ix+actor.frame),a
	ld a,b
	ld hl,running_man_speeds
	call lookup_word
	xor a
	ld (ix+actor.dpos0),l
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos1),h
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.move),003h
	ret
running_man_speeds:
	defw 00fah, 0006h, 0fa00h, 0600h
; AEF4h. State 0Eh. On the next screen he runs on to the middle, then roams again. If
; Snake is in line again he flees at once.
running_man_run_in:
	call running_man_steps
	call running_man_in_line
	ld a,b
	and a
	jp nz,running_man_flee
	ld d,(ix+actor.pos_y)
	ld e,(ix+actor.pos_x)
	ld a,(ix+running_man.way)
	ld hl,running_man_past_mid
	call dispatch_hl
	ret nc
	xor a
	ld (busy),a
	ld (ix+actor.state),00ch
	ret
running_man_past_mid:
	defw mid_d_below, mid_d_above, mid_e_below, mid_e_above
; AF20h. Carry when D is below 70h.
mid_d_below:
	ld a,d
	cp 070h
	ret
; AF24h. Carry when D is at or above 70h.
mid_d_above:
	ld a,d
	cp 070h
	ccf
	ret
; AF29h. Carry when E is below 70h.
mid_e_below:
	ld a,e
	cp 070h
	ret
; AF2Dh. Carry when E is at or above 70h.
mid_e_above:
	ld a,e
	cp 070h
	ccf
	ret
; AF32h. State 0Fh, beaten. The gas is turned off, the door of his room is gone, and he
; lies on the ground.
running_man_fall:
	ld (ix+actor.frame),008h
	xor a
	ld (ix+actor.move),a
	ld (gas_room_on),a
	inc a
	ld (gas_gauge_due),a
	ld (running_man_door_gone),a
	inc a
	ld (running_man_gas),a
	call clear_pages_04
	call bgm_boss_down
	ld (ix+actor.pos_y),080h
	ld (ix+actor.pos_x),060h
	jp running_man_next
; AF59h. State 10h. When Snake comes close, his last words.
running_man_last_talk:
	call actor_cell
	ret nz
	ld a,(pos_x)
	sub (ix+actor.pos_x)
	jr nc,running_man_last_talk_near
	neg
running_man_last_talk_near:
	cp 020h
	ret nc
	ld a,(pos_y)
	add a,028h
	sub (ix+actor.pos_y)
	cp 050h
	ret nc
	ld a,001h
	ld (busy),a
	ld hl,bgm_confession
	call area_song_change
	ld de,00610h
	jp running_man_say
; AF86h. State 11h. The rest of that text.
running_man_last_talk_run:
	call text_step_04
	ret nz
	call text_box_close
	jp running_man_next
; AF90h. The scene is over. The door of screen 2, kind 2, is put back, which
; running_man_door_gone had kept away. The state becomes 20h.
running_man_over:
	ld (ix+actor.state),020h
	xor a
	ld (running_man_door_gone),a
	ld a,(screen_id)
	cp 002h
	ret nz
	ld a,002h
	ld (doors),a
	ret
; AFA4h. Night Sight, on the four screens of prison B1 with cell0 1 and 2. He is not
; drawn and does not show on the radar, only his shots and his steps give him away.
; After a hit he is seen while he stands still, for 6 frames.
night_sight_run:
	ld a,(car_phase)
	and a
	jp nz,alert_theme_clear
	ld hl,night_sight_on
	ld a,(hl)
	and a
	jp z,night_sight_guard
	cp 002h
	jr nz,night_sight_door
	dec (hl)
	call night_sight_find
	jr night_sight_go
night_sight_door:
	ld a,(edge_id)
	and a
	jr z,night_sight_go
	ld (hl),002h
night_sight_go:
	ld a,(ix+night_sight.flinch)
	and a
	jr nz,night_sight_draw
night_sight_guard:
	ld a,(ix+night_sight.guard_wait)
	and a
	jr z,night_sight_state
	dec (ix+night_sight.guard_wait)
	jr nz,night_sight_state
	ld (ix+boss.can_hit),001h
night_sight_state:
	ld a,(ix+actor.state)
	ld hl,night_sight_states
	call dispatch_hl
	call actor_move_now
night_sight_draw:
	ld a,(ix+actor.state)
	sub 003h
	cp 004h
	call c,alert_theme_arm
	ld a,(ix+actor.state)
	cp 009h
	jp nc,boss_sprites_hide
	ld a,(ix+night_sight.flinch)
	and a
	jp z,boss_sprites_hide
	call night_sight_flinching
	dec (ix+night_sight.flinch)
	call z,night_sight_flinch_end
	jp boss_sprites
; B00Bh. He goes on as before the hit. Nothing hits him for 8 more frames.
night_sight_flinch_end:
	ld (ix+night_sight.guard_wait),008h
	ld (ix+boss.can_hit),000h
	ld a,(ix+night_sight.kept_move)
	ld (ix+actor.move),a
	ld a,(ix+night_sight.kept_frame)
	ld (ix+actor.frame),a
	ret
; B020h. The picture of a hit, frames 4 to 2.
night_sight_flinching:
	ld b,(ix+night_sight.kept_frame)
	ld a,(ix+night_sight.flinch)
	sub 002h
	cp 003h
	jr nc,night_sight_flinching_put
	inc b
night_sight_flinching_put:
	ld a,b
	ld (ix+actor.frame),a
	ret
night_sight_states:
	defw night_sight_meet, night_sight_mark, night_sight_fight, night_sight_look, night_sight_roam, night_sight_follow, night_sight_shoot
; B040h. State 0. The radio mark appears.
night_sight_meet:
	ld (ix+actor.timer),030h
	ld a,001h
	ld (busy),a
	ld hl,story_flags+(story_night_sight_met>>3)
	set 7-(story_night_sight_met&7),(hl)
	ld hl,00000h
	ld (song_due),hl
	xor a
	call corner_mark_start_04
	jp night_sight_next
; B05Bh. State 1. The mark blinks, then the call starts.
night_sight_mark:
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 020h
	ret nc
	call corner_mark_tick_04
	ld a,(ix+actor.timer)
	and a
	ret nz
	call corner_mark_stop_04
	call bgm_bad_call
	ld a,001h
	ld (night_sight_on),a
	ld (script_call),a
	call boss_call_start
	jp night_sight_next
; B080h. State 2. After the call, the song of the fight.
night_sight_fight:
	xor a
	ld (script_call),a
	ld (busy),a
	call boss_fight_theme
	jp night_sight_next
; B08Dh. State 3. Looks where Snake is. On his screen he walks about, state 4. Otherwise
; he goes after him, state 5.
night_sight_look:
	call night_sight_steps_new
	ld a,(ix+night_sight.guard_wait)
	and a
	jr nz,night_sight_look_go
	ld (ix+boss.can_hit),001h
night_sight_look_go:
	ld (ix+actor.wait),010h
	call night_sight_find
	ld a,(ix+night_sight.side)
	and a
	jr nz,night_sight_leave
	call rand_byte
	and 007h
	ld (ix+actor.frame),a
	call boss_walk_frame
	call night_sight_wait_new
; B0B5h. The state increments.
night_sight_next:
	inc (ix+actor.state)
	ret
; B0B9h. Toward the side Snake is on.
night_sight_leave:
	call actor_map_zone
night_sight_leave_go:
	ld a,(ix+night_sight.side)
	dec a
	add a,a
	ld (ix+actor.frame),a
	ld (ix+actor.state),005h
	jp boss_walk_frame
; B0CBh. How long until the next pause of his footsteps.
night_sight_steps_new:
	call rand_byte
	and 03fh
	add a,030h
	ld (ix+night_sight.step_wait),a
	ret
; B0D6h. His footsteps, every fourth frame. Each of the four screens has its own song
; for them.
night_sight_steps:
	dec (ix+night_sight.step_wait)
	jr z,night_sight_steps_new
	ld a,(ix+night_sight.step_wait)
	cp 018h
	ret c
	ld a,(tick)
	and 003h
	ret nz
	ld a,(ix+actor.cell0)
	dec a
	add a,a
	ld b,a
	ld a,(ix+actor.cell1)
	sub 007h
	add a,b
	ld hl,night_sight_step_songs
	call lookup_word
	jp (hl)
night_sight_step_songs:
	defw sfx_step_hall_1, sfx_step_hall_2, sfx_step_hall_3, sfx_step_hall_4
; B102h. State 4. Walks about on Snake's screen. At the end of the wait he stands and
; shoots.
night_sight_roam:
	call night_sight_steps
	ld a,(ix+night_sight.side)
	and a
	jr nz,night_sight_leave_go
	call boss_roam
	dec (ix+actor.wait)
	ret nz
	call actor_cell
	jp nz,night_sight_shoot_end
	ld (ix+actor.move),000h
	ld (ix+actor.wait),018h
	ld (ix+actor.state),006h
	ret
; B125h. Walks about at random, within the screen.
boss_roam:
	call boss_roam_step
	ld a,(ix+actor.kind)
	cp boss_night_sight
	jr nz,boss_roam_edge
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+actor.frame),a
boss_roam_edge:
	ld a,(ix+actor.pos_y)
	sub 018h
	cp 0a0h
	jr nc,boss_roam_edge_back
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jr nc,boss_roam_edge_back
	call walls_around
	ld a,c
	and a
	jp nz,boss_turn_any
	ld a,(ix+actor.timer)
	and a
	ret nz
	jp boss_turn
boss_roam_edge_back:
	call dpos_negate
	ld (ix+actor.timer),010h
	ret
; B161h. side is where Snake's screen is from his. Up or down comes before left or
; right.
night_sight_find:
	ld h,000h
	ld c,(ix+actor.cell0)
	ld b,(ix+actor.cell1)
	ld de,(cell0)
	ld a,e
	cp c
	jr z,night_sight_find_x
	call nc,side_up
	call c,side_down
night_sight_find_x:
	ld a,d
	cp b
	jr z,night_sight_find_bits
	call c,side_left
	call nc,side_right
night_sight_find_bits:
	ld a,h
	and a
	ld bc,00300h
	jr z,night_sight_find_put
	inc c
night_sight_find_loop:
	rra
	jr c,night_sight_find_put
	inc c
	djnz night_sight_find_loop
night_sight_find_put:
	ld (ix+night_sight.side),c
	ret
; B193h. Bit 3 of H is set.
side_right:
	set 3,h
	ret
; B196h. Bit 0 of H is set.
side_up:
	set 0,h
	ret
; B199h. Bit 1 of H is set.
side_down:
	set 1,h
	ret
; B19Ch. Bit 2 of H is set.
side_left:
	set 2,h
	ret
; B19Fh. State 5. Walks to Snake's screen. In the middle of the way through he turns to
; the side he can go on.
night_sight_follow:
	call night_sight_steps
	ld a,(ix+night_sight.side)
	and a
	jp z,night_sight_shoot_end
	ld a,(ix+actor.pos_y)
	sub 018h
	cp 0a7h
	jp nc,night_sight_cross_y
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jp nc,night_sight_cross_x
	ld a,(ix+actor.dpos0)
	and a
	ld a,(ix+night_sight.side)
	jr z,night_sight_mid_x_go
	cp 003h
	jr c,night_sight_walls
	ld a,(ix+actor.cell0)
	dec a
	ld c,048h
	jr z,night_sight_mid_y
	ld c,068h
night_sight_mid_y:
	ld a,(ix+actor.pos_y)
	sub c
	cp 010h
	jr nc,night_sight_walls
	ld a,(ix+actor.cell1)
	cp 007h
	ld a,006h
	jr z,night_sight_turn_side
	ld a,004h
night_sight_turn_side:
	ld (ix+actor.frame),a
	jp boss_walk_frame
night_sight_mid_x_go:
	cp 003h
	jr nc,night_sight_walls
	ld a,(ix+actor.cell1)
	cp 007h
	ld bc,08c08h
	jr z,night_sight_mid_x
	ld b,02ch
night_sight_mid_x:
	ld a,(ix+actor.pos_x)
	sub b
	cp c
	jr nc,night_sight_walls
	ld a,(ix+actor.cell0)
	dec a
	ld a,002h
	jr nz,night_sight_turn_up
	xor a
night_sight_turn_up:
	ld (ix+actor.frame),a
	jp boss_walk_frame
night_sight_walls:
	ld hl,use_map_copy
	ld (hl),001h
	push hl
	call walls_around
	pop hl
	ld (hl),000h
	ld a,c
	and a
	ret z
	ld a,(ix+actor.dpos0)
	and a
	ld a,003h
	ld d,(ix+actor.pos_x)
	ld e,003h
	jr nz,night_sight_walls_test
	ld a,00ch
	ld d,(ix+actor.pos_y)
	ld e,001h
night_sight_walls_test:
	and c
	ret z
	ld a,d
	cp 060h
	jr nc,night_sight_walls_turn
	inc e
night_sight_walls_turn:
	ld a,e
	dec a
	add a,a
	ld (ix+actor.frame),a
	jp boss_walk_frame
night_sight_cross_y:
	ld a,(ix+actor.dpos0)
	rla
	jr c,night_sight_cross_up
	dec (ix+actor.cell0)
	ld a,021h
	jr night_sight_cross_y_put
night_sight_cross_up:
	inc (ix+actor.cell0)
	ld a,0bfh
night_sight_cross_y_put:
	ld (ix+actor.pos_y),a
	jr night_sight_crossed
night_sight_cross_x:
	ld a,(ix+actor.dpos1)
	rla
	jr c,night_sight_cross_left
	inc (ix+actor.cell1)
	ld a,00ah
	jr night_sight_cross_x_put
night_sight_cross_left:
	dec (ix+actor.cell1)
	ld a,0b6h
night_sight_cross_x_put:
	ld (ix+actor.pos_x),a
night_sight_crossed:
	ld (ix+actor.timer),020h
	call actor_map_zone
	jp night_sight_find
; B27Dh. State 6. Shoots every fourth frame, for 18h frames.
night_sight_shoot:
	ld a,(ix+night_sight.flinch)
	and a
	ret nz
	call actor_cell
	jr nz,night_sight_shoot_end
	ld a,(ix+actor.wait)
	dec (ix+actor.wait)
	jr z,night_sight_shoot_end
	and 003h
	ret nz
	jp night_sight_fire
; B295h. Goes on walking.
night_sight_shoot_end:
	ld (ix+actor.state),003h
	ld (ix+actor.move),003h
; B29Dh. How long until he shoots.
night_sight_wait_new:
	call rand_byte
	and 01fh
	add a,010h
	ld (ix+actor.wait),a
	ret
; B2A8h. He aims at where Snake is now.
predator_take_aim:
	call snake_pos
	ld (ix+predator.aim_y),l
	ld (ix+predator.aim_x),h
	ret
; B2B2h. Predator. Only on his four screens.
predator_run:
	call predator_area
	jp nc,alert_theme_clear
	ld hl,bgm_boss_talk
	call boss_intro_once
	ld a,(ix+actor.state)
	ld hl,predator_states
	call dispatch_hl
	call actor_move_now
	jp alert_theme_arm
; B2CDh. Not drawn while he is unseen.
predator_draw:
	call boss_sprites_hide
	ld a,(ix+predator.unseen)
	and a
	jp z,boss_sprites_draw
	ret
; B2D8h. Carry when Snake is on his four screens, cell0 and cell1 4 and 5.
predator_area:
	ld a,(cell0)
	sub 004h
	cp 002h
	ret nc
	ld a,(cell1)
	sub 004h
	cp 002h
	ret
predator_states:
	defw predator_meet, predator_come_in, predator_talk, predator_fight, predator_roam, predator_shoot, predator_shoot_on, predator_pose_end
; B2F8h. State 0. He comes, unseen, from another screen.
predator_meet:
	ld a,001h
	ld (busy),a
	ld (ix+actor.frame),008h
	ld hl,story_flags+(story_predator_met>>3)
	set 7-(story_predator_met&7),(hl)
	ld (ix+actor.move),a
	ld (ix+actor.dpos0),002h
	call alert_theme_set
; B310h. The state increments.
predator_next:
	inc (ix+actor.state)
	ret
; B314h. State 1. On Snake's screen he is seen from Y 18h on, stops at Y 30h and speaks.
predator_come_in:
	call predator_steps
	call predator_cross
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
	ld a,(ix+actor.pos_y)
	cp 018h
	call nc,predator_seen
	cp 030h
	ret c
	ld (ix+actor.move),000h
	ld (ix+actor.frame),001h
	ld de,00c50h
	call text_box_open
	jr predator_next
; B33Ch. He can be seen.
predator_seen:
	ld (ix+predator.unseen),000h
	ret
; B341h. Goes to the next screen at an edge.
predator_cross:
	ld de,010c1h
	ld hl,00cb5h
boss_cross_draw:
	call boss_cross
	ret c
	jp actor_map_zone
; B34Eh. State 2. The rest of that text.
predator_talk:
	call text_step_04
	ld a,(text_open)
	and a
	ret nz
	xor a
	ld (busy),a
	call text_box_close
	jr predator_next
; B35Fh. State 3. The fight starts.
predator_fight:
	ld a,001h
	ld (ix+boss.can_hit),a
	call boss_walk_dir
	ld (ix+actor.move),001h
	call predator_next
	call actor_map_zone
	call boss_fight_theme
; B374h. How long he walks one way. Big Boss turns sooner.
boss_walk_time:
	ld a,(ix+actor.kind)
	cp 00ah
	ld b,010h
	jr nz,boss_walk_time_put
	ld b,004h
boss_walk_time_put:
	call rand_byte
	and 00fh
	add a,b
	ld (ix+actor.timer),a
	ret
; B389h. State 4. Walks toward Snake. From time to time he turns invisible or comes
; back. When Snake is close and stands, he stops and shoots.
predator_roam:
	call predator_near
	jp c,predator_stop
	call predator_steps
	call boss_probe_map
	ld a,(ix+actor.frame)
	cp 002h
	ld a,003h
	jr c,predator_roam_wall
	ld a,00ch
predator_roam_wall:
	and c
	jr nz,predator_turn
	dec (ix+actor.timer)
	jr z,predator_turn
	call predator_bob
	call predator_cross
	dec (ix+actor.wait)
	jr z,predator_wait_new
	ld a,(ix+actor.wait)
	cp 010h
	ret nz
	ld a,(ix+predator.unseen)
	and a
	ret z
; Starts the pose he vanishes with.
predator_vanish:
	call predator_cloak_sound
	ld a,001h
; State 7. He stands for 4 frames, and nothing hits him.
predator_pose:
	ld (ix+predator.vanish),a
	ld a,(ix+actor.frame)
	ld (ix+predator.kept_frame),a
	ld (ix+actor.frame),008h
	ld (ix+actor.move),000h
	ld (ix+actor.timer),004h
	ld (ix+actor.state),007h
	ret
; Starts the pose he comes back with.
predator_appear:
	xor a
	ld (ix+predator.unseen),a
	jr predator_pose
; B3E3h. On Snake's screen, song 1Eh every fourth frame while he is seen.
predator_steps:
	call actor_cell
	ret nz
	ld a,(ix+predator.unseen)
	and a
	ret nz
	ld a,(tick)
	and 003h
	ret nz
	jp sfx_step_jungle
; A new wait until he changes.
predator_wait_new:
	call rand_byte
	and 01fh
	add a,010h
	ld (ix+actor.wait),a
predator_toggle:
	ld a,(ix+predator.unseen)
	and a
	jr z,predator_vanish
	jr predator_appear
; At a wall, or at the end of a walk. While Snake crouches he goes any way and vanishes.
; Otherwise he goes toward Snake.
predator_turn:
	call boss_walk_time
	ld a,(crouched)
	and a
	jr z,predator_hunt
	call rand_byte
	and 003h
	ld b,a
	call boss_open_way
	call predator_walk
	jr predator_vanish
predator_hunt:
	call boss_toward_snake
	call predator_walk
	jr predator_toggle
; B426h. Walks way C.
predator_walk:
	ld (ix+actor.frame),c
	ld a,c
	jp boss_walk_dir
; B42Dh. Moves his picture up and down a pixel as he walks.
predator_bob:
	ld a,(tick)
	and 004h
	ld a,0ffh
	jr z,predator_bob_put
	xor a
predator_bob_put:
	ld (ix+boss.draw_dy),a
	ret
; B43Bh. Stops to shoot, for 20h frames. If he was unseen he comes back first.
predator_stop:
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),020h
	call predator_next
	call predator_face
	ld a,(ix+predator.unseen)
	and a
	ret z
	jr predator_appear
; B450h. The picture that looks at Snake, one of eight.
predator_face:
	call boss_snake_angle
	add a,010h
	rlca
	rlca
	rlca
	and 007h
	ld hl,predator_face_frames
	call lookup_byte
	ld (ix+actor.frame),a
	ret
predator_face_frames:
	defb 003h, 007h, 001h, 006h, 002h, 004h, 000h, 005h
; B46Ch. Carry when Snake is on his screen, stands, and is within 60h of him. Not while
; rest counts down.
predator_near:
	ld a,(ix+predator.rest)
	and a
	jr z,predator_near_go
	dec (ix+predator.rest)
	jr predator_near_no
predator_near_go:
	call actor_cell
	jr nz,predator_near_no
	ld a,(crouched)
	and a
	ret nz
	call snake_pos
	ld a,l
	sub (ix+actor.pos_y)
	jr nc,predator_near_y
	neg
predator_near_y:
	cp 060h
	ret nc
	ld a,h
	sub (ix+actor.pos_x)
	jr nc,predator_near_x
	neg
predator_near_x:
	cp 060h
	ret
predator_near_no:
	or a
	ret
; B49Ch. walls_around on the map of the screen he is on, which need not be Snake's.
boss_probe_map:
	ld hl,use_map_copy
	ld (hl),001h
	push hl
	call walls_around
	pop hl
	ld (hl),000h
	ret
; B4A9h. C is a way toward Snake that has no wall.
boss_toward_snake:
	call boss_snake_way
; B4ACh. C is way B, or another when that one has a wall.
boss_open_way:
	push bc
	call boss_probe_map
	ld a,c
	pop bc
	ld c,b
	inc b
boss_open_way_loop:
	rra
	djnz boss_open_way_loop
	ret nc
	ld a,c
	add a,002h
	and 003h
	ld b,a
	ld a,r
	rra
	jr c,boss_open_way
	rr b
	ccf
	rl b
	jr boss_open_way
; B4CAh. B is the way to Snake: 0 up, 1 down, 2 left, 3 right. It goes by screens first,
; then by the angle.
boss_snake_way:
	ld a,(cell0)
	cp (ix+actor.cell0)
	jr z,boss_snake_way_col
	ld b,001h
	ret c
	dec b
	ret
boss_snake_way_col:
	call actor_cell1
	jr z,boss_snake_quarter
	ld b,002h
	ret c
	inc b
	ret
; B4E1h. B is the way to Snake on the same screen, by the angle.
boss_snake_quarter:
	call boss_snake_angle
	ld b,003h
	cp 020h
	ret c
	cp 0e0h
	ret nc
	ld b,001h
	cp 060h
	ret c
	inc b
	cp 0a0h
	ret c
	ld b,000h
	ret
; B4F8h. D is pos_x and E is pos_y. The player position is loaded and the jump is to 79D1h.
boss_snake_angle:
	ld d,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	call snake_pos
	jp aim_angle_04
; B504h. State 5. Shoots at Snake every fourth frame, and turns after him. A hit makes
; him go away for 10h steps.
predator_shoot:
	call actor_cell
	jr nz,predator_hunt_again
	dec (ix+actor.timer)
	jr z,predator_rest
	call predator_near
	jr nc,predator_shoot_end
	ld a,(ix+boss.flash)
	and a
	jr nz,predator_rest
	call predator_face
	call predator_take_aim
predator_shot:
	ld a,(tick)
	and 003h
	ret nz
	jp predator_fire
predator_shoot_end:
	ld (ix+actor.timer),020h
	jp predator_next
predator_rest:
	ld (ix+predator.rest),010h
	jr predator_hunt_again
; B535h. State 6. Snake got away or crouched. He shoots on at the last place for 20h
; frames.
predator_shoot_on:
	call actor_cell
	jr nz,predator_hunt_again
	dec (ix+actor.timer)
	jr nz,predator_shot
predator_hunt_again:
	ld (ix+actor.state),004h
	jp predator_hunt
; B546h. The end of the pose. He walks on, unseen or seen.
predator_pose_end:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.move),003h
	ld a,(ix+predator.kept_frame)
	ld (ix+actor.frame),a
	ld (ix+actor.state),004h
	ld a,(ix+predator.vanish)
	and a
	jr z,predator_cloak_sound
	ld (ix+predator.unseen),001h
	ret
; B563h. Song 68h, on Snake's screen.
predator_cloak_sound:
	call actor_cell
	ret nz
	jp sfx_predator_cloak
; B56Ah. Not drawn until he has come in.
big_boss_draw:
	ld a,(ix+actor.state)
	cp 005h
	ret c
	jp boss_sprites
; B573h. Big Boss, once Grey Fox is dead.
big_boss_run:
	ld a,(big_boss_on)
	and a
	ret z
	ld hl,bgm_boss_talk
	call boss_intro_once
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(ix+actor.state)
	ld hl,big_boss_states
	call dispatch_hl
	jp actor_move_now
big_boss_states:
	defw big_boss_wait_cartridge, big_boss_voice, big_boss_voice_2, big_boss_voice_run, big_boss_meet, big_boss_come_in, big_boss_talk, big_boss_fight
	defw big_boss_roam, big_boss_shoot, big_boss_look_about, big_boss_look_shoot, big_boss_lit, big_boss_lit_2, big_boss_catch_fire, big_boss_burn
	defw big_boss_burn_kneel, big_boss_burn_down, big_boss_over
; B5B5h. Big Boss does not come before Snake has picked up the cartridge Grey Fox left.
; Then bgm_grey_fox runs, the timer becomes 8, busy becomes 1, and the state increments.
big_boss_wait_cartridge:
	ld a,(rec_cartridge)
	and a
	ret z
	call bgm_grey_fox
	ld (ix+actor.timer),008h
	ld a,001h
	ld (busy),a
	jr big_boss_next
; B5C8h. State 1. A voice speaks. Then the door opens.
big_boss_voice:
	ld a,(ix+actor.timer)
	and a
	jr z,big_boss_voice_run
	dec (ix+actor.timer)
	ret nz
	jr big_boss_voice_text
; B5D4h. States 1 and 3. The rest of that text. Then the first door opens.
big_boss_voice_run:
	call boss_talk_done
	ret nz
	ld (busy),a
	inc a
	ld (doors+door.open_now),a
; B5DFh. The state increments.
big_boss_next:
	inc (ix+actor.state)
	ret
; B5E3h. State 2. On screen 1 it speaks again.
big_boss_voice_2:
	ld a,(screen_id)
	dec a
	ret nz
	ld a,001h
	ld (busy),a
	call big_boss_next
big_boss_voice_text:
	ld de,01110h
	jp text_box_open
; B5F6h. Runs the text box. Z at the end.
boss_talk_done:
	call text_step_04
	ret nz
	call text_box_close
	xor a
	ret
; B5FFh. The same for a box over the whole width.
boss_talk_done_wide:
	call text_step_04
	ret nz
	call text_box_close_wide
	xor a
	ret
; B608h. State 4. On screen 6 he comes in from the right.
big_boss_meet:
	ld a,(screen_id)
	cp 006h
	ret nz
	ld (ix+actor.frame),004h
	ld a,001h
	ld (busy),a
	ld (ix+boss.can_hit),a
	ld hl,story_flags+(story_big_boss_met>>3)
	set 7-(story_big_boss_met&7),(hl)
	ld (ix+actor.timer),020h
	ld (ix+actor.move),002h
	ld (ix+actor.dpos1),0ffh
	ld (ix+actor.dpos_x_frac),000h
	call bgm_boss_intro
	jr big_boss_next
; B634h. State 5. He walks for 20h frames and stops.
big_boss_come_in:
	call boss_anim_step
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.move),000h
	ld (ix+actor.frame),002h
	ld (ix+actor.timer),020h
	jr big_boss_next
; B649h. State 6. He speaks. Then the screen is cleared for two faces, portraits 0 and
; 0Ah.
big_boss_talk:
	ld a,(ix+actor.timer)
	and a
	jr z,big_boss_faces
	dec (ix+actor.timer)
	ret nz
	ld de,0126ch
	jp blit_kind2
big_boss_faces:
	call boss_talk_done_wide
	ret nz
	call list_04
	ld a,00ah
	call list_04
	ld hl,00000h
	ld de,00000h
	ld bc,0c0c0h
	call hmmm_to_other
	ld a,(vram_page)
	call play_area_clear_a
	call vdp_wait
	call colors_914_04
	ld de,02020h
	xor a
	ld b,a
	call portrait_arm_04
	ld de,08020h
	ld a,00ah
	ld b,001h
	call portrait_arm_04
	call sprites_off
	ld de,00770h
	call blit_kind2
	jp big_boss_next
; B69Bh. State 7. When they have talked, the room comes back and the fight starts.
big_boss_fight:
	call portraits_tick_04
	call boss_talk_done_wide
	ret nz
	call screen_off
	xor a
	ld (busy),a
	ld (ix+big_boss.turns),a
	call portrait_clear_04
	ld a,001h
	call portrait_clear_04
	call colors_id_04
	ld hl,00000h
	ld de,00000h
	ld bc,0c0c0h
	call hmmm_from_other
	call vdp_wait
	call screen_on
	call actor_map_zone
	call boss_walk_time
	call boss_walk_frame
	call boss_fight_theme
	jp big_boss_next
; B6D8h. State 8. Walks toward Snake. When he sees him he stops and shoots. Every fourth
; turn he stops to look about.
big_boss_roam:
	call big_boss_sight
	jp nc,big_boss_stop
	call boss_anim_step
	call boss_probe_map
	ld a,(ix+actor.frame)
	rrca
	and 003h
	inc a
	ld b,a
big_boss_roam_wall:
	rr c
	djnz big_boss_roam_wall
	jr c,big_boss_roam_turn
	dec (ix+actor.timer)
	jr z,big_boss_roam_turn
	ld de,020c1h
	ld hl,008b9h
	jp boss_cross_draw
big_boss_roam_turn:
	call big_boss_hunt
	call actor_cell
	ret nz
	inc (ix+big_boss.turns)
	ld a,(ix+big_boss.turns)
	and 003h
	ret nz
	xor a
	ld (ix+actor.move),a
	ld (ix+big_boss.look),a
	ld (ix+actor.timer),020h
	ld (ix+actor.state),00ah
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+big_boss.look_frame),a
	ret
; B728h. Turns toward Snake.
big_boss_hunt:
	call boss_toward_snake
	ld a,c
	add a,a
	ld (ix+actor.frame),a
; B730h. The timer is reloaded and boss_walk_frame runs.
big_boss_walk_new:
	call boss_walk_time
	jp boss_walk_frame
big_boss_stop:
	ld (ix+actor.move),000h
	jp big_boss_next
; B73Dh. Carry clear when he sees Snake: he is on his screen, and his frame looks that
; way.
big_boss_sight:
	call actor_cell
	jr nz,big_boss_sight_no
	ld a,(ix+actor.frame)
	ld hl,big_boss_sight_ways
	call add_hl_a
	ld b,(hl)
	jp guard_sight_ray
big_boss_sight_no:
	scf
	ret
big_boss_sight_ways:
	defb 006h, 006h, 002h, 002h, 004h, 004h, 000h, 000h
	defb 005h, 007h, 003h, 001h, 005h, 003h, 001h, 007h
; B761h. State 9. Shoots every fourth frame while he sees Snake. A hit makes him run off
; to a side.
big_boss_shoot:
	ld a,(ix+boss.flash)
	and a
	jr z,big_boss_shoot_go
big_boss_dodge:
	ld a,(ix+actor.frame)
	and 007h
	ld b,004h
	cp b
	jr c,big_boss_dodge_way
	ld b,000h
big_boss_dodge_way:
	call rand_byte
	and 002h
	add a,b
	ld (ix+actor.frame),a
	call big_boss_walk_new
	jr big_boss_shoot_end
big_boss_shoot_go:
	call big_boss_sight
	jr c,big_boss_shoot_end
	ld a,(tick)
	and 003h
	ret nz
	jp big_boss_fire
big_boss_shoot_end:
	ld (ix+actor.move),003h
	dec (ix+actor.state)
	ret
; B797h. State 0Ah. Looks to one side and the other, for 20h frames. State 0Bh if he
; sees Snake.
big_boss_look_about:
	ld a,(ix+boss.flash)
	and a
	jr nz,big_boss_dodge
	call big_boss_sight
	jr nc,big_boss_stop
	dec (ix+actor.timer)
	jr z,big_boss_roam_again
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	ld a,(ix+big_boss.look)
	inc (ix+big_boss.look)
	rra
	ld b,000h
	jr nc,big_boss_look_put
	rra
	ld b,008h
	jr nc,big_boss_look_put
	inc b
big_boss_look_put:
	ld a,(ix+big_boss.look_frame)
	add a,b
	ld (ix+actor.frame),a
	ret
; B7C6h. State 0Bh. Shoots from there.
big_boss_look_shoot:
	ld a,(ix+boss.flash)
	and a
	jr nz,big_boss_dodge
	call big_boss_sight
	jr c,big_boss_roam_again
	ld a,(tick)
	and 003h
	ret nz
	jp big_boss_fire
big_boss_roam_again:
	ld (ix+actor.state),008h
	jp big_boss_hunt
; B7E1h. State 0Ch, beaten. Snake can no longer act.
big_boss_lit:
	xor a
	ld (ix+actor.move),a
	ld (ix+boss.can_hit),a
	ld (op_id),a
	ld (player_state),a
	ld (hold),a
	ld (flame_mode),a
	inc a
	ld (busy),a
	ld (step_frame),a
	ld (ix+actor.timer),00ch
	ld (ix+actor.frame),080h
	ld hl,sprite_attr+010h
	ld bc,00010h
	ld a,0e0h
	call fill_with
	jp big_boss_next
; B811h. State 0Dh. The patterns of an explosion are loaded, and song 14h plays.
big_boss_lit_2:
	call boss_burst_load
	call sfx_explosion
	call big_boss_next
	jp snake_shape_put
; B81Dh. State 0Eh. It goes off, and he burns.
big_boss_catch_fire:
	dec (ix+actor.timer)
	jr z,big_boss_catch_fire_end
	ld a,(ix+actor.timer)
	and 003h
	ret nz
	inc (ix+actor.frame)
	ret
big_boss_catch_fire_end:
	push ix
	call big_boss_fire_sprites_load
	pop ix
	call walls_around
	call big_boss_burn_way
	ld (ix+actor.move),003h
	ld (ix+actor.frame),014h
	ld (ix+actor.timer),0c0h
	call big_boss_next
	call sfx_catch_fire
	jp say_snake
; B84Eh. A way at random with no wall.
big_boss_burn_way:
	call rand_byte
	rrca
	rrca
	and 003h
	ld d,a
big_boss_burn_way_loop:
	ld b,a
	inc b
	ld a,c
big_boss_burn_way_test:
	rra
	djnz big_boss_burn_way_test
	jr nc,big_boss_burn_way_put
	ld a,d
	inc a
	and 003h
	ld d,a
	jr big_boss_burn_way_loop
big_boss_burn_way_put:
	ld a,d
	ld hl,big_boss_burn_ways
	call lookup_word
	xor a
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.dpos1),l
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos0),h
	ret
big_boss_burn_ways:
	defw 00ffh, 0001h, 0ff00h, 0100h
; B882h. State 0Fh. He runs about in flames for C0h frames, and turns every 20h.
big_boss_burn:
	call boss_anim_step
	ld a,(ix+actor.dpos0)
	and a
	jr z,big_boss_burn_x
	ld a,(ix+actor.pos_y)
	sub 018h
	cp 0a4h
	jp nc,dpos_y_negate
	jr big_boss_burn_walls
big_boss_burn_x:
	ld a,(ix+actor.pos_x)
	sub 00ch
	cp 0a8h
	jp nc,dpos_x_negate
big_boss_burn_walls:
	call walls_around
	ld a,(ix+actor.dpos0)
	and a
	jr z,big_boss_burn_wall_x
	rla
	ld a,001h
	jr c,big_boss_burn_beside_x
	ld a,002h
big_boss_burn_beside_x:
	ld b,00ch
	jr big_boss_burn_wall
big_boss_burn_wall_x:
	ld a,(ix+actor.dpos1)
	rla
	ld a,004h
	jr c,big_boss_burn_beside_y
	ld a,008h
big_boss_burn_beside_y:
	ld b,003h
big_boss_burn_wall:
	and c
	jr nz,big_boss_burn_back
	ld a,(ix+actor.timer)
	and 01fh
	jr nz,big_boss_burn_time
	ld c,b
	call big_boss_burn_way
	jr big_boss_burn_time
big_boss_burn_back:
	call dpos_negate
big_boss_burn_time:
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 060h
	jp z,say_not_yet
	and a
	ret nz
	call say_not_yet
	ld (ix+actor.move),000h
	jr big_boss_burn_fall
; B8EAh. State 10h. The last flames.
big_boss_burn_kneel:
	dec (ix+actor.timer)
	jr z,big_boss_burn_fall
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	ld a,(ix+actor.frame)
	rra
	ccf
	rla
	ld (ix+actor.frame),a
	ret
big_boss_burn_fall:
	ld (ix+actor.frame),016h
	ld (ix+actor.timer),040h
big_boss_burn_next:
	jp big_boss_next
; B90Ah. State 11h. He lies there.
big_boss_burn_down:
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 020h
	jp z,say_snake_last
	and a
	ret nz
	jp big_boss_next
; B91Ah. State 12h. Then the common end, state 20h.
big_boss_over:
	xor a
	ld (busy),a
	ld (ix+actor.state),020h
	ret
; B923h. Grey Fox, while grey_fox_on is set.
grey_fox_run:
	ld a,(grey_fox_on)
	and a
	ret z
	ld a,(ix+actor.state)
	ld hl,grey_fox_states
	call dispatch_hl
	jp actor_move_now
grey_fox_states:
	defw grey_fox_wait, grey_fox_voice, grey_fox_voice_run, grey_fox_walk_off, grey_fox_walk_off_2, grey_fox_open_door, grey_fox_meet, grey_fox_talk
	defw grey_fox_talk_2, grey_fox_fight, grey_fox_close_in, grey_fox_punch, grey_fox_circle, grey_fox_nothing, grey_fox_nothing, grey_fox_nothing
	defw grey_fox_down, grey_fox_box_out, grey_fox_last_talk, grey_fox_last_talk_run, grey_fox_box_in, grey_fox_over
; B960h. State 0. The scene right after Metal Gear.
grey_fox_wait:
	xor a
	ld (ix+actor.frame),a
	inc a
	ld (busy),a
	ld (ix+actor.timer),018h
	jp grey_fox_next
; B96Fh. State 1. He speaks.
grey_fox_voice:
	dec (ix+actor.timer)
	ret nz
	ld d,009h
	jp grey_fox_say
; B978h. State 2. The rest. The door opens and he goes.
grey_fox_voice_run:
	call boss_talk_done
	ret nz
	ld (ix+actor.timer),a
	inc a
	ld (doors+door.open_now),a
	ld (busy),a
	ld (ix+actor.frame),002h
	call boss_walk_frame
	jp grey_fox_next
; B990h. State 3. Walks down to Y 5Eh on the screens at cell0 2, then left.
grey_fox_walk_off:
	call grey_fox_gear_fire
	call boss_anim_step
	call grey_fox_cross
	ld a,(ix+actor.cell0)
	cp 002h
	ret nz
	ld a,(ix+actor.pos_y)
	cp 05eh
	ret c
	ld (ix+actor.frame),004h
	call boss_walk_frame
	jp grey_fox_next
; B9AFh. Nudge pos_y to 20h..C0h and pos_x to 08h..B8h.
grey_fox_cross:
	ld de,020c1h
	ld hl,008b9h
	jp boss_cross
; B9B8h. State 4. Walks to X 50h at cell1 8 and waits there. Snake can move.
grey_fox_walk_off_2:
	call grey_fox_gear_fire
	call grey_fox_cross
	ld a,(ix+actor.cell1)
	cp 008h
	ret nz
	ld a,(ix+actor.pos_x)
	cp 050h
	ret nc
	xor a
	ld (ix+actor.move),a
	ld (busy),a
	ld (ix+actor.frame),006h
	call call_mark_open_04
	jr grey_fox_next
; B9DAh. Until Snake has thrown off all his burning gear (gear_dropped), the border
; flickers.
grey_fox_gear_fire:
	ld a,(gear_dropped)
	inc a
	jr z,grey_fox_gear_dark
	inc (ix+actor.timer)
	ld a,(ix+actor.timer)
	and 007h
	ld bc,00a07h
	jr z,grey_fox_gear_color
grey_fox_gear_dark:
	ld bc,00f07h
grey_fox_gear_color:
	jp WRTVDP
; B9F3h. State 5. When the gear is off, the door on screen 3 opens.
grey_fox_open_door:
	call grey_fox_gear_fire
	ld a,(gear_dropped)
	inc a
	ret nz
	ld a,(screen_id)
	cp 003h
	ret nz
	ld a,001h
	ld (doors+door.open_now),a
	ld (ix+actor.frame),006h
	jr grey_fox_next
; BA0Ch. State 6. Snake has come to screen 2.
grey_fox_meet:
	ld a,(screen_id)
	cp 002h
	ret nz
	ld a,001h
	ld (busy),a
	ld hl,story_flags+(story_grey_fox_met>>3)
	set 7-(story_grey_fox_met&7),(hl)
	call bgm_bad_call
	ld (ix+actor.timer),010h
	jr grey_fox_next
; BA25h. State 7. They talk. Then pop_box starts to open.
grey_fox_talk:
	ld a,(ix+actor.timer)
	and a
	jr z,grey_fox_talk_wait
	dec (ix+actor.timer)
	ret nz
	ld de,00f10h
	jp text_box_open
grey_fox_talk_wait:
	call boss_talk_done
	ret nz
	ld (ix+boss.can_hit),001h
	ld de,06060h
	call arm_04
	jr grey_fox_next
; BA45h. State 8. When pop_box is done he speaks again.
grey_fox_talk_2:
	call tick_04
	ld a,(pop_box)
	and a
	ret nz
	ld d,013h
grey_fox_say:
	ld e,010h
	call text_box_open
; BA54h. The next state.
grey_fox_next:
	inc (ix+actor.state)
; BA57h. Return without changing the state.
grey_fox_nothing:
	ret
; BA58h. State 9. The fight starts.
grey_fox_fight:
	call boss_talk_done
	ret nz
	ld (busy),a
	ld (ix+boss.anim),a
	ld (ix+grey_fox.count),a
	call boss_fight_theme
	call call_mark_open_04
	call grey_fox_next
; Turns to Snake and walks.
grey_fox_toward:
	xor a
	jr grey_fox_go
; BA71h. The same, a quarter turn aside.
grey_fox_aside:
	ld a,001h
grey_fox_go:
	call grey_fox_face
	ld a,b
	jp boss_walk_dir
; BA7Ah. Turns to Snake. With A set, to the way opposite in the pair.
grey_fox_face:
	push af
	call boss_snake_quarter
	pop af
	and a
	jr z,grey_fox_face_put
	rr b
	ccf
	rl b
grey_fox_face_put:
	ld (ix+grey_fox.facing),b
	ld a,b
	add a,a
	ld (ix+actor.frame),a
	ret
; BA90h. State 0Ah. Walks up to Snake. Close to him he stands and punches.
grey_fox_close_in:
	call grey_fox_when_hit
	ret nz
	call walls_around
	ld a,(ix+actor.dpos0)
	and a
	ld a,003h
	jr nz,grey_fox_close_walls
	ld a,00ch
grey_fox_close_walls:
	and c
	jr nz,grey_fox_toward
	call boss_anim_step
	call grey_fox_gaps
	ld a,(ix+actor.dpos0)
	and a
	ld bc,00c06h
	jr nz,grey_fox_close_gaps
	ex de,hl
	ld bc,0060ch
grey_fox_close_gaps:
	ld a,h
	sub l
	jr nc,grey_fox_close_long
	neg
grey_fox_close_long:
	cp b
	jr nc,grey_fox_close_axis
	ld a,d
	sub e
	jr nc,grey_fox_close_wide
	neg
grey_fox_close_wide:
	cp c
	jr c,grey_fox_stand
grey_fox_close_axis:
	call grey_fox_gaps
	ld a,(ix+grey_fox.facing)
	cp 002h
	jr c,grey_fox_close_axis_y
	ld a,h
	sub l
	jr grey_fox_close_axis_go
grey_fox_close_axis_y:
	ld a,d
	sub e
grey_fox_close_axis_go:
	jr nc,grey_fox_close_axis_test
	neg
grey_fox_close_axis_test:
	cp 004h
	ret nc
	jp grey_fox_toward
grey_fox_stand:
	xor a
	ld (ix+actor.move),a
	ld (ix+grey_fox.count),a
	ld (ix+actor.timer),018h
	jp grey_fox_next
; BAF1h. Snake is D, H and he is E, L: Y first, then X.
grey_fox_gaps:
	call snake_pos
	ld d,l
	ld l,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	ret
; The punch picture, with its sound.
grey_fox_throw_punch:
	call boss_snake_quarter
	ld a,008h
	add a,b
	ld (ix+actor.frame),a
	jp sfx_punch
; BB08h. Z when he was not hit. Otherwise he circles away, state 0Ch.
grey_fox_when_hit:
	ld a,(ix+boss.flash)
	and a
	ret z
	ld (ix+actor.state),00ch
	call grey_fox_turns_new
	ld a,(ix+actor.frame)
	cp 008h
	jr nc,grey_fox_hit_standing
	srl a
grey_fox_hit_turn:
	add a,002h
	and 003h
	ld b,a
	add a,a
	ld (ix+actor.frame),a
	ld a,b
	jp boss_walk_dir
grey_fox_hit_standing:
	sub 008h
	jr grey_fox_hit_turn
; BB2Eh. 1 to 4 turns.
grey_fox_turns_new:
	call rand_byte
	and 003h
	inc a
	ld (ix+grey_fox.count),a
	ret
; BB38h. State 0Bh. Punches every eighth frame. After 18h frames he closes in again or
; circles, at random.
grey_fox_punch:
	call grey_fox_when_hit
	ret nz
	dec (ix+actor.timer)
	jr z,grey_fox_punch_end
	ld a,(ix+actor.timer)
	and 003h
	ret nz
	ld a,(ix+grey_fox.count)
	inc (ix+grey_fox.count)
	rra
	jr nc,grey_fox_throw_punch
	xor a
	jp grey_fox_face
grey_fox_punch_end:
	call rand_byte
	rra
	jr c,grey_fox_close_again
	call grey_fox_aside
	call grey_fox_turns_new
	jp grey_fox_next
; BB63h. State 0Ch. Walks a square round the middle, a quarter turn at each corner. Then
; he closes in.
grey_fox_circle:
	call boss_anim_step
	call grey_fox_mid_side
	ret c
	dec (ix+grey_fox.count)
	jr z,grey_fox_close_again
	ld a,(ix+actor.frame)
	rrca
	and 003h
	ld hl,grey_fox_circle_ways
	call lookup_byte
	add a,a
	ld (ix+actor.frame),a
	ld a,(hl)
	jp boss_walk_dir
grey_fox_circle_ways:
	defb 002h, 003h, 001h, 000h
grey_fox_close_again:
	ld (ix+actor.state),00ah
	jp grey_fox_toward
; BB8Eh. Carry while he is on the middle part of a side.
grey_fox_mid_side:
	ld a,(ix+actor.dpos0)
	and a
	ld a,(ix+actor.pos_y)
	ld b,058h
	jr nz,grey_fox_mid_side_test
	ld b,048h
	ld a,(ix+actor.pos_x)
grey_fox_mid_side_test:
	sub b
	cp 030h
	ret
; BBA2h. State 10h, beaten. Frame 0Ch, and song 93h.
grey_fox_down:
	xor a
	ld (ix+actor.move),a
	ld (corner_mark_on),a
	ld (incoming_call),a
	inc a
	ld (busy),a
	ld (ix+actor.frame),00ch
	ld (ix+actor.timer),020h
	call clear_pages_04
	call bgm_boss_down
	jp grey_fox_next
; BBC1h. State 11h. The screen closes to a box.
grey_fox_box_out:
	dec (ix+actor.timer)
	ret nz
	ld h,000h
	ld l,h
	ld d,h
	ld e,h
	ld bc,0c0c0h
	call hmmm_to_other
	ld de,06060h
	call span_04
	jp grey_fox_next
; BBD9h. State 12h. Two faces, portraits 0 and 8, and song A0h.
grey_fox_last_talk:
	call tick_04
	ld a,(pop_box)
	and a
	ret nz
	call bgm_grey_fox_dies
	call sprites_off
	ld a,002h
	ld (grey_fox_on),a
	call clear_sat
	call grey_fox_talk_sprites_load
	ld a,0d8h
	ld (sprite_attr+070h),a
	ld hl,sprite_attr+078h
	ld (hl),027h
	inc hl
	ld (hl),088h
	inc hl
	ld (hl),0f8h
	inc hl
	inc hl
	ld (hl),037h
	inc hl
	ld (hl),090h
	inc hl
	ld (hl),0fch
	ld hl,sprite_color+01e0h
	ld bc,0001fh
	ld a,00ah
	call fill_with
	xor a
	call list_04
	ld a,008h
	call list_04
	ld a,(vram_page)
	call play_area_clear_a
	call vdp_wait
	call colors_914_04
	call sprites_on
	ld de,02020h
	xor a
	ld b,a
	call portrait_arm_04
	ld de,08020h
	ld a,008h
	ld b,001h
	call portrait_arm_04
	ld de,01070h
	call blit_kind2
	jp grey_fox_next
; BC4Ah. State 13h. When they have talked, the room comes back. The mines are cleared.
grey_fox_last_talk_run:
	call portraits_tick_04
	call boss_talk_done_wide
	ret nz
	call screen_off
	ld hl,mines_placed
	ld bc,000ffh
	call fill_byte
	xor a
	call grey_fox_clear_row
	ld a,001h
	call grey_fox_clear_row
	xor a
	ld (ix+grey_fox.count),a
	ld (op_id),a
	ld (player_state),a
	ld (hold),a
	inc a
	ld (step_frame),a
	call snake_shape_put
	call portrait_clear_04
	ld a,001h
	call portrait_clear_04
	call colors_id_04
	call play_area_clear
	ld de,06060h
	call arm_04
	call display_on
	ld hl,sprite_attr+070h
	ld bc,0000fh
	ld a,0e0h
	call fill_with
	jp grey_fox_next
; BC9Fh. A is passed to line_y. An HMMV of 0Ah by 08h clears DC30h, then line_y runs at DB30h.
grey_fox_clear_row:

	ld d,a
	push af
	ld hl,sprite_attr+030h
	ld bc,00a08h
	xor a
	call hmmv
	pop af
	ld hl,sprite_color+0130h
	ld bc,00800h
	jp line_y
; BCB5h. State 14h. The screen opens again, with Snake beside him.
grey_fox_box_in:
	call tick_04
	ld a,(pop_box)
	and a
	ret nz
	ld a,068h
	ld (pos_y),a
	ld (ix+actor.pos_y),a
	ld a,070h
	ld (pos_x),a
	ld a,003h
	ld (dir),a
	ld (ix+actor.pos_x),050h
	ld (ix+actor.timer),010h
	ld a,001h
	ld (grey_fox_on),a
	call clear_sat
	call clear_sprites
	call sprites_on
	jp grey_fox_next
; BCE8h. State 15h. Then the common end, state 20h.
grey_fox_over:
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (grey_fox_on),a
	ld (ix+actor.state),020h
	ret
; BCF5h. Prison B1 screen 5, redrawn: tiles of the room, and Pettrovich on the floor
; from state 0Fh on.
pettrovich_floor_draw:
	ld a,(pager_index)
	cp zone_prison_b1
	ret nz
	ld a,(screen_id)
	cp 005h
	ret nz
	call page_6000_0c
	ld hl,00706h
	ld (idx0),hl
	ld hl,bank_0c.prison_b1_tiles
	ld de,08418h
	call bank_0c.figure_blit
	ld a,(bosses+020h+actor.state)
	cp 00fh
	push ix
	ld ix,bosses+020h
	call nc,pettrovich_body_draw
	pop ix
	jp after_123_pair_04
; BD26h. Draws him lying at his place.
pettrovich_body_draw:
	ld a,(ix+actor.pos_x)
	sub 010h
	ld d,a
	ld a,(ix+actor.pos_y)
	sub 010h
	ld e,a
	ld hl,bank_0c.prison_b1_tiles+8
	ld bc,00402h
	jp bank_0c.tiles_blit
; BD3Bh. Not drawn as sprites from state 0Fh on: he lies on the floor, which is a
; picture.
pettrovich_draw:
	ld a,(ix+actor.state)
	cp 00fh
	jp nc,boss_sprites_hide
	jp boss_sprites
; BD46h. Pettrovich, on screen 5 of prison B1.
pettrovich_run:
	ld a,(screen_id)
	cp 005h
	ret nz
	ld a,(ix+actor.state)
	ld hl,pettrovich_states
	call dispatch_hl
	jp actor_move_now
pettrovich_states:
	defw petro_doors_off, petro_lie_wait, petro_get_up, petro_walk_start, petro_snake_right, petro_snake_up, petro_talk_2, petro_talk_2_run
	defw petro_mark, petro_call, petro_talk_3, petro_rush, petro_grab, petro_choke, petro_wait_snake, petro_doors_back
	defw petro_fall, petro_cartridge, petro_snake_leaves, petro_last_talk, petro_last_talk_run, petro_over
; BD84h. Pettrovich's scene. Takes the two doors of the screen away, and the trap floor
; with them. busy is set, story_petro_met_again is set, the timer becomes 10h, the frame
; becomes 4, bgm_natasha_dies is compared, and song_wait becomes B4h.
petro_doors_off:
	xor a
	ld (collapse_slots),a
	ld (doors),a
	ld (doors+010h),a
	inc a
	ld (busy),a
	ld hl,story_flags+(story_petro_met_again>>3)
	set 7-(story_petro_met_again&7),(hl)
	ld (ix+actor.timer),010h
	ld (ix+actor.frame),004h
	ld hl,bgm_natasha_dies
	call area_song_change
	ld a,0b4h
	ld (song_wait),a
	jr petro_next
; BDACh. State 1. He still lies there.
petro_lie_wait:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),009h
	ld (ix+pettrovich.pose),000h
	jr petro_next
; BDBAh. State 2. Gets up, a picture every 8 frames. Then he speaks.
petro_get_up:
	dec (ix+actor.timer)
	jr z,petro_get_up_end
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	inc (ix+pettrovich.pose)
	ld a,(ix+pettrovich.pose)
	add a,a
	ld (ix+actor.frame),a
	ret
; BDD0h. D is 14h. Falls into the blit with E of 60h.
petro_get_up_end:
	ld d,014h
; BDD2h. The text box for text D at Y 60h, and the next state.
petro_say:
	ld e,060h
; BDD4h. text_box_open runs and the state increments.
petro_say_at:
	call text_box_open
	jr petro_next
; BDD9h. State 3. The rest of that text. Then he walks, and Snake walks up by himself,
; player_state 17h.
petro_walk_start:
	call text_step_04
	ret nz
	call text_box_close
	ld a,act_walk
	ld (player_state),a
	xor a
	ld (busy),a
	inc a
	ld (petro_walk),a
	inc a
	ld (ix+actor.frame),a
	call boss_walk_frame
	ld a,004h
; BDF6h. dir becomes A and the state increments.
petro_snake_dir:
	ld (dir),a
; BDF9h. The next state.
petro_next:
	inc (ix+actor.state)
	ret
; BDFDh. State 4. Snake goes right to X 98h, then up.
petro_snake_right:
	call petro_walk_step
	ld a,(pos_x)
	cp 098h
	ret c
	ld a,001h
	jr petro_snake_dir
; BE0Ah. State 5. Snake goes up to Y 38h, then left.
petro_snake_up:
	call petro_walk_step
	ld a,(pos_y)
	cp 038h
	ret nc
	ld a,001h
	ld (walk_over),a
	ld a,003h
	jr petro_snake_dir
; BE1Ch. State 6. He speaks again.
petro_talk_2:
	call petro_walk_step
	ld a,001h
	ld (busy),a
	ld d,015h
	jr petro_say
; BE28h. State 7. The rest of it. The song fades.
petro_talk_2_run:
	call petro_walk_step
	call text_step_04
	ret nz
	call text_box_close
	ld (ix+actor.timer),05ah
	call snd_fade_all
	jr petro_next
; BE3Bh. State 8. The radio mark appears.
petro_mark:
	dec (ix+actor.timer)
	ret nz
	xor a
	call corner_mark_start_04
	call snd_stop_sfx
	call bgm_bad_call
	ld (ix+actor.timer),020h
	jr petro_next
; BE4Fh. State 9. The call.
petro_call:
	call corner_mark_tick_04
	dec (ix+actor.timer)
	ret nz
	call corner_mark_stop_04
	ld a,001h
	ld (script_call),a
	inc a
	call boss_call_start
	jr petro_next
; BE64h. State 0Ah. He speaks, with the song of a boss.
petro_talk_3:
	call bgm_boss_talk
	ld d,016h
	jp petro_say
; BE6Ch. State 0Bh. The rest of it. Then he comes at Snake, and the song of the fight
; starts.
petro_rush:
	call text_step_04
	ret nz
	call text_box_close
	ld (ix+actor.timer),020h
	ld a,act_walk
	ld (player_state),a
	xor a
	ld (busy),a
	ld (ix+actor.frame),006h
	ld a,003h
	ld b,a
	call boss_walk_set
	ld a,002h
	call petro_snake_dir
	call snd_stop_sfx
	jp boss_fight_theme
; BE95h. His own walk while Snake walks, by petro_walk: down to Y 50h, then left to X
; 70h.
petro_walk_step:
	ld a,(petro_walk)
	and a
	ret z
	dec a
	jr nz,petro_walk_left
	call boss_anim_step
	ld a,(ix+actor.pos_y)
	cp 050h
	ret c
	ld hl,petro_walk
	inc (hl)
	ld (ix+actor.frame),004h
	jp boss_walk_frame
petro_walk_left:
	call boss_anim_step
	ld a,(ix+actor.pos_x)
	cp 070h
	ret nc
	ld (ix+actor.frame),006h
	xor a
	ld (ix+actor.move),a
	ld (petro_walk),a
	ret
; BEC6h. State 0Ch. Within 5 of Snake he grabs him. From now on he can be hit.
petro_grab:
	ld a,(pos_x)
	sub (ix+actor.pos_x)
	jr nc,petro_grab_near
	neg
petro_grab_near:
	cp 005h
	ret nc
	xor a
	ld (ix+boss.anim),a
	ld (busy),a
	inc a
	ld (walk_over),a
	ld (ix+boss.can_hit),a
	call petro_drop_box
	jp petro_next
; BEE7h. Items 0Ah and 0Bh are put down, and Snake stands or crouches as before them.
petro_drop_box:
	ld hl,equipped_item
	ld a,(hl)
	sub 00ah
	cp 002h
	ret nc
	ld (hl),000h
	ld a,(resume_state)
	and 001h
	ld (player_state),a
	ld (op_id),a
	ld hl,0d8a4h
	ld bc,01810h
	ld a,099h
	jp hmmv_color
; BF08h. State 0Dh. He hangs on to Snake and moves with him. Every 40h frames, while
; Snake lives, a mark box of type 9 comes up over him.
petro_choke:
	ld a,(ix+boss.anim)
	inc (ix+boss.anim)
	and 03fh
	jr nz,petro_choke_place
	ld a,(player_health)
	and a
	call nz,say_cant_breathe
petro_choke_place:
	ld a,(dir)
	ld b,a
	ld hl,petro_choke_spots-2
	call lookup_word
	ex de,hl
	call snake_pos
	ld a,e
	add a,l
	ld (ix+actor.pos_y),a
	ld a,d
	add a,h
	ld (ix+actor.pos_x),a
	ld a,b
	dec a
	add a,008h
	ld (ix+actor.frame),a
	ret
; BF39h. dy, dx from Snake, per dir from 1.
petro_choke_spots:
	defb 000h, 0fah, 0fch, 000h, 0feh, 003h, 0feh, 0f6h
; BF41h. State 0Eh. Waits until he is on Snake's screen.
petro_wait_snake:
	call actor_cell
	ret nz
	jp petro_next
; BF48h. State 0Fh, beaten. The two doors come back, kinds 2 and 0Dh, nothing hits him
; any more, and story_petro_done is set.
petro_doors_back:
	xor a
	ld (ix+actor.move),a
	ld (ix+boss.can_hit),a
	ld (ix+actor.timer),018h
	ld a,002h
	ld (doors),a
	ld a,00dh
	ld (doors+010h),a
	ld hl,story_flags+(story_petro_done>>3)
	set 7-(story_petro_done&7),(hl)
	jp petro_next
; BF65h. Draws him on the floor, on the other page. petro_down remembers it.
petro_down_draw:
	ld hl,00706h
	ld (idx0),hl
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call page_6000_0c
	call pettrovich_body_draw
	call after_123_pair_04
	pop af
	pop hl
	ld (hl),a
	ld a,0ffh
	ld (petro_down),a
	ret
; BF86h. State 10h. He falls, and the song of the zone comes back.
petro_fall:
	dec (ix+actor.timer)
	ret nz
	call bgm_boss_down
	call area_song_find_04
	call area_song_change
	call boss_sprites_hide
	call petro_down_draw
	jp petro_next
; BF9Ch. The trap floor goes off again. story_has_cartridge clear returns. Otherwise story_cartridge_scene is set, dir becomes 2, act_walk is set, and the state increments.
petro_cartridge:
	xor a
	ld (collapse_slots),a
	ld a,(story_flags+(story_has_cartridge>>3))
	and 080h>>(story_has_cartridge&7)
	ret z
	ld hl,story_flags+(story_cartridge_scene>>3)
	set 7-(story_cartridge_scene&7),(hl)
	ld a,002h
	ld (dir),a
	ld a,act_walk
	ld (player_state),a
	jp petro_next
; BFB8h. State 12h. Below Y 80h Snake stops and turns.
petro_snake_leaves:
	ld a,(pos_y)
	cp 080h
	ret c
	ld a,001h
	ld (busy),a
	ld (walk_over),a
	ld a,004h
	ld (dir),a
	ld hl,bgm_pettrovich
	call area_song_change
	jp petro_next
; BFD4h. State 13h. The last text.
petro_last_talk:
	ld de,01718h
	jp petro_say_at
; BFDAh. State 14h. The rest of it. The song fades.
petro_last_talk_run:
	call text_step_04
	ret nz
	call text_box_close
	call snd_fade_all
	ld (ix+actor.timer),020h
	jp petro_next
; BFEBh. A timer of 0 turns the trap floor on and jumps to boss_beaten_story. Otherwise it counts down and the jump is to snd_stop_sfx.
petro_over:
	ld a,(ix+actor.timer)
	and a
	jr z,pettrovich_floor_on
	dec (ix+actor.timer)
	ret nz
	jp snd_stop_sfx
; BFF8h. The trap floor of this screen (collapse_slots) works again.
pettrovich_floor_on:
	ld a,001h
	ld (collapse_slots),a
	jp boss_beaten_story
