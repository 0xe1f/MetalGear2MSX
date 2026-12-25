; Pair 30/31 at 8000h / A000h. page_pair_30 maps it.
;
; Everything that is said on the radio: the trigger lists, which find the call that
; fits, the roll tables, the list of scripts that change something, and the texts.
;
; A trigger list is walked from the top, and the first record that fits is taken
; (record_match, take_rec). A record is a header byte with the number of story flags in
; its low nibble, those flags (story.inc), which all have to be set, with bit 7 of the
; header a pager and a screen (or a gfx_id marker and a gfx_id), an action byte and a
; word. Action 0 is a text and 1 a roll table. FEh, a count and an action byte start the
; next line of the same talk, which comes after that many frames. FFh ends the list.
;
; A roll table is a count, that many texts (0 is none, so nobody answers), and that many
; thresholds. rec_roll draws a number below 64h and takes the first entry whose
; threshold it is under.
;
; A text may start with a type byte below 4: type_fast, type_slow, or none for medium.
; The next byte is the speaker (banks/font.inc). The other bytes are the dialogue font,
; and text "..." emits them, kanji included. Inside a text the speaker ids print the
; name from speaker_names. What the controls of the box do is commented on their
; definitions. The texts of pair 32/33 are the same.
;
; Labels: answers_ is what a contact answers, call_ a talk that starts by itself, roll_
; a roll table. text_ is followed by who speaks and about what, or by the talk and the
; number of the line.

; 8000h. Twelve words that banks 1-3 read by fixed address.
slots_8000:
	defw codec_answers           ; slot_records_walk, by codec_slot
	defw call_toilet             ; calls_toilet
	defw call_last_stand         ; calls_last_stand
	defw call_rescue             ; calls_rescue
	defw call_opening            ; calls_opening
	defw call_holly_back         ; calls_holly_back
	defw marked_scripts          ; script_mark_find
	defw place_calls             ; calls_screen_find
	defw call_ultrabox           ; boss_call_start 0
	defw call_night_sight        ; boss_call_start 1
	defw call_petro_past         ; boss_call_start 2
	defw text_snake_calling      ; snake_call_box_09
; 8018h. Snake calls: snake_call_box_09 opens it when he transmits (codec_send jumps
; there, then step 6 waits on it).
text_snake_calling:
	defb type_fast
	defb speaker_snake
	text "こちらSOLID SNAKE・" ; This is Solid Snake.
	defb newline
	text "オウトウねがいます。。。" ; Please respond...
	defb end_delay
; 8037h. Eight words, one trigger list per contact: who answers what. slot_records_walk
; picks one with codec_slot, the slot of the dialled frequency.
codec_answers:
	defw answers_campbell
	defw answers_miller
	defw answers_norden
	defw answers_holly
	defw answers_kessler
	defw answers_petro
	defw answers_marv
	defw answers_grey_fox
; 8047h. Trigger list: what Campbell answers.
answers_campbell:
	defb 002h,story_big_boss_beaten,story_freq_campbell_24,000h	; script
	defw text_campbell_fight
	defb 003h,story_big_boss_met,story_big_boss_alive,story_freq_campbell_24,000h	; script
	defw text_campbell_big_boss
	defb 004h,story_metal_gear_beaten,story_in_prison_b3,story_gear_burning,story_freq_campbell_24,000h	; script
	defw text_campbell_burning
	defb 004h,story_night_sight_met,story_night_sight_alive,story_at_night_sight,story_freq_campbell_24,000h	; script
	defw text_campbell_night_sight
	defb 003h,story_freq_campbell_66,story_freq_24_ahead,story_crevasse_crossed,000h	; script
	defw text_campbell_tap_frequency
	defb 003h,story_pigeon_caught,story_marv_uncalled,story_in_tower,001h	; roll table
	defw roll_campbell_wis_ohio
	defb 082h,story_black_color_met,story_black_color_alive,003h,006h,000h	; at pager 03h screen 06h, script
	defw text_campbell_kessler
	defb 003h,story_running_man_met,story_running_man_alive,story_at_running_man,000h	; script
	defw text_campbell_kessler
	defb 003h,story_heli_met,story_heli_alive,story_at_heli,001h	; roll table
	defw roll_campbell_heli
	defb 001h,story_at_minefield,000h	; script
	defw text_campbell_mines
	defb 001h,story_in_dark,001h	; roll table
	defw roll_campbell_dark
	defb 001h,story_on_loud_floor,001h	; roll table
	defw roll_campbell_loud_floor
	defb 001h,story_radar_jammed,000h	; script
	defw text_campbell_no_radar
	defb 081h,story_row_5_ahead,000h,003h,001h	; at pager 00h screen 03h, roll table
	defw roll_campbell_trucks
	defb 081h,story_row_5_ahead,000h,009h,001h	; at pager 00h screen 09h, roll table
	defw roll_campbell_trucks
	defb 000h,001h		; no flags, roll table
	defw roll_campbell
	defb 0ffh
; 80AFh. Trigger list: what Miller answers.
answers_miller:
	defb 002h,story_big_boss_alive,story_has_spray,000h	; script
	defw text_miller_flamethrower
	defb 002h,story_big_boss_alive,story_has_lighter,000h	; script
	defw text_miller_flamethrower
	defb 003h,story_flame_unarmed,story_big_boss_met,story_big_boss_alive,000h	; script
	defw text_miller_big_boss
	defb 002h,story_told_hamster,story_hamsters_left,000h	; script
	defw text_miller_cheese
	defb 082h,story_at_acid,story_told_chocolate,013h,004h,000h	; at pager 13h screen 04h, script
	defw text_miller_chocolate
	defb 082h,story_at_acid,story_chocolate_untold,013h,004h,000h	; at pager 13h screen 04h, script
	defw text_miller_acid
	defb 002h,story_snake_loose,story_snake_hatched,000h	; script
	defw text_miller_snake
	defb 002h,story_cold_caught,story_cold_uncured,000h	; script
	defw text_miller_sneeze
	defb 002h,story_snake_gone,story_night_sight_alive,001h	; roll table
	defw roll_miller
	defb 004h,story_pigeon_caught,story_marv_uncalled,story_told_wis_ohio,story_in_tower,000h	; script
	defw text_miller_wis_ohio_again
	defb 004h,story_pigeon_caught,story_marv_uncalled,story_wis_ohio_untold,story_in_tower,000h	; script
	defw text_miller_wis_ohio
	defb 004h,story_told_pigeon,story_pigeon_loose,story_reached_roof,story_in_tower,000h	; script
	defw text_miller_beans
	defb 001h,story_at_rear_path,001h	; roll table
	defw roll_miller_rear_path
	defb 001h,story_at_beams,000h	; script
	defw text_miller_beams
	defb 001h,story_entered_1f,001h	; roll table
	defw roll_miller
	defb 0ffh
; 8112h. Trigger list: what Norden answers.
answers_norden:
	defb 002h,story_at_hamsters,story_hamsters_left,000h	; script
	defw text_norden_hamster
	defb 002h,story_snake_hatched,story_snake_loose,000h	; script
	defw text_norden_snake
	defb 002h,story_owl_hatched,story_owl_silent,000h	; script
	defw text_norden_owl
	defb 002h,story_has_snake_egg,story_snake_egg_whole,000h	; script
	defw text_norden_eggs
	defb 002h,story_has_owl_egg,story_owl_egg_whole,000h	; script
	defw text_norden_eggs
	defb 004h,story_reached_roof,story_hamster_untold,story_in_tower,story_on_roof,000h	; script
	defw text_norden_pigeon
	defb 002h,story_names_untold,story_petro_called,000h	; script
	defw text_norden_names
	defb 0ffh
; 813Fh. Trigger list: what Holly answers.
answers_holly:
	defb 002h,story_holly_heard,story_holly_captive,000h	; script
	defw text_holly_caught_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_caught_05
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_caught_06
	defb 002h,story_metal_gear_beaten,story_big_boss_alive,000h	; script
	defw text_holly_busy
	defb 001h,story_at_prison,000h	; script
	defw text_holly_prison
	defb 003h,story_ultrabox_beaten,story_always,story_in_tower,000h	; script
	defw text_holly_stairs
	defb 003h,story_at_red_blaster,story_red_blaster_alive,story_red_blaster_met,000h	; script
	defw text_holly_grenades
	defb 003h,story_heli_met,story_heli_alive,story_at_heli,000h	; script
	defw text_holly_stinger
	defb 002h,story_detector_missing,story_at_minefield,000h	; script
	defw text_holly_detector
	defb 002h,story_forest_ahead,story_at_forest,000h	; script
	defw text_holly_compass
	defb 002h,story_in_tower,story_big_boss_alive,001h	; roll table
	defw roll_holly_tower
	defb 002h,story_in_zanzibar,story_big_boss_alive,001h	; roll table
	defw roll_holly_zanzibar
	defb 0ffh
; 8188h. Trigger list: what Kessler answers. Only while a boss he knows is alive.
answers_kessler:
	defb 002h,story_big_boss_met,story_big_boss_alive,000h	; script
	defw text_boss_past_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_boss_past_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_boss_past_03
	defb 003h,story_night_sight_alive,story_night_sight_met,story_at_night_sight,000h	; script
	defw text_kessler_night_sight
	defb 003h,story_predator_alive,story_predator_met,story_at_jungle,000h	; script
	defw text_kessler_predator
	defb 002h,story_ultrabox_alive,story_ultrabox_met,000h	; script
	defw text_kessler_ultrabox
	defb 003h,story_at_red_blaster,story_red_blaster_alive,story_red_blaster_met,000h	; script
	defw text_kessler_red_blaster
	defb 003h,story_heli_alive,story_heli_met,story_at_heli,000h	; script
	defw text_kessler_hind
	defb 003h,story_running_man_alive,story_running_man_met,story_at_running_man,000h	; script
	defw text_kessler_running_man
	defb 082h,story_black_color_alive,story_black_color_met,003h,006h,000h	; at pager 03h screen 06h, script
	defw text_kessler_black_color
	defb 0ffh
; 81CAh. Trigger list: what Pettrovich answers.
answers_petro:
	defb 003h,story_petro_ahead,story_natasha_met,story_at_petro_fight,001h	; roll table
	defw roll_petro
	defb 002h,story_natasha_ahead,story_told_marv_czech,000h	; script
	defw text_petro_toilets
	defb 003h,story_natasha_clue_due,story_marv_called,story_in_tower,000h	; script
	defw text_natasha_clue_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_05
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_06
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_07
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_08
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_09
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_10
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_natasha_clue_11
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_toilets
	defb 002h,story_marv_uncalled,story_petro_called,001h	; roll table
	defw roll_petro
	defb 003h,story_tap_heard,story_petro_unthanked,story_at_rear,000h	; script
	defw text_petro_first_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_05
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_06
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_07
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_08
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_09
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_10
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_11
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_12
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_13
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_14
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_15
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_16
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_17
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_18
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_19
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_20
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_21
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_22
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_23
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_petro_first_24
	defb 0ffh
; 8296h. Trigger list: what Dr. Marv answers.
answers_marv:
	defb 002h,story_natasha_clue_due,story_told_marv_czech,000h	; script
	defw text_marv_czech_01
	defb 003h,story_natasha_clue_due,story_pigeon_caught,story_in_tower,000h	; script
	defw text_marv_czech_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_marv_czech_02
	defb 0ffh
; 82A9h. Trigger list: Grey Fox never answers.
answers_grey_fox:
	defb 0ffh
; 82AAh. Trigger list: the calls that come in by themselves, by place. calls_screen_find
; walks it on every screen. CALL then blinks.
place_calls:
	defb 083h,story_grey_fox_met,story_grey_fox_alive,story_fox_call_due,012h,002h,000h	; at pager 12h screen 02h, script
	defw text_fox_past_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_fox_past_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_fox_past_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_fox_past_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_fox_past_05
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_fox_past_06
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_fox_past_07
	defb 005h,story_burning_call_due,story_metal_gear_beaten,story_in_prison_b3,story_gear_burning,story_freq_campbell_24,000h	; script
	defw text_campbell_burning
	defb 006h,story_brooch_call_due,story_petro_done,story_in_prison_b1,story_hamsters_left,story_freq_campbell_24,story_cold_key_unused,000h	; script
	defw text_campbell_brooch
	defb 084h,story_card9_call_due,story_b1_acid_filled,story_acid_filled,story_card9_missing,013h,004h,000h	; at pager 13h screen 04h, script
	defw text_card9_call_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_card9_call_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_card9_call_03
	defb 004h,story_night_sight_call_due,story_night_sight_met,story_at_night_sight,story_night_sight_alive,000h	; script
	defw text_night_sight_call_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_night_sight_call_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_night_sight_call_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_night_sight_call_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_night_sight_call_05
	defb 083h,story_ultrabox_beaten,story_at_terrace,story_wind_call_due,00dh,005h,000h	; at pager 0Dh screen 05h, script
	defw text_fan_wind
	defb 084h,story_terrace_call_due,story_bridge_reached,story_not_gliding,story_crevasse_ahead,00ah,000h,000h	; at pager 0Ah screen 00h, script
	defw text_holly_glider
	defb 083h,story_roof_call_due,story_reached_roof_door,story_roof_door_sealed,00fh,000h,000h	; at pager 0Fh screen 00h, script
	defw text_holly_roof_door
	defb 082h,story_holly_free,story_at_holly_caught,00bh,005h,000h	; at pager 0Bh screen 05h, script
	defw text_holly_caught_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_caught_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_caught_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_caught_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_caught_05
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_caught_06
	defb 082h,story_box_call_due,story_tower_ahead,009h,002h,000h	; at pager 09h screen 02h, script
	defw text_campbell_box
	defb 002h,story_sand_call_due,story_at_sand,000h	; script
	defw text_holly_sand
	defb 083h,story_mines_call_due,story_at_minefield,story_ultrabox_alive,007h,00bh,000h	; at pager 07h screen 0Bh, script
	defw text_mines_call_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_mines_call_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_mines_call_03
	defb 083h,story_tap_call_due,story_tap_heard,story_petro_unthanked,007h,00ch,000h	; at pager 07h screen 0Ch, script
	defw text_campbell_tap_code
	defb 083h,story_entered_1f,story_holly_call_due,story_holly_unseen,001h,003h,000h	; at pager 01h screen 03h, script
	defw text_holly_hello
	defb 083h,story_row_3,story_duct_call_due,story_row_5_ahead,000h,008h,000h	; at pager 00h screen 08h, script
	defw text_campbell_duct
	defb 082h,story_crawl_call_due,story_fence_ahead,000h,006h,000h	; at pager 00h screen 06h, script
	defw text_campbell_crawl
	defb 0ffh
; 8396h. Roll table: Holly, in Zanzibar.
roll_holly_zanzibar:
	defb 009h				; 9 entries
	defw 00000h,text_holly_zanzibar_floors,text_holly_zanzibar_elevators,text_holly_4f,text_holly_dust_chutes,text_holly_children,text_holly_busy,text_holly_cards,text_holly_map
	defb 01eh,023h,028h,02dh,032h,037h,05ah,05fh,064h
; 83B2h. Roll table: Holly, in the Tower.
roll_holly_tower:
	defb 00bh				; 11 entries
	defw 00000h,text_holly_tower_floors,text_holly_tower_view,text_holly_tower_elevators,text_holly_stairs,text_holly_children,text_holly_busy,text_holly_cards,text_holly_water,text_holly_underground,text_holly_hiding_places
	defb 019h,01eh,023h,028h,02dh,032h,04bh,050h,055h,05ah,064h
; 83D4h. Roll table: Campbell, when nothing else fits.
roll_campbell:
	defb 008h				; 8 entries
	defw 00000h,text_campbell_fight,text_campbell_avoid,text_campbell_think_enemy,text_campbell_supplies,text_campbell_sound,text_campbell_kessler,text_campbell_miller
	defb 019h,023h,02dh,037h,041h,04bh,055h,064h
; 83EDh. Roll table: Campbell, at the trucks before Zanzibar.
roll_campbell_trucks:
	defb 003h				; 3 entries
	defw 00000h,text_campbell_under_truck,text_campbell_into_truck
	defb 014h,03ch,064h
; 83F7h. Roll table: Campbell, on a floor that carries footsteps.
roll_campbell_loud_floor:
	defb 004h				; 4 entries
	defw 00000h,text_campbell_sound,text_campbell_loud_floor,text_campbell_quiet_steps
	defb 014h,028h,03ch,064h
; 8404h. Roll table: Campbell, at the Hind D.
roll_campbell_heli:
	defb 003h				; 3 entries
	defw text_campbell_heli,text_campbell_heli_radar,text_campbell_kessler
	defb 028h,050h,064h
; 840Eh. Roll table: Campbell, in the dark.
roll_campbell_dark:
	defb 002h				; 2 entries
	defw text_campbell_dark_senses,text_campbell_light_switch
	defb 032h,064h
; 8415h. Roll table: Campbell, on the pigeon's note.
roll_campbell_wis_ohio:
	defb 002h				; 2 entries
	defw text_campbell_wis_ohio,text_campbell_miller
	defb 050h,064h
; 841Ch. Roll table: Miller, when nothing else fits.
roll_miller:
	defb 00ch				; 12 entries
	defw 00000h,text_miller_hero,text_miller_obstacle,text_miller_effort,text_miller_will_to_live,text_miller_loneliness,text_miller_judgment,text_miller_after_meals,text_miller_water,text_miller_saliva,text_miller_conviction,text_miller_sweat
	defb 01eh,028h,032h,037h,03ch,041h,046h,04bh,050h,055h,05ah,064h
