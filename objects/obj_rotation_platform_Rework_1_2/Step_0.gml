// Rotaciona a plataforma
image_angle += rotarion_speed;
if(image_angle >= 360) image_angle -= 360;

// Lista temporária
var obj_list = ds_list_create();

// Detecta objetos sobre a plataforma
//with(obj_logic_gate) {
//    if(place_meeting(x, y, other)) {
//        ds_list_add(obj_list, id);
//    }
//}

for(var i = 0; i < array_length(rotatable_objs); i++){
	var obj_type = rotatable_objs[i];
	
	with(obj_type){
		if(place_meeting(x, y, other)){
			ds_list_add(obj_list, id);
		}
	}
}

// Gira todos os objetos na lista
for(var i = 0; i < ds_list_size(obj_list); i++){
    var obj = ds_list_find_value(obj_list, i);
    obj.image_angle += rotarion_speed;
}

// Limpa a lista
ds_list_destroy(obj_list);
