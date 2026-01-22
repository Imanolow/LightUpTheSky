extends CharacterBody2D


signal health_depleted
var health = 100.0
var speed = 200
var rotation_speed = 1 

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction
	
	%Gun.look_at(get_global_mouse_position())
	var rotation_direction = 0
	if Input.is_action_pressed("move_left"):
		rotation_direction -= 1
	if Input.is_action_pressed("move_right"):
		rotation_direction += 1
	rotation += rotation_speed * rotation_direction * delta
	
	velocity = Vector2(speed, 0).rotated(rotation)
	move_and_slide()

	const DAMAGE_RATE = 2.0
	var overlapping_mobs = %HurtBox.get_overlapping_bodies()
	if overlapping_mobs.size() > 0:
		health -= DAMAGE_RATE * overlapping_mobs.size() * delta
		%ProgressBar.value = health
	if health <= 0.0:
		health_depleted.emit()

	%UIContainer.global_rotation = 0
