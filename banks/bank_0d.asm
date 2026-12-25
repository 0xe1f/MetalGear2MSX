; 8000h. One frame of the intro. intro_step picks the step, from 1. From 80h on it is
; the prologue, bank_0e.prologue_run. The intro has the credits on the left or right,
; and beside each a picture of the plans of Metal Gear. All its pictures come from
; pages 1 and 3 (intro_pictures_load).
intro_run:
	ld de,intro_step
	ld a,(de)
	cp 080h
	jp nc,bank_0e.prologue_run
	dec a
	call dispatch_a

jt_800d_start:
	defw intro_start
	defw intro_presents_in
	defw intro_presents_hold
	defw intro_presents_out
	defw intro_radar_in
	defw intro_radar_hold
	defw intro_radar_credit
	defw intro_legs_frame
	defw intro_legs_slide
	defw intro_legs_credit
	defw intro_gauges_draw
	defw intro_gauges_credit
	defw intro_torso_frame
	defw intro_torso_slide
	defw intro_torso_credit
	defw intro_shoulder_frame
	defw intro_shoulder_slide
	defw intro_shoulder_credit
	defw intro_shoulder_brackets
	defw intro_shoulder_brackets_wait
	defw intro_shoulder_brackets_close
	defw intro_turret_draw
	defw intro_turret_labels
	defw intro_turret_brackets_wait
	defw intro_turret_brackets_close
	defw intro_eye_draw
	defw intro_eye_credit
	defw intro_eye_brackets
	defw intro_eye_brackets_wait
	defw intro_eye_brackets_close
	defw intro_faces_draw
	defw intro_faces_wait
	defw intro_faces_credit
	defw intro_launcher_frame
	defw intro_launcher_slide
	defw intro_launcher_credit
	defw intro_launcher_brackets
	defw intro_launcher_brackets_wait
	defw intro_launcher_brackets_close
	defw intro_launcher_end
	defw intro_rack_draw
	defw intro_rack_wait
	defw intro_rack_load
	defw intro_rack_credit
	defw intro_knees_frame
	defw intro_knees_slide
	defw intro_knees_credit
	defw intro_knees_brackets
	defw intro_knees_brackets_wait
	defw intro_knees_brackets_close
	defw intro_gun_draw
	defw intro_gun_start
	defw intro_gun_credit
	defw intro_gun_clear
	defw intro_nine_start
	defw intro_nine_draw
	defw intro_nine_hold
	defw intro_nine_out
	defw intro_metal_gear_draw
	defw intro_metal_gear_in
	defw intro_metal_gear_labels
	defw intro_flash
	defw intro_flash_back
	defw intro_solid_hold
	defw intro_end
; 808Fh. Step 1. The song, and KONAMI PRESENTS 1990 in black.
intro_start:
	call bgm_intro
	call pal_clear
	ld hl,unpack_buf
	call set_colors
	ld hl,intro_presents_cells
	call list_lmmm
	ld de,00000h
	jp step_set_delay
; 80A7h. It fades in.
intro_presents_in:
	call delay_tick
	ld de,intro_pal_parts
	call pal_step_up_8
	ret nz
	ld de,00100h
	jp step_set_delay
; 80B7h. It stays for 100h frames.
intro_presents_hold:
	call delay_tick
	ret nz
	jp step_next
; 80BEh. It fades out. Then the radar is drawn, still in black.
intro_presents_out:
	call fade_vram_step
	ret nz
	call page0_blank_on
	call pal_clear
	ld hl,unpack_buf
	call set_colors
	ld hl,08068h
	ld de,0a040h
	ld bc,03040h
	call intro_copy
	xor a
	ld (intro_count),a
	ld (intro_count_b),a
	jp step_next
; 80E4h. The radar fades in: a grid with two orbits.
intro_radar_in:
	ld hl,intro_count
	inc (hl)
	call orbit_glints_put
	call delay_tick
	ld de,intro_pal_parts
	call pal_step_up_8
	ret nz
	ld de,00040h
	jp step_set_delay
; 80FBh. The glints run for 40h frames.
intro_radar_hold:
	ld hl,intro_count
	inc (hl)
	call orbit_glints_put
	call delay_tick
	ret nz
	jp step_next
; 8109h. GAME PROGRAMMING, ISAO AKADA. The numbers below the radar roll.
intro_radar_credit:
	ld hl,intro_count
	inc (hl)
	call orbit_glints_put
	call radar_numbers_put
	ld a,(intro_count)
	and 007h
	jr nz,intro_radar_type
	ld hl,intro_count_b
	ld a,(hl)
	add a,004h
	cp 018h
	jr c,intro_radar_numbers_put
	xor a
intro_radar_numbers_put:
	ld (hl),a
intro_radar_type:
	xor a
	jp credit_run
; 812Ah. The frame for the legs of Metal Gear, on the left.
intro_legs_frame:
	call clear_sprites
	call page0_blank_on
	ld a,038h
	ld (intro_count_b),a
	ld hl,00e3eh
	ld de,06c44h
	ld c,006h
	xor a
	call rect
	ld de,00100h
; 8144h. Stores DE in intro_delay, then falls into step_next.
step_set_delay:
	ld (intro_delay),de
; 8148h. Adds 1 to intro_step (the step) and clears intro_substep (the substep).
step_next:
	ld hl,intro_step
	inc (hl)
	inc hl
	ld (hl),000h
	ret
; 8150h. The legs slide in. Then the labels are put on them.
intro_legs_slide:
	call legs_slide
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,005h
	ld hl,spr_legs_labels_a
	ld de,sprite_attr
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0004fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 8177h. GAME PROGRAMMING, TOSHINARI OKA. Two sets of labels blink on the picture in
; turns.
intro_legs_credit:
	ld de,sprite_attr
	ld b,005h
	ld hl,intro_count
	inc (hl)
	bit 3,(hl)
	jr z,intro_legs_labels_off
	ld a,(hl)
	and 030h
	ld hl,spr_legs_labels_a
	jr nz,intro_legs_labels_put
	ld hl,spr_legs_labels_b
intro_legs_labels_put:
	call sprites_put
	jr intro_legs_type
; 8194h. Calls 8B88h with A of 1 and jumps to 8E2Fh.
intro_legs_labels_off:
	call sprites_hide
intro_legs_type:
	ld a,001h
	jp credit_run
; 819Ch. The instrument with the gauges.
intro_gauges_draw:
	call clear_sprites
	call page0_blank_on
	ld hl,08038h
	ld de,02050h
	ld bc,03830h
	call intro_copy
	xor a
	ld (intro_count),a
	call gauges_start
	jp step_next
; 81B8h. DEMO PROGRAMMING, HIROYUKI FUKUI. The gauges move.
intro_gauges_credit:
	ld hl,intro_count
	inc (hl)
	call gauges_step
	ld a,002h
	jp credit_run
; 81C4h. The frame for the torso, on the right.
intro_torso_frame:
	call page0_blank_on
	ld hl,08646h
	ld de,06c44h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (intro_count_b),a
	jp step_next
; 81DBh. The torso slides in.
intro_torso_slide:
	call torso_slide
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,005h
	ld de,sprite_attr
	ld hl,spr_torso_labels_a
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0004fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 8202h. CHARACTER DESIGN, SHUKO IWAMOTO. The box at the arm moves, and labels blink.
intro_torso_credit:
	ld hl,intro_count
	inc (hl)
	call torso_box_put
	ld de,sprite_attr
	ld b,005h
	ld hl,intro_count
	bit 3,(hl)
	jr z,intro_torso_labels_off
	ld a,(hl)
	and 030h
	ld hl,spr_torso_labels_a
	jr nz,intro_torso_labels_put
	ld hl,spr_torso_labels_b
intro_torso_labels_put:
	call sprites_put
	jr intro_torso_type
; 8225h. Calls 8B88h with A of 3 and jumps to 8E2Fh.
intro_torso_labels_off:
	call sprites_hide
intro_torso_type:
	ld a,003h
	jp credit_run
; 822Dh. The frame for the shoulder, on the left.
intro_shoulder_frame:
	call clear_sprites
	call page0_blank_on
	ld hl,00e3eh
	ld de,06444h
	ld c,006h
	xor a
	call rect
	ld a,020h
	ld (intro_count_b),a
	jp step_next
; 8247h. The shoulder slides in.
intro_shoulder_slide:
	call shoulder_slide
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,005h
	ld de,sprite_attr
	ld hl,spr_shoulder_labels_a
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0004fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 826Eh. CHARACTER DESIGN, TAE YABU. A part moves, and labels blink.
intro_shoulder_credit:
	ld hl,intro_count
	inc (hl)
	call shoulder_part_put
	ld de,sprite_attr
	ld b,005h
	ld hl,intro_count
	bit 3,(hl)
	jr z,intro_shoulder_labels_off
	ld a,(hl)
	and 030h
	ld hl,spr_shoulder_labels_a
	jr nz,intro_shoulder_labels_put
	ld hl,spr_shoulder_labels_b
intro_shoulder_labels_put:
	call sprites_put
	jr intro_shoulder_type
; 8291h. Calls 8B88h with A of 4 and jumps to 8E2Fh.
intro_shoulder_labels_off:
	call sprites_hide
intro_shoulder_type:
	ld a,004h
	jp credit_run
; 8299h. White brackets come up over the picture.
intro_shoulder_brackets:
	call clear_sprites
	xor a
	call brackets_put
	ld de,00020h
	jp step_set_delay
; 82A6h. Waits, then goes to the next step.
intro_shoulder_brackets_wait:
	call delay_tick
	ret nz
	jp step_next
; 82ADh. They close in on a part of it, blinking.
intro_shoulder_brackets_close:
	xor a
	call brackets_close
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 82BCh. That part in color, on a grid: a green turret, with its labels.
intro_turret_draw:
	call delay_tick
	ret nz
	call screen_off
	call clear_sprites
	call clear_scroll
	ld de,04000h
	ld a,00eh
	call set_color
	ld b,002h
	ld de,sprite_attr
	ld hl,spr_turret_labels
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	ld hl,00e3eh
	call intro_grid_draw
	ld hl,090d0h
	ld de,03050h
	ld bc,03030h
	ld a,0c8h
	call lmmm
	call screen_on
	xor a
	ld (intro_count),a
	ld de,00080h
	jp step_set_delay
; 830Ah. The labels blink for 80h frames. Then the brackets again.
intro_turret_labels:
	ld hl,intro_count
	inc (hl)
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	bit 3,(hl)
	jr nz,intro_turret_labels_off
	ld hl,spr_turret_labels
	call sprites_put
	jr intro_turret_labels_wait
; 8322h. Calls 8B88h. Returns when 87F5h is NZ.
intro_turret_labels_off:
	call sprites_hide
intro_turret_labels_wait:
	call delay_tick
	ret nz
	call clear_sprites
	ld a,001h
	call brackets_put
	ld de,00020h
	jp step_set_delay
; 8337h. Waits, then goes to the next step.
intro_turret_brackets_wait:
	call delay_tick
	ret nz
	jp step_next
; 833Eh. They close in on its eye.
intro_turret_brackets_close:
	ld a,001h
	call brackets_close
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 834Eh. The red eye of the turret, large, with some lines of text.
intro_eye_draw:
	call delay_tick
	ret nz
	call clear_sprites
	ld hl,0c0c0h
	call eye_put_at
	ld b,002h
	ld de,sprite_attr
	ld hl,spr_eye_text
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 837Ah. CHARACTER SUPPORT, YOSHIHIKO OHTA. The eye moves, and the text blinks.
intro_eye_credit:
	ld hl,intro_count
	inc (hl)
	ld a,(hl)
	cp 060h
	jr nz,intro_eye_put
	ld (hl),000h
intro_eye_put:
	call eye_put
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	bit 3,(hl)
	jr nz,intro_eye_text_off
	ld hl,spr_eye_text
	call sprites_put
	jr intro_eye_type
; 839Ch. Calls 8B88h with A of 5 and jumps to 8E2Fh.
intro_eye_text_off:
	call sprites_hide
intro_eye_type:
	ld a,005h
	jp credit_run
; 83A4h. The brackets around the eye.
intro_eye_brackets:
	ld a,002h
	call brackets_put
	ld de,00020h
	jp step_set_delay
; 83AFh. Waits, then goes to the next step.
intro_eye_brackets_wait:
	call delay_tick
	ret nz
	jp step_next
; 83B6h. They close in on it.
intro_eye_brackets_close:
	ld a,002h
	call brackets_close
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 83C6h. What the eye sees, all in red: the faces of Snake and Holly, and a sight.
intro_faces_draw:
	call delay_tick
	ret nz
	call screen_off
	call clear_sprites
	call clear_scroll
	ld hl,intro_pal_faces
	call set_colors
	ld hl,08000h
	ld de,01050h
	ld bc,05838h
	ld a,001h
	call hmmm
	ld de,01850h
	xor a
	ld b,a
	call face_open_0d
	ld de,04050h
	ld a,004h
	ld b,001h
	call face_open_0d
	ld hl,01850h
	ld b,048h
	ld c,007h
	ld a,000h
	call line_x
	ld b,006h
	ld de,sprite_attr
	ld hl,spr_faces_sight
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0005fh
	ld (hl),005h
	ldir
	call screen_on
	xor a
	ld (intro_count),a
	ld de,00020h
	jp step_set_delay
; 842Ah. The sight moves for 20h frames before the credit starts.
intro_faces_wait:
	call sight_move
	call delay_tick
	ret nz
	jp step_next
; 8434h. SCENARIO, HIDEO KOJIMA. The sight wanders over the faces.
intro_faces_credit:
	call delay_tick
	call sight_move
	call portraits_tick_0d
	ld a,006h
	jp credit_run
; 8442h. The faces go. The frame for the missile launcher, on the right.
intro_launcher_frame:
	call clear_sprites
	call page0_blank_on
	xor a
	call portrait_clear_0d
	ld a,001h
	call portrait_clear_0d
	ld hl,intro_pal_records
	call set_colors
	ld hl,08646h
	ld de,06c44h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (intro_count_b),a
	jp step_next
; 846Bh. The launcher slides in.
intro_launcher_slide:
	call launcher_slide
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,002h
	ld de,sprite_attr
	ld hl,spr_launcher_labels_a
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 8492h. MECHANICAL DESIGN, TOMOHIRO NISHIO. Labels blink.
intro_launcher_credit:
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	inc (hl)
	bit 3,(hl)
	jr z,intro_launcher_labels_off
	ld a,(hl)
	and 030h
	ld hl,spr_launcher_labels_a
	jr nz,intro_launcher_labels_put
	ld hl,spr_launcher_labels_b
intro_launcher_labels_put:
	call sprites_put
	jr intro_launcher_type
; 84AFh. Calls 8B88h with A of 7 and jumps to 8E2Fh.
intro_launcher_labels_off:
	call sprites_hide
intro_launcher_type:
	ld a,007h
	jp credit_run
; 84B7h. The brackets around the launcher.
intro_launcher_brackets:
	ld a,003h
	call brackets_put
	ld de,00020h
	jp step_set_delay
; 84C2h. Waits, then goes to the next step.
intro_launcher_brackets_wait:
	call delay_tick
	ret nz
	jp step_next
