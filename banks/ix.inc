; IX records. Offsets only; not emitted. field_xx is a byte whose two uses
; have not agreed on a name yet.
;
; actor is one layout at several strides:
;   CE00h, 24 slots of 40h (D2C0h and D300h are slots in that array)
;   bosses, 4 slots of 20h
;   enemy_shots, 6 slots of 10h
;   shots, 6 slots of 10h
; The shorter arrays only use the low bytes. 0 in kind means the slot is empty.
; Bit 7 is not part of the type. A spawn while phase is set stores it, and
; guard_alert sets it on every actor except the one whose cell matches. Readers
; mask it off. actor_run leaves a kind below 10h with that bit clear, and
; off the player's cell, with move and state cleared for as long as phase is set.
; pos_y and pos_x are the high bytes; the previous byte is the fraction.
; dpos0 and dpos1 are added into those words. cell0 and cell1 match the
; work-RAM pair. timer counts down and is reloaded with a delay.
; frame indexes the sprite tables; bit 7 selects which table. Bits 2..1 are
; a soldier's facing (0 up, 1 down, 2 left, 3 right) and bit 0 is the walk
; step. look_sector maps the byte to a sight sector.
; move 0 means still. Bit 0 set uses the pos_y delta, clear uses the pos_x delta.
; kept_state/kept_move are restored together. saved_state/saved_move/saved0/
; saved1 are the other snapshot, restored together with the position.
; wait counts down; the following step runs when it hits 0.
    STRUCT actor
kind        BYTE
state       BYTE
pos_y_frac   BYTE
pos_y        BYTE
pos_x_frac   BYTE
pos_x        BYTE
dpos_y_frac  BYTE
dpos0       BYTE
dpos_x_frac  BYTE
dpos1       BYTE
cell0       BYTE
cell1       BYTE
move        BYTE
frame       BYTE
timer       BYTE
field_0f    BYTE
; Remaining hits. actor_hurt and boss_hurt count it down, and 0 is the kill.
; FFh is not counted. Spawn stores 3, 1, 20h, or FFh by kind.
hits        BYTE
field_11    BYTE
field_12    BYTE
field_13    BYTE
field_14    BYTE
field_15    BYTE
field_16    BYTE
field_17    BYTE
field_18    BYTE
field_19    BYTE
field_1a    BYTE
field_1b    BYTE
wait        BYTE
field_1d    BYTE
field_1e    BYTE
field_1f    BYTE
kept_state  BYTE
saved_state BYTE
kept_move   BYTE
saved_move  BYTE
saved0      BYTE
saved1      BYTE
field_26    BYTE
field_27    BYTE
field_28    BYTE
field_29    BYTE
field_2a    BYTE
field_2b    BYTE
field_2c    BYTE
field_2d    BYTE
; Which of actor_flags its sprite pairs hold, 1-based, 0 for none (sprite_slots_claim).
sprite_slots BLOCK 12h
    ENDS

; The bytes of an actor that depend on its kind. Each struct below lies over actor and
; names only those. The bosses follow from boss on.

; Guards, and the walkers that share their routes: beret, child and tank.
    STRUCT guard
skip_00     BLOCK 0Fh
route_pos   BYTE     ; place in the route list
skip_10     BLOCK 01h
route       BYTE     ; which list, from the spawn record
goal_cell0  BYTE     ; where this leg ends: the screen,
goal_cell1  BYTE
goal        BYTE     ; and the Y or X on it
kept_frame  BYTE     ; the frame to go back to while he looks about
route_move  BYTE     ; move from before an alert, and while he shoots
route_frame BYTE     ; frame from before an alert
pace        BYTE     ; frames until the next walk picture
speed       BYTE     ; 0 to 2 pick from walk_speeds. The green beret has 0, 4 and 5
pause       BYTE     ; 1: he looks about at the end of this leg
place       BYTE     ; 0 on the map, 1 in a room, 2 by the trucks and in other small places
skip_1c     BLOCK 01h
heading     BYTE     ; 0 up, 1 down, 2 left, 3 right
kept_dir    BYTE     ; the way he went before a noise
shake       BYTE     ; frames he shakes after a hit
skip_20     BLOCK 06h
look1_y     BYTE     ; the two points he walks to after a noise
look1_x     BYTE
look2_y     BYTE
look2_x     BYTE
blocked     BYTE     ; steps with a wall ahead
skip_2b     BLOCK 02h
bag_trip    BYTE     ; the guard with the trash bag counts his stops: at one he fetches a bag, at the next he puts it down
    ENDS

