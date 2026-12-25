; Pair 32/33 at 8000h / A000h. page_pair_32 maps it (page_8000_32 in bank 09).
;
; The texts that are not said on the radio: the bosses, the children, the scenes and the
; last talk, the names of the things and the captions of the two menus. The call at the
; start of the game (text_opening_01 on) is here too, and its list, call_opening, is in
; pair 30/31. From BE5Fh on the pair holds the same glyph lists as bank 35h.
;
; The box texts use the grammar described in bank_30_31.asm. The names and captions are
; plain strings: tile ids, FEh for a new row, F8h for an escape, FFh at the end. The two
; titles of the menus start with X and Y, and FEh is followed by a new X and Y.
;
; Labels: text_ is a box text, _lines the texts of one part of a scene, pickup_name_ the
; name of a thing, caption_ a caption of the menus, speaker_name_ a name that a text can
; print.

; 8000h. Six words that banks 1-3 read by fixed address.
slots_8000:
	defw scene_texts             ; list_kind2, by D
	defw child_texts             ; touch_text_open, by guard.route
	defw speaker_names           ; blit_speaker, by A
	defw pickup_obtained         ; pickup_text_draw
	defw pickup_no_use           ; pickup_text_useless
	defw pickup_names            ; pickup_text_draw, by A
; 800Ch. 27 words, one for each part of a scene in which somebody talks. scene_talk_run
; (bank 09) goes through the lines with scene_line. A record is 3 bytes: a text, and the
; frames to wait before the next one. FFh there is the last line, and the byte after it
; is the frames to wait before the scene goes on.
slots_800c:
	defw petro_scene_lines
	defw rest_scene_face_lines
	defw rest_scene_last_lines
	defw rest_scene_petro_lines
	defw rest_scene_lines
	defw toilet_scene_lines
	defw toilet_scene_face_lines
	defw toilet_scene_lines_2
	defw toilet_scene_last_lines
	defw bridge_scene_lines_2
	defw bridge_scene_last_lines
	defw bridge_scene_lines
	defw blast_scene_snake_lines
	defw blast_scene_natasha_lines
	defw blast_scene_petro_lines
	defw blast_scene_fox_calls_lines
	defw blast_scene_fox_lines
	defw blast_scene_last_lines
	defw holly_scene_lines
	defw holly_scene_goodbye_lines
	defw holly_scene_face_lines
	defw back_scene_lines
	defw back_scene_face_lines
	defw back_scene_lines_2
	defw rescue_scene_lines
	defw rescue_scene_lines_2
	defw rescue_scene_last_lines
; 8042h. Five words: the texts of the last talk (epilogue_text_word), then what the two
; menus draw, the title of the first, the captions of both, and the title of the second.
slots_8042:
	defw epilogue_texts
	defw weapon_menu_title
	defw weapon_captions
	defw equip_captions
	defw equip_menu_title
; 804Ch. The lines of petro_scene_talk.
petro_scene_lines:
	defw text_petro_free_01
	defb 001h
	defw text_petro_free_02
	defb 001h
	defw text_petro_free_03
	defb 001h
	defw text_petro_free_04
	defb 001h
	defw text_petro_free_05
	defb 001h
	defw text_petro_free_06
	defb 001h
	defw text_petro_free_07
	defb 001h
	defw text_petro_free_08
	defb 001h
	defw text_petro_free_09
	defb 001h
	defw text_petro_free_10
	defb 0ffh
	defb 001h
; 806Bh. The lines of rest_scene_talk.
rest_scene_lines:
	defw text_rest_01
	defb 001h
	defw text_rest_02
	defb 001h
	defw text_rest_03
	defb 001h
	defw text_rest_04
	defb 0ffh
	defb 001h
; 8078h. The lines of rest_scene_face_talk.
rest_scene_face_lines:
	defw text_rest_05
	defb 001h
	defw text_rest_06
	defb 001h
	defw text_rest_07
	defb 001h
	defw text_rest_08
	defb 001h
	defw text_rest_09
	defb 001h
	defw text_rest_10
	defb 001h
	defw text_rest_11
	defb 001h
	defw text_rest_12
	defb 001h
	defw text_rest_13
	defb 001h
	defw text_rest_14
	defb 001h
	defw text_rest_15
	defb 001h
	defw text_rest_16
	defb 001h
	defw text_rest_17
	defb 001h
	defw text_rest_18
	defb 001h
	defw text_rest_19
	defb 001h
	defw text_rest_20
	defb 001h
	defw text_rest_21
	defb 001h
	defw text_rest_22
	defb 001h
	defw text_rest_23
	defb 0ffh
	defb 001h
; 80B2h. The lines of rest_scene_petro_talk.
rest_scene_petro_lines:
	defw text_rest_24
	defb 0ffh
	defb 001h
; 80B6h. The lines of rest_scene_last_talk.
rest_scene_last_lines:
	defw text_rest_25
	defb 001h
	defw text_rest_26
	defb 0ffh
	defb 001h
; 80BDh. The lines of toilet_scene_talk.
toilet_scene_lines:
	defw text_toilet_01
	defb 0ffh
	defb 001h
; 80C1h. The lines of toilet_scene_face_talk.
toilet_scene_face_lines:
	defw text_toilet_02
	defb 001h
	defw text_toilet_03
	defb 001h
	defw text_toilet_04
	defb 001h
	defw text_toilet_05
	defb 001h
	defw text_toilet_06
	defb 001h
	defw text_toilet_07
	defb 001h
	defw text_toilet_08
	defb 001h
	defw text_toilet_09
	defb 001h
	defw text_toilet_10
	defb 001h
	defw text_toilet_11
	defb 001h
	defw text_toilet_12
	defb 0ffh
	defb 001h
; 80E3h. The lines of toilet_scene_talk_2.
toilet_scene_lines_2:
	defw text_toilet_13
	defb 001h
	defw text_toilet_14
	defb 0ffh
	defb 001h
; 80EAh. The lines of toilet_scene_last_talk.
toilet_scene_last_lines:
	defw text_toilet_15
	defb 020h
	defw text_toilet_16
	defb 0ffh
	defb 001h
; 80F1h. The lines of bridge_scene_talk.
bridge_scene_lines:
	defw text_bridge_01
	defb 001h
	defw text_bridge_02
	defb 001h
	defw text_bridge_03
	defb 0ffh
	defb 002h
; 80FBh. The lines of bridge_scene_talk_2.
bridge_scene_lines_2:
	defw text_bridge_04
	defb 001h
	defw text_bridge_05
	defb 0ffh
	defb 002h
; 8102h. The lines of bridge_scene_last_talk.
bridge_scene_last_lines:
	defw text_bridge_06
	defb 0ffh
	defb 002h
; 8106h. The lines of blast_scene_snake_calls.
blast_scene_snake_lines:
	defw text_blast_01
	defb 0ffh
	defb 002h
; 810Ah. The lines of blast_scene_natasha_line.
blast_scene_natasha_lines:
	defw text_blast_02
	defb 001h
	defw text_blast_03
	defb 001h
	defw text_blast_04
	defb 001h
	defw text_blast_05
	defb 001h
	defw text_blast_06
	defb 001h
	defw text_blast_07
	defb 001h
	defw text_blast_08
	defb 001h
	defw text_blast_09
	defb 001h
	defw text_blast_10
	defb 001h
	defw text_blast_11
	defb 0c0h
	defw text_blast_12
	defb 0ffh
	defb 002h
; 812Ch. The lines of blast_scene_petro_shout.
blast_scene_petro_lines:
	defw text_blast_12
	defb 0ffh
	defb 002h
; 8130h. The lines of blast_scene_fox_calls.
blast_scene_fox_calls_lines:
	defw text_blast_13
	defb 001h
	defw text_blast_14
	defb 0ffh
	defb 002h
; 8137h. The lines of blast_scene_fox_talk.
blast_scene_fox_lines:
	defw text_blast_15
	defb 001h
	defw text_blast_16
	defb 0ffh
	defb 002h
; 813Eh. The lines of blast_scene_last_talk.
blast_scene_last_lines:
	defw text_blast_17
	defb 0ffh
	defb 002h
; 8142h. The lines of holly_scene_face_talk.
holly_scene_face_lines:
	defw text_holly_free_01
	defb 001h
	defw text_holly_free_02
	defb 001h
	defw text_holly_free_03
	defb 001h
	defw text_holly_free_04
	defb 001h
	defw text_holly_free_05
	defb 001h
	defw text_holly_free_06
	defb 001h
	defw text_holly_free_07
	defb 001h
	defw text_holly_free_08
	defb 001h
	defw text_holly_free_09
	defb 001h
	defw text_holly_free_10
	defb 001h
	defw text_holly_free_11
	defb 001h
	defw text_holly_free_12
	defb 001h
	defw text_holly_free_13
	defb 001h
	defw text_holly_free_14
	defb 001h
	defw text_holly_free_15
	defb 001h
	defw text_holly_free_16
	defb 001h
	defw text_holly_free_17
	defb 0ffh
	defb 002h
; 8176h. The lines of holly_scene_talk.
holly_scene_lines:
	defw text_holly_free_18
	defb 001h
	defw text_holly_free_19
	defb 0ffh
	defb 002h
; 817Dh. The lines of holly_scene_goodbye.
holly_scene_goodbye_lines:
	defw text_holly_free_20
	defb 001h
	defw text_holly_free_21
	defb 001h
	defw text_holly_free_22
	defb 001h
	defw text_holly_free_23
	defb 001h
	defw text_holly_free_24
	defb 001h
	defw text_holly_free_25
	defb 0ffh
	defb 002h
; 8190h. The lines of back_scene_talk.
back_scene_lines:
	defw text_back_01
	defb 0ffh
	defb 002h
; 8194h. The lines of back_scene_face_talk.
back_scene_face_lines:
	defw text_back_02
	defb 001h
	defw text_back_03
	defb 001h
	defw text_back_04
	defb 001h
	defw text_back_05
	defb 001h
	defw text_back_06
	defb 001h
	defw text_back_07
	defb 001h
	defw text_back_08
	defb 001h
	defw text_back_09
	defb 001h
	defw text_back_10
	defb 001h
	defw text_back_11
	defb 001h
	defw text_back_12
	defb 001h
	defw text_back_13
	defb 001h
	defw text_back_14
	defb 001h
	defw text_back_15
	defb 001h
	defw text_back_16
	defb 0ffh
	defb 002h
; 81C2h. The lines of back_scene_talk_2.
back_scene_lines_2:
	defw text_back_17
	defb 001h
	defw text_back_18
	defb 001h
	defw text_back_19
	defb 0ffh
	defb 002h
; 81CCh. The lines of rescue_scene_talk.
rescue_scene_lines:
	defw text_escape_01
	defb 060h
	defw text_escape_02
	defb 0ffh
	defb 060h
; 81D3h. The lines of rescue_scene_talk_2.
rescue_scene_lines_2:
	defw text_escape_03
	defb 0ffh
	defb 060h
; 81D7h. The lines of rescue_scene_last_talk.
rescue_scene_last_lines:
	defw text_escape_04
	defb 0c0h
	defw text_escape_05
	defb 0c0h
	defw text_escape_06
	defb 0ffh
	defb 0c0h
; 81E1h. 35 words, one text for each guard.route of a child. 0Ch to 0Eh have none, and
; 0Fh is the pigeon's.
child_texts:
	defw text_child_jet_stream      ; 00h
	defw text_child_cold_water      ; 01h
	defw text_child_blonde          ; 02h
	defw text_child_current         ; 03h
	defw text_child_waterway        ; 04h
	defw text_child_swamp           ; 05h
	defw text_child_trucks          ; 06h
	defw text_child_parent          ; 07h
	defw text_child_pineapples      ; 08h
	defw text_child_pineapples      ; 09h
	defw text_child_filled_in       ; 0Ah
	defw text_child_mannequins      ; 0Bh
	defw 00000h                     ; 0Ch
	defw 00000h                     ; 0Dh
	defw 00000h                     ; 0Eh
	defw text_pigeon_note           ; 0Fh
	defw text_child_guns            ; 10h
	defw text_child_medicine        ; 11h
	defw text_child_anthem          ; 12h
	defw text_child_toilet          ; 13h
	defw text_child_locker          ; 14h
	defw text_child_brooch          ; 15h
	defw text_child_medicine        ; 16h
	defw text_child_hide_and_seek   ; 17h
	defw text_child_not_here        ; 18h
	defw text_child_stinger         ; 19h
	defw text_child_guns            ; 1Ah
	defw text_child_acid            ; 1Bh
	defw text_child_chocolate       ; 1Ch
	defw text_child_parent          ; 1Dh
	defw text_child_laser_fence     ; 1Eh
	defw text_child_animals         ; 1Fh
	defw text_child_owl             ; 20h
	defw text_child_parent          ; 21h
	defw text_child_terrace         ; 22h
; 8227h. A child on Zanzibar B2: the reservoir gives a cold.
text_child_cold_water:
	defb speaker_child
	text "スイコウの水はつめたいからながく" ; The reservoir water is cold, so if you stay
	defb newline
	text "入っているとカゼひくよ" ; in it too long you'll catch a cold.
	defb end_delay
; 8247h. A child on Zanzibar B2: the blonde lady.
text_child_blonde:
	defb speaker_child
	text "おにいちゃん、あのブロンドのおね" ; Hey mister, that blonde
	defb newline
	text "ぇちゃんとトモダチ？" ; lady, are you friends?
	defb end_delay
; 8264h. A child on Zanzibar B2: a jet stream leads to the other building.
text_child_jet_stream:
	defb speaker_child
	text "このスイコウはジェット水リュウで" ; This reservoir connects by a jet stream
	defb newline
	text "むこうのビルとつながってるんだっ" ; to the building over there,
	defb newline
	text "て" ; they say.
	defb end_delay
; 828Ah. A child in room 26h, Zanzibar B2: the young lady isn't here.
text_child_not_here:
	defb speaker_child
	text "かた目のおじちゃんにミドリのフク" ; The one-eyed man asked me to tell
	defb newline
	text "の人がきたらつたえてくれって・" ; whoever comes in green...
	defb wait_key
	text "おねえちゃんはここにはいない" ; ...that the young lady isn't
	defb newline
	text "って" ; here.
	defb end_delay
; 82C0h. A child on Zanzibar B2: the old waterway.
text_child_waterway:
	defb type_slow
	defb speaker_child
	text "スイコウの下にね。。。" ; Under the reservoir...
	defb newline
	text "ふるい地下水道があるんだってさ" ; there's an old underground waterway, they say.
	defb end_delay
; 82E3h. A child on Zanzibar B2: give yourself to the current.
text_child_current:
	defb speaker_child
	text "ながれにさからってはいけない" ; You mustn't fight the current,
	defb newline
	text "って、かた目のおじちゃんが・" ; the one-eyed man said.
	defb wait_key
	text "ながれに身をまかせると見えなか" ; Give yourself to the current and things
	defb newline
	text "ったものが見えてくるって。。。" ; you couldn't see come into view, he said...
	defb newline
	text "なんのことかわかる？" ; Do you know what that means?
	defb end_delay
; 8331h. The last line of the text before it, a second time. No table points at it.
unrefd_child_current_1:
	text "なんのことかわかる？" ; Do you know what that means?
	defb end_delay
; 833Ch. The same line again.
unrefd_child_current_2:
	text "なんのことかわかる？" ; Do you know what that means?
	defb end_delay
; 8347h. A child in room 30h: animals are kept in the northwest.
text_child_animals:
	defb speaker_child
	text "ここから、西北のところに動物のシ" ; Northwest of here there's a place
	defb newline
	text "イク所があるの" ; where they keep animals.
	defb end_delay
; 8366h. A child in room 30h: at night the laser fence goes out.
text_child_laser_fence:
	defb speaker_child
	text "ここはね、夜になるとジカハツデン" ; At night this place makes its own
	defb newline
	text "なんだ・だからデンリョクのいるレ" ; power. So the laser fence, which needs
	defb newline
	text "ーザーフェンスはきえるんだ・" ; electricity, goes out.
	defb wait_key
	text "そうなったらボクらも中であそべる" ; Then we can play inside too.
	defb newline
	text "んだ・見つかるとおこられるけど" ; We get scolded if we're caught, though.
	defb end_delay
; 83BCh. Three children, on Tower floor 10 and in rooms 2Fh and 36h: the one-eyed man is
; like a parent.
text_child_parent:
	defb speaker_child
	text "かた目のおじちゃんはボクらのおや" ; The one-eyed man is like a parent
	defb newline
	text "がわりさ・おじちゃんは大人がきら" ; to us. He hates
	defb newline
	text "いなんだ" ; grown-ups.
	defb end_delay
; 83E7h. A child in room 30h: the owl cries at night.
text_child_owl:
	defb speaker_child
	text "夜、ふくろうがなくから。。。" ; At night the owl cries...
	defb newline
	text "こわくてねむれないの" ; I'm too scared to sleep.
	defb end_delay
; 8403h. A child in room 37h, Tower floor 20: the terrace and the hang glider.
text_child_terrace:
	defb speaker_child
	text "そこのベランダはパラシュートこう" ; That terrace was built for parachute
	defb newline
	text "か用につくられたんだよ・" ; drop training.
	defb wait_key
	text "でもハングライダーだったら。。。" ; But with a hang glider...
	defb newline
	text "もっととおくへいけるだろうなぁ" ; you could go much farther, I bet.
	defb end_delay
; 8444h. A child on Tower floor 10: the way to a terrace was filled in.
text_child_filled_in:
	defb speaker_child
	text "この前までこの南にベランダがあっ" ; Until recently there was a terrace south
	defb newline
	text "たんだけど通路がうめられたんだ" ; of here, but the passage was filled in.
	defb end_delay
; 846Ah. Two children on Tower floor 10: the green things like pineapples.
text_child_pineapples:
	defb speaker_child
	text "この南にミドリのパイナップルみ" ; South of here there used to be lots
	defb newline
	text "たいなものがいっぱいあったんだけ" ; of green things like pineapples,
	defb newline
	text "ど" ; there were.
	defb end_delay
; 848Fh. A child in room 2Fh: chocolate is in the B1 ration.
text_child_chocolate:
	defb speaker_child
	text "ギブ。ミー。キョコレート！" ; Give me chocolate!
	defb newline
	text "にいちゃん、B1レーションもって" ; Mister, don't you have a B1
	defb newline
	text "ない？" ; ration?
	defb wait_key
	text "B1レーションにチョコレートがは" ; The B1 ration has chocolate
	defb newline
	text "いってるんだ" ; in it.
	defb end_delay
; 84CBh. The last line of the text before it, a second time. No table points at it.
unrefd_child_chocolate:
	text "いってるんだ" ; in it.
	defb end_delay
; 84D2h. A child in room 2Bh: the acid keeps the rats away.
text_child_acid:
	defb speaker_child
	text "収容所の中はネズミがおおいんだ・" ; There are lots of rats in the prison.
	defb newline
	text "ネズミはスになんでももちこんじゃ" ; Rats carry anything
	defb newline
	text "うんだ・" ; into their nests.
	defb wait_key
	text "だからネズミよけにノウリュウサン" ; So they leave concentrated sulfuric acid
	defb newline
	text "をおいてあるんだってさ" ; out to keep the rats away, they say.
	defb end_delay
