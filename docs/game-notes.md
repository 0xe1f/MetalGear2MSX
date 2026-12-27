# Metal Gear 2: Solid Snake — notes

MSX2, Konami, 1990. 512 KiB Konami SCC MegaROM (64 × 8 KiB).

## Dump

`MetalGear2.sha1` is the No-Intro dump **Metal Gear 2 - Solid Snake (Japan)**:

| | |
|---|---|
| size | 524288 |
| SHA-1 | `af567ea6e27912d6d5bf1c8e9bc18e9b393fd1ab` |
| SHA-256 | `43b7fab533abeb87313919ec1fc7bc732d7b0ebfacede1e4f89d8295160384f2` |
| CRC32 | `18b1f34b` |

That is the retail Japanese cartridge, not a hack. The same SHA-1 is the base the English fan translation and the FRS turbo/jukebox patches apply to, so a patched file would not match. It is also not the demo (`dcee5080`) and not the Wii Virtual Console extracts (different SHA-1s). The developer-menu `RET` at file offset `0x7F801` is still `C9`.

`AB` init is `0x402E`. Mapper stores are Konami SCC (`5000` / `7000` / `9000` / `B000`). See `docs/probe.md`.

## Speakers

The byte after a text's type is the speaker (`banks/font.inc`). That byte also prints the short name from `speaker_names`. The comment on the id is who it is. `speaker_cop` and `speaker_soldier` are never selected (`docs/UNUSED.md`). `speaker_nameless` prints no name.

| id | prints | who |
|---|---|---|
| `speaker_snake` | SNAKE | SNAKE |
| `speaker_campbell` | キャンベル | Roy Kyanbel (Campbell) |
| `speaker_holly` | ホーリー | Horry (Holly) White |
| `speaker_miller` | マスター | McDonnell Miller |
| `speaker_norden` | ノルデン | Yozev Norden |
| `speaker_kessler` | ケスラー | George Kessler |
| `speaker_natasha` | ナターシャ | Natasha Marcova |
| `speaker_marv` | マルフ | Kio Marv |
| `speaker_petro` | ペトロ | Dr. Pettrovich |
| `speaker_grey_fox` | FOX | Grey Fox |
| `speaker_big_boss` | BOSS | Big Boss |
| `speaker_black_color` | BLACK | Black Color |
| `speaker_cop` | COP | unused |
| `speaker_running_man` | ランニング | Running Man |
| `speaker_red_blaster` | RED | Red Blaster |
| `speaker_ultrabox` | BOX | Ultrabox |
| `speaker_predator` | プレデター | Predator |
| `speaker_pilot` | パイロット | Helicopter pilot |
| `speaker_child` | こども | a child |
| `speaker_soldier` | へいし | unused |
| `speaker_nameless` | | no name is printed |

## Boot

Bank 0 is mapped at `4000h`. `init` returns to the BIOS after installing `H.STKE` as an inter-slot call to `h_stke`. That routine saves the BIOS `H.TIMI` hook, leaves both `H.KEYI` and `H.TIMI` as `RET` while it starts up, then points `H.KEYI` at a RAM copy and spins.

Startup writes banks 0, 1, 2, 3 to `5000h` / `7000h` / `9000h` / `B000h` and mirrors them at `bank_4000`–`bank_a000`. `enable_page2` ends on the last byte of bank 0 and continues at `slot_page2` (`6000h`), which enables the cartridge slot in page 2 through `ENASLT` and returns to `h_stke`. `cart_slot` (`6011h`) rebuilds that slot id and stores it at `cart_slot_id`.

## Paging

`5000h` is written once, with bank 0, so page `4000h` stays bank 0. `page_123` maps banks 1, 2, 3 to `6000h` / `8000h` / `A000h` (`banks/bank_01_02_03.asm`).

`page_triplet` maps A, A+1, A+2 onto those three pages. Static triplets: `01–03`, `18–1A`, `20–22`, `23–25`.

`page_pair` maps A, A+1 onto `8000h` / `A000h`. Static pairs: `04/05` (`banks/bank_04_05.asm`), `0D/0E` (bank `0E` is also `banks/bank_0e.asm` at `A000h`; bank `0D` is `banks/bank_0d.asm` at `8000h`), `1B/1C`, `1D/1E`, `24/25`, `26/27`, `28/29`, `2A/2B`, `2C/2D`, `2E/2F`, `30/31`, `32/33`, `34/35`, `39/3A`, `3C/3D`, `3E/3F`. `page_pair_in_a` takes the first bank in A, so further pairs are chosen at runtime.

- Triplet `18–1A` and the paged banks `1B`–`1F` are the map data (`banks/bank_18_19_1a.asm`, `bank_1b_1c.asm`, `bank_1d_1e.asm`, `bank_1f.asm`).
- `screen_lists` (`6000h`) holds one word per `pager_index`, the base of that pager's screen records in the banks its `gfx18_map` byte maps; `load_map` reads record B at base + B*37, a first byte and 36 tile ids in six rows of six.
- The first byte indexes the pager's tile-set table (`tile_set_lists` at `6028h`, slices of `tile_set_pool` at `6050h`, each word the base of a tile set in the same mapping).
- A tile set is 16-byte tiles of 4 by 4 cell ids at base + id*16, and tile sets lie back to back. For 16 of them the largest id in the records that use it fills the span to the next one exactly.
- The others are followed by the next table, or by unreferenced tiles at the end of a bank.
- The addresses in these tables therefore name different banks for different pagers.
- Pagers `00h`, `02h`, `07h`, `09h`, `0Ah`, and `11h` (map byte 0) use `18`–`1A`, `01h`/`04h`/`12h` use `1B`/`1C`, `03h`, `05h`, `06h`, and `0Ch`–`10h` use `1D`/`1E`, and `08h`, `0Bh`, and `13h` use `1F` at `A000h` with bank `19` still at `8000h`.
- `gfx_streams` (`64B8h`) is the `unpack` stream table `room_tiles_load` indexes from `64B6h` with `gfx_id`, 57 words for ids `01h`–`39h`; each stream unpacks 36 bytes per screen to `E780h`.
- Triplet `23–25` is `banks/bank_23_24_25.asm` (`6000h` / `8000h` / `A000h`; pair `24` and bank `25` alone are the upper parts of the same window).
- `actor_sprites_load` pages it and reads `zone_sprite_lists` (`6000h`): per `pager_index` a list of (`screen_id`, entry) byte pairs ended by `FFh`; no match uses entry `1`'s stream.
- `sprite_entries` (`60B7h`, indexed by the entry) holds two stream indexes per entry, the first unpacked to `FA00h` and the second (0 for none) to `FF80h`, both through `sprite_streams` (`60DBh`; index 0 returns, so its first word is really entry `12h` of `sprite_entries`, and there are 27 streams).
- Each stream is an `unpack_vram` stream (`00h` ends it, below `80h` runs of count and value, above `80h` copies of the low 7 bits, `80h` a new header of page byte and VRAM word) followed by an `sprite_copy` list that `sprite_copies_make` runs (4-byte records `kind`, `count`, `idx_a`, `idx_b`; kind 0 ends).
- The streams unpacked by fixed address (`walker_sprites_load`, `scene_shot_sprites_load`, `mask_sprites_load`, `room_sprites_pick`, `guard_sprites_load`) are the same shape, and `sprites_camera` ends at the same byte as the longer `sprites_guard_2`.
- Bank `25` has the `elevator_tiles_load` tile list, header streams, raw streams for `unpack_vram`, the `unpack` (RAM) stream `interior_stream`, and `elevator_floor_cells` (34 two-byte entries indexed with `elev_floor` + 3).
- Only the FFh padding at the end of bank `25` is not reached from a table.
- `pager_index` (`CA4Ah`) indexes `gfx18_map` and `gfx20_map`, each 20 bytes.
- The ids are named in `banks/zone.inc`.
- `gfx_id` (`CA76h`) `00h` is that zone's map.
- `01h`–`39h` are rooms on the zone.
- `page_gfx18` reads `gfx18_map` and pages triplet `18` first.
- A map byte of 0 leaves `18–1A` mapped, 1 pages pair `1B`, 2 pages pair `1D`, and 3 pages bank `1F` at `A000h`.
- `page_gfx20` reads `gfx20_map`.
- A byte of 0 leaves triplet `20` mapped, 2 pages pair `26`, 3 pages pair `28`, 4 pages pair `2A`, and 5 pages pair `2C`.
- `expand_1bpp`, `expand_2bpp`, and `expand_3bpp` expand that many bitplanes through the color bytes at `E800h` and upload `B` tiles.
- `blit_depth` selects 3 from flag bit 7, 2 from bit 6, and 1 otherwise.
- `draw_60` draws 8 by 8 cells from a list into VRAM at `60xxh`, with address bit 16 set.
- `draw_00`, `draw_20`, `draw_40`, `draw_80`, `draw_a0`, `draw_c0`, and `draw_e0` are that list with those VRAM high bytes. `FFh` ends the list. `DE` is the nibble-map word table.
- `fill_with` fills `BC+1` bytes at `HL` with `A`.
- `room_sprites_pick` picks an unpack stream from `gfx_id`.
- The rooms in `child_rooms` load `sprites_children`.
- `grid_draw` copies one grid cell: the low byte of `grid_style` picks the copy, and the high byte is the source band in `C`.
- `vram_read` copies `BC` bytes from VRAM at `HL` to `DE`.
- `vram_rev` copies `C` blocks from VRAM at `HL` to VRAM at `DE`, reversing the bits of each byte.
- `sprites_flip` copies `count` rows of `20h` and reverses each `10h`-byte half.
- `sprites_mirror` is the bit-reverse copy.
- `play_area_clear_a` fills `C0h` by `C0h` at (0, 0) with color 0. `A` is the page.
- `new_screen_edge` stores 0 in `came_by_door` (`D440h`) and rebuilds the screen.
- `new_screen_door` stores 1.
- With `b3_arrival` (`D8A4h`) set, a new screen on prison B3 takes a short path (`new_screen_b3`).
- `show_room` draws the frame, loads the map, and draws it on `vram_page`.
- `screen_map_pick` loads screen `B` when `gfx_id` is 0, and expands the `gfx_id` tile set otherwise.
- `actor_map_expand` expands one 37-byte record into `E500h`.
- `zone_change` takes the new pager in `A` and clears the play state before rebuilding.
- `screen_counts` holds one screen count per pager.
- `radar_picture_make` packs the 24 by 24 map into `E900h`.
- A cell below `81h` uses `lim0`, and any other cell uses `lim1`.
- The bit is set when the cell is at or above that limit.
- `page_pair_04_0c` pages bank `04` at `8000h`, bank `0C` at `6000h`, and bank `38` at `A000h`.
- `mines_show` shows the mines (`draw_mines`) while the mine detector is worn and otherwise puts the floor back over them (`clear_mines`). It does neither on prison B3, in room `29h`, or while Snake is lost in the forest (`forest_lost`, `D433h`).
- `set_colors` walks index and color-byte pairs at `HL` and ends on `FFh`.
- `rect` draws the four sides of a rectangle: `H` is X, `L` is Y, `D` is the width, `E` is the height, `C` is the color, and `A` is the page.
- `swap_bytes` exchanges `BC` bytes between `HL` and `DE`.
- `lookup_word_de` returns the word at `(DE + 2*A)` in `DE`.
- `flip_sat` tests bit 2 of `sat_color`. Clear selects `F600h`/`F400h` and R#5 = `E7h`. Set selects `F200h`/`F000h` and R#5 = `EFh`.
- Bit 0 of `pin.coord_l` clear calls `snake_body_box_far`. Set calls `ply_box_far`. Both page bank `07` and return through banks 1–3.
- `call_roadblock_hit` pages bank `0A` and calls `roadblock_hit` and `laser_fence_tick` before returning through banks 1–3.
- `text_box_top_09` calls `text_box_top` with banks 1–3 mapped and returns through bank `09`.
- `call_roadblock_load_0a` pages bank `0A` and calls `roadblock_load_0a`, then returns through banks 1–3 and bank `0F`.
- `weapon_put_back_07` calls `weapon_put_back` with banks 1–3 mapped and returns through bank `07`.
- `radar_tick_09` calls `radar_sweep_far` and `radar_pass_far` with banks 1–3 mapped, then returns through bank `09`.
- `upload_sprites_0a` calls `upload_sprites` and returns through banks 1–3 and bank `0A`.
- `pins_pager` clears the four pins at `pins` (`D7C0h`).
- The tower stairs use the list at `stair_pins`, and a record matches when its high nibble is `stair_step`. Any other pager looks up `zone_pins`.
- `draw_pins` copies each pin's rectangle to `C060h`, `E060h`, `C070h`, or `E070h`, then draws the pin.
- `load_step` stores a word from `step_words` at `step_add_y` (`CB06h`) when `dir` is below 3, and at `step_add_x` (`CB08h`) otherwise.
- `apply_steps` adds those words to `pos_y` and `pos_x`.
- `drift_off_screen` runs the edge handler for `water_current - 1`.
- `nudge_by_dir` tries `D` for dir 1 and 2, and `E` for dir 3 and 4.
- A free probe adds `E` to `pos_y` and `D` to `pos_x`.
- `step_done` reloads `gait_wait` (`CB15h`) from `step_by_gait` by `gait` and stores `step_pat[step_count]` at `step_frame` (`CB14h`).
- `scan_spans` pages bank `1E` and walks span records.
- A hit sets `player_state` to `act_span`.
- `classify_tile` stores 1 for tiles `90h`..`B3h` and 2 for `B8h`..`DBh`.
- `diving` (`CAAAh`) set increments that.
- `sink_step` pages bank `06` and walks 4-byte records.
- Bit 0 of the result sets `player_state` to `act_sink`.
- `sram_find` stores a slot id at `C38Ah` when `4010h` is `59h` and `4011h` is `5Ah`.
- Boot copies four routines to RAM: `sound_reset_src` to `C000h`, `irq_src` to `C200h`, `irq_status_src` to `C2A0h` and `sound_play_src` to `C340h`.
- `dispatch_handler` jumps through 29 words indexed by `player_state`.
- `crouch_keys` sets carry when trigger B is held and trigger A rises.
- `crouch_end` sets `player_state` to `act_stand_up` and `op_id` to 4.
- `act_span` is `span_tick`.
- `slide_enter` clears the actors at `CE00h` and sets `act_slide`, which `slide_tick` then advances.
- `crouch_crawl` is the third phase of `act_crouch`.
- `act_look` is `look_tick`.
- A direction bit adds or subtracts 1 from `home_cell0` (`CA70h`) or `home_cell1` (`CA71h`).
- `act_dying` is `die_tick`.
- `die_end` sets `act_death_wait` and stores `0090h` at `death_wait_left` (`CB63h`).
- `throw_aim` adds a dir pair to `pos_y` and `pos_x` for `equipped_weapon` 3 or `0Ah`.
- `shot_move` adds an actor's deltas when `shot_may_move` returns carry.
- `bit_mask` turns A into a byte index and a mask of `80h` rotated right by `A&7`.
- `set_story`, `set_pin`, and `set_taken` set that bit.
- `explosion_sound` compares `cell0` and `cell1` with the explosion's cell.
- `explosion_save_under` copies the `10h` square under an explosion onto the other page.
- `explosion_blit` draws the step frame with a transparent copy.
- `pos_log_fill` stores `pos_y`, `pos_x`, and `dir` at `pos_log` (`E080h`).
- `draw_follower_b` places the `follower_b` (`E248h`) pair the way `draw_follower_a` places `follower_a` (`E240h`).
- `shape_follower_c` issues YMMM from the `follower_c` (`DFD8h`) record.
- `pop_box_grow` grows the box at `pop_box` (`E270h`) by 4 and copies each open edge from the other page.
- `pop_box_shrink` wipes a strip when one of those counts hits 0.
- `gas_room_scan` walks the 3-byte records in `gas_rooms` and clears both pages when nothing matches.
- `gas_room_take` stores the record's low nibble at `gas_alert_only` (`CAC8h`) and arms the alert.
- `pins_touch` steps the four pins at `pins` (`D7C0h`).
- `item_count_add` adds a BCD byte to a 4-byte slot at `weapon_recs` (`D600h`).
- `box_open` saves a `60h` by `18h` rectangle and fills it with `99h`.
- `stub_jp2` jumps to `C340h`, and the stubs that jump to it load `A` first.
- `bgm_spotted` clears `song_due` before loading `8Ch`.
- The stubs after `stub_jp3` load `A` and jump back to it.
- `stub_jp4` is the fourth jump to `C340h`.
- `song_due_clear` stores 0 at `song_due`.
- `intro_pictures_load` clears page 1 and draws the line grid from `intro_cell_recs_1`.
- `picture_rows_put` copies `B` rows and adds `80h` to the destination each time.
- `unpack_08` pages bank `08` and unpacks the stream at `DE` into `HL`.
- `scan_ram` returns a slot whose page 2 at `8000h` is RAM. `mode_dispatch` increments `tick`.
- The byte at `game_mode` (`CA00h`) selects the handler, and the next byte is that handler's step.
- In handler 5, F2 through F5 on `func_edge` choose the step.
- Handler 7 uploads the sprites under pair `0D`, and `game_mode` (`CA00h`) below 3 returns through `attract_keys`, which reads the keys (`input_store_at` with `HL` = `title_keys`, `CA16h`).
- `text_box_close_as` stores `A` at `text_box_narrow` (`D8A8h`) and copies the saved block.
- `area_song_change` takes the routine of the next song in `HL`. A new one is kept in `song_due` and the old song fades out (`F4h`) unless `song_wait` (`CA18h`) runs already. The song that plays already only stops its fading (`F3h`).
- `alert_by_sensor` clears `song_due`, loads `A` with `8Eh`, and jumps to the `C340h` stub.
- `cell_byte` returns the `D900h` byte at `cell1`*16+`cell0`, and `area_song_pick` returns the routine of the song in `HL`.
- `use_weapon` uses `equipped_weapon`, index base 1, to pick one of 14 handlers for the slot at `shots` (`CB80h`), and `shot_step` picks one of 8 by the kind of a slot in flight.
- `edge_set` then changes `cell0` from `edge_id`.
- `slot_records_walk` walks the record list whose address is the word at `8000h`, and `text_step` runs one of five handlers from the byte after `text_open` (`E220h`).
- `upload_sat` sends the sprite tables to VRAM, the stubs from `snd_silence` through `bgm_unused_6e` load `A` and jump to `C340h`, and `actors_step` walks the 18h actors at `CE00h`.
- `actor_colors` unpacks the kind's pattern list into `DAA0h`, and `attack_run` is the second handler after `guard_attack`.
- `step_back` negates one dpos word from the move bit, and `naval_mine_color` fills 10h bytes of a pattern at `DAA0h`.
- `guard_shot_ahead` compares the sector of `aim_ang` (`CA5Dh`) with the one `look_sector` returns, and `column_sprites_hide` fills 20h bytes at `DC60h` with `E0h`.
- `black_color_talk_2` calls `black_color_talk_step` with `C` of 0, and a carry enters `alert_theme_arm` at the kind lookup.
- `night_sight_steps` jumps to the word for the actor's cell.
- `night_sight_roam` calls `night_sight_steps`, and `pettrovich_floor_draw` runs when the pager is `13h` and the screen is `5`.
- `pettrovich_body_draw` passes a position minus `10h` to `tiles_blit`, and `petro_over` is the last state of the screen-5 table at the end of bank 5.
- Bank 6 is at `A000h`.
- `heli_stinger_hit` matches the `bosses` (`D800h`) slot, and `flag_ret` is the last named handler of the flag dispatch.
- `screen_init` sets screen 5, and `guard_reel_tick` is the last routine in the bank.
- From `B65Bh` on, bank 6 is data (`walk_speeds`, `turn_order_of`, the pin lists, `water_currents`, `belt_list`, `eye_frames`; the last bytes are `tail_bfd2`).
- `disk_msgs` at `ADD7h` holds seven `list_lmmm` lists that `disk_err_handler` picks by `C`.
- `title_draw` copies the opening picture in bank `0E`, and `actors_alert` steps the actors at `CE00h`.
- `actor_alert` masks the actor kind, and `card7_missed_give` is the last routine before `song_29_tail` at `BF93h`, a copy of the end of song `29h` in bank `11h` that nothing plays.
- `save_menu_open` draws the save menu in bank `0C`, and `radar_picture_send` sends a picture of crowded rooms for the radar.
- `mannequins_draw` puts up the mannequins of 4F screen `06h`, and `walker_step_frame` is the last routine before the records at `7FD4h`.
- `landing_run` in bank `0B` dispatches the eight steps selected by `landing_step` (`CB48h`), and `use_grenade` marks slot kind 3 when `throw_ready` (`CB5Ch`) was set.
- `throw_start` stores a `shots` (`CB80h`) kind when `explosions` (`DF80h`) is clear, and `brooch_tick` counts `brooch_wait` (`CA8Ah`) down while `busy` is clear.
- `hud_equip_blank_0b` loads `HL` with the panel position (`D8h`, `A4h`) and jumps to `hud_slot_blank_0b`, and `snake_sits` stores 4 at `op_id`.
- `natasha_sits_keep` copies the 10h square at (68h, 37h), and `holly_scene_leaves` stores 3 at `follower_c`'s `dir`.
- `holly_scene_gone` clears `follower_c`'s `shown` while its `pos_x` is below `0Ah`, and `codec_find_answer` clears `codec_hit` (`CA9Ch`) and jumps to `codec_slot_answer` when the `codec_slots` (`D7A0h`) scan hits.
- `codec_slot_find` searches `codec_slots` (`D7A0h`) for `freq_frac` (`D790h`), and `lift_signs` draws the floor signs over the two elevators of the Zanzibar Building.
- `lift_sign_draw` copies the 1 by 4 grid, and `ground_explosion` walks the eight explosions at `explosions` (`DF80h`).
- `ground_pin` walks the four pins at `pins` (`D7C0h`), and `bag_follow` returns when `phase` is set.
- `ending_tick` is mode 7, the ending: see "The ending" below.
- The fade engine at `9371h`–`9506h` keeps a 31h-byte palette at `E900h` (16 records of index, `R<<4|B`, `G`, then `FFh`).
- `fade_mode` (`CADAh`) is the mode (1 `fade_out_begin`/`fade_out_step` to black, 2 `fade_in_begin`/`fade_in_step` up to the palette at `DE`, 3 `fade_white_begin`/`fade_white_step` to 7,7,7), `fade_wait` (`CADBh`) is the delay counter, and the `fade_*_done` routines clear `fade_mode` (`CADAh`).
- `ending_pal_heli` runs on into bank `0E` at `A000h`.

Pair `2E`/`2F` is `banks/bank_2e_2f.asm` at `8000h` / `A000h` (`page_pair_2e`; bank `2F` alone is `page_a000_2f`). Everything in it is read by fixed address from banks 1–3, `meter_draw_a` in bank 0, and the map draw: tile lists with color sets for `draw_a0` (`8037h`), `draw_e0` (`86A1h`), `draw_60` (`9EB2h`), and `draw_00` (`AAE7h`, bank `2F`); grids of one tile byte per cell (`grid_copy` takes B rows by C columns, so a grid is B*C bytes); the two ten-word tables `meter_draw_a` indexes (`meter_grids_top`: 1 by 6 grids, `meter_grids_bottom`: 1 by 2 grids); `digit_glyph_words` (`96ABh`, ten words `digit_word` returns, followed immediately by the `unpack` stream `truck_map_stream` for the map at `DD00h`); the dialogue-font sheets `glyphs_text` (tiles `00h`–`75h`: blank, digits, A–Z, hiragana), `glyphs_katakana` (tiles `80h`–`D3h`, katakana) and `glyphs_punctuation` (tiles `E0h`–`EDh`, punctuation), which `glyph_rows` draws as 1bpp 8-byte glyphs (`76h`, `54h`, and `0Eh` of them); the header stream `sprites_blast`; and in bank `2F` the streams `sprites_lighter_flame` and `sprites_spray_flame` with the `sprite_copy` list `spray_flame_mirrors` that `big_boss_flame_load` walks. 24 zero bytes at `94C5h` (`unrefd_94c5`) and the last 210 bytes of bank `2F` (`tail_bf2e`) are not reached. The 270 bytes before that tail are `title_cells`, the grid of the title.

Pair `34`/`35` is `banks/bank_34_35.asm` at `8000h` / `A000h` (`page_pair_34`; bank `35` alone is `page_a000_35`). Bank `34` opens with the `draw_list` color-set table `color_sets_letters`; its six tile lists (`intro_pictures_load`, `intro_letters_load`, `start_letters_load`, `word_letters_load`, `ending_letters_load` in banks 1–3) point at tile data that runs on through bank `35` to `BBC9h`. Three `cell_recs_draw` lists follow the color sets: 6-byte records of Y, X, row count, column count and a cell stream (`cells_unpack` expands it: below `F7h` a cell code, `F7h`–`FEh` a run of that count less `F6h`, `FFh` ends it). `sprites_intro` is the VRAM stream `intro_pictures_load` unpacks to `F800h`. The last 516 bytes are the glyph lists bank `0D` shows one glyph at a time: `credit_job_put` reads a glyph code and an X step (the step `FFh` ends the list), `credit_name_put` reads two glyph codes and an optional step with bit 7 set (`FFh` ends). Every byte is reached from a table, up to 5 bytes of `FFh` padding.

Pair `39`/`3A` is `banks/bank_39_3a.asm` at `8000h` / `A000h` (`page_pair_39`; bank `3A` alone is `page_a000_3a`). `cars_load` (bank 7) copies the ten elevators at `8000h` to `cars` (`DC80h`), `elev_shaft_lines` and `lift_sign_cells` read `8050h` and `8080h`, and `metal_gear_picture_show` copies 168 rows of 64 bytes from `8098h` to VRAM, so the raw 4bpp picture runs from `8098h` through bank `3A` to `AA97h`. `AA98h` holds 85 strips of 18 cell codes that `staff_row_next` (bank `0D`) steps through with `staff_row_draw`; `staff_row_last` tests for the `FFh` that ends them at `B092h`. `ending_glyphs_load` draws the 38 1bpp glyphs at `B093h`; `petro_fight_sprites_load` unpacks the stream at `B1C3h` to `FA00h` and walks the `sprite_copy` list after it; `start_emblem_load` draws the tile list at `B58Bh` with the color sets at `B567h`. A 7-byte tail and a 76-byte VRAM stream after the tiles are not read by any traced code, then `FFh` to the end.

Pair `3C`/`3D` is `banks/bank_3c_3d.asm` at `8000h` / `A000h` (`page_pair_3c`). `prologue_load` and `snake_face_load` in banks 1–3 read all of it: three 256-glyph 1bpp sheets at `8000h`, `8800h` and `9000h` and a 139-glyph one at `9800h` (`glyph_run`, color `0Fh`, Y `0`, `40h`, `80h`, `C0h`), 112 rows of 44 bytes of raw 4bpp from `9C58h` (`snake_face_rows`), and the packed stream at `AF99h`, which `unpack` expands to 7680 bytes at `D000h` before `unpack_rows` copies 80h rows of 40h bytes to VRAM at `3840h`. The stream ends at `BC60h`, then `FFh` to the end.

