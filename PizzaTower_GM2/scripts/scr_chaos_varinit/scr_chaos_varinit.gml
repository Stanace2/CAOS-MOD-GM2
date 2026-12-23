function scr_chaos_varinit() {
	#macro PLAYER_STUNNED (state == states.antigrav || state == states.fireass || state == states.backbreaker || state == states.hurt || state == states.slipbanan || state == states.freefallland || state == states.crouchjump || state == states.bump || state == states.parry || state == states.machslide)
	#macro PLAYER_LOCK (state == states.tube || state == states.backtohub || state == states.transitioncutscene || state == states.door || state == states.secretportal || state == states.actor || state == states.comingoutdoor || state == states.animation)
	#macro PLAYER_LIGHT_UN ((state == states.jump && sprite_index == spr_playerN_noisebombspinjump) || (ghostdash && sprite_index != spr_ghostidle) || state == states.machcancel || state == states.slipbanan || state == states.rideweenie || state == states.trickjump || state == states.ratmountbounce || state == states.noisecrusher || (state == states.pogo && pogochargeactive == true))
	#macro PLAYER_HEAVY_UN (obj_player1.ghostdash == true && obj_player1.ghostpepper >= 3)
	#macro PLAYER_NORMAL (state == states.normal || state == states.jump || state == states.crouch || state == states.crouchjump)
	#macro PLAYER_LIGHT_VCU ((state == states.jump || state == states.machcancel || state == states.unknown300 || state == states.ratmountjump || state == states.unknown301 || state == states.mach3 || state == states.machcancel || state == states.mach2 || state == states.antigrav || state == states.pogo || (state == states.bombpepup && bombup_dir == -1) || state == states.punch || state == states.climbwall || state == states.fireass || state == states.Sjump || state == states.unknown302 || state == states.cheeseballclimbwall || state == states.mach3 || state == states.machcancel || (state == states.punch && (sprite_index == spr_breakdanceuppercut || sprite_index == spr_breakdanceuppercutend))) || PLAYER_LIGHT_UN) && vsp <= 0.5
	#macro PLAYER_LIGHT_VU (((state == states.climbwall || (state == states.punch && (sprite_index == spr_breakdanceuppercut || sprite_index == spr_breakdanceuppercutend))) || PLAYER_LIGHT_UN) && (vsp <= 0.5))
	#macro PLAYER_LIGHT_VCD ((state == states.knightpep || (characterID == characters.wm && state == states.freefall) || sprite_index == spr_lonegustavo_groundpoundstart || state == states.ratmountbounce || state == states.machcancel || sprite_index == spr_lonegustavo_groundpound || state == states.jetpackjump || state == states.firemouth || state == states.slipbanan || state == states.superslam || state == states.hookshot || (state == states.bombpepup && bombup_dir == 1)) || PLAYER_LIGHT_UN) && vsp > 0
	#macro PLAYER_LIGHT_VD ((state == states.freefall || state == states.superslam || state == states.freefallland || state == states.ratmountgroundpound || (state == states.slipbanan && vsp >= 10)) || (state == states.ratmountbounce || (characterID == characters.wm && (state == states.climbwall || state == states.freefall)) || sprite_index == spr_lonegustavo_groundpoundstart || sprite_index == spr_lonegustavo_groundpound) || PLAYER_LIGHT_UN) && vsp > 0
	#macro PLAYER_LIGHT_HC (PLAYER_LIGHT_UN)
	#macro PLAYER_LIGHT_H ((state == states.hurt && thrown == true) || ((characterID == characters.wm && (state == states.dynamite || sprite_index == spr_dive || state == states.climbwall || sprite_index == spr_mach || sprite_index == spr_walljumpstart || sprite_index == spr_wm_roll)) || state == states.trashroll || state == states.unknown301 || state == states.boxxedpepspin || ratmount_movespeed >= 12 || state == states.ratmountpunch || state == states.ratmounttumble || state == states.punch || state == states.handstandjump || state == states.ratmountattack || state == states.lungeattack || state == states.cheeseball || state == states.bombpepside || state == states.rocket || state == states.shotgundash || state == states.faceplant || state == states.slipnslide || state == states.tacklecharge || sprite_index == spr_barrelroll || sprite_index == spr_barrelslipnslide || state == states.chainsawbump || state == states.mach3 || state == states.machcancel || state == states.knightpep || (state == states.boxxedpepjump && boxxeddash) || (state == states.boxxedpep && boxxeddash) || state == states.machroll || state == states.knightpepslopes || state == states.knightpepattack || state == states.tumble || state == states.machcancel || state == states.hookshot || state == states.shoulderbash) || PLAYER_LIGHT_UN)
	#macro PLAYER_HEAVY_VCU (PLAYER_HEAVY_UN)
	#macro PLAYER_HEAVY_VU (PLAYER_HEAVY_UN)
	#macro PLAYER_HEAVY_VCD (state == states.freefall || state == states.superslam || state == states.freefallland || state == states.slipbanan || (state == states.ratmountbounce && vsp > 0) || PLAYER_HEAVY_UN) && vsp > 0
	#macro PLAYER_HEAVY_VD (state == states.ratmountbounce || (characterID == characters.dos && state == states.freefall && freefallsmash >= 10) || PLAYER_HEAVY_UN) && vsp > 0
	#macro PLAYER_HEAVY_HC (PLAYER_HEAVY_UN)
	#macro PLAYER_HEAVY_H (obj_player1.state == states.mach3 || obj_player1.state == states.mach3 || (obj_player1.ghostdash == true && obj_player1.ghostpepper >= 3) || obj_player1.ratmount_movespeed >= 12 || obj_player1.state == states.rocket || obj_player1.state == states.knightpepslopes || obj_player1.state == states.shoulderbash || PLAYER_HEAVY_UN)
	#macro PLAYER_FIRE (global.noisejetpack || (noisepizzapepper && sprite_index == spr_playerN_noisebombspinjump) || state == states.firemouth || state == states.jetpackjump)
	
	// Onewaywalls
	global.oneway = 1
	global.onewayvertical = 1
	// Mort friendship
	global.friendShip = 0 // Used in obj_mort_Collision_obj_player
	// Goth palette
	global.gothkills = 0  
	global.gothunlocked = 0  
	// Debug options, used in drawGUI | obj_player, set on EndStep | obj_player
	global.godmode = 0
	force_hurt = 0
	displaykeys = 0  
	displaydata = 0
	debugmarkers = [0,0,0,0]
	input_buffer_chaos = 0
	// Universal
	// 0 Donisha 1 WM 2 Stefano 3 Cezar 4 Cleo 5 Acexby 10 fakeDonisha
	// 6 Wunderly 7 Wendy 8 Dahlia
	// For playable pep and noise 11 Pep 12 Noise
	characterID = characters.dos
	grabbing_phys = false;
	phys_ID = -1;
	
	// ==========Donisha's variables==========
	simple = false;
	snaphold = 0  
	wallclimbbuffer = 0
	fightmode = 0  
	snapjumps = 0  
	drillexitspd = 0  
	mach5 = 0  
	machengineprev = -1  
	mach5buffer = 0
	//canrollsnd = 0
	poundbuffer = 0
	quickroll = 0
	// Italian manners
	dos = 1 // Going to be replaced for a more global option
	
	// ==========W&M's variables==========
	global.wdodge_color1 = [109, 255, 243]
	global.wdodge_color2 = [47, 52, 255]
	// Pep gustavo switch Probably be obsolete later on
	global.wetham = 0
	// Mango's
	ballspeed = 14
	allowjawsfly = 1 // jawsHover
	jawsbuffer = 0
	jawsup = 0
	hoverspin = 5
	mkickbuffer = 0
	wallstick = 0 // Obsolete, but referenced
	callstored = 0
	brickcallbuffer = 0
	mangocall = 0
	bombdivesmash = 0
	jawsfriction = 0
	ballvertical = 0
	lonemango = false;
	// Wetham's
	slash_inst = noone;
	ninjablock = 1 // variable used for old wetham divel, not really used in current dev build
	tornadospeed = -16 // Used for movement for the superjump
	slashstored = 1
	wrollbuffer = 0
	wcrouchbuffer = 0
	wallclingbuffer = 0
	wallclingpulse = 0
	wmlongjumpbuffer = 0
	katanatype = 0
	katanatypebuffer = katanatype
	katanawallexit = 0
	kpulsebuffer = 0
	allowkpulse = 1 // Katanapulse
	fakehsp = 0 // Katanapulse
	katanaxscale = 0 // Katanapulse
	wsndroll = 0
	clingboost = 0
	clingexitspeed = 0
	wethamcombo = [0, 0, 0, 0, 0]
	katanawalloutbuffer = 0
	kickiw = 0 // Dodge kick afterimages
	iwalpha = 0 // Dodge afterimages
	// Italian manners variable, obsolete
	wm = 1
	// From vainilla is brick
	brickskinbuffer = 1 // Used for the skinswitcher for these guys

	// ==========Stefano's variables==========
	jumpindex = 0;
	land_buffer = 0;
	
	// ==========Caos challenge==========
	// Boolean for caos challenge
	global.caoschase = 0  
	// Color shifting
	global.chaoscolors = [make_colour_rgb(255, 160, 64), make_colour_rgb(248, 255, 21), make_colour_rgb(21, 255, 81), make_colour_rgb(234, 21, 255)]  
	global.khaoshex = c_white
	global.khaosr = 1  
	global.khaosg = 1  
	global.khaosb = 1  
	global.khaosactives = [0, 0, 0, 0]  
	// Customization
	global.manners = 0
	global.kpanic = 0  
	global.kbells = 1  
	global.kpowerups = 1  
	global.ikframes = 1  
	global.kpm = 1  
	global.ktoppins = 1  
	global.k3lap = 0  
	global.ktoppingoal = 0  
	global.iexception = 0 
	// When caos challenge should be deactivated for a especific level
	// Used in obj_startgate_Collision_obj_player
	global.chaosexception = 0
	// For powerups colorshifting
	chaoskolors = [[204, 20, 42, 81], [[0.9607843137254902, 0.12941176470588237, 1], [1, 0.5333333333333333, 0], [1, 0.9803921568627451, 0.34901960784313724], [0.6078431372549019, 1, 0]]]
	kolorhexr = 0  
	kolorhexg = 0  
	kolorhexb = 0  
	currentkolors = []  
	currentkolorindex = 0  
	kolorindex = -1  
	kolortimer = 0  
	chaoscolor = 0  
	kickcc = 0  
	// Iframes management
	ikcurrent = 0  
	ikalpha = 0  
	// Power ups
	ratpoison = 0  
	infijump = 0  
	flamedash = 0  
	flamedashbuffer = 0  
	flamedashkick = 22  
	flameheat = 0  
	flamejumped = 0  
	killbuffer = 0
	dragonsnap = 0  
	dragonbuffer = 0
	
	// ==========FMOD==========
	//// Donisha
	// Mach engine feedback
	machenginesnd = fmod_event_create_instance("event:/chaos-sfx/donisha/machEngine")
	fmod_event_instance_set_parameter(machenginesnd, "state", 0, 1)
	// Mach5 run soundeffect
	mach5snd = fmod_event_create_instance("event:/chaos-sfx/donisha/mach5sup")
	// Rolljump
	rolljumpsnd = fmod_event_create_instance("event:/chaos-sfx/donisha/rolljump")
	// General quick spins
	dosspinsnd = fmod_event_create_instance("event:/chaos-sfx/donisha/machsplitspin")
	
	//// Wetham and Mango
	// WM superjump spin soundeffect
	mangospinsnd = fmod_event_create_instance("event:/chaos-sfx/wm/mango/mspin")
	// WM superjump ceiling soundeffect
	mangospinceilingsnd = fmod_event_create_instance("event:/chaos-sfx/wm/mango/mspinceiling")
	// Wetham kicking Mango soundeffect
	snd_wethamkick = fmod_event_create_instance("event:/chaos-sfx/wm/wmbrickkick")
	fmod_event_instance_set_parameter(snd_wethamkick, "state", 0, 1)
	wethamkick = 0
	// Doublejump spin soundeffect
	wmcopter = fmod_event_create_instance("event:/chaos-sfx/wm/wmcopter")
	fmod_event_instance_set_parameter(wmcopter, "speed", 0, 1)
	// Galloping
	ratmountgallopsnd = fmod_event_create_instance("event:/sfx/ratmount/gallop")
	// Groundpound
	wm_groundpoundsnd = fmod_event_create_instance("event:/chaos-sfx/wm/wmdivebomb");
	// Wetham wallsliding
	snd_wethamslide = fmod_event_create_instance("event:/chaos-sfx/wm/wetham/wallcling")
	fmod_event_instance_set_parameter(snd_wethamslide, "state", 0, 1)
	// SkateRolling
	m_rollingsound = fmod_event_create_instance("event:/chaos-sfx/wm/mango/mskateroll");
	can_sktsnd = false;
}