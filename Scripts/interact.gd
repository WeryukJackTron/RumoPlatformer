extends Area2D

@export var interactable_object: String
@export var interact_clue: Sprite2D

var inside_area: bool = false

func _ready() -> void:
	inside_area = false

func _input(event: InputEvent) -> void:
	if event.is_pressed() && event.is_action("interact"):
		if get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).visible && !inside_area:
			get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).visible = false
			if interactable_object == "VideoStreamPlayer":
				if get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).is_playing():
					get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).stop()
		elif inside_area:
			get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).visible = !get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).visible
			if interactable_object == "VideoStreamPlayer":
				if get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).is_playing():
					get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).stop()
				else:
					get_parent().get_parent().get_parent().get_parent().get_child(1).get_node(interactable_object).play()


func _on_body_entered(body: Node2D) -> void:
	if body.global_position.x > 0:
		inside_area = true
		body.node_string = interactable_object
		if interact_clue != null:
			interact_clue.visible = true


func _on_body_exited(body: Node2D) -> void:
	inside_area = false
	if interact_clue != null:
		interact_clue.visible = false
