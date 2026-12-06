alpha = progress / finished

if (!switched) {
	progress++
} else {
	progress--
}

if (progress >= finished || progress < 0) {
	if (switched) {
		instance_destroy()
		return
	}
	room_goto(next_room)
	switched = true
}