; 851Bh. A child behind Zanzibar: a truck went over the swamp.
text_child_swamp:
	defb speaker_child
	text "ここはそこなしぬまだからちかづく" ; This is a bottomless swamp, so they say
	defb newline
	text "と危ないんだって・" ; it's dangerous to go near.
	defb newline
	text "けど。。ボクたしかに見たんだ・" ; But... I definitely saw it.
	defb wait_key
	text "大きなトラックがこの上を通ってい" ; A big truck passing
	defb newline
	text "くのを・しんじてくれる？" ; over it. Do you believe me?
	defb end_delay
; 856Ah. A child behind Zanzibar: the trucks.
text_child_trucks:
	defb speaker_child
	text "ここからよくトラックがではいりし" ; Trucks come and go
	defb newline
	text "てるよ" ; from here a lot.
	defb end_delay
; 8580h. A child in room 29h: where the Stinger went.
text_child_stinger:
	defb speaker_child
	text "タイクウミサイル、スティンガー" ; An anti-air missile, a Stinger,
	defb newline
	text "だろっ？" ; right?
	defb wait_key
	text "この前、戦シャにソウビするとかな" ; The other day, to mount it on a tank
	defb newline
	text "んかで、ザンジバービルの1Fの西" ; or something, they took it to the factory
	defb newline
	text "ガワのコウジョウにもってったよ" ; on the west side of 1F in the Zanzibar Building.
	defb end_delay
; 85CBh. Two children, in rooms 09h and 29h: people who carry guns.
text_child_guns:
	defb type_fast
	defb speaker_child
	text "わたし、ジュウをもった人、" ; I hate people
	defb newline
	text "大きらい！！" ; who carry guns!!
	defb end_delay
; 85E4h. A child in room 14h, Zanzibar 4F: the brooch in the sauna and the freezer.
text_child_brooch:
	defb speaker_child
	text "ヒミツをおしえてあげる？" ; Want me to tell you a secret?
	defb wait_key
	text "ナターシャねぇちゃんのね・" ; Natasha's
	defb newline
	text "ブローチね。。サウナやレイトウコ" ; brooch... put it in the sauna or the
	defb newline
	text "に入るとかたちがかわるのよ" ; freezer and its shape changes.
	defb end_delay
; 8620h. A child in room 15h, Zanzibar 4F: hide and seek.
text_child_hide_and_seek:
	defb type_fast
	defb speaker_child
	text "あっ、みつかっちゃった！" ; Ah, you found me!
	defb newline
	text "。。。かくれんぼしてたの" ; ...We were playing hide and seek.
	defb end_delay
; 863Ch. A child in room 13h, Zanzibar 4F: Natasha's locker.
text_child_locker:
	defb speaker_child
	text "ナターシャねえちゃんのロッカーは" ; Natasha's locker is
	defb newline
	text "いちばん右上よ・サウナから上がっ" ; the top one on the far right. I saw it a lot
	defb newline
	text "てきた時によく見たわ" ; when I came up from the sauna.
	defb end_delay
; 866Fh. A child in room 10h, Zanzibar 4F: where the toilet is.
text_child_toilet:
	defb speaker_child
	text "ここにはトイレがひとつしかないの" ; There's only one toilet here.
	defb newline
	text "・このかいの南東にあるんだけど" ; It's in the southeast of this floor,
	defb newline
	text "。。。夜、こわくて" ; ...and at night I'm scared.
	defb end_delay
; 869Eh. A child on Zanzibar 4F: the mannequins.
text_child_mannequins:
	defb speaker_child
	text "このオクにマネキンの兵タイさんが" ; Further in there are lots of
	defb newline
	text "いっぱいあるよ・" ; soldier mannequins.
	defb end_delay
; 86BAh. A child in room 0Fh, Zanzibar 4F: the grown-ups stand still for the anthem.
text_child_anthem:
	defb speaker_child
	text "ここの大人たちはコッカがかかると" ; The grown-ups here stand at attention
	defb newline
	text "キリツしてしまうんだ・" ; when the national anthem plays.
	defb newline
	text "それがきまりなんだって" ; That's the rule, they say.
	defb end_delay
; 86E6h. Two children, in rooms 0Fh and 14h, Zanzibar 4F: medicine for a cold.
text_child_medicine:
	defb speaker_child
	text "カゼをひいた時はイム室にいってク" ; When you catch a cold, go to the medical room
	defb newline
	text "スリをもらえばいいんだ" ; and get medicine.
	defb end_delay
; 8706h. A child: binoculars that see at night. No table points at it (docs/UNUSED.md).
unrefd_child_night_binoculars:
	defb speaker_child
	text "夜でも見えるソウガンキョウってし" ; Have you heard of binoculars
	defb newline
	text "ってる？" ; you can see with even at night?
	defb end_delay
; 871Fh. Snake reads the note on the pigeon's leg.
text_pigeon_note:
	defb type_slow
	defb speaker_snake
	text "ん？。。。" ; Hmm?...
	defb newline
	text "ハトの足にカミがしばってあるぞ" ; There's paper tied to the pigeon's leg.
	defb wait_key
	text "HELP！ WIS、0HI0"
	defb newline
	text "KIO MARV。。。"
	defb wait_key
	text "Hだけが小文じ？" ; Only the H is lowercase?
	defb newline
	text "マルフ博士のでん言なのか？" ; Is it a radio message from Dr. Marv?
	defb newline
	text "なんの意味だろうか？" ; What could it mean?
	defb end_delay
; 877Ch. 24 words, the texts before and after the bosses. list_kind2 picks one by D.
scene_texts:
	defw text_black_color_trick     ; 00h
	defw text_black_color           ; 01h
	defw text_black_color_end       ; 02h
	defw text_running_man           ; 03h
	defw text_running_man_back      ; 04h
	defw text_running_man_gas       ; 05h
	defw text_running_man_end       ; 06h
	defw text_big_boss_talk         ; 07h
	defw text_ultrabox              ; 08h
	defw text_grey_fox_burning      ; 09h
	defw text_red_blaster_trap      ; 0Ah
	defw text_red_blaster           ; 0Bh
	defw text_predator              ; 0Ch
	defw text_metal_gear_fox        ; 0Dh
	defw text_metal_gear_fox_2      ; 0Eh
	defw text_grey_fox              ; 0Fh
	defw text_grey_fox_end          ; 10h
	defw text_big_boss_voice        ; 11h
	defw text_big_boss              ; 12h
	defw text_grey_fox_talk         ; 13h
	defw text_petro_marv_dead       ; 14h
	defw text_petro_neck            ; 15h
	defw text_petro_beaten          ; 16h
	defw text_petro_end             ; 17h
; 87ACh. The voice that is not Dr. Marv's, before Black Color shows himself.
text_black_color_trick:
	defb type_slow
	defb speaker_marv
	text "ふふ。。。おろかな、" ; Heh... foolish
	defb newline
	text "FOX HOUNDER！" ; Fox Hounder!
	defb wait_type
	defb speaker_marv
	text "マルフ博士はここにはいないっ！" ; Dr. Marv is not here!
	defb newline
	text "こんな安っぽいハッシンキでだまそ" ; Trying to fool us with a cheap transmitter
	defb newline
	text "うとはFOX HOUNDもソウト" ; like this, FOXHOUND is quite
	defb newline
	text "ウ、ジダイおくれだな" ; behind the times.
	defb end_key
; 8807h. Black Color, before his fight.
text_black_color:
	defb speaker_black_color
	text "オレはBLACK COLOR" ; I am Black Color,
	defb newline
	text "NASAのタイチキュウ外カンキョ" ; of NASA's special unit for environments
	defb newline
	text "ウトクシュブタイ出身・" ; beyond Earth.
	defb wait_key
	text "世界ーのハイテクフセイキ戦ブタイ" ; Let me see the true strength of the world's
	defb newline
	text "、FOX HOUNDとやらのジツ" ; finest high-tech irregular-warfare unit,
	defb newline
	text "リョクを見せてもらおうか！" ; this FOXHOUND of yours!
	defb wait_key
	text "こいっ！FOX HOUNDER" ; Come on, Fox Hounder!
	defb end_key
; 887Bh. Black Color, beaten: he is Schneider.
text_black_color_end:
	defb type_slow
	defb speaker_black_color
	text "。。。SNAKE"
	defb wait_type,type_slow
	defb speaker_snake
	text "だれだ？。。なぜ、名前を" ; Who's there? ...Why do you know my name?
	defb wait_type
	defb speaker_black_color
	text "オ、オレだ。。。シュナイダー・" ; I-it's me... Schneider
	defb newline
	text "カイル。シュナイダーだ・" ; Kyle. Schneider.
	defb newline
	text "おぼえているか？" ; Do you remember?
	defb wait_type
	defb speaker_snake
	text "シュナイダー？" ; Schneider?
	defb newline
	text "。。。あのOUTER HEAVE" ; ...The resistance
	defb newline
	text "Nのレジスタンスだった？" ; from Outer Heaven?
	defb wait_key
	text "しかし、あの時。。。ヤツらにころ" ; But that time... you should have been
	defb newline
	text "されたはず" ; killed by them.
	defb wait_type
	defb speaker_black_color
	text "SNAKE、" ; Snake,
	defb newline
	text "お前もまだあまいな・" ; you're still naive.
	defb wait_key
	text "オレがころされかけたのはヤツら" ; It wasn't them who nearly killed me.
	defb newline
	text "にではない、お前らとお前らの" ; It was you, and your
	defb newline
	text "クニにだ" ; country.
	defb wait_type,type_slow
	defb speaker_snake
	text "シュナイダー？イミがわからん" ; Schneider? I don't follow.
	defb wait_type
	defb speaker_black_color
	text "。。。SNAKE、お前がメタル。" ; ...Snake, after you destroyed
	defb newline
	text "ギアをハカイしたあと、" ; Metal Gear,
	defb wait_key
	text "NATO軍による大キボなOUTE" ; NATO carried out a large-scale
	defb newline
	text "R HEAVENバクゲキがおこな" ; bombing of Outer Heaven.
	defb newline
	text "われた・" ; It did.
	defb wait_key
	text "レジスタンスであったわれわれも" ; We of the resistance,
	defb newline
	text "OUTER HEAVENの女コド" ; and the women and children of Outer Heaven...
	defb newline
	text "モも。。。みんな見すてられた・" ; we were all abandoned.
	defb wait_key
	text "カレらはモウカの中でにげまとい" ; They fled through the hellfire
	defb newline
	text "。。。のたれ死んでいった" ; ...and died in the streets.
	defb wait_type,type_slow
	defb speaker_snake
	text "そんな、ばかな。。。" ; That's... impossible...
	defb wait_type
	defb speaker_black_color
	text "もともとOUTER HEAVEN" ; The children of Outer Heaven were war orphans
	defb newline
	text "のコドモたちは世界カッコクからあ" ; and refugees gathered from countries
	defb newline
	text "つめられた戦ソウコジやナンミンだ" ; all over the world.
	defb newline
	text "・" ; They were.
	defb wait_key
	text "ヤツらにとってカレらのようなコド" ; To them, children like that
	defb newline
	text "モたちはふれたくはないソンザイだ" ; were an existence they didn't want
	defb newline
	text "った。。。" ; to touch...
	defb wait_type,type_slow
	defb speaker_snake
	text "。。。まさか" ; ...No.
	defb wait_type
	defb speaker_black_color
	text "お前らも同じだ・" ; You're the same.
	defb newline
	text "いずれわすれられる。。。" ; You'll be forgotten too, in time...
	defb newline
	text "しかし、あの人は。。。" ; But that man...
	defb wait_type,type_slow
	defb speaker_snake
	text "あ。の。人。。。？" ; Th-that man...?
	defb wait_type
	defb speaker_black_color
	text "にげまとうわれわれを救ってくれた" ; The one who saved us as we fled
	defb newline
	text "のは。。。あのお方・" ; ...was that man.
	defb wait_key
	text "あの人はわれわれのしたことをゆる" ; He forgave what we had done,
	defb newline
	text "してくれた上、われわれにあたらし" ; and on top of that he gave us new
	defb newline
	text "いトチやカゾクをあたえてくれた" ; land and families.
	defb newline
	text "。。。" ; He did...
	defb wait_type
	defb speaker_snake
	text "あの人。。。もしや？" ; That man... could it be?
	defb wait_type
	defb speaker_black_color
	text "SNAKE、今にお前もわかる・" ; Snake, you'll understand in time.
	defb newline
	text "あの人のすばらしさが。。。" ; How wonderful that man is...
	defb wait_type
	defb speaker_black_color
	text "SNAKE。。。お前にはかりはあ" ; Snake... you're the one person
	defb newline
	text "ってこそうらみはない・" ; I bear no grudge against.
	defb newline
	text "博士の場所をおしえてやろう・" ; I'll tell you where the doctor is.
	defb wait_key
	text "あの人のイシにさからうことではな" ; It isn't going against that man's will...
	defb newline
	text "い。。。博士のカンキンされている" ; Find the guard of the solitary cell
	defb newline
	text "ドクボウのみはりをさがすんだ・" ; where the doctor is held.
	defb wait_key
	text "その男をビコウすれば。。。ドクボ" ; Tail that man... and you'll reach
	defb newline
	text "ウへたどりつける・" ; the solitary cell.
	defb wait_key
	text "男のトクチョウはグリーンベレーを" ; His mark is the green beret
	defb newline
	text "かぶっている・1Fにいるはずだ・" ; he wears. He should be on 1F.
	defb newline
	text "いいか。。グリーンベレーだ・" ; Listen... a green beret.
	defb wait_key
	text "グリーンベレーの男をビコウしろ！" ; Tail the man in the green beret!
	defb newline
	defb end_key
; 8BDAh. Running Man, before his run.
text_running_man:
	defb speaker_running_man
	text "ひさしぶりのキャクジンか？" ; A guest, after all this time?
	defb newline
	text "。。。いいところに来たぜ・" ; ...You came to a good place.
	defb wait_key
	text "これからひとっぱしりしようとおも" ; I was just thinking of going
	defb newline
	text "っていたところだ・" ; for a little run.
	defb wait_key
	text "オレはRUNNING MAN" ; I am Running Man,
	defb newline
	text "世界ーシュン足なヨウヘイだ・" ; the world's fastest mercenary.
	defb newline
	text "オレの足についてこれるかな？" ; Can you keep up with my legs?
	defb wait_type,type_fast
	defb speaker_running_man
	text "見てろっ！！" ; Watch this!!
	defb end_delay
; 8C4Eh. Running Man, back from his run.
text_running_man_back:
	defb type_slow
	defb speaker_running_man
	text "。。。ハァ。。ハァ。。。どうだ？" ; ...Hah... hah... well?
	defb newline
	text "はやいだろう？" ; Fast, aren't I?
	defb newline
	text "そろそろホンバンといこうかっ！" ; Time for the real thing!
	defb end_delay
; 8C79h. Running Man lets the nerve gas in.
text_running_man_gas:
	defb speaker_running_man
	text "きこえるか。。。この音・" ; Can you hear it... this sound?
	defb newline
	text "シンケイガスだ・" ; Nerve gas.
	defb newline
	text "ガスにおかされる前におれを" ; Take me down before the gas
	defb newline
	text "たおせばお前はたすかる" ; gets you, and you live.
	defb wait_key
	text "時間のショウブだ。。いくぞっ！" ; It's a race against time... here I come!
	defb end_delay
; 8CBFh. Running Man, beaten.
text_running_man_end:
	defb type_slow
	defb speaker_running_man
	text "。。オレの。。オレのはやさをサカ" ; ...You turned my own speed
	defb newline
	text "テにとるとは？" ; against me?
	defb newline
	text "お前の名は？" ; What's your name?
	defb wait_type,type_slow
	defb speaker_snake
	text "SNAKE。。。"
	defb newline
	text "SOLID SNAKE"
	defb wait_type
	defb speaker_running_man
	text "。。。SNAKE？" ; ...Snake?
	defb newline
	text "チータがヘビにまけた。。" ; A cheetah, beaten by a snake...
	defb newline
	text "なぜ？" ; Why?
	defb wait_type
	defb speaker_snake
	text "。。。死にいそいだんだろう？" ; ...You were in a hurry to die, weren't you?
	defb end_delay
; 8D27h. Snake is caught in the booby trap.
text_red_blaster_trap:
	defb type_slow
	defb speaker_snake
	text "こ、これは？" ; Wh-what's this?
	defb newline
	text "。。。ブービー。トラップ？" ; ...A booby trap?
	defb wait_type
	defb speaker_red_blaster
	text "その通りだ・" ; That's right.
	defb newline
	text "キツネを生けどるトラップさ・" ; A trap for taking a fox alive.
	defb newline
	text "FOX HOUNDER！" ; Fox Hounder!
	defb end_delay
; 8D64h. Red Blaster, before his fight.
text_red_blaster:
	defb speaker_red_blaster
	text "おれはRED BLASTER" ; I am Red Blaster.
	defb newline
	text "これで動けまい・おれのグレネード" ; You can't move now. I'll cook you
	defb newline
	text "でゆっくりリョウリしてやろう" ; slowly with my grenades.
	defb end_delay
; 8D95h. Predator, before his fight.
text_predator:
	defb speaker_predator
	text "まってたぞ・SNAKE！" ; I've been waiting, Snake!
	defb newline
	text "おれはPREDATOR・" ; I am Predator.
	defb newline
	text "ジャングル内でのアンブッシュでは" ; At an ambush in the jungle,
	defb newline
	text "おれの右にでるものはいない・" ; no one surpasses me.
	defb wait_key
	text "本物のヘビかどうかためしてやる" ; I'll test whether you're a real snake.
	defb end_delay
; 8DE4h. Ultrabox, before their fight.
text_ultrabox:
	defb speaker_ultrabox
	text "おれたちはみっ室専門のアンサ" ; We are an assassination unit
	defb newline
	text "ツブタイULTRABOX" ; that specializes in sealed rooms: Ultrabox.
	defb newline
	text "だ・" ; That's us.
	defb wait_key
	text "大トウリョウおかかえのゴクヒ" ; A top-secret team in the
	defb newline
	text "チームだ・" ; president's own service.
	defb wait_key
	text "おれたちにリョウリされること" ; Be proud to be cooked
	defb newline
	text "をホコリにおもえ" ; by us.
	defb end_delay
; 8E35h. Pettrovich beside Dr. Marv, who has just died.
text_petro_marv_dead:
	defb speaker_petro
	text "あっ！。。。SNAKE・" ; Ah! ...Snake.
	defb newline
	text "ておくれじゃ。。。たった今、イキ" ; Too late... he just now
	defb newline
	text "をひきとったよ・" ; breathed his last.
	defb wait_key
	text "シンゾウがもたんかったんじゃ" ; His heart couldn't take it.
	defb end_delay
