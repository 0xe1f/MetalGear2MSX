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

"""Render one contact sheet per zone, the way Vampire Killer's stage sheets do.

Each cell is one screen: the 6 by 6 metatiles load_map expands into the 24 by 24
cell_map, each cell an 8 by 8 drawn from VRAM page 2. Cells sit on the
grid load_zone_map writes to zone_map. High cell0 is up and high cell1 is right.
A cell whose stored byte is not a screen id is left empty.

A room (gfx_id 01h-39h) is not on that grid. enter_room leaves the zone selected,
so the room uses the zone's page 2 and the tile set at tile_sets. Its own screens
come from the room's stream (room_tiles_load) and its grid in room_cells. Those screens are
drawn under the zone map, one cluster per gfx id.

Page 2 is what zone_tiles_load builds: clear, then the records of record_heads, then the eight
lists of slot_heads. tile_src picks the 8 by 8. The palette is colors_menu, then
the list map_colors_set selects from the screen's byte in screen_colors. A room uses its
list in room_palettes instead. Its tile indexes are the nibbles of room_tile_set_pairs.
room_tile_sets_go replaces those when the screen's cell0 is 2: gfx 0Fh becomes
00h/01h and gfx 39h becomes 04h/05h.

Two screens are on no zone's list. The one of the forest while Snake is lost
(screen_forest_lost) is under the map of the Zanzibar rear. The slide
(screen_slide) is gfx/maps/slide.png. Their header is the CPU address of the ids.

Usage (from repo root, after make):
  python3 tools/maps.py              # gfx/maps/zone_00_zanzibar_exterior.png and the rest
  python3 tools/maps.py 0            # one pager
  python3 tools/maps.py --atlas 0    # also gfx/maps/atlas_00.png, the page-2 sheet
"""

from __future__ import annotations

import argparse
import os
import sys

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(_HERE, "workbench", "msx"))
from pngwrite import write_rgb  # noqa: E402

ROOT = os.path.dirname(_HERE)
ROM_PATH = os.path.join(ROOT, "MetalGear2.rom")
GFX_DIR = os.path.join(ROOT, "gfx", "maps")

# gfx20_map (bank 00). 0 triplet 20, 2 pair 26, 3 pair 28, 4 pair 2A, 5 pair 2C.
GFX20_MAP = [
    0, 2, 2, 3, 3, 4, 4, 4, 5, 0,
    0, 3, 3, 3, 3, 3, 3, 4, 0, 5,
]
# gfx18_map (bank 00). 0 keeps 18/19/1A. 1 pages 1B/1C. 2 pages 1D/1E. 3 pages 1F at A000h.
GFX18_MAP = [
    0, 1, 0, 2, 1, 2, 2, 0, 3, 0,
    0, 3, 2, 2, 2, 2, 2, 0, 1, 3,
]
# Slug matches banks/zone.inc, without the zone_ prefix.
ZONE_SLUG = [
    "zanzibar_exterior",
    "zanzibar_1f",
    "zanzibar_2f",
    "zanzibar_3f",
    "zanzibar_4f",
    "zanzibar_b1",
    "zanzibar_b2",
    "zanzibar_rear",
    "zanzibar_b3",
    "tower_exterior",
    "tower_rear",
    "tower_floor_1",
    "tower_floor_10",
    "tower_floor_20",
    "tower_floor_30",
    "tower_roof",
    "tower_stairs",
    "prison_escape",
    "prison_b3",
    "prison_b1",
]

# MSX2 palette level 0..7. round(i * 255 / 7).
LEVEL = (0, 36, 73, 109, 146, 182, 219, 255)

SHEET_BG = (24, 26, 34)
LABEL_RGB = (232, 224, 196)
GAP = 8
LAB_SCALE = 2

