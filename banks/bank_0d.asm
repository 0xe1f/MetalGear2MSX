; 8000h. intro_step of 80h or more jumps to A2CFh. One less than that byte selects a step of jt_800d. The steps carry on from intro_step, intro_substep (substep), intro_delay (delay word), and intro_count to intro_count_c (counters).
intro_run:
	ld de,intro_step
	ld a,(de)
	cp 080h
	jp nc,bank_0e.go_2c
	dec a
	call dispatch_a

jt_800d_start:
	defw intro_01_init
	defw intro_02_fade_up
	defw intro_03_wait
	defw intro_04_fade_out
	defw intro_05_fade_pic
	defw intro_06_hold_pic
	defw intro_07_talk0
	defw intro_08_frame_a
	defw intro_09_reveal_1
	defw intro_0a_talk1
	defw intro_0b_setup_2
	defw intro_0c_talk2
	defw intro_0d_frame_b
	defw intro_0e_reveal_3
	defw intro_0f_talk3
	defw intro_10_frame_c
	defw intro_11_reveal_4
	defw intro_12_talk4
	defw intro_13_pose_0
	defw intro_14_wait
	defw intro_15_pose_0_move
	defw intro_16_frame_d
	defw intro_17_blink_2
	defw intro_18_wait
	defw intro_19_pose_1_move
	defw intro_1a_pic_5
	defw intro_1b_talk5
	defw intro_1c_pose_2
	defw intro_1d_wait
	defw intro_1e_pose_2_move
	defw intro_1f_frame_e
	defw intro_20_wobble_wait
	defw intro_21_talk6
	defw intro_22_frame_f
	defw intro_23_reveal_7
	defw intro_24_talk7
	defw intro_25_pose_3
	defw intro_26_wait
	defw intro_27_pose_3_move
	defw intro_28_wait
	defw intro_29_frame_g
	defw intro_2a_choose
	defw intro_2b_choose
	defw intro_2c_talk8
	defw intro_2d_frame_h
	defw intro_2e_reveal_9
	defw intro_2f_talk9
	defw intro_30_pose_4
	defw intro_31_wait
	defw intro_32_pose_4_move
	defw intro_33_frame_i
	defw intro_34_faces
	defw intro_35_talkA
	defw intro_36_pause
	defw intro_37_wait_clear
	defw intro_38_frames
	defw intro_39_wait
	defw intro_3a_fade_out
	defw intro_3b_reload
	defw intro_3c_fade_up
	defw intro_3d_final
	defw intro_3e_fade_white
	defw intro_3f_fade_back
	defw intro_40_wait_be8
	defw intro_41_end
; 808Fh. Step 01h. Calls stub_99 and pal_clear, sets the palette at E900h, draws the list at 92B8h with list_lmmm, and sets the delay to 0.
intro_01_init:
	call stub_99
	call pal_clear
	ld hl,unpack_buf
	call set_colors
	ld hl,intro_lmmm_list
	call list_lmmm
	ld de,00000h
	jp step_set_delay
; 80A7h. Step 02h. Counts the delay down. Raises E900h towards pal_fade_a every 8 ticks. While it differs it returns. Then it sets the delay to 100h.
intro_02_fade_up:
	call delay_tick
	ld de,pal_fade_a
	call pal_step_up_8
	ret nz
	ld de,00100h
	jp step_set_delay
; 80B7h. Step 03h. Waits for the delay, then goes to the next step.
intro_03_wait:
	call delay_tick
	ret nz
	jp step_next
; 80BEh. Step 04h. Dims the VRAM palette with fade_vram_step. When it is black it blanks the screen, clears E900h, copies a 30h by 40h block from 8068h to A040h, clears intro_count and intro_count_b and goes to the next step.
intro_04_fade_out:
	call fade_vram_step
	ret nz
	call blank_on
	call pal_clear
	ld hl,unpack_buf
	call set_colors
	ld hl,08068h
	ld de,0a040h
	ld bc,03040h
	call blit_p1
	xor a
	ld (intro_count),a
	ld (intro_count_b),a
	jp step_next
; 80E4h. Step 05h. Adds 1 to intro_count, calls fx_put and the delay, and raises E900h towards pal_fade_a. Then it sets the delay to 40h.
intro_05_fade_pic:
	ld hl,intro_count
	inc (hl)
	call fx_put
	call delay_tick
	ld de,pal_fade_a
	call pal_step_up_8
	ret nz
	ld de,00040h
	jp step_set_delay
; 80FBh. Step 06h. Adds 1 to intro_count, calls fx_put and the delay. At 0 it goes to the next step.
intro_06_hold_pic:
	ld hl,intro_count
	inc (hl)
	call fx_put
	call delay_tick
	ret nz
	jp step_next
; 8109h. Step 07h. Adds 1 to intro_count, calls fx_put and blit_pic_a. Every 8 ticks intro_count_b steps by 4 and wraps at 18h. Runs text_run with message 0.
intro_07_talk0:
	ld hl,intro_count
	inc (hl)
	call fx_put
	call blit_pic_a
	ld a,(intro_count)
	and 007h
	jr nz,intro_07_talk0_skip2
	ld hl,intro_count_b
	ld a,(hl)
	add a,004h
	cp 018h
	jr c,intro_07_talk0_skip
	xor a
intro_07_talk0_skip:
	ld (hl),a
intro_07_talk0_skip2:
	xor a
	jp text_run
; 812Ah. Step 08h. Clears the sprites, blanks the screen, sets intro_count_b to 38h, draws a rect at 6C44h (H,L 0E3Eh, colour 6) and sets the delay to 100h.
intro_08_frame_a:
	call clear_sprites
	call blank_on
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
; 8150h. Step 09h. Calls reveal_a. When intro_count_b is 0 it puts the 5 sprites of spr_msg1_a, fills 50h bytes at DA00h with 7, clears intro_count and goes to the next step.
intro_09_reveal_1:
	call reveal_a
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,005h
	ld hl,spr_msg1_a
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
; 8177h. Step 0Ah. Adds 1 to intro_count. While bit 3 is set it puts spr_msg1_a or spr_msg1_b (bits 4 and 5 pick), otherwise it hides the 5 sprites. Runs text_run with message 1.
intro_0a_talk1:
	ld de,sprite_attr
	ld b,005h
	ld hl,intro_count
	inc (hl)
	bit 3,(hl)
	jr z,a_01j
	ld a,(hl)
	and 030h
	ld hl,spr_msg1_a
	jr nz,intro_0a_talk1_skip
	ld hl,spr_msg1_b
intro_0a_talk1_skip:
	call sprites_put
	jr a_01j_skip
; 8194h. Calls 8B88h with A of 1 and jumps to 8E2Fh.
a_01j:
	call sprites_hide
a_01j_skip:
	ld a,001h
	jp text_run
; 819Ch. Step 0Bh. Clears the sprites, blanks the screen, copies a 38h by 30h block from 8038h to 2050h, clears intro_count, calls bars_init and goes to the next step.
intro_0b_setup_2:
	call clear_sprites
	call blank_on
	ld hl,08038h
	ld de,02050h
	ld bc,03830h
	call blit_p1
	xor a
	ld (intro_count),a
	call bars_init
	jp step_next
; 81B8h. Step 0Ch. Adds 1 to intro_count and calls bars_step. Runs text_run with message 2.
intro_0c_talk2:
	ld hl,intro_count
	inc (hl)
	call bars_step
	ld a,002h
	jp text_run
; 81C4h. Step 0Dh. Blanks the screen, draws a rect at 6C44h (H,L 8646h, colour 6), sets intro_count_b to 28h and goes to the next step.
intro_0d_frame_b:
	call blank_on
	ld hl,08646h
	ld de,06c44h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (intro_count_b),a
	jp step_next
; 81DBh. Step 0Eh. Calls reveal_c. When intro_count_b is 0 it puts the 5 sprites of spr_msg3_a, fills 50h bytes at DA00h with 7, clears intro_count and goes to the next step.
intro_0e_reveal_3:
	call reveal_c
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,005h
	ld de,sprite_attr
	ld hl,spr_msg3_a
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0004fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 8202h. Step 0Fh. Adds 1 to intro_count and calls pic_anim_a. While bit 3 is set it puts spr_msg3_a or spr_msg3_b, otherwise it hides the 5 sprites. Runs text_run with message 3.
intro_0f_talk3:
	ld hl,intro_count
	inc (hl)
	call pic_anim_a
	ld de,sprite_attr
	ld b,005h
	ld hl,intro_count
	bit 3,(hl)
	jr z,a_03j
	ld a,(hl)
	and 030h
	ld hl,spr_msg3_a
	jr nz,intro_0f_talk3_skip
	ld hl,spr_msg3_b
intro_0f_talk3_skip:
	call sprites_put
	jr a_03j_skip
; 8225h. Calls 8B88h with A of 3 and jumps to 8E2Fh.
a_03j:
	call sprites_hide
a_03j_skip:
	ld a,003h
	jp text_run
; 822Dh. Step 10h. Clears the sprites, blanks the screen, draws a rect at 6444h (H,L 0E3Eh, colour 6), sets intro_count_b to 20h and goes to the next step.
intro_10_frame_c:
	call clear_sprites
	call blank_on
	ld hl,00e3eh
	ld de,06444h
	ld c,006h
	xor a
	call rect
	ld a,020h
	ld (intro_count_b),a
	jp step_next
; 8247h. Step 11h. Calls reveal_b. When intro_count_b is 0 it puts the 5 sprites of spr_msg4_a, fills 50h bytes at DA00h with 7, clears intro_count and goes to the next step.
intro_11_reveal_4:
	call reveal_b
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,005h
	ld de,sprite_attr
	ld hl,spr_msg4_a
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0004fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 826Eh. Step 12h. Adds 1 to intro_count and calls pic_anim_b. While bit 3 is set it puts spr_msg4_a or spr_msg4_b, otherwise it hides the 5 sprites. Runs text_run with message 4.
intro_12_talk4:
	ld hl,intro_count
	inc (hl)
	call pic_anim_b
	ld de,sprite_attr
	ld b,005h
	ld hl,intro_count
	bit 3,(hl)
	jr z,a_04j
	ld a,(hl)
	and 030h
	ld hl,spr_msg4_a
	jr nz,intro_12_talk4_skip
	ld hl,spr_msg4_b
intro_12_talk4_skip:
	call sprites_put
	jr a_04j_skip
; 8291h. Calls 8B88h with A of 4 and jumps to 8E2Fh.
a_04j:
	call sprites_hide
a_04j_skip:
	ld a,004h
	jp text_run
; 8299h. Step 13h. Clears the sprites, calls pose_load with 0 and sets the delay to 20h.
intro_13_pose_0:
	call clear_sprites
	xor a
	call pose_load
	ld de,00020h
	jp step_set_delay
; 82A6h. Step 14h. Waits for the delay, then goes to the next step.
intro_14_wait:
	call delay_tick
	ret nz
	jp step_next
; 82ADh. Step 15h. Calls pose_move with 0. When intro_count is 0 it sets the delay to 20h.
intro_15_pose_0_move:
	xor a
	call pose_move
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 82BCh. Step 16h. Waits for the delay. Blanks the screen, clears the sprites and the scroll, sets colour 0Eh, puts the 2 sprites of spr_frame_d, calls frame_draw, copies a 30h by 30h block with lmmm, clears intro_count and sets the delay to 80h.
intro_16_frame_d:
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
	ld hl,spr_frame_d
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	ld hl,00e3eh
	call frame_draw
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
; 830Ah. Step 17h. Adds 1 to intro_count. While bit 3 is clear it puts spr_frame_d, otherwise it hides the 2 sprites. When the delay ends it clears the sprites, calls pose_load with 1 and sets the delay to 20h.
intro_17_blink_2:
	ld hl,intro_count
	inc (hl)
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	bit 3,(hl)
	jr nz,c_88a
	ld hl,spr_frame_d
	call sprites_put
	jr c_88a_skip
; 8322h. Calls 8B88h. Returns when 87F5h is NZ.
c_88a:
	call sprites_hide
c_88a_skip:
	call delay_tick
	ret nz
	call clear_sprites
	ld a,001h
	call pose_load
	ld de,00020h
	jp step_set_delay
; 8337h. Step 18h. Waits for the delay, then goes to the next step.
intro_18_wait:
	call delay_tick
	ret nz
	jp step_next
; 833Eh. Step 19h. Calls pose_move with 1. When intro_count is 0 it sets the delay to 20h.
intro_19_pose_1_move:
	ld a,001h
	call pose_move
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 834Eh. Step 1Ah. Waits for the delay. Clears the sprites, copies a block with lmmm_1050 from C0C0h, puts the 2 sprites of spr_msg5, clears intro_count and goes to the next step.
intro_1a_pic_5:
	call delay_tick
	ret nz
	call clear_sprites
	ld hl,0c0c0h
	call lmmm_1050
	ld b,002h
	ld de,sprite_attr
	ld hl,spr_msg5
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 837Ah. Step 1Bh. intro_count counts up and wraps at 60h. Calls pic_anim_c. While bit 3 is clear it puts spr_msg5, otherwise it hides the 2 sprites. Runs text_run with message 5.
intro_1b_talk5:
	ld hl,intro_count
	inc (hl)
	ld a,(hl)
	cp 060h
	jr nz,intro_1b_talk5_skip
	ld (hl),000h
