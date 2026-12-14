if (global.game_state != GAME_STATE.END_BATTLE || global.event == ENCOUNTER_EVENT.NONE || global.event_ending) {
	is_displayed = false
	exit
}
is_displayed = true

event_inherited();

hud_x = display_get_gui_width() / 2 + gui_x_offset;
hud_y = display_get_gui_height() / 2 + gui_y_offset;

if (!global.input_locked && hovered && mouse_check_button_pressed(mb_left)) {
	if (global.event == ENCOUNTER_EVENT.CAMPFIRE) {
		campfire_upgrade()
	}
	else {
		end_event()
	}
}