; 8E6Dh. Snake sees the mark on Marv's neck, and Pettrovich explains.
text_petro_neck:
	defb speaker_snake
	text "ん？クビスジにアザが？" ; Hmm? A mark on the nape of his neck?
	defb wait_type
	defb speaker_petro
	text "シンパイせんでもいい、SNAKE" ; No need to worry, Snake.
	defb newline
	text "マルフが死んでもOILIXの" ; Even if Marv dies, the OILIX
	defb newline
	text "セッケイズは大ジョウブじゃ・" ; blueprints are safe.
	defb wait_key
	text "マルフは用心ぶかい男、マンイチ" ; Marv is a cautious man. He left
	defb newline
	text "の時のためにセッケイズをのこしと" ; the blueprints behind in case
	defb newline
	text "る・" ; something happened.
	defb wait_key
	text "ヤツはゲーム。マニアとしても有名" ; He was famous as a game fanatic
	defb newline
	text "じゃった・" ; too.
	defb newline
	text "西がわからマイツキ、コジンユニュ" ; Every month he privately imported them
	defb newline
	text "ウしとったホドじゃ・" ; from the West, that's how much.
	defb wait_key
	text "ヤツはスウジツ前、ゲームのカート" ; A few days ago, it seems he hid microfilm
	defb newline
	text "リッジのキバンにマイクロフィルム" ; on the circuit board of a game
	defb newline
	text "をかくしたらしい・" ; cartridge.
	defb wait_key
	text "コナミというニホンのゲームメーカ" ; A cartridge from Konami,
	defb newline
	text "ーのMSXカートリッジらしい" ; a Japanese game maker, for the MSX, it seems.
	defb wait_type,type_fast
	defb speaker_snake
	text "MSXといえば世界ーのハードすう" ; The MSX, the personal computer
	defb newline
	text "をほこるパソコン。ハードじゃない" ; that boasts the world's top hardware numbers,
	defb newline
	text "か" ; isn't it?
	defb wait_type
	defb speaker_petro
	text "そのカートリッジをそこのロッカー" ; He seems to have put that cartridge
	defb newline
	text "にしまったらしいのじゃ" ; in the locker over there.
	defb wait_type,type_fast
	defb speaker_snake
	text "カギは？" ; The key?
	defb wait_type
	defb speaker_petro
	text "ない。。。ロをわらなかった・" ; There isn't one... He never gave the place away.
	defb newline
	text "いや。。。なにもきいておらん！" ; No... I didn't hear a thing!
	defb end_delay
; 8FC4h. Pettrovich, beaten.
text_petro_beaten:
	defb type_fast
	defb speaker_petro
	text "そんなところかのう・SNAKE" ; So this is how it ends, Snake.
	defb wait_type
	defb speaker_petro
	text "わしは。。。きみらの世界にわしの" ; I... I staked everything I had
	defb newline
	text "すべてをかけていたんじゃ・" ; on your world.
	defb newline
	text "そのためにすみなれたクニをすて" ; For that I abandoned the country I knew.
	defb wait_key
	text "じゃがきみらはわしをバトウし、こ" ; But you denounced me and condemned
	defb newline
	text "とごとくヒナンした・" ; me utterly.
	defb wait_key
	text "わしは。。。METAL GEAR" ; I... I wanted to complete
	defb newline
	text "をカンセイさせたかったのじゃ！" ; Metal Gear!
	defb wait_key
	text "わしのロボットロジーのすべてをこ" ; All of my robotology,
	defb newline
	text "いつに・" ; in this one machine.
	defb wait_key
	text "じゃがきみらの政治かたちはSDI" ; But your politicians showed interest
	defb newline
	text "やNEDW、ブレインボムなんぞに" ; only in things like SDI, NEDW,
	defb newline
	text "しかキョウミをしめさなかった！" ; and brain bombs!
	defb wait_key
	text "わしは東西のカガクジョウホウをな" ; I carried the science of East and West
	defb newline
	text "がしながら。。。" ; along with me...
	defb wait_key
	text "METAL GEARのカイリョウ" ; I kept improving Metal Gear,
	defb newline
	text "をつづけた・ザンジバーランドのエ" ; with the aid
	defb newline
	text "ンジョをうけながら" ; of Zanzibar Land.
	defb wait_type,type_fast
	defb speaker_snake
	text "ペトロビッチ・" ; Pettrovich.
	defb newline
	text "お前がマルフ博士を？" ; You did this to Dr. Marv?
	defb wait_type,type_fast
	defb speaker_petro
	text "そうじゃ・どうしてもOILIXの" ; That's right. He simply would not
	defb newline
	text "セッケイズをわたそうとせんからじ" ; hand over the OILIX blueprints,
	defb newline
	text "ゃ！" ; that's why!
	defb wait_key
	text "ナターシャがハシで死んだのも。。" ; Natasha dying on the bridge too...
	defb newline
	text "わしが地下水道でFOXに連絡した" ; because I contacted Fox
	defb newline
	text "からじゃ" ; from the underground waterway.
	defb wait_type,type_fast
	defb speaker_snake
	text "あの時のトイレ！。。。" ; The toilet, that time!...
	defb wait_type
	defb speaker_petro
	text "SNAKE・マルフから、いやナタ" ; Snake. The key to Marv's locker,
	defb newline
	text "ーシャからあずかったマルフのロッ" ; which Natasha entrusted to me,
	defb newline
	text "カーのカギをわたせ！！" ; not Marv... hand it over!!
	defb end_delay
; 9182h. Pettrovich's last words: how to destroy Metal Gear.
text_petro_end:
	defb speaker_petro
	text "ス、スネーク。。。。" ; S-Snake....
	defb wait_type,type_slow
	defb speaker_petro
	text "SNAKE。。ヤツがこのままお前" ; Snake... he will not let you
	defb newline
	text "を見のがすはずはない・" ; go like this.
	defb wait_key
	text "あれを。。METALをつかうはず" ; He will use that...
	defb newline
	text "じゃ・" ; Metal.
	defb wait_key
	text "ム、ムスメのエレンへの。。。" ; A... a present for my daughter
	defb newline
	text "プレゼントじゃ・" ; Ellen...
	defb wait_key
	text "あれのハカイ方法を。。おしえてや" ; I'll tell you how
	defb newline
	text "る" ; to destroy it.
	defb wait_type
	defb speaker_snake
	text "シンガタMETAL GEARのハ" ; The way to destroy
	defb newline
	text "カイ方法だな？" ; the new Metal Gear?
	defb wait_type
	defb speaker_petro
	text "わしは心の中の東西のカベをこえる" ; I could not cross the wall of East and West
	defb newline
	text "ことはできんかった。。。" ; inside my heart...
	defb wait_key
	text "じゃが、ムスメはちがう・" ; But my daughter is different.
	defb newline
	text "東がわにのこしてきたエレンのため" ; For Ellen, whom I left
	defb newline
	text "に。。。SNAKE" ; on the eastern side... Snake.
	defb wait_type,type_fast
	defb speaker_snake
	text "METAL GEARのハカイ方法" ; The way to destroy
	defb newline
	text "は？" ; Metal Gear?
	defb wait_type,type_slow
	defb speaker_petro
	text "ソウコウのうすいキャクブにグレネ" ; A grenade, into the thin armor
	defb newline
	text "ードを。。。" ; of the legs...
	defb newline
	text "これ以外の方法ではハカイできん・" ; No other way will destroy it.
	defb newline
	text "足に。。。グレネードを・" ; In the legs... a grenade.
	defb end_key
; 92AEh. A voice calls Snake to Big Boss.
text_big_boss_voice:
	defb speaker_nameless
	text "こっちだ、SNAKE！" ; This way, Snake!
	defb end_key
; 92BBh. Big Boss and Snake meet.
text_big_boss:
	defb type_slow
	defb speaker_snake
	text "BIG BOSS。。。生きていたのか" ; Big Boss... you were alive.
	defb wait_type
	defb speaker_big_boss
	text "SNAKE。。。" ; Snake...
	defb newline
	text "ようこそザンジバーランドへ。。。" ; Welcome to Zanzibar Land...
	defb newline
	text "やはりもどってきたな・わたしのもとへ" ; So you came back after all. To me.
	defb end_key
; 92FFh. Big Boss and Snake talk, with their faces shown.
text_big_boss_talk:
	defb speaker_snake
	text "オレは3年間とりついているアクムをはらいに" ; I've come to drive off the nightmare
	defb newline
	text "きた・" ; that has clung to me for three years.
	defb wait_type
	defb speaker_big_boss
	text "アクム？はらえやせんよ・ SNAKE、" ; A nightmare? You cannot drive it off, Snake.
	defb newline
	text "。。。いちど、戦トウのカイカン、テンション" ; ...Once you have tasted the pleasure of combat,
	defb newline
	text "を味わったものはー生。。。戦場に身をおくこ" ; the tension, you spend your whole life
	defb newline
	text "とになる・" ; on the battlefield.
	defb wait_type
	defb speaker_big_boss
	text "いちど、ヒョウシュツした戦トウホンノウは2" ; A combat instinct once brought to the surface
	defb newline
	text "ドとねむることはないのだ・よりキョウレツな" ; never sleeps again. You come to want
	defb newline
	text "テンションがほしくなる・" ; a fiercer tension.
	defb wait_key
	text "このどうしようもないカンカク。。。ヨウヘイ" ; This hopeless sensation... you, a mercenary,
	defb newline
	text "であるお前ならよくわかるはず・" ; should understand it well.
	defb wait_key
	text "おまえたちのヨッキュウをユイイツ、みたして" ; The one thing that uniquely satisfies
	defb newline
	text "くれるものはケンリョクでもカネでも、SEX" ; your kind of desire is not power, not money,
	defb newline
	text "でもない・" ; not sex.
	defb newline
	text "ただひとつ。。。WAR（戦ソウ）だ！" ; Only one thing... war!
	defb wait_key
	text "わたしはお前らにその場をあたえているのだよ" ; I am giving you people that place.
	defb newline
	text "お前らの生きがいをな・" ; Your reason for living.
	defb wait_type,type_fast
	defb speaker_snake
	text "ギゼン者きどりか？ BIG BOSS" ; Posing as a saint, Big Boss?
	defb wait_type
	defb speaker_big_boss
	text "お前もあのこどもたちを見ただろう？" ; You saw those children too, didn't you?
	defb newline
	text "世界カッコクで生まれた戦ソウギセイ者・" ; Victims of war, born in countries all over the world.
	defb newline
	text "そして次の戦ソウをになう戦士のたまごたち" ; And the eggs of the warriors who will carry the next war.
	defb wait_key
	text "戦ソウをユウハツさせ、シエンし、ギセイ者を" ; Provoke war, support it, produce victims...
	defb newline
	text "生み。。。キュウゴ、クンレンして。。。ふた" ; shelter them, train them...
	defb newline
	text "たび戦場にフィードバックさせる・" ; and feed them back onto the battlefield.
	defb wait_key
	text "じつに合理的なシステムだ・この世にあらそい" ; A truly rational system. Strife in this world
	defb newline
	text "はたえることはない・ われわれのモクヒョウ" ; will never cease. Our objective...
	defb newline
	text "。。。生きがいも・" ; and our reason for living.
	defb wait_type,type_fast
	defb speaker_snake
	text "ショクにあぶれることはない。。とでもいいた" ; You'll never be out of a job...
	defb newline
	text "いのか！" ; is that what you want to say?!
	defb wait_type
	defb speaker_big_boss
	text "わたしもお前も、戦場でこそキショウカチだが" ; You and I are both precious on a battlefield,
	defb newline
	text "クニへかえればブキヨウなデクだ・" ; but go home and we are clumsy wooden dolls.
	defb wait_key
	text "われわれのキゲンをとりにくるのは、せいぜい" ; The most that comes to humor us
	defb newline
	text "安っぽいシュウカンシのジャーナリストくらい" ; is a journalist from some cheap weekly,
	defb newline
	text "だろうて・" ; I'd say.
	defb wait_key
	text "お前もわたしも戦場で、のたれ死ぬまでここに" ; You and I both have no choice but to stay here
	defb newline
	text "のこるしかないのだ・" ; until we die in the dirt of a battlefield.
	defb wait_type,type_fast
	defb speaker_snake
	text "。。。オレの戦いは、ただひとつ・キサマから" ; ...My fight is only one thing. To be free of you,
	defb newline
	text "ジユウになるために、アクムをはらうために、" ; to drive off the nightmare...
	defb newline
	text "。。。BIG BOSS、キサマをたおす！" ; Big Boss, I will take you down!
	defb wait_type
	defb speaker_big_boss
	text "どちらがかってもわれわれのたたかいはおわら" ; Whichever of us wins, our fight does not end.
	defb newline
	text "ない・ ハイ者は戦場からカイホウされるが、" ; The loser is released from the battlefield,
	defb newline
	text "ショウ者は戦場にのこる・" ; but the winner remains on it.
	defb wait_key
	text "そして、生きのこった者は死ぬまで戦士として" ; And the one who survives lives out his life
	defb newline
	text "人生をまっとうするのだ・" ; as a warrior until he dies.
	defb wait_type,type_slow
	defb speaker_snake
	text "レイガイもある・" ; There are exceptions.
	defb newline
	text "オレは。。人生をあいしている・" ; I... love life.
	defb wait_type
	defb speaker_big_boss
	text "SNAKE、わかった・" ; Snake, I understand.
	defb newline
	text "わたしがキサマをクノウからカイホウしてやろ" ; I will free you from your suffering.
	defb newline
	text "う・もとジョウカンのよしみだ" ; For the sake of your old commanding officer.
	defb newline
	text "。。。らくにしてやる・" ; ...I'll make it easy.
	defb wait_type,type_fast
	defb speaker_snake
	text "もうあんたのせわにはならん！" ; I don't need your help anymore!
	defb wait_type
	defb speaker_big_boss
	text "ほう？。。。その体で、ブキもなしに。。。" ; Oh? ...In that condition, with no weapon...
	defb newline
	text "このわたしに？" ; against me?
	defb newline
	text "ショウサンがあるというのか！？" ; You think you have a chance to win?!
	defb wait_type
	defb speaker_snake
	text "さいごまでけっしてあきらめない・ いかなる" ; Never give up, to the very end. Even in the
	defb newline
	text "キュウチでもセイコウをイメージする・" ; tightest spot, picture success.
	defb newline
	text "。。。あんたのことばだ・" ; ...Your words.
	defb wait_type,type_fast
	defb speaker_big_boss
	text "わたしも時にはあやまりをおかす・" ; I too make mistakes, at times.
	defb wait_key
	text "SNAKEっ！" ; Snake!
	defb newline
	text "。。。こんどこそさいごのたたかいだ・" ; ...This time it really is the last fight.
	defb newline
	text "イッカイきりの。。。こいっ！！" ; Once only... come!!
	defb end_key
; 9770h. Big Boss calls Snake. No table points at it: what he shouts while he burns is
; in speech_lines (docs/UNUSED.md).
unrefd_big_boss_1:
	defb type_slow
	defb speaker_big_boss
	text "SNAKE！！"
	defb end_delay
; 977Ah. Big Boss: not yet. No table points at it.
unrefd_big_boss_2:
	defb type_slow
	defb speaker_big_boss
	text "まだだ。。。まだまだ。。。" ; Not yet... not yet...
	defb end_delay
; 978Ah. Big Boss: Snake, not yet. No table points at it.
unrefd_big_boss_3:
	defb type_slow
	defb speaker_big_boss
	text "SNAKE。。。まだだ。。" ; Snake... not yet...
	defb end_delay
; 979Ah. Grey Fox out of Metal Gear: come through the door.
text_metal_gear_fox:
	defb type_fast
	defb speaker_grey_fox
	text "SNAKE！このMETAL GE" ; Snake! This Metal Gear
	defb newline
	text "ARにハカイ方法なぞないわ・" ; has no way to be destroyed.
	defb newline
	text "おいぼれ学者のひとりよがりだ！" ; An old scholar's self-satisfaction!
	defb wait_type,type_fast
	defb speaker_snake
	text "FOXか？。。。どこにいる？" ; Fox? ...Where are you?
	defb wait_type
	defb speaker_grey_fox
	text "すぐ会えるさ、SNAKE・" ; You'll see me soon, Snake.
	defb newline
	text "ショウメンのドアを通ってこい！" ; Come through the door in front of you!
	defb end_delay
; 9802h. Grey Fox, as Metal Gear comes over.
text_metal_gear_fox_2:
	defb type_fast
	defb speaker_grey_fox
	text "SNAKE！" ; Snake!
	defb newline
	text "オレも。。このMETAL GEA" ; I too... and this Metal Gear
	defb newline
	text "Rもムカシとはちがう・" ; are not what we were.
	defb wait_key
	text "本物のキョウフとハイボクカンを味" ; I'll let you taste real fear
	defb newline
	text "あわせてやる！" ; and the feeling of defeat!
	defb end_delay
; 9844h. Snake and Grey Fox in the minefield, before their faces are shown.
text_grey_fox:
	defb type_slow
	defb speaker_snake
	text "ここは？" ; Where is this?
	defb wait_type
	defb speaker_grey_fox
	text "ケッチャクをつけるにはサイコウの" ; The finest ring
	defb newline
	text "リングじゃないか" ; for settling it, wouldn't you say?
	defb end_delay
; 9866h. Snake and Grey Fox talk, before their fight.
text_grey_fox_talk:
	defb speaker_grey_fox
	text "SNAKE・ひさしぶりだな。。。" ; Snake. It's been a while...
	defb newline
	text "このジライゲンの中で。。。スデで" ; In this minefield... with your bare
	defb newline
	text "どうだ？" ; hands. How about it?
	defb wait_type,type_slow
	defb speaker_snake
	text "チキン。ファイトか" ; A chicken fight?
	defb wait_type
	defb speaker_grey_fox
	text "FOX HOUNDサイコウのライ" ; FOXHOUND's finest rival.
	defb newline
	text "バル・オレはおまえとやれる時を心" ; I've been waiting from the heart
	defb newline
	text "まちにしていた！" ; for the time I could fight you!
	defb wait_type,type_fast
	defb speaker_snake
	text "FOX！キサマのくさりきったショ" ; Fox! I'll beat that rotten
	defb newline
	text "ウネをたたききなおしてやるっ！" ; nature out of you!
	defb wait_type,type_fast
	defb speaker_grey_fox
	text "SNAKE！" ; Snake!
	defb newline
	text "FOXのショウゴウのとうとさをお" ; Remember how precious
	defb newline
	text "もいしれ！" ; the title of FOX is!
	defb end_key
