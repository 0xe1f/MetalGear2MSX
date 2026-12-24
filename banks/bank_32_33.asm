; Pair 32/33 at 8000h / A000h. page_pair_32 maps it (fixed addresses read from banks 1-3 and bank 09).
; The pair is a text database: six table slots at 8000h, 27 arrays of text words, and the texts they point at. The tail from BE5Fh is the same glyph-list data that bank 35h carries.
; Box texts use the text grammar documented in bank_30_31.asm. Other classes in this pair:
; word_XXXX  dictionary strings (table_b3fa), FFh-ended tile strings drawn by blit_speaker for the macro codes of the text engine.
; str_XXXX   list_blit strings: tile ids, FEh new row, F8h escape, FFh end.
; lmmm_XXXX  list_lmmm lists: X, Y, tile ids, FEh then a new X, Y, FFh end.

; 8000h. Six words read by fixed address from banks 1-3: 8000h a table list_kind2 indexes by D, 8002h a table touch_text_open indexes by guard.route, 8004h a table blit_speaker indexes by A, 8006h and 8008h two texts (pickup_text_draw, pickup_text_useless), 800Ah a table pickup_text_draw and caption_draw index by A.
slots_8000:
	defw table_877c
	defw table_81e1
	defw table_b3fa
	defw str_b1d9
	defw str_b1e4
	defw table_b24e
; 800Ch. 27 words, one array per slot. Bank 09 steps its scene_line counter through the array with scene_talk_run (3 bytes a record).
slots_800c:
	defw list_804c
	defw 08078h
	defw 080b6h
	defw 080b2h
	defw 0806bh
	defw 080bdh
	defw 080c1h
	defw 080e3h
	defw 080eah
	defw 080fbh
	defw 08102h
	defw 080f1h
	defw 08106h
	defw 0810ah
	defw 0812ch
	defw 08130h
	defw 08137h
	defw 0813eh
	defw 08176h
	defw 0817dh
	defw 08142h
	defw 08190h
	defw 08194h
	defw 081c2h
	defw 081cch
	defw 081d3h
	defw 081d7h
; 8042h. Five words. 8042h is the table epilogue_text_word indexes by ending_scroll; 8044h and 804Ah are the tile lists of the weapon and equipment menus, and 8046h and 8048h are tables of words.
slots_8042:
	defw epilogue_texts
	defw lmmm_b4ad
	defw table_b4d9
	defw table_b4fe
	defw lmmm_b4c6
; 804Ch. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line.
list_804c:
	defw text_a765
	defb 001h
	defw text_a77b
	defb 001h
	defw text_a787
	defb 001h
	defw text_a79f
	defb 001h
	defw text_a7b0
	defb 001h
	defw text_a7ce
	defb 001h
	defw text_a810
	defb 001h
	defw text_a82b
	defb 001h
	defw text_a847
	defb 001h
	defw text_a861
	defb 0ffh
; 806Ah. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_806b:
	defw text_a2ab
	defb 001h
	defw text_a2cd
	defb 001h
	defw text_a2d9
	defb 001h
	defw text_a2f0
	defb 0ffh
; 8077h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_8078:
	defw text_a307
	defb 001h
	defw text_a313
	defb 001h
	defw text_a32f
	defb 001h
	defw text_a37b
	defb 001h
	defw text_a386
	defb 001h
	defw text_a45f
	defb 001h
	defw text_a4a8
	defb 001h
	defw text_a4d6
	defb 001h
	defw text_a4df
	defb 001h
	defw text_a4f1
	defb 001h
	defw text_a506
	defb 001h
	defw text_a530
	defb 001h
	defw text_a539
	defb 001h
	defw text_a5ef
	defb 001h
	defw text_a5f8
	defb 001h
	defw text_a63f
	defb 001h
	defw text_a666
	defb 001h
	defw text_a6fb
	defb 001h
	defw text_a70c
	defb 0ffh
; 80B1h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_80b2:
	defw text_a73a
	defb 0ffh
; 80B5h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_80b6:
	defw text_a746
	defb 001h
	defw text_a753
	defb 0ffh
; 80BCh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_80bd:
	defw text_a878
	defb 0ffh
; 80C0h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_80c1:
	defw text_a881
	defb 001h
	defw text_a8a5
	defb 001h
	defw text_a8dd
	defb 001h
	defw text_a8f0
	defb 001h
	defw text_a913
	defb 001h
	defw text_a955
	defb 001h
	defw text_a962
	defb 001h
	defw text_a975
	defb 001h
	defw text_a989
	defb 001h
	defw text_a9a8
	defb 001h
	defw text_a9e8
	defb 0ffh
; 80E2h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_80e3:
	defw text_a9f9
	defb 001h
	defw text_aa62
	defb 0ffh
; 80E9h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_80ea:
	defw text_aa8d
	defb 020h
	defw text_aacf
	defb 0ffh
; 80F0h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 001h				; tag
list_80f1:
	defw text_9fa9
	defb 001h
	defw text_9fb2
	defb 001h
	defw text_9fc2
	defb 0ffh
; 80FAh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_80fb:
	defw text_9fea
	defb 001h
	defw text_9ffc
	defb 0ffh
; 8101h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_8102:
	defw text_a017
	defb 0ffh
; 8105h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_8106:
	defw text_a036
	defb 0ffh
; 8109h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_810a:
	defw text_a041
	defb 001h
	defw text_a04e
	defb 001h
	defw text_a059
	defb 001h
	defw text_a0b3
	defb 001h
	defw text_a111
	defb 001h
	defw text_a165
	defb 001h
	defw text_a17c
	defb 001h
	defw text_a1b0
	defb 001h
	defw text_a1ba
	defb 001h
	defw text_a1c6
	defb 0c0h
	defw text_a1d3
	defb 0ffh
; 812Bh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_812c:
	defw text_a1d3
	defb 0ffh
; 812Fh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_8130:
	defw text_a1dd
	defb 001h
	defw text_a1ec
	defb 0ffh
; 8136h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_8137:
	defw text_a20a
	defb 001h
	defw text_a21b
	defb 0ffh
; 813Dh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_813e:
	defw text_a295
	defb 0ffh
; 8141h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_8142:
	defw text_ac8d
	defb 001h
	defw text_ac9c
	defb 001h
	defw text_aca3
	defb 001h
	defw text_acab
	defb 001h
	defw text_acc0
	defb 001h
	defw text_accf
	defb 001h
	defw text_ace4
	defb 001h
	defw text_ad03
	defb 001h
	defw text_ad19
	defb 001h
	defw text_ad63
	defb 001h
	defw text_ad72
	defb 001h
	defw text_adb0
	defb 001h
	defw text_adbb
	defb 001h
	defw text_adf8
	defb 001h
	defw text_ae0c
	defb 001h
	defw text_ae6a
	defb 001h
	defw text_ae7d
	defb 0ffh
; 8175h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_8176:
	defw text_aea9
	defb 001h
	defw text_aecb
	defb 0ffh
; 817Ch. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_817d:
	defw text_aedf
	defb 001h
	defw text_aee7
	defb 001h
	defw text_aef0
	defb 001h
	defw text_af08
	defb 001h
	defw text_af23
	defb 001h
	defw text_af36
	defb 0ffh
; 818Fh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_8190:
	defw text_aae9
	defb 0ffh
; 8193h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_8194:
	defw text_ab02
	defb 001h
	defw text_ab0b
	defb 001h
	defw text_ab14
	defb 001h
	defw text_ab3a
	defb 001h
	defw text_ab56
	defb 001h
	defw text_ab5f
	defb 001h
	defw text_ab83
	defb 001h
	defw text_ab9d
	defb 001h
	defw text_abba
	defb 001h
	defw text_abcf
	defb 001h
	defw text_abe8
	defb 001h
	defw text_abf3
	defb 001h
	defw text_ac01
	defb 001h
	defw text_ac15
	defb 001h
	defw text_ac2f
	defb 0ffh
; 81C1h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_81c2:
	defw text_ac44
	defb 001h
	defw text_ac6a
	defb 001h
	defw text_ac7c
	defb 0ffh
; 81CBh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 002h				; tag
list_81cc:
	defw text_9cb9
	defb 060h
	defw text_9ccf
	defb 0ffh
; 81D2h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 060h				; tag
list_81d3:
	defw text_9cd9
	defb 0ffh
; 81D6h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). scene_talk_run indexes it by scene_line; the byte before it is a tag.
	defb 060h				; tag
list_81d7:
	defw text_9ceb
	defb 0c0h
	defw text_9cfd
	defb 0c0h
	defw text_9d17
	defb 0ffh
; 81E0h. One byte (C0h) in front of table_81e1, in the place of the tag byte of an array.
tag_81e0:
	defb 0c0h
; 81E1h. 35 words, each a text or script in this pair.
table_81e1:
	defw text_8264
	defw text_8227
	defw text_8247
	defw text_82e3
	defw text_82c0
	defw text_851b
	defw text_856a
	defw text_83bc
	defw text_846a
	defw text_846a
	defw text_8444
	defw text_869e
	defw 00000h
	defw 00000h
	defw 00000h
	defw text_871f
	defw text_85cb
	defw text_86e6
	defw text_86ba
	defw text_866f
	defw text_863c
	defw text_85e4
	defw text_86e6
	defw text_8620
	defw text_828a
	defw text_8580
	defw text_85cb
	defw text_84d2
	defw text_848f
	defw text_83bc
	defw text_8366
	defw text_8347
	defw text_83e7
	defw text_83bc
	defw text_8403
; 8227h. Box text.
text_8227:
	defb speaker_child
	text "スイコウの水はつめたいからながく" ; The reservoir water is cold, so if you stay
	defb newline
	text "入っているとカゼひくよ" ; in it too long you'll catch a cold.
	defb end_delay
; 8247h. Box text.
text_8247:
	defb speaker_child
	text "おにいちゃん、あのブロンドのおね" ; Hey mister, that blonde
	defb newline
	text "ぇちゃんとトモダチ？" ; lady, are you friends?
	defb end_delay
; 8264h. Box text.
text_8264:
	defb speaker_child
	text "このスイコウはジェット水リュウで" ; This reservoir connects by a jet stream
	defb newline
	text "むこうのビルとつながってるんだっ" ; to the building over there,
	defb newline
	text "て" ; they say.
	defb end_delay
; 828Ah. Box text.
text_828a:
	defb speaker_child
	text "かた目のおじちゃんにミドリのフク" ; The one-eyed man asked me to tell
	defb newline
	text "の人がきたらつたえてくれって・" ; whoever comes in green...
	defb wait_key
	text "おねえちゃんはここにはいない" ; ...that the young lady isn't
	defb newline
	text "って" ; here.
	defb end_delay
; 82C0h. Box text.
text_82c0:
	defb type_slow
	defb speaker_child
	text "スイコウの下にね。。。" ; Under the reservoir...
	defb newline
	text "ふるい地下水道があるんだってさ" ; there's an old underground waterway, they say.
	defb end_delay
; 82E3h. Box text.
text_82e3:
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
; 8331h. Box text that no traced table points at. It follows the text before it.
unrefd_8331:
	text "なんのことかわかる？" ; Do you know what that means?
	defb end_delay
