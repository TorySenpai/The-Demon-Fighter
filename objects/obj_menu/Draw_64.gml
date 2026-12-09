if (!global.menu_open && menu_top_offset == 0 && menu_bottom_offset == 0) exit;


// === Вычисляем прогресс анимации ===
var _progress = 0;
if (target_top > 0) _progress = menu_top_offset / target_top;
_progress = clamp(_progress, 0, 1);


draw_set_font(fnt_settings);

var _w = display_get_gui_width();
var _h = display_get_gui_height();

// === ВЕРХНЯЯ ЧЁРНАЯ ПОЛОСА (выезжает сверху) ===
draw_set_color(c_black);
draw_rectangle(0, 0, _w, menu_top_offset, false);

// === НИЖНЯЯ ЧЁРНАЯ ПОЛОСА (выезжает снизу) ===
var _bottom_y = _h - menu_bottom_offset;
draw_rectangle(0, _bottom_y, _w, _h, false);

// Показываем остальные элементы только если полосы почти полностью открыты
if (menu_top_offset < target_top - 2 || menu_bottom_offset < target_bottom - 2) exit;

// === КНОПКИ РАЗДЕЛОВ ===
var _section = global.menu_sections[global.menu_selected];
// Название раздела (сдвинуто вниз)
draw_set_color(c_white);
draw_text(20, menu_top_offset - 55, _section.name);

// Кнопки (спрайты)
var _btn_y = 10;
var _scale = 2;
var _spacing = 120;
var _start_x = (_w - (array_length(global.menu_sections) * _spacing - _spacing)) / 2 - 40;
for (var i = 0; i < array_length(global.menu_sections); i++) {
    var _x = _start_x + i * _spacing;
    var _spr = global.menu_sections[i].spr;
    var _alpha = (i == global.menu_selected) ? 1 : 0.5;
    draw_set_alpha(_alpha);
    draw_sprite_ext(_spr, 0, _x, _btn_y, _scale, _scale, 0, c_white, _alpha);
    draw_set_alpha(1);
}

// === УКАЗАТЕЛЬ ПОВЕРХ ВЫБРАННОЙ КНОПКИ ===
var _idx = global.menu_selected;
if (_idx >= 0 && _idx < array_length(global.menu_sections)) {
    // Координаты центра выбранной кнопки
    var _btn_x = _start_x + _idx * _spacing;
    var _spr_w = sprite_get_width(global.menu_sections[_idx].spr) * _scale;
    var _spr_h = sprite_get_height(global.menu_sections[_idx].spr) * _scale;
    var _center_x = _btn_x + 15;
    var _center_y = _btn_y + _spr_h / 2;
    
    // Рисуем указатель
    draw_sprite(spr_soul, 0, _center_x, _center_y);
    draw_set_alpha(1);
}

// === НИЖНИЙ БЛОК (портрет, имя, HP) ===
var _face_x = 370;
var _face_y = _bottom_y + 30;
var _portrait_scale = 2.5;
draw_sprite_ext(spr_portrait, 0, _face_x - 20, _face_y + 0, _portrait_scale, _portrait_scale, 0, c_white, 1);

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

// === БАЛАНС (монеты) ===
var _coin_spr = spr_coin;          // спрайт монеты
var _coin_scale = 1.5;             // масштаб

// Координаты монеты (можно менять отдельно)
var _coin_x = _w - 220;
var _coin_y = 25;                  // на 10 пикселей ниже, чем текст

// Координаты текста (можно менять отдельно)
var _text_x = _coin_x + (sprite_get_width(_coin_spr) * _coin_scale) + 10;
var _text_y = 25;                  // текст остаётся на старой высоте

// Рисуем монету
draw_sprite_ext(_coin_spr, 0, _coin_x, _coin_y, _coin_scale, _coin_scale, 0, c_white, 1);

// Рисуем "Монеты: " (белый)
draw_set_color(c_white);
draw_set_alpha(_progress);
var _label = "Монеты: ";
var _value = string(global.player_balance);
var _label_width = string_width(_label);
draw_text(_text_x, _text_y, _label);

// Рисуем число (жёлтый)
draw_set_color(c_orange);
draw_text(_text_x + _label_width, _text_y, _value);

draw_set_alpha(1);