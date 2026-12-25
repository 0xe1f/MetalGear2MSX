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

"""Sheets of the pictures that are no map, no sprite and no font: gfx/pictures/.

  portraits.png  One row per face, in the order of portrait_ids: 00 Snake, 01 Campbell,
                 02 Miller, 03 Norden, 04 Holly, 05 Kessler, 06 Pettrovich, 07 Marv,
                 08 Grey Fox, 09 Natasha, 0A Big Boss, 0B Natasha again. First the face
                 at rest, then `NN An` with mouth n and `NN En` with eyes n, as
                 portrait_mouth and portrait_eyes draw them over it. A2 and A3 of
                 Snake have the cigarette. Natasha has two more eyes, on gfx/unused.png.
  radio.png      The radio, the meter at levels 0 to 9 (meter_draw_a), and the mark while
                 the other side speaks (0) and while Snake does (1).
  items.png      The pictures of the menus and pickups. Row 1 is the weapons 01-0D
                 (weapon.inc) and 0E the suppressor. Rows 2 to 4 are the items (equip.inc):
                 23 is the ammunition box and 24 the frozen ration. Row 5 is an item in
                 another state: `0E n` the snake egg, `0F n` the owl egg (4 and 5 the owl),
                 `10 n` the brooch by brooch_frame (0 the freezer key, 4 the sauna key).
                 The snake that hatches is made of sprites: gfx/sprites/objects.png.
  hud.png        The sheet hud_sheet_arrange makes, and the parts of the status panel:
                 LIFE, O2, the stripes under the radar, the box, GAS and CALL. The last
                 row is the signs over the radar for danger and evasion, and the figures the
                 radar shows on Zanzibar 1F (two) and 4F (two).
  title.png, start.png, konami.png, msx.png
                 The title, the fox at the start of a game, and the two logos.
  prologue.png   The belt, the knife, Snake's face and the pistol, each in its colors.
  metal_gear.png The picture the intro and the cast show.
  intro.png      VRAM page 1 during the intro: Metal Gear in lines, the instruments and the
                 parts the intro copies from. Page 3 has the rows from 98h on again, over
                 a grid of thin lines.
  ending.png     The helicopter and the sunset.
  cast.png       The word CAST, the thirteen slides with their names, and AND.
  natasha.png    Natasha lying on the bridge and sitting in the rest scene.
  elevator.png   The inside of the elevator, and its floor signs (elevator_floor_cells).
  truck.png      The inside of a truck.
  machines.png   The Hind D and Metal Gear as they stand on their screens. Both are made of
                 the tiles of the zone.
  letters.png    The large letters of the intro, the title and the staff roll, by tile id.

Every picture is made the way its loader makes it: the tile lists onto pages 2 and 3,
then the cells. Color 0 is black. The addresses are the labels named beside them.

Usage (from repo root, after make):
  python3 tools/pictures.py
"""

from __future__ import annotations

import os

from maps import (
    LEVEL,
    ROM_PATH,
    ROOT,
    Rom,
    apply_colors,
    apply_gfx20,
    build_page2,
    draw_list,
    tile_src,
)
from sprites import Cursor, boss_context, rows_sheet

OUT_DIR = os.path.join(ROOT, "gfx", "pictures")

PAIR_20 = {0x6000: 0x20, 0x8000: 0x21, 0xA000: 0x22}
PAIR_24 = {0x8000: 0x24, 0xA000: 0x25}
PAIR_28 = {0x8000: 0x28, 0xA000: 0x29}
PAIR_2C = {0x8000: 0x2C, 0xA000: 0x2D}
PAIR_2E = {0x8000: 0x2E, 0xA000: 0x2F}
PAIR_34 = {0x8000: 0x34, 0xA000: 0x35}
PAIR_39 = {0x8000: 0x39, 0xA000: 0x3A}
PAIR_3C = {0x8000: 0x3C, 0xA000: 0x3D}
PAIR_3E = {0x8000: 0x3E, 0xA000: 0x3F}
BANK_36 = {0xA000: 0x36}
BANK_38 = {0xA000: 0x38}
PAIR_0D = {0x8000: 0x0D, 0xA000: 0x0E}

