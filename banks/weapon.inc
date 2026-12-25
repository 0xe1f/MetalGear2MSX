; Weapon ids stored in equipped_weapon.
; Readability only; not emitted. Not in msx.sym.
; weapon_captions[id] is the caption. item_store copies menu_item here.
; Ids 1..0Dh are the 13 records weapon_items_draw walks at weapon_recs.

weapon_none:         equ 000h        ; なにもない. Nothing here.
weapon_handgun:      equ 001h        ; Beretta M92F. The shoot button is an edge. pin_handgun fills weapon_recs, and use_handgun fires it. pin_ammo adds 50h BCD, capped by cap_handgun.
weapon_smg:          equ 002h        ; Ingram M11. Holding the shoot button fires. pin_ammo adds 60h BCD at rec_smg even while byte 0 is 0, so the menu walker skips it.
weapon_grenade:      equ 003h        ; M68
weapon_empty4:       equ 004h        ; same caption as weapon_none
weapon_stinger:      equ 005h        ; Stinger. state_pick restores act_stinger.
weapon_remote:       equ 006h        ; M47 Dragon
weapon_plastic:      equ 007h        ; Plastic explosive. Punch does not start.
weapon_mine:         equ 008h        ; M78
weapon_camo:         equ 009h        ; Camouflage mat (Phantom 07)
weapon_gas:          equ 00ah        ; ABC M25A2
weapon_mouse:        equ 00bh        ; Jerry 2
weapon_lighter:      equ 00ch        ; JR Tokai
weapon_empty13:      equ 00dh        ; same caption as weapon_none
