extends Area2D

@export_file("*.tscn") var next_scene: String
@export var open_texture: Texture2D

var open = false

func _physics_process(_xdelta: float) -> void:
	if get_tree().get_nodes_in_group("Enemy").size() <= 0:
		open = true
		$Icon.texture = open_texture

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and open:
		get_tree().change_scene_to_file(next_scene)
