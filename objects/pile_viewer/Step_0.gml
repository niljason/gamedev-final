if (!is_open) {
	global.input_locked = false; // not open
	exit;
}

// get the pile ONCE
if (new_open) {
	new_open = false
	_cards = get_pile_cards()
	var _selectable = 0
	for (var i = 0; i < array_length(_cards); i++) {
		_cards[i].visible = true
		if (is_undefined(can_select) || can_select(_cards[i])) {
			_selectable++
		}
	}
	if (selection && _selectable == 0) {
		exit_pile()
	}
	exit
}

// can't exit out if you have to select cards
if (keyboard_check_pressed(vk_escape) and (!selection or cancelable)) {
	exit_pile()
	return
}

if (selection) {
	// if card is clicked, add selected to that card
	var _hovered_card = collision_point(mouse_x, mouse_y, _cards, false, false)
	if (_hovered_card != noone and mouse_check_button_pressed(mb_left) and (is_undefined(can_select) or can_select(_hovered_card))) {
		_hovered_card.selected = !_hovered_card.selected
		if (_hovered_card != noone and mouse_check_button_pressed(mb_left) and (is_undefined(can_select) or can_select(_hovered_card))) {
			_hovered_card.selected = !_hovered_card.selected
			play_sfx_variant([sfx_card_play_1, sfx_card_play_2])
			if (_hovered_card.selected) {
				selected_cards++
			} else {
				selected_cards--
			}
		}
		if (_hovered_card.selected) {
			selected_cards++
		} else {
			selected_cards--
		}
	}
	if (selected_cards == num_selected_cards) {
		array_foreach(_cards, function(card, index) {
			if (card.selected) {
				card_callback(card)
			}
		})
		exit_pile()
	}
}

var _header_height = header_line_height * 3;
var _total_rows = ceil(array_length(_cards) / cards_per_row);
var _content_height =
	_total_rows * global.card_height
	+ max(0, _total_rows - 1) * row_gap;
var _visible_height = display_get_gui_height() - viewer_margin * 2 - _header_height;
var _max_scroll_y = max(0, _content_height - _visible_height);

if (mouse_wheel_up()) {
	scroll_target_y -= scroll_step;
}
if (mouse_wheel_down()) {
	scroll_target_y += scroll_step;
}

scroll_target_y = clamp(scroll_target_y, 0, _max_scroll_y);
scroll_y = lerp(scroll_y, scroll_target_y, scroll_smoothing);
if (abs(scroll_target_y - scroll_y) < 1) {
	scroll_y = scroll_target_y;
}
