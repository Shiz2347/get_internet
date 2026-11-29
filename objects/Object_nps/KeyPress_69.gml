// В Left Pressed у obj_npc
if (!instance_exists(Obj_dialogue)) {
    // Проверяем, что игрок стоит достаточно близко (например, ближе 150 пикселей)
    if (point_distance(x, y, Object_player.x, Object_player.y) < 150) {
        instance_create_layer(0, 0, "Instances", Obj_dialogue);
    }
}
