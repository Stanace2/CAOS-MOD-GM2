if (phys_hp <= 20) {
	if (health_step == 2) {
		sprite_index = spr_crate_damaged1;
		health_step--;
		fmod_event_one_shot_3d("event:/chaos-sfx/gm_/wood_splinter", x, y);
		repeat (8)
			create_debris(x + random_range(0, 64), y + random_range(0, 64), spr_crate_splinter, false);
	}
}
if (phys_hp <= 10) {
	if (health_step == 1) {
		sprite_index = spr_crate_damaged2;
		fragility = 5;
		health_step--;
		fmod_event_one_shot_3d("event:/chaos-sfx/gm_/wood_splinter", x, y);
		repeat (8)
			create_debris(x + random_range(0, 64), y + random_range(0, 64), spr_crate_splinter, false);
	}
}