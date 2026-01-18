shader_type spatial;
render_mode unshaded, cull_disabled;

// This 'source_color' hint makes it look and act like a StandardMaterial slot
uniform sampler2D albedo_texture : source_color;

void fragment() {
    vec3 tex = texture(albedo_texture, UV).rgb;
    ALBEDO = FRONT_FACING ? tex : tex * 0.5;
}