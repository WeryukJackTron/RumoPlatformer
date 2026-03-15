extends CharacterBody2D

@export_subgroup("Nodes")
@export var gravity_component: GravityComponent
@export var input_component: InputComponent
@export var movement_component: MovementComponent
@export var animation_component: AnimationComponent
@export var jump_component: AdvancedJumpComponent
@export var crouch_component: CrouchComponent

var node_string: String = ""

func _physics_process(delta: float) -> void:
	var finded = false
	for i in get_parent().get_parent().get_parent().get_parent().get_child(1).get_children():
		if i.name == node_string:
			finded = true
	if finded:
		if get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(node_string).visible:
			return
	
	gravity_component.handle_gravity(self, delta)
	crouch_component.handle_crouch(self, input_component.get_crouch())
	animation_component.handle_move_animation(input_component.input_horizontal, crouch_component.is_crouching, self)
	movement_component.handle_horizontal_movement(self, input_component.input_horizontal, crouch_component.is_crouching, input_component.get_sprint())
	jump_component.handle_jump(self, input_component.get_jump_input(), input_component.get_jump_input_released())
	animation_component.handle_jump_animation(jump_component.is_going_up, gravity_component.is_falling)
	
	move_and_slide()
