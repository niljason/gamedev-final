function card_affects_enemy(_effects, _target) {
	if (!instance_exists(_target)) {
		return false;
	}
	for (var i = 0; i < array_length(_effects); i++) {
		var _key = struct_get_names(_effects[i])[0];
		if (_key == "attack" || _key == "push" || _key == "pull") {
			return true;
		}
		if (_key == "statuses") {
			var _statuses = struct_get(_effects[i], _key);
			for (var j = 0; j < array_length(_statuses); j++) {
				if (_statuses[j].targets.enemy || _statuses[j].targets.all_enemies) {
					return true;
				}
			}
		}
	}
	return false;
}

function condition_is_met(_condition, _target) {
	if (struct_exists(_condition, "player_gained_status")) {
		if (!instance_exists(obj_player)) {
			return false;
		}

		var _status_name = _condition.player_gained_status;
		var _gains = obj_player.turn_status_gains;
		return struct_exists(_gains, _status_name)
			&& struct_get(_gains, _status_name) > 0;
	}

	if (struct_exists(_condition, "player_has_status")) {
		if (!instance_exists(obj_player)) {
			return false;
		}

		var _status = _condition.player_has_status;
		return struct_exists(obj_player.status_effects, _status.name)
			&& struct_get(obj_player.status_effects, _status.name) >= _status.minimum;
	}

	if (!instance_exists(_target) || _target.hp <= 0) {
		return false;
	}

	if (struct_exists(_condition, "target_has_status")) {
		var _status_name = _condition.target_has_status;
		return struct_exists(_target.status_effects, _status_name)
			&& struct_get(_target.status_effects, _status_name) > 0;
	}

	return false;
}

function record_player_status_gain(_status_name, _amount) {
	if (_amount <= 0 || !instance_exists(obj_player)) {
		return;
	}

	var _gains = obj_player.turn_status_gains;
	var _current = struct_exists(_gains, _status_name)
		? struct_get(_gains, _status_name)
		: 0;
	struct_set(_gains, _status_name, _current + _amount);
}

function resolve_conditional_effects(_effects, _target) {
	var _resolved_effects = [];
	for (var i = 0; i < array_length(_effects); i++) {
		var _effect = _effects[i];
		var _key = struct_get_names(_effect)[0];
		if (_key == "conditional") {
			var _conditional = _effect.conditional;
			if (condition_is_met(_conditional.condition, _target)) {
				var _nested_effects = resolve_conditional_effects(_conditional.effects, _target);
				for (var j = 0; j < array_length(_nested_effects); j++) {
					array_push(_resolved_effects, _nested_effects[j]);
				}
			}
		} else {
			array_push(_resolved_effects, _effect);
		}
	}
	return _resolved_effects;
}

// Tooltips describe every possible card effect, whether or not its condition
// is currently met.
function get_card_tooltip_effects(_effects) {
	var _tooltip_effects = [];
	for (var i = 0; i < array_length(_effects); i++) {
		var _effect = _effects[i];
		if (struct_exists(_effect, "conditional")) {
			var _nested_effects = get_card_tooltip_effects(_effect.conditional.effects);
			for (var j = 0; j < array_length(_nested_effects); j++) {
				array_push(_tooltip_effects, _nested_effects[j]);
			}
		} else {
			array_push(_tooltip_effects, _effect);
		}
	}
	return _tooltip_effects;
}

function begin_player_card_action(_card, _effects, _target) {
	// Keep the selected enemy with the action. Effects can span several frames,
	// while the player moves the cursor or an enemy dies.
	_effects = resolve_conditional_effects(_effects, _target);
	var _needs_dash = card_affects_enemy(_effects, _target);
	var _start_x = obj_player.x;
	var _dash_x = _start_x;
	if (_needs_dash) {
		var _direction = sign(_target.x - obj_player.x);
		_dash_x += _direction * obj_player.sprite_width * 0.5;
	}

	deck_manager.combat_action = {
		card: _card,
		effects: _effects,
		start_x: _start_x,
		dash_x: _dash_x,
		needs_dash: _needs_dash,
		target: _target,
		before_effects_resolved: false,
		effect_index: 0,
		exhaust: false,
		phase: _needs_dash ? "DASH_OUT" : "NEXT_EFFECT",
	};
	global.game_state = GAME_STATE.PLAYER_ACTION;
	play_card_type_sound(_card)
	
}

