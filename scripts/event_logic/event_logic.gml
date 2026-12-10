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
			// open deck
			// add a var to all cards if event is deal click card to remove
			// shuffle a card to deck
			
			break
		case ENCOUNTER_EVENT.WINE:
			// open deck
			// add a var to all cards if event is wine click card to upgrade
			
			with (obj_player) {
				hp -= 8
			}
			
			break
		case ENCOUNTER_EVENT.PAIN:
			// set global reward to just 2 trinkets
			// encounter an elite enemy 
			
			
			break
		case ENCOUNTER_EVENT.HELPING_HAND:
			with (obj_player) {
				var _heal = 11
				_heal = min(_heal, max_hp - hp);
				hp += _heal;
			}
			
			// shuffle a junk into deck
			
			break
		case ENCOUNTER_EVENT.GAMBLE:
			// shuffle 3 random cards from standard selection
			break
		
	}
}

function start_event(_event) {
	global.game_state = GAME_STATE.END_BATTLE;
	global.event = _event;
}

function end_event() {
	global.event = ENCOUNTER_EVENT.NONE;
	global.game_state = GAME_STATE.MAP;

	with (map_node) {
		y = ystart;
	}
}