; 8441h. Roll table: Miller, on the rear path of Zanzibar.
roll_miller_rear_path:
	defb 003h				; 3 entries
	defw 00000h,text_miller_water,text_miller_saliva
	defb 028h,046h,064h
; 844Bh. Roll table: Pettrovich, before Marv is reached, and again at his fight.
roll_petro:
	defb 002h				; 2 entries
	defw 00000h,text_petro_hurry
	defb 032h,064h
; 8452h. Trigger list of one talk: Natasha calls Dr. Marv in the toilet (scene 3).
call_toilet:
	defb 000h,000h		; no flags, script
	defw text_marv_natasha_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_marv_natasha_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_marv_natasha_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_marv_natasha_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_marv_natasha_05
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_marv_natasha_06
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_marv_natasha_07
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_marv_natasha_08
	defb 0ffh
; 847Ah. Trigger list of one talk: Holly about Pettrovich's past (boss_call_start 2).
call_petro_past:
	defb 000h,000h		; no flags, script
	defw text_petro_past_01
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_petro_past_02
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_petro_past_03
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_petro_past_04
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_petro_past_05
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_petro_past_06
	defb 0ffh
; 8498h. Trigger list of one talk: the fan about Night Sight (boss_call_start 1). The
; same lines are in place_calls.
call_night_sight:
	defb 000h,000h		; no flags, script
	defw text_night_sight_call_01
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_night_sight_call_02
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_night_sight_call_03
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_night_sight_call_04
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_night_sight_call_05
	defb 0ffh
; 84B1h. Trigger list of one talk: Snake and Campbell at the start of the game. Its
; texts are in pair 32/33.
call_opening:
	defb 000h,000h		; no flags, script
	defw bank_32_33.text_opening_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_04
	defb 0feh,010h,000h			; counter 16, then the script
	defw bank_32_33.text_opening_05
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_06
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_07
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_08
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_09
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_10
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_11
	defb 0feh,001h,000h			; counter 1, then the script
	defw bank_32_33.text_opening_12
	defb 0ffh
; 84EDh. Trigger list of one talk: Snake calls the helicopter after Big Boss, with Holly
; beside him (scene 7).
call_holly_back:
	defb 000h,000h		; no flags, script
	defw text_holly_back_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_back_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_back_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_back_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_holly_back_05
	defb 0feh,020h,000h			; counter 32, then the script
	defw text_holly_back_06
	defb 0ffh
; 850Bh. Trigger list of one talk: Grey Fox, before Ultrabox comes (boss_call_start 0).
call_ultrabox:
	defb 000h,000h		; no flags, script
	defw text_ultrabox_call_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ultrabox_call_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ultrabox_call_03
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ultrabox_call_04
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ultrabox_call_05
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ultrabox_call_06
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ultrabox_call_07
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_ultrabox_call_08
	defb 0ffh
; 8533h. Trigger list of one talk: Snake asks where the helicopter is (scene 8).
call_last_stand:
	defb 000h,000h		; no flags, script
	defw text_last_stand_01
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_last_stand_02
	defb 0feh,001h,000h			; counter 1, then the script
	defw text_last_stand_03
	defb 0ffh
; 8542h. Trigger list of one talk: the helicopter is there (scene 9).
call_rescue:
	defb 000h,000h		; no flags, script
	defw text_rescue_01
	defb 0feh,0a0h,000h			; counter 160, then the script
	defw text_rescue_02
	defb 0ffh
; 854Ch. Holly's first call, on pager 01 screen 03. The frequency she gives is 140.15.
text_holly_hello:
	defb type_fast
	defb speaker_holly
	text "わたし、ホーリー。。" ; I'm Holly...
	defb newline
	text "ホーリー。ホワイト・" ; Holly White.
	defb wait_key
	text "ジャーナリストとしていっかげつ前" ; A month ago, as a journalist,
	defb newline
	text "からザンジバーランドに潜入してい" ; I infiltrated Zanzibar Land
	defb newline
	text "るの・" ; and I've been here since.
	defb wait_key
	text "だから、ここのだいたいのことなら" ; So I know the lay of this place
	defb newline
	text "わかるから。。" ; pretty well...
	defb newline
	text "おやくにたてるとおもうわ・" ; I think I can help you.
	defb wait_key
	text "シュウハスウは140。15よ・" ; The frequency is 140.15.
	defb newline
	text "連絡して？。。。じゃあね" ; Will you call? ...See you.
	defb end_key
; 85D3h. Holly, in Zanzibar: what is on each floor.
text_holly_zanzibar_floors:
	defb type_fast
	defb speaker_holly
	text "ザンジバービルのコウゾウは地下2" ; The Zanzibar Building runs two floors underground
	defb newline
	text "かい、地上4かいだて・" ; and four floors above ground.
	defb wait_key
	text "1かいが中央司令室、カクノウコ、" ; 1F is the central command room, the hangar,
	defb newline
	text "エ場・" ; and the factory.
	defb wait_key
	text "2かいはデッキ、3かいはケンキュ" ; 2F is the deck, 3F is the research
	defb newline
	text "ウかいはつフロア、4かいは兵士た" ; and development floor, and 4F is the soldiers'
	defb newline
	text "ちの生かつフロア・" ; living floor.
	defb wait_key
	text "B1はブキ、ダンヤクコ、B2は水" ; B1 is weapons and ammunition, B2 is the water
	defb newline
	text "コウよ。。。じゃあね" ; reservoir. ...See you.
	defb end_key
; 865Dh. Holly, in Zanzibar: its two elevators.
text_holly_zanzibar_elevators:
	defb type_fast
	defb speaker_holly
	text "ザンジバービルにはエレベーターが" ; The Zanzibar Building has
	defb newline
	text "2本あるわ・" ; two elevators.
	defb wait_key
	text "東エレベーターが4F、3F、2F" ; The east elevator stops at 4F, 3F, 2F
	defb newline
	text "、1Fに止まり、西エレベーターは" ; and 1F. The west elevator
	defb newline
	text "2F、B1、B2にとまるの・" ; stops at 2F, B1 and B2.
	defb wait_key
	text "ここのエレベーターはOUTER" ; These elevators, unlike Outer
	defb newline
	text "HEAVENとちがって自分で" ; Heaven, have to be called
	defb newline
	text "よばないといけないのよ・" ; by you yourself.
	defb wait_key
	text "わかった？。。。じゃあね" ; Got it? ...See you.
	defb end_key
; 86E7h. Holly, in Zanzibar: the soldiers live on 4F.
text_holly_4f:
	defb type_fast
	defb speaker_holly
	text "トイレなら4Fにあるわ・" ; The toilets are on 4F.
	defb newline
	text "4Fはね兵士たちの生かつ空間な" ; 4F is the soldiers' living space,
	defb newline
	text "の" ; you see.
	defb wait_key
	text "だからサウナ、ショクドウ、ロッカ" ; So there's a sauna, a mess hall, a locker
	defb newline
	text "ールーム、シュクシャなんかがある" ; room, barracks, that sort of thing.
	defb newline
	text "の。。。じゃあね" ; ...See you.
	defb end_key
; 8738h. Holly, in Zanzibar: the dust chutes end in the waste plant on B2.
text_holly_dust_chutes:
	defb type_fast
	defb speaker_holly
	text "各かいのダストシュートはB2のゴ" ; Every floor's dust chute connects to the waste
	defb newline
	text "ミショリ場へつながっているわ・" ; disposal plant on B2.
	defb wait_key
	text "にげ道につかえるけどゴミショリキ" ; You can use it as an escape route, but watch out
	defb newline
	text "には気をつけてね。。。じゃあね" ; for the waste processor. ...See you.
	defb end_key
; 8780h. Holly, in Zanzibar and in the Tower: the children.
text_holly_children:
	defb type_fast
	defb speaker_holly
	text "ザンジバーランドには大ぜいのこど" ; Zanzibar Land is full of
	defb newline
	text "もたちがいるの・世界各こくの戦ソ" ; children. War orphans from countries
	defb newline
	text "ウコジ。。。" ; all over the world...
	defb wait_key
	text "ムジャキなこどもたちだからガイは" ; They're innocent children, so they won't
	defb newline
	text "ないわ。。。じゃあね" ; hurt you. ...See you.
	defb end_key
; 87CCh. Holly has no time: in both of her rolls, and once Metal Gear is beaten.
text_holly_busy:
	defb type_fast
	defb speaker_holly
	text "今はタイミングがわるいの！。。。" ; This is a bad time!
	defb newline
	text "あとにして、ゴメン" ; Later. Sorry.
	defb end_key
; 87EAh. Holly, in Zanzibar and in the Tower: the doors need cards.
text_holly_cards:
	defb type_fast
	defb speaker_holly
	text "ここのドアはすべてコンピュータせ" ; Every door here is under computer
	defb newline
	text "いぎょされてるの・" ; control.
	defb wait_key
	text "それぞれのICカードがないとあけ" ; You can't open one without
	defb newline
	text "られないわ。。。じゃあね" ; its IC card. ...See you.
	defb end_key
; 8825h. Holly, in Zanzibar: the map in the command room.
text_holly_map:
	defb type_fast
	defb speaker_holly
	text "司令室にはこのヨウサイのゼンボウ" ; The command room has a map of this fortress
	defb newline
	text "がわかるマップがあるわ・" ; that shows the whole layout.
	defb wait_key
	text "注意して見て。。。じゃあね" ; Look it over carefully. ...See you.
	defb end_key
; 8859h. Holly calls: they have caught her: line 1 of 6, Holly.
text_holly_caught_01:
	defb type_fast
	defb speaker_holly
	text "SNAKE！わたし。。。" ; Snake! I...
	defb newline
	text "ショウタイがばれちゃってつかまっ" ; They found out who I am and they caught
	defb newline
	text "ちゃったの！！たすけて！" ; me!! Help!
	defb wait_key
	text "。。。マルフ博士とセッショクがと" ; ...And I'd just made contact
	defb newline
	text "れたのに" ; with Dr. Marv.
	defb end_key
; 889Eh. Holly calls: they have caught her: line 2 of 6, Snake.
text_holly_caught_02:
	defb type_fast
	defb speaker_snake
	text "どこだ？！。。。場所は？" ; Where?! ...Where are you?
	defb end_key
; 88AFh. Holly calls: they have caught her: line 3 of 6, Holly.
text_holly_caught_03:
	defb type_fast
	defb speaker_holly
	text "。。。わからない・目かくしされて" ; ...I don't know. I was blindfolded,
	defb newline
	text "たから・タワービルのどこかだとお" ; so... somewhere in the tower building,
	defb newline
	text "もうけど。。。そうだわ！" ; I think. ...That's it!
	defb end_key
; 88E1h. Holly calls: they have caught her: line 4 of 6, Holly.
text_holly_caught_04:
	defb type_fast
	defb speaker_holly
	text "SNAKE！音。。。音がするの・" ; Snake! A sound... I hear a sound.
	defb newline
	text "わたしの左から。。。エレベーター" ; From my left... the sound
	defb newline
	text "の音がする・" ; of an elevator.
	defb wait_key
	text "それから。。。右からはポンプのよ" ; And from the right I hear something
	defb newline
	text "うな音がきこえるわ・前とうしろか" ; like a pump. In front of me and behind me
	defb newline
	text "らは水のながれる音がする" ; I hear water running.
	defb end_key
; 8944h. Holly calls: they have caught her: line 5 of 6, Snake.
text_holly_caught_05:
	defb type_slow
	defb speaker_snake
	text "前ごから水の音。。。右からポンプ" ; Water in front, a pump
	defb newline
	text "音。。。左からエレベーター音？" ; on the right, an elevator on the left?
	defb newline
	text "音のマップができたな" ; That makes a map of the sounds.
	defb end_key
; 897Ah. Holly calls: they have caught her: line 6 of 6, Holly.
text_holly_caught_06:
	defb type_fast
	defb speaker_holly
	text "SNAKE！かれらわたしのムセン" ; Snake! They don't seem to have noticed
	defb newline
	text "キに気がつかなかったみたい・" ; my radio.
	defb newline
	text "だけどはやくきてっ！まってるわ" ; But hurry! I'm waiting.
	defb end_key
; 89ADh. Holly, in the Tower: its floors.
text_holly_tower_floors:
	defb type_fast
	defb speaker_holly
	text "タワービルはたかさ600メートル" ; The tower building is 600 meters tall:
	defb newline
	text "、地下1F、地上1F、10F、" ; B1, 1F, 10F,
	defb newline
	text "20F、30F、40F（R）・" ; 20F, 30F, 40F (roof).
	defb wait_key
	text "20Fに北むきのベランダがある" ; There's a north-facing terrace
	defb newline
	text "わ。。じゃあね" ; on 20F. ...See you.
	defb end_key
; 89FDh. Holly, in the Tower: what it was built for.
text_holly_tower_view:
	defb type_fast
	defb speaker_holly
	text "タワービルはザンジバーランドゼン" ; The tower was built so you can look out
	defb newline
	text "イキを見わたせるように作られた軍" ; over the whole of Zanzibar Land. It's a military
	defb newline
	text "事的なキョテンよ。。。じゃあね" ; strongpoint. ...See you.
	defb end_key
; 8A36h. Holly, in the Tower: its three elevators.
text_holly_tower_elevators:
	defb type_fast
	defb speaker_holly
	text "エレベーターは3本あるわ・北エレ" ; There are three elevators. The north
	defb newline
	text "ベーターがB1、1F、10Fにと" ; elevator stops at B1, 1F and
	defb newline
	text "まり・" ; 10F.
	defb wait_key
	text "中央エレベーターが1F、20F、" ; The central elevator stops at 1F and 20F,
	defb newline
	text "南エレベーターが1F、30Fにと" ; and the south elevator stops at 1F and 30F.
	defb newline
	text "まるわ。。。じゃあね" ; ...See you.
	defb end_key
; 8A90h. Holly, in the Tower: the spiral staircase from floor 10 to 20. After Ultrabox
; it is all she says there.
text_holly_stairs:
	defb type_fast
	defb speaker_holly
	text "10Fから20Fにはラセンカイダ" ; There should be a spiral staircase
	defb newline
	text "ンがあったはず・すこしきついけど" ; from 10F to 20F. It's a climb,
	defb newline
	text "ウンドウになるわ。。じゃあね" ; but it's good exercise. ...See you.
	defb end_key
; 8AC3h. Holly, in the forest one gets lost in: a compass is no use.
text_holly_compass:
	defb type_fast
	defb speaker_holly
	text "まよいのモリはコンパスもつかえな" ; A compass is no use in the forest
	defb newline
	text "いわ。。。じゃあね" ; of confusion. ...See you.
	defb end_key
; 8AE0h. Holly, in the minefield without the detector: it is on 3F.
text_holly_detector:
	defb type_fast
	defb speaker_holly
	text "ジライタンチキなら3Fにあるわ" ; The mine detector is on 3F.
	defb newline
	text "。。。じゃあね" ; ...See you.
	defb end_key
; 8AFAh. Holly calls at the broken bridge: the terrace and the hang glider.
text_holly_glider:
	defb type_fast
	defb speaker_holly
	text "SNAKE、タワービルにパラシュ" ; Snake, the tower has a terrace for
	defb newline
	text "ートこうかクンレン用のベランダが" ; parachute-drop training,
	defb newline
	text "あったでしょ？" ; remember?
	defb wait_key
	text "そこからハングライダーがあればク" ; From there, with a hang glider, you can
	defb newline
	text "レバスをとびこえられるわ・" ; jump the crevasse.
	defb wait_key
	text "ハングライダーはザンジバービルの" ; The hang glider should be on the east side
	defb newline
	text "1Fの東にあるはずよ・" ; of 1F in the Zanzibar Building.
	defb wait_key
	text "カンシャサイの時に見たことがある" ; I saw it at the thanksgiving
	defb newline
	text "の。。。じゃあね" ; festival. ...See you.
	defb end_key
; 8B80h. The fan calls on the terrace: the wind has to come from the north.
text_fan_wind:
	defb type_fast
	defb speaker_nameless
	text "オレだ・ファンのー人だ・そこから" ; It's me. One of your fans. You can dive
	defb newline
	text "ダイブできるのは北むきのかぜがふ" ; from there only when the wind blows
	defb newline
	text "いたときだけだぜ・" ; from the north.
	defb wait_key
	text "いつもは南むきだがあるシュンカン" ; It's usually from the south. It turns
	defb newline
	text "だけかざむきがかわるんだ・" ; for just one moment.
	defb wait_key
	text "そのシュンカンをのがすな" ; Don't miss that moment.
	defb newline
	text "。。。うまくやれよ" ; ...Good luck.
	defb end_key
; 8BE7h. Holly, in the prison and near it: she knows nothing of it.
text_holly_prison:
	defb type_fast
	defb speaker_holly
	text "収容所の中のことはわたしでもわか" ; Even I don't know what goes on
	defb newline
	text "らないわ・" ; inside the prison.
	defb newline
	text "ゴメン。。。じゃあね" ; Sorry. ...See you.
	defb end_key
