; ===========================================================================
;  Metal Gear 2: Solid Snake (MSX2, Konami, 1990).
;  512 KiB Konami SCC MegaROM, 64 x 8 KiB banks.
;  Switch ports: 5000h (4000-5FFF), 7000h (6000-7FFF), 9000h (8000-9FFF),
;  B000h (A000-BFFF). Writing 3Fh to 9000h enables the SCC at 9800h.
;  Boot maps banks 0, 1, 2, 3 onto those four pages. banks_123 is that
;  window at 6000h. banks_45 is the 8000h pair. Confirmed origins are bank_org
;  in workbench.cfg. An INCBIN bank stays PHASE'd at 4000h+(n%4)*2000h.
; ===========================================================================

    OUTPUT "MetalGear2.rom"
    ORG 0x0000

    INCLUDE "banks/bios.inc"
    INCLUDE "banks/ram.inc"
    INCLUDE "banks/ix.inc"

; --- bank 00 ---
    PHASE 0x4000
    INCLUDE "banks/bank00.asm"
    DEPHASE

; --- banks 1-3 @ 6000h ---
    PHASE 0x6000
    INCLUDE "banks/banks_123.asm"
    DEPHASE

; --- banks 4-5 @ 8000h ---
    MODULE banks_45
    PHASE 0x8000
    INCLUDE "banks/banks_45.asm"
    DEPHASE
    ENDMODULE

; --- bank 06 @ A000h ---
    MODULE banks_6
    PHASE 0xA000
    INCLUDE "banks/banks_6.asm"
    DEPHASE
    ENDMODULE

; --- bank 07 @ A000h ---
    MODULE banks_7
    PHASE 0xA000
    INCLUDE "banks/banks_7.asm"
    DEPHASE
    ENDMODULE

; --- bank 08 @ A000h ---
    MODULE banks_8
    PHASE 0xA000
    INCLUDE "banks/banks_8.asm"
    DEPHASE
    ENDMODULE

; --- bank 09 @ A000h ---
    MODULE banks_9
    PHASE 0xA000
    INCLUDE "banks/banks_9.asm"
    DEPHASE
    ENDMODULE

; --- bank 0A @ A000h ---
    MODULE banks_a
    PHASE 0xA000
    INCLUDE "banks/banks_a.asm"
    DEPHASE
    ENDMODULE

; --- bank 0B @ A000h ---
    MODULE banks_b
    PHASE 0xA000
    INCLUDE "banks/banks_b.asm"
    DEPHASE
    ENDMODULE

; --- bank 0C @ 6000h ---
    MODULE banks_c
    PHASE 0x6000
    INCLUDE "banks/banks_c.asm"
    DEPHASE
    ENDMODULE

; --- bank 0D @ 8000h ---
    MODULE banks_d
    PHASE 0x8000
    INCLUDE "banks/banks_d.asm"
    DEPHASE
    ENDMODULE

; --- bank 0E @ A000h ---
    MODULE banks_e
    PHASE 0xA000
    INCLUDE "banks/banks_e.asm"
    DEPHASE
    ENDMODULE

; --- bank 0F @ A000h ---
    MODULE banks_f
    PHASE 0xA000
    INCLUDE "banks/banks_f.asm"
    DEPHASE
    ENDMODULE

; --- bank 10h @ 4000h ---
    MODULE banks_10
    PHASE 0x4000
    INCLUDE "banks/banks_10.asm"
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
    MODULE banks_3f
    PHASE 0xA000
    INCLUDE "banks/banks_3f.asm"
    DEPHASE
    ENDMODULE

