if (instance_exists(Object_player)) {
    // 1. Задаем нужное смещение по высоте (замени spr_player_hang на название своего спрайта висения)
    var _target_offset = -160;
    if (Object_player.sprite_index == Sprite_hang) {
        _target_offset = 190; // Поднимаем камеру еще выше при висении (подбери свое число)
    }

    // 2. Создаем переменную для плавности, если она еще не создана
    if (!variable_instance_exists(id, "current_offset")) {
        current_offset = _target_offset;
    }

    // 3. Плавно меняем высоту точки слежения (0.1 — скорость сглаживания)
    current_offset = lerp(current_offset, _target_offset, 0.1);

    // 4. Перемещаем точку слежения за игроком
    x = Object_player.x;
    y = Object_player.y + current_offset;
}
