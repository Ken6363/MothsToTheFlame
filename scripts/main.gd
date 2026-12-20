extends Node

const WORLD_SCENE = preload("res://scenes/world/world.tscn")

@onready var main_menu = $MainMenu
@onready var loading_screen = $LoadingScreen

var world: Node2D

func start_game() -> void:
	print("start")
	main_menu.hide()
	loading_screen.show()
	await get_tree().process_frame
	await get_tree().process_frame
	print("Loading started")
	
	world = WORLD_SCENE.instantiate()
	world.hide()
	add_child(world)
	await world.get_node("Environment/BackGround/GrassGenerator").generate()
	world.show()
	
	print("WORLD GENERATION FINISHED")
	
	loading_screen.hide()

func _ready() -> void:
	main_menu.start_request.connect(start_game)
	
