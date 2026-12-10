#include "/lib/settings.glsl"

uniform mat4 gbufferModelViewInverse;
uniform mat4 gbufferModelView;

vec4 getCurvature() {
    vec3 model_pos = vec3(gl_Vertex);
    vec4 view_pos = gl_ModelViewMatrix * vec4(model_pos, 1.0);
    vec4 player_pos = gbufferModelViewInverse * view_pos;

    float distance = player_pos.x * player_pos.x + player_pos.z * player_pos.z; // no sqrt needed because of curvature formula

    float offset = distance / (2.0 * curvatureRadius);

    player_pos.y += offset;

    vec4 view_pos2 = gbufferModelView * player_pos;
    vec4 model_pos2 = gl_ProjectionMatrix * view_pos2;

    return model_pos2;
}