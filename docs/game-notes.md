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

Triplets `18–1A`, `20–22`, and `23–25` are graphics and pointer tables. They stay `INCBIN` until a consumer is named. `pager_index` (`CA4Ah`) indexes a 20-byte map in bank 0 (`l4c77h`, `gfx18_map`); the byte selects a pager from the word table in front of that map. `page_gfx18` pages triplet `18` first. A map byte of 0 leaves `18–1A` mapped, 1 pages pair `1B`, 2 pages pair `1D`, and 3 pages bank `1F` at `A000h`. `draw_60` draws 8 by 8 cells from a list into VRAM at `60xxh`, with address bit 16 set. `FFh` ends the list. `DE` is the nibble-map word table.

`pos0` (`CB03h`) and `pos1` (`CB05h`) are the two axes of one position. `load_pos` returns them in E and D. `clamp_pos0` forces `pos0` into `11h`..`BFh` and `clamp_pos1` forces `pos1` into `09h`..`B7h` (each span is `0AEh`). `handler_index` (`CB00h`) selects an entry in `jt_a216`.

`screen_id` (`CA4Bh`) is the middle byte of a 3-byte location key, `(pager_index, screen_id, handler_index)`, matched by `sub_9643h`. `dir` (`CB0Eh`) is 1..4: pos0 low, pos0 high, pos1 low, pos1 high. `edge_id` (`CA41h`) stores that same code when the edge is crossed, or 0.

`pos0_frac` (`CB02h`) and `pos1_frac` (`CB04h`) are the low bytes of those positions; `pos0` and `pos1` are the high bytes. `add_pos0` and `add_pos1` add `DE` into the 16-bit word. `idx0` (`CA4Ch`) and `idx1` (`CA4Dh`) are indexes added to `0A727h + pager_index*8`. `split_nibbles` fills them from the two nibbles of the byte `CA76h` selects at `0BE63h` (high nibble in `idx0`). `moved` (`CB0Fh`) is set when a step snaps position or takes an edge. `hold` (`CB16h`) makes the step and handler paths return. `phase` (`CA5Fh`) is 0, 1, or >=2; bank 4's opening call runs only when it is 1. `phase_refresh` draws the frame on phase 0 when `frame_done` is 0, and refreshes both VRAM pages. Any other phase refreshes the other page and fills a `38h` square of `FFh` there, at (`C4h`, `17h`). `fill_ee` paints that square color `EEh` on the page that is not `vram_page`. `redraw` turns the display off, clears the sprites, rebuilds the screen, and turns the display back on. `idx0` is saved across it. `gfx_id` 0 loads the map for `screen_id`. `phase_strip` copies a column from `vram_page` onto the other page when phase is 0, using `ymmm` (command `E0h`) at X `C2h`, Y `16h`, height `3Ch`. Any other phase draws the frame and refreshes the other page. `load_gfx` unpacks the graphics for `pager_index` and `screen_id`. The list at `6000h` is pairs of screen id and stream index, ended by `FFh`. No match uses stream 1, unpacked to `FA00h`.

