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

"""The scenes that are put together on the screen: the intro, the staff roll, Game Over.

gfx/pictures/intro_scenes.png  The intro in the order of the game, with the credits, and
with the sprites over the pictures. The first number is the step of intro_run. The second,
where there is one, is intro_count: it picks the labels and the moving part. For the faces
(21) it is how often the sight has moved. Rows 1 to 8 are the lines 28h to 9Fh of the
screen, the rest is black.

  1     KONAMI PRESENTS, the radar, the legs of Metal Gear with both sets of labels
  2     the gauges, the torso with the three pictures of the box at its arm
  3     the shoulder with its part, and the brackets as they come and when they stop
  4     the turret, the brackets, the eye that opens on it
  5     the brackets on the eye, and what it sees: Snake and Holly, with the sight in
        three places
  6     the launcher, the brackets, the missile rack
  7     the legs from the front, the brackets
  8     the gun, with the three pictures of the barrels, the flash and the shells
  9     the nine frames, and Metal Gear in lines with both sets of labels. What follows
        them is metal_gear.png.
  10    the glints on the radar and its numbers, and the four pictures of the eye
  11 on the loading of the missile rack, by the place in rack_seq

gfx/pictures/staff_roll.png  The names over the sunset, by staff_row_next: every sixth
row (how many have gone by), and the last.

gfx/pictures/game_over.png  1 Game Over, 2 the menu that comes up under it, 3 PAUSE.

Usage (from repo root, after make):
  python3 tools/scenes.py
"""

from __future__ import annotations

import os

import pictures as pic
import sprites as spr
from fonts import glyphs
from maps import ROM_PATH, ROOT, Rom

BANK_06 = {0xA000: 0x06}
BANK_35 = {0xA000: 0x35}
BANKS_123 = {0x6000: 0x01, 0x8000: 0x02, 0xA000: 0x03}
SCREEN_ROWS = 212
BAND = (0x28, 0x78)                     # the part of the screen most scenes use
GRID = 6                                # the color of the lines
WHITE = 7
LEFT, RIGHT = (0x0E, 0x3E), (0x86, 0x46)                            # intro_grid_draw
CREDIT_JOB_POS = 0x8FB4
CREDIT_NAME_POS = 0x8FCA
CREDIT_JOBS = 0x8FE0
CREDIT_NAMES = 0x8FF6
CREDIT_FACES = 6                        # the only one of step 21h
SHOULDER, TURRET, EYE, LAUNCHER, KNEES = range(5)                   # brackets_ptrs
BRACKETS_STAY = 4
STAFF_ROWS = 85
STAFF_COLS = 18


def words(rom, addr, count):
    return [rom.rw(pic.PAIR_0D, addr + 2 * i) for i in range(count)]


