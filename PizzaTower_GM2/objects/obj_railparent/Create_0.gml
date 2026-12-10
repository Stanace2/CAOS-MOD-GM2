alarm[0] = 1;
image_speed = 0.35;
maxmovespeed = 3;
movespeed = maxmovespeed;
dir = 1;
depth = 50;
spr_left = noone;
spr_right = noone;
objectlist = [obj_physicsprop, obj_dashpad, obj_movingspike, obj_fakesuperspring, obj_pinballlauncher];
use_left = true;
use_right = true;
draw = true;
if (scr_meeting(x + 1, y, obj_solid))
{
	use_right = false;
}
if (scr_meeting(x - 1, y, obj_solid))
{
	use_left = false;
}
surf = noone;
