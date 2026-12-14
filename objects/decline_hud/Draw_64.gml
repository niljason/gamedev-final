if (global.game_state != GAME_STATE.END_BATTLE || global.event == ENCOUNTER_EVENT.NONE || global.event_ending) {
	exit;
}

event_inherited();
draw_text(hud_x, hud_y, global.event == ENCOUNTER_EVENT.CAMPFIRE ? "UPGRADE" : "DECLINE")
draw_set_halign(fa_left);
draw_set_valign(fa_top);
