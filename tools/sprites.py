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

"""Hardware-sprite sheets.

gfx/sprites/patterns.png is the catalogue: one 16 by 16 plane per cell.
The generator is VRAM F800h (VDP R#6 = 1Fh). Each plane is the 32 bytes
the VDP reads for one pattern: sixteen rows of the left eight pixels,
then sixteen of the right eight. MSB is the left pixel. A cell is one
plane a stream writes in full. sprite_copies_make mirrors a plane into another
slot; that copy is the same art and is not a second cell. The planes of Snake
(sprites_figure_store) are not here but on snake.png.

On-pixels there are palette index 7 of colors_menu, which is 7,7,7.
A clear pixel is a visible off-colour, not palette index 0. The header
is the CPU address of the plane's first byte. Two banks that both use
that address keep it for one plane; the other is headed by the VRAM slot.

gfx/sprites/figures.png and gfx/sprites/objects.png are the compound
sheets. actors_draw indexes actor_pictures by kind. The first byte of a picture
is the sprite count. Each frame is that many pairs: an index into
sprite_offsets, then the pattern number. The offset's low byte is added to
pos_y and the high byte to pos_x. A later sprite whose colour byte has CC set
ORs onto the sprite under it. EC shifts that line 32 pixels left. The colour
streams are the kind's list in kind_colors, one 16-byte unpack per sprite.
Frame 0 of picture_guard is the attention pose. actors_draw draws it while
anthem_hold is set and gfx_id is 02h, whenever the frame byte is nonzero.
A header is the kind, then the frame.

A frame is drawn only with the sprites and a palette of a screen that shows
that kind: the zones from spawn_lists, the rooms from room_spawn_lists, the
camera from both ends of its track in camera_tracks, and the naval mine from
the Zanzibar B2 screens that arm it. A camera that looks up or down has other
sprites than one that looks to a side. People are figures.png. The hamster, the
pigeon, tank, camera, mine, and trash bag are objects.png, and the question mark
at E0h is a single sprite on that sheet. The last row there is the snake that hatches from the egg, headed
by its stream (loose_snake_sprite). Frames nothing shows are on gfx/unused.png. A clear pixel is the same off-colour as
the catalogue.

The man of the sauna (kind_sauna_man, 0Bh) has a fifth
sprite, the black dot, and sat_rev sends his sprites in reverse so that it is in
front.

On Zanzibar 3F, and on the tower rear when the screen's column is at
least 4, actor_sprites_load follows stream 1 with mask_sprites_load. That rewrites the
head patterns, and actor_colors then takes guard_colors_masked for kind 1.
The guards of room 2Eh, behind the Tower, keep both. Those rows are the gas mask. Other screens keep the beret.

gfx/sprites/bosses.png is the bosses made of sprites. boss_record_find is
the placement record and boss_patterns_find is the two pattern numbers; each
number is drawn again four higher. A placement byte of 00h or 80h hides
that pair. The colours are the stream boss_colors picks for that kind and frame,
including the flat ones. The hit flash is left out. A frame past either list is
left out, and so is a pattern the screen did not write. Frames 80h to 82h are the
explosion of a beaten boss: boss_burst_load unpacks sprites_boss_burst first.
Ultrabox has no placement in a zone; ultrabox_begin puts four of them in the
elevator. The helicopter and Metal Gear are tiles and are not here. Grey Fox's
arming cell is the Metal Gear room, whose slots are props; the cell stored with
him is the one on prison B3 screen 2.

gfx/sprites/snake.png is the player. snake_sprites names patterns 0, 4, 8, and
0Ch, two CC pairs. The four planes are one scanline of sprites_figure_store,
which figure_store_load unpacks to the high page, and ymmm copies that
line to F800h. Snake with a gun walks left and right on the legs of the poses
without one, which figure_store_load copies over. The line is dir and the walk
step for a standing pose, and pose_id for a crouch, an inch, or a punch.
snake_sprites stacks the two pairs. On the span, dir 3 or 4 uses
snake_sprites_crawl, which sets the second pair 16 pixels to the right of the
first. The colours are the pair those same bytes select in snake_ids_walking,
snake_ids_crouch, and snake_ids_punch. The rows after those are the arm back for a
throw, lighting a cigarette, the bucket (standing still, then walking), the box, the
climb ashore, waist deep in water, and under water. A turn shows a walking pose and
is not repeated. His planes are not on patterns.png. The colours
are the palette the rooms share. The tower's later screens recolor a
few brown pixels of these same poses, and those copies are left out.
A line the field does not select is left out.

Usage (from repo root, after make):
  python3 tools/sprites.py
"""

from __future__ import annotations

import os
import sys
from collections import defaultdict

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, _HERE)
from maps import (  # noqa: E402
    LABEL_RGB, ROM_PATH, SHEET_BG, Rom, apply_colors, draw_text, load_grid,
    ROOM_GRIDS, load_list, palette_for, palette_for_room, screen_colors_load,
)
from pngwrite import write_rgb  # noqa: E402
from tiles import sheet  # noqa: E402

ROOT = os.path.dirname(_HERE)
SPRITE_DIR = os.path.join(ROOT, "gfx", "sprites")
FIGURES_PATH = os.path.join(SPRITE_DIR, "figures.png")
OBJECTS_PATH = os.path.join(SPRITE_DIR, "objects.png")
BOSSES_PATH = os.path.join(SPRITE_DIR, "bosses.png")
SNAKE_PATH = os.path.join(SPRITE_DIR, "snake.png")

# Clear bits. Dark, so the white ink shows. Not a palette index.
PAPER = (48, 52, 68)
SCALE = 4
COLS = 16

# Banks 23-25: 6000h / 8000h / A000h.
TRIPLET = {0x6000: 0x23, 0x8000: 0x24, 0xA000: 0x25}
PAIR_28 = {0x8000: 0x28, 0xA000: 0x29}
PAIR_2A = {0x8000: 0x2A, 0xA000: 0x2B}
PAIR_2E = {0x8000: 0x2E, 0xA000: 0x2F}


class Cursor:
    def __init__(self, rom, mapping, addr):
        self.rom = rom
        self.mapping = mapping
        self.addr = addr

    def byte(self):
        window = self.addr & 0xE000
        bank = self.mapping.get(window)
        if bank is None:
            raise SystemExit(f"stream ran past the mapped window at {self.addr:04X}h")
        value = self.rom.cpu(bank, window, self.addr)
        self.addr += 1
        return value


def planes_from(rom, mapping, addr, dest, header, store=False):
    """Fully written 32-byte planes. Each is (bytes, source of byte 0, vram slot).

    store takes a stream that goes to the high page, where the game keeps planes
    it copies to the generator later. Those can lie anywhere from E000h on.
    """
    vram = bytearray(0x10000)
    src = {}
    cur = Cursor(rom, mapping, addr)
    vaddr = dest
    skip = False
    if header:
        page = cur.byte()
        lo = cur.byte()
        hi = cur.byte()
        vaddr = lo | (hi << 8)
        skip = bool(page & 1) and not store
    while True:
        ctrl = cur.byte()
        if ctrl == 0:
            break
        if ctrl == 0x80:
            page = cur.byte()
            lo = cur.byte()
            hi = cur.byte()
            vaddr = lo | (hi << 8)
            skip = bool(page & 1)
            continue
        if ctrl < 0x80:
            at = cur.addr
            value = cur.byte()
            for _ in range(ctrl):
                if not skip:
                    vram[vaddr] = value
                    src[vaddr] = at
                    vaddr = (vaddr + 1) & 0xFFFF
            continue
        for _ in range(ctrl & 0x7F):
            at = cur.addr
            value = cur.byte()
            if not skip:
                vram[vaddr] = value
                src[vaddr] = at
                vaddr = (vaddr + 1) & 0xFFFF
    found = []
    for slot in range(0xE000 if store else 0xF800, 0x10000, 0x20):
        if sum(1 for i in range(0x20) if slot + i in src) != 0x20:
            continue
        raw = bytes(vram[slot:slot + 0x20])
        if any(raw):
            found.append((raw, src[slot], slot))
    return found


