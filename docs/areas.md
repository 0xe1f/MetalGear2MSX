# Area grids

`load_zone_map` fills `zone_map` (`D900h`) from `zone_cells` (bank `1E`, `B8A5h`, one word per zone).
Each byte of a zone's list is `cell0 * 16 + cell1`, and the list order is `screen_id`.
`cell0` increases through the up edge and `cell1` through the right edge, so the top of each grid is up and the right is right.
A cell written after the list's `FFh` is shown as the stored byte, not the running screen count.
A room (`gfx_id` other than 0) uses the second table at `BA18h` instead. The zone stays selected. Which rooms sit on which zone is in `banks/zone.inc`.
Zones that share one tile-set table: the Zanzibar exterior with the Tower exterior (`00`/`09`), the Zanzibar rear with the prison escape (`07`/`11`), and Tower floor 10 through the stairs (`0C`–`10`).

Ids are in `banks/zone.inc`. The sheet for each one is `gfx/maps/zone_NN_<name>.png`.
The sheet draws that zone's rooms under the map. A room is labeled with its gfx id, and a room of several screens keeps the layout from `BA18h`. Two screens are on no list and are headed by the address of their ids: `7AF8` under the Zanzibar rear is the forest while Snake is lost (`screen_forest_lost`), and `gfx/maps/slide.png` is the slide (`screen_slide`).
`gfx/tilesets/zone_NN_<name>.png` is the zone's 8 by 8 tiles (the page-2 atlas, headed by VRAM address, each in the palette of a screen that draws it, or of the zone's first screen when none does) and `gfx/metatiles/zone_NN_<name>.png` is its 4 by 4 cell metatiles (headed by CPU address, one run per tile set). An id is drawn with the index nibbles of a screen that names it. A screen whose nibbles pick different tiles is a second cell, headed `NN AAAA`. A palette swap alone is not repeated. `zone_NN_<name>_unused.png` next to it holds a metatile no screen names only when it contains an 8 by 8 that no screen draws. A gap made of tiles other screens already use is left out. `make gfx` writes all of them, and the 1bpp fonts in `gfx/fonts/`, each named for its label. `glyphs_text`, `glyphs_katakana`, `glyphs_punctuation`, and `glyphs_kanji` are color 7. `glyphs_ending` is color 5 of `ending_pal_heli`. `glyphs_prologue_0`, `glyphs_prologue_1`, `glyphs_prologue_2`, and `glyphs_prologue_3` are index `0Fh`, which the ending sets to white.

`gfx/pictures/` has what is no map, sprite or font: the faces with their mouths and eyes, the radio, the weapons and items, the parts of the status panel, the title, the start picture and the logos, the prologue, the intro, the ending and the cast, Natasha's two poses, the elevator, the truck, the Hind D and Metal Gear. `tools/pictures.py` says what each sheet holds and what its numbers mean. `tools/scenes.py` puts whole screens together: `intro_scenes.png` the intro with its credits, labels, brackets and flashes, `staff_roll.png` the names over the sunset, and `game_over.png` Game Over, its menu and PAUSE. `gfx/pictures/map_changes.png` has what changes on a screen (the grinder, the broken bridge, the sinking floors, the belts, the sleeping guard, the doors) and `gfx/sprites/effects.png` the shots, the explosions, the helicopter and the flames (`tools/effects.py`). `gfx/unused.png` (`tools/unused.py`) has the graphics the game never shows, each with an entry in `docs/UNUSED.md`.

| id | place |
| -- | -- |
| 00 | Zanzibar Building, exterior |
| 01 | Zanzibar Building, 1F |
| 02 | Zanzibar Building, 2F |
| 03 | Zanzibar Building, 3F |
| 04 | Zanzibar Building, 4F |
| 05 | Zanzibar Building, B1 |
| 06 | Zanzibar Building, B2 |
| 07 | behind the Zanzibar Building, north toward the Tower (jungle, then desert) |
| 08 | Zanzibar Building, B3 |
| 09 | Tower Building, exterior |
| 0A | behind the Tower Building |
| 0B | Tower Building, floor 1 |
| 0C | Tower Building, floor 10 |
| 0D | Tower Building, floor 20 |
| 0E | Tower Building, floor 30 |
| 0F | Tower Building, roof |
| 10 | Tower Building, stairs between floors |
| 11 | prison escape |
| 12 | prison, B3 |
| 13 | prison, B1 |

## Zone 00 — Zanzibar Building, exterior

13 screens, count byte `0Dh`. Columns `6`–`8`, rows `1`–`6`.

```
 81*  .. 81*
  0A  0B  0C
  07  08  09
  04  05  06
  01  02  03
  ..  00  ..
```

## Zone 01 — Zanzibar Building, 1F

23 screens, count byte `17h`. Columns `5`–`9`, rows `0`–`6`.

```
 87*  ..  ..  .. 87*
  12  13  14  15  16
  0E  0F  10  11  ..
  09  0A  0B  0C  0D
  04  05  06  07  08
  ..  00  01  02  03
  .. 80*  .. 80*  ..
```

## Zone 02 — Zanzibar Building, 2F

9 screens, count byte `09h`. Columns `6`–`8`, rows `2`–`4`.

```
  06  07  08
  03  04  05
  00  01  02
```

