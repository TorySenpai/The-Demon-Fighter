if (place_meeting(x, y, obj_player)) {
    ini_open("TDF.ini");
    ini_write_string("Save1", "room", room_get_name(room)); // сохраняем имя (например, "rm_church_into")
    ini_write_real("Save1", "x", obj_player.x);
    ini_write_real("Save1", "y", obj_player.y);
    if (variable_instance_exists(obj_player, "facing_direction")) {
        ini_write_real("Save1", "facing", obj_player.facing_direction);
    }
    ini_close();
}