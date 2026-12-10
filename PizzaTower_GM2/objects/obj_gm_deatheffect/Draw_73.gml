if (!surface_exists(surface))
{
	surface = surface_create(SCREEN_WIDTH, SCREEN_HEIGHT);
}
surface_set_target(surface);
draw_clear_alpha(c_red, 0);
draw_set_color(c_red);
draw_set_alpha(0.75);
draw_rectangle(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT, false);
surface_reset_target();
draw_surface(surface, camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]));
