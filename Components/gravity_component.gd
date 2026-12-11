class_name GravityComponent extends Node

@export var gravity := 1000.0
@export var wall_gravity := 250.0
@export var wall_slide_velocity := 200.0
var is_falling := false

func handle_gravity(body: CharacterBody2D, is_dashing: bool, delta: float) -> void:
	if not is_dashing:
		if body.is_on_wall() and is_falling:
			body.velocity.y += wall_gravity * delta
			body.velocity.y = clampf(body.velocity.y, body.velocity.y, wall_slide_velocity)
		elif not body.is_on_floor():
			body.velocity.y += gravity * delta
	
	is_falling = body.velocity.y > 0 and not body.is_on_floor()
