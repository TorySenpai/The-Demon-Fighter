// Если выход запрещён глобально — сбрасываем и выходим
if (!global.quit_allowed) {
    if (quit_active) {
        quit_active = false;
        quit_timer = 0;
        quit_progress = 0;
        anim_frame = 0;
    }
    exit;
}

// Проверяем диалог и инвентарь
var _dialog_active = (instance_exists(obj_dialog_box) && obj_dialog_box.active);
var _inventory_open = global.inventory_open;

if (_dialog_active || _inventory_open) {
    if (quit_active) {
        quit_active = false;
        quit_timer = 0;
        quit_progress = 0;
        anim_frame = 0;
    }
    exit;
}

// Удержание Escape
var _escape_held = keyboard_check(vk_escape);
if (_escape_held) {
    quit_timer += delta_time / 1000000;
    quit_active = true;
    quit_progress = min(quit_timer / quit_hold_time, 1);
    
    // Обновляем анимацию (кадры в секунду)
    anim_frame += anim_speed * delta_time / 1000000;
    // Если спрайт имеет несколько кадров, зацикливаем
    if (indicator_sprite != -1) {
        var _total_frames = sprite_get_number(indicator_sprite);
        if (_total_frames > 1) {
            anim_frame = anim_frame % _total_frames;
        } else {
            anim_frame = 0;
        }
    }
    
    if (quit_timer >= quit_hold_time) {
        game_end();
    }
} else {
    if (quit_active) {
        quit_active = false;
        quit_timer = 0;
        quit_progress = 0;
        anim_frame = 0;
    }
}