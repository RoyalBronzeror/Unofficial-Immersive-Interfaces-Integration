//==========Globals==========

vec2 g_atlasSize;
vec2 g_texCoord;
flat in int g_id;
in vec2 v_logicPos;

//==========Utils==========

//==========Main==========

vec4 integration_fragment(vec2 texCoord0, sampler2D Sampler0, vec4 vertexColor) {

    g_texCoord = texCoord0;
    g_atlasSize = textureSize(Sampler0, 0);
    vec2 uvGrad = max(fwidth(texCoord0), vec2(0.00001));
    vec2 logicGrad = max(fwidth(v_logicPos), vec2(0.00001));
    
    if (g_id == 253) { // Shulker Box Tooltip
    
        vec2 displaySize = vec2(200.0, 100.0);
        
        vec2 quadPhys = (displaySize / g_atlasSize) / uvGrad;
        vec2 quadLogic = quadPhys * logicGrad;
        
        // Restore the 0~1 relative coordinates of the current pixel inside the current Quad
        vec2 localUV = g_texCoord * (g_atlasSize / displaySize);
        
        float offsetScaleX = round((quadLogic.x - 32.0) / 18.0);
        float offsetScaleY = round((quadLogic.y - 32.0) / 18.0);
        float rowIndex = offsetScaleX + offsetScaleY;
        
        float startY = rowIndex * displaySize.y;
        float startX = 0.0;
        
        if (vertexColor.r * 255.0 == 11.0) startX = 200.0; // Ender Chest
        
        float contentW = 38.0 + 18.0 * (offsetScaleX + 1.0);
        float contentH = 46.0 + 18.0 * (offsetScaleY + 1.0);
        vec2 targetPixel = vec2(startX, startY) + localUV * vec2(contentW, contentH);
    
        // Convert back to atlas UV
        g_texCoord = targetPixel / g_atlasSize;
        
        vertexColor = vec4(1.0);
    
    }
    
    return texture(Sampler0, g_texCoord) * vertexColor;

}