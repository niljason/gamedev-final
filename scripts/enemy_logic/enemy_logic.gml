function enemy_death(_id) {
	var _inst = global.enemy_instances;
	var _index = array_get_index(_inst, _id);
	array_delete(global.enemy_instances, _index, 1);
	array_delete(global.enemy_types, _index, 1);

	if (array_length(_inst) > 0) {
		global.target_enemy = global.enemy_instances[0];
	} else {
		global.target_enemy = undefined;
	}

	instance_destroy(_id);
	update_enemy_pos(_index);
}

function update_enemy_pos(idx) {
	for (var i = idx; i < array_length(global.enemy_instances); i++) {
		with (global.enemy_instances[i]) {
			state = ENEMY_STATE.PULLED;
			pulled_x = x - 128;
		}
	}
}

function spawn_enemies() {
	global.enemy_instances = [];

	var _x = room_width / 2 + 100;
	var _y = room_height / 2;
	var _offset = 128;

	for (var i = 0; i < array_length(global.enemy_types); i++) {
		array_push(
			global.enemy_instances,
			instance_create_depth(_x + i * _offset, _y, 0, global.enemy_types[i])
		);
	}
}

function move_enemy(endx) {
	x = lerp(x, endx, 0.05);
	if (abs(endx - x) < 0.5) {
		x = endx;
	}

	if (x == endx) {
		state = ENEMY_STATE.IDLE;
	}
}

function draw_enemy_info() {
	var _offy = 24;
	var _starty = y - sprite_height / 2 + sprite_height + 16;
	draw_self();
	draw_text(x - sprite_width / 2, y - sprite_height / 2 - 24, string(hp) + "/" + string(max_hp));

	var _line = 0;
	var _keys = struct_get_names(status_effects);
	for (var i = 0; i < array_length(_keys); i++) {
		var _status = _keys[i];
		var _amount = status_effects[$ _status];

		if (_amount > 0) {
			draw_text(x - sprite_width / 2, _starty + _line * _offy, _status + ": " + string(_amount));
			_line++;
		}
		// display icon and number for future
	}
}

function enemy_turn(_move, _actions) {
	for (var i = 0; i < array_length(_actions); i++) {
		var _action = _actions[i];
		var _value = variable_struct_get(_move, _action);

		switch (_action) {
			case "attack":
				var _damage = calculate_enemy_damage(_value);
				if (status_effects.siphon > 0) {
					// need to decrement siphon here because calculation is read only
					status_effects.siphon -= 1;
				}
				// naive multiplication of damage
				_damage *= _value.hits;
				
				var _blocked = min(obj_player.status_effects.block, _damage);
				_damage -= _blocked;
				
				obj_player.status_effects.block -= _blocked;
				obj_player.hp -= _damage;
				break;
			case "block":
				status_effects.block += _value;
				break;
			case "statuses":
				// this function lives in card_logic but it can also be used here
				apply_statuses(_value);
				break;
			case "push":
				enemy_move_back(_value)
				break
			case "pull":
				enemy_move_up(_value)
				break
		}
	}
}

function enemy_move_back(_val) {
	var _idx = array_get_index(global.enemy_instances, id);
	var enemy_count = array_length(global.enemy_instances);
	var enemy_passed = min(_val, enemy_count - 1 - _idx);

	for (var i = _idx + 1; i <= _idx + enemy_passed; i++) {
		with (global.enemy_instances[i]) {
			state = ENEMY_STATE.PULLED;
			pulled_x = x - 128;
		}
	}

	with (global.target_enemy) {
		state = ENEMY_STATE.PUSHED;
		pushed_x = x + 128 * enemy_passed;
	}

	var _type = global.enemy_types[_idx];
	array_delete(global.enemy_instances, _idx, 1);
	array_insert(global.enemy_instances, _idx + enemy_passed, global.target_enemy);
	array_delete(global.enemy_types, _idx, 1);
	array_insert(global.enemy_types, _idx + enemy_passed, _type);	
}

function enemy_move_up(_val) {
	var _idx = array_get_index(global.enemy_instances, id);
	var enemy_count = array_length(global.enemy_instances);
	var enemy_passed = min(_val, _idx);

	for (var i = _idx - 1; i >= _idx - enemy_passed; i--) {
		with (global.enemy_instances[i]) {
			state = ENEMY_STATE.PUSHED;
			pushed_x = x + 128;
		}
	}

	with (global.target_enemy) {
		state = ENEMY_STATE.PULLED;
		pulled_x = x - 128 * enemy_passed;
	}

	var _type = global.enemy_types[_idx];
	array_delete(global.enemy_instances, _idx, 1);
	array_insert(global.enemy_instances, _idx - enemy_passed, global.target_enemy);
	array_delete(global.enemy_types, _idx, 1);
	array_insert(global.enemy_types, _idx - enemy_passed, _type);	
}

// value is a struct with damage & hits
// doesn't actually use hits though for display reasons
// this function ONLY calculates the damage, doesn't modify anything
// so siphon needs to be decremented in enemy logic
function calculate_enemy_damage(_value) {
	var weakness_mult = 0.75;
	var vulnerable_mult = 1.5;
	var _damage = _value.damage + status_effects.strength - status_effects.siphon;
	if (_damage < 0) {
		_damage = 0;
	}
	if (status_effects.weak > 0) {
		_damage *= weakness_mult;
	}
	if (instance_exists(obj_player) && obj_player.status_effects.vulnerable > 0) {
		_damage *= vulnerable_mult;
	}
	_damage = floor(_damage)
	return _damage;
}