# 3 by 5, MSB unused. Rows are the five scanlines.
FONT = {
    "0": (0b111, 0b101, 0b101, 0b101, 0b111),
    "1": (0b010, 0b110, 0b010, 0b010, 0b111),
    "2": (0b111, 0b001, 0b111, 0b100, 0b111),
    "3": (0b111, 0b001, 0b111, 0b001, 0b111),
    "4": (0b101, 0b101, 0b111, 0b001, 0b001),
    "5": (0b111, 0b100, 0b111, 0b001, 0b111),
    "6": (0b111, 0b100, 0b111, 0b101, 0b111),
    "7": (0b111, 0b001, 0b001, 0b001, 0b001),
    "8": (0b111, 0b101, 0b111, 0b101, 0b111),
    "9": (0b111, 0b101, 0b111, 0b001, 0b111),
    "A": (0b111, 0b101, 0b111, 0b101, 0b101),
    "B": (0b110, 0b101, 0b110, 0b101, 0b110),
    "C": (0b111, 0b100, 0b100, 0b100, 0b111),
    "D": (0b110, 0b101, 0b101, 0b101, 0b110),
    "E": (0b111, 0b100, 0b111, 0b100, 0b111),
    "F": (0b111, 0b100, 0b111, 0b100, 0b100),
    "M": (0b101, 0b111, 0b111, 0b101, 0b101),
    "O": (0b010, 0b101, 0b101, 0b101, 0b010),
    "R": (0b110, 0b101, 0b110, 0b101, 0b101),
    "S": (0b011, 0b100, 0b010, 0b001, 0b110),
}


class Rom:
    def __init__(self, path):
        with open(path, "rb") as f:
            self.data = f.read()

    def cpu(self, bank, window, addr):
        return self.data[bank * 0x2000 + (addr - window)]

    def word(self, bank, window, addr):
        return self.cpu(bank, window, addr) | (self.cpu(bank, window, addr + 1) << 8)

    def rd(self, mapping, addr):
        window = addr & 0xE000
        try:
            bank = mapping[window]
        except KeyError:
            raise ValueError(f"address {addr:04X}h is outside the mapped windows")
        return self.cpu(bank, window, addr)

    def rw(self, mapping, addr):
        return self.rd(mapping, addr) | (self.rd(mapping, addr + 1) << 8)

    def b38(self, addr):
        """Bank 38 is paged at A000h."""
        return self.cpu(0x38, 0xA000, addr)

    def w38(self, addr):
        return self.b38(addr) | (self.b38(addr + 1) << 8)


def rla(a, carry):
    """One rla. Returns (a, carry_out)."""
    out = (a >> 7) & 1
    a = ((a << 1) | (carry & 1)) & 0xFF
    return a, out


def tile_src(tile, idx0, idx1, ca75):
    """tile_src. Returns the page-2 pixel of the tile's top-left."""
    x = (tile & 0x1F) * 8
    low = (tile & 0xE0) >> 2
    if low < 0x20:
        idx = idx0
        carry = 1
    else:
        idx = idx1
        carry = 0
    add = (idx * 0x20) & 0xFF
    a = ca75 & 0xFF
    for _ in range(idx + 1):
        a, carry = rla(a, carry)
    if carry:
        add = (add - 0x20) & 0xFF
    y = (low + add) & 0xFF
    return x, y


def depth_bytes(flags):
    """How many color bytes draw_list copies. Bit 7 is four, bit 6 is two."""
    a = flags & 0xFF
    for _ in range(3):
        a = ((a << 1) | (a >> 7)) & 0xFF
    n = a & 0x06
    return n if n else 1


def expand_tile(src, flags, colors):
    """One tile to 64 palette indexes, row-major, left pixel first."""
    pixels = []
    if flags & 0x80:
        step = 3
        planes = 3
    elif flags & 0x40:
        step = 2
        planes = 2
    else:
        step = 1
        planes = 1
    for row in range(8):
        b = [src[row * step + p] for p in range(planes)]
        for _bit in range(8):
            index = 0
            for p in range(planes - 1, -1, -1):
                index = (index << 1) | ((b[p] >> 7) & 1)
                b[p] = (b[p] << 1) & 0xFF
            pixels.append(colors[index] if index < len(colors) else 0)
    return pixels


