; Bank 09 at A000h. page_a000_09 maps this window.

; A000h. Takes off with the hang glider: equipped, on the terrace (pager 0Dh screen 5)
; at the edge (pos_y below 28h), up held, the wind north and wind_known set. Lands on
; the Tower's rear.
glider_take_off:
	ld a,(equipped_item)
	cp equip_glider
	ret nz
	ld a,(pager_index)
	cp zone_tower_floor_20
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
	call clear_phase_09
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
	call zone_change_09
	ld a,001h
glider_take_off_song:
	ld (song_wait),a
	ld hl,bgm_glider
	ld (song_due),hl
	ld a,act_away
	ld (player_state),a
	xor a
	ld (glider_tick),a
	call snake_sprites_off_09
	call glider_start
	jp glider_sprites_load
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
glider_return:
	ret
; A070h. Fills 10h bytes at DC00h with E0h.
snake_sprites_off_09:
	ld hl,sprite_attr
	ld a,0e0h
	ld bc,0000fh
	jp fill_with
; A07Bh. One frame of the flight, on the Tower's rear only.
glider_fly:
	ld a,(pager_index)
	cp zone_tower_rear
	ret nz
	ld a,(glider_on)
	or a
	ret z
	call glider_run
	ld a,(glider_on)
	or a
	call nz,glider_return
	jp glider_draw_09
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
	ld (hl),act_glider_land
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
	call actor_sprites_load_09
	call shot_sprites_load_09_b
	ld hl,0d8a4h
	call hud_slot_blank_09
	ld hl,area_music
	ld (hl),007h
	jp bgm_outdoors
; A163h. The people of a screen who are not actors: Petrovich through the binoculars,
; Natasha in the toilet, and Holly in her cell until she is free.
screen_people_load:
	ld a,(scene_id)
	or a
	ret nz
	call petro_through_binoculars
	call natasha_toilet_show
	ld a,(story_flags+(story_holly_free>>3))
	and (080h>>(story_holly_free&7))|(080h>>(story_holly_rescued&7))
	ret nz
	ld a,(follower_c)
	or a
	call nz,screen_sprites_load
	ld hl,follower_c
	ld (hl),000h
	call in_holly_cell
	ret nz
	ld hl,follower_c
	ld de,06070h
	ld bc,00201h
	call follower_set
	call holly_sprites_load
	jp draw_follower_c_09
; A196h. Loads the sprites of the screen again. With the cigarettes in hand (item 1) it
; unpacks their picture to E200h too.
screen_sprites_load:
	call figure_store_load_09
	ld a,(equipped_item)
	dec a
	jp z,smoke_sprites_load_09
	ret
; A1A1h. Looks whether a scene starts on this screen. After the last stand it also
; counts helicopter_wait down and calls the helicopter.
scene_triggers:
	ld a,(scene_id)
	or a
	ret nz
	call petro_scene_start
	call rest_scene_start
	call toilet_scene_start
	call bridge_scene_start
	call blast_scene_start
	call holly_scene_start
	call back_scene_start
	call stand_scene_start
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
	cp zone_prison_escape
	ret nz
	ld a,(screen_id)
	cp 005h
	ret nz
	ld hl,(helicopter_wait)
	ld a,h
	or l
	jr z,heli_wait_over
	dec hl
	ld (helicopter_wait),hl
	ret
heli_wait_over:
	ld hl,helicopter_state
	ld a,(hl)
	or a
	jr nz,heli_wait_guards
	ld (hl),001h
heli_wait_guards:
	call store_2_if_clear_09
	ld hl,helicopter_state
	ld a,(hl)
	cp 002h
	jr nz,heli_wait_shot
	xor a
	ld (ammo_endless),a
heli_wait_shot:
	ld a,(helicopter_due)
	or a
	ret z
	call any_shot_ix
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
	call scene_start
	ld hl,sprite_attr+068h
	ld a,0e0h
	ld bc,00017h
	call fill_with
	ld hl,scene_wait
	ld (hl),020h
	call snd_stop_sfx
	jp text_box_top_09
; A239h. any_shot, keeping IX.
any_shot_ix:
	push ix
	call any_shot
	pop ix
	ret
; A241h. Carry when one of the six shots slots is in use.
any_shot:
	ld ix,shots
	ld b,006h
any_shot_loop:
	ld a,(ix+actor.kind)
	or a
	jr z,any_shot_next
	scf
	ret
any_shot_next:
	ld de,00010h
	add ix,de
	djnz any_shot_loop
	or a
	ret
; A258h. Pettrovich in his cell, when the binoculars look into it before he is met.
petro_through_binoculars:
	ld a,(equipped_item)
	cp equip_binoculars
	ret nz
	ld a,(story_flags+(story_petro_met>>3))
	bit 7-(story_petro_met&7),a
	ret nz
	ld hl,follower_b
	ld (hl),000h
	call in_petro_cell
	ret nz
	ld hl,follower_b
	ld de,01060h
	ld bc,00301h
	call follower_set
	jp draw_follower_b_09
; A27Ch. Scene 1 starts as Snake enters Pettrovich's cell.
petro_scene_start:
	ld a,(story_flags+(story_petro_met>>3))
	bit 7-(story_petro_met&7),a
	ret nz
	call in_petro_cell
	ret nz
	ld a,story_petro_met
	call set_story_09
	ld hl,story_flags+(story_petro_ahead>>3)
	res 7-(story_petro_ahead&7),(hl)
	ld hl,follower_b
	ld de,01060h
	ld bc,00301h
	call follower_set
	call draw_follower_b_09
	ld a,002h
	ld (dir),a
	dec a
	ld hl,text_box_narrow
	ld (hl),a
	ld c,a
	call scene_start
	jp text_box_away_09
; A2B0h. Z in the east half of room 2Ah.
in_petro_cell:
	ld a,(gfx_id)
	cp 02ah
	ret nz
	ld a,(cell1)
	cp 008h
	ret
; A2BCh. Scene 2 starts on Zanzibar B3 screen 0Ch, in the waterway, with Natasha and
; Pettrovich behind Snake.
rest_scene_start:
	ld a,(story_flags+(story_waterway_rest>>3))
	rla
	rla
	ret c
	ld a,(follow_mode)
	cp 002h
	ret nz
	ld a,(pager_index)
	cp zone_zanzibar_b3
	ret nz
	ld a,(screen_id)
	cp 00ch
	ret nz
	ld a,story_waterway_rest
	call set_story_09
	ld a,001h
	ld (dir),a
	ld c,002h
	call scene_start
	ld a,001h
	ld (text_box_narrow),a
	jp text_box_low_09
; A2EBh. Natasha in the women's toilet, unless the binoculars are up.
natasha_toilet_show:
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	call in_womens_toilet
	ret nz
	ld hl,follower_a
	ld de,04d9dh
	ld bc,00201h
	call follower_set
	jp draw_follower_a_09
; A304h. Scene 3 starts when Snake stands before Natasha in the toilet: pos_y 94h to A3h
; and pos_x 3Ch to 64h. She turns to face him.
toilet_scene_start:
	ld a,(natasha_joined)
	or a
	ret nz
	call in_womens_toilet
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
	call scene_start
	ld a,(dir)
	dec a
	xor 001h
	inc a
	ld hl,follower_a+follower.dir
	ld (hl),a
	ld a,001h
	ld (natasha_joined),a
	call text_box_mid_09
	call shots_wipe
	jp scene_clear_shots
; A341h. Z in the east half of room 18h, until Natasha has been met.
in_womens_toilet:
	ld a,(story_flags+(story_natasha_met>>3))
	bit 7-(story_natasha_met&7),a
	ret nz
	ld a,(gfx_id)
	cp 018h
	ret nz
	ld a,(cell1)
	cp 008h
	ret
; A353h. Scene 4 starts at the bridge, tower rear screen 04h. Snake stands at the bottom
; edge with Natasha on his left and Pettrovich on his right.
bridge_scene_start:
	ld a,(story_flags+(story_waterway_rest>>3))
	bit 7-(story_waterway_rest&7),a
	ret z
	bit 7-(story_bridge_reached&7),a
	ret nz
	ld a,(pager_index)
	cp zone_tower_rear
	ret nz
	ld a,(screen_id)
	cp 004h
	ret nz
	ld hl,follower_a
	ld de,064bch
	ld bc,00101h
	call follower_set
	ld hl,follower_b
	ld d,084h
	call follower_set
	ld a,e
	push af
	call radar_sweep_09
	pop af
	ld (pos_y),a
	ld a,074h
	ld (pos_x),a
	ld a,001h
	ld (dir),a
	ld (step_frame),a
	ld (text_box_narrow),a
	call snake_put_09
	call draw_follower_a_09
	call draw_follower_b_09
	ld a,story_bridge_reached
	call set_story_09
	ld c,004h
	call scene_start
	call text_box_top_09
	call shots_wipe
	jp sfx_duct_beat
; A3B1h. Scene 5 starts as Snake steps onto the bridge: pos_y below A0h and pos_x 68h to
; 7Fh. Natasha, still in the middle, looks left.
blast_scene_start:
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	ret z
	ld a,(story_flags+(story_natasha_dead>>3))
	bit 7-(story_natasha_dead&7),a
	ret nz
	ld a,(pager_index)
	cp zone_tower_rear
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
	call scene_start
	ld a,003h
	ld (follower_a+follower.dir),a
	ld hl,natasha_face_tick
	ld (hl),000h
	call shots_wipe
	jp snd_stop_loop
; A3F2h. Scene 6 starts when Snake stands before Holly in her cell. She turns to face
; him.
holly_scene_start:
	ld a,(story_flags+(story_holly_free>>3))
	and 060h
	ret nz
	bit 7-(story_holly_free&7),a
	ret nz
	bit 7-(story_holly_rescued&7),a
	ret nz
	call in_holly_cell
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
	call scene_start
	ld a,(dir)
	dec a
	xor 001h
	inc a
	ld hl,follower_c+follower.dir
	ld (hl),a
	call shots_wipe
	jp text_box_mid_09
; A434h. Z on screen 2 of room 26h.
in_holly_cell:
	ld a,(gfx_id)
	cp 026h
	ret nz
	ld a,(screen_id)
	cp 002h
	ret
