if (shuffling) {
	if (shuffle_wait > 0) {
		shuffle_wait--
		exit
	}

	// pick the pile hud this card is assigned to
	var _pile = noone
	switch (to_where) {
		case "draw":
		case "top_draw":
			_pile = draw_pile_hud
			break
		case "discard":
			_pile = discard_pile_hud
			break
		case "exhaust":
			_pile = exhaust_pile_hud
			break
		case "deck":
			_pile = deck_hud
			break
		default:
			print("ERROR: card has unknown to_where: " + string(to_where))
			_pile = discard_pile_hud
			to_where = "discard"
			break
	}

	var _x = _pile.hud_x
	var _y = _pile.hud_y
	
	if (to_where == "deck") {
		_x = display_get_gui_width() - deck_hud.gui_right_margin
		_y = deck_hud.gui_top_margin
	}
	
	x = lerp(x, _x, 0.10)
	y = lerp(y, _y, 0.10)

	if (point_distance(x, y, _x, _y) < 10) {
		switch (to_where) {
			case "draw":
				var _pos = irandom(array_length(deck_manager.draw))
				array_insert(deck_manager.draw, _pos, id)
				break
			case "top_draw":
				array_push(deck_manager.draw, id)
				break
			case "discard":
				array_push(deck_manager.discard, id)
				break
			case "exhaust":
				array_push(deck_manager.exhaust, id)
				break
			case "deck": 
				add_card(id)
				break
		}
		
		shuffling = false
		visible = false
		hovered = false
		in_hand = false
		state = CARD_STATE.DECK
	}
	
	
	exit
}

if (!visible) {
	hovered = false
	return
}

if (is_undefined(targets_single_enemy)) {
	print("HELLO user, you probably added a card and you forgot to set targets_single_enemy variable. Fix your code pls.")
	print("card obj: " + string(object_index));
}

var _prev_hover_state = hovered;

// to hover over another card there must be no selected card or the selected card is this card
hovered = hover() and (is_undefined(global.selected_card) or global.selected_card == id);

if (visible && hovered && !_prev_hover_state) {
	play_sfx_variant([sfx_card_play_1, sfx_card_play_2])
}

if (in_hand && _prev_hover_state != hovered && state != CARD_STATE.TARGETING) {
	deck_manager.hand_needs_reposition = true;
}

var _target_scale = 1;
var _current_scale = 1;

if (in_hand) {
	_target_scale = 1.5;
} else if (in_card_reward) {
	_current_scale = 2;
	_target_scale = 2.5;
} else {
	_current_scale = 1;
	_target_scale = 1.2;
}

if (hovered) {
	image_xscale = lerp(image_xscale, _target_scale, 0.9);
	image_yscale = lerp(image_xscale, _target_scale, 0.9);
} else if (selected) {
	image_xscale = lerp(image_xscale, _target_scale, 0.15);
	image_yscale = lerp(image_yscale, _target_scale, 0.15);
} else {
	image_xscale = lerp(image_xscale, _current_scale, 0.15);
	image_yscale = lerp(image_yscale, _current_scale, 0.15);
}

if (in_card_reward && hovered && mouse_check_button_pressed(mb_left)) {
	add_card(id);
	var _selection_index = selection_index;
	selection_index = -1;
	in_card_reward = false;
	state = CARD_STATE.DECK
	visible = false;
	image_xscale = 1;
	image_yscale = 1;
	with (deck_manager) {
		move_reward_states(_selection_index);
	}
	return;
}

if (in_card_reward) {
	return;
} 

if (hovered && !global.input_locked and state == CARD_STATE.HAND) {
	if (mouse_check_button_pressed(mb_left) and is_undefined(global.selected_card)) {
		state = CARD_STATE.TARGETING
		global.selected_card = id
	}
	y = lerp(y, target_y, 0.2);
} else if (state == CARD_STATE.TARGETING) {
	if (targets_single_enemy and mouse_y < room_height - 3 * sprite_height / 4) {
		y = lerp(y, target_y + 30, 0.2);
		state_moving = true
		endx = target_x
	} else {
		state_moving = false
		x = lerp(x, mouse_x, 0.5);
		y = lerp(y, mouse_y, 0.5);
	}
	// play card
	var can_play_card =
		!global.input_locked
		&&
		instance_exists(deck_manager)
		&& global.game_state == GAME_STATE.PLAYER_TURN
		&& deck_manager.energy_count >= energy;
	var _mouse_pressed = !global.input_locked && mouse_check_button_pressed(mb_left)
	var _selected_enemy = collision_point(mouse_x, mouse_y, enemy_base, false, false)
	// check enemy statuses and calculate damage if this is an attack card

	if (_selected_enemy != noone and array_contains(asset_get_tags(object_index, asset_object), "attack")) {
		// find the damage in the effects
		var _damage = get_card_attack_damage(card_effects, _selected_enemy);
		if (old_text == "") { // save base text without touching other code
			old_text = text
		}
		// replace damage number in text with the new number
		text = string_replace(base_text, "X", string(_damage));
	} else if (old_text != "") {
		// replace text with base text if not hovering on anyone and base text was set before
		text = old_text
	}
	
	if (_mouse_pressed) {
		// check if clicking on an enemy
		if (can_play_card and _selected_enemy != noone and targets_single_enemy) {
			deck_manager.energy_count -= energy;
			deck_manager.hand_needs_reposition = true;
			begin_player_card_action(id, card_effects, _selected_enemy);
			x = draw_pile_hud.x
			visible = false;
			in_hand = false;
			state = CARD_STATE.DECK
		} else if (can_play_card and !targets_single_enemy) {
			deck_manager.energy_count -= energy;
			deck_manager.hand_needs_reposition = true;
			begin_player_card_action(id, card_effects, noone);
			x = draw_pile_hud.x
			visible = false;
			in_hand = false;
			state = CARD_STATE.DECK
		} else {
			state = CARD_STATE.HAND
		}
		deck_manager.hand_needs_reposition = true;
		global.selected_card = undefined
	}
	
	if (!global.input_locked && (keyboard_check_pressed(vk_escape) or mouse_check_button_pressed(mb_right))) {
		state = CARD_STATE.HAND
		deck_manager.hand_needs_reposition = true;
		global.selected_card = undefined
	}
} else if (state == CARD_STATE.HAND) {
	y = lerp(y, card_original_y, 0.2);
}

if (state_moving) {
	if (state == CARD_STATE.TARGETING) {
		move_card(endx, 0.2);
	} else if (state == CARD_STATE.HAND) {
		move_card(endx);
	}
}
