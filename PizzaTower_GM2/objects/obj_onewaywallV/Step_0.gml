if (((image_yscale != global.onewayvertical && !inverted) || (image_yscale == global.onewayvertical && inverted)) && sprite_index != spr_onewaywall_invertV) {
	sprite_index = spr_onewaywall_invertV;
	image_index = 0;
	instance_destroy(solid_inst);
	if image_yscale == 1 {
		with (instance_create(x, y, obj_invertedplatform))
		{
			image_xscale = 2;
			other.solid_inst = id;
		}
	} else {
		with (instance_create(x, y, obj_platform))
		{
			image_xscale = 2;
			other.solid_inst = id;
		}
	}
}

if (ANIMATION_END) {
	if (sprite_index == spr_onewaywall_spinV) {
		sprite_index = spr_onewaywallV;
		image_index = 0;
		spin = false;
	}
	if (sprite_index == spr_onewaywall_invertV) {
		image_yscale *= -1;
		sprite_index = spr_onewaywallV;
		image_index = 0;
		
		spin = false;
	}
}

if (solid_inst != noone && sprite_index != spr_onewaywall_invertV) {
	with (solid_inst) {
		var _player = instance_place(x,y,obj_player)
		if (_player != noone && !other.spin) {
			if other.image_yscale == 1 {
				if (_player.state == states.climbwall) {
					other.sprite_index = spr_onewaywall_spinV;
					other.image_index = 0;
					other.spin = true;
					fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/onewaywall/spin", x, y);
				}
				if (_player.state == states.Sjump || _player.state == states.ratmountbounce) {
					other.sprite_index = spr_onewaywall_spinV;
					other.image_index = 0;
					if (_player.vsp > -20) {
						_player.vsp = -20;
						_player.sjumpvsp  = -20;
					}
					other.spin = true;
					fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/onewaywall/spin", x, y);
				}
				if ((_player.sprite_index == _player.spr_breakdanceuppercut || _player.sprite_index == _player.spr_breakdanceuppercutend) && _player.vsp < -4) {
					other.sprite_index = spr_onewaywall_spinV;
					other.image_index = 0;
					if (_player.vsp > -20)
						_player.vsp -= 11;
					other.spin = true;
					fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/onewaywall/spin", x, y);
				}
			}
			if other.image_yscale == -1 {
				if (_player.state == states.freefall || _player.state == states.ratmountbounce) {
					other.sprite_index = spr_onewaywall_spinV;
					other.image_index = 0;
					if (_player.vsp < 20)
						_player.vsp = 20;
					other.freefallsmash = 40;
					other.spin = true;
					fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/onewaywall/spin", x, y);
				}
				if (_player.state == states.climbwall) {
					other.sprite_index = spr_onewaywall_spinV;
					other.image_index = 0;
					other.spin = true;
					fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/onewaywall/spin", x, y);
				}
			}
		}
	}
}