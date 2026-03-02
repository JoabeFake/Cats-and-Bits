//enum LOGIC_TYPE{
//	AND,
//	OR,
//	NOT,
//	NAND,
//	NOR,
//	XOR,
//	XNOR
//}

//function set_connectors(){
//	connect_count = 0;
//	var dist = sprite_width/2
//	var rel_angle = 0;
	
//	rel_angle = -(image_angle + 180) mod 360;
	
//	var con_x = x + lengthdir_x(dist, image_angle + rel_angle);
//	var con_y = y + lengthdir_y(dist, image_angle + rel_angle);
//	var con_xx = 0;
//	var con_yy = 0;
	
//	if(num_inputs == 1){
//		con = instance_create_layer(con_x, con_y, "Connector", obj_connector)
//		con.owner = id;
//		con.is_input = true;
		
//		con.dir_from_owner = point_direction(x, y, con.x, con.y);
//		con.len_from_owner = point_distance(x, y, con.x, con.y);
		
//		//con.dx_from_owner = lengthdir_x(len, dir + con.image_angle);
//		//con.dy_from_owner = lengthdir_y(len, dir + con.image_angle);
		
//		array_push(connectors, con);
//	}else{
//		var step = (12 - (-12)) / (num_inputs - 1)
//		var offset = 0;
		
//		for(var i = 0; i < num_inputs; i++){
//			offset = (-12 + i * step);
			
//			con_xx = con_x;
//			con_yy = con_y + offset;
			
//			con = instance_create_layer(con_xx, con_yy, "Connector", obj_connector);
//			con.owner = id;
//			con.is_input = true;
			
//			con.dir_from_owner = point_direction(x, y, con.x, con.y);
//			con.len_from_owner = point_distance(x, y, con.x, con.y);
			
//			array_push(connectors, con);
//		}
//	}
	
//	rel_angle = -image_angle;
	
//	con_x = x + lengthdir_x(dist, image_angle + rel_angle);
//	con_y = y + lengthdir_y(dist, image_angle + rel_angle);
	
//	con = instance_create_layer(con_x, con_y, "Connector", obj_connector);
//	con.owner = id;
//	con.is_output = true;
	
//	con.dir_from_owner = point_direction(x, y, con.x, con.y);
//	con.len_from_owner = point_distance(x, y, con.x, con.y);
	
//	array_push(connectors, con);
	
//	con = noone;
	
//	notify_connectors();
//}

//function set_logic(logic){
//	if(logic == LOGIC_TYPE.NOT){
//		num_inputs = 1;
//	}
	
//	logic_type = logic;
//	image_index = logic;
//}

//function logic_and(values) {
//    var result = true;
//    for (var i = 0; i < array_length(values); i++) {
//        result = result && values[i];
//        if (!result) break; // sai cedo se já for falso
//    }
//    return result;
//}

//function logic_or(values) {
//    var result = false;
//    for (var i = 0; i < array_length(values); i++) {
//        result = result || values[i];
//        if (result) break; // sai cedo se já for verdadeiro
//    }
//    return result;
//}

//function logic_xor(values){
//	var true_count = 0;
//	for(var i = 0; i < array_length(values); i++){
//		if(values[i]){
//			true_count++;
//		}
//	}
//	return (true_count % 2) == 1;
//}

//function logic_not(value){
//	return !value[0];
//}

//function logic_nand(values){
//	return !logic_and(values);
//}

//function logic_nor(values){
//	return !logic_or(values);
//}

//function logic_xnor(values){
//	return !logic_xor(values);
//}

//function check_logic(logic_type, inputs){
//	var values = [];
	
//	for(var i = 0; i < array_length(inputs) - 1; i++){
//		array_push(values, inputs[i].has_signal);
//	}
	
//	switch(logic_type){
//		case LOGIC_TYPE.AND:
//			return logic_and(values)
//		case LOGIC_TYPE.OR:
//			return logic_or(values);
//		case LOGIC_TYPE.XOR:
//			return logic_xor(values);
//		case LOGIC_TYPE.NAND:
//			return logic_nand(values);
//		case LOGIC_TYPE.NOR:
//			return logic_nor(values);
//		case LOGIC_TYPE.XNOR:
//			return logic_xnor(values);
//		case LOGIC_TYPE.NOT:
//			return logic_not(values);
//		default:
//			return false;
//	}
//}