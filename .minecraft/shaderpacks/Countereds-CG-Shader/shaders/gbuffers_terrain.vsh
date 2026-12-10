#version 330 compatibility
#include "lib/world_curvature.glsl"

out vec2 lmcoord;
out vec2 texcoord;
out vec4 glcolor;

out vec3 normal;

void main() {
	gl_Position = ftransform();
	texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
	lmcoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
	glcolor = gl_Color;

	#ifdef enableNormalView
	normal = gl_NormalMatrix * gl_Normal; // this gives us the normal in view space
	normal = mat3(gbufferModelViewInverse) * normal; // this converts the normal to world/player space
	#endif

	#ifdef enableCurvature
	gl_Position = getCurvature();
	#endif
}