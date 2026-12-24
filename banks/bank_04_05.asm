; Banks 4 and 5 at 8000h / A000h. page_pair_04 maps this window.

; --- bank 4 @ 8000h ---
; 8000h. Phase 1 with search_left clear calls 831Bh. Then each of the 18h actors
; at CE00h is stepped. Kind 0 and kind_guard_tail are skipped. kind_guard
; only runs the per-actor step. A kind below kind_child that returns carry
; from the anthem_hold mark is skipped. The others call B842h and 83CFh, then the
; step. A nonzero move calls BA36h.
step_ce:
	ld a,(phase)
	dec a
	jr nz,ce_ix
	ld a,(search_left)
	and a
	call z,phase_off
ce_ix:
	ld ix,actors
	ld b,018h
act_lp:
	push bc
	ld a,(ix+actor.kind)
	ld b,a
	and a
	jr z,ce_next
	call b_phase
	dec b
	jr z,ce_move			; kind_guard
	dec b
	jr z,ce_next			; kind_guard_tail
	ld a,(ix+actor.kind)
	cp kind_child
	jr nc,ce_hi
	call anthem_cell
	jr c,ce_next
ce_hi:
	call bank_b842
	ld b,a
	call near_hold
ce_move:
	call kind_step
	ld a,(ix+actor.move)
	and a
	call nz,add_dxy_bc
ce_next:
	ld de,00040h
	add ix,de
	pop bc
	djnz act_lp
	ret
; 804Ah. anthem_hold clear returns with carry clear. A cell mismatch does too.
; Otherwise anthem_hold is incremented when it is 1, 9D12h is called, and the
; return has carry set. Was hit_d443.
anthem_cell:
	ld hl,anthem_hold
	ld a,(hl)
	ld c,a
	and a
	ret z
	call actor_cell
	jr nz,anthem_cell_no
	dec c
	jr nz,anthem_cell_yes
	inc (hl)
	call cell_0730
anthem_cell_yes:
	scf
	ret
anthem_cell_no:
	or a
	ret
; 8061h. B is 0 when B9DCh returns clear, 1 when phase is 0, and 2 otherwise.
b_phase:
	call save_b9dc
	ld b,000h
	ret nc
	inc b
	ld a,(phase)
	and a
	ret z
	inc b
	ret
; 806Fh. Call B9DCh with HL, DE, and BC kept.
save_b9dc:
	push hl
	push de
	push bc
	call gate_1b_far
	pop bc
	pop de
	pop hl
	ret
; 8079h. L is pos_y and H is pos_x.
pos_pair:
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	ret
; 8082h. A is the actor's move. Falls into the BA36h call, which keeps BC.
move_ld:
	ld a,(ix+actor.move)
; 8085h. Call BA36h and return with BC kept.
add_dxy_bc:
	push bc
	call add_dxy_far
	pop bc
	ret
; 808Bh. Negate the dpos0 word, then the dpos1 word, through 4442h.
neg_both:
	call neg_dpos0
; 808Eh. Negate the dpos1 word through 4442h.
neg_dpos1:
	ld d,(ix+actor.dpos1)
	ld e,(ix+actor.dpos_x_frac)
	call negate_de
; 8097h. DE is stored in the dpos1 word.
st_dpos1:
	ld (ix+actor.dpos1),d
	ld (ix+actor.dpos_x_frac),e
	ret
; 809Eh. Negate the dpos0 word through 4442h.
neg_dpos0:
	ld d,(ix+actor.dpos0)
	ld e,(ix+actor.dpos_y_frac)
	call negate_de
; 80A7h. DE is stored in the dpos0 word.
st_dpos0:
	ld (ix+actor.dpos0),d
	ld (ix+actor.dpos_y_frac),e
	ret
; 80AEh. Page bank 0E, call bank_0e.add_dxy, and restore the A000 bank.
add_dxy_far:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.add_dxy
	jr rest_bank
; 80BBh. Page bank 0E, call bank_0e.gate_1b, and restore the A000 bank.
gate_1b_far:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.gate_1b
	jr rest_bank
; 80C8h. Page bank 0E, call bank_0e.byte_fr, and restore the A000 bank. A is kept.
bank_b842:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.byte_fr
	jr rest_bank
; 80D5h. Page bank 0E, call bank_0e.guard_at_open_door, and restore the A000 bank.
bank_b931:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.guard_at_open_door
; 80E0h. The bank number saved in C is written back to the A000 slot.
rest_bank:
	pop bc
	push af
	ld a,c
	jp page_a000
; 80E6h. Page bank 0E, call bank_0e.actor_cross_edge, and restore the A000 bank.
bank_b88f:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.actor_cross_edge
	jr rest_bank
; 80F3h. Page bank 0E, call bank_0e.clr_12, and restore the A000 bank.
bank_ba17:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.clr_12
	jr rest_bank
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
; 810Eh. Phase set and B9DCh returning carry leaves without dispatching.
; kind_child or above, phase 0, a cell match, or kind_guard_sleep dispatches. Any
; other kind clears move and state. Kind bit 7 is cleared before the dispatch.
kind_step:
	ld a,(phase)
	ld b,a
	and a
	jr z,kind_ph
	call save_b9dc
	ret c
kind_ph:
	ld a,(ix+actor.kind)
	ld c,a
	cp kind_child
	jr nc,kind_disp
	ld a,b
	and a
	jr z,kind_disp
	call actor_cell
	jr z,kind_disp
	ld a,c
	cp kind_guard_sleep
	jr z,kind_disp
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.state),a
	ret
kind_disp:
	ld a,c
	and 07fh
	ld c,a
	call page_kind
	ld a,c
	ld hl,kind_handlers-2
	call dispatch_hl
pat_pair:
	jp page_pair_04
; 8148h. kind_guard_green, or a kind of 0Ah or above, pages bank 08. Any other kind returns with the bank as it was.
page_kind:
	cp kind_guard_green
	jp z,page_a000_08
	cp 00ah
	jp nc,page_a000_08
	ret
; 8153h. Page bank 08, unpack the pattern, and return through pair 04.
pat_08:
	call page_a000_08
	call unpack_2e
pat_ret:
	jr pat_pair
; 815Bh. One handler per kind, index base 1. Kind 3 and kinds 0Ah and up run
; with bank 08 at A000h (page_kind). The rest are kind_go. The three zero words
; are kinds nothing makes (docs/UNUSED.md).
kind_handlers:
	defw kind_go                 ; kind_guard
	defw kind_go                 ; kind_guard_tail
	defw bank_08.beret_run      ; kind_guard_green
	defw kind_go                 ; kind_mask_z3f
	defw kind_go                 ; kind_mask_z3f_2
	defw kind_go                 ; kind_guard_4f16
	defw kind_go                 ; kind_mask_prison
	defw kind_go                 ; kind_guard_4f02
	defw kind_go                 ; kind_guard_4f08
	defw bank_08.sleeper_run      ; kind_guard_sleep
	defw bank_08.sauna_man_run       ; kind_sauna_man
	defw bank_08.still_guard_run     ; kind_guard_still
	defw 0                       ; kind_unused_0d
	defw 0                       ; kind_unused_0e
	defw 0                       ; kind_unused_0f
	defw bank_08.child_run   ; kind_child
	defw bank_08.child_run   ; kind_child_room
	defw bank_08.hamster_run     ; kind_hamster
	defw bank_08.naval_mine_run      ; kind_naval_mine
	defw bank_08.tank_run      ; kind_tank
	defw bank_08.camera_y        ; kind_camera
	defw bank_08.pigeon_run      ; kind_pigeon
	defw bank_08.pigeon_run      ; kind_pigeon_shadow
	defw bank_08.bag_follow      ; kind_trash_bag
; 818Bh. Walk the 18h actors at CE00h. Kind 0, kind_guard_sleep, and a cell mismatch
; are skipped. kind_camera in state 3 blits its frame. Any other hit unpacks.
hit_ce:
	ld ix,actors
	ld b,018h
hit_lp:
	push bc
	ld a,(ix+actor.kind)
	ld c,a
	and a
	jr z,hit_next
	cp kind_guard_sleep
	jr z,hit_next
	call actor_cell
	jr nz,hit_next
	ld a,c
	cp kind_camera
	jr nz,hit_pat
	ld a,(ix+actor.state)
	cp 003h
	jr nz,hit_pat
	call blit_fr_far
	jr hit_next
hit_pat:
	call pat_08
hit_next:
	ld bc,00040h
	add ix,bc
	pop bc
	djnz hit_lp
	ret
; 81BFh. Unpack the pattern and return through bank 0E.
pat_0e:
	call pat_08
	jp page_a000_0e
; 81C5h. Kind selects the word list at B9FBh. Kind 1 with alt_guard_sprites set uses BA2Fh.
; Each nonzero byte at IX+2Eh unpacks the next word's stream into
; DAA0h+(byte-1)*16. A zero byte ends the list. At most 12h bytes are read.
unpack_2e:
	call claim_2e
	ld a,(ix+actor.kind)
	ld c,a
	ld hl,bank_08.list_tab_b9fd-2
	call lookup_word
	ld a,c
	cp 001h
	jr nz,use_ba2f
	ld a,(alt_guard_sprites)
	and a
	jr z,use_ba2f
	ld hl,bank_08.list_tab_ba2f
use_ba2f:
	call ix_2e
	ex de,hl
	ld b,012h
pat_lp:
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
	djnz pat_lp
	ret
; 820Ah. Zero 12h bytes at IX+2Eh. C from count_2e is how many actor_flags slots to
; claim. An even count takes an even address. An odd count takes any free
; byte. The stored value is the 1-based index. kind_sauna_man also claims the
; first free byte.
claim_2e:
	call ix_2e
	ex de,hl
	push hl
	ld bc,00011h
	call fill_byte
	pop de
	call count_2e
	ld a,c
	ex af,af'
	ld hl,actor_flags
	ld bc,01600h
take_lp:
	ld a,(hl)
	and a
	jr nz,slot_skip
	ld a,c
	rra
	jr c,slot_take
	ld a,l
	rra
	jr c,slot_skip
slot_take:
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
	jr z,kind_0b
	ex af,af'
slot_skip:
	inc hl
	djnz take_lp
kind_0b:
	ld a,(ix+actor.kind)
	cp kind_sauna_man
	ret nz
	ld hl,actor_flags
	ld b,016h
free_lp:
	ld a,(hl)
	and a
	jr nz,free_sk
	ld (hl),001h
	ld a,b
	sub 016h
	neg
	inc a
	ld (de),a
	ret
free_sk:
	inc hl
	djnz free_lp
	ret
; 825Dh. Kind bit 7 is ignored. C is 4 below kind 10h, 1 for kind 17h,
; 12h for kind_tank, and 2 otherwise.
count_2e:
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
ix_2e:
	push ix
	pop de
	ld a,02eh
	jp add_de_a
; 827Bh. Pager 4 and screen 9 skip the phase test. Phase 0 returns.
; Each of the 18h actors at CE00h is considered. Kind 0, bit 7, and
; kind_sauna_man are skipped. place of 2 uses A7h, and any other value uses AFh.
; When pos_y-10h is below that and pos_x-8h is below B5h, B931h is called,
; and carry clear skips the rest. Phase 0, kind_guard_sleep, and kind_camera also
; skip it. The others call phase_tick, ix_2e, and zero_kind. E steps by 8.
; Afterwards, phase below 3 returns. gfx_id set returns. Otherwise 929Ah
; returning carry returns, and the rest jumps to 924Ch.
drop_ce:
	ld a,(pager_index)
	cp 004h
	jr nz,phase_nz
	ld a,(screen_id)
	cp 009h
	jr z,drop_ix
phase_nz:
	ld a,(phase)
	and a
	ret z
drop_ix:
	ld ix,actors
	ld b,018h
drop_lp:
	push bc
	ld a,(ix+actor.kind)
	ld b,a
	and a
	jr z,drop_nx
	rla
	jr c,drop_nx
	ld a,b
	cp kind_sauna_man
	jr z,drop_nx
	ld a,(ix+guard.place)
	cp 002h
	ld c,0afh
	jr nz,lim_af
	ld c,0a7h
lim_af:
	ld a,(ix+actor.pos_y)
	sub 010h
	cp c
	jr nc,drop_ph
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b5h
	jr nc,drop_ph
	call bank_b931
	jr nc,drop_nx
drop_ph:
	ld a,(phase)
	and a
	jr z,drop_nx
	ld a,(ix+actor.kind)
	cp kind_guard_sleep
	jr z,drop_nx
	cp kind_camera
	jr z,drop_nx
	call phase_tick
	call ix_2e
	call guard_left
drop_nx:
	ld bc,00040h
	add ix,bc
	pop bc
	ld a,e
	add a,008h
	ld e,a
	djnz drop_lp
	ld a,(phase)
	cp 003h
	ret c
	ld a,(gfx_id)
	and a
	ret nz
	call scan_ce_far
	ret c
	jp phase_end
; 82FDh. IX below D300h returns. Only phase 1 continues. search_left clear falls
; into phase_off. phase_wait of 0 does too. Any other value counts down
; and returns until it hits 0.
phase_tick:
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
	jr z,phase_off
	ld hl,phase_wait
	ld a,(hl)
	and a
	jr z,phase_off
	dec (hl)
	ret nz
; 831Bh. 929Ah returning carry returns. Otherwise phase is cleared and the
; jump is to 94B2h.
phase_off:
	call scan_ce_far
	ret c
	xor a
	ld (phase),a
	jp arm_f4
; 8326h. The kind is saved. sfx_knockout, drop_13, and 92F4h run. A kind other
; than kind_guard_green returns. beret_trail of 2 or more returns. Otherwise beret_trail and beret_trail_left
; are cleared. speed of 5 returns. Any other value jumps to 7A12h.
clear_k3:
	ld a,(ix+actor.kind)
	push af
	call sfx_knockout
	call drop_13
	call phase_up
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
	jp run_stub_04
; 834Ch. Frees the actor. A naval mine is marked in naval_mines_gone. The nude man, in
; an alert, clears sauna_man_room.
drop_13:
	call ix_2e
	ld a,(ix+actor.kind)
	push af
	call zero_kind
	pop af
	cp kind_naval_mine
	jr z,slot_13
	cp kind_sauna_man
	ret nz
	ld a,(phase)
	and a
	ret z
	xor a
	ld (sauna_man_room),a
	jp unpack_intro
slot_13:
	push ix
	pop hl
	ld de,naval_mines
	or a
	sbc hl,de
	ld b,006h
slot_13_loop:
	srl h
	rr l
	djnz slot_13_loop
	ld a,l
	and 007h
	ld hl,naval_mines_gone
	call add_hl_a
	ld (hl),001h
	ret
; 8387h. alert_guards clear falls into zero_kind. Otherwise it counts down and
; falls into zero_kind.
guard_left:
	ld hl,alert_guards
	ld a,(hl)
	and a
	jr z,zero_kind
	dec (hl)
; 838Fh. kind_guard_sleep calls frame_05 first. Kind is cleared. guards_here counts down
; when it is set. BA17h runs, and kind_guard_green after that jumps to 7A12h.
zero_kind:
	push de
	push bc
	ld a,(ix+actor.kind)
	cp kind_guard_sleep
	push de
	call z,frame_05
	pop de
	ld (ix+actor.kind),000h
	ld hl,guards_here
	ld a,(hl)
	and a
	jr z,guard_uncounted
	dec (hl)
guard_uncounted:
	call bank_ba17
	pop bc
	pop de
	ld a,(ix+actor.kind)
	cp kind_guard_green
	ret nz
	jp run_stub_04
; 83B5h. A cell mismatch returns. Frame is set to 5. Bank 08 is paged,
; DE is 0001h, bank_08.blit_other_page_go2 is called, and the A000 bank is restored.
frame_05:
	call actor_cell
	ret nz
	ld (ix+actor.frame),005h
	ld a,(bank_a000)
	push af
	call page_a000_08
	ld de,00001h
	call bank_08.blit_other_page_go2
	pop af
	push af
	jp page_a000
; 83CFh. shots of 8 calls held_ray. dbg_unseen set returns. B of FFh returns.
; Kind 15h with state 3 returns. A kind of 10h or above returns. kind_guard_green
; with speed set returns. edge_id set returns. Phase of 2 or more
; returns. near_id other than 0 or 0Dh returns unless phase is 1. hidden
; set returns, except when near_id is 0Dh. A cell mismatch returns.
; ray_to_mouse is cleared. Kind 15h takes the ray path. State 8 returns. range_z
; returning carry returns. Phase of 2 or more, or 96BAh returning carry,
; calls 9CE6h and jumps to raise_alert. equipped_item 0Bh does that when moved is
; clear. equipped_item 0Ah holds the actor when both axes are within 30h:
; box_checked is set, move and state are saved, move is cleared, and state
; becomes 25h. Kind 0Ah or above, or a state of 25h or 26h, uses the
; moved test instead.
near_hold:
	push bc
	ld a,(shots)
	cp fired_mouse
	call z,held_ray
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
	jr z,camera_st3
	cp 010h
	ret nc
	cp kind_guard_green
	jr nz,hold_go
	ld a,(ix+guard.speed)
	and a
	ret nz
	jr hold_go
; State 3 is the hold. The camera does not look.
camera_st3:
	ld a,(ix+actor.state)
	cp 003h
	ret z
