var _cam = global.camera
var _x = camera_get_view_x(_cam)
var _y = camera_get_view_y(_cam)
var _scroll = 16

if(mouse_wheel_up()) {
	_y -= 10
}

if(mouse_wheel_down()) {
	_y += 10
}

_y = clamp(_y, 0, room_height - camera_get_view_height(_cam));

camera_set_view_pos(_cam, _x, _y);