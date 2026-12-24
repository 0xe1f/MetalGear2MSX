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
; 80D5h. Page bank 0E, call bank_0e.near_50, and restore the A000 bank.
bank_b931:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.near_50
; 80E0h. The bank number saved in C is written back to the A000 slot.
rest_bank:
	pop bc
	push af
	ld a,c
	jp page_a000
; 80E6h. Page bank 0E, call bank_0e.wrap_ce, and restore the A000 bank.
bank_b88f:
	ld bc,(bank_a000)
	push bc
	call page_a000_0e
	call bank_0e.wrap_ce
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
	defw bank_08.step_b_run      ; kind_guard_green
	defw kind_go                 ; kind_mask_z3f
	defw kind_go                 ; kind_mask_z3f_2
	defw kind_go                 ; kind_guard_4f16
	defw kind_go                 ; kind_mask_prison
	defw kind_go                 ; kind_guard_4f02
	defw kind_go                 ; kind_guard_4f08
	defw bank_08.kind0a_run      ; kind_guard_sleep
	defw bank_08.desert_guard_run       ; kind_guard_desert
	defw bank_08.hook_state8     ; kind_guard_still
	defw 0                       ; kind_unused_0d
	defw 0                       ; kind_unused_0e
	defw 0                       ; kind_unused_0f
	defw bank_08.seq_actor_run   ; kind_child
	defw bank_08.seq_actor_run   ; kind_child_room
	defw bank_08.hamster_run     ; kind_hamster
	defw bank_08.step_i_run      ; kind_naval_mine
	defw bank_08.patrol_run      ; kind_tank
	defw bank_08.camera_y        ; kind_camera
	defw bank_08.step_c_run      ; kind_pigeon
	defw bank_08.step_c_run      ; kind_pigeon_fast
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
; byte. The stored value is the 1-based index. kind_guard_desert also claims the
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
	cp kind_guard_desert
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
; kind_guard_desert are skipped. field_1b of 2 uses A7h, and any other value uses AFh.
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
	cp kind_guard_desert
	jr z,drop_nx
	ld a,(ix+actor.field_1b)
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
; are cleared. field_19 of 5 returns. Any other value jumps to 7A12h.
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
	ld a,(ix+actor.field_19)
	cp 005h
	ret z
	jp run_stub_04
; 834Ch. DE is IX+2Eh. zero_kind runs. kind_naval_mine marks one byte at naval_mines_gone
; from the slot index. kind_guard_desert with phase set clears desert_guard_room and jumps to
; unpack_intro. Any other kind returns.
drop_13:
	call ix_2e
	ld a,(ix+actor.kind)
	push af
	call zero_kind
	pop af
	cp kind_naval_mine
	jr z,slot_13
	cp kind_guard_desert
	ret nz
	ld a,(phase)
	and a
	ret z
	xor a
	ld (desert_guard_room),a
	jp unpack_intro
slot_13:
	push ix
	pop hl
	ld de,0d200h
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
; with field_19 set returns. edge_id set returns. Phase of 2 or more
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
	cp 008h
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
	ld a,(ix+actor.field_19)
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
; 1. field_11 bit 7 set returns with carry clear. Carry is set when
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
	ld a,(ix+actor.field_11)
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
; is cleared. The kind byte at 8698h selects stub_76 through stub_79.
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
	defw stub_76
	defw stub_77
	defw stub_78
	defw stub_79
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
; or stub_91 for the helicopter.
boss_intro_once:
	ld de,boss_intro_over
flag_once:
	ld a,(de)
	and a
	ret z
	xor a
	ld (de),a
	jp (hl)
; 86DEh. field_11 increments. Bit 0 set returns. Otherwise 902Eh runs and A is 0.
tick_f11:
	ld b,001h
	inc (ix+actor.field_11)
	ld a,(ix+actor.field_11)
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
	jp unpack_fr
; 8728h. 10h bytes at DC28h are filled with E0h.
fill_dc28:
	ld bc,0000fh
e0_row:
	ld hl,sprite_attr+028h
	ld a,0e0h
	jp fill_with
; 8733h. spr_kind runs and the return is through bank 0E.
spr_0e:
	call spr_kind
	jp page_a000_0e
; 8739h. DC28h is filled with E0h. Kind 0 returns. A cell mismatch
; returns. The frame words are loaded and the pattern is unpacked at DAA0h.
spr_kind:
	call fill_dc28
; 873Ch. The same without hiding the DC28h sprites first.
spr_kind_draw:
	ld a,(ix+actor.kind)
	and a
	ret z
	call actor_cell
	ret nz
	call word_abe5
	call word_ab35
	call de_dc28
	jp de_daa0
; 8751h. Bank 0E calls bank_0e.count_d8 and the return is through pair 04.
count_d8_04:
	call page_a000_0e
	call bank_0e.count_d8
	jr back_38
; 8759h. Bank 0E calls bank_0e.turn_a_loop and the return is through pair 04.
turn_a_loop_04:
	call page_a000_0e
	call bank_0e.turn_a_loop
	jr back_38
; 8761h. DE is DC28h. Falls into spr_rec.
de_dc28:
	ld de,sprite_attr+028h
; 8764h. Bank 38 is paged. The record at HL is expanded by 4 into scratch
; and into DE. Two rows store pos_y+field_13 and pos_x plus the record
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
	add a,(ix+actor.field_13)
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
; 8807h. DE is DAA0h. Falls into unpack_fr.
de_daa0:
	ld de,sprite_color+0a0h
; 880Ah. Bank 38 is paged. Frame below 82h uses AE23h, and any higher
; frame uses AE2Ch. Frame below 80h instead uses the kind word at ACE1h.
; kind_mask_z3f with frame at or above 8 uses AD6Ch. kind_guard_green with frame 12h uses
; AD89h. kind_guard_sleep with frame at or above 14h uses the timer low bits at
; ADE2h. field_17 clear, boss_night_sight, or field_17 odd keeps that list. Kind
; byte 6 (kind_guard_4f16, or boss_red_blaster on D800), kind_guard_sleep, or boss_pettrovich compares hits with 18h. Any other kind compares it
; with 8. Below the limit uses AE38h, and at or above it uses AE35h.
; The stream is unpacked at DE. kind_mask_prison with frame 8 also zeros 8 bytes
; at DAA8h and 28h bytes at DAB8h.
unpack_fr:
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
	cp kind_guard_green
	jr z,fr_k3
	cp kind_mask_z3f
	jr z,fr_k4
	cp kind_guard_sleep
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
	ld a,(ix+actor.field_17)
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
	cp kind_guard_sleep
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
	cp kind_mask_prison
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
	call copy_c0_far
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
; 89A8h. Bank 06 calls bank_06.rows_2 and the A000 bank is restored.
rows_2_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.rows_2
	jr pop_a6
; 89B4h. Bank 06 calls bank_06.copy_c0 and the A000 bank is restored.
copy_c0_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.copy_c0
pop_a6:
	pop af
	push af
	jp page_a000
; 89C3h. B1DAh runs. IX is bosses. ultrabox_step set walks four slots. Otherwise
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
; 89ECh. Kind 0 returns. disp_kind runs. field_17 clear returns. It
; counts down. Kind 2 or kind_mask_z3f, while it is still set, jumps to the color
; write with that value. At 0, boss_night_sight returns. Kind 9 clears field_13.
; hits clear returns. Kind 0Bh returns when state-3 is 4 or more.
; Otherwise field_16 is set.
tick_f17:
	ld a,(ix+actor.kind)
	and a
	ret z
	call disp_kind
	ld a,(ix+actor.field_17)
	and a
	ret z
	dec (ix+actor.field_17)
	jr nz,f17_nz
	ld a,(ix+actor.kind)
	ld c,a
	cp boss_night_sight
	ret z
	cp 009h
	jr nz,f17_09
	ld (ix+actor.field_13),000h
f17_09:
	ld a,(ix+actor.hits)
	and a
	ret z
	ld a,c
	cp 00bh
	jr nz,f17_on
	ld a,(ix+actor.state)
	sub 003h
	cp 004h
	ret nc
f17_on:
	ld (ix+actor.field_16),001h
	ret
f17_nz:
	ld a,(ix+actor.kind)
	cp 002h
	jr z,f17_col
	cp kind_mask_z3f
	ret nz
f17_col:
	ld a,(ix+actor.field_17)
	jp vdp_bit
walk_4:
	ld b,004h
walk_n:
	push bc
	call tick_f17
	ld a,(ix+actor.kind)
	cp 00bh
	call z,pat_0b
	ld bc,00020h
	add ix,bc
	pop bc
	djnz walk_n
	ret
; 8A4Bh. Handler 0Eh with state at or above 20h returns. A higher state
; jumps through boss_end_handlers. Otherwise kind-1 jumps through
; boss_run_handlers, and the kind then selects one of the twelve handlers.
disp_kind:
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
	defw spr_kind
	defw spr_kind
	defw boss_no_draw
	defw red_blaster_draw
	defw predator_draw
	defw pettrovich_draw
	defw spr_kind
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
; 8AABh. Bank 0F calls bank_0f.comp_run and the return is through pair 04.
heli_run:
	call page_a000_0f
	call bank_0f.comp_run
	jr back_k
; 8AB3h. Bank 0E calls bank_0e.step_77 and the return is through pair 04.
red_blaster_run:
	call page_a000_0e
	call bank_0e.step_77
back_k:
	jp page_pair_04
; 8ABCh. Bank 0E calls bank_0e.ultrabox_drive and the return is through pair 04.
ultrabox_run:
	call page_a000_0e
	call bank_0e.ultrabox_drive
	jr back_k
; 8AC4h. stub_hl_04 runs and HL is called.
go_7a88:
	call stub_hl_04
	jp (hl)
; 8AC8h. car_phase set returns. Otherwise spr_kind runs.
red_blaster_draw:
	ld a,(car_phase)
	and a
	ret nz
	jp spr_kind
; 8AD0h. Bank 0F calls bank_0f.comp_step and the return is through pair 04.
heli_draw:
	call page_a000_0f
	call bank_0f.comp_step
	jr back_k
boss_end_handlers:
	defw freeze_20               ; state 20h
	defw timer_80                ; state 21h
	defw timer_18                ; state 22h
	defw timer_42                ; state 23h
	defw busy_off                ; state 24h
	defw mark_0a                 ; state 25h
	defw ad12_04                 ; state 26h
	defw adc3_04                 ; state 27h
	defw timer_18                ; state 28h
	defw wipe_play               ; state 29h
	defw timer_vdp               ; state 2Ah
	defw fa00_06                 ; state 2Bh
	defw timer_18                ; state 2Ch
	defw b31d_04                 ; state 2Dh
; 8AF4h. field_0f and move are cleared. boss_burst_on and busy are set. Kind 2
; sets the timer to 48h and the state to 26h. Kind 1 sets the timer to 18h
; and the state to 2Ah. boss_pettrovich stores 3 at slide_screens, calls warp_reset_04, and sets
; op_id to 0Dh. Any other kind sets the timer to 0Ch and the frame to 80h,
; unpacks FE00h, and calls mark_ff, kind_ix_far, and inc_state. stub_05 runs
; and the jump is to bgm_boss_explosion, except for kind 2 and boss_pettrovich.
freeze_20:
	call mark_ff
	xor a
	ld (ix+actor.field_0f),a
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
	call stub_05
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
; increments the frame, and spr_kind runs. At 0, boss_burst_on is cleared, DC28h
; is filled with E0h, the timer becomes 18h, and the state increments.
timer_80:
	dec (ix+actor.timer)
	jr z,t80_z
	ld a,(ix+actor.timer)
	and 003h
	jr nz,t80_nz
	inc (ix+actor.frame)
t80_nz:
	jp spr_kind
t80_z:
	xor a
	ld (boss_burst_on),a
	call fill_dc28
t18_ld:
	ld (ix+actor.timer),018h
	jp inc_state
; 8B72h. The timer counts down and returns until it hits 0. bar_kind runs
; and DC28h is filled. boss_night_sight, 0Ah, or 6 sets the state to 24h. Any other
; kind reloads the timer with 18h and increments the state.
timer_18:
	dec (ix+actor.timer)
	ret nz
	call bar_kind
	call fill_dc28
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
bar_kind:
	ld a,(ix+actor.kind)
	ld hl,boss_no_rank-1
	call lookup_byte
	and a
	jr nz,bar_set
	call bar_step
	call sfx_recover
bar_set:
	ld a,(player_health_max)
	ld (player_health),a
	jp bar_04
; One byte per boss kind, index base 1. 0 raises the rank as well as healing.
boss_no_rank:
	defb 000h,001h,000h,000h,000h,000h,000h,001h,001h,001h,000h
; 8BB6h. busy and field_16 are cleared. kind_guard_sleep compares screen_id
; with 0Ah, kind 9 with 2, kind 6 with 4, and any other kind with 3. A
; match stores 1 at busy. The state increments.
busy_off:
	xor a
	ld (busy),a
	ld (ix+actor.field_16),a
	ld a,(ix+actor.kind)
	cp kind_guard_sleep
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
; 8BE0h. boss_big_boss stores 1 at D529h. Any other kind stores it at D509h.
; The kind is then cleared.
mark_0a:
	ld a,(ix+actor.kind)
	cp boss_big_boss
	ld hl,0d509h
	jr nz,mark_st
	ld hl,0d529h
mark_st:
	ld (hl),001h
	jr clr_kind
; 8BF1h. The timer counts down and returns until it hits 0. boss_black_color
; drops pin_card2, boss_running_man drops pin_card3, boss_predator drops
; pin_card8, and boss_grey_fox drops pin_cartridge. Any other kind returns.
; sfx_item_drop and pos_m8 run, then the kind is cleared. Clearing
; boss_grey_fox stores boss_big_boss at bosses+040h. Clearing boss_night_sight
; stores boss_pettrovich at bosses+020h.
timer_42:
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
mark_ff:
	ld a,(ix+actor.kind)
	ld hl,boss_progress-1
	call add_hl_a
	ld (hl),0ffh
	ret
; 8C65h. mark_ff runs and falls into kind_ix_far.
ff_b14e:
	call mark_ff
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
; hits 0. hdr_a81b_04 runs, the timer becomes 60h, field_0f is cleared,
; fox_fight_due is set, and the state increments.
ad12_04:
	call page_a000_0a
	call bank_0a.blast_step_a
	call page_pair_04
	dec (ix+actor.timer)
	ret nz
	call hdr_a81b_04
	ld (ix+actor.timer),060h
	xor a
	ld (ix+actor.field_0f),a
	inc a
	ld (fox_fight_due),a
	jp inc_state
; 8CA2h. Bank 0A calls bank_0a.blast_step_b and AE9Ch. While the timer is set, bit 0 of
; it selects the R#7 color. At 0 the color write runs with A clear, 6B12h
; and bgm_boss_explosion run, the screen turns off, the timer becomes 30h, and the
; state increments.
adc3_04:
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
; with pos_y and pos_x at 60h and dir 2. stub_64 runs and the screen turns on.
wipe_play:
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
	call stub_64
	pop ix
	jp screen_on
; 8D40h. The timer counts down. Until it hits 0, bit 0 picks R#7 color
; 0Fh or 07h. At 0, 20h bytes at DC28h are filled with E0h and the state
; increments.
timer_vdp:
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
; 8D5Bh. boss_burst_on is cleared, FA00h is unpacked, bank 06 calls bank_06.seed_46, and
; the timer reload runs.
fa00_06:
	xor a
	ld (boss_burst_on),a
	call unpack_fa00
	call page_a000_06
	call bank_06.seed_46
	call page_pair_04
	jp t18_ld
; 8D6Eh. Bank 06 calls B31Dh. Carry returns. Otherwise mark_ff runs and
; the kind is cleared.
b31d_04:
	call page_a000_06
	call bank_06.run_46
	call page_pair_04
	ret c
; 8D78h. kind_ix_far runs and the kind is cleared.
join_c14:
	call kind_ix_far
	jp clr_kind
; 8D7Eh. Bank 08 loads the kind word, then bit_1a, mask_03, and split_12
; run. field_0f becomes 3 and the state increments. The return is through
; pair 04.
seq_08:
	call page_a000_08
	call word_b050
	call bit_1a
	call mask_03
	call split_12
	call page_pair_04
	ld a,003h
	ld (ix+actor.field_0f),a
st_inc:
	inc (ix+actor.state)
	ret
; 8D99h. The pager word at B050h is the list. field_11 selects the word
; returned in HL.
word_b050:
	ld a,(pager_index)
	ld hl,bank_08.seq_pager_tab
	call lookup_word
	ld a,(ix+actor.field_11)
	jp lookup_word
; 8DA8h. Bank 08 calls bank_08.dark_screen_draw and the return is through pair 04.
dark_screen_draw_08:
	call page_a000_08
	call bank_08.dark_screen_draw
	jr back_08
