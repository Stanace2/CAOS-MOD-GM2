function physics_create() {
	depth = -5;
	silent_death = false;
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
	terminal_v = 20;
	v_momentum = 0;
	h_momentum = 0;
	airdrag = 0.01;
	phys_friction = 0.3;
	push_speed = 0;
	push_player = noone;
	on_slope = noone;
	pushable = true;
	thrown = 0;
	material = "none"; // bricks | metal
	phys_hp = -1;
	fragility = 10;
	drop = noone;
	debris = spr_metalblockdebris;
	has_physics = true;
	can_rotate = true;
	rot = 0;
	pr = 0;
	rotation_step = 90;
	phys_solid = true;
	grabbable = false;
	grabbed = false;
	dropped = false;
	tossed = 0;
	collide_enemy = true;
	collide_player = true;
	collide_gimmicks = true;
	collide_own = true;
	solid_inst = noone;
	phys_parent = noone;
	hurtbox_collisions = [obj_slashhitbox, obj_bazooka, obj_playerbomb, obj_canongoblinbomb, obj_pistolbullet, obj_bombexplosion, obj_playerexplosion, obj_playerbombexplosion, obj_shotgunbullet, obj_spike, obj_water, obj_current, obj_boilingsauce, obj_canonexplosion, obj_minijohn_hitbox, obj_peasantohitbox, obj_hurtbox, obj_baddiehurtbox];
	collided = [];
	bumpsnd = "event:/chaos-sfx/gm_/generic";
	breaksnd = "event:/chaos-sfx/gm_/generic";
	showdata = false;
	bounced_side = false;
	bounced_top = false;
	quickbounce = true;
	rot_spd = 1;
}

