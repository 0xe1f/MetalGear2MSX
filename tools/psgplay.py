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

"""Render Metal Gear 2 BGM and SFX by running the game's own sound driver.

The driver (bank 10h at 4000h) is executed on a small Z80 interpreter
(tools/z80.py) with the cartridge mapper modelled. PSG writes go to the AY
generator of tools/workbench/konami/psgplay.py and SCC writes to the SCC of
tools/workbench/konami/sccplay.py, so every driver command is the real code.

BGM plays until every running channel has jumped back to its loop point once
(cmd_jump, FDh), then fades out. SFX play until all channels are idle (or
loop once). Files are Ogg Vorbis, encoded by ffmpeg.

Usage (from repo root):
  python3 tools/psgplay.py               # all BGM  -> snd/music/
  python3 tools/psgplay.py --sfx         # all SFX  -> snd/sfx/
  python3 tools/psgplay.py --id 0x2A     # one id (either kind)
  python3 tools/psgplay.py --survey      # table of every id, no audio
"""
from __future__ import annotations

import argparse
import os
import struct
import subprocess
import sys
from multiprocessing import Pool

_TOOLS = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, _TOOLS)
sys.path.insert(0, os.path.join(_TOOLS, "workbench", "konami"))
from psgplay import AY, FRAME_HZ  # noqa: E402
from sccplay import SCC  # noqa: E402
from z80 import Z80  # noqa: E402

ROOT = os.path.dirname(_TOOLS)
MUSIC = os.path.join(ROOT, "snd", "music")
SFX_DIR = os.path.join(ROOT, "snd", "sfx")
ROM = os.path.join(ROOT, "MetalGear2.rom")

BANK_SIZE = 0x2000
SONG_TABLE = 0x65A9  # word per id, bank 11h; id 0 is not a song
LAST_ID = 0xAA

# Driver entries (bank_10_11_12_13.asm).
ENTRY_RESET = 0x4000
ENTRY_PLAY = 0x4003
ENTRY_TICK = 0x4006
CMD_JUMP = 0x5094  # cmd_jump: IX is the channel record, DE the FDh byte
CHAN_BASE = [0xC400 + 0x40 * i for i in range(8)]

