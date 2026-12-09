// Инициализация по умолчанию
global.start_room = rm_church_into; // индекс комнаты (число)
global.start_x = 160;
global.start_y = 140;
global.new_game = false;
global.title_buttons = false;

// Если есть файл сохранения
if (file_exists("TDF.ini")) {
    ini_open("TDF.ini");
    // Читаем имя комнаты как строку
    var _room_name = ini_read_string("Save1", "room", "rm_church_into");
    // Преобразуем имя в индекс (число)
    global.start_room = asset_get_index(_room_name);
    // Если комната не найдена, оставляем дефолтную
    if (global.start_room == -1) {
        global.start_room = rm_church_into;
    }
    global.start_x = ini_read_real("Save1", "x", 160);
    global.start_y = ini_read_real("Save1", "y", 140);
    ini_close();
}