#version 300 es
precision highp float;
in vec2 frag_texcoord;
in vec4 frag_color;
out vec4 final_color;

uniform sampler2D tex;
uniform float grayscale;

void main()
{
    vec4 c = texture(tex, frag_texcoord);
    final_color = c * frag_color;
    final_color.rgb = mix(final_color.rgb, vec3(dot(final_color.rgb, vec3(0.299, 0.587, 0.114))), grayscale);
}
