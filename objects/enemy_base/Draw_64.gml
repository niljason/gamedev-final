if (state == ENEMY_STATE.DEAD) {
	exit;
}

if (state == ENEMY_STATE.IDLE) {
	draw_enemy_info();
} else if (state == ENEMY_STATE.PULLED) {
	draw_enemy_info();
	move_enemy(pulled_x);
} else if (state == ENEMY_STATE.PUSHED) {
	draw_enemy_info();
	move_enemy(pushed_x);
}

var _next_move = moveset[move_index];
var _keys = struct_get_names(_next_move);
array_sort(_keys, true);
var _line_height = 24;

var _item_number = 0;
for (var i = 0; i < array_length(_keys); i++) {
	var _key = _keys[i];
	var _value = struct_get(_next_move, _key);

	if (_key == "attack") {
		var _damage = shown_damage;
		if (_value.hits > 1) {
			_value = string(_damage) + "x" + string(_value.hits);
		} else {
			_value = string(_damage);
		}
	} else if (_key == "statuses") {
		var _statuses = _value;
		for (var j = 0; j < array_length(_statuses); j++) {
			var _status_name = _statuses[j].name;
			var _add_val = _statuses[j].value;
			draw_text(
				x - sprite_width / 2,
				y - sprite_height / 2 - 48 - _item_number * _line_height,
				_status_name + ": " + string(_add_val)
			);
			_item_number++;
		}
		continue;
	}

	draw_text(x - sprite_width / 2, y - sprite_height / 2 - 48 - _item_number * _line_height, _key + ": " + string(_value));
	_item_number++;
}
