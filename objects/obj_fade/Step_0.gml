if (!fading) exit;

// Обновляем альфу в зависимости от режима
if (mode == 0) { // Затемнение
    alpha = min(alpha + speed, 1);
    if (alpha >= 1) {
        // Достигли полной черноты — меняем комнату
        if (!room_changed && target_room != noone) {
            room_changed = true;
            // Закрываем диалог и инвентарь, если они открыты
            if (instance_exists(obj_dialog_box)) {
                obj_dialog_box.active = false;
                obj_dialog_box.inventory_mode = false;
            }
            global.inventory_open = false;
            // Разблокируем игрока (на всякий случай)
            if (instance_exists(obj_player)) obj_player.can_move = true;
            // Переключаем комнату
            room_goto(target_room);
        }
        // После смены комнаты переключаем режим на осветление
        mode = 1;
        // Сбрасываем room_changed для следующей комнаты (но он уже не нужен)
    }
} else { // Осветление
    alpha = max(alpha - speed, 0);
    if (alpha <= 0) {
        // Закончили переход
        fading = false;
        // Уничтожаем объект, чтобы не мешал
        instance_destroy();
    }
}