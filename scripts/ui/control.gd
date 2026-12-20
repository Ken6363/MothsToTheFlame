extends Control

signal time_up

@onready var time_bar = $TimeBar
@onready var time_label = $TimeLabel
@onready var stats_screen = $"../StatsScreen"
@onready var stats = $"../StatsScreen/CenterContainer/VBoxContainer"

@export var total_time = 60.0

var time = 0.0
var time_left = 60.0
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
	total_time += amount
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


func format_time(seconds: float) -> String:
	var minutes = floori(seconds / 60)
	var r_seconds = floori(seconds) % 60
	var s_minutes: String
	var s_seconds: String
	
	if minutes == 0:
		s_minutes = ""
	elif minutes == 1:
		s_minutes = str(minutes) + " minute"
	else:
		s_minutes = str(minutes) + " minutes"
	
	if r_seconds == 0:
		s_seconds = ""
	elif r_seconds == 1:
		s_seconds = " " + str(r_seconds) + " second"
	else:
		s_seconds = " " + str(r_seconds) + " seconds"
	
	return s_minutes + s_seconds + "."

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
	stats.get_node("TotalTime").text = "You lived for " + format_time(time)
	
	stats.get_node("MothsFollowed").text = str(moths_total) + " moths followed you in total."
	
	if moths_with_player == 1:
		stats.get_node("MothsFollowing").text = str(moths_with_player) + " moth were following you."
	else:
		stats.get_node("MothsFollowing").text = str(moths_with_player) + " moths were following you."
	
	if moths_burned == 1:
		stats.get_node("MothsBurned").text = "You burned " + str(moths_burned) + " moth."
	else:
		stats.get_node("MothsBurned").text = "You burned " + str(moths_burned) + " moths."
	
	var moths_left = moths_total - (moths_with_player + moths_burned)
	if moths_left == 1:
		stats.get_node("MothsLeft").text = str(moths_left) + " moth left you."
	else:
		stats.get_node("MothsLeft").text = str(moths_left) + " moths left you."
	
	stats_screen.show()