hold_go:
	ld a,(edge_id)
	and a
	ret nz
	ld a,(phase)
	cp 002h
	ret nc
	ld a,(near_id)
	cp 00dh
	jr z,hold_cell
	and a
	jr z,hold_32
	ld a,(phase)
	dec a
	ret nz
hold_32:
	ld a,(hidden)
	and a
	ret nz
hold_cell:
	call actor_cell
	ret nz
	xor a
	ld (ray_to_mouse),a
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_camera
	jp z,camera_ray
	ld a,(ix+actor.state)
	cp 008h
	ret z
	call range_z
	ret c
	ld a,(phase)
	cp 002h
	jr nc,hold_far
	call spawn_block
	jr c,hold_far
	ld a,(equipped_item)
	cp equip_box
	jr z,hold_0a
	cp equip_bucket
	jr nz,hold_far
hold_mov:
	ld a,(moved)
	and a
	ret nz
hold_far:
	call box_new_04
	jp raise_alert_far
hold_0a:
	ld a,(ix+actor.kind)
	cp 00ah
	jr nc,hold_mov
	ld a,(ix+actor.state)
	sub 025h
	cp 002h
	jr c,hold_mov
	ld a,(pos_y)
	sub (ix+actor.pos_y)
	jr nc,hold_dx
	neg
hold_dx:
	cp 030h
	jr nc,hold_mov
	ld a,(pos_x)
	sub (ix+actor.pos_x)
	jr nc,hold_dy
	neg
hold_dy:
	cp 030h
	jr nc,hold_mov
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
; 84A4h. ray_to_mouse is cleared. The player's aim_ang sector must equal B, the
; sector byte_fr returned for this frame. A match falls into the sight ray.
; Any other sector returns carry.
range_z:
	xor a
	ld (ray_to_mouse),a
	push bc
	call cmp_cell
	pop bc
	jp z,z_aim
	scf
	ret
; State 3 or more returns. The frame picks a step of 8: 0 up, 1 down, 2 left, 3 right.
camera_ray:
	ld a,(ix+actor.state)
	cp 003h
	ret nc
	ld a,b
	ld hl,camera_ray_d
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
	ld a,(moved)
	and a
	ret nz
	jp raise_alert_far
; Up, down, left, right. The low byte is the Y step and the high byte is the X step.
camera_ray_d:
	defw 00f8h
	defw 0008h
	defw 0f800h
	defw 0800h
; 84F5h. A is the aim_ang sector. Z when it equals B.
cmp_cell:
	push bc
	call pos_cell
	pop bc
	cp b
	ret
; 84FCh. HL is pos_y and pos_x. Falls into actor_de.
pos_cell:
	call pos_pair
; 84FFh. DE is the actor position. c86c3 runs, then div_20 returns the band.
actor_de:
	ld d,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	call c86c3
; 8508h. aim_ang+10h divided by 20h. Eight sectors of 45 degrees, each
; centered on a compass point. 0 is right, 2 down, 4 left, and 6 up. The
; odd sectors are the diagonals between those.
div_20:
	ld a,(aim_ang)
	add a,010h
	ld c,000h
div_lp:
	sub 020h
	jr c,div_c
	inc c
	jr div_lp
div_c:
	ld a,c
	ret
z_aim:
	call pos_pair
	ex de,hl
; 851Ch. The player position is the target. The step is halved until the
; major axis is below 8, then signed so it points at the player. The ray
; starts at the actor's pos_x and pos_y-10h and falls into step_ray.
aim_step:
	ld b,000h
	ld a,e
	sub (ix+actor.pos_y)
	jr nc,aim_x
	neg
	set 0,b
aim_x:
	ld h,a
	ld l,000h
	ld a,d
	sub (ix+actor.pos_x)
	jr nc,aim_y
	neg
	set 1,b
aim_y:
	ld d,a
	ld e,000h
	call DCOMPR
	ld c,000h
	jr nc,aim_sw
	ld c,001h
	ex de,hl
aim_sw:
	srl h
	rr l
	srl d
	rr e
	ld a,h
	cp 008h
	jr nc,aim_sw
	ld a,c
	and a
	jr z,aim_neg
	ex de,hl
aim_neg:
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
ray_lp:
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
	jr nc,ray_b1
	ld b,001h
ray_b1:
	call ray_span
	pop hl
	ret c
	push hl
	ld hl,(ray_point)
	call ray_hit
	ld hl,ray_steps
	inc (hl)
	pop hl
	jr nc,ray_lp
	or a
	ret
; 85B4h. ray_to_mouse clear compares L with pos_y-4, within 18h, and H with
; pos_x-6, within 0Ch. Otherwise both axes are compared with pos_y and
; pos_x of the first shot through span_8.
ray_hit:
	ld a,(ray_to_mouse)
	and a
	jr nz,hit_cb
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
hit_cb:
	ld a,(shots+actor.pos_y)
	sub l
	call span_8
	ret nc
	ld a,(shots+actor.pos_x)
	sub h
; 85DAh. Carry when A+8 is below 10h.
span_8:
	add a,008h
	cp 010h
	ret
; 85DFh. bosses+040h of boss_big_boss, kind_camera, or kind_guard_sleep calls ray_lim first, and
; carry clear returns. 7F37h is then called B times, adding 8 to L.
; Carry means every call hit.
ray_span:
	ld a,(bosses+040h)
	cp 00ah
	jr z,span_lp
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_camera
	jr z,span_ka
	cp kind_guard_sleep
	jr nz,span_lp
span_ka:
	push bc
	call ray_lim
	pop bc
	ret nc
span_lp:
	push bc
	call above_c0
	pop bc
	ret nc
	ld a,l
	add a,008h
	ld l,a
	djnz span_lp
	scf
	ret
; 8607h. L at or above C0h returns carry. Otherwise the jump is to 7F37h.
above_c0:
	ld a,l
	cp 0c0h
	ccf
	ret c
	jp blocked_hl
; 860Fh. kind_guard_sleep uses a limit of 3. Frame 1 uses 5. Any other frame uses
; 1. route bit 7 set returns with carry clear. Carry is set when
; ray_steps is at or above the limit.
ray_lim:
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_guard_sleep
	ld b,003h
	jr z,lim_b
	ld a,(ix+actor.frame)
	ld b,001h
	dec a
	jr nz,lim_b
	ld b,005h
lim_b:
	ld a,(ix+guard.route)
	rla
	ccf
	ret nc
	ld a,(ray_steps)
	cp b
	ccf
	ret
; 8630h. mouse_noticed set returns. Phase of 2 or more returns. Kind of 10h or
; above returns. A cell mismatch returns. The actor band must equal B.
; D and E each increase by 8, ray_to_mouse is set, and aim_step returning carry
; returns. mouse_noticed is set and the jump is to 9CFEh.
held_ray:
	ld a,(mouse_noticed)
	and a
	ret nz
	ld a,(phase)
	cp 002h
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
	call actor_de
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
	call aim_step
	ret c
	ld a,001h
	ld (mouse_noticed),a
	jp bc_8318
; 8671h. alert_theme_on set returns. stub_hold is cleared, alert_theme_on is set, and stub_ptr
; is cleared. The kind byte at 8698h selects bgm_boss_fight_1 through bgm_boss_fight_4.
alert_theme_arm:
	ld hl,alert_theme_on
	ld a,(hl)
	and a
	ret nz
	xor a
	ld (stub_hold),a
	inc a
	ld (alert_theme_on),a
	ld hl,00000h
	ld (stub_ptr),hl
; 8685h. The song of the fight, by the kind of the boss. Played when the boss has had his say,
; and by alert_theme_arm when Snake comes back to a fight he left.
boss_fight_theme:
	ld a,(ix+actor.kind)
	ld hl,boss_fight_songs-1
	call lookup_byte
	call dispatch_a          ; word table follows

jt_8691_start:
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
	call run_stub_04
	ld a,(ix+actor.kind)
	cp 001h
	jp z,page_a000_0f
	cp 002h
	jp z,page_a000_0a
	cp 006h
	jp z,page_a000_0a
	ret
; 86C2h. alert_theme_on is set, stub_ptr is cleared, and the jump is to bgm_boss_intro.
alert_theme_set:
	ld a,001h
	ld (alert_theme_on),a
	ld hl,00000h
	ld (stub_ptr),hl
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
	call flip_fr
	xor a
	ret
; 86EDh. Kind must be 0Bh. ultrabox_step below 2 returns. The frame words are
; loaded, the record is written at DC28h plus half the distance from
; bosses, and the pattern is unpacked at DAA0h plus twice that distance.
pat_0b:
	ld a,(ix+actor.kind)
	cp 00bh
	ret nz
	ld a,(ultrabox_step)
	cp 002h
	ret c
	call word_abe5
	call word_ab35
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
	call spr_rec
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
e0_row:
	ld hl,sprite_attr+028h
	ld a,0e0h
	jp fill_with
; 8733h. boss_sprites runs and the return is through bank 0E.
spr_0e:
	call boss_sprites
	jp page_a000_0e
; 8739h. DC28h is filled with E0h. Kind 0 returns. A cell mismatch
; returns. The frame words are loaded and the pattern is unpacked at DAA0h.
boss_sprites:
	call boss_sprites_hide
; 873Ch. The same without hiding the DC28h sprites first.
boss_sprites_draw:
	ld a,(ix+actor.kind)
	and a
	ret z
	call actor_cell
	ret nz
	call word_abe5
	call word_ab35
	call de_dc28
	jp de_daa0
; 8751h. Bank 0E calls bank_0e.ultrabox_count and the return is through pair 04.
count_d8_04:
	call page_a000_0e
	call bank_0e.ultrabox_count
	jr back_38
; 8759h. Bank 0E calls bank_0e.ultrabox_jump_back and the return is through pair 04.
turn_a_loop_04:
	call page_a000_0e
	call bank_0e.ultrabox_jump_back
	jr back_38
; 8761h. DE is DC28h. Falls into spr_rec.
de_dc28:
	ld de,sprite_attr+028h
; 8764h. Bank 38 is paged. The record at HL is expanded by 4 into scratch
; and into DE. Two rows store pos_y+draw_dy and pos_x plus the record
; offsets. The return is through pair 04.
spr_rec:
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
rec_row:
	ld a,(ix+actor.pos_y)
	add a,(ix+boss.draw_dy)
	ld c,a
	ld a,(hl)
	add a,a
	ld a,0e0h
	jr z,rec_y
	ld a,(hl)
	add a,c
rec_y:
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
	djnz rec_row
back_38:
	jp page_pair_04
; 87C1h. Bank 38 is paged. The kind word at ABE5h is the base. Frame
; below 80h adds twice the frame. A higher frame uses ACDDh plus twice
; the frame with bit 7 cleared. That address is left in HL'. The return
; is through pair 04.
word_abe5:
	call page_a000_38
	exx
	ld a,(ix+actor.kind)
	ld hl,bank_38.offsets_abeb-6
	call lookup_word
	ld a,(ix+actor.frame)
	cp 080h
	jr c,abe5_lo
	ld hl,bank_38.offsets_acdd
abe5_lo:
	and 07fh
	add a,a
	call add_hl_a
	exx
	jr back_38
; 87E1h. Bank 38 is paged. Frame below 80h indexes the kind word from
; AB35h. A higher frame indexes AB9Ch. The byte there selects a 4-byte
; record at AB9Fh. HL is that record. The return is through pair 04.
word_ab35:
	call page_a000_38
	ld a,(ix+actor.kind)
	ld hl,bank_38.frames_ab3b-6
	call lookup_word
	ld a,(ix+actor.frame)
	cp 080h
	jr c,ab35_lo
	ld hl,bank_38.bytes_ab9c
ab35_lo:
	and 07fh
	call add_hl_a
	ld a,(hl)
	ld hl,bank_38.recs_ab9f
	add a,a
	add a,a
	call add_hl_a
	jr back_38
; 8807h. DE is DAA0h. Falls into boss_colors.
de_daa0:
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
	ld hl,bank_38.stream_ae23
	jr c,fr_lo
	ld hl,bank_38.stream_ae2c
fr_lo:
	ld a,b
	cp 080h
	jr nc,fr_use
	ld a,(ix+actor.kind)
	ld b,a
	ld hl,bank_38.streams_ace3-2
	call lookup_word
	ld a,b
	cp boss_black_color
	jr z,fr_k3
	cp boss_running_man
	jr z,fr_k4
	cp boss_big_boss
	jr nz,fr_use
	ld a,(ix+actor.frame)
	cp 014h
	jr c,fr_use
	ld a,(ix+actor.timer)
	and 003h
	ld hl,bank_38.streams_ade2
	call lookup_word
	jr fr_use
fr_k4:
	ld a,(ix+actor.frame)
	cp 008h
	jr c,fr_use
	ld hl,bank_38.stream_ad6c
	jr fr_use
fr_k3:
	ld a,(ix+actor.frame)
	cp 012h
	jr nz,fr_use
	ld hl,bank_38.stream_ad89
fr_use:
	ld a,(ix+boss.flash)
	ld b,a
	and a
	jr z,fr_unp
	ld a,(ix+actor.kind)
	cp boss_night_sight
	jr z,fr_unp
	ld a,b
	rra
	jr c,fr_unp
	ld a,(ix+actor.kind)
	ld c,018h
	cp 006h
	jr z,fr_c18
	cp boss_big_boss
	jr z,fr_c18
	cp boss_pettrovich
	jr z,fr_c18
	ld c,008h
fr_c18:
	ld a,(ix+actor.hits)
	cp c
	ld hl,bank_38.stream_ae35
	jr nc,fr_unp
	ld hl,bank_38.stream_ae38
fr_unp:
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
; follows. bosses+actor.state below 6 returns. Otherwise a second copy runs and bank_0a.scroll_draw is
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
	ld de,bank_38.stream_aa35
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
	call bank_0a.scroll_draw
	pop af
	dec a
	and 003h
	call bank_0a.scroll_draw
	jp page_pair_04
; 8940h. IX is bosses. Z when the cells match.
boss_cell:
	ld ix,bosses
	jp actor_cell
heli_picture_draw:
	call boss_cell
	ret nz
	ld hl,04800h
	ld de,00000h
	ld bc,03060h
	call hmmm_to_other
; 8957h. Draw grid_a9ed, 6 columns by 0Ch rows, at (30h, 0).
metal_gear_grid:
	ld de,03000h
metal_gear_grid_at:
	call page_a000_38
	ld hl,00303h
	ld (idx0),hl
	ld hl,bank_38.grid_a9ed
	ld bc,00c06h
	call blit_rc
	jp page_pair_04
; 896Fh. C is the row length and B is the row count. Each byte is blitted
; 8 pixels to the right, and each row steps Y by 8.
blit_rc:
	push bc
	push de
	ld b,c
blit_col:
	ld a,(hl)
	call blit8_other
	inc hl
	ld a,d
	add a,008h
	ld d,a
	djnz blit_col
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz blit_rc
	ret
; 8986h. Pager 7, cell0 of 8, and cell1 of 7 are required. bosses must be 1.
; bosses+actor.state clear draws the page-38 block. Any other value returns.
cell_0708:
	ld a,(pager_index)
	cp 007h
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
	jp z,metal_gear_grid_at
	ret
; 89A8h. Bank 06 calls bank_06.metal_gear_walls and the A000 bank is restored.
metal_gear_walls_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.metal_gear_walls
	jr pop_a6
; 89B4h. Bank 06 calls bank_06.metal_gear_ground and the A000 bank is restored.
metal_gear_ground_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.metal_gear_ground
pop_a6:
	pop af
	push af
	jp page_a000
; 89C3h. running_man_place runs. IX is bosses. ultrabox_step set walks four slots. Otherwise
; boss_night_sight or kind 6, or car_phase clear, continues. gfx_id clear walks three slots
; from bosses. gfx_id set runs the one actor at bosses+060h. Kind 0Bh also calls pat_0b.
bosses_step:
	call running_man_place_far
	ld ix,bosses
	ld a,(ultrabox_step)
	and a
	jr nz,walk_4
	ld a,(ix+actor.kind)
	cp 006h
	jr z,k56_go
	cp boss_night_sight
	jr z,k56_go
	ld a,(car_phase)
	and a
	ret nz
k56_go:
	ld a,(gfx_id)
	and a
	ld b,003h
	jr z,walk_n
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
	jr nz,f17_09
	ld (ix+boss.draw_dy),000h
f17_09:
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
	jp vdp_bit
walk_4:
	ld b,004h
walk_n:
	push bc
	call boss_slot_run
	ld a,(ix+actor.kind)
	cp 00bh
	call z,pat_0b
	ld bc,00020h
	add ix,bc
	pop bc
	djnz walk_n
	ret
; 8A4Bh. From state 20h on he is beaten, and boss_end_handlers runs. Below that
; boss_run_handlers does, by kind. Then he is drawn.
boss_run:
	ld a,(player_state)
	cp 00eh
	jr z,st_0e
	ld a,(ix+actor.state)
	sub 020h
	ld hl,boss_end_handlers
	jp nc,dispatch_hl
	ld a,(ix+actor.kind)
	dec a
	ld hl,boss_run_handlers
	call dispatch_hl
	jr kind_tab
st_0e:
	ld a,(ix+actor.state)
	cp 020h
	ret nc
kind_tab:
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
; 8AA3h. Bank 0A calls bank_0a.scroll_actor_run and the return is through pair 04.
metal_gear_run:
	call page_a000_0a
	call bank_0a.scroll_actor_run
	jr back_k
; 8AABh. Bank 0F calls bank_0f.heli_step and the return is through pair 04.
heli_run:
	call page_a000_0f
	call bank_0f.heli_step
	jr back_k