; 84C9h. They close in on it.
intro_launcher_brackets_close:
	ld a,003h
	call brackets_close
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 84D9h. Waits, then goes to the next step.
intro_launcher_end:
	call delay_tick
	ret nz
	jp step_next
; 84E0h. The missile rack in color, on a grid.
intro_rack_draw:
	call clear_sprites
	call page0_blank_on
	ld hl,08646h
	call intro_grid_draw
	ld hl,000a8h
	ld de,09848h
	ld bc,05040h
	ld a,0c8h
	call lmmm
	ld de,00020h
	jp step_set_delay
; 8500h. Its label, VR., at the lowest row of tubes.
intro_rack_wait:
	ld b,001h
	ld de,sprite_attr
	ld hl,spr_rack_label_1
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0000fh
	ld (hl),007h
	ldir
	call delay_tick
	ret nz
	xor a
	ld (intro_count),a
	ld (unpack_buf),a
	dec a
	ld (intro_count_c),a
	jp step_next
; 852Ah. Missiles are loaded one by one. The label blinks and goes up a row when one is
; full.
intro_rack_load:
	ld de,sprite_attr
	ld b,001h
	ld hl,intro_count
	bit 3,(hl)
	jr nz,intro_rack_label_off
	ld a,(unpack_buf)
	and a
	ld hl,spr_rack_label_1
	jr z,intro_rack_label_put
	dec a
	ld hl,spr_rack_label_2
	jr z,intro_rack_label_put
	ld hl,spr_rack_label_3
intro_rack_label_put:
	call sprites_put
	jr intro_rack_load_step
; 854Dh. Calls 8B88h and counts intro_count up.
intro_rack_label_off:
	call sprites_hide
intro_rack_load_step:
	ld hl,intro_count
	inc (hl)
	call rack_step
	ret nz
	ld b,002h
	ld de,sprite_attr
	ld hl,spr_rack_text
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 8577h. MUSIC COMPOSE, MASAHIRO IKARIKO. Lines of text blink.
intro_rack_credit:
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	bit 3,(hl)
	jr nz,intro_rack_text_off
	ld hl,spr_rack_text
	call sprites_put
	jr intro_rack_type
; 858Bh. Calls 8B88h and counts intro_count down. A is 8.
intro_rack_text_off:
	call sprites_hide
intro_rack_type:
	ld hl,intro_count
	dec (hl)
	ld a,008h
	jp credit_run
; 8597h. The frame for the legs from the front, on the left.
intro_knees_frame:
	call clear_sprites
	call page0_blank_on
	ld hl,00e3eh
	ld de,06444h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (intro_count_b),a
	jp step_next
; 85B1h. They slide in.
intro_knees_slide:
	call knees_slide
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,002h
	ld hl,spr_knees_labels_a
	ld de,sprite_attr
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 85D8h. SOUND EFFECT, KAZUHIKO UEHARA. Labels blink.
intro_knees_credit:
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	inc (hl)
	bit 3,(hl)
	jr z,intro_knees_labels_off
	ld a,(hl)
	and 030h
	ld hl,spr_knees_labels_a
	jr nz,intro_knees_labels_put
	ld hl,spr_knees_labels_b
intro_knees_labels_put:
	call sprites_put
	jr intro_knees_type
; 85F5h. Calls 8B88h with A of 9 and jumps to 8E2Fh.
intro_knees_labels_off:
	call sprites_hide
intro_knees_type:
	ld a,009h
	jp credit_run
; 85FDh. The brackets around the legs.
intro_knees_brackets:
	call clear_sprites
	ld a,004h
	call brackets_put
	ld de,00020h
	jp step_set_delay
; 860Bh. Waits, then goes to the next step.
intro_knees_brackets_wait:
	call delay_tick
	ret nz
	jp step_next
; 8612h. They close in on the gun between them.
intro_knees_brackets_close:
	ld a,004h
	call brackets_close
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 8622h. The gun in color, on a grid.
intro_gun_draw:
	call delay_tick
	ret nz
	call clear_sprites
	call page0_blank_on
	ld hl,00e3eh
	call intro_grid_draw
	ld hl,050a8h
	ld de,02848h
	ld bc,04828h
	ld a,0c8h
	call lmmm
	ld de,00020h
	jp step_set_delay
; 8646h. It is about to fire: the first flash and the first shell.
intro_gun_start:
	call delay_tick
	ret nz
	ld bc,00014h
	ld hl,spr_gun_flash_1
	ld de,sprite_attr+8
	ldir
	ld hl,sprite_color+020h
	ld de,col_gun_flash_1
	call unpack
	ld b,002h
	ld hl,spr_gun_text
	ld de,sprite_attr
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	ld de,00000h
	jp step_set_delay
; 8680h. GAME DESIGN, HIDEO KOJIMA. The barrels turn and the gun fires for 256 frames.
; After that they turn at half the speed, without flashes.
intro_gun_credit:
	call delay_tick
	ld a,(intro_delay+1)
	cp 0ffh
	ld c,003h
	jr nc,intro_gun_turn
	ld c,007h
intro_gun_turn:
	ld a,(intro_delay)
	and c
	jr nz,intro_gun_flash
	ld hl,intro_count
	inc (hl)
	ld a,(hl)
	cp 003h
	jr nz,intro_gun_turn_put
	ld (hl),000h
intro_gun_turn_put:
	call gun_put
intro_gun_flash:
	ld a,(intro_delay+1)
	cp 0ffh
	jr c,intro_gun_flash_off
	ld a,(intro_count)
	ld hl,spr_gun_flash_1
	ld de,col_gun_flash_1
	and a
	jr z,intro_gun_flash_put
	ld hl,spr_gun_flash_2
	ld de,col_gun_flash_2
	dec a
	jr z,intro_gun_flash_put
	ld hl,spr_gun_flash_3
	ld de,col_gun_flash_3
intro_gun_flash_put:
	push de
	ld de,sprite_attr+8
	ld bc,00014h
	ldir
	pop de
	ld hl,sprite_color+020h
	call unpack
	jr intro_gun_text
; 86D6h. DE is DC08h and B is 5. Calls 8B88h.
intro_gun_flash_off:
	ld de,sprite_attr+8
	ld b,005h
	call sprites_hide
intro_gun_text:
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_delay
	bit 3,(hl)
	jr nz,intro_gun_text_off
	ld hl,spr_gun_text
	call sprites_put
	jr intro_gun_type
; 86F2h. Calls 8B88h with A of 0Ah and jumps to 8E2Fh.
intro_gun_text_off:
	call sprites_hide
intro_gun_type:
	ld a,00ah
	jp credit_run
; 86FAh. Black for 40h frames.
intro_gun_clear:
	call clear_sprites
	call page0_blank_on
	ld de,00040h
	jp step_set_delay
; 8706h. Then the nine frames start.
intro_nine_start:
	call delay_tick
	ret nz
	xor a
	ld (intro_count),a
	ld de,00000h
	jp step_set_delay
; 8714h. Nine frames with parts of Metal Gear, one every 16 frames.
intro_nine_draw:
	call delay_tick
	ld a,(intro_delay)
	and 00fh
	ret nz
	ld hl,intro_count
	ld a,(hl)
	cp 009h
	ld de,00080h
	jp z,step_set_delay
	call nine_frame_draw
	call nine_part_draw
	ld hl,intro_count
	inc (hl)
	ret
; 8734h. They stay for 80h frames.
intro_nine_hold:
	call delay_tick
	ret nz
	jp step_next
; 873Bh. They fade out.
intro_nine_out:
	call fade_vram_step
	ret nz
	jp step_next
; 8742h. All of Metal Gear in thin lines, still in black.
intro_metal_gear_draw:
	call page0_blank_on
	call pal_clear
	ld hl,unpack_buf
	call set_colors
	call metal_gear_lines_draw
	jp step_next
; 8754h. It fades in. Then the labels are put all over it.
intro_metal_gear_in:
	call delay_tick
	ld de,intro_pal_lines
	call pal_step_up_8
	ret nz
	ld b,00ch
	ld hl,spr_metal_gear_labels_a
	ld de,sprite_attr
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,000bfh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	ld de,000ffh
	jp step_set_delay
; 8780h. Two sets of labels blink in turns, and stay away for the last 40h frames.
intro_metal_gear_labels:
	ld de,sprite_attr
	ld b,00ch
	ld a,(intro_delay)
	cp 040h
	jr c,intro_metal_gear_labels_off
	ld hl,intro_count
	inc (hl)
	bit 3,(hl)
	jr z,intro_metal_gear_labels_off
	ld a,(hl)
	and 030h
	ld hl,spr_metal_gear_labels_a
	jr nz,intro_metal_gear_labels_put
	ld hl,spr_metal_gear_labels_b
intro_metal_gear_labels_put:
	call sprites_put
	jr intro_metal_gear_labels_wait
; 87A4h. Calls 8B88h. Returns when 87F5h is NZ.
intro_metal_gear_labels_off:
	call sprites_hide
intro_metal_gear_labels_wait:
	call delay_tick
	ret nz
	call intro_pal_flash_load
	jp step_next
; 87B1h. Everything goes white, and the solid Metal Gear takes the place of the lines.
intro_flash:
	ld a,(tick)
	and 001h
	ret nz
	ld de,intro_pal_white
	call pal_step_up
	ret nz
	call clear_sprites
	call metal_gear_picture_show
	jp step_next
; 87C7h. The colors come back.
intro_flash_back:
	ld a,(tick)
	and 007h
	ret nz
	ld de,intro_pal_solid
	ld a,001h
	call pal_step
	ret nz
	ld de,00100h
	jp step_set_delay
; 87DCh. The song fades out.
intro_solid_hold:
	call delay_tick
	ret nz
	call snd_fade_all
	jp step_next
; 87E6h. The picture fades out, and intro_step goes to 0. The title follows.
intro_end:
	ld a,(tick)
	and 003h
	ret nz
	call fade_vram_step
	ret nz
	xor a
	ld (intro_step),a
	ret
; 87F5h. Counts the word at intro_delay down. Z when it reaches 0.
delay_tick:
	ld bc,(intro_delay)
	dec bc
	ld (intro_delay),bc
	ld a,b
	or c
	ret
; 8801h. The rolling numbers at the radar: 16 lines of a column, from intro_count_b on.
radar_numbers_put:
	ld a,(intro_count_b)
	add a,038h
	ld l,a
	ld h,0b8h
	ld de,0c870h
	ld bc,01010h
; 880Fh. Copies from the sheet of pictures on page 1 to the screen.
intro_copy:
	ld a,001h
	jp hmmm
; 8814h. The box at the arm, one of three pictures, by intro_count.
torso_box_put:
	ld a,(intro_count)
	and 078h
	rra
	rra
	rra
	ld hl,torso_box_src
	call lookup_word
	ld de,0c85fh
	ld bc,02028h
	jr intro_copy
; 882Ah. Where the pictures of torso_box_put are on page 1, one for every 8 frames.
torso_box_src:
	defw 0e048h,0e048h,0e048h,0e048h,0e048h,0e048h,0e048h,0e070h
	defw 0c070h,0c070h,0c070h,0c070h,0c070h,0c070h,0c070h,0e070h
; 884Ah. The part at the shoulder, one of three pictures, by intro_count.
shoulder_part_put:
	ld a,(intro_count)
shoulder_part_put_and:
	and 070h
shoulder_part_put_shift:
	rra
	rra
	rra
	rra
	ld hl,shoulder_part_src
	call lookup_word
	ld de,02850h
	ld bc,02020h
	jr intro_copy
; 8861h. The same for shoulder_part_put, one for every 16 frames.
shoulder_part_src:
	defw 01820h,01820h,01820h,0e000h,0e020h,0e020h,0e020h,0e000h
; 8871h. The eye, one of four pictures, by intro_count.
eye_put:
	ld a,(intro_count)
	and 03ch
	rra
	rra
	ld hl,eye_src
eye_put_lookup:
	call lookup_word
; 887Eh. DE is 1050h and BC is 2020h. lmmm with A of C8h.
eye_put_at:
	ld de,01050h
	ld bc,02020h
	ld a,0c8h
	jp lmmm
; 8889h. The same for eye_put, one for every 4 frames.
eye_src:
	defw 0c0c0h,0c0e0h,0e0c0h,0e0e0h,0e0c0h,0c0e0h,0c0c0h,0c0c0h
	defw 0c0c0h,0c0c0h,0c0c0h,0c0c0h,0c0c0h,0c0c0h,0c0c0h,0c0c0h
; 88A9h. The next picture of the loading, every 8 frames. Z at the end.
rack_step:
	ld a,(intro_count)
	and 007h
	ret nz
	ld hl,intro_count_c
	inc (hl)
	ld a,(hl)
	ld hl,rack_seq
	call add_hl_a
	ld a,(hl)
	cp 0ffh
	ret z
	cp 005h
	call z,rack_label_up
	cp 006h
	call z,rack_label_up
	cp 008h
	call z,rack_label_up
	add a,a
	add a,a
	ld c,a
	add a,a
	add a,c
	ld hl,rack_recs
	call add_hl_a
	call rack_put
; 88DBh. Copies the piece of the record at HL, if there is one. NZ: the loading goes on.
; rack_step calls it and then runs into it, so it copies the two records of a picture.
rack_put:
	ld a,(hl)
	and a
	jr z,rack_put_none
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,a
	ld a,003h
	call hmmm
	pop hl
	inc hl
	xor a
	inc a
	ret
; 88F6h. Nothing to copy this time.
rack_put_none:
	ld a,006h
	call add_hl_a
	xor a
	inc a
	ret
; 88FEh. The label goes up to the next row of tubes.
rack_label_up:
	ld hl,unpack_buf
	inc (hl)
	ret
; 8903h. The pictures of the loading in order, until FFh.
rack_seq:
	defb 000h,001h,002h,003h,004h,004h,004h,005h,000h,001h,002h
	defb 003h,004h,005h,006h,000h,001h,002h,007h,008h,0ffh
; 8918h. Nine pairs of 6-byte records for rack_put, a pair for each number in rack_seq: C, B, E, D, L, H of a hmmm on page 3. A first byte of 0 is an empty record.
rack_recs:
	defb 000h,000h,000h,000h,000h,000h
	defb 020h,040h,048h,0a0h,0d0h,050h
	defb 020h,040h,048h,0a0h,0a8h,008h
	defb 008h,040h,050h,0a0h,098h,0c0h
	defb 008h,040h,050h,0a0h,0b0h,008h
	defb 020h,030h,048h,0b0h,0a0h,0c8h
	defb 008h,028h,058h,0b0h,0e0h,060h
	defb 008h,028h,060h,0b0h,0c0h,098h
	defb 008h,028h,060h,0b0h,0b8h,0c8h
	defb 000h,000h,000h,000h,000h,000h
	defb 000h,000h,000h,000h,000h,000h
	defb 010h,008h,070h,0a0h,0f0h,030h
	defb 000h,000h,000h,000h,000h,000h
	defb 018h,008h,068h,0a0h,0e8h,030h
	defb 000h,000h,000h,000h,000h,000h
	defb 008h,028h,058h,0b0h,0c8h,098h
	defb 000h,000h,000h,000h,000h,000h
	defb 010h,038h,058h,0a0h,0f0h,058h
