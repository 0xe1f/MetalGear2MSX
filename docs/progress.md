# Metal Gear 2 — progress

Retail Japanese dump verified (No-Intro SHA-1). Scaffold assembles and `make verify` matches.

- Source files are named `banks/bank_<id>[_<id>...]`: two-digit lowercase hex bank ids in CPU order, so `bank_3f` is only bank `3F` and `bank_01_02_03` is banks 1–3.
- The same stem names the `.blocks` file and the `MODULE`.
- Bank ids are hex in `workbench.cfg` (`migrated`, `scan_banks`, `bank_org`) and in the tool arguments, and the leftover `INCBIN` banks are `banks/bank_NN.bin` with hex ids (`bank_18.bin` is bank `18h`).
- `banks = 64` is a count.
- Bank 0 (`banks/bank_00.asm`) is the fixed page at `4000h`: cartridge header, `init`, `h_stke`, and the SCC pagers. Its two `dispatch_a` word tables and the `pager_index` byte maps in front of them are labelled.
- Banks 1–3 are `banks/bank_01_02_03.asm` at `6000h` / `8000h` / `A000h`.
- Banks 4–5 are `banks/bank_04_05.asm` at `8000h` / `A000h` (`MODULE bank_04_05`, since that range is already used by banks 2–3).
- Bank 6 is `banks/bank_06.asm` at `A000h` (`MODULE bank_06`).
- Bank `0E` is `banks/bank_0e.asm` at `A000h` (`MODULE bank_0e`).
- Bank `0C` is `banks/bank_0c.asm` at `6000h` (`MODULE bank_0c`).
- Bank `0B` is `banks/bank_0b.asm` at `A000h` (`MODULE bank_0b`).
- Bank `09` is `banks/bank_09.asm` at `A000h` (`MODULE bank_09`).
- Bank `07` is `banks/bank_07.asm` at `A000h` (`MODULE bank_07`).
- Bank `08` is `banks/bank_08.asm` at `A000h` (`MODULE bank_08`).
- Bank `0A` is `banks/bank_0a.asm` at `A000h` (`MODULE bank_0a`).
- Bank `0F` is `banks/bank_0f.asm` at `A000h` (`MODULE bank_0f`).
- Banks `3E`/`3F` are `banks/bank_3e_3f.asm` at `8000h` / `A000h` (`MODULE bank_3e_3f`; bank `3F` alone is `page_a000_3f`).
- Bank `3E` is the raw 4bpp rows `prologue_belt_rows` that `prologue_load` copies with `picture_rows_put`.
- Banks `34h`/`35h` are `banks/bank_34_35.asm` at `8000h` / `A000h` (`MODULE bank_34_35`; bank `35h` alone is `page_a000_35`): `color_sets_letters`, its `tile_colors_letters_NN`, six `tile_list_*` and their `tiles_*`, the three `intro_cell_recs_N` lists `cell_recs_draw` draws with their `intro_cells_N_NN` streams, `sprites_intro`, and the `credit_*` lists of letters that bank `0D` picks through `credit_jobs` and `credit_names`.
- Every byte is reached.
- Banks `39h`/`3Ah` are `banks/bank_39_3a.asm` at `8000h` / `A000h` (`MODULE bank_39_3a`; bank `3A` alone is `page_a000_3a`): `cars_start`, `elevator_shaft_line_ends`, `lift_sign_tiles`, the raw picture rows `pic_metal_gear` that `metal_gear_picture_show` copies, the `staff_rows` strips, `glyphs_ending`, `sprites_pettrovich_fight` with its `sprite_copy` list, and the `draw_list` data of `start_emblem_load`.
- `tail_bc0f` and `tail_bc16` are the only bytes no code reaches.
- Banks `3C`/`3D` are `banks/bank_3c_3d.asm` at `8000h` / `A000h` (`MODULE bank_3c_3d`; `page_pair_3c`): the four 1bpp sheets `glyphs_prologue_0`, `glyphs_prologue_1`, `glyphs_prologue_2`, `glyphs_prologue_3`, the raw rows `pic_snake_face`, and the packed stream `prologue_pistol_packed`, all read by `prologue_load`.
- `unrefd_af98` is one byte.
- Bank `36h` is `banks/bank_36.asm` at `A000h` (`MODULE bank_36`; `page_a000_36`): `tile_list_ending_heli`, `tile_list_sunset`, `tile_list_msx_logo` with `color_sets_ending` and their tiles, the streams `ending_sprites`, `ending_heli_stream` and `msx_logo_stream`, `sunset_draw`, and the 3-byte-record glyph lists `cast_name_*` that `cast_names` picks.
- `unrefd_bd80` (a glyph list) and `tail_bfdd` are the bytes no code reaches.
- Bank `0D` is `banks/bank_0d.asm` at `8000h` (`MODULE bank_0d`).
- Banks `10h`–`13h` are `banks/bank_10_11_12_13.asm` at `4000h` / `6000h` / `8000h` / `A000h` (`MODULE bank_10_11_12_13`), the four banks the `C340h` stub maps together.
- Banks `14h`–`17h`, `37h`, and `3Bh` are not in that file: `banks/bank_14.asm`, `bank_15.asm`, `bank_16.asm`, `bank_17.asm`, `bank_37.asm`, and `bank_3b.asm` each sit at `A000h` as their own `MODULE`, since `song_banks` swaps them into `A000h` alone.
- Bank `38h` is `banks/bank_38.asm` at `A000h` (`MODULE bank_38`; `page_a000_38`): cell grids (`start_words_a`, `heli_picture_cells`, `bridge_broken_grid`), blit lists (`start_words_cells`, `start_emblem_cells`), six-byte actor records (`boss_rec_black_color`..), palette lists for `set_colors` (`colors_<zone>_N` and `colors_room_NN`, picked through `zone_palettes`, `palettes_<zone>` and `room_palettes`), the probe groups and index lists, the frame, offset and spawn lists, `unpack` streams, 1bpp pixel rows, glyph sheets, the byte tables `screen_tile_set_pairs` and `room_tile_set_pairs`, and the `list_lmmm` lists at `BF74h`.
- `picture_*` are the actors' pictures by kind (`actor_pictures`): sprites per frame, then an offset and a pattern for each sprite. A boss frame is two patterns (`boss_patterns_*`) and a record of `boss_frame_offsets` (`boss_frames_*`).
- Untraced bytes stay `unrefd_XXXX`, and unreached palette lists are labelled `unrefd_XXXX` too.
- Pair `30`/`31` is `banks/bank_30_31.asm` at `8000h` (`MODULE bank_30_31`; `page_pair_30`): the `slots_8000` word table, the trigger lists (`answers_*` by contact, `place_calls`, `call_*` for one talk; `record_match`, `take_rec`), the roll tables `roll_*` (`rec_roll`), `marked_scripts`, which `script_mark_find` searches, the 188 dialogue texts, named `text_` and who speaks about what (or the talk and the number of the line), plus seven `unrefd_*` texts no table reaches, each decoded one line per control code (type byte, glyph tiles, `FEh` newline, `FDh`/`FCh` key waits, `FBh`/`FFh` end; mapped tiles are written with `text "..."` (`banks/font.inc`)).
- The twelve words of `call_opening` point into pair `32`/`33` (`bank_32_33.text_opening_01` to `12`).
- `unrefd_bebe` holds the 316 bytes after the flag table that no traced code reaches.
- Pair `32`/`33` is `banks/bank_32_33.asm` at `8000h` (`MODULE bank_32_33`; `page_pair_32`): `slots_8000`, `slots_800c` (27 lists `*_lines`, one for each part of a scene, that bank 09 goes through with `scene_talk_run`), `slots_8042`, `scene_texts`, `child_texts`, `epilogue_texts`, the texts (`text_*`, the same grammar as pair `30`/`31`), the names a text can print (`speaker_name_*`), the names of the things (`pickup_name_*`) and the captions of the menus (`caption_*`).
- From `BE5Fh` the bytes are the same glyph lists as in bank `35h`, labelled `unrefd_` and the name there (and in pair `30`/`31` from `BEBEh`), since `credit_job_put` and `credit_name_put` read bank `35h`.

