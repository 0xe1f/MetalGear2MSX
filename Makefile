# MetalGear2 (MSXDAW) disassembly build.
#
#   make            assemble MetalGear2.asm -> MetalGear2.rom
#   make verify     SHA-1 check against MetalGear2.sha1
#   make coverage   Shields.io JSON under generated/badges/ (does not edit README)
#   make banks      extract leftover 8 KiB bins / drop migrated ones
#   make music      BGM Ogg files in snd/music/ (runs the game's sound driver)
#   make sfx        SFX Ogg files in snd/sfx/
#   make gfx        Zone sheets, fonts, sprites, pictures, effects, and what is unused
#
# Prerequisite: tools/sjasmplus (tools/workbench/bin/install-sjasmplus)

include tools/workbench/make/game.mk

SRC      := MetalGear2.asm
OUT      := MetalGear2.rom
SHA1FILE := MetalGear2.sha1

# Needs MetalGear2.rom (make). music and sfx also need ffmpeg.
.PHONY: banks music sfx gfx
banks:
	tools/workbench/msx/split-rom.sh

music:
	python3 tools/psgplay.py

sfx:
	python3 tools/psgplay.py --sfx

gfx:
	python3 tools/maps.py
	python3 tools/tiles.py
	python3 tools/fonts.py
	python3 tools/sprites.py
	python3 tools/pictures.py
	python3 tools/unused.py
	python3 tools/effects.py
	python3 tools/scenes.py
