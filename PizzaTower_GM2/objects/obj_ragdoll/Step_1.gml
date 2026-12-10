if (ini_ragdoll) {
	sprite_index = spr_flying;
	ini_ragdoll = false;
	image_index = floor(random_range(0, image_number));
}
event_inherited();

