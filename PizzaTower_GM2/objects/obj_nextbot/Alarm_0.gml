if (random_range(1,100) > 90) {
	if (!fmod_event_instance_is_playing(quotesnd))
		fmod_event_instance_play(quotesnd);
}
alarm[0] = 150;