; 833Ch. Box text that no traced table points at. It follows the text before it.
unrefd_833c:
	text "なんのことかわかる？" ; Do you know what that means?
	defb end_delay
; 8347h. Box text.
text_8347:
	defb speaker_child
	text "ここから、西北のところに動物のシ" ; Northwest of here there's a place
	defb newline
	text "イク所があるの" ; where they keep animals.
	defb end_delay
; 8366h. Box text.
text_8366:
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
; 83BCh. Box text.
text_83bc:
	defb speaker_child
	text "かた目のおじちゃんはボクらのおや" ; The one-eyed man is like a parent
	defb newline
	text "がわりさ・おじちゃんは大人がきら" ; to us. He hates
	defb newline
	text "いなんだ" ; grown-ups.
	defb end_delay
; 83E7h. Box text.
text_83e7:
	defb speaker_child
	text "夜、ふくろうがなくから。。。" ; At night the owl cries...
	defb newline
	text "こわくてねむれないの" ; I'm too scared to sleep.
	defb end_delay
; 8403h. Box text.
text_8403:
	defb speaker_child
	text "そこのベランダはパラシュートこう" ; That terrace was built for parachute
	defb newline
	text "か用につくられたんだよ・" ; drop training.
	defb wait_key
	text "でもハングライダーだったら。。。" ; But with a hang glider...
	defb newline
	text "もっととおくへいけるだろうなぁ" ; you could go much farther, I bet.
	defb end_delay
; 8444h. Box text.
text_8444:
	defb speaker_child
	text "この前までこの南にベランダがあっ" ; Until recently there was a terrace south
	defb newline
	text "たんだけど通路がうめられたんだ" ; of here, but the passage was filled in.
	defb end_delay
; 846Ah. Box text.
text_846a:
	defb speaker_child
	text "この南にミドリのパイナップルみ" ; South of here there used to be lots
	defb newline
	text "たいなものがいっぱいあったんだけ" ; of green things like pineapples,
	defb newline
	text "ど" ; there were.
	defb end_delay
; 848Fh. Box text.
text_848f:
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
; 84CBh. Box text that no traced table points at. It follows the text before it.
unrefd_84cb:
	text "いってるんだ" ; in it.
	defb end_delay
; 84D2h. Box text.
text_84d2:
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
; 851Bh. Box text.
text_851b:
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
; 856Ah. Box text.
text_856a:
	defb speaker_child
	text "ここからよくトラックがではいりし" ; Trucks come and go
	defb newline
	text "てるよ" ; from here a lot.
	defb end_delay
; 8580h. Box text.
text_8580:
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
; 85CBh. Box text.
text_85cb:
	defb type_fast
	defb speaker_child
	text "わたし、ジュウをもった人、" ; I hate people
	defb newline
	text "大きらい！！" ; who carry guns!!
	defb end_delay
; 85E4h. Box text.
text_85e4:
	defb speaker_child
	text "ヒミツをおしえてあげる？" ; Want me to tell you a secret?
	defb wait_key
	text "ナターシャねぇちゃんのね・" ; Natasha's
	defb newline
	text "ブローチね。。サウナやレイトウコ" ; brooch... put it in the sauna or the
	defb newline
	text "に入るとかたちがかわるのよ" ; freezer and its shape changes.
	defb end_delay
; 8620h. Box text.
text_8620:
	defb type_fast
	defb speaker_child
	text "あっ、みつかっちゃった！" ; Ah, you found me!
	defb newline
	text "。。。かくれんぼしてたの" ; ...We were playing hide and seek.
	defb end_delay
; 863Ch. Box text.
text_863c:
	defb speaker_child
	text "ナターシャねえちゃんのロッカーは" ; Natasha's locker is
	defb newline
	text "いちばん右上よ・サウナから上がっ" ; the top one on the far right. I saw it a lot
	defb newline
	text "てきた時によく見たわ" ; when I came up from the sauna.
	defb end_delay
; 866Fh. Box text.
text_866f:
	defb speaker_child
	text "ここにはトイレがひとつしかないの" ; There's only one toilet here.
	defb newline
	text "・このかいの南東にあるんだけど" ; It's in the southeast of this floor,
	defb newline
	text "。。。夜、こわくて" ; ...and at night I'm scared.
	defb end_delay
; 869Eh. Box text.
text_869e:
	defb speaker_child
	text "このオクにマネキンの兵タイさんが" ; Further in there are lots of
	defb newline
	text "いっぱいあるよ・" ; soldier mannequins.
	defb end_delay
; 86BAh. Box text.
text_86ba:
	defb speaker_child
	text "ここの大人たちはコッカがかかると" ; The grown-ups here stand at attention
	defb newline
	text "キリツしてしまうんだ・" ; when the national anthem plays.
	defb newline
	text "それがきまりなんだって" ; That's the rule, they say.
	defb end_delay
; 86E6h. Box text.
text_86e6:
	defb speaker_child
	text "カゼをひいた時はイム室にいってク" ; When you catch a cold, go to the medical room
	defb newline
	text "スリをもらえばいいんだ" ; and get medicine.
	defb end_delay
; 8706h. Box text that no traced table points at. It follows the text before it.
unrefd_8706:
	defb speaker_child
	text "夜でも見えるソウガンキョウってし" ; Have you heard of binoculars
	defb newline
	text "ってる？" ; you can see with even at night?
	defb end_delay
; 871Fh. Box text.
text_871f:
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
; 877Ch. 24 words, each a text or script in this pair.
table_877c:
	defw text_87ac
	defw text_8807
	defw text_887b
	defw text_8bda
	defw text_8c4e
	defw text_8c79
	defw text_8cbf
	defw text_92ff
	defw text_8de4
	defw text_9c93
	defw text_8d27
	defw text_8d64
	defw text_8d95
	defw text_979a
	defw text_9802
	defw text_9844
	defw text_990c
	defw text_92ae
	defw text_92bb
	defw text_9866
	defw text_8e35
	defw text_8e6d
	defw text_8fc4
	defw text_9182
; 87ACh. Box text.
text_87ac:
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
; 8807h. Box text.
text_8807:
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
; 887Bh. Box text.
text_887b:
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
; 8BDAh. Box text.
text_8bda:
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
; 8C4Eh. Box text.
text_8c4e:
	defb type_slow
	defb speaker_running_man
	text "。。。ハァ。。ハァ。。。どうだ？" ; ...Hah... hah... well?
	defb newline
	text "はやいだろう？" ; Fast, aren't I?
	defb newline
	text "そろそろホンバンといこうかっ！" ; Time for the real thing!
	defb end_delay
; 8C79h. Box text.
text_8c79:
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
; 8CBFh. Box text.
text_8cbf:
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
; 8D27h. Box text.
text_8d27:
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
; 8D64h. Box text.
text_8d64:
	defb speaker_red_blaster
	text "おれはRED BLASTER" ; I am Red Blaster.
	defb newline
	text "これで動けまい・おれのグレネード" ; You can't move now. I'll cook you
	defb newline
	text "でゆっくりリョウリしてやろう" ; slowly with my grenades.
	defb end_delay
; 8D95h. Box text.
text_8d95:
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
; 8DE4h. Box text.
text_8de4:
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
; 8E35h. Box text.
text_8e35:
	defb speaker_petro
	text "あっ！。。。SNAKE・" ; Ah! ...Snake.
	defb newline
	text "ておくれじゃ。。。たった今、イキ" ; Too late... he just now
	defb newline
	text "をひきとったよ・" ; breathed his last.
	defb wait_key
	text "シンゾウがもたんかったんじゃ" ; His heart couldn't take it.
	defb end_delay
; 8E6Dh. Box text.
text_8e6d:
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
; 8FC4h. Box text.
text_8fc4:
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
; 9182h. Box text.
text_9182:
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
; 92AEh. Box text.
text_92ae:
	defb speaker_nameless
	text "こっちだ、SNAKE！" ; This way, Snake!
	defb end_key
; 92BBh. Box text.
text_92bb:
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
; 92FFh. Box text.
text_92ff:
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
; 9770h. Box text that no traced table points at. It follows the text before it.
unrefd_9770:
	defb type_slow
	defb speaker_big_boss
	text "SNAKE！！"
	defb end_delay
; 977Ah. Box text that no traced table points at. It follows the text before it.
unrefd_977a:
	defb type_slow
	defb speaker_big_boss
	text "まだだ。。。まだまだ。。。" ; Not yet... not yet...
	defb end_delay
; 978Ah. Box text that no traced table points at. It follows the text before it.
unrefd_978a:
	defb type_slow
	defb speaker_big_boss
	text "SNAKE。。。まだだ。。" ; Snake... not yet...
	defb end_delay
; 979Ah. Box text.
text_979a:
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
; 9802h. Box text.
text_9802:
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
; 9844h. Box text.
text_9844:
	defb type_slow
	defb speaker_snake
	text "ここは？" ; Where is this?
	defb wait_type
	defb speaker_grey_fox
	text "ケッチャクをつけるにはサイコウの" ; The finest ring
	defb newline
	text "リングじゃないか" ; for settling it, wouldn't you say?
	defb end_delay
; 9866h. Box text.
text_9866:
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
; 990Ch. Box text.
text_990c:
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
; 9C93h. Box text.
text_9c93:
	defb type_fast
	defb speaker_grey_fox
	text "SNAKE！" ; Snake!
	defb newline
	text "カートリッジはもらっていくぞ、" ; I'm taking the cartridge.
	defb newline
	text "。。。やけ死ぬがいい！" ; ...Burn to death!
	defb end_delay
; 9CB9h. Box text.
text_9cb9:
	defb speaker_snake
	text "し、しまった！！" ; D-damn!!
	defb newline
	text "。。。タマがきれたっ！" ; ...I'm out of ammo!
	defb end_delay
; 9CCFh. Box text.
text_9ccf:
	defb type_fast
	defb speaker_holly
	text "SNAKE？！"
	defb end_delay
; 9CD9h. Box text.
text_9cd9:
	defb type_fast
	defb speaker_holly
	text "ヘリだわっ。。たすかったのよ！" ; A helicopter... we're saved!
	defb end_delay
; 9CEBh. Box text.
text_9ceb:
	defb type_slow
	defb speaker_snake
	text "クリスマスに間に合うかな？" ; Will we make it for Christmas?
	defb end_delay
; 9CFDh. Box text.
text_9cfd:
	defb type_slow
	defb speaker_holly
	text "まだユウショクには間に合うわ・" ; We'll still make it for dinner,
	defb newline
	text "SNAKE" ; Snake.
	defb end_delay
; 9D17h. Box text.
text_9d17:
	defb type_slow
	defb speaker_snake
	text "いこうか。。。" ; Shall we go...
	defb newline
	text "キリストはにげないさ" ; Christ isn't going anywhere.
	defb end_delay
; 9D2Ch. Box text.
text_9d2c:
	defb speaker_campbell
	text "ごくろうだったな、SNAKE。。。" ; Well done, Snake...
	defb newline
	text "どうだ？" ; How about it?
	defb newline
	text "もういちど。。ブタイへもどらないか？" ; Won't you come back to the unit, one more time?
	defb end_delay
