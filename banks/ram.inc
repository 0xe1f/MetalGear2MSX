; Confirmed work-RAM. Readability only; not emitted.
; Kept out of msx.sym so z80dasm does not rewrite every matching immediate.

EXPTBL:              equ 0xFCC1  ; primary-slot expanded flags
CLIKSW:              equ 0xF3DB  ; 0 = key click off
H_KEYI:              equ 0xFD9A  ; key interrupt hook
H_TIMI:              equ 0xFD9F  ; timer interrupt hook
DPPAGE:              equ 0xFAF5  ; BIOS: the VRAM page on display
RG23SAV:             equ 0xFFF6  ; BIOS copy of R#23, the vertical scroll
H_PHYD:              equ 0xFFA7  ; disk hook. C9h means no disk interface.
DISKVE:              equ 0xF323  ; pointer to the pointer of the disk error handler
KANAMD:              equ 0xFCAD  ; kana keyboard: 0 in the order of the 50 sounds, else JIS
BDOS:                equ 0xF37D  ; Disk BASIC entry, function in C
H_STKE:              equ 0xFEDA  ; stack-ready hook (BIOS calls this after INIT returns)

cart_slot_id:        equ 0xC399  ; cartridge slot id, built by cart_slot
saved_htimi:         equ 0xC39A  ; 5-byte copy of the BIOS H.TIMI hook
; Four routines run from RAM, since they change banks or run in the interrupt. h_stke
; copies them here.
sound_reset_ram:     equ 0xC000  ; sound_reset_src: silences the sound driver
irq_ram:             equ 0xC200  ; irq_src, the target of H.KEYI
irq_status_ram:      equ 0xC2A0  ; irq_status_src: which VDP interrupt it is, and the raster split
sound_play_ram:      equ 0xC340  ; sound_play_src: starts song A
bank_4000:           equ 0xC380  ; mirror of the bank at 4000h
bank_6000:           equ 0xC381  ; mirror of the bank at 6000h
bank_8000:           equ 0xC382  ; mirror of the bank at 8000h
bank_a000:           equ 0xC383  ; mirror of the bank at A000h

