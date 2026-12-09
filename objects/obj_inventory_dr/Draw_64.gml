if (!global.inventory_open) exit;
draw_set_font(fnt_settings);

// === ЭКРАН ПРЕДМЕТОВ ===
if (global.inv_screen == 0) {
    var _w = display_get_gui_width();
    var _h = display_get_gui_height();
    
    // === ЧЁРНЫЕ ПОЛОСЫ (как в главном меню) ===
    var _top_h = 80;
    var _bottom_h = 120;
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _top_h, false); // верхняя
    var _bottom_y = _h - _bottom_h;
    draw_rectangle(0, _bottom_y, _w, _h, false); // нижняя
    
    // === СПРАЙТ ФОНА (увеличенный и смещённый вверх) ===
	var _bg_spr = spr_inv_items_bg;
	var _bg_w = sprite_get_width(_bg_spr);
	var _bg_h = sprite_get_height(_bg_spr);
	var _scale = 1.2; // во сколько раз увеличить (например, 1.2 = +20%)
	var _new_w = _bg_w * _scale;
	var _new_h = _bg_h * _scale;
	var _bg_x = (display_get_gui_width() - _new_w) / 2; // центрируем по горизонтали
	var _bg_y = (display_get_gui_height() - _new_h) / 2 - 30; // смещаем выше на 30 пикселей (можно регулировать)

	draw_sprite_ext(_bg_spr, 0, _bg_x, _bg_y, _scale, _scale, 0, c_white, 1);
    
    // === ВЕРХНЯЯ ПОЛОСА: описание предмета ===
    var _count = array_length(global.inventory_items);
    if (_count > 0) {
        var _item = global.inventory_items[global.inv_selected];
        draw_set_color(c_white);
        draw_set_alpha(1);
        draw_text(20, 10, _item.name);
        draw_text_ext(20, 40, _item.desc, -1, _w - 40);
    } else {
        draw_set_color(c_gray);
        draw_text(20, 30, "Инвентарь пуст");
    }
    
    // === НИЖНЯЯ ПОЛОСА: портрет, имя, HP ===
    var _face_x = 370;
    var _face_y = _bottom_y + 30;
    var _portrait_scale = 2.5; // подбери под свой дизайн
    draw_sprite_ext(spr_portrait, 0, _face_x - 20, _face_y, _portrait_scale, _portrait_scale, 0, c_white, 1);
    
    draw_set_color(c_white);
    draw_text(_face_x + 45, _face_y + -4, "Андрей");
    draw_text(_face_x + 45, _face_y + 28, "HP " + string(global.player_stats.hp) + "/" + string(global.player_stats.max_hp));
    
    var _hp_x = _face_x + 45;
	var _hp_y = _face_y + 22;
	var _hp_w = 150;
	var _hp_h = 6;
	var _hp_ratio = global.player_stats.hp / global.player_stats.max_hp;
	draw_set_color(c_red);
	draw_rectangle(_hp_x, _hp_y, _hp_x + _hp_w, _hp_y + _hp_h, false);
	draw_set_color(c_lime);
	draw_rectangle(_hp_x, _hp_y, _hp_x + _hp_w * _hp_ratio, _hp_y + _hp_h, false);
    
    // === СПИСОК ПРЕДМЕТОВ (посередине, над нижней полосой) ===
    var _list_x = _bg_x + 40;
    var _list_y = _bg_y + 30;
    if (_count == 0) {
    draw_set_color(c_gray);
    draw_text(_list_x, _list_y, "(пусто)");
} else {
    var _pointer_spr = spr_soul; // или spr_inv_pointer, если создал отдельный
    var _pointer_scale = 1.4;
    var _pointer_w = sprite_get_width(_pointer_spr) * _pointer_scale;
    var _text_offset = 5; // отступ от указателя (или просто от левого края)
    var _start_x = _list_x + _pointer_w + _text_offset; // общий отступ для всех строк

    for (var i = 0; i < _count; i++) {
        var _y_pos = _list_y + i * 25;
        var _is_selected = (i == global.inv_selected);

        // Рисуем указатель слева от текста (только для выбранного предмета)
        if (_is_selected) {
            var _spr_h = sprite_get_height(_pointer_spr) * _pointer_scale;
            var _draw_x = _list_x;
            var _draw_y = _y_pos + (25 - _spr_h) / 2 + 10;
            draw_sprite_ext(_pointer_spr, 0, _draw_x, _draw_y, _pointer_scale, _pointer_scale, 0, c_white, 1);
        }

        // Текст всегда рисуется с одинаковым отступом
        draw_set_color(c_white);
        draw_text(_start_x, _y_pos, global.inventory_items[i].name);
    }
}
    
    // === МЕНЮ ДЕЙСТВИЙ (горизонтально, над нижней полосой) ===
    if (global.inv_mode == 1 && _count > 0) {
        var _actions = ["Использовать", "Выбросить"];
        var _action_y = _bottom_y - 85; // над нижней полосой
        var _spacing = 40;
        var _total_width = 0;
        for (var i = 0; i < 2; i++) {
            _total_width += string_width(_actions[i]) + _spacing;
        }
        _total_width -= _spacing;
        var _start_x = (_w - _total_width) / 2;
        var _cur_x = _start_x;
        for (var i = 0; i < 2; i++) {
            var _color = (i == global.inv_action) ? c_yellow : c_white;
            draw_set_color(_color);
            draw_text(_cur_x, _action_y, _actions[i]);
            _cur_x += string_width(_actions[i]) + _spacing;
        }
    }
}

