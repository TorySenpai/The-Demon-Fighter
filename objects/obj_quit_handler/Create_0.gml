persistent = true;

quit_hold_time = 2;
quit_timer = 0;
quit_active = false;
quit_progress = 0;

// Спрайт индикатора (анимированный)
indicator_sprite = spr_quit_indicator; // твой спрайт
anim_speed = 6; // скорость анимации (кадров в секунду)
anim_frame = 0; // текущий кадр

// Инициализация глобальной переменной
if (!variable_global_exists("quit_allowed")) {
    global.quit_allowed = false;
}