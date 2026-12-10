#version 330 compatibility
#include "lib/world_curvature.glsl"

out vec2 lmcoord;
out vec2 texcoord;
out vec4 glcolor;

out vec3 normal;

uniform mat4 gbufferModelViewInverse;
uniform mat4 gbufferModelView;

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
	vec3 model_pos = vec3(gl_Vertex);
	vec4 view_pos = gl_ModelViewMatrix * vec4(model_pos, 1.0);
	vec4 player_pos = gbufferModelViewInverse * view_pos;

	float distance = player_pos.x * player_pos.x + player_pos.z * player_pos.z; // no sqrt needed because of curvature formula

	float offset = distance / (2.0 * curvatureRadius);

	player_pos.y += offset;

	vec4 view_pos2 = gbufferModelView * player_pos;
	vec4 model_pos2 = gl_ProjectionMatrix * view_pos2;

	gl_Position = model_pos2;
	#endif
}