; A440h. Scene 7 starts after Big Boss, on prison B3 screen 0Ch, once Snake is above Y
; 91h. The walker is Holly, at the bottom edge.
back_scene_start:
	ld a,(story_flags+(story_holly_back>>3))
	bit 7-(story_holly_back&7),a
	ret nz
	ld a,(pager_index)
	cp zone_prison_b3
	ret nz
	ld a,(screen_id)
	cp 00ch
	ret nz
	ld a,(pos_y)
	cp 091h
	ret nc
	ld a,001h
	ld (step_frame),a
	call walker_sprites_load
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
	call shots_wipe
	ld c,007h
	jp scene_start
; A47Dh. Scene 8 starts on prison escape screen 05h, once Snake is above Y 9Eh.
stand_scene_start:
	ld a,(edge_id)
	or a
	ret nz
	ld a,(story_flags)
	bit 7-(story_last_stand&7),a
	ret nz
	ld a,(pager_index)
	cp zone_prison_escape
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
; A4A6h. Starts scene C at its first step. seq_id 5 runs scene_frame in place of the
; game's own frame.
scene_start:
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
; A4B9h. Clears the six shots slots and hides their sprites.
shots_wipe:
	ld hl,shots
	ld bc,0005fh
	call fill_byte
	ld hl,sprite_attr+4
	ld bc,00017h
	ld a,0e0h
	jp fill_with
; A4CDh. Puts a follower at HL: state C, Y E, X D, dir B, and shown.
follower_set:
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
	call read_word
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
	call read_word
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
screen_to_other_page:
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
; A5A9h. One frame of a scene.
scene_frame:
	call flip_sat
	call snake_shape_09
	call vdp_wait
	call strip_follower_c_09
	call vdp_wait
	call scene_frame_run
	call draw_follower_c_09
	jp upload_sat
; A5C1h. Runs the scene_id step between the two 8C calls.
scene_frame_run:
	call scene_run
	call tick_log_09
	call snake_put_09
	jp draw_followers_09
; A5CDh. One routine for each scene, scene_id minus 1.
scene_run:
	ld a,(scene_id)
	dec a
	call dispatch_a
	defw petro_scene
	defw rest_scene
	defw toilet_scene
	defw bridge_scene
	defw blast_scene
	defw holly_scene
	defw back_scene
	defw stand_scene
	defw rescue_scene
; A5E6h. Scene 1: Pettrovich in his cell. He is reunited with Natasha, gives card 5, and
; follows.
petro_scene:
	ld a,(scene_step)
	call dispatch_a
	defw petro_scene_begin
	defw petro_scene_down
	defw petro_scene_left
	defw petro_scene_music
	defw petro_scene_talk
	defw card5_give
	defw petro_scene_follow
	defw petro_scene_end
; A5FCh. Snake turns down and the music fades.
petro_scene_begin:
	ld a,002h
	ld (dir),a
	call snd_fade_music
	jr petro_scene_next
; A606h. Snake walks down to Y 60h.
petro_scene_down:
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
	jr petro_scene_next
; A61Eh. Snake walks left to X 20h. Pettrovich turns to him.
petro_scene_left:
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
	jr petro_scene_next
; A639h. bgm_reunion for the three of them.
petro_scene_music:
	call bgm_reunion
	jr petro_scene_next
; A63Eh. He is glad to see them. The three will go in a line, and he has a card for
; Snake.
petro_scene_talk:
	ld hl,bank_32_33.slots_800c
	jp scene_talk
; A644h. Card 5. Then Pettrovich starts to walk.
card5_give:
	call text_box_restore_09
	ld a,001h
	ld hl,rec_card5
	ld (hl),a
	inc hl
	ld (hl),a
	inc a
	ld (follower_b),a
petro_scene_next:
	ld hl,scene_step
	inc (hl)
	ret
; A658h. Pettrovich walks right, past Snake, until he is more than 20h pixels beyond
; him. Then he follows (state 3).
petro_scene_follow:
	ld a,(follower_b+follower.pos_x)
	ld b,a
	ld a,(pos_x)
	add a,020h
	cp b
	ret nc
	ld a,003h
	ld (follower_b+follower.dir),a
	ld (follower_b),a
	jr petro_scene_next
; A66Dh. follow_mode 2: Natasha and Pettrovich both follow. The text box's cells are
; wiped, and bgm_facility is left as the area's music.
petro_scene_end:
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
	call area_song_start_09
	ld hl,bgm_facility
	ld (song_due),hl
	ld hl,song_wait
	ld (hl),0ffh
	ret
; A696h. Scene 2: the rest in the waterway. Pettrovich goes off for a while, and Natasha
; tells Snake about her mother, her skating, and the man she loved, Frank Hunter.
rest_scene:
	ld a,(scene_step)
	call dispatch_a
	defw rest_scene_up
	defw rest_scene_talk
	defw rest_scene_part
	defw rest_scene_places
	defw rest_scene_sit
	defw rest_scene_clear
	defw rest_scene_faces
	defw rest_scene_face_talk
	defw rest_scene_petro_line
	defw rest_scene_petro_talk
	defw rest_scene_screen
	defw rest_scene_petro_in
	defw rest_scene_up_again
	defw rest_scene_last_talk
	defw rest_scene_end
; A6BAh. Snake walks up to Y 3Eh.
rest_scene_up:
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
rest_scene_next:
	ld hl,scene_step
	inc (hl)
	ret
; A6D2h. Pettrovich can't go on and asks for a rest.
rest_scene_talk:
	ld hl,bank_32_33.slots_800c+8
	jp scene_talk
; A6D8h. Natasha walks right and Pettrovich walks down.
rest_scene_part:
	ld a,002h
	ld (follower_a),a
	ld (follower_b),a
	ld (follower_b+follower.dir),a
	inc a
	ld (dir),a
	inc a
	ld (follower_a+follower.dir),a
	call rest_scene_next
	jp text_box_restore_09
; A6F1h. Natasha stops at X 70h and faces left, Snake goes right to X 50h, and
; Pettrovich leaves by the bottom.
rest_scene_places:
	call rest_scene_snake
	ld a,(follower_a+follower.pos_x)
	cp 070h
	jr c,rest_scene_petro_out
	ld a,001h
	ld (follower_a),a
	ld hl,follower_a+follower.dir
	ld (hl),003h
rest_scene_petro_out:
	ld a,(follower_b+follower.pos_y)
	cp 0e0h
	ret nz
	xor a
	ld (follower_b),a
	ld (follower_b+follower.shown),a
	jr rest_scene_next
; A714h. Snake goes to X 50h, a step every fourth tick, and faces right.
rest_scene_snake:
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
; A73Ch. Natasha and Snake sit down. She becomes a picture on the ground.
rest_scene_sit:
	ld hl,scene_wait
	ld (hl),080h
	xor a
	ld (follower_a+follower.shown),a
	call natasha_sits_keep
	call natasha_sits_load
	call natasha_rest_draw
	call snake_sits
	jp rest_scene_next
; A754h. Snake sits: pose 8.
snake_sits:
	ld a,004h
	ld (op_id),a
	ld a,001h
	ld (hold),a
	ld a,008h
	ld (pose_id),a
	ret
; A764h. Keeps the ground where Natasha sits.
natasha_sits_keep:
	call natasha_sits_box
	jp hmmm_to_other
; A76Ah. Puts that ground back.
natasha_sits_lift:
	call natasha_sits_box
	ex de,hl
	jp hmmm_from_other
; A771h. HL is her place, X 68h and Y 37h. DE is where its ground is kept, X DCh and Y
; C0h.
natasha_sits_box:
	ld hl,06837h
	ld de,0dcc0h
	ld bc,01010h
	ret
; A77Bh. After 80h frames the screen is kept and goes black for the faces.
rest_scene_clear:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call rest_scene_next
	call natasha_hide
	call screen_to_other_page
	jp play_area_clear
; A78Ch. The faces of Snake and Natasha, and bgm_pettrovich.
rest_scene_faces:
	call face_colors_09
	xor a
	call face_load_09
	ld a,009h
	call face_load_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,009h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	call bgm_pettrovich
	call text_box_away_09
	jp rest_scene_next
; A7B3h. Natasha's story.
rest_scene_face_talk:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+2
	jp scene_talk
; A7BCh. The text box goes narrow for Pettrovich, who is back.
rest_scene_petro_line:
	call portraits_tick_09
	call text_box_black_09
	ld a,001h
	ld (text_box_narrow),a
	jp rest_scene_next
; A7CAh. Pettrovich, from outside the picture: "Hey!! Sorry to keep you."
rest_scene_petro_talk:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+6
	jp scene_talk
; A7D3h. The faces go and the screen comes back.
rest_scene_screen:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call text_box_black_09
	call colors_id_09
	call snake_sits
	call screen_back
	jp rest_scene_next
; A7EBh. Copies the C0h square back from the other page (screen_to_other_page).
screen_back:
	ld hl,00000h
	ld e,l
	ld d,h
	ld bc,0c0c0h
	jp hmmm_from_other
; A7F6h. Pettrovich comes in from the bottom.
rest_scene_petro_in:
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
	jp rest_scene_next
; A811h. When he has reached Y 60h he stops, and the other two stand up.
; story_waterway_rested is set.
rest_scene_up_again:
	ld a,(follower_b+follower.pos_y)
	cp 060h
	ret nc
	ld a,001h
	ld (follower_b),a
	call natasha_sits_lift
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
	call text_box_away_09
	jp rest_scene_next
; A842h. "A long trip to the toilet." They go on.
rest_scene_last_talk:
	ld hl,bank_32_33.slots_800c+4
	jp scene_talk
; A848h. follow_mode 3 from here.
rest_scene_end:
	call text_box_restore_09
	xor a
	ld (scene_id),a
	ld (text_box_narrow),a
	ld a,003h
	ld (follow_mode),a
	call state_restore
	call zone_tiles_restore_09
	call area_song_start_09
	jp snd_fade_all
; A863h. Scene 3: Natasha in the women's toilet. She says who she is, there is a call,
; and she shows Snake the elevator down to the waterway.
toilet_scene:
	ld a,(scene_step)
	call dispatch_a
	defw toilet_scene_talk
	defw toilet_scene_clear
	defw toilet_scene_faces
	defw toilet_scene_face_talk
	defw toilet_scene_call
	defw toilet_scene_screen
	defw toilet_scene_talk_2
	defw toilet_scene_right
	defw toilet_scene_up
	defw toilet_scene_stop
	defw toilet_scene_turn
	defw toilet_scene_last_talk
	defw toilet_scene_end
