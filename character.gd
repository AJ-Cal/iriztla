extends Node2D



func _process(_delta: float) -> void:
	if (get_node("playerCharacter").xpos - get_node("carrot1Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot1Area").position.x) < 10:
		if (get_node("playerCharacter").ypos - get_node("carrot1Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot1Area").position.y) < 10:
			get_node("carrot1Area/carrot1Sprite").texture = load("res://blank.png")
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://one.png")
	
	if (get_node("playerCharacter").xpos - get_node("carrot2Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot2Area").position.x) < 10:
		if (get_node("playerCharacter").ypos - get_node("carrot2Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot2Area").position.y) < 10:
			get_node("carrot2Area/carrot2Sprite").texture = load("res://blank.png")
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://two.png")

	if (get_node("playerCharacter").xpos - get_node("carrot3Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot3Area").position.x) < 10:
		if (get_node("playerCharacter").ypos - get_node("carrot3Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot3Area").position.y) < 10:
			get_node("carrot3Area/carrot3Sprite").texture = load("res://blank.png")
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://three.png")
			
	if (get_node("playerCharacter").xpos - get_node("carrot4Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot4Area").position.x) < 10:
		if (get_node("playerCharacter").ypos - get_node("carrot4Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot4Area").position.y) < 10:
			get_node("carrot4Area/carrot4Sprite").texture = load("res://blank.png")
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://four.png")
			
	if (get_node("playerCharacter").xpos - get_node("carrot5Area").position.x) > -10 && (get_node("playerCharacter").xpos - get_node("carrot5Area").position.x) < 10:
		if (get_node("playerCharacter").ypos - get_node("carrot5Area").position.y) > -10 && (get_node("playerCharacter").ypos - get_node("carrot5Area").position.y) < 10:
			get_node("carrot5Area/carrot5Sprite").texture = load("res://blank.png")
			get_node("playerCharacter/carrot/carrotnum").texture = load("res://five.png")
			get_node("transformationArea/haylamiDialogue/RichTextLabel").text = "Thank you for accepting my request. However, there is an additional thing of which I must inform you..."
			get_node("transformationArea").carrotdone = true
			get_node("playerCharacter").carrotdone = true
