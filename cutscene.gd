extends Control

@export var lines = [
	"You awaken in a strange land filled with snakes",
	"weird boxes appear with coins and potions...",
    "You must find a way to leave this strange place..."
]


var index = 0

func _ready():
	show_line()

func show_line():
	$"starting cutscene".text = lines[index]
	index += 1

	if index >= lines.size():
		await get_tree().create_timer(2).timeout
		GameManager.start_game()
	else:
		await get_tree().create_timer(2).timeout
		show_line()
