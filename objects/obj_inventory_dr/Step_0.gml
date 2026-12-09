if (!global.inventory_open) exit;
if (instance_exists(obj_player)) obj_player.can_move = false;

// === ЭКРАН ПРЕДМЕТОВ ===
if (global.inv_screen == 0) {
    var _count = array_length(global.inventory_items);
    
    // Навигация по списку предметов (только в режиме просмотра)
    if (global.inv_mode == 0) {
        if (keyboard_check_pressed(vk_up)) {
            global.inv_selected = max(0, global.inv_selected - 1);
            audio_play_sound(snd_menu_move, 1, false);
        }
        if (keyboard_check_pressed(vk_down)) {
            global.inv_selected = min(max(0, _count - 1), global.inv_selected + 1);
            audio_play_sound(snd_menu_move, 1, false);
        }
    }
    
    // Выбор предмета (Z)
    if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
        if (_count > 0) {
            if (global.inv_mode == 0) {
                global.inv_mode = 1;
                global.inv_action = 0;
                audio_play_sound(snd_menu_move, 1, false);
            } else {
                // Выполнение действия
                switch (global.inv_action) {
				    case 0: // Использовать
				        use_consumable(global.inv_selected);
				        global.inv_mode = 0;
				        break;
					case 1:
					    if (_count > 0) {
					        var _item_name = global.inventory_items[global.inv_selected].name;
					        if (_item_name == "Стеклянный ключ") {
					            // Показываем уведомление
					            show_notification("* Совесть не даёт вам это сделать.");
					            // Закрываем инвентарь и меню (без возврата в меню)
					            close_inventory_without_menu();
					            // Сбрасываем режим выбора
					            global.inv_mode = 0;
					        } else {
					            // Обычное удаление
					            array_delete(global.inventory_items, global.inv_selected, 1);
					            if (global.inv_selected >= array_length(global.inventory_items)) {
					                global.inv_selected = max(0, array_length(global.inventory_items) - 1);
					            }
					            global.inv_mode = 0;
					            audio_play_sound(snd_menu_move, 1, false);
					        }
					    }
					    break;
				}
            }
        }
    }
    
    // Отмена (X или Escape)
    if (keyboard_check_pressed(ord("X")) || keyboard_check_pressed(ord("x")) || keyboard_check_pressed(vk_escape)) {
        if (global.inv_mode == 1) {
            global.inv_mode = 0;
            audio_play_sound(snd_menu_move, 1, false);
        } else {
            close_inventory();
        }
    }
    
    // Навигация по действиям (горизонтальная) при активном выборе
	if (global.inv_mode == 1) {
	    if (keyboard_check_pressed(vk_left)) {
	        global.inv_action = (global.inv_action - 1 + 2) % 2; // теперь 2 действия
	        audio_play_sound(snd_menu_move, 1, false);
	    }
	    if (keyboard_check_pressed(vk_right)) {
	        global.inv_action = (global.inv_action + 1) % 2;
	        audio_play_sound(snd_menu_move, 1, false);
	    }
	}
}

