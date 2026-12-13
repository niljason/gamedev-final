if (global.game_state == GAME_STATE.END_BATTLE || global.game_state == GAME_STATE.MAP) {
	draw_pile_tooltip.visible = false;
	is_displayed = false
	exit;
}
is_displayed = true

event_inherited();
hud_y = display_get_gui_height() - gui_bottom_margin;

draw_pile_tooltip.x = hud_x - pile_width / 2;
draw_pile_tooltip.y = hud_y - pile_height / 2 - draw_pile_tooltip.height - 16;
draw_pile_tooltip.visible = (
	!global.input_locked
	&& hovered
	&& global.game_state != GAME_STATE.END_BATTLE
	&& global.game_state != GAME_STATE.MAP
);
