function enemy_death(_id) {
	var _inst = global.enemy_instances;
	var _index = array_get_index(_inst, _id);
	array_delete(global.enemy_instances, _index, 1);
	array_delete(global.enemy_types, _index, 1);

	if (array_length(global.enemy_instances) > 0) {
		global.target_enemy = global.enemy_instances[0];
	} else {
		global.target_enemy = undefined;
	}
	
	var _obj = _id.object_index
	var _spawning = false
	switch(_obj) {
		case enemy_corrupted_slime: 
			spawn_enemy(enemy_big_slime, 2)	
			_spawning = true
			break
		case enemy_big_slime: 
			spawn_enemy(enemy_slime, 2)
			_spawning = true
			break
		case enemy_elder_soul:
			if(_id.killed_by_player) {
				obj_player.status_effects.strength += 3	
			}
			break
		case enemy_injured_soul:
			if(_id.killed_by_player) {
				obj_player.status_effects.vital = 1	
			}
			break
		case enemy_ill_soul:
			if(_id.killed_by_player) {
				with (obj_player) {
					var _heal = floor(max_hp / 3);
					_heal = min(_heal, max_hp - hp);
					hp += _heal;
				}
			}
			break
	}

	instance_destroy(_id);
	if(!_spawning) {
		update_enemy_pos(_index);
	}
	
	// hell hound
	if (instance_number(enemy_hellhound) == 1) {
		with (enemy_hellhound) {
			phase_turn = global.enemy_turn;
		}
	}
	
	// cursed apple
	if (obj_player.status_effects.cursed_apple) {
		heal(2, obj_player)
	}
}

function update_enemy_pos(idx) {
	for (var i = idx; i < array_length(global.enemy_instances); i++) {
		with (global.enemy_instances[i]) {
			state = ENEMY_STATE.PULLED;
			pulled_x = x - 128;
		}
	}
}

function enemy_is_next(_id) {
	for (var i = 0; i < array_length(global.enemy_instances); i++) {
		var _enemy = global.enemy_instances[i]
		if (_enemy.last_action_turn != global.enemy_turn) {
			return _enemy == _id
		}
	}
	return false
}

function spawn_enemies() {
	global.enemy_instances = [];

	var _x = room_width / 2 + 400;
	var _y = room_height / 2 + 100;
	var _offset = 128;
	
	// for trees
	var _random_val = irandom(3)

	for (var i = 0; i < array_length(global.enemy_types); i++) {
		// for specific enemies
		if (global.enemy_types[0] == enemy_slime) {
			var _set = [1, 2, 0];
			array_push(
				global.enemy_instances,
				instance_create_depth(_x + i * _offset, _y, 0, global.enemy_types[i])
			);

			var _moveset = global.enemy_instances[i].moveset;
			repeat (_set[i]) {
				array_push(_moveset, array_shift(_moveset));
			}
		} else if (global.enemy_types[0] == enemy_bloodroot_tree) {
			var _tree = instance_create_depth(_x + i * _offset, _y, 0, global.enemy_types[i])
			if (i == _random_val) {
				_tree.real_one = true
			}
			array_push(
				global.enemy_instances,
				_tree
			);
		} else if (global.enemy_types[0] == enemy_hellhound) {
			// first one does move 1, second one does move 2
			var _hound = instance_create_depth(_x + i * _offset, _y, 0, global.enemy_types[i])
			if (i == 0) {
				_hound.move_index = 1
			}
			array_push(
				global.enemy_instances,
				_hound
			);
		} else {
			array_push(
				global.enemy_instances,
				instance_create_depth(_x + i * _offset, _y, 0, global.enemy_types[i])
			);
		}
	}

	// bloodrot tree
	if (
		array_length(global.enemy_instances) > 0
		&& global.enemy_instances[0].object_index == enemy_bloodroot_tree
	) {
		global.enemy_instances[irandom(array_length(global.enemy_instances) - 1)].phase = 1;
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
	if (hit_flash > 0) {
		image_blend = c_red;
		hit_flash--;
	} else {
		image_blend = c_white;
	}
	draw_self();
	var _prev_halign = draw_get_halign()
	var _prev_valign = draw_get_valign()
	var _prev_color = draw_get_colour()
	var _hp = string(hp) + "/" + string(max_hp)
	var _hp_height = string_height(_hp)
	var _hp_width = string_width(_hp)

	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)

	draw_set_colour(c_red)
	draw_rectangle(x - sprite_width / 2, y - sprite_height / 2 - 24 - _hp_height / 2, x - sprite_width / 2 + (hp / max_hp) * sprite_width, y - sprite_height /  2 - 24 + _hp_height / 2, false)
	draw_set_colour(_prev_color)
	draw_rectangle(x - sprite_width / 2, y - sprite_height / 2 - 24 - _hp_height / 2, x + sprite_width / 2, y - sprite_height /  2 - 24 + _hp_height / 2, true)
	draw_text(
		x,
		y - sprite_height / 2 - 24,
		_hp
	);
	
	draw_set_halign(_prev_halign)
	draw_set_valign(_prev_valign)
	draw_status_icons(status_effects, x, y + sprite_height / 2 + 8);
}

