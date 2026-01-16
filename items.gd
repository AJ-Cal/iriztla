extends Node2D

var ranx = 1160
var rany = 2390
var c1 = true
var c2 = true
var c3 = true
var c4 = true
var c5 = true
var cnum = 0

func _process(_delta: float) -> void:
	if get_node("transformationArea").end == false:
		if c1 == true:
			if (get_node("playerCharacter").xpos - get_node("carrot1Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot1Area").position.x) < 10:
				if (get_node("playerCharacter").ypos - get_node("carrot1Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot1Area").position.y) < 10:
					c1 = false
					cnum += 1
					get_node("carrot1Area").queue_free()
				
		if c2 == true:
			if (get_node("playerCharacter").xpos - get_node("carrot2Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot2Area").position.x) < 10:
				if (get_node("playerCharacter").ypos - get_node("carrot2Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot2Area").position.y) < 10:
					c2 = false
					cnum += 1
					get_node("carrot2Area").queue_free()
		
		if c3 == true:
			if (get_node("playerCharacter").xpos - get_node("carrot3Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot3Area").position.x) < 10:
				if (get_node("playerCharacter").ypos - get_node("carrot3Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot3Area").position.y) < 10:
					c3 = false
					cnum += 1
					get_node("carrot3Area").queue_free()
		
		if c4 == true:		
			if (get_node("playerCharacter").xpos - get_node("carrot4Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot4Area").position.x) < 10:
				if (get_node("playerCharacter").ypos - get_node("carrot4Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot4Area").position.y) < 10:
					c4 = false
					cnum += 1
					get_node("carrot4Area").queue_free()
					
		if c5 == true:
			if (get_node("playerCharacter").xpos - get_node("carrot5Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot5Area").position.x) < 10:
				if (get_node("playerCharacter").ypos - get_node("carrot5Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot5Area").position.y) < 10:
					c5 = false
					cnum += 1
					get_node("carrot5Area").queue_free()
		if cnum == 1:
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://one.png")
		if cnum == 2:
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://two.png")
		if cnum == 3:
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://three.png")
		if cnum == 4:
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://four.png")
		if cnum == 5:
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://five.png")
			get_node("transformationArea").carrotdone = true
			get_node("playerCharacter").carrotdone = true
		
		if Input.is_action_pressed("fire"):
			get_node("projectile").position.x = get_node("playerCharacter").xpos
			get_node("projectile").position.y = get_node("playerCharacter").ypos
		
			get_node("projectile").visible = true
			if get_node("playerCharacter").velocity.x > 0:
				get_node("projectile").direction = 1
			if get_node("playerCharacter").velocity.x < 0:
				get_node("projectile").direction = -1
			
		
		if get_node("transformationArea").transformationdone == true:
			if (get_node("transformationArea").position.x - ranx > -20) && (get_node("transformationArea").position.x - ranx < 20):
				ranx = get_node("transformationArea/haylamiNode/haylamiArea").rng.randi_range(700, 1700)
			if (get_node("transformationArea").position.y - rany > -20) && (get_node("transformationArea").position.y - rany < 20):
				rany = get_node("transformationArea/haylamiNode/haylamiArea").rng.randi_range(1891, 2491)
			if get_node("transformationArea").position.x > ranx:
				get_node("transformationArea").position.x -= 3
			if get_node("transformationArea").position.x < ranx:
				get_node("transformationArea").position.x += 3
			if get_node("transformationArea").position.y > rany:
				get_node("transformationArea").position.y -= 3
			if get_node("transformationArea").position.y < rany:
				get_node("transformationArea").position.y += 3
		if get_node("transformationArea/haylamiNode/haylamiArea").end == true:
			queue_free()
