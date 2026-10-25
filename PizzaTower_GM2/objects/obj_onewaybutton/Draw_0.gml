shader_set(global.Pal_Shader);
var _type = 1;
if (inverted) {
	_type = 2;
	if (vertical)
		_type = 4;
} else {
	if (vertical)
		_type = 3;
}
pal_swap_set(spr_onewaypalette, _type, 0)  
draw_self();
shader_reset();