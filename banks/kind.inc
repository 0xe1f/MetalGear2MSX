; CE00 actor kinds. The first byte of a 5-byte spawn record, and actor.kind.
; Readability only; not emitted. Not in msx.sym.
; Bit 7 is a flag actors_step clears before the dispatch. It is not part of the id.
; The four D800 slots use a different kind byte. The same number there is a
; different actor: boss_heli is 1, and kind_guard is 1.

kind_guard:          equ 001h        ; Soldier. guard_run. Picture picture_guard, colors guard_colors. Frame 0 of that list is the attention pose actors_draw draws while anthem_hold is set in gfx_id 02h.
kind_guard_tail:     equ 002h        ; The green beret on patrol. Same picture as kind_guard. Once Snake is on his screen he leaves (beret_trail_start), and the trail begins. One spawn: Zanzibar 1F sheet 13, cell (5,6).
kind_guard_green:    equ 003h        ; Green beret, same shape as kind_guard_tail. load_spawns_end arms him at D300h, cell (1,5), when beret_trail is 1. beret_run walks while he shares the player's cell and removes him when he leaves. An alert on screen 0Ch rewrites him to kind_guard_tail.
kind_mask_z3f:       equ 004h        ; Zanzibar 3F sheet 00, cell (1,7). Patrols that cell. The alarm hold skips him. The hit timer writes VDP register 7.
kind_mask_z3f_2:     equ 005h        ; Zanzibar 3F sheet 10, cell (4,9). Patrols that cell. The alarm hold skips him.
kind_guard_4f16:    equ 006h        ; One soldier, Zanzibar 4F screen 16h, cell (5,7). guard_run and the guard picture (picture_guard, guard_colors). Was kind_unknown_06.
kind_mask_prison:    equ 007h        ; Tower rear sheet 0E, cell (4,9). Patrols that cell and pauses facing down. The alarm hold takes him.
kind_guard_4f02:    equ 008h        ; Natasha in uniform, Zanzibar 4F screen 02h, cell (1,7). spawn_natasha keeps her only while story_told_marv_czech is set and story_natasha_dead is clear. Same handler and picture as kind_guard. actors_draw and plot_near skip him while natasha_away is set. Was kind_unknown_08.
kind_guard_4f08:    equ 009h        ; One soldier, Zanzibar 4F screen 08h, cell (2,8). Same handler and picture as kind_guard. plot_near leaves him off the radar in a gfx room other than 18h. Was kind_unknown_09.
kind_guard_sleep:    equ 00ah        ; Zanzibar 4F sheets 0D, 0E, and 12. Three on the beds of each. sleeper_run. With the alert up and on the player's cell, he shifts and becomes kind_guard.
kind_sauna_man:   equ 00bh        ; The nude man in the sauna, Zanzibar 4F screen 09h, with a black dot over his privates. No spawn record: sauna_man_tick sends him in through the door. sauna_man_run. Was kind_guard_desert.
kind_guard_still:   equ 00ch        ; Stands. still_guard_run returns, so he does not patrol. The picture-list word at B9FBh is kind_guard's. guard_alert rewrites him to kind_guard when he shares the player's cell and place_test_keep returns clear. spawn_put stores frame 2 on prison B3 and frame 6 on any other pager. mannequin_guards_load stores him on Zanzibar 4F screens 01h and 06h while phase is below phase_alert, and stores kind_guard once phase is there. spawns_zanzibar_1f has one, Zanzibar 1F screen 0Dh, on the upper figure of the left pair. spawns_prison_b3 has three (prison B3).
kind_unused_0d:      equ 00dh        ; 0Dh-0Fh. The dispatch word is 0000, and no spawn record or store makes them. Was kind_unknown_0d. See docs/UNUSED.md.
kind_unused_0e:      equ 00eh        ; Was kind_unknown_0e.
kind_unused_0f:      equ 00fh        ; Was kind_unknown_0f.
kind_boy:            equ 010h        ; A boy in a cap. Walks the guard.route path, or wanders from route 10h on. Sight ray is FFh, so guard_sight rejects him. Touch reads child_texts[guard.route], speaker_child.
kind_girl:           equ 011h        ; A girl with pigtails. The same walker and the same texts.
kind_hamster:        equ 012h        ; Zanzibar hamster. Eleven in spawns_room_39, room 39h. hamster_run. hamster_lure lures them out on screen 0 with equip_ration3, the ration with cheese, unfrozen. Norden's text_norden_hamster names them. Was kind_unknown_12.
kind_naval_mine:    equ 013h        ; Zanzibar B2 sheets 01, 02, 08, 1C, 1D, 1E, 1F, and 21. naval_mines_load arms one at D200h per naval_mine_recs cell while that naval_mines_gone byte is clear. naval_mine_run toggles the frame. State 2 plays song 15h. State 3 blinks colors 7 and 0Ah, then actor_remove clears it and sets the byte.
kind_tank:           equ 014h        ; Zanzibar B3 sheets 08, 03, and 04, and room 2Dh cell (2,7). Patrols the guard.route list. sfx_tank while it shares the player's cell. No shot. actor_cross_edge uses the screen edge.
kind_camera:         equ 015h        ; Wall camera. camera_y slides one pixel a frame along a camera_tracks track and reverses at the far stop. The sprite blinks. State 3 holds it while phase is set and blits the frame into the map. It looks along its frame: 0 up, 1 down, 2 left, 3 right. Spotting Snake plays song 8Eh. 4F screen 15h rides the right wall and looks left.
kind_pigeon:         equ 016h        ; The carrier pigeon, Tower roof screen 03h. Touch forces text_pigeon_note, the note on its leg. It circles, lands, and flies off when Snake comes near without the B2 ration, or with a frozen one.
kind_pigeon_shadow:    equ 017h        ; Its shadow: one black sprite that shrinks as the bird lands and goes when it is down. Was kind_pigeon_fast.
kind_trash_bag:      equ 018h        ; Trash bag, objects.png 1800. No spawn: bag_take arms it at bag_slot (D2C0h). bag_follow keeps it by actor slot 7, the guard who carries it on Zanzibar 4F. plot_near skips it. Seen in play dropping out of a chute on Zanzibar B2 (zone 06), room 10. Which screen id that is has not been traced. Was kind_unknown_18.

