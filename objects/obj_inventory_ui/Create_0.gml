// --- СОСТОЯНИЕ МЕНЮ ---
// Фаза: 0 = выбор вкладки, 1 = содержимое вкладки, 2 = подменю USE/INFO/DROP
menu_phase = 0;

// Позиции курсоров
cursor_pos = 0;
equip_cursor = 0;
action_cursor = 0;
scroll_offset = 0;
max_visible_items = 4;

// Вкладки
current_tab = 0;
tab_names = ["ПРЕДМЕТЫ", "ОРУЖИЕ", "БРОНЯ"];
tab_icons = [spr_tab_items, spr_tab_weapon, spr_tab_armor];
tab_width = 140;
tab_height = 45;
tab_spacing = 15;

// Описание
show_info = false;
info_text = "";

// Нижнее окно
portrait_sprite = spr_portrait;
character_sprite = spr_character;
char_name = "АНДРЕЙ";
char_lv = 1;

// --- АНИМАЦИЯ ПОЯВЛЕНИЯ/ЗАКРЫТИЯ ---
tab_open_progress = 0;      // Анимация вкладок (0 до 1)
content_open_progress = 0;  // Анимация содержимого (0 до 1)
open_speed = 0.15;          // Скорость открытия
close_speed = 0.18;         // Скорость закрытия

// Фаза закрытия: 0 = не закрывается, 1 = закрывается содержимое, 2 = закрываются вкладки
close_phase = 0;