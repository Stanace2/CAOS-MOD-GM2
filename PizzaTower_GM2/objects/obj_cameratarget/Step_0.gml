if (follow == undefined || !instance_exists(follow)) {
	if (ease == 0) {
		x += hsp;
		y += vsp;
	} else {
		x = Approach(x, 0, ease);
		y = Approach(y, 0, ease);
	}
	if (decay != 0) {
		hsp = Approach(hsp, 0, abs(decay));
		vsp = Approach(vsp, 0, abs(decay));
	}
} else {
	x = follow.x
	y = follow.y
}