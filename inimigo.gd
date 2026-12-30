extends CharacterBody2D

@export var speed := 60.0
@export var forward := 30.0
var dir := 1.0

func _ready():
	$hitbox.body_entered.connect(_on_hitbox_body_entered)
	$board.target_position = Vector2(0, 45)

func _physics_process(delta: float) -> void:
	velocity.y += 10
	velocity.x = dir * speed
	move_and_slide()

	if is_on_floor():
		if is_on_wall():
			dir = signf(get_wall_normal().x)

		$board.position = Vector2(forward * dir, 0)
		$board.force_raycast_update()

		if not $board.is_colliding():
			dir = -dir

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.die()