; 990Ch. Grey Fox, beaten: his past, and Natasha's.
text_grey_fox_end:
	defb speaker_grey_fox
	text "SNAKE。。。" ; Snake...
	defb newline
	text "どうやらFOXのショウゴウをゆずる時がきた" ; It seems the time has come to yield
	defb newline
	text "らしいな" ; the title of FOX.
	defb wait_type,type_slow
	defb speaker_snake
	text "FOX。。。なぜだ？" ; Fox... why?
	defb wait_type
	defb speaker_grey_fox
	text "オレは。。お前とちがって、フクザツな立場に" ; I... unlike you, stand in a complicated
	defb newline
	text "ある・" ; position.
	defb wait_key
	text "BIG BOSSはお前にとってはたんなるジ" ; To you, Big Boss may have been nothing more
	defb newline
	text "ョウカンにすぎなかつたかもしれんが・" ; than a commanding officer.
	defb newline
	text "オレはカレに2ド、命を救われた・" ; He saved my life twice.
	defb newline
	text "ブタイに入るずっと以前のことだ・" ; Long before I joined the unit.
	defb wait_key
	text "オレはベトナムでの2世だった。。。" ; I was a child of mixed blood in Vietnam...
	defb newline
	text "当時、ハク人との2世はシュウ戦ゴもハクガイ" ; Back then, children of white blood were persecuted
	defb newline
	text "されキョウセイロウドウをしいられていたの" ; even after the war ended, and forced
	defb newline
	text "だ・" ; into labor.
	defb wait_key
	text "あの人はあのジゴクからオレを救ってくれた・" ; That man saved me from that hell.
	defb newline
	text "ここの子供たちのように。。。" ; The way he did these children...
	defb wait_key
	text "2ド目はモザンビーク・" ; The second time was Mozambique.
	defb newline
	text "レモナ兵としてゴウモンされていたところをた" ; I was a RENAMO soldier, being tortured,
	defb newline
	text "すけられた・その時、オレはみみもはなもそが" ; when he saved me. By then my ears and nose
	defb newline
	text "れ。。。ひどいジョウタイだった" ; had been cut off... I was in a terrible state.
	defb wait_type,type_fast
	defb speaker_snake
	text "オンガエシのつもりか！！これが。。。" ; Repaying a debt?! This is...
	defb wait_type
	defb speaker_grey_fox
	text "そうではない・オレは戦ソウがにくい・" ; It isn't that. I hate war.
	defb newline
	text "ここのこどもたちのように・" ; Like the children here.
	defb newline
	text "だが。。。オレには戦ソウがヒツヨウだ・" ; But... I need war.
	defb wait_key
	text "オレたちのような戦ソウやはイッパン社会では" ; People who live by war, like us, cannot live
	defb newline
	text "生きてはいけない・オレたち、戦ソウやには戦" ; in ordinary society. We who live by war
	defb newline
	text "場がヒツヨウなんだ・" ; need a battlefield.
	defb wait_key
	text "BOSSはオレたちにたたかう場をあたえてく" ; The Boss gives us a place to fight.
	defb newline
	text "れる・もって生まれたトウソウホンノウをごま" ; We cannot deceive the fighting instinct
	defb newline
	text "かすことはできない・" ; we were born with.
	defb wait_key
	text "。。。オレは戦場で生まれて。。戦場で死ぬ・" ; ...I was born on a battlefield, and I'll die on one.
	defb newline
	text "SNAKE。。。オレたちはたたかうしか。。" ; Snake... we can only fight...
	defb newline
	text "たたかうしかない・人を。。まして、女をしあ" ; we have no choice but to fight. Making a person,
	defb newline
	text "わせにすることなんぞ。。。できやしねぇ" ; let alone a woman, happy... I could never do that.
	defb wait_type,type_slow
	defb speaker_snake
	text "カノジョのことか。。。" ; You mean her...
	defb wait_type
	defb speaker_grey_fox
	text "オレにはダイイング。イン。アクションがに合" ; Dying in action
	defb newline
	text "いだ" ; suits me.
	defb wait_type
	defb speaker_snake
	text "FOX、安心しろ・オレはけっしてお前のよう" ; Fox, rest easy. I'll never become
	defb newline
	text "にはならん" ; what you are.
	defb wait_type,type_slow
	defb speaker_grey_fox
	text "そのことば。。。あの世へみやげにもっていく" ; Take those words with you
	defb newline
	text "。。。うまくやれよ、SNAKE・" ; as a souvenir to the other side... Do it well, Snake.
	defb newline
	text "。。。ファンのキタイをうらぎるなよ" ; ...Don't betray your fan's expectations.
	defb wait_type,type_fast
	defb speaker_snake
	text "ファンのキタイ？！。。そうか！" ; A fan's expectations?! ...I see!
	defb newline
	text "FOXだったのか。。あのムセンは" ; It was Fox... that radio.
	defb wait_type
	defb speaker_grey_fox
	text "オレのわがままのダイショウさ。。。" ; The price of my selfishness...
	defb newline
	text "さきにいくぜ・SNAKE" ; I'll go on ahead, Snake.
	defb wait_type
	defb speaker_snake
	text "ひとりじゃないぜ、フランク・" ; You aren't alone, Frank.
	defb newline
	text "むこうでナターシャがまっている" ; Natasha is waiting on the other side.
	defb wait_type,type_slow
	defb speaker_grey_fox
	text "。。。ナターシャ。。。" ; ...Natasha...
	defb wait_type,type_slow
	defb speaker_grey_fox
	text "。。。ありがとう。。。SNAKE" ; ...Thank you... Snake.
	defb end_key
; 9C93h. Grey Fox takes the cartridge and leaves Snake to burn.
text_grey_fox_burning:
	defb type_fast
	defb speaker_grey_fox
	text "SNAKE！" ; Snake!
	defb newline
	text "カートリッジはもらっていくぞ、" ; I'm taking the cartridge.
	defb newline
	text "。。。やけ死ぬがいい！" ; ...Burn to death!
	defb end_delay
; 9CB9h. The last stand and the helicopter: line 1 of 6, Snake.
text_escape_01:
	defb speaker_snake
	text "し、しまった！！" ; D-damn!!
	defb newline
	text "。。。タマがきれたっ！" ; ...I'm out of ammo!
	defb end_delay
; 9CCFh. The last stand and the helicopter: line 2 of 6, Holly.
text_escape_02:
	defb type_fast
	defb speaker_holly
	text "SNAKE？！"
	defb end_delay
; 9CD9h. The last stand and the helicopter: line 3 of 6, Holly.
text_escape_03:
	defb type_fast
	defb speaker_holly
	text "ヘリだわっ。。たすかったのよ！" ; A helicopter... we're saved!
	defb end_delay
; 9CEBh. The last stand and the helicopter: line 4 of 6, Snake.
text_escape_04:
	defb type_slow
	defb speaker_snake
	text "クリスマスに間に合うかな？" ; Will we make it for Christmas?
	defb end_delay
; 9CFDh. The last stand and the helicopter: line 5 of 6, Holly.
text_escape_05:
	defb type_slow
	defb speaker_holly
	text "まだユウショクには間に合うわ・" ; We'll still make it for dinner,
	defb newline
	text "SNAKE" ; Snake.
	defb end_delay
; 9D17h. The last stand and the helicopter: line 6 of 6, Snake.
text_escape_06:
	defb type_slow
	defb speaker_snake
	text "いこうか。。。" ; Shall we go...
	defb newline
	text "キリストはにげないさ" ; Christ isn't going anywhere.
	defb end_delay
; 9D2Ch. The last talk, text 00h (epilogue_text_id), Campbell.
text_epilogue_00:
	defb speaker_campbell
	text "ごくろうだったな、SNAKE。。。" ; Well done, Snake...
	defb newline
	text "どうだ？" ; How about it?
	defb newline
	text "もういちど。。ブタイへもどらないか？" ; Won't you come back to the unit, one more time?
	defb end_delay
; 9D57h. The last talk, text 01h (epilogue_text_id), Snake.
text_epilogue_01:
	defb type_slow
	defb speaker_snake
	text "。。。アクムははれた・オレはジユウだ" ; ...The nightmare has lifted. I am free.
	defb end_delay
; 9D6Ch. The last talk, text 02h (epilogue_text_id), Campbell.
text_epilogue_02:
	defb speaker_campbell
	text "そうか。。。ザンネンだ・" ; I see... a pity.
	defb newline
	text "ところであのカートリッジだが。。。本当にマ" ; By the way, that cartridge... is it really
	defb newline
	text "ルフ博士ののこしたものなのか？？" ; what Dr. Marv left behind??
	defb end_delay
; 9DA5h. The last talk, text 03h (epilogue_text_id), Holly.
text_epilogue_03:
	defb speaker_holly
	text "カートリッジをあけてみたら？" ; Why not open the cartridge?
	defb end_delay
; 9DB5h. The last talk, text 04h (epilogue_text_id), Snake.
text_epilogue_04:
	defb speaker_snake
	text "そのヒツヨウはない・オレがもちかえったのは" ; No need. What I brought back
	defb newline
	text "まちがいなくマルフ博士ののこしたカートリッ" ; is without a doubt the cartridge
	defb newline
	text "ジだ・" ; Dr. Marv left.
	defb newline
	text "そのままMSXにさしこんでみろ" ; Put it in the MSX as it is.
	defb end_delay
; 9DF8h. The last talk, text 05h (epilogue_text_id), Campbell.
text_epilogue_05:
	defb speaker_campbell
	text "わかった。。。よしっ" ; All right... here goes.
	defb end_delay
; 9E04h. The last talk, text 06h (epilogue_text_id), Holly.
text_epilogue_06:
	defb type_slow
	defb speaker_holly
	text "。。。なに？。。。なにもかわらないわ" ; ...What? ...Nothing's changed.
	defb end_delay
; 9E19h. The last talk, text 07h (epilogue_text_id), Campbell.
text_epilogue_07:
	defb speaker_campbell
	text "こ、これは。。。" ; Th-this is...
	defb newline
	text "そうか、SNAKEの言う通りだっ！" ; I see, Snake was right!
	defb newline
	text "これはまぎれもなくマルフ博士ののこしたカー" ; This is unmistakably the cartridge
	defb newline
	text "トリッジ" ; Dr. Marv left behind.
	defb end_delay
; 9E54h. The last talk, text 08h (epilogue_text_id), Holly.
text_epilogue_08:
	defb speaker_holly
	text "なんの事？。。わたしにはなにも見えないわ" ; What do you mean? ...I can't see anything.
	defb end_delay
; 9E6Ch. The last talk, text 09h (epilogue_text_id), Snake.
text_epilogue_09:
	defb speaker_snake
	text "ほらっ、よく見るんだ。。。マルフ博士のサイ" ; Look, look closely... Dr. Marv's
	defb newline
	text "ンがしるされている。。。" ; signature is written on it...
	defb newline
	text "ここ、KIO MARVのフルネームが" ; Here, the full name Kio Marv.
	defb end_delay
; 9EA6h. The last talk, text 0Ah (epilogue_text_id), Holly.
text_epilogue_0a:
	defb speaker_holly
	text "あっ、ほんと。。さかさまになっているのね" ; Ah, it's true... it's upside down.
	defb end_delay
; 9EBCh. The last talk, text 0Bh (epilogue_text_id), Campbell.
text_epilogue_0b:
	defb speaker_campbell
	text "これで世界は救われる。。。" ; With this, the world is saved...
	defb end_delay
; 9ECEh. The last talk, text 0Ch (epilogue_text_id), Snake.
text_epilogue_0c:
	defb type_slow
	defb speaker_snake
	text "マルフ博士のさいごのパフォーマンス" ; Dr. Marv's last performance.
	defb end_delay
; 9EE4h. The last talk, text 0Dh (epilogue_text_id), Holly.
text_epilogue_0d:
	defb speaker_holly
	text "カレは心からゲームをあいしていたのよ。。。" ; He truly loved games...
	defb newline
	text "きっと" ; I'm sure of it.
	defb end_delay
; 9F00h. The last talk, text 0Eh (epilogue_text_id), Campbell.
text_epilogue_0e:
	defb speaker_campbell
	text "マルフ博士はバカげた政治ゲームにまきこ" ; Dr. Marv was dragged into a foolish
	defb newline
	text "まれて死んだ" ; political game, and died.
	defb end_delay
; 9F21h. The last talk, text 0Fh (epilogue_text_id), Holly.
text_epilogue_0f:
	defb speaker_holly
	text "でも。。。カレののこしたゲームはみんなを救" ; But... the game he left behind saved everyone.
	defb newline
	text "ったわ・ね、SNAKE？" ; Didn't it, Snake?
	defb end_delay
; 9F46h. The last talk, text 10h (epilogue_text_id), Holly.
text_epilogue_10:
	defb type_fast
	defb speaker_holly
	text "SNAKE？。。。どこいったの？" ; Snake? ...Where did he go?
	defb newline
	text "ねぇ、SNAKEがいないわ！" ; Hey, Snake is gone!
	defb end_delay
; 9F68h. The last talk, text 11h (epilogue_text_id), Campbell.
text_epilogue_11:
	defb speaker_campbell
	text "。。。SNAKE？。。。にげられたか？" ; ...Snake? ...Did he get away?
	defb end_delay
; 9F7Dh. The last talk, text 12h (epilogue_text_id), Holly.
text_epilogue_12:
	defb type_fast
	defb speaker_holly
	text "SNAKE！SNAKE！" ; Snake! Snake!
	defb newline
	text "。。。ユウショクのヤクソクをしてたのにひど" ; ...And we had a promise for dinner.
	defb newline
	text "いわ。。。。" ; That's cruel....
	defb end_delay
; 9FA9h. The bridge: line 1 of 6, Snake.
text_bridge_01:
	defb type_fast
	defb speaker_snake
	text "ハシだっ！！" ; The bridge!!
	defb end_key
; 9FB2h. The bridge: line 2 of 6, Natasha.
text_bridge_02:
	defb type_fast
	defb speaker_natasha
	text "ー人ずつしかわたれないわ" ; Only one person can cross at a time.
	defb end_key
; 9FC2h. The bridge: line 3 of 6, Pettrovich.
text_bridge_03:
	defb type_fast
	defb speaker_petro
	text "わしからいこう・オイサキみじかい" ; I'll go first. Someone with little time left
	defb newline
	text "もの、どうなってもダレもかなしま" ; won't be mourned by anyone,
	defb newline
	text "んわい" ; whatever happens.
	defb end_key
; 9FEAh. The bridge: line 4 of 6, Pettrovich.
text_bridge_04:
	defb type_fast
	defb speaker_petro
	text "大ジョウブじゃ！わたってこい" ; It's all right! Come across.
	defb end_key
; 9FFCh. The bridge: line 5 of 6, Natasha.
text_bridge_05:
	defb type_fast
	defb speaker_natasha
	text "じゃ、次はわたしね。。。" ; Then I'm next...
	defb newline
	text "おさきに、SNAKE" ; I'll go ahead, Snake.
	defb end_key
; A017h. The bridge: line 6 of 6, Natasha.
text_bridge_06:
	defb type_fast
	defb speaker_natasha
	text "大ジョウブみたいよ・SNAKE、" ; It looks all right. Snake,
	defb newline
	text "はやくわたってきて！" ; hurry and come across!
	defb end_key
; A036h. The end of Natasha: line 1 of 17, Snake.
text_blast_01:
	defb type_fast
	defb speaker_snake
	text "ナターシャっ！！" ; Natasha!!
	defb end_key
; A041h. The end of Natasha: line 2 of 17, Snake.
text_blast_02:
	defb type_slow
	defb speaker_snake
	text "。。。ナ、ナターシャ" ; ...N-Natasha.
	defb end_key
; A04Eh. The end of Natasha: line 3 of 17, Natasha.
text_blast_03:
	defb type_slow
	defb speaker_natasha
	text "。。。あ、わたし" ; ...Ah, me.
	defb end_key
; A059h. The end of Natasha: line 4 of 17, Natasha.
text_blast_04:
	defb type_slow
	defb speaker_natasha
	text "わたし、やっぱり。。。" ; I knew it, after all...
	defb newline
	text "氷の上しかあるけなかったみたい・" ; I could only walk on the ice.
	defb wait_key
	text "すべることばかりで。。。" ; All I ever did was glide...
	defb newline
	text "リョウアシで、ちゃんとリョウアシでジメンを" ; I never walked with both feet,
	defb newline
	text "ふみしめてあるくことをしなかったわ。。。" ; both feet planted firmly on the ground...
	defb newline
	defb end_key
; A0B3h. The end of Natasha: line 5 of 17, Snake.
text_blast_05:
	defb type_slow
	defb speaker_snake
	text "東西の氷はとけはじめているんだ・" ; The ice of East and West is beginning to melt.
	defb newline
	text "ナターシャ？" ; Natasha?
	defb newline
	text "こんどこそジメンの上をしっかりと。。" ; This time, firmly, on the ground...
	defb newline
	text "自分の人生の上をふみしめて味わう時だ・" ; It's time to plant your feet on your own life and taste it.
	defb wait_key
	text "ナターシャ？" ; Natasha?
	defb newline
	text "まだだ、まだだ。。。" ; Not yet, not yet...
	defb end_key
; A111h. The end of Natasha: line 6 of 17, Natasha.
text_blast_06:
	defb type_slow
	defb speaker_natasha
	text "もういいのよ。。。わたし、なん人もの死を見" ; It's all right now... I've watched
	defb newline
	text "てきているわ・" ; so many people die.
	defb newline
	text "自分がどんなジョウタイか。。。わかる・" ; I know what state I'm in...
	defb wait_key
	text "。。。ザンネンだわ・" ; ...What a shame.
	defb newline
	text "またいい人にめぐりあえたのに" ; And I'd met a good person again.
	defb end_key
; A165h. The end of Natasha: line 7 of 17, Snake.
text_blast_07:
	defb type_slow
	defb speaker_snake
	text "キミのスケートをもういちど、見たかった" ; I wanted to see your skating one more time.
	defb end_key
; A17Ch. The end of Natasha: line 8 of 17, Natasha.
text_blast_08:
	defb type_slow
	defb speaker_natasha
	text "あ、ありがとう。。。" ; Th-thank you...
	defb newline
	text "これ。。ドアをあけるカード6よ・それから" ; This... it's card 6, it opens the door. And
	defb newline
	text "。。。ブローチ、つかい方は。。。" ; ...the brooch, how to use it...
	defb end_key
; A1B0h. The end of Natasha: line 9 of 17, Snake.
text_blast_09:
	defb type_fast
	defb speaker_snake
	text "つかい方は？" ; How to use it?
	defb end_key
; A1BAh. The end of Natasha: line 10 of 17, Natasha.
text_blast_10:
	defb type_slow
	defb speaker_natasha
	text "。。。あ、もうだめ" ; ...Ah, I can't anymore.
	defb end_key
; A1C6h. The end of Natasha: line 11 of 17, Natasha.
text_blast_11:
	defb type_slow
	defb speaker_natasha
	text "。。。フランク。。。" ; ...Frank...
	defb end_delay
; A1D3h. The end of Natasha: line 12 of 17, Pettrovich.
text_blast_12:
	defb type_fast
	defb speaker_petro
	text "SNAKE！！"
	defb end_key
; A1DDh. The end of Natasha: line 13 of 17, Snake.
text_blast_13:
	defb type_slow
	defb speaker_snake
	text "。。。。メタル。。ギア？" ; ...Metal... Gear?
	defb end_key
; A1ECh. The end of Natasha: line 14 of 17, Grey Fox.
text_blast_14:
	defb type_fast
	defb speaker_grey_fox
	text "SNAKEっ！！オレだ・" ; Snake!! It's me.
	defb newline
	text "。。。。GREY FOXだ！" ; ...Grey Fox!
	defb end_key
; A20Ah. The end of Natasha: line 15 of 17, Snake.
text_blast_15:
	defb type_slow
	defb speaker_snake
	text "GREY。。 FOX。。。。"
	defb end_key
