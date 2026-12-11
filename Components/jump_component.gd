class_name JumpComponent extends Node

@export var jump_velocity := -300.0
@export var wall_jump_velocity := 100.0
@export var max_jumps := 2
@onready var jumps := max_jumps

@export_subgroup("Timers")
@export var wall_jump_timer: Timer
@export var jump_buffer_timer: Timer
@export var coyote_timer: Timer # Wait Time: 5 frames / 60 frames per second = 0.08 seconds

var is_rising := false
var is_jumping := false
var was_on_floor := false
var was_on_wall := false

func jump(body: CharacterBody2D):
	jumps -= 1
	is_jumping = true
	body.velocity.y = jump_velocity
	jump_buffer_timer.stop()
	coyote_timer.stop()

func handle_jump(body: CharacterBody2D, jump_pressed: bool, jump_released: bool, look_direction: int, is_dashing: bool) -> void:
	# Stop jumping if body has just hit surface
	if is_jumping and not was_on_floor and not was_on_wall and (body.is_on_floor() or body.is_on_wall()):
		is_jumping = false
		wall_jump_timer.stop()
		jumps = max_jumps
	
	# Jump if body tries to jump off surface during coyote time
	if jump_pressed and not is_dashing and jumps > 0 and (body.is_on_floor() or body.is_on_wall() or not coyote_timer.is_stopped()):
		jump(body)
	
	# Start wall jump timer if body has just jumped off wall
	if jump_pressed and body.is_on_wall():
		body.velocity.x = wall_jump_velocity * -look_direction
		wall_jump_timer.start()
	
	handle_coyote_time(body)
	handle_jump_buffer(body, jump_pressed)
	handle_variable_jump_height(body, jump_released)
	
	is_rising = body.velocity.y < 0 and not body.is_on_floor()
	was_on_floor = body.is_on_floor()
	was_on_wall = body.is_on_wall()

func handle_coyote_time(body: CharacterBody2D) -> void:
	# Start coyote timer if body has just moved off surface
	if not body.is_on_floor() and not body.is_on_wall() and (was_on_floor or was_on_wall) and not is_jumping:
		coyote_timer.start()

func handle_jump_buffer(body: CharacterBody2D, jump_pressed: bool):
	# Start jump buffer timer if body tries to jump while in the air
	if jump_pressed and not body.is_on_floor() and not body.is_on_wall():
		if jumps > 0: 
			jump(body)
		else:
			jump_buffer_timer.start()
	
	# Jump if body touches surface shortly after pressing jump
	if (body.is_on_floor() or body.is_on_wall()) and not jump_buffer_timer.is_stopped():
		jump(body)

func handle_variable_jump_height(body: CharacterBody2D, jump_released: bool) -> void:
	# Start falling if player releadses jump button mid-jump
	if jump_released and is_rising:
		body.velocity.y /= 2