def vram_high(base):
    """tile_record_place. Five add a,a, then add the bit-7 or bit-6 adjustment."""
    if base & 0x80:
        c = 0x10
    elif base & 0x40:
        c = 0xF0
    else:
        c = 0x00
    a = base & 0x3F
    for _ in range(5):
        a = (a * 2) & 0xFF
    return (a + c) & 0xFF


def write_tile(page, addr, pixels):
    for row in range(8):
        if addr < 0x8000:
            for col in range(4):
                hi = pixels[row * 8 + col * 2] & 0x0F
                lo = pixels[row * 8 + col * 2 + 1] & 0x0F
                page[addr + col] = (hi << 4) | lo
        addr = (addr + 0x80) & 0xFFFF


def upload(page, addr, tiles):
    d = (addr >> 8) & 0xFF
    e = addr & 0xFF
    for tile in tiles:
        write_tile(page, (d << 8) | e, tile)
        e = (e + 4) & 0xFF
        if e == 0x80:
            d = (d + 4) & 0xFF
            e = 0


def load_colors(rom, mapping, addr, n):
    colors = []
    for _ in range(n):
        b = rom.rd(mapping, addr)
        addr += 1
        colors.append((b >> 4) & 0x0F)
        colors.append(b & 0x0F)
    return colors


def draw_list(rom, mapping, page, hl, color_table, high):
    """draw_list. hl is the tile list, color_table the nibble-map word table."""
    drawn = 0
    while True:
        flags = rom.rd(mapping, hl)
        if flags == 0xFF:
            return drawn
        index = rom.rd(mapping, hl + 1)
        color_ptr = rom.rw(mapping, color_table + 2 * index)
        colors = load_colors(rom, mapping, color_ptr, depth_bytes(flags))
        cell = rom.rd(mapping, hl + 2)
        count = flags & 0x3F
        if count == 0:
            count = 256
        src = rom.rw(mapping, hl + 3)
        row = (cell & 0xE0) * 32
        col = (cell & 0x1F) * 4
        addr = ((high << 8) + row + col) & 0xFFFF
        tiles = []
        if flags & 0x80:
            step = 24
        elif flags & 0x40:
            step = 16
        else:
            step = 8
        for i in range(count):
            raw = bytes(rom.rd(mapping, src + i * step + b) for b in range(step))
            tiles.append(expand_tile(raw, flags, colors))
        upload(page, addr, tiles)
        drawn += count
        hl += 5
    return drawn


def apply_gfx20(mapping, index):
    """page_gfx20_a. A pair leaves 6000h mapped as it was."""
    if index == 0:
        mapping[0x6000], mapping[0x8000], mapping[0xA000] = 0x20, 0x21, 0x22
    elif index == 1:
        mapping[0x6000], mapping[0x8000], mapping[0xA000] = 0x23, 0x24, 0x25
    elif index == 2:
        mapping[0x8000], mapping[0xA000] = 0x26, 0x27
    elif index == 3:
        mapping[0x8000], mapping[0xA000] = 0x28, 0x29
    elif index == 4:
        mapping[0x8000], mapping[0xA000] = 0x2A, 0x2B
    elif index == 5:
        mapping[0x8000], mapping[0xA000] = 0x2C, 0x2D
    else:
        raise ValueError(f"gfx20 pager {index}")


def build_page2(rom, pager):
    """zone_tiles_load for this pager. Returns 32 KiB of SCREEN 5 bytes (high nibble left)."""
    page = bytearray(0x8000)
    mapping = {0x6000: 0x20, 0x8000: 0x21, 0xA000: 0x22}
    rec = rom.rw(mapping, 0x6E4D + 2 * pager)
    guard = 0
    while rom.rd(mapping, rec) != 0xFF:
        guard += 1
        if guard > 64:
            raise RuntimeError(f"pager {pager:02X} record list did not end")
        which = rom.rd(mapping, rec)
        apply_gfx20(mapping, which)
        color = rom.rw(mapping, rec + 1)
        src = rom.rw(mapping, rec + 3)
        high = vram_high(rom.rd(mapping, rec + 5))
        draw_list(rom, mapping, page, src, color, high)
        rec += 6
    mapping = {0x6000: 0x20, 0x8000: 0x21, 0xA000: 0x22}
    apply_gfx20(mapping, GFX20_MAP[pager])
    head = rom.rw(mapping, 0x6000 + 2 * pager)
    color = rom.rw(mapping, head)
    for slot in range(8):
        ptr = rom.rw(mapping, head + 2 + 2 * slot)
        if ptr == 0:
            continue
        high = (slot & 6) << 4
        draw_list(rom, mapping, page, ptr, color, high)
    return page


