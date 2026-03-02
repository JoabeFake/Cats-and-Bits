draw_self();

var num_connections = array_length(connections);
if(num_connections > 0){
	for(var i = 0; i < num_connections; i++){
		var conn = connections[i];
		
		if(id > conn.id){
			var dist = point_distance(id.x, id.y, conn.id.x, conn.id.y);
			var dir = point_direction(id.x, id.y, conn.id.x, conn.id.y);
			if(has_signal){
				//draw_set_colour(#8DC73F);
				draw_sprite_ext(sprite_on, image_index, x, y, dist/sprite_get_width(sprite_on), 1, dir, c_white, 1);
				
			}else{
				draw_sprite_ext(sprite_off, image_index, x, y, dist/sprite_get_width(sprite_off), 1, dir, c_white, 1);
			}
			
			//draw_line_width(x - 1, y - 1, conn.x - 1, conn.y - 1, 2);
			//draw_set_colour(c_white);
		}
	}
}

if(selected){
	
	var dir_player = point_direction(x, y, obj_player_Rework_1_2.x, obj_player_Rework_1_2.y);
	var dist_player = point_distance(x, y, obj_player_Rework_1_2.x, obj_player_Rework_1_2.y);
	var dir_mouse = point_direction(x, y, mouse_x, mouse_y);
	var dist_mouse = point_distance(x, y, mouse_x, mouse_y);
	
    //draw_set_color(c_yellow);
	//draw_sprite_ext(sprite_selected, image_index, x, y + 4, dist/sprite_selected.sprite_w, 1, owner.image_angle, c_white, 1);
	
    if(free_mode){
        //draw_line_width(x - 1, y - 1, mouse_x, mouse_y, 1);
		draw_sprite_ext(sprite_selected, image_index, x, y, dist_mouse/sprite_get_width(sprite_selected), 1, dir_mouse, c_white, 1);
    }else{
        //draw_line_width(x - 1, y - 1, obj_player.x, obj_player.y, 1);
		draw_sprite_ext(sprite_selected, image_index, x, y, dist_player/sprite_get_width(sprite_selected), 1, dir_player, c_white, 1);
	}

    //draw_set_color(c_white);
}