; 8C0Fh. Holly, in the Tower: the water pipes join the two buildings.
text_holly_water:
	defb type_fast
	defb speaker_holly
	text "ザンジバービルとタワービルのスイ" ; The Zanzibar Building and the tower
	defb newline
	text "ゲンはおなじよ・" ; share the same water supply.
	defb wait_key
	text "つまりふたつのビルはスイコウでつ" ; Which means the two buildings are connected
	defb newline
	text "ながっているということじゃない？" ; by the water pipes, doesn't it?
	defb newline
	text "。。。じゃあね" ; ...See you.
	defb end_key
; 8C55h. Holly, in the Tower: the two buildings are joined underground.
text_holly_underground:
	defb type_fast
	defb speaker_holly
	text "アオジャシンにはのってないけど" ; It isn't on the blueprints, but
	defb wait_key
	text "ザンジバービルとタワービルは地下" ; I heard a rumor from the children that the Zanzibar Building
	defb newline
	text "でつながっているっていうこどもた" ; and the tower are connected
	defb newline
	text "ちのウワサをきいたけど" ; underground.
	defb newline
	text "。。じゃあね" ; ...See you.
	defb end_key
; 8C9Eh. Holly, in the Tower: the children's hiding places.
text_holly_hiding_places:
	defb type_fast
	defb speaker_holly
	text "ザンジバーランドにはおおくのこど" ; There are a lot of children
	defb newline
	text "もたちがいるでしょう？" ; in Zanzibar Land, aren't there?
	defb wait_key
	text "だから、こどもたちが出入りできる" ; So there are plenty of small hiding places
	defb newline
	text "小さなかくれ場所がたくさんある" ; the children can get in and out of.
	defb newline
	text "のよ。。。じゃあね" ; ...See you.
	defb end_key
; 8CEDh. Holly calls at the sand: it squeaks.
text_holly_sand:
	defb type_fast
	defb speaker_holly
	text "はるばるニホンのオキナワからとり" ; Apparently it's sand they brought
	defb newline
	text "よせたなりこのすならしいわ・" ; all the way from Okinawa, in Japan.
	defb wait_key
	text "あるくとキュッ、キュッと音がして" ; It squeaks when you walk on it,
	defb newline
	text "見つかるわ・注意して" ; and they find you. Be careful.
	defb newline
	text "。。。じゃあね" ; ...See you.
	defb end_key
; 8D37h. Holly, at the Hind D: where the missiles are.
text_holly_stinger:
	defb type_fast
	defb speaker_holly
	text "タイクウミサイルはハインドDにソ" ; I heard the anti-air missiles, for arming
	defb newline
	text "ウビするためにぬまの北東のブキコ" ; the Hind D, are in the armory northeast
	defb newline
	text "にあるってきいたけど・" ; of the swamp.
	defb wait_key
	text "。。。じゃあね" ; ...See you.
	defb end_key
; 8D71h. Holly calls at the sealed door of the roof: a plastic explosive opens it.
text_holly_roof_door:
	defb type_fast
	defb speaker_holly
	text "オクジョウへのドアはシン入者をふ" ; The door to the roof was sealed
	defb newline
	text "せぐためにぬりかためられたらしい" ; to keep intruders out,
	defb newline
	text "わ・" ; they say.
	defb wait_key
	text "でもオウキュウショチだからP。B" ; But it was an emergency job, so a plastic
	defb newline
	text "でカンタンにハカイできるはずよ" ; bomb should break it easily.
	defb newline
	text "。。。じゃあね" ; ...See you.
	defb end_key
; 8DC3h. Holly, at Red Blaster: grenades are on floor 10.
text_holly_grenades:
	defb type_fast
	defb speaker_holly
	text "グレネード？" ; Grenades?
	defb newline
	text "。。。タワービルの10かいの南に" ; ...I heard they're on the south side
	defb newline
	text "あるってきいたわ。。。じゃあね" ; of the 10th floor of the tower. ...See you.
	defb end_key
; 8DEEh. Miller, in his roll: a hero and a coward.
text_miller_hero:
	defb type_fast
	defb speaker_miller
	text "エイユウとヒキョウ者のちがいはキ" ; What separates a hero from a coward
	defb newline
	text "ョウフをかんじるかどうかではない" ; is not whether he feels fear.
	defb newline
	defb wait_key
	text "キョウフをコクフクしてなすべきこ" ; It is whether he has the will to overcome
	defb newline
	text "とをするセイシン力があるかどうか" ; that fear and do what must be done.
	defb newline
	text "だ。。。OVER" ; ...Over.
	defb end_key
; 8E40h. Miller, in his roll: an obstacle strengthens the will.
text_miller_obstacle:
	defb type_fast
	defb speaker_miller
	text "ショウガイが人間のいしをつよくす" ; An obstacle strengthens
	defb newline
	text "るのだ。。。OVER" ; the will. ...Over.
	defb end_key
; 8E60h. Miller, in his roll: make the greatest effort.
text_miller_effort:
	defb type_fast
	defb speaker_miller
	text "さいごまであきらめず生きのびびる" ; To survive to the end without giving up,
	defb newline
	text "ためにサイダイゲンのドリョクをし" ; make the greatest effort
	defb newline
	text "ろ！。。。OVER" ; you can! ...Over.
	defb end_key
; 8E8Fh. Miller, in his roll: the will to live.
text_miller_will_to_live:
	defb type_fast
	defb speaker_miller
	text "サバイバルとはセイシン的ゲンカイ" ; Survival is a problem at the limit
	defb newline
	text "のモンダイで、生きのびるイシがケ" ; of the mind, and the will to live
	defb newline
	text "ッテイヨウインとなる・" ; is what decides it.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 8EC9h. Miller, in his roll: loneliness.
text_miller_loneliness:
	defb type_fast
	defb speaker_miller
	text "さびしさというのは心のスキマにし" ; Loneliness is something that creeps
	defb newline
	text "のびこんでくるものだ・" ; into a gap in the heart.
	defb newline
	text "その心のスキマはタイクツしたとき" ; That gap opens
	defb newline
	text "にできる・。。。OVER" ; when you are bored. ...Over.
	defb end_key
; 8F08h. Miller, in his roll: trust yourself.
text_miller_judgment:
	defb type_fast
	defb speaker_miller
	text "戦場でのハンダンにモハンカイトウ" ; A judgment on the battlefield has
	defb newline
	text "はない・" ; no model answer.
	defb newline
	text "自分をしんじろ・。。。OVER" ; Trust yourself. ...Over.
	defb end_key
; 8F34h. Miller, in his roll: do not play for 30 minutes after a meal.
text_miller_after_meals:
	defb type_fast
	defb speaker_miller
	text "ショクゴの30分間はゲームをさけ" ; You should stay away from the game
	defb newline
	text "るべきだ・ショウカのためイへケツ" ; for 30 minutes after a meal. Blood gathers
	defb newline
	text "エキがあつまっているのであたまの" ; in the stomach for digestion, so
	defb newline
	text "カイテンがにぶくなっている・" ; your head gets dull.
	defb wait_key
	text "注意力がもっともテイカしている時" ; That is when your attention
	defb newline
	text "間だ・だからショクゴ30分はプレ" ; is at its lowest. So avoid playing
	defb newline
	text "イをさけたほうがいい・OVER" ; for 30 minutes after a meal. Over.
	defb end_key
; 8FB2h. Miller, in his roll and on the rear path of Zanzibar: how to drink.
text_miller_water:
	defb type_fast
	defb speaker_miller
	text "水分をおぎなうさい、いちどに10" ; When you replace water, don't drink more
	defb newline
	text "0CC以上はのまない方がいい・" ; than 100 cc at a time.
	defb wait_key
	text "体内に水分をキュウシュウするとき" ; Absorbing that water
	defb newline
	text "に体おんと水おんのさだけエネルギ" ; costs energy equal to the difference
	defb newline
	text "ーをショウモウする・" ; between your body and the water.
	defb wait_key
	text "とり入れた水のオンドを体おんまで" ; You spend it bringing the water
	defb newline
	text "ひき上げるからだ・さらにケツエキ" ; up to body temperature. Your blood
	defb newline
	text "がうすくなるため、あたまのはたら" ; also thins, so your head
	defb newline
	text "きがその間、にぶる・" ; stays dull for a while.
	defb wait_key
	text "だからジュースをのみながらのプレ" ; So playing while you drink juice
	defb newline
	text "イはキケンだ・。。。OVER" ; is dangerous. ...Over.
	defb newline
	defb end_key
; 9071h. Miller, in his roll and on the rear path of Zanzibar: never spit.
text_miller_saliva:
	defb type_fast
	defb speaker_miller
	text "ダエキをのむことはあってもゼッタ" ; You may swallow your saliva,
	defb newline
	text "イにはいてはいけない・" ; but never spit it out.
	defb wait_key
	text "ジメンやハについたダエキでどのテ" ; Saliva on the ground or a leaf gives away
	defb newline
	text "イドのヒロウドかを見ぬかれるしツ" ; how tired you are, and how long
	defb newline
	text "ウカした時間もスイテイされる・" ; ago you passed.
	defb wait_key
	text "だから、エキのプラットフォームで" ; So spitting on a station
	defb newline
	text "ツバをはくのはキケンだ・" ; platform is dangerous.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 90EBh. Miller, in his roll: never picture the game over.
text_miller_conviction:
	defb type_fast
	defb speaker_miller
	text "やってしまうんだ、できるんだとい" ; Do it with the conviction
	defb newline
	text "うかんじでカクシンをもってジッコ" ; that you will, that you can,
	defb newline
	text "ウする・" ; and carry it out.
	defb wait_key
	text "セイコウした時のイメージをいだき" ; Hold the image of yourself succeeding,
	defb newline
	text "、間ちがってもGAME OVE" ; and even by mistake, never picture
	defb newline
	text "Rになった自分をソウゾウしては" ; yourself at game over.
	defb newline
	text "いけない・" ; You must not.
	defb wait_key
	text "自分をはげまし、アンジをかけるの" ; Encourage yourself. Plant
	defb newline
	text "だ・。。。OVER" ; the suggestion. ...Over.
	defb end_key
; 916Ch. Miller, in his roll: sweat, blood and tears.
text_miller_sweat:
	defb type_fast
	defb speaker_miller
	text "ながしたアセのリョウがながすチの" ; The sweat you shed reduces
	defb newline
	text "リョウをすくなくし、ながしたなみ" ; the blood you shed, and the tears
	defb newline
	text "だのリョウがGAME OVER" ; you shed reduce the game overs.
	defb newline
	text "をすくなくする・。。OVER" ; ...Over.
	defb end_key
; 91AFh. Miller, asked about the pigeon's note for the first time: digital numerals.
text_miller_wis_ohio:
	defb type_fast
	defb speaker_miller
	text "WIS。OHIO。。。" ; WIS. OHIO...
	defb newline
	text "Hだけが小文じか？" ; Only the H is lowercase?
	defb newline
	text "なるほど！これは。。。デジタルす" ; I see! These are... digital
	defb newline
	text "うじだよ・" ; numerals.
	defb wait_key
	text "SNAKE・もうわかったはずだ・" ; Snake. You must have it by now.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 91F9h. Miller, asked about the note again: read it upside down. It says 140.51.
text_miller_wis_ohio_again:
	defb type_fast
	defb speaker_miller
	text "WIS。OHIO。。。さかさによ" ; WIS. OHIO... Read it
	defb newline
	text "んでみろ・これはモジではなくてス" ; upside down. These aren't letters,
	defb newline
	text "ウジだ・MARVのシュウハスウが" ; they're digits. You'll have Marv's
	defb newline
	text "わかる・" ; frequency.
	defb wait_key
	text "ただしHが小文じなのを注意しろよ" ; But watch it: the H is lowercase.
	defb newline
	text "・アンゴウでもなんでもなかったん" ; It was never a code at all.
	defb newline
	text "だ・キミはさかさにみていただけな" ; You were only looking at it
	defb newline
	text "んだよ・" ; upside down.
	defb wait_key
	text "0140。51M。。。OVER"
	defb end_key
; 927Fh. Miller, once the snake has hatched: how to cook one.
text_miller_snake:
	defb type_fast
	defb speaker_miller
	text "スネークにこんなことをいうのはな" ; Odd thing to tell a snake,
	defb newline
	text "んだがヘビはゼッコウのショクリョ" ; but a snake makes excellent
	defb newline
	text "ウとなる・" ; food.
	defb wait_key
	text "ドクヘビならトウブをおとしてナイ" ; If it's venomous, cut off the head, gut it,
	defb newline
	text "ゾウをぬき、かわをはがしてからや" ; skin it, and then
	defb newline
	text "いてたべる・" ; cook and eat it.
	defb wait_key
	text "キセイチュウがおおいので生やけジ" ; They're full of parasites, so avoid eating one
	defb newline
	text "ョウタイでたべるのはさけた方がい" ; half raw.
	defb newline
	text "い・。。。OVER" ; ...Over.
	defb end_key
; 9300h. Miller, on the roof, after Norden on the pigeon: beans are in the B2 ration.
text_miller_beans:
	defb type_fast
	defb speaker_miller
	text "マメやこくもつならCレーションの" ; Beans and grain? They're in
	defb newline
	text "中にあるじゃないか・" ; the C rations.
	defb newline
	text "Cレーションの中でもB2ユニット" ; Of the C rations, look at what's inside
	defb newline
	text "の中身に注目してみろ・" ; the B2 unit.
	defb wait_key
	text "マメとミートボールのトマトニ、マ" ; Beans and meatballs in tomato,
	defb newline
	text "メとフランクフルトのトマトニ、ギ" ; beans and frankfurter in tomato,
	defb newline
	text "ュウニクとポテトニがメニューの中" ; and beef and potatoes. They're all
	defb newline
	text "にある・" ; on the menu.
	defb wait_key
	text "ハトをよびよせるにはジュウブンだ" ; Plenty to draw
	defb newline
	text "・。。。OVER" ; the pigeon. ...Over.
	defb end_key
; 9394h. Miller, at the acid of prison B1: it takes chocolate.
text_miller_acid:
	defb type_fast
	defb speaker_miller
	text "ノウリュウサンのタイショ法？。。" ; A way to deal with concentrated sulfuric acid?
	defb newline
	text "そうさなカセイソーダをふくむなに" ; Well, anything containing caustic soda
	defb newline
	text "かがあればチュウワできるが。。" ; would neutralize it, but...
	defb wait_key
	text "そうだっ！。。。チョコレートをも" ; That's it! ...Do you have
	defb newline
	text "ってるか？チョコレートがあればな" ; chocolate? With chocolate
	defb newline
	text "んとかなる・" ; we can manage.
	defb wait_key
	text "リュウサンはチョコレートのトウル" ; Sulfuric acid combines with the sugars
	defb newline
	text "イと化合してタンソとガムジョウ物" ; in chocolate and becomes carbon and a gum-like substance.
	defb newline
	text "になるんだ・C12H22O11。" ; C12H22O11.
	defb newline
	text "。。ニトウルイ・" ; ...A disaccharide.
	defb wait_key
	text "チョコレートをさがしてみろ" ; Look for chocolate.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9447h. Miller, at that acid again: chocolate is in the B1 ration.
text_miller_chocolate:
	defb type_fast
	defb speaker_miller
	text "そうだ！チョコレートならCレーシ" ; Right! Chocolate is in the C
	defb newline
	text "ョンの中にあるじゃないか？Cレー" ; rations, isn't it? Of the C
	defb newline
	text "ションの中でもB1ユニットに注目" ; rations, look at
	defb newline
	text "してみろ・" ; the B1 unit.
	defb wait_key
	text "チョコレートが入っている・それで" ; There's chocolate in it. With that
	defb newline
	text "リュウサンを化合できる・" ; you can bind the sulfuric acid.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 94AFh. Miller, after Norden on the hamsters: cheese is in the B3 ration.
text_miller_cheese:
	defb type_fast
	defb speaker_miller
	text "チーズなら。。。もうわかっている" ; Cheese... I think you already
	defb newline
	text "とおもうが、CレーションのB3ユ" ; know. It's in the B3
	defb newline
	text "ニットの中に入っている・" ; unit of the C rations.
	defb wait_key
	text "ネズミどもをおびきよせるにはもっ" ; Nothing better for luring
	defb newline
	text "てこいじゃないか・" ; the rats.
	defb wait_key
	text "カンケイないがチーズホンデューの" ; Nothing to do with it, but I know a good place
	defb newline
	text "おいしいミセをしってるんだが。。" ; for cheese fondue...
	defb newline
	text "今ど、たべにいこうか・" ; Want to go eat sometime?
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9534h. Miller: read the wind with a cigarette. No list or table points at it
; (docs/UNUSED.md).
unrefd_miller_wind:
	defb type_fast
	defb speaker_miller
	text "タバコでカザムキきがわかるぞ・" ; You can read the wind with a cigarette.
	defb newline
	text "うまくつかえ。。。OVER" ; Use it well. ...Over.
	defb end_key
; 9554h. Miller, while Snake has a cold.
text_miller_sneeze:
	defb type_fast
	defb speaker_miller
	text "クシャミをとめるにはコップいっぱ" ; To stop a sneeze, drink a full glass
	defb newline
	text "いの水を7カイに分けてのみ、その" ; of water in seven sips, then
	defb newline
	text "ご4ビュウカンいきをとめる・" ; hold your breath for four seconds.
	defb newline
	text "意外ときくぞ・" ; It works, surprisingly.
	defb wait_key
	text "それでもダメならカゼぐすりをのむ" ; If that fails, take
	defb newline
	text "んだな。。。OVER" ; cold medicine. ...Over.
	defb end_key
