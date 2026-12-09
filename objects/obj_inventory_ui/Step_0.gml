// ==========================================
// АНИМАЦИЯ ОТКРЫТИЯ/ЗАКРЫТИЯ
// ==========================================
if (close_phase == 0) {
    // Открытие
    if (menu_phase == 0) {
        // Сначала открываются только вкладки
        if (tab_open_progress < 1) {
            tab_open_progress = min(1, tab_open_progress + open_speed);
        }
    } else {
        // После выбора вкладки открывается содержимое
        if (tab_open_progress < 1) {
            tab_open_progress = min(1, tab_open_progress + open_speed);
        }
        if (content_open_progress < 1) {
            content_open_progress = min(1, content_open_progress + open_speed);
        }
    }
} else if (close_phase == 1) {
    // Закрывается содержимое
    content_open_progress = max(0, content_open_progress - close_speed);
    if (content_open_progress <= 0) {
        close_phase = 2;
    }
} else if (close_phase == 2) {
    // Закрываются вкладки
    tab_open_progress = max(0, tab_open_progress - close_speed);
    if (tab_open_progress <= 0) {
        instance_destroy();
        exit;
    }
}

// Если анимация ещё идёт — не обрабатываем ввод
if (tab_open_progress < 1 || (menu_phase > 0 && content_open_progress < 1)) exit;

// ==========================================
// ВВОД
// ==========================================
var _up = keyboard_check_pressed(vk_up);
var _down = keyboard_check_pressed(vk_down);
var _left = keyboard_check_pressed(vk_left);
var _right = keyboard_check_pressed(vk_right);
var _confirm = keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter);
var _cancel = keyboard_check_pressed(ord("X")) || keyboard_check_pressed(vk_escape);

// ==========================================
// ФАЗА 0: ВЫБОР ВКЛАДКИ
// ==========================================
if (menu_phase == 0) {
    if (_left && current_tab > 0) current_tab--;
    if (_right && current_tab < 2) current_tab++;
    
    if (_confirm) {
        menu_phase = 1;
        cursor_pos = 0;
        equip_cursor = 0;
        scroll_offset = 0;
        show_info = false;
    }
    
    if (_cancel) {
        close_phase = 2; // Закрываем сразу вкладки
    }
}
// ==========================================
// ФАЗА 1: СОДЕРЖИМОЕ ВКЛАДКИ
// ==========================================
else if (menu_phase == 1) {
    if (current_tab == 0) {
        // --- ПРЕДМЕТЫ ---
        var _inv_size = array_length(obj_inventory_manager.inventory);
        if (_up && cursor_pos > 0) {
            cursor_pos--;
            if (cursor_pos < scroll_offset) scroll_offset = cursor_pos;
        }
        if (_down && cursor_pos < _inv_size - 1) {
            cursor_pos++;
            if (cursor_pos >= scroll_offset + max_visible_items) scroll_offset = cursor_pos - max_visible_items + 1;
        }
        if (_confirm && _inv_size > 0) {
            menu_phase = 2;
            action_cursor = 0;
        }
    } else {
        // --- ОРУЖИЕ / БРОНЯ ---
        if (_up && equip_cursor > 0) equip_cursor--;
        if (_down && equip_cursor < 2) equip_cursor++;
        
        var _slots = (current_tab == 1) ? obj_inventory_manager.weapon_slots : obj_inventory_manager.armor_slots;
        if (_confirm && _slots[equip_cursor] != -1) {
            menu_phase = 2;
            action_cursor = 0;
        }
    }
    
    if (_cancel) {
        menu_phase = 0; // Возврат к выбору вкладки
    }
}
// ==========================================
// ФАЗА 2: ПОДМЕНЮ USE / INFO / DROP
// ==========================================
else if (menu_phase == 2) {
    var _max_actions = (current_tab == 0) ? 3 : 2;
    if (_left && action_cursor > 0) action_cursor--;
    if (_right && action_cursor < _max_actions - 1) action_cursor++;
    
    if (_confirm) {
        var _selected_id = -1;
        if (current_tab == 0 && cursor_pos < array_length(obj_inventory_manager.inventory)) {
            _selected_id = obj_inventory_manager.inventory[cursor_pos];
        } else if (current_tab == 1) {
            _selected_id = obj_inventory_manager.weapon_slots[equip_cursor];
        } else if (current_tab == 2) {
            _selected_id = obj_inventory_manager.armor_slots[equip_cursor];
        }
        
        if (_selected_id != -1) {
            var _item_data = global.item_db[_selected_id];
            
            if (action_cursor == 0) { // USE
                if (current_tab == 0) {
                    if (_item_data.type == "consumable") {
                        if (instance_exists(obj_player_inv)) {
                            obj_player_inv.hp = min(obj_player_inv.hp + _item_data.heal, obj_player_inv.max_hp);
                        }
                        obj_inventory_manager.remove_item(cursor_pos);
                        if (cursor_pos >= array_length(obj_inventory_manager.inventory) && cursor_pos > 0) cursor_pos--;
                    } 
                    else if (_item_data.type == "weapon") {
                        var _slot_found = false;
                        for (var s = 0; s < 3; s++) {
                            if (obj_inventory_manager.weapon_slots[s] == -1) {
                                obj_inventory_manager.weapon_slots[s] = _selected_id;
                                obj_inventory_manager.remove_item(cursor_pos);
                                if (cursor_pos >= array_length(obj_inventory_manager.inventory) && cursor_pos > 0) cursor_pos--;
                                _slot_found = true;
                                break;
                            }
                        }
                        if (!_slot_found) show_debug_message("Все слоты оружия заняты!");
                    } 
                    else if (_item_data.type == "armor") {
                        var _slot_found = false;
                        for (var s = 0; s < 3; s++) {
                            if (obj_inventory_manager.armor_slots[s] == -1) {
                                obj_inventory_manager.armor_slots[s] = _selected_id;
                                obj_inventory_manager.remove_item(cursor_pos);
                                if (cursor_pos >= array_length(obj_inventory_manager.inventory) && cursor_pos > 0) cursor_pos--;
                                _slot_found = true;
                                break;
                            }
                        }
                        if (!_slot_found) show_debug_message("Все слоты брони заняты!");
                    }
                } else {
                    if (current_tab == 1) {
                        obj_inventory_manager.add_item(_selected_id);
                        obj_inventory_manager.weapon_slots[equip_cursor] = -1;
                    } else if (current_tab == 2) {
                        obj_inventory_manager.add_item(_selected_id);
                        obj_inventory_manager.armor_slots[equip_cursor] = -1;
                    }
                }
                menu_phase = 1;
            } 
            else if (action_cursor == 1) { // INFO
                show_info = true;
                info_text = _item_data.desc;
            } 
            else if (action_cursor == 2 && current_tab == 0) { // DROP
                obj_inventory_manager.remove_item(cursor_pos);
                if (cursor_pos >= array_length(obj_inventory_manager.inventory) && cursor_pos > 0) cursor_pos--;
                menu_phase = 1;
            }
        }
    }
    
    if (_cancel) {
        menu_phase = 1;
        show_info = false;
    }
}