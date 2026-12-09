// --- ШРИФТ ---
if (font_exists(fnt_menu)) {
    draw_set_font(fnt_menu);
} else {
    draw_set_font(fnt_default);
}

var _inv_size = array_length(obj_inventory_manager.inventory);

// ==========================================
// КООРДИНАТЫ ОКОН
// ==========================================
var _top_x = 50;
var _top_y = 50;
var _top_w = 540;
var _top_h = 280;

var _bottom_x = 50;
var _bottom_y = 350;
var _bottom_w = 540;
var _bottom_h = 100;

// ==========================================
// 1. ВКЛАДКИ (с анимацией появления)
// ==========================================
var _tab_start_x = _top_x + 20;
var _tab_y = _top_y + 5;

draw_set_alpha(tab_open_progress);

for (var t = 0; t < 3; t++) {
    var _tab_x = _tab_start_x + (t * (tab_width + tab_spacing));
    
    var _border_color, _bg_color, _text_color;
    if (t == current_tab) {
        _border_color = c_yellow;
        _bg_color = c_dkgray;
        _text_color = c_yellow;
    } else {
        _border_color = c_white;
        _bg_color = c_black;
        _text_color = c_white;
    }
    
    draw_set_color(_bg_color);
    draw_rectangle(_tab_x, _tab_y, _tab_x + tab_width, _tab_y + tab_height, false);
    draw_set_color(_border_color);
    draw_rectangle(_tab_x, _tab_y, _tab_x + tab_width, _tab_y + tab_height, true);
    
    var _icon_x = _tab_x + 15;
    var _icon_y = _tab_y + tab_height/2;
    if (sprite_exists(tab_icons[t])) {
        draw_sprite(tab_icons[t], 0, _icon_x, _icon_y);
    }
    
    draw_set_color(_text_color);
    draw_text(_tab_x + 35, _tab_y + 15, tab_names[t]);
}

draw_set_alpha(1);

// ==========================================
// 2. ВЕРХНЕЕ ОКНО (с анимацией содержимого)
// ==========================================
if (menu_phase >= 1 && content_open_progress > 0) {
    var _content_h = (_top_h - 55) * content_open_progress;
    var _content_bottom = _top_y + 55 + _content_h;
    
    draw_set_alpha(content_open_progress);
    draw_set_color(c_black);
    draw_rectangle(_top_x, _top_y + 55, _top_x + _top_w, _content_bottom, false);
    
    draw_set_color(c_white);
    draw_rectangle(_top_x, _top_y + 55, _top_x + _top_w, _content_bottom, true);
    
    draw_set_alpha(1);
    
    if (content_open_progress >= 1) {
        if (current_tab == 0) {
            var _start = scroll_offset;
            var _end = min(_start + max_visible_items, _inv_size);
            
            for (var i = _start; i < _end; i++) {
                var _y_pos = _top_y + 90 + (i - _start) * 40;
                var _item_id = obj_inventory_manager.inventory[i];
                var _item_name = global.item_db[_item_id].name;
                
                draw_set_color(c_white);
                if (i == cursor_pos && menu_phase == 1) {
                    draw_text(_top_x + 20, _y_pos, ">");
                }
                draw_text(_top_x + 50, _y_pos, _item_name);
            }
            
            if (_inv_size == 0) {
                draw_set_color(c_white);
                draw_text(_top_x + 50, _top_y + 90, "(Пусто)");
            }
        } 
        else if (current_tab == 1) {
            var _char_x = _top_x + 60;
            var _char_y = _top_y + 140;
            
            if (sprite_exists(character_sprite)) {
                draw_sprite(character_sprite, 0, _char_x, _char_y);
            } else {
                draw_set_color(c_gray);
                draw_rectangle(_char_x - 30, _char_y - 40, _char_x + 30, _char_y + 40, false);
                draw_set_color(c_white);
                draw_rectangle(_char_x - 30, _char_y - 40, _char_x + 30, _char_y + 40, true);
            }
            
            var _slot_start_x = _top_x + 180;
            var _slot_y_start = _top_y + 90;
            
            for (var s = 0; s < 3; s++) {
                var _slot_y = _slot_y_start + (s * 50);
                draw_set_color(c_white);
                if (s == equip_cursor && menu_phase == 1) {
                    draw_text(_slot_start_x - 20, _slot_y, ">");
                }
                
                draw_set_color(c_dkgray);
                draw_rectangle(_slot_start_x, _slot_y - 15, _slot_start_x + 200, _slot_y + 15, false);
                draw_set_color(c_white);
                draw_rectangle(_slot_start_x, _slot_y - 15, _slot_start_x + 200, _slot_y + 15, true);
                
                if (obj_inventory_manager.weapon_slots[s] != -1) {
                    var _item_name = global.item_db[obj_inventory_manager.weapon_slots[s]].name;
                    var _item_at = global.item_db[obj_inventory_manager.weapon_slots[s]].at;
                    draw_text(_slot_start_x + 10, _slot_y - 5, _item_name);
                    draw_set_color(c_yellow);
                    draw_text(_slot_start_x + 160, _slot_y - 5, "AT+" + string(_item_at));
                    draw_set_color(c_white);
                } else {
                    draw_set_color(c_gray);
                    draw_text(_slot_start_x + 10, _slot_y - 5, "(Пустой слот)");
                }
            }
            
            var _stats_y = _top_y + _top_h - 50;
            draw_set_color(c_white);
            draw_text(_top_x + 20, _stats_y, "AT: " + string(obj_inventory_manager.calculate_at()));
            draw_text(_top_x + 120, _stats_y, "DF: " + string(obj_inventory_manager.calculate_df()));
        } 
        else if (current_tab == 2) {
            var _char_x = _top_x + 60;
            var _char_y = _top_y + 140;
            
            if (sprite_exists(character_sprite)) {
                draw_sprite(character_sprite, 0, _char_x, _char_y);
            } else {
                draw_set_color(c_gray);
                draw_rectangle(_char_x - 30, _char_y - 40, _char_x + 30, _char_y + 40, false);
                draw_set_color(c_white);
                draw_rectangle(_char_x - 30, _char_y - 40, _char_x + 30, _char_y + 40, true);
            }
            
            var _slot_start_x = _top_x + 180;
            var _slot_y_start = _top_y + 90;
            
            for (var s = 0; s < 3; s++) {
                var _slot_y = _slot_y_start + (s * 50);
                draw_set_color(c_white);
                if (s == equip_cursor && menu_phase == 1) {
                    draw_text(_slot_start_x - 20, _slot_y, ">");
                }
                
                draw_set_color(c_dkgray);
                draw_rectangle(_slot_start_x, _slot_y - 15, _slot_start_x + 200, _slot_y + 15, false);
                draw_set_color(c_white);
                draw_rectangle(_slot_start_x, _slot_y - 15, _slot_start_x + 200, _slot_y + 15, true);
                
                if (obj_inventory_manager.armor_slots[s] != -1) {
                    var _item_name = global.item_db[obj_inventory_manager.armor_slots[s]].name;
                    var _item_df = global.item_db[obj_inventory_manager.armor_slots[s]].df;
                    draw_text(_slot_start_x + 10, _slot_y - 5, _item_name);
                    draw_set_color(c_yellow);
                    draw_text(_slot_start_x + 160, _slot_y - 5, "DF+" + string(_item_df));
                    draw_set_color(c_white);
                } else {
                    draw_set_color(c_gray);
                    draw_text(_slot_start_x + 10, _slot_y - 5, "(Пустой слот)");
                }
            }
            
            var _stats_y = _top_y + _top_h - 50;
            draw_set_color(c_white);
            draw_text(_top_x + 20, _stats_y, "AT: " + string(obj_inventory_manager.calculate_at()));
            draw_text(_top_x + 120, _stats_y, "DF: " + string(obj_inventory_manager.calculate_df()));
        }
        
        if (menu_phase == 2) {
            var _actions = ["USE", "INFO", "DROP"];
            var _sub_y = _top_y + _top_h - 40;
            var _max_actions = (current_tab == 0) ? 3 : 2;
            
            for (var a = 0; a < _max_actions; a++) {
                var _x_pos = _top_x + 50 + (a * 150);
                if (a == action_cursor) {
                    draw_set_color(c_yellow);
                    draw_text(_x_pos - 20, _sub_y, ">");
                } else {
                    draw_set_color(c_white);
                }
                draw_text(_x_pos, _sub_y, _actions[a]);
            }
        }
        
        if (show_info) {
            draw_set_color(c_yellow);
            draw_text(_top_x + 20, _top_y + _top_h - 60, info_text);
        }
    }
}

