#!/usr/bin/env python3
# Copyright 2026 Akop Karapetyan
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

"""gfx/unused.png: the graphics in the ROM that the game never shows.

docs/UNUSED.md has an entry for each and says what was searched. By row:

  1  Metatiles no screen names: the zone, then the CPU address. Zone 09 has the
     three of zone 00 too. gfx/metatiles/zone_NN_<name>_unused.png has them by zone.
  2  Natasha's eyes 3 and 4 (eyes_natasha_3, eyes_natasha_4), on her face.
  3  Big Boss, frames 10 to 13.
  4  Snake's turn while crawling (picture 7), by pose_id 1 to 4. It comes out in
     loose pieces: the code stacks sprites that are drawn to lie side by side.
  5  The camera that looks up (kind_camera, frame 0).
  6  The other picture of the lighter's flame (flicker_pattern), in its two colors.

Usage (from repo root, after make):
  python3 tools/unused.py
"""

from __future__ import annotations

import os

import effects
import pictures
import sprites
import tiles
from maps import ROM_PATH, ROOT, Rom, palette_for

PATH = os.path.join(ROOT, "gfx", "unused.png")
CRAWL_TURN_LINE = 0xF0


def metatiles(rom):
    used, per = tiles.scan_tile_sets(rom)
    seen, pages = tiles.placed_tiles(rom, per)
    row = []
    found = set()
    for pager in range(0x14):
        for cells in tiles.unused_cells(rom, pager, used, per[pager], seen, pages[pager]):
            for label, rgb in cells:
                if label not in found:
                    found.add(label)
                    row.append((f"{pager:02X} {label}", rgb, 32, 32))
    return row


def crawl_turn(rom):
    vram = sprites.snake_sheet(rom)
    pal = sprites.snake_palettes(rom, sprites.snake_groups(rom))[0]
    row = []
    for n in range(4):
        line = CRAWL_TURN_LINE + n
        pair = [sprites.snake_byte(rom, sprites.SNAKE_HELD + 2 * n + i) for i in range(2)]
        width, height, rgb = sprites.snake_image(
            vram, ((line, 0), (line, 64)), sprites.snake_colors(rom, *pair), pal, sprites.SNAKE_TALL)
        row.append((f"07{n + 1:02X}", rgb, width, height))
    return row


def lighter(rom):
    pal = palette_for(rom, effects.ZONE_PRISON_B3, 0)
    return [effects.lighter(rom).draw(f"10 {ink:02X}", [(0, 0, 0x10)], [ink], pal) for ink in (0x0A, 0x09)]


def main():
    rom = Rom(ROM_PATH)
    gens = sprites.entry_map(rom)
    rows = [
        metatiles(rom),
        [pictures.portrait(rom, 9, "E", n) for n in pictures.EYES_UNUSED],
        sprites.big_boss_unused(rom, gens),
        crawl_turn(rom),
        sprites.camera_unused(rom, gens),
        lighter(rom),
    ]
    width, height = sprites.rows_sheet(PATH, rows)
    print(f"{os.path.relpath(PATH, ROOT)}  {width}x{height}  {sum(map(len, rows))} pictures")


if __name__ == "__main__":
    main()