; 8AB3h. Bank 0E calls bank_0e.red_blaster_step and the return is through pair 04.
red_blaster_run:
	call page_a000_0e
	call bank_0e.red_blaster_step
back_k:
	jp page_pair_04
; 8ABCh. Bank 0E calls bank_0e.ultrabox_step_one and the return is through pair 04.
ultrabox_run:
	call page_a000_0e
	call bank_0e.ultrabox_step_one
	jr back_k
; 8AC4h. stub_hl_04 runs and HL is called.
go_7a88:
	call stub_hl_04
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
	jr back_k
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
; unpacks FE00h, and calls boss_mark_beaten, kind_ix_far, and inc_state. snd_stop_sfx runs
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
	jr z,k1_fr
	cp 002h
	jr z,k2_fr
	cp boss_pettrovich
	jr z,k8_fr
	ld (ix+actor.timer),00ch
	ld (ix+actor.frame),080h
	call unpack_fe00
	call kind_ix_far
	call inc_state
	jr fr_86
k2_fr:
	ld (ix+actor.timer),048h
	ld (ix+actor.state),026h
	ret
k1_fr:
	ld (ix+actor.timer),018h
	ld (ix+actor.state),02ah
	call actor_cell
fr_86:
	call snd_stop_sfx
	jp bgm_boss_explosion
k8_fr:
	call join_c14
	ld a,003h
	ld (slide_screens),a
	call warp_reset_04
	ld a,00dh
	ld (op_id),a
	ret
; 8B52h. The timer counts down. While it is set, bits 0 and 1 both clear
; increments the frame, and boss_sprites runs. At 0, boss_burst_on is cleared, DC28h
; is filled with E0h, the timer becomes 18h, and the state increments.
boss_burst:
	dec (ix+actor.timer)
	jr z,t80_z
	ld a,(ix+actor.timer)
	and 003h
	jr nz,t80_nz
	inc (ix+actor.frame)
t80_nz:
	jp boss_sprites
t80_z:
	xor a
	ld (boss_burst_on),a
	call boss_sprites_hide
t18_ld:
	ld (ix+actor.timer),018h
	jp inc_state
; 8B72h. The timer counts down and returns until it hits 0. boss_reward runs
; and DC28h is filled. boss_night_sight, 0Ah, or 6 sets the state to 24h. Any other
; kind reloads the timer with 18h and increments the state.
boss_burst_wait:
	dec (ix+actor.timer)
	ret nz
	call boss_reward
	call boss_sprites_hide
	ld a,(ix+actor.kind)
	cp boss_night_sight
	jr z,st_24
	cp 00ah
	jr z,st_24
	cp 006h
	jr nz,t18_ld
st_24:
	ld (ix+actor.state),024h
	ret
; 8B90h. The kind byte at 8BAAh selects the path. A zero byte calls
; bar_step and sfx_recover, so that kind raises rank. player_health is set
; from player_health_max, and the jump is to 42A2h.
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
	jp bar_04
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
	jr z,scr_cp
	cp 009h
	ld b,002h
	jr z,scr_cp
	inc b
	cp 006h
	jr nz,scr_cp
	inc b
scr_cp:
	ld a,(screen_id)
	cp b
	ret nz
	ld a,001h
	ld (busy),a
; 8BDCh. The state increments.
inc_state:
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
	jr clr_kind
; 8BF1h. The timer counts down and returns until it hits 0. boss_black_color
; drops pin_card2, boss_running_man drops pin_card3, boss_predator drops
; pin_card8, and boss_grey_fox drops pin_cartridge. Any other kind returns.
; sfx_item_drop and pos_m8 run, then the kind is cleared. Clearing
; boss_grey_fox stores boss_big_boss at bosses+040h. Clearing boss_night_sight
; stores boss_pettrovich at bosses+020h.
boss_end_drop:
	dec (ix+actor.timer)
	ret nz
	ld a,(ix+actor.kind)
	cp boss_black_color
	ld c,pin_card2
	jr z,stub_c
	inc c                       ; pin_card3
	cp boss_running_man
	jr z,stub_c
	cp boss_predator
	ld c,pin_card8
	jr z,stub_c
	cp boss_grey_fox
	ld c,pin_cartridge
	ret nz
stub_c:
	call sfx_item_drop
	call pos_m8
clr_kind:
	ld a,(ix+actor.kind)
	ld b,a
	cp boss_grey_fox
	jr nz,k9_clr
	ld a,001h
	ld (big_boss_on),a
	ld a,boss_big_boss
	ld (bosses+040h),a
k9_clr:
	ld a,b
	cp boss_night_sight
	jr nz,k5_clr
	ld a,boss_pettrovich
	ld (bosses+020h),a
k5_clr:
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
	jp e0_row
; 8C4Ah. D is pos_x-8 and E is pos_y-8. The jump is to 7AC0h.
pos_m8:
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
; 8C65h. boss_mark_beaten runs and falls into kind_ix_far.
ff_b14e:
	call boss_mark_beaten
; 8C68h. Bank 06 calls bank_06.boss_story and the A000 bank is restored.
kind_ix_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.boss_story
pop_06:
	pop af
	push af
	jp page_a000
; 8C77h. Bank 06 calls bank_06.running_man_place and the A000 bank is restored.
running_man_place_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.running_man_place
	jr pop_06
; 8C83h. Bank 0A calls AD12h. The timer counts down and returns until it
; hits 0. hdr_a81b_04 runs, the timer becomes 60h, goal is cleared,
; fox_fight_due is set, and the state increments.
metal_gear_blast_1:
	call page_a000_0a
	call bank_0a.blast_step_a
	call page_pair_04
	dec (ix+actor.timer)
	ret nz
	call hdr_a81b_04
	ld (ix+actor.timer),060h
	xor a
	ld (ix+metal_gear.goal),a
	inc a
	ld (fox_fight_due),a
	jp inc_state
; 8CA2h. Bank 0A calls bank_0a.blast_step_b and AE9Ch. While the timer is set, bit 0 of
; it selects the R#7 color. At 0 the color write runs with A clear, snd_stop_sfx
; and bgm_boss_explosion run, the screen turns off, the timer becomes 30h, and the
; state increments.
metal_gear_blast_2:
	call page_a000_0a
	call bank_0a.blast_step_b
	call bank_0a.blast_wipe
	call page_pair_04
	dec (ix+actor.timer)
	jp nz,col_a
	xor a
	call vdp_bit
	call fr_86
	call screen_off
	ld (ix+actor.timer),030h
	jp inc_state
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
	call join_c14
	ld d,000h
	call clear_page
	ld d,001h
	call clear_page
	call discard_start_04
	call redraw_pair04
	call chrome_04
	ld a,001h
	call vdp_bit
	ld a,060h
	ld (pos_y),a
	ld (pos_x),a
	ld a,002h
	ld (dir),a
	call unpack_7762
	call refresh_04
	call strip_in
	call vdp_wait
	ld bc,00600h
	call WRTVDP
	call sfx_catch_fire
	pop ix
	jp screen_on
; 8D40h. The timer counts down. Until it hits 0, bit 0 picks R#7 color
; 0Fh or 07h. At 0, 20h bytes at DC28h are filled with E0h and the state
; increments.
heli_flash:
	dec (ix+actor.timer)
	jr z,t_e0
col_a:
	ld a,(ix+actor.timer)
vdp_bit:
	rra
	ld bc,00f07h
	jr c,vdp_wr
	ld b,c
vdp_wr:
	jp WRTVDP
t_e0:
	ld bc,0001fh
	call e0_row
	jp inc_state
; 8D5Bh. boss_burst_on is cleared, FA00h is unpacked, bank 06 calls bank_06.heli_debris_start, and
; the timer reload runs.
heli_explode:
	xor a
	ld (boss_burst_on),a
	call unpack_fa00
	call page_a000_06
	call bank_06.heli_debris_start
	call page_pair_04
	jp t18_ld
; 8D6Eh. Bank 06 calls B31Dh. Carry returns. Otherwise boss_mark_beaten runs and
; the kind is cleared.
heli_debris:
	call page_a000_06
	call bank_06.heli_debris_run
	call page_pair_04
	ret c
; 8D78h. kind_ix_far runs and the kind is cleared.
join_c14:
	call kind_ix_far
	jp clr_kind
; 8D7Eh. Bank 08 loads the kind word, then bit_1a, mask_03, and split_12
; run. goal becomes 3 and the state increments. The return is through
; pair 04.
seq_08:
	call page_a000_08
	call word_b050
	call bit_1a
	call mask_03
	call split_12
	call page_pair_04
	ld a,003h
	ld (ix+guard.route_pos),a
st_inc:
	inc (ix+actor.state)
	ret
; 8D99h. The pager word at B050h is the list. route selects the word
; returned in HL.
word_b050:
	ld a,(pager_index)
	ld hl,bank_08.seq_pager_tab
	call lookup_word
	ld a,(ix+guard.route)
	jp lookup_word
; 8DA8h. Bank 08 calls bank_08.dark_screen_draw and the return is through pair 04.
dark_screen_draw_08:
	call page_a000_08
	call bank_08.dark_screen_draw
	jr back_08
; 8DB0h. Bank 08 loads the kind word. route_pos selects the byte. A byte
; of FFh clears route_pos. Bit 7 set takes the frame path. Otherwise bit_1a,
; mask_03, and split_12 run, route_pos increases by 3, and the state becomes
; 1. The return is through pair 04.
seq_0f:
	call page_a000_08
	call word_b050
	ld d,h
	ld e,l
	ld a,(ix+guard.route_pos)
	call lookup_byte
	inc a
	call z,clr_0f
	ld a,(hl)
	rla
	jr c,bit7_fr
	call bit_1a
	call mask_03
	call split_12
	ld a,(ix+guard.route_pos)
	add a,003h
	ld (ix+guard.route_pos),a
	ld (ix+actor.state),001h
back_08:
	jp page_pair_04
; 8DDEh. route_pos is cleared and HL is exchanged with DE.
clr_0f:
	ld (ix+guard.route_pos),000h
	ex de,hl
	ret
bit7_fr:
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
	jp nz,st_inc
	ld (ix+actor.timer),020h
	ld a,(ix+guard.bag_trip)
	inc (ix+guard.bag_trip)
	rra
	ld a,010h
	jr nc,st_13
	ld a,013h
st_13:
	ld (ix+actor.state),a
	ret
; 8E19h. pause is 1 when bit 6 of the byte at HL is set.
bit_1a:
	ld a,(hl)
	rla
	rla
	ld a,000h
	jr nc,f1a_st
	inc a
f1a_st:
	ld (ix+guard.pause),a
	ret
; 8E25h. guard_walk_08 runs and the return is through pair 04.
guard_walk_04:
	call guard_walk_08
	jr back_08
; 8E2Ah. guard_walk_08 runs. The return goes through banks 1-3 and pair 04,
; then through bank 0E.
guard_walk_0e:
	call guard_walk_08
	call after_123_pair_04
	jp page_a000_0e
; 8E33h. A is the low 2 bits of the byte at HL, and HL steps. Falls into
; guard_walk_08.
mask_03:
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
load_dpos:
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
	jr c,mv_st
	inc a
mv_st:
	ld (ix+actor.move),a
	ret
; 8E65h. The byte at HL is split into nibbles. goal_cell0 is the high
; nibble and goal_cell1 is the low nibble. The next byte is stored at
; goal.
split_12:
	ld a,(hl)
	call split_nib
	ld (ix+guard.goal_cell0),e
	ld (ix+guard.goal_cell1),d
	inc hl
	ld a,(hl)
	ld (ix+guard.goal),a
	ret
; 8E75h. E is the high nibble of A and D is the low nibble.
split_nib:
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
; 8E82h. A cell match with goal_cell0 and goal_cell1 compares the axis chosen
; by move bit 0 with goal. Bit 7 of that delta clear negates both values
; first. Carry means the adjusted position is below the adjusted limit. A mismatch,
; or a miss, calls B88Fh and returns with carry clear.
cell_step:
	ld a,(ix+actor.cell0)
	cp (ix+guard.goal_cell0)
	jr nz,step_b8
	ld a,(ix+actor.cell1)
	cp (ix+guard.goal_cell1)
	jr nz,step_b8
	ld a,(ix+actor.move)
	rra
	ld a,(ix+actor.pos_y)
	ld b,(ix+actor.dpos0)
	jr c,cell_step_skip
	ld a,(ix+actor.pos_x)
	ld b,(ix+actor.dpos1)
cell_step_skip:
	ld c,(ix+guard.goal)
	rl b
	jr c,step_cp
	neg
	sub 040h
	ld b,a
	ld a,c
	neg
	sub 040h
	ld c,a
	ld a,b
step_cp:
	cp c
	ret c
step_b8:
	call bank_b88f
	or a
	ret
; 8EBEh. Bank 06 calls bank_06.guard_reel and the A000 bank is restored.
guard_reel_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.guard_reel
pop_b5:
	pop af
	push af
	jp page_a000
; 8ECDh. Bank 06 calls bank_06.guard_reel_tick and the A000 bank is restored.
guard_reel_tick_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.guard_reel_tick
	jr pop_b5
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
; 8F16h. B9DCh returning carry returns. State 8 calls guard_reel_tick. State 9
; restores the saved bytes. Any other state selects one of four handlers.
state_go:
	call save_b9dc
	ret c
	ld a,(ix+actor.state)
	cp 008h
	jp z,guard_reel_tick_far
	cp 009h
	jp z,guard_dazed
	call dispatch_a          ; word table follows

jt_8f2a_start:
	defw wait_go
	defw frame_bit
	defw timer_2
	defw reload_mv
jt_8f2a_end:
; 8F32h. wait counts down and returns until it hits 0. The direction
; bits are resolved, guard_walk runs, and the timer becomes the low nibble from
; 4256h plus 8. The state increments.
wait_go:
	ld a,(ix+actor.wait)
	and a
	jr z,wait_z
	dec (ix+actor.wait)
	ret nz
wait_z:
	call side_bits
	call axis_3c
	and b
	call low_bit
	call guard_walk_08
	call rand_byte
	and 00fh
	add a,008h
	ld (ix+actor.timer),a
	jp st_inc
; 8F56h. 90C8h runs. The frame's low two bits, taken after a rotate,
; select a bit. That bit set in C, or the timer hitting 0, saves move,
; clears it, sets the timer to 4, and increments the state. While the timer
; is set and the bit is clear, B is 4 and 9022h runs.
frame_bit:
	call probe_4
	ld a,(ix+actor.frame)
	rrca
	and 003h
	ld b,001h
	jr z,bit_b
	dec a
	ld b,002h
	jr z,bit_b
	dec a
	ld b,004h
	jr z,bit_b
	dec a
	ld b,008h
bit_b:
	ld a,b
	and c
	jr nz,bit_hit
	dec (ix+actor.timer)
	jr nz,bit_miss
bit_hit:
	call pick_bit
	push af
	call flip_move
	pop af
	call guard_walk_08
	ld (ix+actor.timer),004h
	ld a,(ix+actor.move)
	ld (ix+guard.route_move),a
	ld (ix+actor.move),000h
	jp st_inc
bit_miss:
	ld b,004h
	jp fr_inc
; 8F9Ah. Move bit 0 negates the dpos0 word. Any other move negates the dpos1 word. A is restored to the move and BA36h runs.
flip_move:
	ld a,(ix+actor.move)
	ld b,a
	rra
	jr nc,neg_y
	call neg_dpos0
	jr ba_go
neg_y:
	call neg_dpos1
ba_go:
	ld a,b
	jp add_dxy_bc
; 8FADh. State 2. The timer counts down and returns until it hits 0.
; guard_fire fires the shot, the timer becomes 2, and the state increments.
timer_2:
	dec (ix+actor.timer)
	ret nz
	call guard_fire
	ld (ix+actor.timer),002h
	jp st_inc
; 8FBBh. The timer counts down and returns until it hits 0. The new timer is rand_byte masked with 1Fh, with bit 4 set. route_move is copied to move and the state becomes 1.
reload_mv:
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
; 8FD4h. probe_4, side_bits, and axis_3c run. The first of bits 0..3 whose side bit is set and whose probe bit is clear is returned. If none match, rand_byte picks the first or second clear probe bit.
pick_bit:
	call probe_4
	call side_bits
	call axis_3c
	and b
	ld d,a
	ld e,c
	ld hl,00400h
bit_lp:
	xor a
	rr e
	rla
	rr d
	jr nc,bit_nx
	and a
	jr nz,bit_nx
	ld a,l
	ret
bit_nx:
	dec h
	inc l
	jr nz,bit_lp
	call rand_byte
	and 001h
	inc a
	ld d,a
	ld a,c
	ld b,003h
	ld e,000h
bit_sk:
	rra
	jr c,bit_c
	dec d
	jr z,bit_e
bit_c:
	inc e
	djnz bit_sk
bit_e:
	ld a,e
	ret
; 900Bh. speed of 0, 1, or 2 uses a limit of 4, 3, or 2. Any other value uses 1 when the kind is kind_guard_green, and returns otherwise. pace increments and returns below the limit. At the limit it is cleared and the frame bit toggles.
pace_fr:
	ld a,(ix+guard.speed)
	and a
	ld b,004h
	jr z,fr_inc
	dec b
	dec a
	jr z,fr_inc
	dec b
	dec a
	jr z,fr_inc
	dec b
	ld a,(ix+actor.kind)
	cp kind_guard_green
	ret nz