// ==========================================
// 3. НИЖНЕЕ ОКНО (персонаж)
// ==========================================
draw_set_color(c_black);
draw_rectangle(_bottom_x, _bottom_y, _bottom_x + _bottom_w, _bottom_y + _bottom_h, false);
draw_set_color(c_white);
draw_rectangle(_bottom_x, _bottom_y, _bottom_x + _bottom_w, _bottom_y + _bottom_h, true);

var _portrait_size = 80;
var _portrait_x = _bottom_x + 15;
var _portrait_y = _bottom_y + 10;

if (sprite_exists(portrait_sprite)) {
    draw_sprite(portrait_sprite, 0, _portrait_x + _portrait_size/2, _portrait_y + _portrait_size/2);
} else {
    draw_set_color(c_gray);
    draw_rectangle(_portrait_x, _portrait_y, _portrait_x + _portrait_size, _portrait_y + _portrait_size, false);
    draw_set_color(c_white);
    draw_rectangle(_portrait_x, _portrait_y, _portrait_x + _portrait_size, _portrait_y + _portrait_size, true);
    draw_text(_portrait_x + 35, _portrait_y + 35, "?");
}

var _text_x = _bottom_x + 110;
var _text_y = _bottom_y + 25;
draw_set_color(c_white);
draw_text(_text_x, _text_y, char_name);
draw_text(_text_x, _text_y + 25, "LV " + string(char_lv));

var _hp_bar_x = _bottom_x + 250;
var _hp_bar_y = _bottom_y + 35;
var _hp_bar_w = 150;
var _hp_bar_h = 20;

draw_set_color(c_dkgray);
draw_rectangle(_hp_bar_x, _hp_bar_y, _hp_bar_x + _hp_bar_w, _hp_bar_y + _hp_bar_h, false);

if (instance_exists(obj_player_inv)) {
    var _hp_ratio = obj_player_inv.hp / obj_player_inv.max_hp;
    var _hp_fill_w = _hp_bar_w * _hp_ratio;
    
    if (_hp_ratio > 0.5) draw_set_color(c_yellow);
    else if (_hp_ratio > 0.25) draw_set_color(c_orange);
    else draw_set_color(c_red);
    
    draw_rectangle(_hp_bar_x, _hp_bar_y, _hp_bar_x + _hp_fill_w, _hp_bar_y + _hp_bar_h, false);
    
    draw_set_color(c_white);
    draw_rectangle(_hp_bar_x, _hp_bar_y, _hp_bar_x + _hp_bar_w, _hp_bar_y + _hp_bar_h, true);
    
    draw_text(_hp_bar_x + _hp_bar_w + 20, _hp_bar_y, string(obj_player_inv.hp) + " / " + string(obj_player_inv.max_hp));
}