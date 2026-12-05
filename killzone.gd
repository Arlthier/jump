extends Area2D

@onready var timer = $Timer

signal player_died
func _on_body_entered(body):
 timer.start()
 player_died.emit()
func _on_timer_timeout():
 get_tree().reload_current_scene()
