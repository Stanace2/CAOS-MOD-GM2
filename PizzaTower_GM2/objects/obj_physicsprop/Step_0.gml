if (grabbed)
	return;
if phys_solid {
	with (solid_inst) {
		if (!instance_exists(phys_parent) || phys_parent == noone || phys_parent == -1)
			instance_destroy();
	}
	if (!instance_exists(solid_inst) || solid_inst == noone || solid_inst == -1)
		instance_destroy();
	event_user(0);
	with (solid_inst)
		scr_collide();
	event_user(0);
	with (solid_inst)
		physics_calculate();
	event_user(0);
	with (solid_inst)
		scr_rail_phy();
	event_user(0);
} else {
	scr_collide();
	physics_calculate();
	scr_rail_phy();
}
