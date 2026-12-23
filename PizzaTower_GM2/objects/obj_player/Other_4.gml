// Lastbreath shenanigans
if (lonemango && state != states.Sjump) {
	lonemango = false;
	visible = true;
}
// If mango is superjumping and calling wetham, while trasitioning rooms, prevents softlock
if (sprite_index == spr_m_call)
{
    move = key_left + key_right
    mangocall = 0
    brick = 1
    flash = 1
    if (move != 0)
        xscale = move
    input_buffer_jump = 0
    movespeed = 16
    hsp = movespeed * xscale
    sprite_index = spr_mach3jump
    image_index = 0
    jumpAnim = 1
    state = states.mach3
    vsp = 0
    jumpstop = 0
}
// When mango falls into a vertival hallway, betters the player movement by forcing a bomb dive when starting the next room
if (sprite_index == spr_wm_balltochomp)  
{  
    state = states.freefall
    //scr_wm_dobombdive(true)  
}
global.oneway = 1;
global.onewayvertical = 1;
grabbing_phys = false;
if (room == timesuproom)
{
	scale_xs = 1;
	scale_ys = 1;
	xscale = 1;
	visible = true;
}
savedhallwaydirection = hallwaydirection;
savedhallway = hallway;
savedvhallwaydirection = vhallwaydirection;
savedverticalhallway = verticalhallway;
if (room != boss_noise)
{
	global.resetdoise = false;
	resetdoisecount = 0;
}
if (global.swapmode)
{
	instance_create_unique(x, y, obj_swapmodefollow);
}
with (obj_secretportal)
{
	if (secret)
	{
		if (room != tower_soundtestlevel && !instance_exists(obj_ghostcollectibles))
		{
			if (!instance_exists(obj_randomsecret))
			{
				global.secretfound++;
				var val = global.secretfound;
				if (val >= 3)
				{
					val = 3;
				}
				if (val == 1)
				{
					txt = lang_get_value("secret_text1");
				}
				else
				{
					txt = lang_get_value("secret_text2");
				}
				var txt = embed_value_string(txt, [val]);
				create_transformation_tip(txt);
			}
			instance_create(0, 0, obj_ghostcollectibles);
			trace(instance_number(obj_ghostcollectibles));
		}
	}
}
if (!is_bossroom())
{
	hitstunned = 0;
}
if (global.levelreset)
{
	scr_playerreset();
	global.levelreset = false;
	instance_destroy(obj_comboend);
	instance_destroy(obj_combotitle);
	global.combodropped = false;
}
if (room == tower_finalhallway && targetDoor == "C" && state == states.comingoutdoor)
{
	state = states.normal;
}

if (global.levelcomplete)
{
	global.levelcomplete = false;
	global.leveltorestart = noone;
	global.leveltosave = noone;
	global.startgate = false;
}
if (state == states.comingoutdoor && global.coop == true && !place_meeting(x, y, obj_exitgate))
{
	if (object_index == obj_player1 && obj_player1.spotlight == false)
	{
		visible = false;
	}
	if (object_index == obj_player2 && obj_player1.spotlight == true)
	{
		visible = false;
	}
}
if (global.coop == true)
{
	scr_changetoppings();
	if (!instance_exists(obj_cooppointer))
	{
		instance_create(x, y, obj_cooppointer);
	}
	if (!instance_exists(obj_coopflag))
	{
		instance_create(x, y, obj_coopflag);
	}
}
if (state == states.grab)
{
	state = states.normal;
}
if (place_meeting(x, y, obj_boxofpizza) || place_meeting(x, y - 1, obj_boxofpizza))
{
	box = true;
	hallway = false;
	state = states.crouch;
}

// NEW ADDITION
if ( variable_global_exists( "elevator_transition" ) && global.elevator_transition )
{
	global.elevator_transition = false;
	state = states.normal;
	sprite_index = spr_idle;
	image_index = 0;
	image_speed = 1;
	hsp = 0;
	vsp = 0;
}

