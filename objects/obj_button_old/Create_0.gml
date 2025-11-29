connector_out = instance_create_layer(x + 16, y, "Gates", obj_connector_old);
connector_out.is_input = false;
connector_out.owner = id;

signal = false;

attached = [];

add_attached = function (_inst){
	array_push(attached, {
		inst: _inst,
		len: point_distance(x, y, _inst.x, _inst.y),
		dir: point_direction(x, y, _inst.x, _inst.y)
	})	
}

add_attached(connector_out);