if (grabbed)
	return;
if phys_solid {
	event_user(0);
	with (solid_inst)
		scr_collide();
	event_user(0);
	with (solid_inst)
		physics_calculate();
	event_user(0);
} else {
	scr_collide();
	physics_calculate();
}
