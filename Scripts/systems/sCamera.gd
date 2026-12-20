class_name sCamera extends system

func _init() -> void:
	target = "cCamera"

func update(e:entity, c:cCamera):
	if c.locked:
		if e.hasComponent("cCharacter"):
			var p = e.getComponent("cCharacter").body.position
			c.camera.position = c.camera.position.move_toward(p, c.camera.position.distance_to(p)/c.spring)
			#c.camera.position = p
		elif e.hasComponent("cRigidbody"):
			var p = e.getComponent("cRigidbody").body.position
			c.camera.position = c.camera.position.move_toward(p, c.camera.position.distance_to(p)/c.spring)
	else:
		if e.hasComponent("cPlayer"):
			var _player = e.getComponent("cPlayer")
