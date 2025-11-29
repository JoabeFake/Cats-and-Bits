 if(is_connected){
	is_connected_to.is_connected_to.owner.connect_count--;
	is_connected_to.is_connected_to.has_signal = false;
	is_connected_to.is_connected_to = noone;
	is_connected_to.is_connected = false;
	
	is_connected_to.owner.connect_count--;
	is_connected_to.has_signal = false;
	is_connected_to = noone;
	is_connected = false;
	exit;
}

if(selected){
	selected = false;
	exit;
}

var first = noone
with(obj_connector_old){
	if(selected && id != other.id){
		first = id;
	}
}

if(first != noone){
	if((is_input && first.is_output && !first.is_connected)
	|| (is_output && first.is_input && !first.is_connected)){
		is_connected_to = first;
		is_connected = true;
		owner.connect_count++;
		
		first.is_connected_to = id;
		first.is_connected = true;
		first.owner.connect_count++;
	}
	
	first.selected = false;
}else{
	selected = true;
}