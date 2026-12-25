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

"""1bpp font sheets. One 8 by 8 glyph per cell, headed by its two-digit id.
Each file is the label it is drawn from.

  gfx/fonts/glyphs_text.png bank 2E. glyph_rows at Y 0, color 7. Ids 00h-75h.
  gfx/fonts/glyphs_katakana.png Y 20h, ids 80h-D3h. glyphs_punctuation.png Y 38h, E0h-EDh.
  gfx/fonts/glyphs_kanji.png bank 2D. An F8h text byte indexes these. Same color 7.
  gfx/fonts/glyphs_ending.png bank 3A. ending_glyphs_load, color 5 of ending_pal_heli.
  gfx/fonts/glyphs_prologue_0.png bank 3C. prologue_load at Y 0, palette index 0Fh.
  gfx/fonts/glyphs_prologue_1.png Y 40h. glyphs_prologue_2.png Y 80h. glyphs_prologue_3.png Y C0h
                            (8Bh glyphs). The ending copies these from page 3
                            and prologue_text_white sets index 0Fh to 7,7,7.

A set bit is the ink. A clear bit is a visible off-colour, not palette index 0.
MSB is the left pixel, matching glyph_expand.

Usage (from repo root, after make):
  python3 tools/fonts.py
"""

from __future__ import annotations

import os
import sys

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, _HERE)
from maps import ROM_PATH, Rom  # noqa: E402
from tiles import sheet  # noqa: E402

ROOT = os.path.dirname(_HERE)
FONT_DIR = os.path.join(ROOT, "gfx", "fonts")

# Clear bits. Dark, so the white ink shows. Not a palette index.
PAPER_DARK = (48, 52, 68)

# glyph_rows / font_sheet_draw. Play palette color 7 is 7,7,7.
INK_WHITE = (255, 255, 255)
# ending_glyphs_load. ending_pal_heli color 5 is R 7, B 3, G 4.
INK_SCENE = (255, 146, 109)
# prologue_load stores index 0Fh. prologue_text_white sets that index to 7,7,7.

SCALE = 8
COLS = 16


def glyphs(rom, bank, window, addr, count):
    base = bank * 0x2000 + (addr - window)
    raw = rom.data[base:base + count * 8]
    if len(raw) != count * 8:
        raise SystemExit(f"glyph read at {addr:04X}h ran past the ROM")
    return raw


def cell(raw, i, ink, paper):
    rgb = bytearray()
    for row in raw[i * 8:(i + 1) * 8]:
        for bit in range(8):
            rgb += bytes(ink if row & (0x80 >> bit) else paper)
    return bytes(rgb)


def write_sheet(name, raw, first, ink, paper):
    cells = []
    for i in range(len(raw) // 8):
        cells.append((f"{(first + i) & 0xFF:02X}", cell(raw, i, ink, paper)))
    path = os.path.join(FONT_DIR, name + ".png")
    w, h = sheet(path, cells, 8, SCALE, COLS)
    print(f"{os.path.relpath(path, ROOT)}  {w}x{h}  {len(cells)} glyphs")


def main():
    rom = Rom(ROM_PATH)
    os.makedirs(FONT_DIR, exist_ok=True)
    for stale in ("dialogue.png", "kanji.png", "intro.png"):
        old = os.path.join(FONT_DIR, stale)
        if os.path.exists(old):
            os.remove(old)
    write_sheet("glyphs_text", glyphs(rom, 0x2E, 0x8000, 0x97E2, 0x76), 0x00, INK_WHITE, PAPER_DARK)
    write_sheet("glyphs_katakana", glyphs(rom, 0x2E, 0x8000, 0x9B92, 0x54), 0x80, INK_WHITE, PAPER_DARK)
    write_sheet("glyphs_punctuation", glyphs(rom, 0x2E, 0x8000, 0x9E32, 0x0E), 0xE0, INK_WHITE, PAPER_DARK)
    write_sheet("glyphs_kanji", glyphs(rom, 0x2D, 0xA000, 0xBADB, 0x80), 0x00, INK_WHITE, PAPER_DARK)
    write_sheet("glyphs_ending", glyphs(rom, 0x3A, 0xA000, 0xB093, 0x26), 0x00, INK_SCENE, PAPER_DARK)
    title = (
        ("glyphs_prologue_0", 0x8000, 0x100),
        ("glyphs_prologue_1", 0x8800, 0x100),
        ("glyphs_prologue_2", 0x9000, 0x100),
        ("glyphs_prologue_3", 0x9800, 0x8B),
    )
    for name, addr, count in title:
        write_sheet(name, glyphs(rom, 0x3C, 0x8000, addr, count), 0x00, INK_WHITE, PAPER_DARK)


if __name__ == "__main__":
    main()