class Scene:
    """Page 0 during the intro, with the sprites over it."""

    def __init__(self, rom, pages, patterns, pal):
        self.rom, self.patterns, self.pal = rom, patterns, pal
        self.vram = pic.Vram(rom)
        self.vram.pages[1:] = [bytearray(page) for page in pages.pages[1:]]
        self.sprites = []

    def copy(self, src, dst, size, page=1, clear=False):
        """Words as the registers hold them: X high, Y low."""
        self.vram.copy(page, src >> 8 & 0xFE, src & 255, 0, dst >> 8 & 0xFE, dst & 255,
                       size >> 8, size & 255, clear)

    def rect(self, x, y, width, height):
        for i in range(width):
            self.vram.put(0, x + i, y, GRID)
            self.vram.put(0, x + i, y + height - 1, GRID)
        for i in range(height):
            self.vram.put(0, x, y + i, GRID)
            self.vram.put(0, x + width - 1, y + i, GRID)

    def grid(self, x, y):
        """intro_grid_draw."""
        self.rect(x, y, 0x68, 0x48)
        for row in range(1, 9):
            for i in range(0x68):
                self.vram.put(0, x + i, y + 8 * row, GRID)
        for col in range(1, 13):
            for i in range(0x48):
                self.vram.put(0, x + 8 * col, y + i, GRID)

    def put(self, addr, count, color=WHITE):
        """sprites_put: Y, X and pattern."""
        data = pic.read(self.rom, pic.PAIR_0D, addr, 3 * count)
        self.sprites += [(*data[i:i + 3], bytes([color]) * 16) for i in range(0, 3 * count, 3)]

    def letter(self, code, x, y, up):
        self.vram.copy(2, (code & 31) * 8, (code >> 5) * 8 - up, 0, x & 0xFE, y, 8, 8)

    def credit(self, n):
        """credit_run up to credit_hold."""
        rd = lambda addr: self.rom.rd(BANK_35, addr)
        up = 0x40 if n == CREDIT_FACES else 0
        pos = self.rom.rw(pic.PAIR_0D, CREDIT_JOB_POS + 2 * n)
        x, y = pos >> 8, pos & 255
        addr = self.rom.rw(pic.PAIR_0D, CREDIT_JOBS + 2 * n)
        while True:
            self.letter(rd(addr), x, y, up)
            if rd(addr + 1) == 0xFF:
                break
            x += rd(addr + 1)
            addr += 2
        pos = self.rom.rw(pic.PAIR_0D, CREDIT_NAME_POS + 2 * n)
        x, y = pos >> 8, pos & 255
        addr = self.rom.rw(pic.PAIR_0D, CREDIT_NAMES + 2 * n)
        while rd(addr) != 0xFF:
            self.letter(rd(addr), x, y, up)
            self.letter(rd(addr + 1), x, y + 8, up)
            addr += 2
            step = 8
            if rd(addr) != 0xFF and rd(addr) & 0x80:
                step = rd(addr) & 0x7F
                addr += 1
            x += step

    def brackets(self, place, closed=False):
        """brackets_put, and brackets_close to the end."""
        rom = self.rom
        addr = rom.rw(pic.PAIR_0D, 0x8D05 + 2 * place)              # brackets_ptrs
        # brackets_close loses the place, so all take the steps of the first.
        deltas = pic.read(rom, pic.PAIR_0D, 0x8DF7, 20)             # brackets_deltas
        steps = rom.rd(pic.PAIR_0D, addr) - BRACKETS_STAY if closed else 0
        self.sprites = []
        self.put(addr + 1, 10)
        self.sprites = [
            ((y + steps * deltas[2 * i]) & 255, (x + steps * deltas[2 * i + 1]) & 255, pattern, color)
            for i, (y, x, pattern, color) in enumerate(self.sprites)]

    def cut(self, label, x=0, y=BAND[0], width=256, height=BAND[1]):
        """The screen, with the first sprite on top. The VDP shows them a line lower."""
        page = bytearray(self.vram.pages[0])
        shown = set()
        parts = [s for s in self.sprites if s[0] < 0xD8]
        for i, (top, left, pattern, inks) in enumerate(parts):
            raw = spr.plane_bytes(self.patterns[0], pattern)
            for line in range(16):
                if inks[line] & 0x40:
                    continue
                dots = {}
                j = i
                while j == i or (j < len(parts) and parts[j][3][line] & 0x40):
                    row, col, other, colors = parts[j]
                    raw = spr.plane_bytes(self.patterns[0], other)
                    at = top + line - row
                    if 0 <= at < 16:
                        bits = raw[at] << 8 | raw[16 + at]
                        for bit in range(16):
                            if bits & 0x8000 >> bit and colors[at] & 15 and col + bit < 256:
                                dots[col + bit] = dots.get(col + bit, 0) | colors[at] & 15
                    j += 1
                for dot, color in dots.items():
                    if (dot, top + 1 + line) not in shown:
                        shown.add((dot, top + 1 + line))
                        self.vram.put(0, dot, top + 1 + line, color)
        out = (label, *self.vram.cut(0, x, y, width, height, self.pal))
        self.vram.pages[0] = page
        return out


