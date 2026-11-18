if (phys_hp < 12) {
	if (health_step == 1) {
		health_step--;
		if (fragility != 1)
			fragility = 11;
		sprite_index = spr_metalbarrel_explosive_ticking;
	}
}