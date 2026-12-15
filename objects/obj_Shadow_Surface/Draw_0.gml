if surface_exists(surf)
{
draw_surface(surf, 0, 0);
}
else
{
surf = surface_create(__view_get( e__VW.WView, 0 ), __view_get( e__VW.HView, 0 ));
surface_set_target(surf);
draw_clear_alpha(c_black, 0);
draw_set_blend_mode_ext(bm_one, bm_inv_src_alpha);
var a = 1 / 16;
for (var i = 1; i < 32; i++;)
    {
    with (obj_Wall)
        {
        draw_sprite_ext(sprite_index, image_index, x - i, y + i, 1, 1, 0, c_black, a);
        }
    }
draw_set_blend_mode(bm_normal);
surface_reset_target();
}

