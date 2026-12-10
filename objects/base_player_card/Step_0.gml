if (!in_hand && !in_card_reward && !shuffling) {
	return
}

if (is_undefined(targets_single_enemy)) {
	while (true) {
		print("HELLO user, you probably added a card and you forgot to set targets_single_enemy variable. Fix your code pls.")
		print("card obj: " + string(object_index));
	}
}

event_inherited();

