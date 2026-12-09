// === ОТКРЫТЬ ЭКРАН ПРЕДМЕТОВ ===
function open_items_screen() {
    global.inventory_open = true;
    global.inv_screen = 0;
    global.inv_selected = 0;
    global.inv_mode = 0;
    global.inv_action = 0;
    if (instance_exists(obj_player)) obj_player.can_move = false;
}

// === ОТКРЫТЬ ЭКРАН ЭКИПИРОВКИ ===
function open_equip_screen() {
    global.inventory_open = true;
    global.inv_screen = 1;
    global.equip_selected = 0;
    global.equip_mode = 0;          // 0 = просмотр слотов, 1 = выбор предмета
    global.equip_slot_selected = -1;
    if (instance_exists(obj_player)) obj_player.can_move = false;
}

function close_inventory() {
    global.inventory_open = false;
    global.inv_mode = 0;
    global.equip_mode = 0;
    global.equip_slot_selected = -1;
    global.equip_selected = 0;
    
    // === ВОЗВРАЩАЕМ ГЛАВНОЕ МЕНЮ ===
    if (!global.menu_open) {
        global.menu_open = true;
        // Мгновенно показываем полосы (без анимации)
        if (instance_exists(obj_menu)) {
            obj_menu.menu_top_offset = obj_menu.target_top;
            obj_menu.menu_bottom_offset = obj_menu.target_bottom;
        }
    }
    if (instance_exists(obj_player)) obj_player.can_move = true;
}
	

// === ПЕРЕСЧЁТ СТАТОВ ===
function recalc_stats() {
    global.player_stats.atk = 0;
    global.player_stats.def = 0;
    if (global.equipment.weapon != -1) {
        global.player_stats.atk += global.equipment.weapon.effect.atk;
    }
    if (global.equipment.armor1 != -1) {
        global.player_stats.def += global.equipment.armor1.effect.def;
    }
    if (global.equipment.armor2 != -1) {
        global.player_stats.def += global.equipment.armor2.effect.def;
    }
}

// === НАЙТИ СВОБОДНЫЙ СЛОТ ===
function find_equipment_slot(item_type) {
    if (item_type == "weapon") return 0;
    if (item_type == "armor") {
        if (global.equipment.armor1 == -1) return 1;
        if (global.equipment.armor2 == -1) return 2;
    }
    return -1;
}

// === НАДЕТЬ ПРЕДМЕТ (с учётом выбранного слота) ===
function equip_item(index) {
    if (index < 0 || index >= array_length(global.equipment_items)) return;
    var _item = global.equipment_items[index];
    var _slot = -1;
    
    // Если мы в режиме выбора слота, используем сохранённый слот
    if (global.equip_mode == 1 && global.equip_slot_selected != -1) {
        _slot = global.equip_slot_selected;
    } else {
        // Иначе ищем свободный слот по типу предмета
        _slot = find_equipment_slot(_item.type);
    }
    
    if (_slot == -1) {
        show_debug_message("Нет доступного слота для " + _item.name);
        return;
    }
    
    var _slot_names = ["weapon", "armor1", "armor2"];
    var _slot_key = _slot_names[_slot];
    
    // Если слот занят, снимаем старый предмет в инвентарь
    if (global.equipment[$ _slot_key] != -1) {
        array_push(global.equipment_items, global.equipment[$ _slot_key]);
    }
    
    // Одеваем новый предмет
    global.equipment[$ _slot_key] = _item;
    // Удаляем предмет из списка
    array_delete(global.equipment_items, index, 1);
    
    // Корректируем выделение (если нужно)
    if (global.equip_selected >= array_length(global.equipment_items) + 3) {
        global.equip_selected = max(0, array_length(global.equipment_items) + 2);
    }
    
    recalc_stats();
    audio_play_sound(snd_menu_move, 1, false);
}

// === СНЯТЬ ЭКИПИРОВКУ ===
function unequip_slot(slot_index) {
    var _slot_names = ["weapon", "armor1", "armor2"];
    var _slot_key = _slot_names[slot_index];
    var _item = global.equipment[$ _slot_key];
    if (_item == -1) return;
    array_push(global.equipment_items, _item);
    global.equipment[$ _slot_key] = -1;
    recalc_stats();
    audio_play_sound(snd_menu_move, 1, false);
}

// === ИСПОЛЬЗОВАТЬ РАСХОДНИК ===
function use_consumable(index) {
    if (index < 0 || index >= array_length(global.inventory_items)) return;
    var _item = global.inventory_items[index];
    if (_item.type != "consumable") return;
    global.player_stats.hp = min(global.player_stats.hp + _item.effect.hp, global.player_stats.max_hp);
    array_delete(global.inventory_items, index, 1);
    if (global.inv_selected >= array_length(global.inventory_items)) {
        global.inv_selected = max(0, array_length(global.inventory_items) - 1);
    }
    audio_play_sound(snd_menu_move, 1, false);
}


// === ЗАКРЫТЬ ИНВЕНТАРЬ БЕЗ ВОЗВРАТА В МЕНЮ ===
function close_inventory_without_menu() {
    global.inventory_open = false;
    global.inv_mode = 0;
    global.equip_mode = 0;
    global.equip_slot_selected = -1;
    global.equip_selected = 0;
    // Не открываем меню
    global.menu_open = false;
    if (instance_exists(obj_player)) obj_player.can_move = true;
}