Pair `30`/`31` is `banks/bank_30_31.asm` at `8000h` (`page_pair_30`) and is the event database. `8000h` holds twelve words: `codec_answers` (`slot_records_walk`, one trigger list `answers_*` for each of eight contacts), the lists of the talks that start by themselves (`call_*`, run by `calls_find` and `boss_call_start`), `place_calls` (the calls by place), `marked_scripts` (`script_mark_find`, 36 words) and `text_snake_calling`. A trigger-list record is a header byte (low nibble N, bit 7), N story flags (`banks/story.inc`) that all have to be set, with bit 7 two more bytes (pager and screen, or a gfx_id marker of at least `14h` and the gfx_id), an action byte and a word. Action `0` stores the word at `codec_script` (`D7B7h`) (a script), action `1` points at a roll table (`rec_roll`: a count, that many script words, that many thresholds, and a draw below `64h`). A record that starts with `FEh` (frames to wait, `0`, script word) is the next line of the same talk, and `FFh` ends the list. `take_rec` keeps the position in `codec_rec` (`D7B9h`); `codec_list_resume` steps to the next record with `codec_list_step`. Every script starts after an `FBh` byte; `FBh` also appears inside the scripts, so an entry point is only known to end at the next one.

Pair `32`/`33` is `banks/bank_32_33.asm` at `8000h` (`page_pair_32`; `page_8000_32` in bank 09) and holds texts. `8000h` has six words read from banks 1–3: `scene_texts` (`list_kind2`, by D: the texts around the bosses), `child_texts` (`touch_text_open`, by `guard.route`, and `0Fh` for the pigeon), `speaker_names` (`blit_speaker`), `pickup_obtained` and `pickup_no_use`, and `pickup_names`. `800Ch`–`8040h` are 27 words, one list `*_lines` for each part of a scene in which somebody talks. A record is a text word and the frames to wait before the next line. `FFh` there marks the last line, and one more byte says how long the scene waits after it. Bank 09 (`scene_talk_run`) goes through a list with `scene_line`. `8042h` holds `epilogue_texts` (by `epilogue_text_id`), the titles of the two menus and their captions. Texts here use the box grammar of the text engine (`fill_text_box`, `text_letter` in bank 01): an optional type byte below 4 (2 fast, 3 slow, none medium), glyph tile ids (`00h` blank, `01h`–`0Ah` digits, `0Bh`–`24h` A–Z, `25h`–`75h` hiragana, `80h`–`D3h` katakana, punctuation at `E0h`–`E9h` and `EBh`; `banks/font.inc` turns those into `text "..."`). The 128 kanji at `glyphs_kanji` are in that same `text` macro. The box controls are `newline`, `wait_key`, `wait_type`, `end_delay` and `end_key`; `76h`–`7Fh` and `D4h`–`DFh` draw dictionary string 0–15h from `speaker_names`. Names that no script selects are in `docs/UNUSED.md`. Pair `30`/`31` trigger lists can also point into this pair (`call_opening`, with `text_opening_01` to `12`). Bank `33h` from `BE5Fh` repeats the glyph lists of bank `35h` byte for byte (bank `31h` from `BEBEh` too), which `credit_job_put` and `credit_name_put` read from bank `35h`.

Bank `36` is `banks/bank_36.asm` at `A000h` (`page_a000_36`). It is `draw_list` data: three tile lists (`BF21h` and `BF8Bh` through `draw_40` and `draw_60` in `ending_pictures_load`, `BFCDh` through `msx_logo_tiles_load`), all with the color sets at `BEA0h`. The tile data fills `A000h`–`BB49h`, interrupted only by the VRAM stream at `A188h` (header `00h`, `F820h`; `ending_sprites_load`). `BB4Ah` and `BC95h` are `unpack` streams that expand into the `E900h` cell lists `ending_heli_draw` (11 by 16) and `msx_logo_draw` (5 by 12) draw with `grid_lmmm2_other_80` and `grid_copy`, and `BBD5h` is a raw 12 by 16 cell list `sunset_draw` draws. The slide texts from `BCE1h` on are lists of 3-byte records (two cell codes and an X step): `cast_name_type` draws one every 8 frames through `cast_letter_draw` and ends at a step of `FFh`. `cast_names` picks the list by `D706h`; `BE19h` is the second line of slide 7.

Triplet `20–22` and the pairs `26`, `28`, `2A`, and `2C` are the `draw_list` data (`banks/bank_20_21_22.asm`, `bank_26_27.asm`, `bank_28_29.asm`, `bank_2a_2b.asm`, `bank_2c_2d.asm`). Bank `20` stays at `6000h` for every `gfx20_map` byte, so `slot_heads` (`6000h`, one word per `pager_index`) and `record_heads` (`6E4Dh`) are the same everywhere; the other addresses name `21`/`22` for map 0 and the pair for the other maps. A slot head is a color-set table pointer and eight tile-list pointers; `tile_slots_draw` draws slots 0 and 1 at VRAM `00xxh`, 2 and 3 at `20xxh`, 4 and 5 at `40xxh`, and 6 and 7 at `60xxh`. A record list is 6-byte records of a `gfx20_pager` index, a color-set table, a tile list, and a VRAM base byte for `tile_record_place`; `FFh` ends it, and `tile_record_load` pages that index before it draws. A tile list is 5-byte records of flags (bit 7 three bitplanes, bit 6 two, low 6 bits the tile count), a color-set index, a cell (low 5 bits the column, high 3 the row), and a tile pointer, ended by `FFh`. A color-set table is words pointing at 1, 2, or 4 bytes of color nibbles (two per byte) that `draw_list` copies to `E800h`. Tiles are 8, 16, or 24 bytes each (`expand_1bpp`, `expand_2bpp`, `expand_3bpp`). From the tables the lists and tiles tile their banks exactly, with a few tiles shared at different counts and a few tile lists that share a tail; what no table reaches stays `unrefd_XXXX`. Pair `28` also holds the VRAM streams for `unpack_vram_hdr` (a header of page byte and VRAM word, then `00h` end, below `80h` runs of count and value, above `80h` copies of the low 7 bits, `80h` a new header): `sprites_flames`, `sprites_glider`, `gas_plume_streams` (four streams `gas_plume_load` picks with `CA61h - 1`), and the headerless `sprites_boss_burst` and `sprites_heli_debris` that `boss_burst_load` and `heli_debris_load` send to `FE00h` and `FA00h`. Pair `2A` holds `sprites_grey_fox_talk`. Pair `2C` also holds the codec portraits (see "Codec portraits"), and the last 110 bytes of each A000h bank from `27` to `2F` are one repeated block of words that no table reaches.

`pos_y` (`CB03h`) and `pos_x` (`CB05h`) are the two axes of one position. `load_pos` returns them in E and D. `clamp_pos_y` forces `pos_y` into `11h`..`BFh` and `clamp_pos_x` forces `pos_x` into `09h`..`B7h` (each span is `0AEh`). `pos_y` is vertical and `pos_x` is horizontal. Up (`dir` 1) decreases `pos_y` and down increases it. Left (`dir` 3) decreases `pos_x` and right increases it. Leaving a screen through the low end of an axis wraps to the high end of the next screen, and the other way around. `cell0` increases up and `cell1` increases right. `player_state` (`CB00h`) selects an entry in `player_states`. Value `2` is `act_crouch` and value `3` is `act_punch` (`banks/state.inc`). Value `1Bh` is `act_death` and `1Ch` is `act_death_wait`. `life_lose_2` enters `1Bh` when `player_health` stays 0 after `call_heal_auto`, `pit_move` when `pos_x` falls below `10h`, and `swamp_tick` when its `expose` (`CB29h`) countdown hits 0. Each plays song `8Dh` (`bgm_death`). `death_begin` hides the sprite at `DC10h`, stores `012Ch` at `death_wait_left` (`CB63h`), and advances to `1Ch`. `bar_tick`, `sink_tick`, `hole_tick`, and `die_end` store `1Ch` directly, each with its own `death_wait_left` (`CB63h`) count. `death_wait` holds while that count is nonzero, then clears `play_on` (`CA40h`) and plays song `01h` (eight empty streams at priority `FFh`). Mode 5 advances when `play_on` (`CA40h`) is clear, into mode 6. `open_tiles` is that menu: CONTINUE reopens the room, the middle row (SAVE, tile `F0h`, LOAD) enters the save menu, and END returns to mode 0. `0` and `1` are the two handlers `state_restore` restores: the handgun, the submachine gun, and the remote missile select `1`, and the stinger restores `act_stinger`. Anything else selects `0`. Weapon ids are in `banks/weapon.inc`. Equipment ids are in `banks/equip.inc`, from the captions in `equip_captions`.

`screen_id` (`CA4Bh`) is the middle byte of a 3-byte location key, `(pager_index, screen_id, player_state)`, matched by `expose_match`. `dir` (`CB0Eh`) is 1..4: up, down, left, right (toward low `pos_y`, high `pos_y`, low `pos_x`, high `pos_x`). `edge_id` (`CA41h`) stores that same code when the edge is crossed, or 0.

- `pos_y_frac` (`CB02h`) and `pos_x_frac` (`CB04h`) are the low bytes of those positions; `pos_y` and `pos_x` are the high bytes.
- `add_pos_y` and `add_pos_x` add `DE` into the 16-bit word.
- `idx0` (`CA4Ch`) and `idx1` (`CA4Dh`) are indexes into `zone_tile_limits` (bank `38`), 8 bytes for each `pager_index`.
- `room_tile_sets` pages bank `38` and fills them from the two nibbles of the byte `gfx_id` selects in `room_tile_set_pairs` (high nibble in `idx0`).
- `stopped` (`CB0Fh`) is set when Snake makes no way this frame: no arrow is held, or something stopped the step.
- `hold` (`CB16h`) makes the step and handler paths return.
- `phase` (`CA5Fh`) is the alarm.
- 0 is patrol.
- A noise (`noise_tick`) sends the soldier on that cell to state `0Ah` and leaves phase alone; the mark from `sfx_notice` is this level.
- 1 is the search `search_begin` stores once phase 2 has run its course.
- `search_tick` and `hunter_gone` run only then, and a noise during it uses state 6.
- 2 (`phase_alert`) is a sighting: `guard_sight`'s ray calls `raise_alert`, which plays song `8Ch`, retags the other soldiers through `actors_alert`, and stores 2.
- A sonar catch and an infrared-beam hit call `alert_by_sensor` instead. That plays song `8Eh` and enters `alert_tail`, which stores the same phase.
- `guard_sight` does not retest once phase is 2 or more, and `alert_song` plays `bgm_alert` (the prison theme from pager `11h`).
- `alert_tick` can step 2 down to 1.
- 3 (`phase_lock`) is an alert that never dies down by itself. `raise_alert` stores it in these places, and `alert_lasts_4f06` stores it on 4F screen `06h` when Snake walks in with an alert already on:
  - Zanzibar rear screens `09h` and `0Ch`, Tower rear screen `15h`, Tower floor 1 screen `02h`
  - Zanzibar 1F screen `16h`, 3F screens `00h`, `05h`, `0Ch` and `10h`, 4F screen `06h`
  - rooms `02h`, `0Dh`, `18h`, `2Eh`, `31h` and `32h`
- `alert_tick` leaves 3 alone.
- `alert_end` and `alert_off_quiet` clear it.
- An alert has a quota. `alert_quota_set` sets `alert_quota` (`D427h`) from the rank plus the guards on the screen. `alert_guards` (`D426h`) counts the ones used, and no more come once it reaches the quota. One who only leaves the screen is given back. `alert_guard_down` counts the lost ones in `alert_losses` (`D425h`), and at the quota the alert steps down to the search.
- New guards come in where Snake did: `entry_pos` (`D418h`) and `entry_dir` (`D41Eh`) on a map screen, `room_entry_pos` (`D447h`) in a room. If the door he used is shut (`entry_door`, `D44Ah`), none come in there, and a search ends. In an alert a closed elevator (`elev_shut`, `D456h`) stops them the same way. Guards who were after him inside the truck come out at `truck_exit_pos` (`D452h`).
- The search lasts `search_left` (`D42Bh`), `78h` to `C8h` by rank. It ends early when Snake is two cells from `search_cell` (`D428h`).
- `gas_alert_only` (`CAC8h`) is the room mark `gas_room_start` stores from `gas_rooms`. It is not this phase.
- A soldier sees one 45-degree wedge.
- `aim_angle` stores `aim_ang` (`CA5Dh`) from the actor to the player, 0 right, `40h` down, `80h` left, `C0h` up, and `aim_sector` folds that into eight sectors.
- `look_sector` reads `guard_sectors` by the frame.
- In `phase` 1 a guard walks at 2.75 pixels a step (`walk_speed_search`) and in 2 and 3 at 3.5 (`walk_speed_alert`).
- In `phase` 1 and 2 an alert is over as soon as Snake is on one of four screens (`alert_end_screens`): Zanzibar 4F `05h`, the Zanzibar rear `08h`, the Tower rear `0Bh`, and Tower floor 10 `07h`.
- Walking frames look straight ahead: bits 2..1 are 0 up, 1 down, 2 left, 3 right (`guard_walk` stores that times 2), and those select sectors 6, 2, 4, and 0.
- The standing frames `8`..`0Fh` select the diagonal to either side of that facing.
- The player must share the soldier's cell.
- `step_ray` then walks from his `pos_x` and `pos_y`-`10h` toward the player until the point is in the box around him (24px above `pos_y`, 12px across `pos_x`), a tile is blocked, or a coordinate reaches `C0h`.
- A soldier has no shorter range.
- `hidden` skips the ray unless `in_truck` is `0Dh`.
- A cardboard box within `30h` on both axes sets his state to `25h` instead of alerting.
- Outside that square, and for the bucket, a sighting alerts only while `stopped` is clear.
- `radar_draw` draws the frame on phase 0 when `frame_done` is 0, and refreshes both VRAM pages. Any other phase refreshes the other page and fills a `38h` square of `FFh` there, at (`C4h`, `17h`).
- `radar_blank` paints that square color `EEh` on the page that is not `vram_page`.
- `flip_page` clears the sprites, flips `vram_page`, and shows that page.
- `show_page` takes the page in `A`: bit 5 of R#2 and bit 4 of R#4 follow it.
- `redraw` turns the display off, clears the sprites, rebuilds the screen, and turns the display back on.
- `idx0` is saved across it.
- `gfx_id` 0 loads the map for `screen_id`.
- `guard_counts_clear` sets `spawn_left` and `phase_wait` to 2 and clears `scan_empty`.
- `spawn_left` is counted down before a spawn.
- `phase_wait` is counted down while `phase` is 1, and hitting 0 clears `phase`.
- `scan_empty` is set when the phase-2 actor scan retags nothing.
- `radar_finish` copies a column from `vram_page` onto the other page when phase is 0, using `ymmm` (command `E0h`) at X `C2h`, Y `16h`, height `3Ch`. Any other phase draws the frame and refreshes the other page.
- `radar_sweep_far` steps a 2-pixel column across that frame when `phase` is 0, `equipped_item` is not 2, and `split_on` (`CA1Ch`) is 0.
- Y is `17h`, the height is `3Ch`, and X starts at `C3h` and steps by 2.
- The column is copied from the other page onto `vram_page`.
- `actor_sprites_load` unpacks the graphics for `pager_index` and `screen_id`.
- The list at `6000h` is pairs of screen id and stream index, ended by `FFh`. No match uses stream 1, unpacked to `FA00h`.

- `vram_page` (`CA42h`) is the DY high byte of `hmmv` (command `C0h`).
- `lmmm` (command `90h`) copies a rectangle; `add_de_a` adds `A` to `DE`.
- `hline` and `vline` are axis-aligned `LINE` commands (`70h`): `H` is X, `L` is Y, `A` is the Y page, `B` is the pixel count, and `C` is the color.
- `radar_frame_draw` uses them to draw a `3Ah` by `3Ah` grid in color `0Dh` on the other `vram_page`, from X `C3h` and Y `16h`.
- `radar_show` draws the nine rooms on that interior and then the frame. It returns instead when `pager_index` is `12h`, `screen_id` is 8, and `b3_arrival` is set.
- `phase` 0 also draws the interior lines, `13h` apart.
- `life_bar_draw` clears a 3-pixel bar at (`10h`, `CBh`) to color 0, width `player_health_max`, then paints `player_health` with byte `AAh`.
- `oxygen_gauge_draw` draws `player_oxygen` (`CAC5h`) the same way at (`88h`, `CBh`), to width `player_oxygen_max` (`CAC4h`).
- The oxygen tank sets that width to `40h` and doubles the level; while `tile_kind` is at least 2 the level drops by 2, and at 0 `life_lose_2` runs.
- `gas_gauge_draw` draws the `gas_left_max` (`CA54h`) meter in that same slot.
- `phase` 0 stops there.
- `tile_blit` is an 8 by 8 transparent copy from the tile sheet on page 3 onto `vram_page`. `A` is the tile, and `DE` is the destination.
- `grid_copy` copies a grid of those 8 by 8 tiles from page 2, source Y band `C0h`, with command `D0h`. `B` is the row count and `C` the column count.
- `tile_hmmm3` copies one of those cells from page 3: its `B` is the destination page, and bits 1-0 of its `C`, shifted to bits 7-6, are added to the source Y. `tile_hmmm2` is the same copy from page 2.
- `tile_lmmm3` is that cell as a transparent `lmmm` from page 3, and `tile_lmmm2` is the same copy from page 2.
- `hmmm_page3`, `hmmm_page2`, `hmmm_to_other`, and `hmmm_from_other` set the HMMM page bits and jump to `hmmm`.
- `tile_y0` turns tile `A` into pixels with source Y base 0, and `tile_y_c0` uses base `C0h`.
- `hmmm8_page2` and `hmmm8_page3` copy one 8 by 8 at that base onto the other page.
- `lmmm8_page3` is the transparent copy from page 3 onto `vram_page`.
- `list_lmmm` walks X, Y, then tile ids, ended by `FFh`, and `FEh` starts a new position.
- `list_blit` walks tile ids at the destination in `DE`.
- `glyph_run` expands `B` 1bpp glyphs, color nibble in `C`, and copies each 8 by 8 with address bit 16 set.
- `page_in_b` returns `vram_page` in `B` for that destination page.
- `other_in_b` returns the other page.
- `clear_page` issues `hmmv` in color 0 across 256 by 256 at DX 0, DY low 0. `D` is DY high.
- `zone_tiles_restore` clears an 8 by 8 at (0, `E0h`) on page 2 and draws the `record_heads` records whose last byte is 3.
- `car_phase` nonzero jumps to `elevator_tiles_load` instead.
- Pager `0Ah` with screen `1Bh` clears page 2 and draws every record.
- `vram_write` copies `BC` bytes from `HL` to VRAM at `DE`; bit 0 of `A` is address bit 16.
- `screen_off` blanks the display and disables sprites.
- `screen_on` brings both back.
- `unpack` expands the stream at `DE` into `HL`: a control byte of 0 ends it, bit 7 clear repeats the next byte, and bit 7 set copies the following bytes.
- `unpack_vram` sends that stream to VRAM. A control byte of `80h` is a new page byte and VRAM address, and bit 0 of `C` reverses each data byte.
- `vram_addr_w` and `vram_addr_r` set that address; bit 0 of `A` is address bit 16.
- `RG1SAV` and `RG8SAV` are the BIOS copies of VDP registers 1 and 8, and these routines leave the copies unchanged.
- Writers store 0 or flip bit 0.
- `gfx_id` (`CA76h`) indexes `gfx_streams` and `room_tile_set_pairs`; a packed load keeps the low 6 bits, and the checkpoint saves it beside `pager_index`.
- `cell0` (`CA50h`) and `cell1` (`CA51h`) are a small coordinate pair.
- `actor_cell` matches them to `actor.cell0`/`actor.cell1`.
- `explosion_sound` plays `sfx_explosion` when both cells match, and `sfx_explosion_2` when each differs by less than 2.
- `busy` (`CB3Ch`) is a 0/1 flag.
- Handler dispatch returns when it is set, and one path turns on `step_frame` (`CB14h`) when it is set.

`song_due` (`CA19h`) points at an `ld a,imm` / `jp sound_play_ram` stub. `area_song_change` stores a new one and fades the old song out (`F4h`), or stops the fading (`F3h`) when the pointer is unchanged. `in_truck` (`CA65h`) is the hotspot byte stored when `pos_y` is within 8 and `pos_x` within 16; callers branch when it is nonzero. `lim0` (`CA4Eh`) and `lim1` (`CA4Fh`) are the two compare bytes `apply_idx` writes: bytes below `81h` use `lim0`, and the rest use `lim1`. `map_blocked` uses that split on the tile at `HL` and returns carry when the tile is at or above the limit. `map_addr` turns those pixels into an address: `H>>3` is the column, `L>>3` is the row, stride 24, base `DD00h` or `E500h`. `load_map` fills the `DD00h` map, 24 by 24, from 36 tile ids. `B` is the screen index. `room_screen_expand` does that from the `gfx_id` tile set: the 36 ids are at `E780h + B*36`. `doors_redraw` reloads the 8 slots at `D500h` for this screen and then steps each one. `split_on` (`CA1Ch`) nonzero reloads them and returns without stepping. A slot is `10h` bytes, and byte 0 clear means empty. `tile_ptr` is the base of the 16-byte tiles. `draw_map` draws that map from (0, 0), one 8 by 8 `hmmm` (command `D0h`) per cell, from page 2 onto the other `vram_page`. `draw_map_page` draws it onto `vram_page`.

The radar is the nine screens around Snake, north up. `cell0` increases up and `cell1` increases right, and the center cell is his. `radar_show` calls `radar_rooms` (`6EC8h`), which draws on the page that is not `vram_page`. It starts with `fill_radar`, an HMMV of color `EEh` across `38h` by `38h` at (`C4h`, `17h`). That is the wall color, so a missing neighbor has no floor. The `D900h` grid has stride 16 and the walk starts one cell north and one cell west of Snake, index `cell0`*16+`cell1`. A byte at or above the limit is left as the fill. Pager 0 keeps a screen id below `0Ah`, so its north row stays blank. `zone_tower_exterior` keeps an id below 3. Every other floor takes a byte below `80h`. `in_duct` (`CA64h`), `car_phase`, or `radar_jam_room` (`CAA9h`) set leaves the fill. A room change leaves `radar_count` alone. `flip_page` is what shows the new nine after the sweep has stopped.

Each room picture is the 24 by 24 walk map packed by `radar_picture_make` into an 18 by 18 1bpp block, `29h` bytes. A set bit is a wall, the same test as `map_blocked`. Each 4 cells become 3 through the masks `80h`, `60h`, `10h`, `08h`, `06h`, and `01h`, and the middle pair is OR'd, so a wall in either cell shows. Each 4 rows become 3, and the middle pair is AND'd, so a one-cell horizontal wall on a merged row drops. The loop runs 24 times and the copy keeps the first `29h` bytes. `radar_pictures_load` stores those pictures in the RAM slot at `C386h`, mapped at `8000h`. Floors `0Bh`–`10h` are one run, and `radar_tower_rooms` is each floor's start (`00h`, `09h`, `12h`, `19h`, `1Fh`, `24h`). `zone_open` packs only when the pager it was given is outside that range, so a move between tower floors keeps the run. `radar_pictures_room` packs a `gfx_id` room at `8C00h`. `radar_base` holds whichever base `blit_room` reads. `expand_bits` turns a set bit into nibble `0Eh` and a clear bit into `0Fh`, and the 18 by 18 block is an LMMM onto the cell. `radar_origin` (`6E05h`) is the nine top-lefts, low byte Y and high byte X, 19 pixels apart: `C417h`, `D717h`, `EA17h`, `C42Ah`, `D72Ah`, `EA2Ah`, `C43Dh`, `D73Dh`, `EA3Dh`. On screen that is X 196, 215, 234 and Y 23, 42, 61.

`radar_frame_draw` draws the grid in color `0Dh`. The outer box is from (`C3h`, `16h`), `3Ah` by `3Ah`. `phase` 0 also draws the interior lines, `13h` apart. An alert stops the sweep and the dot pass, leaves those lines out, and `blink_corners` paints the brackets. `blink_phase` 0 paints the northwest pair and `blink_phase` 2 paints the southeast pair. Phase 1 uses `CCh` and any other phase uses `AAh`. A blink that does not match that bracket uses `FFh`. `radar_reset` stores `0800h` at `blink_phase`, so the wait starts at 8 and the phase starts at 0, then paints the `EEh` square on `vram_page`.

`open_room` stores `1Ch` at `dot_wait` and 5 at `radar_count`, and sets `frame_done`. `radar_pointer_show` and `landing_end_debug` clear `frame_done`. While it is set the radar stays off. `radar_back` stores 5 again, and `radar_sweep_start` clears `sweep_dir` and `sweep_col` and reloads `dot_wait`. The binoculars skip the update. `sweep_step` runs before the actors move. Once `dot_wait` hits 0 it sets `dot_clear`, and the dots are erased at the old positions. `radar_pass` then plots them at the new ones. `sweep_copy` copies a 2-pixel column from the other page onto `vram_page` while `radar_count` is at least 1. X is `sweep_col`*2+`C3h`. `sweep_col` runs 0 through `1Ch`, and `sweep_dir` is 0 going right and 1 going left. A restart while the count is at least 2 decrements it and plays `sfx_radar` (song `08h`). The line in color `0Ch` is the cursor on those passes. Count 0 stops the column, and the dots continue. Mines are drawn on both pages. `stage_mines` draws them on the hidden page only, while `mine_dots_staged` (`D4E5h`) is set. `mines_show` calls `draw_mines` when the detector is equipped and `clear_mines` otherwise. `erase_mine` is one `CC80h` slot. Byte 0 of `1` or `4` is a mine, and the cell has to sit inside the nine screens. `mine_gate` stops the walkers while `radar_jam_room` (`CAA9h`) is set. `mine_carry` allows them on `zone_prison_b3`, or when `rec_detector` (`D654h`) is set and either `gfx_id` is `29h` or the detector is equipped.

