name = "DefaultN";
text = "DefaultT";
base_text = text;
energy = 0;
art_sprite = noone;

card_original_y = y;
target_y = y - 64;
card_original_x = x;
target_x = room_width / 2;

in_hand = false;
in_card_reward = false;
in_hand_hover_scale = 1.5;
in_card_reward_scale = 2;
in_card_reward_hover_scale = 2.5;
selection_index = -1;
state_moving = false;
endx = x;
hovered = false;
targets_single_enemy = undefined;
retain = false;
innate = false;
old_text = "";

selected = false // for selection in piles

enum CARD_STATE {
	REWARD,
	DECK, // in any piles or viewing deck
	HAND,
	TARGETING,
}

state = CARD_STATE.DECK

shuffling = false
shuffle_wait = 0
temporary = false
to_where = ""

card_effects = [];
rarity = CARD_RARITY.STARTER;

// every card supports the same upgrade interface.
upgraded = false;
apply_upgrade = function() {
	return false;
};
