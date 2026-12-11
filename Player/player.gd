extends CharacterBody2D

@export_subgroup("Physics Components")
@export var gravity_component: GravityComponent
@export var input_component: InputComponent
@export var movement_component: MovementComponent
@export var jump_component: JumpComponent
@export var dash_component: DashComponent

@export_subgroup("Effects Components")
@export var animation_component: AnimationComponent

func _process(_delta: float) -> void:
	input_component.handle_input()

func _physics_process(delta: float) -> void:
	# Physics
	gravity_component.handle_gravity(self, dash_component.is_dashing, delta)
	movement_component.handle_horizontal_movement(self, input_component.horizontal_input)
	jump_component.handle_jump(self, 
		input_component.get_jump_input_pressed(), 
		input_component.get_jump_input_released(), 
		input_component.look_direction,
		dash_component.is_dashing)
	dash_component.handle_dash(self, 
		input_component.get_dash_input_pressed(),
		input_component.look_direction)
	
	# Effects
	#animation_component.handle_move_animation(input_component.horizontal_input)
	#animation_component.handle_jump_animation(jump_component.is_jumping, gravity_component.is_falling)

	move_and_slide()
