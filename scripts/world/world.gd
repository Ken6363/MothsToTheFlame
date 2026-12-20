extends Node2D

@onready var generator = $Environment/BackGround/GrassGenerator

func generate() -> void:
	await generator.generate()
	return
