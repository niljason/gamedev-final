if (!is_open) {
	exit;
}

var _mouse_x = device_mouse_x_to_gui(0);
var _mouse_y = device_mouse_y_to_gui(0);
var _skip_position = get_skip_button_position();
var _skip_width = sprite_get_width(spr_selectable) * skip_button_scale;
var _skip_height = sprite_get_height(spr_selectable) * skip_button_scale;
skip_hovered =
	_mouse_x >= _skip_position.x - _skip_width / 2
	&& _mouse_x <= _skip_position.x + _skip_width / 2
	&& _mouse_y >= _skip_position.y - _skip_height / 2
	&& _mouse_y <= _skip_position.y + _skip_height / 2;

if (skip_hovered && mouse_check_button_pressed(mb_left)) {
	var _on_skipped = on_selection_skipped;
	close_reward_viewer();
	if (is_callable(_on_skipped)) {
		_on_skipped();
	}
	instance_destroy();
	exit;
}

hovered_card = card_collection_get_hovered(cards, get_card_position, card_scale);

if (instance_exists(hovered_card) && mouse_check_button_pressed(mb_left)) {
	var _on_selected = on_card_selected;
	var _selected_card = hovered_card;
	close_reward_viewer();
	if (is_callable(_on_selected)) {
		_on_selected(_selected_card);
	}
	instance_destroy();
}