pager_index:         equ 0xCA4A  ; the zone. Ids are in zone.inc. Indexes gfx20_map and gfx18_map.
screen_id:           equ 0xCA4B  ; second byte of the (pager_index, screen_id, player_state) key
player_state:        equ 0xCB00  ; the player's action. dispatch_handler indexes player_states. Ids are in state.inc. set_handler writes op_id too. Scene particle slots also start at this address.
; Two axes of one position. load_pos returns pos_y in E and pos_x in D.
; clamp_pos_y keeps pos_y in 11h..BFh; clamp_pos_x keeps pos_x in 09h..B7h.
; Both windows are 0AEh units wide. pos_y is vertical and pos_x is horizontal.
; Up decreases pos_y and down increases it. Left decreases pos_x and right
; increases it. Leaving a screen through the low end of an axis wraps to
; the high end of the next screen, and the other way around.
pos_y:               equ 0xCB03
pos_x:               equ 0xCB05
; Low bytes of the 16-bit positions. pos_y and pos_x are the high bytes.
; add_pos_y / add_pos_x add DE into the word. clear_pos_frac zeros these two.
pos_y_frac:          equ 0xCB02
pos_x_frac:          equ 0xCB04
; 1 up, 2 down, 3 left, 4 right. That is toward low pos_y, high pos_y,
; low pos_x, and high pos_x. Index base 1.
dir:                 equ 0xCB0E
; 0, or 1..4 in the same order as dir, once that edge is crossed.
edge_id:             equ 0xCA41
; Which flight of the tower stairs, 0 through 8. Entering floor 10
; stores 0. Entering floor 20 stores 8. Screen 2 increments it and
; screen 3 decrements it. stair_sign_draw draws that flight. The roadblocks
; run while it is 2, and the collapses while it is 6.
stair_step:          equ 0xCA43
; 4F screen 05. zone_arm stores 1 and nothing clears it. While it is set,
; dark_room_check wipes the playfield, pin_in_dark blacks a pin, and the
; collapse opening is not stamped. equip_night skips all three, so the
; room and its holes show only with the goggles. dark_3f_00, dark_3f_10, dark_room_0c,
; and dark_4f_0e are the same flag for other screens.
dark_4f_05:          equ 0xCACC
; 3F screen 10h. The word store in zone_arm leaves it 0. While it is
; set, that screen's collapse opening is not stamped.
dark_3f_10:          equ 0xCACA
; Indexes added to zone_tile_limits + pager_index*8 by apply_idx.
; room_tile_sets_go returns the high nibble in L and the low nibble in H.
; room_tile_sets stores that pair at idx0.
; load_map stores the same split of the BD28h byte for this screen.
idx0:                equ 0xCA4C
idx1:                equ 0xCA4D
; Snake made no way this frame: no arrow is held, or a wall, an edge or a door stopped him.
; Nonzero skips the rest of the step. Guards and the bucket ask it whether he walks.
stopped:             equ 0xCB0F
; Nonzero makes the step and handler paths return early.
hold:                equ 0xCB16
; Which end of a span the body is measured from. 0 is fully in play.
; 1 is the high pos_y end and 2 is the low end. span_store writes it.
; camo_mat_tick writes 1 or 2 for a crouch on camo_mat. swamp_tick writes 2.
expose_side:         equ 0xCB28
; Pixels of the 20h body still outside that end, clamped to 20h.
; set_hidden sets hidden when this is below 7 on side 1, or below 6 on side 2.
; snake_box and snake_hide_part clip to it. swamp_tick counts it down to act_death.
expose:              equ 0xCB29
; Phase inside act_crouch. crouch_tick indexes crouch_phases with it.
; 0 counts stoop_left down, the tuck. 1 probes. 2 crawls. 3 inches, and a new
; dir sends it back to 1. begin_crouch stores 0. enter_crouch stores 2.
; A blocked crawl probe makes crouch_crawl fall into crouch_again, which stores 0.
crouch_phase:        equ 0xCB2E
; Nonzero while the crouch pose is up. begin_crouch stores 1. The bank 0E
; path that sets player_state to act_crouch stores 1. crouch_end, slide_end,
; and duct_land_tick clear it. try_nudge then probes with the long group.
; pin_reach, the door waits, predator_near, and weapon_veto_low all treat it as crouched.
crouched:            equ 0xCB31
; Three tile bytes. probe_group stores each open cell of the probe here,
; first sample at the last byte. step_blocked reads them. On Zanzibar rear
; screens 02h, 03h, 04h, 08h, and 09h, swamp_ahead_go blocks the step when one
; is swamp and the player is crawling, in the box, or in the bucket.
probe_tiles:         equ 0xCAED
; Set once expose is under that threshold. guard_sight returns, so the sight
; ray does not run, unless in_truck is 0Dh. snake_box, snake_touch_box, and snake_body_box
; return NZ, so there is no hurtbox. set_hidden clears it when the
; threshold is not met.
hidden:              equ 0xCB32
; Alarm phase. 0 is patrol: guard_sight may sight the player, and a noise
; sends a same-cell soldier to state 0Ah. The fence punch stayed here.
; 1 is the search search_begin stores after an alert. search_tick and hunter_gone
; run only then, and a noise sends the soldier to state 6. 2 is
; phase_alert: raise_alert stores it when the sight ray hits, guard_sight
; stops retesting, and alert_song plays the alert theme. alert_tick can
; step 2 down to 1. 3 is phase_lock: raise_alert stores it for its pager,
; screen, and gfx_id tests, and alert_lasts_4f06 stores it on pager 4 screen 6.
; The infrared beams enter at alert_tail and store it for gfx 31h.
; alert_tick does not step 3 down. alert_new_screen does not call alert_end
; while gfx_id is 31h, so the lock holds in that room. alert_end and
; alert_off_quiet clear it. A word store here also zeros scan_empty.
phase:               equ 0xCA5F
; Angle from an actor to the player, in a 256-unit circle. aim_angle writes
; it: 0 is right, 40h down, 80h left, C0h up. aim_sector folds it into eight
; 45-degree sectors. 0 is right, 2 down, 4 left, 6 up.
aim_ang:             equ 0xCA5D
phase_alert:         equ 002h
phase_lock:          equ 003h
; Infrared beams. Pager 3 screens 0Fh, 0Bh, and 14h, gfx 0Dh, and gfx 31h
; cell1 6 and 8 (tower rear room 31, screens 1 and 3). cell1 7 is the
; corridor and arms nothing. beam_arm copies one bank 38 header. A hit
; plays song 8Eh and enters alert_tail. Drawn only while the cigarettes
; are equipped. The hit test does not check equipment or crouch.
; beam_on is nonzero while a pattern is armed. phase clears it.
beam_on:             equ 0xCA68
; Frames until the next of the four patterns. The header reloads it,
; and beam_tick reloads 20h. menu_close and the codec hangup store 1,
; so the next tick changes the pattern.
beam_timer:          equ 0xCA69
; Which of the four pattern ids. beam_cycle keeps the low 2 bits.
beam_pat:            equ 0xCA6A
; Four pattern indexes, copied from the header.
beam_pats:           equ 0xCA6B
; Next rectangle in the flat list. beams_test clears it, beam_rect_next counts it
; up, and beam_rect_pick reads one record per step. FFh ends the walk.
beam_step:           equ 0xCB74
; 16 roadblock slots, 0Ch each. roadblock_load copies 0Ah bytes and
; leaves the last two 0. roadblock_show draws the line. roadblock_hit
; pushes and spends the hits.
roadblock_slots:     equ 0xE100
; Sonar. sonar_rooms is the list. sonar_arm matches pager and screen and
; stores the origin. sonar_tick draws the square and catches the player.
; Nonzero while a ping is armed. A match increments it. The alarm, a
; phase already set, and slide_enter store 0.
sonar_on:            equ 0xE230
; 0 grows the square and draws it. 1 wipes it. 2 is the pause.
sonar_state:         equ 0xE231
; Counts down. Grow and wipe reload 2, so the radius steps every other
; frame. The pause reloads 30h. Tower floor 10 skips that countdown.
sonar_wait:          equ 0xE232
; Origin. The record's third byte is Y and the fourth is X.
sonar_y:             equ 0xE233
sonar_x:             equ 0xE234
; Half the side of the square. Starts at 4 and grows by 8. The outline
; stops before it reaches 31h, so the last ring is radius 28h.
sonar_radius:        equ 0xE235
; menu_close and the codec hangup store 1. The next tick clears it and
; copies the background again, because those screens redrew the page.
sonar_save:          equ 0xE236
; 1 once the square catches the player, or the remote missile or the mouse
; in the first shots slot. The alarm clears it.
sonar_hit:           equ 0xCA73
; Frames from that catch to the alarm. The catch stores 4.
sonar_delay:         equ 0xCA74
; Sweep column. 0 walks it right and 1 walks it left. radar_back
; clears this word, so the next byte starts the column at 0.
sweep_dir:           equ 0xE202
; Column index, 0 through 1Ch. X is this times 2, plus C3h.
sweep_col:           equ 0xE203
; Where the red dot is drawn. plot_snake copies pos_y and pos_x here
; unless in_truck is set. truck_enter stores the outside point while
; Snake is in a truck, and the dot stays there.
radar_y:             equ 0xE204
radar_x:             equ 0xE205
; 0 plots a dot. 1 puts the floor back: actors copy from the other
; page, and a mine is plotted in color 0.
dot_clear:           equ 0xE206
; How many bits radar_picture_put has stored in the current E900h byte. Wraps at 8.
pack_bits:           equ 0xE207
; Alert corner blink, 0 through 3. radar_reset stores 0800h here, so the
; wait starts at 8 and this phase starts at 0.
blink_phase:         equ 0xE208
; Frames left before blink_phase steps. Reloaded from the phase bit.
blink_wait:          equ 0xE209
; Frames left before the dots are erased and drawn. open_room and
; radar_back store 1Ch. 0 keeps the pass running every frame.
dot_wait:            equ 0xE20B
; Eight beam slots. figure_store_load's ld hl,0e280h is a VRAM address, not this.
beam_slots:          equ 0xE280
; Set when the phase-2 actor scan retags nothing. The later path clears it
; and continues; zero returns.
scan_empty:          equ 0xCA60
; DY high byte in hmmv. Writers store 0 or flip bit 0, so this is the VRAM page.
vram_page:           equ 0xCA42
; 0 while the zone's own map is showing. 01h-39h is one room on that zone
; (an elevator, the freezer). enter_room stores it with AND 3Fh and leaves
; the zone selected. Indexes the word table at 64B6h and the byte at 0BE63h.
gfx_id:              equ 0xCA76
; Conveyor outcome, copied with the next two bytes by belt_scan.
; 0 warps to tower floor 1 screen 02. 4 sets pos_y to 2Fh.
; Any other value starts the truck ride (seq_id 6).
belt_mode:           equ 0xCAA5
; pos_y below this makes belt_hide set expose_side while the belt pulls.
belt_cover:          equ 0xCAA6
; belt_pull stops when pos_y falls below this, then belt_mode runs.
belt_stop:           equ 0xCAA7
; Elevator view. 0 on the map. enter_car stores 1. Step 7 stores 2
; once door_open has shut. pair_tiles skips the map doors while it is set.
car_phase:           equ 0xCA77
; Sweep passes left on the radar. open_room and radar_back store 5.
; Each time the column restarts this counts down, and sfx_radar plays
; while the result is still at least 2. 0 stops the column. The dots keep moving.
radar_count:         equ 0xCA7A
; Base of the packed radar pictures in the RAM slot at C386h.
; One screen is 29h bytes. A gfx_id room is packed at 8C00h instead.
radar_base:          equ 0xCA9E
; Ration latch. The freezer (Zanzibar 4F, room 11h) sets it. The HUD icon
; becomes (90h, A0h) and a ration cannot be eaten. thaw_timer counts down
; from 1000h once that room is left; 0 clears the latch and restores (80h, A0h).
; The sauna (Zanzibar 4F, screen 9) clears the latch at once.
frozen:              equ 0xCAB6
; Frames left until a frozen ration thaws. A word.
thaw_timer:          equ 0xCAB7
; 0 outside the freezer and the sauna. climate_freeze steps brooch_frame
; down toward 0. climate_heat steps it up toward brooch_hot.
climate:             equ 0xCA8E
climate_freeze:      equ 001h
climate_heat:        equ 002h
; Brooch icon index. 2 is the brooch. 0 is the freezer key and
; brooch_hot is the sauna key. 1 and 3 are the shape in between.
brooch_frame:        equ 0xCA89
brooch_hot:          equ 004h
; Zone grid. cell0 increases up and cell1 increases right.
; sub_8100h matches the pair to ix+0Ah/ix+0Bh.
; explosion_sound treats a difference under 2 against ix+4/ix+5 as a hit.
cell0:               equ 0xCA50
cell1:               equ 0xCA51
; 0/1 flag on actor steps. Handler dispatch returns when it is set.
; One path sets step_frame when it is set.
busy:                equ 0xCB3C
; The routine (bgm_*, sfx_*) of the song songs_tick is to start once song_wait is over.
; 0 for none.
song_due:            equ 0xCA19
; The song of the place, as area_song_pick last chose it. area_song_change and
; area_song_enter store it, and do not fade when the new one is the same. reset_room stores FFFFh.
area_song:           equ 0xCA20
; Index into the area-music lists at B40Ch. area_song_pick reads it. 0 is the
; opening: pager 0 plays bgm_zanzibar and pager 1 plays bgm_facility.
; zone_arm stores 0Ah on the first entry to pager 1, and that list plays
; bgm_facility for both. Scripts store other indexes as the story moves.
area_music:          equ 0xCA22
; Zanzibar anthem in gfx_id 02h. 0 is idle. 1 waits out anthem_wait (012Ch
; after enter_room). 2 waits out the fade (00B4h). 3 means the anthem is
; playing. raise_alert and clear_anthem store 0, so a sighting or the song
; ending drops the sequence.
anthem_phase:        equ 0xCAF6
; Word. irq_src counts it down once a frame. arm_anthem stores 012Ch.
; anthem_tick stores 00B4h when the first wait ends.
anthem_wait:         equ 0xCAF7
; Set while song 82h or 88h is the song the driver started. Other songs
; clear it, and chan_end clears it when that song's PSG A ends. area_song_enter,
; door_up_close, sauna_man_tick, search_begin, and area_song_back return while it is set, so
; the area theme and those spawns wait.
anthem_run:          equ 0xC697
; chan_end sets this when song 82h or 88h ends on PSG A. songs_tick clears
; it and restores the area theme. Leaving gfx 02h during the anthem clears
; it too.
anthem_done:         equ 0xC690
; Nonzero while the anthem holds the soldiers. anthem_tick and the cassette
; store 1. at_attention steps 1 to 2 when a soldier shares the player's cell,
; and skips that soldier's step. search_tick and the phase-2 spawn return.
; In gfx_id 02h, actors_draw draws the attention pose. clear_anthem stores 0.
anthem_hold:         equ 0xD443
; The truck Snake is inside, 0 for none: the first byte of its truck_doors record.
; truck_doors_test looks whether he walks up into the back of one. truck_enter puts him
; inside at (AEh, 60h), and truck_leave puts him back in front of it.
in_truck:            equ 0xCA65
; Stream bytes below 81h are compared with lim0; the rest with lim1.
; apply_idx writes the pair from the pager table. truck_enter stores 12h
; here when it places the player inside a north-facing truck.
lim0:                equ 0xCA4E
lim1:                equ 0xCA4F
; Index within game_mode. 0 runs the live frame. Cleared when that
; mode changes, and incremented to advance. Mode 5 dispatches jt_7400
; on this byte (13 entries). 4 is the codec (play_radio): the opening call stays
; there from landing_end until the hangup returns it to 0.
seq_id:              equ 0xCA01
; Incremented on the game_mode dispatch. Low 2 bits gate one path; also mixed with R.
tick:                equ 0xCA03
; Codec step. codec_run dispatches codec_dial through codec_meter_climb on it.
codec_step:          equ 0xD793
; Codec frequency index, 0 through 9. meter_climb climbs it and meter_draw redraws it.
; freq_sound_check plays song 2Eh when it passes 8 on the way down.
freq_idx:            equ 0xD79A
; Two BCD digits after the decimal of the codec frequency. freq_draw_all draws
; this byte, then the next, then the low nibble of the third, from the right.
; 01h 40h 85h is 140.85. 01h 40h 15h is 140.15. freq_set_caller copies a saved
; contact here. dial_move adds or subtracts 1 as BCD. Left and right tune it.
freq_frac:           equ 0xD790
; 1 leaves the codec. radio_close stores it. radio_open clears it on entry.
; play_radio returns while it is 0. Set, with E040h clear, clears seq_id.
codec_leave:         equ 0xD7B4
; Countdown the codec steps reload. A script's FEh counter is stored here too.
codec_wait:          equ 0xD7B6
; Hamster room (gfx_id 39h). 0 until hamster_arm stores 1 on screen 1.
; hamster_lure increments it to 2 when the cheese ration draws them out.
; crouch_keys refuses the crouch while it is set and story_hamsters_left is set.
; leave_room clears it on leaving room 39h.
hamster_phase:       equ 0xD43B
; Hamsters that have left off the bottom (hamster_run state 6). At 0Bh, all
; eleven, hamster_tick starts sending them back.
hamster_out:         equ 0xD44C
; Frames between returns. hamster_tick counts it to 10h.
hamster_wait:        equ 0xD44D
; Next hamster to return, 0 through 0Ah. hamster_tick re-arms that CE00
; slot at state 8, (4Ch, 60h). enter_room and hamster_lure clear these three.
hamster_back:        equ 0xD44E
; CE00 slot 13h (D2C0h). bag_take stores kind_trash_bag here and bag_put_down
; clears it.
bag_slot:            equ 0xD2C0
; Sixteen saved contacts, one BCD freq_frac each. codec_slots_init copies codec_slots_start here.
; codec_slot_find matches freq_frac against them and stores the slot in codec_slot.
; Story flags overwrite slots 0, 1 and 3 (mark_box_call, campbell_24_found, holly_scene_end).
codec_slots:         equ 0xD7A0
; Slot of the last codec_slot_find hit. codec_slot_answer indexes codec_answers with it.
codec_slot:          equ 0xD7BE
; 1 when a trigger record matched. calls_find and codec_find_answer clear it. codec_send_wait hangs
; up (step 4) while it is 0, so a roll of script 0 is no answer.
codec_hit:           equ 0xCA9C
; The script take_rec picked. script_speaker reads its speaker. codec_answer runs it.
codec_script:        equ 0xD7B7
; One past the action byte of the record take_rec took. codec_list_resume continues
; the FEh records after it.
codec_rec:           equ 0xD7B9
; 1 while the 140.07 radio plays. music_radio sets it once and starts music_radio_song.
; Tuning away clears it and radio_song_end restores the area song. The codec
; strips (portrait_scan_off, portrait_scan_step, portrait_scan_on) hold still while it is set.
radio_on:            equ 0xCABE
; Snake is in the ventilation duct into a building: Zanzibar exterior with
; cell0 5, or the Tower exterior with cell0 2 (duct_check). Every room
; new_screen recomputes it. While it is set
; the radar stays blank, the area song is bgm_duct, equip_veto and tape_veto
; refuse items, and music_radio refuses the radio. Entering it ends an alert
; and plays sfx_duct_beat.
in_duct:             equ 0xCA64
; 1 arms an incoming call. opening_call_start and boss_call_start set it. codec_dial plays
; bgm_call once the countdown ends, when opening_on is set. The hangup clears it.
incoming_call:       equ 0xD7BB
; Class of the tile at pos_y/pos_x. 1 = tiles 90h..B3h, 2 = B8h..DBh, 0 otherwise.
; Incremented when diving is set. Readers split on values below 2.
tile_kind:           equ 0xCB3F
; Index for the dispatch_a tables in bank 0C (15 entries). Also compared with 2, 4, 0Bh, 0Ch.
op_id:               equ 0xCB01
; Held controls. 1 = pressed.
; Bank 06 ORs the joystick in. Bank 3F is the keyboard alone, and maps M but not N.
input:               equ 0xCA08
in_up:               equ 001h        ; bit 0. Also joystick up.
in_down:             equ 002h        ; bit 1
in_left:             equ 004h        ; bit 2
in_right:            equ 008h        ; bit 3
in_shoot:            equ 010h        ; bit 4. Space or joystick A.
in_punch:            equ 020h        ; bit 5. M, N, or joystick B.
; Rising edge of input. A bit is set on the sample it goes from 0 to 1.
input_edge:          equ 0xCA07
; Held F1..F5 and Return. 1 = pressed.
func:                equ 0xCA0A
func_f1:             equ 001h
func_f2:             equ 002h
func_f3:             equ 004h
func_f4:             equ 008h
func_f5:             equ 010h
func_return:         equ 020h
; Rising edge of func.
func_edge:           equ 0xCA09
; Equipped equipment. Index of the 4-byte record at equip_recs. 0 = none.
; Names are in equip.inc. equip_confirm copies menu_item here.
; Use decrements its BCD count and clears this byte when the record is empty.
; The binoculars skip part of the live frame. One path then stores 0Ch in seq_id
; instead of clearing it. The cardboard box rewrites an actor within 30h on both axes.
equipped_item:       equ 0xCB21
; Equipped weapon. Index of the 4-byte BCD record at weapon_recs. 0 = none.
; Names are in weapon.inc. weapon_confirm copies menu_item here.
; use_weapon (bank 2) dispatches held_handlers on it, 14 entries. IX is the shots slot.
; holly_handgun_give stores the handgun. pin_handgun fills that same slot.
; weapon_spend leaves the handgun and the
; submachine gun selected, and clears any other id whose count is 0.
equipped_weapon:     equ 0xCB20
; Nonzero is the suppressor. The handgun and the submachine gun then play
; song 3Ah and skip noise_make. Clear plays sfx_shot and the shot is a noise.
; The HUD copies its icon when this is set.
suppressor:          equ 0xD634
; 32 slots of 16. One color byte per sprite line. sprite_attr follows.
sprite_color:        equ 0xDA00
; 32 slots of 4. Byte 0 is sprite Y. E0 means the slot is empty.
; clear_sprites fills all 128 bytes with E0.
sprite_attr:         equ 0xDC00
; VRAM address of the sprite color table. F000h or F400h.
; flip_sat stores it with sat_attr, which is 200h later.
sat_color:           equ 0xCA0C
; VRAM address of the sprite attribute table. F200h or F600h.
sat_attr:            equ 0xCA0E
; BIOS copy of VDP register 1. Bit 6 enables the display.
RG1SAV:              equ 0xF3E0
; BIOS copy of VDP register 2. show_page keeps bits 4-0.
RG2SAV:              equ 0xF3E1
; BIOS copy of VDP register 4. show_page keeps bits 3-0.
RG4SAV:              equ 0xF3E3
; BIOS copy of VDP register 8. Bit 1 disables sprites.
RG8SAV:              equ 0xFFE7
; Tile-grid style. The low byte picks the drawer. The high byte is passed to
; that drawer as C.
grid_style:          equ 0xCA48
; VRAM address base for draw_list. The high byte is the entry's B. The low byte is 0.
draw_base:           equ 0xCA46
; Maximum health. Also the width of the 3-pixel bar at (10h, CBh).
; set_bars stores 20h here and in player_health. set_max_health stores rank*8+20h in both.
player_health_max:   equ 0xCA52
; Current health. A ration fills it to player_health_max. life_lose_2 subtracts 2.
; Staying 0 after call_heal_auto enters act_death. Painted in AAh; bit 0 is ignored.
player_health:       equ 0xCA53
; Rank. bar_step increments it and adds 8 to player_health_max. set_max_health
; stores rank*8+20h in both health bytes, and leaves them when this is 0.
; checkpoint_take copies it. Slots 0..0Ch take a BCD cap from item_caps.
; The three rations take theirs from cap_ration. Both lists are eight
; words, one per rank. The screen 0Ah ammo pin was rank 0.
rank:                equ 0xCAB5
; Width of the O2 gauge at (88h, CBh). 20h, or 40h with the oxygen tank.
; set_bars stores 20h here and in player_oxygen. The gas gauge uses the same slot.
player_oxygen_max:   equ 0xCAC4
; O2 level. tile_kind of at least 2 counts it down by 2, and 0 then drains
; player_health. Equipping the tank on a tile_kind below 2 stores 40h in both.
; Painted in AAh; bit 0 is ignored.
player_oxygen:       equ 0xCAC5
; Base of the 16-byte tiles expand_map adds to a tile id times 16.
tile_ptr:            equ 0xCA44
; Nonzero skips the phase-0 call that draws the frame. One init stores 1.
frame_done:          equ 0xCABA
; 1 while F1 has the game paused. live_frame toggles it. The IRQ skips its
; countdowns, and the live frame returns at upload_sat. Opening the panel
; plays song 06h.
paused:              equ 0xCAC0
; Passed to the bank 0C refresh. 0 hits both VRAM pages. 1 hits the other page.
page_span:           equ 0xD455
; HMMM or LMMM command byte, saved across the tile-address call.
blit_cmd:            equ 0xCA1B
; Counted down before a spawn at entry_pos. Zero skips the spawn.
; Set to 2, or to 0 when phase is 0. A value of 1 is kept.
spawn_left:          equ 0xD41A
; Starts equal to spawn_left. Counted down while phase is 1.
; Hitting 0 clears phase.
phase_wait:          equ 0xD41F
; Zanzibar 4F screen 06h. mannequin_guards_load stores rand_byte masked with 3.
; mannequins_draw reads it as the mannequin_guard_trios record: which three figures are actors.
dummy_trio:          equ 0xD42D
; Where a noise was heard. noise_tick stores pos_y then pos_x when
; noise_wait hits 0. The actor path reads them back.
noise_y:             equ 0xD41C
noise_x:             equ 0xD41D
; Countdown to that store. The metal-grating step stores 4, and so
; does any other surface except class 6. A blocked punch takes noise_make,
; which stores 4 here while phase is below 2. A roadblock stores 2.
; draw_map stores 0. noise_tick counts it down, and 0 may send a
; same-cell actor into state 0Ah toward noise_y/noise_x.
noise_wait:          equ 0xD446
; 1 while the mark box at mark_box_rec is up. box_mark and say_line set it.
; box_close and draw_map clear it. play_live holds seq_id at 9 until it clears.
box_on:              equ 0xCA28
; Nonzero while the pack is being emptied. discard_start (bank 06) sets it to 1 and clears most item records.
; In this mode the item menus mark the items that can go, trigger A throws the selected one away, and
; bar_tick drains player_health. discard_check clears it once every record of weapon_recs and equip_recs is empty.
discard_mode:        equ 0xCB4B
; Truck ride (seq_id 6, bank 08 at BC53h). belt_pull stores 1 here and 0
; in truck_ride_state when belt_mode is not 0 or 4. play_truck_ride runs it instead of
; the live frame, so landing_belt_due stays set until the ride ends. The first live
; frame then scans the belt the landing point sits in.
truck_ride_on:       equ 0xE1F0
; Elevator block. car_run dispatches elev_step. The 1F screen 0Bh call is
; call_recs record 0: elev_slot 2, door at (70h, 7Fh), walk-in top A8h.
; in_car is 0 on the map. enter_car stores 1, and door_origin then uses (50h, 28h).
in_car:              equ 0xD8C0
; Step of car_run. The 1F call ran 1, 2, 3, 4, then 6.
elev_step:           equ 0xD8C1
; 1-based slot in cars. 0 means no car is selected. The 1F call stored 2.
elev_slot:           equ 0xD8C2
; Countdown for the current elev_step. Step 2 loads 20h, step 4 loads 40h.
elev_wait:           equ 0xD8C3
; Ride direction from the car panel. 0 is none, 1 is up, 2 is down.
; car_buttons stores it. 1 increments floor_idx and elev_floor. 2 decrements
; them. enter_car stores 0. Down is refused at floor_idx 0. Up is refused
; once floor_idx has reached floor_lim.
elev_dir:            equ 0xD8C4
; Door blit origin, copied from the call record. door_top is the walk-in Y.
door_y:              equ 0xD8C6
door_x:              equ 0xD8C7
door_top:            equ 0xD8C8
; Door row. 0 is shut and 10h is open. The open and close steps add or subtract 2.
door_open:           equ 0xD8C9
; Copied from the car when it arrives. floor_lim is car.last, floor_idx is car.idx.
floor_lim:           equ 0xD8CB
floor_idx:           equ 0xD8CC
; Floor of this pager. elev_floor_here loads it. The 1F call kept it at 1.
elev_floor:          equ 0xD8CD
; Button picture position, and the call hitbox. Y then X.
btn_y:               equ 0xD8CF
btn_x:               equ 0xD8D0
; Floor elev_dest_next stores after it steps floor_idx. car_rides walks elev_floor
; until it matches. ambush_ride counts elev_floor down to it.
elev_dest:           equ 0xD8D2
; Step of the truck ride, dispatched by truck_ride_step.
truck_ride_state:    equ 0xE1F1
; Frames to wait in the current step.
truck_ride_wait:     equ 0xE1F2
; Y of the other person in the truck, 0FFh at the start. truck_ride_scroll counts it up.
truck_ride_y:        equ 0xE1F3

