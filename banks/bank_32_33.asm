; Pair 32/33 at 8000h / A000h. page_pair_32 maps it (fixed addresses read from banks 1-3 and bank 09).
; The pair is a text database: six table slots at 8000h, 27 arrays of text words, and the texts they point at. The tail from BE5Fh is the same glyph-list data that bank 35h carries.

; 8000h. Six words read by fixed address from banks 1-3: 8000h a table list_kind2 indexes by D, 8002h a table blit_16 indexes by actor.field_11, 8004h a table blit_caa3 indexes by A, 8006h and 8008h two texts (blit_two, blit_08), 800Ah a table blit_two and blit_c94 index by A.
slots_8000:
	defw table_877c
	defw table_81e1
	defw table_b3fa
	defw text_b1d9
	defw text_b1e4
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
	defw text_b4ad
	defw table_b4d9
	defw table_b4fe
	defw text_b4c6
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
; 8227h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8227:
	defb 0dch,08ch,081h,089h,082h,03dh,0f8h,034h,03eh,036h,046h,034h,026h,02ah,04bh,039h
	defb 053h,02ch,0feh,0f8h,049h,071h,037h,026h,04dh,038h,085h,0b6h,03fh,02ch,04ah,0ffh
; 8247h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8247:
	defb 0dch,029h,03ah,026h,035h,072h,052h,0e5h,025h,03dh,0bfh,0aah,0adh,0bch,03dh,029h
	defb 03ch,0feh,06fh,035h,072h,052h,038h,093h,0a2h,0b8h,090h,0e1h,0ffh
; 8264h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8264:
	defb 0dch,02eh,03dh,08ch,081h,089h,082h,03eh,0b4h,0cbh,0cfh,093h,0f8h,034h,0a7h,0d1h
	defb 082h,060h,0feh,045h,02eh,027h,03dh,0beh,0a8h,038h,036h,039h,053h,071h,037h,04dh
	defb 052h,05dh,071h,0feh,037h,0ffh
; 828Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_828a:
	defb 0dch,02ah,034h,0f8h,067h,03dh,029h,059h,035h,072h,052h,03ah,09fh,0bch,0a7h,03dh
	defb 09bh,087h,0feh,03dh,0f8h,052h,053h,02bh,034h,04bh,036h,034h,028h,037h,02ch,04eh
	defb 071h,037h,0e6h,0fdh,029h,03ch,028h,035h,072h,052h,03eh,02eh,02eh,03ah,03eh,026h
	defb 039h,026h,0feh,071h,037h,0ffh
; 82C0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_82c0:
	defb 003h,0dch,08ch,081h,089h,082h,03dh,0f8h,007h,03ah,03ch,0e4h,0e4h,0e4h,0feh,040h
	defb 04dh,026h,0f8h,045h,0f8h,007h,0f8h,034h,0f8h,04bh,053h,025h,04dh,052h,05dh,071h
	defb 037h,02fh,0ffh
; 82E3h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_82e3:
	defb 0dch,039h,053h,04eh,03ah,02fh,02ah,04bh,071h,037h,03eh,026h,02dh,039h,026h,0feh
	defb 071h,037h,0e5h,02ah,034h,0f8h,067h,03dh,029h,059h,035h,072h,052h,053h,0e6h,0fdh
	defb 039h,053h,04eh,03ah,0f8h,033h,051h,043h,02ah,032h,04dh,038h,0f8h,018h,028h,039h
	defb 02ah,0feh,071h,034h,047h,03dh,053h,0f8h,018h,028h,037h,02ch,04dh,071h,037h,0e4h
	defb 0e4h,0e4h,0feh,039h,052h,03dh,02eh,038h,02ah,050h,02ah,04dh,0e1h,0ffh,039h,052h
	defb 03dh,02eh,038h,02ah,050h,02ah,04dh,0e1h,0ffh,039h,052h,03dh,02eh,038h,02ah,050h
	defb 02ah,04dh,0e1h,0ffh
; 8347h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8347:
	defb 0dch,02eh,02eh,02ah,04bh,0e5h,0f8h,036h,0f8h,062h,03dh,038h,02eh,04fh,03ah,0f8h
	defb 057h,0f8h,05ch,03dh,08bh,0feh,081h,087h,0f8h,02dh,053h,025h,04dh,03dh,0ffh
; 8366h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8366:
	defb 0dch,02eh,02eh,03eh,03ch,0e5h,0f8h,06bh,03ah,039h,04dh,038h,0b4h,085h,099h,091h
	defb 0bbh,0adh,0feh,039h,052h,05dh,0e6h,05dh,02ah,04bh,0bbh,0adh,0a7h,0d2h,087h,03dh
	defb 026h,04dh,0a9h,0feh,0ebh,0b3h,0ebh,09bh,0cbh,0adh,08ch,03eh,02bh,028h,04dh,052h
	defb 05dh,0e6h,0fdh,033h,027h,039h,071h,034h,04bh,0c1h,087h,04bh,047h,0f8h,046h,060h
	defb 025h,033h,065h,04dh,0feh,052h,05dh,0e6h,0f8h,018h,036h,02ah,04dh,038h,029h,02eh
	defb 04bh,04eh,04dh,02dh,061h,0ffh
; 83BCh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_83bc:
	defb 0dch,02ah,034h,0f8h,067h,03dh,029h,059h,035h,072h,052h,03eh,0c1h,087h,04bh,03dh
	defb 029h,048h,0feh,053h,050h,04ch,02fh,0e6h,029h,059h,035h,072h,052h,03eh,0f8h,044h
	defb 0f8h,052h,053h,02bh,04bh,0feh,026h,039h,052h,05dh,0ffh
; 83E7h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_83e7:
	defb 0dch,0f8h,06bh,0e5h,040h,02ch,04fh,027h,053h,039h,02ch,02ah,04bh,0e4h,0e4h,0e4h
	defb 0feh,02eh,050h,02ch,037h,03ch,045h,04eh,039h,026h,03dh,0ffh
; 8403h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8403:
	defb 0dch,033h,02eh,03dh,0c0h,0a6h,0adh,0b8h,03eh,0c3h,0a6h,08bh,0d1h,0ebh,093h,02eh
	defb 027h,0feh,02ah,0f8h,06fh,03ah,036h,02ch,04bh,04eh,034h,052h,05dh,04ah,0e6h,0fdh
	defb 060h,047h,099h,0adh,0b0h,0a6h,081h,0b8h,0ebh,05dh,071h,034h,04bh,0e4h,0e4h,0e4h
	defb 0feh,047h,071h,038h,038h,029h,02ch,041h,026h,02dh,04dh,05dh,04fh,027h,039h,06ch
	defb 0ffh
; 8444h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8444:
	defb 0dch,02eh,03dh,0f8h,03eh,043h,060h,02eh,03dh,0f8h,050h,03ah,0c0h,0a6h,0adh,0b8h
	defb 053h,025h,071h,0feh,034h,052h,05dh,02dh,061h,0f8h,07dh,0f8h,07ch,053h,027h,046h
	defb 04bh,04eh,034h,052h,05dh,0ffh
; 846Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_846a:
	defb 0dch,02eh,03dh,0f8h,050h,03ah,09fh,0bch,0a7h,03dh,0c3h,081h,094h,0cfh,0c5h,0a8h
	defb 044h,0feh,034h,026h,039h,047h,03dh,053h,026h,071h,067h,026h,025h,071h,034h,052h
	defb 05dh,02dh,0feh,061h,0ffh
; 848Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_848f:
	defb 0dch,0afh,0bfh,0e4h,09fh,0ebh,0e4h,086h,0d2h,089h,0a9h,0ebh,093h,0e0h,0feh,03ah
	defb 026h,035h,072h,052h,0e5h,00ch,002h,0a9h,0ebh,08bh,0d2h,0adh,047h,071h,037h,0feh
	defb 039h,026h,0e1h,0fdh,00ch,002h,0a9h,0ebh,08bh,0d2h,0adh,03ah,090h,0d2h,089h,0a9h
	defb 0ebh,093h,053h,03eh,0feh,026h,071h,037h,04dh,052h,05dh,0ffh,026h,071h,037h,04dh
	defb 052h,05dh,0ffh
; 84D2h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_84d2:
	defb 0dch,0f8h,02ch,0f8h,06eh,0f8h,02dh,03dh,0f8h,046h,03eh,097h,0b5h,09fh,053h,029h
	defb 029h,026h,052h,05dh,0e6h,0feh,097h,0b5h,09fh,03eh,08ch,03ah,039h,052h,060h,047h
	defb 047h,035h,02eh,052h,059h,072h,0feh,027h,052h,05dh,0e6h,0fdh,05dh,02ah,04bh,097h
	defb 0b5h,09fh,04ah,02dh,03ah,098h,082h,0a7h,0d1h,082h,08ah,0adh,0feh,051h,029h,026h
	defb 037h,025h,04dh,052h,05dh,071h,037h,02fh,0ffh
; 851Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_851b:
	defb 0dch,02eh,02eh,03eh,033h,02eh,039h,030h,03bh,043h,05dh,02ah,04bh,035h,02ah,05fh
	defb 02ch,0feh,038h,0f8h,011h,039h,026h,052h,05dh,071h,037h,0e6h,0feh,02dh,061h,0e4h
	defb 0e4h,0c1h,087h,034h,030h,02ah,03ah,0f8h,018h,034h,052h,05dh,0e6h,0fdh,0f8h,044h
	defb 02bh,039h,093h,0a6h,0cfh,087h,053h,02eh,03dh,0f8h,02eh,051h,0f8h,07dh,071h,037h
	defb 026h,0feh,02ch,03dh,051h,0e6h,030h,052h,059h,037h,02ch,04eh,04dh,0e1h,0ffh
; 856Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_856a:
	defb 0dch,02eh,02eh,02ah,04bh,04ah,02ch,093h,0a6h,0cfh,087h,053h,060h,03eh,026h,04ch
	defb 030h,0feh,037h,04dh,04ah,0ffh
; 8580h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8580:
	defb 0dch,08fh,081h,087h,082h,09fh,08ah,081h,0a8h,0e5h,08ch,092h,0c9h,0adh,0aeh,0ebh
	defb 0feh,05dh,04fh,071h,0e1h,0fdh,02eh,03dh,0f8h,03eh,0e5h,0f8h,03ah,08bh,0d0h,03ah
	defb 08eh,082h,0beh,031h,04dh,038h,02ah,039h,0feh,052h,02ah,060h,0e5h,0b3h,0adh,0b4h
	defb 0bdh,0ebh,0beh,0a8h,03dh,002h,010h,03dh,0f8h,036h,0feh,0aeh,0abh,03dh,089h,082h
	defb 0b4h,0d2h,082h,03ah,047h,071h,037h,071h,034h,04ah,0ffh
; 85CBh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_85cb:
	defb 002h,0dch,050h,034h,030h,0e5h,0b4h,0d1h,082h,051h,047h,071h,034h,0f8h,052h,0e5h
	defb 0feh,0f8h,044h,02bh,04bh,026h,0e0h,0e0h,0ffh
; 85E4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_85e4:
	defb 0dch,09ah,09fh,091h,051h,029h,030h,028h,037h,025h,056h,04dh,0e1h,0fdh,094h,08fh
	defb 0ebh,08bh,0d0h,03ch,06fh,035h,072h,052h,03dh,03ch,0e6h,0feh,0bfh,0aah,0ebh,090h
	defb 03ch,0e4h,0e4h,08ah,082h,094h,048h,0a9h,081h,093h,082h,089h,0feh,03ah,0f8h,049h
	defb 04dh,038h,02ah,034h,035h,053h,02ah,050h,04dh,03dh,04ah,0ffh
; 8620h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8620:
	defb 002h,0dch,025h,071h,0e5h,044h,036h,02ah,071h,035h,072h,071h,034h,0e0h,0feh,0e4h
	defb 0e4h,0e4h,02ah,02ch,04eh,052h,066h,030h,037h,034h,03dh,0ffh
; 863Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_863c:
	defb 0dch,094h,08fh,0ebh,08bh,0d0h,03ch,028h,035h,072h,052h,03dh,0aah,0cfh,085h,0ebh
	defb 03eh,0feh,026h,035h,062h,052h,0f8h,004h,0f8h,02eh,04ah,0e6h,08ah,082h,094h,02ah
	defb 04bh,0f8h,02eh,053h,071h,0feh,037h,02bh,034h,0f8h,028h,03ah,04ah,02ch,0f8h,018h
	defb 034h,050h,0ffh
; 866Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_866f:
	defb 0dch,02eh,02eh,03ah,03eh,093h,081h,0a9h,053h,03fh,038h,036h,030h,02ah,039h,026h
	defb 03dh,0feh,0e6h,02eh,03dh,02ah,026h,03dh,0f8h,050h,0f8h,04ah,03ah,025h,04dh,052h
	defb 05dh,02dh,061h,0feh,0e4h,0e4h,0e4h,0f8h,06bh,0e5h,02eh,050h,02ch,037h,0ffh
; 869Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_869e:
	defb 0dch,02eh,03dh,084h,087h,03ah,09eh,097h,086h,0adh,03dh,0f8h,012h,08fh,081h,02fh
	defb 052h,053h,0feh,026h,071h,067h,026h,025h,04dh,04ah,0e6h,0ffh
; 86BAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_86ba:
	defb 0dch,02eh,02eh,03dh,0f8h,044h,0f8h,052h,034h,035h,03eh,089h,0cfh,085h,053h,02ah
	defb 02ah,04dh,038h,0feh,086h,0a7h,091h,030h,037h,030h,043h,027h,052h,05dh,0e6h,0feh
	defb 033h,04eh,053h,02bh,043h,04ch,039h,052h,05dh,071h,037h,0ffh
; 86E6h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_86e6:
	defb 0dch,085h,0b6h,051h,03fh,026h,034h,0f8h,028h,03eh,081h,0a0h,0f8h,02ah,03ah,026h
	defb 071h,037h,087h,0feh,08ch,0a7h,051h,047h,04bh,028h,062h,026h,026h,052h,05dh,0ffh
	defb 0dch,0f8h,06bh,060h,047h,0f8h,018h,028h,04dh,08eh,082h,0aeh,0adh,086h,0d2h,082h
	defb 071h,037h,030h,0feh,071h,037h,04dh,0e1h,0ffh
; 871Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_871f:
	defb 003h,076h,052h,0e1h,0e4h,0e4h,0e4h,0feh,099h,093h,03dh,0f8h,041h,03ah,085h,09fh
	defb 053h,030h,062h,071h,037h,025h,04dh,05ch,0fdh,012h,00fh,016h,01ah,0e0h,000h,021h
	defb 013h,01dh,0e5h,001h,012h,013h,001h,0feh,015h,013h,019h,000h,017h,00bh,01ch,020h
	defb 0e4h,0e4h,0e4h,0fdh,012h,05dh,02dh,053h,0f8h,055h,0f8h,05dh,059h,0e1h,0feh,09eh
	defb 0a8h,09bh,0f8h,054h,0f8h,023h,03dh,060h,052h,0f8h,019h,039h,03dh,02ah,0e1h,0feh
	defb 039h,052h,03dh,0f8h,002h,0f8h,063h,05dh,04fh,027h,02ah,0e1h,0ffh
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
; 87ACh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_87ac:
	defb 003h,07dh,040h,040h,0e4h,0e4h,0e4h,029h,04fh,02ah,039h,0e5h,0feh,010h,019h,022h
	defb 000h,012h,019h,01fh,018h,00eh,00fh,01ch,0e0h,0fch,07dh,09eh,0a8h,09bh,0f8h,054h
	defb 0f8h,023h,03eh,02eh,02eh,03ah,03eh,026h,039h,026h,071h,0e0h,0feh,02eh,052h,039h
	defb 0f8h,07fh,071h,06bh,026h,099h,0cfh,08bh,0adh,086h,060h,05dh,043h,033h,0feh,027h
	defb 038h,03eh,010h,019h,022h,000h,012h,019h,01fh,018h,00eh,047h,08eh,082h,093h,0feh
	defb 082h,0e5h,0b4h,0b8h,081h,029h,02ch,04eh,05dh,039h,0fbh
; 8807h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8807:
	defb 0d5h,084h,0a9h,03eh,00ch,016h,00bh,00dh,015h,000h,00dh,019h,016h,019h,01ch,0feh
	defb 018h,00bh,01dh,00bh,03dh,08fh,081h,090h,086h,0d1h,082h,0f8h,00dh,085h,0adh,086h
	defb 0d2h,0feh,082h,093h,087h,08bh,0d1h,0bfh,08fh,081h,0f8h,030h,0f8h,033h,0e6h,0fdh
	defb 0f8h,035h,0f8h,00ch,0ebh,03dh,099h,081h,092h,087h,09bh,08dh,081h,086h,0f8h,03ah
	defb 0bfh,08fh,081h,0feh,0e5h,010h,019h,022h,000h,012h,019h,01fh,018h,00eh,038h,048h
	defb 04bh,03dh,0b4h,091h,0feh,0a7h,0d2h,087h,051h,0f8h,018h,032h,037h,047h,04bh,029h
	defb 027h,02ah,0e0h,0fdh,02eh,026h,071h,0e0h,010h,019h,022h,000h,012h,019h,01fh,018h
	defb 00eh,00fh,01ch,0fbh
