; Bank 09 at A000h. page_a000_09 maps this window.

; A000h. Takes off with the hang glider: equipped, on the terrace (pager 0Dh screen 5)
; at the edge (pos_y below 28h), up held, the wind north and wind_known set. Lands on
; the Tower's rear.
glider_take_off:
	ld a,(equipped_item)
	cp 009h
	ret nz
	ld a,(pager_index)
	cp 00dh
	ret nz
	ld a,(screen_id)
	cp 005h
	ret nz
	ld a,(wind_known)
	or a
	ret z
	ld a,(wind_dir)
	dec a
	ret nz
	ld a,(pos_y)
	cp 028h
	ret nc
	ld a,(input)
	and 001h
	ret z
	call phase_09
	call bgm_glider_launch
	ld hl,cell0
	ld (hl),001h
	inc hl
	ld (hl),006h
	ld hl,story_flags+(story_not_gliding>>3)
	res 7-(story_not_gliding&7),(hl)
	xor a
	ld (cold_on),a
	ld a,00ah
	call set_pager_09
	ld a,001h
glider_take_off_skip:
	ld (stub_hold),a
	ld hl,bgm_glider
	ld (stub_ptr),hl
	ld a,004h
	ld (player_state),a
	xor a
	ld (glider_tick),a
	call clr_dc0
	call glider_start
	jp hdr_ba0f
; A061h. Snake flies: from the bottom of the screen, Y C4h and X 40h.
glider_start:
	ld hl,glider_on
	ld (hl),001h
	inc hl
	ld (hl),000h
	inc hl
	ld (hl),0c4h
	inc hl
	ld (hl),040h
; A06Fh. Returns.
ret_09:
	ret
; A070h. Fills 10h bytes at DC00h with E0h.
clr_dc0:
	ld hl,sprite_attr
	ld a,0e0h
	ld bc,0000fh
	jp fill_with
; A07Bh. One frame of the flight, on the Tower's rear only.
glider_fly:
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(glider_on)
	or a
	ret z
	call glider_run
	ld a,(glider_on)
	or a
	call nz,ret_09
	jp two_7_09
; A093h. Counts glider_tick and runs the step.
glider_run:
	ld hl,glider_tick
	inc (hl)
	ld a,(glider_step)
	call dispatch_a
	defw glider_climb
	defw glider_last_climb
	defw glider_descend
	defw glider_landed
; A0A5h. Step 0, up, swaying. At the top edge the next screen comes. Screen 7 goes to
; step 1.
glider_climb:
	ld a,(screen_id)
	cp 007h
	jr z,glider_step_next
	call glider_sway
	call glider_up
	ld a,(hl)
	cp 0cch
	ret c
	cp 0d1h
	ret nc
	ld (hl),0c8h
	ld a,001h
	ld (edge_id),a
	ret
glider_step_next:
	ld hl,glider_step
	inc (hl)
	ret
; A0C6h. 4 pixels right, or left while bit 5 of glider_tick is set, every other frame.
glider_sway:
	ld hl,glider_x
	ld a,(glider_tick)
	rla
	rla
	rla
	jr c,glider_sway_left
	ld b,004h
	jr glider_move_add
glider_sway_left:
	ld b,0fch
	jr glider_move_add
; A0D9h. 2 pixels left.
glider_left:
	ld b,0feh
	ld hl,glider_x
	jr glider_move_add
; A0E0h. 3 pixels down.
glider_down:
	ld b,003h
	jr glider_move_y
; A0E4h. 3 pixels up. Every move is made every other frame.
glider_up:
	ld b,0fdh
glider_move_y:
	ld hl,glider_y
glider_move_add:
	ld a,(glider_tick)
	rra
	ret c
	ld a,(hl)
	add a,b
	ld (hl),a
	ret
; A0F2h. Step 1, up screen 7 as far as Y 78h.
glider_last_climb:
	call glider_sway
	call glider_up
	ld a,(hl)
	cp 078h
	ret nc
	jr glider_step_next
; A0FEh. Step 2, down to the left behind the edge at Y C0h, where he lands
; (sfx_glider_land).
glider_descend:
	call glider_down
	call glider_left
	ld a,(glider_y)
	cp 0c0h
	ret c
	call glider_step_next
	jp sfx_glider_land
; A110h. Step 3, waits until the glider's song has ended. Then the glider's record is
; empty, Snake walks again, the cold is over and the crevasse is behind him.
glider_landed:
	ld hl,glider_song_over
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	ld hl,rec_glider
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,glider_on
	ld (hl),a
	ld hl,pos_y_frac
	ld (hl),a
	inc hl
	ld (hl),0ffh
	ld hl,player_state
	ld (hl),015h
	ld hl,last_dir
	ld a,001h
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,story_flags+(story_cold_cured>>3)
	set 7-(story_cold_cured&7),(hl)
	inc hl
	set 7-(story_crevasse_crossed&7),(hl)
	ld hl,story_flags+(story_crevasse_ahead>>3)
	res 7-(story_crevasse_ahead&7),(hl)
	ld hl,story_flags+(story_cold_uncured>>3)
	res 7-(story_cold_uncured&7),(hl)
	ld hl,story_flags+(story_not_gliding>>3)
	set 7-(story_not_gliding&7),(hl)
	call reload_gfx
	call two_09b
	ld hl,0d8a4h
	call hud_slot_blank_09
	ld hl,area_music
	ld (hl),007h
	jp bgm_outdoors
; A163h. scene_id set returns. Runs the equipped_item 2 steps. story_holly_free or story_holly_rescued set returns. Otherwise clears follower_c and may arm the record at 6070h.
scan_a:
	ld a,(scene_id)
	or a
	ret nz
	call id2_a
	call id2_b
	ld a,(story_flags+(story_holly_free>>3))
	and (080h>>(story_holly_free&7))|(080h>>(story_holly_rescued&7))
	ret nz
	ld a,(follower_c)
	or a
	call nz,on_d8
	ld hl,follower_c
	ld (hl),000h
	call z_26
	ret nz
	ld hl,follower_c
	ld de,06070h
	ld bc,00201h
	call rec_8
	call hdr_b3a6
	jp draw_follower_c_09
; A196h. Calls 6F72h. equipped_item 1 jumps to 858Dh.
on_d8:
	call yymm_09
	ld a,(equipped_item)
	dec a
	jp z,list_09a
	ret
; A1A1h. scene_id set returns. Runs the room steps. On pager 11h screen 5, helicopter_wait counts down.
scan_b:
	ld a,(scene_id)
	or a
	ret nz
	call open_7
	call room_8
	call in_94
	call room_a
	call low_a0
	call in_60
	call scr_12
	call no_edge
	ld a,(story_flags)
	bit 7-(story_last_stand&7),a
	ret z
	ld a,(scene_id)
	or a
	ret nz
	ld a,(story_flags+(story_helicopter_came>>3))
	bit 7-(story_helicopter_came&7),a
	ret nz
	ld a,(pager_index)
	cp 011h
	ret nz
	ld a,(screen_id)
	cp 005h
	ret nz
	ld hl,(helicopter_wait)
	ld a,h
	or l
	jr z,scan_b_skip
	dec hl
	ld (helicopter_wait),hl
	ret
scan_b_skip:
	ld hl,helicopter_state
	ld a,(hl)
	or a
	jr nz,scan_b_skip2
	ld (hl),001h
scan_b_skip2:
	call store_02_09
	ld hl,helicopter_state
	ld a,(hl)
	cp 002h
	jr nz,scan_b_skip3
	xor a
	ld (ammo_endless),a
scan_b_skip3:
	ld a,(helicopter_due)
	or a
	ret z
	call any_6
	ret c
	xor a
	ld (hold),a
	inc a
	ld (step_frame),a
	ld (text_box_narrow),a
	ld hl,player_state
	ld (hl),a
	inc hl
	ld (hl),a
	ld a,story_helicopter_came
	call set_story_09
	ld c,009h
	call arm_40
	ld hl,sprite_attr+068h
	ld a,0e0h
	ld bc,00017h
	call fill_with
	ld hl,scene_wait
	ld (hl),020h
	call snd_stop_sfx
	jp blit_0c_09
; A239h. Calls kind_6 and keeps IX.
any_6:
	push ix
	call kind_6
	pop ix
	ret
; A241h. Carry when any of the six shots kinds is set.
kind_6:
	ld ix,shots
	ld b,006h
kind_6_loop:
	ld a,(ix+actor.kind)
	or a
	jr z,kind_6_skip
	scf
	ret
kind_6_skip:
	ld de,00010h
	add ix,de
	djnz kind_6_loop
	or a
	ret
; A258h. equipped_item must be 2. story_petro_met returns. gfx_id 2Ah and cell1 of 8 arm the record at 1060h.
id2_a:
	ld a,(equipped_item)
	cp 002h
	ret nz
	ld a,(story_flags+(story_petro_met>>3))
	bit 7-(story_petro_met&7),a
	ret nz
	ld hl,follower_b
	ld (hl),000h
	call z_2a
	ret nz
	ld hl,follower_b
	ld de,01060h
	ld bc,00301h
	call rec_8
	jp draw_follower_b_09
; A27Ch. story_petro_met returns. The same gfx test arms that record, sets dir 2, and jumps to 8C82h.
open_7:
	ld a,(story_flags+(story_petro_met>>3))
	bit 7-(story_petro_met&7),a
	ret nz
	call z_2a
	ret nz
	ld a,story_petro_met
	call set_story_09
	ld hl,story_flags+(story_petro_ahead>>3)
	res 7-(story_petro_ahead&7),(hl)
	ld hl,follower_b
	ld de,01060h
	ld bc,00301h
	call rec_8
	call draw_follower_b_09
	ld a,002h
	ld (dir),a
	dec a
	ld hl,text_box_narrow
	ld (hl),a
	ld c,a
	call arm_40
	jp blit_pos_09
; A2B0h. Returns Z for gfx_id 2Ah and cell1 of 8.
z_2a:
	ld a,(gfx_id)
	cp 02ah
	ret nz
	ld a,(cell1)
	cp 008h
	ret
; A2BCh. Pager 8 screen 0Ch with follow_mode of 2. Sets dir 1 and jumps to 8C8Ah.
room_8:
	ld a,(story_flags+(story_waterway_rest>>3))
	rla
	rla
	ret c
	ld a,(follow_mode)
	cp 002h
	ret nz
	ld a,(pager_index)
	cp 008h
	ret nz
	ld a,(screen_id)
	cp 00ch
	ret nz
	ld a,story_waterway_rest
	call set_story_09
	ld a,001h
	ld (dir),a
	ld c,002h
	call arm_40
	ld a,001h
	ld (text_box_narrow),a
	jp blit_7c_09
; A2EBh. equipped_item 2 returns. Otherwise arms the record at follower_a from 4D9Dh.
id2_b:
	ld a,(equipped_item)
	cp 002h
	ret z
	call gfx_18
	ret nz
	ld hl,follower_a
	ld de,04d9dh
	ld bc,00201h
	call rec_8
	jp draw_follower_a_09
; A304h. pos_y in 94h..A3h and pos_x in 3Ch..64h arms follower_a+follower.dir and jumps to A571h, which clears the six shots slots and the sprites.
in_94:
	ld a,(natasha_joined)
	or a
	ret nz
	call gfx_18
	ret nz
	ld a,(pos_y)
	cp 094h
	ret c
	cp 0a4h
	ret nc
	ld a,(pos_x)
	cp 03ch
	ret c
	cp 065h
	ret nc
	xor a
	ld (theme_tail_on),a
	ld c,003h
	call arm_40
	ld a,(dir)
	dec a
	xor 001h
	inc a
	ld hl,follower_a+follower.dir
	ld (hl),a
	ld a,001h
	ld (natasha_joined),a
	call blit_4c_09
	call clr_60
	jp scene_clear_shots
; A341h. Returns Z for gfx_id 18h and cell1 of 8, unless story_natasha_met is set.
gfx_18:
	ld a,(story_flags+(story_natasha_met>>3))
	bit 7-(story_natasha_met&7),a
	ret nz
	ld a,(gfx_id)
	cp 018h
	ret nz
	ld a,(cell1)
	cp 008h
	ret
; A353h. Pager 0Ah screen 4. Copies two records, sets the position, and jumps to sfx_duct_beat.
room_a:
	ld a,(story_flags+(story_waterway_rest>>3))
	bit 7-(story_waterway_rest&7),a
	ret z
	bit 7-(story_bridge_reached&7),a
	ret nz
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(screen_id)
	cp 004h
	ret nz
	ld hl,follower_a
	ld de,064bch
	ld bc,00101h
	call rec_8
	ld hl,follower_b
	ld d,084h
	call rec_8
	ld a,e
	push af
	call sweep_09
	pop af
	ld (pos_y),a
	ld a,074h
	ld (pos_x),a
	ld a,001h
	ld (dir),a
	ld (step_frame),a
	ld (text_box_narrow),a
	call snake_colors_a_09
	call draw_follower_a_09
	call draw_follower_b_09
	ld a,story_bridge_reached
	call set_story_09
	ld c,004h
	call arm_40
	call blit_0c_09
	call clr_60
	jp sfx_duct_beat
; A3B1h. pos_y below A0h and pos_x in 68h..7Fh on pager 0Ah screen 4. Stores 3 at follower_a+follower.dir and jumps to snd_stop_loop.
low_a0:
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	ret z
	ld a,(story_flags+(story_natasha_dead>>3))
	bit 7-(story_natasha_dead&7),a
	ret nz
	ld a,(pager_index)
	cp 00ah
	ret nz
	ld a,(screen_id)
	cp 004h
	ret nz
	ld a,(pos_y)
	cp 0a0h
	ret nc
	ld a,(pos_x)
	cp 068h
	ret c
	cp 080h
	ret nc
	ld a,story_natasha_dead
	call set_story_09
	ld c,005h
	call arm_40
	ld a,003h
	ld (follower_a+follower.dir),a
	ld hl,natasha_face_tick
	ld (hl),000h
	call clr_60
	jp snd_stop_loop
; A3F2h. pos_y in 60h..8Fh and pos_x in 50h..6Fh. Stores a dir bit at DFDE and jumps to 8C9Ah.
in_60:
	ld a,(story_flags+(story_holly_free>>3))
	and 060h
	ret nz
	bit 7-(story_holly_free&7),a
	ret nz
	bit 7-(story_holly_rescued&7),a
	ret nz
	call z_26
	ret nz
	ld a,(pos_y)
	cp 060h
	ret c
	cp 090h
	ret nc
	ld a,(pos_x)
	cp 050h
	ret c
	cp 070h
	ret nc
	ld a,story_holly_rescued
	call set_story_09
	ld hl,story_flags+(story_holly_captive>>3)
	res 7-(story_holly_captive&7),(hl)
	ld c,006h
	call arm_40
	ld a,(dir)
	dec a
	xor 001h
	inc a
	ld hl,follower_c+follower.dir
	ld (hl),a
	call clr_60
	jp blit_4c_09