function physics_calculate() {
	terminal_v = mass * 20;
	if (!grounded) {
		hsp = Approach(hsp, 0, airdrag);
	} else
		hsp = Approach(hsp, 0, phys_friction);
	if (!tossed) {
		if (vsp < terminal_v && !grounded)
			vsp += mass * grav;
	} else
		vsp = 0;
	if (hsp != 0)
		force = abs(hsp) * mass;
	else
		force = 0;
	if (abs(vsp) > 0.5)
		weight = abs(vsp) * mass;
	else
		weight = 0;
	h_momentum = Approach(h_momentum, 0, phys_friction);
	
	var _vd = sign(vsp);
	if (_vd == 0)
		_vd = sign(v_momentum);
	if (scr_solid(x, y + vsp,0,0))
		v_momentum = max(abs(vsp), abs(v_momentum)) * _vd;
	if ((scr_solid(x, y - 1,0,0) || scr_solid(x, y + 1,0,0)) && v_momentum != 0) {
		inject_physics(instance_place(x,y + sign(v_momentum), obj_solid), choose_speed()[0], choose_speed()[1]);
		vsp = physics_bounce("v_momentum");
		v_momentum = 0;
	}
	var _hd = sign(hsp);
	if (_hd == 0)
		_hd = sign(h_momentum);
	if (scr_solid(x + hsp, y,0,0)) 
		h_momentum = max(abs(hsp), abs(h_momentum)) * _hd;
	if ((scr_solid(x - 1, y,0,0) || scr_solid(x + 1, y,0,0)) && h_momentum != 0) {
		inject_physics(instance_place(x + sign(h_momentum),y, obj_solid), choose_speed()[0], choose_speed()[1]);
		hsp = physics_bounce("h_momentum");
	}
	
	if (collide_own) {
		var _coltarget = object_index;
		if (phys_solid)
			_coltarget = phys_parent.object_index;
	
		if ((place_meeting(x + hsp ,y,_coltarget) || place_meeting(x,y + vsp,_coltarget)) && !phys_solid && !place_meeting(x,y,_coltarget)) {
			for (var j = 0; j < 2; ++j) {
				var _ih = 0;
				var _iv = 0;
				if (j == 0)
					_ih = hsp;
				else
					_iv = vsp;
				var _col = ds_list_create();
				var _physprop = instance_place_list(x + _ih,y + _iv,obj_physicsprop,_col,false)
				if (_physprop > 0) {
					for (var i = 0; i < _physprop; ++i)
				    {
						if (!ds_list_find_value(_col, i).phys_solid) {
							h_momentum = choose_speed()[0];
							v_momentum = choose_speed()[1];
					        inject_physics(ds_list_find_value(_col, i), choose_speed()[0], choose_speed()[1]);
							vsp = physics_bounce("v_momentum");
							hsp = physics_bounce("h_momentum");
							v_momentum = 0;
						}
				    }
				}
				ds_list_destroy(_col);
			}
		}
		if ((place_meeting(x,y,_coltarget) || place_meeting(x,y,obj_solid)) && !phys_solid) {
			if (vsp >= -1 && vsp <= 1)
				vsp = random_range(-15,15);
			if (hsp == 0)
				hsp = random_range(-15,15);
		}
	}
	
	if scr_slope() {
		var _slope = instance_place(x, y + 1, obj_slope);
		if (_slope != noone && !scr_meeting(x, y + 1, obj_solid)) {
			on_slope = _slope;
			var _a = abs(_slope.image_xscale);
			var _b = abs(_slope.image_yscale);
			var _h = sqrt(power(_a,2) + power(_b,2));
			var _ba = arccos((power(_a,2) + power(_h,2) - power(_b,2)) / (2 * _a * _h)) * (180 / pi);
			var _sspeed = 0.25 * ((grav * sin(_ba)) + ((1 + phys_friction) / (mass * 0.5))) * sign(_slope.image_xscale) * -1;
			//trace(_sspeed);
			if (abs(_sspeed) > phys_friction && abs(hsp) < terminal_v)
				hsp += _sspeed;
		}
	} else if (on_slope != noone) {
		on_slope = noone;
	}
	
	physics_player();
	physics_baddie();
	physics_hurtbox();
	physics_gimmicks();
	
	if (phys_hp == 0 && phys_hp > -1) {
		instance_destroy();
		if (phys_parent != noone && instance_exists(phys_parent))
			instance_destroy(phys_parent);
	}
	
	if (can_rotate) {
		if (rotation_step <= 0 && grounded) {
			pr = 0
		}
		else if (grounded && pr % rotation_step != 0) {
			var _q = rotation_step;
			for (var i = 0; i < (360/rotation_step); i++) {
				if (pr <= _q) {
					pr = _q;
					break
				}
				_q += rotation_step;
			}
		}
		if (!grounded) {
			pr += abs(hsp) * rot_spd;
			if (abs(vsp) > 4)
				pr += 0.5;
		}
		if (pr > 359)
			pr = 0
		var _ad = angle_difference(rot, pr);
		rot -= min(abs(_ad), 25) * sign(_ad);
	}
	
	if (tossed > 0)
		tossed--;
	
	if (((abs(hsp) > 8 || abs(vsp) > 11) && mass >= 1) || ((abs(hsp) > 18 || abs(vsp) > 15) && mass < 1)) {
		with (obj_destructibles)
	    {
	        if (place_meeting((x - other.hsp), y, other) || place_meeting((x + 1), y, other) || place_meeting((x - 1), y, other) || place_meeting(x, (y + other.vsp), other) || place_meeting(x, (y + 1), other) || place_meeting(x, (y - 1), other))
	            instance_destroy();
	    }
	}
	if (((abs(hsp) > 18 || abs(vsp) > 15) && mass >= 1 && mass < 2) || ((abs(hsp) > 8 || abs(vsp) > 11) && mass >= 2)) {
		with (obj_metalblock)
	    {
	        if (place_meeting((x - other.hsp), y, other) || place_meeting((x + 1), y, other) || place_meeting((x - 1), y, other) || place_meeting(x, (y + other.vsp), other) || place_meeting(x, (y + 1), other) || place_meeting(x, (y - 1), other))
	            instance_destroy();
	    }
	}
}

