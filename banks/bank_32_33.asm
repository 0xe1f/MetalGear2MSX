; Pair 32/33 at 8000h / A000h. page_pair_32 maps it (fixed addresses read from banks 1-3 and bank 09).
; The pair is a text database: six table slots at 8000h, 27 arrays of text words, and the texts they point at. The tail from BE5Fh is the same glyph-list data that bank 35h carries.
; Box texts use the text grammar documented in bank_30_31.asm. Other classes in this pair:
; word_XXXX  dictionary strings (table_b3fa), FFh-ended tile strings drawn by blit_caa3 for the macro codes of the text engine.
; str_XXXX   list_blit strings: tile ids, FEh new row, F8h escape, FFh end.
; lmmm_XXXX  list_lmmm lists: X, Y, tile ids, FEh then a new X, Y, FFh end.

; 8000h. Six words read by fixed address from banks 1-3: 8000h a table list_kind2 indexes by D, 8002h a table blit_16 indexes by actor.field_11, 8004h a table blit_caa3 indexes by A, 8006h and 8008h two texts (blit_two, blit_08), 800Ah a table blit_two and blit_c94 index by A.
slots_8000:
	defw table_877c
	defw table_81e1
	defw table_b3fa
	defw str_b1d9
	defw str_b1e4
	defw table_b24e
; 800Ch. 27 words, one array per slot. Bank 09 steps its E044h counter through the array with go_42 (3 bytes a record).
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
; 8042h. Five words. 8042h is the table word_d706 indexes by D706h; 8044h and 804Ah are texts and 8046h and 8048h are tables of words.
slots_8042:
	defw table_b487
	defw lmmm_b4ad
	defw table_b4d9
	defw table_b4fe
	defw lmmm_b4c6
; 804Ch. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h.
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
; 806Ah. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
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
; 8077h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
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
; 80B1h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 001h				; tag
list_80b2:
	defw text_a73a
	defb 0ffh
; 80B5h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 001h				; tag
list_80b6:
	defw text_a746
	defb 001h
	defw text_a753
	defb 0ffh
; 80BCh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 001h				; tag
list_80bd:
	defw text_a878
	defb 0ffh
; 80C0h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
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
; 80E2h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 001h				; tag
list_80e3:
	defw text_a9f9
	defb 001h
	defw text_aa62
	defb 0ffh
; 80E9h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 001h				; tag
list_80ea:
	defw text_aa8d
	defb 020h
	defw text_aacf
	defb 0ffh
; 80F0h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 001h				; tag
list_80f1:
	defw text_9fa9
	defb 001h
	defw text_9fb2
	defb 001h
	defw text_9fc2
	defb 0ffh
; 80FAh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_80fb:
	defw text_9fea
	defb 001h
	defw text_9ffc
	defb 0ffh
; 8101h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_8102:
	defw text_a017
	defb 0ffh
; 8105h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_8106:
	defw text_a036
	defb 0ffh
; 8109h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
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
; 812Bh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_812c:
	defw text_a1d3
	defb 0ffh
; 812Fh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_8130:
	defw text_a1dd
	defb 001h
	defw text_a1ec
	defb 0ffh
; 8136h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_8137:
	defw text_a20a
	defb 001h
	defw text_a21b
	defb 0ffh
; 813Dh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_813e:
	defw text_a295
	defb 0ffh
; 8141h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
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
; 8175h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_8176:
	defw text_aea9
	defb 001h
	defw text_aecb
	defb 0ffh
; 817Ch. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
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
; 818Fh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_8190:
	defw text_aae9
	defb 0ffh
; 8193h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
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
; 81C1h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_81c2:
	defw text_ac44
	defb 001h
	defw text_ac6a
	defb 001h
	defw text_ac7c
	defb 0ffh
; 81CBh. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 002h				; tag
list_81cc:
	defw text_9cb9
	defb 060h
	defw text_9ccf
	defb 0ffh
; 81D2h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
	defb 060h				; tag
list_81d3:
	defw text_9cd9
	defb 0ffh
; 81D6h. Array of 3-byte records: a text word and a byte (01h more follow, FFh the last). go_42 indexes it by E044h; the byte before it is a tag.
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
	defb 0dch
	text "スイコウの"
	defb kanji,034h
	text "はつめたいからながく"
	defb newline                    ; next row
	defb kanji,049h
	text "っているとカゼひくよ"
	defb end_delay                  ; close the box after a delay
; 8247h. Box text.
text_8247:
	defb 0dch
	text "おにいちゃん、あのブロンドのおね"
	defb newline                    ; next row
	text "ぇちゃんとトモダチ？"
	defb end_delay                  ; close the box after a delay
; 8264h. Box text.
text_8264:
	defb 0dch
	text "このスイコウはジェット"
	defb kanji,034h
	text "リュウで"
	defb newline                    ; next row
	text "むこうのビルとつながってるんだっ"
	defb newline                    ; next row
	text "て"
	defb end_delay                  ; close the box after a delay
; 828Ah. Box text.
text_828a:
	defb 0dch
	text "かた"
	defb kanji,067h
	text "のおじちゃんにミドリのフク"
	defb newline                    ; next row
	text "の"
	defb kanji,052h
	text "がきたらつたえてくれって・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "おねえちゃんはここにはいない"
	defb newline                    ; next row
	text "って"
	defb end_delay                  ; close the box after a delay
; 82C0h. Box text.
text_82c0:
	defb 003h                       ; type 3 (slow)
	defb 0dch
	text "スイコウの"
	defb kanji,007h
	text "にね。。。"
	defb newline                    ; next row
	text "ふるい"
	defb kanji,045h
	defb kanji,007h
	defb kanji,034h
	defb kanji,04bh
	text "があるんだってさ"
	defb end_delay                  ; close the box after a delay
; 82E3h. Box text.
text_82e3:
	defb 0dch
	text "ながれにさからってはいけない"
	defb newline                    ; next row
	text "って、かた"
	defb kanji,067h
	text "のおじちゃんが・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ながれに"
	defb kanji,033h
	text "をまかせると"
	defb kanji,018h
	text "えなか"
	defb newline                    ; next row
	text "ったものが"
	defb kanji,018h
	text "えてくるって。。。"
	defb newline                    ; next row
	text "なんのことかわかる？"
	defb end_delay                  ; close the box after a delay
; 8331h. Box text that no traced table points at. It follows the text before it.
unrefd_8331:
	text "なんのことかわかる？"
	defb end_delay                  ; close the box after a delay
; 833Ch. Box text that no traced table points at. It follows the text before it.
unrefd_833c:
	text "なんのことかわかる？"
	defb end_delay                  ; close the box after a delay
; 8347h. Box text.
text_8347:
	defb 0dch
	text "ここから、"
	defb kanji,036h
	defb kanji,062h
	text "のところに"
	defb kanji,057h
	defb kanji,05ch
	text "のシ"
	defb newline                    ; next row
	text "イク"
	defb kanji,02dh
	text "があるの"
	defb end_delay                  ; close the box after a delay
; 8366h. Box text.
text_8366:
	defb 0dch
	text "ここはね、"
	defb kanji,06bh
	text "になるとジカハツデン"
	defb newline                    ; next row
	text "なんだ・だからデンリョクのいるレ"
	defb newline                    ; next row
	text "ーザーフェンスはきえるんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そうなったらボクらも"
	defb kanji,046h
	text "であそべる"
	defb newline                    ; next row
	text "んだ・"
	defb kanji,018h
	text "つかるとおこられるけど"
	defb end_delay                  ; close the box after a delay
; 83BCh. Box text.
text_83bc:
	defb 0dch
	text "かた"
	defb kanji,067h
	text "のおじちゃんはボクらのおや"
	defb newline                    ; next row
	text "がわりさ・おじちゃんは"
	defb kanji,044h
	defb kanji,052h
	text "がきら"
	defb newline                    ; next row
	text "いなんだ"
	defb end_delay                  ; close the box after a delay
; 83E7h. Box text.
text_83e7:
	defb 0dch
	defb kanji,06bh
	text "、ふくろうがなくから。。。"
	defb newline                    ; next row
	text "こわくてねむれないの"
	defb end_delay                  ; close the box after a delay
; 8403h. Box text.
text_8403:
	defb 0dch
	text "そこのベランダはパラシュートこう"
	defb newline                    ; next row
	text "か"
	defb kanji,06fh
	text "につくられたんだよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "でもハングライダーだったら。。。"
	defb newline                    ; next row
	text "もっととおくへいけるだろうなぁ"
	defb end_delay                  ; close the box after a delay
; 8444h. Box text.
text_8444:
	defb 0dch
	text "この"
	defb kanji,03eh
	text "までこの"
	defb kanji,050h
	text "にベランダがあっ"
	defb newline                    ; next row
	text "たんだけど"
	defb kanji,07dh
	defb kanji,07ch
	text "がうめられたんだ"
	defb end_delay                  ; close the box after a delay
; 846Ah. Box text.
text_846a:
	defb 0dch
	text "この"
	defb kanji,050h
	text "にミドリのパイナップルみ"
	defb newline                    ; next row
	text "たいなものがいっぱいあったんだけ"
	defb newline                    ; next row
	text "ど"
	defb end_delay                  ; close the box after a delay
; 848Fh. Box text.
text_848f:
	defb 0dch
	text "ギブ。ミー。キョコレート！"
	defb newline                    ; next row
	text "にいちゃん、B1レーションもって"
	defb newline                    ; next row
	text "ない？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "B1レーションにチョコレートがは"
	defb newline                    ; next row
	text "いってるんだ"
	defb end_delay                  ; close the box after a delay
; 84CBh. Box text that no traced table points at. It follows the text before it.
unrefd_84cb:
	text "いってるんだ"
	defb end_delay                  ; close the box after a delay
; 84D2h. Box text.
text_84d2:
	defb 0dch
	defb kanji,02ch
	defb kanji,06eh
	defb kanji,02dh
	text "の"
	defb kanji,046h
	text "はネズミがおおいんだ・"
	defb newline                    ; next row
	text "ネズミはスになんでももちこんじゃ"
	defb newline                    ; next row
	text "うんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "だからネズミよけにノウリュウサン"
	defb newline                    ; next row
	text "をおいてあるんだってさ"
	defb end_delay                  ; close the box after a delay
; 851Bh. Box text.
text_851b:
	defb 0dch
	text "ここはそこなしぬまだからちかづく"
	defb newline                    ; next row
	text "と"
	defb kanji,011h
	text "ないんだって・"
	defb newline                    ; next row
	text "けど。。ボクたしかに"
	defb kanji,018h
	text "たんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,044h
	text "きなトラックがこの"
	defb kanji,02eh
	text "を"
	defb kanji,07dh
	text "ってい"
	defb newline                    ; next row
	text "くのを・しんじてくれる？"
	defb end_delay                  ; close the box after a delay
; 856Ah. Box text.
text_856a:
	defb 0dch
	text "ここからよくトラックがではいりし"
	defb newline                    ; next row
	text "てるよ"
	defb end_delay                  ; close the box after a delay
; 8580h. Box text.
text_8580:
	defb 0dch
	text "タイクウミサイル、スティンガー"
	defb newline                    ; next row
	text "だろっ？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "この"
	defb kanji,03eh
	text "、"
	defb kanji,03ah
	text "シャにソウビするとかな"
	defb newline                    ; next row
	text "んかで、ザンジバービルの1Fの"
	defb kanji,036h
	defb newline                    ; next row
	text "ガワのコウジョウにもってったよ"
	defb end_delay                  ; close the box after a delay
; 85CBh. Box text.
text_85cb:
	defb 002h                       ; type 2 (fast)
	defb 0dch
	text "わたし、ジュウをもった"
	defb kanji,052h
	text "、"
	defb newline                    ; next row
	defb kanji,044h
	text "きらい！！"
	defb end_delay                  ; close the box after a delay
; 85E4h. Box text.
text_85e4:
	defb 0dch
	text "ヒミツをおしえてあげる？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ナターシャねぇちゃんのね・"
	defb newline                    ; next row
	text "ブローチね。。サウナやレイトウコ"
	defb newline                    ; next row
	text "に"
	defb kanji,049h
	text "るとかたちがかわるのよ"
	defb end_delay                  ; close the box after a delay
; 8620h. Box text.
text_8620:
	defb 002h                       ; type 2 (fast)
	defb 0dch
	text "あっ、みつかっちゃった！"
	defb newline                    ; next row
	text "。。。かくれんぼしてたの"
	defb end_delay                  ; close the box after a delay
; 863Ch. Box text.
text_863c:
	defb 0dch
	text "ナターシャねえちゃんのロッカーは"
	defb newline                    ; next row
	text "いちばん"
	defb kanji,004h
	defb kanji,02eh
	text "よ・サウナから"
	defb kanji,02eh
	text "がっ"
	defb newline                    ; next row
	text "てきた"
	defb kanji,028h
	text "によく"
	defb kanji,018h
	text "たわ"
	defb end_delay                  ; close the box after a delay
; 866Fh. Box text.
text_866f:
	defb 0dch
	text "ここにはトイレがひとつしかないの"
	defb newline                    ; next row
	text "・このかいの"
	defb kanji,050h
	defb kanji,04ah
	text "にあるんだけど"
	defb newline                    ; next row
	text "。。。"
	defb kanji,06bh
	text "、こわくて"
	defb end_delay                  ; close the box after a delay
; 869Eh. Box text.
text_869e:
	defb 0dch
	text "このオクにマネキンの"
	defb kanji,012h
	text "タイさんが"
	defb newline                    ; next row
	text "いっぱいあるよ・"
	defb end_delay                  ; close the box after a delay
; 86BAh. Box text.
text_86ba:
	defb 0dch
	text "ここの"
	defb kanji,044h
	defb kanji,052h
	text "たちはコッカがかかると"
	defb newline                    ; next row
	text "キリツしてしまうんだ・"
	defb newline                    ; next row
	text "それがきまりなんだって"
	defb end_delay                  ; close the box after a delay
; 86E6h. Box text.
text_86e6:
	defb 0dch
	text "カゼをひいた"
	defb kanji,028h
	text "はイム"
	defb kanji,02ah
	text "にいってク"
	defb newline                    ; next row
	text "スリをもらえばいいんだ"
	defb end_delay                  ; close the box after a delay
; 8706h. Box text that no traced table points at. It follows the text before it.
unrefd_8706:
	defb 0dch
	defb kanji,06bh
	text "でも"
	defb kanji,018h
	text "えるソウガンキョウってし"
	defb newline                    ; next row
	text "ってる？"
	defb end_delay                  ; close the box after a delay
