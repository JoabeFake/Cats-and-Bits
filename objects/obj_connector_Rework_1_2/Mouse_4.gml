//if(free_mode){
//	if(is_connected){
//		reset_circuit_from(is_connected_to.owner);
		
//		is_connected_to.is_connected_to.owner.connect_count--;
//		is_connected_to.is_connected_to.has_signal = false;
//		is_connected_to.is_connected_to = noone;
//		is_connected_to.is_connected = false;
	
//		is_connected_to.owner.connect_count--;
//		is_connected_to.has_signal = false;
//		is_connected_to = noone;
//		is_connected = false;
		
//		exit;
//	}

//	if(selected){
//		selected = false;
//		exit;
//	}

//	var first = noone
//	with(obj_connector){
//		if(selected && id != other.id){
//			first = id;
//		}
//	}

//	if(first != noone){
//		if((is_input && first.is_output && !first.is_connected)
//		|| (is_output && first.is_input && !first.is_connected)
//		&& owner != first.owner){
//			is_connected_to = first;
//			is_connected = true;
//			owner.connect_count++;
		
//			first.is_connected_to = id;
//			first.is_connected = true;
//			first.owner.connect_count++;
//		}
	
//		first.selected = false;
//	}else{
//		selected = true;
//	}
//}

if(free_mode){
	if(keyboard_check(vk_alt)){
		reset_circuit_from(owner);
		
		//for(var i = 0; i < array_length(connections); i++){
		//	var conn = connections[i];
			
		//	var id_conn = array_get_index(connections, conn);
		//	if(id_conn != -1) array_delete(connections, id_conn, 1);
			
		//	var id_conn2 = array_get_index(conn.connections, id);
		//	if(id_conn2 != -1) array_delete(conn.connections, id_conn2, 1);
		//	conn.has_signal = false;
		//}
		
		//has_signal = false;
		
		for (var i = array_length(connections) - 1; i >= 0; i--){
			var conn = connections[i];
			array_delete(connections, i, 1);
			
			var idx = array_get_index(conn.connections, id);
			if(idx != -1) array_delete(conn.connections, idx, 1);
			
			conn.has_signal = false;
		}
		
		has_signal = false;
		
		exit;
	}
	
	if(selected){
		selected = false;
		exit;
	}
	
	var first = noone;
	with(obj_connector_Rework_1_2){
		if(selected && id != other.id){
			first = id;
		}
	}
	
	if(first == noone){
		selected = true;
		exit;
	}
	
	var a = id;
	var b = first;
	
	var valid = ((is_input && first.is_output) || (is_output && first.is_input)) && (owner != first.owner);
	
	if(valid){
		if(array_get_index(a.connections, b) == -1){
			array_push(a.connections, b);
			array_push(b.connections, a);
			
			propagate_signal(a.owner)
		}
	}
	
	with (obj_connector_Rework_1_2) selected = false;
	
	//if(first != noone){
	//	var valid = ((is_input && first.is_output) || (is_output && first.is_output)) && (owner != first.owner);
	//	if(valid){
	//		array_push(connections, first);
	//		array_push(first.connections, id);
			
	//		propagate_signal(owner);
	//	}
		
	//	first.selected = false
	//}else{
	//	selected = true;
	//}
}