function physics_player() {
	if (!collide_player)
		return;
	if instance_exists(obj_player) {
		with (obj_player) {
			if (state == states.actor)
				return;
			if (other.tossed > 0)
				return;
			if (!place_meeting(x,y,other) && other.dropped) {
				other.dropped = false;
			}
			if (place_meeting(x,y,other) && other.dropped) {
				return;
			}
			if (place_meeting(x,y,other) && other.phys_solid) {
				other.hsp = 11 * xscale;
				if (y > other.y + 64)
					other.vsp = 11;
				else
					other.vsp = -11;
				state = states.bump;
				sprite_index = spr_bump;
			}
			if (other.grabbable && !other.phys_solid) {
				var wm = (characterID == characters.wm && state == states.punch)
				if (state == states.handstandjump || wm) {
					if place_meeting(x,y,other) {
						other.grabbed = true;
						other.pr = 0;
						other.rot = 0;
						other.hsp = 0;
						other.vsp = 0;
						grabbing_phys = true;
						phys_ID = other.id;
						fmod_event_one_shot_3d(phys_ID.bumpsnd, x, y);
						sprite_index = spr_haulingstart;
						image_index = 0;
						hsp = movespeed * xscale;
						vsp = 0;
						if (!grounded) {
							jumpstop = true;
							vsp = -11;
						}
						state = states.grab;
					}
					return;
				}
			}
			if (PLAYER_NORMAL && other.phys_solid) {
				if (other.pushable && state != states.crouch && state != states.crouchjump) {
					if (other.push_player != noone) {
						//trace(concat("Height: ", abs(bbox_top - bbox_bottom + 1)))
						if (other.on_slope != noone) {
							if (y + abs(bbox_top - bbox_bottom) > other.bbox_bottom - 2) {
								// Character is above 14 pixels from center of the prop
								// Heigth is 46 pixels
								y = other.bbox_bottom - abs(bbox_top - bbox_bottom) - 2;
							}
						}
						var i = 0;
						var old_x = x;
						while (!place_meeting(x + xscale,y,other) && i < abs(bbox_right - bbox_left)) {
							i++;
							x += xscale;
							if (i == abs(bbox_right - bbox_left)) {
								x = old_x;
							}
							if (i > 128)
								break;
						}
						if (move != xscale || move == 0 || !place_meeting(x + xscale,y,other))
						{
							if (other.push_player != noone) {
								other.push_speed = 0;
								other.push_player = noone;
								if (sprite_index == spr_phys_push) {
									if state = states.normal
										sprite_index = spr_idle;
									else
										sprite_index = spr_fall;
								}
							}
						}
						other.hsp = other.push_speed * xscale;
					}
					if (place_meeting(x + xscale,y,other)) {
						if (move == xscale) {
							image_speed = 0.35;
							if (other.push_player == noone) {
								other.push_player = id;
								if (state != states.crouch && state != states.crouchjump)
									sprite_index = spr_phys_push;
							}
							var _crouch = (state == states.crouch || state == states.crouchjump);
							var _bs = 7;
							if (_crouch)
								_bs = 4;
							var _res = _bs / (other.mass * (1 + (other.phys_friction * other.grav)));
							if (_res > _bs)
								_res = _bs;
							other.push_speed = Approach(other.push_speed, _res, 0.5);
						}
					}
				} else {
					if (place_meeting(x + hsp,y,other)) {
						with (other) {
							hsp = other.hsp;
							physics_bounce("hsp");
						}
					}
					if (place_meeting(x,y + vsp,other)) {
						with (other) {
							vsp = other.vsp;
							physics_bounce("vsp");
						}
					}
					with (other) {
						if (place_meeting(x + hsp,y,other)) {
							physics_bounce("hsp");
							with (other) {
								state = states.bump;
								sprite_index = spr_bump;
								image_index = 0;
								hsp = other.hsp;
							}
						}
						if (place_meeting(x,y + vsp,other)) {
							physics_bounce("vsp");
							with (other) {
								state = states.bump;
								sprite_index = spr_bump;
								image_index = 0;
								vsp = other.vsp;
							}
						}
					}
				}
			} else if (other.thrown == 0) {
				var _bump = false;
				if (other.mass >= 2 && abs(hsp) < 12) {
					_bump = true;
				}
				if (other.mass >= 3 && abs(hsp) < 16) {
					_bump = true;
				}
				if (other.mass >= 4) {
					_bump = true;
				}
				if !(_bump) {
					//trace("Detected for bump");
					var _helper = 0;
					if (PLAYER_HEAVY_H || PLAYER_HEAVY_HC)
						_helper = 15;
					//trace(concat("checking... ", place_meeting(x + hsp + (_helper * sign(hsp)),y,other) && !(PLAYER_NORMAL && hsp == 0)));
					if ((((state == states.mach3 || state == states.mach2 || state == states.tumble) && place_meeting(x + (32 * xscale),y,other)) || place_meeting(x + hsp + (_helper * sign(hsp)),y,other)) && !(PLAYER_NORMAL && hsp == 0)) {
						if ((other.material == "bricks" && (PLAYER_LIGHT_UN || PLAYER_LIGHT_HC || PLAYER_LIGHT_H)) || (other.material == "metal" && (PLAYER_HEAVY_UN || PLAYER_HEAVY_H || PLAYER_HEAVY_HC))) {
					
						} else {
							//trace("bumping...");
							with (other) {
								thrown = 10;
								hsp = other.hsp + (random_range(1, 5) * sign(other.hsp));
								if (other.vsp > -4 && other.vsp < 4)
									vsp += (floor(abs(hsp) / 1.7) * -1) + (random_range(1, 6) * -1);
								physics_bounce("hsp");
							}
						}
					}
				} 
				if (sprite_index == spr_hitwall && place_meeting(x + (xscale * 12),y,other)) {
					with (other) {
						hsp = ((16 / (mass * grav)) * other.xscale) + (random_range(1, 5) * other.xscale);
						if (other.vsp > -4 && other.vsp < 4)
							vsp += random_range(1, 9) * -1;
						physics_bounce("hsp");
					}
				}
				if (sprite_index == spr_wallsplat && (place_meeting(x + hsp,y,other) || place_meeting(x + xscale,y,other))) {
					with (other) {
						hsp = ((12 / mass) * other.xscale) + (random_range(1, 2) * other.xscale);
						if (other.vsp > -4 && other.vsp < 4)
							vsp += -9 + (random_range(1, 6) * -1);
						physics_bounce("hsp");
					}
				}
				if (place_meeting(x,y + vsp,other) && !(PLAYER_NORMAL && abs(vsp) < 1)) {
					if ((other.material == "bricks" && (PLAYER_LIGHT_UN || PLAYER_LIGHT_VCD || PLAYER_LIGHT_VD || PLAYER_LIGHT_VCU || PLAYER_LIGHT_VCU)) || (other.material == "metal" && (PLAYER_HEAVY_UN || PLAYER_HEAVY_VCD || PLAYER_HEAVY_VD || PLAYER_HEAVY_VCU || PLAYER_HEAVY_VU))) {
					
					} else {
						if (vsp > 1 || vsp < -1) {
							with (other) {
								thrown = 10;
								vsp = other.vsp;
								physics_bounce("vsp");
							}
						}
					}
				}
			}
			if (other.thrown > 0)
				other.thrown--;
		}
	}
}