intro_1b_talk5_skip:
	call pic_anim_c
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	bit 3,(hl)
	jr nz,a_05j
	ld hl,spr_msg5
	call sprites_put
	jr a_05j_skip
; 839Ch. Calls 8B88h with A of 5 and jumps to 8E2Fh.
a_05j:
	call sprites_hide
a_05j_skip:
	ld a,005h
	jp text_run
; 83A4h. Step 1Ch. Calls pose_load with 2 and sets the delay to 20h.
intro_1c_pose_2:
	ld a,002h
	call pose_load
	ld de,00020h
	jp step_set_delay
; 83AFh. Step 1Dh. Waits for the delay, then goes to the next step.
intro_1d_wait:
	call delay_tick
	ret nz
	jp step_next
; 83B6h. Step 1Eh. Calls pose_move with 2. When intro_count is 0 it sets the delay to 20h.
intro_1e_pose_2_move:
	ld a,002h
	call pose_move
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 83C6h. Step 1Fh. Waits for the delay. Blanks the screen, clears the sprites and the scroll, sets the palette pal_msg6, copies a block, calls portrait_far twice, draws a line, puts the 6 sprites of spr_msg6_full, fills 60h bytes at DA00h with 5, clears intro_count and sets the delay to 20h.
intro_1f_frame_e:
	call delay_tick
	ret nz
	call screen_off
	call clear_sprites
	call clear_scroll
	ld hl,pal_msg6
	call set_colors
	ld hl,08000h
	ld de,01050h
	ld bc,05838h
	ld a,001h
	call hmmm
	ld de,01850h
	xor a
	ld b,a
	call portrait_far
	ld de,04050h
	ld a,004h
	ld b,001h
	call portrait_far
	ld hl,01850h
	ld b,048h
	ld c,007h
	ld a,000h
	call line_x
	ld b,006h
	ld de,sprite_attr
	ld hl,spr_msg6_full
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
; 842Ah. Step 20h. Calls sprites_wobble and the delay. At 0 it goes to the next step.
intro_20_wobble_wait:
	call sprites_wobble
	call delay_tick
	ret nz
	jp step_next
; 8434h. Step 21h. Calls the delay and sprites_wobble, then 7B55h. Runs text_run with message 6.
intro_21_talk6:
	call delay_tick
	call sprites_wobble
	call tick_0d
	ld a,006h
	jp text_run
; 8442h. Step 22h. Clears the sprites, blanks the screen, calls clr_0d with 0 and 1, sets the palette pal_msg7, draws a rect at 6C44h (H,L 8646h, colour 6), sets intro_count_b to 28h and goes to the next step.
intro_22_frame_f:
	call clear_sprites
	call blank_on
	xor a
	call clr_0d
	ld a,001h
	call clr_0d
	ld hl,pal_msg7
	call set_colors
	ld hl,08646h
	ld de,06c44h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (intro_count_b),a
	jp step_next
; 846Bh. Step 23h. Calls reveal_d. When intro_count_b is 0 it puts the 2 sprites of spr_msg7_a, fills 20h bytes at DA00h with 7, clears intro_count and goes to the next step.
intro_23_reveal_7:
	call reveal_d
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,002h
	ld de,sprite_attr
	ld hl,spr_msg7_a
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 8492h. Step 24h. Adds 1 to intro_count. While bit 3 is set it puts spr_msg7_a or spr_msg7_b (bits 4 and 5 pick), otherwise it hides the 2 sprites. Runs text_run with message 7.
intro_24_talk7:
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	inc (hl)
	bit 3,(hl)
	jr z,a_07j
	ld a,(hl)
	and 030h
	ld hl,spr_msg7_a
	jr nz,intro_24_talk7_skip
	ld hl,spr_msg7_b
intro_24_talk7_skip:
	call sprites_put
	jr a_07j_skip
; 84AFh. Calls 8B88h with A of 7 and jumps to 8E2Fh.
a_07j:
	call sprites_hide
a_07j_skip:
	ld a,007h
	jp text_run
; 84B7h. Step 25h. Calls pose_load with 3 and sets the delay to 20h.
intro_25_pose_3:
	ld a,003h
	call pose_load
	ld de,00020h
	jp step_set_delay
; 84C2h. Step 26h. Waits for the delay, then goes to the next step.
intro_26_wait:
	call delay_tick
	ret nz
	jp step_next
; 84C9h. Step 27h. Calls pose_move with 3. When intro_count is 0 it sets the delay to 20h.
intro_27_pose_3_move:
	ld a,003h
	call pose_move
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 84D9h. Step 28h. Waits for the delay, then goes to the next step.
intro_28_wait:
	call delay_tick
	ret nz
	jp step_next
; 84E0h. Step 29h. Clears the sprites, blanks the screen, calls frame_draw with HL 8646h, copies a 50h by 40h block with lmmm from A8h,0 to the 9848h position and sets the delay to 20h.
intro_29_frame_g:
	call clear_sprites
	call blank_on
	ld hl,08646h
	call frame_draw
	ld hl,000a8h
	ld de,09848h
	ld bc,05040h
	ld a,0c8h
	call lmmm
	ld de,00020h
	jp step_set_delay
; 8500h. Step 2Ah. Puts the sprite of spr_choice_a, fills 10h bytes at DA00h with 7 and calls the delay. At 0 it clears intro_count and E900h, sets intro_count_c to FFh and goes to the next step.
intro_2a_choose:
	ld b,001h
	ld de,sprite_attr
	ld hl,spr_choice_a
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
; 852Ah. Step 2Bh. While bit 3 of intro_count is clear it puts spr_choice_a, spr_choice_b or spr_choice_c by E900h, otherwise it hides the sprite. Adds 1 to intro_count and calls strip_step. When that ends it puts the 2 sprites of spr_msg8, clears intro_count and goes to the next step.
intro_2b_choose:
	ld de,sprite_attr
	ld b,001h
	ld hl,intro_count
	bit 3,(hl)
	jr nz,up_a9
	ld a,(unpack_buf)
	and a
	ld hl,spr_choice_a
	jr z,intro_2b_choose_skip
	dec a
	ld hl,spr_choice_b
	jr z,intro_2b_choose_skip
	ld hl,spr_choice_c
intro_2b_choose_skip:
	call sprites_put
	jr up_a9_skip
; 854Dh. Calls 8B88h and counts intro_count up.
up_a9:
	call sprites_hide
up_a9_skip:
	ld hl,intro_count
	inc (hl)
	call strip_step
	ret nz
	ld b,002h
	ld de,sprite_attr
	ld hl,spr_msg8
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0001fh
	ld (hl),007h
	ldir
	xor a
	ld (intro_count),a
	jp step_next
; 8577h. Step 2Ch. While bit 3 of intro_count is clear it puts spr_msg8, otherwise it hides the 2 sprites. Counts intro_count down. Runs text_run with message 8.
intro_2c_talk8:
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	bit 3,(hl)
	jr nz,dn_30
	ld hl,spr_msg8
	call sprites_put
	jr dn_30_skip
; 858Bh. Calls 8B88h and counts intro_count down. A is 8.
dn_30:
	call sprites_hide
dn_30_skip:
	ld hl,intro_count
	dec (hl)
	ld a,008h
	jp text_run
; 8597h. Step 2Dh. Clears the sprites, blanks the screen, draws a rect at 6444h (H,L 0E3Eh, colour 6), sets intro_count_b to 28h and goes to the next step.
intro_2d_frame_h:
	call clear_sprites
	call blank_on
	ld hl,00e3eh
	ld de,06444h
	ld c,006h
	xor a
	call rect
	ld a,028h
	ld (intro_count_b),a
	jp step_next
; 85B1h. Step 2Eh. Calls reveal_e. When intro_count_b is 0 it puts the 2 sprites of spr_msg9_a, fills 20h bytes at DA00h with 7, clears intro_count and goes to the next step.
intro_2e_reveal_9:
	call reveal_e
	ld a,(intro_count_b)
	and a
	ret nz
	ld b,002h
	ld hl,spr_msg9_a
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
; 85D8h. Step 2Fh. Adds 1 to intro_count. While bit 3 is set it puts spr_msg9_a or spr_msg9_b (bits 4 and 5 pick), otherwise it hides the 2 sprites. Runs text_run with message 9.
intro_2f_talk9:
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_count
	inc (hl)
	bit 3,(hl)
	jr z,a_09j
	ld a,(hl)
	and 030h
	ld hl,spr_msg9_a
	jr nz,intro_2f_talk9_skip
	ld hl,spr_msg9_b
intro_2f_talk9_skip:
	call sprites_put
	jr a_09j_skip
; 85F5h. Calls 8B88h with A of 9 and jumps to 8E2Fh.
a_09j:
	call sprites_hide
a_09j_skip:
	ld a,009h
	jp text_run
; 85FDh. Step 30h. Clears the sprites, calls pose_load with 4 and sets the delay to 20h.
intro_30_pose_4:
	call clear_sprites
	ld a,004h
	call pose_load
	ld de,00020h
	jp step_set_delay
; 860Bh. Step 31h. Waits for the delay, then goes to the next step.
intro_31_wait:
	call delay_tick
	ret nz
	jp step_next
; 8612h. Step 32h. Calls pose_move with 4. When intro_count is 0 it sets the delay to 20h.
intro_32_pose_4_move:
	ld a,004h
	call pose_move
	ld a,(intro_count)
	and a
	ret nz
	ld de,00020h
	jp step_set_delay
; 8622h. Step 33h. Waits for the delay. Clears the sprites, blanks the screen, calls frame_draw with HL 0E3Eh, copies a 48h by 28h block with lmmm and sets the delay to 20h.
intro_33_frame_i:
	call delay_tick
	ret nz
	call clear_sprites
	call blank_on
	ld hl,00e3eh
	call frame_draw
	ld hl,050a8h
	ld de,02848h
	ld bc,04828h
	ld a,0c8h
	call lmmm
	ld de,00020h
	jp step_set_delay
; 8646h. Step 34h. Waits for the delay. Copies spr_msgA_0 to DC08h, unpacks col_msgA_0 to DA20h, puts the 2 sprites of spr_msgA_row, fills 20h bytes at DA00h with 7, clears intro_count and sets the delay to 0.
intro_34_faces:
	call delay_tick
	ret nz
	ld bc,00014h
	ld hl,spr_msgA_0
	ld de,sprite_attr+8
	ldir
	ld hl,sprite_color+020h
	ld de,col_msgA_0
	call unpack
	ld b,002h
	ld hl,spr_msgA_row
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
; 8680h. Step 35h. Calls the delay. Every 4 or 8 ticks (the high byte of intro_delay picks) intro_count cycles 0 to 2 and pic_anim_d runs. Puts the matching spr_msgA frame and its col_msgA colours, and the 2 sprites of spr_msgA_row. Runs text_run with message 0Ah.
intro_35_talkA:
	call delay_tick
	ld a,(intro_delay+1)
	cp 0ffh
	ld c,003h
	jr nc,intro_34_faces_skip
	ld c,007h
intro_34_faces_skip:
	ld a,(intro_delay)
	and c
	jr nz,intro_34_faces_skip3
	ld hl,intro_count
	inc (hl)
	ld a,(hl)
	cp 003h
	jr nz,intro_34_faces_skip2
	ld (hl),000h
intro_34_faces_skip2:
	call pic_anim_d
intro_34_faces_skip3:
	ld a,(intro_delay+1)
	cp 0ffh
	jr c,de_08
	ld a,(intro_count)
	ld hl,spr_msgA_0
	ld de,col_msgA_0
	and a
	jr z,intro_34_faces_skip4
	ld hl,spr_msgA_1
	ld de,col_msgA_1
	dec a
	jr z,intro_34_faces_skip4
	ld hl,spr_msgA_2
	ld de,col_msgA_2
intro_34_faces_skip4:
	push de
	ld de,sprite_attr+8
	ld bc,00014h
	ldir
	pop de
	ld hl,sprite_color+020h
	call unpack
	jr de_08_skip
; 86D6h. DE is DC08h and B is 5. Calls 8B88h.
de_08:
	ld de,sprite_attr+8
	ld b,005h
	call sprites_hide
de_08_skip:
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_delay
	bit 3,(hl)
	jr nz,a_0aj
	ld hl,spr_msgA_row
	call sprites_put
	jr a_0aj_skip
; 86F2h. Calls 8B88h with A of 0Ah and jumps to 8E2Fh.
a_0aj:
	call sprites_hide
a_0aj_skip:
	ld a,00ah
	jp text_run
; 86FAh. Step 36h. Clears the sprites, blanks the screen and sets the delay to 40h.
intro_36_pause:
	call clear_sprites
	call blank_on
	ld de,00040h
	jp step_set_delay
; 8706h. Step 37h. Waits for the delay. Clears intro_count and sets the delay to 0.
intro_37_wait_clear:
	call delay_tick
	ret nz
	xor a
	ld (intro_count),a
	ld de,00000h
	jp step_set_delay
; 8714h. Step 38h. Calls the delay. Every 16 ticks: intro_count of 9 sets the delay to 80h and goes to the next step. Otherwise it calls rect_step and blit_step and adds 1 to intro_count.
intro_38_frames:
	call delay_tick
	ld a,(intro_delay)
	and 00fh
	ret nz
	ld hl,intro_count
	ld a,(hl)
	cp 009h
	ld de,00080h
	jp z,step_set_delay
	call rect_step
	call blit_step
	ld hl,intro_count
	inc (hl)
	ret