# Names are the id (two uppercase hex digits) and a stem from the call site.
# Ids without a stem here are written as <id>_bgm / <id>_sfx.
# A new stem is not done until that id is rendered and the old file is removed.
TRACKS: dict[int, str] = {
    0x6A: "zanzibar",     # opening call ends, or end_48 when E257h is set
    0x72: "facility",     # area_music 0Ah, pagers 0 and 1, after the building
    0x82: "anthem",       # gfx_id 02h after the fade; cassette uses 1 through 9
    0x88: "anthem_ripped",  # the cassette's tenth use, the same tune detuned
    0x73: "glider",       # glider_take_off, until the hang glider lands
    0x84: "boss_talk",    # boss_intro_once, what any boss says before the fight
    0x86: "boss_explosion",  # a beaten boss explodes
    0xA6: "boss_intro",   # a boss shows up, before 84h
    0x74: "alert",         # stub_late, phase set, pager below 11h
    0x7A: "alert_prison",  # stub_late, phase set, pager 11h and above
    0x83: "call",          # h93_0, incoming_call countdown, CA97h set
    0x8D: "death",         # health empty, the collapse, a sink, the tile countdown
    0x9B: "landing",       # wait_10, landing timer 0Ch, through the crawl
    0xA5: "continue",      # mode 6 opens the continue menu
    0xA8: "briefing",      # text_b04e, Campbell's sensors line, until the hangup
}
SFX: dict[int, str] = {
    0x06: "pause",       # F1 opens the pause panel; sfx_stash plays it
    0x08: "radar",       # the sweep column restarts, radar_count still at least 2
    0x1C: "call",        # count_e1, the top-right call mark
    0x0C: "grating",     # metal grating underfoot; the step arms noise_wait
    0x0D: "shot",        # d634 when suppressor is clear: handgun and SMG
    0x0A: "blocked",     # ahead_tail, a punch into a plain blocked cell
    0x0B: "notice",      # step_0 frame 4, then the mark if phase is 0
    0x0F: "knockout",    # clear_k3 when the actor is removed
    0x10: "pickup",      # pin_06a, do_6a, tail_41, kind_18, e0_60
    0x11: "cursor",      # a menu cursor or the item-7 toggle moved
    0x13: "hit",         # step_10, hits counted down
    0x16: "door",        # elevator steps 3, 5, C, and a map door opening
    0x18: "elev_stop",   # elevator step A, after the floor catches up
    0x19: "elev_slow",   # car.floor matches, and step 9 about to change floors
    0x1A: "gunfire",     # open_slot, the soldier's shot
    0x1B: "search_end", # phase 1 countdown reached 0, then phase clears
    0x24: "squeak",      # hamster_touch, and kind_8 when the Jerry 2 mouse is set down
    0x36: "heli_near",    # boss_heli on Snake's cell, screens 10h and up
    0x37: "heli_far",     # boss_heli elsewhere on screens 10h and up
    0x3A: "shot_silenced", # d634 with the suppressor, in place of shot
    0x17: "place",        # explosive, mine, or mat into a free slot
    0x5C: "refuse",       # a placement or use refused
    0x4D: "recover",      # heal_use (ration), bar_kind (rank up)
    0x1D: "mg_shot",      # open_slot while D800h is boss_metal_gear
    0x09: "punch",        # ahead_free (a punch into an open cell), fr_8b
    0x12: "crouch",       # begin_crouch, the end of slide_be and slide_4c
    0x22: "select",       # menu_close for a chosen item, discards, h7_d
    0x2F: "truck_move",   # truck ride, before the shake
    0x30: "truck_stop",   # truck ride, when the shake ends
    0x48: "damage_low",   # kind_c hit with hits at or above the line
    0x4E: "damage_high",  # kind_c hit with hits below the line
    0x23: "gas",          # Running Man's room, after text_8c79 (nerve gas)
    0x2E: "transceiver_cutoff",  # chk_77 at freq_idx 8; near_take on a truck entry
    0x26: "owl",         # the owl egg's third frame
    0x28: "tap_code",    # gate_de, gfx 2Ah screen 0; pairs 6-1 6-4 7-5 7-3 6-2
    0x34: "roadblock",   # roadblock_damage, each spent hit
    0x38: "sonar",       # sonar_begin and sonar_restart, a new square
    0x20: "sand",        # go_33 index 4, the squeaking sand step
    0x2A: "freq",        # freq_idx leaves 0, and again when it is 1
    0x40: "hurt",        # do_dc, a hit lands on the player
    0x42: "item_drop",   # a pin placed: kinds 3, 4, 7, 9, and script pin 28h
    0x45: "collapse",    # collapse_slot, a 32x32 floor starts to open
    0x33: "pusher",       # pusher_sound, the refuse bar on Zanzibar B2
    0x47: "hollow_wall",  # ahead_tail, a punch on a closed hollow wall
    0x61: "trash_land",  # refuse from the chute lands in front of the bar
    0x62: "wall_open",    # hollow_wall_open, a plastic explosive
    0x67: "gas_cloud",    # gas_cloud_start, a gas grenade bursts
    0x4F: "gas_mark",     # gas_mark_blink, the GAS sign
    0x5B: "glider_land",  # glider_descend, the hang glider comes down
    0x53: "sinking",   # class_tile on the swamp, and the prison-box sink
    0x56: "roadblock_break",  # roadblock_break, the fourth hit clears the line
    0x69: "elev_arrive", # c1_i, the blanked ride's screen comes back on
    0x5E: "drip",        # tick_gate, the basement water droplet
    0x41: "elev_move",   # elevator step 8, loops while the floor walks
}


