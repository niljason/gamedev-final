if (global.game_state == GAME_STATE.MAP || global.game_state == GAME_STATE.END_BATTLE) {
	hovered = false;
	exit;
}

event_inherited();
hud_y = display_get_gui_height() - gui_bottom_margin;
