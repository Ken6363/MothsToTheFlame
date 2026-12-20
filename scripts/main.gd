extends Node

const WORLD_SCENE = preload("res://scenes/world/world.tscn")

@onready var main_menu = $MainMenu
@onready var loading_screen = $LoadingScreen

var world: Node2D

func start_game() -> void:
	print("start")
	main_menu.hide()
	loading_screen.show()
	
	world = WORLD_SCENE.instantiate()
	add_child(world)
	
	loading_screen.hide()

func _ready() -> void:
	main_menu.start_request.connect(start_game)
	
