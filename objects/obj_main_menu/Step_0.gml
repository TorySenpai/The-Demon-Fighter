if image_index = 0 and (keyboard_check_pressed(vk_enter) or keyboard_check_pressed(ord("Z"))){
	audio_play_sound(snd_menu_move, 120, false);
	fade_to_room(rm_chapter_selector, 0.01); // замени на имя нужной комнаты
} else if image_index = 0 and (keyboard_check_pressed(vk_down)){
	image_index = 1;
	audio_play_sound(snd_menu_move, 120, false);
} else if image_index = 1 and (keyboard_check_pressed(vk_down)){
	image_index = 2;
	audio_play_sound(snd_menu_move, 120, false);
} else if image_index = 1 and (keyboard_check_pressed(vk_enter) or keyboard_check_pressed(ord("Z"))){
	audio_play_sound(snd_menu_move, 120, false);
	fade_to_room(rm_settings, 0.01)
} else if image_index = 2 and (keyboard_check_pressed(vk_up)){
	image_index = 1;
	audio_play_sound(snd_menu_move, 120, false);
} else if image_index = 1 and (keyboard_check_pressed(vk_up)){
	image_index = 0;
	audio_play_sound(snd_menu_move, 120, false);
} else if image_index = 2 and (keyboard_check_pressed(vk_enter) or keyboard_check_pressed(ord("Z"))){
	game_end()
}