; A883h. "Natasha?"
toilet_scene_talk:
	ld hl,bank_32_33.slots_800c+10
	jp scene_talk
; A889h. The screen is kept and goes black for the faces.
toilet_scene_clear:
	call text_box_restore_09
	call screen_to_other_page
	call play_area_clear
	call natasha_hide
; A895h. Increments scene_step.
toilet_scene_next:
	ld hl,scene_step
	inc (hl)
	ret
; A89Ah. Takes follower_a and Snake off the screen.
natasha_hide:
	xor a
	ld (follower_a+follower.shown),a
; A89Eh. Takes Snake off the screen: op_id 0Dh. scene_op_id keeps the old one.
snake_hide:
	ld hl,op_id
	ld a,(hl)
	ld (scene_op_id),a
	ld (hl),00dh
	ret
; A8A8h. Brings both back.
natasha_show:
	ld a,001h
	ld (follower_a+follower.shown),a
; A8ADh. Brings Snake back.
snake_show:
	ld a,(scene_op_id)
	ld hl,op_id
	ld (hl),a
	ret
; A8B5h. The faces of Snake and Natasha, and bgm_confession.
toilet_scene_faces:
	call face_colors_09
	xor a
	call face_load_09
	ld a,009h
	call face_load_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,009h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	call bgm_confession
	jr toilet_scene_next
; A8D8h. She is an agent of the STB, and gives Dr. Marv's frequency, 140.51.
toilet_scene_face_talk:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+12
	jp scene_talk
; A8E1h. The faces go and the radio rings.
toilet_scene_call:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call text_box_black_09
	call calls_toilet
	ld a,001h
	ld (incoming_call),a
	call radio_open
	ld a,004h
	ld (seq_id),a
	jr toilet_scene_next
; A8FFh. After the call the two are shown again.
toilet_scene_screen:
	call natasha_show
	call text_box_mid_09
	jr toilet_scene_next
; A907h. Marv is held in the prison beyond the crevasse. They will get him first.
toilet_scene_talk_2:
	ld hl,bank_32_33.slots_800c+14
	jp scene_talk
; A90Dh. Natasha walks right.
toilet_scene_right:
	call text_box_restore_09
	ld a,004h
	ld (dir),a
	ld (follower_a+follower.dir),a
	ld a,001h
	ld (step_frame),a
	inc a
	ld (follower_a),a
	jp toilet_scene_next
; A924h. At X ADh she walks up.
toilet_scene_up:
	ld a,(follower_a+follower.pos_x)
	cp 0adh
	ret c
	ld a,001h
	ld (follower_a+follower.dir),a
	jp toilet_scene_next
; A932h. At Y 4Dh she stops.
toilet_scene_stop:
	ld a,(follower_a+follower.pos_y)
	cp 04dh
	ret nc
	ld a,001h
	ld (follower_a),a
	jp toilet_scene_next
; A940h. She turns round.
toilet_scene_turn:
	ld a,002h
	ld (follower_a+follower.dir),a
	jp toilet_scene_next
; A948h. The elevator, and the waterway under it.
toilet_scene_last_talk:
	ld hl,bank_32_33.slots_800c+16
	jp scene_talk
; A94Eh. The song that waits in song_due plays the area's music again.
toilet_scene_end:
	call text_box_restore_09
	xor a
	ld (scene_id),a
	call snd_stop_sfx
	call area_song_start_09
	ld hl,song_wait
	ld (hl),0ffh
	ret
; A961h. Scene 4: at the bridge. Only one can cross at a time. Pettrovich goes first,
; then Natasha.
bridge_scene:
	ld a,(scene_step)
	call dispatch_a
	defw bridge_scene_fade
	defw bridge_scene_music
	defw bridge_scene_talk
	defw bridge_scene_petro
	defw bridge_scene_petro_left
	defw bridge_scene_petro_up
	defw bridge_scene_petro_back
	defw bridge_scene_petro_on
	defw bridge_scene_petro_over
	defw bridge_scene_talk_2
	defw bridge_scene_natasha
	defw bridge_scene_natasha_right
	defw bridge_scene_natasha_up
	defw bridge_scene_natasha_stop
	defw bridge_scene_last_talk
	defw bridge_scene_end
; A987h. The music fades.
bridge_scene_fade:
	call snd_fade_music
	ld hl,scene_wait
	ld (hl),0b4h
	jr bridge_scene_next
; A991h. bgm_outdoors after B4h frames.
bridge_scene_music:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call bgm_outdoors
	jr bridge_scene_next
; A99Bh. Only one can cross at a time. Pettrovich will go first.
bridge_scene_talk:
	ld hl,bank_32_33.slots_800c+22
	jp scene_talk
; A9A1h. Pettrovich sets off.
bridge_scene_petro:
	call text_box_restore_09
	ld a,002h
	ld (follower_b),a
; A9A9h. Increments scene_step.
bridge_scene_next:
	ld hl,scene_step
	inc (hl)
	ret
; A9AEh. At Y A1h he goes left.
bridge_scene_petro_left:
	ld a,(follower_b+follower.pos_y)
	cp 0a1h
	ret nc
	ld a,003h
	ld (follower_b+follower.dir),a
	jr bridge_scene_next
; A9BBh. At X 75h he goes up.
bridge_scene_petro_up:
	ld a,(follower_b+follower.pos_x)
	cp 075h
	ret nc
	ld a,001h
	ld (follower_b+follower.dir),a
	jr bridge_scene_next
; A9C8h. At Y 68h, on the bridge, he looks back for 30h frames.
bridge_scene_petro_back:
	ld a,(follower_b+follower.pos_y)
	cp 068h
	ret nc
	ld a,002h
	ld (follower_b+follower.dir),a
	dec a
	ld (follower_b),a
	ld hl,scene_wait
	ld (hl),030h
	jr bridge_scene_next
; A9DEh. And goes on.
bridge_scene_petro_on:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld a,001h
	ld (follower_b+follower.dir),a
	inc a
	ld (follower_b),a
	jr bridge_scene_next
; A9EEh. At Y 25h he is across and turns round.
bridge_scene_petro_over:
	ld a,(follower_b+follower.pos_y)
	cp 025h
	ret nc
	ld a,002h
	ld (follower_b+follower.dir),a
	dec a
	ld (follower_b),a
	ld (text_box_narrow),a
	call bridge_scene_next
	jp text_box_mid_09
; AA06h. Pettrovich calls that it is safe. Natasha goes next.
bridge_scene_talk_2:
	ld hl,bank_32_33.slots_800c+18
	jp scene_talk
; AA0Ch. Natasha sets off.
bridge_scene_natasha:
	call text_box_restore_09
	ld a,002h
	ld (follower_a),a
	jr bridge_scene_next
; AA16h. At Y A1h she goes right.
bridge_scene_natasha_right:
	ld a,(follower_a+follower.pos_y)
	cp 0a1h
	ret nc
	ld a,004h
	ld (follower_a+follower.dir),a
	jr bridge_scene_next
; AA23h. At X 74h she goes up.
bridge_scene_natasha_up:
	ld a,(follower_a+follower.pos_x)
	cp 074h
	ret c
	ld a,001h
	ld (follower_a+follower.dir),a
	jp bridge_scene_next
; AA31h. At Y 68h, in the middle, she looks back at Snake.
bridge_scene_natasha_stop:
	ld a,(follower_a+follower.pos_y)
	cp 068h
	ret nc
	ld a,002h
	ld (follower_a+follower.dir),a
	dec a
	ld (follower_a),a
	xor a
	ld (follower_b+follower.shown),a
	call bridge_scene_next
	ld a,001h
	ld (text_box_narrow),a
	jp text_box_top_09
; AA4Fh. Natasha tells Snake to hurry across.
bridge_scene_last_talk:
	ld hl,bank_32_33.slots_800c+20
	jp scene_talk
; AA55h. follow_mode 0: nobody follows him any more.
bridge_scene_end:
	call text_box_restore_09
	xor a
	ld (follow_mode),a
	ld (scene_id),a
	ld (text_box_narrow),a
	inc a
	ld (follower_b+follower.shown),a
	jp state_restore
; AA69h. Scene 5: Metal Gear blows up the bridge with Natasha on it. She dies,
; Pettrovich is taken, and Grey Fox talks to Snake from Metal Gear.
blast_scene:
	ld a,(tick)
	and 007h
	jr nz,blast_scene_step
	ld hl,natasha_face_tick
	inc (hl)
blast_scene_step:
	ld a,(scene_step)
	call dispatch_a
	defw blast_scene_shot
	defw blast_scene_shot_falls
	defw blast_scene_burst
	defw blast_scene_thrown
	defw blast_scene_burst_wait
	defw blast_scene_music
	defw blast_scene_snake_calls
	defw blast_scene_box_shut
	defw blast_scene_to_natasha
	defw blast_scene_kneel
	defw blast_scene_faces
	defw blast_scene_natasha_talk
	defw brooch_give
	defw blast_scene_stand
	defw blast_scene_petro_shout
	defw blast_scene_two_come
	defw blast_scene_two_walk
	defw blast_scene_two_turn
	defw blast_scene_petro_taken
	defw blast_scene_dark
	defw blast_scene_metal_gear
	defw blast_scene_metal_gear_wait
	defw blast_scene_fox_calls
	defw blast_scene_clear
	defw blast_scene_fox_faces
	defw blast_scene_fox_talk
	defw blast_scene_screen
	defw blast_scene_fox_leaves
	defw blast_scene_snake_left
	defw blast_scene_snake_up
	defw blast_scene_last_talk
	defw blast_scene_end
; AABAh. Metal Gear fires, out of sight.
blast_scene_shot:
	call scene_shot_sprites_load
	xor a
	ld (scene_shot_y),a
	call sfx_mg_shot
	jr blast_scene_next
; AAC6h. The shot comes down 4 pixels a frame until it is 10h above Natasha.
blast_scene_shot_falls:
	ld hl,scene_shot_y
	inc (hl)
	inc (hl)
	inc (hl)
	inc (hl)
	ld a,(follower_a+follower.pos_y)
	sub 010h
	cp (hl)
	jr c,blast_scene_next
	jp scene_shot_draw