; 8984h. The barrels, one of three pictures, by intro_count.
gun_put:
	ld a,(intro_count)
	ld hl,gun_src
	call lookup_word
	ld de,02850h
	ld bc,03018h
	ld a,003h
	jp hmmm
; 8998h. The same for gun_put, one for each intro_count. These are on page 3.
gun_src:
	defw 050b0h,000e8h,098a8h
; 899Eh. One frame of the legs sliding in, intro_count_b more to go.
legs_slide:
	ld hl,intro_count_b
	ld a,(hl)
	and a
	ret z
	dec (hl)
legs_slide_src:
	sub 038h
	neg
	ld b,a
	ld a,040h
	sub b
	jr nc,legs_slide_src_put
	xor a
legs_slide_src_put:
	ld h,a
	ld l,068h
	ld de,01040h
	ld a,040h
legs_slide_width:
	add a,b
	cp 068h
	jr c,legs_slide_copy
	ld a,068h
legs_slide_copy:
	ld b,a
	ld c,040h
	jp intro_copy
; 89C5h. The same for the shoulder.
shoulder_slide:
	ld hl,intro_count_b
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld h,a
shoulder_slide_copy:
	ld l,010h
	ld de,01040h
	ld bc,06040h
	jp intro_copy
; 89D8h. The same for the torso.
torso_slide:
	ld hl,intro_count_b
	ld a,(hl)
	and a
	ret z
	dec (hl)
	sub 028h
	neg
	ld b,a
	ld a,040h
	sub b
	jr nc,torso_slide_copy
	xor a
torso_slide_copy:
	ld l,a
	ld h,018h
	ld de,08848h
	ld bc,06840h
	jp intro_copy
; 89F6h. The same for the missile launcher.
launcher_slide:
	ld hl,intro_count_b
	ld a,(hl)
	and a
	ret z
	dec (hl)
	sub 028h
	neg
	ld b,a
	ld a,020h
	sub b
	jr nc,launcher_slide_copy
	xor a
launcher_slide_copy:
	ld l,a
	ld h,000h
	ld de,0b048h
	ld bc,04040h
	jp intro_copy
; 8A14h. The same for the legs from the front.
knees_slide:
	ld hl,intro_count_b
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld c,(hl)
	ld a,028h
	sub c
	add a,030h
	ld l,a
	ld h,010h
	ld de,01040h
	ld bc,06040h
	jp intro_copy
; 8A2Dh. All of Metal Gear in thin lines, 80h by A8h dots, at (40h, 10h).
metal_gear_lines_draw:
	ld hl,00000h
	ld de,04010h
	ld bc,080a8h
	ld a,001h
	jp hmmm
; 8A3Bh. The gauges at their first lengths: ten to the right and ten to the left.
gauges_start:
	ld de,gauges_first
	ld hl,unpack_buf
	ld b,014h
gauges_start_loop:
	ld a,(de)
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	ld (hl),a
	inc de
	inc hl
	djnz gauges_start_loop
	ret
; 8A4Eh. Each gauge runs out to its end and back, a dot a frame. Then all are drawn.
gauges_step:
	ld hl,unpack_buf
	push hl
	ld b,00ah
gauges_right_loop:
	ld a,(hl)
	inc hl
	dec a
	jr z,gauges_right_back
	dec (hl)
	ld a,(hl)
	cp 001h
	jr nz,gauges_right_next
	dec hl
	ld (hl),001h
	inc hl
	ld (hl),003h
	jr gauges_right_next
gauges_right_back:
	inc (hl)
	ld a,(hl)
	cp 00fh
	jr nz,gauges_right_next
	dec hl
	ld (hl),000h
	inc hl
	ld (hl),00dh
gauges_right_next:
	inc hl
	djnz gauges_right_loop
	ld b,00ah
gauges_left_loop:
	ld a,(hl)
	inc hl
	dec a
	jr z,gauges_left_back
	dec (hl)
	ld a,(hl)
	cp 001h
	jr nz,gauges_left_next
	dec hl
	ld (hl),001h
	inc hl
	ld (hl),003h
	jr gauges_left_next
gauges_left_back:
	inc (hl)
	ld a,(hl)
	cp 016h
	jr nz,gauges_left_next
	dec hl
	ld (hl),000h
	inc hl
	ld (hl),014h
gauges_left_next:
	inc hl
	djnz gauges_left_loop
	pop de
	inc de
	ld hl,04064h
	ld b,00ah
gauges_right_draw:
	push bc
	push de
	push hl
	ld a,(de)
	ld b,a
	ld c,002h
	ld a,0cch
	ld d,000h
	call hmmv
	pop hl
	pop de
	push de
	push hl
	ld a,(de)
	ld b,a
	add a,h
	ld h,a
	ld a,010h
	sub b
	ld b,a
	ld c,002h
	xor a
	ld d,000h
	call hmmv
	pop hl
	inc l
	inc l
	pop de
	inc de
	inc de
	pop bc
	djnz gauges_right_draw
	ld hl,02664h
	ld b,00ah
gauges_left_draw:
	push bc
	push de
	push hl
	ld a,(de)
	ld b,a
	ld a,018h
	sub b
	ld b,a
	ld c,002h
	xor a
	ld d,000h
	call hmmv
	pop hl
	pop de
	push de
	push hl
	ld a,(de)
	ld b,a
	ld a,018h
	add a,h
	sub b
	ld h,a
	ld c,002h
	ld a,0cch
	ld d,000h
	call hmmv
	pop hl
	inc l
	inc l
	pop de
	inc de
	inc de
	pop bc
	djnz gauges_left_draw
	ret
; 8B00h. The first state (1 out, 0 back) and length of the twenty gauges.
gauges_first:
	defb 001h,004h,001h,002h,001h,006h,001h,008h,001h,00ah
	defb 001h,008h,001h,002h,001h,006h,001h,004h,001h,006h
	defb 001h,00ch,001h,00ah,001h,010h,001h,00ch,001h,014h
	defb 001h,006h,001h,00ch,001h,008h,001h,006h,001h,008h
; 8B28h. Two glints run along the orbits of the radar, four frames.
orbit_glints_put:
	ld a,(intro_count)
	and 018h
	rra
	rra
	rra
	add a,a
	add a,a
	ld b,a
	add a,a
	add a,b
	ld hl,orbit_glints_frames
	call add_hl_a
	ld de,sprite_attr
	ld bc,004ffh
orbit_glints_put_loop:
	ldi
	ldi
	ldi
	inc de
	djnz orbit_glints_put_loop
	ld hl,sprite_color
	ld de,orbit_glints_colors
	jp unpack
; 8B53h. Four frames of 4 sprites (Y, X, pattern).
orbit_glints_frames:
	defb 04fh,0bdh,048h,05ah,0b2h,048h,065h,0c4h,078h,06dh,0a9h,07ch
	defb 052h,0aeh,04ch,058h,0c3h,050h,065h,0c6h,070h,06ah,0b5h,074h
	defb 04ch,0afh,054h,05eh,0c2h,058h,064h,0c2h,068h,06ah,0bdh,06ch
	defb 04bh,0b5h,060h,05eh,0bbh,05ch,064h,0c2h,064h,0e0h,000h,000h
; 8B83h. Unpack stream for their colors.
orbit_glints_colors:
	defb 010h,004h,030h,003h,000h
; 8B88h. Writes E0h to the Y of B sprite attributes at DE (4-byte stride).
sprites_hide:
	ld a,0e0h
sprites_hide_loop:
	ld (de),a
	inc de
	inc de
sprites_hide_next:
	inc de
	inc de
	djnz sprites_hide_loop
	ret
; 8B92h. Copies B 3-byte records (Y, X, pattern) from HL to the attributes at DE, and skips each colour byte.
sprites_put:
	push bc
	ldi
	ldi
	ldi
	inc de
	pop bc
	djnz sprites_put
	ret
; 8B9Eh. Labels on the legs, first set: (Y, X, pattern) for sprites_put.
spr_legs_labels_a:
	defb 03fh,048h,0a4h
	defb 03fh,058h,0a8h
	defb 057h,068h,094h
	defb 067h,058h,098h
	defb 067h,068h,09ch
; 8BADh. The second set.
spr_legs_labels_b:
	defb 048h,018h,08ch
	defb 047h,050h,090h
	defb 05fh,028h,0a0h
	defb 0e0h,000h,000h
	defb 0e0h,000h,000h
; 8BBCh. Labels on the torso, first set: (Y, X, pattern) for sprites_put.
spr_torso_labels_a:
	defb 047h,0d0h,0a4h
	defb 047h,0e0h,0a8h
	defb 0e0h,000h,000h
	defb 0e0h,000h,000h
	defb 0e0h,000h,000h
; 8BCBh. The second set.
spr_torso_labels_b:
	defb 047h,0b0h,0a4h
	defb 047h,0c0h,0a8h
	defb 06fh,090h,0a0h
	defb 067h,0b0h,08ch
	defb 067h,0e0h,0a0h
; 8BDAh. Labels on the shoulder, first set: (Y, X, pattern) for sprites_put.
spr_shoulder_labels_a:
	defb 04fh,028h,08ch
	defb 05fh,020h,090h
	defb 05fh,030h,094h
	defb 06fh,020h,098h
	defb 06fh,030h,09ch
; 8BE9h. The second set.
spr_shoulder_labels_b:
	defb 071h,00fh,034h
	defb 047h,050h,0a4h
	defb 047h,060h,0a8h
	defb 067h,050h,08ch
	defb 0e0h,000h,000h
; 8BF8h. Labels on the legs from the front, first set: (Y, X, pattern) for
; sprites_put.
spr_knees_labels_a:
	defb 04fh,040h,0a4h
	defb 04fh,050h,0a8h
; 8BFEh. The second set.
spr_knees_labels_b:
	defb 057h,010h,08ch
	defb 05fh,048h,090h
; 8C04h. The flash at the muzzle and the shells, three pictures of five sprites (Y, X,
; pattern, color), copied to DC08h.
spr_gun_flash_1:
	defb 04dh,01ah,000h,000h
	defb 04bh,020h,004h,000h
	defb 04dh,020h,008h,000h
	defb 070h,061h,010h,000h
	defb 070h,061h,014h,000h
; 8C18h. The second.
spr_gun_flash_2:
	defb 04dh,01dh,00ch,000h
	defb 074h,05fh,018h,000h
	defb 074h,05fh,01ch,000h
	defb 0e0h,000h,000h,000h
	defb 0e0h,000h,000h,000h
; 8C2Ch. The third.
spr_gun_flash_3:
	defb 07ah,05dh,020h,000h
	defb 07ah,05dh,024h,000h
	defb 0e0h,000h,000h,000h
	defb 0e0h,000h,000h,000h
	defb 0e0h,000h,000h,000h
; 8C40h. The labels VR. and MOVE on the turret.
spr_turret_labels:
	defb 057h,030h,08ch
	defb 04fh,048h,0a8h
; 8C46h. The label VR. at the lowest row of tubes.
spr_rack_label_1:
	defb 066h,090h,08ch
; 8C49h. At the middle row.
spr_rack_label_2:
	defb 05ch,090h,08ch
; 8C4Ch. At the top row.
spr_rack_label_3:
	defb 050h,090h,08ch
; 8C4Fh. The lines of text beside the gun.
spr_gun_text:
	defb 066h,010h,030h
	defb 076h,010h,034h
; 8C55h. Labels on the launcher, first set: (Y, X, pattern) for sprites_put.
spr_launcher_labels_a:
	defb 04fh,0c0h,0a0h
	defb 0e0h,000h,000h
; 8C5Bh. The second set.
spr_launcher_labels_b:
	defb 069h,087h,030h
	defb 079h,087h,034h
; 8C61h. The lines of text beside the eye.
spr_eye_text:
	defb 066h,065h,030h
	defb 076h,065h,034h
; 8C67h. The lines of text beside the rack.
spr_rack_text:
	defb 06dh,0ddh,030h
	defb 07dh,0ddh,034h
; 8C6Dh. Twelve sprites of labels all over Metal Gear, first set.
spr_metal_gear_labels_a:
	defb 027h,0a8h,034h
	defb 02fh,058h,08ch
	defb 03fh,050h,090h
	defb 03fh,060h,094h
	defb 04fh,050h,098h
	defb 04fh,060h,09ch
	defb 057h,080h,0a0h
	defb 077h,080h,0a4h
	defb 077h,090h,0a8h
	defb 08fh,0a0h,094h
	defb 09fh,090h,098h
	defb 09fh,0a0h,09ch
; 8C91h. The second set.
spr_metal_gear_labels_b:
	defb 017h,050h,0a0h
	defb 027h,080h,0a4h
	defb 027h,090h,0a8h
	defb 047h,080h,08ch
	defb 047h,0b0h,0a0h
	defb 04fh,040h,034h
	defb 077h,0a0h,0a0h
	defb 080h,050h,08ch
	defb 088h,088h,090h
	defb 098h,048h,090h
	defb 098h,0a8h,0a0h
	defb 0e0h,000h,000h
; 8CB5h. Unpack stream for the colors of spr_gun_flash_1.
col_gun_flash_1:
	defb 020h,00bh,010h,007h,010h,00bh,010h,047h,000h
; 8CBEh. Unpack stream for the colors of spr_gun_flash_2.
col_gun_flash_2:
	defb 020h,00bh,010h,047h,000h
; 8CC3h. Unpack stream for the colors of spr_gun_flash_3.
col_gun_flash_3:
	defb 010h,00bh,010h,047h,000h
; 8CC8h. The faces: two sprites of text, and four that make the sight. sight_move
; moves the four.
spr_faces_sight:
	defb 052h,03bh,030h
	defb 060h,03bh,034h
	defb 048h,048h,038h
	defb 046h,054h,03ch
	defb 055h,048h,040h
	defb 055h,054h,044h
; 8CDAh. The text in its other place.
spr_faces_text:
	defb 077h,010h,034h
	defb 0e0h,000h,000h
; 8CE0h. Puts the brackets of place A: two lines of four sprites and an arrow at the top
; and at the bottom.
brackets_put:
	ld hl,brackets_ptrs
	call lookup_word
	xor a
	ld (intro_count_b),a
	ld a,(hl)
	ld (intro_count),a
	inc hl
	ld de,sprite_attr
	ld b,00ah
brackets_put_go:
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0009fh
	ld (hl),007h
	ldir
brackets_put_done:
	ret
; 8D05h. The brackets on the shoulder, the turret, the eye, the launcher, and the
; legs.
brackets_ptrs:
	defw brackets_sprites,brackets_sprites+31,brackets_sprites+62,brackets_sprites+93,brackets_sprites+124
