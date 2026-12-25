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

"""Tile and metatile catalogue sheets, one pair per zone (pager).

  gfx/tilesets/zone_NN_<slug>.png   8 by 8 tiles
  gfx/metatiles/zone_NN_<slug>.png  4 by 4 cell metatiles (32 by 32 pixels)
  gfx/metatiles/zone_NN_<slug>_unused.png  the rest (see below), only when there is any

A tile is one 8 by 8 of the page-2 atlas that zone_tiles_load builds (the same sheet
`maps.py --atlas` writes). The header is that tile's VRAM address on page 2
(y * 80h + x / 2, four hex digits). Tiles that are all index 0 are skipped.
A tile has the palette of a screen or room that draws it, one of them if they differ. One that no
metatile in use draws has the palette of the zone's first screen.

A metatile is a 16-byte entry of a tile set: 4 by 4 cell ids at base + id * 16,
the unit the 6 by 6 screen records name. The header is the CPU address of that
entry. A zone sheet has one run per tile set, each starting on a new row: the
tile sets its screen records select by the first byte, then the room tile set
(`tile_sets`, or `tileset_zanzibar_4f_0` for pager 4's fixed rooms). A run holds only the
ids a screen or room of this zone names. The cell ids pick page-2 pixels
through `tile_src`, and `tile_src` depends on the screen's index nibbles, so an
id is drawn with the nibbles and palette of a screen that names it. An id that
another set of nibbles draws differently (other page-2 tiles, not just another
palette) is drawn again, headed `NN AAAA` with those nibbles and the address.
A palette swap alone is not drawn again.

The `_unused` sheet is the same gaps, but only a metatile that contains an
8 by 8 no screen draws. A gap whose tiles all appear in placed metatiles is
left out: that art is on a screen under another id. A blank gap is left out.
Same headers and drawing as the main sheet. Tiles have no such sheet: page 2
also holds art that other code draws, so an atlas tile no metatile reaches
is not known to be unused.

Usage (from repo root, after make):
  python3 tools/tiles.py            # all zones
  python3 tools/tiles.py 0 8        # these pagers only
"""

from __future__ import annotations

import argparse
import os
import sys

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, _HERE)
import maps  # noqa: E402
from maps import (  # noqa: E402
    GFX18_MAP, GFX_IDX, ROM_PATH, ROOT, SHEET_BG, LABEL_RGB, Rom, build_page2,
    draw_text, gfx18_mapping, page_pixel, palette_for, palette_for_room,
    read_gfx, room_ids, room_layout, split_indexes, tile_src, tileset_ptr, screen_colors_load, unpack_stream,
    ZONE_SLUG, GFX_STREAMS,
)
from pngwrite import write_rgb  # noqa: E402

TILE_DIR = os.path.join(ROOT, "gfx", "tilesets")
META_DIR = os.path.join(ROOT, "gfx", "metatiles")

GAP = 2                       # scaled pixels between cells
LAB_SCALE = 2
LAB_H = 5 * LAB_SCALE + 4     # digit height plus padding
TILE_SCALE = 12
META_SCALE = 6
TILE_COLS = 16
META_COLS = 8


