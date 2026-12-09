function show_notification(_fragments, _sound = -1) {
    if (instance_exists(obj_notification)) {
        with (obj_notification) instance_destroy();
    }
    var _notif = instance_create_depth(0, 0, 0, obj_notification);
    if (is_array(_fragments)) {
        _notif.fragments = _fragments;
    } else {
        // если передана строка, создаём один белый фрагмент
        _notif.fragments = [{text: _fragments, color: c_white}];
    }
    _notif.visible_characters = 0;
    _notif.full_text = false;
    _notif.active = true;
    _notif.current_typing_sound = (_sound == -1) ? snd_typing : _sound;
    _notif.last_visible_characters = 0;
}