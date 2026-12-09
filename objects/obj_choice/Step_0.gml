if (!active) exit;

// Навигация влево/вправо
if (keyboard_check_pressed(vk_left)) {
    selected = (selected - 1 + array_length(options)) % array_length(options);
    audio_play_sound(snd_menu_move, 1, false);
}
if (keyboard_check_pressed(vk_right)) {
    selected = (selected + 1) % array_length(options);
    audio_play_sound(snd_menu_move, 1, false);
}

// Подтверждение (Z)
if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(ord("z"))) {
    if (callback != -1) {
        callback(selected);
    }
    // Разблокируем игрока
    if (instance_exists(obj_player)) obj_player.can_move = true;
    active = false;
    instance_destroy();
}