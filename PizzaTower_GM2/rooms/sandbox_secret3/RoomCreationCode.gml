with (obj_player1) {
	with (instance_create(0,0,obj_spotlight)) {
		objectID = other.id;
		radius = 300;
	}
}