; 8DB0h. Bank 08 loads the kind word. field_0f selects the byte. A byte
; of FFh clears field_0f. Bit 7 set takes the frame path. Otherwise bit_1a,
; mask_03, and split_12 run, field_0f increases by 3, and the state becomes
; 1. The return is through pair 04.
seq_0f:
	call page_a000_08
	call word_b050
	ld d,h
	ld e,l
	ld a,(ix+actor.field_0f)
	call lookup_byte
	inc a
	call z,clr_0f
	ld a,(hl)
	rla
	jr c,bit7_fr
	call bit_1a
	call mask_03
	call split_12
	ld a,(ix+actor.field_0f)
	add a,003h
	ld (ix+actor.field_0f),a
	ld (ix+actor.state),001h
back_08:
	jp page_pair_04
; 8DDEh. field_0f is cleared and HL is exchanged with DE.
clr_0f:
	ld (ix+actor.field_0f),000h
	ex de,hl
	ret
bit7_fr:
	ld a,(hl)
	and 003h
	add a,a
	ld (ix+actor.frame),a
	ld (ix+actor.field_15),a
	call page_pair_04
	ld (ix+actor.move),000h
	ld (ix+actor.timer),080h
	inc (ix+actor.field_0f)
	ld a,(ix+actor.kind)
	cp 006h
	jp nz,st_inc
	ld (ix+actor.timer),020h
	ld a,(ix+actor.field_2d)
	inc (ix+actor.field_2d)
	rra
	ld a,010h
	jr nc,st_13
	ld a,013h
st_13:
	ld (ix+actor.state),a
	ret
; 8E19h. field_1a is 1 when bit 6 of the byte at HL is set.
bit_1a:
	ld a,(hl)
	rla
	rla
	ld a,000h
	jr nc,f1a_st
	inc a
f1a_st:
	ld (ix+actor.field_1a),a
	ret
; 8E25h. anim_ph_08 runs and the return is through pair 04.
anim_ph_pair04:
	call anim_ph_08
	jr back_08
; 8E2Ah. anim_ph_08 runs. The return goes through banks 1-3 and pair 04,
; then through bank 0E.
anim_ph_0e:
	call anim_ph_08
	call after_123_pair_04
	jp page_a000_0e
; 8E33h. A is the low 2 bits of the byte at HL, and HL steps. Falls into
; anim_ph_08.
mask_03:
	ld a,(hl)
	and 003h
	inc hl
; 8E37h. Bank 06 calls bank_06.anim_ph with A, and bank 08 is left mapped.
anim_ph_08:
	call page_a000_06
	call bank_06.anim_ph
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
; 8E65h. The byte at HL is split into nibbles. field_12 is the high
; nibble and field_13 is the low nibble. The next byte is stored at
; field_14.
split_12:
	ld a,(hl)
	call split_nib
	ld (ix+actor.field_12),e
	ld (ix+actor.field_13),d
	inc hl
	ld a,(hl)
	ld (ix+actor.field_14),a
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
; 8E82h. A cell match with field_12 and field_13 compares the axis chosen
; by move bit 0 with field_14. Bit 7 of that delta clear negates both values
; first. Carry means the adjusted position is below the adjusted limit. A mismatch,
; or a miss, calls B88Fh and returns with carry clear.
cell_step:
	ld a,(ix+actor.cell0)
	cp (ix+actor.field_12)
	jr nz,step_b8
	ld a,(ix+actor.cell1)
	cp (ix+actor.field_13)
	jr nz,step_b8
	ld a,(ix+actor.move)
	rra
	ld a,(ix+actor.pos_y)
	ld b,(ix+actor.dpos0)
	jr c,cell_step_skip
	ld a,(ix+actor.pos_x)
	ld b,(ix+actor.dpos1)
cell_step_skip:
	ld c,(ix+actor.field_14)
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
; 8EBEh. Bank 06 calls bank_06.snap_8 and the A000 bank is restored.
snap_8_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.snap_8
pop_b5:
	pop af
	push af
	jp page_a000
; 8ECDh. Bank 06 calls bank_06.tick_w and the A000 bank is restored.
tick_w_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.tick_w
	jr pop_b5
; 8ED9h. kind_guard_desert or kind 0Ch, or a timer that hits 0, restores move, state,
; and frame from the saved bytes. hits becomes 3 and the timer
; becomes 10h. Otherwise, when tick is a multiple of 8, bank 06 calls
; B5E2h and the return is through pair 04.
kept_wait:
	ld a,(ix+actor.kind)
	cp kind_guard_desert
	jr z,kept_ld
	cp 00ch
	jr z,kept_ld
	dec (ix+actor.timer)
	jr z,kept_ld
tick_8:
	ld a,(tick)
	and 007h
	ret nz
	jp cyc_0d_04
kept_ld:
	ld a,(ix+actor.kept_move)
	ld (ix+actor.move),a
	ld a,(ix+actor.kept_state)
	ld (ix+actor.state),a
	ld a,(ix+actor.field_15)
	ld (ix+actor.frame),a
	ld (ix+actor.hits),003h
	ld (ix+actor.timer),010h
	ret
cyc_0d_04:
	call page_a000_06
	call bank_06.cyc_0d
	jp page_pair_04
; 8F16h. B9DCh returning carry returns. State 8 calls B626h. State 9
; restores the saved bytes. Any other state selects one of four handlers.
state_go:
	call save_b9dc
	ret c
	ld a,(ix+actor.state)
	cp 008h
	jp z,tick_w_far
	cp 009h
	jp z,kept_wait
	call dispatch_a          ; word table follows

jt_8f2a_start:
	defw wait_go
	defw frame_bit
	defw timer_2
	defw reload_mv
jt_8f2a_end:
; 8F32h. wait counts down and returns until it hits 0. The direction
; bits are resolved, B592h runs, and the timer becomes the low nibble from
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
	call anim_ph_08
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
	call anim_ph_08
	ld (ix+actor.timer),004h
	ld a,(ix+actor.move)
	ld (ix+actor.field_16),a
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
; open_slot fires the shot, the timer becomes 2, and the state increments.
timer_2:
	dec (ix+actor.timer)
	ret nz
	call open_slot
	ld (ix+actor.timer),002h
	jp st_inc
; 8FBBh. The timer counts down and returns until it hits 0. The new timer is rand_byte masked with 1Fh, with bit 4 set. field_16 is copied to move and the state becomes 1.
reload_mv:
	dec (ix+actor.timer)
	ret nz
	call rand_byte
	and 01fh
	or 010h
	ld (ix+actor.timer),a
	ld a,(ix+actor.field_16)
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
; 900Bh. field_19 of 0, 1, or 2 uses a limit of 4, 3, or 2. Any other value uses 1 when the kind is kind_guard_green, and returns otherwise. field_18 increments and returns below the limit. At the limit it is cleared and the frame bit toggles.
pace_fr:
	ld a,(ix+actor.field_19)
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
	inc (ix+actor.field_18)
	ld a,(ix+actor.field_18)
	cp b
	ret c
	ld (ix+actor.field_18),000h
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
	call ph_hit_far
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
	call ph_hit_far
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
; 926Ch. Bank 06 calls B532h. The flags come back and the A000 bank is restored.
ph_hit_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.ph_hit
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
	call bank_06.scan_ce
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
; 941Eh. entry_door of FFh returns with bit 0 set. Otherwise A is the byte at D580h plus that value, and Z means the byte is 0.
entry_door_shut:
	ld a,(entry_door)
	cp 0ffh
	jp z,ff_nz
	ld hl,0d580h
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
; 94DAh. Each actor below kind 10h loses bit 7 of kind. field_17 is copied to the frame and field_16 to the move. spawn_blocked is cleared and entry_door becomes FFh. Kinds below 10h in the four D300h slots are cleared, and bank_0c.spawn_ce_go runs under pair 04 and bank 0C.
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
	ld a,(ix+actor.field_17)
	ld (ix+actor.frame),a
	ld a,(ix+actor.field_16)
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
; 952Ch. helicopter_state set returns. Phase must be 2. desert_guard_room set returns. gfx_id set and a D300h kind in 10h..11h jumps to phase_end. spawn_delay counts down. At 0, clear_far runs. scan_empty of 0 returns after being cleared. A kind in 10h..11h, entry_door_shut returning Z, or elev_shut set jumps to phase_end. Otherwise phase becomes 1.
phase2_tick:
	ld a,(helicopter_state)
	and a
	ret nz
	ld a,(phase)
	cp 002h
	ret nz
	ld a,(desert_guard_room)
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
	call slot_02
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
	call slot_02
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
; 96E6h. Eight records at D500h, stride 10h. Z when a set record's next byte is 2.
slot_02:
	ld hl,doors
	ld b,008h
s02_lp:
	ld a,(hl)
	and a
	jr z,s02_nx
	inc hl
	ld a,(hl)
	cp 002h
	ret z
	dec hl
s02_nx:
	ld a,010h
	call add_hl_a
	djnz s02_lp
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
; 99BEh. kind_guard_green with a cell match, field_19 below 5, and state 1 saves the state and sets it to 4. kind_guard_sleep with a cell match and state 0 sets the state to 1. A kind below 0Ch with a cell match, field_1f clear, and state below 6 or equal to 21h saves the state, position, frame bits, and move. Phase 0 uses state 0Ah, and any other phase uses 6.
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
	ld a,(ix+actor.field_1f)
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
	ld (ix+actor.field_1e),a
	ld a,(ix+actor.move)
	ld (ix+actor.saved_move),a
	call save_pair
	jr hold_jp
k3_hold:
	call actor_cell
	ret nz
	ld a,(ix+actor.field_19)
	cp 005h
	ret nc
	ld a,(ix+actor.state)
	cp 001h
	ret nz
	ld (ix+actor.saved_state),a
	ld (ix+actor.state),004h
hold_jp:
	jp b1_go
k0a_hold:
	call actor_cell
	ret nz
	ld a,(ix+actor.state)
	and a
	ret nz
	ld (ix+actor.state),001h
	jr hold_jp
; 9A3Ah. saved0 and saved1 take pos_y and pos_x. Two steps through B256h are stored at field_26 and field_28.
save_pair:
	ld l,(ix+actor.pos_x)
	ld h,(ix+actor.pos_y)
	ld (ix+actor.saved0),h
	ld (ix+actor.saved1),l
	call step_b256
	ld (ix+actor.field_26),h
	ld (ix+actor.field_27),l
	call step_b256
	ld (ix+actor.field_28),h
	ld (ix+actor.field_29),l
	ret
; 9A59h. HL is swapped with the noise_y word. side_hl, axis_cmp, and low_bit run. Bank 06 calls bank_06.bound_l and the A000 bank is restored. H and L come back from that call.
step_b256:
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
	call bank_06.bound_l
	pop af
	push af
	jp page_a000
; 9A80h. boss_debris_on set returns. Each of the six slots at enemy_shots with a kind calls A7E9h, BA36h with A = 3, 9C82h, and A979h.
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
	call kind_a_far
	ld a,003h
	call add_dxy_bc
	call box_kind
	call spr_ix_far
enemy_shots_next:
	ld bc,00010h
	add ix,bc
	pop bc
	djnz enemy_shots_loop
	ret
; 9AA9h. Bank 06 calls bank_06.spawn_3 and the A000 bank is restored.
spawn_3_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.spawn_3
	jr pop_a06
; 9AB5h. Bank 06 calls bank_06.spawn_7 and the A000 bank is restored.
spawn_7_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.spawn_7
pop_a06:
	pop af
	push af
	jp page_a000
; 9AC4h. Bank 06 calls bank_06.kind_a and the A000 bank is restored.
kind_a_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.kind_a
	jr pop_a06
; 9AD0h. Bank 06 calls bank_06.word_43 and the A000 bank is restored.
word_43_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.word_43
	jr pop_a06
; 9ADCh. Bank 06 calls bank_06.spr_ix and the A000 bank is restored.
spr_ix_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.spr_ix
	jr pop_a06
; 9AE8h. Bank 06 calls bank_06.word_7 and the A000 bank is restored.
word_7_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.word_7
	jr pop_a06
; 9AF4h. B is 7. The slot is filled from the position already in HL.
b7_go:
	ld b,007h
	jr place_slot
; 9AF8h. B is 3. The player position is loaded and the slot is filled.
b3_go:
	ld b,003h
	jr place_pos
; 9AFCh. B is 1 and the slot is filled. The return is through bank 08.
b1_08:
	call b1_go
	jp page_a000_08
; 9B02h. B is 1. The player position is loaded and the slot is filled.
b1_go:
	ld b,001h
	jr place_pos
; 9B06h. A942h runs. B is 5 and the player position is loaded.
b5_go:
	call word_43_far
	ld b,005h
	jr place_pos
; 9B0Dh. A is compared with 0Ah. A942h runs, HL is stored at shot_offset, and B is 8.
b8_ad:
	cp 00ah
	call word_43_far
	ld (shot_offset),hl
	ld b,008h
	jr place_pos
; 9B19h. B is 8. A95Ah runs, then field_19 and field_18 are stored as the position.
b8_ae:
	ld b,008h
	call word_7_far
	jr f0_hl
; 9B20h. shot_offset becomes 00F0h and B is 6. field_19 and field_18 become the position.
b6_f0:
	ld hl,000f0h
	ld (shot_offset),hl
	ld b,006h
f0_hl:
	ld h,(ix+actor.field_19)
	ld l,(ix+actor.field_18)
	jr place_slot
; 9B30h. shot_offset becomes 00E0h and B is 6. The position already in HL is used.
b6_e0:
	ld bc,000e0h
	ld (shot_offset),bc
	ld b,006h
	jr place_slot
; 9B3Bh. A942h runs. B is 6 and the player position is loaded.
b6_ad:
	call word_43_far
	jr b6_st
; 9B40h. shot_offset becomes 00F0h. B is 6 and the player position is loaded.
b6_k:
	ld a,(ix+actor.kind)
	ld hl,000f0h
	ld (shot_offset),hl
b6_st:
	ld b,006h
	jr place_pos
; 9B4Dh. A942h runs and B is 4. The player position and B are saved. The first empty slot of the six at enemy_shots is used, then an empty byte from actor_flags+10h. Kind 3 steps by 2. The slot is cleared. Kind 3 calls A8E8h and kind 7 calls A924h. A kind below 4 stores the short record. Any other kind adds shot_offset to the actor position.
open_slot:
	call word_43_far
	ld b,004h
place_pos:
	call pos_pair
place_slot:
	ld (scratch+6),hl
	ld a,b
	ld (scratch+8),a
	ld iy,enemy_shots
	ld b,006h
iy_lp:
	ld a,(iy+000h)
	and a
	jr z,iy_free
	ld de,00010h
	add iy,de
	djnz iy_lp
	ret
iy_free:
	ld hl,actor_flags+10h
	ld a,(scratch+8)
	cp 003h
	ld bc,00610h
	ld d,001h
	jr nz,byte_lp
	ld b,003h
	inc d
byte_lp:
	ld a,(hl)
	and a
	jr z,iy_new
	ld a,l
	add a,d
	ld l,a
	ld a,c
	add a,d
	ld c,a
	djnz byte_lp
	ret
iy_new:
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
	jp z,spawn_3_far
	cp 007h
	jp z,spawn_7_far
	cp 004h
	jp c,iy_short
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
	jr z,off_b
	cp 006h
	ld b,0e0h
	jr nz,off_b
	ld b,0c0h
off_b:
	ld a,b
	call keep_a000
	ld (scratch),hl
	ld (scratch+2),de
	call band_4
	pop bc
	pop hl
	ret z
	ld (hl),001h
	ld a,(scratch+8)
	ld (iy+000h),a
	inc (iy+001h)
	ld (iy+00eh),c
	ld bc,(scratch+4)
	ld (iy+003h),c
	ld (iy+005h),b
	ld bc,(scratch+2)
	ld (iy+007h),b
	ld (iy+006h),c
	ld bc,(scratch)
	ld (iy+009h),b
	ld (iy+008h),c
	ex af,af'
	ld c,a
	ld a,(scratch+8)
	cp 005h
	ld a,00fh
	jr z,pat_a
	ld a,007h
pat_a:
	call fill_pat
	ld a,(bosses)
	cp 005h
	jp z,stub_4c
	cp 002h
	jp z,sfx_mg_shot
	ld a,(scratch+8)
	cp 005h
	jp z,stub_49
	jp sfx_gunfire
iy_short:
	ld (hl),001h
	ld a,(scratch+8)
	ld (iy+000h),a
	ld (iy+00eh),c
	push ix
	pop de
	ld (iy+00ah),e
	ld (iy+00bh),d
	ld (iy+00ch),002h
	inc (iy+001h)
	ld a,007h
; 9C5Bh. A fills 10h bytes at DAA0h plus C times 16.
fill_pat:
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
band_4:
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
; 9C82h. A kind below 4 returns. boss_night_sight calls AA18h unless pos_y is in 18h..B7h and pos_x is in 08h..B7h. Any other kind calls AA18h when pos_y or pos_x is at or above C0h, or when col_3 returns carry, except kind 3 and kind 7.
box_kind:
	ld a,(ix+actor.kind)
	cp 004h
	ret c
	cp boss_night_sight
	jp z,box_5
	ld a,(ix+actor.pos_y)
	ld l,a
	cp 0c0h
	jr nc,box_out
	ld a,(ix+actor.pos_x)
	ld h,a
	cp 0c0h
	jr nc,box_out
	call col_3
	ret nc