fr_inc:
	inc (ix+guard.pace)
	ld a,(ix+guard.pace)
	cp b
	ret c
	ld (ix+guard.pace),000h
; 902Eh. Bit 0 of the frame toggles.
flip_fr:
	ld a,(ix+actor.frame)
	rra
	ccf
	rla
	ld (ix+actor.frame),a
	ret
; 9038h. probe_4 runs. Move bit 0 selects 3, and any other move selects 0Ch. A is that value masked with C.
move_mask:
	call probe_4
	ld a,(ix+actor.move)
	rra
	ld a,003h
	jr c,mask_c
	ld a,00ch
mask_c:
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
low_bit:
	ld bc,00300h
bit_sh:
	rra
	jr c,bit_ix
	inc c
	djnz bit_sh
bit_ix:
	ld a,c
	ret
; 9085h. H is pos_y and L is pos_x.
swap_pos:
	call pos_pair
	ld a,h
	ld h,l
	ld l,a
	ret
; 908Ch. A is 3 when the pos_x distance is below the pos_y distance, and 0Ch otherwise.
axis_3c:
	call swap_pos
; 908Fh. DE is the actor pos_y and pos_x. A is 3 when the pos_x distance is below the pos_y distance, and 0Ch otherwise.
axis_de:
	ld d,(ix+actor.pos_y)
	ld e,(ix+actor.pos_x)
; 9095h. H and L are the distances from D and E. A is 3 when L is below H, and 0Ch otherwise.
axis_cmp:
	ld a,h
	sub d
	jr nc,ax_y
	neg
ax_y:
	ld h,a
	ld a,l
	sub e
	jr nc,ax_3
	neg
ax_3:
	cp h
	ld a,003h
	ret c
	ld a,00ch
	ret
; 90A9h. Bit 0 of B is set when pos_y is below the actor, and bit 1 when it is not. Bit 2 is set when pos_x is below the actor, and bit 3 when it is not.
side_bits:
	call swap_pos
; 90ACh. H is pos_y and L is pos_x. The side bits are the same as side_bits.
side_de:
	ld d,(ix+actor.pos_y)
	ld e,(ix+actor.pos_x)
; 90B2h. D and E are the actor axes. The side bits are the same as side_bits.
side_hl:
	ld b,000h
	ld a,h
	sub d
	jr nc,sd_lo
	set 0,b
	jr sd_y
sd_lo:
	set 1,b
sd_y:
	ld a,l
	sub e
	jr nc,sd_ge
	set 2,b
	ret
sd_ge:
	set 3,b
	ret
; 90C8h. H is the actor pos_x and L is the actor pos_y. Four offset pairs are tested with try_cell. probe_wide is cleared. IX below bosses uses off_ce, and any other IX uses off_d8. A blocked cell sets one bit of C.
probe_4:
	ld h,(ix+actor.pos_x)
	ld l,(ix+actor.pos_y)
; 90CEh. The same around the point in H (X) and L (Y).
probe_4_hl:
	ld c,000h
	call probe_alt
	push hl
	push ix
	pop hl
	ld de,bosses
	call DCOMPR
	ld de,off_ce
	jr c,pr_de
	ld de,off_d8
pr_de:
	pop hl
	xor a
	ld (probe_wide),a
pr_lp:
	ld b,004h
pr_4:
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
	call try_cell
	pop de
	pop bc
	pop hl
	call c,probe_bit
	djnz pr_4
	or a
	ret
; 9104h. probe_wide clear uses bits 0 and 1. Set uses bits 2 and 3. B of 3 or more sets the first of the pair.
probe_bit:
	ld a,(probe_wide)
	and a
	jr nz,bit_hi
	ld a,b
	cp 003h
	jr c,bit_1
	set 0,c
	ret
bit_1:
	set 1,c
	ret
bit_hi:
	ld a,b
	cp 003h
	jr c,bit_3
	set 2,c
	ret
bit_3:
	set 3,c
	ret
; 9120h. The same four tests as probe_4, with probe_wide set. IX below bosses uses alt_ce, and any other IX uses alt_d8.
probe_alt:
	push hl
	push ix
	pop hl
	ld de,bosses
	call DCOMPR
	ld de,alt_ce
	jr c,alt_de
	ld de,alt_d8
alt_de:
	pop hl
	ld a,001h
	ld (probe_wide),a
	jr pr_lp
; 913Ah. lim0 is saved. Pager 7 and screen 9 force its low byte to 30h. map_blocked runs at HL, and lim0 is restored. Carry means the cell is at or above the limit.
try_cell:
	ld de,(lim0)
	push de
	ld a,(pager_index)
	cp 007h
	jr nz,lim_30
	ld a,(screen_id)
	cp 009h
	jr nz,lim_30
	ld e,030h
lim_30:
	ld (lim0),de
	call map_blocked
	pop de
	ld (lim0),de
	ret
; Four pairs added to actor pos_y then pos_x. IX below bosses uses the first list.
off_ce:
	defb 0f8h, 0fch, 0f8h, 003h, 002h, 0fch, 002h, 003h
off_d8:
	defb 0f6h, 0fch, 0f6h, 003h, 004h, 0fch, 004h, 003h
; Same layout, used when probe_wide is set.
alt_ce:
	defb 0fah, 0f8h, 0feh, 0f8h, 0fah, 007h, 0feh, 007h
alt_d8:
	defb 0fah, 0f5h, 000h, 0f5h, 0fah, 009h, 000h, 009h
; 917Ch. follow_mode of 4 calls set_counts. A pager of 10h or above does too, and so does pager 0Ch. Phase 0 returns. Phase 1 compares the cell with search_cell. Phase 2 retags the actors at CE00h. Any other phase returns when gfx_id is 31h, so the phase_lock the infrared beams stored is not ended while that room is showing, and otherwise jumps to phase_end.
phase_gate:
	ld a,(follow_mode)
	cp 004h
	jp z,set_counts
	ld a,(pager_index)
	cp 010h
	jp nc,set_counts
	cp 00ch
	jr nz,ph_nz
	ld a,(screen_id)
	cp 003h
	jp c,set_counts
	call set_counts
ph_nz:
	ld a,(phase)
	and a
	ret z
	dec a
	jr z,ph_1
	dec a
	jr z,ph_2
	ld a,(gfx_id)
	cp 031h
	ret z
	jp phase_end
ph_2:
	call probe_go
	ret z
	call alert_ends_here_far
	jp z,phase_end
	call force_ph3
	ld ix,actors
	ld bc,01800h
	ld de,00040h
ce_act:
	ld a,(ix+actor.kind)
	and a
	jr z,act_nx
	call save_b9dc
	jr c,act_nx
	call actor_cell
	jr nz,act_nx
	ld a,(ix+actor.kind)
	and 07fh
	cp kind_camera
	jr z,camera_keep
	cp 010h
	jr nc,act_nx
	cp 00ch
	jr z,k_one
	cp 00ah
	jr z,k_st
	sub 002h
	cp 002h
	ld a,001h
	jr nc,k_one
	ld a,002h
k_one:
	ld (ix+actor.state),000h
k_st:
	ld (ix+actor.kind),a
	inc c
act_nx:
	add ix,de
	djnz ce_act
	call spawn_block
	ret c
	call set_counts_c
	ld a,c
	and a
	ret nz
	ld hl,scan_empty
	inc (hl)
	ret
; The alert retag leaves the camera in place and blits its frame into the map.
camera_keep:
	push ix
	push bc
	push de
	call blit_fr_far
	pop de
	pop bc
	pop ix
	jr act_nx
ph_1:
	call probe_go
	ret z
	call alert_ends_here_far
	jp z,phase_end
	ld hl,search_over
	ld a,(hl)
	and a
	jr z,search_cell_check
	ld (hl),000h
	jr phase_end
search_cell_check:
	ld hl,(cell0)
	ld de,(search_cell)
	ld a,h
	sub d
	jr nc,dy_2
	neg
dy_2:
	cp 002h
	jr nc,phase_end
	ld a,l
	sub e
	jr nc,dx_2
	neg
dx_2:
	cp 002h
	ret c
; 924Ch. clear_far runs, phase is cleared, and the jump is to arm_f4.
phase_end:
	call clear_far
	xor a
	ld (phase),a
	jp arm_f4
; 9256h. Pager 4 and screen 6 store 3 at phase when it is below 3.
force_ph3:
	ld a,(pager_index)
	cp 004h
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
	jr pop_flags
; 9278h. B from probe_actors selects the jump. 1 jumps to phase_end, 2 to phase_0ix, and 3 to both_frames. Any other B returns with bit 0 set in A.
; phase_gate takes it in alert phases 1 and 2, so a live boss probe ends the alert. tick_20 in bank 0E passes this address to 09175h.
; Was bdb8_go.
probe_go:
	call call_probe
	ld a,b
	dec b
	jp z,phase_end
	dec b
	jp z,phase_0ix
	dec b
	jp z,both_frames
	or 001h
	ret
; 928Bh. Bank 0F runs probe_actors and the A000 bank is restored. Was call_bdb8.
call_probe:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.probe_actors
pop_af:
	pop af
push_bank:
	push af
	jp page_a000
; 929Ah. Bank 06 calls B55Ah. The flags come back and the A000 bank is restored.
scan_ce_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.guard_on_screen
pop_flags:
	pop bc
	ld a,b
	jr push_bank
; 92A8h. Bank 0F calls bank_0f.limit_b5_set and the A000 bank is restored.
limit_b5_set_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.limit_b5_set
	jr pop_af
; 92B4h. Bank 0F calls BE64h. The flags come back and the A000 bank is restored.
guard_check_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.guard_check
	jr pop_flags
; 92C0h. phase_or_gate_far returning Z jumps to phase_end.
bed7_end:
	call phase_or_gate_far
	ret nz
	jp phase_end
; 92C7h. Bank 0F calls BED7h. The flags come back and the A000 bank is restored.
phase_or_gate_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.phase_or_gate
	jr pop_flags
; 92D3h. Bank 0F calls bank_0f.slot_pick_spot and the A000 bank is restored.
slot_pick_spot_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.slot_pick_spot
	jr pop_af
; 92DFh. Bank 0F calls bank_0f.slot_init and the A000 bank is restored.
slot_init_far:
	ld a,(bank_a000)
	push af
	call page_a000_0f
	call bank_0f.slot_init
	jr pop_af
; 92EBh. HL is kept. scan_ce_far returning carry returns. Otherwise 2 is stored at HL.
store_02:
	push hl
	call scan_ce_far
	pop hl
	ret c
	ld (hl),002h
	ret
; 92F4h. follow_mode of 4 returns. spawn_block returning carry returns. Phase below 2 returns. Phase 2 counts alert_losses and may start phase 1. A higher phase calls scan_ce_far and jumps to phase_end when that returns clear.
phase_up:
	ld a,(follow_mode)
	cp 004h
	ret z
	call spawn_block
	ret c
	ld a,(phase)
	cp 002h
	ret c
	jr z,up_ph2
up_b55:
	call scan_ce_far
	ret c
	jp phase_end
up_ph2:
	call spawn_block
	ret c
	ld a,(pager_index)
	cp 011h
	ret z
	cp 004h
	jr nz,up_cnt
	ld a,(screen_id)
	cp 009h
	jr z,up_b55
up_cnt:
	ld hl,alert_losses
	inc (hl)
	ld a,(hl)
	inc hl
	inc hl
	cp (hl)
	ret c
	call scan_ce_far
	ret c
	ld a,(gfx_id)
	and a
	ld hl,entry_dir
	jr z,up_gfx
	ld hl,room_entry_dir
up_gfx:
	ld a,(entry_dir_kept)
	ld (hl),a
	ld a,01eh
	ld (spawn_delay),a
	ld a,002h
	ld (spawn_left),a
	ld (phase_wait),a
; 934Ch. spawn_tick becomes FFh. guards_here and search_over are cleared, phase becomes 1, and the cell is saved. limit_b5_set_far and show_pair run. anthem_run clear jumps to snd_fade_f7.
to_phase1:
	call spawn_tick_full
	xor a
	ld (guards_here),a
	ld (search_over),a
	inc a
	ld (phase),a
	call limit_b5_set_far
	call save_cell
	call show_pair
	ld a,(anthem_run)
	and a
	ret nz
	jp snd_fade_f7
; 936Bh. The cell0 word is stored at search_cell.
save_cell:
	ld hl,(cell0)
	ld (search_cell),hl
	ret
; 9372h. Only phase 1 continues. search_left of 0 jumps to scan_ce_far. dec_wait returning Z returns. spawn_delay counts down to clear_far. anthem_hold set returns. spawn_tick masked with 3Fh must be 0. car_phase of 1 spawns with C = 3. near_id set spawns with C = 2. gfx_id set uses the cell at room_entry_pos. gfx_id clear uses guard_check_far and the cell at entry_pos. spawn_left counts down, and the chosen axis is aligned to 8 pixels.
spawn_ph:
	ld a,(phase)
	dec a
	ret nz
	ld hl,(search_left)
	ld a,h
	or l
	jp z,up_b55
	call dec_wait
	ret z
	ld hl,spawn_delay
	ld a,(hl)
	and a
	jr z,sp_0
	dec (hl)
	ret nz
	xor a
	ld (guards_here),a
	jp clear_far
sp_0:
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
	jr z,sp_near
	dec a
	ret nz
	ld b,001h
	ld c,003h
	ld de,05460h
	jp spawn_go
sp_near:
	ld a,(near_id)
	and a
	jr z,sp_gfx
	ld b,000h
	ld c,002h
	ld de,0b060h
	jp spawn_go
sp_gfx:
	ld a,(gfx_id)
	and a
	jr z,sp_map
	call entry_door_shut
	jp z,up_b55
	ld de,(room_entry_pos)
	ld a,(room_entry_dir)
	ld b,a
	ld c,001h
	jr sp_dec
sp_map:
	call guard_check_far
	jp c,up_b55
	call entry_door_shut
	jp z,phase_end
	ld hl,(entry_pos)
	call map_blocked
	jp c,up_b55
	ld de,(entry_pos)
	ld a,(entry_dir)
	ld b,a
	ld c,000h
sp_dec:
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
	jr c,sp_ax
	ld b,d
sp_ax:
	push af
	ld a,b
	add a,004h
	and 0f8h
	ld b,a
	pop af
	jr c,sp_e
	ld d,b
	jr sp_sv
sp_e:
	ld e,b
sp_sv:
	call save_cell
	jp spawn_go
; 941Eh. Z when the door Snake came by has shut again. NZ while it is open, or when he
; came by none.
entry_door_shut:
	ld a,(entry_door)
	cp 0ffh
	jp z,ff_nz
	ld hl,door_flags
	call lookup_byte
	and a
	ret
ff_nz:
	or 001h
	ret
; 9431h. The 18h actors at CE00h are walked. Kind 0 and a kind of 10h or above stay. kind_guard_sleep with phase below 2 and a state outside 1..3 has its state cleared. Any other kind with a cell mismatch is cleared.
clear_far:
	push ix
	ld ix,actors
	ld b,018h
far_lp:
	ld a,(ix+actor.kind)
	and a
	jr z,far_nx
	cp 010h
	jr nc,far_nx
	cp kind_guard_sleep
	jr nz,far_k
	ld a,(phase)
	cp 002h
	jr nc,far_nx
	ld a,(ix+actor.state)
	dec a
	cp 003h
	jr c,far_nx
	ld (ix+actor.state),000h
	jr far_nx
far_k:
	call actor_cell
	jr z,far_nx
	ld (ix+actor.kind),000h
far_nx:
	ld de,00040h
	add ix,de
	djnz far_lp
	pop ix
	ret
; 946Fh. The word at search_left counts down. Hitting 0 sets search_over, plays
; sfx_search_end, and returns Z. ph_1 then clears phase.
dec_wait:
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
; 9488h. strip_in runs, phase is cleared, and the frame is drawn on both pages.
both_frames:
	call strip_in
	call phase_0ix
	call draw_frame
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call draw_frame
	pop af
	pop hl
	ld (hl),a
	xor a
	ret
; 94A2h. clear_far runs, phase is cleared, and each actor's move and frame are restored.
phase_0ix:
	call clear_far
	xor a
	ld (phase),a
	push ix
	call restore_mv
	pop ix
	xor a
	ret
; 94B2h. anthem_run clear stores the word from stub_hl_04 at stub_ptr, stores B4h at stub_hold, and calls snd_fade_music. reset_radar stores 5.
arm_f4:
	push ix
	call restore_mv
	ld a,(anthem_run)
	and a
	jr nz,f4_sk
	call stub_hl_04
	ld (stub_ptr),hl
	ld a,0b4h
	ld (stub_hold),a
	call snd_fade_music
f4_sk:
	call reset_radar
	pop ix
	xor a
	ret
; 94D2h. radar_count becomes 5 and the frame whose base is sweep_dir is drawn. The sweep then runs until the count hits 0.
reset_radar:
	ld a,005h
	ld (radar_count),a
	jp frame_e2
; 94DAh. Each actor below kind 10h loses bit 7 of kind. route_frame is copied to the frame and route_move to the move. spawn_blocked is cleared and entry_door becomes FFh. Kinds below 10h in the four D300h slots are cleared, and bank_0c.spawn_ce_go runs under pair 04 and bank 0C.
restore_mv:
	ld ix,actors
	ld b,018h