def gfx18_mapping(byte):
    mapping = {0x6000: 0x18, 0x8000: 0x19, 0xA000: 0x1A}
    if byte == 1:
        mapping[0x8000], mapping[0xA000] = 0x1B, 0x1C
    elif byte == 2:
        mapping[0x8000], mapping[0xA000] = 0x1D, 0x1E
    elif byte == 3:
        mapping[0xA000] = 0x1F
    elif byte != 0:
        raise ValueError(f"gfx18 map {byte}")
    return mapping


def expand_room(rom, mapping, screen_ptr, tileset_table):
    """37-byte record to 24 by 24 cell ids. Top-left is index 0."""
    kind = rom.rd(mapping, screen_ptr)
    tile_ptr = rom.rw(mapping, tileset_table + 2 * kind)
    cells = [0] * (24 * 24)
    src = screen_ptr + 1
    for band in range(6):
        for col in range(6):
            tid = rom.rd(mapping, src)
            src += 1
            base = tile_ptr + tid * 16
            for row in range(4):
                dest = (band * 4 + row) * 24 + col * 4
                for i in range(4):
                    cells[dest + i] = rom.rd(mapping, base + row * 4 + i)
    return cells


def page_pixel(page, x, y):
    if not (0 <= x < 256 and 0 <= y < 256):
        return 0
    b = page[y * 128 + (x >> 1)]
    return (b >> 4) & 0x0F if (x & 1) == 0 else b & 0x0F


def screen_colors_load(rom, pager):
    stream = rom.w38(0xB747 + 2 * pager)
    out = []
    while True:
        ctrl = rom.b38(stream)
        stream += 1
        if ctrl == 0:
            return out
        if ctrl & 0x80:
            n = ctrl & 0x7F
            if n == 0:
                n = 256
            for _ in range(n):
                out.append(rom.b38(stream))
                stream += 1
        else:
            value = rom.b38(stream)
            stream += 1
            out.extend([value] * ctrl)


def apply_colors(pal, rom, addr):
    while True:
        index = rom.b38(addr)
        if index == 0xFF:
            return
        rb = rom.b38(addr + 1)
        g = rom.b38(addr + 2) & 7
        r = (rb >> 4) & 7
        b = rb & 7
        pal[index & 0x0F] = (LEVEL[r], LEVEL[g], LEVEL[b])
        addr += 3


def palette_for(rom, pager, which):
    pal = [(0, 0, 0)] * 16
    apply_colors(pal, rom, 0xB945)
    table = rom.w38(0xB76F + 2 * pager)
    colors = rom.w38(table + 2 * which)
    apply_colors(pal, rom, colors)
    return pal


def load_grid(rom, pager):
    """load_zone_map for gfx_id 0. Returns (cell0, cell1) -> stored byte, and the screen count."""
    ptr = rom.word(0x1E, 0xA000, 0xB8A5 + 2 * pager)
    cells = {}
    sid = 0
    while True:
        b = rom.cpu(0x1E, 0xA000, ptr)
        ptr += 1
        if b == 0xFF:
            break
        cells[(b >> 4, b & 0x0F)] = sid
        sid += 1
    while True:
        b = rom.cpu(0x1E, 0xA000, ptr)
        ptr += 1
        if b == 0xFF:
            break
        value = rom.cpu(0x1E, 0xA000, ptr)
        ptr += 1
        cells[(b >> 4, b & 0x0F)] = value
    return cells, sid


