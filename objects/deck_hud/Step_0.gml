if (global.game_state == GAME_STATE.END_BATTLE || global.game_state == GAME_STATE.MAP) {
	deck_tooltip.visible = false;
	is_displayed = false
	exit;
}
is_displayed = true

hud_x = display_get_gui_width() - gui_right_margin;
hud_y = gui_top_margin;
event_inherited();

deck_tooltip.x = hud_x - pile_width / 2 - deck_tooltip.width - 16;
deck_tooltip.y = hud_y + pile_height / 2 + 16;
deck_tooltip.visible = !global.input_locked && hovered;
