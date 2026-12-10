if (phys_solid && solid_inst == noone) {
	switch (material) {
		case "bricks":
			with (instance_create(x -32,y -32,obj_destroyable3)) {
				physics_create();
				mass = other.mass;
				bounciness = other.bounciness;
				airdrag = other.airdrag;
				phys_friction = other.phys_friction;
				pushable = other.pushable;
				phys_hp = other.phys_hp;
				fragility = other.fragility;
				drop = other.drop;
				can_rotate = other.can_rotate;
				phys_parent = other.id;
				bumpsnd = other.bumpsnd;
				visible = false;
				other.solid_inst = id;
			}
		case "metal":
			with (instance_create(x - 32,y -32,obj_metalblock)) {
				physics_create();
				mass = other.mass;
				bounciness = other.bounciness;
				airdrag = other.airdrag;
				phys_friction = other.phys_friction;
				pushable = other.pushable;
				phys_hp = other.phys_hp;
				fragility = other.fragility;
				drop = other.drop;
				can_rotate = other.can_rotate;
				phys_parent = other.id;
				bumpsnd = other.bumpsnd;
				visible = false;
				other.solid_inst = id;
			}
		default:
			with (instance_create(x - 32,y -32,obj_solid)) {
				physics_create();
				mass = other.mass;
				bounciness = other.bounciness;
				airdrag = other.airdrag;
				phys_friction = other.phys_friction;
				pushable = other.pushable;
				phys_hp = other.phys_hp;
				fragility = other.fragility;
				drop = other.drop;
				debris = other.debris;
				phys_solid = other.phys_solid;
				can_rotate = other.can_rotate;
				phys_parent = other.id;
				other.solid_inst = id;
				bumpsnd = other.bumpsnd;
				image_xscale = 2;
				image_yscale = 2;
			}
	}
}
if (phys_solid)
	collide_player = true;

if (array_length(collided) > 0) {
	for (var i = 0; i < array_length(collided); i++) {
		if (!instance_exists(collided[i])) {
			array_delete(collided,i,1);
			continue;
		}
		if (!place_meeting(x,y,collided[i]))
			array_delete(collided,i,1);
	}
}

bounced_side = false;
bounced_top = false;