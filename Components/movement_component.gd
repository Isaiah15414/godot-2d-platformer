class_name MovementComponent extends Node

@export var speed := 100.0

func handle_horizontal_movement(body: CharacterBody2D, direction: float) -> void:
	body.velocity.x = direction * speed
