if state != nbstates.chase
	return;
with (other) {
	if (baddieID.object_index == obj_pizzaball) {
		if (baddieID.state != states.hit) {
			fmod_event_one_shot_3d("event:/sfx/pep/punch", x, y);
			baddieID.hitLag = 0;
			baddieID.hitX = baddieID.x;
			baddieID.hitY = baddieID.y;
			mach3destroy = true;
			baddieID.hp -= 1;
			instance_create(baddieID.x, baddieID.y, obj_parryeffect);
			baddieID.alarm[3] = 3;
			baddieID.state = states.hit;
			baddieID.image_xscale = other.dir;
			instance_create(x, y, obj_slapstar);
			instance_create(x, y, obj_slapstar);
			instance_create(x, y, obj_slapstar);
			instance_create(x, y, obj_baddiegibs);
			instance_create(x, y, obj_baddiegibs);
			instance_create(x, y, obj_baddiegibs);
		}
	} else {
		instance_destroy();
		instance_destroy(baddieID);
	}
}