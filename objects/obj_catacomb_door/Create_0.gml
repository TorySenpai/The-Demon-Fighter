event_inherited();

dialog_name = "Дверь в катакомбы";
dialog_sprite = -1;
typing_sound = snd_typing;

// Функция обновления диалога в зависимости от наличия артефакта
function update_dialog() {
    var _has_artifact = false;
    for (var i = 0; i < array_length(global.inventory_items); i++) {
        if (global.inventory_items[i].name == "Древняя печать") {
            _has_artifact = true;
            break;
        }
    }
    if (_has_artifact) {
        dialog_lines = [
            "* Вы прикладываете Древнюю печать к двери...",
            "* Каменные створки медленно раздвигаются, открывая путь в катакомбы."
        ];
    } else {
        dialog_lines = [
            "* Массивная дверь, покрытая пылью и мхом.",
            "* В центре — углубление в форме странного символа.",
            "* Похоже, сюда нужно что-то приложить."
        ];
    }
}

// Функция завершения диалога
function dialog_finish() {
    var _has_artifact = false;
    var _artifact_index = -1;
    for (var i = 0; i < array_length(global.inventory_items); i++) {
        if (global.inventory_items[i].name == "Древняя печать") {
            _has_artifact = true;
            _artifact_index = i;
            break;
        }
    }
    if (_has_artifact) {
        // Удаляем артефакт (если он одноразовый)
        array_delete(global.inventory_items, _artifact_index, 1);
        // Переходим в катакомбы
        room_goto(rm_test); // замени на имя своей комнаты
    }
}

// Устанавливаем диалог при создании
update_dialog();