# room_tiles_load looks the stream up at gfx_streams-2. tile_sets is one word per zone.
GFX_STREAMS = 0x64B6
TILE_SETS = 0x56EF
TILESET_89F9 = 0x89F9
# Pager 4 with these gfx ids uses tileset_zanzibar_4f_0 instead of tile_sets.
P4_FIXED = (0x0F, 0x10, 0x12, 0x13, 0x14)
SCENE_TAB = 0xB4B5
ROOM_GRIDS = 0xBA18
GFX_IDX = 0xBE63
GFX_COLORS = 0xB8A0
# Screens that no zone's list has: the forest while Snake is lost, and the slide.
REAR = 0x07
FOREST_LOST, TILESET_FOREST = 0x7AF8, 0x9EE4
SLIDE, TILESET_SLIDE, COLORS_SLIDE = 0x8050, 0x8EB4, 0xB97D
SLIDE_TILES, SLIDE_SETS = 0x70F9, 0x6112


def read_gfx(rom, pager, addr):
    """A byte room_tiles_load can read. 4000h stays bank 0. 6000h and up follow gfx18_map."""
    if addr < 0x4000 or addr >= 0xC000:
        raise ValueError(f"tile address {addr:04X}h is not in ROM")
    if addr < 0x6000:
        return rom.cpu(0x00, 0x4000, addr)
    return rom.rd(gfx18_mapping(GFX18_MAP[pager]), addr)


def unpack_stream(rom, pager, addr):
    """unpack. 00 ends it. 01h-7Fh repeats the next byte. 81h-FFh copies that many."""
    out = []
    while True:
        ctrl = read_gfx(rom, pager, addr)
        addr += 1
        if ctrl == 0:
            return out
        if ctrl & 0x80:
            n = ctrl & 0x7F or 256
            for _ in range(n):
                out.append(read_gfx(rom, pager, addr))
                addr += 1
        else:
            value = read_gfx(rom, pager, addr)
            addr += 1
            out.extend([value] * ctrl)


def tileset_ptr(rom, pager, gid):
    if pager == 4 and gid in P4_FIXED:
        return TILESET_89F9
    return rom.word(0x00, 0x4000, TILE_SETS + 2 * pager)


def expand_ids(rom, pager, ids, tile_ptr):
    """36 tile ids to 24 by 24 cell ids. Same expansion as expand_room."""
    cells = [0] * (24 * 24)
    src = 0
    for band in range(6):
        for col in range(6):
            base = tile_ptr + ids[src] * 16
            src += 1
            for row in range(4):
                dest = (band * 4 + row) * 24 + col * 4
                for i in range(4):
                    cells[dest + i] = read_gfx(rom, pager, base + row * 4 + i)
    return cells


def load_list(rom, ptr):
    """One load_zone_map list in bank 1E. Returns (cell -> byte, screens placed before FFh)."""
    cells = {}
    sid = 0

    def read():
        nonlocal ptr
        b = rom.cpu(0x1E, 0xA000, ptr)
        ptr += 1
        return b

    while True:
        b = read()
        if b == 0xFF:
            break
        cells[(b >> 4, b & 0x0F)] = sid
        sid += 1
    while True:
        b = read()
        if b == 0xFF:
            break
        cells[(b >> 4, b & 0x0F)] = read()
    return cells, sid


def room_ids(rom, pager):
    """gfx ids entered from this zone. door_targets kind 01h, first time each id appears."""
    ptr = rom.word(0x0F, 0xA000, SCENE_TAB + 2 * pager)
    seen = []
    while True:
        b0 = rom.cpu(0x0F, 0xA000, ptr)
        if b0 == 0xFF:
            return seen
        if b0 >> 6 == 1:
            gid = b0 & 0x3F
            if gid not in seen:
                seen.append(gid)
        ptr += 3


