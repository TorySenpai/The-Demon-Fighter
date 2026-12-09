draw_set_font(fnt_flowey)
draw_set_color(c_white)

if sprite != 0{
	var _x = 80
} else{
	var _x = 100
}
var _y = 520
var _font = font_get_info(draw_get_font())
var _offset = 0
var _tag_count = 0
var _line = 0

for (var i = 1; i <= min(display_text_length + _tag_count,text_length); i++){
	var _char = string_char_at(text,i)
	if _char == "&"{
		switch string_char_at(text,i + 1){
			case "Y":
			    draw_set_color(c_yellow)
			break
			case "G":
			    draw_set_color(c_green)
			break
			case "W":
			    draw_set_color(c_white)
			break
			case "N":
			    _offset+=2000
			break
		}
		i++
		_tag_count+=2
		continue
	}
	if _x + _offset > 1000{
		_line +=30
		_offset = 0
	}
	draw_text(_x + _offset,_y + _line,_char)
	if _char != ""{
		_offset += _font.glyphs[$ _char].shift + _font.glyphs[$ _char].offset
	}
}
if sprite != 0{
	draw_sprite(sprite,sprite_animation mod 2,_x - sprite_get_width(sprite) - 10,_y + 10)
}