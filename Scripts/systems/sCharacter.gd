class_name sCharacter extends system

func _init() -> void:
	target = "cCharacter"

func update(_e:entity, c:cCharacter):
	c.acceleration = Vector2.ZERO
	
	c.acceleration += Globals.grav
	c.body.velocity += c.acceleration
	c.body.velocity *= c.friction

	c.body.move_and_slide()
