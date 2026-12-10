#version 330 compatibility
#include "lib/world_curvature.glsl"

out vec2 texcoord;
out vec4 glcolor;

void main() {
	gl_Position = ftransform();
	texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
	glcolor = gl_Color;

	#ifdef enableCurvature
	gl_Position = getCurvature();
	#endif
}