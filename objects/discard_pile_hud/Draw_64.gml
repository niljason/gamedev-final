if (global.game_state == GAME_STATE.END_BATTLE || global.game_state == GAME_STATE.MAP) {
	exit;
}

event_inherited();

var _deck_manager = instance_find(deck_manager, 0);
var _amount = 0;
if (instance_exists(_deck_manager)) {
	_amount = array_length(_deck_manager.discard);
}

var _count_x = hud_x - sprite_get_width(sprite_index) * image_xscale / 2 + 8;
var _count_y = hud_y + sprite_get_height(sprite_index) * image_yscale / 2 - 8;
draw_set_halign(fa_left);
draw_set_valign(fa_bottom);
draw_set_color(c_black);
draw_text(_count_x + 1, _count_y + 1, string(_amount));
draw_set_color(c_white);
draw_text(_count_x, _count_y, string(_amount));
draw_set_halign(fa_left);
draw_set_valign(fa_top);
