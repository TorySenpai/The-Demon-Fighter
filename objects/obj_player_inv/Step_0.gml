// Открываем инвентарь по нажатию 'C' (как в Undertale) или 'I'
if (keyboard_check_pressed(ord("C")) || keyboard_check_pressed(ord("I"))) {
    // Проверяем, не открыто ли меню уже
    if (!instance_exists(obj_inventory_ui)) {
        // Создаем UI на слое "GUI" (убедитесь, что такой слой есть, или используйте "")
        instance_create_depth(0, 0, -1000, obj_inventory_ui);
        
        // Ставим игру на паузу (опционально, чтобы игрок не двигался в меню)
        // В Undertale бой и меню работают в реальном времени, но для простого теста:
        // instance_change(obj_player_paused, false); 
    }
}