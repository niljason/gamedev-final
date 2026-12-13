// base deck --> every card in the deck
// change to cur deck instead for battles
global.base_deck = [];

var _deckx = draw_pile_hud.x;

function add_base_deck_card(_card_obj) {
	var _deckx = draw_pile_hud.x;
	var _card = instance_create_depth(_deckx, -200, 0, _card_obj)
	array_push(global.base_deck, _card);	
}

for (var i = 0; i < 4; i++) {
	add_base_deck_card(a_strike)
}
for (var i = 0; i < 4; i++) {
	// tetsing
	// teto???
	add_base_deck_card(s_peek)
	add_base_deck_card(a_block)
	/*
	var _reaper = instance_create_depth(_deckx, -200, 0, a_reaper);
	array_push(global.base_deck, _reaper);
	
	var _oneshot = instance_create_depth(_deckx, -200, 0, a_oneshot_test);
	array_push(global.base_deck, _oneshot);	
	var _draw = instance_create_depth(_deckx, -200, 0, a_draw_test);
	array_push(global.base_deck, _draw);
	var _weak = instance_create_depth(_deckx, -200, 0, a_weak_test)
	array_push(global.base_deck, _weak);
	var _siphon = instance_create_depth(_deckx, -200, 0, a_siphon_test)
	array_push(global.base_deck, _siphon);
	var _multi_status = instance_create_depth(_deckx, -200, 0, a_multi_status_test)
	array_push(global.base_deck, _multi_status);
	var ritual = instance_create_depth(_deckx, -200, 0, a_ritual_test)
	array_push(global.base_deck, ritual);
	var strength = instance_create_depth(_deckx, -200, 0, a_strength_test)
	array_push(global.base_deck, strength);
	var pull = instance_create_depth(_deckx, -200, 0, a_pull_test);
	array_push(global.base_deck, pull);
	var push = instance_create_depth(_deckx, -200, 0, a_push_test);
	array_push(global.base_deck, push);
	*/
}

var _drain = instance_create_depth(_deckx, -200, 0, a_drain);
array_push(global.base_deck, _drain);

draw = [];
hand = [];
discard = [];
exhaust = [];

hand_needs_reposition = false;
hand_y = room_height;
turn_start_draw = 5;
max_hand_size = 10;
// for now hand just draw 5 from draw and removes those from the draw

base_energy = 3;
combat_energy = base_energy;
energy_count = base_energy;

enum GAME_STATE {
	MAP,
	START_BATTLE,
	START_PLAYER_TURN,
	PLAYER_TURN,
	PLAY_CARD,
	PLAYER_ACTION,
	ENEMY_ACTION,
	CARD_STUFF,
	END_TURN,
	ENEMY_TURN,
	END_BATTLE,
	NOTHING,
}

global.game_state = GAME_STATE.MAP;
global.combat_turn = 0
global.enemy_turn = 0;
global.enemy_actions_remaining = 0;
global.selected_card = undefined;

// combat action has short animation that happens btw turns
combat_action = undefined;

enum CARD_RARITY {
	STARTER,
	COMMON,
	UNCOMMON,
	RARE
}

var _all_objects = asset_get_ids(asset_object)
global.common = is_rarity(_all_objects, base_common_card)
global.uncommon = is_rarity(_all_objects, base_uncommon_card)
global.rare = is_rarity(_all_objects, base_rare_card)

enum REWARD_STATE {
	NONE,
	REWARD_1,
	REWARD_2,
	REWARD_3,
}
reward_state = REWARD_STATE.NONE
reward_count = 0
selection = []
skip_button = instance_create_depth(room_width / 2, room_height / 2 + 400, 0, skip)
skip_button.image_xscale = 2
skip_button.image_yscale = 2


function draw_cards(num_cards) {
	// move all cards in draw to the draw pile's x so it looks like drawing
	array_foreach(draw, function(_card, _index) {
		_card.x = draw_pile_hud.x;
	})
	var _available_hand_slots = max(0, max_hand_size - array_length(hand));
	var _draw_count = min(num_cards, _available_hand_slots);
	for (var i = 0; i < _draw_count; i++) {
		if (array_length(draw) <= 0 && array_length(discard) > 0) {
			// Move all discarded cards into the empty draw pile, then shuffle it.
			draw = discard;
			discard = [];
			array_foreach(draw, function(_card, _index) {
				_card.x = draw_pile_hud.x;
			})
			array_shuffle_ext(draw);
		}

		if (array_length(draw) <= 0) {
			// no cards remain in either pile
			return;
		}

		// we can always determine where the y of the card is supposed to be
		var next_card = array_pop(draw);
		next_card.y = hand_y;
		next_card.card_original_y = hand_y;
		next_card.target_y = hand_y - global.card_height * 3 / 4;
		next_card.in_hand = true;
		next_card.state = CARD_STATE.HAND
		next_card.visible = true
		array_push(hand, next_card);
		hand_needs_reposition = true;
	}
}

