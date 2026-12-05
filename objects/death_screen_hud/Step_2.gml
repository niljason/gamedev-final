event_inherited();

hud_x = display_get_gui_width() / 2
hud_y = display_get_gui_height() / 2 + gui_y_offset

if (!global.input_locked && hovered && mouse_check_button_pressed(mb_left)) {
    game_restart()
}