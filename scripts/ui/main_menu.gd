extends Control

signal start_request

func _ready() -> void:
	pass

func _on_start_pressed() -> void:
	start_request.emit()
