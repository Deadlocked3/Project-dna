shader_type canvas_item;

uniform sampler2D palette;
uniform int row = 0; // 0 = original, 1 = palette 1, 2 = palette 2
uniform float tolerance = 0.02;

vec4 get_palette_color(int col, int r) {
    // Échantillonne au centre de la case (col, r)
    float u = (float(col) + 0.5) / 8.0;
    float v = (float(r) + 0.5) / 3.0;
    return texture(palette, vec2(u, v));
}

void fragment() {
    vec4 c = texture(TEXTURE, UV);
    vec4 out_color = c;

    if (row > 0) {
        for (int i = 0; i < 8; i++) {
            vec4 orig = get_palette_color(i, 0);

            if (distance(c.rgb, orig.rgb) < tolerance) {
                vec4 new_color = get_palette_color(i, row);
                out_color.rgb = new_color.rgb;
            }
        }
    }

    COLOR = vec4(out_color.rgb, c.a);

}
