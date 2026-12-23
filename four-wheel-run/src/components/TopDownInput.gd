class_name TopDownInput
extends Node

var input := Vector2.ZERO

func _process(_delta: float) -> void:
		input = Input.get_vector("left", "right", "up", "down")
