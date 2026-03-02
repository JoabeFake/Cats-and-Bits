enum LOGIC_TYPE{
	AND,
	OR,
	NOT,
	NAND,
	NOR,
	XOR,
	XNOR,
	BUTTON,
	LED
}

function set_connectors(){
	connect_count = 0;
	var dist = sprite_width/2
	var rel_angle = 0;
	
	rel_angle = -(image_angle + 180) mod 360;
	
	var con_x = x + lengthdir_x(dist, image_angle + rel_angle);
	var con_y = y + lengthdir_y(dist, image_angle + rel_angle);
	var con_xx = 0;
	var con_yy = 0;
	
	if(num_inputs == 1){
		con = instance_create_layer(con_x, con_y, "Connector", obj_connector_Rework_1_2)
		con.owner = id;
		con.is_input = true;
		
		con.dir_from_owner = point_direction(x, y, con.x, con.y);
		con.len_from_owner = point_distance(x, y, con.x, con.y);
		
		//con.dx_from_owner = lengthdir_x(len, dir + con.image_angle);
		//con.dy_from_owner = lengthdir_y(len, dir + con.image_angle);
		
		array_push(inputs, con);
	}else if(num_inputs > 1){
		var step = (12 - (-12)) / (num_inputs - 1)
		var offset = 0;
		
		for(var i = 0; i < num_inputs; i++){
			offset = (-12 + i * step);
			
			con_xx = con_x;
			con_yy = con_y + offset;
			
			con = instance_create_layer(con_xx, con_yy, "Connector", obj_connector_Rework_1_2);
			con.owner = id;
			con.is_input = true;
			
			con.dir_from_owner = point_direction(x, y, con.x, con.y);
			con.len_from_owner = point_distance(x, y, con.x, con.y);
			
			array_push(inputs, con);
		}
	}
	if(num_outputs == 1){
		rel_angle = -image_angle;
	
		con_x = x + lengthdir_x(dist, image_angle + rel_angle);
		con_y = y + lengthdir_y(dist, image_angle + rel_angle);
	
		con = instance_create_layer(con_x, con_y, "Connector", obj_connector_Rework_1_2);
		con.owner = id;
		con.is_output = true;
	
		con.dir_from_owner = point_direction(x, y, con.x, con.y);
		con.len_from_owner = point_distance(x, y, con.x, con.y);
	
		array_push(outputs, con);
	
		con = noone;
	}
	notify_connectors();
}

function set_logic(logic){
	if(logic == LOGIC_TYPE.NOT){
		num_inputs = 1;
	}
	
	logic_type = logic;
	//image_index = logic;
}

function logic_and(values) {
    var result = true;
    for (var i = 0; i < array_length(values); i++) {
        result = result && values[i];
        if (!result) break; // sai cedo se já for falso
    }
    return result;
}

function logic_or(values) {
    var result = false;
    for (var i = 0; i < array_length(values); i++) {
        result = result || values[i];
        if (result) break; // sai cedo se já for verdadeiro
    }
    return result;
}

function logic_xor(values){
	var true_count = 0;
	for(var i = 0; i < array_length(values); i++){
		if(values[i]){
			true_count++;
		}
	}
	return (true_count % 2) == 1;
}

function logic_not(value){
	return !value[0];
}

function logic_nand(values){
	return !logic_and(values);
}

function logic_nor(values){
	return !logic_or(values);
}

function logic_xnor(values){
	return !logic_xor(values);
}

function check_logic(node){
	var values = [];
	
	for(var i = 0; i < node.num_inputs; i++){
		array_push(values, node.inputs[i].has_signal);
	}
	
	switch(node.logic_type){
		case LOGIC_TYPE.AND:
			return logic_and(values);
		case LOGIC_TYPE.OR:
			return logic_or(values);
		case LOGIC_TYPE.XOR:
			return logic_xor(values);
		case LOGIC_TYPE.NAND:
			return logic_nand(values);
		case LOGIC_TYPE.NOR:
			return logic_nor(values);
		case LOGIC_TYPE.XNOR:
			return logic_xnor(values);
		case LOGIC_TYPE.NOT:
			return logic_not(values);
		case LOGIC_TYPE.BUTTON:
			return node.has_signal;
		case LOGIC_TYPE.LED:
			var received_signal = false;
			for(var i = 0; i < array_length(node.inputs[0].connections); i++){
				var in_conn = node.inputs[0].connections[i];
				
				//show_debug_message(string(in_conn.id) + " " + string(in_conn.has_signal));
				
				if(in_conn.has_signal){
					received_signal = true;
					break;
				}
			}
			return received_signal;
			//return false;
		default:
			return;
	}
}

