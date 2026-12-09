if (global.menu_open) {
    // Плавно увеличиваем до целевых значений
    menu_top_offset = min(menu_top_offset + anim_speed, target_top);
    menu_bottom_offset = min(menu_bottom_offset + anim_speed, target_bottom);
} else {
    // Плавно уменьшаем до нуля
    menu_top_offset = max(menu_top_offset - anim_speed, 0);
    menu_bottom_offset = max(menu_bottom_offset - anim_speed, 0);
}



if (!global.menu_open) exit;

if (instance_exists(obj_player)) obj_player.can_move = false;

// Навигация по разделам (влево/вправо)
if (keyboard_check_pressed(vk_left)) {
    global.menu_selected = (global.menu_selected - 1 + array_length(global.menu_sections)) % array_length(global.menu_sections);
    audio_play_sound(snd_menu_move, 1, false);
}
if (keyboard_check_pressed(vk_right)) {
    global.menu_selected = (global.menu_selected + 1) % array_length(global.menu_sections);
    audio_play_sound(snd_menu_move, 1, false);
}

// Выбор раздела (Z или Enter)
if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
    var _section = global.menu_sections[global.menu_selected];
    switch (_section.name) {
        case "Вещи":
			close_menu();
			open_items_screen();
			break;
		case "Экипировка":
			close_menu();
			open_equip_screen();
			break;
        case "Молитвы":
            // пока заглушка
            show_debug_message("Молитвы");
            break;
        case "Настройки":
            // пока заглушка
            show_debug_message("Настройки");
            break;
    }
}