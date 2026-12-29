# Unused

Material that is in the ROM and well-formed, and that nothing selects.
`unrefd_XXXX` is the other pile: bytes no traced table reaches. An entry
here is referenced, and still never chosen. Each one says what the bytes
are, what would select them, and what was checked. The pictures among them are
together on `gfx/unused.png`.

## speaker_cop and speaker_soldier

`speaker_cop` (`D6h`) and `speaker_soldier` (`DDh`) are slots 12 and 19 of
`speaker_names` (`B3FAh`, pair 32/33). `text_letter` turns a script byte of
`76h`–`7Fh` into dictionary index 0–9, and `D4h`–`DFh` into index 10–21.
`blit_speaker` (`6723h`) then prints the word that slot points at.
`speaker_name_cop` is `COP`. `speaker_name_soldier` is `へいし`. The table's last slot,
`speaker_nameless` (`DEh`, index 20), is a pointer at `B429h`, the end
marker after `SNAKE`, so a blank name is a bare end and not a leftover
word. `COP` sits between `BLACK` and `ランニング`. `へいし` sits after
`こども`. Scripts select each of those neighbors.

No text in pair 30/31 or 32/33 contains `D6h` or `DDh`, so the dictionary
path never runs for them. `portrait_ids` (`B9CEh`) omits both bytes as well.
Several speakers that do have lines are omitted there too
(`speaker_black_color`, `speaker_running_man`, `speaker_red_blaster`,
`speaker_ultrabox`, `speaker_predator`, `speaker_child`), so a missing
portrait id is not what marks these two unused. The name strings were
filled in. The shipped scripts never select them. The ROM holds no scene,
sprite, or other trace of a character behind either name.

## Night Sight's boss probe

`boss_probe_one` (`BDCEh`, bank 0F) dispatches on the `bosses` (`D800h`) boss kind.
Entry 5, `boss_night_sight`, is `boss_probe_night_sight`. It returns C of 2
only when `pager_index` is `zone_tower_floor_30`. `boss_probe` feeds that
C to `boss_ends_alert` (an alert ends) and to `music_radio` (the 140.07 radio is
refused).

`bosses_load` (`6BA5h`, bank 0C) clears all four `bosses` (`D800h`) slots on every zone and
loads them from `boss_load_tab` by pager. Only `boss_load_prison_b1`, prison B1 (`13h`), loads
`boss_rec_night_sight`, which is `boss_night_sight`. Tower floor 30 (`0Eh`) takes
`boss_load_tower_30`, `boss_rec_red_blaster`, which is `boss_red_blaster`. A search for
`boss_night_sight` and for direct stores to `bosses` (`D800h`) finds no other writer.
`ultrabox_all_in` stores `boss_ultrabox` and the bank 04 clear stores 0. So the
test never fires while Night Sight is loaded.

Red Blaster's entry 6, `boss_probe_red_blaster`, is the same floor test with C
of 1. The other nine entries each test where that boss is fought. Night
Sight's entry tests Red Blaster's floor. The dispatch is `dec a` into an
eleven-word table, and the kind values come from the load records, so this
is not an off-by-one in the labels.

How certain: high that the code is as described. Medium that nothing stores
kind 5 into a `bosses` (`D800h`) slot on floor 30, because the search covered named
stores and the `bosses` (`D800h`) address, not every computed `ld (ix+…)` store.
Low on intent. The ROM does not show whether a prison B1 test was
meant, or whether Night Sight was once on floor 30. No trace has run
through this probe.

## Codec contact slots 8, 10, 11 and 12

`codec_slots_start` (bank 09) seeds `codec_slots` with `A0h`, `A1h` and `A2h` in slots
8, 10 and 11, and `00h` in slot 12. `codec_slot_find` would select a slot when
`freq_frac` matches it. `dial_move` tunes `freq_frac` by BCD add and subtract
with `daa`, so `A0h`–`A2h` are never reached. `codec_slot_found` returns no hit for
`00h`. The story writers (`mark_box_call`, `campbell_24_found`, `mark_carrie`, `holly_scene_end`, `codec_slots_init`) touch slots
0, 1 and 3 only. Slot 9 (`07h`) is reachable, and it is in game-notes:
it reads past `codec_answers`. Those eight lists stop at slot 7, so even a
match on slots 8–12 would index past the table.

## The codec's marked contacts

`codec_slot_on` (`D79Ch`) has a bit for each entry of `codec_slots`. While the dial is on a
contact whose bit is set, `meter_move` raises the meter, and at 9 `codec_dial` opens the text box
by itself, without a call being sent. `codec_slots_init` clears the four bytes and no instruction
was found that sets a bit, so tuning alone never raises the meter. The search covered every operand
in `D700h`-`D7FFh`. In a trace the dial went from `85h` round to `05h`, past `93h`, and the meter
stayed at 0. With bit 0 written by hand, the meter rose to 9 on 140.85 and the step after it ran.