; A434h. Returns Z for gfx_id 26h and screen 2.
z_26:
	ld a,(gfx_id)
	cp 026h
	ret nz
	ld a,(screen_id)
	cp 002h
	ret
; A440h. Pager 12h screen 0Ch with pos_y below 91h. Fills walker_y and calls arm_40 with C = 7.
scr_12:
	ld a,(story_flags+(story_holly_back>>3))
	bit 7-(story_holly_back&7),a
	ret nz
	ld a,(pager_index)
	cp 012h
	ret nz
	ld a,(screen_id)
	cp 00ch
	ret nz
	ld a,(pos_y)
	cp 091h
	ret nc
	ld a,001h
	ld (step_frame),a
	call unpack_fc00
	ld hl,walker_y
	ld (hl),0beh
	inc l
	ld a,(pos_x)
	ld (hl),a
	inc l
	ld (hl),000h
	inc l
	ld (hl),001h
	ld a,story_holly_back
	call set_story_09
	call clr_60
	ld c,007h
	jp arm_40
; A47Dh. edge_id set returns. Pager 11h screen 5 with pos_y below 9Eh sets step_frame and calls arm_40 with C = 8.
no_edge:
	ld a,(edge_id)
	or a
	ret nz
	ld a,(story_flags)
	bit 7-(story_last_stand&7),a
	ret nz
	ld a,(pager_index)
	cp 011h
	ret nz
	ld a,(screen_id)
	cp 005h
	ret nz
	ld a,(pos_y)
	cp 09eh
	ret nc
	ld a,001h
	ld (step_frame),a
	ld a,story_last_stand
	call set_story_09
	ld c,008h
; A4A6h. Stores C at scene_id, clears the next four bytes, and sets seq_id to 5.
arm_40:
	xor a
	ld hl,scene_id
	ld (hl),c
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	ld a,005h
	ld (seq_id),a
	ret
; A4B9h. Clears the six shots slots and 18h sprite bytes at DC04h.
clr_60:
	ld hl,shots
	ld bc,0005fh
	call fill_byte
	ld hl,sprite_attr+4
	ld bc,00017h
	ld a,0e0h
	jp fill_with
; A4CDh. Writes C, 1, E, D, and B into the eight bytes at HL.
rec_8:
	xor a
	ld (hl),c
	inc l
	ld (hl),001h
	inc l
	ld (hl),a
	inc l
	ld (hl),e
	inc l
	ld (hl),a
	inc l
	ld (hl),d
	inc l
	ld (hl),b
	inc hl
	ld (hl),a
	ret
; A4DFh. Runs one array of texts. At scene_talk_step 4 it clears that byte and advances scene_step.
scene_talk:
	call scene_talk_run
	ld hl,scene_talk_step
	ld a,(hl)
	cp 004h
	ret c
	ld (hl),000h
	ld hl,scene_step
	inc (hl)
	ret
; A4F0h. scene_talk_step selects the step. 4 returns. 2 and 3 count scene_wait down. 0 opens text scene_line of the array.
scene_talk_run:
	ld a,(scene_talk_step)
	dec a
	jr z,scene_text_wait
	dec a
	jr z,scene_text_pause
	dec a
	jr z,scene_text_end
	dec a
	ret z
	ld a,(scene_line)
	ld b,a
	add a,a
	add a,b
	call page_8000_32
	call lookup_word_skip
	call add_hl_a
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	call after_123_a000_09
	call text_box_redraw_09
; A517h. Increments scene_talk_step.
scene_text_next:
	ld hl,scene_talk_step
	inc (hl)
	ret
scene_text_wait:
	push hl
	call text_step_09
	pop hl
	ld a,(text_open)
	or a
	ret nz
	ld a,(scene_line)
	ld b,a
	add a,a
	add a,b
	call page_8000_32
	call lookup_word_skip
	call add_hl_a
	inc hl
	inc hl
	ld a,(hl)
	cp 0ffh
	jr z,scene_text_last
	ld (scene_wait),a
	ld hl,scene_line
	inc (hl)
	call after_123_a000_09
	jp scene_text_next
scene_text_last:
	inc hl
	ld a,(hl)
	ld (scene_wait),a
	call after_123_a000_09
	call scene_text_next
	jp scene_text_next
scene_text_pause:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld hl,scene_talk_step
	ld (hl),000h
	ret
scene_text_end:
	ld hl,scene_wait
	dec (hl)
	ret nz
	xor a
	ld (scene_line),a
	ld a,004h
	ld (scene_talk_step),a
	ret
scene_clear_shots:
	ld hl,shots
	ld bc,0005fh
	call fill_byte
	jp clear_sprites
; A57Dh. Copies a C0h square from (0, 0) onto the other page.
save_c0:
	ld h,000h
	ld l,h
	ld d,h
	ld e,l
	ld bc,0c0c0h
	jp hmmm_to_other
; A588h. Clears the follower_c record. story_petro_met returns. Otherwise clears the eight bytes at follower_b.
follower_b_clear:
	call follower_c_clear
	ld a,(story_flags+(story_petro_met>>3))
	bit 7-(story_petro_met&7),a
	ret nz
	ld hl,follower_b
	ld bc,00007h
	jp fill_byte
; A59Ah. story_holly_free or story_holly_rescued set returns. Otherwise clears the eight bytes at follower_c.
follower_c_clear:
	ld a,(story_flags+(story_holly_free>>3))
	and (080h>>(story_holly_free&7))|(080h>>(story_holly_rescued&7))
	ret nz
	ld hl,follower_c
	ld bc,00007h
	jp fill_byte
; A5A9h. Waits on the VDP, runs the scene_id step, and jumps to 67F5h.
frame_a:
	call flip_sat
	call snake_colors_b_09
	call vdp_wait
	call strip_follower_c_09
	call vdp_wait
	call step_c1
	call draw_follower_c_09
	jp upload_sat
; A5C1h. Runs the scene_id step between the two 8C calls.
step_c1:
	call go_40
	call tick_log_09
	call snake_colors_a_09
	jp draw_followers_09
; A5CDh. scene_id minus 1 selects the step. The first step is the scene_step dispatch.
go_40:
	ld a,(scene_id)
	dec a
	call dispatch_a
	defw go_41
	defw go_41b
	defw go_3
	defw go_4
	defw go_5
	defw go_6
	defw go_7
	defw go_8
	defw go_9
; A5E6h. scene_step selects one of eight steps.
go_41:
	ld a,(scene_step)
	call dispatch_a
	defw h41_0
	defw h41_1
	defw h41_2
	defw h41_3
	defw h41_4
	defw card5_give
	defw h41_6
	defw h41_7
; A5FCh. Sets dir to 2, calls snd_fade_music, and advances scene_step.
h41_0:
	ld a,002h
	ld (dir),a
	call snd_fade_music
	jr inc_41
; A606h. On even ticks, pos_y at or above 60h is pulled down and dir becomes 3.
h41_1:
	ld a,(tick)
	rra
	ret c
	call commit_step_09
	ld b,060h
	ld hl,pos_y
	ld a,(hl)
	cp b
	ret c
	ld (hl),b
	ld a,003h
	ld (dir),a
	jr inc_41
; A61Eh. On even ticks, pos_x below 20h is pushed up, follower_b+follower.dir becomes 4, and snd_silence is called.
h41_2:
	ld a,(tick)
	rra
	ret c
	call commit_step_09
	ld b,020h
	ld hl,pos_x
	ld a,(hl)
	cp b
	ret nc
	ld (hl),b
	ld a,004h
	ld (follower_b+follower.dir),a
	call snd_silence
	jr inc_41
; A639h. Calls bgm_reunion and advances scene_step.
h41_3:
	call bgm_reunion
	jr inc_41
; A63Eh. HL is 800Ch. Jumps to scene_talk.
h41_4:
	ld hl,bank_32_33.slots_800c
	jp scene_talk
; A644h. Card 5. Then follower_b leaves.
card5_give:
	call text_box_restore_09
	ld a,001h
	ld hl,rec_card5
	ld (hl),a
	inc hl
	ld (hl),a
	inc a
	ld (follower_b),a
inc_41:
	ld hl,scene_step
	inc (hl)
	ret
; A658h. pos_x plus 20h below follower_b+follower.pos_x stores 3 at follower_b+follower.dir and follower_b.
h41_6:
	ld a,(follower_b+follower.pos_x)
	ld b,a
	ld a,(pos_x)
	add a,020h
	cp b
	ret nc
	ld a,003h
	ld (follower_b+follower.dir),a
	ld (follower_b),a
	jr inc_41
; A66Dh. Clears scene_id and text_box_narrow, stores 2 at follow_mode, and fills the block at C0D4h.
h41_7:
	xor a
	ld (scene_id),a
	ld (text_box_narrow),a
	ld a,002h
	ld (follow_mode),a
	ld hl,0c0d4h
	ld bc,0402ch
	xor a
	ld d,a
	call hmmv
	call snd_stop_sfx
	call run_stub_09
	ld hl,bgm_facility
	ld (stub_ptr),hl
	ld hl,stub_hold
	ld (hl),0ffh
	ret
; A696h. scene_step selects one of fifteen steps.
go_41b:
	ld a,(scene_step)
	call dispatch_a
	defw s6_0
	defw s6_1
	defw s6_2
	defw s6_3
	defw s6_4
	defw s6_5
	defw s6_6
	defw s6_7
	defw s6_8
	defw s6_9
	defw s6_a
	defw s6_b
	defw s6_c
	defw s6_d
	defw s6_e
; A6BAh. Sets dir to 1. On even ticks, pos_y below 3Eh advances scene_step.
s6_0:
	ld a,001h
	ld (dir),a
	ld a,(tick)
	rra
	ret c
	call commit_step_09
	ld a,(pos_y)
	cp 03eh
	ret nc
; A6CDh. Increments scene_step.
inc_e1:
	ld hl,scene_step
	inc (hl)
	ret
; A6D2h. HL is 8014h. Jumps to scene_talk.
s6_1:
	ld hl,bank_32_33.slots_800c+8
	jp scene_talk
; A6D8h. Stores 2 at follower_a, follower_b, and follower_b+follower.dir, dir 3, and 4 at follower_a+follower.dir, then calls 8CAAh.
s6_2:
	ld a,002h
	ld (follower_a),a
	ld (follower_b),a
	ld (follower_b+follower.dir),a
	inc a
	ld (dir),a
	inc a
	ld (follower_a+follower.dir),a
	call inc_e1
	jp text_box_restore_09
; A6F1h. Steps pos_x toward 50h. follower_b+follower.pos_y of E0h clears follower_b and advances scene_step.
s6_3:
	call lift_50
	ld a,(follower_a+follower.pos_x)
	cp 070h
	jr c,s6_3_skip
	ld a,001h
	ld (follower_a),a
	ld hl,follower_a+follower.dir
	ld (hl),003h
s6_3_skip:
	ld a,(follower_b+follower.pos_y)
	cp 0e0h
	ret nz
	xor a
	ld (follower_b),a
	ld (follower_b+follower.shown),a
	jr inc_e1
; A714h. pos_x other than 50h, on every fourth tick, is pushed up to 50h and dir becomes 4.
lift_50:
	ld a,(pos_x)
	cp 050h
	ret z
	ld a,(tick)
	and 003h
	ret nz
	call commit_step_09
	ld a,(pos_x)
	cp 051h
	ret nc
	ld hl,05000h
	ld (pos_x_frac),hl
	ld a,001h
	ld (step_frame),a
	ld a,004h
	ld (dir),a
	jp snd_fade_all
; A73Ch. Stores 80h at scene_wait, clears follower_a+follower.shown, and advances scene_step.
s6_4:
	ld hl,scene_wait
	ld (hl),080h
	xor a
	ld (follower_a+follower.shown),a
	call save_10
	call list_b9e1
	call grid_b9e7
	call hold_8
	jp inc_e1
; A754h. Stores 4 at op_id, 1 at hold, and 8 at pose_id.
hold_8:
	ld a,004h
	ld (op_id),a
	ld a,001h
	ld (hold),a
	ld a,008h
	ld (pose_id),a
	ret
; A764h. Copies the 10h square at (68h, 37h) to (DCh, C0h) on the other page.
save_10:
	call box_10
	jp hmmm_to_other
; A76Ah. Copies that square back.
load_10:
	call box_10
	ex de,hl
	jp hmmm_from_other
; A771h. HL is (68h, 37h), DE is (DCh, C0h), and BC is 10h by 10h.
box_10:
	ld hl,06837h
	ld de,0dcc0h
	ld bc,01010h
	ret
; A77Bh. Counts scene_wait down. At 0 it clears follower_a+follower.shown, copies the C0h square to the other page, and clears that square.
s6_5:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call inc_e1
	call follower_a_hide
	call save_c0
	jp clear_c0_page
; A78Ch. Draws the two rectangles and advances scene_step.
s6_6:
	call colors_914_09
	xor a
	call list_93e5_09
	ld a,009h
	call list_93e5_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,009h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	call bgm_pettrovich
	call blit_pos_09
	jp inc_e1
; A7B3h. Calls portraits_tick_09 and jumps to scene_talk with HL = 800Eh.
s6_7:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+2
	jp scene_talk
; A7BCh. Calls portraits_tick_09, stores 1 at text_box_narrow, and advances scene_step.
s6_8:
	call portraits_tick_09
	call copy_bed8_09
	ld a,001h
	ld (text_box_narrow),a
	jp inc_e1
; A7CAh. Calls portraits_tick_09 and jumps to scene_talk with HL = 8012h.
s6_9:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+6
	jp scene_talk
; A7D3h. Calls portrait_clear_09 for 0 and 1, restores the block, and advances scene_step.
s6_a:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call copy_bed8_09
	call colors_id_09
	call hold_8
	call load_c0
	jp inc_e1
; A7EBh. Copies the C0h square at (0, 0) back from the other page.
load_c0:
	ld hl,00000h
	ld e,l
	ld d,h
	ld bc,0c0c0h
	jp hmmm_from_other
; A7F6h. Stores the follower_b+follower.pos_y record and advances scene_step.
s6_b:
	ld a,001h
	ld (text_box_narrow),a
	ld (follower_b+follower.shown),a
	ld (follower_b+follower.dir),a
	inc a
	ld (follower_b),a
	ld hl,follower_b+follower.pos_y
	ld (hl),0beh
	inc l
	inc l
	ld (hl),060h
	jp inc_e1
; A811h. follower_b+follower.pos_y below 60h copies resume_state into player_state and op_id and advances scene_step.
s6_c:
	ld a,(follower_b+follower.pos_y)
	cp 060h
	ret nc
	ld a,001h
	ld (follower_b),a
	call load_10
	ld a,(resume_state)
	ld (player_state),a
	ld (op_id),a
	xor a
	ld (hold),a
	inc a
	ld (step_frame),a
	ld (follower_a+follower.shown),a
	inc a
	ld (dir),a
	ld hl,story_flags+(story_waterway_rested>>3)
	set 7-(story_waterway_rested&7),(hl)
	call blit_pos_09
	jp inc_e1
