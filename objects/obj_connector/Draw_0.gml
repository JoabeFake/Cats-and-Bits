draw_self();

// Linha de conexão
if (is_connected && id < is_connected_to.id) {
	if(has_signal){
		draw_set_color(#8DC73F);
	}else{
		draw_set_color(#F26522);
	}
    draw_line_width(x - 1, y - 1, is_connected_to.x - 1, is_connected_to.y - 1, 2);
	
}else if (selected) {
    // Linha seguindo o mouse enquanto ainda não conectou
    draw_set_color(c_yellow);
    draw_line_width(x - 1, y - 1, mouse_x, mouse_y, 1);
}