; 871Fh. Box text.
text_871f:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "ん？。。。"
	defb newline                    ; next row
	text "ハトの"
	defb kanji,041h
	text "にカミがしばってあるぞ"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "HELP！ WIS、0HI0"
	defb newline                    ; next row
	text "KIO MARV。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "Hだけが"
	defb kanji,055h
	defb kanji,05dh
	text "じ？"
	defb newline                    ; next row
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "のでん"
	defb kanji,019h
	text "なのか？"
	defb newline                    ; next row
	text "なんの"
	defb kanji,002h
	defb kanji,063h
	text "だろうか？"
	defb end_delay                  ; close the box after a delay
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
	defb 003h                       ; type 3 (slow)
	defb 07dh
	text "ふふ。。。おろかな、"
	defb newline                    ; next row
	text "FOX HOUNDER！"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07dh
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "はここにはいないっ！"
	defb newline                    ; next row
	text "こんな"
	defb kanji,07fh
	text "っぽいハッシンキでだまそ"
	defb newline                    ; next row
	text "うとはFOX HOUNDもソウト"
	defb newline                    ; next row
	text "ウ、ジダイおくれだな"
	defb end_key                    ; wait for a key, then close the box
; 8807h. Box text.
text_8807:
	defb 0d5h
	text "オレはBLACK COLOR"
	defb newline                    ; next row
	text "NASAのタイチキュウ"
	defb kanji,00dh
	text "カンキョ"
	defb newline                    ; next row
	text "ウトクシュブタイ"
	defb kanji,030h
	defb kanji,033h
	text "・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,035h
	defb kanji,00ch
	text "ーのハイテクフセイキ"
	defb kanji,03ah
	text "ブタイ"
	defb newline                    ; next row
	text "、FOX HOUNDとやらのジツ"
	defb newline                    ; next row
	text "リョクを"
	defb kanji,018h
	text "せてもらおうか！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "こいっ！FOX HOUNDER"
	defb end_key                    ; wait for a key, then close the box
; 887Bh. Box text.
text_887b:
	defb 003h                       ; type 3 (slow)
	defb 0d5h
	text "。。。SNAKE"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "だれだ？。。なぜ、"
	defb kanji,066h
	defb kanji,03eh
	text "を"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d5h
	text "オ、オレだ。。。シュナイダー・"
	defb newline                    ; next row
	text "カイル。シュナイダーだ・"
	defb newline                    ; next row
	text "おぼえているか？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 076h
	text "シュナイダー？"
	defb newline                    ; next row
	text "。。。あのOUTER HEAVE"
	defb newline                    ; next row
	text "Nのレジスタンスだった？"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "しかし、あの"
	defb kanji,028h
	text "。。。ヤツらにころ"
	defb newline                    ; next row
	text "されたはず"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d5h
	text "SNAKE、"
	defb newline                    ; next row
	text "お"
	defb kanji,03eh
	text "もまだあまいな・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "オレがころされかけたのはヤツら"
	defb newline                    ; next row
	text "にではない、お"
	defb kanji,03eh
	text "らとお"
	defb kanji,03eh
	text "らの"
	defb newline                    ; next row
	text "クニにだ"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "シュナイダー？イミがわからん"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d5h
	text "。。。SNAKE、お"
	defb kanji,03eh
	text "がメタル。"
	defb newline                    ; next row
	text "ギアをハカイしたあと、"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "NATO"
	defb kanji,016h
	text "による"
	defb kanji,044h
	text "キボなOUTE"
	defb newline                    ; next row
	text "R HEAVENバクゲキがおこな"
	defb newline                    ; next row
	text "われた・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "レジスタンスであったわれわれも"
	defb newline                    ; next row
	text "OUTER HEAVENの"
	defb kanji,051h
	text "コド"
	defb newline                    ; next row
	text "モも。。。みんな"
	defb kanji,018h
	text "すてられた・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "カレらはモウカの"
	defb kanji,046h
	text "でにげまとい"
	defb newline                    ; next row
	text "。。。のたれ"
	defb kanji,024h
	text "んでいった"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "そんな、ばかな。。。"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d5h
	text "もともとOUTER HEAVEN"
	defb newline                    ; next row
	text "のコドモたちは"
	defb kanji,035h
	defb kanji,00ch
	text "カッコクからあ"
	defb newline                    ; next row
	text "つめられた"
	defb kanji,03ah
	text "ソウコジやナンミンだ"
	defb newline                    ; next row
	text "・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ヤツらにとってカレらのようなコド"
	defb newline                    ; next row
	text "モたちはふれたくはないソンザイだ"
	defb newline                    ; next row
	text "った。。。"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "。。。まさか"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d5h
	text "お"
	defb kanji,03eh
	text "らも"
	defb kanji,059h
	text "じだ・"
	defb newline                    ; next row
	text "いずれわすれられる。。。"
	defb newline                    ; next row
	text "しかし、あの"
	defb kanji,052h
	text "は。。。"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "あ。の。"
	defb kanji,052h
	text "。。。？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d5h
	text "にげまとうわれわれを"
	defb kanji,014h
	text "ってくれた"
	defb newline                    ; next row
	text "のは。。。あのお"
	defb kanji,060h
	text "・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "あの"
	defb kanji,052h
	text "はわれわれのしたことをゆる"
	defb newline                    ; next row
	text "してくれた"
	defb kanji,02eh
	text "、われわれにあたらし"
	defb newline                    ; next row
	text "いトチやカゾクをあたえてくれた"
	defb newline                    ; next row
	text "。。。"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 076h
	text "あの"
	defb kanji,052h
	text "。。。もしや？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d5h
	text "SNAKE、"
	defb kanji,01ch
	text "にお"
	defb kanji,03eh
	text "もわかる・"
	defb newline                    ; next row
	text "あの"
	defb kanji,052h
	text "のすばらしさが。。。"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d5h
	text "SNAKE。。。お"
	defb kanji,03eh
	text "にはかりはあ"
	defb newline                    ; next row
	text "ってこそうらみはない・"
	defb newline                    ; next row
	defb kanji,054h
	defb kanji,023h
	text "の"
	defb kanji,02fh
	defb kanji,02dh
	text "をおしえてやろう・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "あの"
	defb kanji,052h
	text "のイシにさからうことではな"
	defb newline                    ; next row
	text "い。。。"
	defb kanji,054h
	defb kanji,023h
	text "のカンキンされている"
	defb newline                    ; next row
	text "ドクボウのみはりをさがすんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "その"
	defb kanji,04fh
	text "をビコウすれば。。。ドクボ"
	defb newline                    ; next row
	text "ウへたどりつける・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,04fh
	text "のトクチョウはグリーンベレーを"
	defb newline                    ; next row
	text "かぶっている・1Fにいるはずだ・"
	defb newline                    ; next row
	text "いいか。。グリーンベレーだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "グリーンベレーの"
	defb kanji,04fh
	text "をビコウしろ！"
	defb newline                    ; next row
	defb end_key                    ; wait for a key, then close the box
; 8BDAh. Box text.
text_8bda:
	defb 0d7h
	text "ひさしぶりのキャクジンか？"
	defb newline                    ; next row
	text "。。。いいところに"
	defb kanji,070h
	text "たぜ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "これからひとっぱしりしようとおも"
	defb newline                    ; next row
	text "っていたところだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "オレはRUNNING MAN"
	defb newline                    ; next row
	defb kanji,035h
	defb kanji,00ch
	text "ーシュン"
	defb kanji,041h
	text "なヨウヘイだ・"
	defb newline                    ; next row
	text "オレの"
	defb kanji,041h
	text "についてこれるかな？"
	defb wait_type,002h             ; type 2 (fast)
	defb 0d7h
	defb kanji,018h
	text "てろっ！！"
	defb end_delay                  ; close the box after a delay
; 8C4Eh. Box text.
text_8c4e:
	defb 003h                       ; type 3 (slow)
	defb 0d7h
	text "。。。ハァ。。ハァ。。。どうだ？"
	defb newline                    ; next row
	text "はやいだろう？"
	defb newline                    ; next row
	text "そろそろホンバンといこうかっ！"
	defb end_delay                  ; close the box after a delay
; 8C79h. Box text.
text_8c79:
	defb 0d7h
	text "きこえるか。。。この"
	defb kanji,006h
	text "・"
	defb newline                    ; next row
	text "シンケイガスだ・"
	defb newline                    ; next row
	text "ガスにおかされる"
	defb kanji,03eh
	text "におれを"
	defb newline                    ; next row
	text "たおせばお"
	defb kanji,03eh
	text "はたすかる"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,028h
	defb kanji,069h
	text "のショウブだ。。いくぞっ！"
	defb end_delay                  ; close the box after a delay
; 8CBFh. Box text.
text_8cbf:
	defb 003h                       ; type 3 (slow)
	defb 0d7h
	text "。。オレの。。オレのはやさをサカ"
	defb newline                    ; next row
	text "テにとるとは？"
	defb newline                    ; next row
	text "お"
	defb kanji,03eh
	text "の"
	defb kanji,066h
	text "は？"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "SNAKE。。。"
	defb newline                    ; next row
	text "SOLID SNAKE"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d7h
	text "。。。SNAKE？"
	defb newline                    ; next row
	text "チータがヘビにまけた。。"
	defb newline                    ; next row
	text "なぜ？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 076h
	text "。。。"
	defb kanji,024h
	text "にいそいだんだろう？"
	defb end_delay                  ; close the box after a delay
; 8D27h. Box text.
text_8d27:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "こ、これは？"
	defb newline                    ; next row
	text "。。。ブービー。トラップ？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d8h
	text "その"
	defb kanji,07dh
	text "りだ・"
	defb newline                    ; next row
	text "キツネを"
	defb kanji,038h
	text "けどるトラップさ・"
	defb newline                    ; next row
	text "FOX HOUNDER！"
	defb end_delay                  ; close the box after a delay
; 8D64h. Box text.
text_8d64:
	defb 0d8h
	text "おれはRED BLASTER"
	defb newline                    ; next row
	text "これで"
	defb kanji,057h
	text "けまい・おれのグレネード"
	defb newline                    ; next row
	text "でゆっくりリョウリしてやろう"
	defb end_delay                  ; close the box after a delay
; 8D95h. Box text.
text_8d95:
	defb 0dah
	text "まってたぞ・SNAKE！"
	defb newline                    ; next row
	text "おれはPREDATOR・"
	defb newline                    ; next row
	text "ジャングル"
	defb kanji,04eh
	text "でのアンブッシュでは"
	defb newline                    ; next row
	text "おれの"
	defb kanji,004h
	text "にでるものはいない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,072h
	defb kanji,05ch
	text "のヘビかどうかためしてやる"
	defb end_delay                  ; close the box after a delay
; 8DE4h. Box text.
text_8de4:
	defb 0d9h
	text "おれたちはみっ"
	defb kanji,02ah
	defb kanji,03ch
	defb kanji,06ah
	text "のアンサ"
	defb newline                    ; next row
	text "ツブタイULTRABOX"
	defb newline                    ; next row
	text "だ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,044h
	text "トウリョウおかかえのゴクヒ"
	defb newline                    ; next row
	text "チームだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "おれたちにリョウリされること"
	defb newline                    ; next row
	text "をホコリにおもえ"
	defb end_delay                  ; close the box after a delay
; 8E35h. Box text.
text_8e35:
	defb 07eh
	text "あっ！。。。SNAKE・"
	defb newline                    ; next row
	text "ておくれじゃ。。。たった"
	defb kanji,01ch
	text "、イキ"
	defb newline                    ; next row
	text "をひきとったよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "シンゾウがもたんかったんじゃ"
	defb end_delay                  ; close the box after a delay
; 8E6Dh. Box text.
text_8e6d:
	defb 076h
	text "ん？クビスジにアザが？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07eh
	text "シンパイせんでもいい、SNAKE"
	defb newline                    ; next row
	text "マルフが"
	defb kanji,024h
	text "んでもOILIXの"
	defb newline                    ; next row
	text "セッケイズは"
	defb kanji,044h
	text "ジョウブじゃ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "マルフは"
	defb kanji,06fh
	defb kanji,031h
	text "ぶかい"
	defb kanji,04fh
	text "、マンイチ"
	defb newline                    ; next row
	text "の"
	defb kanji,028h
	text "のためにセッケイズをのこしと"
	defb newline                    ; next row
	text "る・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ヤツはゲーム。マニアとしても"
	defb kanji,06dh
	defb kanji,066h
	defb newline                    ; next row
	text "じゃった・"
	defb newline                    ; next row
	defb kanji,036h
	text "がわからマイツキ、コジンユニュ"
	defb newline                    ; next row
	text "ウしとったホドじゃ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ヤツはスウジツ"
	defb kanji,03eh
	text "、ゲームのカート"
	defb newline                    ; next row
	text "リッジのキバンにマイクロフィルム"
	defb newline                    ; next row
	text "をかくしたらしい・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "コナミというニホンのゲームメーカ"
	defb newline                    ; next row
	text "ーのMSXカートリッジらしい"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "MSXといえば"
	defb kanji,035h
	defb kanji,00ch
	text "ーのハードすう"
	defb newline                    ; next row
	text "をほこるパソコン。ハードじゃない"
	defb newline                    ; next row
	text "か"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07eh
	text "そのカートリッジをそこのロッカー"
	defb newline                    ; next row
	text "にしまったらしいのじゃ"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "カギは？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07eh
	text "ない。。。ロをわらなかった・"
	defb newline                    ; next row
	text "いや。。。なにもきいておらん！"
	defb end_delay                  ; close the box after a delay
; 8FC4h. Box text.
text_8fc4:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "そんなところかのう・SNAKE"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07eh
	text "わしは。。。きみらの"
	defb kanji,035h
	defb kanji,00ch
	text "にわしの"
	defb newline                    ; next row
	text "すべてをかけていたんじゃ・"
	defb newline                    ; next row
	text "そのためにすみなれたクニをすて"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "じゃがきみらはわしをバトウし、こ"
	defb newline                    ; next row
	text "とごとくヒナンした・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わしは。。。METAL GEAR"
	defb newline                    ; next row
	text "をカンセイさせたかったのじゃ！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わしのロボットロジーのすべてをこ"
	defb newline                    ; next row
	text "いつに・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "じゃがきみらの"
	defb kanji,039h
	defb kanji,029h
	text "かたちはSDI"
	defb newline                    ; next row
	text "やNEDW、ブレインボムなんぞに"
	defb newline                    ; next row
	text "しかキョウミをしめさなかった！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わしは"
	defb kanji,04ah
	defb kanji,036h
	text "のカガクジョウホウをな"
	defb newline                    ; next row
	text "がしながら。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "METAL GEARのカイリョウ"
	defb newline                    ; next row
	text "をつづけた・ザンジバーランドのエ"
	defb newline                    ; next row
	text "ンジョをうけながら"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "ペトロビッチ・"
	defb newline                    ; next row
	text "お"
	defb kanji,03eh
	text "がマルフ"
	defb kanji,054h
	defb kanji,023h
	text "を？"
	defb wait_type,002h             ; type 2 (fast)
	defb 07eh
	text "そうじゃ・どうしてもOILIXの"
	defb newline                    ; next row
	text "セッケイズをわたそうとせんからじ"
	defb newline                    ; next row
	text "ゃ！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ナターシャがハシで"
	defb kanji,024h
	text "んだのも。。"
	defb newline                    ; next row
	text "わしが"
	defb kanji,045h
	defb kanji,007h
	defb kanji,034h
	defb kanji,04bh
	text "でFOXに"
	defb kanji,07bh
	defb kanji,071h
	text "した"
	defb newline                    ; next row
	text "からじゃ"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "あの"
	defb kanji,028h
	text "のトイレ！。。。"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07eh
	text "SNAKE・マルフから、いやナタ"
	defb newline                    ; next row
	text "ーシャからあずかったマルフのロッ"
	defb newline                    ; next row
	text "カーのカギをわたせ！！"
	defb end_delay                  ; close the box after a delay
