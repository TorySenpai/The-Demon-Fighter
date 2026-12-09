if (!fading) exit;

// Рисуем чёрный прямоугольник на весь экран с текущей альфой
draw_set_color(c_black);
draw_set_alpha(alpha);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1); // сброс