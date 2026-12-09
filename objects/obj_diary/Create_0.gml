event_inherited();

dialog_name = "Дневник";
dialog_sprite = -1;
typing_sound = snd_typing;

// Функция обновления диалога в зависимости от того, прочитан ли дневник
function update_dialog() {
    if (global.diary_read) {
        dialog_lines = [
			"* Вы всё прочитали.",
			"* Больше тут ничего нет."
		];
    } else {
        dialog_lines = [
            "* Это дневник вашего Наставника.",
            "* Вы начинаете читать..."
        ];
    }
}


function dialog_finish() {
    // Если дневник ещё не прочитан — открываем читалку
    if (!global.diary_read) {
        if (!instance_exists(obj_diary_reader)) {
            instance_create_depth(0, 0, -100000, obj_diary_reader);
        }
    }
}


// Устанавливаем диалог при создании
update_dialog();