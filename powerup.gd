extends CharacterBody2D

const SPEED = 80
const GRAVITY = 1000

var direction = 1

func _physics_process(delta):

	# Apply gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Move sideways
	velocity.x = SPEED * direction

	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if body.has_method("grow"):  # safer
			body.grow()
		queue_free()
