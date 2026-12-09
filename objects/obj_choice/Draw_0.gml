if (!active) exit;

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

// Рамка диалога
draw_sprite_stretched(spr_dialog_frame_1, 0, _x, _y, _w, _h);

// Шрифт
draw_set_font(fnt_menu);

// Отрисовка вариантов
var _spacing = 80;
var _total_w = array_length(options) * _spacing - 20;
var _start_x = _x + (_w - _total_w) / 2 + 15;
for (var i = 0; i < array_length(options); i++) {
    var _item_x = _start_x + i * _spacing;
    var _item_y = _y + 30;
    
    // Если вариант выбран — рисуем курсор слева и красим текст в жёлтый
    if (i == selected) {
        // Рисуем курсор слева от текста
        var _pointer_spr = spr_soul;
        var _pointer_scale = 0.6;
        var _pointer_w = sprite_get_width(_pointer_spr) * _pointer_scale;
        var _pointer_h = sprite_get_height(_pointer_spr) * _pointer_scale;
        var _pointer_x = _item_x - _pointer_w - 5; // слева с отступом 5
        var _pointer_y = _item_y + (string_height(options[i]) - _pointer_h) / 2 + 6; // центрируем по строке
        
        draw_sprite_ext(_pointer_spr, 0, _pointer_x + 6, _pointer_y, _pointer_scale, _pointer_scale, 0, c_white, 1);
        
        // Жёлтый цвет для выбранного
        draw_set_color(c_yellow);
    } else {
        draw_set_color(c_white);
    }
    
    draw_text(_item_x, _item_y, options[i]);
}