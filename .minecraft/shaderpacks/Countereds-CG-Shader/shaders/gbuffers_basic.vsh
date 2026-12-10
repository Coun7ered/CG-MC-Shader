#version 330 compatibility
#include "lib/world_curvature.glsl"

out vec2 lmcoord;
out vec4 glcolor;

void main() {
	gl_Position = ftransform();
	lmcoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
	glcolor = gl_Color;

	#ifdef enableCurvature
	gl_Position = getCurvature();
	#endif
}