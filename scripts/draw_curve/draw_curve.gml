/// draw_curve(x1,y1,x2,y2,start_angle, segments, width (optional))
//
//  Draws a curve with an arrow between two points with a given starting angle.
//
//      x1,y1       position of start of curve, real
//      x2,y2       position of end of curve, real
//      start_angle   start angle of the curve, real
//      segments      number of segments in the curve, real
//
//  modified from GMLscripts
/// GMLscripts.com/license
function draw_curve(x1,y1,x2,y2, start_angle, segments, _width = 1) {
    var dist, dist_ang, inc, draw_x, draw_y;

    dist = point_distance(x1,y1,x2,y2);
    dist_ang = angle_difference(point_direction(x1,y1,x2,y2),start_angle);
    inc = (1 / segments);

	var prev_x = x1
	var prev_y = y1
	
	var triangle_start_x = undefined;
	var triangle_start_y = undefined;
	
    draw_primitive_begin(pr_trianglestrip);
    for (var i=0; i< 0.95 * (1+inc); i+=inc) {

        draw_x = x1 + (lengthdir_x(i * dist, i * dist_ang + start_angle));
        draw_y = y1 + (lengthdir_y(i * dist, i * dist_ang + start_angle));
		
		// determine slope from previous x and y, and then add vertices to left and right
		// get negative inverse for perpendicular slope
		var _delta_y = -1 * (prev_x - draw_x)
		var _delta_x = prev_y - draw_y
		// calculate amount to multiply and add/subtract from to get the two points for width
		var _multiple = _width / (2 * sqrt(_delta_x * _delta_x + _delta_y * _delta_y))
		prev_x = draw_x
		prev_y = draw_y
		
        draw_vertex(draw_x + _multiple * _delta_x, draw_y + _multiple * _delta_y);
		draw_vertex(draw_x - _multiple * _delta_x, draw_y - _multiple * _delta_y);
		
		// when i is 90% of 1 + inc, ie when we're almost to the end, save the coordinates so we can draw a triangle later
		if (i >= 0.9 * (1 + inc) and is_undefined(triangle_start_x) and is_undefined(triangle_start_y)) {
			triangle_start_x = draw_x
			triangle_start_y = draw_y
		}
    }
    draw_primitive_end();
	// now draw the triangle
	draw_primitive_begin(pr_trianglelist);
	// determine the vertices using a similar method to before
	var _delta_y = -1 * (triangle_start_x - mouse_x)
	var _delta_x = triangle_start_y - mouse_y
	var _multiple = 90 / (2 * sqrt(_delta_x * _delta_x + _delta_y * _delta_y))
    draw_vertex(triangle_start_x + _multiple * _delta_x, triangle_start_y + _multiple * _delta_y);
	draw_vertex(triangle_start_x - _multiple * _delta_x, triangle_start_y - _multiple * _delta_y);
	draw_vertex(mouse_x, mouse_y)
	draw_primitive_end();
    return 0;
}