def palette_for_room(rom, gid, screen):
    """colors_gfx. Screen 1 of gfx 18h and 39h takes a second list."""
    pal = [(0, 0, 0)] * 16
    apply_colors(pal, rom, 0xB945)
    apply_colors(pal, rom, rom.w38(GFX_COLORS + 2 * gid))
    if screen == 1 and gid == 0x18:
        apply_colors(pal, rom, 0xBABE)
    elif screen == 1 and gid == 0x39:
        apply_colors(pal, rom, 0xBB35)
    return pal


def room_layout(rom, gid, count):
    """The room_cells grid for this gfx id, origin at the top-left of its own screens.

    The cell numbers are inside the room. They are not a position on the zone map.
    Also returns each screen's cell0. room_tile_sets_go reads that while the screen is up.
    """
    ptr = rom.word(0x1E, 0xA000, ROOM_GRIDS + 2 * (gid - 1))
    cells, _placed = load_list(rom, ptr)
    local = {}
    cell0_of = {}
    occupied = [(c0, c1) for (c0, c1), v in cells.items() if v < count]
    if occupied:
        max_c0 = max(c0 for c0, _ in occupied)
        min_c1 = min(c1 for _, c1 in occupied)
        for (c0, c1), sid in cells.items():
            if sid < count:
                local[sid] = (c1 - min_c1, max_c0 - c0)
                cell0_of[sid] = c0
    missing = [i for i in range(count) if i not in local]
    if missing:
        print(
            f"gfx {gid:02X}: screens not on the room grid: " + " ".join(f"{i:02X}" for i in missing),
            file=sys.stderr,
        )
        col0 = (max(c for c, _ in local.values()) + 1) if local else 0
        for i, sid in enumerate(missing):
            local[sid] = (col0 + i, 0)
    return local, cell0_of


def split_indexes(nib, gid, cell0):
    """room_tile_sets_go. The high nibble is idx0 and the low nibble is idx1.

    cell0 2 overrides two rooms: gfx 0Fh is 00h/01h, gfx 39h is 04h/05h.
    """
    idx0, idx1 = (nib >> 4) & 0x0F, nib & 0x0F
    if cell0 != 2:
        return idx0, idx1
    if gid == 0x0F:
        return 0, 1
    if gid == 0x39:
        return 4, 5
    return idx0, idx1


def place_rooms(rom, pager, page, ca75, positions, images, labels):
    """Append this zone's rooms under the map. Returns how many gfx ids were drawn."""
    ids = sorted(room_ids(rom, pager))
    if not ids:
        return 0
    zone_cols = max(c for c, _ in positions.values()) + 1
    cursor_c = 0
    cursor_r = max(r for _, r in positions.values()) + 2
    row_h = 0
    for gid in ids:
        ptr = rom.word(0x18, 0x6000, GFX_STREAMS + 2 * gid)
        raw = unpack_stream(rom, pager, ptr)
        count = len(raw) // 36
        if len(raw) != count * 36:
            print(f"gfx {gid:02X}: unpacked {len(raw)} bytes, not a multiple of 36", file=sys.stderr)
        if count == 0:
            print(f"gfx {gid:02X}: empty stream", file=sys.stderr)
            continue
        local, cell0_of = room_layout(rom, gid, count)
        w = max(c for c, _ in local.values()) + 1
        h = max(r for _, r in local.values()) + 1
        if cursor_c > 0 and cursor_c + w > max(zone_cols, w):
            cursor_r += row_h
            cursor_c = 0
            row_h = 0
        nib = rom.b38(GFX_IDX + gid)
        tile_ptr = tileset_ptr(rom, pager, gid)
        for sid, (c, r) in local.items():
            idx0, idx1 = split_indexes(nib, gid, cell0_of.get(sid))
            cells = expand_ids(rom, pager, raw[sid * 36:(sid + 1) * 36], tile_ptr)
            key = (gid, sid)
            images[key] = render_room(page, cells, idx0, idx1, ca75, palette_for_room(rom, gid, sid))
            positions[key] = (cursor_c + c, cursor_r + r)
            labels[key] = f"{gid:02X}" if count == 1 else f"{gid:02X} {sid:X}"
        cursor_c += w
        row_h = max(row_h, h)
    return len(ids)


