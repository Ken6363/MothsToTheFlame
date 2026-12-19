extends ProgressBar

@export var time = 60.0
var running = true

func _process(delta: float) -> void:
	if not running:
		return
	time -= delta
	var seconds = int(time)
	value = seconds
