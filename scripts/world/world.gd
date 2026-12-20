extends Node2D

@onready var environment = $Environment

func _ready() -> void:
	environment.generate()
	
