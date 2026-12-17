shader_type canvas_item;

varying float grass_variation;

void vertex() {
	grass_variation = INSTANCE_CUSTOM.r;
}

void fragment() {
	// Reads grass variation
	float variation = grass_variation + 0.0;
	vec2 cell_size = vec2(1/8, 1/8);
	float row = 1.0;
	float column = variation;
	
	// map UV
	vec2 sprite_uv = UV * cell_size + vec2(column, row) * cell_size;
	COLOR = texture(TEXTURE, sprite_uv) * COLOR;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