class Intro:
    def __init__(self, rom):
        self.rom = rom
        self.pages = pic.intro_load(rom)
        self.patterns = spr.fresh()
        spr.load_stream(rom, *self.patterns, BANK_35, 0xBBCA, 0xF800, False, False)       # sprites_intro
        self.pal = pic.raw_colors(rom, pic.PAIR_0D, 0x9218, 16)     # intro_pal_parts

    def scene(self, credit=None, pal=None):
        scene = Scene(self.rom, self.pages, self.patterns, pal or self.pal)
        if credit is not None:
            scene.credit(credit)
        return scene

    def presents(self):
        scene = self.scene()
        scene.vram.glyphs(glyphs(self.rom, 0x2E, 0x8000, 0x97E2, 0x76), WHITE, 3, 0, 0)   # glyphs_text
        list_lmmm(self.rom, scene.vram, pic.PAIR_0D, 0x92B8)        # intro_presents_cells
        return scene.cut("02")

    def radar(self, count, numbers):
        scene = self.scene(0)
        scene.copy(0x8068, 0xA040, 0x3040)
        scene.copy(0xB838 + 4 * numbers, 0xC870, 0x1010)            # radar_numbers_put
        scene.put(0x8B53 + 12 * (count >> 3 & 3), 4)                # orbit_glints_frames
        inks = pic.unpack(self.rom, pic.PAIR_0D, 0x8B83)            # orbit_glints_colors
        scene.sprites = [(*s[:3], inks[16 * i:16 * i + 16]) for i, s in enumerate(scene.sprites)]
        return scene

    def framed(self, credit, x, y, width, src, dst, size):
        """The frame of a part, and the part as it is when it has slid in."""
        scene = self.scene(credit)
        scene.rect(x, y, width, 0x44)
        scene.copy(src, dst, size)
        return scene

    def labels(self, scene, count, first, second, sprites):
        """They blink with bit 3 of the count. The second set has a quarter of the time."""
        if count & 8:
            scene.put(first if count & 0x30 else second, sprites)

    def legs(self, count):
        scene = self.framed(1, *LEFT, 0x6C, 0x0868, 0x1040, 0x6840)
        self.labels(scene, count, 0x8B9E, 0x8BAD, 5)                # spr_legs_labels_a, _b
        return scene.cut(f"0A {count:02X}")

    def gauges(self, frames):
        """gauges_start, then gauges_step for so many frames."""
        scene = self.scene(2)
        scene.copy(0x8038, 0x2050, 0x3830)
        data = pic.read(self.rom, pic.PAIR_0D, 0x8B00, 40)          # gauges_first
        for i in range(20):
            out, length = data[2 * i:2 * i + 2]
            longest = 0x0F if i < 10 else 0x16
            for _ in range(frames):
                length += 1 if out else -1
                if out and length == longest:
                    out, length = 0, longest - 2
                elif not out and length == 1:
                    out, length = 1, 3
            whole, x = (0x10, 0x40) if i < 10 else (0x18, 0x26)
            bar = range(length) if i < 10 else range(whole - length, whole)
            for dot in range(whole):
                for line in range(2):
                    scene.vram.put(0, x + dot, 0x64 + 2 * (i % 10) + line, 0x0C if dot in bar else 0)
        return scene.cut("0C")

    def torso(self, count):
        scene = self.framed(3, *RIGHT, 0x6C, 0x1819, 0x8848, 0x6840)
        scene.copy(words(self.rom, 0x882A, 16)[count >> 3 & 15], 0xC85F, 0x2028)          # torso_box_src
        self.labels(scene, count, 0x8BBC, 0x8BCB, 5)                # spr_torso_labels_a, _b
        return scene.cut(f"0F {count:02X}")

    def shoulder(self, count):
        scene = self.framed(4, *LEFT, 0x64, 0x0010, 0x1040, 0x6040)
        scene.copy(words(self.rom, 0x8861, 8)[count >> 4 & 7], 0x2850, 0x2020)            # shoulder_part_src
        self.labels(scene, count, 0x8BDA, 0x8BE9, 5)                # spr_shoulder_labels_a, _b
        return scene

    def turret(self, credit=None):
        pal = list(self.pal)
        pal[0x0E] = pic.level(0x40, 0)                              # intro_turret_draw, for the eye
        scene = self.scene(credit, pal)
        scene.grid(*LEFT)
        scene.copy(0x90D0, 0x3050, 0x3030, 3, True)
        return scene

    def eye(self, count):
        scene = self.turret(5)
        for n in range((count >> 2 & 15) + 1):                      # each lies over the one before
            scene.copy(words(self.rom, 0x8889, 16)[n], 0x1050, 0x2020, 3, True)           # eye_src
        if not count & 8:
            scene.put(0x8C61, 2)                                    # spr_eye_text
        return scene

    def faces(self, moves):
        """sight_move, so many times. intro_delay is 20h at the first."""
        rom = self.rom
        pal = pic.list_colors(rom, pic.PAIR_0D, 0x8F5E, self.pal)   # intro_pal_faces
        scene = self.scene(None, pal)
        for face in (0, 4):
            pic.face_load(rom, scene.vram, face)
        scene.copy(0x8000, 0x1050, 0x5838)
        for face, x in ((0, 0x18), (4, 0x40)):
            pic.face_load(rom, scene.vram, face)
            pic.face_put(rom, scene.vram, face, 0, x, 0x50)
        for i in range(0x48):
            scene.vram.put(0, 0x18 + i, 0x50, WHITE)
        scene.credit(CREDIT_FACES)
        scene.put(0x8CC8, 6, 5)                                     # spr_faces_sight
        deltas = pic.read(rom, pic.PAIR_0D, 0x90E7, 16)
        dy = dx = 0
        delay = 0x20
        for n in range(moves):
            leg = delay >> 5 & 7
            dy, dx = dy + spr.signed(deltas[2 * leg]), dx + spr.signed(deltas[2 * leg + 1])
            text = delay & 4
            delay -= 1
            if n == 0x1F:
                delay -= 1                                          # the next step counts first
        sight = [((y + dy) & 255, (x + dx) & 255, p, c) for y, x, p, c in scene.sprites[2:]]
        if not text:
            scene.sprites = []
            scene.put(0x8CDA, 2, 5)                                 # spr_faces_text
        scene.sprites = scene.sprites[:2] + sight
        return scene.cut(f"21 {moves:02X}")

    def launcher(self, count):
        scene = self.framed(7, *RIGHT, 0x6C, 0x0000, 0xB048, 0x4040)
        self.labels(scene, count, 0x8C55, 0x8C5B, 2)                # spr_launcher_labels_a, _b
        return scene

    def rack(self, steps, credit=None):
        """rack_step, so many places of rack_seq."""
        scene = self.scene(credit)
        scene.grid(*RIGHT)
        scene.copy(0x00A8, 0x9848, 0x5040, 3, True)
        for n in pic.read(self.rom, pic.PAIR_0D, 0x8903, steps):    # rack_seq
            for piece in range(2):
                c, b, e, d, l, h = pic.read(self.rom, pic.PAIR_0D, 0x8918 + 12 * n + 6 * piece, 6)     # rack_recs
                if c:
                    scene.copy(h << 8 | l, d << 8 | e, b << 8 | c, 3)
        return scene

    def rack_load(self):
        cells = []
        for step in range(20):
            scene = self.rack(step + 1)
            seq = pic.read(self.rom, pic.PAIR_0D, 0x8903, step + 1)
            label = sum(n in (5, 6, 8) for n in seq)                # rack_label_up
            scene.put(0x8C46 + 3 * min(label, 2), 1)                # spr_rack_label_1 to _3
            cells.append(scene.cut(f"2B {step:02X}", 0x86, 0x46, 0x68, 0x48))
        return cells

    def rack_done(self):
        scene = self.rack(20, 8)
        scene.put(0x8C67, 2)                                        # spr_rack_text
        return scene.cut("2C")

    def knees(self, count):
        scene = self.framed(9, *LEFT, 0x64, 0x1058, 0x1040, 0x6040)
        self.labels(scene, count, 0x8BF8, 0x8BFE, 2)                # spr_knees_labels_a, _b
        return scene

    def gun(self, n):
        scene = self.scene(10)
        scene.grid(*LEFT)
        scene.copy(0x50A8, 0x2848, 0x4828, 3, True)
        scene.copy(words(self.rom, 0x8998, 3)[n], 0x2850, 0x3018, 3)                      # gun_src
        scene.put(0x8C4F, 2)                                        # spr_gun_text
        data = pic.read(self.rom, pic.PAIR_0D, 0x8C04 + 20 * n, 20)                       # spr_gun_flash_1 to _3
        inks = pic.unpack(self.rom, pic.PAIR_0D, (0x8CB5, 0x8CBE, 0x8CC3)[n])             # col_gun_flash_1 to _3
        flash = [data[i:i + 3] for i in range(0, 20, 4) if data[i] != 0xE0]
        scene.sprites += [(*rec, inks[16 * i:16 * i + 16]) for i, rec in enumerate(flash)]
        return scene.cut(f"35 {n:02X}")

    def nine(self):
        scene = self.scene()
        for n in range(9):
            x, y = pic.read(self.rom, pic.PAIR_0D, 0x905D + 2 * n, 2)                     # nine_frame_pos
            e, d, l, h = pic.read(self.rom, pic.PAIR_0D, 0x908A + 4 * n, 4)               # nine_part_recs
            scene.rect(x, y, 0x44, 0x34)
            scene.copy(h << 8 | l, d << 8 | e, 0x4030)
        return scene.cut("38", 0, 0, 256, SCREEN_ROWS)

    def metal_gear(self, count):
        scene = self.scene()
        scene.copy(0x0000, 0x4010, 0x80A8)
        self.labels(scene, count, 0x8C6D, 0x8C91, 12)               # spr_metal_gear_labels_a, _b
        return scene.cut(f"3D {count:02X}", 0, 0, 256, SCREEN_ROWS)

    def bracketed(self, scene, place, step):
        """As they come, then closed, two steps later."""
        cells = []
        for closed in (False, True):
            scene.brackets(place, closed)
            cells.append(scene.cut(f"{step + closed * (1 if place == TURRET else 2):02X}"))
        return cells


