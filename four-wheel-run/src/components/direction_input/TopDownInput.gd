class_name TopDownInput
extends DirectionInput

func _process(_delta: float) -> void:
		input = Input.get_vector("left", "right", "up", "down")
