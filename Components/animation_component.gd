class_name AnimationComponent extends Node

@export var sprite: AnimatedSprite2D

func handle_horizontal_flip(direction: float) -> void:
	if direction == 0:
		return
	sprite.flip_h = false if direction > 0 else true

func handle_move_animation(direction: float) -> void:
	handle_horizontal_flip(direction)
	if direction != 0:
		sprite.play("run")
	else:
		sprite.play("idle")

func handle_jump_animation(is_jumping: bool, is_falling: bool) -> void:
	if is_jumping:
		sprite.play("jump")
	elif is_falling:
		sprite.play("fall")
