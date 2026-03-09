class_name Player
extends CharacterBody2D

@onready var velocity_component: VelocityComponent = $VelocityComponent


func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	_handle_jump()
	_handle_movement(delta)

	velocity = velocity_component.velocity
	move_and_slide()
	velocity_component.velocity = velocity


func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity_component.apply_gravity(delta)


func _handle_jump() -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity_component.apply_jump()


func _handle_movement(delta: float) -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	if direction != 0.0:
		velocity_component.accelerate_in_direction(Vector2(direction, 0.0), delta)
	else:
		velocity_component.apply_friction(delta)
