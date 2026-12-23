#!/usr/bin/env python3
"""List operands in banks/*.asm that are still numbers and should be names.

  raw-call   call/jp/jr/djnz to a number (BIOS and the C000h+ copies excepted, and 8000h,
             which is the save cartridge's entry)
  relative   a jump to $+n or $-n
  known-ram  (NNNNh) where banks/ram.inc names that address

Prints one line each and exits 1 when there are any. Run it with `make verify`
after an edit that adds code: a raw target is how a wrong bank goes unnoticed.
"""
import glob
import re
import sys

RAW = re.compile(r"^\s*(?:\w+:\s*)?(?:call|jp|jr|djnz)\s+(?:\w+,)?0([4-9ab][0-9a-f]{3})h\s*$")
REL = re.compile(r"\b(?:call|jp|jr|djnz)\s.*\$\s*[+-]")
MEM = re.compile(r"\(0([c-f][0-9a-f]{3})h\)")


def ram_names(path="banks/ram.inc"):
    names = {}
    for m in re.finditer(r"^(\w+):\s+equ\s+0x([0-9A-Fa-f]{4})\b", open(path).read(), re.M):
        names.setdefault(int(m[2], 16), m[1])
    return names


def main():
    ram = ram_names()
    found = 0
    for path in sorted(glob.glob("banks/*.asm")):
        for no, line in enumerate(open(path), 1):
            code = line.split(";")[0].rstrip()
            why = None
            m = RAW.match(code)
            if m and m[1] != "8000":
                why = "raw-call"
            elif REL.search(code):
                why = "relative"
            else:
                m = MEM.search(code)
                if m and int(m[1], 16) in ram:
                    why = f"known-ram {ram[int(m[1], 16)]}"
            if why:
                found += 1
                print(f"{path}:{no}: {why}: {code.strip()}")
    print(f"{found} raw operands", file=sys.stderr)
    return 1 if found else 0


if __name__ == "__main__":
    sys.exit(main())
