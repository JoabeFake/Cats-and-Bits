event_inherited();

enum door_states {
	OPENING,
	CLOSING,
	CLOSED,
	OPEN
}

state = door_states.CLOSED;
door_close_time = 0;
door_close_timer = 60;

used = false;
mid_animation = false;

image_speed = 0;