extends StaticBody2D

@export var coin_scene : PackedScene
@export var power_scene : PackedScene

var used = false

func _ready():
	randomize()


func _on_hit_detector_body_entered(body):
	if used:
		return
	if not body.is_in_group("player"):
		return

	# Check player is below the box
	if body.global_position.y > global_position.y + 8:
		# Defer the hit() call to avoid physics flush errors
		call_deferred("hit")


func hit():
	if used:
		return
	used = true

	# Disable HitDetector so it won't trigger again (deferred)
	call_deferred("_disable_hit_detector")

	# Randomly choose coin or powerup (defer adding them too, to be safe)
	call_deferred("_spawn_reward")


	# Optional: change sprite to used state


	# Optional: bounce animation
	bounce_box()


# Deferred function to disable HitDetector safely
func _disable_hit_detector():
	$HitDetector.monitoring = false


# Deferred function to spawn coin or powerup safely
# Deferred function to spawn coin or powerup safely
func _spawn_reward():
	var rand = randi() % 100  # gives 0-99
	
	if rand < 70 and coin_scene:  # 70% chance for coin
		var coin = coin_scene.instantiate()
		coin.global_position = global_position
		get_parent().add_child(coin)
	elif power_scene:  # remaining ~30% for powerup
		var power = power_scene.instantiate()
		power.global_position = global_position
		get_parent().add_child(power)


func bounce_box():
	var tween = get_tree().create_tween()
	tween.tween_property(self, "position:y", position.y - 8, 0.05).as_relative()
	tween.tween_property(self, "position:y", position.y, 0.05).as_relative()
