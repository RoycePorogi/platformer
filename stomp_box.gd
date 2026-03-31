extends Area2D

@onready var enemy = get_parent()

func _on_body_entered(body):

	if body.is_in_group("player"):

		# Player bounces upward
		body.velocity.y = -300

		# Squish enemy
		enemy.squish()
