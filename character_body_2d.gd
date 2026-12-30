extends CharacterBody2D

var color_state = "blue"
var grav = 10
var coin := 0
signal coin_collected
signal respawned
var health := 10
func _ready():
	$AnimatedSprite2D.play("bludle")

func respawn():
	
	self.global_position = Vector2(0, 0)

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity.y += grav

	if Input.is_action_pressed("ui_right"):
		velocity.x = 200
		$AnimatedSprite2D.flip_h = false
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -200
		$AnimatedSprite2D.flip_h = true
	else:
		velocity.x = 0

	if is_on_floor() and Input.is_action_just_pressed("Jump"):
		velocity.y = -300

		if color_state == "blue":
			color_state = "orange"
		else:
			color_state = "blue"

		for p in get_tree().get_nodes_in_group("platform"):
			p.set_color(color_state)

	move_and_slide()

	if abs(velocity.x) > 0:
		if color_state == "blue":
			$AnimatedSprite2D.play("bluani")
		else:
			$AnimatedSprite2D.play("oraani")
	else:
		if color_state == "blue":
			$AnimatedSprite2D.play("bludle")
		else:
			$AnimatedSprite2D.play("oradle")

	# morte
	for i in get_slide_collision_count():
		var c = get_slide_collision(i)
		var obj = c.get_collider()
		if c.get_normal().y < -0.7 and obj.is_in_group("platform"):
			if obj.get_platform_color() != color_state:
				die()
				return

func die():
	velocity = Vector2.ZERO
	set_physics_process(false)
	get_node("../UI/CanvasLayer").died()

func take_damage(damage: int):
	health -= damage
	
	if health <= 0:
		respawned.emit()

func _input(event):
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()

func collect_coin() -> void:
	coin += 1
	coin_collected.emit()
