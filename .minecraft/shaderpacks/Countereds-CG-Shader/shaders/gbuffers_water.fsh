#version 330 compatibility
#include "lib/dithering.glsl"

uniform sampler2D lightmap;
uniform sampler2D gtexture;

in vec2 lmcoord;
in vec2 texcoord;
in vec4 glcolor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
	#ifdef enableDithering
		ditherScreenspace();
	#endif
	color = texture(gtexture, texcoord) * glcolor;
	color *= texture(lightmap, lmcoord);
}