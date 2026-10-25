image_speed = 0.35;
depth = 1;
solid_inst = noone;
playerID = noone;
spin = false;
inverted = false;
if (image_yscale == 1)
{
	with (instance_create(x, y, obj_platform))
	{
		image_xscale = 2;
		other.solid_inst = id;
	}
}
if (image_yscale == -1)
{
	inverted = true;
	with (instance_create(x, y, obj_invertedplatform))
	{
		image_xscale = 2;
		other.solid_inst = id;
	}
}
