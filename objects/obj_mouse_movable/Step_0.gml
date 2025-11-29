if(mouse_check_button_pressed(mb_left)){
	drag_target = instance_position(mouse_x, mouse_y, [obj_logic_gate, obj_player, obj_button]);
	
	if(drag_target != noone){
		drag_offset_x = mouse_x - drag_target.x;
		drag_offset_y = mouse_y - drag_target.y;
	}
}

if(mouse_check_button_released(mb_left)){
	drag_target = noone;
}

if (mouse_check_button(mb_left) && drag_target != noone) {
    drag_target.x = mouse_x - drag_offset_x;
    drag_target.y = mouse_y - drag_offset_y;
}