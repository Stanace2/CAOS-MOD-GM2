depth = -4;
content = noone;
prop_ID = noone;
refresh = 20;
refresh_cap = 50;
spluched = false;
sndstate = 0;
spluchsnd = fmod_event_create_instance("event:/chaos-sfx/gimmicks/chute/spluch");
fmod_event_instance_set_parameter(spluchsnd, "state", sndstate, 1);