; 95AFh. Miller, at Big Boss, without lighter and spray: there must be a weapon.
text_miller_big_boss:
	defb type_fast
	defb speaker_miller
	text "SNAKE、やつはモンスターだ・" ; Snake, that thing is a monster.
	defb newline
	text "スデではかち目はない・あたまをつ" ; Bare hands won't beat it. Use your head!
	defb newline
	text "かえ！なにかブキになるのもがある" ; There has to be something you can
	defb newline
	text "はずだ" ; use as a weapon.
	defb end_key
; 95E9h. Miller, with the lighter or the spray in hand: the two make a flamethrower.
text_miller_flamethrower:
	defb type_fast
	defb speaker_miller
	text "ライターとスプレーのカンがあれば" ; A lighter and a spray can
	defb newline
	text "カエンホウシャキのかわりになるぞ" ; will stand in for a flamethrower.
	defb newline
	defb end_key
; 960Eh. Miller, at the infrared beams: cigarette smoke shows them.
text_miller_beams:
	defb type_fast
	defb speaker_miller
	text "セキガイセンセンサーはタバコのけ" ; An infrared sensor becomes visible
	defb newline
	text "むりで見えるようになる" ; in cigarette smoke.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9636h. Campbell, in his roll, and after Big Boss: fight when you should.
text_campbell_fight:
	defb type_fast
	defb speaker_campbell
	text "たたかうべき時はたたかう・たおす" ; Fight when you should fight. Finish them
	defb newline
	text "べき時はたおす・戦場とシューティ" ; when you should finish them. That's the basis
	defb newline
	text "ングゲームの基本だ。。OVER" ; of a battlefield and a shooting game. ...Over.
	defb end_key
; 9670h. Campbell, in his roll: avoid the enemy.
text_campbell_avoid:
	defb type_fast
	defb speaker_campbell
	text "ニンムはセッショクをさけることで" ; The mission is to avoid contact,
	defb newline
	text "テキをハイジョすることではない・" ; not to eliminate the enemy.
	defb newline
	text "これまで見たアクションエイガのこ" ; Forget every action movie
	defb newline
	text "とはわすれろ。。。OVER" ; you've seen. ...Over.
	defb end_key
; 96B4h. Campbell calls when the knocking is heard: it is a tap code.
text_campbell_tap_code:
	defb type_fast
	defb speaker_campbell
	text "タップ。コードだ・ベトナムのハノ" ; It's a tap code. It was widely used
	defb newline
	text "イ。ヒルトン（北ベトナムの収容所" ; at the Hanoi Hilton, the prison
	defb newline
	text "）でよくつかわれたツウシン法だ" ; in North Vietnam.
	defb wait_key
	text "もともとチョウセン戦ソウ中にシヨ" ; It was originally used during
	defb newline
	text "ウされていたものだ・トリセツにカ" ; the Korean War. The manual should explain
	defb newline
	text "イドク方法がかかれているはずだ・" ; how to decipher it.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 972Ch. Campbell, in his roll: think like the enemy commander, or like the game's
; designer.
text_campbell_think_enemy:
	defb type_fast
	defb speaker_campbell
	text "テキの立場になってかんがえろ・イ" ; Think from the enemy's position. Turn it around
	defb newline
	text "ッテンしてそのチイキをシュビする" ; and imagine you are the enemy commander
	defb newline
	text "テキの司令カンやゲームデザイナー" ; guarding that area, or the
	defb newline
	text "になったつもりでかんがえろ・" ; game's designer.
	defb wait_key
	text "見えなかったものが見えてくるはず" ; You should start to see
	defb newline
	text "だ。。。OVER" ; what you couldn't. ...Over.
	defb end_key
; 9790h. Campbell, in his roll: plan without supplies.
text_campbell_supplies:
	defb type_fast
	defb speaker_campbell
	text "ホキュウがカンゼンにできないとい" ; Make the plan on the assumption
	defb newline
	text "うジョウキョウをソウテイしてケイ" ; that you cannot fully
	defb newline
	text "カクをたてろ。。。OVER" ; resupply. ...Over.
	defb end_key
; 97C2h. Campbell calls at the fence: crawl through the gap.
text_campbell_crawl:
	defb type_fast
	defb speaker_campbell
	text "ホフクゼンシンをユウコウにつかい" ; Use a crawl well,
	defb newline
	text "、フェンスのきれ目から潜入せよ" ; and slip in through a gap in the fence.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 97F0h. Campbell, at the trucks before Zanzibar: hide under one.
text_campbell_under_truck:
	defb type_fast
	defb speaker_campbell
	text "ホフクでトラックなどの下にかくれ" ; Crawling under a truck
	defb newline
	text "ることもタイセツだ。。OVER" ; to hide matters too. ...Over.
	defb end_key
; 9814h. Campbell, at those trucks: get into one that faces north.
text_campbell_into_truck:
	defb type_fast
	defb speaker_campbell
	text "北むきのトラックには入ることがで" ; You can get into a truck
	defb newline
	text "きる。。。OVER" ; that faces north. ...Over.
	defb end_key
; 9833h. Campbell: time the searchlight and move from shadow to shadow. No list or table
; points at it (docs/UNUSED.md).
unrefd_campbell_searchlight:
	defb type_fast
	defb speaker_campbell
	text "サーチライトは動きをよみとり、タ" ; Read the searchlight's movement,
	defb newline
	text "イミングをはかってモノカゲからモ" ; time it, and move quickly from
	defb newline
	text "ノカゲへすばやくイドウしろ" ; shadow to shadow.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 986Eh. Campbell, in his roll and on a loud floor: how sound travels.
text_campbell_sound:
	defb type_fast
	defb speaker_campbell
	text "テキに発見される場合、そのだいい" ; When the enemy finds you, first
	defb newline
	text "ちはモクシによるもの・だいには音" ; it is by sight, and second
	defb newline
	text "によるものだ・" ; by sound.
	defb wait_key
	text "音はジョウオンにおいてイチビョウ" ; At ordinary temperatures sound travels
	defb newline
	text "カンにおよそ340メートルすすむ" ; about 340 meters
	defb newline
	text "・かざむきひとつでトホウもないキ" ; a second. One shift of the wind carries it
	defb newline
	text "ョリまでとどいてしまう・" ; an absurd distance.
	defb wait_key
	text "音をたてずにコウドウしろ・音をた" ; Move without making a sound. If you do,
	defb newline
	text "てたらすぐさまオウセンのかまえに" ; get ready to fight back
	defb newline
	text "はいれ。。。OVER" ; at once. ...Over.
	defb end_key
; 990Fh. Campbell, on a loud floor: crawl.
text_campbell_loud_floor:
	defb type_fast
	defb speaker_campbell
	text "足音のしそうなゆか、ジメンに" ; Watch the floors and ground
	defb newline
	text "は気をつけろ・いくら音キュウシュ" ; that will carry footsteps. However good
	defb newline
	text "ウブーツでも足音をカンゼンにけす" ; the sound-absorbing boots, they cannot
	defb newline
	text "ことはできない・" ; erase a footstep completely.
	defb wait_key
	text "そういうところではホフクゼンシン" ; In a place like that, go forward
	defb newline
	text "ですすめ。。。OVER" ; crawling. ...Over.
	defb end_key
; 996Eh. Campbell, on a loud floor: how to set the feet.
text_campbell_quiet_steps:
	defb type_fast
	defb speaker_campbell
	text "足音をちいさくするにはカカトか" ; To quiet your steps, set
	defb newline
	text "らセッチし、おやゆびのつけねのと" ; the heel down, then lower the foot
	defb newline
	text "ころまでゆっくりと下ろしてゆく" ; slowly to the base of the big toe.
	defb wait_key
	text "この方法で足音をけすことができる" ; That method can erase
	defb newline
	text "んだが。。。できんか？" ; a footstep. ...Or can it?
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 99CDh. Campbell calls before Zanzibar: go in through the duct.
text_campbell_duct:
	defb type_fast
	defb speaker_campbell
	text "ショウメンからの潜入はフカノウだ" ; Going in from the front is impossible.
	defb newline
	text "・ツウフウコウから潜入せよ" ; Infiltrate through the ventilation duct.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 99FAh. Campbell, at the Hind D: it is weak in a turn. This one leaves a mark
; (marked_scripts).
text_campbell_heli:
	defb type_fast
	defb speaker_campbell
	text "ヘリコプターの戦とうソクドはだい" ; A helicopter's combat speed is about
	defb newline
	text "たい250キロ・プロペラきのハン" ; 250 kilometers. At half the speed
	defb newline
	text "ブンのスピードでシカイにとらえら" ; of a propeller plane, it stays
	defb newline
	text "れている時間がながい・" ; in your view for a long time.
	defb wait_key
	text "ヘリコプターのジャクテンはセンカ" ; A helicopter's weak point is
	defb newline
	text "イ中だ・タイセイをととのえて、次" ; during a turn. Set yourself, and drop it
	defb newline
	text "のコウゲキに入る前におとせ！" ; before the next attack!
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9A7Bh. Campbell, at the Hind D: trust the radar, not the shadow.
text_campbell_heli_radar:
	defb type_fast
	defb speaker_campbell
	text "ヘリのインエイを気にするな・レー" ; Don't worry about the helicopter's shadow.
	defb newline
	text "ダー上のジツゾウをしんじろ・" ; Trust the real picture on the radar.
	defb newline
	text "ヘリはきみのズジョウにいるんだ・" ; The helicopter is right above you.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9AB8h. Campbell, in his roll and at three bosses: ask Kessler, on 140.93.
text_campbell_kessler:
	defb type_fast
	defb speaker_campbell
	text "よう兵やテキヘイキにかんすること" ; For mercenaries and enemy weapons,
	defb newline
	text "はヨウヘイ上がりのジョウホウヤ、" ; ask George Kessler, the intelligence man
	defb newline
	text "ジョージ。ケスラーにきいてみろ・" ; who used to be a mercenary.
	defb newline
	text "やつのしらないことはない・" ; There's nothing he doesn't know.
	defb wait_key
	text "以前、うちで軍事コモンとしてはた" ; He used to work for us
	defb newline
	text "らいていたこともある・" ; as a military advisor.
	defb newline
	text "シン用して大ジョウブな男だ・" ; A man you can trust.
	defb newline
	text "シュウハスウは140。93だ・" ; The frequency is 140.93.
	defb wait_key
	text "ジョウホウリョウはこっちもちだが" ; The information is on us,
	defb newline
	text "。。。クジラリョウリのみせのこと" ; but don't ask him about
	defb newline
	text "なんかきくなよ。。。OVER" ; a whale restaurant. ...Over.
	defb end_key
; 9B71h. Campbell, in the dark: use the other senses.
text_campbell_dark_senses:
	defb type_fast
	defb speaker_campbell
	text "やみの中ではシリョクのことはわす" ; In the dark, forget
	defb newline
	text "れろ・はかのあらゆるカンカクをと" ; your eyes. Sharpen every other sense
	defb newline
	text "ぎすましテキのソンザイをかんじと" ; and feel where the enemy
	defb newline
	text "るんだ。。。OVER" ; is. ...Over.
	defb end_key
; 9BB2h. Campbell, in the dark: find the switch.
text_campbell_light_switch:
	defb type_fast
	defb speaker_campbell
	text "デントウのスイッチをさがせ・どこ" ; Find the light switch.
	defb newline
	text "かにあるはずだ。。。OVER" ; It has to be somewhere. ...Over.
	defb end_key
; 9BD4h. Campbell, at Night Sight: listen to his steps.
text_campbell_night_sight:
	defb type_fast
	defb speaker_campbell
	text "やつの足音に注意しろ・足音で" ; Listen to his footsteps.
	defb newline
	text "やつのイチをヨソウしろ・ヘヤもユ" ; Predict where he is from them. Four kinds of room,
	defb newline
	text "カのザイシツも4シュルイ、足音も" ; four kinds of flooring,
	defb newline
	text "4シュルイだ・" ; and four kinds of footstep.
	defb wait_key
	text "テキがハッポウしたらマズル。ブラ" ; When the enemy fires, aim
	defb newline
	text "ストをねらえ・バーストのさきにや" ; at the muzzle blast. He's at the end
	defb newline
	text "つがいる。。。OVER" ; of the burst. ...Over.
	defb end_key
; 9C45h. Campbell, asked about the pigeon's note: two American states.
text_campbell_wis_ohio:
	defb type_fast
	defb speaker_campbell
	text "WIS、OHIO。。。WISはウ" ; WIS, OHIO... WIS is the abbreviation
	defb newline
	text "ィスコンシンしゅうのショウリャク" ; for the state of
	defb newline
	text "ケイ、OHIOはオハイオしゅう。" ; Wisconsin, OHIO the state of Ohio.
	defb newline
	text "。。？" ; ...?
	defb wait_key
	text "どちらもアメリカのしゅうめいだ・" ; Both are names of American states.
	defb newline
	text "マルフはアメリカにはいちどもいっ" ; Marv should never have been
	defb newline
	text "たことがないはずだが？" ; to America, though.
	defb wait_key
	text "マスター。ミラーならわかるかもし" ; Master Miller might
	defb newline
	text "れん。。。OVER" ; know. ...Over.
	defb end_key
; 9CC7h. Campbell, in his roll and about the note: ask Miller, on 140.38.
text_campbell_miller:
	defb type_fast
	defb speaker_campbell
	text "こまったことがあればマクドネル。" ; If you're in trouble, contact
	defb newline
	text "ミラーに連絡してみろ・" ; McDonnell Miller.
	defb newline
	text "もとうちのサバイバル。マスターだ" ; He was our survival master.
	defb newline
	text "・じつにやくにたつ男だ・" ; A genuinely useful man.
	defb wait_key
	text "アイデアマンでもある・かれにそう" ; He's an idea man too. You should
	defb newline
	text "だんしてみるといい・なにかカイケ" ; consult him. He'll come up
	defb newline
	text "ツアンをだしてくれるだろう・" ; with a way through.
	defb wait_key
	text "シュウハスウは140。38だ・" ; The frequency is 140.38.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9D50h. Carrie, a child, on Campbell's portrait: Papa went fishing. Nothing opens it
; (docs/UNUSED.md).
text_carrie:
	defb type_fast
	defb speaker_campbell
	text "おじちゃん、スネークさん？。。" ; Mister, Mr. Snake? ...
	defb newline
	text "わたし、キャリー・" ; I'm Carrie.
	defb newline
	text "パパはつりにいっちゃったの・" ; Papa went fishing.
	defb wait_key
	text "大ジョウブ。。。ムセンキ、もっ" ; It's all right... he took
	defb newline
	text "ていったから・" ; the radio with him.
	defb newline
	text "シュウハスウは140。99。。" ; The frequency is 140.99...
	defb newline
	text "こんどあそびにきてね・バーイ" ; Come play again. Bye.
	defb end_key
; 9DB3h. Campbell, while Snake's things burn: drop them all.
text_campbell_burning:
	defb type_fast
	defb speaker_campbell
	text "SNAKE！アイテムがもえてい" ; Snake! Your items are
	defb newline
	text "る！！すべてのソウビヒン、ブキ" ; on fire!! Drop every piece of gear
	defb newline
	text "をすてろ！時間がないぞ・スペー" ; and every weapon! There's no time.
	defb newline
	text "スキーですてるんだ！" ; Drop them with the space key!
	defb end_key
; 9DF2h. Campbell, at Big Boss: he is a madman.
text_campbell_big_boss:
	defb type_fast
	defb speaker_campbell
	text "SNAKE！BIG BOSSは" ; Snake! Big Boss
	defb newline
	text "もはやきみのジョウカンではない" ; is no longer your commanding officer.
	defb newline
	text "・ー人のキョウジンだ・わかるな" ; He is a madman. Do you understand?
	defb newline
	text "？シジョウははさむな・" ; Don't let personal feelings in.
	defb wait_key
	text "レイセイになれ・ここできみがま" ; Stay calm. You cannot
	defb newline
	text "けることはできんのだ！そしてわ" ; win here! And there is nothing
	defb newline
	text "れわれがきみにしてやれることも" ; we can do
	defb newline
	text "ない・" ; for you.
	defb wait_key
	text "全世界がきみにかかっているんだ" ; The whole world is counting
	defb newline
	text "！こううんをいのる" ; on you! I wish you luck.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9E8Ah. Campbell, where the radar is blank: Minovsky particles.
text_campbell_no_radar:
	defb type_fast
	defb speaker_campbell
	text "ミノフスキーリュウシのノウドが" ; The concentration of Minovsky particles
	defb newline
	text "たかいのでレーダーがきかないは" ; is high, so the radar
	defb newline
	text "ずだ。。。OVER" ; shouldn't work. ...Over.
	defb end_key
; 9EB6h. Campbell, in the minefield: the detector, and crawling to pick mines up.
text_campbell_mines:
	defb type_fast
	defb speaker_campbell
	text "ジライゲンはジライタンチキをつ" ; If you use the mine detector, mines
	defb newline
	text "かえばレーダー上にとうえいされ" ; show up on the radar,
	defb newline
	text "るんだが・カイシュウはホフクで" ; and you can recover one
	defb newline
	text "できる。。。OVER" ; by crawling. ...Over.
	defb end_key
