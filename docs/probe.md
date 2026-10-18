# Probe

ROM: `/Users/akop/code/MetalGear2/MetalGear2.rom`

- size: 524288 bytes (512 KiB)
- sha1: `af567ea6e27912d6d5bf1c8e9bc18e9b393fd1ab`
- 8 KiB banks: 64
- MSX `AB` header at bank 0; init=0x402e
- bytes at CPU 0x7FFD-0x7FFF (file 0x3FFD): 288018 (Konami RC BCD + 0xAA often ends a 16K page)
- `ld (nn),a` hits at mapper-select addresses:
  - `0x5000` x7  (konami-scc page 4000-5FFF / bank select)
  - `0x7000` x9  (konami-scc / ascii8 / ascii16 page 6000-7FFF or 8000-9FFF)
  - `0x8000` x1  (konami4 page 8000-9FFF / bank select)
  - `0x9000` x18  (konami-scc page 8000-9FFF / bank select (3F enables SCC))
  - `0xb000` x12  (konami-scc page A000-BFFF / bank select)
- mapper guess: **konami-scc** (SCC-unique=37, Konami4-unique=1, ASCII8-unique=0)
- SCC enable sequence `ld a,3Fh / ld (9000h),a`: yes (file offset 0x20205)
