if (global.game_state == GAME_STATE.MAP || global.game_state == GAME_STATE.END_BATTLE) {
	exit;
}

event_inherited();
draw_text(hud_x, hud_y + end_text_y_offset, "END");
draw_text(hud_x, hud_y + turn_text_y_offset, "TURN");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