; A842h. HL is 8010h. Jumps to scene_talk.
s6_d:
	ld hl,bank_32_33.slots_800c+4
	jp scene_talk
; A848h. Clears scene_id and text_box_narrow, stores 3 at follow_mode, and jumps to 6BE8h.
s6_e:
	call text_box_restore_09
	xor a
	ld (scene_id),a
	ld (text_box_narrow),a
	ld a,003h
	ld (follow_mode),a
	call load_by_id
	call show_list_09
	call run_stub_09
	jp snd_fade_all
; A863h. scene_step selects one of thirteen steps.
go_3:
	ld a,(scene_step)
	call dispatch_a
	defw g3_0
	defw g3_1
	defw g3_2
	defw g3_3
	defw g3_4
	defw g3_5
	defw g3_6
	defw g3_7
	defw g3_8
	defw g3_9
	defw g3_a
	defw g3_b
	defw g3_c
; A883h. HL is 8016h. Jumps to scene_talk.
g3_0:
	ld hl,bank_32_33.slots_800c+10
	jp scene_talk
; A889h. Copies the C0h square, clears it, and clears follower_a+follower.shown.
g3_1:
	call text_box_restore_09
	call save_c0
	call clear_c0_page
	call follower_a_hide
; A895h. Increments scene_step.
inc_3:
	ld hl,scene_step
	inc (hl)
	ret
; A89Ah. Clears follower_a+follower.shown, saves op_id at scene_op_id, and stores 0Dh.
follower_a_hide:
	xor a
	ld (follower_a+follower.shown),a
; A89Eh. Saves op_id at scene_op_id and stores 0Dh.
snake_hide:
	ld hl,op_id
	ld a,(hl)
	ld (scene_op_id),a
	ld (hl),00dh
	ret
; A8A8h. Sets follower_a+follower.shown and restores op_id from scene_op_id.
follower_a_show:
	ld a,001h
	ld (follower_a+follower.shown),a
; A8ADh. Stores scene_op_id at op_id.
snake_show:
	ld a,(scene_op_id)
	ld hl,op_id
	ld (hl),a
	ret
; A8B5h. Draws the two rectangles and calls bgm_confession.
g3_2:
	call colors_914_09
	xor a
	call list_93e5_09
	ld a,009h
	call list_93e5_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,009h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	call bgm_confession
	jr inc_3
; A8D8h. Calls portraits_tick_09 and jumps to scene_talk with HL = 8018h.
g3_3:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+12
	jp scene_talk
; A8E1h. Stores 1 at incoming_call and 4 at seq_id, then advances scene_step.
g3_4:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call copy_bed8_09
	call list_8002
	ld a,001h
	ld (incoming_call),a
	call radio_open
	ld a,004h
	ld (seq_id),a
	jr inc_3
; A8FFh. Sets follower_a+follower.shown, calls blit_4c_09, and advances scene_step.
g3_5:
	call follower_a_show
	call blit_4c_09
	jr inc_3
; A907h. HL is 801Ah. Jumps to scene_talk.
g3_6:
	ld hl,bank_32_33.slots_800c+14
	jp scene_talk
; A90Dh. Sets dir to 4, stores 4 at follower_a+follower.dir and 2 at follower_a, and advances scene_step.
g3_7:
	call text_box_restore_09
	ld a,004h
	ld (dir),a
	ld (follower_a+follower.dir),a
	ld a,001h
	ld (step_frame),a
	inc a
	ld (follower_a),a
	jp inc_3
; A924h. follower_a+follower.pos_x at or above ADh stores 1 at follower_a+follower.dir and advances scene_step.
g3_8:
	ld a,(follower_a+follower.pos_x)
	cp 0adh
	ret c
	ld a,001h
	ld (follower_a+follower.dir),a
	jp inc_3
; A932h. follower_a+follower.pos_y below 4Dh stores 1 at follower_a and advances scene_step.
g3_9:
	ld a,(follower_a+follower.pos_y)
	cp 04dh
	ret nc
	ld a,001h
	ld (follower_a),a
	jp inc_3
; A940h. Stores 2 at follower_a+follower.dir and advances scene_step.
g3_a:
	ld a,002h
	ld (follower_a+follower.dir),a
	jp inc_3
; A948h. HL is 801Ch. Jumps to scene_talk.
g3_b:
	ld hl,bank_32_33.slots_800c+16
	jp scene_talk
; A94Eh. Clears scene_id, calls snd_stop_sfx and run_stub_09, and stores FFh at stub_hold.
g3_c:
	call text_box_restore_09
	xor a
	ld (scene_id),a
	call snd_stop_sfx
	call run_stub_09
	ld hl,stub_hold
	ld (hl),0ffh
	ret
; A961h. scene_step selects one of sixteen steps.
go_4:
	ld a,(scene_step)
	call dispatch_a
	defw g4_0
	defw g4_1
	defw g4_2
	defw g4_3
	defw g4_4
	defw g4_5
	defw g4_6
	defw g4_7
	defw g4_8
	defw g4_9
	defw g4_a
	defw g4_b
	defw g4_c
	defw g4_d
	defw g4_e
	defw g4_f
; A987h. Calls snd_fade_music, stores B4h at scene_wait, and advances scene_step.
g4_0:
	call snd_fade_music
	ld hl,scene_wait
	ld (hl),0b4h
	jr inc_4
; A991h. Counts scene_wait down. At 0 it calls bgm_outdoors and advances scene_step.
g4_1:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call bgm_outdoors
	jr inc_4
; A99Bh. HL is 8022h. Jumps to scene_talk.
g4_2:
	ld hl,bank_32_33.slots_800c+22
	jp scene_talk
; A9A1h. Calls text_box_restore_09, stores 2 at follower_b, and advances scene_step.
g4_3:
	call text_box_restore_09
	ld a,002h
	ld (follower_b),a
; A9A9h. Increments scene_step.
inc_4:
	ld hl,scene_step
	inc (hl)
	ret
; A9AEh. follower_b+follower.pos_y below A1h stores 3 at follower_b+follower.dir and advances scene_step.
g4_4:
	ld a,(follower_b+follower.pos_y)
	cp 0a1h
	ret nc
	ld a,003h
	ld (follower_b+follower.dir),a
	jr inc_4
; A9BBh. follower_b+follower.pos_x below 75h stores 1 at follower_b+follower.dir and advances scene_step.
g4_5:
	ld a,(follower_b+follower.pos_x)
	cp 075h
	ret nc
	ld a,001h
	ld (follower_b+follower.dir),a
	jr inc_4
; A9C8h. follower_b+follower.pos_y below 68h stores 2 at follower_b+follower.dir, 1 at follower_b, and 30h at scene_wait.
g4_6:
	ld a,(follower_b+follower.pos_y)
	cp 068h
	ret nc
	ld a,002h
	ld (follower_b+follower.dir),a
	dec a
	ld (follower_b),a
	ld hl,scene_wait
	ld (hl),030h
	jr inc_4
; A9DEh. Counts scene_wait down. At 0 it stores 1 at follower_b+follower.dir and 2 at follower_b.
g4_7:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld a,001h
	ld (follower_b+follower.dir),a
	inc a
	ld (follower_b),a
	jr inc_4
; A9EEh. follower_b+follower.pos_y below 25h stores 2 at follower_b+follower.dir and 1 at follower_b and text_box_narrow, then calls 8C9Ah.
g4_8:
	ld a,(follower_b+follower.pos_y)
	cp 025h
	ret nc
	ld a,002h
	ld (follower_b+follower.dir),a
	dec a
	ld (follower_b),a
	ld (text_box_narrow),a
	call inc_4
	jp blit_4c_09
; AA06h. HL is 801Eh. Jumps to scene_talk.
g4_9:
	ld hl,bank_32_33.slots_800c+18
	jp scene_talk
; AA0Ch. Calls text_box_restore_09, stores 2 at follower_a, and advances scene_step.
g4_a:
	call text_box_restore_09
	ld a,002h
	ld (follower_a),a
	jr inc_4
; AA16h. follower_a+follower.pos_y below A1h stores 4 at follower_a+follower.dir and advances scene_step.
g4_b:
	ld a,(follower_a+follower.pos_y)
	cp 0a1h
	ret nc
	ld a,004h
	ld (follower_a+follower.dir),a
	jr inc_4
; AA23h. follower_a+follower.pos_x at or above 74h stores 1 at follower_a+follower.dir and advances scene_step.
g4_c:
	ld a,(follower_a+follower.pos_x)
	cp 074h
	ret c
	ld a,001h
	ld (follower_a+follower.dir),a
	jp inc_4
; AA31h. follower_a+follower.pos_y below 68h stores 2 at follower_a+follower.dir and 1 at follower_a, clears follower_b+follower.shown, and calls 8C92h.
g4_d:
	ld a,(follower_a+follower.pos_y)
	cp 068h
	ret nc
	ld a,002h
	ld (follower_a+follower.dir),a
	dec a
	ld (follower_a),a
	xor a
	ld (follower_b+follower.shown),a
	call inc_4
	ld a,001h
	ld (text_box_narrow),a
	jp blit_0c_09
; AA4Fh. HL is 8020h. Jumps to scene_talk.
g4_e:
	ld hl,bank_32_33.slots_800c+20
	jp scene_talk
; AA55h. Clears follow_mode, scene_id, and text_box_narrow, stores 1 at follower_b+follower.shown, and jumps to 98BFh.
g4_f:
	call text_box_restore_09
	xor a
	ld (follow_mode),a
	ld (scene_id),a
	ld (text_box_narrow),a
	inc a
	ld (follower_b+follower.shown),a
	jp load_by_id
; AA69h. Every eighth tick increments natasha_face_tick. scene_step then selects one of thirty-two steps.
go_5:
	ld a,(tick)
	and 007h
	jr nz,go_5_step
	ld hl,natasha_face_tick
	inc (hl)
go_5_step:
	ld a,(scene_step)
	call dispatch_a
	defw g5_0
	defw g5_1
	defw g5_2
	defw g5_3
	defw g5_4
	defw g5_5
	defw g5_6
	defw g5_7
	defw g5_8
	defw g5_9
	defw g5_a
	defw g5_b
	defw brooch_give
	defw g5_d
	defw g5_e
	defw g5_f
	defw g5_g
	defw g5_h
	defw g5_i
	defw g5_j
	defw g5_k
	defw g5_l
	defw g5_m
	defw g5_n
	defw g5_o
	defw g5_p
	defw g5_q
	defw g5_r
	defw g5_s
	defw g5_t
	defw g5_u
	defw g5_v
; AABAh. Clears scene_shot_y, calls sfx_mg_shot, and advances scene_step.
g5_0:
	call unpack_ff00
	xor a
	ld (scene_shot_y),a
	call sfx_mg_shot
	jr inc_5
; AAC6h. Adds 4 to scene_shot_y. Once it passes follower_a's pos_y minus 10h it advances scene_step. Until then it jumps to scene_shot_draw.
g5_1:
	ld hl,scene_shot_y
	inc (hl)
	inc (hl)
	inc (hl)
	inc (hl)
	ld a,(follower_a+follower.pos_y)
	sub 010h
	cp (hl)
	jr c,inc_5
	jp scene_shot_draw
; AAD8h. Calls list_b9c8 and hdr_a81b, stores FC00h at thrown_dy, and advances scene_step.
g5_2:
	call list_b9c8
	call hdr_a81b
	ld de,06050h
	call burst_start_09
	call bgm_bridge_blast
	call bridge_draw_broken
	call blit_4c_09
	ld a,001h
	ld (text_box_narrow),a
	ld (step_frame),a
	ld hl,0fc00h
	ld (thrown_dy),hl
	ld h,001h
	ld (thrown_dx),hl
; AB00h. Increments scene_step.
inc_5:
	ld hl,scene_step
	inc (hl)
	ret
; AB05h. Natasha is thrown by the blast: thrown_dy gains 80h a frame and falls from up to down, thrown_dx stays 0100h. Once pos_y reaches A8h it clears follower_a+follower.shown and sets dir to 4. The border colour (register 7) flashes meanwhile.
g5_3:
	ld c,007h
	ld a,(tick)
	ld b,000h
	rra
	rra
	jr c,natasha_fly
	ld b,007h
natasha_fly:
	call WRTVDP
	call burst_run_09
	ld bc,00080h
	ld hl,(thrown_dy)
	add hl,bc
	ld (thrown_dy),hl
	ld de,(follower_a+follower.pos_y_frac)
	add hl,de
	ld (follower_a+follower.pos_y_frac),hl
	ld a,h
	ld de,(thrown_dx)
	ld hl,(follower_a+follower.pos_x_frac)
	add hl,de
	ld (follower_a+follower.pos_x_frac),hl
	cp 0a8h
	ret c
	xor a
	ld (follower_a+follower.shown),a
	ld a,004h
	ld (dir),a
	ld bc,00007h
	call WRTVDP
	call lmmm_page
	jr inc_5
; AB4Dh. burst_on set returns. Otherwise stores 80h at scene_wait and advances scene_step.
g5_4:
	call burst_run_09
	ld a,(burst_on)
	or a
	ret nz
	ld hl,scene_wait
	ld (hl),080h
	jr inc_5
; AB5Ch. Counts scene_wait down. At 0 it calls bgm_natasha_falls and advances scene_step.
g5_5:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call bgm_natasha_falls
	jr inc_5
; AB66h. HL is 8024h. Jumps to scene_talk.
g5_6:
	ld hl,bank_32_33.slots_800c+24
	jp scene_talk
; AB6Ch. Calls text_box_restore_09, clears text_box_narrow, and advances scene_step.
g5_7:
	call text_box_restore_09
	xor a
	ld (text_box_narrow),a
	jr inc_5
; AB75h. On even ticks, pos_x at or above 88h sets op_id to 4 and stores F0h at scene_wait.
g5_8:
	ld a,(tick)
	rra
	ret c
	ld hl,scene_music_wait
	ld (hl),03ch
	call commit_step_09
	ld a,(pos_x)
	cp 088h
	ret c
	ld a,004h
	ld (op_id),a
	ld a,001h
	ld (hold),a
	ld a,008h
	ld (pose_id),a
	ld hl,scene_wait
	ld (hl),0f0h
	call unpack_fc00
	jp inc_5
; ABA2h. Counts scene_wait down. At 0 it copies the C0h square and clears the sprites.
g5_9:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call save_c0
	call clear_sprites
	call clear_sat
	jp inc_5
; ABB3h. Clears the C0h square, clears follower_b+follower.shown, and draws the two rectangles.
g5_a:
	call clear_c0_page
	call follower_a_hide
	xor a
	ld (follower_b+follower.shown),a
	call colors_914_09
	xor a
	call list_93e5_09
	ld a,009h
	call list_93e5_09
	xor a
	ld (natasha_face),a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,009h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	jp inc_5
