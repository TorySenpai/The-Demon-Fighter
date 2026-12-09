options = ["Да", "Нет"];   // список вариантов
selected = 0;              // текущий выбранный индекс
active = true;             // активен ли выбор
visible = true;
depth = -100000;
callback = -1;             // функция, которая вызовется при подтверждении

// Блокируем игрока, пока выбор открыт
if (instance_exists(obj_player)) obj_player.can_move = false;