; State the routines share, in address order. Slots are arrays of the structs in the .inc files.
ram_slot:            equ 0xC386  ; slot id of the page 2 RAM that holds the disk work area and the radar pictures
boot_slots:          equ 0xC388  ; primary slot register, as INIT found it
sram_id:             equ 0xC38A  ; slot id of the SRAM cartridge, FFh with none
save_medium:         equ 0xC38B  ; bit 0 a disk drive, bit 1 the SRAM cartridge. save_medium_find. 0 leaves only the password
fcb_ptr:             equ 0xC390  ; the FCB of the slot being read or written
disk_sp:             equ 0xC392  ; stack to restore when a disk or SRAM call fails
disk_keyi:           equ 0xC394  ; H.KEYI opcode to restore after a disk call
save_mode:           equ 0xC39F  ; 0 SAVE, 1 LOAD
checkpoint:          equ 0xC700  ; struct save. save_checkpoint writes the place, checkpoint_pack the rest
game_mode:           equ 0xCA00  ; mode_dispatch dispatches it. seq_id is the step inside the mode.
song_wait:           equ 0xCA18  ; frames before area_song_change may change the theme again
split_on:            equ 0xCA1C  ; the raster split: irq_status_src switches page and scroll at the panel line
intro_step:          equ 0xCA2C  ; intro_run step, from 1
intro_substep:       equ 0xCA2D
intro_delay:         equ 0xCA2E  ; word
intro_count:         equ 0xCA30
dbg_unseen:          equ 0xCA3C  ; debug menu INS and DEL: guards do not notice Snake
dbg_pause:           equ 0xCA3E  ; debug menu: 1 paused, 2 sprite viewer, 3 cursor
dbg_scroll:          equ 0xCA3F  ; debug menu: R#23 while paused
gas_left_max:        equ 0xCA54  ; width of the gas gauge, 20h or 40h
gas_left:            equ 0xCA55  ; gas gauge level. tick_gas in the rooms of gas_rooms drains it by 2.
wind_dir:            equ 0xCA61  ; 1 north, 2 south, 3 west, 4 east: where it blows gas and smoke
follow_mode:         equ 0xCAA0  ; who walks behind Snake: 0 nobody, 1 follower_a, 2 and up follower_b as well, 4 follower_c alone
wind_kind:           equ 0xCAB0  ; jt_wind index for this screen: 0 the terrace script, 1 always south, 2 changes at random
wind_step:           equ 0xCAB1
wind_wait:           equ 0xCAB2
fade_mode:           equ 0xCADA  ; 1 fading out, 2 fading in, 0 done
fade_wait:           equ 0xCADB
gauge_on:            equ 0xCAE2  ; the O2 or gas gauge is on the panel
gait:                equ 0xCB0A  ; step_words entry: the walking speed
step_count:          equ 0xCB13  ; index into step_pat
step_frame:          equ 0xCB14  ; step_pat[step_count], the frame of the walk
gait_wait:           equ 0xCB15  ; frames to the next step_count
pose_id:             equ 0xCB17  ; pose of the punch, the crawl, and the held items
resume_state:        equ 0xCB35  ; player_state and op_id to return to, 0 or 1
pose_dy:             equ 0xCB43  ; added to pos_y for what Snake holds
landing_step:        equ 0xCB48  ; the opening landing, landing_run
landing_wait:        equ 0xCB49
drawn_weapon:        equ 0xCB52  ; the weapon the pose shows, 0 for the handgun, lighter, or none
shots:               equ 0xCB80  ; 6 slots of 10h, what Snake fired or threw
plastics:            equ 0xCC00  ; 8 slots of 10h, the plastic explosives in place
mines:               equ 0xCC80  ; 30h slots of 8, the land mines. The first 10h are the ones Snake lays
mines_placed:        equ 0xCD00  ; the other 20h, already lying in the open (mines_load)
actors:              equ 0xCE00  ; 18h slots of 40h, struct actor: the guards, people and animals
rows_buf:            equ 0xD000  ; unpack_rows unpacks a picture here, over the actors
naval_mines:         equ 0xD200  ; the actors from slot 10h, 8 of them, on Zanzibar B2
beam_actors:         equ 0xD300  ; the last 4 actors. send_hunter fills them: the guards an alert sends
sauna_man:           equ 0xD340  ; the second of those, in the sauna
actor_flags:         equ 0xD400  ; 16h bytes, one per sprite pair slot from sprite_attr+28h: 1 while an actor or a shot holds it
enemy_shots:         equ 0xD460  ; 6 slots of 10h
doors:               equ 0xD500  ; 8 slots, struct door, in the order of the screen's door list
door_flags:          equ 0xD580  ; 80h bytes, one per door of the zone, by door.id. 0 shut, FFh open until the zone is entered again,
                                 ; else open for that many screen changes, less the one he makes through it