def sheet(path, cells, size, scale, cols):
    """cells: list of (label, rgb) or None (pad). rgb is size by size, 3 bytes a pixel."""
    cw = size * scale
    ch = LAB_H + size * scale
    rows = (len(cells) + cols - 1) // cols
    width = cols * cw + (cols + 1) * GAP
    height = rows * ch + (rows + 1) * GAP
    buf = bytearray(SHEET_BG * (width * height))
    for n, cell in enumerate(cells):
        if cell is None:
            continue
        label, rgb = cell
        x0 = GAP + (n % cols) * (cw + GAP)
        y0 = GAP + (n // cols) * (ch + GAP)
        draw_text(buf, width, x0 + 2, y0 + 2, label, LAB_SCALE, LABEL_RGB)
        for y in range(size):
            row = rgb[y * size * 3:(y + 1) * size * 3]
            line = bytearray()
            for x in range(size):
                line += row[x * 3:x * 3 + 3] * scale
            for dy in range(scale):
                dst = ((y0 + LAB_H + y * scale + dy) * width + x0) * 3
                buf[dst:dst + cw * 3] = line
    write_rgb(path, width, height, bytes(buf))
    return width, height


def tile_cells(page, first, own):
    """The tiles that are not blank. first is the palette of a tile that is not in own."""
    cells = []
    for ty in range(32):
        for tx in range(32):
            pal = own.get((tx * 8, ty * 8), first)
            rgb = bytearray()
            ink = False
            for py in range(8):
                for px in range(8):
                    v = page_pixel(page, tx * 8 + px, ty * 8 + py)
                    ink = ink or v != 0
                    rgb += bytes(pal[v])
            if ink:
                label = f"{ty * 8 * 0x80 + tx * 4:04X}"
                cells.append((label, bytes(rgb)))
    return cells


def tile_uses(rom, pager):
    """Every (tile set, nibbles, palette) a screen or room of this pager draws with.

    Returns a list of [ptr, idx0, idx1, palette, ids], in first-use order: the
    map screens, then each room's screens.
    """
    mapping = gfx18_mapping(GFX18_MAP[pager])
    count = rom.cpu(0x00, 0x4000, 0x5BFE + pager)
    screens = rom.rw(mapping, 0x6000 + 2 * pager)
    table = rom.rw(mapping, 0x6028 + 2 * pager)
    idx_base = rom.w38(0xBD28 + 2 * pager)
    e740 = screen_colors_load(rom, pager)
    uses = {}

    def use(ptr, nib, pal, ids):
        key = (ptr, nib, tuple(pal))
        if key not in uses:
            uses[key] = [ptr, (nib >> 4) & 15, nib & 15, pal, set()]
        uses[key][4].update(ids)

    for sid in range(count):
        rec = screens + sid * 37
        kind = rom.rd(mapping, rec)
        ptr = rom.rw(mapping, table + 2 * kind)
        ids = [rom.rd(mapping, rec + 1 + i) for i in range(36)]
        which = e740[sid] if sid < len(e740) else 0
        use(ptr, rom.b38(idx_base + sid), palette_for(rom, pager, which), ids)
    if pager == maps.REAR:
        use(maps.TILESET_FOREST, 0x01, palette_for(rom, pager, 0), maps.forest_lost_ids(rom))
    for gid in sorted(room_ids(rom, pager)):
        raw = unpack_stream(rom, pager, rom.word(0x18, 0x6000, GFX_STREAMS + 2 * gid))
        ptr = tileset_ptr(rom, pager, gid)
        count = len(raw) // 36
        _local, cell0_of = room_layout(rom, gid, count)
        for sid in range(count):
            idx0, idx1 = split_indexes(rom.b38(GFX_IDX + gid), gid, cell0_of.get(sid))
            use(ptr, idx0 << 4 | idx1, palette_for_room(rom, gid, sid), raw[sid * 36:(sid + 1) * 36])
    return list(uses.values())


def tile_sets(uses):
    """Main runs: [ptr, max_id, idx0, idx1, palette]. First user wins the nibbles."""
    runs = {}
    for ptr, i0, i1, pal, ids in uses:
        if ptr not in runs:
            runs[ptr] = [ptr, max(ids), i0, i1, pal]
        else:
            runs[ptr][1] = max(runs[ptr][1], max(ids))
    return sorted(runs.values(), key=lambda r: r[0])


def window(pager, ptr):
    """Where a tile set pointer reads: bank 0, bank 18h's 6000h, or the paged 8000h-BFFFh."""
    if ptr < 0x6000:
        return "b0"
    if ptr < 0x8000:
        return "6000"
    m = GFX18_MAP[pager]
    if ptr < 0xA000:
        return ("8000", {0: 0x19, 1: 0x1B, 2: 0x1D, 3: 0x19}[m])
    return ("A000", {0: 0x1A, 1: 0x1C, 2: 0x1E, 3: 0x1F}[m])


def scan_tile_sets(rom):
    """Every zone's uses, and (window, ptr) -> ids any zone or room uses."""
    used = {}
    per = {}
    for pager in range(0x14):
        per[pager] = tile_uses(rom, pager)
        for ptr, i0, i1, pal, ids in per[pager]:
            used.setdefault((window(pager, ptr), ptr), set()).update(ids)
    return used, per


def metatile_idx(rom, pager, page, ptr, tid, idx0, idx1, ca75):
    """32 by 32 page-2 palette indexes of one metatile, row-major."""
    base = ptr + tid * 16
    out = bytearray(32 * 32)
    for row in range(4):
        for col in range(4):
            tile = read_gfx(rom, pager, base + row * 4 + col)
            sx, sy = tile_src(tile, idx0, idx1, ca75)
            for py in range(8):
                for px in range(8):
                    out[(row * 8 + py) * 32 + col * 8 + px] = page_pixel(page, sx + px, sy + py)
    return bytes(out)


def colorize(indexes, pal):
    rgb = bytearray()
    for v in indexes:
        rgb += bytes(pal[v])
    return bytes(rgb)


def metatile_rgb(rom, pager, page, ptr, tid, idx0, idx1, ca75, pal):
    return colorize(metatile_idx(rom, pager, page, ptr, tid, idx0, idx1, ca75), pal)


def tile_bits(page, x, y):
    """The 8 by 8 palette indexes at a page-2 tile. Palette is not part of it."""
    return bytes(page_pixel(page, x + px, y + py) for py in range(8) for px in range(8))


def placed_tiles(rom, per):
    """8 by 8 index patterns that some screen's metatile actually draws."""
    seen = set()
    pages = {}
    for pager, uses in per.items():
        page = build_page2(rom, pager)
        pages[pager] = page
        ca75 = rom.b38(0xA713 + pager)
        for ptr, i0, i1, _pal, ids in uses:
            for tid in ids:
                base = ptr + tid * 16
                for i in range(16):
                    sx, sy = tile_src(read_gfx(rom, pager, base + i), i0, i1, ca75)
                    bits = tile_bits(page, sx, sy)
                    if any(bits):
                        seen.add(bits)
    return seen, pages


def tile_palettes(rom, pager, uses):
    """(x, y) of a page-2 tile -> the palette of a screen or room that draws it."""
    ca75 = rom.b38(0xA713 + pager)
    own = {}
    for ptr, i0, i1, pal, ids in uses:
        for tid in ids:
            for i in range(16):
                at = tile_src(read_gfx(rom, pager, ptr + tid * 16 + i), i0, i1, ca75)
                own.setdefault(at, pal)
    return own


def unused_cells(rom, pager, used, uses, seen, page):
    """The metatiles no zone or room names, a row for each tile set that has any.

    They are in a gap below the highest id any of them uses, or (when the sets lie
    back to back) between that and the next tile set. One counts only when it has an
    8 by 8 that no screen draws. The colors are those of the set's first use.
    """
    ca75 = rom.b38(0xA713 + pager)
    starts = sorted(k[1] for k in used)
    rows = []
    for ptr in dict.fromkeys(run[0] for run in tile_sets(uses)):
        u0, u1, upal = next(use[1:4] for use in uses if use[0] == ptr)
        ids = used[(window(pager, ptr), ptr)]
        end = max(ids) + 1
        later = [a for a in starts if a > ptr]
        if later and (later[0] - ptr) % 16 == 0:
            end = max(end, (later[0] - ptr) // 16)
        row = []
        for tid in range(end):
            if tid in ids:
                continue
            base = ptr + tid * 16
            fresh = False
            for i in range(16):
                sx, sy = tile_src(read_gfx(rom, pager, base + i), u0, u1, ca75)
                bits = tile_bits(page, sx, sy)
                if any(bits) and bits not in seen:
                    fresh = True
                    break
            if fresh:
                row.append((f"{base:04X}", metatile_rgb(rom, pager, page, ptr, tid, u0, u1, ca75, upal)))
        if row:
            rows.append(row)
    return rows


def zone(rom, pager, used, uses, seen, page):
    name = f"zone_{pager:02X}_{ZONE_SLUG[pager]}"
    tpath = os.path.join(TILE_DIR, name + ".png")
    cells = tile_cells(page, palette_for(rom, pager, 0), tile_palettes(rom, pager, uses))
    tw, th = sheet(tpath, cells, 8, TILE_SCALE, TILE_COLS)
    print(f"{os.path.relpath(tpath, ROOT)}  {tw}x{th}  {len(cells)} tiles")

    ca75 = rom.b38(0xA713 + pager)
    runs = tile_sets(uses)
    mcells = []
    for ptr, _top, _idx0, _idx1, _pal in runs:
        # One group per index-nibble pair, in the order the screens use them.
        # An id is drawn with a pair that names it, and the palette of a
        # screen that names it with that pair. A later pair is drawn only when it
        # picks different page-2 tiles.
        groups = []
        by_nib = {}
        for uptr, u0, u1, upal, uids in uses:
            if uptr != ptr:
                continue
            key = (u0, u1)
            if key not in by_nib:
                by_nib[key] = len(groups)
                groups.append([u0, u1, upal, {}])
            for tid in uids:
                groups[by_nib[key]][3].setdefault(tid, upal)
        shown = {}
        for u0, u1, _upal, uids in groups:
            row = []
            for tid in sorted(uids):
                idx = metatile_idx(rom, pager, page, ptr, tid, u0, u1, ca75)
                prev = shown.get(tid)
                if prev and idx in prev:
                    continue
                shown[tid] = (prev or []) + [idx]
                addr = ptr + tid * 16
                label = f"{addr:04X}" if len(shown[tid]) == 1 else f"{u0:X}{u1:X} {addr:04X}"
                row.append((label, colorize(idx, uids[tid])))
            if not row:
                continue
            mcells.extend(row)
            while len(mcells) % META_COLS:
                mcells.append(None)
    ucells = []
    for row in unused_cells(rom, pager, used, uses, seen, page):
        ucells.extend(row)
        while len(ucells) % META_COLS:
            ucells.append(None)
    mpath = os.path.join(META_DIR, name + ".png")
    mw, mh = sheet(mpath, mcells, 32, META_SCALE, META_COLS)
    n = sum(1 for c in mcells if c)
    print(f"{os.path.relpath(mpath, ROOT)}  {mw}x{mh}  {n} metatiles, {len(runs)} tile sets")

    upath = os.path.join(META_DIR, name + "_unused.png")
    if os.path.exists(upath):
        os.remove(upath)
    if ucells:
        uw, uh = sheet(upath, ucells, 32, META_SCALE, META_COLS)
        print(f"{os.path.relpath(upath, ROOT)}  {uw}x{uh}  {sum(1 for c in ucells if c)} unused")


def main():
    parser = argparse.ArgumentParser(description="Tile and metatile sheets per zone.")
    parser.add_argument("pagers", nargs="*", type=lambda s: int(s, 0), help="pager indexes, default all")
    args = parser.parse_args()
    pagers = args.pagers or list(range(0x14))
    rom = Rom(ROM_PATH)
    os.makedirs(TILE_DIR, exist_ok=True)
    os.makedirs(META_DIR, exist_ok=True)
    used, per = scan_tile_sets(rom)
    seen, pages = placed_tiles(rom, per)
    for pager in pagers:
        if not 0 <= pager <= 0x13:
            raise SystemExit(f"pager {pager} is outside 00h-13h")
        zone(rom, pager, used, per[pager], seen, pages[pager])


if __name__ == "__main__":
    main()
