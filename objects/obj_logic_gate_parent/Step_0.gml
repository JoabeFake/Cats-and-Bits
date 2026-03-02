event_inherited();

depth = -y;

if (x != last_x || y != last_y || image_angle != last_angle) {
    notify_connectors();
    last_x = x;
    last_y = y;
    last_angle = image_angle;
}