function begin_enemy_action(_actor, _move, _actions) {
	var _start_x = _actor.x;
	deck_manager.combat_action = {
		actor: _actor,
		move: _move,
		actions: _actions,
		action_index: 0,
		start_x: _start_x,
		phase: "NEXT",
	};
	global.game_state = GAME_STATE.ENEMY_ACTION;
}

// value is a struct with damage & hits
// _actor is the id of the enemy
// doesn't actually use hits though for display reasons
// this function ONLY calculates the damage, doesn't modify anything
// so siphon needs to be decremented in enemy logic
function enemy_action_damage(_actor, _value) {
	var _weakness_mult = 0.75;
	var _vulnerable_mult = 1.5;
	var _damage = _value.damage + _actor.status_effects.strength - _actor.status_effects.siphon;
	_damage = max(0, _damage);
	if (_actor.status_effects.weak > 0) {
		_damage *= _weakness_mult;
	}
	if (obj_player.status_effects.vulnerable > 0) {
		_damage *= _vulnerable_mult;
	}
	if (_actor.status_effects.sharpen > 0) {
		_damage *= 1 + _actor.status_effects.sharpen/100
	}
	return floor(_damage);
	
}

function resolve_enemy_non_attack(_actor, _name, _value) {
	with (_actor) {
		switch (_name) {
			case "block":
				status_effects.block += _value;
				break;
			case "statuses":
				apply_statuses(_value, id, false);
				break;
			case "cards":
				enemy_shuffle_cards(_actor, _value);
				break;
			case "push":
				enemy_move_back(_value);
				break;
			case "pull":
				enemy_move_up(_value);
				break;
			case "summon":
				summon(_value);
				break;
			case "flames_of_hell":
				apply_flames_of_hell();
				break;
			case "stun":
				break
			case "mystery":
				if (_actor.object_index == enemy_chained_one) {
					_actor.absorb_soul()
				} else if (_actor.object_index == enemy_cursed_brazier) {
					_actor.light_enemies();
				} else {
					print("mysterious move has been called by a non chained on or brazier enemy");
				}
				break
		}
	}
}

function resolve_enemy_attack_hit(_action) {
	var _raw_damage = _action.damage;
	var _blocked = min(obj_player.status_effects.block, _raw_damage);
	var _damage = _raw_damage - _blocked;
	obj_player.status_effects.block -= _blocked;
	obj_player.hp -= _damage;
	if (_damage > 0) {
		obj_player.hit_flash = 5;
	}

}