function update_player_card_action() {
	var _action = deck_manager.combat_action;
	if (is_undefined(_action)) {
		global.game_state = GAME_STATE.PLAYER_TURN;
		return;
	}

	if (_action.phase == "DASH_OUT") {
		obj_player.x = lerp(obj_player.x, _action.dash_x, 0.35);
		if (abs(obj_player.x - _action.dash_x) < 0.5) {
			obj_player.x = _action.dash_x;
			_action.phase = "NEXT_EFFECT";
		}
	} else if (_action.phase == "NEXT_EFFECT") {
		if (!_action.before_effects_resolved) {
			if (variable_instance_exists(_action.card, "before_card_effects")) {
				_action.card.before_card_effects(_action.target);
			}
			_action.before_effects_resolved = true;
		}
		if (_action.effect_index >= array_length(_action.effects)) {
			finish_card_play(_action.card, _action.exhaust);
			_action.phase = _action.needs_dash ? "RETURN" : "COMPLETE";
		} else {
			var _effect = _action.effects[_action.effect_index];
			var _key = struct_get_names(_effect)[0];
			var _value = struct_get(_effect, _key);
			if (_key == "attack") {
				_action.damage = get_damage_against(_value, _action.target);
				_action.attack_data = _value;
				_action.hits = _value.hits;
				_action.hit_index = 0;
				_action.hit_delay = 0;
				obj_player.status_effects.siphon = max(0, obj_player.status_effects.siphon - 1);
				_action.phase = "HIT";
			} else {
				_action.exhaust = resolve_card_effect(_effect, _action.target) || _action.exhaust;
				_action.effect_index++;
				if (_key == "shuffle") {
					_action.phase = "WAIT_FOR_SHUFFLE";
				}
			}
		}
	} else if (_action.phase == "HIT") {
		if (_action.hit_delay > 0) {
			_action.hit_delay--;
		} else {
			resolve_player_attack_hit(_action);
			_action.hit_index++;
			if (_action.hit_index >= _action.hits) {
				_action.effect_index++;
				_action.phase = "NEXT_EFFECT";
			} else {
				_action.hit_delay = 8;
			}
		}
	} else if (_action.phase == "WAIT_FOR_SHUFFLE") {
		var _all_enemies_settled = true;
		for (var i = 0; i < array_length(global.enemy_instances); i++) {
			if (global.enemy_instances[i].state != ENEMY_STATE.IDLE) {
				_all_enemies_settled = false;
				break;
			}
		}
		if (_all_enemies_settled) {
			_action.phase = "NEXT_EFFECT";
		}
	} else if (_action.phase == "RETURN") {
		obj_player.x = lerp(obj_player.x, _action.start_x, 0.35);
		if (abs(obj_player.x - _action.start_x) < 0.5) {
			obj_player.x = _action.start_x;
			_action.phase = "COMPLETE";
		}
	} else if (_action.phase == "COMPLETE") {
		deck_manager.combat_action = undefined;
		global.game_state = GAME_STATE.PLAYER_TURN;
		return;
	}

	deck_manager.combat_action = _action;
}

function resolve_card_effect(_effect, _target) {
	// gets the name of the field so there's no redundant "name" field
	var _key = struct_get_names(_effect)[0];
	var _value = struct_get(_effect, _key);
	switch (_key) {
		// removed as reaper specific
		case "heal":
			heal(_value, _target);
			break;
		case "attack":
			attack(_value, _target);
			break;
		case "attack_all":
			attack_all(_value);
			break;
		case "block":
			gain_block(_value);
			break;
		case "draw":
			draw_from_deck(_value);
			break;
		case "statuses":
			apply_statuses(_value, _target, true);
			break;
		case "push":
			push(_value, _target);
			break;
		case "pull":
			pull(_value, _target);
			break;
		case "shuffle":
			shuffle_enemies();
			break;
		case "view_pile":
			pile_viewer.open_pile(_value.pile_key, _value.pile_label, _value.options)
		case "exhaust":
			return true;
	}
	return false;
}

