extends Control

@export var end_lines = [
	"Ok get in I'll take you where you need to go...",
]

var index = 0

func _ready():
	show_line()

func show_line():
	$"ending success cutscene".text = end_lines[index]
	index += 1

	if index >= end_lines.size():
		await get_tree().create_timer(2).timeout
		GameManager.start_game()
	else:
		await get_tree().create_timer(2).timeout
		show_line()
