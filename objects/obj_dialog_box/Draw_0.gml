// Если инвентарь открыт — не рисуем диалог
if (global.inventory_open) exit;
if (global.menu_open) exit;
if (instance_exists(obj_notification) && obj_notification.active) exit;

if (!active) exit;

// Устанавливаем шрифт
draw_set_font(fnt_menu);

// === Координаты ===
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

// === НОВЫЕ РАЗМЕРЫ ===
var _x = _cam_x + 20;                // отступ слева 20 пикселей
var _w = _cam_w - 40;               // ширина почти на всю ширину экрана
var _h = _cam_h * 0.3;              // высота 60% от высоты экрана
var _y = _cam_y + _cam_h - _h - 20; // прижимаем к низу с отступом 20 пикселей


// === ВИНТАЖНАЯ РАМКА (спрайт) ===
// Если вы используете спрайт, раскомментируйте и закомментируйте код рамки ниже
/*
draw_sprite_stretched(spr_dialog_frame, 0, _x, _y, _w, _h);
*/
// Временно оставляем старую рамку, но можно заменить на спрайт
// Если используете спрайт, удалите весь код рисования рамки ниже и раскомментируйте строку выше

// === Код рамки (если спрайт не используется) ===
draw_sprite_stretched(spr_dialog_frame_1, 0, _x, _y, _w, _h);

// === ПОРТРЕТ (если есть) ===
var _portrait_size = 0;
var _portrait_x = _x + 12;
var _portrait_y = _y + 12;
var _has_portrait = false;

if (target_obj != noone && variable_instance_exists(target_obj, "dialog_sprite") && target_obj.dialog_sprite != -1) {
    _has_portrait = true;
    _portrait_size = 48; // размер портрета (как у тебя было)
    draw_sprite_stretched(target_obj.dialog_sprite, 0, _portrait_x, _portrait_y, _portrait_size, _portrait_size);
}

// === ТЕКСТ (с учётом портрета) ===
var _text_x;
if (_has_portrait) {
    _text_x = _x + 12 + _portrait_size + 12; // отступ после портрета
} else {
    _text_x = _x + 12; // просто отступ слева
}
var _text_y = _y + 12;
var _text_w = _w - (_text_x - _x) - 20; // ширина текста

if (array_length(lines) > 0 && current_line < array_length(lines)) {
    var _line = lines[current_line];
    var _display = string_copy(_line, 1, visible_characters);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_text_ext(_text_x, _text_y, _display, -1, _text_w);
}

// === СТРЕЛКА (повыше) ===
if (current_line == array_length(lines) - 1 && full_text) {
    var _blink = 0.5 + 0.5 * sin(current_time / 300);
    draw_set_alpha(_blink);
    draw_set_color(c_yellow);
    draw_text(_x + _w - 30, _y + _h - 25, ">"); // было -20, стало -30
    draw_set_alpha(1);
}