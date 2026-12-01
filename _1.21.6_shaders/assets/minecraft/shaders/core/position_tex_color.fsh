#version 150

#moj_import <dynamictransforms.glsl>
#moj_import <integration_fragment.glsl>

uniform sampler2D Sampler0;

in vec2 texCoord0;
in vec4 vertexColor;

out vec4 fragColor;

void main() {
    
    vec4 color = integration_fragment(texCoord0, Sampler0, vertexColor);
    if (color.a == 0) {
        discard;
    }
    fragColor = color * ColorModulator;
}
