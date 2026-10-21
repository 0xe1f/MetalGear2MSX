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
