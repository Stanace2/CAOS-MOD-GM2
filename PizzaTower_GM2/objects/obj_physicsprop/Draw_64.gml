if (!showdata)
	return;
draw_set_font(lang_get_font("smallfont"))
draw_set_halign(fa_right)
draw_set_valign(fa_top)
var _arr = [
	concat("x: ", x, " y: ", y),
	concat("hsp: ", hsp),
	concat("vsp: ", vsp),
	concat("grav: ", grav),
	concat("grounded: ", grounded),
	concat("mass: ", mass),
	concat("weight: ", weight),
	concat("force: ", force),
	concat("bounciness: ", bounciness),
	concat("bounce_entropy: ", bounce_entropy),
	concat("v_momentum: ", v_momentum),
	concat("h_momentum: ", h_momentum),
	concat("push_speed: ", push_speed),
	concat("hp: ", phys_hp),
	concat("rotation: ", rot)
]
var _padding = 8;
var _offset = 0;
draw_set_color(c_yellow);
for (var i = 0; i < array_length(_arr); i++) {
	var tw = string_width(_arr[i])
	var th = string_height(_arr[i])
	draw_sprite_ext(spr_fontbg,0,
		SCREEN_WIDTH - 10,
		_offset + sprite_get_yoffset(spr_smallerfont), 
		string_length(_arr[i]) * sprite_get_width(spr_smallerfont) *-1, 
		sprite_get_height(spr_smallerfont) - sprite_get_yoffset(spr_smallerfont),
		0,c_black,0.6)
	draw_text(SCREEN_WIDTH - 10, _offset, string_upper(_arr[i]))
	_offset += 20
}
//concat("clingexitspeed: ", clingexitspeed)