mv_lp:
	ld a,(ix+actor.kind)
	and a
	jr z,mv_nx
	res 7,(ix+actor.kind)
	ld a,(ix+actor.kind)
	cp 010h
	jr nc,mv_nx
	ld a,(ix+guard.route_frame)
	ld (ix+actor.frame),a
	ld a,(ix+guard.route_move)
	ld (ix+actor.move),a
mv_nx:
	ld de,00040h
	add ix,de
	djnz mv_lp
	xor a
	ld (spawn_blocked),a
	dec a
	ld (entry_door),a
	call clr_d300
	call page_pair_04_0c
	call bank_0c.spawn_ce_go
	jp after_123_pair_04
; 9518h. In each of the four slots at D300h, a kind below 10h is cleared.
clr_d300:
	ld hl,beam_actors
	ld b,004h
low_lp:
	ld a,(hl)
	cp 010h
	jr nc,low_nx
	ld (hl),000h
low_nx:
	ld a,040h
	call add_hl_a
	djnz low_lp
	ret
; 952Ch. helicopter_state set returns. Phase must be 2. sauna_man_room set returns. gfx_id set and a D300h kind in 10h..11h jumps to phase_end. spawn_delay counts down. At 0, clear_far runs. scan_empty of 0 returns after being cleared. A kind in 10h..11h, entry_door_shut returning Z, or elev_shut set jumps to phase_end. Otherwise phase becomes 1.
phase2_tick:
	ld a,(helicopter_state)
	and a
	ret nz
	ld a,(phase)
	cp 002h
	ret nz
	ld a,(sauna_man_room)
	and a
	ret nz
	ld a,(gfx_id)
	and a
	jr z,p2_gfx
	ld a,(beam_actors)
	sub 010h
	cp 002h
	jp c,phase_end
p2_gfx:
	ld hl,spawn_delay
	ld a,(hl)
	and a
	jr z,p2_sp
	dec (hl)
	ret nz
	call clear_far
	ld hl,scan_empty
	ld a,(hl)
	and a
	ld (hl),000h
	ret z
	ld a,(beam_actors)
	sub 010h
	cp 002h
	jp c,phase_end
	call entry_door_shut
	jp z,phase_end
	ld a,(elev_shut)
	and a
	jp nz,phase_end
	jp to_phase1
p2_sp:
	ld a,(anthem_hold)
	and a
	ret nz
	ld a,(story_flags+(story_holly_back>>3))
	and 080h>>(story_holly_back&7)
	ld b,004h
	jr z,p2_b
	dec b
p2_b:
	ld a,(guards_here)
	cp b
	ret nc
	ld hl,spawn_tick
	inc (hl)
	ld a,(hl)
	and 00fh
	ret nz
	call spawn_block
	jp c,spawn_d3
	ld a,(pager_index)
	ld b,a
	cp 011h
	jr c,pg_lo
	ld a,(screen_id)
	and a
	ld de,078b8h
	jp z,spawn_c0
	cp 005h
	jr nz,scr_13
	ld a,(spawn_tick)
	and 010h
	ld de,0be48h
	jr z,scr_e
	ld e,058h
scr_e:
	jp spawn_c0
scr_13:
	cp 013h
	jp nz,g_spawn
	ld a,(car_phase)
	ld c,003h
	cp 001h
	ld de,05460h
	jp z,spawn_go
	ld de,0be70h
	jp spawn_c0
pg_lo:
	ld a,b
	cp 004h
	jr nz,pg_4
	ld a,(screen_id)
	cp 009h
	ld de,020a0h
	jp z,spawn_c0
pg_4:
	call alert_quota_cmp
	ret nc
	ld a,(near_id)
	and a
	jr nz,rnd_de
	ld hl,truck_guards_left
	ld a,(hl)
	and a
	jr z,rnd_de
	dec (hl)
	ld de,(truck_exit_pos)
	jp spawn_c0
rnd_de:
	call rand_byte
	rra
	ld de,0b050h
	jr c,near_c
	ld e,070h
near_c:
	ld a,(near_id)
	and a
	ld c,002h
	jp nz,spawn_go
	ld a,(car_phase)
	inc c
	cp 001h
	ld de,05460h
	jp z,spawn_go
	ret nc
	ld a,(gfx_id)
	and a
	jr z,g_id0
	call scan_ce_far
	ret c
	call any_door_open
	jp nz,phase_end
	ld de,(room_entry_pos)
	push de
	ex de,hl
	call map_blocked
	pop de
	ld c,001h
	ld a,d
	ld d,e
	ld e,a
	jp nc,spawn_go
	jp phase_end
g_id0:
	ld a,(spawn_blocked)
	and a
	jr z,g_44
	call any_door_open
	jp nz,phase_end
g_44:
	ld hl,(entry_pos)
	call map_blocked
	jr c,g_rnd
	ld a,(spawn_blocked)
	and a
	jr nz,g_left
	ld a,(guards_here)
	rra
	jr c,g_rnd
	ld hl,spawn_left
	ld a,(hl)
	and a
	jr z,g_rnd
g_left:
	call entry_door_shut
	jr z,g_rnd
	ld a,(elev_shut)
	and a
	jr nz,g_rnd
	call guard_check_far
	jr c,g_rnd
g_spawn:
	ld hl,spawn_left
	dec (hl)
	dec hl
	ld e,(hl)
	dec hl
	ld d,(hl)
	jp spawn_c0
g_rnd:
	ld a,(spawn_blocked)
	and a
	jp nz,up_b55
	call rand_byte
	and 003h
	ld c,a
	ld b,004h
try_4:
	push bc
	ld a,c
	inc a
	push bc
	call nbr_a
	pop bc
	scf
	jr z,try_c
	ld a,c
	ld hl,dir_tab
	call dispatch_hl
try_c:
	pop bc
	ret nc
	ld a,c
	inc a
	and 003h
	ld c,a
	djnz try_4
	ld a,001h
	ld (spawn_blocked),a
	ret
; 96BAh. gfx_id set returns with carry clear. Pager 10h returns carry. Pager 0Ch returns carry when the screen is below 4. Pager 0Dh returns carry when the screen is 0. Any other pager returns with carry clear.
spawn_block:
	ld a,(gfx_id)
	and a
	ret nz
	ld a,(pager_index)
	cp 010h
	jr z,blk_c
	cp 00ch
	jr z,blk_0c
	cp 00dh
	jr nz,blk_nc
	ld a,(screen_id)
	and a
	jr nz,blk_nc
	jr blk_c
blk_0c:
	ld a,(screen_id)
	cp 004h
	ret nc
blk_c:
	scf
	ret
blk_nc:
	or a
	ret
spawn_d3:
	call slot_pick_spot_far
	jp spawn_c0
; 96E6h. Z when a door of this screen is open.
any_door_open:
	ld hl,doors
	ld b,008h
any_door_next:
	ld a,(hl)
	and a
	jr z,any_door_skip
	inc hl
	ld a,(hl)
	cp 002h
	ret z
	dec hl
any_door_skip:
	ld a,010h
	call add_hl_a
	djnz any_door_next
	or 001h
	ret
; 96FFh. Four cell searches, index in C.
dir_tab:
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
row_sc:
	ld a,(hl)
	cp 081h
	exx
	ld hl,lim0
	jr c,lim_lo
	inc hl
lim_lo:
	cp (hl)
	exx
	jr nc,row_c
	inc c
row_c:
	inc hl
	djnz row_sc
	ld a,c
	cp 002h
	ret c
	call rand_byte
	and 01fh
	cp 017h
	jr c,pick_c
	xor a
pick_c:
	ld c,a
	ld hl,edge_row
	call add_hl_a
	ld b,017h
scan_c:
	call cell_lim
	jr nc,scan_nx
	inc hl
	call cell_lim
	jr c,got_xy
	dec hl
scan_nx:
	inc hl
	inc c
	ld a,c
	cp 017h
	jr c,scan_w
	ld hl,edge_row
	ld c,000h
scan_w:
	djnz scan_c
	scf
	ret
; 9768h. Carry when the byte at HL is below lim0, or below lim1 when the byte is 81h or above.
cell_lim:
	ld a,(hl)
	cp 081h
	exx
	ld hl,lim0
	jr c,lim_c2
	inc hl
lim_c2:
	cp (hl)
	exx
	ret
got_xy:
	ld a,c
	add a,a
	add a,a
	add a,a
	add a,008h
	ld b,a
	ld a,d
	and a
	jr z,got_d
	ld e,b
	jr spawn_c0
got_d:
	ld d,b
; 9784h. C is 0. Falls into the spawn.
spawn_c0:
	ld c,000h
; 9786h. guards_here and alert_guards increment. The first empty kind in the four D300h slots is used. BF0Dh runs and the pattern is unpacked. No empty slot returns with carry clear.
spawn_go:
	ld hl,guards_here
	inc (hl)
	ld hl,alert_guards
	inc (hl)
	ld ix,beam_actors
	ld b,004h
empty_lp:
	ld a,(ix+actor.kind)
	and a
	jr z,empty_ok
	exx
	ld de,00040h
	add ix,de
	exx
	djnz empty_lp
	or a
	ret
empty_ok:
	call slot_init_far
	call pat_08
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
col_byte:
	ld a,(hl)
	ld (de),a
	inc de
	ld a,018h
	call add_hl_a
	djnz col_byte
	ret
; 97FFh. From the right: the last column.
edge_seek_right:
	ld hl,cell_map+017h
	call edge_row_from_column
	ld de,000b8h
	ld a,003h
	jp edge_seek_cell
; 980Dh. Carry when alert_guards is below the next byte.
alert_quota_cmp:
	ld hl,alert_guards
	ld a,(hl)
	inc hl
	cp (hl)
	ret
; 9814h. radar_reset runs and the return is through bank 0E.
page_6f49:
	call radar_reset
	jp page_a000_0e
; 981Ah. blink_phase and blink_wait become 0 and 8. bank_0c.fill_radar_a is fill_radar
; after the page select, so the EE square is painted on vram_page.
; Falls into show_pair.
radar_reset:
	ld hl,00800h
	ld (blink_phase),hl
	ld a,(vram_page)
	ld d,a
	ld a,0ffh
	call page_6000_0c
	call bank_0c.fill_radar_a
	call after_123_pair_04
; 982Fh. The phase text is drawn, bank_0c.paint_corners runs under bank 0C at 6000h, and the return is through banks 1-3 and pair 04.
show_pair:
	call draw_phase
	call phase_gfx
	call page_6000_0c
	call bank_0c.paint_corners
	jp after_123_pair_04
; 983Eh. sweep_dir and sweep_col are cleared. dot_wait becomes 1Ch,
; and the frame is drawn.
frame_e2:
	ld hl,00000h
	ld (sweep_dir),hl
	ld a,01ch
	ld (dot_wait),a
	jp draw_frame
; 984Ch. Three HUD records are copied onto vram_page. Phase is capped at 3 and drawn through BFBFh. Phase 1 continues into search_left_draw.
draw_phase:
	ld hl,hud_0
	call blit_3
	ld a,(phase)
	dec a
	ld hl,hud_1
	jr nz,ph_hl
	ld hl,hud_2
ph_hl:
	call blit_3
	ld a,(phase)
	inc a
	cp 003h
	jr c,ph_cap
	ld a,003h
ph_cap:
	ld de,0e62bh
	call text_bfbf
	ld a,(phase)
	dec a
	jr nz,bar_ph
; 9877h. The search_left word is shifted right 3. The bar is cleared and bank_0f.bcd_div_10 draws that value.
search_left_draw:
	ld hl,(search_left)
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	ld a,l
	jr bar_a
bar_ph:
	ld a,(phase)
	cp 002h
	ret c
	ld a,(player_health)
bar_a:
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
	call bank_0f.bcd_div_10
pop_bf:
	jp pop_af
; 98B1h. Bank 0F calls bank_0f.digit_blit with DE and the A000 bank is restored.
text_bfbf:
	ld bc,(bank_8000)
	push bc
	call page_a000_0f
	call bank_0f.digit_blit
	jr pop_bf
; 98BEh. B is 3. Each record at HL supplies D, E, and the source X. L is 70h. The copy is 18h by 8, in color 3 on page 0 and color 7 on any other page.
blit_3:
	ld b,003h
	ld a,(vram_page)
	and a
	ld c,003h
	jr z,blit_n
	ld c,007h
blit_n:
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
	djnz blit_n
	ret
; Three records of D, E, and the source X. blit_3 reads three of them.
hud_0:
	defb 0e0h, 01ch, 000h, 0e0h, 024h, 018h, 0e0h, 02ch, 030h
hud_1:
	defb 0c8h, 033h, 048h, 0c8h, 03bh, 060h, 0c8h, 043h, 078h
hud_2:
	defb 0c8h, 033h, 090h, 0c8h, 03bh, 0a8h, 0c8h, 043h, 078h
; 98FBh. Phase 1 uses A242h. Any other phase uses A2A6h. bank_0c.expand_bits runs, two 14h-row spans are cleared, and the return is through banks 1-3 and pair 04.
phase_gfx:
	call page_6000_0c
	call page_a000_38
	ld a,(phase)
	dec a
	ld hl,bank_38.gfx_a242
	jr z,gfx_a2
	dec a
	ld hl,bank_38.gfx_a2a6
gfx_a2:
	ld bc,06407h
	call bank_0c.expand_bits
	ld de,0ea00h
	ld hl,00fe6h
	call vram_rows
	ld de,0eac8h
	ld hl,019f0h
	call vram_rows
	jp after_123_pair_04
; 9929h. Page 0 uses X 0. Any other page uses X 80h. 14h rows of 0Ah zero bytes are written at DE, and DE steps by 80h.
vram_rows:
	ld a,(vram_page)
	and a
	ld bc,00000h
	jr z,row_80
	ld b,080h
row_80:
	add hl,bc
	ex de,hl
	ld b,014h
row_wr:
	push bc
	xor a
	ld bc,0000ah
	call vram_write
	ld a,080h
	call add_de_a
	pop bc
	djnz row_wr
	ret
; 9949h. Bank 0E calls raise_alert and the A000 bank is restored.
raise_alert_far:
	ld a,(bank_a000)
	push af
	call page_a000_0e
	call bank_0e.raise_alert
	jr pop_0e
; 9955h. Bank 0E enters alert_tail and the A000 bank is restored.
; go_8e jumps here after paging pair 04.
call_alert_tail:
	ld a,(bank_a000)
	push af
	call page_a000_0e
	call bank_0e.alert_tail
	jr pop_0e
; 9961h. spawn_tick becomes FFh.
spawn_tick_full:
	ld a,0ffh
	ld (spawn_tick),a
	ret
; 9967h. Bank 0E calls bank_0e.walk_ce and the A000 bank is restored.
walk_ce_far:
	ld a,(bank_a000)
	push af
	call page_a000_0e
	call bank_0e.walk_ce
pop_0e:
	pop af
	push af
	jp page_a000
; 9976h. Bank 0E calls bank_0e.blit_fr and the A000 bank is restored.
blit_fr_far:
	ld a,(bank_a000)
	push af
	call page_a000_0e
	call bank_0e.blit_fr
	jr pop_0e
; 9982h. noise_wait clear returns. It counts down and returns until it hits 0. Phase of 2 or more returns. The player position is stored at noise_y, and each actor at CE00h other than kind_mask_z3f or kind_mask_z3f_2 may be held.
noise_tick:
	ld hl,noise_wait
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ret nz
	ld a,(phase)
	cp 002h
	ret nc
	call pos_pair
	ex de,hl
	ld hl,noise_y
	ld (hl),e
	inc hl
	ld (hl),d
	ld ix,actors
	ld b,018h
hold_lp:
	ld a,(ix+actor.kind)
	and a
	jr z,hold_nx
	cp kind_mask_z3f
	jr z,hold_nx
	cp kind_mask_z3f_2
	jr z,hold_nx
	call save_b9dc
	push bc
	call nc,hold_kind
	pop bc
hold_nx:
	ld de,00040h
	add ix,de
	djnz hold_lp
	ret
; 99BEh. kind_guard_green with a cell match, speed below 5, and state 1 saves the state and sets it to 4. kind_guard_sleep with a cell match and state 0 sets the state to 1. A kind below 0Ch with a cell match, shake clear, and state below 6 or equal to 21h saves the state, position, frame bits, and move. Phase 0 uses state 0Ah, and any other phase uses 6.
hold_kind:
	ld a,(ix+actor.kind)
	cp kind_guard_green
	jp z,k3_hold
	cp kind_guard_sleep
	jp z,k0a_hold
	cp 00ch
	ret nc
	call actor_cell
	ret nz
	ld a,(ix+guard.shake)
	and a
	ret nz
	ld a,(ix+actor.state)
	cp 021h
	jr z,st_ok
	cp 006h
	ret nc
st_ok:
	ld (ix+actor.saved_state),a
	ld a,(phase)
	and a
	ld a,00ah
	jr z,st_a
	ld a,006h
st_a:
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
	jr hold_jp
k3_hold:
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
hold_jp:
	jp notice_show
k0a_hold:
	call actor_cell
	ret nz
	ld a,(ix+actor.state)
	and a
	ret nz
	ld (ix+actor.state),001h
	jr hold_jp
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
; 9A59h. HL is swapped with the noise_y word. side_hl, axis_cmp, and low_bit run. Bank 06 calls bank_06.look_point and the A000 bank is restored. H and L come back from that call.
look_point_next:
	ex de,hl
	push de
	ld hl,(noise_y)
	ld a,h
	ld h,l
	ld l,a
	push hl
	call side_hl
	pop hl
	pop de
	push de
	call axis_cmp
	and b
	call low_bit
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
	call add_dxy_bc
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
	jr pop_a06
