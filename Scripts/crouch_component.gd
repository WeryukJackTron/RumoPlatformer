class_name CrouchComponent
extends Node

@export var crouch_checkR: RayCast2D
@export var crouch_checkL: RayCast2D

var is_crouching: bool = false
var bodyaux: CharacterBody2D

func _physics_process(delta: float) -> void:
	if !crouch_checkR.is_colliding() && !crouch_checkL.is_colliding() && bodyaux != null && is_crouching:
		var aux: CollisionShape2D = bodyaux.get_child(1)
		var aux2: CapsuleShape2D = aux.shape
		aux.position.y = 0
		aux2.height = 30
		is_crouching = false

func handle_crouch(body: CharacterBody2D, want_to_crouch: bool) -> void:
	var aux: CollisionShape2D = body.get_child(1)
	var aux2: CapsuleShape2D = aux.shape
	bodyaux = body
	if body.is_on_floor() && want_to_crouch:
		aux.position.y = 5
		aux2.height = 20
		is_crouching = true
	elif !want_to_crouch && !crouch_checkR.is_colliding() && !crouch_checkL.is_colliding():
		aux.position.y = 0
		aux2.height = 30
		is_crouching = false