if ( object_index != obj_player2 || global.coop == true )
{
	if ( targetDoor == "A" && instance_exists( obj_doorA ) )
	{
		if  ( hallway == true || place_meeting(x,y,obj_hallway) ) 
		{
			x = obj_doorA.x + ( hallwaydirection * 100 );
		}
		else if ( box == true )
		{
			x = obj_doorA.x + 32;
		}
		else
		{
			x = obj_doorA.x + 16;
		}
		y = obj_doorA.y - 14;
	}
	if (targetDoor == "B" && instance_exists(obj_doorB))
	{
		if (hallway == true)
		{
			x = obj_doorB.x + (hallwaydirection * 100);
		}
		else if (box == true)
		{
			x = obj_doorB.x + 32;
		}
		else
		{
			x = obj_doorB.x + 16;
		}
		y = obj_doorB.y - 14;
	}
	if (targetDoor == "C" && instance_exists(obj_doorC))
	{
		if (hallway == true)
		{
			x = obj_doorC.x + (hallwaydirection * 100);
		}
		else if (box == true)
		{
			x = obj_doorC.x + 32;
		}
		else
		{
			x = obj_doorC.x + 16;
		}
		y = obj_doorC.y - 14;
	}
	if (targetDoor == "D" && instance_exists(obj_doorD))
	{
		if (hallway == true)
		{
			x = obj_doorD.x + (hallwaydirection * 100);
		}
		else if (box == true)
		{
			x = obj_doorD.x + 32;
		}
		else
		{
			x = obj_doorD.x + 16;
		}
		y = obj_doorD.y - 14;
	}
	if (targetDoor == "E" && instance_exists(obj_doorE))
	{
		if (hallway == true)
		{
			x = obj_doorE.x + (hallwaydirection * 100);
		}
		else if (box == true)
		{
			x = obj_doorE.x + 32;
		}
		else
		{
			x = obj_doorE.x + 16;
		}
		y = obj_doorE.y - 14;
	}
	if (targetDoor == "F" && instance_exists(obj_doorF))
	{
		if (hallway == true)
		{
			x = obj_doorF.x + (hallwaydirection * 100);
		}
		else if (box == true)
		{
			x = obj_doorF.x + 32;
		}
		else
		{
			x = obj_doorF.x + 16;
		}
		y = obj_doorF.y - 14;
	}
	if (targetDoor == "G" && instance_exists(obj_doorG))
	{
		if (hallway == true)
		{
			x = obj_doorG.x + (hallwaydirection * 100);
		}
		else if (box == true)
		{
			x = obj_doorG.x + 32;
		}
		else
		{
			x = obj_doorG.x + 16;
		}
		y = obj_doorG.y - 14;
	}
	
	// NEW ADDITION
	if ( targetDoor == "ELEV" && instance_exists( obj_doorELEV ) )
	{
		if ( hallway == true )
		{
			x = obj_doorELEV.x + ( hallwaydirection * 100 );
		}
		else if ( box == true )
		{
			x = obj_doorELEV.x + 32;
		}
		else
		{
			x = obj_doorELEV.x + 16;
		}
		y = obj_doorELEV.y - 14;
	}
	
	if (place_meeting(x,y,obj_hallway) && targetDoor != "" && instance_place(x,y,obj_hallway) != noone)
		x = asset_get_index(concat("obj_door",targetDoor)).x + ( instance_place(x,y,obj_hallway).image_xscale * -1 * 100 );
}
if (verticalhallway)
{
	verticalbuffer = 2;
	var _vinst = noone;
	with (obj_verticalhallway)
	{
		event_perform(ev_step, ev_step_normal);
		if (targetDoor == other.targetDoor)
		{
			_vinst = id;
		}
	}
	if (_vinst != noone)
	{
		x = _vinst.x + (_vinst.sprite_width * vertical_x);
		var bbox_size = abs(bbox_right - bbox_left);
		x = clamp(x, _vinst.x + bbox_size, _vinst.bbox_right - bbox_size);
		trace(x, _vinst.x);
		if (vhallwaydirection > 0)
		{
			y = _vinst.bbox_bottom + 32;
		}
		else
		{
			y = _vinst.bbox_top - 78;
		}
		if (verticalstate == states.climbwall)
		{
			state = states.climbwall;
		}
		if (state == states.climbwall)
		{
			x = round(x);
			// is this meant to be a for loop?
			var i = 0;
			while (!scr_solid(x + xscale, y))
			{
				x += xscale;
				trace(x);
				i++;
				if (i > room_width)
				{
					break;
				}
			}
		}
		y += verticalhall_vsp;
		vsp = verticalhall_vsp;
	}
	y += (vhallwaydirection * 20);
	y = floor(y);
	verticalstate = states.normal;
}
if (character == "M" && place_meeting(x, y, obj_boxofpizza))
{
	while (place_meeting(x, y, obj_boxofpizza))
	{
		var _inst = instance_place(x, y, obj_boxofpizza);
		y -= _inst.image_yscale;
	}
}
if (state == states.taxi)
{
	x = obj_stopsign.x;
	y = obj_stopsign.y;
}
if (state == states.spaceshuttle)
{
	x = obj_spaceshuttlestop.x;
	y = obj_spaceshuttlestop.y;
}
hallway = false;
verticalhallway = false;
box = false;
// Retrive mango when changing rooms
if (characterID == characters.wm)  
{  
    brick = 1  
    brickskinbuffer = 1  
    scr_wm_skinswitch()  
}
if (isgustavo)
{
	brick = true;
}
if (place_meeting(x, y, obj_exitgate))
{
	global.prank_cankillenemy = true;
	with (instance_place(x, y, obj_exitgate))
	{
		other.x = x;
	}
}
if (room == rank_room)
{
	x = rankpos_x;
	y = rankpos_y;
}
x = floor(x);
y = floor(y);
roomstartx = x;
roomstarty = y;
with (obj_roomposoverride)
{
	if (targetDoor == other.targetDoor)
	{
		other.roomstartx = x;
		other.roomstarty = y;
	}
}
if (state == states.chainsaw)
{
	hitX = x;
	hitY = y;
	hitLag = 0;
}
