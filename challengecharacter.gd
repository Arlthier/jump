extends CharacterBody2D

const GRAVITY: int = 1500
const MAX_VEL: int = 700
const FLAP_SPEED: int = -400
var flying: bool = false
var falling: bool = false
const START_POS = Vector2(100, 400)
var color_state = "blue"
signal respawned
var health: int = 10
func _ready():
	reset()
func reset():
	falling = false
	flying = false
	position = START_POS
	set_rotation(0)
	$AnimatedSprite2D.play("bludle")

func respawn():
	
	self.global_position = Vector2(0, 0)

func _physics_process(delta):
	# Gravidade
	if flying or falling:
		velocity.y += GRAVITY * delta

	# Limite de velocidade de queda
	if velocity.y > MAX_VEL:
		velocity.y = MAX_VEL

	# Movimentação horizontal
	if Input.is_action_pressed("ui_right"):
		velocity.x = 200
		$AnimatedSprite2D.flip_h = false

	elif Input.is_action_pressed("ui_left"):
		velocity.x = -200
		$AnimatedSprite2D.flip_h = true

	else:
		velocity.x = 0

	# Pulo
	if Input.is_action_just_pressed("ui_up") and not falling:

		flying = true
		velocity.y = FLAP_SPEED

		# Alternar cor
		if color_state == "blue":
			color_state = "orange"
		else:
			color_state = "blue"

		# Atualizar cor dos canos/plataformas
		for p in get_tree().get_nodes_in_group("platform"):
			p.set_color(color_state)

	move_and_slide()

	# Animações
	var current = ""

	if color_state == "blue":
		if abs(velocity.x) > 0:
			current = "bluani"
		else:
			current = "bludle"
	else:
		if abs(velocity.x) > 0:
			current = "oraani"
		else:
			current = "oradle"

	if $AnimatedSprite2D.animation != current:
			$AnimatedSprite2D.play(current)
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
