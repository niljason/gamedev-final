// Debug deck: F6 replaces the player's deck with free test cards, including
// every current common attack and a Draw test. Do not replace it during an active card animation.
if (
	keyboard_check_pressed(vk_f6)
	&& global.game_state != GAME_STATE.PLAYER_ACTION
	&& global.game_state != GAME_STATE.ENEMY_ACTION
) {
	replace_deck_with_op_cards();
}

if (
	!global.input_locked
	&& (is_undefined(global.selected_card) || !instance_exists(global.selected_card))
) {
	if (keyboard_check_pressed(ord("D"))) {
		open_pile_viewer("deck", "Deck");
	} else if (keyboard_check_pressed(ord("A"))) {
		open_pile_viewer("draw", "Draw Pile");
	} else if (keyboard_check_pressed(ord("S"))) {
		open_pile_viewer("discard", "Discard Pile");
	} else if (keyboard_check_pressed(ord("X"))) {
		open_pile_viewer("exhaust", "Exhaust Pile");
	}
}

if (!global.input_locked && global.game_state == GAME_STATE.PLAYER_TURN) {
	if (keyboard_check_pressed(ord("E"))) {
		global.game_state = GAME_STATE.END_TURN;
	} else {
		for (var i = 0; i < 10; i++) {
			var _key = ord(i == 9 ? "0" : string(i + 1));
			if (keyboard_check_pressed(_key)) {
				if (i < array_length(hand)) {
					select_hand_card(hand[array_length(hand) - 1 - i]);
				}
				break;
			}
		}
	}
}

