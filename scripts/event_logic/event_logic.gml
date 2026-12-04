function accept_handling(){
	switch global.event {
		case ENCOUNTER_EVENT.CAMPFIRE:
			with(obj_player) {
				var _heal = floor(max_hp / 3)
				_heal = min(_heal, max_hp - hp)
				hp += _heal
			}
			
			end_event() 
			break
	}
}

function end_event() {
	global.event = 0
	global.game_state = GAME_STATE.MAP
}