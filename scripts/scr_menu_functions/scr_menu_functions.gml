function open_menu() {
    global.menu_open = true;
    global.menu_selected = 0;
    if (instance_exists(obj_player)) obj_player.can_move = false;
}

function close_menu() {
    global.menu_open = false;
    if (instance_exists(obj_player)) obj_player.can_move = true;
}