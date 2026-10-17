with (instance_place(x + spd, y, obj_shotgunblock))
{
	instance_destroy();
}
with (instance_place(x, y - spdh, obj_shotgunblock))
{
	instance_destroy();
}
with (instance_place(x + spd, y, obj_destructibles))
{
	instance_destroy();
}
if (instance_place(x + spd, y, obj_solid) != noone && instance_place(x + spd, y, obj_solid).object_index != obj_invertedplatform)
	instance_destroy();
if (instance_place(x + spd, y, obj_slope) != noone)
	instance_destroy();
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
