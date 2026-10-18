# Metal Gear 2: Solid Snake (MSX2) — disassembly

A work-in-progress, **byte-exact and reassemblable** disassembly of Konami's
*Metal Gear 2: Solid Snake* (1990) for the MSX2 — a 512 KiB Konami SCC MegaROM.
The SHA-1 is the No-Intro Japanese cartridge.

```sh
make verify     # assemble, then SHA-1 check against MetalGear2.sha1
make coverage   # local Shields JSON under generated/badges/
```

Need **sjasmplus** at `tools/sjasmplus` (`tools/workbench/bin/install-sjasmplus`).
ROM dump is gitignored; the SHA-1 is committed. Workbench: `tools/workbench`
(MSXDAW submodule).

See `docs/game-notes.md` and `docs/progress.md`.
