switch(state){
	case door_states.CLOSING:
		image_speed = -1;
		
		if(image_index == 0){
			image_speed = 0;
			state = door_states.CLOSED;
			used = true;
			mid_animation = false;
		}
		
	break;
	
	case door_states.OPENING:
		if(!used){
			image_speed = 1;
			mid_animation = true;
		
			if(image_index == image_number - 1){
				image_speed = 0;
				state = door_states.OPEN;
			}
		}
	break;
	
	case door_states.OPEN:
		if(door_close_time <= door_close_timer){
			door_close_time++;
		}else{
			state = door_states.CLOSING;
		}
	break;
	
	case door_states.CLOSED:
		used = false;
		door_close_time = 0;
		global.mid_transition = false;
	break;
}