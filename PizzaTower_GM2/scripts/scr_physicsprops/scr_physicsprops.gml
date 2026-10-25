function physics_create() {
	hsp = 0;
	vsp = 0;
	hsp_carry = 0; 
	vsp_carry = 0;
	platformid = -4;
	grav = 0.5;
	grounded = false;
	mass = 1; // Mass of 1 peppino
	weight = 0;
	force = 0;
	bounciness = 0.5; // 0 to 1
	bounce_entropy = 0;
	endurance = 1;
	terminal_v = 20;
	v_momentum = 0;
	h_momentum = 0;
	airdrag = 0.01;
	phys_friction = 0.3;
	has_physics = true;
}

function physics_calculate() {
	terminal_v = mass * 20;
	if (!grounded) {
		hsp = Approach(hsp, 0, airdrag);
	} else
		hsp = Approach(hsp, 0, phys_friction);
	if (vsp < terminal_v && !grounded)
		vsp += mass * grav;
	if (hsp != 0)
		force = abs(hsp) * mass;
	else
		force = 0;
	if (abs(vsp) > 0.5)
		weight = abs(vsp) * mass;
	else
		weight = 0;
	
	if (scr_solid(x, y + vsp,0,0))
		v_momentum = max(abs(vsp), abs(v_momentum)) * sign(vsp);
	if ((scr_solid(x, y - 1,0,0) || scr_solid(x, y + 1,0,0)) && v_momentum != 0) {
		inject_physics(instance_place(x,y + sign(v_momentum), obj_solid));
		vsp = physics_bounce("v_momentum");
		v_momentum = 0;
	}
	if (scr_solid(x + hsp, y,0,0)) 
		h_momentum = max(abs(hsp), abs(h_momentum)) * sign(hsp);
	if ((scr_solid(x - 1, y,0,0) || scr_solid(x + 1, y,0,0)) && h_momentum != 0) {
		inject_physics(instance_place(x + sign(h_momentum),y, obj_solid));
		hsp = physics_bounce("h_momentum");
		h_momentum = 0;
	}
	
	if scr_slope() {
		var _slope = instance_place(x, y + 1, obj_slope);
		if (_slope != noone) {
			var _a = abs(_slope.image_xscale);
			var _b = abs(_slope.image_yscale);
			var _h = sqrt(power(_a,2) + power(_b,2));
			var _ba = arccos((power(_a,2) + power(_h,2) - power(_b,2)) / (2 * _a * _h)) * (180 / pi);
			var _sspeed = 0.25 * ((grav * sin(_ba)) + ((mass * grav) / (1 + phys_friction))) * _slope.image_xscale * -1;
			trace(_sspeed);
			if (_sspeed > 0.01 && abs(hsp) < terminal_v)
				hsp += _sspeed;
		}
	}
	
	physics_player();
}

function physics_player() {
	if instance_exists(obj_player) {
		with (obj_player1) {
			var _slow = (state == states.normal || state == states.jump || state == states.crouchjump || state == states.crouch || state == states.tumble)
			var _fastlight = (state == states.tumble || state == states.mach2 || state == states.mach2)
			if (place_meeting(x + xscale,y,other)) {
				
			}
		}
	}
}

function physics_bounce(_vector) {
	if (_vector == undefined)
		return;
	var _value = variable_instance_get(self, _vector);
	if (_vector == "v_momentum" || _vector == "vsp") {
		bounce_entropy = 5 * mass * ((bounciness - 1) / (grav - 1));
		if (bounce_entropy < (mass * grav) + grav)
			bounce_entropy = ((mass * grav) + grav) * 1.1;
		if (abs(_value) > bounciness) {
			return (_value + (bounce_entropy * sign(_value) * -1)) * (bounciness) * -1;
			if (abs(_value) < (mass * grav) + grav)
				return 0;
		} else {
			return 0;
			grounded = true;
		}
	}
	if (_vector == "h_momentum" || _vector == "hsp") {
		bounce_entropy = mass * bounciness;
		return (_value + (bounce_entropy * sign(_value) * -1)) * (bounciness) * -1;
	}
}

function inject_physics(_obj) {
	if (_obj == undefined || _obj == noone)
		return;
		
	var _hd = sign(h_momentum)
	var _vd = sign(v_momentum)
	
	trace(concat("found for inject ", object_get_name(_obj.object_index)));
		
	switch (_obj.object_index) {
		case obj_physicsprop:
			_obj.hsp = (h_momentum / _obj.mass)
			_obj.vsp = (v_momentum / _obj.mass)
			break;
	}
}