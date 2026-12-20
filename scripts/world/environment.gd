extends Node2D

@onready var grass_generator = $BackGround/GrassGenerator

func generate():
	grass_generator.generate()
	
