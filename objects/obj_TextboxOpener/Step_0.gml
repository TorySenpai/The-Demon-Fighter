if place_meeting(x,y,obj_test_player) and obj_test_player.can_move && (keyboard_check_pressed(vk_enter)) or (keyboard_check_pressed(ord("Z"))){
	var instantiated = instance_create_depth(0,0,-9998,obj_Textbox);
	instantiated.text = text;
}