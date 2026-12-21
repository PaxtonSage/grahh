class_name sRigidbody extends system

func _init() -> void:
	target = "cRigidbody"

func update(_e:entity, c:cRigidbody):	
	c.body.apply_central_force(Globals.grav)