def jobs(rom):
    """Every unpack that writes the generator, in the order the sheet groups them."""
    out = []

    def add(mapping, addr, dest=0, header=False, store=False):
        bank = mapping[addr & 0xE000]
        out.append((bank, addr, mapping, dest, header, store))

    add({0xA000: 0x35}, 0xBBCA, dest=0xF800)
    for index in range(1, 0x1C):
        addr = rom.word(0x23, 0x6000, 0x60DB + 2 * index)
        add(TRIPLET, addr, dest=0xFA00)
        add(TRIPLET, addr, dest=0xFF80)
    for addr, dest in (
        (0x6113, 0xFB80), (0x668F, 0xFF00), (0x8C91, 0xFD00),
        (0x93E6, 0xFD00), (0x956F, 0xFA00), (0x95B0, 0xFAC0),
        (0x95F2, 0xFC40), (0x6A29, 0xFF80), (0x858D, 0xFC80),
        (0x6517, 0xFC00), (0x6517, 0xFA00), (0x935D, 0xFF00),
        # The helicopter as it rises, and Ultrabox.
        (0x6860, 0xFA00), (0x8773, 0xFA00),
    ):
        add(TRIPLET, addr, dest=dest)
    # On the high page: the Stinger's missile, the remote missile, the mouse,
    # the smoke of a cigarette, and Holly.
    for addr, dest in (
        (0xB078, 0xE000), (0xB159, 0xE000), (0xB1E6, 0xE000), (0xB34A, 0xE200),
    ):
        add(TRIPLET, addr, dest=dest, store=True)
    add(TRIPLET, 0xB3A6, header=True, store=True)
    add({0x8000: 0x39, 0xA000: 0x3A}, 0xB1C3, dest=0xFA00)
    add(PAIR_28, 0xBC6E, dest=0xFE00)
    add(PAIR_28, 0xBD99, dest=0xFA00)
    for addr in (0xB007, 0xAF4C, 0xB7A1, 0xB030, 0xB04A, 0xB060, 0xB2D5):
        add(TRIPLET, addr, header=True)
    add({0xA000: 0x36}, 0xA188, header=True)
    add(PAIR_2A, 0xBE79, header=True)
    for addr in (0xBA0F, 0xBBA0, 0xBC0C, 0xBC23, 0xBC3A, 0xBC54):
        add(PAIR_28, addr, header=True)
    for addr in (0xA81B, 0xBF13, 0xBE56):
        add(PAIR_2E, addr, header=True)
    return out


def collect(rom):
    """First full write of each distinct plane. Later copies keep that address."""
    order = []
    info = {}
    for bank, addr, mapping, dest, header, store in jobs(rom):
        for raw, src, slot in planes_from(rom, mapping, addr, dest, header, store):
            if raw in info:
                continue
            info[raw] = {"src": src, "slot": slot, "bank": bank, "stream": addr}
            order.append(raw)
    return order, info


def assign_headers(order, info):
    groups = defaultdict(list)
    for raw in order:
        groups[info[raw]["src"]].append(raw)
    used = set()
    for src, raws in groups.items():
        raws.sort(key=lambda raw: (info[raw]["bank"], info[raw]["stream"], info[raw]["slot"]))
        info[raws[0]]["header"] = src
        used.add(src)
        for raw in raws[1:]:
            slot = info[raw]["slot"]
            if slot in used:
                raise SystemExit(f"no free header for the plane at {slot:04X}h")
            info[raw]["header"] = slot
            used.add(slot)


FIG_SCALE = 4
FIG_GAP = 4
FIG_LAB_H = 5 * 2 + 4


def rev_byte(value):
    value = ((value & 0xF0) >> 4) | ((value & 0x0F) << 4)
    value = ((value & 0xCC) >> 2) | ((value & 0x33) << 2)
    return ((value & 0xAA) >> 1) | ((value & 0x55) << 1)


def signed(value):
    return value - 256 if value >= 128 else value



def unpack_at(rom, bank, addr, size):
    """unpack (not the VRAM form): 00 ends, 01-7F repeats, 80-FF copies."""
    out = []
    while len(out) < size:
        ctrl = rom.cpu(bank, 0xA000, addr)
        addr += 1
        if ctrl == 0:
            break
        if ctrl & 0x80:
            count = ctrl & 0x7F or 256
            for _ in range(count):
                out.append(rom.cpu(bank, 0xA000, addr))
                addr += 1
        else:
            value = rom.cpu(bank, 0xA000, addr)
            addr += 1
            out.extend([value] * ctrl)
    out.extend([0] * (size - len(out)))
    return out[:size]


def store(vram, filled, addr, value):
    addr &= 0xFFFF
    vram[addr] = value
    filled.add(addr)


def blit(vram, filled, addr, data):
    for index, value in enumerate(data):
        store(vram, filled, addr + index, value)


def unpack_into(rom, mapping, addr, dest, vram, filled, header):
    """Write one generator stream. Return the address past its terminating 0."""
    cur = Cursor(rom, mapping, addr)
    vaddr = dest
    skip = False
    if header:
        page = cur.byte()
        lo = cur.byte()
        hi = cur.byte()
        vaddr = lo | (hi << 8)
        skip = bool(page & 1)
    while True:
        ctrl = cur.byte()
        if ctrl == 0:
            return cur.addr
        if ctrl == 0x80:
            page = cur.byte()
            lo = cur.byte()
            hi = cur.byte()
            vaddr = lo | (hi << 8)
            skip = bool(page & 1)
            continue
        if ctrl < 0x80:
            value = cur.byte()
            for _ in range(ctrl):
                if not skip:
                    store(vram, filled, vaddr, value)
                vaddr = (vaddr + 1) & 0xFFFF
            continue
        for _ in range(ctrl & 0x7F):
            value = cur.byte()
            if not skip:
                store(vram, filled, vaddr, value)
            vaddr = (vaddr + 1) & 0xFFFF


def sprites_flip(vram, filled, count, idx_a, idx_b):
    """Vertical flip of each 16-byte half, count planes of 20h."""
    src = 0xF800 + idx_a * 8
    dst = 0xF800 + idx_b * 8
    for _ in range(count):
        block = [vram[(src + i) & 0xFFFF] for i in range(0x20)]
        flipped = block[0:0x10][::-1] + block[0x10:0x20][::-1]
        blit(vram, filled, dst, flipped)
        src += 0x20
        dst += 0x20


def sprites_mirror(vram, filled, count, idx_a, idx_b):
    """Horizontal flip. The right half is written first, then the left."""
    src = 0xF800 + idx_a * 8
    dst = 0xF810 + idx_b * 8
    for _ in range(count):
        raw = bytes(rev_byte(vram[(src + i) & 0xFFFF]) for i in range(0x20))
        blit(vram, filled, dst, raw[:0x10])
        blit(vram, filled, dst - 0x10, raw[0x10:])
        src += 0x20
        dst += 0x20


def sprite_copies_make(rom, mapping, addr, vram, filled):
    cur = Cursor(rom, mapping, addr)
    for _ in range(32):
        kind = cur.byte()
        if kind == 0:
            return
        count = cur.byte()
        idx_a = cur.byte()
        idx_b = cur.byte()
        if count == 0 or count > 64:
            continue
        if kind == 1:
            sprites_flip(vram, filled, count, idx_a, idx_b)
        else:
            sprites_mirror(vram, filled, count, idx_a, idx_b)


def fresh():
    return bytearray(0x10000), set()


def load_stream(rom, vram, filled, mapping, addr, dest, header, walk):
    end = unpack_into(rom, mapping, addr, dest, vram, filled, header)
    if walk:
        sprite_copies_make(rom, mapping, end, vram, filled)


def preload_shots(rom, vram, filled):
    """shot_sprites_load: the bullet, the sight and the explosion, below pattern 40h."""
    for addr in (0xB007, 0xAF4C):
        load_stream(rom, vram, filled, TRIPLET, addr, 0, True, False)


def stream_ptr(rom, index):
    return rom.word(0x23, 0x6000, 0x60DB + 2 * index)


def load_index(rom, vram, filled, index, dest):
    """One sprites_by_number. Index 1Ah is sprites_pettrovich_fight in bank 3A, not the table."""
    if index == 0x1A:
        load_stream(
            rom, vram, filled, {0x8000: 0x39, 0xA000: 0x3A}, 0xB1C3, dest, False, True,
        )
        return
    load_stream(rom, vram, filled, TRIPLET, stream_ptr(rom, index), dest, False, True)