; A guard an alert sent. He roams instead of walking a route.
    STRUCT hunter
skip_00     BLOCK 0Fh
turns       BYTE     ; every fourth one he stands still
    ENDS

; The green beret Snake follows.
    STRUCT beret
skip_00     BLOCK 2Bh
stop_line   BYTE     ; 0, or the line beret_stop_check ends this leg at
no_look     BYTE     ; 0: he looks back at the end of this leg
    ENDS

; A child. talk_wait is the pigeon's too.
    STRUCT child
skip_00     BLOCK 21h
talk_wait   BYTE     ; frames until touching speaks to it again
    ENDS

; The man in the sauna.
    STRUCT sauna
skip_00     BLOCK 0Fh
look_step   BYTE     ; place in blink_frames
    ENDS

; A guard asleep.
    STRUCT sleeper
skip_00     BLOCK 0Fh
tosses      BYTE     ; times he turns before he lies still
    ENDS

; The tank.
    STRUCT tank
skip_00     BLOCK 20h
leg_sound   BYTE     ; 1: song 55h at the end of this leg
    ENDS

; A hamster.
    STRUCT hamster
skip_00     BLOCK 20h
home_y      BYTE     ; corner of the 20h by 28h box it stays in
home_x      BYTE
    ENDS

; The pigeon in slot 0 and its shadow in slot 1. Both fly the same circle, the shadow
; 20h lower and 10h to the right.
    STRUCT pigeon
skip_00     BLOCK 0Eh
angle       BYTE     ; within the quarter, 0 to 3Fh
quarter     BYTE     ; of the circle
skip_10     BLOCK 02h
centre_y    BYTE     ; centre of the circle
centre_x    BYTE
skip_14     BLOCK 04h
field_18    BYTE
skip_19     BLOCK 04h
heading     BYTE     ; on the ground
skip_1e     BLOCK 03h
talk_wait   BYTE
corner      BYTE     ; which of the four screens, for pigeon_centres
wait        BYTE
off_y_frac  BYTE     ; from the circle, in the air. The bird has 0 up there and
off_y       BYTE     ; the offset of its shadow on the ground
off_x_frac  BYTE
off_x       BYTE
steps       BYTE     ; until it turns, on the ground
passes      BYTE     ; frames at the middle of a quarter until it lands, from 2 to 5
    ENDS

; A camera. One end of its track is near, the other far.
    STRUCT camera
skip_00     BLOCK 0Fh
leg         BYTE
skip_10     BLOCK 01h
track       BYTE     ; from the spawn record
skip_12     BLOCK 04h
route_move  BYTE     ; move and frame from before an alert
route_frame BYTE
skip_18     BLOCK 01h
sideways    BYTE     ; 1: along X
skip_1a     BLOCK 06h
near_y      BYTE
near_x      BYTE
near_cell0  BYTE
near_cell1  BYTE
far_y       BYTE
far_x       BYTE
far_cell0   BYTE
far_cell1   BYTE
kept_state  BYTE     ; state from before an alert
    ENDS

; What every boss uses, over actor. The structs after it add the bytes of one boss.
    STRUCT boss