; ABE1h. Counts scene_music_wait down. scene_line of 9 or 0Ah is stored at natasha_face.
g5_b:
	ld hl,scene_music_wait
	ld a,(hl)
	or a
	jr z,e4_0
	dec (hl)
	call z,bgm_natasha_dies
e4_0:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+26
	call scene_talk
	ld b,001h
	ld a,(scene_line)
	cp 009h
	jr z,natasha_face_set
	inc b
	cp 00ah
	ret nz
natasha_face_set:
	ld a,b
	ld (natasha_face),a
	ret
; AC07h. Natasha's parting gifts: card 6 and the brooch, plain (frame 2). Snake is
; thawed (frozen) and the climate is back to normal.
brooch_give:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call copy_bed8_09
	call colors_id_09
	call load_c0
	xor a
	ld (frozen),a
	ld (climate),a
	inc a
	ld hl,rec_card6
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,rec_brooch
	ld (hl),a
	inc hl
	ld (hl),a
	ld hl,brooch_frame
	ld (hl),002h
	jp inc_5
; AC35h. Copies resume_state into player_state and op_id, sets dir to 1, and advances scene_step.
g5_d:
	ld a,(resume_state)
	ld (player_state),a
	ld (op_id),a
	xor a
	ld (hold),a
	inc a
	ld (follower_b+follower.shown),a
	ld (dir),a
	ld (step_frame),a
	jp inc_5
; AC4Fh. HL is 8028h. Jumps to scene_talk.
g5_e:
	ld hl,bank_32_33.slots_800c+28
	jp scene_talk
; AC55h. Calls text_box_restore_09, stores 10h at walker_y and 2 at walker_facing, and advances scene_step.
g5_f:
	call text_box_restore_09
	ld a,010h
	ld (walker_y),a
	xor a
	ld (walker_frame),a
	ld a,002h
	ld (walker_facing),a
	jp inc_5
; AC69h. Every fourth tick, walker_y counts up. When it matches follower_b+follower.pos_y, scene_wait becomes 40h.
g5_g:
	ld a,(tick)
	and 003h
	ret nz
	ld hl,walker_y
	inc (hl)
	call walker_flip
	call walker_draw_two
	ld a,(walker_y)
	ld hl,follower_b+follower.pos_y
	cp (hl)
	ret nz
	ld hl,scene_wait
	ld (hl),040h
	jp inc_5
; AC89h. Changes the foot when bits 2 and 3 of tick are clear.
walker_flip:
	ld a,(tick)
	rra
	rra
	and 003h
	ret nz
	ld a,(walker_frame)
	xor 001h
	ld (walker_frame),a
	ret
; AC9Ah. Counts scene_wait down. At 0 it stores 1 at walker_facing and advances scene_step.
g5_h:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld a,001h
	ld (walker_facing),a
	jp inc_5
; ACA7h. Every fourth tick, walker_y and follower_b+follower.pos_y count down. Below 0 it clears follower_b+follower.shown and copies the column.
g5_i:
	ld a,(tick)
	and 003h
	ret nz
	ld hl,walker_y
	dec (hl)
	call walker_flip
	call walker_draw_two
	ld hl,follower_b+follower.pos_y
	dec (hl)
	ld a,(hl)
	rla
	ret nc
	xor a
	ld (follower_b+follower.shown),a
	call copy_62
	jp inc_5
; ACC8h. Fills a column at X = scene_line. At 61h it draws the AE19h list and jumps to bgm_metal_gear_stomp_2.
g5_j:
	ld a,(scene_line)
	ld l,a
	ld h,000h
	ld bc,0c001h
	ld a,(vram_page)
	ld d,a
	xor a
	call hmmv
	ld hl,scene_line
	inc (hl)
	ld a,(hl)
	cp 061h
	ret c
	dec (hl)
	call draw_ae19
	call grid_ae59
	call inc_5
	jp bgm_metal_gear_stomp_2
; ACEEh. Counts scene_line down. At FFh it stores 0, calls bgm_metal_gear, and advances scene_step.
g5_k:
	call col_44
	ld hl,scene_line
	dec (hl)
	ld a,(hl)
	cp 0ffh
	ret nz
	ld (hl),000h
	call bgm_metal_gear
	jp inc_5
; AD01h. Copies one column at X = scene_line between the two pages.
col_44:
	ld a,(scene_line)
	ld l,a
	ld e,a
	ld h,000h
	ld d,h
	ld a,(vram_page)
	xor 001h
	ld b,a
	xor 001h
	rlca
	rlca
	or b
	ld bc,0c001h
	jp hmmm
; AD1Ah. song_a1_over clear returns. Otherwise clears it, calls bgm_boss_talk, and advances scene_step.
g5_l:
	ld hl,song_a1_over
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	call bgm_boss_talk
	jp inc_5
; AD28h. HL is 802Ah. Jumps to scene_talk.
g5_m:
	ld hl,bank_32_33.slots_800c+30
	jp scene_talk
; AD2Eh. Calls text_box_restore_09, clears the C0h square, and advances scene_step.
g5_n:
	call text_box_restore_09
	call clear_c0_page
	jp inc_5
; AD37h. Clears follower_a+follower.shown and draws the two rectangles with 8.
g5_o:
	call follower_a_hide
	call colors_914_09
	xor a
	call list_93e5_09
	ld a,008h
	call list_93e5_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,008h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	jp inc_5
; AD5Bh. Calls portraits_tick_09 and jumps to scene_talk with HL = 802Ch.
g5_p:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+32
	jp scene_talk
; AD64h. Restores the C0h square and advances scene_step.
g5_q:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call copy_bed8_09
	call colors_id_09
	call draw_map_09
	call grid_09a
	call lmmm_other
	call load_c0
	jp inc_5
; AD82h. Restores op_id, sets dir to 3, and jumps to sweep_09.
g5_r:
	call blit_0c_09
	ld a,(scene_op_id)
	ld hl,op_id
	ld (hl),a
	ld a,003h
	ld (dir),a
	call inc_5
	call bgm_metal_gear_stomp_4
	jp sweep_09
; AD9Ah. On even ticks, pos_x below 74h sets dir to 1 and advances scene_step.
g5_s:
	ld a,(tick)
	rra
	ret c
	call commit_step_09
	ld a,(pos_x)
	cp 074h
	ret nc
	ld a,001h
	ld (dir),a
	jp inc_5
; ADB0h. On even ticks, pos_y below 80h advances scene_step.
g5_t:
	ld a,(tick)
	rra
	ret c
	call commit_step_09
	ld a,(pos_y)
	cp 080h
	ret nc
	jp inc_5
; ADC1h. HL is 802Eh. Jumps to scene_talk.
g5_u:
	ld hl,bank_32_33.slots_800c+34
	jp scene_talk
; ADC7h. Clears scene_id, follow_mode, follower_b, and follower_a, stores 5 at area_music, and jumps to 8E81h.
g5_v:
	call text_box_restore_09
	call show_list_09
	xor a
	ld (scene_id),a
	ld (follow_mode),a
	ld (follower_b),a
	ld (follower_a),a
	ld a,005h
	ld (area_music),a
	ld hl,story_flags+(story_natasha_dead>>3)
	set 7-(story_natasha_dead&7),(hl)
	call load_by_id
	jp run_stub_09
; ADEAh. Copies a C0h by 62h rectangle at (0, 0) through hmmm.
copy_62:
	ld a,(vram_page)
	ld b,a
	xor 001h
	rlca
	rlca
	or b
	ld hl,00000h
	ld d,h
	ld e,l
	ld bc,0c062h
	jp hmmm
; ADFEh. Draws the three guards and loads their colors.
scene_guards_draw:
	ld bc,sprite_attr+028h
	ld hl,scene_guard_1
	call walker_draw_record
	ld bc,sprite_attr+038h
	ld hl,scene_guard_2
	call walker_draw_record
	ld bc,sprite_attr+048h
	ld hl,scene_guard_3
	call walker_draw_record
	ld de,bank_08.list_ba97
	ld hl,sprite_color+0a0h
	call unpack_08_09
	ld de,bank_08.list_baa4
	ld hl,sprite_color+0b0h
	call unpack_08_09
	ld de,bank_08.list_bab2
	ld hl,sprite_color+0c0h
	call unpack_08_09
	ld de,bank_08.list_bab5
	ld hl,sprite_color+0d0h
	call unpack_08_09
	ld de,bank_08.list_ba97
	ld hl,sprite_color+0e0h
	call unpack_08_09
	ld de,bank_08.list_baa4
	ld hl,sprite_color+0f0h
	call unpack_08_09
	ld de,bank_08.list_bab2
	ld hl,sprite_color+0100h
	call unpack_08_09
	ld de,bank_08.list_bab5
	ld hl,sprite_color+0110h
	call unpack_08_09
	ld de,bank_08.list_ba97
	ld hl,sprite_color+0120h
	call unpack_08_09
	ld de,bank_08.list_baa4
	ld hl,sprite_color+0130h
	call unpack_08_09
	ld de,bank_08.list_bab2
	ld hl,sprite_color+0140h
	call unpack_08_09
	ld de,bank_08.list_bab5
	ld hl,sprite_color+0150h
	jp unpack_08_09
; AE85h. Draws the walker at DC50h and jumps to low_db.
walker_draw_one:
	ld hl,sprite_attr+050h
	call walker_draw
	jp low_db
; AE8Eh. Draws two people side by side at X 68h and 80h, with the walker's Y and frame,
; then loads their colors.
walker_draw_two:
	ld hl,sprite_attr+040h
	ld a,068h
	ld (walker_x),a
	call walker_draw
	ld hl,sprite_attr+050h
	ld a,080h
	ld (walker_x),a
	call walker_draw
	jr pat_04
; AEA6h. Copies a person's four bytes from HL to the walker and draws them at BC.
walker_draw_record:
	push bc
	ld de,walker_y
	ld bc,00004h
	ldir
	pop hl
	ld a,(walker_y)
	sub 020h
	ld e,a
	ld a,(walker_x)
	sub 008h
	ld d,a
	ld a,(walker_facing)
	dec a
	ld c,040h
	jr z,put_c
	dec a
	ld c,058h
	jr z,put_c
	dec a
	ld c,070h
	jr z,put_c
	dec a
	ld c,088h
	jr z,put_c
	ret
; AED4h. Draws the walker at HL: two sprites for the head, two more 10h lower, which the
; frame picks.
walker_draw:
	ld a,(walker_y)
	sub 020h
	ld e,a
	ld a,(walker_x)
	sub 008h
	ld d,a
	ld a,(walker_facing)
	dec a
	ld c,080h
	jr z,put_c
	ld c,098h
put_c:
	call put_sprite
	call put_edc
	ld a,e
	add a,010h
	ld e,a
	ld a,(walker_frame)
	or a
	jr z,add_c
	ld a,008h
add_c:
	add a,c
	ld c,a
	call put_edc
	jp put_edc
pat_04:
	ld de,bank_08.list_ba97
	ld hl,sprite_color+0100h
	call unpack_08_09
	ld de,bank_08.list_baa4
	ld hl,sprite_color+0110h
	call unpack_08_09
	ld de,bank_08.list_bab2
	ld hl,sprite_color+0120h
	call unpack_08_09
	ld de,bank_08.list_bab5
	ld hl,sprite_color+0130h
	call unpack_08_09
; AF28h. Copies four pattern blocks into DB40h.
low_db:
	ld de,bank_08.list_ba97
	ld hl,sprite_color+0140h
	call unpack_08_09
	ld de,bank_08.list_baa4
	ld hl,sprite_color+0150h
	call unpack_08_09
	ld de,bank_08.list_bab2
	ld hl,sprite_color+0160h
	call unpack_08_09
	ld de,bank_08.list_bab5
	ld hl,sprite_color+0170h
	jp unpack_08_09
; AF4Ch. Draws the scene_shot_y sprite and fills the pattern at DAA0h.
scene_shot_draw:
	call scene_shot_put
	jr fill_4a
; AF51h. Draws one sprite at DC28h from scene_shot_y, pattern E0h.
scene_shot_put:
	ld hl,sprite_attr+028h
	ld a,(scene_shot_y)
	ld e,a
	ld d,06ch
	ld c,0e0h
	call put_sprite
	jp put_edc
fill_4a:
	ld hl,sprite_color+0a0h
	ld a,008h
	ld bc,0000fh
	call fill_with
	inc hl
	ld a,04ah
	ld bc,0000fh
	jp fill_with
; AF76h. scene_step selects one of fourteen steps.
go_6:
	ld a,(scene_step)
	call dispatch_a
	defw g6_0
	defw g6_1
	defw g6_2
	defw g6_3
	defw g6_4
	defw g6_5
	defw g6_6
	defw card4_give
	defw g6_8
	defw g6_9
	defw g6_a
	defw g6_b
	defw g6_c
	defw g6_d
; AF98h. Sets step_frame, stores 80h at scene_wait, advances scene_step, and jumps to 6BE4h.
g6_0:
	ld a,001h
	ld (step_frame),a
	ld hl,scene_wait
	ld (hl),080h
	call inc_6
	jp snd_fade_music
; AFA8h. Counts scene_wait down. At 0 it copies the C0h square, clears follower_c+follower.shown, and stores 0Dh at op_id.
g6_1:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call save_c0
	call clear_c0_page
	xor a
	ld (follower_c+follower.shown),a
	call snake_hide
; AFBAh. Increments scene_step.
inc_6:
	ld hl,scene_step
	inc (hl)
	ret
; AFBFh. Draws the two rectangles and calls bgm_reunion.
g6_2:
	call colors_914_09
	xor a
	call list_93e5_09
	ld a,004h
	call list_93e5_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,004h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	call bgm_reunion
	jr inc_6
; AFE2h. Calls portraits_tick_09 and jumps to scene_talk with HL = 8034h.
g6_3:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+40
	jp scene_talk
; AFEBh. Restores the C0h square and advances scene_step.
g6_4:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call copy_bed8_09
	call colors_id_09
	call load_c0
	jr inc_6
; AFFFh. Sets pos_y to 70h and pos_x to 50h, restores op_id, and advances scene_step.
g6_5:
	call sweep_09
	ld a,070h
	ld (pos_y),a
	ld a,050h
	ld (pos_x),a
	ld a,004h
	ld (dir),a
	ld a,003h
	ld (follower_c+follower.dir),a
	ld a,001h
	ld (follower_c+follower.shown),a
	call snake_show
	call blit_0c_09
	jr inc_6
; B023h. HL is 8030h. Jumps to scene_talk.
g6_6:
	ld hl,bank_32_33.slots_800c+36
	jp scene_talk
; B029h. Card 4. Then follower_c turns down and leaves.
card4_give:
	call text_box_restore_09
	ld a,001h
	ld hl,rec_card4
	ld (hl),a
	inc hl
	ld (hl),a
	ld a,002h
	ld (follower_c+follower.dir),a
	ld (follower_c),a
	jp inc_6