weapon_recs:         equ 0xD600  ; 14 records of 4: owned, then the BCD count
equip_recs:          equ 0xD638  ; 35 records of 4, the same
pins:                equ 0xD7C0  ; 4 slots of 4, the items on this screen
story_flags:         equ 0xD7D0  ; one bit per event, named in story.inc. The checkpoint and the save keep them.
pin_flags:           equ 0xD7F0  ; one bit per item place, bit A by test_pin
bosses:              equ 0xD800  ; 4 slots of 20h
boss_progress:       equ 0xD880  ; byte 1 of each boss as it was left, by kind-1. FFh is beaten.
b3_arrival:          equ 0xD8A4  ; set on entering Prison B3 while Metal Gear (boss_progress+1, boss_progress) is not finished. It scrolls in on page 1; metal_gear_meet_talk clears it.
split_scroll:        equ 0xD8A5  ; R#23 of the scrolling part
scratch:             equ 0xD8E0  ; temporaries of whatever routine runs
zone_map:            equ 0xD900  ; 16 by 16, the screen at each cell0, cell1 (load_zone_map). FFh is none, bit 7 another pager.
cars:                equ 0xDC80  ; struct car, the ten elevators, by elev_slot minus 1
cell_map:            equ 0xDD00  ; 24 by 24, the tiles of the screen
explosions:          equ 0xDF80  ; 8 slots of 8
follower_c:          equ 0xDFD8  ; struct follower
scene_id:            equ 0xE040  ; the story scene bank 09 runs, 0 for none
scene_step:          equ 0xE041
scene_talk_step:     equ 0xE042  ; scene_talk: 0 opens a text, 1 waits for it, 2 pauses before the next, 3 after the last, 4 done
scene_wait:          equ 0xE043
scene_line:          equ 0xE044  ; next text of the scene
collapse_slots:      equ 0xE070  ; 2 slots of 8, the floor that falls in
pos_log:             equ 0xE080  ; 16 records of pos_y, pos_x, dir, the newest first
follower_a:          equ 0xE240  ; struct follower
follower_b:          equ 0xE248  ; struct follower
dbg_skip_opening:    equ 0xE257  ; debug menu keypad .
dbg_show_pos:        equ 0xE25F  ; debug menu P
actor_map:           equ 0xE500  ; 24 by 24 tiles, the map of an actor's screen. cells_unpack uses the place too
screen_colors:       equ 0xE740  ; which palette each screen of the zone has
room_tiles:          equ 0xE780  ; the 36 tile ids of each screen of a room
flip_from:           equ 0xE780  ; a sprite before sprite_flip, in the same place
flip_to:             equ 0xE7A0  ; and after it
glyph_buf:           equ 0xE7C0  ; one 8 by 8 glyph as pixels
tile_colors:         equ 0xE800  ; the color of each bit pattern of a tile, one a byte
viewer_kept_colors:  equ 0xE800  ; debug menu: the colors of the first two sprites while the viewer has them
viewer_kept_attr:    equ 0xE820  ; and their attributes
unpack_buf:          equ 0xE900  ; scratch for unpacked pictures, palettes, and sprite colors
radar_fold:          equ 0xE980  ; the radar picture half made: its lines folded, its columns not yet