`dial_idle` (`D7B5h`) keeps the meter falling after a hangup on such a contact, so it makes no
difference either.

`codec_read_unused` is step 3 of the codec. No store or step leads to it.

## CE00 kinds 0Dh, 0Eh and 0Fh

`kind_unused_0d`, `kind_unused_0e` and `kind_unused_0f` (`banks/kind.inc`)
are three ids in the middle of the CE00 kind range. `actor_run_go` (bank 04,
`8137h`) would dispatch them through `kind_handlers` (`815Bh`). Their three words are `0000h`, so a dispatch would jump to the
reset vector. Their neighbours have real handlers: `0Ch` is `A1D6h` in
bank 08, and `10h` is `AA3Bh`.

These were checked, and none of them makes one:
- Every 5-byte spawn record in bank 38. None has a kind of `0Dh`–`0Fh`.
- The ROM, for `ld (ix+0),0Dh`–`0Fh` and the IY forms.
- The computed kind stores in banks 04–0E. Each takes its byte from a spawn
  record, a constant (0, 1, 2, `kind_guard`, `kind_guard_still`,
  `kind_naval_mine`), or a slot that is not CE00.

The alert retag in `alert_new_screen` writes 1 or 2. Nothing else in the ROM
names the three ids. They are holes in the kind numbering. The tables of the
pictures (`actor_pictures`) and the colors (`kind_colors`) have `0000h` for
them too, so the ROM does not show what they were.

## Pin kinds nothing places

`pin_empty4` (`04h`), `pin_empty13` (`0Dh`), `pin_cigarettes` (`0Fh`),
`pin_empty6` (`14h`), `pin_brooch` (`1Eh`), and `pin_empty30` (`2Ch`)
are ids in `banks/pin.inc`. `item_give` would fill the matching `weapon_recs` (`D600h`)
slot, and `item_stock_counts` has a count for each: 0, `05h`, 1, 1, 1, and 1.
`pin_cigarettes` would fill `equip_cigarettes`. `pin_brooch` would fill
`equip_brooch`. The four `empty` ids would fill the menu slots whose
caption is なにもない.

These were checked, and none of them is passed to `try_pin`:
- The 4-byte records of `screen_pins` and of `near_pins` (`B6FFh`).
- The records of `room_pins` (`B719h`, `gfx_id` `01h`–`39h`) and the 5-byte
  records of `stair_pins` (`BB03h`).
- `boss_end_drop`, which drops `pin_card2`, `pin_card3`, `pin_card8`, and
  `pin_cartridge`.
- `ultrabox_card_drop`, which drops `pin_card7`.

`truck_door_lists` is the `truck_doors` (`CBE0h`) screen records, indexed by `pager_index`.
`truck_doors_load` copies three bytes from the matching screen into `truck_doors` (`CBE0h`).
`init_play` stores 1 at `equip_recs` (`D638h`) and `D639h`, the cigarette record.
`brooch_give` stores 1 at `rec_brooch` (`D674h`) and `D675h`, the brooch record. The counts
sit in the table. No spawn uses the six kinds. The ROM does not show
a pickup that was removed.

## A mine on no screen

`screen_pins_1f` (bank `06`) is one hidden mine pin at Y `6Fh`, X `52h`, with bit 2 of `pins_taken`. No record of
`zone_pins` has the index `1Fh`, so it never appears. The lists `0Bh` and `1Ah` are not used either, and are
empty.

## Three pickups out of reach

The B1 ration under the desk on Zanzibar 3F screen `12h`, and the B2 ration and the plastic explosives under the two
trucks on Tower rear screen `08h`, cannot be taken. `snake_body_box` refuses while `hidden` is set, and Snake is fully hidden
before he reaches them. See "Pins" in `docs/game-notes.md`. Harmless.

## Debug menu

`debug_menu` (`B800h`, bank 3F) is `or a` / `ret`. `irq_sound` calls it once a
frame, before the game step, and skips the step when it returns carry. The
`ret` is at file offset `7F801h`. Everything from `debug_keys` (`B802h`) to
`BFFFh` is the rest of the routine and its own copies of the VDP, print, and
keyboard helpers. No other call or table reaches it, so the retail ROM never
runs it. With a `nop` at `7F801h` the keys below are live.

