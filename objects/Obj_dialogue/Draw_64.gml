// В Draw GUI у obj_dialogue
var _w = display_get_gui_width();
var _h = display_get_gui_height();

// 1. Затемняем весь экран (вместо растягивания спрайта)
draw_set_alpha(0.6); // Прозрачность 60%
draw_set_color(c_black);
draw_rectangle(0, 0, _w, _h, false);
draw_set_alpha(1); // Обязательно возвращаем непрозрачность обратно!

// 2. Рисуем само диалоговое окно внизу экрана
draw_set_color(c_dkgray);
draw_rectangle(100, _h - 250, _w - 100, _h - 40, false);

// 3. Рисуем белую рамку вокруг окна
draw_set_color(c_white);
draw_rectangle(100, _h - 250, _w - 100, _h - 40, true);

// 4. Пишем тестовый текст внутри
draw_text(130, _h - 220, "Привет! Нажми ESC, чтобы закрыть диалог.");
