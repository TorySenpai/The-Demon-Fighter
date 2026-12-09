if (!active) exit;

var total_len = 0;
for (var i = 0; i < array_length(fragments); i++) {
    total_len += string_length(fragments[i].text);
}

if (visible_characters < total_len) {
    visible_characters += typing_speed;
    if (visible_characters > total_len) {
        visible_characters = total_len;
        full_text = true;
    }
} else {
    full_text = true;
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

// Закрытие по Z, когда текст допечатан
if (full_text && (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(ord("z")))) {
    active = false;
    instance_destroy();
}