; 9182h. Box text.
text_9182:
	defb 07eh
	text "ス、スネーク。。。。"
	defb wait_type,003h             ; type 3 (slow)
	defb 07eh
	text "SNAKE。。ヤツがこのままお"
	defb kanji,03eh
	defb newline                    ; next row
	text "を"
	defb kanji,018h
	text "のがすはずはない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "あれを。。METALをつかうはず"
	defb newline                    ; next row
	text "じゃ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ム、ムスメのエレンへの。。。"
	defb newline                    ; next row
	text "プレゼントじゃ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "あれのハカイ"
	defb kanji,060h
	defb kanji,061h
	text "を。。おしえてや"
	defb newline                    ; next row
	text "る"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 076h
	text "シンガタMETAL GEARのハ"
	defb newline                    ; next row
	text "カイ"
	defb kanji,060h
	defb kanji,061h
	text "だな？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07eh
	text "わしは"
	defb kanji,031h
	text "の"
	defb kanji,046h
	text "の"
	defb kanji,04ah
	defb kanji,036h
	text "のカベをこえる"
	defb newline                    ; next row
	text "ことはできんかった。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "じゃが、ムスメはちがう・"
	defb newline                    ; next row
	defb kanji,04ah
	text "がわにのこしてきたエレンのため"
	defb newline                    ; next row
	text "に。。。SNAKE"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "METAL GEARのハカイ"
	defb kanji,060h
	defb kanji,061h
	defb newline                    ; next row
	text "は？"
	defb wait_type,003h             ; type 3 (slow)
	defb 07eh
	text "ソウコウのうすいキャクブにグレネ"
	defb newline                    ; next row
	text "ードを。。。"
	defb newline                    ; next row
	text "これ"
	defb kanji,003h
	defb kanji,00dh
	text "の"
	defb kanji,060h
	defb kanji,061h
	text "ではハカイできん・"
	defb newline                    ; next row
	defb kanji,041h
	text "に。。。グレネードを・"
	defb end_key                    ; wait for a key, then close the box
; 92AEh. Box text.
text_92ae:
	defb 0deh
	text "こっちだ、SNAKE！"
	defb end_key                    ; wait for a key, then close the box
; 92BBh. Box text.
text_92bb:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "BIG BOSS。。。"
	defb kanji,038h
	text "きていたのか"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d4h
	text "SNAKE。。。"
	defb newline                    ; next row
	text "ようこそザンジバーランドへ。。。"
	defb newline                    ; next row
	text "やはりもどってきたな・わたしのもとへ"
	defb end_key                    ; wait for a key, then close the box
; 92FFh. Box text.
text_92ff:
	defb 076h
	text "オレは3"
	defb kanji,053h
	defb kanji,069h
	text "とりついているアクムをはらいに"
	defb newline                    ; next row
	text "きた・"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d4h
	text "アクム？はらえやせんよ・ SNAKE、"
	defb newline                    ; next row
	text "。。。いちど、"
	defb kanji,03ah
	text "トウのカイカン、テンション"
	defb newline                    ; next row
	text "を"
	defb kanji,063h
	text "わったものはー"
	defb kanji,038h
	text "。。。"
	defb kanji,03ah
	defb kanji,02fh
	text "に"
	defb kanji,033h
	text "をおくこ"
	defb newline                    ; next row
	text "とになる・"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d4h
	text "いちど、ヒョウシュツした"
	defb kanji,03ah
	text "トウホンノウは2"
	defb newline                    ; next row
	text "ドとねむることはないのだ・よりキョウレツな"
	defb newline                    ; next row
	text "テンションがほしくなる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "このどうしようもないカンカク。。。ヨウヘイ"
	defb newline                    ; next row
	text "であるお"
	defb kanji,03eh
	text "ならよくわかるはず・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "おまえたちのヨッキュウをユイイツ、みたして"
	defb newline                    ; next row
	text "くれるものはケンリョクでもカネでも、SEX"
	defb newline                    ; next row
	text "でもない・"
	defb newline                    ; next row
	text "ただひとつ。。。WAR（"
	defb kanji,03ah
	text "ソウ）だ！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わたしはお"
	defb kanji,03eh
	text "らにその"
	defb kanji,02fh
	text "をあたえているのだよ"
	defb newline                    ; next row
	text "お"
	defb kanji,03eh
	text "らの"
	defb kanji,038h
	text "きがいをな・"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "ギゼン"
	defb kanji,01ah
	text "きどりか？ BIG BOSS"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d4h
	text "お"
	defb kanji,03eh
	text "もあのこどもたちを"
	defb kanji,018h
	text "ただろう？"
	defb newline                    ; next row
	defb kanji,035h
	defb kanji,00ch
	text "カッコクで"
	defb kanji,038h
	text "まれた"
	defb kanji,03ah
	text "ソウギセイ"
	defb kanji,01ah
	text "・"
	defb newline                    ; next row
	text "そして"
	defb kanji,025h
	text "の"
	defb kanji,03ah
	text "ソウをになう"
	defb kanji,03ah
	defb kanji,023h
	text "のたまごたち"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,03ah
	text "ソウをユウハツさせ、シエンし、ギセイ"
	defb kanji,01ah
	text "を"
	defb newline                    ; next row
	defb kanji,038h
	text "み。。。キュウゴ、クンレンして。。。ふた"
	defb newline                    ; next row
	text "たび"
	defb kanji,03ah
	defb kanji,02fh
	text "にフィードバックさせる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "じつに"
	defb kanji,01bh
	defb kanji,073h
	defb kanji,048h
	text "なシステムだ・この"
	defb kanji,035h
	text "にあらそい"
	defb newline                    ; next row
	text "はたえることはない・ われわれのモクヒョウ"
	defb newline                    ; next row
	text "。。。"
	defb kanji,038h
	text "きがいも・"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "ショクにあぶれることはない。。とでもいいた"
	defb newline                    ; next row
	text "いのか！"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d4h
	text "わたしもお"
	defb kanji,03eh
	text "も、"
	defb kanji,03ah
	defb kanji,02fh
	text "でこそキショウカチだが"
	defb newline                    ; next row
	text "クニへかえればブキヨウなデクだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "われわれのキゲンをとりにくるのは、せいぜい"
	defb newline                    ; next row
	defb kanji,07fh
	text "っぽいシュウカンシのジャーナリストくらい"
	defb newline                    ; next row
	text "だろうて・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "お"
	defb kanji,03eh
	text "もわたしも"
	defb kanji,03ah
	defb kanji,02fh
	text "で、のたれ"
	defb kanji,024h
	text "ぬまでここに"
	defb newline                    ; next row
	text "のこるしかないのだ・"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "。。。オレの"
	defb kanji,03ah
	text "いは、ただひとつ・キサマから"
	defb newline                    ; next row
	text "ジユウになるために、アクムをはらうために、"
	defb newline                    ; next row
	text "。。。BIG BOSS、キサマをたおす！"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d4h
	text "どちらがかってもわれわれのたたかいはおわら"
	defb newline                    ; next row
	text "ない・ ハイ"
	defb kanji,01ah
	text "は"
	defb kanji,03ah
	defb kanji,02fh
	text "からカイホウされるが、"
	defb newline                    ; next row
	text "ショウ"
	defb kanji,01ah
	text "は"
	defb kanji,03ah
	defb kanji,02fh
	text "にのこる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "そして、"
	defb kanji,038h
	text "きのこった"
	defb kanji,01ah
	text "は"
	defb kanji,024h
	text "ぬまで"
	defb kanji,03ah
	defb kanji,023h
	text "として"
	defb newline                    ; next row
	defb kanji,052h
	defb kanji,038h
	text "をまっとうするのだ・"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "レイガイもある・"
	defb newline                    ; next row
	text "オレは。。"
	defb kanji,052h
	defb kanji,038h
	text "をあいしている・"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d4h
	text "SNAKE、わかった・"
	defb newline                    ; next row
	text "わたしがキサマをクノウからカイホウしてやろ"
	defb newline                    ; next row
	text "う・もとジョウカンのよしみだ"
	defb newline                    ; next row
	text "。。。らくにしてやる・"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "もうあんたのせわにはならん！"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 0d4h
	text "ほう？。。。その"
	defb kanji,043h
	text "で、ブキもなしに。。。"
	defb newline                    ; next row
	text "このわたしに？"
	defb newline                    ; next row
	text "ショウサンがあるというのか！？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 076h
	text "さいごまでけっしてあきらめない・ いかなる"
	defb newline                    ; next row
	text "キュウチでもセイコウをイメージする・"
	defb newline                    ; next row
	text "。。。あんたのことばだ・"
	defb wait_type,002h             ; type 2 (fast)
	defb 0d4h
	text "わたしも"
	defb kanji,028h
	text "にはあやまりをおかす・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "SNAKEっ！"
	defb newline                    ; next row
	text "。。。こんどこそさいごのたたかいだ・"
	defb newline                    ; next row
	text "イッカイきりの。。。こいっ！！"
	defb end_key                    ; wait for a key, then close the box
; 9770h. Box text that no traced table points at. It follows the text before it.
unrefd_9770:
	defb 003h                       ; type 3 (slow)
	defb 0d4h
	text "SNAKE！！"
	defb end_delay                  ; close the box after a delay
; 977Ah. Box text that no traced table points at. It follows the text before it.
unrefd_977a:
	defb 003h                       ; type 3 (slow)
	defb 0d4h
	text "まだだ。。。まだまだ。。。"
	defb end_delay                  ; close the box after a delay
; 978Ah. Box text that no traced table points at. It follows the text before it.
unrefd_978a:
	defb 003h                       ; type 3 (slow)
	defb 0d4h
	text "SNAKE。。。まだだ。。"
	defb end_delay                  ; close the box after a delay
; 979Ah. Box text.
text_979a:
	defb 002h                       ; type 2 (fast)
	defb 07fh
	text "SNAKE！このMETAL GE"
	defb newline                    ; next row
	text "ARにハカイ"
	defb kanji,060h
	defb kanji,061h
	text "なぞないわ・"
	defb newline                    ; next row
	text "おいぼれ"
	defb kanji,00fh
	defb kanji,01ah
	text "のひとりよがりだ！"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "FOXか？。。。どこにいる？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07fh
	text "すぐ"
	defb kanji,00bh
	text "えるさ、SNAKE・"
	defb newline                    ; next row
	text "ショウメンのドアを"
	defb kanji,07dh
	text "ってこい！"
	defb end_delay                  ; close the box after a delay
; 9802h. Box text.
text_9802:
	defb 002h                       ; type 2 (fast)
	defb 07fh
	text "SNAKE！"
	defb newline                    ; next row
	text "オレも。。このMETAL GEA"
	defb newline                    ; next row
	text "Rもムカシとはちがう・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,072h
	defb kanji,05ch
	text "のキョウフとハイボクカンを"
	defb kanji,063h
	defb newline                    ; next row
	text "あわせてやる！"
	defb end_delay                  ; close the box after a delay
; 9844h. Box text.
text_9844:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "ここは？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07fh
	text "ケッチャクをつけるにはサイコウの"
	defb newline                    ; next row
	text "リングじゃないか"
	defb end_delay                  ; close the box after a delay
; 9866h. Box text.
text_9866:
	defb 07fh
	text "SNAKE・ひさしぶりだな。。。"
	defb newline                    ; next row
	text "このジライゲンの"
	defb kanji,046h
	text "で。。。スデで"
	defb newline                    ; next row
	text "どうだ？"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "チキン。ファイトか"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07fh
	text "FOX HOUNDサイコウのライ"
	defb newline                    ; next row
	text "バル・オレはおまえとやれる"
	defb kanji,028h
	text "を"
	defb kanji,031h
	defb newline                    ; next row
	text "まちにしていた！"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "FOX！キサマのくさりきったショ"
	defb newline                    ; next row
	text "ウネをたたききなおしてやるっ！"
	defb wait_type,002h             ; type 2 (fast)
	defb 07fh
	text "SNAKE！"
	defb newline                    ; next row
	text "FOXのショウゴウのとうとさをお"
	defb newline                    ; next row
	text "もいしれ！"
	defb end_key                    ; wait for a key, then close the box