; 9AB5h. Bank 06 calls bank_06.heli_round_new and the A000 bank is restored.
heli_round_new_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.heli_round_new
pop_a06:
	pop af
	push af
	jp page_a000
; 9AC4h. Bank 06 calls bank_06.enemy_shot_step and the A000 bank is restored.
enemy_shot_step_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.enemy_shot_step
	jr pop_a06
; 9AD0h. Bank 06 calls bank_06.gun_offset and the A000 bank is restored.
gun_offset_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.gun_offset
	jr pop_a06
; 9ADCh. Bank 06 calls bank_06.enemy_shot_draw and the A000 bank is restored.
enemy_shot_draw_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.enemy_shot_draw
	jr pop_a06
; 9AE8h. Bank 06 calls bank_06.predator_gun_offset and the A000 bank is restored.
predator_gun_offset_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.predator_gun_offset
	jr pop_a06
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
; 9B19h. Predator's round, at aim_y and aim_x.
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
	call pos_pair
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
	call keep_a000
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
; 9C6Ch. scratch+8 must be 4. The sector byte_fr returns is compared with the
; aim_ang sector. A match returns that sector with bit 0 set. A mismatch
; returns 0.
guard_shot_ahead:
	ld a,(scratch+8)
	cp 004h
	ret nz
	call bank_b842
	push af
	call div_20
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
	call col_3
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
	jp pop_a06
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
; 9CD5h. Bank 0C at 6000h calls 74BCh. The return is through bank 01.
box_tick_04:
	call page_6000_0c
	call bank_0c.box_tick
	jr box_back_04
; 9CDDh. Bank 0C at 6000h calls 74CBh. The return is through bank 01.
box_run_01:
	call page_6000_0c
	call bank_0c.box_run
box_back_04:
	jp page_6000_01
; 9CE6h. Bank 0C at 6000h calls 758Dh. The return is through bank 01.
box_new_04:
	call page_6000_0c
	call bank_0c.box_new
	jr box_back_04
; 9CEEh. B is 08h and C is 20h. box_on becomes 1, bank_0c.box_set runs under bank 0C, and the return is through bank 01.
bc_0820:
	ld bc,00820h
bc_go:
	ld a,001h
	ld (box_on),a
	call page_6000_0c
	call bank_0c.box_set
	jr box_back_04
; 9CFEh. B is 83h and C is 18h. The call is the same as bc_0820.
bc_8318:
	ld bc,08318h
	jr bc_go
; 9D03h. B is 84h and C is 18h. notice_step calls this when phase is 0.
; The mark opens as 84h and box_tick then counts C4h down from 18h.
bc_8418:
	ld bc,08418h
	jr bc_go
; 9D08h. B is 05h and C is 20h. The call is the same as bc_0820.
bc_0520:
	ld bc,00520h
	jr bc_go
; 9D0Dh. B is 06h and C is 20h. The call is the same as bc_0820.
bc_0620:
	ld bc,00620h
	jr bc_go
; 9D12h. actor_cell returning NZ returns. Otherwise B is 07h and C is 30h, and the call is the same as bc_0820.
cell_0730:
	call actor_cell
	ret nz
	ld bc,00730h
	jr bc_go
; 9D1Bh. B is 82h and C is 20h. The call is the same as bc_0820.
bc_8220:
	ld bc,08220h
	jr bc_go
; 9D20h. B is 09h and C is 18h. The call is the same as bc_0820.
bc_0918:
	ld bc,00918h
	jr bc_go
; 9D25h. B is 8Bh and C is 20h. The call is the same as bc_0820.
bc_8b20:
	ld bc,08b20h
	jr bc_go
; 9D2Ah. B is 0Ah and C is 30h. The call is the same as bc_0820.
bc_0a30:
	ld bc,00a30h
	jr bc_go
; 9D2Fh. B is 8Ch and C is 30h. The call is the same as bc_0820.
bc_8c30:
	ld bc,08c30h
	jr bc_go
; 9D34h. B is 8Dh and C is 30h. The call is the same as bc_0820.
bc_8d30:
	ld bc,08d30h
	jr bc_go
; 9D39h. Kind bit 7 jumps to guard_turn_tick. Phase 0 calls laser_guard_owl and dispatches the state. Phase 1 jumps to st_hi. Any other phase with a state below 15h jumps to state_go, and a higher state takes the laser_guard_owl dispatch.
kind_go:
	ld a,(ix+actor.kind)
	rla
	jp c,guard_turn_tick
	ld a,(phase)
	and a
	jr z,st_lo
	cp 001h
	jp z,st_hi
	ld a,(ix+actor.state)
	cp 015h
	jp c,state_go
st_lo:
	call laser_guard_owl
	ld a,(ix+actor.state)
	call dispatch_a          ; word table follows

jt_9d5c_start:
	defw seq_08
	defw chase
	defw freeze_1a
	defw blink
	defw seq_0f
	defw blink_4
	defw x_30
	defw y_90
	defw guard_reel_tick_far
	defw guard_dazed
	defw aim_26
	defw hold_26
	defw walk_26
	defw walk_28
	defw pace_26
	defw restore_sv
	defw bag_door_open
	defw arm_bag
	defw bag_door_shut
	defw drop_bag
	defw state_4w
	defw y_70
	defw y_48
	defw x_b0
	defw y_50
	defw x_b0b
	defw y_b0
	defw x_18
	defw state_9d25
	defw y_98
	defw x_2a
	defw y_aa
	defw laser_guard_switch_off
	defw timer_9e
	defw natasha_in_toilet
	defw natasha_door_again
	defw natasha_comes_out
	defw arm_0520
	defw wait_kept
	defw guard_in_toilet
	defw guard_out_of_toilet
	defw state_20
jt_9d5c_end:
; 9DB0h. HL is look1_y and look1_x. The jump is to aim_go.
aim_26:
	ld h,(ix+guard.look1_y)
	ld l,(ix+guard.look1_x)
	jp aim_go
; 9DB9h. mouse_noticed of 1 becomes 2 and the return is Z. Any other value returns NZ.
mouse_claim:
	ld hl,mouse_noticed
	ld a,(hl)
	dec a
	ret nz
	ld (hl),002h
	ret
; 9DC2h. mouse_claim returning Z sets the state to 0Eh and aims at the saved position. NZ uses look1_y and look1_x. A carry from that compare runs pace_fr. Otherwise look2_y and look2_x go through aim_go and the return is carry.
hold_26:
	call mouse_claim
	jr nz,hold_d
	ld (ix+actor.state),00eh
	jp aim_sv
hold_d:
	ld d,(ix+guard.look1_y)
	ld e,(ix+guard.look1_x)
	call cmp_axis
	jr nc,hold_alt
	call pace_fr
	or a
	ret
hold_alt:
	ld h,(ix+guard.look2_y)
	ld l,(ix+guard.look2_x)
	call aim_go
	scf
	ret
; 9DE9h. Move bit 0 compares D with pos_y. Any other move compares E with pos_x. dpos bit 7 clear returns carry when the position is below the saved byte. Bit 7 set swaps the pair first, so carry means the saved byte is below the position.
cmp_axis:
	ld a,(ix+actor.move)
	rra
	ld b,(ix+actor.dpos0)
	ld a,(ix+actor.pos_y)
	jr c,ax_1
	ld b,(ix+actor.dpos1)
	ld a,(ix+actor.pos_x)
	ld d,e
ax_1:
	rl b
	jr nc,ax_ge
	ld e,a
	ld a,d
	ld d,e
ax_ge:
	cp d
	ret
; 9E05h. mouse_claim returning Z sets the state to 0Dh when phase is 0, and to 1 otherwise. NZ uses look2_y and look2_x. Carry runs pace_fr. Otherwise the move is cleared, the timer becomes 7Fh, and the state increments.
walk_26:
	call mouse_claim
	jr nz,mv_clr
	ld a,(phase)
	and a
	ld a,00dh
	jr z,st_ph
	ld a,001h
st_ph:
	ld (ix+actor.state),a
	jp aim_ld
mv_clr:
	ld d,(ix+guard.look2_y)
	ld e,(ix+guard.look2_x)
	call cmp_axis
	jp c,pace_fr
	ld (ix+actor.move),000h
	ld (ix+actor.timer),07fh
	jp state_up
; 9E31h. mouse_claim returning Z aims through look1_y and look1_x. NZ counts the timer down. At 0 it aims the same way. A timer whose low nibble is 0 calls guard_turn_step_04.
walk_28:
	call mouse_claim
	jr z,aim_ld
	dec (ix+actor.timer)
	jr nz,tmr_0f
aim_ld:
	ld h,(ix+guard.look1_y)
	ld l,(ix+guard.look1_x)
; 9E41h. side_de, axis_de, and low_bit pick a bit. guard_walk_04 runs with that bit and the state increments.
aim_go:
	call side_de
	call axis_de
	and b
	call low_bit
	call guard_walk_04
	jp state_up
tmr_0f:
	ld a,(ix+actor.timer)
	and 00fh
	ret nz
	jp guard_turn_step_04
; 9E5Ah. look1_y and look1_x are compared with the position. Carry runs pace_fr. Otherwise the saved position goes through aim_go.
pace_26:
	ld d,(ix+guard.look1_y)
	ld e,(ix+guard.look1_x)
	call cmp_axis
	jp c,pace_fr
aim_sv:
	ld h,(ix+actor.saved0)
	ld l,(ix+actor.saved1)
	jp aim_go
; 9E6Fh. The saved position is compared with the actor. Carry runs pace_fr. Otherwise kept_dir goes through guard_walk_04, and pos_y, pos_x, state, and move are restored from the saved copies.
restore_sv:
	ld d,(ix+actor.saved0)
	ld e,(ix+actor.saved1)
	call cmp_axis
	jp c,pace_fr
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
; 9E9Ah. bc_0520 runs, wait becomes 20h, and the state increments.
arm_0520:
	call bc_0520
	ld (ix+actor.wait),020h
	jp state_up
; 9EA4h. wait counts down. Until it hits 0, a wait whose low 2 bits are 0 calls guard_fire. At 0, kept_move and kept_state are restored and bc_0620 runs.
wait_kept:
	dec (ix+actor.wait)
	jr z,kept_on
	ld a,(ix+actor.wait)
	and 003h
	ret nz
	jp guard_fire
kept_on:
	ld a,(ix+actor.kept_move)
	ld (ix+actor.move),a
	ld a,(ix+actor.kept_state)
	ld (ix+actor.state),a
	jp bc_0620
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
	jr z,cell_18
cell_z:
	call actor_cell
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	jp nz,state_4
	push bc
	call drop_2e
	pop bc
	jr st4_jp
cell_18:
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	call actor_cell
	call z,pat_08
st4_jp:
	jp state_4
; 9EFDh. Puts the guard outside, before the men's toilet.
guard_out_of_toilet:
	ld (ix+guard.place),000h
	ld (ix+actor.pos_y),068h
	ld (ix+actor.pos_x),030h
	ld (ix+actor.frame),002h
	ld bc,00109h
	ld a,(gfx_id)
	cp 018h
	jr z,cell_z
	and a
	jr z,cell_18
	ld (ix+actor.cell0),b
	ld (ix+actor.cell1),c
	jr st4_jp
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
	jr c,bit_on
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.state),c
	ld a,(gfx_id)
	cp 018h
	jr z,scr_z
	ld a,(screen_id)
	cp 004h
	jr z,door_opens_itself
	xor a
	ret
scr_z:
	ld a,(screen_id)
	and a
	jr z,door_opens_itself
	ret
bit_on:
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
	jr nc,bit_on
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),008h
	ld (ix+actor.state),c
	call actor_cell
	jr nz,z_ret
	ld a,(hl)
	cp d
	jr nz,z_ret
door_opens_itself:
	ld a,009h
	call add_hl_a
	ld (hl),001h
z_ret:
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
	call z,drop_2e
	jp state_up
; 9FC0h. Frees the first four of sprite_slots.
drop_2e:
	ld a,(ix+actor.sprite_slots)
	call free_slot
	ld a,(ix+actor.sprite_slots+1)
	call free_slot
	ld a,(ix+actor.sprite_slots+2)
	call free_slot
	ld a,(ix+actor.sprite_slots+3)
; 9FD5h. A is a 1-based index. The byte at actor_flags plus that index minus 1 is cleared, and the byte at DC28h plus 4 times that index becomes E0h.
free_slot:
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
	jp nz,state_up
	ld (hl),001h
	jp state_up		; the high byte is the first byte of bank 5

; --- bank 5 @ A000h ---

; A001h. She is back outside, and no card opens the door.
natasha_comes_out:
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (natasha_away),a
	call actor_cell
	jr nz,natasha_out_done
	call pat_08
	ld a,0ffh
	ld (doors+010h+door.card),a
natasha_out_done:
	jp state_4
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
	jr nz,st_1c
	ld (ix+actor.frame),000h
	ld a,029h
st_1c:
	ld (ix+actor.state),a
	ret
; A062h. The timer counts down. bc_8b20 runs, guard_walk_04 runs with A of 3, and the state increments.
state_9d25:
	dec (ix+actor.timer)
	ret nz
	call bc_8b20
	ld a,003h
	call guard_walk_04
	jp state_up
; A071h. The timer counts down, becomes 10h, the state becomes 20h, and bc_8b20 runs.
state_20:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),010h
	ld (ix+actor.state),020h
	jp bc_8b20
; A080h. B is 98h. y_lim returning carry calls pace_fr. Otherwise A is 0 and guard_walk_04 runs.
y_98:
	ld b,098h
	call y_lim
	ret c
	xor a
	jp guard_walk_04
; A08Ah. pos_x below B returns carry after pace_fr. Otherwise the state increments and the return is carry clear.
y_lim:
	ld a,(ix+actor.pos_x)
	cp b
	jr c,y_lo
	call state_up
	or a
	ret
y_lo:
	call pace_fr
	scf
	ret
; A09Ah. pos_y below 2Ah calls guard_walk_04 with A of 3 and increments the state. Otherwise pace_fr runs.
x_2a:
	ld a,(ix+actor.pos_y)
	cp 02ah
	jp nc,pace_fr
	ld a,003h
	call guard_walk_04
	jp state_up
; A0AAh. B is AAh. y_lim returning carry returns. Otherwise the frame and the move are cleared and the timer becomes 10h.
y_aa:
	ld b,0aah
	call y_lim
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
	jr nc,ca_8
	ld a,008h
	ld (area_music),a
	call run_stub_04
ca_8:
	call sfx_switch
	jp state_up
; A0DBh. The timer increments and the jump is to the low-nibble test in walk_28.
timer_9e:
	inc (ix+actor.timer)
	jp tmr_0f
; A0E1h. pace_fr runs. pos_y below 30h sets the state through B of 2 and C of 7. Otherwise it returns.
x_30:
	call pace_fr
	ld a,(ix+actor.pos_y)
	cp 030h
	ret nc
	jr bc_27
k2_nc:
	and a
	ret
; A0EEh. beret_trail of 2 returns carry clear. The kind must be 2 and actor_cell must return Z. dpos0 set uses B of 0 and C of 6. Otherwise B is 2 and C is 7. guard_walk_04 runs with B, the state becomes C, and the return is carry.
kind2_go:
	ld a,(beret_trail)
	cp 002h
	jr z,k2_nc
	ld a,(ix+actor.kind)
	cp 002h
	jr nz,k2_nc
	call actor_cell
	jr nz,k2_nc
	ld a,(ix+actor.dpos0)
	and a
	ld bc,00006h
	jr nz,set_st
bc_27:
	ld bc,00207h
set_st:
	ld a,b
	push bc
	call guard_walk_04
	pop bc
	ld (ix+actor.state),c
	scf
	ret
; A118h. pace_fr runs. cell1 must be 5 and pos_x must be below 90h. The state is set through B of 0 and C of 1Bh.
y_90:
	call pace_fr
	call bank_b88f
	ld a,(ix+actor.cell1)
	cp 005h
	ret nz
	ld a,(ix+actor.pos_x)
	cp 090h
	ret nc
	ld bc,0001bh
	jr set_st
; A12Fh. pace_fr runs. pos_y below 18h clears the kind, sets beret_trail to 1 and beret_trail_left to 40h, then calls ix_2e and bank_ba17.
x_18:
	call pace_fr
	ld a,(ix+actor.pos_y)
	cp 018h
	ret nc
	xor a
	ld (ix+actor.kind),a
	inc a
	ld (beret_trail),a
	ld a,040h
	ld (beret_trail_left),a
	call ix_2e
	jp bank_ba17
; A14Bh. pace_fr runs. pos_x below 70h sets the state to 17h and the frame to 2, then guard_walk_04 runs with A of 1.
y_70:
	call pace_fr
	ld a,(ix+actor.pos_x)
	cp 070h
	ret nc
	ld (ix+actor.state),017h
; A158h. The frame becomes 2 and guard_walk_04 runs with A of 1.
fr_02:
	ld (ix+actor.frame),002h
	ld a,001h
	jp guard_walk_04
; A161h. pace_fr runs. pos_x below 48h clears the state, the frame, and the move, stores 1 at dark_3f_00, and sets wait to 8. actor_cell returning Z calls sfx_switch and dark_screen_draw_08.
y_48:
	call pace_fr
	ld a,(ix+actor.pos_x)
	cp 048h
	ret nc
	ld hl,dark_3f_00
