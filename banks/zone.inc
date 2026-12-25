; Zone ids stored in pager_index.
; Readability only; not emitted. Not in msx.sym.
; A zone is a whole area, several rooms on one map: the back of the Tower,
; one floor, the escape. The twenty-word tables (screen_lists and the rest)
; are indexed by these. A table shared by several zones keeps the first id
; in its label.
; Sheets: gfx/maps/zone_NN_<name>.png
; gfx_id 01h-39h is one room off that map (an elevator, the freezer).
; enter_room stores the room and leaves the zone selected. ids_gfx_05 is
; shared by 2F and B1, and ids_gfx_07 by 3F and tower floors 10 and 20.

; Zanzibar Building. The floor words are the game's: 1F, 2F, 3F, 4F, B1, B2, B3.
zone_zanzibar_exterior: equ 000h
zone_zanzibar_1f:       equ 001h        ; 1F. Rooms 01h-04h. Screen 0Dh blits five figures. The upper one on the left is a guard.
zone_zanzibar_2f:       equ 002h        ; 2F. Rooms 05h-06h.
zone_zanzibar_3f:       equ 003h        ; 3F. Rooms 07h-0Eh.
zone_zanzibar_4f:       equ 004h        ; 4F. Rooms 0Fh-18h. Screen 01h paints three columns of guards. Screen 06h blits sixteen figures and arms three of them.
zone_zanzibar_b1:       equ 005h        ; B1. Rooms 19h-25h. Screens 00, 03, and 06: roadblocks.
zone_zanzibar_b2:       equ 006h        ; B2. Rooms 26h-28h.
; Behind the building, north toward the Tower. Jungle, then desert.
zone_zanzibar_rear:     equ 007h        ; Rooms 29h-2Ah. Screens 02h, 03h, 04h, 08h, and 09h: swamp_ahead_go.
zone_zanzibar_b3:       equ 008h        ; B3

; Tower Building. These floors are numbered 1, 10, 20, and 30.
zone_tower_exterior:    equ 009h
; Behind the Tower Building. Rooms 2Bh-31h. Room 31h: screens 1 and 3
; are the infrared beams, screen 2 the corridor and its roadblocks,
; screen 0 the crawl room.
zone_tower_rear:        equ 00ah
zone_tower_floor_1:     equ 00bh        ; Room 32h.
zone_tower_floor_10:    equ 00ch        ; Rooms 33h-34h.
zone_tower_floor_20:    equ 00dh        ; Rooms 35h-37h. Screens 01 through 04: roadblocks.
zone_tower_floor_30:    equ 00eh        ; Screens 04 and 05: the roadblocks.
zone_tower_roof:        equ 00fh
zone_tower_stairs:      equ 010h        ; Flights 0 through 8. Screens 00 and 01: roadblocks on flight 2.

; Prison.
zone_prison_escape:     equ 011h        ; Screens 02, 03, and 04: roadblocks.
zone_prison_b3:         equ 012h        ; B3. Room 38h.
zone_prison_b1:         equ 013h        ; B1. Room 39h.