; 990Ch. Box text.
text_990c:
	defb 07fh
	text "SNAKE。。。"
	defb newline                    ; next row
	text "どうやらFOXのショウゴウをゆずる"
	defb kanji,028h
	text "がきた"
	defb newline                    ; next row
	text "らしいな"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "FOX。。。なぜだ？"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07fh
	text "オレは。。お"
	defb kanji,03eh
	text "とちがって、フクザツな"
	defb kanji,076h
	defb kanji,02fh
	text "に"
	defb newline                    ; next row
	text "ある・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "BIG BOSSはお"
	defb kanji,03eh
	text "にとってはたんなるジ"
	defb newline                    ; next row
	text "ョウカンにすぎなかつたかもしれんが・"
	defb newline                    ; next row
	text "オレはカレに2ド、"
	defb kanji,065h
	text "を"
	defb kanji,014h
	text "われた・"
	defb newline                    ; next row
	text "ブタイに"
	defb kanji,049h
	text "るずっと"
	defb kanji,003h
	defb kanji,03eh
	text "のことだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "オレはベトナムでの2"
	defb kanji,035h
	text "だった。。。"
	defb newline                    ; next row
	defb kanji,075h
	defb kanji,028h
	text "、ハク"
	defb kanji,052h
	text "との2"
	defb kanji,035h
	text "はシュウ"
	defb kanji,03ah
	text "ゴもハクガイ"
	defb newline                    ; next row
	text "されキョウセイロウドウをしいられていたの"
	defb newline                    ; next row
	text "だ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "あの"
	defb kanji,052h
	text "はあのジゴクからオレを"
	defb kanji,014h
	text "ってくれた・"
	defb newline                    ; next row
	text "ここの"
	defb kanji,03dh
	defb kanji,001h
	text "たちのように。。。"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "2ド"
	defb kanji,067h
	text "はモザンビーク・"
	defb newline                    ; next row
	text "レモナ"
	defb kanji,012h
	text "としてゴウモンされていたところをた"
	defb newline                    ; next row
	text "すけられた・その"
	defb kanji,028h
	text "、オレはみみもはなもそが"
	defb newline                    ; next row
	text "れ。。。ひどいジョウタイだった"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "オンガエシのつもりか！！これが。。。"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07fh
	text "そうではない・オレは"
	defb kanji,03ah
	text "ソウがにくい・"
	defb newline                    ; next row
	text "ここのこどもたちのように・"
	defb newline                    ; next row
	text "だが。。。オレには"
	defb kanji,03ah
	text "ソウがヒツヨウだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "オレたちのような"
	defb kanji,03ah
	text "ソウやはイッパン"
	defb kanji,02bh
	defb kanji,00bh
	text "では"
	defb newline                    ; next row
	defb kanji,038h
	text "きてはいけない・オレたち、"
	defb kanji,03ah
	text "ソウやには"
	defb kanji,03ah
	defb newline                    ; next row
	defb kanji,02fh
	text "がヒツヨウなんだ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "BOSSはオレたちにたたかう"
	defb kanji,02fh
	text "をあたえてく"
	defb newline                    ; next row
	text "れる・もって"
	defb kanji,038h
	text "まれたトウソウホンノウをごま"
	defb newline                    ; next row
	text "かすことはできない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。オレは"
	defb kanji,03ah
	defb kanji,02fh
	text "で"
	defb kanji,038h
	text "まれて。。"
	defb kanji,03ah
	defb kanji,02fh
	text "で"
	defb kanji,024h
	text "ぬ・"
	defb newline                    ; next row
	text "SNAKE。。。オレたちはたたかうしか。。"
	defb newline                    ; next row
	text "たたかうしかない・"
	defb kanji,052h
	text "を。。まして、"
	defb kanji,051h
	text "をしあ"
	defb newline                    ; next row
	text "わせにすることなんぞ。。。できやしねぇ"
	defb wait_type,003h             ; type 3 (slow)
	defb 076h
	text "カノジョのことか。。。"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07fh
	text "オレにはダイイング。イン。アクションがに"
	defb kanji,01bh
	defb newline                    ; next row
	text "いだ"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 076h
	text "FOX、"
	defb kanji,07fh
	defb kanji,031h
	text "しろ・オレはけっしてお"
	defb kanji,03eh
	text "のよう"
	defb newline                    ; next row
	text "にはならん"
	defb wait_type,003h             ; type 3 (slow)
	defb 07fh
	text "そのことば。。。あの"
	defb kanji,035h
	text "へみやげにもっていく"
	defb newline                    ; next row
	text "。。。うまくやれよ、SNAKE・"
	defb newline                    ; next row
	text "。。。ファンのキタイをうらぎるなよ"
	defb wait_type,002h             ; type 2 (fast)
	defb 076h
	text "ファンのキタイ？！。。そうか！"
	defb newline                    ; next row
	text "FOXだったのか。。あのムセンは"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 07fh
	text "オレのわがままのダイショウさ。。。"
	defb newline                    ; next row
	text "さきにいくぜ・SNAKE"
	defb wait_type                  ; wait for a key, clear the box, continue
	defb 076h
	text "ひとりじゃないぜ、フランク・"
	defb newline                    ; next row
	text "むこうでナターシャがまっている"
	defb wait_type,003h             ; type 3 (slow)
	defb 07fh
	text "。。。ナターシャ。。。"
	defb wait_type,003h             ; type 3 (slow)
	defb 07fh
	text "。。。ありがとう。。。SNAKE"
	defb end_key                    ; wait for a key, then close the box
; 9C93h. Box text.
text_9c93:
	defb 002h                       ; type 2 (fast)
	defb 07fh
	text "SNAKE！"
	defb newline                    ; next row
	text "カートリッジはもらっていくぞ、"
	defb newline                    ; next row
	text "。。。やけ"
	defb kanji,024h
	text "ぬがいい！"
	defb end_delay                  ; close the box after a delay
; 9CB9h. Box text.
text_9cb9:
	defb 076h
	text "し、しまった！！"
	defb newline                    ; next row
	text "。。。タマがきれたっ！"
	defb end_delay                  ; close the box after a delay
; 9CCFh. Box text.
text_9ccf:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE？！"
	defb end_delay                  ; close the box after a delay
; 9CD9h. Box text.
text_9cd9:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "ヘリだわっ。。たすかったのよ！"
	defb end_delay                  ; close the box after a delay
; 9CEBh. Box text.
text_9ceb:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "クリスマスに"
	defb kanji,069h
	text "に"
	defb kanji,01bh
	text "うかな？"
	defb end_delay                  ; close the box after a delay
; 9CFDh. Box text.
text_9cfd:
	defb 003h                       ; type 3 (slow)
	defb 078h
	text "まだユウショクには"
	defb kanji,069h
	text "に"
	defb kanji,01bh
	text "うわ・"
	defb newline                    ; next row
	text "SNAKE"
	defb end_delay                  ; close the box after a delay
; 9D17h. Box text.
text_9d17:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "いこうか。。。"
	defb newline                    ; next row
	text "キリストはにげないさ"
	defb end_delay                  ; close the box after a delay
; 9D2Ch. Box text.
text_9d2c:
	defb 077h
	text "ごくろうだったな、SNAKE。。。"
	defb newline                    ; next row
	text "どうだ？"
	defb newline                    ; next row
	text "もういちど。。ブタイへもどらないか？"
	defb end_delay                  ; close the box after a delay
; 9D57h. Box text.
text_9d57:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。アクムははれた・オレはジユウだ"
	defb end_delay                  ; close the box after a delay
; 9D6Ch. Box text.
text_9d6c:
	defb 077h
	text "そうか。。。ザンネンだ・"
	defb newline                    ; next row
	text "ところであのカートリッジだが。。。"
	defb kanji,072h
	defb kanji,075h
	text "にマ"
	defb newline                    ; next row
	text "ルフ"
	defb kanji,054h
	defb kanji,023h
	text "ののこしたものなのか？？"
	defb end_delay                  ; close the box after a delay
; 9DA5h. Box text.
text_9da5:
	defb 078h
	text "カートリッジをあけてみたら？"
	defb end_delay                  ; close the box after a delay
; 9DB5h. Box text.
text_9db5:
	defb 076h
	text "そのヒツヨウはない・オレがもちかえったのは"
	defb newline                    ; next row
	text "まちがいなくマルフ"
	defb kanji,054h
	defb kanji,023h
	text "ののこしたカートリッ"
	defb newline                    ; next row
	text "ジだ・"
	defb newline                    ; next row
	text "そのままMSXにさしこんでみろ"
	defb end_delay                  ; close the box after a delay
; 9DF8h. Box text.
text_9df8:
	defb 077h
	text "わかった。。。よしっ"
	defb end_delay                  ; close the box after a delay
; 9E04h. Box text.
text_9e04:
	defb 003h                       ; type 3 (slow)
	defb 078h
	text "。。。なに？。。。なにもかわらないわ"
	defb end_delay                  ; close the box after a delay
; 9E19h. Box text.
text_9e19:
	defb 077h
	text "こ、これは。。。"
	defb newline                    ; next row
	text "そうか、SNAKEの"
	defb kanji,019h
	text "う"
	defb kanji,07dh
	text "りだっ！"
	defb newline                    ; next row
	text "これはまぎれもなくマルフ"
	defb kanji,054h
	defb kanji,023h
	text "ののこしたカー"
	defb newline                    ; next row
	text "トリッジ"
	defb end_delay                  ; close the box after a delay
; 9E54h. Box text.
text_9e54:
	defb 078h
	text "なんの"
	defb kanji,026h
	text "？。。わたしにはなにも"
	defb kanji,018h
	text "えないわ"
	defb end_delay                  ; close the box after a delay
; 9E6Ch. Box text.
text_9e6c:
	defb 076h
	text "ほらっ、よく"
	defb kanji,018h
	text "るんだ。。。マルフ"
	defb kanji,054h
	defb kanji,023h
	text "のサイ"
	defb newline                    ; next row
	text "ンがしるされている。。。"
	defb newline                    ; next row
	text "ここ、KIO MARVのフルネームが"
	defb end_delay                  ; close the box after a delay
; 9EA6h. Box text.
text_9ea6:
	defb 078h
	text "あっ、ほんと。。さかさまになっているのね"
	defb end_delay                  ; close the box after a delay
; 9EBCh. Box text.
text_9ebc:
	defb 077h
	text "これで"
	defb kanji,035h
	defb kanji,00ch
	text "は"
	defb kanji,014h
	text "われる。。。"
	defb end_delay                  ; close the box after a delay
; 9ECEh. Box text.
text_9ece:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "のさいごのパフォーマンス"
	defb end_delay                  ; close the box after a delay
; 9EE4h. Box text.
text_9ee4:
	defb 078h
	text "カレは"
	defb kanji,031h
	text "からゲームをあいしていたのよ。。。"
	defb newline                    ; next row
	text "きっと"
	defb end_delay                  ; close the box after a delay
; 9F00h. Box text.
text_9f00:
	defb 077h
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "はバカげた"
	defb kanji,039h
	defb kanji,029h
	text "ゲームにまきこ"
	defb newline                    ; next row
	text "まれて"
	defb kanji,024h
	text "んだ"
	defb end_delay                  ; close the box after a delay
; 9F21h. Box text.
text_9f21:
	defb 078h
	text "でも。。。カレののこしたゲームはみんなを"
	defb kanji,014h
	defb newline                    ; next row
	text "ったわ・ね、SNAKE？"
	defb end_delay                  ; close the box after a delay
; 9F46h. Box text.
text_9f46:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE？。。。どこいったの？"
	defb newline                    ; next row
	text "ねぇ、SNAKEがいないわ！"
	defb end_delay                  ; close the box after a delay
; 9F68h. Box text.
text_9f68:
	defb 077h
	text "。。。SNAKE？。。。にげられたか？"
	defb end_delay                  ; close the box after a delay
; 9F7Dh. Box text.
text_9f7d:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE！SNAKE！"
	defb newline                    ; next row
	text "。。。ユウショクのヤクソクをしてたのにひど"
	defb newline                    ; next row
	text "いわ。。。。"
	defb end_delay                  ; close the box after a delay
; 9FA9h. Box text.
text_9fa9:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ハシだっ！！"
	defb end_key                    ; wait for a key, then close the box
; 9FB2h. Box text.
text_9fb2:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "ー"
	defb kanji,052h
	text "ずつしかわたれないわ"
	defb end_key                    ; wait for a key, then close the box
; 9FC2h. Box text.
text_9fc2:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "わしからいこう・オイサキみじかい"
	defb newline                    ; next row
	text "もの、どうなってもダレもかなしま"
	defb newline                    ; next row
	text "んわい"
	defb end_key                    ; wait for a key, then close the box
; 9FEAh. Box text.
text_9fea:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	defb kanji,044h
	text "ジョウブじゃ！わたってこい"
	defb end_key                    ; wait for a key, then close the box
; 9FFCh. Box text.
text_9ffc:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "じゃ、"
	defb kanji,025h
	text "はわたしね。。。"
	defb newline                    ; next row
	text "おさきに、SNAKE"
	defb end_key                    ; wait for a key, then close the box
; A017h. Box text.
text_a017:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	defb kanji,044h
	text "ジョウブみたいよ・SNAKE、"
	defb newline                    ; next row
	text "はやくわたってきて！"
	defb end_key                    ; wait for a key, then close the box
; A036h. Box text.
text_a036:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ナターシャっ！！"
	defb end_key                    ; wait for a key, then close the box
; A041h. Box text.
text_a041:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。ナ、ナターシャ"
	defb end_key                    ; wait for a key, then close the box
; A04Eh. Box text.
text_a04e:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "。。。あ、わたし"
	defb end_key                    ; wait for a key, then close the box
; A059h. Box text.
text_a059:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "わたし、やっぱり。。。"
	defb newline                    ; next row
	defb kanji,07eh
	text "の"
	defb kanji,02eh
	text "しかあるけなかったみたい・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "すべることばかりで。。。"
	defb newline                    ; next row
	text "リョウアシで、ちゃんとリョウアシでジメンを"
	defb newline                    ; next row
	text "ふみしめてあるくことをしなかったわ。。。"
	defb newline                    ; next row
	defb end_key                    ; wait for a key, then close the box
; A0B3h. Box text.
text_a0b3:
	defb 003h                       ; type 3 (slow)
	defb 076h
	defb kanji,04ah
	defb kanji,036h
	text "の"
	defb kanji,07eh
	text "はとけはじめているんだ・"
	defb newline                    ; next row
	text "ナターシャ？"
	defb newline                    ; next row
	text "こんどこそジメンの"
	defb kanji,02eh
	text "をしっかりと。。"
	defb newline                    ; next row
	defb kanji,027h
	defb kanji,010h
	text "の"
	defb kanji,052h
	defb kanji,038h
	text "の"
	defb kanji,02eh
	text "をふみしめて"
	defb kanji,063h
	text "わう"
	defb kanji,028h
	text "だ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ナターシャ？"
	defb newline                    ; next row
	text "まだだ、まだだ。。。"
	defb end_key                    ; wait for a key, then close the box
; A111h. Box text.
text_a111:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "もういいのよ。。。わたし、なん"
	defb kanji,052h
	text "もの"
	defb kanji,024h
	text "を"
	defb kanji,018h
	defb newline                    ; next row
	text "てきているわ・"
	defb newline                    ; next row
	defb kanji,027h
	defb kanji,010h
	text "がどんなジョウタイか。。。わかる・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。ザンネンだわ・"
	defb newline                    ; next row
	text "またいい"
	defb kanji,052h
	text "にめぐりあえたのに"
	defb end_key                    ; wait for a key, then close the box
; A165h. Box text.
text_a165:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "キミのスケートをもういちど、"
	defb kanji,018h
	text "たかった"
	defb end_key                    ; wait for a key, then close the box
; A17Ch. Box text.
text_a17c:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "あ、ありがとう。。。"
	defb newline                    ; next row
	text "これ。。ドアをあけるカード6よ・それから"
	defb newline                    ; next row
	text "。。。ブローチ、つかい"
	defb kanji,060h
	text "は。。。"
	defb end_key                    ; wait for a key, then close the box
; A1B0h. Box text.
text_a1b0:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "つかい"
	defb kanji,060h
	text "は？"
	defb end_key                    ; wait for a key, then close the box
; A1BAh. Box text.
text_a1ba:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "。。。あ、もうだめ"
	defb end_key                    ; wait for a key, then close the box
; A1C6h. Box text.
text_a1c6:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "。。。フランク。。。"
	defb end_delay                  ; close the box after a delay
; A1D3h. Box text.
text_a1d3:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "SNAKE！！"
	defb end_key                    ; wait for a key, then close the box
; A1DDh. Box text.
text_a1dd:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。。メタル。。ギア？"
	defb end_key                    ; wait for a key, then close the box
; A1ECh. Box text.
text_a1ec:
	defb 002h                       ; type 2 (fast)
	defb 07fh
	text "SNAKEっ！！オレだ・"
	defb newline                    ; next row
	text "。。。。GREY FOXだ！"
	defb end_key                    ; wait for a key, then close the box
; A20Ah. Box text.
text_a20a:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "GREY。。 FOX。。。。"
	defb end_key                    ; wait for a key, then close the box
