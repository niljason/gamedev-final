if (state == ENEMY_STATE.DEAD) {
	exit;
}

// draw hitbox
//draw_set_colour(c_red);
//draw_set_alpha(0.5);
//draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
//draw_set_alpha(1);
//draw_set_colour(c_white);

if (state == ENEMY_STATE.IDLE) {
	draw_enemy_info();
} else if (state == ENEMY_STATE.PULLED) {
	draw_enemy_info();
} else if (state == ENEMY_STATE.PUSHED) {
	draw_enemy_info();
}

var _next_move = moveset[move_index];
var _keys = struct_get_names(_next_move);
array_sort(_keys, true);
var _line_height = 24;

var _item_number = 0;
var _intent_icons = [];
for (var i = 0; i < array_length(_keys); i++) {
	var _key = _keys[i];
	var _value = struct_get(_next_move, _key);

	if (_key == "attack") {
		var _damage = shown_damage;
		var _display_damage = string(_damage);
		if (_value.hits > 1) {
			_display_damage += "x" + string(_value.hits);
		}
		array_push(
			_intent_icons,
			{name: "attack", value: _damage, display_value: _display_damage}
		);
		continue;
	} else if (_key == "statuses") {
		var _has_enemy_buff = false;
		var _has_player_debuff = false;
		for (var j = 0; j < array_length(_value); j++) {
			var _status = _value[j];
			if (struct_exists(_status, "targets")) {
				if (_status.targets.enemy || _status.targets.all_enemies) {
					_has_enemy_buff = true;
				}
				if (_status.targets.player) {
					_has_player_debuff = true;
				}
			} else {
				array_push(_intent_icons, _status);
			}
		}
		if (_has_enemy_buff) {
			// Do not reveal the specific effect an enemy intends to apply to itself.
			array_push(_intent_icons, {name: "buff", value: 1, display_value: ""});
		}
		if (_has_player_debuff) {
			// Do not reveal the specific effect an enemy intends to apply to the player.
			array_push(_intent_icons, {name: "debuff", value: 1, display_value: ""});
		}
		continue;
	} else {
		var _intent_icon = get_status_icon(_key);
		if (_intent_icon != -1) {
			var _display_value = "";
			var _intent_value = 1;
			if (_key == "block" || _key == "push" || _key == "pull") {
				_intent_value = _value;
				_display_value = string(_value);
			}
			array_push(_intent_icons, {name: _key, value: _intent_value, display_value: _display_value});
			continue;
		}
	}

	draw_text(
		x - sprite_width / 2,
		y - sprite_height / 2 - 48 - _item_number * _line_height,
		_key + ": " + string(_value)
	);
	_item_number++;
}

// Intent icons stay above the enemy; active buffs and debuffs are drawn below it.
draw_status_intent_icons(_intent_icons, x, y - sprite_height / 2 - 80);
