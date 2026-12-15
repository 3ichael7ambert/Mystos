if room=room0
{

if surface_exists(surf)
{
surface_set_target(surf);
draw_clear_alpha(c_black, 0.5);
draw_set_blend_mode(bm_subtract);
with (noone)
    {
    draw_sprite_ext(sprite_index, image_index, x/2, y/2, 1, 1, image_angle, c_white, 1);
    }
with (noone)
    {
    draw_sprite_ext(sprite_index, image_index, x/2, y/2, 1, 1, image_angle, c_white, 1);
    }    
draw_set_blend_mode(bm_normal);
surface_reset_target();
draw_surface_ext(surf, 0, 0, 2, 2, 0, c_white, 1);
}
else
{
surf = surface_create(room_width/2, room_height/2);
}
   }     

