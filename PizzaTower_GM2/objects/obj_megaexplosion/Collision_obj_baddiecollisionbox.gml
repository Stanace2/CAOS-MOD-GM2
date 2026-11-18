if (!collide)
	return;
with (other) {
	if (instance_exists(baddieID) && baddieID.destroyable)
	{
		instance_destroy(baddieID);
		instance_destroy();
	}
}