// === ЭКРАН ЭКИПИРОВКИ ===
else if (global.inv_screen == 1) {
    var _slot_count = 3;
    var _item_count = array_length(global.equipment_items);
    var _total = _slot_count + _item_count;
    
    // =========================================================
    // РЕЖИМ ПРОСМОТРА СЛОТОВ (equip_mode == 0)
    // =========================================================
    if (global.equip_mode == 0) {
        // Защита: если выделение вышло за пределы слотов — сбросить на 0
        if (global.equip_selected > 2) global.equip_selected = 0;
        
        // Навигация только по слотам (0..2)
        if (keyboard_check_pressed(vk_up)) {
            global.equip_selected = max(0, global.equip_selected - 1);
            audio_play_sound(snd_menu_move, 1, false);
        }
        if (keyboard_check_pressed(vk_down)) {
            global.equip_selected = min(_slot_count - 1, global.equip_selected + 1);
            audio_play_sound(snd_menu_move, 1, false);
        }
        
        // Действие Z на слоте
        if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
            var _slot_index = global.equip_selected;
            var _slot_keys = ["weapon", "armor1", "armor2"];
            var _slot_key = _slot_keys[_slot_index];
            var _item = global.equipment[$ _slot_key];
            
            if (_item != -1) {
                // Слот занят — снимаем
                unequip_slot(_slot_index);
                audio_play_sound(snd_menu_move, 1, false);
                // Остаёмся в режиме просмотра
            } else {
                // Слот пуст — переходим в режим выбора предмета
                global.equip_mode = 1;
                global.equip_slot_selected = _slot_index;
                // Определяем тип слота
                var _slot_type = (_slot_index == 0) ? "weapon" : "armor";
                // Ищем первый подходящий предмет в списке
                var _found = false;
                for (var i = 0; i < _item_count; i++) {
                    if (global.equipment_items[i].type == _slot_type) {
                        global.equip_selected = _slot_count + i; // индекс в общем списке
                        _found = true;
                        break;
                    }
                }
                if (!_found) {
                    // Если нет подходящих, остаёмся на том же слоте
                    global.equip_selected = _slot_index;
                }
                audio_play_sound(snd_menu_move, 1, false);
            }
        }
        
        // Отмена (X или Escape)
        if (keyboard_check_pressed(ord("X")) || keyboard_check_pressed(ord("x")) || keyboard_check_pressed(vk_escape)) {
            close_inventory();
        }
    }
    
    // =========================================================
    // РЕЖИМ ВЫБОРА ПРЕДМЕТА (equip_mode == 1)
    // =========================================================
    else if (global.equip_mode == 1) {
        var _slot_type = (global.equip_slot_selected == 0) ? "weapon" : "armor";
        var _valid_indices = [];
        // Собираем индексы предметов подходящего типа
        for (var i = 0; i < _item_count; i++) {
            if (global.equipment_items[i].type == _slot_type) {
                array_push(_valid_indices, i);
            }
        }
        var _valid_count = array_length(_valid_indices);
        
        // Навигация по подходящим предметам
        if (keyboard_check_pressed(vk_up)) {
            var _cur_idx = global.equip_selected - _slot_count;
            var _pos = -1;
            for (var i = 0; i < _valid_count; i++) {
                if (_valid_indices[i] == _cur_idx) { _pos = i; break; }
            }
            if (_pos == -1) _pos = 0;
            _pos = (_pos - 1 + _valid_count) % _valid_count;
            global.equip_selected = _slot_count + _valid_indices[_pos];
            audio_play_sound(snd_menu_move, 1, false);
        }
        if (keyboard_check_pressed(vk_down)) {
            var _cur_idx = global.equip_selected - _slot_count;
            var _pos = -1;
            for (var i = 0; i < _valid_count; i++) {
                if (_valid_indices[i] == _cur_idx) { _pos = i; break; }
            }
            if (_pos == -1) _pos = 0;
            _pos = (_pos + 1) % _valid_count;
            global.equip_selected = _slot_count + _valid_indices[_pos];
            audio_play_sound(snd_menu_move, 1, false);
        }
        
        // Надеть выбранный предмет (Z)
        if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
            var _cur_idx = global.equip_selected - _slot_count;
            if (_cur_idx >= 0 && _cur_idx < _item_count) {
                var _item = global.equipment_items[_cur_idx];
                if (_item.type == _slot_type) {
                    var _slot_used = global.equip_slot_selected; // запоминаем слот
                    equip_item(_cur_idx);
                    // Возвращаемся в режим просмотра
                    global.equip_mode = 0;
                    global.equip_slot_selected = -1;
                    global.equip_selected = _slot_used; // устанавливаем на слот, с которым работали
                    audio_play_sound(snd_menu_move, 1, false);
                }
            }
        }
        
        // Отмена (X или Escape) — возврат к слотам
        if (keyboard_check_pressed(ord("X")) || keyboard_check_pressed(ord("x")) || keyboard_check_pressed(vk_escape)) {
            var _slot_used = global.equip_slot_selected;
            global.equip_mode = 0;
            global.equip_slot_selected = -1;
            global.equip_selected = _slot_used; // возвращаемся на слот
            audio_play_sound(snd_menu_move, 1, false);
        }
    }
}