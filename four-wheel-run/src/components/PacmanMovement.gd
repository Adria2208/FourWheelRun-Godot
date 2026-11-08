class_name PacmanMovement
extends Node2D

@export var actor: CharacterBody2D
@export var top_down_input: TopDownInput

var speed := 80
var initial_direction := Vector2(1,0)
var current_direction : Vector2

func _ready() -> void:
	current_direction = initial_direction
	
	if top_down_input == null:
		push_error("ERROR: top_down_input not assigned correctly inside PacmanMovement.")
		

func _physics_process(_delta: float) -> void:
	var input : Vector2 = top_down_input.input
	
	# Restrict diagonal movement
	if input.x != 0 and input.y != 0:
		input = Vector2.ZERO
		
	if input != current_direction and input != Vector2.ZERO:
		current_direction = input
	
	actor.velocity = current_direction * speed
	actor.move_and_slide()
