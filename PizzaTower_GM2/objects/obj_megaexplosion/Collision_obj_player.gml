if (!collide)
	return;
with (other) {
	if !(PLAYER_LOCK) {
		scr_hurtplayer(self);
	}
}