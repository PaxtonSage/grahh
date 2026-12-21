class_name sPlayer extends system

func _init() -> void:
	target = "cPlayer"

func update(e:entity, c:cPlayer):		
	if Input.is_action_just_pressed("option"):
		if c.menuState == c.menuStates.OPTION:
			c.menuState = c.menuStates.FOCUSED
		else:
			c.menuState = c.menuStates.OPTION
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
		
	if c.menuState == c.menuStates.FOCUSED:
		c.inputDirection.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
		c.inputDirection.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
		c.inputDirection2.x = int(Input.is_action_pressed("right2")) - int(Input.is_action_pressed("left2"))
		c.inputDirection2.y = int(Input.is_action_pressed("down2")) - int(Input.is_action_pressed("up2"))
		
		if e.hasComponent("cCharacter"):
			var b = e.getComponent("cCharacter")
			if Input.is_action_just_pressed("jump"):
				b.body.velocity.y = 0
				b.acceleration += (Vector2.UP*5 + c.inputDirection).normalized() * b.jumpForce
				
			b.acceleration += c.inputDirection.normalized() * b.accelerationSpeed
			
		elif e.hasComponent("cRigidbody"):
			var b:cRigidbody = e.getComponent("cRigidbody")
			if Input.is_action_just_pressed("jump"):
				#b.body.set_axis_velocity(Vector2(0, 1))
				b.body.apply_central_impulse(Vector2.UP * b.jumpForce)
				
			b.body.apply_central_force(c.inputDirection.normalized() * b.accelerationSpeed)
	pass
