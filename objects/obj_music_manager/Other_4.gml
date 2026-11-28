var _target_music = noone;

// Выбираем музыку в зависимости от текущей комнаты
switch (room) {
    case rm_menu:
    case rm_settings:
        _target_music = snd_music_menu;
        break;

    case rm_forest_1:
    case rm_forest_2:
        _target_music = snd_music_forest;
        break;

    case rm_boss:
        _target_music = snd_music_boss;
        break;
}

// Если нужный трек отличается от того, что играет сейчас
if (_target_music != current_music) {
    // Останавливаем старую музыку, если она играла
    if (current_music != noone) {
        audio_stop_sound(current_music);
    }

    // Запускаем новую музыку с зацикливанием (true)
    if (_target_music != noone) {
        audio_play_sound(_target_music, 10, true);
    }

    current_music = _target_music;
}