; 8D0Fh. 31 bytes each: how many steps they take, plus 4, then 10 sprites of (Y, X,
; pattern).
brackets_sprites:
	defb 008h,03fh,018h,080h,04fh,018h,080h,05fh,018h,080h,06fh,018h,080h,03fh,058h,080h,04fh,058h,080h,05fh,058h,080h,06fh,058h,080h,03fh,030h,084h,06fh,030h,088h
	defb 008h,04fh,01ch,080h,05fh,01ch,080h,06fh,01ch,080h,07fh,01ch,080h,04fh,05ch,080h,05fh,05ch,080h,06fh,05ch,080h,07fh,05ch,080h,04fh,034h,084h,07fh,034h,088h
	defb 007h,03fh,000h,080h,04fh,000h,080h,05fh,000h,080h,06fh,000h,080h,03fh,040h,080h,04fh,040h,080h,05fh,040h,080h,06fh,040h,080h,03fh,018h,084h,06fh,018h,088h
	defb 008h,03fh,098h,080h,04fh,098h,080h,05fh,098h,080h,06fh,098h,080h,03fh,0e8h,080h,04fh,0e8h,080h,05fh,0e8h,080h,06fh,0e8h,080h,02fh,0b8h,084h,07fh,0b8h,088h
	defb 007h,03fh,019h,080h,04fh,019h,080h,05fh,019h,080h,06fh,019h,080h,03fh,061h,080h,04fh,061h,080h,05fh,061h,080h,06fh,061h,080h,03fh,035h,084h,06fh,035h,088h
; 8DAAh. The brackets of place A close in, one step every 20h frames, and blink. They
; stay for the last four steps. The LDIR below clears C, so every place takes the steps
; of place 0 (docs/UNUSED.md).
brackets_close:
	ld c,a
	ld hl,intro_count_b
	dec (hl)
	ld a,(hl)
	bit 2,a
	ld a,007h
	jr nz,brackets_close_color
	xor a
brackets_close_color:
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0009fh
	ld (hl),a
	ldir
	ld a,(intro_count_b)
	and 01fh
	ret nz
	ld hl,intro_count
	dec (hl)
	ld a,(hl)
	cp 004h
	ret c
	ld a,c
	ld hl,brackets_delta_ptrs
	call lookup_word
	ld de,sprite_attr
	ld b,00ah
brackets_close_loop:
	ld a,(de)
	add a,(hl)
	ld (de),a
	inc de
	inc hl
	ld a,(de)
	add a,(hl)
	ld (de),a
	inc de
	inc de
	inc de
	inc hl
	dec b
	jr nz,brackets_close_loop
	ret
; 8DEDh. Which steps each of the five should take. Only the first word is ever read.
brackets_delta_ptrs:
	defw brackets_deltas,brackets_deltas+20,brackets_deltas,brackets_deltas+36,brackets_deltas+20
; 8DF7h. Steps (dY, dX) for the 10 sprites. The first list, 20 bytes, is the only one used.
brackets_deltas:
	defb 004h,004h,002h,004h,0feh,004h,0fch,004h,004h,0fch
	defb 002h,0fch,0feh,0fch,0fch,0fch,004h,000h,0fch,000h
	defb 004h,008h,000h,008h,0fch,008h,004h,0f8h,000h,0f8h
	defb 0fch,0f8h,004h,000h,0fch,000h,002h,002h,001h,002h
	defb 0ffh,002h,0feh,002h,002h,0feh,001h,0feh,0ffh,0feh
	defb 0feh,0feh,002h,000h,0feh,000h
; 8E2Fh. One frame of credit A: the job is typed, then the name.
credit_run:
	ld (intro_text_id),a
	ld a,(intro_substep)
	call dispatch_a

jt_8e38_start:
	defw credit_start
	defw credit_wait
	defw credit_job
	defw credit_name
	defw credit_hold
	defw credit_end
; 8E44h. Looks the credit up and waits 40h frames.
credit_start:
	call credit_setup
	ld a,040h
	jr credit_next_wait
; 8E4Bh. Until the first letter.
credit_wait:
	ld hl,intro_count_c
	dec (hl)
	ret nz
	xor a
credit_next_wait:
	ld (intro_count_c),a
credit_next:
	ld hl,intro_substep
	inc (hl)
	ret
; 8E59h. A letter of the job every 4 frames.
credit_job:
	ld hl,intro_count_c
	inc (hl)
	ld a,(hl)
	and 003h
	ret nz
	call credit_job_put
	ret nz
	xor a
	jp credit_next_wait
; 8E69h. A letter of the name every 8 frames.
credit_name:
	ld hl,intro_count_c
	inc (hl)
	ld a,(hl)
	and 007h
	ret nz
	call credit_name_put
	ret nz
	xor a
	jp credit_next_wait
; 8E79h. 256 frames to read it.
credit_hold:
	ld hl,intro_count_c
	dec (hl)
	ret nz
	jp credit_next
; 8E81h. The next step of the intro.
credit_end:
	call credit_end_test
	ret c
	jp step_next
; 8E88h. Credit intro_text_id: where the job and the name go, and their letters.
credit_setup:
	ld a,(intro_text_id)
	ld hl,credit_job_pos
	call lookup_word
	ld (intro_text_pos1),hl
	ld a,(intro_text_id)
	ld hl,credit_jobs
	call lookup_word
	ld (intro_text_ptr1),hl
	ld a,(intro_text_id)
	ld hl,credit_name_pos
	call lookup_word
	ld (intro_text_pos2),hl
	ld a,(intro_text_id)
	ld hl,credit_names
	call lookup_word
	ld (intro_text_ptr2),hl
	ret
; 8EB9h. The next letter of the job. Z at the end.
credit_job_put:
	ld de,(intro_text_pos1)
	ld hl,(intro_text_ptr1)
	call page_a000_35
	call credit_small_letter
	ld a,(hl)
	inc a
	jp z,page_pair_0d
	inc hl
	ld (intro_text_ptr1),hl
	ld (intro_text_pos1),de
	jp page_pair_0d
; 8ED6h. The next letter of the name, two cells high. Z at the end.
credit_name_put:
	ld de,(intro_text_pos2)
	ld hl,(intro_text_ptr2)
	call page_a000_35
	call credit_large_letter
	ld a,(hl)
	inc a
	jp z,page_pair_0d
	ld (intro_text_ptr2),hl
	ld (intro_text_pos2),de
	jp page_pair_0d
; 8EF2h. Never carry, so the credit always ends.
credit_end_test:
	xor a
	ret
; 8EF4h. Copies the 8 by 8 letter at HL to DE and steps on by its width, the byte after
; it.
credit_small_letter:
	push hl
	push de
	call credit_letter_src
	pop de
	push de
	ld bc,00808h
	ld a,002h
	call hmmm
	pop de
	pop hl
	inc hl
	ld a,(hl)
	add a,d
	ld d,a
	ret
; 8F0Ah. The glyph code at HL gives the source in HL: its low 5 bits times 8 are the X, and its high 3 bits are the row of 8 lines, less 40h when intro_step is 21h: the green letters of the same shape, as color 7 is red there.
credit_letter_src:
	ld a,(hl)
	and 0e0h
	rra
	rra
	ld d,a
	ld a,(intro_step)
	cp 021h
	ld a,d
	jr nz,credit_letter_src_go
	sub 040h
credit_letter_src_go:
	ld e,a
	ld a,(hl)
	add a,a
	add a,a
	add a,a
	ld d,a
	ex de,hl
	ret
; 8F22h. Copies the two cells of the letter at HL, one below the other, and steps D on
; by 8, or by the byte after them if its bit 7 is set.
credit_large_letter:
	push de
	push hl
	push de
	call credit_letter_src
	pop de
	push de
	ld bc,00808h
	ld a,002h
	call hmmm
	pop de
	pop hl
	inc hl
	ld a,e
	add a,008h
	ld e,a
	push hl
	push de
	call credit_letter_src
	pop de
	push de
	ld bc,00808h
	ld a,002h
	call hmmm
	pop de
	pop hl
	inc hl
	pop de
	ld a,(hl)
	cp 0ffh
	jr z,credit_large_letter_step
	bit 7,a
	ld a,008h
	jr z,credit_large_letter_step
	ld a,(hl)
	and 07fh
	inc hl
credit_large_letter_step:
	add a,d
	ld d,a
	ret
; 8F5Eh. The reds of the faces. FFh ends.
intro_pal_faces:
	defb 002h,040h,000h
	defb 003h,020h,000h
	defb 004h,060h,000h
	defb 005h,077h,007h
	defb 007h,070h,000h
	defb 008h,040h,000h
	defb 00ah,070h,000h
	defb 00bh,050h,000h
	defb 00ch,030h,000h
	defb 00dh,030h,000h
	defb 00eh,020h,000h
	defb 00fh,000h,000h
	defb 0ffh
; 8F83h. Back to the colors of the intro, for set_colors.
intro_pal_records:
	defb 000h,000h,000h
	defb 001h,003h,004h
	defb 002h,004h,005h
	defb 003h,006h,007h
	defb 004h,047h,006h
	defb 005h,000h,005h
	defb 006h,000h,003h
	defb 007h,077h,007h
	defb 008h,012h,002h
	defb 009h,006h,000h
	defb 00ah,070h,000h
	defb 00bh,070h,007h
	defb 00ch,070h,003h
	defb 00dh,044h,004h
	defb 00eh,033h,003h
	defb 00fh,000h,000h
	defb 0ffh
; 8FB4h. For each of the eleven credits, where the job starts.
credit_job_pos:
	defw 02e54h,09d54h,09c54h,02154h,0a054h,09c54h,0a954h,02154h,03154h,09f54h,0a054h
; 8FCAh. Where the name starts.
credit_name_pos:
	defw 02a68h,09068h,08a68h,00c68h,0a068h,08c68h,08c68h,00c68h,00c68h,08068h,08868h
; 8FE0h. The letters of the job, in bank 35h.
credit_jobs:
	defw bank_34_35.credit_game_programming,bank_34_35.credit_game_programming,bank_34_35.credit_demo_programming,bank_34_35.credit_character_design,bank_34_35.credit_character_design,bank_34_35.credit_character_support,bank_34_35.credit_scenario,bank_34_35.credit_mechanical_design,bank_34_35.credit_music_compose,bank_34_35.credit_sound_effect,bank_34_35.credit_game_design
; 8FF6h. The letters of the name, in bank 35h.
credit_names:
	defw bank_34_35.credit_isao_akada,bank_34_35.credit_toshinari_oka,bank_34_35.credit_hiroyuki_fukui,bank_34_35.credit_shuko_iwamoto,bank_34_35.credit_tae_yabu,bank_34_35.credit_yoshihiko_ohta,bank_34_35.credit_hideo_kojima,bank_34_35.credit_tomohiro_nishio,bank_34_35.credit_masahiro_ikariko,bank_34_35.credit_kazuhiko_uehara,bank_34_35.credit_hideo_kojima
; 900Ch. The frame of a part in color, with a grid of lines 8 dots apart, at HL.
intro_grid_draw:
	push hl
	push de
	ld de,06848h
	ld c,006h
	xor a
	call rect
	pop de
	pop hl
	push hl
	ld b,008h
intro_grid_rows:
	push bc
	ld a,l
	add a,008h
	ld l,a
	push hl
	ld b,068h
	ld c,006h
	ld a,000h
	call line_x
	pop hl
	pop bc
	djnz intro_grid_rows
	pop hl
	ld b,00ch
intro_grid_columns:
	push bc
	ld a,h
	add a,008h
	ld h,a
	push hl
	ld b,048h
	ld c,006h
intro_grid_column:
	ld a,000h
	call line_y
	pop hl
	pop bc
	djnz intro_grid_columns
	ret
; 9046h. The next of the nine frames.
nine_frame_draw:
	ld a,(intro_count)
	add a,a
	ld hl,nine_frame_pos
	call add_hl_a
	ld a,(hl)
	inc hl
	ld l,(hl)
	ld h,a
	ld de,04434h
	ld c,006h
	xor a
	jp rect
; 905Dh. Nine (X, Y) pairs.
nine_frame_pos:
	defb 016h,00eh
	defb 05eh,00eh
	defb 0a6h,00eh
	defb 016h,04eh
	defb 05eh,04eh
	defb 0a6h,04eh
	defb 016h,08eh
	defb 05eh,08eh
	defb 0a6h,08eh
; 906Fh. The part of Metal Gear in it.
nine_part_draw:
	ld a,(intro_count)
	add a,a
	add a,a
	ld hl,nine_part_recs
	call add_hl_a
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld bc,04030h
	ld a,001h
	jp hmmm
; 908Ah. For each frame, where the part goes and where it is on page 1: E, D, L, H.
nine_part_recs:
	defb 010h,018h,000h,000h
	defb 010h,060h,010h,040h
	defb 010h,0a8h,000h,030h
	defb 050h,018h,040h,030h
	defb 050h,060h,030h,008h
	defb 050h,0a8h,040h,040h
	defb 090h,018h,060h,000h
	defb 090h,060h,068h,020h
	defb 090h,0a8h,060h,040h
; 90AEh. The sight wanders over the faces, a leg of 20h frames for each pair of
; sight_deltas. The text beside it blinks.
sight_move:
	ld hl,(intro_delay)
	ld a,l
	and 0e0h
	rra
	rra
	rra
	rra
	ld de,sight_deltas
	call add_de_a
	ld b,004h
	ld hl,sprite_attr+8
sight_move_loop:
	ld a,(de)
	add a,(hl)
	ld (hl),a
	inc de
	inc hl
	ld a,(de)
	add a,(hl)
	ld (hl),a
	dec de
	inc hl
	inc hl
	inc hl
	djnz sight_move_loop
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_delay
sight_text_put:
	bit 2,(hl)
	ld hl,spr_faces_sight
	jp nz,sprites_put
	ld hl,spr_faces_text
	jp sprites_put
; 90E7h. Eight legs (dY, dX) of the way the sight goes.
sight_deltas:
	defb 002h,0feh
	defb 000h,002h
	defb 0feh,0feh
	defb 002h,000h
	defb 0feh,002h
	defb 002h,000h
	defb 000h,0feh
	defb 0feh,002h
; 90F7h. Every 4 ticks of intro_delay it dims the 16 colours at VRAM F680h one step with fade_vram_one. Returns NZ while any colour is left.
fade_vram_step:
	ld a,(intro_delay)
	and 003h
	ret nz
; 90FDh. The same step without the tick test.
fade_vram_now:
	ld hl,0f680h
	ld b,000h
	ld e,000h
fade_vram_loop:
	push hl
fade_vram_color:
	push de
	push bc
	call fade_vram_one
	ld a,e
	or d
	pop bc
	pop de
	or e
	ld e,a
	pop hl
	inc hl
	inc hl
	inc b
	ld a,b
	cp 010h
	jr nz,fade_vram_loop
	ld a,e
	and a
	ret
; 911Ch. The high and low nibbles of E each lose 1 (0 stays). The result is in D.
dim_rb:
	ld a,e
	and 0f0h
	jr z,dim_rb_blue
	sub 010h
dim_rb_blue:
	ld d,a
	ld a,e
	and 00fh
	jr z,dim_rb_done
	dec a
dim_rb_done:
	or d
	ld d,a
	ret
; 912Dh. The low nibble of E loses 1 (0 stays).
dim_g:
	ld a,e
	and 00fh
	jr z,dim_g_done
	dec a
dim_g_done:
	ld e,a
	ret
