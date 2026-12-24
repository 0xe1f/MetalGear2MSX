; What Snake is doing: the value of player_state, and the index into player_states.
; Readability only; not emitted. Not in msx.sym. op_id is the picture that goes with it.
;
; state_restore puts back the state that goes with what he holds, by state_recs:
; act_stand, act_armed, act_crouch, act_bucket, act_box, act_look or act_stinger.

act_stand:           equ 000h        ; stand_tick. Stands or walks, no gun in his hand.
act_armed:           equ 001h        ; armed_tick. The same with the handgun, the submachine gun or the remote missile.
; Punch held and shoot pressed (crouch_keys). crouch_tick runs four phases: a
; four-frame tuck, a probe, the crawl, and an inch that can face a new dir. The
; crawl probes 28px up, 17px left, and 16px right. The tuck probes the standing
; reach, 8, 9, and 8, so a corner the crawl hits is clear once he tucks.
act_crouch:          equ 002h
; Punch pressed (M, N, or joystick B). The plastic explosive does not enter.
; punch_left counts down from 4, then state_restore.
act_punch:           equ 003h
act_away:            equ 004h        ; Nothing runs, and Snake is not drawn: he hangs from the glider.
act_stand_up:        equ 005h        ; stand_up_tick. 4 frames, after a crouch or a span.
act_stoop:           equ 006h        ; stoop_tick. Sets down a plastic explosive, a mine, a mouse or the camouflage mat.
act_stinger:         equ 007h        ; stinger_tick. The Stinger on his shoulder.
act_throw:           equ 008h        ; throw_tick. A grenade or a gas grenade.
act_bucket:          equ 009h        ; bucket_tick. Under the bucket.
act_box:             equ 00ah        ; cardboard_tick. In the cardboard box.
; span_tick. Under a bench or a fence, or in a duct: from act_crouch at a span record
; (scan_spans). Only up and down, 2 pixels a step. set_hidden sets hidden once
; expose is under the threshold, and guards no longer see or hit him.
act_span:            equ 00bh
act_fall:            equ 00ch        ; duct_fall_tick. Drops out of the duct on Zanzibar exterior screen 07h.
act_land:            equ 00dh        ; duct_land_tick. The landing after it.
act_look:            equ 00eh        ; look_tick. Looks through the binoculars.
act_car_in:          equ 00fh        ; car_in_tick. Walks into the elevator car.
act_pit:             equ 010h        ; pit_tick. The refuse bar has pushed him into the pit. Ends in act_death.
act_slide:           equ 011h        ; slide_tick. The slide down to Zanzibar B2 or prison B3.
act_slide_end:       equ 012h        ; slide_end. One frame, then state_restore.
act_sink:            equ 013h        ; sink_tick. Sinks in the acid. Ends in act_death_wait.
act_dying:           equ 014h        ; die_tick. Spins and falls. Ends in act_death_wait.
act_glider_land:     equ 015h        ; glider_land_tick. Walks in from the bottom of the screen after the flight.
; belt_pull. cardboard_tick stores this when belt_scan hits. pos_y goes up, then
; belt_mode picks the warp, the step-off, or the ride.
act_belt:            equ 016h
act_walk:            equ 017h        ; walk_scripted. The scene walks him until walk_over.
act_lighter:         equ 018h        ; lighter_hold. Holds the burning lighter while flame_mode is set.
; landing_run, the swim ashore at the start. init_play stores this and landing_end
; clears it. menu_allowed still allows a spawn while it is set.
act_enter:           equ 019h
; hole_tick. collapse_fall stores this when a floor has opened under him. He goes
; down until expose is 0, then act_death_wait.
act_hole:            equ 01ah
; Life empty after the ration, pos_x below 10h in the pit, and the swamp_tick
; countdown all store this and play song 8Dh. death_begin hides the sprite and
; advances to act_death_wait.
act_death:           equ 01bh
; The wait after act_death. bar_tick, sink_tick, hole_tick, and die_end store it
; directly, each with its own death_wait_left count. death_wait holds until that
; count hits 0, then clears play_on so mode 5 advances to the continue menu.
act_death_wait:      equ 01ch
