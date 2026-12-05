if (y > room_height) {
	silent_death = true;
	if (phys_solid)
		instance_destroy(solid_inst);
	instance_destroy();
}