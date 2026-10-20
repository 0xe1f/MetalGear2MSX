; ===========================================================================
;  Metal Gear 2: Solid Snake (MSX2, Konami, 1990).
;  512 KiB Konami SCC MegaROM, 64 x 8 KiB banks.
;  Switch ports: 5000h (4000-5FFF), 7000h (6000-7FFF), 9000h (8000-9FFF),
;  B000h (A000-BFFF). Writing 3Fh to 9000h enables the SCC at 9800h.
;  Boot maps banks 0, 1, 2, 3 onto those four pages. bank_01_02_03 is that
;  window at 6000h. bank_04_05 is the 8000h pair. Confirmed origins are bank_org
;  in workbench.cfg. An INCBIN bank stays PHASE'd at 4000h+(n%4)*2000h.
; ===========================================================================

    OUTPUT "MetalGear2.rom"
    ORG 0x0000

    INCLUDE "banks/bios.inc"
    INCLUDE "banks/ram.inc"
    INCLUDE "banks/ix.inc"

; --- bank 00 ---
    PHASE 0x4000
    INCLUDE "banks/bank_00.asm"
    DEPHASE

; --- banks 1-3 @ 6000h ---
    PHASE 0x6000
    INCLUDE "banks/bank_01_02_03.asm"
    DEPHASE

; --- banks 4-5 @ 8000h ---
    MODULE bank_04_05
    PHASE 0x8000
    INCLUDE "banks/bank_04_05.asm"
    DEPHASE
    ENDMODULE

; --- bank 06 @ A000h ---
    MODULE bank_06
    PHASE 0xA000
    INCLUDE "banks/bank_06.asm"
    DEPHASE
    ENDMODULE

; --- bank 07 @ A000h ---
    MODULE bank_07
    PHASE 0xA000
    INCLUDE "banks/bank_07.asm"
    DEPHASE
    ENDMODULE

; --- bank 08 @ A000h ---
    MODULE bank_08
    PHASE 0xA000
    INCLUDE "banks/bank_08.asm"
    DEPHASE
    ENDMODULE

; --- bank 09 @ A000h ---
    MODULE bank_09
    PHASE 0xA000
    INCLUDE "banks/bank_09.asm"
    DEPHASE
    ENDMODULE

; --- bank 0A @ A000h ---
    MODULE bank_0a
    PHASE 0xA000
    INCLUDE "banks/bank_0a.asm"
    DEPHASE
    ENDMODULE

; --- bank 0B @ A000h ---
    MODULE bank_0b
    PHASE 0xA000
    INCLUDE "banks/bank_0b.asm"
    DEPHASE
    ENDMODULE

; --- bank 0C @ 6000h ---
    MODULE bank_0c
    PHASE 0x6000
    INCLUDE "banks/bank_0c.asm"
    DEPHASE
    ENDMODULE

; --- bank 0D @ 8000h ---
    MODULE bank_0d
    PHASE 0x8000
    INCLUDE "banks/bank_0d.asm"
    DEPHASE
    ENDMODULE

; --- bank 0E @ A000h ---
    MODULE bank_0e
    PHASE 0xA000
    INCLUDE "banks/bank_0e.asm"
    DEPHASE
    ENDMODULE

; --- bank 0F @ A000h ---
    MODULE bank_0f
    PHASE 0xA000
    INCLUDE "banks/bank_0f.asm"
    DEPHASE
    ENDMODULE

; --- bank 10h @ 4000h ---
    MODULE bank_10
    PHASE 0x4000
    INCLUDE "banks/bank_10.asm"
    DEPHASE
    ENDMODULE

; --- bank 11 ---
    PHASE 0x6000
    INCBIN "banks/bank_11.bin"
    DEPHASE

; --- bank 12 ---
    PHASE 0x8000
    INCBIN "banks/bank_12.bin"
    DEPHASE

; --- bank 13 ---
    PHASE 0xA000
    INCBIN "banks/bank_13.bin"
    DEPHASE

; --- bank 14 ---
    PHASE 0x4000
    INCBIN "banks/bank_14.bin"
    DEPHASE

; --- bank 15 ---
    PHASE 0x6000
    INCBIN "banks/bank_15.bin"
    DEPHASE

; --- bank 16 ---
    PHASE 0x8000
    INCBIN "banks/bank_16.bin"
    DEPHASE

; --- bank 17 ---
    PHASE 0xA000
    INCBIN "banks/bank_17.bin"
    DEPHASE

; --- bank 18 ---
    PHASE 0x4000
    INCBIN "banks/bank_18.bin"
    DEPHASE

; --- bank 19 ---
    PHASE 0x6000
    INCBIN "banks/bank_19.bin"
    DEPHASE

