// initialize temporary variables.
var waterPhase, sNormalMap, sReflection, uUvNormalMap, uUvReflection, uNormalsOffset, uRefractSize, uParams, uLight, uScaleNormalMap, uScaleReflection, texNormalMap, texReflection, uvNormalMap, uvReflection;

// create overlay surface if not exists (this is safe-way creation on context lost event).
if(!surface_exists(_waterSurface))
    _waterSurface = surface_create(__view_get( e__VW.WView, 0 ), __view_get( e__VW.HView, 0 ));

// draw all water instances into overlay using water mask sprite.
surface_set_target(_waterSurface);
draw_clear_alpha(c_black, 0.0);
draw_set_blend_mode_ext(bm_src_alpha, bm_one);
with(objWater)
    draw_sprite(sprMask, 0, x - __view_get( e__VW.XView, 0 ), y - __view_get( e__VW.YView, 0 ));
draw_set_blend_mode_ext(bm_src_alpha, bm_inv_src_alpha);
surface_reset_target();

// water and light animation phase.
waterPhase = frac(current_time * 0.000015);
lightPhase = degtorad(waterPhase * 220.0 * 4.0);

// obtain textures samplers IDs (a.k.a. texture slots).
sNormalMap = shader_get_sampler_index(fxWater, "sNormalMap");
sReflection = shader_get_sampler_index(fxWater, "sReflection");

// obtain uniforms handlers.
uUvNormalMap = shader_get_uniform(fxWater, "uUvNormalMap");
uUvReflection = shader_get_uniform(fxWater, "uUvReflection");
uNormalsOffset = shader_get_uniform(fxWater, "uNormalsOffset");
uRefractSize = shader_get_uniform(fxWater, "uRefractSize");
uParams = shader_get_uniform(fxWater, "uParams");
uLight = shader_get_uniform(fxWater, "uLight");
uScaleNormalMap = shader_get_uniform(fxWater, "uScaleNormalMap");
uScaleReflection = shader_get_uniform(fxWater, "uScaleReflection");

// get textures and sprites UVs.
texNormalMap = sprite_get_texture(sprNormalMap, 0);
texReflection = sprite_get_texture(sprReflection, 0);
uvNormalMap = sprite_get_uvs(sprNormalMap, 0);
uvReflection = sprite_get_uvs(sprReflection, 0);

// setup shader.
shader_set(fxWater);

// bind textures to given samplers.
texture_set_stage(sNormalMap, texNormalMap);
texture_set_stage(sReflection, texReflection);

// send UVs data to shader program.
shader_set_uniform_f_array(uUvNormalMap, uvNormalMap);
shader_set_uniform_f_array(uUvReflection, uvReflection);

// send water animation offset (values in texture-space coords).
shader_set_uniform_f(uNormalsOffset,
    (__view_get( e__VW.XView, 0 ) / __view_get( e__VW.WView, 0 )) + waterPhase,
    (__view_get( e__VW.YView, 0 ) / __view_get( e__VW.HView, 0 )) + waterPhase
);

// send refraction size (normalized values in texture-space coords).
shader_set_uniform_f(uRefractSize, 24.0 / 256.0, 24.0 / 256.0);

// send miscellaneous parameters.
shader_set_uniform_f(uParams,
    1.0,    // reflection factor; it defines how much reflection will be visible (values in range <0; 1>).
    1.0,    // specular factor; it defines how much extra light will be visible (values in range <0; 1>).
    1000.0, // shine factor; it defines how much extra light will be condensed (values in range <1; +INF>).
    0.5     // alpha factor; it defines how much water will be visible (values in range <0; 1>).
);

// send animated light direction coords.
shader_set_uniform_f(uLight, cos(lightPhase), sin(lightPhase), 1.0);

// send scale factors of normal map and reflection.
shader_set_uniform_f(uScaleNormalMap, 8.0, 8.0);
shader_set_uniform_f(uScaleReflection, 1.0, 1.0);

// draw water surface.
draw_surface(_waterSurface, __view_get( e__VW.XView, 0 ), __view_get( e__VW.YView, 0 ));

// reset to main shader.
shader_reset();


