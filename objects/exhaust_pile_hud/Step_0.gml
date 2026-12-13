if (global.game_state == GAME_STATE.END_BATTLE || global.game_state == GAME_STATE.MAP) {
	exhaust_pile_tooltip.visible = false;
	is_displayed = false
	exit;
}
is_displayed = true

event_inherited();
hud_x = display_get_gui_width() - gui_right_margin;
hud_y = display_get_gui_height() - gui_bottom_margin;

exhaust_pile_tooltip.x = hud_x - pile_width / 2 - exhaust_pile_tooltip.width - 16;
exhaust_pile_tooltip.y = hud_y - exhaust_pile_tooltip.height / 2;
exhaust_pile_tooltip.visible = !global.input_locked && hovered;
