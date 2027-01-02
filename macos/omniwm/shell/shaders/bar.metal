float4 shade(float2 uv, constant OmniShader& shader) {
    // Appearance
    const float inset = 5.0;
    const float borderWidth = 1.0;
    const float backgroundOpacity = 0.75;

    // Pill geometry
    float2 size = shader.size;
    float2 p = (uv - 0.5) * size;
    float2 halfSize = size * 0.5 - inset;
    float radius = min(halfSize.x, halfSize.y);

    // Signed distance to the pill boundary
    float2 q = abs(p) - halfSize + radius;

    float d = length(max(q, float2(0.0)))
        + min(max(q.x, q.y), 0.0)
        - radius;

    // Antialiased outer edge
    float alpha = 1.0 - smoothstep(-0.5, 0.5, d);

    // Inner border
    float border = smoothstep(
        -borderWidth - 0.5,
        -borderWidth + 0.5,
        d
    );

    // Colours
    float3 fillColor = shader.colors[omni_surface].rgb;
    float3 borderColor = mix(fillColor, float3(1.0), 0.18);

    float3 color = mix(fillColor, borderColor, border);

    return float4(color, alpha * backgroundOpacity);
}
