class_name VelocityComponent
extends Node

@export var movement_data: PlayerMovementData

var velocity: Vector2 = Vector2.ZERO


func accelerate_in_direction(direction: Vector2, delta: float) -> void:
	var target_speed: float = movement_data.walk_speed
	velocity = velocity.move_toward(direction * target_speed, movement_data.acceleration * delta)


func apply_friction(delta: float) -> void:
	velocity = velocity.move_toward(Vector2.ZERO, movement_data.friction * delta)


func apply_gravity(delta: float) -> void:
	var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
	velocity.y += gravity * movement_data.gravity_scale * delta


func apply_jump() -> void:
	velocity.y = movement_data.jump_force
