class_name Connector
extends Node2D

@export var direction: Vector2 # The direction we want the character to exit
@export var exit: Connector

func _ready() -> void:
	assert(direction != Vector2.ZERO, "'direction' is not set in %s." % self.name)
	assert(exit != null, "'exit' is not set in %s." % self.name)

func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent := area.get_parent()
	
	for child in parent.get_children():
		if child is MazeMovement:
			if child.get_direction() == -direction:
				child.teleport(exit.global_position)
			
	