skip_00     BLOCK 11h
anim        BYTE     ; counts frames for the walk pictures
room        BYTE     ; gfx_id of the room he is in, for the fourth slot
draw_dy     BYTE     ; added to Y when he is drawn. Grey Fox jumps 3 up when hit
skip_14     BLOCK 02h
can_hit     BYTE     ; 0: nothing hurts him, during a scene or just after a hit
flash       BYTE     ; frames he flashes after a hit. can_hit is set again at the end
    ENDS

; Black Color, and the walk of Running Man and Night Sight in boss_roam.
    STRUCT black_color
skip_00     BLOCK 0Fh
at_wall     BYTE     ; 1: this step ran into something
skip_10     BLOCK 08h
other_y     BYTE     ; the other of the two places he flickers between
other_x     BYTE
kept_state  BYTE     ; to go back to after a throw
kept_frame  BYTE
    ENDS

    STRUCT running_man
skip_00     BLOCK 19h
goal_y      BYTE     ; the way out he runs for
goal_x      BYTE
way         BYTE     ; 0 up, 1 down, 2 left, 3 right
    ENDS

    STRUCT night_sight
skip_00     BLOCK 15h
kept_move   BYTE     ; move and frame from before a hit
skip_16     BLOCK 02h
flinch      BYTE     ; frames he stands still after a hit
skip_19     BLOCK 02h
side        BYTE     ; where Snake's screen is: 0 the same, 1 up, 2 down, 3 left, 4 right
skip_1c     BLOCK 01h
kept_frame  BYTE
step_wait   BYTE     ; his footsteps are heard until this is below 18h
guard_wait  BYTE     ; frames until can_hit is set again
    ENDS

    STRUCT predator
skip_00     BLOCK 14h
unseen      BYTE     ; 1: he is invisible, and nothing hits him
skip_15     BLOCK 03h
aim_y       BYTE     ; where he shoots
aim_x       BYTE
skip_1a     BLOCK 01h
rest        BYTE     ; steps before he shoots again
skip_1c     BLOCK 01h
kept_frame  BYTE     ; the frame from before the pose
vanish      BYTE     ; 1: the pose ends with him invisible, 0: with him seen
    ENDS

    STRUCT big_boss
skip_00     BLOCK 0Fh
turns       BYTE     ; every fourth one on Snake's screen he stands and looks about
skip_10     BLOCK 08h
look        BYTE     ; which way he looks, counted
skip_19     BLOCK 02h
look_frame  BYTE     ; the frame to look about from
    ENDS

    STRUCT grey_fox
skip_00     BLOCK 0Fh
count       BYTE     ; punches thrown. While he circles, the turns left
skip_10     BLOCK 08h
facing      BYTE     ; 0 up, 1 down, 2 left, 3 right
    ENDS

    STRUCT pettrovich
skip_00     BLOCK 0Fh
pose        BYTE     ; the pictures of him getting up
    ENDS

; One of the four of Ultrabox.
    STRUCT ultrabox
skip_00     BLOCK 0Fh
rounds      BYTE     ; bursts since he landed. After the second he jumps back
skip_10     BLOCK 08h
fall_frac   BYTE     ; word, added to dpos0 each frame of a jump
fall        BYTE
number      BYTE     ; 0 to 3: from the top, the bottom, the left, the right
jump_dy_frac BYTE    ; the speed he landed with, turned round for the jump back
jump_dy     BYTE
jump_dx_frac BYTE
jump_dx     BYTE
    ENDS

    STRUCT metal_gear
skip_00     BLOCK 0Fh
goal        BYTE     ; the Y it walks to. While it stands, its shots so far. In the explosion, the frame
skip_10     BLOCK 08h
missiles    BYTE     ; fired in this stop
    ENDS

    STRUCT heli
skip_00     BLOCK 0Fh
burst       BYTE     ; shots left of a burst, from 0Ch. While it rises, its top row
skip_10     BLOCK 08h
blades      BYTE     ; 0 or 1, the two pictures of the rotor
skip_19     BLOCK 02h
aim_dy_frac BYTE     ; the step from one shot of the burst to the next
aim_dy      BYTE
aim_dx_frac BYTE
aim_dx      BYTE
burst_wait  BYTE     ; frames until the next burst
    ENDS