def forest_lost_ids(rom):
    return [rom.cpu(0x18, 0x6000, FOREST_LOST + i) for i in range(36)]


def forest_lost(rom, page, ca75):
    """screen_forest_lost, with the indexes and palette of the forest around it."""
    cells = expand_ids(rom, REAR, forest_lost_ids(rom), TILESET_FOREST)
    return render_room(page, cells, 0, 1, ca75, palette_for(rom, REAR, 0))


def slide_sheet(rom, pager=1):
    """screen_slide, as slide_start draws it over the tiles of the zone Snake falls from."""
    page = build_page2(rom, pager)
    mapping = {0x6000: 0x20, 0x8000: 0x21, 0xA000: 0x22}
    draw_list(rom, mapping, page, SLIDE_TILES, SLIDE_SETS, 0x00)
    ids = [rom.cpu(0x19, 0x8000, SLIDE + i) for i in range(36)]
    cells = expand_ids(rom, 0, ids, TILESET_SLIDE)
    pal = palette_for(rom, pager, 0)
    apply_colors(pal, rom, COLORS_SLIDE)
    key = f"{SLIDE:04X}"
    rooms = {key: render_room(page, cells, 0, 1, rom.b38(0xA713 + pager), pal)}
    width, height, rgb = contact(rooms, {key: (0, 0)}, {key: key})
    path = os.path.join(GFX_DIR, "slide.png")
    write_rgb(path, width, height, rgb)
    print(f"{os.path.relpath(path, ROOT)}  {width}x{height}  1 screen")


def render_room(page, cells, idx0, idx1, ca75, pal):
    rgb = bytearray(192 * 192 * 3)
    for cy in range(24):
        for cx in range(24):
            tile = cells[cy * 24 + cx]
            sx, sy = tile_src(tile, idx0, idx1, ca75)
            for py in range(8):
                for px in range(8):
                    color = pal[page_pixel(page, sx + px, sy + py)]
                    i = ((cy * 8 + py) * 192 + (cx * 8 + px)) * 3
                    rgb[i:i + 3] = color
    return rgb


def draw_text(buf, width, x, y, text, scale, color):
    for ch in text:
        glyph = FONT.get(ch)
        if glyph is None:
            x += (3 + 1) * scale
            continue
        for row, bits in enumerate(glyph):
            for col in range(3):
                if bits & (1 << (2 - col)):
                    for sy in range(scale):
                        for sx in range(scale):
                            i = ((y + row * scale + sy) * width + (x + col * scale + sx)) * 3
                            buf[i:i + 3] = color
        x += (3 + 1) * scale


def contact(rooms, positions, labels=None):
    """rooms: key -> rgb bytes. positions: key -> (col, row), origin top-left.

    labels, when given, is the text above each cell. Otherwise the key is a
    screen id and the label is that id.
    """
    if not positions:
        raise RuntimeError("no rooms to place")
    rw, rh = 192, 192
    lab_h = 5 * LAB_SCALE + 6
    cell_h = lab_h + rh
    cols = max(c for c, _ in positions.values()) + 1
    rows = max(r for _, r in positions.values()) + 1
    width = cols * rw + (cols + 1) * GAP
    height = rows * cell_h + (rows + 1) * GAP
    buf = bytearray(SHEET_BG * (width * height))
    for sid, (col, row) in positions.items():
        x0 = GAP + col * (rw + GAP)
        y0 = GAP + row * (cell_h + GAP)
        text = f"{sid:02X}" if labels is None else labels[sid]
        draw_text(buf, width, x0 + 4, y0 + 3, text, LAB_SCALE, LABEL_RGB)
        rgb = rooms[sid]
        iy = y0 + lab_h
        for y in range(rh):
            dst = ((iy + y) * width + x0) * 3
            src = y * rw * 3
            buf[dst:dst + rw * 3] = rgb[src:src + rw * 3]
    return width, height, bytes(buf)


