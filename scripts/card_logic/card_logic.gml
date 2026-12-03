function play_card(_effects) {
	var _exhaust = false;
	for (var i = 0; i < array_length(_effects); i++) {
		// gets the name of the field so there's no redundant "name" field
		var _key = struct_get_names(_effects[i])[0];
		switch (_key) {
			case "attack":
				attack(struct_get(_effects[i], _key));
				break;
			case "block":
				gain_block(struct_get(_effects[i], _key));
				break;
			case "draw":
				draw_from_deck(struct_get(_effects[i], _key));
				break;
			case "statuses":
				var _statuses = struct_get(_effects[i], _key);
				apply_statuses(_statuses);
				break;
			case "push":
				push(struct_get(_effects[i], _key));
				break;
			case "pull":
				pull(struct_get(_effects[i], _key));
				break;
			case "exhaust":
				_exhaust = true;
				break;
			default:
				break;
		}
	}

	if (_exhaust) {
		array_push(deck_manager.exhaust, id);
	} else {
		array_push(deck_manager.discard, id);
	}
	array_delete(deck_manager.hand, array_get_index(deck_manager.hand, id), 1);
}

function attack(damage) {
	var weakness_mult = 0.75;
	var vulnerable_mult = 1.5
	var dmg_falloff = 0.1;
	var _target = global.target_enemy;
	var _status = obj_player.status_effects;
	var _idx = array_get_index(global.enemy_instances, _target);

	// Order:
	// - pos, + str, - siphon, - weak, + vuln
	damage = floor(damage * (1 - dmg_falloff * _idx));
	damage += _status.strength;

	var _siphon_stacks = _status.siphon;
	if (_siphon_stacks > 0) {
		damage = max(0, damage - _siphon_stacks);
		_status.siphon = max(0, _siphon_stacks - 1);
	}

	if (_status.weak > 0) {
		damage = floor(damage * weakness_mult);
	}
	
	if(_status.vulnerable > 0) {
		damage = floor(damage * vulnerable_mult);
	}

	if (_target != undefined) {
		var _enemy_block = _target.status_effects.block;
		if (_enemy_block > 0) {
			var _remaining_damage = max(0, damage - _enemy_block);
			_target.status_effects.block = max(0, _enemy_block - damage);
			_target.hp -= _remaining_damage;
		} else {
			_target.hp -= damage;
		}

		if (_target.hp <= 0) {
			_target.state = ENEMY_STATE.DEAD;
		}
	}
}

function gain_block(_val) {
	obj_player.status_effects.block += _val;
}

function draw_from_deck(num_cards) {
	with (deck_manager) {
		draw_cards(num_cards);
	}
}

function apply_statuses(_statuses) {
	for (var i = 0; i < array_length(_statuses); i++) {
		var _status_name = _statuses[i].name;
		var _add_val = _statuses[i].value;

		// WHOSE status to modify
		var _target_status = undefined;
		if (_statuses[i].targets.enemy && !_statuses[i].targets.all_enemies) {
			global.target_enemy.needs_damage_recalculation = true;
			_target_status = global.target_enemy.status_effects;
			var _curr_val = struct_get(_target_status, _status_name);
			struct_set(_target_status, _status_name, _curr_val + _add_val);
		} else if (_statuses[i].targets.all_enemies) {
			// unimplemented
		}
		if (_statuses[i].targets.player) {
			_target_status = obj_player.status_effects;
			var _curr_val = struct_get(_target_status, _status_name);
			struct_set(_target_status, _status_name, _curr_val + _add_val);
		}
	}
}

function push(_val) {
	if (!instance_exists(global.target_enemy) || global.target_enemy.hp <= 0) {
		return;
	}
	var _idx = array_get_index(global.enemy_instances, global.target_enemy);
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

function pull(_val) {
	if (!instance_exists(global.target_enemy) || global.target_enemy.hp <= 0) {
		return;
	}
	var _idx = array_get_index(global.enemy_instances, global.target_enemy);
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
