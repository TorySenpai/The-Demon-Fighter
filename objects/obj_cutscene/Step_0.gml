if (player == noone || !instance_exists(player)) {
    instance_destroy();
    exit;
}

if (phase == 0 || phase == 1 || phase == 6) {
    player.sprite_index = spr_priest_down;
    player.image_speed = 1;
} else {
    player.image_speed = 0;
    player.image_index = 0;
}

// === ФАЗА 0: темнеем и идём вниз (в храме) ===
if (phase == 0) {
    player.y += move_speed;
    alpha = min(alpha + fade_speed, 1);
    
    if (alpha >= 1) {
        room_goto(rm_kingdom); // замени на свою комнату
        phase = 1;
        pause_timer = 5; // пауза 5 кадров после перехода
        exit; // выходим, чтобы не выполнять остальное в этом кадре
    }
}

// === ФАЗА 1: осветление и движение вниз (в новой комнате) ===
else if (phase == 1) {
    if (pause_timer > 0) {
        pause_timer--;
        exit;
    }
    
	// Создаём стражников
	if (!instance_exists(obj_swordsman)) {
	    guard_sword = instance_create_depth(318, 435, 0, obj_swordsman); // ← замени координаты на свои
	    guard_sword.image_speed = 0;
	    guard_sword.image_index = 0;
	}
	if (!instance_exists(obj_spearman)) {
	    guard_spear = instance_create_depth(361, 435, 0, obj_spearman); // ← замени координаты на свои
	    guard_spear.image_speed = 0;
	    guard_spear.image_index = 0;
	}
    
    player.y += move_speed;
    alpha = max(alpha - fade_speed, 0);
    
    if (alpha <= 0) {
        // Останавливаем игрока, начинаем паузу перед диалогом
        player.image_speed = 0;
        player.image_index = 0;
        phase = 2;
        wait_timer = 0;
    }
}

// === ФАЗА 2: пауза 2 секунды, чтобы игрок рассмотрел стражников ===
else if (phase == 2) {
    wait_timer++;
    if (wait_timer >= wait_duration) {
        phase = 3; // начинаем диалог
        dialog_active = true;
        current_line = 0;
        visible_characters = 0;
        full_text = false;
        typing_counter = 0;
        last_visible_characters = 0;
    }
}

// === ФАЗА 3: диалог стражников ===
else if (phase == 3) {
    var _line = dialog_lines[current_line];
    var _text = _line.text;
    
    // Печать
    if (visible_characters < string_length(_text)) {
        typing_counter++;
        if (typing_counter >= typing_delay) {
            typing_counter = 0;
            visible_characters++;
            
			var _sound = variable_struct_exists(_line, "sound") ? _line.sound : snd_typing;
            if (!audio_is_playing(_sound)) {
                audio_play_sound(_sound, 1, false);
            }
        }
    } else {
        full_text = true;
    }
    
    // Скип по X
    if (keyboard_check_pressed(ord("X")) || keyboard_check_pressed(ord("x"))) {
        if (!full_text) {
            visible_characters = string_length(_text);
            full_text = true;
        }
    }
    
    // Продолжение по Z
    if (full_text && (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(ord("z")))) {
        if (current_line < array_length(dialog_lines) - 1) {
            current_line++;
            visible_characters = 0;
            full_text = false;
            typing_counter = 0;
            last_visible_characters = 0;
        } else {
            dialog_active = false;
            phase = 4; // после диалога
        }
    }
}

// === ФАЗА 4: стражники поднимаются вверх ===
else if (phase == 4) {
    var _both_done = true;
    
    if (guard_sword != noone && instance_exists(guard_sword)) {
        if (guard_sword.y > guard_target_y) {
            guard_sword.y -= guard_move_speed;
            guard_sword.image_speed = 1;
            _both_done = false;
        } else {
            guard_sword.image_speed = 0;
            guard_sword.image_index = 0;
        }
    }
    
    if (guard_spear != noone && instance_exists(guard_spear)) {
        if (guard_spear.y > guard_target_y) {
            guard_spear.y -= guard_move_speed;
            guard_spear.image_speed = 1;
            _both_done = false;
        } else {
            guard_spear.image_speed = 0;
            guard_spear.image_index = 0;
        }
    }
    
    if (_both_done) {
        // Меняем спрайты на "стоящих лицом к Андрею"
        if (guard_sword != noone && instance_exists(guard_sword)) {
            guard_sword.sprite_index = spr_swordsman_down;
            guard_sword.image_speed = 0;
            guard_sword.image_index = 0;
        }
        if (guard_spear != noone && instance_exists(guard_spear)) {
            guard_spear.sprite_index = spr_spearman_down;
            guard_spear.image_speed = 0;
            guard_spear.image_index = 0;
        }
        swap_timer = 0;
        phase = 5;
    }
}

// === ФАЗА 5: пауза 2 секунды ===
else if (phase == 5) {
    swap_timer++;
    if (swap_timer >= swap_duration) {
        phase = 6;
    }
}

