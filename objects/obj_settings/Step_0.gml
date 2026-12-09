if keyboard_check_pressed(vk_escape){
	audio_play_sound(snd_menu_move, 99, false);
	fade_to_room(rm_menu, 0.01);
	
} else if image_index = 0 and (keyboard_check_pressed(vk_enter) or keyboard_check_pressed(ord("Z"))){
	image_index = 1;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 1 and keyboard_check_pressed(ord("X")){
	image_index = 0;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 0 and keyboard_check_pressed(vk_down){
	image_index = 2;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 2 and (keyboard_check_pressed(vk_enter) or keyboard_check_pressed(ord("Z"))){
	image_index = 3;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 3 and keyboard_check_pressed(ord("X")){
	image_index = 2;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 2 and keyboard_check_pressed(vk_down){
	image_index = 4;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 2 and keyboard_check_pressed(vk_up){
	image_index = 0;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 4 and keyboard_check_pressed(vk_up){
	image_index = 2;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 4 and (keyboard_check_pressed(vk_enter) or keyboard_check_pressed(ord("Z"))){
	image_index = 5;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 5 and keyboard_check_pressed(ord("X")){
	image_index = 4;
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 5 and keyboard_check_pressed(vk_left){
	image_index = 6;	
	audio_play_sound(snd_menu_move, 99, false);
	
} else if image_index = 6 and keyboard_check_pressed(ord("X")){
	image_index = 4;
	audio_play_sound(snd_menu_move, 99, false);
	
} 