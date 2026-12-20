extends Node2D

@onready var grass_generator = $BackGround/GrassGenerator

func generate() -> void:
	await grass_generator.generate()
	return
	
