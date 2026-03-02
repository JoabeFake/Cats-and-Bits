if (x != last_x || y != last_y || image_angle != last_angle) {
    notify_connectors();
    last_x = x;
    last_y = y;
    last_angle = image_angle;
}

is_pressed = place_meeting(x, y, valid_activators);
has_signal = is_pressed;

propagate_signal(self);

image_index = is_pressed;