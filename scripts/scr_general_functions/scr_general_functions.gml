//function setup_controls(){
//	inputs = {
//		right: ord("D"),
//		left: ord("A"),
//		up: ord("W"),
//		down: ord("S"),
//		action: ord("E"),
//		drop: ord("Q"),
//		left_click: mb_left,
//		right_click: mb_right,
//	}
//}

//function get_controls(){
//	right = keyboard_check(inputs.right);
//		right = clamp(right, 0, 1);
//	left = keyboard_check(inputs.left);
//		left = clamp(left, 0, 1);
//	down = keyboard_check(inputs.down);
//		down = clamp(down, 0, 1);
//	up = keyboard_check(inputs.up);
//		up= clamp(up, 0, 1);
//	action = keyboard_check(inputs.action) || gamepad_button_check(0, gp_face3);
//		action = clamp(action, 0, 1);
//	drop = keyboard_check(inputs.drop) || gamepad_button_check(0, gp_face2);
//		drop = clamp(drop, 0, 1);
//	left_click = mouse_check_button_pressed(inputs.left_click) || gamepad_button_check_pressed(0, gp_shoulderrb);
//		left_click = clamp(left_click, 0, 1);
//	right_click = mouse_check_button(inputs.right_click) || gamepad_button_check(0, gp_shoulderlb);
//		right_click = clamp(right_click, 0, 1);
//}

//function player_movement(){
//	var vertical_movement = down - up;
//	var horizontal_movement = right - left;

//	var lax = gamepad_axis_value(0, gp_axislh);
//	var lay = gamepad_axis_value(0, gp_axislv);

//	if(abs(lax) < 0.2){lax = 0};
//	if(abs(lay) < 0.2){lay = 0};

//	var move_x = (lax != 0 ? sign(lax) : horizontal_movement);
//	var move_y = (lay != 0 ? sign(lay) : vertical_movement);

//	is_moving = move_x != 0 || move_y != 0;

//	var dir = point_direction(0, 0, move_x, move_y);

//	x_speed = lengthdir_x(is_moving * spd, dir);
//	y_speed = lengthdir_y(is_moving * spd, dir);
//}

//function player_aim(){
//	var rax = gamepad_axis_value(0, gp_axisrh) //eixo x do analogico direito;
//	var ray = gamepad_axis_value(0, gp_axisrv) //eixo y do analogico direito;

//	var mx = mouse_x;
//	var my = mouse_y;
//	var mouse_dx = window_mouse_get_delta_x();
//	var mouse_dy = window_mouse_get_delta_y();

//	if (mouse_dx != 0 || mouse_dy != 0) {
//	    gamepad_aim = false;
//	}

//	if(abs(rax) > 0.2 || abs(ray) > 0.2){
//		gamepad_aim = true;
//		aim_dir = point_direction(0, 0, rax, ray);
//		aim_last_dir = aim_dir;
//	}

//	if(!gamepad_aim){
//		aim_dir = point_direction(x, y, mx, my);
//	    aim_last_dir = aim_dir;
//	}

//	aim_x = x + lengthdir_x(aim_distance, aim_last_dir);
//	aim_y = y + lengthdir_y(aim_distance, aim_last_dir);
//}

//function collision(argument0) {
//	var obj = argument0;
//	var sub_pixel = .5;
//	if(place_meeting(x + x_speed, y, obj)) {
		
//		var pixel_check = sub_pixel * sign(x_speed);
		
//		while(!place_meeting(x + pixel_check, y, obj)) {
//			x += pixel_check;
//		}
		
//		x_speed = 0;
//	}
	
//	if(place_meeting(x, y + y_speed, obj)) {
//		var pixel_check = sub_pixel * sign(y_speed);
//		while(!place_meeting(x, y + pixel_check, obj)) {
//			y += pixel_check;
//		}
		
//		y_speed = 0;
//	}
//}

//function semi_collision(argument0, argument1){
//	var obj = argument0;
//	var dir = argument1;
	
//	var vertical = false;
//	var horizontal = false;
	
//	switch(dir){
//		case "up":
//			vertical = y_speed > 0; 
//		break;
			
//		case "down":
//			vertical = y_speed < 0;
//		break;
		
//		case "right":
//			horizontal = x_speed > 0;
//		break;
		
//		case "left":
//			horizontal = x_speed < 0;
//		break;
//	}
	
//	if(horizontal){
//		if(place_meeting(x + x_speed, y, obj)) {
//			while(!place_meeting(x + sign(x_speed), y, obj)) {
//				x += sign(x_speed);
//			}
		
//			x_speed = 0;
//		}
//	}
	
//	if(vertical){
//		if(place_meeting(x, y + y_speed, obj)) {
//			while(!place_meeting(x, y + sign(y_speed), obj)) {
//				y += sign(y_speed);
//			}
		
//			y_speed = 0;
//		}
//	}
//}

//function move_porta(_x, _y) {
//    x = _x;
//    y = _y;
//    notify_connectors();
//}

//function rotate_porta(_angle) {
//    image_angle = _angle;
//    notify_connectors();
//}

//function notify_connectors() {
//    var len = array_length(connectors);
//    var dir = image_angle;

//    for (var i = 0; i < len; i++) {
//        var _item = connectors[i];
//        var ang = _item.dir_from_owner + dir;

//        _item.x = x + lengthdir_x(_item.len_from_owner, ang);
//        _item.y = y + lengthdir_y(_item.len_from_owner, ang);
//        _item.image_angle = dir;
//    }
//}

//function attached_movement(){
//	array_foreach(connectors, function(_item){
//		var dx = lengthdir_x(_item.len_from_owner, _item.dir_from_owner + _item.image_angle);
//		var dy = lengthdir_y(_item.len_from_owner, _item.dir_from_owner + _item.image_angle);
	
//		_item.x = x + dx;
//		_item.y = y + dy;
//		_item.image_angle = image_angle;
//	})
//}