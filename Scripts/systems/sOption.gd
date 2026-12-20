class_name sOption extends system

func _init() -> void:
	target = "cOption"

func update(e:entity, c:cOption):
	if e.hasComponent("cPlayer"):
		var p:cPlayer = e.getComponent("cPlayer")
		if p.menuState == p.menuStates.OPTION:
			c.canvas.show()
			
			
			
		else:
			c.canvas.hide()