; --- bank 1A ---
    PHASE 0x8000
    INCBIN "banks/bank_1a.bin"
    DEPHASE

; --- bank 1B ---
    PHASE 0xA000
    INCBIN "banks/bank_1b.bin"
    DEPHASE

; --- bank 1C ---
    PHASE 0x4000
    INCBIN "banks/bank_1c.bin"
    DEPHASE

; --- bank 1D ---
    PHASE 0x6000
    INCBIN "banks/bank_1d.bin"
    DEPHASE

; --- bank 1E ---
    PHASE 0x8000
    INCBIN "banks/bank_1e.bin"
    DEPHASE

; --- bank 1F ---
    PHASE 0xA000
    INCBIN "banks/bank_1f.bin"
    DEPHASE

; --- bank 20 ---
    PHASE 0x4000
    INCBIN "banks/bank_20.bin"
    DEPHASE

; --- bank 21 ---
    PHASE 0x6000
    INCBIN "banks/bank_21.bin"
    DEPHASE

; --- bank 22 ---
    PHASE 0x8000
    INCBIN "banks/bank_22.bin"
    DEPHASE

; --- bank 23 ---
    PHASE 0xA000
    INCBIN "banks/bank_23.bin"
    DEPHASE

; --- bank 24 ---
    PHASE 0x4000
    INCBIN "banks/bank_24.bin"
    DEPHASE

; --- bank 25 ---
    PHASE 0x6000
    INCBIN "banks/bank_25.bin"
    DEPHASE

; --- bank 26 ---
    PHASE 0x8000
    INCBIN "banks/bank_26.bin"
    DEPHASE

; --- bank 27 ---
    PHASE 0xA000
    INCBIN "banks/bank_27.bin"
    DEPHASE

; --- bank 28 ---
    PHASE 0x4000
    INCBIN "banks/bank_28.bin"
    DEPHASE

; --- bank 29 ---
    PHASE 0x6000
    INCBIN "banks/bank_29.bin"
    DEPHASE

; --- bank 2A ---
    PHASE 0x8000
    INCBIN "banks/bank_2a.bin"
    DEPHASE

; --- bank 2B ---
    PHASE 0xA000
    INCBIN "banks/bank_2b.bin"
    DEPHASE

; --- bank 2C ---
    PHASE 0x4000
    INCBIN "banks/bank_2c.bin"
    DEPHASE

; --- bank 2D ---
    PHASE 0x6000
    INCBIN "banks/bank_2d.bin"
    DEPHASE

; --- bank 2E ---
    PHASE 0x8000
    INCBIN "banks/bank_2e.bin"
    DEPHASE

; --- bank 2F ---
    PHASE 0xA000
    INCBIN "banks/bank_2f.bin"
    DEPHASE

; --- bank 30 ---
    PHASE 0x4000
    INCBIN "banks/bank_30.bin"
    DEPHASE

; --- bank 31 ---
    PHASE 0x6000
    INCBIN "banks/bank_31.bin"
    DEPHASE

; --- bank 32 ---
    PHASE 0x8000
    INCBIN "banks/bank_32.bin"
    DEPHASE

; --- bank 33 ---
    PHASE 0xA000
    INCBIN "banks/bank_33.bin"
    DEPHASE

; --- bank 34 ---
    PHASE 0x4000
    INCBIN "banks/bank_34.bin"
    DEPHASE

; --- bank 35 ---
    PHASE 0x6000
    INCBIN "banks/bank_35.bin"
    DEPHASE

; --- bank 36 ---
    PHASE 0x8000
    INCBIN "banks/bank_36.bin"
    DEPHASE

; --- bank 37 ---
    PHASE 0xA000
    INCBIN "banks/bank_37.bin"
    DEPHASE

; --- bank 38 ---
    PHASE 0x4000
    INCBIN "banks/bank_38.bin"
    DEPHASE

; --- bank 39 ---
    PHASE 0x6000
    INCBIN "banks/bank_39.bin"
    DEPHASE

; --- bank 3A ---
    PHASE 0x8000
    INCBIN "banks/bank_3a.bin"
    DEPHASE

; --- bank 3B ---
    PHASE 0xA000
    INCBIN "banks/bank_3b.bin"
    DEPHASE

; --- bank 3C ---
    PHASE 0x4000
    INCBIN "banks/bank_3c.bin"
    DEPHASE

; --- bank 3D ---
    PHASE 0x6000
    INCBIN "banks/bank_3d.bin"
    DEPHASE

; --- bank 3E ---
    PHASE 0x8000
    INCBIN "banks/bank_3e.bin"
    DEPHASE

; --- bank 3F @ A000h ---
    MODULE bank_3f
    PHASE 0xA000
    INCLUDE "banks/bank_3f.asm"
    DEPHASE
    ENDMODULE

