extends CharacterBody2D

# Movement settings
var speed = 200
var jump_velocity = -490
var gravity = 900

var acceleration = 1000
var friction = 1200

@onready var anim = $AnimatedSprite2D

func _physics_process(delta):

	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Variable jump height
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y *= 0.5

	# Get movement input
	var direction = Input.get_axis("ui_left", "ui_right")

	# Smooth movement
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * speed, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction * delta)

	# Move character
	move_and_slide()
   #Detect head hit
	if velocity.y < 0 and $HeadCheck.is_colliding():
		var collider = $HeadCheck.get_collider()
		if collider.has_method("hit"):
			collider.hit()
	# Flip sprite
	if direction > 0:
		anim.flip_h = false
	elif direction < 0:
		anim.flip_h = true

	# Handle animations
	update_animation(direction)

func update_animation(direction):

	if not is_on_floor():
		if velocity.y < 0:
			anim.play("jump")
		else:
			anim.play("fall")
	elif direction != 0:
		anim.play("run")
	else:
		anim.play("idle")

var is_big = false

func grow():
	if not is_big:
		is_big = true
		scale = Vector2(0.95, 0.95)
		$CollisionShape2D.scale = Vector2(0.95, 0.95)

func die():
	GameManager.lose_life()
	# reset size
	is_big = false
	scale = Vector2(0.75, 0.75)
	get_tree().reload_current_scene()
