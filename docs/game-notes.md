# Metal Gear 2: Solid Snake — notes

MSX2, Konami, 1990. 512 KiB Konami SCC MegaROM (64 × 8 KiB).

## Dump

`MetalGear2.sha1` is the No-Intro dump **Metal Gear 2 - Solid Snake (Japan)**:

| | |
|---|---|
| size | 524288 |
| SHA-1 | `af567ea6e27912d6d5bf1c8e9bc18e9b393fd1ab` |
| SHA-256 | `43b7fab533abeb87313919ec1fc7bc732d7b0ebfacede1e4f89d8295160384f2` |
| CRC32 | `18b1f34b` |

That is the retail Japanese cartridge, not a hack. The same SHA-1 is the base the English fan translation and the FRS turbo/jukebox patches apply to, so a patched file would not match. It is also not the demo (`dcee5080`) and not the Wii Virtual Console extracts (different SHA-1s). The developer-menu `RET` at file offset `0x7F801` is still `C9`.

`AB` init is `0x402E`. Mapper stores are Konami SCC (`5000` / `7000` / `9000` / `B000`). See `docs/probe.md`.

## Boot

Bank 0 is mapped at `4000h`. `init` returns to the BIOS after installing `H.STKE` as an inter-slot call to `h_stke`. That routine saves the BIOS `H.TIMI` hook, leaves both `H.KEYI` and `H.TIMI` as `RET` while it starts up, then points `H.KEYI` at a RAM copy and spins.

Startup writes banks 0, 1, 2, 3 to `5000h` / `7000h` / `9000h` / `B000h` and mirrors them at `bank_4000`–`bank_a000`. `sub_5ff1h` ends on the last byte of bank 0 and continues at `slot_page2` (`6000h`), which enables the cartridge slot in page 2 through `ENASLT` and returns to `h_stke`. `cart_slot` (`6011h`) rebuilds that slot id and stores it at `cart_slot_id`.

## Paging

`5000h` is written once, with bank 0, so page `4000h` stays bank 0. `page_123` maps banks 1, 2, 3 to `6000h` / `8000h` / `A000h` (`banks/banks_123.asm`).

`page_triplet` maps A, A+1, A+2 onto those three pages. Static triplets: `01–03`, `18–1A`, `20–22`, `23–25`.

`page_pair` maps A, A+1 onto `8000h` / `A000h`. Static pairs: `04/05` (`banks/banks_45.asm`), `0D/0E`, `1B/1C`, `1D/1E`, `24/25`, `26/27`, `28/29`, `2A/2B`, `2C/2D`, `2E/2F`, `30/31`, `32/33`, `34/35`, `39/3A`, `3C/3D`, `3E/3F`. `page_pair_in_a` takes the first bank in A, so further pairs are chosen at runtime.

Triplets `18–1A`, `20–22`, and `23–25` are graphics and pointer tables. They stay `INCBIN` until a consumer is named. `(0ca4ah)` indexes a 20-byte map in bank 0 (`l4c77h`, `l545ch`); the byte selects a pager from the word table in front of that map.

Single-page wrappers cover `06–0C`, `0F`, `1F`, `36`, and `38` (the other single-page calls are the first or second bank of a pair or triplet above). Banks `10–17`, `37`, and `3B` have no static wrapper. Bank `10` contains the SCC enable write (`3Fh` to `9000h`).
