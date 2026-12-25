; Dialogue font for text "...". tile_blit copies an 8 by 8 glyph from page 3:
; the low 5 bits of the tile are the column, the high 3 bits the row.
; glyph_rows paints that page from the 1bpp sheets in bank 2E, and the 128
; kanji glyphs_kanji in bank 2C. A kanji in a string emits F8h and its index.
;   00h blank (a space). 01h-0Ah digits. 0Bh-24h A-Z. 25h-75h hiragana.
;   80h-D3h katakana. E0h-E9h and EBh punctuation.
; The box controls, read by text_newline, text_next_page, text_next_box, text_end_key and text_end:
newline:   equ 0feh        ; next row
wait_key:  equ 0fdh        ; wait for a key, clear the box, continue
wait_type: equ 0fch        ; the same, and a type byte may follow
end_key:   equ 0fbh        ; wait for a key, then close the box
end_delay: equ 0ffh        ; close the box after a delay
kanji:     equ 0f8h        ; the next byte indexes glyphs_kanji
; A text may open with a type byte below 4. None, or a byte of 4 or more, is
; the medium speed (the engine's type 4, a wait of 2).
type_fast: equ 002h        ; type 2, fast (a wait of 1)
type_slow: equ 003h        ; type 3, slow (a wait of 4)
; Speaker ids. fill_text_box stores the byte after the type at speaker_id, and portrait_id picks the portrait from it.
; The same byte inside a script prints that name from speaker_names.
speaker_snake:       equ 076h        ; SNAKE
speaker_campbell:    equ 077h        ; Roy Kyanbel (Campbell)
speaker_holly:       equ 078h        ; Horry (Holly) White
speaker_miller:      equ 079h        ; McDonnell Miller
speaker_norden:      equ 07ah        ; Yozev Norden
speaker_kessler:     equ 07bh        ; George Kessler
speaker_natasha:     equ 07ch        ; Natasha Marcova
speaker_marv:        equ 07dh        ; Kio Marv
speaker_petro:       equ 07eh        ; Dr. Pettrovich
speaker_grey_fox:    equ 07fh        ; Grey Fox
speaker_big_boss:    equ 0d4h        ; Big Boss
speaker_black_color: equ 0d5h        ; Black Color
speaker_cop:         equ 0d6h        ; COP (unused)
speaker_running_man: equ 0d7h        ; Running Man
speaker_red_blaster: equ 0d8h        ; Red Blaster
speaker_ultrabox:    equ 0d9h        ; Ultrabox
speaker_predator:    equ 0dah        ; Predator
speaker_pilot:       equ 0dbh        ; Helicopter pilot
speaker_child:       equ 0dch        ; a child
speaker_soldier:     equ 0ddh        ; a soldier (unused)
speaker_nameless:    equ 0deh        ; no name is printed

	DEFINE mg_text 0

	LUA ALLPASS
	font = {}
	local function add(s, base)
	  local n = 0
	  for _, cp in utf8.codes(s) do
	    font[cp] = base + n
	    n = n + 1
	  end
	end
	add(" 0123456789", 0)
	add("ABCDEFGHIJKLMNOPQRSTUVWXYZ", 0x0B)
	add("あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんがぎぐげござじずぜぞだぢづでどばびぶべぼぱぴぷぺぽぁぃぅぇぉっゃゅょゎ", 0x25)
	add("アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンガギグゲゴザジズゼゾダヂヅデドバビブベボヴパピプペポァィゥェォヵヶッャュョヮ", 0x80)
	font[utf8.codepoint("！")] = 0xE0
	font[utf8.codepoint("？")] = 0xE1
	font[utf8.codepoint("「")] = 0xE2
	font[utf8.codepoint("」")] = 0xE3
	font[utf8.codepoint("。")] = 0xE4
	font[utf8.codepoint("、")] = 0xE5
	font[utf8.codepoint("・")] = 0xE6
	font[utf8.codepoint("（")] = 0xE8
	font[utf8.codepoint("）")] = 0xE9
	font[utf8.codepoint("ー")] = 0xEB
	kanji = {}
	local function addk(s)
	  local n = 0
	  for _, cp in utf8.codes(s) do
	    kanji[cp] = n
	    n = n + 1
	  end
	end
	addk("左供意以右央音下化火画会界外各学分危兵気救基軍計見言者合今園空作止私司士死次事自時治室社収所上場出心真身水世西制生政戦潜専子前全狙足多体大地中注的入東道将得内男南女人年博小発動表同武部物文歩保方法北味民命名目直間門夜野有容用来絡本理力当立略令冷恋連路通氷安")
	function emit_text()
	  local s = sj.get_define("mg_text")
	  if s:sub(1,1) == '"' and s:sub(-1) == '"' then s = s:sub(2, -2) end
	  for _, cp in utf8.codes(s) do
	    local k = kanji[cp]
	    if k ~= nil then
	      sj.add_byte(0xF8)
	      sj.add_byte(k)
	    else
	      local tile = font[cp]
	      if tile == nil then sj.error("no dialogue tile") return end
	      sj.add_byte(tile)
	    end
	  end
	end
	ENDLUA

	MACRO text s
	UNDEFINE mg_text
	DEFINE mg_text s
	LUA ALLPASS
	emit_text()
	ENDLUA
	ENDM
