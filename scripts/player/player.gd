extends CharacterBody2D

@export var speed = 180.0
@export var acceleration = 900.0
@export var friction = 1000.0

@export var burn_radius = 25.0

func burn_moths() -> void:
	for moth in get_tree().get_nodes_in_group("moths"):
		var distance = global_position.distance_to(moth.global_position)
		if distance <= burn_radius:
			moth.burn()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("backward", "left", "forward", "right")
	if direction == Vector2.ZERO:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	else:
		velocity = velocity.move_toward(direction * speed, acceleration * delta)
	
	move_and_slide()
	
	burn_moths()
