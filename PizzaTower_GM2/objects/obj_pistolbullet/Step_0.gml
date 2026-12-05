if scr_solid(x,y)
	instance_destroy();
// I dont know, why in hell, earth and heaven, why THIS object, is an exception to the scr_meeting function
// this BITCH thinks it's better than me, FUCK YOU
if (place_meeting(x,y,obj_onewaysolid)) {
	var _shit = instance_place(x,y,obj_onewaysolid)
	if (_shit != noone) {
		if (_shit.image_xscale == image_xscale)
			instance_destroy();
	}
}
// The exception is probably caused by the lack of position correction and collision detection from scr_collide, gotta take tha' in mind
var _x = x;
x += (image_xscale * spd);
y += -spdh;
if (instance_exists(obj_bossplayerdeath))
{
	instance_destroy();
	exit;
}
var dmg;
if (sprite_index == spr_peppinobulletGIANT)
{
	dmg = 6;
}
else
{
	dmg = 1;
}
scr_pistolcollision(dmg, _x);
if (sprite_index == spr_peppinobulletGIANT)
{
	mask_index = sprite_index;
}
