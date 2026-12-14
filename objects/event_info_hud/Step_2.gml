var _shown = global.game_state == GAME_STATE.END_BATTLE
	&& global.event != ENCOUNTER_EVENT.NONE
	&& !global.event_ending
	&& !global.input_locked

visible = _shown
if (!_shown) {
	current_event = ENCOUNTER_EVENT.NONE
	exit
}

var _left = accept_hud.hud_x - accept_hud.pile_width / 2
var _right = decline_hud.hud_x + decline_hud.pile_width / 2
var _box_width = custom_width > 0 ? custom_width : _right - _left

if (global.event != current_event || width != _box_width - 2 * padding) {
	current_event = global.event
	var _info = event_info(current_event)
	title_text = _info[0]
	description_text = _info[1]
	width = _box_width - 2 * padding

	draw_set_font(global.game_font)
	title_height = string_height_ext(title_text, separation, width / title_scale) * title_scale
	draw_set_font(global.small_font)
	description_height = string_height_ext(description_text, separation, width / desc_scale) * desc_scale
	height = padding + title_height + separation / 2 + description_height + padding
}

var _bottom = accept_hud.hud_y - accept_hud.pile_height / 2 - gap
if (current_event == ENCOUNTER_EVENT.CAMPFIRE) {
	_bottom = display_get_gui_height() / 2 - sprite_get_yoffset(spr_campfire) * 2 - gap
}

x = (_left + _right) / 2 - _box_width / 2
y = _bottom - height