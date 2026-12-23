class_name PacmanMovement
extends Node

@export var actor: CharacterBody2D
@export var top_down_input: TopDownInput
@export var sprite: Sprite2D

var speed := 80
var initial_direction := Vector2(1,0)
var current_direction : Vector2

func _ready() -> void:
	current_direction = initial_direction
	
	if top_down_input == null:
		push_error("ERROR: top_down_input not assigned correctly inside PacmanMovement.")
	if sprite == null:
		push_error("ERROR: sprite not assigned correctly inside PacmanMovement.")
		

func _physics_process(_delta: float) -> void:
	var input : Vector2 = top_down_input.input
	
	# Restrict diagonal movement
	if input.x != 0 and input.y != 0:
		input = Vector2.ZERO
		
	if input != current_direction and input != Vector2.ZERO:
		current_direction = input
		
		match current_direction:
			Vector2.UP:
				print("Going UP")
				sprite.rotation_degrees = -90
			Vector2.DOWN:
				print("Going DOWN")
				sprite.rotation_degrees = 90
			Vector2.LEFT:
				print("Going LEFT")
				sprite.rotation_degrees = 180
			Vector2.RIGHT:
				print("Going RIGHT")
				sprite.rotation_degrees = 0
		
		sprite.reset_physics_interpolation() # Do not interpolate the rotation, make it instant.

	actor.velocity = current_direction * speed
	actor.move_and_slide()