; 9135h. Reads a colour pair from VRAM at HL, dims it with dim_rb and dim_g and writes it with set_color for the index B.
fade_vram_one:
	push bc
	xor a
	call vram_read1
	ld e,a
	inc hl
	xor a
	call vram_read1
	ld b,a
	call dim_rb
	ld e,b
	call dim_g
	pop bc
	push bc
	ld a,b
	push de
	call set_color
	pop de
	pop bc
	ret
; 9152h. Clears the 16 records of E900h to (index, 0, 0) and ends with FFh.
pal_clear:
	ld hl,unpack_buf
	ld de,0e901h
	ld bc,00030h
	ld (hl),000h
	ldir
	xor a
	ld b,010h
	ld hl,unpack_buf
pal_clear_loop:
	ld (hl),a
	inc hl
	inc hl
	inc hl
	inc a
	djnz pal_clear_loop
	ld (hl),0ffh
	ret
; 916Fh. Only when intro_delay and 7 is 0: falls into pal_step_up.
pal_step_up_8:
	ld a,(intro_delay)
	and 007h
	ret nz
; 9175h. A is 0. Falls into pal_step.
pal_step_up:
	ld a,000h
; 9177h. A (0 raises, otherwise lowers) goes to pal_step_dir. Moves each nibble of the 16 records at E900h by 1 unless it equals the one at DE. Writes the palette. Returns Z when all records match DE.
pal_step:
	ld (pal_step_dir),a
	push de
	ld hl,0e901h
	ld b,010h
pal_step_loop:
	push bc
	ld a,(de)
	and 0f0h
	ld b,a
	ld a,(hl)
	and 0f0h
	cp b
	jr z,pal_step_red_done
	push af
	ld a,(pal_step_dir)
	and a
	ld b,010h
	jr z,pal_step_red
	ld b,0f0h
pal_step_red:
	pop af
	add a,b
pal_step_red_done:
	ld c,a
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	jr z,pal_step_blue_done
	push af
	ld a,(pal_step_dir)
	and a
	ld b,001h
	jr z,pal_step_blue
	ld b,0ffh
pal_step_blue:
	pop af
	add a,b
pal_step_blue_done:
	or c
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	jr z,pal_step_green_done
	push af
	ld a,(pal_step_dir)
	and a
	ld b,001h
	jr z,pal_step_green
	ld b,0ffh
pal_step_green:
	pop af
	add a,b
pal_step_green_done:
	ld (hl),a
	inc hl
	inc hl
	inc de
	pop bc
	djnz pal_step_loop
	pop de
	ld hl,0e901h
	ld b,010h
pal_step_compare:
	ld a,(de)
	cp (hl)
	jr nz,pal_step_load
	inc de
	inc hl
	ld a,(de)
	cp (hl)
	jr nz,pal_step_load
	inc hl
	inc hl
	inc de
	djnz pal_step_compare
pal_step_load:
	push af
	ld hl,unpack_buf
	call set_colors
	pop af
	ret
; 91F0h. Puts intro_pal_flash into the working palette, for the flash of the intro and
; for the title when it leaves.
intro_pal_flash_load:
	ld hl,unpack_buf
	ld de,0e901h
	ld bc,00030h
	ld (hl),000h
	ldir
	xor a
	ld b,010h
	ld hl,unpack_buf
	ld de,intro_pal_flash
intro_pal_flash_load_loop:
	ld (hl),a
	push af
	inc hl
	ld a,(de)
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	ld (hl),a
	inc de
	inc hl
	pop af
	inc a
	djnz intro_pal_flash_load_loop
	ld (hl),0ffh
	ret
; 9218h. The colors of the intro. The pictures of the first parts fade in to them.
intro_pal_parts:
	defb 000h,000h,003h,004h,004h,005h,006h,007h,047h,006h,000h,005h,000h,003h,077h,007h
	defb 012h,002h,006h,000h,070h,000h,070h,007h,070h,003h,044h,004h,033h,003h,000h,000h
; 9238h. The same colors again. Metal Gear in lines fades in to them.
intro_pal_lines:
	defb 000h,000h,003h,004h,004h,005h,006h,007h,047h,006h,000h,005h,000h,003h,077h,007h
	defb 012h,002h,006h,000h,070h,000h,070h,007h,070h,003h,044h,004h,033h,003h,000h,000h
; 9258h. The colors the flash to white starts from. The title leaves with them too.
intro_pal_flash:
	defb 000h,000h,011h,001h,060h,004h,030h,002h,000h,000h,000h,000h,067h,007h,000h,000h
	defb 027h,005h,007h,003h,070h,000h,064h,005h,050h,003h,002h,004h,001h,002h,000h,000h
; 9278h. Every color white.
intro_pal_white:
	defb 077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h
	defb 077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h
; 9298h. The colors of the solid Metal Gear.
intro_pal_solid:
	defb 000h,000h,001h,001h,001h,002h,002h,003h,003h,004h,004h,006h,055h,007h,066h,006h
	defb 044h,004h,000h,006h,070h,000h,070h,007h,060h,004h,060h,003h,030h,002h,000h,000h
; 92B8h. KONAMI PRESENTS, 1990: the cells for list_lmmm. FFh ends.
intro_presents_cells:
	defb 044h,050h,015h,019h,018h,00bh,017h,013h,0f0h,01ah,01ch,00fh,01dh
	defb 00fh,018h,01eh,01dh,0feh,070h,060h,002h,00ah,00ah,001h,0ffh
; 92D1h. Draws the Konami logo on page 3, out of sight.
konami_logo_start:
	call screen_off
	call page_a000_38
	ld hl,bank_38.konami_logo_colors
	call set_colors
	ld b,00fh
	ld c,007h
	call WRTVDP
	ld hl,02840h
	ld bc,0a848h
	xor a
	ld d,003h
	call hmmv
	ld hl,bank_38.konami_logo_tiles_orange
	ld de,00800h
	ld bc,00d01h
	call glyph_run
	ld hl,bank_38.konami_logo_tiles_red
	ld de,07000h
	ld bc,00d02h
	call glyph_run
	ld hl,bank_38.konami_logo_tiles_letters
	ld de,0d800h
	ld bc,01a03h
	call glyph_run
	ld de,04040h
	ld hl,bank_38.konami_logo_cells
	call logo_cells_draw
	call page_a000_0e
	call screen_on
	ld hl,logo_tick
	ld (hl),03ch
	inc hl
	ld (hl),031h
	inc hl
	ld (hl),000h
	ret
; 932Fh. Uncovers it on the screen from the top down, a line every other frame, 30h
; lines.
konami_logo_run:
	ld hl,logo_tick
	dec (hl)
	ld a,(hl)
	and 001h
	ret nz
	inc hl
	dec (hl)
	jr nz,konami_logo_lines
	ld a,001h
	ld (logo_done),a
	ret
; 9341h. Mode 0. A is 31h minus the byte at HL. B is A8h. A is 3 and it jumps to hmmm.
konami_logo_lines:
	ld a,031h
	sub (hl)
	ld c,a
	ld b,0a8h
	ld hl,02840h
	ld d,h
	ld e,l
	ld a,003h
	jp hmmm
; 9351h. Draws the logo's cells at DE. FEh goes to the next row, with the next byte
; added to X. FFh ends.
logo_cells_draw:
	push de
logo_cells_draw_loop:
	ld a,(hl)
	inc hl
	ld c,a
	inc a
	jr z,logo_cells_draw_end
	inc a
	jr nz,logo_cells_draw_cell
	pop de
	ld a,(hl)
	inc hl
	add a,d
	ld d,a
	ld a,008h
	add a,e
	ld e,a
	jr logo_cells_draw
logo_cells_draw_cell:
	ld a,c
	call hmmm8_page33
	call step_xy8
	jr logo_cells_draw_loop
; 936Fh. Pops DE and returns.
logo_cells_draw_end:
	pop de
	ret
; 9371h. Starts a fade to black. fade_mode is 1, fade_wait is the delay C, CADCh is 0. Copies the 31h-byte palette at HL to E900h.
fade_out_begin:
	ld a,001h
	ld (fade_mode),a
	ld a,c
	ld (fade_wait),a
	xor a
	ld (0cadch),a
	ld de,unpack_buf
	ld bc,00031h
	ldir
	ret
; 9387h. One tick of the fade to black. C is the delay. fade_mode of 0 returns. Counts fade_wait down, reloads it with C, lowers each colour of the E900h palette one step with set_colors, then checks for the end.
fade_out_step:
	ld a,(fade_mode)
	or a
	ret z
	ld hl,fade_wait
	dec (hl)
	ret nz
	ld (hl),c
	ld hl,unpack_buf
	ld b,010h
fade_out_step_loop:
	ld a,(hl)
	cp 0ffh
	jr z,fade_out_step_end
	inc hl
	push hl
	push bc
	call dim_color
	ld hl,unpack_buf
	call set_colors
	pop bc
	pop hl
	inc hl
	inc hl
	djnz fade_out_step_loop
fade_out_step_end:
	call fade_out_done
	ld hl,0cadch
	inc (hl)
	ld a,(hl)
	cp 003h
	ret c
	ld (hl),000h
	ret
; 93BCh. Lowers the colour at HL one step: the red nibble, then the blue nibble, then the green nibble.
dim_color:
	call dim_red
	call dim_low
	jr dim_green
; 93C4h. The high nibble of the byte at HL of 0 returns. Otherwise subtracts 1 from it.
dim_red:
	ld a,(hl)
	and 0f0h
	ret z
	ld a,(hl)
	sub 010h
	ld b,a
	ld a,(hl)
	and 00fh
	or b
	ld (hl),a
	ret
; 93D2h. The low nibble of the byte at HL of 0 returns. Otherwise subtracts 1 from it.
dim_low:
	ld a,(hl)
	and 00fh
	ret z
	ld a,(hl)
	dec a
	ld (hl),a
	ret
; 93DAh. Steps HL and jumps to dim_low.
dim_green:
	inc hl
	jr dim_low
; 93DDh. Walks 11h records at E900h. Any colour above 0 returns. When all are 0 it clears fade_mode.
fade_out_done:
	ld hl,unpack_buf
	ld b,011h
fade_out_done_loop:
	ld a,(hl)
	cp 0ffh
	jr z,fade_out_done_clear
	inc hl
	ld a,(hl)
	or a
	ret nz
	inc hl
	ld a,(hl)
	or a
	ret nz
	inc hl
	djnz fade_out_done_loop
fade_out_done_clear:
	xor a
	ld (fade_mode),a
	ret
; 93F7h. Starts a fade up from black. fade_mode is 2, fade_wait is the delay C, CADCh is 0. Copies the 31h-byte palette at HL to E900h and zeroes every colour there.
fade_in_begin:
	ld a,002h
	ld (fade_mode),a
	ld a,c
	ld (fade_wait),a
	xor a
	ld (0cadch),a
	ld de,unpack_buf
	ld bc,00031h
	ldir
	ld b,010h
	xor a
	ld hl,unpack_buf
fade_in_begin_loop:
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	inc hl
	djnz fade_in_begin_loop
	ret
; 941Ah. One tick of the fade up. C is the delay and DE is the target palette. Returns unless fade_mode is 2. Counts fade_wait down, then raises each colour of E900h one step towards DE and writes it with set_colors.
fade_in_step:
	ld a,(fade_mode)
	cp 002h
	ret nz
	ld hl,fade_wait
	dec (hl)
	ret nz
	ld (hl),c
	push de
	ld hl,unpack_buf
	ld b,010h
fade_in_step_loop:
	ld a,(hl)
	cp 0ffh
	jr z,fade_in_step_end
	inc hl
	inc de
	push hl
	push de
	push bc
	call approach_color
	ld hl,unpack_buf
	call set_colors
	pop bc
	pop de
	pop hl
	inc hl
	inc hl
	inc de
	inc de
	djnz fade_in_step_loop
fade_in_step_end:
	pop de
	call fade_in_done
	ld hl,0cadch
	inc (hl)
	ld a,(hl)
	cp 003h
	ret c
	ld (hl),000h
	ret
; 9457h. Moves the colour at HL one step towards the colour at DE: the red nibble, the blue nibble, then the green nibble.
approach_color:
	call approach_red
	call approach_low
	jr approach_green
; 945Fh. Compares the high nibbles at DE and HL. The byte at HL moves one step towards DE.
approach_red:
	ld a,(de)
	and 0f0h
	ld b,a
	ld a,(hl)
	and 0f0h
	cp b
	ret z
	add a,010h
	cp b
	jr c,approach_red_put
	ld a,b
approach_red_put:
	ld b,a
	ld a,(hl)
	and 00fh
	or b
	ld (hl),a
	ret
; 9475h. Compares the low nibbles at DE and HL. The byte at HL moves one step towards DE.
approach_low:
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	ret z
	inc a
	cp b
	jr c,approach_low_put
	ld a,b
approach_low_put:
	ld b,a
	ld a,(hl)
	and 0f0h
	or b
	ld (hl),a
	ret
; 948Ah. Steps HL and DE and jumps to approach_low.
approach_green:
	inc hl
	inc de
	jr approach_low
; 948Eh. Compares 31h bytes at E900h with DE. A match clears fade_mode.
fade_in_done:
	ld hl,unpack_buf
	ld b,031h
fade_in_done_loop:
	ld a,(de)
	cp 0ffh
	jr z,fade_in_done_clear
	cp (hl)
	ret nz
	inc hl
	inc de
	djnz fade_in_done_loop
fade_in_done_clear:
	xor a
	ld (fade_mode),a
	ret
; 94A3h. Starts a fade to white. fade_mode is 3, fade_wait is the delay C. Copies the 31h-byte palette at HL to E900h.
fade_white_begin:
	ld a,003h
	ld (fade_mode),a
	ld a,c
	ld (fade_wait),a
	ld de,unpack_buf
	ld bc,00031h
	ldir
	ret
; 94B5h. One tick of the fade to white. C is the delay. Returns unless fade_mode is 3. Counts fade_wait down, then raises each colour of E900h one step towards 7 and writes it with set_colors.
fade_white_step:
	ld a,(fade_mode)
	cp 003h
	ret nz
	ld hl,fade_wait
	dec (hl)
	ret nz
	ld (hl),c
	ld hl,unpack_buf
	ld b,010h
fade_white_step_loop:
	ld a,(hl)
	cp 0ffh
	jr z,fade_white_step_end
	inc hl
	push hl
	push bc
	call lighten_color
	ld hl,unpack_buf
	call set_colors
	pop bc
	pop hl
	inc hl
	inc hl
	djnz fade_white_step_loop
fade_white_step_end:
	call fade_white_done
	ret
; 94E1h. Raises the colour at HL one step: the red nibble, the blue nibble, then the green nibble.
lighten_color:
	call lighten_red
	call lighten_low
	jr lighten_green
; 94E9h. The high nibble of 7 returns. Otherwise adds 1 to it.
lighten_red:
	ld a,(hl)
	and 0f0h
	cp 070h
	ret z
	ld a,(hl)
	add a,010h
	ld b,a
	ld a,(hl)
	and 00fh
	or b
	ld (hl),a
	ret
