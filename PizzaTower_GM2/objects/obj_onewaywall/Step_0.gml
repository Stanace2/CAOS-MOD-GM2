if (solid_inst != noone && playerID != noone) {
	if (playerID.xscale != image_xscale) {
		if (image_xscale == 1 && solid_inst.x <= playerID.x) {
			instance_deactivate_object(solid_inst);
		} else if (image_xscale == -1 && solid_inst.x >= playerID.x) {
			instance_deactivate_object(solid_inst);
		}
	}
}

if (ANIMATION_END && sprite_index == spr_onewaywall_spin) {
	sprite_index = spr_onewaywall;
	image_index = 0;
}