; 9D57h. Box text.
text_9d57:
	defb type_slow
	defb speaker_snake
	text "。。。アクムははれた・オレはジユウだ" ; ...The nightmare has lifted. I am free.
	defb end_delay
; 9D6Ch. Box text.
text_9d6c:
	defb speaker_campbell
	text "そうか。。。ザンネンだ・" ; I see... a pity.
	defb newline
	text "ところであのカートリッジだが。。。本当にマ" ; By the way, that cartridge... is it really
	defb newline
	text "ルフ博士ののこしたものなのか？？" ; what Dr. Marv left behind??
	defb end_delay
; 9DA5h. Box text.
text_9da5:
	defb speaker_holly
	text "カートリッジをあけてみたら？" ; Why not open the cartridge?
	defb end_delay
; 9DB5h. Box text.
text_9db5:
	defb speaker_snake
	text "そのヒツヨウはない・オレがもちかえったのは" ; No need. What I brought back
	defb newline
	text "まちがいなくマルフ博士ののこしたカートリッ" ; is without a doubt the cartridge
	defb newline
	text "ジだ・" ; Dr. Marv left.
	defb newline
	text "そのままMSXにさしこんでみろ" ; Put it in the MSX as it is.
	defb end_delay
; 9DF8h. Box text.
text_9df8:
	defb speaker_campbell
	text "わかった。。。よしっ" ; All right... here goes.
	defb end_delay
; 9E04h. Box text.
text_9e04:
	defb type_slow
	defb speaker_holly
	text "。。。なに？。。。なにもかわらないわ" ; ...What? ...Nothing's changed.
	defb end_delay
; 9E19h. Box text.
text_9e19:
	defb speaker_campbell
	text "こ、これは。。。" ; Th-this is...
	defb newline
	text "そうか、SNAKEの言う通りだっ！" ; I see, Snake was right!
	defb newline
	text "これはまぎれもなくマルフ博士ののこしたカー" ; This is unmistakably the cartridge
	defb newline
	text "トリッジ" ; Dr. Marv left behind.
	defb end_delay
; 9E54h. Box text.
text_9e54:
	defb speaker_holly
	text "なんの事？。。わたしにはなにも見えないわ" ; What do you mean? ...I can't see anything.
	defb end_delay
; 9E6Ch. Box text.
text_9e6c:
	defb speaker_snake
	text "ほらっ、よく見るんだ。。。マルフ博士のサイ" ; Look, look closely... Dr. Marv's
	defb newline
	text "ンがしるされている。。。" ; signature is written on it...
	defb newline
	text "ここ、KIO MARVのフルネームが" ; Here, the full name Kio Marv.
	defb end_delay
; 9EA6h. Box text.
text_9ea6:
	defb speaker_holly
	text "あっ、ほんと。。さかさまになっているのね" ; Ah, it's true... it's upside down.
	defb end_delay
; 9EBCh. Box text.
text_9ebc:
	defb speaker_campbell
	text "これで世界は救われる。。。" ; With this, the world is saved...
	defb end_delay
; 9ECEh. Box text.
text_9ece:
	defb type_slow
	defb speaker_snake
	text "マルフ博士のさいごのパフォーマンス" ; Dr. Marv's last performance.
	defb end_delay
; 9EE4h. Box text.
text_9ee4:
	defb speaker_holly
	text "カレは心からゲームをあいしていたのよ。。。" ; He truly loved games...
	defb newline
	text "きっと" ; I'm sure of it.
	defb end_delay
; 9F00h. Box text.
text_9f00:
	defb speaker_campbell
	text "マルフ博士はバカげた政治ゲームにまきこ" ; Dr. Marv was dragged into a foolish
	defb newline
	text "まれて死んだ" ; political game, and died.
	defb end_delay
; 9F21h. Box text.
text_9f21:
	defb speaker_holly
	text "でも。。。カレののこしたゲームはみんなを救" ; But... the game he left behind saved everyone.
	defb newline
	text "ったわ・ね、SNAKE？" ; Didn't it, Snake?
	defb end_delay
; 9F46h. Box text.
text_9f46:
	defb type_fast
	defb speaker_holly
	text "SNAKE？。。。どこいったの？" ; Snake? ...Where did he go?
	defb newline
	text "ねぇ、SNAKEがいないわ！" ; Hey, Snake is gone!
	defb end_delay
; 9F68h. Box text.
text_9f68:
	defb speaker_campbell
	text "。。。SNAKE？。。。にげられたか？" ; ...Snake? ...Did he get away?
	defb end_delay
; 9F7Dh. Box text.
text_9f7d:
	defb type_fast
	defb speaker_holly
	text "SNAKE！SNAKE！" ; Snake! Snake!
	defb newline
	text "。。。ユウショクのヤクソクをしてたのにひど" ; ...And we had a promise for dinner.
	defb newline
	text "いわ。。。。" ; That's cruel....
	defb end_delay
; 9FA9h. Box text.
text_9fa9:
	defb type_fast
	defb speaker_snake
	text "ハシだっ！！" ; The bridge!!
	defb end_key
; 9FB2h. Box text.
text_9fb2:
	defb type_fast
	defb speaker_natasha
	text "ー人ずつしかわたれないわ" ; Only one person can cross at a time.
	defb end_key
; 9FC2h. Box text.
text_9fc2:
	defb type_fast
	defb speaker_petro
	text "わしからいこう・オイサキみじかい" ; I'll go first. Someone with little time left
	defb newline
	text "もの、どうなってもダレもかなしま" ; won't be mourned by anyone,
	defb newline
	text "んわい" ; whatever happens.
	defb end_key
; 9FEAh. Box text.
text_9fea:
	defb type_fast
	defb speaker_petro
	text "大ジョウブじゃ！わたってこい" ; It's all right! Come across.
	defb end_key
; 9FFCh. Box text.
text_9ffc:
	defb type_fast
	defb speaker_natasha
	text "じゃ、次はわたしね。。。" ; Then I'm next...
	defb newline
	text "おさきに、SNAKE" ; I'll go ahead, Snake.
	defb end_key
; A017h. Box text.
text_a017:
	defb type_fast
	defb speaker_natasha
	text "大ジョウブみたいよ・SNAKE、" ; It looks all right. Snake,
	defb newline
	text "はやくわたってきて！" ; hurry and come across!
	defb end_key
; A036h. Box text.
text_a036:
	defb type_fast
	defb speaker_snake
	text "ナターシャっ！！" ; Natasha!!
	defb end_key
; A041h. Box text.
text_a041:
	defb type_slow
	defb speaker_snake
	text "。。。ナ、ナターシャ" ; ...N-Natasha.
	defb end_key
; A04Eh. Box text.
text_a04e:
	defb type_slow
	defb speaker_natasha
	text "。。。あ、わたし" ; ...Ah, me.
	defb end_key
; A059h. Box text.
text_a059:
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
; A0B3h. Box text.
text_a0b3:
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
; A111h. Box text.
text_a111:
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
; A165h. Box text.
text_a165:
	defb type_slow
	defb speaker_snake
	text "キミのスケートをもういちど、見たかった" ; I wanted to see your skating one more time.
	defb end_key
; A17Ch. Box text.
text_a17c:
	defb type_slow
	defb speaker_natasha
	text "あ、ありがとう。。。" ; Th-thank you...
	defb newline
	text "これ。。ドアをあけるカード6よ・それから" ; This... it's card 6, it opens the door. And
	defb newline
	text "。。。ブローチ、つかい方は。。。" ; ...the brooch, how to use it...
	defb end_key
; A1B0h. Box text.
text_a1b0:
	defb type_fast
	defb speaker_snake
	text "つかい方は？" ; How to use it?
	defb end_key
; A1BAh. Box text.
text_a1ba:
	defb type_slow
	defb speaker_natasha
	text "。。。あ、もうだめ" ; ...Ah, I can't anymore.
	defb end_key
; A1C6h. Box text.
text_a1c6:
	defb type_slow
	defb speaker_natasha
	text "。。。フランク。。。" ; ...Frank...
	defb end_delay
; A1D3h. Box text.
text_a1d3:
	defb type_fast
	defb speaker_petro
	text "SNAKE！！"
	defb end_key
; A1DDh. Box text.
text_a1dd:
	defb type_slow
	defb speaker_snake
	text "。。。。メタル。。ギア？" ; ...Metal... Gear?
	defb end_key
; A1ECh. Box text.
text_a1ec:
	defb type_fast
	defb speaker_grey_fox
	text "SNAKEっ！！オレだ・" ; Snake!! It's me.
	defb newline
	text "。。。。GREY FOXだ！" ; ...Grey Fox!
	defb end_key
; A20Ah. Box text.
text_a20a:
	defb type_slow
	defb speaker_snake
	text "GREY。。 FOX。。。。"
	defb end_key
; A21Bh. Box text.
text_a21b:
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
; A295h. Box text.
text_a295:
	defb type_slow
	defb speaker_snake
	text "FOX！。。。。オレはあきらめんぞっ！" ; Fox! ...I won't give up!
	defb end_key
; A2ABh. Box text.
text_a2ab:
	defb type_fast
	defb speaker_petro
	text "おーい！SNAKE" ; Hey! Snake.
	defb newline
	text "。。。もうだめじゃ！" ; ...I can't go on!
	defb newline
	text "すこしやすませてくれ" ; Let me rest a little.
	defb end_key
; A2CDh. Box text.
text_a2cd:
	defb type_slow
	defb speaker_natasha
	text "SNAKE。。。？"
	defb end_key
; A2D9h. Box text.
text_a2d9:
	defb type_slow
	defb speaker_snake
	text "わかった。。。" ; All right...
	defb newline
	text "すこしキュウケイしようか" ; Shall we take a short break?
	defb end_key
; A2F0h. Box text.
text_a2f0:
	defb type_fast
	defb speaker_petro
	text "わしは。。。" ; I'll...
	defb newline
	text "ちょっと用を足してくる" ; go take care of something.
	defb end_key
; A307h. Box text.
text_a307:
	defb type_slow
	defb speaker_natasha
	text "。。。おかしいわね" ; ...That's odd.
	defb end_key
; A313h. Box text.
text_a313:
	defb type_fast
	defb speaker_snake
	text "シカタない、" ; It can't be helped.
	defb newline
	text "ペトロヴィッチはああ見えても年だ" ; Pettrovich is old, however he looks.
	defb end_key
; A32Fh. Box text.
text_a32f:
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
; A37Bh. Box text.
text_a37b:
	defb type_slow
	defb speaker_snake
	text "。。。ウンメイさ" ; ...Fate.
	defb end_key
; A386h. Box text.
text_a386:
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
; A45Fh. Box text.
text_a45f:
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
; A4A8h. Box text.
text_a4a8:
	defb type_slow
	defb speaker_natasha
	text "。。。そうでもないわ・" ; ...Not really.
	defb newline
	text "なんていうか。。。そう、氷が。。氷が冷たく" ; How to put it... the ice. The ice felt
	defb newline
	text "かんじたから" ; cold.
	defb end_key
