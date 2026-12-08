if (!is_open) {
	global.input_locked = false; // not open
	exit;
}

if (keyboard_check_pressed(vk_escape)) {
	is_open = false;
	exit;
}

var _cards = get_pile_cards();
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

// base-size bounds so a card keeps its hover target without expanding its interactive area over neighbouring cards
hovered_card = noone;
var _mouse_x = device_mouse_x_to_gui(0);
var _mouse_y = device_mouse_y_to_gui(0);
for (var i = array_length(_cards) - 1; i >= 0; i--) {
	var _card = _cards[i];
	if (!instance_exists(_card)) {
		continue;
	}

	var _position = get_card_position(i);
	if (
		_mouse_x >= _position.x - global.card_width / 2
		&& _mouse_x <= _position.x + global.card_width / 2
		&& _mouse_y >= _position.y - global.card_height / 2
		&& _mouse_y <= _position.y + global.card_height / 2
	) {
		hovered_card = _card;
		break;
	}
}