A dot is `pset` (`4840h`, command `50h`). The actor's `cell0` and `cell1` each have to differ from Snake's by at most 1. `pos_radar` turns a position into a pixel inside the 18-pixel room. Bits 7–5 are the metatile, 3 pixels each. The low 5 bits pick the pixel: 0–7 the left, 8–23 the center, 24–31 the right, so the playable range lands on pixels 1–17. `plot_snake` uses the center cell `D72Ah`. State `11h` returns. `in_truck` keeps `radar_y` and `radar_x`, the point `truck_enter` stored outside the truck. The dot is color `0Ah`, only while bit 2 of `tick` is set, and `edge_id` leaves it off. `plot_near` walks the `CE00h` actors, 24 slots, or 20 while `in_truck` is set. `kind_pigeon_shadow`, `kind_trash_bag`, and `kind_naval_mine` are skipped, and `kind_guard_4f02` is skipped while `natasha_away` (`D441h`) is set. On the zone map `guard.place` must be 0. In a `gfx_id` room it must be 1, and `kind_guard_4f08` is left out except in room `18h`. `plot_bosses` walks three `bosses` (`D800h`) slots, or the one at `bosses+060h` (`D860h`) when `gfx_id` is set. `boss_night_sight` is skipped while `dbg_unseen` (`CA3Ch`) is clear. `boss_predator` is skipped while `predator.unseen` is set. `boss_heli` below state 4, and `boss_metal_gear`, are three vertical strokes of 5 pixels in color 7. `boss_metal_gear` uses a shifted position. `plot_one` draws one actor. A `bosses` (`D800h`) slot whose pixel falls past one room is pulled back by `19h`. `boss_heli` in state 3 or more loses one metatile on both axes first. A pixel whose Y lands below `16h` is left off. `boss_black_color` below state 3 is red. `boss_red_blaster` at state 9 or above is left off, and every lower state is white. `kind_camera` blinks with bit 2 of `tick`. Anything else is white. `dot_clear` copies the floor back from the other page, 2 by 1 for a dot and 4 by 5 for the strokes. `plot_fixed` draws a white dot in the east cell when `cell1` is 7. Room `26h` uses pixel `F334h` (Holly) unless `story_holly_free` or `story_holly_rescued` is set. Room `2Ah` uses `EC34h` (Pettrovich) unless `story_petro_met` is set.

Rooms full of figures show on the radar as if the figures were guards. `radar_figures` picks a small ready picture for each of the nine screens: rows of dots for the two rooms on Zanzibar 1F (screens `08h` and `0Dh`), solid white blocks for the crowds on 4F. Screen `06h` on 4F gets a dot for each mannequin instead (`mannequins_draw`), so the three live guards there do not stand out.

`colors_menu`, set from `open_room` through `menu_colors`, is the palette those dots use. Index 7 is `077h`/`007h` (white), `0Ah` is `070h`/`000h` (red), `0Ch` is `050h`/`003h` (the sweep), `0Dh` is `002h`/`004h` (the grid), `0Eh` is `001h`/`002h` (the wall), and `0Fh` and 0 are black.

`sprite_color` (`DA00h`) is 32 slots of 16 color bytes, and `sprite_attr` (`DC00h`) follows it. `sprite_attr` is 32 slots of 4. Byte 0 is Y, and `E0` means the slot is empty. `clear_sprites` fills all 128 bytes with `E0`. The upload bumps a Y of `D8h` so it does not end the sprite list. `upload_sprites` copies both tables to VRAM at `sat_color` (`CA0Ch`): `200h` color bytes, then the `80h` attribute bytes. `flip_sat` points `sat_color` at `F000h` or `F400h` and `sat_attr` (`CA0Eh`) at `F200h` or `F600h`. `clear_sat` writes the same `E0` fill to both of those attribute copies. `vram_fill` is the byte fill those copies use.

`tick` (`CA03h`) increments on the `game_mode` (`CA00h`) dispatch. Its low 2 bits gate one path, and it is mixed with `R`. `seq_id` (`CA01h`) is the index within that mode. `0` runs the live frame. It is cleared when the mode changes and incremented to advance. Mode 5 dispatches `play_steps` on it (13 entries). `4` pages pair `30`; any other value pages pair `32`.

`input` (`CA08h`) is the held controls, `1` = pressed. Bits: `0` up, `1` down, `2` left, `3` right, `4` trigger A, `5` trigger B. Trigger A is space or joystick A. Trigger B is M, N, or joystick B. `input_edge` (`CA07h`) is the rising edge. Bank `06` ORs the joystick with the keyboard. The copy in bank `3F` is the keyboard alone, and maps M but not N.

`func` (`CA0Ah`) is F1–F5 and Return, held, with the same edge split in `func_edge` (`CA09h`). Bits `0`–`4` are F1–F5. Bit `5` is Return.

`equipped_item` (`CB21h`) is the equipped equipment, the 1-based index of the 4-byte record at `equip_recs` (`D638h`). `0` means none. `equip_confirm` copies `menu_item` here. `item_count_ptr` addresses that record with `dec a` / `*4`. Use decrements its BCD count and clears the index when the record is empty. `2` skips part of the live frame, and one path then stores `0Ch` in `seq_id` instead of clearing it. `0Ah` rewrites an actor within `30h` on both axes. Cards 1–3 collapse to the red card, 4–6 to the blue card, and 7–9 to the green card (`banks/equip.inc`). `frozen` (`CAB6h`) is set in the freezer, pager 4 with `gfx_id` `11h`, and cleared by `thaw_timer` or at once in the sauna, pager 4 screen 9. `climate` is `climate_freeze` there and `climate_heat` in the sauna; `brooch_tick` steps `brooch_frame` down toward 0 or up toward `brooch_hot`. Frame 2 is the brooch, frame 0 the freezer key, and `brooch_hot` the sauna key.

`equipped_weapon` (`CB20h`) is the equipped weapon: the 1-based index of the 4-byte BCD record at `weapon_recs` (`D600h`). `0` means none. `weapon_recs` (`D600h`) holds 14 of those records, up to `equip_recs` (`D638h`). `weapon_confirm` copies `menu_item` here. `use_weapon` in bank 2 dispatches `held_handlers` on it (14 entries, index base 1) with `IX` on the slot at `shots` (`CB80h`). `holly_handgun_give` stores the handgun. `weapon_spend` leaves the handgun and the submachine gun selected, and clears any other id whose count is 0.

`actor` (`banks/ix.inc`) is the slot layout at `CE00h` (24 × `40h`), `bosses` (`D800h`) (4 × `20h`), `enemy_shots` (`D460h`) (6 × `10h`), and `shots` (`CB80h`) (6 × `10h`). `laid` is what Snake puts down: `plastics` (`CC00h`), `mines` (`CC80h`) and `camo_mat` (`D760h`). `kind` 0 is empty. `pos_y` and `pos_x` are the high bytes, with the fraction in the byte before each. `dpos0` and `dpos1` are added into those words. `move` 0 means still; bit 0 selects the `pos_y` delta, and clear selects the `pos_x` delta. `frame` indexes the sprite tables, and bit 7 selects which table. `timer` and `wait` count down. `kept_state`/`kept_move` restore together. `saved_state`/`saved_move`/`saved0`/`saved1` are the other snapshot, restored with the position. `explosion` is the 8-byte record at `explosions` (`DF80h`) (8 slots): `flags` 0 is empty, `step` runs 0..2, `delay` reloads with 3, and `cell0`/`cell1` are its screen. `sprite_copy` is the 4-byte record `sprite_copies_make` walks. `sprites_unpack` unpacks the stream at `DE` to VRAM at `HL`, then walks the `sprite_copy` list that follows the stream's terminating 0. `pin` is the 4-byte slot at `pins` (`D7C0h`) (4 slots): `kind` 0 is empty, and `coord_l`/`coord_h` carry a flag in bit 0 and a coordinate in the even value. `beam` at `E280h` is the infrared-beam slot (8 of 8): `slot` is a 1-based index, `field_1` is 0, and `y`/`x`/`len_y`/`len_x` come from `beam_recs`. `mines` (`CC80h`) is 30h slots of 8: the first 10h are the ones Snake lays, and `mines_placed` (`CD00h`) holds the ones already lying in the open.

- Observed in play (a RAM capture of the opening of zone `00h`: about 1,960 loop steps, one `tick` per step, no weapon or item equipped, `phase` and the room mark at `gas_alert_only` (`CAC8h`) never leaving 0, `player_health` never below `20h`).
- The player walks 4 pixels a step.
- A crawl is 2 pixels a step both in `act_crouch` (2, trigger A and trigger B pressed together, any direction) and in `act_span` (`0Bh`, set by `scan_spans` at a span record, always from `act_crouch` in the capture; `read_pad` keeps only up and down, at 2 a step).
- A span run was `act_crouch` for about 5 steps, `act_span` for 6 to 50, `act_crouch` for 1 to 4, then state 5 (`crouch_end`) for 4, then 0.
- Releasing a plain crouch also takes state 5 for 4 steps.
- `act_punch` (3) lasts 4 steps (`CB1Dh` 4..1), then state 0 for 1 or 2 steps, so a held punch repeats every 5 or 6 steps.
- `cell0` (`CA50h`) increases toward the top of the zone and `cell1` (`CA51h`) increases to the right.
- The capture opens in `act_enter` (`19h`): `landing_run` walks `pos_x` down to `8Ah`, `landing_crawl` waits `40h` steps, and `landing_end` returns control.
- Zone `00h` screens are `00h` (1,7), `02h` (2,7), `01h` (2,6), `03h` (2,8), `06h` (3,8), `04h` (3,6), `05h` (3,7), `07h` (4,6), `08h` (4,7), `09h` (4,8), and `0Ch` (5,8).
- The ten soldiers are kind 1 actors in the first ten slots at `CE00h`, all spawned on the step the zone is entered, each tied to one screen by `cell0`/`cell1` (`goal_cell0`/`goal_cell1` of struct `guard` are the cell of the current leg of its route and `route` is the slot's index into the zone's list in `guard_routes`).
- With `phase` 0 `actor_run` steps them whether or not their screen is showing, and the capture shows them walking on screens the player was not on.
- A route leg is state 1 (`route_walk`: walk until `goal_reached` reaches `guard.goal`), then state 2 (`route_pause_start`), 3 (`route_look`: stand 80h steps with the idle frames), and 4 (`route_next`: load the next leg).
- The routes are in bank `08`, one list for each zone (`guard_routes`). A leg is three bytes: the way he walks, the screen it ends on, and Y or X there.
- A route byte with bit 7 set stands still for 80h steps instead (state 5, `route_stop_look`).
- A stand lasts 54 to 407 steps in the capture (median about 130) and a walking leg 5 to 379 (median 46).
- Speed is 1.5, 1.75 or 2.25 pixels a step: `guard.speed` 0, 1 or 2 picks the `walk_speeds` record, and the slots are 0, 1, 4, 7, 9 at 1.5, 3 and 6 at 1.75, and 2, 5, 8 at 2.25.
- The frame's bits 2..1 are the facing (0 up, 1 down, 2 left, 3 right) and bit 0 is the walk toggle; frames 8..0Fh are the standing pair of each facing.
- `hits` (actor +10h) is the soldier's hit count, 3 at spawn. `FFh` is not counted down.
- A punch lowers it by 1 on the first step of `act_punch`.
- In the three kills the soldier was 10, 17, and 24 pixels in front of the player and 2 or 3 pixels to the side.
- `guard_reel` then saves the state at `+20h`, sets state 8 and `wait` to 3Ch, and `guard_reel_tick` blinks the frame while `wait` counts down.
- The third punch (5 steps after the second) sets the kind to 0 at once, and the slot stays in state 8 with kind 0.
- A dead soldier's state is cleared on the first screen change after the kill, and the slot comes back (kind 1, `hits` 3, state 0, at a fixed point of its route, (18,22) for slot 2 both times) on a later screen change: 61 and 838 steps after the kill for slot 2, 329 for slot 4.
- The rule is `spawns_refill`: a killed guard comes back as a screen is drawn without an alert, once his cell is neither Snake's nor one beside it. See "Killed guards come back".
- Two of the three kills were followed within 5 and 8 steps by a ration (`rec_ration1` (`D6B4h`), id `20h`; `rec_ration2` (`D6B8h`), id `21h`) going from 0 to 1 beside the soldier, and the first kill left nothing; `guard_drop` put it there as a pin.
- No soldier saw the player in this capture, so nothing here shows a vision test. That is `guard_sight`, which calls `raise_alert` (see above, and "How the guards behave").

The zone `00` opening, from the load through the first codec call. `act_enter` runs `landing_run`. `landing_wait_music` plays `bgm_landing` (song `9Bh`) when its timer is `0Ch`. `landing_climb` and `landing_crawl_start` then walk `pos_x` down, and `landing_crawl` clamps it at `8Ah`. `landing_end` takes `opening_call_start`, which walks `call_opening` and sets `incoming_call` and `seq_id` 4. That list is the call: `text_opening_01` (Snake, at the infiltration point), `text_opening_02` and `text_opening_03` (Campbell, Operation Intrude F014), `text_opening_04` (Snake switches the radar on), then `text_opening_05` and the lines after it. `codec_dial` plays `bgm_call` (song `83h`) when the incoming countdown ends. `freq_idx` then climbs `1` through `9` under `sfx_freq` (song `2Ah`). `speaker_id` (`CAA3h`) alternates `speaker_snake` and `speaker_campbell`. `sfx_call` (song `1Ch`) plays with the top-right mark while that crawl's timer is below `22h`. `sfx_radar` (song `08h`) is the sweep column restarting: once on Campbell's white-dot line, and the code requests it again during Snake's range question, where `bgm_briefing` (song `A8h`, priority `E0h`) keeps the channels. That track starts at `text_opening_06`, Campbell's sensors line. `bgm_call` is the bed until then. Hanging up is `codec_talk_end` (the `F6h` fade, `codec_step` 4). The exit clears `opening_on` (`CA97h`), plays song `05h`, then `bgm_zanzibar` (song `6Ah`), and `seq_id` returns to 0 on pager `00`.

After that handoff, still on pager `00`, he walked screen `00` (cell 1,7) onto screen `02` (cell 2,7). The kind 1 soldier in slot 0 was in state 5 with hits still 3. That step cleared the slot (kind 0, state 8, hits 0) and played `sfx_knockout`. `player_state` stayed 0, and song `13h` did not play, so it was not `actor_hurt`. `heli_shot_kills` did not run either (`CB7Bh` stayed 0). `actor_kill` is the other call into `guard_killed`, and the capture does not separate it from the screen change. Three punches on screen `02` (`act_punch`) played song `09h` then `sfx_hit` and took the slot 1 soldier from hits 3 to 2, then 1, then 0. The last also played `sfx_knockout` and cleared the kind. Song `09h` also plays from `grey_fox_throw_punch`, so it stays `sfx_punch`. Walking on to screen `03` (cell 2,8) held `seq_id` 1 for about seven seconds. During that, slot 1 came back (kind 1, hits 3, state 0) and stepped to state 1 once `seq_id` returned to 0. Facing up at (`7Fh`, `50h`) on screen `03`, `truck_enter` entered the north-facing truck: `in_truck` became 1, the screen rebuilt, then `pos_y`/`pos_x` became `AEh`/`60h` and `lim0` became `12h`. `in_car` stayed 0. Inside, the pin at `pins` (`D7C0h`) was `pin_ration1`. Overlapping it ran `pin_use`: the kind cleared and `item_give` filled the B1 ration at `rec_ration1` (`D6B4h`) (the flag and the BCD count both 1). `pin_sound` then played `sfx_pickup` (song `10h`). The same song is `mine_pick_up` (crouch or span), `camo_mat_pick_up` (standing), `trash_bag_touch`, and `trash_touch`. F3 stored `seq_id` 3. The equipment cursor moved from cigarettes (`01h`) to the ration (`20h`) and each move played `sfx_cursor` (song `11h`). That song is also the save menu's side, row, and slot markers, and the item-7 toggle. Confirming the ration stored `equipped_item` `20h`, and `menu_close` played song `22h`. That id also plays for a discard, for using item `0Ch`, and when `holly_handgun_give` grants the handgun, so the stem stays `sfx_select`. Leaving the menu returned `seq_id` to 0. F1 then paused (`song` `F2h`, then `06h`) and the recording ends there.

The truck exit is not in the next recording: the following snap is already on screen `06` (cell 3,8), unpaused, with the call mark playing (`sfx_call`). At (`B3h`, `90h`), facing up, `begin_crouch` played song `12h` and the crawl entered `act_span`. That gap is pager 0's screen `06` span at `BAD2h`: `pos_y` `7Fh`..`B8h`, `pos_x` `8Ah`..`95h`. `span_store` counted `expose` down and `set_hidden` set `hidden` while `expose_side` was 2 and `expose` was below 6. Crawling up through `7Fh` left the span, through `act_crouch` and `crouch_end`. He then walked screen `06` to `03` (cell 2,8) and on to screen `02` (cell 2,7). A punch facing down into the fence played `sfx_blocked` (song `0Ah`). `hollow_wall_here` returned carry clear, so it was not song `47h`. `noise_make` stored 4 at `noise_wait`. At 0 the point was (`3Fh`, `74h`) and the kind 1 soldier in slot 1 went `0Ah`, `0Bh`, `0Ch`, then `0Dh`. `phase` stayed 0. When that soldier's frame reached 4, `notice_step` played `sfx_notice` (song `0Bh`) and `say_what_sound` opened the mark: `box_on` held `seq_id` at 9 while `mark_box_rec` (`D458h`) counted `C4h` down from `18h`. A second punch on the same screen played `sfx_blocked` again and moved the noise point to (`27h`, `10h`). Slot 1 stayed in `0Dh`, and no second mark opened. An open cell still plays song `09h` (`ahead_free`), and `grey_fox_throw_punch` plays it from an actor timer, so that stem stays `sfx_punch`. Song `12h` also ends `slide_tick` and `duct_fall_tick`, so it stays `sfx_crouch`. He walked on to screen `01` (cell 2,6) and screen `04` (cell 3,6). The screen `02` to `01` change brought slot 0 back (kind 1, state 0, then 1). F1 paused on song `06h`.

On zone 00 screen 04, after that pause, a sighting at (`9Bh`, `48h`) played song `8Ch` and stored `phase` 2. The next live frame is already screen `09` (cell 4,8) at (`53h`, `28h`) with `phase` 0. The walk between them is not in the snap. On screen `09` a blocked punch played `sfx_blocked` and the notice mark. A crouch at (`57h`, `6Ch`) entered the span `09 00 57 BA 68 06` and crawled down out of it, still on that screen. Facing up at (`9Fh`, `A0h`) matched the `truck_doors` (`CBE0h`) record `02 98 A0`. `truck_enter` placed him at (`AEh`, `60h`) and stored `12h` in `lim0`. The pin inside was kind `01h` at (`50h`, `50h`). It cleared, `weapon_recs` (`D600h`) became `01 30`, and `sfx_pickup` played. Seq 2 confirmed the handgun: song `22h`, `equipped_weapon` 1, `player_state` 1. Facing down left the truck.

Facing right at (`50h`, `14h`), `use_handgun` spawned a kind 1 actor at `shots` (`CB80h`) and `shot_sound` played `sfx_shot` (song `0Dh`). `suppressor` was 0, so `phase_low_0b` stored 4 at `noise_wait`. At 0 the point was (`50h`, `1Ch`) and the soldier at (`4Dh`, `6Ah`) entered state `0Ah`, turned left, and the sight ray stored `phase` 2. The count at `D601h` stepped `30h`, `29h`, `28h`. The second shot overlapped him. `shots_hit_actors` cleared the bullet and `actor_kill` removed the soldier: hits stayed 3, `sfx_knockout` played, and `sfx_hit` did not. A crouch at (`44h`, `70h`) entered the span `09 00 00 58 70 06`. Crawling up through `pos_y` `00h` left the screen onto screen `0Ch` (cell 5,8) at `pos_y` `BFh`.

The next snap is already `act_crouch` on zone 00 screen `0Bh` (cell 5,7). Song `7Eh` (`bgm_duct`) plays for the whole screen. Crawling runs `try_nudge` with probe group 1: 28px up, 17px left, 16px right. Down is 1px either way. A block sets `wall_nudged` (`CB30h`), and `crouch_crawl` falls into `crouch_again`: `crouch_phase` 0, `hold` set, four frames. `crouch_probe` tests group 2 first, the standing reach (8px up, 9px left, 8px right). Facing left he stopped at `pos_x` `38h`, and phase 3 inched to `30h`, the 8px the 17px body could not enter, then he faced up. Facing up the probe snapped `pos_y` from `6Ah` back to `6Dh`, and phase 3 inched to `5Dh`, then he faced left. Facing down he stopped at (`9Fh`, `78h`) and the turn left landed at (`9Ch`, `70h`). During the inch `inch_pose` steps the pose at `pose_id` (`CB17h`) by 8: `05h` to `0Dh` facing up, `07h` to `0Fh` facing left.

The next snap is already on zone 00 screen `0Ah` (cell 5,6), still crouched, handgun count `28h`. Facing down at (`85h`, `38h`) he took `pin_ammo` at `84h`, `2Eh`. That box is Y `94h` and X `36h`. `pin_ammo` is the only id whose `item_stock_counts` byte is `FFh`. `add_ammo` adds `50h` BCD to the handgun and `60h` BCD to the submachine gun. `rank` was 0, so the handgun cap is the first word, `60h`: `28h` plus `50h` was stored as `60h`. The submachine gun count went from `00h` to `60h` and its owned byte stayed 0, so the weapon menu still skips that slot. `sfx_pickup` played in the same step. `bar_step` is what increments `rank`, and it adds 8 to the health cap at the same time. Each weapon slot then takes the `rank` word of its eight-word list. The three rations use `cap_ration`: ranks 0 and 1 carry 1, 2 and 3 carry 2, 4 and 5 carry 3, and 6 and 7 carry 4.

The next snap is already on pager `01` screen `03`, with `sfx_call` playing and `text_holly_hello` queued. That script is Holly. F4 set `incoming_call`, and `radio_open` stored `15h` at `freq_frac`: the displayed frequency went from 140.85 to 140.15. `opening_on` (`CA97h`) was clear, so `codec_dial` did not play `bgm_call`. Holly is not Snake, so `codec_meter_due` saved the step and stored `0Ch`. `meter_climb` climbed `freq_idx` from 1 through 9 under `sfx_freq`, and `codec_meter_climb` restored the step. The bar reached `2Ah` and `codec_open` ran `text_holly_hello`. `speaker_id` (`CAA3h`) became `speaker_holly`. Return advanced the lines. The hangup is `codec_talk_end` into step 4, and `opening_on` (`CA97h`) clear meant no fade. `codec_hang_up` then cleared `incoming_call` and `codec_step`. `freq_idx` counted from 9 down to 0, and passing 8 played song `2Eh`. `truck_enter` plays that same id, so it stays `sfx_transceiver_cutoff`. F4 stored `codec_leave` and `seq_id` returned to 0. `opening_on` (`CA97h`) was still clear, so the exit did not play `bgm_zanzibar`.

- The Zanzibar 1F elevator save is screen `0Bh` with `gfx_id` still 0.
- The punch facing up at `pos_y` `A7h`, `pos_x` `90h` hits `call_recs` record 0 and sets `elev_slot` 2. That `car` was on floor 3 (`car.idx` 2).
- With `car.called` set, the floor walks 3, then 2, then 1, and step 2 starts when it matches `elev_floor`.
- `door_open` then climbs `00h` to `10h` by 2, and step 4 holds the doors for `40h`.
- Walking in runs `enter_car`: `in_car` and `car_phase` become 1, then `pos_y`/`pos_x` snap to `50h`/`60h` and `act_car_in` walks `pos_y` to `78h`.
- `elev_floor` stays 1, which `elev_floor_draw` paints at (`58h`, `20h`).
- `cars` (`DC80h`) holds the ten elevators, struct `car`. One that nobody has called wanders a floor up or down every `20h` frames.
- Each `car.floor` matched byte 0 of the `car_floors` entry its `car.idx` selected, and `car.called` clear was wandering.
- The car picture is `interior_stream`.
- `draw_interior` draws it at (`28h`, `18h`), and `car_doors_prepare` copies a window of it into the doorway once `in_car` is set.
- Inside that car, slot 2 was on floor 1 (`floor_idx` 0, `floor_lim` 3, doors open, `elev_step` 6).
- A punch facing up at `pos_y` `4Fh`, `pos_x` `40h` is the down button and left `elev_dir` at 0, so the floor stayed 1.
- The same punch at `pos_x` `78h` stored `elev_dir` 1.
- Three of those, each with `door_open` at `10h`, walked the floor 1, then 2, then 3, then 4.
- `elev_dest_next` stepped `floor_idx` first and stored the new floor at `elev_dest`, and step 9 moved `elev_floor` up to match.
- A punch at `pos_x` `78h` while the doors were shut (`elev_step` `0Bh`, `door_open` 0) did not store `elev_dir`.
- Each punch started song `0Ah` (`sfx_blocked`), and each accepted floor started song `46h` (`sfx_switch`) as the doors began to shut.
- Song `41h` (`sfx_elev_move`) started as step 8 stepped `floor_idx` and looped until the floor was about to change.
- Song `19h` (`sfx_elev_slow`) took over then, and also plays when `car.floor` first matches.
- Song `18h` (`sfx_elev_stop`) played once the floor had caught up, and song `16h` (`sfx_door`) played for the whole open.
- A map door opening plays `16h` too.
- Walking out on floor 4 (`floor_idx` 3) snapped to (`80h`, `ACh`), facing down, cleared `in_car`, and a few frames later `pager_index` became `04h`.
- `screen_id` then ran `00h` through `17h` and settled on `0Ch`, the 4F elevator, while `tick` and the position stayed put.
- Song `F4h` faded the music.
- Step `0Dh` then shut the doors.
- Calling that car and walking in repeated the punch, `46h`, `sfx_elev_slow`, and `sfx_door` sequence.
- F1 then set `paused` (`CAC0h`): `tick` stopped, `pause_box` played song `06h`, and the next F1 cleared `paused` and unstashed the channel.

Leaving that car on floor 2 snapped to (`80h`, `ACh`) and `pager_index` became `02h`. `screen_id` walked and settled on `04h`, then the player walked onto screen `03h` (`cell0` 3, `cell1` 6). Part of that walk was on metal grating. Song `0Ch` (`sfx_grating`) played on those steps: `floor_sound_play` index 0, which pager 2 selects, and that step stores 4 at `noise_wait`. No punch was held until the guard. When `noise_wait` hit 0, `noise_tick` stored the player at `noise_y`/`noise_x` and the kind `01h` actor on that cell entered state `0Ah` (hits still 3) and walked toward that point, through states `0Bh` and `0Ch`. `gas_alert_only` (`CAC8h`) stayed 0. Three punches facing left, from (`87h`, `68h`) into the actor at (`88h`, `5Bh`), played song `09h` then `13h` (`sfx_hit`) and took hits 3, 2, 1, 0. The last one also played song `0Fh` (`sfx_knockout`) and cleared the slot. `guard_killed` plays it as the actor is removed. It is not the blocked-cell punch (song `0Ah`). Song `09h` also plays from `grey_fox_throw_punch`, so it stays `sfx_punch`.

On Zanzibar 2F screen `06h`, a crouch facing up at (`85h`, `30h`) entered `act_span`. That is pager 2's only span record: `pos_y` `3Fh`..`88h`, `pos_x` `2Ah`..`36h`, the bench. Crawling up, 2 pixels a step, `span_store` set `expose_side` to 1 and counted `expose` down from `1Bh`. At `expose` 5, `set_hidden` set `hidden`. `in_truck` was 0, so `guard_sight` returns before the sight ray, and `snake_box` returns NZ, so there is no hurtbox. `expose` then reached 0 at `pos_y` `67h` and the sprite colors at `DA00h` were 0. `phase` and the room mark stayed 0. A kind `01h` actor on the neighboring cell stayed on states `01h` and `03h`.

