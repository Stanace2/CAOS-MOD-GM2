with (obj_player1) {
	if (key_jump || key_slap2 || key_attack2 || key_shoot2 || key_left2 || key_right2 || key_up2 || key_down2) {
		instance_destroy(other);	
	}
}
with (obj_tv) {
	state = states.normal
	sprite_index = spr_tv_off
}