- Named work RAM in that window: `pager_index`, `screen_id`, `player_state`, `op_id`, `pos_y`, `pos_x`, `pos_y_frac`, `pos_x_frac`, `dir`, `edge_id`, `idx0`, `idx1`, `lim0`, `lim1`, `stopped`, `hold`, `crouch_phase`, `crouched`, `phase`, `aim_ang`, `vram_page`, `gfx_id`, `cell0`, `cell1`, `busy`, `song_due`, `area_song`, `area_music`, `anthem_phase`, `anthem_wait`, `anthem_run`, `anthem_done`, `anthem_hold`, `in_truck`, `tick`, `tile_kind`, `seq_id`, `input`, `input_edge`, `func`, `func_edge`, `equipped_item`, `equipped_weapon`, `player_health`, `player_health_max`, `rank`, `freq_frac`, `codec_leave`, `codec_slots`, `codec_slot`, `codec_hit`, `codec_script`, `codec_rec`, `radio_on`, `in_duct`, `hamster_phase`, `hamster_out`, `hamster_wait`, `hamster_back`, `bag_slot`, `player_oxygen`, `player_oxygen_max` (see `banks/ram.inc`).
- `hmmv` issues VDP command `C0h`.
- `lmmm` issues command `90h`.
- `add_de_a` adds `A` to `DE`.
- `clear_sprites` blanks `sprite_attr`.
- `map_blocked` tests the tile at `HL`.
- `vram_write` copies bytes to VRAM. `screen_off` blanks the display and disables sprites.
- `unpack` expands a control-byte stream into `HL`.
- `clear_sat` fills both sprite attribute tables with `E0h`.
- `vram_fill` writes one byte across a VRAM span.
- `clear_page` clears a 256 by 256 VRAM page to color 0.
- `unpack_vram` sends an `unpack` stream to VRAM. `tile_blit` copies an 8 by 8 tile onto `vram_page`.
- `grid_copy` copies a grid of those tiles from page 2.
- `upload_sprites` copies `sprite_color` and `sprite_attr` to VRAM. `sprites_unpack` unpacks a stream to VRAM and walks the `sprite_copy` list that follows it.
- `page_gfx18` pages triplet `18`, then a pager chosen from `gfx18_map`.
- `draw_60` draws 8 by 8 cells from a list into VRAM at `60xxh`.
- `radar_frame_draw` draws a `3Ah` by `3Ah` grid in color `0Dh`.
- `life_bar_draw` clears a 3-pixel bar and paints `player_health` over it.
- `load_map` fills the 24 by 24 map at `DD00h`.
- `draw_map` draws that map as 8 by 8 cells from page 2.
- `radar_draw` follows `phase`: 0 refreshes both pages, and any other value refreshes the other page and fills it with `FFh`.
- `radar_finish` copies a column onto the other page when `phase` is 0.
- `actor_sprites_load` unpacks the graphics for `pager_index` and `screen_id`.
- `radar_blank` paints the `38h` square at (`C4h`, `17h`) with `EEh` on the other page.
- `redraw` turns the display off, rebuilds the screen, and turns it back on.
- `guard_counts_clear` sets `spawn_left` and `phase_wait` to 2 and clears `scan_empty`.
- `flip_page` clears the sprites, flips `vram_page`, and shows that page.
- `tile_hmmm3` copies one 8 by 8 tile from page 3.
- `radar_sweep_far` steps a 2-pixel column across the frame onto `vram_page`.
- `page_06_0c` pages bank `06` at `A000h` and bank `0C` at `6000h`.
- `room_screen_expand` expands the `gfx_id` tile ids at `E780h + B*36` into the map at `DD00h`.
- `other_in_b` returns the page that is not `vram_page` in `B`.
- `draw_00` draws the `draw_60` cell list at VRAM high byte `00h`.
- `tile_lmmm3` copies one 8 by 8 tile from page 3 with a transparent `lmmm`.
- `radar_show` fills the frame interior with `EEh` and draws the frame.
- `doors_redraw` reloads the 8 slots at `doors` (`D500h`) and steps each one.
- `room_tile_sets` pages bank `38` and splits the `gfx_id` byte at `0BE63h` into `idx0` and `idx1`.
- `zone_tiles_restore` clears an 8 by 8 at (0, `E0h`) on page 2 and draws the selected `6E4Dh` records.
- `IX` layouts are in `banks/ix.inc`: `actor` (slots at `CE00h`, `bosses` (`D800h`), `enemy_shots` (`D460h`), `shots` (`CB80h`)), `explosion` (`DF80h`), and `sprite_copy` (walked from `BF0Ah`).
- Named actor fields are `kind`, `state`, the `pos_y`/`pos_x` words, the `dpos0`/`dpos1` words, `cell0`/`cell1`, `move`, `frame`, `timer`, `wait`, and the `kept_*` / `saved_*` snapshot. The bytes that depend on the kind have a struct each in `ix.inc`: guards and other walkers, `boss` for what every boss uses, and one for each boss.
- `pin` is the 4-byte slot at `pins` (`D7C0h`).
- `beam` is the 8-byte infrared slot at `E280h`.
- `laid` is what Snake puts down: `plastics` (`CC00h`), `mines` (`CC80h`) and `camo_mat` (`D760h`).
- What is fired has a struct for each weapon in `shots` (`bullet`, `thrown`, `stinger`, `remote`, `mouse`) and `enemy_shot` for the enemies. The only numbered `ix` offsets left are 51 in the sound driver: plain bytes of `scc_changed` and `morph_wave`.
- `hmmm_page3` copies a rectangle from page 3 onto `vram_page`, and `hmmm_page2` does that from page 2.
- `hmmm_to_other` copies from `vram_page` onto the other page.
- `hmmm_from_other` copies the other way.
- `tile_y0` and `tile_y0_jr` turn tile `A` into pixels with source Y base 0.
- `tile_y_c0` uses base `C0h`.
- `hmmm8_page2` and `hmmm8_page3` are 8 by 8 copies onto the other page at that base.
- `hmmm8_vram` copies from page 3 onto `vram_page`.
- `hmmm8_60` adds `60h` to the source Y. `lmmm8_page3` is the transparent copy onto `vram_page`.
- `hmmm8b_page2` is the page-2 copy through `tile_y0_jr`.
- `hmmm8_page33` copies page 3 onto itself.
- `tile_page2` copies from page 3 onto page 2, adding the band in `C` to the source Y. `lmmm8_other` is a transparent copy from page 2, using `tile_src`, onto the other page.
- `list_lmmm` draws a tile list with `lmmm8_page3`.
- `list_lmmm0` forces ids to 0 until `FEh`.
- `list_hmmm` draws that list with `hmmm8_page3`.
- `list_blit` draws with `tile_blit`, and `FEh` steps Y by 9.
- `glyph_run` blits `B` 1bpp glyphs with color `C`.
- `glyph_expand` expands one into `E7C0h`.
- `glyph_blit` copies it through `vram_8x8`.
- `step_xy8` steps X by 8 and steps Y by 8 when X wraps through 0.
- `upload_tiles` sends `B` expanded tiles to VRAM. `expand_1bpp`, `expand_2bpp`, and `expand_3bpp` expand that many bitplanes through the color bytes at `E800h`.
- `blit_depth` picks 3 bitplanes from bit 7 of the flags, 2 from bit 6, and 1 otherwise.
- `page_gfx20` reads `gfx20_map` and pages triplet `20`, triplet `23`, or pair `26`, `28`, `2A`, or `2C`.
- `tile_slots_load` draws the eight lists at `6000h` for `pager_index`.
- `C` = 0 draws all eight, and any other value draws the last two.
- `tile_records_load` draws the `6E4Dh` list.
- `tile_records_load_3` draws the records whose last byte is 3.
- `fill_with` fills `BC+1` bytes at `HL` with `A`.
- `blast_tiles_load` pages `gfx20` and draws the cell list at `AE19h`.
- `room_sprites_pick` picks an unpack stream from `gfx_id`.
- The rooms in `child_rooms` load `sprites_children`.
- `grid_draw` copies one grid cell.
- The low byte of `grid_style` picks the copy, and the high byte is the source band in `C`.
- The `grid_*` entries store that style and draw.
- `vram_read` copies VRAM to RAM. `vram_rev` copies VRAM to VRAM with each byte's bits reversed.
- `sprites_flip` reverses the two halves of a `20h`-byte row.
- `heli_sprites_load` unpacks `670Eh` to `FA00h` and `6A29h` to `FF80h`.
- `play_area_clear_a` is an HMMV of `C0h` by `C0h`, color 0.
- `new_screen_edge` stores 0 in `came_by_door` (`D440h`) and rebuilds the screen.
- `new_screen_door` stores 1.
- `new_room_screen_edge` is the same for a room, and calls `room_sprites_load`.
- `show_room` draws the frame, loads the map, and draws it on `vram_page`.
- `look_screen_draw` stores `BC` in `cell0` and builds the screen.
- `screen_map_pick` loads screen `B` when `gfx_id` is 0, and expands the `gfx_id` tile set otherwise.
- `zone_change` takes the new pager in `A`, clears the play state, and rebuilds.
- `screen_counts` is one screen count per pager.
- `radar_picture_make` packs the 24 by 24 map into `E900h`, one bit per cell.
- `radar_pictures_room` copies `29h` bytes of that pack for each screen of the current `gfx_id`.
- `actors_draw_far` pages bank `04` at `8000h`, bank `0C` at `6000h`, and bank `38` at `A000h`, then calls `07DDCh`.
- `mines_show` shows the mines while the mine detector is worn, except on prison B3, in room `29h` and in the forest while lost.
- `set_colors` walks a palette list and sets each entry from its two color bytes.
- `rect` draws a rectangle from X, Y, width, height, color, and page.
- `swap_bytes` exchanges `BC` bytes between `HL` and `DE`.
- `lookup_word_de` returns the word at `DE + 2*A` in `DE`.
- `flip_sat` switches the sprite tables between `F400h`/`F600h` and `F000h`/`F200h` and sets R#5.
- `follower_b_clear_far` pages bank `09` and calls `0A588h`.
- `snake_body_box_far` and `ply_box_far` are the two `pin.coord_l` bit 0 paths.
- `call_roadblock_hit` pages bank `0A` and calls `0BED4h` and `0BC59h`.
- `call_roadblock_hit_09` makes those same calls and returns through bank `09`.
- `text_box_top_09` calls `0B603h` with banks 1–3 mapped and returns through bank `09`.
- `grid_copy_09` calls `grid_copy` and takes that same return.
- `call_roadblock_load_0a` pages bank `0A` and calls `0BCE4h`, then returns through bank `0F`.
- `camo_mat_lift_07` pages bank `0B` and calls `0AEE4h`, then returns through bank `07`.
- `weapon_put_back_07` calls `weapon_put_back` with banks 1–3 mapped and returns through bank `07`.
- `doors_scan_active_09` pages bank `0F` and calls `0A316h`, then returns through bank `09`.
- `unpack_08_09` calls `06FD5h` with banks 1–3 mapped and returns through bank `09`.
- `radar_tick_09` calls `radar_sweep_far` and `radar_pass_far`, then takes that same return.
- `upload_sprites_0a` calls `upload_sprites` and returns through bank `0A`.
- `pins_pager` clears the pins at `pins` (`D7C0h`) and fills them from the pager's list.
- `draw_pins` saves each pin's `20h` by `10h` rectangle, then draws the pin.
- `call_weapon_menu_open` pages bank `0A` and calls `0AED6h`, then returns through banks 1–3.
- `load_step` stores one word from `step_words` at `step_add_y` (`CB06h`) or `step_add_x` (`CB08h`).
- `drift_off_screen` dispatches `CA8Fh - 1` to the four edge handlers.
- `nudge_by_dir` steps `D` or `E` until a cell is free, and `snap_dir` aligns `pos_y` or `pos_x` to 8 pixels.
- `step_done` counts `gait_wait` (`CB15h`) down and reloads it from the table at `9888h`.
- `scan_spans` walks span records and sets `player_state` to `act_span` on a hit.
- `apply_tile` classifies the tile at `pos_y`/`pos_x` and either slides or loads a handler.
- `sink_step` walks a 4-byte list and sets `player_state` to `13h` when `sink_hit` (`E25Eh`) bit 0 is set.
- `sram_find` scans the four slots for `59h` `5Ah` at `4010h`.
- Boot copies `irq_status_src` to `C2A0h`, `irq_src` to `irq_ram`, and `sound_play_src` to `C340h`.
- `dispatch_handler` selects one of 29 handlers from `player_state`.
- `crouch_keys` returns carry when trigger B is held and trigger A rises.
- `crouch_end` sets `act_stand_up`.
- `act_span` is `span_tick`.
- `slide_enter` clears the actors at `CE00h` and sets `act_slide`.
- `crouch_crawl` is the third hold step.
- `act_look` is `look_tick`, which moves the cell from the direction bits.
- `act_dying` is `die_tick`.
- `die_end` stores `act_death_wait`.
- `throw_aim` stores a dir offset at `throw_y` (`CB22h`) and `throw_x` (`CB23h`).
- `objects_walk` walks the actors at `shots` (`CB80h`), `CC00h`, and `CC80h`.
- `shot_nose` returns an actor position, and kind 6 adds a `cell1` pair.
- `bit_mask` addresses one bit in `story_flags` (`D7D0h`, ids in `banks/story.inc`), `pin_flags` (`D7F0h`), or `pins_taken` (`D8D8h`).
- `explosion_sound` hits when both cells are within 1 of the explosion's.
- `explosion_save_under` copies the `10h` square under an explosion onto the other page.
- `explosions_walk` steps the eight explosions at `explosions` (`DF80h`).
- `pos_log_fill` stores the position at `pos_log` (`E080h`) and shifts that log down by 3.
- `colors_follower_a` copies the `follower_a` (`E240h`) patterns through `unpack_08`.
- `draw_follower_b` places the `follower_b` (`E248h`) pair.
- `shape_follower_c` issues YMMM from the `follower_c` (`DFD8h`) record.
- `text_box_away` puts the text box at Y `1Ch` or `7Ch`, in the half of the screen where Snake is not, and keeps the ground under it.
- `pop_box_grow` grows the box at `pop_box` (`E270h`) by 4 and copies each open edge.
- `pop_box_shrink` counts those edges down and wipes a strip when a count hits 0.
- `portrait_arm` fills an 8-byte record at `portrait_slots` (`E260h`).
- `portraits_tick` steps both records.
- `gas_room_scan` walks `gas_rooms` and clears both pages when nothing matches.
- `gas_room_match` compares `screen_id` when the record's high nibble is 0.
- `gas_room_take` stores the record's low nibble and arms the alert.
- `gas_room_tick` clears the pages or restarts it from `gfx_id`.
- `pins_touch` steps the four pins at `pins` (`D7C0h`).
- `cards_to_red`, `cards_to_blue`, and `cards_to_green` clear a 0Ch-byte block and may change `equipped_item`.
- `item_count_add` adds a BCD byte to a 4-byte slot at `weapon_recs` (`D600h`).
- `weapon_spend` drops the held id when that count is 0.
- `box_open` saves a `60h` by `18h` rectangle and fills it with `99h`.
- `pause_box` copies the block at (`4Ch`, `58h`) onto the other page.
- `stub_jp2` jumps to `C340h`.
- The twenty-four stubs after it load `A` and jump there.
- `bgm_spotted` clears `song_due` and loads `8Ch`.
- `stub_jp3` is the next jump to `C340h`.
- `pause_box` calls `snd_stash` and `pause_box_off` calls `snd_unstash`.
- The twenty-five stubs after `stub_jp3` load `A` and jump back to it.
- Twelve of them are called or stored from the other banks.
- `stub_jp4` is the fourth jump to `C340h`.
- The stubs around it load `A` and jump there.
- `song_due_clear` stores 0 at `song_due`.
- `intro_pictures_load` clears page 1 and draws the line grid.
- `cell_recs_draw` expands records to `E500h` and blits them.
- `prologue_load` copies the glyph rows.
- `picture_rows_put` copies `B` rows of `C` bytes and adds `80h` to the destination.
- `figure_store_load` unpacks `9638h` and copies a column on page 3.
- `boss_burst_load` and `heli_debris_load` unpack streams to `FE00h` and `FA00h`.
- `unpack_08` pages bank `08` and unpacks the stream at `DE` into `HL`.
- `intro_colors_set` sets the colors at `A1D8h`.
- `oxygen_frame_draw` and `gas_frame_draw` draw the color-7 rectangle when `CAE2h` is set.
- `codec_send_mark_on` draws the 1 by 3 grid at `A815h` onto (`60h`, `40h`).
- `glyph_rows` clears page 3 and draws the glyph rows.
- `scan_ram` returns a slot whose page 2 at `8000h` is RAM. `mode_dispatch` increments `tick` and dispatches on the byte at `CA00h`.
- Handlers 0 through 4 blank the screen, draw page 1, and advance that byte.
- `boss_song_over` clears `fox_fight_due` (`D8BAh`) and jumps to `bgm_grey_fox`.
- `mode_play` uses `B` to select `play_live` through `play_binoculars`.
- F2 and F3 store 2 or 3 at `seq_id`, and F5 stores 8.
- `CA00h` of 6 selects `mode_continue`.
- `mode_ending` is `CA00h` of 7.
- `attract_keys` is the return when that byte is below 3.
- `live_frame` toggles `CAC0h` on F1 and calls `pause_box`.
- `text_box_close` stores 1 at `text_box_narrow` (`D8A8h`) and jumps to `text_box_restore`.
- `arm_04` and `tick_04` run the `pop_box` (`E270h`) box and return through pair `04`.
- `text_box_close_as` stores `A` at `text_box_narrow` (`D8A8h`) and runs `text_box_restore`.
- `text_box_close_08`, `pop_box_start_0a`, and `pop_box_tick_0a` then page a bank at `A000h`.
- `zone_change_04` takes the new pager in `A`.
- `portrait_arm_04`, `portraits_tick_04`, and `portrait_clear_04` run the `portrait_slots` (`E260h`) records and return through banks 1–3 and pair `04`.
- `pin_04` calls `try_pin` and returns through banks 1–3 and pair `04`.
- Six callers page pair `04` and return through bank `07`.
- `alert_by_sensor_0e` and `alert_by_sensor_09` call `alert_by_sensor`, which loads `8Eh` and does not return.
- `sprites_free_all` zeros the `CE2Eh` records and the `enemy_shots` (`D460h`) block.
- `cell_byte` reads the `D900h` byte for `cell0` and `cell1`.
- `area_song_pick` returns the routine of the song in `HL`.
- `probe_group` tests three cells around `pos_y` and `pos_x`.
- `load_zone_map` fills the screen-byte table.
- `edge_set` changes `cell0` from `edge_id`.
- `spread` scales two bytes from `BF7Dh`.
- `pin_icon_place` returns a word from `A6AFh`.
- `truck_doors_test` walks the eight records at `truck_doors` (`CBE0h`).
- `slot_records_walk` walks the record list at `8000h`.
- `text_step` selects one of five handlers from the byte after `text_open` (`E220h`).
- `upload_sat` sends the sprite tables to VRAM, the stubs from `snd_silence` through `bgm_unused_6e` load `A` and jump to `C340h`, and `actors_step` walks the 18h actors at `CE00h`.
- `actor_colors` unpacks the kind's pattern list into `DAA0h`, and `attack_run` is the second handler after `guard_attack`.
- `step_back` negates one dpos word from the move bit, and `enemy_shot_color` fills 10h bytes of a pattern at `DAA0h`.
- `guard_shot_ahead` compares the `aim_ang` sector with the value from `B842h`, and `column_sprites_hide` fills 20h bytes at `DC60h` with `E0h`.
- `black_color_talk_2` calls `black_color_talk_step` with `C` of 0, and a carry enters `alert_theme_arm` at the kind lookup.
- `night_sight_steps` jumps to the word for the actor's cell.
- `night_sight_roam` calls `night_sight_steps`, and `pettrovich_floor_draw` runs when the pager is `13h` and the screen is `5`.
- `pettrovich_body_draw` passes a position minus `10h` to `741Eh`, and `petro_over` is the last state of the screen-5 table at the end of bank 5.
- Bank 6 is at `A000h`.
- `heli_stinger_hit` matches the `bosses` (`D800h`) slot, and `flag_ret` is the last named handler of the flag dispatch.
- `screen_init` sets screen 5, and `guard_reel_tick` is the last routine in the bank.
- From `B65Bh` on, bank 6 is records.
- `title_draw` copies the opening picture in bank `0E`, and `actors_alert` steps the actors at `CE00h`.
- `actor_alert` masks the actor kind, and `card7_missed_give` is the last routine before `song_29_tail` at `BF93h`, a copy of the end of song `29h` in bank `11h` that nothing plays.
- `save_menu_open` draws the save menu in bank `0C`, and `radar_picture_send` sends a picture of crowded rooms for the radar.
- `mannequins_draw` puts up the mannequins of 4F screen `06h`, and `walker_step_frame` is the last routine before the records at `7FD4h`.
- `landing_run` dispatches `landing_step` (`CB48h`) in bank `0B`, and `use_grenade` marks slot kind 3.
- `throw_start` stores a `shots` (`CB80h`) kind when `explosions` (`DF80h`) is clear, and `brooch_tick` counts `CA8Ah` down while `busy` is clear.
- `hud_equip_blank_0b` loads `HL` with the panel position (`D8h`, `A4h`) and jumps to `08F0Eh`, and `snake_sits` stores 4 at `op_id`.
- `natasha_sits_keep` copies the 10h square at (68h, 37h), and `holly_scene_leaves` stores 3 at `follower_c`'s `dir`.
- `holly_scene_gone` clears `follower_c`'s `shown` while its `pos_x` is below `0Ah`, and `codec_find_answer` clears `CA9Ch` and jumps to `63C0h` when the `codec_slots` (`D7A0h`) scan hits.
- `codec_slot_find` searches `codec_slots` (`D7A0h`) for `freq_frac` (`D790h`), and `lift_signs` draws the floor signs over the two elevators of the Zanzibar Building.
- `lift_sign_draw` copies the 1 by 4 grid, and `ground_explosion` walks the eight explosions at `explosions` (`DF80h`).
- `ending_tick` is mode 7, the ending. Its 31 steps are in `docs/game-notes.md` under "The ending".
- The fade engine at `9371h`–`9506h` keeps a 31h-byte palette at `E900h` (16 records of index, `R<<4|B`, `G`, then `FFh`).
- `CADAh` is the mode (1 `fade_out_begin`/`fade_out_step` to black, 2 `fade_in_begin`/`fade_in_step` up to the palette at `DE`, 3 `fade_white_begin`/`fade_white_step` to 7,7,7), `CADBh` is the delay counter, and the `fade_*_done` routines clear `CADAh`.
- `ending_pal_heli` runs on into bank `0E` at `A000h`.
- Banks `10h`–`17h`, `37h`, and `3Bh` are labelled: `wave_38_tail` to `wave_59`, `venv_*`, `pitch_env_*`, `song_table`, the 170 `song_NN` headers, and the streams after them (220 in `11h`/`12h`, 120 in `13h`, 112 in `14h`, 182 in `15h`, 65 in `16h`, 55 in `17h`, 71 in `37h`, 93 in `3Bh`), named `song_NN_<channel>`, `song_NN_phrase_N`, and `song_NN_loop_N` for the first song that uses them.
- Banks `18h`–`1Ah` are `banks/bank_18_19_1a.asm` at `6000h` / `8000h` / `A000h` (`MODULE bank_18_19_1a`): `screen_lists`, `tile_set_lists`, `tile_set_pool`, the 66-tile `tileset_zanzibar_common`, `gfx_streams` with its `ids_gfx_NN` unpack streams, a `screens_pager_NN` record list per pager_index, and a `tileset_<zone>_N` label at every tile-set base.
- Pagers whose `gfx18_map` byte is not 0 have their lists and tile sets in the paged banks, so those are separate modules: `banks/bank_1b_1c.asm` and `bank_1d_1e.asm` at `8000h` / `A000h`, and `banks/bank_1f.asm` at `A000h`.
- Every list and tile-set length comes out an exact multiple of 37 or 16 bytes between pointers.
- Banks `20h`–`22h` are `banks/bank_20_21_22.asm` at `6000h` / `8000h` / `A000h`, and pairs `26`/`27`, `28`/`29`, `2A`/`2B`, and `2C`/`2D` are `bank_26_27.asm`, `bank_28_29.asm`, `bank_2a_2b.asm`, and `bank_2c_2d.asm` at `8000h` / `A000h`: `slot_heads`, `record_heads`, `slots_pager_NN`, `records_pager_NN`, `color_sets_<zone>` with `tile_colors_<zone>_NN`, `tile_list_<zone>_slot_N` and `_record_N`, `tiles_<zone>_NNN`, and the VRAM streams of pair `28` and `2A`. A name shared by zones keeps the first one. The three digits of a tile are its number on page 2: `000h` to `3FFh`, 32 to a row.
- Pair `2C` also holds the codec portraits from `92B8h` on.
- What no traced table reaches is `unrefd_XXXX`.
- Banks `23h`–`25h` are `banks/bank_23_24_25.asm` at `6000h` / `8000h` / `A000h`: `zone_sprite_lists`, `sprite_entries`, `sprite_streams`, `sprites_XXXX` VRAM streams named after who they show, with their `sprite_copy` lists, and the bank `25` lists and header streams.
- Every byte is reached from a table.
- Banks `2Eh` and `2Fh` are `banks/bank_2e_2f.asm` at `8000h` / `A000h`: tile lists, color sets, `*_cells` grids, `meter_top_N` and `meter_bottom_N` with their `meter_grids_*` tables, `glyphs_text`, `glyphs_katakana`, `glyphs_punctuation`, `digit_glyph_words`, header streams, and `unrefd_XXXX` for the three unreached blocks.

