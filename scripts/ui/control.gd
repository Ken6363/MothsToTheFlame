extends Control

@onready var time_bar = $TimeBar
@onready var time_label = $TimeLabel

@export var total_time = 60.0
@export var time = 0.0

var time_left
var running = false

func _process(delta: float) -> void:
	if not running:
		return
	time += delta
	var seconds = int(time)
	time_left = total_time - time
	time_bar.value = time_left
	time_label.text = str(seconds)

func _on_visible_on_screen() -> void:
	running = true
	print("ARGH")