; 887Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_887b:
	defb 003h,0d5h,0e4h,0e4h,0e4h,01dh,018h,00bh,015h,00fh,0fch,003h,076h,05dh,04eh,05dh
	defb 0e1h,0e4h,0e4h,039h,05bh,0e5h,0f8h,066h,0f8h,03eh,051h,0fch,0d5h,084h,0e5h,084h
	defb 0a9h,05dh,0e4h,0e4h,0e4h,08bh,0d1h,094h,081h,0b8h,0ebh,0e6h,0feh,085h,081h,0a8h
	defb 0e4h,08bh,0d1h,094h,081h,0b8h,0ebh,05dh,0e6h,0feh,029h,066h,028h,037h,026h,04dh
	defb 02ah,0e1h,0fch,076h,08bh,0d1h,094h,081h,0b8h,0ebh,0e1h,0feh,0e4h,0e4h,0e4h,025h
	defb 03dh,019h,01fh,01eh,00fh,01ch,000h,012h,00fh,00bh,020h,00fh,0feh,018h,03dh,0a9h
	defb 0b4h,08ch,08fh,0adh,08ch,05dh,071h,034h,0e1h,0fdh,030h,02ah,030h,0e5h,025h,03dh
	defb 0f8h,028h,0e4h,0e4h,0e4h,0a3h,091h,04bh,03ah,02eh,04fh,0feh,02fh,04eh,034h,03eh
	defb 05ah,0fch,0d5h,01dh,018h,00bh,015h,00fh,0e5h,0feh,029h,0f8h,03eh,047h,043h,05dh
	defb 025h,043h,026h,039h,0e6h,0fdh,084h,0a9h,053h,02eh,04fh,02fh,04eh,02ah,02dh,034h
	defb 03dh,03eh,0a3h,091h,04bh,0feh,03ah,060h,03eh,039h,026h,0e5h,029h,0f8h,03eh,04bh
	defb 038h,029h,0f8h,03eh,04bh,03dh,0feh,087h,095h,03ah,05dh,0fch,003h,076h,08bh,0d1h
	defb 094h,081h,0b8h,0ebh,0e1h,081h,09fh,053h,050h,02ah,04bh,052h,0fch,0d5h,0e4h,0e4h
	defb 0e4h,01dh,018h,00bh,015h,00fh,0e5h,029h,0f8h,03eh,053h,0a1h,08fh,0a8h,0e4h,0feh
	defb 0afh,080h,051h,099h,085h,081h,030h,034h,025h,038h,0e5h,0fdh,018h,00bh,01eh,019h
	defb 0f8h,016h,03ah,04ah,04dh,0f8h,044h,086h,0c1h,039h,019h,01fh,01eh,00fh,0feh,01ch
	defb 000h,012h,00fh,00bh,020h,00fh,018h,0bdh,087h,0b1h,086h,053h,029h,02eh,039h,0feh
	defb 050h,04eh,034h,0e6h,0fdh,0a9h,0b4h,08ch,08fh,0adh,08ch,060h,025h,071h,034h,050h
	defb 04eh,050h,04eh,047h,0feh,019h,01fh,01eh,00fh,01ch,000h,012h,00fh,00bh,020h,00fh
	defb 018h,03dh,0f8h,051h,089h,0bch,0feh,0a2h,047h,0e4h,0e4h,0e4h,044h,052h,039h,0f8h
	defb 018h,031h,037h,04bh,04eh,034h,0e6h,0fdh,085h,0a9h,04bh,03eh,0a2h,082h,085h,03dh
	defb 0f8h,046h,060h,03ah,056h,043h,038h,026h,0feh,0e4h,0e4h,0e4h,03dh,034h,04eh,0f8h
	defb 024h,052h,060h,026h,071h,034h,0fch,003h,076h,033h,052h,039h,0e5h,062h,02ah,039h
	defb 0e4h,0e4h,0e4h,0fch,0d5h,047h,038h,047h,038h,019h,01fh,01eh,00fh,01ch,000h,012h
	defb 00fh,00bh,020h,00fh,018h,0feh,03dh,089h,0bch,0a2h,034h,035h,03eh,0f8h,035h,0f8h
	defb 00ch,085h,0cfh,089h,087h,02ah,04bh,025h,0feh,036h,046h,04bh,04eh,034h,0f8h,03ah
	defb 08eh,082h,089h,0b4h,048h,094h,0adh,09fh,0adh,05dh,0feh,0e6h,0fdh,0a3h,091h,04bh
	defb 03ah,038h,071h,037h,085h,0a9h,04bh,03dh,04ah,027h,039h,089h,0bch,0feh,0a2h,034h
	defb 035h,03eh,040h,04eh,034h,02ch,03eh,039h,026h,08eh,0adh,0b3h,081h,05dh,0feh,071h
	defb 034h,0e4h,0e4h,0e4h,0fch,003h,076h,0e4h,0e4h,0e4h,043h,02fh,02ah,0fch,0d5h,029h
	defb 0f8h,03eh,04bh,047h,0f8h,059h,059h,05dh,0e6h,0feh,026h,05ah,04eh,050h,031h,04eh
	defb 04bh,04eh,04dh,0e4h,0e4h,0e4h,0feh,030h,02ah,030h,0e5h,025h,03dh,0f8h,052h,03eh
	defb 0e4h,0e4h,0e4h,0fch,003h,076h,025h,0e4h,03dh,0e4h,0f8h,052h,0e4h,0e4h,0e4h,0e1h
	defb 0fch,0d5h,03ah,056h,043h,038h,027h,050h,04eh,050h,04eh,051h,0f8h,014h,071h,037h
	defb 02ch,04eh,034h,0feh,03dh,03eh,0e4h,0e4h,0e4h,025h,03dh,029h,0f8h,060h,0e6h,0fdh
	defb 025h,03dh,0f8h,052h,03eh,050h,04eh,050h,04eh,03dh,030h,034h,02eh,038h,051h,049h
	defb 04dh,0feh,030h,037h,02ch,04eh,034h,0f8h,02eh,0e5h,050h,04eh,050h,04eh,03ah,025h
	defb 034h,04bh,030h,0feh,026h,093h,090h,048h,085h,0b7h,087h,051h,025h,034h,028h,037h
	defb 02ch,04eh,034h,0feh,0e4h,0e4h,0e4h,0fch,076h,025h,03dh,0f8h,052h,0e4h,0e4h,0e4h
	defb 047h,030h,048h,0e1h,0fch,0d5h,01dh,018h,00bh,015h,00fh,0e5h,0f8h,01ch,03ah,029h
	defb 0f8h,03eh,047h,050h,02ah,04dh,0e6h,0feh,025h,03dh,0f8h,052h,03dh,031h,062h,04bh
	defb 030h,02fh,053h,0e4h,0e4h,0e4h,0fch,0d5h,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h
	defb 029h,0f8h,03eh,03ah,03eh,02ah,04ch,03eh,025h,0feh,071h,037h,02eh,033h,027h,04bh
	defb 044h,03eh,039h,026h,0e6h,0feh,0f8h,054h,0f8h,023h,03dh,0f8h,02fh,0f8h,02dh,051h
	defb 029h,030h,028h,037h,048h,04fh,027h,0e6h,0fdh,025h,03dh,0f8h,052h,03dh,081h,08bh
	defb 03ah,02fh,02ah,04bh,027h,02eh,038h,060h,03eh,039h,0feh,026h,0e4h,0e4h,0e4h,0f8h
	defb 054h,0f8h,023h,03dh,085h,0adh,086h,0adh,02fh,04eh,037h,026h,04dh,0feh,0bch,087h
	defb 0c1h,082h,03dh,044h,03eh,04ch,051h,02fh,053h,031h,052h,05dh,0e6h,0fdh,033h,03dh
	defb 0f8h,04fh,051h,0beh,089h,082h,031h,04eh,062h,0e4h,0e4h,0e4h,0bch,087h,0c1h,0feh
	defb 082h,041h,034h,061h,04ch,036h,02dh,04dh,0e6h,0fdh,0f8h,04fh,03dh,093h,087h,090h
	defb 0d2h,082h,03eh,0b0h,0a7h,0ebh,0adh,0c0h,0a9h,0ebh,051h,0feh,02ah,064h,071h,037h
	defb 026h,04dh,0e6h,002h,010h,03ah,026h,04dh,03eh,05ah,05dh,0e6h,0feh,026h,026h,02ah
	defb 0e4h,0e4h,0b0h,0a7h,0ebh,0adh,0c0h,0a9h,0ebh,05dh,0e6h,0fdh,0b0h,0a7h,0ebh,0adh
	defb 0c0h,0a9h,0ebh,03dh,0f8h,04fh,051h,0beh,089h,082h,030h,04fh,0e0h,0feh,0fbh
; 8BDAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8bda:
	defb 0d7h,03fh,02fh,030h,064h,04ch,03dh,086h,0d0h,087h,0b4h,0adh,02ah,0e1h,0feh,0e4h
	defb 0e4h,0e4h,026h,026h,038h,02eh,04fh,03ah,0f8h,070h,034h,05bh,0e6h,0fdh,02eh,04eh
	defb 02ah,04bh,03fh,038h,071h,067h,030h,04ch,030h,04ah,027h,038h,029h,047h,0feh,071h
	defb 037h,026h,034h,038h,02eh,04fh,05dh,0e6h,0fdh,084h,0a9h,03eh,01ch,01fh,018h,018h
	defb 013h,018h,011h,000h,017h,00bh,018h,0feh,0f8h,035h,0f8h,00ch,0ebh,08bh,0d1h,0adh
	defb 0f8h,041h,039h,0a5h,082h,09ch,081h,05dh,0e6h,0feh,084h,0a9h,03dh,0f8h,041h,03ah
	defb 036h,026h,037h,02eh,04eh,04dh,02ah,039h,0e1h,0fch,002h,0d7h,0f8h,018h,037h,04fh
	defb 071h,0e0h,0e0h,0ffh
; 8C4Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8c4e:
	defb 003h,0d7h,0e4h,0e4h,0e4h,099h,0c8h,0e4h,0e4h,099h,0c8h,0e4h,0e4h,0e4h,061h,027h
	defb 05dh,0e1h,0feh,03eh,048h,026h,05dh,04fh,027h,0e1h,0feh,033h,04fh,033h,04fh,09dh
	defb 0adh,0bdh,0adh,038h,026h,02eh,027h,02ah,071h,0e0h,0ffh
; 8C79h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8c79:
	defb 0d7h,02bh,02eh,028h,04dh,02ah,0e4h,0e4h,0e4h,02eh,03dh,0f8h,006h,0e6h,0feh,08bh
	defb 0adh,088h,081h,0aeh,08ch,05dh,0e6h,0feh,0aeh,08ch,03ah,029h,02ah,02fh,04eh,04dh
	defb 0f8h,03eh,03ah,029h,04eh,051h,0feh,034h,029h,032h,062h,029h,0f8h,03eh,03eh,034h
	defb 031h,02ah,04dh,0fdh,0f8h,028h,0f8h,069h,03dh,08bh,0d2h,082h,0bfh,05dh,0e4h,0e4h
	defb 026h,02ch,05ch,071h,0e0h,0ffh
; 8CBFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8cbf:
	defb 003h,0d7h,0e4h,0e4h,084h,0a9h,03dh,0e4h,0e4h,084h,0a9h,03dh,03eh,048h,02fh,051h
	defb 08ah,085h,0feh,092h,03ah,038h,04dh,038h,03eh,0e1h,0feh,029h,0f8h,03eh,03dh,0f8h
	defb 066h,03eh,0e1h,0fch,003h,076h,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h,0feh,01dh
	defb 019h,016h,013h,00eh,000h,01dh,018h,00bh,015h,00fh,0fch,0d7h,0e4h,0e4h,0e4h,01dh
	defb 018h,00bh,015h,00fh,0e1h,0feh,090h,0ebh,08fh,053h,09ch,0beh,03ah,043h,02dh,034h
	defb 0e4h,0e4h,0feh,039h,05bh,0e1h,0fch,076h,0e4h,0e4h,0e4h,0f8h,024h,03ah,026h,033h
	defb 026h,05dh,052h,05dh,04fh,027h,0e1h,0ffh
; 8D27h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8d27:
	defb 003h,076h,02eh,0e5h,02eh,04eh,03eh,0e1h,0feh,0e4h,0e4h,0e4h,0bfh,0ebh,0beh,0ebh
	defb 0e4h,093h,0a6h,0cfh,0c5h,0e1h,0fch,0d8h,033h,03dh,0f8h,07dh,04ch,05dh,0e6h,0feh
	defb 086h,091h,097h,051h,0f8h,038h,02dh,061h,04dh,093h,0a6h,0cfh,0c5h,02fh,0e6h,0feh
	defb 010h,019h,022h,000h,012h,019h,01fh,018h,00eh,00fh,01ch,0e0h,0ffh
; 8D64h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8d64:
	defb 0d8h,029h,04eh,03eh,01ch,00fh,00eh,000h,00ch,016h,00bh,01dh,01eh,00fh,01ch,0feh
	defb 02eh,04eh,060h,0f8h,057h,02dh,043h,026h,0e6h,029h,04eh,03dh,0b0h,0a9h,097h,0ebh
	defb 0bch,0feh,060h,049h,071h,02ch,04ch,0a7h,0d2h,082h,0a7h,030h,037h,048h,04fh,027h
	defb 0ffh
; 8D95h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8d95:
	defb 0dah,043h,071h,037h,034h,05ch,0e6h,01dh,018h,00bh,015h,00fh,0e0h,0feh,029h,04eh
	defb 03eh,01ah,01ch,00fh,00eh,00bh,01eh,019h,01ch,0e6h,0feh,0b4h,0d0h,0adh,0b0h,0a8h
	defb 0f8h,04eh,060h,03dh,080h,0adh,0bfh,0cfh,08bh,0d1h,060h,03eh,0feh,029h,04eh,03dh
	defb 0f8h,004h,03ah,060h,04dh,047h,03dh,03eh,026h,039h,026h,0e6h,0fdh,0f8h,072h,0f8h
	defb 05ch,03dh,09ch,0beh,02ah,061h,027h,02ah,034h,046h,030h,037h,048h,04dh,0ffh
; 8DE4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8de4:
	defb 0d9h,029h,04eh,034h,035h,03eh,044h,071h,0f8h,02ah,0f8h,03ch,0f8h,06ah,03dh,080h
	defb 0adh,08ah,0feh,091h,0bfh,08fh,081h,01fh,016h,01eh,01ch,00bh,00ch,019h,022h,0feh
	defb 05dh,0e6h,0fdh,0f8h,044h,093h,082h,0a7h,0d2h,082h,029h,02ah,02ah,028h,03dh,0b2h
	defb 087h,09ah,0feh,090h,0ebh,0a0h,05dh,0e6h,0fdh,029h,04eh,034h,035h,03ah,0a7h,0d2h
	defb 082h,0a7h,02fh,04eh,04dh,02eh,038h,0feh,051h,09dh,089h,0a7h,03ah,029h,047h,028h
	defb 0ffh
; 8E35h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8e35:
	defb 07eh,025h,071h,0e0h,0e4h,0e4h,0e4h,01dh,018h,00bh,015h,00fh,0e6h,0feh,037h,029h
	defb 02ch,04eh,059h,072h,0e4h,0e4h,0e4h,034h,071h,034h,0f8h,01ch,0e5h,081h,086h,0feh
	defb 051h,03fh,02bh,038h,071h,034h,04ah,0e6h,0fdh,08bh,0adh,0b7h,082h,053h,047h,034h
	defb 052h,02ah,071h,034h,052h,059h,072h,0ffh
; 8E6Dh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8e6d:
	defb 076h,052h,0e1h,087h,0beh,08ch,0b4h,03ah,080h,0b3h,053h,0e1h,0fch,07eh,08bh,0adh
	defb 0c3h,081h,032h,052h,060h,047h,026h,026h,0e5h,01dh,018h,00bh,015h,00fh,0feh,09eh
	defb 0a8h,09bh,053h,0f8h,024h,052h,060h,047h,019h,013h,016h,013h,022h,03dh,0feh,08dh
	defb 0cfh,088h,081h,0b5h,03eh,0f8h,044h,0b4h,0d2h,082h,0bfh,059h,072h,0e6h,0fdh,09eh
	defb 0a8h,09bh,03eh,0f8h,06fh,0f8h,031h,064h,02ah,026h,0f8h,04fh,0e5h,09eh,0adh,081h
	defb 090h,0feh,03dh,0f8h,028h,03dh,034h,046h,03ah,08dh,0cfh,088h,081h,0b5h,051h,03dh
	defb 02eh,030h,038h,0feh,04dh,0e6h,0fdh,0a3h,091h,03eh,0b1h,0ebh,0a0h,0e4h,09eh,095h
	defb 080h,038h,030h,037h,047h,0f8h,06dh,0f8h,066h,0feh,059h,072h,071h,034h,0e6h,0feh
	defb 0f8h,036h,053h,050h,02ah,04bh,09eh,081h,091h,086h,0e5h,089h,0b4h,0adh,0a4h,095h
	defb 0d1h,0feh,082h,030h,038h,071h,034h,09dh,0bch,059h,072h,0e6h,0fdh,0a3h,091h,03eh
	defb 08ch,082h,0b4h,091h,0f8h,03eh,0e5h,0b1h,0ebh,0a0h,03dh,085h,0ebh,093h,0feh,0a7h
	defb 0cfh,0b4h,03dh,086h,0bdh,0adh,03ah,09eh,081h,087h,0aah,09bh,0c9h,0a8h,0a0h,0feh
	defb 051h,02ah,02ch,030h,034h,04bh,030h,026h,0e6h,0fdh,089h,094h,09fh,038h,026h,027h
	defb 095h,09dh,0adh,03dh,0b1h,0ebh,0a0h,0a1h,0ebh,085h,0feh,0ebh,03dh,017h,01dh,022h
	defb 085h,0ebh,093h,0a7h,0cfh,0b4h,04bh,030h,026h,0fch,002h,076h,017h,01dh,022h,038h
	defb 026h,028h,062h,0f8h,035h,0f8h,00ch,0ebh,03dh,099h,0ebh,0bch,031h,027h,0feh,051h
	defb 042h,02eh,04dh,0c3h,08eh,089h,0adh,0e4h,099h,0ebh,0bch,059h,072h,039h,026h,0feh
	defb 02ah,0fch,07eh,033h,03dh,085h,0ebh,093h,0a7h,0cfh,0b4h,051h,033h,02eh,03dh,0aah
	defb 0cfh,085h,0ebh,0feh,03ah,030h,043h,071h,034h,04bh,030h,026h,03dh,059h,072h,0fch
	defb 002h,076h,085h,0afh,03eh,0e1h,0fch,07eh,039h,026h,0e4h,0e4h,0e4h,0aah,051h,050h
	defb 04bh,039h,02ah,071h,034h,0e6h,0feh,026h,048h,0e4h,0e4h,0e4h,039h,03ah,047h,02bh
	defb 026h,037h,029h,04bh,052h,0e0h,0ffh
; 8FC4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_8fc4:
	defb 002h,07eh,033h,052h,039h,038h,02eh,04fh,02ah,03dh,027h,0e6h,01dh,018h,00bh,015h
	defb 00fh,0fch,07eh,050h,030h,03eh,0e4h,0e4h,0e4h,02bh,044h,04bh,03dh,0f8h,035h,0f8h
	defb 00ch,03ah,050h,030h,03dh,0feh,031h,065h,037h,051h,02ah,02dh,037h,026h,034h,052h
	defb 059h,072h,0e6h,0feh,033h,03dh,034h,046h,03ah,031h,044h,039h,04eh,034h,087h,095h
	defb 051h,031h,037h,0fdh,059h,072h,053h,02bh,044h,04bh,03eh,050h,030h,051h,0bdh,093h
	defb 082h,030h,0e5h,02eh,0feh,038h,057h,038h,02ch,09ah,094h,0adh,030h,034h,0e6h,0fdh
	defb 050h,030h,03eh,0e4h,0e4h,0e4h,017h,00fh,01eh,00bh,016h,000h,011h,00fh,00bh,01ch
	defb 0feh,051h,085h,0adh,08dh,081h,02fh,032h,034h,02ah,071h,034h,03dh,059h,072h,0e0h
	defb 0fdh,050h,030h,03dh,0aah,0c1h,0cfh,093h,0aah,0b4h,0ebh,03dh,031h,065h,037h,051h
	defb 02eh,0feh,026h,036h,03ah,0e6h,0fdh,059h,072h,053h,02bh,044h,04bh,03dh,0f8h,039h
	defb 0f8h,029h,02ah,034h,035h,03eh,01dh,00eh,013h,0feh,048h,018h,00fh,00eh,021h,0e5h
	defb 0bfh,0a9h,081h,0adh,0c1h,0a0h,039h,052h,05ch,03ah,0feh,030h,02ah,086h,0d2h,082h
	defb 09fh,051h,030h,046h,02fh,039h,02ah,071h,034h,0e0h,0fdh,050h,030h,03eh,0f8h,04ah
	defb 0f8h,036h,03dh,085h,0aeh,087h,0b4h,0d2h,082h,09dh,082h,051h,039h,0feh,053h,030h
	defb 039h,053h,04bh,0e4h,0e4h,0e4h,0fdh,017h,00fh,01eh,00bh,016h,000h,011h,00fh,00bh
	defb 01ch,03dh,085h,081h,0a7h,0d2h,082h,0feh,051h,036h,05fh,02dh,034h,0e6h,0b3h,0adh
	defb 0b4h,0bdh,0ebh,0a6h,0adh,0bch,03dh,083h,0feh,0adh,0b4h,0d2h,051h,027h,02dh,039h
	defb 053h,04bh,0fch,002h,076h,0c6h,093h,0aah,0beh,0cfh,090h,0e6h,0feh,029h,0f8h,03eh
	defb 053h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,051h,0e1h,0fch,002h,07eh,033h,027h,059h
	defb 072h,0e6h,061h,027h,030h,037h,047h,019h,013h,016h,013h,022h,03dh,0feh,08dh,0cfh
	defb 088h,081h,0b5h,051h,050h,034h,033h,027h,038h,032h,052h,02ah,04bh,059h,0feh,072h
	defb 0e0h,0fdh,094h,08fh,0ebh,08bh,0d0h,053h,099h,08bh,060h,0f8h,024h,052h,05dh,03dh
	defb 047h,0e4h,0e4h,0feh,050h,030h,053h,0f8h,045h,0f8h,007h,0f8h,034h,0f8h,04bh,060h
	defb 010h,019h,022h,03ah,0f8h,07bh,0f8h,071h,030h,034h,0feh,02ah,04bh,059h,072h,0fch
	defb 002h,076h,025h,03dh,0f8h,028h,03dh,093h,081h,0a9h,0e0h,0e4h,0e4h,0e4h,0fch,07eh
	defb 01dh,018h,00bh,015h,00fh,0e6h,09eh,0a8h,09bh,02ah,04bh,0e5h,026h,048h,094h,08fh
	defb 0feh,0ebh,08bh,0d0h,02ah,04bh,025h,05ah,02ah,071h,034h,09eh,0a8h,09bh,03dh,0aah
	defb 0cfh,0feh,085h,0ebh,03dh,085h,0afh,051h,050h,034h,032h,0e0h,0e0h,0ffh
