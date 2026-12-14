travelling = false
travel_to = undefined
travel_speed = 0.12

function travel_to_node(_node) {
	if (travelling) {
		return
	}
	
	if (is_undefined(global.current_encounter)) {
		x = _node.x
		y = _node.y
		arrive_wait = round(0.3 * game_get_speed(gamespeed_fps))
		audio_play_sound(sfx_token_clack, 5, false)
	}
	else {
		arrive_wait = 0
		audio_play_sound(sfx_token_slide, 5, false)
	}
	
	travelling = true
	travel_to = _node
}