get_controls();

if(global.mid_transition){
	exit;
}

player_movement();
player_aim();

check_holdable();
wire_hold_handler();

var _door = instance_place(x + horizontal_movement, y, obj_door_Rework_1_2);

if(_door && _door.state == door_states.CLOSED){
	door = _door;
	//var _dir = point_direction(x, y, door.x, door.y);
	//var _dist = point_distance(x, y, door.x, door.y);
	
	global.mid_transition = true;
	_door.state = door_states.OPENING
}

//if(global.mid_transition){
//	horizontal_movement = 0;
//	vertical_movement = 0;
//	x_speed = 0;
//	y_speed = 0;
//}