| key | label | effect |
|---|---|---|
| `Z` | `key_z_loadout` | every weapon and equipment record from `full_loadout` |
| `X` | `key_x_cards` | the red, blue, and green cards and cards 1 to 9 |
| `R` | `key_r_rations` | `20h`, `40h`, and `60h` (BCD) of the three rations |
| `INS` / `DEL` | `key_ins_del` | `CA3Ch` 1 or 0: guards do not notice Snake (`guard_sight`), and Night Sight shows on the radar (`boss_dot`) |
| `T` | `key_t_freeze` | `climate_freeze` |
| `BS` | `key_bs_story` | `beret_trail` (`D430h`) = 2 and `story_forest_crossed`, as `forest_screen` leaves them once Snake has followed the green beret through the forest |
| `^` (`=` on an international keyboard) | `key_caret` | clears `ending_block` (`D700h`-`D71Fh`) and sets `ending_on` (`CAAFh`) |
| keypad `.` | `key_kp_dot` | `dbg_skip_opening` (`E257h`) = 1: `landing_end` skips `opening_call_start` |
| `P` | `key_p` | print `pos_y` and `pos_x` every frame |
| `0`-`9`, `A`-`J` | `warp_key_go` | go to pager `00h`-`13h` |
| keypad `2` `4` `6` `8` | `debug_warp` | step to the neighbouring cell |
| `;` / `:` | `music_up`, `music_down` | step `area_music`, 0 to 8 |
| `STOP` | `pause_step` | pause. `0`-`3` show a VRAM page, up and down scroll, `ESC` leaves |
| `STOP`, `TAB` | `viewer_step` | magnified sprite patterns, up steps on and down back |
| `STOP`, `HOME` | `cursor_step` | a cursor moved by the arrows, with its Y and X |

The live game still reads three of the flags: `CA3Ch` (`guard_sight`,
`boss_dot`), `ending_on` (`page_seq` and others), and `dbg_skip_opening` (`landing_end`). `play_ram_clear`
starts at `CA40h`, so `CA3Ch`-`CA3Fh` are outside the area a new game clears.

A warp puts Snake at cell (1,7), (1,5) for pager `07h`, or (1,6) for `0Fh`,
and keeps `pos_y` and `pos_x`. That cell is empty (`FFh`) in pagers `02h`,
`05h`, `06h`, `0Bh`-`10h`, and `12h`. With the patched ROM in openMSX (Sony
HB-F1XD), warping there did this:

| key | pager | after the warp |
|---|---|---|
| `2` `5` `6` `B` `F` | `02h` `05h` `06h` `0Bh` `0Fh` | scrambled tiles, `scr` `FFh`. Keypad `8` steps to a real screen |
| `E` | `0Eh` | the same. Keypad `4` steps to a real screen |
| `C` `D` `G` | `0Ch` `0Dh` `10h` | the same. No keypad direction leaves. Another warp key does |
| `I` | `12h` | the game moves on to cell (2,9), screen `03h`, and a conversation |

The other ten warps land on a real screen. `J` starts a codec call there.
None of the twenty hung.

How certain: high on the code and on the keys, which are read off the MSX
keyboard matrix. Run in openMSX from live play on the first screen: all
twenty warps, `Z`, `X`, `INS`, `P`, `T`, `;`, keypad `8`, and `STOP` with
`ESC`, `TAB`, and `HOME`. `Z` and `X` were checked on a few records only.
`R`, `DEL`, `BS`, `^`, `:`, keypad `.`, and the paused `0`-`3`, up, and down
were run only as `debug_menu` alone in a Z80 interpreter, not in the game.

## Tile lists at bank 28h 8135h and bank 2Ah 8097h

`unrefd_tile_list_28` (8 records) and `unrefd_tile_list_2a` (6 records) have the form
`draw_list` reads and end in `FFh`. No table word names either address. Every
pointer in them is the tile start of a record in the first tile list of the
same bank, but the counts and bitplanes do not fit the tiles there: the first one
asks for 3 tiles of 1 bitplane where 6 tiles of 2 bitplanes are. Drawn, they
would show garbage. They look like lists of an earlier tile layout.

## The radio matcher's "any" mode

`match_nibs` (`6104h`) reads bit 4 of a trigger record's header. Clear needs
every listed flag. Set branches to `nib_one`, which looks for one. No record in
pair 30/31 sets bit 4. The branch also has a fault: a set flag that is not the
last leaves through `nib_rest`, which clears carry, so it would hit only when
the last flag is set and the others are clear.

## Carrie's call

A call that nobody gets to hear: `text_carrie`. A child answers on Campbell's portrait: "Mister, Mr.
Snake? I'm Carrie. Papa went fishing. It's all right, he took the radio with him. The frequency is
140.99." Its follow-up is still there. `mark_carrie` sets `story_freq_miller_99` and moves slot 1, Miller,
from 140.38 to 140.99. The word `9D50h` occurs once in the whole ROM, in `marked_scripts`, the list of
scripts with a follow-up, and that list only tells what to do when a script starts. No trigger list, roll
table or incoming call names it.

The two places that know the new frequency disagree. `mark_carrie` stores `99h`, and `codec_slots_init`,
which sets the contacts again after CONTINUE or a load, stores `98h`. With the flag set by hand in an
emulator, Miller answered on 140.98 after CONTINUE, and nobody on 140.99 or 140.38.

