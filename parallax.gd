extends Sprite2D

func _physics_process(delta: float) -> void:
	global_position = lerp(global_position, get_parent().global_position, delta * 2)
