extends CanvasLayer

@onready var button = $"../RestartButton"

func _ready():
	button.hide()

func died():
	button.show()
