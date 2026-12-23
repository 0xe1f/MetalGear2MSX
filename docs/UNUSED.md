# Unused

Material that is in the ROM and well-formed, and that nothing selects.
`unrefd_XXXX` is the other pile: bytes no traced table reaches. An entry
here is referenced, and still never chosen. Each one says what the bytes
are, what would select them, and what was checked.

## speaker_cop and speaker_soldier

`speaker_cop` (`D6h`) and `speaker_soldier` (`DDh`) are slots 12 and 19 of
`table_b3fa` (`B3FAh`, pair 32/33). `step_e22` turns a script byte of
`76h`–`7Fh` into dictionary index 0–9, and `D4h`–`DFh` into index 10–21.
`blit_caa3` (`6723h`) then prints the word that slot points at.
`word_b461` is `COP`. `word_b483` is `へいし`. The table's last slot,
`speaker_nameless` (`DEh`, index 20), is a pointer at `B429h`, the end
marker after `SNAKE`, so a blank name is a bare end and not a leftover
word. `COP` sits between `BLACK` and `ランニング`. `へいし` sits after
`こども`. Scripts select each of those neighbors.

No text in pair 30/31 or 32/33 contains `D6h` or `DDh`, so the dictionary
path never runs for them. `caa3_ids` (`B9A3h`) omits both bytes as well.
Several speakers that do have lines are omitted there too
(`speaker_black_color`, `speaker_running_man`, `speaker_red_blaster`,
`speaker_ultrabox`, `speaker_predator`, `speaker_child`), so a missing
portrait id is not what marks these two unused. The name strings were
filled in. The shipped scripts never select them. The ROM holds no scene,
sprite, or other trace of a character behind either name.

## Night Sight's boss probe

`probe_actor` (`BDCEh`, bank 0F) dispatches on the `D800h` boss kind.
Entry 5, `boss_night_sight`, is `probe_tower_floor_30`. It returns C of 2
only when `pager_index` is `zone_tower_floor_30`. `probe_actors` feeds that
C to `probe_go` (an alert ends) and to `chk_be` (the 140.07 radio is
refused).

`d8_arm` (`6BA5h`, bank 0C) clears all four `D800h` slots on every zone and
loads them from `d8_jt` by pager. Only `d8_b9`, prison B1 (`13h`), loads
`rec_a1b9`, which is `boss_night_sight`. Tower floor 30 (`0Eh`) takes
`d8_a7`, `rec_a1a7`, which is `boss_red_blaster`. A search for
`boss_night_sight` and for direct stores to `D800h` finds no other writer.
`kind_d8` stores `boss_ultrabox` and the bank 04 clear stores 0. So the
test never fires while Night Sight is loaded.

Red Blaster's entry 6, `probe_pager_other`, is the same floor test with C
of 1. The other nine entries each test where that boss is fought. Night
Sight's entry tests Red Blaster's floor. The dispatch is `dec a` into an
eleven-word table, and the kind values come from the load records, so this
is not an off-by-one in the labels.

How certain: high that the code is as described. Medium that nothing stores
kind 5 into a `D800h` slot on floor 30, because the search covered named
stores and the `D800h` address, not every computed `ld (ix+…)` store.
Low on intent. The ROM does not show whether a prison B1 test was
meant, or whether Night Sight was once on floor 30. No trace has run
through this probe.

## Codec contact slots 8, 10, 11 and 12

`pat_a0` (bank 09) seeds `codec_slots` with `A0h`, `A1h` and `A2h` in slots
8, 10 and 11, and `00h` in slot 12. `scan_a0` would select a slot when
`freq_frac` matches it. `step_90` tunes `freq_frac` by BCD add and subtract
with `daa`, so `A0h`–`A2h` are never reached. `hit_a0` returns no hit for
`00h`. The story writers (`st_66`, `id_24`, `st_99`, `lay_90`) touch slots
0, 1 and 3 only. Slot 9 (`07h`) is reachable, and it is in game-notes:
it reads past `lists_8037`. Those eight lists stop at slot 7, so even a
match on slots 8–12 would index past the table.

## CE00 kinds 0Dh, 0Eh and 0Fh

`kind_unused_0d`, `kind_unused_0e` and `kind_unused_0f` (`banks/kind.inc`)
are three ids in the middle of the CE00 kind range. `kind_disp` (bank 04,
`810Eh`) would dispatch them through the word table after `pat_ret`
(`8159h`). Their three words are `0000h`, so a dispatch would jump to the
reset vector. Their neighbours have real handlers: `0Ch` is `A1D6h` in
bank 08, and `10h` is `AA3Bh`.

These were checked, and none of them makes one:
- Every 5-byte spawn record in bank 38. None has a kind of `0Dh`–`0Fh`.
- The ROM, for `ld (ix+0),0Dh`–`0Fh` and the IY forms.
- The computed kind stores in banks 04–0E. Each takes its byte from a spawn
  record, a constant (0, 1, 2, `kind_guard`, `kind_guard_still`,
  `kind_naval_mine`), or a slot that is not CE00.

The alert retag in `phase_gate` writes 1 or 2. Nothing else in the ROM
names the three ids. They are holes in the kind numbering. No routine,
picture list, or colour list survives for them, so the ROM does not show
what they were.

## Pin kinds nothing places

`pin_empty4` (`04h`), `pin_empty13` (`0Dh`), `pin_cigarettes` (`0Fh`),
`pin_empty6` (`14h`), `pin_brooch` (`1Eh`), and `pin_empty30` (`2Ch`)
are ids in `banks/pin.inc`. `apply_id` would fill the matching `D600h`
slot, and `bytes_a67e` has a count for each: 0, `05h`, 1, 1, 1, and 1.
`pin_cigarettes` would fill `equip_cigarettes`. `pin_brooch` would fill
`equip_brooch`. The four `empty` ids would fill the menu slots whose
caption is なにもない.

These were checked, and none of them is passed to `try_pin`:
- The 4-byte records of `list_tab_b7f2` and of the `near_id` table at
  `B6FDh`.
- The 5-byte records of the `gfx_id` table at `B719h` (ids `01h`–`39h`)
  and of the stair list at `BB03h`.
- `timer_42`, which drops `pin_card2`, `pin_card3`, `pin_card8`, and
  `pin_cartridge`.
- `byte_42`, which drops `pin_card7`.

`list_tab_bb13` is the `CBE0h` screen records, indexed by `pager_index`.
`fill_cbe` copies three bytes from the matching screen into `CBE0h`.
`init_play` stores 1 at `D638h` and `D639h`, the cigarette record.
`g5_c` stores 1 at `D674h` and `D675h`, the brooch record. The counts
sit in the table. No spawn uses the six kinds. The ROM does not show
a pickup that was removed.