; 94F9h. The low nibble of 7 returns. Otherwise adds 1 to it.
lighten_low:
	ld a,(hl)
	and 00fh
	cp 007h
	ret z
	ld a,(hl)
	inc a
	ld (hl),a
	ret
; 9503h. Steps HL and jumps to lighten_low.
lighten_green:
	inc hl
	jr lighten_low
; 9506h. Walks 11h records at E900h. Bytes of 77h and 07h in every record clear fade_mode.
fade_white_done:
	ld hl,unpack_buf
	ld b,011h
fade_white_done_loop:
	ld a,(hl)
	cp 0ffh
	jr z,fade_white_done_clear
	inc hl
	ld a,(hl)
	cp 077h
	ret nz
	inc hl
	ld a,(hl)
	cp 007h
	ret nz
	inc hl
	djnz fade_white_done_loop
fade_white_done_clear:
	xor a
fade_white_done_put:
	ld (fade_mode),a
	ret
; 9522h. The tiles of the helicopter and of the sunset.
ending_pictures_load:
	call page_a000_36
	ld de,bank_36.color_sets_ending
	ld hl,bank_36.tile_list_ending_heli
	call draw_40
	ld de,bank_36.color_sets_ending
	ld hl,bank_36.tile_list_sunset
	call draw_60
	jp page_pair_0d
; 953Ah. The tiles of the MSX logo.
msx_logo_tiles_load:
	call page_a000_36
	ld de,bank_36.color_sets_ending
	ld hl,bank_36.tile_list_msx_logo
	call draw_60
	jp page_pair_0d
; 9549h. The sprites of the ending.
ending_sprites_load:
	call page_a000_36
	ld de,bank_36.ending_sprites
	call unpack_vram_hdr
	jp page_pair_0d
; 9555h. The ending, mode 7. Counts ending_count up and runs the step ending_step picks.
; Traced from start to end: the helicopter rises (3-5), the sky fades (6, 7), the helicopter
; flies off into the sunset (8-13), the staff roll (14-16), the talk with Holly and Campbell
; (17-21), the cast (22-27), and a fade to white (28-30). ending_end clears game_mode, so
; the game returns to mode 0 and its logo.
ending_tick:
	ld hl,ending_count
	inc (hl)
	ld a,(ending_step)
	call dispatch_a

jt_ending_start:
	defw ending_start
	defw ending_fade_wait
	defw ending_black
	defw heli_rise_a
	defw heli_hover
	defw heli_rise_b
	defw sky_fade_arm
	defw sky_fade
	defw sunset_start
	defw sunset_hold
	defw far_heli_in
	defw far_heli_turn
	defw far_heli_gone
	defw far_heli_gone_hold
	defw staff_start
	defw staff_roll
	defw staff_fade
	defw epilogue_start
	defw epilogue_wait_a
	defw epilogue_wait_b
	defw epilogue_run
	defw epilogue_fade
	defw cast_title
	defw cast_title_in
	defw cast_title_hold
	defw cast_title_out
	defw cast_start
	defw cast_run
	defw ending_white_start
	defw ending_white_wait
	defw ending_end
; 959Dh. Writes VDP register 0 with 06h. Starts a fade to black from ending_pal_play with
; delay 1 and calls snd_fade_all.
ending_start:
	ld bc,00600h
	call WRTVDP
	ld c,001h
	ld hl,ending_pal_play
	call fade_out_begin
	call snd_fade_all
	jr ending_step_next
; 95B0h. Steps the fade to black with delay 1. While fade_mode is set it returns. Then it loads ending_black_wait with 01A4h, blanks the screen, clears pages 2, 1 and 0, clears the sprites and the sprite attribute table, and goes to the next step.
ending_fade_wait:
	ld c,001h
	call fade_out_step
	ld a,(fade_mode)
	or a
	ret nz
	ld hl,001a4h
	ld (ending_black_wait),hl
	call screen_off
	xor a
	ld hl,vram_page
	ld (hl),a
	call show_page
	call clear_pages_210
	call clear_sprites
	call clear_sat
	jr ending_step_next
; 95D6h. Calls ending_black_cue and counts the word at ending_black_wait down. At 0 it blanks the screen, fills pages 0 and 1, sets ending_pal_heli, draws the bank 36h lists, sets ending_wait to 6 and particle_kind to 0, and goes to the next step.
ending_black:
	call ending_black_cue
	ld hl,(ending_black_wait)
	dec hl
	ld (ending_black_wait),hl
	ld a,h
	or l
	ret nz
	call screen_off
	call heli_place_white
	ld hl,ending_pal_heli
	call set_colors
	call screen_on
	call ending_glyphs_load
	call ending_letters_load
	call ending_pictures_load
	call ending_heli_draw
	call ending_sprites_load
	ld hl,ending_wait
	ld (hl),006h
	ld hl,0d70bh
	ld (hl),001h
	inc l
	ld (hl),000h
; 960Eh. Adds 1 to ending_step.
ending_step_next:
	ld hl,ending_step
	inc (hl)
	ret
; 9613h. Plays bgm_ending_heli (song 98h) once ending_black_wait is down to 180.
ending_black_cue:
	ld hl,(ending_black_wait)
	ld de,000b4h
	and a
	sbc hl,de
	jp z,bgm_ending_heli
	ret
; 9620h. Clears page 2, then falls into clear_pages_10.
clear_pages_210:
	ld a,002h
	call page_clear_a
; 9625h. Clears page 1, then falls into clear_page_0.
clear_pages_10:
	ld a,001h
	call page_clear_a
; 962Ah. Clears page 0 (page_clear_a with A of 0).
clear_page_0:
	xor a
	jp page_clear_a
; 962Eh. White where the helicopter will be, on pages 0 and 1.
heli_place_white:
	xor a
	call heli_place_white_page
; 9632h. A is 1. Falls into heli_place_white_page.
heli_place_white_1:
	ld a,001h
; 9634h. Fills the 80h by 58h box at 40h,40h with 77h on page A.
heli_place_white_page:
	ld hl,04040h
	ld bc,08058h
	ld d,a
	ld a,077h
	jp hmmv
; 9640h. The helicopter comes up from below, 1 line every 4 frames through ending_scroll, to
; 58h. ending_wait is left at 0, so heli_hover lasts 256 frames.
heli_rise_a:
	call rotor_put
	call particles_tick
	call heli_lights
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),004h
	call set_scroll
	call scroll_feed_a
	call scroll_feed_b
	ld hl,ending_scroll
	inc (hl)
	ld a,(hl)
	cp 058h
	ret c
	ld hl,ending_wait
	ld (hl),000h
	jr ending_step_next
; 9668h. Writes VDP register 23 (17h, the display offset) with ending_scroll.
set_scroll:
	call vdp_wait
	ld a,(ending_scroll)
	ld b,a
	ld c,017h
	jp WRTVDP
; 9674h. Copies a line of the source at 4000h on page 1 to row ending_scroll plus 40h (ymmm).
scroll_feed_a:
	ld a,040h
	ld hl,ending_scroll
	add a,(hl)
	ld e,a
	ld hl,04000h
	ld d,001h
	ld a,001h
	jp ymmm
; 9685h. Copies a line of the source at 4000h on page 1 to row ending_scroll plus 98h, wrapping the source row at 58h (ymmm).
scroll_feed_b:
	ld hl,ending_scroll
	ld e,(hl)
	ld a,e
	ld b,e
	cp 058h
	jr c,scroll_feed_b_copy
	sub 058h
	ld b,a
scroll_feed_b_copy:
	ld a,040h
	add a,b
	ld l,a
	ld h,040h
	ld d,001h
	ld a,098h
	add a,e
	ld e,a
	ld a,001h
	jp ymmm
; 96A3h. The helicopter hangs there for 256 frames, with its rotor, lights and particles.
; Then it fills the picture on page 1 with white, so the lines fed in from here on are empty
; sky.
heli_hover:
	call rotor_put
	call particles_tick
	call heli_lights
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),002h
	call heli_place_white_1
	jp ending_step_next
; 96B9h. The helicopter leaves at the top, 1 line every 2 frames. ending_scroll of 84h calls
; snd_fade_all. At B0h it sets ending_wait to 40h and goes to the next step.
heli_rise_b:
	call rotor_put
	call particles_tick
	call heli_lights
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),002h
	call set_scroll
	call scroll_feed_a
	call scroll_feed_b
	ld hl,ending_scroll
	inc (hl)
	ld a,(hl)
	cp 084h
	jp z,snd_fade_all
	cp 0b0h
	ret c
	ld hl,ending_wait
	ld (hl),040h
	jp ending_step_next
; 96E7h. Waits for ending_wait with the particles still moving, then sets ending_gray to 7.
sky_fade_arm:
	call particles_tick
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),008h
	ld hl,ending_gray
	ld (hl),007h
	jp ending_step_next
; 96F9h. Every 6 frames the white of the sky, colour 7, goes one gray darker. At 0 it goes
; to the next step.
sky_fade:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,ending_gray
	dec (hl)
	ld a,(hl)
	call z,ending_step_next
; 9708h. Sets palette colour 7 to the grey with all three channels equal to A.
set_gray_07:
	ld e,a
	ld d,a
	rlca
	rlca
	rlca
	rlca
	or d
	ld d,a
	ld a,007h
	jp set_color
; 9715h. Draws the sunset over the sea (sunset_draw) with ending_pal_sunset, puts the scroll
; back to 0, starts bgm_staff_roll (song A3h), and sets far_heli_x to C0h.
sunset_start:
	call screen_off
	call clear_page_0
	ld b,000h
	ld c,017h
	call WRTVDP
	call clear_sprites
	ld hl,bank_0e.ending_pal_sunset
	call set_colors
	call sunset_draw
	call screen_on
	call bgm_staff_roll
	ld a,0c0h
	ld (far_heli_x),a
	ld hl,ending_wait
	ld (hl),080h
	jp ending_step_next
; 9741h. Holds the sunset for 80h frames.
sunset_hold:
	call sea_glint_put
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),004h
	jp ending_step_next
; 974Eh. The small helicopter flies in from the right, 1 pixel every 4 frames, until
; far_heli_x is below 80h.
far_heli_in:
	call far_heli_put
	call sea_glint_put
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),004h
	ld hl,far_heli_x
	dec (hl)
	ld a,(hl)
	cp 080h
	ret nc
	ld hl,far_heli_frame
	ld (hl),000h
	jp ending_step_next
; 976Bh. It turns away. far_heli_frame_next picks the frame every 6 frames, or every 12h
; from frame 6 on. It still moves left before frame 6. At frame 9 it goes to the next step.
far_heli_turn:
	call far_heli_put_turn
	call sea_glint_put
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld a,(far_heli_frame)
	cp 006h
	ld a,012h
	jr nc,far_heli_turn_wait
	ld a,006h
far_heli_turn_wait:
	ld (hl),a
	call far_heli_frame_next
	ld a,c
	cp 006h
	jr nc,far_heli_turn_end
	ld hl,far_heli_x
	dec (hl)
far_heli_turn_end:
	cp 009h
	ret c
	ld hl,far_heli_frame
	ld (hl),009h
	jp ending_step_next
; 9799h. Sets C and far_heli_frame from the position in far_heli_x: below 6 it is the frame, otherwise far_heli_frame counts up.
far_heli_frame_next:
	call far_heli_frame_by_x
	ld hl,far_heli_frame
	ld a,c
	cp 006h
	jr nc,far_heli_frame_count
	ld (hl),c
	ret
far_heli_frame_count:
	inc (hl)
	ld c,(hl)
	ret
; 97A9h. C is 0 for far_heli_x of 7Ch or more, then 1 to 6 as far_heli_x falls through 78h, 74h, 70h, 6Eh and 6Ch.
far_heli_frame_by_x:
	ld a,(far_heli_x)
	cp 07ch
	ret nc
	ld c,001h
	cp 078h
	ret nc
	inc c
	cp 074h
	ret nc
	inc c
	cp 070h
	ret nc
	inc c
	cp 06eh
	ret nc
	inc c
	cp 06ch
	ret nc
	inc c
	ret
; 97C6h. Sets ending_wait to 80h and goes to the next step.
far_heli_gone:
	ld hl,ending_wait
	ld (hl),080h
	jp ending_step_next
; 97CEh. Holds the last frame for 80h frames.
far_heli_gone_hold:
	call far_heli_put_turn
	call sea_glint_put
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),080h
	jp ending_step_next
; 97DEh. After 80h frames, keeps the sunset at (0, 0) of page 2 and clears 90h by A0h below
; it on that page for the staff roll. Points staff_row_ptr at staff_rows and draws the first
; row.
staff_start:
	call sea_glint_put
	ld hl,ending_wait
	dec (hl)
	ret nz
	call clear_sprites
	ld hl,ending_scroll
	ld (hl),000h
	ld hl,04038h
	ld de,00000h
	ld bc,08060h
	ld a,008h
	call hmmm
	ld hl,00060h
	ld d,002h
	ld bc,090a0h
	xor a
	call hmmv
	xor a
	ld hl,staff_row_y
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld de,bank_39_3a.staff_rows
	ld (hl),e
	inc l
	ld (hl),d
	ld hl,bank_39_3a.staff_rows
	call staff_row_draw
	jp ending_step_next
; 981Fh. The staff roll. Each pass copies the sunset to the page that is not shown, draws
; the text over it from staff_row_y lines further down, and shows that page. Every 16
; passes staff_row_next feeds a row. A pass takes about 10 frames, so the roll takes 231
; seconds.
staff_roll:
	ld hl,staff_row_y
	inc (hl)
	ld a,(hl)
	and 00fh
	call z,staff_row_next
	ld a,(staff_page)
	xor 001h
	ld (staff_page),a
	ld hl,03838h
	ld bc,09060h
	ld d,a
	push af
	xor a
	call hmmv
	pop af
	ld hl,00000h
	ld de,04038h
	ld bc,08060h
	rlca
staff_roll_src:
	rlca
	or 002h
	call hmmm
	ld hl,00090h
	ld a,(staff_row_y)
	add a,l
	ld l,a
	ld de,03838h
	ld a,(staff_page)
	rlca
	rlca
	rlca
	rlca
	or 088h
	ld bc,09060h
	call lmmm
	call vdp_wait
	ld a,(staff_page)
	jp show_page
; 9871h. Moves the text up 16 lines on page 2 and draws the next 12h cells of staff_rows
; under it. At the end of the list it sets ending_wait to FFh, calls msx_logo_tiles_load and goes to
; the next step.
staff_row_next:
	ld (hl),000h
	ld hl,000a0h
	ld de,00090h
	ld bc,09060h
	ld a,00ah
	call hmmm
	ld hl,(staff_row_ptr)
	ld de,00012h
	add hl,de
	ld (staff_row_ptr),hl
	call staff_row_last
	jr z,staff_roll_end
	ld hl,(staff_row_ptr)
	jp staff_row_draw
staff_roll_end:
	ld hl,ending_wait
	ld (hl),0ffh
	call msx_logo_tiles_load
	jp ending_step_next
; 98A1h. Counts ending_wait down. Then starts a fade to black from the palette at A01Dh with delay 1, calls snd_fade_all and goes to the next step.
staff_fade:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld c,001h
	ld hl,bank_0e.ending_pal_sunset
	call fade_out_begin
	call snd_fade_all
	jp ending_step_next
