extends Control

@export var default_ending = [
	"You find an uber to help you escape...",
	"You aproach the uber asking for a ride out of here...",
    "he asks if you have 6 coins..."
]

var index = 0

func _ready():
	show_line()

func show_line():
	$"default_ending".text = default_ending[index]
	index += 1

	if index >= default_ending.size():
		await get_tree().create_timer(2).timeout
		GameManager.start_game()
	else:
		await get_tree().create_timer(2).timeout
		show_line()