clr_ca:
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
	jp dark_screen_draw_08
; A188h. pace_fr runs. pos_y at or above B0h sets the state to 16h, the frame to 4, and calls guard_walk_04 with A of 2.
x_b0:
	ld de,01604h
	ld c,002h
x_hi:
	call pace_fr
	ld a,(ix+actor.pos_y)
	cp 0b0h
	ret c
	ld (ix+actor.state),d
	ld (ix+actor.frame),e
	ld a,c
	jp guard_walk_04
; A1A0h. pace_fr runs. pos_y at or above B0h sets the state to 1Ah, the frame to 6, and calls guard_walk_04 with A of 3.
x_b0b:
	ld de,01a06h
	ld c,003h
	jr x_hi
; A1A7h. pace_fr runs. pos_x below 50h sets the frame to 2, calls guard_walk_04 with A of 1, and increments the state.
y_50:
	call pace_fr
	ld a,(ix+actor.pos_x)
	cp 050h
	ret nc
	call fr_02
	jp state_up
; A1B6h. pace_fr runs. pos_x at or above B0h clears the state, the frame, and the move, stores 1 at dark_3f_10, and takes the same tail as y_48.
y_b0:
	call pace_fr
	ld a,(ix+actor.pos_x)
	cp 0b0h
	ret c
	ld hl,dark_3f_10
	jp clr_ca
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
	jp state_up
; A1E5h. The timer counts down. 40h bytes at bag_slot are cleared, kind_trash_bag and hits of FFh are stored, and pat_08 runs. The timer becomes 8 and the state increments. Was fill_d2c0.
arm_bag:
	dec (ix+actor.timer)
	ret nz
	ld hl,bag_slot
	ld bc,0003fh
	call fill_byte
	push ix
	ld ix,bag_slot
	ld (ix+actor.kind),kind_trash_bag
	ld (ix+actor.hits),0ffh
	call pat_08
	pop ix
	ld (ix+actor.timer),008h
	jp state_up
; A20Ch. Shuts that door behind him: state, open_now and flag cleared, and the picture
; of a shut door copied over it.
bag_door_shut:
	dec (ix+actor.timer)
	ret nz
	call state_4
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
	jr nz,page_c
	xor a
page_c:
	jp hmmm
; A236h. The timer counts down. At 0 the state becomes 4.
state_4w:
	dec (ix+actor.timer)
	ret nz
; A23Ah. The state becomes 4.
state_4:
	ld (ix+actor.state),004h
	ret
; A23Fh. bag_slot has its kind cleared and drop_13 runs. The state then increments. Was drop_d2.
drop_bag:
	push ix
	ld ix,bag_slot
	ld (ix+actor.kind),000h
	call drop_13
	pop ix
	jr state_up
; A250h. kind2_go returning carry returns. natasha_at_toilet or guard_at_toilet returning Z returns. cell_step returning carry increments the state. Otherwise pace_fr runs.
chase:
	call kind2_go
	ret c
	call natasha_at_toilet
	ret z
	call guard_at_toilet
	ret z
	call cell_step
	jp c,state_up
	jp pace_fr
; A265h. pause clear sets the state to 4. Otherwise the frame without bit 0 is saved in kept_frame, the move is cleared, the timer becomes 80h, and the state increments.
freeze_1a:
	ld a,(ix+guard.pause)
	and a
	jr z,blink_4_skip
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+guard.kept_frame),a
	ld (ix+actor.move),000h
	ld (ix+actor.timer),080h
; A27Bh. The state increments.
state_up:
	inc (ix+actor.state)
	ret
; A27Fh. frame_t returning Z increments the state.
blink:
	call frame_t
	jr z,state_up
	ret
; A285h. The timer counts down and returns Z at 0. Bit 4 clear uses an offset of 0. Bit 4 set and bit 5 clear uses 8. Both set uses 9. kept_frame without bit 0 plus that offset is stored in the frame, and the return is NZ.
frame_t:
	dec (ix+actor.timer)
	ret z
	ld b,000h
	bit 4,(ix+actor.timer)
	jr z,frame_t_skip
	ld b,008h
	bit 5,(ix+actor.timer)
	jr z,frame_t_skip
	inc b
frame_t_skip:
	ld a,(ix+guard.kept_frame)
	and 0feh
	add a,b
	ld (ix+actor.frame),a
	or 001h
	ret
; A2A6h. frame_t returning NZ returns. Z sets the state to 4.
blink_4:
	call frame_t
	ret nz
blink_4_skip:
	jp state_4
; A2ADh. State 25h jumps to arm_0520. State 26h jumps to wait_kept. Any other state dispatches through the word table that follows.
st_hi:
	ld a,(ix+actor.state)
	cp 025h
	jp z,arm_0520
	cp 026h
	jp z,wait_kept
	call dispatch_a          ; word table follows

jt_a2bd_start:
	defw arm_spawn
	defw roam
	defw roam_2
	defw move_z
	defw step_dir
	defw pace_fr
	defw aim_26
	defw black_color_unused
	defw guard_reel_tick_far
	defw guard_dazed
	defw walk_26
	defw turn_1
jt_a2bd_end:
; A2D5h. The state increments. turns and blocked are cleared. gfx_id of 0 uses entry_dir, and any other gfx_id uses room_entry_dir. That value minus 1 is stored in heading and passed to guard_walk_04. The timer is rand_byte masked with 3Fh or 1Fh, plus 20h or 18h, from bit 4 of IX.
arm_spawn:
	call state_up
	xor a
	ld (ix+hunter.turns),a
	ld (ix+guard.blocked),a
	ld a,(gfx_id)
	and a
	ld a,(entry_dir)
	jr z,id_0
	ld a,(room_entry_dir)
id_0:
	dec a
id_st:
	ld (ix+guard.heading),a
	call guard_walk_04
	push ix
	pop hl
	ld a,l
	and 010h
	ld bc,03f20h
	jr z,t_mask
	ld bc,01f18h
t_mask:
	call rand_byte
	and b
	add a,c
	ld (ix+actor.timer),a
	ret
; A309h. search_over set jumps to roam_on. Inside the edge_mv window, with move_mask returning Z and span_y not blocked, the timer counts down through pace_fr. At 0, turns increments. Its low 2 bits clear the move and set the timer to C0h. Otherwise heading bit 1 is toggled and ix_bit supplies bit 0. Outside that window, flip_move runs and the same turns test either waits or picks span_x or span_y.
roam:
	ld a,(search_over)
	and a
	jr nz,roam_on
	call edge_mv
	jr nc,mv_go
	call move_mask
	jr nz,mv_go
	call slot_near
	jr c,mv_go
	dec (ix+actor.timer)
	jp nz,pace_fr
	inc (ix+hunter.turns)
	ld a,(ix+hunter.turns)
	and 003h
	jr z,mv_c0
tog_1d:
	ld a,(ix+guard.heading)
	xor 002h
	and 002h
	ld b,a
	call ix_bit
	and 001h
	or b
	jr id_st
mv_go:
	call flip_move
	inc (ix+hunter.turns)
	ld a,(ix+hunter.turns)
	and 003h
	jr z,mv_c0
	ld a,(ix+guard.heading)
	cp 002h
	jr nc,sp_x
	call span_y
	jr id_st
sp_x:
	call span_x
	jr id_st
mv_c0:
	ld (ix+actor.move),000h
	ld (ix+actor.timer),0c0h
	jp state_up
; A367h. bc_8220 runs, the state becomes 3, and guard_walk_04 runs with the low 2 bits of 4256h.
roam_on:
	call bc_8220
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
	jr nc,y_30
	xor a
y_30:
	ld l,a
	ld a,(ix+actor.pos_x)
	sub 030h
	ld h,000h
	jr c,box_hl
	ld h,068h
	cp h
	jr nc,box_hl
	ld h,a
box_hl:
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
slot_near:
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
	jr nc,d_pos_y
	neg
d_pos_y:
	cp 010h
	ret nc
	inc hl
	inc hl
	inc de
	inc de
	ld a,(de)
	sub (hl)
	jr nc,d_pos_x
	neg
d_pos_x:
	cp 00ch
	ret
; A3EAh. A is bit 4 of the low byte of IX, moved into bit 0.
ix_bit:
	push ix
	pop hl
	ld a,l
	rrca
	rrca
	rrca
	rrca
	ret
; A3F3h. Eight-pixel steps up and down from pos_x are counted until the cell is blocked. Four or more open cells returns 2 or 3 from which side is longer. Fewer than 4 toggles bit 0 of heading.
span_y:
	ld c,008h
	call step_y
	push bc
	ld c,0f8h
	call step_y
	ld a,b
	ld d,b
	pop bc
	add a,b
	cp 004h
	jr c,tog_0
	ld a,d
	cp b
	ld a,002h
	ret nc
	ld a,003h
	ret
tog_0:
	ld a,(ix+guard.heading)
	rra
	ccf
	rla
	ret
; A415h. The step in C is added to pos_y. B counts cells until one is blocked or the coordinate reaches C0h.
step_x:
	ld d,001h
	jr step_hl
; A419h. The step in C is added to pos_x. B counts cells until one is blocked or the coordinate reaches C0h.
step_y:
	ld d,000h
step_hl:
	ld h,(ix+actor.pos_x)
	ld a,(ix+actor.pos_y)
	sub 006h
	ld l,a
	ld b,000h
step_lp:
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
	jr nz,step_l
	ld a,h
	add a,c
	ld h,a
	jr step_c0
step_l:
	ld a,l
	add a,c
	ld l,a
step_c0:
	cp 0c0h
	ret nc
	inc b
	jr step_lp
; A442h. Eight-pixel steps left and right from pos_y are counted until the cell is blocked. Four or more open cells returns 0 or 1 from which side is longer. Fewer than 4 toggles bit 0 of heading.
span_x:
	ld c,008h
	call step_x
	push bc
	ld c,0f8h
	call step_x
	ld a,b
	ld d,b
	pop bc
	add a,b
	cp 004h
	jr c,tog_0
	ld a,d
	cp b
	ld a,000h
	ret nc
	ld a,001h
	ret
; A45Dh. Move bit 0 returns carry when pos_y is in B0h..BFh. Otherwise dpos1 bit 7 set uses that window on pos_x, and bit 7 clear returns carry when pos_x is below B4h.
edge_mv:
	ld a,(ix+actor.move)
	rra
	ld bc,010b0h
	ld a,(ix+actor.pos_y)
	jr c,win_cp
	ld a,(ix+actor.dpos1)
	rla
	ld a,(ix+actor.pos_x)
	ld bc,000b4h
	jr nc,win_cp
	ld bc,010b0h
win_cp:
	sub b
	cp c
	ret
; A47Bh. search_over set jumps to roam_on. The timer counts down. A timer whose low nibble is 0 calls guard_turn_step_04. At 0 the state becomes 1 and heading is toggled.
roam_2:
	ld a,(search_over)
	and a
	jp nz,roam_on
	dec (ix+actor.timer)
	jr z,st_one
	ld a,(ix+actor.timer)
	and 00fh
	ret nz
	jp guard_turn_step_04
; A490h. The timer counts down. Until it hits 0 the jump is to the low-nibble test in walk_28. At 0 the state becomes 1 and heading is toggled.
turn_1:
	dec (ix+actor.timer)
	jp nz,tmr_0f
st_one:
	ld (ix+actor.state),001h
	jp tog_1d
; A49Dh. move_mask returning Z runs pace_fr. Otherwise the state increments and heading is replaced from the byte table.
move_z:
	call move_mask
	jp z,pace_fr
	call state_up
	jp byte_lo
; A4A9h. Move bit 0 uses dpos0 to pick heading of 0 or 1. Any other move uses dpos1 to pick 2 or 3. The scan table probes five cells. A hit in the forward mask steps by 8 until the cell is blocked or the coordinate reaches C0h, then heading is replaced from the byte table. Otherwise blocked counts up to 5, or to 3 when the pager is 0Ah and cell0 is below 4, and then pace_fr runs.
step_dir:
	ld a,(ix+actor.move)
	rra
	jr nc,dir_1
	ld a,(ix+actor.dpos0)
	rla
	ld a,000h
	ld de,00101h
	jr c,dir_a
	inc a
	ld de,01002h
	jr dir_a
dir_1:
	ld a,(ix+actor.dpos1)
	rla
	ld a,002h
	ld de,00104h
	jr c,dir_a
	inc a
	ld de,01008h
dir_a:
	push de
	ld (ix+guard.heading),a
	ld hl,scan_tab
	call dispatch_hl
	pop de
	ld a,c
	and 00eh
	jr nz,dir_e
	ld a,c
	and d
	jr nz,dir_d
dir_e:
	push de
	call probe_4
	pop de
	ld a,e
	and c
	jp z,pace_fr
	xor a
	ld (ix+guard.blocked),a
	jp byte_lo
dir_d:
	inc (ix+guard.blocked)
	ld a,(pager_index)
	cp 00ah
	ld b,005h
	jr nz,dir_lim
	ld a,(cell0)
	cp 004h
	jr nc,dir_lim
	ld b,003h
dir_lim:
	ld a,(ix+guard.blocked)
	cp b
	jp nc,pace_fr
	ld h,(ix+actor.pos_x)
	ld l,(ix+actor.pos_y)
	ld a,(ix+actor.move)
	rra
	jr nc,y_walk
	ld a,(ix+actor.dpos0)
	rla
	ld b,008h
	jr nc,x_walk
	ld b,0f8h
x_walk:
	ld a,l
	cp 0c0h
	jp nc,state_up
	push hl
	push bc
	ld a,h
	sub 004h
	ld h,a
	call map_blocked
	pop bc
	pop hl
	jr c,byte_hi
	push hl
	push bc
	ld a,h
	add a,003h
	ld h,a
	call map_blocked
	pop bc
	pop hl
	jr c,byte_hi
	ld a,l
	add a,b
	ld l,a
	jr x_walk
y_walk:
	ld a,(ix+actor.dpos1)
	rla
	ld b,008h
	jr nc,y_st
	ld b,0f8h
y_st:
	ld a,h
	cp 0c0h
	jp nc,state_up
	push hl
	push bc
	dec l
	call map_blocked
	pop bc
	pop hl
	jr c,byte_hi
	push hl
	push bc
	ld a,l
	sub 004h
	ld l,a
	call map_blocked
	pop bc
	pop hl
	jr c,byte_hi
	ld a,h
	add a,b
	ld h,a
	jr y_st
byte_hi:
	ld hl,byte_2
	jr byte_a
byte_lo:
	ld hl,byte_tab
byte_a:
	ld a,(ix+guard.heading)
	call lookup_byte
	ld (ix+guard.heading),a
	push af
	call probe_4
	pop af
	ld b,a
	inc b
	ld a,c
bit_n:
	rra
	djnz bit_n
	jr c,byte_lo
	ld a,(ix+guard.heading)
	jp guard_walk_04
; Four five-cell probes. heading picks the step and the mask.
scan_tab:
	defw scan_06
	defw scan_f3
	defw scan_60
	defw scan_64
; A5A3h. DE is 0006h and BC is 0BEEh.
scan_06:
	ld de,00006h
	ld bc,00beeh
scan_hl:
	ld a,(ix+actor.pos_y)
	add a,c
	ld l,a
	ld a,(ix+actor.pos_x)
	add a,b
	ld h,a
	ld bc,00500h
scan_5:
	push hl
	push de
	push bc
	call map_blocked
scan_bit:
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
	djnz scan_5
	ret
; A5CAh. DE is 0006h and BC is 0F3EEh. Five cells are probed.
scan_f3:
	ld de,00006h
	ld bc,0f3eeh
	jr scan_hl
; A5D2h. DE is 0600h and BC is 0F3EEh. Five cells are probed.
scan_60:
	ld de,00600h
	ld bc,0f3eeh
	jr scan_hl
; A5DAh. DE is 0600h and BC is 0F406h. Five cells are probed.
scan_64:
	ld de,00600h
	ld bc,0f406h
	jr scan_hl
; heading picks one byte. byte_2 is the same list shifted by 4.
byte_tab:
	defb 002h, 003h, 001h, 000h
byte_2:
	defb 003h, 002h, 000h, 001h
; A5EAh. hold_d returning carry sets the state to 0Ah.
black_color_unused:
	call hold_d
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
	ld hl,st_tab
	call dispatch_hl
	call move_ld
	ld a,(ix+actor.state)
	cp 006h
	ret c
	jp alert_theme_arm
; State picks one handler.
st_tab:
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
	call pos_pair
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
	call fill_e0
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
; A6F0h. HL is DC60h. 20h bytes there are filled with E0h.
fill_e0:
	ld hl,sprite_attr+060h
e0_hl:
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
fr_a:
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
	jr nz,d0_on
	ld a,(ix+actor.pos_x)
	cp 080h
	jp nc,boss_turn_side
d0_on:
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
	call pos_pair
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
	call st_dpos1
	ex de,hl
	call st_dpos0
	ld a,003h
	ld (ix+actor.move),a
	ret
boss_walk_dirs:
	defw neg_de, clr_de, neg_hl, clr_hl
; A7A4h. DE is negated. HL keeps that word and DE becomes 0.
neg_de:
	call negate_de
; A7A7h. HL keeps DE and DE becomes 0.
clr_de:
	ex de,hl
	ld de,00000h
	ret
; A7ACh. DE is negated and HL becomes 0.
neg_hl:
	call negate_de
