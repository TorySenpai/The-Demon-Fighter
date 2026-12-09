if (image_index == 0 && keyboard_check_pressed(ord("Z"))) {
    global.new_game = true;
    room_goto(global.start_room); // теперь это число (индекс комнаты)
}