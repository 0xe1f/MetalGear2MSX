; Player action ids stored in player_state.
; Readability only; not emitted. Not in msx.sym.
; Name one when the buttons or a trace show the action, and use it at
; the stores and the compares of that id.

; 0 and 1 are the handlers load_by_id restores when no earlier test matches.
; The handgun, the submachine gun, and the remote missile select 1.
; The stinger is caught first and restores handler 7.
; Anything else selects 0. Both still step the actor.

; Punch held and shoot pressed. both_trig tests that before either button
; alone. span_input and the range checks store this id too.
; crouch_input runs four phases: a four-frame tuck, a probe, the crawl,
; and an inch that can face a new dir. The crawl probes 28px up, 17px
; left, and 16px right. The tuck probes the standing reach, 8, 9, and 8,
; so a corner the crawl hits is clear once he tucks.
act_crouch:          equ 002h
; Punch pressed (M, N, or joystick B). The plastic explosive does not enter.
; punch_left counts down from 4, then load_by_id restores 0 or 1.
act_punch:           equ 003h
; Life empty after the ration, pos_x below 10h, and the swamp_tick countdown
; all store this and play song 8Dh. death_begin hides the sprite and
; advances to act_death_wait.
act_death:           equ 01bh
; The wait after act_death. bar_tick, inch_1, inch_2, and seq_end store
; it directly, each with its own death_wait_left count. death_wait holds until that
; count hits 0, then clears play_on so mode 5 advances to the continue menu.
act_death_wait:      equ 01ch

; The conveyor. step_span stores this when belt_scan hits. belt_pull
; walks pos_y up, then belt_mode picks the warp, the step-off, or the ride.
act_belt:            equ 016h

; Entered from act_crouch at a span record (scan_spans). read_pad keeps
; only up and down. 2 pixels a step. set_hidden sets hidden once expose
; is under the threshold, and the sight ray and the hurtbox both stop.
; Leaving the span returns through act_crouch.
act_span:            equ 00bh
; Hold_end: 4 steps of standing up after a crouch or a span, then 0.
act_hold_end:        equ 005h
; init_play stores this. landing_run runs the scripted entrance, and landing_end
; clears it. The zone 00 opening takes opening_call_start there. dbg_skip_opening set plays
; bgm_zanzibar instead. menu_allowed still allows a spawn while it is set.
act_enter:           equ 019h
; collapse_fall stores this when the opened floor's inner box holds the player.
; inch_2 walks pos_y down until expose is 0, then act_death_wait.
; The roadblock draw returns while this is set.
act_inch_2:          equ 01ah
