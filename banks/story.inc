; The 168 story flags at story_flags (D7D0h), by the id set_story, test_story, and the
; radio records use. bit_mask puts id N in byte N/8 with bit 7 first, so code that
; reaches a flag directly writes story_flags+(story_x>>3) and 7-(story_x&7).
; load_story copies the starting values from story_start. The checkpoint and the save
; keep all 21 bytes.
;
; A radio record hits only when every flag it names is set. It cannot ask for a clear
; flag, so most events have two: one that is set and an opposite that starts set and
; is cleared in the same step. "Script NNh" is the index call_mark gets when that radio
; script ends. "Place" flags are recomputed for every screen by area_flags, and "Now"
; flags follow the live frame.
; 00h: nothing sets, clears, or tests it.
story_told_crawl:            equ 001h        ; Script 00h done: Campbell's crawl tip. Nothing tests it.
story_fence_ahead:           equ 002h        ; Starts set. Crawling out of the span on Zanzibar exterior screen 06h clears it.
story_last_stand:            equ 003h        ; Scene 8 has run: out of ammo with Holly on the prison escape. restart_zone clears it.
story_row_3:                 equ 004h        ; Zanzibar exterior, cell0 of 3 reached.
story_row_5:                 equ 005h        ; Zanzibar exterior screens 0Ah-0Ch reached. Nothing tests it.
story_met_holly_radio:       equ 006h        ; Script 01h done: Holly introduced herself. Nothing tests it.
story_outside:               equ 007h        ; Starts set. Entering Zanzibar 1F clears it. Nothing tests it.
story_black_color_met:       equ 008h        ; His fight has started.
story_black_color_alive:     equ 009h        ; Starts set. His end clears it.
story_helicopter_came:       equ 00ah        ; Scene 9 has run: the helicopter picks up Snake and Holly.
story_forest_crossed:        equ 00bh        ; Snake followed the green beret out of the forest. Until then equip_veto refuses the binoculars on Zanzibar rear.
story_forest_ahead:          equ 00ch        ; Starts set. Cleared with forest_crossed. Holly's compass tip tests it.
story_tap_heard:             equ 00dh        ; The tap-code song reached its DDh command.
story_petro_called:          equ 00eh        ; Script 02h done: Pettrovich answered the radio.
story_running_man_met:       equ 00fh        ; His fight has started.
story_running_man_alive:     equ 010h        ; Starts set. His end clears it.
story_card9_missing:         equ 011h        ; Starts set. Taking card 9 clears it.
story_mines_call_due:        equ 012h        ; Starts set. Script 03h, the fan's minefield warning, clears it.
story_at_sand:               equ 013h        ; Place: Zanzibar rear screens 0Eh and 0Fh, the singing sand.
story_heli_met:              equ 014h        ; The Hind D has appeared.
story_heli_alive:            equ 015h        ; Starts set. Its end clears it.
story_holly_unseen:          equ 016h        ; Starts set. Drawing Holly's portrait on the radio clears it, so calling her first skips her introduction.
story_reached_tower:         equ 017h        ; Entered tower floor 1. Nothing tests it.
story_at_holly_caught:       equ 018h        ; Tower floor 1 screen 05h reached, where Holly's last call comes in.
story_holly_free:            equ 019h        ; Starts set. Script 04h, Holly caught, clears it. Holly stands in room 26h only while this and holly_rescued are clear.
story_holly_rescued:         equ 01ah        ; Scene 6 has run.
story_red_blaster_met:       equ 01bh        ; His booby trap has caught Snake.
story_red_blaster_alive:     equ 01ch        ; Starts set. His end clears it.
story_reached_roof_door:     equ 01dh        ; Tower roof screen 00h reached.
story_roof_door_open:        equ 01eh        ; hollow_wall_open opened the sealed roof door. Set with roof_door_melted. Nothing tests it.
story_reached_roof:          equ 01fh        ; Tower roof past the door.
story_told_pigeon:           equ 020h        ; Script 1Dh done: Norden on the wood pigeon.
story_pigeon_caught:         equ 021h        ; The pigeon took the B2 ration.
story_marv_called:           equ 022h        ; Script 05h done: Dr. Marv answered.
story_told_marv_czech:       equ 023h        ; Script 06h done: Pettrovich says Marv speaks only Czech and Slovak. From then until natasha_dead, spawn_natasha keeps kind_guard_4f02: Natasha in uniform.
story_brooch_cold:           equ 024h        ; The brooch is at its freezer frame. brooch_normal clears both.
story_brooch_hot:            equ 025h        ; The brooch is at its sauna frame.
story_natasha_met:           equ 026h        ; She joined in the elevator of room 18h. A checkpoint on 4F before B3 takes it back.
story_reached_b3:            equ 027h        ; Entered Zanzibar B3.
story_petro_met:             equ 028h        ; Scene 1 has run: Pettrovich in his cell, room 2Ah.
story_waterway_rest:         equ 029h        ; Scene 2 has started: the stop in the underground waterway.
story_waterway_rested:       equ 02ah        ; Scene 2 is over. Nothing tests it.
story_bridge_reached:        equ 02bh        ; Scene 4 has started: the bridge on tower rear screen 04h.
story_cold_caught:           equ 02ch        ; The water gave Snake a cold.
story_cold_cured:            equ 02dh        ; By the cold medicine, by landing the glide, or as the Metal Gear fight starts.
story_at_petro_fight:        equ 02eh        ; Place: prison B1 screen 05h. It is set at the start and area_flags_clear drops it on the first screen.
story_gear_burning:          equ 02fh        ; Starts set. Cleared once every item is discarded.
story_petro_done:            equ 030h        ; Pettrovich's fight is over and both doors of the room open.
story_has_glider:            equ 031h        ; Taken. Nothing tests it.
story_ultrabox_met:          equ 032h        ; Their fight has started.
story_ultrabox_alive:        equ 033h        ; Starts set. Their end clears it.
story_at_terrace:            equ 034h        ; Place: tower floor 20 screen 05h.
story_crevasse_crossed:      equ 035h        ; The hang glider has landed on the tower rear. The belt on tower floor 1 carries nobody until then.
story_predator_met:          equ 036h        ; His fight has started.
story_predator_alive:        equ 037h        ; Starts set. His end clears it.
story_has_snake_egg:         equ 038h        ; Taken.
story_has_owl_egg:           equ 039h        ; Taken.
story_snake_hatched:         equ 03ah        ; It eats the rations.
story_snake_gone:            equ 03bh        ; Caught in the equipment menu.
story_owl_hatched:           equ 03ch        ; The owl egg has hatched.
story_owl_hooted:            equ 03dh        ; The owl has hooted. Nothing tests it; owl_silent is the one the script reads.
story_night_sight_met:       equ 03eh        ; His fight has started.
story_night_sight_alive:     equ 03fh        ; Starts set. His end clears it.
story_at_acid:               equ 040h        ; Place: the acid floors, prison B3 screens 05h, 07h, and 09h, and prison B1 screen 04h.
story_acid_filled:           equ 041h        ; Chocolate went into some acid.
story_b1_acid_filled:        equ 042h        ; The chocolate went into nibble 0, the prison B1 acid. b1_acid_filled_mark.
story_has_card9:             equ 043h        ; Taken. Set with card9_missing cleared. Nothing tests it.
story_petro_met_again:       equ 044h        ; His fight has started. Nothing tests it; petro_done and petro_beaten follow.
story_petro_beaten:          equ 045h        ; His end sets it. Nothing tests it.
story_at_hamsters:           equ 046h        ; Place: room 39h screen 01h.
story_told_hamster:          equ 047h        ; Script 07h done: Norden on the hamster.
story_told_cheese:           equ 048h        ; Script 08h done: Miller on the cheese. Nothing tests it.
story_hamsters_left:         equ 049h        ; Starts set. Cleared when the last hamster is gone.
story_has_cartridge:         equ 04ah        ; Taken.
story_cartridge_scene:       equ 04bh        ; Prison B1 screen 05h: taking the cartridge starts the scene that walks Snake to the door and then arms the floor to fall. Nothing tests it.
story_metal_gear_beaten:     equ 04ch        ; Its end sets it.
story_gear_dropped:          equ 04dh        ; discard_check found nothing left. Set with gear_burning cleared. Nothing tests it.
story_grey_fox_met:          equ 04eh        ; His fight has started.
story_grey_fox_alive:        equ 04fh        ; Starts set. His end clears it.
story_big_boss_met:          equ 050h        ; His fight has started.
story_has_lighter:           equ 051h        ; Taken.
story_has_spray:             equ 052h        ; Taken.
story_big_boss_beaten:       equ 053h        ; His end sets it. The lighter stops making fire.
story_holly_back:            equ 054h        ; Scene 7 has run: Holly waits by the elevator. restart_zone clears it.
story_at_b3_0e:              equ 055h        ; Prison B3 screen 0Eh reached. Nothing tests it.
story_at_escape_5:           equ 056h        ; Prison escape screen 05h reached. Nothing tests it.
story_natasha_dead:          equ 057h        ; Scene 5 has run. Until then, with bridge_reached set, tower rear screen 04h holds Snake in.
story_at_minefield:          equ 058h        ; Place: Zanzibar rear screens 0Bh and 0Dh.
story_in_zanzibar:           equ 059h        ; Place: the Zanzibar and prison floors.
story_in_tower:              equ 05ah        ; Place: the tower, and the B2 and B3 screens under it.
story_burning_call_due:      equ 05bh        ; Starts set. Script 09h, the burning gear, clears it.
story_crevasse_ahead:        equ 05ch        ; Starts set. Cleared with crevasse_crossed.
story_brooch_call_due:       equ 05dh        ; Starts set. Script 0Ah, the brooch, clears it.
story_in_prison_b3:          equ 05eh        ; Place: prison B3 except screen 0Eh.
story_in_prison_b1:          equ 05fh        ; Place: prison B1.
story_card9_call_due:        equ 060h        ; Starts set. Script 0Bh, the fan on card 9, clears it.
story_night_sight_call_due:  equ 061h        ; Starts set. Script 21h, the fan on Night Sight, clears it.
story_at_night_sight:        equ 062h        ; Place: prison B1 screens 00h-03h.
story_wind_call_due:         equ 063h        ; Starts set. Script 0Ch, the fan on the wind, clears it.
story_terrace_call_due:      equ 064h        ; Starts set. Script 0Dh, Holly on the terrace, clears it.
story_roof_call_due:         equ 065h        ; Starts set. Script 0Eh, Holly on the roof door, clears it.
story_box_call_due:          equ 066h        ; Starts set. Script 0Fh, Campbell on the cardboard box, clears it. The belt on the tower exterior carries nobody until then.
story_tower_ahead:           equ 067h        ; Starts set. Entering tower floor 1 clears it.
story_sand_call_due:         equ 068h        ; Starts set. Script 10h, Holly on the sand, clears it.
story_tap_call_due:          equ 069h        ; Starts set. Script 11h, Campbell on the tap code, clears it.
story_holly_call_due:        equ 06ah        ; Starts set. Script 01h, Holly's introduction, clears it.
story_duct_call_due:         equ 06bh        ; Starts set. Script 12h, Campbell on the ventilation duct, clears it.
story_row_5_ahead:           equ 06ch        ; Starts set. Cleared with row_5.
story_not_gliding:           equ 06dh        ; Starts set. The glide clears it on takeoff and sets it on landing.
story_crawl_call_due:        equ 06eh        ; Starts set. Script 00h clears it.
story_cold_key_unused:       equ 06fh        ; Starts set. Cleared when the frozen brooch opens its door.
story_petro_unthanked:       equ 070h        ; Starts set. Script 13h, Pettrovich's thanks, clears it.
story_marv_uncalled:         equ 071h        ; Starts set. Cleared with marv_called.
story_natasha_clue_due:      equ 072h        ; Starts set. Script 14h, Pettrovich's clue on Natasha, clears it.
story_natasha_ahead:         equ 073h        ; Starts set. Cleared with natasha_met.
story_petro_ahead:           equ 074h        ; Starts set. Cleared with petro_met.
story_hamster_untold:        equ 075h        ; Starts set. Cleared with told_hamster.
story_names_untold:          equ 076h        ; Starts set. Script 15h, Norden on code names, clears it.
story_acid_filled_0:         equ 077h        ; Chocolate in nibble 0. acid_flags_to_pins turns the three into pin flags.
story_snake_loose:           equ 078h        ; Starts set. Cleared with snake_gone.
story_owl_silent:            equ 079h        ; Starts set. Cleared with owl_hooted.
story_big_boss_alive:        equ 07ah        ; Starts set. His end clears it.
story_flame_unarmed:         equ 07bh        ; Starts set. The lighter or the spray clears it.
story_acid_ahead:            equ 07ch        ; Starts set. Cleared with acid_filled. Nothing tests it.
story_told_chocolate:        equ 07dh        ; Script 16h done: Miller on the chocolate. The repeat call tests it.
story_chocolate_untold:      equ 07eh        ; Starts set. Cleared with told_chocolate.
story_wis_ohio_untold:       equ 07fh        ; Starts set. Script 17h, Miller's first reading of WIS. OHIO, clears it.
story_told_wis_ohio:         equ 080h        ; Set as that one is cleared. Miller then says to read it upside down.
story_cold_uncured:          equ 081h        ; Starts set. Cleared with cold_cured.
story_pigeon_loose:          equ 082h        ; Starts set. Cleared with pigeon_caught.
story_at_rear_path:          equ 083h        ; Place: Zanzibar rear screens 0Bh and 0Dh-0Fh.
story_holly_captive:         equ 084h        ; Starts set. Cleared with holly_rescued.
story_at_prison:             equ 085h        ; Place: prison B1, and tower rear screens 09h-18h except the jungle and 15h.
story_always:                equ 086h        ; Starts set. Nothing clears it, so the one record that tests it does not depend on it.
story_at_red_blaster:        equ 087h        ; Place: tower floor 30 screens 04h and 05h.
story_at_heli:               equ 088h        ; Place: Zanzibar rear screens 10h-13h.
story_detector_missing:      equ 089h        ; Starts set. Taking the mine detector clears it.
story_at_forest:             equ 08ah        ; Place: Zanzibar rear screens 00h, 01h, 05h, 06h, and 0Ah.
story_radar_jammed:          equ 08bh        ; Now: in_duct or radar_jam_room keeps the radar blank.
story_in_dark:               equ 08ch        ; Now: dark_room_check has blacked the screen.
story_on_loud_floor:         equ 08dh        ; Now: loud_floor found a floor that carries footsteps.
story_at_running_man:        equ 08eh        ; Place: room 29h past screen 01h.
story_fox_call_due:          equ 08fh        ; Starts set. Script 18h, Kessler on Grey Fox, clears it.
story_heli_untold:           equ 090h        ; Starts set. Script 19h, Campbell on the helicopter, clears it. Nothing tests it.
story_wind_untold:           equ 091h        ; Starts set. Script 0Ch clears it with wind_call_due. Nothing tests it.
story_ultrabox_beaten:       equ 092h        ; Their end sets it. The fan's wind call and the elevator read it.
story_roof_door_melted:      equ 093h        ; Set with roof_door_open. Nothing tests it.
story_entered_1f:            equ 094h        ; Zanzibar 1F reached.
; 95h: nothing sets, clears, or tests it.
story_at_beams:              equ 096h        ; Now: the infrared beams are armed. Miller's cigarette tip tests it.
story_snake_egg_whole:       equ 097h        ; Starts set. Cleared with snake_hatched.
story_owl_egg_whole:         equ 098h        ; Starts set. Cleared with owl_hatched.
story_on_roof:               equ 099h        ; Place: tower roof past the door.
story_holly_heard:           equ 09ah        ; Script 04h done: Holly's call for help. Her elevator-and-pump clue tests it.
story_at_rear:               equ 09bh        ; Place: Zanzibar rear.
story_told_hind:             equ 09ch        ; Script 1Ah done: Kessler on the Hind D. Nothing tests it.
story_at_jungle:             equ 09dh        ; Place: tower rear screens 0Bh, 0Ch, 10h, and 11h, Predator's jungle.
story_roof_door_sealed:      equ 09eh        ; Starts set. hollow_wall_open clears it.
story_told_mines:            equ 09fh        ; Script 03h done. Nothing tests it.
story_heli_beaten:           equ 0a0h        ; Its end sets it. Nothing tests it.
story_freq_campbell_24:      equ 0a1h        ; Campbell was reached on 140.24. codec_slots 0 is 24h from then on.
story_freq_miller_99:        equ 0a2h        ; Script 1Eh done: Carrie. Miller moves to 140.99. That script never runs (docs/UNUSED.md).
story_freq_holly_76:         equ 0a3h        ; Scene 6 has run: codec_slots 3 is 76h.
story_freq_campbell_66:      equ 0a4h        ; Script 0Fh done: codec_slots 0 is 66h.
story_freq_24_ahead:         equ 0a5h        ; Starts set. Cleared with freq_campbell_24.
story_acid_filled_1:         equ 0a6h        ; Chocolate in nibble 1.
story_acid_filled_2:         equ 0a7h        ; Chocolate in nibble 2.
