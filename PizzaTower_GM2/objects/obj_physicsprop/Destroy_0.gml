if (material != "bricks" && material != "metal") {
	repeat (8)
	{
		with (create_debris(x + random_range(0, 64), y + random_range(0, 64), debris, false))
		{
			hsp = random_range(-5, 5);
			vsp = random_range(-10, 10);
			image_speed = 0;
			image_index = random_range(0, image_number - 1);
		}
	}
	fmod_event_one_shot("event:/sfx/misc/breakblock", x, y);
}
if (drop != noone)
	instance_create(x,y,drop)
if solid_inst != noone
	instance_destroy(solid_inst);