; A21Bh. The end of Natasha: line 16 of 17, Grey Fox.
text_blast_16:
	defb speaker_grey_fox
	text "きさまにこのハシはわたらせん！！" ; I won't let you cross this bridge!!
	defb newline
	text "ペトロビッチは連れていく・" ; I'm taking Pettrovich with me.
	defb wait_key
	text "どうだ、SNAKE？ムカシのよしみだ・" ; How about it, Snake? For old times' sake.
	defb newline
	text "ここは見のがしてやってもいい・" ; I'll let you go, this once.
	defb newline
	text "さっさとここから立ちされっ！" ; Get out of here, now!
	defb newline
	text "いいか。。いますぐに。。くにへかえれ！" ; Listen... right now... go home to your country!
	defb wait_key
	text "わかったな。。。ハハハァ。。。" ; You understand... ha ha ha...
	defb end_key
; A295h. The end of Natasha: line 17 of 17, Snake.
text_blast_17:
	defb type_slow
	defb speaker_snake
	text "FOX！。。。。オレはあきらめんぞっ！" ; Fox! ...I won't give up!
	defb end_key
; A2ABh. The rest in the waterway: line 1 of 26, Pettrovich.
text_rest_01:
	defb type_fast
	defb speaker_petro
	text "おーい！SNAKE" ; Hey! Snake.
	defb newline
	text "。。。もうだめじゃ！" ; ...I can't go on!
	defb newline
	text "すこしやすませてくれ" ; Let me rest a little.
	defb end_key
; A2CDh. The rest in the waterway: line 2 of 26, Natasha.
text_rest_02:
	defb type_slow
	defb speaker_natasha
	text "SNAKE。。。？"
	defb end_key
; A2D9h. The rest in the waterway: line 3 of 26, Snake.
text_rest_03:
	defb type_slow
	defb speaker_snake
	text "わかった。。。" ; All right...
	defb newline
	text "すこしキュウケイしようか" ; Shall we take a short break?
	defb end_key
; A2F0h. The rest in the waterway: line 4 of 26, Pettrovich.
text_rest_04:
	defb type_fast
	defb speaker_petro
	text "わしは。。。" ; I'll...
	defb newline
	text "ちょっと用を足してくる" ; go take care of something.
	defb end_key
; A307h. The rest in the waterway: line 5 of 26, Natasha.
text_rest_05:
	defb type_slow
	defb speaker_natasha
	text "。。。おかしいわね" ; ...That's odd.
	defb end_key
; A313h. The rest in the waterway: line 6 of 26, Snake.
text_rest_06:
	defb type_fast
	defb speaker_snake
	text "シカタない、" ; It can't be helped.
	defb newline
	text "ペトロヴィッチはああ見えても年だ" ; Pettrovich is old, however he looks.
	defb end_key
; A32Fh. The rest in the waterway: line 7 of 26, Natasha.
text_rest_07:
	defb type_fast
	defb speaker_natasha
	text "ちがうわよ・わたしたち。。。" ; That's not it. We...
	defb newline
	text "世界的なテンサイ学者、もとオリンピックセ" ; a world-famous genius scholar, a former Olympic
	defb newline
	text "ンシュ、もとトクシュブタイタイインがこん" ; champion, a former special-forces member,
	defb newline
	text "な下水道で。。。" ; in a sewer like this...
	defb end_key
; A37Bh. The rest in the waterway: line 8 of 26, Snake.
text_rest_08:
	defb type_slow
	defb speaker_snake
	text "。。。ウンメイさ" ; ...Fate.
	defb end_key
; A386h. The rest in the waterway: line 9 of 26, Natasha.
text_rest_09:
	defb type_fast
	defb speaker_natasha
	text "ウンメイ？そうね、そうかもしれないわ。。。" ; Fate? Yes, maybe it is...
	defb newline
	text "わたしね、コドモのころ。。" ; When I was a child...
	defb newline
	text "よくきかされたの・" ; I was told it often.
	defb wait_key
	text "わたしのハハに。。。だい2次世界大戦中のポ" ; By my mother... the story of the Warsaw uprising
	defb newline
	text "ーランド、ワルシャワほうきのハナシ・" ; in Poland, during the Second World War.
	defb newline
	text "わたしのハハは地下水道をナンニチもはしって" ; My mother ran through the underground sewers for days
	defb newline
	text "ナチスのてからにげのびたの・" ; and escaped the Nazis.
	defb wait_key
	text "ドロまみれになって。。真っクロになって。。" ; Covered in mud... turned pitch black...
	defb newline
	text "カオも見わけがつかないくらいにね・" ; so you couldn't even tell her face.
	defb newline
	text "。。。オヤコね・わたしもハハも。。。" ; ...Mother and daughter. Me and my mother...
	defb newline
	text "戦そうにとりつかれているのよ・きっと" ; we're possessed by war. I'm sure of it.
	defb end_key
; A45Fh. The rest in the waterway: line 10 of 26, Snake.
text_rest_10:
	defb type_fast
	defb speaker_snake
	text "。。。ナターシャ・スケートをやめてどうして" ; ...Natasha. After you quit skating, why
	defb newline
	text "STBなんかに？" ; the STB, of all things?
	defb newline
	text "いくら東がわでもオリンピックセンシュともな" ; Even on the eastern side, an Olympic champion
	defb newline
	text "るとタイグウがいいんじゃないのか" ; must have been treated well, no?
	defb end_key
; A4A8h. The rest in the waterway: line 11 of 26, Natasha.
text_rest_11:
	defb type_slow
	defb speaker_natasha
	text "。。。そうでもないわ・" ; ...Not really.
	defb newline
	text "なんていうか。。。そう、氷が。。氷が冷たく" ; How to put it... the ice. The ice felt
	defb newline
	text "かんじたから" ; cold.
	defb end_key
; A4D6h. The rest in the waterway: line 12 of 26, Snake.
text_rest_12:
	defb type_slow
	defb speaker_snake
	text "氷。。。？" ; The ice...?
	defb end_key
; A4DFh. The rest in the waterway: line 13 of 26, Natasha.
text_rest_13:
	defb type_fast
	defb speaker_natasha
	text "SNAKE、おくさんはいるの？" ; Snake, do you have a wife?
	defb end_key
; A4F1h. The rest in the waterway: line 14 of 26, Snake.
text_rest_14:
	defb type_slow
	defb speaker_snake
	text "。。。いや、カゾクはいない・キミは？" ; ...No. I have no family. You?
	defb end_key
; A506h. The rest in the waterway: line 15 of 26, Natasha.
text_rest_15:
	defb type_slow
	defb speaker_natasha
	text "ひとりよ。。。べつにドクシンシュギシャ" ; I'm alone... I'm not exactly
	defb newline
	text "でもないわ・チャンスがなかったのかしら" ; a believer in staying single. Maybe I never had the chance.
	defb end_key
; A530h. The rest in the waterway: line 16 of 26, Snake.
text_rest_16:
	defb type_fast
	defb speaker_snake
	text "恋人は？" ; A lover?
	defb end_key
; A539h. The rest in the waterway: line 17 of 26, Natasha.
text_rest_17:
	defb type_fast
	defb speaker_natasha
	text "。。。いちどだけ、" ; ...Only once.
	defb newline
	text "いちどだけケッコンをかんがえたことがあった" ; Only once did I think of marriage.
	defb newline
	text "・わたしがまだ氷の上をはしっていたころ・" ; When I was still running on the ice.
	defb wait_key
	text "今でもくるしくなるような大恋あいだった。。" ; A great love that still hurts me now...
	defb newline
	text "フランク。ハンターっていう西がわの男・" ; A man from the West named Frank Hunter.
	defb newline
	text "ハンサムでシンシで。。。インテリで・" ; Handsome, a gentleman... an intellectual.
	defb newline
	text "でもいつもなにかにおびえていた・" ; But he was always afraid of something.
	defb wait_key
	text "わたし、カゾクもスケートもなにもかもすてて" ; I wanted to throw away my family, my skating, everything,
	defb newline
	text "。。。どこまでもおいかけていきたかった" ; ...and follow him anywhere.
	defb end_key
; A5EFh. The rest in the waterway: line 18 of 26, Snake.
text_rest_18:
	defb type_fast
	defb speaker_snake
	text "ボウメイを？" ; To defect?
	defb end_key
; A5F8h. The rest in the waterway: line 19 of 26, Natasha.
text_rest_19:
	defb type_fast
	defb speaker_natasha
	text "そう。。。でもだめだった・" ; Yes... but it didn't work.
	defb newline
	text "西がわはわたしのうけ入れをサイゴになって" ; At the last moment the West refused
	defb newline
	text "キョヒしたの・" ; to take me in.
	defb newline
	text "よくわからないけど、政治的なリユウで。。" ; I don't really understand it, but for political reasons...
	defb end_key
; A63Fh. The rest in the waterway: line 20 of 26, Snake.
text_rest_20:
	defb type_fast
	defb speaker_snake
	text "レセプション。コミュニティーがととのってい" ; The reception community wasn't
	defb newline
	text "なかったんだ・よくあることだ" ; in place. It happens often.
	defb end_key
; A666h. The rest in the waterway: line 21 of 26, Natasha.
text_rest_21:
	defb type_fast
	defb speaker_natasha
	text "それ以来、わたしやカゾクはひどいセイカツを" ; After that, my family and I lived terribly...
	defb newline
	text "。。。わたしたちはセンシュケンをうばわれ、" ; We were stripped of our rights as athletes
	defb newline
	text "リフューズニクにされ。。。" ; and made refuseniks...
	defb newline
	text "STBに入るしかなかったのよ・" ; I had no choice but to join the STB.
	defb wait_key
	text "でも、コウカイはしてないわ・" ; But I don't regret it.
	defb newline
	text "以前の氷の上しかしらなかったわたしとちがっ" ; Unlike the me who knew only the ice,
	defb newline
	text "て今ではいろんな事をしったわ・" ; I know all kinds of things now.
	defb newline
	text "。。。人もころした" ; ...I've killed people too.
	defb end_key
; A6FBh. The rest in the waterway: line 22 of 26, Snake.
text_rest_22:
	defb type_fast
	defb speaker_snake
	text "カレには。。。それ以来？" ; Him... since then?
	defb end_key
; A70Ch. The rest in the waterway: line 23 of 26, Natasha.
text_rest_23:
	defb type_fast
	defb speaker_natasha
	text "会ってないわ・。。。わたしたちの中のベルリ" ; I haven't seen him. ...The Berlin Wall
	defb newline
	text "ンのカべはいつまでものこっていたのね・" ; inside us stayed up all that time.
	defb end_key
; A73Ah. The rest in the waterway: line 24 of 26, Pettrovich.
text_rest_24:
	defb type_fast
	defb speaker_petro
	text "おーい！！おまたせ" ; Hey!! Sorry to keep you.
	defb end_key
; A746h. The rest in the waterway: line 25 of 26, Snake.
text_rest_25:
	defb type_slow
	defb speaker_snake
	text "。。。ながいトイレだ" ; ...A long trip to the toilet.
	defb end_key
; A753h. The rest in the waterway: line 26 of 26, Natasha.
text_rest_26:
	defb type_fast
	defb speaker_natasha
	text "。。。いきましょう・SNAKE" ; ...Let's go, Snake.
	defb end_key
; A765h. Pettrovich let out of his cell: line 1 of 10, Pettrovich.
text_petro_free_01:
	defb type_fast
	defb speaker_petro
	text "おう！。。。ナターシャ、" ; Oh! ...Natasha,
	defb newline
	text "SNAKE！" ; Snake!
	defb end_key
; A77Bh. Pettrovich let out of his cell: line 2 of 10, Natasha.
text_petro_free_02:
	defb type_slow
	defb speaker_natasha
	text "よくゴブジで。。。" ; Good to see you safe...
	defb end_key
; A787h. Pettrovich let out of his cell: line 3 of 10, Snake.
text_petro_free_03:
	defb type_fast
	defb speaker_snake
	text "。。。すこしやせたな" ; ...You've lost a little weight,
	defb newline
	text "。。。ペトロヴィッチ" ; ...Pettrovich.
	defb end_key
; A79Fh. Pettrovich let out of his cell: line 4 of 10, Pettrovich.
text_petro_free_04:
	defb type_fast
	defb speaker_petro
	text "きみはかわらんな、SNAKE" ; You haven't changed, Snake.
	defb end_key
; A7B0h. Pettrovich let out of his cell: line 5 of 10, Natasha.
text_petro_free_05:
	defb type_fast
	defb speaker_natasha
	text "SNAKE、いそぎましょう！" ; Snake, let's hurry!
	defb newline
	text "マルフ博士のところへ" ; To Dr. Marv.
	defb end_key
; A7CEh. Pettrovich let out of his cell: line 6 of 10, Pettrovich.
text_petro_free_06:
	defb type_fast
	defb speaker_petro
	text "なにっ、マルフはブジか・" ; What, Marv is safe?
	defb wait_key
	text "わしもここからなんとかダッシュツ" ; I tried to escape from here myself,
	defb newline
	text "しようとしたんじゃがこのエレベー" ; but this elevator
	defb newline
	text "ターは内がわからひらかんのじゃ" ; won't open from the inside.
	defb end_key
; A810h. Pettrovich let out of his cell: line 7 of 10, Snake.
text_petro_free_07:
	defb type_fast
	defb speaker_snake
	text "ナターシャ、3人でいちれつになっ" ; Natasha, the three of us should
	defb newline
	text "てすすもう！" ; advance in a line!
	defb end_key
; A82Bh. Pettrovich let out of his cell: line 8 of 10, Pettrovich.
text_petro_free_08:
	defb type_fast
	defb speaker_petro
	text "まってくれ！SNAKE、" ; Wait! Snake,
	defb newline
	text "あんたにわたすもんがある" ; I have something to give you.
	defb end_key
; A847h. Pettrovich let out of his cell: line 9 of 10, Pettrovich.
text_petro_free_09:
	defb type_fast
	defb speaker_petro
	text "ミハリからくすねておいたんじゃ" ; I filched it from the guard.
	defb newline
	text "。。。カード5" ; ...Card 5.
	defb end_key
; A861h. Pettrovich let out of his cell: line 10 of 10, Natasha.
text_petro_free_10:
	defb type_fast
	defb speaker_natasha
	text "あなたのあとについていくわ、" ; I'll follow after you,
	defb newline
	text "SNAKE" ; Snake.
	defb end_key
; A878h. Natasha in the toilet: line 1 of 16, Snake.
text_toilet_01:
	defb type_slow
	defb speaker_snake
	text "ナターシャ？" ; Natasha?
	defb end_key
; A881h. Natasha in the toilet: line 2 of 16, Natasha.
text_toilet_02:
	defb type_fast
	defb speaker_natasha
	text "。。。そうよ、私。。。" ; ...That's right. I...
	defb newline
	text "STBキョクインのナターシャ。マルコヴァ" ; Natasha Markova, an agent of the STB.
	defb end_key
; A8A5h. Natasha in the toilet: line 3 of 16, Natasha.
text_toilet_03:
	defb type_fast
	defb speaker_natasha
	text "SOLID SNAKEね。。。" ; Solid Snake...
	defb newline
	text "おたがいおうものは同じ・キョウリョクして" ; We each want the same thing. Let's work together
	defb newline
	text "マルフ博士をたすけましょう" ; and save Dr. Marv.
	defb end_key
; A8DDh. Natasha in the toilet: line 4 of 16, Snake.
text_toilet_04:
	defb type_slow
	defb speaker_snake
	text "。。。どこかであったことがある？" ; ...Have we met somewhere?
	defb end_key
; A8F0h. Natasha in the toilet: line 5 of 16, Natasha.
text_toilet_05:
	defb type_fast
	defb speaker_natasha
	text "それっ？西がわの男たちのダイヒョウ的な" ; That? The classic line
	defb newline
	text "くどきモンクでしょ" ; of men from the West, isn't it?
	defb end_key
; A913h. Natasha in the toilet: line 6 of 16, Snake.
text_toilet_06:
	defb type_fast
	defb speaker_snake
	text "そうだっ！。。。おもいだしたぞ・" ; That's it! ...I remember.
	defb newline
	text "ナターシャ。マルコヴァ、氷のヨウセイ。。。" ; Natasha Markova, the ice fairy...
	defb newline
	text "カルガリー。オリンピックのゴールドメダリス" ; Gold medalist at the Calgary
	defb newline
	text "ト" ; Olympics.
	defb end_key
; A955h. Natasha in the toilet: line 7 of 16, Natasha.
text_toilet_07:
	defb type_fast
	defb speaker_natasha
	text "。。。人ちがいだわ" ; ...You have the wrong person.
	defb end_key
; A962h. Natasha in the toilet: line 8 of 16, Snake.
text_toilet_08:
	defb type_slow
	defb speaker_snake
	text "そんなはずはない・たしかに。。。" ; That can't be. I'm sure...
	defb end_key
; A975h. Natasha in the toilet: line 9 of 16, Natasha.
text_toilet_09:
	defb type_fast
	defb speaker_natasha
	text "そんなことより、マルフ博士は？" ; Never mind that. What about Dr. Marv?
	defb end_key
; A989h. Natasha in the toilet: line 10 of 16, Snake.
text_toilet_10:
	defb type_fast
	defb speaker_snake
	text "ムセンキでコンタクトしたんだが。。。" ; I made contact by radio, but...
	defb newline
	text "コトバが通じない" ; we can't understand each other.
	defb end_key
; A9A8h. Natasha in the toilet: line 11 of 16, Natasha.
text_toilet_11:
	defb type_fast
	defb speaker_natasha
	text "ブジなのね。。。よかった・" ; He's safe... thank goodness.
	defb newline
	text "コガタムセンキのうめこみシュジュツをして" ; I'm glad I had the small radio
	defb newline
	text "おいてよかったわ・" ; implanted.
	defb newline
	text "SNAKE、ムセンキかして。。。" ; Snake, lend me the radio...
	defb end_key
; A9E8h. Natasha in the toilet: line 12 of 16, Snake.
text_toilet_12:
	defb type_fast
	defb speaker_snake
	text "シュウハスウは140。51だ" ; The frequency is 140.51.
	defb end_key
; A9F9h. Natasha in the toilet: line 13 of 16, Natasha.
text_toilet_13:
	defb type_fast
	defb speaker_natasha
	text "SNAKE、今のところマルフはブジよ・" ; Snake, for now Marv is safe.
	defb newline
	text "タワービルの北に大きなクレバスがあるんだけ" ; There's a big crevasse north of the tower.
	defb newline
	text "ど。。。そのさきの収容所にいるらしいわ・" ; He seems to be in the prison beyond it.
	defb wait_key
	text "マルフ博士はペトロヴィッチ博士のことを" ; Dr. Marv was worried
	defb newline
	text "シンパイしていたわ" ; about Dr. Pettrovich.
	defb end_key
; AA62h. Natasha in the toilet: line 14 of 16, Snake.
text_toilet_14:
	defb type_fast
	defb speaker_snake
	text "ペトロヴィッチはブジだ・シンパイない・" ; Pettrovich is safe. Don't worry.
	defb newline
	text "さきにマルフを救出する・。。。いいな" ; We rescue Marv first. ...All right?
	defb end_key
