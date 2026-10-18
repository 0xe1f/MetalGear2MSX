# MetalGear2 (MSXDAW) disassembly build.
#
#   make            assemble MetalGear2.asm -> MetalGear2.rom
#   make verify     SHA-1 check against MetalGear2.sha1
#   make coverage   Shields.io JSON under generated/badges/ (does not edit README)
#   make banks      extract leftover 8 KiB bins / drop migrated ones
#
# Prerequisite: tools/sjasmplus (tools/workbench/bin/install-sjasmplus)

include tools/workbench/make/game.mk

SRC      := MetalGear2.asm
OUT      := MetalGear2.rom
SHA1FILE := MetalGear2.sha1

.PHONY: banks
banks:
	tools/workbench/msx/split-rom.sh