; A4D6h. Box text.
text_a4d6:
	defb type_slow
	defb speaker_snake
	text "氷。。。？" ; The ice...?
	defb end_key
; A4DFh. Box text.
text_a4df:
	defb type_fast
	defb speaker_natasha
	text "SNAKE、おくさんはいるの？" ; Snake, do you have a wife?
	defb end_key
; A4F1h. Box text.
text_a4f1:
	defb type_slow
	defb speaker_snake
	text "。。。いや、カゾクはいない・キミは？" ; ...No. I have no family. You?
	defb end_key
; A506h. Box text.
text_a506:
	defb type_slow
	defb speaker_natasha
	text "ひとりよ。。。べつにドクシンシュギシャ" ; I'm alone... I'm not exactly
	defb newline
	text "でもないわ・チャンスがなかったのかしら" ; a believer in staying single. Maybe I never had the chance.
	defb end_key
; A530h. Box text.
text_a530:
	defb type_fast
	defb speaker_snake
	text "恋人は？" ; A lover?
	defb end_key
; A539h. Box text.
text_a539:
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
; A5EFh. Box text.
text_a5ef:
	defb type_fast
	defb speaker_snake
	text "ボウメイを？" ; To defect?
	defb end_key
; A5F8h. Box text.
text_a5f8:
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
; A63Fh. Box text.
text_a63f:
	defb type_fast
	defb speaker_snake
	text "レセプション。コミュニティーがととのってい" ; The reception community wasn't
	defb newline
	text "なかったんだ・よくあることだ" ; in place. It happens often.
	defb end_key
; A666h. Box text.
text_a666:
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
; A6FBh. Box text.
text_a6fb:
	defb type_fast
	defb speaker_snake
	text "カレには。。。それ以来？" ; Him... since then?
	defb end_key
; A70Ch. Box text.
text_a70c:
	defb type_fast
	defb speaker_natasha
	text "会ってないわ・。。。わたしたちの中のベルリ" ; I haven't seen him. ...The Berlin Wall
	defb newline
	text "ンのカべはいつまでものこっていたのね・" ; inside us stayed up all that time.
	defb end_key
; A73Ah. Box text.
text_a73a:
	defb type_fast
	defb speaker_petro
	text "おーい！！おまたせ" ; Hey!! Sorry to keep you.
	defb end_key
; A746h. Box text.
text_a746:
	defb type_slow
	defb speaker_snake
	text "。。。ながいトイレだ" ; ...A long trip to the toilet.
	defb end_key
; A753h. Box text.
text_a753:
	defb type_fast
	defb speaker_natasha
	text "。。。いきましょう・SNAKE" ; ...Let's go, Snake.
	defb end_key
; A765h. Box text.
text_a765:
	defb type_fast
	defb speaker_petro
	text "おう！。。。ナターシャ、" ; Oh! ...Natasha,
	defb newline
	text "SNAKE！" ; Snake!
	defb end_key
; A77Bh. Box text.
text_a77b:
	defb type_slow
	defb speaker_natasha
	text "よくゴブジで。。。" ; Good to see you safe...
	defb end_key
; A787h. Box text.
text_a787:
	defb type_fast
	defb speaker_snake
	text "。。。すこしやせたな" ; ...You've lost a little weight,
	defb newline
	text "。。。ペトロヴィッチ" ; ...Pettrovich.
	defb end_key
; A79Fh. Box text.
text_a79f:
	defb type_fast
	defb speaker_petro
	text "きみはかわらんな、SNAKE" ; You haven't changed, Snake.
	defb end_key
; A7B0h. Box text.
text_a7b0:
	defb type_fast
	defb speaker_natasha
	text "SNAKE、いそぎましょう！" ; Snake, let's hurry!
	defb newline
	text "マルフ博士のところへ" ; To Dr. Marv.
	defb end_key
; A7CEh. Box text.
text_a7ce:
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
; A810h. Box text.
text_a810:
	defb type_fast
	defb speaker_snake
	text "ナターシャ、3人でいちれつになっ" ; Natasha, the three of us should
	defb newline
	text "てすすもう！" ; advance in a line!
	defb end_key
; A82Bh. Box text.
text_a82b:
	defb type_fast
	defb speaker_petro
	text "まってくれ！SNAKE、" ; Wait! Snake,
	defb newline
	text "あんたにわたすもんがある" ; I have something to give you.
	defb end_key
; A847h. Box text.
text_a847:
	defb type_fast
	defb speaker_petro
	text "ミハリからくすねておいたんじゃ" ; I filched it from the guard.
	defb newline
	text "。。。カード5" ; ...Card 5.
	defb end_key
; A861h. Box text.
text_a861:
	defb type_fast
	defb speaker_natasha
	text "あなたのあとについていくわ、" ; I'll follow after you,
	defb newline
	text "SNAKE" ; Snake.
	defb end_key
; A878h. Box text.
text_a878:
	defb type_slow
	defb speaker_snake
	text "ナターシャ？" ; Natasha?
	defb end_key
; A881h. Box text.
text_a881:
	defb type_fast
	defb speaker_natasha
	text "。。。そうよ、私。。。" ; ...That's right. I...
	defb newline
	text "STBキョクインのナターシャ。マルコヴァ" ; Natasha Markova, an agent of the STB.
	defb end_key
; A8A5h. Box text.
text_a8a5:
	defb type_fast
	defb speaker_natasha
	text "SOLID SNAKEね。。。" ; Solid Snake...
	defb newline
	text "おたがいおうものは同じ・キョウリョクして" ; We each want the same thing. Let's work together
	defb newline
	text "マルフ博士をたすけましょう" ; and save Dr. Marv.
	defb end_key
; A8DDh. Box text.
text_a8dd:
	defb type_slow
	defb speaker_snake
	text "。。。どこかであったことがある？" ; ...Have we met somewhere?
	defb end_key
; A8F0h. Box text.
text_a8f0:
	defb type_fast
	defb speaker_natasha
	text "それっ？西がわの男たちのダイヒョウ的な" ; That? The classic line
	defb newline
	text "くどきモンクでしょ" ; of men from the West, isn't it?
	defb end_key
; A913h. Box text.
text_a913:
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
; A955h. Box text.
text_a955:
	defb type_fast
	defb speaker_natasha
	text "。。。人ちがいだわ" ; ...You have the wrong person.
	defb end_key
; A962h. Box text.
text_a962:
	defb type_slow
	defb speaker_snake
	text "そんなはずはない・たしかに。。。" ; That can't be. I'm sure...
	defb end_key
; A975h. Box text.
text_a975:
	defb type_fast
	defb speaker_natasha
	text "そんなことより、マルフ博士は？" ; Never mind that. What about Dr. Marv?
	defb end_key
; A989h. Box text.
text_a989:
	defb type_fast
	defb speaker_snake
	text "ムセンキでコンタクトしたんだが。。。" ; I made contact by radio, but...
	defb newline
	text "コトバが通じない" ; we can't understand each other.
	defb end_key
; A9A8h. Box text.
text_a9a8:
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
; A9E8h. Box text.
text_a9e8:
	defb type_fast
	defb speaker_snake
	text "シュウハスウは140。51だ" ; The frequency is 140.51.
	defb end_key
; A9F9h. Box text.
text_a9f9:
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
; AA62h. Box text.
text_aa62:
	defb type_fast
	defb speaker_snake
	text "ペトロヴィッチはブジだ・シンパイない・" ; Pettrovich is safe. Don't worry.
	defb newline
	text "さきにマルフを救出する・。。。いいな" ; We rescue Marv first. ...All right?
	defb end_key
; AA8Dh. Box text.
text_aa8d:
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
; AACFh. Box text.
text_aacf:
	defb type_fast
	defb speaker_snake
	text "ヒューッ！こんなところに。。。" ; Whew! In a place like this...
	defb newline
	text "エレベーターが" ; an elevator.
	defb end_key
; AAE9h. Box text.
text_aae9:
	defb type_slow
	defb speaker_holly
	text "。。。ごめん・" ; ...Sorry.
	defb newline
	text "大ジョウブ。。。わ。た。し" ; I'm all right... I am.
	defb end_key
; AB02h. Box text.
text_ab02:
	defb type_fast
	defb speaker_snake
	text "ホーリー！？" ; Holly!?
	defb end_key
; AB0Bh. Box text.
text_ab0b:
	defb type_slow
	defb speaker_holly
	text "おどろいた？" ; Surprised?
	defb end_key
; AB14h. Box text.
text_ab14:
	defb type_slow
	defb speaker_snake
	text "フウーッ。。。命びろいした・" ; Whew... I made it out alive.
	defb newline
	text "で、どうした？。。。こんなところまで？" ; So what happened? ...All the way to a place like this?
	defb end_key
; AB3Ah. Box text.
text_ab3a:
	defb speaker_holly
	text "ヤクソクしたでしょ？" ; We promised, didn't we?
	defb newline
	text "生きていたらいつでも会える" ; If we're alive, we can meet anytime.
	defb end_key
; AB56h. Box text.
text_ab56:
	defb type_slow
	defb speaker_snake
	text "。。。そうか" ; ...I see.
	defb end_key
; AB5Fh. Box text.
text_ab5f:
	defb speaker_holly
	text "あぁー。。。このセイフク、" ; Ahh... this uniform.
	defb newline
	text "ムネの所がくるしくて。。。すっとしたわ" ; The chest was so tight... that's a relief.
	defb end_key
; AB83h. Box text.
text_ab83:
	defb speaker_holly
	text "これ、テキからうばったジュウよ・" ; This is a gun I took from the enemy.
	defb newline
	text "つかって。。。" ; Use it...
	defb end_key
; AB9Dh. Box text.
text_ab9d:
	defb speaker_snake
	text "たしかに。。。女にはつかいにくいジュウだ・" ; True... a hard gun for a woman to use.
	defb newline
	text "たすかる" ; It helps.
	defb end_key
; ABBAh. Box text.
text_abba:
	defb speaker_holly
	text "。。。みんな、すんだのね・SNAKE？" ; ...Is it all over, Snake?
	defb end_key
; ABCFh. Box text.
text_abcf:
	defb speaker_snake
	text "いや。。。" ; No...
	defb newline
	text "まだやらなければいけないことがある" ; there's still something I have to do.
	defb end_key
; ABE8h. Box text.
text_abe8:
	defb type_slow
	defb speaker_holly
	text "。。。ま。さ。か" ; ...You don't mean...
	defb end_key
; ABF3h. Box text.
text_abf3:
	defb type_slow
	defb speaker_snake
	text "そうだ。。。ホーリー？" ; That's right... Holly?
	defb end_key
; AC01h. Box text.
text_ac01:
	defb type_fast
	defb speaker_holly
	text "SNAKE？まさか。。。わたしを？" ; Snake? You don't mean... me?
	defb end_key
; AC15h. Box text.
text_ac15:
	defb type_slow
	defb speaker_snake
	text "。。。フフフ" ; ...Heh heh.
	defb newline
	text "。。。むかえのクルマをよぼうか？" ; ...Shall I call a car to pick you up?
	defb end_key