; AA8Dh. Natasha in the toilet: line 15 of 16, Natasha.
text_toilet_15:
	defb type_fast
	defb speaker_natasha
	text "クレバスへならチカミチがあるわ・" ; There's a shortcut to the crevasse.
	defb newline
	text "この下にふるい地下水道があるの・" ; There's an old underground waterway under here.
	defb newline
	text "そのエレベーターでおりれるわ。。。" ; You can go down in that elevator...
	defb newline
	text "いきましょう" ; Let's go.
	defb end_key
; AACFh. Natasha in the toilet: line 16 of 16, Snake.
text_toilet_16:
	defb type_fast
	defb speaker_snake
	text "ヒューッ！こんなところに。。。" ; Whew! In a place like this...
	defb newline
	text "エレベーターが" ; an elevator.
	defb end_key
; AAE9h. Holly again, after Big Boss: line 1 of 19, Holly.
text_back_01:
	defb type_slow
	defb speaker_holly
	text "。。。ごめん・" ; ...Sorry.
	defb newline
	text "大ジョウブ。。。わ。た。し" ; I'm all right... I am.
	defb end_key
; AB02h. Holly again, after Big Boss: line 2 of 19, Snake.
text_back_02:
	defb type_fast
	defb speaker_snake
	text "ホーリー！？" ; Holly!?
	defb end_key
; AB0Bh. Holly again, after Big Boss: line 3 of 19, Holly.
text_back_03:
	defb type_slow
	defb speaker_holly
	text "おどろいた？" ; Surprised?
	defb end_key
; AB14h. Holly again, after Big Boss: line 4 of 19, Snake.
text_back_04:
	defb type_slow
	defb speaker_snake
	text "フウーッ。。。命びろいした・" ; Whew... I made it out alive.
	defb newline
	text "で、どうした？。。。こんなところまで？" ; So what happened? ...All the way to a place like this?
	defb end_key
; AB3Ah. Holly again, after Big Boss: line 5 of 19, Holly.
text_back_05:
	defb speaker_holly
	text "ヤクソクしたでしょ？" ; We promised, didn't we?
	defb newline
	text "生きていたらいつでも会える" ; If we're alive, we can meet anytime.
	defb end_key
; AB56h. Holly again, after Big Boss: line 6 of 19, Snake.
text_back_06:
	defb type_slow
	defb speaker_snake
	text "。。。そうか" ; ...I see.
	defb end_key
; AB5Fh. Holly again, after Big Boss: line 7 of 19, Holly.
text_back_07:
	defb speaker_holly
	text "あぁー。。。このセイフク、" ; Ahh... this uniform.
	defb newline
	text "ムネの所がくるしくて。。。すっとしたわ" ; The chest was so tight... that's a relief.
	defb end_key
; AB83h. Holly again, after Big Boss: line 8 of 19, Holly.
text_back_08:
	defb speaker_holly
	text "これ、テキからうばったジュウよ・" ; This is a gun I took from the enemy.
	defb newline
	text "つかって。。。" ; Use it...
	defb end_key
; AB9Dh. Holly again, after Big Boss: line 9 of 19, Snake.
text_back_09:
	defb speaker_snake
	text "たしかに。。。女にはつかいにくいジュウだ・" ; True... a hard gun for a woman to use.
	defb newline
	text "たすかる" ; It helps.
	defb end_key
; ABBAh. Holly again, after Big Boss: line 10 of 19, Holly.
text_back_10:
	defb speaker_holly
	text "。。。みんな、すんだのね・SNAKE？" ; ...Is it all over, Snake?
	defb end_key
; ABCFh. Holly again, after Big Boss: line 11 of 19, Snake.
text_back_11:
	defb speaker_snake
	text "いや。。。" ; No...
	defb newline
	text "まだやらなければいけないことがある" ; there's still something I have to do.
	defb end_key
; ABE8h. Holly again, after Big Boss: line 12 of 19, Holly.
text_back_12:
	defb type_slow
	defb speaker_holly
	text "。。。ま。さ。か" ; ...You don't mean...
	defb end_key
; ABF3h. Holly again, after Big Boss: line 13 of 19, Snake.
text_back_13:
	defb type_slow
	defb speaker_snake
	text "そうだ。。。ホーリー？" ; That's right... Holly?
	defb end_key
; AC01h. Holly again, after Big Boss: line 14 of 19, Holly.
text_back_14:
	defb type_fast
	defb speaker_holly
	text "SNAKE？まさか。。。わたしを？" ; Snake? You don't mean... me?
	defb end_key
; AC15h. Holly again, after Big Boss: line 15 of 19, Snake.
text_back_15:
	defb type_slow
	defb speaker_snake
	text "。。。フフフ" ; ...Heh heh.
	defb newline
	text "。。。むかえのクルマをよぼうか？" ; ...Shall I call a car to pick you up?
	defb end_key
; AC2Fh. Holly again, after Big Boss: line 16 of 19, Holly.
text_back_16:
	defb type_fast
	defb speaker_holly
	text "。。。なんだぁ。。。ジョウダンきつい" ; ...What... that's a harsh joke.
	defb end_key
; AC44h. Holly again, after Big Boss: line 17 of 19, Snake.
text_back_17:
	defb type_fast
	defb speaker_snake
	text "ホーリー、救出地テンまでー気にはしる・" ; Holly, we run straight to the rescue point.
	defb newline
	text "。。。ついてこれるか？" ; ...Can you keep up?
	defb end_key
; AC6Ah. Holly again, after Big Boss: line 18 of 19, Holly.
text_back_18:
	defb type_slow
	defb speaker_holly
	text "。。。それっ、プロポーズなの？" ; ...Is that a proposal?
	defb end_key
; AC7Ch. Holly again, after Big Boss: line 19 of 19, Snake.
text_back_19:
	defb speaker_snake
	text "そのヨウスだと大ジョウブだな" ; Looking like that, you'll be fine.
	defb end_key
; AC8Dh. Holly in her cell: line 1 of 25, Holly.
text_holly_free_01:
	defb type_fast
	defb speaker_holly
	text "たすかったわ、SNAKE" ; I'm saved, Snake.
	defb end_key
; AC9Ch. Holly in her cell: line 2 of 25, Snake.
text_holly_free_02:
	defb type_slow
	defb speaker_snake
	text "。。。。"
	defb end_key
; ACA3h. Holly in her cell: line 3 of 25, Holly.
text_holly_free_03:
	defb speaker_holly
	text "どうしたの？" ; What's wrong?
	defb end_key
; ACABh. Holly in her cell: line 4 of 25, Snake.
text_holly_free_04:
	defb speaker_snake
	text "いや、キミがこんなにビジンだとは。。。" ; Nothing. I didn't know you were this beautiful...
	defb end_key
; ACC0h. Holly in her cell: line 5 of 25, Holly.
text_holly_free_05:
	defb speaker_holly
	text "まぁ、イメージがちがって？" ; Well, not what you pictured?
	defb end_key
; ACCFh. Holly in her cell: line 6 of 25, Snake.
text_holly_free_06:
	defb type_slow
	defb speaker_snake
	text "もっとはやくゴウリュウすればよかった" ; We should have joined up sooner.
	defb end_key
; ACE4h. Holly in her cell: line 7 of 25, Holly.
text_holly_free_07:
	defb speaker_holly
	text "SNAKE、マルフ博士のことだけど。。。" ; Snake, about Dr. Marv...
	defb newline
	text "ブジらしいわ" ; he seems to be safe.
	defb end_key
; AD03h. Holly in her cell: line 8 of 25, Snake.
text_holly_free_08:
	defb type_fast
	defb speaker_snake
	text "らしい？" ; Seems?
	defb newline
	text "セッショクがとれたって。。。" ; You said you made contact...
	defb end_key
; AD19h. Holly in her cell: line 9 of 25, Holly.
text_holly_free_09:
	defb speaker_holly
	text "あったわけじゃないのよ・" ; It wasn't me who met him.
	defb newline
	text "。。。カレどこかにカンキンされてるんだけど" ; ...He's being held somewhere,
	defb newline
	text "。。。デンショバトをとばしたらしいの・" ; and he seems to have sent a carrier pigeon.
	defb newline
	text "なにかてがかりがかかれているはずよ" ; There should be some clue written on it.
	defb end_key
; AD63h. Holly in her cell: line 10 of 25, Snake.
text_holly_free_10:
	defb type_slow
	defb speaker_snake
	text "ハト？。。。今どこに？" ; A pigeon? ...Where is it now?
	defb end_key
; AD72h. Holly in her cell: line 11 of 25, Holly.
text_holly_free_11:
	defb speaker_holly
	text "それが見つけたんだけどもうちょっとのところ" ; I found it, but it got away
	defb newline
	text "でにげられちゃって。。。" ; at the last moment...
	defb newline
	text "タワービルのエレベーターこうをのぼっていっ" ; It went up the elevator shaft
	defb newline
	text "たわ" ; of the tower.
	defb end_key
; ADB0h. Holly in her cell: line 12 of 25, Snake.
text_holly_free_12:
	defb type_fast
	defb speaker_snake
	text "オクジョウか？！" ; The roof?!
	defb end_key
; ADBBh. Holly in her cell: line 13 of 25, Holly.
text_holly_free_13:
	defb speaker_holly
	text "ここの連中もヒッシになってさがしているわ・" ; The people here are searching desperately too.
	defb newline
	text "カレらよりはやくつかまえないと、マルフ博士" ; If we don't catch it before they do, it's
	defb newline
	text "のユイイツのてがかりよ" ; the only clue to Dr. Marv.
	defb end_key
; ADF8h. Holly in her cell: line 14 of 25, Snake.
text_holly_free_14:
	defb speaker_snake
	text "ハトさがしか？。。。キミはどうする？" ; Hunting a pigeon? ...What will you do?
	defb end_key
; AE0Ch. Holly in her cell: line 15 of 25, Holly.
text_holly_free_15:
	defb speaker_holly
	text "わたし、足でまといになるわ・" ; I'd only slow you down.
	defb newline
	text "もうすこしジョウホウをあつめたいしね・" ; I want to gather a little more information.
	defb newline
	text "ヒョウカ下がってるのよ・ここんとこ。。。" ; My rating has dropped lately...
	defb newline
	text "それに、こんな目にあったんですもの・" ; And after what they did to me.
	defb wait_key
	text "このままではおさまらないわ！" ; I won't let it end like this!
	defb end_key
; AE6Ah. Holly in her cell: line 16 of 25, Snake.
text_holly_free_16:
	defb speaker_snake
	text "こころづよいな。。。ムリはするなよ" ; That's reassuring... don't overdo it.
	defb end_key
; AE7Dh. Holly in her cell: line 17 of 25, Holly.
text_holly_free_17:
	defb speaker_holly
	text "トウチョウされるといけないからシュウハスウ" ; They might be listening, so I'll change
	defb newline
	text "かえるわね・" ; the frequency.
	defb newline
	text "140。76ね・SNAKE" ; 140.76, Snake.
	defb end_key
; AEA9h. Holly in her cell: line 18 of 25, Holly.
text_holly_free_18:
	defb speaker_holly
	text "それから、カードをコピーしておいたわ・" ; Also, I copied a card.
	defb newline
	text "カード4、つかって。。。" ; Card 4. Use it...
	defb end_key
; AECBh. Holly in her cell: line 19 of 25, Holly.
text_holly_free_19:
	defb speaker_holly
	text "じゃあね、SNAKE。。。またあとで" ; See you, Snake... later.
	defb end_key
; AEDFh. Holly in her cell: line 20 of 25, Snake.
text_holly_free_20:
	defb type_fast
	defb speaker_snake
	text "ホーリー！" ; Holly!
	defb end_key
; AEE7h. Holly in her cell: line 21 of 25, Holly.
text_holly_free_21:
	defb type_slow
	defb speaker_holly
	text "えっ？。。。" ; Huh?...
	defb end_key
; AEF0h. Holly in her cell: line 22 of 25, Snake.
text_holly_free_22:
	defb speaker_snake
	text "今のは、恋人同士のわかれのコトバだ" ; What I just said is how lovers say goodbye.
	defb end_key
; AF08h. Holly in her cell: line 23 of 25, Holly.
text_holly_free_23:
	defb speaker_holly
	text "。。。じゃあ、私たちは？" ; ...Then what about us?
	defb newline
	text "。。。なんて言うの？" ; ...What do we say?
	defb end_key
; AF23h. Holly in her cell: line 24 of 25, Snake.
text_holly_free_24:
	defb type_slow
	defb speaker_snake
	text "いきていればいつでもあえる。。。" ; If we're alive, we can meet anytime...
	defb end_key
; AF36h. Holly in her cell: line 25 of 25, Holly.
text_holly_free_25:
	defb type_slow
	defb speaker_holly
	text "。。。。わかったわ" ; ...I understand.
	defb end_key
; AF42h. The call at the start of the game (call_opening): line 1 of 12, Snake.
text_opening_01:
	defb type_slow
	defb speaker_snake
	text "こちらSNAKE。。。" ; This is Snake...
	defb newline
	text "潜入ポイントにトウチャク" ; I've reached the infiltration point.
	defb end_key
; AF5Fh. The call at the start of the game (call_opening): line 2 of 12, Campbell.
text_opening_02:
	defb type_slow
	defb speaker_campbell
	text "SNAKE。。。あいかわらず、" ; Snake... as always,
	defb newline
	text "時間通りだな" ; right on time.
	defb end_key
; AF7Bh. The call at the start of the game (call_opening): line 3 of 12, Campbell.
text_opening_03:
	defb type_slow
	defb speaker_campbell
	text "よし。。。OPERATION" ; Good... Operation
	defb newline
	text "INTRUDE F014カイシ" ; Intrude F014, begin.
	defb wait_key
	text "もういちど、カクニンする・きみの" ; I'll confirm it once more. Your
	defb newline
	text "ニンムはザンジバーランドに潜入、" ; mission is to infiltrate Zanzibar Land
	defb newline
	text "ラチされているチェコの生物学者キ" ; and recover the kidnapped Czech biologist
	defb newline
	text "オ。マルフをダッシュすること" ; Kio Marv.
	defb wait_key
	text "SNAKE、コンカイのシンヘイキ" ; Snake, this mission's new weapon.
	defb newline
	text "動体はんのうセンサーのスイッチを" ; Flip the switch on the motion
	defb newline
	text "入れてみろ" ; sensor.
	defb end_key
; B00Fh. The call at the start of the game (call_opening): line 4 of 12, Snake.
text_opening_04:
	defb type_slow
	defb speaker_snake
	text "ラジャー。。。スイッチをいれる" ; Roger... switching it on.
	defb end_delay
; B021h. The call at the start of the game (call_opening): line 5 of 12, Campbell.
text_opening_05:
	defb type_slow
	defb speaker_campbell
	text "このレーダー上のしろいコウテンが" ; The white dots on this radar
	defb newline
	text "テキのインエイ・あかいコウテンが" ; are enemy shadows. The red dot
	defb newline
	text "きみのイチだ・" ; is your position.
	defb end_key
; B04Eh. The call at the start of the game (call_opening): line 6 of 12, Campbell.
text_opening_06:
	defb type_slow
	defb speaker_campbell
	text "このレーダーは動体はんのうのほか" ; Besides motion response, this radar
	defb newline
	text "、各しゅセンサーがナイゾウされて" ; has all kinds of sensors built in.
	defb newline
	text "いる・ミチのキケンにたいしてケイ" ; It should warn you
	defb newline
	text "コクしてくれるはずだ" ; of unknown dangers.
	defb end_key
; B091h. The call at the start of the game (call_opening): line 7 of 12, Snake.
text_opening_07:
	defb type_fast
	defb speaker_snake
	text "レーダーの有こうレンジは？" ; The radar's effective range?
	defb end_key
; B0A2h. The call at the start of the game (call_opening): line 8 of 12, Campbell.
text_opening_08:
	defb type_slow
	defb speaker_campbell
	text "今、きみが見ているそのまま。。。" ; Just what you're looking at now...
	defb newline
	text "自分を中心とした9画めん分・" ; nine screens, centered on you.
	defb newline
	text "ただし、せまい室内ではきかないか" ; It may not work in a narrow
	defb newline
	text "もしれない・" ; room, though.
	defb wait_key
	text "さらにテキに発見された場合もレー" ; And if the enemy spots you, the radar
	defb newline
	text "ダーはつかえない・テキをミノフス" ; is no use either. It's to jam the enemy
	defb newline
	text "キー。リュウシでカクランするため" ; with Minovsky particles.
	defb newline
	text "だ" ; That's why.
	defb end_key
; B11Fh. The call at the start of the game (call_opening): line 9 of 12, Snake.
text_opening_09:
	defb type_slow
	defb speaker_snake
	text "わかった・" ; Understood.
	defb newline
	text "。。。マルフ博士のイチは？" ; ...Dr. Marv's position?
	defb end_key
; B137h. The call at the start of the game (call_opening): line 10 of 12, Campbell.
text_opening_10:
	defb type_slow
	defb speaker_campbell
	text "うむ。。。マルフ博士のおくばに発" ; Hmm... a transmitter is implanted
	defb newline
	text "しんきがうめこまれている・" ; in Dr. Marv's molars.
	defb wait_key
	text "セッキンすればきみのレーダー上に" ; Get close and it should be projected
	defb newline
	text "トウエイされるはずだ・" ; onto your radar.
	defb newline
	text "あかいコウテンだ" ; A red dot.
	defb end_key
; B182h. The call at the start of the game (call_opening): line 11 of 12, Snake.
text_opening_11:
	defb type_fast
	defb speaker_snake
	text "つまりあかいコウテンをさがせばい" ; So I just have to look for
	defb newline
	text "いんだな。。。" ; the red dot...
	defb end_key
; B19Dh. The call at the start of the game (call_opening): line 12 of 12, Campbell.
text_opening_12:
	defb type_slow
	defb speaker_campbell
	text "SNAKE。。。" ; Snake...
	defb newline
	text "今ごのツウシンはシュウハスウ" ; From here on, we communicate
	defb newline
	text "140。85でおこなう・" ; on frequency 140.85.
	defb wait_key
	text "。。。コウウンをいのる" ; ...I wish you luck.
	defb newline
	text "。。。OVER" ; ...Over.
	defb end_key
; B1D9h. "Obtained", under the name of the thing.
pickup_obtained:
	text "を、ニュウシュした・" ; Obtained.
	defb 0ffh                       ; end
; B1E4h. "But there's no way to use it, so I'll throw it away!"
pickup_no_use:
	text "しかし、つかいみちが" ; But there's no way to use it,
	defb 0feh                       ; next row
	text "ないのですてよう！" ; so I'll throw it away!
	defb 0ffh                       ; end
; B1F9h. The name of a thing.
pickup_name_fish_bones:
	text "サカナのホネ" ; Fish bones.
	defb 0ffh                       ; end
; B200h. The name of a thing.
pickup_name_droppings:
	text "ハトのフン" ; Pigeon droppings.
	defb 0ffh                       ; end
; B206h. The name of a thing.
pickup_name_snakeskin:
	text "ヘビのヌケガラ" ; A shed snakeskin.
	defb 0ffh                       ; end
; B20Eh. The name of a thing.
pickup_name_mannequin_arm:
	text "マネキンのみぎうで" ; A mannequin's right arm.
	defb 0ffh                       ; end