Carrie has no portrait and no name of her own. The speaker byte is `speaker_campbell`, so the box prints
Campbell's name. The portrait of an answer goes by the frequency (`portrait_answer_open`), not by that
byte. No frequency or screen is recorded for the call.

Where it may have belonged is a guess, from three things. `mark_carrie` moves Miller, so Papa is most
likely he, and she would answer on his old 140.38. In the bank her text comes right after
`text_campbell_wis_ohio` ("Master Miller might know") and `text_campbell_miller` ("The frequency is
140.38"), the two of `roll_campbell_wis_ohio`, which Campbell answers with once the pigeon is caught. And
Miller's answer at that point is `text_miller_wis_ohio`, on the pigeon's note. In openMSX, on the Tower roof
with the pigeon flags set by hand, her script was put in place of Miller's answer on 140.38. `mark_carrie`
ran, and calling 140.99 then got `text_miller_wis_ohio` from Miller with nothing more forced.

## Lines nobody says

Six texts are written out in full, and no trigger list, roll table or table of texts points at them:

- `unrefd_miller_wind` (pair 30/31): Miller says that a cigarette shows the wind. In the game the fan
  tells Snake about the wind (`text_fan_wind`).
- `unrefd_campbell_searchlight` (pair 30/31): Campbell on timing the searchlight and moving from shadow
  to shadow. It follows his two tips on the trucks before Zanzibar.
- `unrefd_child_night_binoculars` (pair 32/33): a child asks if Snake has heard of binoculars that see
  at night.
- `unrefd_big_boss_1` to `unrefd_big_boss_3` (pair 32/33): Big Boss shouts "Snake!!", "Not yet... not
  yet..." and "Snake... not yet...". What he shouts while he burns is in `speech_lines` instead, in the
  small box over his head.

The other `unrefd_` texts of the two pairs are the last line of the text before them a second time, or
the whole of it in the case of `unrefd_petro_past_01`. All of this is from reading the tables, not from a
trace.

## Story flags nothing uses

Ids `00h` and `95h` of `banks/story.inc` are never set, cleared, or tested.
`story_always` (`86h`) starts set and nothing clears it. Holly's record for the
spiral staircase tests it with two others, so that test always passes. The
flags marked "Nothing tests it" in `story.inc` are written and never read. The
search covered every operand from `story_flags` (`D7D0h`) to `D7E4h`, the ids passed to
`set_story` and `test_story`, and every trigger record. The ROM does not show what
any of them was for beyond the event that writes it.

## Flags that do nothing

Each of these bytes is written but no instruction was found that acts on it.
The search covered every operand in `CA00h`-`CBFFh`, `D400h`-`D4FFh` `D700h`-`D7FFh` and `DF00h`-`DFFFh` and the `inc l` / `inc hl`
runs beside them.

- `CA02h`: `attract_keys` stores `40h` when a button starts the game, and END on
  the continue menu and the end of the ending clear bit 6. Nothing reads it.
- `CA58h`: `stand_tick` and `fn23` return when it is set. The only stores,
  in `stand_reset`, `init_play`, and `play_ram_clear`, are 0, so neither ever does.
- `CAB4h`: `radio_radar_tick` stores 1.
- `CABFh`: `tap_code_unused` stores 1 and has no caller. `tap_code_tick` clears the byte with
  `tap_code_on`.
- `CADCh`: the two fade steps count it 0 to 2 and start over. Only the count
  itself reads it.
- `CAEAh`: `heli_stinger_hit` stores 1 when a stinger hits the Hind D.
- `death_song_over` (`CB58h`): `end_test_8d` stores 1 when the death song ends, and `death_wait` clears
  it. The wait runs on `death_wait_left` alone.
- `disk_error` (`C396h`): `disk_err_handler` stores 1. Nothing reads it.
- `disk_saves_found` (`C395h`): a bit for each slot with a file. Only `disk_find_saves` sets it, which
  nothing calls.
- `song_94_over` (`C695h`): the driver stores 1 when song `94h` ends. Nothing reads it.
- `DCD0h` to `DCFFh`: `cars_walk` goes over 16 elevators, but only ten exist. Nothing fills the rest, so it skips them.
- `D421h`: `sauna_man_place` stores a random 1 to 4 when it sends the nude man into the sauna.
- `D70Bh`: `ending_black` stores 1 before the helicopter rises. In the ending nothing reads it. The
  weapon menu uses the byte as `weapon_cursor`.
- `DFF1h` and `DFF3h`: `gas_room_start` clears both. Nothing else touches them.
- `D439h`: `paint_box` stores a position there. It has no caller and nothing
  reads the word.

`pickup_box_tick` also tests `pickup_box_more` for 2, and only 0 and 1 are stored.

## A test in equip_spend that never does anything

`equip_spend` (`BEB7h`, banks 1-3) uses up one of an equipment item. It then
calls `weapon_is_empty` with the same id, where `equip_is_empty` would be the
test for equipment, and clears `owned` in that record when its count is 0.
Counted from `weapon_recs` (`D600h`), the id is another item's:

| Used up | Id | Record it tests |
| --- | --- | --- |
| Cold medicine | `0Ch` | `rec_lighter` (`D62Ch`) |
| B1 ration | `20h` | `rec_blue` (`D67Ch`) |
| B2 ration | `21h` | `rec_green` (`D680h`) |
| B3 ration | `22h` | `rec_card1` (`D684h`) |

The clear never takes anything away. Those four count 1 while he has them,
and at 0 they are not owned anyway. Only the two guns stay owned at 0, and
their ids, 1 and 2, are the cigarettes and the binoculars. Those are spent
only in `discard_mode`, when `discard_start` has already taken the guns.
Each caller makes the right test itself, with `equip_is_empty`, so the used
item does go when its last one is spent. This is from reading the code. No
trace has run through it.

## No password from the continue menu

The save menu opens from two places: F5 in the game (mode 5, step 8) and SAVE on the continue menu
(mode 6, step 3). `password_keys` reads the kana keys only in mode 5 step 8. So on the continue menu
LOAD, PASSWORD shows the empty grid, but only the cursor, the space and RETURN work, and no
password can be typed. In an emulator the same four keys gave four characters from F5 and none from the continue
menu. The way round it is to choose CONTINUE and then press F5.

## Two songs that never play

Songs `6Bh` and `6Eh` are whole pieces that nothing starts, not even the 140.07 radio. Hear them in
`snd/music/6B_unused.ogg` (54 seconds) and `snd/music/6E_unused.ogg` (1:44). Their stubs are
`bgm_unused_6b` and `bgm_unused_6e`.

They are other versions of two songs in use: `6Bh` of `6Ah`, the theme of the first area, and `6Eh` of
`6Dh`, the Tower theme. The tunes were compared by the pitch classes in the first 30 seconds of the Ogg
files, with every other song in `snd/music`. The distance is 0.02 for `6Bh` and `6Ah` and 0.04 for `6Eh` and
`6Dh`. The next nearest song is at 0.31 and 0.26. The streams are not byte copies.
The ROM does not show which version came first.

Ids `58h`, `5Fh`, `75h`, `8Fh`, and `95h` have stubs without a caller too, but they are empty.

## Four commands of the sound driver

No song has a command `DFh`, `E6h`, `E7h` or `F7h`. `cmd_unread_on` (`F7h`) stores a byte in `unread_20` and sets
bit 7 of `play_flags`, and `cmd_unread_off` (`DFh`) clears the bit. Nothing reads either, so what they
were for is not known. `E6h` and `E7h` change the period of the PSG's own envelope without starting it
again. The songs only set all of it, with `E5h`, which runs through the code of the other two.

## Two fades of the sound driver

The driver takes the control codes `F8h` and `F9h`, and `snd_fade_f8` and `snd_fade_sfx` would send
them, but nothing calls those two. `F9h` fades the sound effect channels. `F8h` fades PSG A and B and
SCC 2, 4 and 5, and then ends four of the five: `fade_cut_f8` leaves out PSG A, which plays on. Both
were run in the driver on their own.

## Two sprite orders for two followers

`sprites_order_unused_a` and `sprites_order_unused_b` (bank `0B`) are two of the orders in which the
sprite tables of Snake and his followers are uploaded. Their only branches are in
`sprites_two_followers`, when Snake is above `follower_a`. The two tests there compare
`follower_a`'s and Snake's `pos_y` with the first byte of `follower_b`, which is its `state` (1 to
3). That is below any `pos_y` on the screen, so `sprites_snake_above` is always taken. The other half of the
routine reads `follower_b`'s `pos_y`, the byte at `E24Bh`, and these tests were probably meant to
as well. In a trace with Snake at 80h and `follower_a` at A0h or B0h, only `sprites_snake_above` ran, with
`follower_b` at 60h, A0h, and B0h.

## break_handler

`break_ptr` (`ADBCh`, bank 06) points at `break_handler`, beside
`disk_err_ptr`, which `DISKVE` (`F323h`) takes. No instruction loads `ADBCh`,
so the handler never runs. `disk_err_type` (`AD92h`) has no caller either.

## Four mines that never appear

Behind the Zanzibar Building (zone `07h`) `mines_load` puts the mines of two screens into
`mines_placed`: 15 for cell (3,7) from `mines_rear_37`, then 4 for cell (4,7) from
`mines_rear_47`. Both lists start at the first slot, so the second overwrites the first four
of the other: (10h, 40h), (18h, 18h), (18h, 58h) and (18h, 78h). A RAM dump in the emulator
shows it. Zone `0Ah` does the same with two lists but starts the second at slot `0Ah`.

## The remote missile's smaller hit on a boss

A remote missile that meets a boss explodes there with `80h` in `explosion.how`, and nothing reads
that bit. `explosions_hit_bosses` (bank 07) does test bit 7 of byte 7 to take 3 off instead of 6,
but at the boss (`IX`) and not at the explosion (`IY`). There it is the sign of his speed
(`dpos0`). So a missile takes 6 like any other explosion, and every explosion takes 3 from a boss
who is walking up, or who last walked up and stopped, since `dpos0` is kept. Probably the explosion
was meant. In openMSX, thrown grenades took 3 off Predator (`96` to `93`) after he walked up and 6
after he walked down, in every one of 32 hits. The other bosses were not tried. Mines cannot be
chosen there: `weapon_veto` refuses them in his jungle.

## Shots tested against 32 bosses

`shots_hit_bosses` (bank 07) goes round its inner loop `20h` times, where every other boss loop
has 4 slots. The other 28 are the bytes from `D880h` to `DBFFh`: flags, the radar map, and the
sprite colors. It takes one for a boss when the kind is 3 or more, `can_hit` is not 0, and the two
cell bytes match Snake's cell. RAM dumps of a few screens show candidates only among the sprite
colors: on a screen of cell (3,3), with a guard in color 3, one stood in the top left corner. A shot
there would vanish and take points off a sprite color. This was not seen happening in the game.

## The turn while crawling

`snake_puts` and `snake_shapes` (bank `0C`) have a picture 7: the short turn between two directions
while Snake crawls, like 5 and 6 for walking. `turn_tick` makes that number from `player_state` 2
plus 5, but it returns first when `crouched` is set, and Snake cannot crawl without it. No other way
to picture 7 was found. Forced in the emulator it comes out as two loose pieces, one above the other.

Its colors come from the first four pairs of `snake_ids_crouch` (`crawl_turn_ids`), the ones for
crouching. `snake_ids_turn_crawl` (bank `3F`) looks like the list meant for it, but only
`snake_colors_turn` could read that, for pictures 5 and 6, and those have `player_state` 0 or 1. Its pair for
the right looks wrong too: `08h`, `14h`, the one for the left (`14h`, `08h`) the other way round.

## One set of Snake's colors

`snake_colors_b_07` (bank `3F`) is in the table `snake_colors_b`, but no list of `snake_ids_*` has number 7
in second place. It sits between the colors for crawling up and for crawling left.

## Eight routes no guard walks

`guard_routes` (bank `08`) has a route for a guard that no spawn record asks for: `route_3f_4` on Zanzibar 3F,
`route_b1_2`, `route_b1_3` and `route_b1_6` on Zanzibar B1, and `route_tower_rear_2`, `route_tower_rear_3`,
`route_tower_rear_5` and `route_tower_rear_11` on the Tower rear. Only `spawn_put` writes `guard.route`, so nobody
ever gets one. They are whole routes through those screens. It looks as if these places once had more guards.
In openMSX, a guard put on `route_b1_3` and one on `route_b1_6` each walked it on the screen it was made for,
with its stops. The other six were not tried.

## The still guard's dazed state

`still_guard_run` (bank `08`) tests the state of a guard who only stands. It takes 8 from it, jumps away on zero, and
then jumps on zero again, where one more `dec a` is missing. So the jump to `guard_dazed` for state 9 is never taken.
Hit outside an alert, he stays in state 9 until an alert, and his `hits` do not go back to 3 as another guard's do.
He only stands anyway. Harmless. This is read from the code, not tried.

## A routine that ends in its own table

`search_time_set` (bank `0F`, `BE48h`) stores the time a search lasts and has no `ret`. The Z80 runs on into the table
behind it, `search_times`. The bytes there are `ld a,b`, `sub b`, `and b` and `nop`, which leave A at 0 with the zero flag
set, and then the low byte of the entry for rank 6, `C8h`, is a `ret z`. So it comes back, and nothing goes wrong.

## The flag for Holly in the alert test

`alert_guards_left` (bank `0F`) means to test `story_holly_back`, which is set once scene 7 has run and
Holly waits by the elevator. Set, it would keep an alert going. The `ld a,(hl)` is missing. It tests `phase` instead, 1 to 3, against the mask `08h`, so the test never
holds, and an alert after that scene ends like any other.

Tried in Zanzibar B1 with the flag set by hand, as released and with `A` loaded from `(HL)` at the
`and`. In an ordinary room the two runs were the same. With `car_phase` held at 2 (the elevator
moving) and no guards left, the released game ended the alert and the fixed one kept it going. It
was not tried in the escape itself.

## Three sprite entries no screen has

`sprite_entries` (bank 23, `60B7h`) says which sprites a screen loads. Entries 4, 5 and 6
are in no list of `zone_sprite_lists`, and are not the one an unlisted screen gets.

- Entry 4 is Black Color. The game loads him with `black_color_sprites_load` instead,
  and only until he is beaten.
- Entry 5 is the hamster. `actor_sprites_load` has a branch for it that also loads the
  camera that looks down at pattern E0h. The hamsters are in room 39h, and
  `room_sprites_pick` loads them there, without the camera.
- Entry 6 is the refuse bar at pattern 40h. The screen with the bar has entry 7, which
  loads it at F0h, next to the guards.

`sprite_streams` also lists Big Boss in flames and Pettrovich (numbers 16h and 1Ah).
Nothing loads 16h by number. 1Ah is caught first and loads Pettrovich as he fights,
from bank 3A.

## A test for Zanzibar 4F that decides nothing

`zone_tiles_restore` (bank 00) compares `pager_index` with 4 and jumps to the next
instruction if it is another zone. Both ways lead to the same place.

## Odds one rank short

`guard_drop_odds` (bank `07`, `B447h`) says how likely a killed guard leaves something, by `rank`. It has
seven entries, and `rank` goes to 7, once all seven bosses that raise it are beaten. The eighth byte is the
`push hl` after the table, `E5h`. The entry for rank 6 is `E8h`, and because only every fourth value is
compared, both come to the same 6 in 64. Harmless. This is read from the code.

## A repeat count that never counts

The bends and vibratos of the music (`pitch_env_step`, bank 10h) are lists that end with `FBh` and
how often to repeat, `E0h` or `A0h` times. `pitch_env_loop` compares that number with
`pitch_loop_cnt`, but adds 1 to `vol_loop_cnt`, the counter of the volume envelope. So
`pitch_loop_cnt` stays 0 and a vibrato goes on until the note ends. `venv_loop`, the same routine
for the volume, counts in the byte it compares. In a note with ADSR the same byte is `fall_no`,
which counts the steps of its fall, so each round of a vibrato counts as one more step. This is from
reading the code. What it does to the sound was not listened for.

## Color lines that slip in two explosions

A harmless bug. A sprite has 16 color bytes, one a line. `blast_2_put` (bank `0A`), the large blasts on
Metal Gear, steps 17 on from one sprite to the next, so the colors of each sprite start a line later than
those of the one before. The bytes it steps over keep the colors of the small blasts (`blast_1_colors`),
which shows as white streaks. `mg_shot_draw` (bank `0E`), Metal Gear's missile, steps only 15, so the last line of the first
sprite takes the second one's color. That shows only while the missile explodes. The bridge explosion has
the same four frames as the large blasts, and its code (`burst_colors`, bank `0A`) steps 16. Run in the
emulator, all three come out as on `gfx/sprites/effects.png`.

## Four frames of Big Boss

`boss_patterns_big_boss` and `boss_frames_big_boss` hold 24 frames. Frames `10h` to
`13h` name the patterns `40h/48h`, `50h/58h`, `60h/68h` and `70h/78h` for his upper
and lower half. The first is the same as frame 0. Going by how frames 0 to
`0Fh` use those patterns, the second has the two halves the wrong way round, the third
is two upper halves and the fourth two lower ones, so none of them shows a whole man.

Every write to his frame in `big_boss_run` was followed. The walk and the dodge give 0
to 7, the look to a side adds 8 or 9 to an even one of those, the explosion is `80h`
to `82h`, and in flames he is `14h` to `17h`. Nothing gives `10h` to `13h`. The ROM
does not show what they were for.

## The camera that looks up

`kind_camera` has four frames: 0 up, 1 down, 2 left, 3 right. `camera_load` takes the
frame from the last byte of a track in `camera_tracks`, and nothing changes it later.
All 13 tracks hold 1, 2 or 3. The picture that looks up is loaded with the one that
looks down (`sprites_camera_down`, on Zanzibar 3F and Tower floor 20). It is `1500` on
`gfx/unused.png`.

The rest of the code is ready for it: `camera_sight_steps` has a step for up too. In openMSX,
a camera set to frame 0 on Tower floor 20 screen `04h`, at the upper edge of the wall block
where the game's own camera looks down, showed that picture, saw Snake in the corridor above
and raised the alarm. The place was made up: the ROM has no track for one.

## Two pictures of Natasha's eyes

`eyes_frames_natasha` (bank `2C`) has five pictures and every other face three. The first
three are open, closed, and a look to the side, like the others. `eyes_natasha_3` and
`eyes_natasha_4` are two more, with tiles of their own. `portrait_eyes` takes the number
from `eye_frame` (bank `06`). Its two tables hold only 0 to 2 (`eye_frames`) and 0 and 1
(`natasha_eye_frames`), and `natasha_face` fixes frame 0 or 1. Her second face (`0Bh`) does
not have them. They are `09 E3` and `09 E4` on `gfx/unused.png`. `eyes_natasha_3` is the look
to the side and `eyes_natasha_4` the open eyes, with the whites reddened, as if she had
tears in her eyes. That is a reading of the pictures. The ROM does not show what they were for.

## The other picture of the lighter's flame

`sprites_lighter_flame` (bank `2F`, `BF13h`) has two pictures of the small flame, patterns
`10h` and `14h`. `flicker_pattern` (bank `0B`, `B315h`) is meant to show them by turns: it
shifts `tick` twice with `RRA` and returns with `10h` on `Z`. But `RRA` leaves `Z` alone, and
`flame_flicker`, the only caller, comes there with `Z` clear. So the flame is always
`14h`. The two colors do take turns (`flame_colors`). Run with every value of `tick`, the
routine never gives `10h`. The picture is `10 0A` and `10 09` on `gfx/unused.png`.

## The steps of the brackets in the intro

White brackets close in on five parts of Metal Gear in the intro. `brackets_close` (bank
`0D`, `8DAAh`) keeps the number of the place in `C`, then clears `BC` with an `LDIR`
before it looks up `brackets_delta_ptrs` (`8DEDh`). So all five move by the first list
of `brackets_deltas`. The other four words, and the 36 bytes of steps from `8E0Bh` on, are
never read. No other code names the two tables. The list at `8E0Bh`, meant for
the turret and the legs, has steps for 8 sprites and runs on into the next one, but
the brackets have 10. The ROM does not show whether they were ever 8.

## Metatiles no screen shows

Eleven metatiles have a picture, and no screen or room names them. Only those with
a tile that no screen draws are counted. A gap in a tile set made of tiles in use
is not.

| Zone | Metatiles | Picture |
| --- | --- | --- |
| `00` and `09` (one tile set) | `8A24h` `8A34h` `8A44h` | the right side of a striped platform on legs |
| `02` Zanzibar 2F | `9134h` `9394h` `93D4h` `96E4h` `97E4h` | gratings and pieces of machines with striped edges |
| `07` Zanzibar rear | `9974h` | the top left corner of something sunk in the sand |
| `08` Zanzibar B3 | `A9B0h` | something brown between two gray walls |
| `0A` Tower rear | `B5E4h` | the corner of a wooden floor |

They are on `gfx/unused.png`, and by zone on `gfx/metatiles/zone_NN_<name>_unused.png`. The search covered the screens of
all zones, the rooms, the forest while Snake is lost and the slide. The pictures are named
by their looks alone.

## Routines without a caller

These are whole routines that no call, jump, or table word reaches. Most are
variants of a routine the game does use.

- Bank 00: `list_lmmm0`, `list_hmmm0`, `hmmm_page2`, `hmmm8_page2`,
  `hmmm8_vram`, `hmmm8_60`, `tile_y_c0`, `unpack_vram_rev`,
  `unpack_vram_hdr_rev`, `vram_write1_d`, `draw_80`, `draw_c0`, `hide_mid`,
  `hide_tail`, `show_room`, the pagers `page_a000_31` and `page_a000_33`, nine of
  the `grid_*` copies (`grid_lmmm2_other_00` to `grid_hmmm2_0_c0`), and a twelfth
  way to copy a tile that no style picks (`grid_hmmm3_0`). Also ten wrappers for
  a caller's bank: `radar_show_07`, `blast_tiles_load_0a`, `radar_finish_04`,
  `alert_panel_other_07`, `alert_panel_other_07b`, `area_song_enter_09`,
  `redraw_map_09`, `draw_mine_04`, `erase_mine_04` and `radar_blank_07`.
- Banks 01–03: the sound stubs `bgm_empty_8f`, `bgm_unused_6b`, `bgm_unused_6e`, `bgm_empty_75`,
  `sfx_empty_58`, `snd_fade_f8`, `snd_fade_sfx`, `sfx_empty_5f`, and `bgm_empty_95`, plus `flip_follower_a`,
  `flip_follower_b`, `try_nudge_alt`, `nudge_y_4`, `map_fill_70`, `actor_neighbor`,
  `noise_call_unused`, `box_pos`, and `clear_this_page`.
- Banks 01–03 also hold 41 far-call wrappers (`<routine>_<bank>`,
  `<routine>_far`, `call_<routine>`) that nothing calls.
- Bank 04/05: `edge_cmp`, `paint_box`, `shot_6_unused`, `area_song_play`, and the wrappers
  `boss_sprites_0e`, `actors_alert_far`, `notice_show_08` and `box_close_04`. Bank 07:
  `elev_floor_unused`, `collapse_ret`. Bank 0A: `collapse_stamp_x`. Bank 0B: `tap_code_unused`. Bank 0C: `disk_find_saves`, `restore_actor`, `snake_colors_throw_unused`, `snake_sprite_five`,
  `snake_sprites_off`. Bank 0F: `heli_copy_pic`.

This comes from the assembled names and the traced dispatch tables. A computed
jump the trace missed would show up as one of these.
