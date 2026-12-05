if (global.game_state != GAME_STATE.END_BATTLE) {
	exit;
}


event_inherited();
print(hud_y)
draw_text(hud_x, hud_y, "DECLINE");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
