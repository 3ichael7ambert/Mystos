attribute vec3 in_Position;
attribute vec2 in_TextureCoord;
varying vec2 coord;

void main()
{
    // send texture coord to fragment shader.
    coord = in_TextureCoord;
    
    // calculate screen-space position and send it to output.
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * vec4(in_Position, 1.0);
}

