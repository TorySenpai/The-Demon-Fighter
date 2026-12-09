/// @function fade_to_room(room, [speed])
/// Запускает плавный переход в указанную комнату со скоростью speed (по умолчанию 0.05)
function fade_to_room(_room, _speed = 0.05) {
    // Если уже есть объект fade, удалим его (на случай повторного вызова)
    if (instance_exists(obj_fade)) {
        with (obj_fade) instance_destroy();
    }
    // Создаём новый экземпляр fade
    var _fade = instance_create_depth(0, 0, -10000, obj_fade);
    _fade.fading = true;
    _fade.alpha = 0;
    _fade.mode = 0;
    _fade.speed = _speed;
    _fade.target_room = _room;
    _fade.room_changed = false;
}