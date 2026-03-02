if (is_connected_to != noone) {
    if (!instance_exists(is_connected_to)) {
        is_connected_to = noone;
    }
}

if(!is_connected){
	for(var i = 0; i < array_length(connections); i++){
		if(!instance_exists(connections[i])){
			array_delete(connections, i, 1);
		}
	}
}