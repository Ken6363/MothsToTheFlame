extends CharacterBody2D

@export var target: Node2D

@export var max_speed = 80.0
@export var acceleration = 100.0

@export var attraction_strength = 1.0
@export var separation_strength = 1.5
@export var wander_strength = 0.75
@export var separation_distance = 24.0

@export var attraction_range = 350.0

var wander_direction = Vector2.ZERO
var seen = false
var following = false
var followed = false

func burn() -> void:
	get_tree().call_group("control", "moth_burned", randf_range(0, 3))
	queue_free()

func _ready() -> void:
	randomize()
	wander_direction = Vector2.RIGHT.rotated(randf_range(0, TAU))

func _physics_process(delta: float) -> void:
	if not seen:
		return
	if target == null:
		return
	
	# calculate attraction
	var to_flame = target.global_position - global_position
	var distance_to_flame = to_flame.length()
	
	var attraction = Vector2.ZERO
	
	if distance_to_flame < attraction_range:
		if not following:
			if not followed:
				followed = true
				get_tree().call_group("control", "new_moth")
			else:
				get_tree().call_group("control", "moth_return")
			following = true
		attraction = to_flame.normalized() * attraction_strength
	elif following:
		following = false
		get_tree().call_group("control", "moth_left")
	
	# calculate seperation from other moths
	var separation = Vector2.ZERO
	for moth in get_tree().get_nodes_in_group("moths"):
		if moth == self:
			continue
		var diffrence = global_position - moth.global_position
		var distance = diffrence.length()
		if distance > 0.0 and distance < separation_distance:
			separation += diffrence.normalized() / distance
	separation *= separation_strength
	
	# random wandering
	wander_direction += Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * delta
	wander_direction = wander_direction.normalized()
	var wander = wander_direction * wander_strength
	
	# combine into steering
	var steering = (attraction + separation + wander).normalized()
	velocity = velocity.move_toward(steering * max_speed, acceleration * delta)
	rotation = steering.angle() + PI/2
	
	move_and_slide()
	
func _on_visible_on_screen() -> void:
	seen = true
