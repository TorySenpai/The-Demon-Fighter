if (done) exit;

// Определяем текущий текст и звук
var _text = "";
var _sound = -1;
if (current_phase == 0) {
    _text = records[current_record].title;
    _sound = records[current_record].title_sound;
} else {
    _text = records[current_record].lines[current_line];
    _sound = records[current_record].text_sound;
}

// === ПЕЧАТЬ С ЗАДЕРЖКОЙ (1 символ за раз) ===
if (visible_characters < string_length(_text)) {
    typing_counter++;
    if (typing_counter >= typing_delay) {
        typing_counter = 0;
        visible_characters++;
        
        // Звук для каждого символа — только если предыдущий уже закончился
        if (_sound != -1 && !audio_is_playing(_sound)) {
            audio_play_sound(_sound, 1, false);
        }
        
        if (visible_characters >= string_length(_text)) {
            full_text = true;
        }
    }
} else {
    full_text = true;
}

// === ПЕРЕХОД ПО Z ===
if (full_text && (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(ord("z")))) {
    if (current_phase == 0) {
        current_phase = 1;
        visible_characters = 0;
        full_text = false;
        typing_counter = 0;
    } else {
        if (current_line < array_length(records[current_record].lines) - 1) {
            current_line++;
            visible_characters = 0;
            full_text = false;
            typing_counter = 0;
        } else {
            if (current_record < array_length(records) - 1) {
                current_record++;
                current_line = 0;
                current_phase = 0;
                visible_characters = 0;
                full_text = false;
                typing_counter = 0;
            } else {
                global.diary_read = true;
                done = true;
                instance_destroy();
            }
        }
    }
}