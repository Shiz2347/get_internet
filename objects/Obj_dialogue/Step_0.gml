if (keyboard_check_pressed(vk_escape)) {
    instance_destroy();
    exit;
}

if (!variable_instance_exists(id, "lines")) exit;
if (array_length(lines) == 0) exit;

var _current = lines[page];
var _full_len = string_length(_current.text);
var _is_typing = (char_count < _full_len);

// Крутим кадр анимации строго со скоростью, которую ты выставила в настройках самого спрайта!
var _spr = _is_typing ? _current.spr_talk : _current.spr_idle;
if (_spr != noone && sprite_exists(_spr)) {
    var _fps = sprite_get_speed(_spr);
    var _frames = sprite_get_number(_spr);
    if (!variable_instance_exists(id, "anim_frame")) anim_frame = 0;
    anim_frame += _fps / game_get_speed(gamespeed_fps);
    if (anim_frame >= _frames) anim_frame -= _frames;
}

// 1. Постепенная печать текста
if (_is_typing) {
    char_count += text_speed;
    if (char_count > _full_len) char_count = _full_len;
}

var _has_choices = (array_length(_current.choices) > 0);
var _confirm = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);

// 2. Выбор вариантов ответа
if (!_is_typing && _has_choices) {
    var _up = keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up);
    var _down = keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down);
    
    if (_up) {
        selected_choice--;
        if (selected_choice < 0) selected_choice = array_length(_current.choices) - 1;
    }
    if (_down) {
        selected_choice++;
        if (selected_choice >= array_length(_current.choices)) selected_choice = 0;
    }
    
    if (_confirm) {
        var _next_id = _current.choices[selected_choice].next_id;
        lines = get_dialogue(_next_id);
        page = 0;
        char_count = 0;
        selected_choice = 0;
        anim_frame = 0;
    }
}
// 3. Обычное продолжение диалога
else if (_confirm) {
    if (_is_typing) {
        char_count = _full_len;
    } else {
        page++;
        if (page >= array_length(lines)) {
            instance_destroy();
        } else {
            char_count = 0;
            selected_choice = 0;
            anim_frame = 0;
        }
    }
}
