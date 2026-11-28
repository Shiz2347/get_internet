is_triggered = false; // Флаг, чтобы таймер сработал только один раз
target_room = rm_level_2; // Комната, куда переносим игрока (замените на свою)
delay_time = room_speed * 2; // Задержка в 2 секунды (в новых версиях GM лучше использовать game_get_speed(gamespeed_fps) * 2)
