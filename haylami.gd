extends Area2D
var health = 100
var transformationdone = false
var characterx = 0
var charactery = 0
var rng = RandomNumberGenerator.new()
var numx = rng.randf_range(-10.0, 10.0)
var numy = rng.randf_range(-10.0, 10.0)
var time = 0
signal takedamage
signal done
var end = false
func _on_projectile_area_entered(_area: Area2D) -> void:
	emit_signal("takedamage")
	#numx = rng.randf_range(1100, 1500)
	#numy = rng.randf_range(2350, 2500)
	#position.x = rng.randi_range(1191, 1391)
	#position.y = rng.randi_range(2491, 2391)
	#position.x += 10
func _on_projectile_haylamidamage() -> void:
	if transformationdone == true:
		visible = true
		health -= 1

func _process(delta: float) -> void:
	if health == 0:
		end = true
		get_node("TileMapLayer").visible = true
		emit_signal("done")
		queue_free()
			#position.x = numx
			#position.y = numy