; Flags and counters of the CA00h page, in address order.
mode_wait:           equ 0xCA04  ; frames to wait in the current game mode
game_step_busy:      equ 0xCA05  ; the interrupt is inside mode_dispatch: a second one skips the game step
sound_busy:          equ 0xCA06  ; the interrupt is inside the sound driver: a second one skips it
sprite_rotate:       equ 0xCA0B  ; which sprite sat_rows sends first, stepped every upload so crowded lines flicker
logo_tick:           equ 0xCA12  ; mode 0: counts frames, two to a row of the logo box. The next byte counts the 31h rows
logo_done:           equ 0xCA14  ; mode 0: the logo box is finished
title_keys:          equ 0xCA16  ; edge pair for bank_06.input_store_at on the title: held, then new
split_on_saved:      equ 0xCA1D  ; split_on, kept while enter_prison_b3 redraws
alert_theme_on:      equ 0xCA26  ; alert_theme_arm has started this actor's theme
continue_row:        equ 0xCA29  ; row of the continue menu: 0 CONTINUE, 1 save, 2 END
attract_flip:        equ 0xCA2A  ; flips each time the attract mode runs: 0 starts intro_step at 1, otherwise at 80h
pal_step_dir:        equ 0xCA2B  ; pal_step: 0 raises the colours, otherwise lowers them
intro_count_b:       equ 0xCA31  ; bank 0D: the reveal, the mouth, and the pose use it
intro_count_c:       equ 0xCA32  ; bank 0D: rack_step's index and credit_run's wait
intro_text_pos1:     equ 0xCA33  ; bank 0D: where the next glyph of row 1 goes
intro_text_ptr1:     equ 0xCA35  ; bank 0D: the next glyph of row 1
intro_text_pos2:     equ 0xCA37  ; the same for row 2
intro_text_ptr2:     equ 0xCA39
intro_text_id:       equ 0xCA3B  ; the credit credit_setup looks up, 0 to 0Ah
play_on:             equ 0xCA40  ; 1 in play. death_wait clears it, and mode 5 then goes to the continue menu. play_ram_clear clears from here
aim_curve_x:         equ 0xCA59  ; spread: the curve byte for X, until the Y product is done
aim_dy_neg:          equ 0xCA5A  ; aim_angle: the target is up
aim_dx_neg:          equ 0xCA5B  ; aim_angle: the target is left
aim_slope_byte:      equ 0xCA5C  ; aim_angle: the aim_slope byte before the signs are applied
aim_speed:           equ 0xCA5E  ; spread: what mul8 scales by
sauna_man_room:      equ 0xCA67  ; 1 in the sauna, Zanzibar 4F screen 09h, until the nude man has got away or fallen in an alert. No guards come before that. While set the sprites go out in reverse order
home_cell0:          equ 0xCA70  ; cell0 of Snake himself while the binoculars look elsewhere
home_cell1:          equ 0xCA71
tile_set_shift:      equ 0xCA75  ; tile_src: bit 7-n set takes tile set n from 20h lines higher
snake_egg_state:     equ 0xCA7B  ; 0 none, 1 and 2 waiting, 3 hatched
snake_egg_wait:      equ 0xCA7C  ; word, frames to the next state
menu_pos_ration1:    equ 0xCA7E  ; Y, X of the B1 ration on the equipment menu. loose_snake_near tests the loose snake against it
menu_pos_ration2:    equ 0xCA80
menu_pos_ration3:    equ 0xCA82
menu_pos_snake_egg:  equ 0xCA84
codec_sending:       equ 0xCA86  ; Snake or Natasha is talking: the middle of the set shows codec_send_mark_on instead of codec_send_mark_off
brooch_wait:         equ 0xCA8A  ; word, frames until the brooch starts back to frame 2
brooch_step_wait:    equ 0xCA8C  ; frames to the next brooch_frame
under_camo:          equ 0xCA8D  ; 1 or 2 while Snake lies under the camouflage mat
water_current:       equ 0xCA8F  ; way the B2 water pushes, numbered like dir, 0 for none. water_current_find reads it from water_currents
owl_egg_state:       equ 0xCA90  ; 0 none, 1 to 3 waiting, 4 hatched, 5 hooting
owl_egg_wait:        equ 0xCA91  ; word, frames to the next state
opening_on:          equ 0xCA97  ; the landing and the first call, until the call hangs up
oxygen_wait:         equ 0xCA98  ; frames to the next drop of player_oxygen
in_jungle:           equ 0xCA9B  ; tower rear screens 0Bh, 0Ch, 10h, and 11h, Predator's jungle
text_box_pos:        equ 0xCAA1  ; Y, X of the hidden page where text_box_keep kept what the text box covers
speaker_id:          equ 0xCAA3  ; who is talking, a speaker_* id
pickup_box_on:       equ 0xCAA8  ; the box naming a picked-up item is open
radar_jam_room:      equ 0xCAA9  ; mark_radar_jam: 1 on the Zanzibar rear screens at cell0 1 to 3, cell1 5 and 6, while beret_trail is below 2
diving:              equ 0xCAAA  ; Snake is under the water. toggle_diving
stinger_sprite_skip: equ 0xCAAB  ; leaves the stinger's sprite undrawn for one frame when stinger_away moves it to another cell
radar_pointer_on:    equ 0xCAAC  ; the opening call points at the radar with a blinking sprite
exterior_colors:     equ 0xCAAD  ; palette of the Zanzibar exterior, raised to 1 and 2 as Snake nears the building
b3_screen_3_cleared: equ 0xCAAE  ; screen_map_draw has cleared the hidden page for Prison B3 screen 03h, once
ending_on:           equ 0xCAAF  ; mode 7 is running
portrait_tick:       equ 0xCAB9  ; steps every eighth tick for the portraits
opening_call_over:   equ 0xCABB  ; a call has hung up. Until then the codec screen also sweeps the radar
bucket_scraped:      equ 0xCABC  ; sound 31h has played for this step under the bucket
elev_colors_due:     equ 0xCABD  ; a menu or the codec has loaded other colours: the elevator steps ambush_dark and ambush_over put the car's back (elevator_red_colors). Outside the car it just stays set
pickup_box_more:     equ 0xCAC7  ; the box has a second text, shown by the next button
gas_alert_only:      equ 0xCAC8  ; the gas of this room ends with the alarm
dark_3f_00:          equ 0xCAC9  ; 3F screens 00h and 05h. zone_arm stores 0. A light switch flips it
dark_room_0c:        equ 0xCACB  ; room 0Ch on 3F. zone_arm stores 1
dark_4f_0e:          equ 0xCACD  ; 4F screens 0Eh and 13h. zone_arm stores 1
aim_exact:           equ 0xCACE  ; spread: set leaves out the random error
remote_steered:      equ 0xCACF  ; the remote missile has been turned, so it can hit Snake
portrait_wipe:       equ 0xCAD0  ; codec: 1 the right portrait is opening, 2 closing, 0 idle
portrait_wipe_wait:  equ 0xCAD1
portrait_wipe_step:  equ 0xCAD2  ; 0 to 0Ch. The next three bytes are the upper line, the lower line, and X
portrait_wipe_pass:  equ 0xCAD6  ; the second pass draws the lines the first left out
helicopter_wait:     equ 0xCAD8  ; word, frames in Prison escape screen 05h until the helicopter scene
text_key:            equ 0xCADD  ; 1 the text has stopped for a button, 2 pressed, 3 taken by the codec
tap_code_on:         equ 0xCADE  ; the tap-code sound is running
opening_colors:      equ 0xCADF  ; the landing's dark colours (opening_colors_black) are on
running_man_gas:     equ 0xCAE0  ; 1 the gas of Running Man's room is on, 2 he is beaten
follower_flip:       equ 0xCAE3  ; alternates which sprite set follow_sprites_send sends
scene_music_wait:    equ 0xCAE4  ; frames until a scene starts its music
gas_left_drawn:      equ 0xCAE5  ; width of the gas gauge on the panel
oxygen_drawn:        equ 0xCAE6  ; width of the O2 gauge on the panel
door_moving:         equ 0xCAE7  ; a door is opening or closing: seq_id 0Ah holds the game
door_moving_ptr:     equ 0xCAE8  ; word, its slot in doors
stinger_aim:         equ 0xCAEB  ; cell offsets of the stinger's sight when it was fired. heli_stinger_hit tests them on the Hind D
landing_belt_due:    equ 0xCAF0  ; the truck ride sets it, so the first live frame scans the belt anyway
tape_on:             equ 0xCAF1  ; the cassette is starting or playing
tape_step:           equ 0xCAF2  ; tape_run: 0 silence, 1 start the song, 2 playing
tape_uses:           equ 0xCAF5  ; plays of the cassette. The tenth is bgm_anthem_ripped, and the tape is gone when it ends
title_anim_on:       equ 0xCAFA  ; title_run or title_leave_run is running
title_anim_step:     equ 0xCAFB
title_anim_rows:     equ 0xCAFC  ; rows of the band still hidden, or frames to wait
title_anim_wait:     equ 0xCAFD
title_anim_height:   equ 0xCAFE  ; title_open: height of the upper copy
; Bank 0E, the other attract sequence, uses CA31h-CA38h its own way.
tile_rows_ptr:       equ 0xCA31  ; the same bytes in bank 0E: prologue_letter's next list byte
tile_rows_pos:       equ 0xCA33  ; Y of the row, and at CA34h the X of its first letter
tile_rows_wait:      equ 0xCA35
tile_rows_delay:     equ 0xCA36  ; reloads tile_rows_wait
tile_rows_col:       equ 0xCA37  ; tiles drawn in this row
intro_fade_left:     equ 0xCA38  ; steps left of picture_fade_in and prologue_fade_all

; The D400h page, in address order: the alert, the forest chase, doors, themes.
guards_here:         equ 0xD416  ; guards after Snake on this screen: actors_alert counts them, send_hunter adds one, actor_free takes one off
spawn_delay:         equ 0xD417  ; frames before the first guard comes in on a new screen
entry_pos:           equ 0xD418  ; Y, X where Snake came onto this map screen. The guards after him come in there
entry_dir:           equ 0xD41E  ; dir he came in by. edge_seek_cell puts the edge it picked here
sauna_man_wait:      equ 0xD420  ; frames to the next visit of the nude man (sauna_man_tick)
sauna_dot_tick:      equ 0xD422  ; counts frames for the swing of his black dot (dot_sprite)
actors_armed:        equ 0xD424  ; records of the screen's spawn list now in actors
alert_losses:        equ 0xD425  ; guards lost in this alert. alert_guard_down ends the alert when it reaches alert_quota
alert_guards:        equ 0xD426  ; guards this alert has used. One who only leaves the screen is given back (guard_left)
alert_quota:         equ 0xD427  ; how many the alert may use: a base for the rank plus the guards on the screen (alert_quota_set)
search_cell:         equ 0xD428  ; cell0, cell1 where phase 1 began. alert_new_screen_search ends it two cells away
search_over:         equ 0xD42A  ; the countdown has run out: guards walk off and alert_new_screen_search clears phase
search_left:         equ 0xD42B  ; word, the phase 1 countdown. The panel shows an eighth of it
box_checked:         equ 0xD42E  ; a guard on this screen has stopped to look at the cardboard box
beret_trail:         equ 0xD430  ; following the green beret: 0 no, 1 he is ahead, 2 the forest is crossed
beret_trail_left:    equ 0xD431  ; frames left to follow him to the next screen
beret_trail_edge:    equ 0xD432  ; edge_id he left by. forest_screen compares Snake's
forest_lost:         equ 0xD433  ; Snake is on the screen that repeats (screen_forest_lost) until he leaves by the left or down
touch_talk_step:     equ 0xD434  ; touch_talk_run: 0 none, 1 to 3 the talk with a child or the pigeon Snake touched
touch_talk_actor:    equ 0xD435  ; word, that actor
guards_masked:       equ 0xD437  ; the guards here wear gas masks (Zanzibar 3F and the upper half of the Tower rear, actor_sprites_masks): they take guard_colors_masked, and the gas does not kill them
shot_offset:         equ 0xD43C  ; word, X and Y from the actor to the muzzle, X in the high byte
spawn_tick:          equ 0xD43E  ; spaces the guards sent in. FFh sends the first at once
pigeon_held:         equ 0xD43F  ; Snake has touched the pigeon with the B2 ration out. pigeon_start clears it
came_by_door:        equ 0xD440  ; how this screen was entered: 0 over an edge, 1 by a door, a truck, or a rebuild. Picks entry_pos or room_entry_pos
natasha_away:        equ 0xD441  ; kind_guard_4f02 has gone through her door: not drawn, no dot, and the door of kind 0Ch opens
spawn_blocked:       equ 0xD444  ; no edge had room for a guard
boss_debris_on:      equ 0xD445  ; the six pieces of heli_debris_start use enemy_shots, so shots neither move nor hit
room_entry_pos:      equ 0xD447  ; entry_pos for a room (gfx_id set)
room_entry_dir:      equ 0xD449
entry_door:          equ 0xD44A  ; flag index of the door Snake came by, FFh for none. Guards cannot follow through a shut one (kind_ff)
mouse_noticed:       equ 0xD44F  ; the Jerry 2: 1 a guard has seen it, 2 one is going to it
ray_to_mouse:        equ 0xD450  ; ray_hit's target: 0 Snake, 1 the mouse at shots
truck_guards_left:   equ 0xD451  ; guards still to come out of the truck after Snake. truck_leave_at stores guards_here
truck_exit_pos:      equ 0xD452  ; word, where they come out
sauna_man_due:       equ 0xD454  ; frames from the door opening until he comes in
elev_shut:           equ 0xD456  ; the elevator on this screen has closed, so no guard comes from the entry
mark_box_rec:        equ 0xD458  ; the box over an actor or a figure: type, wait, Y, X, cell0, cell1. Bit 6 of the type is set once it is drawn
metal_gear_shots:    equ 0xD4C0  ; 2 slots of 10h, what metal_gear_launch_at fires in the Metal Gear fight
theme_2f_b1_on:      equ 0xD4E2  ; area_song_pick: bgm_zanzibar_2f_b1 plays here instead of the area's
theme_outdoors_on:   equ 0xD4E3  ; the same for bgm_outdoors. mark_told_marv_czech ends it
theme_tail_on:       equ 0xD4E4  ; the same for bgm_tail. toilet_scene_start ends it when Natasha joins
mine_dots_staged:    equ 0xD4E5  ; stage_mines: mine_dot draws on the hidden page only
probe_wide:          equ 0xD4E6  ; walls_put: 0 fills bits 0 and 1, otherwise bits 2 and 3
armor_helps:         equ 0xD4E7  ; hurt_take: the body armor halves this hit
trash_landed:        equ 0xD4E8  ; song 61h has played for the piece of trash that lands in the B2 refuse room
elev_doors_moving:   equ 0xD4E9  ; doors_scan_active waits while it is set
glider_tick:         equ 0xD4EA  ; the hang glider flight: bit 0 halves its speed, bit 5 swings it
theme_at_once:       equ 0xD4EB  ; area_song_enter changes the theme after 1 frame, not B4h
natasha_face:        equ 0xD4EC  ; scene 05h: 1 or 2 fixes portrait 09h on frame 0 or 1
fox_theme_due:       equ 0xD4F0  ; a CONTINUE at Grey Fox: mode_play plays song 89h
door_used:           equ 0xD4F1  ; a door was entered in this frame, so the edges are not tested
running_man_door_gone: equ 0xD4F2  ; he is beaten: the door of room 29h screen 02h is not loaded until he has spoken
natasha_joined:      equ 0xD4F3  ; toilet_scene_start has run, so car_call_natasha does not start her elevator scene
entry_dir_kept:      equ 0xD4F4  ; entry_dir as it was before the alert. alert_guard_down_dir puts it back
water_depth:         equ 0xD4F5  ; tile_kind up to 2, as it was when song 66h last played
naval_mines_gone:    equ 0xD4F8  ; 8 bytes, one per slot at D200h. actor_remove sets it

