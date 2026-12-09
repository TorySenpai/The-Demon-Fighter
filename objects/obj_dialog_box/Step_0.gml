// Если инвентарь открыт — не обрабатываем диалог
if (global.inventory_open) exit;
if (global.menu_open) exit;
if (instance_exists(obj_notification) && obj_notification.active) exit;

if (!active) exit;

if (array_length(lines) > 0 && current_line < array_length(lines)) {
    if (visible_characters < string_length(lines[current_line])) {
        visible_characters += typing_speed;
        if (visible_characters > string_length(lines[current_line])) {
            visible_characters = string_length(lines[current_line]);
            full_text = true;
        }
    } else {
        full_text = true;
    }
}

// Воспроизводим звук при добавлении нового символа
if (visible_characters != last_visible_characters) {
    if (visible_characters > 0) {
        var _sound = current_typing_sound;
        if (_sound == -1) _sound = default_typing_sound; // если не задан, используем дефолтный
        if (_sound != -1 && !audio_is_playing(_sound)) {
            audio_play_sound(_sound, 1, false);
        }
    }
    last_visible_characters = visible_characters;
}

//скип диалога
// Если диалог активен и текст ещё не допечатан
if (active && !full_text && array_length(lines) > 0 && current_line < array_length(lines)) {
    // Проверяем нажатие X (любой регистр)
    if (keyboard_check_pressed(ord("X")) || keyboard_check_pressed(ord("x"))) {
        // Мгновенно допечатываем текущую строку
        visible_characters = string_length(lines[current_line]);
        full_text = true;
        // Здесь можно добавить звук, если хочешь
        // audio_play_sound(snd_skip, 1, false);
    }
}