def _entry_vram(rom, first, second):
    vram, filled = fresh()
    preload_shots(rom, vram, filled)
    if first != 0x1A:
        load_index(rom, vram, filled, first, 0xFA00)
        if first == 1:
            load_stream(rom, vram, filled, TRIPLET, 0x6113, 0xFB80, False, True)
        elif first == 4:
            load_stream(rom, vram, filled, TRIPLET, 0x668F, 0xFF00, False, True)
    else:
        load_index(rom, vram, filled, first, 0xFA00)
    if second:
        load_index(rom, vram, filled, second, 0xFF80)
    return vram, filled


def _listed_pal(rom, addr):
    """colors_menu, then one palette list. Same order as map_colors_set."""
    pal = [(0, 0, 0)] * 16
    apply_colors(pal, rom, 0xB945)
    apply_colors(pal, rom, addr)
    return tuple(pal)


def play_palettes(rom):
    """Palettes map_colors_set has loaded while each graphics entry is on screen.

    zone_sprite_lists pairs a screen with an entry. A screen missing from the list
    uses entry 0 (stream 1). The value is the distinct play palettes, most
    common first. Entry 0 keeps pager 0's first list at the front, which is
    the outdoor guard. Pager 0 and a screen below 0Ah also take colors_exterior_1
    and colors_exterior_2 as the night falls; those follow the daytime lists.
    """
    counts = defaultdict(lambda: defaultdict(int))
    nights = defaultdict(list)
    exterior = tuple(palette_for(rom, 0, 0))

    def add(bucket, pal):
        if pal not in bucket:
            bucket.append(pal)

    for pager in range(0x14):
        ptr = rom.word(0x23, 0x6000, 0x6000 + 2 * pager)
        e740 = screen_colors_load(rom, pager)
        matched = set()
        while True:
            sid = rom.cpu(0x23, 0x6000, ptr)
            ptr += 1
            if sid == 0xFF:
                break
            entry = rom.cpu(0x23, 0x6000, ptr)
            ptr += 1
            matched.add(sid)
            if sid >= len(e740):
                continue
            pal = tuple(palette_for(rom, pager, e740[sid]))
            counts[entry][pal] += 1
            if pager == 0 and sid < 0x0A:
                for addr in (0xB9A4, 0xB9B7):
                    add(nights[entry], _listed_pal(rom, addr))
        for sid, which in enumerate(e740):
            if sid in matched:
                continue
            pal = tuple(palette_for(rom, pager, which))
            counts[0][pal] += 1
            if pager == 0 and sid < 0x0A:
                for addr in (0xB9A4, 0xB9B7):
                    add(nights[0], _listed_pal(rom, addr))

    by_entry = {}
    for entry in range(0x13):
        ranked = sorted(counts[entry], key=lambda pal: -counts[entry][pal])
        if entry == 0 and exterior in ranked:
            ranked = [exterior] + [pal for pal in ranked if pal != exterior]
        for pal in nights[entry]:
            if pal not in ranked:
                ranked.append(pal)
        by_entry[entry] = ranked or [exterior]
    return by_entry


def entry_generators(rom):
    """One generator per sprite_entries row, built the way actor_sprites_load builds it.

    The tag is the CPU address of the stream unpacked at FA00h, used when a
    second picture of the same kind and frame needs its own header. Entry
    12h is the first word of sprite_streams (stream 1, then stream 1Bh).
    Each generator carries the play palettes of the screens that load it.
    """
    by_entry = play_palettes(rom)
    out = []
    for entry in range(0x13):
        if entry == 0x12:
            first, second = 1, 0x1B
        else:
            first = rom.cpu(0x23, 0x6000, 0x60B7 + 2 * entry)
            second = rom.cpu(0x23, 0x6000, 0x60B8 + 2 * entry)
        tag = 0xB1C3 if first == 0x1A else stream_ptr(rom, first)
        out.append((*_entry_vram(rom, first, second), tag, by_entry[entry]))
    return out


def plane_slot(pat):
    return 0xF800 + (pat & 0xFC) * 8


def slot_ready(filled, pat):
    slot = plane_slot(pat)
    return all((slot + i) & 0xFFFF in filled for i in range(0x20))


def plane_bytes(vram, pat):
    slot = plane_slot(pat)
    return bytes(vram[(slot + i) & 0xFFFF] for i in range(0x20))


# actors_draw picture lists. The address is the first byte (the sprite count).
# The bytes run to the next label.
LIST_END = {
    0xA83C: 0xA84D, 0xA84D: 0xA852, 0xA852: 0xA8D3, 0xA8D3: 0xA90C,
    0xA90C: 0xA94D, 0xA94D: 0xA954, 0xA954: 0xA975, 0xA975: 0xA996,
    0xA996: 0xA9B7, 0xA9B7: 0xA9DC, 0xA9DC: 0xA9ED,
}
# Kinds whose picture is a person. The rest of the actors_draw lists are objects.
PEOPLE = frozenset({
    0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0C,
    0x10, 0x11,
})
OBJECTS = frozenset({0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18})
CAMERA = 0x15
# The green beret's trail: load_spawns_end puts him here, in the forest.
BERET = (0x03, 0x07, (1, 5))
# The nude man in the sauna. sauna_man_tick sends him in. The black dot is a fifth
# sprite that is not in his picture: dot_sprite puts it at Y - 1Ch and X - 0Ch plus a
# swing of 0 to 7, and leaves it out from frame 4 up. 3 and 1 are the swing at tick 8.
SAUNA_MAN = 0x0B
SAUNA_PAGER, SAUNA_SCREEN = 0x04, 0x09
DOT = (-0x0C + 3, -0x1C + 1, 0x90)
DOT_FRAMES = 4
# naval_mine_blast: frames 2 and 3, one sprite in color 7 and the other in 0Ah.
MINE = 0x13
MINE_BLAST = 2
# Zanzibar B2 screens that arm the naval mine. Pager is zone_zanzibar_b2.
MINE_PAGER = 0x06
MINE_SCREENS = (0x01, 0x02, 0x08, 0x1C, 0x1D, 0x1E, 0x1F, 0x21)
CAMERA_TAB = 0xBBA9
CAMERA_END = 0xBC53
LOOSE_SNAKE = 0xB2D5           # sprites_loose_snake
# Rooms that have actors (load_room_spawns), and the sprites room_sprites_pick gives
# them. The keys follow the sprite_entries rows. A room not named here keeps the
# sprites of the guards.
ROOM_SPAWNS = 0xB326
CHILDREN, HAMSTERS, TANK, CAMERA_SIDE = 0x100, 0x101, 0x102, 0x103
# The guards of room 2Eh keep the sprites of the Tower rear screen 17h, where its door
# is, and those have gas masks. The room fills with gas in an alarm.
MASK_ROOM = 0x2E
CHILD_ROOMS = frozenset({0x09, 0x0F, 0x10, 0x13, 0x14, 0x15, 0x26, 0x2B, 0x2F, 0x30, 0x36, 0x37})
# actor_colors reads this instead of the kind-1 list while guards_masked is set.
CELL_COLORS = 0xBA2F
# mask_sprites_load, in the order actor_sprites_load writes them over stream 1.
CELL_STREAMS = (
    (0x93E6, 0xFD00, True),
    (0x956F, 0xFA00, False),
    (0x95B0, 0xFAC0, False),
    (0x95F2, 0xFC40, True),
)
# The bosses. bosses_load copies one six-byte record per pager (boss_rec_*). Bytes 3
# and 4 are cell0 and cell1. The Running Man is gfx room 29h: screens 2 and up unpack
# sprites_running_man. Zanzibar 3F screen 6 then unpacks sprites_black_color.
BOSS_ARMS = (
    (0x03, 0xA19B),
    (0x0A, 0xA1AD),
    (0x0E, 0xA1A7),
    (0x13, 0xA1B9),
    (0x13, 0xA1CB),
    (0x12, 0xA1BF),
    (0x12, 0xA1C5),
)
RUNNING_MAN = 0x04
RUNNING_GFX = 0x29
RUNNING_STREAM = 0x7AD8
SCREEN6_STREAM = 0x6A5D
# sprites_boss_burst. boss_burst_load unpacks it to FE00h, pattern C0h, for frame 80h.
DEATH_STREAM = 0xBC6E
# The operand of the ld hl,0802h at B0DCh, the cell stored with Grey Fox. The record
# that arms him has another.
FOX_CELL = 0xB0DD
FOX_PAGER = 0x12
# Frame-index lists and pattern lists. The address is the first byte.
# The bytes run to the next label. A kind whose two lists differ in
# length keeps the shorter one.
FRAME_END = {
    0xAB4D: 0xAB55, 0xAB55: 0xAB68, 0xAB68: 0xAB6E, 0xAB6E: 0xAB77,
    0xAB77: 0xAB84, 0xAB84: 0xAB9C,
}
OFFSET_END = {
    0xABFD: 0xAC09, 0xAC09: 0xAC19, 0xAC19: 0xAC31, 0xAC31: 0xAC57,
    0xAC57: 0xAC69, 0xAC69: 0xAC81, 0xAC81: 0xACB1, 0xACB1: 0xACC3,
    0xACC3: 0xACDD,
}
# Big Boss burns from frame 14h on, and big_boss_fire_sprites_load has then unpacked
# his flames at pattern 90h. No code sets frames 10h to 13h.
BIG_BOSS = 0x0A
FIRE_FRAME = 0x14
FIRE_STREAM, FIRE_DEST = 0x858D, 0xFC80
NEVER_SHOWN = {BIG_BOSS: range(0x10, 0x14)}
# Ultrabox has no record. ultrabox_begin puts four of them in the elevator.
ULTRABOX = 0x0B
ULTRABOX_STREAM = 0x8773
ELEVATOR_COLORS = 0xBBF2
REC_BASE = 0xAB9F
REC_LAST = 0x12
HIGH_FRAME = 0x80


