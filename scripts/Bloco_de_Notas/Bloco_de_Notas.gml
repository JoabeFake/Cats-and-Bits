//if(mouse_check_button_released(mb_left)){
//	if(free_mode){
//		if(keyboard_check(vk_alt)){
//			reset_circuit_from(owner);
		
//			for (var i = array_length(connections) - 1; i >= 0; i--){
//				var conn = connections[i];
//				array_delete(connections, i, 1);
			
//				var idx = array_get_index(conn.connections, id);
//				if(idx != -1) array_delete(conn.connections, idx, 1);
			
//				conn.has_signal = false;
//			}
		
//			has_signal = false;
		
//			exit;
//		}
	
//		if(selected){
//			selected = false;
//			exit;
//		}
	
//		var first = noone;
//		with(obj_connector){
//			if(selected && id != other.id){
//				first = id;
//			}
//		}
	
//		if(first == noone){
//			selected = true;
//			exit;
//		}
	
//		var a = id;
//		var b = first;
	
//		var valid = ((is_input && first.is_output) || (is_output && first.is_input)) && (owner != first.owner);
	
//		if(valid){
//			if(array_get_index(a.connections, b) == -1){
//				array_push(a.connections, b);
//				array_push(b.connections, a);
			
//				propagate_signal(a.owner)
//			}
//		}
	
//		with (obj_connector) selected = false;
//	}
//}