def intro_scenes(rom):
    intro = Intro(rom)
    turret = intro.turret()
    turret.put(0x8C40, 2)                                           # spr_turret_labels
    return [
        [intro.presents(), intro.radar(0, 0).cut("07"), intro.legs(0x18), intro.legs(0x08)],
        [intro.gauges(300), *(intro.torso(count) for count in (0x18, 0x48, 0x38))],
        [*(intro.shoulder(count).cut(f"12 {count:02X}") for count in (0x18, 0x48, 0x38)),
         *intro.bracketed(intro.shoulder(0xB6), SHOULDER, 0x13)],
        [turret.cut("17"), *intro.bracketed(turret, TURRET, 0x18), intro.eye(0).cut("1B")],
        [*intro.bracketed(intro.eye(0x0A), EYE, 0x1C), *(intro.faces(n) for n in (0x38, 0x130, 0x1A0))],
        [*(intro.launcher(count).cut(f"24 {count:02X}") for count in (0x18, 0x08)),
         *intro.bracketed(intro.launcher(0), LAUNCHER, 0x25), intro.rack_done()],
        [*(intro.knees(count).cut(f"2F {count:02X}") for count in (0x18, 0x08)),
         *intro.bracketed(intro.knees(0), KNEES, 0x30)],
        [intro.gun(n) for n in range(3)],
        [intro.nine(), intro.metal_gear(0x18), intro.metal_gear(0x08)],
        [intro.radar(8 * n, n).cut(f"07 {8 * n:02X}", 0xA0, 0x40, 0x40, 0x48) for n in range(4)]
        + [intro.eye(count).cut(f"1B {count:02X}", 0x10, 0x50, 0x20, 0x20) for count in (0, 4, 8, 12)],
        intro.rack_load()[:10], intro.rack_load()[10:],
    ]


