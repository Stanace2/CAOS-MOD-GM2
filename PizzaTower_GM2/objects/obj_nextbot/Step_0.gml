if (victim == noone || !instance_exists(victim))
	return;
if (instance_exists(obj_fadeout))
	return;
switch state {
	case nbstates.chase:
		if (!fmod_event_instance_is_playing(loopsnd))
			fmod_event_instance_play(loopsnd);
		fmod_event_instance_set_3d_attributes(loopsnd, x, y);
		depth = 0;
		if grounded
			hsp = Approach(hsp, movespeed * dir, accel);
		else
			hsp = Approach(hsp, movespeed * dir, accel/2);
		if ((try_jump > 5) || (victim.y < (y - 90) && ((sight && jump_buffer == 0) || (!sight)) && (victim.x > x - 250 && victim.x < x + 250) && grounded)) {
			try_jump = 0;
			vsp = -14;
			levitate = true;
			target_y = victim.y;
		}
		if (vsp > -0.5 && vsp < 20)
			vsp += grav;
		if (levitate)
			grav = 0;
		else
			grav = 0.5;
		if ((y < target_y && levitate) || (vsp == 0 && yprevious == y) || scr_solid(x,y - 1))
			levitate = false;
		if (scr_meeting(x + dir,y,obj_solid) && grounded && !sight) {
			try_jump++;
		} else
			try_jump = 0;
		with (obj_physicsprop)
		{
			if (place_meeting((x - other.hsp), y, other) || place_meeting((x + other.dir), y, other) || place_meeting(x, (y + other.vsp), other) || place_meeting(x, (y - 1), other)) {
			    if (!phys_solid) {
					h_momentum = other.hsp * other.dir;
					v_momentum = (other.vsp + random_range(-8,-15)) * sign(y - other.y);
					hsp += physics_bounce("h_momentum");
					vsp += physics_bounce("v_momentum");
					h_momentum = 0;
					v_momentum = 0;
				}
			}
		}
		with (obj_solid)
		{
			if (variable_instance_exists(self, "has_physics")) {
				if (place_meeting((x - other.hsp), y, other) || place_meeting((x + other.dir), y, other) || place_meeting(x, (y + other.vsp), other) || place_meeting(x, (y - 1), other)) {
					if (has_physics) {
						h_momentum = other.hsp * other.dir;
						v_momentum = other.vsp * sign(y - other.y);
						hsp += physics_bounce("h_momentum");
						vsp += physics_bounce("v_momentum");
						h_momentum = 0;
						v_momentum = 0;
					}
				}
			}
		}
		with (obj_destructibles) {
			if (place_meeting((x - other.hsp), y, other) || place_meeting((x + other.dir), y, other) || place_meeting(x, (y + other.vsp), other) || place_meeting(x, (y - 1), other))
			    instance_destroy();
		}
		with (obj_metalblock)
		{
			if (place_meeting((x - other.hsp), y, other) || place_meeting((x + other.dir), y, other) || place_meeting(x, (y + other.vsp), other) || place_meeting(x, (y - 1), other))
			    instance_destroy();
		}
		scr_collide();
		break;
	case nbstates.hide:
		if (fmod_event_instance_is_playing(loopsnd))
			fmod_event_instance_stop(loopsnd, 1);
		depth = 103;
		if ((v_dis < 150 || (v_below && victim.x > x - 90 && victim.x < x + 90)) && sight) {
			state = nbstates.jumpout;
			screamer_x = x;
			screamer_y = y;
			shakey = 15;
			fmod_event_one_shot_3d("event:/sfx/enemies/comingoutground", x, y);
		}
		break;
	case nbstates.jumpout:
		if (fmod_event_instance_is_playing(loopsnd))
			fmod_event_instance_stop(loopsnd, 1);
		if (shakey > 0) {
			depth = 103;
			shakey--;
			x = screamer_x + random_range(-10,10);
			y = screamer_y + random_range(-10,10);
			if (shakey == 0) {
				x = screamer_x;
				vsp = -20;
				y += vsp;
			}
		} else {
			depth = 0;
			vsp += 1;
			y += vsp;
			if (y >= screamer_y) {
				y = screamer_y;
				state = nbstates.chase;
			}
		}
		break;
}

fmod_event_instance_set_3d_attributes(quotesnd, x, y);