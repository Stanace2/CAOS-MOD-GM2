if (state != nbstates.chase)
	return;
if (other.state == states.actor)
	return;
if (instance_exists(obj_fadeout))
	return;
//scr_hurtplayer(other);
instance_create(x,y,obj_gm_deatheffect);
with (instance_create(obj_player1.x,obj_player1.y,obj_ragdoll)) {
	hsp = other.hsp * 2;
	vsp = random_range(-20,-35);
	spr_flying = obj_player1.spr_gmdeath_fly;
	spr_rest = obj_player1.spr_gmdeath_rest;
	spr_land = obj_player1.spr_gmdeath_land;
	spr_palette = obj_player1.spr_palette;
	paletteselect = obj_player1.paletteselect;
	with (instance_create(x,y,obj_cameratarget)) {
		follow = other;
	}
}
fmod_event_one_shot_3d("event:/chaos-sfx/gm_/nextbot/scream", x, y);
fmod_event_one_shot_3d("event:/chaos-sfx/misc/hldeath", x, y);
fmod_event_one_shot_3d("event:/chaos-sfx/gm_/meat_heavy", x, y);