; AC2Fh. Box text.
text_ac2f:
	defb type_fast
	defb speaker_holly
	text "。。。なんだぁ。。。ジョウダンきつい" ; ...What... that's a harsh joke.
	defb end_key
; AC44h. Box text.
text_ac44:
	defb type_fast
	defb speaker_snake
	text "ホーリー、救出地テンまでー気にはしる・" ; Holly, we run straight to the rescue point.
	defb newline
	text "。。。ついてこれるか？" ; ...Can you keep up?
	defb end_key
; AC6Ah. Box text.
text_ac6a:
	defb type_slow
	defb speaker_holly
	text "。。。それっ、プロポーズなの？" ; ...Is that a proposal?
	defb end_key
; AC7Ch. Box text.
text_ac7c:
	defb speaker_snake
	text "そのヨウスだと大ジョウブだな" ; Looking like that, you'll be fine.
	defb end_key
; AC8Dh. Box text.
text_ac8d:
	defb type_fast
	defb speaker_holly
	text "たすかったわ、SNAKE" ; I'm saved, Snake.
	defb end_key
; AC9Ch. Box text.
text_ac9c:
	defb type_slow
	defb speaker_snake
	text "。。。。"
	defb end_key
; ACA3h. Box text.
text_aca3:
	defb speaker_holly
	text "どうしたの？" ; What's wrong?
	defb end_key
; ACABh. Box text.
text_acab:
	defb speaker_snake
	text "いや、キミがこんなにビジンだとは。。。" ; Nothing. I didn't know you were this beautiful...
	defb end_key
; ACC0h. Box text.
text_acc0:
	defb speaker_holly
	text "まぁ、イメージがちがって？" ; Well, not what you pictured?
	defb end_key
; ACCFh. Box text.
text_accf:
	defb type_slow
	defb speaker_snake
	text "もっとはやくゴウリュウすればよかった" ; We should have joined up sooner.
	defb end_key
; ACE4h. Box text.
text_ace4:
	defb speaker_holly
	text "SNAKE、マルフ博士のことだけど。。。" ; Snake, about Dr. Marv...
	defb newline
	text "ブジらしいわ" ; he seems to be safe.
	defb end_key
; AD03h. Box text.
text_ad03:
	defb type_fast
	defb speaker_snake
	text "らしい？" ; Seems?
	defb newline
	text "セッショクがとれたって。。。" ; You said you made contact...
	defb end_key
; AD19h. Box text.
text_ad19:
	defb speaker_holly
	text "あったわけじゃないのよ・" ; It wasn't me who met him.
	defb newline
	text "。。。カレどこかにカンキンされてるんだけど" ; ...He's being held somewhere,
	defb newline
	text "。。。デンショバトをとばしたらしいの・" ; and he seems to have sent a carrier pigeon.
	defb newline
	text "なにかてがかりがかかれているはずよ" ; There should be some clue written on it.
	defb end_key
; AD63h. Box text.
text_ad63:
	defb type_slow
	defb speaker_snake
	text "ハト？。。。今どこに？" ; A pigeon? ...Where is it now?
	defb end_key
; AD72h. Box text.
text_ad72:
	defb speaker_holly
	text "それが見つけたんだけどもうちょっとのところ" ; I found it, but it got away
	defb newline
	text "でにげられちゃって。。。" ; at the last moment...
	defb newline
	text "タワービルのエレベーターこうをのぼっていっ" ; It went up the elevator shaft
	defb newline
	text "たわ" ; of the tower.
	defb end_key
; ADB0h. Box text.
text_adb0:
	defb type_fast
	defb speaker_snake
	text "オクジョウか？！" ; The roof?!
	defb end_key
; ADBBh. Box text.
text_adbb:
	defb speaker_holly
	text "ここの連中もヒッシになってさがしているわ・" ; The people here are searching desperately too.
	defb newline
	text "カレらよりはやくつかまえないと、マルフ博士" ; If we don't catch it before they do, it's
	defb newline
	text "のユイイツのてがかりよ" ; the only clue to Dr. Marv.
	defb end_key
; ADF8h. Box text.
text_adf8:
	defb speaker_snake
	text "ハトさがしか？。。。キミはどうする？" ; Hunting a pigeon? ...What will you do?
	defb end_key
; AE0Ch. Box text.
text_ae0c:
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
; AE6Ah. Box text.
text_ae6a:
	defb speaker_snake
	text "こころづよいな。。。ムリはするなよ" ; That's reassuring... don't overdo it.
	defb end_key
; AE7Dh. Box text.
text_ae7d:
	defb speaker_holly
	text "トウチョウされるといけないからシュウハスウ" ; They might be listening, so I'll change
	defb newline
	text "かえるわね・" ; the frequency.
	defb newline
	text "140。76ね・SNAKE" ; 140.76, Snake.
	defb end_key
; AEA9h. Box text.
text_aea9:
	defb speaker_holly
	text "それから、カードをコピーしておいたわ・" ; Also, I copied a card.
	defb newline
	text "カード4、つかって。。。" ; Card 4. Use it...
	defb end_key
; AECBh. Box text.
text_aecb:
	defb speaker_holly
	text "じゃあね、SNAKE。。。またあとで" ; See you, Snake... later.
	defb end_key
; AEDFh. Box text.
text_aedf:
	defb type_fast
	defb speaker_snake
	text "ホーリー！" ; Holly!
	defb end_key
; AEE7h. Box text.
text_aee7:
	defb type_slow
	defb speaker_holly
	text "えっ？。。。" ; Huh?...
	defb end_key
; AEF0h. Box text.
text_aef0:
	defb speaker_snake
	text "今のは、恋人同士のわかれのコトバだ" ; What I just said is how lovers say goodbye.
	defb end_key
; AF08h. Box text.
text_af08:
	defb speaker_holly
	text "。。。じゃあ、私たちは？" ; ...Then what about us?
	defb newline
	text "。。。なんて言うの？" ; ...What do we say?
	defb end_key
; AF23h. Box text.
text_af23:
	defb type_slow
	defb speaker_snake
	text "いきていればいつでもあえる。。。" ; If we're alive, we can meet anytime...
	defb end_key
; AF36h. Box text.
text_af36:
	defb type_slow
	defb speaker_holly
	text "。。。。わかったわ" ; ...I understand.
	defb end_key
; AF42h. Box text.
text_af42:
	defb type_slow
	defb speaker_snake
	text "こちらSNAKE。。。" ; This is Snake...
	defb newline
	text "潜入ポイントにトウチャク" ; I've reached the infiltration point.
	defb end_key
; AF5Fh. Box text.
text_af5f:
	defb type_slow
	defb speaker_campbell
	text "SNAKE。。。あいかわらず、" ; Snake... as always,
	defb newline
	text "時間通りだな" ; right on time.
	defb end_key
; AF7Bh. Box text.
text_af7b:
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
; B00Fh. Box text.
text_b00f:
	defb type_slow
	defb speaker_snake
	text "ラジャー。。。スイッチをいれる" ; Roger... switching it on.
	defb end_delay
; B021h. Box text.
text_b021:
	defb type_slow
	defb speaker_campbell
	text "このレーダー上のしろいコウテンが" ; The white dots on this radar
	defb newline
	text "テキのインエイ・あかいコウテンが" ; are enemy shadows. The red dot
	defb newline
	text "きみのイチだ・" ; is your position.
	defb end_key
; B04Eh. Box text.
text_b04e:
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
; B091h. Box text.
text_b091:
	defb type_fast
	defb speaker_snake
	text "レーダーの有こうレンジは？" ; The radar's effective range?
	defb end_key
; B0A2h. Box text.
text_b0a2:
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
; B11Fh. Box text.
text_b11f:
	defb type_slow
	defb speaker_snake
	text "わかった・" ; Understood.
	defb newline
	text "。。。マルフ博士のイチは？" ; ...Dr. Marv's position?
	defb end_key
; B137h. Box text.
text_b137:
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
; B182h. Box text.
text_b182:
	defb type_fast
	defb speaker_snake
	text "つまりあかいコウテンをさがせばい" ; So I just have to look for
	defb newline
	text "いんだな。。。" ; the red dot...
	defb end_key
; B19Dh. Box text.
text_b19d:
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
; B1D9h. Tile string.
str_b1d9:
	text "を、ニュウシュした・" ; Obtained.
	defb 0ffh                       ; end
; B1E4h. Tile string.
str_b1e4:
	text "しかし、つかいみちが" ; But there's no way to use it,
	defb 0feh                       ; next row
	text "ないのですてよう！" ; so I'll throw it away!
	defb 0ffh                       ; end
; B1F9h. Tile string.
str_b1f9:
	text "サカナのホネ" ; Fish bones.
	defb 0ffh                       ; end
; B200h. Tile string.
str_b200:
	text "ハトのフン" ; Pigeon droppings.
	defb 0ffh                       ; end
; B206h. Tile string.
str_b206:
	text "ヘビのヌケガラ" ; A shed snakeskin.
	defb 0ffh                       ; end
; B20Eh. Tile string.
str_b20e:
	text "マネキンのみぎうで" ; A mannequin's right arm.
	defb 0ffh                       ; end
; B218h. Tile string.
str_b218:
	text "ネズミのしがい" ; A rat's carcass.
	defb 0ffh                       ; end
; B220h. Tile string.
str_b220:
	text "バグチェックリスト" ; Bug checklist.
	defb 0ffh                       ; end
; B22Ah. Tile string.
str_b22a:
	text "タバコのすいがら" ; A cigarette butt.
	defb 0ffh                       ; end
; B233h. Tile string.
str_b233:
	text "バナナのかわ" ; A banana peel.
	defb 0ffh                       ; end
; B23Ah. Tile string.
str_b23a:
	text "コナミ パラダイム" ; Konami Paradigm.
	defb 0ffh                       ; end
; B244h. Tile string.
str_b244:
	text "ドリンクのアキビン" ; An empty drink bottle.
	defb 0ffh                       ; end
; B24Eh. 59 words, each a text or script in this pair.
table_b24e:
	defw str_b2c4
	defw str_b2ca
	defw str_b2d2
	defw str_b2d2
	defw str_b2d8
	defw str_b2e1
	defw str_b2ea
	defw str_b2f6
	defw str_b2fa
	defw str_b306
	defw str_b30e
	defw str_b312
	defw str_b317
	defw str_b31c
	defw str_b323
	defw str_b327
	defw str_b32f
	defw str_b336
	defw str_b33c
	defw str_b345
	defw str_b345
	defw str_b34c
	defw str_b354
	defw str_b35c
	defw str_b362
	defw str_b366
	defw str_b36c
	defw str_b374
	defw str_b374
	defw str_b37a
	defw str_b37f
	defw str_b387
	defw str_b38f
	defw str_b398
	defw str_b39e
	defw str_b3a4
	defw str_b3aa
	defw str_b3b0
	defw str_b3b6
	defw str_b3bc
	defw str_b3c2
	defw str_b3c8
	defw str_b3ce
	defw str_b3ce
	defw str_b3d3
	defw str_b3da
	defw str_b3e3
	defw str_b3ec
	defw str_b3f5
	defw str_b1f9
	defw str_b200
	defw str_b206
	defw str_b20e
	defw str_b218
	defw str_b220
	defw str_b22a
	defw str_b233
	defw str_b23a
	defw str_b244
