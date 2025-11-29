depth = -y;

if (x != last_x || y != last_y || image_angle != last_angle) {
    notify_connectors();
    last_x = x;
    last_y = y;
    last_angle = image_angle;
}

//attached_movement();

var connectors_length = array_length(connectors);

is_connected = (connect_count == connectors_length);

output = array_last(connectors);

if(is_connected || debug){
	output.has_signal = check_logic(logic_type, connectors);
}else{
	output.has_signal = false;
}