; A21Bh. Box text.
text_a21b:
	defb 07fh
	text "きさまにこのハシはわたらせん！！"
	defb newline                    ; next row
	text "ペトロビッチは"
	defb kanji,07bh
	text "れていく・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "どうだ、SNAKE？ムカシのよしみだ・"
	defb newline                    ; next row
	text "ここは"
	defb kanji,018h
	text "のがしてやってもいい・"
	defb newline                    ; next row
	text "さっさとここから"
	defb kanji,076h
	text "ちされっ！"
	defb newline                    ; next row
	text "いいか。。いますぐに。。くにへかえれ！"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わかったな。。。ハハハァ。。。"
	defb end_key                    ; wait for a key, then close the box
; A295h. Box text.
text_a295:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "FOX！。。。。オレはあきらめんぞっ！"
	defb end_key                    ; wait for a key, then close the box
; A2ABh. Box text.
text_a2ab:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "おーい！SNAKE"
	defb newline                    ; next row
	text "。。。もうだめじゃ！"
	defb newline                    ; next row
	text "すこしやすませてくれ"
	defb end_key                    ; wait for a key, then close the box
; A2CDh. Box text.
text_a2cd:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "SNAKE。。。？"
	defb end_key                    ; wait for a key, then close the box
; A2D9h. Box text.
text_a2d9:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "わかった。。。"
	defb newline                    ; next row
	text "すこしキュウケイしようか"
	defb end_key                    ; wait for a key, then close the box
; A2F0h. Box text.
text_a2f0:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "わしは。。。"
	defb newline                    ; next row
	text "ちょっと"
	defb kanji,06fh
	text "を"
	defb kanji,041h
	text "してくる"
	defb end_key                    ; wait for a key, then close the box
; A307h. Box text.
text_a307:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "。。。おかしいわね"
	defb end_key                    ; wait for a key, then close the box
; A313h. Box text.
text_a313:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "シカタない、"
	defb newline                    ; next row
	text "ペトロヴィッチはああ"
	defb kanji,018h
	text "えても"
	defb kanji,053h
	text "だ"
	defb end_key                    ; wait for a key, then close the box
; A32Fh. Box text.
text_a32f:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "ちがうわよ・わたしたち。。。"
	defb newline                    ; next row
	defb kanji,035h
	defb kanji,00ch
	defb kanji,048h
	text "なテンサイ"
	defb kanji,00fh
	defb kanji,01ah
	text "、もとオリンピックセ"
	defb newline                    ; next row
	text "ンシュ、もとトクシュブタイタイインがこん"
	defb newline                    ; next row
	text "な"
	defb kanji,007h
	defb kanji,034h
	defb kanji,04bh
	text "で。。。"
	defb end_key                    ; wait for a key, then close the box
; A37Bh. Box text.
text_a37b:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。ウンメイさ"
	defb end_key                    ; wait for a key, then close the box
; A386h. Box text.
text_a386:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "ウンメイ？そうね、そうかもしれないわ。。。"
	defb newline                    ; next row
	text "わたしね、コドモのころ。。"
	defb newline                    ; next row
	text "よくきかされたの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わたしのハハに。。。だい2"
	defb kanji,025h
	defb kanji,035h
	defb kanji,00ch
	defb kanji,044h
	defb kanji,03ah
	defb kanji,046h
	text "のポ"
	defb newline                    ; next row
	text "ーランド、ワルシャワほうきのハナシ・"
	defb newline                    ; next row
	text "わたしのハハは"
	defb kanji,045h
	defb kanji,007h
	defb kanji,034h
	defb kanji,04bh
	text "をナンニチもはしって"
	defb newline                    ; next row
	text "ナチスのてからにげのびたの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "ドロまみれになって。。"
	defb kanji,032h
	text "っクロになって。。"
	defb newline                    ; next row
	text "カオも"
	defb kanji,018h
	text "わけがつかないくらいにね・"
	defb newline                    ; next row
	text "。。。オヤコね・わたしもハハも。。。"
	defb newline                    ; next row
	defb kanji,03ah
	text "そうにとりつかれているのよ・きっと"
	defb end_key                    ; wait for a key, then close the box
; A45Fh. Box text.
text_a45f:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "。。。ナターシャ・スケートをやめてどうして"
	defb newline                    ; next row
	text "STBなんかに？"
	defb newline                    ; next row
	text "いくら"
	defb kanji,04ah
	text "がわでもオリンピックセンシュともな"
	defb newline                    ; next row
	text "るとタイグウがいいんじゃないのか"
	defb end_key                    ; wait for a key, then close the box
; A4A8h. Box text.
text_a4a8:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "。。。そうでもないわ・"
	defb newline                    ; next row
	text "なんていうか。。。そう、"
	defb kanji,07eh
	text "が。。"
	defb kanji,07eh
	text "が"
	defb kanji,079h
	text "たく"
	defb newline                    ; next row
	text "かんじたから"
	defb end_key                    ; wait for a key, then close the box
; A4D6h. Box text.
text_a4d6:
	defb 003h                       ; type 3 (slow)
	defb 076h
	defb kanji,07eh
	text "。。。？"
	defb end_key                    ; wait for a key, then close the box
; A4DFh. Box text.
text_a4df:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "SNAKE、おくさんはいるの？"
	defb end_key                    ; wait for a key, then close the box
; A4F1h. Box text.
text_a4f1:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。いや、カゾクはいない・キミは？"
	defb end_key                    ; wait for a key, then close the box
; A506h. Box text.
text_a506:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "ひとりよ。。。べつにドクシンシュギシャ"
	defb newline                    ; next row
	text "でもないわ・チャンスがなかったのかしら"
	defb end_key                    ; wait for a key, then close the box
; A530h. Box text.
text_a530:
	defb 002h                       ; type 2 (fast)
	defb 076h
	defb kanji,07ah
	defb kanji,052h
	text "は？"
	defb end_key                    ; wait for a key, then close the box
; A539h. Box text.
text_a539:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "。。。いちどだけ、"
	defb newline                    ; next row
	text "いちどだけケッコンをかんがえたことがあった"
	defb newline                    ; next row
	text "・わたしがまだ"
	defb kanji,07eh
	text "の"
	defb kanji,02eh
	text "をはしっていたころ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	defb kanji,01ch
	text "でもくるしくなるような"
	defb kanji,044h
	defb kanji,07ah
	text "あいだった。。"
	defb newline                    ; next row
	text "フランク。ハンターっていう"
	defb kanji,036h
	text "がわの"
	defb kanji,04fh
	text "・"
	defb newline                    ; next row
	text "ハンサムでシンシで。。。インテリで・"
	defb newline                    ; next row
	text "でもいつもなにかにおびえていた・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わたし、カゾクもスケートもなにもかもすてて"
	defb newline                    ; next row
	text "。。。どこまでもおいかけていきたかった"
	defb end_key                    ; wait for a key, then close the box
; A5EFh. Box text.
text_a5ef:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ボウメイを？"
	defb end_key                    ; wait for a key, then close the box
; A5F8h. Box text.
text_a5f8:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "そう。。。でもだめだった・"
	defb newline                    ; next row
	defb kanji,036h
	text "がわはわたしのうけ"
	defb kanji,049h
	text "れをサイゴになって"
	defb newline                    ; next row
	text "キョヒしたの・"
	defb newline                    ; next row
	text "よくわからないけど、"
	defb kanji,039h
	defb kanji,029h
	defb kanji,048h
	text "なリユウで。。"
	defb end_key                    ; wait for a key, then close the box
; A63Fh. Box text.
text_a63f:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "レセプション。コミュニティーがととのってい"
	defb newline                    ; next row
	text "なかったんだ・よくあることだ"
	defb end_key                    ; wait for a key, then close the box
; A666h. Box text.
text_a666:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "それ"
	defb kanji,003h
	defb kanji,070h
	text "、わたしやカゾクはひどいセイカツを"
	defb newline                    ; next row
	text "。。。わたしたちはセンシュケンをうばわれ、"
	defb newline                    ; next row
	text "リフューズニクにされ。。。"
	defb newline                    ; next row
	text "STBに"
	defb kanji,049h
	text "るしかなかったのよ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "でも、コウカイはしてないわ・"
	defb newline                    ; next row
	defb kanji,003h
	defb kanji,03eh
	text "の"
	defb kanji,07eh
	text "の"
	defb kanji,02eh
	text "しかしらなかったわたしとちがっ"
	defb newline                    ; next row
	text "て"
	defb kanji,01ch
	text "ではいろんな"
	defb kanji,026h
	text "をしったわ・"
	defb newline                    ; next row
	text "。。。"
	defb kanji,052h
	text "もころした"
	defb end_key                    ; wait for a key, then close the box
; A6FBh. Box text.
text_a6fb:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "カレには。。。それ"
	defb kanji,003h
	defb kanji,070h
	text "？"
	defb end_key                    ; wait for a key, then close the box
; A70Ch. Box text.
text_a70c:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	defb kanji,00bh
	text "ってないわ・。。。わたしたちの"
	defb kanji,046h
	text "のベルリ"
	defb newline                    ; next row
	text "ンのカべはいつまでものこっていたのね・"
	defb end_key                    ; wait for a key, then close the box
; A73Ah. Box text.
text_a73a:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "おーい！！おまたせ"
	defb end_key                    ; wait for a key, then close the box
; A746h. Box text.
text_a746:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。ながいトイレだ"
	defb end_key                    ; wait for a key, then close the box
; A753h. Box text.
text_a753:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "。。。いきましょう・SNAKE"
	defb end_key                    ; wait for a key, then close the box
; A765h. Box text.
text_a765:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "おう！。。。ナターシャ、"
	defb newline                    ; next row
	text "SNAKE！"
	defb end_key                    ; wait for a key, then close the box
; A77Bh. Box text.
text_a77b:
	defb 003h                       ; type 3 (slow)
	defb 07ch
	text "よくゴブジで。。。"
	defb end_key                    ; wait for a key, then close the box
; A787h. Box text.
text_a787:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "。。。すこしやせたな"
	defb newline                    ; next row
	text "。。。ペトロヴィッチ"
	defb end_key                    ; wait for a key, then close the box
; A79Fh. Box text.
text_a79f:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "きみはかわらんな、SNAKE"
	defb end_key                    ; wait for a key, then close the box
; A7B0h. Box text.
text_a7b0:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "SNAKE、いそぎましょう！"
	defb newline                    ; next row
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "のところへ"
	defb end_key                    ; wait for a key, then close the box
; A7CEh. Box text.
text_a7ce:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "なにっ、マルフはブジか・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "わしもここからなんとかダッシュツ"
	defb newline                    ; next row
	text "しようとしたんじゃがこのエレベー"
	defb newline                    ; next row
	text "ターは"
	defb kanji,04eh
	text "がわからひらかんのじゃ"
	defb end_key                    ; wait for a key, then close the box
; A810h. Box text.
text_a810:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ナターシャ、3"
	defb kanji,052h
	text "でいちれつになっ"
	defb newline                    ; next row
	text "てすすもう！"
	defb end_key                    ; wait for a key, then close the box
; A82Bh. Box text.
text_a82b:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "まってくれ！SNAKE、"
	defb newline                    ; next row
	text "あんたにわたすもんがある"
	defb end_key                    ; wait for a key, then close the box
; A847h. Box text.
text_a847:
	defb 002h                       ; type 2 (fast)
	defb 07eh
	text "ミハリからくすねておいたんじゃ"
	defb newline                    ; next row
	text "。。。カード5"
	defb end_key                    ; wait for a key, then close the box
; A861h. Box text.
text_a861:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "あなたのあとについていくわ、"
	defb newline                    ; next row
	text "SNAKE"
	defb end_key                    ; wait for a key, then close the box
; A878h. Box text.
text_a878:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "ナターシャ？"
	defb end_key                    ; wait for a key, then close the box
; A881h. Box text.
text_a881:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "。。。そうよ、"
	defb kanji,021h
	text "。。。"
	defb newline                    ; next row
	text "STBキョクインのナターシャ。マルコヴァ"
	defb end_key                    ; wait for a key, then close the box
; A8A5h. Box text.
text_a8a5:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "SOLID SNAKEね。。。"
	defb newline                    ; next row
	text "おたがいおうものは"
	defb kanji,059h
	text "じ・キョウリョクして"
	defb newline                    ; next row
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "をたすけましょう"
	defb end_key                    ; wait for a key, then close the box
; A8DDh. Box text.
text_a8dd:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。どこかであったことがある？"
	defb end_key                    ; wait for a key, then close the box
; A8F0h. Box text.
text_a8f0:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "それっ？"
	defb kanji,036h
	text "がわの"
	defb kanji,04fh
	text "たちのダイヒョウ"
	defb kanji,048h
	text "な"
	defb newline                    ; next row
	text "くどきモンクでしょ"
	defb end_key                    ; wait for a key, then close the box
; A913h. Box text.
text_a913:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "そうだっ！。。。おもいだしたぞ・"
	defb newline                    ; next row
	text "ナターシャ。マルコヴァ、"
	defb kanji,07eh
	text "のヨウセイ。。。"
	defb newline                    ; next row
	text "カルガリー。オリンピックのゴールドメダリス"
	defb newline                    ; next row
	text "ト"
	defb end_key                    ; wait for a key, then close the box
; A955h. Box text.
text_a955:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "。。。"
	defb kanji,052h
	text "ちがいだわ"
	defb end_key                    ; wait for a key, then close the box
; A962h. Box text.
text_a962:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "そんなはずはない・たしかに。。。"
	defb end_key                    ; wait for a key, then close the box
; A975h. Box text.
text_a975:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "そんなことより、マルフ"
	defb kanji,054h
	defb kanji,023h
	text "は？"
	defb end_key                    ; wait for a key, then close the box
; A989h. Box text.
text_a989:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ムセンキでコンタクトしたんだが。。。"
	defb newline                    ; next row
	text "コトバが"
	defb kanji,07dh
	text "じない"
	defb end_key                    ; wait for a key, then close the box
; A9A8h. Box text.
text_a9a8:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "ブジなのね。。。よかった・"
	defb newline                    ; next row
	text "コガタムセンキのうめこみシュジュツをして"
	defb newline                    ; next row
	text "おいてよかったわ・"
	defb newline                    ; next row
	text "SNAKE、ムセンキかして。。。"
	defb end_key                    ; wait for a key, then close the box
; A9E8h. Box text.
text_a9e8:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "シュウハスウは140。51だ"
	defb end_key                    ; wait for a key, then close the box
; A9F9h. Box text.
text_a9f9:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "SNAKE、"
	defb kanji,01ch
	text "のところマルフはブジよ・"
	defb newline                    ; next row
	text "タワービルの"
	defb kanji,062h
	text "に"
	defb kanji,044h
	text "きなクレバスがあるんだけ"
	defb newline                    ; next row
	text "ど。。。そのさきの"
	defb kanji,02ch
	defb kanji,06eh
	defb kanji,02dh
	text "にいるらしいわ・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "マルフ"
	defb kanji,054h
	defb kanji,023h
	text "はペトロヴィッチ"
	defb kanji,054h
	defb kanji,023h
	text "のことを"
	defb newline                    ; next row
	text "シンパイしていたわ"
	defb end_key                    ; wait for a key, then close the box
