/// draw_curve(x1,y1,x2,y2,start_angle,detail)
//
//  Draws a curve between two points with a given starting angle.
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

	var prev_x = x1 + sign(x2 - x1)
	var prev_y = y1+ sign(y2 - y1)
	
    draw_primitive_begin(pr_trianglestrip);
    for (var i=0; i<1+inc; i+=inc) {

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
		
        draw_vertex(draw_x + _multiple * _delta_x,draw_y + _multiple * _delta_y);
		draw_vertex(draw_x - _multiple * _delta_x,draw_y - _multiple * _delta_y);
    }
    draw_primitive_end();
    return 0;
}