def gfx_entry_for(rom, pager, screen):
    """actor_sprites_load. A screen missing from zone_sprite_lists uses entry 0."""
    ptr = rom.word(0x23, 0x6000, 0x6000 + 2 * pager)
    while True:
        sid = rom.cpu(0x23, 0x6000, ptr)
        ptr += 1
        if sid == 0xFF:
            return 0
        entry = rom.cpu(0x23, 0x6000, ptr)
        ptr += 1
        if sid == screen:
            return entry


def stream_index(rom, entry):
    """Low byte of the sprite_entries word. A missing screen is stream 1."""
    if entry == 0x12:
        return 1
    return rom.cpu(0x23, 0x6000, 0x60B7 + 2 * entry)


def cell_patterns(pager, column, stream):
    """actor_sprites_load calls mask_sprites_load on these screens and sets guards_masked."""
    if stream != 1:
        return False
    if pager == 3:
        return True
    return pager == 0x0A and column >= 4


def spawn_contexts(rom):
    """(entry, palette, mask, frames) contexts spawns_refill shows this kind with.

    spawn_lists is one word per pager. Byte 3 of each record is the
    cell, and load_grid turns that cell into the screen. mask is set when
    that screen runs mask_sprites_load. The last item of a context is the frames
    to show, and () is all of them. The green beret and the man in the sauna
    have no record and are added here.
    """
    found = defaultdict(set)
    for pager in range(0x14):
        cells, _count = load_grid(rom, pager)
        e740 = screen_colors_load(rom, pager)
        ptr = rom.w38(0xB086 + 2 * pager)
        while True:
            kind = rom.b38(ptr)
            if kind == 0xFF:
                break
            cell = rom.b38(ptr + 3)
            ptr += 5
            column = cell >> 4
            screen = cells.get((column, cell & 0x0F))
            if screen is None or screen >= len(e740):
                continue
            entry = gfx_entry_for(rom, pager, screen)
            pal = tuple(palette_for(rom, pager, e740[screen]))
            mask = cell_patterns(pager, column, stream_index(rom, entry))
            found[kind & 0x7F].add((entry, pal, mask, ()))
    kind, pager, cell = BERET
    add_screen(found, rom, kind, pager, load_grid(rom, pager)[0].get(cell), cell[0],
               screen_colors_load(rom, pager))
    add_screen(found, rom, SAUNA_MAN, SAUNA_PAGER, SAUNA_SCREEN, 0,
               screen_colors_load(rom, SAUNA_PAGER))
    return found