; The rest of the CB00h page, in address order: how Snake moves and what he
; does, the radio, scene 09h. The intro and particles_tick put slots over it.
step_add_y:          equ 0xCB06  ; word added to pos_y_frac by this step (load_step)
step_add_x:          equ 0xCB08  ; the same for pos_x_frac
pad_dir:             equ 0xCB0C  ; dir the pad asks for, 0 for none. Among several keys the newest wins (read_pad)
last_dir:            equ 0xCB0D  ; dir before set_moved. crouch_crawl and turn_tick compare it to see a turn
pad_held:            equ 0xCB10  ; the key pad_dir came from
pad_held_before:     equ 0xCB11  ; the key held before that one, taken up again when the newer is let go
turn_op_id:          equ 0xCB12  ; op_id kept while turn_tick shows the turn
pose_wait:           equ 0xCB18  ; frames left of the turn, and between the poses of the inch (inch_pose)
stand_wait:          equ 0xCB1A  ; frames without a step until step_frame goes back to 1
punch_left:          equ 0xCB1D  ; frames left of the punch
stoop_left:          equ 0xCB1E  ; frames left of the tuck, of standing up, or of setting something down
throw_y:             equ 0xCB22  ; where the grenade or the gas comes down (throw_aim)
throw_x:             equ 0xCB23
plastic_timer:       equ 0xCB24  ; plastic_option as it was when the plastic explosive was chosen: 0 SWITCH, 1 TIMER
throw_left:          equ 0xCB25  ; frames left of the throw, act_throw
smoke_wait:          equ 0xCB26  ; the cigarettes: 80h frames of standing still, with a pose at 60h, 40h, 30h, 20h, and 10h
smoke_pose:          equ 0xCB27  ; 0 none, 1 to 3
crawl_range:         equ 0xCB2A  ; word: the pos_y range of the crawl span he is in
drop_left:           equ 0xCB2C  ; frames left of the crouch after the drop on pager 0 screen 07h
crawl_mode:          equ 0xCB2F  ; third byte of the span record. Picks the test in span_range
wall_nudged:         equ 0xCB30  ; try_nudge has just pushed him back from a wall
floor_sound:         equ 0xCB33  ; index into floor_sound_play: 0 the grating, 4 the sand, 5 the swamp, 6 the jungle
floor_sounded:       equ 0xCB34  ; the sound of this step has played
on_swamp:            equ 0xCB37  ; on the ground swamp_tick tests, sinking or not
sink_wait:           equ 0xCB38  ; frames to the next pixel he sinks
cold_on:             equ 0xCB39  ; Snake has caught the cold
sneeze_wait:         equ 0xCB3A  ; word: frames of standing still to the next sneeze
hurt_flash:          equ 0xCB3D  ; Snake flickers and takes no more damage
hurt_flash_left:     equ 0xCB3E  ; frames left of it
die_wait:            equ 0xCB40  ; act_dying: Snake's life is gone, or kind_tank or kind_hamster touched him. Frames left of the step
die_step:            equ 0xCB41  ; 0 spins, 1 falls, 2 waits
walk_over:           equ 0xCB42  ; ends act_walk, the walk an actor's script leads
flame_mode:          equ 0xCB44  ; the lighter: 0 off, 1 a flicker, 2 the long flame with equip_spray
flame_phase:         equ 0xCB45  ; of the long flame: 0 grows, 1 holds, 2 shrinks
flame_len:           equ 0xCB46  ; sprites long, up to 4
flame_wait:          equ 0xCB47  ; frames to its next change
landing_pic:         equ 0xCB4A  ; picture and place of the landing (landing_climb)
discard_blink_wait:  equ 0xCB4C
discard_blink:       equ 0xCB4D  ; which of the two mark patterns shows
burn_wait:           equ 0xCB4E  ; frames to the next point of life lost in discard_mode
crawl_crossed:       equ 0xCB50  ; he left the screen inside a span. The crouch starts once he is hidden
sneeze_noise_due:    equ 0xCB51  ; the sneeze has played. The next pass makes the noise that guards hear
pan_wait:            equ 0xCB53  ; frames before the binoculars take the next direction
jolt_on:             equ 0xCB54  ; a hit by the kind 9 actor at bosses+020h: Snake is drawn 8 pixels higher
ammo_endless:        equ 0xCB55  ; after scene 07h: shots are not counted. The helicopter's coming ends it
jolt_left:           equ 0xCB56  ; frames left of jolt_on
car_bound:           equ 0xCB57  ; ambush_over: the elevator is there and Snake has no card 7 (rec_card7), so pos_y stops at 50h
slide_screens:       equ 0xCB5A  ; heights of the screen left to fall (slide_tick)
natasha_face_tick:   equ 0xCB5B  ; scene 05h: every eighth tick. Moves portrait 09h
throw_ready:         equ 0xCB5C  ; throw_y and throw_x are set and the shot has not been made
call_ends_itself:    equ 0xCB5D  ; the call of scene 09h: no button is needed at the end
call_end_wait:       equ 0xCB5E  ; frames until it closes
elev_running:        equ 0xCB5F  ; the elevator is between floors
plastic_placed:      equ 0xCB60  ; set down in this press. shoot_press shows the stoop
mine_placed:         equ 0xCB61  ; the same for a mine
pan_moved:           equ 0xCB62  ; the binoculars show another screen than Snake's
death_wait_left:     equ 0xCB63  ; word: frames until death_wait goes on to the continue menu. The interrupt counts it
freq_tap_code_on:    equ 0xCB70  ; the tap code of 140.24 is playing on 140.66
codec_answered:      equ 0xCB71  ; the contact has answered this call
freq_66_heard:       equ 0xCB72  ; allows Campbell's 140.24 (campbell_24_found)
bag_rations:         equ 0xCB73  ; rations found in trash bags in this zone. After three, bag_supply gives none
helicopter_state:    equ 0xCB75  ; the last stand: 1 no more guards come, 2 none are left
helicopter_due:      equ 0xCB76  ; Snake has fired the empty gun. scene_triggers starts scene 09h once no shot is in flight
freq_sounded:        equ 0xCB77  ; the meter has made its sound on this climb or fall
heli_shot_on:        equ 0xCB78  ; scene 09h: the helicopter's fire is on the screen
heli_shot_y:         equ 0xCB79
heli_shot_x:         equ 0xCB7A
heli_shot_step:      equ 0xCB7B  ; index into heli_shot_path. heli_shot_kills drops a guard at 4, 0Ah, and 11h
heli_shot_wait:      equ 0xCB7C
call_song_on:        equ 0xCB7D  ; the call has its own song. The area's comes back after a pause
heli_scene_ready:    equ 0xCB7E  ; scene 09h, who is in place: bit 0 Snake, bit 1 Holly, bits 2 to 4 the guards
area_music_kept:     equ 0xCB7F  ; area_music when the radio opened, compared when it closes
truck_doors:         equ 0xCBE0  ; 8 records of 4: in_truck, pos_y, pos_x (truck_door_lists)

; The rest of the D800h page, in address order: the bosses, the text box, the elevator.
petro_down:          equ 0xD88B  ; FFh once Pettrovich lies on the cell floor. Saved with boss_progress (its byte 11), so he is put back there
gear_dropped:        equ 0xD88C  ; FFh once the pack is empty (discard_check). Byte 12 of the same block. story_gear_dropped goes with it
ultrabox_step:       equ 0xD8A0  ; the fight in the elevator, from 1 (ultrabox_fight_run), 0 for none. The car does not move meanwhile
ultrabox_wait:       equ 0xD8A1
ultrabox_tick:       equ 0xD8A2  ; every 20h steps of it all four choose anew
use_map_copy:        equ 0xD8A3  ; tile_at reads the map at E500h, an actor's screen, and not cell_map
metal_gear_drawn:    equ 0xD8A6  ; his picture has been put together on the other page
night_sight_on:      equ 0xD8A7  ; 0 before his fight, 1 in it, 2 as Snake comes into his screen
text_box_narrow:     equ 0xD8A8  ; the text box is B8h wide, inside the map, and not E0h. text_box_restore clears it
big_boss_on:         equ 0xD8A9  ; Grey Fox is dead: big_boss_run runs
grey_fox_on:         equ 0xD8AA  ; 1 in the ring, 2 while the last talk with him fills the screen
petro_walk:          equ 0xD8AB  ; Pettrovich walks beside Snake: 1 down, 2 left, 0 there
ultrabox_intro:      equ 0xD8AC  ; step of the talk before the fight (ultrabox_intro_run)
ultrabox_intro_wait: equ 0xD8AD
boss_burst_on:       equ 0xD8AE  ; a boss blows up: the sprites go out in order, so none of it flickers
heli_fire_y:         equ 0xD8B3  ; word: the muzzle of boss_heli, and the start of his burst (heli_burst_step)
heli_fire_x:         equ 0xD8B5  ; word
heli_hit_flash:      equ 0xD8B7  ; frames left of the flash after a stinger hits
fox_fight_due:       equ 0xD8BA  ; Metal Gear is destroyed. The next pass of boss_song_over starts Grey Fox
ray_point:           equ 0xD8BB  ; word: the point step_ray tests
ray_steps:           equ 0xD8BD  ; how far the ray has come. ray_wall_counts cuts it for a camera and a sleeping guard
elev_left:           equ 0xD8CE  ; Snake went through a door, so the elevator of the last screen is dropped
elev_shaft_frame:    equ 0xD8D1  ; 0 to 5, the lines that run past the car
pins_taken:          equ 0xD8D8  ; 8 bytes, a bit per pin that comes back in the next zone (set_taken). pin_flags are for good

