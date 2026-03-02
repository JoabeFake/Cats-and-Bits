has_signal = false;
is_pressed = false;
is_connected = false;

logic_type = LOGIC_TYPE.BUTTON;

num_inputs = 0;
num_outputs = 1;
//inputs = [];
outputs = [];

valid_activators = [obj_player_Rework_1_2, obj_block_Rework_1_2];

last_x = x;
last_y = y;
last_angle = image_angle;

set_connectors();