ww = 25;            //Width of the "ring" effect
radius = 0;         //Size check variable
r_max = 120;        //Maximum radius of the effect
spd = 1;            //Expansion speed
d = 360/15;         //Ring "segments" to be drawn

//get the texture components from the surface
if instance_exists(obj_Effects_Surface)
{
tex = surface_get_texture(obj_Effects_Surface.surf);
srf_w = surface_get_width(obj_Effects_Surface.surf);
srf_h = surface_get_height(obj_Effects_Surface.surf);
tex_w = texture_get_width(tex);
tex_h = texture_get_height(tex);
}
else instance_destroy();

