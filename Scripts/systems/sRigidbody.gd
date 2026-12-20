class_name sRigidbody extends system

func _init() -> void:
	target = "cRigidbody"

func update(e:entity, c:cRigidbody):
	
	if e.hasComponent("cPlayer"):
		var p:cPlayer = e.getComponent("cPlayer")
		if p.menuState == p.menuStates.FOCUSED:
			c.body.apply_central_force(p.inputDirection * c.accelerationSpeed)
			pass
	