; B2C4h. Tile string.
str_b2c4:
	text "ハンドガン" ; Handgun.
	defb 0ffh                       ; end
; B2CAh. Tile string.
str_b2ca:
	text "サブマシンガン" ; Submachine gun.
	defb 0ffh                       ; end
; B2D2h. Tile string.
str_b2d2:
	text "グレネード" ; Grenade.
	defb 0ffh                       ; end
; B2D8h. Tile string.
str_b2d8:
	text "タイクウミサイル" ; Anti-air missile.
	defb 0ffh                       ; end
; B2E1h. Tile string.
str_b2e1:
	text "リモコンミサイル" ; Remote-control missile.
	defb 0ffh                       ; end
; B2EAh. Tile string.
str_b2ea:
	text "プラスチック。バクダン" ; Plastic explosive.
	defb 0ffh                       ; end
; B2F6h. Tile string.
str_b2f6:
	text "ジライ" ; Mine.
	defb 0ffh                       ; end
; B2FAh. Tile string.
str_b2fa:
	text "カモフラージュ。マット" ; Camouflage mat.
	defb 0ffh                       ; end
; B306h. Tile string.
str_b306:
	text "ムリョクカガス" ; Incapacitating gas.
	defb 0ffh                       ; end
; B30Eh. Tile string.
str_b30e:
	text "マウス" ; Mouse.
	defb 0ffh                       ; end
; B312h. Tile string.
str_b312:
	text "ライター" ; Lighter.
	defb 0ffh                       ; end
; B317h. Tile string.
str_b317:
	text "ワイヤー" ; Wire.
	defb 0ffh                       ; end
; B31Ch. Tile string.
str_b31c:
	text "サイレンサー" ; Silencer.
	defb 0ffh                       ; end
; B323h. Tile string.
str_b323:
	text "タバコ" ; Cigarettes.
	defb 0ffh                       ; end
; B327h. Tile string.
str_b327:
	text "ソウガンキョウ" ; Binoculars.
	defb 0ffh                       ; end
; B32Fh. Tile string.
str_b32f:
	text "ナイトビュア" ; Night vision.
	defb 0ffh                       ; end
; B336h. Tile string.
str_b336:
	text "ガスマスク" ; Gas mask.
	defb 0ffh                       ; end
; B33Ch. Tile string.
str_b33c:
	text "ボデイ。アーマー" ; Body armor.
	defb 0ffh                       ; end
; B345h. Tile string.
str_b345:
	text "サンソボンベ" ; Oxygen tank.
	defb 0ffh                       ; end
; B34Ch. Tile string.
str_b34c:
	text "ジライタンチキ" ; Mine detector.
	defb 0ffh                       ; end
; B354h. Tile string.
str_b354:
	text "ハングライダー" ; Hang glider.
	defb 0ffh                       ; end
; B35Ch. Tile string.
str_b35c:
	text "ダンボール" ; Cardboard box.
	defb 0ffh                       ; end
; B362h. Tile string.
str_b362:
	text "バケツ" ; Bucket.
	defb 0ffh                       ; end
; B366h. Tile string.
str_b366:
	text "カゼグスリ" ; Cold medicine.
	defb 0ffh                       ; end
; B36Ch. Tile string.
str_b36c:
	text "カセットテープ" ; Cassette tape.
	defb 0ffh                       ; end
; B374h. Tile string.
str_b374:
	text "タマゴ ？" ; Egg?
	defb 0ffh                       ; end
; B37Ah. Tile string.
str_b37a:
	text "ブローチ" ; Brooch.
	defb 0ffh                       ; end
; B37Fh. Tile string.
str_b37f:
	text "レッド カード" ; Red card.
	defb 0ffh                       ; end
; B387h. Tile string.
str_b387:
	text "ブルー カード" ; Blue card.
	defb 0ffh                       ; end
; B38Fh. Tile string.
str_b38f:
	text "グレーン カード" ; Green card.
	defb 0ffh                       ; end
; B398h. Tile string.
str_b398:
	text "カード 1" ; Card 1.
	defb 0ffh                       ; end
; B39Eh. Tile string.
str_b39e:
	text "カード 2" ; Card 2.
	defb 0ffh                       ; end
; B3A4h. Tile string.
str_b3a4:
	text "カード 3" ; Card 3.
	defb 0ffh                       ; end
; B3AAh. Tile string.
str_b3aa:
	text "カード 4" ; Card 4.
	defb 0ffh                       ; end
; B3B0h. Tile string.
str_b3b0:
	text "カード 5" ; Card 5.
	defb 0ffh                       ; end
; B3B6h. Tile string.
str_b3b6:
	text "カード 6" ; Card 6.
	defb 0ffh                       ; end
; B3BCh. Tile string.
str_b3bc:
	text "カード 7" ; Card 7.
	defb 0ffh                       ; end
; B3C2h. Tile string.
str_b3c2:
	text "カード 8" ; Card 8.
	defb 0ffh                       ; end
; B3C8h. Tile string.
str_b3c8:
	text "カード 9" ; Card 9.
	defb 0ffh                       ; end
; B3CEh. Tile string.
str_b3ce:
	text "スプレー" ; Spray.
	defb 0ffh                       ; end
; B3D3h. Tile string.
str_b3d3:
	text "カートリッジ" ; Cartridge.
	defb 0ffh                       ; end
; B3DAh. Tile string.
str_b3da:
	text "B1 レーション" ; B1 ration.
	defb 0ffh                       ; end
; B3E3h. Tile string.
str_b3e3:
	text "B2 レーション" ; B2 ration.
	defb 0ffh                       ; end
; B3ECh. Tile string.
str_b3ec:
	text "B3 レーション" ; B3 ration.
	defb 0ffh                       ; end
; B3F5h. Tile string.
str_b3f5:
	text "ダンヤク" ; Ammunition.
	defb 0ffh                       ; end
; B3FAh. 21 words, each a text or script in this pair.
table_b3fa:
	defw word_b424
	defw word_b42a
	defw word_b430
	defw word_b435
	defw word_b43a
	defw word_b43f
	defw word_b444
	defw word_b44a
	defw word_b44e
	defw word_b452
	defw word_b456
	defw word_b45b
	defw word_b461
	defw word_b465
	defw word_b46b
	defw word_b46f
	defw word_b473
	defw word_b479
	defw word_b47f
	defw word_b483
	defw 0b429h
; B424h. Dictionary string (macro code).
word_b424:
	text "SNAKE"
word_b429:
	defb 0ffh                       ; end
; B42Ah. Dictionary string (macro code).
word_b42a:
	text "キャンベル" ; Campbell.
	defb 0ffh                       ; end
; B430h. Dictionary string (macro code).
word_b430:
	text "ホーリー" ; Holly.
	defb 0ffh                       ; end
; B435h. Dictionary string (macro code).
word_b435:
	text "マスター" ; Master.
	defb 0ffh                       ; end
; B43Ah. Dictionary string (macro code).
word_b43a:
	text "ノルデン" ; Norden.
	defb 0ffh                       ; end
; B43Fh. Dictionary string (macro code).
word_b43f:
	text "ケスラー" ; Kessler.
	defb 0ffh                       ; end
; B444h. Dictionary string (macro code).
word_b444:
	text "ナターシャ" ; Natasha.
	defb 0ffh                       ; end
; B44Ah. Dictionary string (macro code).
word_b44a:
	text "マルフ" ; Marv.
	defb 0ffh                       ; end
; B44Eh. Dictionary string (macro code).
word_b44e:
	text "ペトロ" ; Petro.
	defb 0ffh                       ; end
; B452h. Dictionary string (macro code).
word_b452:
	text "FOX"
	defb 0ffh                       ; end
; B456h. Dictionary string (macro code).
word_b456:
	text "BOSS"
	defb 0ffh                       ; end
; B45Bh. Dictionary string (macro code).
word_b45b:
	text "BLACK"
	defb 0ffh                       ; end
; B461h. Dictionary string (macro code).
word_b461:
	text "COP"
	defb 0ffh                       ; end
; B465h. Dictionary string (macro code).
word_b465:
	text "ランニング" ; Running.
	defb 0ffh                       ; end
; B46Bh. Dictionary string (macro code).
word_b46b:
	text "RED"
	defb 0ffh                       ; end
; B46Fh. Dictionary string (macro code).
word_b46f:
	text "BOX"
	defb 0ffh                       ; end
; B473h. Dictionary string (macro code).
word_b473:
	text "プレデター" ; Predator.
	defb 0ffh                       ; end
; B479h. Dictionary string (macro code).
word_b479:
	text "パイロット" ; Pilot.
	defb 0ffh                       ; end
; B47Fh. Dictionary string (macro code).
word_b47f:
	text "こども" ; Child.
	defb 0ffh                       ; end
; B483h. Dictionary string (macro code).
word_b483:
	text "へいし" ; Soldier.
	defb 0ffh                       ; end
; B487h. The 13h texts of the last talk, by epilogue_text_id.
epilogue_texts:
	defw text_9d2c
	defw text_9d57
	defw text_9d6c
	defw text_9da5
	defw text_9db5
	defw text_9df8
	defw text_9e04
	defw text_9e19
	defw text_9e54
	defw text_9e6c
	defw text_9ea6
	defw text_9ebc
	defw text_9ece
	defw text_9ee4
	defw text_9f00
	defw text_9f21
	defw text_9f46
	defw text_9f68
	defw text_9f7d
; B4ADh. Tile list.
lmmm_b4ad:
	defb 030h,008h
	text "WEAPON SELECT"
	defb 0feh                       ; row at the next X, Y
	defb 088h,060h
	text "OPTION"
	defb 0ffh                       ; end
; B4C6h. Tile list.
lmmm_b4c6:
	defb 020h,008h
	text "EQUIPMENT SELECT"
	defb 0ffh                       ; end
; B4D9h. 14 words, one caption per equipped_weapon. Names are in weapon.inc.
table_b4d9:
	defw str_b4f5                   ; weapon_none
	defw str_b546                   ; weapon_handgun
	defw str_b59a                   ; weapon_smg
	defw str_b5ed                   ; weapon_grenade
	defw str_b4f5                   ; weapon_empty4
	defw str_b63b                   ; weapon_stinger
	defw str_b690                   ; weapon_remote
	defw str_b6e7                   ; weapon_plastic
	defw str_b70e                   ; weapon_mine
	defw str_b808                   ; weapon_camo
	defw str_b761                   ; weapon_gas
	defw str_b7b3                   ; weapon_mouse
	defw str_b866                   ; weapon_lighter
	defw str_b4f5                   ; weapon_empty13
; B4F5h. Tile string.
str_b4f5:
	text "なにもない ！！" ; Nothing here!!
	defb 0ffh                       ; end
