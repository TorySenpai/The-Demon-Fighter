if (instance_exists(obj_cutscene)) {
    exit;
}

// === ОТТАЛКИВАНИЕ НАЗАД ===
if (pushback_active) {
    // Двигаем к цели
    var _dx = pushback_target_x - x;
    var _dy = pushback_target_y - y;
    var _dist = point_distance(x, y, pushback_target_x, pushback_target_y);
    
    if (_dist <= pushback_speed) {
        // Дошли до цели
        x = pushback_target_x;
        y = pushback_target_y;
        pushback_active = false;
		image_speed = 0;
        image_index = 0;
    } else {
        // Выбираем спрайт по направлению движения
        if (abs(_dx) > abs(_dy)) {
            // Движение по горизонтали
            if (_dx > 0) {
                sprite_index = spr_priest_right;
            } else {
                sprite_index = spr_priest_left;
            }
        } else {
            // Движение по вертикали
            if (_dy > 0) {
                sprite_index = spr_priest_up;
            } else {
                sprite_index = spr_priest_down;
            }
        }
        
        // Включаем анимацию
        image_speed = 1;
        
        // Плавно двигаемся
        x += (_dx / _dist) * pushback_speed;
        y += (_dy / _dist) * pushback_speed;
    }
    exit;
}



// Если открыт диалог, выбор или читалка — останавливаем анимацию
if ((instance_exists(obj_dialog_box) && obj_dialog_box.active) || instance_exists(obj_choice) || instance_exists(obj_diary_reader)) {
    image_speed = 0;
    image_index = 0; // первый кадр спрайта (статичная поза)
}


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

////////////////////////////////////
if place_meeting(x+xspd, y, obj_test_wall2){
	xspd = 0;	
}
if place_meeting(x, y+yspd, obj_test_wall2){
	yspd = 0;	
}
////////////////////////////////////

if (can_move && !(instance_exists(obj_notification) && obj_notification.active)) {
	//Анимация
	if xspd > 0 {
		sprite_index = spr_priest_right;	
	} else if xspd < 0 {
		sprite_index = spr_priest_left;	
	} else if yspd > 0 {
		sprite_index = spr_priest_down;
	} else if yspd < 0 {
		sprite_index = spr_priest_up;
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


var _dialog_active = (instance_exists(obj_dialog_box) && obj_dialog_box.active);

// === ДВИЖЕНИЕ И АНИМАЦИИ (только если диалог не активен) ===
if (!_dialog_active) and (!global.menu_open) and (!global.inventory_open) and !(instance_exists(obj_notification) && obj_notification.active) and !(instance_exists(obj_choice)){
//бег
	if keyboard_check(ord("X")){
		move_spd = 2;
		image_speed = 2;
	} else {
		move_spd = 1;	
	}
}


// --- Поиск ближайшего интерактивного объекта ---
var _inst = instance_nearest(x, y, obj_interactable_parent);
if (_inst != noone && distance_to_object(_inst) <= interact_range) {
    nearby_obj = _inst;
} else {
    nearby_obj = noone;
}

// --- Взаимодействие (клавиша Z) ---
if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(ord("z"))) {
  if (!global.menu_open) and (!global.inventory_open)		
    // Если диалог уже открыт — переключаем страницу
	if (instance_exists(obj_diary_reader)) exit;
    if (instance_exists(obj_dialog_box) && obj_dialog_box.active) {
        dialog_next();
    } else {
        // Если рядом есть объект с диалогом — открываем
        if (nearby_obj != noone && variable_instance_exists(nearby_obj, "dialog_lines")) {
			// Если у объекта есть функция update_dialog — вызываем её
			if (variable_instance_exists(nearby_obj, "update_dialog")) {
		        nearby_obj.update_dialog();
		    }
            dialog_show(nearby_obj);
        }
    }
}


//отслеживание направления взгляда
if(sprite_index = spr_priest_down){
	facing_direction = 2
}
if(sprite_index = spr_priest_up){
	facing_direction = 3
}
if(sprite_index = spr_priest_right){
	facing_direction = 0
}
if(sprite_index = spr_priest_left){
	facing_direction = 1
}





if (keyboard_check_pressed(ord("C")) || keyboard_check_pressed(ord("c"))) {
	image_speed = 0;
    if (global.inventory_open) exit;
	if (_dialog_active) exit;
	if (instance_exists(obj_notification) && obj_notification.active) exit;
	if (instance_exists(obj_choice)) exit;
	if (instance_exists(obj_diary_reader)) exit;
    if (!global.menu_open) {
		audio_play_sound(snd_menu_move, 99, false);
        open_menu();
    } else {
        close_menu();
    }
}