; 8734h. Step 39h. Waits for the delay, then goes to the next step.
intro_39_wait:
	call delay_tick
	ret nz
	jp step_next
; 873Bh. Step 3Ah. Dims the VRAM palette with fade_vram_step. When it is black it goes to the next step.
intro_3a_fade_out:
	call fade_vram_step
	ret nz
	jp step_next
; 8742h. Step 3Bh. Blanks the screen, clears E900h, sets the palette, calls copy_pic_a and goes to the next step.
intro_3b_reload:
	call blank_on
	call pal_clear
	ld hl,unpack_buf
	call set_colors
	call copy_pic_a
	jp step_next
; 8754h. Step 3Ch. Calls the delay and raises E900h towards pal_fade_b every 8 ticks. While it differs it returns. Then it puts the 12 sprites of spr_final_a, fills C0h bytes at DA00h with 7, clears intro_count and sets the delay to FFh.
intro_3c_fade_up:
	call delay_tick
	ld de,pal_fade_b
	call pal_step_up_8
	ret nz
	ld b,00ch
	ld hl,spr_final_a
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
; 8780h. Step 3Dh. While the low byte of intro_delay is 40h or more and bit 3 of intro_count is set, it puts spr_final_a or spr_final_b (bits 4 and 5 pick); otherwise it hides the 12 sprites. Calls the delay. At 0 it calls pal_load_init and goes to the next step.
intro_3d_final:
	ld de,sprite_attr
	ld b,00ch
	ld a,(intro_delay)
	cp 040h
	jr c,c_f0
	ld hl,intro_count
	inc (hl)
	bit 3,(hl)
	jr z,c_f0
	ld a,(hl)
	and 030h
	ld hl,spr_final_a
	jr nz,intro_3d_final_skip
	ld hl,spr_final_b
intro_3d_final_skip:
	call sprites_put
	jr c_f0_skip
; 87A4h. Calls 8B88h. Returns when 87F5h is NZ.
c_f0:
	call sprites_hide
c_f0_skip:
	call delay_tick
	ret nz
	call pal_load_init
	jp step_next
; 87B1h. Step 3Eh. Only when bit 0 of tick is clear: raises E900h towards pal_white. When it matches it clears the sprites, calls rows_8098 and goes to the next step.
intro_3e_fade_white:
	ld a,(tick)
	and 001h
	ret nz
	ld de,pal_white
	call pal_step_up
	ret nz
	call clear_sprites
	call rows_8098
	jp step_next
; 87C7h. Step 3Fh. Only when the low 3 bits of tick are 0: lowers E900h towards pal_fade_d. When it matches it sets the delay to 100h.
intro_3f_fade_back:
	ld a,(tick)
	and 007h
	ret nz
	ld de,pal_fade_d
	ld a,001h
	call pal_step
	ret nz
	ld de,00100h
	jp step_set_delay
; 87DCh. Step 40h. Waits for the delay, calls stub_f6 and goes to the next step.
intro_40_wait_be8:
	call delay_tick
	ret nz
	call stub_f6
	jp step_next
; 87E6h. Step 41h. Only when the low 2 bits of tick are 0: calls fade_vram_step. When it is black it clears intro_step.
intro_41_end:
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
; 8801h. HL is B8h and intro_count_b plus 38h, DE is C870h and BC is 1010h. Falls into blit_p1.
blit_pic_a:
	ld a,(intro_count_b)
	add a,038h
	ld l,a
	ld h,0b8h
	ld de,0c870h
	ld bc,01010h
; 880Fh. Copies a block on page 1 (hmmm with A of 1).
blit_p1:
	ld a,001h
	jp hmmm
; 8814h. A word of anim_src_a picked by (intro_count and 78h) / 8 is the source. Copies a block to C85Fh with blit_p1 (BC is 2028h).
pic_anim_a:
	ld a,(intro_count)
	and 078h
	rra
	rra
	rra
	ld hl,anim_src_a
	call lookup_word
	ld de,0c85fh
	ld bc,02028h
	jr blit_p1
; 882Ah. Sixteen words picked by (intro_count and 78h) / 8: the (X, Y) source of the copy in pic_anim_a.
anim_src_a:
	defw 0e048h,0e048h,0e048h,0e048h,0e048h,0e048h,0e048h,0e070h
	defw 0c070h,0c070h,0c070h,0c070h,0c070h,0c070h,0c070h,0e070h
; 884Ah. A word of anim_src_b picked by (intro_count and 70h) / 16 is the source. Copies a block to 2850h with blit_p1 (BC is 2020h).
pic_anim_b:
	ld a,(intro_count)
pic_anim_b_skip:
	and 070h
pic_anim_b_skip2:
	rra
	rra
	rra
	rra
	ld hl,anim_src_b
	call lookup_word
	ld de,02850h
	ld bc,02020h
	jr blit_p1
; 8861h. Eight words picked by (intro_count and 70h) / 16: the (X, Y) source of the copy in pic_anim_b.
anim_src_b:
	defw 01820h,01820h,01820h,0e000h,0e020h,0e020h,0e020h,0e000h
; 8871h. A word of anim_src_c picked by (intro_count and 3Ch) / 4 is the source. Falls into lmmm_1050.
pic_anim_c:
	ld a,(intro_count)
	and 03ch
	rra
	rra
	ld hl,anim_src_c
pic_anim_c_skip:
	call lookup_word
; 887Eh. DE is 1050h and BC is 2020h. lmmm with A of C8h.
lmmm_1050:
	ld de,01050h
	ld bc,02020h
	ld a,0c8h
	jp lmmm
; 8889h. Sixteen words picked by (intro_count and 3Ch) / 4: the (X, Y) source of the copy in pic_anim_c.
anim_src_c:
	defw 0c0c0h,0c0e0h,0e0c0h,0e0e0h,0e0c0h,0c0e0h,0c0c0h,0c0c0h
	defw 0c0c0h,0c0c0h,0c0c0h,0c0c0h,0c0c0h,0c0c0h,0c0c0h,0c0c0h
; 88A9h. Every 8 ticks of intro_count it adds 1 to intro_count_c and reads the frame from strip_seq (FFh ends and returns Z). Frames 5, 6 and 8 add 1 to E900h. Looks up the 6-byte record in strip_recs and calls strip_blit.
strip_step:
	ld a,(intro_count)
	and 007h
	ret nz
	ld hl,intro_count_c
	inc (hl)
	ld a,(hl)
	ld hl,strip_seq
	call add_hl_a
	ld a,(hl)
	cp 0ffh
	ret z
	cp 005h
	call z,inc_e900
	cp 006h
	call z,inc_e900
	cp 008h
	call z,inc_e900
	add a,a
	add a,a
	ld c,a
	add a,a
	add a,c
	ld hl,strip_recs
	call add_hl_a
	call strip_blit
; 88DBh. A record with a first byte of 0 skips 6 bytes. Otherwise it does a hmmm on page 3 with C, B, E, D and HL read from the record. Returns NZ.
strip_blit:
	ld a,(hl)
	and a
	jr z,add_6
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
; 88F6h. Adds 6 to HL. A is 1.
add_6:
	ld a,006h
	call add_hl_a
	xor a
	inc a
	ret
; 88FEh. Adds 1 to the byte at E900h.
inc_e900:
	ld hl,unpack_buf
	inc (hl)
	ret
; 8903h. Frame numbers for strip_step, read one per step. FFh ends.
strip_seq:
	defb 000h,001h,002h,003h,004h,004h,004h,005h,000h,001h,002h
	defb 003h,004h,005h,006h,000h,001h,002h,007h,008h,0ffh
; 8918h. Eighteen 6-byte records for strip_blit: C, B, E, D, L, H of a hmmm on page 3. A first byte of 0 is an empty record.
strip_recs:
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
; 8984h. A word of anim_src_d picked by intro_count is the source. hmmm on page 3 to 2850h with BC of 3018h.
pic_anim_d:
	ld a,(intro_count)
	ld hl,anim_src_d
	call lookup_word
	ld de,02850h
	ld bc,03018h
	ld a,003h
	jp hmmm
; 8998h. Three words picked by intro_count: the (X, Y) source of the copy in pic_anim_d.
anim_src_d:
	defw 050b0h,000e8h,098a8h
; 899Eh. intro_count_b of 0 returns. Otherwise subtracts 1 from it and copies a block with blit_p1 whose position and size follow intro_count_b.
reveal_a:
	ld hl,intro_count_b
	ld a,(hl)
	and a
	ret z
	dec (hl)
reveal_a_skip:
	sub 038h
	neg
	ld b,a
	ld a,040h
	sub b
	jr nc,reveal_a_skip2
	xor a
reveal_a_skip2:
	ld h,a
	ld l,068h
	ld de,01040h
	ld a,040h
reveal_a_skip3:
	add a,b
	cp 068h
	jr c,reveal_a_skip4
	ld a,068h
reveal_a_skip4:
	ld b,a
	ld c,040h
	jp blit_p1
; 89C5h. intro_count_b of 0 returns. Otherwise subtracts 1 from it and copies a block with blit_p1 whose rows follow intro_count_b.
reveal_b:
	ld hl,intro_count_b
	ld a,(hl)
	and a
	ret z
	dec (hl)
	ld h,a
reveal_b_skip:
	ld l,010h
	ld de,01040h
	ld bc,06040h
	jp blit_p1
; 89D8h. intro_count_b of 0 returns. Otherwise subtracts 1 from it and copies a block with blit_p1 whose position follows intro_count_b.
reveal_c:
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
	jr nc,reveal_c_skip
	xor a
reveal_c_skip:
	ld l,a
	ld h,018h
	ld de,08848h
	ld bc,06840h
	jp blit_p1
; 89F6h. intro_count_b of 0 returns. Otherwise subtracts 1 from it and copies a block to B048h with blit_p1.
reveal_d:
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
	jr nc,reveal_d_skip
	xor a
reveal_d_skip:
	ld l,a
	ld h,000h
	ld de,0b048h
	ld bc,04040h
	jp blit_p1
; 8A14h. intro_count_b of 0 returns. Otherwise subtracts 1 from it and copies a block with blit_p1 whose position follows intro_count_b.
reveal_e:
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
	jp blit_p1
; 8A2Dh. hmmm on page 1 from 0,0 to 4010h with BC of 80A8h.
copy_pic_a:
	ld hl,00000h
	ld de,04010h
	ld bc,080a8h
	ld a,001h
	jp hmmm
; 8A3Bh. Copies 14h pairs from bars_init_tab to E900h.
bars_init:
	ld de,bars_init_tab
	ld hl,unpack_buf
	ld b,014h
bars_init_loop:
	ld a,(de)
	ld (hl),a
	inc hl
	inc de
	ld a,(de)
	ld (hl),a
	inc de
	inc hl
	djnz bars_init_loop
	ret
; 8A4Eh. Steps 14h (state, length) pairs at E900h. Then draws 10 bars on each side with hmmv.
bars_step:
	ld hl,unpack_buf
	push hl
	ld b,00ah
bars_step_loop:
	ld a,(hl)
	inc hl
	dec a
	jr z,bars_step_skip
	dec (hl)
	ld a,(hl)
	cp 001h
	jr nz,bars_step_skip2
	dec hl
	ld (hl),001h
	inc hl
	ld (hl),003h
	jr bars_step_skip2
bars_step_skip:
	inc (hl)
	ld a,(hl)
	cp 00fh
	jr nz,bars_step_skip2
	dec hl
	ld (hl),000h
	inc hl
	ld (hl),00dh
bars_step_skip2:
	inc hl
	djnz bars_step_loop
	ld b,00ah
bars_step_loop2:
	ld a,(hl)
	inc hl
	dec a
	jr z,bars_step_skip3
	dec (hl)
	ld a,(hl)
	cp 001h
	jr nz,bars_step_skip4
	dec hl
	ld (hl),001h
	inc hl
	ld (hl),003h
	jr bars_step_skip4
bars_step_skip3:
	inc (hl)
	ld a,(hl)
	cp 016h
	jr nz,bars_step_skip4
	dec hl
	ld (hl),000h
	inc hl
	ld (hl),014h
bars_step_skip4:
	inc hl
	djnz bars_step_loop2
	pop de
	inc de
	ld hl,04064h
	ld b,00ah
bars_step_loop3:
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
	djnz bars_step_loop3
	ld hl,02664h
	ld b,00ah
bars_step_loop4:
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
	djnz bars_step_loop4
	ret
; 8B00h. Fourteen hex pairs (state, length) that bars_init copies to E900h.
bars_init_tab:
	defb 001h,004h,001h,002h,001h,006h,001h,008h,001h,00ah
	defb 001h,008h,001h,002h,001h,006h,001h,004h,001h,006h
	defb 001h,00ch,001h,00ah,001h,010h,001h,00ch,001h,014h
	defb 001h,006h,001h,00ch,001h,008h,001h,006h,001h,008h
; 8B28h. Picks a 12-byte frame of fx_frames by (intro_count and 18h) / 8, puts its 4 sprites at DC00h and unpacks fx_colors to DA00h.
fx_put:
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
	ld hl,fx_frames
	call add_hl_a
	ld de,sprite_attr
	ld bc,004ffh
fx_put_loop:
	ldi
	ldi
	ldi
	inc de
	djnz fx_put_loop
	ld hl,sprite_color
	ld de,fx_colors
	jp unpack