; 9EF4h. Campbell calls before the Tower: travel as a package. His next frequency is on
; the photo on the back of the box of the game.
text_campbell_box:
	defb type_fast
	defb speaker_campbell
	text "おもいきって、ニモツになってみ" ; Why not try becoming
	defb newline
	text "たらどうだ？" ; a package yourself?
	defb newline
	text "トクイのダンボールで・" ; In your favorite cardboard box.
	defb wait_key
	text "これよりさきはシュウハスウをヘ" ; From here on, the frequency
	defb newline
	text "ンコウする・" ; changes.
	defb wait_key
	text "次のシュウハスウはパッケージの" ; The next frequency is on the photo
	defb newline
	text "ウラのシャシンにのっている・" ; on the back of the package.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9F58h. Campbell, beyond the crevasse: his next frequency comes by tap code.
text_campbell_tap_frequency:
	defb type_fast
	defb speaker_campbell
	text "シュウハスウをヘンコウする・" ; The frequency is changing.
	defb newline
	text "シュウハスウはタップコードでお" ; I'll send the frequency
	defb newline
	text "くる・カイドクしろ・" ; by tap code. Decipher it.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; 9F8Ch. Campbell calls in prison B1 after Pettrovich's fight: warm or cool the brooch.
text_campbell_brooch:
	defb type_fast
	defb speaker_campbell
	text "ナターシャからもらったブローチは" ; The brooch you got from Natasha
	defb newline
	text "おそらくケイジョウキオクゴウキン" ; is probably a shape-memory
	defb newline
	text "だ・" ; alloy.
	defb newline
	text "ブローチのオンドをかえてみろ・" ; Try changing the brooch's temperature.
	defb end_key
; 9FC3h. Norden, once Pettrovich has answered: he dislikes FOXHOUND's animal names. He
; says it once.
text_norden_names:
	defb type_fast
	defb speaker_norden
	text "FOX HOUNDではどうしてコ" ; In FOXHOUND, why do we use
	defb newline
	text "ードネームに動物の名前をつかうの" ; animal names as code names? To say an animal
	defb newline
	text "かね？戦場に動物がにあうというの" ; belongs on a battlefield
	defb newline
	text "は人間のおもい上がりだ・" ; is human conceit.
	defb wait_key
	text "私にはリカイできんな" ; I cannot understand it.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; A024h. Norden, on the roof: the wood pigeon likes beans.
text_norden_pigeon:
	defb type_fast
	defb speaker_norden
	text "それはデンショばとにクンレンされ" ; That is a wood pigeon trained
	defb newline
	text "たモリバトだ・ハトは全世界になん" ; as a carrier. There are no less than
	defb newline
	text "と260シュもいる・" ; 260 species of pigeon in the world.
	defb wait_key
	text "ゼンチョウはヤク40センチ、ヨー" ; About 40 centimeters long, ranging
	defb newline
	text "ロッパから南アジアにブンプする・" ; from Europe to South Asia.
	defb newline
	text "そのハトはおそらくマルフ博士が連" ; Dr. Marv probably brought
	defb newline
	text "れてきたものだろう・" ; that one with him.
	defb wait_key
	text "ハトは物音にビンカンでショウシン" ; Pigeons are timid and sensitive
	defb newline
	text "者だ・ちかづくとケハイでとび立っ" ; to noise. Come close and it takes off
	defb newline
	text "てしまう・そのくせ、ごうつくばり" ; at the slightest sign. And yet it is
	defb newline
	text "の大ぐらい・" ; a greedy glutton.
	defb wait_key
	text "シュショクはこくもつ。。。" ; Its staple is grain...
	defb newline
	text "そうだ！マメかポテトがあればおび" ; That's it! Beans or a potato
	defb newline
	text "きよせられるぞ・" ; will lure it.
	defb wait_key
	text "わたしは今、ポテトのLサイズをた" ; I've just ordered
	defb newline
	text "のんだところだ・。。。わるいな・" ; a large potato. ...Sorry.
	defb newline
	text "戦場にハンバーガーやさんはないわ" ; There are no hamburger stands
	defb newline
	text "な？。。。OVER" ; on a battlefield, are there? ...Over.
	defb end_key
; A13Fh. Norden, with an egg that has not hatched: he can't tell which it is.
text_norden_eggs:
	defb type_fast
	defb speaker_norden
	text "きみのハナシだけではなんのタマゴ" ; From your description alone I can't tell
	defb newline
	text "かわからんな・ハチュウルイかチョ" ; what egg it is. It is certainly
	defb newline
	text "ウルイのタマゴであることはたしか" ; a reptile's or a bird's egg,
	defb newline
	text "だが。。。" ; but...
	defb wait_key
	text "あっそうそう、おでんのタマゴはキ" ; Oh, and an oden egg must be white
	defb newline
	text "リクチはしろでなければいけないが" ; at the cut,
	defb newline
	text "あじはしみていなければならない・" ; but the flavor has to have soaked in.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; A1B5h. The end of a text, a second time. No list or table points at it.
unrefd_over_1:
	text "。。。OVER"
	defb end_key
; A1BDh. The same end again.
unrefd_over_2:
	text "。。。OVER"
	defb end_key
; A1C5h. The same end again.
unrefd_over_3:
	text "。。。OVER"
	defb end_key
; A1CDh. Norden, once the owl has hatched and before it hoots.
text_norden_owl:
	defb type_fast
	defb speaker_norden
	text "それはザンジバー。モリフクロウだ" ; That's a Zanzibar wood owl.
	defb newline
	text "よ・フクロウはしってのとうり、ヤ" ; As you know, an owl is a nocturnal
	defb newline
	text "コウセイのニクショクチョウで全世" ; bird of prey, and there are about
	defb newline
	text "界にやく120シュいる・" ; 120 species in the world.
	defb wait_key
	text "ザンジバーモリフクロウはゼンチョ" ; The Zanzibar wood owl is
	defb newline
	text "ウが20センチ、中央アジアだけに" ; 20 centimeters long and lives only
	defb newline
	text "セイソクする・" ; in Central Asia.
	defb wait_key
	text "タマゴはしろ、2から7ニチカンカ" ; The eggs are white. She lays them over
	defb newline
	text "クでうみ、ホウランはメスだけがお" ; two to seven days, and only the female
	defb newline
	text "こなう・イデンシカイリョウにより" ; incubates. Genetic modification makes
	defb newline
	text "スウジツカンでタマゴがかえる・" ; the eggs hatch in a few days.
	defb wait_key
	text "このフクロウはヤコウセイでしかも" ; This owl is nocturnal, and it calls
	defb newline
	text "セイカクにニチボツゴ、なくことか" ; exactly after sunset,
	defb newline
	text "らザンジバーランドでは時計がわり" ; so in Zanzibar Land they use it
	defb newline
	text "にしているらしい・" ; as a clock.
	defb wait_key
	text "いちど、なにかのリユウでないたフ" ; Once, for some reason, someone mistook
	defb newline
	text "クロウのコエにかんちがいして夜を" ; the owl's call and took night
	defb newline
	text "ひるとまちがえたことがあるくらい" ; for day.
	defb newline
	text "だ。。。OVER" ; ...Over.
	defb end_key
; A2FDh. Norden, once the snake has hatched: it eats the rations.
text_norden_snake:
	defb type_fast
	defb speaker_norden
	text "おそらくボアのイッシュだろう・ヤ" ; Probably a kind of boa. Nocturnal,
	defb newline
	text "コウセイでセイシツはおとなしい・" ; and mild-tempered.
	defb newline
	text "だがヘビはおおぐらいだからな・な" ; But a snake is a glutton.
	defb newline
	text "んでもたべるぞ・" ; It eats anything.
	defb wait_key
	text "とくにレーションなんかはコウブツ" ; A ration in particular would be
	defb newline
	text "だろうな・はやくすてた方がいい・" ; a treat. Better throw it away soon.
	defb newline
	text "スペース。キーですてるんだ・" ; Use the space key.
	defb wait_key
	text "ヘビがタマゴのカラのところに来た" ; Throw it when the snake comes
	defb newline
	text "時にすてろ・。。。OVER" ; for the eggshell. ...Over.
	defb end_key
; A38Eh. Norden on the Zanzibar hamster (kind_hamster): cheese lures it out.
text_norden_hamster:
	defb type_fast
	defb speaker_norden
	text "それは、モウドクをもつといわれる" ; That would be the Zanzibar hamster,
	defb newline
	text "ザンジバーハムスターじゃないかな" ; said to carry a fierce poison.
	defb newline
	text "ネズミは全世界に1183シュ・" ; There are 1,183 species of rat in the world.
	defb wait_key
	text "その中でハムスターはゲッシルイ、" ; Of those, the hamster is a rodent
	defb newline
	text "ネズミカにぞくし、タイチョウ25" ; of the mouse family, 25
	defb newline
	text "から28センチ、西ヨーロッパから" ; to 28 centimeters long, from western Europe
	defb newline
	text "シベリア、イラクにすんでいる・" ; to Siberia and Iraq.
	defb wait_key
	text "そのヘンシュはハムスターのイエネ" ; That variant is a hamster
	defb newline
	text "ズミ化したものだろう・イエネズミ" ; turned house mouse. A house mouse
	defb newline
	text "はケイカイ心がつよく、人前ではス" ; is very wary, and never comes
	defb newline
	text "からでることはない・" ; into the open in front of people.
	defb wait_key
	text "。。。シュショクはチーズ・" ; ...Its staple is cheese.
	defb newline
	text "そうだ！？チーズだ・チーズがあれ" ; That's it! Cheese. With cheese
	defb newline
	text "ばおびき出せるぞ！！" ; you can lure it out!!
	defb newline
	text "チーズをもっとらんか？？" ; Don't you have cheese??
	defb wait_key
	text "ザンネンだ・わたしは今、タクハイ" ; Too bad. I've just ordered
	defb newline
	text "ビンのピザを注文したところだ・" ; a delivered
	defb newline
	text "すまん。。。OVER" ; pizza. Sorry. ...Over.
	defb end_key
; A4B3h. Dr. Marv answers, and Snake does not understand him: line 1 of 2, Dr. Marv.
text_marv_czech_01:
	defb type_fast
	defb speaker_marv
	text "メニャー ザビート マルフ・" ; My name is Marv.
	defb newline
	text "シュトー ナム ジェラーチ？ムィ" ; What should we do? We
	defb newline
	text "ハチーム ミーラ・" ; want peace.
	defb wait_key
	text "ムィ イスラルニャー エム" ; We are doing
	defb newline
	text "スボィ ドルト・ナジョー " ; our duty. We must
	defb newline
	text "ユースィ、シュトー アン" ; leave, because he
	defb newline
	text "イリジョート・" ; is coming.
	defb wait_key
	text "モィ タヴァーリシィ。。。" ; My comrade...
	defb end_key
; A51Eh. Dr. Marv answers, and Snake does not understand him: line 2 of 2, Snake.
text_marv_czech_02:
	defb type_fast
	defb speaker_snake
	text "。。。なんのことだ？。。。" ; ...What was that? ...
	defb newline
	text "さっぱりわからん・ペトロヴィッチ" ; I didn't understand a word. Shall I ask
	defb newline
	text "にきいてみようか" ; Pettrovich?
	defb end_key
; A548h. Pettrovich answers for the first time: line 1 of 24, Pettrovich.
text_petro_first_01:
	defb type_fast
	defb speaker_petro
	text "おう、わかってくれたか。。。" ; Oh, you understood...
	defb newline
	text "タップ。コードの意味を" ; the meaning of the tap code.
	defb end_key
; A567h. Pettrovich answers for the first time: line 2 of 24, Snake.
text_petro_first_02:
	defb type_slow
	defb speaker_snake
	text "マルフ博士？" ; Dr. Marv?
	defb end_key
; A572h. Pettrovich answers for the first time: line 3 of 24, Pettrovich.
text_petro_first_03:
	defb type_fast
	defb speaker_petro
	text "ひしぶりだな、" ; It's been a while,
	defb newline
	text "SOLID SNAKE！" ; Solid Snake!
	defb end_key
; A589h. Pettrovich answers for the first time: line 4 of 24, Snake.
text_petro_first_04:
	defb type_fast
	defb speaker_snake
	text "ペトロビッチ博士？" ; Dr. Pettrovich?
	defb newline
	text "。。。どうして！" ; ...How?!
	defb end_key
; A5A0h. Pettrovich answers for the first time: line 5 of 24, Pettrovich.
text_petro_first_05:
	defb type_fast
	defb speaker_petro
	text "マルフとわしはプラハの学会でよく" ; Marv and I often met
	defb newline
	text "会っていた・ことばこそ通じないが" ; at conferences in Prague. We could not speak,
	defb newline
	text "いっしゅの学者なかまじゃった・" ; but we were colleagues of a sort.
	defb wait_key
	text "わしもマルフといっしょにアメリカ" ; I was caught by the people here
	defb newline
	text "ホウモンのさい、ここの連中につか" ; together with Marv, on our visit
	defb newline
	text "まったのじゃ・" ; to America.
	defb end_key
; A606h. Pettrovich answers for the first time: line 6 of 24, Snake.
text_petro_first_06:
	defb type_fast
	defb speaker_snake
	text "マルフ博士は？" ; Dr. Marv?
	defb end_key
; A612h. Pettrovich answers for the first time: line 7 of 24, Pettrovich.
text_petro_first_07:
	defb type_fast
	defb speaker_petro
	text "かれはすうじつ前、ここからタワー" ; A few days ago he was moved
	defb newline
	text "ビルにうつされた・ここから北にす" ; from here to the tower.
	defb newline
	text "うキロのところにあるたかいビルじ" ; A tall building a few kilometers
	defb newline
	text "ゃ" ; north of here.
	defb end_key
; A64Bh. Pettrovich answers for the first time: line 8 of 24, Snake.
text_petro_first_08:
	defb type_fast
	defb speaker_snake
	text "くそっ、またておくれかっ！" ; Damn, too late again!
	defb newline
	text "マルフはタワービル。。。" ; Marv is in the tower...
	defb end_key
; A668h. Pettrovich answers for the first time: line 9 of 24, Pettrovich.
text_petro_first_09:
	defb type_fast
	defb speaker_petro
	text "SNAKE、わしがいかされている" ; Snake, can you guess
	defb newline
	text "ケントウがつくか？" ; why they've kept me alive?
	defb end_key
; A685h. Pettrovich answers for the first time: line 10 of 24, Snake.
text_petro_first_10:
	defb type_fast
	defb speaker_snake
	text "。。。あんたがヒツヨウだからだ・" ; ...Because they need you.
	defb newline
	text "。。。すると？？" ; ...And so??
	defb end_key
; A6A1h. Pettrovich answers for the first time: line 11 of 24, Pettrovich.
text_petro_first_11:
	defb type_fast
	defb speaker_petro
	text "そう。。。METAL GEARじ" ; Yes... Metal Gear,
	defb newline
	text "ゃよ・SNAKE・" ; Snake.
	defb newline
	text "あるのじゃ、あれが。。。ここに・" ; It exists. That thing... here.
	defb newline
	defb wait_key
	text "あたらしいMETAL GEARは" ; The new Metal Gear
	defb newline
	text "すでにカンセイしておる・3年前、" ; is already complete. Three years ago,
	defb newline
	text "あんたがハカイしたのはたんなるシ" ; what you destroyed was only
	defb newline
	text "サクヒン。。。" ; a prototype...
	defb wait_key
	text "今では、あのスウバイものパワーを" ; Now they have built an improved type
	defb newline
	text "ひめたカイリョウタイプが作られ、" ; with several times the power,
	defb newline
	text "さらにそのケイリョウ化タイプのリ" ; and a lightened version of it
	defb newline
	text "ョウサンもすすめられている・" ; is going into mass production.
	defb end_key
; A752h. Pettrovich answers for the first time: line 12 of 24, Snake.
text_petro_first_12:
	defb type_fast
	defb speaker_snake
	text "すると、あのハイキ用カクチョゾウ" ; Then that attack on the nuclear
	defb newline
	text "コシュウゲキはMETAL GEA" ; storage depot was Metal
	defb newline
	text "Rが。。。" ; Gear...
	defb end_key
; A77Dh. Pettrovich answers for the first time: line 13 of 24, Pettrovich.
text_petro_first_13:
	defb type_fast
	defb speaker_petro
	text "その通り・METAL GEARは" ; Exactly. Metal Gear is
	defb newline
	text "カクトウサイホコウセンシャじゃ・" ; a walking tank that carries nuclear warheads.
	defb newline
	text "こいつのジツリョクはカクをトウサ" ; Its real power shows only
	defb newline
	text "イしてはじめてハッキされる・" ; once the nukes are loaded.
	defb wait_key
	text "ザンジバーランドは世界でユイイツ" ; Zanzibar Land is the only place in the world
	defb newline
	text "カクをテに入れた・その上、ダイタ" ; that has got hold of nukes. On top of that,
	defb newline
	text "イエネルギーであるOILIXを" ; they mean to take OILIX,
	defb newline
	text "わがものにしようとしている・" ; the alternative energy, for themselves.
	defb wait_key
	text "SNAKE。。。ここまで言えば、" ; Snake... if I have said this much,
	defb newline
	text "こいつらのクロマクが見えてきたじ" ; you can see who is
	defb newline
	text "ゃろう？" ; behind them, can't you?
	defb end_key
