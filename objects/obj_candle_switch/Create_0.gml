event_inherited();

if (global.candle_activated) {
    dialog_lines = ["* Подсвечник уже зажжён.", "* Здесь больше ничего нет."];
    sprite_index = spr_candle_lit;
} else {
    dialog_lines = ["* Вы зажигаете подсвечник...", "* Слышен щелчок.", "* Вдруг... В стене появилась дверь."];
}
dialog_name = "Подсвечник";

function dialog_finish() {
    if (!global.candle_activated) {
        global.candle_activated = true;
        sprite_index = spr_candle_lit;
        dialog_lines = ["* Подсвечник уже зажжён.", "* Здесь больше ничего нет."];
		// Находим дверь в комнате и делаем её видимой
        var _door = instance_find(obj_hidden_door, 0);
        if (_door != noone) {
            _door.visible = true;
            // Можно также сменить диалог двери, если нужно (но оставим как есть)
        }
    }
}