; AAD8h. It goes off. The middle of the bridge is gone and she is thrown up.
blast_scene_burst:
	call natasha_lies_load
	call blast_sprites_load
	ld de,06050h
	call burst_start_09
	call bgm_bridge_blast
	call bridge_draw_broken
	call text_box_mid_09
	ld a,001h
	ld (text_box_narrow),a
	ld (step_frame),a
	ld hl,0fc00h
	ld (thrown_dy),hl
	ld h,001h
	ld (thrown_dx),hl
; AB00h. Increments scene_step.
blast_scene_next:
	ld hl,scene_step
	inc (hl)
	ret
; AB05h. Natasha is thrown by the blast: up 4 pixels a frame at first (thrown_dy, which
; gains 80h a frame), then down, and one to the right each frame (thrown_dx). The border
; flashes meanwhile (register 7). At Y A8h she comes down and lies there as a picture,
; and Snake turns right to her.
blast_scene_thrown:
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
	call natasha_lies_draw
	jr blast_scene_next
; AB4Dh. Until the burst is over.
blast_scene_burst_wait:
	call burst_run_09
	ld a,(burst_on)
	or a
	ret nz
	ld hl,scene_wait
	ld (hl),080h
	jr blast_scene_next
; AB5Ch. bgm_natasha_falls after 80h frames.
blast_scene_music:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call bgm_natasha_falls
	jr blast_scene_next
; AB66h. "Natasha!!"
blast_scene_snake_calls:
	ld hl,bank_32_33.slots_800c+24
	jp scene_talk
; AB6Ch. Closes the text box.
blast_scene_box_shut:
	call text_box_restore_09
	xor a
	ld (text_box_narrow),a
	jr blast_scene_next
; AB75h. Snake walks right to X 88h and kneels beside her for F0h frames.
blast_scene_to_natasha:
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
	call walker_sprites_load
	jp blast_scene_next
; ABA2h. F0h frames beside her. Then the screen is kept for the faces.
blast_scene_kneel:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call screen_to_other_page
	call clear_sprites
	call clear_sat
	jp blast_scene_next
; ABB3h. The faces of Snake and Natasha.
blast_scene_faces:
	call play_area_clear
	call natasha_hide
	xor a
	ld (follower_b+follower.shown),a
	call face_colors_09
	xor a
	call face_load_09
	ld a,009h
	call face_load_09
	xor a
	ld (natasha_face),a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,009h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	jp blast_scene_next
; ABE1h. Her last words. bgm_natasha_dies starts 3Ch frames in. Line 9 fixes her face on
; frame 0, and line 0Ah on frame 1.
blast_scene_natasha_talk:
	ld hl,scene_music_wait
	ld a,(hl)
	or a
	jr z,blast_scene_natasha_line
	dec (hl)
	call z,bgm_natasha_dies
blast_scene_natasha_line:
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
	call text_box_black_09
	call colors_id_09
	call screen_back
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
	jp blast_scene_next
; AC35h. Snake stands up and turns up.
blast_scene_stand:
	ld a,(resume_state)
	ld (player_state),a
	ld (op_id),a
	xor a
	ld (hold),a
	inc a
	ld (follower_b+follower.shown),a
	ld (dir),a
	ld (step_frame),a
	jp blast_scene_next
; AC4Fh. Pettrovich, across the gap, calls Snake.
blast_scene_petro_shout:
	ld hl,bank_32_33.slots_800c+28
	jp scene_talk
; AC55h. Two people come from the top.
blast_scene_two_come:
	call text_box_restore_09
	ld a,010h
	ld (walker_y),a
	xor a
	ld (walker_frame),a
	ld a,002h
	ld (walker_facing),a
	jp blast_scene_next
; AC69h. They walk down until they are beside Pettrovich.
blast_scene_two_walk:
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
	jp blast_scene_next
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
; AC9Ah. After 40h frames they turn round.
blast_scene_two_turn:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld a,001h
	ld (walker_facing),a
	jp blast_scene_next
; ACA7h. They take him away over the top edge.
blast_scene_petro_taken:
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
	call blast_scene_top_copy
	jp blast_scene_next
; ACC8h. The upper 61h lines go black, a line a frame. Then two of Metal Gear's
; footsteps are heard, and it is drawn on the other page.
blast_scene_dark:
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
	call blast_tiles_load
	call blast_dark_draw
	call blast_scene_next
	jp bgm_metal_gear_stomp_2
; ACEEh. Metal Gear comes out of the dark, a line a frame from below.
blast_scene_metal_gear:
	call blast_scene_line
	ld hl,scene_line
	dec (hl)
	ld a,(hl)
	cp 0ffh
	ret nz
	ld (hl),000h
	call bgm_metal_gear
	jp blast_scene_next
; AD01h. Copies line scene_line from the other page.
blast_scene_line:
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
; AD1Ah. Until bgm_metal_gear is over. bgm_boss_talk follows.
blast_scene_metal_gear_wait:
	ld hl,song_a1_over
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	call bgm_boss_talk
	jp blast_scene_next
; AD28h. "Metal... Gear?" It is Grey Fox who answers.
blast_scene_fox_calls:
	ld hl,bank_32_33.slots_800c+30
	jp scene_talk
; AD2Eh. The screen goes black for the faces.
blast_scene_clear:
	call text_box_restore_09
	call play_area_clear
	jp blast_scene_next
; AD37h. The faces of Snake and Grey Fox.
blast_scene_fox_faces:
	call natasha_hide
	call face_colors_09
	xor a
	call face_load_09
	ld a,008h
	call face_load_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,008h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	jp blast_scene_next
; AD5Bh. He won't let Snake cross, and takes Pettrovich with him.
blast_scene_fox_talk:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+32
	jp scene_talk
; AD64h. The faces go. The map, the broken bridge, and Natasha are drawn again, without
; Metal Gear.
blast_scene_screen:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call text_box_black_09
	call colors_id_09
	call draw_map_09
	call bridge_draw_broken_other_09
	call natasha_lies_draw_other
	call screen_back
	jp blast_scene_next
; AD82h. Four of Metal Gear's footsteps are heard as it leaves. It is already off the
; screen. Snake turns left.
blast_scene_fox_leaves:
	call text_box_top_09
	ld a,(scene_op_id)
	ld hl,op_id
	ld (hl),a
	ld a,003h
	ld (dir),a
	call blast_scene_next
	call bgm_metal_gear_stomp_4
	jp radar_sweep_09
; AD9Ah. Snake walks left to X 74h.
blast_scene_snake_left:
	ld a,(tick)
	rra
	ret c
	call commit_step_09
	ld a,(pos_x)
	cp 074h
	ret nc
	ld a,001h
	ld (dir),a
	jp blast_scene_next
; ADB0h. Then up to Y 80h, toward the gap.
blast_scene_snake_up:
	ld a,(tick)
	rra
	ret c
	call commit_step_09
	ld a,(pos_y)
	cp 080h
	ret nc
	jp blast_scene_next
; ADC1h. "Fox! I won't give up!"
blast_scene_last_talk:
	ld hl,bank_32_33.slots_800c+34
	jp scene_talk
; ADC7h. follow_mode 0 and both followers gone. area_music 5 is the music from here.
blast_scene_end:
	call text_box_restore_09
	call zone_tiles_restore_09
	xor a
	ld (scene_id),a
	ld (follow_mode),a
	ld (follower_b),a
	ld (follower_a),a
	ld a,005h
	ld (area_music),a
	ld hl,story_flags+(story_natasha_dead>>3)
	set 7-(story_natasha_dead&7),(hl)
	call state_restore
	jp area_song_start_09
; ADEAh. Copies the upper 62h lines to the other page.
blast_scene_top_copy:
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
	ld de,bank_08.colors_guard_upper_a
	ld hl,sprite_color+0a0h
	call unpack_08_09
	ld de,bank_08.colors_guard_upper_b
	ld hl,sprite_color+0b0h
	call unpack_08_09
	ld de,bank_08.colors_solid_03
	ld hl,sprite_color+0c0h
	call unpack_08_09
	ld de,bank_08.colors_solid_4c
	ld hl,sprite_color+0d0h
	call unpack_08_09
	ld de,bank_08.colors_guard_upper_a
	ld hl,sprite_color+0e0h
	call unpack_08_09
	ld de,bank_08.colors_guard_upper_b
	ld hl,sprite_color+0f0h
	call unpack_08_09
	ld de,bank_08.colors_solid_03
	ld hl,sprite_color+0100h
	call unpack_08_09
	ld de,bank_08.colors_solid_4c
	ld hl,sprite_color+0110h
	call unpack_08_09
	ld de,bank_08.colors_guard_upper_a
	ld hl,sprite_color+0120h
	call unpack_08_09
	ld de,bank_08.colors_guard_upper_b
	ld hl,sprite_color+0130h
	call unpack_08_09
	ld de,bank_08.colors_solid_03
	ld hl,sprite_color+0140h
	call unpack_08_09
	ld de,bank_08.colors_solid_4c
	ld hl,sprite_color+0150h
	jp unpack_08_09
; AE85h. Draws the walker at DC50h and jumps to walker_colors.
walker_draw_one:
	ld hl,sprite_attr+050h
	call walker_draw
	jp walker_colors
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
	jr walker_colors_two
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
	jr z,walker_draw_at
	dec a
	ld c,058h
	jr z,walker_draw_at
	dec a
	ld c,070h
	jr z,walker_draw_at
	dec a
	ld c,088h
	jr z,walker_draw_at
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
	jr z,walker_draw_at
	ld c,098h
walker_draw_at:
	call put_sprite
	call put_sprite_next
	ld a,e
	add a,010h
	ld e,a
	ld a,(walker_frame)
	or a
	jr z,walker_draw_legs
	ld a,008h
walker_draw_legs:
	add a,c
	ld c,a
	call put_sprite_next
	jp put_sprite_next
; The colors of both people's sprites.
walker_colors_two:
	ld de,bank_08.colors_guard_upper_a
	ld hl,sprite_color+0100h
	call unpack_08_09
	ld de,bank_08.colors_guard_upper_b
	ld hl,sprite_color+0110h
	call unpack_08_09
	ld de,bank_08.colors_solid_03
	ld hl,sprite_color+0120h
	call unpack_08_09
	ld de,bank_08.colors_solid_4c
	ld hl,sprite_color+0130h
	call unpack_08_09
