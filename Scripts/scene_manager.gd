class_name SceneManager
extends Node2D

@export var image_array: Array[TextureRect]
@export var ball_video: VideoStreamPlayer

var level = preload("res://Scenes/level_2.tscn").instantiate()

func _ready() -> void:
	var scaleX = 0.35*DisplayServer.screen_get_size().x/2560
	var scaleY = 0.35*DisplayServer.screen_get_size().y/1600
	var positionScreen = Vector2(DisplayServer.screen_get_size().x/5, DisplayServer.screen_get_size().y/5000)
	for i in image_array:
		i.global_position = positionScreen
		i.scale.x = scaleX
		i.scale.y = scaleY
	ball_video.scale = Vector2(DisplayServer.screen_get_size().x/ball_video.size.x, DisplayServer.screen_get_size().y/ball_video.size.y)

func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_in":
		var auxnode = get_child(0).get_child(0).get_child(0)
		get_child(0).get_child(0).remove_child(auxnode)
		auxnode.call_deferred("free")
		get_child(0).get_child(0).add_child(level)
		$"%FadeAnimationPlayer".play("fade_out")
