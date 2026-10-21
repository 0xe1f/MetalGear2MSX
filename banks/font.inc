; Dialogue font for text "...". tile_blit copies an 8 by 8 glyph from page 3:
; the low 5 bits of the tile are the column, the high 3 bits the row.
; glyph_rows paints that page from the 1bpp sheets in bank 2E, and the kanji
; sheet glyphs_badb in bank 2C (reached by an F8h byte plus the kanji index).
;   00h blank (a space). 01h-0Ah digits. 0Bh-24h A-Z. 25h-75h hiragana.
;   80h-D3h katakana. E0h-E9h and EBh punctuation. 76h-7Fh and D4h-DFh are
;   macro codes, not glyphs, so they stay defb.
; The box controls, read by byte_fe, byte_fd, byte_fc, byte_fb and byte_ff:
newline:   equ 0feh        ; next row
wait_key:  equ 0fdh        ; wait for a key, clear the box, continue
wait_type: equ 0fch        ; the same, and a type byte may follow
end_key:   equ 0fbh        ; wait for a key, then close the box
end_delay: equ 0ffh        ; close the box after a delay
kanji:     equ 0f8h        ; the next byte indexes glyphs_badb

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
	function emit_text()
	  local s = sj.get_define("mg_text")
	  if s:sub(1,1) == '"' and s:sub(-1) == '"' then s = s:sub(2, -2) end
	  for _, cp in utf8.codes(s) do
	    local tile = font[cp]
	    if tile == nil then sj.error("no dialogue tile") return end
	    sj.add_byte(tile)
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
