shader_type canvas_item;

uniform float radius : hint_range(0.0, 2000.0);
uniform float thickness : hint_range(1.0, 50.0) = 4.0;
uniform vec4 color : source_color = vec4(0.3, 0.8, 1.0, 1.0);
uniform float fade = 0.5;

void fragment() {
    vec2 uv = FRAGCOORD.xy - vec2(0.0); // centre du node
    float dist = length(uv);

    // Bord du scan
    float edge = smoothstep(radius - thickness, radius, dist) *
                 (1.0 - smoothstep(radius, radius + thickness, dist));

    // Transparence progressive
    float alpha = edge * fade;

    COLOR = vec4(color.rgb, alpha);
}
