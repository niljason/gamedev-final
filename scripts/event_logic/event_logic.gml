function accept_handling() {
	switch (global.event) {
		case ENCOUNTER_EVENT.CAMPFIRE:
			with (obj_player) {
				var _heal = floor(max_hp / 3);
				_heal = min(_heal, max_hp - hp);
				hp += _heal;
			}

			end_event();
			break;
		case ENCOUNTER_EVENT.DEAL:
			pick_deck_card("Pick a card to remove", function(_card) {
				var _index = array_get_index(global.base_deck, _card)
				if (_index != -1) {
					array_delete(global.base_deck, _index, 1)
				}
				instance_destroy(_card)

				var _rarities = [CARD_RARITY.COMMON, CARD_RARITY.UNCOMMON, CARD_RARITY.RARE]
				var _new_card = generate_card(_rarities[weighted_choose([60, 30, 10])])
				if (!is_undefined(_new_card)) {
					shuffle_cards_into_deck([_new_card])
				}
				global.event_ending = true
			})
			break
		case ENCOUNTER_EVENT.WINE:
			pick_deck_card("Pick a card to upgrade", function(_card) {
				_card.apply_upgrade()
				obj_player.hp -= 8
				play_hurt_sound(8)
				_card.visible = false
				_card.x = draw_pile_hud.x
			}, can_upgrade, true)
			break
		case ENCOUNTER_EVENT.PAIN:
			var _count = array_length(global.elite_encounter)

			if (_count == 0) {
				print("error: no elite encounters left for event")
				end_event()
				break
			}
			
			var _elite = global.elite_encounter[irandom(_count - 1)]
			global.event = ENCOUNTER_EVENT.NONE
			global.event_ending = false
			global.combat_reward = ENCOUNTER_REWARD.ELITE_EVENT
			
			start_combat(_elite)
			break
		case ENCOUNTER_EVENT.HELPING_HAND:
			with (obj_player) {
				var _heal = 11
				_heal = min(_heal, max_hp - hp);
				hp += _heal;
			}
			
			shuffle_cards_into_deck([a_junk_card])
			break
		case ENCOUNTER_EVENT.GAMBLE:
			shuffle_cards_into_deck(reward_selection([60, 30, 10]))
			global.event_ending = true
			break
		
	}
}

function start_event(_event) {
	global.game_state = GAME_STATE.END_BATTLE;
	global.event_ending = false
	global.event = _event;
}

function end_event() {
	global.event_ending = false
	global.event = ENCOUNTER_EVENT.NONE;
	global.game_state = GAME_STATE.MAP;

	with (map_node) {
		y = ystart;
	}
}

function shuffle_cards_into_deck(_card_types) {
	var _count = array_length(_card_types)
	var _offset = 300
	var _start_x = room_width / 2 - _offset * (_count - 1) / 2

	for (var i = 0; i < _count; i++) {
		var _card = instance_create_depth(_start_x + _offset * i, room_height / 2, -100, _card_types[i])
		_card.state = CARD_STATE.DECK
		_card.visible = true
		_card.shuffling = true
		_card.shuffle_wait = 45 + i * 16
		_card.to_where = "deck"
	}
}

function is_shuffling() {
	var _shuffling = false
	with (base_card) {
		if (shuffling) {
			_shuffling = true
		}
	}
	return _shuffling
}

function pick_deck_card(_label, _callback, _can_select = undefined, _preview_upgrade = false) {
	pile_viewer.open_pile("deck", _label, {
		top_deck: false,
		viewed_cards: 0,
		selection: true,
		num_selected_cards: 1,
		card_callback: _callback,
		can_select: _can_select,
		preview_upgrade: _preview_upgrade,
		cancelable: true
	})
}

function event_info(_event) {
	switch (_event) {
		case ENCOUNTER_EVENT.CAMPFIRE:
			return ["Campfire", "Rest by the fire and heal a third of your max HP or Upgrade a card."]
		case ENCOUNTER_EVENT.DEAL:
			return ["Shady Deal", "Remove a card from your deck in exchange for a random one."]
		case ENCOUNTER_EVENT.WINE:
			return ["An Endless Fountain of Wine", "Lose 8 HP to upgrade a card. (Repeatable)"]
		case ENCOUNTER_EVENT.PAIN:
			return ["Pain for Power", "Fight an Elite. Win to reap the rewards."]
		case ENCOUNTER_EVENT.HELPING_HAND:
			return ["Evil's Helping Hand", "Heal 11 HP, but add a Junk card to your deck. (Repeatable)"]
		case ENCOUNTER_EVENT.GAMBLE:
			return ["Desperate Gamble", "Shuffle 3 random cards into your deck."]
	}
	return ["", ""]
}	

function can_upgrade(_card) {
	return !object_is_ancestor(_card.object_index, base_junk_card)
		&& !_card.upgraded
		&& variable_instance_exists(_card, "apply_upgrade")
}

function campfire_upgrade() {
	pick_deck_card("Pick a card to upgrade", function(_card) {
		_card.apply_upgrade()
		_card.visible = false
		_card.x = draw_pile_hud.x
		end_event()
	}, can_upgrade, true)
}
