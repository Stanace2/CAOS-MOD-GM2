if (!collide)
	return;
with (obj_solid) {
	if (variable_instance_exists(self, "has_physics")) {
		if (has_physics) {
			h_momentum = 20 * sign(other.x - x);
			v_momentum = 20 * sign(y - other.y);
			hsp += physics_bounce("h_momentum");
			vsp += physics_bounce("v_momentum");
			h_momentum = 0;
			v_momentum = 0;
		}
	}
}