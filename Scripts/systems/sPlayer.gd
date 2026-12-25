class_name sPlayer extends system

func _init() -> void:
	target = "cPlayer"

func update(e:entity, c:cPlayer):
	if Input.is_action_just_pressed("option"):
		c.menuState = c.menuStates.OPTION
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
		
	c.inputDirection = Vector2.ZERO
	c.inputDirection2 = Vector2.ZERO
	if c.menuState == c.menuStates.FOCUSED:
		c.inputDirection.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
		c.inputDirection.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
		c.inputDirection2.x = int(Input.is_action_pressed("right2")) - int(Input.is_action_pressed("left2"))
		c.inputDirection2.y = int(Input.is_action_pressed("down2")) - int(Input.is_action_pressed("up2"))
		
	if e.hasComponent("cCharacter"):
		var b:cCharacter = e.getComponent("cCharacter")
		if c.menuState == c.menuStates.FOCUSED:
			if Input.is_action_just_pressed("jump") and b.body.is_on_floor():
				b.body.velocity.y = 0
				b.acceleration += (Vector2.UP*5 + c.inputDirection).normalized() * b.jumpForce
			
		b.acceleration += c.inputDirection.normalized() * b.accelerationSpeed
		
	elif e.hasComponent("cRigidbody"):
		var b:cRigidbody = e.getComponent("cRigidbody")
		if c.locoLink:
			if Input.is_action_just_pressed("jump") and b.body.get_colliding_bodies():
				b.canJump = false
				b.body.set_axis_velocity(Vector2(0, 1))
				b.body.apply_central_impulse((Vector2.UP*3 + c.inputDirection).normalized() * b.jumpForce)
			
		b.body.apply_central_force(Vector2(c.inputDirection.x, 0).normalized() * b.accelerationSpeed)
	pass
