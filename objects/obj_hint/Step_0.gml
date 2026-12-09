if (!instance_exists(obj_player)) exit;

// Если старый target был уничтожен — сбрасываем
if (target != noone && !instance_exists(target)) {
    target = noone;
    target_alpha = 0;
}

var _inst = instance_nearest(obj_player.x, obj_player.y, obj_interactable_parent);
if (_inst != noone) {
    var _dist = point_distance(obj_player.x, obj_player.y, _inst.x, _inst.y);
    if (_dist <= obj_player.interact_range) {
        target = _inst;
        target_alpha = 1;
    } else {
        target = noone;
        target_alpha = 0;
    }
} else {
    target = noone;
    target_alpha = 0;
}

if (alpha < target_alpha) {
    alpha = min(alpha + fade_speed, 1);
} else if (alpha > target_alpha) {
    alpha = max(alpha - fade_speed, 0);
}