; B03Fh. follower_c+follower.pos_y at or above 98h stores 3 at follower_c+follower.dir and advances scene_step.
g6_8:
	ld a,(follower_c+follower.pos_y)
	cp 098h
	ret c
	ld a,003h
	ld (follower_c+follower.dir),a
	jp inc_6
; B04Dh. follower_c+follower.pos_x below 19h stores 1 at follower_c. From 19h to 4Fh it sets dir.
g6_9:
	ld a,(follower_c+follower.pos_x)
	cp 019h
	jr c,lo_19
	cp 050h
	ret nc
	ld b,002h
	cp 020h
	jr nc,hi_19
	ld b,003h
hi_19:
	ld a,b
	ld (dir),a
	ret
lo_19:
	ld a,001h
	ld (follower_c),a
	jp inc_6
; B06Ch. HL is 8032h. Calls scene_talk and stores 4 at follower_c+follower.dir.
g6_a:
	ld hl,bank_32_33.slots_800c+38
	call scene_talk
	ld a,004h
	ld (follower_c+follower.dir),a
	ret
; B078h. Calls text_box_restore_09, stores 3 at follower_c+follower.dir and 2 at follower_c, and advances scene_step.
g6_b:
	call text_box_restore_09
	ld a,003h
	ld (follower_c+follower.dir),a
	ld a,002h
	ld (follower_c),a
	jp inc_6
; B088h. follower_c+follower.pos_x below 0Ah clears follower_c+follower.shown and advances scene_step.
g6_c:
	ld a,(follower_c+follower.pos_x)
	cp 00ah
	ret nc
	xor a
	ld (follower_c+follower.shown),a
	jp inc_6
; B095h. Clears follower_c and scene_id, sets story_freq_holly_76, and jumps to 6BE8h.
g6_d:
	xor a
	ld (follower_c),a
	ld (scene_id),a
	call on_d8
	ld hl,story_flags+(story_freq_holly_76>>3)
	set 7-(story_freq_holly_76&7),(hl)
	ld hl,codec_slots+3
	ld (hl),076h
	call run_stub_09
	ld hl,stub_hold
	ld (hl),0ffh
	jp snd_fade_all
; B0B4h. scene_step selects one of fourteen steps.
go_7:
	call doors_scan_active_09
	ld a,(scene_step)
	call dispatch_a
	defw h7_0
	defw h7_1
	defw h7_2
	defw h7_3
	defw h7_4
	defw h7_5
	defw h7_6
	defw h7_7
	defw h7_8
	defw h7_9
	defw h7_a
	defw h7_b
	defw h7_c
	defw holly_handgun_give
; B0D9h. Opens the door for the one who walks in. Goes to the next step.
h7_0:
	ld a,001h
	ld (doors+door.open_now),a
	jr inc_7
; B0E0h. Waits until it is open. Then every eighth tick flips walker_frame and counts
; walker_y down.
h7_1:
	ld a,(doors+door.state)
	cp 002h
	ret nz
	ld a,(tick)
	and 007h
	jr nz,skip_f
	ld a,(walker_frame)
	xor 001h
	ld (walker_frame),a
skip_f:
	ld hl,walker_y
	dec (hl)
	ld a,(hl)
	cp 0b0h
	jp nc,walker_draw_one
	call bgm_spotted
	call open_44
	ld hl,scene_wait
	ld (hl),080h
; B10Ah. Increments scene_step.
inc_7:
	ld hl,scene_step
	inc (hl)
	ret
; B10Fh. Copies the 38h by 10h block at (44h, 48h) and paints it.
open_44:
	ld hl,04448h
	ld bc,03810h
	push hl
	push bc
	call to_same
	pop bc
	pop hl
	call paint_99
	ld hl,list_44
	ld de,0484ch
	jp list_blit
; B128h. Copies HL, size BC, onto the other page.
to_same:
	ld d,h
	ld e,l
	jp hmmm_to_other
; B12Dh. Copies that 38h by 10h block back from the other page.
back_44:
	ld hl,04448h
	ld d,h
	ld e,l
	ld bc,03810h
	jp hmmm_from_other
; B138h. Fills HL, size BC, with 99h on vram_page, then draws it in color 7.
paint_99:
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	push bc
	call hmmv
	pop de
	pop hl
	ld a,(vram_page)
	ld c,007h
	jp rect
list_44:
	defb 027h,057h,02ch,039h,0e0h,0ffh
; B153h. Counts scene_wait down, then rebuilds the pos_log rows and copies the block back.
h7_2:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call pos_log_line
	call back_44
	call blit_0c_09
	jr inc_7
; B163h. Runs the list at 8036h.
h7_3:
	ld hl,bank_32_33.slots_800c+42
	jp scene_talk
; B169h. Stores 2 at dir and 8 at scene_wait.
h7_4:
	call text_box_restore_09
	call blit_4c_09
	ld a,002h
	ld (dir),a
	ld hl,scene_wait
	ld (hl),008h
	jr inc_7
; B17Bh. Counts scene_wait down, then fills DC50h and records the walker_y pair.
h7_5:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld (hl),030h
	ld hl,sprite_attr+050h
	ld a,0e0h
	ld bc,0000fh
	call fill_with
	ld hl,walker_y
	ld e,(hl)
	inc l
	ld d,(hl)
	ld hl,follower_c
	ld bc,00101h
	call rec_8
	call hdr_b3a6
	jp inc_7
; B1A2h. Counts scene_wait down, then saves the C0 page and stores 0Dh at op_id.
h7_6:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call save_c0
	call clear_c0_page
	xor a
	ld (follower_c+follower.shown),a
	call snake_hide
	jp inc_7
; B1B7h. Calls list_93e5_09 with 0 and 4, then draws two 10h by 18h blocks.
h7_7:
	call colors_914_09
	xor a
	call list_93e5_09
	ld a,004h
	call list_93e5_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,004h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	call bgm_reunion
	jp inc_7
; B1DBh. Runs the list at 8038h.
h7_8:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+44
	jp scene_talk
; B1E4h. Ends the scene: the two portraits go, the door is shut again (its flag is 15h),
; and the codec opens with a call coming in.
h7_9:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call copy_bed8_09
	call list_800a
	ld a,001h
	ld (incoming_call),a
	call radio_open
	xor a
	ld (alert_sting_over),a
	ld (doors+door.state),a
	ld (door_flags+015h),a
	ld a,004h
	ld (seq_id),a
	jp inc_7
; B20Dh. Stores 96h at scene_music_wait, sets follower_c+follower.shown, and restores op_id.
h7_a:
	call snd_fade_all
	ld hl,scene_music_wait
	ld (hl),096h
	ld a,001h
	ld (follower_c+follower.shown),a
	call snake_show
	call blit_0c_09
	jp inc_7
; B223h. Runs the list at 803Ah.
h7_b:
	call dec_e4
	ld hl,bank_32_33.slots_800c+46
	jp scene_talk
; B22Ch. Stores 1 at dir and at player_state, then copies an 18h by 10h block.
h7_c:
	call dec_e4
	call text_box_restore_09
	ld a,001h
	ld (dir),a
	ld (player_state),a
	ld (op_id),a
	ld (resume_state),a
	ld a,003h
	ld (follower_c),a
	inc a
	ld (follow_mode),a
	ld de,0e088h
	ex de,hl
	ld bc,01810h
	call hmmv_clear
	jp inc_7
; B256h. After Big Boss. The handgun with ammo_endless set, already in his hand. The
; lighter and the spray are taken away.
holly_handgun_give:
	call dec_e4
	ld a,(scene_music_wait)
	or a
	ret nz
	ld a,001h
	ld (equipped_weapon),a
	ld hl,0d874h
	call box_99
	ld hl,0d8a4h
	ld a,(equipped_item)
	cp 01dh
	call z,box_99
	ld hl,00080h
	ld de,0d074h
	ld bc,02010h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	and 030h
	or 0c8h
	call lmmm
	ld hl,cell_map+017h*018h+8
	ld bc,00003h
	ld a,080h
	call fill_with
	call sfx_select
	xor a
	ld (scene_id),a
	inc a
	ld (ammo_endless),a
	ld hl,weapon_recs
	ld bc,00000h
	call item_write
	ld hl,rec_spray
	xor a
	call item_write
	ld hl,rec_lighter
; B2B4h. Stores owned A and the count BC at HL.
item_write:
	ld (hl),a
	inc hl
	ld (hl),c
	inc hl
	ld (hl),b
	ret
; B2BAh. Fills a 10h square at HL with 99h on vram_page.
box_99:
	ld bc,01010h
	ld a,(vram_page)
	ld d,a
	ld a,099h
	jp hmmv
; B2C6h. scene_music_wait clear returns. At 0 it calls snd_stop_sfx and jumps to bgm_facility.
dec_e4:
	ld hl,scene_music_wait
	ld a,(hl)
	or a
	ret z
	dec (hl)
	ret nz
	call snd_stop_sfx
	jp bgm_facility
; B2D4h. Fills pos_log with a straight way up to the door, 2 pixels a step from Y 8Fh at
; X 50h, so that the one behind Snake comes in along it.
pos_log_line:
	ld hl,pos_log
	ld b,010h
	ld a,08fh
nxt_80:
	ld (hl),a
	inc a
	inc a
	inc hl
	ld (hl),050h
	inc hl
	ld (hl),001h
	inc hl
	djnz nxt_80
	ret
; B2E8h. scene_step selects one of two steps.
go_8:
	ld a,(scene_step)
	call dispatch_a
	defw h8_0
	defw h8_1
; B2F2h. Calls list_8004, stores 1 at incoming_call, and advances scene_step.
h8_0:
	call list_8004
	ld a,001h
	ld (incoming_call),a
	call radio_open
	ld a,004h
	ld (seq_id),a
	ld hl,scene_step
	inc (hl)
	ret
; B307h. Stores 0384h at helicopter_wait and clears scene_id and helicopter_due.
h8_1:
	ld hl,00384h
	ld (helicopter_wait),hl
	xor a
	ld (scene_id),a
	ld (helicopter_due),a
	ret
; B315h. scene_step selects one of fourteen steps.
go_9:
	ld a,(scene_step)
	call dispatch_a
	defw h9_0
	defw h9_1
	defw h9_2
	defw h9_3
	defw h9_4
	defw h9_5
	defw h9_6
	defw h9_7
	defw h9_8
	defw h9_9
	defw h9_a
	defw h9_b
	defw h9_c
	defw h9_d
; B337h. Counts scene_wait down. A multiple of 8 calls sfx_click.
h9_0:
	ld hl,scene_wait
	dec (hl)
	jr z,inc_9
	ld a,(hl)
	and 007h
	jp z,sfx_click
	ret
; B344h. Runs the list at 803Ch.
h9_1:
	ld hl,bank_32_33.slots_800c+48
	jp scene_talk
; B34Ah. Stores 10h at scene_wait and advances scene_step.
h9_2:
	call text_box_restore_09
	ld hl,scene_wait
	ld (hl),010h
; B352h. Increments scene_step.
inc_9:
	ld hl,scene_step
	inc (hl)
	ret
; B357h. Clears heli_scene_ready, stores 2 at follower_c, and aims the scene_guard_1 record.
h9_3:
	xor a
	ld (heli_scene_ready),a
	inc a
	inc a
	ld (follower_c),a
	call scene_guards_load
	call aim_db
	jr inc_9
; B368h. follower_c+follower.pos_y against 58h and follower_c+follower.pos_x against 60h pick follower_c+follower.dir.
aim_db:
	ld a,(follower_c+follower.pos_y)
	cp 058h
	jr z,eq_58
	ld a,001h
	jr nc,hi_db
	inc a
hi_db:
	ld (follower_c+follower.dir),a
	ret
eq_58:
	ld a,(follower_c+follower.pos_x)
	cp 060h
	jp z,both_60
	ld a,003h
	jr nc,lo_db
	inc a
lo_db:
	ld (follower_c+follower.dir),a
	ret
; B389h. The first guard starts at the bottom edge (Y BFh, X 50h). The other two wait
; with Y 0 until the one before is up.
scene_guards_load:
	ld de,scene_guard_1
	ld hl,scene_guards_start
	ld bc,0000ch
	ldir
	jp scene_guards_draw
scene_guards_start:
	defb 0bfh,050h,000h,001h,000h,050h,000h,001h,000h,050h,000h,001h
; B3A3h. Steps the four gates. heli_scene_ready of 1Fh stores 20h at scene_wait.
h9_4:
	call scene_snake_to_place
	call scene_holly_to_place
	call scene_guard_1_run
	call scene_guard_2_run
	call scene_guard_3_run
	call scene_guards_draw
	ld a,(heli_scene_ready)
	and 01fh
	cp 01fh
	ret nz
	ld hl,scene_wait
	ld (hl),020h
	jr inc_9
; B3C4h. Snake walks to (58h, 50h) and faces down. heli_scene_ready bit 0.
scene_snake_to_place:
	ld a,(heli_scene_ready)
	rra
	ret c
	ld a,(tick)
	and 003h
	ret nz
	ld a,(pos_y)
	cp 058h
	jr z,y_50
	ld a,001h
	jr nc,hi_58
	inc a
	ld (dir),a
	call commit_step_09
	ld a,(pos_y)
	cp 058h
	ret c
	jr at_58
hi_58:
	ld (dir),a
	call commit_step_09
	ld a,(pos_y)
	cp 059h
	ret nc
at_58:
	ld a,058h
	ld (pos_y),a
	ret
y_50:
	ld a,(pos_x)
	cp 050h
	jr z,got_50
	ld a,003h
	jr nc,hi_50
	inc a
	ld (dir),a
	call commit_step_09
	ld a,(pos_x)
	cp 050h
	ret c
	jr at_50
hi_50:
	ld (dir),a
	call commit_step_09
	ld a,(pos_x)
	cp 051h
	ret nc
at_50:
	ld a,050h
	ld (pos_x),a
got_50:
	ld hl,heli_scene_ready
	set 0,(hl)
	ld a,002h
	ld (dir),a
	ld a,001h
	ld (step_frame),a
	ret
; B436h. Holly walks to (58h, 60h) and faces down. Bit 1.
scene_holly_to_place:
	ld a,(heli_scene_ready)
	bit 1,a
	ret nz
	ld a,(follower_c+follower.pos_y)
	cp 058h
	jr nz,x_58
	ld a,(follower_c+follower.pos_x)
	cp 060h
	jr nz,y_60
both_60:
	ld hl,heli_scene_ready
	set 1,(hl)
	ld a,001h
	ld (follower_c),a
	inc a
	ld (follower_c+follower.dir),a
	ret
x_58:
	ld a,(follower_c+follower.dir)
	dec a
	ld a,(follower_c+follower.pos_y)
	jr z,lo_59
	cp 058h
	ret c
set_58:
	ld a,058h
	ld (follower_c+follower.pos_y),a
	jp eq_58