; B218h. The name of a thing.
pickup_name_dead_rat:
	text "ネズミのしがい" ; A rat's carcass.
	defb 0ffh                       ; end
; B220h. The name of a thing.
pickup_name_bug_list:
	text "バグチェックリスト" ; Bug checklist.
	defb 0ffh                       ; end
; B22Ah. The name of a thing.
pickup_name_cigarette_butt:
	text "タバコのすいがら" ; A cigarette butt.
	defb 0ffh                       ; end
; B233h. The name of a thing.
pickup_name_banana_peel:
	text "バナナのかわ" ; A banana peel.
	defb 0ffh                       ; end
; B23Ah. The name of a thing.
pickup_name_konami_paradigm:
	text "コナミ パラダイム" ; Konami Paradigm.
	defb 0ffh                       ; end
; B244h. The name of a thing.
pickup_name_empty_bottle:
	text "ドリンクのアキビン" ; An empty drink bottle.
	defb 0ffh                       ; end
; B24Eh. 59 words, one name for each thing one can pick up. The last ten are the useless
; ones.
pickup_names:
	defw pickup_name_handgun        ; 00h
	defw pickup_name_smg            ; 01h
	defw pickup_name_grenade        ; 02h
	defw pickup_name_grenade        ; 03h
	defw pickup_name_stinger        ; 04h
	defw pickup_name_remote         ; 05h
	defw pickup_name_plastic        ; 06h
	defw pickup_name_mine           ; 07h
	defw pickup_name_camo           ; 08h
	defw pickup_name_gas            ; 09h
	defw pickup_name_mouse          ; 0Ah
	defw pickup_name_lighter        ; 0Bh
	defw pickup_name_wire           ; 0Ch
	defw pickup_name_silencer       ; 0Dh
	defw pickup_name_cigarettes     ; 0Eh
	defw pickup_name_binoculars     ; 0Fh
	defw pickup_name_night          ; 10h
	defw pickup_name_mask           ; 11h
	defw pickup_name_armor          ; 12h
	defw pickup_name_oxygen         ; 13h
	defw pickup_name_oxygen         ; 14h
	defw pickup_name_detector       ; 15h
	defw pickup_name_glider         ; 16h
	defw pickup_name_box            ; 17h
	defw pickup_name_bucket         ; 18h
	defw pickup_name_medicine       ; 19h
	defw pickup_name_tape           ; 1Ah
	defw pickup_name_egg            ; 1Bh
	defw pickup_name_egg            ; 1Ch
	defw pickup_name_brooch         ; 1Dh
	defw pickup_name_red            ; 1Eh
	defw pickup_name_blue           ; 1Fh
	defw pickup_name_green          ; 20h
	defw pickup_name_card1          ; 21h
	defw pickup_name_card2          ; 22h
	defw pickup_name_card3          ; 23h
	defw pickup_name_card4          ; 24h
	defw pickup_name_card5          ; 25h
	defw pickup_name_card6          ; 26h
	defw pickup_name_card7          ; 27h
	defw pickup_name_card8          ; 28h
	defw pickup_name_card9          ; 29h
	defw pickup_name_spray          ; 2Ah
	defw pickup_name_spray          ; 2Bh
	defw pickup_name_cartridge      ; 2Ch
	defw pickup_name_ration1        ; 2Dh
	defw pickup_name_ration2        ; 2Eh
	defw pickup_name_ration3        ; 2Fh
	defw pickup_name_ammo           ; 30h
	defw pickup_name_fish_bones     ; 31h
	defw pickup_name_droppings      ; 32h
	defw pickup_name_snakeskin      ; 33h
	defw pickup_name_mannequin_arm  ; 34h
	defw pickup_name_dead_rat       ; 35h
	defw pickup_name_bug_list       ; 36h
	defw pickup_name_cigarette_butt ; 37h
	defw pickup_name_banana_peel    ; 38h
	defw pickup_name_konami_paradigm; 39h
	defw pickup_name_empty_bottle   ; 3Ah
; B2C4h. The name of a thing.
pickup_name_handgun:
	text "ハンドガン" ; Handgun.
	defb 0ffh                       ; end
; B2CAh. The name of a thing.
pickup_name_smg:
	text "サブマシンガン" ; Submachine gun.
	defb 0ffh                       ; end
; B2D2h. The name of a thing.
pickup_name_grenade:
	text "グレネード" ; Grenade.
	defb 0ffh                       ; end
; B2D8h. The name of a thing.
pickup_name_stinger:
	text "タイクウミサイル" ; Anti-air missile.
	defb 0ffh                       ; end
; B2E1h. The name of a thing.
pickup_name_remote:
	text "リモコンミサイル" ; Remote-control missile.
	defb 0ffh                       ; end
; B2EAh. The name of a thing.
pickup_name_plastic:
	text "プラスチック。バクダン" ; Plastic explosive.
	defb 0ffh                       ; end
; B2F6h. The name of a thing.
pickup_name_mine:
	text "ジライ" ; Mine.
	defb 0ffh                       ; end
; B2FAh. The name of a thing.
pickup_name_camo:
	text "カモフラージュ。マット" ; Camouflage mat.
	defb 0ffh                       ; end
; B306h. The name of a thing.
pickup_name_gas:
	text "ムリョクカガス" ; Incapacitating gas.
	defb 0ffh                       ; end
; B30Eh. The name of a thing.
pickup_name_mouse:
	text "マウス" ; Mouse.
	defb 0ffh                       ; end
; B312h. The name of a thing.
pickup_name_lighter:
	text "ライター" ; Lighter.
	defb 0ffh                       ; end
; B317h. The name of a thing.
pickup_name_wire:
	text "ワイヤー" ; Wire.
	defb 0ffh                       ; end
; B31Ch. The name of a thing.
pickup_name_silencer:
	text "サイレンサー" ; Silencer.
	defb 0ffh                       ; end
; B323h. The name of a thing.
pickup_name_cigarettes:
	text "タバコ" ; Cigarettes.
	defb 0ffh                       ; end
; B327h. The name of a thing.
pickup_name_binoculars:
	text "ソウガンキョウ" ; Binoculars.
	defb 0ffh                       ; end
; B32Fh. The name of a thing.
pickup_name_night:
	text "ナイトビュア" ; Night vision.
	defb 0ffh                       ; end
; B336h. The name of a thing.
pickup_name_mask:
	text "ガスマスク" ; Gas mask.
	defb 0ffh                       ; end
; B33Ch. The name of a thing.
pickup_name_armor:
	text "ボデイ。アーマー" ; Body armor.
	defb 0ffh                       ; end
; B345h. The name of a thing.
pickup_name_oxygen:
	text "サンソボンベ" ; Oxygen tank.
	defb 0ffh                       ; end
; B34Ch. The name of a thing.
pickup_name_detector:
	text "ジライタンチキ" ; Mine detector.
	defb 0ffh                       ; end
; B354h. The name of a thing.
pickup_name_glider:
	text "ハングライダー" ; Hang glider.
	defb 0ffh                       ; end
; B35Ch. The name of a thing.
pickup_name_box:
	text "ダンボール" ; Cardboard box.
	defb 0ffh                       ; end
; B362h. The name of a thing.
pickup_name_bucket:
	text "バケツ" ; Bucket.
	defb 0ffh                       ; end
; B366h. The name of a thing.
pickup_name_medicine:
	text "カゼグスリ" ; Cold medicine.
	defb 0ffh                       ; end
; B36Ch. The name of a thing.
pickup_name_tape:
	text "カセットテープ" ; Cassette tape.
	defb 0ffh                       ; end
; B374h. The name of a thing.
pickup_name_egg:
	text "タマゴ ？" ; Egg?
	defb 0ffh                       ; end
; B37Ah. The name of a thing.
pickup_name_brooch:
	text "ブローチ" ; Brooch.
	defb 0ffh                       ; end
; B37Fh. The name of a thing.
pickup_name_red:
	text "レッド カード" ; Red card.
	defb 0ffh                       ; end
; B387h. The name of a thing.
pickup_name_blue:
	text "ブルー カード" ; Blue card.
	defb 0ffh                       ; end
; B38Fh. The name of a thing.
pickup_name_green:
	text "グレーン カード" ; Green card.
	defb 0ffh                       ; end
; B398h. The name of a thing.
pickup_name_card1:
	text "カード 1" ; Card 1.
	defb 0ffh                       ; end
; B39Eh. The name of a thing.
pickup_name_card2:
	text "カード 2" ; Card 2.
	defb 0ffh                       ; end
; B3A4h. The name of a thing.
pickup_name_card3:
	text "カード 3" ; Card 3.
	defb 0ffh                       ; end
; B3AAh. The name of a thing.
pickup_name_card4:
	text "カード 4" ; Card 4.
	defb 0ffh                       ; end
; B3B0h. The name of a thing.
pickup_name_card5:
	text "カード 5" ; Card 5.
	defb 0ffh                       ; end
; B3B6h. The name of a thing.
pickup_name_card6:
	text "カード 6" ; Card 6.
	defb 0ffh                       ; end
; B3BCh. The name of a thing.
pickup_name_card7:
	text "カード 7" ; Card 7.
	defb 0ffh                       ; end
; B3C2h. The name of a thing.
pickup_name_card8:
	text "カード 8" ; Card 8.
	defb 0ffh                       ; end
; B3C8h. The name of a thing.
pickup_name_card9:
	text "カード 9" ; Card 9.
	defb 0ffh                       ; end
; B3CEh. The name of a thing.
pickup_name_spray:
	text "スプレー" ; Spray.
	defb 0ffh                       ; end
; B3D3h. The name of a thing.
pickup_name_cartridge:
	text "カートリッジ" ; Cartridge.
	defb 0ffh                       ; end
; B3DAh. The name of a thing.
pickup_name_ration1:
	text "B1 レーション" ; B1 ration.
	defb 0ffh                       ; end
; B3E3h. The name of a thing.
pickup_name_ration2:
	text "B2 レーション" ; B2 ration.
	defb 0ffh                       ; end
; B3ECh. The name of a thing.
pickup_name_ration3:
	text "B3 レーション" ; B3 ration.
	defb 0ffh                       ; end
; B3F5h. The name of a thing.
pickup_name_ammo:
	text "ダンヤク" ; Ammunition.
	defb 0ffh                       ; end
; B3FAh. 21 words: the names of the speakers. blit_speaker draws one by A.
speaker_names:
	defw speaker_name_snake         ; 00h
	defw speaker_name_campbell      ; 01h
	defw speaker_name_holly         ; 02h
	defw speaker_name_miller        ; 03h
	defw speaker_name_norden        ; 04h
	defw speaker_name_kessler       ; 05h
	defw speaker_name_natasha       ; 06h
	defw speaker_name_marv          ; 07h
	defw speaker_name_petro         ; 08h
	defw speaker_name_grey_fox      ; 09h
	defw speaker_name_big_boss      ; 0Ah
	defw speaker_name_black_color   ; 0Bh
	defw speaker_name_cop           ; 0Ch
	defw speaker_name_running_man   ; 0Dh
	defw speaker_name_red_blaster   ; 0Eh
	defw speaker_name_ultrabox      ; 0Fh
	defw speaker_name_predator      ; 10h
	defw speaker_name_pilot         ; 11h
	defw speaker_name_child         ; 12h
	defw speaker_name_soldier       ; 13h
	defw speaker_name_none                     ; 14h
; B424h. The name of a speaker.
speaker_name_snake:
	text "SNAKE"
; The end of the name before it, for speaker_nameless.
speaker_name_none:
	defb 0ffh                       ; end
; B42Ah. The name of a speaker.
speaker_name_campbell:
	text "キャンベル" ; Campbell.
	defb 0ffh                       ; end
; B430h. The name of a speaker.
speaker_name_holly:
	text "ホーリー" ; Holly.
	defb 0ffh                       ; end
; B435h. The name of a speaker.
speaker_name_miller:
	text "マスター" ; Master.
	defb 0ffh                       ; end
; B43Ah. The name of a speaker.
speaker_name_norden:
	text "ノルデン" ; Norden.
	defb 0ffh                       ; end
; B43Fh. The name of a speaker.
speaker_name_kessler:
	text "ケスラー" ; Kessler.
	defb 0ffh                       ; end
; B444h. The name of a speaker.
speaker_name_natasha:
	text "ナターシャ" ; Natasha.
	defb 0ffh                       ; end
; B44Ah. The name of a speaker.
speaker_name_marv:
	text "マルフ" ; Marv.
	defb 0ffh                       ; end
; B44Eh. The name of a speaker.
speaker_name_petro:
	text "ペトロ" ; Petro.
	defb 0ffh                       ; end
; B452h. The name of a speaker.
speaker_name_grey_fox:
	text "FOX"
	defb 0ffh                       ; end
; B456h. The name of a speaker.
speaker_name_big_boss:
	text "BOSS"
	defb 0ffh                       ; end
; B45Bh. The name of a speaker.
speaker_name_black_color:
	text "BLACK"
	defb 0ffh                       ; end
; B461h. The name of a speaker.
speaker_name_cop:
	text "COP"
	defb 0ffh                       ; end
; B465h. The name of a speaker.
speaker_name_running_man:
	text "ランニング" ; Running.
	defb 0ffh                       ; end
; B46Bh. The name of a speaker.
speaker_name_red_blaster:
	text "RED"
	defb 0ffh                       ; end
; B46Fh. The name of a speaker.
speaker_name_ultrabox:
	text "BOX"
	defb 0ffh                       ; end
; B473h. The name of a speaker.
speaker_name_predator:
	text "プレデター" ; Predator.
	defb 0ffh                       ; end
; B479h. The name of a speaker.
speaker_name_pilot:
	text "パイロット" ; Pilot.
	defb 0ffh                       ; end
; B47Fh. The name of a speaker.
speaker_name_child:
	text "こども" ; Child.
	defb 0ffh                       ; end
; B483h. The name of a speaker.
speaker_name_soldier:
	text "へいし" ; Soldier.
	defb 0ffh                       ; end
; B487h. The 13h texts of the last talk, by epilogue_text_id.
epilogue_texts:
	defw text_epilogue_00
	defw text_epilogue_01
	defw text_epilogue_02
	defw text_epilogue_03
	defw text_epilogue_04
	defw text_epilogue_05
	defw text_epilogue_06
	defw text_epilogue_07
	defw text_epilogue_08
	defw text_epilogue_09
	defw text_epilogue_0a
	defw text_epilogue_0b
	defw text_epilogue_0c
	defw text_epilogue_0d
	defw text_epilogue_0e
	defw text_epilogue_0f
	defw text_epilogue_10
	defw text_epilogue_11
	defw text_epilogue_12
; B4ADh. The title of the weapon menu, and OPTION.
weapon_menu_title:
	defb 030h,008h
	text "WEAPON SELECT"
	defb 0feh                       ; row at the next X, Y
	defb 088h,060h
	text "OPTION"
	defb 0ffh                       ; end
; B4C6h. The title of the equipment menu.
equip_menu_title:
	defb 020h,008h
	text "EQUIPMENT SELECT"
	defb 0ffh                       ; end
; B4D9h. 14 words, one caption per equipped_weapon. Names are in weapon.inc.
weapon_captions:
	defw caption_none                   ; weapon_none
	defw caption_handgun                   ; weapon_handgun
	defw caption_smg                   ; weapon_smg
	defw caption_grenade                   ; weapon_grenade
	defw caption_none                   ; weapon_empty4
	defw caption_stinger                   ; weapon_stinger
	defw caption_remote                   ; weapon_remote
	defw caption_plastic                   ; weapon_plastic
	defw caption_mine                   ; weapon_mine
	defw caption_camo                   ; weapon_camo
	defw caption_gas                   ; weapon_gas
	defw caption_mouse                   ; weapon_mouse
	defw caption_lighter                   ; weapon_lighter
	defw caption_none                   ; weapon_empty13
; B4F5h. A caption.
caption_none:
	text "なにもない ！！" ; Nothing here!!
	defb 0ffh                       ; end
; B4FEh. 36 words, one caption per equipped_item. Names are in equip.inc.
equip_captions:
	defw caption_none                   ; equip_none
	defw caption_cigarettes                   ; equip_cigarettes
	defw caption_binoculars                   ; equip_binoculars
	defw caption_night                   ; equip_night
	defw caption_mask                   ; equip_mask
	defw caption_armor                   ; equip_armor
	defw caption_none                   ; equip_empty6
	defw caption_oxygen                   ; equip_oxygen
	defw caption_detector                   ; equip_detector
	defw caption_glider                   ; equip_glider
	defw caption_box                   ; equip_box
	defw caption_bucket                   ; equip_bucket
	defw caption_medicine                   ; equip_medicine
	defw caption_tape                   ; equip_tape
	defw caption_egg                   ; equip_snake_egg
	defw caption_egg                   ; equip_owl_egg
	defw caption_brooch                   ; equip_brooch
	defw caption_red                   ; equip_red
	defw caption_blue                   ; equip_blue
	defw caption_green                   ; equip_green
	defw caption_card                   ; equip_card1
	defw caption_card                   ; equip_card2
	defw caption_card                   ; equip_card3
	defw caption_card                   ; equip_card4
	defw caption_card                   ; equip_card5
	defw caption_card                   ; equip_card6
	defw caption_card                   ; equip_card7
	defw caption_card                   ; equip_card8
	defw caption_card                   ; equip_card9
	defw caption_spray                   ; equip_spray
	defw caption_none                   ; equip_empty30
	defw caption_cartridge                   ; equip_cartridge
	defw caption_ration1                   ; equip_ration1
	defw caption_ration2                   ; equip_ration2
	defw caption_ration3                   ; equip_ration3
	defw caption_none                   ; equip_empty35
; B546h. A caption.
caption_handgun:
	text "ハンドガン  （ベレッタM92F）" ; Handgun (Beretta M92F).
	defb 0feh                       ; next row
	text "アメリカ軍用セイシキピストルとしてサイヨウ" ; Adopted as the official pistol of the US military.
	defb 0feh                       ; next row
	text "されているセミオートマチックピストル・サイ" ; A semi-automatic pistol. A silencer can be fitted,
	defb 0feh                       ; next row
	text "レンサーソウチャクカ・タマホキュウカ・" ; and it can be reloaded.
	defb 0ffh                       ; end
; B59Ah. A caption.
caption_smg:
	text "サブマシンガン （イングラムM11）" ; Submachine gun (Ingram M11).
	defb 0feh                       ; next row
	text "アメリカのコガタケイリョウSMG・ショット" ; A small, light American SMG. Hold the shot
	defb 0feh                       ; next row
	text "キーをおしつづけるとフルオートになる・サイ" ; key and it fires full auto. A silencer
	defb 0feh                       ; next row
	text "レンサーソウチャクカ・タマホキュウカ・" ; can be fitted, and it can be reloaded.
	defb 0ffh                       ; end
; B5EDh. A caption.
caption_grenade:
	text "グレネード  （M68）" ; Grenade (M68).
	defb 0feh                       ; next row
	text "アメリカセイ、チャクハツシンカンシキハヘン" ; American-made impact-fuse fragmentation
	defb 0feh                       ; next row
	text "シュリュウダン・ジメンにトウタツするとバク" ; grenade. It explodes when it hits the ground.
	defb 0feh                       ; next row
	text "ハツする・ラッカチテンはターゲット上・" ; The landing point is on the target.
	defb 0ffh                       ; end
