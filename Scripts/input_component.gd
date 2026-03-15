class_name InputComponent
extends Node

var input_horizontal: float = 0.0
var sprint = false
var crouch = false

func _process(delta: float) -> void:
	input_horizontal = Input.get_axis("move_left","move_right")
	if !sprint && Input.is_action_just_pressed("sprint"):
		sprint = true
	elif sprint && Input.is_action_just_released("sprint"):
		sprint = false
	if !crouch && Input.is_action_just_pressed("crouch"):
		crouch = true
	elif crouch && Input.is_action_just_released("crouch"):
		crouch = false

func get_jump_input() -> bool:
	return Input.is_action_just_pressed("jump")

func get_jump_input_released() -> bool:
	return Input.is_action_just_released("jump")

func get_crouch() -> bool:
	return crouch

func get_sprint() -> bool:
	return sprint