lo_59:
	cp 059h
	ret nc
	jr set_58
y_60:
	ld a,(follower_c+follower.dir)
	cp 003h
	ld a,(follower_c+follower.pos_x)
	jr z,lo_61
	cp 060h
	ret c
set_60:
	ld a,060h
	ld (follower_c+follower.pos_x),a
	ld a,001h
	ld (follower_c),a
	ret
lo_61:
	cp 061h
	ret nc
	jr set_60
; B48Fh. The first guard runs up to Y 80h, left to X 34h, and up to Y 58h, facing right.
; At Y 80h he lets the second one in. Bit 2.
scene_guard_1_run:
	ld a,(heli_scene_ready)
	bit 2,a
	ret nz
	ld ix,scene_guard_1
	call walker_step_09
	ld a,(scene_guard_1)
	cp 080h
	jr z,x_80
	jr c,x_80
	ret
x_80:
	ld a,(scene_guard_1+walker.pos_x)
	cp 050h
	jr nz,y_34
	ld a,080h
	ld (scene_guard_1),a
	ld a,003h
	ld (scene_guard_1+walker.facing),a
	ld a,0bfh
	ld (scene_guard_2),a
y_34:
	ld a,(scene_guard_1+walker.pos_x)
	cp 034h
	jr z,set_34
	jr c,set_34
	ret
set_34:
	ld a,034h
	ld (scene_guard_1+walker.pos_x),a
	ld a,001h
	ld (scene_guard_1+walker.facing),a
	ld a,(scene_guard_1)
	cp 058h
	ret nc
	ld a,058h
	ld (scene_guard_1),a
	ld a,004h
	ld (scene_guard_1+walker.facing),a
	ld hl,heli_scene_ready
	set 2,(hl)
	ret
; B4E6h. Pages bank 0C at 6000h, calls bank_0c.walker_step, and returns through bank 09.
walker_step_09:
	call page_6000_0c
	call bank_0c.walker_step
	jp after_123_a000_09
; B4EFh. The second runs up to Y 70h, right to X 88h, and up to Y 58h, facing left. At Y
; 70h he lets the third one in. Bit 3.
scene_guard_2_run:
	ld a,(heli_scene_ready)
	bit 3,a
	ret nz
	ld a,(scene_guard_2)
	or a
	ret z
	ld ix,scene_guard_2
	call walker_step_09
	ld a,(scene_guard_2)
	cp 070h
	jr z,x_70
	jr c,x_70
	ret
x_70:
	ld a,(scene_guard_2+walker.pos_x)
	cp 050h
	jr nz,y_88
	ld a,070h
	ld (scene_guard_2),a
	ld a,004h
	ld (scene_guard_2+walker.facing),a
	ld a,0bfh
	ld (scene_guard_3),a
y_88:
	ld a,(scene_guard_2+walker.pos_x)
	cp 088h
	jr nc,set_88
	ret
set_88:
	ld a,088h
	ld (scene_guard_2+walker.pos_x),a
	ld a,001h
	ld (scene_guard_2+walker.facing),a
	ld a,(scene_guard_2)
	cp 058h
	ret nc
	ld a,058h
	ld (scene_guard_2),a
	ld a,003h
	ld (scene_guard_2+walker.facing),a
	ld hl,heli_scene_ready
	set 3,(hl)
	ret
; B549h. The third runs up to Y 90h. Bit 4.
scene_guard_3_run:
	ld a,(heli_scene_ready)
	bit 4,a
	ret nz
	ld a,(scene_guard_3)
	or a
	ret z
	ld ix,scene_guard_3
	call walker_step_09
	ld a,(scene_guard_3)
	cp 091h
	ret nc
	ld a,090h
	ld (scene_guard_3),a
	ld hl,heli_scene_ready
	set 4,(hl)
	ret
; B56Ch. Counts scene_wait down, then clears heli_shot_step and stores 1 at heli_shot_wait.
h9_5:
	call scene_guards_draw
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld hl,heli_shot_step
	ld (hl),000h
	inc hl
	ld (hl),001h
	jp inc_9
; B57Fh. heli_shot_on clear fills DC10h with E0h and jumps to bgm_helicopter.
h9_6:
	call scene_guards_draw
	call heli_shot_tick_09
	call heli_shot_draw_09
	call heli_shot_kills
	ld a,(heli_shot_on)
	or a
	ret nz
	ld hl,sprite_attr+010h
	ld (hl),0e0h
	ld hl,scene_wait
	ld (hl),000h
	ld a,001h
	ld (follower_c+follower.dir),a
	call inc_9
	jp bgm_helicopter
; B5A5h. The helicopter's fire reaches guard 1 at step 4, guard 3 at 0Ah, and guard 2 at
; 11h. He is gone, with sfx_knockout.
heli_shot_kills:
	ld a,(heli_shot_step)
	ld hl,scene_guard_1
	cp 004h
	jr z,clr_sl
	ld hl,scene_guard_3
	cp 00ah
	jr z,clr_sl
	ld hl,scene_guard_2
	cp 011h
	ret nz
clr_sl:
	ld (hl),000h
	jp sfx_knockout
; B5C1h. Counts scene_wait down, stores 3 at follower_c+follower.dir, and jumps to 6BE8h.
h9_7:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld a,003h
	ld (follower_c+follower.dir),a
	call inc_9
	ld a,001h
	ld (text_box_narrow),a
	jp snd_fade_all
; B5D6h. Runs the list at 803Eh.
h9_8:
	ld hl,bank_32_33.slots_800c+50
	jp scene_talk
; B5DCh. Stores 4 at dir and jumps to bgm_rescue.
h9_9:
	call text_box_restore_09
	ld a,004h
	ld (dir),a
	call inc_9
	jp bgm_rescue
; B5EAh. Stores 1 at incoming_call, wipes the frame, and stores B4h at scene_wait.
h9_a:
	call list_8006
	ld a,001h
	ld (incoming_call),a
	call radio_open
	ld a,004h
	ld (seq_id),a
	ld hl,scene_wait
	ld (hl),0b4h
	jp inc_9
; B602h. Counts scene_wait down, then stores 1 at text_box_narrow.
h9_b:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld a,001h
	ld (text_box_narrow),a
	call blit_0c_09
	jp inc_9
; B612h. Runs the list at 8040h.
h9_c:
	ld hl,bank_32_33.slots_800c+52
	jp scene_talk
; B618h. Clears scene_id and text_box_narrow, stores 1 at ending_on, and fills ending_block.
h9_d:
	call text_box_restore_09
	xor a
	ld (scene_id),a
	ld (text_box_narrow),a
	inc a
	ld (ending_on),a
	ld hl,ending_block
	ld bc,0001fh
	jp fill_byte
; B62Fh. Sets the dial to 140.00 and fills codec_slots with the contacts, with the
; frequencies the story has changed so far. Clears codec_slot_on, the only store it has.
codec_slots_init:
	ld hl,freq_frac
	ld (hl),000h
	inc hl
	ld (hl),040h
	inc hl
	ld (hl),001h
	ld hl,codec_slots_start
	ld de,codec_slots
	ld bc,00010h
	ldir
	ld hl,codec_slot_on
	ld bc,00003h
	call fill_byte
	ld a,(story_flags+(story_freq_campbell_66>>3))
	and 078h
	ret z
	ld hl,codec_slots
	ld b,066h
	bit 7-(story_freq_campbell_66&7),a
	call nz,put_b
	bit 6,a
	jr z,bit_5
	ld hl,codec_slots
	ld b,024h
	call put_b
bit_5:
	ld hl,codec_slots+1
	ld b,098h
	bit 5,a
	call nz,put_b
	ld hl,codec_slots+3
	ld b,076h
	bit 4,a
	ret z
; B67Ch. Stores B at HL.
put_b:
	ld (hl),b
	ret
; Saved contacts. Slot 0 is 85h (140.85, Campbell). Slot 3 is 15h (140.15, Holly).
; lists_8037 has eight lists, so only slots 0-7 index a real one. Transmitting on
; slot 9 (140.07) reads the word 00A1h past it. Tuning 07h is music_radio's radio. Slot 12 (00h) never hits, because hit_a0 skips 0.
; A0h, A1h and A2h are not BCD, so dial_move never reaches slots 8, 10 and 11.
codec_slots_start:
	defb 085h,038h,040h,015h,093h,082h,051h,027h,0a0h,007h,0a1h,0a2h,000h,0ffh,0ffh,0ffh
; B68Eh. Clears the frame bytes, the sprites, and a strip at Y D8h.
radio_open:
	call list_9eb2
	call e2_0b
	ld bc,00f07h
	call WRTVDP
	ld hl,explosions
	ld bc,0003fh
	call fill_byte
	xor a
	ld (codec_step),a
	ld (codec_meter_done),a
	ld (freq_idx),a
	ld (freq_idx_shown),a
	ld (codec_leave),a
	ld (dial_idle),a
	ld (radio_on),a
	ld (text_key),a
	ld (codec_sending),a
	ld (freq_settled),a
	ld (freq_sounded),a
	ld (drawn_weapon),a
	inc a
	ld (elev_colors_due),a
	ld (call_going),a
	ld (text_box_narrow),a
	ld a,(area_music)
	ld (area_music_kept),a
	ld hl,call_ends_itself
	ld b,000h
	ld a,(scene_id)
	cp 009h
	jr nz,e0_9
	ld a,0c0h
	ld (call_end_wait),a
	ld b,001h
e0_9:
	ld (hl),b
	ld a,003h
	ld (dial_wait),a
	ld (codec_wait),a
	ld de,digits_new+1
	ld hl,digits_new
	ld bc,00003h
	ld (hl),000h
	ldir
	ld a,(incoming_call)
	or a
	call nz,freq_set_caller
	call clear_sprites
	call clear_sat
	ld a,(vram_page)
	call clear_c0
	ld hl,000d8h
	ld bc,0c028h
	xor a
	ld d,a
	call hmmv
	ld a,(vram_page)
	xor 001h
	call clr_90
	ld a,(vram_page)
	call clr_90
	call grid_a719
	call show_91
	call off_97
	call colors_914_09
	call two_0d
	call band_18
	call portraits_tick_09
	ld a,(opening_on)
	or a
	ret z
	jp snd_silence
; B74Ah. opening_on clear turns sprites off. Otherwise it clears the sprite tables.
off_97:
	ld a,(opening_on)
	or a
	jp z,sprites_off
	jp clear_sprites
; B754h. Page A is in D. Clears a 20h by 30h block at (90h, 18h).
clr_90:
	ld d,a
	ld hl,09018h
	ld bc,02030h
	xor a
	jp hmmv
; B75Fh. scene_id of 3 calls list_93e5_09 with 0Bh. Otherwise it calls it with 0.
e2_0b:
	ld a,(scene_id)
	cp 003h
	ld a,00bh
	jp z,list_93e5_09
	xor a
	jp list_93e5_09
; B76Dh. opening_on clear walks the frame. Otherwise it brackets that walk with flip_sat_09 and 8E7Ch.
frame_97:
	ld a,(opening_on)
	or a
	jr z,walk_82
	call flip_sat_09
	call clear_sprites
	call walk_82
	call spr_97_09
	jp upload_sat_09
; B782h. Runs the codec step and the checks that follow it. Once the call
; is idle, a func edge stores 1 at codec_leave. Holly's F4 did, and
; opening_on clear skipped bgm_zanzibar. seq_id then returned to 0.
walk_82:
	call codec_run
	call music_radio
	call freq_noise_check
	call show_90
	call meter_draw
	call freq_sound_check
	ld a,(freq_idx)
	cp 009h
	jr c,past_9
	ld a,(portrait_wipe)
	or a
	jr nz,past_9
	call portrait_scan_off
	call portrait_scan_step
past_9:
	call portraits_tick_09
	call codec_speaker_mark
	ld a,(freq_idx)
	cp 009h
	jr c,draw_b
	ld a,(portrait_wipe)
	or a
	jr nz,draw_b
	call portrait_scan_on
draw_b:
	call arm_b4
	ld a,(incoming_call)
	or a
	ret nz
	ld a,(text_open)
	or a
	ret nz
	ld a,(codec_step)
	or a
	ret nz
	ld a,(script_call)
	or a
	jr nz,radio_close_test
	ld a,(opening_on)
	or a
	jr nz,radio_close_test
	ld a,(scene_id)
	or a
	jr z,radio_close_key
; B7E1h. call_going clear runs the reset. Otherwise it tests opening_on.
; opening_on set clears it, silences, and plays bgm_zanzibar. The opening call
; took that path, and seq_id then returned to 0.
radio_close_test:
	ld a,(call_going)
	or a
	jr z,radio_close
radio_close_key:
	ld a,(opening_on)
	or a
	ret nz
	ld a,(func_edge)
	and 01fh
	ret z
radio_close:
	xor a
	ld (portrait_slots),a
	ld (portrait_slots+8),a
	ld (text_box_narrow),a
	ld (portrait_wipe),a
	ld (script_call),a
	ld (glider_song_over),a
	inc a
	ld (codec_leave),a
	ld (opening_call_over),a
	ld (beam_timer),a             ; next beam tick changes pattern
	ld (sonar_save),a             ; next sonar tick recopies the background
	call show_list_09
	call redraw_09
	call duct_radio_closed
	ld hl,area_music
	ld a,(area_music_kept)
	cp (hl)
	jp nz,end_8b
	ld hl,radio_on
	ld a,(hl)
	or a
	ld (hl),000h
	jp nz,end_8b
	ld hl,opening_on
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	call hide_10_09
	call two_09
	call snd_stop_sfx
	jp bgm_zanzibar
; B843h. in_duct set jumps to sfx_duct_beat.
duct_radio_closed:
	ld a,(in_duct)
	or a
	ret z
	jp sfx_duct_beat
; B84Bh. opening_call_over or frame_done set returns. Otherwise it stores 1 at CAB4h, which nothing reads, and jumps to 8E63h.
arm_b4:
	ld a,(opening_call_over)
	or a
	ret nz
	ld a,(frame_done)
	or a
	ret nz
	ld hl,0cab4h
	ld (hl),001h
	jp sweep_6ce0
; B85Dh. Once a frame. When someone else starts to speak, codec_sending follows: 1 for
; Snake (76h or 7Ch), with his sending marks drawn, else 0.
codec_speaker_mark:
	ld hl,speaker_shown
	ld a,(freq_idx)
	cp 009h
	ld a,(speaker_id)
	jr c,st_a3
	cp (hl)
	ret z
st_a3:
	ld (hl),a
	ld hl,codec_sending
	cp 076h
	jr z,use_76
	cp 07ch
	jr z,use_76
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	jp grid_a818
; B880h. codec_sending of 1 returns. Otherwise it stores 1 and jumps to plot_one.
use_76:
	ld a,(hl)
	dec a
	ret z
	ld (hl),001h
	jp grid_a815