; A830h. Pettrovich answers for the first time: line 14 of 24, Snake.
text_petro_first_14:
	defb type_slow
	defb speaker_snake
	text "BIG。。。BOSS？？"
	defb end_key
; A83Fh. Pettrovich answers for the first time: line 15 of 24, Pettrovich.
text_petro_first_15:
	defb type_fast
	defb speaker_petro
	text "やつじゃ！やつはMETAL GE" ; It's him! He means to seize the world
	defb newline
	text "ARとOILIXで世界をにぎろう" ; with Metal Gear and OILIX.
	defb newline
	text "とたくらんどる・やつらにわたして" ; We must not let them have it!
	defb newline
	text "はならん！OILIXを・" ; Not OILIX.
	defb wait_key
	text "カガクは人ごろしのためだけにある" ; Science does not exist only
	defb newline
	text "のではない・マルフはイシはつよい" ; for killing. Marv's will is strong,
	defb newline
	text "がシンゾウがよわい・いそいでくれ" ; but his heart is weak. Please
	defb newline
	text "っ！" ; hurry!
	defb wait_key
	text "やつらのゴウモンにいつまでたえら" ; I don't know how long he can endure
	defb newline
	text "れるかわからん" ; their torture.
	defb end_key
; A8D3h. Pettrovich answers for the first time: line 16 of 24, Snake.
text_petro_first_16:
	defb type_fast
	defb speaker_snake
	text "ヤクヒンをつかわれるとヤッカイだ" ; It will be trouble if they
	defb newline
	text "な" ; use drugs on him.
	defb end_key
; A8E8h. Pettrovich answers for the first time: line 17 of 24, Pettrovich.
text_petro_first_17:
	defb type_fast
	defb speaker_petro
	text "マルフはわたしと同じ、コガタムセ" ; Marv, like me, should have a miniature
	defb newline
	text "ンキを体内にもっているはずだ・同" ; radio inside his body. A woman agent
	defb newline
	text "コウしていたSTBの女エージェン" ; of the STB, who was with him,
	defb newline
	text "トがわたしてくれたものじゃ・" ; gave it to him.
	defb wait_key
	text "シュウハスウがわかればフツウのム" ; If you know the frequency, an ordinary
	defb newline
	text "センキで連絡できる" ; radio can reach him.
	defb end_key
; A94Eh. Pettrovich answers for the first time: line 18 of 24, Snake.
text_petro_first_18:
	defb type_fast
	defb speaker_snake
	text "ペトロビッチ、" ; Pettrovich,
	defb newline
	text "あんたはどうする？" ; what will you do?
	defb end_key
; A962h. Pettrovich answers for the first time: line 19 of 24, Pettrovich.
text_petro_first_19:
	defb type_fast
	defb speaker_petro
	text "きみとわしをへだてるカベはチョバ" ; What separates you and me is
	defb newline
	text "ムプレートじゃ・バクハはフカノウ" ; Chobham plate. It cannot be blown.
	defb newline
	text "じゃ・わしはほっといて、マルフを" ; Leave me, and save
	defb newline
	text "たすけてくれ・SNAKE" ; Marv. Snake.
	defb end_key
; A9A4h. Pettrovich answers for the first time: line 20 of 24, Snake.
text_petro_first_20:
	defb type_fast
	defb speaker_snake
	text "わかった・あとでむかえにくる" ; Understood. I'll come back for you.
	defb end_key
; A9B5h. Pettrovich answers for the first time: line 21 of 24, Pettrovich.
text_petro_first_21:
	defb type_slow
	defb speaker_petro
	text "SNAKE？"
	defb end_key
; A9BEh. Pettrovich answers for the first time: line 22 of 24, Pettrovich.
text_petro_first_22:
	defb type_fast
	defb speaker_petro
	text "むすめのエレンがきみのファンでね" ; My daughter Ellen is a fan of yours.
	defb newline
	text "・なかなかケッコンせん・こまった" ; She simply will not marry. It is
	defb newline
	text "もんだ・" ; a problem.
	defb wait_key
	text "。。。それからわしのユウジンでヨ" ; ...Also, a friend of mine,
	defb newline
	text "ゼフ。ノルデンという動物学者がこ" ; a zoologist named Josef Norden,
	defb newline
	text "の地方にすんでいるのじゃ・シュウ" ; lives in this region. You can talk
	defb newline
	text "ハスウ140。40ではなせる・" ; on frequency 140.40.
	defb wait_key
	text "動物にかんすることなら力になって" ; Anything about animals, he should
	defb newline
	text "くれるじゃろう。。。" ; be able to help with...
	defb end_key
; AA4Fh. Pettrovich answers for the first time: line 23 of 24, Snake.
text_petro_first_23:
	defb type_fast
	defb speaker_snake
	text "大ジョウブだ・むすめのケッコンシ" ; It's all right. I'll come for you
	defb newline
	text "キには間に合うようにむかえにくる" ; in time for your daughter's wedding.
	defb newline
	defb end_key
; AA77h. Pettrovich answers for the first time: line 24 of 24, Pettrovich.
text_petro_first_24:
	defb type_slow
	defb speaker_petro
	text "ありがとう・SNAKE。。。" ; Thank you, Snake...
	defb end_key
; AA88h. Pettrovich on Natasha, who can speak with Marv: line 1 of 11, Pettrovich.
text_natasha_clue_01:
	defb type_fast
	defb speaker_petro
	text "マルフはチェコごとスロバキアごし" ; Marv speaks only Czech
	defb newline
	text "かはなせん・それにケイカイ心がつ" ; and Slovak. And he is the cautious
	defb newline
	text "よいタイプ、こんなジョウキョウで" ; type, all the more so
	defb newline
	text "はなおさらじゃ" ; in a situation like this.
	defb end_key
; AAC6h. Pettrovich on Natasha, who can speak with Marv: line 2 of 11, Snake.
text_natasha_clue_02:
	defb type_fast
	defb speaker_snake
	text "あんたは、ペトロビッチ？" ; You're Pettrovich?
	defb end_key
; AAD5h. Pettrovich on Natasha, who can speak with Marv: line 3 of 11, Pettrovich.
text_natasha_clue_03:
	defb type_fast
	defb speaker_petro
	text "わしはロシアごとえいごしかはなせ" ; I speak only Russian
	defb newline
	text "ん。。。" ; and English...
	defb newline
	text "そうじゃ！" ; That's it!
	defb newline
	text "ナターシャならはなせる" ; Natasha can speak with him.
	defb end_key
; AAFFh. Pettrovich on Natasha, who can speak with Marv: line 4 of 11, Snake.
text_natasha_clue_04:
	defb type_slow
	defb speaker_snake
	text "ナターシャ？" ; Natasha?
	defb newline
	text "。。。あんたらをゴエイしてきたS" ; ...The woman from the STB
	defb newline
	text "TBの女か？" ; who was guarding you?
	defb end_key
; AB21h. Pettrovich on Natasha, who can speak with Marv: line 5 of 11, Pettrovich.
text_natasha_clue_05:
	defb type_fast
	defb speaker_petro
	text "カノジョならコトバもわかるし、マ" ; She understands the language, and Marv
	defb newline
	text "ルフも気をゆるしているはず" ; should be willing to relax with her.
	defb end_key
; AB43h. Pettrovich on Natasha, who can speak with Marv: line 6 of 11, Snake.
text_natasha_clue_06:
	defb type_fast
	defb speaker_snake
	text "ぶじなのか？その女" ; Is she safe? That woman.
	defb end_key
; AB50h. Pettrovich on Natasha, who can speak with Marv: line 7 of 11, Pettrovich.
text_natasha_clue_07:
	defb type_fast
	defb speaker_petro
	text "大じょうぶ、ナターシャはふつうの" ; She's fine. Natasha is no
	defb newline
	text "女ではない・プロのエージェントじ" ; ordinary woman. A professional
	defb newline
	text "ゃ・" ; agent.
	defb wait_key
	text "わしらがつかまった時、かのじょだ" ; When we were caught, she alone
	defb newline
	text "けはなんとかテキのユニフォームを" ; managed to steal an enemy uniform
	defb newline
	text "ぬすんでにげることができたんじゃ" ; and managed to escape.
	defb newline
	text "・" ; She did.
	defb wait_key
	text "きっとキカイをうかがってこのザン" ; She must be hiding somewhere
	defb newline
	text "ジバーランドのどこかにセンプクし" ; in this Zanzibar Land,
	defb newline
	text "ているはずじゃ・" ; waiting for her chance.
	defb end_key
; ABDAh. Pettrovich on Natasha, who can speak with Marv: line 8 of 11, Snake.
text_natasha_clue_08:
	defb type_fast
	defb speaker_snake
	text "カノジョもムセンキを？" ; Does she have a radio too?
	defb end_key
; ABE8h. Pettrovich on Natasha, who can speak with Marv: line 9 of 11, Pettrovich.
text_natasha_clue_09:
	defb type_fast
	defb speaker_petro
	text "いや、つかまった時に真っさきにう" ; No. It was the first thing they took
	defb newline
	text "ばわれた。。。わかるのはかのじょ" ; when she was caught. ...All I know
	defb newline
	text "もテキのユニホームをきていること" ; is that she is also wearing
	defb newline
	text "だけじゃ" ; an enemy uniform.
	defb end_key
; AC24h. Pettrovich on Natasha, who can speak with Marv: line 10 of 11, Snake.
text_natasha_clue_10:
	defb type_slow
	defb speaker_snake
	text "てがかりはなしか。。。" ; So the only clue is that she's a woman...
	defb end_key
; AC32h. Pettrovich on Natasha, who can speak with Marv: line 11 of 11, Pettrovich.
text_natasha_clue_11:
	defb type_slow
	defb speaker_petro
	text "てがかりはかのじょが女ということ" ; The clue is that she is a woman.
	defb newline
	text "じゃ・たとえテキのカッコウをして" ; Even if she is dressed
	defb newline
	text "いようとも。。。このヨウサイに女" ; as the enemy. ...There are no women
	defb newline
	text "兵士はいないからの・" ; soldiers in this fortress.
	defb wait_key
	text "それがてがかりじゃ" ; That is the clue.
	defb end_key
; AC80h. Pettrovich on Natasha: wait at the women's toilets. The last line of his talk
; about her, and his answer from then on until she is met.
text_petro_toilets:
	defb type_fast
	defb speaker_petro
	text "ナターシャは女じゃ・女しかいけな" ; Natasha is a woman. Why not wait
	defb newline
	text "い場所でまちぶせてはどうじゃ？" ; where only a woman can go?
	defb newline
	text "たとえば女子トイレとか。。。" ; The women's toilets, for instance...
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; ACC0h. The end of the text before it, a second time. No list or table points at it.
unrefd_over_4:
	text "。。。OVER"
	defb end_key
; ACC8h. Pettrovich, in his roll: hurry to Marv.
text_petro_hurry:
	defb type_fast
	defb speaker_petro
	text "SNAKE、マルフはまだみつから" ; Snake, you still haven't
	defb newline
	text "んか？。。。きっとせめられている" ; found Marv? ...They must be
	defb newline
	text "にちがいない・はやくたすけてやっ" ; torturing him. Hurry
	defb newline
	text "てくれ・。。。OVER" ; and save him. ...Over.
	defb end_key
; AD09h. Kessler on Black Color, once his fight has started.
text_kessler_black_color:
	defb type_fast
	defb speaker_kessler
	text "BLACK COLORか。。" ; Black Color...
	defb newline
	text "2年ぐれぇ前からこの世界で有名に" ; He's been getting famous in this world
	defb newline
	text "なってきたやつだ・以前のケイレキ" ; for about two years. I don't know
	defb newline
	text "はわからねぇ・" ; his record before that.
	defb wait_key
	text "NASAのタイチキュウ外カンキ" ; A high-tech ninja out of NASA's
	defb newline
	text "ョウトクシュブタイ出身のハイテ" ; special unit for environments
	defb newline
	text "クニンジャだ・" ; beyond Earth.
	defb wait_key
	text "フライング。スターとスピーディー" ; He specializes in a flying-star
	defb newline
	text "なコウゲキを得意としている" ; and speedy attacks.
	defb wait_key
	text "いいな、やつはオレたちみてぇな" ; Listen, he isn't a professional
	defb newline
	text "プロの戦ソウやじゃねぇ、エリート" ; mercenary like us. He's an elite
	defb newline
	text "のうちゅうやさんだ・" ; astronaut.
	defb wait_key
	text "だからかえってシマツがわりい・" ; Which makes him harder to deal with.
	defb newline
	text "プロの動きはヨソクできるがよ、ア" ; You can predict a professional,
	defb newline
	text "マチュアの動きはそうはいかねぇ" ; but not an amateur.
	defb wait_key
	text "SNAKE、まずはあんたのおてな" ; Snake, shall I have a look
	defb newline
	text "みハイケンといくか。。。" ; at what you can do...
	defb wait_key
	text "キタイしてるぜ、" ; I'm expecting a lot,
	defb newline
	text "ローンレンジャー。。。OVER" ; Lone Ranger. ...Over.
	defb end_key
; AE2Fh. Kessler on Running Man, once his fight has started: mines.
text_kessler_running_man:
	defb type_fast
	defb speaker_kessler
	text "RUNNING MANか。。" ; Running Man...
	defb newline
	text "もとバルセロナ。オリンピックのタ" ; A former short-distance runner
	defb newline
	text "ンキョリランナーだ・100メート" ; from the Barcelona Olympics. He runs
	defb newline
	text "ルを9、69ビョウではしる・" ; 100 meters in 9.69 seconds.
	defb wait_key
	text "ドーピングでリクジョウキョウカイ" ; Doping got him thrown out
	defb newline
	text "からツイホウされ、ヨーロッパのテ" ; of the track federation, and he joined
	defb newline
	text "ロリズムにサンカした・" ; the terrorism in Europe.
	defb wait_key
	text "とてもあんたの足ではおいつけね" ; Your legs will never
	defb newline
	text "ぇぜ・まさにチータとヘビだ・こい" ; catch him. A cheetah and a snake. The only way
	defb newline
	text "つをやるにはトラップをしかけてお" ; to take him is to set
	defb newline
	text "いこむしかねぇ・" ; a trap.
	defb wait_key
	text "やつのコース上にしかければ見こみ" ; Set it on his route
	defb newline
	text "はある・" ; and you have a chance.
	defb wait_key
	text "。。。ただし、ガスがまわる前にな" ; ...But before the gas
	defb newline
	text "・大事なのはよ、やつの足のはや" ; spreads. What matters is using
	defb newline
	text "さをぎゃくにりようするんだ" ; his speed against him.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; AF2Eh. Kessler on the Hind D: anti-air missiles.
text_kessler_hind:
	defb type_fast
	defb speaker_kessler
	text "HIND。Dか。。。" ; Hind D...
	defb newline
	text "この名前をきいただけでだいの男た" ; Grown men chill
	defb newline
	text "ちがキモをひやす・" ; just hearing the name.
	defb wait_key
	text "へへ。。セキサイジュウリョウ1マ" ; Heh... maximum weight
	defb newline
	text "ン2センキロ、サイコウジソク25" ; 12,000 kilos, top speed
	defb newline
	text "0キロ、サイコウコウド4500メ" ; 250 kilometers, ceiling 4,500
	defb newline
	text "ートル・" ; meters.
	defb wait_key
	text "ミサイル、バルカンホウをそなえ、" ; Missiles, a Vulcan cannon,
	defb newline
	text "チタニウムソウコウバンでまもられ" ; and titanium armor plate.
	defb newline
	text "た空のかい物・" ; A monster of the sky.
	defb wait_key
	text "コウドからのショウシャをされたら" ; If it opens up on you
	defb newline
	text "ひとたまりもねぇ・" ; from altitude, you won't last a moment.
	defb wait_key
	text "出会えばサイゴ、かち目なんぞねぇ" ; Meet one and that's the end. No chance
	defb newline
	text "。。。と言いてぇところだが、タイ" ; of winning... is what I'd like to say,
	defb newline
	text "クウミサイルのトウジョウでジジョ" ; but anti-air missiles have changed
	defb newline
	text "ウはかわってきた・" ; the situation.
	defb wait_key
	text "タイクウミサイルがあれば、このカ" ; With an anti-air missile you can
	defb newline
	text "イチョウをおとすことができるぜ" ; bring this monster bird down.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; B042h. Kessler on Red Blaster: grenades.
text_kessler_red_blaster:
	defb type_fast
	defb speaker_kessler
	text "RED BLASTERか。" ; Red Blaster.
	defb newline
	text "あかいバクハマとしてしられるソ" ; Known as the Red Mad Bomber.
	defb newline
	text "ビエトのルムンバ大学出のアンサ" ; An assassination specialist elite
	defb newline
	text "ツ専門エリートだ・" ; out of the Soviet Lumumba University.
	defb wait_key
	text "やつのてはブービートラップをは" ; He lays booby traps
	defb newline
	text "りめぐらし、あいてのあしどめを" ; all around, pins his opponent
	defb newline
	text "しておいてからトクイのグレネー" ; down, then finishes them with his favorite
	defb newline
	text "ド。ランチャーでとどめをさす・" ; grenade launcher.
	defb wait_key
	text "SNAKE、グレネードにはグレ" ; Snake, answer grenades
	defb newline
	text "ネードでオウタイしろ！やつもま" ; with grenades! He too
	defb newline
	text "た、なにかのショウヘキに身をか" ; will be hiding behind
	defb newline
	text "くしているはず・" ; some barrier.
	defb wait_key
	text "グレネードならそんな所でもコウ" ; A grenade can hit him
	defb newline
	text "ゲキできるぜ・。。。OVER" ; even there. ...Over.
	defb end_key
