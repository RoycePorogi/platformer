extends Control

@export var failure_lines = [
	"You don't even have 6 coins get out of here...",
	"Your wasting my time no coins no business..."
]

var index = 0

func _ready():
	show_line()

func show_line():
	$"failure".text = failure_lines[index]
	index += 1

	if index >= failure_lines.size():
		await get_tree().create_timer(2).timeout
		GameManager.start_game()
	else:
		await get_tree().create_timer(2).timeout
		show_line()