; 8B53h. Four frames of 12 bytes: 4 sprites of (Y, X, pattern) for fx_put.
fx_frames:
	defb 04fh,0bdh,048h,05ah,0b2h,048h,065h,0c4h,078h,06dh,0a9h,07ch
	defb 052h,0aeh,04ch,058h,0c3h,050h,065h,0c6h,070h,06ah,0b5h,074h
	defb 04ch,0afh,054h,05eh,0c2h,058h,064h,0c2h,068h,06ah,0bdh,06ch
	defb 04bh,0b5h,060h,05eh,0bbh,05ch,064h,0c2h,064h,0e0h,000h,000h
; 8B83h. Unpack stream that fx_put expands to DA00h.
fx_colors:
	defb 010h,004h,030h,003h,000h
; 8B88h. Writes E0h to the Y of B sprite attributes at DE (4-byte stride).
sprites_hide:
	ld a,0e0h
sprites_hide_loop:
	ld (de),a
	inc de
	inc de
sprites_hide_skip:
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
; 8B9Eh. Five sprites of (Y, X, pattern) for sprites_put. Message 1, first frame.
spr_msg1_a:
	defb 03fh,048h,0a4h
	defb 03fh,058h,0a8h
	defb 057h,068h,094h
	defb 067h,058h,098h
	defb 067h,068h,09ch
; 8BADh. Five sprites of (Y, X, pattern) for sprites_put. Message 1, second frame.
spr_msg1_b:
	defb 048h,018h,08ch
	defb 047h,050h,090h
	defb 05fh,028h,0a0h
	defb 0e0h,000h,000h
	defb 0e0h,000h,000h
; 8BBCh. Five sprites of (Y, X, pattern) for sprites_put. Message 3, first frame.
spr_msg3_a:
	defb 047h,0d0h,0a4h
	defb 047h,0e0h,0a8h
	defb 0e0h,000h,000h
	defb 0e0h,000h,000h
	defb 0e0h,000h,000h
; 8BCBh. Five sprites of (Y, X, pattern) for sprites_put. Message 3, second frame.
spr_msg3_b:
	defb 047h,0b0h,0a4h
	defb 047h,0c0h,0a8h
	defb 06fh,090h,0a0h
	defb 067h,0b0h,08ch
	defb 067h,0e0h,0a0h
; 8BDAh. Five sprites of (Y, X, pattern) for sprites_put. Message 4, first frame.
spr_msg4_a:
	defb 04fh,028h,08ch
	defb 05fh,020h,090h
	defb 05fh,030h,094h
	defb 06fh,020h,098h
	defb 06fh,030h,09ch
; 8BE9h. Five sprites of (Y, X, pattern) for sprites_put. Message 4, second frame.
spr_msg4_b:
	defb 071h,00fh,034h
	defb 047h,050h,0a4h
	defb 047h,060h,0a8h
	defb 067h,050h,08ch
	defb 0e0h,000h,000h
; 8BF8h. Two sprites of (Y, X, pattern) for sprites_put. Message 9, first frame.
spr_msg9_a:
	defb 04fh,040h,0a4h
	defb 04fh,050h,0a8h
; 8BFEh. Two sprites of (Y, X, pattern) for sprites_put. Message 9, second frame.
spr_msg9_b:
	defb 057h,010h,08ch
	defb 05fh,048h,090h
; 8C04h. Five sprite attributes of (Y, X, pattern, colour) that intro_34_faces copies to DC08h. Message 0Ah, frame 0.
spr_msgA_0:
	defb 04dh,01ah,000h,000h
	defb 04bh,020h,004h,000h
	defb 04dh,020h,008h,000h
	defb 070h,061h,010h,000h
	defb 070h,061h,014h,000h
; 8C18h. Five sprite attributes of (Y, X, pattern, colour). Message 0Ah, frame 1.
spr_msgA_1:
	defb 04dh,01dh,00ch,000h
	defb 074h,05fh,018h,000h
	defb 074h,05fh,01ch,000h
	defb 0e0h,000h,000h,000h
	defb 0e0h,000h,000h,000h
; 8C2Ch. Five sprite attributes of (Y, X, pattern, colour). Message 0Ah, frame 2.
spr_msgA_2:
	defb 07ah,05dh,020h,000h
	defb 07ah,05dh,024h,000h
	defb 0e0h,000h,000h,000h
	defb 0e0h,000h,000h,000h
	defb 0e0h,000h,000h,000h
; 8C40h. Two sprites of (Y, X, pattern) for intro_16_frame_d and intro_17_blink_2.
spr_frame_d:
	defb 057h,030h,08ch
	defb 04fh,048h,0a8h
; 8C46h. One sprite of (Y, X, pattern). intro_2a_choose and intro_2b_choose pick one of three by E900h.
spr_choice_a:
	defb 066h,090h,08ch
; 8C49h. One sprite of (Y, X, pattern). See spr_choice_a.
spr_choice_b:
	defb 05ch,090h,08ch
; 8C4Ch. One sprite of (Y, X, pattern). See spr_choice_a.
spr_choice_c:
	defb 050h,090h,08ch
; 8C4Fh. Two sprites of (Y, X, pattern) for sprites_put. Message 0Ah, static part.
spr_msgA_row:
	defb 066h,010h,030h
	defb 076h,010h,034h
; 8C55h. Two sprites of (Y, X, pattern) for sprites_put. Message 7, first frame.
spr_msg7_a:
	defb 04fh,0c0h,0a0h
	defb 0e0h,000h,000h
; 8C5Bh. Two sprites of (Y, X, pattern) for sprites_put. Message 7, second frame.
spr_msg7_b:
	defb 069h,087h,030h
	defb 079h,087h,034h
; 8C61h. Two sprites of (Y, X, pattern) for sprites_put. Message 5.
spr_msg5:
	defb 066h,065h,030h
	defb 076h,065h,034h
; 8C67h. Two sprites of (Y, X, pattern) for sprites_put. Message 8.
spr_msg8:
	defb 06dh,0ddh,030h
	defb 07dh,0ddh,034h
; 8C6Dh. Twelve sprites of (Y, X, pattern) for sprites_put. intro_3c_fade_up and intro_3d_final, first frame.
spr_final_a:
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
; 8C91h. Twelve sprites of (Y, X, pattern) for sprites_put. intro_3d_final, second frame.
spr_final_b:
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
; 8CB5h. Unpack stream for the colours of spr_msgA_0.
col_msgA_0:
	defb 020h,00bh,010h,007h,010h,00bh,010h,047h,000h
; 8CBEh. Unpack stream for the colours of spr_msgA_1.
col_msgA_1:
	defb 020h,00bh,010h,047h,000h
; 8CC3h. Unpack stream for the colours of spr_msgA_2.
col_msgA_2:
	defb 010h,00bh,010h,047h,000h
; 8CC8h. Six sprites of (Y, X, pattern) for sprites_put. Message 6. sprites_wobble puts the first 2 of them.
spr_msg6_full:
	defb 052h,03bh,030h
	defb 060h,03bh,034h
	defb 048h,048h,038h
	defb 046h,054h,03ch
	defb 055h,048h,040h
	defb 055h,054h,044h
; 8CDAh. Two sprites of (Y, X, pattern) that sprites_wobble puts when bit 2 of intro_delay is clear.
spr_msg6_alt:
	defb 077h,010h,034h
	defb 0e0h,000h,000h
; 8CE0h. A indexes pose_ptrs. Clears intro_count_b, loads intro_count from the first byte of the pose, puts its 10 sprites at DC00h and fills A0h bytes at DA00h with 7.
pose_load:
	ld hl,pose_ptrs
	call lookup_word
	xor a
	ld (intro_count_b),a
	ld a,(hl)
	ld (intro_count),a
	inc hl
	ld de,sprite_attr
	ld b,00ah
pose_load_skip:
	call sprites_put
	ld hl,sprite_color
	ld de,sprite_color+1
	ld bc,0009fh
	ld (hl),007h
	ldir
pose_load_ret:
	ret
; 8D05h. Five words: the pose_sprites record for each pose of pose_load.
pose_ptrs:
	defw pose_sprites,pose_sprites+31,pose_sprites+62,pose_sprites+93,pose_sprites+124
; 8D0Fh. Five poses of 31 bytes: the intro_count start value, then 10 sprites of (Y, X, pattern).
pose_sprites:
	defb 008h,03fh,018h,080h,04fh,018h,080h,05fh,018h,080h,06fh,018h,080h,03fh,058h,080h,04fh,058h,080h,05fh,058h,080h,06fh,058h,080h,03fh,030h,084h,06fh,030h,088h
	defb 008h,04fh,01ch,080h,05fh,01ch,080h,06fh,01ch,080h,07fh,01ch,080h,04fh,05ch,080h,05fh,05ch,080h,06fh,05ch,080h,07fh,05ch,080h,04fh,034h,084h,07fh,034h,088h
	defb 007h,03fh,000h,080h,04fh,000h,080h,05fh,000h,080h,06fh,000h,080h,03fh,040h,080h,04fh,040h,080h,05fh,040h,080h,06fh,040h,080h,03fh,018h,084h,06fh,018h,088h
	defb 008h,03fh,098h,080h,04fh,098h,080h,05fh,098h,080h,06fh,098h,080h,03fh,0e8h,080h,04fh,0e8h,080h,05fh,0e8h,080h,06fh,0e8h,080h,02fh,0b8h,084h,07fh,0b8h,088h
	defb 007h,03fh,019h,080h,04fh,019h,080h,05fh,019h,080h,06fh,019h,080h,03fh,061h,080h,04fh,061h,080h,05fh,061h,080h,06fh,061h,080h,03fh,035h,084h,06fh,035h,088h
; 8DAAh. A is the pose. Counts intro_count_b down and fills DA00h with 7 or 0 by bit 2. Every 20h ticks it counts intro_count down. While that is 4 or more it adds the pose_deltas for A to the 10 sprites.
pose_move:
	ld c,a
	ld hl,intro_count_b
	dec (hl)
	ld a,(hl)
	bit 2,a
	ld a,007h
	jr nz,pose_move_skip
	xor a
pose_move_skip:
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
	ld hl,pose_delta_ptrs
	call lookup_word
	ld de,sprite_attr
	ld b,00ah
pose_move_loop:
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
	jr nz,pose_move_loop
	ret
; 8DEDh. Five words: the pose_deltas list for each pose of pose_move.
pose_delta_ptrs:
	defw pose_deltas,pose_deltas+20,pose_deltas,pose_deltas+36,pose_deltas+20
; 8DF7h. Lists of (dY, dX) pairs that pose_move adds to the 10 pose sprites. The lists overlap.
pose_deltas:
	defb 004h,004h,002h,004h,0feh,004h,0fch,004h,004h,0fch
	defb 002h,0fch,0feh,0fch,0fch,0fch,004h,000h,0fch,000h
	defb 004h,008h,000h,008h,0fch,008h,004h,0f8h,000h,0f8h
	defb 0fch,0f8h,004h,000h,0fch,000h,002h,002h,001h,002h
	defb 0ffh,002h,0feh,002h,002h,0feh,001h,0feh,0ffh,0feh
	defb 0feh,0feh,002h,000h,0feh,000h
; 8E2Fh. A is the message and goes to intro_text_id. Dispatches on intro_substep through jt_8e38.
text_run:
	ld (intro_text_id),a
	ld a,(intro_substep)
	call dispatch_a

jt_8e38_start:
	defw text_init
	defw text_wait
	defw text_row1
	defw text_row2
	defw text_pause
	defw text_done
; 8E44h. Calls text_setup, sets intro_count_c to 40h and goes to the next substep.
text_init:
	call text_setup
	ld a,040h
	jr text_wait_loop
; 8E4Bh. Counts intro_count_c down. At 0 it goes to the next substep.
text_wait:
	ld hl,intro_count_c
	dec (hl)
	ret nz
	xor a
text_wait_loop:
	ld (intro_count_c),a
text_wait_loop2:
	ld hl,intro_substep
	inc (hl)
	ret
; 8E59h. Every 4 ticks it calls text_put1. While that has not reached FFh it returns. Then it clears intro_count_c and goes to the next substep.
text_row1:
	ld hl,intro_count_c
	inc (hl)
	ld a,(hl)
	and 003h
	ret nz
	call text_put1
	ret nz
	xor a
	jp text_wait_loop
; 8E69h. Every 8 ticks it calls text_put2. While that has not reached FFh it returns. Then it clears intro_count_c and goes to the next substep.
text_row2:
	ld hl,intro_count_c
	inc (hl)
	ld a,(hl)
	and 007h
	ret nz
	call text_put2
	ret nz
	xor a
	jp text_wait_loop
; 8E79h. Counts intro_count_c down. At 0 it goes to the next substep.
text_pause:
	ld hl,intro_count_c
	dec (hl)
	ret nz
	jp text_wait_loop2
; 8E81h. Calls clear_a_ret. Then goes to the next step.
text_done:
	call clear_a_ret
	ret c
	jp step_next
; 8E88h. Message intro_text_id picks a word from each of text_pos1, text_ptr1, text_pos2 and text_ptr2 and stores them at intro_text_pos1, intro_text_ptr1, intro_text_pos2 and intro_text_ptr2.
text_setup:
	ld a,(intro_text_id)
	ld hl,text_pos1
	call lookup_word
	ld (intro_text_pos1),hl
	ld a,(intro_text_id)
	ld hl,text_ptr1
	call lookup_word
	ld (intro_text_ptr1),hl
	ld a,(intro_text_id)
	ld hl,text_pos2
	call lookup_word
	ld (intro_text_pos2),hl
	ld a,(intro_text_id)
	ld hl,text_ptr2
	call lookup_word
	ld (intro_text_ptr2),hl
	ret