; B4FEh. 36 words, one caption per equipped_item. Names are in equip.inc.
table_b4fe:
	defw str_b4f5                   ; equip_none
	defw str_b89a                   ; equip_cigarettes
	defw str_ba39                   ; equip_binoculars
	defw str_bb19                   ; equip_night
	defw str_b943                   ; equip_mask
	defw str_b8f2                   ; equip_armor
	defw str_b4f5                   ; equip_empty6
	defw str_b9e7                   ; equip_oxygen
	defw str_b99f                   ; equip_detector
	defw str_baf4                   ; equip_glider
	defw str_ba77                   ; equip_box
	defw str_babf                   ; equip_bucket
	defw str_bbf4                   ; equip_medicine
	defw str_bb84                   ; equip_tape
	defw str_bb5a                   ; equip_snake_egg
	defw str_bb5a                   ; equip_owl_egg
	defw str_bc4e                   ; equip_brooch
	defw str_bd04                   ; equip_red
	defw str_bd25                   ; equip_blue
	defw str_bd46                   ; equip_green
	defw str_bce7                   ; equip_card1
	defw str_bce7                   ; equip_card2
	defw str_bce7                   ; equip_card3
	defw str_bce7                   ; equip_card4
	defw str_bce7                   ; equip_card5
	defw str_bce7                   ; equip_card6
	defw str_bce7                   ; equip_card7
	defw str_bce7                   ; equip_card8
	defw str_bce7                   ; equip_card9
	defw str_bc94                   ; equip_spray
	defw str_b4f5                   ; equip_empty30
	defw str_bbbc                   ; equip_cartridge
	defw str_bd68                   ; equip_ration1
	defw str_bdbb                   ; equip_ration2
	defw str_be0d                   ; equip_ration3
	defw str_b4f5                   ; equip_empty35
; B546h. Tile string.
str_b546:
	text "ハンドガン  （ベレッタM92F）" ; Handgun (Beretta M92F).
	defb 0feh                       ; next row
	text "アメリカ軍用セイシキピストルとしてサイヨウ" ; Adopted as the official pistol of the US military.
	defb 0feh                       ; next row
	text "されているセミオートマチックピストル・サイ" ; A semi-automatic pistol. A silencer can be fitted,
	defb 0feh                       ; next row
	text "レンサーソウチャクカ・タマホキュウカ・" ; and it can be reloaded.
	defb 0ffh                       ; end
; B59Ah. Tile string.
str_b59a:
	text "サブマシンガン （イングラムM11）" ; Submachine gun (Ingram M11).
	defb 0feh                       ; next row
	text "アメリカのコガタケイリョウSMG・ショット" ; A small, light American SMG. Hold the shot
	defb 0feh                       ; next row
	text "キーをおしつづけるとフルオートになる・サイ" ; key and it fires full auto. A silencer
	defb 0feh                       ; next row
	text "レンサーソウチャクカ・タマホキュウカ・" ; can be fitted, and it can be reloaded.
	defb 0ffh                       ; end
; B5EDh. Tile string.
str_b5ed:
	text "グレネード  （M68）" ; Grenade (M68).
	defb 0feh                       ; next row
	text "アメリカセイ、チャクハツシンカンシキハヘン" ; American-made impact-fuse fragmentation
	defb 0feh                       ; next row
	text "シュリュウダン・ジメンにトウタツするとバク" ; grenade. It explodes when it hits the ground.
	defb 0feh                       ; next row
	text "ハツする・ラッカチテンはターゲット上・" ; The landing point is on the target.
	defb 0ffh                       ; end
; B63Bh. Tile string.
str_b63b:
	text "タイクウミサイル （スティンガー）" ; Anti-air missile (Stinger).
	defb 0feh                       ; next row
	text "ケイタイシキ、タイクウミサイル・レーダー内" ; A portable anti-air missile. Move the reticle
	defb 0feh                       ; next row
	text "のショウジュンをカーソルイドウさせ、ショッ" ; inside the radar with the cursor, and fire
	defb 0feh                       ; next row
	text "トキーでハッシャする・レーダー内カノウ・" ; with the shot key. Usable inside the radar.
	defb 0ffh                       ; end
; B690h. Tile string.
str_b690:
	text "リモコンミサイル （M47ドラゴン）" ; Remote missile (M47 Dragon).
	defb 0feh                       ; next row
	text "シュ動モクシセン司令ホウシキによりハッシャ" ; A manually sighted command system. After launch,
	defb 0feh                       ; next row
	text "ゴのミサイルとモクヒョウをモクシによるカー" ; you can correct the missile's course toward the target
	defb 0feh                       ; next row
	text "ソルソウサでホウコウをシュウセイできる・" ; by sight, with the cursor.
	defb 0ffh                       ; end
; B6E7h. Tile string.
str_b6e7:
	text "プラスチック。バクダン" ; Plastic explosive.
	defb 0feh                       ; next row
	text "ヘンケイカノウなケイ" ; A light, high-performance explosive
	defb 0feh                       ; next row
	text "リョウコウセイノウバ" ; that can be
	defb 0feh                       ; next row
	text "クヤク・" ; shaped.
	defb 0ffh                       ; end
; B70Eh. Tile string.
str_b70e:
	text "ジライ  （M 78）" ; Mine (M78).
	defb 0feh                       ; next row
	text "ショットキーでセット、ホフクで真上を通ると" ; Set it with the shot key. Crawl over it
	defb 0feh                       ; next row
	text "カイシュウ・タンチキがあればレーダー上にう" ; to recover it. With a detector it shows
	defb 0feh                       ; next row
	text "つる・レーダー内にサイダイ16コセットカ・" ; on the radar. Up to 16 can be set inside the radar.
	defb 0ffh                       ; end
; B761h. Tile string.
str_b761:
	text "ムリョク化ガス （ABC M25A2）" ; Incapacitating gas (ABC M25A2).
	defb 0feh                       ; next row
	text "ボウドウチンアツ用シュリュウダン・バクハツ" ; A riot-suppression grenade. When it bursts
	defb 0feh                       ; next row
	text "するとCN1ガスをかざ下にフンシュツする・" ; it sprays CN1 gas downwind.
	defb 0feh                       ; next row
	text "かざ上でのシヨウはキケン・" ; Using it upwind is dangerous.
	defb 0ffh                       ; end
; B7B3h. Tile string.
str_b7b3:
	text "マウス  （ジェリー2）" ; Mouse (Jerry 2).
	defb 0feh                       ; next row
	text "シカケやセンサーを発見するのにつかうダミー" ; A dummy robot for finding traps and sensors.
	defb 0feh                       ; next row
	text "ロボット・物音モードのカイジョにもつかえる" ; It can also clear the noise-alert mode.
	defb 0feh                       ; next row
	text "・ショットキーでプレイヤーの前方へはしる・" ; The shot key sends it running ahead of the player.
	defb 0ffh                       ; end
; B808h. Tile string.
str_b808:
	text "カモフラージュ。マット （ファントム07）" ; Camouflage mat (Phantom 07).
	defb 0feh                       ; next row
	text "あらゆるVRAMにタイオウできるカモフラー" ; A camouflage mat that works on any VRAM.
	defb 0feh                       ; next row
	text "ジュ。マット・ショットキーでセット、真上を" ; Set it with the shot key. Pass over it
	defb 0feh                       ; next row
	text "通るとカイシュウ・下に潜れば見えなくなる・" ; to recover it. Hide under it and you vanish.
	defb 0ffh                       ; end
; B866h. Tile string.
str_b866:
	text "ライター  （JR TOKAI）・" ; Lighter (JR Tokai).
	defb 0feh                       ; next row
	text "どこにでもうっている100エンライター・" ; A 100-yen lighter sold everywhere.
	defb 0feh                       ; next row
	text "シヨウホウホウはフメイ・" ; How to use it is unknown.
	defb 0ffh                       ; end
; B89Ah. Tile string.
str_b89a:
	text "タバコ  （ラッキー。ストライカー）" ; Cigarettes (Lucky Striker).
	defb 0feh                       ; next row
	text "ゼンカイにひきつづき、SNAKEアイヨウの" ; As before, Snake's favorite
	defb 0feh                       ; next row
	text "タバコ・コドクな戦場にはイキヌキもヒツヨウ" ; cigarettes. A lonely battlefield needs a breather.
	defb 0feh                       ; next row
	text "・しかし。。。真のシヨウホウホウはフメイ・" ; But... their true use is unknown.
	defb 0ffh                       ; end
; B8F2h. Tile string.
str_b8f2:
	text "ボディ。アーマー  （S。P。S）" ; Body armor (S.P.S.).
	defb 0feh                       ; next row
	text "テキからのダメージがハンゲンするボウダンチ" ; A bulletproof vest that halves damage from the enemy.
	defb 0feh                       ; next row
	text "ョッキ・サイレント。パートナー。スペシャル" ; Called Silent Partner Special,
	defb 0feh                       ; next row
	text "といわれ、ジュウダンにのみユウコウ・" ; and effective only against gunfire.
	defb 0ffh                       ; end
; B943h. Tile string.
str_b943:
	text "ガスマスク（ライアット。フェイス。マスク）" ; Gas mask (riot face mask).
	defb 0feh                       ; next row
	text "これをソウビするとドクガス。エリアでO2ゲ" ; Equip it and in a poison-gas area the O2
	defb 0feh                       ; next row
	text "ージが2バイになり、へり方もおそくなりタイ" ; gauge doubles, it drops more slowly, and
	defb 0feh                       ; next row
	text "キュウ時間がのびる・ムリョク化ガスにもカ・" ; you last longer. It also works on incapacitating gas.
	defb 0ffh                       ; end
; B99Fh. Tile string.
str_b99f:
	text "ジライタンチキ" ; Mine detector.
	defb 0feh                       ; next row
	text "これをソウビするとジライがレーダー上にしろ" ; Equip it and mines appear on the radar
	defb 0feh                       ; next row
	text "いコウテンとなってうつる・プレイヤーのしか" ; as white dots. Mines the player set
	defb 0feh                       ; next row
	text "けたジライもドウヨウにハンノウする・" ; respond the same way.
	defb 0ffh                       ; end
; B9E7h. Tile string.
str_b9e7:
	text "サンソボンベ" ; Oxygen tank.
	defb 0feh                       ; next row
	text "これをソウビすると水中でのO2ゲージが2バ" ; Equip it and underwater the O2 gauge
	defb 0feh                       ; next row
	text "イになり、へり方もおそくなり潜水時間がなが" ; doubles, drops more slowly, and you can
	defb 0feh                       ; next row
	text "くなる・水上に上がればマンタンにもどる・" ; stay under longer. Surface and it refills.
	defb 0ffh                       ; end
; BA39h. Tile string.
str_ba39:
	text "ソウガンキョウ （ニコス F500）" ; Binoculars (Nikos F500).
	defb 0feh                       ; next row
	text "これをつかうとプレイヤーを中心に上下左右の" ; Use them to see the screens above, below,
	defb 0feh                       ; next row
	text "ガメンを見ることができる・" ; left and right of the player.
	defb 0ffh                       ; end
