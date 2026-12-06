if (global.game_state == GAME_STATE.MAP || global.game_state == GAME_STATE.END_BATTLE) {
	energy_tooltip.visible = false;
	exit;
}

hud_y = display_get_gui_height() - radius - gui_bottom_margin;
event_inherited();

energy_tooltip.x = hud_x + sprite_get_width(sprite_index) / 2 + 16;
energy_tooltip.y = hud_y - energy_tooltip.height / 2;
energy_tooltip.visible = !global.input_locked && hovered;
