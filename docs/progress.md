# Metal Gear 2 — progress

Retail Japanese dump verified (No-Intro SHA-1). Scaffold assembles and `make verify` matches.

Bank 0 (`banks/bank00.asm`) is the fixed page at `4000h`: cartridge header, `init`, `h_stke`, and the SCC pagers. Its two `sub_424dh` word tables and the `(0ca4ah)` byte maps in front of them are labelled. Banks 1–3 are `banks/banks_123.asm` at `6000h` / `8000h` / `A000h`. Banks 4–5 are `banks/banks_45.asm` at `8000h` / `A000h` (`MODULE banks_45`, since that range is already used by banks 2–3).

Triplets `18–1A`, `20–22`, and `23–25` are graphics and pointer tables, still `INCBIN`.

Next code windows: pair `0D/0E`, page-`6000` bank `0C`, and the `A000`-only banks `06–0B` and `0F`. Banks `10–17`, `37`, and `3B` still have no static pager.