function finish_card_play(id, _exhaust) {
	var _flames = obj_player.status_effects.flames_of_hell > 0 and obj_player.cards_played_this_turn == 0
	obj_player.cards_played_this_turn += 1

	with(obj_player) {
		var _s = status_effects
	
		// vital
		if( _s.vital > 0) {
			_s.block += _s.vital
		}
		
		// black scale
		if( _s.black_scale > 0 and asset_has_tags(id.object_index, "attack", asset_object)) {
			_s.block += 1
		}
	}

	if (_exhaust || _flames) {
		array_push(deck_manager.exhaust, id);
	} else {
		array_push(deck_manager.discard, id);
	}
	
	array_delete(deck_manager.hand, array_get_index(deck_manager.hand, id), 1);
	deck_manager.hand_needs_reposition = true;
}

function play_card(_effects, id, _target) {
	var _exhaust = false;
	if (variable_instance_exists(id, "before_card_effects")) {
		id.before_card_effects(_target);
	}
	_effects = resolve_conditional_effects(_effects, _target);
	for (var i = 0; i < array_length(_effects); i++) {
		_exhaust = resolve_card_effect(_effects[i], _target) || _exhaust;
	}
	finish_card_play(id, _exhaust);
}

function resolve_player_attack_hit(_action) {
	if (!instance_exists(_action.target)) {
		return;
	}

	var _enemy_block = _action.target.status_effects.block;
	var _remaining_damage = max(0, _action.damage - _enemy_block);
	_action.target.status_effects.block = max(0, _enemy_block - _action.damage);
	_action.target.hp -= _remaining_damage;
	resolve_unblocked_attack_reward(_action.attack_data, _remaining_damage, _action.target);
	_action.target.hit_flash = 5;
	if (_action.target.hp <= 0) {
		_action.target.state = ENEMY_STATE.DEAD;
	}
}

// calculates damage READ only so we can display it on cards
function get_damage(_base_damage, _target) {
	return get_damage_against(_base_damage, _target);
}

// Finds the first attack in an effect list, including attacks inside a
// conditional effect, so its damage can still be shown on the card
function get_card_attack_damage(_effects, _target) {
	for (var i = 0; i < array_length(_effects); i++) {
		var _effect = _effects[i];
		if (struct_exists(_effect, "attack")) {
			return get_damage(_effect.attack, _target);
		}
		if (struct_exists(_effect, "conditional")) {
			var _damage = get_card_attack_damage(_effect.conditional.effects, _target);
			if (_damage > 0) {
				return _damage;
			}
		}
	}
	return 0;
}

function get_damage_against(_base_damage, _target) {
	if (!instance_exists(_target)) {
		return 0;
	}

	var weakness_mult = 0.75;
	var vulnerable_mult = 1.5;
	var dmg_falloff = 0.2;

	var _status = obj_player.status_effects;
	var _idx = array_get_index(global.enemy_instances, _target);
	var _damage = _base_damage.damage;
	if (struct_exists(_base_damage, "damage_per_siphon")) {
		_damage += _base_damage.damage_per_siphon * _target.status_effects.siphon;
	}
	if (struct_exists(_base_damage, "bonus_damage_if_player_status")) {
		var _bonus = _base_damage.bonus_damage_if_player_status;
		if (struct_get(_status, _bonus.name) >= _bonus.minimum) {
			_damage += _bonus.damage;
		}
	}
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
	if (_target.status_effects.siphon > 0 && _status.plague > 0) {
		_damage *= 1 + _status.plague / 100;
	}

	_damage *= 1 - dmg_falloff * _idx;

	_damage = floor(_damage);
	return _damage;
}

function attack(_base_damage, _target) {
	if (!instance_exists(_target) || _target.hp <= 0) {
		return;
	}

	var _damage = get_damage_against(_base_damage, _target) * _base_damage.hits;
	obj_player.status_effects.siphon = max(0, obj_player.status_effects.siphon - 1);

	var _enemy_block = _target.status_effects.block;
	var _remaining_damage = max(0, _damage - _enemy_block);
	if (_enemy_block > 0) {
		_target.status_effects.block = max(0, _enemy_block - _damage);
		_target.hp -= _remaining_damage;
	} else {
		_target.hp -= _damage;
	}
	resolve_unblocked_attack_reward(_base_damage, _remaining_damage, _target);

	if (_target.hp <= 0) {
		_target.state = ENEMY_STATE.DEAD;
	}
}

