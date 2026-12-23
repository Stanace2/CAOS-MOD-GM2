function scr_wmp_Sjump() //gml_Script_scr_wmp_Sjump  
{  
	if (sprite_index == spr_superspringplayer) {
		if (brick) { 
            with (instance_create(x, y, obj_mango_companion))  
                wait = 1  
            brick = 0  
		} else {
			with (obj_mango_companion) {
				substate = states.Sjump;
			}
		}
		hsp = 0;
		vsp = sjumpvsp;
	    sjumpvsp -= 0.1
		if (scr_solid(x, y - 1) && !place_meeting(x, y - 1, obj_destructibles))
		{
			pizzapepper = 0;
			a = 0;
			sprite_index = spr_wetham_springcrash;
			with (obj_camera)
			{
				shake_mag = 10;
				shake_mag_acc = 30 / room_speed;
			}
			with (obj_baddie)
			{
				if (shakestun && point_in_camera(x, y, view_camera[0]) && grounded && vsp > 0)
				{
					image_index = 0;
					if (grounded)
					{
						vsp = -7;
					}
				}
			}
			fmod_event_one_shot_3d("event:/sfx/pep/groundpound", x, y);
			image_index = 0;
			state = states.Sjumpland;
			machhitAnim = false;
		}
		scr_collide_player();
		return;
	}
    if (!mangocall)  
    {  
        move = key_left + key_right  
        vsp = tornadospeed  
        if (tornadospeed > -30)  
            tornadospeed -= 0.25  
        if scr_meeting(x, (y - 1), obj_solid)  
            hsp = Approach(hsp, (3 * move), 0.25)  
        else  
            hsp = Approach(hsp, (8 * move), 2)  
    }  
    else  
    {  
        hsp = Approach(hsp, 0, 0.1)  
        vsp = Approach(vsp, 0, 3)  
    }  
    if (sprite_index != spr_m_call)  
    {  
        if scr_meeting(x, (y - 25), obj_solid)  
        {  
            sprite_index = spr_m_lastbreath_ceiling  
            vsp = -16  
            tornadospeed = vsp  
        }  
        else  
            sprite_index = spr_m_lastbreath  
    }  
    else if (floor(image_index) == (image_number - 1))  
        image_index = image_number - 1  
    if place_meeting(x, y, obj_baddie)  
    {  
        with (obj_baddie)  
        {  
            if place_meeting(x, y, obj_player)  
            {  
                if ((!invincible) && instantkillable)  
                    instance_destroy()  
            }  
        }  
    }  
    if ((key_slap2) && (!mangocall))  
    {  
		input_buffer_chaos = 0;
        mangocall = 1  
        image_index = 0  
        sprite_index = spr_m_call  
        instance_create(x, y, obj_wm_note)  
        with (obj_wethamtornado)  
        {  
            if (state == states.Sjump)  
            {  
                sprite_index = spr_tornado_lastbreath_end  
                image_index = 0  
                state = wrstates.wait 
            }  
        }  
        fmod_event_one_shot_3d("event:/chaos-sfx/wm/mango/call", x, y)  
        fmod_event_one_shot_3d("event:/sfx/pep/superjumpcancel", x, y)  
        if instance_exists(obj_wetham_R)  
        {  
            with (obj_wetham_R)  
            {  
                if (!(point_in_camera(x, (y - 30), view_camera[0])))  
                {  
                    y = other.y + 600  
                    while point_in_camera(x, (y - 30), view_camera[0])  
                        y++  
                }  
                image_index = 0  
                sprite_index = spr_w_megaslash  
            }  
        }  
        else  
        {  
            with (instance_create(x, (y + 600), obj_wetham_R))  
            {  
                notfade = 1  
                while point_in_camera(x, (y - 30), view_camera[0])  
                    y++  
                image_index = 0  
                sprite_index = spr_w_megaslash  
            }  
        }  
    }  
    scr_collide_player()  
}