; 8EB9h. Pages bank 35h. Draws one glyph of row 1 at intro_text_pos1 from the list at intro_text_ptr1 with glyph_blit. FFh ends the list. Restores the 0D window.
text_put1:
	ld de,(intro_text_pos1)
	ld hl,(intro_text_ptr1)
	call page_a000_35
	call glyph_blit
	ld a,(hl)
	inc a
	jp z,page_pair_0d
	inc hl
	ld (intro_text_ptr1),hl
	ld (intro_text_pos1),de
	jp page_pair_0d
; 8ED6h. Pages bank 35h. Draws one glyph pair of row 2 at intro_text_pos2 from the list at intro_text_ptr2 with glyph_blit2. FFh ends the list. Restores the 0D window.
text_put2:
	ld de,(intro_text_pos2)
	ld hl,(intro_text_ptr2)
	call page_a000_35
	call glyph_blit2
	ld a,(hl)
	inc a
	jp z,page_pair_0d
	ld (intro_text_ptr2),hl
	ld (intro_text_pos2),de
	jp page_pair_0d
; 8EF2h. Clears A and returns.
clear_a_ret:
	xor a
	ret
; 8EF4h. Copies one 8 by 8 glyph with hmmm on page 2 to DE. The glyph comes from glyph_src. Steps HL, and adds the byte at HL to D.
glyph_blit:
	push hl
	push de
	call glyph_src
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
; 8F0Ah. The glyph code at HL gives the source in HL: its high 3 bits (times 4, less 40h when intro_step is 21h) are the X and its low 5 bits times 8 are the Y.
glyph_src:
	ld a,(hl)
	and 0e0h
	rra
	rra
	ld d,a
	ld a,(intro_step)
	cp 021h
	ld a,d
	jr nz,glyph_src_skip
	sub 040h
glyph_src_skip:
	ld e,a
	ld a,(hl)
	add a,a
	add a,a
	add a,a
	ld d,a
	ex de,hl
	ret
; 8F22h. Copies two glyphs, the second 8 to the right, with hmmm on page 2. Then steps D by 8 or by the byte with bit 7 set (FFh adds 0).
glyph_blit2:
	push de
	push hl
	push de
	call glyph_src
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
	call glyph_src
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
	jr z,glyph_blit2_skip
	bit 7,a
	ld a,008h
	jr z,glyph_blit2_skip
	ld a,(hl)
	and 07fh
	inc hl
glyph_blit2_skip:
	add a,d
	ld d,a
	ret
; 8F5Eh. Palette records (index, R<<4|B, G) for message 6. FFh ends.
pal_msg6:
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
; 8F83h. Palette of 16 records (index, R<<4|B, G) for message 7. FFh ends.
pal_msg7:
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
; 8FB4h. Eleven words picked by the message: where row 1 starts.
text_pos1:
	defw 02e54h,09d54h,09c54h,02154h,0a054h,09c54h,0a954h,02154h,03154h,09f54h,0a054h
; 8FCAh. Eleven words picked by the message: where row 2 starts.
text_pos2:
	defw 02a68h,09068h,08a68h,00c68h,0a068h,08c68h,08c68h,00c68h,00c68h,08068h,08868h
; 8FE0h. Eleven words picked by the message: the glyph list of row 1 in bank 35h.
text_ptr1:
	defw bank_34_35.glyphs_row1_bf35,bank_34_35.glyphs_row1_bf35,bank_34_35.glyphs_row1_bf53,bank_34_35.glyphs_row1_bf89,bank_34_35.glyphs_row1_bf89,bank_34_35.glyphs_row1_bfa7,bank_34_35.glyphs_row1_bf25,bank_34_35.glyphs_row1_bfdb,bank_34_35.glyphs_row1_bf71,bank_34_35.glyphs_row1_bf0f,bank_34_35.glyphs_row1_bfc7
; 8FF6h. Eleven words picked by the message: the glyph list of row 2 in bank 35h.
text_ptr2:
	defw bank_34_35.glyphs_row2_be12,bank_34_35.glyphs_row2_be27,bank_34_35.glyphs_row2_be42,bank_34_35.glyphs_row2_be5f,bank_34_35.glyphs_row2_bebc,bank_34_35.glyphs_row2_be7c,bank_34_35.glyphs_row2_bdf7,bank_34_35.glyphs_row2_be9a,bank_34_35.glyphs_row2_beeb,bank_34_35.glyphs_row2_becc,bank_34_35.glyphs_row2_bdf7
; 900Ch. Draws a rect at 6848h and then 8 horizontal lines of 68h and 12 vertical lines of 48h, spaced 8 apart from HL, colour 6.
frame_draw:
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
frame_draw_loop:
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
	djnz frame_draw_loop
	pop hl
	ld b,00ch
frame_draw_loop2:
	push bc
	ld a,h
	add a,008h
	ld h,a
	push hl
	ld b,048h
	ld c,006h
frame_draw_skip:
	ld a,000h
	call line_y
	pop hl
	pop bc
	djnz frame_draw_loop2
	ret
; 9046h. The word of rect_pos picked by intro_count is the position. Draws a rect at 4434h, colour 6.
rect_step:
	ld a,(intro_count)
	add a,a
	ld hl,rect_pos
	call add_hl_a
	ld a,(hl)
	inc hl
	ld l,(hl)
	ld h,a
	ld de,04434h
	ld c,006h
	xor a
	jp rect
; 905Dh. Nine (X, Y) pairs that rect_step picks by intro_count.
rect_pos:
	defb 016h,00eh
	defb 05eh,00eh
	defb 0a6h,00eh
	defb 016h,04eh
	defb 05eh,04eh
	defb 0a6h,04eh
	defb 016h,08eh
	defb 05eh,08eh
	defb 0a6h,08eh
; 906Fh. The record of blit_recs picked by intro_count gives E, D, L and H. hmmm on page 1 with BC of 4030h.
blit_step:
	ld a,(intro_count)
	add a,a
	add a,a
	ld hl,blit_recs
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
; 908Ah. Nine 4-byte records that blit_step picks by intro_count: E, D, L, H.
blit_recs:
	defb 010h,018h,000h,000h
	defb 010h,060h,010h,040h
	defb 010h,0a8h,000h,030h
	defb 050h,018h,040h,030h
	defb 050h,060h,030h,008h
	defb 050h,0a8h,040h,040h
	defb 090h,018h,060h,000h
	defb 090h,060h,068h,020h
	defb 090h,0a8h,060h,040h
; 90AEh. Adds the pair of wobble_deltas picked by (intro_delay and E0h) / 16 to 4 sprite attributes at DC08h. Then puts 2 sprites of spr_msg6_full or spr_msg6_alt by bit 2 of intro_delay.
sprites_wobble:
	ld hl,(intro_delay)
	ld a,l
	and 0e0h
	rra
	rra
	rra
	rra
	ld de,wobble_deltas
	call add_de_a
	ld b,004h
	ld hl,sprite_attr+8
sprites_wobble_loop:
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
	djnz sprites_wobble_loop
	ld de,sprite_attr
	ld b,002h
	ld hl,intro_delay
sprites_wobble_skip:
	bit 2,(hl)
	ld hl,spr_msg6_full
	jp nz,sprites_put
	ld hl,spr_msg6_alt
	jp sprites_put
; 90E7h. Eight (dY, dX) pairs that sprites_wobble picks by (intro_delay and E0h) / 16.
wobble_deltas:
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
fade_vram_step_loop:
	push hl
fade_vram_step_skip:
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
	jr nz,fade_vram_step_loop
	ld a,e
	and a
	ret
; 911Ch. The high and low nibbles of E each lose 1 (0 stays). The result is in D.
dim_rb:
	ld a,e
	and 0f0h
	jr z,dim_rb_skip
	sub 010h
dim_rb_skip:
	ld d,a
	ld a,e
	and 00fh
	jr z,dim_rb_skip2
	dec a
dim_rb_skip2:
	or d
	ld d,a
	ret
; 912Dh. The low nibble of E loses 1 (0 stays).
dim_g:
	ld a,e
	and 00fh
	jr z,dim_g_skip
	dec a
dim_g_skip:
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
	jr z,pal_step_skip2
	push af
	ld a,(pal_step_dir)
	and a
	ld b,010h
	jr z,pal_step_skip
	ld b,0f0h
pal_step_skip:
	pop af
	add a,b
pal_step_skip2:
	ld c,a
	ld a,(de)
	and 00fh
	ld b,a
	ld a,(hl)
	and 00fh
	cp b
	jr z,pal_step_skip4
	push af
	ld a,(pal_step_dir)
	and a
	ld b,001h
	jr z,pal_step_skip3
	ld b,0ffh
pal_step_skip3:
	pop af
	add a,b
pal_step_skip4:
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
	jr z,pal_step_skip6
	push af
	ld a,(pal_step_dir)
	and a
	ld b,001h
	jr z,pal_step_skip5
	ld b,0ffh
pal_step_skip5:
	pop af
	add a,b
pal_step_skip6:
	ld (hl),a
	inc hl
	inc hl
	inc de
	pop bc
	djnz pal_step_loop
	pop de
	ld hl,0e901h
	ld b,010h
pal_step_loop2:
	ld a,(de)
	cp (hl)
	jr nz,pal_step_skip7
	inc de
	inc hl
	ld a,(de)
	cp (hl)
	jr nz,pal_step_skip7
	inc hl
	inc hl
	inc de
	djnz pal_step_loop2
pal_step_skip7:
	push af
	ld hl,unpack_buf
	call set_colors
	pop af
	ret
; 91F0h. Clears E900h and fills its 16 records with index and the pairs of pal_init_f. FFh ends.
pal_load_init:
	ld hl,unpack_buf
	ld de,0e901h
	ld bc,00030h
	ld (hl),000h
	ldir
	xor a
	ld b,010h
	ld hl,unpack_buf
	ld de,pal_init_f
pal_load_init_loop:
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
	djnz pal_load_init_loop
	ld (hl),0ffh
	ret
; 9218h. Palette of 16 pairs (R<<4|B, G). The fade in of intro_02_fade_up and intro_05_fade_pic aims at it.
pal_fade_a:
	defb 000h,000h,003h,004h,004h,005h,006h,007h,047h,006h,000h,005h,000h,003h,077h,007h
	defb 012h,002h,006h,000h,070h,000h,070h,007h,070h,003h,044h,004h,033h,003h,000h,000h
; 9238h. Palette of 16 pairs (R<<4|B, G). The fade in of intro_3c_fade_up aims at it.
pal_fade_b:
	defb 000h,000h,003h,004h,004h,005h,006h,007h,047h,006h,000h,005h,000h,003h,077h,007h
	defb 012h,002h,006h,000h,070h,000h,070h,007h,070h,003h,044h,004h,033h,003h,000h,000h
; 9258h. Palette of 16 pairs (R<<4|B, G) that pal_load_init copies to E900h.
pal_init_f:
	defb 000h,000h,011h,001h,060h,004h,030h,002h,000h,000h,000h,000h,067h,007h,000h,000h
	defb 027h,005h,007h,003h,070h,000h,064h,005h,050h,003h,002h,004h,001h,002h,000h,000h
; 9278h. Sixteen pairs of 77h, 07h: every colour white. intro_3e_fade_white aims at it.
pal_white:
	defb 077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h
	defb 077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h,077h,007h
; 9298h. Palette of 16 pairs (R<<4|B, G). intro_3f_fade_back aims at it.
pal_fade_d:
	defb 000h,000h,001h,001h,001h,002h,002h,003h,003h,004h,004h,006h,055h,007h,066h,006h
	defb 044h,004h,000h,006h,070h,000h,070h,007h,060h,004h,060h,003h,030h,002h,000h,000h
; 92B8h. List for list_lmmm that intro_01_init draws. FFh ends.
intro_lmmm_list:
	defb 044h,050h,015h,019h,018h,00bh,017h,013h,0f0h,01ah,01ch,00fh,01dh
	defb 00fh,018h,01eh,01dh,0feh,070h,060h,002h,00ah,00ah,001h,0ffh
; 92D1h. Called by mode 0, step 0 (ca0). Blanks the screen, pages bank 38h in, loads the palette at AE95h, sets VDP register 7 to 0Fh, fills a box with hmmv, draws three glyph_run texts and a glyph list, pages bank 0Eh back and shows the screen. Sets logo_tick to 3Ch, CA13h to 31h and logo_done to 0.
mode0_init:
	call screen_off
	call page_a000_38
	ld hl,bank_38.colors_ae95
	call set_colors
	ld b,00fh
	ld c,007h
	call WRTVDP
	ld hl,02840h
	ld bc,0a848h
	xor a
	ld d,003h
	call hmmv
	ld hl,bank_38.glyphs_aee6
	ld de,00800h
	ld bc,00d01h
	call glyph_run
	ld hl,bank_38.glyphs_af4e
	ld de,07000h
	ld bc,00d02h
	call glyph_run
	ld hl,bank_38.glyphs_afb6
	ld de,bosses
	ld bc,01a03h
	call glyph_run
	ld de,04040h
	ld hl,bank_38.glyph_list_aea5
	call draw_glyph_list
	call page_a000_0e
	call screen_on
	ld hl,logo_tick
	ld (hl),03ch
	inc hl
	ld (hl),031h
	inc hl
	ld (hl),000h
	ret