; A7AFh. HL becomes 0. DE is unchanged.
clr_hl:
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
d0_nz:
	and a
	jr nz,tick_90
	ld a,(ix+actor.pos_x)
	cp 090h
	jp nc,boss_turn_side
tick_90:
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
	call probe_4
	ld a,(ix+actor.move)
	rra
	ld a,003h
	jr c,msk_3
	ld a,00ch
msk_3:
	and c
	ret z
boss_roam_back:
	ld (ix+actor.timer),000h
	ld (ix+black_color.at_wall),001h
	call neg_both
	ld a,003h
	jp add_dxy_bc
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
; A8B0h. Carry when way D has a wall. C has the bits of probe_4.
boss_way_blocked:
	ld a,d
	rrca
	and 003h
	ld b,a
	inc b
	ld a,c
bit_r:
	rra
	djnz bit_r
	ret
boss_way_back:
	defb 002h, 000h, 006h, 004h
; A8BFh. Turns him left, or right if he goes left already.
boss_turn_side:
	ld a,(ix+actor.frame)
	and 0feh
	cp 004h
	ld a,006h
	jr z,st_46
	ld a,004h
st_46:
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
	call probe_4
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
	jr c,mv_2
	cp 090h
	jr nc,mv_2
	ld a,(ix+actor.pos_x)
	cp 028h
	jr c,mv_1
	cp 098h
	jr nc,mv_1
mv_2:
	ld (ix+actor.move),002h
	ld b,006h
	ld a,(ix+actor.pos_x)
	cp 080h
	jr c,fr_b
	call nc,negate_de
	ld b,004h
fr_b:
	ld (ix+actor.frame),b
	jp st_dpos1
mv_1:
	ld (ix+actor.move),001h
	ld b,002h
	ld a,(ix+actor.pos_y)
	cp 060h
	jr c,fr_b0
	call negate_de
	ld b,000h
fr_b0:
	ld (ix+actor.frame),b
	jp st_dpos0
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
	call cmp_stub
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
	jr c,st_c
	cp 048h
	ld c,048h
	jr c,st_c
	cp 098h
	ld c,0a8h
	jr nc,st_c
	cp 078h
	ret c
	ld a,b
	sub 070h
	cp 010h
	ret nc
st_c:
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
	jr c,b_sc
	inc b
	cp 080h
	jr c,b_sc
	inc b
b_sc:
	ld a,(ix+actor.pos_y)
	ld c,000h
	cp 040h
	jr c,c_sc
	inc c
	cp 080h
	jr c,c_sc
	inc c
c_sc:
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

jt_aa4d_start:
	defw ultrabox_begin
	defw ultrabox_intro_run
	defw ultrabox_watch
	defw ultrabox_beaten
	defw ultrabox_card_wait
	defw ultrabox_card_drop
jt_aa4d_end:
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
	call ff_b14e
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
	jp unpack_8773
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

jt_ab08_start:
	defw ultrabox_intro_1
	defw ultrabox_intro_2
	defw ultrabox_intro_3
	defw ultrabox_intro_4
	defw ultrabox_intro_5
	defw ultrabox_intro_talk
	defw ultrabox_intro_talk_run
	defw ultrabox_all_in
jt_ab08_end:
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
	jp seq_pick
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
	call pos_pair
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
	call count_d8_04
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

jt_abe7_start:
	defw ultrabox_top_may
	defw ultrabox_bottom_may
	defw ultrabox_left_may
	defw ultrabox_right_may
jt_abe7_end:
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
	call c,turn_a_loop_04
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
	call move_ld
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
	jr nz,no_hit
	ld a,d
	sub e
	cp 008h
	ret nc
	ld a,b
	call running_man_go
	scf
	ret
no_hit:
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
	call expand_actor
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
	ld hl,b_inc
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
	jr nz,c0_hit
	cp 008h
	ld b,003h
	ret z
	inc b
	ret
c0_hit:
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
	cp 002h
	ld b,001h
	ret z
b_inc:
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
	call expand_actor
	or a
	ret
; AE6Bh. The same with the edges in DE (top, bottom) and HL (left, right). cell0 grows
; upward.
boss_cross:
	ld a,(ix+actor.pos_y)
	cp d
	jr c,x_lo
	cp e
	jr nc,x_hi2
	ld a,(ix+actor.pos_x)
	cp h
	jr c,y_lo2
	cp l
	ret c
	inc (ix+actor.cell1)
	ld (ix+actor.pos_x),h
	jr boss_crossed
x_lo:
	inc (ix+actor.cell0)
	dec e
	ld (ix+actor.pos_y),e
	jr boss_crossed
x_hi2:
	dec (ix+actor.cell0)
	ld (ix+actor.pos_y),d
	jr boss_crossed
y_lo2:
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
	jr nc,dx_ok
	inc d
	neg
dx_ok:
	ld b,a
	ld a,(ix+actor.pos_x)
	sub (ix+running_man.goal_x)
	jr nc,dy_ok
	inc e
	neg
dy_ok:
	cp b
	jr nc,use_y
	ld a,d
	and a
	ld a,000h
	jr z,running_man_go
	inc a
	jr running_man_go
use_y:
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
	defw d_lo, d_hi, e_lo, e_hi
; AF20h. Carry when D is below 70h.
d_lo:
	ld a,d
	cp 070h
	ret
; AF24h. Carry when D is at or above 70h.
d_hi:
	ld a,d
	cp 070h
	ccf
	ret
; AF29h. Carry when E is below 70h.
e_lo:
	ld a,e
	cp 070h
	ret
; AF2Dh. Carry when E is at or above 70h.
e_hi:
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
	jr nc,dy_abs
	neg
dy_abs:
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
	call cmp_stub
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
	call move_ld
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
	jr nc,st_1d
	inc b
st_1d:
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
	ld (stub_ptr),hl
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
	call seq_pick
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
	jr nz,f16_nz
	ld (ix+boss.can_hit),001h
f16_nz:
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
	call expand_pager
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
	call probe_4
	ld a,c
	and a
	jp nz,boss_turn_any
	ld a,(ix+actor.timer)
	and a
	ret nz
	jp boss_turn
boss_roam_edge_back:
	call neg_both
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
	jr z,y_side
	call nc,h_0
	call c,h_1
y_side:
	ld a,d
	cp b
	jr z,x_side
	call c,h_2
	call nc,h_3
x_side:
	ld a,h
	and a
	ld bc,00300h
	jr z,night_sight_find_put
	inc c
sh_lp:
	rra
	jr c,night_sight_find_put
	inc c
	djnz sh_lp
night_sight_find_put:
	ld (ix+night_sight.side),c
	ret
; B193h. Bit 3 of H is set.
h_3:
	set 3,h
	ret
; B196h. Bit 0 of H is set.
h_0:
	set 0,h
	ret
; B199h. Bit 1 of H is set.
h_1:
	set 1,h
	ret
; B19Ch. Bit 2 of H is set.
h_2:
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
	jr z,y_fr
	cp 003h
	jr c,probe_m
	ld a,(ix+actor.cell0)
	dec a
	ld c,048h
	jr z,x_48
	ld c,068h
x_48:
	ld a,(ix+actor.pos_y)
	sub c
	cp 010h
	jr nc,probe_m
	ld a,(ix+actor.cell1)
	cp 007h
	ld a,006h
	jr z,fr_46c
	ld a,004h
fr_46c:
	ld (ix+actor.frame),a
	jp boss_walk_frame
y_fr:
	cp 003h
	jr nc,probe_m
	ld a,(ix+actor.cell1)
	cp 007h
	ld bc,08c08h
	jr z,y_8c
	ld b,02ch
y_8c:
	ld a,(ix+actor.pos_x)
	sub b
	cp c
	jr nc,probe_m
	ld a,(ix+actor.cell0)
	dec a
	ld a,002h
	jr nz,fr_2z
	xor a
fr_2z:
	ld (ix+actor.frame),a
	jp boss_walk_frame
probe_m:
	ld hl,use_map_copy
	ld (hl),001h
	push hl
	call probe_4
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
	jr nz,msk_c
	ld a,00ch
	ld d,(ix+actor.pos_y)
	ld e,001h
msk_c:
	and c
	ret z
	ld a,d
	cp 060h
	jr nc,fr_e
	inc e
fr_e:
	ld a,e
	dec a
	add a,a
	ld (ix+actor.frame),a
	jp boss_walk_frame
night_sight_cross_y:
	ld a,(ix+actor.dpos0)
	rla
	jr c,x_bf
	dec (ix+actor.cell0)
	ld a,021h
	jr st_x
x_bf:
	inc (ix+actor.cell0)
	ld a,0bfh
st_x:
	ld (ix+actor.pos_y),a
	jr night_sight_crossed
night_sight_cross_x:
	ld a,(ix+actor.dpos1)
	rla
	jr c,y_b6
	inc (ix+actor.cell1)
	ld a,00ah
	jr st_y
y_b6:
	dec (ix+actor.cell1)
	ld a,0b6h
st_y:
	ld (ix+actor.pos_x),a
night_sight_crossed:
	ld (ix+actor.timer),020h
	call expand_pager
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
	call pos_pair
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
	call move_ld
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
	jp expand_pager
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
	call expand_pager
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
	jr c,hit_c
	ld a,00ch
hit_c:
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
	jr z,cell_nz
	dec (ix+predator.rest)
	jr nc_ret
cell_nz:
	call actor_cell
	jr nz,nc_ret
	ld a,(crouched)
	and a
	ret nz
	call pos_pair
	ld a,l
	sub (ix+actor.pos_y)
	jr nc,dx_60
	neg
dx_60:
	cp 060h
	ret nc
	ld a,h
	sub (ix+actor.pos_x)
	jr nc,dy_60
	neg
dy_60:
	cp 060h
	ret
nc_ret:
	or a
	ret
; B49Ch. probe_4 on the map of the screen he is on, which need not be Snake's.
boss_probe_map:
	ld hl,use_map_copy
	ld (hl),001h
	push hl
	call probe_4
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
sh_bit:
	rra
	djnz sh_bit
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
	call pos_pair
	jp c86c3
; B504h. State 5. Shoots at Snake every fourth frame, and turns after him. A hit makes
; him go away for 10h steps.
predator_shoot:
	call actor_cell
	jr nz,predator_hunt_again
	dec (ix+actor.timer)
	jr z,predator_rest
	call predator_near
	jr nc,tmr_20g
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
tmr_20g:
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
	jp move_ld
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
	call clear_c0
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
	call expand_pager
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
bit_rr:
	rr c
	djnz bit_rr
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
	jr nz,scf_ret
	ld a,(ix+actor.frame)
	ld hl,big_boss_sight_ways
	call add_hl_a
	ld b,(hl)
	jp range_z
scf_ret:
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
	jr c,fr_add0
	ld b,000h
fr_add0:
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
	jr nc,fr_addb
	rra
	ld b,008h
	jr nc,fr_addb
	inc b
fr_addb:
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
	call unpack_fe00
	call sfx_explosion
	call big_boss_next
	jp snake_colors_ab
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
	call unpack_fc80
	pop ix
	call probe_4
	call big_boss_burn_way
	ld (ix+actor.move),003h
	ld (ix+actor.frame),014h
	ld (ix+actor.timer),0c0h
	call big_boss_next
	call sfx_catch_fire
	jp bc_0a30
; B84Eh. A way at random with no wall.
big_boss_burn_way:
	call rand_byte
	rrca
	rrca
	and 003h
	ld d,a
d_lp:
	ld b,a
	inc b
	ld a,c
d_rra:
	rra
	djnz d_rra
	jr nc,big_boss_burn_way_put
	ld a,d
	inc a
	and 003h
	ld d,a
	jr d_lp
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
	jr z,y_win
	ld a,(ix+actor.pos_y)
	sub 018h
	cp 0a4h
	jp nc,neg_dpos0
	jr pr_d
y_win:
	ld a,(ix+actor.pos_x)
	sub 00ch
	cp 0a8h
	jp nc,neg_dpos1
pr_d:
	call probe_4
	ld a,(ix+actor.dpos0)
	and a
	jr z,m_03
	rla
	ld a,001h
	jr c,m_0c
	ld a,002h
m_0c:
	ld b,00ch
	jr and_c
m_03:
	ld a,(ix+actor.dpos1)
	rla
	ld a,004h
	jr c,m_8
	ld a,008h
m_8:
	ld b,003h
and_c:
	and c
	jr nz,neg_mv
	ld a,(ix+actor.timer)
	and 01fh
	jr nz,tmr_60
	ld c,b
	call big_boss_burn_way
	jr tmr_60
neg_mv:
	call neg_both
tmr_60:
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 060h
	jp z,bc_8c30
	and a
	ret nz
	call bc_8c30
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
st_jp:
	jp big_boss_next
; B90Ah. State 11h. He lies there.
big_boss_burn_down:
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 020h
	jp z,bc_8d30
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
	jp move_ld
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
	jr z,bc_f
	inc (ix+actor.timer)
	ld a,(ix+actor.timer)
	and 007h
	ld bc,00a07h
	jr z,vdp_jp
bc_f:
	ld bc,00f07h
vdp_jp:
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
	jr z,e220_f
	dec (ix+actor.timer)
	ret nz
	ld de,00f10h
	jp text_box_open
e220_f:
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
	jr z,st_18
	rr b
	ccf
	rl b
st_18:
	ld (ix+grey_fox.facing),b
	ld a,b
	add a,a
	ld (ix+actor.frame),a
	ret
; BA90h. State 0Ah. Walks up to Snake. Close to him he stands and punches.
grey_fox_close_in:
	call grey_fox_when_hit
	ret nz
	call probe_4
	ld a,(ix+actor.dpos0)
	and a
	ld a,003h
	jr nz,msk_d
	ld a,00ch
msk_d:
	and c
	jr nz,grey_fox_toward
	call boss_anim_step
	call grey_fox_gaps
	ld a,(ix+actor.dpos0)
	and a
	ld bc,00c06h
	jr nz,bc_sw
	ex de,hl
	ld bc,0060ch
bc_sw:
	ld a,h
	sub l
	jr nc,gap_h
	neg
gap_h:
	cp b
	jr nc,far_ax
	ld a,d
	sub e
	jr nc,gap_d
	neg
gap_d:
	cp c
	jr c,grey_fox_stand
far_ax:
	call grey_fox_gaps
	ld a,(ix+grey_fox.facing)
	cp 002h
	jr c,sub_e
	ld a,h
	sub l
	jr sub_l
sub_e:
	ld a,d
	sub e
sub_l:
	jr nc,gap_4
	neg
gap_4:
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
	call pos_pair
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
	jr nc,fr_sub8
	srl a
fr_add2:
	add a,002h
	and 003h
	ld b,a
	add a,a
	ld (ix+actor.frame),a
	ld a,b
	jp boss_walk_dir
fr_sub8:
	sub 008h
	jr fr_add2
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
	jr z,tmr_z
	ld a,(ix+actor.timer)
	and 003h
	ret nz
	ld a,(ix+grey_fox.count)
	inc (ix+grey_fox.count)
	rra
	jr nc,grey_fox_throw_punch
	xor a
	jp grey_fox_face
tmr_z:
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
	jr nz,cp_30
	ld b,048h
	ld a,(ix+actor.pos_x)
cp_30:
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
	call hdr_be79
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
	call clear_c0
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
	call snake_colors_ab
	call portrait_clear_04
	ld a,001h
	call portrait_clear_04
	call colors_id_04
	call clear_c0_page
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
	cp 013h
	ret nz
	ld a,(screen_id)
	cp 005h
	ret nz
	call page_6000_0c
	ld hl,00706h
	ld (idx0),hl
	ld hl,bank_0c.ids_16
	ld de,08418h
	call bank_0c.tile_24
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
	ld hl,bank_0c.ids_16+8
	ld bc,00402h
	jp bank_0c.row_4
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
	jp move_ld
pettrovich_states:
	defw petro_doors_off, petro_lie_wait, petro_get_up, petro_walk_start, petro_snake_right, petro_snake_up, petro_talk_2, petro_talk_2_run
	defw petro_mark, petro_call, petro_talk_3, petro_rush, petro_grab, petro_choke, petro_wait_snake, petro_doors_back
	defw petro_fall, petro_cartridge, petro_snake_leaves, petro_last_talk, petro_last_talk_run, petro_over
; BD84h. Pettrovich's scene. Takes the two doors of the screen away, and the trap floor
; with them. busy is set, story_petro_met_again is set, the timer becomes 10h, the frame
; becomes 4, bgm_natasha_dies is compared, and stub_hold becomes B4h.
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
	call cmp_stub
	ld a,0b4h
	ld (stub_hold),a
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
	ld a,017h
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
	call seq_pick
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
	ld a,017h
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
	jr nc,dy_5
	neg
dy_5:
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
	jr nz,dir_add
	ld a,(player_health)
	and a
	call nz,bc_0918
dir_add:
	ld a,(dir)
	ld b,a
	ld hl,petro_choke_spots-2
	call lookup_word
	ex de,hl
	call pos_pair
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
	call stub_hl_04
	call cmp_stub
	call boss_sprites_hide
	call petro_down_draw
	jp petro_next
; BF9Ch. The trap floor goes off again. story_has_cartridge clear returns. Otherwise story_cartridge_scene is set, dir becomes 2, handler 17h is set, and the state increments.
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
	ld a,017h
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
	call cmp_stub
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
; BFEBh. A timer of 0 turns the trap floor on and jumps to ff_b14e. Otherwise it counts down and the jump is to snd_stop_sfx.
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
	jp ff_b14e
