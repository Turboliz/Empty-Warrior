extends Area2D

var doggovar = 0

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("tame"):
		var bodies = self.get_overlapping_bodies()
		print("action_was_pressed")
		for body in bodies:
			print(body.name)
			if body.name == "Player":
				doggovar += 1
				Global.doggovar += 1
				print(doggovar)
				$".".queue_free()