; 932Fh. Mode 0, step 1. Counts logo_tick down. Bit 0 set returns.
mode0_tick:
	ld hl,logo_tick
	dec (hl)
	ld a,(hl)
	and 001h
	ret nz
	inc hl
	dec (hl)
	jr nz,mode0_box_blit
	ld a,001h
	ld (logo_done),a
	ret
; 9341h. Mode 0. A is 31h minus the byte at HL. B is A8h. A is 3 and it jumps to hmmm.
mode0_box_blit:
	ld a,031h
	sub (hl)
	ld c,a
	ld b,0a8h
	ld hl,02840h
	ld d,h
	ld e,l
	ld a,003h
	jp hmmm
; 9351h. Draws the glyph codes at HL, starting at DE. FFh ends. FEh restores DE, adds the next byte to D and 8 to E, and carries on.
draw_glyph_list:
	push de
draw_glyph_list_loop:
	ld a,(hl)
	inc hl
	ld c,a
	inc a
	jr z,pop_de
	inc a
	jr nz,draw_glyph_list_skip
	pop de
	ld a,(hl)
	inc hl
	add a,d
	ld d,a
	ld a,008h
	add a,e
	ld e,a
	jr draw_glyph_list
draw_glyph_list_skip:
	ld a,c
	call hmmm8_page33
	call step_xy8
	jr draw_glyph_list_loop
; 936Fh. Pops DE and returns.
pop_de:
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
	jr z,fade_out_step_skip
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
fade_out_step_skip:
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
	jr z,fade_out_done_skip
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
fade_out_done_skip:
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
	jr z,fade_in_step_skip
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
fade_in_step_skip:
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
	jr c,approach_red_skip
	ld a,b
approach_red_skip:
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
	jr c,approach_low_skip
	ld a,b
approach_low_skip:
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
	jr z,fade_in_done_skip
	cp (hl)
	ret nz
	inc hl
	inc de
	djnz fade_in_done_loop
fade_in_done_skip:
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
	jr z,fade_white_step_skip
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
fade_white_step_skip:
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
	jr z,fade_white_done_skip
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
fade_white_done_skip:
	xor a
fade_white_done_skip2:
	ld (fade_mode),a
	ret
; 9522h. Pages bank 36h. Draws the lists at BF21h and BF8Bh, then restores the 0D window.
draw_bf21_bf8b:
	call page_a000_36
	ld de,bank_36.color_sets_bea0
	ld hl,bank_36.tile_list_bf21
	call draw_40
	ld de,bank_36.color_sets_bea0
	ld hl,bank_36.tile_list_bf8b
	call draw_60
	jp page_pair_0d
; 953Ah. Pages bank 36h and draws the list at BFCDh, then restores the 0D window.
draw_bfcd:
	call page_a000_36
	ld de,bank_36.color_sets_bea0
	ld hl,bank_36.tile_list_bfcd
	call draw_60
	jp page_pair_0d
; 9549h. Pages bank 36h and unpacks the VRAM header at A188h, then restores the 0D window.
unpack_a188:
	call page_a000_36
	ld de,bank_36.stream_a188
	call unpack_vram_hdr
	jp page_pair_0d
; 9555h. Counts D705h up and dispatches on D701h. This is the mode 7 script. It ends by clearing game_mode, so the game returns to mode 0.
scene_tick:
	ld hl,0d705h
	inc (hl)
	ld a,(0d701h)
	call dispatch_a

jt_955f_start:
	defw scene_start
	defw scene_fade_wait
	defw scene_hold
	defw scroll_up_a
	defw fill_box_wait
	defw scroll_up_b
	defw gray_arm
	defw gray_down
	defw scene_reset
	defw sprites_hold
	defw pair_slide_in
	defw pair_walk
	defw pause_80
	defw pair_hold
	defw strip_setup
	defw strip_frame
	defw strip_fade_start
	defw stage_setup
	defw wait_f0
	defw wait_next
	defw substep_run
	defw fade_wait_clear
	defw text_draw_a
	defw gray_up_a
	defw delay_6
	defw gray_down_b
	defw color7_set
	defw slide_run
	defw white_start
	defw white_wait
	defw scene_end
; 959Dh. Writes VDP register 0 with 06h. Starts a fade to black from scene_pal_a with delay 1, calls stub_f6, and goes to the next step.
scene_start:
	ld bc,00600h
	call WRTVDP
	ld c,001h
	ld hl,scene_pal_a
	call fade_out_begin
	call stub_f6
	jr next_step
; 95B0h. Steps the fade to black with delay 1. While fade_mode is set it returns. Then it loads D713h with 01A4h, blanks the screen, clears pages 2, 1 and 0, clears the sprites and the sprite attribute table, and goes to the next step.
scene_fade_wait:
	ld c,001h
	call fade_out_step
	ld a,(fade_mode)
	or a
	ret nz
	ld hl,001a4h
	ld (0d713h),hl
	call screen_off
	xor a
	ld hl,vram_page
	ld (hl),a
	call show_page
	call clear_pages_210
	call clear_sprites
	call clear_sat
	jr next_step
; 95D6h. Calls event_b4 and counts the word at D713h down. At 0 it blanks the screen, fills pages 0 and 1, sets scene_pal_b, draws the bank 36h lists, sets D703h to 6 and D70Bh to 1, and goes to the next step.
scene_hold:
	call event_b4
	ld hl,(0d713h)
	dec hl
	ld (0d713h),hl
	ld a,h
	or l
	ret nz
	call screen_off
	call fill_pages_01
	ld hl,scene_pal_b
	call set_colors
	call screen_on
	call glyphs_26
	call draw_e014
	call draw_bf21_bf8b
	call unpack_bb4a
	call unpack_a188
	ld hl,0d703h
	ld (hl),006h
	ld hl,0d70bh
	ld (hl),001h
	inc l
	ld (hl),000h
; 960Eh. Adds 1 to D701h.
next_step:
	ld hl,0d701h
	inc (hl)
	ret
; 9613h. The word at D713h equal to 00B4h jumps to 6CB2h.
event_b4:
	ld hl,(0d713h)
	ld de,000b4h
	and a
	sbc hl,de
	jp z,stub_98
	ret
; 9620h. Clears page 2, then falls into clear_pages_10.
clear_pages_210:
	ld a,002h
	call hmmv_00
; 9625h. Clears page 1, then falls into clear_page_0.
clear_pages_10:
	ld a,001h
	call hmmv_00
; 962Ah. Clears page 0 (hmmv_00 with A of 0).
clear_page_0:
	xor a
	jp hmmv_00
; 962Eh. Fills the 80h by 58h box at 40h,40h with 77h on page 0, then falls into fill_page_1.
fill_pages_01:
	xor a
	call fill_page_a
; 9632h. A is 1. Falls into fill_page_a.
fill_page_1:
	ld a,001h
; 9634h. Fills the 80h by 58h box at 40h,40h with 77h on page A.
fill_page_a:
	ld hl,04040h
	ld bc,08058h
	ld d,a
	ld a,077h
	jp hmmv
; 9640h. Calls put_sprites_10, particles_tick and blink_tiles. Every 4 frames it sets the scroll, copies two rows and adds 1 to D706h. At 58h it goes to the next step.
scroll_up_a:
	call put_sprites_10
	call particles_tick
	call blink_tiles
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),004h
	call set_scroll
	call scroll_feed_a
	call scroll_feed_b
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
	cp 058h
	ret c
	ld hl,0d703h
	ld (hl),000h
	jr next_step
; 9668h. Writes VDP register 23 (17h, the display offset) with D706h.
set_scroll:
	call vdp_wait
	ld a,(0d706h)
	ld b,a
	ld c,017h
	jp WRTVDP
; 9674h. Copies a line of the source at 4000h on page 1 to row D706h plus 40h (ymmm).
scroll_feed_a:
	ld a,040h
	ld hl,0d706h
	add a,(hl)
	ld e,a
	ld hl,04000h
	ld d,001h
	ld a,001h
	jp ymmm
; 9685h. Copies a line of the source at 4000h on page 1 to row D706h plus 98h, wrapping the source row at 58h (ymmm).
scroll_feed_b:
	ld hl,0d706h
	ld e,(hl)
	ld a,e
	ld b,e
	cp 058h
	jr c,scroll_feed_b_skip
	sub 058h
	ld b,a
scroll_feed_b_skip:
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
; 96A3h. Calls put_sprites_10, particles_tick and blink_tiles. Every 2 frames it calls fill_page_1 and goes to the next step.
fill_box_wait:
	call put_sprites_10
	call particles_tick
	call blink_tiles
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),002h
	call fill_page_1
	jp next_step
; 96B9h. Calls put_sprites_10, particles_tick and blink_tiles. Every 2 frames it scrolls like scroll_up_a. D706h of 84h calls 6BE8h. At B0h it sets D703h to 40h and goes to the next step.
scroll_up_b:
	call put_sprites_10
	call particles_tick
	call blink_tiles
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),002h
	call set_scroll
	call scroll_feed_a
	call scroll_feed_b
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
	cp 084h
	jp z,stub_f6
	cp 0b0h
	ret c
	ld hl,0d703h
	ld (hl),040h
	jp next_step
; 96E7h. Calls particles_tick. Counts D703h down. Reloads it with 8, sets D706h to 7 and goes to the next step.
gray_arm:
	call particles_tick
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),008h
	ld hl,0d706h
	ld (hl),007h
	jp next_step
; 96F9h. Every 6 frames subtracts 1 from D706h and sets colour 7 to that grey. At 0 it goes to the next step.
gray_down:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d706h
	dec (hl)
	ld a,(hl)
	call z,next_step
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
; 9715h. Blanks the screen, clears page 0, writes VDP register 23 with 0, clears the sprites, sets scene_pal_strip, calls grid_bbd5 and stub_a3, shows the screen, sets D709h to C0h and D703h to 80h, and goes to the next step.
scene_reset:
	call screen_off
	call clear_page_0
	ld b,000h
	ld c,017h
	call WRTVDP
	call clear_sprites
	ld hl,bank_0e.scene_pal_strip
	call set_colors
	call grid_bbd5
	call screen_on
	call stub_a3
	ld a,0c0h
	ld (0d709h),a
	ld hl,0d703h
	ld (hl),080h
	jp next_step
; 9741h. Calls put_pair_static. Counts D703h down. Reloads it with 4 and goes to the next step.
sprites_hold:
	call put_pair_static
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),004h
	jp next_step
; 974Eh. Calls put_pair_move and put_pair_static. Every 4 frames subtracts 1 from D709h. Once it is below 80h it clears D70Ah and goes to the next step.
pair_slide_in:
	call put_pair_move
	call put_pair_static
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),004h
	ld hl,0d709h
	dec (hl)
	ld a,(hl)
	cp 080h
	ret nc
	ld hl,0d70ah
	ld (hl),000h
	jp next_step
; 976Bh. Calls put_pair_walk and put_pair_static. Every 6 frames (12h once D70Ah is 6 or more) it calls walk_frame_next. C below 6 subtracts 1 from D709h. C of 9 or more sets D70Ah to 9 and goes to the next step.
pair_walk:
	call put_pair_walk
	call put_pair_static
	ld hl,0d703h
	dec (hl)
	ret nz
	ld a,(0d70ah)
	cp 006h
	ld a,012h
	jr nc,pair_walk_skip
	ld a,006h
pair_walk_skip:
	ld (hl),a
	call walk_frame_next
	ld a,c
	cp 006h
	jr nc,pair_walk_skip2
	ld hl,0d709h
	dec (hl)
pair_walk_skip2:
	cp 009h
	ret c
	ld hl,0d70ah
	ld (hl),009h
	jp next_step
; 9799h. Sets C and D70Ah from the position in D709h: below 6 it is the frame, otherwise D70Ah counts up.
walk_frame_next:
	call walk_frame_by_x
	ld hl,0d70ah
	ld a,c
	cp 006h
	jr nc,walk_frame_next_skip
	ld (hl),c
	ret
walk_frame_next_skip:
	inc (hl)
	ld c,(hl)
	ret
; 97A9h. C is 0 for D709h of 7Ch or more, then 1 to 6 as D709h falls through 78h, 74h, 70h, 6Eh and 6Ch.
walk_frame_by_x:
	ld a,(0d709h)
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
; 97C6h. Sets D703h to 80h and goes to the next step.
pause_80:
	ld hl,0d703h
	ld (hl),080h
	jp next_step
; 97CEh. Calls put_pair_walk and put_pair_static. Counts D703h down. Reloads it with 80h and goes to the next step.
pair_hold:
	call put_pair_walk
	call put_pair_static
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),080h
	jp next_step
; 97DEh. Calls put_pair_static. Counts D703h down. Then clears the sprites, copies and fills two areas, sets D70Fh, D710h and the pointer D711h to AA98h, calls grid_f0 and goes to the next step.
strip_setup:
	call put_pair_static
	ld hl,0d703h
	dec (hl)
	ret nz
	call clear_sprites
	ld hl,0d706h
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
	ld hl,0d70fh
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld de,bank_39_3a.strips_aa98
	ld (hl),e
	inc l
	ld (hl),d
	ld hl,bank_39_3a.strips_aa98
	call grid_f0
	jp next_step