- Next: `player_state` 2 is `act_crouch`, 3 is `act_punch`, `1Bh` is `act_death`, and `1Ch` is `act_death_wait` (`banks/state.inc`).
- `death_begin` hides the sprite and `death_wait` holds out `death_wait_left` (`CB63h`), then clears `CA40h` so mode 5 advances to the CONTINUE / SAVE / END menu.
- Weapon ids are in `banks/weapon.inc`, from the captions in `weapon_captions`.
- Equipment ids are in `banks/equip.inc`, from the captions in `equip_captions`.
- Named CE00 kinds are in `banks/kind.inc` (`kind_guard`, `kind_guard_tail`, `kind_guard_green`, `kind_mask_z3f`, `kind_mask_z3f_2`, `kind_mask_prison`, `kind_guard_sleep`, `kind_sauna_man`, `kind_guard_still`, `kind_boy`, `kind_girl`, `kind_naval_mine`, `kind_pigeon`, `kind_pigeon_shadow`, `kind_tank`, `kind_camera`).
- `kind_guard_4f16`, `kind_guard_4f02`, and `kind_guard_4f08` are the three 4F soldiers who share his handler and picture.
- Kinds `0Dh`–`0Fh` are `kind_unused_0d`–`0f`, a zero dispatch word.
- D800 boss kinds are in that file too (`boss_heli`, `boss_metal_gear`, `boss_black_color`, `boss_running_man`, `boss_night_sight`, `boss_red_blaster`, `boss_predator`, `boss_pettrovich`, `boss_grey_fox`, `boss_big_boss`, `boss_ultrabox`).
- The same number is a different actor on each table.
- The handgun, the submachine gun, and the remote missile restore `act_armed`.
- The stinger restores `act_stinger`.
- No code bank has an `lXXXXh` or `sub_XXXXh` label left.
- Local labels are rule-named (`<routine>_loop/_skip/_ret/_carry/_clear/_tab`), so they say how control flows and are not guesses about purpose; a better name per routine is still welcome.
- Fake code was converted to data in banks `06`, `0B`, `0E`, `07`, and `3F` (`A000h`–`B7FFh` of bank `3F` is the picture data `prologue_load` reads through pair `3E`: raw 4bpp rows `prologue_belt_rows_tail` to `A2FFh`, then the packed stream `prologue_knife_packed`).
- Bank `08` keeps its guessed actor-state names.
- Open: descriptive names for the rule-named locals; every song id still needs a name from its callers.
- No INCBIN bank is left, and the text grammars of pairs `30h`/`31h` and `32h`/`33h` are decoded.
- Digits, kana, and punctuation are written with `text "..."` (`banks/font.inc`).
- The 128 kanji at `glyphs_kanji` are in that macro too.
- Bank `10` (sound driver) has no register-shaped names left (`slide_*`, `drum_sel_*`, `venv_*`, `morph_*`, `fade_test_*`); `tools/psgplay.py` plays every song id from the ROM (`music/`, `sfx/`); every song id still needs a name from its callers.
- Banner addresses match the listing in every bank (95 stale ones in `bank_01_02_03.asm` and `bank_06.asm` were corrected from it).
- `beam` at `E280h` is the infrared-beam slot.
- Every song stream bank is now labelled; the song ids are reached through `song_banks`, not a static pager.

