function start_combat(_encounter) {
	room_goto(rm_main)
}

function build_map() {
	
}

function random_encounter(_id) {
	if(_id.encounter_difficulty = ENCOUNTER_DIFFICULTY.TEST) {
		return [enemy_armored, enemy_status, enemy_strengthen]	
	}
	else if(_id.encounter_difficulty = ENCOUNTER_DIFFICULTY.EASY) {
		var _encounters = [
			{slime_triplets: [enemy_slime, enemy_slime, enemy_slime]},
			{two_puffs: [enemy_warrior_puff, enemy_warrior_puff]}
		]
		return _encounters[irandom(array_length(_encounters))]
	}
	else if(_id.encounter_difficulty = ENCOUNTER_DIFFICULTY.HARD) {
		
	}
	else if(_id.encounter_difficulty = ENCOUNTER_DIFFICULTY.ELITE) {
		
	}
	else if(_id.encounter_difficulty = ENCOUNTER_DIFFICULTY.BOSS) {
		
	}
	else {
		return undefined
	}
}