# Metal Gear 2: Solid Snake (MSX2) — disassembly

[![verify](https://github.com/0xe1f/MetalGear2MSX/actions/workflows/verify.yml/badge.svg)](https://github.com/0xe1f/MetalGear2MSX/actions/workflows/verify.yml)
[![in source](https://img.shields.io/endpoint?style=flat&url=https://raw.githubusercontent.com/0xe1f/MetalGear2MSX/badges/in-source.json)](https://github.com/0xe1f/MetalGear2MSX/actions/workflows/verify.yml)
[![named](https://img.shields.io/endpoint?style=flat&url=https://raw.githubusercontent.com/0xe1f/MetalGear2MSX/badges/named.json)](https://github.com/0xe1f/MetalGear2MSX/actions/workflows/verify.yml)
[![op comments](https://img.shields.io/endpoint?style=flat&url=https://raw.githubusercontent.com/0xe1f/MetalGear2MSX/badges/op-comments.json)](https://github.com/0xe1f/MetalGear2MSX/actions/workflows/verify.yml)
[![sub comments](https://img.shields.io/endpoint?style=flat&url=https://raw.githubusercontent.com/0xe1f/MetalGear2MSX/badges/sub-comments.json)](https://github.com/0xe1f/MetalGear2MSX/actions/workflows/verify.yml)

> This project is a human-guided, largely AI-executed workflow.

A work-in-progress, **byte-exact and reassemblable** disassembly of Konami's
*Metal Gear 2: Solid Snake* (1990) for the MSX2 — a 512 KiB Konami SCC
MegaROM. The SHA-1 is the No-Intro Japanese cartridge. The game was released
in Japan only, and almost all of its text is Japanese.

The goal is a readable, commented, buildable source that reproduces the original
ROM exactly, so the game can be understood and modified.

## What's here

```
MetalGear2.asm      master file: stitches paging windows into the ROM image
MetalGear2.sha1     SHA-1 of the original 512 KiB ROM (`make verify`)
banks/              one file per paging window
  bank_00.asm       bank 0, fixed page at 4000h (header, init, SCC pagers)
  bank_*.asm        the other windows, a single bank or a pair mapped together
  font.inc          dialogue tiles and the box controls (newline, wait_key, …)
  bios.inc          MSX BIOS entry points
  ram.inc           named work RAM
  ix.inc            IX layouts (actor, mark, f800rec)
  msx.sym           symbols regen reads
tools/              game-specific helpers
  psgplay.py        plays the ROM's BGM and SFX
  workbench/        MSXDAW submodule (regen, romscan, coverage)
docs/               reverse-engineering notes (game-notes.md, progress.md, probe.md)
music/              BGM catalogue (Ogg; `make music`)
sfx/                SFX catalogue (Ogg; `make sfx`)
Makefile            build / verify
```

Every bank assembles from labelled `.asm`. Leftover `INCBIN` is gone.

## Building

You need **sjasmplus**, built from source
([z00m128/sjasmplus](https://github.com/z00m128/sjasmplus)) and placed at
`tools/sjasmplus` (`tools/workbench/bin/install-sjasmplus`). No original ROM
is required to assemble or verify. Bank regen, coverage, and the sound
catalogue use the `tools/workbench` submodule.

After a clone with the submodule, link generic agent skills into this repo
(not `~/.cursor/skills`):

```sh
tools/workbench/bin/install-skills
make verify     # assemble, then SHA-1 check against MetalGear2.sha1
make coverage   # local Shields JSON under generated/badges/
make music      # BGM Ogg files in music/
make sfx        # SFX Ogg files in sfx/
```

`make` alone produces `MetalGear2.rom` in the repo root (gitignored).
`MetalGear2.sha1` is the SHA-1 of the original 512 KiB ROM; `make verify`
rebuilds and confirms the output matches it.

The coverage badges above read JSON from the `badges` branch, which CI
publishes on a push to the default branch. Until that branch exists they
show as invalid.

## How it works

512 KiB is 64 × 8 KiB banks (Konami SCC). Bank 0 stays at `4000h`–`5FFFh`.
The other windows are mapped at `6000h`, `8000h`, and `A000h` by writes to
`5000h`, `7000h`, `9000h`, and `B000h`. Writing `3Fh` to `9000h` enables the
SCC at `9800h`. Banks are converted from raw binary into commented
disassembly one window at a time, and after every change the ROM is rebuilt
and SHA-1 checked so it stays byte-for-byte identical.

Dialogue tiles are digits, A–Z, hiragana, katakana, and punctuation. The
`text` macro in `banks/font.inc` writes those as readable strings and emits
the original tile bytes (a space is tile `00h`). The box controls are
`newline`, `wait_key`, `wait_type`, `end_key`, and `end_delay`. A `kanji`
byte plus the next byte indexes the 128 glyphs at `glyphs_badb`; those
glyphs are labelled and not yet read. `76h`–`7Fh` and `D4h`–`DFh` are
dictionary macros, so they stay `defb`.

See `docs/game-notes.md` for reverse-engineering notes and `docs/progress.md`
for current status and next steps.

## License

Original work in this repository (tools, comments, documentation, labels,
and project structure) is licensed under the Apache License, Version 2.0.
See [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).

*Metal Gear 2: Solid Snake* is © 1990 Konami. This project does not
relicense the original game, ROM, graphics, or music.
