if (global.game_state != GAME_STATE.END_BATTLE) {
	exit;
}

event_inherited();

hud_x = state ?  display_get_gui_width() / 2 : display_get_gui_width() / 2 + gui_x_offset
hud_y = state ?  display_get_gui_height() / 2 + gui_y_offset_reward : display_get_gui_height() / 2 + gui_y_offset_event;

if (!global.input_locked && hovered && mouse_check_button_pressed(mb_left)) {
	decline_handling()
}
