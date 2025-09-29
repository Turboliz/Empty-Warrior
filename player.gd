extends CharacterBody2D

var speed = 900.0
const JUMP_VELOCITY = -1500.0
var max_health = 10
var health = max_health
var damage_cooldown = 1.0

func _ready() -> void:
	health = Global.health

func _physics_process(delta: float) -> void:
	damage_cooldown -= delta
	$ProgressBar.value = health
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	%Attack.visible = Input.is_action_pressed("attack")
	if Input.is_action_just_pressed("attack") and %Attack/Area2D.has_overlapping_bodies():
		for body: Node2D in %Attack/Area2D.get_overlapping_bodies():
			if body.is_in_group("Enemy"):
				body.health -= 1
				if body.health <= 0:
					body.queue_free()
				break
		

	
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	if abs(velocity.x) > 0.01:
		if velocity.x < 0:
			$Sprite2D.flip_h = true
			%Attack.scale.x = -0.13
		else:
			$Sprite2D.flip_h = false
			%Attack.scale.x = 0.13

	move_and_slide()
	
func take_damage(damage):
	if damage_cooldown < 0:
		health -= damage
		Global.health -= damage
		damage_cooldown = 0.5
		if health <= 0:
			get_tree().quit()
		
		print(health)
