if (global.game_state == GAME_STATE.MAP || global.game_state == GAME_STATE.END_BATTLE) {
	exit;
}

event_inherited();
draw_set_halign(fa_left);
draw_set_valign(fa_top);
