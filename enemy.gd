extends CharacterBody2D

const SPEED = 100
const GRAVITY = 1000

var direction = -1
var is_dead = false

func _physics_process(delta):
	if is_dead:
		return

	# Apply gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Update RayCast2D to always point in moving direction
	$WallCheck.target_position.x = 16 * direction

	# Turn at walls
	if $WallCheck.is_colliding():
		direction *= -1
		velocity.x = direction * SPEED

	# Move left/right
	velocity.x = direction * SPEED

	# Flip sprite
	$AnimatedSprite2D.flip_h = direction > 0

	move_and_slide()

func squish():
	if is_dead:
		return

	is_dead = true
	velocity = Vector2.ZERO

	# Squish sprite
	$AnimatedSprite2D.scale.y = 0.3  # replace $Sprite with your sprite node name

	# Disable collisions safely using deferred
	call_deferred("_disable_collisions")

	# Remove enemy after delay
	await get_tree().create_timer(0.3).timeout
	queue_free()


# Helper function called deferred
func _disable_collisions():
	$CollisionShape2D.disabled = true
	$HitBox.monitoring = false
	$StompBox.monitoring = false


# Called when player jumps on top
func _on_stomp_box_body_entered(body):
	if body.is_in_group("player"):
		body.velocity.y = -350  # bounce player
		squish()


# Called when player touches enemy body from side
func _on_hit_box_body_entered(body):
	if is_dead:
		return

	if body.is_in_group("player"):
		# Damage player via GameManager
		GameManager.lose_life()