On that same screen the player walked to (`37h`, `54h`), facing down, onto the cell of a kind `01h` guard who had stopped at (`7Ah`, `58h`) in state `0Dh`. `raise_alert` played song `8Ch`, set `spawn_tick` (`D43Eh`) to `FFh`, and stored `phase` 2. That guard's state went to 0 and he walked up toward the player. The other kind `01h` actors took bit 7 of `kind`. `phase` stayed 2. `gas_alert_only` (`CAC8h`) stayed 0. With the pager below `11h`, `alert_song` then started song `74h` (`bgm_alert`). The prison, pager `11h` and above, plays song `7Ah` (`bgm_alert_prison`) from that same branch.

Still on screen `06h` in phase 2, he walked south on the grating. The same guard entered state 2. That state is `attack_fire`: when its timer hits 0, `guard_fire` fires the shot into the first free `enemy_shots` (`D460h`) slot as kind 4 and plays song `1Ah` (`sfx_gunfire`). The soldier was the only thing moving. Kind 4 deals 6 in `enemy_shot_damage`, and `enemy_shots_hit` applied it: health went from 8 to 2, and song `40h` (`sfx_hurt`) played. He kept going. At (`A7h`, `38h`) health hit 0 and `die_begin` ran (state `14h`, `die_wait` (`CB40h`) = `40h`). The shot slot was empty by then. Song `8Dh` (`bgm_death`) played, and `sfx_hurt` played again over it. `play_live` then stored seq `0Bh`. Handler 14 spun the facing, added `10h` to `pos_y` (`A7h` to `B7h`), and stored `act_death_wait`. `death_wait` cleared `play_on` (`CA40h`) and played song `01h`, and mode 5 advanced to mode 6. `bgm_continue` started song `A5h`. `mode_wait` (`CA04h`) counted down from `C0h`, seq became 2, and `continue_row` (`CA29h`) stayed 0, so the choice was CONTINUE. `reopen` cleared phase, filled the bars back to `20h`, and placed him at (`ACh`, `80h`) on pager 2, facing left. `screen_id` ran `00h` through `08h` twice while that position held, and he was facing down by the time it settled on `04h`. That is the same screen the floor-2 elevator exit settles on, and the card showed Fox and the title. Song `A5h` faded (`F4h`) and song `80h` started. `elev_floor` became 2, and the kind `01h` guards spawned again with phase still 0.

`tile_kind` (`CB3Fh`) classifies the tile at `pos_y`/`pos_x`: 1 for tiles `90h`..`B3h`, 2 for `B8h`..`DBh`, and 0 otherwise, then incremented when `diving` (`CAAAh`) is set. `op_id` (`CB01h`) indexes the `dispatch_a` tables in bank `0C` (15 entries) and is compared with `2`, `4`, `0Bh`, and `0Ch`.

Single-page wrappers cover `06–0C`, `0F`, `1F`, `36`, and `38` (the other single-page calls are the first or second bank of a pair or triplet above). Banks `10–17`, `37`, and `3B` have no static wrapper. Bank `10` contains the SCC enable write (`3Fh` to `9000h`).

Bank `0D` also holds the intro of mode 1. `intro_run` runs the step `intro_step` (`CA2Ch`) picks, 65 of them from `intro_start` to `intro_end`. `intro_delay` (`CA2Eh`) is the wait, and `intro_count` (`CA30h`) to `intro_count_c` count for the pictures. The staff credits are typed by `credit_run`, each beside a picture from the plans of Metal Gear. Every step was run in openMSX and looked at:

| Credit | Name | Picture | Steps |
| --- | --- | --- | --- |
| | KONAMI PRESENTS 1990 | | `intro_presents_*` |
| GAME PROGRAMMING | ISAO AKADA | A radar with two orbits | `intro_radar_*` |
| GAME PROGRAMMING | TOSHINARI OKA | The legs, in lines | `intro_legs_*` |
| DEMO PROGRAMMING | HIROYUKI FUKUI | Gauges | `intro_gauges_*` |
| CHARACTER DESIGN | SHUKO IWAMOTO | The torso, in lines | `intro_torso_*` |
| CHARACTER DESIGN | TAE YABU | The shoulder, in lines | `intro_shoulder_*` |
| CHARACTER SUPPORT | YOSHIHIKO OHTA | A green turret, then its red eye | `intro_turret_*`, `intro_eye_*` |
| SCENARIO | HIDEO KOJIMA | Snake and Holly in red, with a sight | `intro_faces_*` |
| MECHANICAL DESIGN | TOMOHIRO NISHIO | The missile launcher, in lines | `intro_launcher_*` |
| MUSIC COMPOSE | MASAHIRO IKARIKO | The missile rack is loaded | `intro_rack_*` |
| SOUND EFFECT | KAZUHIKO UEHARA | The legs from the front | `intro_knees_*` |
| GAME DESIGN | HIDEO KOJIMA | The gun fires | `intro_gun_*` |

White brackets close in on a part (`brackets_close`) before it is shown larger or in color. At the end come nine frames with parts, all of Metal Gear in lines, a flash to white, and the solid Metal Gear. Then `title_picture_load` follows.

`konami_logo_start` (`92D1h`) and `konami_logo_run` (`932Fh`) are steps 0 and 1 of mode 0 (`mode_logo` and `mode_logo_run` in banks 1–3): the first draws the Konami logo on page 3 from bank `38h`, and the second uncovers it from the top down, a line every other frame. `logo_tick` (`CA12h`) counts, and `logo_done` (`CA14h`) ends it.

- Bank `0A` at `A000h`:
- `wind_*` is the wind. The account is under "The wind and the gas grenade".
- `loose_snake_*` is the snake from the snake egg. The account is under "The loose snake".
- `collapse_*` runs two 8-byte slots at `collapse_slots` (`E070h`) / `E078h` that `collapse_init` fills from `collapse_list`.
- `burst_*` is the explosion on the bridge that throws Natasha: two blasts that take turns around `burst_y` / `burst_x`.
- `area_flags` sets the "place" story flags per `pager_index` and `screen_id` (`area_flags_NN` is pager `NN`, `area_flags_clear` clears them first).
- `metal_gear_step` runs Metal Gear in prison B3, states 0 to `0Ch` (`jt_metal_gear_start`). He is a picture on page 1, and `split_scroll` (`D8A5h`), the scroll of the upper part of the screen, moves together with his `pos_y`.
  - 0 to 2: he is met, and Snake's cold is gone. 3 and 4: on screen 8 he walks in from the top. 5: the talk.
  - Then he goes round: down (6), the gun (7), up (8), two missiles (9), and down again. The gun does not fire while Snake is right below him.
  - `0Ah` to `0Ch`: beaten, he walks to line `88h`, and state `20h` follows.
- `blast_1_step` and `blast_2_step` draw the blasts on Metal Gear once he is beaten, the second with up to 8 sprites from `blast_2_frame_0`–`3`.
- `weapon_menu_*` and `equip_menu_*` set up the `D700h` menu state block and the 35-byte owned list at `D710h`. They are named from `IX` of `weapon_recs` (`D600h`) and `equip_recs` (`D638h`), the `equipped_weapon` and `equipped_item` record blocks.
- `owned_remove` clears one id from that list.
- The item menus keep their state at `D700h` (`menu_open`, `menu_row`, `menu_col`, `menu_item`, `menu_cells`, `menu_done`, `menu_move` 1 up / 2 down / 3 left / 4 right, `menu_id`, `plastic_option`, `weapon_cursor`, `equip_cursor`, `owned_list`). The ending uses the same bytes for its own state, so `banks/ram.inc` names them twice.
- `weapon_menu_open` (`seq_id` 2) and `equip_menu_open` (`seq_id` 3) run once a frame.
- An F1–F5 edge confirms the item through `weapon_confirm` / `equip_confirm`, which first run the veto routines (carry refuses the item) and `item_store` into `equipped_weapon` (`CB20h`) / `equipped_item` (`CB21h`).
- `weapon_apply` reloads the weapon graphics through `jt_weapon_gfx`.
- `discard_mode` (`CB4Bh`) is set by `discard_start` in bank `06`; the menus then blink marks on items 9, 0Bh and the equipment list and trigger A discards one (`discard_apply*`).
- `discard_check` ends the mode once every record at `weapon_recs` (`D600h`) is empty.
- Items `20h`–`22h` are heals: `heal_use` from the menu, `heal_auto` when `player_health` reaches 0.
- `roadblock_load` copies one of six `roadblock_lists` (Zanzibar B1, tower floor 20, tower floor 30, the prison escape, the tower stairs, and tower rear `gfx_id` `31h`) into the 16 slots of `0Ch` bytes at `roadblock_slots`; `roadblock_show` draws the lines and `roadblock_hit` pushes the player out and counts hits until a line breaks.
- Which screen each line crosses is in the Roadblocks section.
- `laser_fence_*` is the fence on tower rear screen `0Eh`. The account is under "The laser fence".
- `bcd_draw` shows three BCD digits with 8 by 16 glyphs from page 3 (Y `68h`).

Bank `10` at `4000h` is the sound driver (confirmed by the code: AY-3-8910 writes through ports `A0h`/`A1h`, SCC writes at `9800h`/`9880h`). Entries: `entry_reset` (`4000h`), `entry_play` (`4003h`, A = song id) and `entry_tick` (`4006h`, once a frame). Songs are found in `song_table` at `65A9h` (bank `11h`); the header is a type byte (`10h` SCC 1 only, `30h` PSG C and SCC 1, `CFh` six channels, otherwise eight), the priority and one stream pointer per channel. `song_banks` gives the bank to put at `A000h` for ids `6Ah` and up. Ids `F0h`–`FBh` are control codes (`F4h`, `F6h`–`F9h` start a fade by a group of channels, `F1h`/`F2h` unstash/stash the SCC 1 channel and play song 6 over it, `FAh`/`FBh` pause/resume). The eight channel records of `40h` bytes at `C400h`–`C5C0h` are `STRUCT chan` in `ix.inc` (PSG A, B, C, then SCC 1 to 5); `chan_bit` (`C644h`) is the channel bit. A stream byte is a note (high nibble note `0`–`0Bh` from `note_periods`, a rest from `0Ch`; low nibble length times `tempo`), `FFh` ends the channel (`chan_end` sets the song-over flags `anthem_done` (`C690h`)–`glider_song_over` (`C696h`), `death_song_over` (`CB58h`), `alert_sting_over` (`C68Eh`) that the game polls), and `D0h`–`FEh` are the 47 commands of `jt_cmd` (`cmd_*`: octave, tempo, volume, slides, volume envelopes at `6430h`, ADSR, pitch envelopes at `6475h`, hardware envelope, noise, SCC waves from `wave_ptrs`, repeat, call, jump, mode). `cmd_tap_heard` sets `story_tap_heard` for the game. Rhythm notes (`mode` bits 2–4) run the drum streams of `drum_tab_a`–`d`. `sound_tick` runs `chan_tick` on each channel, then `tick_output` writes the PSG (`psg_*`) and SCC (`scc_scan`, `scc_flush`, `scc_waves`, shadow registers at `C64Dh`). `wave_00`–`wave_38` are the SCC waveforms; waves from `38h` on continue in bank `11h`. Three bytes of `chan` are shared by the envelope and the ADSR and have two names each: `vol_pos` and `fall_rate`, `vol_loop_pos` and `fall_count`, `vol_loop_cnt` and `fall_no`. What the ADSR does is described above the struct. It is from reading the code, not from a trace.

### Fades, the pause, and the morphing wave

`ram.inc` names the driver's own bytes. These were run in the driver itself, with `tools/psgplay.py`'s machine.

| Code | Called by | Fades and ends |
| --- | --- | --- |
| `F4h` | `snd_fade_music` | everything but PSG C and SCC 1, the sound effect channels |
| `F6h` | `snd_fade_all` | all eight |
| `F7h` | `snd_fade_f7`, when an alert becomes a search | PSG B, SCC 2, 3 and 5. PSG A and SCC 4 of the alert theme go on |
| `F8h` | nothing | PSG A and B, SCC 2, 4 and 5. PSG A fades but does not end |
| `F9h` | nothing | PSG C and SCC 1 |

A fade is 15 steps of 37 frames, 555 in all. `F3h` cancels it, and so does new music. A sound effect does not.

The pause (`F2h`) copies SCC 1 to `scc_1_stash` and plays song `06h` on that channel alone. `F1h` brings it back. A fade that was running stops and goes on afterwards.

`cmd_wave_morph` lets the wave of SCC 2 change slowly from one waveform to another, in `morph_wave`. It can go back again, and SCC 3 can share it. 26 songs start one in their first 25 seconds.

Some songs set a byte when they end, and the game waits for it: `anthem_done`, `alert_sting_over`, `song_a1_over`, `boss_intro_over`, `boss_explosion_over`, and `glider_song_over`. `song_94_over` and `death_song_over` are set too, but nothing tests them.

Songs (bank `11h` table at `65A9h`, ids `01h`–`AAh`; `table[0]` overlaps the end of the previous routine). The header is `db mask, priority` and one stream pointer per set bit of the mask, bit 7 first: channels C401h, C441h, C481h, C4C1h, C501h, C541h, C581h, C5C1h. Ids `01h`–`05h` (and `58h`, `5Fh`, `75h`, `8Fh`, `95h`) point at an empty stream and are silent. Ids `06h`–`69h` are sound effects: mask `30h` (PSG C and SCC 1; `06h` is `10h`), streams in banks `11h`–`12h` (labelled `song_NN_<channel>`; one stream is `stream_empty` at `6D9Dh`). Ids `6Ah`–`AAh` are music: mask `CFh` (six channels, ids `6Ah`–`8Bh`) or `FFh` (eight, `8Ch`–`AAh`), streams at `A000h`–`BFFFh` in the bank `song_banks` gives (`74h` starts at `9D80h` and runs into it; banks `13h`–`17h`, `37h`, and `3Bh` are labelled, and headers point at them as `bank_NN.song_XX_<channel>`). Every channel of a music track jumps back (`cmd_jump`) in the same frame, so a track's loop length is the first `cmd_jump` of its last channel (6Ah is 85.3 s at 60 Hz, 7Fh is 8.9 s); `8Ah`, `91h` and `98h` do not loop (167 s, 193 s, and 98h runs past 240 s). The stubs `bgm_*`, `sfx_*` and `snd_*` in banks 1–3 load the id and jump to `C340h`. The audio files are named `<id>_<name>` after them. What each one is for is under "Sound ids checked".

`tools/psgplay.py` renders them (`make music`, `make sfx`, `--survey --run`): it runs the real driver of bank `10h` on `tools/z80.py` (a small Z80 interpreter that also models the Konami SCC mapper and the PSG/SCC ports) and feeds the PSG and SCC writes to the workbench synthesisers, so every `cmd_*` is the game's own code. Music plays until every channel has jumped back once, then fades for 3 s (240 s cap); effects end when all channels are idle. Output is Ogg Vorbis through ffmpeg (stereo with the native encoder when `libvorbis` is missing).

Bank `08` (`A000h`, paged by `page_a000_08`): actor state machines with inline `dispatch_a` tables, grouped by what they drive: `sauna_man_run` (states 0–0Dh, `sauna_start`...), `beret_run`, `pigeon_run` (the pigeon and its shadow), `hamster_run`, `child_run`/`child_wander` (walk `child_route` lists via `guard.route` and `guard.route_pos`), `touch_talk_run` (`D434h`/`touch_talk_actor` (`D435h`)), `tank_run` (`tank_routes` routes), `camera_y`/`camera_x` (`kind_camera`; `camera_load` copies a track of `camera_tracks`), `sleeper_run` (`kind_guard_sleep`, drawn onto the other page by `sleepers_draw`), `naval_mine_run`. `B050h`–`BC52h` are the routes of the guards (`guard_routes`) and the children (`child_routes`), the sprite colors of each kind of actor (`kind_colors`) and the camera tracks. `BC53h`–`BE76h` is the ride in the truck: `truck_ride_on` (`E1F0h`), `truck_ride_state` (`E1F1h`), `truck_ride_wait` (`E1F2h`), `truck_ride_y` (`E1F3h`), `seq_id` 6.

Bank `0F` (`A000h`, paged by `page_a000_0f`) is the door system. `doors_update` reloads `doors` (`D500h`, struct `door`) from the record list of the pager (`door_lists_zone`) or of `gfx_id` (`door_lists_room`, index base 1) and steps the eight slots; `door_flags` (`D580h`) has a byte per door that `door_flags_tick` counts down. A door record is `screen, kind (1-21), Y, X, card level, id`, FFh ends the list, and `door_open_draw` and `door_run_kind` dispatch on the kind through two 21-word tables. Kinds are grouped by side (`door_up_run`, `door_down_run`, `door_left_run`, `door_right_run` and the split variants). `pushing_up`, `pushing_down`, `pushing_left` and `pushing_right` test `dir` and `input`. `door_card_ok` compares the equipped item (`equipped_item` 11h-1Ch) with `door.card`. `door_enter` reads the `door_targets` record for `door.id` (byte 0 bits 7-6 pick `enter_zone`, `enter_room`, `leave_room` or `enter_same_room`) and `place_player` puts the player beside the matching door of the new screen with `door_arrive_offsets`. Kinds `0Bh` and `0Ch` are the toilets, `13h` the sauna, `0Dh` a flap that does not slide, and `0Eh` and `14h` ways out with no door in them. The table `door_sizes` has a note on each kind.

The rest of the bank:

- `heli_step` and `heli_parts_draw` (`B800h`) are the fight with the helicopter. It warms up, rises, and then flies round its four screens: down, right, up, left, with a turn of 45 degrees at each corner (`heli_turn_tests`).
- `swamp_path_lay` lays the hidden path through the swamp of the Zanzibar rear (see "The swamp").
- `boss_probe` (`BDB8h`) says whether a boss fight goes on here (see "Boss probe").
- `search_time_set` sets how long a search lasts. It depends on `rank`: the count on the panel starts at 15, 15, 18, 20, 20, 20, 25 or 25.
- `entry_no_follow_spots` lists 14 places where Snake can come in and no guard can follow. `entry_no_followers` tests them.
- `hunter_init` makes a guard that an alert sends, and `hunter_spots` has the fixed places they come from on Tower floors 10 and 20.

### What keeps a door open

`door_flags` has a byte for each door of the zone, the ones inside its rooms included.

| Flag | The door is |
| --- | --- |
| 0 | shut |
| 1 to 4 | open, and one less on each new screen |
| `FFh` | open until the zone is entered again |

Opening a door sets its flag, and going through sets the flag of the door on the other side. `door_flag_lists` says which doors of a zone get `FFh` or 4. Every other door gets 1. That runs out as the next screen is drawn, so the door has shut behind Snake, and the guards of an alert can't follow (`entry_door_shut`). They can follow through the listed ones.

`door.open_now` lets the game open a door itself, whatever card it needs. Beaten bosses, the nude man in the sauna, Natasha and the toilet guard use it. This was tried on the women's toilet, which no card opens: a 1 in that byte opened it, and it shut again by itself.

### The toilets on Zanzibar 4F

Screen `04h` has the men's toilet (kind `0Bh`, blue sign, card 0) and the women's (kind `0Ch`, red sign, card `FFh`). They lead to the two halves of room `18h`. Natasha in uniform (`natasha_at_toilet`) goes into the women's. While she is inside `natasha_away` is set and the card becomes 0, so Snake can go in after her. When she comes out it is `FFh` again (`natasha_comes_out`). Once she is dead the door is open to him for good. A second guard, `kind_guard_4f08`, uses the men's (`guard_at_toilet`).

### The man in the sauna

Zanzibar 4F screen `09h` is the sauna. Every so often the door opens and a nude man (`kind_sauna_man`) walks in, a black dot over his privates. He goes down to Y `70h`, looks about for `30h` frames, walks back up and leaves through the door. The dot is a fifth sprite (`dot_sprite`) that swings on its own by up to 7 pixels.

When he sees Snake he turns and runs out. Until he has gone, or fallen, `sauna_man_room` stays set, and no guards come. Once he is out they follow `20h` frames later. All of this but the guards was seen in the emulator, with his timer cut short.

### The pigeon on the tower roof

Two actors: the bird, and its shadow (`kind_pigeon_shadow`), a black blob `20h` lower and `10h` to the right. They circle where four screens meet. After a random while the bird comes down onto its shadow, which shrinks and is gone when it lands. It only lands when Snake is not within `30h`. On the ground it walks to and fro, and flies off when he comes within `20h`, or after `100h` frames. With the B2 ration in hand it stays calm, unless the ration is frozen.

## The elevators

There are ten (`cars`, `car_floors`). Each has its own list of floors, and `car_run` in bank `07` runs the one Snake has called, by `elev_step`. The table is read from `car_floors` and the call buttons in `call_recs`. Only elevator 2 was followed in a trace.

| No. | Goes between | Notes |
| --- | --- | --- |
| 1 | Zanzibar B2, B1, 2F | |
| 2 | Zanzibar 1F, 2F, 3F, 4F | |
| 3 | The women's toilet on 4F, Zanzibar B3 | It does not come before Snake has met Natasha (`car_call_natasha`) |
| 4 | Tower floors 1 and 30 | |
| 5 | Zanzibar B2, Tower floors 1 and 20 | Ultrabox's ambush. Sealed afterwards |
| 6 | Tower floors 1 and 10 | |
| 7 | Zanzibar B3, behind the Tower | No call button behind the Tower, so it only goes there |
| 8 | Zanzibar B3, the Zanzibar rear (room `2Ah`) | No button at the rear: it stays open there and waits (`car_rear_open`) |
| 9 | Prison B1, a room behind the Tower (`2Eh`) | Getting in behind the Tower ends an alert |
| 10 | Prison B3, the way out | The down button does nothing in it, and there is no call button at the top |

A floor takes `18h` frames, and half of that in elevators 4 to 6, which have the long ways to go. An elevator nobody uses wanders between its floors, so how long Snake waits depends on where it happens to be. The signs over elevators 1 and 2 show it.

## Pins

Four slots at `pins` (`D7C0h`), four bytes each (`banks/ix.inc`). Kind 0 is empty. `pins_touch` tests the box around the coordinates, and `pin_use` grants the item and plays `sfx_pickup`. The kind names are in `banks/pin.inc`.

`item_give` decrements the kind and uses that as the `weapon_recs` (`D600h`) slot. `item_own` stores 1 in byte 0. `item_stock_counts` (bank `38`, `A67Eh`) is the BCD added to byte 1. Kinds `01h`–`0Dh` are the weapon records. `pin_suppressor` (`0Eh`) is the four bytes at `suppressor` (`D634h`), between the weapons and the equipment. Kinds `0Fh`–`30h` are equipment ids `01h`–`22h`. `pin_ammo` (`31h`) is the only `FFh` in the count table: `add_ammo` adds `50h` to the handgun and `60h` to the submachine gun, and `item_own` stores 1 at `rec_ammo` (`D6C0h`).

`pin_handgun` and `pin_smg` blit a `20h` by `10h` icon. Every other kind is `10h` by `10h`. `pin_icon_place` reads the source from `icon_places` at kind minus 1. In the freezer (`gfx_id` `11h`) the three rations use picture index `31h`.

`pin_snake_egg`, `pin_owl_egg`, `pin_brooch`, `pin_red`, `pin_blue`, and `pin_green` then run `pickup_acts`. The eggs start `snake_egg_start` and `owl_egg_start`. The red, blue, and green cards fold the numbered cards of that colour into the one card. `pin_card2` through `pin_card8` skip `ground_taken_far` while the pin is being placed. `pins_wait` leaves `pin_card2`, `pin_card3`, and `pin_card8` alone while a mark at `marks` (`DF80h`) is set.

A list record is a kind byte, a bit index, and the Y and X. Bit 7 of the kind byte tests that index in `pin_flags` (`D7F0h`), and a clear bit 7 tests `pins_taken` (`D8D8h`). A set bit skips the pin. Taking a listed pin sets its own kind bit in the same array, which `field_03` records. `try_pin` stores `3Fh` in `field_03` for every kind except `pin_card2`, `pin_card3`, and `pin_card8`, and `3Fh` skips that write.

`pins_pager` reads `zone_pins` (one screen list per pager) and then the 4-byte records of `screen_pins`. `pins_near` reads the same shape from `near_pins`, indexed by `in_truck`. `in_truck` 0 returns before the lookup. `in_truck` 1 is the north truck's `pin_ration1`, and `in_truck` 2 is the other truck's `pin_handgun`. `pins_gfx` reads 5-byte records from `B719h`, indexed by `gfx_id` minus 1: a cell, then the same kind, bit, Y, and X. Pager `10h` uses the stair list at `BB03h`. `boss_end_drop` drops `pin_card2`, `pin_card3`, `pin_card8`, and `pin_cartridge` when those bosses clear. `ultrabox_card_drop` drops `pin_card7`.

A card that Black Color, Running Man or Predator drops is remembered, so it still lies there when Snake comes back: `card2_drop` and `card8_drop` with their pager and screen, `card3_drop` with its cell in room `29h`. If he goes on without it, `cards_missed_give` hands it over when the next checkpoint is packed on a pager below `12h`: the boss is beaten and the card's bit in `pin_flags` is still clear. `card7_missed_give` does the same for Ultrabox's card 7 on pager `0Bh`. The code shows this. No trace has run through it.

`init_play` stores the cigarettes straight into `equip_recs` (`D638h`). `brooch_give` stores the brooch straight into `rec_brooch` (`D674h`). The six kinds nothing places are in `docs/UNUSED.md`.

A pin with `40h` in its kind is hidden: `draw_pins` leaves it out, and Snake finds it by crawling over the spot. Most are under something he can crawl under. In the jungle behind the Tower they lie in the undergrowth, where nothing marks them.

| Zone | Screen | Hidden pin |
| --- | --- | --- |
| Zanzibar 3F | `00h` | B1 ration under a desk |
| | `05h` | ammo under a desk |
| | `12h` | B1 ration under a desk (out of reach) |
| Zanzibar rear | `13h` | ammo under the right-hand crate |
| Tower rear | `08h` | B2 ration under the left truck, plastic explosives under the right one (both out of reach) |
| | `0Bh` | grenades in the jungle |
| | `0Ch`, `10h` | ammo in the jungle |
| | `11h` | card 9 in the jungle, where Predator fights |
| Tower floor 1 | `03h` | B3 ration under a shelf by the wall |
| | `05h` | B2 ration under a shelf by the wall |
| Prison B3 | `00h` | B2 ration under a table |
| | room `38h`, cell `17h` | card 3 under the bench on the left, in the fight with Big Boss. In cell `18h`, card 2 lies in plain sight at the open end of the other bench |

Three of them cannot be taken. Once Snake is almost all the way under, `set_hidden` sets `hidden`, and `snake_body_box` then gives `pins_touch` no box to test. These three lie deeper than that, in crawl spaces with one open end. In openMSX he crawled over all three and nothing happened, and with `hidden` held at 0 the ration under the truck and the one under the desk were taken. The ones on 3F `00h` and `05h`, Zanzibar rear `13h`, Tower floor 1 `03h` and `05h`, prison B3 `00h`, and card 3 in the Big Boss room were all taken by crawling in, as was card 9 in the jungle (Snake put in each room by hand). The other jungle pins were not tried.

Card 9 is not there from the start. A new game sets its bit in `pin_flags`, which means "already taken", and `b1_acid_filled_mark` clears it once the chocolate has filled the acid in prison B1. One of Snake's fans then calls: Predator was in charge of both card 8 and card 9, and must have dropped it.

