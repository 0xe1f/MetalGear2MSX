; Banks 1, 2, 3 at 6000h / 8000h / A000h. page_123 maps this window.
; slot_page2 finishes enable_page2 (ENASLT on page 2). cart_slot stores
; the slot id at cart_slot_id.

; --- bank 1 @ 6000h ---
slot_page2:
	and 080h
	or c
	ld c,a
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	and 00ch
	or c
	ld h,080h
	jp ENASLT

cart_slot:
	call RSLREG
	rrca
	rrca
	and 003h
	ld c,a
	ld b,000h
	ld hl,EXPTBL
	add hl,bc
	or (hl)
	ld c,a
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	and 00ch
	or c
	ld (cart_slot_id),a
	ret
; 602Dh. Boot calls this when the H.PHYD hook is not RET, so a disk drive is there.
; Points DISKVE at disk_err_ptr in bank 06 and copies the disk work area at DD00h to
; 9600h in the RAM of ram_slot: 1680h bytes with no SRAM cartridge, 2FFh with one.
disk_stash:
	ld hl,bank_06.disk_err_ptr
	ld (DISKVE),hl
	ld a,(ram_slot)
	ld h,080h
	call ENASLT
	di
	ld a,(sram_id)
	inc a
	ld bc,002ffh
	jr nz,disk_stash_copy
	ld bc,01680h
disk_stash_copy:
	ld hl,cell_map
	ld de,09600h
	ldir
	ld a,(boot_slots)
	jp WSLREG
; 6056h. Zero from play_on for 26C0h bytes, then set the bar bytes.
play_ram_clear:
	ld hl,play_on
	ld bc,026bfh
	call fill_byte
; 605Fh. Store 20h at player_health_max and player_health, at player_oxygen_max and player_oxygen, and at gas_left_max and the next byte.
set_bars:
	ld a,020h
	ld hl,player_health_max
	ld (hl),a
	inc l
	ld (hl),a
	ld hl,player_oxygen_max
	ld (hl),a
	inc l
	ld (hl),a
	ld hl,gas_left_max
	ld (hl),a
	inc l
	ld (hl),a
	ret
; 6074h. Clear E0h by 14h at (0, C0h) on vram_page.
wipe_c0:
	ld a,(vram_page)
; 6077h. The same clear on page A.
wipe_c0_page:
	ld d,a
	xor a
	ld hl,000c0h
	ld bc,0e014h
	jp hmmv
; 6082h. A picks one of the eight lists of trigger records in slots_8000: the calls of
; that codec slot. The first record that fits is taken.
slot_records_walk:
	ld hl,bank_30_31.slots_8000
	call read_word
	call lookup_word
; Walks trigger records at HL to the first one that fits, and takes it (take_rec). FFh
; ends the list. A record that starts with FEh is a later part of a hit, so its five
; bytes are skipped.
records_walk:
	ld a,(hl)
	cp 0ffh
	ret z
	cp 0feh
	jr nz,records_walk_test
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	jr records_walk
records_walk_test:
	call record_match
	ld a,(codec_hit)
	or a
	jr z,records_walk
; 60A3h. A is the record byte and HL+1 is stored at codec_rec. 0 stores the following word at codec_script. 1 picks a record. Any other value clears codec_hit.
take_rec:
	ld a,(hl)
	inc hl
	ld (codec_rec),hl
	or a
	jr z,rec_word
	dec a
	jp z,rec_roll
	xor a
	ld (codec_hit),a
	ret
rec_word:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	or h
	jr z,rec_clr
	ld (codec_script),hl
	ret
rec_clr:
	xor a
	ld (codec_hit),a
	ret
; 60C4h. Whether the trigger record at HL fits: its story flags are all set (match_nibs)
; and, with bit 7 of the header, Snake is on the zone and screen it names, or in the
; room when that byte is 14h or more. Sets codec_hit.
record_match:
	push hl
	call match_nibs
	pop de
	ld a,(de)
	bit 7,a
	jr z,record_match_any_place
	ld d,h
	ld e,l
	jr nc,record_match_no
	ld a,(hl)
	cp 014h
	jr nc,record_match_room
	ld a,(pager_index)
	cp (hl)
	jr nz,record_match_no
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,record_match_no
	inc hl
	jr record_match_yes
record_match_room:
	inc hl
	ld a,(gfx_id)
	cp (hl)
	jr nz,record_match_no
	inc hl
	jr record_match_yes
record_match_no:
	inc de
	inc de
	inc de
	inc de
	inc de
	ex de,hl
	ret
record_match_any_place:
	jr c,record_match_yes
	inc hl
	inc hl
	inc hl
	ret
record_match_yes:
	ld a,001h
	ld (codec_hit),a
	ret
; 6104h. The low nibble of the header counts the story flag ids after it. Carry is a hit.
; Bit 4 clear, which every record in bank 30 uses: a hit needs all of them set.
; A count of 0 always hits.
; Bit 4 set: meant as "any one", but a set flag before the last one leaves through
; nib_rest, which clears carry, so it hits only when the last flag is set and the
; ones before it are clear. No record sets bit 4 (docs/UNUSED.md).
match_nibs:
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(hl)
	inc hl
	bit 4,a
	jr nz,nib_one
	ld a,b
	or a
	jr nz,nib_every
	scf
	ret
nib_every:
	ld a,(hl)
	call test_story_keep
	jr z,nib_rest
	inc hl
	djnz nib_every
	scf
	ret
nib_rest:
	inc hl
	djnz nib_rest
	and a
	ret
nib_one:
	ld a,(hl)
	call test_story_keep
	jr nz,nib_found
	inc hl
	djnz nib_one
	and a
	ret
nib_found:
	inc hl
	djnz nib_rest
	scf
	ret
; 6134h. Call test_story with banks 1-3 mapped, then page pair 30. The flags from that call are kept.
test_story_keep:
	push bc
	push hl
	call page_123
	call test_story
	call page_pair_30
	pop hl
	pop bc
	ret
rec_roll:
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ld a,(hl)
	push af
	inc hl
	ld e,l
	ld d,h
	add a,a
	ld c,a
	ld b,000h
	add hl,bc
	pop bc
	push bc
	call random_100
	pop bc
	ld c,b
rec_roll_loop:
	dec b
	cp (hl)
	jr c,rec_roll_pick
	inc hl
	ld (scratch+5),a
	ld a,b
	or a
	ld a,(scratch+5)
	jr nz,rec_roll_loop
rec_roll_pick:
	ld a,c
	sub b
	dec a
	add a,a
	ld h,d
	ld l,e
	call add_hl_a
	jp rec_word
; 6172h. A random number from 0 to 99.
random_100:
	ld a,r
	ld c,a
	ld a,(tick)
	xor c
	rlca
	rlca
	rlca
	cp 064h
	ret c
	sub 064h
	ret
; 6182h. Goes on with the script list at codec_rec. An FEh entry is a pause: its count
; goes to codec_wait, the next script is picked and codec_step goes to codec_talk_pause.
; The end of the list goes two steps on, to codec_talk_end.
codec_list_resume:
	ld hl,(codec_rec)
	call page_pair_30
	call codec_list_step
	call after_123_a000_09
	jr nc,codec_list_end
	call page_pair_30
	ld a,(hl)
	ld (codec_wait),a
	inc hl
	call take_rec
	call after_123_a000_09
	jp bank_09.codec_step_next
codec_list_end:
	call bank_09.codec_step_next
	inc (hl)
	ret
; 61A6h. To the byte after the word at HL. Carry when it is FEh, a pause with another
; text after it.
codec_list_step:
	inc hl
	inc hl
	ld a,(hl)
	cp 0ffh
	jr z,codec_list_step_end
	cp 0feh
	jr nz,codec_list_step_end
	inc hl
	scf
	ret
codec_list_step_end:
	and a
	ret
; 61B6h. opening_on clear pages pair 30. Any other value pages pair 32.
page_call_text:
	ld a,(opening_on)
	or a
	jp z,page_pair_30
	jp page_pair_32
; 61C0h. Blit, then page pair 04 and bank 0E.
blit_0e:
	call text_box_open
pair04_0e:
	call page_pair_04
	jp page_a000_0e
; 61C9h. Open the kind-2 list, then page pair 04 and bank 0E.
kind_0e:
	call list_kind2
	jr pair04_0e
; 61CEh. Store 1 at text_box_narrow, blit, then fall into list_kind2.
text_box_open:
	ld a,001h
	ld (text_box_narrow),a
; 61D3h. The blit and list_kind2 without storing text_box_narrow.
blit_kind2:
	ex de,hl
	push hl
	call page_123
	call text_box_keep
	pop de
; 61DCh. Page pair 32. D selects the word at 8000h. Kind 2 then pages bank 0A.
list_kind2:
	call page_pair_32
	ld a,d
	ld hl,bank_32_33.slots_8000
	call read_word
	call lookup_word
	call text_box_redraw
	call after_123_pair_04
	ld a,(ix+actor.kind)
	cp 002h
	ret nz
	jp page_a000_0a
; 61F8h.. Run the text_open handler and page bank 0E.
run_0e:
	call text_step_04
	jp page_a000_0e
; 61FEh.. Run the text_open handler and page bank 0A. A is the byte at text_open.
text_step_0a:
	call text_step
	ld a,(text_open)
	and a
	call after_123_pair_04
	jp page_a000_0a
; 620Bh.. Run the text_open handler and page bank 08.
run_08:
	call text_step_04
	jp page_a000_08
; 6211h. Opens the narrow text box of a child or the pigeon, at the top or at the
; bottom, away from Snake. The child's guard.route picks the text. The pigeon always has
; 0Fh, the note on its leg.
touch_text_open:
	ld a,001h
	ld (text_box_narrow),a
	ld a,(pos_y)
	cp 060h
	ld l,010h
	jr nc,touch_text_open_at
	ld l,090h
touch_text_open_at:
	call page_123
	push hl
	call text_box_keep
	pop de
	call page_pair_32
	ld a,(ix+actor.kind)
	cp kind_pigeon
	ld a,(ix+guard.route)
	jr nz,touch_text_open_pick
	ld a,00fh
touch_text_open_pick:
	ld hl,bank_32_33.slots_8000+2
	call read_word
	call lookup_word
	call text_box_redraw
	jp page_04_08
; 6247h. Run the text_open handler and return through pair 04.
text_step_04:
	call text_step
	ld a,(text_open)
	and a
	jr back_04p
; 6250h. Three calls the radio makes by itself around the bosses. A: 0 as Ultrabox
; comes, 1 Night Sight, 2 Petrovich. Opens the radio, play step 4.
boss_call_start:
	cp 001h
	ld hl,bank_30_31.slots_8000+16
	jr c,boss_call_start_list
	ld hl,bank_30_31.slots_8000+18
	jr z,boss_call_start_list
	ld hl,bank_30_31.slots_8000+20
boss_call_start_list:
	call page_pair_30
	call read_word
	call calls_find
	ld a,001h
	ld (incoming_call),a
	call radio_open_far
	ld a,004h
	ld (seq_id),a
back_04p:
	jp after_123_pair_04
; 6278h. Increment rank, add 8 to player_health_max, clear the bar, and redraw it. Return through pair 04. boss_reward calls this when the kind's byte is 0.
bar_step:
	ld hl,rank
	inc (hl)
	ld hl,player_health_max
	ld a,(hl)
	add a,008h
	ld (hl),a
	ld hl,010c8h
	ld bc,06f08h
	ld a,(vram_page)
	ld d,a
	xor a
	call hmmv
	call life_bar_draw
	call life_bar_box
	jr back_04p
; 6299h. Writes 70h over B rows of C cells of cell_map, at the place in DE. Nothing
; calls it (docs/UNUSED.md).
map_fill_70:
	ld hl,scratch+1
	ld (hl),070h
	ld a,001h
	ld (scratch+2),a
	jr map_rows
; 62A5h. The same with 0, floor. The doors of bank 0F open the walls of cell_map with
; it.
map_fill_0:
	ld hl,scratch+1
	ld (hl),000h
	ld a,001h
	ld (scratch+2),a
	jr map_rows
; 62B1h. scratch+2 is cleared, then the rows are copied into the map at DD00h.
row_copy:
	xor a
	ld (scratch+2),a
map_rows:
	ld a,d
	call pix_cell
	ld d,a
	ld a,e
	call pix_cell
	push hl
	push de
	push bc
	ld hl,00000h
	ld b,a
	or a
	jr z,map_rows_at
	ld de,00018h
map_rows_down:
	add hl,de
	djnz map_rows_down
map_rows_at:
	pop bc
	pop de
	ld e,d
	ld d,000h
	add hl,de
	ld de,cell_map
	add hl,de
	ld d,h
	ld e,l
	pop hl
map_rows_loop:
	push bc
	push de
	call copy_row
	pop de
	pop bc
	ld a,018h
	call add_de_a
	djnz map_rows_loop
	ret
; 62EAh. A is shifted right 3, then masked to 1Fh.
pix_cell:
	rra
	rra
	rra
	and 01fh
	ret
; 62F0h. scratch+2 clear copies C bytes with ldir. Otherwise copy C bytes from (HL) without stepping HL.
copy_row:
	ld a,(scratch+2)
	or a
	jr nz,row_byte
	ld b,000h
	ldir
	ret
row_byte:
	ld a,(hl)
	ld (de),a
	inc de
	dec c
	jr nz,row_byte
	ret
; 6302h. A part of a face: its record in bank 2C adds to the place in DE and gives the
; size and the tiles.
face_part_place:
	call page_pair_2c
	call lookup_word
	ld a,(hl)
	add a,e
	ld e,a
	inc hl
	ld a,(hl)
	add a,d
	ld d,a
	inc hl
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	jr page_done
; 631Ah. The name of the thing in A, and under it "obtained".
pickup_text_draw:
	push af
	call page_pair_32
	call pickup_text_place
	ld hl,bank_32_33.slots_8000+6
	call read_word
	push de
	call list_blit
	pop de
	ld a,e
	sub 008h
	ld e,a
	pop af
	ld hl,bank_32_33.slots_8000+10
	call read_word
	call lookup_word
	call list_blit
page_done:
	jp page_123
; 6340h. The place of the text in the box of a pickup: at the top, or at the bottom when
; Snake is in the upper part.
pickup_text_place:
	ld de,03818h
	ld a,(pos_y)
	cp 070h
	ret nc
	ld e,0a8h
	ret
; 634Ch. "But there is no way to use it, so I'll throw it away."
pickup_text_useless:
	call page_pair_32
	call pickup_text_place
	ld a,e
	sub 008h
	ld e,a
	ld hl,bank_32_33.slots_8000+8
	call read_word
	call list_blit
	jr page_done
; 6361h. Whether somebody has something to say on this screen: codec_hit, from the
; trigger list place_calls. CALL then blinks.
calls_screen_find:
	call page_pair_30
	ld hl,bank_30_31.slots_8000+14
	call read_word
	call page_123
; 636Dh. Walks the trigger list at HL (records_walk).
calls_find:
	xor a
	ld (codec_hit),a
	call page_pair_30
	call records_walk
	jr page_done
; 6379h. opening_on clear pages pair 30. Any other value pages pair 32.
page_script_text:
	ld a,(opening_on)
	or a
	jp z,page_pair_30
	jp page_pair_32
; 6383h. Looks the script in HL up in the table of 24h scripts that change something
; when they are read. Carry: it is there, and A is its number.
script_mark_find:
	call page_pair_30
	push hl
	pop bc
	exx
	ld b,000h
	exx
	ld hl,bank_30_31.slots_8000+12
	call read_word
script_mark_find_loop:
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld a,c
	cp e
	jr nz,script_mark_find_next
	ld a,b
	cp d
	jr nz,script_mark_find_next
	exx
	ld a,b
	exx
	scf
	jr back_09c
script_mark_find_next:
	inc hl
	exx
	inc b
	ld a,b
	exx
	cp 024h
	jr nz,script_mark_find_loop
	and a
	jr back_09c
; 63AFh. The speaker of the script at HL, its second byte.
script_speaker_hl:
	call page_script_text
	inc hl
	ld a,(hl)
	jr back_09c
; 63B6h. The speaker of the script at codec_script.
script_speaker:
	call page_call_text
	ld hl,(codec_script)
	inc hl
	ld a,(hl)
	jr back_09c
; 63C0h. The answer of slot A on the radio, if there is one: codec_hit. Slot 9 (140.07)
; indexes past codec_answers, so the walk reads page 0 and ends with codec_hit clear: no
; answer.
codec_slot_answer:
	call page_pair_30
	call slot_records_walk
back_09c:
	jp after_123_a000_09
; 63C9h. The call at the start of the game: Snake, then Campbell.
calls_opening:
	ld hl,bank_30_31.slots_8000+8
	jr calls_find_word
; 63CEh. The call in scene 8: the last stand.
calls_last_stand:
	ld hl,bank_30_31.slots_8000+4
	jr calls_find_word
; 63D3h. The call in scene 9: the helicopter.
calls_rescue:
	ld hl,bank_30_31.slots_8000+6
	jr calls_find_word
; 63D8h. The call in scene 7: after Big Boss, with Holly.
calls_holly_back:
	ld hl,bank_30_31.slots_8000+10
	jr calls_find_word
; 63DDh. The call in scene 3: Natasha in the toilet.
calls_toilet:
	ld hl,bank_30_31.slots_8000+2
calls_find_word:
	call page_pair_30
	call read_word
	call calls_find
	jr back_09c
; 63EBh.. Zero 80h bytes at CC80h, 80h at CC00h, and 10h at camo_mat.
clear_slots:
	ld hl,mines
	ld bc,0007fh
	call fill_byte
	ld hl,plastics
	ld bc,0007fh
	call fill_byte
	ld hl,camo_mat
	ld bc,0000fh
	jp fill_byte
; 6406h. DE to the speed of the shot at IX, two words.
shot_speed_ptr:
	push ix
	pop de
	ld a,006h
	jp add_de_a
; 640Eh. The first call, once Snake has landed: opens the radio by itself, play step 4.
opening_call_start:
	call after_123_a000_09
	call calls_opening
	ld a,001h
	ld (incoming_call),a
	call bank_09.radio_open
	ld a,004h
	ld (seq_id),a
back_0b:
	jp after_123_a000_0b
; 6424h.. Call bank_07.ground_taken under bank 07 and return through bank 0B.
ground_taken_0b:
	call after_123_a000_07
	call bank_07.ground_taken
	jr back_0b
; 642Ch. discard_mode clear returns. busy set returns. burn_wait counts down
; from 10h, then player_health. At 0, store 0140h at death_wait_left. seq_id 0 stores
; act_death_wait and calls bgm_death. Any other seq_id clears play_on. Then life_bar_draw.
bar_tick:
	ld a,(discard_mode)
	or a
	ret z
	ld a,(busy)
	or a
	ret nz
	ld hl,burn_wait
	dec (hl)
	ret nz
	ld (hl),010h
	ld hl,player_health
	dec (hl)
	jr nz,bar_draw
	ld hl,00140h
	ld (death_wait_left),hl
	ld a,(seq_id)
	or a
	jr nz,bar_seq
	ld hl,player_state
	ld (hl),act_death_wait
	call bgm_death
	jr bar_draw
bar_seq:
	xor a
	ld (play_on),a
bar_draw:
	jp life_bar_draw
; 6460h. One row of the staff roll, 12h cells at HL, just below the picture on page 2.
staff_row_draw:
	call page_pair_39
	ld de,000f0h
	ld bc,00112h
	call grid_page2_80
back_0dp:
	jp after_123_pair_0d
; 646Fh. Z at the FFh that ends the staff roll.
staff_row_last:
	call page_pair_39
	ld a,(hl)
	cp 0ffh
	jr back_0dp
; 6477h. One letter of a name of the cast, two cells high.
cast_letter_draw:
	ld bc,00201h
; 647Ah. The same with the size in BC.
cast_cells_draw:
	call page_a000_36
	call grid_lmmm3_both_c0
	jr back_0dp
; 6482h. How far the next letter is to the right. FFh ends the name.
cast_letter_step:
	call page_a000_36
	ld a,(hl)
	jr back_0dp
; 6488h. rank 0 returns. Otherwise player_health_max and player_health become rank*8+20h.
set_max_health:
	ld a,(rank)
	or a
	ret z
	ld b,a
	xor a
set_max_health_loop:
	add a,008h
	djnz set_max_health_loop
	add a,020h
	ld hl,player_health_max
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; 649Ch. Where the picture of a weapon or an item is on page 3, from the table at HL.
icon_place:
	call page_a000_38
	call lookup_word
	jp after_123_a000_0a
; 64A5h.. Page pair 32. epilogue_text_id selects a word from epilogue_texts. Return through pair 0D.
epilogue_text_word:
	call page_pair_32
	ld hl,bank_32_33.slots_8042
	call read_word
	ld a,(epilogue_text_id)
	call lookup_word
	jp after_123_pair_0d
; 64B7h.. Page pair 32, draw the list at HL, and return through bank 0A.
menu_list_draw:
	call page_pair_32
	call read_word
	call list_lmmm
back_0a2:
	jp after_123_a000_0a
; 64C3h. The caption of a menu at (0Ch, 94h): A picks the text from the table at HL.
caption_draw:
	call page_pair_32
	call read_word
	call lookup_word
	ld de,00c94h
	call list_blit
	jr back_0a2
; 64D4h.. Page bank 06, call bank_06.eye_frame, and return through banks 1-3.
eye_frame_far:
	call page_a000_06
	call bank_06.eye_frame
	jp page_123
; 64DDh.. Fill the text_open record at (10h, 98h) with B of 4, and page pair 0D.
text_box_open_0d:
	ld de,01098h
	ld b,004h
	call arm_box
	jp page_pair_0d
; 64E8h. Snake calls: "This is Solid Snake. Please respond..." (text_snake_calling).
snake_call_box_09:
	call page_pair_30
	ld hl,bank_30_31.slots_8000+22
	call read_word
	call after_123_a000_09
; 64F4h. Draw the 4-row box at (10h, 98h) and return through bank 09.
arm_box_09:
	ld de,01098h
	ld b,004h
	call arm_box
	jr back_09d
; 64FEh. text_box_redraw, returning through bank 09.
text_box_redraw_09:
	call text_box_redraw
back_09d:
	jp page_a000_09
; 6504h. E is text_box_pos+4. Draw the 99h box and outline it.
text_box_redraw:
	ld a,(text_box_pos)
	add a,004h
	ld e,a
	jr box_draw
; 650Ch.. pos_y below 80h uses E of 80h, otherwise 20h. Draw the 99h box and outline it.
box_pos:
	ld a,(pos_y)
	cp 080h
	ld e,020h
	jr nc,box_draw
	ld e,080h
box_draw:
	ld d,008h
	ld b,004h
	call arm_box
	ld a,d
	sub 004h
	ld h,a
	ld a,e
	sub 004h
	ld l,a
	ld a,(text_box_narrow)
	and a
	ld bc,0b828h
	jr nz,box_draw_size
	ld b,0e0h
box_draw_size:
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	push bc
	call hmmv
	pop de
	pop hl
	ld c,007h
	ld a,(vram_page)
	jp rect
; 6546h. Page for the box, fill the text_open record, and return through banks 1-3.
arm_box:
	call page_seq
	call fill_text_box
	jp page_123
; 654Fh. A below 4 is stored at text_open, otherwise 4. The record bytes land at text_open through text_skip.
fill_text_box:
	ld a,(hl)
	cp 004h
	inc hl
	jr c,text_box_start
	dec hl
	ld a,004h
text_box_start:
	ld (text_open),a
	ld a,(hl)
	ld (speaker_id),a
	ld (text_ptr),hl
	ld (text_top),de
	ld (text_y),de
	ld a,b
	ld (text_lines),a
	xor a
	ld h,a
	ld l,a
	ld (text_pos),hl
	ld (text_state),a
	ld (text_skip),a
	inc a
	ld (text_letter_wait),a
	ret
; 657Fh.. Run the text_open handler and page bank 09.
text_step_09:
	call text_step
	jp page_a000_09
; 6585h.. Run the text_open handler and page pair 0D.
text_step_0d:
	call text_step
	jp page_pair_0d
; 658Bh. text_open clear returns. The next byte selects one of five handlers.
text_step:
	ld hl,text_open
	ld a,(hl)
	and a
	ret z
	ld b,a
	inc l
	ld a,(hl)
	call dispatch_a

jt_6597_start:
	defw text_page
	defw text_wait_blink
	defw text_type
	defw text_delay
	defw text_wait_close
jt_6597_end:
; 65A1h. Page for the box. B selects a word at 65AAh through dispatch_hl.
text_page:
	call page_seq
	ld a,b
	ld hl,065aah
	call dispatch_hl
	jp page_123
	defw text_pace_1,text_pace_4,text_pace_2			; the type byte 2, 3, 4 picks the wait
; 65B4h. Carry from the edge test returns. Otherwise blit tile E2h at text_y and store 38h at text_x.
text_wait_blink:
	call text_key_test_box
	ret c
	ld de,(text_y)
	ld a,0e2h
	call tile_blit
	ld a,038h
	ld (text_x),a
	ret
; 65C7h. H is 8. text_box_narrow set uses B of B0h, otherwise D8h. Carry from the edge test returns.
text_type:
	ld h,008h
	ld a,(text_box_narrow)
	and a
	ld b,0b0h
	jr nz,text_type_key
	ld b,0d8h
text_type_key:
	call text_key_test
	ret c
	call page_seq
	ld de,(text_pos)
	ld hl,(text_ptr)
	ld bc,text_open
	add hl,de
	ld a,(hl)
	call page_123
	cp 004h
	jr c,text_type_set
	ld a,004h
	ld (bc),a
	ret
text_type_set:
	ld (bc),a
	inc de
	ld (text_pos),de
	ret
; 65F8h. H is 30h. text_box_narrow set uses B of B0h, otherwise 88h. Then the edge test.
text_key_test_box:
	ld h,030h
	ld a,(text_box_narrow)
	and a
	ld b,088h
	jr nz,text_key_test
	ld b,0b0h
; 6604h. L is the byte at text_top. A trigger edge wipes the box. Otherwise tick bit 3 picks C and calls text_mark_draw.
text_key_test:
	ld a,(text_top)
	ld l,a
	ld a,(func_edge)
	and 020h
	jr nz,text_key_hit
	ld a,(input_edge)
	and 030h
	jr z,text_mark_blink
text_key_hit:
	ex de,hl
	ld hl,text_key
	ld a,(hl)
	dec a
	jr nz,text_box_wipe
	inc (hl)
text_box_wipe:
	ex de,hl
	ld (text_y),hl
	ld a,(text_lines)
	add a,a
	add a,a
	add a,a
	ld c,a
	ld a,(text_state)
	cp 004h
	jr nz,text_box_wipe_go
	ld a,h
	sub 028h
	ld h,a
	ld a,b
	add a,028h
	ld b,a
text_box_wipe_go:
	ld a,(vram_page)
	ld d,a
	ld a,099h
	call hmmv
	xor a
	ld (text_state),a
	ld (text_skip),a
	ret
text_mark_blink:
	ld a,(tick)
	and 008h
	ld c,001h
	jr z,text_mark_put
	ld c,000h
text_mark_put:
	call text_mark_draw
	scf
	ret
; 665Ah. text_close_wait counts down. At 0 the record is cleared.
text_delay:
	ld hl,text_close_wait
	dec (hl)
	ret nz
	jr text_close
; 6661h. Carry from the edge test returns. Otherwise clear text_open.
text_wait_close:
	call text_key_test_box
	ret c
text_close:
	xor a
	ld (text_open),a
	ret
; 666Ah. opening_on or ending_on set pages pair 32. seq_id 4 pages pair 30. Otherwise pair 32.
page_seq:
	ld a,(opening_on)
	or a
	jp nz,page_pair_32
	ld a,(ending_on)
	or a
	jp nz,page_pair_32
	ld a,(seq_id)
	cp 004h
	jp z,page_pair_30
	jp page_pair_32
; 6683h.. text_skip set steps the record. A trigger edge stores 1 and returns. Otherwise C is 2 and text_letter_wait counts down into the step.
text_pace_2:
	ld hl,text_skip
	ld a,(hl)
	and a
	jr nz,text_letter
	ld a,(input_edge)
	and 030h
	jr nz,text_skip_on
	ld c,002h
	jr text_pace_count
text_skip_on:
	ld (hl),001h
	ret
; 6698h.. The same wait, with C of 1.
text_pace_1:
	ld hl,text_skip
	ld a,(hl)
	and a
	jr nz,text_letter
	ld a,(input_edge)
	and 030h
	jr nz,text_skip_on
	ld c,001h
	jr text_pace_count
; 66AAh.. The same wait, with C of 4.
text_pace_4:
	ld hl,text_skip
	ld a,(hl)
	and a
	jr nz,text_letter
	ld a,(input_edge)
	and 030h
	jr nz,text_skip_on
	ld c,004h
text_pace_count:
	ld hl,text_letter_wait
	ld a,(hl)
	and a
	jr z,text_letter
	dec (hl)
	ret nz
	ld (hl),c
text_letter:
	ld hl,(text_pos)
	inc hl
	ld (text_pos),hl
	dec hl
	ld de,(text_ptr)
	add hl,de
	ld a,(hl)
	ld de,(text_y)
	ld b,a
	inc a
	jr z,text_end
	inc a
	jp z,text_newline
	inc a
	jp z,text_next_page
	inc a
	jp z,text_next_box
	inc a
	jp z,text_end_key
	ld a,b
	sub 076h
	cp 00ah
	jr c,text_speaker_draw
	ld a,b
	sub 0d4h
	cp 00ch
	jr nc,text_tile_draw
	add a,00ah
	jr text_speaker_draw
text_tile_draw:
	ld a,b
	call tile_blit
	ld a,c
	and a
	jr z,text_tile_next
	ld hl,(text_pos)
	inc hl
	ld (text_pos),hl
text_tile_next:
	ld hl,text_x
	ld a,(hl)
	add a,008h
	ld (hl),a
	ld a,(text_skip)
	and a
	ret z
	jp text_letter
text_speaker_draw:
	call page_pair_32
	call blit_speaker
	jp page_seq
; 6723h. B is stored at speaker_id and 38h at text_x. A selects a name from speaker_names, then tile E2h is drawn at Y 30h.
blit_speaker:
	push af
	ld a,b
	ld (speaker_id),a
	ld a,038h
	ld (text_x),a
	pop af
	ld d,008h
	ld hl,bank_32_33.slots_8000+4
	call read_word
	call lookup_word
blit_speaker_loop:
	ld a,(hl)
	ld b,a
	inc b
	jr z,blit_speaker_mark
	call tile_blit
	ld a,d
	add a,008h
	ld d,a
	jr blit_speaker_loop
blit_speaker_mark:
	ld d,030h
	ld a,0e2h
	jp tile_blit
text_end:
	ld a,0e3h
	call tile_blit
	ld a,01eh
	ld (text_close_wait),a
	ld a,003h
	ld (text_state),a
	xor a
	ld (speaker_id),a
	ret
text_newline:
	ld hl,text_y
	ld a,(hl)
	add a,008h
	ld (hl),a
	inc hl
	ld (hl),038h
	ld a,(text_skip)
	and a
	ret z
	jp text_letter
text_next_page:
	ld a,030h
	ld (text_x),a
; 6779h. The text stops at a mark, and text_state goes on to the state that waits for
; the key.
text_stop:
	ld a,0e3h
	call tile_blit
	ld c,001h
	call text_mark_draw
	ld hl,text_state
	inc (hl)
	ret
; 6788h. The mark in the last line of the box, drawn (C set) or wiped (C clear). It
; blinks while the game waits for a key.
text_mark_draw:
	ld a,(text_lines)
	dec a
	add a,a
	add a,a
	add a,a
	ld b,a
	ld a,(text_top)
	add a,b
	ld e,a
	ld a,(text_box_narrow)
	and a
	ld d,0b0h
	jr nz,text_mark_draw_at
	ld d,0d8h
text_mark_draw_at:
	ld a,c
	and a
	jr z,text_mark_wipe
	ld a,0ech
	jp tile_blit
text_mark_wipe:
	ex de,hl
	ld bc,00808h
	ld a,(vram_page)
	ld d,a
	ld a,(ending_on)
	or a
	ld a,099h
	jp z,hmmv
	xor a
	jp hmmv
text_next_box:
	call text_stop
	inc (hl)
	ret
text_end_key:
	call text_stop
	ld (hl),004h
	ld a,001h
	ld (text_key),a
	ret
flip_sat:
	ld hl,(sat_color)
	bit 2,h
	ld hl,0f600h
	ld de,0f400h
	ld bc,0e705h
	jr z,sat_regs
	ld hl,0f200h
	ld de,0f000h
	ld b,0efh
sat_regs:
	ld (sat_attr),hl
	ld (sat_color),de
	jp set_vreg
; 67EFh. Upload the sprites and page bank 0F.
upload_sat_0f:
	call upload_sat
	jp page_a000_0f
; 67F5h. Sends the sprites to VRAM. Only eight sprites show on one line, so most screens
; send them from another start each frame (sprite_rotate), and those over the limit
; flicker instead of being gone. Some places need a fixed order: Snake as he
; throws his things away, the sauna man, Grey Fox, two guards on the roof, the bosses.
; split_on moves them by split_scroll.
upload_sat:
	call sat_blank_hidden
	ld a,(follow_mode)
	or a
	jr z,sat_main
	ld a,(scene_id)
	cp 009h
	jr z,sat_main
	call page_a000_0b
	call bank_0b.follow_sprites_send
	jp page_123
sat_main:
	ld a,(discard_mode)
	or a
	jp nz,sat_discard
	ld a,(sauna_man_room)
	and a
	jp nz,sat_rev
	ld a,(grey_fox_on)
	cp 002h
	jp z,sat_rev
	and a
	jp nz,sat_grey_fox
	ld a,(pager_index)
	ld b,a
	cp 00fh
	jp z,sat_roof
	ld a,(boss_burst_on)
	and a
	jp nz,sat_copy
	ld a,(phase)
	and a
	jr nz,sat_test_b1
	ld a,(cell0)
	ld c,a
	cp 007h
	jr nz,sat_test_b1
	ld a,c
	sub 009h
	cp 002h
	jp c,sat_part
sat_test_b1:
	ld a,b
	cp 013h
	jr nz,sat_rows
	ld a,c
	cp 004h
	jp z,sat_dir2
sat_rows:
	ld hl,sprite_rotate
	ld a,(hl)
	add a,068h
	and 078h
	ld (hl),a
	ld a,(00007h)
	ld c,a
	ld hl,(sat_color)
	xor a
	call vram_addr_w
	ld a,(sprite_rotate)
	ld d,010h
	add a,a
color_row:
	ld h,06dh
	ld l,a
	add hl,hl
	ld b,020h
	otir
	add a,090h
	dec d
	jr nz,color_row
	ld a,(split_on)
	and a
	ld e,000h
	jr z,attr_base
	ld a,(split_scroll)
	ld e,a
attr_base:
	ld a,(sprite_rotate)
	ld d,010h
	ld h,0dch
attr_row:
	ld b,008h
	ld l,a
	ex af,af'
attr_out:
	ld a,l
	and 003h
	ld a,(hl)
	jr nz,attr_byte
	add a,e
	cp 0d8h
	jr nz,attr_byte
	inc a
attr_byte:
	out (c),a
	inc l
	djnz attr_out
	ex af,af'
	add a,048h
	and 078h
	dec d
	jr nz,attr_row
	ret
sat_discard:
	ld a,(dir)
	dec a
	jr z,sat_discard_up
	ld a,(split_on)
	or a
	jp z,upload_sprites
sat_copy:
	ld hl,sprite_color
	ld bc,00200h
	call sat_src
	ld a,(00007h)
	ld c,a
	ld hl,(sat_attr)
	xor a
	call vram_addr_w
	ld hl,sprite_attr
	ld b,080h
	ld a,(split_on)
	ld e,000h
	and a
	jr z,sat_attr_out
	ld a,(split_scroll)
	ld e,a
sat_attr_out:
	ld a,b
	and 003h
	ld a,(hl)
	jr nz,sat_attr_byte
	add a,e
	cp 0d8h
	jr nz,sat_attr_byte
	inc a
sat_attr_byte:
	out (c),a
	inc hl
	djnz sat_attr_out
	ret
sat_discard_up:
	ld hl,sprite_color+080h
	ld bc,00180h
	call sat_src
	ld hl,(sat_color)
	ld de,00180h
	add hl,de
	ex de,hl
	ld hl,sprite_color
	ld bc,00080h
	call write_sat
	ld a,(00007h)
	ld c,a
	ld hl,(sat_attr)
	xor a
	call vram_addr_w
	ld a,(split_on)
	or a
	ld e,000h
	jr z,sat_discard_up_y
	ld a,(split_scroll)
	ld e,a
sat_discard_up_y:
	ld hl,sprite_attr+020h
	ld b,060h
	call sat_attr_out
	ld hl,sprite_attr
	ld b,020h
	jr sat_attr_out
sat_dir2:
	ld a,(dir)
	cp 002h
	jp z,upload_sprites
	jr sat_rev
sat_grey_fox:
	ld a,(screen_id)
	cp 002h
	jp nz,upload_sprites
	ld a,(pos_y)
	ld b,a
	ld a,(bosses+020h+actor.pos_y)
	cp b
	jp c,upload_sprites
	jr sat_rev
; Sends the 16 pairs of sprites in reverse, the last in front.
sat_rev:
	ld hl,sprite_color+01e0h
	ld de,(sat_color)
	ld b,010h
rev_row:
	push bc
	ld bc,00020h
	push bc
	push hl
	call write_sat
	pop hl
	pop bc
	or a
	sbc hl,bc
	ld a,020h
	call add_de_a
	pop bc
	djnz rev_row
	ld hl,sprite_attr+078h
	ld de,(sat_attr)
	ld b,010h
rev_attr:
	push bc
	ld bc,00008h
	push bc
	push hl
	call write_sat
	pop hl
	pop bc
	or a
	sbc hl,bc
	ld a,008h
	call add_de_a
	pop bc
	djnz rev_attr
	ret
sat_roof:
	ld a,(actors+actor.sprite_slots)
	ld b,a
	ld a,(actors+040h+actor.sprite_slots)
	cp b
	jr c,sat_rev
; Sends the sprites from the tenth on first, and then the first ten: those are drawn
; behind them.
sat_part:
	ld hl,sprite_color+0a0h
	ld bc,00160h
	push bc
	call sat_src
	pop bc
	ld hl,(sat_color)
	add hl,bc
	ex de,hl
	ld hl,sprite_color
	ld bc,000a0h
	call write_sat
	ld hl,sprite_attr+028h
	ld de,(sat_attr)
	ld bc,00058h
	push bc
	call write_sat
	pop bc
	ld hl,(sat_attr)
	add hl,bc
	ex de,hl
	ld hl,sprite_attr
	ld bc,00028h
	jr write_sat
; 69D2h. DE is sat_color. Copy BC bytes from HL to that VRAM address.
sat_src:
	ld de,(sat_color)
; 69D6h. A is 0. Copy BC bytes from HL to VRAM at DE.
write_sat:
	xor a
	jp vram_write
; 69DAh. Prison B3 while Metal Gear stands: a sprite put away at Y E0h also loses its
; colors, as the scroll would bring it into view.
sat_blank_hidden:
	ld a,(pager_index)
	cp zone_prison_b3
	ret nz
	ld a,(boss_progress+1)
	inc a
	ret z
	ld hl,sprite_attr
	ld bc,02000h
sat_blank_hidden_loop:
	push bc
	push hl
	ld a,(hl)
	cp 0e0h
	jr nz,sat_blank_hidden_next
	ld l,c
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld de,sprite_color
	add hl,de
	ld bc,0000fh
	call fill_byte
sat_blank_hidden_next:
	pop hl
	inc hl
	inc hl
	inc hl
	inc hl
	pop bc
	inc c
	djnz sat_blank_hidden_loop
	ret
; 6A0Dh. Song 01h. Eight empty streams at priority FFh: everything stops.
snd_silence:
	ld a,001h
	jr stub_jp1
; 6A11h. Song 07h. The beat of the duct music, on the two channels bgm_duct leaves
; free. It starts alone, and bgm_duct joins it after 3 seconds. Plays alone on the
; bridge too, until Metal Gear shoots.
sfx_duct_beat:
	ld a,007h
	jr stub_jp1
; 6A15h. Song 09h. ahead_free plays it when a punch's cell is open.
; grey_fox_throw_punch plays it from an actor timer in grey_fox_punch. The punch swing.
; Was stub_09a.
sfx_punch:
	ld a,009h
	jr stub_jp1
; 6A19h. Song 0Ah. ahead_tail plays it when hollow_wall_here returns carry
; clear: the punch landed on a plain blocked cell. The zone 00 screen 02
; fence did that, and noise_make then stored 4 at noise_wait. Carry set
; plays song 47h instead.
sfx_blocked:
	ld a,00ah
	jr stub_jp1
; 6A1Dh. Song 0Bh. notice_step plays it when the question mark over
; a guard has hopped four times. Without an alert he then says something
; (say_what_sound).
sfx_notice:
	ld a,00bh
	jr stub_jp1
; 6A21h. Song 0Ch. Metal grating underfoot: floor_sound_play index 0,
; surface class 0. Pager 2 uses that class. The same step tails
; into noise_make_06, which arms noise_wait.
sfx_grating:
	ld a,00ch
	jr stub_jp1
; 6A25h. Song 0Dh. shot_sound plays it when suppressor is clear.
; use_handgun and use_smg both take that
; branch. The handgun on screen 09 did, and noise_make stored 4 at
; noise_wait in the same step. suppressor set plays song 3Ah instead.
sfx_shot:
	ld a,00dh
	jr stub_jp1
; 6A29h. Song 0Eh. A grenade is thrown, by Snake or by Red Blaster.
sfx_throw:
	ld a,00eh
	jr stub_jp1
; 6A2Dh. Song 0Fh. guard_killed plays it when an actor is removed.
; actor_hurt reaches that once hits hits 0. actor_kill reaches the same
; call without counting hits. heli_shot_kills jumps here when it clears
; one of three cutscene slots.
sfx_knockout:
	ld a,00fh
	jr stub_jp1
; 6A31h. Song 8Eh. A camera, the sonar, or an infrared beam has found Snake. The
; alert's song follows.
bgm_spotted_sensor:
	call song_due_clear
	ld a,08eh
	jr stub_jp1
; 6A38h. Song 10h. A world pickup. pin_sound plays it after item_give
; grants the pin. mine_pick_up plays it on a crouch or span overlap, camo_mat_pick_up
; on a standing overlap, trash_bag_touch on a kind 18h actor, and trash_touch on
; the piece of refuse on B2.
sfx_pickup:
	ld a,010h
	jr stub_jp1
; 6A3Ch. Song 12h. begin_crouch plays it. slide_tick and the end of
; duct_fall_tick play it too, when the slide ends in the crouch.
sfx_crouch:
	ld a,012h
	jr stub_jp1
; 6A40h. Song 13h. actor_hurt plays it when hits is counted down.
sfx_hit:
	ld a,013h
	jr stub_jp1
; 6A44h. Song 14h. An explosion on Snake's screen, Red Blaster's grenade, one Ultrabox
; beaten, and Big Boss catching fire.
sfx_explosion:
	ld a,014h
	jr stub_jp1
; 6A48h. Song 15h. An explosion on a screen next to Snake's, Metal Gear's missile at the
; edge, and a naval mine.
sfx_explosion_2:
	ld a,015h
	jr stub_jp1
; 6A4Ch. Song 16h. A door starting to slide: elevator steps 3 and 5,
; car_inside_opening, and a map door opening.
sfx_door:
	ld a,016h
	jr stub_jp1
; 6A50h. Song 17h. A placement that finds a free slot plays it: the
; plastic explosive (use_plastic), the mine (use_mine), and the camouflage
; mat (use_camo). A refused placement plays sfx_refuse instead.
sfx_place:
	ld a,017h
	jr stub_jp1
; 6A54h. Song 18h. car_stops plays it when the ride wait ends,
; after elev_floor has caught elev_dest and before the doors open.
sfx_elev_stop:
	ld a,018h
	jr stub_jp1
; 6A58h. Song 19h. The car plays it when car.floor matches elev_floor.
; Step 9 plays it again when elev_floor is about to change.
sfx_elev_slow:
	ld a,019h
	jr stub_jp1
; 6A5Ch. Song 1Ah. guard_fire plays it for a shot whose kind is not 5,
; unless the actor at bosses is kind 2 or 5. State 2 on the floor-2
; soldier armed a kind-4 shot at enemy_shots and took this path.
sfx_gunfire:
	ld a,01ah
	jr stub_jp1
; 6A60h. Song 1Bh. search_count plays it when the phase-1 countdown at
; search_left reaches 0. alert_new_screen_search then clears phase.
sfx_search_end:
	ld a,01bh
	jr stub_jp1
; 6A64h. Song 1Ch. The call signal. call_mark_blink plays it while call_mark_draw
; is up. landing_call arms that animation after the crawl. F4 during it
; sets incoming_call when opening_on is clear.
sfx_call:
	ld a,01ch
	jr stub_jp1
; 6A68h. Jump to sound_play_ram. That copy maps banks 10h-13h, calls 4003h,
; and restores the mapper.
stub_jp1:
	jp sound_play_ram
; 6A6Bh. Song 04h. The two effect channels, at priority 90h: ends a loop such as the
; duct beat or the mouse's squeak.
snd_stop_loop:
	ld a,004h
	jr stub_jp1
; 6A6Fh. Song 1Dh. guard_fire plays it instead of sfx_gunfire while the
; bosses kind is 2. That load is prison B3 (boss_load_prison_b3). Kind 2's kind-1
; handler is the scroll machine, and metal_gear_launch plays this when it
; starts a metal_gear_shots object, after screen 08h. Zone 0Ah loads kind 7
; (boss_load_tower_rear), so a shot there stays sfx_gunfire. blast_scene_shot plays it as its
; first scene step. bosses kind 2 is boss_metal_gear, so this is his gun.
sfx_mg_shot:
	ld a,01dh
	jr stub_jp1
; 6A73h. Song 1Eh. A step in the jungle behind the Tower: floor_sound_play index 6.
; Predator's footsteps are the same.
sfx_step_jungle:
	ld a,01eh
	jr stub_jp1
; 6A77h. Song 1Fh. A step in the swamp: floor_sound_play index 5.
sfx_step_swamp:
	ld a,01fh
	jr stub_jp1
; 6A7Bh. Song 20h. The sand step. floor_sound_play index 4, surface class 4.
; Zanzibar rear screens 0Eh and 0Fh play it on every step. Tower rear
; plays it on tiles 01h..02h and 11h..18h while cell0 is below 4 and
; cell1 is below 8. The step then arms noise_wait. Holly's line
; text_holly_sand is this sand: it squeaks, and they find you.
sfx_sand:
	ld a,020h
	jr stub_jp1
; 6A7Fh. Song 21h. The remote missile and the Stinger leave.
sfx_missile:
	ld a,021h
	jr stub_jp1
; 6A83h. Song 22h. menu_close plays it for a chosen item. discard_weapon
; and discard_apply_equip play it, medicine_use plays it, and holly_handgun_give plays
; it when the handgun is granted. Eating a ration is sfx_recover.
sfx_select:
	ld a,022h
	jr stub_jp1
; 6A87h. Song 23h. The nerve gas in Running Man's room (gfx_id 29h).
; running_man_talk_2 plays it once the message box returns. His text_running_man_gas asks
; whether Snake hears the sound, and says it is nerve gas.
sfx_gas:
	ld a,023h
	jr stub_jp1
; 6A8Bh. Song 24h, a high warble on PSG C and SCC 1. hamster_touch plays it when a
; kind_hamster shares Snake's cell. use_mouse plays it when weapon_mouse (Jerry 2) is set
; down at shots.
sfx_squeak:
	ld a,024h
	jr stub_jp1
; 6A8Fh. Song 25h. Snake sneezes. sneeze_tick, while he has the cold.
sfx_sneeze:
	ld a,025h
	jr stub_jp1
; 6A93h. Song 26h. The owl egg's third frame. owl_quiet plays it when
; equipped_item is the owl egg, and that step also arms noise_wait.
sfx_owl:
	ld a,026h
	jr stub_jp1
; 6A97h. Song 27h. A conveyor belt runs. belts_draw, on the screens of belt_pictures.
sfx_conveyor:
	ld a,027h
	jr stub_jp1
; 6A9Bh. Song 28h. The tap code. tap_code_tick plays it once on gfx_id 2Ah,
; screen 0, and stores the latch at tap_code_on. mark_petro_called sets story_petro_called and
; clears that latch, and the room stops. play_binoculars plays it again on F3 from
; the binoculars seq (0Ch) after look_tick has set pan_moved, while the
; latch is still set. song_28 repeats the phrase 6,1, 6,4, 7,5, 7,3,
; 6,2, with a 40-frame gap inside each pair and an 80-frame gap between.
sfx_tap_code:
	ld a,028h
	jr stub_jp1
; 6A9Fh. Song 29h. The tap code of Campbell's 140.24, sent on 140.66.
; freq_tap_code_check starts it, and snd_stop_sfx ends it.
sfx_tap_code_campbell:
	ld a,029h
	jr stub_jp1
; 6AA3h. Song 2Ah. meter_climb plays it when freq_idx advances from 0,
; and freq_sound_check plays it when freq_idx is 1. The opening call climbed
; freq_idx from 1 to 9 under this.
sfx_freq:
	ld a,02ah
	jr stub_jp1
; 6AA7h. Song 2Bh. The tone of number keys 0, 1, 4, and 7 on the radio (number_key_tone).
sfx_key_tone_1:
	ld a,02bh
	jr stub_jp1
; 6AABh. Song 2Ch. The tone of number keys 2, 5, and 8 on the radio (number_key_tone).
sfx_key_tone_2:
	ld a,02ch
	jr stub_jp1
; 6AAFh. Song 2Dh. The tone of number keys 3, 6, and 9 on the radio (number_key_tone).
sfx_key_tone_3:
	ld a,02dh
	jr stub_jp1
; 6AB3h. Song 2Eh. freq_sound_check plays it when freq_idx passes 8, as the
; transmission cuts off. truck_enter reuses it when the box boards a truck.
sfx_transceiver_cutoff:
	ld a,02eh
	jr stub_jp1
; 6AB7h. Song 2Fh. truck_ride_box_a_end plays it in the truck ride when the
; first box closes, before truck_ride_shake rocks the screen.
sfx_truck_move:
	ld a,02fh
	jr stub_jp1
; 6ABBh. Song 30h. truck_ride_shake plays it in the truck ride when the
; screen shake ends, before the second box.
sfx_truck_stop:
	ld a,030h
	jr stub_jp1
; 6ABFh. Song 82h, the Zanzibar anthem. anthem_tick plays it in gfx_id 02h
; when the fade wait ends. The cassette plays it on uses 1 through 9.
; song_due is cleared first. chan_end sets anthem_done when PSG A finishes,
; and songs_tick then restores bgm_facility.
bgm_anthem:
	call song_due_clear
	ld a,082h
	jr stub_jp1
; 6AC6h. Song 31h. The bucket scrapes over the floor. bucket_tick and step_done, as
; Snake moves in player_state 09h.
sfx_bucket:
	ld a,031h
	jr stub_jp1
; 6ACAh. Song 47h. ahead_tail plays it when a punch meets a closed hollow wall.
sfx_hollow_wall:
	ld a,047h
	jr stub_jp1
; 6ACEh. Song 44h. The ration goes into the acid. acid_fill.
sfx_acid_fill:
	ld a,044h
	jr stub_jp1
; 6AD2h. Song 8Fh. Empty streams, and no caller.
bgm_empty_8f:
	ld a,08fh
	jr stub_jp1
; 6AD6h. Song 90h. The title has come together.
bgm_title:
	ld a,090h
	jr stub_jp2
; 6ADAh. Song 32h. tank_run plays it while kind_tank shares the player's cell.
sfx_tank:
	ld a,032h
	jr stub_jp2
; 6ADEh. Song 33h. pusher_sound plays it each frame the refuse bar on Zanzibar B2 moves.
sfx_pusher:
	ld a,033h
	jr stub_jp2
; 6AE2h. Song 85h. Snake slides down to a lower floor (slide_start).
bgm_slide_down:
	ld a,085h
	jr stub_jp2
; 6AE6h. Song 34h. roadblock_damage plays it each time a hit is spent.
sfx_roadblock:
	ld a,034h
	jr stub_jp2
; 6AEAh. Song 35h. The pump beside Holly's cell on Zanzibar B2: a low hum with chirps,
; on entering the middle screen of room 26h. She hears it by radio, on her right
; (text_holly_caught_04).
sfx_pump:
	ld a,035h
	jr stub_jp2
; 6AEEh. Song 91h. The helicopter turns up, in place of bgm_boss_intro. The one that
; comes for Snake and Holly has it too.
bgm_helicopter:
	ld a,091h
	jr stub_jp2
; 6AF2h. Song 36h. heli_sound plays it while boss_heli (bosses kind 1)
; shares the player's cell on a screen at or above 10h, the Zanzibar rear
; sheets he flies over. Any other cell there plays sfx_heli_far.
sfx_heli_near:
	ld a,036h
	jr stub_jp2
; 6AF6h. Song 38h. sonar_begin and sonar_restart play it when a new
; square starts. One event.
sfx_sonar:
	ld a,038h
	jr stub_jp2
; 6AFAh. Song 39h. The binoculars go to another screen (look_go), and an empty gun
; (weapon_click). Scene 9 opens with it: Snake is out of ammunition.
sfx_click:
	ld a,039h
	jr stub_jp2
; 6AFEh. Song 3Ah. shot_sound plays it when suppressor is set, in place of
; sfx_shot, and the shot does not call noise_make.
sfx_shot_silenced:
	ld a,03ah
	jr stub_jp2
; 6B02h. Song 3Bh. The pigeon flaps on Snake's screen.
sfx_pigeon_flap:
	ld a,03bh
	jr stub_jp2
; 6B06h. Song 3Ch. A step on a floor that sounds: floor_sound_play index 1, on
; Zanzibar 4F and the first screen of prison B1. The first of the four that Night
; Sight's steps use, one for each screen.
sfx_step_hall_1:
	ld a,03ch
	jr stub_jp2
; 6B0Ah. Song 3Dh. The same on the fourth screen of prison B1: floor_sound_play index
; 2.
sfx_step_hall_4:
	ld a,03dh
	jr stub_jp2
; 6B0Eh. Song 3Eh. The same on the second screen of prison B1: floor_sound_play index
; 3.
sfx_step_hall_2:
	ld a,03eh
	jr stub_jp2
; 6B12h. Song 05h. The two effect channels, at priority E0h: ends any effect, such as
; the tap code, the radio noise, or the elevator.
snd_stop_sfx:
	ld a,005h
	jr stub_jp2
; 6B16h. Song 40h. hurt plays it when a hit lands on the player.
sfx_hurt:
	ld a,040h
	jr stub_jp2
; 6B1Ah. Song 41h. car_starts plays it as floor_idx steps.
; The stream loops through car_rides, while elev_floor walks toward elev_dest.
sfx_elev_move:
	ld a,041h
	jr stub_jp2
; 6B1Eh. Song 6Ah. The Zanzibar exterior theme. The opening call's
; exit silences, then plays this as seq_id returns to 0. landing_end plays
; it instead of the call when dbg_skip_opening is set.
bgm_zanzibar:
	ld a,06ah
	jr stub_jp2
; 6B22h. Song 6Bh. A whole song that nothing plays.
bgm_unused_6b:
	ld a,06bh
	jr stub_jp2
; 6B26h. Song 6Ch. The area theme of Zanzibar B2.
bgm_zanzibar_b2:
	ld a,06ch
	jr stub_jp2
; 6B2Ah. Song 6Dh. The area theme inside the Tower, once the helicopter is beaten.
bgm_tower:
	ld a,06dh
	jr stub_jp2
; 6B2Eh. Song 6Eh. A whole song that nothing plays.
bgm_unused_6e:
	ld a,06eh
	jr stub_jp2
; 6B32h. Jump to sound_play_ram. That copy maps banks 10h-13h, calls 4003h,
; and restores the mapper.
stub_jp2:
	jp sound_play_ram
; 6B35h. Song 6Fh. The area theme inside the Tower after Natasha's death, and again
; after Pettrovich's. On Zanzibar 3F and 4F while bgm_waterway is the way on.
bgm_tower_late:
	ld a,06fh
	jr stub_jp2
; 6B39h. Song 70h. The area theme of most of the Zanzibar building, from Black Color's
; end on.
bgm_zanzibar_late:
	ld a,070h
	jr stub_jp2
; 6B3Dh. Song 71h. The area theme of Zanzibar 3F and 4F at first. Later also behind
; the building and on B3.
bgm_zanzibar_3f_4f:
	ld a,071h
	jr stub_jp2
; 6B41h. Song 72h. The Zanzibar theme after the building is entered.
; area_music 0Ah plays it for pagers 0 and 1. back_scene_music plays it when scene_music_wait
; reaches 0, and petro_scene_end leaves it in song_due.
bgm_facility:
	ld a,072h
	jr stub_jp2
; 6B45h. Song 73h. glider_take_off stores it in song_due. The glider lands when it has
; ended.
bgm_glider:
	ld a,073h
	jr stub_jp2
; 6B49h. Song 56h. roadblock_break plays it when the line clears.
sfx_roadblock_break:
	ld a,056h
	jr stub_jp2
; 6B4Dh. Song 57h. The pigeon turns another way on Snake's screen.
sfx_pigeon_coo:
	ld a,057h
	jr stub_jp2
; 6B51h. Song 58h. An empty stream, and no caller.
sfx_empty_58:
	ld a,058h
	jr stub_jp2
; 6B55h. Song 59h. Grey Fox's call in the elevator has ended. Its text_ultrabox_call_06 asks Snake
; whether he hears that sound: Ultrabox, on the roof of the car.
sfx_ultrabox_coming:
	ld a,059h
	jr stub_jp2
; 6B59h. Song 5Ah. One of Ultrabox jumps.
sfx_ultrabox_jump:
	ld a,05ah
	jr stub_jp2
; 6B5Dh. Song 5Bh. glider_descend plays it when the hang glider comes down.
sfx_glider_land:
	ld a,05bh
	jr stub_jp2
; 6B61h. Song 74h. alert_song plays it once phase is at least phase_alert
; and the pager is below 11h (Zanzibar and the Tower). The prison plays
; song 7Ah.
bgm_alert:
	ld a,074h
	jr stub_jp2
; 6B65h. Song 75h. Empty streams, and no caller.
bgm_empty_75:
	ld a,075h
	jr stub_jp2
; 6B69h. Song 76h. A boss fight: Running Man, Predator, and Big Boss
; (boss_fight_songs).
bgm_boss_fight_1:
	ld a,076h
	jr stub_jp2
; 6B6Dh. Song 77h. A boss fight: the helicopter and Metal Gear (boss_fight_songs).
bgm_boss_fight_2:
	ld a,077h
	jr stub_jp2
; 6B71h. Song 78h. A boss fight: Night Sight (boss_fight_songs).
bgm_boss_fight_3:
	ld a,078h
	jr stub_jp2
; 6B75h. Song A1h. Metal Gear shows, at the bridge and before the fight. bgm_boss_talk
; follows when song_a1_over is set.
bgm_metal_gear:
	ld a,0a1h
	jr stub_jp2
; 6B79h. Song 7Ah. alert_song plays it once phase is at least phase_alert
; and the pager is 11h or above (the prison).
bgm_alert_prison:
	ld a,07ah
	jr stub_jp2
; 6B7Dh. Song 7Bh. An alert where no more guards come (no_hunters_here): the Tower stairs,
; the first four screens of floor 10, and the first of floor 20.
bgm_alert_no_backup:
	ld a,07bh
	jr stub_jp2
; 6B81h. Song 7Ch. The area theme of Zanzibar B3 and behind the Tower, once Marv's
; death is told (area_music 4): through the waterway to the bridge.
bgm_waterway:
	ld a,07ch
	jr stub_jp2
; 6B85h. Song 7Dh. Past the forest, the Tower's terrace and roof, where the hang
; glider landed, and the talk at the bridge.
bgm_outdoors:
	ld a,07dh
	jr stub_jp2
; 6B89h. Song 7Eh. The ventilation ducts into the Zanzibar building and the Tower
; (in_duct).
bgm_duct:
	ld a,07eh
	jr stub_jp2
; 6B8Dh. Song 7Fh. Following someone: the green beret through the forest, and Natasha
; in uniform on Zanzibar 4F.
bgm_tail:
	ld a,07fh
	jr stub_jp2
; 6B91h. Song 80h. The area theme of Zanzibar 2F and B1 at first. Also in front of the
; Tower until Snake has card 4 or the blue card, and wherever theme_2f_b1_on is set.
bgm_zanzibar_2f_b1:
	ld a,080h
	jr stub_jp2
; 6B95h. Song 81h. A call or a meeting that brings trouble: before Ultrabox, Night
; Sight, Grey Fox, and Pettrovich, and when Holly is caught.
bgm_bad_call:
	ld a,081h
	jr stub_jp2
; 6B99h. Song 8Ch. A guard has seen Snake. bgm_alert follows. Tower floor 10 screen 3 plays it on
; entry. In scene 7 it is a false alarm: Holly, behind him.
bgm_spotted:
	call song_due_clear
	ld a,08ch
	jr stub_jp2
; 6BA0h. Song 8Dh. The death theme. end_test_8d sets death_song_over when it ends.
; life_lose_2, pit_move, swamp_tick, bar_tick, sink_tick, hole_tick, and die_begin play it.
bgm_death:
	ld a,08dh
	jr stub_jp2
; 6BA4h. Song 99h. The intro, from intro_step 1.
bgm_intro:
	ld a,099h
	jr stub_jp2
; 6BA8h. Song 9Bh. landing_wait_music plays it when the landing timer hits 0Ch,
; before the crawl onto the platform. It kept playing through that crawl.
bgm_landing:
	ld a,09bh
	jr stub_jp2
; 6BACh. Song 9Ch. Someone tells who they are: Black Color and Running Man as they
; die, Natasha, and Pettrovich by radio.
bgm_confession:
	ld a,09ch
	jr stub_jp2
; 6BB0h. Song 9Dh. Natasha talks about Pettrovich, and Snake leaves him behind.
bgm_pettrovich:
	ld a,09dh
	jr stub_jp3
; 6BB4h. Song 9Eh. A meeting again: Pettrovich and Natasha, and Holly twice.
bgm_reunion:
	ld a,09eh
	jr stub_jp3
; 6BB8h. Song 9Fh. Natasha's last words, and Pettrovich's.
bgm_natasha_dies:
	ld a,09fh
	jr stub_jp3
; 6BBCh. Song A2h. The helicopter has come for Snake and Holly.
bgm_rescue:
	ld a,0a2h
	jr stub_jp3
; 6BC0h. Song A3h. The ending, from the sunset to the end of the staff roll.
bgm_staff_roll:
	ld a,0a3h
	jr stub_jp3
; 6BC4h. Song A4h. The ending, from the CAST title on.
bgm_cast:
	ld a,0a4h
	jr stub_jp3
; 6BC8h. Song A5h. continue_open plays it when mode 6 opens the continue menu.
; It kept playing through the floor-2 arrival card until the F4 fade.
bgm_continue:
	ld a,0a5h
	jr stub_jp3
; 6BCCh. Song 84h. Any boss's words before the fight, once bgm_boss_intro has ended. Metal Gear
; has it after song A1h. The fight's own song is one of bgm_boss_fight_1 to bgm_boss_fight_4 (boss_fight_theme).
bgm_boss_talk:
	ld a,084h
	jr stub_jp3
; 6BD0h. Song A6h. A boss shows up. When it has ended boss_intro_once starts bgm_boss_talk.
bgm_boss_intro:
	ld a,0a6h
	jr stub_jp3
; 6BD4h. Song A7h. After the blast at the bridge, as Snake calls for Natasha.
bgm_natasha_falls:
	ld a,0a7h
	jr stub_jp3
; 6BD8h. Control code F1h, sfx_unstash.
snd_unstash:
	ld a,0f1h
	jr stub_jp3
; 6BDCh. Control code F2h, sfx_stash.
snd_stash:
	ld a,0f2h
	jr stub_jp3
; 6BE0h. Control code F3h, fade_cancel.
snd_fade_cancel:
	ld a,0f3h
	jr stub_jp3
; 6BE4h. Control code F4h, fade_start_music.
snd_fade_music:
	ld a,0f4h
	jr stub_jp3
; 6BE8h. Control code F6h, fade_start_all.
snd_fade_all:
	ld a,0f6h
	jr stub_jp3
; 6BECh. Control code F7h, fade_start_f7.
snd_fade_f7:
	ld a,0f7h
	jr stub_jp3
; 6BF0h. Control code F8h, fade_start_f8. No code calls it.
snd_fade_f8:
	ld a,0f8h
	jr stub_jp3
; 6BF4h. Control code F9h, fade_start_sfx. No code calls it.
snd_fade_sfx:
	ld a,0f9h
	jr stub_jp3
; 6BF8h. Jump to sound_play_ram. That copy maps banks 10h-13h, calls 4003h,
; and restores the mapper.
stub_jp3:
	jp sound_play_ram
; 6BFBh. Song 83h. The incoming-call theme. codec_dial plays it when
; incoming_call's countdown ends and opening_on is set. The opening call
; ran it under Snake's first line and Campbell's answer.
bgm_call:
	ld a,083h
	jr stub_jp3
; 6BFFh. Song A8h. Eight channels. codec_script_start plays it when the script
; pointer is text_opening_06, Campbell's sensors line. bgm_call is the bed
; until then. This stays until the hangup fade.
bgm_briefing:
	ld a,0a8h
	jr stub_jp3
; 6C03h. Song A9h. Only the 140.07 radio plays it.
bgm_radio_1:
	ld a,0a9h
	jr stub_jp3
; 6C07h. Song AAh. Only the 140.07 radio plays it.
bgm_radio_2:
	ld a,0aah
	jr stub_jp3
; 6C0Bh. Song 79h. A boss fight: Black Color, Red Blaster, Pettrovich, Grey Fox, and
; Ultrabox (boss_fight_songs).
bgm_boss_fight_4:
	ld a,079h
	jr stub_jp3
; 6C0Fh. Song 02h. Eight empty streams at priority E0h. The 140.07 radio plays it
; before its song and when it is tuned away.
snd_stop_all:
	ld a,002h
	jr stub_jp3
; 6C13h. Song 37h. heli_sound plays it on screens 10h and up while
; boss_heli is on another cell.
sfx_heli_far:
	ld a,037h
	jr stub_jp3
; 6C17h. Song 48h. boss_hurt_sound plays it when a hit leaves hits at or above
; the threshold: 18h for kinds 6, 8, and 0Ah, otherwise 8. boss_colors
; then flashes the sprite in palette 07h, white in the common field
; palettes. Below the threshold the same hit plays song 4Eh and flashes
; palette 0Ah, red in those palettes. A killing hit plays neither.
; metal_gear_foot_blast and heli_stinger_hit play this on every non-final hit of the bosses+actor.hits
; counter, with no threshold.
sfx_damage_low:
	ld a,048h
	jr stub_jp3
; 6C1Bh. Song 93h. A boss falls who still has something to say: Black Color, Running
; Man, Grey Fox, and Pettrovich.
bgm_boss_down:
	ld a,093h
	jr stub_jp3
; 6C1Fh. Song 49h. Black Color throws a star.
sfx_star:
	ld a,049h
	jr stub_jp3
; 6C23h. Song 92h. Two of Metal Gear's footsteps (bgm_metal_gear_stomp twice). Scene
; 5: he comes to the bridge after the blast that kills Natasha.
bgm_metal_gear_stomp_2:
	ld a,092h
	jr stub_jp3
; 6C27h. Song 9Ah. The other intro, from intro_step 80h. The two take turns
; (attract_flip).
bgm_intro_2:
	ld a,09ah
	jr stub_jp3
; 6C2Bh. Song 43h. One round of a helicopter's burst: the boss, and the one that comes
; for Snake and Holly.
sfx_heli_gun:
	ld a,043h
	jr stub_jp3
; 6C2Fh. Song 45h. collapse_slot plays it when a 32 by 32 floor is
; entered and the opening starts. One caller.
sfx_collapse:
	ld a,045h
	jr stub_jp3
; 6C33h. Song 46h. A switch clicks: the elevator buttons, the laser fence, a light, a
; card door, the cassette player, and the lighter.
sfx_switch:
	ld a,046h
	jr stub_jp3
; 6C37h. Song 03h. Six empty streams, the music channels alone. black_color_kneel
; leaves it as the area's song, so the room stays quiet.
snd_stop_music:
	ld a,003h
	jr stub_jp3
; 6C3Bh. Song 42h. A pin has just been placed. boss_end_drop plays it as
; boss_black_color, boss_running_man, boss_predator, and boss_grey_fox
; are cleared (pin_card2, pin_card3, pin_card8, and pin_cartridge).
; ultrabox_card_drop plays it when a script drops pin_card7. Taking the pin
; is sfx_pickup.
sfx_item_drop:
	ld a,042h
	jr stub_jp3
; 6C3Fh. Song 86h. A beaten boss explodes. When it has ended mode_play brings the area theme back.
bgm_boss_explosion:
	ld a,086h
	jr stub_jp3
; 6C43h. Song 94h. Metal Gear blows up the bridge.
bgm_bridge_blast:
	ld a,094h
	jr stub_jp3
; 6C47h. Song 4Ah. Black Color changes, before his fight.
sfx_black_color_change:
	ld a,04ah
	jr stub_jp3
; 6C4Bh. Song 4Bh. Black Color flickers over to another spot.
sfx_black_color_move:
	ld a,04bh
	jr stub_jp3
; 6C4Fh. Song 4Ch. Night Sight's shot, in place of sfx_gunfire.
sfx_night_sight_shot:
	ld a,04ch
	jr stub_jp3
; 6C53h. Song 4Dh. heal_use plays it when a ration is eaten. boss_reward
; plays it when the kill raises rank, which also raises player_health_max.
sfx_recover:
	ld a,04dh
	jr stub_jp3
; 6C57h. Song 4Eh. boss_hurt_sound plays it when a hit leaves hits above 0 and
; below the sfx_damage_low threshold, and boss_colors flashes palette 0Ah.
; A spawn below kind 10h stores 3 hits. That is under 8, and under 18h
; for kinds 6, 8, and 0Ah, so those hits take this. A killing hit
; plays neither.
sfx_damage_high:
	ld a,04eh
	jr stub_jp3
; 6C5Bh. Song 4Fh. gas_mark_blink plays it on one phase of the animation
; gas_room_start starts with the hazard meter. oxygen_tick counts player_oxygen
; down without a sound.
sfx_gas_mark:
	ld a,04fh
	jr stub_jp3
; 6C5Fh. Song 50h. The green beret stops on Snake's screen, before turning to look
; (beret_stop).
sfx_beret_stop:
	ld a,050h
	jr stub_jp3
; 6C63h. Song 51h. Running Man's steps on Snake's screen, and the green beret at a
; run.
sfx_run:
	ld a,051h
	jr stub_jp3
; 6C67h. Song 52h. Running Man's steps on another screen.
sfx_run_far:
	ld a,052h
	jr stub_jp3
; 6C6Bh. Song 53h. Sinking. swamp_tick plays it on the Zanzibar rear
; swamp: screens 02h, 03h, and 08h, the low right of screen 04h, and
; screen 09h above pos_y A0h and right of pos_x 20h. The tile is
; 01h-03h, 06h-0Fh, or 17h-2Ah. expose at least 11h becomes 10h and
; the song plays; every eighth tick after that counts expose down and
; plays it again. At 0 the death is bgm_death. sink_tick plays it every
; frame of act_sink. sink_step enters that from a box on prison B3
; (screens 05h, 07h, 09h), prison B1 screen 04h, or gfx 38h screen 1,
; when the player is in the box without the B1 ration, or with it
; while frozen.
; mouse_sinks plays it once when kind 8 is in that box.
sfx_sinking:
	ld a,053h
	jr stub_jp3
; 6C6Fh. Song 54h. The wreck of the helicopter comes down (heli_debris_fall).
sfx_heli_crash:
	ld a,054h
	jr stub_jp3
; 6C73h. Song 55h. The tank ends a leg of its route that has leg_sound set.
sfx_tank_turn:
	ld a,055h
	jr stub_jp3
; 6C77h. Song 5Ch. Every refusal: the weapon and equipment menu vetoes,
; use_refused_sound, a placement with no free slot or weapon_used clear, the
; binocular pan at its limit (look_go), weapon_fire_test, and use_remote, use_mouse and
; use_gas on screen 08h.
sfx_refuse:
	ld a,05ch
	jr stub_jp4
; 6C7Bh. Song 5Dh. The pigeon flaps on another screen.
sfx_pigeon_flap_far:
	ld a,05dh
	jr stub_jp4
; 6C7Fh. Song 5Eh. The water droplet. drip_tick plays it on a slow tick,
; on foot, outside a gfx room. Pager 6 does, except screens 07h and 10h.
; Pager 8 does on screens 0Ah through 0Fh. No other pager does.
sfx_drip:
	ld a,05eh
	jr stub_jp4
; 6C83h. Song 5Fh. An empty stream, and no caller.
sfx_empty_5f:
	ld a,05fh
	jr stub_jp4
; 6C87h. Song 60h. The flame of the lighter and the spray can.
sfx_flame:
	ld a,060h
	jr stub_jp4
; 6C8Bh. Song 61h. trash_land plays it.
sfx_trash_land:
	ld a,061h
	jr stub_jp4
; 6C8Fh. Song 62h. hollow_wall_open plays it.
sfx_wall_open:
	ld a,062h
	jr stub_jp4
; 6C93h. Song 63h. The same on the third screen of prison B1: floor_sound_play index
; 7.
sfx_step_hall_3:
	ld a,063h
	jr stub_jp4
; 6C97h. Song 87h. The long elevator ride ends.
bgm_long_ride_end:
	ld a,087h
	jr stub_jp4
; 6C9Bh. Song 88h, the anthem on a ruined tape: the notes of song 82h, detuned
; and sliding. The cassette's tenth play. Uses 1 through 9 are bgm_anthem. anthem_run and anthem_done treat the two songs alike.
bgm_anthem_ripped:
	ld a,088h
	jr stub_jp4
; 6C9Fh. Song 95h. Empty streams, and no caller.
bgm_empty_95:
	ld a,095h
	jr stub_jp4
; 6CA3h. Jump to sound_play_ram. That copy maps banks 10h-13h, calls 4003h,
; and restores the mapper.
stub_jp4:
	jp sound_play_ram
; 6CA6h. Song 89h. Grey Fox, after Metal Gear is destroyed. Big Boss's first words
; have it too.
bgm_grey_fox:
	ld a,089h
	jr stub_jp4
; 6CAAh. Song 8Ah. The long elevator ride down after Ultrabox, with card 7.
bgm_long_ride:
	ld a,08ah
	jr stub_jp4
; 6CAEh. Song 64h. Metal Gear's blast sets Snake on fire, and later Big Boss catches
; fire.
sfx_catch_fire:
	ld a,064h
	jr stub_jp4
; 6CB2h. Song 98h. The ending, from the last 180 black frames until the big helicopter leaves.
bgm_ending_heli:
	ld a,098h
	jr stub_jp4
; 6CB6h. Song 65h. Metal Gear's steps in the fight.
sfx_metal_gear_step:
	ld a,065h
	jr stub_jp4
; 6CBAh. Song 97h. One of Metal Gear's footsteps, on all eight channels, as he comes
; in for the fight (metal_gear_walk, state 4). bgm_metal_gear_stomp_2 and
; bgm_metal_gear_stomp_4 play the same phrases, and SCC 1 of sfx_metal_gear_step has
; the same data as one of them.
bgm_metal_gear_stomp:
	ld a,097h
	jr stub_jp4
; 6CBEh. Song 96h. Four of Metal Gear's footsteps (bgm_metal_gear_stomp four times).
; Scene 5: he leaves with Grey Fox. He is not seen: the screen comes back without him.
bgm_metal_gear_stomp_4:
	ld a,096h
	jr stub_jp4
; 6CC2h. Song A0h. Grey Fox's last words.
bgm_grey_fox_dies:
	ld a,0a0h
	jr stub_jp4
; 6CC6h. Song 8Bh. The hang glider takes off. bgm_glider follows.
bgm_glider_launch:
	ld a,08bh
	jr stub_jp4
; 6CCAh. Song 66h. The water under Snake got deeper or shallower (water_depth_set).
sfx_water:
	ld a,066h
	jr stub_jp4
; 6CCEh. Song 67h. gas_cloud_start plays it.
sfx_gas_cloud:
	ld a,067h
	jr stub_jp4
; 6CD2h. Song 68h. Predator turns invisible, or back.
sfx_predator_cloak:
	ld a,068h
	jr stub_jp4
; 6CD6h. Song 69h. ambush_dark plays it when the blank ends.
; Step G runs only while boss_progress+10 is FFh and rec_card7 is set. card7_missed_give stores
; that pair on tower floor 1. Step H turns the screen off. Step I
; waits, opens the doors, turns the screen on, and plays this.
sfx_elev_arrive:
	ld a,069h
	jr stub_jp4
; 6CDAh. Store 0 at song_due.
song_due_clear:
	push hl
	ld hl,00000h
	ld (song_due),hl
	pop hl
	ret
; 6CE3h. The pictures of the intro. Page 2 gets the tiles, page 1 the whole Metal Gear,
; the instruments and the parts, and page 3 the parts again over a grid of thin lines.
; The sprites of the intro follow.
intro_pictures_load:
	call intro_letters_load
	call page_pair_34
	ld hl,bank_34_35.tile_list_intro_1
	ld de,bank_34_35.color_sets_letters
	call draw_00
	ld hl,bank_34_35.tile_list_intro_2
	call draw_20
	ld hl,bank_34_35.tile_list_intro_3
	call draw_40
	ld a,055h
	ld (tile_set_shift),a
	xor a
	ld (vram_page),a
	ld d,001h
	call clear_page
	ld hl,bank_34_35.intro_cell_recs_1
	ld de,00100h
	call cell_recs_draw
	inc hl
	ld de,00302h
	call cell_recs_draw
	inc hl
	ld de,00504h
	call cell_recs_draw
	ld hl,0009eh
	ld d,00ch
	ld bc,0ff06h
intro_grid_across:
	ld a,003h
	call hline
	ld a,l
	add a,008h
	ld l,a
	dec d
	jr nz,intro_grid_across
	ld hl,00698h
	ld d,01fh
	ld bc,06806h
intro_grid_down:
	ld a,003h
	call vline
	ld a,h
	add a,008h
	ld h,a
	dec d
	jr nz,intro_grid_down
	ld hl,00098h
	ld d,h
	ld e,l
	ld bc,00068h
	ld a,078h
	call lmmm
	ld de,bank_34_35.sprites_intro
	ld hl,0f800h
	xor a
	call unpack_vram
	jp page_123
; 6D65h. Draws the cell lists at HL: Y, X, rows, columns and the address of the packed
; cells. FFh ends them. DE gives the tile sets.
cell_recs_draw:
	ld (idx0),de
cell_recs_loop:
	ld a,(hl)
	inc a
	ret z
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	ld a,(hl)
	inc hl
	push hl
	ld h,(hl)
	ld l,a
	push de
	push bc
	call cells_unpack
	pop bc
	pop de
	ld hl,actor_map
	call blit_rows
	pop hl
	inc hl
	jr cell_recs_loop
; 6D8Ah. B rows and C columns. DE is the destination. A cell of 0 is skipped.
; Each cell is 8 pixels, copied from page 2 onto the other page.
blit_rows:
	push bc
	push de
	ld b,c
blit_rows_cell:
	ld a,(hl)
	and a
	call nz,blit8_other
	ld a,d
	add a,008h
	ld d,a
	inc hl
	djnz blit_rows_cell
	pop de
	ld a,e
	add a,008h
	ld e,a
	pop bc
	djnz blit_rows
	ret
; 6DA2h. Unpacks a cell list to E500h: a byte below F7h is a cell, F7h (256 times) to
; FEh repeat the next one, FFh ends.
cells_unpack:
	ld de,actor_map
cells_unpack_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	sub 0f7h
	jr nc,cells_unpack_run
	ldi
	jr cells_unpack_loop
cells_unpack_run:
	ld b,a
	inc hl
	ld a,(hl)
cells_unpack_fill:
	ld (de),a
	inc de
	djnz cells_unpack_fill
	inc hl
	jr cells_unpack_loop
; 6DBBh. The letters of the intro and of the title, to page 2: the large ones at the
; top, the green ones at the bottom.
intro_letters_load:
	call page_pair_34
	ld hl,bank_34_35.tile_list_letters
	ld de,bank_34_35.color_sets_letters
	call draw_00
	ld hl,bank_34_35.tile_list_letters_green
	call draw_60
	jr page_back
; 6DCFh. The letters of METAL GEAR 2 SOLID SNAKE for the picture at the start.
start_letters_load:
	call page_pair_34
	ld hl,bank_34_35.tile_list_start_letters
	ld de,bank_34_35.color_sets_letters
	jr page3_letters_load
; 6DDAh. The tiles of the fox, for the picture at the start.
start_emblem_load:
	call page_a000_3a
	ld de,bank_39_3a.color_sets_start_emblem
	ld hl,bank_39_3a.tile_list_start_emblem
page3_letters_load:
	call draw_a0
page_back:
	jp page_123
; 6DE9h. The large letters, to page 3 at Y 40h, over the kanji: for PAUSE and the
; continue menu. glyphs_y40 brings the kanji back.
word_letters_load:
	call page_pair_34
	ld hl,bank_34_35.tile_list_letters
	ld de,bank_34_35.color_sets_letters
	jr page3_letters_load
; 6DF4h. Page pair 0D and set opening_pal_black. Return through banks 1-3.
opening_colors_black:
	call page_pair_0d
	ld hl,bank_0e.opening_pal_black
	call set_colors
	jr page_back
; 6DFFh. The tiles of the frame beside the picture and below it.
frame_tiles_load:
	call page_pair_2e
	ld de,bank_2e_2f.color_sets_frame
	ld hl,bank_2e_2f.tile_list_frame
	call draw_a0
	jr page_back
; 6E0Dh. The sprites of the flames that burn Snake's things before the fight with Grey
; Fox and Big Boss.
flames_load:
	call page_pair_28
	ld de,bank_28_29.sprites_flames
	call unpack_vram_hdr
	jr page_back
; 6E18h. Loads the tiles of portrait A. Return through banks 1-3.
face_load:
	call page_pair_2c
	ld hl,bank_2c_2d.face_tile_lists
	call lookup_word
	ld de,bank_2c_2d.color_sets_faces
	call draw_60
	jr page_back
; 6E29h. The picture of Metal Gear, 80h by A8h dots, at (40h, 10h). The intro ends with
; it.
metal_gear_picture_show:
	ld de,00820h
; 6E2Ch. The same picture to the VRAM address in DE. The cast shows it for METAL GEAR.
metal_gear_picture_put:
	call page_pair_39
	ld hl,bank_39_3a.pic_metal_gear
	ld bc,0a840h
metal_gear_picture_row:
	push bc
	push de
	xor a
	ld b,a
	call vram_write
	pop de
	pop bc
	ld a,080h
	call add_de_a
	djnz metal_gear_picture_row
	jp page_pair_0d
; 6E48h. Everything the prologue (bank_0e.prologue_run) needs: the four pictures to page
; 2, the belt, the knife, the face and the pistol, and the letters to page 3, drawn in
; color 0Fh from four sheets of 8 by 8 glyphs. The last copy, on page 3, moves the 38h
; by 8 at (30h, E0h) to (8, E8h).
prologue_load:
	call page_pair_3e
	ld de,00000h
	ld hl,bank_3e_3f.prologue_belt_rows
	ld bc,07050h
	call picture_rows_put
	ld de,03800h
	ld hl,bank_3e_3f.prologue_knife_packed
	ld bc,08040h
	call unpack_rows
	call page_pair_3c
	call snake_face_rows
	ld de,03840h
	ld hl,bank_3c_3d.prologue_pistol_packed
	ld bc,08040h
	call unpack_rows
	ld hl,bank_3c_3d.glyphs_prologue_0
	ld e,000h
	ld b,e
	call glyphs_0f
	ld hl,bank_3c_3d.glyphs_prologue_1
	ld e,040h
	ld b,000h
	call glyphs_0f
	ld hl,bank_3c_3d.glyphs_prologue_2
	ld e,080h
	ld b,000h
	call glyphs_0f
	ld hl,bank_3c_3d.glyphs_prologue_3
	ld e,0c0h
	ld b,08bh
	call glyphs_0f
	ld hl,030e0h
	ld de,008e8h
	ld bc,03808h
	ld a,00fh
	call hmmm
	jp page_123
; 6EADh. D is 0 and C is 0Fh. HL, E, and B are the glyph_run arguments.
glyphs_0f:
	ld d,000h
	ld c,00fh
	jp glyph_run
; 6EB4h. Snake's face: 70h rows of 2Ch bytes to (A0h, 0) on page 2.
snake_face_rows:
	ld de,00050h
	ld hl,bank_3c_3d.pic_snake_face
	ld bc,0702ch
	jp picture_rows_put
; 6EC0h. Snake's face alone, for SOLID SNAKE at the end of the cast.
snake_face_load:
	call page_pair_3c
	call snake_face_rows
	jp after_123_pair_0d
; 6EC9h. Unpacks the stream at HL into rows_buf, then copies B rows of C bytes from
; there to VRAM at DE.
unpack_rows:
	push de
	push bc
	ex de,hl
	ld hl,rows_buf
	push hl
	call unpack
	pop hl
	pop bc
	pop de
; 6ED6h. B rows of C bytes from HL to VRAM at DE. C of 0 means 256.
; Each row adds 80h to the destination. Address bit 16 is set.
picture_rows_put:
	push bc
	push de
	ld a,001h
	ld b,000h
	call vram_write
	pop de
	pop bc
	ld a,080h
	call add_de_a
	djnz picture_rows_put
	ret
; 6EE9h. The tiles of the LIFE bar, the digits, the signs in the corner and the frame,
; and the pictures of the weapons and items, to page 3.
hud_tiles_load:
	call page_pair_2e
	ld de,bank_2e_2f.color_sets_hud
	ld hl,bank_2e_2f.tile_list_hud
	call draw_e0
	call page_pair_28
	ld de,bank_28_29.color_sets_items
	ld hl,bank_28_29.tile_list_items
	call draw_e0
	call page_123
	jp hud_sheet_arrange
; 6F07h. Page pair 39. Draw 26h glyphs of color 5 at (0, 80h) from B093h.
; Return through pair 0D.
ending_glyphs_load:
	call page_pair_39
	ld de,00080h
	ld hl,bank_39_3a.glyphs_ending
	ld bc,02605h
	call glyph_run
back_0d:
	jp after_123_pair_0d
; 6F19h. Page pair 34. draw_e0 of 8114h at map 8000h. Return through pair 0D.
ending_letters_load:
	call page_pair_34
	ld hl,bank_34_35.tile_list_letters
	ld de,bank_34_35.color_sets_letters
	call draw_e0
	jr back_0d
; 6F27h. wind_dir of 0 returns. A-1 selects a header from the words at BC04h.
; Page pair 28, unpack that header, and return through bank 0B at A000h.
gas_plume_load:
	ld a,(wind_dir)
	or a
	ret z
	call page_pair_28
	dec a
	ld de,bank_28_29.gas_plume_streams
	call lookup_word_de
	call unpack_vram_hdr
	jp after_123_a000_0b
; 6F3Ch. The tiles of the radio.
radio_tiles_load:
	call page_pair_2e
	ld de,bank_2e_2f.color_sets_radio
	ld hl,bank_2e_2f.tile_list_radio
	call draw_60
	jr back_a09
; 6F4Ah. The sprites of the blast on the bridge.
blast_sprites_load:
	ld de,bank_2e_2f.sprites_blast
	call page_pair_2e
scene_sprites_load:
	call unpack_vram_hdr
back_a09:
	jp after_123_a000_09
; 6F56h. The sprites of Snake under the glider.
glider_sprites_load:
	ld de,bank_28_29.sprites_glider
	call page_pair_28
	jr scene_sprites_load
; 6F5Eh. Page pair 2E and unpack the header at A81Bh. Return through pair 04.
hdr_a81b_04:
	ld de,bank_2e_2f.sprites_blast
	call page_pair_2e
unpack_hdr_04:
	call unpack_vram_hdr
	jp after_123_pair_04
; 6F6Ah. Two sprites for the last talk with Grey Fox.
grey_fox_talk_sprites_load:
	ld de,bank_2a_2b.sprites_grey_fox_talk
	call page_pair_2a
	jr unpack_hdr_04
; 6F72h. Unpack 9638h and copy the column, then return through bank 09 at A000h.
figure_store_load_09:
	call figure_store_load
	jp after_123_a000_09
; 6F78h. Fills the store of sprite pictures on page 3 from Y C5h on: Snake, the guards,
; and what they carry. Other loaders write over parts of it, so it is loaded again after
; a scene, on some screens, and at Snake's death. The last six lines from Y D6h are also
; copied to Y E2h.
figure_store_load:
	call page_pair_24
	ld de,bank_23_24_25.sprites_figure_store
	ld hl,0e280h
	ld a,001h
	call unpack_vram
	call page_123
	ld hl,080d6h
	ld de,006e2h
	ld a,00fh
	jp ymmm
; 6F94h. Loads the tiles of Natasha lying on the ground.
natasha_lies_load:
	ld hl,bank_2c_2d.tile_list_natasha_lies
natasha_tiles_load:
	ld de,bank_2c_2d.color_sets_natasha
	call page_pair_2c
	call draw_60
	jp after_123_a000_09
; 6FA3h. Loads the tiles of Natasha sitting.
natasha_sits_load:
	ld hl,bank_2c_2d.tile_list_natasha_sits
	jr natasha_tiles_load
; 6FA8h. Unpack BC6Eh to FE00h, return through pair 04, then page bank 0E at A000h.
boss_burst_load_0e:
	call boss_burst_load
	jp page_a000_0e
; 6FAEh. The sprites of the burst when a boss is beaten.
boss_burst_load:
	call page_pair_28
	ld de,bank_28_29.sprites_boss_burst
	ld hl,0fe00h
unpack_page0_04:
	xor a
	call unpack_vram
	jp after_123_pair_04
; 6FBEh. The sprites of the pieces of the helicopter.
heli_debris_load:
	call page_pair_28
	ld de,bank_28_29.sprites_heli_debris
	ld hl,0fa00h
	jr unpack_page0_04
; 6FC9h. Page bank 38 at A000h and set the colors at A1D8h.
; Return through banks 1-3.
intro_colors_set:
	call page_a000_38
	ld hl,bank_38.colors_intro
	call set_colors
	jp page_123
; 6FD5h. Page bank 08 at A000h. Unpack the stream at DE into HL.
; Return through banks 1-3.
unpack_08:
	call page_a000_08
	call unpack
	jr page_ret
; 6FDDh. The two cells of the large digit in A.
digit_word:
	call page_pair_2e
	ld hl,bank_2e_2f.digit_glyph_words
	call lookup_word
	jr page_ret
; 6FE8h. Puts the tiles of hud_tiles_load in order on page 3, 20h by 8 cells from Y 80h:
; the pictures of the weapons and items as they are in the menus.
hud_sheet_arrange:
	call page_a000_38
	ld hl,bank_38.hud_sheet_cells
	ld de,00080h
	ld bc,00820h
	call grid_hmmm3_3_c0
	jr page_ret
; 6FF9h. The word LIFE, the stripes under the radar, and the two boxes for the weapon
; and the item.
hud_parts_draw:
	call page_pair_2e
	ld hl,bank_2e_2f.hud_life_cells
	ld de,008c0h
	ld bc,00203h
	call grid_hmmm3_both_40
	ld hl,bank_2e_2f.hud_stripes_cells
	ld de,0c050h
	ld bc,00208h
	call grid_hmmm3_both_40
	ld hl,bank_2e_2f.hud_box_cells
	ld de,0c868h
	ld bc,00606h
	call grid_hmmm3_both_40
	ld hl,bank_2e_2f.hud_box_cells
	ld de,0c898h
	ld bc,00606h
	jr grid_both_back
; 702Bh. The sign GAS in the corner.
gas_mark_draw:
	ld hl,bank_2e_2f.gas_mark_cells
	jr corner_mark_draw
; 7030h. The sign CALL in the corner. call_mark_blink plays sfx_call with it.
call_mark_draw:
	ld hl,bank_2e_2f.call_mark_cells
corner_mark_draw:
	call page_pair_2e
	ld de,0d004h
	ld bc,00204h
grid_both_back:
	call grid_hmmm3_both_40
page_ret:
	jp page_123
; 7042h. Draw the player_oxygen_max rectangle, then return through bank 0A at A000h.
oxygen_frame_draw_0a:
	call oxygen_frame_draw
	jp after_123_a000_0a
; 7048h. The label and the frame of the oxygen meter, while gauge_on is set.
oxygen_frame_draw:
	ld a,(gauge_on)
	or a
	ret z
	call o2_label_draw
	jp oxygen_gauge_box
; 7053h. Draw the gas_left_max rectangle, then return through bank 0A at A000h.
gas_frame_draw_0a:
	call gas_frame_draw
	jp after_123_a000_0a
; 7059h. The same for the meter of the gas room.
gas_frame_draw:
	ld a,(gauge_on)
	or a
	ret z
	call o2_label_draw
	jp gas_gauge_box
; 7064h. The label O2 at (80h, C0h).
o2_label_draw:
	call page_pair_2e
	ld hl,bank_2e_2f.o2_label_cells
	ld de,080c0h
	ld bc,00202h
	jr grid_both_back
; 7072h. Unpack the map and draw it, then page bank 08 at A000h.
truck_inside_draw_08:
	call truck_inside_draw
	jp page_a000_08
; 7078h. Draw the map on the other page, then page bank 09 at A000h.
truck_inside_draw_other_09:
	call truck_inside_draw_other
	jp page_a000_09
; 707Eh. The same on the other page.
truck_inside_draw_other:
	ld hl,vram_page
	ld a,(hl)
	push hl
	push af
	xor 001h
	ld (hl),a
	call truck_inside_draw
	pop af
	pop hl
	ld (hl),a
	ret
; 708Eh. The inside of a truck: its cells to cell_map, its tiles, and the picture.
truck_inside_draw:
	call page_pair_2e
	ld hl,cell_map
	ld de,bank_2e_2f.truck_map_stream
	call unpack
	call page_123
	ld a,055h
	ld hl,00706h
	ld (tile_set_shift),a
	ld (idx0),hl
	call truck_tiles_load
	jp draw_map
; 70AEh. Draws face A, 6 by 4 cells, at DE. B picks the page (pick_grid). With the
; cigarettes in hand face 0, Snake's, gets one in his mouth.
face_put:
	ld hl,scratch+3
	ld (hl),b
	push af
	push de
	call page_pair_2c
	ld hl,bank_2c_2d.face_grids
	call lookup_word
	ld bc,00604h
	call pick_grid
	pop de
	pop af
	or a
	jp nz,page_123
	ld a,(equipped_item)
	dec a                         ; cigarettes
	jp nz,page_123
	ld hl,bank_2c_2d.mouth_snake_2
	ld a,d
	add a,008h
	ld d,a
	ld a,e
	add a,020h
	ld e,a
	ld bc,00202h
grid_end:
	call pick_grid
	jp page_123
; 70E4h. Draws part A of a face from the list at HL.
face_part_put:
	push af
	xor a
	ld (scratch+3),a
	pop af
	call page_pair_2c
	call lookup_word
	jr grid_end
; 70F2h. scratch+3 of 0 draws with grid_copy. Any other value uses
; grid_hmmm2_other_c0. HL is the list, DE the destination, BC the size.
pick_grid:
	ld a,(scratch+3)
	or a
	jp z,grid_copy
	jp grid_hmmm2_other_c0
; 70FCh. Page pair 2E. Draw the 13h by 8 grid at A719h onto (40h, 0).
; Return through bank 09 at A000h.
radio_picture_draw:
	call page_pair_2e
	ld hl,bank_2e_2f.radio_cells
	ld de,04000h
	ld bc,01308h
	jr radio_grid_copy
; 710Ah. The mark on the radio while the other side speaks.
codec_send_mark_off:
	ld hl,bank_2e_2f.codec_send_off_cells
	jr codec_send_mark
; 710Fh. The mark on the radio while Snake speaks.
codec_send_mark_on:
	ld hl,bank_2e_2f.codec_send_on_cells
codec_send_mark:
	call page_pair_2e
	ld de,06040h
	ld bc,00103h
radio_grid_copy:
	call grid_copy
back_a09b:
	jp after_123_a000_09
; 7121h. Draws her at (88h, 94h).
natasha_lies_draw:
	call natasha_lies_grid
	call grid_lmmm2_page_c0
	jr back_a09b
; 7129h. The same on the other page.
natasha_lies_draw_other:
	call natasha_lies_grid
	call grid_lmmm2_other_c0
	jr back_a09b
; 7131h. Her 3 by 3 grid.
natasha_lies_grid:
	call page_pair_2c
	ld hl,bank_2c_2d.natasha_lies_cells
	ld de,08894h
	ld bc,00303h
	ret
; 713Eh. A part of Natasha, 2 by 2 cells at (68h, 37h), in the scene where they rest.
natasha_rest_draw:
	call page_pair_2c
	ld hl,bank_2c_2d.natasha_sits_cells
	ld de,06837h
	ld bc,00202h
	call grid_lmmm2_page_c0
	jr back_a09b
; 714Fh. One of the four pictures of the grinder in the pit on Zanzibar B2.
grinder_grid_draw:
	call page_a000_38
	ld de,01068h
	ld bc,00a02h
	call grid_hmmm2_page_40
	jp after_123_a000_0b
; 715Eh. The helicopter of the ending, 10h by 0Bh cells.
ending_heli_draw:
	call page_a000_36
	ld de,bank_36.ending_heli_stream
	ld hl,unpack_buf
	call unpack
	ld hl,unpack_buf
	ld de,04041h
	ld bc,00b10h
	call grid_lmmm2_other_80
	jp page_pair_0d
; 7179h. The MSX logo, 0Ch by 5 cells, for the end of the staff roll.
msx_logo_draw:
	call page_a000_36
	ld de,bank_36.msx_logo_stream
	ld hl,unpack_buf
	call unpack
	ld hl,unpack_buf
	ld de,05050h
	ld bc,0050ch
	jr grid_copy_0d
; 7190h. The sunset over the sea, 10h by 0Ch cells.
sunset_draw:
	call page_a000_36
	ld hl,bank_36.sunset_cells
	ld de,04038h
	ld bc,00c10h
grid_copy_0d:
	call grid_copy
	jp page_pair_0d
; 71A2h. Page pair 24. Unpack interior_stream into saved_map and draw the car
; picture, 14h by 0Eh tiles at (28h, 18h). Page bank 06 at A000h, call
; 0A0F9h, and return through bank 07 at A000h.
draw_interior:
	call page_pair_24
	ld de,bank_23_24_25.interior_stream
	ld hl,saved_map
	call unpack
	ld hl,saved_map
	ld de,02818h
	ld bc,0140eh
	call grid_copy
	call after_123_a000_06
	call bank_06.car_to_map
	jr elev_floor_back
; 71C2h. Page pair 24. elev_floor + 3 selects a 2-byte list at BF3Eh.
; Draw that floor at (58h, 20h). Return through bank 07 at A000h.
elev_floor_draw:
	call page_pair_24
	ld a,(elev_floor)
	add a,003h
	add a,a
	ld hl,bank_23_24_25.elevator_floor_cells
	call add_hl_a
	ld de,05820h
	ld bc,00102h
	call grid_copy
elev_floor_back:
	jp after_123_a000_07
; 71DDh. Draws B by C cells at DE and writes them into cell_map: a hollow wall, blown
; open.
hollow_wall_cells_put:
	push hl
	push de
	push bc
	call hmmm_pager
	pop bc
	pop de
	pop hl
	jp row_copy
; 71E9h. pager_index of 6 uses grid_hmmm2_page_80. Any other pager uses
; grid_hmmm2_page_40.
hmmm_pager:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	jp z,grid_hmmm2_page_80
	jp grid_hmmm2_page_40
; 71F4h. Return the word at 96ABh + 2*A, then page bank 0A at A000h.
digit_word_0a:
	call digit_word
	jp after_123_a000_0a
; 71FAh. The palette of the dark screens.
dark_screen_colors:
	call page_a000_38
	ld hl,bank_38.colors_dark_screen
	call set_colors
	jp page_04_08
; 7206h. Clear page 3. Draw 76h glyphs from 97E2h at Y 0, 54h from 9B92h
; at Y 20h, and 0Eh from 9E32h at Y 38h. Then the 80h glyphs at Y 40h.
glyph_rows:
	ld d,003h
	call clear_page
	call page_pair_2e
	ld e,000h
	ld hl,bank_2e_2f.glyphs_text
	ld b,076h
	call font_sheet_draw
	ld e,020h
	ld hl,bank_2e_2f.glyphs_katakana
	ld b,054h
	call font_sheet_draw
	ld e,038h
	ld hl,bank_2e_2f.glyphs_punctuation
	ld b,00eh
	call font_sheet_draw
; 722Ch. Page pair 2C. Draw 80h kanji from glyphs_kanji at Y 40h.
; Return through banks 1-3.
glyphs_y40:
	call page_pair_2c
	ld e,040h
	ld hl,bank_2c_2d.glyphs_kanji
	ld b,080h
	call font_sheet_draw
	jp page_123
; 723Ch. C is 7 and D is 0. E, HL, and B are the glyph_run arguments.
font_sheet_draw:
	ld c,007h
	ld d,000h
	jp glyph_run
; 7243h. Scan the four EXPTBL slots for RAM at 8000h. An expanded slot
; tries four subslots. Carry is set, and A is the slot, when a byte there
; can be inverted.
scan_ram:
	ld bc,00400h
	ld hl,EXPTBL
scan_ram_slot:
	push bc
	push hl
	ld a,(hl)
	bit 7,a
	jr nz,scan_ram_expanded
	ld a,c
	call ram_test
scan_ram_next:
	pop hl
	pop bc
	ret c
	inc hl
	inc c
	djnz scan_ram_slot
	ret
scan_ram_expanded:
	and 080h
	or c
	call scan_ram_subslots
	jr scan_ram_next
scan_ram_subslots:
	ld b,004h
scan_ram_subslot:
	push bc
	call ram_test
	pop bc
	ret c
	add a,004h
	djnz scan_ram_subslot
	ret
; 7271h. Map slot A at page 2. Carry when the 100h bytes at 8000h can be
; inverted and restored.
ram_test:
	push af
	ld hl,08000h
	call ENASLT
	ld hl,08000h
	ld b,000h
ram_test_loop:
	ld a,(hl)
	cpl
	ld (hl),a
	cp (hl)
	cpl
	ld (hl),a
	jr nz,ram_test_fail
	inc hl
	djnz ram_test_loop
	pop af
	scf
	ret
ram_test_fail:
	pop af
	and a
	ret
; 728Eh. Increment tick. C is the byte at game_mode and B is the byte at seq_id.
; C below 3 makes the handler return to attract_keys. C selects one of eight handlers.
mode_dispatch:
	ld hl,tick
	inc (hl)
	ld bc,(game_mode)
	ld a,c
	cp 003h
	jr nc,mode_dispatch_go
	ld hl,attract_keys
	push hl
mode_dispatch_go:
	call dispatch_a

jt_72a2_start:
	defw mode_logo
	defw mode_attract
	defw mode_title
	defw mode_start
	defw mode_new_game
	defw mode_play
	defw mode_continue
	defw mode_ending
jt_72a2_end:
; 72B2h. Mode 0, the Konami logo. Step 0 draws it.
mode_logo:
	ld a,b
	cp 001h
	jr z,mode_logo_run
	jr nc,mode_logo_leave
	call page0_blank_on
	call page_pair_0d
	call bank_0d.konami_logo_start
	call page_123
	jp seq_up
; 72C8h. B is 1. Call bank_0d.konami_logo_run with pair 0D mapped. logo_done of 0 returns.
; Otherwise draw the glyph rows, clear mode_wait, and increment seq_id.
mode_logo_run:
	call page_pair_0d
	call bank_0d.konami_logo_run
	call page_123
	ld a,(logo_done)
	or a
	ret z
	call glyph_rows
	xor a
	jr seq_arm
; 72DCh. B is 2 or more. mode_wait counts down. At 0, blank the screen, set
; VDP register 0 to 7, and hide sprites. attract_flip set draws prologue_load.
; Otherwise set the colors and draw page 1. Clear the sprites and show them.
; Store 0001h, or 0080h when attract_flip is set, at intro_step. Toggle attract_flip and
; advance game_mode.
mode_logo_leave:
	ld hl,mode_wait
	dec (hl)
	ret nz
	call page0_blank_on
	ld bc,00007h
	call WRTVDP
	call sprites_off
	call pick_screen
	call clear_sprites
	call clear_sat
	call sprites_on
	ld a,(attract_flip)
	and a
	ld hl,00001h
	jr z,attract_step_set
	ld hl,00080h
attract_step_set:
	ld (intro_step),hl
	ld hl,attract_flip
	ld a,(hl)
	xor 001h
	ld (hl),a
	jp mode_next
; 7312h. attract_flip set draws prologue_load. Otherwise set the colors and draw page 1.
pick_screen:
	ld a,(attract_flip)
	and a
	jp nz,prologue_load
	call intro_colors_set
	jp intro_pictures_load
; 731Fh. Mode 1, the intro and the prologue, in turns. After them the title comes up.
mode_attract:
	ld a,b
	and a
	jr nz,mode_attract_title
	ld a,(intro_step)
	cp 080h
	call c,flip_sat
	call page_pair_0d
	call bank_0d.intro_run
	call page_123
	ld a,(intro_step)
	cp 080h
	call c,upload_sprites
	ld a,(intro_step)
	and a
	ret nz
	call title_picture_load
	xor a
; 7345h. Store A at mode_wait and increment seq_id.
seq_arm:
	ld (mode_wait),a
; 7348h. Increment seq_id.
seq_up:
	ld hl,seq_id
	inc (hl)
	ret
; 734Dh. B is not 0. Call bank_0e.title_run with pair 0D mapped. title_anim_on set returns.
; Otherwise clear mode_wait, increment game_mode, and clear seq_id.
mode_attract_title:
	call page_pair_0d
	call bank_0e.title_run
	call page_123
	ld a,(title_anim_on)
	or a
	ret nz
	jp mode_next_wait
; 735Eh. Mode 2, the title. After mode_wait it leaves again (title_leave_run), back to
; the logo.
mode_title:
	ld a,b
	and a
	jr nz,mode_title_leave
	ld hl,mode_wait
	dec (hl)
	ret nz
	xor a
	ld (title_anim_step),a
	inc a
	ld (title_anim_on),a
	jp seq_up
; 7372h. B is not 0. Call bank_0e.title_leave_run with pair 0D mapped. title_anim_on set returns.
; Otherwise clear game_mode and seq_id.
mode_title_leave:
	call page_pair_0d
	call bank_0e.title_leave_run
	call page_123
	ld a,(title_anim_on)
	or a
	ret nz
; 7380h. Clear game_mode and seq_id.
mode_reset:
	xor a
	ld (game_mode),a
	jr seq_clr
; 7386h. Mode 3, a key was pressed at the title. 50h frames later the bytes from play_on
; on are cleared for a new game.
mode_start:
	ld a,b
	and a
	jr nz,mode_start_wait
	ld a,050h
	jr seq_arm
; 738Eh. B is not 0. mode_wait counts down. At 0, zero the bytes from play_on
; and advance game_mode.
mode_start_wait:
	ld hl,mode_wait
	dec (hl)
	ret nz
	call play_ram_clear
	jr mode_next
; 7398h. Mode 4. Builds the first room.
mode_new_game:
	call page0_blank
	call open_room
	ld hl,play_on
	ld (hl),001h
; 73A3h. Clear mode_wait, increment game_mode, and clear seq_id.
mode_next:
	xor a
; 73A4h. Store A at mode_wait, increment game_mode, and clear seq_id.
mode_next_wait:
	ld (mode_wait),a
	ld hl,game_mode
	inc (hl)
; 73ABh. Clear seq_id.
seq_clr:
	xor a
; 73ACh. Store A at seq_id.
seq_set:
	ld (seq_id),a
	ret
; 73B0h. The song of a beaten boss is over: the song of the area comes back. On screen
; 02h of prison B3 nothing plays. After Metal Gear, Grey Fox comes in instead.
boss_song_over:
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,boss_song_over_go
	ld a,(screen_id)
	cp 002h
	ret z
boss_song_over_go:
	ld hl,fox_fight_due
	ld a,(hl)
	and a
	jr nz,fox_fight_start
	call area_song_find
	jp (hl)
fox_fight_start:
	ld a,001h
	ld (grey_fox_on),a
; 73CDh. Clear the byte at HL and jump to bgm_grey_fox.
fox_theme_start:
	xor a
	ld (hl),a
	jp bgm_grey_fox
; 73D2h. Mode 5, the game itself. Starts a song that is due, then runs the step in
; seq_id: play_steps.
mode_play:
	ld hl,boss_explosion_over
	ld a,(hl)
	and a
	jr z,mode_play_songs
	ld (hl),000h
	push bc
	ld a,(car_phase)
	and a
	call z,boss_song_over
	pop bc
mode_play_songs:
	ld a,b
	cp 00bh
	jr z,mode_play_fox_song
	sub 005h
	cp 002h
	push bc
	call nc,songs_tick
	pop bc
mode_play_fox_song:
	ld hl,fox_theme_due
	ld a,(hl)
	and a
	push bc
	call nz,fox_theme_start
	pop bc
	ld a,b
	call dispatch_a

play_steps:
	defw play_live
	defw play_edge
	defw play_weapon_menu
	defw play_equip_menu
	defw play_radio
	defw play_scene
	defw play_truck_ride
	defw play_touch_talk
	defw mode_save_menu
	defw play_box
	defw play_door
	defw play_death
	defw play_binoculars
play_steps_end:
; 741Ah. Step 0, the live game. After the frame it looks for a reason to go to another
; step: Snake left the screen (1), a text box (9), F2 and F3 the menus, F4 the radio, F5
; the save menu, a child touched (7), a door moving (0Ah), a fall or his death (0Bh), an
; incoming call (4). ending_on goes to mode 7.
play_live:
	call live_frame
	ld a,(edge_id)
	and a
	jp nz,seq_up
	ld a,(opening_on)
	or a
	ret nz
	ld a,(box_on)
	and a
	ld a,009h
	jp nz,seq_set
	ld a,(busy)
	and a
	ret nz
	ld a,(func_edge)
	rra
	rra
	ld b,002h
	jr c,fn23
	rra
	ld b,003h
	jr c,fn23
	rra
	jr c,fn4
	rra
	jp c,fn5
	ld a,(touch_talk_step)
	and a
	ld a,007h
	jp nz,seq_set
	ld a,(door_moving)
	and a
	ld a,00ah
	jp nz,seq_set
	ld a,(player_state)
	cp act_dying
	ld a,00bh
	jp z,seq_set
	cp 01bh
	jp nc,seq_set
	ld a,(incoming_call)
	or a
	jr nz,play_radio_open
	ld a,(ending_on)
	or a
	jr z,play_over_test
	xor a
	ld (vram_page),a
	ld a,007h
	ld (game_mode),a
	jp seq_clr
; 7485h. Once play_on is cleared, Snake is dead: loads the large letters and goes on to
; mode 6.
play_over_test:
	ld a,(play_on)
	or a
	ret nz
	call word_letters_load
	jp mode_next
; 7490h. F2 passes B = 2 and F3 passes B = 3. menu_allowed_far carry clear returns.
; CA58h set returns. Otherwise clear menu_open and store B at seq_id.
fn23:
	call menu_allowed_far
	ret nc
	ld a,(0ca58h)
	or a
	ret nz
	xor a
	ld (menu_open),a
	ld a,b
	jp seq_set
; 74A1h. F4. b3_arrival set returns. menu_allowed_far carry clear returns. corner_mark_on of 0
; arms the span. corner_mark_kind of 0 draws the list. Otherwise arm the span.
fn4:
	ld a,(b3_arrival)
	or a
	ret nz
	call menu_allowed_far
	ret nc
	ld a,(corner_mark_on)
	or a
	jr z,play_radio_open
	ld a,(corner_mark_kind)
	or a
	jr z,play_over_test
; 74B6h. Opens the radio, play step 4.
play_radio_open:
	ld a,(seq_id)
	cp 004h
	ret z
	call page_a000_09
	call bank_09.radio_open
	call page_123
	ld a,004h
	jp seq_set
; 74CAh. F5. menu_allowed_far carry clear returns. split_on set returns. car_phase of 0,
; or elev_slot not 5, calls save_menu_open_far and stores 8 at seq_id. Both set,
; and boss_progress+10 of FFh, returns. Any other boss_progress+10 stores 8 as well.
fn5:
	call menu_allowed_far
	ret nc
	ld a,(split_on)
	and a
	ret nz
	ld a,(car_phase)
	and a
	jr z,fn5go
	ld a,(elev_slot)
	cp 005h
	jr nz,fn5go
	ld a,(boss_progress+10)
	inc a
	ret z
fn5go:
	call save_menu_open_far
	ld a,008h
	jp seq_set
; 74EDh. Step 1. Builds the next screen.
play_edge:
	call edge_set
	xor a
	ld (edge_id),a
	jp seq_clr
; 74F7h. Step 2, the weapon menu, until menu_done.
play_weapon_menu:
	call call_weapon_menu_open
	call play_over_test
	ld a,(menu_done)
	or a
	ret z
	jp seq_clr
; 7505h. Step 3, the equipment menu. Closed with the binoculars in hand it goes to step
; 0Ch.
play_equip_menu:
	call call_equip_menu_open
	call play_over_test
	ld a,(menu_done)
	or a
	ret z
	ld a,(equipped_item)
	cp equip_binoculars
	jp nz,seq_clr
	ld a,00ch
	ld (seq_id),a
	ret
; 751Eh. Step 4, the radio, until codec_leave. Then step 5 when a scene waits.
play_radio:
	call page_a000_09
	call bank_09.radio_frame
	call page_123
	ld a,(codec_leave)
	or a
	ret z
	ld a,(scene_id)
	or a
	jp z,seq_clr
	ld a,005h
	jp seq_set
; 7538h. Step 5, a scene of the story, until scene_id is 0.
play_scene:
	call page_a000_09
	call bank_09.scene_frame
	call page_123
	ld a,(scene_id)
	or a
	ret nz
	jp seq_clr
; 7549h. Step 6, the ride in the truck, until truck_ride_on is 0.
play_truck_ride:
	call flip_sat
	call page_a000_08
	call bank_08.truck_ride_tick
	call page_123
	call snake_put_far
	call upload_sat
	call page_123
	ld a,(truck_ride_on)
	or a
	ret nz
	jp seq_clr
; 7566h. Step 7, a child or the pigeon speaks.
play_touch_talk:
	call flip_sat
	call snake_shape_far
	call vdp_wait
	call page_a000_08
	call bank_08.touch_talk_run
	call page_123
	call actors_draw_far
	call upload_sat
	ld a,(touch_talk_step)
	and a
	ret nz
	jp seq_clr
; 7586h. Step 8, the save menu, opened with F5. Closed, the game goes on. Loaded, it
; starts over from the checkpoint.
mode_save_menu:
	call save_menu_step_far
	ld a,(menu_step)
	and a
	jp z,seq_clr
	inc a
	ret nz
	call seq_clr
; 7595h. Rebuild the room and open the pager. song_wait is set to 1.
reopen:
	call wipe_c0
	call set_bars
	call stand_reset
	call page_a000_0e
	call bank_0e.restart_zone
	call page_123
	call figure_store_load
	call reset_room
	call set_max_health
	call panel_draw
	call page_a000_0e
	call bank_0e.restart_facing
	call page_123
	call zone_change_open
	ld a,001h
	ld (song_wait),a
	call page_a000_06
	call bank_06.tap_room_elevator
	call page_a000_0e
	call bank_0e.restart_zone
	call bank_0e.restart_boss
	jp page_123
; 75D6h. Step 9, a text box, until box_on is 0.
play_box:
	call flip_sat
	call snake_shape_far
	call vdp_wait
	call page_pair_04
	call bank_04_05.box_tick_04
	call page_123
	call actors_draw_far
	call upload_sat
	ld a,(box_on)
	and a
	ret nz
	jp seq_clr
; 75F6h. Step 0Ah, a door slides with Snake in it. It moves every fourth frame.
play_door:
	call flip_sat
	call snake_shape_far
	call vdp_wait
	ld a,(tick)
	and 003h
	jp nz,upload_sat
	call page_a000_0f
	call bank_0f.door_active_step
	call page_123
	call upload_sat
	ld a,(door_moving)
	and a
	ret nz
	jp seq_clr
; 761Bh. Step 0Bh: everything stands still but Snake, who dies. It ends when play_on is
; cleared (play_over_test).
play_death:
	call flip_sat
	call snake_shape_far
	call vdp_wait
	call shape_follower_c
	call live_step
	call draw_followers
	call snake_put_far
	call upload_sat
	jp play_over_test
; 7636h. Step 0Ch, the binoculars. F3 opens the equipment menu. When they were on
; another screen the tap code starts again.
play_binoculars:
	call binoculars_frame
	ld a,(func_edge)
	rra
	rra
	rra
	ld b,003h
	ret nc
	call fn23
	ld hl,pan_moved
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
	ld a,(tap_code_on)
	or a
	jp nz,sfx_tap_code
	ret
; 7655h. Mode 6, the game over screen with CONTINUE, SAVE and END.
mode_continue:
	ld a,b
	call dispatch_a

jt_7659_start:
	defw continue_open
	defw continue_wait
	defw continue_choose
	defw continue_save_menu
jt_7659_end:
; 7661h. B is 0. Turn the screen off, call bgm_continue, and clear split_on and
; continue_row. Reset the sprites, call menu_colors, and set VDP register 0Fh to 7.
; b3_arrival set calls wipe_c0. Then turn the screen on, store C0h at mode_wait,
; and increment seq_id.
continue_open:
	call screen_off
	call bgm_continue
	xor a
	ld (split_on),a
	ld (continue_row),a
	call reset_sprites
	call menu_colors
	ld bc,00f07h
	call WRTVDP
	call scroll_zero
	ld a,(b3_arrival)
	and a
	call nz,wipe_c0
	call game_over_screen
	call screen_on
	ld a,0c0h
	jp seq_arm
; 768Fh. B is 1. Bit 0 of tick returns. mode_wait counts down. At 0, draw
; open_tiles and increment seq_id.
continue_wait:
	ld a,(tick)
	rra
	ret c
	ld hl,mode_wait
	dec (hl)
	ret nz
	ld hl,open_tiles
	call list_lmmm
	call continue_cursor_show_far
	jp seq_up
; 76A5h. B is 2. Page bank 06 and call continue_menu_move. Carry clear returns.
; continue_row of 0 (CONTINUE) stores 5 at game_mode and rebuilds the room. 1 (the
; SAVE row) calls save_menu_open_far and increments seq_id. Any other value
; (END) turns the screen off, silences, and clears game_mode.
continue_choose:
	call page_a000_06
	call bank_06.continue_menu_move
	call page_123
	ret nc
	ld a,(continue_row)
	and a
	jr z,continue_go
	dec a
	jr z,continue_save
	call screen_off
	call snd_silence
	xor a
	ld (vram_page),a
	call show_page
	ld hl,0ca02h
	ld a,(hl)
	and 0bfh
	ld (hl),a
	jp mode_reset
continue_go:
	call bosses_save_state_far
	call checkpoint_pack_far
	call checkpoint_restore_far
	jr continue_play
continue_save:
	call save_menu_open_far
	jp seq_up
; 76E0h. Step 3 of the continue menu, the save menu. Closed, the continue menu comes
; back. Loaded, the game starts from the checkpoint. password_keys does not run here.
continue_save_menu:
	call save_menu_step_far
	ld a,(menu_step)
	and a
	jr z,continue_menu_again
	inc a
	ret nz
continue_play:
	ld hl,00005h
	ld (game_mode),hl
	jp reopen
continue_menu_again:
	ld a,002h
	ld (seq_id),a
	call screen_off
	call word_letters_load
	call game_over_screen
	ld hl,open_tiles
	call list_lmmm
	call screen_on
; 770Bh. Page bank 06, call bank_06.continue_cursor_show, and return through banks 1-3.
continue_cursor_show_far:
	call page_a000_06
	call bank_06.continue_cursor_show
	jp page_123
; 7714h. Clear the page in vram_page. Page bank 06 and call bank_06.game_over_draw, then
; draw the glyphs at Y 40h.
game_over_screen:
	ld a,(vram_page)
	call play_area_clear_a
	call page_a000_06
	call bank_06.game_over_draw
	call page_123
	jp glyphs_y40
; 7726h. Mode 7, the ending, until ending_on is 0. Then the logo again.
mode_ending:
	call page_pair_0d
	call flip_sat
	call bank_0d.ending_tick
	call upload_sprites
	call page_123
	ld a,(ending_on)
	or a
	ret nz
	call snd_silence
	ld hl,0ca02h
	ld a,(hl)
	and 0bfh
	ld (hl),a
	jp mode_reset
; 7747h. Modes 0 to 2, after their step: a key goes to the title at once, and at the
; title the trigger starts the game.
attract_keys:
	call page_a000_06
	call bank_06.input_read
	ld hl,title_keys
	call bank_06.input_store_at
	call page_123
	or a
	ret z
	ld hl,mode_wait
	ld (hl),000h
	ld hl,game_mode
	ld b,(hl)
	dec b
	dec b
	jr nz,attract_to_title
	and 030h
	ret z
	ld a,040h
	ld (0ca02h),a
	ld (hl),003h
	inc hl
	ld (hl),b
	ret
attract_to_title:
	ld (hl),002h
	inc hl
	ld (hl),000h
	call snd_silence
	call glyph_rows
	call title_picture_load
	call page_pair_0d
	call bank_0e.title_draw
	jp page_123
; 7789h. One frame of the game: the pause, then every part in its turn. While a box for
; a pickup is open only the box runs. On prison B3 below screen 0Ch, where Metal Gear,
; Grey Fox and Big Boss are fought, a short list takes over. The binoculars stop the
; actors and the gas.
live_frame:
	call flip_sat
	call snake_shape_far
	call vdp_wait
	call shape_follower_c
	call vdp_wait
	ld hl,paused
	ld a,(opening_on)
	or a
	jr nz,live_frame_paused
	ld a,(busy)
	or a
	jr nz,live_frame_paused
	ld a,(func_edge)
	rra
	jr nc,live_frame_paused
	ld a,(hl)
	xor 001h
	ld (hl),a
	push hl
	call pause_box
	pop hl
live_frame_paused:
	ld a,(hl)
	or a
	jp nz,live_frame_send
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,live_frame_go
	ld a,(screen_id)
	cp 00ch
	jp c,live_frame_b3
live_frame_go:
	ld hl,beret_trail_left
	ld a,(hl)
	and a
	jr z,live_frame_box
	dec (hl)
	jr nz,live_frame_box
	ld a,(pager_index)
	dec a
	jr nz,live_frame_box
	xor a
	ld (beret_trail),a
live_frame_box:
	ld a,(pickup_box_on)
	or a
	jr z,live_no_box
	call pickup_box_tick
	jp live_end
live_no_box:
	call radar_sweep_far
	call page_a000_07
	call bank_07.draw_lift_signs
	call page_a000_06
	call bank_06.drip_tick
	call page_pair_04
	call bank_04_05.ultrabox_fight_run
	call bank_04_05.bosses_step
	call after_123_a000_0f
	call bank_0f.doors_scan_active
	call page_123
	call live_step
	xor a
	ld (door_used),a
	call objects_walk
	call explosions_walk
	call tick_log
	call page_a000_0e
	call bank_0e.sonar_tick
	call bank_0e.anthem_tick
	call page_04_08
	call bank_08.hamster_tick
	call page_pair_04
	call bank_04_05.alert_place_test
	call bank_04_05.alert_tick
	call bank_04_05.search_tick
	call sauna_man_tick_04
	ld a,(equipped_item)
	cp equip_binoculars
	call nz,bank_04_05.actors_step
	call bank_04_05.guards_leave
	call bank_04_05.noise_tick
	call page_123
	call call_roadblock_hit
	call page_a000_07
	call bank_07.hits_scan
	call page_a000_06
	call bank_06.heli_stinger_hit
	call page_123
	call radar_pass_far
	call page_a000_0b
	call bank_0b.weapon_sprites
	call bank_0b.smoke_draw
	call page_123
	call explosions_sprites
	call draw_followers
	call actors_draw_far
	call page_pair_04
	call bank_04_05.enemy_shots_walk
	call page_123
	call pins_touch
	ld a,(pickup_box_on)
	or a
	jp nz,live_end
	call cars_walk_far
	call car_run_far
	call page_a000_0b
	call bank_0b.tape_run
	call bank_0b.owl_egg_tick
	call page_123
	ld a,(equipped_item)
	cp equip_binoculars
	jr z,live_frame_draw
	call pusher_tick_far
	call gas_room_tick
	call page_a000_0e
	call bank_0e.beam_tick
	call page_a000_0a
	call bank_0a.thaw_tick
	call bank_0a.wind_tick
	call bank_0a.cold_catch
	call bank_0a.collapse_run
	call bank_0a.snake_egg_tick
	call bank_0a.loose_snake_eats_unseen
	call after_123_a000_0b
	call bank_0b.gas_cloud_tick
	call bank_0b.brooch_tick
	call page_123
	call tap_code_tick_far
	call corner_mark_tick
	call glider_take_off_far
	call glider_fly_far
	call scene_triggers_far
	call page_a000_06
	call bank_06.belts_draw
	call bank_06.bubbles_tick
	call page_a000_0b
	ld a,(seq_id)
	or a
	jr nz,live_frame_extras_done
	call bank_0b.camo_mat_redraw
	call bank_0b.plastics_redraw
live_frame_extras_done:
	call page_123
live_frame_draw:
	call snake_stand_still
	ld a,(equipped_item)
	cp equip_binoculars
	call nz,draw_follower_c
live_end:
	call snake_put_far
live_frame_send:
	jp upload_sat
live_frame_b3:
	ld a,(pickup_box_on)
	or a
	jr z,live_frame_b3_go
	call pickup_box_tick
	jp live_frame_b3_end
live_frame_b3_go:
	call radar_sweep_far
	call page_pair_04
	call bank_04_05.bosses_step
	call after_123_a000_0f
	call bank_0f.doors_scan_active
	call page_123
	call live_step
	xor a
	ld (door_used),a
	call objects_walk
	call explosions_walk
	call page_pair_04
	call bank_04_05.enemy_shots_walk
	call page_a000_0e
	call bank_0e.mg_shots_walk
	call after_123_a000_0b
	call bank_0b.weapon_sprites
	call page_123
	call explosions_sprites
	ld a,(edge_id)
	or a
	jr nz,live_frame_b3_draw
	call page_a000_07
	call bank_07.enemy_shots_hit
	call bank_07.snake_meets_bosses
	call bank_07.mines_touch
	call bank_07.explosions_hit_snake
	call bank_07.flame_hits_bosses
	call bank_07.mg_shots_hit
	call bank_07.explosions_hit_bosses
	call bank_07.grey_fox_punch_hits
	call bank_07.metal_gear_body
	call page_123
live_frame_b3_draw:
	call pins_touch
	call corner_mark_tick
	call radar_pass_far
	call snake_stand_still
live_frame_b3_end:
	call snake_put_far
	call live_frame_b3_delay
	jp upload_sat
; 7987h. A is passed to aim_loose with banks 1-3 mapped. Pair 04 is then mapped,
; and the bank in bank_a000 is paged at A000h.
aim_loose_04:
	ld b,a
	ld a,(bank_a000)
	push af
	ld a,b
	call page_123
	call aim_loose
	call page_pair_04
	pop af
	push af
	jp page_a000
; 799Bh. Page pair 04, call bank_04_05.no_hunters_here, and return through banks 1-3.
no_hunters_here_123:
	call page_pair_04
	call bank_04_05.no_hunters_here
	jr page_jp
; 79A3h. Page pair 04, call bank_04_05.alert_end, and return through banks 1-3.
alert_end_123:
	call page_pair_04
	call bank_04_05.alert_end
	jr page_jp
; 79ABh. Page pair 04, call bank_04_05.say_achoo, and return through banks 1-3.
say_achoo_123:
	call page_pair_04
	call bank_04_05.say_achoo
page_jp:
	jp page_123
; 79B4h. Page pair 0D, call bank_0e.light_switch_punch, and return through banks 1-3.
light_switch_punch_far:
	call page_pair_0d
	call bank_0e.light_switch_punch
	jr page_jp
; 79BCh. Page pair 04, call bank_04_05.raise_alert_far, and return through banks 1-3.
raise_alert_123:
	call page_pair_04
	call bank_04_05.raise_alert_far
	jr page_jp
; 79C4h. A is 0. It is stored at text_box_narrow, text_box_restore runs, and the return is
; through pair 04.
text_box_close_wide:
	xor a
	jr text_box_close_go
; 79C7h. A is 1. Same path as text_box_close_wide.
text_box_close:
	ld a,001h
text_box_close_go:
	call page_123
	call text_box_close_as
	jr pair04_jp
; 79D1h. Page bank 08, call aim_angle, and return through pair 04.
aim_angle_04:
	call after_123_a000_08
	call aim_angle
	jr pair04_jp
; 79D9h. Page banks 1-3, arm the pop_box box, and return through pair 04.
arm_04:
	call page_123
	call pop_box_arm
	jr pair04_jp
; 79E1h. Page banks 1-3, tick the pop_box box, and return through pair 04.
tick_04:
	call page_123
	call pop_box_grow
	jr pair04_jp
; 79E9h. Call corner_mark_start with banks 1-3 mapped, and return through pair 04.
corner_mark_start_04:
	call page_123
	call corner_mark_start
	jr pair04_jp
; 79F1h. Call corner_mark_tick with banks 1-3 mapped, and return through pair 04.
corner_mark_tick_04:
	call page_123
	call corner_mark_tick
pair04_jp:
	jp page_pair_04
; 79FAh. Call corner_mark_stop with banks 1-3 mapped, and return through pair 04.
corner_mark_stop_04:
	call page_123
	call corner_mark_stop
	jr pair04_jp
; 7A02h. Page banks 1-3, arm a span, and return through pair 04.
span_04:
	call page_123
	call pop_box_shrink_arm
	jr pair04_jp
; 7A0Ah. Call clear_pages with banks 1-3 mapped, and return through pair 04.
clear_pages_04:
	call page_123
	call clear_pages
	jr pair04_jp
; 7A12h. Call area_song_start and return through pair 04.
area_song_start_04:
	call area_song_start
	jr pair04_jp
; 7A17h. Call explode with banks 1-3 mapped, and return through pair 04.
place_mark_04:
	call page_123
	call explode
	jr pair04_jp
; 7A1Fh. Call map_colors_set with banks 1-3 mapped, and return through pair 04.
colors_id_04:
	call page_123
	call map_colors_set
	jr pair04_jp
; 7A27h. A is stored at text_box_narrow, then text_box_restore runs.
text_box_close_as:
	ld (text_box_narrow),a
	jp text_box_restore
; 7A2Dh. Store 1 at text_box_narrow and run text_box_restore. Pair 04 is mapped, then bank
; 08 replaces the bank at A000h.
text_box_close_08:
	call text_box_close
	jp page_a000_08
; 7A33h. Arm the pop_box box. Pair 04 is mapped, then bank 0A replaces the
; bank at A000h.
pop_box_start_0a:
	call arm_04
	jr page_0a
; 7A38h. Tick the pop_box box, then page bank 0A.
pop_box_tick_0a:
	call tick_04
page_0a:
	jp page_a000_0a
; 7A3Eh. Store 1 at text_box_narrow and run text_box_restore. Pair 04 is mapped, then bank
; 0A replaces the bank at A000h.
text_box_close_0a:
	call text_box_close
	jr page_0a
; 7A43h. Call area_song_start and page bank 0F at A000h.
area_song_start_0f:
	call area_song_start
	jr page_0f
; 7A48h. HL is the routine of a song. area_song_change compares it with song_due, then
; bank 0F is paged at A000h.
area_song_change_0f:
	call area_song_change
page_0f:
	jp page_a000_0f
; 7A4Eh. Call aim_as with banks 1-3 mapped, map pair 04, and page bank 0F
; at A000h.
aim_as_0f:
	call page_123
	call aim_as
	call after_123_pair_04
	jr page_0f
; 7A59h. Store 1 at text_box_narrow and run text_box_restore. Pair 04 is mapped, then bank
; 0E replaces the bank at A000h.
text_box_close_0e:
	call text_box_close
	jp page_a000_0e
; 7A5Fh. Call map_colors_set with banks 1-3 mapped, then map pair 04 and bank 08.
colors_id_08:
	call page_123
	call map_colors_set
	jp page_04_08
; 7A68h. Call slide_start with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
warp_reset_04:
	call page_123
	call slide_start
	jr ret_04
; 7A70h. Call call_mark_open with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
call_mark_open_04:
	call page_123
	call call_mark_open
	jr ret_04
; 7A78h. Call hud_slot_blank with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
hud_slot_blank_04:
	call page_123
	call hud_slot_blank
	jr ret_04
; 7A80h. Call discard_start_far with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
discard_start_04:
	call page_123
	call discard_start_far
	jr ret_04
; 7A88h. Call area_song_find and return through banks 1-3 and pair 04.
area_song_find_04:
	call area_song_find
	jr ret_04
; 7A8Dh. Call draw_gas_meter with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
draw_gas_meter_04:
	call page_123
	call draw_gas_meter
	jr ret_04
; 7A95h. A is the new pager. zone_change runs, then return through banks 1-3
; and pair 04.
zone_change_04:
	call zone_change
ret_04:
	jp after_123_pair_04
; 7A9Bh. A selects the list at 93E5h. Draw it and return through banks 1-3
; and pair 04.
list_04:
	call face_load
	jr ret_04
; 7AA0h. Call portrait_arm with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
portrait_arm_04:
	call page_123
	call portrait_arm
	jr ret_04
; 7AA8h. Call portraits_tick with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
portraits_tick_04:
	call page_123
	call portraits_tick
	jr ret_04
; 7AB0h. Call portrait_clear with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
portrait_clear_04:
	call page_123
	call portrait_clear
	jr ret_04
; 7AB8h. Call face_colors with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
colors_914_04:
	call page_123
	call face_colors
	jr ret_04
; 7AC0h. Call try_pin with banks 1-3 mapped, and return through banks 1-3
; and pair 04.
pin_04:
	call page_123
	call try_pin
	jr ret_04
; 7AC8h. Page pair 04, call bank_04_05.enemy_shot_end, and return through banks 1-3 and bank 07.
enemy_shot_end_07:
	call page_pair_04
	call bank_04_05.enemy_shot_end
	jr a07_jp
; 7AD0h. Page pair 04, call bank_04_05.alert_end, and return through banks 1-3 and bank 07.
phase_end_07:
	call page_pair_04
	call bank_04_05.alert_end
	jr a07_jp
; 7AD8h. Page pair 04, call bank_04_05.raise_alert_far, and return through banks 1-3 and bank 07.
raise_alert_far_07:
	call page_pair_04
	call bank_04_05.raise_alert_far
	jr a07_jp
; 7AE0h. Page pair 04, call bank_04_05.hunter_gone, and return through banks 1-3 and bank 07.
phase_tick_07:
	call page_pair_04
	call bank_04_05.hunter_gone
	jr a07_jp
; 7AE8h. Page pair 04, call bank_04_05.actor_remove, and return through banks 1-3 and bank 07.
drop_13_07:
	call page_pair_04
	call bank_04_05.actor_remove
	jr a07_jp
; 7AF0h. Page pair 04, call bank_04_05.guard_killed, and return through banks 1-3 and bank 07.
guard_killed_07:
	call page_pair_04
	call bank_04_05.guard_killed
a07_jp:
	jp after_123_a000_07
; 7AF9h. Page pair 04, call bank_04_05.guard_reel_far, and return through banks 1-3 and bank 07.
guard_reel_far_07:
	call page_pair_04
	call bank_04_05.guard_reel_far
	jr a07_jp
; 7B01h. Page pair 04, call bank_04_05.boss_drop_pin, and return through banks 1-3 and bank 07.
pos_m8_07:
	call page_pair_04
	call bank_04_05.boss_drop_pin
	jr a07_jp
; 7B09h. Map pair 04 and bank 0E, call bank_0e.mg_shot_burst, and return through banks 1-3
; and bank 07.
out_3_skip_07:
	call after_123_pair_04
	call page_a000_0e
	call bank_0e.mg_shot_burst
	jr a07_jp
; 7B14h. Page pair 0D, call bank_0d.fade_out_begin, and return through banks 1-3 and bank 0B.
fade_out_begin_0b:
	call after_123_pair_0d
	call bank_0d.fade_out_begin
	jr a0b_jp
; 7B1Ch. Page pair 0D, call bank_0d.fade_out_step, and return through banks 1-3 and bank 0B.
fade_out_step_0b:
	call after_123_pair_0d
	call bank_0d.fade_out_step
	jr a0b_jp
; 7B24h. Page pair 0D, call bank_0d.fade_in_begin, and return through banks 1-3 and bank 0B.
fade_in_begin_0b:
	call after_123_pair_0d
	call bank_0d.fade_in_begin
a0b_jp:
	jp after_123_a000_0b
; 7B2Dh. Page pair 0D, call bank_0d.fade_in_step, and return through banks 1-3 and bank 0B.
fade_in_step_0b:
	call after_123_pair_0d
	call bank_0d.fade_in_step
	jr a0b_jp
; 7B35h. Page pair 04 and bank 08, call bank_04_05.actor_colors, and return through banks 1-3
; and bank 0B.
unpack_2e_0b:
	call page_pair_04
	call page_a000_08
	call bank_04_05.actor_colors
	jr a0b_jp
; 7B40h. Page pair 04, call bank_04_05.heli_picture_build, and return through banks 1-3 and pair 0D.
heli_picture_build_0d:
	call page_pair_04
	call bank_04_05.heli_picture_build
	jr a0d_jp
; 7B48h. Loads the tiles of face A for bank 0D.
face_load_0d:
	call face_load
	jr a0d_jp
; 7B4Dh. portrait_arm for bank 0D.
portrait_arm_0d:
	call page_123
	call portrait_arm
	jr a0d_jp
; 7B55h. portraits_tick for bank 0D.
portraits_tick_0d:
	call page_123
	call portraits_tick
	jr a0d_jp
; 7B5Dh. portrait_clear for bank 0D.
portrait_clear_0d:
	call page_123
	call portrait_clear
	jr a0d_jp
; 7B65h. Page bank 08, call bank_08.lights_on, and return through banks 1-3 and pair 0D.
lights_on_0d:
	call page_a000_08
	call bank_08.lights_on
a0d_jp:
	jp after_123_pair_0d
; 7B6Eh. Page bank 08, call bank_08.dark_screen_draw, and return through banks 1-3 and pair 0D.
dark_screen_draw_0d:
	call page_a000_08
	call bank_08.dark_screen_draw
	jr a0d_jp
; 7B76h. Call alert_by_sensor. It clears song_due, loads 8Eh, and does not return,
; so the two instructions below are not reached. sonar_alarm takes this
; on a catch.
alert_by_sensor_0e:
	call alert_by_sensor
	call page_123
	jp page_a000_0e
; 7B7Fh. Page pair 04, call bank_04_05.store_2_if_clear, and return through banks 1-3 and bank 09.
store_2_if_clear_09:
	call page_pair_04
	call bank_04_05.store_2_if_clear
	jr a09_jp
; 7B87h. Call alert_by_sensor. It does not return, so the jump below is not reached
; from here. store_2_if_clear_09 returns through it.
alert_by_sensor_09:
	call alert_by_sensor
a09_jp:
	jp after_123_a000_09
; 7B8Dh. Page pair 04 and bank 0F, run boss_probe, and return through banks
; 1-3 and bank 09. B is the boss probe. music_radio refuses the radio when it is nonzero.
; Was bdb8_09.
boss_probe_09:
	call page_pair_04
	call page_a000_0f
	call bank_0f.boss_probe
	jr a09_jp
; 7B98h. A camera, the sonar or a beam has found Snake: song 8Eh, then the alert
; (alert_tail). raise_alert, with its own songs, is left out. Does not return.
alert_by_sensor:
	call bgm_spotted_sensor
	call page_pair_04
	jp bank_04_05.alert_tail_far
; 7BA1h. Page banks 1-3 and pair 04, call bank_04_05.alert_end, and return through banks
; 1-3 and bank 0F.
phase_end_0f:
	call after_123_pair_04
	call bank_04_05.alert_end
	jp after_123_a000_0f
; 7BAAh. Frees all sprites: actor_flags and the sprite_slots of all 18h actors. The next
; guards and the nude man come after 1Eh frames, 0Ah on zones 0Ch and 10h up.
; enemy_shots and metal_gear_shots are cleared.
sprites_free_all:
	ld hl,actor_flags
	ld bc,00015h
	call fill_byte
	ld hl,actors+actor.sprite_slots
	ld b,018h
sprites_free_actor:
	push hl
	push bc
	ld bc,00011h
	call fill_byte
	pop bc
	pop hl
	ld a,040h
	call add_hl_a
	djnz sprites_free_actor
	ld a,(pager_index)
	cp zone_tower_stairs
	ld b,00ah
	jr nc,sprites_free_wait
	cp 00ch
	jr z,sprites_free_wait
	ld b,01eh
sprites_free_wait:
	ld a,b
	ld (spawn_delay),a
	ld (sauna_man_wait),a
	ld hl,enemy_shots
	ld bc,0005fh
	call fill_byte
	ld hl,metal_gear_shots
	ld bc,0001fh
	jp fill_byte
; 7BF1h. C is cell0 and B is cell1. Store the D900h byte at screen_id.
set_screen:
	ld bc,(cell0)
; 7BF5h. The same for the cell in BC.
set_screen_bc:
	call cell_byte
	ld (screen_id),a
	ret
; 7BFCh. C selects the row of 16 and B the column. A is the byte at D900h.
cell_byte:
	ld de,zone_map
	ld a,c
	ld l,a
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld a,b
	call add_hl_a
	add hl,de
	ld a,(hl)
	ret
; 7C0Eh. Copy the 24 by 24 map at DD00h to saved_map.
save_map:
	ld hl,cell_map
	ld de,saved_map
; 7C14h. Copy 240h bytes from HL to DE.
copy_map:
	ld bc,00240h
	ldir
	ret
; 7C1Ah. Copy saved_map back onto the map, then map pair 04 and bank 08.
reload_08:
	call reload_map
	jp page_04_08
; 7C20h. Copy the saved map at saved_map back to DD00h. Flip vram_page around
; the calls, then restore it.
reload_map:
	push ix
	ld de,cell_map
	ld hl,saved_map
	call copy_map
	call naval_mines_load_far
	ld hl,vram_page
	ld a,(hl)
	push af
	push hl
	xor 001h
	ld (hl),a
	call page_pair_04
	call bank_04_05.pettrovich_floor_draw
	call page_a000_38
	call figures_draw_far
	call page_a000_0f
	call bank_0f.doors_step
	call page_123
	pop hl
	pop af
	ld (hl),a
	pop ix
	ret
; 7C52h. Whether Snake is in a duct: cell0 5 of the Zanzibar exterior, cell0 2 of the
; Tower exterior. Going in ends an alert and starts the beat of the duct; coming out
; brings the song of the area back.
duct_check:
	ld hl,in_duct
	ld c,(hl)
	ld b,000h
	ld a,(pager_index)
	and a
	ld d,005h
	jr z,duct_check_row
	cp 009h
	ld d,002h
	jr nz,duct_check_set
duct_check_row:
	ld a,(cell0)
	cp d
	jr nz,duct_check_set
	inc b
	jr duct_check_set
duct_check_set:
	ld a,b
	ld (hl),a
	xor c
	ret z
	ld a,c
	and a
	jr z,duct_enter
; 7C77h. The song of the place Snake is in, unless the anthem plays.
area_song_start:
	ld a,(anthem_phase)
	and a
	jr nz,area_song_start_go
	ld a,(anthem_run)
	and a
	ret nz
area_song_start_go:
	call area_song_find
; 7C85h. The song at HL is to play. The old one fades out first (song_wait frames), then
; songs_tick starts it. When it is the one that plays already, the fading stops.
area_song_change:
	ld de,(song_due)
	call DCOMPR
	jr z,area_song_same
	ld (area_song),hl
	ld (song_due),hl
	ld hl,song_wait
	ld a,(hl)
	and a
	ret nz
	ld (hl),078h
	jp snd_fade_music
area_song_same:
	call snd_fade_cancel
	xor a
	ld (song_wait),a
	ret
duct_enter:
	call clear_phase
	ld hl,sfx_duct_beat
	jr area_song_change
; 7CAFh. Call clear_phase and page bank 07 at A000h.
clear_phase_07:
	call clear_phase
	jp page_a000_07
; 7CB5h. Call clear_phase and page bank 09 at A000h.
clear_phase_09:
	call clear_phase
	jp page_a000_09
; 7CBBh. Ends an alert as Snake gets out of reach: into a duct, down the slide, or into
; an elevator by step 07h. The strip at the side is drawn again.
clear_phase:
	ld hl,phase
	ld a,(hl)
	and a
	ret z
	ld (hl),000h
	call page_pair_04
	call bank_04_05.far_guards_clear
	call bank_04_05.guards_to_routes
	call page_123
	call radar_blank
	call radar_frame_draw
	ld a,(player_state)
	sub act_slide
	cp act_slide_end+1-act_slide
	jp nc,radar_column_out
	jp radar_column_in
area_song_tail:
	ld hl,bgm_tail
	ret
; 7CE6h. Page bank 06, the song of the place into HL, and return through banks 1-3.
area_song_find:
	call page_a000_06
	call area_song_pick
	jp page_123
; 7CEFh. HL is the song of the place: theme_lists, by area_music and the zone, unless
; one of the theme bytes says otherwise. Beside the green beret it is bgm_tail. The
; Tower exterior has the song of Zanzibar 2F until Snake has card 4 or the blue card.
area_song_pick:
	ld a,(forest_lost)
	and a
	jr nz,area_song_pick_theme
	ld a,(beret_trail)
	dec a
	jr z,area_song_tail
area_song_pick_theme:
	ld a,(phase)
	and a
	jr nz,area_song_list
	ld a,(theme_2f_b1_on)
	ld hl,bgm_zanzibar_2f_b1
	and a
	ret nz
	ld a,(theme_outdoors_on)
	ld hl,bgm_outdoors
	and a
	ret nz
	ld a,(theme_tail_on)
	ld hl,bgm_tail
	and a
	ret nz
area_song_list:
	ld a,(area_music)
	ld hl,bank_06.theme_lists
	call lookup_word
area_song_list_loop:
	ld a,(hl)
	inc a
	jr z,area_song_list_rest
	inc a
	jr z,area_song_list_next
	ld a,(pager_index)
	cp (hl)
	jr z,area_song_list_hit
	inc hl
	jr area_song_list_loop
area_song_list_next:
	call area_song_list_pass
	inc hl
	inc hl
	jr area_song_list_loop
area_song_list_rest:
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	ret
; To the byte after the next FEh.
area_song_list_pass:
	ld a,(hl)
	inc hl
	cp 0feh
	ret z
	jr area_song_list_pass
area_song_list_hit:
	call area_song_list_pass
	ld e,(hl)
	inc hl
	ld d,(hl)
	ex de,hl
	ld a,(area_music)
	cp 003h
	ret nz
	ld a,(pager_index)
	cp zone_tower_exterior
	ret nz
	ld a,(rec_card4)
	ld b,a
	ld a,(rec_blue)
	or b
	ret nz
	ld hl,bgm_zanzibar_2f_b1
	ret
; 7D66h. A picture of 3 by 4 cells at DE, for the doors of bank 0F.
door_picture_draw:
	ld hl,door_picture_cells
	ld b,004h
door_picture_row:
	push de
	push bc
	ld b,003h
door_picture_cell:
	push bc
	push hl
	push de
	ld a,(hl)
	ld l,078h
	ld h,a
	inc a
	jr nz,door_picture_put
	ld hl,00060h
door_picture_put:
	ld bc,00808h
	call hmmm_page3
	pop de
	pop hl
	pop bc
	inc hl
	ld a,d
	add a,008h
	ld d,a
	djnz door_picture_cell
	pop bc
	pop de
	ld a,e
	add a,008h
	ld e,a
	djnz door_picture_row
	ret
; 7D95h. The cells of door_picture_draw: the X of each on page 3 at Y 78h. FFh is the
; empty one.
door_picture_cells:
	defb 008h, 008h, 020h, 0ffh, 0ffh, 028h
	defb 000h, 000h, 018h, 010h, 010h, 030h
; 7DA1h. The screen beside the actor at IX. A: 0 up, 1 down, 2 left, 3 right. Z when
; there is none.
actor_neighbor:
	ld b,(ix+actor.cell1)
	ld c,(ix+actor.cell0)
	jr neighbor_screen
; 7DA9h. The screen beside Snake's in the direction A (1 up, 2 down, 3 left, 4 right). Z
; when there is none. In the forest every side leads on while he is lost.
snake_neighbor:
	ld b,a
	ld a,(forest_lost)
	and a
	ld a,b
snake_neighbor_go:
	ret nz
	ld bc,(cell0)
	dec a
neighbor_screen:
	call dispatch_a

jt_7db8_start:
	defw neighbor_up
	defw neighbor_down
	defw neighbor_left
	defw neighbor_right
jt_7db8_end:
neighbor_up:
	inc c
	jr neighbor_get
neighbor_down:
	dec c
	jr neighbor_get
neighbor_left:
	dec b
	jr neighbor_get
neighbor_right:
	inc b
neighbor_get:
	ld l,c
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld a,b
	call add_hl_a
	ld de,zone_map
	add hl,de
	ld a,(hl)
	inc a
	ret
; 7DDCh. Call map_things_draw and return through banks 1-3 and bank 09.
map_things_draw_09:
	call map_things_draw
	jp after_123_a000_09
; 7DE2h. What is not in the map itself: map_signs_draw, the door of an elevator, and the
; hollow walls.
map_things_draw:
	call map_signs_draw
	call after_123_a000_07
	call bank_07.car_door_draw
	call after_123_a000_0b
	call bank_0b.hollow_walls_draw
	jp page_123
; 7DF4h. Flip vram_page, call map_signs_draw, call bank_0b.hollow_walls_draw under bank 0B, restore
; vram_page, and return through banks 1-3.
map_things_draw_other:
	ld a,(vram_page)
	push af
	xor 001h
	ld (vram_page),a
	call map_signs_draw
	call after_123_a000_0b
	call bank_0b.hollow_walls_draw
	pop af
	ld (vram_page),a
	jp page_123
; 7E0Dh. The signs over the elevators, the broken bridge, ground that has given way, the
; sonars, the board on elevator 5, and the gate at the back of the Tower.
map_signs_draw:
	call draw_lift_signs_far
	call bridge_check
	call sunk_ground_draw
	call sonars_draw_far
	call page_a000_06
	call bank_06.elev5_sign_draw
	jp bank_06.tower_gate_gone
; 7E22h. Behind the Tower, screen 4: draws the broken bridge once Natasha is dead.
bridge_check:
	call bridge_is_broken
	ret nz
	jp bridge_draw_broken
; 7E29h. Z on the bridge screen, zone 0Ah screen 4, when story_natasha_dead is set.
bridge_is_broken:
	ld a,(pager_index)
	cp zone_tower_rear
	ret nz
	ld a,(screen_id)
	cp 004h
	ret nz
	ld a,(story_flags+(story_natasha_dead>>3))
	cpl
	bit 0,a
	ret
; 7E3Ch. in_truck set returns. Otherwise page bank 38, walk the A7CDh list,
; and return through banks 1-3.
sonars_draw_far:
	ld a,(in_truck)
	or a
	ret nz
	call page_a000_38
	call sonars_draw
	jp page_123
; 7E4Ah. The sonars, small machines on the floor. sonar_pictures has the zone, the
; screen and the place of each. They are only pictures here: the squares that go out
; from them, and the catch, are in bank 0E (sonar_tick).
sonars_draw:
	ld bc,(cell0)
	call cell_byte
	ld c,a
	ld hl,bank_38.sonar_pictures
sonars_draw_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,sonars_draw_next
	inc hl
	ld a,c
	cp (hl)
	jr nz,sonars_draw_next
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	push bc
	call sonar_draw
	pop bc
sonars_draw_next:
	pop hl
	ld de,00004h
	add hl,de
	jr sonars_draw_loop
; 7E75h. Draw the 2 by 3 grid at A7C7h. DE is the destination.
sonar_draw:
	ld bc,00203h
	ld hl,bank_38.sonar_cells
	jp grid_lmmm3_page_40
; 7E7Eh. Ground that has given way stays gone: draws the holes of this screen whose flag
; is set. On prison B3 and B1 and in room 38h.
sunk_ground_draw:
	ld hl,bank_06.sink_grids_room_38
	ld a,(gfx_id)
	cp 038h
	jr z,sunk_ground_draw_go
	ld hl,bank_06.sink_grids_b3
	ld a,(pager_index)
	cp zone_prison_b3
	jr z,sunk_ground_draw_go
	ld hl,bank_06.sink_grids_b1
	cp zone_prison_b1
	ret nz
sunk_ground_draw_go:
	call page_a000_06
sunk_ground_draw_loop:
	ld a,(hl)
	cp 0ffh
	jp z,page_123
	push hl
	call sunk_ground_test
	pop hl
	ld de,00004h
	add hl,de
	jr sunk_ground_draw_loop
; 7EACh. The first byte is the screen. The low nibble of the next byte,
; plus 70h, is passed to test_pin. A zero result returns. Otherwise the high
; nibble selects a word at BD1Bh, and that record's next two bytes are the
; grid size.
sunk_ground_test:
	ld a,(screen_id)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	and 00fh
	add a,070h
	push hl
	call page_123
	call test_pin
	call page_a000_06
	pop hl
	ret z
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,bank_06.sink_tiles
	call lookup_word
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	jp grid_lmmm2_page_00
; 7EDBh. Three probes ahead of Snake, only while a current carries him.
probe_in_current:
	call load_pos
	ld a,(water_current)
	or a
	ret z
	jr probe_ahead
; E = pos_y, D = pos_x
load_pos:
	ld a,(pos_y)
	ld e,a
	ld a,(pos_x)
	ld d,a
	ret
; 7EEEh. E is pos_y and D is pos_x. dir of 0 returns. Otherwise A is dir and
; the same three-cell probe runs.
pos_dir:
	call load_pos
	ld a,(dir)
	or a
	ret z
; 7EF6h. Page bank 38, probe three cells, and return through banks 1-3.
probe_ahead:
	call page_a000_38
	call probe_group
	jp page_123
; 7EFFh. Looks at three places ahead of Snake. A is his direction, B the reach
; (probe_groups). Carry when one is blocked. The tiles are kept in probe_tiles.
probe_group:
	dec a
	add a,a
	ld c,a
	add a,a
	add a,c
	ld c,a
	ld a,b
	ld hl,bank_38.probe_groups
	call lookup_word
	ld a,c
	call add_hl_a
	ld b,003h
probe_group_loop:
	push bc
	ld a,e
	add a,(hl)
	ld b,a
	inc hl
	push hl
	ld a,d
	add a,(hl)
	ld h,a
	ld l,b
	push de
	call map_blocked
	pop de
	pop hl
	inc hl
	pop bc
	ret c
	push hl
	push bc
	ld hl,probe_tiles
	ld c,a
	ld a,b
	dec a
	call add_hl_a
	ld (hl),c
	pop bc
	pop hl
	djnz probe_group_loop
	and a
	ret
; 7F37h.. HL is preserved. Carry when the tile at HL is blocked.
tile_blocked:
	push hl
	call map_blocked
	pop hl
	ret
; Carry when the tile at HL is at or above its limit.
; Tiles below 81h use lim0. The rest use lim1.
map_blocked:
	call clamp_map
	call map_addr
	ld a,(hl)
	ld hl,lim0
	cp 081h
	jr c,map_cmp
	inc hl
map_cmp:
	cp (hl)
map_ret:
	ccf
	ret
; H and L at or above C0h become B8h when below E0h, and 0 otherwise.
clamp_map:
	ld a,h
	cp 0c0h
	call nc,clamp_h
	ld a,l
	cp 0c0h
	ret c
	cp 0e0h
	ld l,0b8h
	ret c
	ld l,000h
	ret
; H is at least C0h. Below E0h becomes B8h, otherwise 0.
clamp_h:
	cp 0e0h
	ld h,0b8h
	ret c
	ld h,000h
	ret
; 7F69h. A is the tile at HL after clamp_map.
tile_at:
	call clamp_map
	call map_addr
	ld a,(hl)
	ret
; 7F71h. Carry when H or L is at least C0h, or the tile is 0 or 80h.
; Otherwise A is the tile and carry is clear.
tile_open:
	ld a,h
	cp 0c0h
	jr nc,map_ret
	ld a,l
	cp 0c0h
	jr nc,map_ret
	call map_addr
	ld a,(hl)
	or a
	jr z,map_ret
	cp 080h
	jr z,map_ret
	and a
	ret
; 7F88h. Carry when HL and the three cells 8 pixels below it are blocked
; or at Y C0h or past it.
column_blocked:
	call column_cell_blocked
	ret nc
	ld b,003h
column_blocked_loop:
	push bc
	ld a,l
	add a,008h
	ld l,a
	call column_cell_blocked
	pop bc
	ret nc
	djnz column_blocked_loop
	scf
	ret
; 7F9Ch. Y at least C0h returns carry. Otherwise carry follows map_blocked.
column_cell_blocked:
	ld a,l
	cp 0c0h
	ccf
	ret c
	push hl
	call map_blocked
	pop hl
	ret
; 7FA7h. A frame with the binoculars up. Only the bosses, the roadblock and the pictures
; go on.
binoculars_frame:
	call flip_sat
	call snake_shape_far
	call vdp_wait
	call shape_follower_c
	call vdp_wait
	call live_step
	call page_pair_04
	call bank_04_05.bosses_step
	call page_123
	call call_roadblock_hit
	call page_a000_0b
	call bank_0b.weapon_sprites
	call bank_0b.smoke_draw
	call bank_0b.trash_redraw
	call bank_0b.pusher_draw
	call page_123
	call actors_draw_far
	call snake_put_far
	ld a,(follow_mode)
	or a
	jr nz,binoculars_frame_send
	ld a,(gfx_id)
	cp 026h
	jr nz,binoculars_frame_send
	call draw_follower_c
binoculars_frame_send:
	jp upload_sat
; 7FF0h. Page bank 0B, run the equipped weapon's handler, and return through banks 1-3.
use_weapon_0b:
	call page_a000_0b
	call use_weapon
jp_123:
	jp page_123
; 7FF9h. Page bank 0B and step the shot at IX. A is its kind.
shot_step_0b:
	call page_a000_0b
	call shot_step
	jr jp_123		; crosses into bank 2

; --- bank 2 @ 8000h ---

; 8001h. IX is the first shot slot at shots. equipped_weapon, index base 1,
; selects one of 14 handlers. Three of them are held_ret. Bank 0B is at A000h.
use_weapon:
	ld ix,shots
	ld a,(equipped_weapon)
	dec a
	call dispatch_a
held_handlers:
	defw bank_0b.use_handgun     ; weapon_handgun
	defw bank_0b.use_smg         ; weapon_smg
	defw bank_0b.use_grenade     ; weapon_grenade
	defw held_ret                ; weapon_empty4
	defw bank_0b.use_stinger     ; weapon_stinger
	defw bank_0b.use_remote      ; weapon_remote
	defw bank_0b.use_plastic     ; weapon_plastic
	defw bank_0b.use_mine        ; weapon_mine
	defw bank_0b.use_camo        ; weapon_camo
	defw bank_0b.use_gas         ; weapon_gas
	defw bank_0b.use_mouse       ; weapon_mouse
	defw bank_0b.use_lighter     ; weapon_lighter
	defw held_ret                ; weapon_empty13
	defw held_ret                ; the last weapon_recs slot, the suppressor
; 8028h. A is the kind of the shots slot at IX, index base 1. One frame of a
; shot in flight. shot_step_0b calls it from shot_run.
shot_step:
	dec a
	call dispatch_a
shot_handlers:
	defw bank_0b.shot_handgun    ; 1 handgun
	defw bank_0b.shot_range      ; 2 submachine gun
	defw bank_0b.shot_thrown     ; 3 grenade
	defw held_ret                ; 4 nothing makes it
	defw bank_0b.shot_stinger    ; 5 stinger
	defw bank_0b.shot_remote     ; 6 remote missile
	defw bank_0b.shot_thrown     ; 7 gas grenade
	defw bank_0b.shot_mouse      ; 8 mouse
held_ret:
	ret
; 803Dh. Page bank 06, call bank_06.screen_init, and return through banks 1-3.
screen_init_far:
	call page_a000_06
	call bank_06.screen_init
	jr back_b2
; 8045h. Page bank 06, call bank_06.input_poll, and return through banks 1-3.
input_poll_far:
	call page_a000_06
	call bank_06.input_poll
back_b2:
	jp page_123
; 804Eh. Fill 100h bytes at D900h with FFh. gfx_id 0 indexes the zone's list at
; B8A5h. Any other gfx_id is a room and indexes BA18h by gfx_id - 1. Each
; byte is an index that receives the running count. After FFh, pairs of
; index and value are stored until another FFh.
load_zone_map:
	call page_a000_1e
	ld hl,zone_map
	ld bc,000ffh
	ld a,0ffh
	call fill_with
	ld a,(gfx_id)
	ld c,a
	and a
	ld hl,bank_1d_1e.zone_cells
	ld a,(pager_index)
	jr z,zone_map_room
	ld hl,bank_1d_1e.room_cells
	ld a,c
	dec a
zone_map_room:
	call lookup_word
	ex de,hl
	ld c,000h
zone_map_runs:
	ld a,(de)
	inc a
	jr z,zone_map_pairs
	ld a,(de)
	ld hl,zone_map
	call add_hl_a
	ld (hl),c
	inc c
	inc de
	jr zone_map_runs
zone_map_pairs:
	inc de
	ld a,(de)
	inc a
	jp z,page_123
	ld a,(de)
	ld hl,zone_map
	call add_hl_a
	inc de
	ld a,(de)
	ld (hl),a
	jr zone_map_pairs
; 8096h.. Clear the slot bytes, then edge_id, index base 1, selects one of
; four handlers. DE is cell0.
edge_set:
	call sprites_free_all
	xor a
	ld (box_checked),a
	ld (mouse_noticed),a
	ld (elev_shut),a
	ld (truck_guards_left),a
	dec a
	ld (entry_door),a
	ld de,cell0
	ld a,(edge_id)
	dec a
	call dispatch_a

jt_80b4_start:
	defw edge_up
	defw edge_down
	defw edge_left
	defw edge_right
jt_80b4_end:
; 80BCh. Snake has left at the top. The music of the outdoors starts here on zone 07h,
; screens 0Ah and 0Ch, once the forest is crossed, on screen 0 of the Tower roof, and on
; Tower floor 20 from cell0 4.
edge_up:
	ld a,(screen_id)
	ld c,a
	ld a,(pager_index)
	ld b,a
	cp 007h
	jr z,edge_up_rear
	cp 00fh
	jr z,edge_up_roof
	cp 00dh
	jr nz,edge_up_beret
	ld a,(cell0)
	cp 004h
	jr nz,edge_up_beret
	jr edge_up_outdoors
edge_up_rear:
	ld a,(area_music)
	dec a
	jr nz,edge_up_beret
	ld a,(beret_trail)
	cp 002h
	jr nz,edge_up_beret
	ld a,c
	cp 00ah
	jr z,edge_up_outdoors
	jr edge_up_beret
edge_up_roof:
	ld a,(area_music)
	cp 004h
	jr nc,edge_up_beret
	ld a,c
	and a
	jr z,edge_up_outdoors
edge_up_beret:
	ld a,(beret_trail)
	cp 002h
	jr nz,edge_up_go
	ld a,b
	cp 007h
	jr nz,edge_up_go
	ld a,c
	cp 00ch
	jr nz,edge_up_go
edge_up_outdoors:
	ld a,001h
	ld (theme_outdoors_on),a
	push de
	ld a,(phase)
	and a
	call z,area_song_start
	pop de
edge_up_go:
	ex de,hl
	inc (hl)
	call bump_exterior_colors
	jr edge_end
; 811Eh. At the bottom. The same places the other way: the music outdoors ends.
edge_down:
	ld a,(screen_id)
	ld b,a
	ld a,(pager_index)
	cp zone_tower_roof
	jr z,edge_down_roof
	cp zone_tower_floor_20
	jr z,edge_down_floor_20
	cp zone_zanzibar_rear
	jr nz,edge_down_go
	ld a,(area_music)
	dec a
	jr nz,edge_down_go
	ld a,b
	cp 00ch
	jr nz,edge_down_go
edge_down_indoors:
	xor a
	ld (theme_outdoors_on),a
	ld a,(forest_lost)
	and a
	jr nz,edge_down_go
	push de
	ld a,(phase)
	and a
	call z,area_song_start
	pop de
edge_down_go:
	ex de,hl
	dec (hl)
	jr edge_end
edge_down_floor_20:
	ld a,(cell0)
	cp 005h
	jr z,edge_down_indoors
	jr edge_down_go
edge_down_roof:
	ld a,(area_music)
	cp 004h
	jr nc,edge_down_go
	ld a,b
	and a
	jr z,edge_down_indoors
	jr edge_down_go
; 8169h. edge_id is 3. The byte after cell0 decrements.
edge_left:
	ex de,hl
	inc hl
	dec (hl)
	call stairs_left
	jr edge_end
; 8171h. edge_id is 4. The byte after cell0 increments.
edge_right:
	ex de,hl
	inc hl
	inc (hl)
	call stairs_right
edge_end:
	ld a,(gfx_id)
	and a
	jp nz,new_room_screen_edge
	jp new_screen_edge
; 8181h. Pager 0 and cell0 of 3 or 4 raises exterior_colors toward 1 or 2. Reaching
; that value sets story_row_3.
bump_exterior_colors:
	ld a,(pager_index)
	and a
	ret nz
	ld a,(cell0)
	ld c,a
	sub 003h
	cp 002h
	ret nc
	ld a,c
	cp 003h
	ld b,001h
	jr z,exterior_colors_cmp
	inc b
exterior_colors_cmp:
	ld hl,exterior_colors
	ld a,(hl)
	cp b
	ret nc
	inc (hl)
	ld a,(hl)
	dec a
	ret nz
	ld hl,story_flags
	set 7-(story_row_3&7),(hl)
	ret
; 81A7h. Floor 20 through the tower stairs. On the stairs, screen 3,
; with stair_step set, decrements stair_step and clears 80h bytes at
; CC80h. Otherwise a matching 3-byte record at stairs_left_recs refreshes screen_id.
stairs_left:
	ld a,(pager_index)
	ld b,a
	sub zone_tower_floor_20
	cp 004h
	ret nc
	ld a,(screen_id)
	ld c,a
	ld a,b
	cp zone_tower_stairs
	jr nz,stairs_left_list
	ld hl,stair_step
	ld a,(hl)
	and a
	jr z,stairs_left_list
	ld a,c
	cp 003h
	jr nz,stairs_left_list
	dec (hl)
clear_mine_slots:
	ld hl,mines
	ld bc,0007fh
	jp fill_byte
stairs_left_list:
	ld hl,stairs_left_recs
	jr stairs_list_loop
; 81D4h. Floor 10 through the tower stairs. On the stairs, screen 2,
; with stair_step below 8, increments stair_step and clears 80h bytes
; at CC80h. Otherwise a matching record at stairs_right_recs refreshes screen_id.
stairs_right:
	ld a,(pager_index)
	ld b,a
	sub zone_tower_floor_10
	cp 005h
	ret nc
	ld a,(screen_id)
	ld c,a
	ld a,b
	cp zone_tower_stairs
	jr nz,stairs_right_list
	ld hl,stair_step
	ld a,(hl)
	cp 008h
	jr z,stairs_right_list
	ld a,c
	cp 002h
	jr nz,stairs_right_list
	inc (hl)
	jr clear_mine_slots
stairs_right_list:
	ld hl,stairs_right_recs
stairs_list_loop:
	ld a,(hl)
	inc a
	ret z
	ld a,(hl)
	inc hl
	cp b
	jr nz,stairs_list_other
	ld a,(hl)
	inc hl
	cp c
	jr nz,stairs_list_next
	ld a,(hl)
	push af
	call set_screen
	pop af
	ld (hl),a
	ret
stairs_list_other:
	inc hl
stairs_list_next:
	inc hl
	jr stairs_list_loop
; 8212h. Pager, screen, and a saved byte. FFh ends the list.
stairs_left_recs:
	defb 010h, 003h, 08ch, 0ffh
; 8216h. Same record shape as stairs_left_recs.
stairs_right_recs:
	defb 00ch, 002h, 090h
	defb 00eh, 002h, 08fh
	defb 010h, 002h, 08dh, 0ffh
; B = pos_y clamped to 11h..BFh
clamp_pos_y:
	ld b,a
	cp 011h
	jr nc,clamp_pos_y_max
	ld b,012h
	ret
clamp_pos_y_max:
	cp 0c0h
	ret c
	ld b,0bfh
	ret
; B = pos_x clamped to 09h..B7h
clamp_pos_x:
	ld b,a
	cp 009h
	jr nc,clamp_pos_x_max
	ld b,009h
	ret
clamp_pos_x_max:
	cp 0b8h
	ret c
	ld b,0b7h
	ret
; 823Ch.. Page bank 38 and store the A713h byte for this pager at tile_set_shift.
; gfx_id 2 returns with A = 5Dh.
tile_shift_load:
	call page_a000_38
	ld a,(pager_index)
	ld hl,bank_38.zone_tile_shifts
	call lookup_byte
	ld (tile_set_shift),a
	call page_123
	ld a,(gfx_id)
	cp 002h
	ret nz
	ld a,05dh
	ret
; 8257h.. edge_id 1 stores 1 at cell0. edge_id 2 walks cell_fix: the first
; byte is compared with C, and a match copies the next byte to cell0.
; FFh ends the list. Any other edge_id returns.
fix_cell:
	ld a,(edge_id)
	dec a
	jr z,fix_cell_up
	cp 002h
	ret nc
	ld hl,cell_fix
	ld de,cell0
fix_cell_loop:
	ld a,(hl)
	ld b,a
	inc b
	ret z
	inc hl
	cp c
	jr z,fix_cell_set
	inc hl
	jr fix_cell_loop
fix_cell_set:
	ldi
	ret
fix_cell_up:
	ld hl,cell0
	ld (hl),001h
	ret
; 827Ah. Pairs of C and the byte stored at cell0. FFh ends the list.
cell_fix:
	defb 001h, 005h, 007h, 005h, 009h, 009h, 0ffh
; 8281h. Save the bank at A000h, page bank 06, call bank_06.panel_copy, and page the
; saved bank back.
panel_copy_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.panel_copy
panel_copy_back:
	pop af
	push af
	jp page_a000
; 8290h.. Save the bank at A000h, page bank 06, call bank_06.stair_sign_draw, and page the
; saved bank back.
stair_sign_draw_far:
	ld a,(bank_a000)
	push af
	call page_a000_06
	call bank_06.stair_sign_draw
	jr panel_copy_back
; 829Ch. Clears the page in vram_page. Nothing calls it (docs/UNUSED.md).
clear_this_page:
	ld a,(vram_page)
	jp play_area_clear_a
; 82A2h. The picture at the start of a game and between the zones: the fox comes up in
; pieces, and METAL GEAR 2 SOLID SNAKE is under it.
start_picture_draw:
	call start_emblem_load
	call start_colors
	call start_emblem_draw
	call start_letters_load
	call page_a000_38
	call start_words_draw
	call page_123
	jp glyphs_y40
; 82BAh. The fox: a first part at once, then cell by cell, with a wait after each.
start_emblem_draw:
	call page_a000_38
	ld hl,bank_38.start_emblem_grid
	ld de,03030h
	ld bc,00a0ch
	call grid_lmmm3_page_40
	ld b,0ffh
	call delay_b_squared
	ld hl,bank_38.start_emblem_cells
start_emblem_loop:
	ld a,(hl)
	cp 0ffh
	jp z,page_123
	ld c,(hl)
	inc hl
	ld b,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	inc hl
	ld a,(hl)
	inc hl
	push af
	push hl
	ld l,c
	ld h,b
	ld bc,00808h
	call copy_pick
	pop hl
	pop bc
	call delay_b_squared
	jr start_emblem_loop
; 82F2h. B counts the outer loop, and each pass counts B down again.
delay_b_squared:
	push bc
delay_b_squared_in:
	push bc
	pop bc
	djnz delay_b_squared_in
	pop bc
	djnz delay_b_squared
	ret
; 82FBh. HL is the source and DE is the destination. Size is 8 by 8.
copy_pick:
	ld a,l
	cp 050h
	jr nz,copy_lmmm
	ld a,h
	cp 0e8h
	jr z,copy_hmmm
	cp 0f0h
	jr z,copy_hmmm
copy_lmmm:
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp lmmm
copy_hmmm:
	ld a,(vram_page)
	rlca
	rlca
	or 003h
	jp hmmm
; 831Fh. Page bank 38 is already mapped by the caller. Draw three grids
; from A000h, A008h, and A00Ah, then 0Ah records of source, destination,
; and an 8 by 8 LMMM.
start_words_draw:
	ld hl,bank_38.start_words_a
	ld de,068a8h
	ld bc,00204h
	call grid_lmmm3_page_40
	ld hl,bank_38.start_words_b
	ld de,084a8h
	ld bc,00201h
	call grid_lmmm3_page_40
	ld hl,bank_38.start_words_c
	ld de,090a8h
	ld bc,00205h
	call grid_lmmm3_page_40
	ld hl,bank_38.start_words_cells
	ld b,00ah
start_words_loop:
	push bc
	push hl
	ld d,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld a,(hl)
	inc hl
	ld l,(hl)
	ld h,a
	ld bc,00808h
	ld a,(vram_page)
	and 003h
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	call lmmm
	pop hl
	ld de,00004h
	add hl,de
	pop bc
	djnz start_words_loop
	ret
; 836Ch.. Page bank 38 and apply both indexes. gfx_id 2 stores 1 at lim0.
both_idx:
	call page_a000_38
	ld de,idx0
	call apply_idx
	ld de,idx1
	call apply_idx
	call page_123
	ld a,(gfx_id)
	cp 002h
	ret nz
	ld a,001h
	ld (lim0),a
	ret
; DE points at an index. Store the byte at zone_tile_limits + pager_index*8 + (DE) to DE+2.
apply_idx:
	ld a,(pager_index)
	add a,a
	add a,a
	add a,a
	ld hl,bank_38.zone_tile_limits
	call add_hl_a
	ld a,(de)
	call add_hl_a
	inc e
	inc e
	ld a,(hl)
	ld (de),a
	ret
; 839Fh.. beret_trail below 2, pager 7, cell0 of 1 through 3, and cell1 of 5 or 6
; stores 1 at radar_jam_room. Otherwise it stores 0.
mark_radar_jam:
	ld c,000h
	ld a,(beret_trail)
	cp 002h
	jr nc,radar_jam_store
	ld a,(pager_index)
	cp zone_zanzibar_rear
	jr nz,radar_jam_store
	ld a,(cell0)
	dec a
	cp 003h
	jr nc,radar_jam_store
	ld a,(cell1)
	sub 005h
	cp 002h
	jr nc,radar_jam_store
	inc c
radar_jam_store:
	ld a,c
	ld (radar_jam_room),a
	ret
; 83C6h. sauna_man_room is 1 on Zanzibar 4F screen 9, the sauna, else 0.
mark_sauna_room:
	ld b,000h
	ld a,(pager_index)
	cp zone_zanzibar_4f
	jr nz,mark_sauna_store
	ld a,(screen_id)
	cp 009h
	jr nz,mark_sauna_store
	inc b
mark_sauna_store:
	ld a,b
	ld (sauna_man_room),a
	ret
; 83DCh. car_phase set returns. Pager 1 through 6, cell1 of 7, and cell0 of 3
; copy two tiles from the word pair_ids[pager-1]. L goes to (88h, 58h) and
; H goes to (88h, 60h). That pair is the map elevator door.
pair_tiles:
	ld a,(car_phase)
	and a
	ret nz
	ld a,(pager_index)
	dec a
	ld d,a
	cp 006h
	ret nc
	ld bc,(cell0)
	ld a,b
	cp 007h
	ret nz
	ld a,c
	cp 003h
	ret nz
	ld a,d
	ld hl,pair_ids
	call lookup_word
	ld de,05888h
	ld a,l
	call lmmm8_other
	ld d,060h
	ld a,h
	jp lmmm8_other
; 8409h. Six tile-id pairs, one per pager 1 through 6.
pair_ids:
	defw 09597h, 09598h, 09599h, 0959ah, 09796h, 09896h
; 8415h. A is compared with 8 after 60h bytes at shots are cleared. A of 8
; jumps to snd_stop_loop.
clear_shots:
	ld a,(shots)
	ld hl,shots
	ld bc,0005fh
	call fill_byte
	cp 008h
	ret nz
	jp snd_stop_loop
; 8427h. The words of the title, METAL GEAR 2, to page 1, with their palette.
title_picture_load:
	xor a
	ld (vram_page),a
	ld (title_anim_step),a
	call page0_blank_on
	ld bc,00007h
	call set_vreg
	call page_a000_2f
	ld de,bank_2e_2f.color_sets_title
	ld hl,bank_2e_2f.tile_list_title
	call draw_00
	ld a,055h
	ld (tile_set_shift),a
	ld hl,00100h
	ld (idx0),hl
	ld d,h
	call clear_page
	ld d,l
	ld e,l
	ld hl,bank_2e_2f.title_cells
	ld bc,00a1bh
	call blit_rows
	call menu_colors
	call page_a000_38
	ld hl,bank_38.colors_title
	call set_colors
	call page_123
	jp intro_letters_load
; 846Fh. Set colors and return through banks 1-3 and bank 0A.
map_colors_set_0a:
	call map_colors_set
	jp after_123_a000_0a
; 8475h. The palette of the place: inside a truck, of the room, or of the screen. The
; Zanzibar exterior has two more for the way up to the building. Rooms 18h and 39h have
; another on screen 1.
map_colors_set:
	call menu_colors
	ld a,(in_truck)
	or a
	jp nz,truck_colors
	call page_a000_38
	ld a,(gfx_id)
	and a
	jr nz,colors_gfx
	ld hl,screen_colors
	ld a,(screen_id)
	ld d,a
	call add_hl_a
	ld b,(hl)
	ld a,(pager_index)
	ld c,a
	ld hl,bank_38.zone_palettes
	call lookup_word
	ld a,b
	call lookup_word
	ld a,c
	and a
	jr nz,colors_set
	ld a,d
	cp 00ah
scr_0a:
	jr nc,colors_set
	ld a,(exterior_colors)
	and a
	jr z,colors_set
	ld hl,bank_38.colors_exterior_1
	dec a
	jr z,colors_set
	ld hl,bank_38.colors_exterior_2
colors_set:
	call set_colors
	call page_123
	ld a,(opening_colors)
	or a
	ret z
	jp opening_colors_black
colors_gfx:
	ld a,(gfx_id)
	ld hl,bank_38.room_palettes
	call lookup_word
	call set_colors
	ld a,(screen_id)
	dec a
	jp nz,page_123
	ld a,(gfx_id)
	cp 018h
	jr z,map_colors_room_18
	cp 039h
	jp nz,page_123
	ld hl,bank_38.colors_room_01
	jr colors_go
map_colors_room_18:
	ld hl,bank_38.colors_room_18_dark
colors_go:
	call set_colors
	jp page_123
; 84F4h. Set the colors at B98Ah and page bank 08.
truck_colors_08:
	call truck_colors
	jp page_a000_08
; 84FAh. The palette of the inside of a truck.
truck_colors:
	ld hl,bank_38.colors_truck
colors_hl:
	call page_a000_38
	jr colors_go
; 8502h. The base palette: the frame and the items. The save menu and the continue menu
; have only this one.
menu_colors:
	ld hl,bank_38.colors_menu
	jr colors_hl
; 8507h. The palette for the faces (B914h).
face_colors:
	ld hl,bank_38.colors_faces
	jr colors_hl
; 850Ch. The palette of the picture at the start.
start_colors:
	ld hl,bank_38.colors_start
	jr colors_hl
; 8511h. The palette of the slide under the Tower.
slide_colors:
	ld hl,bank_38.colors_slide
	jr colors_hl
; 8516h. The gas room flashes red: A 0 and 2 the dark red, 1 the bright one.
gas_colors_set:
	ld hl,gas_colors
	call lookup_word
	jr colors_hl
; 851Eh. Three color-list addresses.
gas_colors:
	defw bank_38.colors_red, bank_38.colors_red_bright, bank_38.colors_red
; 8524h. The palette of the inside of an elevator.
elevator_colors:
	ld hl,bank_38.colors_elevator
	jr colors_07
; 8529h. Everything in red: the elevator as it comes to rest after the dark (steps 12h
; and 13h of car_run).
elevator_red_colors:
	ld hl,bank_38.colors_red
; 852Ch. Page bank 38, set the colors at HL, and return through bank 07.
colors_07:
	call page_a000_38
	call set_colors
	jp after_123_a000_07
; 8535h. The bridge behind the Tower with its middle gone.
bridge_draw_broken:
	call bridge_broken_cells
	call grid_hmmm2_page_40
	call bridge_cells_put
	jp after_123_a000_09
; 8541h. Set that grid's HL, DE, and BC, then jump to row_copy.
bridge_cells_put:
	call bridge_broken_cells
	jp row_copy
; 8547h. Draw it with the other-page copy and page bank 09.
bridge_draw_broken_other_09:
	call bridge_draw_broken_other
	jp page_a000_09
; 854Dh. Draw it on the other page, then the row_copy path, and return
; through banks 1-3.
bridge_draw_broken_other:
	call bridge_broken_cells
	call grid_hmmm2_other_40
	call bridge_cells_put
	jp page_123
; 8559h. Page bank 38. HL is AE3Bh, DE is (60h, 40h), and BC is 6 by 5.
bridge_broken_cells:
	call page_a000_38
	ld hl,bank_38.bridge_broken_grid
	ld de,06040h
	ld bc,00605h
	ret
; 8566h. Draw the 5 by 0Ch grid at AE59h onto (48h, 0) and return through
; bank 09.
blast_dark_draw:
	call page_a000_38
	ld hl,bank_38.blast_dark_grid
	ld de,04800h
	ld bc,0050ch
	call grid_lmmm2_other_c0
	jp after_123_a000_09
; 8578h. The tiles of the inside of an elevator.
elevator_tiles_load:
	call page_a000_25
	ld de,bank_23_24_25.color_sets_elevator
	ld hl,bank_23_24_25.tile_list_elevator
	call draw_60
	jp after_123_a000_07
; 8587h. Unpack B34Ah to E200h and return through banks 1-3.
smoke_sprites_load_123:
	call smoke_sprites_load
	jp page_123
; 858Dh. Unpack B34Ah to E200h and return through bank 09.
smoke_sprites_load_09:
	call smoke_sprites_load
	jp after_123_a000_09
; 8593h. The sprites of the smoke of a cigarette.
smoke_sprites_load:
	call page_a000_25
	ld de,bank_23_24_25.sprites_smoke
	ld hl,0e200h
	jr weapon_store_unpack
; 859Eh. Unpack two headers and page bank 09.
shot_sprites_load_09:
	call shot_sprites_load
	jp page_a000_09
; 85A4h. Unpack two headers and return through bank 09.
shot_sprites_load_09_b:
	call shot_sprites_load
	jp after_123_a000_09
; 85AAh. Unpack two headers and return through bank 0A.
shot_sprites_load_0a:
	call shot_sprites_load
	jp after_123_a000_0a
; 85B0h. The sprites of a bullet, of the sight, and of an explosion.
shot_sprites_load:
	ld de,bank_23_24_25.sprites_shot_sight
	call unpack_hdr_25
	ld de,bank_23_24_25.sprites_explosion
; 85B9h. Page bank 25, unpack the header at DE, and return through banks 1-3.
unpack_hdr_25:
	call page_a000_25
	call unpack_vram_hdr
	jp page_123
; 85C2h. The words PLAYER and ENEMY over the two life bars of a boss fight, as sprites.
bar_names_load:
	ld de,bank_23_24_25.sprites_bar_names
	jr unpack_hdr_25
; 85C7h. The sprites of a grenade, also for the gas grenade.
grenade_sprites_load:
	ld de,bank_23_24_25.sprites_grenade
weapon_sprites_load:
	call page_a000_25
	call unpack_vram_hdr
	jp after_123_a000_0a
; 85D3h. The sprites of a plastic explosive.
plastic_sprites_load:
	ld de,bank_23_24_25.sprites_plastic
	jr weapon_sprites_load
; 85D8h. The sprites of a mine.
mine_sprites_load:
	ld de,bank_23_24_25.sprites_mine
	jr weapon_sprites_load
; 85DDh. The sprites of the Stinger's missile: far off, near, and turned.
stinger_sprites_load:
	call page_a000_25
	ld de,bank_23_24_25.sprites_stinger
	jr weapon_store_load
; 85E5h. The sprites of the remote missile, in four directions.
remote_sprites_load:
	call page_a000_25
	ld de,bank_23_24_25.sprites_remote
weapon_store_load:
	ld hl,0e000h
weapon_store_unpack:
	ld a,001h
	call unpack_vram
	jp after_123_a000_0a
; 85F6h. The sprites of the mouse, two for each direction.
mouse_sprites_load:
	call page_a000_25
	ld de,bank_23_24_25.sprites_mouse
	jr weapon_store_load
; 85FEh.. Unpack the header at B2D5h, then reverse four bytes from F800h
; to F890h, and return through bank 0A.
loose_snake_sprites_load:
	call page_a000_25
	ld de,bank_23_24_25.sprites_loose_snake
	call unpack_vram_hdr
	call after_123_a000_0a
	ld hl,0f800h
	ld de,0f890h
	ld c,004h
	jp vram_rev
; 8615h.. Unpack the pager-12 room and return through bank 0A.
lighter_sprites_load:
	call big_boss_flame_load
	jp after_123_a000_0a
; 861Bh.. story_has_lighter clear returns. Otherwise unpack the pager-12 room.
door_bit:
	ld a,(story_flags+(story_has_lighter>>3))
	bit 7-(story_has_lighter&7),a
	ret z
; 8621h. The flame of the lighter and that of the lighter with the spray, only in the
; fight with Big Boss (prison B3, screens below 0Ch).
big_boss_flame_load:
	ld a,(pager_index)
	cp zone_prison_b3
	ret nz
	ld a,(screen_id)
	cp 00ch
	ret nc
	call page_a000_2f
	ld de,bank_2e_2f.sprites_lighter_flame
	call unpack_vram_hdr
	ld de,bank_2e_2f.sprites_spray_flame
	call unpack_vram_hdr
	push ix
	ld ix,bank_2e_2f.spray_flame_mirrors
	call sprite_copies_make
	pop ix
	jp page_123
; 864Ah. The sprites of Holly walking.
holly_sprites_load:
	call page_a000_25
	ld de,bank_23_24_25.sprites_holly
	call unpack_vram_hdr
	jp after_123_a000_09
; 8656h. The speed of a shot at Snake, a little off (spread).
aim_loose:
	ld b,000h
; 8658h. The same with B from the caller.
aim_as:
	push af
	ld a,b
	ld (aim_exact),a
	pop af
	call page_a000_08
	call spread
	jp page_123
; 8667h. Aims with an error. The angle from aim_angle, moved a little at random unless
; aim_exact is set, times A (aim_speed): the Y step goes to HL and the X step to DE.
; The two come from sine_quarter, read from its two ends.
spread:
	ld (aim_speed),a
	call aim_angle
	ld a,(aim_slope_byte)
	ld e,a
	ld a,(aim_exact)
	and a
	jr nz,spread_steps
	ld a,r
	ld b,a
	and 007h
	bit 6,b
	jr z,spread_more
	ld b,a
	ld a,c
	sub b
	jr nc,spread_less
	xor a
spread_less:
	ld e,a
	jr spread_steps
spread_more:
	add a,e
	cp 03fh
	jr c,spread_more_set
	ld a,03fh
spread_more_set:
	ld e,a
spread_steps:
	ld d,000h
	ld a,e
	sub 03fh
	neg
	ld hl,bank_08.sine_quarter
	push hl
	add hl,de
	ld c,(hl)
	pop hl
	ld e,a
	add hl,de
	ld a,(hl)
	ld (aim_curve_x),a
	ld e,c
	call mul8
	ld a,(aim_dy_neg)
	and a
	call nz,negate_de
	push de
	ld a,(aim_curve_x)
	ld e,a
	call mul8
	ld a,(aim_dx_neg)
	and a
	call nz,negate_de
	ld h,d
	ld l,e
	pop de
	ret
; 86C3h. H,L is one position and D,E the other. The top nibble of |dy| and
; |dx|>>4 index aim_slope (BE7Dh, bank 08 at A000h). The signed result is
; aim_ang: 0 right, 40h down, 80h left, C0h up. aim_dy_neg is the Y sign and
; aim_dx_neg the X sign. aim_slope_byte keeps the unsigned table byte.
aim_angle:
	ld a,h
	push af
	ld a,l
	ld hl,aim_dy_neg
	ld (hl),000h
	sub e
	jr nc,aim_angle_dx
	neg
	inc (hl)
aim_angle_dx:
	inc hl
	ld (hl),000h
	and 0f0h
	ld e,a
	pop af
	sub d
	jr nc,aim_angle_slope
	neg
	inc (hl)
aim_angle_slope:
	ld d,a
	ld a,d
	rra
	rra
	rra
	rra
	and 00fh
	add a,e
	ld hl,bank_08.aim_slope
	call lookup_byte
	ld (aim_slope_byte),a
	ld c,a
	ld hl,(aim_dy_neg)
	ld a,h
	ld b,000h
	and a
	jr z,aim_angle_side
	ld b,080h
aim_angle_side:
	cp l
	ld a,c
	jr z,aim_angle_sum
	neg
aim_angle_sum:
	add a,b
	ld (aim_ang),a
	ret
; 8707h. E is multiplied by the byte at aim_speed, then by 8. DE is that product.
mul8:
	ld a,(aim_speed)
	ld h,a
	call mul_b
	xor a
	add hl,hl
	adc a,a
	add hl,hl
	adc a,a
	add hl,hl
	adc a,a
	ld l,h
	ld h,a
	ex de,hl
	ret
; 8719h. H times E, in eight shifts. HL is the product. D is cleared.
mul_b:
	ld b,008h
	ld l,000h
	ld d,l
mul_b_loop:
	add hl,hl
	jr nc,mul_b_next
	add hl,de
mul_b_next:
	djnz mul_b_loop
	ret
; 8725h. Page bank 08, scale A, and return through banks 1-3.
scale_08:
	call page_a000_08
	call scale_de
	jp page_123
; 872Eh. A step of length B in direction A, 0 to 17h, 15 degrees each. A of 18h and
; more goes round. HL and DE are B times the two words of cos_24.
scale_de:
	cp 018h
	jr c,scale_de_cos
	sub 018h
scale_de_cos:
	push af
	ld de,bank_08.cos_24
	call lookup_word_de
	ld hl,00000h
	push bc
scale_de_cos_loop:
	add hl,de
	djnz scale_de_cos_loop
	pop bc
	pop af
	push hl
	ld de,bank_08.cos_24_quarter
	call lookup_word_de
	ld hl,00000h
scale_de_sin_loop:
	add hl,de
	djnz scale_de_sin_loop
	ex de,hl
	pop hl
	ret
; 8754h. Page bank 06, call bank_06.menu_allowed, and return through banks 1-3.
menu_allowed_far:
	call page_a000_06
	call bank_06.menu_allowed
	jp page_123
; 875Dh. Store 1Eh at spawn_delay and zero 600h bytes at CE00h.
actors_reset:
	ld a,01eh
	ld (spawn_delay),a
	ld hl,actors
	ld bc,005ffh
	jp fill_byte
; 876Bh. Page bank 38, walk the beam header at HL, and return through
; bank 0E.
beam_load_0e:
	call page_a000_38
	call beam_load
back_0e:
	call page_123
	jp page_a000_0e
; 8777h. Page bank 38, fill the beam slots from pattern A, and return
; through bank 0E.
beam_fill_0e:
	call page_a000_38
	call beam_fill
	jr back_0e
; 877Fh. gfx_id 0 requires the header's first byte to match screen_id,
; and a miss skips 6 bytes. A hit stores 0 at beam_pat, 1 at beam_on,
; copies the four pattern ids to beam_pats, and stores the reload at
; beam_timer. Then beam_fill runs with A holding the first pattern id.
beam_load:
	ld a,(hl)
	cp 0ffh
	ret z
	ld a,(gfx_id)
	or a
	jr nz,beam_load_take
	ld a,(screen_id)
	cp (hl)
	jr z,beam_load_take
	ld de,00006h
	add hl,de
	jr beam_load
beam_load_take:
	xor a
	ld (beam_pat),a
	inc a
	ld (beam_on),a
	inc hl
	push hl
	ld de,beam_pats
	ld bc,00004h
	ldir
	ld a,(hl)
	ld (beam_timer),a
	pop hl
	ld a,(hl)
; 87ADh. beam_lists[A] is a list of indexes into beam_recs. Each index
; fills one beam slot. FFh ends the list. slot runs 1, 2, ... and
; field_1 is 0.
beam_fill:
	ld hl,bank_38.beam_lists
	call lookup_word
	ld ix,beam_slots
	ld b,001h
beam_fill_next:
	ld a,(hl)
	cp 0ffh
	ret z
	ld de,bank_38.beam_recs
	add a,a
	add a,a
	call add_de_a
	ld a,(de)
	ld (ix+beam.y),a
	inc de
	ld a,(de)
	ld (ix+beam.x),a
	inc de
	ld a,(de)
	ld (ix+beam.len_y),a
	inc de
	ld a,(de)
	ld (ix+beam.len_x),a
	ld a,b
	ld (ix+beam.slot),a
	xor a
	ld (ix+beam.field_1),a
	inc hl
	inc b
	ld de,00008h
	add ix,de
	jr beam_fill_next
; 87E9h.. Page bank 38, return the byte at A67Eh + A, and return through
; banks 1-3.
item_stock_count:
	call page_a000_38
	ld hl,bank_38.item_stock_counts
	call lookup_byte
	jr pin_icon_back
; 87F4h. Where the picture of pickup A is on page 3. The frozen rations of the freezer
; (room 11h) have their own.
pin_icon_place:
	call page_a000_38
	ld l,a
	ld a,(gfx_id)
	cp 011h
	ld a,l
	jr nz,pin_icon_get
	cp 02dh
	jr c,pin_icon_get
	cp 030h
	jr nc,pin_icon_get
	ld a,031h
pin_icon_get:
	ld hl,bank_38.icon_places
	call lookup_word
pin_icon_back:
	jp page_123
; 8813h. A is the byte at menu_id. Return the word at A6AFh + 2*(A-1)
; through bank 0A.
weapon_icon_word:
	ld a,(menu_id)
	ld hl,bank_38.icon_places
	jr icon_place_1
; 881Bh. A is the byte at menu_id. A clear frozen latch uses the list at A6CBh.
; A frozen ration uses icon 24h, the (90h, A0h) tile. Then the same bank-0A return.
equip_icon_word:
	ld a,(menu_id)
	ld hl,frozen
	bit 0,(hl)
	ld hl,bank_38.icon_places+28
	jr z,icon_place_1
	cp equip_ration1
	jr c,icon_place_1
	cp equip_empty35
	jr nc,icon_place_1
	ld a,024h
; 8832h. Page bank 38. A is the index, base 1. Return that word through bank 0A.
icon_place_1:
	call page_a000_38
	dec a
	call lookup_word
	jp after_123_a000_0a
; 883Ch. Page bank 06. The word at BDD2h + 2*A is a list. rank selects
; its word, the carry cap for that slot. Return through banks 1-3.
item_cap:
	call page_a000_06
	ld hl,bank_06.item_caps
	call lookup_word
	jr rank_word_go
; 8847h. Page bank 06. rank selects a word from the list at HL.
; Return through banks 1-3. The ration path passes cap_ration.
rank_word:
	call page_a000_06
rank_word_go:
	ld a,(rank)
	call lookup_word
	jr shot_place_back
; 8852h. Puts the shot at the mouth of the gun, and returns through banks 1-3.
place_muzzle:
	ld hl,bank_06.muzzle_off
; 8855h. Puts a new shot in front of Snake, by his direction.
shot_place:
	call page_a000_06
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(pos_y)
	ld b,a
	ld a,(pose_dy)
	add a,b
	add a,(hl)
	ld (ix+actor.pos_y),a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	ld (ix+actor.pos_x),a
	xor a
	ld (ix+actor.pos_y_frac),a
	ld (ix+actor.pos_x_frac),a
shot_place_back:
	jp page_123
; 887Eh. A is dir. Copy four bytes and return through banks 1-3.
copy4_dir:
	ld a,(dir)
; 8881h. The speed of a shot for the direction in A, from the list at HL.
shot_speed_set:
	call page_a000_06
	dec a
	add a,a
	add a,a
	call add_hl_a
	call shot_speed_ptr
	ld bc,00004h
	ldir
	jr shot_place_back
; 8894h. Page bank 06, call bank_06.truck_doors_load, and return through banks 1-3.
truck_doors_load_far:
	call page_a000_06
	call bank_06.truck_doors_load
	jp page_123
; 889Dh. in_truck set takes the return path. Otherwise walk eight 4-byte
; records at truck_doors. A set first byte calls truck_enter, and carry returns.
truck_doors_test:
	ld a,(in_truck)
	and a
	jp nz,truck_leave
	ld hl,truck_doors
	ld b,008h
truck_doors_test_loop:
	ld a,(hl)
	and a
	jr z,truck_doors_test_next
	push hl
	push bc
	call truck_enter
	pop bc
	pop hl
	ret c
truck_doors_test_next:
	ld a,004h
	call add_hl_a
	djnz truck_doors_test_loop
	ret
; 88BDh. The cardboard box returns. dir other than 1 (up) returns. The
; truck_doors record's second byte within 8 of pos_y and third within 16 of
; pos_x is a north-facing truck. The first byte is stored at in_truck,
; the outside pos_y minus 20h and pos_x are saved at radar_y and radar_x,
; the screen is rebuilt, then the player is placed at AEh, 60h and lim0
; becomes 12h. Zone 00 screen 03 did that from (7Fh, 50h). Screen 09
; did it from (9Fh, A0h): the record was 02h, 98h, A0h. It plays
; song 2Eh. Carry returns.
truck_enter:
	ld a,(equipped_item)
	cp equip_box
	ret z
	ld a,(dir)
	dec a
	ret nz
	ld b,(hl)
	inc l
	ld a,(pos_y)
	sub (hl)
	cp 008h
	ret nc
	inc l
	ld a,(pos_x)
	sub (hl)
	cp 010h
	ret nc
	ld a,b
	ld (in_truck),a
	push af
	call shots_clear
	call radar_draw
	call truck_inside_draw
	ld a,(pos_y)
	sub 020h
	ld (radar_y),a
	ld a,(pos_x)
	ld (radar_x),a
	ld a,0aeh
	ld (pos_y),a
	ld a,060h
	ld (pos_x),a
	call tick_followers
	ld a,012h
	ld (lim0),a
	call panel_copy_far
	call hide_sprites
	call truck_colors
	call flip_page
	call radar_finish
	call truck_guards_load_far
	pop af
	call page_a000_0a
	call bank_0a.room_conditions_set
	call page_123
	call pins_near
	scf
	ret
; in_truck already set. stopped set returns. dir other than 2 (down) returns.
; pos_y within 8 of B0h and pos_x within 50h of 38h is the way back out
; of the truck truck_enter entered: in_truck is cleared and that truck_doors
; record's position is restored, then the screen is rebuilt.
truck_leave:
	ld a,(stopped)
	and a
	ret nz
	ld a,(dir)
	dec a
	dec a
	ret nz
	ld a,(pos_y)
	sub 0b0h
	cp 008h
	ret nc
	ld a,(pos_x)
	sub 038h
	cp 050h
	ret nc
	ld hl,in_truck
	ld a,(hl)
	ld (hl),000h
	ld hl,truck_doors
	ld b,008h
truck_leave_find:
	cp (hl)
	jr z,truck_leave_at
	inc hl
	inc hl
	inc hl
	inc hl
	djnz truck_leave_find
truck_leave_at:
	inc l
	ld a,(hl)
	add a,008h
	ld (pos_y),a
	ld d,a
	inc l
	ld a,(hl)
	add a,00ch
	ld (pos_x),a
	ld e,a
	ld a,(guards_here)
	ld (truck_guards_left),a
	ld (truck_exit_pos),de
	call shots_clear
	ld c,002h
	call laid_forget_far
	call zone_tiles_restore_go
	call hide_sprites
	jp new_screen_door
; 8982h. Store 0 at gas_cloud_on. Zero 40h bytes at explosions and 60h at shots.
shots_clear:
	xor a
	ld (gas_cloud_on),a
	ld hl,explosions
	ld bc,0003fh
	call fill_byte
	ld hl,shots
	ld bc,0005fh
	jp fill_byte
; 8998h. Waits a little in every frame of the fights on prison B3, whose frame is short.
; Not while Metal Gear scrolls in.
live_frame_b3_delay:
	ld a,(b3_arrival)
	and a
	ret nz
	ld bc,00200h
live_frame_b3_wait:
	push ix
	pop ix
	dec bc
	ld a,b
	or c
	jr nz,live_frame_b3_wait
	ret
; 89AAh. While a box, a child, a door or busy holds the game, Snake stands on both feet.
snake_stand_still:
	ld a,(box_on)
	and a
	jr nz,snake_stand_still_yes
	ld a,(touch_talk_step)
	and a
	jr nz,snake_stand_still_yes
	ld a,(door_moving)
	and a
	jr nz,snake_stand_still_yes
	ld a,(busy)
	and a
	ret z
snake_stand_still_yes:
	ld a,001h
	ld (step_frame),a
	ret
; 89C7h. Clear tape_on, anthem_hold, and anthem_phase. Was clear_caf.
clear_anthem:
	xor a
	ld (tape_on),a
	ld (anthem_hold),a
	ld (anthem_phase),a
	ret
; 89D2h. Clear anthem_done and go on with song_restore.
clear_anthem_done:
	ld hl,anthem_done
	ld (hl),000h
	jr song_restore
; 89D9h. Once a frame. Starts the song that is due once the wait is over. Ends the
; anthem, and after the tenth play the tape is gone. When the short song of an alert is
; over, the long one follows.
songs_tick:
	ld a,(anthem_phase)
	and a
	jr nz,alert_sting_test
	ld a,(anthem_hold)
	and a
	jr z,alert_sting_test
	ld a,(anthem_run)
	and a
	call z,clear_anthem
alert_sting_test:
	ld hl,alert_sting_over
	ld a,(hl)
	dec a
	jp z,alert_sting_ended
anthem_done_test:
	ld hl,anthem_done
	ld a,(hl)
	dec a
	jr nz,song_wait_test
	ld (hl),a
	ld a,(tape_uses)
	cp 00ah
	jr nz,song_restore
	ld hl,00000h
	ld (rec_tape),hl
	ld hl,0d8a4h
	call hud_slot_blank
	call sfx_switch
; The song that belongs here now: that of the alert, or that of the place, or the
; duct's.
song_restore:
	call clear_anthem
	ld a,(phase)
	cp phase_alert
	jp nc,alert_song
	dec a
	jp z,raise_alert_123
	call area_song_find
	ld a,(in_duct)
	and a
	jr z,song_restore_put
	ld hl,bgm_duct
song_restore_put:
	ld (song_due),hl
	jr song_due_start
song_wait_test:
	ld de,song_wait
	ld a,(de)
	and a
	ret nz
	inc de
	inc de
	ld a,(de)
	and a
	ret z
song_due_start:
	ld hl,(song_due)
	ld de,00000h
	ld (song_due),de
	ld de,sfx_duct_beat
	call DCOMPR
	jr nz,song_start
	ld de,bgm_duct
	ld (song_due),de
	ld a,0b4h
	ld (song_wait),a
song_start:
	ld a,(car_phase)
	and a
	jr nz,song_start_opening
	ld a,(in_duct)
	and a
	jr nz,song_start_opening
	ld a,(gfx_id)
	cp 02ah
	call nz,snd_stop_sfx
song_start_opening:
	push hl
	ld hl,opening_on
	ld a,(hl)
	and a
	jr z,song_start_go
	ld (hl),000h
song_start_go:
	pop hl
	jp (hl)
alert_sting_ended:
	xor a
	ld (hl),a
	ld a,(beret_trail)
chase_theme_test:
	dec a
	jr z,alert_song_start
	ld a,(phase)
	cp phase_alert
	jp c,anthem_done_test
alert_song_start:
	ld hl,00000h
	ld (song_due),hl
	call clear_anthem
	ld a,(beret_trail)
	dec a
	jr z,alert_song_beret
; 8A9Ah. The song of an alert: one when nobody can be called (no_hunters_here), one in
; the prison zones, and one for everywhere else.
alert_song:
	call no_hunters_here_123
	jp c,bgm_alert_no_backup
	ld a,(pager_index)
	ld hl,bgm_alert
	cp zone_prison_escape
	jr c,song_start
	ld hl,bgm_alert_prison
	jr song_start
; A guard has seen Snake beside the green beret. The trail is lost.
alert_song_beret:
	xor a
	ld (beret_trail),a
	ld a,(radar_jam_room)
	and a
	jr z,alert_song
	ld hl,bgm_zanzibar_3f_4f
	jr song_start
; Page bank 0A at A000h, call bank_0a.laser_fence_save_now, and return through banks 1-3.
call_laser_fence_save_now:
	call page_a000_0a
	call bank_0a.laser_fence_save_now
	jr ret_123a
; Page bank 07 at bank_07.car_state_clear, call bank_07.car_state_clear, and return through banks 1-3.
car_state_clear_far:
	call page_a000_07
	call bank_07.car_state_clear
ret_123a:
	jp page_123
; Page bank 07 at A000h, call bank_07.car_run, and return through banks 1-3.
car_run_far:
	call page_a000_07
	call bank_07.car_run
	jr ret_123
; Page bank 07 at A000h, call bank_07.cars_load, and return through banks 1-3.
cars_load_far:
	call page_a000_07
	call bank_07.cars_load
	jr ret_123
; Page bank 07 at A000h, call bank_07.cars_walk, and return through banks 1-3.
cars_walk_far:
	call page_a000_07
	call bank_07.cars_walk
	jr ret_123
; Page bank 07 at A000h, call water_current_find_far, and return through banks 1-3.
water_current_find_far_b:
	call page_a000_07
	call water_current_find_far
	jr ret_123
; pickup_acts entry 0. Page bank 0A at A000h, call bank_0a.snake_egg_start, and return through banks 1-3.
snake_egg_start_far:
	call page_a000_0a
	call bank_0a.snake_egg_start
	jr ret_123
; Page bank 0A at A000h, call bank_0a.loose_snake_start, and return through banks 1-3.
loose_snake_start_far:
	call page_a000_0a
	call bank_0a.loose_snake_start
	jr ret_123
; Page bank 0B at A000h, call bank_0b.pusher_tick, and return through banks 1-3.
pusher_tick_far:
	call page_a000_0b
	call bank_0b.pusher_tick
	jr ret_123
; Page bank 0B at A000h, call bank_0b.pusher_init, and return through banks 1-3.
pusher_init_far:
	call page_a000_0b
	call bank_0b.pusher_init
	jr ret_123
; Page bank 09 at bank_09.glider_take_off, call bank_09.glider_take_off, and return through banks 1-3.
glider_take_off_far:
	call page_a000_09
	call bank_09.glider_take_off
	jr ret_123
; Page bank 09 at A000h, call bank_09.glider_fly, and return through banks 1-3.
glider_fly_far:
	call page_a000_09
	call bank_09.glider_fly
	jr ret_123
; Page bank 09 at A000h, call radio_open, and return through banks 1-3.
radio_open_far:
	call page_a000_09
	call bank_09.radio_open
	jr ret_123
; pickup_acts entry 1. Page bank 0B at A000h, call bank_0b.owl_egg_start, and return through banks 1-3.
owl_egg_start_far:
	call page_a000_0b
	call bank_0b.owl_egg_start
	jr ret_123
; Page bank 0B at A000h, call bank_0b.camo_mat_tick, and return through banks 1-3.
camo_mat_tick_far:
	call page_a000_0b
	call bank_0b.camo_mat_tick
	jr ret_123
; Page bank 0B at A000h, call bank_0b.shot_stinger, and return through banks 1-3.
shot_stinger_far:
	call page_a000_0b
	call bank_0b.shot_stinger
	jr ret_123
; Page bank 0B at A000h, call bank_0b.camo_mat_lift, and return through banks 1-3.
camo_mat_lift_far:
	call page_a000_0b
	call bank_0b.camo_mat_lift
	jr ret_123
; Page bank 09 at A000h, call bank_09.screen_people_load, and return through banks 1-3.
screen_people_load_far:
	call page_a000_09
	call bank_09.screen_people_load
ret_123:
	jp page_123
; Page bank 09 at A000h, call bank_09.follower_b_clear, and return through banks 1-3.
follower_b_clear_far:
	call page_a000_09
	call bank_09.follower_b_clear
	jr ret_123
; Page bank 09 at A000h, call bank_09.scene_triggers, and return through banks 1-3.
scene_triggers_far:
	call page_a000_09
	call bank_09.scene_triggers
	jr ret_123
; Page bank 0B at A000h, call bank_0b.flame_tick, and return through banks 1-3.
flame_tick_far:
	call page_a000_0b
	call bank_0b.flame_tick
	jr ret_123
; Page bank 0B at A000h, call bank_0b.snake_idle, and return through banks 1-3.
snake_idle_far:
	call page_a000_0b
	call bank_0b.snake_idle
	jr ret_123
; Page bank 0E at A000h, call bank_0e.beam_draw, and return through banks 1-3.
beam_draw_far:
	call page_a000_0e
	call bank_0e.beam_draw
	jr ret_123
; Page bank 0A at A000h, call bank_0a.item_flags, and return through banks 1-3.
item_flags_far:
	call page_a000_0a
	call bank_0a.item_flags
	jr ret_123
; Page bank 0B at A000h, call bank_0b.plastic_tick, and return through banks 1-3.
plastic_tick_far:
	call page_a000_0b
	call bank_0b.plastic_tick
	jr ret_123
; Page bank 0B at A000h, call bank_0b.mine_new_step, and return through banks 1-3.
mine_new_step_far:
	call page_a000_0b
	call bank_0b.mine_new_step
	jr ret_123
; act_enter. Page bank 0B at bank_0b.landing_run, call landing_run, and return through banks 1-3.
landing_run_far:
	call page_a000_0b
	call bank_0b.landing_run
	jr ret_123
; Page bank 0B at A000h, call bank_0b.hollow_wall_here, and return through banks 1-3.
hollow_wall_here_far:
	call page_a000_0b
	call bank_0b.hollow_wall_here
	jr ret_123
; Page bank 07 at A000h, call bank_07.draw_lift_signs, and return through banks 1-3.
draw_lift_signs_far:
	call page_a000_07
	call bank_07.draw_lift_signs
	jr ret_123
; Page banks 1-3, then bank 0B at A000h. Call bank_0b.tap_code_tick and return through banks 1-3.
tap_code_tick_far:
	call after_123_a000_0b
	call bank_0b.tap_code_tick
	jr ret_123
; Page banks 1-3, then bank 0B at A000h. Call bank_0b.step_blocked and return through banks 1-3.
step_blocked_far:
	call after_123_a000_0b
	call bank_0b.step_blocked
	jr ret_123
; Page bank 0A at A000h, call bank_0a.heal_auto, and return through banks 1-3.
call_heal_auto:
	call page_a000_0a
	call bank_0a.heal_auto
	jr ret_123
; Page bank 07 at A000h, call bank_07.box_hit, and return through banks 1-3.
box_hit_far:
	call page_a000_07
	call bank_07.box_hit
	jr ret_123
; Page banks 1-3, then bank 07 at A000h. Call bank_07.punch_hits_actors and return through banks 1-3.
punch_hits_actors_far:
	call after_123_a000_07
	call bank_07.punch_hits_actors
	jr ret_123b
; Page banks 1-3, then bank 07 at A000h. Call bank_07.punch_hits_bosses and return through banks 1-3.
punch_hits_bosses_far:
	call after_123_a000_07
	call bank_07.punch_hits_bosses
	jr ret_123b
; Page banks 1-3, then bank 07 at A000h. Call bank_07.snake_body_box and return through banks 1-3.
; Bit 0 of pin.coord_l clear takes this path.
snake_body_box_far:
	call after_123_a000_07
	call bank_07.snake_body_box
	jr ret_123b
; Page banks 1-3, then bank 07 at A000h. Call bank_07.snake_box and return through banks 1-3.
; Bit 0 of pin.coord_l set takes this path.
ply_box_far:
	call after_123_a000_07
	call bank_07.snake_box
	jr ret_123b
; Page bank 0B at A000h, call bank_0b.laid_forget, and return through banks 1-3.
laid_forget_far:
	call page_a000_0b
	call bank_0b.laid_forget
ret_123b:
	jp page_123
; Page bank 0A, call roadblock_hit (bank_0a.roadblock_hit) and the colour cycle at bank_0a.laser_fence_tick, and return through banks 1-3.
call_roadblock_hit:
	call page_a000_0a
	call bank_0a.roadblock_hit
	call bank_0a.laser_fence_tick
	jr ret_123b
; Page bank 06 at A000h, call bank_06.ground_tick, and return through banks 1-3.
ground_tick_far:
	call page_a000_06
	call bank_06.ground_tick
	jr ret_123b
; Page bank 09 at A000h, call bank_09.codec_slots_init, and return through banks 1-3.
codec_slots_init_far:
	call page_a000_09
	call bank_09.codec_slots_init
	jr ret_123b
; Page bank 06 at A000h, call bank_06.init_play, and return through banks 1-3.
init_play_far:
	call page_a000_06
	call bank_06.init_play
	jr ret_123b
; Page bank 06 at A000h, call bank_06.place_followers, and return through banks 1-3.
place_followers_far:
	call page_a000_06
	call bank_06.place_followers
	jr ret_123b
; Page bank 0A at A000h, call bank_0a.hud_equip_redraw, and return through banks 1-3.
call_hud_equip_redraw:
	call page_a000_0a
	call bank_0a.hud_equip_redraw
	jr ret_123b
; Call alert_song. That routine jumps away, so the return through banks 1-3 and bank 09 is not reached.
alert_song_09:
	call alert_song
	jr back_09a
; Call map_colors_set with banks 1-3 mapped, then page them again and return through bank 09.
colors_id_09:
	call page_123
	call map_colors_set
back_09a:
	jp after_123_a000_09
; Page bank 0A, call roadblock_hit (bank_0a.roadblock_hit) and the colour cycle at bank_0a.laser_fence_tick, and return through bank 09.
call_roadblock_hit_09:
	call page_a000_0a
	call bank_0a.roadblock_hit
	call bank_0a.laser_fence_tick
	jr ret_09
; Call actor_sprites_load and return through bank 09 at A000h.
actor_sprites_load_09b:
	call actor_sprites_load
	jr ret_09
; Call hud_slot_blank with banks 1-3 mapped, and return through bank 09.
hud_slot_blank_09:
	call page_123
	call hud_slot_blank
	jr ret_09
; Call draw_follower_b with banks 1-3 mapped, and return through bank 09.
draw_follower_b_09:
	call page_123
	call draw_follower_b
	jr ret_09
; Call draw_follower_a with banks 1-3 mapped, and return through bank 09.
draw_follower_a_09:
	call page_123
	call draw_follower_a
	jr ret_09
; Call draw_follower_c with banks 1-3 mapped, and return through bank 09.
draw_follower_c_09:
	call page_123
	call draw_follower_c
	jr ret_09
; Call shape_follower_c with banks 1-3 mapped, and return through bank 09.
strip_follower_c_09:
	call page_123
	call shape_follower_c
	jr ret_09
; Call draw_followers with banks 1-3 mapped, and return through bank 09.
draw_followers_09:
	call page_123
	call draw_followers
	jr ret_09
; Call tick_log with banks 1-3 mapped, and return through bank 09.
tick_log_09:
	call page_123
	call tick_log
	jr ret_09
; Call set_story with banks 1-3 mapped, and return through bank 09.
set_story_09:
	call page_123
	call set_story
	jr ret_09
; Call text_box_away with banks 1-3 mapped, and return through bank 09.
text_box_away_09:
	call page_123
	call text_box_away
	jr ret_09
; Call text_box_low with banks 1-3 mapped, and return through bank 09.
text_box_low_09:
	call page_123
	call text_box_low
	jr ret_09
; Call text_box_top with banks 1-3 mapped, and return through bank 09.
text_box_top_09:
	call page_123
	call text_box_top
	jr ret_09
; Call text_box_mid with banks 1-3 mapped, and return through bank 09.
text_box_mid_09:
	call page_123
	call text_box_mid
	jr ret_09
; Call text_box_at_l with banks 1-3 mapped, and return through bank 09.
text_box_at_l_09:
	call page_123
	call text_box_at_l
	jr ret_09
; Call text_box_restore with banks 1-3 mapped, and return through bank 09.
text_box_restore_09:
	call page_123
	call text_box_restore
ret_09:
	jp page_a000_09
; Call commit_step with banks 1-3 mapped, and return through bank 09.
commit_step_09:
	call page_123
	call commit_step
	jr ret_09
; Call pop_box_grow with banks 1-3 mapped, and return through bank 09.
pop_box_grow_09:
	call page_123
	call pop_box_grow
	jr ret_09
; Call pop_box_shrink_arm with banks 1-3 mapped, and return through bank 09.
arm_span_09:
	call page_123
	call pop_box_shrink_arm
	jr ret_09
; Call face_colors and return through bank 09 at A000h.
face_colors_09:
	call face_colors
	jr ret_09
; Call pop_box_arm with banks 1-3 mapped, and return through bank 09.
pop_box_arm_09:
	call page_123
	call pop_box_arm
	jr ret_09
; Page banks 1-3, then bank 0A at A000h, call bank_0a.burst_start, and return through bank 09.
burst_start_09:
	call after_123_a000_0a
	call bank_0a.burst_start
	jr ret_09
; Page banks 1-3, then bank 0A at A000h, call bank_0a.burst_run, and return through bank 09.
burst_run_09:
	call after_123_a000_0a
	call bank_0a.burst_run
	jr ret_09
; Call text_box_black with banks 1-3 mapped, and return through bank 09.
text_box_black_09:
	call page_123
	call text_box_black
	jr ret_09
; Call zone_tiles_restore and return through bank 09 at A000h.
zone_tiles_restore_09:
	call zone_tiles_restore
	jr ret_09
; Call test_story with banks 1-3 mapped, and return through bank 09.
test_story_09:
	call page_123
	call test_story
	jr ret_09
; Call save_map with banks 1-3 mapped, and return through bank 09.
save_map_09:
	call page_123
	call save_map
	jr ret_09
; Call reload_map with banks 1-3 mapped, and return through bank 09.
reload_map_09:
	call page_123
	call reload_map
	jr ret_09
; Call screen_map_pick_123 with banks 1-3 mapped, and return through bank 09.
screen_map_pick_09:
	call page_123
	call screen_map_pick_123
	jr ret_09
; Call draw_map_page with banks 1-3 mapped, and return through bank 09.
draw_map_page_09:
	call page_123
	call draw_map_page
	jr ret_09
; Call draw_map with banks 1-3 mapped, and return through bank 09.
draw_map_09:
	call page_123
	call draw_map
	jr ret_09
; Call grid_copy and return through bank 09 at A000h.
grid_copy_09:
	call grid_copy
	jr ret_09
; Page banks 1-3, then bank 0A, call roadblock_load_0a (bank_0a.roadblock_load_0a), and return through banks 1-3 and bank 0F.
call_roadblock_load_0a:
	call after_123_a000_0a
	call bank_0a.roadblock_load_0a
	jr ret_0f
; Call new_screen_door and return through banks 1-3 and bank 0F.
new_screen_door_0f:
	call new_screen_door
	jr ret_0f
; Call new_screen_edge and return through banks 1-3 and bank 0F.
new_screen_edge_0f:
	call new_screen_edge
	jr ret_0f
; Call zone_tiles_restore_go and return through banks 1-3 and bank 0F.
zone_tiles_restore_0f:
	call zone_tiles_restore_go
	jr ret_0f
; Call new_room_screen_door and return through banks 1-3 and bank 0F.
new_room_screen_door_0f:
	call new_room_screen_door
	jr ret_0f
; Call radar_blank_other and return through banks 1-3 and bank 0F.
radar_blank_other_0f:
	call radar_blank_other
	jr ret_0f
; Call load_zone_map and return through banks 1-3 and bank 0F.
load_zone_map_0f:
	call load_zone_map
	jr ret_0f
; Call radar_pictures_room and return through banks 1-3 and bank 0F.
pack_screens_0f:
	call radar_pictures_room
ret_0f:
	jp after_123_a000_0f
; Call panel_draw and return through banks 1-3 and bank 0F.
draw_chrome_0f:
	call panel_draw
	jr ret_0f
; Call zone_change and return through banks 1-3 and bank 0F.
zone_change_0f:
	call zone_change
	jr ret_0f
; Call area_song_start and return through banks 1-3 and bank 0F.
area_song_start_0f_b:
	call area_song_start
	jr ret_0f
; Page bank 0B at A000h, call bank_0b.laid_forget, and return through banks 1-3 and bank 0F.
laid_forget_0f:
	call page_a000_0b
	call bank_0b.laid_forget
	jr ret_0f
; Page bank 0A at A000h, call bank_0a.hud_weapon_draw, and return through banks 1-3 and bank 0F.
call_hud_weapon_draw:
	call page_a000_0a
	call bank_0a.hud_weapon_draw
	jr ret_0f
; Call tick_followers with banks 1-3 mapped, and return through bank 07.
tick_followers_07:
	call page_123
	call tick_followers
	jr ret_07
; Call test_story with banks 1-3 mapped, and return through bank 07.
test_story_07:
	call page_123
	call test_story
ret_07:
	jp page_a000_07
; Call zone_tiles_restore and return through bank 07 at A000h.
zone_tiles_restore_07:
	call zone_tiles_restore
	jr ret_07
; Call area_song_start, then page banks 1-3 and return through bank 07.
area_song_start_07:
	call area_song_start
	jr ret_07a
; Call add_0107 with banks 1-3 mapped, then page them again and return through bank 07.
add_0107_07:
	call page_123
	call add_0107
	jr ret_07a
; Call zone_change, then page banks 1-3 and return through bank 07.
zone_change_07:
	call zone_change
	jr ret_07a
; Page bank 0B at A000h, call bank_0b.camo_mat_lift, then page banks 1-3 and return through bank 07.
camo_mat_lift_07:
	call page_a000_0b
	call bank_0b.camo_mat_lift
	jr ret_07a
; Call weapon_put_back with banks 1-3 mapped, then page them again and return through bank 07.
weapon_put_back_07:
	call page_123
	call weapon_put_back
	jr ret_07a
; Page bank 0A at A000h, call bank_0a.heal_auto, then page banks 1-3 and return through bank 07.
call_heal_auto_07:
	call page_a000_0a
	call bank_0a.heal_auto
	jr ret_07a
; Call explode_at with banks 1-3 mapped, then page them again and return through bank 07.
explode_at_07:
	call page_123
	call explode_at
	jr ret_07a
; Call die_begin with banks 1-3 mapped, then page them again and return through bank 07.
die_begin_07:
	call page_123
	call die_begin
ret_07a:
	jp after_123_a000_07
; Call life_bar_draw, then page banks 1-3 and return through bank 07.
draw_bar_07:
	call life_bar_draw
	jr ret_07a
; Call hurt_flash_start with banks 1-3 mapped, then page them again and return through bank 07.
hurt_flash_start_07:
	call page_123
	call hurt_flash_start
	jr ret_07a
; Call pickup_give with banks 1-3 mapped, then page them again and return through bank 07.
id_lim_07:
	call page_123
	call pickup_give
	jr ret_07a
; Page bank 0B at A000h, call bank_0b.laid_forget, then page banks 1-3 and return through bank 07.
laid_forget_07:
	call page_a000_0b
	call bank_0b.laid_forget
	jr ret_07a
; Call zone_change and return through banks 1-3 and bank 08.
zone_change_08:
	call zone_change
	jr ret_08
; Call unpack_08 with banks 1-3 mapped, then page them again and return through bank 08.
unpack_08_08:
	call page_123
	call unpack_08
	jr ret_08
; Call text_box_top with banks 1-3 mapped, then page them again and return through bank 08.
text_box_top_08:
	call page_123
	call text_box_top
	jr ret_08
; Call text_box_restore with banks 1-3 mapped, then page them again and return through bank 08.
text_box_restore_08:
	call page_123
	call text_box_restore
ret_08:
	jp after_123_a000_08
; Call pop_box_arm with banks 1-3 mapped, then page them again and return through bank 08.
pop_box_arm_08:
	call page_123
	call pop_box_arm
	jr ret_08
; Call pop_box_grow with banks 1-3 mapped, then page them again and return through bank 08.
pop_box_grow_08:
	call page_123
	call pop_box_grow
	jr ret_08
; Call zone_change and return through banks 1-3 and bank 09.
zone_change_09:
	call zone_change
	jr ret_09b
; Call portrait_arm with banks 1-3 mapped, then page them again and return through bank 09.
portrait_arm_09:
	call page_123
	call portrait_arm
	jr ret_09b
; Call portraits_tick with banks 1-3 mapped, then page them again and return through bank 09.
portraits_tick_09:
	call page_123
	call portraits_tick
	jr ret_09b
; Call portrait_clear with banks 1-3 mapped, then page them again and return through bank 09.
portrait_clear_09:
	call page_123
	call portrait_clear
	jr ret_09b
; Call face_load and return through banks 1-3 and bank 09.
face_load_09:
	call face_load
	jr ret_09b
; Page banks 1-3, then bank 0F at A000h, call bank_0f.doors_scan_active, and return through banks 1-3 and bank 09.
doors_scan_active_09:
	call after_123_a000_0f
	call bank_0f.doors_scan_active
	jr ret_09b
; Call unpack_08 with banks 1-3 mapped, then page them again and return through bank 09.
unpack_08_09:
	call page_123
	call unpack_08
	jr ret_09b
; Page bank 06 at A000h, call bank_06.call_mark, then page banks 1-3 and return through bank 09.
flag_go_09:
	call page_a000_06
	call bank_06.call_mark
	jr ret_09b
; Call draw_pins with banks 1-3 mapped, then page them again and return through bank 09.
draw_pins_09:
	call page_123
	call draw_pins
	jr ret_09b
; Call weapon_put_back with banks 1-3 mapped, then page them again and return through bank 09.
weapon_put_back_09:
	call page_123
	call weapon_put_back
	jr ret_09b
; Page banks 1-3, then bank 0B at A000h, call bank_0b.plastics_appear, and return through banks 1-3 and bank 09.
plastics_appear_09:
	call after_123_a000_0b
	call bank_0b.plastics_appear
	jr ret_09b
; Call radar_sweep_far and radar_pass_far with banks 1-3 mapped, and return through banks 1-3 and bank 09.
radar_tick_09:
	call page_123
	call radar_sweep_far
	call radar_pass_far
ret_09b:
	jp after_123_a000_09
; Call pos_log_fill with banks 1-3 mapped, then page them again and return through bank 09.
push_log_09:
	call page_123
	call pos_log_fill
	jr ret_09b
; Call flip_sat and return through banks 1-3 and bank 09.
flip_sat_09:
	call flip_sat
	jr ret_09b
; Call upload_sat and return through banks 1-3 and bank 09.
upload_sat_09:
	call upload_sat
	jr ret_09b
; Call area_song_start and return through banks 1-3 and bank 09.
area_song_start_09:
	call area_song_start
	jr ret_09b
; Call truck_colors with banks 1-3 mapped, then page them again and return through bank 09.
truck_colors_09:
	call page_123
	call truck_colors
	jr ret_09b
; Page bank 0B at A000h, call bank_0b.heli_shot_tick, then page banks 1-3 and return through bank 09.
heli_shot_tick_09:
	call page_a000_0b
	call bank_0b.heli_shot_tick
	jr ret_09b
; Page bank 0B at A000h, call bank_0b.heli_shot_draw, then page banks 1-3 and return through bank 09.
heli_shot_draw_09:
	call page_a000_0b
	call bank_0b.heli_shot_draw
	jr ret_09b
; bank_0b.radar_pointer_clear for bank 09.
radar_pointer_clear_09:
	call page_a000_0b
	call bank_0b.radar_pointer_clear
	jr ret_09b
; bank_0b.radar_pointer_draw for bank 09.
radar_pointer_draw_09:
	call page_a000_0b
	call bank_0b.radar_pointer_draw
	jr ret_09b
; bank_0b.glider_draw for bank 09.
glider_draw_09:
	call after_123_a000_0b
	call bank_0b.glider_draw
	jr ret_09b
; Call area_song_find, page banks 1-3 and bank 09, store HL at area_song, and jump to HL.
area_song_now:
	call area_song_find
	call after_123_a000_09
	ld (area_song),hl
	jp (hl)
; Call draw_followers with banks 1-3 mapped, then page them again and return through bank 0A.
draw_followers_0a:
	call page_123
	call draw_followers
	jr ret_0a
; Call zone_change and return through banks 1-3 and bank 0A.
zone_change_0a:
	call zone_change
	jr ret_0a
; Call flip_sat and return through banks 1-3 and bank 0A.
flip_sat_0a:
	call flip_sat
	jr ret_0a
; Call upload_sat and return through banks 1-3 and bank 0A.
upload_sat_0a:
	call upload_sat
ret_0a:
	jp after_123_a000_0a
; Call upload_sprites and return through banks 1-3 and bank 0A.
upload_sprites_0a:
	call upload_sprites
	jr ret_0a
; Call clear_pages with banks 1-3 mapped, then page them again and return through bank 0A.
clear_pages_0a:
	call page_123
	call clear_pages
	jr ret_0a
; Call clear_anthem_done and return through banks 1-3 and bank 0A.
clear_anthem_done_0a:
	call clear_anthem_done
	jr ret_0a
; Call noise_make with banks 1-3 mapped, and return through bank 06.
noise_make_06:
	call page_123
	call noise_make
ret_06:
	jp page_a000_06
; Call area_song_start and return through bank 06 at A000h.
area_song_start_06:
	call area_song_start
	jr ret_06
; Call discard_start_far with banks 1-3 mapped, and return through bank 0E.
discard_start_0e:
	call page_123
	call discard_start_far
	jr ret_0e
; Call actor_sprites_load and return through bank 0E at A000h.
actor_sprites_load_0e:
	call actor_sprites_load
	jr ret_0e
; Call noise_make with banks 1-3 mapped, and return through bank 0E.
phase_low_0e:
	call page_123
	call noise_make
ret_0e:
	jp page_a000_0e
; Call hud_slot_blank with banks 1-3 mapped, then page them again and return through bank 0B.
hud_slot_blank_0b:
	call page_123
	call hud_slot_blank
	jr ret_0b
; Call tile_blocked with banks 1-3 mapped, then page them again and return through bank 0B.
tile_blocked_0b:
	call page_123
	call tile_blocked
	jr ret_0b
; Call explode_at with banks 1-3 mapped, then page them again and return through bank 0B.
explode_at_0b:
	call page_123
	call explode_at
	jr ret_0b
; Call explode_go with banks 1-3 mapped, then page them again and return through bank 0B.
explode_go_0b:
	call page_123
	call explode_go
	jr ret_0b
; Call explosion_blit with banks 1-3 mapped, then page them again and return through bank 0B.
explosion_blit_0b:
	call page_123
	call explosion_blit
	jr ret_0b
; Call explosion_save_under with banks 1-3 mapped, then page them again and return through bank 0B.
explosion_save_under_0b:
	call page_123
	call explosion_save_under
	jr ret_0b
; Call explosion_put_back with banks 1-3 mapped, then page them again and return through bank 0B.
explosion_put_back_0b:
	call page_123
	call explosion_put_back
	jr ret_0b
; Call map_blocked with banks 1-3 mapped, then page them again and return through bank 0B.
map_blocked_0b:
	call page_123
	call map_blocked
	jr ret_0b
; Call copy4_dir and return through banks 1-3 and bank 0B.
copy4_dir_0b:
	call copy4_dir
	jr ret_0b
; Call shot_speed_set and return through banks 1-3 and bank 0B.
shot_speed_set_0b:
	call shot_speed_set
	jr ret_0b
; Call shot_place and return through banks 1-3 and bank 0B.
shot_place_0b:
	call shot_place
	jr ret_0b
; Call place_muzzle and return through banks 1-3 and bank 0B.
place_muzzle_0b:
	call place_muzzle
ret_0b:
	jp after_123_a000_0b
; Call scale_08 and return through banks 1-3 and bank 0B.
scale_08_0b:
	call scale_08
	jr ret_0b
; Call explode with banks 1-3 mapped, then page them again and return through bank 0B.
explode_0b:
	call page_123
	call explode
	jr ret_0b
; 8F70h. Page banks 1-3, call noise_make, and return through bank 0B.
; use_handgun and use_smg call here when suppressor is clear. The handgun shot
; stored 4 at noise_wait.
phase_low_0b:
	call page_123
	call noise_make
	jr ret_0b
; Call draw_mine_far and return through banks 1-3 and bank 0B.
draw_mine_0b:
	call draw_mine_far
	jr ret_0b
; 8F7Dh. Clear the call mark and return through bank 0B. landing_call takes this when its timer hits 0.
stop_call_0b:
	call page_123
	call corner_mark_stop
	jr ret_0b
; 8F85h. Step the call mark and return through bank 0B. landing_call takes this while the timer is below 22h. sfx_call plays from there.
call_mark_blink_0b:
	call page_123
	call corner_mark_tick
	jr ret_0b
; 8F8Dh. A is 0. Arm the call mark and return through bank 0B. landing_call takes this when the timer is 22h.
arm_call_0b:
	call page_123
	call corner_mark_start
	jr ret_0b
; Call weapon_spend with banks 1-3 mapped, then page them again and return through bank 0B.
weapon_spend_0b:
	call page_123
	call weapon_spend
	jr ret_0b
; Call call_mark_open with banks 1-3 mapped, then page them again and return through bank 0B.
call_mark_open_0b:
	call page_123
	call call_mark_open
	jr ret_0b
; Page bank 07 at A000h, call sensor_place, and return through banks 1-3
; and bank 0B. camo_mat_place, plastic_place, and mine_place call it. Carry means the box
; met the sonar, the floor-10 box, or a beam, and the placement is refused.
call_sensor:
	call page_a000_07
	call bank_07.sensor_place
	jr ret_0b
; Page bank 07 at A000h, call bank_07.ground_taken, and return through banks 1-3.
ground_taken_far:
	call page_a000_07
	call bank_07.ground_taken
	jp page_123
; Forgets the cards the bosses dropped. The kind bytes become FFh, and the pin_flags
; indexes 20h, 22h and 21h (cards 2, 8 and 3) and the kind of card 3 are filled in.
card_drops_init:
	ld hl,card2_drop
	ld bc,0000fh
	ld a,0ffh
	call fill_with
	ld hl,card2_drop+1
	ld (hl),020h
	ld hl,card8_drop+1
	ld (hl),022h
	ld hl,card3_drop
	inc l
	ld (hl),0a4h
	inc l
	ld (hl),021h
	ld hl,card2_place
	ld bc,00003h
	ld a,0ffh
	jp fill_with
; Clear the pins, then fill them for pager_index. Pager 10h uses the list at
; stair_pins. Any other pager looks up zone_pins, matches screen_id, and on a match
; looks up that byte in screen_pins. Returns through banks 1-3.
pins_pager:
	call page_a000_06
	call clear_pins
	ld a,(pager_index)
	cp zone_tower_stairs
	jr z,pins_pager_10
	ld hl,bank_06.zone_pins
	call lookup_word
	call match_screen
	jp c,pins_rest
	ld hl,bank_06.screen_pins
	call lookup_word
	call list_pins
pins_rest:
	call card_drop_pin
	call draw_pins
	jr pins_done
; Walk pairs at HL. FFh sets carry. A screen_id match returns the next byte in A.
match_screen:
	ld a,(hl)
	cp 0ffh
	jr nz,match_next
	scf
	ret
match_next:
	ld a,(screen_id)
	cp (hl)
	jr z,match_hit
	inc hl
	inc hl
	jr match_screen
match_hit:
	inc hl
	ld a,(hl)
	and a
	ret
pins_pager_10:
	ld hl,bank_06.stair_pins
	call list_stair
	call draw_pins
pins_done:
	jp page_123
; Return when in_truck is 0. Otherwise clear the pins, look up in_truck in
; near_pins, and fill pins from that list. Returns through banks 1-3.
pins_near:
	call page_a000_06
	call clear_pins
	ld a,(in_truck)
	or a
	ret z
	ld hl,bank_06.near_pins-2
	call lookup_word
	call list_pins
	call draw_pins
	jr pins_done
; Clear the pins and fill them from the list for gfx_id in room_pins.
; Returns through banks 1-3.
pins_gfx:
	call page_a000_06
	call clear_pins
	ld a,(gfx_id)
	dec a
	ld hl,bank_06.room_pins
	call lookup_word
	call list_cells
	call card3_drop_pin
	call draw_pins
	jr pins_done
; C, D, and E are the pin bytes. Clear bit 0 of D and of E. C below
; pin_card2, or at least pin_card9, calls ground_taken_far first. pin_card2
; through pin_card8 skip that test. Carry from place_pin jumps to pin_show.
try_pin:
	ld a,d
	and 0feh
	ld d,a
	ld a,e
	and 0feh
	ld e,a
	ld a,c
	cp pin_card2
	jr c,try_pin_ground
	cp pin_card9
	jr c,try_pin_place
try_pin_ground:
	push de
	push bc
	call ground_taken_far
	pop bc
	pop de
try_pin_place:
	push bc
	push de
	call card_drop_note
	pop de
	pop bc
	call place_pin
	ret nc
	jp pin_show
; Find an empty pin at pins, four slots. Store C, E, and D.
; The fourth byte is 60h, 61h, 62h, or 3Fh when C is pin_card2,
; pin_card3, pin_card8, or any other kind. 3Fh makes pin_take skip the
; pins_taken bit. The three card values set a pin_flags bit instead.
; Carry is set when a slot was free.
place_pin:
	ld hl,pins
	ld b,004h
place_pin_loop:
	ld a,(hl)
	or a
	jr z,place_pin_store
	push de
	ld de,00004h
	add hl,de
	pop de
	djnz place_pin_loop
	and a
	ret
place_pin_store:
	push hl
	push bc
	ld (hl),c
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	ld a,c
	ld b,060h
	cp pin_card2
	jr z,place_pin_flag
	ld b,061h
	cp pin_card3
	jr z,place_pin_flag
	ld b,062h
	cp pin_card8
	jr z,place_pin_flag
	ld b,03fh
place_pin_flag:
	ld (hl),b
	pop bc
	pop hl
	scf
	ret
; Remembers where a boss dropped a card, so that it still lies there when Snake comes
; back. C is the pin's kind, E and D its Y and X. In room 29h it is Running Man's card 3
; and its cell is kept. Elsewhere card 2 (Black Color) and card 8 (Predator) keep the
; pager and screen. Other pins return.
card_drop_note:
	ld a,(gfx_id)
	cp 029h
	jr z,card_drop_note_card3
	ld a,c
	ld hl,card2_drop
	ld bc,card2_place
	cp pin_card2
	jr z,card_drop_note_put
	ld hl,card8_drop
	ld bc,card8_place
	cp pin_card8
	ret nz
card_drop_note_put:
	add a,080h
	ld (hl),a
	call store_ed
	ld a,(pager_index)
	ld (bc),a
	inc c
	ld a,(screen_id)
	ld (bc),a
	ret
card_drop_note_card3:
	ld hl,card3_drop
	ld a,(cell0)
	rlca
	rlca
	rlca
	rlca
	and 0f0h
	ld b,a
	ld a,(cell1)
	and 00fh
	or b
	ld (hl),a
	inc l
; Skip two bytes at HL, store E, then store D.
store_ed:
	inc l
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	ret
; 90FFh. Puts card 3 back in the first pin slot on entering its room, if Running Man has
; dropped it.
card3_drop_pin:
	ld hl,card3_drop
	ld a,(hl)
	cp 0ffh
	ret z
	ld de,pins
	jp cell_one
; Puts card 2 or card 8 back on the screen where it was dropped, in the first empty pin
; slot.
card_drop_pin:
	call card_drop_find
	ret nc
	ld a,(hl)
	cp 0ffh
	ret z
	ld de,pins
	ld b,000h
pin_slot:
	ld a,(de)
	or a
	jr z,write_pin
	inc b
	ld a,b
	cp 004h
	ret nc
	inc de
	inc de
	inc de
	inc de
	jr pin_slot
; Carry when card2_place or card8_place is this pager and screen. HL is then its
; card2_drop or card8_drop.
card_drop_find:
	ld de,card2_drop
	ld hl,card2_place
	ld b,002h
card_drop_find_loop:
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,card_drop_find_on
	inc l
	ld a,(screen_id)
	cp (hl)
	jr nz,card_drop_find_on
	pop hl
	ex de,hl
	scf
	ret
card_drop_find_on:
	pop hl
	inc l
	inc l
	inc e
	inc e
	inc e
	inc e
	inc e
	djnz card_drop_find_loop
	and a
	ret
; Zero the 16 bytes at pins.
clear_pins:
	ld hl,pins
	ld bc,0000fh
	jp fill_byte
; Walk the list at HL until FFh and write each record into a pin slot.
list_pins:
	ld de,pins
	ld b,000h
list_pins_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call write_pin
	pop bc
	inc b
	jr list_pins_loop
write_pin:
	call pin_kind
	jr c,skip_rec
store_pin:
	ld a,c
	ld (de),a
	ld a,b
	inc hl
	inc de
	ldi
	ldi
	ld (de),a
	inc de
	ret
skip_rec:
	inc hl
	inc hl
	inc hl
	ret
; Walk HL until FFh. Write a pin when the record matches cell0 and cell1.
list_cells:
	ld de,pins
	ld b,000h
cell_next:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call cell_one
	pop bc
	inc b
	jr cell_next
cell_one:
	call match_cell
	jr c,skip_rec
	call pin_kind
	jr c,skip_rec
	jr store_pin
; High nibble of (HL) is cell0 and the low nibble is cell1.
; A match steps HL. A miss steps past the record and sets carry.
; Bit 7 of the following byte skips one more byte.
match_cell:
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	ld b,a
	ld a,(cell0)
	cp b
	jr nz,cell_miss
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(cell1)
	cp b
	jr nz,cell_miss
	inc hl
	and a
	ret
cell_miss:
	inc hl
	bit 7,(hl)
	jr z,cell_miss_end
	inc hl
cell_miss_end:
	scf
	ret
; Walk HL until FFh. Write a pin when the high nibble matches stair_step
; and the low nibble matches screen_id.
list_stair:
	ld de,pins
	ld b,000h
stair_next:
	ld a,(hl)
	cp 0ffh
	ret z
	push bc
	call stair_one
	pop bc
	inc b
	jr stair_next
stair_one:
	call match_stair
	ret c
	call pin_kind
	jr c,skip_rec
	jr store_pin
; High nibble of (HL) is stair_step and the low nibble is screen_id.
; A match steps HL. A miss steps five bytes and sets carry.
match_stair:
	ld a,(hl)
	rra
	rra
	rra
	rra
	and 00fh
	ld b,a
	ld a,(stair_step)
	cp b
	jr nz,stair_miss
	ld a,(hl)
	and 00fh
	ld b,a
	ld a,(screen_id)
	cp b
	jr nz,stair_miss
	inc hl
	and a
	ret
stair_miss:
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	scf
	ret
; C is the low 6 bits of (HL). Bit 6 sets B to 80h, otherwise B is 0.
; Bit 7 calls test_pin. Clear calls test_taken. Carry from that call skips the pin.
; Otherwise B is OR-ed with the record byte, and with 40h when bit 7 was set.
pin_kind:
	ld a,(hl)
	ld b,000h
	bit 6,a
	jr z,pin_kind_test
	ld b,080h
pin_kind_test:
	ld a,(hl)
	and 03fh
	ld c,a
	ld a,(hl)
	rla
	jr nc,pin_kind_taken
	push bc
	push de
	call pin_flag_test_06
	pop de
	pop bc
	ret c
	ld a,(hl)
	or 040h
	or b
	ld b,a
	ret
; Page banks 1-3, call test_pin with the next byte in A, and restore bank 06.
; Carry is set when that call returns non-zero.
pin_flag_test_06:
	inc hl
	ld a,(hl)
	push hl
	call page_123
	call test_pin
	call page_a000_06
	pop hl
	scf
	ret nz
	and a
	ret
pin_kind_taken:
	push bc
	push de
	call pin_taken_test_06
	pop de
	pop bc
	ret c
	ld a,(hl)
	or b
	ld b,a
	ret
; Page banks 1-3, call test_taken with the next byte in A, and restore bank 06.
; Carry is set when that call returns non-zero.
pin_taken_test_06:
	inc hl
	ld a,(hl)
	push hl
	call page_123
	call test_taken
	call page_a000_06
	pop hl
	scf
	ret nz
	and a
	ret
; Save the rectangle under the new pin, then draw it.
pin_show:
	call save_pin
	jr pin_lmmm
; For each of the four pins, skip an empty kind and a field_03 with bit 7 set.
; Otherwise save the 20h by 10h rectangle and draw the pin.
draw_pins:
	ld hl,pins
	ld b,004h
draw_pin_next:
	ld a,(hl)
	or a
	jr z,draw_pin_step
	push hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	pop hl
	rla
	jr c,draw_pin_step
	push hl
	push bc
	call save_pin
	call pin_lmmm
	pop bc
	pop hl
draw_pin_step:
	ld de,00004h
	add hl,de
	djnz draw_pin_next
	ret
; Copy 20h by 10h from the pin coordinates on vram_page into that slot's pocket.
; B is 4 for the first pin and 1 for the last.
save_pin:
	push hl
	call pin_coords
	ld bc,02010h
	call hmmm_to_other
	pop hl
	ret
; HL is a pin. Return coord_h in H and coord_l in L. DE is the pocket word.
pin_coords:
	inc hl
	ld a,(hl)
	inc hl
	ld h,(hl)
	ld l,a
	push hl
	call pin_pocket
	pop hl
	ret
; DE is the word at pin_pockets + 2*(B-1).
pin_pocket:
	ld a,b
	dec a
	ld hl,pin_pockets
	call lookup_word
	ld e,l
	ld d,h
	ret
pin_pockets:
	defw 0c060h
	defw 0e060h
	defw 0c070h
	defw 0e070h
; HL is a pin. Carry clear copies 20h by 10h from the pocket back onto vram_page.
; Carry set clears that rectangle to color 0.
pin_box:
	push af
	call pin_coords
	ex de,hl
	ld bc,02010h
	pop af
	jr c,pin_box_clear
	jp hmmm_from_other
pin_box_clear:
	ld h,d
	ld l,e
	ld a,(vram_page)
	ld d,a
	xor a
	jp hmmv
; HL is a pin. Kind below 3 uses width 20h, otherwise 10h. Height is 10h.
; pin_icon_place looks up kind-1 and returns the source coordinates in HL.
; Destination is coord_h, coord_l. lmmm uses (vram_page << 4) or C8h.
pin_lmmm:
	ld a,(hl)
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld bc,01010h
	and 03fh
	cp 003h
	jr nc,pin_blit
	ld b,020h
pin_blit:
	dec a
	call pin_icon_place
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp lmmm
; Call equip_spend with banks 1-3 mapped, then page them again and return through bank 0A.
equip_spend_0a:
	call page_123
	call equip_spend
ret_0ab:
	jp after_123_a000_0a
; Call equip_is_empty with banks 1-3 mapped, then page them again and return through bank 0A.
equip_is_empty_0a:
	call page_123
	call equip_is_empty
	jr ret_0ab
; Call weapon_spend with banks 1-3 mapped, then page them again and return through bank 0A.
weapon_spend_0a:
	call page_123
	call weapon_spend
	jr ret_0ab
; Call weapon_is_empty with banks 1-3 mapped, then page them again and return through bank 0A.
weapon_is_empty_0a:
	call page_123
	call weapon_is_empty
	jr ret_0ab
; Call redraw, then page banks 1-3 and return through bank 0A.
redraw_0a:
	call redraw
	jr ret_0ab
; Page banks 1-3, then bank 0A at A000h, call bank_0a.weapon_menu_open, and return through banks 1-3.
call_weapon_menu_open:
	call after_123_a000_0a
	call bank_0a.weapon_menu_open
back_123c:
	jp page_123
; Page banks 1-3, then bank 0A at A000h, call bank_0a.equip_menu_open, and return through banks 1-3.
call_equip_menu_open:
	call after_123_a000_0a
	call bank_0a.equip_menu_open
	jr back_123c
; Page banks 1-3, then bank 0A at A000h, call bank_0a.owned_remove, and return through banks 1-3.
call_owned_remove:
	call after_123_a000_0a
	call bank_0a.owned_remove
	jr back_123c
; Page banks 1-3, then bank 0A at A000h, call bank_0a.caption_blank, and return through banks 1-3.
call_caption_blank:
	call after_123_a000_0a
	call bank_0a.caption_blank
	jr back_123c
; Page banks 1-3, then bank 0A at A000h, call bank_0a.hud_slot_clear, and return through banks 1-3.
hud_slot_blank:
	call after_123_a000_0a
	call bank_0a.hud_slot_clear
	jr back_123c
; Page banks 1-3, then bank 0A at A000h, call bank_0a.caption_blank_item, and return through banks 1-3.
call_caption_blank_item:
	call after_123_a000_0a
	call bank_0a.caption_blank_item
	jr back_123c
; Page banks 1-3, then bank 0A at A000h, call bank_0a.actors_clear, and return through banks 1-3.
call_actors_clear:
	call after_123_a000_0a
	call bank_0a.actors_clear
	jr back_123c
; Page banks 1-3, then bank 0A at A000h, call bank_0a.bcd_draw, and return through banks 1-3.
call_bcd_draw:
	call after_123_a000_0a
	call bank_0a.bcd_draw
	jr back_123c
; (pos_y_frac) += DE. pos_y is the high byte.
add_pos_y:
	ld hl,(pos_y_frac)
	add hl,de
	ld (pos_y_frac),hl
	ret
; (pos_x_frac) += DE. pos_x is the high byte.
add_pos_x:
	ld hl,(pos_x_frac)
	add hl,de
	ld (pos_x_frac),hl
	ret
; Zero the words at step_add_y and step_add_x.
clear_steps:
	ld hl,00000h
	ld (step_add_y),hl
	ld (step_add_x),hl
	ret
; Clear the fraction bytes. pos_y and pos_x stay.
clear_pos_frac:
	xor a
	ld (pos_y_frac),a
	ld (pos_x_frac),a
	ret
; Return pos_y in L and pos_x in H.
load_pos_hl:
	ld a,(pos_y)
	ld l,a
	ld a,(pos_x)
	ld h,a
	ret
; Store 00h at expose_side and 20h at expose.
reset_expose:
	ld bc,00020h
; Store B at expose_side and C at expose.
store_expose:
	ld hl,expose_side
	ld (hl),b
	inc hl
	ld (hl),c
	ret
; Snake turns about, up to down or left to right: for two frames he has a picture in
; between (op_id 5, 6 or 7, with the bucket 0Ch). While hold is set he does not step.
turn_tick:
	ld a,(hold)
	or a
	jp nz,turn_wait
turn_start:
	call pan_pad_far
	ld b,00fh
	ld a,(in_jungle)
	or a
	jr nz,turn_start_test
	ld a,(on_swamp)
	or a
	jr nz,turn_start_test
	ld a,(tile_kind)
	or a
	jr nz,turn_start_test
	ld a,(expose_side)
	or a
	jr nz,turn_start_up_down
	ld a,(player_state)
	cp act_span
	jr nz,turn_start_test
turn_start_up_down:
	ld b,003h
turn_start_test:
	ld a,(input_edge)
	and b
	ret z
	ld hl,last_dir
	ld a,(dir)
	ld b,(hl)
	cp b
	ret z
	dec a
	dec b
	and 002h
	ld c,a
	ld a,b
	and 002h
	xor c
	ret nz
	ld a,(crouched)
	or a
	ret nz
	inc a
	ld (hold),a
	ld hl,op_id
	ld a,(hl)
	ld (turn_op_id),a
	ld b,003h
	ld a,(player_state)
	cp act_bucket
	jr z,turn_start_pose
	ld b,001h
	cp act_box
	jr z,turn_start_pose
	ld b,005h
turn_start_pose:
	add a,b
	ld (hl),a
	ld a,002h
	ld (pose_wait),a
	ld hl,dir
	ld a,005h
	sub (hl)
	ld (pose_id),a
	ret
turn_wait:
	ld a,(crouched)
	or a
	ret nz
	ld hl,pose_wait
	dec (hl)
	ret nz
	dec hl
	dec hl
	ld (hl),a
	ld a,(turn_op_id)
	ld (op_id),a
	ret
; Page bank 06 at A000h, call bank_06.pad_tick, and return through banks 1-3.
pan_pad_far:
	call page_a000_06
	call bank_06.pad_tick
	jp page_123
; A step, when nothing stops it: a wall, the edge of the screen, the doors of the
; elevator, or low ground for the crawl, the box and the bucket. A stop sets stopped,
; and after stand_wait frames Snake stands on both feet.
try_move:
	ld a,(hold)
	or a
	ret nz
	ld a,(stopped)
	or a
	jr nz,move_wait
	call try_nudge
	ld a,(stopped)
	or a
	jr nz,move_wait
	call bound_pos_y
	jr c,move_wait
	call step_blocked_far
	jr nc,try_move_go
	ld a,001h
	ld (stopped),a
	jr move_wait
try_move_go:
	call leave_screen
	ld a,(stopped)
	or a
	jr nz,move_wait
; Load the step, apply it, and jump to step_done.
commit_step:
	call load_step
	call apply_steps
	jp step_done
move_wait:
	ld hl,stand_wait
	ld a,(hl)
	or a
	jr z,move_arm
	dec (hl)
	ret
move_arm:
	ld a,001h
	ld (step_frame),a
	ret
; The same for the inch of the crouch, without the nudge round a corner.
try_inch:
	ld a,(stopped)
	or a
	jr nz,move_wait
	call leave_screen
	ld a,(stopped)
	or a
	jr nz,move_wait
	call bound_pos_y
	jr c,move_wait
	call step_blocked_far
	jr nc,commit_inch
	ld a,001h
	ld (stopped),a
	jr move_wait
; Load the step, apply it, and jump to inch_pose.
commit_inch:
	call load_step
	call apply_steps
	jp inch_pose
; Two places keep Snake in: he does not leave Big Boss's room at the bottom, and in the
; elevator he stops at its doors (50h) while they are shut.
bound_pos_y:
	ld a,(story_flags)
	bit 7-(story_last_stand&7),a
	jr z,bound_low
	ld a,(dir)
	cp 002h
	jr z,bound_high
	or a
	ret
bound_high:
	ld a,(pos_y)
	cp 0b4h
	ccf
	ret nc
	ld a,0b4h
	jr bound_store
bound_low:
	ld a,(car_bound)
	or a
	ret z
	ld a,(dir)
	dec a
	jr z,bound_car
	or a
	ret
bound_car:
	ld a,(pos_y)
	cp 050h
	ret nc
	ld a,050h
bound_store:
	ld (pos_y),a
	xor a
	ld (pos_y_frac),a
	inc a
	ld (stopped),a
	ret
; Look up gait in step_words. dir 0 returns. Bit 0 of dir calls negate_de.
; Store that word at step_add_y when dir is below 3, otherwise at step_add_x.
load_step:
	call pick_step
	ld a,(gait)
	ld de,step_words
	call lookup_word_de
	ld a,(dir)
	or a
	ret z
	rra
	call c,negate_de
	call clear_steps
	ld a,(dir)
	ld hl,step_add_y
	cp 003h
	jr c,load_step_store
	ld hl,step_add_x
load_step_store:
	ld (hl),e
	inc hl
	ld (hl),d
	ret
; gait selects a step_words entry. tile_kind 0 and on_swamp set uses expose:
; 2 at 12h or above, then 3, 4, 5, and 6 below 0Ch, 0Ah, and 08h.
; tile_kind 1 stores 2 when water_current is 0, and 1 otherwise.
; Other cases store 0, except a value below 2 is left as it is.
pick_step:
	ld a,(tile_kind)
	or a
	jr nz,pick_kind
	ld a,(on_swamp)
	or a
	jr z,pick_keep
	ld b,002h
	ld a,(expose)
	cp 012h
	jr nc,pick_store
	inc b
	cp 00ch
	jr nc,pick_store
	inc b
	cp 00ah
	jr nc,pick_store
	inc b
	cp 008h
	jr nc,pick_store
	inc b
pick_store:
	ld hl,gait
	ld (hl),b
	ret
pick_keep:
	ld a,(gait)
	cp 002h
	ret c
	jr pick_zero
pick_kind:
	ld a,(tile_kind)
	dec a
	jr z,pick_one
pick_zero:
	xor a
	ld (gait),a
	ret
pick_one:
	ld a,(water_current)
	or a
	ld a,002h
	jr z,pick_one_store
	dec a
pick_one_store:
	ld (gait),a
	ret
; Addends for pos_y_frac and pos_x_frac. The high byte is whole pixels.
step_words:
	defw 00400h
	defw 00200h
	defw 00300h
	defw 00080h
	defw 00040h
	defw 00020h
	defw 00010h
	defw 00180h
; Adds the step to his place. In deep water he makes no way against the current, and in
; the swamp none once only 8 pixels of him show.
apply_steps:
	ld a,(tile_kind)
	cp 002h
	jr c,apply_steps_swamp
	ld a,(water_current)
	or a
	jr z,apply_steps_swamp
	dec a
	xor 001h
	inc a
	ld hl,dir
	cp (hl)
	ret z
apply_steps_swamp:
	ld a,(on_swamp)
	or a
	jr z,apply_steps_put
	ld a,(expose)
	cp 008h
	ret c
apply_steps_put:
	ld de,(step_add_y)
	call add_pos_y
	ld de,(step_add_x)
	call add_pos_x
	ld a,(pos_y)
	ld e,a
	ld a,(pos_x)
	ld d,a
	jp pos_log_add
; The current carries Snake over the edge of the screen: the same exits as on foot, by
; the way the water runs.
drift_off_screen:
	ld a,(busy)
	or a
	ret nz
	ld a,(door_used)
	or a
	ret nz
	ld a,(edge_id)
	or a
	ret nz
	ld a,(tile_kind)
	or a
	ret z
	ld a,(water_current)
	or a
	ret z
	dec a
	call dispatch_a

drift_exits:
	defw leave_up
	defw leave_down
	defw leave_left
	defw leave_right
drift_exits_end:
; Snake walks over the edge of the screen: up, down, left or right, by dir. Only where
; the map has a screen there, not in a truck, and not against the current.
leave_screen:
	ld a,(busy)
	or a
	ret nz
	ld a,(door_used)
	or a
	ret nz
	ld a,(in_truck)
	or a
	ret nz
	ld a,(dir)
	or a
	ret z
	call snake_neighbor
	ret z
	ld a,(tile_kind)
	or a
	jr z,leave_screen_go
	ld a,(water_current)
	or a
	jr z,leave_screen_go
	dec a
	xor 001h
	inc a
	ld hl,dir
	cp (hl)
	ret z
leave_screen_go:
	ld a,(player_state)
	cp act_span
	call z,reset_expose
	ld a,(edge_id)
	or a
	ret nz
	ld a,(dir)
	dec a                       ; dir is 1..4
	call dispatch_a

walk_exits:
	defw leave_up
	defw leave_down
	defw leave_left
	defw leave_right
walk_exits_end:
; Snake leaves at the top, from Y 10h: the next screen has him at BFh. On screen 12h of
; the Zanzibar rear not before the helicopter is down.
leave_up:
	ld a,(pos_y)
	cp 010h
	ret nc
	ld a,(pager_index)
	cp zone_zanzibar_rear
	jr nz,leave_up_go
	ld a,(screen_id)
	cp 012h
	jr nz,leave_up_go
	ld a,(boss_progress)
	cp 0ffh
	jr z,leave_up_go
	ld a,001h
	ld (stopped),a
	ret
leave_up_go:
	call place_at_bottom
	call expose_at_bottom
	ld a,001h
	ld (edge_id),a
	ret
; Y BFh. On the Zanzibar exterior screens 0Ah and 0Ch the X is set as well.
place_at_bottom:
	ld hl,0bf00h
	ld (pos_y_frac),hl
	ld a,(pager_index)
	or a
	ret nz
	ld h,054h
	ld a,(screen_id)
	cp 00ah
	jr z,place_at_bottom_x
	ld h,034h
	cp 00ch
	ret nz
place_at_bottom_x:
	ld l,000h
	ld (pos_x_frac),hl
	ret
; Run expose_by_list on the records at BF10h.
expose_at_bottom:
	ld hl,bank_38.expose_list_low
; On the screens in the list he comes in from the top or the bottom still hidden, under
; what he crawls through: expose 0.
expose_by_list:
	ld a,(gfx_id)
	cp 039h
	jr nz,expose_by_list_map
	ld a,(screen_id)
	dec a
	jr z,expose_match_yes
expose_by_list_map:
	ld a,(gfx_id)
	or a
	ret nz
	call page_a000_38
	call expose_match
	jp page_123
; Match (pager_index, screen_id, player_state) against 3-byte records at HL.
; FFh ends the list. A match stores 01h at expose_side and 00h at expose.
expose_match:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,expose_match_next
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,expose_match_next
	inc hl
	ld a,(player_state)
	cp (hl)
	jr nz,expose_match_next
	pop hl
expose_match_yes:
	ld bc,00100h
	jp store_expose
expose_match_next:
	pop hl
	inc hl
	inc hl
	inc hl
	jr expose_match
; At the bottom, from Y C0h: the next screen has him at 11h. On the bridge not between
; the scene that starts there and Natasha's death.
leave_down:
	ld a,(pos_y)
	cp 0c0h
	ret c
	ld a,(pager_index)
	cp zone_tower_rear
	jr nz,leave_down_go
	ld a,(screen_id)
	cp 004h
	jr nz,leave_down_go
	ld a,(story_flags+(story_bridge_reached>>3))
	bit 7-(story_bridge_reached&7),a
	jr z,leave_down_go
	ld a,(story_flags+(story_natasha_dead>>3))
	bit 7-(story_natasha_dead&7),a
	jr nz,leave_down_go
	ld a,001h
	ld (stopped),a
	ret
leave_down_go:
	call place_at_top
	call expose_at_top
	ld a,002h
	ld (edge_id),a
	ret
; Run expose_by_list on the records at BF2Fh.
expose_at_top:
	ld hl,bank_38.expose_list_high
	jr expose_by_list
; Y 11h. On the Zanzibar exterior screens 0Ah and 0Ch and the Tower exterior screen 03h
; he has a fixed place further in.
place_at_top:
	ld hl,01100h
	ld (pos_y_frac),hl
	ld a,(pager_index)
	or a
	jr z,place_at_top_zanzibar
	cp 009h
	ret nz
	ld a,(screen_id)
	cp 003h
	ret nz
	ld bc,04038h
	ld a,(pos_x)
	cp 070h
	jr c,place_at_top_put
	ld b,090h
	jr place_at_top_put
place_at_top_zanzibar:
	ld bc,03808h
	ld a,(screen_id)
	cp 00ah
	jr z,place_at_top_put
	ld b,070h
	cp 00ch
	ret nz
place_at_top_put:
	ld h,b
	ld l,000h
	ld (pos_x_frac),hl
	ld h,c
	ld (pos_y_frac),hl
	ret
; pos_x below 09h, or below 11h when crouching.
; Stores B800h or B700h and sets edge_id to 3.
leave_left:
	ld b,009h
	ld hl,0b800h
	ld a,(player_state)
	cp act_crouch
	jr nz,leave_left_test
	ld b,011h
	ld h,0b7h
leave_left_test:
	ld a,(pos_x)
	cp b
	ret nc
	ld (pos_x_frac),hl
	ld a,003h
	ld (edge_id),a
	ret
; pos_x at least B8h, or at least B0h when crouching.
; Stores 0800h and sets edge_id to 4.
leave_right:
	ld b,0b8h
	ld hl,00800h
	ld a,(player_state)
	cp act_crouch
	jr nz,leave_right_test
	ld b,0b0h
	ld h,008h
leave_right_test:
	ld a,(pos_x)
	cp b
	ret c
	ld (pos_x_frac),hl
	ld a,004h
	ld (edge_id),a
	ret
; Pushed against the end of a wall, Snake is moved along it by up to 4 pixels, so that
; he gets round the corner. When that is no use he is put flush with the wall and
; wall_nudged is set.
try_nudge:
	xor a
	ld (wall_nudged),a
	ld a,(player_state)
	cp act_span
	ret z
	ld b,000h
	ld a,(player_state)
	cp act_crouch
	jr nz,nudge_call
	inc b
nudge_call:
	call pos_dir
	ret nc
	call nudge_by_dir
	ret c
	call snap_dir
	call wall_nudge_set
	ld a,001h
	ld (stopped),a
	ret
; Clear wall_nudged. B is 1 when crouched is set. probe_in_current returning no carry returns.
; Otherwise snap from water_current and set wall_nudged.
try_nudge_alt:
	xor a
	ld (wall_nudged),a
	ld b,a
	ld a,(crouched)
	or a
	jr z,nudge_alt_call
	inc b
nudge_alt_call:
	call probe_in_current
	ret nc
	call snap_current
wall_nudge_set:
	ld a,001h
	ld (wall_nudged),a
	ret
; Dir 1 and 2 step D. Dir 3 and 4 step E. Carry means every probe was blocked.
nudge_by_dir:
	ld a,(dir)
	dec a
	call dispatch_a

nudge_ways:
	defw nudge_x
	defw nudge_x
	defw nudge_y
	defw nudge_y
nudge_ways_end:
; Walking up or down: looks for a free place up to 4 pixels to the left, then to the
; right.
nudge_x:
	ld de,0ff00h
	ld b,004h
nudge_x_left:
	push bc
	call probe_keep
	pop bc
	jr nc,nudge_take
	dec d
	djnz nudge_x_left
	ld de,00100h
	ld b,004h
nudge_x_right:
	push bc
	call probe_keep
	pop bc
	jr nc,nudge_take
	inc d
	djnz nudge_x_right
	and a
	ret
; Walking to the side: up to 4 pixels up, then down.
nudge_y:
	ld de,000ffh
	ld b,004h
nudge_y_up:
	push bc
	call probe_keep
	pop bc
	jr nc,nudge_take
	dec e
	djnz nudge_y_up
	ld de,00001h
	ld b,004h
nudge_y_down:
	push bc
	call probe_keep
	pop bc
	jr nc,nudge_take
	inc e
	djnz nudge_y_down
	and a
	ret
; Try E = -4, then E = +4.
nudge_y_4:
	ld de,000fch
	call probe_keep
	jr nc,nudge_take
	ld de,00004h
	call probe_keep
	jr nc,nudge_take
	and a
	ret
; Clear the fraction bytes, add E to pos_y and D to pos_x, and set carry.
nudge_take:
	call clear_pos_frac
	ld a,(pos_y)
	add a,e
	ld (pos_y),a
	ld a,(pos_x)
	add a,d
	ld (pos_x),a
	scf
	ret
; Call probe_cell and restore DE.
probe_keep:
	push de
	call probe_cell
	pop de
	ret
; Add DE to pos_y and pos_x, set B when crouching, and jump to probe_ahead.
probe_cell:
	ld a,(pos_y)
	add a,e
	ld e,a
	ld a,(pos_x)
	add a,d
	ld d,a
	ld b,000h
	ld a,(player_state)
	cp act_crouch
	jr nz,probe_cell_go
	inc b
probe_cell_go:
	ld a,(dir)
	jp probe_ahead
; Clear the fraction bytes. water_current 0 returns. Otherwise water_current-1 selects a snap.
snap_current:
	call clear_pos_frac
	ld a,(water_current)
	or a
	ret z
snap_dispatch:
	dec a
	call dispatch_a

snap_ways:
	defw snap_pos_y
	defw snap_pos_y_m4
	defw snap_pos_x_p6
	defw snap_pos_x
snap_ways_end:
; Clear the fraction bytes and snap for dir-1.
snap_dir:
	call clear_pos_frac
	ld a,(dir)
	jr snap_dispatch
; pos_y becomes (pos_y & F8h) + 7, or + 5 when crouching.
snap_pos_y:
	ld a,(player_state)
	cp act_crouch
	ld a,(pos_y)
	jr z,snap_pos_y_crawl
	and 0f8h
	add a,007h
	ld (pos_y),a
	ret
snap_pos_y_crawl:
	and 0f8h
	add a,005h
	jr snap_pos_y_store
; pos_y becomes ((pos_y - 4) & F8h) + 7.
snap_pos_y_m4:
	ld a,(pos_y)
	sub 004h
	and 0f8h
	add a,007h
snap_pos_y_store:
	ld (pos_y),a
	ret
; pos_x becomes (pos_x + 6) & F8h.
snap_pos_x_p6:
	ld a,(pos_x)
	add a,006h
	jr snap_pos_x_store
; pos_x becomes pos_x & F8h.
snap_pos_x:
	ld a,(pos_x)
snap_pos_x_store:
	and 0f8h
	ld (pos_x),a
	ret
; 9841h. Set stand_wait to 4. A direction edge stores 1 at gait_wait, then gait_wait
; counts down. At 0, reload it from step_by_gait indexed by gait, advance
; step_count mod 4, and store step_pat[step_count] at step_frame. That byte being 0 or 2
; with player_state 09h calls noise_make and jumps to sfx_bucket.
step_done:
	ld hl,stand_wait
	ld (hl),004h
	ld hl,gait_wait
	ld a,(input_edge)
	and 00fh
	jr z,step_tick
	ld (hl),001h
step_tick:
	dec (hl)
	ret nz
	ld a,(gait)
	ld hl,step_by_gait
	call lookup_byte
	ld hl,gait_wait
	ld (hl),a
	ld a,(step_count)
	inc a
	and 003h
	ld (step_count),a
; 986Ah. Load step_frame from step_pat without stepping the index.
step_pat_load:
	ld a,(step_count)
	ld hl,step_pat
	call lookup_byte
	ld (step_frame),a
	or a
	jr z,step_pat_bucket
	cp 002h
	ret nz
step_pat_bucket:
	ld a,(player_state)
	cp act_bucket
	ret nz
	call noise_make
	jp sfx_bucket
; step_count cycles through the first four bytes. gait indexes from the third.
step_pat:
	defb 000h, 001h
step_by_gait:
	defb 002h, 001h, 004h, 005h, 005h, 006h, 00ah, 001h
; 9892h. The arms and legs of the inch: another picture every 3 frames, or at once with
; a new direction.
inch_pose:
	ld a,(input_edge)
	and 00fh
	jr nz,inch_pose_next
	ld hl,pose_wait
	ld a,(stopped)
	or a
	jr z,inch_pose_wait
	ld (hl),001h
	ret
inch_pose_wait:
	dec (hl)
	ret nz
	ld (hl),003h
inch_pose_next:
	ld b,0f8h
	ld hl,pose_id
	ld a,(hl)
	cp 00dh
	jr nc,inch_pose_put
	ld b,008h
inch_pose_put:
	add a,b
	ld (hl),a
	ret
; 98B8h. B is 1, or 0 when resume_state is 0. Copy that state_recs.
state_restore_hands:
	ld b,001h
	call state_pick_hands
	jr state_rec_put
; 98BFh. Back to the state that goes with what Snake holds: the Stinger, the binoculars,
; the box, the bucket, the crawl, a gun, or nothing. It sets player_state, op_id and
; gait from state_recs.
state_restore:
	call state_pick
; state_recs[B] is player_state, op_id, and gait.
; The cardboard box or the bucket clears hold. The binoculars store resume_state at op_id.
state_rec_put:
	ld hl,state_recs
	ld a,b
	add a,a
	add a,b
	call add_hl_a
	ld de,player_state
	ldi
	ldi
	ld a,(hl)
	ld (gait),a
	ld a,(equipped_item)
	cp equip_box
	jr z,state_rec_free
	cp equip_bucket
	jr z,state_rec_free
	cp equip_binoculars
	ret nz
	ld a,(resume_state)
	ld (op_id),a
	ret
state_rec_free:
	xor a
	ld (hold),a
	ret
; 98F0h. B is 6 when the stinger is held, 5 when the binoculars are equipped,
; 4 when the cardboard box is, 3 when the bucket is, and 2 when crouched is set.
; Otherwise B is 1 or 0 from resume_state.
state_pick:
	ld b,006h
	ld a,(equipped_weapon)
	cp weapon_stinger
	ret z
	dec b
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	dec b
	cp equip_box
	ret z
	dec b
	cp equip_bucket
	ret z
	dec b
	ld a,(crouched)
	or a
	ret nz
	dec b
; 990Eh. Leave B when resume_state is set. Otherwise decrement it.
state_pick_hands:
	ld a,(resume_state)
	or a
	ret nz
	dec b
	ret
; One record is player_state, op_id, gait. B is 0..6.
state_recs:
	defb act_stand, 000h, 000h
	defb act_armed, 001h, 000h
	defb act_crouch, 002h, 001h
	defb act_bucket, 00ah, 000h
	defb act_box, 00bh, 007h
	defb act_look, 000h, 000h
	defb act_stinger, 001h, 000h
; 992Ah. Store held_slot's B at resume_state.
save_held:
	call held_slot
	ld a,b
	ld (resume_state),a
	ret
; 9932h. B is 1 for the handgun, the submachine gun, the stinger, or the
; remote missile. Otherwise 0. state_pick catches the stinger before this.
held_slot:
	ld b,001h
	ld a,(equipped_weapon)
	dec a
	ret z
	dec a
	ret z
	sub 003h
	ret z
	dec a
	ret z
	dec b
	ret
; 9942h. Probe the cell ahead of dir. A free cell jumps to sfx_punch.
; A blocked cell calls hollow_wall_here, then ahead_tail, then noise_make, which
; stores 4 at noise_wait while phase is below 2. Punching the fence on
; zone 00 screen 02 took that path.
test_ahead:
	call ahead_pos
	push hl
	call ahead_tile
	pop de
	jr nc,ahead_free
	call hollow_wall_here_far
	call ahead_tail
	jp noise_make
; 9955h. Carry clear plays sfx_blocked. Carry set plays song 47h.
ahead_tail:
	jp nc,sfx_blocked
	jp sfx_hollow_wall
ahead_free:
	jp sfx_punch
; 995Eh. HL is pos_y and pos_x plus the dir_off pair for dir.
ahead_pos:
	ld hl,dir_off
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(pos_y)
	add a,(hl)
	ld e,a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	ld d,a
	ex de,hl
	ret
; 9976h. Dir 1 tests HL with map_blocked. Any other dir jumps to column_blocked.
ahead_tile:
	ld a,(dir)
	dec a
	jp z,map_blocked
	jp column_blocked
; Signed pos_y, pos_x added for dir 1..4.
dir_off:
	defb 0e2h, 000h
	defb 002h, 0feh
	defb 0e7h, 0f6h
	defb 0e7h, 00ah
; 9988h. under_camo set returns unless expose is 20h, which clears it.
; in_car or edge_id set returns. Otherwise page bank 1E and walk the spans.
scan_spans:
	ld hl,under_camo
	ld a,(hl)
	or a
	jr z,scan_go
	ld a,(expose)
	cp 020h
	ret nz
	ld (hl),000h
scan_go:
	ld a,(in_car)
	or a
	ret nz
	ld a,(edge_id)
	or a
	ret nz
	call page_a000_1e
	call walk_spans
	jp page_123
; 99AAh. Dir 3 and 4 return. gfx_id 0 returns when in_no_crawl_rect hits, then takes
; the list of the zone in crawl_spans. Otherwise the list is room_crawl_spans.
; FFh ends it. A record that sets player_state to act_span stops the walk.
; gfx_id 0 steps 6 bytes. Any other gfx_id steps 7. gfx 31's four
; records are all screen 0, crawl spans under the corridor.
walk_spans:
	ld a,(dir)
	cp 003h
	ret nc
	ld hl,bank_1d_1e.room_crawl_spans
	ld a,(gfx_id)
	or a
	jr nz,walk_spans_loop
	call in_no_crawl_rect
	ret c
	ld a,(pager_index)
	ld hl,bank_1d_1e.crawl_spans
	call lookup_word
walk_spans_loop:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	call match_span
	pop hl
	ld a,(player_state)
	cp act_span
	ret z
	ld a,(gfx_id)
	or a
	ld a,006h
	jr z,walk_spans_next
	inc a
walk_spans_next:
	call add_hl_a
	jr walk_spans_loop
; 99E3h. The screen byte must match. A set gfx_id must also match the first byte.
; The next byte is stored at crawl_mode. pos_y must sit in the following range, and
; pos_x between the two bytes after that. A hit stores that range at crawl_range,
; sets player_state to act_span and op_id to 2, and clears hold. A height below
; 8 also clears pos_x_frac and stores the record's pos_x base.
match_span:
	ld a,(gfx_id)
	or a
	jr z,span_screen
	cp (hl)
	ret nz
	inc hl
span_screen:
	ld a,(screen_id)
	cp (hl)
	ret nz
	inc hl
	ld a,(hl)
	ld (crawl_mode),a
	inc hl
	ld a,(hl)
	or a
	ld a,(pos_y)
	jr z,span_pos_y
	cp (hl)
	ret c
span_pos_y:
	ld e,(hl)
	inc hl
	sub 008h
	jr nc,span_pos_y_low
	xor a
span_pos_y_low:
	cp (hl)
	ret nc
	ld d,(hl)
	ld a,(expose_side)
	or a
	jr nz,span_pos_x
	ld a,(pos_y)
	sub 020h
	jr nc,span_dir
	xor a
span_dir:
	cp e
	ld a,(dir)
	jr c,span_dir_down
	dec a
	ret nz
	jr span_pos_x
span_dir_down:
	cp 002h
	ret nz
span_pos_x:
	inc hl
	ld a,(hl)
	inc hl
	sub (hl)
	ld b,a
	ld a,(pos_x)
	cp b
	ret c
	ld a,b
	add a,(hl)
	add a,(hl)
	ld b,a
	ld a,(pos_x)
	cp b
	ret nc
	ld (crawl_range),de
	ld a,act_span
	ld (player_state),a
	ld a,002h
	ld (op_id),a
	xor a
	ld (crawl_crossed),a
	ld (hold),a
	ld a,(hl)
	cp 008h
	ret nc
	xor a
	ld (pos_x_frac),a
	dec hl
	ld a,(hl)
	ld (pos_x),a
	ret
; 9A5Bh. Walk 6-byte rects at BE92h. Carry when pos_y/pos_x is inside one.
in_no_crawl_rect:
	ld hl,bank_1d_1e.no_crawl_rects
in_no_crawl_rect_loop:
	ld a,(hl)
	cp 0ffh
	jr z,rect_miss
	push hl
	call rect_hit
	pop hl
	ret c
	ld de,00006h
	add hl,de
	jr in_no_crawl_rect_loop
; 9A6Fh. Carry when pager, screen, and both axes sit inside this rect.
rect_hit:
	ld a,(pager_index)
	cp (hl)
	jr nz,rect_miss
	inc hl
	ld a,(screen_id)
	cp (hl)
	jr nz,rect_miss
	inc hl
	ld a,(pos_y)
	cp (hl)
	jr c,rect_miss
	inc hl
	cp (hl)
	jr nc,rect_miss
	inc hl
	ld a,(pos_x)
	cp (hl)
	jr c,rect_miss
	inc hl
	cp (hl)
	jr nc,rect_miss
	scf
	ret
rect_miss:
	and a
	ret
; 9A96h. Page bank 06, call bank_06.floor_sound_tick, bank_06.pusher_shove, and bank_06.floor_sound_natural, and restore banks 1–3.
floor_tick:
	call page_a000_06
	call bank_06.floor_sound_tick
	call bank_06.pusher_shove
	call bank_06.floor_sound_natural
	jp page_123
; 9AA5h. Zanzibar B2 only: the dive, the depth of the water, and the oxygen.
water_tick:
	ld a,(pager_index)
	cp zone_zanzibar_b2
	ret nz
	call toggle_diving
	call apply_tile
	jp oxygen_tick
; 9AB4h. diving set clears on a trigger edge. diving clear sets when trigger B
; is held and trigger A rises.
toggle_diving:
	ld hl,diving
	ld a,(hl)
	or a
	jr z,diving_begin
	ld a,(input_edge)
	and 030h
	ret z
	ld (hl),000h
	ret
diving_begin:
	ld a,(input)
	and 020h
	ret z
	ld a,(input_edge)
	and 010h
	ret z
	ld (hl),001h
	ret
; 9AD3h. B is the previous tile_kind. A new kind slides and runs drift_off_screen.
; A new kind of 0 with a previous kind loads a handler record.
apply_tile:
	ld hl,tile_kind
	ld a,(hl)
	push af
	call classify_tile
	pop bc
	push bc
	call tile_change
	pop bc
	ld a,(tile_kind)
	or a
	jr z,tile_clear
	call current_tick
	jp drift_off_screen
tile_clear:
	ld a,b
	or a
	ret z
	jp state_restore_hands
; 9AF3h. Tile at pos_y/pos_x. 90h..B3h stores 1, B8h..DBh stores 2, otherwise 0.
; edge_id, gfx_id, in_car, screen 07h, and screen 10h leave it 0.
; diving set increments the result. HL enters as tile_kind.
classify_tile:
	xor a
	ld (hl),a
	ld a,(edge_id)
	or a
	ret nz
	ld a,(gfx_id)
	or a
	ret nz
	ld a,(in_car)
	or a
	ret nz
	ld a,(screen_id)
	cp 007h
	ret z
	cp 010h
	ret z
	call load_pos_hl
	call tile_at
	ld hl,tile_kind
	cp 090h
	ret c
	cp 0b4h
	jr c,classify_tile_deep
	cp 0b8h
	ret c
	cp 0dch
	ret nc
	ld a,002h
	jr classify_tile_put
classify_tile_deep:
	ld a,001h
classify_tile_put:
	ld (hl),a
	ld a,(diving)
	or a
	ret z
	inc (hl)
	ret
; 9B31h. B is the previous tile_kind. A new kind of at least 2 that is
; greater stores 1 at gauge_on, calls oxygen_frame_draw, and jumps to oxygen_gauge_draw.
; A new kind below 2 with a previous kind of at least 4 calls gauge_area_clear,
; copies player_oxygen_max to player_oxygen, stores 40h at oxygen_drawn, and clears gauge_on.
tile_change:
	ld a,(tile_kind)
	cp 002h
	jr c,oxygen_off
	cp b
	ret z
	ccf
	ret nc
	ld a,001h
	ld (gauge_on),a
	call oxygen_frame_draw
	jp oxygen_gauge_draw
oxygen_off:
	dec b
	dec b
	ld a,001h
	cp b
	ret nc
	call gauge_area_clear
	ld a,(player_oxygen_max)
	ld (player_oxygen),a
	ld a,040h
	ld (oxygen_drawn),a
	xor a
	ld (gauge_on),a
	ret
; 9B60h. tile_kind below 2 stores 10h at oxygen_wait. Otherwise oxygen_wait counts
; down and reloads 10h. player_oxygen nonzero counts down by 2 and jumps to
; oxygen_gauge_draw. player_oxygen 0 drops player_health and jumps to life_bar_draw.
oxygen_tick:
	ld hl,oxygen_wait
	ld a,(tile_kind)
	cp 002h
	jr c,oxygen_wait_put
	dec (hl)
	ret nz
	ld (hl),010h
	ld hl,player_oxygen
	ld a,(hl)
	or a
	jr z,oxygen_drown
	dec (hl)
	dec (hl)
	jp oxygen_gauge_draw
oxygen_drown:
	call life_lose_2
	jp life_bar_draw
; 9B80h. Subtract 2 from player_health. F0h or above stores 0. A remaining
; level returns. call_heal_auto leaving it 0 stores act_death and jumps
; to bgm_death.
life_lose_2:
	ld hl,player_health
	dec (hl)
	dec (hl)
	ld a,(hl)
	cp 0f0h
	jr c,life_lose_test
	xor a
	ld (hl),a
life_lose_test:
	ld a,(player_health)
	or a
	ret nz
	call call_heal_auto
	ld a,(player_health)
	or a
	ret nz
	ld a,act_death
	ld (player_state),a
	jp bgm_death
oxygen_wait_put:
	ld (hl),010h
	ret
; 9BA4h. The current of the water on Zanzibar B2 carries Snake: 4 pixels a frame, 2 in
; shallow water, 4 there too with item 6 in hand, which does not exist.
current_tick:
	call water_current_find_far_b
	ld a,(tile_kind)
	or a
	ret z
	ld de,00400h
	ld a,(equipped_item)
	cp equip_empty6
	jr z,current_push
	ld a,(tile_kind)
	dec a
	jr nz,current_push
	ld d,002h
current_push:
	ld a,(water_current)
	or a
	ret z
	dec a
	call dispatch_a

current_dirs:
	defw current_up
	defw current_down
	defw current_left
	defw current_right
current_dirs_end:
current_up:
	call negate_de
current_down:
	jp add_pos_y
current_left:
	call negate_de
current_right:
	jp add_pos_x
; 9BDBh. Page bank 06, call bank_06.water_current_find, and restore banks 1–3.
water_current_find_far:
	call page_a000_06
	call bank_06.water_current_find
	jp page_123
; 9BE4h. With people behind him, Snake's last 16 places are kept, the newest first. They
; walk where he walked.
pos_log_add:
	ld a,(follow_mode)
	or a
	ret z
	push de
	ld hl,pos_log+02ch
	ld de,pos_log+02fh
	ld bc,0002dh
	lddr
	pop de
	ld hl,pos_log
	ld (hl),e
	inc hl
	ld (hl),d
	inc hl
	ld a,(dir)
	ld (hl),a
	ret
; 9C02h. Floors that give way under Snake, on prison B3, prison B1 and in room 38h. The
; mouse goes down with a sound. Snake with the B1 ration in his hand, not frozen, fills
; the acid with its chocolate and can pass from then on. Otherwise he sinks (act_sink).
sink_step:
	ld a,(gfx_id)
	cp 038h
	jr nz,sink_step_map
	ld hl,bank_06.sink_grids_room_38
	ld a,(screen_id)
	dec a
	jr z,sink_step_test
sink_step_map:
	ld a,(pager_index)
	cp zone_prison_b3
	ld hl,bank_06.sink_grids_b3
	jr z,sink_step_map_only
	ld hl,bank_06.sink_grids_b1
	cp zone_prison_b1
	ret nz
sink_step_map_only:
	ld a,(gfx_id)
	or a
	ret nz
sink_step_test:
	xor a
	ld (sink_hit),a
	call page_a000_06
	call sink_scan
	call page_123
	ld a,(sink_hit)
	or a
	ret z
	bit 1,a
	call nz,mouse_sinks
	ld a,(sink_hit)
	rra
	ret nc
	ld a,(equipped_item)
	cp equip_ration1
	jr nz,sink_step_down
	ld a,(frozen)
	or a
	jr z,acid_fill
sink_step_down:
	ld a,act_sink
	ld (player_state),a
	ld a,(resume_state)
	and 001h
	ld (op_id),a
	ret
; 9C5Eh. Clear the shots actor's kind and play sfx_sinking. Kind 8 was in
; the prison box.
mouse_sinks:
	xor a
	ld (shots),a
	jp sfx_sinking
; 9C65h. The chocolate goes into the acid: the flag, the picture, one ration less.
acid_fill:
	call sfx_acid_fill
	call acid_mark
	call acid_fill_draw
	call ration_spend
	ld hl,story_flags+(story_acid_filled>>3)
	set 7-(story_acid_filled&7),(hl)
	ld hl,story_flags+(story_acid_ahead>>3)
	res 7-(story_acid_ahead&7),(hl)
	ret
; 9C7Ch. One B1 ration goes into the acid. The last one also leaves his hand and the
; HUD.
ration_spend:
	ld hl,rec_ration1
	ld a,(hl)
	or a
	ret z
	push hl
	ld a,(equipped_item)
	call equip_spend
	ld a,(equipped_item)
	call equip_is_empty
	pop hl
	ret nc
	xor a
	ld (hl),a
	ld (equipped_item),a
	ld hl,0d8a4h
	jp hud_slot_blank
; 9C9Ch. B's low nibble. 0 calls b1_acid_filled_mark. The nibble selects a D7xxh bit,
; then nibble + 70h calls set_pin with banks 1–3 mapped.
acid_mark:
	push bc
	push de
	ld a,b
	and 00fh
	or a
	call z,b1_acid_filled_mark
	push af
	call acid_mark_story
	pop af
	add a,070h
	call page_123
	call set_pin
	call page_a000_06
	pop de
	pop bc
	ret
; 9CB8h. 0 sets story_acid_filled_0. 1 sets story_acid_filled_1.
; 2 sets story_acid_filled_2: it shares acid_mark_bit_0, which is bit 0 of either byte.
acid_mark_story:
	cp 003h
	ret nc
	or a
	jr nz,acid_mark_other
	ld hl,story_flags+(story_acid_filled_0>>3)
acid_mark_bit_0:
	set 7-(story_acid_filled_0&7),(hl)
	ret
acid_mark_other:
	ld hl,story_flags+(story_acid_filled_1>>3)
	dec a
	jr nz,acid_mark_bit_0
	set 7-(story_acid_filled_1&7),(hl)
	ret
; 9CCDh. Clear bit 7 of pin_flags+1 and set story_b1_acid_filled.
b1_acid_filled_mark:
	push hl
	ld hl,pin_flags+1
	res 7,(hl)
	ld hl,story_flags+(story_b1_acid_filled>>3)
	set 7-(story_b1_acid_filled&7),(hl)
	pop hl
	ret
; 9CDAh. B's high nibble indexes BD1Bh in bank 06. B and C are the two
; bytes there. Draw that grid and restore banks 1–3.
acid_fill_draw:
	ld a,b
	rra
	rra
	rra
	rra
	and 00fh
	ld hl,bank_06.sink_tiles
	call page_a000_06
	call lookup_word
	ld b,(hl)
	inc hl
	ld c,(hl)
	inc hl
	call grid_lmmm2_page_00
	jp page_123
; 9CF4h. Walk 4-byte records at HL until FFh. screen_id must match.
; sink_box takes B and DE from the record. sink_hit 0 steps to the next.
; Otherwise B's low nibble + 70h calls test_pin. A nonzero sink_hit after that
; call is returned and the byte is cleared.
sink_scan:
	ld a,(hl)
	cp 0ffh
	ret z
	push hl
	ld a,(screen_id)
	cp (hl)
	jr nz,sink_next
	inc hl
	ld b,(hl)
	push bc
	inc hl
	ld e,(hl)
	inc hl
	ld d,(hl)
	push de
	call sink_box
	pop de
	pop bc
	ld hl,sink_hit
	ld a,(hl)
	or a
	jr z,sink_next
	ld a,b
	and 00fh
	add a,070h
	push bc
	push de
	call page_123
	call test_pin
	call page_a000_06
	pop de
	pop bc
	pop hl
	ld hl,sink_hit
	ld a,(hl)
	ld (hl),000h
	ret nz
	ld (hl),a
	ret
sink_next:
	pop hl
	ld de,00004h
	add hl,de
	jr sink_scan
; 9D36h. B's high nibble, minus 3 when it is at least 3, picks a pair from
; box_off. Test pos_y/pos_x with B = 1. Kind 8 at shots then tests that
; actor's pos_y and pos_x with B = 2, or 3 when sink_hit is already set.
sink_box:
	ld a,b
	rra
	rra
	rra
	rra
	and 00fh
	cp 003h
	jr c,sink_box_test
	sub 003h
sink_box_test:
	add a,a
	ld hl,box_off
	call add_hl_a
	push hl
	push de
	ld a,(pos_y)
	ld (scratch+010h),a
	ld a,(pos_x)
	ld (scratch+011h),a
	ld b,001h
	call hit_box
	pop de
	pop hl
	ld a,(shots)
	cp fired_mouse
	ret nz
	ld a,(shots+actor.pos_y)
	ld (scratch+010h),a
	ld a,(shots+actor.pos_x)
	ld (scratch+011h),a
	ld a,(sink_hit)
	or a
	ld b,002h
	jr z,hit_box
	inc b
; 9D7Ah. Store B at sink_hit when scratch+010h is at least E and scratch+011h + 2 is at
; least D, and after box_grow, scratch+010h is below E and scratch+011h - 2 is below D.
hit_box:
	ld a,(scratch+010h)
	cp e
	ret c
	ld a,(scratch+011h)
	add a,002h
	cp d
	ret c
	call box_grow
	ld a,(scratch+010h)
	cp e
	ret nc
	ld a,(scratch+011h)
	sub 002h
	cp d
	ret nc
	ld a,b
	ld (sink_hit),a
	ret
; Add the box_off pair at HL to DE.
box_grow:
	ld a,e
	add a,(hl)
	ld e,a
	inc hl
	ld a,d
	add a,(hl)
	ld d,a
	ret
; Added to DE. High nibbles 0 and 3, 1 and 4, 2 and 5 share a pair.
box_off:
	defb 020h, 028h
	defb 020h, 020h
	defb 018h, 020h
; 9DA8h. Page bank 06, call belt_scan, and restore banks 1–3.
belt_scan_far:
	call page_a000_06
	call bank_06.belt_scan
	jp page_123
; 9DB1h. Call flames_load, page bank 06, call bank_06.discard_start, and restore banks 1–3.
discard_start_far:
	call flames_load
	call page_a000_06
	call bank_06.discard_start
	jp page_123
; 9DBDh. Stores save_medium: bit 0 with a disk drive, bit 1 with the SRAM cartridge.
save_medium_find:
	ld b,000h
	ld a,(H_PHYD)
	cp 0c9h
	jr z,save_medium_sram
	inc b
save_medium_sram:
	ld a,(sram_id)
	inc a
	jr z,save_medium_put
	set 1,b
save_medium_put:
	ld a,b
	ld (save_medium),a
	ret
; 9DD4h. Looks for the SRAM cartridge in every slot and subslot: 59h, 5Ah at 4010h.
; sram_id is its slot, or FFh.
sram_find:
	ld bc,00400h
	ld hl,EXPTBL
sram_find_loop:
	push bc
	push hl
	ld a,(hl)
	bit 7,a
	jr nz,sram_find_expanded
	ld a,c
	call sram_test
	jr sram_find_next
sram_find_expanded:
	call sram_find_sub
sram_find_next:
	pop hl
	pop bc
	ret c
	inc hl
	inc c
	djnz sram_find_loop
	ld a,0ffh
	ld (sram_id),a
	ret
; 9DF7h. A keeps bit 7. C is the primary slot. Try four subslots.
sram_find_sub:
	and 080h
	or c
	ld b,004h
sram_find_sub_loop:
	push bc
	call sram_test
	pop bc
	ret c
	add a,004h
	djnz sram_find_sub_loop
	ret
; 9E07h. Carry when RDSLT of 4010h is 59h and 4011h is 5Ah. The slot id
; stays at sram_id.
sram_test:
	ld (sram_id),a
	ld hl,04010h
	call RDSLT
	cp 059h
	jr nz,sram_test_no
	ld hl,04011h
	ld a,(sram_id)
	call RDSLT
	cp 05ah
	jr nz,sram_test_no
	ld a,(sram_id)
	scf
	ret
sram_test_no:
	ld a,(sram_id)
	and a
	ret
; 9E2Bh. Clear page with D = 1, open the frame, and show it.
; cell0 = 01h, cell1 = 07h. phase, vram_page, and pager_index are 0.
; frame_done is 1, dot_wait is 1Ch, and radar_count is 5. Ends at radar_show.
open_room:
	ld d,001h
	call clear_page
	call glyph_rows
	call menu_colors
	call panel_load
	call play_area_fill_99
	call screen_on
	call start_picture_draw
	call zone_tiles_load
	call hud_tiles_load
	call bar_names_load
	ld hl,00701h
	ld (cell0),hl
	ld hl,brooch_frame
	ld (hl),002h
	ld hl,pin_flags+1
	set 7,(hl)
	ld hl,00000h
	ld (phase),hl
	xor a
	ld (vram_page),a
	ld (pager_index),a
	ld (exterior_colors),a
	ld (area_music),a
	inc a
	ld (frame_done),a
	ld a,01ch
	ld (dot_wait),a
	ld a,005h
	ld (radar_count),a
	call figure_store_load
	call init_play_far
	call load_story
	call reset_room
	call new_screen_door
	ld hl,08a80h
	ld (checkpoint+save.pos_y),hl
	jp radar_show
; 9E94h. area_song becomes FFFFh and entry_door becomes FFh. Fills 7 bytes at pins_taken,
; then the room calls, ending at place_followers_far.
reset_room:
	ld a,(opening_on)
	or a
	call z,shot_sprites_load
	ld hl,0ffffh
	ld (area_song),hl
	xor a
	ld (alert_sting_over),a
	dec a
	ld (entry_door),a
	ld hl,pins_taken
	ld bc,00007h
	call fill_byte
	call card_drops_init
	call car_state_clear_far
	call cars_load_far
	call snake_egg_restore
	call owl_egg_restore
	call brooch_restore
	call cold_restore
	call acid_flags_to_pins
	call codec_slots_init_far
	call clear_sprites
	call screen_colors_load
	call radar_pictures_load
	call load_zone_map
	call load_spawns_far
	call bosses_load_far
	call save_checkpoint
	jp place_followers_far
; 9EE5h. With the snake egg: snake_egg_state goes back to 1 with 80h in its wait, or,
; once story_snake_hatched is set, to 3 with the loose snake at its start.
snake_egg_restore:
	ld a,(rec_snake_egg)
	or a
	ret z
	ld hl,snake_egg_state
	ld a,(story_flags+(story_snake_hatched>>3))
	bit 7-(story_snake_hatched&7),a
	jr nz,snake_egg_restore_new
	ld (hl),001h
	inc hl
	ld (hl),080h
	inc hl
	ld (hl),000h
	ret
snake_egg_restore_new:
	ld (hl),003h
	jp loose_snake_start_far
; 9F02h. With the owl egg: owl_egg_state is 4 once story_owl_hatched is set, otherwise
; 1. owl_egg_wait is 0100h either way.
owl_egg_restore:
	ld a,(rec_owl_egg)
	or a
	ret z
	ld hl,owl_egg_state
	ld a,(story_flags+(story_owl_hatched>>3))
	bit 7-(story_owl_hatched&7),a
	jr z,owl_egg_restore_new
	ld b,004h
	ld de,00100h
	jr owl_egg_restore_put
owl_egg_restore_new:
	ld b,001h
	ld de,00100h
owl_egg_restore_put:
	ld (hl),b
	inc hl
	ld (hl),e
	inc hl
	ld (hl),d
	ret
; 9F23h. With the brooch: story_brooch_hot gives the sauna key again with 0200h in
; brooch_wait, story_brooch_cold the freezer key with 4000h. Neither is the plain
; brooch, frame 2.
brooch_restore:
	ld a,(rec_brooch)
	or a
	ret z
	ld hl,brooch_frame
	ld a,(story_flags+(story_brooch_hot>>3))
	bit 7-(story_brooch_hot&7),a
	jr nz,brooch_restore_hot
	bit 7-(story_brooch_cold&7),a
	jr nz,brooch_restore_cold
	ld (hl),002h
	ld hl,brooch_step_wait
	ld (hl),010h
	ret
brooch_restore_cold:
	ld (hl),000h
	ld hl,04000h
	ld (brooch_wait),hl
	ret
brooch_restore_hot:
	ld (hl),004h
	ld hl,00200h
	ld (brooch_wait),hl
	ret
; 9F50h. story_cold_cured set returns. Bit 3 clear returns. Otherwise cold_on
; is 1 and sneeze_wait is 0080h.
cold_restore:
	ld a,(story_flags+(story_cold_cured>>3))
	bit 7-(story_cold_cured&7),a
	ret nz
	bit 7-(story_cold_caught&7),a
	ret z
	ld hl,cold_on
	ld (hl),001h
	ld hl,00080h
	ld (sneeze_wait),hl
	ret
; 9F65h. Copies story_acid_filled_0, 1 and 2 to pin_flags indexes 70h, 71h and 72h.
acid_flags_to_pins:
	ld hl,pin_flags+14
	ld a,(story_flags+(story_acid_filled_0>>3))
	rra
	jr nc,acid_flags_to_pins_2
	set 7,(hl)
acid_flags_to_pins_2:
	ld a,(story_flags+(story_acid_filled_2>>3)) ; acid_filled_2, then acid_filled_1
	rra
	jr nc,acid_flags_to_pins_1
	set 5,(hl)
acid_flags_to_pins_1:
	rra
	ret nc
	set 6,(hl)
	ret
; 9F7Dh. edge_id set returns. tile_kind is stored at water_depth, clamped to 2.
; A changed value jumps to sfx_water.
water_depth_set:
	ld a,(edge_id)
	or a
	ret nz
	ld hl,water_depth
	ld a,(tile_kind)
	cp 002h
	jr c,water_depth_put
	ld a,002h
water_depth_put:
	cp (hl)
	ret z
	ld (hl),a
	jp sfx_water
; 9F94h. cold_on 0, phase set, stopped clear, or busy set returns. tile_kind
; set stores 0004h at sneeze_wait. Otherwise sneeze_wait counts down, reloads 0100h,
; and increments sneeze_noise_due. sneeze_noise_due already 1 calls noise_make and clears it.
sneeze_tick:
	ld a,(cold_on)
	or a
	ret z
	ld a,(phase)
	or a
	ret nz
	ld a,(stopped)
	or a
	ret z
	ld a,(busy)
	or a
	ret nz
	ld a,(tile_kind)
	or a
	jr nz,sneeze_hold_off
	ld a,(sneeze_noise_due)
	dec a
	jr z,sneeze_heard
	ld hl,(sneeze_wait)
	dec hl
	ld (sneeze_wait),hl
	ld a,l
	or h
	ret nz
	ld hl,00100h
	ld (sneeze_wait),hl
	ld hl,sneeze_noise_due
	inc (hl)
	ld a,(pos_y)
	ld e,a
	ld a,(pos_x)
	ld d,a
	call say_achoo_123
	jp sfx_sneeze
sneeze_hold_off:
	ld hl,00004h
	ld (sneeze_wait),hl
	ret
sneeze_heard:
	call noise_make
	ld hl,sneeze_noise_due
	ld (hl),000h
	ret
; 9FE6h. act_dying returns. hurt_flash set returns. Otherwise hurt_flash becomes 1
; and hurt_flash_left becomes 10h.
hurt_flash_start:
	ld a,(player_state)
	cp act_dying
	ret z
	ld hl,hurt_flash
	ld a,(hl)
	or a
	ret nz
	inc (hl)
	inc hl
	ld (hl),010h
	ret
; 9FF7h. hurt_flash 0 returns. Otherwise hurt_flash_left counts down, and 0 clears hurt_flash.
hurt_flash_tick:
	ld hl,hurt_flash
	ld a,(hl)
	or a
	ret z
	inc hl
	dec (hl)
	ret nz

; --- bank 3 @ A000h ---

	dec hl
	ld (hl),000h
	ret
; list_lmmm positions and tile ids. FEh starts the next position. FFh ends.
; Mode 6 draws the three rows: CONTINUE, SAVE then tile F0h then LOAD, and END.
; continue_menu_move steps continue_row through them. 0 reopens the room, 1 enters the save
; menu, and 2 returns to mode 0.
open_tiles:
	defb 040h, 060h
	defb 00dh, 019h, 018h, 01eh, 013h, 018h, 01fh, 00fh
	defb 0feh
	defb 040h, 070h
	defb 01dh, 00bh, 020h, 00fh, 0f0h, 016h, 019h, 00bh, 00eh
	defb 0feh
	defb 040h, 080h
	defb 00fh, 018h, 00eh
	defb 0ffh
; A021h. Copied to C2A0h, where irq_src calls it. Tells the two VDP interrupts
; apart and keeps the raster split. The port pair comes from the word at 0006h.
; No carry is the vertical blank (S#0 bit 7): the caller runs the tick. Carry is
; the line interrupt (S#1 bit 0), or neither.
; With split_on set, the vertical blank turns the sprites on (R#8 bit 1), shows
; page 0 (R#2 = 1Fh), scrolls it (R#23), and sets the line interrupt (R#19) to
; line B4h of the screen, where the panel starts. The line interrupt then turns
; the sprites off and shows page 1 unscrolled, which is the panel.
irq_status_src:
	ld hl,(00006h)
	inc h
	inc l
	ld c,h
	ld a,001h
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	ld b,a
	xor a
	ld c,h
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	rla
	jr nc,stat_low
	ld a,(split_on)
	and a
	ret z
	ld c,h
	ld a,(RG8SAV)
	and 0fdh
	out (c),a
	ld a,088h
	out (c),a
	ld a,01fh
	out (c),a
	ld a,082h
	out (c),a
	ld c,h
	ld a,(seq_id)
	sub 002h
	cp 003h                 ; steps 2 to 4 do not scroll, and split at line BCh
	ld a,(RG23SAV)
	ld b,a
	jr nc,stat_out
	xor a
	ld b,008h
stat_out:
	out (c),a
	ld a,097h
	out (c),a
	ld a,0b4h
	add a,b
	jr nz,stat_reg
	inc a
stat_reg:
	out (c),a
	ld a,093h
	out (c),a
	xor a
	ret
stat_low:
	ld a,b                  ; S#1
	rra
	ccf
	ret c
	ld a,(split_on)
	and a
	jr z,stat_carry
stat_wait:                      ; S#2 bit 5: wait for the horizontal blank
	ld c,h
	ld a,002h
	out (c),a
	ld a,08fh
	out (c),a
	ld c,l
	in a,(c)
	bit 5,a
	jr z,stat_wait
	ld c,h
	ld a,(RG8SAV)
	or 002h
	out (c),a
	ld a,088h
	out (c),a
	ld a,03fh
	out (c),a
	ld a,082h
	out (c),a
	xor a
	out (c),a
	ld a,097h
	out (c),a
stat_carry:
	scf
	ret
; A0B6h. Copied to irq_ram. Calls the status routine at C2A0h. Carry
; returns through RDVDP. paused clear counts down song_wait, death_wait_left, and anthem_wait.
; sound_busy 0 pages banks 10h–13h and calls 4006h. game_step_busy 0 pages bank 3Fh,
; calls B800h, then pages bank 03h.
irq_src:
	di
	call irq_status_ram
	jr nc,irq_tick
	call RDVDP
	ei
	ret
irq_tick:
	ld a,(paused)
	and a
	jr nz,irq_sound
	ld hl,song_wait
	ld a,(hl)
	and a
	jr z,irq_death_wait
	dec (hl)
irq_death_wait:
	ld hl,(death_wait_left)
	ld a,l
	or h
	jr z,irq_anthem_wait
	dec hl
	ld (death_wait_left),hl
irq_anthem_wait:
	ld hl,(anthem_wait)
	ld a,h
	or l
	jr z,irq_anthem_wait_put
	dec hl
irq_anthem_wait_put:
	ld (anthem_wait),hl
irq_sound:
	ld hl,sound_busy
	ld a,(hl)
	and a
	jr nz,irq_ret
	inc (hl)
	ld a,010h
	ld (05000h),a
	inc a
	ld (07000h),a
	inc a
	ld (09000h),a
	inc a
	ld (0b000h),a
	ei
	call bank_10_11_12_13.entry_tick
	di
	xor a
	ld (sound_busy),a
	di
	ld hl,bank_4000
	ld a,(hl)
	ld (05000h),a
	inc hl
	ld a,(hl)
	ld (07000h),a
	inc hl
	ld a,(hl)
	ld (09000h),a
	inc hl
	ld a,(hl)
	ld (0b000h),a
	ld hl,game_step_busy
	ld a,(hl)
	and a
	jr nz,irq_ret
	inc (hl)
	ei
	ld a,03fh
	ld (0b000h),a
	ld (bank_a000),a
	call bank_3e_3f.debug_menu
	ld a,003h
	ld (0b000h),a
	ld (bank_a000),a
	jr c,game_step_end
	call input_poll_far
	call mode_dispatch
game_step_end:
	xor a
	ld (game_step_busy),a
irq_ret:
	call RDVDP
	ei
	ret
; A14Bh. Copied to C340h. Pages banks 10h–13h, calls 4003h, restores the
; mapper bytes at bank_4000, and returns.
sound_play_src:
	di
	push hl
	push de
	push bc
	push ix
	push af
	ld a,010h
	ld (05000h),a
	inc a
	ld (07000h),a
	inc a
	ld (09000h),a
	inc a
	ld (0b000h),a
	pop af
	push af
	call bank_10_11_12_13.entry_play
	ld hl,bank_4000
	ld a,(hl)
	ld (05000h),a
	inc hl
	ld a,(hl)
	ld (07000h),a
	inc hl
	ld a,(hl)
	ld (09000h),a
	inc hl
	ld a,(hl)
	ld (0b000h),a
	pop af
	pop ix
	pop bc
	pop de
	pop hl
	ei
	ret
; A186h. Copied to C000h. Pages banks 10h–13h, calls 4000h, restores the
; mapper bytes at bank_4000, and returns.
sound_reset_src:
	di
	push hl
	push de
	push bc
	push af
	ld a,010h
	ld (05000h),a
	inc a
	ld (07000h),a
	inc a
	ld (09000h),a
	inc a
	ld (0b000h),a
	call bank_10_11_12_13.entry_reset
	ld hl,bank_4000
	ld a,(hl)
	ld (05000h),a
	inc hl
	ld a,(hl)
	ld (07000h),a
	inc hl
	ld a,(hl)
	ld (09000h),a
	inc hl
	ld a,(hl)
	ld (0b000h),a
	pop af
	pop bc
	pop de
	pop hl
	ei
	ret
; A1BBh. Clear CA58h. stand_wait, gait_wait, and stoop_left become 1. player_state and
; op_id become 0. last_dir is 0303h, expose is 20h, and smoke_wait is 80h.
stand_reset:
	xor a
	ld (0ca58h),a
	inc a
	ld (stand_wait),a
	ld (gait_wait),a
	ld (stoop_left),a
	xor a
	call set_handler
	ld hl,00303h
	ld (last_dir),hl
	ld a,020h
	ld (expose),a
	ld a,080h
	ld (smoke_wait),a
	ret
; A1DEh. act_dying, a handler at least act_death, or equipped_item 2 returns.
; Otherwise run the handler, the tile and zone checks, and floor_tick.
live_step:
	call dispatch_handler
	ld a,(player_state)
	cp act_dying
	ret z
	cp act_death
	ret nc
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	call ground_tick_far
	call bar_tick
	call water_tick
	call water_depth_set
	call sneeze_tick
	call hurt_flash_tick
	call sink_step
	call set_hidden
	jp floor_tick
; A20Bh. busy set returns. player_state selects one of 29 handlers.
dispatch_handler:
	ld a,(busy)
	or a
	ret nz
	ld a,(player_state)
	call dispatch_a

player_states:
	defw stand_tick
	defw armed_tick
	defw crouch_tick
	defw punch_tick
	defw handler_ret
	defw stand_up_tick
	defw stoop_tick
	defw stinger_tick
	defw throw_tick
	defw bucket_tick
	defw cardboard_tick
	defw span_tick
	defw duct_fall_tick
	defw duct_land_tick
	defw look_tick
	defw car_in_tick
	defw pit_tick
	defw slide_tick
	defw slide_end
	defw sink_tick
	defw die_tick
	defw glider_land_tick
	defw belt_pull
	defw walk_scripted
	defw lighter_hold
	defw landing_run_far
	defw hole_tick
	defw death_begin
	defw death_wait
player_states_end:
; A250h. Handler act_death. Store E0h at DC10h, set death_wait_left to 012Ch, and
; advance player_state to act_death_wait. irq_death_wait counts death_wait_left down.
death_begin:
	ld a,0e0h
	ld (sprite_attr+010h),a
	ld hl,0012ch
	ld (death_wait_left),hl
	ld hl,player_state
	inc (hl)
	ret
; A260h. Handler act_death_wait. Keep E0h at DC10h and return while death_wait_left
; is nonzero. Then clear death_song_over (song 8Dh sets it when it ends) and play_on,
; and jump to snd_silence. play_on clear lets mode 5 advance to the continue menu.
death_wait:
	ld a,0e0h
	ld (sprite_attr+010h),a
	ld hl,(death_wait_left)
	ld a,h
	or l
	ret nz
	xor a
	ld hl,death_song_over
	ld (hl),a
	ld (play_on),a
	jp snd_silence
; A276h. act_stand. Both buttons crouch, the shoot button uses what is in the hand
; (shoot_press), the punch button punches.
stand_tick:
	ld a,(0ca58h)
	or a
	ret nz
	call crouch_keys
	jp c,begin_crouch
	ld a,(hold)
	or a
	jp nz,walk_tick
	ld a,(input_edge)
	and 010h
	jp nz,shoot_press
	ld a,(input_edge)
	and 020h
	jp nz,begin_punch
	jp walk_tick
; A29Bh. Carry when Snake is to crouch: the punch button is held and the shoot button
; pressed. Not in the water, in the swamp, with people behind him, while he throws his
; things away, in Holly's cell, by the hamsters, or in the first part of the talk with
; Petrovich.
crouch_keys:
	ld a,(bosses+020h)
	cp 008h
	jr nz,crouch_keys_b3
	ld a,(screen_id)
	cp 005h
	jr nz,crouch_keys_b3
	ld a,(bosses+020h+actor.state)
	cp 00fh
	jr c,crouch_keys_no
crouch_keys_b3:
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,crouch_keys_room
	ld a,(screen_id)
	cp 00ch
	jr z,crouch_keys_no
	cp 002h
	jr nz,crouch_keys_room
	ld a,(grey_fox_on)
	or a
	jr z,crouch_keys_room
crouch_keys_no:
	or a
	ret
crouch_keys_room:
	ld a,(gfx_id)
	cp 026h
	jr nz,crouch_keys_hamsters
	or a
	ret
crouch_keys_hamsters:
	ld a,(hamster_phase)
	or a
	jr z,crouch_keys_test
	ld a,(story_flags+(story_hamsters_left>>3))
	rla
	rla
	ccf
	ret nc
crouch_keys_test:
	ld a,(tile_kind)
	or a
	ret nz
	ld a,(on_swamp)
	or a
	ret nz
	ld a,(follow_mode)
	or a
	ret nz
	ld a,(discard_mode)
	or a
	ret nz
	ld a,(input)
	and 020h
	ret z
	ld a,(input_edge)
	and 010h
	ret z
	scf
handler_ret:
	ret
; A302h. act_armed, with the handgun, the submachine gun or the remote missile. The
; shoot button is looked at while it is held, so that the submachine gun goes on firing,
; and Snake does not walk meanwhile.
armed_tick:
	call crouch_keys
	jp c,begin_crouch
	ld a,(hold)
	or a
	jr nz,armed_walk
	ld a,(tile_kind)
	or a
	jr z,armed_shoot
	ld a,(diving)
	or a
	jr nz,armed_walk
armed_shoot:
	ld a,(input)
	and 010h
	jr z,armed_walk
	ld a,(on_swamp)
	or a
	jr z,armed_shoot_go
	ld a,(expose)
	cp 00bh
	jr c,armed_walk
armed_shoot_go:
	ld a,001h
	ld (gait_wait),a
	ld (step_count),a
	call step_pat_load
	jp weapon_fire
armed_walk:
	xor a
	ld (smg_wait),a
	ld (smg_spray),a
	ld a,(input_edge)
	and 020h
	jr nz,begin_punch
; A34Ah. One step of Snake on his feet. A flying remote missile takes the arrows
; instead.
walk_tick:
	ld a,(shots)
	cp fired_remote
	jr z,walk_smoke
	call truck_doors_test
	call turn_tick
	call try_move
	call throw_aim
walk_smoke:
	jp smoke_tick
; A360h. The plastic explosive returns. pose_id becomes dir + 8, the pose list.
; punch_left becomes 4, and player_state and op_id become the punch.
; text_open 0 calls test_ahead, which plays sfx_blocked on a plain blocked cell.
begin_punch:
	ld a,(equipped_weapon)
	cp weapon_plastic
	ret z
	ld a,(dir)
	add a,008h
	ld (pose_id),a
	ld a,004h
	ld (punch_left),a
	ld a,act_punch
	call set_handler
	ld a,(text_open)
	or a
	call z,test_ahead
	call laser_fence_switch
	call punch_hits_actors_far
	jp punch_hits_bosses_far
; A388h. Clear crouch_phase, set crouched, and enter crouch.
; stoop_left becomes 4 and gait becomes 1. Song 12h plays. The zone 00
; fence crawl started here, at screen 06, (B3h, 90h), facing up.
; The four-frame count is the tuck. The crawl that follows uses the long probe.
begin_crouch:
	xor a
	ld (crouch_phase),a
	inc a
	ld (crouched),a
	call lie_still
	ld a,act_crouch
	call set_handler
	ld a,004h
	ld (stoop_left),a
	ld a,001h
	ld (gait),a
	call smoke_restart
	jp sfx_crouch
; A3A8h. A is stored at player_state and op_id.
set_handler:
	ld hl,player_state
	ld (hl),a
	inc l
	ld (hl),a
	ret
; A3AFh. hold becomes 1. pose_id becomes dir + 4.
lie_still:
	ld a,001h
	ld (hold),a
	ld a,(dir)
	add a,004h
	ld (pose_id),a
	ret
; A3BDh. act_crouch. Either button stands up again. crouch_phase: 0 he goes down (4
; frames), 1 he lies still and looks for room ahead, 2 he crawls, 3 there is only room
; to turn and inch forward.
crouch_tick:
	ld a,(discard_mode)
	or a
	jp nz,crouch_end
	ld a,(pager_index)
	cp zone_prison_b3
	jr nz,crouch_tick_phase
	cp zone_tower_floor_10
	jp z,crouch_end
crouch_tick_phase:
	ld a,(input_edge)
	and 030h
	jp nz,crouch_end
	ld a,(crouch_phase)
	call dispatch_a

crouch_phases:
	defw crouch_down
	defw crouch_probe
	defw crouch_crawl
	defw crouch_inch
crouch_phases_end:
; A3E6h. Count stoop_left down. At 0, advance crouch_phase. Four frames.
crouch_down:
	ld hl,stoop_left
	dec (hl)
	ret nz
; A3EBh. Increment crouch_phase.
crouch_phase_next:
	ld hl,crouch_phase
	inc (hl)
	ret
; A3F0h. The dir byte masks input: 01h, 02h, 04h, 08h for dir 1..4.
; No matching bit returns. act_span clears hold and jumps to step_pat_load.
; try_forward uses B = 2, 3, 4, and also 5 and 6 when dir is below 3.
; B = 2 is the standing reach (8px up, 9px left, 8px right). Carry there
; stays in this phase. An open B = 2 advances, and carry from a longer
; group bumps to the inch: the short body fits and the crawl body does not.
; On screen 0Bh that gap was 8px facing left (38h to 30h) and 16px facing
; up (6Dh to 5Dh). Carry from B = 7 aligns the position.
crouch_probe:
	call turn_start
	call lie_still
	ld a,(dir)
	dec a
	ld hl,dir_mask
	call add_hl_a
	ld a,(input)
	and (hl)
	ret z
	call scan_spans
	ld a,(player_state)
	cp act_span
	jr z,crouch_probe_done
	ld b,002h
	call try_forward
	ret c
	call crouch_phase_next
	ld b,003h
	call try_forward
	jr c,crouch_probe_inch
	ld b,004h
	call try_forward
	jr c,crouch_probe_inch
	ld a,(dir)
	cp 003h
	jr nc,crouch_probe_crawl
	ld b,005h
	call try_forward
	jr c,crouch_probe_inch
	ld b,006h
	call try_forward
	jr c,crouch_probe_inch
crouch_probe_crawl:
	call crouch_probe_done
	ld b,007h
	call pos_dir
	ret nc
	jp align_pos
crouch_probe_inch:
	call crouch_phase_next
	call clear_pos_frac
	ld a,003h
	ld (pose_wait),a
	ret
crouch_probe_done:
	xor a
	ld (hold),a
	jp step_pat_load
; Bit tested in input for dir 1..4: up, down, left, right.
dir_mask:
	defb 001h, 002h, 004h, 008h
; A45Eh. pos_dir returning carry returns carry. Otherwise jump to step_blocked_far.
try_forward:
	call pos_dir
	ret c
	jp step_blocked_far
; A465h. dir different from last_dir jumps to crouch_again. A match runs
; try_move, caps pos_y, and scans spans. A set edge_id returns. wall_nudged 0
; returns. Otherwise clear wall_nudged and fall into crouch_again. That is the
; crawl hitting a wall: the long probe blocks before the feet arrive,
; and the tuck starts so the next probe is the short group.
crouch_crawl:
	call turn_tick
	ld a,(dir)
	ld hl,last_dir
	cp (hl)
	jr nz,crouch_again
	call try_move
	call truck_keep_in
	call scan_spans
	ld a,(edge_id)
	or a
	ret nz
	ld hl,wall_nudged
	ld a,(hl)
	or a
	ret z
	ld (hl),000h
; A487h. Clear crouch_phase. act_span returns. Otherwise set hold and store 4 at stoop_left.
crouch_again:
	ld hl,crouch_phase
	ld (hl),000h
	ld a,(player_state)
	cp act_span
	ret z
	call lie_still
	ld a,004h
	ld (stoop_left),a
	ret
; A49Bh. Clear the fraction bytes. Add the dir pair and mask both
; positions with FCh. Pairs are (0, 0), (10h, 0), (0, F8h), (0, 08h).
align_pos:
	ld hl,align_off
	call clear_pos_frac
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(pos_y)
	add a,(hl)
	and 0fch
	ld (pos_y),a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	and 0fch
	ld (pos_x),a
	ret
align_off:
	defb 000h, 000h
	defb 010h, 000h
	defb 000h, 0f8h
	defb 000h, 008h
; A4C5h. Snake stands up, if there is room: not while nothing of him shows, and not in a
; duct.
crouch_end:
	ld a,(in_jungle)
	or a
	jr nz,stand_up
	ld a,(under_camo)
	or a
	jr nz,crouch_end_duct
	ld a,(expose)
	or a
	ret z
crouch_end_duct:
	ld a,(in_duct)
	or a
	ret nz
	ld a,(gfx_id)
	cp 039h
	jr nz,stand_up
	ld a,(screen_id)
	or a
	ret nz
stand_up:
	xor a
	ld (crouched),a
	call lie_still
	ld a,004h
	ld (stoop_left),a
	ld a,act_stand_up
	ld (player_state),a
	dec a
	ld (op_id),a
	xor a
	ld (expose_side),a
	ld a,020h
	ld (expose),a
	ret
; A506h. dir different from last_dir stores 1 at crouch_phase and returns,
; so the new facing is probed with the short group. A match runs
; try_inch and caps pos_y. try_forward with B = 2 returning no carry
; returns. dir of 3 or 4 jumps to crouch_again. A lower dir stores
; ((pos_y - 2) & F8h) + 7 at pos_y first. inch_pose flips the pose by 8
; while this inch runs.
crouch_inch:
	call turn_start
	ld a,(dir)
	ld hl,last_dir
	cp (hl)
	jr z,crouch_inch_go
	ld hl,crouch_phase
	ld (hl),001h
	ret
crouch_inch_go:
	call try_inch
	call truck_keep_in
	ld b,002h
	call try_forward
	ret nc
	ld a,(dir)
	cp 003h
	jr nc,crouch_inch_free
	ld a,(pos_y)
	sub 002h
	and 0f8h
	add a,007h
	ld (pos_y),a
crouch_inch_free:
	jp crouch_again
; A53Ah. In a truck Snake does not get below Y B0h by crawling.
truck_keep_in:
	ld a,(in_truck)
	or a
	ret z
	ld b,0b0h
	ld hl,pos_y
	ld a,(hl)
	cp b
	ret c
	ld (hl),b
	ret
; A549h. Punch tick. Count punch_left down. At 0, helicopter_state of 2 stores 1 at
; helicopter_due, then call light_switch_punch_far and state_restore.
punch_tick:
	ld hl,punch_left
	dec (hl)
	ret nz
	ld a,(helicopter_state)
	cp 002h
	jr nz,turn_flag
	ld a,001h
	ld (helicopter_due),a
turn_flag:
	call light_switch_punch_far
	jp state_restore
; A560h. act_stand_up. Count stoop_left down. At 0, clear hold and state_restore.
stand_up_tick:
	ld hl,stoop_left
	dec (hl)
	ret nz
	xor a
	ld (hold),a
	jp state_restore
; A56Ch. The shoot button. After a shot or a throw the state shows it: act_stoop as he
; sets something down, act_throw, act_lighter.
shoot_press:
	ld a,(scene_id)
	or a
	ret nz
	ld a,(busy)
	or a
	ret nz
	call weapon_fire
	ld a,(weapon_used)
	or a
	ret z
	ld a,(equipped_weapon)
	cp weapon_plastic
	jr z,stoop_begin
	cp weapon_mine
	jr z,stoop_begin
	cp weapon_mouse
	jr z,stoop_begin
	cp weapon_camo
	jr z,stoop_begin
	cp weapon_lighter
	jr z,lighter_begin
	ld a,(shots)
	cp fired_grenade
	jr z,throw_begin
	cp 007h
	jr z,throw_begin
	ld a,(plastic_placed)
	or a
	jr nz,stoop_begin
	ld a,(mine_placed)
	or a
	jr nz,stoop_begin
	ret
throw_begin:
	ld a,act_throw
	call set_handler
	ld a,001h
	ld (pose_id),a
	ld a,004h
	ld (throw_left),a
	ret
lighter_begin:
	ld a,(dir)
	add a,008h
	ld (pose_id),a
	ld hl,player_state
	ld (hl),act_lighter
	inc l
	ld (hl),003h
	ret
stoop_begin:
	call lie_still
	ld a,004h
	ld (stoop_left),a
	ld (op_id),a
	ld a,act_stoop
	ld (player_state),a
	ret
; A5DFh. act_stoop. Count stoop_left down. At 0, clear player_state, op_id,
; hold, plastic_placed, and mine_placed.
stoop_tick:
	ld hl,stoop_left
	dec (hl)
	ret nz
	xor a
	ld hl,00000h
	ld (player_state),hl
	ld (hold),a
	ld hl,plastic_placed
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; A5F5h. act_stinger. Clear hold and jump to weapon_fire.
stinger_tick:
	xor a
	ld (hold),a
	jp weapon_fire
; A5FCh. act_throw. Count throw_left down. The pass that finds 2 increments
; shots+1, stores 2 at pose_id, and jumps to sfx_throw. Reaching 0 clears
; player_state and op_id.
throw_tick:
	ld hl,throw_left
	ld a,(hl)
	or a
	jr z,throw_end
	dec (hl)
	cp 002h
	ret nz
	ld hl,shots+actor.state
	inc (hl)
	ld a,002h
	ld (pose_id),a
	jp sfx_throw
throw_end:
	xor a
	ld (op_id),a
	ld (player_state),a
	ret
; A61Bh. act_bucket. He walks under the bucket. When he meets a wall it scrapes.
bucket_tick:
	call no_disguise
	call walk_tick
	ld hl,bucket_scraped
	ld a,(stopped)
	or a
	jr z,bucket_free
	ld a,(hl)
	or a
	ret nz
	inc (hl)
	jp sfx_bucket
bucket_free:
	ld (hl),000h
	ret
; A634h. act_box. In the cardboard box he walks as before, but on a belt of a truck he
; is taken along (act_belt). Only in phase 0, and not where box_belt_off says so. Behind
; the Tower on screen 09h a belt takes him only as he lands there (landing_belt_due).
cardboard_tick:
	call no_disguise
	call walk_tick
	ld a,(phase)
	or a
	ret nz
	call box_belt_off
	ret c
	ld hl,landing_belt_due
	ld a,(hl)
	or a
	jr z,box_belt_test
	ld (hl),000h
	jr box_belt_scan
box_belt_test:
	ld a,(pager_index)
	cp zone_tower_rear
	jr nz,box_belt_scan
	ld a,(screen_id)
	cp 009h
	ret z
box_belt_scan:
	call belt_scan_far
	ret nc
	ld hl,pos_x_frac
	ld (hl),000h
	inc hl
	ld (hl),a
	ld a,act_belt
	ld (player_state),a
	ret
; A66Ch. Carry while the belts do nothing yet: in front of the Tower until the call
; about the box, on Tower floor 1 until the crevasse is crossed.
box_belt_off:
	ld a,(pager_index)
	cp zone_tower_exterior
	jr nz,box_belt_off_floor_1
	ld a,(story_flags+(story_box_call_due>>3))
	bit 7-(story_box_call_due&7),a
	jr z,box_belt_on
	scf
	ret
box_belt_off_floor_1:
	cp 00bh
	jr nz,box_belt_on
	ld a,(story_flags+(story_crevasse_crossed>>3))
	bit 7-(story_crevasse_crossed&7),a
	jr nz,box_belt_on
	scf
	ret
box_belt_on:
	and a
	ret
; A68Bh. On four screens behind the Tower the box and the bucket do not work: he walks
; as if they were not there.
no_disguise:
	ld a,(pager_index)
	cp zone_tower_rear
	ret nz
	ld a,(screen_id)
	cp 00bh
	jr z,no_disguise_go
	cp 00ch
	jr z,no_disguise_go
	cp 010h
	jr z,no_disguise_go
	cp 011h
	ret nz
no_disguise_go:
	ld a,(resume_state)
	call set_handler
	xor a
	ld (gait),a
	ret
; A6AEh. act_span: under a bench, a fence or a truck, or in a duct. Only up and down.
; Part of him is hidden (expose). With a button and enough of him out he stands up; at
; the end of the span he crawls on.
span_tick:
	xor a
	ld (hold),a
	ld a,(edge_id)
	or a
	jr z,span_crossed
	ld a,001h
	ld (crawl_crossed),a
span_crossed:
	ld a,(crawl_crossed)
	or a
	jr z,span_stand_test
	ld a,(hidden)
	or a
	jr z,span_stand_test
	call reset_expose
	jp enter_crouch
span_stand_test:
	ld a,(dir)
	dec a
	ld b,01ch
	jr z,span_stand_room
	inc b
span_stand_room:
	ld a,(expose)
	cp b
	jr c,span_walk
	ld a,(input)
	and 030h
	jr z,span_walk
	ld a,(dir)
	dec a
	jr nz,span_stand
	ld a,(expose)
	cp 01fh
	jr nc,span_stand
	ld hl,pos_y
	ld a,(hl)
	sub 003h
	ld (hl),a
span_stand:
	call span_clear
	jp stand_up
span_walk:
	call turn_tick
	call try_move
	call span_limit
	call duct_fall_test
	call span_blocked_ahead
	call slide_enter
	jr span_sideways
; A713h. A set edge_id jumps to span_leave. span_range returning carry
; returns. act_span jumps to span_store.
span_limit:
	call span_door
	ld a,(edge_id)
	or a
	jp nz,span_leave
	call span_range
	ret c
	ld a,(player_state)
	cp act_span
	ret nz
	jp span_store
span_sideways:
	ld a,(input)
	and 003h
	ret nz
	ld a,(input)
	and 00ch
	ret z
	ld hl,expose_side
	ld a,(hl)
	or a
	jp z,span_back
	inc l
	ld a,(hl)
	cp 01ch
	ret c
	jp span_back
; A746h. Pager 0 uses screen 9. Pager 9 uses screen 0. Other pagers return.
; dir 1 and pos_y below 3Ch set edge_id and store BFh at pos_y.
span_door:
	ld b,009h
	ld a,(pager_index)
	or a
	jr z,span_door_screen
	ld b,000h
	cp 009h
	ret nz
span_door_screen:
	ld a,(screen_id)
	cp b
	ret nz
	ld a,(dir)
	dec a
	ret nz
	ld a,(pos_y)
	cp 03ch
	ret nc
	ld a,001h
	ld (edge_id),a
	ld hl,0bf00h
	ld (pos_y_frac),hl
	ret
; A76Fh. crawl_mode selects one of two pos_y tests against the range at crawl_range.
; Carry means the position was pushed back into range.
span_range:
	ld a,(crawl_mode)
	call dispatch_a

span_ranges:
	defw span_range_both
	defw span_range_low
span_ranges_end:
span_range_both:
	ld hl,(crawl_range)
	ld a,(pos_y)
	cp l
	jr c,span_leave
	cp h
	jr nc,span_range_high
	and a
	ret
span_range_low:
	ld hl,(crawl_range)
	ld a,(pos_y)
	sub 01ah
	jr nz,span_range_low_test
	xor a
span_range_low_test:
	cp l
	jr c,span_range_push
	ld a,(pos_y)
	cp h
	jr nc,span_range_high
	and a
	ret
span_range_push:
	ld a,l
	add a,01ah
	ld h,a
	ld l,000h
	ld (pos_y_frac),hl
	ld bc,00200h
	call store_expose
	scf
	ret
span_range_high:
	sub h
	cp 008h
	jr nc,span_leave
	call reset_expose
	scf
	ret
span_leave:
	call enter_crouch
	ld a,(pager_index)
	or a
	ret nz
	ld a,(screen_id)
	cp 006h
	ret nz
	ld hl,story_flags
	res 7-(story_fence_ahead&7),(hl)
	scf
	ret
span_back:
	call reset_expose
	call enter_crouch
	ld a,(dir)
	dec a
	ret nz
	ld hl,pos_y
	ld a,(hl)
	sub 004h
	ld (hl),a
	ret
; A7E0h. Enter crouch with crouch_phase already at 2, the crawl.
enter_crouch:
	ld a,act_crouch
	call set_handler
	ld (crouch_phase),a
	ret
; A7E9h. Compare pos_y with the range at crawl_range. Store the side in expose_side
; and the distance, clamped to 20h, in expose.
span_store:
	ld hl,(crawl_range)
	ld a,(pos_y)
	sub 020h
	jr nc,span_store_low
	xor a
span_store_low:
	sub l
	jr nc,span_store_high
	neg
	cp 020h
	jr c,span_store_low_part
	ld bc,00020h
	jr span_store_put
span_store_low_part:
	ld c,a
	ld a,(crawl_mode)
	dec a
	jr nz,span_store_low_side
	ld c,000h
span_store_low_side:
	ld b,002h
	jr span_store_put
span_store_high:
	ld a,h
	sub 020h
	ld b,a
	ld a,(pos_y)
	sub b
	jr c,span_store_none
	jr z,span_store_none
	cp 020h
	jr c,span_store_high_part
	ld bc,00020h
	jr span_store_put
span_store_high_part:
	ld c,a
	ld b,001h
	jr span_store_put
span_store_none:
	ld bc,00100h
span_store_put:
	jp store_expose
; A82Fh. span_no_wall returning carry returns, as does a set edge_id.
; expose_side 0, or the dir and expose test, calls pos_dir with B = 1.
; Carry snaps dir. dir 1 subtracts 10h from pos_y. stopped becomes 1,
; player_state and crouch_phase become 2, then the range is cleared.
span_blocked_ahead:
	call span_no_wall
	ret c
	ld a,(edge_id)
	or a
	ret nz
	ld a,(expose_side)
	or a
	jr z,span_blocked_test
	dec a
	ld a,(dir)
	jr nz,span_blocked_up
	cp 002h
	ret nz
	ld a,(expose)
	cp 00fh
	ret c
	jr span_blocked_test
span_blocked_up:
	dec a
	ret nz
	ld a,(expose)
	cp 010h
	ret c
span_blocked_test:
	ld b,001h
	call pos_dir
	ret nc
	call snap_dir
	ld a,(dir)
	cp 001h
	jr nz,span_blocked_put
	ld a,(pos_y)
	sub 010h
	ld (pos_y),a
span_blocked_put:
	ld a,001h
	ld (stopped),a
	inc a
	ld (player_state),a
	ld (crouch_phase),a
	call span_clear
	jp crouch_again
; A881h. Store 0 at expose_side and 20h at expose, then clear both bytes of crawl_range.
span_clear:
	call reset_expose
	xor a
	inc hl
	ld (hl),a
	inc hl
	ld (hl),a
	ret
; A88Ah. Carry on two screens where a duct opens in a wall: Zanzibar exterior 07h and
; Tower exterior 00h.
span_no_wall:
	ld a,(pager_index)
	or a
	jr nz,span_no_wall_tower
	ld a,(screen_id)
	cp 007h
	jr z,span_no_wall_yes
span_no_wall_no:
	and a
	ret
span_no_wall_tower:
	cp 009h
	jr nz,span_no_wall_no
	ld a,(screen_id)
	or a
	ret nz
span_no_wall_yes:
	scf
	ret
; A8A4h. From the end of the duct on Zanzibar 1F, 3F and 4F Snake falls into the slide.
; slide_screens is how many screens of it there are, more from further up.
slide_enter:
	ld a,(pager_index)
	cp zone_zanzibar_1f
	jr z,slide_enter_test
	cp zone_zanzibar_3f
	jr z,slide_enter_test
	cp zone_zanzibar_4f
	ret nz
slide_enter_test:
	ld a,(cell0)
	cp 005h
	ret nz
	ld a,(cell1)
	cp 008h
	ret nz
	ld a,(pos_y)
	cp 038h
	ret nc
	ld a,(dir)
	cp 001h
	ret nz
	ld a,(pager_index)
	cp zone_zanzibar_2f
	ld a,001h
	jr c,slide_enter_go
	ld a,002h
slide_enter_go:
	ld (slide_screens),a
; A8D8h. The slide: its picture, its song, act_slide.
slide_start:
	ld hl,last_dir
	ld a,002h
	ld (hl),a
	inc l
	ld (hl),a
	xor a
	ld (sonar_on),a
	ld hl,actors
	ld bc,005ffh
	call fill_byte
	call hide_sprites
	call slide_tiles_load
	ld a,(vram_page)
	call play_area_clear_a
	call slide_colors
	call panel_copy_far
	ld hl,idx0
	ld (hl),000h
	inc hl
	ld (hl),001h
	ld hl,bank_18_19_1a.screen_slide
	ld de,bank_18_19_1a.tileset_zanzibar_exterior_1
	call slide_screen_draw
	call reset_expose
	ld hl,pos_y_frac
	xor a
	ld (hl),a
	inc hl
	ld (hl),020h
	inc hl
	ld (hl),a
	inc hl
	ld (hl),064h
	ld hl,player_state
	ld (hl),act_slide
	inc hl
	ld (hl),002h
	call clear_phase
	call snd_stop_sfx
	jp bgm_slide_down
; A931h. act_slide. 4 pixels a frame, for slide_screens screens. At the end he lies on
; Zanzibar B2, or from prison B1 on prison B3.
slide_tick:
	ld a,002h
	ld (op_id),a
	ld hl,pos_y
	ld a,(hl)
	add a,004h
	ld (hl),a
	cp 0beh
	ret c
	ld a,(slide_screens)
	dec a
	jr z,slide_done
	ld (slide_screens),a
	ld (hl),020h
	ret
slide_done:
	ld (hl),050h
	inc hl
	inc hl
	ld (hl),090h
	ld hl,player_state
	inc (hl)
	inc hl
	ld (hl),000h
	ld a,(pager_index)
	cp zone_prison_b1
	jr z,slide_prison_b3
	ld a,005h
	ld (cell0),a
	ld a,008h
	ld (cell1),a
	ld a,zone_zanzibar_b2
	call zone_change
	jp sfx_crouch
slide_prison_b3:
	ld a,zone_prison_b3
	jp zone_change
; A977h. act_slide_end. Clear crouched and load the handler record.
slide_end:
	xor a
	ld (crouched),a
	jp state_restore_hands
; A97Eh. On Zanzibar exterior 07h the duct ends high up in the wall: crawling down out
; of it, he falls.
duct_fall_test:
	ld a,(pager_index)
	or a
	ret nz
	ld a,(screen_id)
	cp 007h
	ret nz
	ld a,(pos_y)
	cp 01ah
	ret c
	ld a,(dir)
	cp 002h
	ret nz
	ld a,act_fall
	ld (player_state),a
	xor a
	ld (op_id),a
	ld (pos_y_frac),a
	jp reset_expose
; A9A4h. act_fall. 6 pixels a frame down to Y 4Ch.
duct_fall_tick:
	ld a,001h
	ld (step_frame),a
	ld a,(pos_y)
	add a,006h
	ld (pos_y),a
	cp 04ch
	ret c
	ld a,04ch
	ld (pos_y),a
	ld a,act_land
	ld (player_state),a
	ld a,001h
	ld (hold),a
	ld a,006h
	ld (pose_id),a
	ld a,004h
	ld (op_id),a
	ld a,008h
	ld (drop_left),a
	jp sfx_crouch
; A9D5h. act_land. Count drop_left down. At 0, clear hold, pose_id, crouched,
; and gait, and store resume_state as the handler and op.
duct_land_tick:
	ld hl,drop_left
	dec (hl)
	ret nz
	xor a
	ld (hold),a
	ld (pose_id),a
	ld (crouched),a
	ld (gait),a
	ld a,(resume_state)
	jp set_handler
; A9EDh. act_look, the binoculars. An arrow shows the next screen in that direction for
; as long as pan_wait runs, with the frame of the binoculars over it.
look_tick:
	ld hl,pan_wait
	ld a,(hl)
	or a
	jr z,look_dir
	dec (hl)
	jp z,look_end
	ret
look_dir:
	ld hl,pan_looking
	ld a,(input)
	and 00fh
	ret z
	ld b,a
	call look_up_blocked
	ret c
	ld a,(hl)
	or a
	ret nz
	ld a,030h
	ld (pan_wait),a
	ld a,b
	ld e,001h
	ld bc,00001h
	rra
	jr c,look_go
	inc e
	ld c,0ffh
	rra
	jr c,look_go
	inc e
	ld bc,0ff00h
	rra
	jr c,look_go
	inc e
	ld b,001h
look_go:
	ld a,(hl)
	cp e
	ret z
	ld a,e
	push de
	push bc
	call snake_neighbor
	pop bc
	pop de
	jp z,sfx_refuse
	cp 081h
	jp nc,sfx_refuse
	push af
	ld a,001h
	ld (pan_moved),a
	pop af
	ld hl,pan_looking
	ld (hl),e
	call look_cell
	push bc
	ld a,00dh
	ld (op_id),a
	call clear_sprites
	call clear_sat
	call screen_off
	call holly_cell_sprites
	pop bc
	call look_screen_draw
	ld a,(screen_id)
	push af
	call set_screen
	call map_things_draw
	pop af
	ld (screen_id),a
	call look_frame_draw
	call screen_on
	jp sfx_click
; AA76h. Up is refused in front of the Tower and on the Zanzibar exterior from screen
; 07h on.
look_up_blocked:
	and 001h
	ret z
	ld a,(pager_index)
	or a
	jr z,look_up_zanzibar
	cp 009h
	jr z,look_up_blocked_yes
	or a
	ret
look_up_zanzibar:
	ld a,(screen_id)
	cp 007h
	ccf
	ret
look_up_blocked_yes:
	scf
	ret
; AA8Eh. The frame of the binoculars.
look_frame_draw:
	ld hl,0105fh
	call look_frame_wide
	ld hl,0985fh
	call look_frame_wide
	ld hl,02830h
	call look_frame_wide
	ld hl,08030h
	call look_frame_wide
	ld hl,0288eh
	call look_frame_wide
	ld hl,0808eh
	call look_frame_wide
	ld hl,02630h
	ld bc,00260h
	call look_frame_put
	ld hl,09830h
	ld bc,00260h
	jr look_frame_put
; AAC3h. Width 18h and height 2, then look_frame_put.
look_frame_wide:
	ld bc,01802h
; AAC6h. H is X, L is Y, B is the width, and C is the height. Color is 77h.
look_frame_put:
	ld a,(vram_page)
	ld d,a
	ld a,077h
	jp hmmv
; AACFh. pan_looking 0 returns. Clear pan_looking and pan_moved, copy home_cell0 to cell0,
; rebuild the screen, and turn it back on. resume_state 0 stores op 0, and any
; other value stores op 1. pan_wait becomes 30h.
look_end:
	ld hl,pan_looking
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	ld (pan_moved),a
	ld hl,(home_cell0)
	ld (cell0),hl
	call screen_off
	call clear_sprites
	call clear_sat
	call holly_cell_sprites
	call look_screen_back
	call draw_followers
	call draw_follower_c
	ld a,(resume_state)
	or a
	ld b,000h
	jr z,look_end_pose
	inc b
look_end_pose:
	ld a,b
	ld (op_id),a
	ld a,030h
	ld (pan_wait),a
	call map_things_draw
	call vdp_wait
	jp screen_on
; AB10h. Back in Holly's cell the sprites she took are loaded again.
holly_cell_sprites:
	ld a,(gfx_id)
	cp 026h
	ret nz
	call figure_store_load
	ld a,(equipped_item)
	dec a                         ; cigarettes
	jp z,smoke_sprites_load_123
; AB20h. Add C to home_cell0 and B to home_cell1.
look_cell:
	ld a,(home_cell0)
	add a,c
	ld c,a
	ld a,(home_cell1)
	add a,b
	ld b,a
	ret
; AB2Bh. act_car_in. Run commit_step. pos_y below 78h returns.
; Otherwise store 78h at pos_y and state_restore.
car_in_tick:
	call commit_step
	ld a,(pos_y)
	ld h,078h
	cp h
	ret c
	ld l,000h
	ld (pos_y_frac),hl
	jp state_restore
; AB3Dh. act_pit. The refuse bar has pushed Snake into the pit on Zanzibar B2: he slides
; down to the left, turning, into the grinder.
pit_tick:
	ld a,(equipped_item)
	cp equip_box
	jr z,pit_tick_go
	cp equip_bucket
	call nz,spin_dir
pit_tick_go:
	call pit_move
	jp pit_hide
; AB4Fh. Add 2 to pos_y and subtract 2 from pos_x. pos_x below 10h stores
; act_death and jumps to bgm_death.
pit_move:
	ld hl,pos_y
	inc (hl)
	inc (hl)
	ld hl,pos_x
	dec (hl)
	dec (hl)
	ld a,(hl)
	cp 010h
	ret nc
	ld hl,player_state
	ld (hl),act_death
	jp bgm_death
; AB65h. pos_y at least D6h stores 2 at expose_side and 0 at expose.
; pos_y below B7h returns. Otherwise expose is 20h minus the distance
; above B7h, or 20h when that distance is at least 20h. expose_side is 2.
pit_hide:
	ld a,(pos_y)
	cp 0d6h
	jr nc,pit_hide_all
	sub 0b7h
	ret c
	cp 020h
	jr c,pit_hide_part
	xor a
pit_hide_part:
	ld b,a
	ld a,020h
	sub b
	ld c,a
	call pit_hide_box
	ld b,002h
	jp store_expose
; AB81h. The cardboard box subtracts 8 from C. The bucket subtracts 10h.
pit_hide_box:
	ld a,(equipped_item)
	cp equip_box
	jr z,pit_hide_box_go
	cp equip_bucket
	ret nz
	ld a,c
	sub 010h
	ld c,a
	ret
pit_hide_box_go:
	ld a,c
	sub 008h
	ld c,a
	ret
pit_hide_all:
	ld bc,00200h
	jp store_expose
; AB9Bh. Advance dir when tick bits 0 and 1 are both clear. dir 4 wraps to 1.
spin_dir:
	ld b,003h
; AB9Dh. B masks tick. A nonzero result returns. Otherwise advance dir,
; wrapping 4 to 1.
spin_tick:
	ld a,(tick)
	and b
	ret nz
	ld hl,dir
	ld a,(hl)
	inc a
	cp 005h
	jr c,spin_put
	ld a,001h
spin_put:
	ld (hl),a
	ret
; ABAFh. act_sink. He goes down one pixel every other frame, turning, until nothing of
; him shows.
sink_tick:
	call sfx_sinking
	call spin_dir
	ld a,(expose)
	or a
	jr z,sink_end
	ld a,(tick)
	rra
	ret c
	ld hl,expose_side
	ld (hl),002h
	inc hl
	dec (hl)
	ld hl,pos_y
	inc (hl)
	ret
sink_end:
	ld hl,001e4h
death_wait_set:
	ld (death_wait_left),hl
	ld hl,player_state
	ld (hl),act_death_wait
	jp bgm_death
; ABDAh. act_hole. He falls through a floor that has collapsed, 2 pixels a frame.
hole_tick:
	ld a,(expose)
	or a
	jr z,hole_end
	ld hl,expose_side
	ld (hl),002h
	inc hl
	ld a,(hl)
	sub 002h
	jr nc,hole_tick_put
	xor a
hole_tick_put:
	ld (hl),a
	ld hl,pos_y
	inc (hl)
	inc (hl)
	ret
hole_end:
	ld a,(pager_index)
	cp zone_prison_escape
	ld hl,00108h
	jr nz,death_wait_set
	ld hl,0018ch
	jr death_wait_set
; AC02h. act_dying returns. Otherwise store E0h at DC10h, set handler
; 14h with dir 2 and expose = 20h, and clear die_step, expose_side, op_id, and hold.
; follower_c set clears it and fills 10h bytes at DC58h with E0h.
die_begin:
	ld a,(player_state)
	cp act_dying
	ret z
	ld a,0e0h
	ld (sprite_attr+010h),a
	ld hl,die_wait
	ld (hl),040h
	inc hl
	xor a
	ld (hl),a
	ld (expose_side),a
	ld (op_id),a
	ld (hold),a
	ld a,act_dying
	ld (player_state),a
	ld a,002h
	ld (dir),a
	ld a,020h
	ld (expose),a
	ld a,(follower_c)
	or a
	jr z,die_begin_go
	xor a
	ld (follower_c),a
	ld hl,sprite_attr+058h
	ld bc,0000fh
	ld a,0e0h
	call fill_with
die_begin_go:
	call figure_store_load
	jp bgm_death
; AC48h. act_dying. Store E0h at DC10h. die_step selects one of three steps.
die_tick:
	ld a,0e0h
	ld (sprite_attr+010h),a
	ld a,(die_step)
	call dispatch_a

die_steps:
	defw die_spin
	defw die_fall
	defw die_end
die_steps_end:
; AC59h. Spin dir when the low nibble of tick is 0. Count die_wait down.
; At 0, store 20h, set op 4, hold, pose_id to 6, and dir to 2, then advance die_step.
die_spin:
	ld b,00fh
	call spin_tick
	ld hl,die_wait
	dec (hl)
	ret nz
	ld (hl),020h
	ld a,004h
	ld (op_id),a
	ld a,001h
	ld (hold),a
	ld a,006h
	ld (pose_id),a
	ld a,002h
	ld (dir),a
die_next:
	ld hl,die_step
	inc (hl)
	ret
; AC7Eh. Count die_wait down. At 0, store 10h, set op 2, and clear hold.
; tile_kind 0 adds 10h to pos_y. Then advance die_step.
die_fall:
	ld hl,die_wait
	dec (hl)
	ret nz
	ld (hl),010h
	ld a,002h
	ld (op_id),a
	xor a
	ld (hold),a
	ld a,(tile_kind)
	or a
	jr nz,die_fall_go
	ld hl,pos_y
	ld a,(hl)
	add a,010h
	ld (hl),a
die_fall_go:
	jr die_next
; AC9Dh. Count die_wait down. At 0, store act_death_wait and 0090h at death_wait_left.
die_end:
	ld hl,die_wait
	dec (hl)
	ret nz
	ld hl,00090h
	ld (death_wait_left),hl
	ld hl,player_state
	ld (hl),act_death_wait
	ret
; ACAEh. act_glider_land. After the flight Snake walks in from the bottom of the screen
; up to Y B8h.
glider_land_tick:
	call commit_step
	ld a,(pos_y)
	cp 0b8h
	jr nc,glider_land_hide
	ld hl,0b800h
	ld (pos_y_frac),hl
	xor a
	ld (expose_side),a
	call state_restore
	jp save_checkpoint
glider_land_hide:
	ld a,(pos_y)
	sub 0c0h
	ret c
	ld b,a
	ld a,020h
	sub b
	ld c,a
	ld b,002h
	jp store_expose
; ACD8h. Handler act_belt. phase set calls alert_end_123, then pos_y counts down
; one pixel a frame. belt_hide sets the expose once pos_y is below belt_cover.
; pos_y at least belt_stop returns. At the stop, belt_mode 0 warps to tower
; floor 1 screen 02, cell (2, 8), at (9Fh, 68h). Mode 4 sets pos_y to 2Fh,
; the step off the tower rear truck. Any other mode starts the truck ride,
; seq_id 6. All three then set act_box.
belt_pull:
	ld a,(phase)
	or a
	call nz,alert_end_123
	ld hl,pos_y
	dec (hl)
	call belt_hide
	ld hl,belt_stop
	ld a,(pos_y)
	cp (hl)
	ret nc
	ld a,(belt_mode)
	or a
	jr z,belt_to_floor1
	cp 004h
	jr z,belt_step_off
	ld a,006h
	ld (seq_id),a
	xor a
	ld (truck_ride_state),a
	inc a
	ld (truck_ride_on),a
belt_done:
	call reset_expose
	ld a,act_box
	ld (player_state),a
	jp save_checkpoint
belt_to_floor1:
	ld hl,cell0
	ld (hl),002h
	inc hl
	ld (hl),008h
	ld a,zone_tower_floor_1
	call zone_change
	ld hl,09f00h
	ld (pos_y_frac),hl
	ld h,068h
	ld (pos_x_frac),hl
	jr belt_done
belt_step_off:
	ld hl,02f00h
	ld (pos_y_frac),hl
	jr belt_done
; AD32h. How much of him is still outside the truck as the belt takes him in.
belt_hide:
	ld a,(hl)
	ld hl,belt_cover
	sub (hl)
	ret nc
	ld b,a
	ld a,020h
	add a,b
	bit 7,a
	jr z,belt_hide_put
	xor a
belt_hide_put:
	ld c,a
	ld b,001h
	jp store_expose
; AD47h. act_walk. walk_over 0 runs commit_step. Otherwise clear it,
; set step_frame, and state_restore.
walk_scripted:
	ld hl,walk_over
	ld a,(hl)
	or a
	jp z,commit_step
	xor a
	ld (hl),a
	inc a
	ld (step_frame),a
	jp state_restore
; AD58h. act_lighter. flame_mode set returns. Otherwise state_restore.
lighter_hold:
	ld a,(flame_mode)
	or a
	ret nz
	jp state_restore
; AD60h. With a grenade or a gas grenade in the hand: where it leaves it, by his
; direction.
throw_aim:
	ld a,(shots)
	or a
	ret nz
	ld a,(equipped_weapon)
	or a
	ret z
	cp weapon_grenade
	jr z,throw_aim_grenade
	cp weapon_gas
	ret nz
	ld hl,throw_from_gas
	jr throw_aim_place
throw_aim_grenade:
	ld hl,throw_from_grenade
throw_aim_place:
	ld a,(dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(pos_y)
	add a,(hl)
	ld (throw_y),a
	inc hl
	ld a,(pos_x)
	add a,(hl)
	ld (throw_x),a
	ld a,001h
throw_aim_put:
	ld (throw_ready),a
	ret
; Signed pos_y, pos_x pairs for dir 1..4. Grenade.
throw_from_grenade:
	defb 0b0h, 0f8h
	defb 020h, 0f8h
	defb 0e8h, 0c0h
	defb 0e8h, 030h
; Signed pos_y, pos_x pairs for dir 1..4. Gas.
throw_from_gas:
	defb 0c8h, 0f8h
	defb 008h, 0f8h
	defb 0f0h, 0d8h
	defb 0f0h, 018h
; ADA6h. gas_cloud_on set returns. equipped_item other than 1 returns. hold set
; returns. act_dying, a set tile_kind, a set on_swamp, or snake_idle_far
; returning no carry reloads smoke_wait. smoke_wait of 60h stores 1 at smoke_pose and
; 9 at op_id. 40h or 20h stores 2. 30h or 10h stores 3.
smoke_tick:
	ld a,(gas_cloud_on)
	or a
	ret nz
	ld a,(equipped_item)
	dec a                         ; cigarettes
	ret nz
	ld a,(hold)
	or a
	ret nz
	ld a,(player_state)
	cp act_dying
	jr z,smoke_restart
	ld a,(tile_kind)
	or a
	jr nz,smoke_restart
	ld a,(on_swamp)
	or a
	jr nz,smoke_restart
	call snake_idle_far
	jr nc,smoke_restart
	ld hl,smoke_wait
	dec (hl)
	jr z,smoke_restart
	ld a,(hl)
	cp 060h
	jr z,smoke_first
	cp 040h
	jr z,smoke_pose_2
	cp 030h
	jr z,smoke_pose_3
	cp 020h
	jr z,smoke_pose_2
	cp 010h
	jr z,smoke_pose_3
	ret
smoke_first:
	ld a,001h
	ld (smoke_pose),a
	ld a,009h
	ld (op_id),a
	ret
smoke_pose_2:
	ld a,002h
	jr smoke_pose_put
smoke_pose_3:
	ld a,003h
smoke_pose_put:
	ld (smoke_pose),a
	ld a,(player_state)
	ld (op_id),a
	ret
; AE04h. Copy player_state to op_id. smoke_wait becomes 80h and smoke_pose becomes 0.
smoke_restart:
	ld a,(player_state)
	ld (op_id),a
	ld a,080h
	ld (smoke_wait),a
	xor a
	ld (smoke_pose),a
	ret
; AE14h. A punch at the switch of the laser fence, on the wall of the hut on screen 0Eh:
; facing up, pos_y 28h to 2Fh, pos_x A8h to AFh. Off goes on and on goes off.
laser_fence_switch:
	ld a,(pager_index)
	cp zone_tower_rear
	ret nz
	ld a,(screen_id)
	cp 00eh
	ret nz
	ld a,(pos_y)
	cp 028h
	ret c
	cp 030h
	ret nc
	ld a,(dir)
	dec a
	ret nz
	ld a,(pos_x)
	cp 0a8h
	ret c
	cp 0b0h
	ret nc
	ld hl,laser_fence_on
	ld a,(hl)
	or a
	jr z,laser_fence_switch_on
	ld (hl),002h
	jr laser_fence_switch_click
laser_fence_switch_on:
	ld (hl),001h
	call call_laser_fence_save_now
laser_fence_switch_click:
	jp sfx_switch
; AE4Ah. Clear hidden. expose_side 0 returns. expose_side 1 compares expose with 7,
; and any other value compares it with 6. expose below that stores 1.
set_hidden:
	ld hl,hidden
	ld (hl),000h
	ld b,007h
	ld a,(expose_side)
	or a
	ret z
	dec a
	jr z,set_hidden_test
	ld b,006h
set_hidden_test:
	ld a,(expose)
	cp b
	ret nc
	ld (hl),001h
	ret
; AE63h. Clear weapon_used. weapon_fire_test leaving it 0 returns. The lighter or the
; stinger returns, as do helicopter_state of 2 and a set ammo_endless. Otherwise jump to weapon_spend.
weapon_fire:
	xor a
	ld (weapon_used),a
	call weapon_fire_test
	ld a,(weapon_used)
	or a
	ret z
	call drawn_weapon_set
	ld a,(equipped_weapon)
	cp weapon_lighter
	ret z
	cp weapon_stinger
	ret z
	ld b,a
	ld a,(helicopter_state)
	cp 002h
	ret z
	ld a,(ammo_endless)
	or a
	ret nz
	ld a,b
	jp weapon_spend
; AE8Bh. drawn_weapon is equipped_weapon when that id is at least the submachine gun and is not the lighter.
drawn_weapon_set:
	ld hl,drawn_weapon
	ld (hl),000h
	ld a,(equipped_weapon)
	cp weapon_smg
	ret c
	cp weapon_lighter
	ret z
	ld (hl),a
	ret
; AE9Bh. What happens on the shoot button: a refusal in deep water, a click when it is
; empty, or the shot (use_weapon). When the helicopter has come it is only a click, and
; the scene goes on.
weapon_fire_test:
	ld a,(hold)
	or a
	ret nz
	ld a,(equipped_weapon)
	or a
	ret z
	ld a,(equipped_weapon)
	cp weapon_remote
	jr nz,weapon_fire_water
	ld a,(explosions)
	and 07fh
	ret nz
weapon_fire_water:
	ld a,(tile_kind)
	cp 002h
	jp nc,sfx_refuse
	ld a,(equipped_weapon)
	cp weapon_lighter
	jr z,weapon_fire_go
	ld b,a
	ld a,(ammo_endless)
	or a
	jr nz,weapon_fire_go
	ld a,(helicopter_state)
	cp 002h
	jr z,weapon_fire_scene
	ld a,b
	call weapon_is_empty
	jr nc,weapon_fire_go
	ld a,(equipped_weapon)
	cp weapon_grenade
	jp nc,sfx_refuse
	dec a
	jr nz,weapon_click
	ld a,(input_edge)
	and 010h
	ret z
weapon_click:
	jp sfx_click
weapon_fire_go:
	jp use_weapon_0b
weapon_fire_scene:
	ld a,001h
	ld (helicopter_due),a
	jr weapon_click
; AEF3h.. Save IX. phase 0 calls noise_wait_start. phase 1 calls raise_alert_123.
noise_call_unused:
	push ix
	ld a,(phase)
	and a
	push af
	call z,noise_wait_start
	pop af
	dec a
	call z,raise_alert_123
	pop ix
	ret
; AF05h. Snake makes a noise. The guards hear it 4 frames later (noise_tick), unless
; there is an alert.
noise_make:
	push ix
	ld a,(phase)
	cp phase_alert
	call c,noise_wait_start
	pop ix
	ret
; AF12h. A surface step and noise_make_06 land here. noise_wait becomes 4.
noise_wait_start:
	ld a,004h
	ld (noise_wait),a
	ret
; AF18h. What Snake has shot, set and thrown, once a frame.
objects_walk:
	call shots_walk
	call plastics_walk
	call mines_walk
	call camo_mat_tick_far
	jp flame_tick_far
; AF27h. Everything in shots, once a frame.
shots_walk:
	ld ix,shots
	ld b,006h
shots_walk_loop:
	push bc
	ld a,(ix+actor.kind)
	or a
	call nz,shot_run
	ld de,00010h
	add ix,de
	pop bc
	djnz shots_walk_loop
	ret
; AF3Eh. One shot: its own step, then it moves, then walls and the edge of the screen.
; The Stinger has no edge.
shot_run:
	call shot_step_0b
	call shot_move
	call shot_hits_wall
	ld a,(ix+actor.kind)
	or a
	ret z
	cp fired_grenade
	jp z,thrown_bounds
	cp fired_gas
	jp z,thrown_bounds
	cp fired_stinger
	ret z
	jp shot_bounds
; AF5Ch. Eight 10h-byte actors at CC00h. A set kind calls plastic_tick_far.
plastics_walk:
	ld ix,plastics
	ld b,008h
plastics_walk_loop:
	push bc
	ld a,(ix+actor.kind)
	or a
	call nz,plastic_tick_far
	ld de,00010h
	add ix,de
	pop bc
	djnz plastics_walk_loop
	ret
; AF73h. Sixteen 8-byte slots at CC80h. Byte 0 set calls mine_new_step_far.
mines_walk:
	ld ix,mines
	ld b,010h
mines_walk_loop:
	push bc
	ld a,(ix+laid.place)
	or a
	call nz,mine_new_step_far
	ld de,00008h
	add ix,de
	pop bc
	djnz mines_walk_loop
	ret
; AF8Ah. Add dpos0 into the pos_y word and dpos1 into the pos_x word
; when shot_may_move returns carry.
shot_move:
	call shot_may_move
	ret nc
	ld e,(ix+actor.pos_y_frac)
	ld d,(ix+actor.pos_y)
	ld l,(ix+actor.dpos_y_frac)
	ld h,(ix+actor.dpos0)
	add hl,de
	ld (ix+actor.pos_y_frac),l
	ld (ix+actor.pos_y),h
	ld e,(ix+actor.pos_x_frac)
	ld d,(ix+actor.pos_x)
	ld l,(ix+actor.dpos_x_frac)
	ld h,(ix+actor.dpos1)
	add hl,de
	ld (ix+actor.pos_x_frac),l
	ld (ix+actor.pos_x),h
	ret
; AFB5h. Carry when it moves. A grenade only once thrown, the mouse not in a frame it
; turned.
shot_may_move:
	ld a,(ix+actor.kind)
	cp fired_grenade
	jr z,thrown_may_move
	cp 004h
	jr z,thrown_may_move
	cp fired_gas
	jr z,thrown_may_move
	cp fired_mouse
	jr z,mouse_may_move
	scf
	ret
mouse_may_move:
	ld a,(ix+mouse.turned)
	or a
	ccf
	ret z
	xor a
	ld (ix+mouse.turned),a
	and a
	ret
thrown_may_move:
	ld a,(ix+actor.state)
	or a
	ret z
	scf
	ret
shot_bounds:
	ld a,(ix+actor.pos_y)
	cp 0b8h
	jp nc,shot_end
	ld a,(ix+actor.pos_x)
	cp 0b8h
	jp nc,shot_end
	ret
thrown_bounds:
	ld a,(throw_y)
	cp 0b8h
	jr c,thrown_bounds_x
	ld a,(ix+actor.pos_y)
	cp 0b8h
	jp nc,shot_end
	ret
thrown_bounds_x:
	ld a,(ix+actor.pos_x)
	cp 0c0h
	jp nc,shot_end
	ret
; B007h. A round or the missile at a wall is gone, and the missile explodes. In zone 3
; screen 6 a round passes while Snake is inside 26h to A9h or 10h to A7h.
shot_hits_wall:
	call shot_meets_walls
	ret nc
	ld a,(pager_index)
	cp zone_zanzibar_3f
	jr nz,shot_hits_wall_go
	ld a,(screen_id)
	cp 006h
	jr nz,shot_hits_wall_go
	ld a,(pos_y)
	sub 026h
	cp 084h
	ret c
	ld a,(pos_x)
	sub 010h
	cp 098h
	ret c
shot_hits_wall_go:
	call shot_nose
	call column_blocked
	ret nc
	ld b,(ix+actor.kind)
	call shot_clear
	ld a,b
	cp fired_remote
	ret nz
	ld l,(ix+actor.pos_y)
	ld h,(ix+actor.pos_x)
	ld c,000h
	jp explode
; B045h. The point that meets the wall: the missile's nose, a round itself.
shot_nose:
	ld a,(ix+actor.kind)
	cp fired_remote
	jr z,remote_nose
	ld l,(ix+actor.pos_y)
	ld h,(ix+actor.pos_x)
	ret
remote_nose:
	ld hl,remote_noses
	ld a,(ix+remote.dir)
	dec a
	add a,a
	call add_hl_a
	ld a,(ix+actor.pos_y)
	add a,(hl)
	cp 0c0h
	jr c,remote_nose_y
	ld a,0b8h
remote_nose_y:
	ld b,a
	inc hl
	ld a,(ix+actor.pos_x)
	add a,(hl)
	cp 0c0h
	jr c,remote_nose_x
	ld a,0b8h
remote_nose_x:
	ld h,a
	ld l,b
	ret
; cell1 1..4. Each pair is added to pos_y, then pos_x.
remote_noses:
	defb 000h, 004h
	defb 010h, 004h
	defb 004h, 000h
	defb 004h, 010h
; B07Fh. Carry for a round and the missile.
shot_meets_walls:
	ld a,(ix+actor.kind)
	cp fired_mouse
	jr z,shot_meets_walls_no
	cp fired_grenade
	jr z,shot_meets_walls_no
	cp fired_gas
	jr z,shot_meets_walls_no
	cp fired_stinger
	jr z,shot_meets_walls_no
	scf
	ret
shot_meets_walls_no:
	or a
	ret
; B096h. It is gone. For the mouse, song 04h, and mouse_noticed is cleared.
shot_end:
	ld a,(ix+actor.kind)
	cp fired_mouse
	jr nz,shot_clear
	call snd_stop_loop
	xor a
	ld (mouse_noticed),a
; B0A4h. Empties the slot, and drawn_weapon.
shot_clear:
	xor a
	ld (ix+actor.kind),a
	ld hl,drawn_weapon
	ld (hl),a
	ret
; B0ADh.. Copy the 15h starting bytes from story_start to story_flags.
load_story:
	ld de,story_flags
	ld hl,story_start
	ld bc,00015h
	ldir
	ret
; One line per byte, bit 7 first. The names are the flags that start set.
story_start:
	defb %00100001         ; 00h: fence_ahead, outside
	defb %01001000         ; 08h: black_color_alive, forest_ahead
	defb %11100110         ; 10h: running_man_alive, card9_missing, mines_call_due, heli_alive, holly_unseen
	defb %01001000         ; 18h: holly_free, red_blaster_alive
	defb %00000000         ; 20h
	defb %00000011         ; 28h: at_petro_fight, gear_burning
	defb %00010001         ; 30h: ultrabox_alive, predator_alive
	defb %00000001         ; 38h: night_sight_alive
	defb %00000000         ; 40h
	defb %01000001         ; 48h: hamsters_left, grey_fox_alive
	defb %00000000         ; 50h
	defb %00011100         ; 58h: burning_call_due, crevasse_ahead, brooch_call_due
	defb %11011111         ; 60h: card9_call_due, night_sight_call_due, wind_call_due, terrace_call_due, roof_call_due, box_call_due, tower_ahead
	defb %11111111         ; 68h: sand_call_due, tap_call_due, holly_call_due, duct_call_due, row_5_ahead, not_gliding, crawl_call_due, cold_key_unused
	defb %11111110         ; 70h: petro_unthanked, marv_uncalled, natasha_clue_due, natasha_ahead, petro_ahead, hamster_untold, names_untold
	defb %11111011         ; 78h: snake_loose, owl_silent, big_boss_alive, flame_unarmed, acid_ahead, chocolate_untold, wis_ohio_untold
	defb %01101010         ; 80h: cold_uncured, pigeon_loose, holly_captive, always
	defb %01000001         ; 88h: detector_missing, fox_call_due
	defb %11000001         ; 90h: heli_untold, wind_untold, snake_egg_whole
	defb %10000010         ; 98h: owl_egg_whole, roof_door_sealed
	defb %00000100         ; A0h: freq_24_ahead
; B0CEh. Set bit A in the bytes at pins_taken.
set_taken:
	ld hl,pins_taken
	jr set_bit
; B0D3h. Set bit A in the bytes at pin_flags.
set_pin:
	ld hl,pin_flags
set_bit:
	call bit_mask
	or (hl)
	ld (hl),a
	ret
; B0DCh. Set story flag A (story.inc).
set_story:
	ld hl,story_flags
	jr set_bit
; B0E1h. Add A>>3 to HL. Return 80h rotated right by A&7.
bit_mask:
	ld b,a
	rra
	rra
	rra
	and 01fh
	ld e,a
	ld d,000h
	add hl,de
	ld a,b
	and 007h
	or a
	ld a,080h
	ret z
bit_rot:
	rrca
	djnz bit_rot
	ret
; B0F6h. Return story flag A (story.inc). Z when it is clear.
test_story:
	ld hl,story_flags
test_bit:
	call bit_mask
	and (hl)
	ret
; B0FEh. Return bit A of the bytes at pin_flags.
test_pin:
	ld hl,pin_flags
	jr test_bit
; B103h.. Return bit A of the bytes at pins_taken.
test_taken:
	ld hl,pins_taken
	jr test_bit
; B108h. opening_on clear stores 0 at incoming_call. Call calls_screen_find. codec_hit clear returns.
; Otherwise arm the call mark: A is 0, so call_mark_blink draws it and plays sfx_call.
call_mark_open:
	ld a,(opening_on)
	or a
	jr nz,call_mark_test
	ld hl,incoming_call
	ld (hl),000h
call_mark_test:
	call calls_screen_find
	ld a,(codec_hit)
	or a
	ret z
	xor a
	jp corner_mark_start
; B11Fh. Starts the sign at the top right. A is 0 for CALL and 1 for GAS.
corner_mark_start:
	push af
	call clear_pages
	pop af
	ld hl,corner_mark_on
	ld (hl),001h
	inc l
	ld (hl),a
	inc l
	ld (hl),000h
	inc l
	ld (hl),00eh
	ret
; B132h. Once a frame. GAS only blinks. CALL also takes F4, except in the opening: the
; call is then answered (incoming_call) and the sign goes.
corner_mark_tick:
	ld hl,corner_mark_on
	ld a,(hl)
	or a
	ret z
	inc hl
	ld a,(hl)
	or a
	jr nz,gas_mark_blink
	call call_mark_blink
	ld a,(opening_on)
	or a
	ret nz
	ld a,(func_edge)
	and func_f4
	ret z
	ld hl,incoming_call
	ld (hl),001h
	jr corner_mark_stop
; B152h. CALL blinks with sfx_call, and stops showing after 0Eh times.
call_mark_blink:
	ld a,(corner_mark_left)
	or a
	jr z,clear_pages
	inc l
	dec (hl)
	ld a,(hl)
	and 003h
	jr nz,clear_pages
	ld a,(hl)
	rra
	bit 3,a
	jr z,clear_pages
	bit 1,a
	jr nz,clear_pages
	push af
	call call_mark_draw
	pop af
	and 001h
	ret nz
	ld hl,corner_mark_left
	dec (hl)
	jp sfx_call
; B178h. GAS blinks with sfx_gas_mark for as long as Snake is in gas. Its
; corner_mark_left never changes.
gas_mark_blink:
	ld a,(corner_mark_left)
	or a
	jr z,clear_pages
	inc l
	dec (hl)
	ld a,(hl)
	rra
	and 007h
	cp 004h
	jr nc,clear_pages
	push hl
	push af
	call gas_mark_draw
	pop af
	pop hl
	ld a,(hl)
	rra
	ret c
	and 007h
	cp 003h
	jp z,sfx_gas_mark
	ret
; B19Ah. Takes the sign away.
corner_mark_stop:
	call clear_pages
	ld hl,corner_mark_on
	ld (hl),000h
	ret
; B1A3h. Fill both pages. X is D0h, Y is 0, width 20h, height 14h, color 0.
clear_pages:
	ld a,(vram_page)
	ld d,a
	call corner_mark_wipe
	ld a,(vram_page)
	xor 001h
	ld d,a
; B1B0h. D is the page.
corner_mark_wipe:
	ld hl,0d000h
	ld bc,02014h
	xor a
	jp hmmv
; B1BAh. An explosion at HL in Snake's cell. C is explosion.how.
explode:
	ld de,(cell0)
; B1BEh. The same in cell DE. On Snake's screen only where the ground is open. In zone
; 0Ch from screen 4 on, and for part of zone 0Fh screen 0, always.
explode_at:
	ld a,(pager_index)
	cp zone_tower_floor_10
	jr z,explode_at_floor_10
	cp zone_tower_roof
	jr nz,explode_if_open
	ld a,(screen_id)
	or a
	jr nz,explode_if_open
	ld a,h
	cp 048h
	jr c,explode_if_open
	cp 0a0h
	jr nc,explode_if_open
	ld a,l
	cp 060h
	jr nc,explode_if_open
	jr explode_go
explode_if_open:
	ld a,(cell0)
	cp e
	jr nz,explode_go
	ld a,(cell1)
	cp d
	jr nz,explode_go
	push bc
	push hl
	push de
	call tile_open
	pop de
	pop hl
	pop bc
	ret c
explode_go:
	push ix
	call explosion_new
	pop ix
	ret
explode_at_floor_10:
	ld a,(screen_id)
	cp 004h
	jr c,explode_if_open
	jr explode_go
; B206h. how 0 can only take the first slot, since it is made of sprites. Any other
; looks for a free one. It is a noise, too.
explosion_new:
	ld ix,explosions
	ld a,c
	ld b,001h
	or a
	jr z,explosion_new_loop
	ld b,008h
explosion_new_loop:
	ld a,(ix+explosion.flags)
	or a
	jr z,explosion_new_go
	push de
	ld de,00008h
	add ix,de
	pop de
	djnz explosion_new_loop
	ret
explosion_new_go:
	call explosion_start
	call explosion_sound
	push ix
	call noise_make
	pop ix
	ret
; B230h. On Snake's screen sfx_explosion, on one next to it sfx_explosion_2.
explosion_sound:
	ld a,(cell0)
	sub (ix+explosion.cell0)
	jr z,explosion_sound_cell1
	jr nc,explosion_sound_cell0
	neg
explosion_sound_cell0:
	cp 002h
	ret nc
	ld a,(cell1)
	sub (ix+explosion.cell1)
	jr z,explosion_sound_far
explosion_sound_cell1:
	ld a,(cell1)
	sub (ix+explosion.cell1)
	jp z,sfx_explosion
explosion_sound_far:
	jr nc,explosion_sound_far_cell1
	neg
explosion_sound_far_cell1:
	cp 002h
	ret nc
	jp sfx_explosion_2
; B25Ah. Fills the slot. If it is drawn into the picture, the ground is kept first.
explosion_start:
	call explosion_fill
	call explosion_on_screen
	ret nz
	ld a,(ix+explosion.how)
	and 00fh
	ret z
	call explosion_save_under
	jp explosion_blit
; B26Dh. C is how, HL the place, DE the cell.
explosion_fill:
	ld (ix+explosion.flags),001h
	ld (ix+explosion.step),000h
	ld (ix+explosion.pos_y),l
	ld (ix+explosion.pos_x),h
	ld (ix+explosion.delay),003h
	ld (ix+explosion.how),c
	ld (ix+explosion.cell0),e
	ld (ix+explosion.cell1),d
	ret
; B289h. Keeps the ground under it on the other page.
explosion_save_under:
	call explosion_rects
	jp hmmm_to_other
; B28Fh. Where slot B's ground is kept.
explosion_rects:
	dec b
	ld a,b
	and 004h
	ld a,b
	ld e,090h
	jr z,explosion_rects_row
	ld e,0a0h
explosion_rects_row:
	ld a,b
	and 003h
	rlca
	rlca
	rlca
	rlca
	add a,0c0h
	ld d,a
	ld l,(ix+explosion.pos_y)
	ld h,(ix+explosion.pos_x)
	ld bc,01010h
	ret
; B2AEh. Z when it is in Snake's cell.
explosion_on_screen:
	ld a,(cell0)
	cp (ix+explosion.cell0)
	ret nz
	ld a,(cell1)
	cp (ix+explosion.cell1)
	ret
; B2BCh. Every explosion, once a frame.
explosions_walk:
	ld ix,explosions
	ld b,008h
explosions_walk_loop:
	ld a,(ix+explosion.flags)
	and 07fh
	jr z,explosions_walk_next
	push bc
	call explosion_tick
	pop bc
explosions_walk_next:
	ld de,00008h
	add ix,de
	djnz explosions_walk_loop
	ret
; B2D6h. Three pictures, 3 frames each. Then the ground is put back. It is gone at once
; when the screen changes.
explosion_tick:
	ld a,(edge_id)
	or a
	jr z,explosion_tick_go
	ld (ix+explosion.flags),000h
	ret
explosion_tick_go:
	dec (ix+explosion.delay)
	jr nz,explosion_tick_blit
	ld (ix+explosion.delay),003h
	ld a,(ix+explosion.step)
	inc a
	cp 003h
	jr nc,explosion_over
	ld (ix+explosion.step),a
	ld a,(ix+explosion.how)
	and 00fh
	ret z
	call explosion_on_screen
	ret nz
	push bc
	call explosion_put_back
	pop bc
	jp explosion_blit
explosion_tick_blit:
	ld a,(ix+explosion.how)
	and 00fh
	ret z
	call explosion_on_screen
	ret nz
	jp explosion_blit
explosion_over:
	ld (ix+explosion.flags),000h
	call explosion_on_screen
	ret nz
	ld a,(ix+explosion.how)
	and 00fh
	ret z
; B322h. Puts back the ground under it.
explosion_put_back:
	call explosion_rects
	ex de,hl
	jp hmmm_from_other
; B329h. The explosions made of sprites.
explosions_sprites:
	ld ix,explosions
	ld hl,sprite_attr+020h
	ld de,sprite_color+080h
	ld b,008h
explosions_sprites_loop:
	ld a,(ix+explosion.flags)
	and 07fh
	jr z,explosions_sprites_next
	ld a,(ix+explosion.how)
	and 00fh
	jr nz,explosions_sprites_next
	call explosion_on_screen
	jr nz,explosions_sprites_next
	push bc
	call explosion_sprites
	pop bc
explosions_sprites_next:
	push de
	ld de,00008h
	add ix,de
	pop de
	djnz explosions_sprites_loop
	ret
; B357h. Place the pattern, then fill two color slots.
explosion_sprites:
	call explosion_sprites_put
	jr explosion_colors_put
; B35Ch. C is the pattern base. DE is restored. The origin is passed to
; put_sprite and put_sprite_next.
explosion_sprites_put:
	push de
	call explosion_pattern
	ld e,(ix+explosion.pos_y)
	ld d,(ix+explosion.pos_x)
	call put_sprite
	call put_sprite_next
	pop de
	ret
; B36Eh. C becomes step * 8 + 28h.
explosion_pattern:
	ld a,(ix+explosion.step)
	rlca
	rlca
	rlca
	add a,028h
	ld c,a
	ret
; B378h. Fill two 16-byte sprite color slots at DE. The bytes come from
; the step pair.
explosion_colors_put:
	push hl
	call explosion_colors_get
	push bc
	ld h,d
	ld l,e
	inc de
	ld (hl),b
	ld bc,0000fh
	ldir
	inc de
	inc hl
	pop bc
	ld (hl),c
	ld bc,0000fh
	ldir
	inc de
	pop hl
	ret
; B392h. step 0 is 07h, 4Bh. step 1 is 0Ah, 4Bh. step 2 is 03h, 4Ch.
explosion_colors_get:
	ld a,(ix+explosion.step)
	add a,a
	ld hl,explosion_colors
	call add_hl_a
	ld b,(hl)
	inc hl
	ld c,(hl)
	ret
explosion_colors:
	defb 007h, 04bh
	defb 00ah, 04bh
	defb 003h, 04ch
; B3A6h. Its picture, copied transparently.
explosion_blit:
	ld e,(ix+explosion.pos_y)
	ld d,(ix+explosion.pos_x)
	ld a,(ix+explosion.step)
	rlca
	rlca
	rlca
	rlca
	add a,068h
	ld h,a
	ld l,0b0h
	ld bc,01010h
	ld a,(vram_page)
	rlca
	rlca
	rlca
	rlca
	or 0c8h
	jp lmmm
; B3C7h. Whoever follows Snake stands where he is.
followers_place:
	call pos_log_fill
	ld a,(follow_mode)
	cp 004h
	jr z,followers_place_holly
	ld a,003h
	ld (follower_a),a
	ld a,(follow_mode)
	cp 002h
	ret c
	ld a,003h
	ld (follower_b),a
	ret
followers_place_holly:
	ld a,003h
	ld (follower_c),a
	ret
; B3E8h. Fills the whole list with Snake's place.
pos_log_fill:
	ld hl,pos_log
	ld a,(pos_y)
	ld (hl),a
	inc l
	ld a,(pos_x)
	ld (hl),a
	inc l
	ld a,(dir)
	ld (hl),a
	ld e,l
	ld d,h
	dec l
	dec l
	inc e
	ld bc,0002dh
	ldir
	ret
; B404h. follow_mode of 3 runs follower_dir_set. Otherwise step the follower_a, follower_b, and
; follower_c records. DE is 0100h, 0080h, and 00C0h.
tick_log:
	ld a,(follow_mode)
	cp 003h
	jp z,follower_dir_set
	call trail_follower_a
	call trail_follower_b
	ld hl,follower_c
	ld de,000c0h
	jr trail_follower_b_log
; B41Ah. follower_b walks half a pixel a frame, or stands where Snake was 12 steps ago.
trail_follower_b:
	ld hl,follower_b
	ld de,00080h
trail_follower_b_log:
	ld bc,pos_log+024h
	jr follower_step
; B425h. follower_a walks 1 pixel a frame, or stands where Snake was 4 steps ago.
trail_follower_a:
	ld hl,follower_a
	ld de,00100h
	ld bc,pos_log+00ch
; B42Eh. State 1 stands still, 2 walks straight on in dir, 3 stands where Snake was some
; steps ago.
follower_step:
	ld a,(hl)
	dec a
	jr z,follower_step_off
	dec a
	jr z,follower_step_walk
	dec a
	jr z,follower_step_log
	ret
follower_step_off:
	ld a,007h
	call add_hl_a
	xor a
	ld (hl),a
	ret
follower_step_log:
	ld a,(bc)
	inc l
	inc l
	inc l
	ld (hl),a
	inc bc
	ld a,(bc)
	inc l
	inc l
	ld (hl),a
	inc bc
	ld a,(bc)
	inc l
	ld (hl),a
	inc l
	ld a,(step_frame)
	and 001h
	ld (hl),a
	ret
follower_step_walk:
	push hl
	inc l
	inc l
	ld c,(hl)
	inc l
	ld b,(hl)
	inc l
	push bc
	ld c,(hl)
	inc l
	ld b,(hl)
	inc l
	ld a,(hl)
	ld l,c
	ld h,b
	pop bc
	call follower_add
	pop hl
	cp 003h
	ld a,002h
	jr c,follower_step_put
	ld a,004h
follower_step_put:
	push hl
	call add_hl_a
	ld (hl),e
	inc l
	ld (hl),d
	pop hl
	ld a,007h
	call add_hl_a
follower_step_flip:
	ld a,(tick)
	and 007h
	ret nz
	ld a,(hl)
	xor 001h
	ld (hl),a
	ret
; B48Bh. HL is follower_a+follower.step. Bit 0 toggles when tick is a multiple of 8.
flip_follower_a:
	ld hl,follower_a+follower.step
	jr follower_step_flip
; B490h. HL is follower_b+follower.step. Bit 0 toggles when tick is a multiple of 8.
flip_follower_b:
	ld hl,follower_b+follower.step
	jr follower_step_flip
; B495h. Adds the speed BC to the word DE for a direction. Up and left take it away.
follower_add:
	push af
	dec a
	dec a
	jr z,follower_add_hl
	dec a
	jr z,follower_add_left
	dec a
	jr z,follower_add_go
	call negate_de
follower_add_hl:
	ld l,c
	ld h,b
	jr follower_add_go
follower_add_left:
	call negate_de
follower_add_go:
	add hl,de
	ld d,h
	ld e,l
	pop af
	ret
; B4AFh. stopped set returns. dir of 3 or 4 returns. Otherwise store dir
; at follower_b+follower.dir and follower_a+follower.dir and run the move state on follower_b and follower_a.
follower_dir_set:
	ld a,(stopped)
	or a
	ret nz
	ld a,(dir)
	cp 003h
	ret nc
	ld (follower_b+follower.dir),a
	ld (follower_a+follower.dir),a
	ld hl,follower_b
	ld de,00080h
	call follower_step_walk
	ld hl,follower_a
	ld de,000c0h
	jr follower_step_walk
; B4D1h. follow_mode 0 returns. A value of 3 is decremented. Then followers_place.
tick_followers:
	ld hl,follow_mode
	ld a,(hl)
	or a
	ret z
	cp 003h
	jp nz,followers_place
	dec (hl)
	jp followers_place
; B4E0h. Draw the follower_a sprites, then the follower_b pair.
draw_followers:
	call draw_follower_a
	jp draw_follower_b
; B4E6h. follower_a 0 returns. Place its sprites. follower_a+follower.shown set calls colors_follower_a.
draw_follower_a:
	ld a,(follower_a)
	or a
	ret z
	call place_follower_a
	ld a,(follower_a+follower.shown)
	or a
	call nz,colors_follower_a
	ret
; B4F6h. follower_a+follower.shown is the count. Zero, or the byte at HL at least C0h, fills
; 10h attribute bytes at DE with E0h. Otherwise place two sprites from
; the record at HL. C starts at 88h and DE at DC70h.
place_follower_a:
	ld a,(follower_a+follower.shown)
	ld de,sprite_attr+070h
	ld hl,follower_a+follower.pos_y
	ld c,088h
follower_sprites:
	or a
	jr z,sprites_four_off
	ld a,(hl)
	cp 0c0h
	jr nc,sprites_four_off
	push de
	sub 020h
	ld e,a
	inc l
	inc l
	ld a,(hl)
	sub 008h
	ld d,a
	inc l
	ld b,(hl)
	inc l
	ld a,(hl)
	ld (scratch+5),a
	ld a,c
follower_pattern:
	add a,018h
	djnz follower_pattern
	ld c,a
	pop hl
	ld b,002h
follower_sprites_loop:
	call put_sprite
	call put_sprite_next
	ld a,e
	add a,010h
	ld e,a
	ld a,(scratch+5)
	rra
	ld a,004h
	jr nc,follower_sprites_next
	ld a,00ch
follower_sprites_next:
	add a,c
	ld c,a
	djnz follower_sprites_loop
	ret
; B53Ch. Unpack two bank 08 patterns: follower_a_colors_upper_5 when scene_id is 5 and follower_a_colors_upper
; otherwise to DBC0h, then follower_a_colors_lower to DBE0h.
colors_follower_a:
	ld de,bank_08.follower_a_colors_upper
	ld a,(scene_id)
	cp 005h
	jr nz,colors_follower_a_put
	ld de,bank_08.follower_a_colors_upper_5
colors_follower_a_put:
	ld hl,sprite_color+01c0h
	call unpack_08
	ld hl,sprite_color+01e0h
	ld de,bank_08.follower_a_colors_lower
	jp unpack_08
; B558h. Fill 10h bytes at DE with E0h.
sprites_four_off:
	ld h,d
	ld l,e
	inc de
	ld (hl),0e0h
	ld bc,0000fh
	ldir
	ret
; B563h. follower_b 0 returns. Place its sprites. follower_b+follower.shown set copies the patterns.
draw_follower_b:
	ld a,(follower_b)
	or a
	ret z
	call place_follower_b
	ld a,(follower_b+follower.shown)
	or a
	call nz,colors_follower_b
	ret
; B573h. A is follower_b+follower.shown. DE is DC60h, HL is follower_b+follower.pos_y, C is 28h.
place_follower_b:
	ld a,(follower_b+follower.shown)
	ld de,sprite_attr+060h
	ld hl,follower_b+follower.pos_y
	ld c,028h
	jp follower_sprites
; B581h. Copy BB1Ah to DB80h and BB2Ch to DBA0h through unpack_08.
colors_follower_b:
	ld de,bank_08.follower_b_colors_a
	ld hl,sprite_color+0180h
	call unpack_08
	ld de,bank_08.follower_b_colors_b
	ld hl,sprite_color+01a0h
	jp unpack_08
; B593h. follower_c or follower_c+follower.shown 0 returns. DX is step+(dir-1)*2+E8h, DY is 0,
; NX is FEh, D is 1, A is 7. YMMM.
shape_follower_c:
	ld a,(follower_c)
	or a
	ret z
	ld a,(follower_c+follower.shown)
	or a
	ret z
	ld a,(follower_c+follower.dir)
	dec a
	add a,a
	add a,0e8h
	ld c,a
	ld a,(follower_c+follower.step)
	add a,c
	ld l,a
	ld h,000h
	ld d,001h
	ld e,0feh
	ld a,007h
	jp ymmm
; B5B5h. follower_c 0 returns. follower_c+follower.shown 0 fills DC58h with E0h. Otherwise place
; the sprites and copy the two patterns.
draw_follower_c:
	ld a,(follower_c)
	or a
	ret z
	ld de,sprite_attr+058h
	ld a,(follower_c+follower.shown)
	or a
	jr z,sprites_four_off
	call follower_c_sprites
	ld de,bank_08.follower_c_colors_upper
	ld hl,sprite_color+0160h
	call unpack_08
	ld de,bank_08.follower_c_colors_lower
	ld hl,sprite_color+0180h
	jp unpack_08
; B5D8h. follower_c+follower.pos_y at or above C0h fills the attribute with E0h. Y is
; pos_y-20h, X is pos_x-8, pattern base E0h. The second sprite is 10h
; lower and is written by put_sprite_next twice.
follower_c_sprites:
	ld a,(follower_c+follower.pos_y)
	cp 0c0h
	jp nc,sprites_four_off
	ex de,hl
	ld a,(follower_c+follower.pos_y)
	sub 020h
	ld e,a
	ld a,(follower_c+follower.pos_x)
	sub 008h
	ld d,a
	ld c,0e0h
	call put_sprite
	call put_sprite_next
	ld a,e
	add a,010h
	ld e,a
	call put_sprite_next
	jp put_sprite_next
; B5FFh. The box will open at Y 4Ch.
text_box_mid:
	ld l,04ch
; B601h. At Y L.
text_box_at_l:
	jr text_box_keep
; B603h. At Y 0Ch.
text_box_top:
	ld l,00ch
	jr text_box_keep
; B607h. At Y 1Ch when Snake is in the lower half (pos_y at or above 80h), else at 7Ch.
text_box_away:
	ld a,(pos_y)
	cp 080h
	ld l,01ch
	jr nc,text_box_keep
; B610h. At Y 7Ch.
text_box_low:
	ld l,07ch
; B612h. Stores the box's place, Y L and X 4, at text_box_pos and keeps the ground under
; it at (0, D8h). split_on set adds split_scroll to the dest Y. Size comes from text_box_size.
text_box_keep:
	ld h,004h
	ld a,l
	ld (text_box_pos),a
	ld a,h
	ld (text_box_pos+1),a
	ld de,000d8h
	call text_box_size
	ld a,(split_on)
	and a
	jr z,text_box_keep_page
	ld a,(split_scroll)
	add a,e
	ld e,a
text_box_keep_page:
	ld a,(vram_page)
	jp hmmm
; B633h. text_box_narrow set returns BC = B828h. Otherwise B is E0h and C stays 28h.
text_box_size:
	ld a,(text_box_narrow)
	and a
	ld bc,0b828h
	ret nz
	ld b,0e0h
	ret
; B63Eh. Source is (0, D8h). Dest is the word at text_box_pos. split_on set adds
; split_scroll to the source Y. Then hmmm_src, and clear text_box_narrow.
text_box_restore:
	ld hl,text_box_pos
	ld e,(hl)
	inc hl
	ld d,(hl)
	ld hl,000d8h
	call text_box_size
	ld a,(split_on)
	and a
	jr z,text_box_restore_go
	ld a,(split_scroll)
	add a,l
	ld l,a
text_box_restore_go:
	call hmmm_src
	xor a
	ld (text_box_narrow),a
	ret
; B65Dh. Blacks the box's band of the screen, for a box that was opened over the faces.
text_box_black:
	ld hl,text_box_pos
	ld e,(hl)
	inc hl
	ld d,(hl)
	push de
	ld h,d
	ld l,e
	ld bc,0c028h
	call hmmv_clear
	pop de
	ld hl,0bed8h
	ld d,0c2h
	ld bc,02228h
; B675h. A is vram_page shifted into the source-page bits.
hmmm_src:
	ld a,(vram_page)
	rlca
	rlca
	jp hmmm
; B67Dh. Store 2, E, D, and three zeros at pop_box.
pop_box_arm:
	xor a
	ld hl,pop_box
	ld (hl),002h
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),a
	ret
; B68Eh. Store 1 at pop_box, then a span record for E and one for D.
pop_box_shrink_arm:
	ld hl,pop_box
	ld (hl),001h
	inc l
	ld c,e
	call pop_box_shrink_axis
	inc l
	ld c,d
; B69Ah. span_ratio, then store A, A, 0, B, B, C0h.
pop_box_shrink_axis:
	call span_ratio
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),000h
	inc l
	ld (hl),b
	inc l
	ld (hl),b
	inc l
	ld (hl),0c0h
	ret
; B6ABh. C above 60h swaps C with C0h-C and returns A = 1. Otherwise A is
; the quotient and B is 1.
span_ratio:
	ld a,0c0h
	sub c
	cp c
	jr nc,span_ratio_wide
	ld b,a
	ld a,c
	ld c,b
	call span_quotient
	ld a,001h
	ret
span_ratio_wide:
	call span_quotient
	ld a,b
	ld b,001h
	ret
; B6C1h. B is how many times C subtracts from A.
span_quotient:
	ld b,000h
span_quotient_loop:
	inc b
	sub c
	jr nz,span_quotient_loop
	ret
; B6C8h. pop_box of 1 jumps to pop_box_shrink. Bits 0 and 1 set in both pop_box_y_done and
; pop_box_x_done clears pop_box. Otherwise pop_box_size grows by 4, capped at C0h, and each
; edge copies while its bit is clear.
pop_box_grow:
	ld a,(pop_box)
	dec a
	jp z,pop_box_shrink
	ld a,(pop_box_y_done)
	ld hl,pop_box_x_done
	and (hl)
	cp 003h
	jp z,pop_box_off
	ld hl,pop_box_size
	ld a,(hl)
	add a,004h
	ld (hl),a
	cp 0c0h
	jr c,pop_box_grow_go
	ld (hl),0c0h
pop_box_grow_go:
	call pop_box_pull_y
	call pop_box_pull_x
	ld hl,pop_box_y
	ld e,(hl)
	inc hl
	ld d,(hl)
	push de
	ld a,(pop_box_y_done)
	bit 0,a
	call z,pop_box_row
	pop de
	push de
	ld a,(pop_box_y_done)
	bit 1,a
	call z,pop_box_bottom
	pop de
	push de
	ld a,(pop_box_x_done)
	bit 0,a
	call z,pop_box_column
	pop de
	ld a,(pop_box_x_done)
	bit 1,a
	ret nz
	jr pop_box_right
; B71Ah. Add pop_box_size to X and clamp the width so the copy ends at C0h.
; Height is 2. Copy from the other page.
pop_box_row:
	ld h,d
	ld l,e
	ld a,(pop_box_size)
	ld b,a
	add a,h
	jr c,pop_box_row_clip
	cp 0c0h
	jr c,pop_box_row_go
pop_box_row_clip:
	ld a,0c0h
	sub h
	ld b,a
pop_box_row_go:
	ld c,002h
	jr pop_box_copy
; B72Fh. E = E+pop_box_size-2, clamped to BEh. Past BEh sets bit 1 of pop_box_y_done.
pop_box_bottom:
	ld a,(pop_box_size)
	add a,e
	sub 002h
	cp 0beh
	jr c,pop_box_bottom_go
	ld a,(pop_box_y_done)
	or 002h
	ld (pop_box_y_done),a
	ld a,0beh
pop_box_bottom_go:
	ld e,a
	cp 0c0h
	ret nc
	jr pop_box_row
; B749h. Add pop_box_size to Y and clamp the height so the copy ends at C0h.
; Width is 2.
pop_box_column:
	ld h,d
	ld l,e
	ld a,(pop_box_size)
	ld c,a
	add a,l
	jr c,pop_box_column_clip
	cp 0c1h
	jr c,pop_box_column_go
pop_box_column_clip:
	ld a,0c0h
	sub l
	ld c,a
pop_box_column_go:
	ld b,002h
pop_box_copy:
	jp hmmm_from_other
; B75Fh. D = D+pop_box_size-2, clamped to BEh. Past BEh sets bit 1 of pop_box_x_done.
pop_box_right:
	ld a,(pop_box_size)
	add a,d
	sub 002h
	cp 0beh
	jr c,pop_box_right_go
	ld a,(pop_box_x_done)
	or 002h
	ld (pop_box_x_done),a
	ld a,0beh
pop_box_right_go:
	ld d,a
	cp 0c0h
	ret nc
	jr pop_box_column
; B779h. Subtract 2 from pop_box_y. Underflow stores 0 and sets bit 0 of pop_box_y_done.
pop_box_pull_y:
	ld a,(pop_box_y)
	sub 002h
	jr nc,pop_box_pull_y_put
	ld a,(pop_box_y_done)
	or 001h
	ld (pop_box_y_done),a
	xor a
pop_box_pull_y_put:
	ld (pop_box_y),a
	ret
; B78Dh. Subtract 2 from pop_box_x. Underflow stores 0 and sets bit 0 of pop_box_x_done.
pop_box_pull_x:
	ld a,(pop_box_x)
	sub 002h
	jr nc,pop_box_pull_x_put
	ld a,(pop_box_x_done)
	or 001h
	ld (pop_box_x_done),a
	xor a
pop_box_pull_x_put:
	ld (pop_box_x),a
	ret
; B7A1h. Step the countdowns at pop_span_y, pop_span_y+3, pop_span_x, and pop_span_x+3. A count
; that hits 0 shifts the next byte down, adds 2 or -2 to the byte after
; that, and wipes a strip. pop_span_y+2 + C0h - pop_span_y+5 at or above C0h clears pop_box.
pop_box_shrink:
	ld hl,pop_span_y
	ld b,002h
	call pop_box_shrink_step
	call c,pop_box_wipe_top
	ld hl,pop_span_y+3
	ld b,0feh
	call pop_box_shrink_step
	call c,pop_box_wipe_bottom
	ld hl,pop_span_x
	ld b,002h
	call pop_box_shrink_step
	call c,pop_box_wipe_left
	ld hl,pop_span_x+3
	ld b,0feh
	call pop_box_shrink_step
	call c,pop_box_wipe_right
	ld a,(pop_span_y+5)
	ld b,a
	ld a,0c0h
	sub b
	ld b,a
	ld a,(pop_span_y+2)
	add a,b
	cp 0c0h
	ret c
pop_box_off:
	xor a
	ld (pop_box),a
	ret
; B7E1h. Decrement (HL). Nonzero returns with carry clear. At 0, copy the
; next byte down, add B to the byte after that, and return carry.
pop_box_shrink_step:
	or a
	dec (hl)
	ret nz
	ld d,h
	ld e,l
	inc l
	ldi
	ld a,(hl)
	add a,b
	ld (hl),a
	scf
	ret
; B7EEh. Y is (HL)-2. HMMV color 0, size C0h by 2, on vram_page.
pop_box_wipe_top:
	call pop_box_edge
	ld l,a
pop_box_wipe_row:
	ld h,000h
	ld bc,0c002h
	jr pop_box_wipe
; B7F9h. Y is (HL). Same size.
pop_box_wipe_bottom:
	ld l,(hl)
	jr pop_box_wipe_row
; B7FCh. X is (HL)-2. HMMV color 0, size 2 by C0h, on vram_page.
pop_box_wipe_left:
	call pop_box_edge
	ld l,000h
	ld h,a
	ld bc,002c0h
	jr pop_box_wipe
; B807h. A is (HL)-2.
pop_box_edge:
	ld a,(hl)
	dec a
	dec a
	ret
; B80Bh. X is (HL). Size 2 by C0h.
pop_box_wipe_right:
	ld h,(hl)
	ld l,000h
	ld bc,002c0h
pop_box_wipe:
	jp hmmv_clear
; B814h. B selects an 8-byte record at portrait_slots. A of 4 is Holly and clears
; story_holly_unseen. Store A+1, then 1 when portrait_wipe is set and D is at least 60h, then
; E and D, then four zeros. That case also writes portrait_wipe_wait through portrait_wipe_pass.
; Jump to face_put with the original A.
portrait_arm:
	cp 004h
	jr nz,portrait_arm_id
	ld hl,story_flags+(story_holly_unseen>>3)
	res 7-(story_holly_unseen&7),(hl)
portrait_arm_id:
	inc a
	ld c,a
	ld a,b
	rlca
	rlca
	rlca
	ld hl,portrait_slots
	call add_hl_a
	ld (hl),c
	ld b,000h
	ld a,(portrait_wipe)
	or a
	jr z,portrait_arm_put
	ld a,d
	cp 060h
	jr c,portrait_arm_put
	inc b
portrait_arm_put:
	inc l
	ld (hl),b
	push bc
	inc l
	ld (hl),e
	inc l
	ld (hl),d
	inc l
	xor a
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),a
	inc l
	ld (hl),a
	pop bc
	ld a,b
	or a
	jr z,portrait_arm_draw
	ld hl,portrait_wipe_wait
	ld (hl),004h
	inc l
	ld (hl),000h
	inc l
	ld (hl),e
	ld a,e
	add a,02eh
	inc l
	ld (hl),a
	inc l
	ld (hl),d
	inc l
	ld (hl),000h
portrait_arm_draw:
	ld a,c
	dec a
	jp face_put
; B866h. A selects the record. An empty record returns. Clear it and HMMV
; a 20h by 30h rectangle at its position. scene_id set uses vram_page.
; Otherwise HMMV page 0, unless seq_id is not 4 and grey_fox_on or big_boss_on is set.
; intro_step clear also HMMVs page 1.
portrait_clear:
	rlca
	rlca
	rlca
	ld hl,portrait_slots
	call add_hl_a
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	inc l
	inc l
	ld e,(hl)
	inc l
	ld d,(hl)
	ld h,d
	ld l,e
	ld bc,02030h
	ld a,(scene_id)
	or a
	jr z,portrait_clear_page_0
	jp hmmv_clear
portrait_clear_page_0:
	ld a,(seq_id)
	cp 004h
	jr z,portrait_clear_both
	ld a,(grey_fox_on)
	or a
	ret nz
	ld a,(big_boss_on)
	or a
	ret nz
portrait_clear_both:
	xor a
	ld d,a
	push bc
	push hl
	call hmmv
	pop hl
	pop bc
	ld a,(intro_step)
	or a
	ret nz
	xor a
	ld d,001h
	jp hmmv
; B8ACh. Every 8th tick increments portrait_tick, then steps both portrait_slots records.
portraits_tick:
	ld a,(tick)
	and 007h
	jr nz,portraits_loop
	ld hl,portrait_tick
	inc (hl)
portraits_loop:
	ld hl,portrait_slots
	ld b,002h
portraits_next:
	ld a,(hl)
	or a
	push hl
	push bc
	call nz,portrait_slot_tick
	pop bc
	pop hl
	ld de,00008h
	add hl,de
	djnz portraits_next
	ret
; B8CCh. The next byte is the flag. 1 runs portrait_wipe_in. 2 runs portrait_wipe_out.
; Any other flag draws the slot.
portrait_slot_tick:
	inc hl
	ld a,(hl)
	dec a
	jr z,portrait_wipe_in
	dec a
	jp z,portrait_wipe_out
	dec hl
	ld a,(hl)
	push af
	push hl
	call portrait_id
	pop hl
	pop bc
	push bc
	push hl
	call portrait_mouth
	pop hl
	pop af
	jp portrait_eyes
; B8E8h. Count portrait_wipe_wait. At 0, reload it from portrait_wipe_pass xor 1, plus 1, and copy
; two rows from the other page. portrait_wipe_step below 0Ch adds 4 to CAD3h and
; subtracts 4 from CAD4h. At 0Ch, portrait_wipe_pass 0 rewrites portrait_wipe_wait through portrait_wipe_pass.
; Otherwise clear portrait_wipe and the flag, and store 18h, 46h, 90h.
portrait_wipe_in:
	ld d,h
	ld e,l
	ld hl,portrait_wipe_wait
	dec (hl)
	ret nz
	ld a,(portrait_wipe_pass)
	xor 001h
	inc a
	ld (hl),a
	push de
	call portrait_rows_show
	pop de
	ld hl,portrait_wipe_step
	inc (hl)
	ld a,(hl)
	cp 00ch
	jr nc,portrait_wipe_in_end
	jr portrait_wipe_next
; portrait_wipe_pass 0 takes portrait_wipe_second. Otherwise clear the flag and store the row.
portrait_wipe_in_end:
	ld hl,portrait_wipe_pass
	ld a,(hl)
	or a
	jr z,portrait_wipe_second
	xor a
	ld hl,portrait_wipe
	ld (hl),a
	ld (de),a
	inc l
	ld (hl),002h
	inc l
	ld (hl),a
	inc l
	ld (hl),018h
	inc l
	ld (hl),046h
	inc l
	ld (hl),090h
	inc l
	ld (hl),a
	ret
; Rewrite portrait_wipe_pass to 1 and walk CAD5h back through portrait_wipe_wait.
portrait_wipe_second:
	inc (hl)
	dec l
	ld (hl),090h
	dec l
	ld (hl),047h
	dec l
	ld (hl),019h
	dec l
	ld (hl),000h
	dec l
	ld (hl),001h
	ret
; B935h. Copy two 20h by 1 rows from the other page. Y is CAD3h and CAD4h.
; X is CAD5h.
portrait_rows_show:
	inc l
	inc l
	ld e,(hl)
	inc l
	ld a,(hl)
	inc l
	ld d,(hl)
	push af
	push de
	call portrait_row_copy
	pop de
	pop af
	ld e,a
; B944h. H is X, L is Y. Size is 20h by 1.
portrait_row_copy:
	ld l,e
	ld h,d
	ld bc,02001h
	jp hmmm_from_other
; B94Ch. The same, but the face goes.
portrait_wipe_out:
	ld d,h
	ld e,l
	ld hl,portrait_wipe_wait
	dec (hl)
	ret nz
	ld a,(portrait_wipe_pass)
	xor 001h
	inc a
	ld (hl),a
	push de
	call portrait_rows_wipe
	pop de
	ld hl,portrait_wipe_step
	inc (hl)
	ld a,(hl)
	cp 00ch
	jr nc,portrait_wipe_out_end
; Add 4 to CAD3h and subtract 4 from CAD4h.
portrait_wipe_next:
	inc l
	ld a,(hl)
	add a,004h
	ld (hl),a
	inc l
	ld a,(hl)
	sub 004h
	ld (hl),a
	ret
portrait_wipe_out_end:
	ld hl,portrait_wipe_pass
	ld a,(hl)
	or a
	jr z,portrait_wipe_second
	xor a
	ld hl,portrait_wipe
	ld (hl),a
	ld (de),a
	ld a,001h
	jp portrait_clear
; B985h. HMMV those two rows in color 0 on vram_page.
portrait_rows_wipe:
	inc l
	inc l
	ld a,(hl)
	inc l
	ld d,(hl)
	inc l
	ld h,(hl)
	ld l,a
	push de
	push hl
	call portrait_row_wipe
	pop hl
	pop de
	ld l,d
; B995h. H is X, L is Y. Size is 20h by 1. Color is 0.
portrait_row_wipe:
	ld a,(vram_page)
	ld d,a
	xor a
	ld bc,02001h
	jp hmmv
; B9A0h. scene_id of 3 with call_going set returns 0Ch when speaker_id is 7Ch, and 8
; otherwise. Otherwise return one more than the index of speaker_id in
; portrait_ids. No match returns 1.
portrait_id:
	ld a,(scene_id)
	cp 003h
	jr nz,portrait_id_find
	ld a,(call_going)
	or a
	jr z,portrait_id_find
	ld a,(speaker_id)
	cp 07ch
	ld a,00ch
	ret z
	ld a,008h
	ret
portrait_id_find:
	ld a,(speaker_id)
	ld b,000h
	ld hl,portrait_ids
portrait_id_loop:
	cp (hl)
	jr z,portrait_id_hit
	inc b
	inc hl
	bit 4,b
	jr z,portrait_id_loop
	ld b,000h
portrait_id_hit:
	ld a,b
	inc a
	ret
portrait_ids:
	defb 076h,077h,079h,07ah,078h,07bh,07eh,07dh
	defb 07fh,07ch,0d4h,0dbh,0deh,000h,000h,000h
; B9DEh. The mouth of the face in slot A. The one who speaks moves it while the letters
; come.
portrait_mouth:
	ld e,a
	ld a,b
	or a
	ret z
	ld a,e
	ld e,000h
	cp b
	jr z,portrait_mouth_place
	ld e,001h
portrait_mouth_place:
	ld a,e
	ld (scratch+2),a
	ld a,b
	dec a
	push af
	inc hl
	inc hl
	ld e,(hl)
	inc l
	ld d,(hl)
	ld hl,bank_2c_2d.mouth_recs
	call face_part_place
	pop af
	push bc
	ld b,a
	ld a,(equipped_item)
	dec a                         ; cigarettes
	ld a,b
	ld b,000h
	jr nz,portrait_mouth_pick
	or a
	jr nz,portrait_mouth_pick
	ld b,002h
portrait_mouth_pick:
	ld a,(scratch+2)
	or a
	ld a,000h
	jr nz,portrait_mouth_draw
	ld a,(text_state)
	or a
	ld a,000h
	jr nz,portrait_mouth_draw
	ld a,(speaker_id)
	or a
	jr z,portrait_mouth_draw
	ld a,(text_x)
	cp 040h
	jr nc,portrait_mouth_move
	xor a
	jr portrait_mouth_draw
portrait_mouth_move:
	ld a,(tick)
	rra
	rra
	and 001h
portrait_mouth_draw:
	add a,b
	pop bc
	jp face_part_put
; BA39h. DE is the position at HL+2. Store A-1 at scratch+7. Call eye_frame_far,
; then face_part_place with HL = 9611h and A = scratch+7. Jump to face_part_put.
portrait_eyes:
	inc hl
	inc hl
	ld e,(hl)
	inc l
	ld d,(hl)
	dec a
	ld (scratch+7),a
	call eye_frame_far
	push af
	ld hl,bank_2c_2d.eye_recs
	ld a,(scratch+7)
	call face_part_place
	pop af
	jp face_part_put
; BA53h. On a new screen: is it full of gas? gas_rooms lists them, and room 2Eh is one
; during an alarm. In any other the gauge goes full again and is wiped, except in room
; 31h during an alarm, which keeps the infrared lock.
gas_room_scan:
	xor a
	ld (corner_mark_on),a
	ld (gas_room_on),a
	ld a,(tile_kind)
	or a
	jr nz,gas_room_scan_gfx
	xor a
	ld (gauge_on),a
gas_room_scan_gfx:
	ld a,(gfx_id)
	cp 02eh
	jr nz,gas_room_walk
	ld a,(phase)
	or a
	jr z,gas_room_walk
	ld a,001h
	jp gas_room_start
gas_room_walk:
	ld hl,gas_rooms
; Three-byte records: pager, flags, screen. FFh ends the list.
gas_room_walk_loop:
	ld a,(hl)
	cp 0ffh
	jr z,gas_room_scan_miss
	push hl
	ld a,(pager_index)
	cp (hl)
	jr nz,gas_room_walk_next
	inc hl
	call gas_room_phase
	jr c,gas_room_walk_next
	call gas_room_match
	jp z,gas_room_take
gas_room_walk_next:
	pop hl
	inc hl
	inc hl
	inc hl
	jr gas_room_walk_loop
gas_room_scan_miss:
	ld a,(gfx_id)
	cp 031h
	jr nz,gas_room_scan_refill
	ld a,(phase)
	or a
	ret nz
gas_room_scan_refill:
	ld a,(equipped_item)
	cp equip_mask
	ld a,020h
	jr nz,gas_room_scan_store
	ld a,040h
gas_room_scan_store:
	ld (gas_left),a
	ld a,040h
	ld (gas_left_drawn),a
	call clear_pages
	ld a,(tile_kind)
	or a
	ret nz
	jp gauge_area_clear
; BAC1h. A low nibble of 1 asks for an alarm. Carry when there is none.
gas_room_phase:
	ld a,(hl)
	and 00fh
	ret z
	ld a,(phase)
	and a
	ccf
	ret z
	and a
	ret
; BACDh. Z when screen_id is this record's. A high nibble of 1 is Running Man's room,
; and only while running_man_gas is 1.
gas_room_match:
	ld a,(hl)
	inc hl
	and 0f0h
	jr nz,gas_room_match_room
gas_room_match_screen:
	ld a,(screen_id)
	cp (hl)
	ret
gas_room_match_room:
	ld a,(gfx_id)
	cp 029h
	ret nz
	ld a,(running_man_gas)
	dec a
	jr z,gas_room_match_screen
	xor a
	sub 0a0h
	ret
gas_rooms:
	defb 003h,000h,001h
	defb 003h,000h,002h
	defb 003h,000h,007h
	defb 007h,010h,002h
	defb 007h,010h,003h
	defb 007h,010h,004h
	defb 007h,010h,005h
gas_rooms_alarm:
	defb 003h,001h,003h
	defb 003h,001h,004h
	defb 003h,001h,008h
	defb 003h,001h,009h
	defb 003h,001h,00dh
	defb 003h,001h,00eh
	defb 003h,001h,011h
	defb 003h,001h,012h
	defb 0ffh
; BB16h. Pop the record and take its low nibble.
gas_room_take:
	pop hl
	inc hl
	ld a,(hl)
	and 00fh
; BB1Bh. Snake is in gas. A is 1 when it ends with the alarm (gas_alert_only). Clears
; the count and draws the gauge. DFF1h and DFF3h are cleared too, and nothing reads
; them.
gas_room_start:
	ld (gas_alert_only),a
	ld hl,gas_room_on
	ld (hl),001h
	call gas_colors_set
	ld a,001h
	ld (gauge_on),a
	call corner_mark_start
	xor a
	ld (0dff1h),a
	ld (0dff3h),a
	call gas_wait_set
; BB38h. Draw the gas_left_max meter and its frame. The frame is 40h wide with the gas mask, 20h without.
draw_gas_meter:
	call gas_frame_draw
	ld a,(equipped_item)
	cp equip_mask
	ld a,040h
	jr z,gas_room_start_draw
	ld a,020h
gas_room_start_draw:
	call gauge_box_draw
	jp gas_gauge_draw
; BB4Ch. Once a frame. Without gas, an alarm fills the rooms listed from gas_rooms_alarm
; on, and rooms 0Dh, 2Eh and 31h. With gas, every gas_wait frames the gauge loses 2, and
; once it is empty the life bar does. The gas of an alarm ends with it.
gas_room_tick:
	ld a,(gas_room_on)
	or a
	jr z,gas_room_idle
	ld (gauge_on),a
	ld a,(in_car)
	or a
	jr nz,gas_room_leave
	ld a,(gas_alert_only)
	or a
gas_room_tick_test:
	jr z,gas_room_breathe
	ld a,(phase)
gas_room_tick_over:
	or a
	jr nz,gas_room_breathe
	ld (gauge_on),a
	call gauge_area_clear
	call map_colors_set
	call gas_room_clear
	jp clear_pages
gas_room_breathe:
	ld a,(player_health)
	or a
	jr z,gas_room_dead
	call gas_flash
gas_room_breathe_edge:
	ld a,(edge_id)
	or a
	jr nz,gas_room_clear
	jr gas_room_drain
gas_room_dead:
	xor a
	ld (gas_room_on),a
	call map_colors_set
	jp die_begin
gas_room_idle:
	ld hl,gas_gauge_due
	ld a,(hl)
	or a
	jr z,gas_room_alarm
	ld (hl),000h
gas_room_leave:
	call gauge_area_clear
	call clear_pages
	jr gas_room_clear
gas_room_alarm:
	ld a,(phase)
	cp phase_alert
	ret c
	ld a,(gfx_id)
	or a
	jr nz,gas_room_alarm_gfx
	ld hl,gas_rooms_alarm
	jp gas_room_walk_loop
gas_room_alarm_gfx:
	ld a,(gfx_id)
	cp 00dh
	jr z,gas_room_alarm_start
	cp 02eh
	jr z,gas_room_alarm_start
	cp 031h
	ret nz
gas_room_alarm_start:
	ld a,001h
	jp gas_room_start
gas_room_drain:
	ld a,(busy)
	or a
	ret nz
	ld hl,gas_wait
	dec (hl)
	ret nz
	call gas_wait_set
	ld a,(gas_left)
	or a
	jr z,bar_drop
	call drain_gas
	jp gas_gauge_draw
; BBE0h. Subtract 2 from gas_left, floored at 0.
drain_gas:
	ld hl,gas_left
; BBE3h. Subtract 2 from (HL), floored at 0.
less_2:
	ld a,(hl)
	sub 002h
	jr nc,less_2_put
	xor a
less_2_put:
	ld (hl),a
	ret
bar_drop:
	call drop_level
	jp life_bar_draw
; BBF1h. Subtract 2 from player_health. Zero jumps to call_heal_auto.
drop_level:
	ld hl,player_health
	call less_2
	ld a,(player_health)
	or a
	ret nz
	jp call_heal_auto
; BBFFh. No gas here.
gas_room_clear:
	xor a
	ld (gas_room_on),a
	ld (corner_mark_on),a
	ret
; BC07h. Frames between two losses in the gas: 8, or 10h when he crouches or wears the
; gas mask, 18h with both. Crawling counts as crouching, act_span does not. Measured in
; openMSX: 8, 16, 16 and 24 frames.
gas_wait_set:
	ld b,000h
	ld a,(player_state)
	cp act_crouch
	jr nz,gas_wait_set_mask
	ld b,002h
gas_wait_set_mask:
	ld a,(equipped_item)
	cp equip_mask
	jr nz,gas_wait_set_put
	inc b
gas_wait_set_put:
	ld a,b
	ld hl,gas_waits
	call lookup_byte
	ld (gas_wait),a
	ret
gas_waits:
	defb 008h,010h,010h,018h
; BC29h. Every 40h frames the palette of the gas room goes through three steps and back.
gas_flash:
	ld a,(tick)
	ld b,a
	and 003h
	ret nz
	ld a,b
	rra
	rra
	and 00fh
	jp z,map_colors_set
	ld b,000h
	cp 00ah
	jr z,gas_flash_put
	inc b
	cp 00ch
	jr z,gas_flash_put
	inc b
	cp 00eh
	ret nz
gas_flash_put:
	ld a,b
	jp gas_colors_set
; BC4Bh. What lies on the ground: Snake takes what he touches, but not while he looks
; through the binoculars, leaves the screen, or is hidden under something.
pins_touch:
	ld a,(equipped_item)
	cp equip_binoculars
	ret z
	ld a,(edge_id)
	or a
	ret nz
	call pins_wait
	ret c
	ld ix,pins
	ld b,004h
pins_touch_loop:
	call pin_body_box
	jr nz,pins_touch_next
	exx
	call pin_reach
	exx
	jr nc,pins_touch_next
	call box_hit_far
	call c,pin_use
pins_touch_next:
	exx
	ld de,00004h
	add ix,de
	exx
	djnz pins_touch_loop
	ret
; BC7Ch. Cards 2, 3 and 8 cannot be taken while something still explodes, as their boss
; has just been beaten. Not on prison B3.
pins_wait:
	ld a,(pager_index)
	cp zone_prison_b3
	jr z,pins_wait_no
	ld hl,pins
	ld b,004h
pins_wait_loop:
	ld a,(hl)
	cp pin_card2
	jr z,pins_wait_test
	cp pin_card3
	jr z,pins_wait_test
	cp pin_card8
	jr z,pins_wait_test
	ld de,00004h
	add hl,de
	djnz pins_wait_loop
pins_wait_no:
	and a
	ret
pins_wait_test:
	ld hl,explosions
	ld b,008h
	ld de,00008h
pins_wait_test_loop:
	ld a,(hl)
	or a
	jr nz,pins_wait_yes
	add hl,de
	djnz pins_wait_test_loop
	and a
	ret
pins_wait_yes:
	scf
	ret
; BCB0h. Bit 0 of the pickup's Y: clear, only Snake's feet reach it, set, his whole
; body.
pin_body_box:
	ld a,(ix+pin.coord_l)
	rra
	jp nc,snake_body_box_far
	jp ply_box_far
; BCBAh. The box of the pickup in HL and DE. With bit 0 of its X set, a crouching Snake
; cannot take it.
pin_reach:
	ld a,(ix+pin.kind)
	and a
	ret z
	ld a,(ix+pin.coord_h)
	rra
	jr nc,pin_reach_go
	ld a,(crouched)
	and a
	ret nz
pin_reach_go:
	ld a,(ix+pin.coord_l)
	and 0feh
	add a,010h
	ld l,a
	ld a,(ix+pin.coord_h)
	and 0feh
	add a,008h
	ld h,a
	ld de,00810h
	scf
	ret
; BCDFh. Bit 7 of byte 3 set skips open_pin. pin_take grants the item,
; then pin_sound plays sfx_pickup. The zone 00 truck's B1 ration was
; pin_ration1 at pins: the kind cleared, then rec_ration1 and its BCD count
; became 1, and the song followed once item_give returned.
pin_use:
	push bc
	push ix
	pop hl
	ld a,(hl)
	push af
	ld e,l
	ld d,h
	inc de
	inc de
	inc de
	ld a,(de)
	rla                     ; bit 7 set skips open_pin
	push hl
	call nc,open_pin
	pop hl
	call pin_take
	pop af
	call pin_sound
	pop bc
	ret
; BCFAh. Play sfx_pickup. pin_take has already consumed the kind.
pin_sound:
	jp sfx_pickup
; BCFDh. Byte 3: bit 6 selects set_pin, and the low 6 bits are the index.
; 3Fh skips set_taken. 9 skips set_pin. Clear the pin, call item_give,
; then item_flags_far. A-1Ch below 6 dispatches pickup_acts. item_give runs the id.
pin_take:
	ld e,l
	ld d,h
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	ex de,hl
	bit 6,a
	jr nz,pin_take_flag
	and 03fh
	cp 03fh
	jr z,pin_take_give
	push hl
	call set_taken
	pop hl
	jr pin_take_give
pin_take_flag:
	and 03fh
	cp 009h
	jr z,pin_take_give
	push hl
	call set_pin
	pop hl
pin_take_give:
	ld a,(hl)
	ld (hl),000h
	call item_give
	push af
	call item_flags_far
	pop af
	sub 01ch
	cp 006h
	ret nc
	call dispatch_a

pickup_acts:
	defw snake_egg_start_far
	defw owl_egg_start_far
	defw id_ret
	defw cards_to_red
	defw cards_to_blue
	defw cards_to_green
pickup_acts_end:
; BD3Fh. The red card replaces cards 1 to 3: their records are cleared.
cards_to_red:
	ld hl,rec_card1
	call cards_clear
	ld bc,equip_card1*100h+equip_card4
	ld e,equip_red
	jr card_equip_swap
; BD4Ch. The blue card replaces cards 4 to 6.
cards_to_blue:
	ld hl,rec_card4
	call cards_clear
	ld bc,equip_card4*100h+equip_card7
	ld e,equip_blue
	jr card_equip_swap
; BD59h. The green card replaces cards 7 to 9.
cards_to_green:
	ld hl,rec_card7
	call cards_clear
	ld bc,equip_card7*100h+equip_spray
	ld e,equip_green
	jr card_equip_swap
; BD66h. Clears three records at HL.
cards_clear:
	ld bc,0000bh
	jp fill_byte
; BD6Ch. If the equipped card is one of the three, ids B to C-1, the new one E is
; equipped in its place.
card_equip_swap:
	ld a,(equipped_item)
	cp b
	ret c
	cp c
	ret nc
	ld a,e
	ld (equipped_item),a
	jp call_hud_equip_redraw
; BD7Ah. Call pin_in_dark, then pin_box.
open_pin:
	push hl
	call pin_in_dark
	pop hl
	jp pin_box
; BD82h. A at or above 32h takes pickup_useless.
pickup_give:
	cp pin_fish_bones
	jr nc,pickup_useless
; BD86h. Call item_own with A-1, then item_stock and counts_draw. Call
; box_open with A-1. pin_handgun is slot 0, the record at weapon_recs.
; The screen 09 truck pin did that, and byte 1 became 30h.
; pin_ammo is slot 30h. item_stock_count returns FFh, and add_ammo fills the
; handgun and the submachine gun. item_own also stores 1 at rec_ammo,
; which discard_start later clears.
; pin_ration1 is slot 2Dh, the 4-byte record at rec_ration1.
item_give:
	push af
	dec a
	push af
	call item_own
	pop af
	call item_stock
	call counts_draw
	pop af
	push af
	dec a
	call box_open
	pop af
	ret
; BD9Bh. The rubbish from a trash bag, ids from 32h (bank_07.bag_supply): nothing is
; added, and a second text says that Snake throws it away.
pickup_useless:
	dec a
	call box_open
	ld hl,pickup_box_more
	ld (hl),001h
	ret
; BDA5h. B is 1 and C is 7. Add that to the slot, then counts_draw.
add_0107:
	ld bc,00107h
	call bcd_add
	jr counts_draw
; BDADh. Sets owned in record A. The ret is dispatch index 2.
item_own:
	call item_rec_at
	ld (hl),001h
id_ret:
	ret
; BDB3h. C is A. item_stock_count returns the addend. FFh is pin_ammo, the only
; FFh in that table. It jumps to add_ammo. Any other byte is added to slot C.
item_stock:
	ld c,a
	call item_stock_count
	ld b,a
	cp 0ffh
	jr z,add_ammo
; BDBCh. A is C. Add B to that slot.
bcd_add:
	ld a,c
; BDBDh. Add B as BCD to byte 1 of slot A. A carry increments byte 2.
; C below 0Dh, or in 2Dh..2Fh, compares the sum with the rank word from
; item_cap or rank_word. A smaller word replaces the sum. Slots 2Dh..2Fh
; are the three rations, and their list is cap_ration.
item_count_add:
	call item_rec_at
	inc hl
	ld (scratch+010h),hl
	ld a,(hl)
	add a,b
	daa
	ld (hl),a
	inc hl
	ld e,a
	ld d,(hl)
	jr nc,item_count_cap
	call bcd_add_one
	ld d,a
item_count_cap:
	ld a,c
	cp 00dh
	jr c,item_count_cap_weapon
	cp 02dh
	ret c
	cp 030h
	ret nc
	ld hl,bank_06.cap_ration
	call rank_word
	jr item_count_cap_test
item_count_cap_weapon:
	call item_cap
item_count_cap_test:
	and a
	push hl
	sbc hl,de
	pop hl
	ret nc
	ex de,hl
	ld hl,(scratch+010h)
	ld (hl),e
	inc hl
	ld (hl),d
	ret
; BDF5h. Add 50h BCD to the handgun and 60h BCD to the submachine gun.
; item_count_add caps each at the rank word of its list. Rank 0 caps the
; handgun at 60h and the submachine gun at 100h. The screen 0Ah pin
; took the handgun from 28h to that cap, and stored 60h in the
; submachine gun while its owned byte stayed 0.
add_ammo:
	xor a
	ld bc,05000h
	call item_count_add
	ld a,001h
	ld bc,06001h
	jr item_count_add
; BE03h. HL is record A of weapon_recs, from 0. The equipment follows from 0Eh.
item_rec_at:
	ld hl,weapon_recs
	add a,a
	add a,a
	jp add_hl_a
; BE0Bh. Record equipped_weapon, then equipped_item when it is in 20h..22h.
counts_draw:
	call weapon_count_draw
	jr ration_count_draw
; BE10h. seq_id 0 uses equipped_weapon. Otherwise menu_item. Pass A-1 with DE = E088h.
weapon_count_draw:
	ld a,(seq_id)
	or a
	ld a,(equipped_weapon)
	jr z,weapon_count_draw_id
	ld a,(menu_item)
weapon_count_draw_id:
	dec a
	ld de,0e088h
	jr count_draw_at
; BE22h. seq_id 0 uses equipped_item. Otherwise menu_item. A ration becomes
; that id plus 0Dh, with DE = E0B8h.
ration_count_draw:
	ld a,(seq_id)
	or a
	ld a,(equipped_item)
	jr z,ration_count_draw_id
	ld a,(menu_item)
ration_count_draw_id:
	cp equip_ration1
	ret c
	cp equip_empty35
	ret nc
	add a,00dh
	ld de,0e0b8h
; HL is byte 2 of slot A. call_bcd_draw.
count_draw_at:
	call item_rec_at
	inc hl
	inc hl
	call call_bcd_draw
	ret
; BE42h. Carry when the count of weapon A is 0.
weapon_is_empty:
	ld de,weapon_recs
count_is_zero:
	call item_count_ptr
	ld a,(hl)
	or a
	ret nz
	inc hl
	ld a,(hl)
	or a
	ret nz
	scf
	ret
; BE51h. One more of weapon A, and he owns it.
weapon_put_back:
	ld de,weapon_recs
	call item_count_ptr
	dec hl
	ld (hl),001h
	inc hl
	call bcd_inc
	jr weapon_count_draw
; BE60h. Uses up one of weapon A. The guns stay selected at 0. Anything else is gone
; when its count is 0: not owned, not equipped, and off the HUD.
weapon_spend:
	push af
	ld de,weapon_recs
	call item_count_ptr
	call bcd_dec
	call weapon_count_draw
	pop af
	cp 002h
	ret z
	cp 001h
	ret z
	call weapon_is_empty
	ret nc
	dec hl
	dec hl
	xor a
	ld (hl),a
	ld (equipped_weapon),a
	ld (player_state),a
	ld (op_id),a
	ld (resume_state),a
	ld a,(b3_arrival)
	or a
weapon_spend_empty:
	ret nz
	ld hl,0d874h
	jp hud_slot_blank
; BE93h. HL is the count of record A, from 1, of the table at DE.
item_count_ptr:
	dec a
	ld l,a
	ld h,000h
	add hl,hl
	add hl,hl
	add hl,de
	inc hl
	ret
; BE9Ch. Subtract 1 as BCD. A borrow also subtracts 1 from the next byte.
bcd_dec:
	call bcd_sub
	inc hl
	ret nc
bcd_sub:
	ld a,(hl)
	sub 001h
	daa
	ld (hl),a
	ret
; BEA7h. Add 1 as BCD. A carry also adds 1 to the next byte.
bcd_inc:
	call bcd_add_one
	inc hl
	ret nc
; BEACh. Add 1 to (HL) as BCD.
bcd_add_one:
	ld a,(hl)
	add a,001h
	daa
	ld (hl),a
	ret
; BEB2h. Carry when the count of equipment A is 0.
equip_is_empty:
	ld de,equip_recs
	jr count_is_zero
; BEB7h. Uses up one of equipment A. Then it tests the weapon record of the same number,
; not the equipment's, and clears owned there when that count is 0. For the rations that
; lands on the blue card, the green card and card 1, for the medicine on the lighter.
; One he has counts 1, so nothing is lost. The callers test the right record with
; equip_is_empty.
equip_spend:
	push af
	ld de,equip_recs
	call item_count_ptr
	call bcd_dec
	call ration_count_draw
	pop af
	call weapon_is_empty
	ret nc
	dec hl
	dec hl
	ld (hl),000h
	ret
; BECEh. Set pickup_box_on. Save the rectangle, fill it with 99h, and jump to
; 0631Ah. A is still the id.
box_open:
	push af
	ld hl,pickup_box_on
	ld (hl),001h
	call box_rect
	push hl
box_open_text:
	push bc
	call box_save
	pop bc
	pop hl
	call pickup_box_fill
	pop af
	jp pickup_text_draw
; BEE5h. X is 30h. Y is 0Ch when pos_y is at least 70h, and 9Ch otherwise.
; BC is 6018h.
box_rect:
	ld hl,0300ch
	ld bc,06018h
	ld a,(pos_y)
	cp 070h
	ret nc
	ld l,09ch
	ret
; BEF4h. Copy that rectangle to Y E0h. The source page is vram_page.
box_save:
	ld de,030e0h
	ld a,(vram_page)
	and 001h
	jp hmmm
; BEFFh. Fill it with 99h on vram_page and outline it in color 7.
pickup_box_fill:
	ld a,(vram_page)
	ld d,a
	ld a,099h
	push hl
	push bc
	call hmmv
	pop de
	pop hl
	ld a,(vram_page)
	ld c,007h
	jp rect
; BF14h.. pickup_box_more of 2 waits for an edge. Otherwise bits 4 or 5 of input,
; or any edge, continue. Zero clears pickup_box_on and copies the saved rectangle
; back. A set byte clears it, fills 99h, and jumps to pickup_text_useless.
pickup_box_tick:
	ld hl,pickup_box_more
	ld a,(hl)
	cp 002h
	jr nz,pickup_box_held
	ld a,(input_edge)
	and 03fh
	ret z
	jr pickup_box_next
pickup_box_held:
	ld a,(input)
	and 030h
	jr nz,pickup_box_next
	ld a,(input_edge)
	and 03fh
	ret z
pickup_box_next:
	ld a,(hl)
	or a
	jr nz,pickup_box_useless
	xor a
	ld (pickup_box_on),a
	call box_rect
	ld de,030e0h
	ex de,hl
	ld a,(vram_page)
	rlca
	rlca
	and 00ch
	jp hmmm
pickup_box_useless:
	ld (hl),000h
	call box_rect
	call pickup_box_fill
	jp pickup_text_useless
; BF55h. Carry when the room is dark and the thing on the ground cannot be seen: two
; screens of 3F, screen 10h and room 0Ch there, three screens of 4F, by the light flag
; of each. Not with the night vision goggles.
pin_in_dark:
	ld a,(equipped_item)
	cp equip_night
	jr z,pin_in_dark_no
	ld a,(pager_index)
	cp zone_zanzibar_3f
	jr nz,pin_in_dark_4f
	ld a,(gfx_id)
	or a
	jr nz,pin_in_dark_room
	ld hl,dark_3f_00
	ld a,(screen_id)
	or a
	jr z,pin_in_dark_test
	cp 005h
	jr z,pin_in_dark_test
	ld hl,dark_3f_10
	cp 010h
	jr z,pin_in_dark_test
	or a
	ret
pin_in_dark_room:
	ld hl,dark_room_0c
	cp 00ch
	jr z,pin_in_dark_test
pin_in_dark_no:
	or a
	ret
pin_in_dark_4f:
	ld a,(pager_index)
	cp zone_zanzibar_4f
	jr nz,pin_in_dark_no
	ld a,(gfx_id)
	or a
	ret nz
	ld hl,dark_4f_05
	ld a,(screen_id)
	cp 005h
	jr z,pin_in_dark_test
	ld hl,dark_4f_0e
	cp 00eh
	jr z,pin_in_dark_test
	cp 013h
	jr z,pin_in_dark_test
	or a
	ret
pin_in_dark_test:
	ld a,(hl)
	or a
	ret z
	scf
	ret
; BFB0h. The word PAUSE, on and off with F1. The sound stops meanwhile. While Metal Gear
; scrolls in there is no word.
pause_box:
	or a
	jr z,pause_box_off
	call snd_stash
	ld a,(b3_arrival)
	or a
	ret nz
	call word_letters_load
	ld hl,04c58h
	ld de,0c000h
	ld bc,02810h
	push hl
	call hmmm_to_other
	pop de
	ld hl,pause_cells
	ld bc,00205h
	call grid_lmmm3_page_40
	jp glyphs_y40
pause_cells:
	defb 01ah,001h,00fh,01dh,009h,01bh,002h,019h,01eh,00ah
; BFE2h. Copy that rectangle back, then a 40h by 10h block from (C0h, 0)
; onto the other page. b3_arrival set returns.
pause_box_off:
	call snd_unstash
	ld a,(b3_arrival)
	or a
	ret nz
	ld hl,0c000h
	ld de,04c58h
	ld bc,02810h
	push hl
	call hmmm_from_other
	pop hl
	ld e,l
	ld d,h
	ld bc,04010h
	jp hmmm_to_other
