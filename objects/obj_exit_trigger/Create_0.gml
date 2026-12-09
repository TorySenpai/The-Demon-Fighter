visible = false; // можно поставить false, если хочешь невидимый триггер
depth = -100000;
triggered = false;
dialog_icon = -1;

dialog_lines = [
    "* Вы стоите у выхода из храма.",
    "* Если уйти сейчас, вернуться обратно будет нельзя.",
    "* Вы уверены, что хотите покинуть храм?"
];
dialog_name = "Выход";
dialog_sprite = -1;
typing_sound = snd_typing;

function dialog_finish() {
    if (!instance_exists(obj_choice)) {
        var _choice = instance_create_depth(0, 0, -100000, obj_choice);
        _choice.options = ["Да", "Нет"];
        _choice.callback = function(choice_index) {
            if (choice_index == 0) { // Да — выйти
                if (!instance_exists(obj_cutscene)) {
					instance_create_depth(0, 0, -100000, obj_cutscene);
				}
            } else { // Нет — отойти назад
                if (instance_exists(obj_player)) {
                    obj_player.pushback_active = true;
                    // Определяем точку, куда отойти (например, 80 пикселей вниз от триггера)
                    obj_player.pushback_target_x = obj_player.x;
                    obj_player.pushback_target_y = obj_player.y + -40;
                }
            }
        };
    }
}