image_speed = 0.35;
depth = 10;
solid_inst = noone;
playerID = noone;
spin = false;
inverted = false;
if (image_xscale == 1)
{
	with (instance_create(x, y, obj_onewaysolid))
	{
		image_yscale = 2;
		other.solid_inst = id;
	}
}
if (image_xscale == -1)
{
	inverted = true;
	with (instance_create(x, y, obj_onewaysolid))
	{
		image_xscale = -1;
		image_yscale = 2;
		other.solid_inst = id;
	}
}