; AF28h. The colors of the second person's four sprites.
walker_colors:
	ld de,bank_08.colors_guard_upper_a
	ld hl,sprite_color+0140h
	call unpack_08_09
	ld de,bank_08.colors_guard_upper_b
	ld hl,sprite_color+0150h
	call unpack_08_09
	ld de,bank_08.colors_solid_03
	ld hl,sprite_color+0160h
	call unpack_08_09
	ld de,bank_08.colors_solid_4c
	ld hl,sprite_color+0170h
	jp unpack_08_09
; AF4Ch. Draws the scene_shot_y sprite and fills the pattern at DAA0h.
scene_shot_draw:
	call scene_shot_put
	jr scene_shot_colors
; AF51h. Draws one sprite at DC28h from scene_shot_y, pattern E0h.
scene_shot_put:
	ld hl,sprite_attr+028h
	ld a,(scene_shot_y)
	ld e,a
	ld d,06ch
	ld c,0e0h
	call put_sprite
	jp put_sprite_next
scene_shot_colors:
	ld hl,sprite_color+0a0h
	ld a,008h
	ld bc,0000fh
	call fill_with
	inc hl
	ld a,04ah
	ld bc,0000fh
	jp fill_with
; AF76h. Scene 6: Holly in her cell. She gives card 4 and leaves.
holly_scene:
	ld a,(scene_step)
	call dispatch_a
	defw holly_scene_fade
	defw holly_scene_clear
	defw holly_scene_faces
	defw holly_scene_face_talk
	defw holly_scene_screen
	defw holly_scene_places
	defw holly_scene_talk
	defw card4_give
	defw holly_scene_left
	defw holly_scene_watch
	defw holly_scene_goodbye
	defw holly_scene_leaves
	defw holly_scene_gone
	defw holly_scene_end
; AF98h. The music fades, for 80h frames.
holly_scene_fade:
	ld a,001h
	ld (step_frame),a
	ld hl,scene_wait
	ld (hl),080h
	call holly_scene_next
	jp snd_fade_music
; AFA8h. After 80h frames the screen is kept and goes black for the faces.
holly_scene_clear:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call screen_to_other_page
	call play_area_clear
	xor a
	ld (follower_c+follower.shown),a
	call snake_hide
; AFBAh. Increments scene_step.
holly_scene_next:
	ld hl,scene_step
	inc (hl)
	ret
; AFBFh. The faces of Snake and Holly, and bgm_reunion.
holly_scene_faces:
	call face_colors_09
	xor a
	call face_load_09
	ld a,004h
	call face_load_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,004h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	call bgm_reunion
	jr holly_scene_next
; AFE2h. The pigeon, and her new frequency, 140.76.
holly_scene_face_talk:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+40
	jp scene_talk
; AFEBh. The faces go and the screen comes back.
holly_scene_screen:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call text_box_black_09
	call colors_id_09
	call screen_back
	jr holly_scene_next
; AFFFh. Snake is put at Y 70h, X 50h, and the two face each other.
holly_scene_places:
	call radar_sweep_09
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
	call text_box_top_09
	jr holly_scene_next
; B023h. She gives him card 4.
holly_scene_talk:
	ld hl,bank_32_33.slots_800c+36
	jp scene_talk
; B029h. Card 4. Then Holly turns down and leaves.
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
	jp holly_scene_next
; B03Fh. At Y 98h she goes left.
holly_scene_left:
	ld a,(follower_c+follower.pos_y)
	cp 098h
	ret c
	ld a,003h
	ld (follower_c+follower.dir),a
	jp holly_scene_next
; B04Dh. Snake turns after her: down once she is left of X 50h, and left once she is
; left of X 20h. She stops at X 18h.
holly_scene_watch:
	ld a,(follower_c+follower.pos_x)
	cp 019h
	jr c,holly_scene_stop
	cp 050h
	ret nc
	ld b,002h
	cp 020h
	jr nc,holly_scene_watch_dir
	ld b,003h
holly_scene_watch_dir:
	ld a,b
	ld (dir),a
	ret
holly_scene_stop:
	ld a,001h
	ld (follower_c),a
	jp holly_scene_next
; B06Ch. He calls her, and she turns round.
holly_scene_goodbye:
	ld hl,bank_32_33.slots_800c+38
	call scene_talk
	ld a,004h
	ld (follower_c+follower.dir),a
	ret
; B078h. She goes on to the left.
holly_scene_leaves:
	call text_box_restore_09
	ld a,003h
	ld (follower_c+follower.dir),a
	ld a,002h
	ld (follower_c),a
	jp holly_scene_next
; B088h. Off the screen at X 9.
holly_scene_gone:
	ld a,(follower_c+follower.pos_x)
	cp 00ah
	ret nc
	xor a
	ld (follower_c+follower.shown),a
	jp holly_scene_next
; B095h. From here she answers on 140.76.
holly_scene_end:
	xor a
	ld (follower_c),a
	ld (scene_id),a
	call screen_sprites_load
	ld hl,story_flags+(story_freq_holly_76>>3)
	set 7-(story_freq_holly_76&7),(hl)
	ld hl,codec_slots+3
	ld (hl),076h
	call area_song_start_09
	ld hl,song_wait
	ld (hl),0ffh
	jp snd_fade_all
; B0B4h. Scene 7: after Big Boss. Someone comes in behind Snake, with bgm_spotted and
; "Freeze!". It is Holly, joking. She gives him a handgun.
back_scene:
	call doors_scan_active_09
	ld a,(scene_step)
	call dispatch_a
	defw back_scene_door
	defw back_scene_walks_in
	defw back_scene_freeze
	defw back_scene_talk
	defw back_scene_turn
	defw back_scene_holly
	defw back_scene_clear
	defw back_scene_faces
	defw back_scene_face_talk
	defw back_scene_call
	defw back_scene_screen
	defw back_scene_talk_2
	defw back_scene_follow
	defw holly_handgun_give
; B0D9h. Opens the door for her.
back_scene_door:
	ld a,001h
	ld (doors+door.open_now),a
	jr back_scene_next
; B0E0h. Once it is open she walks up to Y B0h. Then bgm_spotted and the box.
back_scene_walks_in:
	ld a,(doors+door.state)
	cp 002h
	ret nz
	ld a,(tick)
	and 007h
	jr nz,back_scene_walk
	ld a,(walker_frame)
	xor 001h
	ld (walker_frame),a
back_scene_walk:
	ld hl,walker_y
	dec (hl)
	ld a,(hl)
	cp 0b0h
	jp nc,walker_draw_one
	call bgm_spotted
	call freeze_box_open
	ld hl,scene_wait
	ld (hl),080h
; B10Ah. Increments scene_step.
back_scene_next:
	ld hl,scene_step
	inc (hl)
	ret
; B10Fh. A box at X 44h, Y 48h, 38h wide and 10h high. The other page keeps the ground
; under it.
freeze_box_open:
	ld hl,04448h
	ld bc,03810h
	push hl
	push bc
	call box_keep
	pop bc
	pop hl
	call box_paint
	ld hl,text_freeze
	ld de,0484ch
	jp list_blit
; B128h. Copies HL, size BC, onto the other page.
box_keep:
	ld d,h
	ld e,l
	jp hmmm_to_other
; B12Dh. Copies that 38h by 10h block back from the other page.
freeze_box_shut:
	ld hl,04448h
	ld d,h
	ld e,l
	ld bc,03810h
	jp hmmm_from_other
; B138h. Fills HL, size BC, with 99h on vram_page, then draws it in color 7.
box_paint:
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
; "Freeze!"
text_freeze:
	text "うごくな！" ; Freeze!
	defb 0ffh
; B153h. After 80h frames the box goes, and pos_log is filled for her to follow.
back_scene_freeze:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call pos_log_line
	call freeze_box_shut
	call text_box_top_09
	jr back_scene_next
; B163h. Snake's answer, his back still turned.
back_scene_talk:
	ld hl,bank_32_33.slots_800c+42
	jp scene_talk
; B169h. Snake turns round.
back_scene_turn:
	call text_box_restore_09
	call text_box_mid_09
	ld a,002h
	ld (dir),a
	ld hl,scene_wait
	ld (hl),008h
	jr back_scene_next
; B17Bh. The walker becomes follower_c, Holly.
back_scene_holly:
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
	call follower_set
	call holly_sprites_load
	jp back_scene_next
; B1A2h. After 30h frames the screen is kept and goes black for the faces.
back_scene_clear:
	ld hl,scene_wait
	dec (hl)
	ret nz
	call screen_to_other_page
	call play_area_clear
	xor a
	ld (follower_c+follower.shown),a
	call snake_hide
	jp back_scene_next
; B1B7h. The faces of Snake and Holly, and bgm_reunion.
back_scene_faces:
	call face_colors_09
	xor a
	call face_load_09
	ld a,004h
	call face_load_09
	xor a
	ld b,a
	ld de,01018h
	call portrait_arm_09
	ld a,004h
	ld b,001h
	ld de,09018h
	call portrait_arm_09
	call bgm_reunion
	jp back_scene_next
; B1DBh. "Surprised?"
back_scene_face_talk:
	call portraits_tick_09
	ld hl,bank_32_33.slots_800c+44
	jp scene_talk
; B1E4h. The faces go, the door is shut again (its flag is 15h), and the radio rings.
back_scene_call:
	xor a
	call portrait_clear_09
	ld a,001h
	call portrait_clear_09
	call text_box_black_09
	call calls_holly_back
	ld a,001h
	ld (incoming_call),a
	call radio_open
	xor a
	ld (alert_sting_over),a
	ld (doors+door.state),a
	ld (door_flags+015h),a
	ld a,004h
	ld (seq_id),a
	jp back_scene_next
; B20Dh. After the call the two are shown again. The music comes back in 96h frames.
back_scene_screen:
	call snd_fade_all
	ld hl,scene_music_wait
	ld (hl),096h
	ld a,001h
	ld (follower_c+follower.shown),a
	call snake_show
	call text_box_top_09
	jp back_scene_next
; B223h. They will run straight to the rescue point.
back_scene_talk_2:
	call back_scene_music
	ld hl,bank_32_33.slots_800c+46
	jp scene_talk
; B22Ch. Snake turns up and Holly follows him.
back_scene_follow:
	call back_scene_music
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
	jp back_scene_next
