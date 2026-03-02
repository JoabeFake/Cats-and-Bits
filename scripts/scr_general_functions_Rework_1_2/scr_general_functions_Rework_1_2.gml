global.mid_transition = false;

function setup_controls(){
	gamepad_aim = false;
	aim_distance = 34;
	aim_last_distance = 0;
	
	inputs = {
		right: ord("D"),
		left: ord("A"),
		up: ord("W"),
		down: ord("S"),
		action: ord("E"),
		drop: ord("Q"),
		left_click: mb_left,
		right_click: mb_right,
	}
}

function get_controls(){
	right = keyboard_check(inputs.right);
		right = clamp(right, 0, 1);
	left = keyboard_check(inputs.left);
		left = clamp(left, 0, 1);
	down = keyboard_check(inputs.down);
		down = clamp(down, 0, 1);
	up = keyboard_check(inputs.up);
		up= clamp(up, 0, 1);
	action = keyboard_check(inputs.action) || gamepad_button_check(0, gp_face3);
		action = clamp(action, 0, 1);
	drop = keyboard_check(inputs.drop) || gamepad_button_check(0, gp_face2);
		drop = clamp(drop, 0, 1);
	left_click = mouse_check_button_pressed(inputs.left_click) || gamepad_button_check_pressed(0, gp_shoulderrb);
		left_click = clamp(left_click, 0, 1);
	release_left_click = mouse_check_button_released(inputs.left_click) || gamepad_button_check_released(0, gp_shoulderrb);
		release_left_click = clamp(release_left_click, 0, 1);
	right_click = mouse_check_button_pressed(inputs.right_click) || gamepad_button_check_pressed(0, gp_shoulderlb);
		right_click = clamp(right_click, 0, 1);
}

function player_movement(){
	vertical_movement = down - up;
	horizontal_movement = right - left;

	var lax = gamepad_axis_value(0, gp_axislh);
	var lay = gamepad_axis_value(0, gp_axislv);

	if(abs(lax) < 0.2){lax = 0};
	if(abs(lay) < 0.2){lay = 0};

	var move_x = (lax != 0 ? sign(lax) : horizontal_movement);
	var move_y = (lay != 0 ? sign(lay) : vertical_movement);

	var move_key = move_x != 0 || move_y != 0;

	var dir = point_direction(0, 0, move_x, move_y);
	
	x_speed = lengthdir_x(move_key * spd, dir);
	y_speed = lengthdir_y(move_key * spd, dir);
}

function player_aim(){
	var rax = gamepad_axis_value(0, gp_axisrh) //eixo x do analogico direito;
	var ray = gamepad_axis_value(0, gp_axisrv) //eixo y do analogico direito;

	var mx = mouse_x;
	var my = mouse_y;
	var mouse_dx = window_mouse_get_delta_x();
	var mouse_dy = window_mouse_get_delta_y();

	if (mouse_dx != 0 || mouse_dy != 0) {
	    gamepad_aim = false;
	}

	if(abs(rax) > 0.2 || abs(ray) > 0.2){
		gamepad_aim = true;
		aim_dir = point_direction(0, 0, rax, ray);
		aim_last_dir = aim_dir;
	}

	if(!gamepad_aim){
		aim_dir = point_direction(x, y, mx, my);
	    aim_last_dir = aim_dir;
	}

	aim_x = x + lengthdir_x(aim_distance, aim_last_dir);
	aim_y = y + lengthdir_y(aim_distance, aim_last_dir);
}

//REQUIRES setup_controls() and player_aim();
function setup_hold(){
	enum hold_state{
		FREE,
		HELD
	}
	
	hold_target = noone;
	hold_dist = 40;
	hold_tolerance = 12;
	hold_speed = 0.6;
	hold_max_dist = hold_dist + hold_tolerance;

	hold_indicator = false;
}

function check_holdable(){
	if(hold_target == noone){
		hold_indicator = false;
		
		var near_list = ds_list_create();
		
		collision_circle_list(x, y, hold_dist / 2, obj_holdable_parent_Rework_1_2, false, true, near_list, true);
		collision_circle_list(x, y, hold_dist / 4, obj_connector_Rework_1_2, false, true, near_list, true);
		
		if(ds_list_size(near_list) > 0){
			var nearest = noone;
			var best_dist = hold_max_dist;
			
			for(var i = 0; i < ds_list_size(near_list); i++){
				var inst = near_list[| i];
				var d = point_distance(x, y, inst.x, inst.y);
				
				if(d < best_dist){
					best_dist = d;
					nearest = inst;
				}
			}
			
			hold_indicator = true;
			
			if(nearest.object_index == obj_connector_Rework_1_2){
				if(right_click){
					reset_connections(nearest);
				}
				
				if(left_click){
					holding_wires(nearest);
					exit;
				}
			}else{
				if(left_click){
					hold_target = nearest;
					hold_target.state = hold_state.HELD;
				}
			}
		}
		ds_list_destroy(near_list);
	}else{
		var hx = hold_target.x;
		var hy = hold_target.y;
		
		if(point_distance(x, y, hx, hy) > hold_max_dist){
			with(hold_target){
				x_speed = 0;
				y_speed = 0;
				state = hold_state.FREE;
			}
			hold_target = noone;
			exit;
		}
		
		var weigth = hold_target.weigth;
		var spd = hold_speed / weigth;
		
		var nx = lerp(hx, aim_x, spd);
		var ny = lerp(hy, aim_y, spd);
		
		hold_target.x_speed = nx - hx;
		hold_target.y_speed = ny - hy;
		
		if (release_left_click) {
			with(hold_target){
				x_speed = 0;
				y_speed = 0;
				state = hold_state.FREE;
				
				var dir = point_direction(other.x, other.y, x, y);
				
				while(place_meeting(x, y, other)){
					x += lengthdir_x(1, dir);
					y += lengthdir_y(1, dir);
					
					//move_outside_all(point_direction(other.x, other.y, x, y), 1);
				}
			}
			hold_target = noone;
	    }
	}	
}

