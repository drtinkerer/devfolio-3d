uniform sampler2D tBackground;

varying vec2 vUv;

void main()
{
    vec4 backgroundColor = texture(tBackground, vUv);
    
    // Create cyberpunk grid pattern
    vec2 gridUV = vUv * 50.0; // Scale for grid frequency
    vec2 grid = abs(fract(gridUV - 0.5) - 0.5) / fwidth(gridUV);
    float gridLine = min(grid.x, grid.y);
    float gridMask = 1.0 - min(gridLine, 1.0);
    
    // Neon cyan grid lines
    vec3 gridColor = vec3(0.0, 0.8, 1.0) * gridMask * 0.3;
    
    // Add subtle scanlines for extra cyberpunk feel
    float scanline = sin(vUv.y * 200.0) * 0.04 + 1.0;
    
    // Combine background with grid and scanlines
    vec3 finalColor = backgroundColor.rgb * scanline + gridColor;
    
    gl_FragColor = vec4(finalColor, backgroundColor.a);
}