The conveyor belts are `belt_list` (bank `06`, `BDA4h`). `belt_scan` hits one and `act_box` stores `act_belt`. `belt_pull` walks `pos_y` up to `belt_stop`. `belt_mode` 0 warps to tower floor 1 screen `02h`. Mode 4 sets `pos_y` to `2Fh`. Any other mode starts the truck ride (`seq_id` 6). Leaving room `32h` lands in the tower rear screen `09h` belt, which steps him off. Any other departure lands in the tower exterior screen `02h` belt, whose mode 0 continues into floor 1. Room `32h` is the departure, not where a ride ends.

The sonar is `sonar_arm` and `sonar_tick` in bank `0E`. `sonar_on` (`E230h`) is armed from `sonar_rooms`, seven screens. Tower rear screen `09h` is the open-road ping at (`50h`, `48h`), left of the truck. A ping draws square outlines and plays `sfx_sonar` (song `38h`). A catch plays song `8Eh` and enters `alert_tail`. The camouflage mat, the plastic explosive, and the mine are refused on the sonar box.

Zanzibar 4F screen `01h` paints three columns of guard metatiles. Screen `06h`, the room above it, does not: `figures_draw` blits sixteen figures on `reload_map`, and three of them are actors. `dummy_trio` picks which three. Zanzibar 1F screen `0Dh` is the same blit with five figures. The upper one on the left is the `kind_guard_still` spawn. The account is in `docs/game-notes.md`.

