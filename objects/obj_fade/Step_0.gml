alpha = progress / finished

if (!switched) {
	progress++
} else {
	progress--
}

if (progress >= finished || progress < 0) {
	if (switched) {
		global.music_transition = false
		instance_destroy()
		return
	}
	room_goto(next_room)
	switched = true
}