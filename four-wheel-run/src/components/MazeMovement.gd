class_name MazeMovement
extends Node

@export var direction_input: DirectionInput
@export var body: Node2D
@export var sprite: Sprite2D
@export var speed := 120 # pixels per second

var tile_map: TileMapLayer
var teleport_pos: Vector2

var current_intersection: Node2D = null

var wants_teleport := false
var current_direction := Vector2.RIGHT
var next_direction := Vector2.RIGHT
var unspent_pixels := 0.0 # movement pixels earned but not yet used
var intersection_tolerance := 5

func _ready() -> void:
	# Find the level's wall map, wherever it is in the scene tree
	tile_map = get_tree().get_first_node_in_group("walls") as TileMapLayer
	
	assert(tile_map != null, "No TileMapLayer in the 'walls' group.")
	assert(body != null, "'body' is not set in %s." % self.name)
	assert(sprite != null, "'sprite' is not set in %s." % self.name)

	# Start on a whole pixel so the character lines up with the grid
	body.global_position = body.global_position.round()


func _physics_process(delta: float) -> void:
	var pressed_direction := direction_input.input

	var has_direction := pressed_direction != Vector2.ZERO
	var is_diagonal := pressed_direction.x != 0 and pressed_direction.y != 0

	# Remember the last valid key press
	if has_direction and not is_diagonal:
		next_direction = pressed_direction

	move_pixel_by_pixel(delta)
	
	if wants_teleport :
		body.global_position = teleport_pos
		body.reset_physics_interpolation()
		wants_teleport = false


## Moves in 1px steps, testing each one so we dont overshoot and get stuck inside a wall.
func move_pixel_by_pixel(delta: float) -> void:
	unspent_pixels += speed * delta

	while unspent_pixels >= 1.0:
		# would the character fit 1px in the next direction?
		var next_position := body.global_position + next_direction
#
		# 	#If it can, turn that way
		if current_direction != next_direction and can_fit_at(next_position):
			current_direction = next_direction
			sprite.rotation = current_direction.angle()
			# Don't interpolate the rotation, change it instantly
			sprite.reset_physics_interpolation()
		else:
			# Trying to correct a late input
			if current_direction != next_direction and current_intersection != null:
				# Is the intersection between the range tolerance?
				var i := 1
				var found := false
				while !found and i <= intersection_tolerance:  # Maybe use pixels moved in 'n' frames rather than absolute pixel tolerance?
					if current_intersection.global_position == body.global_position + -current_direction * i:
						found = true
						current_direction = next_direction
						teleport(current_intersection.global_position)
					i += 1
						
			# If it couldn't turn and the late input correction failed, remember the wanted direction 
			# and we'll try again on the next pixel.
			
			# Can we keep going the previous direction?
			next_position = body.global_position + current_direction

			# If not, we're against a wall.
			if not can_fit_at(next_position):
				# Empty the movement budget
				unspent_pixels = 0.0
				return

		# One of the two tests passed: the character can move 1px
		body.global_position = next_position
		unspent_pixels -= 1.0


## Returns true if the character, centered at this position, touches no walls.
func can_fit_at(center_position: Vector2) -> bool:
	var local_center := tile_map.to_local(center_position)

	# 9 checks (max): Left/middle/right (and top/middle/bottom) of a 16px body.
	var offsets := [-8.0, 0.0, 7.99]

	for x in offsets:
		for y in offsets:
			var point := local_center + Vector2(x, y)
			var tile := tile_map.local_to_map(point)
			
			# if tile isnt empty
			if tile_map.get_cell_source_id(tile) != -1: 
				return false
	
	return true
	
	
func teleport(new_pos) -> void:
	teleport_pos = new_pos.round()
	wants_teleport = true
	
	
func get_direction() -> Vector2: 
	return current_direction
	
func set_intersection(intersection: Node2D):
	current_intersection = intersection

func set_global_position(pos: Vector2) -> void:
	body.global_position = pos