; AA62h. Box text.
text_aa62:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ペトロヴィッチはブジだ・シンパイない・"
	defb newline                    ; next row
	text "さきにマルフを"
	defb kanji,014h
	defb kanji,030h
	text "する・。。。いいな"
	defb end_key                    ; wait for a key, then close the box
; AA8Dh. Box text.
text_aa8d:
	defb 002h                       ; type 2 (fast)
	defb 07ch
	text "クレバスへならチカミチがあるわ・"
	defb newline                    ; next row
	text "この"
	defb kanji,007h
	text "にふるい"
	defb kanji,045h
	defb kanji,007h
	defb kanji,034h
	defb kanji,04bh
	text "があるの・"
	defb newline                    ; next row
	text "そのエレベーターでおりれるわ。。。"
	defb newline                    ; next row
	text "いきましょう"
	defb end_key                    ; wait for a key, then close the box
; AACFh. Box text.
text_aacf:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ヒューッ！こんなところに。。。"
	defb newline                    ; next row
	text "エレベーターが"
	defb end_key                    ; wait for a key, then close the box
; AAE9h. Box text.
text_aae9:
	defb 003h                       ; type 3 (slow)
	defb 078h
	text "。。。ごめん・"
	defb newline                    ; next row
	defb kanji,044h
	text "ジョウブ。。。わ。た。し"
	defb end_key                    ; wait for a key, then close the box
; AB02h. Box text.
text_ab02:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ホーリー！？"
	defb end_key                    ; wait for a key, then close the box
; AB0Bh. Box text.
text_ab0b:
	defb 003h                       ; type 3 (slow)
	defb 078h
	text "おどろいた？"
	defb end_key                    ; wait for a key, then close the box
; AB14h. Box text.
text_ab14:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "フウーッ。。。"
	defb kanji,065h
	text "びろいした・"
	defb newline                    ; next row
	text "で、どうした？。。。こんなところまで？"
	defb end_key                    ; wait for a key, then close the box
; AB3Ah. Box text.
text_ab3a:
	defb 078h
	text "ヤクソクしたでしょ？"
	defb newline                    ; next row
	defb kanji,038h
	text "きていたらいつでも"
	defb kanji,00bh
	text "える"
	defb end_key                    ; wait for a key, then close the box
; AB56h. Box text.
text_ab56:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。そうか"
	defb end_key                    ; wait for a key, then close the box
; AB5Fh. Box text.
text_ab5f:
	defb 078h
	text "あぁー。。。このセイフク、"
	defb newline                    ; next row
	text "ムネの"
	defb kanji,02dh
	text "がくるしくて。。。すっとしたわ"
	defb end_key                    ; wait for a key, then close the box
; AB83h. Box text.
text_ab83:
	defb 078h
	text "これ、テキからうばったジュウよ・"
	defb newline                    ; next row
	text "つかって。。。"
	defb end_key                    ; wait for a key, then close the box
; AB9Dh. Box text.
text_ab9d:
	defb 076h
	text "たしかに。。。"
	defb kanji,051h
	text "にはつかいにくいジュウだ・"
	defb newline                    ; next row
	text "たすかる"
	defb end_key                    ; wait for a key, then close the box
; ABBAh. Box text.
text_abba:
	defb 078h
	text "。。。みんな、すんだのね・SNAKE？"
	defb end_key                    ; wait for a key, then close the box
; ABCFh. Box text.
text_abcf:
	defb 076h
	text "いや。。。"
	defb newline                    ; next row
	text "まだやらなければいけないことがある"
	defb end_key                    ; wait for a key, then close the box
; ABE8h. Box text.
text_abe8:
	defb 003h                       ; type 3 (slow)
	defb 078h
	text "。。。ま。さ。か"
	defb end_key                    ; wait for a key, then close the box
; ABF3h. Box text.
text_abf3:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "そうだ。。。ホーリー？"
	defb end_key                    ; wait for a key, then close the box
; AC01h. Box text.
text_ac01:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "SNAKE？まさか。。。わたしを？"
	defb end_key                    ; wait for a key, then close the box
; AC15h. Box text.
text_ac15:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。フフフ"
	defb newline                    ; next row
	text "。。。むかえのクルマをよぼうか？"
	defb end_key                    ; wait for a key, then close the box
; AC2Fh. Box text.
text_ac2f:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "。。。なんだぁ。。。ジョウダンきつい"
	defb end_key                    ; wait for a key, then close the box
; AC44h. Box text.
text_ac44:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ホーリー、"
	defb kanji,014h
	defb kanji,030h
	defb kanji,045h
	text "テンまでー"
	defb kanji,013h
	text "にはしる・"
	defb newline                    ; next row
	text "。。。ついてこれるか？"
	defb end_key                    ; wait for a key, then close the box
; AC6Ah. Box text.
text_ac6a:
	defb 003h                       ; type 3 (slow)
	defb 078h
	text "。。。それっ、プロポーズなの？"
	defb end_key                    ; wait for a key, then close the box
; AC7Ch. Box text.
text_ac7c:
	defb 076h
	text "そのヨウスだと"
	defb kanji,044h
	text "ジョウブだな"
	defb end_key                    ; wait for a key, then close the box
; AC8Dh. Box text.
text_ac8d:
	defb 002h                       ; type 2 (fast)
	defb 078h
	text "たすかったわ、SNAKE"
	defb end_key                    ; wait for a key, then close the box
; AC9Ch. Box text.
text_ac9c:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "。。。。"
	defb end_key                    ; wait for a key, then close the box
; ACA3h. Box text.
text_aca3:
	defb 078h
	text "どうしたの？"
	defb end_key                    ; wait for a key, then close the box
; ACABh. Box text.
text_acab:
	defb 076h
	text "いや、キミがこんなにビジンだとは。。。"
	defb end_key                    ; wait for a key, then close the box
; ACC0h. Box text.
text_acc0:
	defb 078h
	text "まぁ、イメージがちがって？"
	defb end_key                    ; wait for a key, then close the box
; ACCFh. Box text.
text_accf:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "もっとはやくゴウリュウすればよかった"
	defb end_key                    ; wait for a key, then close the box
; ACE4h. Box text.
text_ace4:
	defb 078h
	text "SNAKE、マルフ"
	defb kanji,054h
	defb kanji,023h
	text "のことだけど。。。"
	defb newline                    ; next row
	text "ブジらしいわ"
	defb end_key                    ; wait for a key, then close the box
; AD03h. Box text.
text_ad03:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "らしい？"
	defb newline                    ; next row
	text "セッショクがとれたって。。。"
	defb end_key                    ; wait for a key, then close the box
; AD19h. Box text.
text_ad19:
	defb 078h
	text "あったわけじゃないのよ・"
	defb newline                    ; next row
	text "。。。カレどこかにカンキンされてるんだけど"
	defb newline                    ; next row
	text "。。。デンショバトをとばしたらしいの・"
	defb newline                    ; next row
	text "なにかてがかりがかかれているはずよ"
	defb end_key                    ; wait for a key, then close the box
; AD63h. Box text.
text_ad63:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "ハト？。。。"
	defb kanji,01ch
	text "どこに？"
	defb end_key                    ; wait for a key, then close the box
; AD72h. Box text.
text_ad72:
	defb 078h
	text "それが"
	defb kanji,018h
	text "つけたんだけどもうちょっとのところ"
	defb newline                    ; next row
	text "でにげられちゃって。。。"
	defb newline                    ; next row
	text "タワービルのエレベーターこうをのぼっていっ"
	defb newline                    ; next row
	text "たわ"
	defb end_key                    ; wait for a key, then close the box
; ADB0h. Box text.
text_adb0:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "オクジョウか？！"
	defb end_key                    ; wait for a key, then close the box
; ADBBh. Box text.
text_adbb:
	defb 078h
	text "ここの"
	defb kanji,07bh
	defb kanji,046h
	text "もヒッシになってさがしているわ・"
	defb newline                    ; next row
	text "カレらよりはやくつかまえないと、マルフ"
	defb kanji,054h
	defb kanji,023h
	defb newline                    ; next row
	text "のユイイツのてがかりよ"
	defb end_key                    ; wait for a key, then close the box
; ADF8h. Box text.
text_adf8:
	defb 076h
	text "ハトさがしか？。。。キミはどうする？"
	defb end_key                    ; wait for a key, then close the box
; AE0Ch. Box text.
text_ae0c:
	defb 078h
	text "わたし、"
	defb kanji,041h
	text "でまといになるわ・"
	defb newline                    ; next row
	text "もうすこしジョウホウをあつめたいしね・"
	defb newline                    ; next row
	text "ヒョウカ"
	defb kanji,007h
	text "がってるのよ・ここんとこ。。。"
	defb newline                    ; next row
	text "それに、こんな"
	defb kanji,067h
	text "にあったんですもの・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "このままではおさまらないわ！"
	defb end_key                    ; wait for a key, then close the box
; AE6Ah. Box text.
text_ae6a:
	defb 076h
	text "こころづよいな。。。ムリはするなよ"
	defb end_key                    ; wait for a key, then close the box
; AE7Dh. Box text.
text_ae7d:
	defb 078h
	text "トウチョウされるといけないからシュウハスウ"
	defb newline                    ; next row
	text "かえるわね・"
	defb newline                    ; next row
	text "140。76ね・SNAKE"
	defb end_key                    ; wait for a key, then close the box
; AEA9h. Box text.
text_aea9:
	defb 078h
	text "それから、カードをコピーしておいたわ・"
	defb newline                    ; next row
	text "カード4、つかって。。。"
	defb end_key                    ; wait for a key, then close the box
; AECBh. Box text.
text_aecb:
	defb 078h
	text "じゃあね、SNAKE。。。またあとで"
	defb end_key                    ; wait for a key, then close the box
; AEDFh. Box text.
text_aedf:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "ホーリー！"
	defb end_key                    ; wait for a key, then close the box
; AEE7h. Box text.
text_aee7:
	defb 003h                       ; type 3 (slow)
	defb 078h
	text "えっ？。。。"
	defb end_key                    ; wait for a key, then close the box
; AEF0h. Box text.
text_aef0:
	defb 076h
	defb kanji,01ch
	text "のは、"
	defb kanji,07ah
	defb kanji,052h
	defb kanji,059h
	defb kanji,023h
	text "のわかれのコトバだ"
	defb end_key                    ; wait for a key, then close the box
; AF08h. Box text.
text_af08:
	defb 078h
	text "。。。じゃあ、"
	defb kanji,021h
	text "たちは？"
	defb newline                    ; next row
	text "。。。なんて"
	defb kanji,019h
	text "うの？"
	defb end_key                    ; wait for a key, then close the box
; AF23h. Box text.
text_af23:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "いきていればいつでもあえる。。。"
	defb end_key                    ; wait for a key, then close the box
; AF36h. Box text.
text_af36:
	defb 003h                       ; type 3 (slow)
	defb 078h
	text "。。。。わかったわ"
	defb end_key                    ; wait for a key, then close the box
; AF42h. Box text.
text_af42:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "こちらSNAKE。。。"
	defb newline                    ; next row
	defb kanji,03bh
	defb kanji,049h
	text "ポイントにトウチャク"
	defb end_key                    ; wait for a key, then close the box
; AF5Fh. Box text.
text_af5f:
	defb 003h                       ; type 3 (slow)
	defb 077h
	text "SNAKE。。。あいかわらず、"
	defb newline                    ; next row
	defb kanji,028h
	defb kanji,069h
	defb kanji,07dh
	text "りだな"
	defb end_key                    ; wait for a key, then close the box
; AF7Bh. Box text.
text_af7b:
	defb 003h                       ; type 3 (slow)
	defb 077h
	text "よし。。。OPERATION"
	defb newline                    ; next row
	text "INTRUDE F014カイシ"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "もういちど、カクニンする・きみの"
	defb newline                    ; next row
	text "ニンムはザンジバーランドに"
	defb kanji,03bh
	defb kanji,049h
	text "、"
	defb newline                    ; next row
	text "ラチされているチェコの"
	defb kanji,038h
	defb kanji,05ch
	defb kanji,00fh
	defb kanji,01ah
	text "キ"
	defb newline                    ; next row
	text "オ。マルフをダッシュすること"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "SNAKE、コンカイのシンヘイキ"
	defb newline                    ; next row
	defb kanji,057h
	defb kanji,043h
	text "はんのうセンサーのスイッチを"
	defb newline                    ; next row
	defb kanji,049h
	text "れてみろ"
	defb end_key                    ; wait for a key, then close the box
; B00Fh. Box text.
text_b00f:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "ラジャー。。。スイッチをいれる"
	defb end_delay                  ; close the box after a delay
; B021h. Box text.
text_b021:
	defb 003h                       ; type 3 (slow)
	defb 077h
	text "このレーダー"
	defb kanji,02eh
	text "のしろいコウテンが"
	defb newline                    ; next row
	text "テキのインエイ・あかいコウテンが"
	defb newline                    ; next row
	text "きみのイチだ・"
	defb end_key                    ; wait for a key, then close the box
; B04Eh. Box text.
text_b04e:
	defb 003h                       ; type 3 (slow)
	defb 077h
	text "このレーダーは"
	defb kanji,057h
	defb kanji,043h
	text "はんのうのほか"
	defb newline                    ; next row
	text "、"
	defb kanji,00eh
	text "しゅセンサーがナイゾウされて"
	defb newline                    ; next row
	text "いる・ミチのキケンにたいしてケイ"
	defb newline                    ; next row
	text "コクしてくれるはずだ"
	defb end_key                    ; wait for a key, then close the box
; B091h. Box text.
text_b091:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "レーダーの"
	defb kanji,06dh
	text "こうレンジは？"
	defb end_key                    ; wait for a key, then close the box
; B0A2h. Box text.
text_b0a2:
	defb 003h                       ; type 3 (slow)
	defb 077h
	defb kanji,01ch
	text "、きみが"
	defb kanji,018h
	text "ているそのまま。。。"
	defb newline                    ; next row
	defb kanji,027h
	defb kanji,010h
	text "を"
	defb kanji,046h
	defb kanji,031h
	text "とした9"
	defb kanji,00ah
	text "めん"
	defb kanji,010h
	text "・"
	defb newline                    ; next row
	text "ただし、せまい"
	defb kanji,02ah
	defb kanji,04eh
	text "ではきかないか"
	defb newline                    ; next row
	text "もしれない・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "さらにテキに"
	defb kanji,056h
	defb kanji,018h
	text "された"
	defb kanji,02fh
	defb kanji,01bh
	text "もレー"
	defb newline                    ; next row
	text "ダーはつかえない・テキをミノフス"
	defb newline                    ; next row
	text "キー。リュウシでカクランするため"
	defb newline                    ; next row
	text "だ"
	defb end_key                    ; wait for a key, then close the box
