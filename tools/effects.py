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

"""What changes on the map, and the effects made of sprites, put together as in the game.

gfx/pictures/map_changes.png  Pieces of a screen that the game draws again, with some of
the screen around them. By row:

  1  The grinder in the pit of Zanzibar B2: its four pictures.
  2  The bridge behind the Tower, whole and with its middle gone.
  3  The floors that sink, by zone (12 prison B3, 13 prison B1) or room (R38), the screen,
     and the flag of the floor.
  4  The conveyor belts, by zone (R32 the inside of a truck) and screen, two pictures each.
  5  The guard asleep on Zanzibar 4F: 0 asleep, 1 to 4 tossing, 5 the empty bed.
  6  Pettrovich's bed on prison B1 screen 05, empty and with him, and Pettrovich on the
     floor. He lies where he falls, so the place is only an example.
  7  on: the doors, by kind (door_sizes names them), shut and open (`O`). One door
     of each kind is shown. The kinds that only lead off the screen have no picture.

gfx/sprites/effects.png  By row, headed by the pattern numbers:

  1  A bullet, the sight of the grenade and the Stinger, the grenade, the plastic
     explosive, the mine and the gas grenade.
  2  The Stinger (`S n` by picture), the remote missile and the mouse (`R n`, `M n s` by
     dir, 1 up, 2 down, 3 left, 4 right, and step).
  3  An explosion, also the burst of the gas grenade, and the edge of the gas by wind.
  4  The smoke of the cigarette: wind and pose.
  5  Enemy shots: a round, Black Color's star, the two pictures of the helicopter's
     round, and Red Blaster's grenade, twice in the air and twice exploding.
  6  Metal Gear's missile: six pictures in the air, two exploding, and the one that falls
     on the bridge.
  7  The blasts on Metal Gear: four small, then four large. The white streaks are the
     game's: see docs/UNUSED.md, "Color lines that slip in two explosions".
  8  The explosion on the bridge.
  9  The helicopter as it takes off: the blades, which turn over its picture.
  10, 11  The helicopter in flight, eight ways, with each picture of the rotor.
  12 Its six pieces.
  13 The ending: the two pictures of the rotors, the helicopter flying in (50, 58) and
     turning away (60 to 94), and the glint on the sea (98, A0).
  14 The flame of the lighter (14), and the flames on Snake while his gear burns
     (F0, F8). The lighter flashes between the colors 0A and 09, one frame each.
  15 The lighter with the spray, by dir (1 up, 2 down, 3 left, 4 right) and color. This is
     the flame at its longest: it grows out of Snake's hand a sprite at a time.

Usage (from repo root, after make):
  python3 tools/effects.py
"""

from __future__ import annotations

import os

import pictures as pic
import sprites as spr
from maps import (
    GFX18_MAP, GFX_IDX, GFX_STREAMS, ROM_PATH, ROOT, Rom, expand_ids, expand_room,
    gfx18_mapping, load_grid, load_list, palette_for, palette_for_room, room_ids,
    screen_colors_load, split_indexes, tileset_ptr, unpack_stream,
)

MAP_PATH = os.path.join(ROOT, "gfx", "pictures", "map_changes.png")
SPRITE_PATH = os.path.join(ROOT, "gfx", "sprites", "effects.png")
MARGIN = 16
BLACK = 15

ZONE_4F = 0x04
ZONE_B2 = 0x06
ZONE_TOWER_REAR = 0x0A
BRIDGE_SCREEN = 0x04
ZONE_PRISON_B3 = 0x12
ZONE_PRISON_B1 = 0x13
ROOM_GRID_TAB = 0xBA18
TILES_INDEX = (6, 7)           # idx0 and idx1 of the pictures of bank 0C and 08
BED_INDEX = (0, 1)             # of the empty bed (sleeper_get_up)

BANK_06 = {0xA000: 0x06}
BANK_08 = {0xA000: 0x08}
BANK_0A = {0xA000: 0x0A}
BANK_0B = {0xA000: 0x0B}
BANK_0E = {0xA000: 0x0E}
BANK_0F = {0xA000: 0x0F}
WALL_0C = {0x6000: 0x0C}


