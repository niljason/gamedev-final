function reward_combat() {
	var _standard_odds = [60, 30, 10];
	var _elite_odds = [40, 40, 20];

	switch (global.combat_reward) {
		case ENCOUNTER_REWARD.STANDARD:
			return reward_selection(_standard_odds);
		case ENCOUNTER_REWARD.ELITE:
			return reward_selection(_elite_odds);
		case ENCOUNTER_REWARD.BOSS:
			print("end game");
			return [];
		default:
			print("ERROR IN COMBAT REWARD");
			return [];
	}
}

function add_card(_card) {
	array_push(global.base_deck, _card);
}

function reward_selection(_odds) {
	var _rarities = [CARD_RARITY.COMMON, CARD_RARITY.UNCOMMON, CARD_RARITY.RARE];
	var _selection = [];
	while (array_length(_selection) < 3) {
		var _card = generate_card(_rarities[weighted_choose(_odds)]);
		if (!array_contains(_selection, _card)) {
			array_push(_selection, _card);
		}
	}

	return _selection;
}

function generate_card(_rarity) {
	var _pool = get_rarity_pool(_rarity);

	if (array_length(_pool) == 0) {
		return undefined;
	}

	return _pool[irandom(array_length(_pool) - 1)];
}

function get_rarity_pool(_rarity) {
	switch (_rarity) {
		case CARD_RARITY.COMMON:
			return global.common;
		case CARD_RARITY.UNCOMMON:
			return global.uncommon;
		case CARD_RARITY.RARE:
			return global.rare;
		default:
			print("ERROR IN GET RARITY: " + string(_rarity));
			return [];
	}
}

function handle_card_selection(_card_types) {
	with(deck_manager) {
		var _gap = 480
		var _startx = room_width / 2 - _gap
		var _starty = room_height / 2
		var _count = array_length(selection)
	
		for (var i = 0; i < array_length(_card_types); i++) {
			var _x = _startx + _gap * i 
			var _card = instance_create_depth(_x, room_height / 2, 0, _card_types[i]);
			_card.selection_index = i
			_card.in_card_reward = true
			_card.image_xscale = 2
			_card.image_yscale = 2
			array_push(selection, _card)
		}
	}
}

function move_reward_states(_selected_index) {	
	with(deck_manager) {
		if (reward_count == 1) {
			reward_state = REWARD_STATE.CARD2
		}
		if (reward_count == 2) {
			global.game_state = GAME_STATE.MAP
			reward_state = REWARD_STATE.NONE
			reward_count = 0
		}
		// don't delete the instance that got selected
		for (var i = 0; i < array_length(selection); i++) {
			if (i != _selected_index) {
				instance_destroy(selection[i])
			} 
		}
		selection = []
	}
}