box_out:
	ld a,(ix+actor.kind)
	cp 003h
	ret z
	cp 007h
	ret z
; 9CAAh. Bank 06 clears the actor (actor_drop), and the A000 bank is restored.
drop_actor:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.clr_kind
	jp pop_a06
; 9CB7h. HL is DC28h plus the timer times 4.
timer_dc:
	ld a,(ix+actor.timer)
	add a,a
	add a,a
	ld hl,sprite_attr+028h
	jp add_hl_a
box_5:
	ld a,(ix+actor.pos_y)
	sub 018h
	cp 0a0h
	jr nc,box_out
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jr nc,box_out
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
; 9D03h. B is 84h and C is 18h. step_0 calls this when phase is 0.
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
; 9D39h. Kind bit 7 jumps to tick_8. Phase 0 calls laser_guard_owl and dispatches the state. Phase 1 jumps to st_hi. Any other phase with a state below 15h jumps to state_go, and a higher state takes the laser_guard_owl dispatch.
kind_go:
	ld a,(ix+actor.kind)
	rla
	jp c,tick_8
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
	defw tick_w_far
	defw kept_wait
	defw aim_26
	defw hold_26
	defw walk_26
	defw walk_28
	defw pace_26
	defw restore_sv
	defw mark_d521
	defw arm_bag
	defw wipe_d521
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
	defw timer_c0
	defw mark_d519
	defw pat_ff
	defw arm_0520
	defw wait_kept
	defw place_b4
	defw place_68
	defw state_20
jt_9d5c_end:
; 9DB0h. HL is field_26 and field_27. The jump is to aim_go.
aim_26:
	ld h,(ix+actor.field_26)
	ld l,(ix+actor.field_27)
	jp aim_go
; 9DB9h. mouse_noticed of 1 becomes 2 and the return is Z. Any other value returns NZ.
mouse_claim:
	ld hl,mouse_noticed
	ld a,(hl)
	dec a
	ret nz
	ld (hl),002h
	ret
; 9DC2h. mouse_claim returning Z sets the state to 0Eh and aims at the saved position. NZ uses field_26 and field_27. A carry from that compare runs pace_fr. Otherwise field_28 and field_29 go through aim_go and the return is carry.
hold_26:
	call mouse_claim
	jr nz,hold_d
	ld (ix+actor.state),00eh
	jp aim_sv
hold_d:
	ld d,(ix+actor.field_26)
	ld e,(ix+actor.field_27)
	call cmp_axis
	jr nc,hold_alt
	call pace_fr
	or a
	ret
hold_alt:
	ld h,(ix+actor.field_28)
	ld l,(ix+actor.field_29)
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
; 9E05h. mouse_claim returning Z sets the state to 0Dh when phase is 0, and to 1 otherwise. NZ uses field_28 and field_29. Carry runs pace_fr. Otherwise the move is cleared, the timer becomes 7Fh, and the state increments.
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
	ld d,(ix+actor.field_28)
	ld e,(ix+actor.field_29)
	call cmp_axis
	jp c,pace_fr
	ld (ix+actor.move),000h
	ld (ix+actor.timer),07fh
	jp state_up
; 9E31h. mouse_claim returning Z aims through field_26 and field_27. NZ counts the timer down. At 0 it aims the same way. A timer whose low nibble is 0 calls cyc_0d_04.
walk_28:
	call mouse_claim
	jr z,aim_ld
	dec (ix+actor.timer)
	jr nz,tmr_0f
aim_ld:
	ld h,(ix+actor.field_26)
	ld l,(ix+actor.field_27)
; 9E41h. side_de, axis_de, and low_bit pick a bit. anim_ph_pair04 runs with that bit and the state increments.
aim_go:
	call side_de
	call axis_de
	and b
	call low_bit
	call anim_ph_pair04
	jp state_up
tmr_0f:
	ld a,(ix+actor.timer)
	and 00fh
	ret nz
	jp cyc_0d_04
; 9E5Ah. field_26 and field_27 are compared with the position. Carry runs pace_fr. Otherwise the saved position goes through aim_go.
pace_26:
	ld d,(ix+actor.field_26)
	ld e,(ix+actor.field_27)
	call cmp_axis
	jp c,pace_fr
aim_sv:
	ld h,(ix+actor.saved0)
	ld l,(ix+actor.saved1)
	jp aim_go
; 9E6Fh. The saved position is compared with the actor. Carry runs pace_fr. Otherwise field_1e goes through anim_ph_pair04, and pos_y, pos_x, state, and move are restored from the saved copies.
restore_sv:
	ld d,(ix+actor.saved0)
	ld e,(ix+actor.saved1)
	call cmp_axis
	jp c,pace_fr
	ld a,(ix+actor.field_1e)
	call anim_ph_pair04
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
; 9EA4h. wait counts down. Until it hits 0, a wait whose low 2 bits are 0 calls open_slot. At 0, kept_move and kept_state are restored and bc_0620 runs.
wait_kept:
	dec (ix+actor.wait)
	jr z,kept_on
	ld a,(ix+actor.wait)
	and 003h
	ret nz
	jp open_slot
kept_on:
	ld a,(ix+actor.kept_move)
	ld (ix+actor.move),a
	ld a,(ix+actor.kept_state)
	ld (ix+actor.state),a
	jp bc_0620
; 9EC1h. The timer counts down. field_1b becomes 1, pos_y becomes B4h, and pos_x becomes 70h. gfx_id of 18h stores the cell and calls pat_08 when actor_cell returns Z. Any other gfx_id stores the cell and calls drop_2e when actor_cell returns Z. The state becomes 4.
place_b4:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.field_1b),001h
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
; 9EFDh. field_1b becomes 0, the position becomes 68h,30h, and the frame becomes 2. gfx_id of 18h uses the B4h cell path. gfx_id of 0 uses the pat_08 path. Any other gfx_id stores the cell and sets the state to 4.
place_68:
	ld (ix+actor.field_1b),000h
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
; 9F22h. field_1b set requires kind 9, cell 1,7, and tests pos_y against B4h. Below B4h returns with bit 0 set. At or above it, the move is cleared and the state becomes the value in C. gfx_id 18h with screen 0, or any other gfx_id with screen 4, stores 1 nine bytes after HL.
gate_b4:
	ld bc,00927h
	ld hl,doors
	ld a,(ix+actor.field_1b)
	and a
	jr nz,gate_on
	ld d,00bh
	jr gate_8
gate_on:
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
	jr z,mark_9
	xor a
	ret
scr_z:
	ld a,(screen_id)
	and a
	jr z,mark_9
	ret
bit_on:
	or 001h
	ret
; 9F6Bh. Kind must be 8, the cell must be 1,9, and pos_y must be below 64h. The move is cleared, the timer becomes 8, and the state becomes the value in C. actor_cell returning Z and the byte at HL equal to 0Ch stores 1 nine bytes later.
gate_64:
	ld bc,00822h
	ld hl,0d510h
	ld d,00ch
gate_8:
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
mark_9:
	ld a,009h
	call add_hl_a
	ld (hl),001h
z_ret:
	xor a
	ret
; 9FA7h. The timer counts down, becomes C0h, D514h is cleared, and natasha_away is set. actor_cell returning Z calls drop_2e. The state increments.
timer_c0:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),0c0h
	xor a
	ld (0d514h),a
	inc a
	ld (natasha_away),a
	call actor_cell
	call z,drop_2e
	jp state_up
; 9FC0h. The four bytes at field_2e through field_31 are passed to free_slot.
drop_2e:
	ld a,(ix+actor.field_2e)
	call free_slot
	ld a,(ix+actor.field_2f)
	call free_slot
	ld a,(ix+actor.field_30)
	call free_slot
	ld a,(ix+actor.field_31)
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
; 9FEBh. HL is D519h. The timer counts down and becomes 8. actor_cell returning NZ increments the state. Z stores 1 at HL and jumps to state_up.
mark_d519:
	ld hl,0d519h
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),008h
	call actor_cell
	jp nz,state_up
	ld (hl),001h
	jp state_up		; the high byte is the first byte of bank 5

; --- bank 5 @ A000h ---

; A001h. The timer counts down. natasha_away is cleared. actor_cell returning NZ sets the state to 4. Z calls pat_08, stores FFh at D514h, and sets the state to 4.
pat_ff:
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (natasha_away),a
	call actor_cell
	jr nz,st4_b
	call pat_08
	ld a,0ffh
	ld (0d514h),a
st4_b:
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
; A062h. The timer counts down. bc_8b20 runs, anim_ph_pair04 runs with A of 3, and the state increments.
state_9d25:
	dec (ix+actor.timer)
	ret nz
	call bc_8b20
	ld a,003h
	call anim_ph_pair04
	jp state_up
; A071h. The timer counts down, becomes 10h, the state becomes 20h, and bc_8b20 runs.
state_20:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),010h
	ld (ix+actor.state),020h
	jp bc_8b20
; A080h. B is 98h. y_lim returning carry calls pace_fr. Otherwise A is 0 and anim_ph_pair04 runs.
y_98:
	ld b,098h
	call y_lim
	ret c
	xor a
	jp anim_ph_pair04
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
; A09Ah. pos_y below 2Ah calls anim_ph_pair04 with A of 3 and increments the state. Otherwise pace_fr runs.
x_2a:
	ld a,(ix+actor.pos_y)
	cp 02ah
	jp nc,pace_fr
	ld a,003h
	call anim_ph_pair04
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
	call stub_46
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
; A0EEh. beret_trail of 2 returns carry clear. The kind must be 2 and actor_cell must return Z. dpos0 set uses B of 0 and C of 6. Otherwise B is 2 and C is 7. anim_ph_pair04 runs with B, the state becomes C, and the return is carry.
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
	call anim_ph_pair04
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
; A14Bh. pace_fr runs. pos_x below 70h sets the state to 17h and the frame to 2, then anim_ph_pair04 runs with A of 1.
y_70:
	call pace_fr
	ld a,(ix+actor.pos_x)
	cp 070h
	ret nc
	ld (ix+actor.state),017h
; A158h. The frame becomes 2 and anim_ph_pair04 runs with A of 1.
fr_02:
	ld (ix+actor.frame),002h
	ld a,001h
	jp anim_ph_pair04
; A161h. pace_fr runs. pos_x below 48h clears the state, the frame, and the move, stores 1 at dark_3f_00, and sets wait to 8. actor_cell returning Z calls stub_46 and dark_screen_draw_08.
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
	call stub_46
	jp dark_screen_draw_08
; A188h. pace_fr runs. pos_y at or above B0h sets the state to 16h, the frame to 4, and calls anim_ph_pair04 with A of 2.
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
	jp anim_ph_pair04
; A1A0h. pace_fr runs. pos_y at or above B0h sets the state to 1Ah, the frame to 6, and calls anim_ph_pair04 with A of 3.
x_b0b:
	ld de,01a06h
	ld c,003h
	jr x_hi
; A1A7h. pace_fr runs. pos_x below 50h sets the frame to 2, calls anim_ph_pair04 with A of 1, and increments the state.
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
; A1C5h. The timer counts down. D521h clear and actor_cell returning Z stores 1 at D529h. actor_cell returning NZ stores 1 at D599h. The timer becomes 8 and the state increments.
mark_d521:
	dec (ix+actor.timer)
	ret nz
	ld a,(0d521h)
	and a
	jr nz,t_8
	call actor_cell
	ld a,001h
	jr nz,mark_99
	ld (0d529h),a
	jr t_8
mark_99:
	ld (0d599h),a
t_8:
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
; A20Ch. The timer counts down and the state becomes 4. D521h, D529h, and D599h are cleared. actor_cell returning NZ returns. Z copies an 18h by 20h rectangle from (40h, 48h) to (40h, 28h). Page 0 uses color 0, and any other page uses color 5.
wipe_d521:
	dec (ix+actor.timer)
	ret nz
	call state_4
	xor a
	ld (0d521h),a
	ld (0d529h),a
	ld (0d599h),a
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
; A250h. kind2_go returning carry returns. gate_64 or gate_b4 returning Z returns. cell_step returning carry increments the state. Otherwise pace_fr runs.
chase:
	call kind2_go
	ret c
	call gate_64
	ret z
	call gate_b4
	ret z
	call cell_step
	jp c,state_up
	jp pace_fr
; A265h. field_1a clear sets the state to 4. Otherwise the frame without bit 0 is saved in field_15, the move is cleared, the timer becomes 80h, and the state increments.
freeze_1a:
	ld a,(ix+actor.field_1a)
	and a
	jr z,blink_4_skip
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+actor.field_15),a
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
; A285h. The timer counts down and returns Z at 0. Bit 4 clear uses an offset of 0. Bit 4 set and bit 5 clear uses 8. Both set uses 9. field_15 without bit 0 plus that offset is stored in the frame, and the return is NZ.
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
	ld a,(ix+actor.field_15)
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
	defw state_0a
	defw tick_w_far
	defw kept_wait
	defw walk_26
	defw turn_1
jt_a2bd_end:
; A2D5h. The state increments. field_0f and field_2a are cleared. gfx_id of 0 uses entry_dir, and any other gfx_id uses room_entry_dir. That value minus 1 is stored in field_1d and passed to anim_ph_pair04. The timer is rand_byte masked with 3Fh or 1Fh, plus 20h or 18h, from bit 4 of IX.
arm_spawn:
	call state_up
	xor a
	ld (ix+actor.field_0f),a
	ld (ix+actor.field_2a),a
	ld a,(gfx_id)
	and a
	ld a,(entry_dir)
	jr z,id_0
	ld a,(room_entry_dir)
id_0:
	dec a
id_st:
	ld (ix+actor.field_1d),a
	call anim_ph_pair04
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
; A309h. search_over set jumps to roam_on. Inside the edge_mv window, with move_mask returning Z and span_y not blocked, the timer counts down through pace_fr. At 0, field_0f increments. Its low 2 bits clear the move and set the timer to C0h. Otherwise field_1d bit 1 is toggled and ix_bit supplies bit 0. Outside that window, flip_move runs and the same field_0f test either waits or picks span_x or span_y.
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
	inc (ix+actor.field_0f)
	ld a,(ix+actor.field_0f)
	and 003h
	jr z,mv_c0
tog_1d:
	ld a,(ix+actor.field_1d)
	xor 002h
	and 002h
	ld b,a
	call ix_bit
	and 001h
	or b
	jr id_st
mv_go:
	call flip_move
	inc (ix+actor.field_0f)
	ld a,(ix+actor.field_0f)
	and 003h
	jr z,mv_c0
	ld a,(ix+actor.field_1d)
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
; A367h. bc_8220 runs, the state becomes 3, and anim_ph_pair04 runs with the low 2 bits of 4256h.
roam_on:
	call bc_8220
	ld (ix+actor.state),003h
	call rand_byte
	and 003h
	jp anim_ph_pair04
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
; A3C0h. search_left of 0 returns Z. The kinds at D300h and D340h must both be set. Carry when their pos_y bytes are within 10h and their pos_x bytes are within 0Ch.
slot_near:
	ld a,(search_left)
	and a
	ret z
	ld hl,beam_actors
	ld de,0d340h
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
; A3F3h. Eight-pixel steps up and down from pos_x are counted until the cell is blocked. Four or more open cells returns 2 or 3 from which side is longer. Fewer than 4 toggles bit 0 of field_1d.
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
	ld a,(ix+actor.field_1d)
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
; A442h. Eight-pixel steps left and right from pos_y are counted until the cell is blocked. Four or more open cells returns 0 or 1 from which side is longer. Fewer than 4 toggles bit 0 of field_1d.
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
; A47Bh. search_over set jumps to roam_on. The timer counts down. A timer whose low nibble is 0 calls cyc_0d_04. At 0 the state becomes 1 and field_1d is toggled.
roam_2:
	ld a,(search_over)
	and a
	jp nz,roam_on
	dec (ix+actor.timer)
	jr z,st_one
	ld a,(ix+actor.timer)
	and 00fh
	ret nz
	jp cyc_0d_04
; A490h. The timer counts down. Until it hits 0 the jump is to the low-nibble test in walk_28. At 0 the state becomes 1 and field_1d is toggled.
turn_1:
	dec (ix+actor.timer)
	jp nz,tmr_0f
st_one:
	ld (ix+actor.state),001h
	jp tog_1d
; A49Dh. move_mask returning Z runs pace_fr. Otherwise the state increments and field_1d is replaced from the byte table.
move_z:
	call move_mask
	jp z,pace_fr
	call state_up
	jp byte_lo
; A4A9h. Move bit 0 uses dpos0 to pick field_1d of 0 or 1. Any other move uses dpos1 to pick 2 or 3. The scan table probes five cells. A hit in the forward mask steps by 8 until the cell is blocked or the coordinate reaches C0h, then field_1d is replaced from the byte table. Otherwise field_2a counts up to 5, or to 3 when the pager is 0Ah and cell0 is below 4, and then pace_fr runs.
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
	ld (ix+actor.field_1d),a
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
	ld (ix+actor.field_2a),a
	jp byte_lo