### The item records

`weapon_recs` (`D600h`) and `equip_recs` (`D638h`) are one table of `item` records (`banks/ix.inc`): `owned`, a BCD `count`, and the hundreds in `count_hi`. `ram.inc` names the records the code addresses directly as `rec_*`. The checkpoint and the save pack the first 48: a bit for `owned`, a byte for `count`, and a nibble for the hundreds (`save_owned_byte`, `save_count`, `save_hundreds`, and `load_*` for the way back).

What he can carry grows with `rank` (`CAB5h`), 0 to 7 (`item_caps`, `cap_ration`):

| Item | Rank 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Handgun | 60 | 90 | 120 | 150 | 200 | 250 | 300 | 400 |
| Submachine gun | 100 | 150 | 200 | 250 | 300 | 400 | 500 | 600 |
| Grenades | 20 | 20 | 30 | 40 | 50 | 60 | 60 | 60 |
| Stinger | 6 | 6 | 6 | 6 | 8 | 8 | 8 | 8 |
| Remote missile | 5 | 10 | 15 | 20 | 25 | 30 | 35 | 40 |
| Plastic explosive | 5 | 10 | 15 | 20 | 25 | 30 | 35 | 40 |
| Mines | 10 | 15 | 20 | 25 | 30 | 35 | 40 | 45 |
| Gas grenade | 3 | 3 | 6 | 9 | 12 | 15 | 20 | 30 |
| Mice | 10 | 10 | 15 | 20 | 25 | 30 | 35 | 40 |
| Mat, lighter | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| Each ration | 1 | 1 | 2 | 2 | 3 | 3 | 4 | 4 |

### After Ultrabox

Once Ultrabox is beaten, elevator 5 is sealed for good: `elev5_sign_draw` hangs a red and white board on its door, on Zanzibar B2 screen `23h`, Tower floor 1 screen `07h`, and Tower floor 20 screen `03h`. The card he leaves is above under Pins.

### Killed guards come back

`spawns_refill` fills the empty slots of the zone's spawn list again when a screen is drawn and there is no alert, and `guards_to_routes` does it when an alert ends. A slot is left empty while its cell is Snake's or one beside it, so nobody appears next to him. On Tower floor 10 (zone `0Ch`), and while he is in a room, only his own cell counts. Nobody comes back on Zanzibar B3 and the Tower roof.

### What a killed guard leaves

`guard_drop` may place a pin where a guard fell. Only `actor_hurt` calls it, when a punch takes the last of his `hits`. A guard who is shot, blown up or gassed goes through `actor_kill` and leaves nothing. It needs `phase` 0, so a kill in an alert leaves nothing. The chance falls with the rank, from about 31% at rank 0 to 9% at ranks 6 and 7 (`guard_drop_odds`, compared with `tick` times 4). The low nibble of `tick` picks what it is: 0 to 3 the B1 ration, 4 to 7 the B2 ration, 8 to `0Bh` the B3 ration, and `0Ch` to `0Fh` ammo, which only comes when he owns a gun. Both tests read the same counter, so from rank 3 on there is no B1 ration, and from rank 5 on no B2 ration either. The routine was run for every `tick` and rank, and nine cases were tried in openMSX, one of them a guard who was shot.

### A boss's card must be picked up

`menu_allowed` refuses F2 to F5 when Running Man is beaten and Snake has neither card 3 nor the red card, or Ultrabox is beaten and he has neither card 7 nor the green card. The camouflage mat cannot be picked up (`camo_mat_pick_up`) and plastic explosives in place wait (`plastic_tick`) by the same test. Once Metal Gear is beaten none of it counts. In a trace F2 did nothing with Running Man beaten and no card 3, and opened the menu once card 3 was there.

`equip_spend` also tests the wrong record after it uses up an item. It has no effect: see `docs/UNUSED.md`.

## Conveyor belts

`belt_list` (bank `06`, `BDA4h`) is five 9-byte belts: zone, screen, Y0, Y1, X0, X1, then `belt_mode`, `belt_cover`, and `belt_stop`. Y0 is inclusive and Y1 and X1 are exclusive. A zone byte of `32h` matches `gfx_id` `32h` instead, and the screen byte is skipped. `belt_scan` hits one and returns the snap X, `(X1 - 10h) & F8h`. `act_box` stores that X and `act_belt`. `belt_pull` then walks `pos_y` up one pixel a frame. Once `pos_y` is below `belt_cover`, `belt_hide` sets the expose. Below `belt_stop`, `belt_mode` runs.

Mode 0 warps to tower floor 1 screen `02h`, cell `(2, 8)`, at `(9Fh, 68h)`. Mode 4 sets `pos_y` to `2Fh`. Any other mode starts the truck ride (いいぞ・いってくれ！ "All right, go!", and at the end ついたぞ！ "We're here!"), `seq_id` 6 (`truck_ride_tick` in bank `08`, run by `play_truck_ride` instead of the live frame). The ride scrolls a sprite pair down from `truck_ride_y` `70h` to `B8h` and the player follows. It sets `landing_belt_due` (`CAF0h`), which stays set until the ride ends.

Leaving room `32h` (the truck and conveyor on tower floor 1) lands at cell `(3, 8)`, `(40h, 90h)`, on tower rear screen `09h`. That point is inside the screen `09h` belt, mode 4, so the landing scan steps him off to `pos_y` `2Fh`. `act_box` returns on that screen once `landing_belt_due` (`CAF0h`) is clear, so walking onto the belt later does not take it. Any other departure lands at cell `(1, 8)`, `(5Fh, 80h)`, on tower exterior screen `02h`. That point is inside the north-facing truck's belt, mode 0, so the landing scan continues into the floor 1 warp. The same mode 0 belt is what a walk onto that truck takes, with no ride. The other two rides are tower rear screen `05h` (mode 3) and Zanzibar 1F screen `16h` (mode 1). Both end on the exterior belt and then take the warp. Room `32h` is only a departure. The door on floor 1 screen `08h` is what enters it.

## Sonar

`sonar_rooms` (bank `0E`, `B4FEh`) is seven records of zone, screen, Y, X. `sonar_arm` runs on a new screen, when `gfx_id`, `in_truck`, and `phase` are clear and the binoculars are not equipped. A match sets `sonar_on` (`E230h`) and stores the origin. The ping is square outlines drawn with `rect`, color `0Ah`. The machine it comes from stands on the floor: a picture of 3 by 2 cells that `sonars_draw` puts over the map from its own list, `sonar_pictures` (bank `38`). It is no actor, and shots do nothing to it. That list has one more entry than `sonar_rooms`: on tower floor 10 screen `06h` two of them stand, at Y `48h` and `88h`, and the one record there pings from each in turn.

| zone | screen | Y | X |
|---|---|---|---|
| Zanzibar 3F | `03h` | `68h` | `50h` |
| Zanzibar 3F | `04h` | `78h` | `70h` |
| Zanzibar 3F | `13h` | `68h` | `70h` |
| Zanzibar 4F | `0Bh` | `68h` | `50h` |
| tower rear | `09h` | `48h` | `50h` |
| tower rear | `0Ah` | `48h` | `30h` |
| tower floor 10 | `06h` | `48h` | `40h` |

Tower rear screen `09h` is the outdoor map (cell0 3, cell1 8). The origin `(50h, 48h)` is open floor, left of the southbound truck. That truck is the screen `09h` conveyor, mode 4, not the sonar. Screen `0Ah` is the same kind of ping, further left.

`sonar_tick` runs from `live_frame` on every live frame. The radius starts at 4 and grows by 8 every other frame. The rings drawn are 4, 12, 20, and 28. The next add would pass `30h`, so the radius returns to 4 and the state advances. State 1 wipes those rings from the saved background. State 2 waits `30h` frames, then state 0 draws again and plays `sfx_sonar` (song `38h`). A new ring plays that song. One event.

The player is caught when both axes of `(pos_y - 8, pos_x)` fall inside the reach. During the wipe the reach is `30h`, larger than the last ring. The pause does not test. The first `shots` (`CB80h`) slot is tested first, when it is the remote missile or the mouse, at `pos_y - 8` and `pos_x + 10h`. A catch stores `sonar_hit` and waits 4 frames, then wipes a `30h` square, clears the ping, and calls `alert_by_sensor`. Song `8Eh` plays and `alert_tail` stores `phase_alert`. Tower rear screen `09h` is not on the lock list (pager `0Ah` locks screen `15h`). `alert_song` then starts song `74h` (`bgm_alert`), the same theme as any other phase 2 below the prison. Song `8Eh` is also kind `15h`'s sighting and an infrared-beam hit, so that stem stays `bgm_spotted_sensor`.

Tower floor 10 skips the pause and XORs the Y byte with `C0h`, so screen `06h` alternates `48h` and `88h`. Its background copy is `62h` wide and `C4h` tall from Y `18h`, which covers both origins. The other screens copy a `62h` square from the origin minus `30h`.

The binoculars skip is inside `sonar_arm` and `sonar_tick`. A new screen while they are equipped never arms the ping. Equipping them during a ping freezes the square. The `live_frame` call itself is outside the later binoculars skip, which is `gas_room_tick` and `beam_tick`. Closing the menu, and hanging up the codec, store `sonar_save`. The next tick clears it and copies the background again, because those screens redrew the page. `slide_enter` clears `sonar_on`. The tick also returns while `pusher_on` (`DFE8h`) is set, the refuse bar on Zanzibar B2 screen `10h`.

Placing the camouflage mat, the plastic explosive, or the mine calls `sensor_place`. While `sonar_on` is set, the sonar box is `H` = `sonar_x`, `L` = `sonar_y + 32h`, `D` = `32h`, `E` = `34h`. That is a fixed box, not the ring. Carry refuses the placement (`sfx_refuse`). On tower floor 10 screen `06h` a second box is tested after the sonar box misses (`H` `40h`, `L` `B8h`, `D` `30h`, `E` `B0h`). It is not the sonar origin. The infrared beams are the third test.

## Roadblocks

`roadblock_lists` (bank `0A`, `BCFDh`) is six lists of `roadblock` records, ended by `FFh`. `roadblock_load` copies one list into the 16 slots at `roadblock_slots`, `0Ch` bytes each, `0Ah` of them filled. Kind 0 is empty. Kind 1 is a vertical line and kind 2 a horizontal one. The line starts at `y`/`x` and runs toward high `pos_y` or high `pos_x` for `length` pixels. `cell0` and `cell1` are the screen. `roadblock_show` draws them over the floor. The draw returns while `player_state` is `act_hole`.

`roadblock_show` draws the slot on the player's cell. It keeps a 2-pixel strip of the floor on the other page, at `save_y`/`save_x`, then draws the line in color 7. On every list that loads these slots, that index is white. Kind 1 uses `line_y` and kind 2 uses `line_x`.

`roadblock_hit` runs from the live frame. A vertical line pushes `pos_x` 6 away when he is within 6, or within `0Eh` while crouched. A horizontal line pushes `pos_y` up 6 from within 4 above, or down 8 from within 8 below. The push puts him back outside the standing reach, so the next frame counts only if he walks in again. `delay` counts each frame of contact and reloads with 4. Each reload plays `sfx_roadblock` (song `34h`) and spends one `hits`. While `phase` is below 2 it also stores 2 at `noise_wait`. These records start at 4 hits. The fourth plays `sfx_roadblock_break` (song `56h`), clears the slot, and copies the strip back.

Tower floor 30 is `roadblock_p0e`. `boss_progress+5` (`D885h`) of `FFh` loads none. That is Red Blaster beaten (`boss_progress` goes by kind minus 1), so the lines are gone after the fight, and `door_load_floor_30` lets Snake through the doors of the floor without a card. Screen `04` is cell `(3, 6)` and screen `05` is cell `(3, 7)`, the two rooms at the top of the floor. The door between them is open floor. The lines cross the openings inside each room.

| screen | cell | lines |
|---|---|---|
| `05` | `(3, 7)` | upper corridor, vertical at X `18h`, `70h`, `B0h`, from Y `38h`, `28h` down |
| `05` | `(3, 7)` | lower corridor, vertical at X `18h`, `60h`, `B0h`, from Y `98h`, `20h` down |
| `05` | `(3, 7)` | the two passages, horizontal at Y `80h`, from X `24h` and `84h`, `18h` right |
| `04` | `(3, 6)` | upper corridor, vertical at X `40h` and `B0h`, from Y `38h`, `28h` down |
| `04` | `(3, 6)` | lower corridor, vertical at X `40h` and `B0h`, from Y `98h`, `20h` down |
| `04` | `(3, 6)` | the left shaft, horizontal at Y `80h` from X `04h`, `18h` right |
| `04` | `(3, 6)` | the middle passage, horizontal at Y `80h` from X `64h`, `38h` right |

Zanzibar B1 is `roadblock_p05`, the left column.

| screen | cell | lines |
|---|---|---|
| `00` | `(2, 6)` | the lower passage, vertical at X `90h`, from Y `98h`, `20h` down |
| `03` | `(3, 6)` | the upper corridor, vertical at X `50h`, from Y `18h`, `28h` down |
| `03` | `(3, 6)` | the right passage, vertical at X `90h`, from Y `58h`, `28h` down |
| `06` | `(4, 6)` | the upper corridor, vertical at X `50h`, from Y `18h`, `28h` down |
| `06` | `(4, 6)` | the right shaft, horizontal at Y `70h`, `80h`, and `90h`, from X `A8h`, `18h` right |

Tower floor 20 is `roadblock_p0d`.

| screen | cell | lines |
|---|---|---|
| `01` | `(3, 7)` | the upper corridor, vertical at X `60h`, from Y `38h`, `28h` down |
| `02` | `(4, 6)` | the upper corridor, vertical at X `50h`, from Y `18h`, `28h` down |
| `02` | `(4, 6)` | the lower corridor, vertical at X `58h`, from Y `98h`, `20h` down |
| `03` | `(4, 7)` | the lower corridor, vertical at X `58h`, from Y `98h`, `20h` down |
| `04` | `(4, 8)` | the left corridor, vertical at X `30h`, from Y `38h`, `28h` down |

The prison escape is `roadblock_p11`, the right column. Each line is horizontal.

| screen | cell | lines |
|---|---|---|
| `02` | `(2, 7)` | the upper opening, at Y `20h`, from X `5Ch`, `28h` right |
| `03` | `(3, 7)` | the upper opening, at Y `28h`, from X `5Ch`, `28h` right |
| `03` | `(3, 7)` | the middle opening, at Y `70h`, from X `7Ch`, `28h` right |
| `04` | `(4, 7)` | the upper opening, at Y `48h`, from X `3Ch`, `28h` right |

The tower stairs are `roadblock_p10`. `roadblock_show` and `roadblock_hit` run there only while `stair_step` is 2. Entering floor 10 stores 0 and entering floor 20 stores 8. Screen 2 increments it and screen 3 decrements it, through 8. `stair_sign_draw` puts the floor number on the wall, 11 to 20 (`stair_signs`): 11 plus `stair_step`, and one more on screen 2. The spots on these screens arm when it is 6.

| screen | cell | lines |
|---|---|---|
| `00` | `(2, 5)` | the shaft, vertical at X `68h`, from Y `38h`, `58h` down |
| `01` | `(2, 6)` | the corridor, horizontal at Y `50h`, from X `40h`, `60h` right |

Room `31h` screen 2 is `roadblock_p0a`, cell `(2, 7)`, the upper corridor. Three vertical lines at X `30h`, `60h`, and `90h`, from Y `18h`, `28h` down. Screens 1 and 3 of that room are the infrared beams.

## Zanzibar 4F mannequins

Screen `01h` and screen `06h` are the two rooms one above the other, cells `(1, 6)` and `(2, 6)`. The map sheet draws the guards on `01h` and leaves `06h` empty because the pictures live in different places.

Screen `01h` paints three columns of guard metatiles in `screens_pager_04`. Those tiles are the decoration. `mannequin_guards_load` arms one actor at `D300h`. `rand_byte` masked with 3 picks a pair from `mannequin_guard_01`: an index into `mannequin_guard_places` and a frame. The four positions are `(78h, 18h)`, `(9Ch, 48h)`, `(9Ch, 58h)`, and `(ACh, 88h)`. `48h` and `58h` are both in the middle column.

Screen `06h` has an open floor in that same list, tile `A0h`. Nothing in the map is a figure, so the sheet does not draw any. `reload_map` calls `figures_draw`. On this screen that walks the 16 positions in `mannequin_places` (`mannequins_draw`). Each position is `(Y, X)`. Four rows, low Y at the top. Even rows sit at X `28h`, `48h`, `68h`, `88h`. Odd rows sit at X `38h`, `58h`, `78h`, `98h`. The index order is not the row order. Row Y `40h` is indexes 9, 10, 11, 0. Y `60h` is 12, 13, 14, 1. Y `80h` is 15, 2, 3, 4. Y `A0h` is 5, 6, 7, 8.

`dummy_trio` (`D42Dh`) is `rand_byte` masked with 3. It selects one six-byte record at `mannequin_guard_trios`, three `(index, frame)` pairs. Those three indexes are not blitted. They are the actors at `D300h`, `D340h`, and `D380h`, cell `(2, 6)`, three hits. The other thirteen are the mannequins: a 2 by 4 blit from `(X - 8, Y - 1Fh)`, picture `mannequin_4f_a` or `mannequin_4f_b` from the low bit of another `rand_byte`. Each of those also stamps three rows of cell `80h`. On this screen a cell below `81h` is blocked at `lim0` (`25h`), so the stamp is a wall. The three actors are not stamped. Binoculars skip the stamp and the radar dot. The blit still runs.

The four records, figures counted from the left:

| record | real guards |
|---|---|
| 0 | row 1 figure 4, row 3 figure 2, row 4 figure 4 |
| 1 | row 2 figure 4, row 4 figure 2, row 4 figure 3 |
| 2 | row 3 figure 2, row 2 figure 4, row 3 figure 4 |
| 3 | row 4 figure 1, row 3 figure 3, row 3 figure 4 |

Record 0 is the layout with the guard on the right of the top row, the second figure of the third row, and the right of the bottom row. The frame byte is the soldier frame. 2 faces down and 6 faces right.

While `phase` is below `phase_alert` the kind is `kind_guard_still`. `still_guard_run` returns, so he stands. The picture-list word is `kind_guard`'s. `guard_alert` rewrites him to `kind_guard` when he shares the player's cell and `place_test_keep` returns clear. Entering with `phase` already at `phase_alert` or above stores `kind_guard` immediately. Once `phase` is `phase_alert`, `alert_lasts_4f06` stores `phase_lock` on this screen, and that value is not stepped back down.

`kind_guard_still` is also three spawns on prison B3 (`spawns_prison_b3`). `spawn_put` stands those facing down. On any other pager he faces right.

## Zanzibar 1F room 02h

`gfx_id` `02h` is the room on pager `01h`, screen `00h`. `enter_room` reaches it and `arm_anthem` stores `012Ch` at `anthem_wait` and 1 at `anthem_phase`. `bgm_facility` (song `72h`) is already playing. `zone_arm` stored `area_music` `0Ah` on the way into the building, and that list plays `bgm_facility` for pagers 0 and 1.

`anthem_tick` runs from the live loop. `anthem_phase` of 1 waits until the IRQ has counted `anthem_wait` to 0, then stores `00B4h` and plays `snd_fade_music`. That is control code `F4h`: bit 4 of `vol_fade_flags` (`C640h`), the fade. `anthem_phase` of 2 waits out `00B4h`, stores 1 at `anthem_hold`, and plays `bgm_anthem` (song `82h`). In the capture `anthem_wait` is `012Ch` on the frame `anthem_phase` becomes 1, `00B3h` on the frame it becomes 2, and song `82h` is on the PSG channels the frame after `anthem_hold` becomes 1. The driver sets `anthem_run` as that song starts.

Song `82h` runs until the channels go idle. `chan_end` on PSG A sets `anthem_done` and clears `anthem_run`. `songs_tick` sees `anthem_done` and `clear_anthem` clears `anthem_phase` and `anthem_hold`. The same path calls `snd_stop_sfx` (song `05h`) and then the area stub, so `bgm_facility` is back on the music channels and song `05h` sits on two others for a few frames.

While `anthem_hold` is set and `gfx_id` is `02h`, `actors_draw` draws a soldier with a nonzero frame from offset 0 of `picture_guard`. That first frame is `0100` on `figures.png`: facing forward, arms at his sides. The walk steps and the look-around frames `08h`–`0Fh` are later groups. The frame byte keeps changing through those values, and `look_sector` still reads it, so the sight sector keeps the facing and the diagonal look. A frame byte of 0 leaves A holding the stride, and that soldier is drawn from the second group.

`at_attention` skips the step of a soldier on the player's cell, and increments `anthem_hold` when it is 1. The capture goes to 2 on the following frames and stays there until the song ends. `search_tick` and the phase-2 spawn return while the byte is set.

Leaving the room is `leave_anthem`. `anthem_phase` of 2, the fade before the anthem, jumps to `snd_fade_cancel`. `anthem_phase` of 3 clears `anthem_done` and `anthem_hold`. A sighting takes `raise_alert`, which clears `anthem_phase`.

`tape_run` stores the same `anthem_hold` and plays `bgm_anthem` from the cassette. Uses 1 through 9 are that song. The tenth is `bgm_anthem_ripped` (song `88h`): the tape is ruined. It has the notes and the length of song `82h`, 15.1 s, but the SCC streams add detune, faster slides, and other pitch envelopes, so the tune bends out of key. The drum part changes its rhythm only a little. When it ends, `songs_tick` clears the tape's record in `equip_recs`, so Snake no longer has it, and `tape_veto` refuses another play at ten. `gfx_id` `02h` refuses the tape, so this room follows `anthem_tick`. Opening the equipment menu on an item other than the tape calls `clear_anthem_done` while `anthem_hold` is set, and that clears the flag.

## Gas rooms: crouching helps

In a room full of gas the gauge loses 2 at a time, and once it is empty the life bar does. How often depends on two things: whether Snake wears the gas mask, and whether he crouches (`gas_wait_set`, bank `01`-`03`). The mask also makes the gauge twice as long. The game has the crouch in the code on purpose, with its own entry in `gas_waits`.

| Snake | Frames between losses | Gauge | Full gauge lasts about |
| --- | --- | --- | --- |
| stands or walks | 8 | `20h` | 12 seconds |
| crouches | 16 | `20h` | 25 seconds |
| wears the mask | 16 | `40h` | 50 seconds |
| wears the mask and crouches | 24 | `40h` | 75 seconds |

The frames were measured in openMSX with the gas switched on by hand in an ordinary room, crouching with the buttons. The seconds are worked out from the first losses of those runs, at about ten game frames a second, and a busier room may be slower.

Crawling counts too, since that is still `act_crouch`. Under a bench or in a duct (`act_span`) it does not: there the gas works as if he stood. Those two come from the code.

Room `2Eh`, behind the Tower, fills with gas in an alert, and its two guards wear gas masks. `room_sprites_pick` loads nothing for it, so they keep the sprites and `guards_masked` of Tower rear screen `17h`, where the door is. The gas grenade does not kill them (`gas_cloud_hit_actors`). Who comes by elevator 9 finds the room empty: only `enter_room` loads the guards of a room.

## The wind and the gas grenade

`wind_dir` (`CA61h`) is where the wind blows: 1 north, 2 south, 3 west, 4 east. `wind_select` picks how it behaves on each new screen from `wind_rooms`. Most screens start with north and `wind_random` picks a new direction every `F0h` frames. A few always have south.

The smoke of the cigarettes drifts with it, and that is how the player reads it. The terrace of Tower floor 20 (zone `0Dh` screen `05h`) has its own script: south for `FFh` frames, then north for good. After that, equipping the cigarettes sets `wind_known`, and `glider_take_off` lets the hang glider take off only with that byte set and the wind north. So the glider does not fly without the cigarettes.

A gas grenade (`weapon_gas`) leaves a cloud where it bursts (`gas_cloud_y`, `gas_cloud_x`). The edge of the gas (`gas_plume_y`, `gas_plume_x`) blows 4 pixels a frame downwind, and the hit box is a band across the whole screen at that edge. The gas mask protects Snake. The wind does not change until the gas is off the screen. In a trace the wind was 3 and the edge went from X 82 to the left border, with Y fixed.

### The flight

`glider_*` (bank `09`) flies him up the Tower's rear, swaying, screen after screen to screen `07h`, then down to the left past the lower edge. The glider's record is empty after that. In a trace of screen `07h`, `glider_y` went from `C4h` to `78h` and back down to `C1h`.

## The laser fence

Three beams close the gap in the wall on tower rear screen `0Eh`. The eight map cells between the posts are blocked while `laser_fence_on` is 1, and the beams change color every frame. The switch is on the wall of the hut behind the fence (`laser_fence_switch`): a punch there turns it off, or on again. From outside, the guard has to do it. `laser_guard_owl` waits for the owl egg to hoot (`owl_egg_state` 5). He takes it for night and switches the fence off. A child explains why (`text_child_laser_fence`): at night the place makes its own power, and the fence goes out. The map load turns it on again whenever Snake enters the zone.

## The loose snake

When the snake egg hatches, `loose_snake_step` is set. With the menu closed, one of each kind of ration is gone every `80h` frames. With the equipment menu open the snake can be seen: it crawls down and up the columns and back, and stops for `30h` frames to eat a ration it meets. With the cursor on the egg, pressing a trigger as the snake passes over it throws it out. A trace with its bytes and two B1 rations set by hand showed its way, and the rations going from 2 to 0 in two bites. It is two sprites, with two frames for each way (last row of `gfx/sprites/objects.png`), and the menu's picture of the egg stays a broken shell.

## Hollow walls

`hollow_walls` lists nine walls that a plastic explosive opens (`hollow_wall_open`): six on Tower floor 10, two in room `26h` on Zanzibar B2, and the roof door. Walls 0 and 4, 2 and 3, and 9 and 10 are the two sides of one wall and open together (`hollow_wall_backs`). `hollow_walls_open` (`DFC0h`) has a byte for each. Punching a closed one plays `sfx_hollow_wall`, not `sfx_blocked`.

Some places have no other way in. On Tower floor 10 they are screens `00h` to `06h`, seven of the nine, with rooms `33h` and `34h`. On Zanzibar B2 it is screen 2 of room `26h`. The roof door is the only way onto the Tower's roof.

## No screen is out of reach

Every screen of the 20 zones (274) and of the rooms (75) can be reached from where the game starts. This is from a script, not from play: it traced where Snake can walk and crawl (`lim0` and `lim1`, `crawl_spans`), then followed the zone edges, the doors, the elevators, the stairs, the slide, the fall from prison B1 to B3 and the hollow walls. It did not look at cards, lasers or the order of the story, so it says that a way exists, not when it is open.

## The swamp's bubbles

`bubbles` (`E000h`) is eight slots of `bubble` (`banks/ix.inc`) on Zanzibar rear screens `02h`, `03h`, `04h`, and `08h`. Each one has its own place and its own period, 1 to `10h` frames, and shows four frames of a bubble that grows and bursts. They are only a picture. Nothing tests them. Screen `09h` is swamp too and has none.

