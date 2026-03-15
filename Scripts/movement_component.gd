class_name MovementComponent
extends Node

@export_subgroup("Settings")
@export var maxSpeed: float = 100
@export var ground_accel_speed: float = 6.0
@export var ground_decel_speed: float = 8.0
@export var air_accel_speed: float = 10.0
@export var air_decel_speed: float = 3.0
@export var slide_decel_speed: float = 1.0

var speed: float = maxSpeed

func handle_horizontal_movement(body: CharacterBody2D, direction: float, wants_to_slide: bool, wants_to_sprint: bool) -> void:
	var velocity_change_speed: float = 0.0
	if body.is_on_floor() && !wants_to_slide:
		speed = maxSpeed if !wants_to_sprint else maxSpeed * 2
		velocity_change_speed = ground_accel_speed if direction != 0 else ground_decel_speed
	elif wants_to_slide:
		if body.velocity.x > 50 || body.velocity.x < -50:
			velocity_change_speed = slide_decel_speed
			direction = 0
		else:
			speed = maxSpeed/2
			velocity_change_speed = ground_accel_speed if direction != 0 else ground_decel_speed
	else:
		velocity_change_speed = air_accel_speed if direction != 0 else air_decel_speed
	body.velocity.x = move_toward(body.velocity.x, direction * speed, velocity_change_speed)