; B11Fh. Box text.
text_b11f:
	defb 003h                       ; type 3 (slow)
	defb 076h
	text "わかった・"
	defb newline                    ; next row
	text "。。。マルフ"
	defb kanji,054h
	defb kanji,023h
	text "のイチは？"
	defb end_key                    ; wait for a key, then close the box
; B137h. Box text.
text_b137:
	defb 003h                       ; type 3 (slow)
	defb 077h
	text "うむ。。。マルフ"
	defb kanji,054h
	defb kanji,023h
	text "のおくばに"
	defb kanji,056h
	defb newline                    ; next row
	text "しんきがうめこまれている・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "セッキンすればきみのレーダー"
	defb kanji,02eh
	text "に"
	defb newline                    ; next row
	text "トウエイされるはずだ・"
	defb newline                    ; next row
	text "あかいコウテンだ"
	defb end_key                    ; wait for a key, then close the box
; B182h. Box text.
text_b182:
	defb 002h                       ; type 2 (fast)
	defb 076h
	text "つまりあかいコウテンをさがせばい"
	defb newline                    ; next row
	text "いんだな。。。"
	defb end_key                    ; wait for a key, then close the box
; B19Dh. Box text.
text_b19d:
	defb 003h                       ; type 3 (slow)
	defb 077h
	text "SNAKE。。。"
	defb newline                    ; next row
	defb kanji,01ch
	text "ごのツウシンはシュウハスウ"
	defb newline                    ; next row
	text "140。85でおこなう・"
	defb wait_key                   ; wait for a key, clear the box, continue
	text "。。。コウウンをいのる"
	defb newline                    ; next row
	text "。。。OVER"
	defb end_key                    ; wait for a key, then close the box
; B1D9h. Tile string.
str_b1d9:
	text "を、ニュウシュした・"
	defb 0ffh                       ; end
; B1E4h. Tile string.
str_b1e4:
	text "しかし、つかいみちが"
	defb 0feh                       ; next row
	text "ないのですてよう！"
	defb 0ffh                       ; end
; B1F9h. Tile string.
str_b1f9:
	text "サカナのホネ"
	defb 0ffh                       ; end
; B200h. Tile string.
str_b200:
	text "ハトのフン"
	defb 0ffh                       ; end
; B206h. Tile string.
str_b206:
	text "ヘビのヌケガラ"
	defb 0ffh                       ; end
; B20Eh. Tile string.
str_b20e:
	text "マネキンのみぎうで"
	defb 0ffh                       ; end
; B218h. Tile string.
str_b218:
	text "ネズミのしがい"
	defb 0ffh                       ; end
; B220h. Tile string.
str_b220:
	text "バグチェックリスト"
	defb 0ffh                       ; end
; B22Ah. Tile string.
str_b22a:
	text "タバコのすいがら"
	defb 0ffh                       ; end
; B233h. Tile string.
str_b233:
	text "バナナのかわ"
	defb 0ffh                       ; end
; B23Ah. Tile string.
str_b23a:
	text "コナミ パラダイム"
	defb 0ffh                       ; end
; B244h. Tile string.
str_b244:
	text "ドリンクのアキビン"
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
	text "ハンドガン"
	defb 0ffh                       ; end
; B2CAh. Tile string.
str_b2ca:
	text "サブマシンガン"
	defb 0ffh                       ; end
; B2D2h. Tile string.
str_b2d2:
	text "グレネード"
	defb 0ffh                       ; end
; B2D8h. Tile string.
str_b2d8:
	text "タイクウミサイル"
	defb 0ffh                       ; end
; B2E1h. Tile string.
str_b2e1:
	text "リモコンミサイル"
	defb 0ffh                       ; end
; B2EAh. Tile string.
str_b2ea:
	text "プラスチック。バクダン"
	defb 0ffh                       ; end
; B2F6h. Tile string.
str_b2f6:
	text "ジライ"
	defb 0ffh                       ; end
; B2FAh. Tile string.
str_b2fa:
	text "カモフラージュ。マット"
	defb 0ffh                       ; end
; B306h. Tile string.
str_b306:
	text "ムリョクカガス"
	defb 0ffh                       ; end
; B30Eh. Tile string.
str_b30e:
	text "マウス"
	defb 0ffh                       ; end
; B312h. Tile string.
str_b312:
	text "ライター"
	defb 0ffh                       ; end
; B317h. Tile string.
str_b317:
	text "ワイヤー"
	defb 0ffh                       ; end
; B31Ch. Tile string.
str_b31c:
	text "サイレンサー"
	defb 0ffh                       ; end
; B323h. Tile string.
str_b323:
	text "タバコ"
	defb 0ffh                       ; end
; B327h. Tile string.
str_b327:
	text "ソウガンキョウ"
	defb 0ffh                       ; end
; B32Fh. Tile string.
str_b32f:
	text "ナイトビュア"
	defb 0ffh                       ; end
; B336h. Tile string.
str_b336:
	text "ガスマスク"
	defb 0ffh                       ; end
; B33Ch. Tile string.
str_b33c:
	text "ボデイ。アーマー"
	defb 0ffh                       ; end
; B345h. Tile string.
str_b345:
	text "サンソボンベ"
	defb 0ffh                       ; end
; B34Ch. Tile string.
str_b34c:
	text "ジライタンチキ"
	defb 0ffh                       ; end
; B354h. Tile string.
str_b354:
	text "ハングライダー"
	defb 0ffh                       ; end
; B35Ch. Tile string.
str_b35c:
	text "ダンボール"
	defb 0ffh                       ; end
; B362h. Tile string.
str_b362:
	text "バケツ"
	defb 0ffh                       ; end
; B366h. Tile string.
str_b366:
	text "カゼグスリ"
	defb 0ffh                       ; end
; B36Ch. Tile string.
str_b36c:
	text "カセットテープ"
	defb 0ffh                       ; end
; B374h. Tile string.
str_b374:
	text "タマゴ ？"
	defb 0ffh                       ; end
; B37Ah. Tile string.
str_b37a:
	text "ブローチ"
	defb 0ffh                       ; end
; B37Fh. Tile string.
str_b37f:
	text "レッド カード"
	defb 0ffh                       ; end
; B387h. Tile string.
str_b387:
	text "ブルー カード"
	defb 0ffh                       ; end
; B38Fh. Tile string.
str_b38f:
	text "グレーン カード"
	defb 0ffh                       ; end
; B398h. Tile string.
str_b398:
	text "カード 1"
	defb 0ffh                       ; end
; B39Eh. Tile string.
str_b39e:
	text "カード 2"
	defb 0ffh                       ; end
; B3A4h. Tile string.
str_b3a4:
	text "カード 3"
	defb 0ffh                       ; end
; B3AAh. Tile string.
str_b3aa:
	text "カード 4"
	defb 0ffh                       ; end
; B3B0h. Tile string.
str_b3b0:
	text "カード 5"
	defb 0ffh                       ; end
; B3B6h. Tile string.
str_b3b6:
	text "カード 6"
	defb 0ffh                       ; end
; B3BCh. Tile string.
str_b3bc:
	text "カード 7"
	defb 0ffh                       ; end
; B3C2h. Tile string.
str_b3c2:
	text "カード 8"
	defb 0ffh                       ; end
; B3C8h. Tile string.
str_b3c8:
	text "カード 9"
	defb 0ffh                       ; end
; B3CEh. Tile string.
str_b3ce:
	text "スプレー"
	defb 0ffh                       ; end
; B3D3h. Tile string.
str_b3d3:
	text "カートリッジ"
	defb 0ffh                       ; end
; B3DAh. Tile string.
str_b3da:
	text "B1 レーション"
	defb 0ffh                       ; end
; B3E3h. Tile string.
str_b3e3:
	text "B2 レーション"
	defb 0ffh                       ; end
; B3ECh. Tile string.
str_b3ec:
	text "B3 レーション"
	defb 0ffh                       ; end
; B3F5h. Tile string.
str_b3f5:
	text "ダンヤク"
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
	text "キャンベル"
	defb 0ffh                       ; end
; B430h. Dictionary string (macro code).
word_b430:
	text "ホーリー"
	defb 0ffh                       ; end
; B435h. Dictionary string (macro code).
word_b435:
	text "マスター"
	defb 0ffh                       ; end
; B43Ah. Dictionary string (macro code).
word_b43a:
	text "ノルデン"
	defb 0ffh                       ; end
; B43Fh. Dictionary string (macro code).
word_b43f:
	text "ケスラー"
	defb 0ffh                       ; end
; B444h. Dictionary string (macro code).
word_b444:
	text "ナターシャ"
	defb 0ffh                       ; end
; B44Ah. Dictionary string (macro code).
word_b44a:
	text "マルフ"
	defb 0ffh                       ; end
; B44Eh. Dictionary string (macro code).
word_b44e:
	text "ペトロ"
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
	text "ランニング"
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
	text "プレデター"
	defb 0ffh                       ; end
; B479h. Dictionary string (macro code).
word_b479:
	text "パイロット"
	defb 0ffh                       ; end
; B47Fh. Dictionary string (macro code).
word_b47f:
	text "こども"
	defb 0ffh                       ; end
; B483h. Dictionary string (macro code).
word_b483:
	text "へいし"
	defb 0ffh                       ; end
; B487h. 19 words, each a text or script in this pair.
table_b487:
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
; B4D9h. 14 words, each a text or script in this pair.
table_b4d9:
	defw str_b4f5
	defw str_b546
	defw str_b59a
	defw str_b5ed
	defw str_b4f5
	defw str_b63b
	defw str_b690
	defw str_b6e7
	defw str_b70e
	defw str_b808
	defw str_b761
	defw str_b7b3
	defw str_b866
	defw str_b4f5
; B4F5h. Tile string.
str_b4f5:
	text "なにもない ！！"
	defb 0ffh                       ; end
; B4FEh. 36 words, each a text or script in this pair.
table_b4fe:
	defw str_b4f5
	defw str_b89a
	defw str_ba39
	defw str_bb19
	defw str_b943
	defw str_b8f2
	defw str_b4f5
	defw str_b9e7
	defw str_b99f
	defw str_baf4
	defw str_ba77
	defw str_babf
	defw str_bbf4
	defw str_bb84
	defw str_bb5a
	defw str_bb5a
	defw str_bc4e
	defw str_bd04
	defw str_bd25
	defw str_bd46
	defw str_bce7
	defw str_bce7
	defw str_bce7
	defw str_bce7
	defw str_bce7
	defw str_bce7
	defw str_bce7
	defw str_bce7
	defw str_bce7
	defw str_bc94
	defw str_b4f5
	defw str_bbbc
	defw str_bd68
	defw str_bdbb
	defw str_be0d
	defw str_b4f5
; B546h. Tile string.
str_b546:
	text "ハンドガン  （ベレッタM92F）"
	defb 0feh                       ; next row
	text "アメリカ"
	defb kanji,016h
	defb kanji,06fh
	text "セイシキピストルとしてサイヨウ"
	defb 0feh                       ; next row
	text "されているセミオートマチックピストル・サイ"
	defb 0feh                       ; next row
	text "レンサーソウチャクカ・タマホキュウカ・"
	defb 0ffh                       ; end
; B59Ah. Tile string.
str_b59a:
	text "サブマシンガン （イングラムM11）"
	defb 0feh                       ; next row
	text "アメリカのコガタケイリョウSMG・ショット"
	defb 0feh                       ; next row
	text "キーをおしつづけるとフルオートになる・サイ"
	defb 0feh                       ; next row
	text "レンサーソウチャクカ・タマホキュウカ・"
	defb 0ffh                       ; end
; B5EDh. Tile string.
str_b5ed:
	text "グレネード  （M68）"
	defb 0feh                       ; next row
	text "アメリカセイ、チャクハツシンカンシキハヘン"
	defb 0feh                       ; next row
	text "シュリュウダン・ジメンにトウタツするとバク"
	defb 0feh                       ; next row
	text "ハツする・ラッカチテンはターゲット"
	defb kanji,02eh
	text "・"
	defb 0ffh                       ; end
; B63Bh. Tile string.
str_b63b:
	text "タイクウミサイル （スティンガー）"
	defb 0feh                       ; next row
	text "ケイタイシキ、タイクウミサイル・レーダー"
	defb kanji,04eh
	defb 0feh                       ; next row
	text "のショウジュンをカーソルイドウさせ、ショッ"
	defb 0feh                       ; next row
	text "トキーでハッシャする・レーダー"
	defb kanji,04eh
	text "カノウ・"
	defb 0ffh                       ; end
; B690h. Tile string.
str_b690:
	text "リモコンミサイル （M47ドラゴン）"
	defb 0feh                       ; next row
	text "シュ"
	defb kanji,057h
	text "モクシセン"
	defb kanji,022h
	defb kanji,078h
	text "ホウシキによりハッシャ"
	defb 0feh                       ; next row
	text "ゴのミサイルとモクヒョウをモクシによるカー"
	defb 0feh                       ; next row
	text "ソルソウサでホウコウをシュウセイできる・"
	defb 0ffh                       ; end
; B6E7h. Tile string.
str_b6e7:
	text "プラスチック。バクダン"
	defb 0feh                       ; next row
	text "ヘンケイカノウなケイ"
	defb 0feh                       ; next row
	text "リョウコウセイノウバ"
	defb 0feh                       ; next row
	text "クヤク・"
	defb 0ffh                       ; end
; B70Eh. Tile string.
str_b70e:
	text "ジライ  （M 78）"
	defb 0feh                       ; next row
	text "ショットキーでセット、ホフクで"
	defb kanji,032h
	defb kanji,02eh
	text "を"
	defb kanji,07dh
	text "ると"
	defb 0feh                       ; next row
	text "カイシュウ・タンチキがあればレーダー"
	defb kanji,02eh
	text "にう"
	defb 0feh                       ; next row
	text "つる・レーダー"
	defb kanji,04eh
	text "にサイダイ16コセットカ・"
	defb 0ffh                       ; end
; B761h. Tile string.
str_b761:
	text "ムリョク"
	defb kanji,008h
	text "ガス （ABC M25A2）"
	defb 0feh                       ; next row
	text "ボウドウチンアツ"
	defb kanji,06fh
	text "シュリュウダン・バクハツ"
	defb 0feh                       ; next row
	text "するとCN1ガスをかざ"
	defb kanji,007h
	text "にフンシュツする・"
	defb 0feh                       ; next row
	text "かざ"
	defb kanji,02eh
	text "でのシヨウはキケン・"
	defb 0ffh                       ; end
; B7B3h. Tile string.
str_b7b3:
	text "マウス  （ジェリー2）"
	defb 0feh                       ; next row
	text "シカケやセンサーを"
	defb kanji,056h
	defb kanji,018h
	text "するのにつかうダミー"
	defb 0feh                       ; next row
	text "ロボット・"
	defb kanji,05ch
	defb kanji,006h
	text "モードのカイジョにもつかえる"
	defb 0feh                       ; next row
	text "・ショットキーでプレイヤーの"
	defb kanji,03eh
	defb kanji,060h
	text "へはしる・"
	defb 0ffh                       ; end
