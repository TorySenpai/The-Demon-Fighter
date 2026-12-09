event_inherited();

dialog_name = "Колодец";
dialog_sprite = -1;
typing_sound = snd_typing;

dialog_lines = [
    "* Вы заглядываете в старый колодец.",
    "* Вода в нём тёмная, но чистая. От неё веет прохладой.",
    "* Вы умываетесь и чувствуете, как силы возвращаются.",
	"* Ваши HP были полностью восстановлены!"
];

function dialog_finish() {
    // Полное восстановление здоровья
    global.player_stats.hp = global.player_stats.max_hp;
	//звук
	audio_play_sound(snd_healing, 1, false);
}