if(global.game_state == GAME_STATE.END_BATTLE) {
	if(reward_state = REWARD_STATE.CARD1) {
		selection = reward_combat()
		reward_state = REWARD_STATE.NONE	
	}
	if(array_length(selection) != 0) {
		draw_card_selection(selection)
	}
}