; B11Bh. Kessler on Ultrabox: one at a time.
text_kessler_ultrabox:
	defb type_fast
	defb speaker_kessler
	text "ULTRABOXか。。。" ; Ultrabox...
	defb newline
	text "SAS、GSG9、UDT出以者で" ; An assassination unit formed from men
	defb newline
	text "コンセイされたミッシツ専門のアン" ; out of SAS, GSG9 and UDT,
	defb newline
	text "サツブタイだ・" ; specialists in closed rooms.
	defb wait_key
	text "どいつも戦ソウのプロだ・やつらは" ; Every one of them is a professional of war.
	defb newline
	text "まばたきひとつせずに人をころす・" ; They kill without
	defb newline
	text "同時にあいてにしてはふりだ・" ; a blink. A bad match to face together.
	defb wait_key
	text "ー人ずつ、かたずけるのがベストだ" ; Best to finish them
	defb newline
	text "ぜ。。。OVER" ; one at a time. ...Over.
	defb end_key
; B1A9h. Kessler on Predator.
text_kessler_predator:
	defb type_fast
	defb speaker_kessler
	text "PREDATORか。。。" ; Predator...
	defb newline
	text "もとレックス。コマンド出身のハン" ; A hunter out of the recon command.
	defb newline
	text "ターだ・ジャングルでのゲリラ戦を" ; Guerrilla war in the jungle
	defb newline
	text "もっとも得意としている・" ; is what he does best.
	defb wait_key
	text "ジャングルでのやつは人間ばなれし" ; In the jungle he is barely
	defb newline
	text "ている・ベトナムの南イエメンでは" ; human. In South Yemen, in Vietnam,
	defb newline
	text "たったー人で2コ中タイをゼンメツ" ; they say he wiped out two companies
	defb newline
	text "させたといわれてる・OVER" ; alone. Over.
	defb end_key
; B233h. Kessler on Night Sight.
text_kessler_night_sight:
	defb type_fast
	defb speaker_kessler
	text "NIGHT SIGHT？" ; Night Sight?
	defb newline
	text "SNAKE、今NIGHT SI" ; Snake, did you just say
	defb newline
	text "GHTといったか？！おそろしい" ; Night Sight?! You've drawn
	defb newline
	text "やつをテキにまわしちまったな・" ; a terrible enemy.
	defb wait_key
	text "NIGHT SIGHTは北ベ" ; Night Sight is the survivor
	defb newline
	text "トナムでグリーンベレー以上にジャ" ; of Whispers, the legendary guerrilla unit
	defb newline
	text "ングル戦にたけたといわれるデンセ" ; said to outdo the Green Berets
	defb newline
	text "ツのゲリラブタイウィスパーズ" ; at jungle war in North Vietnam.
	defb wait_key
	text "の生きのこりだ・サイシンのカモフ" ; He wears the latest
	defb newline
	text "ラージュスーツをまとい、ステルス" ; camouflage suit, and he's stealthed.
	defb newline
	text "・やつのすがたを目にしたのはひと" ; Only a handful of people
	defb newline
	text "にぎりしかいねぇ・" ; have seen his form.
	defb wait_key
	text "このオレでさえみたことがねぇんだ" ; Even I never have!
	defb newline
	text "！これがすがたなきアンサツ者とい" ; That's why they call him
	defb newline
	text "われるゆえんだ・" ; the assassin without a shape.
	defb wait_key
	text "SNAKE、あんたのコウウンもこ" ; Snake, your luck
	defb newline
	text "のあたりでおわりかな" ; may end about here.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; B346h. Kessler calls about Grey Fox and Natasha: line 1 of 7, Kessler.
text_fox_past_01:
	defb type_fast
	defb speaker_kessler
	text "GREY FOX。。。" ; Grey Fox...
	defb newline
	text "本名、フランク。イェーガー・もと" ; Real name, Frank Yeager. Formerly
	defb newline
	text "FOX HOUND出身・" ; of FOXHOUND.
	defb wait_key
	text "BIG BOSS時だいのFOXの" ; The last man to hold the codename FOX
	defb newline
	text "ショウゴウをもつさいごの男・" ; from Big Boss's day.
	defb newline
	text "クンショウ5カイ。。。" ; Five decorations...
	defb end_key
; B3A4h. Kessler calls about Grey Fox and Natasha: line 2 of 7, Snake.
text_fox_past_02:
	defb type_fast
	defb speaker_snake
	text "わかっている。。。やつのユウシュ" ; I know... how exceptional
	defb newline
	text "ウさは・やつのことはコウハイであ" ; he is. I know him best
	defb newline
	text "るオレがいちばんよくしっている" ; of anyone, as his junior.
	defb wait_key
	text "狙ったものはかならずのがさないレ" ; A cool, steady hunter who never
	defb newline
	text "イセイチンチャクなハンターだ・タ" ; lets a target escape. Every man
	defb newline
	text "イインたちのだれもがそんけいし、" ; in the unit respected him
	defb newline
	text "したっていた。。。" ; and looked up to him...
	defb end_key
; B416h. Kessler calls about Grey Fox and Natasha: line 3 of 7, Kessler.
text_fox_past_03:
	defb type_fast
	defb speaker_kessler
	text "そうだったな・SNAKE。。。じ" ; That's right, Snake... then
	defb newline
	text "ゃ、やつのカコはどうだ？なにかの" ; what about his past? It might
	defb newline
	text "たしにはなるだろうて。。。" ; be of some use...
	defb wait_key
	text "10年前、やつはこの世界でハン" ; Ten years ago he was called
	defb newline
	text "ターとよばれていた・イェーガー" ; a hunter in this world. Yeager,
	defb newline
	text "はドイツごでハンターという意味ら" ; I hear, means hunter
	defb newline
	text "しい・" ; in German.
	defb wait_key
	text "そのころ、やつは東がわの女とカン" ; Around then he had a relationship
	defb newline
	text "ケイがあった・" ; with a woman from the East.
	defb wait_key
	text "やつは女の西がわへボウメイ、オー" ; He tried to defect with her
	defb newline
	text "バー。ザ。フェンスをこころみたが" ; over the fence to the West,
	defb newline
	text "けっきょくシッパイにおわった・" ; and in the end it failed.
	defb wait_key
	text "西がわは女にキョウミをしめさなか" ; The West showed no interest
	defb newline
	text "ったらしい・やつはそのことで西が" ; in the woman, they say. For that,
	defb newline
	text "わの上そう部連中をうらんでいたら" ; he resented the higher-ups
	defb newline
	text "しい" ; on the western side.
	defb end_key
; B50Fh. Kessler calls about Grey Fox and Natasha: line 4 of 7, Snake.
text_fox_past_04:
	defb type_fast
	defb speaker_snake
	text "その女の名は？！" ; That woman's name?!
	defb end_key
; B51Ch. Kessler calls about Grey Fox and Natasha: line 5 of 7, Kessler.
text_fox_past_05:
	defb type_fast
	defb speaker_kessler
	text "オリンピックのスケートセンシュだ" ; She was an Olympic
	defb newline
	text "った・ナターシャ。マルコヴァとい" ; skating champion. Natasha Markova.
	defb newline
	text "う。。。ぞくっとするくらい、いい" ; A fine woman,
	defb newline
	text "女だったぜ" ; enough to give you a chill.
	defb end_key
; B558h. Kessler calls about Grey Fox and Natasha: line 6 of 7, Snake.
text_fox_past_06:
	defb type_fast
	defb speaker_snake
	text "ナ、ナターシャ" ; N-Natasha
	defb newline
	text "。。。マルコ。ヴァ！" ; ...Markova!
	defb end_key
; B56Dh. Kessler calls about Grey Fox and Natasha: line 7 of 7, Kessler.
text_fox_past_07:
	defb type_fast
	defb speaker_kessler
	text "SNAKE！もし、おまえがこのF" ; Snake! If you can beat
	defb newline
	text "OXにかてたら。。オレはSOLI" ; this FOX... I'll advertise
	defb newline
	text "D SNAKEを世界ーのヨウヘイ" ; Solid Snake as the greatest mercenary
	defb newline
	text "だとセンデンしてやろう！" ; in the world!
	defb wait_key
	text "。。。OVER"
	defb end_key
; B5B9h. Kessler on Big Boss, once his fight has started: line 1 of 3, Kessler.
text_boss_past_01:
	defb type_fast
	defb speaker_kessler
	text "BIG BOSS。。。"
	defb wait_key
	text "ウイリアム。モーガンとならぶデン" ; A legendary soldier, the equal
	defb newline
	text "セツ的軍人・かれのソンザイはヨウ" ; of William Morgan. Among mercenaries
	defb newline
	text "兵たちの間でシンワと化している" ; his name has become a myth.
	defb end_key
; B5FFh. Kessler on Big Boss, once his fight has started: line 2 of 3, Snake.
text_boss_past_02:
	defb type_fast
	defb speaker_snake
	text "そんなことはいい！やつのサイシン" ; Never mind that! I want
	defb newline
	text "のジョウホウがしりたい" ; the latest information on him.
	defb end_key
; B61Eh. Kessler on Big Boss, once his fight has started: line 3 of 3, Kessler.
text_boss_past_03:
	defb type_fast
	defb speaker_kessler
	text "わかった。。だがこれはたんなるう" ; All right... but this is only
	defb newline
	text "わさだぜ、いいか・3年前のOUT" ; a rumor, understand? At the fall
	defb newline
	text "ER HEAVENカンラクでかれ" ; of Outer Heaven three years ago
	defb newline
	text "はヒン死のジュウショウをおった" ; he took wounds that nearly killed him.
	defb wait_key
	text "リョウテ、リョウアシ、右目、右み" ; He lost both hands, both legs,
	defb newline
	text "みをうしないながらも、やつはかろ" ; his right eye and his right ear,
	defb newline
	text "うじて。。。生きていた・" ; and still... he lived.
	defb wait_key
	text "そんなおり、東がわのボウクンが物" ; Just then a certain country in the East
	defb newline
	text "体と化したヤツに目をつけた・やつ" ; took notice of the man who had become a thing.
	defb newline
	text "の軍人としてのサイノウがミリョク" ; His ability as a soldier
	defb newline
	text "だったのだろうよ・" ; must have been the appeal.
	defb wait_key
	text "やつらはペトロビッチ。マッドナー" ; They hurried Pettrovich Madnar's
	defb newline
	text "のSNATCHERケイカクを" ; Snatcher project
	defb newline
	text "いそがせ、かれをそのジッケンバイ" ; and chose him
	defb newline
	text "タイとしてえらんだ・" ; as the test subject.
	defb wait_key
	text "サイバネティックス。オーガズムと" ; An experiment they call
	defb newline
	text "かいうジッケンらしい・つまりかれ" ; cybernetics orgasm. Which is to say
	defb newline
	text "は人であって人でない・しんじられ" ; he is a man and he is not. Hard
	defb newline
	text "ねぇがな。。" ; to believe, but...
	defb wait_key
	text "これが本当だとすりゃ、SNAKE" ; If this is true, Snake,
	defb newline
	text "、おまえにかち目はねえぞ！やつに" ; you have no chance! No special
	defb newline
	text "はどんなトクシュギジュツも通用し" ; technique will work
	defb newline
	text "ねえ・" ; on him.
	defb wait_key
	text "SNAKE。。。あきらめろ。。。" ; Snake... give it up...
	defb newline
	text "かてねぇぜ、やつには・" ; You can't beat him.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; B7B6h. Natasha on the radio with Dr. Marv, in the toilet, in his language
; (call_toilet): line 1 of 8, Natasha.
text_marv_natasha_01:
	defb type_fast
	defb speaker_natasha
	text "メニャー ザヴート ナターシャ" ; My name is Natasha.
	defb end_key
; B7C8h. Natasha on the radio with Dr. Marv, in the toilet, in his language
; (call_toilet): line 2 of 8, Dr. Marv.
text_marv_natasha_02:
	defb type_fast
	defb speaker_marv
	text "メニャー ザヴィート マルフ" ; My name is Marv.
	defb end_key
; B7D9h. Natasha on the radio with Dr. Marv, in the toilet, in his language
; (call_toilet): line 3 of 8, Natasha.
text_marv_natasha_03:
	defb type_fast
	defb speaker_natasha
	text "マルフ！カク ヴィ セジャー" ; Marv! How
	defb newline
	text "シューフスト ヴェチェ？" ; are you feeling?
	defb end_key
; B7F7h. Natasha on the radio with Dr. Marv, in the toilet, in his language
; (call_toilet): line 4 of 8, Dr. Marv.
text_marv_natasha_04:
	defb type_fast
	defb speaker_marv
	text "スパシーバ、ハラショウ モイ " ; Thank you, I'm fine, my
	defb newline
	text "タバーリシィ、ナターシャ アナ " ; friend. Natasha, is she
	defb newline
	text "セゴドニャ アソベンナ" ; especially
	defb newline
	text "クラシーヴァ？" ; beautiful today?
	defb end_key
; B82Eh. Natasha on the radio with Dr. Marv, in the toilet, in his language
; (call_toilet): line 5 of 8, Natasha.
text_marv_natasha_05:
	defb type_fast
	defb speaker_natasha
	text "スカジィーチェ、パジャルイスタ、" ; Please tell me,
	defb newline
	text "マルフ？" ; Marv?
	defb end_key
; B846h. Natasha on the radio with Dr. Marv, in the toilet, in his language
; (call_toilet): line 6 of 8, Dr. Marv.
text_marv_natasha_06:
	defb type_fast
	defb speaker_marv
	text "タワーヴィル、クレブスキュール" ; The tower building, past the crevasse,
	defb newline
	text "ムコヴァ シュシュノワ " ; toward the forest,
	defb newline
	text "シリバシュ イケタニ" ; a place you can reach.
	defb end_key
; B870h. Natasha on the radio with Dr. Marv, in the toilet, in his language
; (call_toilet): line 7 of 8, Natasha.
text_marv_natasha_07:
	defb type_fast
	defb speaker_natasha
	text "ムエェ ナーダ" ; I have to.
	defb newline
	text "ナダズシ イアチ" ; I must go.
	defb end_key
; B883h. Natasha on the radio with Dr. Marv, in the toilet, in his language
; (call_toilet): line 8 of 8, Dr. Marv.
text_marv_natasha_08:
	defb type_fast
	defb speaker_marv
	text "ヤ エム オダガダーレン" ; I owe them
	defb newline
	text "シアシアーダ" ; a great deal.
	defb end_key
; B899h. The fan calls about the minefield: line 1 of 3, the fan.
text_mines_call_01:
	defb type_fast
	defb speaker_nameless
	text "SNAKE！そこは危ないぞ！" ; Snake! That's dangerous!
	defb newline
	text "ジライゲンだ" ; It's a minefield.
	defb end_key
; B8B2h. The fan calls about the minefield: line 2 of 3, Snake.
text_mines_call_02:
	defb type_slow
	defb speaker_snake
	text "あんたは？" ; Who are you?
	defb end_key
; B8BAh. The fan calls about the minefield: line 3 of 3, the fan.
text_mines_call_03:
	defb speaker_nameless
	text "ファンのー人さ・" ; One of your fans.
	defb newline
	text "。。。うまくやれよ" ; ...Good luck.
	defb end_key
; B8CFh. The fan calls about card 9: line 1 of 3, the fan.
text_card9_call_01:
	defb speaker_nameless
	text "カード9はプレデターがもってい" ; Predator should have had
	defb newline
	text "たはずだ！" ; card 9!
	defb end_key
; B8E6h. The fan calls about card 9: line 2 of 3, Snake.
text_card9_call_02:
	defb type_fast
	defb speaker_snake
	text "カード8じゃないのか？ヤツはカ" ; Wasn't it card 8? He had
	defb newline
	text "ード8をもっていたぞ・" ; card 8.
	defb end_key
; B904h. The fan calls about card 9: line 3 of 3, the fan.
text_card9_call_03:
	defb speaker_nameless
	text "いや、カード8と9のリョウホウ" ; No, he was in charge of both
	defb newline
	text "をカンリしていたはずだ・" ; card 8 and card 9.
	defb wait_key
	text "おそらくおとしたにちがいない・" ; He must have dropped it.
	defb newline
	text "ヤツのいたエリアをさがしてみろ" ; Search the area where he was.
	defb newline
	text "！見つかるはずだ・" ; You'll find it!
	defb newline
	text "。。。うまくやれよ" ; ...Good luck.
	defb end_key
; B957h. The fan calls about Night Sight: line 1 of 5, the fan.
text_night_sight_call_01:
	defb speaker_nameless
	text "オレだ。。。ファンのー人だ・" ; It's me... one of your fans.
	defb newline
	text "SNAKE、気をつけろ・" ; Snake, be careful.
	defb wait_key
	text "そのヘヤにあのデンセツのゲリラ" ; In that room is the survivor
	defb newline
	text "ブタイ、ウィスパーズの生きの" ; of Whispers, that legendary
	defb newline
	text "こり、NIGHT SIGHTが" ; guerrilla unit:
	defb newline
	text "いる" ; Night Sight.
	defb end_key
