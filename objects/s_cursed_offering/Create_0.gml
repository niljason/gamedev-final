// Inherit the parent event
event_inherited();

energy = 3;
name = "Cursed Offering";
targets_single_enemy = false;

card_effects = [];

before_card_effects = function(_target) {
	var _exhausted_count = 0;
	for (var i = array_length(deck_manager.hand) - 1; i >= 0; i--) {
		var _card = deck_manager.hand[i];
		if (_card == id) {
			continue;
		}

		array_delete(deck_manager.hand, i, 1);
		array_push(deck_manager.exhaust, _card);
		_card.in_hand = false;
		_card.visible = false;
		_card.x = exhaust_pile_hud.x;
		_card.state = CARD_STATE.DECK;
		_exhausted_count++;
	}

	if (_exhausted_count <= 0) {
		return;
	}

	for (var i = 0; i < array_length(global.enemy_instances); i++) {
		var _enemy = global.enemy_instances[i];
		if (instance_exists(_enemy) && _enemy.hp > 0) {
			_enemy.status_effects.siphon += _exhausted_count;
			_enemy.needs_damage_recalculation = true;
		}
	}

	trigger_siphon_reactive_cards();
	deck_manager.hand_needs_reposition = true;
};

text = "Exhaust your hand. Apply 1 Siphon to all enemies for each card exhausted.";
base_text = text;

apply_upgrade = function() {
	if (upgraded) {
		return false;
	}

	upgraded = true;
	energy = 2;

	return true;
};
