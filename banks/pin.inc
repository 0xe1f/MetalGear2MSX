; Pin kinds in the four slots at pins.
; Readability only; not emitted. Not in msx.sym.
; item_give decrements the kind and uses that as the weapon_recs slot.
; item_own sets byte 0. item_stock_counts is the BCD added to byte 1.
; 01h..0Dh are the weapons. 0Eh is the suppressor, the slot
; between the weapon records and the equipment records.
; 0Fh..30h are equipment ids 01h..22h (kind minus 0Eh).
; 31h is the ammo pack. Its table byte is FFh, so add_ammo runs.
; Item names are in weapon.inc and equip.inc.
; The six kinds no list and no drop places are in docs/UNUSED.md.

pin_handgun:         equ 001h        ; weapon_handgun. item_stock_counts adds 30h. The icon is 20h wide.
pin_smg:             equ 002h        ; weapon_smg. item_stock_counts adds 30h. The icon is 20h wide.
pin_grenade:         equ 003h        ; weapon_grenade. item_stock_counts adds 15h.
pin_empty4:          equ 004h        ; weapon_empty4. item_stock_counts adds 0. Nothing places it.
pin_stinger:         equ 005h        ; weapon_stinger. item_stock_counts adds 06h.
pin_remote:          equ 006h        ; weapon_remote. item_stock_counts adds 05h.
pin_plastic:         equ 007h        ; weapon_plastic. item_stock_counts adds 05h.
pin_mine:            equ 008h        ; weapon_mine. item_stock_counts adds 05h.
pin_camo:            equ 009h        ; weapon_camo. item_stock_counts adds 01h.
pin_gas:             equ 00ah        ; weapon_gas. item_stock_counts adds 05h.
pin_mouse:           equ 00bh        ; weapon_mouse. item_stock_counts adds 05h.
pin_lighter:         equ 00ch        ; weapon_lighter. item_stock_counts adds 01h.
pin_empty13:         equ 00dh        ; weapon_empty13. item_stock_counts adds 05h. Nothing places it.
pin_suppressor:      equ 00eh        ; item_own stores 1 at suppressor. item_stock_counts adds 1 at suppressor+item.count.
pin_cigarettes:      equ 00fh        ; equip_cigarettes. item_stock_counts adds 01h. Nothing places it. init_play fills the slot.
pin_binoculars:      equ 010h        ; equip_binoculars. item_stock_counts adds 01h.
pin_night:           equ 011h        ; equip_night. item_stock_counts adds 01h.
pin_mask:            equ 012h        ; equip_mask. item_stock_counts adds 01h.
pin_armor:           equ 013h        ; equip_armor. item_stock_counts adds 01h.
pin_empty6:          equ 014h        ; equip_empty6. item_stock_counts adds 01h. Nothing places it.
pin_oxygen:          equ 015h        ; equip_oxygen. item_stock_counts adds 01h.
pin_detector:        equ 016h        ; equip_detector. item_stock_counts adds 01h.
pin_glider:          equ 017h        ; equip_glider. item_stock_counts adds 01h.
pin_cardboard:       equ 018h        ; equip_box, the cardboard box. item_stock_counts adds 01h.
pin_bucket:          equ 019h        ; equip_bucket. item_stock_counts adds 01h.
pin_medicine:        equ 01ah        ; equip_medicine. item_stock_counts adds 01h.
pin_tape:            equ 01bh        ; equip_tape. item_stock_counts adds 01h.
pin_snake_egg:       equ 01ch        ; equip_snake_egg. Afterwards snake_egg_start.
pin_owl_egg:         equ 01dh        ; equip_owl_egg. Afterwards owl_egg_start, the owl_egg_state steps.
pin_brooch:          equ 01eh        ; equip_brooch. Nothing places it. brooch_give fills the slot.
pin_red:             equ 01fh        ; equip_red. Afterwards cards_to_red folds card 1..3 into it.
pin_blue:            equ 020h        ; equip_blue. Afterwards cards_to_blue folds card 4..6 into it.
pin_green:           equ 021h        ; equip_green. Afterwards cards_to_green folds card 7..9 into it.
pin_card1:           equ 022h        ; equip_card1.
pin_card2:           equ 023h        ; equip_card2. boss_black_color drops it.
pin_card3:           equ 024h        ; equip_card3. boss_running_man drops it.
pin_card4:           equ 025h        ; equip_card4.
pin_card5:           equ 026h        ; equip_card5.
pin_card6:           equ 027h        ; equip_card6.
pin_card7:           equ 028h        ; equip_card7. ultrabox_card_drop drops it.
pin_card8:           equ 029h        ; equip_card8. boss_predator drops it.
pin_card9:           equ 02ah        ; equip_card9.
pin_spray:           equ 02bh        ; equip_spray.
pin_empty30:         equ 02ch        ; equip_empty30. Nothing places it.
pin_cartridge:       equ 02dh        ; equip_cartridge. boss_grey_fox drops it.
pin_ration1:         equ 02eh        ; equip_ration1, the B1 ration at rec_ration1.
pin_ration2:         equ 02fh        ; equip_ration2.
pin_ration3:         equ 030h        ; equip_ration3.
pin_ammo:            equ 031h        ; add_ammo: 50h on the handgun, 60h on the submachine gun.

; The rubbish from trash bags (bank_07.bag_supplies). Nothing is added: pickup_give
; shows the name and "But there's no way to use it, so I'll throw it away!".
pin_fish_bones:      equ 032h        ; Fish bones.
pin_droppings:       equ 033h        ; Pigeon droppings.
pin_snakeskin:       equ 034h        ; A shed snakeskin.
pin_mannequin_arm:   equ 035h        ; A mannequin's right arm.
pin_dead_rat:        equ 036h        ; A rat's carcass.
pin_bug_list:        equ 037h        ; Bug checklist.
pin_cigarette_butt:  equ 038h        ; A cigarette butt.
pin_banana_peel:     equ 039h        ; A banana peel.
pin_paradigm:        equ 03ah        ; Konami Paradigm.
pin_empty_bottle:    equ 03bh        ; An empty drink bottle.