`vram_page` (`CA42h`) is the DY high byte of `hmmv` (command `C0h`). `lmmm` (command `90h`) copies a rectangle; `add_de_a` adds `A` to `DE`. `hline` and `vline` are axis-aligned `LINE` commands (`70h`): `H` is X, `L` is Y, `A` is the Y page, `B` is the pixel count, and `C` is the color. `draw_frame` uses them to draw a `3Ah` by `3Ah` grid in color `0Dh` on the other `vram_page`, from X `C3h` and Y `16h`. `phase` 0 also draws the interior lines, `13h` apart. `draw_bar` clears a 3-pixel bar at (`10h`, `CBh`) to color 0, width `bar_width`, then paints `bar_level` with byte `AAh`. `phase` 0 stops there. `tile_blit` is an 8 by 8 transparent copy from the tile sheet on page 3 onto `vram_page`. `A` is the tile, and `DE` is the destination. `grid_copy` copies a grid of those 8 by 8 tiles from page 2, source Y band `C0h`, with command `D0h`. `B` is the row count and `C` the column count. `clear_page` issues `hmmv` in color 0 across 256 by 256 at DX 0, DY low 0. `D` is DY high. `vram_write` copies `BC` bytes from `HL` to VRAM at `DE`; bit 0 of `A` is address bit 16. `screen_off` blanks the display and disables sprites. `screen_on` brings both back. `unpack` expands the stream at `DE` into `HL`: a control byte of 0 ends it, bit 7 clear repeats the next byte, and bit 7 set copies the following bytes. `unpack_vram` sends that stream to VRAM. A control byte of `80h` is a new page byte and VRAM address, and bit 0 of `C` reverses each data byte. `vram_addr_w` and `vram_addr_r` set that address; bit 0 of `A` is address bit 16. `RG1SAV` and `RG8SAV` are the BIOS copies of VDP registers 1 and 8, and these routines leave the copies unchanged. Writers store 0 or flip bit 0. `gfx_id` (`CA76h`) indexes the word table at `64B6h` and the byte at `0BE63h`; a packed load keeps the low 6 bits, and the checkpoint saves it beside `pager_index`. `cell0` (`CA50h`) and `cell1` (`CA51h`) are a small coordinate pair. `sub_8100h` matches them to `actor.cell0`/`actor.cell1`. `sub_b230h` treats a difference under 2 against `mark.cell0`/`mark.cell1` as a hit. `busy` (`CB3Ch`) is a 0/1 flag. Handler dispatch returns when it is set, and one path turns on `CB14h` when it is set.

`stub_ptr` (`CA19h`) points at an `ld a,imm` / `jp 0C340h` stub. `sub_7c85h` stores a new stub and runs the `F4h` stub, or runs the `F3h` stub when the pointer is unchanged. `near_id` (`CA65h`) is the hotspot byte stored when `pos0` is within 8 and `pos1` within 16; callers branch when it is nonzero. `lim0` (`CA4Eh`) and `lim1` (`CA4Fh`) are the two compare bytes `apply_idx` writes: bytes below `81h` use `lim0`, and the rest use `lim1`. `map_blocked` uses that split on the tile at `HL` and returns carry when the tile is at or above the limit. `map_addr` turns those pixels into an address: `H>>3` is the column, `L>>3` is the row, stride 24, base `DD00h` or `E500h`. `load_map` fills the `DD00h` map, 24 by 24, from 36 tile ids. `B` is the screen index. `tile_ptr` is the base of the 16-byte tiles. `draw_map` draws that map from (0, 0), one 8 by 8 `hmmm` (command `D0h`) per cell, from page 2 onto the other `vram_page`. `draw_map_page` draws it onto `vram_page`.

`sprite_color` (`DA00h`) is 32 slots of 16 color bytes, and `sprite_attr` (`DC00h`) follows it. `sprite_attr` is 32 slots of 4. Byte 0 is Y, and `E0` means the slot is empty. `clear_sprites` fills all 128 bytes with `E0`. The upload bumps a Y of `D8h` so it does not end the sprite list. `upload_sprites` copies both tables to VRAM at `sat_color` (`CA0Ch`): `200h` color bytes, then the `80h` attribute bytes. `sub_67cdh` points `sat_color` at `F000h` or `F400h` and `sat_attr` (`CA0Eh`) at `F200h` or `F600h`. `clear_sat` writes the same `E0` fill to both of those attribute copies. `vram_fill` is the byte fill those copies use.

`tick` (`CA03h`) increments on the `CA00h` dispatch. Its low 2 bits gate one path, and it is mixed with `R`. `seq_id` (`CA01h`) is the index within that mode. `0` runs the live frame. It is cleared when the mode changes and incremented to advance. Mode 5 dispatches `jt_7400` on it (13 entries). `4` pages pair `30`; any other value pages pair `32`.

