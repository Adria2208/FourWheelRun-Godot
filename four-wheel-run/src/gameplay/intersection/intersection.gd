extends Area2D


func _on_area_entered(area: Area2D) -> void:
	var parent := area.get_parent()
	
	for child in parent.get_children():
		if child is MazeMovement:
			child.set_intersection(self)


func _on_area_exited(area: Area2D) -> void:
	var parent := area.get_parent()
	
	for child in parent.get_children():
		if child is MazeMovement:
			child.set_intersection(null)