## Behind the Tower after Natasha's death

`story_natasha_dead` changes two screens of zone `0Ah`.

Screen `04h` is the bridge. Metal Gear blows it up, and from then on its middle is missing.

Screen `01h`, below it and to the right, has a fenced yard with a gate at the bottom. Once Natasha is dead (`story_natasha_dead`) the gate is gone and Snake can walk through: `tower_gate_gone` draws ground over it and clears its tiles in `cell_map`. Emulator runs with the flag clear and set show the change on both screens.

## The refuse room on Zanzibar B2

Screen `10h` has a pit with a grinder on the left. While Snake is in the lower part of the room, refuse drops from the chute at the top, one piece at a time (`trash_*`), and a bar (`pusher_x`) pushes it left from `A8h` to `40h` and into the pit, one pixel a frame. The bar goes back at two. Snake can take a piece before it falls in (`trash_touch`): it gives a random supply, like a trash bag. In a trace it was a B1 ration. It pushes Snake too: from X `3Fh` on he falls into the grinder and dies. A trace with the screen's ids written by hand, from an exterior screen, showed the bar, the refuse and the fall.

## Codec calls

Captured on pager `01h`, screen `00h`, with `bgm_facility` playing. `seq_id` 4 is the codec. Left and right step `freq_frac` as BCD. Up or down transmits: `codec_send` grows the bar and jumps to `snake_call_box_09`, which boxes `text_snake_calling` ("This is Solid Snake. Please respond..."). Step 6 waits for the box, and step 7 counts `codec_wait` from `30h` down to `codec_find_answer`.

`codec_step` runs 0, 5, 6, 7, 8, 9, `0Bh`, 4 for a call Snake makes and 0, 2, `0Ch`, 2, 9, `0Bh`, 4 for one that comes in:

| Step | Routine | What it does |
| --- | --- | --- |
| 0 | `codec_dial` | Tuning, with left and right or two number keys |
| 1 | `codec_digit_2` | Waits for the second number key |
| 2 | `codec_open` | A call comes in: the box opens |
| 3 | `codec_read_unused` | Never used |
| 4 | `codec_hang_up` | The box closes and the meter falls |
| 5 | `codec_send` | Snake calls: the box opens |
| 6 | `codec_send_type` | His line is typed |
| 7 | `codec_send_wait` | `30h` frames, then an answer or step 4 |
| 8 | `codec_answer` | The meter climbs to 9 |
| 9 | `codec_talk` | The other side talks |
| `0Ah` | `codec_talk_pause` | A pause between two texts |
| `0Bh` | `codec_talk_end` | Waits for a key |
| `0Ch` | `codec_meter_climb` | The meter climbs before a caller speaks |

Who is where (`codec_slots`). An incoming call sets the dial to the caller's entry:

| Slot | Who | Frequency | Later |
| --- | --- | --- | --- |
| 0 | Campbell | 140.85 | 140.66 after his call about the box, then 140.24 |
| 1 | Miller | 140.38 | 140.99, cut from the game (`docs/UNUSED.md`, "Carrie's call") |
| 2 | Norden | 140.40 | |
| 3 | Holly | 140.15 | 140.76 after her cell |
| 4 | Kessler | 140.93 | |
| 5 | Petro | 140.82, by tap code | |
| 6 | Marv, and Natasha when she calls | 140.51 | |
| 7 | Grey Fox | 140.27 | His list is empty, so he only calls and never answers |

Campbell's last move is a puzzle. After the crevasse he answers on 140.66 that he will send the next
frequency by tap code, and the radio starts to knock `1 4 0 2 4` (song `29h`). Calling 140.24 finds him only
once that has been heard: until then `campbell_24_found` returns, and nobody answers there.

`codec_slot_find` looks for `freq_frac` in `codec_slots` and stores the slot in `codec_slot`. `codec_slot_answer` indexes `codec_answers` with that slot and walks the trigger list. The first record whose test bytes match sets `codec_hit`. `take_rec` stores the record position in `codec_rec` and the script in `codec_script`, or rolls it from a roll table. `codec_hit` clear sends step 7 to step 4, the hangup: no answer. Set, step 8 climbs `freq_idx` to 9, and step 9 runs the script.

Of the six calls in the capture, two were answered. Both answers were rolls from the list's last record:

- 140.15 is slot 3, `answers_holly`. The `59h,7Ah` record took `roll_holly_zanzibar`, and the roll gave `text_holly_map`: Holly on the map in the command room. `codec_rec` was `8185h`.
- 140.85 is slot 0, `answers_campbell`. The catch-all record (no test bytes) took `roll_campbell`, and the roll gave `text_campbell_think_enemy`: Campbell's "think like the enemy commander, or the game's designer". `codec_rec` was `80ACh`. The speaker byte is `speaker_campbell`, not `speaker_big_boss`.

Entry 0 of both rolls is script 0. It clears `codec_hit`, so a repeat call can go unanswered. That chance is 30% for Holly and 25% for Campbell.

140.05 is in no slot, so the scan misses. 140.07 is slot 9, but `codec_answers` has eight words. Transmitting there reads index 9, `00A1h`, the bytes after the table. The walk then runs on the page-0 bytes, and `codec_rec` read `01A7h` every time. That walk ended with `codec_hit` clear, so these calls went unanswered. What it does depends on the page-0 ROM, not on this cart.

The music on 140.07 does not need a transmission. `radio_frame_go` calls `music_radio` every codec frame. With `freq_frac` `07h` and `equip_cigarettes` equipped, it sets `radio_on` once and `music_radio_song` plays one of sixteen songs, picked by `tick`. While the song plays, `freq_idx` follows the driver byte `C58Eh` through `music_radio_levels`, so the meter moves with the music. Tuning away clears `radio_on`, and `radio_song_end` restores the area song. Each of these refuses the radio:

- A live boss probe (`boss_probe_09`, see "Boss probe").
- `in_duct`.
- `phase` (an alert).
- `in_car`.
- `gfx_id` `02h` (the anthem room) or `2Ah` (the tap-code room, where `tap_code_tick` plays `sfx_tap_code`).

In this capture the cigarettes were on from the second codec session, but `gfx_id` was `02h`, the anthem room, so the radio never started. That room owns its music through `anthem_tick`. Slot 12 (`00h`) never hits, because `codec_slot_found` returns clear on 0. Slots 8, 10 and 11 hold `A0h`, `A1h` and `A2h`, which BCD stepping never reaches. Story flags rewrite slots 0, 1 and 3 (`mark_box_call`, `campbell_24_found`, `mark_carrie`, `holly_scene_end`, `codec_slots_init`).

## Boss probe

`boss_probe` (`BDB8h`, bank 0F) walks the four `bosses` (`D800h`) boss slots and returns the first nonzero result in `B`. `boss_probe_one` picks a test by boss kind:

| Kind | Result |
|---|---|
| `boss_heli` | 1 or 3 by state on screens `10h`–`13h` |
| `boss_metal_gear`, `boss_pettrovich`, `boss_grey_fox`, `boss_big_boss` | 2 on Snake's cell (`actor_cell`) |
| `boss_black_color` | 1 or 3 by state on his cell |
| `boss_running_man` | 2 in `gfx_id` `29h` |
| `boss_night_sight` | 2 on `zone_tower_floor_30` |
| `boss_red_blaster` | 1 on `zone_tower_floor_30` |
| `boss_predator` | 1 or 3 by state on cells 4–5 by 4–5 |
| `boss_ultrabox` | never |

The result has two consumers:

- `alert_new_screen` takes `boss_ends_alert` in alert phases 1 and 2. A result of 1 is `alert_end`, 2 is `alert_off_quiet`, and 3 is `alert_off_redraw`, so a boss fight here ends the alert.
- `music_radio` refuses the 140.07 radio on any nonzero result.

Night Sight's test cannot fire. `bosses_load` reloads the slots on every zone, and only prison B1 (`boss_load_prison_b1`) loads him. Floor 30 loads Red Blaster (`boss_load_tower_30`), whose entry is the same floor test. The kind values come from the load records in bank 38, not from the names, so this is not a label mix-up. I am highly certain of the code path. I am moderately certain that nothing else stores his kind into a `bosses` (`D800h`) slot: no named store or direct `bosses` (`D800h`) write does, but computed `ix` stores were not all checked. The intent is unknown. The entry is in `docs/UNUSED.md`.

`in_duct` (`CA64h`) is set while Snake is in the ventilation duct into a building: Zanzibar exterior screens `0Ah` to `0Ch` (`cell0` 5) and Tower exterior screens `03h` and `04h` (`cell0` 2). `duct_check` recomputes it on each new screen. In the duct:

- The radar is not drawn.
- Entering ends an alert and plays `sfx_duct_beat`. `bgm_duct` joins it after 3 seconds.
- `equip_veto` and `tape_veto` refuse items.
- `music_radio` refuses the radio.

The way in and out is `duct_check`, `duct_enter`, and `duct_radio_closed`.

## Hamsters and the trash bag

`kind_hamster` (`12h`) is the Zanzibar hamster. All eleven are in `spawns_room_39`, packed into one cell of room `39h` (Y `38h`–`80h`, X `40h`–`78h`, byte 4 counting `00h`–`0Ah`). `hamster_tick` runs their walk only in `gfx_id` `39h`. Screen 1 sets `hamster_phase` to 1 (`hamster_arm`). Back on screen 0, `hamster_lure` raises it to 2 and starts every hamster at state 4 when all of these hold:

- Snake is standing, not crouched.
- `equip_ration3` is equipped. Its caption lists cheese.
- The ration is not `frozen`.

`hamster_run` then walks them toward X `5Ch` and off the bottom (Y at least `B8h`), and `hamster_out` counts each one that leaves. Once all eleven are out, `hamster_tick` sends one back every `10h` frames (`hamster_wait`, `hamster_back`), at state 8 from (`4Ch`, `60h`). A hamster on Snake's cell plays song `24h` (`hamster_touch`). When no CE00 actor is left, `hamsters_left_check` clears `story_hamsters_left`, and `load_room_spawns` stops arming the room. The table that picks the list is `room_spawn_lists` (bank 38), which arms room `39h` at `CE00h` and every other room at `D300h`. Leaving the room clears `hamster_phase`.

Norden's `text_norden_hamster` names them: a poisonous variant of the hamster, wary of people, that eats cheese, so cheese lures it out. It is a record in `answers_norden`, the slot 2 list (140.40), on test bytes `46h,49h`. The 24h-script table at `800Ch` holds it too. The hamster is row `1200` on `objects.png`.

`kind_trash_bag` (`18h`) is the bag at `1800` on `objects.png`. No spawn record makes it. `bag_take`, a `guard_run` state, clears `bag_slot` (`D2C0h`, CE00 slot 13h), stores the kind with `hits` `FFh`, and runs `actor_colors_load`. `bag_put_down` later clears it. `bag_follow` makes it follow actor slot 7, with X `10h` to the right. On Zanzibar 4F that is `kind_guard_4f16`, the guard who carries it. `plot_near` leaves it off the radar. What drops out of the chute on Zanzibar B2 screen `10h` is not this actor. It is a piece of refuse with bytes of its own (`trash_*`), see "The refuse room on Zanzibar B2".

## Three guards on Zanzibar 4F

`kind_guard_4f16`, `kind_guard_4f02`, and `kind_guard_4f08` (`banks/kind.inc`) are the last three CE00 soldier ids. Each is one record in `spawns_zanzibar_4f`, the zone 04 list.

| Kind | Screen | Cell | Position | `guard.route` |
|---|---|---|---|---|
| `kind_guard_4f16` | `16h` | `(5, 7)` | `(B0h, 10h)` | 7 |
| `kind_guard_4f02` | `02h` | `(1, 7)` | `(8Eh, 2Eh)` | 4 |
| `kind_guard_4f08` | `08h` | `(2, 8)` | `(34h, 8Eh)` | 5 |

`kind_guard_4f02` is Natasha in uniform. `spawn_natasha` removes her unless `story_told_marv_czech` is set and `story_natasha_dead` is clear, so she appears after Pettrovich's call that Marv speaks only Czech and Slovak, and never after the bridge. The calls that follow say there are no women soldiers in the fortress, and to wait where only a woman can go.

All three dispatch through `guard_run`, the same handler as `kind_guard`. `actors_draw` draws them from `picture_guard`, and `actor_colors` takes `guard_colors`, both of which are his. The walk is the ordinary soldier.

`boss_colors` is the other colour table, the one `boss_sprites` uses for a D800 actor. Kind byte 6 there is `boss_red_blaster` (`sprite_colors_red_blaster`), byte 8 is `boss_pettrovich` (`sprite_colors_pettrovich`), and byte 9 is `boss_grey_fox` (`sprite_colors_grey_fox`). Those streams are not the 4F soldiers' walk.

`kind_guard_4f02`, Natasha, is not drawn, and she is not a radar dot, while `natasha_away` (`D441h`) is set. `natasha_in_toilet`, a `guard_run` state, sets that byte, and `natasha_comes_out` clears it. `kind_guard_4f08` is left off the radar in a `gfx_id` room other than `18h`. A hit on either plays `sfx_hit`, as on any guard (`actor_hurt`).

The remote missile stores byte 6 on its `shots` (`CB80h`) slot, and the Jerry 2 mouse stores byte 8 on that slot. Those are the weapon actors, not these spawns.

## Zanzibar 1F screen 0Dh

The map sheet leaves this room empty. The floor metatiles have no figures. `figures_draw` blits them, from `figure_places_0d`, at the same moment as the 4F room.

Five positions, `(Y, X)` of the blit origin. The left column is X `08h`, at Y `70h` and `90h`. The right column is X `68h`, at Y `50h`, `70h`, and `90h`. The right column starts higher, so the uppermost figure is a dummy. The upper figure on the left is the guard.

That one is the `kind_guard_still` record in `spawns_zanzibar_1f`, cell `(3, 9)`, position `(70h, 10h)`. The blit origin is 8 pixels to the left of that X, the soldier's usual anchor, and the Y byte is the same. He faces right. The other four are only the blit. Every figure, including his, also gets the three-row `80h` wall stamp. On this screen `lim0` is `35h`, so cell `80h` is blocked.

The picture changes with `C`. It starts at 1, so the two on the left use `figure_1f_b` and the three on the right use `figure_1f_a`.

Screen `08h` is the same blit with ten figures and no actor. `figure_places_08` is two columns, X `08h` and X `68h`, five rows from Y `08h` to `88h`. The first five use `figure_1f_b` and the second five use `figure_1f_a`.

## Collapsing floors

`collapse_list` (bank `0A`, `A61Bh`) is 22 records of zone, screen, and a packed point, ended by `FFh`. The high nibble, kept in place, plus 1 is `pos_y`. The low nibble times 16 is `pos_x`. `collapse_init` copies the two records for this screen into the slots at `collapse_slots` (`E070h`) and `E078h`. A third record would overwrite the second. The tower stairs load only while `stair_step` is 6. `enter_room` clears both slots. Byte 0 set means the slot is live. `ground_collapse` walks them from `ground_taken` while `gfx_id` is 0, and `collapse_box` is the hit.

State 0 is the closed floor. The player, or the mouse at `shots` (`CB80h`), entering the 32 by 32 saves that rectangle on the hidden page at `(C0h, 90h)` and plays `sfx_collapse` (song `45h`). State 1 counts from `10h` down by 2. Each frame the 32 by 32 at page 3 `(E0h, A0h)` is copied to a scratch at `(E0h, 90h)`, and a strip of the saved floor as wide as the count is laid over each side. Seven frames are stamped onto the floor. `collapse_hidden` skips that stamp while `dark_4f_05` is set, and while `dark_3f_10` is set on 3F screen `10h`. Night vision never skips it. State 2 is open. `redraw` copies the page-3 picture back. The inner box is inset by 4 and is 24 by 24. The mine inside it keeps the fall from running. Prison B1 screen `05` stores `20h` at `bosses+020h+actor.state` (`D821h`) and leaves the slot open. Every other zone stores `act_hole` and clears the slot. The `1Ah`/`1Bh` floor leaves `expose` at 0, so the next `hole_tick` is `act_death_wait`.

Zanzibar 4F screen `05` is cell `(2, 5)`, the left room of that row. `dark_4f_05` (`CACCh`) is stored as 1 by `zone_arm` and nothing clears it. On a redraw `dark_room_check` wipes the `C0h` by `C0h` playfield. Night vision takes `colors_dark_screen` instead, so the room shows, and the opening is stamped. `pin_in_dark` carry blacks a pin's rectangle on the same test. `lim0` is `25h` and `lim1` is `81h`. The floor you walk is cells `1Ah` and `1Bh`. Metatile row 3, `C8 C9 C9 C9 CA CB`, is a solid stripe at Y `60h`–`7Fh`. The outer walls and the bottom row are solid too. The crawl at `BC74h` is the way through the stripe: screen `05`, Y `5Fh`–`A0h`, and `pos_x` snapped to `90h`.

The two floors are on the open checkerboard under that stripe. Neither is a special map tile.

| packed | (Y, X) | where |
|---|---|---|
| `094h` | `(91h, 40h)` | lower chamber, left of center |
| `099h` | `(91h, 90h)` | bottom right |

The outer box is 32 by 32 from that point. The fall box of the bottom-right floor is Y `95h`–`ACh` and X `94h`–`ABh`. The crawl snaps X to `90h`, the left edge of that outer box, four pixels short of the fall.

The other records use the same boxes. `(Y, X)` is the loaded point.

| zone | screen | (Y, X) |
|---|---|---|
| 3F | `10h` | `(41h, 20h)`, `(81h, 20h)` |
| 3F | `11h` | `(61h, 80h)` |
| B1 | `00h` | `(31h, 40h)` |
| B1 | `01h` | `(41h, 20h)` |
| B1 | `03h` | `(91h, 10h)` |
| B1 | `05h` | `(31h, 30h)` |
| B1 | `07h` | `(21h, 10h)` |
| B1 | `08h` | `(61h, 60h)`, `(61h, 80h)` |
| B3 | `01h` | `(11h, 70h)` |
| B3 | `03h` | `(11h, 90h)` |
| B3 | `04h` | `(91h, 50h)` |
| B3 | `06h` | `(91h, 80h)` |
| tower floor 30 | `04h` | `(51h, 70h)` |
| tower stairs, flight 6 | `00h`, `01h` | `(51h, 40h)`, `(51h, 60h)` |
| prison escape | `05h` | `(71h, 70h)` |
| prison B3 | `10h` | `(31h, 60h)` |
| prison B1 | `05h` | `(71h, 40h)`, stores `bosses+020h+actor.state` (`D821h`) |

## Steps and ladders

Snake does not climb the short steps while he crawls, nor in the cardboard box. On his feet and under the bucket he does. `steps_ahead` (bank `0B`) compares the tiles ahead with the ones the steps are drawn from:

| Where | Tiles |
| --- | --- |
| Zanzibar 1F, screens `03h`, `05h`, `06h`, `0Fh`, `10h`, `12h` | `2Ch`-`31h` |
| Zanzibar B2, screens `0Ch`, `1Ch`, `1Eh`, `1Fh`, `20h` | `12h`-`13h` |
| Zanzibar rear, the steps to the houses on `09h` and `0Ch` | `96h`-`97h`, `9Ch`-`A1h` |
| Behind the Tower | `98h`-`9Fh` |

Tried in openMSX on Zanzibar 1F screen `03h`, walking up from Y `82h` (130) to the ladder: on foot and under the bucket he got to the top (Y 39), in the box he stopped at Y 94, and crawling at Y 114. On Zanzibar B2 the box and the bucket also stay out of the water (`water_ahead`).

## The owl egg

Once Snake has it (`owl_egg_start`), it cracks after `600h` frames, cracks further after `300h` more, and the owl is out `80h` frames later. From then on it hoots every `110h` frames, but only while it is the equipped item. The guards hear the hoot, and `story_owl_hooted` is set. The times are read from bank `0B`, `owl_egg_whole` to `owl_hooting`.

## Zanzibar rear paths

Screens `02h`, `03h`, `04h`, `08h`, and `09h` are the swamp south of the desert, cells `(1, 7)`, `(1, 8)`, `(1, 9)`, `(2, 8)`, and `(2, 9)`.

There is a path through the water, and nothing on the screen shows it. `swamp_path_lay` (bank `0F`) puts tile 0 in `cell_map` along it when the screen is drawn. On tile 0 Snake wades. Beside the path he sinks (`swamp_tick`): `expose` starts at 16 and loses 1 every 8 frames, and at 0, after about 120 frames, he drowns. A step back onto the path fills `expose` up again, so he can feel his way: walk off, and turn back at once if he starts to sink.

The path as the code lays it, one sign for 16 by 16 pixels. Screen `09h` has only a short piece at its left edge.

```
               screen 08h     screen 09h
               ............   ............
               ............   ............
               ............   ##..........
               ............   ............
               ..##........   ............
               ..#####.....   ............
               ............   ............
               ............   ............
               ..########..   ............
               ..####...#..   ............
               .........#..   ............
               .........#..   ............

screen 02h     screen 03h     screen 04h
............   .........#..   ....##......
............   .........#..   ....##......
............   ...#######..   ....##......
.....####...   ...#........   ....######..
...###..####   ####........   .........#..
...#....#...   ............   ......####..
...#....#...   .........###   ####..#.....
...##.......   .........#..   ...#..#.....
....#.......   .........#..   ...#........
....########   ############   #...........
............   ............   ............
............   ............   ............
```

A crawl, the cardboard box, and the bucket stop at the edge of the swamp and cannot go in, not even on the path.

`probe_group` stores the three open cells of the probe at `probe_tiles` (`CAEDh`). `step_blocked` reads them. `act_span` returns clear. `act_crouch` runs `steps_ahead_go` and then `swamp_ahead_go`. The box runs `steps_ahead_go` and `water_ahead_go`, then `swamp_ahead_go`. The bucket runs `water_ahead_go`, then `swamp_ahead_go`. Any other state returns clear, so a standing walk never takes the test. Carry makes `try_move` reject the step.

`swamp_ahead_go` runs only on this zone, with `gfx_id` 0, on those five screens. Carry when one of the three tiles is swamp or the grass at its edge. Free: `04h`-`05h`, `10h`-`16h`, `20h`-`2Fh` except `2Ah`, `37h`-`42h`, and `4Bh` and above. Not free: `00h`, which is the hidden path, `01h`-`03h`, `06h`-`0Fh`, `17h`-`1Fh`, `2Ah`, `30h`-`36h`, and `43h`-`4Ah`. The water is the low ids, mostly `01h`. The banks and most of the grass are free.

`steps_ahead_go` on this zone carries on `96h`-`97h` or `9Ch`-`A1h`. A crouch or the box hits that before `swamp_ahead_go`. The bucket does not. Those cells are `4Bh` and above, so `swamp_ahead_go` alone would let them through.

Screen `02h` leaves free the bank under the north trees and the bank inside the west trees. Screen `03h`, the next screen east, leaves only the northwest corner free, where those banks meet. The rest of it is water. Screen `08h`, north of `03h`, keeps the north bank and two grass ledges on the west, between the bushes. Screen `04h` keeps the lip under the northeast trees and the southeast grass. The grass row against the water is `30h`-`36h` and `44h`, which is not free. Screen `09h` keeps the hut floor and the ground in front of it. The water on the west side is not free. The doorway is a 3 by 3 of `96h`-`97h` and `9Ch`-`A1h`, so a crouch or the box stops there and the bucket does not.

## Sound ids checked

The stem comes from the callers. A sound with more than one use is named for the main one, or for what the uses share, and its row lists the rest. `snd_` marks the ids that only silence something. The preview name follows the label (`tools/psgplay.py`). Naming a stem renders that id and replaces `snd/sfx/NN_sfx.ogg` (or `snd/music/NN_bgm.ogg`) in the same edit. Banners in `banks/bank_01_02_03.asm` are the detail.