; BA77h. Tile string.
str_ba77:
	text "ダンボール" ; Cardboard box.
	defb 0feh                       ; next row
	text "タッキュウビンのどこにでもあるようなダンボ" ; An ordinary cardboard box, the kind
	defb 0feh                       ; next row
	text "ールのハコ・ザンジバーランドいきのデンピョ" ; any courier has. A waybill for Zanzibar Land
	defb 0feh                       ; next row
	text "ウがはられている・シヨウホウホウはフメイ・" ; is stuck on it. How to use it is unknown.
	defb 0ffh                       ; end
; BABFh. Tile string.
str_babf:
	text "バケツ" ; Bucket.
	defb 0feh                       ; next row
	text "トイレそうじ用のカネセイのゴミバケツ・かな" ; A metal trash bucket for cleaning toilets.
	defb 0feh                       ; next row
	text "りじょうぶなシロモノだ・" ; A fairly sturdy piece of goods.
	defb 0feh                       ; next row
	text "シヨウホウホウはフメイ・" ; How to use it is unknown.
	defb 0ffh                       ; end
; BAF4h. Tile string.
str_baf4:
	text "ハングライダー" ; Hang glider.
	defb 0feh                       ; next row
	text "戦場でのリヨウカチはなし・シヨウホウホウは" ; No use on a battlefield. How to use it
	defb 0feh                       ; next row
	text "フメイ・" ; is unknown.
	defb 0ffh                       ; end
; BB19h. Tile string.
str_bb19:
	text "ナイトビュア" ; Night vision.
	defb 0feh                       ; next row
	text "クラヤミでも真ヒルのように見えるアンシゴー" ; Goggles that let you see in the dark
	defb 0feh                       ; next row
	text "グル・これをソウビすればいかなるクラヤミで" ; as if it were noon. Equip them and you can see
	defb 0feh                       ; next row
	text "も見えるようになる・" ; in any darkness.
	defb 0ffh                       ; end
; BB5Ah. Tile string.
str_bb5a:
	text "タマゴ" ; Egg.
	defb 0feh                       ; next row
	text "バイオラボにあったタマゴ・たべられそうには" ; An egg from the bio lab. It doesn't look
	defb 0feh                       ; next row
	text "ない・シヨウホウホウはフメイ・" ; edible. How to use it is unknown.
	defb 0ffh                       ; end
; BB84h. Tile string.
str_bb84:
	text "カセットテープ" ; Cassette tape.
	defb 0feh                       ; next row
	text "ナターシャのロッカーにあったカセットテープ" ; A cassette from Natasha's locker.
	defb 0feh                       ; next row
	text "・ザンジバーランドのコッカがロクオンされて" ; Zanzibar Land's national anthem
	defb 0feh                       ; next row
	text "いる・" ; is recorded on it.
	defb 0ffh                       ; end
; BBBCh. Tile string.
str_bbbc:
	text "カートリッジ" ; Cartridge.
	defb 0feh                       ; next row
	text "マルフののこしたゲームカートリッジ・この中" ; The game cartridge Marv left behind. The OILIX
	defb 0feh                       ; next row
	text "にOILIXのマイクロフィルムがかくされて" ; microfilm is hidden
	defb 0feh                       ; next row
	text "いる・" ; inside it.
	defb 0ffh                       ; end
; BBF4h. Tile string.
str_bbf4:
	text "カゼグスリ （PLカル ホワイト）" ; Cold medicine (PL Cal White).
	defb 0feh                       ; next row
	text "エン化リゾチームハイゴウのビエン用カゼグス" ; A rhinitis cold medicine compounded with lysozyme chloride.
	defb 0feh                       ; next row
	text "リ・くしゃみ、はな水、はなづまり、なみだ目" ; For sneezing, a runny nose, congestion, and watery eyes.
	defb 0feh                       ; next row
	text "にきく・15サイ以上、1かい、1カプセル・" ; Ages 15 and up, one capsule at a time.
	defb 0ffh                       ; end
; BC4Eh. Tile string.
str_bc4e:
	text "ブローチ" ; Brooch.
	defb 0feh                       ; next row
	text "ナターシャがくれたブローチ・ザンジバーラン" ; The brooch Natasha gave you. Zanzibar Land's
	defb 0feh                       ; next row
	text "ドのマークがモチーフされている・シヨウホウ" ; emblem is its motif. How to use it
	defb 0feh                       ; next row
	text "ホウはフメイ・ナターシャのにおいがする・" ; is unknown. It smells of Natasha.
	defb 0ffh                       ; end
; BC94h. Tile string.
str_bc94:
	text "スプレー  （ミセス。スプレー）" ; Hairspray (Mrs. Spray).
	defb 0feh                       ; next row
	text "ジメチエーテル、LPガスをつかったキョウネ" ; A flammable hairspray using dimethyl ether
	defb 0feh                       ; next row
	text "ンセイのラッカー用スプレー・カキゲンキンと" ; and LP gas. It says keep away from flames.
	defb 0feh                       ; next row
	text "かかれている・イロはメタリックグレイだ・" ; The color is metallic gray.
	defb 0ffh                       ; end
; BCE7h. Tile string.
str_bce7:
	text "カード" ; Card.
	defb 0feh                       ; next row
	text "ザンジバーランドでシヨウされているICカー" ; The IC card used
	defb 0feh                       ; next row
	text "ド・" ; in Zanzibar Land.
	defb 0ffh                       ; end
; BD04h. Tile string.
str_bd04:
	text "レッド。カード" ; Red card.
	defb 0feh                       ; next row
	text "カード1から3をダイヨウするマスター。カー" ; A master card that stands in
	defb 0feh                       ; next row
	text "ド・" ; for cards 1 through 3.
	defb 0ffh                       ; end
; BD25h. Tile string.
str_bd25:
	text "ブルー。カード" ; Blue card.
	defb 0feh                       ; next row
	text "カード4から6をダイヨウするマスター。カー" ; A master card that stands in
	defb 0feh                       ; next row
	text "ド・" ; for cards 4 through 6.
	defb 0ffh                       ; end
; BD46h. Tile string.
str_bd46:
	text "グリーン。カード" ; Green card.
	defb 0feh                       ; next row
	text "カード7から9をダイヨウするマスター。カー" ; A master card that stands in
	defb 0feh                       ; next row
	text "ド・" ; for cards 7 through 9.
	defb 0ffh                       ; end
; BD68h. Tile string.
str_bd68:
	text "Cレーション  （B1ユニット）" ; C ration (B1 unit).
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる" ; The shot key restores stamina. Contains
	defb 0feh                       ; next row
	text "ギュウニク、ブタニク、ハムエッグ、ツナフィ" ; beef, pork, ham and eggs, tuna
	defb 0feh                       ; next row
	text "ッシュ、チョコレート、クラッカーをふくむ・" ; fish, chocolate, and crackers.
	defb 0ffh                       ; end
; BDBBh. Tile string.
str_bdbb:
	text "Cレーション  （B2ユニット）" ; C ration (B2 unit).
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる" ; The shot key restores stamina. Contains
	defb 0feh                       ; next row
	text "マメとミートボールのトマトニ、マメとフラン" ; beans and meatballs in tomato, beans and
	defb 0feh                       ; next row
	text "クフルト、ギュウニクのポテトニをふくむ・" ; frankfurter, and beef and potatoes.
	defb 0ffh                       ; end
; BE0Dh. Tile string.
str_be0d:
	text "Cレーション  （B3ユニット）" ; C ration (B3 unit).
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる" ; The shot key restores stamina. Contains
	defb 0feh                       ; next row
	text "スライスハム、ニワトリとシチメンチョウ、ス" ; sliced ham, chicken and turkey,
	defb 0feh                       ; next row
	text "パゲッティ、チーズ、コーヒーをふくむ・" ; spaghetti, cheese, and coffee.
	defb 0ffh                       ; end
; BE5Eh. Box text that no traced table points at. It follows the text before it.
unrefd_be5e:
	defb end_delay
; BE5Fh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. credit_name_put reads bank 35h, so no traced code reaches this copy.
unrefd_be5f:
	defb 01dh,01eh,00eh,00fh,00fh,019h,012h,013h,018h,019h,090h,00bh,00bh,084h,023h,024h
	defb 08ah,001h,002h,014h,015h,08ah,018h,019h,01fh,020h,018h,019h,0ffh
; BE7Ch. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. credit_name_put reads bank 35h, so no traced code reaches this copy.
unrefd_be7c:
	defb 025h,020h,018h,019h,01dh,01eh,00eh,00fh,00bh,00bh,084h,00eh,00fh,00bh,00bh,084h
	defb 012h,013h,018h,019h,090h,018h,019h,00eh,00fh,01fh,020h,001h,002h,0ffh
; BE9Ah. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. credit_name_put reads bank 35h, so no traced code reaches this copy.
unrefd_be9a:
	defb 01fh,020h,018h,019h,014h,015h,08ah,018h,019h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,016h,017h,00bh,00bh,084h,01dh,01eh,00eh,00fh,00bh,00bh,084h,018h
	defb 019h,0ffh
; BEBCh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. credit_name_put reads bank 35h, so no traced code reaches this copy.
unrefd_bebc:
	defb 01fh,020h,001h,002h,009h,00ah,090h,025h,020h,001h,002h,003h,004h,00fh,019h,0ffh
; BECCh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. credit_name_put reads bank 35h, so no traced code reaches this copy.
unrefd_becc:
	defb 012h,013h,001h,002h,03fh,040h,00fh,019h,00eh,00fh,00bh,00bh,084h,012h,013h,018h
	defb 019h,090h,00fh,019h,009h,00ah,00eh,00fh,001h,002h,01ah,01ch,001h,002h,0ffh
; BEEBh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. credit_name_put reads bank 35h, so no traced code reaches this copy.
unrefd_beeb:
	defb 014h,015h,08ah,001h,002h,01dh,01eh,001h,002h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,00bh,00bh,084h,012h,013h,001h,002h,01ah,01ch,00bh,00bh,084h,012h
	defb 013h,018h,019h,0ffh
; BF0Fh. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bf0f:
	defb 035h,004h,032h,004h,037h,004h,031h,006h,029h,008h,02ah,004h,02bh,004h,02bh,004h
	defb 02ah,004h,028h,004h,036h,0ffh
; BF25h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bf25:
	defb 035h,004h,028h,004h,02ah,004h,031h,006h,026h,004h,034h,004h,02eh,002h,032h,0ffh
; BF35h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bf35:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF53h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bf53:
	defb 029h,004h,02ah,004h,030h,006h,032h,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF71h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bf71:
	defb 030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h,028h,004h,032h,004h,030h,006h
	defb 033h,004h,032h,004h,035h,004h,02ah,0ffh
; BF89h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bf89:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFA7h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bfa7:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,035h,004h,037h,004h,033h,004h,033h,004h,032h,004h,034h,004h,036h,0ffh
; BFC7h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bfc7:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,029h,004h,02ah,004h,035h,004h,02eh,002h
	defb 02ch,004h,031h,0ffh
; BFDBh. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. credit_job_put reads bank 35h, so no traced code reaches this copy.
unrefd_bfdb:
	defb 030h,006h,02ah,004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h
	defb 026h,004h,02fh,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFFBh. 5 bytes of FFh padding.
	defs 5,0ffh
