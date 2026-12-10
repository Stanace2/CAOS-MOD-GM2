with (obj_player1) {
	visible = true;
	x = roomstartx;
	y = roomstarty;
	landAnim = false;
	if (!isgustavo)
		state = states.normal;
	else
		state = states.ratmount;
	hsp = 0;
	vsp = 0;
	movespeed = 0;
	clingexitspeed = 0;
	ratmount_movespeed = 0;
}
instance_destroy(obj_cameratarget);
with (obj_nextbot) {
	event_perform(ev_other, ev_room_start);
}