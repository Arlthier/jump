extends Area2D

@export var fleeying := false
@export var velocity := 220.0
@export var range := 150.0
@export var rad := 12.0
@export var limite_fall := 2000.0

var x_inicial := 0.0
var fall := 0.0

func _ready():
	x_inicial = position.x

func on_top(body: Node2D) -> bool:
	return body.global_position.y < global_position.y - rad

func _physics_process(delta: float) -> void:

	if fleeying:
		for body in $Detector.get_overlapping_bodies():
			if body.is_in_group("player") and not on_top(body):
				var side = 1.0 if global_position.x >= body.global_position.x else -1.0
				position.x += side * velocity * delta

		$fall.force_raycast_update()
		var ground = $fall.get_collider()
		if ground == null or ground.is_in_group("player"):
			fall = min(fall + 600, 660)
			position.y = fall
		else: 
			fall = 0.0

		if global_position.y > limite_fall:
			queue_free()
			return
	for body in get_overlapping_bodies():
		if body.is_in_group("player") and (not fleeying or on_top(body)):
			body.collect_coin()
			queue_free()
			return