; The rest of the E200h page, in address order: the text box, scenes, the radio, the wipe.
text_open:           equ 0xE220  ; 0 once the text box is done. Otherwise the pace: a letter every 1 (2), 4 (3), or 2 frames (4)
text_state:          equ 0xE221  ; text_step: 0 writes, 1 waits for a key and goes on, 2 waits for a key before the next text, 3 closes after text_close_wait, 4 closes on a key
text_letter_wait:    equ 0xE222
text_pos:            equ 0xE223  ; word: how far into text_ptr
text_ptr:            equ 0xE225  ; word
text_y:              equ 0xE227  ; where the next letter goes
text_x:              equ 0xE228
text_top:            equ 0xE229  ; Y of the first line. The byte after it is the box's X
text_lines:          equ 0xE22B
text_close_wait:     equ 0xE22C
text_skip:           equ 0xE22D  ; a trigger was pressed: the rest of the page is written at once
thrown_dy:           equ 0xE250  ; word, scene 05h: the blast throws follower_a (natasha_fly). 80h is added each frame
thrown_dx:           equ 0xE252  ; word
scene_op_id:         equ 0xE254  ; op_id kept while snake_hide has him off the screen
call_going:          equ 0xE255  ; 1 once the radio opens, 0 when an incoming call has ended, which closes the radio
pan_looking:         equ 0xE256  ; dir the binoculars look to, 0 for Snake's own screen
gas_gauge_due:       equ 0xE258  ; Running Man is beaten: gas_room_idle wipes the gas gauge
script_call:         equ 0xE25A  ; a fight opened this call (boss_call_start), so the radio closes when it is over
scene_shot_y:        equ 0xE25B  ; scene 05h: the shot that comes down on follower_a
burst_y:             equ 0xE25C  ; centre of burst_start's explosion
burst_x:             equ 0xE25D
sink_hit:            equ 0xE25E  ; sink_scan: 1 Snake stands in a sinking floor, 2 the mouse, 3 both
portrait_slots:      equ 0xE260  ; 2 of 8 bytes: portrait_ids index plus 1, wipe (1 in, 2 out), Y, X
pop_box:             equ 0xE270  ; the wipe that uncovers or clears the screen: 0 none, 1 pop_box_shrink, 2 pop_box_grow
pop_box_y:           equ 0xE271  ; pop_box_grow: the corner and the side of the square
pop_box_x:           equ 0xE272
pop_box_size:        equ 0xE273
pop_box_y_done:      equ 0xE274  ; bit 0 the top edge has reached the border, bit 1 the bottom
pop_box_x_done:      equ 0xE275  ; the same for left and right
pop_span_y:          equ 0xE271  ; pop_box_shrink: count, reload, and row from the top, then the same from the bottom
pop_span_x:          equ 0xE277  ; the same for columns
saved_map:           equ 0xE2C0  ; 240h bytes, cell_map as it was (save_map). draw_interior unpacks the car here

; D700h holds two things. The weapon and equipment menus (seq_id 2 and 3) keep their
; state here, and the ending (mode 7) uses the same bytes for its own.
menu_block:          equ 0xD700  ; copied from weapon_menu_init or equip_menu_init, 0Bh and 8 bytes
menu_open:           equ 0xD701  ; 1 once weapon_menu_open or equip_menu_open has built the menu, cleared by menu_close
menu_row:            equ 0xD702  ; cursor row, 0 to 6
menu_col:            equ 0xD703  ; cursor column, 0 to 1 in the weapon menu and 0 to 4 in the equipment menu
menu_item:           equ 0xD704  ; id of the item under the cursor, 0 for an empty cell
menu_cells:          equ 0xD705  ; cells filled so far while the menu is drawn
menu_done:           equ 0xD706  ; 0 while the menu is open, 1 once menu_close has run
menu_move:           equ 0xD707  ; last cursor move: 1 up, 2 down, 3 left, 4 right, 0 none
menu_id:             equ 0xD708  ; id of the record being drawn, counted from 1
plastic_option:      equ 0xD70A  ; the plastic explosive goes off by 0 SWITCH or 1 TIMER
weapon_cursor:       equ 0xD70B  ; saved menu_row and menu_col of the weapon menu
equip_cursor:        equ 0xD70D  ; saved menu_row and menu_col of the equipment menu
owned_list:          equ 0xD710  ; one id per cell, column by column, 23h bytes

; The ending.
ending_block:        equ 0xD700  ; 20h bytes, cleared before mode 7 starts
ending_step:         equ 0xD701  ; ending_tick, index into jt_ending_start
ending_substep:      equ 0xD702  ; epilogue_run and cast_run
ending_wait:         equ 0xD703
ending_count:        equ 0xD705  ; goes up every frame. The helicopter's lights and new particles use it
ending_scroll:       equ 0xD706  ; heli_rise_a and heli_rise_b: R#23, how far the helicopter has risen
ending_gray:         equ 0xD706  ; 0 to 7, the gray of the sky and of the CAST title
epilogue_text_id:    equ 0xD706  ; 0 to 12h, index into epilogue_texts
cast_id:             equ 0xD706  ; 0 to 0Ch, index into cast_pics, cast_palettes, cast_names, and cast_name_pos
rotor_attr_ptr:      equ 0xD707  ; word, where rotor_put stores its next sprite
far_heli_x:          equ 0xD709  ; the helicopter flying off in front of the sun
far_heli_frame:      equ 0xD70A  ; 0 to 9: it turns away and gets smaller
particle_kind:       equ 0xD70C  ; 0 to 7, index into particle_templates
heli_light_cells:    equ 0xD70D  ; 1 or 2 cell codes for grid_hmmm2_page_80
staff_row_y:         equ 0xD70F  ; 0 to 0Fh, pixels the staff roll has moved since its last row
staff_page:          equ 0xD710  ; page staff_roll shows
staff_row_ptr:       equ 0xD711  ; word, the row of staff_rows drawn last
ending_black_wait:   equ 0xD713  ; word
msx_logo_row:        equ 0xD717  ; msx_logo_wipe: rows copied so far
cast_and_gray:       equ 0xD717  ; 0 to 7, the gray of AND, before Snake
cast_name_ptr:       equ 0xD718  ; word
cast_name_y:         equ 0xD71B  ; where the next letter goes
cast_name_x:         equ 0xD71C
cast_name_line:      equ 0xD71D  ; person 7 has a second line, GREY FOX

; The rest of the D7xxh page: weapons, the cards bosses drop, and the codec.
smg_wait:            equ 0xD750  ; frames until the submachine gun's next round
smg_spray:           equ 0xD751  ; 0 to 7, the round's place in its fan (smg_fan)
weapon_used:         equ 0xD752  ; weapon_fire clears it. A shot, a throw or a placement stores 1, and that spends one
camo_mat:            equ 0xD760  ; the mat on the ground, one 10h slot like plastics. Byte 0 is where it lies: 1 outside, 2 in_truck, 3 in_car, 4 gfx_id
card2_drop:          equ 0xD770  ; a card a boss dropped, kept so it is still there on the way back: kind plus 80h (FFh for none), index, Y, X, and a byte nothing uses
card8_drop:          equ 0xD775  ; the same for card 8
card3_drop:          equ 0xD77A  ; the same for card 3 in Running Man's room, with cell0 and cell1 packed in a byte before it (FFh for none)
card2_place:         equ 0xD780  ; pager and screen of card2_drop
card8_place:         equ 0xD782  ; pager and screen of card8_drop
dial_wait:           equ 0xD795  ; frames until left or right moves the frequency again
digits_new:          equ 0xD796  ; word: number keys pressed this frame, bit 0 is 0
digits_down:         equ 0xD798  ; word: number keys held
freq_idx_shown:      equ 0xD79B  ; the freq_idx meter_draw_a drew last
codec_slot_on:       equ 0xD79C  ; word, bit n for codec_slots n: the meter rises as soon as the dial is on that contact. Only ever cleared
codec_box_y:         equ 0xD7B0  ; the text box as it opens and closes: Y, X, height, width
codec_box_x:         equ 0xD7B1  ; 5Ch closed, 0 open
codec_box_height:    equ 0xD7B2  ; 0 while it is a line, 2Ah open
dial_idle:           equ 0xD7B5  ; 1 from the hangup until the frequency changes: the meter only falls
portrait_scan:       equ 0xD7BC  ; 0 to 2Fh, the row of the scan line on the contact's portrait
speaker_shown:       equ 0xD7BF  ; speaker_id as codec_speaker_mark last saw it

; The DFxxh page: the edge guards come in by, hollow walls, scenes, the B2 refuse bar and gas.
edge_row:            equ 0xDF40  ; 18h bytes: the tiles along the edge a guard is about to come in by
hollow_walls_open:   equ 0xDFC0  ; 0Bh bytes, by byte 6 of hollow_walls: 1 once the wall is blown open
walker_y:            equ 0xDFD0  ; a person walking in a scene: Y, X, frame, facing
walker_x:            equ 0xDFD1
walker_frame:        equ 0xDFD2  ; 0 or 1, the foot
walker_facing:       equ 0xDFD3  ; 1 up, 2 down
pusher_on:           equ 0xDFE8  ; Zanzibar B2 screen 10h, the bar that pushes refuse into the grinder pit
pusher_step:         equ 0xDFE9  ; 0 waits for a piece of trash, 1 pushes it left, 2 goes back
pusher_x:            equ 0xDFEA  ; A8h at rest, 40h at the pit
codec_meter_done:    equ 0xDFEC  ; the meter of this call has climbed, or is climbing
codec_step_kept:     equ 0xDFED  ; the step that goes on after codec_meter_climb
gas_room_on:         equ 0xDFF0  ; Snake is in a room full of gas
gas_wait:            equ 0xDFF2  ; frames until the gas takes 2 more
gas_cloud_on:        equ 0xDFF8  ; a gas grenade has burst. No other weapon can follow until the gas is off the screen
gas_cloud_wait:      equ 0xDFF9  ; counts down for the frame
gas_cloud_frame:     equ 0xDFFA  ; 0 to 2
gas_cloud_y:         equ 0xDFFB  ; where it burst
gas_cloud_x:         equ 0xDFFC
gas_plume_y:         equ 0xDFFD  ; the edge of the gas, blown 4 pixels a frame by wind_dir
gas_plume_x:         equ 0xDFFE
wind_known:          equ 0xE1D5  ; Snake has smoked on the Tower floor 20 terrace since the wind turned north: the hang glider can take off

