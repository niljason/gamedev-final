if (!in_hand) {
	hovered = false;
	image_xscale = 1;
	image_yscale = 1;
	return;
}

var _prev_hover_state = hovered;
hovered = hover();
if (in_hand && _prev_hover_state != hovered) {
	deck_manager.hand_needs_reposition = true;
}

var _target_scale = in_hand_hover_scale;
var _current_scale = 1;

if (hovered) {
	image_xscale = lerp(image_xscale, _target_scale, 0.9);
	image_yscale = lerp(image_yscale, _target_scale, 0.9);
} else {
	image_xscale = lerp(image_xscale, _current_scale, 0.15);
	image_yscale = lerp(image_yscale, _current_scale, 0.15);
}

if (hovered && !global.input_locked) {
	// check enemy statuses and calculate damage if this is an attack card
	if (array_contains(asset_get_tags(object_index, asset_object), "attack")) {
		// find the damage in the effects
		var _damage = 0;
		for (var i = 0; i < array_length(card_effects); i++) {
			if (struct_exists(card_effects[i], "attack")) {
				_damage = get_damage(card_effects[i].attack);
			}
		}
		// replace damage number in text with the new number
		text = string_replace(base_text, "X", string(_damage));
	}
	if (mouse_check_button_pressed(mb_left)) {
		// play card
		var can_play_card =
			instance_exists(deck_manager)
			&& global.game_state == GAME_STATE.PLAYER_TURN
			&& deck_manager.energy_count >= energy;
		if (can_play_card) {
			var _hand_index = -1;
			// find card id in hand so we can remove it later
			for (var i = 0; i < array_length(deck_manager.hand); i++) {
				if (deck_manager.hand[i] == id) {
					_hand_index = i;
					break;
				}
			}

			deck_manager.energy_count -= energy;
			deck_manager.hand_needs_reposition = true;

			begin_player_card_action(id, card_effects);
			in_hand = false;
		}
	}
	y = lerp(y, target_y, 0.9);
} else {
	y = lerp(y, card_original_y, 0.2);
}

if (state_moving) {
	move_card(endx);
}
