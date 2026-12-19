shader_type canvas_item;

render_mode light_only;

uniform float sway_amount = 0.06;
uniform float sway_speed = 2.5;
uniform float sway_frequency = 4;

varying float grass_type;

void vertex() {
	grass_type = INSTANCE_CUSTOM.r;
}

void fragment() {
	// Reads grass variation
	float variation = grass_type;
	vec2 cell_size = vec2(1.0 / 8.0, 1.0 / 8.0);
	float row = 1.0;
	float column = variation;
	
	// map UV
	vec2 local_uv = UV;
	local_uv.x += sin(local_uv.y * sway_frequency + TIME * sway_speed) * sway_amount;
	local_uv = clamp(local_uv, vec2(0.01), vec2(0.99));
	
	vec2 sprite_uv = (local_uv + vec2(column, row)) * cell_size;
	COLOR = texture(TEXTURE, sprite_uv);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