; B9A9h. The fan calls about Night Sight: line 2 of 5, Snake.
text_night_sight_call_02:
	defb type_slow
	defb speaker_snake
	text "NIGHT SIGHT。。。"
	defb end_key
; B9BAh. The fan calls about Night Sight: line 3 of 5, the fan.
text_night_sight_call_03:
	defb speaker_nameless
	text "サイシンのカモフラージュ。スーツ" ; He wears the latest camouflage suit
	defb newline
	text "をきてステルス・" ; and he's stealthed.
	defb wait_key
	text "おまけに全くジュウセイのしないジ" ; And he attacks with a gun that makes
	defb newline
	text "ュウ、ウェイ。ション。ショウ。シ" ; no gunshot at all,
	defb newline
	text "ャンでコウゲキしてくる・" ; a Wei Sheng Shou Qiang.
	defb wait_key
	text "ダレもヤツのスガタを見たことがな" ; No one has seen
	defb newline
	text "い・わかるか？この意味が。。。" ; his shape. You understand? That's what this means...
	defb end_key
; BA29h. The fan calls about Night Sight: line 4 of 5, Snake.
text_night_sight_call_04:
	defb speaker_snake
	text "シンセツなファンをもって" ; I'm honored
	defb newline
	text "コウエイだ" ; to have such a devoted fan.
	defb end_key
; BA3Dh. The fan calls about Night Sight: line 5 of 5, the fan.
text_night_sight_call_05:
	defb speaker_nameless
	text "音に注意するんだ・SNAKE！" ; Watch the sound, Snake!
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; BA59h. Grey Fox calls in the elevator (call_ultrabox): line 1 of 8, Grey Fox.
text_ultrabox_call_01:
	defb type_slow
	defb speaker_grey_fox
	text "SNAKE！"
	defb end_key
; BA62h. Grey Fox calls in the elevator (call_ultrabox): line 2 of 8, Grey Fox.
text_ultrabox_call_02:
	defb speaker_grey_fox
	text "SNAKE！" ; Snake!
	defb newline
	text "。。オレだ・GREY FOXだ" ; ...It's me. Grey Fox.
	defb end_key
; BA7Ah. Grey Fox calls in the elevator (call_ultrabox): line 3 of 8, Snake.
text_ultrabox_call_03:
	defb type_fast
	defb speaker_snake
	text "FOXっ！" ; Fox!
	defb end_key
; BA82h. Grey Fox calls in the elevator (call_ultrabox): line 4 of 8, Grey Fox.
text_ultrabox_call_04:
	defb speaker_grey_fox
	text "どうやらオレのチュウコクをムダに" ; So you wasted
	defb newline
	text "したらしいな・" ; my warning.
	defb newline
	text "お前とのユウジョウもこれまでだ" ; Our friendship ends here.
	defb wait_key
	text "その、エレベーターがお前のカンオ" ; That elevator
	defb newline
	text "ケとなるだろう" ; will be your coffin.
	defb end_key
; BAC7h. Grey Fox calls in the elevator (call_ultrabox): line 5 of 8, Snake.
text_ultrabox_call_05:
	defb type_fast
	defb speaker_snake
	text "なにっ！！" ; What?!
	defb end_key
; BACFh. Grey Fox calls in the elevator (call_ultrabox): line 6 of 8, Grey Fox.
text_ultrabox_call_06:
	defb speaker_grey_fox
	text "きこえるだろう？その音。。。" ; You can hear it, can't you? That sound...
	defb newline
	text "みっ室専門のアンサツブタイを" ; I sent in the assassination unit
	defb newline
	text "おくりこんだ。。。。" ; that specializes in closed rooms....
	defb wait_key
	text "せいぜいカンゲイしてやってく" ; Give them
	defb newline
	text "れ" ; a fine welcome.
	defb end_key
; BB0Eh. Grey Fox calls in the elevator (call_ultrabox): line 7 of 8, Snake.
text_ultrabox_call_07:
	defb type_fast
	defb speaker_snake
	text "テンジョウか？！" ; The ceiling?!
	defb end_key
; BB19h. Grey Fox calls in the elevator (call_ultrabox): line 8 of 8, Grey Fox.
text_ultrabox_call_08:
	defb speaker_grey_fox
	text "SNAKE、わかれのあいさつ" ; Snake, I'm glad I got
	defb newline
	text "が言えてうれしいぜ" ; to say goodbye.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; BB3Ch. Holly calls about Pettrovich, before his fight (call_petro_past): line 1 of 6,
; Holly.
text_petro_past_01:
	defb type_fast
	defb speaker_holly
	text "SNAKE！大へんっ！！" ; Snake! This is bad!!
	defb end_key
; BB4Ch. text_petro_past_01 a second time. No list or table points at it.
unrefd_petro_past_01:
	defb speaker_holly
	text "SNAKE！大へんっ！！" ; Snake! This is bad!!
	defb end_key
; BB5Bh. Holly calls about Pettrovich, before his fight (call_petro_past): line 2 of 6,
; Snake.
text_petro_past_02:
	defb speaker_snake
	text "どうした！ホーリー？" ; What is it, Holly?
	defb end_key
; BB67h. Holly calls about Pettrovich, before his fight (call_petro_past): line 3 of 6,
; Holly.
text_petro_past_03:
	defb speaker_holly
	text "SNAKE・" ; Snake.
	defb newline
	text "ペトロビッチのこと。。。。" ; About Pettrovich....
	defb newline
	text "気になったからキョクにしらべても" ; It bothered me, so I had the bureau
	defb newline
	text "らったの・" ; look into it.
	defb wait_key
	text "OUTER HEAVENから救出" ; After he was rescued
	defb newline
	text "されたあとのカレだけど。。。" ; from Outer Heaven...
	defb newline
	text "コウフクではなかったみたい・" ; he wasn't happy, it seems.
	defb wait_key
	text "西がわではカレのカゲキなキョクロ" ; The West wouldn't accept
	defb newline
	text "ンはうけ入れられなかったのよ・" ; his radical theories.
	defb wait_key
	text "カレはキョウキの学者として学会か" ; He was shut out of the academic world
	defb newline
	text "らソガイされ、時がたつにつれ。。" ; as a mad scientist, and as time passed...
	defb newline
	text "わすれられた・" ; he was forgotten.
	defb wait_key
	text "カレもそんな学会をよくおもってい" ; He didn't think much
	defb newline
	text "なかったらしいの・" ; of that world either, they say.
	defb newline
	text "見かえしてやろうとおもったにちが" ; He must have wanted
	defb newline
	text "いないわ・" ; to show them up.
	defb wait_key
	text "。。。そんな時、ザンジバーランド" ; ...Just then, word came in
	defb newline
	text "からのニジュウスパイのハナシがも" ; from Zanzibar Land
	defb newline
	text "ちこまれた・" ; of a double agent.
	defb wait_key
	text "博士の立場をリヨウして東西のサイ" ; Using the doctor's position, the job
	defb newline
	text "シンカガクをザンジバーランドにな" ; was to pass the latest science of East and West
	defb newline
	text "がすというヤク目を。。。" ; to Zanzibar Land...
	defb end_key
; BCADh. Holly calls about Pettrovich, before his fight (call_petro_past): line 4 of 6,
; Snake.
text_petro_past_04:
	defb type_fast
	defb speaker_snake
	text "するとこんどのマルフのイッケンも" ; Then this business with Marv
	defb newline
	text "？" ; too?
	defb end_key
; BCC2h. Holly calls about Pettrovich, before his fight (call_petro_past): line 5 of 6,
; Holly.
text_petro_past_05:
	defb speaker_holly
	text "そうね、タイミングがよすぎるわ・" ; Yes. The timing is too good.
	defb newline
	text "マルフのショウサイにわたるトベイ" ; Pettrovich must have leaked
	defb newline
	text "スケジュールをペトロビッチがなが" ; the details of Marv's schedule
	defb newline
	text "していたからにちがいないわ" ; for the trip to America.
	defb end_key
; BD04h. Holly calls about Pettrovich, before his fight (call_petro_past): line 6 of 6,
; Snake.
text_petro_past_06:
	defb speaker_snake
	text "サイショからペトロビッチはOI" ; From the start, Pettrovich approached Marv
	defb newline
	text "LIXをてに入れるためにマルフ" ; to get his hands on OILIX,
	defb newline
	text "にちかづき、ドウコウした" ; and stayed with him.
	defb end_key
; BD33h. Snake calls the helicopter with Holly beside him (call_holly_back): line 1 of
; 6, Snake.
text_holly_back_01:
	defb type_fast
	defb speaker_snake
	text "こちら、SNAKE・" ; This is Snake.
	defb newline
	text "チャーリー、オウトウねがいま" ; Charlie, do you
	defb newline
	text "す？" ; read me?
	defb end_key
; BD52h. Snake calls the helicopter with Holly beside him (call_holly_back): line 2 of
; 6, Charlie, the pilot.
text_holly_back_02:
	defb type_fast
	defb speaker_pilot
	text "こちら、チャーリー・" ; This is Charlie.
	defb newline
	text "どうぞ、SNAKE。。。" ; Go ahead, Snake...
	defb end_key
; BD6Ch. Snake calls the helicopter with Holly beside him (call_holly_back): line 3 of
; 6, Snake.
text_holly_back_03:
	defb type_fast
	defb speaker_snake
	text "カートリッジをカイシュウ、キカン" ; Cartridge recovered. Returning
	defb newline
	text "する・" ; to base.
	defb newline
	text "。。。救出地テンへいそぐ！" ; ...Heading for the rescue point!
	defb end_key
; BD94h. Snake calls the helicopter with Holly beside him (call_holly_back): line 4 of
; 6, Charlie, the pilot.
text_holly_back_04:
	defb type_fast
	defb speaker_pilot
	text "ラジャー・救出地テンへむかう・" ; Roger. Heading for the rescue point.
	defb newline
	text "。。。キャクジンは？" ; ...The passenger?
	defb end_key
; BDB4h. Snake calls the helicopter with Holly beside him (call_holly_back): line 5 of
; 6, Snake.
text_holly_back_05:
	defb type_fast
	defb speaker_snake
	text "。。。ひとりだ・" ; ...One.
	defb newline
	text "。。。ブロンドのビジン" ; ...A blonde beauty.
	defb end_key
; BDCBh. Snake calls the helicopter with Holly beside him (call_holly_back): line 6 of
; 6, Charlie, the pilot.
text_holly_back_06:
	defb type_fast
	defb speaker_pilot
	text "たのしみにしている" ; Looking forward to it.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; BDDFh. Snake calls the helicopter in the last stand (call_last_stand): line 1 of 3,
; Snake.
text_last_stand_01:
	defb type_fast
	defb speaker_snake
	text "なにをもたもたしている！" ; What are you dawdling for!
	defb newline
	text "クリスマスがおわってしまうぞっ" ; Christmas will be over!
	defb end_key
; BDFEh. Snake calls the helicopter in the last stand (call_last_stand): line 2 of 3,
; Charlie, the pilot.
text_last_stand_02:
	defb type_fast
	defb speaker_pilot
	text "こちら、チャーリー・" ; This is Charlie.
	defb newline
	text "救出地テンまで10キロのところま" ; I'm within 10 kilometers
	defb newline
	text "できている・" ; of the rescue point.
	defb wait_key
	text "もうすこしもちこたえてくれっ！" ; Hold on a little longer!
	defb newline
	text "OVER。。。" ; Over...
	defb end_key
; BE3Eh. Snake calls the helicopter in the last stand (call_last_stand): line 3 of 3,
; Snake.
text_last_stand_03:
	defb type_fast
	defb speaker_snake
	text "はやく、たのむ！！" ; Hurry, please!!
	defb end_key
; BE4Ah. The helicopter is there (call_rescue): line 1 of 2, Snake.
text_rescue_01:
	defb type_slow
	defb speaker_snake
	text "チコクだぞ。。。チャーリー！" ; You're late... Charlie!
	defb end_delay
; BE5Bh. The helicopter is there (call_rescue): line 2 of 2, Charlie, the pilot.
text_rescue_02:
	defb type_slow
	defb speaker_pilot
	text "2人のオジャマをしちゃあわるいか" ; I thought I shouldn't interrupt
	defb newline
	text "とおもってね" ; the two of you.
	defb end_delay
; BE76h. 36 scripts that change something when they are read. script_mark_find looks a
; script up here, and its place in the list is the number of the mark.
marked_scripts:
	defw text_campbell_crawl             ; 00h mark_told_crawl
	defw text_holly_hello                ; 01h mark_met_holly
	defw text_petro_first_01             ; 02h mark_petro_called
	defw text_mines_call_03              ; 03h mark_mines_call
	defw text_holly_caught_01            ; 04h mark_holly_heard
	defw text_marv_czech_01              ; 05h mark_marv_called
	defw text_natasha_clue_01            ; 06h mark_told_marv_czech
	defw text_norden_hamster             ; 07h mark_told_hamster
	defw text_miller_cheese              ; 08h mark_told_cheese
	defw text_campbell_burning           ; 09h mark_burning_call
	defw text_campbell_brooch            ; 0Ah mark_brooch_call
	defw text_card9_call_01              ; 0Bh mark_card9_call
	defw text_fan_wind                   ; 0Ch mark_wind_call
	defw text_holly_glider               ; 0Dh mark_terrace_call
	defw text_holly_roof_door            ; 0Eh mark_roof_call
	defw text_campbell_box               ; 0Fh mark_box_call
	defw text_holly_sand                 ; 10h mark_sand_call
	defw text_campbell_tap_code          ; 11h mark_tap_call
	defw text_campbell_duct              ; 12h mark_duct_call
	defw text_petro_first_24             ; 13h mark_petro_thanks
	defw text_natasha_clue_11            ; 14h mark_natasha_clue
	defw text_norden_names               ; 15h mark_told_names
	defw text_miller_acid                ; 16h mark_told_chocolate
	defw text_miller_wis_ohio            ; 17h mark_told_wis_ohio
	defw text_fox_past_01                ; 18h mark_fox_call
	defw text_campbell_heli              ; 19h mark_told_heli
	defw text_kessler_hind               ; 1Ah mark_told_hind
	defw bank_32_33.text_opening_05      ; 1Bh radar_pointer_show
	defw bank_32_33.text_opening_06      ; 1Ch bgm_briefing
	defw text_norden_pigeon              ; 1Dh mark_told_pigeon
	defw text_carrie                     ; 1Eh mark_carrie
	defw text_campbell_tap_frequency     ; 1Fh flag_ret
	defw bank_32_33.text_opening_07      ; 20h radar_pointer_hide
	defw text_night_sight_call_01        ; 21h mark_night_sight_call
	defw text_ultrabox_call_04           ; 22h item_none
	defw text_ultrabox_call_06           ; 23h sfx_ultrabox_coming
; BEBEh. The end of a list of letters that starts at BEBCh in bank 35h. Its first two
; bytes are the last word of marked_scripts here. Nothing reads this copy.
unrefd_bebe:
	defb 001h,002h,009h,00ah,090h,025h,020h,001h,002h,003h,004h,00fh,019h,0ffh
; BECCh. The same bytes as credit_kazuhiko_uehara in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_kazuhiko_uehara:
	defb 012h,013h,001h,002h,03fh,040h,00fh,019h,00eh,00fh,00bh,00bh,084h,012h,013h,018h
	defb 019h,090h,00fh,019h,009h,00ah,00eh,00fh,001h,002h,01ah,01ch,001h,002h,0ffh
; BEEBh. The same bytes as credit_masahiro_ikariko in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_masahiro_ikariko:
	defb 014h,015h,08ah,001h,002h,01dh,01eh,001h,002h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,00bh,00bh,084h,012h,013h,001h,002h,01ah,01ch,00bh,00bh,084h,012h
	defb 013h,018h,019h,0ffh
; BF0Fh. The same bytes as credit_sound_effect in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_sound_effect:
	defb 035h,004h,032h,004h,037h,004h,031h,006h,029h,008h,02ah,004h,02bh,004h,02bh,004h
	defb 02ah,004h,028h,004h,036h,0ffh
; BF25h. The same bytes as credit_scenario in bank 35h, which the credits read. Nothing
; reads this copy.
unrefd_credit_scenario:
	defb 035h,004h,028h,004h,02ah,004h,031h,006h,026h,004h,034h,004h,02eh,002h,032h,0ffh
; BF35h. The same bytes as credit_game_programming in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_game_programming:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF53h. The same bytes as credit_demo_programming in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_demo_programming:
	defb 029h,004h,02ah,004h,030h,006h,032h,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF71h. The same bytes as credit_music_compose in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_music_compose:
	defb 030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h,028h,004h,032h,004h,030h,006h
	defb 033h,004h,032h,004h,035h,004h,02ah,0ffh
; BF89h. The same bytes as credit_character_design in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_character_design:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFA7h. The same bytes as credit_character_support in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_character_support:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,035h,004h,037h,004h,033h,004h,033h,004h,032h,004h,034h,004h,036h,0ffh
; BFC7h. The same bytes as credit_game_design in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_game_design:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,029h,004h,02ah,004h,035h,004h,02eh,002h
	defb 02ch,004h,031h,0ffh
; BFDBh. The same bytes as credit_mechanical_design in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_mechanical_design:
	defb 030h,006h,02ah,004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h
	defb 026h,004h,02fh,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFFBh. 5 bytes of FFh padding.
	defs 5,0ffh
