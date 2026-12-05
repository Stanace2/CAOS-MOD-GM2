shader_set(global.Pal_Shader);
pal_swap_set(spr_pearlpalette, pearl_type, 0)  
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, rot, image_blend, image_alpha);
shader_reset();
if (!showdata)
	return;
draw_set_font(lang_get_font("smallfont"))
draw_set_halign(fa_center)
draw_set_valign(fa_top)
draw_text(x, y - 50, concat("h speed: ",choose_speed()[0]));
draw_text(x, y - 75, concat("hsp: ",hsp));
draw_text(x, y - 100, concat("h_momentum: ",h_momentum));
draw_text(x, y - 125, concat("v speed: ",choose_speed()[1]));
draw_text(x, y - 150, concat("vsp: ",vsp));
draw_text(x, y - 175, concat("v_momentum: ",v_momentum));