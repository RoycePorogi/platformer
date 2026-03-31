extends Area2D
var required_coins = 6
var coins = 0

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		# Deferred scene change avoids the physics callback issue
		call_deferred("change_scene")

func change_scene():
	get_tree().change_scene_to_file("res://default_ending_cutscene.tscn")

func check_level_end():
	if coins >= required_coins:
		# Player succeeded
		get_tree().change_scene_to_file("res://ending_success_cutscene.tscn")
	else:
		# Player failed: play a short "failure" cutscene, then restart
		get_tree().change_scene_to_file("res://CutsceneFail.tscn")
		# Use deferred to restart after the cutscene
		call_deferred("_restart_current_level")