class Machine(Z80):
    """Z80 plus the Konami SCC mapper, the AY ports and the SCC."""

    def __init__(self, rom: bytes, rate: int):
        super().__init__()
        self.rom = rom
        self.nbanks = len(rom) // BANK_SIZE
        self.bank = [0, 0, 0, 0]
        self.scc_on = False
        self.ay = AY(rate)
        self.scc = SCC(rate)
        self.latch = 0
        self.jumps: dict[int, int] = {}  # channel base -> first backward jump frame
        self.frame = 0
        for win, bank in enumerate((0x10, 0x11, 0x12, 0x13)):
            self.set_bank(win, bank)

    def set_bank(self, win: int, bank: int) -> None:
        bank %= self.nbanks
        self.bank[win] = bank
        base = 0x4000 + win * BANK_SIZE
        self.mem[base:base + BANK_SIZE] = self.rom[bank * BANK_SIZE:(bank + 1) * BANK_SIZE]

    def write8(self, addr: int, v: int) -> None:
        if addr < 0x4000 or addr >= 0xC000:
            self.mem[addr] = v
            return
        win = (addr - 0x4000) >> 13
        if (addr & 0x1800) == 0x1000:  # 5000h, 7000h, 9000h, B000h
            if win == 2:
                self.scc_on = (v & 0x3F) == 0x3F
            self.set_bank(win, v)
            return
        if win == 2 and self.scc_on and addr >= 0x9800:
            self.scc_write(addr & 0xFF, v)

    def scc_write(self, reg: int, v: int) -> None:
        scc = self.scc
        if reg < 0x80:
            w = reg >> 5
            if w < 4:
                scc.wave[w][reg & 31] = v
        elif reg < 0x8A:
            ch = (reg - 0x80) >> 1
            cur = scc.period[ch]
            if reg & 1:
                scc.period[ch] = (cur & 0xFF) | ((v & 0x0F) << 8)
            else:
                scc.period[ch] = (cur & 0xF00) | v
        elif reg < 0x8F:
            scc.vol[reg - 0x8A] = v & 0x0F
        elif reg == 0x8F:
            scc.enable = v & 0x1F

    def out(self, port: int, v: int) -> None:
        port &= 0xFF
        if port == 0xA0:
            self.latch = v & 0x0F
        elif port == 0xA1:
            self.ay.write(self.latch, v)

    # -- driver --------------------------------------------------------------
    def run_to_return(self, addr: int, **regs: int) -> None:
        for k, v in regs.items():
            self.r["bcdehl_a".index(k)] = v & 0xFF
        self.sp = 0xE000
        self.push(0x0100)
        self.pc = addr
        n = 0
        while self.pc != 0x0100:
            if self.pc == CMD_JUMP:
                self.note_jump()
            self.step()
            n += 1
            if n > 3_000_000:
                raise RuntimeError("driver ran away at %04X" % self.pc)

    def note_jump(self) -> None:
        base = self.ix
        if base not in CHAN_BASE:
            return
        de = self.de()
        target = self.rw(de + 1)
        if target <= de and base not in self.jumps:
            self.jumps[base] = self.frame

    def alive(self) -> list[int]:
        return [b for b in CHAN_BASE if self.mem[b] != 0]

    def start(self, sid: int) -> None:
        self.run_to_return(ENTRY_RESET)
        self.run_to_return(ENTRY_PLAY, a=sid)

    def tick(self) -> None:
        self.run_to_return(ENTRY_TICK)
        self.frame += 1


def header(rom: bytes, sid: int) -> tuple[int, int, list[int]] | None:
    """(channel mask, priority, stream pointers) of a song id, or None."""
    t = 0x11 * BANK_SIZE + (SONG_TABLE - 0x6000)
    ptr = rom[t + 2 * sid] | (rom[t + 2 * sid + 1] << 8)
    if not 0x6000 <= ptr < 0x8000:
        return None
    o = 0x11 * BANK_SIZE + (ptr - 0x6000)
    mask, pri = rom[o], rom[o + 1]
    n = bin(mask).count("1")
    ptrs = [rom[o + 2 + 2 * i] | (rom[o + 3 + 2 * i] << 8) for i in range(n)]
    return mask, pri, ptrs


def render(rom: bytes, sid: int, rate: int = 22050, sfx: bool = False,
           max_seconds: float | None = None, fade: float | None = None,
           ) -> tuple[bytes, dict]:
    """PCM (16-bit mono) of one song id and a few facts about it."""
    if max_seconds is None:
        max_seconds = 40.0 if sfx else 240.0
    if fade is None:
        fade = 0.15 if sfx else 3.0
    min_frames = int((1.5 if sfx else 0.0) * FRAME_HZ)
    m = Machine(rom, rate)
    m.start(sid)
    started = m.alive()
    spf = int(round(rate / FRAME_HZ))
    max_frames = int(max_seconds * FRAME_HZ)
    fade_frames = max(1, int(fade * FRAME_HZ))
    pcm = bytearray()
    stop_at = None
    looped = False
    fading = False
    ay, scc = m.ay, m.scc
    for frame in range(max_frames + fade_frames + 1):
        m.tick()
        if stop_at is None:
            alive = m.alive()
            if not alive:
                stop_at = frame + int(0.4 * FRAME_HZ)
            elif frame >= min_frames and all(b in m.jumps for b in alive):
                looped = fading = True
                stop_at = frame + fade_frames
            elif frame >= max_frames:
                fading = True
                stop_at = frame + fade_frames
        gain = 1.0
        if stop_at is not None:
            left = stop_at - frame
            if left <= 0:
                break
            if fading and left < fade_frames:
                gain = left / fade_frames
        buf = bytearray()
        for _ in range(spf):
            s = int((ay.sample() + scc.sample()) * gain)
            s = 32767 if s > 32767 else -32768 if s < -32768 else s
            buf += struct.pack("<h", s)
        pcm += buf
    facts = {
        "channels": len(started),
        "looped": looped,
        "seconds": len(pcm) / 2 / rate,
    }
    return bytes(pcm), facts


