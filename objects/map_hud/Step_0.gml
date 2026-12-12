if (travelling) {
	x = lerp(x, travel_to.x, travel_speed)
	y = lerp(y, travel_to.y, travel_speed)

	if (point_distance(x, y, travel_to.x, travel_to.y) < 1) {
		travelling = false
		enter_node(travel_to)
	}
	exit
}

var _node = global.current_encounter
if (!is_undefined(_node)) {
	x = _node.x
	y = _node.y
}