## Zone 03 — Zanzibar Building, 3F

21 screens, count byte `15h`. Columns `5`–`9`, rows `1`–`5`.

```
  ..  11  12  13  14
  ..  0D  0E  0F  10
  08  09  0A  0B  0C
  03  04  05  06  07
  ..  ..  00  01  02
```

## Zone 04 — Zanzibar Building, 4F

24 screens, count byte `18h`. Columns `5`–`9`, rows `1`–`5`.

```
  14  15  16  17  ..
  0F  10  11  12  13
  0A  0B  0C  0D  0E
  05  06  07  08  09
  00  01  02  03  04
```

## Zone 05 — Zanzibar Building, B1

9 screens, count byte `09h`. Columns `6`–`8`, rows `2`–`4`.

```
  06  07  08
  03  04  05
  00  01  02
```

## Zone 06 — Zanzibar Building, B2

36 screens, count byte `24h`. Columns `5`–`9`, rows `2`–`C`.

```
  21  22  23  ..  ..
  1C  1D  1E  1F  20
  1A  ..  ..  ..  1B
  18  ..  ..  ..  19
  16  ..  ..  ..  17
  14  ..  ..  ..  15
  12  ..  ..  ..  13
  0F  ..  ..  10  11
  0A  0B  0C  0D  0E
  05  06  07  08  09
  00  01  02  03  04
```

## Zone 07 — behind the Zanzibar Building

21 screens, count byte `15h`. Columns `5`–`9`, rows `0`–`A`.

```
  ..  .. 89*  ..  ..
  ..  ..  14  ..  ..
  ..  ..  12  13  ..
  ..  ..  10  11  ..
  ..  ..  0F  ..  ..
  ..  ..  0E  ..  ..
  0C  ..  0D  ..  ..
  0A  ..  0B  ..  ..
  05  06  07  08  09
  00  01  02  03  04
 81*  ..  ..  .. 81*
```

## Zone 08 — Zanzibar Building, B3

16 screens, count byte `10h`. Columns `5`–`7`, rows `1`–`B`.

```
  ..  ..  0F
  ..  ..  0E
  ..  ..  0D
  ..  ..  0C
  ..  ..  0B
  ..  ..  0A
  07  08  09
  ..  05  06
  ..  03  04
  ..  01  02
  ..  ..  00
```

## Zone 09 — Tower Building, exterior

5 screens, count byte `05h`. Columns `6`–`8`, rows `0`–`2`.

```
  03  04  ..
  00  01  02
  .. 87*  ..
```

## Zone 0A — behind the Tower Building

25 screens, count byte `19h`. Columns `4`–`A`, rows `0`–`6`.

```
  15  ..  ..  ..  16  17  18
  10  11  ..  ..  12  13  14
  0B  0C  ..  ..  0D  0E  0F
  05  06  07  08  09  0A  ..
  ..  ..  04  ..  ..  ..  ..
  ..  ..  00  01  02  03  ..
  ..  .. 8B*  ..  ..  ..  ..
```

## Zone 0B — Tower Building, floor 1

9 screens, count byte `09h`. Columns `6`–`8`, rows `2`–`5`.

```
 8A*  ..  ..
  06  07  08
  03  04  05
  00  01  02
```

## Zone 0C — Tower Building, floor 10

9 screens, count byte `09h`. Columns `5`–`8`, rows `2`–`4`.

```
  ..  06  07  08
  02  03  04  05
  00  01  ..  ..
```

## Zone 0D — Tower Building, floor 20

7 screens, count byte `07h`. Columns `5`–`8`, rows `3`–`5`.

```
  ..  ..  05  06
  ..  02  03  04
 90*  00  01  ..
```

## Zone 0E — Tower Building, floor 30

6 screens, count byte `06h`. Columns `5`–`7`, rows `1`–`3`.

```
  ..  04  05
  02  03  ..
  00  01  ..
```

## Zone 0F — Tower Building, roof

5 screens, count byte `05h`. Columns `5`–`7`, rows `2`–`4`.

```
  ..  03  04
  ..  01  02
 8E*  00  ..
```

## Zone 10 — Tower Building, stairs

4 screens, count byte `04h`. Columns `5`–`6`, rows `2`–`3`.

```
  02  03
  00  01
```

## Zone 11 — prison escape

6 screens, count byte `06h`. Columns `6`–`7`, rows `1`–`5`.

```
  ..  05
  ..  04
  ..  03
  ..  02
  00  01
```

## Zone 12 — prison, B3

20 screens, count byte `14h`. Columns `6`–`A`, rows `1`–`C`.

```
  ..  13  ..  ..  ..
  ..  12  ..  ..  ..
  ..  11  ..  ..  ..
  ..  10  ..  ..  ..
  ..  0F  ..  ..  ..
  ..  0E  ..  ..  ..
  ..  0D  ..  ..  ..
  ..  0C  ..  ..  ..
  09  0A  0B  ..  ..
  05  06  07  08  ..
  ..  01  02  03  04
  ..  ..  ..  00  ..
```

## Zone 13 — prison, B1

6 screens, count byte `06h`. Columns `7`–`8`, rows `1`–`4`.

```
  ..  05
  ..  04
  02  03
  00  01
```
