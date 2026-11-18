function scr_player_grab_physprop() {
	if (phys_ID == noone || !instance_exists(phys_ID) || phys_ID == undefined) {
		state = states.normal;
		grabbing_phys = false;
		return;
	}
	phys_ID.x = x;
	phys_ID.y = y - 4 - abs(bbox_bottom - y);
	grav = 0.5;
	move = key_left + key_right;
	hsp = xscale * movespeed;
	var _mvspd = 7 * (1 - (phys_ID.mass / 10));
	var _accel = 0.75;
	if (_mvspd > 7)
		_mvspd = 7;
	if (grounded && movespeed > _mvspd)
		movespeed -= 0.3;
	if (movespeed > _mvspd) {
		_mvspd = movespeed;
		_accel = 2;
	}
	if (move != 0) {
		xscale = move;
		movespeed = Approach(movespeed, _mvspd, 0.75);
	} else if (grounded || (!grounded )) {
		movespeed = Approach(movespeed, 0, 1);
	}
	
	if (!jumpstop)
	{
		if (!key_jump2 && vsp < 0.5)
		{
			vsp /= 20;
			jumpstop = true;
		}
	}
	
	if (grounded)
		jumpstop = false;
	
	if (!grounded && sprite_index != spr_haulingjump)
		sprite_index = spr_haulingfall;
	
	if (grounded && vsp > -0.5 && (sprite_index == spr_haulingjump || sprite_index == spr_haulingfall)) {
		sprite_index = spr_haulingland;
		image_index = 0;
	}
	
	if (ANIMATION_END) {
		if (sprite_index == spr_haulingstart || sprite_index == spr_haulingland) {
			if (move != 0) {
				sprite_index = spr_haulingwalk;
				image_index = 0;
			} 
			else
				sprite_index = spr_haulingidle;
		}
		if (sprite_index == spr_haulingjump)
			sprite_index =  spr_haulingfall;
		
	}
	
	if (sprite_index != spr_haulingstart && sprite_index != spr_haulingland) {
		if (move != 0 && grounded)
			sprite_index = spr_haulingwalk;
		if (move == 0 && grounded)
			sprite_index = spr_haulingidle;
	}
	
	if (input_buffer_jump > 0 && grounded && vsp > -0.5) {
		input_buffer_jump = 0;
		scr_fmod_soundeffect(jumpsnd, x, y);
		sprite_index = spr_haulingjump;
		instance_create(x, y, obj_highjumpcloud2);
		if (phys_ID.mass < 3)
			vsp = -11;
		else
			vsp = -6;
		image_index = 0;
	}
	
	if (key_down2)
	{
		input_buffer_down = 0;
		if (grounded) {
			phys_ID.grabbed = false;
			phys_ID.dropped = true;
			with (phys_ID) {
				var i = 0;
				while (!scr_solid(x,y + 1))
					y++;
					i++;
					if (i > 50)
						y--;
						break;
			}
			phys_ID = noone;
			grabbing_phys = false;
			state = states.crouch;
			landAnim = false;
			crouchAnim = true;
			image_index = 0;
			idle = 0;
		} else {
			sprite_index = spr_kickdown_finishingblow;
			image_index = 0;
			state = states.finishingblow;
			vsp = -8;
		}
		return;
	}
	
	if (input_buffer_slap > 0)
	{
		input_buffer_slap = 0;
		if (move != 0)
			move = xscale;
		movespeed /= 1.5;
		state = states.finishingblow;
		if key_up
			sprite_index = spr_uppercutfinishingblow;
		else {
			if (!grounded)
				vsp = -4;
			sprite_index = choose(spr_finishingblow1, spr_finishingblow2, spr_finishingblow3, spr_finishingblow4, spr_finishingblow5);
		}
		image_index = 0;
		return;
	}
	
	if (max(abs(vsp), abs(hsp)) > 12) {
		if (punch_afterimage > 0)
			punch_afterimage--;
		else
		{
			punch_afterimage = 5;
			scr_create_cookiemach3(x, y, sprite_index, image_index, xscale)
		}
	}
}

function scr_player_finishingblow_physprop() {
	if (phys_ID == noone || !instance_exists(phys_ID) || phys_ID == undefined) {
		state = states.normal;
		grabbing_phys = false;
		return;
	}
	move = key_left + key_right;
	if (sprite_index != spr_kickdown_finishingblow) {
		phys_ID.x = x + xscale * (26 + abs(phys_ID.bbox_left - phys_ID.bbox_right));
		phys_ID.y = y;
		if (floor(image_index) >= 4)
		{
			if (phys_ID != noone) {
				phys_ID.grabbed = false;
				phys_ID.dropped = true;
				if (sprite_index = spr_uppercutfinishingblow)
					phys_ID.vsp = -25;
				else {
					phys_ID.hsp = 25 * xscale;
					phys_ID.tossed = 15;
				}
				if (phys_ID.object_index == obj_redbarrel) {
					phys_ID.fragility = 1;
					phys_ID.phys_hp = 1;
				}
				scr_clean_propexit(phys_ID, sign(phys_ID.x - x), true);
				phys_ID = noone;
				grabbing_phys = false;
				instance_create(x, y, obj_slapstar);
				instance_create(x, y, obj_slapstar);
				instance_create(x, y, obj_slapstar);
			}
			movespeed = 0;
			hsp = -xscale * 6;
		}
		else
			hsp = Approach(hsp, xscale * movespeed, 0.75);
	} else {
		phys_ID.x = x;
		phys_ID.y = y + 30 + abs(bbox_bottom - y);
		hsp = xscale * movespeed;
	}
	if (ANIMATION_END)
	{
		if (sprite_index == spr_kickdown_finishingblow) {
			phys_ID.grabbed = false;
			phys_ID.dropped = true;
			phys_ID.y = y;
			phys_ID.vsp = 20;
			if (phys_ID.object_index == obj_redbarrel) {
				phys_ID.fragility = 1;
				phys_ID.phys_hp = 1;
			}
			scr_clean_propexit(phys_ID, xscale, true);
			scr_clean_propexit(phys_ID, sign(phys_ID.y - y), false);
			phys_ID = noone;
			grabbing_phys = false;
			instance_create(x, y, obj_slapstar);
			instance_create(x, y, obj_slapstar);
			instance_create(x, y, obj_slapstar);
			instance_create(x, y + 50, obj_stompeffect);
			stompAnim = true;
			vsp = -11;
			state = states.jump;
			jumpstop = true;
			sprite_index = spr_stompprep;
			image_index = 0;
		} else {
			movespeed = 0;
			railmovespeed = 4;
			raildir = -xscale;
			state = states.normal;
		}
		return;
	}
}

function scr_clean_propexit(_prop, _offset, _horizontal) {
	with (_prop) {
		if (_horizontal) {
			var i = 0;
			while (scr_meeting(x,y,obj_solid)) {
				x += -_offset;
				i++;
				if (i > abs(bbox_right - bbox_left)) {
					instance_destroy();
					break;
				}
			}
		}
		else {
			var i = 0;
			while (scr_meeting(x,y,obj_solid)) {
				y += -_offset;
				i++;
				if (i > abs(bbox_top - bbox_bottom)) {
					instance_destroy();
					break;
				}
			}
		}
	}
}