class_name AdvancedJumpComponent
extends Node

@export_subgroup("Nodes")
@export var jump_buffer_timer: Timer
@export var coyote_timer: Timer
@export var wall_checkR: RayCast2D
@export var wall_checkL: RayCast2D

@export_subgroup("Settings")
@export var jump_velocity: float = -350.0

var is_going_up: bool = false
var is_jumping: bool = false
var last_frame_on_floor: bool = false

func has_just_landed(body: CharacterBody2D) -> bool:
	return body.is_on_floor() && !last_frame_on_floor && is_jumping

func is_allowed_to_jump(body: CharacterBody2D, want_to_jump: bool) -> bool:
	return want_to_jump && (body.is_on_floor() || !coyote_timer.is_stopped() || wall_checkL.is_colliding() || wall_checkR.is_colliding())

func handle_jump(body: CharacterBody2D, want_to_jump: bool, jump_released: bool) -> void:
	if has_just_landed(body):
		is_jumping = false
	if is_allowed_to_jump(body, want_to_jump):
		jump(body)
	
	handle_coyote_time(body)
	handle_jump_buffer(body, want_to_jump)
	handle_variable_jump_height(body, jump_released)
	
	is_going_up = body.velocity.y < 0 && !body.is_on_floor()
	last_frame_on_floor = body.is_on_floor()

func handle_variable_jump_height(body: CharacterBody2D, jump_released: bool) -> void:
	if jump_released && is_going_up:
		body.velocity.y = 0

func jump(body: CharacterBody2D) -> void:
	body.velocity.y = jump_velocity
	if (wall_checkL.is_colliding() || wall_checkR.is_colliding()) && !body.is_on_floor():
		body.velocity.x = (jump_velocity/1.5) * -body.get_wall_normal().x
		var aux: AnimatedSprite2D = body.get_child(0)
		aux.flip_h = !aux.flip_h
	jump_buffer_timer.stop()
	is_jumping = true
	coyote_timer.stop()

func handle_jump_buffer(body: CharacterBody2D, want_to_jump: bool) -> void:
	if want_to_jump && !body.is_on_floor():
		jump_buffer_timer.start()
		
	if body.is_on_floor() && !jump_buffer_timer.is_stopped():
		jump(body)

func has_just_stepped_off_ledge(body: CharacterBody2D) -> bool:
	return !body.is_on_floor() && last_frame_on_floor && !is_jumping

func handle_coyote_time(body: CharacterBody2D) -> void:
	if has_just_stepped_off_ledge(body):
		coyote_timer.start()
	
	if !coyote_timer.is_stopped() && !is_jumping:
		body.velocity.y = 0
