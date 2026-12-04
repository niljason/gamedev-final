if(global.game_state == GAME_STATE.END_BATTLE) {
	if(reward_state == REWARD_STATE.CARD1) {
		selection = reward_combat()
		reward_state = REWARD_STATE.NONE	
		reward_count++
	}
	
	else if(reward_state == REWARD_STATE.CARD2) {
		selection = reward_combat()
		reward_state = REWARD_STATE.NONE
		reward_count++
	}
	
	if(array_length(selection) != 0) {
		draw_card_selection(selection)
	}
}