function physics_baddie() {
	if (!collide_enemy)
		return;
	var _victim = instance_place(x,y,obj_baddiecollisionbox)
	var _prop = self;
	if (_victim != noone) {
		if (check_collision_spam(_victim.id))
			return;
		with (_victim) {
			if (!instance_exists(baddieID))
				return;
			with (baddieID) {
				if (state == states.grabbed)
					return;
			}
			with (baddieID)
			{
				if (thrown && linethrown)
			    {
					array_push(_prop.collided, _victim.id);
					with (_prop) {
						hsp = -(18 * other.image_xscale);
						physics_bounce("hsp");
					}
			        if (((!elite) || elitehit <= 0) && elitehurt && destroyable)
			            instance_destroy();
					else
						hsp *= -1;
			        thrown = 0;
			        fmod_event_one_shot_3d("event:/sfx/enemies/kill", x, y);
			        repeat (3)
			        {
			            with (create_debris(x, y, spr_slapstar))
			            {
			                hsp = random_range(-5, 5);
			                vsp = random_range(-10, 10);
			            }
			        }
			        instance_create(x, y, obj_bangeffect);
			        return;
			    }
			}
		}
		if (abs(vsp) >= 18) {
			with (_victim) {
				var _instakillable = (instance_exists(baddieID) && baddieID.invtime == 0 && baddieID.object_index != obj_bigcheese && baddieID.state != states.grabbed && !baddieID.invincible && baddieID.instantkillable)
				with (other)
					vsp = physics_bounce("vsp");
				if (_instakillable) {
					var _hitxscale = 1;
					with (other)
						_hitxscale = -sign(choose_speed()[0]);
					if (baddieID.object_index == obj_pizzaball) {
						if (baddieID.state != states.hit) {
							array_push(_prop.collided, _victim.id);
							fmod_event_one_shot_3d("event:/sfx/pep/punch", x, y);
							baddieID.hitLag = 0;
							baddieID.hitX = baddieID.x;
							baddieID.hitY = baddieID.y;
							mach3destroy = true;
							baddieID.hp -= 1;
							instance_create(baddieID.x, baddieID.y, obj_parryeffect);
							baddieID.alarm[3] = 3;
							baddieID.state = states.hit;
							baddieID.image_xscale = _hitxscale;
							instance_create(x, y, obj_slapstar);
							instance_create(x, y, obj_slapstar);
							instance_create(x, y, obj_slapstar);
							instance_create(x, y, obj_baddiegibs);
							instance_create(x, y, obj_baddiegibs);
							instance_create(x, y, obj_baddiegibs);
						}
					} else {
						instance_destroy();
						instance_destroy(baddieID);
					}
				}
			}
		} else if (abs(vsp) > 1) {
			with (_victim) {
				var lag = 10;
				with (baddieID)
				{
					if (state != states.hit) {
						array_push(_prop.collided, _victim.id);
						stuntouchbuffer = 15;
						fmod_event_one_shot_3d("event:/sfx/pep/mach2bump", x, y);
						instance_create(x, y, obj_bangeffect);
						state = states.hit;
						image_xscale = choose(-1,1);
						hithsp = choose(-1,1) * 12;
						hitvsp = (_prop.y - 180 - y) / 60;
						hitLag = lag;
						mach2 = true;
						hitX = x;
						hitY = y;
						invtime = 0;
						repeat (2)
						{
							with (create_debris(x, y, spr_slapstar))
							{
								vsp = irandom_range(-6, -11);
							}
						}
					}
				}
				with (other) {
					hsp = physics_bounce("hsp");
				}
			}
		}
		if (hsp != 0) {
			if (abs(hsp) < 12) {
				with (_victim) {
					var lag = 10;
					with (baddieID)
					{
						if (state != states.hit) {
							array_push(_prop.collided, _victim.id);
							stuntouchbuffer = 15;
							fmod_event_one_shot_3d("event:/sfx/pep/mach2bump", x, y);
							instance_create(x, y, obj_bangeffect);
							state = states.hit;
							if (hsp != 0) {
								image_xscale = -sign(_prop.hsp);
								hithsp = sign(_prop.hsp) * 12;
							}
							hitvsp = (_prop.y - 180 - y) / 60;
							hitLag = lag;
							mach2 = true;
							hitX = x;
							hitY = y;
							invtime = 0;
							repeat (2)
							{
								with (create_debris(x, y, spr_slapstar))
								{
									vsp = irandom_range(-6, -11);
								}
							}
						}
					}
					with (other) {
						hsp = physics_bounce("hsp");
					}
				}
			} else {
				with (_victim) {
					var _instakillable = (instance_exists(baddieID) && baddieID.invtime == 0 && baddieID.object_index != obj_bigcheese && baddieID.state != states.grabbed && !baddieID.invincible && baddieID.instantkillable)
					with (other) {
						if (mass < 1.2)
							hsp = physics_bounce("hsp");
						else
							hsp -= 4 * -sign(hsp);
					}
					if (_instakillable) {
						var _hitxscale = 1;
						with (other)
							_hitxscale = -sign(choose_speed()[0]);
						if (baddieID.object_index == obj_pizzaball) {
							array_push(_prop.collided, _victim.id);
							if (baddieID.state != states.hit) {
								fmod_event_one_shot_3d("event:/sfx/pep/punch", x, y);
								baddieID.hitLag = 0;
								baddieID.hitX = baddieID.x;
								baddieID.hitY = baddieID.y;
								baddieID.hp -= 1;
								mach3destroy = true;
								instance_create(baddieID.x, baddieID.y, obj_parryeffect);
								baddieID.alarm[3] = 3;
								baddieID.state = states.hit;
								baddieID.image_xscale = _hitxscale;
								instance_create(x, y, obj_slapstar);
								instance_create(x, y, obj_slapstar);
								instance_create(x, y, obj_slapstar);
								instance_create(x, y, obj_baddiegibs);
								instance_create(x, y, obj_baddiegibs);
								instance_create(x, y, obj_baddiegibs);
							}
						} else {
							instance_destroy();
							instance_destroy(baddieID);
						}
					}
				}
			}
		}
		
	}
}