`input` (`CA08h`) is the held controls, `1` = pressed. Bits: `0` up, `1` down, `2` left, `3` right, `4` trigger A, `5` trigger B. Trigger A is space or joystick A. Trigger B is M, N, or joystick B. `input_edge` (`CA07h`) is the rising edge. Bank `06` ORs the joystick with the keyboard. The copy in bank `3F` is the keyboard alone, and maps M but not N.

`func` (`CA0Ah`) is F1–F5 and Return, held, with the same edge split in `func_edge` (`CA09h`). Bits `0`–`4` are F1–F5. Bit `5` is Return.

`active_id` (`CB21h`) is the 1-based index of the 4-byte record at `D638h`. `0` means none. `sub_be93h` addresses that record with `dec a` / `*4`. Use decrements its BCD count and clears the index when the record is empty. `2` skips part of the live frame, and one path then stores `0Ch` in `seq_id` instead of clearing it. `0Ah` rewrites an actor within `30h` on both axes. Values `14h`–`16h` collapse to `11h`, `17h`–`19h` to `12h`, and `1Ah`–`1Ch` to `13h`.

`held_id` (`CB20h`) is the 1-based index of the 4-byte BCD record at `D600h`. `0` means none. `D600h` holds 14 of those records, up to `D638h`. Bank 2 dispatches `jt_800c` on it (24 entries, index base 1) with `IX` on the actor at `CB80h`. The picker copies `D704h` here, and one path stores `1`. Use decrements the BCD count and clears the index when the record is empty, except values `1` and `2`.

`actor` (`banks/ix.inc`) is the slot layout at `CE00h` (24 × `40h`), `D800h` (4 × `20h`), `D460h` (6 × `10h`), `CB80h` (6 × `10h`), and `CC00h` (8 × `10h`). `kind` 0 is empty. `pos0` and `pos1` are the high bytes, with the fraction in the byte before each. `dpos0` and `dpos1` are added into those words. `move` 0 means still; bit 0 selects the `pos0` delta, and clear selects the `pos1` delta. `frame` indexes the sprite tables, and bit 7 selects which table. `timer` and `wait` count down. `kept_state`/`kept_move` restore together. `saved_state`/`saved_move`/`saved0`/`saved1` are the other snapshot, restored with the position. `mark` is the 8-byte record at `DF80h` (8 slots): `flags` 0 is empty, `step` runs 0..2, `delay` reloads with 3, and `cell0`/`cell1` are the hotspot. `f800rec` is the 4-byte record `walk_f800` walks from `BF0Ah`. `unpack_walk` unpacks the stream at `DE` to VRAM at `HL`, then walks the `f800rec` list that follows the stream's terminating 0. `pin` is the 4-byte slot at `D7C0h` (4 slots): `kind` 0 is empty, and `coord_l`/`coord_h` carry a flag in bit 0 and a coordinate in the even value. `E280h` is filled from a 4-byte table (byte 0 is a 1-based index, byte 1 is 0, bytes 3..6 are the entry) and `CC80h` is 16 slots of 8 whose walker only tests byte 0. Neither has a second use in this window.

`tile_kind` (`CB3Fh`) classifies the tile at `pos0`/`pos1`: 1 for tiles `90h`..`B3h`, 2 for `B8h`..`DBh`, and 0 otherwise, then incremented when `CAAAh` is set. `op_id` (`CB01h`) indexes the `dispatch_a` tables in bank `0C` (15 entries) and is compared with `2`, `4`, `0Bh`, and `0Ch`.

Single-page wrappers cover `06–0C`, `0F`, `1F`, `36`, and `38` (the other single-page calls are the first or second bank of a pair or triplet above). Banks `10–17`, `37`, and `3B` have no static wrapper. Bank `10` contains the SCC enable write (`3Fh` to `9000h`).
