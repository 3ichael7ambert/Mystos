// initialize temporary values.
var uScale, uIntensity, texScreen, texBase;

// create surfaces if not exists (i.e. context lost).
if(!surface_exists(_screenSurface))
{
    _screenSurface = surface_create(__view_get( e__VW.WView, 0 ), __view_get( e__VW.HView, 0 ));
    // bind screen surface to view[0] so we can process whole scene rendered.
    __view_set( e__VW.SurfaceID, 0, _screenSurface );
}
if(!surface_exists(_passSurface))
    _passSurface = surface_create(__view_get( e__VW.WView, 0 ), __view_get( e__VW.HView, 0 ));

// exit event if current view is not view[0].
if(view_current != 1) exit;

// obtain uniforms and textures from surfaces.
uScale = shader_get_uniform(fxBloom, "uScale");
uIntensity = shader_get_uniform(fxBloom, "uIntensity");
texScreen = surface_get_texture(_screenSurface);
texPass = surface_get_texture(_passSurface);

// bind shader.
shader_set(fxBloom);

// first pass - here we render horizontaly blured screen into first pass surface.
surface_set_target(_passSurface);
draw_clear_alpha(c_black, 0.0);
shader_set_uniform_f(uIntensity, 1.05);
shader_set_uniform_f(uScale, texture_get_texel_width(texScreen) * _size, 0.0);
draw_surface(_screenSurface, 0, 0);
surface_reset_target();

// second pass - here we render verticaly blured first pass into screen using additive blending mode.
draw_set_blend_mode_ext(bm_src_alpha, bm_one);
shader_set_uniform_f(uScale, 0.0, texture_get_texel_height(texPass) * _size);
draw_surface(_passSurface, __view_get( e__VW.XView, 1 ), __view_get( e__VW.YView, 1 ));
draw_set_blend_mode_ext(bm_src_alpha, bm_inv_src_alpha);

// reset to main shader.
shader_reset();


