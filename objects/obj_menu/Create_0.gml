global.menu_open = false;
global.menu_selected = 0;       // индекс выбранного раздела
global.menu_sections = [
    { name: "Вещи", spr: spr_menu_items },
    { name: "Экипировка", spr: spr_menu_equip },
    { name: "Молитвы", spr: spr_menu_prayers },
    { name: "Настройки", spr: spr_menu_settings }
];
visible = true;
depth = -10000;


// Для анимации
menu_top_offset = 0;      // текущая высота верхней полосы (от 0 до target_top)
menu_bottom_offset = 0;   // текущая высота нижней полосы (от 0 до target_bottom)
target_top = 80;
target_bottom = 120;
anim_speed = 8;          // скорость изменения (пикселей за кадр)