function physics_hurtbox() {
	if (array_length(hurtbox_collisions) > 0) {
		for (var i = 0; i < array_length(hurtbox_collisions); i++) {
			if (!instance_exists(hurtbox_collisions[i]))
				continue;
			/*else
				trace(concat("This hurtbox exists ", object_get_name(hurtbox_collisions[i])));¨*/
			var _col = noone;
			_col = instance_place(x,y,hurtbox_collisions[i]);
			if (_col == noone)
				_col = instance_place(x + 1,y,hurtbox_collisions[i]);
			if (_col == noone)
				_col = instance_place(x - 1,y,hurtbox_collisions[i]);
			if (_col == noone)
				_col = instance_place(x,y + 1,hurtbox_collisions[i]);
			if (_col == noone)
				_col = instance_place(x,y - 1,hurtbox_collisions[i]);
			if (_col == noone)
				_col = instance_place(x + hsp,y,hurtbox_collisions[i]);
			if (_col == noone)
				_col = instance_place(x,y + vsp,hurtbox_collisions[i]);
			if (_col != noone) {
				switch (_col.object_index) {
					case obj_water:
					case obj_current:
					case obj_spike:
					case obj_boilingsauce:
						if (phys_hp != -1) {
							if (_col.object_index == obj_boilingsauce)
								phys_hp -= 20;
							if (phys_hp < 0)
								phys_hp = 0;
						}
						vsp = 15;
						if (_col.object_index == obj_boilingsauce)
							vsp += 10;
						if (_col.object_index == obj_current)
							hsp = -(25 * sign(_col.image_xscale));
						else
							hsp = choose(-15, 15);
						if (_col.object_index != obj_current)
							vsp = physics_bounce("vsp");
						else
							vsp *= -1;
						if (_col.object_index == obj_boilingsauce)
							hsp = physics_bounce("hsp", false);
						else
							hsp *= -1;
						if (_col.object_index == obj_water || _col.object_index == obj_current) {
							with (instance_create(x, y, obj_slidecloud))
							{
								sprite_index = spr_watereffect;
								fmod_event_one_shot_3d("event:/sfx/misc/waterslidesplash", x, y);
							}
						}
						if (_col.object_index == obj_boilingsauce) {
							fmod_event_one_shot_3d("event:/sfx/pep/burn", x, y);
							repeat (3)
							{
								instance_create(x, y, obj_firemouthflame);
							}
						}
						if (_col.object_index == obj_spike) {
							fmod_event_one_shot_3d("event:/sfx/enemies/pizzardelectricity", x, y);
						}
						break;
					case obj_shotgunbullet:
						if (phys_hp != -1) {
							if (_col.minigun)
								phys_hp -= 7;
							if (_col.shotgun && !_col.minigun)
								phys_hp -= 20;
							if (phys_hp < 0)
								phys_hp = 0;
						}
						if (_col.minigun)
							hsp = -(12 * _col.image_xscale);
						if (_col.shotgun && !_col.minigun)
							hsp = -(20 * _col.image_xscale);
						vsp = choose(0, 0, 9, 11);
						vsp = physics_bounce("vsp");
						hsp = physics_bounce("hsp", false);
						break;
					case obj_slashhitbox:
						if (!check_collision_spam(_col.id)) {
							array_push(collided, _col.id);
							//trace(_col.id)
							if (phys_hp != -1) {
								phys_hp -= 15;
								//trace("hit for 15");
								if (phys_hp < 0)
									phys_hp = 0;
							}
							fmod_event_one_shot_3d(bumpsnd, x, y);
							hsp = 20 * _col.executer.xscale;
							vsp = choose(0, 0, -9, -11);
						}
						break;
					case obj_pistolbullet:
						if (_col.sprite_index == spr_peppinobulletGIANT)
							hsp = -(30 * _col.image_xscale);
						else {
							if (object_index == obj_redbarrel) {
								if (phys_hp != -1) {
									phys_hp -= 7;
									if (phys_hp < 0)
										phys_hp = 0;
								}
							}
							hsp = -(15 * _col.image_xscale);
						}
						if (mass < 1)
							vsp = choose(9, 11);
						hsp = physics_bounce("hsp", false);
						if (((mass > 1 || phys_hp == -1) && collide_enemy && _col.sprite_index == spr_peppinobulletGIANT) || (_col.sprite_index != spr_peppinobulletGIANT && collide_enemy))
							instance_destroy(_col);
						break;
					case obj_playerbombexplosion:
					case obj_playerexplosion:
					case obj_bombexplosion:
					case obj_canonexplosion:
						if (!check_collision_spam(_col.id)) {
							array_push(collided, _col.id);
							if (phys_hp != -1) {
									phys_hp -= 10;
								if (phys_hp < 0)
									phys_hp = 0;
							}
							vsp = choose(15, 11);
							var _xx = sign(_col.x - x);
							if _xx == 0
								_xx = choose(-1,1);
							hsp = -(choose(20, 15) * _xx);
							vsp = physics_bounce("vsp");
							hsp = physics_bounce("hsp", false);
						}
						break;
					case obj_canongoblinbomb:
					case obj_playerbomb:
					case obj_bazooka:
						if (collide_enemy) {
							if (_col.object_index == obj_canongoblinbomb)
								instance_create(x, y, obj_canonexplosion);
							if (_col.object_index == obj_bazooka) {
								if (phys_hp != -1) {
									phys_hp -= 20;
									if (phys_hp < 0)
										phys_hp = 0;
								}
								vsp = 9;
								var _xx = sign(_col.x - x);
								if (_xx == 0)
									_xx = choose(-1,1);
								hsp = -(choose(20, 15) * _xx);
								vsp = physics_bounce("vsp");
								hsp = physics_bounce("hsp", false);
							}
							instance_destroy(_col);
						}
						break;
					default:
						if (phys_hp != -1) {
							phys_hp -= 10;
							if (phys_hp < 0)
								phys_hp = 0;
						}
						if (_col.object_index == obj_forkhitbox) {
							if (variable_instance_exists(_col, "ID")) {
								if instance_exists(_col.ID) {
									hsp = -(choose(15, 8) * _col.ID.image_xscale);
								}
								else
									hsp = choose(-15, -8, 8, 15);
							}
							else
								hsp = choose(-15, -8, 8, 15);
						}
						else
							hsp = choose(-15, -8, 8, 15);
						vsp = choose(0, 0, 9, 11);
						vsp = physics_bounce("vsp");
						hsp = physics_bounce("hsp", false);
						break;
				} 
			}
		}
	}
}

