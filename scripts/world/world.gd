extends Node2D

@onready var environment = $Environment
@onready var moths_spawner = $MothsSpawner
@onready var ui = $UI

func generate() -> void:
	await environment.generate()
	await moths_spawner.generate_moths()
	ui.get_node("Control").start_time()
	return
