extends CharacterBody2D

const SPEED = 100
const GRAVITY = 1000

var direction = -1
var is_dead = false

var facing = 1
func _physics_process(delta):
	velocity.y += GRAVITY * delta
	velocity.x = facing * SPEED
	$AnimatedSprite2D.flip_h = velocity.x > 0
	move_and_slide()
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().name == "Player":
			collision.get_collider()
		if collision.get_normal().x != 0:
			facing = sign(collision.get_normal().x)
			velocity.y = -100
	if position.y > 10000:
		queue_free()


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
