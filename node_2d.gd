extends Node2D

@onready var marker_2d: Marker2D = $Marker2D

@export_file("*.tscn") var next_scene_path: String

var total_coin = 0

func _ready() -> void:
	total_coin = get_tree().get_nodes_in_group("coin").size()

	for player in get_tree().get_nodes_in_group("player"):
		player.respawned.connect(_on_player_respawned.bind(player))
		player.coin_collected.connect(_on_coin_collected.bind(player))


func _on_coin_collected(player):
	if player.coin >= total_coin and total_coin > 0:
		get_tree().change_scene_to_file("res://fase2.tscn")


func _on_player_respawned(player):
	player.global_position = marker_2d.global_position


func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
