if (x != last_x || y != last_y || image_angle != last_angle) {
    notify_connectors();
    last_x = x;
    last_y = y;
    last_angle = image_angle;
}

has_signal = place_meeting(x, y, obj_player);
image_index = has_signal;
connectors[0].has_signal = has_signal;