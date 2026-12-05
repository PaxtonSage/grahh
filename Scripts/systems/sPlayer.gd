class_name sPlayer extends system

func _init() -> void:
	target = "cPlayer"

func update(_e:entity, c:cPlayer):
	c.inputDirection.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	c.inputDirection.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	
	c.inputDirection2.x = int(Input.is_action_pressed("right2")) - int(Input.is_action_pressed("left2"))
	c.inputDirection2.y = int(Input.is_action_pressed("down2")) - int(Input.is_action_pressed("up2"))
