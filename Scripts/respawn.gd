extends Area2D

@export_subgroup("Settings")
@export var spawn_point: Marker2D
@export var next_level: bool = false


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Rumo":
		if !next_level:
			body.global_position = spawn_point.global_position
		else:
			print(get_parent().get_parent().get_parent().get_parent().get_child(1).name)
			get_parent().get_parent().get_parent().get_parent().get_child(1).get_node("%FadeAnimationPlayer").play("fade_in")