; B256h. After Big Boss. The handgun with ammo_endless set, already in his hand. The
; lighter and the spray are taken away.
holly_handgun_give:
	call back_scene_music
	ld a,(scene_music_wait)
	or a
	ret nz
	ld a,001h
	ld (equipped_weapon),a
	ld hl,0d874h
	call slot_blank
	ld hl,0d8a4h
	ld a,(equipped_item)
	cp equip_spray
	call z,slot_blank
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
; B2BAh. Paints a 10h square of the panel at HL, 99h.
slot_blank:
	ld bc,01010h
	ld a,(vram_page)
	ld d,a
	ld a,099h
	jp hmmv
; B2C6h. Counts scene_music_wait down. At 0 the area theme of the building starts.
back_scene_music:
	ld hl,scene_music_wait
	ld a,(hl)
	or a
	ret z
	dec (hl)
	ret nz
	call snd_stop_sfx
	jp bgm_facility
; B2D4h. Fills pos_log with a straight way up to the door, 2 pixels a step from Y 8Fh at
; X 50h, so that Holly comes in along it.
pos_log_line:
	ld hl,pos_log
	ld b,010h
	ld a,08fh
pos_log_line_loop:
	ld (hl),a
	inc a
	inc a
	inc hl
	ld (hl),050h
	inc hl
	ld (hl),001h
	inc hl
	djnz pos_log_line_loop
	ret
; B2E8h. Scene 8: the last stand. A call, and 384h frames until the helicopter.
stand_scene:
	ld a,(scene_step)
	call dispatch_a
	defw stand_scene_call
	defw stand_scene_end
; B2F2h. The radio rings.
stand_scene_call:
	call calls_last_stand
	ld a,001h
	ld (incoming_call),a
	call radio_open
	ld a,004h
	ld (seq_id),a
	ld hl,scene_step
	inc (hl)
	ret
; B307h. The game goes on, and helicopter_wait counts from 384h.
stand_scene_end:
	ld hl,00384h
	ld (helicopter_wait),hl
	xor a
	ld (scene_id),a
	ld (helicopter_due),a
	ret
; B315h. Scene 9: out of ammunition, with three guards coming in. The helicopter shoots
; them, and the ending starts.
rescue_scene:
	ld a,(scene_step)
	call dispatch_a
	defw rescue_scene_empty
	defw rescue_scene_talk
	defw rescue_scene_box_shut
	defw rescue_scene_guards
	defw rescue_scene_places
	defw rescue_scene_hold
	defw rescue_scene_burst
	defw rescue_scene_wait
	defw rescue_scene_talk_2
	defw rescue_scene_turn
	defw rescue_scene_call
	defw rescue_scene_call_over
	defw rescue_scene_last_talk
	defw rescue_scene_end
; B337h. The gun clicks every 8 frames, for 20h.
rescue_scene_empty:
	ld hl,scene_wait
	dec (hl)
	jr z,rescue_scene_next
	ld a,(hl)
	and 007h
	jp z,sfx_click
	ret
; B344h. "I'm out of ammo!"
rescue_scene_talk:
	ld hl,bank_32_33.slots_800c+48
	jp scene_talk
; B34Ah. Closes the text box.
rescue_scene_box_shut:
	call text_box_restore_09
	ld hl,scene_wait
	ld (hl),010h
; B352h. Increments scene_step.
rescue_scene_next:
	ld hl,scene_step
	inc (hl)
	ret
; B357h. Holly sets off, and the first guard comes in.
rescue_scene_guards:
	xor a
	ld (heli_scene_ready),a
	inc a
	inc a
	ld (follower_c),a
	call scene_guards_load
	call holly_aim
	jr rescue_scene_next
; B368h. Turns Holly toward (58h, 60h), first by Y, then by X.
holly_aim:
	ld a,(follower_c+follower.pos_y)
	cp 058h
	jr z,holly_aim_x
	ld a,001h
	jr nc,holly_aim_y
	inc a
holly_aim_y:
	ld (follower_c+follower.dir),a
	ret
holly_aim_x:
	ld a,(follower_c+follower.pos_x)
	cp 060h
	jp z,scene_holly_placed
	ld a,003h
	jr nc,holly_aim_x_put
	inc a
holly_aim_x_put:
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
; B3A3h. Until Snake, Holly, and the three guards are all in place.
rescue_scene_places:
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
	jr rescue_scene_next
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
	jr z,scene_snake_x
	ld a,001h
	jr nc,scene_snake_up
	inc a
	ld (dir),a
	call commit_step_09
	ld a,(pos_y)
	cp 058h
	ret c
	jr scene_snake_y_put
scene_snake_up:
	ld (dir),a
	call commit_step_09
	ld a,(pos_y)
	cp 059h
	ret nc
scene_snake_y_put:
	ld a,058h
	ld (pos_y),a
	ret
scene_snake_x:
	ld a,(pos_x)
	cp 050h
	jr z,scene_snake_placed
	ld a,003h
	jr nc,scene_snake_left
	inc a
	ld (dir),a
	call commit_step_09
	ld a,(pos_x)
	cp 050h
	ret c
	jr scene_snake_x_put
scene_snake_left:
	ld (dir),a
	call commit_step_09
	ld a,(pos_x)
	cp 051h
	ret nc
scene_snake_x_put:
	ld a,050h
	ld (pos_x),a
scene_snake_placed:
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
	jr nz,scene_holly_y
	ld a,(follower_c+follower.pos_x)
	cp 060h
	jr nz,scene_holly_x
scene_holly_placed:
	ld hl,heli_scene_ready
	set 1,(hl)
	ld a,001h
	ld (follower_c),a
	inc a
	ld (follower_c+follower.dir),a
	ret
scene_holly_y:
	ld a,(follower_c+follower.dir)
	dec a
	ld a,(follower_c+follower.pos_y)
	jr z,scene_holly_up
	cp 058h
	ret c
scene_holly_y_put:
	ld a,058h
	ld (follower_c+follower.pos_y),a
	jp holly_aim_x
scene_holly_up:
	cp 059h
	ret nc
	jr scene_holly_y_put
scene_holly_x:
	ld a,(follower_c+follower.dir)
	cp 003h
	ld a,(follower_c+follower.pos_x)
	jr z,scene_holly_left
	cp 060h
	ret c
scene_holly_x_put:
	ld a,060h
	ld (follower_c+follower.pos_x),a
	ld a,001h
	ld (follower_c),a
	ret
scene_holly_left:
	cp 061h
	ret nc
	jr scene_holly_x_put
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
	jr z,scene_guard_1_turn
	jr c,scene_guard_1_turn
	ret
scene_guard_1_turn:
	ld a,(scene_guard_1+walker.pos_x)
	cp 050h
	jr nz,scene_guard_1_x
	ld a,080h
	ld (scene_guard_1),a
	ld a,003h
	ld (scene_guard_1+walker.facing),a
	ld a,0bfh
	ld (scene_guard_2),a
scene_guard_1_x:
	ld a,(scene_guard_1+walker.pos_x)
	cp 034h
	jr z,scene_guard_1_up
	jr c,scene_guard_1_up
	ret
scene_guard_1_up:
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
	jr z,scene_guard_2_turn
	jr c,scene_guard_2_turn
	ret
scene_guard_2_turn:
	ld a,(scene_guard_2+walker.pos_x)
	cp 050h
	jr nz,scene_guard_2_x
	ld a,070h
	ld (scene_guard_2),a
	ld a,004h
	ld (scene_guard_2+walker.facing),a
	ld a,0bfh
	ld (scene_guard_3),a
scene_guard_2_x:
	ld a,(scene_guard_2+walker.pos_x)
	cp 088h
	jr nc,scene_guard_2_up
	ret
scene_guard_2_up:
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
; B56Ch. 20h frames with everyone in place.
rescue_scene_hold:
	call scene_guards_draw
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld hl,heli_shot_step
	ld (hl),000h
	inc hl
	ld (hl),001h
	jp rescue_scene_next
; B57Fh. The helicopter's fire, until the burst is over. Then bgm_helicopter.
rescue_scene_burst:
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
	call rescue_scene_next
	jp bgm_helicopter
; B5A5h. The helicopter's fire reaches guard 1 at step 4, guard 3 at 0Ah, and guard 2 at
; 11h. He is gone, with sfx_knockout.
heli_shot_kills:
	ld a,(heli_shot_step)
	ld hl,scene_guard_1
	cp 004h
	jr z,heli_shot_kill
	ld hl,scene_guard_3
	cp 00ah
	jr z,heli_shot_kill
	ld hl,scene_guard_2
	cp 011h
	ret nz
heli_shot_kill:
	ld (hl),000h
	jp sfx_knockout
; B5C1h. 100h frames. Then Holly turns left and the sound fades.
rescue_scene_wait:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld a,003h
	ld (follower_c+follower.dir),a
	call rescue_scene_next
	ld a,001h
	ld (text_box_narrow),a
	jp snd_fade_all
; B5D6h. "A helicopter... we're saved!"
rescue_scene_talk_2:
	ld hl,bank_32_33.slots_800c+50
	jp scene_talk
; B5DCh. Snake turns right to Holly, and bgm_rescue.
rescue_scene_turn:
	call text_box_restore_09
	ld a,004h
	ld (dir),a
	call rescue_scene_next
	jp bgm_rescue
; B5EAh. The radio rings.
rescue_scene_call:
	call calls_rescue
	ld a,001h
	ld (incoming_call),a
	call radio_open
	ld a,004h
	ld (seq_id),a
	ld hl,scene_wait
	ld (hl),0b4h
	jp rescue_scene_next
; B602h. B4h frames after the call the box opens again.
rescue_scene_call_over:
	ld hl,scene_wait
	dec (hl)
	ret nz
	ld a,001h
	ld (text_box_narrow),a
	call text_box_top_09
	jp rescue_scene_next
; B612h. Dinner, and Christmas.
rescue_scene_last_talk:
	ld hl,bank_32_33.slots_800c+52
	jp scene_talk
; B618h. ending_on starts the ending.
rescue_scene_end:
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
	call nz,codec_slot_change
	bit 6,a
	jr z,codec_slots_init_2
	ld hl,codec_slots
	ld b,024h
	call codec_slot_change
codec_slots_init_2:
	ld hl,codec_slots+1
	ld b,098h		; Carrie says 99, and mark_carrie stores 99h
	bit 5,a
	call nz,codec_slot_change
	ld hl,codec_slots+3
	ld b,076h
	bit 4,a
	ret z
; B67Ch. A contact has a new frequency.
codec_slot_change:
	ld (hl),b
	ret