; What Snake fires or throws, over actor, in shots. The kinds are the fired_* names in
; kind.inc.

; A round of the handgun or the submachine gun.
    STRUCT bullet
skip_00     BLOCK 0Ah
start_y     BYTE     ; where it left the gun. 40h away from there it is gone
start_x     BYTE
    ENDS

; The grenade and the gas grenade. state is 0 while Snake still holds it.
    STRUCT thrown
skip_00     BLOCK 0Ah
pull_y_frac BYTE     ; added to its speed each frame, which bends the throw
pull_y      BYTE
pull_x_frac BYTE
pull_x      BYTE
dir         BYTE     ; the way Snake threw it
    ENDS

; The Stinger. Aiming on the radar is state 0, going up 1, away 2, coming down 3.
    STRUCT stinger
skip_00     BLOCK 0Ah
aim_row     BYTE     ; 0 to 11h, six to a screen. Once it is away, the cell0 it comes down in
aim_col     BYTE     ; the same for X and cell1
sight_y     BYTE     ; the sight on the radar
sight_x     BYTE
leg         BYTE     ; the Y it left from, then the frames it is away, then the Y it comes down at
picture     BYTE     ; 0 not seen, 1 and 2 going up, 3 and 4 coming down
    ENDS

; The remote missile.
    STRUCT remote
skip_00     BLOCK 0Bh
dir         BYTE     ; 1 up, 2 down, 3 left, 4 right
    ENDS

; The mouse.
    STRUCT mouse
skip_00     BLOCK 0Ah
first_dir   BYTE     ; the way Snake let it go. Nothing reads it
dir         BYTE
turns       BYTE     ; at the sixth it is gone
turned      BYTE     ; 1: it turned, and does not move this frame
ticks       BYTE
step        BYTE     ; 0 or 1, the two pictures of its walk
    ENDS

; plastics and camo_mat, 10h apart, and mines, 8 apart. place 0 is empty. The rest say
; where it lies: 1 on the map, 2 by the trucks and in other small places, 3 in an
; elevator car, 4 in a room. Bit 7 in a plastic explosive: it has a timer.
    STRUCT laid
place       BYTE
state       BYTE     ; plastic explosive, 1: it goes off. Mine, 0: Snake is still putting it down
pos_y       BYTE
pos_x       BYTE
cell0       BYTE
cell1       BYTE
timer       BYTE     ; frames until it goes off, from 40h. The mat stores 0
field_07    BYTE     ; the mat stores 1, and nothing reads it
    ENDS

; What an enemy fires, over actor, in enemy_shots. The kinds are the enemy_* names in
; kind.inc. metal_gear_shots, the missiles of Metal Gear, use it too, with kind 1.
    STRUCT enemy_shot
skip_00     BLOCK 0Ah
owner_lo    BYTE     ; the guard under the question mark
owner_hi    BYTE
wait        BYTE     ; frames to the next step
hops        BYTE     ; of the question mark, from side to side. At 4 he says something
slot        BYTE     ; which of actor_flags its sprite holds, from actor_flags+10h on
picture     BYTE
    ENDS

; Red Blaster's grenade. state is 0 in the air, 1 once it has gone off.
    STRUCT grenade
skip_00     BLOCK 0Dh
land_y      BYTE     ; it goes off within 10h of this
    ENDS

; collapse_slots, 2 slots of 8: a floor that falls in when Snake steps on it.
    STRUCT collapse
on          BYTE
state       BYTE     ; 0 whole, 1 opening, 2 open
pos_y       BYTE
pos_x       BYTE
cover       BYTE     ; how wide the floor still is on each side while it opens, from 10h down by 2
    ENDS

; While boss_debris_on is set, the six pieces of the helicopter falling, in enemy_shots.
    STRUCT debris