; 9182h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9182:
	defb 07eh,08ch,0e5h,08ch,097h,0ebh,087h,0e4h,0e4h,0e4h,0e4h,0fch,003h,07eh,01dh,018h
	defb 00bh,015h,00fh,0e4h,0e4h,0a3h,091h,053h,02eh,03dh,043h,043h,029h,0f8h,03eh,0feh
	defb 051h,0f8h,018h,03dh,053h,031h,03eh,05ah,03eh,039h,026h,0e6h,0fdh,025h,04eh,051h
	defb 0e4h,0e4h,017h,00fh,01eh,00bh,016h,051h,036h,02ah,027h,03eh,05ah,0feh,059h,072h
	defb 0e6h,0fdh,0a0h,0e5h,0a0h,08ch,0a1h,03dh,083h,0a9h,0adh,041h,03dh,0e4h,0e4h,0e4h
	defb 0feh,0c5h,0a9h,0b6h,0adh,093h,059h,072h,0e6h,0fdh,025h,04eh,03dh,099h,085h,081h
	defb 0f8h,060h,0f8h,061h,051h,0e4h,0e4h,029h,030h,028h,037h,048h,0feh,04dh,0fch,076h
	defb 08bh,0adh,0aeh,08fh,017h,00fh,01eh,00bh,016h,000h,011h,00fh,00bh,01ch,03dh,099h
	defb 0feh,085h,081h,0f8h,060h,0f8h,061h,05dh,039h,0e1h,0fch,07eh,050h,030h,03eh,0f8h
	defb 031h,03dh,0f8h,046h,03dh,0f8h,04ah,0f8h,036h,03dh,085h,0c0h,051h,02eh,028h,04dh
	defb 0feh,02eh,038h,03eh,060h,02bh,052h,02ah,071h,034h,0e4h,0e4h,0e4h,0fdh,059h,072h
	defb 053h,0e5h,0a0h,08ch,0a1h,03eh,035h,053h,027h,0e6h,0feh,0f8h,04ah,053h,050h,03ah
	defb 03dh,02eh,030h,037h,02bh,034h,083h,0a9h,0adh,03dh,034h,046h,0feh,03ah,0e4h,0e4h
	defb 0e4h,01dh,018h,00bh,015h,00fh,0fch,002h,076h,017h,00fh,01eh,00bh,016h,000h,011h
	defb 00fh,00bh,01ch,03dh,099h,085h,081h,0f8h,060h,0f8h,061h,0feh,03eh,0e1h,0fch,003h
	defb 07eh,08eh,082h,089h,082h,03dh,027h,031h,026h,086h,0d0h,087h,0bfh,03ah,0b0h,0a9h
	defb 097h,0feh,0ebh,0bch,051h,0e4h,0e4h,0e4h,0feh,02eh,04eh,0f8h,003h,0f8h,00dh,03dh
	defb 0f8h,060h,0f8h,061h,060h,03eh,099h,085h,081h,060h,02bh,052h,0e6h,0feh,0f8h,041h
	defb 03ah,0e4h,0e4h,0e4h,0b0h,0a9h,097h,0ebh,0bch,051h,0e6h,0fbh
; 92AEh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_92ae:
	defb 0deh,02eh,071h,035h,05dh,0e5h,01dh,018h,00bh,015h,00fh,0e0h,0fbh
; 92BBh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_92bb:
	defb 003h,076h,00ch,013h,011h,000h,00ch,019h,01dh,01dh,0e4h,0e4h,0e4h,0f8h,038h,02bh
	defb 037h,026h,034h,03dh,02ah,0fch,0d4h,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h,0feh
	defb 04ah,027h,02eh,033h,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,041h,0e4h,0e4h,0e4h
	defb 0feh,048h,03eh,04ch,047h,061h,071h,037h,02bh,034h,039h,0e6h,050h,034h,030h,03dh
	defb 047h,038h,041h,0fbh
; 92FFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_92ff:
	defb 076h,084h,0a9h,03eh,004h,0f8h,053h,0f8h,069h,038h,04ch,036h,026h,037h,026h,04dh
	defb 080h,087h,0a0h,051h,03eh,04bh,026h,03ah,0feh,02bh,034h,0e6h,0fch,0d4h,080h,087h
	defb 0a0h,0e1h,03eh,04bh,028h,048h,032h,052h,04ah,0e6h,000h,01dh,018h,00bh,015h,00fh
	defb 0e5h,0feh,0e4h,0e4h,0e4h,026h,035h,061h,0e5h,0f8h,03ah,093h,082h,03dh,085h,081h
	defb 085h,0adh,0e5h,092h,0adh,08bh,0d2h,0adh,0feh,051h,0f8h,063h,050h,071h,034h,047h
	defb 03dh,03eh,0ebh,0f8h,038h,0e4h,0e4h,0e4h,0f8h,03ah,0f8h,02fh,03ah,0f8h,033h,051h
	defb 029h,02ch,02eh,0feh,038h,03ah,039h,04dh,0e6h,0fch,0d4h,026h,035h,061h,0e5h,09ah
	defb 0d2h,082h,08bh,0d1h,091h,030h,034h,0f8h,03ah,093h,082h,09dh,0adh,098h,082h,03eh
	defb 003h,0feh,0bch,038h,03ch,045h,04dh,02eh,038h,03eh,039h,026h,03dh,05dh,0e6h,04ah
	defb 04ch,086h,0d2h,082h,0a9h,091h,039h,0feh,092h,0adh,08bh,0d2h,0adh,053h,042h,030h
	defb 02ch,039h,04dh,0e6h,0fdh,02eh,03dh,061h,027h,030h,04ah,027h,047h,039h,026h,085h
	defb 0adh,085h,087h,0e4h,0e4h,0e4h,0a5h,082h,09ch,081h,0feh,060h,025h,04dh,029h,0f8h
	defb 03eh,039h,04bh,04ah,02ch,050h,02ah,04dh,03eh,05ah,0e6h,0fdh,029h,043h,028h,034h
	defb 035h,03dh,0a5h,0cfh,086h,0d1h,082h,051h,0a4h,081h,081h,091h,0e5h,044h,034h,030h
	defb 037h,0feh,02ch,04eh,04dh,047h,03dh,03eh,088h,0adh,0a7h,0d2h,087h,060h,047h,085h
	defb 097h,060h,047h,0e5h,01dh,00fh,022h,0feh,060h,047h,039h,026h,0e6h,0feh,034h,05dh
	defb 03fh,038h,036h,0e4h,0e4h,0e4h,021h,00bh,01ch,0e8h,0f8h,03ah,08eh,082h,0e9h,05dh
	defb 0e0h,0fdh,050h,034h,030h,03eh,029h,0f8h,03eh,04bh,03ah,033h,03dh,0f8h,02fh,051h
	defb 025h,034h,028h,037h,026h,04dh,03dh,05dh,04ah,0feh,029h,0f8h,03eh,04bh,03dh,0f8h
	defb 038h,02bh,053h,026h,051h,039h,0e6h,0fch,002h,076h,0afh,0b6h,0adh,0f8h,01ah,02bh
	defb 061h,04ch,02ah,0e1h,000h,00ch,013h,011h,000h,00ch,019h,01dh,01dh,0fch,0d4h,029h
	defb 0f8h,03eh,047h,025h,03dh,02eh,061h,047h,034h,035h,051h,0f8h,018h,034h,05dh,04fh
	defb 027h,0e1h,0feh,0f8h,035h,0f8h,00ch,085h,0cfh,089h,087h,060h,0f8h,038h,043h,04eh
	defb 034h,0f8h,03ah,08eh,082h,0afh,08dh,081h,0f8h,01ah,0e6h,0feh,033h,030h,037h,0f8h
	defb 025h,03dh,0f8h,03ah,08eh,082h,051h,03ah,039h,027h,0f8h,03ah,0f8h,023h,03dh,034h
	defb 043h,057h,034h,035h,0fdh,0f8h,03ah,08eh,082h,051h,0a4h,082h,099h,091h,02fh,032h
	defb 0e5h,08bh,083h,0adh,030h,0e5h,0afh,08dh,081h,0f8h,01ah,051h,0feh,0f8h,038h,044h
	defb 0e4h,0e4h,0e4h,086h,0d1h,082h,0b2h,0e5h,087h,0adh,0a9h,0adh,030h,037h,0e4h,0e4h
	defb 0e4h,040h,034h,0feh,034h,063h,0f8h,03ah,0f8h,02fh,03ah,09bh,0c9h,0ebh,0bch,0bdh
	defb 0cfh,087h,02fh,032h,04dh,0e6h,0fdh,059h,036h,03ah,0f8h,01bh,0f8h,073h,0f8h,048h
	defb 039h,08bh,08ch,092h,0a0h,05dh,0e6h,02eh,03dh,0f8h,035h,03ah,025h,04bh,033h,026h
	defb 0feh,03eh,034h,028h,04dh,02eh,038h,03eh,039h,026h,0e6h,000h,050h,04eh,050h,04eh
	defb 03dh,0a2h,087h,09ah,0d2h,082h,0feh,0e4h,0e4h,0e4h,0f8h,038h,02bh,053h,026h,047h
	defb 0e6h,0fch,002h,076h,08bh,0d2h,087h,03ah,025h,064h,04eh,04dh,02eh,038h,03eh,039h
	defb 026h,0e4h,0e4h,038h,060h,047h,026h,026h,034h,0feh,026h,03dh,02ah,0e0h,0fch,0d4h
	defb 050h,034h,030h,047h,029h,0f8h,03eh,047h,0e5h,0f8h,03ah,0f8h,02fh,060h,02eh,033h
	defb 086h,08bh,0d2h,082h,085h,090h,05dh,053h,0feh,087h,095h,041h,02ah,028h,04eh,062h
	defb 0bfh,086h,0a5h,082h,039h,0bbh,087h,05dh,0e6h,0fdh,050h,04eh,050h,04eh,03dh,086h
	defb 0b1h,0adh,051h,038h,04ch,03ah,02ch,04dh,03dh,03eh,0e5h,032h,026h,05bh,026h,0feh
	defb 0f8h,07fh,071h,06bh,026h,08bh,0d1h,082h,085h,0adh,08bh,03dh,0b4h,0d0h,0ebh,094h
	defb 0a7h,08ch,093h,02ch,04bh,026h,0feh,05dh,04fh,027h,037h,0e6h,0fdh,029h,0f8h,03eh
	defb 047h,050h,034h,030h,047h,0f8h,03ah,0f8h,02fh,060h,0e5h,03dh,034h,04eh,0f8h,024h
	defb 03bh,043h,060h,02eh,02eh,03ah,0feh,03dh,02eh,04dh,030h,02ah,039h,026h,03dh,05dh
	defb 0e6h,0fch,002h,076h,0e4h,0e4h,0e4h,084h,0a9h,03dh,0f8h,03ah,026h,03eh,0e5h,034h
	defb 05dh,03fh,038h,036h,0e6h,086h,08ah,09eh,02ah,04bh,0feh,0b4h,0a4h,082h,03ah,039h
	defb 04dh,034h,046h,03ah,0e5h,080h,087h,0a0h,051h,03eh,04bh,027h,034h,046h,03ah,0e5h
	defb 0feh,0e4h,0e4h,0e4h,00ch,013h,011h,000h,00ch,019h,01dh,01dh,0e5h,086h,08ah,09eh
	defb 051h,034h,029h,031h,0e0h,0fch,0d4h,061h,035h,04bh,053h,02ah,071h,037h,047h,050h
	defb 04eh,050h,04eh,03dh,034h,034h,02ah,026h,03eh,029h,050h,04bh,0feh,039h,026h,0e6h
	defb 000h,099h,081h,0f8h,01ah,03eh,0f8h,03ah,0f8h,02fh,02ah,04bh,085h,081h,09dh,082h
	defb 02fh,04eh,04dh,053h,0e5h,0feh,08bh,0d2h,082h,0f8h,01ah,03eh,0f8h,03ah,0f8h,02fh
	defb 03ah,03dh,02eh,04dh,0e6h,0fdh,033h,030h,037h,0e5h,0f8h,038h,02bh,03dh,02eh,071h
	defb 034h,0f8h,01ah,03eh,0f8h,024h,03bh,043h,060h,0f8h,03ah,0f8h,023h,038h,030h,037h
	defb 0feh,0f8h,052h,0f8h,038h,051h,043h,071h,038h,027h,031h,04dh,03dh,05dh,0e6h,0fch
	defb 003h,076h,0a9h,081h,0aeh,081h,047h,025h,04dh,0e6h,0feh,084h,0a9h,03eh,0e4h,0e4h
	defb 0f8h,052h,0f8h,038h,051h,025h,026h,030h,037h,026h,04dh,0e6h,0fch,0d4h,01dh,018h
	defb 00bh,015h,00fh,0e5h,050h,02ah,071h,034h,0e6h,0feh,050h,034h,030h,053h,086h,08ah
	defb 09eh,051h,087h,098h,082h,02ah,04bh,085h,081h,09dh,082h,030h,037h,048h,04fh,0feh
	defb 027h,0e6h,047h,038h,0b4h,0d2h,082h,085h,0adh,03dh,04ah,030h,044h,05dh,0feh,0e4h
	defb 0e4h,0e4h,04bh,02ch,03ah,030h,037h,048h,04dh,0e6h,0fch,002h,076h,047h,027h,025h
	defb 052h,034h,03dh,032h,050h,03ah,03eh,039h,04bh,052h,0e0h,0fch,0d4h,042h,027h,0e1h
	defb 0e4h,0e4h,0e4h,033h,03dh,0f8h,043h,060h,0e5h,0bfh,086h,047h,039h,030h,03ah,0e4h
	defb 0e4h,0e4h,0feh,02eh,03dh,050h,034h,030h,03ah,0e1h,0feh,08bh,0d2h,082h,08ah,0adh
	defb 053h,025h,04dh,038h,026h,027h,03dh,02ah,0e0h,0e1h,0fch,076h,02fh,026h,057h,043h
	defb 060h,02dh,071h,030h,037h,025h,02bh,04bh,046h,039h,026h,0e6h,000h,026h,02ah,039h
	defb 04dh,0feh,086h,0d1h,082h,090h,060h,047h,08dh,081h,089h,082h,051h,081h,0a1h,0ebh
	defb 0b4h,031h,04dh,0e6h,0feh,0e4h,0e4h,0e4h,025h,052h,034h,03dh,02eh,038h,062h,05dh
	defb 0e6h,0fch,002h,0d4h,050h,034h,030h,047h,0f8h,028h,03ah,03eh,025h,048h,043h,04ch
	defb 051h,029h,02ah,031h,0e6h,0fdh,01dh,018h,00bh,015h,00fh,071h,0e0h,0feh,0e4h,0e4h
	defb 0e4h,02eh,052h,061h,02eh,033h,02fh,026h,057h,03dh,034h,034h,02ah,026h,05dh,0e6h
	defb 0feh,081h,0cfh,085h,081h,02bh,04ch,03dh,0e4h,0e4h,0e4h,02eh,026h,071h,0e0h,0e0h
	defb 0fbh,003h,0d4h,01dh,018h,00bh,015h,00fh,0e0h,0e0h,0ffh,003h,0d4h,043h,05dh,05dh
	defb 0e4h,0e4h,0e4h,043h,05dh,043h,05dh,0e4h,0e4h,0e4h,0ffh,003h,0d4h,01dh,018h,00bh
	defb 015h,00fh,0e4h,0e4h,0e4h,043h,05dh,05dh,0e4h,0e4h,0ffh
; 979Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_979a:
	defb 002h,07fh,01dh,018h,00bh,015h,00fh,0e0h,02eh,03dh,017h,00fh,01eh,00bh,016h,000h
	defb 011h,00fh,0feh,00bh,01ch,03ah,099h,085h,081h,0f8h,060h,0f8h,061h,039h,05ch,039h
	defb 026h,050h,0e6h,0feh,029h,026h,066h,04eh,0f8h,00fh,0f8h,01ah,03dh,03fh,038h,04ch
	defb 04ah,053h,04ch,05dh,0e0h,0fch,002h,076h,010h,019h,022h,02ah,0e1h,0e4h,0e4h,0e4h
	defb 061h,02eh,03ah,026h,04dh,0e1h,0fch,07fh,031h,055h,0f8h,00bh,028h,04dh,02fh,0e5h
	defb 01dh,018h,00bh,015h,00fh,0e6h,0feh,08bh,0d2h,082h,0a1h,0adh,03dh,0bch,080h,051h
	defb 0f8h,07dh,071h,037h,02eh,026h,0e0h,0ffh
; 9802h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9802:
	defb 002h,07fh,01dh,018h,00bh,015h,00fh,0e0h,0feh,084h,0a9h,047h,0e4h,0e4h,02eh,03dh
	defb 017h,00fh,01eh,00bh,016h,000h,011h,00fh,00bh,0feh,01ch,047h,0a0h,085h,08bh,038h
	defb 03eh,035h,053h,027h,0e6h,0fdh,0f8h,072h,0f8h,05ch,03dh,086h,0d2h,082h,09bh,038h
	defb 099h,081h,0c1h,087h,085h,0adh,051h,0f8h,063h,0feh,025h,050h,032h,037h,048h,04dh
	defb 0e0h,0ffh
; 9844h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9844:
	defb 003h,076h,02eh,02eh,03eh,0e1h,0fch,07fh,088h,0cfh,090h,0d0h,087h,051h,036h,02dh
	defb 04dh,03ah,03eh,08ah,081h,089h,082h,03dh,0feh,0a7h,0adh,0b0h,059h,072h,039h,026h
	defb 02ah,0ffh
; 9866h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9866:
	defb 07fh,01dh,018h,00bh,015h,00fh,0e6h,03fh,02fh,030h,064h,04ch,05dh,039h,0e4h,0e4h
	defb 0e4h,0feh,02eh,03dh,0b4h,0a6h,081h,0b1h,0adh,03dh,0f8h,046h,060h,0e4h,0e4h,0e4h
	defb 08ch,0bbh,060h,0feh,061h,027h,05dh,0e1h,0fch,003h,076h,090h,086h,0adh,0e4h,09bh
	defb 0c8h,081h,093h,02ah,0fch,07fh,010h,019h,022h,000h,012h,019h,01fh,018h,00eh,08ah
	defb 081h,089h,082h,03dh,0a6h,081h,0feh,0bdh,0a8h,0e6h,084h,0a9h,03eh,029h,043h,028h
	defb 038h,048h,04eh,04dh,0f8h,028h,051h,0f8h,031h,0feh,043h,035h,03ah,030h,037h,026h
	defb 034h,0e0h,0fch,002h,076h,010h,019h,022h,0e0h,086h,08ah,09eh,03dh,02ch,02fh,04ch
	defb 02bh,071h,034h,08bh,0d2h,0feh,082h,097h,051h,034h,034h,02bh,02bh,039h,029h,030h
	defb 037h,048h,04dh,071h,0e0h,0fch,002h,07fh,01dh,018h,00bh,015h,00fh,0e0h,0feh,010h
	defb 019h,022h,03dh,08bh,0d2h,082h,0b2h,082h,03dh,038h,027h,038h,02fh,051h,029h,0feh
	defb 047h,026h,030h,04eh,0e0h,0fbh
