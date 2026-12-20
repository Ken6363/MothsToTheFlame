extends Node2D

@export var moth_scene: PackedScene
@export var player: CharacterBody2D

@export var moth_count = 100
@export var spawn_area = Vector2(10000, 10000)

var rng := RandomNumberGenerator.new()

func _ready() -> void:
	rng.randomize()

func generate_moths() -> void:
	for i in range(moth_count):
		var moth = moth_scene.instantiate()
		moth.target = player # Assign the player
		get_parent().add_child(moth) # Add moth to world
		
		# Pick random position
		moth.global_position = global_position + Vector2(rng.randf_range(-spawn_area.x / 2, spawn_area.x / 2), rng.randf_range(-spawn_area.y / 2, spawn_area.y / 2))