; 981Fh. Adds 1 to D70Fh and flips the page in D710h. Every 16 frames it calls strip_advance. Redraws a 60h-wide area with hmmv, hmmm and lmmm and shows page D710h.
strip_frame:
	ld hl,0d70fh
	inc (hl)
	ld a,(hl)
	and 00fh
	call z,strip_advance
	ld a,(0d710h)
	xor 001h
	ld (0d710h),a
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
strip_frame_skip:
	rlca
	or 002h
	call hmmm
	ld hl,00090h
	ld a,(0d70fh)
	add a,l
	ld l,a
	ld de,03838h
	ld a,(0d710h)
	rlca
	rlca
	rlca
	rlca
	or 088h
	ld bc,09060h
	call lmmm
	call vdp_wait
	ld a,(0d710h)
	jp show_page
; 9871h. Clears D70Fh, copies a block, adds 12h to D711h and calls 646Fh. When that reports the end it sets D703h to FFh, calls draw_bfcd and goes to the next step. Otherwise it calls 6460h.
strip_advance:
	ld (hl),000h
	ld hl,000a0h
	ld de,00090h
	ld bc,09060h
	ld a,00ah
	call hmmm
	ld hl,(0d711h)
	ld de,00012h
	add hl,de
	ld (0d711h),hl
	call cmp_39
	jr z,strip_advance_skip
	ld hl,(0d711h)
	jp grid_f0
strip_advance_skip:
	ld hl,0d703h
	ld (hl),0ffh
	call draw_bfcd
	jp next_step
; 98A1h. Counts D703h down. Then starts a fade to black from the palette at A01Dh with delay 1, calls stub_f6 and goes to the next step.
strip_fade_start:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld c,001h
	ld hl,bank_0e.scene_pal_strip
	call fade_out_begin
	call stub_f6
	jp next_step
; 98B4h. Steps the fade to black. When fade_mode is 0 it blanks the screen, clears the sprites and page 1, shows page 0, sets scene_pal_strip, calls stage_boxes, clears D706h, D702h and D703h and goes to the next step.
stage_setup:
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
	ld hl,bank_0e.scene_pal_strip
	call set_colors
	call stage_boxes
	xor a
	ld hl,0d706h
	ld (hl),a
	ld hl,0d702h
	ld (hl),a
	xor a
	ld (0d703h),a
	jp next_step
; 98EAh. Fills two boxes on page 1 (BBh at 50h,30h and 0 at C0h,30h), then calls unpack_bc95 with vram_page set.
stage_boxes:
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
	call unpack_bc95
	xor a
	ld (vram_page),a
	ret
; 9910h. Counts D703h down. Reloads it with F0h and goes to the next step.
wait_f0:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),0f0h
	jp next_step
; 991Ah. Counts D703h down, then goes to the next step.
wait_next:
	ld hl,0d703h
	dec (hl)
	ret nz
	jp next_step
; 9922h. Dispatches on D702h through jt_9928.
substep_run:
	ld a,(0d702h)
	call dispatch_a

jt_9928_start:
	defw ssub_init
	defw ssub_wait
	defw ssub_next
	defw ssub_reveal
; 9930h. Calls word_d706 and rows_0d, then adds 1 to D702h.
ssub_init:
	call word_d706
	call rows_0d
; 9936h. Adds 1 to D702h.
ssub_advance:
	ld hl,0d702h
	inc (hl)
	ret
; 993Bh. Calls 6585h. While text_open is non-zero it returns. Then it sets D703h to C0h and adds 1 to D702h.
ssub_wait:
	call text_step_0d
	ld a,(text_open)
	or a
	ret nz
	ld hl,0d703h
	ld (hl),0c0h
	jr ssub_advance
; 994Ah. Counts D703h down. Then adds 1 to D706h and clears D702h. D706h of 6 calls ssub_clear. At 13h it clears a box, starts a fade to black from the palette at A01Dh and goes to the next step.
ssub_next:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
	ld hl,0d702h
	ld (hl),000h
	cp 006h
	push af
	call z,ssub_clear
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
	ld hl,bank_0e.scene_pal_strip
	ld c,001h
	call fade_out_begin
	ld hl,0d702h
	xor a
	ld (hl),a
	jp next_step
; 998Ah. Sets D702h to 3, clears D717h, fills the box at 40h,30h with BBh on page 0 and jumps to stub_3f.
ssub_clear:
	ld hl,0d702h
	ld (hl),003h
	ld hl,0d717h
	ld (hl),000h
	ld hl,04030h
	ld bc,08060h
	ld a,0bbh
	ld d,000h
	call hmmv
	jp stub_3f
; 99A4h. Adds 1 to D717h. Up to 20h it copies one row to 20h,48h (ymmm). After that it copies a 48h by 08h block and clears D702h.
ssub_reveal:
	ld hl,0d717h
	inc (hl)
	ld a,(hl)
	cp 021h
	jr nc,ssub_reveal_skip
	ld hl,05030h
	add a,l
	ld l,a
	ld de,02048h
	ld a,001h
	jp ymmm
ssub_reveal_skip:
	ld hl,06070h
	ld de,06068h
	ld bc,04808h
	ld a,001h
	call hmmm
	ld hl,0d702h
	ld (hl),000h
	ret
; 99CEh. Steps the fade to black with delay 1. When fade_mode is 0 it clears page 0, sets D703h to 40h and goes to the next step.
fade_wait_clear:
	ld c,001h
	call fade_out_step
	ld a,(fade_mode)
	or a
	ret nz
	call clear_page_0
	ld hl,0d703h
	ld (hl),040h
	jp next_step
; 99E3h. Counts D703h down. Reloads it with 6, clears D706h, draws the glyph list at BCD3h at 7055h through grid_36_bc, calls stub_a4 and goes to the next step.
text_draw_a:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d706h
	ld (hl),000h
	ld hl,bank_36.grid_bcd3
	ld de,07055h
	ld bc,00204h
	call grid_36_bc
	call next_step
	jp stub_a4
; 9A01h. Every 6 frames adds 1 to D706h and sets colour 7 to that grey. At 7 it sets D703h to 80h and goes to the next step.
gray_up_a:
	ld hl,0d703h
gray_up_a_skip:
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
gray_up_a_skip2:
	cp 007h
	push af
	call z,set_d703_80
	pop af
	jp set_gray_07
; 9A17h. Stores 80h at D703h and goes to the next step.
set_d703_80:
	ld hl,0d703h
	ld (hl),080h
	jp next_step
; 9A1Fh. Counts D703h down. Reloads it with 6 and goes to the next step.
delay_6:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	jp next_step
; 9A29h. Every 6 frames subtracts 1 from D706h and sets colour 7 to that grey. At 0 it clears page 1, sets D703h to 40h and goes to the next step.
gray_down_b:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d706h
	dec (hl)
	ld a,(hl)
	or a
	jr z,gray_down_b_skip
	jp set_gray_07
gray_down_b_skip:
	call clear_pages_10
	ld hl,0d703h
	ld (hl),040h
	jp next_step
; 9A46h. Counts D703h down. Sets colour 7 to 6706h, clears D71Dh and goes to the next step.
color7_set:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld de,06706h
	ld a,007h
	call set_color
	ld hl,0d71dh
	ld (hl),000h
	jp next_step
; 9A5Bh. Dispatches on D702h through jt_9a61. D706h selects the slide (0 to 0Ch).
slide_run:
	ld a,(0d702h)
	call dispatch_a

jt_9a61_start:
	defw slide_load
	defw slide_fade_in
	defw slide_text_arm
	defw slide_type
	defw slide_fade_out
	defw slide_swap
	defw last_gray_up
	defw last_hold
	defw last_gray_down
; 9A73h. Adds 1 to D702h and blacks the palette. Loads the picture of slide D706h (slide_pics, or a hmmm copy for slides 0Ah to 0Ch), then starts a fade up to the slide palette with delay 1.
slide_load:
	call ssub_advance
	ld hl,bank_0e.pal_black
	call set_colors
	ld a,(0d706h)
	cp 00ah
	jr z,slide_load_skip
	cp 00bh
	jr z,slide_load_skip2
	cp 00ch
	jr z,slide_load_skip3
	ld b,a
	add a,a
	add a,b
	ld hl,slide_pics
	call add_hl_a
	ld a,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld b,000h
	call portrait_far
slide_load_loop:
	ld a,(0d706h)
	ld hl,slide_palettes
	call lookup_word
	ld c,001h
	jp fade_in_begin
slide_load_skip:
	ld hl,02000h
	ld de,08840h
	ld bc,04058h
	ld a,001h
	call hmmm
	jr slide_load_loop
slide_load_skip2:
	ld hl,00000h
	ld de,01010h
	ld bc,080a8h
	ld a,001h
	call hmmm
	jr slide_load_loop
slide_load_skip3:
	ld hl,0a000h
	ld de,02030h
	ld bc,05870h
	ld a,002h
	call hmmm
	jr slide_load_loop
; 9ADCh. Calls tick_0d and steps the fade up to the slide palette with delay 1. When fade_mode is 0 it sets D703h to 20h and adds 1 to D702h.
slide_fade_in:
	call tick_0d
	ld a,(0d706h)
	ld de,slide_palettes
	call lookup_de
	ld c,001h
	call fade_in_step
	ld a,(fade_mode)
	or a
	ret nz
	call ssub_advance
	ld hl,0d703h
	ld (hl),020h
	ret
; 9AFBh. Calls tick_0d and counts D703h down. Then it loads D718h with the text of the slide and D71Bh with its position, and adds 1 to D702h.
slide_text_arm:
	call tick_0d
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),008h
	ld a,(0d706h)
	ld hl,slide_text_ptr
	call lookup_word
	ld (0d718h),hl
	ld hl,slide_text_pos
	ld a,(0d706h)
	add a,a
	ld e,a
	ld d,000h
	add hl,de
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,0d71bh
	ld (hl),e
	inc l
	ld (hl),d
	jp ssub_advance
; 9B28h. Calls 7B55h. Every 8 frames it prints one more glyph of the slide text with grid_36 and 6482h. The list ends with FFh. Slide 7 prints the list at BE19h a second time. At the end it sets D703h to FFh and adds 1 to D702h.
slide_type:
	call tick_0d
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),008h
	ld hl,0d71bh
	ld e,(hl)
	inc l
	ld d,(hl)
	ld hl,(0d718h)
	call grid_36
	ld hl,(0d718h)
	inc hl
	inc hl
	call byte_36
	cp 0ffh
	jr z,slide_type_skip
	inc hl
	ld (0d718h),hl
	ld hl,0d71ch
	add a,(hl)
	ld (hl),a
	ret
slide_type_skip:
	ld a,(0d706h)
	cp 007h
	jr nz,slide_type_skip2
	ld hl,0d71dh
	inc (hl)
	ld a,(hl)
	cp 002h
	jr nc,slide_type_skip2
	ld hl,bank_36.glyphs_be19
	ld de,03840h
	ld (0d718h),hl
	ld hl,0d71bh
	ld (hl),e
	inc l
	ld (hl),d
	ret
slide_type_skip2:
	ld hl,0d703h
	ld (hl),0ffh
	jp ssub_advance
; 9B7Ch. Calls tick_0d and counts D703h down. Then adds 1 to D702h, calls slide_next and starts a fade to black from the previous slide palette. D706h of 0Ch or more goes to the next step instead.
slide_fade_out:
	call tick_0d
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld a,(0d706h)
	cp 00ch
	jp nc,last_gray_down_skip4
	call ssub_advance
	call slide_next
	ld a,(0d706h)
	dec a
	ld hl,slide_palettes
	call lookup_word
	ld c,001h
	jp fade_out_begin
; 9BA3h. Adds 1 to D706h. Slide 0Ah calls draw_a34b and 7B40h. Slide 0Bh calls rows_8098_to with DE of 8000h.
slide_next:
	ld hl,0d706h
	inc (hl)
	ld a,(hl)
	cp 00bh
	jr z,slide_next_skip
	cp 00ah
	ret nz
	call draw_a34b
	jp d8_grid_0d
slide_next_skip:
	ld de,08000h
	jp rows_8098_to
; 9BBBh. Calls tick_0d and steps the fade to black. When fade_mode is 0 it blanks the screen, clears page 0, loads pages 0 and 1 with clr_0d and shows the screen. Slides before 0Ch clear D702h and start over. Slide 0Ch sets colour 7 to 0, clears D717h, draws the glyph list at BCDBh at 7458h and adds 1 to D702h.
slide_swap:
	call tick_0d
	ld c,001h
	call fade_out_step
	ld a,(fade_mode)
	or a
	ret nz
	call screen_off
	call clear_page_0
	xor a
	call clr_0d
	ld a,001h
	call clr_0d
	call screen_on
	ld a,(0d706h)
	cp 00ch
	jr z,slide_swap_skip
	xor a
	ld (0d702h),a
	ret
slide_swap_skip:
	ld de,00000h
	ld a,007h
	call set_color
	ld hl,0d717h
	ld (hl),000h
	ld hl,bank_36.grid_bcdb
	ld de,07458h
	ld bc,00203h
	call grid_36_bc
	jp ssub_advance
; 9C02h. Every 6 frames adds 1 to D717h and sets colour 7 to that grey. At 7 it calls last_hold_arm.
last_gray_up:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d717h
	inc (hl)
	ld a,(hl)
	cp 007h
	push af
	call z,last_hold_arm
	pop af
	jp set_gray_07
; 9C18h. Sets D703h to 80h and adds 1 to D702h.
last_hold_arm:
	ld hl,0d703h
	ld (hl),080h
	jp ssub_advance
