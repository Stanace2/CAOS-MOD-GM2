image_speed = 0.35;
depth = 1;
solid_inst = noone;
playerID = noone;
if (image_xscale == 1)
{
	with (instance_create(x, y, obj_solid))
	{
		image_yscale = 2;
		image_xscale *= 32/26; //This is the player's width
		wall = other.id;
		other.solid_inst = id;
	}
}
if (image_xscale == -1)
{
	with (instance_create(x - 38, y, obj_solid))
	{
		image_yscale = 2;
		image_xscale *= 32/26;
		wall = other.id;
		other.solid_inst = id;
	}
}