; 990Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_990c:
	defb 07fh,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h,0feh,061h,027h,048h,04bh,010h,019h
	defb 022h,03dh,08bh,0d2h,082h,0b2h,082h,051h,049h,05ah,04dh,0f8h,028h,053h,02bh,034h
	defb 0feh,04bh,030h,026h,039h,0fch,003h,076h,010h,019h,022h,0e4h,0e4h,0e4h,039h,05bh
	defb 05dh,0e1h,0fch,07fh,084h,0a9h,03eh,0e4h,0e4h,029h,0f8h,03eh,038h,035h,053h,071h
	defb 037h,0e5h,09bh,087h,0b3h,091h,039h,0f8h,076h,0f8h,02fh,03ah,0feh,025h,04dh,0e6h
	defb 0fdh,00ch,013h,011h,000h,00ch,019h,01dh,01dh,03eh,029h,0f8h,03eh,03ah,038h,071h
	defb 037h,03eh,034h,052h,039h,04dh,0b4h,0feh,0d2h,082h,085h,0adh,03ah,031h,054h,039h
	defb 02ah,036h,034h,02ah,047h,030h,04eh,052h,053h,0e6h,0feh,084h,0a9h,03eh,085h,0a9h
	defb 03ah,003h,0bch,0e5h,0f8h,065h,051h,0f8h,014h,050h,04eh,034h,0e6h,0feh,0bfh,08fh
	defb 081h,03ah,0f8h,049h,04dh,05ah,071h,038h,0f8h,003h,0f8h,03eh,03dh,02eh,038h,05dh
	defb 0e6h,0fdh,084h,0a9h,03eh,0c0h,093h,094h,0a0h,060h,03dh,003h,0f8h,035h,05dh,071h
	defb 034h,0e4h,0e4h,0e4h,0feh,0f8h,075h,0f8h,028h,0e5h,099h,087h,0f8h,052h,038h,03dh
	defb 003h,0f8h,035h,03eh,08bh,0d1h,082h,0f8h,03ah,0b2h,047h,099h,087h,0aeh,081h,0feh
	defb 02fh,04eh,086h,0d2h,082h,08dh,081h,0aah,082h,0bch,082h,051h,030h,026h,04bh,04eh
	defb 037h,026h,034h,03dh,0feh,05dh,0e6h,0fdh,025h,03dh,0f8h,052h,03eh,025h,03dh,0b4h
	defb 0b2h,087h,02ah,04bh,084h,0a9h,051h,0f8h,014h,071h,037h,02ch,04eh,034h,0e6h,0feh
	defb 02eh,02eh,03dh,0f8h,03dh,0f8h,001h,034h,035h,03dh,04ah,027h,03ah,0e4h,0e4h,0e4h
	defb 0fdh,003h,0bch,0f8h,067h,03eh,0a2h,0b3h,0adh,0beh,0ebh,087h,0e6h,0feh,0a9h,0a2h
	defb 094h,0f8h,012h,038h,030h,037h,0b2h,082h,0a2h,0adh,02fh,04eh,037h,026h,034h,038h
	defb 02eh,04fh,051h,034h,0feh,031h,02dh,04bh,04eh,034h,0e6h,033h,03dh,0f8h,028h,0e5h
	defb 084h,0a9h,03eh,044h,044h,047h,03eh,039h,047h,033h,053h,0feh,04eh,0e4h,0e4h,0e4h
	defb 03fh,061h,026h,0b4h,0d2h,082h,08fh,081h,05dh,071h,034h,0fch,002h,076h,084h,0adh
	defb 0aeh,083h,08bh,03dh,036h,047h,04ch,02ah,0e0h,0e0h,02eh,04eh,053h,0e4h,0e4h,0e4h
	defb 0fch,07fh,033h,027h,060h,03eh,039h,026h,0e6h,084h,0a9h,03eh,0f8h,03ah,08eh,082h
	defb 053h,03ah,02ch,026h,0e6h,0feh,02eh,02eh,03dh,02eh,061h,047h,034h,035h,03dh,04ah
	defb 027h,03ah,0e6h,0feh,05dh,053h,0e4h,0e4h,0e4h,084h,0a9h,03ah,03eh,0f8h,03ah,08eh
	defb 082h,053h,09ah,091h,0a5h,082h,05dh,0e6h,0fdh,084h,0a9h,034h,035h,03dh,04ah,027h
	defb 039h,0f8h,03ah,08eh,082h,048h,03eh,081h,0cfh,0c3h,0adh,0f8h,02bh,0f8h,00bh,060h
	defb 03eh,0feh,0f8h,038h,02bh,037h,03eh,026h,02dh,039h,026h,0e6h,084h,0a9h,034h,035h
	defb 0e5h,0f8h,03ah,08eh,082h,048h,03ah,03eh,0f8h,03ah,0feh,0f8h,02fh,053h,09ah,091h
	defb 0a5h,082h,039h,052h,05dh,0e6h,0fdh,00ch,019h,01dh,01dh,03eh,084h,0a9h,034h,035h
	defb 03ah,034h,034h,02ah,027h,0f8h,02fh,051h,025h,034h,028h,037h,02ch,0feh,04eh,04dh
	defb 0e6h,047h,071h,037h,0f8h,038h,043h,04eh,034h,093h,082h,08eh,082h,09dh,0adh,098h
	defb 082h,051h,057h,043h,0feh,02ah,031h,02eh,038h,03eh,060h,02bh,039h,026h,0e6h,0fdh
	defb 0e4h,0e4h,0e4h,084h,0a9h,03eh,0f8h,03ah,0f8h,02fh,060h,0f8h,038h,043h,04eh,037h
	defb 0e4h,0e4h,0f8h,03ah,0f8h,02fh,060h,0f8h,024h,03bh,0e6h,0feh,01dh,018h,00bh,015h
	defb 00fh,0e4h,0e4h,0e4h,084h,0a9h,034h,035h,03eh,034h,034h,02ah,027h,030h,02ah,0e4h
	defb 0e4h,0feh,034h,034h,02ah,027h,030h,02ah,039h,026h,0e6h,0f8h,052h,051h,0e4h,0e4h
	defb 043h,030h,037h,0e5h,0f8h,051h,051h,030h,025h,0feh,050h,032h,03ah,031h,04dh,02eh
	defb 038h,039h,052h,05ch,0e4h,0e4h,0e4h,060h,02bh,048h,030h,03ch,06fh,0fch,003h,076h
	defb 085h,098h,0b4h,0d2h,03dh,02eh,038h,02ah,0e4h,0e4h,0e4h,0fch,07fh,084h,0a9h,03ah
	defb 03eh,0b8h,081h,081h,0adh,0b0h,0e4h,081h,0adh,0e4h,080h,087h,08bh,0d2h,0adh,053h
	defb 03ah,0f8h,01bh,0feh,026h,05dh,0fch,076h,010h,019h,022h,0e5h,0f8h,07fh,0f8h,031h
	defb 030h,04fh,0e6h,084h,0a9h,03eh,02dh,071h,030h,037h,029h,0f8h,03eh,03dh,04ah,027h
	defb 0feh,03ah,03eh,039h,04bh,052h,0fch,003h,07fh,033h,03dh,02eh,038h,062h,0e4h,0e4h
	defb 0e4h,025h,03dh,0f8h,035h,041h,044h,048h,056h,03ah,047h,071h,037h,026h,02ch,0feh
	defb 0e4h,0e4h,0e4h,027h,043h,02ch,048h,04eh,04ah,0e5h,01dh,018h,00bh,015h,00fh,0e6h
	defb 0feh,0e4h,0e4h,0e4h,09bh,0c8h,0adh,03dh,086h,08fh,081h,051h,027h,04bh,054h,04dh
	defb 039h,04ah,0fch,002h,076h,09bh,0c8h,0adh,03dh,086h,08fh,081h,0e1h,0e0h,0e4h,0e4h
	defb 033h,027h,02ah,0e0h,0feh,010h,019h,022h,05dh,071h,034h,03dh,02ah,0e4h,0e4h,025h
	defb 03dh,0a0h,08dh,0adh,03eh,0fch,07fh,084h,0a9h,03dh,050h,053h,043h,043h,03dh,0b8h
	defb 081h,08bh,0d2h,082h,02fh,0e4h,0e4h,0e4h,0feh,02fh,02bh,03ah,026h,02ch,05bh,0e6h
	defb 01dh,018h,00bh,015h,00fh,0fch,076h,03fh,038h,04ch,059h,072h,039h,026h,05bh,0e5h
	defb 09bh,0a6h,0adh,087h,0e6h,0feh,045h,02eh,027h,060h,094h,08fh,0ebh,08bh,0d0h,053h
	defb 043h,071h,037h,026h,04dh,0fch,003h,07fh,0e4h,0e4h,0e4h,094h,08fh,0ebh,08bh,0d0h
	defb 0e4h,0e4h,0e4h,0fch,003h,07fh,0e4h,0e4h,0e4h,025h,04ch,053h,038h,027h,0e4h,0e4h
	defb 0e4h,01dh,018h,00bh,015h,00fh,0fbh
; 9C93h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9c93:
	defb 002h,07fh,01dh,018h,00bh,015h,00fh,0e0h,0feh,085h,0ebh,093h,0a7h,0cfh,0b4h,03eh
	defb 047h,04bh,071h,037h,026h,02ch,05ch,0e5h,0feh,0e4h,0e4h,0e4h,048h,02dh,0f8h,024h
	defb 03bh,053h,026h,026h,0e0h,0ffh
; 9CB9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9cb9:
	defb 076h,030h,0e5h,030h,043h,071h,034h,0e0h,0e0h,0feh,0e4h,0e4h,0e4h,08fh,09eh,053h
	defb 02bh,04eh,034h,071h,0e0h,0ffh
; 9CCFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9ccf:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e1h,0e0h,0ffh
; 9CD9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9cd9:
	defb 002h,078h,09ch,0a7h,05dh,050h,071h,0e4h,0e4h,034h,031h,02ah,071h,034h,03dh,04ah
	defb 0e0h,0ffh
; 9CEBh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9ceb:
	defb 003h,076h,087h,0a7h,08ch,09eh,08ch,03ah,0f8h,069h,03ah,0f8h,01bh,027h,02ah,039h
	defb 0e1h,0ffh
; 9CFDh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9cfd:
	defb 003h,078h,043h,05dh,0a4h,082h,08bh,0d2h,087h,03ah,03eh,0f8h,069h,03ah,0f8h,01bh
	defb 027h,050h,0e6h,0feh,01dh,018h,00bh,015h,00fh,0ffh
; 9D17h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9d17:
	defb 003h,076h,026h,02eh,027h,02ah,0e4h,0e4h,0e4h,0feh,086h,0a7h,08ch,093h,03eh,03ah
	defb 056h,039h,026h,02fh,0ffh
; 9D2Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9d2c:
	defb 077h,057h,02ch,04fh,027h,05dh,071h,034h,039h,0e5h,01dh,018h,00bh,015h,00fh,0e4h
	defb 0e4h,0e4h,0feh,061h,027h,05dh,0e1h,0feh,047h,027h,026h,035h,061h,0e4h,0e4h,0bfh
	defb 08fh,081h,041h,047h,061h,04bh,039h,026h,02ah,0e1h,0ffh
; 9D57h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9d57:
	defb 003h,076h,0e4h,0e4h,0e4h,080h,087h,0a0h,03eh,03eh,04eh,034h,0e6h,084h,0a9h,03eh
	defb 0b4h,0a4h,082h,05dh,0ffh
; 9D6Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9d6c:
	defb 077h,033h,027h,02ah,0e4h,0e4h,0e4h,0b3h,0adh,097h,0adh,05dh,0e6h,0feh,038h,02eh
	defb 04fh,060h,025h,03dh,085h,0ebh,093h,0a7h,0cfh,0b4h,05dh,053h,0e4h,0e4h,0e4h,0f8h
	defb 072h,0f8h,075h,03ah,09eh,0feh,0a8h,09bh,0f8h,054h,0f8h,023h,03dh,03dh,02eh,030h
	defb 034h,047h,03dh,039h,03dh,02ah,0e1h,0e1h,0ffh
; 9DA5h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9da5:
	defb 078h,085h,0ebh,093h,0a7h,0cfh,0b4h,051h,025h,02dh,037h,044h,034h,04bh,0e1h,0ffh
; 9DB5h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9db5:
	defb 076h,033h,03dh,09ah,091h,0a5h,082h,03eh,039h,026h,0e6h,084h,0a9h,053h,047h,035h
	defb 02ah,028h,071h,034h,03dh,03eh,0feh,043h,035h,053h,026h,039h,02ch,09eh,0a8h,09bh
	defb 0f8h,054h,0f8h,023h,03dh,03dh,02eh,030h,034h,085h,0ebh,093h,0a7h,0cfh,0feh,0b4h
	defb 05dh,0e6h,0feh,033h,03dh,043h,043h,017h,01dh,022h,03ah,02fh,030h,02eh,052h,060h
	defb 044h,04fh,0ffh
; 9DF8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9df8:
	defb 077h,050h,02ah,071h,034h,0e4h,0e4h,0e4h,04ah,030h,071h,0ffh
; 9E04h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9e04:
	defb 003h,078h,0e4h,0e4h,0e4h,039h,03ah,0e1h,0e4h,0e4h,0e4h,039h,03ah,047h,02ah,050h
	defb 04bh,039h,026h,050h,0ffh
; 9E19h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9e19:
	defb 077h,02eh,0e5h,02eh,04eh,03eh,0e4h,0e4h,0e4h,0feh,033h,027h,02ah,0e5h,01dh,018h
	defb 00bh,015h,00fh,03dh,0f8h,019h,027h,0f8h,07dh,04ch,05dh,071h,0e0h,0feh,02eh,04eh
	defb 03eh,043h,054h,04eh,047h,039h,02ch,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03dh,03dh
	defb 02eh,030h,034h,085h,0ebh,0feh,093h,0a7h,0cfh,0b4h,0ffh
; 9E54h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9e54:
	defb 078h,039h,052h,03dh,0f8h,026h,0e1h,0e4h,0e4h,050h,034h,030h,03ah,03eh,039h,03ah
	defb 047h,0f8h,018h,028h,039h,026h,050h,0ffh
; 9E6Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9e6c:
	defb 076h,042h,04bh,071h,0e5h,04ah,02ch,0f8h,018h,04dh,052h,05dh,0e4h,0e4h,0e4h,09eh
	defb 0a8h,09bh,0f8h,054h,0f8h,023h,03dh,08ah,081h,0feh,0adh,053h,030h,04dh,02fh,04eh
	defb 037h,026h,04dh,0e4h,0e4h,0e4h,0feh,02eh,02eh,0e5h,015h,013h,019h,000h,017h,00bh
	defb 01ch,020h,03dh,09bh,0a8h,097h,0ebh,0a0h,053h,0ffh
; 9EA6h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9ea6:
	defb 078h,025h,071h,0e5h,042h,052h,038h,0e4h,0e4h,02fh,02ah,02fh,043h,03ah,039h,071h
	defb 037h,026h,04dh,03dh,03ch,0ffh
; 9EBCh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9ebc:
	defb 077h,02eh,04eh,060h,0f8h,035h,0f8h,00ch,03eh,0f8h,014h,050h,04eh,04dh,0e4h,0e4h
	defb 0e4h,0ffh
; 9ECEh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9ece:
	defb 003h,076h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03dh,02fh,026h,057h,03dh,0c3h,09bh
	defb 0cch,0ebh,09eh,0adh,08ch,0ffh
; 9EE4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9ee4:
	defb 078h,085h,0a9h,03eh,0f8h,031h,02ah,04bh,0b1h,0ebh,0a0h,051h,025h,026h,030h,037h
	defb 026h,034h,03dh,04ah,0e4h,0e4h,0e4h,0feh,02bh,071h,038h,0ffh
; 9F00h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9f00:
	defb 077h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03eh,0bdh,085h,056h,034h,0f8h,039h,0f8h
	defb 029h,0b1h,0ebh,0a0h,03ah,043h,02bh,02eh,0feh,043h,04eh,037h,0f8h,024h,052h,05dh
	defb 0ffh
; 9F21h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9f21:
	defb 078h,060h,047h,0e4h,0e4h,0e4h,085h,0a9h,03dh,03dh,02eh,030h,034h,0b1h,0ebh,0a0h
	defb 03eh,044h,052h,039h,051h,0f8h,014h,0feh,071h,034h,050h,0e6h,03ch,0e5h,01dh,018h
	defb 00bh,015h,00fh,0e1h,0ffh
; 9F46h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9f46:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e1h,0e4h,0e4h,0e4h,061h,02eh,026h,071h,034h
	defb 03dh,0e1h,0feh,03ch,06fh,0e5h,01dh,018h,00bh,015h,00fh,053h,026h,039h,026h,050h
	defb 0e0h,0ffh
; 9F68h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9f68:
	defb 077h,0e4h,0e4h,0e4h,01dh,018h,00bh,015h,00fh,0e1h,0e4h,0e4h,0e4h,03ah,056h,04bh
	defb 04eh,034h,02ah,0e1h,0ffh
; 9F7Dh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9f7d:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e0h,01dh,018h,00bh,015h,00fh,0e0h,0feh,0e4h
	defb 0e4h,0e4h,0a4h,082h,08bh,0d2h,087h,03dh,0a3h,087h,08eh,087h,051h,030h,037h,034h
	defb 03dh,03ah,03fh,061h,0feh,026h,050h,0e4h,0e4h,0e4h,0e4h,0ffh
; 9FA9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9fa9:
	defb 002h,076h,099h,08bh,05dh,071h,0e0h,0e0h,0fbh
; 9FB2h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9fb2:
	defb 002h,07ch,0ebh,0f8h,052h,05ah,036h,030h,02ah,050h,034h,04eh,039h,026h,050h,0fbh
; 9FC2h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9fc2:
	defb 002h,07eh,050h,030h,02ah,04bh,026h,02eh,027h,0e6h,084h,081h,08ah,086h,044h,059h
	defb 02ah,026h,0feh,047h,03dh,0e5h,061h,027h,039h,071h,037h,047h,0b8h,0a9h,047h,02ah
	defb 039h,030h,043h,0feh,052h,050h,026h,0fbh
; 9FEAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9fea:
	defb 002h,07eh,0f8h,044h,0b4h,0d2h,082h,0bfh,059h,072h,0e0h,050h,034h,071h,037h,02eh
	defb 026h,0fbh
; 9FFCh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_9ffc:
	defb 002h,07ch,059h,072h,0e5h,0f8h,025h,03eh,050h,034h,030h,03ch,0e4h,0e4h,0e4h,0feh
	defb 029h,02fh,02bh,03ah,0e5h,01dh,018h,00bh,015h,00fh,0fbh
; A017h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a017:
	defb 002h,07ch,0f8h,044h,0b4h,0d2h,082h,0bfh,044h,034h,026h,04ah,0e6h,01dh,018h,00bh
	defb 015h,00fh,0e5h,0feh,03eh,048h,02ch,050h,034h,071h,037h,02bh,037h,0e0h,0fbh
; A036h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a036:
	defb 002h,076h,094h,08fh,0ebh,08bh,0d0h,071h,0e0h,0e0h,0fbh
; A041h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a041:
	defb 003h,076h,0e4h,0e4h,0e4h,094h,0e5h,094h,08fh,0ebh,08bh,0d0h,0fbh
; A04Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a04e:
	defb 003h,07ch,0e4h,0e4h,0e4h,025h,0e5h,050h,034h,030h,0fbh
; A059h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a059:
	defb 003h,07ch,050h,034h,030h,0e5h,048h,071h,067h,04ch,0e4h,0e4h,0e4h,0feh,0f8h,07eh
	defb 03dh,0f8h,02eh,030h,02ah,025h,04dh,02dh,039h,02ah,071h,034h,044h,034h,026h,0e6h
	defb 0fdh,031h,065h,04dh,02eh,038h,062h,02ah,04ch,060h,0e4h,0e4h,0e4h,0feh,0a7h,0d2h
	defb 082h,080h,08bh,060h,0e5h,035h,072h,052h,038h,0a7h,0d2h,082h,080h,08bh,060h,0b4h
	defb 0a1h,0adh,051h,0feh,040h,044h,030h,046h,037h,025h,04dh,02ch,02eh,038h,051h,030h
	defb 039h,02ah,071h,034h,050h,0e4h,0e4h,0e4h,0feh,0fbh
; A0B3h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a0b3:
	defb 003h,076h,0f8h,04ah,0f8h,036h,03dh,0f8h,07eh,03eh,038h,02dh,03eh,059h,046h,037h
	defb 026h,04dh,052h,05dh,0e6h,0feh,094h,08fh,0ebh,08bh,0d0h,0e1h,0feh,02eh,052h,061h
	defb 02eh,033h,0b4h,0a1h,0adh,03dh,0f8h,02eh,051h,030h,071h,02ah,04ch,038h,0e4h,0e4h
	defb 0feh,0f8h,027h,0f8h,010h,03dh,0f8h,052h,0f8h,038h,03dh,0f8h,02eh,051h,040h,044h
	defb 030h,046h,037h,0f8h,063h,050h,027h,0f8h,028h,05dh,0e6h,0fdh,094h,08fh,0ebh,08bh
	defb 0d0h,0e1h,0feh,043h,05dh,05dh,0e5h,043h,05dh,05dh,0e4h,0e4h,0e4h,0fbh
; A111h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a111:
	defb 003h,07ch,047h,027h,026h,026h,03dh,04ah,0e4h,0e4h,0e4h,050h,034h,030h,0e5h,039h
	defb 052h,0f8h,052h,047h,03dh,0f8h,024h,051h,0f8h,018h,0feh,037h,02bh,037h,026h,04dh
	defb 050h,0e6h,0feh,0f8h,027h,0f8h,010h,053h,061h,052h,039h,0b4h,0d2h,082h,08fh,081h
	defb 02ah,0e4h,0e4h,0e4h,050h,02ah,04dh,0e6h,0fdh,0e4h,0e4h,0e4h,0b3h,0adh,097h,0adh
	defb 05dh,050h,0e6h,0feh,043h,034h,026h,026h,0f8h,052h,03ah,046h,055h,04ch,025h,028h
	defb 034h,03dh,03ah,0fbh
