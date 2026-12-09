// Делаем объект постоянным, чтобы инвентарь не сбрасывался
instance_persistent = true;

// --- БАЗА ДАННЫХ ПРЕДМЕТОВ ---
// Используем массив структур (structs). Это современный подход в GML.
global.item_db = [
    { id: 0, name: "Сник", desc: "Восстанавливает 10 HP.", type: "consumable", heal: 10, price: 20, at: 0, df: 0 },
    { id: 1, name: "Бандана", desc: "Пахнет приключениями.", type: "armor", df: 2, at: 0, price: 50 },
    { id: 2, name: "Ржавый меч", desc: "Лучше, чем ничего.", type: "weapon", at: 3, df: 0, price: 30 },
    { id: 3, name: "Темный бургер", desc: "Восстанавливает 40 HP.", type: "consumable", heal: 40, price: 100, at: 0, df: 0 },
    { id: 4, name: "Стальной меч", desc: "Надежное оружие.", type: "weapon", at: 7, df: 0, price: 150 },
    { id: 5, name: "Кольчуга", desc: "Прочная броня.", type: "armor", df: 5, at: 0, price: 200 },
    { id: 6, name: "Шлем воина", desc: "Защищает голову.", type: "armor", df: 3, at: 0, price: 100 }
];

// --- ИНВЕНТАРЬ ИГРОКА ---
// Массив ID предметов. Например, [0, 0, 2] означает два Сника и Ржавый меч.
inventory = [0, 0, 2]; 
max_slots = 20; // Максимум предметов (как в Undertale)

// Экипировка (хранит ID экипированных предметов, -1 если пусто)
equip_weapon = -1;
equip_armor = -1;


// --- ДОБАВЬТЕ ЭТИ ДВЕ СТРОКИ ---
weapon_slots = [-1, -1, -1]; // Слоты оружия (3 слота)
armor_slots = [-1, -1, -1];  // Слоты брони (3 слота)


// Функция для добавления предмета
// Вы можете вызывать это из кода: obj_inventory_manager.add_item(1);
add_item = function(_item_id) {
    if (array_length(inventory) < max_slots) {
        array_push(inventory, _item_id);
        return true;
    }
    show_debug_message("Инвентарь полон!");
    return false;
};

// Функция удаления предмета по индексу в массиве
remove_item = function(_index) {
    if (_index >= 0 && _index < array_length(inventory)) {
        array_delete(inventory, _index, 1);
    }
};


// Функция расчета общей атаки
calculate_at = function() {
    var _total_at = 0;
    for (var i = 0; i < 3; i++) {
        if (weapon_slots[i] != -1) {
            _total_at += global.item_db[weapon_slots[i]].at;
        }
    }
    return _total_at;
};

// Функция расчета общей защиты
calculate_df = function() {
    var _total_df = 0;
    for (var i = 0; i < 3; i++) {
        if (armor_slots[i] != -1) {
            _total_df += global.item_db[armor_slots[i]].df;
        }
    }
    return _total_df;
};