COLORS_FACES = 0xB914
COLORS_MENU = 0xB945
COLORS_INTRO = 0xA1D8
COLORS_TRUCK = 0xB98A
COLORS_ELEVATOR = 0xBBF2
COLORS_TITLE = 0xBC23
COLORS_START = 0xBC3C
COLORS_KONAMI = 0xAE95

FACES = 12
MOUTHS = {0: 4}                # with the cigarette. The rest have 2
EYES_UNUSED = (3, 4)           # of Natasha. Every face has 0 to 2

ZONE_REAR = 0x07
ZONE_B3 = 0x12
ZONE_TILE_SHIFTS = 0xA713
HELI_TILES = 0xA34B             # tile_list_zanzibar_rear_slot_3
HELI_COLORS = 0x649C            # color_sets_zanzibar_rear
BOSS_REC_HELI = 0xA1A1
BOSS_REC_METAL_GEAR = 0xA1B3


class Vram:
    """The four pages of SCREEN 5, 4 bits a pixel, and the copies the loaders use."""

    def __init__(self, rom):
        self.rom = rom
        self.pages = [bytearray(0x8000) for _ in range(4)]

    def get(self, page, x, y):
        byte = self.pages[page][(y & 255) * 128 + ((x & 255) >> 1)]
        return byte & 15 if x & 1 else byte >> 4

    def put(self, page, x, y, color):
        at = (y & 255) * 128 + ((x & 255) >> 1)
        byte = self.pages[page][at]
        self.pages[page][at] = (byte & 0xF0) | color if x & 1 else (byte & 15) | color << 4

    def tiles(self, mapping, tile_list, color_sets, high):
        """draw_00 to draw_e0. high is the number in the name."""
        draw_list(self.rom, mapping, self.pages[2 + (high >> 7)], tile_list, color_sets, high & 0x7F)

    def copy(self, src, sx, sy, dst, dx, dy, width, height, clear=False):
        """hmmm, or lmmm with color 0 left out when clear is set."""
        block = [self.get(src, sx + x, sy + y) for y in range(height) for x in range(width)]
        for i, color in enumerate(block):
            if color or not clear:
                self.put(dst, dx + i % width, dy + i // width, color)

    def cell(self, tile, src, band, dst, x, y, clear=False):
        """One tile of a grid. band is the number at the end of the routine's name."""
        self.copy(src, (tile & 31) * 8, band + (tile >> 5) * 8, dst, x, y, 8, 8, clear)

    def grid(self, cells, cols, src, band, dst, x, y, clear=False):
        for i, tile in enumerate(cells):
            self.cell(tile, src, band, dst, x + i % cols * 8, y + i // cols * 8, clear)

    def rows(self, data, stride, page, x, y):
        """picture_rows_put."""
        for i, byte in enumerate(data):
            self.pages[page][(y + i // stride) * 128 + x // 2 + i % stride] = byte

    def glyphs(self, data, color, page, x, y):
        """glyph_run."""
        for i, byte in enumerate(data):
            column = x + i // 8 * 8
            for bit in range(8):
                self.put(page, column + bit, y + (column >> 8) * 8 + i % 8,
                         color if byte & (0x80 >> bit) else 0)

    def cut(self, page, x, y, width, height, pal):
        out = bytearray()
        for py in range(height):
            for px in range(width):
                out += bytes(pal[self.get(page, x + px, y + py)])
        return bytes(out), width, height


def read(rom, mapping, addr, count):
    return bytes(rom.rd(mapping, addr + i) for i in range(count))


def unpack(rom, mapping, addr):
    """unpack: 00 ends, 01-7F repeats the next byte, 80-FF copies."""
    cur = Cursor(rom, mapping, addr)
    out = bytearray()
    while True:
        ctrl = cur.byte()
        if ctrl == 0:
            return bytes(out)
        if ctrl & 0x80:
            out += bytes(cur.byte() for _ in range(ctrl & 0x7F or 256))
        else:
            out += bytes([cur.byte()]) * ctrl


def cells_unpack(rom, mapping, addr):
    """cells_unpack: below F7 a cell, F7 (256 times) to FE repeat the next, FF ends."""
    cur = Cursor(rom, mapping, addr)
    out = bytearray()
    while True:
        ctrl = cur.byte()
        if ctrl == 0xFF:
            return bytes(out)
        if ctrl < 0xF7:
            out.append(ctrl)
        else:
            out += bytes([cur.byte()]) * (ctrl - 0xF7 or 256)


def colors(rom, *lists):
    """Palette lists of bank 38, each over the one before."""
    pal = [(0, 0, 0)] * 16
    for addr in lists:
        apply_colors(pal, rom, addr)
    return pal


def list_colors(rom, mapping, addr, pal=None):
    """The same records in another bank."""
    pal = list(pal or [(0, 0, 0)] * 16)
    while True:
        index = rom.rd(mapping, addr)
        if index == 0xFF:
            return pal
        pal[index] = level(rom.rd(mapping, addr + 1), rom.rd(mapping, addr + 2))
        addr += 3


def raw_colors(rom, mapping, addr, count):
    """R and B, then G, for the colors from 0 on."""
    return [level(rom.rd(mapping, addr + 2 * i), rom.rd(mapping, addr + 2 * i + 1))
            for i in range(count)] + [(0, 0, 0)] * (16 - count)


def level(rb, g):
    return LEVEL[rb >> 4 & 7], LEVEL[g & 7], LEVEL[rb & 7]


def face_load(rom, vram, face):
    vram.tiles(PAIR_2C, rom.rw(PAIR_2C, 0x93E5 + 2 * face), 0x92B8, 0x60)    # face_tile_lists


def face_put(rom, vram, face, page, x, y):
    grid = rom.rw(PAIR_2C, 0x93FD + 2 * face)                                # face_grids
    vram.grid(read(rom, PAIR_2C, grid, 24), 4, 2, 0xC0, page, x, y)


def face_part(rom, vram, table, face, part, page, x, y):
    rec = rom.rw(PAIR_2C, table + 2 * face)
    dy, dx, rows, cols = read(rom, PAIR_2C, rec, 4)
    cells = rom.rw(PAIR_2C, rom.rw(PAIR_2C, rec + 4) + 2 * part)
    vram.grid(read(rom, PAIR_2C, cells, rows * cols), cols, 2, 0xC0, page, x + dx, y + dy)


def portrait(rom, face, part="", n=0):
    """A face at rest, or with mouth n (A) or eyes n (E) drawn over it."""
    vram = Vram(rom)
    face_load(rom, vram, face)
    face_put(rom, vram, face, 0, 0, 0)
    if part:
        face_part(rom, vram, {"A": 0x9535, "E": 0x9611}[part], face, n, 0, 0, 0)  # mouth_recs, eye_recs
    label = f"{face:02X} {part}{n}" if part else f"{face:02X}"
    return (label, *vram.cut(0, 0, 0, 32, 48, colors(rom, COLORS_FACES)))


def portraits(rom):
    return [
        [portrait(rom, face)]
        + [portrait(rom, face, "A", n) for n in range(1, MOUTHS.get(face, 2))]
        + [portrait(rom, face, "E", n) for n in range(1, 3)]
        for face in range(FACES)
    ]


def radio(rom):
    pal = colors(rom, COLORS_FACES)
    vram = Vram(rom)
    vram.tiles(PAIR_2E, 0x9EB2, 0x9EA2, 0x60)                       # tile_list_radio
    vram.grid(read(rom, PAIR_2E, 0xA719, 19 * 8), 8, 2, 0xC0, 0, 0x40, 0)    # radio_cells
    first = [("", *vram.cut(0, 0x40, 0, 64, 152, pal))]
    meter = []
    for step in range(10):
        top = rom.rw(PAIR_2E, 0xA7B1 + 2 * step)                    # meter_grids_top
        bottom = rom.rw(PAIR_2E, 0xA7C5 + 2 * step)                 # meter_grids_bottom
        vram.grid(read(rom, PAIR_2E, top, 6), 6, 2, 0xC0, 0, 0x48, 0x38)
        vram.grid(read(rom, PAIR_2E, bottom, 2), 2, 2, 0xC0, 0, 0x48, 0x40)
        meter.append((f"{step}", *vram.cut(0, 0x48, 0x38, 48, 16, pal)))
    marks = []
    for n, cells in enumerate((0xA818, 0xA815)):                    # codec_send_off/on_cells
        vram.grid(read(rom, PAIR_2E, cells, 3), 3, 2, 0xC0, 0, 0x60, 0x40)
        marks.append((f"{n}", *vram.cut(0, 0x60, 0x40, 24, 8, pal)))
    return [first, meter[:5], meter[5:], marks]


def hud_load(rom):
    """hud_tiles_load and hud_sheet_arrange."""
    vram = Vram(rom)
    vram.tiles(PAIR_2E, 0x86A1, 0x863D, 0xE0)                       # tile_list_hud
    vram.tiles(PAIR_28, 0xB909, 0xB905, 0xE0)                       # tile_list_items
    vram.grid(read(rom, BANK_38, 0xA412, 8 * 32), 32, 3, 0xC0, 3, 0, 0x80)   # hud_sheet_cells
    return vram


def items(rom):
    pal = colors(rom, COLORS_MENU)
    vram = hud_load(rom)

    def icon(label, word, width=16):
        return (label, *vram.cut(3, word >> 8, word & 0xFF, width, 16, pal))

    def place(n):
        return rom.w38(0xA6AF + 2 * n)                              # icon_places

    # weapon_icon_draw: the two guns are 32 wide.
    weapons = [icon(f"{n + 1:02X}", place(n), 32 if n < 2 else 16) for n in range(14)]
    things = [icon(f"{n + 1:02X}", place(14 + n)) for n in range(36)]
    # equip_icon_draw: an egg cracks and breaks in the same two pictures (states 2 and 3),
    # and the owl egg goes on to the owl (4 and 5).
    changes = [icon(f"0E {n}", 0x90 | x << 8) for n, x in ((2, 0xC0), (3, 0xD0))]
    changes += [icon(f"0F {n}", 0xA0 | x << 8) for n, x in ((4, 0xB0), (5, 0xC0))]
    changes += [icon(f"10 {n}", word) for n, word in ((0, 0x10A0), (1, 0xF090), (2, 0xE090), (4, 0x00A0))]
    return [weapons, things[:12], things[12:24], things[24:], changes]

def hud(rom):
    pal = colors(rom, COLORS_MENU)
    vram = hud_load(rom)
    # The panel's own tiles are put over the sheet's place when it is drawn: frame_tiles_load.
    rows = [[("8000", *vram.cut(3, 0, 0x80, 256, 64, pal))]]
    vram.tiles(PAIR_2E, 0x8037, 0x8000, 0xA0)                       # tile_list_frame
    parts = []
    for addr, height, width in (
        (0x965D, 2, 3),                                             # hud_life_cells
        (0x9663, 2, 2),                                             # o2_label_cells
        (0x9667, 2, 8),                                             # hud_stripes_cells
        (0x9677, 6, 6),                                             # hud_box_cells
        (0x969B, 2, 4),                                             # gas_mark_cells
        (0x96A3, 2, 4),                                             # call_mark_cells
    ):
        vram.pages[0] = bytearray(0x8000)
        vram.grid(read(rom, PAIR_2E, addr, height * width), width, 3, 0x40, 0, 0, 0)
        parts.append((f"{addr:04X}", *vram.cut(0, 0, 0, width * 8, height * 8, pal)))
    rows.append(parts)
    signs = []
    for addr in (0xA2A6, 0xA242):                                   # alert_sign_danger, alert_sign_evasion
        for i, byte in enumerate(read(rom, BANK_38, addr, 5 * 20)):
            for bit in range(8):                                    # expand_bits
                vram.put(0, i % 5 * 8 + bit, i // 5, 7 if byte & (0x80 >> bit) else 15)
        signs.append((f"{addr:04X}", *vram.cut(0, 0, 0, 40, 20, pal)))
    for addr in (0xB60C, 0xB58E, 0xB492, 0xB510):                   # radar_picture_1f_1 to _4f_2
        vram.rows(read(rom, BANK_38, addr, 9 * 14), 9, 0, 0, 0)
        signs.append((f"{addr:04X}", *vram.cut(0, 0, 0, 18, 14, pal)))
    return rows + [signs]


def title(rom):
    vram = Vram(rom)
    vram.tiles(PAIR_2E, 0xAAE7, 0xAAD9, 0x00)                       # tile_list_title
    for i, tile in enumerate(read(rom, PAIR_2E, 0xBD48, 10 * 27)):  # title_cells
        if tile:
            blit8(vram, tile, 0, 1, 0x55, 1, i % 27 * 8, i // 27 * 8)
    return [[("", *vram.cut(1, 0, 0, 27 * 8, 80, colors(rom, COLORS_MENU, COLORS_TITLE)))]]


def blit8(vram, tile, idx0, idx1, shift, page, x, y):
    sx, sy = tile_src(tile, idx0, idx1, shift)
    vram.copy(2, sx, sy, page, x, y, 8, 8)


def start(rom):
    """start_picture_draw."""
    vram = Vram(rom)
    vram.tiles(PAIR_39, 0xB58B, 0xB567, 0xA0)                       # tile_list_start_emblem
    vram.grid(read(rom, BANK_38, 0xA03C, 10 * 12), 12, 3, 0x40, 0, 0x30, 0x30, True)
    addr = 0xA0B4                                                   # start_emblem_cells
    while rom.b38(addr) != 0xFF:
        sy, sx, dy, dx = read(rom, BANK_38, addr, 4)
        solid = sy == 0x50 and sx in (0xE8, 0xF0)                   # copy_pick
        vram.copy(3, sx, sy, 0, dx, dy, 8, 8, not solid)
        addr += 5
    vram.tiles(PAIR_34, 0x812A, 0x8000, 0xA0)                       # tile_list_start_letters
    for cells, cols, x in ((0xA000, 4, 0x68), (0xA008, 1, 0x84), (0xA00A, 5, 0x90)):
        vram.grid(read(rom, BANK_38, cells, 2 * cols), cols, 3, 0x40, 0, x, 0xA8, True)
    for i in range(10):                                             # start_words_cells
        dx, dy, sx, sy = read(rom, BANK_38, 0xA014 + 4 * i, 4)
        vram.copy(3, sx, sy, 0, dx, dy, 8, 8, True)
    return [[("", *vram.cut(0, 0x20, 0x20, 160, 160, colors(rom, COLORS_START)))]]


def konami(rom):
    """konami_logo_start."""
    vram = Vram(rom)
    for addr, count, color, x in (
        (0xAEE6, 0x0D, 1, 0x08),                                    # konami_logo_tiles_orange
        (0xAF4E, 0x0D, 2, 0x70),                                    # konami_logo_tiles_red
        (0xAFB6, 0x1A, 3, 0xD8),                                    # konami_logo_tiles_letters
    ):
        vram.glyphs(read(rom, BANK_38, addr, count * 8), color, 3, x, 0)
    cur = Cursor(rom, BANK_38, 0xAEA5)                              # konami_logo_cells
    left, x, y = 0x40, 0x40, 0x40
    while (tile := cur.byte()) != 0xFF:
        if tile == 0xFE:
            left = x = left + cur.byte() & 0xFF
            y += 8
        else:
            vram.cell(tile, 3, 0, 3, x, y)
            x += 8
    return [[("", *vram.cut(3, 0x28, 0x40, 0xA8, 0x30, colors(rom, COLORS_KONAMI)))]]


def msx(rom):
    vram = Vram(rom)
    vram.tiles(BANK_36, 0xBFCD, 0xBEA0, 0x60)                       # tile_list_msx_logo
    vram.grid(unpack(rom, BANK_36, 0xBC95), 12, 2, 0xC0, 0, 0, 0)   # msx_logo_stream
    pal = list_colors(rom, PAIR_0D, 0xA01D, list_colors(rom, PAIR_0D, 0x9FF2))
    return [[("", *vram.cut(0, 0, 0, 96, 40, pal))]]


def prologue_load(rom):
    vram = Vram(rom)
    vram.rows(read(rom, PAIR_3E, 0x8000, 0x70 * 0x50), 0x50, 2, 0, 0)        # prologue_belt_rows
    vram.rows(unpack(rom, PAIR_3E, 0xA300)[:0x80 * 0x40], 0x40, 2, 0, 0x70)  # _knife_packed
    vram.rows(read(rom, PAIR_3C, 0x9C58, 0x70 * 0x2C), 0x2C, 2, 0xA0, 0)     # pic_snake_face
    vram.rows(unpack(rom, PAIR_3C, 0xAF99)[:0x80 * 0x40], 0x40, 2, 0x80, 0x70)  # _pistol_packed
    return vram


def prologue(rom):
    vram = prologue_load(rom)
    row = []
    for x, y, width, height, pal in (
        (0x80, 0x70, 0x80, 0x78, 0xA766),                           # pistol_copy, pistol_palette
        (0x00, 0x00, 0xA0, 0x70, 0xA784),                           # belt_copy, belt_palette
        (0x00, 0x70, 0x80, 0x78, 0xA7A2),                           # knife_copy, knife_palette
        (0xA0, 0x00, 0x58, 0x70, 0xA7C0),                           # face_copy, face_palette
    ):
        row.append((f"{pal:04X}", *vram.cut(2, x, y, width, height, raw_colors(rom, PAIR_0D, pal, 15))))
    return [row]


def metal_gear_rows(rom, vram, page, x, y):
    vram.rows(read(rom, PAIR_39, 0x8098, 0xA8 * 0x40), 0x40, page, x, y)     # pic_metal_gear


def metal_gear(rom):
    vram = Vram(rom)
    metal_gear_rows(rom, vram, 0, 0, 0)
    return [[("", *vram.cut(0, 0, 0, 0x80, 0xA8, raw_colors(rom, PAIR_0D, 0x9298, 16)))]]


def intro_load(rom):
    """intro_pictures_load without the sprites, which go over the last rows of page 1."""
    vram = Vram(rom)
    vram.tiles(PAIR_34, 0x8114, 0x8000, 0x00)                       # tile_list_letters
    vram.tiles(PAIR_34, 0x811F, 0x8000, 0x60)                       # tile_list_letters_green
    vram.tiles(PAIR_34, 0x82B8, 0x8000, 0x00)                       # tile_list_intro_1
    vram.tiles(PAIR_34, 0x8135, 0x8000, 0x20)                       # tile_list_intro_2
    vram.tiles(PAIR_34, 0x8195, 0x8000, 0x40)                       # tile_list_intro_3
    for recs, idx0, idx1 in ((0x8336, 0, 1), (0x8367, 2, 3), (0x838C, 4, 5)):  # intro_cell_recs_*
        while rom.rd(PAIR_34, recs) != 0xFF:
            y, x, height, cols = read(rom, PAIR_34, recs, 4)
            cells = cells_unpack(rom, PAIR_34, rom.rw(PAIR_34, recs + 4))
            for i, tile in enumerate(cells[:height * cols]):        # two lists run on
                if tile:
                    blit8(vram, tile, idx0, idx1, 0x55, 1, x + i % cols * 8, y + i // cols * 8)
            recs += 6
    for n in range(12):                                             # intro_grid_across
        for x in range(255):
            vram.put(3, x, 0x9E + 8 * n, 6)
    for n in range(31):                                             # intro_grid_down
        for y in range(0x68):
            vram.put(3, 6 + 8 * n, 0x98 + y, 6)
    vram.copy(1, 0, 0x98, 3, 0, 0x98, 256, 0x68, True)
    return vram


def intro_colors(rom):
    return raw_colors(rom, PAIR_0D, 0x9238, 16)                     # intro_pal_lines


def intro(rom):
    return [[("", *intro_load(rom).cut(1, 0, 0, 256, 256, intro_colors(rom)))]]


def ending(rom):
    vram = Vram(rom)
    vram.tiles(BANK_36, 0xBF21, 0xBEA0, 0x40)                       # tile_list_ending_heli
    vram.tiles(BANK_36, 0xBF8B, 0xBEA0, 0x60)                       # tile_list_sunset
    vram.pages[0] = bytearray(b"\x77" * 0x8000)                      # heli_place_white
    vram.grid(unpack(rom, BANK_36, 0xBB4A), 16, 2, 0x80, 0, 0, 1, True)      # ending_heli_stream
    vram.grid(read(rom, BANK_36, 0xBBD5, 12 * 16), 16, 2, 0xC0, 1, 0, 0)     # sunset_cells
    heli = list_colors(rom, PAIR_0D, 0x9FF2)                        # ending_pal_heli
    return [[("9FF2", *vram.cut(0, 0, 0, 128, 88, heli)),
             ("A01D", *vram.cut(1, 0, 0, 128, 96, list_colors(rom, PAIR_0D, 0xA01D, heli)))]]


def zone_load(rom, pager):
    vram = Vram(rom)
    vram.pages[2] = bytearray(build_page2(rom, pager))
    return vram


def heli_put(rom, vram, page):
    """heli_picture_build_at, with the shift of the zone in vram."""
    shift = rom.b38(ZONE_TILE_SHIFTS + ZONE_REAR)
    for i, tile in enumerate(read(rom, BANK_38, 0xA9ED, 12 * 6)):   # heli_picture_cells
        blit8(vram, tile, 3, 3, shift, page, i % 6 * 8, i // 6 * 8)


def machines(rom):
    row = []
    vram = zone_load(rom, ZONE_REAR)
    heli_put(rom, vram, 0)
    row.append(("A9ED", *vram.cut(0, 0, 0, 48, 96, boss_context(rom, ZONE_REAR, BOSS_REC_HELI)[1])))
    vram = zone_load(rom, ZONE_B3)
    shift = rom.b38(ZONE_TILE_SHIFTS + ZONE_B3)
    cells = unpack(rom, BANK_38, 0xAA35)                            # metal_gear_cells_stream
    x = y = 0
    for tile in cells[:cells.index(0xFF)]:                          # metal_gear_blit
        blit8(vram, tile, 2, 3, shift, 0, x, y)
        x += 8
        if x == 256:
            x = 0
            y += 8
    height = y + (8 if x else 0)
    pal = boss_context(rom, ZONE_B3, BOSS_REC_METAL_GEAR)[1]
    row.append(("AA35", *vram.cut(0, 0, 0, 256, height, pal)))
    return [row]


CAST_PICS = 0x9C59
CAST_NAMES = 0x9C80
CAST_NAME_POS = 0x9C9A
CAST_PALETTES = 0x9CB4


def cast_name(rom, vram, addr, x, y):
    """cast_name_type. A letter is two cells, one over the other, then the step."""
    while True:
        top, bottom, step = read(rom, BANK_36, addr, 3)
        vram.cell(top, 3, 0xC0, 0, x, y, True)
        vram.cell(bottom, 3, 0xC0, 0, x, y + 8, True)
        if step == 0xFF:
            return
        x += step
        addr += 3


def cast(rom):
    slides = []
    for slide in range(13):
        vram = Vram(rom)
        if slide < 10:
            face, y, x = read(rom, PAIR_0D, CAST_PICS + 3 * slide, 3)
            face_load(rom, vram, face)
            face_put(rom, vram, face, 0, x, y)
        elif slide == 10:                                           # cast_load_hind_d
            vram.tiles({**PAIR_20, 0x8000: 0x2A, 0xA000: 0x2B}, HELI_TILES, HELI_COLORS, 0x20)
            heli_put(rom, vram, 1)
            vram.copy(1, 0, 0, 0, 0x98, 0x40, 48, 88)
        elif slide == 11:
            metal_gear_rows(rom, vram, 0, 0x10, 0x10)
        else:
            vram.pages[2] = prologue_load(rom).pages[2]
            vram.copy(2, 0xA0, 0, 0, 0x20, 0x30, 0x58, 0x70)
        vram.tiles(PAIR_34, 0x8114, 0x8000, 0xE0)                   # tile_list_letters
        at = rom.rw(PAIR_0D, CAST_NAME_POS + 2 * slide)
        cast_name(rom, vram, rom.rw(PAIR_0D, CAST_NAMES + 2 * slide), at >> 8, at & 0xFF)
        if slide == 7:
            cast_name(rom, vram, 0xBE19, 0x38, 0x40)                # cast_name_grey_fox
        pal = list_colors(rom, PAIR_0D, rom.rw(PAIR_0D, CAST_PALETTES + 2 * slide))
        slides.append((f"{slide:02X}", *vram.cut(0, 0, 0, 256, 212, pal)))
    words = []
    pal = [(0, 0, 0)] * 7 + [(LEVEL[7],) * 3] + [(0, 0, 0)] * 8
    for cells, cols in ((0xBCD3, 4), (0xBCDB, 3)):                  # cast_title_cells, cast_and_cells
        vram = Vram(rom)
        vram.tiles(PAIR_34, 0x8114, 0x8000, 0xE0)
        vram.grid(read(rom, BANK_36, cells, 2 * cols), cols, 3, 0xC0, 0, 0, 0, True)
        words.append((f"{cells:04X}", *vram.cut(0, 0, 0, cols * 8, 16, pal)))
    return [words] + [slides[i:i + 4] for i in range(0, 13, 4)]


def natasha(rom):
    row = []
    pal = colors(rom, COLORS_MENU)
    for tiles, cells, size in ((0xB9C8, 0xB9D8, 3), (0xB9E1, 0xB9E7, 2)):
        vram = Vram(rom)
        vram.tiles(PAIR_2C, tiles, 0xB9B2, 0x60)                    # tile_list_natasha_lies/sits
        vram.grid(read(rom, PAIR_2C, cells, size * size), size, 2, 0xC0, 0, 0, 0, True)
        row.append((f"{cells:04X}", *vram.cut(0, 0, 0, size * 8, size * 8, pal)))
    return [row]


def elevator(rom):
    pal = colors(rom, COLORS_ELEVATOR)
    vram = Vram(rom)
    vram.tiles(PAIR_24, 0xB845, 0xB809, 0x60)                       # tile_list_elevator
    vram.grid(unpack(rom, PAIR_24, 0xBE74), 14, 2, 0xC0, 0, 0x28, 0x18)      # interior_stream
    car = ("", *vram.cut(0, 0x28, 0x18, 112, 160, pal))
    signs = []
    for n in range(34):
        vram.grid(read(rom, PAIR_24, 0xBF3E + 2 * n, 2), 2, 2, 0xC0, 0, 0x58, 0x20)
        signs.append((f"{n:02X}", *vram.cut(0, 0x58, 0x20, 16, 8, pal)))
    return [[car]] + [signs[i:i + 12] for i in range(0, 34, 12)]


def truck(rom):
    vram = Vram(rom)
    vram.tiles(PAIR_20, 0x7118, 0x6112, 0x60)                       # tile_list_truck
    for i, tile in enumerate(unpack(rom, PAIR_2E, 0x96BF)):         # truck_map_stream
        blit8(vram, tile, 6, 7, 0x55, 0, i % 24 * 8, i // 24 * 8)
    return [[("", *vram.cut(0, 0, 0, 192, 192, colors(rom, COLORS_MENU, COLORS_TRUCK)))]]


def letters(rom):
    vram = Vram(rom)
    vram.tiles(PAIR_34, 0x8114, 0x8000, 0x00)
    pal = intro_colors(rom)
    cells = [(f"{n:02X}", *vram.cut(2, n % 32 * 8, n // 32 * 8, 8, 8, pal)) for n in range(1, 0x45)]
    return [cells[i:i + 16] for i in range(0, len(cells), 16)]


SHEETS = (
    ("portraits", portraits, 4),
    ("radio", radio, 3),
    ("items", items, 4),
    ("hud", hud, 3),
    ("title", title, 3),
    ("start", start, 3),
    ("konami", konami, 3),
    ("msx", msx, 3),
    ("prologue", prologue, 2),
    ("metal_gear", metal_gear, 3),
    ("intro", intro, 3),
    ("ending", ending, 3),
    ("cast", cast, 1),
    ("natasha", natasha, 6),
    ("elevator", elevator, 3),
    ("truck", truck, 3),
    ("machines", machines, 3),
    ("letters", letters, 6),
)


def main():
    rom = Rom(ROM_PATH)
    os.makedirs(OUT_DIR, exist_ok=True)
    for name, make, scale in SHEETS:
        path = os.path.join(OUT_DIR, f"{name}.png")
        rows = make(rom)
        width, height = rows_sheet(path, rows, scale)
        print(f"{os.path.relpath(path, ROOT)}  {width}x{height}  {sum(map(len, rows))} pictures")


if __name__ == "__main__":
    main()
