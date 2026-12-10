if (sprite_index == spr_flying) {
	if (bounced_side) {
		image_xscale *= -1;
		image_index = floor(random_range(0, image_number));
		instance_create(x, y + 43, obj_bangeffect);
	}
	if (bounced_top) {
		yscale *= -1;
		instance_create(x, y + 43, obj_bangeffect);
		image_index = floor(random_range(0, image_number));
	}
}
if (ANIMATION_END) {
	if (sprite_index == spr_land)
		sprite_index = spr_rest;
}
if (grounded && vsp > -0.5 && sprite_index != spr_land && sprite_index != spr_rest) {
	yscale = 1;
	sprite_index = spr_land;
	image_index = 0;
} else if (sprite_index != spr_flying && !grounded && abs(vsp) > 0.5) {
	sprite_index = spr_flying;
	image_index = floor(random_range(0, image_number));
}
	