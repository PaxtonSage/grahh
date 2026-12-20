class_name sCharacter extends system

func _init() -> void:
	target = "cCharacter"

func update(e:entity, c:cCharacter):
	c.acceleration = Vector2.ZERO
	if e.hasComponent("cPlayer"):
		var p:cPlayer = e.getComponent("cPlayer")
		if p.menuState == p.menuStates.FOCUSED:
			c.acceleration += p.inputDirection.normalized() * c.accelerationSpeed
	
			if Input.is_action_just_pressed("jump"):
				c.moveState = c.moveStates.JUMPING
				c.body.velocity.y = 0
				c.acceleration += (Vector2.UP*5 + p.inputDirection).normalized() * c.jumpForce
	
	c.acceleration += Globals.grav
	c.body.velocity += c.acceleration
	c.body.velocity *= c.friction

	c.body.move_and_slide()