; A165h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a165:
	defb 003h,076h,086h,09fh,03dh,08ch,088h,0ebh,093h,051h,047h,027h,026h,035h,061h,0e5h
	defb 0f8h,018h,034h,02ah,071h,034h,0fbh
; A17Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a17c:
	defb 003h,07ch,025h,0e5h,025h,04ch,053h,038h,027h,0e4h,0e4h,0e4h,0feh,02eh,04eh,0e4h
	defb 0e4h,0bch,080h,051h,025h,02dh,04dh,085h,0ebh,0bch,007h,04ah,0e6h,033h,04eh,02ah
	defb 04bh,0feh,0e4h,0e4h,0e4h,0bfh,0aah,0ebh,090h,0e5h,036h,02ah,026h,0f8h,060h,03eh
	defb 0e4h,0e4h,0e4h,0fbh
; A1B0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a1b0:
	defb 002h,076h,036h,02ah,026h,0f8h,060h,03eh,0e1h,0fbh
; A1BAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a1ba:
	defb 003h,07ch,0e4h,0e4h,0e4h,025h,0e5h,047h,027h,05dh,046h,0fbh
; A1C6h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a1c6:
	defb 003h,07ch,0e4h,0e4h,0e4h,09bh,0a6h,0adh,087h,0e4h,0e4h,0e4h,0ffh
; A1D3h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a1d3:
	defb 002h,07eh,01dh,018h,00bh,015h,00fh,0e0h,0e0h,0fbh
; A1DDh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a1dd:
	defb 003h,076h,0e4h,0e4h,0e4h,0e4h,0a1h,08fh,0a8h,0e4h,0e4h,0afh,080h,0e1h,0fbh
; A1ECh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a1ec:
	defb 002h,07fh,01dh,018h,00bh,015h,00fh,071h,0e0h,0e0h,084h,0a9h,05dh,0e6h,0feh,0e4h
	defb 0e4h,0e4h,0e4h,011h,01ch,00fh,023h,000h,010h,019h,022h,05dh,0e0h,0fbh
; A20Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a20a:
	defb 003h,076h,011h,01ch,00fh,023h,0e4h,0e4h,000h,010h,019h,022h,0e4h,0e4h,0e4h,0e4h
	defb 0fbh
; A21Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a21b:
	defb 07fh,02bh,02fh,043h,03ah,02eh,03dh,099h,08bh,03eh,050h,034h,04bh,032h,052h,0e0h
	defb 0e0h,0feh,0c6h,093h,0aah,0beh,0cfh,090h,03eh,0f8h,07bh,04eh,037h,026h,02ch,0e6h
	defb 0fdh,061h,027h,05dh,0e5h,01dh,018h,00bh,015h,00fh,0e1h,0a0h,085h,08bh,03dh,04ah
	defb 030h,044h,05dh,0e6h,0feh,02eh,02eh,03eh,0f8h,018h,03dh,053h,030h,037h,048h,071h
	defb 037h,047h,026h,026h,0e6h,0feh,02fh,071h,02fh,038h,02eh,02eh,02ah,04bh,0f8h,076h
	defb 035h,02fh,04eh,071h,0e0h,0feh,026h,026h,02ah,0e4h,0e4h,026h,043h,031h,055h,03ah
	defb 0e4h,0e4h,02ch,03ah,041h,02ah,028h,04eh,0e0h,0fdh,050h,02ah,071h,034h,039h,0e4h
	defb 0e4h,0e4h,099h,099h,099h,0c8h,0e4h,0e4h,0e4h,0fbh
; A295h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a295:
	defb 003h,076h,010h,019h,022h,0e0h,0e4h,0e4h,0e4h,0e4h,084h,0a9h,03eh,025h,02bh,04bh
	defb 046h,052h,05ch,071h,0e0h,0fbh
; A2ABh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a2ab:
	defb 002h,07eh,029h,0ebh,026h,0e0h,01dh,018h,00bh,015h,00fh,0feh,0e4h,0e4h,0e4h,047h
	defb 027h,05dh,046h,059h,072h,0e0h,0feh,031h,02eh,030h,048h,031h,043h,032h,037h,02ch
	defb 04eh,0fbh
; A2CDh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a2cd:
	defb 003h,07ch,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h,0e1h,0fbh
; A2D9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a2d9:
	defb 003h,076h,050h,02ah,071h,034h,0e4h,0e4h,0e4h,0feh,031h,02eh,030h,086h,0d1h,082h
	defb 088h,081h,030h,04ah,027h,02ah,0fbh
; A2F0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a2f0:
	defb 002h,07eh,050h,030h,03eh,0e4h,0e4h,0e4h,0feh,035h,074h,071h,038h,0f8h,06fh,051h
	defb 0f8h,041h,030h,037h,02ch,04dh,0fbh
; A307h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a307:
	defb 003h,07ch,0e4h,0e4h,0e4h,029h,02ah,030h,026h,050h,03ch,0fbh
; A313h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a313:
	defb 002h,076h,08bh,085h,08fh,039h,026h,0e5h,0feh,0c6h,093h,0aah,0c2h,0c9h,0cfh,090h
	defb 03eh,025h,025h,0f8h,018h,028h,037h,047h,0f8h,053h,05dh,0fbh
; A32Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a32f:
	defb 002h,07ch,035h,053h,027h,050h,04ah,0e6h,050h,034h,030h,034h,035h,0e4h,0e4h,0e4h
	defb 0feh,0f8h,035h,0f8h,00ch,0f8h,048h,039h,092h,0adh,08ah,081h,0f8h,00fh,0f8h,01ah
	defb 0e5h,047h,038h,084h,0a7h,0adh,0c4h,0cfh,087h,08dh,0feh,0adh,08bh,0d1h,0e5h,047h
	defb 038h,093h,087h,08bh,0d1h,0bfh,08fh,081h,08fh,081h,081h,0adh,053h,02eh,052h,0feh
	defb 039h,0f8h,007h,0f8h,034h,0f8h,04bh,060h,0e4h,0e4h,0e4h,0fbh
; A37Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a37b:
	defb 003h,076h,0e4h,0e4h,0e4h,082h,0adh,0a1h,081h,02fh,0fbh
; A386h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a386:
	defb 002h,07ch,082h,0adh,0a1h,081h,0e1h,033h,027h,03ch,0e5h,033h,027h,02ah,047h,030h
	defb 04eh,039h,026h,050h,0e4h,0e4h,0e4h,0feh,050h,034h,030h,03ch,0e5h,089h,0bch,0a2h
	defb 03dh,02eh,04fh,0e4h,0e4h,0feh,04ah,02ch,02bh,02ah,02fh,04eh,034h,03dh,0e6h,0fdh
	defb 050h,034h,030h,03dh,099h,099h,03ah,0e4h,0e4h,0e4h,05dh,026h,003h,0f8h,025h,0f8h
	defb 035h,0f8h,00ch,0f8h,044h,0f8h,03ah,0f8h,046h,03dh,0c7h,0feh,0ebh,0a6h,0adh,0bch
	defb 0e5h,0abh,0a8h,08bh,0d0h,0abh,042h,027h,02bh,03dh,099h,094h,08bh,0e6h,0feh,050h
	defb 034h,030h,03dh,099h,099h,03eh,0f8h,045h,0f8h,007h,0f8h,034h,0f8h,04bh,051h,094h
	defb 0adh,095h,090h,047h,03eh,030h,071h,037h,0feh,094h,090h,08ch,03dh,037h,02ah,04bh
	defb 03ah,056h,03dh,063h,034h,03dh,0e6h,0fdh,0bch,0aah,043h,044h,04eh,03ah,039h,071h
	defb 037h,0e4h,0e4h,0f8h,032h,071h,087h,0aah,03ah,039h,071h,037h,0e4h,0e4h,0feh,085h
	defb 084h,047h,0f8h,018h,050h,02dh,053h,036h,02ah,039h,026h,02ch,04bh,026h,03ah,03ch
	defb 0e6h,0feh,0e4h,0e4h,0e4h,084h,0a3h,089h,03ch,0e6h,050h,034h,030h,047h,099h,099h
	defb 047h,0e4h,0e4h,0e4h,0feh,0f8h,03ah,033h,027h,03ah,038h,04ch,036h,02ah,04eh,037h
	defb 026h,04dh,03dh,04ah,0e6h,02bh,071h,038h,0fbh
; A45Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a45f:
	defb 002h,076h,0e4h,0e4h,0e4h,094h,08fh,0ebh,08bh,0d0h,0e6h,08ch,088h,0ebh,093h,051h
	defb 048h,046h,037h,061h,027h,030h,037h,0feh,01dh,01eh,00ch,039h,052h,02ah,03ah,0e1h
	defb 0feh,026h,02ch,04bh,0f8h,04ah,053h,050h,060h,047h,084h,0a7h,0adh,0c4h,0cfh,087h
	defb 08dh,0adh,08bh,0d1h,038h,047h,039h,0feh,04dh,038h,08fh,081h,0b0h,082h,053h,026h
	defb 026h,052h,059h,072h,039h,026h,03dh,02ah,0fbh
; A4A8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a4a8:
	defb 003h,07ch,0e4h,0e4h,0e4h,033h,027h,060h,047h,039h,026h,050h,0e6h,0feh,039h,052h
	defb 037h,026h,027h,02ah,0e4h,0e4h,0e4h,033h,027h,0e5h,0f8h,07eh,053h,0e4h,0e4h,0f8h
	defb 07eh,053h,0f8h,079h,034h,02ch,0feh,02ah,052h,059h,034h,02ah,04bh,0fbh
; A4D6h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a4d6:
	defb 003h,076h,0f8h,07eh,0e4h,0e4h,0e4h,0e1h,0fbh
; A4DFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a4df:
	defb 002h,07ch,01dh,018h,00bh,015h,00fh,0e5h,029h,02ch,02fh,052h,03eh,026h,04dh,03dh
	defb 0e1h,0fbh
; A4F1h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a4f1:
	defb 003h,076h,0e4h,0e4h,0e4h,026h,048h,0e5h,085h,0b7h,087h,03eh,026h,039h,026h,0e6h
	defb 086h,09fh,03eh,0e1h,0fbh
; A506h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a506:
	defb 003h,07ch,03fh,038h,04ch,04ah,0e4h,0e4h,0e4h,065h,036h,03ah,0bch,087h,08bh,0adh
	defb 08bh,0d1h,0afh,08bh,0d0h,0feh,060h,047h,039h,026h,050h,0e6h,090h,0d0h,0adh,08ch
	defb 053h,039h,02ah,071h,034h,03dh,02ah,030h,04bh,0fbh
; A530h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a530:
	defb 002h,076h,0f8h,07ah,0f8h,052h,03eh,0e1h,0fbh
; A539h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a539:
	defb 002h,07ch,0e4h,0e4h,0e4h,026h,035h,061h,05dh,02dh,0e5h,0feh,026h,035h,061h,05dh
	defb 02dh,088h,0cfh,089h,0adh,051h,02ah,052h,053h,028h,034h,02eh,038h,053h,025h,071h
	defb 034h,0feh,0e6h,050h,034h,030h,053h,043h,05dh,0f8h,07eh,03dh,0f8h,02eh,051h,03eh
	defb 030h,071h,037h,026h,034h,02eh,04fh,0e6h,0fdh,0f8h,01ch,060h,047h,02ch,04dh,030h
	defb 02ch,039h,04dh,04ah,027h,039h,0f8h,044h,0f8h,07ah,025h,026h,05dh,071h,034h,0e4h
	defb 0e4h,0feh,09bh,0a6h,0adh,087h,0e4h,099h,0adh,08fh,0ebh,071h,037h,026h,027h,0f8h
	defb 036h,053h,050h,03dh,0f8h,04fh,0e6h,0feh,099h,0adh,08ah,0a0h,060h,08bh,0adh,08bh
	defb 060h,0e4h,0e4h,0e4h,081h,0adh,092h,0a7h,060h,0e6h,0feh,060h,047h,026h,036h,047h
	defb 039h,03ah,02ah,03ah,029h,063h,028h,037h,026h,034h,0e6h,0fdh,050h,034h,030h,0e5h
	defb 085h,0b7h,087h,047h,08ch,088h,0ebh,093h,047h,039h,03ah,047h,02ah,047h,031h,037h
	defb 037h,0feh,0e4h,0e4h,0e4h,061h,02eh,043h,060h,047h,029h,026h,02ah,02dh,037h,026h
	defb 02bh,034h,02ah,071h,034h,0fbh
; A5EFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a5ef:
	defb 002h,076h,0c1h,082h,0a1h,081h,051h,0e1h,0fbh
; A5F8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a5f8:
	defb 002h,07ch,033h,027h,0e4h,0e4h,0e4h,060h,047h,05dh,046h,05dh,071h,034h,0e6h,0feh
	defb 0f8h,036h,053h,050h,03eh,050h,034h,030h,03dh,027h,02dh,0f8h,049h,04eh,051h,08ah
	defb 081h,0b2h,03ah,039h,071h,037h,0feh,086h,0d2h,09ah,030h,034h,03dh,0e6h,0feh,04ah
	defb 02ch,050h,02ah,04bh,039h,026h,02dh,061h,0e5h,0f8h,039h,0f8h,029h,0f8h,048h,039h
	defb 0a7h,0a4h,082h,060h,0e4h,0e4h,0fbh
; A63Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a63f:
	defb 002h,076h,0a9h,08dh,0c5h,08bh,0d2h,0adh,0e4h,089h,09fh,0d1h,095h,092h,0c9h,0ebh
	defb 053h,038h,038h,03dh,071h,037h,026h,0feh,039h,02ah,071h,034h,052h,05dh,0e6h,04ah
	defb 02ch,025h,04dh,02eh,038h,05dh,0fbh
; A666h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a666:
	defb 002h,07ch,033h,04eh,0f8h,003h,0f8h,070h,0e5h,050h,034h,030h,048h,085h,0b7h,087h
	defb 03eh,03fh,061h,026h,08dh,081h,085h,091h,051h,0feh,0e4h,0e4h,0e4h,050h,034h,030h
	defb 034h,035h,03eh,08dh,0adh,08bh,0d1h,088h,0adh,051h,027h,062h,050h,04eh,0e5h,0feh
	defb 0a7h,09bh,0d1h,0ebh,0b5h,095h,087h,03ah,02fh,04eh,0e4h,0e4h,0e4h,0feh,01dh,01eh
	defb 00ch,03ah,0f8h,049h,04dh,030h,02ah,039h,02ah,071h,034h,03dh,04ah,0e6h,0fdh,060h
	defb 047h,0e5h,089h,082h,085h,081h,03eh,030h,037h,039h,026h,050h,0e6h,0feh,0f8h,003h
	defb 0f8h,03eh,03dh,0f8h,07eh,03dh,0f8h,02eh,030h,02ah,030h,04bh,039h,02ah,071h,034h
	defb 050h,034h,030h,038h,035h,053h,071h,0feh,037h,0f8h,01ch,060h,03eh,026h,04fh,052h
	defb 039h,0f8h,026h,051h,030h,071h,034h,050h,0e6h,0feh,0e4h,0e4h,0e4h,0f8h,052h,047h
	defb 02eh,04fh,030h,034h,0fbh
; A6FBh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a6fb:
	defb 002h,076h,085h,0a9h,03ah,03eh,0e4h,0e4h,0e4h,033h,04eh,0f8h,003h,0f8h,070h,0e1h
	defb 0fbh
; A70Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a70c:
	defb 002h,07ch,0f8h,00bh,071h,037h,039h,026h,050h,0e6h,0e4h,0e4h,0e4h,050h,034h,030h
	defb 034h,035h,03dh,0f8h,046h,03dh,0c0h,0a8h,0a7h,0feh,0adh,03dh,085h,065h,03eh,026h
	defb 036h,043h,060h,047h,03dh,02eh,071h,037h,026h,034h,03dh,03ch,0e6h,0fbh
; A73Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a73a:
	defb 002h,07eh,029h,0ebh,026h,0e0h,0e0h,029h,043h,034h,032h,0fbh
; A746h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a746:
	defb 003h,076h,0e4h,0e4h,0e4h,039h,053h,026h,093h,081h,0a9h,05dh,0fbh
; A753h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a753:
	defb 002h,07ch,0e4h,0e4h,0e4h,026h,02bh,043h,030h,074h,027h,0e6h,01dh,018h,00bh,015h
	defb 00fh,0fbh
; A765h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a765:
	defb 002h,07eh,029h,027h,0e0h,0e4h,0e4h,0e4h,094h,08fh,0ebh,08bh,0d0h,0e5h,0feh,01dh
	defb 018h,00bh,015h,00fh,0e0h,0fbh
; A77Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a77b:
	defb 003h,07ch,04ah,02ch,0b2h,0bfh,0b4h,060h,0e4h,0e4h,0e4h,0fbh
; A787h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a787:
	defb 002h,076h,0e4h,0e4h,0e4h,031h,02eh,030h,048h,032h,034h,039h,0feh,0e4h,0e4h,0e4h
	defb 0c6h,093h,0aah,0c2h,0c9h,0cfh,090h,0fbh
; A79Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a79f:
	defb 002h,07eh,02bh,044h,03eh,02ah,050h,04bh,052h,039h,0e5h,01dh,018h,00bh,015h,00fh
	defb 0fbh
; A7B0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a7b0:
	defb 002h,07ch,01dh,018h,00bh,015h,00fh,0e5h,026h,033h,054h,043h,030h,074h,027h,0e0h
	defb 0feh,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03dh,038h,02eh,04fh,041h,0fbh
; A7CEh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a7ce:
	defb 002h,07eh,039h,03ah,071h,0e5h,09eh,0a8h,09bh,03eh,0bfh,0b4h,02ah,0e6h,0fdh,050h
	defb 030h,047h,02eh,02eh,02ah,04bh,039h,052h,038h,02ah,0b8h,0cfh,08bh,0d1h,091h,0feh
	defb 030h,04ah,027h,038h,030h,034h,052h,059h,072h,053h,02eh,03dh,083h,0a9h,0c0h,0ebh
	defb 0feh,08fh,0ebh,03eh,0f8h,04eh,053h,050h,02ah,04bh,03fh,04bh,02ah,052h,03dh,059h
	defb 072h,0fbh
; A810h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a810:
	defb 002h,076h,094h,08fh,0ebh,08bh,0d0h,0e5h,004h,0f8h,052h,060h,026h,035h,04eh,036h
	defb 03ah,039h,071h,0feh,037h,031h,031h,047h,027h,0e0h,0fbh
; A82Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a82b:
	defb 002h,07eh,043h,071h,037h,02ch,04eh,0e0h,01dh,018h,00bh,015h,00fh,0e5h,0feh,025h
	defb 052h,034h,03ah,050h,034h,031h,047h,052h,053h,025h,04dh,0fbh
; A847h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a847:
	defb 002h,07eh,09fh,099h,0a7h,02ah,04bh,02ch,031h,03ch,037h,029h,026h,034h,052h,059h
	defb 072h,0feh,0e4h,0e4h,0e4h,085h,0ebh,0bch,006h,0fbh
; A861h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a861:
	defb 002h,07ch,025h,039h,034h,03dh,025h,038h,03ah,036h,026h,037h,026h,02ch,050h,0e5h
	defb 0feh,01dh,018h,00bh,015h,00fh,0fbh
; A878h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a878:
	defb 003h,076h,094h,08fh,0ebh,08bh,0d0h,0e1h,0fbh
; A881h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a881:
	defb 002h,07ch,0e4h,0e4h,0e4h,033h,027h,04ah,0e5h,0f8h,021h,0e4h,0e4h,0e4h,0feh,01dh
	defb 01eh,00ch,086h,0d2h,087h,081h,0adh,03dh,094h,08fh,0ebh,08bh,0d0h,0e4h,09eh,0a8h
	defb 089h,0c2h,0c8h,0fbh
; A8A5h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a8a5:
	defb 002h,07ch,01dh,019h,016h,013h,00eh,000h,01dh,018h,00bh,015h,00fh,03ch,0e4h,0e4h
	defb 0e4h,0feh,029h,034h,053h,026h,029h,027h,047h,03dh,03eh,0f8h,059h,059h,0e6h,086h
	defb 0d2h,082h,0a7h,0d2h,087h,030h,037h,0feh,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,051h
	defb 034h,031h,02dh,043h,030h,074h,027h,0fbh
