extends Area2D
var health = 100
var carrotdone = false
var transformationdone = false
var characterx = 0
var charactery = 0
var rng = RandomNumberGenerator.new()
var numx = rng.randf_range(-10.0, 10.0)
var numy = rng.randf_range(-10.0, 10.0)
var time = 0
var end = false

func _on_player_area_area_entered(_area: Area2D) -> void:
	
	if carrotdone == true && transformationdone == false:
		get_node("haylamiNode/haylamiArea/haylamiSprite").play("transform")
		transformationdone = true
		get_node("haylamiNode/haylamiArea").transformationdone = true
		get_node("haylamiDialogue").queue_free()
		get_node("haylamiNode/haylamiArea/Timer").start()

func _process(_delta: float) -> void:
	pass


func _on_haylami_area_done() -> void:
	end = true
