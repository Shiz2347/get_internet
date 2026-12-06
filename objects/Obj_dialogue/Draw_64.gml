if (!variable_instance_exists(id, "lines")) exit;
if (array_length(lines) == 0) exit;

draw_set_font(fnt_dialogue);

var _w = display_get_gui_width();
var _h = display_get_gui_height();
var _current = lines[page];
var _full_len = string_length(_current.text);
var _is_typing = (char_count < _full_len);

// 1. Затемнение фона
draw_set_alpha(0.6);
draw_set_color(c_black);
draw_rectangle(0, 0, _w, _h, false);
draw_set_alpha(1);

// 2. Рисуем портрет (Незнакомец слева, ГГ справа, с твоей скоростью анимации)
var _spr = _is_typing ? _current.spr_talk : _current.spr_idle;
if (_spr != noone && sprite_exists(_spr)) {
    var _portrait_x = (_current.side == "right") ? (_w - 250) : 250;
    var _frame = variable_instance_exists(id, "anim_frame") ? floor(anim_frame) : 0;
    draw_sprite_ext(_spr, _frame, _portrait_x, _h - 250, 2, 2, 0, c_white, 1);
}

// 3. Прямоугольник окна диалога внизу экрана
draw_set_color(c_dkgray);
draw_rectangle(100, _h - 250, _w - 100, _h - 40, false);
draw_set_color(c_white);
draw_rectangle(100, _h - 250, _w - 100, _h - 40, true);

// 4. Имя говорящего
draw_set_color(c_yellow);
draw_text(130, _h - 235, _current.name);

// 5. Текст, который печатается по буквам
draw_set_color(c_white);
var _visible_text = string_copy(_current.text, 1, floor(char_count));
draw_text_ext(130, _h - 195, _visible_text, 28, _w - 260);

// 6. Кнопки выбора или подсказка продолжения (появляются, когда фраза допечаталась)
if (!_is_typing) {
    if (array_length(_current.choices) > 0) {
        for (var i = 0; i < array_length(_current.choices); i++) {
            var _btn_y = _h - 310 - (array_length(_current.choices) - 1 - i) * 50;
            var _is_sel = (i == selected_choice);
            
            draw_set_color(_is_sel ? c_yellow : c_dkgray);
            draw_rectangle(150, _btn_y, 650, _btn_y + 40, false);
            
            draw_set_color(c_white);
            draw_rectangle(150, _btn_y, 650, _btn_y + 40, true);
            
            draw_set_color(_is_sel ? c_black : c_white);
            var _prefix = _is_sel ? "> " : "  ";
            draw_text(165, _btn_y + 10, _prefix + _current.choices[i].label);
        }
    } else {
        draw_set_color(c_ltgray);
        draw_text(_w - 380, _h - 75, "[Space] Continue >>");
    }
}