dir_d:
	inc (ix+actor.field_2a)
	ld a,(pager_index)
	cp 00ah
	ld b,005h
	jr nz,dir_lim
	ld a,(cell0)
	cp 004h
	jr nc,dir_lim
	ld b,003h
dir_lim:
	ld a,(ix+actor.field_2a)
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
	ld a,(ix+actor.field_1d)
	call lookup_byte
	ld (ix+actor.field_1d),a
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
	ld a,(ix+actor.field_1d)
	jp anim_ph_pair04
; Four five-cell probes. field_1d picks the step and the mask.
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
; field_1d picks one byte. byte_2 is the same list shifted by 4.
byte_tab:
	defb 002h, 003h, 001h, 000h
byte_2:
	defb 003h, 002h, 000h, 001h
; A5EAh. hold_d returning carry sets the state to 0Ah.
state_0a:
	call hold_d
	ret nc
	ld (ix+actor.state),00ah
	ret
; A5F3h. actor_cell returning NZ jumps to alert_theme_clear. Z stores bgm_boss_talk through boss_intro_once, dispatches the state, and calls move_ld. A state below 6 returns. Otherwise alert_theme_arm runs.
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
	defw st_up
	defw near_box
	defw arm_10
	defw c_40
	defw anim_1d
	defw open_00
	defw clr_11
	defw f17_go
	defw f17_90
	defw st_08
	defw st_07
	defw tmr_0b
	defw tmr_0b
	defw aim_18
	defw tmr_20
	defw blit_9c
	defw open_20
	defw st_20a
; A638h. The state increments.
st_up:
	inc (ix+actor.state)
	ret
; A63Ch. pos_y in 50h..7Fh and pos_x in 78h..7Fh sets story_black_color_met and sets busy. The timer becomes 20h, the state increments, and alert_theme_set runs.
near_box:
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
	call st_up
	jp alert_theme_set
; A65Fh. The timer counts down. DE is 0010h, text_box_open runs, and the state increments.
arm_10:
	dec (ix+actor.timer)
	ret nz
	ld de,00010h
blit_de:
	call text_box_open
	jp st_up
; A66Ch. C is 40h. open_40 returning carry jumps to stub_4a.
c_40:
	ld c,040h
	call open_40
	ret nc
	jp stub_4a
; A675h. text_step_04 returning NZ returns carry clear. Z clears wait, stores C in the timer, calls text_box_close, increments the state, and returns carry.
open_40:
	push bc
	call text_step_04
	pop bc
	ret nz
	ld (ix+actor.wait),000h
	ld (ix+actor.timer),c
	call text_box_close
	call st_up
	scf
	ret
; A68Ah. rows_3 runs. The timer counts down. At 1Dh the frame becomes 2. At 10h the frame becomes 7. At 0 the DC60h bytes are filled with E0h and text_box_open runs with DE of 0110h.
anim_1d:
	call rows_3
	dec (ix+actor.timer)
	jr z,fr_set_skip
	ld a,(ix+actor.timer)
	cp 01dh
	call z,fr_set
	cp 010h
	ret nz
	ld (ix+actor.frame),007h
	ret
; A6A2h. The frame becomes 2.
fr_set:
	ld (ix+actor.frame),002h
	ret
fr_set_skip:
	call fill_e0
	ld de,00110h
	jr blit_de
; A6AFh. Three records are written at DC60h, with Y stepping down by 0Ah from 60h. Timer bit 0 picks X of 28h and 2Ch. Bit 0 clear picks 30h and 34h. The stream at rows_pat is unpacked to DB80h.
rows_3:
	ld hl,sprite_attr+060h
	ld b,003h
	ld d,060h
row_3:
	ld (hl),d
	inc hl
	ld (hl),058h
	inc hl
	ld a,(ix+actor.timer)
	rra
	ld a,028h
	ld e,02ch
	jr c,row_x
	ld a,030h
	ld e,034h
row_x:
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
	djnz row_3
	ld hl,sprite_color+0180h
	ld de,rows_pat
	jp unpack
rows_pat:
	defb 010h, 007h, 010h, 008h, 010h, 007h, 010h, 008h
	defb 010h, 007h, 010h, 008h, 000h
; A6F0h. HL is DC60h. 20h bytes there are filled with E0h.
fill_e0:
	ld hl,sprite_attr+060h
e0_hl:
	ld bc,0001fh
	ld a,0e0h
	jp fill_with
; A6FBh. C is 0. open_40 returning carry enters alert_theme_arm at the kind lookup.
open_00:
	ld c,000h
	call open_40
	ret nc
	jp boss_fight_theme
; A704h. busy, field_11, and the timer are cleared. The frame becomes 0, field_16 becomes 1, and the state increments.
clr_11:
	xor a
	ld (busy),a
	ld (ix+actor.field_11),a
	ld (ix+actor.timer),a
fr_a:
	ld (ix+actor.frame),a
	inc a
	ld (ix+actor.field_16),a
	jp st_up
; A718h. field_17 of 1, or in_box returning carry, sets state 9 and picks a word. Otherwise dpos0 of 0 and pos_x at or above 80h jumps to fr_46b. box_tick then runs, and a timer of 0 jumps to fr_0b.
f17_go:
	ld a,(ix+actor.field_17)
	dec a
	jr z,st_9
	call in_box
	jr c,st_9
	ld a,(ix+actor.dpos0)
	and a
	jr nz,d0_on
	ld a,(ix+actor.pos_x)
	cp 080h
	jp nc,fr_46b
d0_on:
	call box_tick
	ld a,(ix+actor.timer)
	and a
	ret nz
	jp fr_0b
st_9:
	ld (ix+actor.state),009h
	ld hl,xy_75
; A743h. The low 2 bits of rand_byte pick a word from HL into field_18 and field_19. Move and field_16 are cleared, the timer becomes 8, and the jump is to stub_4b.
pick_18:
	call rand_byte
	and 003h
	call lookup_word
	ld (ix+actor.field_18),l
	ld (ix+actor.field_19),h
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_16),a
	ld (ix+actor.timer),008h
	jp stub_4b
xy_75:
	defw 1830h, 7030h, 18a8h, 70a8h
; A767h. Carry when pos_x is in 38h..C7h and pos_y is in 50h..7Fh.
in_box:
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
; A777h. A is the frame rotated right and masked to 3. Falls into kind_b.
fr_3:
	ld a,(ix+actor.frame)
	rrca
	and 003h
; A77Dh. B keeps A, and A becomes the kind. Falls into dpos_3.
kind_b:
	ld b,a
	ld a,(ix+actor.kind)
; A781h. The kind selects a word at A7ADh. B selects a tail that splits that word across the two dpos words. Move becomes 3.
dpos_3:
	ld hl,step_words-6
	call lookup_word
	ex de,hl
	ld a,b
	ld hl,words_79
	call dispatch_hl
	call st_dpos1
	ex de,hl
	call st_dpos0
	ld a,003h
	ld (ix+actor.move),a
	ret
words_79:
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
; A7B3h. One word per kind from 3, the speed dpos_3 stores. lookup_word indexes
; them from A7ADh, so kinds 1 and 2 would read code.
step_words:
	defb 000h, 004h, 000h, 004h, 000h, 002h, 000h, 003h
	defb 080h, 003h, 080h, 001h, 080h, 003h, 080h, 002h
; A7C3h. field_17 of 1, or in_box returning carry clear, jumps to st_0a. Otherwise dpos0 of 0 and pos_x at or above 90h jumps to fr_46b. box_tick then runs, and a timer of 0 falls into fr_0b.
f17_90:
	ld a,(ix+actor.field_17)
	dec a
	jp z,st_0a
	call in_box
	jp nc,st_0a
	ld a,(ix+actor.dpos0)
d0_nz:
	and a
	jr nz,tick_90
	ld a,(ix+actor.pos_x)
	cp 090h
	jp nc,fr_46b
tick_90:
	call box_tick
	ld a,(ix+actor.timer)
	and a
	ret nz
; A7E6h. The frame is saved in field_1b. fr_b2 runs. The timer becomes 0Ch, move is cleared, the old state is saved in field_1a, and the state becomes 0Bh.
fr_0b:
	ld a,(ix+actor.frame)
	ld (ix+actor.field_1b),a
	call fr_b2
	ld bc,00c0bh
	ld (ix+actor.timer),b
	ld (ix+actor.move),000h
	ld a,(ix+actor.state)
	ld (ix+actor.field_1a),a
	ld (ix+actor.state),c
	ret
; A803h. tick_f11 runs and field_0f is cleared. A timer of 0 returns. Inside the window, move bit 0 keeps mask 3 and bit 0 clear keeps 0Ch, and a zero result returns. A hit, or a position outside 20h..BFh by 08h..B7h, clears the timer, sets field_0f, negates both dpos words, and calls BA36h with A of 3.
box_tick:
	call tick_f11
	ld (ix+actor.field_0f),000h
	dec (ix+actor.timer)
	ret z
	ld a,(ix+actor.pos_y)
	sub 020h
	cp 0a0h
	jr nc,out_box
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jr nc,out_box
	call probe_4
	ld a,(ix+actor.move)
	rra
	ld a,003h
	jr c,msk_3
	ld a,00ch
msk_3:
	and c
	ret z
out_box:
	ld (ix+actor.timer),000h
	ld (ix+actor.field_0f),001h
	call neg_both
	ld a,003h
	jp add_dxy_bc
; A83Fh. fr_46 runs, then the timer is loaded.
fr_pick:
	call fr_46
	jr tmr_k5
; A844h. fr_26 runs, then the timer is loaded.
fr_hi:
	call fr_26
tmr_k5:
	call fr_3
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
; A862h. A word from xy_86 is stored through pick_18, and the state becomes 0Ah.
st_0a:
	ld hl,xy_86
	call pick_18
	ld (ix+actor.state),00ah
	ret
xy_86:
	defw 4860h, 6860h, 4878h, 6878h
; A875h. rand_byte bit 0 picks 4 or 6 when the frame is below 4, and 0 or 2 otherwise. bit_d may replace that value from the 4-byte list.
fr_46:
	call rand_byte
	ld d,a
	ld a,(ix+actor.frame)
	cp 004h
	jr nc,hi_fr
	ld a,d
	rra
	ld d,004h
	jr c,apply_d
	ld d,006h
	jr apply_d
hi_fr:
	ld a,d
	rra
	ld d,000h
	jr c,apply_d
	ld d,002h
	jr apply_d
; A894h. The frame candidate is bits 2 and 1 of 4256h. bit_d may replace it.
fr_26:
	call rand_byte
	rlca
	rlca
	and 006h
	ld d,a
apply_d:
	call bit_d
	jr nc,st_fr
	ld a,d
	rrca
	and 003h
	ld hl,fr_4b
	call add_hl_a
	ld d,(hl)
st_fr:
	ld (ix+actor.frame),d
	ret
; A8B0h. Carry is the bit of C selected by D rotated right and masked to 3.
bit_d:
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
fr_4b:
	defb 002h, 000h, 006h, 004h
; A8BFh. A frame of 4 with bit 0 clear becomes 6. Any other value becomes 4. Then fr_3 runs.
fr_46b:
	ld a,(ix+actor.frame)
	and 0feh
	cp 004h
	ld a,006h
	jr z,st_46
	ld a,004h
st_46:
	ld (ix+actor.frame),a
	jp fr_3
; A8D2h. B comes back from band_b. The frame becomes B*2+9.
fr_b2:
	call band_b
	ld a,b
	add a,a
	add a,008h
	inc a
	ld (ix+actor.frame),a
	ret
; A8DEh. swap_18 returning Z sets field_16, sets the state to 8, and runs fr_3.
st_08:
	call swap_18
	ret nz
	ld (ix+actor.field_16),001h
	ld (ix+actor.state),008h
	jp fr_3
; A8EDh. The timer counts down, and 0 returns Z. Otherwise pos_y swaps with field_18 and pos_x swaps with field_19.
swap_18:
	dec (ix+actor.timer)
	ret z
	ld a,(ix+actor.pos_y)
	ld b,(ix+actor.field_18)
	ld (ix+actor.pos_y),b
	ld (ix+actor.field_18),a
	ld a,(ix+actor.pos_x)
	ld b,(ix+actor.field_19)
	ld (ix+actor.pos_x),b
	ld (ix+actor.field_19),a
	ret
; A90Ah. swap_18 returning Z sets field_16, sets the state to 7, and runs fr_3.
st_07:
	call swap_18
	ret nz
	ld (ix+actor.field_16),001h
	ld (ix+actor.state),007h
	jp fr_3
; A919h. The timer counts down. Low 2 bits of 0 return, and low 2 bits of 2 jump to b5_go. At 0 the state is restored from field_1a. field_0f of 0 jumps to fr_hi. Otherwise the frame is restored from field_1b and the jump is to fr_pick.
tmr_0b:
	dec (ix+actor.timer)
	jr z,rst_st
	ld a,(ix+actor.timer)
	and 003h
	ret z
	cp 002h
	ret nz
	jp b5_go
rst_st:
	ld a,(ix+actor.field_1a)
	ld (ix+actor.state),a
	call probe_4
	ld a,(ix+actor.field_0f)
	and a
	jp z,fr_hi
	ld a,(ix+actor.field_1b)
	ld (ix+actor.frame),a
	jp fr_pick
; A943h. The state increments, busy is set, and the timer becomes 18h. pos_y outside 40h..8Fh, or pos_x inside 28h..97h, sets move 2 and stores DE in the dpos1 word. pos_y inside that range with pos_x outside it sets move 1 and stores DE in the dpos0 word. pos_x at or above 80h, or pos_y at or above 60h, negates DE first.
aim_18:
	call st_up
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
; A998h. A nonzero timer jumps to tick_f11. At 0, move is cleared, the timer becomes 20h, the frame becomes 10h, snap_y and stub_93 run, stub_03 is compared, and the state increments.
tmr_20:
	dec (ix+actor.timer)
	jp nz,tick_f11
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),020h
	ld (ix+actor.frame),010h
	call snap_y
	call stub_93
	ld hl,stub_03
	call cmp_stub
	jp st_up
; A9B9h. pos_y outside 40h..97h returns. pos_x below 30h becomes 18h, below 48h becomes 48h, and at or above 98h becomes A8h. pos_x in 78h..97h with pos_y in 70h..7Fh stores C.
snap_y:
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
; A9E4h. The timer counts down. stub_9c runs and field_11 is cleared. pos_y and the actor pos_y are each scored 0, 1, or 2 at 40h and 80h. B*3+C indexes the 9-byte list. D is 2, and blit_de runs.
blit_9c:
	dec (ix+actor.timer)
	ret nz
	call stub_9c
	ld (ix+actor.field_11),000h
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
	ld hl,x9
	call add_hl_a
	ld e,(hl)
	ld d,002h
	jp blit_de
x9:
	defb 050h, 090h, 050h, 090h, 010h, 010h, 050h, 010h, 050h
; AA26h. C is 20h. open_40 returning carry sets the timer to 10h, increments the frame, and jumps to stub_93.
open_20:
	ld c,020h
	call open_40
	ret nc
	ld (ix+actor.timer),010h
	inc (ix+actor.frame)
	jp stub_93
; AA36h. The timer counts down. busy is cleared and the state becomes 20h.
st_20a:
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
; AA59h. The next byte counts down. At 0 it becomes 10h, the first byte increments, and the jump is to bar_kind.
ultrabox_card_wait:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	ld (hl),010h
	dec hl
	inc (hl)
	jp bar_kind
; AA64h. The next byte counts down. At 0 the first byte is cleared, pin_04 runs with C of pin_card7 and DE of 6070h, theme_at_once becomes 1, and the jump is to sfx_item_drop.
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
; AA7Bh. The first byte increments and the next becomes 10h. Kind 0Bh is stored at bosses, ff_b14e runs, and the kind is cleared.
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
; AA90h. The first byte increments, the next becomes 40h, and the third byte and ultrabox_intro are cleared. 80h bytes at bosses are cleared and story_ultrabox_met is set. Four kind-0Bh slots are filled from the 12-byte list, those kinds are cleared, and the jump is to 5019h.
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
	ld hl,pos4
	ld ix,bosses
	ld bc,00400h
fill_lp:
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
	ld (ix+actor.field_1a),c
	ld de,(cell0)
	ld (ix+actor.cell0),e
	ld (ix+actor.cell1),d
	ld (ix+actor.hits),020h
	ld de,00020h
	add ix,de
	inc c
	djnz fill_lp
	xor a
	ld (bosses),a
	ld (bosses+020h),a
	ld (bosses+040h),a
	ld (bosses+060h),a
	jp unpack_8773
pos4:
	defb 01ch, 060h, 009h, 0b0h, 060h, 008h
	defb 070h, 024h, 00bh, 070h, 09ch, 00ah
; AAFBh. bgm_boss_talk is stored through boss_intro_once, and the byte at ultrabox_intro is dispatched.
ultrabox_intro_run:
	ld hl,bgm_boss_talk
	call boss_intro_once
	ld de,ultrabox_intro
	ld a,(de)
	call dispatch_a          ; word table follows