; A8DDh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a8dd:
	defb 003h,076h,0e4h,0e4h,0e4h,061h,02eh,02ah,060h,025h,071h,034h,02eh,038h,053h,025h
	defb 04dh,0e1h,0fbh
; A8F0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a8f0:
	defb 002h,07ch,033h,04eh,071h,0e1h,0f8h,036h,053h,050h,03dh,0f8h,04fh,034h,035h,03dh
	defb 0b8h,081h,09ah,0d2h,082h,0f8h,048h,039h,0feh,02ch,061h,02bh,0a2h,0adh,087h,060h
	defb 030h,074h,0fbh
; A913h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a913:
	defb 002h,076h,033h,027h,05dh,071h,0e0h,0e4h,0e4h,0e4h,029h,047h,026h,05dh,030h,034h
	defb 05ch,0e6h,0feh,094h,08fh,0ebh,08bh,0d0h,0e4h,09eh,0a8h,089h,0c2h,0c8h,0e5h,0f8h
	defb 07eh,03dh,0a5h,082h,08dh,081h,0e4h,0e4h,0e4h,0feh,085h,0a8h,0aeh,0a7h,0ebh,0e4h
	defb 084h,0a7h,0adh,0c4h,0cfh,087h,03dh,0b2h,0ebh,0a8h,0bch,0a1h,0b8h,0a7h,08ch,0feh
	defb 093h,0fbh
; A955h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a955:
	defb 002h,07ch,0e4h,0e4h,0e4h,0f8h,052h,035h,053h,026h,05dh,050h,0fbh
; A962h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a962:
	defb 003h,076h,033h,052h,039h,03eh,05ah,03eh,039h,026h,0e6h,034h,030h,02ah,03ah,0e4h
	defb 0e4h,0e4h,0fbh
; A975h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a975:
	defb 002h,07ch,033h,052h,039h,02eh,038h,04ah,04ch,0e5h,09eh,0a8h,09bh,0f8h,054h,0f8h
	defb 023h,03eh,0e1h,0fbh
; A989h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a989:
	defb 002h,076h,0a0h,08dh,0adh,086h,060h,089h,0adh,08fh,087h,093h,030h,034h,052h,05dh
	defb 053h,0e4h,0e4h,0e4h,0feh,089h,093h,0bdh,053h,0f8h,07dh,059h,039h,026h,0fbh
; A9A8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a9a8:
	defb 002h,07ch,0bfh,0b4h,039h,03dh,03ch,0e4h,0e4h,0e4h,04ah,02ah,071h,034h,0e6h,0feh
	defb 089h,0aeh,08fh,0a0h,08dh,0adh,086h,03dh,027h,046h,02eh,044h,08bh,0d1h,0b4h,0d1h
	defb 091h,051h,030h,037h,0feh,029h,026h,037h,04ah,02ah,071h,034h,050h,0e6h,0feh,01dh
	defb 018h,00bh,015h,00fh,0e5h,0a0h,08dh,0adh,086h,02ah,030h,037h,0e4h,0e4h,0e4h,0fbh
; A9E8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a9e8:
	defb 002h,076h,08bh,0d1h,082h,099h,08ch,082h,03eh,002h,005h,001h,0e4h,006h,002h,05dh
	defb 0fbh
; A9F9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_a9f9:
	defb 002h,07ch,01dh,018h,00bh,015h,00fh,0e5h,0f8h,01ch,03dh,038h,02eh,04fh,09eh,0a8h
	defb 09bh,03eh,0bfh,0b4h,04ah,0e6h,0feh,08fh,0abh,0ebh,0beh,0a8h,03dh,0f8h,062h,03ah
	defb 0f8h,044h,02bh,039h,087h,0a9h,0bdh,08ch,053h,025h,04dh,052h,05dh,02dh,0feh,061h
	defb 0e4h,0e4h,0e4h,033h,03dh,02fh,02bh,03dh,0f8h,02ch,0f8h,06eh,0f8h,02dh,03ah,026h
	defb 04dh,04bh,030h,026h,050h,0e6h,0fdh,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03eh,0c6h
	defb 093h,0aah,0c2h,0c9h,0cfh,090h,0f8h,054h,0f8h,023h,03dh,02eh,038h,051h,0feh,08bh
	defb 0adh,0c3h,081h,030h,037h,026h,034h,050h,0fbh
; AA62h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aa62:
	defb 002h,076h,0c6h,093h,0aah,0c2h,0c9h,0cfh,090h,03eh,0bfh,0b4h,05dh,0e6h,08bh,0adh
	defb 0c3h,081h,039h,026h,0e6h,0feh,02fh,02bh,03ah,09eh,0a8h,09bh,051h,0f8h,014h,0f8h
	defb 030h,031h,04dh,0e6h,0e4h,0e4h,0e4h,026h,026h,039h,0fbh
; AA8Dh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aa8d:
	defb 002h,07ch,087h,0a9h,0bdh,08ch,041h,039h,04bh,090h,085h,09fh,090h,053h,025h,04dh
	defb 050h,0e6h,0feh,02eh,03dh,0f8h,007h,03ah,040h,04dh,026h,0f8h,045h,0f8h,007h,0f8h
	defb 034h,0f8h,04bh,053h,025h,04dh,03dh,0e6h,0feh,033h,03dh,083h,0a9h,0c0h,0ebh,08fh
	defb 0ebh,060h,029h,04ch,04eh,04dh,050h,0e4h,0e4h,0e4h,0feh,026h,02bh,043h,030h,074h
	defb 027h,0fbh
; AACFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aacf:
	defb 002h,076h,09ah,0d1h,0ebh,0cfh,0e0h,02eh,052h,039h,038h,02eh,04fh,03ah,0e4h,0e4h
	defb 0e4h,0feh,083h,0a9h,0c0h,0ebh,08fh,0ebh,053h,0fbh
; AAE9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aae9:
	defb 003h,078h,0e4h,0e4h,0e4h,057h,046h,052h,0e6h,0feh,0f8h,044h,0b4h,0d2h,082h,0bfh
	defb 0e4h,0e4h,0e4h,050h,0e4h,034h,0e4h,030h,0fbh
; AB02h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ab02:
	defb 002h,076h,09dh,0ebh,0a7h,0ebh,0e0h,0e1h,0fbh
; AB0Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ab0b:
	defb 003h,078h,029h,061h,04fh,026h,034h,0e1h,0fbh
; AB14h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ab14:
	defb 003h,076h,09bh,082h,0ebh,0cfh,0e4h,0e4h,0e4h,0f8h,065h,063h,04fh,026h,030h,034h
	defb 0e6h,0feh,060h,0e5h,061h,027h,030h,034h,0e1h,0e4h,0e4h,0e4h,02eh,052h,039h,038h
	defb 02eh,04fh,043h,060h,0e1h,0fbh
; AB3Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ab3a:
	defb 078h,0a3h,087h,08eh,087h,030h,034h,060h,030h,074h,0e1h,0feh,0f8h,038h,02bh,037h
	defb 026h,034h,04bh,026h,036h,060h,047h,0f8h,00bh,028h,04dh,0fbh
; AB56h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ab56:
	defb 003h,076h,0e4h,0e4h,0e4h,033h,027h,02ah,0fbh
; AB5Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ab5f:
	defb 078h,025h,06ch,0ebh,0e4h,0e4h,0e4h,02eh,03dh,08dh,081h,09bh,087h,0e5h,0feh,0a0h
	defb 097h,03dh,0f8h,02dh,053h,02ch,04dh,030h,02ch,037h,0e4h,0e4h,0e4h,031h,071h,038h
	defb 030h,034h,050h,0fbh
; AB83h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ab83:
	defb 078h,02eh,04eh,0e5h,092h,086h,02ah,04bh,027h,062h,071h,034h,0b4h,0d1h,082h,04ah
	defb 0e6h,0feh,036h,02ah,071h,037h,0e4h,0e4h,0e4h,0fbh
; AB9Dh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ab9d:
	defb 076h,034h,030h,02ah,03ah,0e4h,0e4h,0e4h,0f8h,051h,03ah,03eh,036h,02ah,026h,03ah
	defb 02ch,026h,0b4h,0d1h,082h,05dh,0e6h,0feh,034h,031h,02ah,04dh,0fbh
; ABBAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_abba:
	defb 078h,0e4h,0e4h,0e4h,044h,052h,039h,0e5h,031h,052h,05dh,03dh,03ch,0e6h,01dh,018h
	defb 00bh,015h,00fh,0e1h,0fbh
; ABCFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_abcf:
	defb 076h,026h,048h,0e4h,0e4h,0e4h,0feh,043h,05dh,048h,04bh,039h,02dh,04eh,062h,026h
	defb 02dh,039h,026h,02eh,038h,053h,025h,04dh,0fbh
; ABE8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_abe8:
	defb 003h,078h,0e4h,0e4h,0e4h,043h,0e4h,02fh,0e4h,02ah,0fbh
; ABF3h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_abf3:
	defb 003h,076h,033h,027h,05dh,0e4h,0e4h,0e4h,09dh,0ebh,0a7h,0ebh,0e1h,0fbh
; AC01h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ac01:
	defb 002h,078h,01dh,018h,00bh,015h,00fh,0e1h,043h,02fh,02ah,0e4h,0e4h,0e4h,050h,034h
	defb 030h,051h,0e1h,0fbh
; AC15h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ac15:
	defb 003h,076h,0e4h,0e4h,0e4h,09bh,09bh,09bh,0feh,0e4h,0e4h,0e4h,045h,02ah,028h,03dh
	defb 087h,0a8h,09eh,051h,04ah,066h,027h,02ah,0e1h,0fbh
; AC2Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ac2f:
	defb 002h,078h,0e4h,0e4h,0e4h,039h,052h,05dh,06ch,0e4h,0e4h,0e4h,0b4h,0d2h,082h,0b8h
	defb 0adh,02bh,036h,026h,0fbh
; AC44h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ac44:
	defb 002h,076h,09dh,0ebh,0a7h,0ebh,0e5h,0f8h,014h,0f8h,030h,0f8h,045h,092h,0adh,043h
	defb 060h,0ebh,0f8h,013h,03ah,03eh,030h,04dh,0e6h,0feh,0e4h,0e4h,0e4h,036h,026h,037h
	defb 02eh,04eh,04dh,02ah,0e1h,0fbh
; AC6Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ac6a:
	defb 003h,078h,0e4h,0e4h,0e4h,033h,04eh,071h,0e5h,0c5h,0aah,0c7h,0ebh,0b5h,039h,03dh
	defb 0e1h,0fbh
; AC7Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ac7c:
	defb 076h,033h,03dh,0a5h,082h,08ch,05dh,038h,0f8h,044h,0b4h,0d2h,082h,0bfh,05dh,039h
	defb 0fbh
; AC8Dh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ac8d:
	defb 002h,078h,034h,031h,02ah,071h,034h,050h,0e5h,01dh,018h,00bh,015h,00fh,0fbh
; AC9Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ac9c:
	defb 003h,076h,0e4h,0e4h,0e4h,0e4h,0fbh
; ACA3h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aca3:
	defb 078h,061h,027h,030h,034h,03dh,0e1h,0fbh
; ACABh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_acab:
	defb 076h,026h,048h,0e5h,086h,09fh,053h,02eh,052h,039h,03ah,0beh,0b4h,0adh,05dh,038h
	defb 03eh,0e4h,0e4h,0e4h,0fbh
; ACC0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_acc0:
	defb 078h,043h,06ch,0e5h,081h,0a1h,0ebh,0b4h,053h,035h,053h,071h,037h,0e1h,0fbh
; ACCFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_accf:
	defb 003h,076h,047h,071h,038h,03eh,048h,02ch,0b2h,082h,0a7h,0d1h,082h,031h,04eh,062h
	defb 04ah,02ah,071h,034h,0fbh
; ACE4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ace4:
	defb 078h,01dh,018h,00bh,015h,00fh,0e5h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03dh,02eh
	defb 038h,05dh,02dh,061h,0e4h,0e4h,0e4h,0feh,0bfh,0b4h,04bh,030h,026h,050h,0fbh
; AD03h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ad03:
	defb 002h,076h,04bh,030h,026h,0e1h,0feh,08dh,0cfh,08bh,0d2h,087h,053h,038h,04eh,034h
	defb 071h,037h,0e4h,0e4h,0e4h,0fbh
; AD19h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ad19:
	defb 078h,025h,071h,034h,050h,02dh,059h,072h,039h,026h,03dh,04ah,0e6h,0feh,0e4h,0e4h
	defb 0e4h,085h,0a9h,061h,02eh,02ah,03ah,085h,0adh,086h,0adh,02fh,04eh,037h,04dh,052h
	defb 05dh,02dh,061h,0feh,0e4h,0e4h,0e4h,0bbh,0adh,08bh,0d2h,0bdh,093h,051h,038h,062h
	defb 030h,034h,04bh,030h,026h,03dh,0e6h,0feh,039h,03ah,02ah,037h,053h,02ah,04ch,053h
	defb 02ah,02ah,04eh,037h,026h,04dh,03eh,05ah,04ah,0fbh
; AD63h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ad63:
	defb 003h,076h,099h,093h,0e1h,0e4h,0e4h,0e4h,0f8h,01ch,061h,02eh,03ah,0e1h,0fbh
; AD72h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ad72:
	defb 078h,033h,04eh,053h,0f8h,018h,036h,02dh,034h,052h,05dh,02dh,061h,047h,027h,035h
	defb 074h,071h,038h,03dh,038h,02eh,04fh,0feh,060h,03ah,056h,04bh,04eh,035h,072h,071h
	defb 037h,0e4h,0e4h,0e4h,0feh,08fh,0abh,0ebh,0beh,0a8h,03dh,083h,0a9h,0c0h,0ebh,08fh
	defb 0ebh,02eh,027h,051h,03dh,066h,071h,037h,026h,071h,0feh,034h,050h,0fbh
; ADB0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_adb0:
	defb 002h,076h,084h,087h,0b4h,0d2h,082h,02ah,0e1h,0e0h,0fbh
; ADBBh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_adbb:
	defb 078h,02eh,02eh,03dh,0f8h,07bh,0f8h,046h,047h,09ah,0cfh,08bh,03ah,039h,071h,037h
	defb 02fh,053h,030h,037h,026h,04dh,050h,0e6h,0feh,085h,0a9h,04bh,04ah,04ch,03eh,048h
	defb 02ch,036h,02ah,043h,028h,039h,026h,038h,0e5h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h
	defb 0feh,03dh,0a4h,081h,081h,091h,03dh,037h,053h,02ah,04ch,04ah,0fbh
; ADF8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_adf8:
	defb 076h,099h,093h,02fh,053h,030h,02ah,0e1h,0e4h,0e4h,0e4h,086h,09fh,03eh,061h,027h
	defb 031h,04dh,0e1h,0fbh
; AE0Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ae0c:
	defb 078h,050h,034h,030h,0e5h,0f8h,041h,060h,043h,038h,026h,03ah,039h,04dh,050h,0e6h
	defb 0feh,047h,027h,031h,02eh,030h,0b4h,0d2h,082h,09dh,082h,051h,025h,036h,046h,034h
	defb 026h,030h,03ch,0e6h,0feh,09ah,0d2h,082h,085h,0f8h,007h,053h,071h,037h,04dh,03dh
	defb 04ah,0e6h,02eh,02eh,052h,038h,02eh,0e4h,0e4h,0e4h,0feh,033h,04eh,03ah,0e5h,02eh
	defb 052h,039h,0f8h,067h,03ah,025h,071h,034h,052h,060h,031h,047h,03dh,0e6h,0fdh,02eh
	defb 03dh,043h,043h,060h,03eh,029h,02fh,043h,04bh,039h,026h,050h,0e0h,0fbh
; AE6Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ae6a:
	defb 076h,02eh,02eh,04fh,05fh,04ah,026h,039h,0e4h,0e4h,0e4h,0a0h,0a7h,03eh,031h,04dh
	defb 039h,04ah,0fbh
; AE7Dh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ae7d:
	defb 078h,093h,082h,090h,0d2h,082h,02fh,04eh,04dh,038h,026h,02dh,039h,026h,02ah,04bh
	defb 08bh,0d1h,082h,099h,08ch,082h,0feh,02ah,028h,04dh,050h,03ch,0e6h,0feh,002h,005h
	defb 001h,0e4h,008h,007h,03ch,0e6h,01dh,018h,00bh,015h,00fh,0fbh
; AEA9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aea9:
	defb 078h,033h,04eh,02ah,04bh,0e5h,085h,0ebh,0bch,051h,089h,0c4h,0ebh,030h,037h,029h
	defb 026h,034h,050h,0e6h,0feh,085h,0ebh,0bch,005h,0e5h,036h,02ah,071h,037h,0e4h,0e4h
	defb 0e4h,0fbh
; AECBh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aecb:
	defb 078h,059h,072h,025h,03ch,0e5h,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h,043h,034h
	defb 025h,038h,060h,0fbh
; AEDFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aedf:
	defb 002h,076h,09dh,0ebh,0a7h,0ebh,0e0h,0fbh
; AEE7h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aee7:
	defb 003h,078h,028h,071h,0e1h,0e4h,0e4h,0e4h,0fbh
; AEF0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_aef0:
	defb 076h,0f8h,01ch,03dh,03eh,0e5h,0f8h,07ah,0f8h,052h,0f8h,059h,0f8h,023h,03dh,050h
	defb 02ah,04eh,03dh,089h,093h,0bdh,05dh,0fbh
; AF08h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_af08:
	defb 078h,0e4h,0e4h,0e4h,059h,072h,025h,0e5h,0f8h,021h,034h,035h,03eh,0e1h,0feh,0e4h
	defb 0e4h,0e4h,039h,052h,037h,0f8h,019h,027h,03dh,0e1h,0fbh
; AF23h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_af23:
	defb 003h,076h,026h,02bh,037h,026h,04eh,062h,026h,036h,060h,047h,025h,028h,04dh,0e4h
	defb 0e4h,0e4h,0fbh
