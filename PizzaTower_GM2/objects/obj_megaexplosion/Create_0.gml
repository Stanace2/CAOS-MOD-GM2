depth = -8;
image_speed = 0.35;
mask_index = spr_barrelexplosion_mask;
collide = false;
fmod_event_one_shot_3d("event:/chaos-sfx/misc/redExplosion", x, y);
with (obj_camera)
{
	shake_mag = 30;
	shake_mag_acc = 60 / room_speed;
}