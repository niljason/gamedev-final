if (
	global.game_state == GAME_STATE.END_BATTLE
	|| (global.game_state == GAME_STATE.MAP && pile_key != "deck")
) {
	hovered = false;
	exit;
}

if (global.input_locked) {
	hovered = false;
	exit;
}

event_inherited();

if (
	hovered
	&& mouse_check_button_released(mb_left)
	&& instance_exists(pile_viewer)
	&& !pile_viewer.is_open
) {
	pile_viewer.open_pile(pile_key, pile_label);
}
