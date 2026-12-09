/// Step Event
// Получаем ближайшего врага
var nearest_enemy = instance_nearest(x, y, obj_enemy);

// Если враг найден
if nearest_enemy != noone {
// Если враг находится в радиусе атаки и прошло достаточно времени для следующей атаки
if distance_to_object(nearest_enemy) <= attack_range && attack_timer <= 0 {
// Создаем атаку (можно заменить на любое действие атаки)
instance_create(x, y, obj_attack);

// Сбрасываем таймер атаки
attack_timer = attack_speed;
}
else {
// Уменьшаем таймер атаки
attack_timer -= 1;
}
}

// Следим за персонажем
if instance_exists(obj_player) {
// Направляем объект к персонажу
direction = point_direction(x, y, obj_player.x, obj_player.y);

// Двигаем объект в направлении персонажа
motion_set(direction, 1);
}