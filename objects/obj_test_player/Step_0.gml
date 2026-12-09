right_key = keyboard_check(vk_right) or keyboard_check(ord("D"));
left_key = keyboard_check(vk_left) or keyboard_check(ord("A"));
up_key = keyboard_check(vk_up) or keyboard_check(ord("W"));
down_key = keyboard_check(vk_down) or keyboard_check(ord("S"));

//Движение
xspd = (right_key - left_key) * move_spd;
yspd = (down_key - up_key) * move_spd;

//Коллизия/столкновение
if place_meeting(x+xspd, y, obj_test_wall){
	xspd = 0;	
}
if place_meeting(x, y+yspd, obj_test_wall){
	yspd = 0;	
}

if(can_move){
	//Анимация
	if xspd > 0 {
		sprite_index = spr_player_test_right;	
	} else if xspd < 0 {
		sprite_index = spr_player_test_left;	
	} else if yspd > 0 {
		sprite_index = spr_player_test_down;
	} else if yspd < 0 {
		sprite_index = spr_player_test_up;
	}

	if(xspd != 0 or yspd != 0){
		image_speed = 1;	
	} else {
		image_speed = 0;
		image_index = 0;
	}

	x += xspd;
	y += yspd;
}

//бег
if keyboard_check(ord("X")){
	move_spd = 2;
	image_speed = 2;
} else {
	move_spd = 1;	
}