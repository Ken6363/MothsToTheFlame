shader_type canvas_item;

render_mode light_only;

varying float grass_variation;

void vertex() {
	grass_variation = INSTANCE_CUSTOM.r;
}

void fragment() {
	// Reads grass variation
	float variation = grass_variation;
	vec2 cell_size = vec2(1.0 / 8.0, 1.0 / 8.0);
	float row = 1.0;
	float column = variation;
	
	// map UV
	vec2 sprite_uv = UV * cell_size + vec2(column, row) * cell_size;
	COLOR = texture(TEXTURE, sprite_uv);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
