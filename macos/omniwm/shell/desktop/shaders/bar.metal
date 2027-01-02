float4 shade(float2 uv, constant OmniShader& shader) {
    float2 size = shader.size;
    float2 p = (uv - 0.5) * size;

    float2 halfSize = size * 0.5 - 5.0;
    float radius = min(halfSize.x, halfSize.y);

    float2 q = abs(p) - halfSize + radius;

    float d = length(max(q, float2(0.0)))
        + min(max(q.x, q.y), 0.0)
        - radius;

    float alpha = 1.0 - smoothstep(-0.5, 0.5, d);

    return float4(shader.colors[omni_surface].rgb, alpha * 0.75);
}