on          BYTE
pos_y       BYTE
pos_x       BYTE
fall        BYTE     ; added to pos_y each frame
left        BYTE     ; frames until it is gone
    ENDS

; The stream of sprites in the ending, in the RAM from player_state on.
    STRUCT particle
on          BYTE
pos_y_frac  BYTE
pos_y       BYTE
pos_x_frac  BYTE
pos_x       BYTE
dy_frac     BYTE
dy          BYTE
dx_frac     BYTE
dx          BYTE
pattern     BYTE
    ENDS

; explosions, 8 slots of 8. flags is 0 when empty (bit 7 is masked off for
; that test). step runs 0..2, and delay counts 3 frames for each.
    STRUCT explosion
flags       BYTE
step        BYTE
pos_y       BYTE
pos_x       BYTE
cell0       BYTE
cell1       BYTE
delay       BYTE
how         BYTE     ; low nibble 0: made of sprites, in the first slot only. 1: drawn into the map. Bit 7: the remote missile. Nothing reads it
    ENDS

; weapon_recs and equip_recs. The count is BCD, and the hundreds are in the low nibble
; of count_hi. The checkpoint and the save keep owned, count and that nibble.
    STRUCT item
owned       BYTE
count       BYTE
count_hi    BYTE
field_03    BYTE
    ENDS

; pins, 4 slots of 4. kind 0 is empty. Names are in pin.inc.
; item_give decrements the kind and fills that weapon_recs slot. pin_handgun
; is slot 0. pin_ration1 is the B1 ration at rec_ration1. pin_ammo makes
; item_stock_count return FFh, and add_ammo adds 50h to the handgun and 60h
; to the submachine gun.
; Bit 0 of coord_l selects a routine. (coord_l & FEh) + 10h is L, pos_y.
; Bit 0 of coord_h returns when crouched is set. (coord_h & FEh) + 8 is
; H, pos_x. field_03 bit 7 skips the background save and the restore.
; Bit 6 selects the pin_flags bits, and clear selects pins_taken. The low 6 bits
; are the bit pin_take sets. 3Fh skips the pins_taken write, and 9 skips the
; pin_flags write.
    STRUCT pin
kind        BYTE
coord_l     BYTE
coord_h     BYTE
field_03    BYTE
    ENDS

; follower_a, follower_b, and follower_c. state 0 is nobody, 1 stands, 2 walks
; along dir, and 3 copies an older entry of pos_log. The scenes in bank 09 set
; state and dir. shown 0 leaves the sprites out. step is the foot,
; flipped every eighth tick.
    STRUCT follower
state       BYTE
shown       BYTE
pos_y_frac  BYTE
pos_y       BYTE
pos_x_frac  BYTE
pos_x       BYTE
dir         BYTE
step        BYTE
    ENDS

; A person in a scene: walker_y and its neighbours, and scene_guard_1 to 3.
; walker_step moves it 2 pixels. facing is 1 up, 2 down, 3 left, 4 right.
    STRUCT walker
pos_y       BYTE
pos_x       BYTE
frame       BYTE
facing      BYTE
    ENDS

; bubbles, 8 slots of 8. frame 0 is the bare swamp, 1 to 4 grow and burst.
; wait counts down to the next frame, or from period while the swamp is bare.
    STRUCT bubble
on          BYTE
rest        BYTE
period      BYTE
wait        BYTE
frame       BYTE
pos_y       BYTE
pos_x       BYTE
field_07    BYTE
    ENDS

; E280h, 8 slots of 8. beam_fill copies one rectangle per slot from
; beam_recs. slot 0 is empty and ends the walk. len_y of 3 or more is a
; vertical line of that length. Anything shorter is horizontal, and the
; length is len_x. The stroke is color 0Ah. field_1 is stored 0.
; field_2 and field_7 are only cleared with the block.
    STRUCT beam
slot        BYTE
field_1     BYTE
field_2     BYTE
y           BYTE
x           BYTE
len_y       BYTE
len_x       BYTE
field_7     BYTE
    ENDS