; AF36h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_af36:
	defb 003h,078h,0e4h,0e4h,0e4h,0e4h,050h,02ah,071h,034h,050h,0fbh,003h,076h,02eh,035h
	defb 04bh,01dh,018h,00bh,015h,00fh,0e4h,0e4h,0e4h,0feh,0f8h,03bh,0f8h,049h,0c7h,081h
	defb 0adh,093h,03ah,093h,082h,090h,0d0h,087h,0fbh,003h,077h,01dh,018h,00bh,015h,00fh
	defb 0e4h,0e4h,0e4h,025h,026h,02ah,050h,04bh,05ah,0e5h,0feh,0f8h,028h,0f8h,069h,0f8h
	defb 07dh,04ch,05dh,039h,0fbh,003h,077h,04ah,030h,0e4h,0e4h,0e4h,019h,01ah,00fh,01ch
	defb 00bh,01eh,013h,019h,018h,0feh,013h,018h,01eh,01ch,01fh,00eh,00fh,000h,010h,001h
	defb 002h,005h,085h,081h,08bh,0fdh,047h,027h,026h,035h,061h,0e5h,085h,087h,095h,0adh
	defb 031h,04dh,0e6h,02bh,044h,03dh,0feh,095h,0adh,0a0h,03eh,0b3h,0adh,0b4h,0bdh,0ebh
	defb 0a6h,0adh,0bch,03ah,0f8h,03bh,0f8h,049h,0e5h,0feh,0a6h,090h,02fh,04eh,037h,026h
	defb 04dh,090h,0cbh,089h,03dh,0f8h,038h,0f8h,05ch,0f8h,00fh,0f8h,01ah,086h,0feh,084h
	defb 0e4h,09eh,0a8h,09bh,051h,0b8h,0cfh,08bh,0d1h,031h,04dh,02eh,038h,0fdh,01dh,018h
	defb 00bh,015h,00fh,0e5h,089h,0adh,085h,081h,03dh,08bh,0adh,09ch,081h,086h,0feh,0f8h
	defb 057h,0f8h,043h,03eh,052h,03dh,027h,08dh,0adh,08ah,0ebh,03dh,08ch,081h,0cfh,090h
	defb 051h,0feh,0f8h,049h,04eh,037h,044h,04fh,0fbh,003h,076h,0a6h,0b4h,0d0h,0ebh,0e4h
	defb 0e4h,0e4h,08ch,081h,0cfh,090h,051h,026h,04eh,04dh,0ffh,003h,077h,02eh,03dh,0a9h
	defb 0ebh,0b8h,0ebh,0f8h,02eh,03dh,030h,04fh,026h,089h,082h,092h,0adh,053h,0feh,092h
	defb 086h,03dh,081h,0adh,083h,081h,0e6h,025h,02ah,026h,089h,082h,092h,0adh,053h,0feh
	defb 02bh,044h,03dh,081h,090h,05dh,0e6h,0fbh,003h,077h,02eh,03dh,0a9h,0ebh,0b8h,0ebh
	defb 03eh,0f8h,057h,0f8h,043h,03eh,052h,03dh,027h,03dh,042h,02ah,0feh,0e5h,0f8h,00eh
	defb 030h,073h,08dh,0adh,08ah,0ebh,053h,094h,081h,0b7h,082h,02fh,04eh,037h,0feh,026h
	defb 04dh,0e6h,09fh,090h,03dh,086h,088h,0adh,03ah,034h,026h,030h,037h,088h,081h,0feh
	defb 089h,087h,030h,037h,02ch,04eh,04dh,03eh,05ah,05dh,0fbh,002h,076h,0a9h,0ebh,0b8h
	defb 0ebh,03dh,0f8h,06dh,02eh,027h,0a9h,0adh,0b4h,03eh,0e1h,0fbh,003h,077h,0f8h,01ch
	defb 0e5h,02bh,044h,053h,0f8h,018h,037h,026h,04dh,033h,03dh,043h,043h,0e4h,0e4h,0e4h
	defb 0feh,0f8h,027h,0f8h,010h,051h,0f8h,046h,0f8h,031h,038h,030h,034h,00ah,0f8h,00ah
	defb 046h,052h,0f8h,010h,0e6h,0feh,034h,05dh,030h,0e5h,032h,043h,026h,0f8h,02ah,0f8h
	defb 04eh,060h,03eh,02bh,02ah,039h,026h,02ah,0feh,047h,030h,04eh,039h,026h,0e6h,0fdh
	defb 02fh,04bh,03ah,092h,086h,03ah,0f8h,056h,0f8h,018h,02fh,04eh,034h,0f8h,02fh,0f8h
	defb 01bh,047h,0a9h,0ebh,0feh,0b8h,0ebh,03eh,036h,02ah,028h,039h,026h,0e6h,092h,086h
	defb 051h,09fh,098h,09bh,08ch,0feh,086h,0ebh,0e4h,0a7h,0d1h,082h,08bh,060h,085h,087h
	defb 0a6h,0adh,031h,04dh,034h,046h,0feh,05dh,0fbh,003h,076h,050h,02ah,071h,034h,0e6h
	defb 0feh,0e4h,0e4h,0e4h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03dh,081h,090h,03eh,0e1h
	defb 0fbh,003h,077h,027h,045h,0e4h,0e4h,0e4h,09eh,0a8h,09bh,0f8h,054h,0f8h,023h,03dh
	defb 029h,02ch,062h,03ah,0f8h,056h,0feh,030h,052h,02bh,053h,027h,046h,02eh,043h,04eh
	defb 037h,026h,04dh,0e6h,0fdh,08dh,0cfh,086h,0adh,031h,04eh,062h,02bh,044h,03dh,0a9h
	defb 0ebh,0b8h,0ebh,0f8h,02eh,03ah,0feh,093h,082h,083h,081h,02fh,04eh,04dh,03eh,05ah
	defb 05dh,0e6h,0feh,025h,02ah,026h,089h,082h,092h,0adh,05dh,0fbh,002h,076h,036h,043h
	defb 04ch,025h,02ah,026h,089h,082h,092h,0adh,051h,02fh,053h,032h,062h,026h,0feh,026h
	defb 052h,05dh,039h,0e4h,0e4h,0e4h,0fbh,003h,077h,01dh,018h,00bh,015h,00fh,0e4h,0e4h
	defb 0e4h,0feh,0f8h,01ch,057h,03dh,091h,082h,08bh,0adh,03eh,08bh,0d1h,082h,099h,08ch
	defb 082h,0feh,002h,005h,001h,0e4h,009h,006h,060h,029h,02eh,039h,027h,0e6h,0fdh,0e4h
	defb 0e4h,0e4h,089h,082h,082h,0adh,051h,026h,03dh,04dh,0feh,0e4h,0e4h,0e4h,019h,020h
	defb 00fh,01ch,0fbh
; B1D9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b1d9:
	defb 051h,0e5h,095h,0d1h,082h,08bh,0d1h,030h,034h,0e6h,0ffh
; B1E4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b1e4:
	defb 030h,02ah,030h,0e5h,036h,02ah,026h,044h,035h,053h,0feh,039h,026h,03dh,060h,031h
	defb 037h,04ah,027h,0e0h,0ffh
; B1F9h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b1f9:
	defb 08ah,085h,094h,03dh,09dh,097h,0ffh
; B200h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b200:
	defb 099h,093h,03dh,09bh,0adh,0ffh
; B206h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b206:
	defb 09ch,0beh,03dh,096h,088h,0aeh,0a6h,0ffh
; B20Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b20e:
	defb 09eh,097h,086h,0adh,03dh,044h,054h,027h,060h,0ffh
; B218h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b218:
	defb 097h,0b5h,09fh,03dh,030h,053h,026h,0ffh
; B220h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b220:
	defb 0bdh,0b0h,090h,0cbh,0cfh,087h,0a7h,08ch,093h,0ffh
; B22Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b22a:
	defb 08fh,0bdh,089h,03dh,031h,026h,053h,04bh,0ffh
; B233h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b233:
	defb 0bdh,094h,094h,03dh,02ah,050h,0ffh
; B23Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b23a:
	defb 089h,094h,09fh,000h,0c3h,0a6h,0b8h,081h,0a0h,0ffh
; B244h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b244:
	defb 0bch,0a7h,0adh,087h,03dh,080h,086h,0beh,0adh,0ffh
; B24Eh. 59 words, each a text or script in this pair.
table_b24e:
	defw text_b2c4
	defw text_b2ca
	defw text_b2d2
	defw text_b2d2
	defw text_b2d8
	defw text_b2e1
	defw text_b2ea
	defw text_b2f6
	defw text_b2fa
	defw text_b306
	defw text_b30e
	defw text_b312
	defw text_b317
	defw text_b31c
	defw text_b323
	defw text_b327
	defw text_b32f
	defw text_b336
	defw text_b33c
	defw text_b345
	defw text_b345
	defw text_b34c
	defw text_b354
	defw text_b35c
	defw text_b362
	defw text_b366
	defw text_b36c
	defw text_b374
	defw text_b374
	defw text_b37a
	defw text_b37f
	defw text_b387
	defw text_b38f
	defw text_b398
	defw text_b39e
	defw text_b3a4
	defw text_b3aa
	defw text_b3b0
	defw text_b3b6
	defw text_b3bc
	defw text_b3c2
	defw text_b3c8
	defw text_b3ce
	defw text_b3ce
	defw text_b3d3
	defw text_b3da
	defw text_b3e3
	defw text_b3ec
	defw text_b3f5
	defw text_b1f9
	defw text_b200
	defw text_b206
	defw text_b20e
	defw text_b218
	defw text_b220
	defw text_b22a
	defw text_b233
	defw text_b23a
	defw text_b244
; B2C4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b2c4:
	defb 099h,0adh,0bch,0aeh,0adh,0ffh
; B2CAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b2ca:
	defb 08ah,0bfh,09eh,08bh,0adh,0aeh,0adh,0ffh
; B2D2h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b2d2:
	defb 0b0h,0a9h,097h,0ebh,0bch,0ffh
; B2D8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b2d8:
	defb 08fh,081h,087h,082h,09fh,08ah,081h,0a8h,0ffh
; B2E1h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b2e1:
	defb 0a7h,0a2h,089h,0adh,09fh,08ah,081h,0a8h,0ffh
; B2EAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b2ea:
	defb 0c5h,0a6h,08ch,090h,0cfh,087h,0e4h,0bdh,087h,0b8h,0adh,0ffh
; B2F6h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b2f6:
	defb 0b4h,0a6h,081h,0ffh
; B2FAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b2fa:
	defb 085h,0a2h,09bh,0a6h,0ebh,0b4h,0d1h,0e4h,09eh,0cfh,093h,0ffh
; B306h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b306:
	defb 0a0h,0a7h,0d2h,087h,085h,0aeh,08ch,0ffh
; B30Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b30e:
	defb 09eh,082h,08ch,0ffh
; B312h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b312:
	defb 0a6h,081h,08fh,0ebh,0ffh
; B317h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b317:
	defb 0abh,081h,0a3h,0ebh,0ffh
; B31Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b31c:
	defb 08ah,081h,0a9h,0adh,08ah,0ebh,0ffh
; B323h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b323:
	defb 08fh,0bdh,089h,0ffh
; B327h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b327:
	defb 08eh,082h,0aeh,0adh,086h,0d2h,082h,0ffh
; B32Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b32f:
	defb 094h,081h,093h,0beh,0d1h,080h,0ffh
; B336h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b336:
	defb 0aeh,08ch,09eh,08ch,087h,0ffh
; B33Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b33c:
	defb 0c1h,0bbh,081h,0e4h,080h,0ebh,09eh,0ebh,0ffh
; B345h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b345:
	defb 08ah,0adh,08eh,0c1h,0adh,0c0h,0ffh
; B34Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b34c:
	defb 0b4h,0a6h,081h,08fh,0adh,090h,086h,0ffh
; B354h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b354:
	defb 099h,0adh,0b0h,0a6h,081h,0b8h,0ebh,0ffh
; B35Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b35c:
	defb 0b8h,0adh,0c1h,0ebh,0a8h,0ffh
; B362h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b362:
	defb 0bdh,088h,091h,0ffh
; B366h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b366:
	defb 085h,0b6h,0b0h,08ch,0a7h,0ffh
; B36Ch. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b36c:
	defb 085h,08dh,0cfh,093h,092h,0ebh,0c5h,0ffh
; B374h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b374:
	defb 08fh,09eh,0b2h,000h,0e1h,0ffh
; B37Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b37a:
	defb 0bfh,0aah,0ebh,090h,0ffh
; B37Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b37f:
	defb 0a9h,0cfh,0bch,000h,085h,0ebh,0bch,0ffh
; B387h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b387:
	defb 0bfh,0a8h,0ebh,000h,085h,0ebh,0bch,0ffh
; B38Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b38f:
	defb 0b0h,0a9h,0ebh,0adh,000h,085h,0ebh,0bch,0ffh
; B398h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b398:
	defb 085h,0ebh,0bch,000h,002h,0ffh
; B39Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b39e:
	defb 085h,0ebh,0bch,000h,003h,0ffh
; B3A4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3a4:
	defb 085h,0ebh,0bch,000h,004h,0ffh
; B3AAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3aa:
	defb 085h,0ebh,0bch,000h,005h,0ffh
; B3B0h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3b0:
	defb 085h,0ebh,0bch,000h,006h,0ffh
; B3B6h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3b6:
	defb 085h,0ebh,0bch,000h,007h,0ffh
; B3BCh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3bc:
	defb 085h,0ebh,0bch,000h,008h,0ffh
; B3C2h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3c2:
	defb 085h,0ebh,0bch,000h,009h,0ffh
; B3C8h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3c8:
	defb 085h,0ebh,0bch,000h,00ah,0ffh
; B3CEh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3ce:
	defb 08ch,0c5h,0a9h,0ebh,0ffh
; B3D3h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3d3:
	defb 085h,0ebh,093h,0a7h,0cfh,0b4h,0ffh
; B3DAh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3da:
	defb 00ch,002h,000h,0a9h,0ebh,08bh,0d2h,0adh,0ffh
; B3E3h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3e3:
	defb 00ch,003h,000h,0a9h,0ebh,08bh,0d2h,0adh,0ffh
; B3ECh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3ec:
	defb 00ch,004h,000h,0a9h,0ebh,08bh,0d2h,0adh,0ffh
; B3F5h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b3f5:
	defb 0b8h,0adh,0a3h,087h,0ffh
; B3FAh. 21 words, each a text or script in this pair.
table_b3fa:
	defw text_b424
	defw text_b42a
	defw text_b430
	defw text_b435
	defw text_b43a
	defw text_b43f
	defw text_b444
	defw text_b44a
	defw text_b44e
	defw text_b452
	defw text_b456
	defw text_b45b
	defw text_b461
	defw text_b465
	defw text_b46b
	defw text_b46f
	defw text_b473
	defw text_b479
	defw text_b47f
	defw text_b483
	defw text_b429
; B424h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b424:
	defb 01dh,018h,00bh,015h,00fh
; B429h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b429:
	defb 0ffh
; B42Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b42a:
	defb 086h,0d0h,0adh,0c0h,0a8h,0ffh
; B430h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b430:
	defb 09dh,0ebh,0a7h,0ebh,0ffh
; B435h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b435:
	defb 09eh,08ch,08fh,0ebh,0ffh
; B43Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b43a:
	defb 098h,0a8h,0bbh,0adh,0ffh
; B43Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b43f:
	defb 088h,08ch,0a6h,0ebh,0ffh
; B444h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b444:
	defb 094h,08fh,0ebh,08bh,0d0h,0ffh
; B44Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b44a:
	defb 09eh,0a8h,09bh,0ffh
; B44Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b44e:
	defb 0c6h,093h,0aah,0ffh
; B452h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b452:
	defb 010h,019h,022h,0ffh
; B456h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b456:
	defb 00ch,019h,01dh,01dh,0ffh
; B45Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b45b:
	defb 00ch,016h,00bh,00dh,015h,0ffh
; B461h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b461:
	defb 00dh,019h,01ah,0ffh
; B465h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b465:
	defb 0a6h,0adh,095h,0adh,0b0h,0ffh
; B46Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b46b:
	defb 01ch,00fh,00eh,0ffh
; B46Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b46f:
	defb 00ch,019h,022h,0ffh
; B473h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b473:
	defb 0c5h,0a9h,0bbh,08fh,0ebh,0ffh
; B479h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b479:
	defb 0c3h,081h,0aah,0cfh,093h,0ffh
; B47Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b47f:
	defb 02eh,061h,047h,0ffh
; B483h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b483:
	defb 041h,026h,030h,0ffh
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
; B4ADh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b4ad:
	defb 030h,008h,021h,00fh,00bh,01ah,019h,018h,000h,01dh,00fh,016h,00fh,00dh,01eh,0feh
	defb 088h,060h,019h,01ah,01eh,013h,019h,018h,0ffh
; B4C6h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b4c6:
	defb 020h,008h,00fh,01bh,01fh,013h,01ah,017h,00fh,018h,01eh,000h,01dh,00fh,016h,00fh
	defb 00dh,01eh,0ffh
; B4D9h. 14 words, each a text or script in this pair.
table_b4d9:
	defw text_b4f5
	defw text_b546
	defw text_b59a
	defw text_b5ed
	defw text_b4f5
	defw text_b63b
	defw text_b690
	defw text_b6e7
	defw text_b70e
	defw text_b808
	defw text_b761
	defw text_b7b3
	defw text_b866
	defw text_b4f5
; B4F5h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b4f5:
	defb 039h,03ah,047h,039h,026h,000h,0e0h,0e0h,0ffh
; B4FEh. 36 words, each a text or script in this pair.
table_b4fe:
	defw text_b4f5
	defw text_b89a
	defw text_ba39
	defw text_bb19
	defw text_b943
	defw text_b8f2
	defw text_b4f5
	defw text_b9e7
	defw text_b99f
	defw text_baf4
	defw text_ba77
	defw text_babf
	defw text_bbf4
	defw text_bb84
	defw text_bb5a
	defw text_bb5a
	defw text_bc4e
	defw text_bd04
	defw text_bd25
	defw text_bd46
	defw text_bce7
	defw text_bce7
	defw text_bce7
	defw text_bce7
	defw text_bce7
	defw text_bce7
	defw text_bce7
	defw text_bce7
	defw text_bce7
	defw text_bc94
	defw text_b4f5
	defw text_bbbc
	defw text_bd68
	defw text_bdbb
	defw text_be0d
	defw text_b4f5
; B546h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b546:
	defb 099h,0adh,0bch,0aeh,0adh,000h,000h,0e8h,0c0h,0a9h,0cfh,08fh,017h,00ah,003h,010h
	defb 0e9h,0feh,080h,0a1h,0a7h,085h,0f8h,016h,0f8h,06fh,08dh,081h,08bh,086h,0c4h,08ch
	defb 093h,0a8h,038h,030h,037h,08ah,081h,0a5h,082h,0feh,02fh,04eh,037h,026h,04dh,08dh
	defb 09fh,084h,0ebh,093h,09eh,090h,0cfh,087h,0c4h,08ch,093h,0a8h,0e6h,08ah,081h,0feh
	defb 0a9h,0adh,08ah,0ebh,08eh,082h,090h,0d0h,087h,085h,0e6h,08fh,09eh,09dh,086h,0d1h
	defb 082h,085h,0e6h,0ffh
; B59Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b59a:
	defb 08ah,0bfh,09eh,08bh,0adh,0aeh,0adh,000h,0e8h,081h,0adh,0b0h,0a6h,0a0h,017h,002h
	defb 002h,0e9h,0feh,080h,0a1h,0a7h,085h,03dh,089h,0aeh,08fh,088h,081h,0a7h,0d2h,082h
	defb 01dh,017h,011h,0e6h,08bh,0d2h,0cfh,093h,0feh,086h,0ebh,051h,029h,030h,036h,05fh
	defb 02dh,04dh,038h,09bh,0a8h,084h,0ebh,093h,03ah,039h,04dh,0e6h,08ah,081h,0feh,0a9h
	defb 0adh,08ah,0ebh,08eh,082h,090h,0d0h,087h,085h,0e6h,08fh,09eh,09dh,086h,0d1h,082h
	defb 085h,0e6h,0ffh
; B5EDh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b5ed:
	defb 0b0h,0a9h,097h,0ebh,0bch,000h,000h,0e8h,017h,007h,009h,0e9h,0feh,080h,0a1h,0a7h
	defb 085h,08dh,081h,0e5h,090h,0d0h,087h,099h,091h,08bh,0adh,085h,0adh,08bh,086h,099h
	defb 09ch,0adh,0feh,08bh,0d1h,0a7h,0d1h,082h,0b8h,0adh,0e6h,0b4h,0a1h,0adh,03ah,093h
	defb 082h,08fh,091h,031h,04dh,038h,0bdh,087h,0feh,099h,091h,031h,04dh,0e6h,0a6h,0cfh
	defb 085h,090h,092h,0adh,03eh,08fh,0ebh,0b1h,0cfh,093h,0f8h,02eh,0e6h,0ffh
; B63Bh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b63b:
	defb 08fh,081h,087h,082h,09fh,08ah,081h,0a8h,000h,0e8h,08ch,092h,0c9h,0adh,0aeh,0ebh
	defb 0e9h,0feh,088h,081h,08fh,081h,08bh,086h,0e5h,08fh,081h,087h,082h,09fh,08ah,081h
	defb 0a8h,0e6h,0a9h,0ebh,0b8h,0ebh,0f8h,04eh,0feh,03dh,08bh,0d2h,082h,0b4h,0d1h,0adh
	defb 051h,085h,0ebh,08eh,0a8h,081h,0bch,082h,02fh,032h,0e5h,08bh,0d2h,0cfh,0feh,093h
	defb 086h,0ebh,060h,099h,0cfh,08bh,0d0h,031h,04dh,0e6h,0a9h,0ebh,0b8h,0ebh,0f8h,04eh
	defb 085h,098h,082h,0e6h,0ffh
; B690h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b690:
	defb 0a7h,0a2h,089h,0adh,09fh,08ah,081h,0a8h,000h,0e8h,017h,005h,008h,0bch,0a6h,0b2h
	defb 0adh,0e9h,0feh,08bh,0d1h,0f8h,057h,0a2h,087h,08bh,08dh,0adh,0f8h,022h,0f8h,078h
	defb 09dh,082h,08bh,086h,03ah,04ah,04ch,099h,0cfh,08bh,0d0h,0feh,0b2h,03dh,09fh,08ah
	defb 081h,0a8h,038h,0a2h,087h,09ah,0d2h,082h,051h,0a2h,087h,08bh,03ah,04ah,04dh,085h
	defb 0ebh,0feh,08eh,0a8h,08eh,082h,08ah,060h,09dh,082h,089h,082h,051h,08bh,0d1h,082h
	defb 08dh,081h,060h,02bh,04dh,0e6h,0ffh
