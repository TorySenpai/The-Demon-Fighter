if image_index = 0 and keyboard_check_pressed(vk_left){
	image_index = 1;
	audio_play_sound(snd_menu_move, 99, false);
} else if image_index = 0 and keyboard_check_pressed(vk_right){
	image_index = 2;
	audio_play_sound(snd_menu_move, 99, false);
} else if image_index = 1 and keyboard_check_pressed(vk_right){
	image_index = 2;
	audio_play_sound(snd_menu_move, 99, false);
} else if image_index = 2 and keyboard_check_pressed(vk_left){
	image_index = 1;
	audio_play_sound(snd_menu_move, 99, false);	
}