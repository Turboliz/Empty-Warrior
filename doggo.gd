extends CharacterBody2D

var player
var enemy
var speed := 600
var gravity := 500
var direction := 1
var max_health = 10
var health = max_health
var damage = 2
var doggovar = Global.doggovar
var damage_cooldown = 1
var dead_texture = preload("res://DayDream Dead_Doggo.png")
var can_hit = true

func _ready() -> void:
	health = Global.doggo_health

func _physics_process(delta):
	
	doggovar = Global.doggovar
	$ProgressBar3.value = health
	enemy =  get_tree().get_first_node_in_group("Enemy")
	player = get_tree().get_first_node_in_group("player")
	var vec_to_player = player.position - position
	
	
	
	
	if Global.doggo_health < 1:
		$".".queue_free()
	
	
	
	if $Sprite2D:
			$Sprite2D.flip_h = direction > 0
	if not is_on_floor():
		velocity += get_gravity() * delta
	


	if doggovar == 1 and get_tree().get_nodes_in_group("Enemy").size() >= 1:
		
		
		damage_cooldown -= delta
		var vec_to_enemy = enemy.position - position
		var target_direction = vec_to_enemy.normalized()
		var dist_to_enemy = vec_to_enemy.length()
		velocity.x = target_direction.x * speed
		velocity.y = gravity
		move_and_slide()
		if dist_to_enemy < 250 and can_hit:
			can_hit = false
			enemy.health -= 1
			if enemy.health <= 0:
					enemy.queue_free()
			await get_tree().create_timer(0.5).timeout
			can_hit = true
		if abs(vec_to_player.x) > 1000:
			position.x = player.position.x + 200
			position.y = player.position.y - 200
		
			print(abs(vec_to_player.y))
		
		if dist_to_enemy < 150 and can_hit:
			can_hit = false
			health -= 1
			Global.doggo_health -= 1
			await get_tree().create_timer(0.5).timeout
			can_hit = true
			if health < 1:
				$".".queue_free()
				doggovar = 0 
		
	if doggovar == 1 and get_tree().get_nodes_in_group("Enemy").size() == 0:
			velocity.y += gravity * delta
			velocity.x = speed * direction
			
			move_and_slide()
	


	if doggovar == 2:
		$ProgressBar3.value = 0
		$Sprite2D.texture = dead_texture
		
		pass
