extends CharacterBody2D

const GRAVITY = 400.0
const WALK_SPEED = 200
var noJumpTime = 5
var startTime = 0
var health = 3
var carrot = 0
var xpos = position.x
var ypos = position.y
var carrotdone = false

@export var speed = 400

func get_input():
	var _input_direction = Input.get_vector("left", "right", "up", "down")

func _on_health_1_animation_finished() -> void:
		health = health - 1

func _physics_process(delta):
	xpos = position.x
	ypos = position.y
	velocity.y += delta * GRAVITY
	if Input.is_action_pressed("left"):
		velocity.x = -WALK_SPEED
		get_node("playerSprite").flip_h = false
		get_node("playerSprite").play()
	elif Input.is_action_pressed("right"):
		velocity.x =  WALK_SPEED
		get_node("playerSprite").flip_h = true
		get_node("playerSprite").play()
	else:
		velocity.x = 0
		get_node("playerSprite").stop()
	if Input.is_action_just_pressed("up"):
		velocity.y = -450
		velocity.y += delta * GRAVITY
	move_and_slide()


func _on_haylami_area_body_entered(_body: CharacterBody2D) -> void:
	health = health - 1
	if health == 2:
		get_node("health2/AnimationPlayer").play("damage")
	if health == 1:
		get_node("health1/AnimationPlayer").play("damage")
	if health == 0:
		get_node("health3/AnimationPlayer").play("damage")
		get_tree().quit()