jt_ab08_start:
	defw busy_20a
	defw tmr_40
	defw tmr_20b
	defw go_a6
	defw kinds_3
	defw blit_10
	defw text_step_next
	defw ultrabox_all_in
jt_ab08_end:
; AB18h. busy becomes 1, the byte increments, and the next byte becomes 20h.
busy_20a:
	ex de,hl
	ld a,001h
	ld (busy),a
	inc (hl)
	inc hl
	ld (hl),020h
	ret
; AB23h. The next byte counts down to 40h, the first byte increments, stub_81 runs, and the jump is to corner_mark_start_04 with A of 0.
tmr_40:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	ld (hl),040h
	dec hl
	inc (hl)
	call stub_81
	xor a
	jp corner_mark_start_04
; AB32h. corner_mark_tick_04 runs. The next byte counts down to 20h, the first byte increments, script_call becomes 1, corner_mark_stop_04 runs, and the jump is to seq_pick with A of 0.
tmr_20b:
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
; AB4Ah. The next byte counts down, the first byte increments, and the jump is to bgm_boss_intro.
go_a6:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	dec hl
	inc (hl)
	jp bgm_boss_intro
; AB53h. script_call is cleared. The byte increments, the next becomes 8, and kind 0Bh is stored at bosses+020h, bosses+040h, and bosses+060h.
kinds_3:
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
; AB68h. The next byte counts down, the first byte increments, and text_box_open runs with DE of 0810h.
blit_10:
	ex de,hl
	inc hl
	dec (hl)
	ret nz
	dec hl
	inc (hl)
	ld de,00810h
	jp text_box_open
; AB74h. text_step_04 returning NZ returns. Z calls text_box_close and increments ultrabox_intro.
text_step_next:
	call text_step_04
	ret nz
	call text_box_close
	ld hl,ultrabox_intro
	inc (hl)
	ret
; AB80h. ultrabox_step becomes 3, busy is cleared, bosses becomes kind 0Bh, and the jump is to the kind lookup.
ultrabox_all_in:
	ld a,003h
	ld (ultrabox_step),a
	xor a
	ld (busy),a
	ld a,00bh
	ld (bosses),a
	ld ix,bosses
	jp boss_fight_theme
; AB95h. mark_4 returning Z returns. The four bosses slots are scanned, and an empty second byte is set to 1 when cmp_4 returns carry. The timer counts down to 4. The following byte, masked with 1Fh, jumps to st_34 when it is 0.
ultrabox_watch:
	push de
	call mark_4
	pop hl
	ret z
	dec c
	jr nz,tmr_4
	inc de
	ld a,(de)
	and a
	ret nz
tmr_4:
	inc hl
	dec (hl)
	ret nz
	ld (hl),004h
	inc hl
	inc (hl)
	ld a,(hl)
	and 01fh
	jr z,st_34
	call pos_pair
	ex de,hl
	ld hl,bosses
	ld bc,00400h
scan_lp:
	push bc
	push hl
	ld a,(hl)
	and a
	jr z,scan_sk
	inc hl
	ld a,(hl)
	and a
	jr nz,scan_sk
	push hl
	call cmp_4
	pop hl
	jr nc,scan_sk
	ld (hl),001h
scan_sk:
	pop hl
	ld bc,00020h
	add hl,bc
	pop bc
	inc c
	djnz scan_lp
	ret
; ABD6h. count_d8_04 runs. C of 0 sets ultrabox_step to 4 and returns Z.
mark_4:
	call count_d8_04
	ld a,c
	and a
	ret nz
	ld a,004h
	ld (ultrabox_step),a
	xor a
	ret
; ABE3h. C selects one of four compares of D or E.
cmp_4:
	ld a,c
	call dispatch_a          ; word table follows

jt_abe7_start:
	defw e_60
	defw e_80
	defw d_50
	defw d_70
jt_abe7_end:
; ABEFh. Carry when E is at or above 60h.
e_60:
	ld a,e
	cp 060h
	ccf
	ret
; ABF4h. Carry when E is below 80h.
e_80:
	ld a,e
	cp 080h
	ret
; ABF8h. Carry when D is at or above 50h.
d_50:
	ld a,d
	cp 050h
	ccf
	ret
; ABFDh. Carry when D is below 70h.
d_70:
	ld a,d
	cp 070h
	ret
; AC01h. A kind at bosses whose state is 3 or 4 calls turn_a_loop_04. Four slots are walked.
st_34:
	ld ix,bosses
	ld b,004h
k4_lp:
	ld a,(ix+actor.kind)
	and a
	jr z,k4_sk
	ld a,(ix+actor.state)
	sub 003h
	cp 002h
	call c,turn_a_loop_04
k4_sk:
	ld de,00020h
	add ix,de
	djnz k4_lp
	ret
; AC1Fh. gfx_id must be 29h, or alert_theme_clear runs. bgm_boss_talk is stored, the state dispatches, and move_ld runs. A screen below 2 returns. A state below 0Fh calls alert_theme_arm.
running_man_run:
	ld a,(gfx_id)
	cp 029h
	jp nz,alert_theme_clear
	ld hl,bgm_boss_talk
	call boss_intro_once
	ld a,(ix+actor.state)
	ld hl,st_ac
	call dispatch_hl
	call move_ld
	ld a,(screen_id)
	cp 002h
	ret c
	ld a,(ix+actor.state)
	cp 00fh
	ret nc
	jp alert_theme_arm
st_ac:
	defw scr_2, cell_7, cell_2, blit_350, x_70, cell_8, cell_3
	defw cell_7, cell_2, blit_450, room_10, exp_16, cell_b
	defw edge_nc, aim_nc, fr_08, near_ply, e220_ad, st_20b
; AC6Eh. A screen below 2 returns. busy becomes 1, dpos_1b runs with A of 2, story_running_man_met is set, alert_theme_set runs, and the state increments.
scr_2:
	ld a,(screen_id)
	cp 002h
	ret c
	ld a,001h
	ld (busy),a
	inc a
	call dpos_1b
	ld hl,story_flags+(story_running_man_met>>3)
	set 7-(story_running_man_met&7),(hl)
	call alert_theme_set
	jp st_next
; AC88h. tick_f11 returning NZ returns. actor_cell Z jumps to stub_51, and any other result jumps to stub_52.
tick_52:
	call tick_f11
	ret nz
	call actor_cell
	jp z,stub_51
	jp stub_52
; AC95h. tick_52 runs. cell1 is compared with 7 and pos_x with 64h. B is 1. A hit increments the state.
cell_7:
	call tick_52
	ld l,007h
	ld e,064h
	ld b,001h
; AC9Eh. H is cell1 and D is pos_x. near_e returning carry increments the state.
hit_y:
	ld h,(ix+actor.cell1)
	ld d,(ix+actor.pos_x)
	call near_e
	ret nc
	jp st_next
; ACABh. edge_de runs. H must match L, and D within 8 of E calls dpos_1b with A equal to B and returns carry. Otherwise carry is clear.
near_e:
	exx
	call edge_de
	exx
	ld a,h
	cp l
	jr nz,no_hit
	ld a,d
	sub e
	cp 008h
	ret nc
	ld a,b
	call dpos_1b
	scf
	ret
no_hit:
	or a
	ret
; ACC1h. tick_52 runs. cell0 is compared with 2 and pos_y with 38h. B is 1. A hit clears move, sets the timer to 10h, and increments the state.
cell_2:
	call tick_52
	ld h,(ix+actor.cell0)
	ld l,002h
	ld d,(ix+actor.pos_y)
	ld e,038h
	ld b,001h
	call near_e
	ret nc
	ld (ix+actor.move),000h
	ld (ix+actor.timer),010h
	jp st_next
; ACDFh. A timer of 0 takes the e220 path. Otherwise it counts down and text_box_open runs with DE of 0350h. text_step_04 returning Z calls text_box_close, sets move to 3, and increments the state.
blit_350:
	ld a,(ix+actor.timer)
	and a
	jr z,e220_3
	dec (ix+actor.timer)
	ret nz
	ld de,00350h
	jp text_box_open
e220_3:
	call text_step_04
	ret nz
	call text_box_close
	ld (ix+actor.move),003h
	jp st_next
; ACFDh. tick_52 runs. pos_y at or above 70h calls dpos_1b with A of 3 and increments the state.
x_70:
	call tick_52
	ld a,(ix+actor.pos_y)
	cp 070h
	ret c
	ld a,003h
	call dpos_1b
	jr st_next
; AD0Dh. tick_52 runs, then hit_y compares cell1 with 8 and pos_x with 64h. B is 0.
cell_8:
	call tick_52
	ld l,008h
	ld e,064h
	ld b,000h
	jp hit_y
; AD19h. tick_52 runs. cell0 is compared with 3 and pos_y with 64h. B is 2. A hit increments the state.
cell_3:
	call tick_52
	ld l,003h
	ld e,064h
	ld b,002h
	ld h,(ix+actor.cell0)
	ld d,(ix+actor.pos_y)
	call near_e
	ret nc
	jp st_next
; AD2Fh. A timer of 0 takes the e220 path. Otherwise text_box_open runs with DE of 0450h. text_step_04 returning Z calls text_box_close and sfx_gas, then text_box_open with DE of 0550h, and the state increments.
blit_450:
	ld a,(ix+actor.timer)
	and a
	jr z,e220_4
	dec (ix+actor.timer)
	ret nz
	ld de,00450h
	jp text_box_open
e220_4:
	call text_step_04
	ret nz
	call text_box_close
	call sfx_gas
	ld de,00550h
; AD4Ch. text_box_open runs and the state increments.
blit_55:
	call text_box_open
	jp st_next
; AD52h. text_step_04 returning Z calls text_box_close and the kind lookup. gas_alert_only is cleared. gas_room_on, running_man_gas, and gauge_on are set. gas_wait becomes 10h. draw_gas_meter_04 runs and the state increments.
room_10:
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
	jr st_next
; AD74h. field_16 becomes 1, dpos_1b runs with A of 3, expand_actor runs, and the state increments.
exp_16:
	ld (ix+actor.field_16),001h
	ld a,003h
	call dpos_1b
	call expand_actor
; AD80h. The state increments.
st_next:
	inc (ix+actor.state)
	ret
; AD84h. which_b runs. B of 0 sets use_map_copy, calls arm_b125, and clears use_map_copy. Any other B stores a word from b_inc in field_19 and field_1a, sets the state to 0Dh, and jumps to axis_d.
cell_b:
	call which_b
	ld a,b
	and a
	jr nz,b_nz
	ld hl,use_map_copy
	ld (hl),001h
	push hl
	call arm_b125
	pop hl
	ld (hl),000h
	ret
b_nz:
	ld a,b
	ld hl,b_inc
	call lookup_word
	ld (ix+actor.field_19),l
	ld (ix+actor.field_1a),h
	ld (ix+actor.state),00dh
	jp axis_d
; ADACh. tick_52 runs, then the jump is to B125h.
arm_b125:
	call tick_52
	jp k5_box
; ADB2h. A cell1 match sets B to 3 when the cell is 8 and to 4 otherwise. A cell0 match sets B to 1 when the cell is 2 and to 2 otherwise. No match leaves B at 0.
which_b:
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
b_w:
	defw 06e00h, 06ec0h, 0006eh, 0c06eh
; ADD9h. edge_de returning carry clear increments the state. Otherwise tick_52 runs. field_1b below 2, or off_map returning carry, tests pos_y against 6Eh. field_1b of 2 or more tests pos_x against 3Ch when cell0 is 7 and against 6Ch otherwise. A difference below 8 jumps to axis_d.
edge_nc:
	call edge_de
	jp nc,st_next
	call tick_52
	ld a,(ix+actor.field_1b)
	call off_map
	jr c,y_1b
	ld a,(ix+actor.field_1b)
	cp 002h
	jr c,x_6e
	ld a,(ix+actor.cell0)
	cp 007h
	ld b,03ch
	jr z,y_sub
	ld b,06ch
y_sub:
	ld a,(ix+actor.pos_x)
	sub b
	cp 008h
	ret nc
	jp axis_d
x_6e:
	ld a,(ix+actor.pos_y)
	sub 06eh
	cp 008h
	ret nc
	jp axis_d
y_1b:
	ld a,(ix+actor.field_1b)
	cp 002h
	jr c,x_1b
	ld a,(ix+actor.pos_y)
	sub (ix+actor.field_19)
	ld a,000h
	jp nc,dpos_1b
	inc a
	jp dpos_1b
x_1b:
	ld a,(ix+actor.pos_x)
	sub (ix+actor.field_1a)
	ld a,002h
	jp nc,dpos_1b
	inc a
	jp dpos_1b
; AE36h. use_map_copy is set. The word for field_1b is added to pos_y and pos_x, and map_blocked tests that cell. use_map_copy is cleared.
off_map:
	ld de,off_w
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
off_w:
	defw 00f0h, 0008h, 0f500h, 0c00h
; AE5Ch. pos_y outside 20h..C0h or pos_x outside 08h..B8h is nudged and returns carry clear. Inside both windows returns carry. Carry clear also calls expand_actor.
edge_de:
	ld de,020c1h
	ld hl,008b9h
	call nudge_xy
	ret c
	call expand_actor
	or a
	ret
; AE6Bh. pos_y below D increments cell0 and stores E-1. pos_y at or above E decrements cell0 and stores D. pos_x below H decrements cell1 and stores L-1. pos_x at or above L increments cell1 and stores H. A position inside both windows returns carry.
nudge_xy:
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
	jr nudged
x_lo:
	inc (ix+actor.cell0)
	dec e
	ld (ix+actor.pos_y),e
	jr nudged
x_hi2:
	dec (ix+actor.cell0)
	ld (ix+actor.pos_y),d
	jr nudged
y_lo2:
	dec (ix+actor.cell1)
	dec l
	ld (ix+actor.pos_x),l
nudged:
	or a
	ret
; AE9Eh. The larger gap, from pos_y to field_19 or from pos_x to field_1a, selects the axis. The side that was below the field becomes A of 0..3, and dpos_1b runs.
axis_d:
	ld de,00000h
	ld a,(ix+actor.pos_y)
	sub (ix+actor.field_19)
	jr nc,dx_ok
	inc d
	neg
dx_ok:
	ld b,a
	ld a,(ix+actor.pos_x)
	sub (ix+actor.field_1a)
	jr nc,dy_ok
	inc e
	neg
dy_ok:
	cp b
	jr nc,use_y
	ld a,d
	and a
	ld a,000h
	jr z,dpos_1b
	inc a
	jr dpos_1b
use_y:
	ld a,e
	and a
	ld a,002h
	jr z,dpos_1b
	inc a
; AECBh. field_1b becomes A and the frame becomes A*2. The word for A is stored in the two dpos words, with zero fractions. Move becomes 3.
dpos_1b:
	ld (ix+actor.field_1b),a
	ld b,a
	add a,a
	ld (ix+actor.frame),a
	ld a,b
	ld hl,dpos_w
	call lookup_word
	xor a
	ld (ix+actor.dpos0),l
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos1),h
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.move),003h
	ret
dpos_w:
	defw 00fah, 0006h, 0fa00h, 0600h
; AEF4h. tick_52 and which_b run. B nonzero jumps to the word path in cell_b. Otherwise field_1b selects a compare of the actor position with 70h. Carry clear returns. Carry clears busy and sets the state to 0Ch.
aim_nc:
	call tick_52
	call which_b
	ld a,b
	and a
	jp nz,b_nz
	ld d,(ix+actor.pos_y)
	ld e,(ix+actor.pos_x)
	ld a,(ix+actor.field_1b)
	ld hl,cmp_w
	call dispatch_hl
	ret nc
	xor a
	ld (busy),a
	ld (ix+actor.state),00ch
	ret
cmp_w:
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
; AF32h. The frame becomes 8 and move is cleared. gas_room_on is cleared. gas_gauge_due and running_man_door_gone are set. running_man_gas becomes 2. clear_pages_04 and stub_93 run. pos_y becomes 80h and pos_x becomes 60h, and the state increments.
fr_08:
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
	call stub_93
	ld (ix+actor.pos_y),080h
	ld (ix+actor.pos_x),060h
	jp st_next
; AF59h. actor_cell returning NZ returns. pos_x within 20h, and pos_y within 50h of the player pos_y plus 28h, sets busy, compares stub_9c, and jumps to blit_55 with DE of 0610h.
near_ply:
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
	ld hl,stub_9c
	call cmp_stub
	ld de,00610h
	jp blit_55
; AF86h. text_step_04 returning Z calls text_box_close and increments the state.
e220_ad:
	call text_step_04
	ret nz
	call text_box_close
	jp st_next
; AF90h. The state becomes 20h and running_man_door_gone is cleared. screen_id of 2 stores 2 at D500h.
st_20b:
	ld (ix+actor.state),020h
	xor a
	ld (running_man_door_gone),a
	ld a,(screen_id)
	cp 002h
	ret nz
	ld a,002h
	ld (doors),a
	ret
