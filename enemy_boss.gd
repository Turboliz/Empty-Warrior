extends CharacterBody2D

var player
var speed := 1000
var gravity := 500
var direction := 1
var max_health = 8
var health = max_health
var damage = 2


func _physics_process(delta):
	$ProgressBar.value = health
	player =  get_tree().get_first_node_in_group("player")
	if is_on_wall():
		direction *= -1
	
		if $Sprite2D:
			$Sprite2D.flip_h = direction > 0
	
	velocity.y += gravity * delta
	velocity.x = speed * direction
	
	move_and_slide()
	
	var dist_to_player = player.position - position
	if dist_to_player.length() < 250:
		player.take_damage(damage)
