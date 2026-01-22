shader_type canvas_item;

uniform sampler2D screen_tex: hint_screen_texture,
	filter_linear;
uniform float threshold: hint_range(0.01, 2.0, 0.01) = 0.5;

void fragment() {
	vec4 screen = texture(screen_tex, SCREEN_UV);
	float brightness = screen.r + screen.g + screen.b;
	float edge = length(vec2(dFdx(brightness), dFdy(brightness)));
	vec4 rainbow = vec4(UV.x, UV.y, UV.x + UV.y, 1.0);
	vec4 color = step(threshold, edge) * rainbow;
	COLOR *= color;
}
