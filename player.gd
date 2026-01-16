extends CharacterBody2D

const GRAVITY = 400.0
const WALK_SPEED = 200
var noJumpTime = 5
var startTime = 0

func _physics_process(delta):
	velocity.y += delta * GRAVITY

	if Input.is_action_pressed("left"):
		velocity.x = -WALK_SPEED
		get_node("playerSprite").flip_h = false
		get_node("playerSprite").play("walkLeft")
	elif Input.is_action_pressed("right"):
		velocity.x =  WALK_SPEED
		get_node("playerSprite").flip_h = true
		get_node("playerSprite").play()
	else:
		velocity.x = 0
	if Input.is_action_just_pressed("up"):
		velocity.y = -450
		velocity.y += delta * GRAVITY
	# "move_and_slide" already takes delta time into account.
	move_and_slide()

	