; 9C20h. Counts D703h down. Reloads it with 6 and adds 1 to D702h.
last_hold:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	jp ssub_advance
; 9C2Ah. Every 6 frames subtracts 1 from D717h and sets colour 7 to that grey. At 0 it blanks the screen, clears page 1, calls copy_3c, shows the screen, clears D702h and sets the palette at A06Dh.
last_gray_down:
	ld hl,0d703h
	dec (hl)
	ret nz
	ld (hl),006h
	ld hl,0d717h
	dec (hl)
	ld a,(hl)
	or a
last_gray_down_skip:
	jr z,last_gray_down_skip2
	jp set_gray_07
last_gray_down_skip2:
	call screen_off
	call clear_pages_10
	call copy_3c
	call screen_on
	call vdp_wait
	ld hl,0d702h
	ld (hl),000h
	ld hl,bank_0e.slide_pal_last
last_gray_down_skip3:
	jp set_colors
last_gray_down_skip4:
	jp next_step
; 9C59h. Thirteen 3-byte records indexed by D706h: A, E, D for portrait_far (B is 0).
slide_pics:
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
; 9C80h. Thirteen words indexed by D706h: the glyph list slide_type prints (bank 36h).
slide_text_ptr:
	defw bank_36.glyphs_bd62,bank_36.glyphs_bd44,bank_36.glyphs_be5e,bank_36.glyphs_be2e,bank_36.glyphs_bd14,bank_36.glyphs_bdaa,bank_36.glyphs_bce1,bank_36.glyphs_bdf8,bank_36.glyphs_bdce,bank_36.glyphs_bd95,bank_36.glyphs_bd35,bank_36.glyphs_bcf6,bank_36.glyphs_be82
; 9C9Ah. Thirteen words indexed by D706h: the VRAM position where slide_type starts printing.
slide_text_pos:
	defw 03840h,070a0h,06040h,038a0h,068b0h,03840h,08840h,03820h,050b0h,038a0h,05888h,09088h,08880h
; 9CB4h. Thirteen words indexed by D706h: the palette that slide_load fades in (bank 0Eh at A000h).
slide_palettes:
	defw bank_0e.slide_pal, bank_0e.slide_pal_1, bank_0e.slide_pal, bank_0e.slide_pal
	defw bank_0e.slide_pal, bank_0e.slide_pal, bank_0e.slide_pal_6, bank_0e.slide_pal
	defw bank_0e.slide_pal_8, bank_0e.slide_pal, bank_0e.slide_pal, bank_0e.slide_pal_11
	defw bank_0e.slide_pal_last
; 9CCEh. C is 2. Starts a fade to white from slide_pal_last, calls stub_f6 and goes to the next step.
white_start:
	ld c,002h
	ld hl,bank_0e.slide_pal_last
	call fade_white_begin
	call stub_f6
	jp next_step
; 9CDCh. C is 2. Steps the fade to white. While fade_mode is set it returns. Then it sets D703h to FFh and goes to the next step.
white_wait:
	ld c,002h
	call fade_white_step
	ld a,(fade_mode)
	or a
	ret nz
	ld hl,0d703h
	ld (hl),0ffh
	jp next_step
; 9CEEh. Counts D703h down. At 0 it clears game_mode, seq_id, ending_on and D700h, which returns the game to mode 0.
scene_end:
	ld hl,0d703h
	dec (hl)
	ret nz
	xor a
	ld (game_mode),a
	ld (seq_id),a
	ld (ending_on),a
	ld (0d700h),a
	ret
; 9D01h. Saves BC, DE and AF, calls list_0d, restores them and jumps to 7B4D.
portrait_far:
	push bc
	push de
	push af
	call list_0d
	pop af
	pop de
	pop bc
	jp arm_0d
; 9D0Dh. Calls blink_tile_a, blink_tile_b and blink_tile_c, then falls into blink_tile_d.
blink_tiles:
	call blink_tile_a
	call blink_tile_b
	call blink_tile_c
	jr blink_tile_d
; 9D18h. For D706h from 10h to 5Fh, draws tile 55h or 56h at A0,A1 (bit 3 of D705h picks it) with grid_hmmm2_page_80.
blink_tile_a:
	ld a,(0d706h)
	cp 010h
	ret c
	cp 060h
	ret nc
	ld a,(0d705h)
	rra
	rra
	rra
	rra
	ld a,055h
	jr nc,blink_tile_a_skip
	inc a
blink_tile_a_skip:
	ld hl,0d70dh
	ld (hl),a
	ld de,0a0a1h
	ld bc,00101h
	jp grid_hmmm2_page_80
; 9D3Ah. For D706h from 38h to 87h, draws tile 5Ch or 5Fh at 48,C9 with grid_hmmm2_page_80.
blink_tile_b:
	ld a,(0d706h)
	cp 038h
	ret c
	cp 088h
	ret nc
	ld a,(0d705h)
	rra
	rra
	rra
	rra
	ld a,05ch
	jr c,blink_tile_b_skip
	ld a,05fh
blink_tile_b_skip:
	ld hl,0d70dh
	ld (hl),a
	ld de,048c9h
	ld bc,00101h
	jp grid_hmmm2_page_80
; 9D5Dh. For D706h from 38h to 87h, draws the tile pair 5D,5E or 60,61 at A8,C9 (1 by 2) with grid_hmmm2_page_80.
blink_tile_c:
	ld a,(0d706h)
	cp 038h
	ret c
	cp 088h
	ret nc
	ld a,(0d705h)
	rra
	rra
	rra
	rra
	ld de,05d5eh
	jr c,blink_tile_c_skip
	ld de,06061h
blink_tile_c_skip:
	ld hl,0d70dh
	ld (hl),d
	inc hl
	ld (hl),e
	dec hl
	ld de,0a8c9h
	ld bc,00102h
	jp grid_hmmm2_page_80
; 9D85h. For D706h from 40h to 8Fh, draws tile 57h or 58h at 58,D1 with grid_hmmm2_page_80.
blink_tile_d:
	ld a,(0d706h)
	cp 040h
	ret c
	cp 090h
	ret nc
	ld a,(0d705h)
	rra
	rra
	rra
	rra
	ld a,057h
	jr nc,blink_tile_d_skip
	inc a
blink_tile_d_skip:
	ld hl,0d70dh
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
; 9DB1h. Walks the 16 slots of 16h bytes at CB00h and calls particle_move for each one that is in use.
particles_move:
	ld ix,player_state
	ld b,016h
particles_move_loop:
	ld a,(ix+000h)
	or a
	jr z,particles_move_skip
	call particle_move
particles_move_skip:
	ld de,00010h
	add ix,de
	djnz particles_move_loop
	ret
; 9DC8h. Adds the word at +5 to the word at +1 and the word at +7 to the word at +3. A byte at +4 outside 40h to BFh clears the slot.
particle_move:
	ld l,(ix+005h)
	ld h,(ix+006h)
	ld e,(ix+001h)
	ld d,(ix+002h)
	add hl,de
	ld (ix+001h),l
	ld (ix+002h),h
	ld l,(ix+007h)
	ld h,(ix+008h)
	ld e,(ix+003h)
	ld d,(ix+004h)
	add hl,de
	ld (ix+003h),l
	ld (ix+004h),h
	ld a,h
	cp 040h
	jr c,particle_move_skip
	cp 0c0h
	ret c
particle_move_skip:
	xor a
	ld (ix+000h),a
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
	ld a,(ix+000h)
	or a
	jr z,particles_put_skip
	push bc
	call particle_put
	pop bc
particles_put_skip:
	ld de,00010h
	add ix,de
	djnz particles_put_loop
	ld hl,sprite_color+0a0h
	ld a,00fh
	ld bc,0015fh
	jp fill_with
; 9E2Ah. E is the byte at +2 plus D706h. D is the byte at +4. C is the pattern at +9. Puts the sprite at HL.
particle_put:
	ld e,(ix+002h)
	ld a,(0d706h)
	add a,e
	ld e,a
	ld d,(ix+004h)
	ld c,(ix+009h)
	jp put_sprite
; 9E3Bh. Adds 1 to D70Ch (mod 8). Finds a free slot among 16h at CB00h, initialises it with particle_init and copies the template D70Ch into it.
particle_spawn:
	ld a,(0d70ch)
	inc a
	and 007h
	ld (0d70ch),a
	ld ix,player_state
	ld b,016h
particle_spawn_loop:
	ld a,(ix+000h)
	or a
	jr z,particle_spawn_skip
	ld de,00010h
	add ix,de
	djnz particle_spawn_loop
	ret
particle_spawn_skip:
	call particle_init
	jr particle_template
; 9E5Dh. Marks the slot in use. Clears +1 and +3, sets +2 to 90h and +4 to 30h plus 8 times the low bits of D705h.
particle_init:
	xor a
	ld (ix+001h),a
	ld (ix+003h),a
	inc a
	ld (ix+000h),a
	ld (ix+002h),090h
	ld a,(0d705h)
	rla
	rla
	rla
	and 078h
	add a,030h
	ld (ix+004h),a
	ret
; 9E7Ah. Copies the 5-byte template D70Ch of particle_templates into +5 to +9 of the slot.
particle_template:
	ld a,(0d70ch)
	ld b,a
	add a,a
	add a,a
	add a,b
	ld hl,particle_templates
	call add_hl_a
	ld a,(hl)
	ld (ix+005h),a
	inc hl
	ld a,(hl)
	ld (ix+006h),a
	inc hl
	ld a,(hl)
	ld (ix+007h),a
	inc hl
	ld a,(hl)
	ld (ix+008h),a
	inc hl
	ld a,(hl)
	ld (ix+009h),a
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
; 9EC8h. Puts the 10 sprites of sprlist_a or sprlist_b (tick bit 1 picks) at DC00h with put_edc and fills A0h bytes at DA00h with 0Fh.
put_sprites_10:
	ld hl,sprite_attr
	ld (0d707h),hl
	ld a,(tick)
	rra
	rra
	ld hl,sprlist_a
	jr c,put_sprites_10_skip
	ld hl,sprlist_b
put_sprites_10_skip:
	ld b,00ah
put_sprites_10_loop:
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld c,(hl)
	inc hl
	push bc
	push hl
	ld hl,(0d707h)
	call put_sprite
	ld (0d707h),hl
	pop hl
	pop bc
	djnz put_sprites_10_loop
	ld hl,sprite_color
	ld a,00fh
	ld bc,0009fh
	jp fill_with
; 9EFDh. Calls clear_attr_da00. Puts a pair of sprites at X D709h, Y 68h with pattern 50h or 58h (tick bit 1 picks).
put_pair_move:
	call clear_attr_da00
	ld a,(tick)
	rra
	rra
	ld c,050h
	jr c,put_pair_move_skip
	ld c,058h
put_pair_move_skip:
	ld a,(0d709h)
	ld d,a
	ld e,068h
	ld hl,sprite_attr
; 9F14h. Puts the sprite at DE with pattern C at HL, then the second sprite 10h to the right.
put_pair:
	call put_sprite
	ld a,d
	add a,010h
	ld d,a
	jp put_edc
; 9F1Eh. Fills 20h bytes at DA00h with 0Fh.
clear_attr_da00:
	ld hl,sprite_color
	ld a,00fh
	ld bc,0001fh
	jp fill_with
; 9F29h. Calls clear_attr_da00 and walk_pattern. Puts a sprite at X D709h, Y 68h with pattern C, then one 10h to the right with pattern C plus 4 (0 once that reaches 80h).
put_pair_walk:
	call clear_attr_da00
	call walk_pattern
	ld a,(0d709h)
	ld d,a
put_pair_walk_skip:
	ld e,068h
	ld hl,sprite_attr
	call put_sprite
	ld a,c
	add a,004h
	ld c,a
	cp 080h
	jr c,put_pair_walk_skip2
	ld c,000h
put_pair_walk_skip2:
	ld a,d
	add a,010h
	ld d,a
	jp put_sprite
; 9F4Ch. Puts a pair of sprites at 70h,87h with pattern 98h or A0h (tick bit 1 picks) and fills 20h bytes at DA20h with 7.
put_pair_static:
	ld a,(tick)
	rra
	rra
	ld c,098h
	jr c,put_pair_static_skip
	ld c,0a0h
put_pair_static_skip:
	ld hl,sprite_attr+8
	ld de,07087h
	call put_pair
	ld hl,sprite_color+020h
	ld a,007h
	ld bc,0001fh
	jp fill_with
; 9F6Bh. C is the walk pattern for D70Ah: 60h plus 8 per frame for frames 0 to 3, then 80h plus 4 per frame.
walk_pattern:
	ld a,(0d70ah)
	cp 004h
	jr nc,walk_pattern_skip
	rla
	rla
	rla
	and 0f8h
	add a,060h
	ld c,a
	ret
walk_pattern_skip:
	sub 004h
	rla
	rla
	and 0fch
	add a,080h
	ld c,a
	ret
; 9F85h. Ten sprites of 3 bytes: Y, X, pattern. put_sprites_10 uses this list when tick bit 1 is set.
sprlist_a:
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
; 9FA3h. Ten sprites of 3 bytes: Y, X, pattern. put_sprites_10 uses this list when tick bit 1 is clear.
sprlist_b:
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
scene_pal_a:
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
scene_pal_b:
	defb 001h,000h,001h
	defb 002h,001h,002h
	defb 003h,001h,003h
	defb 004h,002h,004h
	defb 005h,073h
