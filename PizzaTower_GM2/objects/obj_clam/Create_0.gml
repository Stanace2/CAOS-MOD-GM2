depth = 9;
image_speed = 0.35;
solid_inst = noone;
clam_type = 3;
if (ds_list_find_index(global.saveroom, id) == -1) {
	with (instance_create(x,y,obj_solid)) {
		image_yscale = 3;
		image_xscale = other.image_xscale;
		other.solid_inst = id;
	}
} else
	sprite_index = spr_clam_closed;