; AFA4h. car_phase set jumps to alert_theme_clear. The byte at night_sight_on of 2 decrements and calls side_h. Another nonzero value stores 2 when edge_id is set. field_18 nonzero skips the dispatch. field_1f counts down and sets field_16 at 0. The state dispatches, then move_ld. State 3 through 6 calls alert_theme_arm. A state below 9 with field_18 of 0 jumps to 8728h. Otherwise field_18 counts down, fr_1d runs, a zero calls rel_fr, and the jump is to spr_kind.
night_sight_run:
	ld a,(car_phase)
	and a
	jp nz,alert_theme_clear
	ld hl,night_sight_on
	ld a,(hl)
	and a
	jp z,f1f_go
	cp 002h
	jr nz,d8_2
	dec (hl)
	call side_h
	jr f18_go
d8_2:
	ld a,(edge_id)
	and a
	jr z,f18_go
	ld (hl),002h
f18_go:
	ld a,(ix+actor.field_18)
	and a
	jr nz,f18_on
f1f_go:
	ld a,(ix+actor.field_1f)
	and a
	jr z,st_disp
	dec (ix+actor.field_1f)
	jr nz,st_disp
	ld (ix+actor.field_16),001h
st_disp:
	ld a,(ix+actor.state)
	ld hl,st_b32
	call dispatch_hl
	call move_ld
f18_on:
	ld a,(ix+actor.state)
	sub 003h
	cp 004h
	call c,alert_theme_arm
	ld a,(ix+actor.state)
	cp 009h
	jp nc,fill_dc28
	ld a,(ix+actor.field_18)
	and a
	jp z,fill_dc28
	call fr_1d
	dec (ix+actor.field_18)
	call z,rel_fr
	jp spr_kind
; B00Bh. field_1f becomes 8 and field_16 becomes 0. Move is copied from field_15 and the frame from field_1d.
rel_fr:
	ld (ix+actor.field_1f),008h
	ld (ix+actor.field_16),000h
	ld a,(ix+actor.field_15)
	ld (ix+actor.move),a
	ld a,(ix+actor.field_1d)
	ld (ix+actor.frame),a
	ret
; B020h. The frame is field_1d, plus 1 when field_18 is 2, 3, or 4.
fr_1d:
	ld b,(ix+actor.field_1d)
	ld a,(ix+actor.field_18)
	sub 002h
	cp 003h
	jr nc,st_1d
	inc b
st_1d:
	ld a,b
	ld (ix+actor.frame),a
	ret
st_b32:
	defw tmr_30, tmr_20c, script_call_over, arm_16, cell_wait, cell_fr, ply_wait
; B040h. The timer becomes 30h and busy becomes 1. story_night_sight_met is set and stub_ptr is cleared. corner_mark_start_04 runs with A of 0, and the state increments.
tmr_30:
	ld (ix+actor.timer),030h
	ld a,001h
	ld (busy),a
	ld hl,story_flags+(story_night_sight_met>>3)
	set 7-(story_night_sight_met&7),(hl)
	ld hl,00000h
	ld (stub_ptr),hl
	xor a
	call corner_mark_start_04
	jp st_b0
; B05Bh. The timer counts down. At or above 20h it returns. Below that, corner_mark_tick_04 runs. A timer of 0 calls corner_mark_stop_04 and stub_81, sets night_sight_on and script_call, calls seq_pick, and increments the state.
tmr_20c:
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 020h
	ret nc
	call corner_mark_tick_04
	ld a,(ix+actor.timer)
	and a
	ret nz
	call corner_mark_stop_04
	call stub_81
	ld a,001h
	ld (night_sight_on),a
	ld (script_call),a
	call seq_pick
	jp st_b0
; B080h. script_call and busy are cleared, the kind lookup runs, and the state increments.
script_call_over:
	xor a
	ld (script_call),a
	ld (busy),a
	call boss_fight_theme
	jp st_b0
; B08Dh. field_1e is reloaded. field_1f of 0 sets field_16. wait becomes 10h and side_h runs. field_1b of 0 sets the frame from the low 3 bits of rand_byte, runs fr_3 and wait_r, and increments the state. Otherwise 5955h runs and the state becomes 5.
arm_16:
	call rnd_1e
	ld a,(ix+actor.field_1f)
	and a
	jr nz,f16_nz
	ld (ix+actor.field_16),001h
f16_nz:
	ld (ix+actor.wait),010h
	call side_h
	ld a,(ix+actor.field_1b)
	and a
	jr nz,fr_05
	call rand_byte
	and 007h
	ld (ix+actor.frame),a
	call fr_3
	call wait_r
; B0B5h. The state increments.
st_b0:
	inc (ix+actor.state)
	ret
; B0B9h. expand_pager runs. The frame becomes (field_1b-1)*2, the state becomes 5, and fr_3 runs.
fr_05:
	call expand_pager
fr_05_loop:
	ld a,(ix+actor.field_1b)
	dec a
	add a,a
	ld (ix+actor.frame),a
	ld (ix+actor.state),005h
	jp fr_3
; B0CBh. field_1e becomes 30h plus the low 6 bits of 4256h.
rnd_1e:
	call rand_byte
	and 03fh
	add a,030h
	ld (ix+actor.field_1e),a
	ret
; B0D6h. field_1e counts down, and 0 reloads it. At or above 18h, every fourth tick jumps to the word for (cell0-1)*2+(cell1-7).
cell_jp:
	dec (ix+actor.field_1e)
	jr z,rnd_1e
	ld a,(ix+actor.field_1e)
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
	ld hl,jp_w
	call lookup_word
	jp (hl)
jp_w:
	defw stub_3c, stub_3e, stub_63, stub_3d
; B102h. cell_jp runs. field_1b set jumps to the frame update. Otherwise k5_box runs and wait counts down. actor_cell returning NZ sets state 3. A hit clears move, sets wait to 18h, and sets state 6.
cell_wait:
	call cell_jp
	ld a,(ix+actor.field_1b)
	and a
	jr nz,fr_05_loop
	call k5_box
	dec (ix+actor.wait)
	ret nz
	call actor_cell
	jp nz,st_3
	ld (ix+actor.move),000h
	ld (ix+actor.wait),018h
	ld (ix+actor.state),006h
	ret
; B125h. box_tick runs. boss_night_sight clears frame bit 0. Outside 18h..B7h by 08h..B7h, both dpos words are negated and the timer becomes 10h. A probe hit jumps to fr_hi. A timer of 0 jumps to fr_pick.
k5_box:
	call box_tick
	ld a,(ix+actor.kind)
	cp boss_night_sight
	jr nz,k5_fr
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+actor.frame),a
k5_fr:
	ld a,(ix+actor.pos_y)
	sub 018h
	cp 0a0h
	jr nc,out_win
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jr nc,out_win
	call probe_4
	ld a,c
	and a
	jp nz,fr_hi
	ld a,(ix+actor.timer)
	and a
	ret nz
	jp fr_pick
out_win:
	call neg_both
	ld (ix+actor.timer),010h
	ret
; B161h. field_1b is 0 when both cells match. Otherwise it is 1 plus the lowest set side bit: bit 0 cell0 is not to the left, bit 1 it is, bit 2 cell1 is above, bit 3 it is not.
side_h:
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
	jr z,st_1b
	inc c
sh_lp:
	rra
	jr c,st_1b
	inc c
	djnz sh_lp
st_1b:
	ld (ix+actor.field_1b),c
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
; B19Fh. cell_jp runs. field_1b of 0 sets state 3. Otherwise a position inside the window picks a frame from the cell and field_1b, and a probe hit does the same. Outside the window the cell and the position are nudged and the timer becomes 20h.
cell_fr:
	call cell_jp
	ld a,(ix+actor.field_1b)
	and a
	jp z,st_3
	ld a,(ix+actor.pos_y)
	sub 018h
	cp 0a7h
	jp nc,x_edge
	ld a,(ix+actor.pos_x)
	sub 008h
	cp 0b0h
	jp nc,y_edge
	ld a,(ix+actor.dpos0)
	and a
	ld a,(ix+actor.field_1b)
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
	jp fr_3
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
	jp fr_3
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
	jp fr_3
x_edge:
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
	jr tmr_55
y_edge:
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
tmr_55:
	ld (ix+actor.timer),020h
	call expand_pager
	jp side_h
; B27Dh. field_18 set returns. actor_cell returning NZ, or wait hitting 0, sets state 3. Every fourth count jumps to 9B40h.
ply_wait:
	ld a,(ix+actor.field_18)
	and a
	ret nz
	call actor_cell
	jr nz,st_3
	ld a,(ix+actor.wait)
	dec (ix+actor.wait)
	jr z,st_3
	and 003h
	ret nz
	jp b6_k
; B295h. The state becomes 3 and move becomes 3. wait_r then loads wait.
st_3:
	ld (ix+actor.state),003h
	ld (ix+actor.move),003h
; B29Dh. wait becomes 10h plus the low 5 bits of 4256h.
wait_r:
	call rand_byte
	and 01fh
	add a,010h
	ld (ix+actor.wait),a
	ret
; B2A8h. field_18 and field_19 copy the player position.
save_ph:
	call pos_pair
	ld (ix+actor.field_18),l
	ld (ix+actor.field_19),h
	ret
; B2B2h. in_44 returning carry clear jumps to alert_theme_clear. Otherwise bgm_boss_talk is stored, the state dispatches, move_ld runs, and alert_theme_arm runs.
predator_run:
	call in_44
	jp nc,alert_theme_clear
	ld hl,bgm_boss_talk
	call boss_intro_once
	ld a,(ix+actor.state)
	ld hl,jt_b2
	call dispatch_hl
	call move_ld
	jp alert_theme_arm
; B2CDh. fill_dc28 runs. field_14 of 0 jumps to 873Ch.
predator_draw:
	call fill_dc28
	ld a,(ix+actor.field_14)
	and a
	jp z,spr_kind_draw
	ret
; B2D8h. Carry clear when cell0 or cell1 is outside 4..5.
in_44:
	ld a,(cell0)
	sub 004h
	cp 002h
	ret nc
	ld a,(cell1)
	sub 004h
	cp 002h
	ret
jt_b2:
	defw busy_8, x_step, e220_0, mv_1b, roam_b, cell_tmr, cell_tmr2, fr_back
; B2F8h. busy becomes 1 and the frame becomes 8. story_predator_met is set, move becomes 1, dpos0 becomes 2, alert_theme_set runs, and the state increments.
busy_8:
	ld a,001h
	ld (busy),a
	ld (ix+actor.frame),008h
	ld hl,story_flags+(story_predator_met>>3)
	set 7-(story_predator_met&7),(hl)
	ld (ix+actor.move),a
	ld (ix+actor.dpos0),002h
	call alert_theme_set
; B310h. The state increments.
st_b3:
	inc (ix+actor.state)
	ret
; B314h. cell_3t and nudge_10 run. cell0 must match. pos_y at or above 18h clears field_14, and pos_y at or above 30h clears move, sets the frame to 1, blits DE of 0C50h, and increments the state.
x_step:
	call cell_3t
	call nudge_10
	ld a,(cell0)
	cp (ix+actor.cell0)
	ret nz
	ld a,(ix+actor.pos_y)
	cp 018h
	call nc,clr_14
	cp 030h
	ret c
	ld (ix+actor.move),000h
	ld (ix+actor.frame),001h
	ld de,00c50h
	call text_box_open
	jr st_b3
; B33Ch. field_14 is cleared.
clr_14:
	ld (ix+actor.field_14),000h
	ret
; B341h. pos_y outside 10h..C0h or pos_x outside 0Ch..B4h is nudged. Inside both windows returns carry. Carry clear jumps to 5955h.
nudge_10:
	ld de,010c1h
	ld hl,00cb5h
nudge_go:
	call nudge_xy
	ret c
	jp expand_pager
; B34Eh. The byte after text_open set returns. Otherwise busy is cleared, text_box_close runs, and the state increments.
e220_0:
	call text_step_04
	ld a,(text_open)
	and a
	ret nz
	xor a
	ld (busy),a
	call text_box_close
	jr st_b3
; B35Fh. field_16 becomes 1. kind_b runs, move becomes 1, the state increments, expand_pager runs, and the kind lookup runs.
mv_1b:
	ld a,001h
	ld (ix+actor.field_16),a
	call kind_b
	ld (ix+actor.move),001h
	call st_b3
	call expand_pager
	call boss_fight_theme
; B374h. The timer becomes the low 4 bits of rand_byte plus 4 when the kind is 0Ah, and plus 10h otherwise.
tmr_k:
	ld a,(ix+actor.kind)
	cp 00ah
	ld b,010h
	jr nz,tmr_add
	ld b,004h
tmr_add:
	call rand_byte
	and 00fh
	add a,b
	ld (ix+actor.timer),a
	ret
; B389h. near_60 returning carry clears move, sets the timer to 20h, and increments the state. Otherwise the actor walks until a probe hit or the timer expires, then reloads the timer and may arm field_1e.
roam_b:
	call near_60
	jp c,still_b
	call cell_3t
	call probe_on
	ld a,(ix+actor.frame)
	cp 002h
	ld a,003h
	jr c,hit_c
	ld a,00ch
hit_c:
	and c
	jr nz,hit_tm
	dec (ix+actor.timer)
	jr z,hit_tm
	call tog_13
	call nudge_10
	dec (ix+actor.wait)
	jr z,wait_10
	ld a,(ix+actor.wait)
	cp 010h
	ret nz
	ld a,(ix+actor.field_14)
	and a
	ret z
arm_1:
	call cell_68
	ld a,001h
st_7:
	ld (ix+actor.field_1e),a
	ld a,(ix+actor.frame)
	ld (ix+actor.field_1d),a
	ld (ix+actor.frame),008h
	ld (ix+actor.move),000h
	ld (ix+actor.timer),004h
	ld (ix+actor.state),007h
	ret
clr_14b:
	xor a
	ld (ix+actor.field_14),a
	jr st_7
; B3E3h. actor_cell returning NZ returns. field_14 set returns. Every fourth tick jumps to 6A73h.
cell_3t:
	call actor_cell
	ret nz
	ld a,(ix+actor.field_14)
	and a
	ret nz
	ld a,(tick)
	and 003h
	ret nz
	jp stub_1e
wait_10:
	call rand_byte
	and 01fh
	add a,010h
	ld (ix+actor.wait),a
f14_on:
	ld a,(ix+actor.field_14)
	and a
	jr z,arm_1
	jr clr_14b
hit_tm:
	call tmr_k
	ld a,(crouched)
	and a
	jr z,no_31
	call rand_byte
	and 003h
	ld b,a
	call rot_c
	call fr_c
	jr arm_1
no_31:
	call dir_b
	call fr_c
	jr f14_on
; B426h. The frame becomes C, and kind_b runs with that value.
fr_c:
	ld (ix+actor.frame),c
	ld a,c
	jp kind_b
; B42Dh. field_13 is FFh when tick bit 2 is clear, and 0 otherwise.
tog_13:
	ld a,(tick)
	and 004h
	ld a,0ffh
	jr z,fld_0
	xor a
fld_0:
	ld (ix+actor.field_13),a
	ret
; B43Bh. Move is cleared, the timer becomes 20h, and the state increments. field_14 set clears it and arms field_1e.
still_b:
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.timer),020h
	call st_b3
	call fr_ang
	ld a,(ix+actor.field_14)
	and a
	ret z
	jr clr_14b
; B450h. The byte from pair_dy, plus 10h and shifted, indexes eight frame bytes.
fr_ang:
	call pair_dy
	add a,010h
	rlca
	rlca
	rlca
	and 007h
	ld hl,fr8
	call lookup_byte
	ld (ix+actor.frame),a
	ret
fr8:
	defb 003h, 007h, 001h, 006h, 002h, 004h, 000h, 005h
; B46Ch. field_1b set counts down and returns carry clear. Otherwise carry means the player is within 60h on both axes, actor_cell matched, and crouched is 0.
near_60:
	ld a,(ix+actor.field_1b)
	and a
	jr z,cell_nz
	dec (ix+actor.field_1b)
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
; B49Ch. use_map_copy is set, probe_4 runs, and use_map_copy is cleared.
probe_on:
	ld hl,use_map_copy
	ld (hl),001h
	push hl
	call probe_4
	pop hl
	ld (hl),000h
	ret
; B4A9h. B is the cell0 side, then rot_c runs.
dir_b:
	call cell_dir
; B4ACh. Probe bits are shifted by B. Carry reloads B from the low 2 bits of C, flipped by R bit 0, and shifts again.
rot_c:
	push bc
	call probe_on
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
	jr c,rot_c
	rr b
	ccf
	rl b
	jr rot_c
; B4CAh. B is 0 or 1 from cell0 against the player cell. When the cells match, actor_cell1 returning Z uses band_b, and carry returns 2 or else 3.
cell_dir:
	ld a,(cell0)
	cp (ix+actor.cell0)
	jr z,cell_eq
	ld b,001h
	ret c
	dec b
	ret
cell_eq:
	call actor_cell1
	jr z,band_b
	ld b,002h
	ret c
	inc b
	ret
; B4E1h. B is 3 below 20h, 0 at or above E0h, 1 below 60h, 2 below A0h, and 0 otherwise, from the byte pair_dy returns.
band_b:
	call pair_dy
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
pair_dy:
	ld d,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	call pos_pair
	jp c86c3
