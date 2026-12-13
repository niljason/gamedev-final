event_inherited();
is_displayed = (global.game_state != GAME_STATE.MAP and global.game_state != GAME_STATE.END_BATTLE)
hud_x = display_get_gui_width() - gui_right_margin;
hud_y = display_get_gui_height() / 2 + gui_y_offset;

if (
	!global.input_locked
	&& hovered
	&& mouse_check_button_pressed(mb_left)
	&& global.game_state == GAME_STATE.PLAYER_TURN
) {
	global.game_state = GAME_STATE.END_TURN;
}

end_turn_tooltip.x = hud_x - pile_width / 2 - end_turn_tooltip.width - 2 * end_turn_tooltip.padding - 16;
end_turn_tooltip.y = hud_y - end_turn_tooltip.height / 2;
end_turn_tooltip.visible = (
	!global.input_locked
	&& hovered
	&& global.game_state == GAME_STATE.PLAYER_TURN
);
