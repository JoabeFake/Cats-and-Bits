draw_self();

//if(place_meeting(x, y, obj_connector)){
//	draw_set_font(fnt_m5x7);
	
//	var text = "'E' = pegar, 'Q' = soltar";
	
//    draw_text(x - string_width(text) / 2, y + 8, text);
//	draw_set_font(-1);
//}

if (hold_indicator && hold_target == noone) {
	draw_set_font(fnt_m5x7);
	
	var text = "CLIQUE PARA PEGAR";
	
    draw_text(x - string_width(text) / 2, y - 24, text);
	draw_set_font(-1);
}

if (is_dragging_wire && wire_start != noone) {
    draw_set_color(c_yellow);
    draw_line_width(wire_start.x - 1, wire_start.y - 1, x, y, 1);
	draw_set_color(-1);
}

//if(instance_exists(obj_holdable_parent)){
//	var inst = collision_circle(x, y, hold_dist/2, obj_holdable_parent, false, true);
//	draw_circle(x, y, hold_dist/2, true);
//	if(instance_exists(inst)){
//		draw_text(x, y + 32, point_distance(x, y, inst.x, inst.y));
//	}
//}



//var yy = 30;

//draw_set_font(fnt_m5x7);

//draw_set_colour(c_white);
//draw_text(20, yy, "BFS LOG:");
//yy += 20;

//for (var i = 0; i < array_length(global.debug_bfs_log); i++) {
//    draw_text(20, yy, global.debug_bfs_log[i]);
//    yy += 20;
//}

//yy += 20;
//draw_text(20, yy, "PORTA LOG:");
//yy += 20;

//for (var i = 0; i < array_length(global.debug_gate_log); i++) {
//    draw_text(20, yy, global.debug_gate_log[i]);
//    yy += 20;
//}

//draw_set_font(-1);