def picture(rom, kind):
    """Frames and per-sprite colour streams for one actors_draw kind.

    A frame is (dx, dy, pattern) per sprite, in the order actor_sprite_put writes
    them. The colour list is one 16-byte unpack per sprite.
    """
    addr = rom.w38(0xA808 + 2 * kind)
    end = LIST_END.get(addr)
    if end is None:
        return None
    count = rom.b38(addr)
    stride = count * 2
    body = end - (addr + 1)
    if count == 0 or body % stride:
        raise SystemExit(f"kind {kind:02X} picture at {addr:04X}h does not divide")
    # actor_colors_load pages bank 08 before actor_colors reads this table.
    base = rom.word(0x08, 0xA000, 0xB9FB + 2 * kind)
    if not 0xA000 <= base < 0xC000:
        return None
    colors = []
    for i in range(count):
        stream = rom.word(0x08, 0xA000, base + 2 * i)
        if not 0xA000 <= stream < 0xC000:
            return None
        colors.append(unpack_at(rom, 0x08, stream, 16))
    frames = []
    pos = addr + 1
    for _frame in range(body // stride):
        sprites = []
        for _slot in range(count):
            index = rom.b38(pos)
            pat = rom.b38(pos + 1)
            pos += 2
            off = 0xA7EE + 2 * index
            sprites.append((signed(rom.b38(off + 1)), signed(rom.b38(off)), pat))
        if kind == SAUNA_MAN and _frame < DOT_FRAMES:
            sprites.append(DOT)
        frames.append(sprites)
    if kind == SAUNA_MAN:
        colors.append(unpack_at(rom, 0x08, rom.word(0x08, 0xA000, base + 2 * count), 16))
    return frames, colors


def render_pose(vram, filled, sprites, colors, pal):
    """One frame the way actor_sprite_put places it. No reseating.

    Sprites are painted from the last slot backward, so an earlier slot
    stays on top. A later slot whose colour byte has CC set ORs onto the
    line under it. EC moves that line 32 pixels left. Index 0 stays off.
    """
    parts = []
    for (dx, dy, pat), cols in zip(sprites, colors):
        if not slot_ready(filled, pat):
            return None
        raw = plane_bytes(vram, pat)
        if not any(raw):
            continue
        parts.append((dx, dy, raw, cols))
    if not parts:
        return None
    decoded = []
    for dx, dy, raw, cols in parts:
        rows = []
        for y in range(16):
            bits = []
            for half in (raw[y], raw[16 + y]):
                for bit in range(8):
                    bits.append(bool(half & (0x80 >> bit)))
            rows.append((
                bits, cols[y] & 0x0F, bool(cols[y] & 0x40), bool(cols[y] & 0x80),
            ))
        decoded.append((dx, dy, rows))
    min_x = min_y = 10**9
    max_x = max_y = -10**9
    for dx, dy, rows in decoded:
        for row, (_bits, _ink, _cc, ec) in enumerate(rows):
            x0 = dx - (32 if ec else 0)
            min_x = min(min_x, x0)
            max_x = max(max_x, x0 + 16)
            min_y = min(min_y, dy + row)
            max_y = max(max_y, dy + row + 1)
    width = max_x - min_x
    height = max_y - min_y
    index = [0] * (width * height)
    for n in range(len(decoded) - 1, -1, -1):
        dx, dy, rows = decoded[n]
        for row, (bits, ink, _cc, ec) in enumerate(rows):
            if ink == 0:
                continue
            py = dy + row - min_y
            x0 = dx - (32 if ec else 0) - min_x
            base = py * width
            for col, on in enumerate(bits):
                if on:
                    index[base + x0 + col] = ink
            for later in range(n + 1, len(decoded)):
                ldx, ldy, lrows = decoded[later]
                lrow = dy + row - ldy
                if not 0 <= lrow < 16:
                    continue
                lbits, link, lcc, lec = lrows[lrow]
                if not lcc:
                    break
                if link == 0:
                    continue
                lx0 = ldx - (32 if lec else 0) - min_x
                for col, on in enumerate(lbits):
                    if on:
                        index[base + lx0 + col] |= link
    rgb = bytearray()
    opaque = False
    for value in index:
        if value == 0:
            rgb += bytes(PAPER)
        else:
            rgb += bytes(pal[value])
            opaque = True
    if not opaque:
        return None
    return width, height, bytes(rgb)


def entry_map(rom):
    """sprite_entries row -> (vram, filled, tag, palettes). The rooms' sprites follow
    under their own keys."""
    gens = entry_generators(rom)
    out = {entry: gens[entry] for entry in range(0x13)}
    for key, addr, dest in (
        (CHILDREN, stream_ptr(rom, 3), 0xFA00),
        (HAMSTERS, stream_ptr(rom, 4), 0xFA00),
        (TANK, stream_ptr(rom, 5), 0xFA00),
        (CAMERA_SIDE, 0x64DB, 0xFF80),
    ):
        vram, filled = fresh()
        preload_shots(rom, vram, filled)
        load_stream(rom, vram, filled, TRIPLET, addr, dest, False, True)
        out[key] = (vram, filled, addr, [])
    return out


def room_sprites(gid, screen):
    """room_sprites_pick, for the rooms that have actors."""
    if gid == 0x29:
        return CHILDREN if screen < 2 else None
    if gid in CHILD_ROOMS:
        return CHILDREN
    return {0x2D: TANK, 0x31: CAMERA_SIDE, 0x39: HAMSTERS}.get(gid, 0)


def room_contexts(rom, found):
    """The actors of the rooms, with the room's sprites and palette."""
    addr = ROOM_SPAWNS
    while True:
        gid = rom.b38(addr)
        if gid == 0xFF:
            return
        ptr = rom.w38(addr + 1)
        addr += 3
        cells, _count = load_list(rom, rom.word(0x1E, 0xA000, ROOM_GRIDS + 2 * (gid - 1)))
        while rom.b38(ptr) != 0xFF:
            kind = rom.b38(ptr) & 0x7F
            cell = rom.b38(ptr + 3)
            ptr += 5
            if cell:
                screens = {cells[(cell >> 4, cell & 0x0F)]}
            else:
                screens = {0}
            for screen in screens:
                entry = room_sprites(gid, screen)
                frames = (2, 3) if kind == CAMERA else ()
                if entry is not None:
                    pal = tuple(palette_for_room(rom, gid, screen))
                    found[kind].add((entry, pal, gid == MASK_ROOM, frames))


def add_screen(found, rom, kind, pager, screen, column, e740, frames=()):
    if screen is None or screen >= len(e740):
        return
    entry = gfx_entry_for(rom, pager, screen)
    found[kind].add((
        entry,
        tuple(palette_for(rom, pager, e740[screen])),
        cell_patterns(pager, column, stream_index(rom, entry)),
        frames,
    ))


def camera_contexts(rom, found, unused=False):
    """The screens at both ends of each camera's track.

    camera_tracks has one list for several zones. A zone has the cameras its spawn
    records name, and the low 6 bits of the last byte are the track. A track is ten
    bytes: Y, X and cell of the two ends, the move, and the frame, which is the way the
    camera looks: 0 up, 1 down, 2 left, 3 right. The sprites that look up and down are
    only loaded where a camera looks down, so a screen shows one pair or the other.
    None looks up. unused asks for that frame alone.
    """
    for pager in range(0x14):
        cells, _count = load_grid(rom, pager)
        e740 = screen_colors_load(rom, pager)
        tracks = rom.word(0x08, 0xA000, CAMERA_TAB + 2 * pager)
        ptr = rom.w38(0xB086 + 2 * pager)
        while rom.b38(ptr) != 0xFF:
            kind, track = rom.b38(ptr) & 0x7F, rom.b38(ptr + 4) & 0x3F
            ptr += 5
            if kind != CAMERA:
                continue
            addr = tracks + 10 * track
            if not 0xA000 <= addr < CAMERA_END:
                raise SystemExit(f"zone {pager:02X} camera track {track} is past the last track")
            frames = (1,) if rom.cpu(0x08, 0xA000, addr + 9) < 2 else (2, 3)
            if unused:
                if frames != (1,):
                    continue
                frames = (0,)
            for off in (2, 6):
                column = rom.cpu(0x08, 0xA000, addr + off)
                row = rom.cpu(0x08, 0xA000, addr + off + 1)
                add_screen(found, rom, CAMERA, pager, cells.get((column, row)), column, e740, frames)


def mine_contexts(rom, found):
    e740 = screen_colors_load(rom, MINE_PAGER)
    for screen in MINE_SCREENS:
        add_screen(found, rom, 0x13, MINE_PAGER, screen, 0, e740)


def bag_contexts(rom, gens, found):
    """The trash bag is kind 18h. It is not in spawns_refill.

    Keep an entry whose E8h and ECh planes are still the bag stream 6113
    wrote, and use that entry's first play palette.
    """
    ref = planes_from(rom, TRIPLET, 0x6113, 0xFB80, False)
    by_slot = {slot: raw for raw, _src, slot in ref}
    bag = (by_slot.get(plane_slot(0xE8)), by_slot.get(plane_slot(0xEC)))
    mark = by_slot.get(plane_slot(0xE0))
    if not all(bag) or mark is None:
        raise SystemExit("stream 6113 did not leave the question mark and the trash bag")
    for entry, (vram, filled, _tag, pals) in gens.items():
        if not pals:
            continue
        if not all(slot_ready(filled, pat) for pat in (0xE8, 0xEC)):
            continue
        got = (plane_bytes(vram, 0xE8), plane_bytes(vram, 0xEC))
        if got == bag:
            found[0x18].add((entry, pals[0], False, ()))
            break
    return mark


def cell_colors(rom, count):
    """The four streams of guard_colors_masked. Kind 1 uses them while guards_masked is set."""
    colors = []
    for index in range(count):
        stream = rom.word(0x08, 0xA000, CELL_COLORS + 2 * index)
        if not 0xA000 <= stream < 0xC000:
            raise SystemExit(f"BA2Fh stream {index} is not in bank 08")
        colors.append(unpack_at(rom, 0x08, stream, 16))
    return colors


def with_cell_patterns(rom, vram, filled):
    """Stream 1, then the four mask_sprites_load writes."""
    out = bytearray(vram)
    touched = set(filled)
    for addr, dest, walk in CELL_STREAMS:
        load_stream(rom, out, touched, TRIPLET, addr, dest, False, walk)
    return out, touched


def pose_rows(rom, kinds, contexts, gens):
    """One row per kind and context. Columns are frames, in order."""
    rows = []
    missing = []
    masked = {}
    for kind in sorted(kinds):
        pic = picture(rom, kind)
        if pic is None:
            missing.append(f"{kind:02X} has no picture list")
            continue
        frames, colors = pic
        pairs = sorted(contexts.get(kind, ()))
        if not pairs:
            missing.append(f"{kind:02X} is not shown on a screen")
            continue
        seen = set()
        for entry, pal, mask, only in pairs:
            if entry not in gens:
                missing.append(f"{kind:02X} entry {entry:02X} has no generator")
                continue
            vram, filled, _tag, _pals = gens[entry]
            use_colors = colors
            if mask:
                if entry not in masked:
                    masked[entry] = with_cell_patterns(rom, vram, filled)
                vram, filled = masked[entry]
                if kind == 1:
                    use_colors = cell_colors(rom, len(colors))
            row = []
            for frame, sprites in enumerate(frames):
                if only and frame not in only:
                    continue
                frame_colors = use_colors
                if kind == MINE and frame >= MINE_BLAST:
                    frame_colors = [[0x07] * 16, [0x0A] * 16]
                if kind == SAUNA_MAN:
                    # sat_rev sends the pairs in reverse here, so the dot is in front.
                    order = [4, 2, 3, 0, 1] if len(sprites) > 4 else [2, 3, 0, 1]
                    sprites = [sprites[i] for i in order]
                    frame_colors = [frame_colors[i] for i in order]
                image = render_pose(vram, filled, sprites, frame_colors, pal)
                if image is None:
                    continue
                width, height, rgb = image
                row.append((f"{kind:02X}{frame:02X}", rgb, width, height))
            if not row:
                missing.append(f"{kind:02X} entry {entry:02X} has no complete frame")
                continue
            token = tuple(cell[1] for cell in row)
            if token in seen:
                continue
            seen.add(token)
            rows.append(row)
    return rows, missing


def pair_hidden(byte):
    """boss_attr_put hides a pair when doubling the placement byte is zero."""
    return ((byte << 1) & 0xFF) == 0


def fr_stream(rom, kind, frame):
    """boss_colors' stream for this kind and frame. The hit flash is left out.

    Big Boss burns from frame 14h on, in the first color of sprite_colors_flames.
    The other timer steps are the flicker.
    """
    if frame >= 0x82:
        return 0xAE2C
    if frame >= HIGH_FRAME:
        return 0xAE23
    stream = rom.w38(0xACE1 + 2 * kind)
    if kind == 0x03 and frame == 0x12:
        stream = 0xAD89
    elif kind == 0x04 and frame >= 0x08:
        stream = 0xAD6C
    elif kind == 0x0A and frame >= 0x14:
        stream = rom.w38(0xADE2)
    if not 0xA000 <= stream < 0xC000:
        return None
    return stream


def fr_colors(rom, kind, frame):
    """Four 16-byte colour rows, in the order boss_attr_put writes the sprites."""
    stream = fr_stream(rom, kind, frame)
    if stream is None:
        return None
    raw = unpack_at(rom, 0x38, stream, 64)
    if kind == 0x07 and frame == 0x08:
        for index in range(8):
            raw[0x08 + index] = 0
        for index in range(0x28):
            raw[0x18 + index] = 0
    return [raw[index * 16:(index + 1) * 16] for index in range(4)]


def boss_pose(rom, kind, frame, rec, patterns):
    """One boss_attr_put frame. patterns is the two bases; each is also drawn at +4."""
    colors = fr_colors(rom, kind, frame)
    if colors is None or rec > REC_LAST:
        return None
    place = [rom.b38(REC_BASE + 4 * rec + index) for index in range(4)]
    sprites = []
    used = []
    for slot, (sat_attr_byte, x_byte, base) in enumerate((
        (place[0], place[1], patterns[0]),
        (place[2], place[3], patterns[1]),
    )):
        if pair_hidden(sat_attr_byte):
            continue
        origin = (signed(x_byte), signed(sat_attr_byte))
        for pat in (base, (base + 4) & 0xFF):
            sprites.append((origin[0], origin[1], pat))
            used.append(colors[slot * 2 + (pat != base)])
    if not sprites:
        return None
    return sprites, used


def boss_frames(rom, kind, unused=False):
    """Low frames both lists contain, then the explosion except for Pettrovich.
    unused asks for the frames of NEVER_SHOWN alone."""
    frame_ptr = rom.w38(0xAB35 + 2 * kind)
    off_ptr = rom.w38(0xABE5 + 2 * kind)
    frame_end = FRAME_END.get(frame_ptr)
    off_end = OFFSET_END.get(off_ptr)
    if frame_end is None or off_end is None:
        return None
    indexes = [rom.b38(frame_ptr + i) for i in range(frame_end - frame_ptr)]
    raw = [rom.b38(off_ptr + i) for i in range(off_end - off_ptr)]
    if len(raw) % 2:
        raise SystemExit(f"kind {kind:02X} pattern list is an odd length")
    pairs = list(zip(raw[0::2], raw[1::2]))
    frames = []
    for frame, (rec, patterns) in enumerate(zip(indexes, pairs)):
        if (frame in NEVER_SHOWN.get(kind, ())) != unused:
            continue
        pose = boss_pose(rom, kind, frame, rec, patterns)
        frames.append((frame, pose))
    if kind != 0x08 and not unused:
        for step in range(3):
            patterns = (rom.b38(0xACDD + 2 * step), rom.b38(0xACDE + 2 * step))
            pose = boss_pose(rom, kind, HIGH_FRAME + step, rom.b38(0xAB9C + step), patterns)
            frames.append((HIGH_FRAME + step, pose))
    return frames


def placed_context(rom, pager, column, row):
    """The screen this cell shows, and the palette actor_sprites_load would use."""
    cells, _count = load_grid(rom, pager)
    screen = cells.get((column, row))
    if screen is None:
        return None
    e740 = screen_colors_load(rom, pager)
    if screen >= len(e740):
        return None
    entry = gfx_entry_for(rom, pager, screen)
    mask = cell_patterns(pager, column, stream_index(rom, entry))
    screen6 = pager == 3 and screen == 6
    pal = tuple(palette_for(rom, pager, e740[screen]))
    return entry, pal, mask, screen6


def boss_context(rom, pager, addr):
    """The screen boss_put's cell shows this boss on."""
    return placed_context(rom, pager, rom.b38(addr + 3), rom.b38(addr + 4))


def fox_context(rom):
    """Prison B3 screen 2. The Metal Gear room's pattern slots are props."""
    column = rom.cpu(0x0E, 0xA000, FOX_CELL)
    row = rom.cpu(0x0E, 0xA000, FOX_CELL + 1)
    return placed_context(rom, FOX_PAGER, column, row)


def boss_vram(rom, gens, entry, mask, screen6, cache):
    key = (entry, mask, screen6)
    if key in cache:
        return cache[key]
    vram, filled, _tag, _pals = gens[entry]
    if not mask and not screen6:
        cache[key] = (vram, filled)
        return vram, filled
    if mask:
        out, touched = with_cell_patterns(rom, vram, filled)
    else:
        out, touched = bytearray(vram), set(filled)
    if screen6:
        load_stream(rom, out, touched, TRIPLET, SCREEN6_STREAM, 0xFA00, False, True)
    cache[key] = (out, touched)
    return out, touched


def with_death_patterns(rom, vram, filled):
    """The explosion boss_burst_load unpacks for frames 80h to 82h."""
    out, touched = bytearray(vram), set(filled)
    load_stream(rom, out, touched, PAIR_28, DEATH_STREAM, 0xFE00, False, False)
    return out, touched


def running_vram(rom):
    """gfx room 29h, screen 2 and up. Only what sprites_running_man writes is ready."""
    vram, filled = fresh()
    load_stream(rom, vram, filled, TRIPLET, RUNNING_STREAM, 0xFA00, False, True)
    return vram, filled


def ultrabox_vram(rom):
    vram, filled = fresh()
    preload_shots(rom, vram, filled)
    load_stream(rom, vram, filled, TRIPLET, ULTRABOX_STREAM, 0xFA00, False, True)
    return vram, filled


def boss_rows(rom, gens):
    """One row per boss. Columns are the frames his two lists both name."""
    rows = []
    missing = []
    cache = {}
    for pager, addr in BOSS_ARMS:
        kind = rom.b38(addr)
        frames = boss_frames(rom, kind)
        if frames is None:
            missing.append(f"{kind:02X} has no boss_attr_put list")
            continue
        if kind == 0x09:
            found = fox_context(rom)
        else:
            found = boss_context(rom, pager, addr)
        if found is None:
            missing.append(f"{kind:02X} is not on a screen")
            continue
        entry, pal, mask, screen6 = found
        if entry not in gens:
            missing.append(f"{kind:02X} entry {entry:02X} has no generator")
            continue
        vram, filled = boss_vram(rom, gens, entry, mask, screen6, cache)
        row, skipped = paint_boss(
            rom, vram, filled, with_death_patterns(rom, vram, filled), kind, frames, pal,
        )
        if not row:
            missing.append(f"{kind:02X} entry {entry:02X} has no complete frame")
            continue
        rows.append(row)
        missing.extend(skipped)
    frames = boss_frames(rom, RUNNING_MAN)
    room = running_vram(rom)
    row, skipped = paint_boss(
        rom, room[0], room[1], with_death_patterns(rom, room[0], room[1]),
        RUNNING_MAN, frames, tuple(palette_for_room(rom, RUNNING_GFX, 5)),
    )
    if row:
        rows.append(row)
        missing.extend(skipped)
    else:
        missing.append("04 room 29h has no complete frame")
    box = ultrabox_vram(rom)
    row, skipped = paint_boss(
        rom, box[0], box[1], with_death_patterns(rom, box[0], box[1]),
        ULTRABOX, boss_frames(rom, ULTRABOX), _listed_pal(rom, ELEVATOR_COLORS),
    )
    rows.append(row)
    missing.extend(skipped)
    rows.sort(key=lambda row: row[0][0])
    return rows, missing


def paint_boss(rom, vram, filled, death, kind, frames, pal):
    row = []
    skipped = []
    death_vram, death_filled = death
    fire = None
    if kind == BIG_BOSS:
        fire = bytearray(vram), set(filled)
        load_stream(rom, *fire, TRIPLET, FIRE_STREAM, FIRE_DEST, False, True)
    for frame, pose in frames:
        if pose is None:
            skipped.append(f"{kind:02X}{frame:02X} has no record")
            continue
        sprites, colors = pose
        use_vram, use_filled = vram, filled
        if frame >= HIGH_FRAME:
            use_vram, use_filled = death_vram, death_filled
        elif fire and frame >= FIRE_FRAME:
            use_vram, use_filled = fire
        image = render_pose(use_vram, use_filled, sprites, colors, pal)
        if image is None:
            skipped.append(f"{kind:02X}{frame:02X} is not in this screen's patterns")
            continue
        width, height, rgb = image
        row.append((f"{kind:02X}{frame:02X}", rgb, width, height))
    return row, skipped


def big_boss_unused(rom, gens):
    """The frames of Big Boss nothing gives, with the sprites he fights with."""
    pager, addr = next(arm for arm in BOSS_ARMS if rom.b38(arm[1]) == BIG_BOSS)
    entry, pal, mask, screen6 = boss_context(rom, pager, addr)
    vram, filled = boss_vram(rom, gens, entry, mask, screen6, {})
    row, _skipped = paint_boss(rom, vram, filled, (vram, filled), BIG_BOSS,
                               boss_frames(rom, BIG_BOSS, True), pal)
    return row


def camera_unused(rom, gens):
    """The camera that looks up."""
    contexts = defaultdict(set)
    camera_contexts(rom, contexts, True)
    rows, _missing = pose_rows(rom, {CAMERA}, contexts, gens)
    return rows[0]


def loose_snake_row(rom):
    """The snake out of its egg, crawling over the equipment menu: two sprites, the
    second OR'ed on. Two frames for the way right, and the same mirrored for the way
    back (loose_snake_sprites_load, loose_snake_sprite, loose_snake_colors)."""
    vram, filled = fresh()
    unpack_into(rom, TRIPLET, LOOSE_SNAKE, 0, vram, filled, True)
    sprites_mirror(vram, filled, 4, 0, 0x10)
    pal = [(0, 0, 0)] * 16
    apply_colors(pal, rom, 0xB945)
    row = []
    for frame in range(4):
        sprites = [(0, 0, 8 * frame), (0, 0, 8 * frame + 4)]
        width, height, rgb = render_pose(vram, filled, sprites, [[0x0D] * 16, [0x4E] * 16], pal)
        row.append((f"{LOOSE_SNAKE:04X} {frame}", rgb, width, height))
    return row


def question_row(gens, mark):
    """The question mark is one sprite, pattern E0h, white on every line."""
    colors = [0x07] * 16
    for entry, (vram, filled, _tag, pals) in gens.items():
        if not pals or not slot_ready(filled, 0xE0):
            continue
        if plane_bytes(vram, 0xE0) != mark:
            continue
        image = render_pose(vram, filled, [(0, 0, 0xE0)], [colors], pals[0])
        if image is None:
            continue
        width, height, rgb = image
        return [("E000", rgb, width, height)]
    raise SystemExit("no generator still holds the question mark")


def rows_sheet(path, rows, scale=FIG_SCALE):
    if not rows:
        raise SystemExit(f"no sprites for {path}")
    gap = FIG_GAP
    widths = []
    heights = []
    for row in rows:
        widths.append(gap + sum(cell[2] * scale + gap for cell in row))
        heights.append(FIG_LAB_H + max(cell[3] for cell in row) * scale)
    sheet_w = max(widths)
    sheet_h = gap + sum(height + gap for height in heights)
    buf = bytearray(SHEET_BG * (sheet_w * sheet_h))
    y = gap
    for row, row_h in zip(rows, heights):
        x = gap
        for label, rgb, width, height in row:
            draw_text(buf, sheet_w, x + 2, y + 2, label, 2, LABEL_RGB)
            for py in range(height):
                src = rgb[py * width * 3:(py + 1) * width * 3]
                line = bytearray()
                for px in range(width):
                    line += src[px * 3:px * 3 + 3] * scale
                for sy in range(scale):
                    dst = ((y + FIG_LAB_H + py * scale + sy) * sheet_w + x) * 3
                    buf[dst:dst + width * scale * 3] = line
            x += width * scale + gap
        y += row_h + gap
    write_rgb(path, sheet_w, sheet_h, bytes(buf))
    return sheet_w, sheet_h


def sprite_rgb(raw, ink):
    rgb = bytearray()
    for y in range(16):
        for half in (raw[y], raw[16 + y]):
            for bit in range(8):
                rgb += bytes(ink if half & (0x80 >> bit) else PAPER)
    return bytes(rgb)


# sprites_figure_store, unpacked on the high page. One pose is one scanline.
SNAKE_STREAM = 0x9638
SNAKE_PAIR = {0x8000: 0x24, 0xA000: 0x25}
# Bank 3Fh. snake_ids_walking goes by op_id. snake_colors_a and _b are the streams.
SNAKE_OPS = 0xB1CC
SNAKE_COLOR_A = 0xB282
SNAKE_COLOR_B = 0xB620
SNAKE_HELD = 0xB25A
SNAKE_PUNCH = 0xB26A
SNAKE_ARM_BACK = 0xB272
SNAKE_SMOKE = 0xB27A
SNAKE_BUCKET = 0xB242
SNAKE_LANDING = 0xB1D8
# snake_sprites: two CC pairs, the lower pair 16 pixels down.
SNAKE_TALL = ((0, 0, 0), (0, 0, 4), (0, 16, 8), (0, 16, 0x0C))
# snake_sprites_crawl when dir is 3 or 4: the second pair is 16 pixels to the right.
SNAKE_WIDE = ((0, 0, 0), (0, 0, 4), (16, 0, 8), (16, 0, 0x0C))


def snake_sheet(rom):
    """The high page after sprites_figure_store. Address is the scanline times 128."""
    vram = bytearray(0x20000)
    cur = Cursor(rom, SNAKE_PAIR, SNAKE_STREAM)
    vaddr = 0xE280
    page = 1
    while True:
        ctrl = cur.byte()
        if ctrl == 0:
            # figure_store_load copies the right half of lines D6h to DBh, the legs of
            # Snake as he walks left and right, to E2h: the same poses with a gun.
            for line in range(6):
                src = (0x3D6 + line) * 128 + 64
                dst = (0x3E2 + line) * 128 + 64
                vram[dst:dst + 64] = vram[src:src + 64]
            return vram
        if ctrl == 0x80:
            page = cur.byte() & 1
            vaddr = cur.byte() | (cur.byte() << 8)
            continue
        count = ctrl if ctrl < 0x80 else ctrl & 0x7F
        values = [cur.byte() for _ in range(count)] if ctrl >= 0x80 else [cur.byte()] * ctrl
        for value in values:
            vram[(page << 16) | vaddr] = value
            vaddr = (vaddr + 1) & 0xFFFF


def snake_word(rom, addr):
    return rom.cpu(0x3F, 0xA000, addr) | (rom.cpu(0x3F, 0xA000, addr + 1) << 8)


def snake_byte(rom, addr):
    return rom.cpu(0x3F, 0xA000, addr)


def snake_colors(rom, index_a, index_b, table_a=SNAKE_COLOR_A):
    cols = []
    for table, index in ((table_a, index_a), (SNAKE_COLOR_B, index_b)):
        raw = bytes(unpack_at(rom, 0x3F, snake_word(rom, table + 2 * index), 32))
        cols.append(list(raw[:16]))
        cols.append(list(raw[16:]))
    return cols


def snake_image(vram, halves, colors, pal, sprites):
    """halves is where each pair of planes is: a line of page 3, and byte 0 or 64 of it."""
    fv, ff = fresh()
    for number, (line, off) in enumerate(halves):
        base = (0x300 + line) * 128 + off
        for index in range(64):
            slot = 0xF800 + number * 64 + index
            fv[slot] = vram[base + index]
            ff.add(slot)
    return render_pose(fv, ff, sprites, colors, pal)


def snake_groups(rom):
    """The poses, a row each: (label, halves, colors, sprites). The label's first byte is
    the row.

    A standing pose is four directions and the three steps step_pat stores
    (0, 1, 2). Crouch, the inch, and the punch are the pose_id values those
    handlers store. The span clears hold, so op 2 takes its own lines, and
    snake_sprites_crawl lays the left and right facings out in a row.
    """
    groups = []

    def pair(table, index):
        return snake_byte(rom, table + 2 * index), snake_byte(rom, table + 2 * index + 1)

    def row(poses):
        tag = len(groups)
        groups.append([(f"{tag:02X}{n:02X}", *pose) for n, pose in enumerate(poses)])

    def whole(line):
        return (line, 0), (line, 64)

    def ways():
        return ((way, step) for way in range(4) for step in range(3))

    def standing(op, base, wide):
        ids = snake_word(rom, SNAKE_OPS + 2 * op)
        row([(
            whole(base + way * 3 + step),
            snake_colors(rom, *pair(ids, way * 3 + step)),
            SNAKE_WIDE if wide and way >= 2 else SNAKE_TALL,
        ) for way, step in ways()])

    standing(0, 0xD0, False)
    standing(1, 0xDC, False)
    # Crouched (pose_id 5 to 8), kneeling (0Dh to 10h), and the punch (9 to 0Ch).
    row([(whole(0xF4 + n), snake_colors(rom, *pair(SNAKE_HELD, n)), SNAKE_TALL) for n in range(4)])
    row([(whole(0xCC + n), snake_colors(rom, *pair(SNAKE_HELD, 4 + n)), SNAKE_TALL) for n in range(4)])
    row([(whole(0xF8 + n), snake_colors(rom, *pair(SNAKE_PUNCH, n)), SNAKE_TALL) for n in range(4)])
    standing(2, 0xE8, True)
    # A throw starts with the arm back. The rest of it is the punch.
    row([(
        ((0xFC + way // 2, 64 * (way & 1)), (0xF8 + way, 64)),
        snake_colors(rom, *pair(SNAKE_ARM_BACK, way)), SNAKE_TALL,
    ) for way in range(4)])
    # He lights a cigarette, on the legs of the middle step.
    row([(
        ((0xFE + way // 2, 64 * (way & 1)), (0xD0 + way * 3 + 1, 64)),
        snake_colors(rom, *pair(SNAKE_SMOKE, way)), SNAKE_TALL,
    ) for way in range(4)])
    # Under the bucket: standing still, then walking.
    poses = []
    for step in range(2):
        cols = snake_colors(rom, *pair(SNAKE_BUCKET, step))
        poses.append((((0xC8, 64 * step),), cols[:2], SNAKE_TALL[:2]))
    for way, step in ways():
        cols = snake_colors(rom, *pair(SNAKE_BUCKET, way * 3 + step))
        dy = 2 if step == 1 else 3
        for col in cols[2:]:
            col[:dy] = [0] * dy
        poses.append((
            ((0xC8, 64 * (step == 1)), (0xD0 + way * 3 + step, 64)), cols,
            ((1, dy, 0), (1, dy, 4), (0, 16, 8), (0, 16, 0x0C)),
        ))
    row(poses)
    # The cardboard box.
    row([(whole(0xC9), [[c] * 16 for c in (0x0B, 0x4C, 0x03, 0x4C)], SNAKE_TALL)])
    # He climbs ashore, by landing_pic.
    row([(
        ((0xC5 + n // 2, 64 * (n & 1)), (0xC7, 64)),
        snake_colors(rom, *pair(SNAKE_LANDING, n), SNAKE_COLOR_B), SNAKE_TALL,
    ) for n in range(5)])
    # Waist deep, by dir, with the two pictures of the ring by turns.
    row([(
        ((0xD0 + way * 3 + 1, 0), (0xCA, 32 * ring)),
        snake_colors(rom, *pair(snake_word(rom, SNAKE_OPS), way * 3 + 1))[:2] + [[7] * 16],
        SNAKE_TALL[:3],
    ) for way in range(4) for ring in range(2)])
    # Under water.
    row([(((0xCA + n, 64 * (1 - n)),), [[7] * 16, [0x0F] * 16], SNAKE_TALL[:2]) for n in range(2)])
    return groups


def snake_palettes(rom, groups):
    """Room palettes, common first. Only the indexes these poses name matter."""
    used = {value & 0x0F for frames in groups for _l, _h, cols, _s in frames for col in cols for value in col}
    used.discard(0)
    counts = {}
    for pager in range(0x14):
        for which in set(screen_colors_load(rom, pager)):
            pal = tuple(palette_for(rom, pager, which))
            key = tuple(pal[index] for index in sorted(used))
            counts.setdefault(key, [0, pal])
            counts[key][0] += 1
    ranked = sorted(counts.values(), key=lambda item: -item[0])
    return [pal for _count, pal in ranked]


def snake_rows(rom):
    vram = snake_sheet(rom)
    groups = snake_groups(rom)
    pal = snake_palettes(rom, groups)[0]
    rows = []
    for frames in groups:
        row = []
        for label, halves, colors, sprites in frames:
            image = snake_image(vram, halves, colors, pal, sprites)
            if image is None:
                raise SystemExit(f"snake pose {label} has no pixels")
            width, height, rgb = image
            row.append((label, rgb, width, height))
        rows.append(row)
    return rows


def main():
    rom = Rom(ROM_PATH)
    pal = [(0, 0, 0)] * 16
    apply_colors(pal, rom, 0xB945)
    ink = pal[7]
    order, info = collect(rom)
    assign_headers(order, info)
    order.sort(key=lambda raw: (info[raw]["bank"], info[raw]["stream"], info[raw]["src"]))
    cells = [(f"{info[raw]['header']:04X}", sprite_rgb(raw, ink)) for raw in order]
    os.makedirs(SPRITE_DIR, exist_ok=True)
    path = os.path.join(SPRITE_DIR, "patterns.png")
    width, height = sheet(path, cells, 16, SCALE, COLS)
    vram_headers = sum(1 for raw in order if info[raw]["header"] >= 0xF800)
    print(f"{os.path.relpath(path, ROOT)}  {width}x{height}  {len(cells)} planes")
    if vram_headers:
        print(f"{vram_headers} planes share a CPU address with another bank; those use the VRAM slot")
    gens = entry_map(rom)
    contexts = spawn_contexts(rom)
    camera_contexts(rom, contexts)
    mine_contexts(rom, contexts)
    room_contexts(rom, contexts)
    mark = bag_contexts(rom, gens, contexts)
    people, missed_people = pose_rows(rom, PEOPLE, contexts, gens)
    objects, missed_objects = pose_rows(rom, OBJECTS, contexts, gens)
    objects.append(question_row(gens, mark))
    objects.append(loose_snake_row(rom))
    bosses, missed_bosses = boss_rows(rom, gens)
    snake = snake_rows(rom)
    os.makedirs(SPRITE_DIR, exist_ok=True)
    for path, rows, missed in (
        (FIGURES_PATH, people, missed_people),
        (OBJECTS_PATH, objects, missed_objects),
        (BOSSES_PATH, bosses, missed_bosses),
        (SNAKE_PATH, snake, ()),
    ):
        width, height = rows_sheet(path, rows)
        count = sum(len(row) for row in rows)
        print(f"{os.path.relpath(path, ROOT)}  {width}x{height}  {len(rows)} rows  {count} poses")
        for note in missed:
            print(f"  skipped {note}")


if __name__ == "__main__":
    main()
