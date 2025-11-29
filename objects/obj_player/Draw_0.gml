draw_self();

if(is_moving){
	image_speed = 1;
	if(x_speed > 0){
		moving_direction = dir.RIGHT;
	}else if(x_speed < 0){
		moving_direction = dir.LEFT;
	}else if(y_speed > 0){
		moving_direction = dir.DOWN;
	}else if(y_speed < 0){
		moving_direction = dir.UP;
	}
	
	switch(moving_direction){
		case dir.DOWN:
			sprite_index = GatoAndandoFrente;
			image_xscale = scale;
		break;
		case dir.UP:
			sprite_index = GatoAndandoCosta;
			image_xscale = scale
		break;
		case dir.RIGHT:
			sprite_index = GatoAndandoLado;
			image_xscale = scale
		break;
		case dir.LEFT:
			sprite_index = GatoAndandoLado;
			image_xscale = -scale;
		break;
	}
}else{
	image_index = 0;
	image_speed = 0;
}