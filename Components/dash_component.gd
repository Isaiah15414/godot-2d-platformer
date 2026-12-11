class_name DashComponent extends Node

@export var dash_speed := 400.0
@export var dash_cooldown_timer: Timer
@export var dash_duration_timer: Timer

var can_dash := true
var is_dashing := false

func dash(body: CharacterBody2D, look_direction: int) -> void:
	is_dashing = true
	can_dash = false
	body.velocity.x = dash_speed * look_direction
	body.velocity.y = 0
	dash_cooldown_timer.start()
	dash_duration_timer.start()

func handle_dash(body: CharacterBody2D, dash_pressed: bool, look_direction: int) -> void:
	# Dash if dash cooldown has passed and dash ability has been restored
	if dash_pressed and can_dash and dash_cooldown_timer.is_stopped():
		dash(body, look_direction)
	
	# Stop moving if dash duration ends
	if is_dashing and dash_duration_timer.is_stopped():
		is_dashing = false
		body.velocity.x /= 2
	
	# Restore dash ability if touching surface
	if body.is_on_floor() or body.is_on_wall():
		can_dash = true
		if body.is_on_wall():
			is_dashing = false
			dash_cooldown_timer.stop()
			dash_duration_timer.stop()