; B6E7h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b6e7:
	defb 0c5h,0a6h,08ch,090h,0cfh,087h,0e4h,0bdh,087h,0b8h,0adh,0feh,09ch,0adh,088h,081h
	defb 085h,098h,082h,039h,088h,081h,0feh,0a7h,0d2h,082h,089h,082h,08dh,081h,098h,082h
	defb 0bdh,0feh,087h,0a3h,087h,0e6h,0ffh
; B70Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b70e:
	defb 0b4h,0a6h,081h,000h,000h,0e8h,017h,000h,008h,009h,0e9h,0feh,08bh,0d2h,0cfh,093h
	defb 086h,0ebh,060h,08dh,0cfh,093h,0e5h,09dh,09bh,087h,060h,0f8h,032h,0f8h,02eh,051h
	defb 0f8h,07dh,04dh,038h,0feh,085h,081h,08bh,0d1h,082h,0e6h,08fh,0adh,090h,086h,053h
	defb 025h,04eh,062h,0a9h,0ebh,0b8h,0ebh,0f8h,02eh,03ah,027h,0feh,036h,04dh,0e6h,0a9h
	defb 0ebh,0b8h,0ebh,0f8h,04eh,03ah,08ah,081h,0b8h,081h,002h,007h,089h,08dh,0cfh,093h
	defb 085h,0e6h,0ffh
; B761h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b761:
	defb 0a0h,0a7h,0d2h,087h,0f8h,008h,0aeh,08ch,000h,0e8h,00bh,00ch,00dh,000h,017h,003h
	defb 006h,00bh,003h,0e9h,0feh,0c1h,082h,0bch,082h,090h,0adh,080h,091h,0f8h,06fh,08bh
	defb 0d1h,0a7h,0d1h,082h,0b8h,0adh,0e6h,0bdh,087h,099h,091h,0feh,031h,04dh,038h,00dh
	defb 018h,002h,0aeh,08ch,051h,02ah,058h,0f8h,007h,03ah,09bh,0adh,08bh,0d1h,091h,031h
	defb 04dh,0e6h,0feh,02ah,058h,0f8h,02eh,060h,03dh,08bh,0a5h,082h,03eh,086h,088h,0adh
	defb 0e6h,0ffh
; B7B3h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b7b3:
	defb 09eh,082h,08ch,000h,000h,0e8h,0b4h,0cbh,0a7h,0ebh,003h,0e9h,0feh,08bh,085h,088h
	defb 048h,08dh,0adh,08ah,0ebh,051h,0f8h,056h,0f8h,018h,031h,04dh,03dh,03ah,036h,02ah
	defb 027h,0b8h,09fh,0ebh,0feh,0aah,0c1h,0cfh,093h,0e6h,0f8h,05ch,0f8h,006h,0a2h,0ebh
	defb 0bch,03dh,085h,081h,0b4h,0d2h,03ah,047h,036h,02ah,028h,04dh,0feh,0e6h,08bh,0d2h
	defb 0cfh,093h,086h,0ebh,060h,0c5h,0a9h,081h,0a3h,0ebh,03dh,0f8h,03eh,0f8h,060h,041h
	defb 03eh,030h,04dh,0e6h,0ffh
; B808h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b808:
	defb 085h,0a2h,09bh,0a6h,0ebh,0b4h,0d1h,0e4h,09eh,0cfh,093h,000h,0e8h,09bh,0c8h,0adh
	defb 093h,0a0h,001h,008h,0e9h,0feh,025h,04bh,049h,04dh,020h,01ch,00bh,017h,03ah,08fh
	defb 081h,084h,082h,060h,02bh,04dh,085h,0a2h,09bh,0a6h,0ebh,0feh,0b4h,0d1h,0e4h,09eh
	defb 0cfh,093h,0e6h,08bh,0d2h,0cfh,093h,086h,0ebh,060h,08dh,0cfh,093h,0e5h,0f8h,032h
	defb 0f8h,02eh,051h,0feh,0f8h,07dh,04dh,038h,085h,081h,08bh,0d1h,082h,0e6h,0f8h,007h
	defb 03ah,0f8h,03bh,04eh,062h,0f8h,018h,028h,039h,02ch,039h,04dh,0e6h,0ffh
; B866h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b866:
	defb 0a6h,081h,08fh,0ebh,000h,000h,0e8h,014h,01ch,000h,01eh,019h,015h,00bh,013h,0e9h
	defb 0e6h,0feh,061h,02eh,03ah,060h,047h,027h,071h,037h,026h,04dh,002h,001h,001h,083h
	defb 0adh,0a6h,081h,08fh,0ebh,0e6h,0feh,08bh,0a5h,082h,09dh,082h,09dh,082h,03eh,09bh
	defb 0a1h,081h,0e6h,0ffh
; B89Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b89a:
	defb 08fh,0bdh,089h,000h,000h,0e8h,0a6h,0cfh,086h,0ebh,0e4h,08ch,093h,0a6h,081h,085h
	defb 0ebh,0e9h,0feh,0b6h,0adh,085h,081h,03ah,03fh,02bh,036h,05fh,02bh,0e5h,01dh,018h
	defb 00bh,015h,00fh,080h,081h,0a5h,082h,03dh,0feh,08fh,0bdh,089h,0e6h,089h,0bch,087h
	defb 039h,0f8h,03ah,0f8h,02fh,03ah,03eh,081h,086h,096h,086h,047h,09ah,091h,0a5h,082h
	defb 0feh,0e6h,030h,02ah,030h,0e4h,0e4h,0e4h,0f8h,032h,03dh,08bh,0a5h,082h,09dh,082h
	defb 09dh,082h,03eh,09bh,0a1h,081h,0e6h,0ffh
; B8F2h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b8f2:
	defb 0c1h,0bbh,0c9h,0e4h,080h,0ebh,09eh,0ebh,000h,000h,0e8h,01dh,0e4h,01ah,0e4h,01dh
	defb 0e9h,0feh,092h,086h,02ah,04bh,03dh,0b8h,0a1h,0ebh,0b4h,053h,099h,0adh,0b1h,0adh
	defb 031h,04dh,0c1h,082h,0b8h,0adh,090h,0feh,0d2h,0cfh,086h,0e6h,08ah,081h,0a9h,0adh
	defb 093h,0e4h,0c3h,0ebh,093h,094h,0ebh,0e4h,08ch,0c6h,08bh,0d0h,0a8h,0feh,038h,026h
	defb 050h,04eh,0e5h,0b4h,0d1h,082h,0b8h,0adh,03ah,03dh,044h,0a4h,082h,089h,082h,0e6h
	defb 0ffh
; B943h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b943:
	defb 0aeh,08ch,09eh,08ch,087h,0e8h,0a6h,081h,080h,0cfh,093h,0e4h,09bh,0cbh,081h,08ch
	defb 0e4h,09eh,08ch,087h,0e9h,0feh,02eh,04eh,051h,08eh,082h,0beh,031h,04dh,038h,0bch
	defb 087h,0aeh,08ch,0e4h,083h,0a7h,080h,060h,019h,003h,0b1h,0feh,0ebh,0b4h,053h,003h
	defb 0bdh,081h,03ah,039h,04ch,0e5h,041h,04ch,0f8h,060h,047h,029h,033h,02ch,039h,04ch
	defb 08fh,081h,0feh,086h,0d1h,082h,0f8h,028h,0f8h,069h,053h,03dh,063h,04dh,0e6h,0a0h
	defb 0a7h,0d2h,087h,0f8h,008h,0aeh,08ch,03ah,047h,085h,0e6h,0ffh
; B99Fh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b99f:
	defb 0b4h,0a6h,081h,08fh,0adh,090h,086h,0feh,02eh,04eh,051h,08eh,082h,0beh,031h,04dh
	defb 038h,0b4h,0a6h,081h,053h,0a9h,0ebh,0b8h,0ebh,0f8h,02eh,03ah,030h,04fh,0feh,026h
	defb 089h,082h,092h,0adh,038h,039h,071h,037h,027h,036h,04dh,0e6h,0c5h,0a9h,081h,0a3h
	defb 0ebh,03dh,030h,02ah,0feh,02dh,034h,0b4h,0a6h,081h,047h,0bch,082h,0a5h,082h,03ah
	defb 099h,0adh,098h,082h,031h,04dh,0e6h,0ffh
; B9E7h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_b9e7:
	defb 08ah,0adh,08eh,0c1h,0adh,0c0h,0feh,02eh,04eh,051h,08eh,082h,0beh,031h,04dh,038h
	defb 0f8h,034h,0f8h,046h,060h,03dh,019h,003h,0b1h,0ebh,0b4h,053h,003h,0bdh,0feh,081h
	defb 03ah,039h,04ch,0e5h,041h,04ch,0f8h,060h,047h,029h,033h,02ch,039h,04ch,0f8h,03bh
	defb 0f8h,034h,0f8h,028h,0f8h,069h,053h,039h,053h,0feh,02ch,039h,04dh,0e6h,0f8h,034h
	defb 0f8h,02eh,03ah,0f8h,02eh,053h,04eh,062h,09eh,0adh,08fh,0adh,03ah,047h,061h,04dh
	defb 0e6h,0ffh
; BA39h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ba39:
	defb 08eh,082h,0aeh,0adh,086h,0d2h,082h,000h,0e8h,095h,089h,08ch,000h,010h,006h,001h
	defb 001h,0e9h,0feh,02eh,04eh,051h,036h,02ah,027h,038h,0c5h,0a9h,081h,0a3h,0ebh,051h
	defb 0f8h,046h,0f8h,031h,03ah,0f8h,02eh,0f8h,007h,0f8h,000h,0f8h,004h,03dh,0feh,0aeh
	defb 0a1h,0adh,051h,0f8h,018h,04dh,02eh,038h,053h,060h,02bh,04dh,0e6h,0ffh
; BA77h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_ba77:
	defb 0b8h,0adh,0c1h,0ebh,0a8h,0feh,08fh,0cfh,086h,0d1h,082h,0beh,0adh,03dh,061h,02eh
	defb 03ah,060h,047h,025h,04dh,04ah,027h,039h,0b8h,0adh,0c1h,0feh,0ebh,0a8h,03dh,099h
	defb 089h,0e6h,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,026h,02bh,03dh,0bbh,0adh,0c4h
	defb 0d2h,0feh,082h,053h,03eh,04bh,04eh,037h,026h,04dh,0e6h,08bh,0a5h,082h,09dh,082h
	defb 09dh,082h,03eh,09bh,0a1h,081h,0e6h,0ffh
; BABFh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_babf:
	defb 0bdh,088h,091h,0feh,093h,081h,0a9h,033h,027h,059h,0f8h,06fh,03dh,085h,097h,08dh
	defb 081h,03dh,0b2h,09fh,0bdh,088h,091h,0e6h,02ah,039h,0feh,04ch,059h,074h,027h,064h
	defb 039h,08bh,0aah,0a2h,098h,05dh,0e6h,0feh,08bh,0a5h,082h,09dh,082h,09dh,082h,03eh
	defb 09bh,0a1h,081h,0e6h,0ffh
; BAF4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_baf4:
	defb 099h,0adh,0b0h,0a6h,081h,0b8h,0ebh,0feh,0f8h,03ah,0f8h,02fh,060h,03dh,0a7h,0a5h
	defb 082h,085h,090h,03eh,039h,030h,0e6h,08bh,0a5h,082h,09dh,082h,09dh,082h,03eh,0feh
	defb 09bh,0a1h,081h,0e6h,0ffh
; BB19h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bb19:
	defb 094h,081h,093h,0beh,0d1h,080h,0feh,087h,0a6h,0a3h,09fh,060h,047h,0f8h,032h,09ah
	defb 0a8h,03dh,04ah,027h,03ah,0f8h,018h,028h,04dh,080h,0adh,08bh,0b2h,0ebh,0feh,0b0h
	defb 0a8h,0e6h,02eh,04eh,051h,08eh,082h,0beh,031h,04eh,062h,026h,02ah,039h,04dh,087h
	defb 0a6h,0a3h,09fh,060h,0feh,047h,0f8h,018h,028h,04dh,04ah,027h,03ah,039h,04dh,0e6h
	defb 0ffh
; BB5Ah. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bb5a:
	defb 08fh,09eh,0b2h,0feh,0bdh,081h,084h,0a6h,0c1h,03ah,025h,071h,034h,08fh,09eh,0b2h
	defb 0e6h,034h,065h,04bh,04eh,033h,027h,03ah,03eh,0feh,039h,026h,0e6h,08bh,0a5h,082h
	defb 09dh,082h,09dh,082h,03eh,09bh,0a1h,081h,0e6h,0ffh
; BB84h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bb84:
	defb 085h,08dh,0cfh,093h,092h,0ebh,0c5h,0feh,094h,08fh,0ebh,08bh,0d0h,03dh,0aah,0cfh
	defb 085h,0ebh,03ah,025h,071h,034h,085h,08dh,0cfh,093h,092h,0ebh,0c5h,0feh,0e6h,0b3h
	defb 0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,03dh,089h,0cfh,085h,053h,0aah,087h,084h,0adh
	defb 02fh,04eh,037h,0feh,026h,04dh,0e6h,0ffh
; BBBCh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bbbc:
	defb 085h,0ebh,093h,0a7h,0cfh,0b4h,0feh,09eh,0a8h,09bh,03dh,03dh,02eh,030h,034h,0b1h
	defb 0ebh,0a0h,085h,0ebh,093h,0a7h,0cfh,0b4h,0e6h,02eh,03dh,0f8h,046h,0feh,03ah,019h
	defb 013h,016h,013h,022h,03dh,09eh,081h,087h,0aah,09bh,0c9h,0a8h,0a0h,053h,02ah,02ch
	defb 02fh,04eh,037h,0feh,026h,04dh,0e6h,0ffh
; BBF4h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bbf4:
	defb 085h,0b6h,0b0h,08ch,0a7h,000h,0e8h,01ah,016h,085h,0a8h,000h,09dh,0abh,081h,093h
	defb 0e9h,0feh,083h,0adh,0f8h,008h,0a7h,0b7h,090h,0ebh,0a0h,099h,081h,0b2h,082h,03dh
	defb 0beh,083h,0adh,0f8h,06fh,085h,0b6h,0b0h,08ch,0feh,0a7h,0e6h,02ch,030h,072h,044h
	defb 0e5h,03eh,039h,0f8h,034h,0e5h,03eh,039h,05fh,043h,04ch,0e5h,039h,044h,05dh,0f8h
	defb 067h,0feh,03ah,02bh,02ch,0e6h,002h,006h,08ah,081h,0f8h,003h,0f8h,02eh,0e5h,002h
	defb 02ah,026h,0e5h,002h,085h,0c5h,08dh,0a8h,0e6h,0ffh
; BC4Eh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bc4e:
	defb 0bfh,0aah,0ebh,090h,0feh,094h,08fh,0ebh,08bh,0d0h,053h,02ch,04eh,034h,0bfh,0aah
	defb 0ebh,090h,0e6h,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0feh,0bch,03dh,09eh,0ebh,087h
	defb 053h,0a2h,090h,0ebh,09bh,02fh,04eh,037h,026h,04dh,0e6h,08bh,0a5h,082h,09dh,082h
	defb 0feh,09dh,082h,03eh,09bh,0a1h,081h,0e6h,094h,08fh,0ebh,08bh,0d0h,03dh,03ah,029h
	defb 026h,053h,031h,04dh,0e6h,0ffh
; BC94h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bc94:
	defb 08ch,0c5h,0a9h,0ebh,000h,000h,0e8h,09fh,08dh,08ch,0e4h,08ch,0c5h,0a9h,0ebh,0e9h
	defb 0feh,0b4h,0a1h,090h,083h,0ebh,092h,0a8h,0e5h,016h,01ah,0aeh,08ch,051h,036h,02ah
	defb 071h,034h,086h,0d2h,082h,097h,0feh,0adh,08dh,081h,03dh,0a6h,0cfh,085h,0ebh,0f8h
	defb 06fh,08ch,0c5h,0a9h,0ebh,0e6h,085h,086h,0b1h,0adh,086h,0adh,038h,0feh,02ah,02ah
	defb 04eh,037h,026h,04dh,0e6h,081h,0aah,03eh,0a1h,08fh,0a7h,0cfh,087h,0b0h,0a9h,081h
	defb 05dh,0e6h,0ffh
; BCE7h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bce7:
	defb 085h,0ebh,0bch,0feh,0b3h,0adh,0b4h,0bdh,0ebh,0a6h,0adh,0bch,060h,08bh,0a5h,082h
	defb 02fh,04eh,037h,026h,04dh,013h,00dh,085h,0ebh,0feh,0bch,0e6h,0ffh
; BD04h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bd04:
	defb 0a9h,0cfh,0bch,0e4h,085h,0ebh,0bch,0feh,085h,0ebh,0bch,002h,02ah,04bh,004h,051h
	defb 0b8h,081h,0a5h,082h,031h,04dh,09eh,08ch,08fh,0ebh,0e4h,085h,0ebh,0feh,0bch,0e6h
	defb 0ffh
; BD25h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bd25:
	defb 0bfh,0a8h,0ebh,0e4h,085h,0ebh,0bch,0feh,085h,0ebh,0bch,005h,02ah,04bh,007h,051h
	defb 0b8h,081h,0a5h,082h,031h,04dh,09eh,08ch,08fh,0ebh,0e4h,085h,0ebh,0feh,0bch,0e6h
	defb 0ffh
; BD46h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bd46:
	defb 0b0h,0a7h,0ebh,0adh,0e4h,085h,0ebh,0bch,0feh,085h,0ebh,0bch,008h,02ah,04bh,00ah
	defb 051h,0b8h,081h,0a5h,082h,031h,04dh,09eh,08ch,08fh,0ebh,0e4h,085h,0ebh,0feh,0bch
	defb 0e6h,0ffh
; BD68h. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bd68:
	defb 00dh,0a9h,0ebh,08bh,0d2h,0adh,000h,000h,0e8h,00ch,002h,0a4h,095h,0cfh,093h,0e9h
	defb 0feh,08bh,0d2h,0cfh,093h,086h,0ebh,060h,08fh,081h,0a7h,0d2h,087h,03dh,085h,081h
	defb 09bh,087h,053h,060h,02bh,04dh,0feh,0afh,0d1h,082h,095h,087h,0e5h,0bfh,08fh,095h
	defb 087h,0e5h,099h,0a0h,083h,0cfh,0b0h,0e5h,091h,094h,09bh,0c9h,0feh,0cfh,08bh,0d1h
	defb 0e5h,090h,0d2h,089h,0a9h,0ebh,093h,0e5h,087h,0a6h,0cfh,085h,0ebh,051h,040h,02ch
	defb 045h,0e6h,0ffh
; BDBBh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_bdbb:
	defb 00dh,0a9h,0ebh,08bh,0d2h,0adh,000h,000h,0e8h,00ch,003h,0a4h,095h,0cfh,093h,0e9h
	defb 0feh,08bh,0d2h,0cfh,093h,086h,0ebh,060h,08fh,081h,0a7h,0d2h,087h,03dh,085h,081h
	defb 09bh,087h,053h,060h,02bh,04dh,0feh,09eh,0a1h,038h,09fh,0ebh,093h,0c1h,0ebh,0a8h
	defb 03dh,093h,09eh,093h,095h,0e5h,09eh,0a1h,038h,09bh,0a6h,0adh,0feh,087h,09bh,0a8h
	defb 093h,0e5h,0afh,0d1h,082h,095h,087h,03dh,0c7h,092h,093h,095h,051h,040h,02ch,045h
	defb 0e6h,0ffh
; BE0Dh. Text bytes for the box and blit code (glyph codes). This entry point runs to the next one; the grammar is not decoded.
text_be0d:
	defb 00dh,0a9h,0ebh,08bh,0d2h,0adh,000h,000h,0e8h,00ch,004h,0a4h,095h,0cfh,093h,0e9h
	defb 0feh,08bh,0d2h,0cfh,093h,086h,0ebh,060h,08fh,081h,0a7h,0d2h,087h,03dh,085h,081h
	defb 09bh,087h,053h,060h,02bh,04dh,0feh,08ch,0a6h,081h,08ch,099h,0a0h,0e5h,095h,0abh
	defb 093h,0a7h,038h,08bh,090h,0a1h,0adh,090h,0d2h,082h,0e5h,08ch,0feh,0c3h,0b1h,0cfh
	defb 092h,0c9h,0e5h,090h,0ebh,0b5h,0e5h,089h,0ebh,09ah,0ebh,051h,040h,02ch,045h,0e6h
	defb 0ffh,0ffh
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
