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

; --- bank 17 ---
    PHASE 0x6000
    INCBIN "banks/bank17.bin"
    DEPHASE

; --- bank 18 ---
    PHASE 0x8000
    INCBIN "banks/bank18.bin"
    DEPHASE

; --- bank 19 ---
    PHASE 0xA000
    INCBIN "banks/bank19.bin"
    DEPHASE

; --- bank 20 ---
    PHASE 0x4000
    INCBIN "banks/bank20.bin"
    DEPHASE

; --- bank 21 ---
    PHASE 0x6000
    INCBIN "banks/bank21.bin"
    DEPHASE

; --- bank 22 ---
    PHASE 0x8000
    INCBIN "banks/bank22.bin"
    DEPHASE

; --- bank 23 ---
    PHASE 0xA000
    INCBIN "banks/bank23.bin"
    DEPHASE

; --- bank 24 ---
    PHASE 0x4000
    INCBIN "banks/bank24.bin"
    DEPHASE

; --- bank 25 ---
    PHASE 0x6000
    INCBIN "banks/bank25.bin"
    DEPHASE

; --- bank 26 ---
    PHASE 0x8000
    INCBIN "banks/bank26.bin"
    DEPHASE

; --- bank 27 ---
    PHASE 0xA000
    INCBIN "banks/bank27.bin"
    DEPHASE

; --- bank 28 ---
    PHASE 0x4000
    INCBIN "banks/bank28.bin"
    DEPHASE

; --- bank 29 ---
    PHASE 0x6000
    INCBIN "banks/bank29.bin"
    DEPHASE

; --- bank 30 ---
    PHASE 0x8000
    INCBIN "banks/bank30.bin"
    DEPHASE

; --- bank 31 ---
    PHASE 0xA000
    INCBIN "banks/bank31.bin"
    DEPHASE

; --- bank 32 ---
    PHASE 0x4000
    INCBIN "banks/bank32.bin"
    DEPHASE

; --- bank 33 ---
    PHASE 0x6000
    INCBIN "banks/bank33.bin"
    DEPHASE

; --- bank 34 ---
    PHASE 0x8000
    INCBIN "banks/bank34.bin"
    DEPHASE

; --- bank 35 ---
    PHASE 0xA000
    INCBIN "banks/bank35.bin"
    DEPHASE

; --- bank 36 ---
    PHASE 0x4000
    INCBIN "banks/bank36.bin"
    DEPHASE

; --- bank 37 ---
    PHASE 0x6000
    INCBIN "banks/bank37.bin"
    DEPHASE

; --- bank 38 ---
    PHASE 0x8000
    INCBIN "banks/bank38.bin"
    DEPHASE

; --- bank 39 ---
    PHASE 0xA000
    INCBIN "banks/bank39.bin"
    DEPHASE

; --- bank 40 ---
    PHASE 0x4000
    INCBIN "banks/bank40.bin"
    DEPHASE

; --- bank 41 ---
    PHASE 0x6000
    INCBIN "banks/bank41.bin"
    DEPHASE

; --- bank 42 ---
    PHASE 0x8000
    INCBIN "banks/bank42.bin"
    DEPHASE

; --- bank 43 ---
    PHASE 0xA000
    INCBIN "banks/bank43.bin"
    DEPHASE

; --- bank 44 ---
    PHASE 0x4000
    INCBIN "banks/bank44.bin"
    DEPHASE

; --- bank 45 ---
    PHASE 0x6000
    INCBIN "banks/bank45.bin"
    DEPHASE

; --- bank 46 ---
    PHASE 0x8000
    INCBIN "banks/bank46.bin"
    DEPHASE

; --- bank 47 ---
    PHASE 0xA000
    INCBIN "banks/bank47.bin"
    DEPHASE

; --- bank 48 ---
    PHASE 0x4000
    INCBIN "banks/bank48.bin"
    DEPHASE

; --- bank 49 ---
    PHASE 0x6000
    INCBIN "banks/bank49.bin"
    DEPHASE

; --- bank 50 ---
    PHASE 0x8000
    INCBIN "banks/bank50.bin"
    DEPHASE

; --- bank 51 ---
    PHASE 0xA000
    INCBIN "banks/bank51.bin"
    DEPHASE

; --- bank 52 ---
    PHASE 0x4000
    INCBIN "banks/bank52.bin"
    DEPHASE

; --- bank 53 ---
    PHASE 0x6000
    INCBIN "banks/bank53.bin"
    DEPHASE

; --- bank 54 ---
    PHASE 0x8000
    INCBIN "banks/bank54.bin"
    DEPHASE

; --- bank 55 ---
    PHASE 0xA000
    INCBIN "banks/bank55.bin"
    DEPHASE

; --- bank 56 ---
    PHASE 0x4000
    INCBIN "banks/bank56.bin"
    DEPHASE

; --- bank 57 ---
    PHASE 0x6000
    INCBIN "banks/bank57.bin"
    DEPHASE

; --- bank 58 ---
    PHASE 0x8000
    INCBIN "banks/bank58.bin"
    DEPHASE

; --- bank 59 ---
    PHASE 0xA000
    INCBIN "banks/bank59.bin"
    DEPHASE

; --- bank 60 ---
    PHASE 0x4000
    INCBIN "banks/bank60.bin"
    DEPHASE

; --- bank 61 ---
    PHASE 0x6000
    INCBIN "banks/bank61.bin"
    DEPHASE

; --- bank 62 ---
    PHASE 0x8000
    INCBIN "banks/bank62.bin"
    DEPHASE

; --- bank 3F @ A000h ---
    MODULE bank_3f
    PHASE 0xA000
    INCLUDE "banks/bank_3f.asm"
    DEPHASE
    ENDMODULE