| id | stem | callers |
|---|---|---|
| `01h` | `snd_silence` | Everything stops: eight empty streams at priority `FFh`. A new game mode, a scene's start, and the cassette before its tune. |
| `02h` | `snd_stop_all` | The same at `E0h`. The 140.07 radio, before its song and when it is tuned away. |
| `03h` | `snd_stop_music` | The six music channels alone. `black_color_kneel` leaves it as the area's song, so the room stays quiet. |
| `04h` | `snd_stop_loop` | The two effect channels at priority `90h`. Ends a loop: the duct beat, the mouse. |
| `05h` | `snd_stop_sfx` | The two effect channels at priority `E0h`. Ends any effect: the tap code, the radio noise, the elevator. |
| `07h` | `sfx_duct_beat` | The beat of the duct music. It uses PSG C and SCC 1, the two channels `bgm_duct` (`7Eh`) leaves free, and nothing stops it when `7Eh` starts, so the two play together. It starts alone and `7Eh` joins after 3 seconds. It starts again when the radio closes in a duct. On the bridge it plays alone, until Metal Gear shoots. |
| `09h` | `sfx_punch` | `ahead_free` when a punch's cell is open, and `grey_fox_throw_punch` from an actor timer in `grey_fox_punch`. A landed hit is `sfx_hit` (`13h`). A punch into a plain blocked cell is `sfx_blocked` (`0Ah`). Carry from that test plays `47h`. |
| `0Eh` | `sfx_throw` | A grenade is thrown, by Snake or by Red Blaster. |
| `12h` | `sfx_crouch` | `begin_crouch`, the end of `slide_tick`, and the end of `duct_fall_tick`. |
| `14h` | `sfx_explosion` | An explosion on Snake's screen. |
| `15h` | `sfx_explosion_2` | An explosion on a screen next to Snake's, and a naval mine. |
| `17h` | `sfx_place` | A free slot for the plastic explosive (`use_plastic`), the mine (`use_mine`), or the camouflage mat (`use_camo`). A refused placement is `sfx_refuse` (`5Ch`). |
| `1Bh` | `sfx_search_end` | `search_count` when the phase-1 countdown at `search_left` (`D42Bh`) reaches 0. `alert_new_screen_search` then clears `phase`. |
| `1Dh` | `sfx_mg_shot` | `guard_fire` plays it instead of `sfx_gunfire` while `bosses` (`D800h`) is kind 2 (`boss_metal_gear`). That load is prison B3 (`boss_load_prison_b3`). Metal Gear plays it on screen `08h` when `metal_gear_launch` starts a `metal_gear_shots` (`D4C0h`) object. `blast_scene_shot` plays it as its first scene step. Zone `0Ah` loads kind 7 (`boss_load_tower_rear`), so a shot there stays `sfx_gunfire`. That zone's spawn list has one kind 7, cell `(4, 9)`, screen `0Eh`. Screens `10h`, `11h`, `0Bh`, and `0Ch` have no spawn. On entry the zone copies outdoor-mine records (byte 0 = 1) onto screens `00h` and `01h`, cells `(1, 6)` and `(1, 7)`, and that copy plays nothing. A mine the player places is `17h`. |
| `1Eh` | `sfx_step_jungle` | A step in the jungle behind the Tower (`floor_sound_play` index 6), and Predator's footsteps. |
| `1Fh` | `sfx_step_swamp` | A step in the swamp (`floor_sound_play` index 5). |
| `20h` | `sfx_sand` | `floor_sound_play` index 4, surface class 4. Zanzibar rear screens `0Eh` and `0Fh` on every step. Tower rear on tiles `01h`–`02h` and `11h`–`18h` while `cell0` is below 4 and `cell1` is below 8. Holly's line `text_holly_sand` is this sand. |
| `21h` | `sfx_missile` | The remote missile and the Stinger leave. |
| `22h` | `sfx_select` | `menu_close` for a chosen item, `discard_weapon`, `discard_apply_equip`, `medicine_use`, and `holly_handgun_give` when the handgun is granted. Eating a ration is `4Dh`. |
| `23h` | `sfx_gas` | The nerve gas in Running Man's room. `running_man_talk_2` in the `gfx_id` `29h` actor, once the message box returns. His `text_running_man_gas` asks if Snake can hear the sound and calls it nerve gas. |
| `24h` | `sfx_squeak` | `hamster_touch` when a `kind_hamster` shares Snake's cell, and `use_mouse` when `weapon_mouse` (Jerry 2) is set down at `shots` (`CB80h`). PSG C and SCC 1 trill between periods `14h` and `2Dh`, several kHz, for 1.4s. Both callers are rodents. |
| `25h` | `sfx_sneeze` | Snake sneezes, while he has the cold (`sneeze_tick`). |
| `26h` | `sfx_owl` | The owl egg's third frame. `owl_quiet` plays it when `equipped_item` is the owl egg, and that step arms `noise_wait`. |
| `27h` | `sfx_conveyor` | A conveyor belt runs (`belts_draw`). |
| `28h` | `sfx_tap_code` | `tap_code_tick` once on `gfx_id` `2Ah`, screen 0, and stores the latch at `tap_code_on` (`CADEh`). `mark_petro_called` sets `story_petro_called`, clears the latch, and the room stops. `play_binoculars` plays it again on F3 from the binoculars seq (`0Ch`) after `look_tick` has set `pan_moved` (`CB62h`), while the latch is still set. The code never names who is tapping. `song_28` repeats one knock `6,1`, `6,4`, `7,5`, `7,3`, `6,2`. `fixed_len` `28h` (40 frames) is the gap inside a pair and `50h` (80 frames) is the gap between pairs. On the 7-row tap chart, rows 6 and 7 the digits, those pairs are `1 4 0 8 2`. No dialogue says 140.82. The frequencies the dialogue gives are 140.15, 140.38, 140.40, 140.51, 140.76, 140.85, 140.93, and 140.99. |
| `29h` | `sfx_tap_code_campbell` | Campbell's tap code on 140.66 (`freq_tap_code_check`): the knocks of song `28h` with the counts `6,1`, `6,4`, `7,5`, `6,2`, `6,4`, which is `1 4 0 2 4`, his next frequency 140.24. |
| `2Bh` | `sfx_key_tone_1` | Number keys 0, 1, 4, and 7 on the radio (`number_key_tone`). |
| `2Ch` | `sfx_key_tone_2` | Number keys 2, 5, and 8. |
| `2Dh` | `sfx_key_tone_3` | Number keys 3, 6, and 9. |
| `2Eh` | `sfx_transceiver_cutoff` | `freq_sound_check` when `freq_idx` passes 8, and `truck_enter` on a truck entry. |
| `2Fh` | `sfx_truck_move` | `truck_ride_box_a_end` in the truck ride (`truck_ride_tick`), as the first box closes and before the shake. |
| `30h` | `sfx_truck_stop` | `truck_ride_shake` in the truck ride, when the screen shake ends. |
| `31h` | `sfx_bucket` | The bucket scrapes over the floor as Snake moves under it (`bucket_tick`, `step_done`). |
| `32h` | `sfx_tank` | `tank_run` while `kind_tank` shares the player's cell. One caller. |
| `33h` | `sfx_pusher` | The refuse bar on Zanzibar B2 screen `10h`, each frame it moves. |
| `34h` | `sfx_roadblock` | `roadblock_damage`, each time a hit is spent. The clearing hit also plays `56h`. One caller. |
| `35h` | `sfx_pump` | A low hum with chirps, on entering room `26h` on Zanzibar B2 by its middle screen (`pump_sound`, `cell1` 7). The child is on the screen to the west and Holly is held on the one to the east. In her call (`text_holly_caught_04`) she hears an elevator on her left, something like a pump on her right, and running water in front and behind. The game shows no pump, so the link is from her words and the place. |
| `36h` | `sfx_heli_near` | `heli_sound` while `boss_heli` (`D800h` kind 1) shares the player's cell on a screen at or above `10h`. Any other cell on those screens plays `37h`. |
| `37h` | `sfx_heli_far` | `heli_sound` on screens `10h` and up while `boss_heli` is on another cell. |
| `38h` | `sfx_sonar` | `sonar_begin` and `sonar_restart`, when a square starts. The catch is song `8Eh` (`bgm_spotted_sensor`), shared with kind `15h` and the infrared beams. |
| `39h` | `sfx_click` | The binoculars go to another screen (`look_go`), and an empty gun (`weapon_click`). Scene 9 opens with it, as Snake runs out of ammunition. |
| `3Ah` | `sfx_shot_silenced` | `shot_sound` when the suppressor is set, in place of `sfx_shot`. That shot does not call `noise_make`. One caller. |
| `3Bh` | `sfx_pigeon_flap` | The pigeon flaps on Snake's screen. |
| `3Ch` | `sfx_step_hall_1` | A step on Zanzibar 4F and on screen `00h` of prison B1 (`floor_sound_play` index 1). Prison B1 has a different one on each of screens `00h` to `03h`, and Night Sight's steps use the same four, so the ear tells which screen he is on. |
| `3Dh` | `sfx_step_hall_4` | The same on screen `03h` (index 2). |
| `3Eh` | `sfx_step_hall_2` | The same on screen `01h` (index 3). |
| `3Fh` | `sfx_error` | A disk or SRAM error and a wrong password. The ending uses it too, as the MSX screen comes on (`msx_screen_on`). |
| `42h` | `sfx_item_drop` | A pin has just been placed. `boss_end_drop` as `boss_black_color`, `boss_running_man`, `boss_predator`, and `boss_grey_fox` are cleared (`pin_card2`, `pin_card3`, `pin_card8`, and `pin_cartridge`). `ultrabox_card_drop` when a script drops `pin_card7`. Taking the pin is `sfx_pickup`. |
| `43h` | `sfx_heli_gun` | One round of a helicopter's burst: the boss, and the one that comes for Snake and Holly. |
| `44h` | `sfx_acid_fill` | The ration goes into the acid (`acid_fill`). |
| `45h` | `sfx_collapse` | `collapse_slot`, when a 32 by 32 floor is entered and the opening starts. One caller. The fall afterwards is `bgm_death` (`8Dh`). |
| `46h` | `sfx_switch` | A switch clicks: the elevator buttons, the laser fence, a light, a card door, the cassette player, the lighter. |
| `47h` | `sfx_hollow_wall` | Punching a hollow wall that is still closed (`ahead_tail`). |
| `48h` | `sfx_damage_low` | `boss_hurt_sound` when a hit leaves `hits` at or above the line: `18h` for kinds 6, 8, and `0Ah`, otherwise 8. `boss_colors` flashes palette `07h`, white in the common field palettes. `metal_gear_foot_blast` and `heli_stinger_hit` play it on every non-final count of `bosses+actor.hits` (`D810h`), with no line. `heli_stinger_hit` is a kind-1 actor at `bosses` (`D800h`) hit by the kind-5 actor at `shots` (`CB80h`). A killing hit plays neither. A spawn below kind `10h` stores 3 hits and never reaches this side. |
| `49h` | `sfx_star` | Black Color throws a star. |
| `4Ah` | `sfx_black_color_change` | Black Color changes, before the fight. |
| `4Bh` | `sfx_black_color_move` | Black Color flickers over to another spot (`black_color_pick_spot`). |
| `4Ch` | `sfx_night_sight_shot` | Night Sight's shot, in place of `sfx_gunfire`. |
| `4Dh` | `sfx_recover` | `heal_use` when a ration is eaten, and `boss_reward` when the kill raises rank. |
| `4Eh` | `sfx_damage_high` | `boss_hurt_sound` when a hit leaves `hits` above 0 and below the `48h` line. `boss_colors` flashes palette `0Ah`, red in the common field palettes. Only bosses take these two: a guard's hit is `sfx_hit`. A killing hit plays neither. |
| `4Fh` | `sfx_gas_mark` | `gas_mark_blink`, on one phase of the blinking GAS sign. `oxygen_tick` counts `player_oxygen` down with no sound. |
| `50h` | `sfx_beret_stop` | The green beret stops on Snake's screen, before turning to look (`beret_stop`). The crouch is `12h`. |
| `51h` | `sfx_run` | Running Man's steps on Snake's screen, and the green beret at a run. |
| `52h` | `sfx_run_far` | Running Man's steps on another screen. |
| `53h` | `sfx_sinking` | Sinking. `swamp_tick` on the Zanzibar rear swamp (screens `02h`, `03h`, `08h`, the low right of `04h`, and part of `09h`) while the tile is `01h`–`03h`, `06h`–`0Fh`, or `17h`–`2Ah`. `expose` at least `11h` becomes `10h` and the song plays; every eighth tick counts it down and plays it again. At 0 the death is `bgm_death`. `sink_tick` plays it every frame of `act_sink`, which `sink_step` enters from a box on prison B3 screens `05h`, `07h`, and `09h`, prison B1 screen `04h`, or `gfx_id` `38h` screen 1, when the player is in the box without the B1 ration, or with it while `frozen`. `mouse_sinks` plays it once when kind 8 is in that box. |
| `54h` | `sfx_heli_crash` | The wreck of the helicopter comes down (`heli_debris_fall`). |
| `55h` | `sfx_tank_turn` | The tank ends a leg of its route that has `leg_sound` set. |
| `56h` | `sfx_roadblock_break` | `roadblock_break`, when the fourth hit clears the line. One caller. |
| `57h` | `sfx_pigeon_coo` | The pigeon turns another way on Snake's screen. |
| `58h` | `sfx_empty_58` | Empty, no caller. |
| `59h` | `sfx_ultrabox_coming` | Grey Fox's call in the elevator (`text_ultrabox_call_06`) asks if Snake can hear that sound, and it plays as the call ends: Ultrabox, on the roof of the car. |
| `5Ah` | `sfx_ultrabox_jump` | One of Ultrabox jumps. |
| `5Bh` | `sfx_glider_land` | `glider_descend`, when the hang glider comes down. |
| `5Ch` | `sfx_refuse` | Every refusal: the weapon and equipment menu vetoes, `use_refused_sound`, a placement with no free slot or `weapon_used` (`D752h`) clear, `look_go` at its limit, `weapon_fire_test`, and `use_remote`, `use_mouse` and `use_gas` on screen `08h`. |
| `5Dh` | `sfx_pigeon_flap_far` | The pigeon flaps on another screen. |
| `5Eh` | `sfx_drip` | `drip_tick` only, on a slow tick, on foot, outside a gfx room. Pager 6 except screens `07h` and `10h`. Pager 8 on screens `0Ah` through `0Fh`. The water droplet. |
| `5Fh` | `sfx_empty_5f` | Empty, no caller. |
| `60h` | `sfx_flame` | The flame of the lighter and the spray can. |
| `61h` | `sfx_trash_land` | A piece of refuse from the chute lands in front of that bar. |
| `62h` | `sfx_wall_open` | A plastic explosive opens a hollow wall. |
| `63h` | `sfx_step_hall_3` | The same on screen `02h` (index 7). |
| `64h` | `sfx_catch_fire` | Metal Gear's blast sets Snake on fire (`metal_gear_blast_over`), and later Big Boss catches fire. |
| `65h` | `sfx_metal_gear_step` | Metal Gear's steps in the fight (`metal_gear_walk`). |
| `66h` | `sfx_water` | The water under Snake got deeper or shallower (`water_depth_set`). |
| `67h` | `sfx_gas_cloud` | A gas grenade bursts. |
| `68h` | `sfx_predator_cloak` | Predator turns invisible, or back (`predator_cloak_sound`). |
| `69h` | `sfx_elev_arrive` | `ambush_dark`, when the blank ends and the screen comes back on with the doors open. `ambush_ride` runs only while `boss_progress+10` (`D88Ah`) is `FFh` and `rec_card7` (`D69Ch`) is set. `card7_missed_give` stores that pair on tower floor 1. The camera's sighting is song `8Eh` (`bgm_spotted_sensor`), shared with a sonar catch and an infrared hit. |
| `6Bh` | `bgm_unused_6b` | A whole song that nothing plays. |
| `6Ch` | `bgm_zanzibar_b2` | The area theme of Zanzibar B2. |
| `6Dh` | `bgm_tower` | Inside the Tower, once the helicopter is beaten. |
| `6Eh` | `bgm_unused_6e` | A whole song that nothing plays. |
| `6Fh` | `bgm_tower_late` | Inside the Tower after Natasha's death and again after Pettrovich's. Also Zanzibar 3F and 4F while `7Ch` is the way on. |
| `70h` | `bgm_zanzibar_late` | Most of the Zanzibar building, from Black Color's end on. |
| `71h` | `bgm_zanzibar_3f_4f` | Zanzibar 3F and 4F at first. Later also behind the building and on B3. |
| `72h` | `bgm_facility` | `area_music` `0Ah` for pagers 0 and 1, stored by `zone_arm` on the first entry to the building. `back_scene_music` when `scene_music_wait` (`CAE4h`) reaches 0. `petro_scene_end` leaves the stub in `song_due`. |
| `73h` | `bgm_glider` | The hang glider's flight. `glider_landed` waits for its end (`glider_song_over`). `music_radio_song` can also pick it. |
| `75h` | `bgm_empty_75` | Empty, no caller. |
| `76h` | `bgm_boss_fight_1` | A boss fight. The table below has who. |
| `77h` | `bgm_boss_fight_2` | A boss fight. The table below has who. |
| `78h` | `bgm_boss_fight_3` | A boss fight. The table below has who. |
| `79h` | `bgm_boss_fight_4` | A boss fight. The table below has who. |
| `7Bh` | `bgm_alert_no_backup` | An alert where no more guards come (`no_hunters_here`): the Tower stairs, screens `00h` to `03h` of floor 10, and `00h` of floor 20. |
| `7Ch` | `bgm_waterway` | Zanzibar B3 and behind the Tower, from the news about Marv to Natasha's death: through the waterway to the bridge. |
| `7Dh` | `bgm_outdoors` | Past the forest, the Tower's terrace and roof, where the hang glider landed, and the talk at the bridge (`theme_outdoors_on`). |
| `7Eh` | `bgm_duct` | The ventilation ducts into the Zanzibar building and the Tower (`in_duct`). |
| `7Fh` | `bgm_tail` | Following someone: the green beret through the forest, and Natasha in uniform on Zanzibar 4F (`theme_tail_on`). |
| `80h` | `bgm_zanzibar_2f_b1` | Zanzibar 2F and B1 at first. Also in front of the Tower until Snake has card 4 or the blue card, and rooms `31h` and `39h` (`theme_2f_b1_on`). |
| `81h` | `bgm_bad_call` | A call or a meeting that brings trouble: before Ultrabox, Night Sight, Grey Fox, and Pettrovich, and when Holly is caught. |
| `82h` | `bgm_anthem` | `anthem_tick` in `gfx_id` `02h`, after the `F4h` fade. The cassette's first nine uses (`tape_run`). The tenth is `bgm_anthem_ripped`. `anthem_run` is set while either song is the one the driver started, and `anthem_done` is set when its PSG A ends. |
| `84h` | `bgm_boss_talk` | What a boss says before the fight, once `bgm_boss_intro` has ended: Black Color, Running Man, Red Blaster, Predator, Ultrabox, Pettrovich, and Big Boss. Metal Gear has it after song `A1h`. The helicopter has `91h` instead. |
| `85h` | `bgm_slide_down` | Snake slides down to a lower floor (`slide_start`). |
| `86h` | `bgm_boss_explosion` | A beaten boss explodes. The area theme comes back at its end (`boss_explosion_over`). |
| `87h` | `bgm_long_ride_end` | The long elevator ride ends. |
| `88h` | `bgm_anthem_ripped` | The cassette's tenth use (`tape_run`). Song `82h` detuned and sliding, a ruined tape. |
| `89h` | `bgm_grey_fox` | Grey Fox, after Metal Gear is destroyed. Big Boss's first words have it too. |
| `8Ah` | `bgm_long_ride` | The long elevator ride down after Ultrabox, with card 7. |
| `8Bh` | `bgm_glider_launch` | The hang glider takes off. `bgm_glider` follows. |
| `8Ch` | `bgm_spotted` | A guard has seen Snake. The alert's song follows. Tower floor 10 screen `03h` plays it on entry. In scene 7 it is a false alarm: Holly comes up behind Snake. |
| `8Eh` | `bgm_spotted_sensor` | A camera, the sonar, or an infrared beam has found Snake. The alert's song follows. |
| `8Fh` | `bgm_empty_8f` | Empty, no caller. |
| `90h` | `bgm_title` | The title has come together. |
| `91h` | `bgm_helicopter` | The helicopter turns up, in place of `bgm_boss_intro`. The one that comes for Snake and Holly has it too. |
| `92h` | `bgm_metal_gear_stomp_2` | The same footstep twice. Scene 5: Metal Gear comes to the bridge, after the blast that kills Natasha. |
| `93h` | `bgm_boss_down` | A boss falls who still has something to say: Black Color, Running Man, Grey Fox, and Pettrovich. |
| `94h` | `bgm_bridge_blast` | Metal Gear blows up the bridge. |
| `95h` | `bgm_empty_95` | Empty, no caller. |
| `96h` | `bgm_metal_gear_stomp_4` | The same footstep four times. Scene 5: Metal Gear leaves with Grey Fox. He is only heard: the screen has come back without him. |
| `97h` | `bgm_metal_gear_stomp` | One of Metal Gear's footsteps, as he comes in for the fight (`metal_gear_walk`, state 4). `65h` is his step during the fight. |
| `98h` | `bgm_ending_heli` | The ending. `ending_black_cue` starts it 180 frames before the picture, and `F6h` ends it as the big helicopter leaves. Nothing else calls it. |
| `99h` | `bgm_intro` | The intro, from `intro_step` 1. |
| `9Ah` | `bgm_intro_2` | The other intro, from `intro_step` `80h`. The two take turns (`attract_flip`). |
| `9Ch` | `bgm_confession` | Someone tells who they are: Black Color and Running Man as they die, Natasha (scene 3), and Pettrovich by radio. |
| `9Dh` | `bgm_pettrovich` | Natasha talks about Pettrovich (scene 2), and Snake leaves him behind. |
| `9Eh` | `bgm_reunion` | A meeting again: Pettrovich and Natasha (scene 1), and Holly (scenes 6 and 7). |
| `9Fh` | `bgm_natasha_dies` | Natasha's last words (scene 5), and Pettrovich's. |
| `A0h` | `bgm_grey_fox_dies` | Grey Fox's last words. |
| `A1h` | `bgm_metal_gear` | Metal Gear shows, at the bridge and before the fight. `bgm_boss_talk` follows once `song_a1_over` is set. |
| `A2h` | `bgm_rescue` | The helicopter has come for Snake and Holly (scene 9). |
| `A3h` | `bgm_staff_roll` | The ending, from `sunset_start` to the fade after the staff roll. `music_radio_song` can also pick it. |
| `A4h` | `bgm_cast` | The ending, from `cast_title` on. `music_radio_song` can also pick it. |
| `A6h` | `bgm_boss_intro` | A boss shows up. `boss_intro_over` then starts `bgm_boss_talk`. |
| `A7h` | `bgm_natasha_falls` | After the blast at the bridge, as Snake calls for Natasha. |
| `A9h` | `bgm_radio_1` | Only the 140.07 radio plays it. |
| `AAh` | `bgm_radio_2` | Only the 140.07 radio plays it. |

The fights have songs of their own, which `boss_fight_theme` picks from `boss_fight_songs` when the talk is over:

| Song | Bosses |
| --- | --- |
| `76h` `bgm_boss_fight_1` | Running Man, Predator, Big Boss |
| `77h` `bgm_boss_fight_2` | the helicopter, Metal Gear |
| `78h` `bgm_boss_fight_3` | Night Sight |
| `79h` `bgm_boss_fight_4` | Black Color, Red Blaster, Pettrovich, Grey Fox, Ultrabox |

## Raster split

`irq_status_src` (copied to `C2A0h`) runs first in every interrupt. The vertical blank shows page 0, turns the sprites on, scrolls with R#23, and sets the line interrupt to line `B4h` of the screen. The line interrupt turns the sprites off and shows page 1 unscrolled, which is the status panel. `split_on` (`CA1Ch`) enables it. The tick runs only on the vertical blank: `irq_status_src` returns no carry there and carry for the line interrupt.

## Zone map and crawl spans

`load_zone_map` fills the 16 by 16 `zone_map` (`D900h`) from `zone_cells` (bank `1E`, `B8A5h`), one list per zone, or from `room_cells` (`BA18h`) for a `gfx_id`. A list gives each screen its place, `cell0` in the high nibble and `cell1` in the low one. After the first `FFh` come (place, value) pairs for the exits, and bit 7 of a value marks another pager.

`crawl_spans` (`BAA8h`) and `room_crawl_spans` (`BE4Bh`) are the vents and gaps Snake can crawl into: the screen, the span mode for `crawl_mode` (`CB2Fh`), a `pos_y` range, and the center and half width of the `pos_x` range. `no_crawl_rects` (`BE92h`) are the places where no crawl starts.

## Codec portraits

Bank `2C`/`2D` from `92B8h` on holds the faces, in the order of `portrait_ids`. `face_tile_lists` loads the tiles to VRAM page 3, and `face_grids` lays out 6 rows of 4 cells. `mouth_recs` and `eye_recs` are the pieces redrawn while a face talks and blinks. Face `0Bh` is Natasha a second time, hardly different from face 9. She is in the place of Snake when she calls Marv from the toilet (scene 3), and the cast at the end shows this one. `gfx/pictures/portraits.png` has every face with its mouths and eyes. With the cigarettes in hand Snake has one in his mouth (mouths 2 and 3). The pilot has no face. `portrait_arm`, `portraits_tick`, and `portrait_clear` run the two 8-byte records at `portrait_slots` (`E260h`).

## Snake's pictures

Snake is four sprites. `op_id` (`CB01h`) is his picture, not his action (`player_state`), though the two are often the same number. `snake_shape` loads the shapes from page 3, and `snake_put` sets the places and the colors (both bank `0C`). Each picture was forced in openMSX and looked at:

| `op_id` | Picture | Chosen by |
| --- | --- | --- |
| 0 | Walking or standing | `dir`, `step_frame` |
| 1 | The same with a weapon in his hands | `dir`, `step_frame` |
| 2 | Crawling. Crouched while `hold` is set | `dir`, `step_frame` |
| 3 | A punch | `pose_id` 9 to `0Ch` |
| 4 | Crouched, or kneeling | `pose_id` 5 to 8, or `0Dh` to `10h` |
| 5, 6 | The short turn between two directions, without and with a weapon | `pose_id` 1 to 4 |
| 7 | The turn while crawling, never seen (`docs/UNUSED.md`) | |
| 8 | A throw | `pose_id` 1 with the arm back, then the punch |
| 9 | He lights a cigarette | `dir` |
| `0Ah` | The bucket: on two legs while he walks, on the ground when he stands still | `dir`, `step_frame` |
| `0Bh` | The cardboard box | |
| `0Ch` | The turn in the bucket | `pose_id` |
| `0Dh` | Nothing | |
| `0Eh` | The landing at the start of the game | `landing_pic` |

Then come the changes for the place. Waist deep in water the legs give way to a ring of water, and under water only rings are left. In the swamp and in Predator's jungle he is drawn lower, and `snake_hide_part` hides the part that is covered. `snake_blink` makes him flicker after a hit and while his gear burns. While he fires he is pushed back by a pixel (`snake_recoil`).

The colors come from bank `3F`: `snake_ids_*` has two numbers for each picture, for the streams of `snake_colors_a` and `snake_colors_b`, one color byte per sprite line.

## Story flags

`story_flags` (`D7D0h`) is 21 bytes, 168 flags. `banks/story.inc` names each one, with what sets and clears it. `bit_mask` puts id N in byte N/8 with bit 7 first. `load_story` starts them from `story_start`, and the checkpoint and the save keep them. Code that touches a flag directly writes `story_flags+(story_x>>3)` and `7-(story_x&7)`, so a wrong id changes the ROM.

The radio is what reads most of them. A trigger record in pair 30/31 hits only when all its flags are set, and it cannot ask for a clear one. So most events have two flags. One is set, and an opposite that starts set is cleared in the same step: `story_petro_met` and `story_petro_ahead`, `story_heli_met` and `story_heli_alive`. "During the fight" is then the first of a boss's pair with the second.

There are four sources:
- `call_mark` (bank `06`) runs when a radio script ends. `script_mark_find` turns the script into an index, and the 36 handlers clear the call's "due" flag or store that something was told.
- `boss_story` (bank `06`) runs when a boss ends, by kind minus 1.
- `area_flags` (bank `0A`) recomputes the "place" flags for each screen.
- The rest are set where the event happens: `item_flags` for pickups, the scenes in bank `09`, the egg, brooch, and cold timers.

Some rules the player meets come from these:
- Holly's introduction needs `story_holly_unseen`. Drawing her portrait once clears it, so calling 140.15 first skips it.
- The belt on the tower exterior carries nobody until Campbell's cardboard-box call has ended (`story_box_call_due`), and the belt on tower floor 1 carries nobody until the hang glider has landed (`story_crevasse_crossed`). Both are `box_belt_off`.
- A checkpoint taken on Zanzibar 4F before B3 forgets that Natasha joined.
- Pettrovich's record with `roll_petro` asks for `story_petro_ahead` at `story_at_petro_fight`. Its line is "you still haven't found Marv?". He has been met long before that room, and scene 1 cleared `story_petro_ahead`, so it looks unreachable. That is from reading the code, not from a trace.

## The green beret's trail

`beret_trail` (`D430h`) is 1 once the green beret has walked off (`beret_trail_out`), and `load_spawns_end` puts him on each screen ahead. When he leaves a screen, `beret_walk_edge` stores the edge at `beret_trail_edge` (`D432h`) and `2Dh` frames at `beret_trail_left` (`D431h`), or 1 when his `guard.speed` is 5. In the forest behind Zanzibar, `forest_screen` lets Snake through only if he crosses that same edge while the count runs. At `cell0` 4 the trail becomes 2, the forest is crossed for good, and `story_forest_crossed` is set. Any other edge, or a count that has run out, draws the screen that repeats and sets `forest_lost` (`D433h`), and only down or left leads back out, to cell `(1, 5)`. Knocking the green beret out ends the trail unless the forest is already crossed (`guard_killed`).

## The cold

