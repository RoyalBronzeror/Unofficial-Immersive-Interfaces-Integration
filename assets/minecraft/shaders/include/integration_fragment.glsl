//==========Globals==========

flat in int g_id;

//==========Utils==========

//==========Main==========

vec4 integration_fragment(vec2 texCoord0, sampler2D Sampler0) {

    vec2 texCoord = texCoord0;
    
    vec2 atlasSize = textureSize(Sampler0, 0);
    vec2 uvGrad = max(fwidth(texCoord0), vec2(0.00001));
    
    if (g_id == 253) { // Shulker Box Tooltip
    
        vec2 spriteSize = vec2(32.0, 32.0);
        vec2 quadSize = (spriteSize / atlasSize) / uvGrad;
        // return vec4(255,0,0,255);
        if (quadSize.x > 720) {
        
            return vec4(255,0,0,255);
        
        }
    
    }
    
    return texture(Sampler0, texCoord);

}