; B504h. actor_cell returning NZ sets state 4. The timer counts down. near_60 returning carry reloads the timer to 20h and increments the state. Otherwise the frame is refreshed and every fourth tick jumps to 9B19h. The timer hitting 0 sets field_1b to 10h and state 4.
cell_tmr:
	call actor_cell
	jr nz,st_4b
	dec (ix+actor.timer)
	jr z,f1b_10
	call near_60
	jr nc,tmr_20g
	ld a,(ix+actor.field_17)
	and a
	jr nz,f1b_10
	call fr_ang
	call save_ph
tick_4:
	ld a,(tick)
	and 003h
	ret nz
	jp b8_ae
tmr_20g:
	ld (ix+actor.timer),020h
	jp st_b3
f1b_10:
	ld (ix+actor.field_1b),010h
	jr st_4b
; B535h. actor_cell returning NZ sets state 4. The timer counts down through the fourth-tick jump, and 0 sets state 4.
cell_tmr2:
	call actor_cell
	jr nz,st_4b
	dec (ix+actor.timer)
	jr nz,tick_4
st_4b:
	ld (ix+actor.state),004h
	jp no_31
; B546h. The timer counts down. Move becomes 3, the frame is restored from field_1d, and the state becomes 4. field_1e set stores 1 in field_14. Otherwise cell_68 runs.
fr_back:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.move),003h
	ld a,(ix+actor.field_1d)
	ld (ix+actor.frame),a
	ld (ix+actor.state),004h
	ld a,(ix+actor.field_1e)
	and a
	jr z,cell_68
	ld (ix+actor.field_14),001h
	ret
; B563h. actor_cell returning NZ returns. Otherwise the jump is to stub_68.
cell_68:
	call actor_cell
	ret nz
	jp stub_68
; B56Ah. A state below 5 returns. Otherwise spr_kind runs.
big_boss_draw:
	ld a,(ix+actor.state)
	cp 005h
	ret c
	jp spr_kind
; B573h. big_boss_on of 0 returns. bgm_boss_talk is stored. gfx_id set returns. Otherwise the state dispatches and move_ld runs.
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
	ld hl,jt_b58
	call dispatch_hl
	jp move_ld
jt_b58:
	defw big_boss_wait_cartridge, tmr_1110, scr_1, e220_s, scr_6, tick_tmr, wipe_big, wipe_back
	defw roam_bit, fr_pick2, tmr_f18, tmr_f18b, hold_clr, fe_go, fc_go, tick_win
	defw tog_fr, tmr_20f, busy_20c
; B5B5h. Big Boss does not come before Snake has picked up the cartridge Grey Fox left.
; Then stub_89 runs, the timer becomes 8, busy becomes 1, and the state increments.
big_boss_wait_cartridge:
	ld a,(rec_cartridge)
	and a
	ret z
	call stub_89
	ld (ix+actor.timer),008h
	ld a,001h
	ld (busy),a
	jr st_b5
; B5C8h. A timer of 0 runs e220_z. Z clears busy, sets D509h, and increments the state. Otherwise the timer counts down and text_box_open runs with DE of 1110h.
tmr_1110:
	ld a,(ix+actor.timer)
	and a
	jr z,e220_s
	dec (ix+actor.timer)
	ret nz
	jr blit_11
; B5D4h. e220_z returning Z clears busy, sets D509h, and increments the state.
e220_s:
	call e220_z
	ret nz
	ld (busy),a
	inc a
	ld (0d509h),a
; B5DFh. The state increments.
st_b5:
	inc (ix+actor.state)
	ret
; B5E3h. screen_id must be 1. busy becomes 1 and the state increments.
scr_1:
	ld a,(screen_id)
	dec a
	ret nz
	ld a,001h
	ld (busy),a
	call st_b5
blit_11:
	ld de,01110h
	jp text_box_open
; B5F6h. text_step_04 returning NZ returns. Z calls text_box_close and returns A of 0.
e220_z:
	call text_step_04
	ret nz
	call text_box_close
	xor a
	ret
; B5FFh. text_step_04 returning NZ returns. Z calls text_box_close_wide and returns A of 0.
e220_q:
	call text_step_04
	ret nz
	call text_box_close_wide
	xor a
	ret
; B608h. screen_id must be 6. The frame becomes 4, busy and field_16 are set, story_big_boss_met is set, the timer becomes 20h, move becomes 2, dpos1 becomes FFFFh, bgm_boss_intro runs, and the state increments.
scr_6:
	ld a,(screen_id)
	cp 006h
	ret nz
	ld (ix+actor.frame),004h
	ld a,001h
	ld (busy),a
	ld (ix+actor.field_16),a
	ld hl,story_flags+(story_big_boss_met>>3)
	set 7-(story_big_boss_met&7),(hl)
	ld (ix+actor.timer),020h
	ld (ix+actor.move),002h
	ld (ix+actor.dpos1),0ffh
	ld (ix+actor.dpos_x_frac),000h
	call bgm_boss_intro
	jr st_b5
; B634h. tick_f11 runs. The timer counts down, then move is cleared, the frame becomes 2, the timer becomes 20h, and the state increments.
tick_tmr:
	call tick_f11
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.move),000h
	ld (ix+actor.frame),002h
	ld (ix+actor.timer),020h
	jr st_b5
; B649h. The timer counts down and blit_kind2 runs with DE of 126Ch. At 0, e220_q returning Z copies the screen aside, clears it, and draws two strips.
wipe_big:
	ld a,(ix+actor.timer)
	and a
	jr z,e220_w
	dec (ix+actor.timer)
	ret nz
	ld de,0126ch
	jp blit_kind2
e220_w:
	call e220_q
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
	jp st_b5
; B69Bh. portraits_tick_04 runs. e220_q returning Z turns the screen off, copies the other page back, turns the screen on, and returns to the walk.
wipe_back:
	call portraits_tick_04
	call e220_q
	ret nz
	call screen_off
	xor a
	ld (busy),a
	ld (ix+actor.field_0f),a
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
	call tmr_k
	call fr_3
	call boss_fight_theme
	jp st_b5
; B6D8h. hit_b returning carry clear clears move and increments the state. Otherwise a probe bit or a timer of 0 reloads the frame, and the actor is nudged while the timer counts.
roam_bit:
	call hit_b
	jp nc,mv_0
	call tick_f11
	call probe_on
	ld a,(ix+actor.frame)
	rrca
	and 003h
	inc a
	ld b,a
bit_rr:
	rr c
	djnz bit_rr
	jr c,hit_f
	dec (ix+actor.timer)
	jr z,hit_f
	ld de,020c1h
	ld hl,008b9h
	jp nudge_go
hit_f:
	call fr_c2
	call actor_cell
	ret nz
	inc (ix+actor.field_0f)
	ld a,(ix+actor.field_0f)
	and 003h
	ret nz
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_18),a
	ld (ix+actor.timer),020h
	ld (ix+actor.state),00ah
	ld a,(ix+actor.frame)
	and 0feh
	ld (ix+actor.field_1b),a
	ret
; B728h. dir_b runs and the frame becomes C*2. The timer is then reloaded.
fr_c2:
	call dir_b
	ld a,c
	add a,a
	ld (ix+actor.frame),a
; B730h. The timer is reloaded and fr_3 runs.
fr_tmr:
	call tmr_k
	jp fr_3
mv_0:
	ld (ix+actor.move),000h
	jp st_b5
; B73Dh. actor_cell returning NZ returns carry. Otherwise B is the byte at the frame index and the jump is to 84A4h.
hit_b:
	call actor_cell
	jr nz,scf_ret
	ld a,(ix+actor.frame)
	ld hl,fr16
	call add_hl_a
	ld b,(hl)
	jp range_z
scf_ret:
	scf
	ret
fr16:
	defb 006h, 006h, 002h, 002h, 004h, 004h, 000h, 000h
	defb 005h, 007h, 003h, 001h, 005h, 003h, 001h, 007h
; B761h. field_17 set picks a random frame. Otherwise hit_b returning carry sets move to 3 and decrements the state. Carry clear jumps to b8_ad every fourth tick.
fr_pick2:
	ld a,(ix+actor.field_17)
	and a
	jr z,hit_c2
fr_rnd:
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
	call fr_tmr
	jr mv_3
hit_c2:
	call hit_b
	jr c,mv_3
	ld a,(tick)
	and 003h
	ret nz
	jp b8_ad
mv_3:
	ld (ix+actor.move),003h
	dec (ix+actor.state)
	ret
; B797h. field_17 set picks a random frame. hit_b returning carry clear clears move and increments the state. The timer counts down and updates the frame from field_18 and field_1b.
tmr_f18:
	ld a,(ix+actor.field_17)
	and a
	jr nz,fr_rnd
	call hit_b
	jr nc,mv_0
	dec (ix+actor.timer)
	jr z,st_8b
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	ld a,(ix+actor.field_18)
	inc (ix+actor.field_18)
	rra
	ld b,000h
	jr nc,fr_addb
	rra
	ld b,008h
	jr nc,fr_addb
	inc b
fr_addb:
	ld a,(ix+actor.field_1b)
	add a,b
	ld (ix+actor.frame),a
	ret
; B7C6h. field_17 set picks a random frame. hit_b returning carry sets state 8. Carry clear jumps to b8_ad every fourth tick.
tmr_f18b:
	ld a,(ix+actor.field_17)
	and a
	jr nz,fr_rnd
	call hit_b
	jr c,st_8b
	ld a,(tick)
	and 003h
	ret nz
	jp b8_ad
st_8b:
	ld (ix+actor.state),008h
	jp fr_c2
; B7E1h. Move, field_16, op_id, player_state, and hold are cleared. busy and step_frame are set, the timer becomes 0Ch, the frame becomes 80h, 11h bytes at DC10h are filled with E0h, and the state increments.
hold_clr:
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_16),a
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
	jp st_b5
; B811h. unpack_fe00 and stub_14 run, the state increments, and the jump is to snake_colors_ab.
fe_go:
	call unpack_fe00
	call stub_14
	call st_b5
	jp snake_colors_ab
; B81Dh. The timer counts down. Every fourth tick increments the frame. At 0, unpack_fc80 runs, a dpos word is stored, move becomes 3, the frame becomes 14h, the timer becomes C0h, the state increments, stub_64 runs, and the jump is to 9D2Ah.
fc_go:
	dec (ix+actor.timer)
	jr z,fc_arm
	ld a,(ix+actor.timer)
	and 003h
	ret nz
	inc (ix+actor.frame)
	ret
fc_arm:
	push ix
	call unpack_fc80
	pop ix
	call probe_4
	call dpos_r
	ld (ix+actor.move),003h
	ld (ix+actor.frame),014h
	ld (ix+actor.timer),0c0h
	call st_b5
	call stub_64
	jp bc_0a30
; B84Eh. C's bits pick one of four dpos words. The fractions are cleared.
dpos_r:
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
	jr nc,st_dw
	ld a,d
	inc a
	and 003h
	ld d,a
	jr d_lp
st_dw:
	ld a,d
	ld hl,dpos4
	call lookup_word
	xor a
	ld (ix+actor.dpos_x_frac),a
	ld (ix+actor.dpos1),l
	ld (ix+actor.dpos_y_frac),a
	ld (ix+actor.dpos0),h
	ret
dpos4:
	defw 00ffh, 0001h, 0ff00h, 0100h
; B882h. tick_f11 runs. dpos0 set and pos_y outside 18h..BBh jumps to neg_dpos0. dpos0 clear and pos_x outside 0Ch..B3h jumps to neg_dpos1. A probe hit negates both dpos words. Otherwise a timer low 5 bits of 0 reloads the dpos word.
tick_win:
	call tick_f11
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
	call dpos_r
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
	jr fr_16
; B8EAh. The timer counts down. Every eighth tick toggles frame bit 0. At 0 the frame becomes 16h, the timer becomes 40h, and the state increments.
tog_fr:
	dec (ix+actor.timer)
	jr z,fr_16
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	ld a,(ix+actor.frame)
	rra
	ccf
	rla
	ld (ix+actor.frame),a
	ret
fr_16:
	ld (ix+actor.frame),016h
	ld (ix+actor.timer),040h
st_jp:
	jp st_b5
; B90Ah. The timer counts down. At 20h the jump is to 9D34h. At 0 the state increments.
tmr_20f:
	dec (ix+actor.timer)
	ld a,(ix+actor.timer)
	cp 020h
	jp z,bc_8d30
	and a
	ret nz
	jp st_b5
; B91Ah. busy is cleared and the state becomes 20h.
busy_20c:
	xor a
	ld (busy),a
	ld (ix+actor.state),020h
	ret
; B923h. grey_fox_on of 0 returns. Otherwise the state dispatches and move_ld runs.
grey_fox_run:
	ld a,(grey_fox_on)
	and a
	ret z
	ld a,(ix+actor.state)
	ld hl,jt_b934
	call dispatch_hl
	jp move_ld
jt_b934:
	defw fr_18, tmr_d, e220_fr, x_5e, y_8, scr_3, scr_2d, blit_f10
	defw box_e, clr_k, probe_mv, tmr_f0, tick_fr, st_nop, st_nop, st_nop
	defw busy_c, copy_60, sat_d8, page_cd, ply_68, aa_20
; B960h. The frame is cleared, busy becomes 1, the timer becomes 18h, and the state increments.
fr_18:
	xor a
	ld (ix+actor.frame),a
	inc a
	ld (busy),a
	ld (ix+actor.timer),018h
	jp st_upb
; B96Fh. The timer counts down. At 0, text_box_open runs with D of 9 and E of 10h.
tmr_d:
	dec (ix+actor.timer)
	ret nz
	ld d,009h
	jp blit_e
; B978h. e220_z returning Z clears the timer, sets D509h and busy, sets the frame to 2, runs fr_3, and increments the state.
e220_fr:
	call e220_z
	ret nz
	ld (ix+actor.timer),a
	inc a
	ld (0d509h),a
	ld (busy),a
	ld (ix+actor.frame),002h
	call fr_3
	jp st_upb
; B990h. vdp_7, tick_f11, and nudge_20 run. cell0 of 2 and pos_y at or above 5Eh set the frame to 4, run fr_3, and increment the state.
x_5e:
	call vdp_7
	call tick_f11
	call nudge_20
	ld a,(ix+actor.cell0)
	cp 002h
	ret nz
	ld a,(ix+actor.pos_y)
	cp 05eh
	ret c
	ld (ix+actor.frame),004h
	call fr_3
	jp st_upb
; B9AFh. Nudge pos_y to 20h..C0h and pos_x to 08h..B8h.
nudge_20:
	ld de,020c1h
	ld hl,008b9h
	jp nudge_xy
; B9B8h. vdp_7 and nudge_20 run. cell1 of 8 and pos_x below 50h clear move and busy, set the frame to 6, call call_mark_open_04, and increment the state.
y_8:
	call vdp_7
	call nudge_20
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
	jr st_upb
; B9DAh. gear_dropped of FFh writes VDP register 7 with 0Fh. Otherwise the timer increments, and every eighth tick writes 0Ah.
vdp_7:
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
; B9F3h. vdp_7 runs. gear_dropped must be FFh and screen_id must be 3. D509h becomes 1, the frame becomes 6, and the state increments.
scr_3:
	call vdp_7
	ld a,(gear_dropped)
	inc a
	ret nz
	ld a,(screen_id)
	cp 003h
	ret nz
	ld a,001h
	ld (0d509h),a
	ld (ix+actor.frame),006h
	jr st_upb
; BA0Ch. screen_id must be 2. busy is set, story_grey_fox_met is set, stub_81 runs, the timer becomes 10h, and the state increments.
scr_2d:
	ld a,(screen_id)
	cp 002h
	ret nz
	ld a,001h
	ld (busy),a
	ld hl,story_flags+(story_grey_fox_met>>3)
	set 7-(story_grey_fox_met&7),(hl)
	call stub_81
	ld (ix+actor.timer),010h
	jr st_upb
; BA25h. The timer counts down and text_box_open runs with DE of 0F10h. At 0, e220_z returning Z sets field_16, runs arm_04 with DE of 6060h, and increments the state.
blit_f10:
	ld a,(ix+actor.timer)
	and a
	jr z,e220_f
	dec (ix+actor.timer)
	ret nz
	ld de,00f10h
	jp text_box_open
e220_f:
	call e220_z
	ret nz
	ld (ix+actor.field_16),001h
	ld de,06060h
	call arm_04
	jr st_upb
; BA45h. tick_04 runs. pop_box set returns. Otherwise text_box_open runs with D of 13h and E of 10h, and the state increments.
box_e:
	call tick_04
	ld a,(pop_box)
	and a
	ret nz
	ld d,013h
blit_e:
	ld e,010h
	call text_box_open
; BA54h. The state increments.
st_upb:
	inc (ix+actor.state)
; BA57h. Return without changing the state.
st_nop:
	ret
