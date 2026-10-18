; Confirmed work-RAM. Readability only; not emitted.
; Kept out of msx.sym so z80dasm does not rewrite every matching immediate.

EXPTBL:              equ 0xFCC1  ; primary-slot expanded flags
CLIKSW:              equ 0xF3DB  ; 0 = key click off
H_KEYI:              equ 0xFD9A  ; key interrupt hook
H_TIMI:              equ 0xFD9F  ; timer interrupt hook
H_STKE:              equ 0xFEDA  ; stack-ready hook (BIOS calls this after INIT returns)

cart_slot_id:        equ 0xC399  ; cartridge slot id, built by cart_slot
saved_htimi:         equ 0xC39A  ; 5-byte copy of the BIOS H.TIMI hook
irq_ram:             equ 0xC200  ; H.KEYI target after boot
bank_4000:           equ 0xC380  ; mirror of the bank at 4000h
bank_6000:           equ 0xC381  ; mirror of the bank at 6000h
bank_8000:           equ 0xC382  ; mirror of the bank at 8000h
bank_a000:           equ 0xC383  ; mirror of the bank at A000h
