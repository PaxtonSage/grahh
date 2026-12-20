class_name sPlayer extends system

func _init() -> void:
	target = "cPlayer"

func update(_e:entity, c:cPlayer):
	
	if c.menuState == c.menuStates.FOCUSED:
		c.inputDirection.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
		#c.inputDirection.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
		c.inputDirection2.x = int(Input.is_action_pressed("right2")) - int(Input.is_action_pressed("left2"))
		c.inputDirection2.y = int(Input.is_action_pressed("down2")) - int(Input.is_action_pressed("up2"))
		
	if Input.is_action_just_pressed("option"):
		if c.menuState == c.menuStates.OPTION:
			c.menuState = c.menuStates.FOCUSED
		else:
			c.menuState = c.menuStates.OPTION
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	pass
