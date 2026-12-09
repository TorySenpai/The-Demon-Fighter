surface = surface_create(room_width,100)

surface_set_target(surface)
surface_reset_target()

alarm[0] = 1
alarm[1] = 1


set_dialog_text = function(_text){
	text = _text
	display_text_length = 0
	text_length = string_length(text)
}

set_dialog_sprite = function(_sprite){
	sprite = _sprite
}

set_dialog = function(_text,_sprite = 0){
	set_dialog_text(_text)
	set_dialog_sprite(_sprite)
}


set_dialog("&WНаставник успел передать Андрею &NБлагословение, и приказал, чтобы он &Nотправился в &YЛогово Демонов &Wи &Nне дал им открыть портал в мир людей",false)