// === ФАЗА 6: все идут вниз, экран темнеет ===
else if (phase == 6) {
    player.sprite_index = spr_priest_down;
    player.image_speed = 1;
    player.y += move_speed_down;
    
    if (guard_sword != noone && instance_exists(guard_sword)) {
        guard_sword.sprite_index = spr_swordsman_down;
        guard_sword.image_speed = 1;
        guard_sword.y += move_speed_down;
    }
    if (guard_spear != noone && instance_exists(guard_spear)) {
        guard_spear.sprite_index = spr_spearman_down;
        guard_spear.image_speed = 1;
        guard_spear.y += move_speed_down;
    }
    
    alpha = min(alpha + fade_speed_down, 1);
    
    if (alpha >= 1) {
        // Полностью стемнело — останавливаем движение и запускаем паузу
        if (guard_sword != noone && instance_exists(guard_sword)) {
            guard_sword.image_speed = 0;
            guard_sword.image_index = 0;
        }
        if (guard_spear != noone && instance_exists(guard_spear)) {
            guard_spear.image_speed = 0;
            guard_spear.image_index = 0;
        }
        player.image_speed = 0;
        player.image_index = 0;
        
        fade_pause_timer = 0;
        phase = 6.5; // пауза перед вторым диалогом
    }
}

// === ФАЗА 6.5: пауза 1 секунда после затемнения ===
else if (phase == 6.5) {
    fade_pause_timer++;
    if (fade_pause_timer >= fade_pause_duration) {
        // Запускаем второй диалог
        dialog_lines = dialog_lines_2;
        current_line = 0;
        visible_characters = 0;
        full_text = false;
        typing_counter = 0;
        last_visible_characters = 0;
        dialog_active = true;
        phase = 7;
    }
}


// === ФАЗА 7: второй диалог ===
else if (phase == 7) {
    var _line = dialog_lines[current_line];
    var _text = _line.text;
    
    if (visible_characters < string_length(_text)) {
        typing_counter++;
        if (typing_counter >= typing_delay) {
            typing_counter = 0;
            visible_characters++;
			
            var _sound = variable_struct_exists(_line, "sound") ? _line.sound : snd_typing;
            if (!audio_is_playing(_sound)) {
                audio_play_sound(_sound, 1, false);
            }
        }
    } else {
        full_text = true;
    }
    
    if (keyboard_check_pressed(ord("X")) || keyboard_check_pressed(ord("x"))) {
        if (!full_text) {
            visible_characters = string_length(_text);
            full_text = true;
        }
    }
    
    if (full_text && (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(ord("z")))) {
        if (current_line < array_length(dialog_lines) - 1) {
            current_line++;
            visible_characters = 0;
            full_text = false;
            typing_counter = 0;
            last_visible_characters = 0;
        } else {
            dialog_active = false;
            phase = 8; // следующий шаг
        }
    }
}

// === ФАЗА 8: переход в тюрьму ===
else if (phase == 8) {

    // Запоминаем расположение стражников относительно Андрея
    var _sword_offset_x = 0;
    var _sword_offset_y = 0;
    var _spear_offset_x = 0;
    var _spear_offset_y = 0;

    if (guard_sword != noone && instance_exists(guard_sword)) {
        _sword_offset_x = guard_sword.x - player.x;
        _sword_offset_y = guard_sword.y - player.y;
    }

    if (guard_spear != noone && instance_exists(guard_spear)) {
        _spear_offset_x = guard_spear.x - player.x;
        _spear_offset_y = guard_spear.y - player.y;
    }

    // Перемещаем Андрея в нужную точку новой комнаты
    player.x = 320;
    player.y = 20;

    player.persistent = true;
    player.can_move = false;
    player.sprite_index = spr_priest_down;
    player.image_speed = 0;
    player.image_index = 0;

    // Перемещаем мечника, сохраняя расстояние до Андрея
    if (guard_sword != noone && instance_exists(guard_sword)) {
        guard_sword.x = player.x + _sword_offset_x;
        guard_sword.y = player.y + _sword_offset_y;

        guard_sword.persistent = true;
        guard_sword.image_speed = 0;
        guard_sword.image_index = 0;
    }

    // Перемещаем копейщика, сохраняя расстояние до Андрея
    if (guard_spear != noone && instance_exists(guard_spear)) {
        guard_spear.x = player.x + _spear_offset_x;
        guard_spear.y = player.y + _spear_offset_y;

        guard_spear.persistent = true;
        guard_spear.image_speed = 0;
        guard_spear.image_index = 0;
    }

    phase = 9;
    room_goto(rm_jail);
    exit;
}


// === ФАЗА 9: движение в тюрьме и осветление экрана ===
else if (phase == 9) {

    // Андрей продолжает идти вниз
    player.sprite_index = spr_priest_down;
    player.image_speed = 1;
    player.y += move_speed_down;

    // Мечник продолжает идти вниз
    if (guard_sword != noone && instance_exists(guard_sword)) {
        guard_sword.sprite_index = spr_swordsman_down;
        guard_sword.image_speed = 1;
        guard_sword.y += move_speed_down;
    }

    // Копейщик продолжает идти вниз
    if (guard_spear != noone && instance_exists(guard_spear)) {
        guard_spear.sprite_index = spr_spearman_down;
        guard_spear.image_speed = 1;
        guard_spear.y += move_speed_down;
    }

    // Постепенно осветляем экран
    alpha = max(alpha - fade_in_speed, 0);

    // Когда экран полностью осветлился
    if (alpha <= 0) {

        // Останавливаем Андрея
        player.image_speed = 0;
        player.image_index = 0;

        // Останавливаем мечника
        if (guard_sword != noone && instance_exists(guard_sword)) {
            guard_sword.image_speed = 0;
            guard_sword.image_index = 0;
            guard_sword.persistent = false;
        }

        // Останавливаем копейщика
        if (guard_spear != noone && instance_exists(guard_spear)) {
            guard_spear.image_speed = 0;
            guard_spear.image_index = 0;
            guard_spear.persistent = false;
        }

        // Катсцена дошла до следующего этапа
        phase = 10;
    }
}