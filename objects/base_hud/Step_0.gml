var _mouse_x_gui = device_mouse_x_to_gui(0);
var _mouse_y_gui = device_mouse_y_to_gui(0);

if (global.input_locked) {
	hovered = false;
} else if (hud_shape == "circle") {
	hovered = point_in_circle(_mouse_x_gui, _mouse_y_gui, hud_x, hud_y, radius);
} else {
	hovered = point_in_rectangle(
		_mouse_x_gui,
		_mouse_y_gui,
		hud_x - pile_width / 2,
		hud_y - pile_height / 2,
		hud_x + pile_width / 2,
		hud_y + pile_height / 2
	);
}
