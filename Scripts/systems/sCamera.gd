class_name sCamera extends system

func _init() -> void:
	target = "cCamera"

func update(e:entity, c:cCamera):
	if c.locked:
		if e.hasComponent("cMovement"):
			var p = e.getComponent("cMovement").body.position
			c.camera.position = c.camera.position.move_toward(p, c.camera.position.distance_to(p)/c.spring)
			#c.camera.position = p
	else:
		if e.hasComponent("cPlayer"):
			var _player = e.getComponent("cPlayer")