; The E1xxh page: the laser fence, the hang glider, the loose snake, the corner sign and the explosion.
laser_fence_on:      equ 0xE1C0  ; tower rear screen 0Eh: 1 on, 2 being switched off
laser_fence_color:   equ 0xE1C1  ; 1 to 0Eh, a new one each frame
laser_fence_cells:   equ 0xE1C8  ; 8 bytes: the map cells the fence closes, as they were
glider_on:           equ 0xE1D0  ; Snake is flying from the Tower with the hang glider
glider_step:         equ 0xE1D1  ; 0 up through the screens, 1 up screen 7, 2 down to the left, 3 landed
glider_y:            equ 0xE1D2
glider_x:            equ 0xE1D3
loose_snake_step:    equ 0xE1D8  ; the hatched snake in the equipment menu: 0 none, else 1 to 11h, the leg of its way
loose_snake_wait:    equ 0xE1D9  ; frames: 80h to the next ration with the menu closed, 30h for a bite with it open
loose_snake_y:       equ 0xE1DA
loose_snake_x:       equ 0xE1DB
loose_snake_eating:  equ 0xE1DC  ; 1 while it eats a ration in the menu
corner_mark_on:      equ 0xE1E8  ; the blinking sign at the top right
corner_mark_kind:    equ 0xE1E9  ; 0 CALL, 1 GAS
corner_mark_blink:   equ 0xE1EA  ; counts down, its bits show and hide the sign
corner_mark_left:    equ 0xE1EB  ; 0Eh times the CALL sign still shows. GAS does not count
burst_on:            equ 0xE1F8  ; the explosion that kills Natasha
burst_frame:         equ 0xE1F9  ; 0 to 3
burst_wait:          equ 0xE1FA  ; frames to the next, from 4
burst_place:         equ 0xE1FB  ; 0 to 4, where the two blasts are now. 5 ends
burst_a_y:           equ 0xE1FC  ; the first blast
burst_a_x:           equ 0xE1FD
burst_b_y:           equ 0xE1FE  ; the second, two frames behind
burst_b_x:           equ 0xE1FF

; The E0xxh page: swamp bubbles, the guards of scene 9 and the refuse.
bubbles:             equ 0xE000  ; 8 of struct bubble, in the swamp of the Zanzibar rear
scene_guard_1:       equ 0xE050  ; scene 9, the three guards the helicopter shoots: struct walker
scene_guard_2:       equ 0xE054
scene_guard_3:       equ 0xE058
trash_on:            equ 0xE060  ; the piece of refuse in the B2 refuse room
trash_step:          equ 0xE061  ; 0 falls, 1 is pushed, 2 goes into the pit, 3 waits
trash_y_frac:        equ 0xE062
trash_y:             equ 0xE063
trash_x_frac:        equ 0xE064
trash_x:             equ 0xE065
trash_dy:            equ 0xE066  ; word
trash_dx:            equ 0xE068  ; word
trash_wait_left:     equ 0xE06A
trash_color:         equ 0xE06B

; The D6xxh page: struct item records inside weapon_recs and equip_recs, at id-1.
rec_smg:             equ 0xD604
rec_mine:            equ 0xD61C
rec_camo:            equ 0xD620
rec_gas:             equ 0xD624
rec_mouse:           equ 0xD628
rec_lighter:         equ 0xD62C
rec_oxygen:          equ 0xD650
rec_detector:        equ 0xD654
rec_glider:          equ 0xD658
rec_medicine:        equ 0xD664
rec_tape:            equ 0xD668
rec_snake_egg:       equ 0xD66C
rec_owl_egg:         equ 0xD670
rec_brooch:          equ 0xD674
rec_red:             equ 0xD678
rec_blue:            equ 0xD67C
rec_green:           equ 0xD680
rec_card1:           equ 0xD684
rec_card2:           equ 0xD688
rec_card3:           equ 0xD68C
rec_card4:           equ 0xD690
rec_card5:           equ 0xD694
rec_card6:           equ 0xD698
rec_card7:           equ 0xD69C
rec_card8:           equ 0xD6A0
rec_spray:           equ 0xD6A8
rec_cartridge:       equ 0xD6B0
rec_ration1:         equ 0xD6B4
rec_ration2:         equ 0xD6B8
rec_ration3:         equ 0xD6BC
rec_ammo:            equ 0xD6C0  ; the slot of pin_ammo. item_own sets it, and only discard_check looks

; The sound driver, C400h to C698h, and the end of the death song.
psg_a:               equ 0xC400  ; struct chan, the eight channels of the sound driver
psg_b:               equ 0xC440
psg_c:               equ 0xC480  ; with SCC 1 the channels of the sound effects
scc_1:               equ 0xC4C0
scc_2:               equ 0xC500  ; the one whose wave can morph
scc_3:               equ 0xC540
scc_4:               equ 0xC580
scc_5:               equ 0xC5C0
scc_1_stash:         equ 0xC600  ; 40h bytes, scc_1 while the pause sound plays (sfx_stash)
vol_fade_flags:      equ 0xC640  ; bit 0 fading, 1 stashed, 2 the stash stopped a fade, 3 to 7 which channels: F8h, F4h, F6h, F7h, F9h
vol_fade_wait:       equ 0xC641  ; counts 25h frames to the next step
vol_fade_level:      equ 0xC642  ; taken off every volume of the group. At 0Fh the channels end
psg_mixer:           equ 0xC643  ; register 7 as last built, written again at the start of each tick
chan_bit:            equ 0xC644  ; the channel being run: 1, 2, 4 PSG A to C, 8 to 80h SCC 1 to 5
noise_c:             equ 0xC645  ; noise period from PSG C
noise_ab:            equ 0xC646  ; noise period from PSG A or B, written only while C has none
psg_todo:            equ 0xC647  ; bit 0 noise_c to write, 1 written, 2 and 3 the same for noise_ab, 5 to 7 hw_env_shape, _hi, _lo to write
hw_env_shape:        equ 0xC648  ; registers 13, 11 and 12
hw_env_lo:           equ 0xC649
hw_env_hi:           equ 0xC64A
scc_changed:         equ 0xC64B  ; word, a bit for each byte of scc_shadow to write
scc_shadow:          equ 0xC64D  ; what the SCC has: 5 period words,
scc_shadow_vol:      equ 0xC657  ; 5 volumes,
scc_shadow_on:       equ 0xC65C  ; and the channel enable
psg_stash:           equ 0xC65D  ; out_flags of PSG A to C while stashed or paused
wave_check:          equ 0xC660  ; counts with FDA2h, the byte after the H_TIMI jump. When they differ every wave is loaded again
song_req:            equ 0xC661  ; the song being started
env_byte:            equ 0xC662  ; the envelope byte being read
morph_wave:          equ 0xC663  ; 20h bytes, the wave between the two
morph_wave_a:        equ 0xC683  ; word, its address
morph_wave_b:        equ 0xC685  ; word
morph_step_no:       equ 0xC687  ; from morph_shift up to 10h, then the leg is over
morph_shift:         equ 0xC688  ; 0 stays at wave a, 0Fh jumps to b. Otherwise the size of a step. The 26 songs tried have 1
morph_wait:          equ 0xC689
morph_rate:          equ 0xC68A  ; frames a step
morph_flags:         equ 0xC68B  ; bit 0 on, 1 done, 2 there and back, 3 SCC 3 too, 4 loaded this frame, 5 on the way back, 6 only for the first note, 7 that note has begun
alert_sting_over:    equ 0xC68E  ; song 8Ch or 8Eh has ended: the alert theme can start
song_bank:           equ 0xC68F  ; the bank at A000h for the song
song_a1_over:        equ 0xC692  ; song A1h has ended
boss_intro_over:     equ 0xC693  ; song A6h has ended: the song of his talk can start
boss_explosion_over: equ 0xC694  ; song 86h has ended: the area theme can come back
song_94_over:        equ 0xC695  ; nothing reads it
glider_song_over:    equ 0xC696  ; song 73h has ended: the glider may land
sound_paused:        equ 0xC698  ; snd_pause sets it, snd_resume clears it
death_song_over:     equ 0xCB58  ; song 8Dh has ended. Only cleared, never tested

; The save menu, bank 0C, and the password, bank 0E.
save_size:           equ 0x73    ; bytes a save keeps, one less than struct save: the last is left out
menu_medium:         equ 0xC38D  ; row chosen: 0 password, 1 the first of disk and SRAM there is, 2 SRAM
disk_saves_found:    equ 0xC395  ; bits 0 to 2, the slots with a file. Only disk_find_saves, which nothing calls, sets it
disk_error:          equ 0xC396  ; disk_err_handler stores 1. Nothing reads it
menu_slot:           equ 0xC3A0  ; 0 to 2, SNAKE1 to SNAKE3
menu_result:         equ 0xC3A1  ; 0 fine, 1 the password was right, 2 failed
menu_step:           equ 0xC3A2  ; save_menu_step dispatches it, from 1. 0 closed, FFh loaded
menu_wait:           equ 0xC3A3  ; frames an error stays on
save_fcb:            equ 0xC3B0  ; 24h bytes, the FCB of the disk or the SRAM file
find_result:         equ 0xC3D5  ; 24h bytes, where the disk puts a file it finds
password_len:        equ 0xC7C0  ; bytes in password_body
password_seed:       equ 0xC7C1  ; tick when it was made. Added to every byte
password_sum:        equ 0xC7C2  ; word, password_sum_of of the body before the seed is added
password_cursor:     equ 0xC7C4  ; high nibble the line, 0 to 0Ah, low nibble the column
kana_held:           equ 0xC7D0  ; keyboard rows 0 to 5, a held key is 1
kana_edge:           equ 0xC7E0  ; the keys that just went down
password_bin:        equ 0xC800  ; the password as bytes: seed, sum (high, low), length,
password_body:       equ 0xC804  ; then the checkpoint, squeezed by checkpoint_squeeze
password_chars:      equ 0xC900  ; one byte a character, 0 to 3Fh. 51h is a space, FFh the end
