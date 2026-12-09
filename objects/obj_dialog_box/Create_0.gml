active = false;
lines = [];
current_line = 0;
speaker_name = "";
full_text = false;
visible_characters = 0;
typing_speed = 0.45;
target_obj = noone;
visible = true;
depth = -10000;

// Звук печати
// ... остальные переменные
current_typing_sound = -1; // звук для текущего диалога
default_typing_sound = snd_typing; // дефолтный звук (название твоего общего звука)
last_visible_characters = 0; // для отслеживания изменений

