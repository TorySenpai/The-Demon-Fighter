/// @function dialog_show(source_obj)
/// Показывает диалог от указанного объекта
function dialog_show(source_obj) {
    // Проверка: есть ли у объекта диалог
    if (!variable_instance_exists(source_obj, "dialog_lines") || array_length(source_obj.dialog_lines) == 0) {
        show_debug_message("Ошибка: у объекта " + object_get_name(source_obj.object_index) + " нет диалоговых строк");
        return;
    }
    
    var _box = instance_find(obj_dialog_box, 0);
    if (_box == noone) {
        show_debug_message("Ошибка: obj_dialog_box не найден в комнате!");
        return;
    }
    
    // Заполняем данные
    _box.lines = source_obj.dialog_lines;
    _box.speaker_name = source_obj.dialog_name;
    _box.speaker_icon = source_obj.dialog_icon;
    _box.target_obj = source_obj;
    _box.current_line = 0;
    _box.visible_characters = 0;
    _box.full_text = false;
    _box.active = true;
    
	
	// Передаём звук печати (если у объекта есть переменная typing_sound)
    if (variable_instance_exists(source_obj, "typing_sound")) {
        _box.current_typing_sound = source_obj.typing_sound;
    } else {
        _box.current_typing_sound = -1; // или default
    }
	
    // Блокируем игрока
    if (instance_exists(obj_player)) {
        obj_player.can_move = false;
    }
}

/// @function dialog_next()
/// Переход к следующей странице или закрытие диалога
function dialog_next() {
    var _box = instance_find(obj_dialog_box, 0);
    if (_box == noone || !_box.active) return;
    
    if (_box.full_text) {
        if (_box.current_line < array_length(_box.lines) - 1) {
            // Следующая страница
            _box.current_line++;
            _box.visible_characters = 0;
            _box.full_text = false;
        } else {
            // Диалог завершён
            var _target = _box.target_obj;
            _box.active = false;
            _box.lines = [];
            _box.speaker_name = "";
            _box.target_obj = noone;
            
            // Разблокируем игрока
            if (instance_exists(obj_player)) {
                obj_player.can_move = true;
            }
            
            // Если у целевого объекта есть функция завершения — вызываем
            if (_target != noone && variable_instance_exists(_target, "dialog_finish")) {
                _target.dialog_finish();
            }
        }
    }
}