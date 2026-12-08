function card_collection_get_hovered(_cards, _get_card_position, _card_scale) {
	var _mouse_x = device_mouse_x_to_gui(0);
	var _mouse_y = device_mouse_y_to_gui(0);

	// Reverse order matches the draw order when card bounds overlap.
	for (var i = array_length(_cards) - 1; i >= 0; i--) {
		var _card = _cards[i];
		if (!instance_exists(_card)) {
			continue;
		}

		var _position = _get_card_position(i);
		if (
			_mouse_x >= _position.x - global.card_width * _card_scale / 2
			&& _mouse_x <= _position.x + global.card_width * _card_scale / 2
			&& _mouse_y >= _position.y - global.card_height * _card_scale / 2
			&& _mouse_y <= _position.y + global.card_height * _card_scale / 2
		) {
			return _card;
		}
	}

	return noone;
}

function draw_card_collection(_cards, _get_card_position, _hovered_card, _card_scale, _hover_scale) {
	var _hovered_card_index = -1;
	for (var i = 0; i < array_length(_cards); i++) {
		var _card = _cards[i];
		if (!instance_exists(_card)) {
			continue;
		}

		if (_card == _hovered_card) {
			_hovered_card_index = i;
			continue;
		}

		var _position = _get_card_position(i);
		draw_card_at(_card, _position.x, _position.y, _card_scale, _card_scale, false);
	}

	if (_hovered_card_index != -1) {
		var _hovered_position = _get_card_position(_hovered_card_index);
		draw_card_at(
			_hovered_card,
			_hovered_position.x,
			_hovered_position.y,
			_hover_scale,
			_hover_scale,
			true
		);
	}
}
