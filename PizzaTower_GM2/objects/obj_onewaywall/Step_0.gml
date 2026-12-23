if (((image_xscale != global.oneway && !inverted) || (image_xscale == global.oneway && inverted)) && sprite_index != spr_onewaywall_invert) {
	sprite_index = spr_onewaywall_invert;
	image_index = 0;
	solid_inst.image_xscale *= -1;
}

if (ANIMATION_END) {
	if (sprite_index == spr_onewaywall_spin) {
		sprite_index = spr_onewaywall;
		image_index = 0;
		spin = false;
	}
	if (sprite_index == spr_onewaywall_invert) {
		image_xscale *= -1;
		sprite_index = spr_onewaywall;
		image_index = 0;
		spin = false;
	}
	
}

if (solid_inst != noone && sprite_index != spr_onewaywall_invert) {
	with (solid_inst) {
		var _player = instance_place(x,y,obj_player)
		if (_player != noone && !other.spin) {
			if (_player.xscale != other.image_xscale) {
				if (_player.state == states.tumble || _player.state == states.handstandjump || _player.state == states.mach2 || (_player.state == states.ratmount && abs(_player.hsp) > 9)|| _player.state == states.punch || _player.state == states.mach3) {
					other.sprite_index = spr_onewaywall_spin;
					other.image_index = 0;
					other.spin = true;
					fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/onewaywall/spin", x, y);
				}
			}
		}
	}
}