// consumes siphon only once
function attack_all(_base_damage) {
	obj_player.status_effects.siphon = max(0, obj_player.status_effects.siphon - 1);

	for (var i = 0; i < array_length(global.enemy_instances); i++) {
		var _target = global.enemy_instances[i];
		if (!instance_exists(_target) || _target.hp <= 0) {
			continue;
		}

		var _damage = get_damage_against(_base_damage, _target) * _base_damage.hits;
		var _enemy_block = _target.status_effects.block;
		var _remaining_damage = max(0, _damage - _enemy_block);
		_target.status_effects.block = max(0, _enemy_block - _damage);
		_target.hp -= _remaining_damage;
		_target.hit_flash = 5;
		resolve_unblocked_attack_reward(_base_damage, _remaining_damage, _target);

		if (_target.hp <= 0) {
			_target.state = ENEMY_STATE.DEAD;
		}
	}
}

function resolve_unblocked_attack_reward(_attack_data, _remaining_damage, _target) {
	if (_remaining_damage <= 0) {
		return;
	}

	if (
		obj_player.status_effects.defiled > 0
		&& instance_exists(_target)
		&& _target.hp > 0
	) {
		_target.status_effects.siphon += obj_player.status_effects.defiled;
		_target.needs_damage_recalculation = true;
		trigger_siphon_reactive_cards();
	}

	if (struct_exists(_attack_data, "next_turn_ritual_on_unblocked")) {
		obj_player.status_effects.next_turn_ritual += _attack_data.next_turn_ritual_on_unblocked;
	}
}

function heal(_amount, _target) {
	if (!instance_exists(_target) || _target.hp <= 0) {
		return;
	}
	obj_player.hp += _amount;
	obj_player.hp = min(obj_player.hp, obj_player.max_hp);
}

function gain_block(_val) {
	obj_player.status_effects.block += _val;
	if (instance_exists(enemy_soul_eater) and _val > 0 and enemy_soul_eater.status_effects.sunderer == 4) {
		enemy_soul_eater.status_effects.temp_strength += 2
		enemy_soul_eater.needs_damage_recalculation = true
	}
}

function draw_from_deck(num_cards) {
	with (deck_manager) {
		draw_cards(num_cards);
	}
}

function apply_statuses(_statuses, _target, _player_applied) {
	var _applied_siphon = false;
	for (var i = 0; i < array_length(_statuses); i++) {
		var _status_name = _statuses[i].name;
		var _add_val = _statuses[i].value;
		var _remove_all = struct_exists(_statuses[i], "remove_all") && _statuses[i].remove_all;

		// WHOSE status to modify
		var _target_status = undefined;
		if (_statuses[i].targets.enemy && !_statuses[i].targets.all_enemies) {
			// A preceding effect may have killed this action's target. Do not
			// retarget or dereference its destroyed instance for a follow-up effect.
			if (instance_exists(_target) && _target.hp > 0) {
				_target.needs_damage_recalculation = true;
				_target_status = _target.status_effects;
				var _curr_val = struct_get(_target_status, _status_name);
				struct_set(_target_status, _status_name, _remove_all ? 0 : _curr_val + _add_val);
				_applied_siphon = _applied_siphon || (_status_name == "siphon" && _add_val > 0 && !_remove_all);
			}
		} else if (_statuses[i].targets.all_enemies) {
			for (var j = 0; j < array_length(global.enemy_instances); j++) {
				var _enemy = global.enemy_instances[j];
				if (instance_exists(_enemy) && _enemy.hp > 0) {
					_enemy.needs_damage_recalculation = true;
					var _enemy_statuses = _enemy.status_effects;
					var _enemy_current = struct_get(_enemy_statuses, _status_name);
					struct_set(_enemy_statuses, _status_name, _remove_all ? 0 : _enemy_current + _add_val);
					_applied_siphon = _applied_siphon || (_status_name == "siphon" && _add_val > 0 && !_remove_all);
				}
			}
		}
		if (_statuses[i].targets.player) {
			_target_status = obj_player.status_effects;
			var _curr_val = struct_get(_target_status, _status_name);
			if (_status_name == "flames_of_hell") {
				with (enemy_guardian_2) {
					array_shift(moveset)
					move_index = 0
				}
			} else if (_status_name == "freeze") {
				with (enemy_corrupted_slime) {
					array_shift(moveset)
					move_index = 0
				}
			}
			struct_set(_target_status, _status_name, _remove_all ? 0 : _curr_val + _add_val);
			if (!_remove_all) {
				record_player_status_gain(_status_name, _add_val);
			}
			_applied_siphon = _applied_siphon || (_status_name == "siphon" && _add_val > 0 && !_remove_all);
			
			// make all enemies recalculate damage if any debuffs are applied (vuln specifically)
			array_foreach(global.enemy_instances, function(inst, index) {
				inst.needs_damage_recalculation = true
			})
		}
	}

	if (_player_applied && _applied_siphon) {
		trigger_siphon_reactive_cards();
	}
}

