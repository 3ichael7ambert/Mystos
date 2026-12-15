if surface_exists(surf)
{
draw_surface(surf, 0, 0);
if instance_exists(obj_Decal)
    {
    surface_set_target(surf);
    with (obj_Decal)
        {
        if speed < 0.1
            {
            if dist > 0 draw_sprite_ext(sprite_index, image_index, x - dist, y + dist, image_xscale, image_yscale, image_angle, c_black, 0.3);
            draw_sprite_ext(sprite_index, image_index, x - dist, y + dist, image_xscale, image_yscale, image_angle, image_blend, 1);
            instance_destroy();
            }
        }
    surface_reset_target();
    }
}
else
{
surf = surface_create(__view_get( e__VW.WView, 0 ), __view_get( e__VW.HView, 0 ));
surface_set_target(surf);
draw_clear_alpha(c_black, 0);
surface_reset_target();
}
        

