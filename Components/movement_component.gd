class_name MovementComponent extends Node

@export var speed := 100.0

@export var acceleration: bool
@export var ground_acceleration := 10.0
@export var ground_deceleration := 12.0
@export var air_acceleration := 12.0
@export var air_deceleration := 3.0

func handle_horizontal_movement(body: CharacterBody2D, direction: float) -> void:
	if acceleration:
		var velocity_change_speed := 0.0
		if body.is_on_floor():
			velocity_change_speed = ground_acceleration if direction != 0 else ground_deceleration
		else:
			velocity_change_speed = air_acceleration if direction != 0 else air_deceleration
		body.velocity.x = move_toward(body.velocity.x, direction * speed, velocity_change_speed)
	else:
		body.velocity.x = direction * speed 
	
