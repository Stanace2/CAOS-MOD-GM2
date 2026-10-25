shader_set(global.Pal_Shader);
var _or = 1;
if object_index == obj_onewaywallV {
	if image_yscale == 1 {
		if (sprite_index == spr_onewaywall_invertV && image_index > 6)
			_or = 4;
		else
			_or = 3;
	}
	else {
		if (sprite_index == spr_onewaywall_invertV && image_index > 6)
			_or = 3;
		else
			_or = 4;	
	}
} else {
	if image_xscale == -1 {
		if (sprite_index == spr_onewaywall_invert && image_index > 6)
			_or = 1;
		else
			_or = 2;
	}
	else {
		if (sprite_index == spr_onewaywall_invert && image_index > 6)
			_or = 2;
		else
			_or = 1;
	}
		
}
pal_swap_set(spr_onewaypalette, _or, 0)  
draw_self();
shader_reset();