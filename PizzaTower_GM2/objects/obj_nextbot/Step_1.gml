if (instance_exists(obj_fadeout))
	return;
var _baddie = noone;
var _player = noone;
if instance_exists(obj_baddie) {
	_baddie = instance_nearest(x,y,obj_baddie);
}
if instance_exists(obj_player1) {
	_player = instance_nearest(x,y,obj_player1);
}
if (instance_exists(obj_baddie) && instance_exists(obj_player1)) {
	if (point_distance(x, y, _baddie.x, _baddie.y) <= point_distance(x, y, _player.x, _player.y))
		victim = _baddie;
	else 
		victim = _player;
} else if instance_exists(obj_player1) {
	victim = _player;
} else
	victim = noone;
if (_player.state == states.actor) {
	victim = noone;
	if instance_exists(obj_baddie)
		victim = _baddie;
}
if (victim != noone && instance_exists(victim)) {
	var _f = collision_line(x, y + 45, victim.x, victim.y + 45, obj_solid, false, true) == noone && ((!place_meeting(x,y + 1,obj_platform) && !place_meeting(x,y,obj_platform)) || collision_line(x, y + 45, victim.x, victim.y + 45, obj_platform, false, true) == noone);
	var _s = collision_line(x, y, victim.x, victim.y, obj_solid, false, true) == noone && ((!place_meeting(x,y + 1,obj_platform) && !place_meeting(x,y,obj_platform)) || collision_line(x, y, victim.x, victim.y, obj_platform, false, true) == noone);
	sight = _f || _s;
	v_below = (y < victim.y)
	v_dis = point_distance(x, y + 45, victim.x, victim.y + 45);
	if (sight) {
		philly = -1;
		dir = sign(victim.x - x);
	} else {
		var _yee = scr_nextbot_pathing();
		if _yee[0] == undefined {
			if _yee[1] == undefined
				philly = victim.x;
			else
				philly = _yee[1];
		}
		if _yee[1] == undefined {
			if _yee[0] == undefined
				philly = victim.x;
			else
				philly = _yee[0];
		}
		if (philly == -1 && philly != victim.x) {
			if (point_distance(_yee[0], y + 45, victim.x, victim.y + 45) <= point_distance(_yee[1], y + 45, victim.x, victim.y + 45))
				philly = _yee[0];
			else
				philly = _yee[1];
		}
		dir = sign(philly - x);
	}
	if (dir == 0)
		dir = 1;
	if (victim.object_index == obj_player1) {
		if (!victim.grounded && jump_buffer == 0)
			jump_buffer = 20;
	}
}
if jump_buffer > 0
	jump_buffer--;