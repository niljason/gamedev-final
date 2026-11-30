if(global.game_state != GAME_STATE.MAP) {
	exit	
}

draw_self()
var _prev_count = array_length(prev_node)
var _offx = sprite_width/2
var _offy = sprite_height/2
if(_prev_count>0) {
	for (var i = 0; i < _prev_count; i++) {
		var _prev = prev_node[i]
		draw_line_width_colour(x + _offx, y + _offy, _prev.x + _offx, _prev.y + _offy, 8, c_white, c_white)
	}
}