function physics_gimmicks() {
	if (!collide_gimmicks)
		return;
	var _mushroom = instance_place(x,y,obj_mushroom)
	if (_mushroom != noone) {
		if (!check_collision_spam(_mushroom.id)) {
			with (_mushroom) {
				array_push(other.collided, id);
				if (sprite_index != spr_bigmushroom_bounce || image_index > 5)
				{
					fmod_event_one_shot_3d("event:/sfx/misc/mushroombounce", x, y);
				}
				sprite_index = spr_bigmushroom_bounce;
				image_index = 0;
			}
			tossed = false;
			vsp = -25;
		}
	}
	var _spring = instance_place(x,y,obj_superspring)
	if (_spring != noone) {
		if (!check_collision_spam(_spring.id)) {
			with (_spring) {
				array_push(other.collided, id);
				image_index = 0;
				if (sprite_index != activatespr)
				{
					if (image_yscale == 1)
						fmod_event_one_shot_3d("event:/sfx/misc/superspring", x, y);
					else
						fmod_event_one_shot_3d("event:/sfx/misc/bottlepop", x, y);
				}
				sprite_index = activatespr;
			}
			tossed = false;
			hsp = random_range(-4,4);
			vsp = -32 * _spring.image_yscale;
		}
	}
	var _goblin = instance_place(x,y,obj_pinballlauncher)
	if (_goblin != noone) {
		if (!check_collision_spam(_goblin.id)) {
			with (_goblin) {
				array_push(other.collided, id);
				fmod_event_one_shot_3d("event:/sfx/misc/pepbotkick", x, y);
				image_index = 0;
				sprite_index = spr_goblinbot_kick;
			}
			hsp = 12 * _goblin.image_xscale;
		}
	}
	var _dashpad = instance_place(x,y,obj_dashpad)
	if (_dashpad != noone) {
		if (!check_collision_spam(_dashpad.id)) {
			array_push(collided, _dashpad.id);
			fmod_event_one_shot_3d("event:/sfx/misc/dashpad", x, y);
			hsp = 18 * _dashpad.image_xscale;
		}
	}
	var _side = instance_place(x,y,obj_sidesuperspring)
	if (_side != noone) {
		if (!check_collision_spam(_side.id)) {
			array_push(collided, _side.id);
			if (hsp != 0)
				hsp *= -1;
		}
	}
	if (place_meeting(x,y,obj_ventilator)) {
		if (vsp > -5)
			vsp = Approach(vsp, -5, 5);
	}
}