`cold_catch` sets `cold_on` (`CB39h`) and `story_cold_caught` when Snake steps into water with `story_bridge_reached` set and the cold not yet cured. `sneeze_tick` counts `sneeze_wait` (`CB3Ah`) down while he stands still: `1000h` frames to the first sneeze, `100h` between the later ones, and `80h` after a load (`cold_restore`). Walking, an alert, and `busy` stop the count. Standing in water sets it to 4, so he sneezes soon after he is out. The sneeze plays song `25h`, and the next pass runs `noise_make`, the noise a guard hears. The medicine (`medicine_use`) cures it.

## Out of ammunition

Scene 7 sets `ammo_endless` (`CB55h`), and shots stop costing ammunition. In the last stand, `scene_triggers` counts `helicopter_wait` down on pager `11h` screen 5 and then sets `helicopter_state` (`CB75h`) to 1, which stops new guards. Once none are left it becomes 2 and `ammo_endless` is cleared. The next pull of the trigger only clicks (`sfx_click`) and sets `helicopter_due` (`CB76h`), which starts scene 9.

## Rations in the trash

A trash bag Snake touches gives a random supply (`bag_supply`). `bag_rations` (`CB73h`) counts the rations and `zone_change` clears it, so after three in one zone the bags give none, only rubbish.

There are 16 equal places in the draw (`bag_supplies`), and five of them are rations: two B1, two B2 and one B3. The rubbish has item numbers of its own, `32h` to `3Bh` in `banks/pin.inc`: fish bones, pigeon droppings, a shed snakeskin, a mannequin's right arm (twice as likely as the rest), a rat's carcass, a bug checklist, a cigarette butt, a banana peel, "Konami Paradigm" and an empty drink bottle. Snake says he can't use it and throws it away.

## Modes and steps

`mode_dispatch` runs once a frame. `game_mode` (`CA00h`) picks the mode and `seq_id` (`CA01h`) the step in it.

| Mode | Routine | What it is |
| --- | --- | --- |
| 0 | `mode_logo` | The Konami logo |
| 1 | `mode_attract` | The intro or the prologue, in turns |
| 2 | `mode_title` | The title. Left alone it goes back to the logo |
| 3 | `mode_start` | The trigger was pressed at the title: `50h` frames, then the bytes of the last game are cleared |
| 4 | `mode_new_game` | The first room is built |
| 5 | `mode_play` | The game |
| 6 | `mode_continue` | The game over screen: CONTINUE, SAVE, END |
| 7 | `mode_ending` | The ending |

In mode 5 the step says what is running in place of the live game (`play_steps`). All of them go back to step 0, except that the radio goes on to step 5 when a scene waits, the equipment menu goes to `0Ch` when it closes with the binoculars in hand, and death leaves for mode 6.

| Step | Routine | What it is |
| --- | --- | --- |
| `00h` | `play_live` | The live game |
| `01h` | `play_edge` | Snake left the screen: the next one is built |
| `02h`, `03h` | `play_weapon_menu`, `play_equip_menu` | F2 and F3 |
| `04h` | `play_radio` | F4, or a call that comes by itself |
| `05h` | `play_scene` | A scene of the story |
| `06h` | `play_truck_ride` | The ride in a truck |
| `07h` | `play_touch_talk` | A child or the pigeon speaks |
| `08h` | `mode_save_menu` | F5 |
| `09h` | `play_box` | A text box |
| `0Ah` | `play_door` | A door slides |
| `0Bh` | `play_death` | Snake dies |
| `0Ch` | `play_binoculars` | The binoculars |

The blue picture with the fox and METAL GEAR 2 SOLID SNAKE (`start_picture_draw`) comes up at the start of a game and whenever another zone is loaded, except between the floors of the Tower.

## What Snake is doing

`player_state` (`CB00h`) says what Snake is doing, and `player_states` in banks `01`-`03` has the routine for each value. The names are in `banks/state.inc`. `op_id` (`CB01h`) is the picture that goes with it. When something is over, `state_restore` puts back the state that fits what he holds, from `state_recs`. This table is read from the code. Only the bucket and the cardboard box were tried in openMSX for it.

| State | Name | What it is |
| --- | --- | --- |
| `00h`, `01h` | `act_stand`, `act_armed` | He stands or walks, without and with a handgun, submachine gun or remote missile |
| `02h`, `05h` | `act_crouch`, `act_stand_up` | He crouches and crawls, and stands up again |
| `03h` | `act_punch` | The punch |
| `04h` | `act_away` | Nothing runs and he is not drawn: the hang glider carries him |
| `06h` | `act_stoop` | He sets down a plastic explosive, a mine, a mouse or the camouflage mat |
| `07h`, `08h` | `act_stinger`, `act_throw` | The Stinger, and the throw of a grenade |
| `09h`, `0Ah` | `act_bucket`, `act_box` | Under the bucket, and in the cardboard box |
| `0Bh` | `act_span` | Under a bench or a fence, or in a duct |
| `0Ch`, `0Dh` | `act_fall`, `act_land` | He drops out of the duct on Zanzibar exterior screen `07h`, and lands |
| `0Eh` | `act_look` | The binoculars |
| `0Fh` | `act_car_in` | He walks into the elevator |
| `10h` | `act_pit` | The bar has pushed him into the refuse pit |
| `11h`, `12h` | `act_slide`, `act_slide_end` | The slide down to Zanzibar B2 or prison B3 |
| `13h` | `act_sink` | He sinks in the acid |
| `14h` | `act_dying` | His life is gone: he spins and falls |
| `15h` | `act_glider_land` | He walks in from below after the flight |
| `16h` | `act_belt` | A belt takes the cardboard box |
| `17h` | `act_walk` | A scene walks him |
| `18h` | `act_lighter` | He holds the burning lighter |
| `19h` | `act_enter` | He swims ashore at the start |
| `1Ah` | `act_hole` | He falls through a floor that has opened |
| `1Bh`, `1Ch` | `act_death`, `act_death_wait` | Dead, and the wait before the game over screen |

Behind the Tower, on screens `0Bh`, `0Ch`, `10h` and `11h`, the cardboard box and the bucket do nothing: `no_disguise` puts him back on his feet as if he did not have them on.

## The title and the prologue

Two attract sequences take turns (`attract_flip`): the credits with Metal Gear being built (`intro_run`, bank `0D`), and the prologue (`prologue_run`, bank `0E`, `intro_step` from `80h`, song `9Ah`). The title follows either one. `title_run` opens "METAL GEAR", "2" and "SOLID SNAKE" one after the other, each from its middle line. Later `title_leave_run` fades it to white.

The prologue is twelve pages of text that type themselves out, a letter every 8 or 12 frames. Four pictures fade in behind them. The run in openMSX took a little over two minutes. The texts are `prologue_text_1` to `prologue_text_12`, with the Japanese beside each row. In short:

| Page | Picture | What it says |
| --- | --- | --- |
| 1 | | The late 1990s. The world was about to enter an age of stability. |
| 2 | Pistol and magazine | The great powers were at peace, regional wars were ending, and the nuclear threat was becoming a thing of the past. |
| 3 | the same | But some did not care for peace. |
| 4 | | Unrest was growing in the Middle East. |
| 5 | Cartridge belt, compass and cigarettes | A military regime took over Zanzibar Land, a small country between the Soviet Union, China and the Middle East. |
| 6 | the same | It raided the stores of nuclear weapons waiting to be scrapped, became the only nuclear power, and attacked its neighbours. |
| 7 | | The nuclear threat was growing again in a world that had given it up. |
| 8 | Knife and dog tags | Oil ran out sooner than the thirty years expected. With nothing safe to replace it, an energy crisis came. |
| 9 | the same | The Czech biologist Dr. KIO MARV created OILIX, a microbe that refines high-grade oil. |
| 10 | Snake's face | OILIX made the world tense again. On his way to a conference in America, Marv was kidnapped by Zanzibar Land. |
| 11 | the same | With nuclear weapons and OILIX, Zanzibar Land means to have the upper hand. |
| 12 | | A microbe a few microns long is about to move the world. |

Snake's face is the picture that ends the cast (`snake_face_load`).

## Story scenes

Nine scenes run in place of the game's own frame (`seq_id` 5). `scene_triggers` looks for one on each frame of play, `scene_id` says which, and `scene_step` counts its steps. `scene_run` in bank `09` holds them all.

| Scene | Where it starts | What happens | What it leaves |
| --- | --- | --- | --- |
| 1 `petro_scene` | Pettrovich's cell | Pettrovich meets Snake and Natasha. | Card 5. Both follow Snake. |
| 2 `rest_scene` | The waterway, Zanzibar B3 screen `0Ch` | Pettrovich asks for a rest and goes off for a while. Natasha and Snake sit down, and she tells him about her mother, her skating, and Frank Hunter. | They go on. |
| 3 `toilet_scene` | The women's toilet, before Natasha | She says who she is, there is a call, and she shows Snake the elevator down to the waterway. | Dr. Marv's frequency, 140.51 (she says it). |
| 4 `bridge_scene` | The bridge, tower rear screen `04h` | Only one can cross at a time. Pettrovich goes first and stops on the way to look back. Natasha stops in the middle. | Nobody follows Snake. |
| 5 `blast_scene` | On that bridge, once Snake steps onto it | Metal Gear, out of sight, blows up the bridge and Natasha is thrown. She dies beside Snake. Two people take Pettrovich. The top of the screen goes black and Metal Gear comes out of it, with Grey Fox inside. | Card 6 and the brooch. The middle of the bridge is gone. |
| 6 `holly_scene` | Holly's cell, before Holly | She tells of the pigeon and leaves. | Card 4. Her frequency is 140.76. |
| 7 `back_scene` | Prison B3 screen `0Ch`, after Big Boss | Someone comes in behind Snake, with `bgm_spotted` and a small box: 「うごくな！」 ("Freeze!"). It is Holly, joking. | A handgun that never runs out. The lighter and the spray are gone. Holly follows. |
| 8 `stand_scene` | Prison escape screen `05h` | A call. | The last stand: 384h frames until the helicopter. |
| 9 `rescue_scene` | The same screen, when the gun is empty | Three guards surround Snake and Holly, and the helicopter shoots them. | The ending. |

Metal Gear is not seen leaving in scene 5. After the talk with Grey Fox the screen is drawn again without him, and only his footsteps are heard (`bgm_metal_gear_stomp_4`).

This is read from the code and the texts, not from a run in the emulator.

## Followers

`follow_mode` (`CAA0h`) says who walks behind Snake. `pos_log` (`E080h`) keeps his last 16 positions, newest first, and `follower_a` (`E240h`) and `follower_b` (`E248h`) stand on older entries. `follower_c` (`DFD8h`) is the record of a third person, who walks alone with him in mode 4. `shape_follower_c` copies that one's picture column in VRAM.

The three records share the `follower` struct in `banks/ix.inc`. `state` is 0 for nobody, 1 standing, 2 walking along `dir`, and 3 copying `pos_log`. `shown` 0 hides the sprites. The scenes in bank `09` drive the walks by setting `state` and `dir`. With two followers and Snake above `follower_a`, the sprite order is always the same one: the test reads the wrong byte (`docs/UNUSED.md`).

## The ending

`ending_on` starts mode 7. `ending_tick` (bank `0D`) counts `ending_count` up and runs the step `ending_step` picks from `jt_ending_start`, 31 of them. The order below was checked by running it from a play state to the end in openMSX. With the text boxes left alone it takes about 8 and a half minutes, nearly four of them the staff roll.

| Steps | What it shows |
| --- | --- |
| 0-2 | Fade to black, 420 black frames. |
| 3-5 | The helicopter comes up from below (`heli_rise_a`), hangs there (`heli_hover`), and leaves at the top (`heli_rise_b`). The picture moves by R#23 (`ending_scroll`). The two rotors are ten sprites (`rotor_put`), the lights are cells (`heli_lights`), and `particles_tick` moves up to 22 particles. |
| 6-7 | The white sky fades to black through `ending_gray`. |
| 8-13 | The sunset. The small helicopter flies in from the right and turns away in front of the sun (`far_heli_x`, `far_heli_frame`). |
| 14-16 | The staff roll over the sunset, 85 rows of `staff_rows`. |
| 17-21 | The last talk, the 13h texts of `epilogue_texts`. Before text 6 the blue MSX screen comes on (`msx_screen_on`, `msx_logo_wipe`). |
| 22-26 | CAST fades in and out. |
| 27 | The cast (`cast_run`), one person per `cast_id`. |
| 28-30 | Fade to white, 255 frames, and `ending_end` clears `game_mode`, `seq_id`, `ending_on`, and `ending_block`, so the game returns to mode 0. |

The cast, as the names are spelled in bank `36h`: ROY KYANBEL, HORRY WHITE, GEORGE KESLER, PETOROVICH MADNAR, YOZEV NORDEN, MASTER MILLER, KIO MARV, FRANK YEAGER / GREY FOX, NATASHA MARCOVA, BIG BOSS, HIND D, METAL GEAR D, then AND and SOLID SNAKE.

## The text box

`text_step` types the text at `text_ptr`, one letter each time `text_letter_wait` runs out. `text_open` is 0 when the box is done and otherwise the pace: 2 is a letter every frame, 4 every second frame, and 3 every fourth. A trigger sets `text_skip`, which writes the rest of the page at once. `text_state` says what happens at the end of a page: wait for a key and go on, wait for a key before the next text, close after a delay, or close on a key.

`scene_talk` plays an array of texts for a scene. `scene_line` is the text and `scene_talk_step` whether it is being opened, read, or paused after.

## Saving

`checkpoint` (`C700h`, struct `save` in `banks/ix.inc`) is the one record behind CONTINUE, the disk, the SRAM cartridge and the password. `save_checkpoint` writes the place whenever Snake reaches one. `checkpoint_pack` adds the rest when he saves or continues, and `checkpoint_restore` unpacks it.

| Offset | Field | Holds |
| --- | --- | --- |
| `00h` | `pager_index`, `gfx_id` | The zone and the room |
| `02h` | `pos_y`, `pos_x`, `cell0`, `cell1` | Where he stands |
| `06h` | `area_music`, `follow_mode`, `rank`, `beret_trail` | The bytes of the same names |
| `0Ah` | `bosses_lo`, `bosses_hi` | A bit for each `boss_progress` byte that is `FFh` |
| `0Ch` | `story` | The 21 bytes of `story_flags` |
| `21h` | `pins` | The 5 bytes of `pin_flags` |
| `26h` | `owned` | A bit for each of 48 items |
| `2Ch` | `count` | Their counts, one BCD byte each |
| `5Ch` | `hundreds` | Their hundreds, two items a byte |

The record is `74h` bytes, but a save keeps `73h` (`save_size`). The byte left out has the hundreds of the B2 and B3 rations. He never carries more than four of those, so nothing is lost.

`save_menu_step` runs the menu: SAVE or LOAD, then the medium, then the slot. F5 opens it, and so does SAVE on the continue menu. A trigger goes on, and F1 to F5 close it. PASSWORD is always there. DISK and SRAM are there when `save_medium_find` finds them. The disk files are `SNAKE1.MG2` to `SNAKE3.MG2`.

### The password

`password_make` turns the record into hiragana, and `password_check` turns them back:

1. `checkpoint_squeeze` packs the `73h` bytes into runs, in the format `unpack` reads.
2. `password_sum_of` adds the packed bytes up. The high byte is the sum of all of them plus every second one, from byte 0. The low byte is every third one plus every fourth, both from byte 1.
3. `password_scramble` adds the seed, `tick` at that moment, to each byte, and 8 times the number of bytes left, itself included. The same game gives a different password each time.
4. Four bytes go in front: the seed, the sum (high, low), and the number of packed bytes.
5. The bits are cut into sixes, high bit first, with zeros at the end. Each six is a character.

The 64 characters are the 44 from あ to わ, without を and ん, then が to ど and ば to ぼ. The voiced ones are typed as the plain kana and then the voiced mark. Blanks do not count. The grid holds 176 characters, and the longest password seen was 162.

This was checked by running the game's own routines on 60 made-up records. A decoder and an encoder written from the five steps gave the same bytes, and `password_check` accepted every password.

## How the guards behave

`guard_run` steps a guard by `actor.state` and `phase`. A route, a search and an alert each have their own table: `guard_patrol_states`, `guard_search_states` and `guard_attack_states`. The rest of this section is read from the code, not traced.

- **On his route** (`phase` 0). He walks a leg (`route_walk`), looks about for `80h` frames if the leg asks for it (`route_look`), and takes the next one (`route_next`). `guard_sight` looks for Snake each frame along the way he faces.
- **A noise.** Every guard on Snake's screen goes to look (`guard_hears`): to one point, then to a second, where he looks about for `7Fh` frames. Then he walks back the same way and does what he was doing before. If he sees the mouse on the way he turns back at once.
- **The box.** Snake goes unnoticed in the box or the bucket while he stands still. A guard within `30h` of the box stops in front of it, once per screen. He shoots at it, a shot every fourth frame for `20h` frames, and walks on (`box_test`, `box_shoot`).
- **An alert** (`phase` 2). He runs toward Snake along the longer way, stops at a wall or after a while, fires, and runs on (`attack_run`, `attack_fire`). More guards come, one every `10h` frames, until there are four, or three once Holly is back (`alert_send`). They come the way Snake came in, out of a truck, or over any open edge. Once enough have been killed (`alert_quota`) and nobody is left on the screen, the search begins.
- **A search** (`phase` 1). Two more come in the way Snake did and walk about (`search_walk`). When `search_left` has run out they leave: straight on to a wall, then along it to an open edge (`leave_walk`, `leave_find`). Two screens away from where it began the search is over at once.
- **The light on Zanzibar 3F.** The masked man on screen `00h`, and the one on `10h`, goes to the switch when he sees Snake and puts the light out (`lights_00_left`, `lights_10_left`). If it is already dark he acts like any guard. Snake can flip the switches too: he punches them while facing up (`light_switch_punch`). There are four, in `light_switches`: those two screens, room `0Ch` on 3F, and 4F screen `0Eh`.
- **The alarm.** `raise_alert` tells every actor (`actors_alert`). Guards on Snake's screen start after him. The others are put on hold until he comes to theirs. The cameras stop and are drawn into the map. The men asleep wake up. Which song plays depends on who saw him: `8Ch` for a guard, `8Eh` for a camera, a beam or the sonar.

A guard in another kind of place than Snake, such as a room while Snake is on the map, only walks his route, and in an alert he stands still (`actor_elsewhere`).

`say_line` opens a small box over somebody's head, with one of the lines of `speech_lines` (bank `0C`):

| Line | Text | Meaning | When |
| --- | --- | --- | --- |
| 2 | ここにはいないようだ | He doesn't seem to be here | A search is over |
| 3 | なんだ ねずみか | Oh, just a mouse | A guard sees the mouse |
| 4 | なんの おとだ！ | What was that sound! | A noise, without an alert |
| 5 | なんだ？ | What's this? | A guard in front of the box |
| 6 | いじょうなし | Nothing wrong | He has shot at the box |
| 7 | きおつけ | Attention | The anthem starts |
| 8 | はっくしょん | Achoo | Snake has a cold |
| 9 | くるしい！ | I can't breathe! | Pettrovich chokes Snake |
| `0Ah` | スネーク！！ | Snake!! | Big Boss catches fire |
| `0Bh` | もうこんな時間か | Is it that late already? | The guard at the laser fence hears the owl |
| `0Ch` | まだだ。。まだだ。。 | Not yet.. not yet.. | Big Boss burns |
| `0Dh` | スネーク。。ス。ネ。 | Snake.. S.. na.. | Big Boss lies on the ground |

The game spells line 7 きおつけ. The usual spelling is きをつけ.

## Bosses that stay beaten

`boss_progress` (`D880h`) holds byte 1 of each boss as he was left, by kind minus 1. `bosses_save_state` writes it when a screen is left and `bosses_load` reads it back. `FFh` is beaten. The block is 16 bytes, and two of the spare ones hold other things: `petro_down` (`D88Bh`) keeps Pettrovich on the floor of his cell, and `gear_dropped` (`D88Ch`) is `FFh` once the pack is empty.

`bosses` holds four slots, loaded by zone (`boss_load_tab`). Most fights use the first. Prison B1 has Night Sight there and Pettrovich in the second. Prison B3 has Metal Gear, then Grey Fox in the second and Big Boss in the third, each stored when the one before is gone. Room `29h` has Running Man in the fourth, and the elevator fight uses all four.

The later fights wait for a byte of their own: `night_sight_on` (`D8A7h`), `ultrabox_step` (`D8A0h`), `fox_fight_due` (`D8BAh`) and then `grey_fox_on` (`D8AAh`), and `big_boss_on` (`D8A9h`).

### CONTINUE on prison B3

`restart_zone` picks the place once Metal Gear is beaten:

| Still to beat | Where Snake starts |
| --- | --- |
| Grey Fox | At cell `(3, 9)`, and the burning gear has to be thrown away. If the pack is already empty (`gear_dropped`) he starts at `(2, 9)`, with Grey Fox waiting at `(2, 8)` in state 5, `grey_fox_open_door`. |
| Big Boss | At cell `(2, 8)`, where he fought Grey Fox. The weapon and item records are cleared, except that the cartridge is his. `pin_flags` are cleared too, so what lies in Big Boss's room can be picked up again. |
| Nobody | At cell `(4, 7)` on B3, the start of the escape, without the handgun that Holly gives him on the way. `story_last_stand`, `story_helicopter_came` and `story_holly_back` are cleared, so those scenes come again. A CONTINUE on the escape itself (zone `11h`) ends up here as well. |

Read from the code, not traced.

## How the bosses fight

From the code. `ix.inc` has a struct for each boss. `boss_run_handlers` runs him, and from state `20h` on, `boss_end_handlers` does. A hit makes him flash (`boss.flash`), and nothing hurts him until that is over (`boss.can_hit`).

- **Black Color** (`black_color_run`) stays away from Snake. While Snake is in the middle of the room he walks about near the corners, and while Snake is not, in the middle. He changes over by flickering between the two places for 8 frames. He throws three at a time. An emulator run with Snake held in the middle and then below it showed the corner, the flicker and the way back.
- **Running Man** (`running_man_run`) runs a lap through his rooms before the fight. Then he roams, and as soon as Snake is on a screen in the same row or column, he runs for the way out of that line.
- **Night Sight** (`night_sight_run`) is never drawn, except for the 6 frames he stands still after a hit, and he is not on the radar. His footsteps can be heard, with a different sound on each of the four screens. He comes to Snake's screen, walks about, and stops to shoot for `18h` frames.
- **Red Blaster** (`red_blaster_step`) walks left and right until he is within 8 pixels of Snake's X, and throws.
- **Predator** (`predator_run`) hunts Snake and turns invisible from time to time, when nothing can hit him. He shoots when Snake stands within `60h` of him. While Snake crouches he does not shoot: he wanders off and vanishes.
- **Ultrabox** (`ultrabox_watch`, `ultrabox_step_one`) is four men around the car. Each jumps in when Snake is on the other half of it, gets in line with him and shoots, two rounds. He jumps back after that, when he is hit, or when Snake comes within `20h`. The last one left no longer flees.
- **Pettrovich** (`pettrovich_run`) gets hold of Snake and moves with him until he is beaten.
- **Grey Fox** (`grey_fox_run`) walks up and punches for `18h` frames. After a hit, he circles.
- **Big Boss** (`big_boss_run`) walks toward Snake and shoots when he looks his way and sees him. Every fourth turn he stops and looks about. Hit while he shoots, he runs off to a side. Beaten, he runs about in flames for `C0h` frames.

## Snake's weapons and the enemy's shots

From the code. `shots` holds what Snake fires or throws, `enemy_shots` what is fired at him. The kinds are the `fired_*` and `enemy_*` names in `kind.inc`, and `ix.inc` has a struct for each.

- **Handgun, submachine gun.** A round is gone `40h` pixels from where it left the gun. It kills a guard at once, whatever `hits` says. Only punches count that down.
- **Grenade.** It flies in a curve to the sight and explodes there. The explosion takes 6 off a boss, or 3 (see [UNUSED.md](UNUSED.md)), and `12h` off Snake.
- **Stinger.** The sight steps over the 3 by 3 screens of the radar, six steps to a screen. The missile goes up, is away for 8 frames, and comes down there, on Snake's screen or on the one next to it.
- **Remote missile.** Once Snake has steered it, it can hit him too.
- **Mouse.** It runs straight on and turns at a wall, to a free side at random. At the sixth turn it is gone. It turns back at the refuse pit of Zanzibar B2. It sets off a trap floor like Snake does, and while it is on the open one, Snake does not fall in.
- **Gas grenade.** The gas kills guards, but not those of Zanzibar 3F and the upper half of the Tower rear, who wear gas masks (`guards_masked`). Of the bosses it hurts only Pettrovich and Night Sight.
- **Plastic explosive, mine, mat.** Each remembers the kind of place it lies in (`laid.place`) as well as the cell. When Snake leaves a room, an elevator car or a truck, `laid_forget` clears what he laid there.
- **Metal Gear.** Its body stops rounds and the remote missile. Only an explosion at its feet hurts it, by 1: a grenade or a Stinger.
- **The question mark** over a guard who heard something is a slot in `enemy_shots` too (`enemy_notice`). It hops from side to side four times, then he says something.

| Enemy shot | Takes |
| --- | --- |
| Red Blaster's grenade | `12h` |
| a guard, Black Color, Night Sight, Metal Gear, Ultrabox | 6 |
| the helicopter | `18h` |
| Predator, Big Boss | `0Ah` |

With an Ultrabox about (`ultrabox_step`) it is `0Ah`, and with Big Boss in the third boss slot `10h`, whatever the kind. The table is `enemy_shot_damage`.

## Bank tails

The unused end of a bank is not blank. It holds the end of some other bank, at the same offset, as if each bank had been written over a buffer that still held an earlier one. These blocks are labelled `tail_XXXX`. The offsets are inside the bank.

| banks | from | the bytes are |
|---|---|---|
| `06` `07` | `1FD2h` `1FC3h` | the live end of `08` (`cos_24`), then the live end of `0A` |
| `08` | `1FF9h` | the live end of `0A` |
| `09` | `1FF9h` | the live end of `0A` |
| `0B` | `1FF5h` | the live end of `0D` |
| `0C` | `1FD4h` | the live end of `0D` |
| `0E` | `1F93h` | the end of `11` (`song_29_tail`) |
| `0F` | `1FD7h` | the end of `10` (`tail_bfd7`) |
| `14` `15` `16` | `1FEBh` | shared by all three; `15` and `16` from `1F82h` |
| `1C` `1E` `21` | `1F05h` | shared by all three; `1C` and `1E` from `1D49h` |
| `1A` `22` | `1F74h` | shared |
| `1F` `20` | `1C50h` | shared |
| `27` | `1F92h` | the end of `35` |
| `29` `2B` `2D` `2F` | `1EA9h` `1EB0h` `1EDBh` `1F2Eh` | the ends of the later odd banks up to `2F`, then of `35` |
| `31` `33` | `1EBEh` `1E5Eh` | the glyph lists that end `35` |
| `36` `37` `38` | `1FDDh` `1FCAh` `1F51h` | the live end of `39` |
| `3A` | `1C0Fh` | the live end of `3D` |
| `3B` `3C` | `1FD6h` | shared |

Code in such a tail can look like a routine with a caller nowhere. It is the other bank's routine, cut off at the front.
