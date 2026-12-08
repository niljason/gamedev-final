depth = -100000;
is_open = false;
cards = [];
card_spacing = 480;
card_scale = 2;
hovered_card = noone;
viewer_hover_scale = 2.5;
skip_hovered = false;
skip_button_scale = 2;
on_card_selected = undefined;
on_selection_skipped = undefined;

function open_selection(_cards, _on_selected, _on_skipped) {
	is_open = true;
	global.input_locked = true;
	cards = _cards;
	on_card_selected = _on_selected;
	on_selection_skipped = _on_skipped;
	hovered_card = noone;
	skip_hovered = false;
}

function close_reward_viewer() {
	is_open = false;
	global.input_locked = false;
	hovered_card = noone;
	skip_hovered = false;
}

function get_card_position(_index) {
	return {
		x: display_get_gui_width() / 2 + (_index - (array_length(cards) - 1) / 2) * card_spacing,
		y: display_get_gui_height() / 2,
	};
}

function get_skip_button_position() {
	return {
		x: display_get_gui_width() / 2,
		y: display_get_gui_height() / 2 + 400,
	};
}
