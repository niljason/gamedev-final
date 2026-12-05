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
