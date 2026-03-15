class_name AnimationComponent
extends Node

@export_subgroup("Nodes")
@export var sprite: AnimatedSprite2D

func handle_horizonal_flip(move_direction: float) -> void:
	if move_direction == 0:
		return
	sprite.flip_h = false if move_direction > 0 else true

func handle_move_animation(move_direction: float, is_crouching: bool, body: CharacterBody2D) -> void:
	handle_horizonal_flip(move_direction)
	
	if move_direction != 0:
		if !is_crouching:
			sprite.play("walk")
		elif body.velocity.x > 50 || body.velocity.x <-50:
			sprite.play("slide")
		else:
			sprite.play("crouch")
	else:
		if !is_crouching:
			sprite.play("idle")
		else:
			sprite.play("crouch")

func handle_jump_animation(is_jumping: bool, is_falling: bool) -> void:
	if is_jumping:
		sprite.play("jump")
	elif is_falling:
		sprite.play("fall")
