global.ghost_mentor_done = false;
global.crack_done = false;
global.candle_activated = false; // подсвечник повёрнут
global.door_open = false;

global.diary_read = false;




global.menu_open = false;          // открыто ли меню
global.menu_selected = 0;          // выбранный пункт (индекс)
global.menu_state = 0;             // 0 - главное меню, 1 - подменю (инвентарь, молитвы и т.д.)
global.menu_sub_selected = 0;      // выбранный элемент в подменю

// Данные для меню (заголовки пунктов)
global.menu_items = [
    "Инвентарь",
    "Экипировка",
    "Ключи души",
    "Молитвы",
    "Статистика",
    "Настройки",
    "Вернуться в игру"
];

// Информация о персонаже (можно хранить в глобальных переменных)
global.player_name = "Андрей";
global.player_level = 1;
global.player_soul = "❤️ Душа";
global.player_blessing = "БЛАГОСЛОВЕНИЕ";
global.current_chapter = "Разрушенный мир";
global.current_location = "Притвор храма";

// Ключи души (список)
global.soul_keys = ["Библия", "Крест", "Ряза"];

// Молитвы (список)
global.prayers = ["Исцеление", "Защита", "Очищение", "Благословение"];

// Время в игре (можно обновлять в Step глобального контроллера)
global.play_time = 0; // в секундах
global.save_slot = 1; // номер слота





// ========== ИНВЕНТАРЬ ==========
// Инициализация инвентаря
// Инвентарь (предметы)
global.inventory_items = [];

// Снаряжение (оружие/броня)
global.equipment_items = [];

// Слоты экипировки (хранят структуры предметов или -1)
global.equipment = {
    weapon: -1,
    armor1: -1,
    armor2: -1
};

// Статы игрока
global.player_stats = {
    hp: 20,
    max_hp: 20,
    atk: 0,
    def: 0
};
global.player_balance = 0;   // начальное значение, можно поставить 100 для теста

// Состояние инвентаря
global.inventory_open = false;

// 0 = экран предметов, 1 = экран экипировки
global.inv_screen = 0;

// Для предметов: выбранный индекс, режим (0=просмотр, 1=действие), выбранное действие
global.inv_selected = 0;
global.inv_mode = 0;
global.inv_action = 0;

// Для экипировки: выбранный индекс (сначала слоты, потом предметы)
global.equip_selected = 0;
global.equip_mode = 0;
global.equip_slot_selected = -1;


// Предметы (хилки)
array_push(global.inventory_items, {
    name: "Зелье",
    desc: "Восстанавливает +20 HP.",
    type: "consumable",
    effect: { hp: 20 }
});
array_push(global.inventory_items, {
    name: "Большое зелье",
    desc: "Восстанавливает +50 HP.",
    type: "consumable",
    effect: { hp: 50 }
});

// Экипировка
array_push(global.equipment_items, {
    name: "Меч",
    desc: "Увеличивает атаку на 5.",
    type: "weapon",
    effect: { atk: 5 }
});
array_push(global.equipment_items, {
    name: "Кольчуга",
    desc: "Увеличивает защиту на 3.",
    type: "armor",
    effect: { def: 3 }
});
array_push(global.equipment_items, {
    name: "Щит",
    desc: "Увеличивает защиту на 2.",
    type: "armor",
    effect: { def: 2 }
});