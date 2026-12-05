if (!instance_exists(prop_ID) && sprite_index != spr_propchute_spluch && refresh > 0)
	refresh--;
if (refresh == 0)
{
	sndstate = 0;
	spluched = false;
	if fmod_event_instance_is_playing(spluchsnd) {
		fmod_event_instance_stop(spluchsnd, 1);
		fmod_event_instance_set_parameter(spluchsnd, "state", sndstate, 1);
	}
	image_index = 0;
	sprite_index = spr_propchute_spluch;
	refresh = refresh_cap;
}
if (sprite_index == spr_propchute_spluch) {
	if (ANIMATION_END) {
		sprite_index = spr_propchute;
	} else {
		if (place_meeting(x,y,obj_solid) && floor(image_index) == 10)
			image_index = 3;
		if (floor(image_index) >= 12 && !instance_exists(prop_ID) && !spluched && content != noone)
		{
			spluched = true;
			sndstate = 1;
			with (instance_create(x + 32 * image_xscale, y + 48 * image_yscale, content))
			{
				image_xscale = other.image_xscale;
				if (other.image_yscale) {
					vsp = 10;
				} else {
					vsp = -15;
				}
				other.prop_ID = id;
			}
			with (instance_create(x + 32 * image_xscale, y + 48 * image_yscale, obj_parryeffect))
			{
				sprite_index = spr_haunted_deadsmoke;
				image_speed = 0.35;
			}
		}
	}
	if (!fmod_event_instance_is_playing(spluchsnd))
		fmod_event_instance_play(spluchsnd);
	fmod_event_instance_set_3d_attributes(spluchsnd, x, y);
	fmod_event_instance_set_parameter(spluchsnd, "state", sndstate, 1);
}
//if (fmod_event_instance_get_parameter(spluchsnd, "state") == 0 && fmod_event_instance_is_playing(spluchsnd) && sprite_index == spr_propchute)
	//fmod_event_instance_stop(spluchsnd, 1);