function update_enemy_action() {
	var _action = deck_manager.combat_action;
	if (is_undefined(_action) || !instance_exists(_action.actor)) {
		deck_manager.combat_action = undefined;
		global.enemy_actions_remaining -= 1;
		global.game_state = GAME_STATE.ENEMY_TURN;
		return;
	}

	if (_action.phase == "NEXT") {
		if (_action.action_index >= array_length(_action.actions)) {
			with (_action.actor) {
				needs_damage_recalculation = true
				choose_move()
				last_action_turn = global.enemy_turn;
			}
			deck_manager.combat_action = undefined;
			global.enemy_actions_remaining -= 1;
			global.game_state = GAME_STATE.ENEMY_TURN;
			return;
		}

		var _name = _action.actions[_action.action_index];
		var _value = struct_get(_action.move, _name);
		if (_name == "attack") {
			_action.damage = enemy_action_damage(_action.actor, _value);
			_action.hits = _value.hits;
			_action.hit_index = 0;
			_action.hit_delay = 0;
			// reposition may have occurred earlier in this move, so dash and
			// return from the actor's current slot rather than the action's start.
			_action.start_x = _action.actor.x;
			var _direction = sign(obj_player.x - _action.actor.x);
			_action.dash_x = _action.start_x + _direction * _action.actor.sprite_width * 0.5;
			_action.phase = "DASH_OUT";
		} else {
			resolve_enemy_non_attack(_action.actor, _name, _value);
			_action.action_index++;
			_action.phase = "NEXT";
		}
	} else if (_action.phase == "DASH_OUT") {
		var _actor = _action.actor;
		var _dash_x = _action.dash_x;
		with (_actor) {
			x = lerp(x, _dash_x, 0.35);
		}
		if (abs(_actor.x - _dash_x) < 0.5) {
			_actor.x = _dash_x;
			_action.phase = "HIT";
		}
	} else if (_action.phase == "HIT") {
		if (_action.hit_delay > 0) {
			_action.hit_delay--;
		} else {
			resolve_enemy_attack_hit(_action);
			_action.hit_index++;
			if (_action.hit_index >= _action.hits) {
				_action.phase = "RETURN";
				if (_action.actor.status_effects.siphon > 0) {
					_action.actor.status_effects.siphon -= 1;
				}
				_action.actor.status_effects.sharpen = 0
			} else {
				_action.hit_delay = 8;
			}
		}
	} else if (_action.phase == "RETURN") {
		var _actor = _action.actor;
		var _start_x = _action.start_x;
		with (_actor) {
			x = lerp(x, _start_x, 0.35);
		}
		if (abs(_actor.x - _start_x) < 0.5) {
			_actor.x = _start_x;
			_action.action_index++;
			_action.phase = "NEXT";
		}
	}

	deck_manager.combat_action = _action;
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
				apply_statuses(_value, id, false);
				break;
			case "push":
				enemy_move_back(_value);
				break;
			case "pull":
				enemy_move_up(_value);
				break;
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

	with (id) {
		state = ENEMY_STATE.PUSHED;
		pushed_x = x + 128 * enemy_passed;
	}

	var _type = global.enemy_types[_idx];
	array_delete(global.enemy_instances, _idx, 1);
	array_insert(global.enemy_instances, _idx + enemy_passed, id);
	if (object_index == enemy_duelist) {
		move_index = _idx + enemy_passed
	}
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

	with (id) {
		state = ENEMY_STATE.PULLED;
		pulled_x = x - 128 * enemy_passed;
	}

	var _type = global.enemy_types[_idx];
	array_delete(global.enemy_instances, _idx, 1);
	array_insert(global.enemy_instances, _idx - enemy_passed, id);
	if (object_index == enemy_duelist) {
		move_index = _idx - enemy_passed
	}
	array_delete(global.enemy_types, _idx, 1);
	array_insert(global.enemy_types, _idx - enemy_passed, _type);
}

function enemy_shuffle_cards(_actor, _val) {
	for (var i = 0; i < _val.amount; i++) {
		var _card = instance_create_depth(_actor.x, _actor.y, -100, _val.card)
		_card.temporary = true
		_card.shuffling = true
		_card.shuffle_wait = 16 + i * 16
		_card.to_where = _val.where
	}
}

function spawn_enemy(_enemy, _count = 1) {
	var _front_x = room_width / 2 + 200
	var _mid_enemy_turn = (global.game_state == GAME_STATE.ENEMY_TURN or global.game_state == GAME_STATE.ENEMY_ACTION)

	for (var i = 0; i < _count; i++) {
		var _inst = instance_create_depth(_front_x + i * 128, y, 0, _enemy)
		
		if (_mid_enemy_turn) {
			_inst.last_action_turn = global.enemy_turn
		} else {
			_inst.spawned = true
			_inst.moveset = _inst.spawn_move
			global.enemy_actions_remaining += 1
		}

		array_insert(global.enemy_instances, i, _inst)
		array_insert(global.enemy_types, i, _enemy)
	}

	for (var i = _count; i < array_length(global.enemy_instances); i++) {
		with (global.enemy_instances[i]) {
			state = ENEMY_STATE.PUSHED
			pushed_x = _front_x + i * 128
		}
	}
}

function reset_enemy_status() {
	for(var i = 0; i< array_length(global.enemy_instances); i++) {
		var _enemy = global.enemy_instances[i]
		var status_names = struct_get_names(_enemy.status_effects);
		for (var j = 0; j < array_length(status_names); j++) {
			struct_set(_enemy.status_effects, status_names[j], 0);
		}
	}
}
