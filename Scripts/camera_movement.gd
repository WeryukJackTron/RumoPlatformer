extends Camera2D

@export var player: CharacterBody2D

var cam_pos: Vector2

func _ready() -> void:
	get_parent().get_parent().get_parent().scale.x = (DisplayServer.screen_get_size().x / get_parent().get_parent().get_parent().size.x) + 0.1
	get_parent().get_parent().get_parent().scale.y = (DisplayServer.screen_get_size().y / get_parent().get_parent().get_parent().size.y) + 0.1

func _physics_process(delta: float) -> void:
	cam_pos = cam_pos.lerp(player.global_position, delta * 3)
	
	if cam_pos.round().x < 160:
		cam_pos.x = 160
	
	var subpixel_offset = cam_pos.round() - cam_pos
	
	get_parent().get_parent().get_parent().material.set_shader_parameter("cam_offset", subpixel_offset)
	
	global_position = cam_pos.round()