; B63Bh. A caption.
caption_stinger:
	text "タイクウミサイル （スティンガー）" ; Anti-air missile (Stinger).
	defb 0feh                       ; next row
	text "ケイタイシキ、タイクウミサイル・レーダー内" ; A portable anti-air missile. Move the reticle
	defb 0feh                       ; next row
	text "のショウジュンをカーソルイドウさせ、ショッ" ; inside the radar with the cursor, and fire
	defb 0feh                       ; next row
	text "トキーでハッシャする・レーダー内カノウ・" ; with the shot key. Usable inside the radar.
	defb 0ffh                       ; end
; B690h. A caption.
caption_remote:
	text "リモコンミサイル （M47ドラゴン）" ; Remote missile (M47 Dragon).
	defb 0feh                       ; next row
	text "シュ動モクシセン司令ホウシキによりハッシャ" ; A manually sighted command system. After launch,
	defb 0feh                       ; next row
	text "ゴのミサイルとモクヒョウをモクシによるカー" ; you can correct the missile's course toward the target
	defb 0feh                       ; next row
	text "ソルソウサでホウコウをシュウセイできる・" ; by sight, with the cursor.
	defb 0ffh                       ; end
; B6E7h. A caption.
caption_plastic:
	text "プラスチック。バクダン" ; Plastic explosive.
	defb 0feh                       ; next row
	text "ヘンケイカノウなケイ" ; A light, high-performance explosive
	defb 0feh                       ; next row
	text "リョウコウセイノウバ" ; that can be
	defb 0feh                       ; next row
	text "クヤク・" ; shaped.
	defb 0ffh                       ; end
; B70Eh. A caption.
caption_mine:
	text "ジライ  （M 78）" ; Mine (M78).
	defb 0feh                       ; next row
	text "ショットキーでセット、ホフクで真上を通ると" ; Set it with the shot key. Crawl over it
	defb 0feh                       ; next row
	text "カイシュウ・タンチキがあればレーダー上にう" ; to recover it. With a detector it shows
	defb 0feh                       ; next row
	text "つる・レーダー内にサイダイ16コセットカ・" ; on the radar. Up to 16 can be set inside the radar.
	defb 0ffh                       ; end
; B761h. A caption.
caption_gas:
	text "ムリョク化ガス （ABC M25A2）" ; Incapacitating gas (ABC M25A2).
	defb 0feh                       ; next row
	text "ボウドウチンアツ用シュリュウダン・バクハツ" ; A riot-suppression grenade. When it bursts
	defb 0feh                       ; next row
	text "するとCN1ガスをかざ下にフンシュツする・" ; it sprays CN1 gas downwind.
	defb 0feh                       ; next row
	text "かざ上でのシヨウはキケン・" ; Using it upwind is dangerous.
	defb 0ffh                       ; end
; B7B3h. A caption.
caption_mouse:
	text "マウス  （ジェリー2）" ; Mouse (Jerry 2).
	defb 0feh                       ; next row
	text "シカケやセンサーを発見するのにつかうダミー" ; A dummy robot for finding traps and sensors.
	defb 0feh                       ; next row
	text "ロボット・物音モードのカイジョにもつかえる" ; It can also clear the noise-alert mode.
	defb 0feh                       ; next row
	text "・ショットキーでプレイヤーの前方へはしる・" ; The shot key sends it running ahead of the player.
	defb 0ffh                       ; end
; B808h. A caption.
caption_camo:
	text "カモフラージュ。マット （ファントム07）" ; Camouflage mat (Phantom 07).
	defb 0feh                       ; next row
	text "あらゆるVRAMにタイオウできるカモフラー" ; A camouflage mat that works on any VRAM.
	defb 0feh                       ; next row
	text "ジュ。マット・ショットキーでセット、真上を" ; Set it with the shot key. Pass over it
	defb 0feh                       ; next row
	text "通るとカイシュウ・下に潜れば見えなくなる・" ; to recover it. Hide under it and you vanish.
	defb 0ffh                       ; end
; B866h. A caption.
caption_lighter:
	text "ライター  （JR TOKAI）・" ; Lighter (JR Tokai).
	defb 0feh                       ; next row
	text "どこにでもうっている100エンライター・" ; A 100-yen lighter sold everywhere.
	defb 0feh                       ; next row
	text "シヨウホウホウはフメイ・" ; How to use it is unknown.
	defb 0ffh                       ; end
; B89Ah. A caption.
caption_cigarettes:
	text "タバコ  （ラッキー。ストライカー）" ; Cigarettes (Lucky Striker).
	defb 0feh                       ; next row
	text "ゼンカイにひきつづき、SNAKEアイヨウの" ; As before, Snake's favorite
	defb 0feh                       ; next row
	text "タバコ・コドクな戦場にはイキヌキもヒツヨウ" ; cigarettes. A lonely battlefield needs a breather.
	defb 0feh                       ; next row
	text "・しかし。。。真のシヨウホウホウはフメイ・" ; But... their true use is unknown.
	defb 0ffh                       ; end
; B8F2h. A caption.
caption_armor:
	text "ボディ。アーマー  （S。P。S）" ; Body armor (S.P.S.).
	defb 0feh                       ; next row
	text "テキからのダメージがハンゲンするボウダンチ" ; A bulletproof vest that halves damage from the enemy.
	defb 0feh                       ; next row
	text "ョッキ・サイレント。パートナー。スペシャル" ; Called Silent Partner Special,
	defb 0feh                       ; next row
	text "といわれ、ジュウダンにのみユウコウ・" ; and effective only against gunfire.
	defb 0ffh                       ; end
; B943h. A caption.
caption_mask:
	text "ガスマスク（ライアット。フェイス。マスク）" ; Gas mask (riot face mask).
	defb 0feh                       ; next row
	text "これをソウビするとドクガス。エリアでO2ゲ" ; Equip it and in a poison-gas area the O2
	defb 0feh                       ; next row
	text "ージが2バイになり、へり方もおそくなりタイ" ; gauge doubles, it drops more slowly, and
	defb 0feh                       ; next row
	text "キュウ時間がのびる・ムリョク化ガスにもカ・" ; you last longer. It also works on incapacitating gas.
	defb 0ffh                       ; end
; B99Fh. A caption.
caption_detector:
	text "ジライタンチキ" ; Mine detector.
	defb 0feh                       ; next row
	text "これをソウビするとジライがレーダー上にしろ" ; Equip it and mines appear on the radar
	defb 0feh                       ; next row
	text "いコウテンとなってうつる・プレイヤーのしか" ; as white dots. Mines the player set
	defb 0feh                       ; next row
	text "けたジライもドウヨウにハンノウする・" ; respond the same way.
	defb 0ffh                       ; end
; B9E7h. A caption.
caption_oxygen:
	text "サンソボンベ" ; Oxygen tank.
	defb 0feh                       ; next row
	text "これをソウビすると水中でのO2ゲージが2バ" ; Equip it and underwater the O2 gauge
	defb 0feh                       ; next row
	text "イになり、へり方もおそくなり潜水時間がなが" ; doubles, drops more slowly, and you can
	defb 0feh                       ; next row
	text "くなる・水上に上がればマンタンにもどる・" ; stay under longer. Surface and it refills.
	defb 0ffh                       ; end
; BA39h. A caption.
caption_binoculars:
	text "ソウガンキョウ （ニコス F500）" ; Binoculars (Nikos F500).
	defb 0feh                       ; next row
	text "これをつかうとプレイヤーを中心に上下左右の" ; Use them to see the screens above, below,
	defb 0feh                       ; next row
	text "ガメンを見ることができる・" ; left and right of the player.
	defb 0ffh                       ; end
; BA77h. A caption.
caption_box:
	text "ダンボール" ; Cardboard box.
	defb 0feh                       ; next row
	text "タッキュウビンのどこにでもあるようなダンボ" ; An ordinary cardboard box, the kind
	defb 0feh                       ; next row
	text "ールのハコ・ザンジバーランドいきのデンピョ" ; any courier has. A waybill for Zanzibar Land
	defb 0feh                       ; next row
	text "ウがはられている・シヨウホウホウはフメイ・" ; is stuck on it. How to use it is unknown.
	defb 0ffh                       ; end
; BABFh. A caption.
caption_bucket:
	text "バケツ" ; Bucket.
	defb 0feh                       ; next row
	text "トイレそうじ用のカネセイのゴミバケツ・かな" ; A metal trash bucket for cleaning toilets.
	defb 0feh                       ; next row
	text "りじょうぶなシロモノだ・" ; A fairly sturdy piece of goods.
	defb 0feh                       ; next row
	text "シヨウホウホウはフメイ・" ; How to use it is unknown.
	defb 0ffh                       ; end
; BAF4h. A caption.
caption_glider:
	text "ハングライダー" ; Hang glider.
	defb 0feh                       ; next row
	text "戦場でのリヨウカチはなし・シヨウホウホウは" ; No use on a battlefield. How to use it
	defb 0feh                       ; next row
	text "フメイ・" ; is unknown.
	defb 0ffh                       ; end
; BB19h. A caption.
caption_night:
	text "ナイトビュア" ; Night vision.
	defb 0feh                       ; next row
	text "クラヤミでも真ヒルのように見えるアンシゴー" ; Goggles that let you see in the dark
	defb 0feh                       ; next row
	text "グル・これをソウビすればいかなるクラヤミで" ; as if it were noon. Equip them and you can see
	defb 0feh                       ; next row
	text "も見えるようになる・" ; in any darkness.
	defb 0ffh                       ; end
; BB5Ah. A caption.
caption_egg:
	text "タマゴ" ; Egg.
	defb 0feh                       ; next row
	text "バイオラボにあったタマゴ・たべられそうには" ; An egg from the bio lab. It doesn't look
	defb 0feh                       ; next row
	text "ない・シヨウホウホウはフメイ・" ; edible. How to use it is unknown.
	defb 0ffh                       ; end
; BB84h. A caption.
caption_tape:
	text "カセットテープ" ; Cassette tape.
	defb 0feh                       ; next row
	text "ナターシャのロッカーにあったカセットテープ" ; A cassette from Natasha's locker.
	defb 0feh                       ; next row
	text "・ザンジバーランドのコッカがロクオンされて" ; Zanzibar Land's national anthem
	defb 0feh                       ; next row
	text "いる・" ; is recorded on it.
	defb 0ffh                       ; end
; BBBCh. A caption.
caption_cartridge:
	text "カートリッジ" ; Cartridge.
	defb 0feh                       ; next row
	text "マルフののこしたゲームカートリッジ・この中" ; The game cartridge Marv left behind. The OILIX
	defb 0feh                       ; next row
	text "にOILIXのマイクロフィルムがかくされて" ; microfilm is hidden
	defb 0feh                       ; next row
	text "いる・" ; inside it.
	defb 0ffh                       ; end
; BBF4h. A caption.
caption_medicine:
	text "カゼグスリ （PLカル ホワイト）" ; Cold medicine (PL Cal White).
	defb 0feh                       ; next row
	text "エン化リゾチームハイゴウのビエン用カゼグス" ; A rhinitis cold medicine compounded with lysozyme chloride.
	defb 0feh                       ; next row
	text "リ・くしゃみ、はな水、はなづまり、なみだ目" ; For sneezing, a runny nose, congestion, and watery eyes.
	defb 0feh                       ; next row
	text "にきく・15サイ以上、1かい、1カプセル・" ; Ages 15 and up, one capsule at a time.
	defb 0ffh                       ; end
; BC4Eh. A caption.
caption_brooch:
	text "ブローチ" ; Brooch.
	defb 0feh                       ; next row
	text "ナターシャがくれたブローチ・ザンジバーラン" ; The brooch Natasha gave you. Zanzibar Land's
	defb 0feh                       ; next row
	text "ドのマークがモチーフされている・シヨウホウ" ; emblem is its motif. How to use it
	defb 0feh                       ; next row
	text "ホウはフメイ・ナターシャのにおいがする・" ; is unknown. It smells of Natasha.
	defb 0ffh                       ; end
; BC94h. A caption.
caption_spray:
	text "スプレー  （ミセス。スプレー）" ; Hairspray (Mrs. Spray).
	defb 0feh                       ; next row
	text "ジメチエーテル、LPガスをつかったキョウネ" ; A flammable hairspray using dimethyl ether
	defb 0feh                       ; next row
	text "ンセイのラッカー用スプレー・カキゲンキンと" ; and LP gas. It says keep away from flames.
	defb 0feh                       ; next row
	text "かかれている・イロはメタリックグレイだ・" ; The color is metallic gray.
	defb 0ffh                       ; end
; BCE7h. A caption.
caption_card:
	text "カード" ; Card.
	defb 0feh                       ; next row
	text "ザンジバーランドでシヨウされているICカー" ; The IC card used
	defb 0feh                       ; next row
	text "ド・" ; in Zanzibar Land.
	defb 0ffh                       ; end
; BD04h. A caption.
caption_red:
	text "レッド。カード" ; Red card.
	defb 0feh                       ; next row
	text "カード1から3をダイヨウするマスター。カー" ; A master card that stands in
	defb 0feh                       ; next row
	text "ド・" ; for cards 1 through 3.
	defb 0ffh                       ; end
; BD25h. A caption.
caption_blue:
	text "ブルー。カード" ; Blue card.
	defb 0feh                       ; next row
	text "カード4から6をダイヨウするマスター。カー" ; A master card that stands in
	defb 0feh                       ; next row
	text "ド・" ; for cards 4 through 6.
	defb 0ffh                       ; end
; BD46h. A caption.
caption_green:
	text "グリーン。カード" ; Green card.
	defb 0feh                       ; next row
	text "カード7から9をダイヨウするマスター。カー" ; A master card that stands in
	defb 0feh                       ; next row
	text "ド・" ; for cards 7 through 9.
	defb 0ffh                       ; end
; BD68h. A caption.
caption_ration1:
	text "Cレーション  （B1ユニット）" ; C ration (B1 unit).
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる" ; The shot key restores stamina. Contains
	defb 0feh                       ; next row
	text "ギュウニク、ブタニク、ハムエッグ、ツナフィ" ; beef, pork, ham and eggs, tuna
	defb 0feh                       ; next row
	text "ッシュ、チョコレート、クラッカーをふくむ・" ; fish, chocolate, and crackers.
	defb 0ffh                       ; end
; BDBBh. A caption.
caption_ration2:
	text "Cレーション  （B2ユニット）" ; C ration (B2 unit).
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる" ; The shot key restores stamina. Contains
	defb 0feh                       ; next row
	text "マメとミートボールのトマトニ、マメとフラン" ; beans and meatballs in tomato, beans and
	defb 0feh                       ; next row
	text "クフルト、ギュウニクのポテトニをふくむ・" ; frankfurter, and beef and potatoes.
	defb 0ffh                       ; end
; BE0Dh. A caption.
caption_ration3:
	text "Cレーション  （B3ユニット）" ; C ration (B3 unit).
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる" ; The shot key restores stamina. Contains
	defb 0feh                       ; next row
	text "スライスハム、ニワトリとシチメンチョウ、ス" ; sliced ham, chicken and turkey,
	defb 0feh                       ; next row
	text "パゲッティ、チーズ、コーヒーをふくむ・" ; spaghetti, cheese, and coffee.
	defb 0ffh                       ; end
; BE5Eh. One FFh that nothing points at.
unrefd_be5e:
	defb end_delay
; BE5Fh. The same bytes as credit_shuko_iwamoto in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_shuko_iwamoto:
	defb 01dh,01eh,00eh,00fh,00fh,019h,012h,013h,018h,019h,090h,00bh,00bh,084h,023h,024h
	defb 08ah,001h,002h,014h,015h,08ah,018h,019h,01fh,020h,018h,019h,0ffh
; BE7Ch. The same bytes as credit_yoshihiko_ohta in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_yoshihiko_ohta:
	defb 025h,020h,018h,019h,01dh,01eh,00eh,00fh,00bh,00bh,084h,00eh,00fh,00bh,00bh,084h
	defb 012h,013h,018h,019h,090h,018h,019h,00eh,00fh,01fh,020h,001h,002h,0ffh
; BE9Ah. The same bytes as credit_tomohiro_nishio in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_tomohiro_nishio:
	defb 01fh,020h,018h,019h,014h,015h,08ah,018h,019h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,016h,017h,00bh,00bh,084h,01dh,01eh,00eh,00fh,00bh,00bh,084h,018h
	defb 019h,0ffh
; BEBCh. The same bytes as credit_tae_yabu in bank 35h, which the credits read. Nothing
; reads this copy.
unrefd_credit_tae_yabu:
	defb 01fh,020h,001h,002h,009h,00ah,090h,025h,020h,001h,002h,003h,004h,00fh,019h,0ffh
; BECCh. The same bytes as credit_kazuhiko_uehara in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_kazuhiko_uehara:
	defb 012h,013h,001h,002h,03fh,040h,00fh,019h,00eh,00fh,00bh,00bh,084h,012h,013h,018h
	defb 019h,090h,00fh,019h,009h,00ah,00eh,00fh,001h,002h,01ah,01ch,001h,002h,0ffh
; BEEBh. The same bytes as credit_masahiro_ikariko in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_masahiro_ikariko:
	defb 014h,015h,08ah,001h,002h,01dh,01eh,001h,002h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,00bh,00bh,084h,012h,013h,001h,002h,01ah,01ch,00bh,00bh,084h,012h
	defb 013h,018h,019h,0ffh
; BF0Fh. The same bytes as credit_sound_effect in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_sound_effect:
	defb 035h,004h,032h,004h,037h,004h,031h,006h,029h,008h,02ah,004h,02bh,004h,02bh,004h
	defb 02ah,004h,028h,004h,036h,0ffh
; BF25h. The same bytes as credit_scenario in bank 35h, which the credits read. Nothing
; reads this copy.
unrefd_credit_scenario:
	defb 035h,004h,028h,004h,02ah,004h,031h,006h,026h,004h,034h,004h,02eh,002h,032h,0ffh
; BF35h. The same bytes as credit_game_programming in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_game_programming:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF53h. The same bytes as credit_demo_programming in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_demo_programming:
	defb 029h,004h,02ah,004h,030h,006h,032h,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF71h. The same bytes as credit_music_compose in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_music_compose:
	defb 030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h,028h,004h,032h,004h,030h,006h
	defb 033h,004h,032h,004h,035h,004h,02ah,0ffh
; BF89h. The same bytes as credit_character_design in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_character_design:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFA7h. The same bytes as credit_character_support in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_character_support:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,035h,004h,037h,004h,033h,004h,033h,004h,032h,004h,034h,004h,036h,0ffh
; BFC7h. The same bytes as credit_game_design in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_game_design:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,029h,004h,02ah,004h,035h,004h,02eh,002h
	defb 02ch,004h,031h,0ffh
; BFDBh. The same bytes as credit_mechanical_design in bank 35h, which the credits read.
; Nothing reads this copy.
unrefd_credit_mechanical_design:
	defb 030h,006h,02ah,004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h
	defb 026h,004h,02fh,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFFBh. 5 bytes of FFh padding.
	defs 5,0ffh