class Screen:
    """A screen of a zone or room on page 0, with the tiles of the panel on page 3."""

    def __init__(self, rom, pager, screen, room=0):
        self.rom, self.pager = rom, pager
        self.vram = pic.zone_load(rom, pager)
        self.vram.pages[3] = pic.hud_load(rom).pages[3]
        self.vram.tiles(pic.PAIR_2E, 0x8037, 0x8000, 0xA0)          # tile_list_frame
        self.shift = rom.b38(pic.ZONE_TILE_SHIFTS + pager)
        if room:
            grid, _count = load_list(rom, rom.word(0x1E, 0xA000, ROOM_GRID_TAB + 2 * (room - 1)))
            cell0 = next(cell[0] for cell, sid in grid.items() if sid == screen)
            ids = unpack_stream(rom, pager, rom.word(0x18, 0x6000, GFX_STREAMS + 2 * room))
            cells = expand_ids(rom, pager, ids[screen * 36:screen * 36 + 36], tileset_ptr(rom, pager, room))
            index = split_indexes(rom.b38(GFX_IDX + room), room, cell0)
            self.pal = palette_for_room(rom, room, screen)
        else:
            mapping = gfx18_mapping(GFX18_MAP[pager])
            cells = expand_room(rom, mapping, rom.rw(mapping, 0x6000 + 2 * pager) + screen * 37,
                                rom.rw(mapping, 0x6028 + 2 * pager))
            nibbles = rom.b38(rom.w38(0xBD28 + 2 * pager) + screen)
            index = nibbles >> 4, nibbles & 15
            which = screen_colors_load(rom, pager)
            self.pal = palette_for(rom, pager, which[screen] if screen < len(which) else 0)
        for i, tile in enumerate(cells):
            pic.blit8(self.vram, tile, *index, self.shift, 0, i % 24 * 8, i // 24 * 8)

    def tiles(self, cells, cols, x, y, index=TILES_INDEX):
        """tiles_blit of bank 0C, color 0 left out."""
        for i, tile in enumerate(cells):
            sx, sy = pic.tile_src(tile, *index, self.shift)
            self.vram.copy(2, sx, sy, 0, x + i % cols * 8, y + i // cols * 8, 8, 8, True)

    def fill(self, x, y, width, height):
        for py in range(y, y + height):
            for px in range(x, x + width):
                self.vram.put(0, px, py, BLACK)

    def around(self, label, x, y, width, height):
        left, top = max(0, x - MARGIN), max(0, y - MARGIN)
        right, bottom = min(192, x + width + MARGIN), min(192, y + height + MARGIN)
        return (label, *self.vram.cut(0, left, top, right - left, bottom - top, self.pal))


def zone_of(rom, room):
    return next(pager for pager in range(20) if room in room_ids(rom, pager))


def grinder(rom):
    screen = Screen(rom, ZONE_B2, 0x10)
    row = []
    for n in range(4):
        screen.vram.grid(pic.read(rom, pic.BANK_38, 0xA3C2 + 20 * n, 20), 2, 2, 0x40, 0, 0x10, 0x68)
        row.append(screen.around(f"{n}", 0x10, 0x68, 16, 80))
    return row


def bridge(rom):
    screen = Screen(rom, ZONE_TOWER_REAR, BRIDGE_SCREEN)
    row = [screen.around("0A 04", 0x60, 0x40, 40, 48)]
    screen.vram.grid(pic.read(rom, pic.BANK_38, 0xAE3B, 30), 5, 2, 0x40, 0, 0x60, 0x40)  # bridge_broken_grid
    return row + [screen.around("AE3B", 0x60, 0x40, 40, 48)]


def sinking(rom):
    row = []
    for pager, room, addr in (
        (ZONE_PRISON_B3, 0, 0xBD7D),                                # sink_grids_b3
        (ZONE_PRISON_B1, 0, 0xBD8E),                                # sink_grids_b1
        (zone_of(rom, 0x38), 0x38, 0xBD9B),                         # sink_grids_room_38
    ):
        while rom.rd(BANK_06, addr) != 0xFF:
            sid, grid, y, x = pic.read(rom, BANK_06, addr, 4)
            addr += 4
            tiles = rom.rw(BANK_06, 0xBD1B + 2 * (grid >> 4))       # sink_tiles
            height, width = pic.read(rom, BANK_06, tiles, 2)
            screen = Screen(rom, pager, sid, room)
            screen.vram.grid(pic.read(rom, BANK_06, tiles + 2, height * width), width, 2, 0, 0, x, y, True)
            name = f"R{room:02X}" if room else f"{pager:02X}"
            row.append(screen.around(f"{name} {sid:02X} {grid & 15:X}", x, y, width * 8, height * 8))
    return row


def belts(rom):
    row = []
    addr = 0xA4BA                                                   # belt_pictures
    while rom.rd(BANK_06, addr) != 0xFF:
        zone, sid, y, x, size, *tiles = pic.read(rom, BANK_06, addr, 9)
        addr += 9
        if zone == 0x32:
            screen, name = Screen(rom, zone_of(rom, zone), 0, zone), "R32"
        else:
            screen, name = Screen(rom, zone, sid), f"{zone:02X} {sid:02X}"
        for n in range(2):
            for i in range(size & 15):                              # belts_draw_rows
                screen.vram.grid(tiles[2 * n:2 * n + 2], 2, 2, (size >> 4) * 0x40, 0, x, y + 8 * i)
            row.append(screen.around(f"{name} {n}", x, y, 16, (size & 15) * 8))
    return row


def sleeper(rom):
    addr = 0xAFA7                                                   # sleeper_pictures
    sid = load_grid(rom, ZONE_4F)[0][(3, 8)]                        # spawn 17h, 4Ch
    y, x = 0x17, 0x4C
    row = []
    for n in range(6):
        screen = Screen(rom, ZONE_4F, sid)
        for frame in (0, n) if 0 < n < 5 else (n,):                 # 1 to 4 are parts of him
            rec = rom.rw(BANK_08, addr + 2 * frame)
            cols, rows, off_x, off_y = pic.read(rom, BANK_08, rec, 4)
            if frame > 1:                                           # and 2 to 4 of picture 1
                first = rom.rw(BANK_08, addr + 2)
                w, h, fx, fy = pic.read(rom, BANK_08, first, 4)
                screen.tiles(pic.read(rom, BANK_08, first + 4, w * h), w, x - fx, y - fy)
            screen.tiles(pic.read(rom, BANK_08, rec + 4, cols * rows), cols, x - off_x, y - off_y,
                         BED_INDEX if frame == 5 else TILES_INDEX)
        row.append(screen.around(f"{n}", x - 0x0C, y - 0x0F, 24, 32))
    return row


def pettrovich(rom):
    """pettrovich_floor_draw. He falls where he stands, so his place here is only an example."""
    screen = Screen(rom, ZONE_PRISON_B1, 0x05)
    row = [screen.around("13 05", 0x84, 0x18, 16, 32)]
    screen.tiles(pic.read(rom, WALL_0C, 0x7435, 8), 2, 0x84, 0x18)  # prison_b1_tiles
    row.append(screen.around("7435", 0x84, 0x18, 16, 32))
    screen.tiles(pic.read(rom, WALL_0C, 0x743D, 8), 4, 0x50, 0x70)
    return row + [screen.around("743D", 0x50, 0x70, 32, 16)]


def door_places(rom):
    """The doors of each kind: zones, then rooms."""
    found = {}
    lists = [(pager, 0, rom.rw(BANK_0F, 0xAD0C + 2 * pager)) for pager in range(20)]    # door_lists_zone
    for pager in range(20):
        lists += [(pager, room, rom.rw(BANK_0F, 0xB200 + 2 * room - 2)) for room in room_ids(rom, pager)]
    for pager, room, addr in lists:
        while rom.rd(BANK_0F, addr) != 0xFF:
            sid, kind, y, x = pic.read(rom, BANK_0F, addr, 4)
            addr += 6
            found.setdefault(kind, []).append((pager, room, sid, y, x))
    return found


def door_pieces(rom, screen, kind, x, y):
    """door_draw_closed, for a door on the left (3) or right (4)."""
    for i, sx in enumerate(pic.read(rom, BANK_0F, 0xA16D + 7 * (kind - 3), 7)):  # door_left_cells
        screen.vram.copy(3, sx, 0x78, 0, x & 0xF8, y + 8 * i, 8, 8, True)


def door_open(rom, screen, kind, x, y, width, height):
    """door_open_draw."""
    if kind in (3, 4):                                              # door_frame_box
        for d in range(8, 0, -1):
            length = rom.rd(BANK_0F, 0xA2A5 + d - 1)                # door_frame_lengths
            screen.fill(x, y, 1, length)
            x += 1 if kind == 3 else -1
            y += 0 if d >= 7 else 4
    elif kind == 7:                                                 # door_bar_draw
        for n in range(4):
            screen.fill(x + 3 - n, y + n, 0x11 + 2 * n, 1)
        screen.fill(x, y + 3, width, height - 3)
    elif kind == 0x0D:                                              # door_picture_draw
        for i, sx in enumerate(pic.read(rom, {0x6000: 0x01}, 0x7D95, 12)):       # door_picture_cells
            sx, sy = (0, 0x60) if sx == 0xFF else (sx, 0x78)
            screen.vram.copy(3, sx, sy, 0, x + i % 3 * 8, y + i // 3 * 8, 8, 8)
    else:                                                           # door_erase
        screen.fill(x, y, width, height)


def doors(rom):
    cells = []
    for kind, places in sorted(door_places(rom).items()):
        if kind in (0x0E, 0x14):                                    # door_none
            continue
        height, width = pic.read(rom, BANK_0F, 0xA1B8 + 2 * (kind - 1), 2)     # door_sizes
        for pager, room, sid, y, x in places:
            left, wide, high = (x - 8 if kind == 4 else x), max(width, 16), height
            if kind in (3, 4):
                high = 56
            shut, open_ = Screen(rom, pager, sid, room), Screen(rom, pager, sid, room)
            if kind in (3, 4):
                door_pieces(rom, shut, kind, x, y)
            door_open(rom, open_, kind, x, y, width, height)
            pair = [shut.around(f"{kind:02X}", left, y, wide, high), open_.around(f"{kind:02X} O", left, y, wide, high)]
            if pair[0][1] != pair[1][1]:                            # a few stand open on the map
                break
        cells += pair
    return [cells[i:i + 12] for i in range(0, len(cells), 12)]


def map_changes(rom):
    return [grinder(rom), bridge(rom), sinking(rom), belts(rom), sleeper(rom), pettrovich(rom), *doors(rom)]


def color_run(inks, step, before=(0,)):
    """The color bytes of sprites filled 16 at a time, but step apart. A byte left out
    keeps the color its sprite had before."""
    lines = [before[line // 16 % len(before)] for line in range(17 * len(inks) + 16)]
    for n, ink in enumerate(inks):
        lines[step * n:step * n + 16] = [ink] * 16
    return [lines[16 * n:16 * n + 16] for n in range(len(inks))]


class Patterns:
    """The sprite patterns, and the store on the high page (its rows C0h on)."""

    def __init__(self, vram=None, filled=None):
        self.vram, self.filled = (bytearray(vram), set(filled)) if vram else spr.fresh()

    def load(self, rom, mapping, addr, dest=0, header=False, walk=False):
        spr.load_stream(rom, self.vram, self.filled, mapping, addr, dest, header, walk)
        return self

    def stored(self, row, x, size, pattern):
        """hmmm of a piece of a row of the store onto the patterns."""
        at = 0xE000 + (row - 0xC0) * 128 + x // 2
        spr.blit(self.vram, self.filled, 0xF800 + pattern * 8, self.vram[at:at + size])

    def draw(self, label, places, colors, pal):
        """places is (Y, X, pattern), signed bytes. colors has a byte, or 16, a sprite."""
        image = spr.render_pose(
            self.vram, self.filled,
            [(spr.signed(x), spr.signed(y), pattern) for y, x, pattern in places],
            [[color] * 16 if isinstance(color, int) else color for color in colors], pal,
        )
        if image is None:
            raise SystemExit(f"{label}: a pattern is missing")
        width, height, rgb = image
        return label, rgb, width, height

    def pair(self, label, pattern, colors, pal):
        return self.draw(label, [(0, 0, pattern), (0, 0, pattern + 4)], colors, pal)


def weapons(rom, pal):
    shots = Patterns().load(rom, spr.TRIPLET, 0xB007, 0, True)      # sprites_shot_sight
    row = [shots.draw("18", [(0, 0, 0x18)], [7], pal), shots.draw("1C", [(0, 0, 0x1C)], [7], pal)]
    for addr, color in ((0xB030, 0x4E), (0xB04A, 0x48), (0xB060, 0x48), (0xB030, 0x48)):
        row.append(Patterns().load(rom, spr.TRIPLET, addr, 0, True).pair("20", 0x20, [7, color], pal))
    fired = []
    for name, addr, ways, steps in (("S", 0xB078, 4, 1), ("R", 0xB159, 4, 1), ("M", 0xB1E6, 4, 2)):
        store = Patterns().load(rom, spr.TRIPLET, addr, 0xE000)
        for way in range(ways):
            for step in range(steps):
                if name == "M":                                     # mouse_picture_at
                    store.stored(0xC0 + way, 0x80 * step, 64, 0x20)
                else:                                               # stinger_picture_at
                    store.stored(0xC0 + way // 2, 0x80 * (way % 2), 64, 0x20)
                label = f"{name} {way + 1}" + (f" {step}" if steps > 1 else "")
                fired.append(store.pair(label, 0x20, [7, 0x48], pal))
    return [row, fired]


BLAST_PAIRS = ((0x07, 0x4B), (0x0A, 0x4B), (0x03, 0x4C))           # explosion_colors


def explosion(rom, pal):
    blast = Patterns().load(rom, spr.TRIPLET, 0xAF4C, 0, True)      # sprites_explosion
    row = [blast.pair(f"{0x28 + 8 * n:02X}", 0x28 + 8 * n, BLAST_PAIRS[n], pal) for n in range(3)]
    for wind in range(4):                                           # gas_plume_streams
        plume = Patterns().load(rom, spr.PAIR_28, rom.rw(spr.PAIR_28, 0xBC04 + 2 * wind), 0, True)
        row.append(plume.draw(f"10 {wind + 1}", [(0, 0, 0x10)], [7], pal))
    return row


def smoke(rom, pal):
    row = []
    store = Patterns().load(rom, spr.TRIPLET, 0xB34A, 0xE200)       # sprites_smoke
    for wind in range(4):
        for pose in (2, 3):                                         # smoke_source
            store.stored(0xC4 + wind // 2, 0x80 * (wind % 2) + 0x40 * (pose - 2), 32, 0x14)
            row.append(store.draw(f"{wind + 1} {pose}", [(0, 0, 0x14)], [7], pal))
    return row


def boss_patterns(rom, gens, kind):
    pager, addr = next(arm for arm in spr.BOSS_ARMS if rom.b38(arm[1]) == kind)
    entry, pal, mask, screen6 = spr.boss_context(rom, pager, addr)
    return Patterns(*spr.boss_vram(rom, gens, entry, mask, screen6, {})), pal


def enemy_shots(rom, gens, pal, heli_pal):
    star, star_pal = boss_patterns(rom, gens, 3)
    shots = Patterns().load(rom, spr.TRIPLET, 0xB007, 0, True)
    heli = Patterns().load(rom, spr.TRIPLET, 0x6A29, 0xFF80, walk=True)         # sprites_heli_shot
    red, red_pal = boss_patterns(rom, gens, 0x06)
    row = [shots.draw("18", [(0, 0, 0x18)], [7], pal), star.draw("B8", [(0, 0, 0xB8)], [0x0F], star_pal)]
    row += [heli.draw(f"{n:02X}", [(0, 0, n)], [7], heli_pal) for n in (0xF0, 0xF4)]
    for pattern in pic.read(rom, BANK_06, 0xA9C3, 4):               # red_grenade_pictures
        row.append(red.pair(f"{pattern:02X}", pattern, [7, 0x48], red_pal))
    return row


def metal_gear_shots(rom, gens, pal, bridge_pal):
    entry = spr.boss_context(rom, pic.ZONE_B3, pic.BOSS_REC_METAL_GEAR)[0]
    shot = Patterns(*gens[entry][:2])
    row = []
    for n, pattern in enumerate(pic.read(rom, BANK_0E, 0xAB96, 8)):              # mg_shot_pictures
        # mg_shot_draw starts the second sprite's colors a line early.
        inks = color_run([0x07, 0x4A] if n > 5 else [0x0D, 0x47], 15)
        row.append(shot.pair(f"{pattern:02X}", pattern, inks, pal))
    scene = Patterns().load(rom, spr.TRIPLET, 0x935D, 0xFF00)       # scene_shot_sprites_load
    return row + [scene.pair("E0", 0xE0, [0x08, 0x4A], bridge_pal)]


def metal_gear_blasts(rom, gens, pal):
    entry = spr.boss_context(rom, pic.ZONE_B3, pic.BOSS_REC_METAL_GEAR)[0]
    small = Patterns(*gens[entry][:2])
    places = pic.read(rom, BANK_0A, 0xAD8E, 8)                      # blast_1_places
    row = []
    for pattern in pic.read(rom, BANK_0A, 0xADAE, 4):               # blast_1_patterns
        sprites = [(places[i], places[i + 1], pattern + part) for i in range(0, 8, 2) for part in (0, 4)]
        row.append(small.draw(f"{pattern:02X}", sprites, [0x07, 0x4A] * 4, pal))
    large = Patterns().load(rom, spr.PAIR_2E, 0xA81B, 0, True)      # sprites_blast
    for n in range(4):
        addr = rom.rw(BANK_0A, 0xAE28 + 2 * n)                      # blast_2_frames
        count = rom.rd(BANK_0A, addr)
        recs = [pic.read(rom, BANK_0A, addr + 1 + 4 * i, 4) for i in range(count)]
        # blast_2_put starts each sprite's colors a line late. The gaps keep blast_1_colors.
        inks = color_run([rec[3] for rec in recs], 17, (0x07, 0x4A))
        row.append(large.draw(f"{recs[-1][2]:02X}", [rec[:3] for rec in recs], inks, pal))
    return row


def bridge_burst(rom, pal):
    blast = Patterns().load(rom, spr.PAIR_2E, 0xA81B, 0, True)      # sprites_blast
    row = []
    for n in range(4):
        addr = rom.rw(BANK_0A, 0xA7B5 + 2 * n)                      # burst_sprite_ptrs
        first = rom.rd(BANK_0A, addr)
        places = []
        while rom.rd(BANK_0A, addr + 1) != 0xFF:
            places.append((*pic.read(rom, BANK_0A, addr + 1, 2), first + 4 * len(places)))
            addr += 2
        inks = pic.read(rom, BANK_0A, rom.rw(BANK_0A, 0xA7F1 + 2 * n), len(places))    # burst_color_ptrs
        row.append(blast.draw(f"{first:02X}", places, inks, pal))
    return row


def heli_list(rom, addr, dy=0, dx=0):
    """heli_parts_pairs: the first pattern, the number of sprites, then Y and X of each."""
    first, count = pic.read(rom, BANK_0F, addr, 2)
    pairs = pic.read(rom, BANK_0F, addr + 2, 2 * count)
    return [((pairs[2 * i] + dy) & 255, (pairs[2 * i + 1] + dx) & 255, first + 4 * i) for i in range(count)]


def helicopter(rom, gens, entry, pal):
    rise = Patterns().load(rom, spr.TRIPLET, 0x6860, 0xFA00, walk=True)          # sprites_heli_rise
    rows = [[rise.draw(f"{n}", heli_list(rom, rom.rw(BANK_0F, 0xBC0A + 2 * n), 0, 0xC0), [7] * 8, pal)
             for n in range(3)]]                                    # heli_rise_sprites
    fly = Patterns(*gens[entry][:2])
    for name, rotor in (("A", 0xBCA0), ("B", 0xBCAA)):              # heli_rotor_a, heli_rotor_b
        row = []
        for way in range(8):
            offset = rom.rw(BANK_0F, 0xBBFA + 2 * way)              # heli_rotor_offsets
            sprites = heli_list(rom, rom.rw(BANK_0F, 0xBC40 + 2 * way))          # heli_fly_sprites
            sprites += heli_list(rom, rotor, offset >> 8, offset & 255)
            row.append(fly.draw(f"{way}{name}", sprites, [0x0F] * 8, pal))
        rows.append(row)
    debris = Patterns().load(rom, spr.PAIR_28, 0xBD99, 0xFA00)      # sprites_heli_debris
    rows.append([debris.pair(f"{pattern:02X}", pattern, [7, 0x48], pal)
                 for pattern in pic.read(rom, BANK_06, 0xB3AA, 6)])              # heli_debris_pictures
    return rows


def ending(rom):
    parts = Patterns().load(rom, {0xA000: 0x36}, 0xA188, 0, True)   # ending_sprites
    pal = pic.list_colors(rom, pic.PAIR_0D, 0x9FF2)                 # ending_pal_heli
    row = []
    for name, addr in (("9F85", 0x9F85), ("9FA3", 0x9FA3)):         # rotor_sprites_a, rotor_sprites_b
        data = pic.read(rom, pic.PAIR_0D, addr, 30)
        sprites = [tuple(data[i:i + 3]) for i in range(0, 30, 3) if data[i] != 0xE0]
        row.append(parts.draw(name, [(y - 0x98, x - 0x40, p) for y, x, p in sprites], [0x0F] * 10, pal))
    pal = pic.list_colors(rom, pic.PAIR_0D, 0xA01D, pal)            # ending_pal_sunset
    for n in (0x50, 0x58):                                          # far_heli_put
        row.append(parts.draw(f"{n:02X}", [(0, 0, n), (0, 16, n + 4)], [0x0F] * 2, pal))
    for n in range(10):                                             # far_heli_put_turn
        first = 0x60 + 8 * n if n < 4 else 0x80 + 4 * (n - 4)
        sprites = [(0, 0, first)] + ([(0, 16, first + 4)] if first < 0x7C else [])
        row.append(parts.draw(f"{first:02X}", sprites, [0x0F] * 2, pal))
    for n in (0x98, 0xA0):                                          # sea_glint_put
        row.append(parts.draw(f"{n:02X}", [(0, 0, n), (0, 16, n + 4)], [7] * 2, pal))
    return row


def lighter(rom):
    fire = Patterns()
    fire.load(rom, spr.PAIR_2E, 0xBF13, 0, True)                    # sprites_lighter_flame
    fire.load(rom, spr.PAIR_2E, 0xBE56, 0, True)                    # sprites_spray_flame
    spr.sprite_copies_make(rom, spr.PAIR_2E, 0xBF0A, fire.vram, fire.filled)     # spray_flame_mirrors
    return fire


def flames(rom, pal):
    fire = lighter(rom)
    gear = Patterns().load(rom, spr.PAIR_28, 0xBBA0, 0, True)       # sprites_flames
    small = [fire.draw(f"14 {ink:02X}", [(0, 0, 0x14)], [ink], pal) for ink in (0x0A, 0x09)]     # flicker_draw
    small += [gear.pair(f"{n:02X}", n, [0x0A, 0x0B], pal) for n in (0xF0, 0xF8)]  # gear_fire_put
    long = []
    ways = ((-16, 0), (16, 0), (0, -16), (0, 16))                   # flame_next_place
    for way, first in enumerate(pic.read(rom, BANK_0B, 0xB36C, 4)):              # flame_patterns
        dy, dx = ways[way]
        places = [(n * dy & 255, n * dx & 255, first + 4 * n) for n in range(4)]
        long += [fire.draw(f"{way + 1} {ink:02X}", places, [ink] * 4, pal) for ink in (0x0A, 0x09)]
    return [small, long]


def effects(rom):
    gens = spr.entry_map(rom)
    pal = palette_for(rom, 0, 0)
    heli_entry, heli_pal = spr.boss_context(rom, pic.ZONE_REAR, pic.BOSS_REC_HELI)[:2]
    gear_pal = spr.boss_context(rom, pic.ZONE_B3, pic.BOSS_REC_METAL_GEAR)[1]
    bridge_pal = palette_for(rom, ZONE_TOWER_REAR, screen_colors_load(rom, ZONE_TOWER_REAR)[BRIDGE_SCREEN])
    return [
        *weapons(rom, pal), explosion(rom, pal), smoke(rom, pal),
        enemy_shots(rom, gens, pal, heli_pal), metal_gear_shots(rom, gens, gear_pal, bridge_pal),
        metal_gear_blasts(rom, gens, gear_pal), bridge_burst(rom, bridge_pal),
        *helicopter(rom, gens, heli_entry, heli_pal), ending(rom),
        *flames(rom, palette_for(rom, ZONE_PRISON_B3, 0)),
    ]


def main():
    rom = Rom(ROM_PATH)
    for path, rows, scale in ((MAP_PATH, map_changes(rom), 2), (SPRITE_PATH, effects(rom), 4)):
        width, height = spr.rows_sheet(path, rows, scale)
        print(f"{os.path.relpath(path, ROOT)}  {width}x{height}  {sum(map(len, rows))} pictures")


if __name__ == "__main__":
    main()