; roadblock_slots, 16 slots of 0Ch. roadblock_load copies 0Ah bytes and skips the
; last two, which stay 0. kind 0 is empty. Kind 1 is a vertical line and
; kind 2 a horizontal one. y/x is the start; the line runs toward high
; pos_y or high pos_x for length pixels. cell0/cell1 are the screen.
; hits counts down, and 0 clears the slot. delay reloads with 4, and
; each expiry spends one hit. save_y/save_x is where the pixels under
; the line are kept, on the other page.
    STRUCT roadblock
kind        BYTE
y           BYTE
x           BYTE
cell0       BYTE
cell1       BYTE
length      BYTE
hits        BYTE
delay       BYTE
save_y      BYTE
save_x      BYTE
field_0a    BYTE
field_0b    BYTE
    ENDS

; 4-byte records walked by sprite_copies_make, base BF0Ah.
; kind 0 ends the walk, 1 calls sprites_flip, anything else calls sprites_mirror.
; idx_a and idx_b, times 8, are addresses in the F800h page.
    STRUCT sprite_copy
kind        BYTE
count       BYTE
idx_a       BYTE
idx_b       BYTE
    ENDS

; cars, one for each of the ten elevators, copied from cars_start. An elevator nobody has
; called wanders: every 20h frames it goes a floor up or down.
    STRUCT car
list        BYTE     ; 1-based into car_floors
field_1     BYTE     ; 0, never used
wait        BYTE     ; frames to its next move
last        BYTE     ; idx of its top floor
idx         BYTE     ; which floor of its list
floor       BYTE     ; that floor: 1 up, FFh B1, FEh B2, FDh B3
called      BYTE     ; 1: it comes to elev_floor
field_7     BYTE     ; 0, never used
    ENDS

; C400h, 8 channel records of 40h (C400h, C440h, C480h = PSG A, B, C;
; C4C0h, C500h, C540h, C580h, C5C0h = SCC 1 to 5). IX is the record; chan_bit
; holds the matching channel bit. Used only by the sound driver in bank 10h.
; song_id 0 means the channel is free; priority is the id's priority from
; the song header. stream is the read pointer into the command stream and
; delay counts frames to the next command (delay_hi extends it). repeat_a/
; mark and repeat_b are the two stream loops; return is the call return.
; out_* are the values written to the chip. period is the note period before
; slides; volume is the channel level set by the stream, and peak_volume the
; level a note starts at. tempo scales the 4-bit length of a note. drum_* is
; the sub-stream a rhythm note runs. wave is the SCC waveform address.
; kept_* hold play_flags and adsr_flags while mode is not 1. env_id picks a
; volume envelope (6430h) and pitch_id a pitch envelope (6475h).
;
; A note's volume comes from an envelope or from ADSR. The two share three bytes,
; so those have two names each: vol_* for the envelope, fall_* for ADSR. An ADSR
; note climbs from the volume in attack to peak_volume, drops one step a frame for
; decay_time frames, falls fall_count times, and holds. The release follows once
; delay is down to gate_ticks. Bytes with two values keep the first in the high
; nibble.
;
; out_flags   0 noise on, 1 tone on, 2 the PSG's own envelope, 3 its volume is written
; play_flags  0 a drum stream runs, 1 detune, 7 command F7h (nothing reads it)
; adsr_flags  0 ADSR, 1 attack runs, 2 the falls are over, 3 the decay is over,
;             4 a fall every frame, 5 it has an attack, 7 load the wave again
    STRUCT chan
