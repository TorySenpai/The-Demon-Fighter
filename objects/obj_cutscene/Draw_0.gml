// Если инвентарь или меню открыты — не рисуем
if (global.inventory_open) exit;
if (global.menu_open) exit;

var _cam_x = camera_get_view_x(view_camera[0]);
var _cam_y = camera_get_view_y(view_camera[0]);
var _cam_w = camera_get_view_width(view_camera[0]);
var _cam_h = camera_get_view_height(view_camera[0]);

if (_cam_w == 0) {
    _cam_x = 0;
    _cam_y = 0;
    _cam_w = display_get_gui_width();
    _cam_h = display_get_gui_height();
}

// === Затемнение ===
if (alpha > 0) {
    draw_set_color(c_black);
    draw_set_alpha(alpha);
    draw_rectangle(_cam_x, _cam_y, _cam_x + _cam_w, _cam_y + _cam_h, false);
    draw_set_alpha(1);
}

// === Диалоговое окно ===
if (dialog_active) {
    draw_set_font(fnt_menu);
    
    // === РАЗМЕРЫ (как в obj_dialog_box) ===
    var _x = _cam_x + 20;
    var _w = _cam_w - 40;
    var _h = _cam_h * 0.3;
    var _y = _cam_y + _cam_h - _h - 0;
    
    // === РАМКА ===
    draw_sprite_stretched(spr_dialog_frame_1, 0, _x, _y, _w, _h);
    
    // === ПОРТРЕТ ===
    var _line = dialog_lines[current_line];
    var _text = _line.text;
    var _speaker = _line.speaker;
    
    var _portrait_size = 0;
    var _portrait_x = _x + 12;
    var _portrait_y = _y + 12;
    var _has_portrait = false;
    var _portrait_spr = -1;
    
	if (_speaker == "Мечник") {
	    _portrait_spr = spr_swordsman_dialog;
	} else if (_speaker == "Копейщик") {
	    _portrait_spr = spr_spearman_dialog;
	} else if (_speaker == "Андрей") {
	    _portrait_spr = spr_Andrew_dialog;
	}
    
    if (_portrait_spr != -1) {
        _has_portrait = true;
        _portrait_size = 48;
        draw_sprite_stretched(_portrait_spr, 0, _portrait_x, _portrait_y, _portrait_size, _portrait_size);
    }
    
    // === ТЕКСТ (с учётом портрета) ===
    var _text_x;
    if (_has_portrait) {
        _text_x = _x + 12 + _portrait_size + 12;
    } else {
        _text_x = _x + 12;
    }
    var _text_y = _y + 12;
    var _text_w = _w - (_text_x - _x) - 20;
    
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    
    var _display = string_copy(_text, 1, visible_characters);
    draw_text_ext(_text_x, _text_y, _display, -1, _text_w);
    
    // === МИГАЮЩАЯ Z ===
    if (full_text) {
        var _blink = 0.5 + 0.5 * sin(current_time / 300);
        draw_set_alpha(_blink);
        draw_set_color(c_yellow);
        draw_text(_x + _w - 30, _y + _h - 25, ">");
        draw_set_alpha(1);
    }
}