// Если игрок не касается — сбрасываем флаг
if (!place_meeting(x, y, obj_player)) {
    triggered = false;
    exit;
}

// Не показываем, если уже открыт диалог, выбор или читалка
if (triggered) exit;
if (instance_exists(obj_dialog_box) && obj_dialog_box.active) exit;
if (instance_exists(obj_choice)) exit;

triggered = true;
dialog_show(id);