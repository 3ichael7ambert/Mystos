// reset view surface id and free surfaces.
__view_set( e__VW.SurfaceID, 0, -1 );
if(surface_exists(_screenSurface))
    surface_free(_screenSurface);
if(surface_exists(_passSurface))
    surface_free(_passSurface);


