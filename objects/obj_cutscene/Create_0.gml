visible = true;
depth = -100000;
persistent = true;

phase = 0;
alpha = 0;
fade_speed = 0.016;
move_speed = 0.7;
player = noone;
pause_timer = 0;

if (instance_exists(obj_player)) {
    player = obj_player;
    player.can_move = false;
    player.sprite_index = spr_priest_down;
    player.image_speed = 1;
}

// === ДИАЛОГ СТРАЖНИКОВ ===
dialog_lines = [
    {speaker: "Мечник", text: "* Стоять. Далеко собрались?", sound: snd_typing},
    {speaker: "Копейщик", text: "* О, это тот самый… из храма. В рясе.", sound: snd_voice_spearman},
    {speaker: "Мечник", text: "* Я вижу, что в рясе. Я, по-твоему, слепой?", sound: snd_typing},
    {speaker: "Копейщик", text: "* Просто уточняю.", sound: snd_voice_spearman},
	{speaker: "Копейщик", text: "* В прошлый раз задержали парня в балахоне.", sound: snd_voice_spearman},
	{speaker: "Копейщик", text: "* В итоге он оказался садовником.", sound: snd_voice_spearman},
    {speaker: "Мечник", text: "*Вздох*", sound: snd_typing},
    {speaker: "Мечник", text: "* Андрей, верно? У нас к вам вопросы.", sound: snd_typing},
    {speaker: "Копейщик", text: "* Да, например, почему вы весь в чьей-то крови?", sound: snd_voice_spearman},
    {speaker: "Мечник", text: "* Копьё, не начинай. Есть протокол.", sound: snd_typing},
    {speaker: "Копейщик", text: "* Протокол-шмотокол.", sound: snd_voice_spearman},
    {speaker: "Копейщик", text: "* Он в кровище, а мы делаем вид, что всё нормально?", sound: snd_voice_spearman},
    {speaker: "Мечник", text: "* Именем короля...", sound: snd_typing},
    {speaker: "Мечник", text: "* Эм, короля...", sound: snd_typing},
    {speaker: "Мечник", text: "* Вы арестованы за убийство наставника.", sound: snd_typing},
    {speaker: "Андрей", text: "* Но я...", sound: snd_voice_Andrew},
    {speaker: "Мечник", text: "* Не начинайте. Слушать всё равно не будем.", sound: snd_typing},
    {speaker: "Мечник", text: "* У нас смена через двадцать минут кончается.", sound: snd_typing},
    {speaker: "Копейщик", text: "* Ага. Если не сдадим кого-нибудь начальству...", sound: snd_voice_spearman},
    {speaker: "Копейщик", text: "* Отправят патрулировать кладбище. Опять.", sound: snd_voice_spearman},
    {speaker: "Мечник", text: "* Кладбище — не так плохо.", sound: snd_typing},
    {speaker: "Копейщик", text: "* Ты не стоял там в прошлый вторник.", sound: snd_voice_spearman},
    {speaker: "Копейщик", text: "* Меня чуть не покусала бабка.", sound: snd_voice_spearman},
    {speaker: "Копейщик", text: "* Сказала, что я «недостаточно скорблю».", sound: snd_voice_spearman},
    {speaker: "Мечник", text: "* Ладно. Идёмте с нами. И без фокусов.", sound: snd_typing}
];

current_line = 0;
visible_characters = 0;
full_text = false;
typing_speed = 1;
typing_counter = 0;
typing_delay = 2;
last_visible_characters = 0;
dialog_active = false;

// === ПАУЗА ПЕРЕД ДИАЛОГОМ ===
wait_timer = 0;
wait_duration = 120; // 2 секунды при 60 FPS

// === ССЫЛКИ НА СТРАЖНИКОВ ===
guard_sword = noone;
guard_spear = noone;
guard_target_y = 395;   // ← координата Y, куда они должны подняться (подбери под свою комнату)
guard_move_speed = 1;   // скорость движения вверх

// === ФАЗА 5 и 6 ===
swap_timer = 0;
swap_duration = 120;  // 2 секунды паузы
move_speed_down = 0.6;

fade_speed_down = 0.01; // скорость затемнения в фазе 6 (подбери под движение)

// === ПАУЗА ПОСЛЕ ЗАТЕМНЕНИЯ ===
fade_pause_timer = 0;
fade_pause_duration = 60; // 1 секунда при 60 FPS

// === ВТОРОЙ ДИАЛОГ (после затемнения) ===
dialog_lines_2 = [
    {speaker: "Копейщик", text: "* Слушайте, а этот ваш демон...", sound: snd_voice_spearman},
    {speaker: "Копейщик", text: "* Он с рогами был? Или с крыльями? Мне для отчёта.", sound: snd_voice_spearman},
    {speaker: "Мечник", text: "* Ты должен был составить фоторобот.", sound: snd_typing},
    {speaker: "Копейщик", text: "* Составил. Получился мой дядя. Начальство не оценило.", sound: snd_voice_spearman},
    {speaker: "Мечник", text: "* Молчи Копьё, просто молчи.", sound: snd_typing}
];

fade_in_speed = 0.008;