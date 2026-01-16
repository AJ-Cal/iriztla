extends Area2D

var speed = 750
var direction = 1
var xpos = 0.0
signal haylamidamage

func _physics_process(delta):
	if direction == 1:
		position += transform.x * speed * delta
	if direction == -1:
		position -= transform.x * speed * delta

func _on_haylami_area_takedamage() -> void:
	emit_signal("haylamidamage")