function physics_bounce(_vector, _effect = true) {
	if (_vector == undefined)
		return 0;
	var _value = variable_instance_get(self, _vector);
	if (_value == 0 || (_value <= 1 && _value >= -1))
		return 0;
	var _raw = abs(_value);
	//trace(concat("impact ",id," by ", floor(_raw)));
	if (_vector == "v_momentum" || _vector == "vsp") {
		bounce_entropy = 5 * mass * ((bounciness - 1) / (grav - 1));
		//trace(concat("acknowledged ",id," for ", floor(_raw)));
		//trace(concat("health ", phys_hp," fragility ", fragility));
		if (phys_hp > 0 && _raw >= fragility) {
			//trace(concat("hurted ",id," for ", floor(_raw)));
			phys_hp -= floor(_raw);
			if (phys_hp < 0)
				phys_hp = 0;
		}
		if (bounce_entropy < (mass * grav) + grav)
			bounce_entropy = ((mass * grav) + grav) * 1.1;
		if ((abs(_value) > bounciness && quickbounce) || (abs(_value) > 6 && !quickbounce)) {
			if (abs(_value) < (mass * grav) + grav)
				return 0;
			var _offset = 0;
			if phys_solid
				_offset = (sprite_width / 2);
			if (_effect) {
				if sign(_value) == 1 
					instance_create(x + _offset, bbox_bottom, obj_bumpeffect)  
				else
					instance_create(x + _offset, bbox_top, obj_bumpeffect)  
			}
			fmod_event_one_shot_3d(bumpsnd, x, y);
			bounced_top = true;
			return (_value + (bounce_entropy * sign(_value) * -1)) * (bounciness) * -1;
		} else {
			return 0;
			grounded = true;
		}
	}
	if (_vector == "h_momentum" || _vector == "hsp") {
		bounce_entropy = mass * bounciness;
		//trace(concat("acknowledged ",id," for ", floor(_raw)));
		//trace(concat("health ", phys_hp," fragility ", fragility));
		if (phys_hp > 0 && _raw >= fragility) {
			//trace(concat("hurted ",id," for ", floor(_raw)))
			phys_hp -= floor(_raw);
			if (phys_hp < 0)
				phys_hp = 0;
		}
		var _offset = 0;
		if phys_solid
			_offset = (sprite_height / 2);
		if (_effect) {
			if (sign(_value) == 1)
				instance_create(bbox_left, y + _offset, obj_bumpeffect);
			else
				instance_create(bbox_right, y + _offset, obj_bumpeffect);
		}
		fmod_event_one_shot_3d(bumpsnd, x, y);
		bounced_side = true;
		return (_value + (bounce_entropy * sign(_value) * -1)) * (bounciness) * -1;
	}
}