Codec calls: `codec_slot_find` matches the dialled `freq_frac` against `codec_slots`, and `codec_slot_answer` walks the slot's list in `codec_answers`. 140.15 (Holly) and 140.85 (Campbell) answered from roll tables. Transmitting on 140.07 (slot 9) reads past the eight-word table and never answers. The cigarette radio on 140.07 is `music_radio`, which refuses in the anthem room (`gfx_id` `02h`), during a live boss probe, and on `in_duct`. `boss_probe` is that boss probe; Night Sight's entry tests tower floor 30 and never fires (game-notes "Boss probe", `docs/UNUSED.md`).

Kinds named from the notes: `kind_hamster` (`12h`, room `39h`, lured by the cheese in `equip_ration3`, Norden's `text_norden_hamster`), `kind_trash_bag` (`18h`, `objects.png` 1800), and `kind_unused_0d`–`0f` (dispatch word 0, never made; `docs/UNUSED.md`). The account is in `docs/game-notes.md` under "Codec calls".

`kind_guard_4f16`, `kind_guard_4f02`, and `kind_guard_4f08` are one soldier each on Zanzibar 4F screens `16h`, `02h`, and `08h`. They use `guard_run` and the guard picture. The account is in `docs/game-notes.md` under "Three guards on Zanzibar 4F".

The pins are the four slots at `pins` (`D7C0h`). The kind is the `weapon_recs` (`D600h`) slot plus one (`banks/pin.inc`). `item_stock_counts` is the BCD count that slot receives. `pin_ammo` is the `FFh`: `add_ammo` adds `50h` to the handgun and `60h` to the submachine gun. `pin_suppressor` is the slot between the weapons and the equipment. Bosses drop `pin_card2`, `pin_card3`, `pin_card8`, and `pin_cartridge`. Six kinds are never placed (`docs/UNUSED.md`). The account is in `docs/game-notes.md`.

Zanzibar rear screens `02h`, `03h`, `04h`, `08h`, and `09h` are the swamp. `swamp_path_lay` lays the hidden path, and beside it Snake sinks (`swamp_tick`). `swamp_ahead_go` keeps a crawl, the box, and the bucket out. The account is in `docs/game-notes.md`.

The roadblocks are `roadblock_lists` in bank `0A` (`BCFDh`), 16 slots at `roadblock_slots`. `roadblock_show` draws a color-7 line and `roadblock_hit` pushes Snake back. Every fourth frame of contact spends one of four hits. The fourth plays `sfx_roadblock_break` (song `56h`) and the line is gone. Tower floor 30 screens `04` and `05` are `roadblock_p0e`. The same lines are placed on Zanzibar B1, tower floor 20, the prison escape, the tower stairs, and room `31h` screen 2. The account is in `docs/game-notes.md`.

Zanzibar 1F room `02h` (`gfx_id` `02h`, screen `00h`) plays the anthem. `arm_anthem` stores `012Ch` at `anthem_wait`. `anthem_tick` fades with `F4h` for `00B4h`, then `bgm_anthem` (song `82h`) starts and `anthem_hold` is set. `actors_draw` draws the soldiers from frame 0 of `picture_guard` while that byte is set. The song ending clears it and `bgm_facility` (song `72h`) returns. The account is in `docs/game-notes.md`.

The collapsing floors are `collapse_list` in bank `0A` (`A61Bh`). Two slots at `collapse_slots` (`E070h`) and `E078h`. Stepping into the 32 by 32 plays `sfx_collapse` (song `45h`) and opens the picture at page 3 `(E0h, A0h)` over seven frames. The inner 24 by 24 then stores `act_hole`, and on the ordinary floor that is `act_death_wait`. Zanzibar 4F screen `05` is `dark_4f_05`: the playfield is wiped unless the night vision is equipped, and that is also when its two holes are drawn. The bottom-right one is `(91h, 90h)`. The account is in `docs/game-notes.md`.

Revisit: many names describe what a routine does, not what it is for in the game (`green_guard_go` and similar names built from an operand). Every code bank has been gone through once for this. Treat them as provisional. When a caller, a table, a RAM byte or a trace shows the role, rename the routine and add a why-comment in the same edit. Examples to confirm first: the bank `0A` names `blast_*`, `weapon_menu_*` / `equip_menu_*` are inferred from the code only. When a rename is a guess, keep the old name in the banner (`was save_c`) so it can still be searched. `equip_snake_egg` (`0Eh`) and `equip_owl_egg` (`0Fh`) share the caption タマゴ. The owl egg's six icon frames at `CA90h` are still open. Zone ids are named in `banks/zone.inc`. A room is `gfx_id` `01h`–`39h`, on one zone.

The radar in bank `0C` is named. `radar_pass` plots the dots after the actors move, and `sweep_step` erases them first. `sweep_copy` walks the 2-pixel column. `plot_snake`, `plot_near`, `plot_bosses`, `plot_one`, and `plot_fixed` are the dots. `radar_rooms` blits the nine screens, `fill_radar` is the `EEh` interior, and `blit_room` expands one 18 by 18 picture onto `radar_origin`. `radar_picture_make` builds that picture. `draw_mines`, `clear_mines`, `stage_mines`, and `erase_mine` are the mine dots. `blink_corners` paints the alert brackets. `pset` is the pixel command. Work RAM: `sweep_dir`, `sweep_col`, `radar_y`, `radar_x`, `dot_clear`, `pack_bits`, `blink_phase`, `blink_wait`, `dot_wait`, `radar_base`. The account is in `docs/game-notes.md`.

`tools/refs.py` lists operands that are still numbers: a call or jump to a raw address, a `$+n` jump, or a direct RAM operand whose address `banks/ram.inc` names. It finds none now. RAM addresses that `ram.inc` does not name yet stay numeric: about 14 direct operands and 182 pointer loads. The `C3xxh` to `C7xxh`, `CAxxh`, `CBxxh`, `CDxxh` to `D3xxh`, `D4xxh`, `D5xxh`, `D6xxh`, `D7xxh`, `D8xxh`, `DCxxh` to `DExxh`, `DFxxh`, `E0xxh`, `E1xxh` and `E2xxh` pages are done: what is left there is listed in `docs/UNUSED.md`. The numbers left on `C0`, `C2` and `C8xxh` are all VRAM positions, and `C9xxh` has none. The bytes of an actor that depend on its kind have structs of their own in `banks/ix.inc` (`guard`, `hunter`, `pigeon`, `camera`, `boss` and others). Part of every count is VRAM positions that only look like RAM addresses.

The 168 story flags are named in `banks/story.inc`, and every record, setter, and test uses the names. The account is in `docs/game-notes.md` under "Story flags".