; BA58h. e220_z returning Z clears busy, field_11, and field_0f. The kind lookup and call_mark_open_04 run, and the state increments.
clr_k:
	call e220_z
	ret nz
	ld (busy),a
	ld (ix+actor.field_11),a
	ld (ix+actor.field_0f),a
	call boss_fight_theme
	call call_mark_open_04
	call st_upb
zero_fr:
	xor a
	jr both_fr
; BA71h. A is 1. band_fr stores the frame and kind_b runs.
one_fr:
	ld a,001h
both_fr:
	call band_fr
	ld a,b
	jp kind_b
; BA7Ah. band_b runs. A set flips bit 0 of B. field_18 and the frame become that value.
band_fr:
	push af
	call band_b
	pop af
	and a
	jr z,st_18
	rr b
	ccf
	rl b
st_18:
	ld (ix+actor.field_18),b
	ld a,b
	add a,a
	ld (ix+actor.frame),a
	ret
; BA90h. f17_c returning NZ returns. A probe hit clears the frame path. Otherwise the actor walks until it is close, then move is cleared, the timer becomes 18h, and the state increments.
probe_mv:
	call f17_c
	ret nz
	call probe_4
	ld a,(ix+actor.dpos0)
	and a
	ld a,003h
	jr nz,msk_d
	ld a,00ch
msk_d:
	and c
	jr nz,zero_fr
	call tick_f11
	call pos_de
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
	jr c,still_18
far_ax:
	call pos_de
	ld a,(ix+actor.field_18)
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
	jp zero_fr
still_18:
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_0f),a
	ld (ix+actor.timer),018h
	jp st_upb
; BAF1h. D is the player pos_y, E is the actor pos_y, L is the actor pos_x, and H is the player pos_x.
pos_de:
	call pos_pair
	ld d,l
	ld l,(ix+actor.pos_x)
	ld e,(ix+actor.pos_y)
	ret
; BAF1h is pos_de. This frame step plays song 09h. tmr_f0 reaches it,
; and so does a punch into an open cell (sfx_punch).
fr_8b:
	call band_b
	ld a,008h
	add a,b
	ld (ix+actor.frame),a
	jp sfx_punch
; BB08h. field_17 of 0 returns Z. Otherwise the state becomes 0Ch and the frame is stepped.
f17_c:
	ld a,(ix+actor.field_17)
	and a
	ret z
	ld (ix+actor.state),00ch
	call f0_rnd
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
	jp kind_b
fr_sub8:
	sub 008h
	jr fr_add2
; BB2Eh. field_0f becomes 1 plus the low 2 bits of 4256h.
f0_rnd:
	call rand_byte
	and 003h
	inc a
	ld (ix+actor.field_0f),a
	ret
; BB38h. f17_c returning NZ returns. The timer counts down. Every fourth tick updates the frame. At 0 the state increments, unless rand_byte bit 0 jumps to state 0Ah.
tmr_f0:
	call f17_c
	ret nz
	dec (ix+actor.timer)
	jr z,tmr_z
	ld a,(ix+actor.timer)
	and 003h
	ret nz
	ld a,(ix+actor.field_0f)
	inc (ix+actor.field_0f)
	rra
	jr nc,fr_8b
	xor a
	jp band_fr
tmr_z:
	call rand_byte
	rra
	jr c,st_0ab
	call one_fr
	call f0_rnd
	jp st_upb
; BB63h. tick_f11 runs. axis_30 returning carry returns. field_0f counts down to the zero-frame path. Otherwise the frame indexes four bytes and kind_b runs.
tick_fr:
	call tick_f11
	call axis_30
	ret c
	dec (ix+actor.field_0f)
	jr z,st_0ab
	ld a,(ix+actor.frame)
	rrca
	and 003h
	ld hl,fr4
	call lookup_byte
	add a,a
	ld (ix+actor.frame),a
	ld a,(hl)
	jp kind_b
fr4:
	defb 002h, 003h, 001h, 000h
st_0ab:
	ld (ix+actor.state),00ah
	jp zero_fr
; BB8Eh. dpos0 set tests pos_y against 58h. dpos0 clear tests pos_x against 48h. Carry when the position is within 30h above that base.
axis_30:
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
; BBA2h. Move, corner_mark_on, and incoming_call are cleared. busy is set, the frame becomes 0Ch, the timer becomes 20h, clear_pages_04 and stub_93 run, and the state increments.
busy_c:
	xor a
	ld (ix+actor.move),a
	ld (corner_mark_on),a
	ld (incoming_call),a
	inc a
	ld (busy),a
	ld (ix+actor.frame),00ch
	ld (ix+actor.timer),020h
	call clear_pages_04
	call stub_93
	jp st_upb
; BBC1h. The timer counts down. The other page is copied, span_04 runs with DE of 6060h, and the state increments.
copy_60:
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
	jp st_upb
; BBD9h. tick_04 runs. pop_box set returns. Otherwise the sprites are rebuilt, grey_fox_on becomes 2, and the state increments.
sat_d8:
	call tick_04
	ld a,(pop_box)
	and a
	ret nz
	call stub_a0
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
	jp st_upb
; BC4Ah. portraits_tick_04 runs. e220_q returning Z turns the screen off, fills CD00h, and copies the page back on.
page_cd:
	call portraits_tick_04
	call e220_q
	ret nz
	call screen_off
	ld hl,0cd00h
	ld bc,000ffh
	call fill_byte
	xor a
	call row_a
	ld a,001h
	call row_a
	xor a
	ld (ix+actor.field_0f),a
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
	jp st_upb
; BC9Fh. A is passed to line_y. An HMMV of 0Ah by 08h clears DC30h, then line_y runs at DB30h.
row_a:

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
; BCB5h. tick_04 runs. pop_box set returns. Otherwise the player is placed at 68h,70h facing 3, the actor pos_x becomes 50h, the timer becomes 10h, grey_fox_on becomes 1, and the sprites are cleared.
ply_68:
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
	jp st_upb
; BCE8h. The timer counts down. At 0, grey_fox_on is cleared and the state becomes 20h.
aa_20:
	dec (ix+actor.timer)
	ret nz
	xor a
	ld (grey_fox_on),a
	ld (ix+actor.state),020h
	ret
; BCF5h. pager_index must be 13h and screen_id must be 5. Bank 0C is mapped, idx0 becomes 0706h, and bank_0c.tile_24 runs. bosses+020h+actor.state at or above 0Fh calls pos_10 on the slot at bosses+020h. The return is through pair 04.
pg_13:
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
	call nc,pos_10
	pop ix
	jp after_123_pair_04
; BD26h. pos_y and pos_x minus 10h are passed to bank_0c.row_4 with HL of 743Dh and BC of 0402h.
pos_10:
	ld a,(ix+actor.pos_x)
	sub 010h
	ld d,a
	ld a,(ix+actor.pos_y)
	sub 010h
	ld e,a
	ld hl,bank_0c.ids_16+8
	ld bc,00402h
	jp bank_0c.row_4
; BD3Bh. A state at or above 0Fh jumps to 8728h. Any other state jumps to spr_kind.
pettrovich_draw:
	ld a,(ix+actor.state)
	cp 00fh
	jp nc,fill_dc28
	jp spr_kind
; BD46h. screen_id must be 5. The state dispatches and move_ld runs.
pettrovich_run:
	ld a,(screen_id)
	cp 005h
	ret nz
	ld a,(ix+actor.state)
	ld hl,jt_bd58
	call dispatch_hl
	jp move_ld
jt_bd58:
	defw clr_room, tmr_09, fr_step, arm_17, y_98b, x_38b, blit_15b, arm_5a
	defw go_81, go_250, blit_16b, arm_dpos, near_dy, walk_dir, cell_inc, mark_7
	defw tmr_page, bit5_go, x_80b, blit_17, arm_f6, tmr_b12
; BD84h. D500h, D510h, and byte 0 of collapse_slots are cleared: the trap floor of this screen is off during the scene. busy is set, story_petro_met_again is set, the timer becomes 10h, the frame becomes 4, stub_9f is compared, and stub_hold becomes B4h.
clr_room:
	xor a
	ld (collapse_slots),a
	ld (doors),a
	ld (0d510h),a
	inc a
	ld (busy),a
	ld hl,story_flags+(story_petro_met_again>>3)
	set 7-(story_petro_met_again&7),(hl)
	ld (ix+actor.timer),010h
	ld (ix+actor.frame),004h
	ld hl,stub_9f
	call cmp_stub
	ld a,0b4h
	ld (stub_hold),a
	jr st_bdf
; BDACh. The timer counts down. At 0 it becomes 9, field_0f is cleared, and the state increments.
tmr_09:
	dec (ix+actor.timer)
	ret nz
	ld (ix+actor.timer),009h
	ld (ix+actor.field_0f),000h
	jr st_bdf
; BDBAh. The timer counts down. Every eighth tick steps the frame by 2. At 0, text_box_open runs with DE of 1460h and the state increments.
fr_step:
	dec (ix+actor.timer)
	jr z,d_14
	ld a,(ix+actor.timer)
	and 007h
	ret nz
	inc (ix+actor.field_0f)
	ld a,(ix+actor.field_0f)
	add a,a
	ld (ix+actor.frame),a
	ret
; BDD0h. D is 14h. Falls into the blit with E of 60h.
d_14:
	ld d,014h
; BDD2h. E is 60h. text_box_open runs and the state increments.
blit_60:
	ld e,060h
; BDD4h. text_box_open runs and the state increments.
blit_arm:
	call text_box_open
	jr st_bdf
; BDD9h. text_step_04 returning Z calls text_box_close, sets handler 17h, clears busy, sets the frame to 2, runs fr_3, stores 4 in dir, and increments the state.
arm_17:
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
	call fr_3
	ld a,004h
; BDF6h. dir becomes A and the state increments.
set_dir:
	ld (dir),a
; BDF9h. The state increments.
st_bdf:
	inc (ix+actor.state)
	ret
; BDFDh. step_ab runs. pos_x at or above 98h stores 1 in dir and increments the state.
y_98b:
	call step_ab
	ld a,(pos_x)
	cp 098h
	ret c
	ld a,001h
	jr set_dir
; BE0Ah. step_ab runs. pos_y below 38h sets walk_over, stores 3 in dir, and increments the state.
x_38b:
	call step_ab
	ld a,(pos_y)
	cp 038h
	ret nc
	ld a,001h
	ld (walk_over),a
	ld a,003h
	jr set_dir
; BE1Ch. step_ab runs, busy is set, and text_box_open runs with DE of 1560h.
blit_15b:
	call step_ab
	ld a,001h
	ld (busy),a
	ld d,015h
	jr blit_60
; BE28h. step_ab runs. text_step_04 returning Z calls text_box_close, sets the timer to 5Ah, calls snd_fade_all, and increments the state.
arm_5a:
	call step_ab
	call text_step_04
	ret nz
	call text_box_close
	ld (ix+actor.timer),05ah
	call snd_fade_all
	jr st_bdf
; BE3Bh. The timer counts down. At 0, corner_mark_start_04 runs with A of 0, stub_05 and stub_81 run, the timer becomes 20h, and the state increments.
go_81:
	dec (ix+actor.timer)
	ret nz
	xor a
	call corner_mark_start_04
	call stub_05
	call stub_81
	ld (ix+actor.timer),020h
	jr st_bdf
; BE4Fh. corner_mark_tick_04 runs. The timer counts down. At 0, corner_mark_stop_04 runs, script_call becomes 1, seq_pick runs with A of 2, and the state increments.
go_250:
	call corner_mark_tick_04
	dec (ix+actor.timer)
	ret nz
	call corner_mark_stop_04
	ld a,001h
	ld (script_call),a
	inc a
	call seq_pick
	jr st_bdf
; BE64h. bgm_boss_talk runs and text_box_open runs with DE of 1660h.
blit_16b:
	call bgm_boss_talk
	ld d,016h
	jp blit_60
; BE6Ch. text_step_04 returning Z calls text_box_close. The timer becomes 20h, handler 17h is set, busy is cleared, the frame becomes 6, dpos_3 runs with A and B of 3, dir becomes 2, stub_05 runs, and the kind lookup runs.
arm_dpos:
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
	call dpos_3
	ld a,002h
	call set_dir
	call stub_05
	jp boss_fight_theme
; BE95h. petro_walk of 0 returns. A value of 1 runs tick_f11 until pos_y reaches 50h, then petro_walk increments and the frame becomes 4. Any other value runs tick_f11 until pos_x is below 70h, then the frame becomes 6 and move and petro_walk are cleared.
step_ab:
	ld a,(petro_walk)
	and a
	ret z
	dec a
	jr nz,y_70b
	call tick_f11
	ld a,(ix+actor.pos_y)
	cp 050h
	ret c
	ld hl,petro_walk
	inc (hl)
	ld (ix+actor.frame),004h
	jp fr_3
y_70b:
	call tick_f11
	ld a,(ix+actor.pos_x)
	cp 070h
	ret nc
	ld (ix+actor.frame),006h
	xor a
	ld (ix+actor.move),a
	ld (petro_walk),a
	ret
; BEC6h. pos_x within 5 of the actor returns past the check. A hit clears field_11 and busy, sets walk_over and field_16, runs drop_id, and increments the state.
near_dy:
	ld a,(pos_x)
	sub (ix+actor.pos_x)
	jr nc,dy_5
	neg
dy_5:
	cp 005h
	ret nc
	xor a
	ld (ix+actor.field_11),a
	ld (busy),a
	inc a
	ld (walk_over),a
	ld (ix+actor.field_16),a
	call drop_id
	jp st_bdf
; BEE7h. equipped_item outside 0Ah..0Bh returns. Otherwise it is cleared. resume_state bit 0 is stored in player_state and op_id, and 46F2h paints 99h.
drop_id:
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
; BF08h. field_11 counts up. Every 40h counts, player_health set calls 9D20h. dir selects a word that is added to the player position, and the frame becomes dir+7.
walk_dir:
	ld a,(ix+actor.field_11)
	inc (ix+actor.field_11)
	and 03fh
	jr nz,dir_add
	ld a,(player_health)
	and a
	call nz,bc_0918
dir_add:
	ld a,(dir)
	ld b,a
	ld hl,walk_dirs-2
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
; BF39h. dy, dx per dir from 1.
walk_dirs:
	defb 000h, 0fah, 0fch, 000h, 0feh, 003h, 0feh, 0f6h
; BF41h. actor_cell returning NZ returns. A match increments the state.
cell_inc:
	call actor_cell
	ret nz
	jp st_bdf
; BF48h. Move and field_16 are cleared, the timer becomes 18h, D500h becomes 2, D510h becomes 0Dh, story_petro_done is set, and the state increments.
mark_7:
	xor a
	ld (ix+actor.move),a
	ld (ix+actor.field_16),a
	ld (ix+actor.timer),018h
	ld a,002h
	ld (doors),a
	ld a,00dh
	ld (0d510h),a
	ld hl,story_flags+(story_petro_done>>3)
	set 7-(story_petro_done&7),(hl)
	jp st_bdf
; BF65h. idx0 becomes 0706h. vram_page is flipped, pos_10 runs under bank 0C, and the page is restored. petro_down becomes FFh.
page_flip:
	ld hl,00706h
	ld (idx0),hl
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call page_6000_0c
	call pos_10
	call after_123_pair_04
	pop af
	pop hl
	ld (hl),a
	ld a,0ffh
	ld (petro_down),a
	ret
; BF86h. The timer counts down. stub_93, stub_hl_04, cmp_stub, and fill_dc28 run, page_flip runs, and the state increments.
tmr_page:
	dec (ix+actor.timer)
	ret nz
	call stub_93
	call stub_hl_04
	call cmp_stub
	call fill_dc28
	call page_flip
	jp st_bdf
; BF9Ch. The trap floor goes off again. story_has_cartridge clear returns. Otherwise story_cartridge_scene is set, dir becomes 2, handler 17h is set, and the state increments.
bit5_go:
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
	jp st_bdf
; BFB8h. pos_y below 80h returns. Otherwise busy and walk_over are set, dir becomes 4, stub_9d is compared, and the state increments.
x_80b:
	ld a,(pos_y)
	cp 080h
	ret c
	ld a,001h
	ld (busy),a
	ld (walk_over),a
	ld a,004h
	ld (dir),a
	ld hl,stub_9d
	call cmp_stub
	jp st_bdf
; BFD4h. text_box_open runs with DE of 1718h and the state increments.
blit_17:
	ld de,01718h
	jp blit_arm
; BFDAh. text_step_04 returning Z calls text_box_close and snd_fade_all, sets the timer to 20h, and increments the state.
arm_f6:
	call text_step_04
	ret nz
	call text_box_close
	call snd_fade_all
	ld (ix+actor.timer),020h
	jp st_bdf
; BFEBh. A timer of 0 turns the trap floor on and jumps to ff_b14e. Otherwise it counts down and the jump is to 6B12h.
tmr_b12:
	ld a,(ix+actor.timer)
	and a
	jr z,pettrovich_floor_on
	dec (ix+actor.timer)
	ret nz
	jp stub_05
; BFF8h. The trap floor of this screen (collapse_slots) works again.
pettrovich_floor_on:
	ld a,001h
	ld (collapse_slots),a
	jp ff_b14e
