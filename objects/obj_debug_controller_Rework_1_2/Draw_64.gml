if (hovered_inst != noone) {
    var inst = hovered_inst;
    
    // Posição do texto
    var tx = 16;
    var ty = 16;
	
	var vars = variable_instance_get_names(inst);
	
	// Define a cor e fundo do texto
	draw_set_color(c_white);
	draw_set_font(fnt_Debug);
	
	// Mostra informações básicas
	//draw_text(tx, ty, 
	//    "Objeto: " + string(object_get_name(inst.object_index)) + "\n" +
	//    "ID: " + string(inst.id) + "\n" +
	//    "X: " + string(inst.x) + "\n" +
	//    "Y: " + string(inst.y) + "\n" +
	//	"is_input: " + string(inst.is_input)
	//);
	
	for(var i = 0; i < array_length(vars); i++){
		var name = vars[i];
		var val = variable_instance_get(inst, name);
		draw_text(tx, ty, name + ": " + string(val));
		ty += 24;
	}
	
	draw_set_font(-1);
}
