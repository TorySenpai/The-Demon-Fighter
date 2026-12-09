// Если уже говорили с призраком — удаляем его
if (global.ghost_mentor_done) {
    instance_destroy();
    exit;
}


event_inherited();

dialog_lines = [
    "* Андрей. Ты в порядке?.. Хотя глупый вопрос, сам вижу.",
    "* Этот демон… он не просто так ворвался. Он искал меня.",
    "* Я пытался сдерживать их как мог, но… время вышло.",
    "* В общем, слушай внимательно. Снизу, в храме, есть дверь.",
	"* Её не видно, но она есть.",
    "* Ключ от неё — вот. Он стеклянный, не разбей.",
	"* И, Андрей…",
	"* Береги себя, ладно?"
];
dialog_name = "Призрак Наставника";
dialog_sprite = spr_teacher_dialog; // или spr_npc
typing_sound = snd_voice_mentor;

function dialog_finish() {
	global.ghost_mentor_done = true;
    var _key = {
        name: "Стеклянный ключ",
        desc: "Загадочный ключ из чистого стекла. Внутри него мерцает свет.",
        type: "key",
        effect: { hp: 0 }
    };
    array_push(global.inventory_items, _key);
    // Уведомление с выделением слова
    var _fragments = [
        {text: "* Вы получили ", color: c_white},
        {text: "Стеклянный ключ", color: c_aqua}
    ];
    show_notification(_fragments, snd_typing);
    instance_destroy();
}