; B888h. One frame of the codec. Reads the number keys and runs the step in codec_step.
; The normal ways through are 0, 5, 6, 7, 8, 9, 0Bh, 4 for a call Snake makes (0, 5, 6,
; 7, 4 with no answer) and 0, 2, 0Ch, 2, 9, 0Bh, 4 for one that comes in.
codec_run:
	call read_key
	ld a,(codec_step)
	call dispatch_a
	defw codec_dial
	defw codec_digit_2
	defw codec_open
	defw codec_read_unused
	defw codec_hang_up
	defw codec_send
	defw codec_send_type
	defw codec_send_wait
	defw codec_answer
	defw codec_talk
	defw codec_talk_pause
	defw codec_talk_end
	defw codec_meter_climb
; B8ABh. Step 0, tuning. A number key starts a new frequency, left and right step it, up
; or down sends (step 5). incoming_call counts codec_wait down and goes to step 2, with
; bgm_call in the opening. A meter that reaches 9 by itself would also go to step 2, but
; see codec_slot_on.
codec_dial:
	ld a,(incoming_call)
	or a
	jr nz,codec_dial_call
	ld hl,digits_new
	ld a,(hl)
	inc hl
	or (hl)
	jr nz,codec_digit_1
	call dial_tick
	ld a,(input)
	and 003h
	jr z,no_dir
	call copy_88
	ld hl,codec_step
	ld (hl),005h
	ret
no_dir:
	ld a,(freq_idx)
	cp 009h
	ret c
	ld a,(radio_on)
	or a
	ret nz
	ld a,(input)
	and 00ch
	ret nz
	jr set_2
codec_dial_call:
	ld hl,codec_wait
	dec (hl)
	ret nz
	ld (hl),003h
	ld a,(opening_on)
	or a
	call nz,bgm_call
set_2:
	call copy_88
	ld hl,codec_step
	ld (hl),002h
	ret
; B8F6h. Copies a 40h by 20h block from (40h, 88h) to (0, D8h).
copy_88:
	ld hl,04088h
	ld de,000d8h
	ld bc,04020h
	ld a,(vram_page)
	call hmmm
	ld de,codec_box_y
	ld hl,codec_box_closed
	ld bc,00004h
	ldir
	ret
; The box record to start from: a line in the middle, Y 93h, X 5Ch, height 0, width 8.
codec_box_closed:
	defb 093h,05ch,000h,008h
; The first number key. It goes in the last place with Ah to its left, the glyph after 9,
; and the meter drops to 0.
codec_digit_1:
	call digit_pick
	ld a,0a0h
	or b
	ld (freq_frac),a
	ld hl,freq_idx
	xor a
	ld (hl),a
	inc hl
	ld (hl),a
	call draw_a7
	xor a
	ld (dial_idle),a
	ld hl,codec_step
	inc (hl)
	ret
; B931h. B is the lowest number key pressed, 0 to 9. Plays its tone.
digit_pick:
	ld b,000h
	ld a,(digits_new)
	or a
	jr nz,sh_96
	ld b,008h
	ld a,(digits_new+1)
sh_96:
	rra
	jr c,got_b
	inc b
	jr sh_96
got_b:
	push bc
	call mix_b
	pop bc
	ret
; B94Ah. The tone of number key B, one of three.
mix_b:
	ld a,b
	call dispatch_a
	defw sfx_key_tone_1
	defw sfx_key_tone_1
	defw sfx_key_tone_2
	defw sfx_key_tone_3
	defw sfx_key_tone_1
	defw sfx_key_tone_2
	defw sfx_key_tone_3
	defw sfx_key_tone_1
	defw sfx_key_tone_2
	defw sfx_key_tone_3
; B962h. Step 1, waiting for the second number key. It shifts the first digit up, adds
; this one and goes back to step 0.
codec_digit_2:
	ld hl,digits_new
	ld a,(hl)
	inc hl
	or (hl)
	ret z
	call digit_pick
	ld hl,freq_frac
	ld a,(hl)
	rla
	rla
	rla
	rla
	and 0f0h
	or b
	ld (hl),a
	ld hl,codec_step
	dec (hl)
	ret
; B97Dh. Step 2, a call coming in. Lets the meter climb first when that is due, then
; opens the box. Fully open, it goes to step 9 with the script at codec_script.
codec_open:
	call codec_meter_due
	ld a,(codec_step)
	cp 002h
	ret nz
	call codec_box_open_step
	ld a,(codec_box_height)
	cp 02ah
	ret c
	ld hl,codec_step
	ld (hl),009h
	ld hl,(codec_script)
	jp run_53
; B99Ah. Once per call, before the other side speaks: keeps codec_step and goes to step
; 0Ch for the meter to climb. Not when Snake is the first to speak, nor when speaker 7Ch
; is in scene 3. codec_meter_done is 1 once it is done.
codec_meter_due:
	ld hl,codec_meter_done
	ld a,(hl)
	or a
	ret nz
	ld hl,(codec_script)
	call byte_97
	ld b,a
	cp 076h
	ret z
	ld a,(scene_id)
	cp 003h
	jr nz,not_7c
	ld a,b
	cp 07ch
	ret z
not_7c:
	ld a,(codec_step)
	ld (codec_step_kept),a
	ld a,00ch
	ld (codec_step),a
	ret
; B9C1h. One frame of the box opening.
codec_box_open_step:
	call codec_box_paint
	jr codec_box_grow
; B9C6h. Fills the two rows at the bottom of the box with 99h, the inside, if it is open
; at all.
codec_box_paint:
	ld a,(codec_box_height)
	or a
	ret z
	call codec_box_bottom
	dec l
	ld a,099h
	jp hmmv
; B9D4h. Fills those rows with color 0.
codec_box_erase:
	call codec_box_bottom
	xor a
	jp hmmv
; B9DBh. The rectangle for the bottom two rows of the box, C lines high.
codec_box_bottom:
	call codec_box_rect
	ld b,d
	ld d,a
	ld a,l
	add a,e
	ld l,a
	ld c,002h
	ret
; First the line grows 4 pixels to each side until it reaches the left edge, then the
; box grows 2 lines down a frame.
codec_box_grow:
	ld hl,codec_box_x
	ld a,(hl)
	cp 004h
	jr c,codec_box_grow_y
	ld a,(hl)
	sub 004h
	ld (hl),a
	inc hl
	inc hl
	ld a,(hl)
	add a,008h
	ld (hl),a
	call codec_box_rect
	ld b,d
	ld c,007h
	jp line_x
codec_box_grow_y:
	inc hl
	ld a,(hl)
	add a,002h
	ld (hl),a
	call codec_box_rect
	ld c,007h
	jp rect
; BA0Eh. Loads the box: L and H are Y and X, E and D height and width. A is vram_page.
codec_box_rect:
	ld hl,codec_box_y
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld l,c
	ld h,b
	ld a,(vram_page)
	ret
; BA1Eh. Draws color-0Dh rectangles at (0Eh, 16h) and (8Eh, 16h).
two_0d:
	ld hl,00e16h
	ld de,02434h
	call rect_0d
	ld hl,08e16h
	ld de,02434h
; BA2Dh. Draws a color-0Dh rectangle at HL, size DE, on vram_page.
rect_0d:
	ld a,(vram_page)
	ld c,00dh
	jp rect
; BA35h. scene_id of 3 uses A of 0Bh. Otherwise A is 0. DE is 1018h.
band_18:
	ld a,(scene_id)
	cp 003h
	ld a,00bh
	jr z,a_0b
	xor a
a_0b:
	ld b,000h
	ld de,01018h
	jp portrait_arm_09
; BA47h. Starts wiping in the contact's portrait at (90h, 18h), if the frequency is in
; codec_slots.
portrait_answer_open:
	call codec_slot_find
	ret nc
	ld hl,portrait_wipe
	ld (hl),001h
	inc a
	push af
	call list_93e5_09
	pop af
	ld de,09018h
	ld b,001h
	call portrait_arm_09
	xor a
	ld hl,portrait_scan
	ld (hl),a
	inc a
	ld (hl),a
	ret
; BA66h. Step 3. Nothing goes to it. Waits for the text to end and a key, like
; codec_talk_end, and goes on to step 4.
codec_read_unused:
	ld a,(portrait_wipe)
	cp 001h
	ret z
	call text_step_09
	ld a,(text_key)
	cp 002h
	jr z,do_9b
	ld a,(text_open)
	or a
	ret nz
do_9b:
	call set_dd
	ld a,(text_key)
	cp 003h
	jr nc,do_a8
	ld a,(input_edge)
	and 030h
	jr nz,codec_step_next
	ld a,007h
	call SNSMAT
	rla
	ret c
do_a8:
	call clr_dd
; BA96h. Goes to the next step.
codec_step_next:
	ld hl,codec_step
	inc (hl)
	ret
; BA9Bh. text_key of 2 stores 3. Otherwise it clears text_key and text_open.
set_dd:
	ld a,(text_key)
	cp 002h
	jr nz,clr_dd
	ld a,003h
st_3:
	ld (text_key),a
	ret
; BAA8h. Clears text_key and text_open.
clr_dd:
	xor a
	ld (text_key),a
	ld (text_open),a
	ret
; BAB0h. Step 4, hanging up. Closes the box and wipes the portrait out, then goes back
; to step 0 with dial_idle set, so the meter falls. A call that had its own song brings
; the area's back.
codec_hang_up:
	xor a
	ld (freq_settled),a
	ld a,(freq_noise_on)
	or a
	jr z,do_27
	xor a
	ld (freq_noise_on),a
	call snd_stop_sfx
do_27:
	call codec_box_close_step
	ld a,(codec_box_x)
	cp 05ch
	ret nz
	call portrait_b_wipe
	call row_e3
	xor a
	ld (codec_step),a
	ld (incoming_call),a
	ld (call_going),a
	inc a
	ld (dial_idle),a
	ld (dial_wait),a
	ld hl,call_song_on
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	ld a,(freq_frac)
	cp 051h
	jr z,end_fe
	cp 082h
	jr z,end_fe
; BAF4h. phase set jumps to 8C24h. Otherwise it jumps to 8E81h.
end_f4:
	ld a,(phase)
	or a
	jp nz,stub_late_09
	jp run_stub_09
end_fe:
	call snd_stop_sfx
	call end_f4
	call cell_50
	ld a,(phase)
	or a
	ret nz
	ld hl,stub_hold
	ld (hl),0ffh
	ret
; BB12h. bosses of 1 and cell0 of 7 or 8 stores bgm_boss_fight_2 at stub_ptr.
cell_50:
	ld a,(bosses)
	cp 001h
	ret nz
	ld a,(cell0)
	sub 007h
	cp 002h
	ret nc
	ld hl,bgm_boss_fight_2
	ld (stub_ptr),hl
	ret
; BB27h. One frame of the box closing.
codec_box_close_step:
	call codec_box_shrink
	ld a,(codec_box_height)
	or a
	ret z
	jp codec_box_erase
; BB32h. The box loses 2 lines a frame. Once it is a line, it shrinks 4 pixels from each
; side.
codec_box_shrink:
	ld a,(codec_box_height)
	or a
	jr nz,codec_box_shrink_y
	call codec_box_rect
	ld b,d
	ld c,000h
	call line_x
	ld hl,codec_box_y
	inc hl
	ld a,(hl)
	add a,004h
	ld (hl),a
	inc hl
	inc hl
	ld a,(hl)
	sub 008h
	ld (hl),a
	call row_e3
	call codec_box_rect
	ld b,d
	ld c,007h
	jp line_x
; BB5Bh. Copies one row of the strip with hmmm.
row_e3:
	xor a
	ld c,002h
	jr row_c
row_h:
	ld a,(codec_box_height)
	cp 016h
	ret nc
	inc a
	ld c,004h
row_c:
	add a,0e3h
	ld l,a
	sub 050h
	ld e,a
	ld h,000h
	ld d,040h
	ld b,d
	ld a,(vram_page)
	rla
	rla
	and 00ch
	jp hmmm
codec_box_shrink_y:
	ld hl,codec_box_height
	ld a,(hl)
	sub 002h
	ld (hl),a
	ld a,(hl)
	or a
	jp z,codec_box_erase
	call codec_box_rect
	ld c,007h
	call rect
	jp row_h
; BB95h. portrait_slots+8 set stores 2 at portrait_wipe and portrait_slots+8+1.
portrait_b_wipe:
	ld a,(portrait_slots+8)
	or a
	ret z
	ld a,002h
	ld (portrait_wipe),a
	ld (portrait_slots+8+1),a
	ret
; BBA3h. Step 5, Snake calls. Opens the box, then boxes the line he says.
codec_send:
	call codec_box_open_step
	ld a,(codec_box_height)
	cp 02ah
	ret c
	ld hl,codec_step
	inc (hl)
	call id_24
	jp @rows_09
; BBB6h. freq_frac of 24h, with freq_66_heard set, sets story_freq_campbell_24 and stores 24h at codec_slots.
id_24:
	ld a,(freq_frac)
	cp 024h
	ret nz
	ld hl,story_flags+(story_freq_campbell_24>>3)
	bit 7-(story_freq_campbell_24&7),(hl)
	ret nz
	ld a,(freq_66_heard)
	or a
	ret z
	set 7-(story_freq_campbell_24&7),(hl)
	res 7-(story_freq_24_ahead&7),(hl)
	ld hl,codec_slots
	ld (hl),024h
	ret
; BBD1h. Step 6. Waits until his line is typed out, then sets codec_wait to 30h.
codec_send_type:
	call text_step_09
	ld a,(text_open)
	or a
	ret nz
	ld hl,codec_wait
	ld (hl),030h
	jp codec_step_next
; BBE1h. Step 7. After 30h frames looks for an answer: step 8 if a trigger record
; matches, step 4 if none does.
codec_send_wait:
	ld hl,codec_wait
	dec (hl)
	ret nz
	call clr_9c
	ld a,(codec_hit)
	or a
	jr z,set_4
	call box_98
	ld hl,codec_wait
	ld (hl),003h
	jp codec_step_next
set_4:
	ld hl,codec_step
	ld (hl),004h
	ret
; BC00h. Clears codec_hit. A hit in the codec_slots scan jumps to 63C0h.
clr_9c:
	xor a
	ld (codec_hit),a
	call codec_slot_find
	ret nc
	jp walk_09
; BC0Bh. Carry when freq_frac is one of codec_slots, and codec_slot is then its index.
; Scenes 8 and 9 never find one.
codec_slot_find:
	ld a,(scene_id)
	cp 008h
	jr z,miss_a0
	ld a,(scene_id)
	cp 009h
	jr z,miss_a0
	ld a,(freq_frac)
	ld c,a
	ld b,010h
	ld hl,codec_slots
scan_22:
	ld a,(hl)
	cp c
	jr z,hit_a0
	inc hl
	djnz scan_22
miss_a0:
	or a
	ret
hit_a0:
	or a
	ret z
	ld a,010h
	sub b
	ld (codec_slot),a
	scf
	ret