; D800 boss kinds. boss_run indexes boss_run_handlers by kind-1.
; Same numbers as the CE00 kinds above. A different actor.

boss_heli:           equ 001h        ; Zanzibar rear sheets 10-13. Record on 12.
boss_metal_gear:     equ 002h        ; Prison B3 sheet 08. The scroll fight. Fires the enemy_shots kind 6 shot and the metal_gear_shots objects.
boss_black_color:    equ 003h        ; Zanzibar 3F sheet 06.
boss_running_man:    equ 004h        ; Room 29, sheets 29 2 through 29 5. Record on 29 5.
boss_night_sight:    equ 005h        ; Prison B1 sheet 01. Clearing him stores boss_pettrovich at bosses+020h.
boss_red_blaster:    equ 006h        ; Tower floor 30 sheet 04.
boss_predator:       equ 007h        ; Tower rear sheet 10.
boss_pettrovich:     equ 008h        ; Prison B1 sheet 05. Starts on the bed, then sticks to Snake.
boss_grey_fox:       equ 009h        ; After Metal Gear is gone. Cartridge, minefield, ring.
boss_big_boss:       equ 00ah        ; Prison B3 sheet 06.
boss_ultrabox:       equ 00bh        ; Four bodies in elevator car slot 5, and the gate that starts them.

; The kinds in shots: what Snake fired or threw. Nothing makes a 4.

fired_handgun:       equ 001h
fired_smg:           equ 002h
fired_grenade:       equ 003h
fired_stinger:       equ 005h
fired_remote:        equ 006h
fired_gas:           equ 007h        ; the gas grenade
fired_mouse:         equ 008h

; The kinds in enemy_shots. Nothing makes a 2. The hit is in enemy_shot_damage.

enemy_notice:        equ 001h        ; no shot: the question mark over a guard who heard something
enemy_grenade:       equ 003h        ; Red Blaster's
enemy_round:         equ 004h        ; a guard's
enemy_star:          equ 005h        ; what Black Color throws
enemy_boss_round:    equ 006h        ; Night Sight, Metal Gear, Ultrabox
enemy_heli_round:    equ 007h        ; the helicopter
enemy_boss_round_2:  equ 008h        ; Predator, Big Boss