; The contacts: Campbell 140.85, Miller .38, Norden .40, Holly .15, Kessler .93, Petro
; .82, Marv .51, Grey Fox .27. codec_answers has a list for each of these eight, and Grey
; Fox's is empty. Transmitting on slot 9 (140.07, the music) reads past the lists.
; A0h, A1h and A2h are not BCD, so the dial never reaches slots 8, 10 and 11. Slot 12
; (00h) never hits, because codec_slot_found skips 0.
codec_slots_start:
	defb 085h,038h,040h,015h,093h,082h,051h,027h,0a0h,007h,0a1h,0a2h,000h,0ffh,0ffh,0ffh
; B68Eh. F4 or an incoming call: the picture of the radio, the portrait on the left, the
; frequency, and everything of the last call cleared. In the tail of the game (scene 9)
; the call ends by itself.
radio_open:
	call radio_tiles_load
	call radio_face_load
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
	ld (codec_answered),a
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
	jr nz,radio_open_end_kind
	ld a,0c0h
	ld (call_end_wait),a
	ld b,001h
radio_open_end_kind:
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
	call play_area_clear_a
	ld hl,000d8h
	ld bc,0c028h
	xor a
	ld d,a
	call hmmv
	ld a,(vram_page)
	xor 001h
	call portrait_place_clear
	ld a,(vram_page)
	call portrait_place_clear
	call radio_picture_draw
	call freq_draw_all
	call radio_sprites_off
	call face_colors_09
	call face_frames_draw
	call radio_face_open
	call portraits_tick_09
	ld a,(opening_on)
	or a
	ret z
	jp snd_silence
; B74Ah. opening_on clear turns sprites off. Otherwise it clears the sprite tables.
radio_sprites_off:
	ld a,(opening_on)
	or a
	jp z,sprites_off
	jp clear_sprites
; B754h. Page A is in D. Clears a 20h by 30h block at (90h, 18h).
portrait_place_clear:
	ld d,a
	ld hl,09018h
	ld bc,02030h
	xor a
	jp hmmv
; B75Fh. The face on the left: Snake, or in scene 3 Natasha.
radio_face_load:
	ld a,(scene_id)
	cp 003h
	ld a,00bh
	jp z,face_load_09
	xor a
	jp face_load_09
; B76Dh. One frame of the radio. In the opening the radar pointer is drawn with it.
radio_frame:
	ld a,(opening_on)
	or a
	jr z,radio_frame_go
	call flip_sat_09
	call clear_sprites
	call radio_frame_go
	call radar_pointer_draw_09
	jp upload_sat_09
; B782h. Runs the codec step and the checks that follow it. Once the call
; is idle, a func edge stores 1 at codec_leave. Holly's F4 did, and
; opening_on clear skipped bgm_zanzibar. seq_id then returned to 0.
radio_frame_go:
	call codec_run
	call music_radio
	call freq_tap_code_check
	call freq_draw
	call meter_draw
	call freq_sound_check
	ld a,(freq_idx)
	cp 009h
	jr c,radio_frame_faces
	ld a,(portrait_wipe)
	or a
	jr nz,radio_frame_faces
	call portrait_scan_off
	call portrait_scan_step
radio_frame_faces:
	call portraits_tick_09
	call codec_speaker_mark
	ld a,(freq_idx)
	cp 009h
	jr c,radio_frame_end
	ld a,(portrait_wipe)
	or a
	jr nz,radio_frame_end
	call portrait_scan_on
radio_frame_end:
	call radio_radar_tick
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
	call zone_tiles_restore_09
	call redraw_09
	call duct_radio_closed
	ld hl,area_music
	ld a,(area_music_kept)
	cp (hl)
	jp nz,radio_song_end
	ld hl,radio_on
	ld a,(hl)
	or a
	ld (hl),000h
	jp nz,radio_song_end
	ld hl,opening_on
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	call radar_pointer_clear_09
	call shot_sprites_load_09
	call snd_stop_sfx
	jp bgm_zanzibar
; B843h. in_duct set jumps to sfx_duct_beat.
duct_radio_closed:
	ld a,(in_duct)
	or a
	ret z
	jp sfx_duct_beat
; B84Bh. The radar goes on turning, but not in the opening call.
radio_radar_tick:
	ld a,(opening_call_over)
	or a
	ret nz
	ld a,(frame_done)
	or a
	ret nz
	ld hl,0cab4h
	ld (hl),001h
	jp radar_tick_09
; B85Dh. Once a frame. When someone else starts to speak, codec_sending follows: 1 for
; Snake (76h or 7Ch), with his sending marks drawn, else 0.
codec_speaker_mark:
	ld hl,speaker_shown
	ld a,(freq_idx)
	cp 009h
	ld a,(speaker_id)
	jr c,codec_speaker_changed
	cp (hl)
	ret z
codec_speaker_changed:
	ld (hl),a
	ld hl,codec_sending
	cp 076h
	jr z,codec_speaker_sends
	cp 07ch
	jr z,codec_speaker_sends
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	jp codec_send_mark_off
; B880h. Snake speaks: the middle of the set shows his sending marks.
codec_speaker_sends:
	ld a,(hl)
	dec a
	ret z
	ld (hl),001h
	jp codec_send_mark_on
; B888h. One frame of the codec. Reads the number keys and runs the step in codec_step.
; The normal ways through are 0, 5, 6, 7, 8, 9, 0Bh, 4 for a call Snake makes (0, 5, 6,
; 7, 4 with no answer) and 0, 2, 0Ch, 2, 9, 0Bh, 4 for one that comes in.
codec_run:
	call number_keys_read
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
	jr z,codec_dial_idle
	call codec_box_start
	ld hl,codec_step
	ld (hl),005h
	ret
codec_dial_idle:
	ld a,(freq_idx)
	cp 009h
	ret c
	ld a,(radio_on)
	or a
	ret nz
	ld a,(input)
	and 00ch
	ret nz
	jr codec_dial_open
codec_dial_call:
	ld hl,codec_wait
	dec (hl)
	ret nz
	ld (hl),003h
	ld a,(opening_on)
	or a
	call nz,bgm_call
codec_dial_open:
	call codec_box_start
	ld hl,codec_step
	ld (hl),002h
	ret
; B8F6h. Keeps the picture under the box at (0, D8h) and sets the box to a short line.
codec_box_start:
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
	call number_key_pick
	ld a,0a0h
	or b
	ld (freq_frac),a
	ld hl,freq_idx
	xor a
	ld (hl),a
	inc hl
	ld (hl),a
	call meter_draw_a
	xor a
	ld (dial_idle),a
	ld hl,codec_step
	inc (hl)
	ret
; B931h. B is the lowest number key pressed, 0 to 9. Plays its tone.
number_key_pick:
	ld b,000h
	ld a,(digits_new)
	or a
	jr nz,number_key_pick_loop
	ld b,008h
	ld a,(digits_new+1)
number_key_pick_loop:
	rra
	jr c,number_key_picked
	inc b
	jr number_key_pick_loop
number_key_picked:
	push bc
	call number_key_tone
	pop bc
	ret
; B94Ah. The tone of number key B, one of three.
number_key_tone:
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
	call number_key_pick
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
	jp codec_script_start
; B99Ah. Once per call, before the other side speaks: keeps codec_step and goes to step
; 0Ch for the meter to climb. Not when Snake is the first to speak, nor when speaker 7Ch
; is in scene 3. codec_meter_done is 1 once it is done.
codec_meter_due:
	ld hl,codec_meter_done
	ld a,(hl)
	or a
	ret nz
	ld hl,(codec_script)
	call script_speaker_hl
	ld b,a
	cp 076h
	ret z
	ld a,(scene_id)
	cp 003h
	jr nz,codec_meter_due_go
	ld a,b
	cp 07ch
	ret z
codec_meter_due_go:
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
; BA1Eh. The frames around the two portraits.
face_frames_draw:
	ld hl,00e16h
	ld de,02434h
	call face_frame_draw
	ld hl,08e16h
	ld de,02434h
; BA2Dh. Draws a color-0Dh rectangle at HL, size DE, on vram_page.
face_frame_draw:
	ld a,(vram_page)
	ld c,00dh
	jp rect
; BA35h. Snake's portrait at (10h, 18h), Natasha's in scene 3.
radio_face_open:
	ld a,(scene_id)
	cp 003h
	ld a,00bh
	jr z,radio_face_open_go
	xor a
radio_face_open_go:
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
	call face_load_09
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
	jr z,codec_read_key
	ld a,(text_open)
	or a
	ret nz
codec_read_key:
	call text_key_take
	ld a,(text_key)
	cp 003h
	jr nc,codec_read_done
	ld a,(input_edge)
	and 030h
	jr nz,codec_step_next
	ld a,007h
	call SNSMAT
	rla
	ret c
codec_read_done:
	call text_key_clear
; BA96h. Goes to the next step.
codec_step_next:
	ld hl,codec_step
	inc (hl)
	ret
; BA9Bh. The button is taken. Without one the text is over.
text_key_take:
	ld a,(text_key)
	cp 002h
	jr nz,text_key_clear
	ld a,003h
text_key_put:
	ld (text_key),a
	ret
; BAA8h. Clears text_key and text_open.
text_key_clear:
	xor a
	ld (text_key),a
	ld (text_open),a
	ret
; BAB0h. Step 4, hanging up. Closes the box and wipes the portrait out, then goes back
; to step 0 with dial_idle set, so the meter falls. A call that had its own song brings
; the area's back.
codec_hang_up:
	xor a
	ld (codec_answered),a
	ld a,(freq_tap_code_on)
	or a
	jr z,codec_hang_up_go
	xor a
	ld (freq_tap_code_on),a
	call snd_stop_sfx
codec_hang_up_go:
	call codec_box_close_step
	ld a,(codec_box_x)
	cp 05ch
	ret nz
	call portrait_contact_wipe
	call codec_box_line_back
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
	jr z,codec_song_back_late
	cp 082h
	jr z,codec_song_back_late
; BAF4h. The song of the place, or of the alert.
codec_song_back:
	ld a,(phase)
	or a
	jp nz,alert_song_09
	jp area_song_start_09
; After a call on 140.51 or 140.82 the song of the place takes its time to come back.
codec_song_back_late:
	call snd_stop_sfx
	call codec_song_back
	call helicopter_song_due
	ld a,(phase)
	or a
	ret nz
	ld hl,song_wait
	ld (hl),0ffh
	ret