; B808h. Tile string.
str_b808:
	text "カモフラージュ。マット （ファントム07）"
	defb 0feh                       ; next row
	text "あらゆるVRAMにタイオウできるカモフラー"
	defb 0feh                       ; next row
	text "ジュ。マット・ショットキーでセット、"
	defb kanji,032h
	defb kanji,02eh
	text "を"
	defb 0feh                       ; next row
	defb kanji,07dh
	text "るとカイシュウ・"
	defb kanji,007h
	text "に"
	defb kanji,03bh
	text "れば"
	defb kanji,018h
	text "えなくなる・"
	defb 0ffh                       ; end
; B866h. Tile string.
str_b866:
	text "ライター  （JR TOKAI）・"
	defb 0feh                       ; next row
	text "どこにでもうっている100エンライター・"
	defb 0feh                       ; next row
	text "シヨウホウホウはフメイ・"
	defb 0ffh                       ; end
; B89Ah. Tile string.
str_b89a:
	text "タバコ  （ラッキー。ストライカー）"
	defb 0feh                       ; next row
	text "ゼンカイにひきつづき、SNAKEアイヨウの"
	defb 0feh                       ; next row
	text "タバコ・コドクな"
	defb kanji,03ah
	defb kanji,02fh
	text "にはイキヌキもヒツヨウ"
	defb 0feh                       ; next row
	text "・しかし。。。"
	defb kanji,032h
	text "のシヨウホウホウはフメイ・"
	defb 0ffh                       ; end
; B8F2h. Tile string.
str_b8f2:
	text "ボディ。アーマー  （S。P。S）"
	defb 0feh                       ; next row
	text "テキからのダメージがハンゲンするボウダンチ"
	defb 0feh                       ; next row
	text "ョッキ・サイレント。パートナー。スペシャル"
	defb 0feh                       ; next row
	text "といわれ、ジュウダンにのみユウコウ・"
	defb 0ffh                       ; end
; B943h. Tile string.
str_b943:
	text "ガスマスク（ライアット。フェイス。マスク）"
	defb 0feh                       ; next row
	text "これをソウビするとドクガス。エリアでO2ゲ"
	defb 0feh                       ; next row
	text "ージが2バイになり、へり"
	defb kanji,060h
	text "もおそくなりタイ"
	defb 0feh                       ; next row
	text "キュウ"
	defb kanji,028h
	defb kanji,069h
	text "がのびる・ムリョク"
	defb kanji,008h
	text "ガスにもカ・"
	defb 0ffh                       ; end
; B99Fh. Tile string.
str_b99f:
	text "ジライタンチキ"
	defb 0feh                       ; next row
	text "これをソウビするとジライがレーダー"
	defb kanji,02eh
	text "にしろ"
	defb 0feh                       ; next row
	text "いコウテンとなってうつる・プレイヤーのしか"
	defb 0feh                       ; next row
	text "けたジライもドウヨウにハンノウする・"
	defb 0ffh                       ; end
; B9E7h. Tile string.
str_b9e7:
	text "サンソボンベ"
	defb 0feh                       ; next row
	text "これをソウビすると"
	defb kanji,034h
	defb kanji,046h
	text "でのO2ゲージが2バ"
	defb 0feh                       ; next row
	text "イになり、へり"
	defb kanji,060h
	text "もおそくなり"
	defb kanji,03bh
	defb kanji,034h
	defb kanji,028h
	defb kanji,069h
	text "がなが"
	defb 0feh                       ; next row
	text "くなる・"
	defb kanji,034h
	defb kanji,02eh
	text "に"
	defb kanji,02eh
	text "がればマンタンにもどる・"
	defb 0ffh                       ; end
; BA39h. Tile string.
str_ba39:
	text "ソウガンキョウ （ニコス F500）"
	defb 0feh                       ; next row
	text "これをつかうとプレイヤーを"
	defb kanji,046h
	defb kanji,031h
	text "に"
	defb kanji,02eh
	defb kanji,007h
	defb kanji,000h
	defb kanji,004h
	text "の"
	defb 0feh                       ; next row
	text "ガメンを"
	defb kanji,018h
	text "ることができる・"
	defb 0ffh                       ; end
; BA77h. Tile string.
str_ba77:
	text "ダンボール"
	defb 0feh                       ; next row
	text "タッキュウビンのどこにでもあるようなダンボ"
	defb 0feh                       ; next row
	text "ールのハコ・ザンジバーランドいきのデンピョ"
	defb 0feh                       ; next row
	text "ウがはられている・シヨウホウホウはフメイ・"
	defb 0ffh                       ; end
; BABFh. Tile string.
str_babf:
	text "バケツ"
	defb 0feh                       ; next row
	text "トイレそうじ"
	defb kanji,06fh
	text "のカネセイのゴミバケツ・かな"
	defb 0feh                       ; next row
	text "りじょうぶなシロモノだ・"
	defb 0feh                       ; next row
	text "シヨウホウホウはフメイ・"
	defb 0ffh                       ; end
; BAF4h. Tile string.
str_baf4:
	text "ハングライダー"
	defb 0feh                       ; next row
	defb kanji,03ah
	defb kanji,02fh
	text "でのリヨウカチはなし・シヨウホウホウは"
	defb 0feh                       ; next row
	text "フメイ・"
	defb 0ffh                       ; end
; BB19h. Tile string.
str_bb19:
	text "ナイトビュア"
	defb 0feh                       ; next row
	text "クラヤミでも"
	defb kanji,032h
	text "ヒルのように"
	defb kanji,018h
	text "えるアンシゴー"
	defb 0feh                       ; next row
	text "グル・これをソウビすればいかなるクラヤミで"
	defb 0feh                       ; next row
	text "も"
	defb kanji,018h
	text "えるようになる・"
	defb 0ffh                       ; end
; BB5Ah. Tile string.
str_bb5a:
	text "タマゴ"
	defb 0feh                       ; next row
	text "バイオラボにあったタマゴ・たべられそうには"
	defb 0feh                       ; next row
	text "ない・シヨウホウホウはフメイ・"
	defb 0ffh                       ; end
; BB84h. Tile string.
str_bb84:
	text "カセットテープ"
	defb 0feh                       ; next row
	text "ナターシャのロッカーにあったカセットテープ"
	defb 0feh                       ; next row
	text "・ザンジバーランドのコッカがロクオンされて"
	defb 0feh                       ; next row
	text "いる・"
	defb 0ffh                       ; end
; BBBCh. Tile string.
str_bbbc:
	text "カートリッジ"
	defb 0feh                       ; next row
	text "マルフののこしたゲームカートリッジ・この"
	defb kanji,046h
	defb 0feh                       ; next row
	text "にOILIXのマイクロフィルムがかくされて"
	defb 0feh                       ; next row
	text "いる・"
	defb 0ffh                       ; end
; BBF4h. Tile string.
str_bbf4:
	text "カゼグスリ （PLカル ホワイト）"
	defb 0feh                       ; next row
	text "エン"
	defb kanji,008h
	text "リゾチームハイゴウのビエン"
	defb kanji,06fh
	text "カゼグス"
	defb 0feh                       ; next row
	text "リ・くしゃみ、はな"
	defb kanji,034h
	text "、はなづまり、なみだ"
	defb kanji,067h
	defb 0feh                       ; next row
	text "にきく・15サイ"
	defb kanji,003h
	defb kanji,02eh
	text "、1かい、1カプセル・"
	defb 0ffh                       ; end
; BC4Eh. Tile string.
str_bc4e:
	text "ブローチ"
	defb 0feh                       ; next row
	text "ナターシャがくれたブローチ・ザンジバーラン"
	defb 0feh                       ; next row
	text "ドのマークがモチーフされている・シヨウホウ"
	defb 0feh                       ; next row
	text "ホウはフメイ・ナターシャのにおいがする・"
	defb 0ffh                       ; end
; BC94h. Tile string.
str_bc94:
	text "スプレー  （ミセス。スプレー）"
	defb 0feh                       ; next row
	text "ジメチエーテル、LPガスをつかったキョウネ"
	defb 0feh                       ; next row
	text "ンセイのラッカー"
	defb kanji,06fh
	text "スプレー・カキゲンキンと"
	defb 0feh                       ; next row
	text "かかれている・イロはメタリックグレイだ・"
	defb 0ffh                       ; end
; BCE7h. Tile string.
str_bce7:
	text "カード"
	defb 0feh                       ; next row
	text "ザンジバーランドでシヨウされているICカー"
	defb 0feh                       ; next row
	text "ド・"
	defb 0ffh                       ; end
; BD04h. Tile string.
str_bd04:
	text "レッド。カード"
	defb 0feh                       ; next row
	text "カード1から3をダイヨウするマスター。カー"
	defb 0feh                       ; next row
	text "ド・"
	defb 0ffh                       ; end
; BD25h. Tile string.
str_bd25:
	text "ブルー。カード"
	defb 0feh                       ; next row
	text "カード4から6をダイヨウするマスター。カー"
	defb 0feh                       ; next row
	text "ド・"
	defb 0ffh                       ; end
; BD46h. Tile string.
str_bd46:
	text "グリーン。カード"
	defb 0feh                       ; next row
	text "カード7から9をダイヨウするマスター。カー"
	defb 0feh                       ; next row
	text "ド・"
	defb 0ffh                       ; end
; BD68h. Tile string.
str_bd68:
	text "Cレーション  （B1ユニット）"
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる"
	defb 0feh                       ; next row
	text "ギュウニク、ブタニク、ハムエッグ、ツナフィ"
	defb 0feh                       ; next row
	text "ッシュ、チョコレート、クラッカーをふくむ・"
	defb 0ffh                       ; end
; BDBBh. Tile string.
str_bdbb:
	text "Cレーション  （B2ユニット）"
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる"
	defb 0feh                       ; next row
	text "マメとミートボールのトマトニ、マメとフラン"
	defb 0feh                       ; next row
	text "クフルト、ギュウニクのポテトニをふくむ・"
	defb 0ffh                       ; end
; BE0Dh. Tile string.
str_be0d:
	text "Cレーション  （B3ユニット）"
	defb 0feh                       ; next row
	text "ショットキーでタイリョクのカイフクができる"
	defb 0feh                       ; next row
	text "スライスハム、ニワトリとシチメンチョウ、ス"
	defb 0feh                       ; next row
	text "パゲッティ、チーズ、コーヒーをふくむ・"
	defb 0ffh                       ; end
; BE5Eh. Box text that no traced table points at. It follows the text before it.
unrefd_be5e:
	defb end_delay                  ; close the box after a delay
; BE5Fh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. text_put2 reads bank 35h, so no traced code reaches this copy.
unrefd_be5f:
	defb 01dh,01eh,00eh,00fh,00fh,019h,012h,013h,018h,019h,090h,00bh,00bh,084h,023h,024h
	defb 08ah,001h,002h,014h,015h,08ah,018h,019h,01fh,020h,018h,019h,0ffh
; BE7Ch. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. text_put2 reads bank 35h, so no traced code reaches this copy.
unrefd_be7c:
	defb 025h,020h,018h,019h,01dh,01eh,00eh,00fh,00bh,00bh,084h,00eh,00fh,00bh,00bh,084h
	defb 012h,013h,018h,019h,090h,018h,019h,00eh,00fh,01fh,020h,001h,002h,0ffh
; BE9Ah. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. text_put2 reads bank 35h, so no traced code reaches this copy.
unrefd_be9a:
	defb 01fh,020h,018h,019h,014h,015h,08ah,018h,019h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,016h,017h,00bh,00bh,084h,01dh,01eh,00eh,00fh,00bh,00bh,084h,018h
	defb 019h,0ffh
; BEBCh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. text_put2 reads bank 35h, so no traced code reaches this copy.
unrefd_bebc:
	defb 01fh,020h,001h,002h,009h,00ah,090h,025h,020h,001h,002h,003h,004h,00fh,019h,0ffh
; BECCh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. text_put2 reads bank 35h, so no traced code reaches this copy.
unrefd_becc:
	defb 012h,013h,001h,002h,03fh,040h,00fh,019h,00eh,00fh,00bh,00bh,084h,012h,013h,018h
	defb 019h,090h,00fh,019h,009h,00ah,00eh,00fh,001h,002h,01ah,01ch,001h,002h,0ffh
; BEEBh. Glyph list of row 2 (two glyph codes, then an optional step with bit 7 set; FFh ends it), the same bytes as the list in bank 35h. text_put2 reads bank 35h, so no traced code reaches this copy.
unrefd_beeb:
	defb 014h,015h,08ah,001h,002h,01dh,01eh,001h,002h,00eh,00fh,00bh,00bh,084h,01ah,01ch
	defb 018h,019h,090h,00bh,00bh,084h,012h,013h,001h,002h,01ah,01ch,00bh,00bh,084h,012h
	defb 013h,018h,019h,0ffh
; BF0Fh. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf0f:
	defb 035h,004h,032h,004h,037h,004h,031h,006h,029h,008h,02ah,004h,02bh,004h,02bh,004h
	defb 02ah,004h,028h,004h,036h,0ffh
; BF25h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf25:
	defb 035h,004h,028h,004h,02ah,004h,031h,006h,026h,004h,034h,004h,02eh,002h,032h,0ffh
; BF35h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf35:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF53h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf53:
	defb 029h,004h,02ah,004h,030h,006h,032h,008h,033h,004h,034h,004h,032h,004h,02ch,004h
	defb 034h,004h,026h,004h,030h,006h,030h,006h,02eh,002h,031h,006h,02ch,0ffh
; BF71h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf71:
	defb 030h,006h,037h,004h,035h,004h,02eh,002h,028h,008h,028h,004h,032h,004h,030h,006h
	defb 033h,004h,032h,004h,035h,004h,02ah,0ffh
; BF89h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bf89:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFA7h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bfa7:
	defb 028h,004h,02dh,004h,026h,004h,034h,004h,026h,004h,028h,004h,036h,004h,02ah,004h
	defb 034h,008h,035h,004h,037h,004h,033h,004h,033h,004h,032h,004h,034h,004h,036h,0ffh
; BFC7h. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bfc7:
	defb 02ch,004h,026h,004h,030h,006h,02ah,008h,029h,004h,02ah,004h,035h,004h,02eh,002h
	defb 02ch,004h,031h,0ffh
; BFDBh. Glyph list of row 1 (glyph code, then the step added to X; the step FFh ends it), the same bytes as the list in bank 35h. text_put1 reads bank 35h, so no traced code reaches this copy.
unrefd_bfdb:
	defb 030h,006h,02ah,004h,028h,004h,02dh,004h,026h,004h,031h,006h,02eh,002h,028h,004h
	defb 026h,004h,02fh,008h,029h,004h,02ah,004h,035h,004h,02eh,002h,02ch,004h,031h,0ffh
; BFFBh. 5 bytes of FFh padding.
	defs 5,0ffh
