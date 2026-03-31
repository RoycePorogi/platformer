extends Node

var lives = 3
var coins = 0
var current_level = 1
var required_coins = 6

func add_coin():
	coins += 1

func lose_life():
	lives -= 1

	if lives <= 0:
		call_deferred("restart_game")

func restart_game():
	lives = 3
	coins = 0
	current_level = 1
	get_tree().change_scene_to_file("res://level.tscn")

func next_level():
	current_level += 1

	var level_path = "res://Level%d.tscn" % current_level

	if FileAccess.file_exists(level_path):
		get_tree().change_scene_to_file(level_path)
	else:
		# No more levels
		get_tree().change_scene_to_file("res://cutscene.tscn")

func start_game():
	get_tree().change_scene_to_file("res://level.tscn")

func check_level_end():
	if coins >= required_coins:
		# Player succeeded
		get_tree().change_scene_to_file("res://ending_success_cutscene.tscn")
	else:
		# Player failed: play a short "failure" cutscene, then restart
		get_tree().change_scene_to_file("res://CutsceneFail.tscn")
		# Use deferred to restart after the cutscene
		call_deferred("_restart_current_level")
