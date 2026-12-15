var draw = false;

if instance_exists(obj_Effects_Surface)
{
if surface_exists(obj_Effects_Surface.surf)
    {
    tex = surface_get_texture(obj_Effects_Surface.surf);
    srf_w = surface_get_width(obj_Effects_Surface.surf);
    srf_h = surface_get_height(obj_Effects_Surface.surf);
    tex_w = texture_get_width(tex);
    tex_h = texture_get_height(tex);
    draw = true;
    }
}
else instance_destroy();

if draw
{
if radius < r_max radius += spd else instance_destroy();

var o, c, xx, yy, a, sx, sy;

o = (-radius + r_max) / 5;      //Distortion offset
c = 0;                          //Multiplier for ring segments
a = 1 / (r_max / spd);          //Alpha modifier
sx = tex_w / srf_w;             //Texture x coord
sy = tex_h / srf_h;             //texture y coord

//Draw the inner part of the ring
draw_primitive_begin_texture(pr_trianglestrip, tex);
repeat(16)
    {
    xx = x + lengthdir_x(radius, c * d);
    yy = y + lengthdir_y(radius, c * d);
    draw_vertex_texture_color(xx, yy, sx * (xx + lengthdir_x(o, c * d)), sy * (yy + lengthdir_y(o, c * d)), c_white, image_alpha);
    xx = x + lengthdir_x(radius - ww, c * d);
    yy = y + lengthdir_y(radius - ww, c * d);
    draw_vertex_texture_color(xx, yy, sx * xx, sy * yy, c_white, 0);
    c += 1;
    }
draw_primitive_end();
c = 0
//Draw the outer part of the ring
draw_primitive_begin_texture(pr_trianglestrip, tex);
repeat(16)
    {
    xx = x + lengthdir_x(radius + ww, c * d);
    yy = y + lengthdir_y(radius + ww, c * d);
    draw_vertex_texture_color(xx, yy, sx * xx, sy * yy, c_white, 0);
    xx = x + lengthdir_x(radius, c * d);
    yy = y + lengthdir_y(radius, c * d);
    draw_vertex_texture_color(xx, yy, sx * (xx + lengthdir_x(o, c * d)), sy * (yy + lengthdir_y(o, c * d)), c_white, image_alpha);
    c += 1;
    }
draw_primitive_end();
image_alpha -= a;

}



