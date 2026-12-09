if (!global.quit_allowed || !quit_active) exit;

var _x = 20, _y = -30;
var _alpha = 0.5 + 0.5 * quit_progress;

if (indicator_sprite != -1) {
    draw_set_alpha(_alpha);
    var _scale = 2.0; // во сколько раз увеличить (2 = в 2 раза)
draw_sprite_ext(indicator_sprite, floor(anim_frame), _x, _y, _scale, _scale, 0, c_white, _alpha);
    draw_set_alpha(1);
} else {
    // Текст, если спрайт не задан
    var _color = merge_color(c_white, c_red, quit_progress);
    draw_set_color(_color);
    draw_set_alpha(_alpha);
    draw_text(_x, _y, "Выходим...");
    draw_set_alpha(1);
}