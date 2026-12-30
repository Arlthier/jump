extends StaticBody2D

@export_enum("blue", "orange") var platform_color: String = "blue"
@export var changeable := false

var blue_texture = preload("res://blue.png")
var orange_texture = preload("res://oran.png")

func _ready():
	update_visual()

func set_color(player_color):

	if changeable:
		if platform_color == "blue":
			platform_color = "orange"
		else:
			platform_color = "blue"

		update_visual()

func update_visual():
	if platform_color == "blue":
		$Sprite2D.texture = blue_texture
	else:
		$Sprite2D.texture = orange_texture

func get_platform_color():
	return platform_color