song_id         BYTE
priority        BYTE
stream_lo       BYTE
stream_hi       BYTE
delay           BYTE
repeat_a        BYTE
repeat_b        BYTE
mark_lo         BYTE
mark_hi         BYTE
return_lo       BYTE
return_hi       BYTE
mode            BYTE
out_period_lo   BYTE
out_period_hi   BYTE
out_volume      BYTE
out_flags       BYTE
play_flags      BYTE
period_lo       BYTE
period_hi       BYTE
peak_volume     BYTE
fixed_len       BYTE
tempo           BYTE
volume          BYTE
octave          BYTE
drum_lo         BYTE
drum_hi         BYTE
drum_delay      BYTE
wave_lo         BYTE
wave_hi         BYTE
kept_play       BYTE
kept_adsr       BYTE
delay_hi        BYTE
unread_20       BYTE     ; command F7h stores it, nothing reads it
min_volume      BYTE
fall_rate       BLOCK 0  ; ADSR: frames from one fall to the next, or with adsr_flags bit 4 what comes off each frame
vol_pos         BYTE     ; envelope: position in it
fall_count      BLOCK 0  ; ADSR: how many falls
vol_loop_pos    BYTE     ; envelope: where FBh goes back to
fall_no         BLOCK 0  ; ADSR: falls so far
vol_loop_cnt    BYTE     ; envelope: times it has gone back
phase_time      BYTE
gate_ratio      BYTE
release_wait    BYTE     ; frames to the next step of the release
release         BYTE     ; frames a step, and steps down each time
gate_ticks      BYTE
env_id          BYTE
adsr_flags      BYTE
decay_time      BYTE     ; frames of the decay
attack_wait     BYTE     ; frames to the next step of the attack
attack          BYTE     ; frames a step, and the volume it starts at
pitch_pos       BYTE
pitch_timer     BYTE
pitch_id        BYTE
pitch_delay     BYTE     ; frames before the pitch envelope starts
pitch_mul       BYTE
pitch_loop_pos  BYTE
pitch_loop_cnt  BYTE
detune          BYTE
slide_step      BYTE
slide_count     BYTE
slide_reload    BYTE
slide_flags     BYTE
wave_seq_flags  BYTE
wave_seq0       BYTE
wave_seq1       BYTE
wave_seq2       BYTE
wave_seq3       BYTE
    ENDS

; checkpoint, the record CONTINUE, the disk, the SRAM and the password all keep.
; A bit of bosses_* is a boss_progress byte that is FFh.
    STRUCT save
pager_index BYTE
gfx_id      BYTE
pos_y       BYTE
pos_x       BYTE
cell0       BYTE
cell1       BYTE
area_music  BYTE
follow_mode BYTE
rank        BYTE
beret_trail BYTE
bosses_lo   BYTE
bosses_hi   BYTE
story       BLOCK 015h ; story_flags
pins        BLOCK 005h ; pin_flags
owned       BLOCK 006h ; a bit for each of 30h items
count       BLOCK 030h ; item.count of each
hundreds    BLOCK 018h ; item.count_hi, two items a byte
    ENDS

; doors, 8 slots. doors_load fills one from each 6-byte record of this screen.
; kind picks the picture, the size and the way he walks: 1 up, 2 down, 3 left, 4 right,
; 5, 7, 11h and 12h up through two halves, 6 and 8 the same down, 0Bh and 0Ch the men's
; and the women's toilet, 0Dh up with no sliding, 0Eh and 14h back down out of such a
; room. 9, 0Ah, 13h and 15h work as 1, 0Fh and 10h as 2. 0 is an empty slot.
; state: 0 shut, 1 opening, 2 open, 3 he goes through, 4 shutting (0Bh, 0Ch and 13h).
    STRUCT door
kind        BYTE
state       BYTE
pos_y       BYTE
pos_x       BYTE
card        BYTE     ; 0 needs none, 1 to 9 that card, FFh none will do
id          BYTE     ; within the zone, rooms included. Indexes door_flags and door_targets
slide       BYTE     ; how far it has slid
height      BYTE     ; from door_sizes
width       BYTE
open_now    BYTE     ; 1 from outside: it opens by itself, whatever the card
shut_wait   BYTE     ; frames open before it shuts, from 14h
field_0b    BLOCK 5
    ENDS