; 98B4h. Steps the fade to black. When it is over it clears the pages and sprites, loads the
; MSX screen on page 1, and clears epilogue_text_id, ending_substep and ending_wait. That
; makes epilogue_wait_a 256 frames long.
epilogue_start:
	ld c,001h
	call fade_out_step
	ld a,(fade_mode)
	or a
	ret nz
	call screen_off
	call clear_sprites
	call clear_pages_10
	xor a
	ld (vram_page),a
	call show_page
	call screen_on
	ld hl,bank_0e.ending_pal_sunset
	call set_colors
	call msx_screen_load
	xor a
	ld hl,epilogue_text_id
	ld (hl),a
	ld hl,ending_substep
	ld (hl),a
	xor a
	ld (ending_wait),a
	jp ending_step_next
; 98EAh. On page 1, draws a blue box with the MSX logo, as an MSX shows it at power on, and
; a black box beside it.
msx_screen_load:
	ld hl,05030h
	ld bc,07040h
	ld a,0bbh
	ld d,001h
	call hmmv
	ld hl,0c030h
	ld bc,04040h
	xor a
	ld d,001h
	call hmmv
	ld a,001h
	ld (vram_page),a
	call msx_logo_draw
	xor a
	ld (vram_page),a
	ret
; 9910h. Counts ending_wait down. Reloads it with F0h and goes to the next step.
epilogue_wait_a:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),0f0h
	jp ending_step_next
; 991Ah. Counts ending_wait down, then goes to the next step.
epilogue_wait_b:
	ld hl,ending_wait
	dec (hl)
	ret nz
	jp ending_step_next
; 9922h. The last talk, 13h texts. ending_substep picks the step.
epilogue_run:
	ld a,(ending_substep)
	call dispatch_a

jt_epilogue_start:
	defw epilogue_text
	defw epilogue_type
	defw epilogue_next
	defw msx_logo_wipe
; 9930h. Opens the text epilogue_text_id picks.
epilogue_text:
	call epilogue_text_word
	call text_box_open_0d
; 9936h. Adds 1 to ending_substep.
ending_substep_next:
	ld hl,ending_substep
	inc (hl)
	ret
; 993Bh. Types the text. When it is done, waits C0h frames.
epilogue_type:
	call text_step_0d
	ld a,(text_open)
	or a
	ret nz
	ld hl,ending_wait
	ld (hl),0c0h
	jr ending_substep_next
; 994Ah. Clears the text box and goes to the next text. Before text 6 the MSX screen comes
; on (msx_screen_on). After text 12h it starts a fade to black and goes to the next step.
epilogue_next:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld hl,epilogue_text_id
	inc (hl)
	ld a,(hl)
	ld hl,ending_substep
	ld (hl),000h
	cp 006h
	push af
	call z,msx_screen_on
	ld hl,00898h
	ld bc,0e828h
	xor a
	ld d,a
	call hmmv
	pop af
	cp 013h
	ret nz
	ld hl,000c0h
	ld bc,00040h
	xor a
	ld d,002h
	call hmmv
	ld hl,bank_0e.ending_pal_sunset
	ld c,001h
	call fade_out_begin
	ld hl,ending_substep
	xor a
	ld (hl),a
	jp ending_step_next
; 998Ah. The MSX starts: fills the box at (40h, 30h) with blue, plays 3Fh (sfx_error),
; and runs msx_logo_wipe next.
msx_screen_on:
	ld hl,ending_substep
	ld (hl),003h
	ld hl,msx_logo_row
	ld (hl),000h
	ld hl,04030h
	ld bc,08060h
	ld a,0bbh
	ld d,000h
	call hmmv
	jp sfx_error
; 99A4h. The MSX logo appears one line a frame, 20h lines, and then the line of text under
; it.
msx_logo_wipe:
	ld hl,msx_logo_row
	inc (hl)
	ld a,(hl)
	cp 021h
	jr nc,msx_logo_done
	ld hl,05030h
	add a,l
	ld l,a
	ld de,02048h
	ld a,001h
	jp ymmm
msx_logo_done:
	ld hl,06070h
	ld de,06068h
	ld bc,04808h
	ld a,001h
	call hmmm
	ld hl,ending_substep
	ld (hl),000h
	ret
; 99CEh. Steps the fade to black with delay 1. When fade_mode is 0 it clears page 0, sets ending_wait to 40h and goes to the next step.
epilogue_fade:
	ld c,001h
	call fade_out_step
	ld a,(fade_mode)
	or a
	ret nz
	call clear_page_0
	ld hl,ending_wait
	ld (hl),040h
	jp ending_step_next
; 99E3h. After 40h frames draws CAST in colour 7, still black, and starts song A4h
; (bgm_cast).
cast_title:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,ending_gray
	ld (hl),000h
	ld hl,bank_36.cast_title_cells
	ld de,07055h
	ld bc,00204h
	call cast_cells_draw
	call ending_step_next
	jp bgm_cast
; 9A01h. Every 6 frames colour 7 goes one gray lighter, so CAST fades in. At 7 it holds for
; 80h frames.
cast_title_in:
	ld hl,ending_wait
cast_title_in_wait:
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,ending_gray
	inc (hl)
	ld a,(hl)
cast_title_in_gray:
	cp 007h
	push af
	call z,cast_title_shown
	pop af
	jp set_gray_07
; 9A17h. Stores 80h at ending_wait and goes to the next step.
cast_title_shown:
	ld hl,ending_wait
	ld (hl),080h
	jp ending_step_next
; 9A1Fh. Counts ending_wait down. Reloads it with 6 and goes to the next step.
cast_title_hold:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),006h
	jp ending_step_next
; 9A29h. CAST fades out the same way. Then it clears page 1.
cast_title_out:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,ending_gray
	dec (hl)
	ld a,(hl)
	or a
	jr z,cast_title_gone
	jp set_gray_07
cast_title_gone:
	call clear_pages_10
	ld hl,ending_wait
	ld (hl),040h
	jp ending_step_next
; 9A46h. Sets colour 7 to the color of the names and clears cast_name_line.
cast_start:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld de,06706h
	ld a,007h
	call set_color
	ld hl,cast_name_line
	ld (hl),000h
	jp ending_step_next
; 9A5Bh. The cast, 0Dh pictures and names. ending_substep picks the step and cast_id the
; person.
cast_run:
	ld a,(ending_substep)
	call dispatch_a

jt_cast_start:
	defw cast_load
	defw cast_fade_in
	defw cast_name_arm
	defw cast_name_type
	defw cast_fade_out
	defw cast_swap
	defw cast_and_in
	defw cast_and_hold
	defw cast_and_out
; 9A73h. Adds 1 to ending_substep and blacks the palette. Loads the picture cast_id picks (cast_pics, or a hmmm copy for pictures 0Ah to 0Ch), then starts a fade up to the picture palette with delay 1.
cast_load:
	call ending_substep_next
	ld hl,bank_0e.pal_black
	call set_colors
	ld a,(cast_id)
	cp 00ah
	jr z,cast_load_hind_d
	cp 00bh
	jr z,cast_load_metal_gear
	cp 00ch
	jr z,cast_load_snake
	ld b,a
	add a,a
	add a,b
	ld hl,cast_pics
	call add_hl_a
	ld a,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld b,000h
	call face_open_0d
cast_load_fade:
	ld a,(cast_id)
	ld hl,cast_palettes
	call lookup_word
	ld c,001h
	jp fade_in_begin
cast_load_hind_d:
	ld hl,02000h
	ld de,08840h
	ld bc,04058h
	ld a,001h
	call hmmm
	jr cast_load_fade
cast_load_metal_gear:
	ld hl,00000h
	ld de,01010h
	ld bc,080a8h
	ld a,001h
	call hmmm
	jr cast_load_fade
cast_load_snake:
	ld hl,0a000h
	ld de,02030h
	ld bc,05870h
	ld a,002h
	call hmmm
	jr cast_load_fade
; 9ADCh. Calls portraits_tick_0d and steps the fade up to the picture palette with delay 1. When fade_mode is 0 it sets ending_wait to 20h and adds 1 to ending_substep.
cast_fade_in:
	call portraits_tick_0d
	ld a,(cast_id)
	ld de,cast_palettes
	call lookup_word_de
	ld c,001h
	call fade_in_step
	ld a,(fade_mode)
	or a
	ret nz
	call ending_substep_next
	ld hl,ending_wait
	ld (hl),020h
	ret
; 9AFBh. Calls portraits_tick_0d and counts ending_wait down. Then it loads cast_name_ptr with the text of the picture and cast_name_y with its position, and adds 1 to ending_substep.
cast_name_arm:
	call portraits_tick_0d
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),008h
	ld a,(cast_id)
	ld hl,cast_names
	call lookup_word
	ld (cast_name_ptr),hl
	ld hl,cast_name_pos
	ld a,(cast_id)
	add a,a
	ld e,a
	ld d,000h
	add hl,de
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,cast_name_y
	ld (hl),e
	inc l
	ld (hl),d
	jp ending_substep_next
; 9B28h. Every 8 frames prints one more letter of the name. Person 7, FRANK YEAGER, gets a
; second line, GREY FOX.
cast_name_type:
	call portraits_tick_0d
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),008h
	ld hl,cast_name_y
	ld e,(hl)
	inc l
	ld d,(hl)
	ld hl,(cast_name_ptr)
	call cast_letter_draw
	ld hl,(cast_name_ptr)
	inc hl
	inc hl
	call cast_letter_step
	cp 0ffh
	jr z,cast_name_line_end
	inc hl
	ld (cast_name_ptr),hl
	ld hl,cast_name_x
	add a,(hl)
	ld (hl),a
	ret
cast_name_line_end:
	ld a,(cast_id)
	cp 007h
	jr nz,cast_name_end
	ld hl,cast_name_line
	inc (hl)
	ld a,(hl)
	cp 002h
	jr nc,cast_name_end
	ld hl,bank_36.cast_name_grey_fox
	ld de,03840h
	ld (cast_name_ptr),hl
	ld hl,cast_name_y
	ld (hl),e
	inc l
	ld (hl),d
	ret
cast_name_end:
	ld hl,ending_wait
	ld (hl),0ffh
	jp ending_substep_next
; 9B7Ch. Calls portraits_tick_0d and counts ending_wait down. Then adds 1 to ending_substep, calls cast_next and starts a fade to black from the previous picture palette. cast_id of 0Ch or more goes to the next step instead.
cast_fade_out:
	call portraits_tick_0d
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld a,(cast_id)
	cp 00ch
	jp nc,cast_end
	call ending_substep_next
	call cast_next
	ld a,(cast_id)
	dec a
	ld hl,cast_palettes
	call lookup_word
	ld c,001h
	jp fade_out_begin
; 9BA3h. Adds 1 to cast_id. Picture 0Ah calls cast_heli_tiles_load and 7B40h. Picture 0Bh calls metal_gear_picture_put with DE of 8000h.
cast_next:
	ld hl,cast_id
	inc (hl)
	ld a,(hl)
	cp 00bh
	jr z,cast_next_metal_gear
	cp 00ah
	ret nz
	call cast_heli_tiles_load
	jp heli_picture_build_0d
cast_next_metal_gear:
	ld de,08000h
	jp metal_gear_picture_put
; 9BBBh. Calls portraits_tick_0d and steps the fade to black. When fade_mode is 0 it blanks the screen, clears page 0, loads pages 0 and 1 with portrait_clear_0d and shows the screen. Pictures before 0Ch clear ending_substep and start over. Picture 0Ch sets colour 7 to 0, clears cast_and_gray, draws the glyph list at BCDBh at 7458h and adds 1 to ending_substep.
cast_swap:
	call portraits_tick_0d
	ld c,001h
	call fade_out_step
	ld a,(fade_mode)
	or a
	ret nz
	call screen_off
	call clear_page_0
	xor a
	call portrait_clear_0d
	ld a,001h
	call portrait_clear_0d
	call screen_on
	ld a,(cast_id)
	cp 00ch
	jr z,cast_and
	xor a
	ld (ending_substep),a
	ret
; Before Snake: AND, drawn in black.
cast_and:
	ld de,00000h
	ld a,007h
	call set_color
	ld hl,cast_and_gray
	ld (hl),000h
	ld hl,bank_36.cast_and_cells
	ld de,07458h
	ld bc,00203h
	call cast_cells_draw
	jp ending_substep_next
; 9C02h. Every 6 frames adds 1 to cast_and_gray and sets colour 7 to that grey. At 7 it calls cast_and_shown.
cast_and_in:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,cast_and_gray
	inc (hl)
	ld a,(hl)
	cp 007h
	push af
	call z,cast_and_shown
	pop af
	jp set_gray_07
; 9C18h. Sets ending_wait to 80h and adds 1 to ending_substep.
cast_and_shown:
	ld hl,ending_wait
	ld (hl),080h
	jp ending_substep_next
; 9C20h. Counts ending_wait down. Reloads it with 6 and adds 1 to ending_substep.
cast_and_hold:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),006h
	jp ending_substep_next
; 9C2Ah. Every 6 frames subtracts 1 from cast_and_gray and sets colour 7 to that grey. At 0 it blanks the screen, clears page 1, calls snake_face_load, shows the screen, clears ending_substep and sets the palette at A06Dh.
cast_and_out:
	ld hl,ending_wait
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,cast_and_gray
	dec (hl)
	ld a,(hl)
	or a
cast_and_out_test:
	jr z,cast_and_gone
	jp set_gray_07
cast_and_gone:
	call screen_off
	call clear_pages_10
	call snake_face_load
	call screen_on
	call vdp_wait
	ld hl,ending_substep
	ld (hl),000h
	ld hl,bank_0e.cast_pal_last
cast_and_pal:
	jp set_colors
cast_end:
	jp ending_step_next
; 9C59h. Cast, 3-byte records by cast_id: A, E, D for face_open_0d (B is 0). 0 Campbell, 1
; Holly, 2 Kesler, 3 Madnar, 4 Norden, 5 Miller, 6 Kio Marv, 7 Grey Fox, 8 Natasha, 9 Big
; Boss. 0Ah the Hind D, 0Bh Metal Gear D and 0Ch Snake are pictures cast_load copies itself.
cast_pics:
	defb 001h,020h,010h
	defb 004h,080h,0d0h
	defb 005h,020h,0d0h
	defb 006h,080h,010h
	defb 003h,090h,0d0h
	defb 002h,020h,010h
	defb 007h,020h,0d0h
	defb 008h,020h,010h
	defb 00bh,090h,0d0h
	defb 00ah,080h,010h
	defb 000h,000h,000h
	defb 000h,000h,000h
	defb 000h,000h,000h
; 9C80h. Thirteen words indexed by cast_id: the glyph list cast_name_type prints (bank 36h).
cast_names:
	defw bank_36.cast_name_campbell,bank_36.cast_name_holly,bank_36.cast_name_kesler,bank_36.cast_name_madnar,bank_36.cast_name_norden,bank_36.cast_name_miller,bank_36.cast_name_marv,bank_36.cast_name_yeager,bank_36.cast_name_natasha,bank_36.cast_name_big_boss,bank_36.cast_name_hind_d,bank_36.cast_name_metal_gear,bank_36.cast_name_snake
