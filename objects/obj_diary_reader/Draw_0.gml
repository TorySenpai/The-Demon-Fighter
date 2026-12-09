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

// Затемнение
draw_set_color(c_black);
draw_set_alpha(0.85);
draw_rectangle(_cam_x, _cam_y, _cam_x + _cam_w, _cam_y + _cam_h, false);
draw_set_alpha(1);

// Рамка
var _x = _cam_x + 40;
var _w = _cam_w - 80;
var _h = _cam_h * 0.5;
var _y = _cam_y + (_cam_h - _h) / 2;
draw_sprite_stretched(spr_dialog_frame_1, 0, _x, _y, _w, _h);

// Текст
draw_set_font(fnt_menu);
var _text_x = _x + 20;
var _text_y = _y + 15;
var _max_width = _w - 40;

// Определяем отображаемый текст
var _text = "";
if (current_phase == 0) {
    _text = records[current_record].title;
} else {
    _text = records[current_record].lines[current_line];
}

var _display = string_copy(_text, 1, visible_characters);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text_ext(_text_x, _text_y, _display, -1, _max_width);

// === ЖЁЛТАЯ МИГАЮЩАЯ Z ===
if (full_text) {
    var _blink = 0.5 + 0.5 * sin(current_time / 300);
    draw_set_alpha(_blink);
    draw_set_color(c_yellow);
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    draw_text(_x + _w - 30, _y + _h - 20, ">");
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}