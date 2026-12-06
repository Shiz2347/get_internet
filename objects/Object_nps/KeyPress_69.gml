if (!instance_exists(Obj_dialogue)) {
    if (point_distance(x, y, Object_player.x, Object_player.y) < 300) {
        var _inst = instance_create_depth(0, 0, -9999, Obj_dialogue);
        _inst.lines = get_dialogue(dialogue_id);
    }
}