function trigger_siphon_reactive_cards() {
	if (!instance_exists(deck_manager)) {
		return;
	}

	for (var i = array_length(deck_manager.discard) - 1; i >= 0; i--) {
		var _card = deck_manager.discard[i];
		if (
			instance_exists(_card)
			&& variable_instance_exists(_card, "return_to_hand_on_siphon")
			&& _card.return_to_hand_on_siphon
		) {
			array_delete(deck_manager.discard, i, 1);
			_card.x = draw_pile_hud.x;
			_card.y = deck_manager.hand_y;
			_card.card_original_x = draw_pile_hud.x;
			_card.visible = true;
			_card.card_original_y = deck_manager.hand_y;
			_card.target_y = deck_manager.hand_y - global.card_height * 3 / 4;
			_card.in_hand = true;
			_card.state = CARD_STATE.HAND;
			array_push(deck_manager.hand, _card);
			deck_manager.hand_needs_reposition = true;
		}
	}

	if (obj_player.status_effects.psychopomp > 0) {
		draw_from_deck(obj_player.status_effects.psychopomp);
	}
}

function push(_val, _target) {
	if (!instance_exists(_target) || _target.hp <= 0) {
		return;
	}
	var _idx = array_get_index(global.enemy_instances, _target);
	var enemy_count = array_length(global.enemy_instances);
	var enemy_passed = min(_val, enemy_count - 1 - _idx);

	for (var i = _idx + 1; i <= _idx + enemy_passed; i++) {
		with (global.enemy_instances[i]) {
			state = ENEMY_STATE.PULLED;
			pulled_x = x - 128;
		}
	}

	with (_target) {
		state = ENEMY_STATE.PUSHED;
		pushed_x = x + 128 * enemy_passed;
	}

	var _type = global.enemy_types[_idx];
	array_delete(global.enemy_instances, _idx, 1);
	array_insert(global.enemy_instances, _idx + enemy_passed, _target);
	array_delete(global.enemy_types, _idx, 1);
	array_insert(global.enemy_types, _idx + enemy_passed, _type);
}

function pull(_val, _target) {
	if (!instance_exists(_target) || _target.hp <= 0) {
		return;
	}
	var _idx = array_get_index(global.enemy_instances, _target);
	var enemy_count = array_length(global.enemy_instances);
	var enemy_passed = min(_val, _idx);

	for (var i = _idx - 1; i >= _idx - enemy_passed; i--) {
		with (global.enemy_instances[i]) {
			state = ENEMY_STATE.PUSHED;
			pushed_x = x + 128;
		}
	}

	with (_target) {
		state = ENEMY_STATE.PULLED;
		pulled_x = x - 128 * enemy_passed;
	}

	var _type = global.enemy_types[_idx];
	array_delete(global.enemy_instances, _idx, 1);
	array_insert(global.enemy_instances, _idx - enemy_passed, _target);
	array_delete(global.enemy_types, _idx, 1);
	array_insert(global.enemy_types, _idx - enemy_passed, _type);
}

function shuffle_enemies() {
	// snapshot the targets because push() and pull() update the live ordering
	// like Bloodroot Tree's move, each enemy independently chooses a direction
	var _enemies = [];
	var _enemy_count = array_length(global.enemy_instances);
	array_copy(_enemies, 0, global.enemy_instances, 0, _enemy_count);

	for (var i = 0; i < _enemy_count; i++) {
		var _amount = irandom_range(2, 3);
		if (irandom(1)) {
			push(_amount, _enemies[i]);
		} else {
			pull(_amount, _enemies[i]);
		}
	}
}

function reset_status() {
	var status_names = struct_get_names(obj_player.status_effects);
	for (var i = 0; i < array_length(status_names); i++) {
		struct_set(obj_player.status_effects, status_names[i], 0);
	}
	
	with(obj_player) {
		last_turn_vuln = 0
		last_turn_weak = 0
		cards_played_this_turn = 0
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
