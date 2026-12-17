extends Node2D

@export var ground: TileMapLayer
@export var world_size = Vector2(3000, 3000)
@export_range(0.0, 1.0) var avrg_density = 0.8
@export var sample_spacing = 12
@onready var grass = $Grass

func generate_grass() -> void:
	# random #s
	var rng = RandomNumberGenerator.new()
	rng.seed = 13579
	
	# Create noise for grass
	var grass_noise = FastNoiseLite.new()
	grass_noise.seed = 13579
	grass_noise.frequency = 0.0025
	
	# Create noise for moisture (0 == dead)
	var moisture_noise = FastNoiseLite.new()
	moisture_noise.seed = 97531
	moisture_noise.frequency = 0.001
	
	var transforms: Array[Transform2D] = [] # store tranforms
	var wind: Array[float] = [] # burned or whatever
	var variations: Array[int] = [] # Diffrent grass
	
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
			
			# Get grass density value
			var noise_value = (grass_noise.get_noise_2d(pos.x, pos.y) + 1.0) / 2.0
			var patch_density = lerp(0.15, 1.0, pow(noise_value, 1.4))
			
			# Get moisture value
			var moisture = (moisture_noise.get_noise_2d(pos.x, pos.y) + 1.0) / 2.0
			var moisture_value = lerp(0.65, 1.0, moisture)
			
			# Totaling density
			var density = avrg_density * terrain * patch_density * moisture_value
			
			# Rng decides grass
			if rng.randf() > density: continue
			
			# Random transform
			var angle = rng.randf_range(-PI/32, PI/32)
			var scale_factor = rng.randf_range(0.8, 1.2)
			var x_axis = Vector2(cos(angle), sin(angle)) * scale_factor
			var y_axis = Vector2(-sin(angle), cos(angle)) * scale_factor
			transforms.append(Transform2D(x_axis, y_axis, pos))
			wind.append(rng.randf())
			var grass_variation = rng.randi_range(0, 2)
			variations.append(grass_variation)
	
	var multi_mesh = MultiMesh.new()
	multi_mesh.transform_format = MultiMesh.TRANSFORM_2D
	multi_mesh.use_custom_data = true
	var quad = QuadMesh.new()
	quad.size = Vector2(16, 16)
	multi_mesh.mesh = quad
	multi_mesh.instance_count = transforms.size()
	
	for i in range(transforms.size()):
		multi_mesh.set_instance_transform_2d(i, transforms[i])
		multi_mesh.set_instance_custom_data(i, Color(variations[i], wind[i], 0.0, 1.0))
	grass.multimesh = multi_mesh
	print("grass: ", transforms.size())

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_grass()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
