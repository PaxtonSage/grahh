class_name sMovement extends system

func _init() -> void:
	target = "cMovement"

func update(e:entity, c:cMovement):
		c.acceleration = Vector2.ZERO
		if e.hasComponent("cPlayer"):
			var player = e.getComponent("cPlayer")
			c.acceleration += player.inputDirection.normalized() * c.accelerationSpeed
		c.body.velocity += c.acceleration
		c.body.velocity *= c.friction

		c.body.move_and_slide()