def pager_sheet(rom, pager, atlas):
    count = rom.cpu(0x00, 0x4000, 0x5BFE + pager)
    cells, placed = load_grid(rom, pager)
    if placed != count:
        print(f"pager {pager:02X}: D900 list places {placed}, screen_counts says {count:02X}h", file=sys.stderr)
    present = {v for v in cells.values() if v < count}
    missing = [i for i in range(count) if i not in present]
    if missing:
        print(f"pager {pager:02X}: screens not on the grid: " + " ".join(f"{i:02X}" for i in missing), file=sys.stderr)

    page = build_page2(rom, pager)
    if atlas:
        pal0 = palette_for(rom, pager, 0)
        rgb = bytearray(256 * 256 * 3)
        for y in range(256):
            for x in range(256):
                c = pal0[page_pixel(page, x, y)]
                i = (y * 256 + x) * 3
                rgb[i:i + 3] = c
        write_rgb(os.path.join(GFX_DIR, f"atlas_{pager:02X}.png"), 256, 256, rgb)

    mapping = gfx18_mapping(GFX18_MAP[pager])
    screens = rom.rw(mapping, 0x6000 + 2 * pager)
    tilesets = rom.rw(mapping, 0x6028 + 2 * pager)
    ca75 = rom.b38(0xA713 + pager)
    idx_base = rom.w38(0xBD28 + 2 * pager)
    e740 = screen_colors_load(rom, pager)

    occupied = [(c0, c1) for (c0, c1), v in cells.items() if v < count]
    if not occupied:
        raise RuntimeError(f"pager {pager:02X} has no screens on its grid")
    max_c0 = max(c0 for c0, _ in occupied)
    min_c1 = min(c1 for _, c1 in occupied)
    positions = {}
    rooms = {}
    for (c0, c1), sid in cells.items():
        if sid >= count:
            continue
        if sid >= len(e740):
            # The stream stops short of this screen. screen_colors_load leaves the
            # byte unwritten; screen_colors is 0 after a cold start, which is this pager's first palette.
            which = 0
        else:
            which = e740[sid]
        nib = rom.b38(idx_base + sid)
        idx0, idx1 = (nib >> 4) & 0x0F, nib & 0x0F
        room_cells = expand_room(rom, mapping, screens + sid * 37, tilesets)
        pal = palette_for(rom, pager, which)
        rooms[sid] = render_room(page, room_cells, idx0, idx1, ca75, pal)
        positions[sid] = (c1 - min_c1, max_c0 - c0)
    labels = {sid: f"{sid:02X}" for sid in rooms}
    floor_n = len(rooms)
    nrooms = place_rooms(rom, pager, page, ca75, positions, rooms, labels)
    if pager == REAR:
        key = f"{FOREST_LOST:04X}"
        rooms[key] = forest_lost(rom, page, ca75)
        positions[key] = (0, max(r for _, r in positions.values()) + 2)
        labels[key] = key
    width, height, rgb = contact(rooms, positions, labels)
    path = os.path.join(GFX_DIR, f"zone_{pager:02X}_{ZONE_SLUG[pager]}.png")
    write_rgb(path, width, height, rgb)
    note = f"{floor_n} screens"
    if nrooms:
        note += f", {nrooms} room" if nrooms == 1 else f", {nrooms} rooms"
    print(f"{os.path.relpath(path, ROOT)}  {width}x{height}  {note}")


def main():
    parser = argparse.ArgumentParser(description="Render pager contact sheets.")
    parser.add_argument("pagers", nargs="*", type=lambda s: int(s, 0), help="pager indexes, default all")
    parser.add_argument("--atlas", action="store_true", help="also write the page-2 sheet")
    args = parser.parse_args()
    pagers = args.pagers or list(range(0x14))
    rom = Rom(ROM_PATH)
    os.makedirs(GFX_DIR, exist_ok=True)
    for pager in pagers:
        if not 0 <= pager <= 0x13:
            raise SystemExit(f"pager {pager} is outside 00h-13h")
        pager_sheet(rom, pager, args.atlas)
    if not args.pagers:
        slide_sheet(rom)


if __name__ == "__main__":
    main()