def list_lmmm(rom, vram, mapping, addr):
    while True:
        x, y = pic.read(rom, mapping, addr, 2)
        addr += 2
        while (tile := rom.rd(mapping, addr)) < 0xFE:
            vram.cell(tile, 3, 0, 0, x, y, True)
            x += 8
            addr += 1
        if tile == 0xFF:
            return
        addr += 1


def staff_roll(rom):
    pal = pic.list_colors(rom, pic.PAIR_0D, 0xA01D, pic.list_colors(rom, pic.PAIR_0D, 0x9FF2))
    vram = pic.Vram(rom)
    vram.tiles(pic.BANK_36, 0xBF8B, 0xBEA0, 0x60)                   # tile_list_sunset
    vram.grid(pic.read(rom, pic.BANK_36, 0xBBD5, 12 * 16), 16, 2, 0xC0, 1, 0, 0)          # sunset_cells
    vram.glyphs(glyphs(rom, 0x3A, 0xA000, 0xB093, 0x26), 5, 2, 0, 0)                      # glyphs_ending
    cells = []
    for gone in (*range(6, STAFF_ROWS, 6), STAFF_ROWS):
        vram.pages[0] = bytearray(0x8000)
        vram.copy(1, 0, 0, 0, 8, 0, 128, 96)
        for i in range(6):
            row = pic.read(rom, pic.PAIR_39, 0xAA98 + STAFF_COLS * (gone - 6 + i), STAFF_COLS)     # staff_rows
            vram.grid(row, STAFF_COLS, 2, 0, 0, 0, 16 * i, True)
        cells.append((f"{gone:02X}", *vram.cut(0, 0, 0, 144, 96, pal)))
    return [cells[i:i + 5] for i in range(0, len(cells), 5)]