if (global.game_state == GAME_STATE.PLAYER_ACTION) {
	update_player_card_action();
	if (instance_exists(obj_player) && obj_player.hp <= 0) {
		player_death();
	}
	exit;
} else if (global.game_state == GAME_STATE.ENEMY_ACTION) {
	update_enemy_action();
	if (instance_exists(obj_player) && obj_player.hp <= 0) {
		player_death();
	}
	exit;
} else if (global.game_state == GAME_STATE.START_BATTLE) {
	global.combat_turn = 0
	draw = [];
	
	// apply trinkets first
	for (var i = 0; i < array_length(obj_player.trinkets); i++) {
		apply_trinket_buff(obj_player.trinkets[i], "combat_buff")
	}
	
	// Innate cards are placed on top of the shuffled draw pile for the opening hand.
	var _innate_cards = [];
	var _normal_cards = [];
	for (var i = 0; i < array_length(global.base_deck); i++) {
		var _card = global.base_deck[i];
		if (_card.innate) {
			with (_card.id) {
				array_push(_innate_cards, instance_copy(true));
			}
		} else {
			with (_card.id) {
				array_push(_normal_cards, instance_copy(true));
			}
		}
	}
	array_shuffle_ext(_normal_cards);
	array_shuffle_ext(_innate_cards);
	draw = _normal_cards;
	for (var i = 0; i < array_length(_innate_cards); i++) {
		array_push(draw, _innate_cards[i]);
	}
	
	global.game_state = GAME_STATE.START_PLAYER_TURN;
} else if (global.game_state == GAME_STATE.START_PLAYER_TURN) {
	global.combat_turn += 1
	obj_player.cards_played_this_turn = 0
		
	// Conditional cards only care about statuses gained during this player turn.
	obj_player.turn_status_gains = {};

	// decrement statuses
	with (obj_player) {
		// if last turn, you had 0 weak/vuln, don't decrement because it just got applied
		// well the conditional is different, but the logic is the same
		if (last_turn_vuln != 0) {
			status_effects.vulnerable = max(0, status_effects.vulnerable - 1);
		}
		last_turn_vuln = status_effects.vulnerable
		if (last_turn_weak != 0) {
			status_effects.weak = max(0, status_effects.weak - 1);
		}
		last_turn_weak = status_effects.weak
		if (status_effects.die_active > 0 && status_effects.die > 0) {
			status_effects.die--;
		}
	}
	
	// apply trinket first
	if (obj_player.status_effects.hourglass > 0 and (global.combat_turn - 1) % 3 == 0) {
		obj_player.status_effects.next_turn_draw += 1
	}

	var _freeze = obj_player.status_effects.freeze;
	
	// has ascension power and ritual meets threshold than draw = ascension
	var _ascension_draw = (
		obj_player.status_effects.ascension > 0
		&& obj_player.status_effects.ritual >= obj_player.status_effects.ascension_threshold
	) ? obj_player.status_effects.ascension : 0;
	
	var _turn_draw_count = max(
		0,// if negative than just be 0
		turn_start_draw
		- _freeze // decrement by freeze stacks
		+ obj_player.status_effects.next_turn_draw // add extra draw from other cards
		+ _ascension_draw // add ascension draw
	);
	
	obj_player.status_effects.next_turn_draw = 0;
	
	// summoners lash
	var _next_turn_ritual = obj_player.status_effects.next_turn_ritual;
	obj_player.status_effects.ritual += _next_turn_ritual;
	record_player_status_gain("ritual", _next_turn_ritual);
	obj_player.status_effects.next_turn_ritual = 0;

	// solomonic circle (power)
	var _circle_ritual = obj_player.status_effects.solomonic_circle;
	obj_player.status_effects.ritual += _circle_ritual;
	record_player_status_gain("ritual", _circle_ritual);

	// self consumption (power)
	var _self_consumption_siphon = obj_player.status_effects.self_consumption_siphon;
	obj_player.status_effects.siphon += _self_consumption_siphon;
	record_player_status_gain("siphon", _self_consumption_siphon);
	if (_self_consumption_siphon > 0) {
		trigger_siphon_reactive_cards();
	}

	// linger (power)
	var _linger_amount = obj_player.status_effects.linger;
	if (_linger_amount > 0) {
		var _living_enemies = [];
		for (var i = 0; i < array_length(global.enemy_instances); i++) {
			var _enemy = global.enemy_instances[i];
			if (instance_exists(_enemy) && _enemy.hp > 0) {
				array_push(_living_enemies, _enemy);
			}
		}
		if (array_length(_living_enemies) > 0) {
			var _target = _living_enemies[irandom(array_length(_living_enemies) - 1)];
			_target.status_effects.siphon += _linger_amount;
			_target.needs_damage_recalculation = true;
			trigger_siphon_reactive_cards();
		}
	}

	obj_player.status_effects.block = 0;
	draw_cards(_turn_draw_count, sfx_card_draw_2)
	combat_energy = base_energy + obj_player.status_effects.self_consumption;
	energy_count = combat_energy + floor(obj_player.status_effects.ritual / 10);
	global.enemy_turn += 1;
	global.enemy_actions_remaining = instance_number(enemy_base);
	global.game_state = GAME_STATE.PLAYER_TURN;
} else if (global.game_state == GAME_STATE.END_TURN) {
	// reset selected card state since old card can be in discard
	global.selected_card = undefined;
	// decrement ritual unless Perfect Rite is active
	with (obj_player) {
		if (status_effects.perfect_rite <= 0) {
			var _ritual = status_effects.ritual - 10;
			if (_ritual > 0) {
				status_effects.ritual = 10 + floor(_ritual * 0.75);
			}
		}

		if (status_effects.die_active > 0 && status_effects.die == 0) {
			hp = 0;
		}	
	}
	
	
	// enemy block lasts through the player's turn, then expires before the enemies carry out their next moves
	with (enemy_base) {
		status_effects.block = 0;
	}

	// dont discard if freeze -- corrupted slime
	var _freeze = obj_player.status_effects.freeze == 1
	if(!_freeze) {
		var _retained_hand = [];
		var _burn_total = 0
		// discard hand
		while (array_length(hand) > 0) {
			var discarded_card = array_pop(hand);
			// retain code
			if (discarded_card.retain) {
				array_push(_retained_hand, discarded_card);
			}
			else {
				if(discarded_card.object_index == a_burn_card) {
					var _burn_damage = 2
					var _blocked = min(obj_player.status_effects.block, _burn_damage)
					obj_player.status_effects.block -= _blocked
					obj_player.hp -= _burn_damage - _blocked
					obj_player.hit_flash = 5
					_burn_total += _burn_damage - _blocked
				}
				
				discarded_card.in_hand = false;
				discarded_card.visible = false;
				discarded_card.x = draw_pile_hud.x
				discarded_card.state = CARD_STATE.DECK
				array_push(discard, discarded_card);
			}
		}
		hand = _retained_hand;
		if (_burn_total>0) {
			play_hurt_sound(_burn_total)
		}
	}
	hand_needs_reposition = true;

	global.game_state = GAME_STATE.ENEMY_TURN;
} else if (global.game_state == GAME_STATE.END_BATTLE) {
	if (reward_state != REWARD_STATE.NONE) {
		var _state = reward_state
		reward_state = REWARD_STATE.NONE
		reward_count++

		switch (global.combat_reward) {
			case ENCOUNTER_REWARD.STANDARD:
				handle_card_selection(reward_combat())
				break
			case ENCOUNTER_REWARD.ELITE:
				if (_state == REWARD_STATE.REWARD_3) {
					handle_trinket_selection()
				} else {
					handle_card_selection(reward_combat())
				}
				break
			case ENCOUNTER_REWARD.ELITE_EVENT:
				// pain event
				handle_trinket_selection()
				break
		}
	}
}

// check if the card instances need to be repositioned, which just means a card has been played/drawn/hovered
if (hand_needs_reposition) {
	var hand_size = array_length(hand);
	hand_start_x =
		room_width / 2
		+ (hand_size - 1) * (global.card_width + global.card_offset) / 2;

	// get the hovered one's index if there is one
	var _hovered_index = -1;
	for (var i = 0; i < hand_size; i++) {
		if (hand[i].hovered or hand[i].state == CARD_STATE.TARGETING) {
			_hovered_index = i;
			break;
		}
	}

	for (var i = 0; i < hand_size; i++) {
		var _card_x = hand_start_x - (global.card_width + global.card_offset) * i;
		hand[i].state_moving = true;
		hand[i].endx = _card_x;
		hand[i].card_original_x = _card_x;

		// move cards away from the card that's being hovered
		if (_hovered_index != -1 && i != _hovered_index) {
			if (_hovered_index < i) {
				hand[i].endx -= 32;
			} else {
				hand[i].endx += 32;
			}
		}
	}
	hand_needs_reposition = false;
}

// end game handling
if (instance_exists(obj_player) && obj_player.hp <= 0) {
    player_death()
}
