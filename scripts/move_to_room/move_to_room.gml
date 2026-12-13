function move_to_room(_room) {
	// create a obj_fade with the room as the parameter, and it will transition rooms right before it destroys itself
	global.music_transition = true
	var _fade = instance_create_depth(x, y, 0, obj_fade)
	_fade.next_room = _room
}