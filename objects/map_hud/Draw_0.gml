if (global.game_state != GAME_STATE.MAP || is_undefined(global.current_encounter)) {
	exit;
}

draw_self();