function replace_deck_with_op_cards() {
	// Every owned card remains in base_deck while it moves between combat piles.
	// Destroy those instances first so old cards cannot be drawn later.
	for (var i = 0; i < array_length(global.base_deck); i++) {
		if (instance_exists(global.base_deck[i])) {
			instance_destroy(global.base_deck[i]);
		}
	}
	destroy_cards()

	global.base_deck = [];
	draw = [];
	hand = [];
	discard = [];
	exhaust = [];
	hand_needs_reposition = true;

	var _op_cards = [
		a_strike,
		a_oneshot_test,
		a_invulnerable_test,
		a_invulnerable_test,
		a_invulnerable_test,
	];
	for (var i = 0; i < array_length(_op_cards); i++) {
		var _card = instance_create_depth(draw_pile_hud.x, -200, 0, _op_cards[i]);
		// Test cards should always be playable, without changing normal card balance.
		_card.energy = 0;
		array_push(global.base_deck, _card);
	}

	// Make the replacement useful when testing during a player turn.
	if (global.game_state == GAME_STATE.PLAYER_TURN) {
		array_foreach(global.base_deck, function(card, index) {
			with (card.id) {
				array_push(deck_manager.draw, instance_copy(true))
			}
		})
		draw_cards(turn_start_draw);
	}
}

function handle_card_selection(_card_types) {
	var _gap = 480
	var _startx = room_width / 2 - _gap
	var _starty = room_height / 2
	var _count = array_length(selection)
	
	for (var i = 0; i < array_length(_card_types); i++) {
		var _x = _startx + _gap * i 
		var _card = instance_create_depth(_x, room_height / 2, 0, _card_types[i]);
		_card.selection_index = i
		_card.in_card_reward = true
		_card.state = CARD_STATE.REWARD
		_card.image_xscale = 2
		_card.image_yscale = 2
		array_push(selection, _card)
	}
	
	// show the skip button
	skip.visible = true
}

function handle_trinket_selection() {
	var _startx = room_width / 2
	var _starty = room_height / 2
	
	var _trinket = instance_create_depth(_startx, _starty, 0, array_pop(global.trinket_pool));
	_trinket.in_reward = true
	_trinket.image_xscale = 2.5
	_trinket.image_yscale = 2.5

	skip.visible = true
}

function move_reward_states(_selected_index) {	
	if (reward_count == 1) {
		reward_state = REWARD_STATE.REWARD_2
	}
	if (reward_count == 2) {
		if(global.combat_reward == ENCOUNTER_REWARD.ELITE) {
			reward_state = REWARD_STATE.REWARD_3
		}
		else {
			global.game_state = GAME_STATE.MAP
			reward_state = REWARD_STATE.NONE
			reward_count = 0
			skip.visible = false
		}
	}
	if (reward_count == 3) {
		global.game_state = GAME_STATE.MAP
		reward_state = REWARD_STATE.NONE
		reward_count = 0
		skip.visible = false
	}
	
	// don't delete the instance that got selected
	for (var i = 0; i < array_length(selection); i++) {
		if (i != _selected_index) {
			instance_destroy(selection[i])
		} 
	}
	selection = []
}

function display_event() {
	if(global.event == ENCOUNTER_EVENT.CAMPFIRE) {
		draw_sprite_ext(
		spr_campfire,
		0,
		display_get_gui_width() / 2 + 228,
		display_get_gui_height() / 2,
		2,
		2,
		0,
		c_white,
		1
	);
	}
}

function player_death() {
    if (instance_exists(death_screen_hud)){
		return
	}
	global.game_state = GAME_STATE.NOTHING
	instance_deactivate_all(true)
    instance_create_depth(0, 0, -1000, death_screen_hud)
}

function select_hand_card(_card) {
	if (
		global.input_locked
		|| global.game_state != GAME_STATE.PLAYER_TURN
		|| !instance_exists(_card)
		|| !array_contains(hand, _card)
	) {
		return false;
	}

	if (!is_undefined(global.selected_card) && instance_exists(global.selected_card)) {
		global.selected_card.state = CARD_STATE.HAND;
	}

	_card.state = CARD_STATE.TARGETING;
	global.selected_card = _card;
	hand_needs_reposition = true;
	return true;
}

function open_pile_viewer(_pile_key, _pile_label) {
	if (
		global.input_locked
		|| global.game_state == GAME_STATE.MAP
		|| global.game_state == GAME_STATE.END_BATTLE
	) {
		return;
	}

	var _viewer = instance_find(pile_viewer, 0);
	if (instance_exists(_viewer) && !_viewer.is_open) {
		_viewer.open_pile(_pile_key, _pile_label);
	}
}

function destroy_pile(card, index) {
	instance_destroy(card.id)
}

function destroy_cards() {
	array_foreach(draw, destroy_pile)
	array_foreach(hand, destroy_pile)
	array_foreach(discard, destroy_pile)
	array_foreach(exhaust, destroy_pile)
	draw = [];
	hand = [];
	discard = [];
	exhaust = [];
}