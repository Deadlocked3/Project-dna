shader_type canvas_item;

uniform sampler2D palette;
uniform int row = 1; // 1 = deuxième rangée, 2 = troisième rangée
uniform float tolerance = 0.01;

void fragment() {
    vec4 c = texture(TEXTURE, UV);

    // On lit les 6 couleurs originales (rangée 0)
    vec4 orig0 = texelFetch(palette, ivec2(0, 0), 0);
    vec4 orig1 = texelFetch(palette, ivec2(1, 0), 0);
    vec4 orig2 = texelFetch(palette, ivec2(2, 0), 0);
    vec4 orig3 = texelFetch(palette, ivec2(3, 0), 0);
    vec4 orig4 = texelFetch(palette, ivec2(4, 0), 0);
    vec4 orig5 = texelFetch(palette, ivec2(5, 0), 0);

    // On lit la rangée choisie
    vec4 new0 = texelFetch(palette, ivec2(0, row), 0);
    vec4 new1 = texelFetch(palette, ivec2(1, row), 0);
    vec4 new2 = texelFetch(palette, ivec2(2, row), 0);
    vec4 new3 = texelFetch(palette, ivec2(3, row), 0);
    vec4 new4 = texelFetch(palette, ivec2(4, row), 0);
    vec4 new5 = texelFetch(palette, ivec2(5, row), 0);

    vec4 out_color = c;

    if (distance(c.rgb, orig0.rgb) < tolerance) out_color.rgb = new0.rgb;
    if (distance(c.rgb, orig1.rgb) < tolerance) out_color.rgb = new1.rgb;
    if (distance(c.rgb, orig2.rgb) < tolerance) out_color.rgb = new2.rgb;
    if (distance(c.rgb, orig3.rgb) < tolerance) out_color.rgb = new3.rgb;
    if (distance(c.rgb, orig4.rgb) < tolerance) out_color.rgb = new4.rgb;
    if (distance(c.rgb, orig5.rgb) < tolerance) out_color.rgb = new5.rgb;

    COLOR = vec4(out_color.rgb, c.a);
}
