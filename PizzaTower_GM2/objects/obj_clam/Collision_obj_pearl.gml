with (other) {
	if other.clam_type == pearl_type && other.sprite_index != spr_clam_marry && other.sprite_index != spr_clam_closed {
		with (obj_player) {
			if ((state == states.grab || state == states.finishingblow) && phys_ID == other.id) {
				state = states.normal;
			}
		}
		fmod_event_one_shot_3d("event:/chaos-sfx/gimmicks/mrclam/close", x, y);
		other.sprite_index = spr_clam_marry;
		other.image_index = 0;
		silent_death = true;
		ds_list_add(global.saveroom, id);
		ds_list_add(global.saveroom, other.id);
		instance_destroy();
		instance_destroy(other.solid_inst);
	}
}