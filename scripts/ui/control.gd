extends Control

signal time_up

@onready var time_bar = $TimeBar
@onready var time_label = $TimeLabel
@onready var stats_screen = $"../StatsScreen"

@export var total_time = 60.0
@export var time = 0.0

var time_left = 60.0
var time_added := 0.0
var running = false

var moths_with_player = 0
var moths_total = 0
var moths_burned = 0

func start_time() -> void:
	running = true

func update_ui() -> void:
	time_bar.value = time_left
	time_label.text = str(int(ceil(time_left))) + " seconds"

func moth_burned(amount: float) -> void:
	time_added += amount
	moths_burned += 1
	moths_with_player -= 1
	# time_bar.max_value += amount
	update_ui()

func new_moth() -> void:
	moths_with_player += 1
	moths_total += 1

func moth_left() -> void:
	moths_with_player -= 1

func moth_return() -> void:
	moths_with_player += 1


func _ready() -> void:
	time_left = total_time - time
	time_bar.max_value = total_time
	stats_screen.hide()
	update_ui()
	time_up.connect(_on_time_up)

func _process(delta: float) -> void:
	if not running:
		return
	time += delta
	time_left = total_time - time
	if time_left <= 0.0:
		time_left = 0.0
		running = false
		update_ui()
		time_up.emit()
		return
	update_ui()

func _on_time_up() -> void:
	pass
