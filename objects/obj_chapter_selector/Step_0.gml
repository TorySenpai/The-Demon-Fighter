if image_index = 0 and keyboard_check_pressed(vk_down) {
	image_index = 1
	audio_play_sound(snd_menu_move, 99, false)
	
} else if image_index = 1 and keyboard_check_pressed(vk_down) {
	image_index = 2
	audio_play_sound(snd_menu_move, 99, false)
} else if image_index = 2 and keyboard_check_pressed(vk_down) {
	image_index = 3
	audio_play_sound(snd_menu_move, 99, false)
} else if image_index = 3 and keyboard_check_pressed(vk_up) {
	image_index = 2
	audio_play_sound(snd_menu_move, 99, false)
} else if image_index = 2 and keyboard_check_pressed(vk_up) {
	image_index = 1
	audio_play_sound(snd_menu_move, 99, false)
} else if image_index = 1 and keyboard_check_pressed(vk_up) {
	image_index = 0
	audio_play_sound(snd_menu_move, 99, false)
} else if image_index = 0 and (keyboard_check_pressed(vk_enter) or keyboard_check_pressed(ord("Z"))){
	audio_play_sound(snd_chapter_start, 99, false);
	fade_to_room(rm_waiting_ch1, 0.015);	
}


if keyboard_check_pressed(vk_escape) or keyboard_check_pressed(ord("X")){
	fade_to_room(rm_menu, 0.01);
	audio_play_sound(snd_menu_move, 99, false);
}