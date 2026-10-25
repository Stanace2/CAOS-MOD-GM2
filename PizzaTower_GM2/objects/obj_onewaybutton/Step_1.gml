if (!vertical) {
	if (((global.oneway == 1 && inverted) || (global.oneway == -1 && !inverted)) && sprite_index != spr_onewaybutton_press) {
		sprite_index = spr_onewaybutton_press;
		image_index = 0;
	}
	if (((global.oneway == -1 && inverted) || (global.oneway == 1 && !inverted)) && sprite_index == spr_onewaybutton_press)
		sprite_index = spr_onewaybutton_unpress;
} else {
	if (((global.onewayvertical == 1 && inverted) || (global.onewayvertical == -1 && !inverted)) && sprite_index != spr_onewaybutton_press) {
		sprite_index = spr_onewaybutton_press;
		image_index = 0;
	}
	if (((global.onewayvertical == -1 && inverted) || (global.onewayvertical == 1 && !inverted)) && sprite_index == spr_onewaybutton_press)
		sprite_index = spr_onewaybutton_unpress;
}

if (ANIMATION_END) {
	if (sprite_index == spr_onewaybutton_press)
		image_index = image_number - 1;
	if (sprite_index == spr_onewaybutton_unpress)
		sprite_index = spr_onewaybutton;
}