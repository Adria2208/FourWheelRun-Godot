class_name PacmanMovement
extends Node2D

@export var actor: CharacterBody2D
@export var top_down_input: TopDownInput
@export var sprite: Sprite2D

@onready var area_2d: Area2D = $Area2D

var speed := 160
var initial_direction := Vector2(1,0)
var current_direction : Vector2
var next_direction : Vector2

func _ready() -> void:
	current_direction = initial_direction
	next_direction = initial_direction
	
	var assignment_error: String = "ERROR: %s not assigned correctly inside PacmanMovement."
	
	if actor == null:
		push_error(assignment_error % "actor")
	if top_down_input == null:
		push_error(assignment_error % "top_down_input")
	if sprite == null:
		push_error(assignment_error % "sprite")

func _physics_process(_delta: float) -> void:
	var input : Vector2 = top_down_input.input
	
	# Restrict diagonal movement
	if input.x != 0 and input.y != 0:
		input = Vector2.ZERO
		
	var can_change_direction: bool = area_2d.get_overlapping_bodies().size() == 0

	if next_direction != current_direction and can_change_direction:
		current_direction = next_direction
		sprite.rotation_degrees = direction_to_degrees(current_direction)
		# Do not interpolate the rotation, make it instant.
		sprite.reset_physics_interpolation() 
	
	if input != current_direction and input != Vector2.ZERO:
		next_direction = input
		var degrees: int = direction_to_degrees(next_direction)
		self.rotation_degrees = degrees
		# Do not interpolate the rotation, make it instant.
		self.reset_physics_interpolation()
		
	actor.velocity = current_direction * speed
	actor.move_and_slide()
	
func direction_to_degrees(dir: Vector2):
	var result: int = 0;
	match dir:
		Vector2.UP:
			result = -90
		Vector2.DOWN:
			result = 90
		Vector2.LEFT:
			result = 180
		Vector2.RIGHT:
			result = 0
	return result
