if (!active) exit;

draw_set_font(fnt_menu);

// === Координаты (как в диалоге, но выше) ===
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

// === РАМКА ===
draw_sprite_stretched(spr_dialog_frame_1, 0, _x, _y, _w, _h);

// Рисуем текст по фрагментам
var _text_x = _x + 10;
var _text_y = _y + 15;
var _cur_x = _text_x;
var _remaining = visible_characters;

for (var i = 0; i < array_length(fragments); i++) {
    var _frag = fragments[i];
    var _len = string_length(_frag.text);
    var _chars = min(_remaining, _len);
    if (_chars > 0) {
        var _part = string_copy(_frag.text, 1, _chars);
        draw_set_color(_frag.color);
        draw_text(_cur_x, _text_y, _part);
        _cur_x += string_width(_part);
        _remaining -= _chars;
    }
}