function play_card(_effects) {
	var _exhaust = false;
	for (var i = 0; i < array_length(_effects); i++) {
		// gets the name of the field so there's no redundant "name" field
		var _key = struct_get_names(_effects[i])[0];
		switch (_key) {
			case "heal":
				heal(struct_get(_effects[i], _key));
				break;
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

// calculates damage READ only so we can display it on cards
function get_damage(_base_damage) {
	var weakness_mult = 0.75;
	var vulnerable_mult = 1.5;
	var dmg_falloff = 0.2;

	var _target = global.target_enemy;
	var _status = obj_player.status_effects;
	var _idx = array_get_index(global.enemy_instances, _target);
	var _damage = _base_damage.damage;
	// Order:
	// additive effects like strength/siphon, then multiplicative effects like weak/vuln
	_damage += _status.strength - _status.siphon;
	// can't do negative damage
	_damage = max(0, _damage);

	if (_status.weak > 0) {
		_damage *= weakness_mult;
	}

	if (_target.status_effects.vulnerable > 0) {
		_damage *= vulnerable_mult;
	}

	_damage *= 1 - dmg_falloff * _idx;

	_damage = floor(_damage);
	return _damage;
}

function attack(_base_damage) {
	var _target = global.target_enemy;
	var _damage = get_damage(_base_damage) * _base_damage.hits;
	obj_player.status_effects.siphon = max(0, obj_player.status_effects.siphon - 1);

	if (_target != undefined) {
		var _enemy_block = _target.status_effects.block;
		if (_enemy_block > 0) {
			var _remaining_damage = max(0, _damage - _enemy_block);
			_target.status_effects.block = max(0, _enemy_block - _damage);
			_target.hp -= _remaining_damage;
		} else {
			_target.hp -= _damage;
		}

		if (_target.hp <= 0) {
			_target.state = ENEMY_STATE.DEAD;
		}
	}
}

function heal(_) {
	var _target = global.target_enemy;
	obj_player.hp += _target.status_effects.siphon;
	obj_player.hp = min(obj_player.hp, obj_player.max_hp);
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

function reset_status() {
	var status_names = struct_get_names(obj_player.status_effects);
	for (var i = 0; i < array_length(status_names); i++) {
		struct_set(obj_player.status_effects, status_names[i], 0);
	}
}

function is_rarity(_list, _rarity) {
	var _arr = [];
	for (var i = 0; i < array_length(_list); i++) {
		if (object_is_ancestor(_list[i], _rarity)) {
			array_push(_arr, _list[i]);
		}
	}
	return _arr;
}
