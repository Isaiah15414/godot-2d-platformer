class_name InputComponent extends Node

var horizontal_input := 0.0
var look_direction: int

func _process(_delta: float) -> void:
	horizontal_input = Input.get_axis("move_left", "move_right")
	if horizontal_input != 0:
		look_direction = sign(horizontal_input)

func get_jump_input_pressed() -> bool:
	return Input.is_action_just_pressed("jump")

func get_jump_input_released() -> bool:
	return Input.is_action_just_released("jump")