; BB12h. If the helicopter is there, its fight song comes back instead.
helicopter_song_due:
	ld a,(bosses)
	cp 001h
	ret nz
	ld a,(cell0)
	sub 007h
	cp 002h
	ret nc
	ld hl,bgm_boss_fight_2
	ld (song_due),hl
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
	call codec_box_line_back
	call codec_box_rect
	ld b,d
	ld c,007h
	jp line_x
; BB5Bh. Puts back the picture where the line of the box was.
codec_box_line_back:
	xor a
	ld c,002h
	jr codec_box_rows_copy
codec_box_rows_back:
	ld a,(codec_box_height)
	cp 016h
	ret nc
	inc a
	ld c,004h
codec_box_rows_copy:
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
	jp codec_box_rows_back
; BB95h. portrait_slots+8 set stores 2 at portrait_wipe and portrait_slots+8+1.
portrait_contact_wipe:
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
	call campbell_24_found
	jp @snake_call_box_09
; BBB6h. Snake calls 140.24. Once he has heard the tap code on 140.66 (freq_66_heard),
; that is where Campbell is from now on.
campbell_24_found:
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
	call codec_find_answer
	ld a,(codec_hit)
	or a
	jr z,codec_send_no_answer
	call codec_text_clear
	ld hl,codec_wait
	ld (hl),003h
	jp codec_step_next
codec_send_no_answer:
	ld hl,codec_step
	ld (hl),004h
	ret
; BC00h. Sets codec_hit if the frequency is a contact who has something to say now.
codec_find_answer:
	xor a
	ld (codec_hit),a
	call codec_slot_find
	ret nc
	jp codec_slot_answer
; BC0Bh. Carry when freq_frac is one of codec_slots, and codec_slot is then its index.
; Scenes 8 and 9 never find one.
codec_slot_find:
	ld a,(scene_id)
	cp 008h
	jr z,codec_slot_find_no
	ld a,(scene_id)
	cp 009h
	jr z,codec_slot_find_no
	ld a,(freq_frac)
	ld c,a
	ld b,010h
	ld hl,codec_slots
codec_slot_find_loop:
	ld a,(hl)
	cp c
	jr z,codec_slot_found
	inc hl
	djnz codec_slot_find_loop
codec_slot_find_no:
	or a
	ret
codec_slot_found:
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
	ld (codec_answered),a
	ld hl,(codec_script)
	call codec_script_start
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
	jr z,codec_talk_go
	ld a,(text_open)
	or a
	ret nz
codec_talk_go:
	call text_key_take
	jp codec_list_resume
; BC7Eh. Step 0Ah, a pause between two texts. Then the next script starts and step 9
; goes on.
codec_talk_pause:
	ld hl,codec_wait
	dec (hl)
	ret nz
	call codec_text_clear
	ld hl,(codec_script)
	call codec_script_start
	ld hl,codec_step
	ld (hl),009h
	ret
; BC92h. Step 0Bh, the last text is read. A key hangs up, or call_end_wait in a call
; that ends itself. In the opening the song fades out first.
codec_talk_end:
	ld a,(text_key)
	cp 003h
	jr z,codec_talk_over
	ld a,(call_ends_itself)
	or a
	jr z,codec_talk_end_key
	ld hl,call_end_wait
	dec (hl)
	jr z,codec_talk_over
	ret
codec_talk_end_key:
	ld a,(input_edge)
	and 030h
	jr nz,codec_talk_over
	ld a,007h
	call SNSMAT
	rla
	ret c
codec_talk_over:
	call text_key_clear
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
	jr z,codec_meter_climb_start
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
codec_meter_climb_start:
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
	jr nz,dial_up
	sub 001h
dial_put:
	daa
	ld (hl),a
	ret
dial_up:
	add a,001h
	jr dial_put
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
codec_slot_test_loop:
	ld a,(hl)
	cp c
	jr z,codec_slot_test_bit
	inc hl
	djnz codec_slot_test_loop
	or a
	ret
codec_slot_test_bit:
	ld a,010h
	sub b
	inc a
	cp 009h
	ld hl,codec_slot_on
	jr c,codec_slot_test_byte
	sub 008h
	inc hl
codec_slot_test_byte:
	ld b,a
	ld a,(hl)
codec_slot_test_shift:
	rra
	rr c
	djnz codec_slot_test_shift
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
	jr nz,meter_climb_cap
	ld hl,freq_idx
	ld a,(hl)
	inc a
meter_climb_cap:
	cp 009h
	jr c,meter_climb_put
	ld a,009h
meter_climb_put:
	ld (hl),a
	ld hl,freq_sounded
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_freq
; BD89h. The two digits after the point, at (70h, 48h). The others never change.
freq_draw:
	ld hl,freq_frac
	ld de,07048h
	jr freq_byte_draw
; BD91h. The whole frequency, from the right: freq_frac, the 40 and the 1.
freq_draw_all:
	call freq_draw
	inc hl
	ld a,d
	sub 008h
	ld d,a
	call freq_byte_draw
	inc hl
	ld a,(hl)
	jr freq_digit_draw
; BDA0h. Draws both nibbles of the byte at HL, at DE.
freq_byte_draw:
	ld a,(hl)
	call freq_digit_draw
	ld a,(hl)
	rra
	rra
	rra
	rra
; BDA9h. Draws the low nibble of A at DE and steps X left by 8.
freq_digit_draw:
	push hl
	push de
	and 00fh
	add a,a
	ld hl,freq_digit_tiles
	call add_hl_a
	ld bc,00201h
	call grid_copy_09
	pop de
	pop hl
	ld a,d
	sub 008h
	ld d,a
	ret
freq_digit_tiles:
	defb 008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h,011h,012h,013h,014h,015h,016h,017h,018h,019h,018h,013h,01bh,01bh
; BDD7h. Draws the meter when it has moved.
meter_draw:
	ld a,(freq_idx_shown)
	ld b,a
	ld a,(freq_idx)
	cp b
	ret z
	cp 009h
	jp c,meter_draw_a
	ld (freq_idx_shown),a
meter_draw_go:
	jp meter_draw_a
; BDEBh. The inside of the text box.
codec_text_clear:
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
	call codec_script_start
; BE53h. Starts the script at HL. If it is one of those with something to do as it
; begins (script_mark_find), that is done first.
codec_script_start:
	push hl
	call script_mark_find
	jr nc,codec_script_start_go
	call flag_go_09
codec_script_start_go:
	pop hl
	jp arm_box_09
; BE60h. Reads the number keys. digits_down is what is held, digits_new what was not
; held before.
number_keys_read:
	call number_keys_0_7
	call digits_store_low
	call number_keys_8_9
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
; BE7Dh. Keys 0 to 7 of the keyboard and of the number pad.
number_keys_0_7:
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
; BE9Eh. Keys 8 and 9 of the keyboard and of the number pad.
number_keys_8_9:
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
	jr nc,freq_set_caller_00
	call script_speaker
	cp 0d0h
	ld b,076h
	jr c,freq_set_caller_slot
	ld b,0cah
freq_set_caller_slot:
	sub b
	ld hl,caller_slots
	call add_hl_a
	ld a,(hl)
	ld hl,codec_slots
	call add_hl_a
	ld a,(hl)
	ld (freq_frac),a
	ret
freq_set_caller_00:
	xor a
	ld (freq_frac),a
	ret
; BEDFh. freq_tap_code_on or radio_on set returns. freq_idx of 1 plays sfx_freq.
; freq_idx of 8 plays song 2Eh. Holly's countdown passed 8. truck_enter
; plays that id too (sfx_transceiver_cutoff). Either step stores 1 at freq_sounded.
freq_sound_check:
	ld a,(freq_tap_code_on)
	or a
	ret nz
	ld a,(radio_on)
	or a
	ret nz
	ld hl,freq_sounded
	ld a,(freq_idx)
	or a
	jr z,freq_sound_ready
	cp 009h
	jr z,freq_sound_ready
	cp 001h
	jr z,freq_sound_start
	cp 008h
	ret nz
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_transceiver_cutoff
freq_sound_start:
	ld a,(hl)
	or a
	ret nz
	ld (hl),001h
	jp sfx_freq
freq_sound_ready:
	ld (hl),000h
	ret
; BF10h. Campbell answers on 140.66 after the crevasse is crossed and says that he
; will send his next frequency by tap code. This starts it: song 29h knocks 1 4 0 2 4.
; It plays until the hangup or until the dial is moved. freq_66_heard then lets him be
; found on 140.24.
freq_tap_code_check:
	ld a,(story_flags+(story_freq_campbell_66>>3))
	bit 7-(story_freq_campbell_66&7),a
	ret z
	ld a,(story_flags+(story_crevasse_crossed>>3))
	bit 7-(story_crevasse_crossed&7),a
	ret z
	ld a,(codec_answered)
	or a
	ret z
	ld hl,freq_tap_code_on
	ld a,(freq_frac)
	cp 066h
	jr z,freq_tap_code_start
	cp 007h
	ret z
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	jp snd_stop_sfx
freq_tap_code_start:
	ld a,(hl)
	or a
	ret nz
	ld a,001h
	ld (hl),a
	ld (freq_66_heard),a
	jp sfx_tap_code_campbell
; BF42h. The 140.07 radio. Tuned to 07h with equip_cigarettes, it sets radio_on
; once and music_radio_song plays a song picked by tick. freq_idx then follows the
; driver's scc_4+chan.out_volume through music_radio_levels. A live boss probe (boss_probe_09), in_duct,
; phase, in_car, or gfx_id 02h (the anthem room) or 2Ah (the tap-code room) refuses. Tuning away
; clears radio_on and radio_song_end restores the area song. 66h returns.
music_radio:
	call boss_probe_09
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
; BF8Bh. Stops everything and starts the song of the place, or of the alert.
radio_song_end:
	call snd_stop_all
	ld a,(phase)
	or a
	jp nz,alert_song_09
	jp area_song_now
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
; The slot whose frequency an incoming call shows, by speaker from 76h (Snake) on.
; Natasha shows Marv's. 0Ch is 00.
caller_slots:
	defb 000h,000h,003h,001h,002h,004h,006h,006h,005h,007h
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch
	defb 000h,000h,000h
; BFF9h. Bank tail: the same bytes end another bank (game-notes "Bank tails"). Was hl_a4.
tail_bff9:
	defb 0c0h,021h,0a4h,0d8h,0c3h,0e5h,0b3h


