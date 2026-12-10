#version 330 compatibility

uniform sampler2D lightmap;
uniform sampler2D gtexture;

#define transparency 0.7 // [0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0]
#define enableDithering

const int dither[64] = int[](
0, 32,  8, 40,  2, 34, 10, 42,
48, 16, 56, 24, 50, 18, 58, 26,
12, 44,  4, 36, 14, 46,  6, 38,
60, 28, 52, 20, 62, 30, 54, 22,
3, 35, 11, 43,  1, 33,  9, 41,
51, 19, 59, 27, 49, 17, 57, 25,
15, 47,  7, 39, 13, 45,  5, 37,
63, 31, 55, 23, 61, 29, 53, 21
);

in vec2 lmcoord;
in vec2 texcoord;
in vec4 glcolor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
	#ifdef enableDithering
	int x = int(gl_FragCoord.x) % 8;
	int y = int(gl_FragCoord.y) % 8;

	int index = y * 8 + x;
	int value = dither[index];
	float normalized = float(value) / 64.0f;

	if (transparency <= normalized) {
		discard;
	}
	#endif
	color = texture(gtexture, texcoord) * glcolor;
	color *= texture(lightmap, lmcoord);
}