; BC35h. Step 8. The meter climbs one every 3 frames. At 9 the answer starts, with the
; portrait.
codec_answer:
	ld hl,codec_wait
	dec (hl)
	ret nz
	ld (hl),003h
	call meter_climb
	ld a,(freq_idx)
	cp 009h
	ret c
	inc a
	ld (freq_settled),a
	ld hl,(codec_script)
	call run_53
	call codec_step_next
	ld hl,codec_meter_done
	ld (hl),001h
	jp portrait_answer_open
; BC5Ah. Step 9, the other side talks. When a text is done, codec_list_resume goes on
; with the list.
codec_talk:
	call codec_meter_due
	ld a,(codec_step)
	cp 009h
	ret nz
	ld a,(portrait_wipe)
	cp 001h
	ret z
	call text_step_09
	ld a,(text_key)
	cp 002h
	jr z,skip_20
	ld a,(text_open)
	or a
	ret nz
skip_20:
	call set_dd
	jp codec_list_resume
; BC7Eh. Step 0Ah, a pause between two texts. Then the next script starts and step 9
; goes on.
codec_talk_pause:
	ld hl,codec_wait
	dec (hl)
	ret nz
	call box_98
	ld hl,(codec_script)
	call run_53
	ld hl,codec_step
	ld (hl),009h
	ret
; BC92h. Step 0Bh, the last text is read. A key hangs up, or call_end_wait in a call
; that ends itself. In the opening the song fades out first.
codec_talk_end:
	ld a,(text_key)
	cp 003h
	jr z,to_4b
	ld a,(call_ends_itself)
	or a
	jr z,key_a6
	ld hl,call_end_wait
	dec (hl)
	jr z,to_4b
	ret
key_a6:
	ld a,(input_edge)
	and 030h
	jr nz,to_4b
	ld a,007h
	call SNSMAT
	rla
	ret c
to_4b:
	call clr_dd
	ld a,(opening_on)
	or a
	call nz,snd_fade_all
	ld hl,codec_step
	ld (hl),004h
	ret
; BCC4h. Step 0Ch, an incoming call before the caller speaks. The first frame starts the
; portrait. Then the meter climbs to 9, and the step kept in codec_step_kept goes on.
codec_meter_climb:
	ld hl,codec_meter_done
	ld a,(hl)
	or a
	jr z,arm_ec
	call meter_climb
	ld a,(portrait_wipe)
	cp 001h
	ret z
	ld a,(freq_idx)
	cp 009h
	ret c
	ld a,(codec_step_kept)
	ld (codec_step),a
	ret
arm_ec:
	ld (hl),001h
	jp portrait_answer_open
; BCE6h. Every third frame: left and right step the frequency, and the meter moves.
dial_tick:
	ld hl,dial_wait
	dec (hl)
	ret nz
	ld (hl),003h
	call dial_move
	jr meter_move
; BCF2h. Right adds 1 to freq_frac and left takes 1 away, as BCD, so 99 and 00 meet.
; Both together do nothing.
dial_move:
	ld a,(input)
	and 00ch
	or a
	ret z
	cp 00ch
	ret z
	xor a
	ld (dial_idle),a
	ld a,(input)
	bit 3,a
	ld hl,freq_frac
	ld a,(hl)
	jr nz,add_90
	sub 001h
store_da:
	daa
	ld (hl),a
	ret
add_90:
	add a,001h
	jr store_da
; The meter climbs while the frequency is on a contact that codec_slot_on has marked,
; unless dial_idle is set. Otherwise it falls. Nothing marks one, so tuning alone never
; moves it up.
meter_move:
	ld hl,freq_idx
	ld a,(hl)
	ld (freq_idx_shown),a
	call codec_slot_test
	ld hl,freq_idx
	jr nc,meter_fall
	ld a,(dial_idle)
	or a
	jr nz,meter_fall
	ld a,(hl)
	cp 009h
	ret nc
	inc a
	ld (hl),a
	ret
meter_fall:
	ld a,(hl)
	or a
	ret z
	dec a
	ld (hl),a
	ret
; BD36h. Carry when freq_frac is in codec_slots and its bit in codec_slot_on is set.
codec_slot_test:
	ld a,(freq_frac)
	ld c,a
	ld b,010h
	ld hl,codec_slots
scan_3f:
	ld a,(hl)
	cp c
	jr z,hit_3f
	inc hl
	djnz scan_3f
	or a
	ret
hit_3f:
	ld a,010h
	sub b
	inc a
	cp 009h
	ld hl,codec_slot_on
	jr c,hi_bit
	sub 008h
	inc hl
hi_bit:
	ld b,a
	ld a,(hl)
rot_c:
	rra
	rr c
	djnz rot_c
	rl c
	ret
; BD60h. Moves the meter up by 1, or straight to 9 in a scene, with sfx_freq on the
; first step.
meter_climb:
	ld hl,freq_idx
	ld a,(hl)
	cp 009h
	ret nc
	ld (freq_idx_shown),a
	ld a,(scene_id)
	or a
	ld a,009h
	jr nz,cap_77
	ld hl,freq_idx
	ld a,(hl)
	inc a
cap_77:
	cp 009h
	jr c,store_9
	ld a,009h
store_9:
	ld (hl),a
	ld hl,freq_sounded
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_freq
; BD89h. Draws freq_frac at (70h, 48h).
show_90:
	ld hl,freq_frac
	ld de,07048h
	jr one_nyb
; BD91h. Draws freq_frac, then freq_frac+1, then the low nibble of freq_frac+2, stepping
; X left by 8. 01h 40h 15h is 140.15.
show_91:
	call show_90
	inc hl
	ld a,d
	sub 008h
	ld d,a
	call one_nyb
	inc hl
	ld a,(hl)
	jr glyph_f
; BDA0h. Draws both nibbles of the byte at HL, at DE.
one_nyb:
	ld a,(hl)
	call glyph_f
	ld a,(hl)
	rra
	rra
	rra
	rra
; BDA9h. Draws the low nibble of A at DE and steps X left by 8.
glyph_f:
	push hl
	push de
	and 00fh
	add a,a
	ld hl,nyb_w
	call add_hl_a
	ld bc,00201h
	call grid_copy_09
	pop de
	pop hl
	ld a,d
	sub 008h
	ld d,a
	ret
nyb_w:
	defb 008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,018h,013h,01bh,01bh
; BDD7h. Draws the meter when it has moved.
meter_draw:
	ld a,(freq_idx_shown)
	ld b,a
	ld a,(freq_idx)
	cp b
	ret z
	cp 009h
	jp c,draw_a7
	ld (freq_idx_shown),a
dr_a7:
	jp draw_a7
; BDEBh. Fills the B0h by 20h block at (8, 98h) with 99h on vram_page.
box_98:
	ld hl,00898h
	ld bc,0b020h
	ld a,(vram_page)
	ld d,a
	ld a,099h
	jp hmmv
; BDFAh. A scan line runs down the contact's portrait, one row every other frame, but
; not while the cigarette radio plays. This puts back the row it was on.
portrait_scan_off:
	ld a,(radio_on)
	or a
	ret nz
	ld a,(tick)
	rra
	ret c
	ld a,(portrait_scan)
	ld de,09018h
	add a,e
	ld e,a
	ld h,d
	ld l,e
	ld bc,02001h
	jp hmmm_from_other
; BE14h. Moves the scan line down a row, and back to the top after 30h.
portrait_scan_step:
	ld a,(radio_on)
	or a
	ret nz
	ld a,(tick)
	rra
	ret c
	ld hl,portrait_scan
	inc (hl)
	ld a,(hl)
	cp 030h
	ret c
	ld (hl),000h
	ret
; BE29h. Draws the scan line's row onto vram_page.
portrait_scan_on:
	ld a,(radio_on)
	or a
	ret nz
	ld a,(tick)
	rra
	ret c
	ld a,(portrait_scan)
	ld de,09018h
	add a,e
	ld e,a
	ld a,(portrait_scan)
	ld hl,0d0d0h
	add a,l
	ld l,a
	ld a,(vram_page)
	rlca
	rlca
	or 003h
	ld bc,02001h
	jp hmmm
	call run_53
; BE53h. Calls find_24. Carry dispatches flag_go on the index. text_b04e is index 1Ch, which plays bgm_briefing. Then it jumps to 64F4h.
run_53:
	push hl
	call find_24
	jr nc,no_43
	call flag_go_09
no_43:
	pop hl
	jp arm_box_09
; BE60h. Reads the number keys. digits_down is what is held, digits_new what was not
; held before.
read_key:
	call rows_09
	call digits_store_low
	call rows_1a
	jr digits_store_high
; BE6Bh. The low byte, keys 0 to 7.
digits_store_low:
	ld hl,digits_down
	jr digits_store
; The high byte, keys 8 and 9.
digits_store_high:
	ld hl,digits_down+1
	jr digits_store
; Stores A in the held byte at HL, and the bits that are new two bytes before it.
digits_store:
	ld c,(hl)
	ld (hl),a
	xor c
	and (hl)
	dec hl
	dec hl
	ld (hl),a
	ret
; BE7Dh. Returns keyboard rows 0, 9, and 10 in A.
rows_09:
	xor a
	call SNSMAT
	cpl
	push af
	ld a,009h
	call SNSMAT
	cpl
	push af
	ld a,00ah
	call SNSMAT
	cpl
	pop bc
	rra
	rr b
	rra
	rr b
	rra
	rr b
	ld a,b
	pop bc
	or b
	ret
; BE9Eh. Returns row 1 bits 0-1 and row 10 bits 3-4 in A.
rows_1a:
	ld a,001h
	call SNSMAT
	cpl
	and 003h
	push af
	ld a,00ah
	call SNSMAT
	cpl
	rra
	rra
	rra
	and 003h
	pop bc
	or b
	ret
; BEB5h. An incoming call sets the dial: to the caller's slot through caller_slots, or
; to 00 in scenes from 7 on.
freq_set_caller:
	ld a,(scene_id)
	cp 007h
	jr nc,clr_d0
	call byte_b7
	cp 0d0h
	ld b,076h
	jr c,sub_b
	ld b,0cah
sub_b:
	sub b
	ld hl,caller_slots
	call add_hl_a
	ld a,(hl)
	ld hl,codec_slots
	call add_hl_a
	ld a,(hl)
	ld (freq_frac),a
	ret
clr_d0:
	xor a
	ld (freq_frac),a
	ret
; BEDFh. freq_noise_on or radio_on set returns. freq_idx of 1 plays sfx_freq.
; freq_idx of 8 plays song 2Eh. Holly's countdown passed 8. near_take
; plays that id too (sfx_transceiver_cutoff). Either step stores 1 at freq_sounded.
freq_sound_check:
	ld a,(freq_noise_on)
	or a
	ret nz
	ld a,(radio_on)
	or a
	ret nz
	ld hl,freq_sounded
	ld a,(freq_idx)
	or a
	jr z,zero_77
	cp 009h
	jr z,zero_77
	cp 001h
	jr z,one_77
	cp 008h
	ret nz
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_transceiver_cutoff
one_77:
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_freq
zero_77:
	ld (hl),000h
	ret
; BF10h. freq_frac of 66h sets freq_noise_on and plays song 29h through sfx_radio_noise. 7 returns.
freq_noise_check:
	ld a,(story_flags+(story_freq_campbell_66>>3))
	bit 7-(story_freq_campbell_66&7),a
	ret z
	ld a,(story_flags+(story_crevasse_crossed>>3))
	bit 7-(story_crevasse_crossed&7),a
	ret z
	ld a,(freq_settled)
	or a
	ret z
	ld hl,freq_noise_on
	ld a,(freq_frac)
	cp 066h
	jr z,set_70
	cp 007h
	ret z
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	jp snd_stop_sfx
set_70:
	ld a,(hl)
	or a
	ret nz
	ld a,001h
	ld (hl),a
	ld (freq_66_heard),a
	jp sfx_radio_noise
; BF42h. The 140.07 radio. Tuned to 07h with equip_cigarettes, it sets radio_on
; once and music_radio_song plays a song picked by tick. freq_idx then follows the
; driver's scc_4+chan.out_volume through music_radio_levels. A live boss probe (probe_09), in_duct,
; phase, in_car, or gfx_id 02h (the anthem room) or 2Ah (the tap-code room) refuses. Tuning away
; clears radio_on and end_8b restores the area song. 66h returns.
music_radio:
	call probe_09
	ld hl,radio_on
	ld a,b
	or a
	jr nz,music_radio_off
	ld a,(in_duct)
	or a
	jr nz,music_radio_off
	ld a,(gfx_id)
	cp 02ah
	jr z,music_radio_off
	cp 002h
	jr z,music_radio_off
	ld a,(equipped_item)
	dec a
	jr nz,music_radio_off
	ld a,(phase)
	or a
	jr nz,music_radio_off
	ld a,(in_car)
	or a
	jr nz,music_radio_off
	ld a,(freq_frac)
	cp 007h
	jr z,music_radio_on
	cp 066h
	jr nz,music_radio_off
	ret
; Marks the radio on and plays a song.
music_radio_on:
	ld a,(hl)
	or a
	jr nz,music_radio_meter
	ld (hl),001h
	call music_radio_song
	jr music_radio_meter
; The frequency is no longer 07h. Brings the area song back.
music_radio_off:
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
; BF8Bh. Calls snd_stop_all. phase set jumps to 8C24h. Otherwise it jumps to 8EB6h.
end_8b:
	call snd_stop_all
	ld a,(phase)
	or a
	jp nz,stub_late_09
	jp stub_now
; Turns the driver's level into a meter position.
music_radio_meter:
	ld a,(scc_4+chan.out_volume)
	ld hl,music_radio_levels
	call lookup_byte
	ld (freq_idx),a
	ret
music_radio_levels:
	defb 001h,001h,001h,001h,001h,001h,002h,002h,003h,003h,004h,005h,006h,007h,008h,009h
; BFB5h. Picks one of sixteen songs by tick.
music_radio_song:
	call snd_stop_all
	ld a,(tick)
	rra
	and 00fh
	call dispatch_a
	defw bgm_radio_1
	defw bgm_radio_2
	defw bgm_intro
	defw bgm_intro_2
	defw bgm_confession
	defw bgm_pettrovich
	defw bgm_reunion
	defw bgm_natasha_dies
	defw bgm_rescue
	defw bgm_staff_roll
	defw bgm_cast
	defw bgm_grey_fox_dies
	defw bgm_glider
	defw bgm_alert_prison
	defw bgm_alert_no_backup
	defw bgm_bad_call
; Index is the speaker minus 76h. Holly (78h) is 2, and that byte is 3.
caller_slots:
	defb 000h,000h,003h,001h,002h,004h,006h,006h,005h,007h
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch
	defb 000h,000h,000h
; BFF9h. Bank tail: the same bytes end another bank (game-notes "Bank tails"). Was hl_a4.
tail_bff9:
	defb 0c0h,021h,0a4h,0d8h,0c3h,0e5h,0b3h