def game_over(rom):
    pal = pic.colors(rom, pic.COLORS_MENU)
    vram = pic.Vram(rom)
    vram.glyphs(glyphs(rom, 0x2E, 0x8000, 0x97E2, 0x76), WHITE, 3, 0, 0)                  # glyphs_text
    vram.glyphs(glyphs(rom, 0x2E, 0x8000, 0x9E32, 0x0E), WHITE, 3, 0, 0x38)               # glyphs_punctuation
    vram.tiles(pic.PAIR_34, 0x8114, 0x8000, 0xA0)                   # word_letters_load
    vram.grid(pic.read(rom, BANKS_123, 0xBFD8, 10), 5, 3, 0x40, 0, 0, 0, True)            # pause_cells
    pause = ("3", *vram.cut(0, 0, 0, 40, 16, pal))
    vram.pages[0] = bytearray(0x8000)
    addr = 0xA61C                                                   # game_over_cells
    while True:
        x, y = pic.read(rom, BANK_06, addr, 2)
        addr += 2
        while (tile := rom.rd(BANK_06, addr)) < 0xFE:
            if tile:
                vram.cell(tile, 3, 0x40, 0, x, y)
            x += 9
            addr += 1
        addr += 1
        if tile == 0xFF:
            break
    screens = [("1", *vram.cut(0, 0, 0, 192, 192, pal))]
    list_lmmm(rom, vram, BANKS_123, 0xA004)                         # open_tiles
    vram.copy(3, 0x50, 0x38, 0, 0x38, 0x60, 8, 8, True)             # continue_cursor_draw
    screens.append(("2", *vram.cut(0, 0, 0, 192, 192, pal)))
    return [screens + [pause]]


SHEETS = (("intro_scenes", intro_scenes, 2), ("staff_roll", staff_roll, 2), ("game_over", game_over, 3))


def main():
    rom = Rom(ROM_PATH)
    for name, make, scale in SHEETS:
        path = os.path.join(pic.OUT_DIR, f"{name}.png")
        rows = make(rom)
        width, height = spr.rows_sheet(path, rows, scale)
        print(f"{os.path.relpath(path, ROOT)}  {width}x{height}  {sum(map(len, rows))} pictures")


if __name__ == "__main__":
    main()
