is_open = false;
depth = -100000;
pile_key = "";
pile_label = "";
cards_per_row = 8;
row_gap = 32;
viewer_margin = 32;
header_line_height = 24;
scroll_y = 0;
scroll_target_y = 0;
scroll_step = 64;
scroll_smoothing = 0.2;
hovered_card = noone;
viewer_hover_scale = 1.25;

function open_pile(_pile_key, _pile_label) {
	is_open = true;
	global.input_locked = true; // switch it
	pile_key = _pile_key;
	pile_label = _pile_label;
	scroll_y = 0;
	scroll_target_y = 0;
	hovered_card = noone;
}

function pile_sorter(current, next) {
	if (current.name > next.name) {
		return 1;
	} else if (current.name < next.name) {
		return -1;
	}
	return 0;
}

function get_pile_cards() {
	var _deck_manager = instance_find(deck_manager, 0);
	if (!instance_exists(_deck_manager)) {
		return [];
	}
	var cards = [];
	switch (pile_key) {
		case "draw":
			cards = _deck_manager.draw;
			break;
		case "deck":
			cards = global.base_deck;
			break;
		case "discard":
			cards = _deck_manager.discard;
			break;
		case "exhaust":
			cards = _deck_manager.exhaust;
			break;
		case "oops":
			return; // implement later
	}
	var len = array_length(cards);
	var sorted = array_create(len);
	array_copy(sorted, 0, cards, 0, len);
	array_sort(sorted, pile_sorter);
	return sorted;
}

function get_card_position(_index) {
	var _card_width = global.card_width;
	var _card_height = global.card_height;
	var _grid_width =
		cards_per_row * _card_width
		+ (cards_per_row - 1) * global.card_offset * 0.75;
	var _grid_left = display_get_gui_width() / 2 - _grid_width / 2;
	var _row = floor(_index / cards_per_row);
	var _column = _index % cards_per_row;

	return {
		x: _grid_left + _card_width / 2 + _column * (_card_width + global.card_offset * 0.75),
		y: viewer_margin + header_line_height * 3 + _card_height / 2 + _row * (_card_height + row_gap) - scroll_y,
	};
}
