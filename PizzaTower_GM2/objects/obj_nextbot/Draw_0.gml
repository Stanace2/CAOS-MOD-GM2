if (!showdata) {
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
	if (state == nbstates.hide || shakey > 0) {
		scr_colormap(shd_gm_simple, 13, 13, 33, 36, 33, 54);
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
		shader_reset();
	}
	return;
}
var _arr = scr_nextbot_pathing();
if _arr[0] != undefined {
	draw_set_colour(c_lime);
	draw_circle(_arr[0], y + 45, 16, 0);
}
if _arr[1] != undefined {
	draw_set_colour(c_red);
	draw_circle(_arr[1], y + 45, 16, 0);
}
if (victim != noone && instance_exists(victim)) {
	if sight
	    draw_set_colour(c_lime);
	else
	    draw_set_colour(c_red);
	draw_line(x, y + 45, victim.x, victim.y + 45);
	draw_line(x, y, victim.x, victim.y);
}
draw_sprite(spr_player_mask,0,x,y);