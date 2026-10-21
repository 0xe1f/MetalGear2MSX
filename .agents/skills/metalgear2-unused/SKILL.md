---
name: metalgear2-unused
description: >-
  Record present-but-unselected material for this ROM in docs/UNUSED.md.
  Use when a dictionary slot, speaker id, table entry, string, or other
  well-formed data is never selected, or when annotating dialogue, speaker
  ids, or pairs 30/31 and 32/33.
---

# Unused findings

`docs/UNUSED.md` lists material that is in this ROM, well-formed, and never
selected. Read it with `docs/game-notes.md`. Game notes win on addresses.

When a check confirms a new one, add an entry in that same edit. One heading
per finding:

- what the bytes are (label, address, bank)
- which consumer would take them
- what was searched and does not select them
- what the ROM does not show beyond that

`unrefd_XXXX` stays in the bank file. Those are bytes no traced table
reaches. Do not move them here, and do not delete either kind.

An entry that only says "cut content" is not done. The bytes decide.
