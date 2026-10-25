with (obj_solid)
{
	if (object_index == obj_onewaysolid || object_index == obj_invertedplatform || object_index == obj_solid || object_index == obj_secretbigblock || object_index == obj_secretblock || object_index == obj_secretmetalblock) {
		visible = other.showcollisions;
		depth = -999;
	}
}
with (obj_slope)
{
	if (object_index == obj_slope) {
		visible = other.showcollisions;
		depth = -999;
	}
}
with (obj_grindrail)
{
	if (object_index == obj_grindrail || object_index == obj_grindrailslope || object_index == obj_grindrailslope2x2 || object_index == obj_grindrailslope3x2 || object_index == obj_grindrailslope4x4) {
		visible = other.showcollisions;
		depth = -999;
	}
}
with (obj_platform)
{
	if (object_index == obj_platform) {
		visible = other.showcollisions;
		depth = -999;
	}
}