; 9C9Ah. Thirteen words indexed by cast_id: the VRAM position where cast_name_type starts printing.
cast_name_pos:
	defw 03840h,070a0h,06040h,038a0h,068b0h,03840h,08840h,03820h,050b0h,038a0h,05888h,09088h,08880h
; 9CB4h. Thirteen words indexed by cast_id: the palette that cast_load fades in (bank 0Eh at A000h).
cast_palettes:
	defw bank_0e.cast_pal, bank_0e.cast_pal_1, bank_0e.cast_pal, bank_0e.cast_pal
	defw bank_0e.cast_pal, bank_0e.cast_pal, bank_0e.cast_pal_6, bank_0e.cast_pal
	defw bank_0e.cast_pal_8, bank_0e.cast_pal, bank_0e.cast_pal, bank_0e.cast_pal_11
	defw bank_0e.cast_pal_last
; 9CCEh. C is 2. Starts a fade to white from cast_pal_last, calls snd_fade_all and goes to the next step.
ending_white_start:
	ld c,002h
	ld hl,bank_0e.cast_pal_last
	call fade_white_begin
	call snd_fade_all
	jp ending_step_next
; 9CDCh. C is 2. Steps the fade to white. While fade_mode is set it returns. Then it sets ending_wait to FFh and goes to the next step.
ending_white_wait:
	ld c,002h
	call fade_white_step
	ld a,(fade_mode)
	or a
	ret nz
	ld hl,ending_wait
	ld (hl),0ffh
	jp ending_step_next
; 9CEEh. Counts ending_wait down. At 0 it clears game_mode, seq_id, ending_on and ending_block, which returns the game to mode 0.
ending_end:
	ld hl,ending_wait
	dec (hl)
	ret nz
	xor a
	ld (game_mode),a
	ld (seq_id),a
	ld (ending_on),a
	ld (ending_block),a
	ret
; 9D01h. Saves BC, DE and AF, calls face_load_0d, restores them and jumps to 7B4D.
face_open_0d:
	push bc
	push de
	push af
	call face_load_0d
	pop af
	pop de
	pop bc
	jp portrait_arm_0d
; 9D0Dh. Calls heli_light_a, heli_light_b and heli_light_c, then falls into heli_light_d.
heli_lights:
	call heli_light_a
	call heli_light_b
	call heli_light_c
	jr heli_light_d
; 9D18h. The lights of the helicopter. Each one is drawn as one of two cells, by bit 3 of
; ending_count, while ending_scroll has it inside the picture. This one is 55h or 56h at
; A0,A1.
heli_light_a:
	ld a,(ending_scroll)
	cp 010h
	ret c
	cp 060h
	ret nc
	ld a,(ending_count)
	rra
	rra
	rra
	rra
	ld a,055h
	jr nc,heli_light_a_draw
	inc a
heli_light_a_draw:
	ld hl,heli_light_cells
	ld (hl),a
	ld de,0a0a1h
	ld bc,00101h
	jp grid_hmmm2_page_80
; 9D3Ah. For ending_scroll from 38h to 87h, draws tile 5Ch or 5Fh at 48,C9 with grid_hmmm2_page_80.
heli_light_b:
	ld a,(ending_scroll)
	cp 038h
	ret c
	cp 088h
	ret nc
	ld a,(ending_count)
	rra
	rra
	rra
	rra
	ld a,05ch
	jr c,heli_light_b_draw
	ld a,05fh
heli_light_b_draw:
	ld hl,heli_light_cells
	ld (hl),a
	ld de,048c9h
	ld bc,00101h
	jp grid_hmmm2_page_80
; 9D5Dh. For ending_scroll from 38h to 87h, draws the tile pair 5D,5E or 60,61 at A8,C9 (1 by 2) with grid_hmmm2_page_80.
heli_light_c:
	ld a,(ending_scroll)
	cp 038h
	ret c
	cp 088h
	ret nc
	ld a,(ending_count)
	rra
	rra
	rra
	rra
	ld de,05d5eh
	jr c,heli_light_c_draw
	ld de,06061h
heli_light_c_draw:
	ld hl,heli_light_cells
	ld (hl),d
	inc hl
	ld (hl),e
	dec hl
	ld de,0a8c9h
	ld bc,00102h
	jp grid_hmmm2_page_80
; 9D85h. For ending_scroll from 40h to 8Fh, draws tile 57h or 58h at 58,D1 with grid_hmmm2_page_80.
heli_light_d:
	ld a,(ending_scroll)
	cp 040h
	ret c
	cp 090h
	ret nc
	ld a,(ending_count)
	rra
	rra
	rra
	rra
	ld a,057h
	jr nc,heli_light_d_draw
	inc a
heli_light_d_draw:
	ld hl,heli_light_cells
	ld (hl),a
	ld de,058d1h
	ld bc,00101h
	jp grid_hmmm2_page_80
; 9DA7h. Calls particle_spawn, particles_move and particles_put.
particles_tick:
	call particle_spawn
	call particles_move
	call particles_put
	ret
; 9DB1h. Moves the 22 slots of 10h bytes at CB00h that are in use.
particles_move:
	ld ix,player_state
	ld b,016h
particles_move_loop:
	ld a,(ix+particle.on)
	or a
	jr z,particles_move_next
	call particle_move
particles_move_next:
	ld de,00010h
	add ix,de
	djnz particles_move_loop
	ret
; 9DC8h. Adds the word at +5 to the word at +1 and the word at +7 to the word at +3. A byte at +4 outside 40h to BFh clears the slot.
particle_move:
	ld l,(ix+particle.dy_frac)
	ld h,(ix+particle.dy)
	ld e,(ix+particle.pos_y_frac)
	ld d,(ix+particle.pos_y)
	add hl,de
	ld (ix+particle.pos_y_frac),l
	ld (ix+particle.pos_y),h
	ld l,(ix+particle.dx_frac)
	ld h,(ix+particle.dx)
	ld e,(ix+particle.pos_x_frac)
	ld d,(ix+particle.pos_x)
	add hl,de
	ld (ix+particle.pos_x_frac),l
	ld (ix+particle.pos_x),h
	ld a,h
	cp 040h
	jr c,particle_move_gone
	cp 0c0h
	ret c
particle_move_gone:
	xor a
	ld (ix+particle.on),a
	ret
; 9DFBh. Clears 59h bytes at DC28h, then puts every slot in use as a sprite with particle_put and fills 160h bytes at DAA0h with 0Fh.
particles_put:
	ld hl,sprite_attr+028h
	ld bc,00058h
	call fill_byte
	ld ix,player_state
	ld b,016h
	ld hl,sprite_attr+028h
particles_put_loop:
	ld a,(ix+particle.on)
	or a
	jr z,particles_put_next
	push bc
	call particle_put
	pop bc
particles_put_next:
	ld de,00010h
	add ix,de
	djnz particles_put_loop
	ld hl,sprite_color+0a0h
	ld a,00fh
	ld bc,0015fh
	jp fill_with
; 9E2Ah. E is the byte at +2 plus ending_scroll. D is the byte at +4. C is the pattern at +9. Puts the sprite at HL.
particle_put:
	ld e,(ix+particle.pos_y)
	ld a,(ending_scroll)
	add a,e
	ld e,a
	ld d,(ix+particle.pos_x)
	ld c,(ix+particle.pattern)
	jp put_sprite
; 9E3Bh. Adds 1 to particle_kind (mod 8). Finds a free slot among the 22 at CB00h, initialises it with particle_init and copies the template particle_kind into it.
particle_spawn:
	ld a,(particle_kind)
	inc a
	and 007h
	ld (particle_kind),a
	ld ix,player_state
	ld b,016h
particle_spawn_loop:
	ld a,(ix+particle.on)
	or a
	jr z,particle_spawn_free
	ld de,00010h
	add ix,de
	djnz particle_spawn_loop
	ret
particle_spawn_free:
	call particle_init
	jr particle_template
; 9E5Dh. Marks the slot in use. Clears +1 and +3, sets +2 to 90h and +4 to 30h plus 8 times the low bits of ending_count.
particle_init:
	xor a
	ld (ix+particle.pos_y_frac),a
	ld (ix+particle.pos_x_frac),a
	inc a
	ld (ix+particle.on),a
	ld (ix+particle.pos_y),090h
	ld a,(ending_count)
	rla
	rla
	rla
	and 078h
	add a,030h
	ld (ix+particle.pos_x),a
	ret
; 9E7Ah. Copies the 5-byte template particle_kind of particle_templates into +5 to +9 of the slot.
particle_template:
	ld a,(particle_kind)
	ld b,a
	add a,a
	add a,a
	add a,b
	ld hl,particle_templates
	call add_hl_a
	ld a,(hl)
	ld (ix+particle.dy_frac),a
	inc hl
	ld a,(hl)
	ld (ix+particle.dy),a
	inc hl
	ld a,(hl)
	ld (ix+particle.dx_frac),a
	inc hl
	ld a,(hl)
	ld (ix+particle.dx),a
	inc hl
	ld a,(hl)
	ld (ix+particle.pattern),a
	ret
; 9EA0h. Eight particle templates of 5 bytes: Y velocity word, X velocity word, sprite pattern. particle_template copies one into a slot.
particle_templates:
	defb 000h,0fdh,000h,0fch,048h
	defb 000h,0ffh,000h,008h,04ch
	defb 000h,0fdh,000h,004h,03ch
	defb 000h,0fdh,000h,0f8h,040h
	defb 000h,0fch,000h,004h,048h
	defb 000h,0ffh,000h,0f8h,04ch
	defb 000h,0fdh,000h,008h,044h
	defb 000h,0fch,000h,0fch,048h
; 9EC8h. The two rotors: ten sprites from rotor_sprites_a or rotor_sprites_b, by bit 1 of
; tick. Fills their colors with 0Fh.
rotor_put:
	ld hl,sprite_attr
	ld (rotor_attr_ptr),hl
	ld a,(tick)
	rra
	rra
	ld hl,rotor_sprites_a
	jr c,rotor_put_list
	ld hl,rotor_sprites_b
rotor_put_list:
	ld b,00ah
rotor_put_loop:
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld c,(hl)
	inc hl
	push bc
	push hl
	ld hl,(rotor_attr_ptr)
	call put_sprite
	ld (rotor_attr_ptr),hl
	pop hl
	pop bc
	djnz rotor_put_loop
	ld hl,sprite_color
	ld a,00fh
	ld bc,0009fh
	jp fill_with
; 9EFDh. The small helicopter flying left. Patterns 50h and 58h alternate by bit 1 of tick.
far_heli_put:
	call clear_attr_da00
	ld a,(tick)
	rra
	rra
	ld c,050h
	jr c,far_heli_put_go
	ld c,058h
far_heli_put_go:
	ld a,(far_heli_x)
	ld d,a
	ld e,068h
	ld hl,sprite_attr
; 9F14h. Puts the sprite at DE with pattern C at HL, then the second sprite 10h to the right.
put_pair:
	call put_sprite
	ld a,d
	add a,010h
	ld d,a
	jp put_sprite_next
; 9F1Eh. Fills 20h bytes at DA00h with 0Fh.
clear_attr_da00:
	ld hl,sprite_color
	ld a,00fh
	ld bc,0001fh
	jp fill_with
; 9F29h. Calls clear_attr_da00 and far_heli_pattern. Puts a sprite at X far_heli_x, Y 68h with pattern C, then one 10h to the right with pattern C plus 4 (0 once that reaches 80h).
far_heli_put_turn:
	call clear_attr_da00
	call far_heli_pattern
	ld a,(far_heli_x)
	ld d,a
far_heli_put_turn_y:
	ld e,068h
	ld hl,sprite_attr
	call put_sprite
	ld a,c
	add a,004h
	ld c,a
	cp 080h
	jr c,far_heli_put_turn_b
	ld c,000h
far_heli_put_turn_b:
	ld a,d
	add a,010h
	ld d,a
	jp put_sprite
; 9F4Ch. Two sprites on the sea below the sun, at 70h,87h. Patterns 98h and A0h alternate by
; bit 1 of tick, in colour 7.
sea_glint_put:
	ld a,(tick)
	rra
	rra
	ld c,098h
	jr c,sea_glint_put_go
	ld c,0a0h
sea_glint_put_go:
	ld hl,sprite_attr+8
	ld de,07087h
	call put_pair
	ld hl,sprite_color+020h
	ld a,007h
	ld bc,0001fh
	jp fill_with
; 9F6Bh. C is the walk pattern for far_heli_frame: 60h plus 8 per frame for frames 0 to 3, then 80h plus 4 per frame.
far_heli_pattern:
	ld a,(far_heli_frame)
	cp 004h
	jr nc,far_heli_pattern_small
	rla
	rla
	rla
	and 0f8h
	add a,060h
	ld c,a
	ret
far_heli_pattern_small:
	sub 004h
	rla
	rla
	and 0fch
	add a,080h
	ld c,a
	ret
; 9F85h. Ten sprites of 3 bytes: Y, X, pattern. rotor_put uses this list when tick bit 1 is set.
rotor_sprites_a:
	defb 098h,040h,004h
	defb 098h,050h,004h
	defb 098h,060h,008h
	defb 098h,070h,00ch
	defb 098h,080h,010h
	defb 098h,090h,014h
	defb 098h,0a0h,018h
	defb 098h,0b0h,004h
	defb 0a8h,0a0h,030h
	defb 0b8h,0a0h,034h
; 9FA3h. Ten sprites of 3 bytes: Y, X, pattern. rotor_put uses this list when tick bit 1 is clear.
rotor_sprites_b:
	defb 098h,040h,01ch
	defb 098h,050h,004h
	defb 098h,060h,020h
	defb 098h,070h,024h
	defb 098h,080h,028h
	defb 098h,090h,004h
	defb 098h,0a0h,02ch
	defb 0a8h,0a0h,038h
	defb 0e0h,0e0h,000h
	defb 0e0h,0e0h,000h
; 9FC1h. Palette of 16 records (index, R<<4|B, G) and an FFh end. The fade out at the start of the scene starts from it.
ending_pal_play:
	defb 000h,000h,000h
	defb 001h,001h,001h
	defb 002h,033h,003h
	defb 003h,030h,002h
	defb 004h,030h,003h
	defb 005h,022h,003h
	defb 006h,023h,004h
	defb 007h,077h,007h
	defb 008h,044h,004h
	defb 009h,006h,002h
	defb 00ah,070h,000h
	defb 00bh,064h,005h
	defb 00ch,050h,003h
	defb 00dh,002h,004h
	defb 00eh,001h,002h
	defb 00fh,000h,000h
	defb 0ffh
; 9FF2h. Palette (index, R<<4|B, G records). It runs on into bank 0Eh at A000h,
; whose first 1Dh bytes finish it. The scene loads it after the first hold.
ending_pal_heli:
	defb 001h,000h,001h
	defb 002h,001h,002h
	defb 003h,001h,003h
	defb 004h,002h,004h
	defb 005h,073h
