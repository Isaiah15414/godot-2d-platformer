class_name InputComponent extends Node

var horizontal_input := 0.0

func _process(_delta: float) -> void:
	horizontal_input = Input.get_axis("move_left", "move_right")

func handle_jump_input() -> bool:
	return Input.is_action_just_pressed("jump")