function inject_physics(_obj, _hmomentum, _vmomentum) {
	if (_obj == undefined || _obj == noone)
		return;
		
	var _hd = sign(_hmomentum)
	var _vd = sign(_vmomentum)
	
	//trace(concat("found for inject ", object_get_name(_obj.object_index)));
		
	switch (_obj.object_index) {
		case obj_solid:
			if (variable_instance_exists(_obj, "has_physics")) {
				if _obj.has_physics && _obj.phys_parent != id && phys_solid {
					//trace(concat("Injected: ", object_get_name(_obj.object_index)));
					_obj.h_momentum = _hmomentum;
					_obj.v_momentum = _vmomentum;
					_obj.hsp = -physics_bounce("h_momentum");
					_obj.vsp = -physics_bounce("v_momentum");
				}
			}
			break;
		default:
			//trace(concat("Detected for Inject: ", object_get_parent(_obj), " l ", object_get_name(_obj.object_index)));
			if (object_get_parent(_obj.object_index) == obj_physicsprop || _obj.object_index == obj_physicsprop) {
				if !(_obj.phys_solid) {
					//trace(concat("Injected: ", object_get_name(_obj.object_index)));
					_obj.h_momentum = _hmomentum;
					_obj.v_momentum = _vmomentum;
					_obj.hsp = -physics_bounce("h_momentum");
					_obj.vsp = -physics_bounce("v_momentum");
				}
			}
			break;
	}
}

function choose_speed() {
	var _H = 0;
	var _V = 0;
	
	var _HH = max(abs(hsp),abs(h_momentum));
	var _HO = sign(sign(hsp) + sign(h_momentum));
	
	if (_HO == 0 && abs(hsp) != 0)
		_HO = sign(hsp);
	
	if (_HH != 0) {
		_H = _HH * _HO;
	}
	
	var _VV = max(abs(vsp),abs(v_momentum));
	var _VO = sign(sign(vsp) + sign(v_momentum));
	
	if (_VO == 0 && abs(vsp) != 0)
		_VO = sign(vsp);
	
	if (_VV > 1) {
		_V = _VV * _VO;
	}
	
	return [_H, _V];
}

function check_collision_spam(_col) {
	if (array_length(collided) > 0) {
		for (var i = 0; i < array_length(collided); i++) {
			if (!instance_exists(collided[i])) {
				array_delete(collided,i,1)
				continue;
			}
			if (collided[i] == _col) {
				if place_meeting(x,y,collided[i])
					return true;
			}
		}
	}
	return false;
}