def _vorbis_args() -> list[str]:
    """libvorbis when ffmpeg has it, else ffmpeg's native encoder (stereo only)."""
    try:
        enc = subprocess.run(["ffmpeg", "-hide_banner", "-encoders"],
                             capture_output=True, text=True, check=True).stdout
    except (FileNotFoundError, subprocess.CalledProcessError):
        sys.exit("ffmpeg is needed to write .ogg files")
    if " libvorbis " in enc:
        return ["-ac", "1", "-c:a", "libvorbis", "-q:a", "4"]
    return ["-ac", "2", "-c:a", "vorbis", "-strict", "-2", "-b:a", "64k"]


def analyze(rom: bytes, sid: int, max_seconds: float = 300.0) -> dict:
    """Run the driver without synthesis: when it loops or ends."""
    m = Machine(rom, 8000)
    m.start(sid)
    n = len(m.alive())
    for frame in range(int(max_seconds * FRAME_HZ)):
        m.tick()
        alive = m.alive()
        if not alive:
            return {"channels": n, "end": frame / FRAME_HZ, "loop": None}
        if all(b in m.jumps for b in alive):
            return {"channels": n, "end": None, "loop": frame / FRAME_HZ,
                    "jumps": sorted(m.jumps.values())}
    return {"channels": n, "end": None, "loop": None}


def write_ogg(path: str, rate: int, pcm: bytes) -> None:
    os.makedirs(os.path.dirname(path), exist_ok=True)
    cmd = ["ffmpeg", "-y", "-loglevel", "error", "-f", "s16le", "-ar", str(rate),
           "-ac", "1", "-i", "-"] + _vorbis_args() + [path]
    subprocess.run(cmd, input=pcm, check=True)


def stem(sid: int, sfx: bool) -> str:
    names = SFX if sfx else TRACKS
    return "%02X_%s" % (sid, names.get(sid, "sfx" if sfx else "bgm"))


def kind(rom: bytes, sid: int) -> str:
    """'bgm' or 'sfx' by the channel mask in the song header."""
    h = header(rom, sid)
    if h is None:
        return "none"
    return "bgm" if bin(h[0]).count("1") >= 5 else "sfx"


def _job(args):
    sid, sfx, rate, out_dir, max_seconds = args
    rom = open(ROM, "rb").read()
    pcm, facts = render(rom, sid, rate, sfx, max_seconds)
    if not any(pcm):
        return sid, None, facts  # a stop/silence id: nothing to listen to
    path = os.path.join(out_dir, stem(sid, sfx) + ".ogg")
    write_ogg(path, rate, pcm)
    return sid, path, facts


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--sfx", action="store_true", help="render sound effects into snd/sfx/")
    ap.add_argument("--id", type=lambda s: int(s, 0), action="append",
                    help="song id (repeatable); the kind follows the header")
    ap.add_argument("--survey", action="store_true", help="list every id, no audio")
    ap.add_argument("--run", action="store_true",
                    help="with --survey: run the driver and report loop/end times")
    ap.add_argument("--rate", type=int, default=22050)
    ap.add_argument("--seconds", type=float, default=None, help="hard cap")
    ap.add_argument("-j", "--jobs", type=int, default=os.cpu_count() or 1)
    ap.add_argument("-o", "--out", default=None)
    args = ap.parse_args()

    if not os.path.isfile(ROM):
        sys.exit("no ROM: run make to produce MetalGear2.rom")
    rom = open(ROM, "rb").read()

    if args.survey:
        for sid in range(1, LAST_ID + 1):
            h = header(rom, sid)
            if h is None:
                print("%02X  -" % sid)
                continue
            if args.run:
                a = analyze(rom, sid)
                print("%02X  %s %d ch  end=%s loop=%s" % (
                    sid, kind(rom, sid), a["channels"],
                    "%.1f" % a["end"] if a["end"] is not None else "-",
                    "%.1f" % a["loop"] if a["loop"] is not None else "-"), flush=True)
                continue
            print("%02X  %s mask=%02X pri=%02X ptrs=%s" % (
                sid, kind(rom, sid), h[0], h[1], " ".join("%04X" % p for p in h[2])))
        return

    jobs = []
    ids = args.id if args.id else range(1, LAST_ID + 1)
    for sid in ids:
        k = kind(rom, sid)
        if k == "none":
            continue
        is_sfx = k == "sfx"
        if not args.id and is_sfx != args.sfx:
            continue
        out = args.out or (SFX_DIR if is_sfx else MUSIC)
        jobs.append((sid, is_sfx, args.rate, out, args.seconds))
    if not jobs:
        sys.exit("nothing to render")
    with Pool(args.jobs) as pool:
        for sid, path, facts in pool.imap_unordered(_job, jobs):
            if path is None:
                print("%02X  silent, skipped" % sid)
                continue
            print("%02X  %5.1fs  %d ch  %s  %s" % (
                sid, facts["seconds"], facts["channels"],
                "loop" if facts["looped"] else "once",
                os.path.relpath(path, ROOT)))


if __name__ == "__main__":
    main()
