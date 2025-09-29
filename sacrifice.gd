extends Area2D

@export_file("*.tscn") var next_scene: String
var doggovar = Global.doggovar

func _physics_process(_delta: float) -> void:
		if get_tree().get_nodes_in_group("Enemy").size() == 0:
			$Label.show()
		if Input.is_action_just_pressed("tame") and get_tree().get_nodes_in_group("Enemy").size() == 0 and doggovar != 0:
			
			var bodies = self.get_overlapping_bodies()
			print("action_was_pressed")
			for body in bodies:
				print(body.name)
				if body.name == "Player":
					doggovar += 1
					Global.doggovar += 1
					
					await get_tree().create_timer(5).timeout
					get_tree().change_scene_to_file("res://GG_screen.tscn")
	
		if get_tree().get_nodes_in_group("Enemy").size() == 0 and doggovar == 0:
			await get_tree().create_timer(3).timeout
			get_tree().change_scene_to_file("res://GG_screen.tscn")