function reset_circuit_from(gate){
	if(!instance_exists(gate)) return;
	
	var visited = ds_map_create();
	var queue = ds_queue_create();
	
	ds_queue_enqueue(queue, gate);
	ds_map_add(visited, gate, true);
	
	while(!ds_queue_empty(queue)){
		var current = ds_queue_dequeue(queue);
		if(!instance_exists(current)) return;
		
		current.has_signal = false;
		
		if(variable_instance_exists(current, "inputs")){
		    for(var i = 0; i < current.num_inputs; i++){
		        var ic = current.inputs[i];
		        if(instance_exists(ic)){
		            ic.has_signal = false;
		        }
		    }
		}
		
		if(variable_instance_exists(current, "outputs")){
			for(var i = 0; i < current.num_outputs; i++){
				var out_con = current.outputs[i];
				if(!instance_exists(out_con)) continue;
				
				out_con.has_signal = false;
				
				//if(out_con.is_connected && instance_exists(out_con.is_connected_to)){
				//	var next_gate = out_con.is_connected_to.owner;
				//	if(instance_exists(next_gate) && !ds_map_exists(visited, next_gate)){
				//		ds_map_add(visited, next_gate, true);
				//		ds_queue_enqueue(queue, next_gate);
				//	}
				//}
				
				for (var c = 0; c < array_length(out_con.connections); c++){
					var target = out_con.connections[c];
					if (!instance_exists(target)) continue;

					var next_gate = target.owner;

					if (instance_exists(next_gate) && !ds_map_exists(visited, next_gate)){
					    ds_map_add(visited, next_gate, true);
					    ds_queue_enqueue(queue, next_gate);
					}
				}
			}
		}
	}
	ds_map_destroy(visited);
	ds_queue_destroy(queue);
}

function propagate_signal(gate){
	if(!instance_exists(gate)) return;
	
	var old_signal = gate.has_signal;
	
	gate.has_signal = check_logic(gate);
	
	if(variable_instance_exists(gate, "outputs")){
		for(var i = 0; i < gate.num_outputs; i++){
			var out_con = gate.outputs[i];
			if(!instance_exists(out_con)) return;
			
			out_con.has_signal = gate.has_signal;
			
			//if(out_con.is_connected && instance_exists(out_con.is_connected_to)){
			//	out_con.is_connected_to.has_signal = out_con.has_signal;
			//	var next_gate = out_con.is_connected_to.owner;
			//	if(instance_exists(next_gate)){
			//		propagate_signal(next_gate);
			//	}
			//}
			
			for(var c = 0; c < array_length(out_con.connections); c++){
				var target = out_con.connections[c];
				if(!instance_exists(target)) continue;
				
				target.has_signal = out_con.has_signal;
				
				var next_gate = target.owner;
				if(instance_exists(next_gate)){
					propagate_signal(next_gate);
				}
			}
		}
	}
}

function connect(a, b){
	array_push(a.connections, b);
	array_push(b.connections, a);
}

function disconnect(a, b){
	array_delete(a.connections, array_get_index(a.connections, b), 1);
	array_delete(b.connections, array_get_index(b.connections, a), 1);
}

function reset_connections(node){
	reset_circuit_from(node.owner);
		
	for (var i = array_length(node.connections) - 1; i >= 0; i--){
		var conn = node.connections[i];
		array_delete(node.connections, i, 1);
			
		var idx = array_get_index(conn.connections, node.id);
		if(idx != -1) array_delete(conn.connections, idx, 1);
			
		conn.has_signal = false;
	}
		
	node.has_signal = false;
		
	exit;
}

function holding_wires(node){
	if(node.selected){
			node.selected = false;
			exit;
		}
	
		var first = noone;
		with(obj_connector_Rework_1_2){
			if(selected && id != other.id){
				first = id;
			}
		}
	
		if(first == noone){
			node.selected = true;
			exit;
		}
	
		var a = node.id;
		var b = first;
	
		var valid = ((node.is_input && first.is_output) || (node.is_output && first.is_input)) && (node.owner != first.owner);
	
		if(valid){
			if(array_get_index(a.connections, b) == -1){
				array_push(a.connections, b);
				array_push(b.connections, a);
			
				propagate_signal(a.owner)
			}
		}
	
		with (obj_connector_Rework_1_2) selected = false;
}