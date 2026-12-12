travelling = false
travel_to = undefined
travel_speed = 0.05

function travel_to_node(_node) {
	if (travelling) {
		return
	}
	if (is_undefined(global.current_encounter)) {
		x = _node.x
		y = _node.y + 200
	}
	travelling = true
	travel_to = _node
	audio_play_sound(sfx_token_slide, 5, false)
}