function setup_wire_hold(){
	wire_start = noone;
	is_dragging_wire = false;
}

function wire_hold_handler(){
	var touching = instance_place(x, y, obj_connector_Rework_1_2);
	
	if(drop){
		reset_circuit_from(touching.owner);
		
		for (var i = array_length(touching.connections) - 1; i >= 0; i--){
			var conn = touching.connections[i];
			array_delete(touching.connections, i, 1);
			
			var idx = array_get_index(conn.connections, touching.id);
			if(idx != -1) array_delete(conn.connections, idx, 1);
			
			conn.has_signal = false;
		}
		
		touching.has_signal = false;
		
		exit;
	}
	
	if(touching && keyboard_check_pressed(ord("E"))){
		if(touching.selected){
			touching.selected = false;
			exit;
		}
		
		var first = noone;
		with(obj_connector_Rework_1_2){
			if(selected && id != other.id){
				first = id;
			}
		}
		
		if(first == noone){
			touching.selected = true;
			exit;
		}
		
		var a = touching.id;
		var b = first;
	
		var valid = ((touching.is_input && first.is_output) || (touching.is_output && first.is_input)) && (touching.owner != first.owner);
	
		if(valid){
			if(array_get_index(a.connections, b) == -1){
				array_push(a.connections, b);
				array_push(b.connections, a);
			
				propagate_signal(a.owner)
			}
		}
	
		with (obj_connector_Rework_1_2) selected = false;
	}
}

function collision(argument0) {
	var obj = argument0;
	var sub_pixel = .5;
	if(place_meeting(x + x_speed, y, obj)) {
		
		var pixel_check = sub_pixel * sign(x_speed);
		
		while(!place_meeting(x + pixel_check, y, obj)) {
			x += pixel_check;
		}
		
		x_speed = 0;
	}
	
	if(place_meeting(x, y + y_speed, obj)) {
		var pixel_check = sub_pixel * sign(y_speed);
		while(!place_meeting(x, y + pixel_check, obj)) {
			y += pixel_check;
		}
		
		y_speed = 0;
	}
}

function semi_collision(argument0, argument1){
	var obj = argument0;
	var dir = argument1;
	
	var vertical = false;
	var horizontal = false;
	
	switch(dir){
		case "up":
			vertical = y_speed > 0; 
		break;
			
		case "down":
			vertical = y_speed < 0;
		break;
		
		case "right":
			horizontal = x_speed > 0;
		break;
		
		case "left":
			horizontal = x_speed < 0;
		break;
	}
	
	if(horizontal){
		if(place_meeting(x + x_speed, y, obj)) {
			while(!place_meeting(x + sign(x_speed), y, obj)) {
				x += sign(x_speed);
			}
		
			x_speed = 0;
		}
	}
	
	if(vertical){
		if(place_meeting(x, y + y_speed, obj)) {
			while(!place_meeting(x, y + sign(y_speed), obj)) {
				y += sign(y_speed);
			}
		
			y_speed = 0;
		}
	}
}

function move_porta(_x, _y) {
    x = _x;
    y = _y;
    notify_connectors();
}

function rotate_porta(_angle) {
    image_angle = _angle;
    notify_connectors();
}

function notify_connectors() {
    var len_inputs = num_inputs;
    var len_outputs = num_outputs;
    var dir = image_angle;

    for (var i = 0; i < len_inputs; i++) {
        var _item = inputs[i];
        var ang = _item.dir_from_owner + dir;

        _item.x = x + lengthdir_x(_item.len_from_owner, ang);
        _item.y = y + lengthdir_y(_item.len_from_owner, ang);
        _item.image_angle = dir;
    }
	
    for (var i = 0; i < len_outputs; i++) {
        var _item = outputs[i];
        var ang = _item.dir_from_owner + dir;

        _item.x = x + lengthdir_x(_item.len_from_owner, ang);
        _item.y = y + lengthdir_y(_item.len_from_owner, ang);
        _item.image_angle = dir;
    }
}

function attached_movement(){
	array_foreach(connectors, function(_item){
		var dx = lengthdir_x(_item.len_from_owner, _item.dir_from_owner + _item.image_angle);
		var dy = lengthdir_y(_item.len_from_owner, _item.dir_from_owner + _item.image_angle);
	
		_item.x = x + dx;
		_item.y = y + dy;
		_item.image_angle = image_angle;
	})
}