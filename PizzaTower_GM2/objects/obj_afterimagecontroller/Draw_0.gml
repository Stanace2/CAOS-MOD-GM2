for (var i = 0; i < ds_list_size(global.afterimage_list); i++)
{
	var b = ds_list_find_value(global.afterimage_list, i);
	with (b)
	{
		if (visible)
		{
			b = image_blend;
			var a = other.alpha[identifier];
			var shd = false;
			if (identifier == afterimagetype.firemouth)
			{
				a = alpha;
				shd = true;
				shader_set(shd_color_afterimage);
				shader_set_uniform_f(other.shd_color_red, 0.97);
				shader_set_uniform_f(other.shd_color_green, 0.43);
				shader_set_uniform_f(other.shd_color_blue, 0.09);
			}
			else if (identifier == afterimagetype.blue)
			{
				a = alpha;
				shd = true;
				shader_set(shd_color_afterimage);
				shader_set_uniform_f(other.shd_color_red, 0.17);
				shader_set_uniform_f(other.shd_color_green, 0.49);
				shader_set_uniform_f(other.shd_color_blue, 0.9);
			}
			else if (identifier == afterimagetype.red)
			{
				a = alpha;
				shd = true;
				shader_set(shd_color_afterimage);
				shader_set_uniform_f(other.shd_color_red, 0.8745098039215686);
				shader_set_uniform_f(other.shd_color_green, 0.1843137254901961);
				shader_set_uniform_f(other.shd_color_blue, 0);
			}
			else if (identifier == afterimagetype.red_alt)
			{
				a = alpha;
				shd = true;
				shader_set(shd_color_afterimage);
				shader_set_uniform_f(other.shd_color_red, 1);
				shader_set_uniform_f(other.shd_color_green, 0);
				shader_set_uniform_f(other.shd_color_blue, 0);
			}
			else if (identifier == afterimagetype.noise)
			{
				a = alpha;
				shd = true;
				shader_set(shd_noise_afterimage);
				var pal = 1;
				if (obj_player1.paletteselect == 0)
				{
					pal = 5;
				}
				noise_aftimg_set_pal(obj_player1.spr_palette, obj_player1.paletteselect, pal);
				noise_aftimg_set_pattern(global.palettetexture, 0);
			}
			else if (identifier == afterimagetype.blur)
			{
				a = alpha;
				b = get_dark(other.image_blend, obj_drawcontroller.use_dark, true, x, y);
				if (instance_exists(playerid) && playerid.usepalette)
				{
					shd = true;
					shader_set(global.Pal_Shader);
					if (playerid.object_index == obj_player1)
					{
						pattern_set(global.Base_Pattern_Color, sprite_index, image_index, image_xscale, image_yscale, global.palettetexture);
					}
					else if (playerid.object_index == obj_swapmodegrab)
					{
						pattern_set(global.Base_Pattern_Color, sprite_index, image_index, image_xscale, image_yscale, playerid.patterntexture);
					}
					pal_swap_set(playerid.spr_palette, playerid.paletteselect, false);
				}
			}
			else if (identifier == afterimagetype.wind)
            {
                a = alpha
                shd = true
                var ex = global.wdodge_color1
                var tail_ex = global.wdodge_color2
                scr_colormap(shd_gm_full, tail_ex[0], tail_ex[1], tail_ex[2], ex[0], ex[1], ex[2])
            }
			else {
				shd = true;
				var _shader = shd_gm_full_filterless;
				var _br = 0
				var _bg = 0
				var _bb = 0
				if (variable_struct_exists(self, "playerid")) {
					if playerid.characterID == characters.st || playerid.characterID == characters.dos || playerid.characterID == characters.wm
						_shader = shd_gm_afterimage;
					if playerid.characterID == characters.wm {
						if colour_get_red(b) == 37 {
							_br = 7
							_bg = 37
							_bb = 43
						} else {
							_br = 59
							_bg = 25
							_bb = 48
						}
					}
					if playerid.characterID == characters.st {
						if colour_get_red(b) == 179 {
							_br = 0
							_bg = 213
							_bb = 53
						}
						else {
							_br = 255
							_bg = 98
							_bb = 0
						}
					}
				}
				scr_colormap(_shader, _br, _bg, _bb, colour_get_red(b), colour_get_green(b), colour_get_blue(b))
				b = c_white
			}
			draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, b, a);
			if (shd)
			{
				pattern_reset();
				shader_reset();
			}
		}
	}
}
