if (global.game_state == GAME_STATE.END_BATTLE || global.game_state == GAME_STATE.MAP) {
	exit;
}

event_inherited();
hud_x = display_get_gui_width() - gui_right_margin;
hud_y = display_get_gui_height() - gui_bottom_margin;
