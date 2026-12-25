; Equipment ids stored in equipped_item.
; Readability only; not emitted. Not in msx.sym.
; equip_captions[id] is the caption. item_store copies menu_item here.
; Ids 1..22h are the 34 records equip_items_draw walks at equip_recs.

equip_none:          equ 000h        ; なにもない. Nothing here.
equip_cigarettes:    equ 001h        ; タバコ. Cigarettes (Lucky Striker).
equip_binoculars:    equ 002h        ; ソウガンキョウ. Binoculars (Nikos F500).
equip_night:         equ 003h        ; ナイトビュア. Night vision.
equip_mask:          equ 004h        ; ガスマスク. Gas mask.
equip_armor:         equ 005h        ; ボディ。アーマー. Body armor (S.P.S.).
equip_empty6:        equ 006h        ; same caption as equip_none
equip_oxygen:        equ 007h        ; サンソボンベ. Oxygen tank.
equip_detector:      equ 008h        ; ジライタンチキ. Mine detector.
equip_glider:        equ 009h        ; ハングライダー. Hang glider.
equip_box:           equ 00ah        ; ダンボール. Cardboard box.
equip_bucket:        equ 00bh        ; バケツ. Bucket.
equip_medicine:      equ 00ch        ; カゼグスリ. Cold medicine (PL Cal White).
equip_tape:          equ 00dh        ; カセットテープ. Cassette tape.
equip_snake_egg:     equ 00eh        ; タマゴ. Snake egg. Same caption as the owl egg. Once snake_egg_state reaches 3, one of each ration is taken every 80h frames until loose_snake_meets removes the egg.
equip_owl_egg:       equ 00fh        ; タマゴ. Owl egg. A separate pickup. owl_egg_state picks its icon.
equip_brooch:        equ 010h        ; ブローチ. Brooch. The sauna frame is one key, the freezer frame the other.
equip_red:           equ 011h        ; レッド。カード. Red card.
equip_blue:          equ 012h        ; ブルー。カード. Blue card.
equip_green:         equ 013h        ; グリーン。カード. Green card.
; Caption word is カード. Card. card_number_draw then copies digit 1-9
; onto that line. The red card stands in for 1-3, blue for 4-6, green for 7-9.
equip_card1:         equ 014h
equip_card2:         equ 015h
equip_card3:         equ 016h
equip_card4:         equ 017h
equip_card5:         equ 018h
equip_card6:         equ 019h
equip_card7:         equ 01ah
equip_card8:         equ 01bh
equip_card9:         equ 01ch
equip_spray:         equ 01dh        ; スプレー. Hairspray (Mrs. Spray).
equip_empty30:       equ 01eh        ; same caption as equip_none
equip_cartridge:     equ 01fh        ; カートリッジ. Cartridge.
; frozen is set in the freezer and cleared in the sauna. See ram.inc.
equip_ration1:       equ 020h        ; Cレーション. C ration (B1 unit). Count at rec_ration1. pin_ration1 fills that slot.
equip_ration2:       equ 021h        ; Cレーション. C ration (B2 unit).
equip_ration3:       equ 022h        ; Cレーション. C ration (B3 unit). Its caption lists cheese. hamster_lure lures kind_hamster with it.
equip_empty35:       equ 023h        ; same caption as equip_none
