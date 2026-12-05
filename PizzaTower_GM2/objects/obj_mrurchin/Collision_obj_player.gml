if (!pinching) {
	scr_hurtplayer(other);
	fmod_event_one_shot_3d("event:/chaos-sfx/misc/pinch", x, y);
}