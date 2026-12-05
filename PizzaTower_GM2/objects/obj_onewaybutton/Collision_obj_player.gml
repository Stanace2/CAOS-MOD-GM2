if (sprite_index != spr_onewaybutton_press) {
	if vertical
		global.onewayvertical *= -1;
	else 
		global.oneway *= -1;
	if !inverted
		fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/onewaywall/invert", x, y);
	else
		fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/onewaywall/normalize", x, y);
}