// === ЭКРАН ЭКИПИРОВКИ ===
else if (global.inv_screen == 1) {
    var _spr = spr_inv_equip_bg;
    var _spr_w = sprite_get_width(_spr);
    var _spr_h = sprite_get_height(_spr);
    var _x = (display_get_gui_width() - _spr_w) / 2;
    var _y = (display_get_gui_height() - _spr_h) / 2;
    draw_sprite(_spr, 0, _x, _y);

    // Координаты (подгони под свой дизайн)
    var _face_x = _x + 30;
    var _face_y = _y + 50;
    var _stats_x = _x + 30;
    var _stats_y = _y + 165;
    var _slot_x = _x + 250;
    var _slot_y = _y + 35;
    var _equip_list_x = _x + 300;
    var _equip_list_y = _y + 160;
    var _hint_x = _x + 400;
    var _hint_y = _y + 560;

    // Портрет и HP
    draw_sprite(spr_portrait, 0, _face_x, _face_y);
    draw_set_color(c_white);
    draw_text(_face_x + 40, _face_y + - 4, "Андрей");
    draw_text(_face_x + 40, _face_y + 28, "HP " + string(global.player_stats.hp) + "/" + string(global.player_stats.max_hp));
    var _hp_x = _face_x + 40;
    var _hp_y = _face_y + 22;
    var _hp_w = 120;
    var _hp_h = 6;
    var _hp_ratio = global.player_stats.hp / global.player_stats.max_hp;
    draw_set_color(c_red);
    draw_rectangle(_hp_x, _hp_y, _hp_x + _hp_w, _hp_y + _hp_h, false);
    draw_set_color(c_lime);
    draw_rectangle(_hp_x, _hp_y, _hp_x + _hp_w * _hp_ratio, _hp_y + _hp_h, false);
	draw_set_color(c_white);

    // === СТАТИСТИКА С ИКОНКАМИ ===
	var _icon_stats_scale = 1.4;        // масштаб иконок (можно подогнать)
	var _icon_stats_offset_x = 0;       // смещение по X (если нужно)
	var _icon_stats_offset_y = 2;       // смещение по Y для выравнивания по тексту
	var _text_offset = 10;         // отступ между иконкой и текстом

	// АТАКА
	var _atk_icon_x = _stats_x + _icon_stats_offset_x;
	var _atk_icon_y = _stats_y + _icon_stats_offset_y;
	draw_sprite_ext(spr_icon_atk, 0, _atk_icon_x, _atk_icon_y, _icon_stats_scale, _icon_stats_scale, 0, c_white, 1);
	draw_text(_stats_x + (sprite_get_width(spr_icon_atk) * _icon_stats_scale) + _text_offset, _stats_y, "АТАКА: " + string(global.player_stats.atk));

	// ЗАЩИТА
	var _def_icon_x = _stats_x + _icon_stats_offset_x;
	var _def_icon_y = _stats_y + 25 + _icon_stats_offset_y;
	draw_sprite_ext(spr_icon_def, 0, _def_icon_x, _def_icon_y, _icon_stats_scale, _icon_stats_scale, 0, c_white, 1);
	draw_text(_stats_x + (sprite_get_width(spr_icon_def) * _icon_stats_scale) + _text_offset, _stats_y + 25, "ЗАЩИТА: " + string(global.player_stats.def));

    // === СЛОТЫ С ИКОНКАМИ ===
    var _slot_names = ["Оружие", "Броня 1", "Броня 2"];
    var _slot_keys = ["weapon", "armor1", "armor2"];
    var _slot_icons = [spr_slot_weapon, spr_slot_armor1, spr_slot_armor2]; // твои спрайты
    var _pointer_spr = spr_soul; // указатель
    var _icon_scale = 1.4; // размер иконок (можно подогнать)
    var _icon_offset_x = 0; // смещение иконки по X (если нужно)
    var _icon_offset_y = 2; // смещение по Y для выравнивания по строке

    for (var i = 0; i < 3; i++) {
        var _row_y = _slot_y + i * 30;
        
        // Определяем, выбран ли этот слот (в режиме просмотра или выбора)
        var _is_selected = false;
        if (global.equip_mode == 0) {
            _is_selected = (i == global.equip_selected);
        } else {
            _is_selected = (i == global.equip_slot_selected);
        }

        // Рисуем иконку или указатель
        var _icon_x = _slot_x + _icon_offset_x;
        var _icon_y = _row_y + _icon_offset_y;
        if (_is_selected) {
            // Вместо иконки рисуем указатель
            draw_sprite_ext(_pointer_spr, 0, _icon_x + 10, _icon_y + 10, _icon_scale, _icon_scale, 0, c_white, 1);
        } else {
            // Рисуем иконку слота
            draw_sprite_ext(_slot_icons[i], 0, _icon_x, _icon_y, _icon_scale, _icon_scale, 0, c_white, 1);
        }

        // Текст слота (всегда белый, без подсветки)
        draw_set_color(c_white);
        var _item = global.equipment[$ _slot_keys[i]];
        var _name = (_item != -1) ? _item.name : "(пусто)";
        // Сдвигаем текст вправо от иконки (учитываем ширину иконки + отступ)
        var _text_x = _slot_x + (sprite_get_width(_slot_icons[i]) * _icon_scale) + 10;
        draw_text(_text_x, _row_y, _slot_names[i] + ": " + _name);
    }

    // === СПИСОК ДОСТУПНЫХ ПРЕДМЕТОВ ЭКИПИРОВКИ ===
    var _item_count = array_length(global.equipment_items);
    var _offset = 3;
    draw_set_color(c_white);
    if (_item_count == 0) {
        draw_set_color(c_gray);
        draw_text(_equip_list_x, _equip_list_y, "(нет предметов)");
    } else {
        for (var i = 0; i < _item_count; i++) {
            var _idx = i + _offset;
            var _can_select = false;
            if (global.equip_mode == 0) {
                _can_select = false;
            } else {
                var _slot_type = (global.equip_slot_selected == 0) ? "weapon" : "armor";
                if (global.equipment_items[i].type == _slot_type) _can_select = true;
            }
            var _color;
            if (_can_select) {
                _color = (_idx == global.equip_selected) ? c_yellow : c_white;
            } else {
                _color = c_gray;
            }
            draw_set_color(_color);
            draw_text(_equip_list_x, _equip_list_y + i * 25, global.equipment_items[i].name);
        }
    }
}