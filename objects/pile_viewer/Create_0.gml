is_open = false;
new_open = true;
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

top_deck = false   // if viewing from top of draw pile
viewed_cards = 0 // cards to be viewed from the top of the deck

selection = false               // are we selecting a card for a card effect/event/something else?
num_selected_cards = 0 // how many cards should be selected in total
selected_cards = 0		   // currently selected cards
cancelable = false

// A FUNCTION that takes a card and does something with it
// only used if selection is true
// could be something like 
// function(card) { card.apply_upgrade() }
card_callback = undefined
can_select = undefined
preview_upgrade = false

_cards = []

function open_pile(_pile_key, _pile_label, options = {top_deck: false, viewed_cards: 0, selection: false, num_selected_cards: 0, card_callback: undefined}) {
	is_open = true;
	global.input_locked = true; // switch it
	selected_cards = 0;
	pile_key = _pile_key;
	pile_label = _pile_label;
	top_deck = options.top_deck
	viewed_cards = options.viewed_cards
	selection = options.selection
	num_selected_cards = options.num_selected_cards
	card_callback = options.card_callback
	can_select = struct_exists(options, "can_select") ? options.can_select : undefined
	preview_upgrade = struct_exists(options, "preview_upgrade") && options.preview_upgrade
	cancelable = struct_exists(options, "cancelable") ? options.cancelable : false
	scroll_y = 0;
	scroll_target_y = 0;
}

// sorts alphabetically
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
	if (top_deck) {
		viewed_cards = min(viewed_cards, len)
		num_selected_cards = min(num_selected_cards, len)
		if (num_selected_cards == 0) {
			exit_pile()
			return
		}
	}
	var sorted_array_length = top_deck ? viewed_cards : len;
	var sorted = array_create(sorted_array_length);
	if (top_deck) { // for peek
		// copies the last 3 cards to the sorted array, which are the top 3 cards in draw
		array_copy(sorted, 0, cards, len - viewed_cards, viewed_cards)
		// displays cards in draw order
		sorted = array_reverse(sorted)
	} else {
		array_copy(sorted, 0, cards, 0, len);
		if (pile_key != "deck") {
			array_sort(sorted, pile_sorter);
		}
	}
	if (preview_upgrade) {
		var _upgradeable_cards = [];
		for (var i = 0; i < array_length(sorted); i++) {
			if (instance_exists(sorted[i]) && can_select(sorted[i])) {
				array_push(_upgradeable_cards, sorted[i]);
			}
		}
		sorted = _upgradeable_cards;
	}
	for (var i = 0; i < array_length(sorted); i++) {
		var _card_width = global.card_width;
		var _card_height = global.card_height;
		var _header_height = header_line_height * 3;
		var _grid_width = 
			cards_per_row * _card_width
			+ (cards_per_row - 1) * global.card_offset * 0.75;
		var _grid_left = display_get_gui_width() / 2 - _grid_width / 2;
		var _grid_top = viewer_margin + _header_height;
		var _grid_bottom = display_get_gui_height() - viewer_margin;
		var _card = sorted[i];
		var _row = floor(i / cards_per_row);
		if (!instance_exists(_card)) {
			continue;
		}

		var _column = i % cards_per_row;
		var _x =
			_grid_left
			+ _card_width / 2
			+ _column * (_card_width + global.card_offset * 0.75);
		var _y = _grid_top + _card_height / 2 + _row * (_card_height + row_gap) - scroll_y;
		_card.x = _x
		_card.y = _y
	}

	// set the positions of all the cards in sorted
	return sorted;
}

// resets all the variables
function exit_pile() {
	top_deck = false
	viewed_cards = 0
	selection = false
	num_selected_cards = 0 
	selected_cards = 0		  
	is_open = false;
	new_open = true;
	card_callback = undefined
	can_select = undefined
	cancelable = false
	for (var i = 0; i < array_length(_cards); i++) {
		var _card = _cards[i];
		if (instance_exists(_cards[i])) {
			if (_card.selected) { // if the card was selected, don't do anything more with it other than deselecting
				_card.selected = false
			} else { // make the other cards invisible again
				_card.x = draw_pile_hud.x
				_card.visible = false
			}
		}
	}
}
