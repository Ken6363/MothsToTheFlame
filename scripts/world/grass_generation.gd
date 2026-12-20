extends Node2D

signal loading(status: float)

@export var ground: TileMapLayer
@export var world_size = Vector2(10000, 10000)
@export_range(0.0, 1.0) var avrg_density = 1
@export var sample_spacing = 10

@onready var grass = $Grass
@export var category: Category

func choose_grass_type(terrain_id: int, rng: RandomNumberGenerator) -> Type:
	var total_weight := 0.0
	
	# Calculate total weight
	for type in category.types:
		if terrain_id < 0 or terrain_id >= type.weights.size():
			continue
		total_weight += type.weights[terrain_id]
	if total_weight <= 0.0:
		print("NO WEIGHT")
		return null
	
	# Pick random value in total weight
	var random_value = rng.randf_range(0.0, total_weight)
	
	# Find type in that section
	for type in category.types:
		if terrain_id >= type.weights.size():
			continue
		var weight = type.weights[terrain_id]
		if weight <= 0.0:
			continue
		random_value -= weight
		if random_value < 0.0:
			return type
	print("at the end")
	return null
	

func generate_grass() -> void:
	await get_tree().process_frame
	print("STARTING GRASS GENERATION")
	# random #s
	var rng = RandomNumberGenerator.new()
	rng.seed = 13579
	
	# Create noise for grass
	var grass_noise = FastNoiseLite.new()
	grass_noise.seed = 13579
	grass_noise.frequency = 0.0012
	
	var transforms: Array[Transform2D] = [] # store tranforms
	var wind: Array[float] = [] # burned or whatever
	var types: Array[int] = [] # Diffrent grass
	
	for x in range((0-world_size.x)/2, (world_size.x)/2, sample_spacing):
		for y in range((0-world_size.y)/2, (world_size.y)/2, sample_spacing):
			# random offsets
			var pos = Vector2(x + rng.randf_range(0, sample_spacing), y + rng.randf_range(0, sample_spacing))
			
			# Find terrain
			var ground_pos = ground.to_local(to_global(pos))
			var cell = ground.local_to_map(ground_pos)
			var tile_data = ground.get_cell_tile_data(cell)
			if tile_data == null: continue
			var terrain = float(tile_data.get_custom_data("grass_compatibility"))
			var terrain_id = tile_data.terrain
			
			# Get Density
			var noise_value = (grass_noise.get_noise_2d(pos.x, pos.y) + 1.0) / 2.0
			var patch_density = lerp(0.95, 1.0, noise_value)
			var density = avrg_density * terrain * patch_density
			if rng.randf() > density: continue
			
			# Random transform
			var angle = rng.randf_range(-PI/32, PI/32)
			var scale_factor = rng.randf_range(0.8, 1.2)
			var x_axis = Vector2(cos(angle), sin(angle)) * scale_factor
			var y_axis = Vector2(-sin(angle), cos(angle)) * scale_factor
			
			# Grass types
			var grass_type = choose_grass_type(terrain_id, rng)
			if grass_type == null: continue
			
			# Append Everything
			transforms.append(Transform2D(x_axis, y_axis, pos))
			wind.append(0.5)
			types.append(grass_type.type_id)
			
		await get_tree().process_frame
	
	var multi_mesh = MultiMesh.new()
	multi_mesh.transform_format = MultiMesh.TRANSFORM_2D
	multi_mesh.use_custom_data = true
	var quad = QuadMesh.new()
	quad.size = Vector2(48, 48)
	multi_mesh.mesh = quad
	multi_mesh.instance_count = transforms.size()
	
	for i in range(transforms.size()):
		multi_mesh.set_instance_transform_2d(i, transforms[i])
		multi_mesh.set_instance_custom_data(i, Color(types[i], wind[i], 0.0, 1.0))
	grass.multimesh = multi_mesh
	print("grass: ", transforms.size())

func generate() -> void:
	await generate_grass()
	return

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
