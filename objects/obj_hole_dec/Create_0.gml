event_inherited();

if (global.crack_done) {
    dialog_lines = ["* Пусто."];
} else {
    dialog_lines = [
		"* Вы обнаружили трещину...",
		"* Внутри лежало 100 монет!"
		];
}
dialog_name = "Трещина";

function dialog_finish() {
    // Если ещё не брали монеты
    if (!global.crack_done) {
        global.player_balance += 100;
        global.crack_done = true;
        // Меняем диалог на "Пусто." для следующих разов
        dialog_lines = ["* Пусто."];
    }
    // Объект не уничтожаем
}