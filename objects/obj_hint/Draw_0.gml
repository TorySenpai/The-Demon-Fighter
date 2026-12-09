if (target == noone || alpha <= 0) exit;
if (!instance_exists(target)) exit; // защита от удалённых объектов

var _x = target.x;
var _y = target.y - 40;

draw_set_font(fnt_dialog);
draw_set_alpha(alpha);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_text(_x, _y, "Нажмите Z");
draw_set_alpha(1);