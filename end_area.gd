extends Area2D
var next_level: PackedScene
func _process(delta: float) -> void:
	get_tree().paused = false
	# Change to the next scene
	get_tree().change_scene_to_packed(next_level)
	# gets the path of our packed scene resource
	var path = next_level.resource_path
