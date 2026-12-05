class_name system extends Node
@export var target:String
func search(entities:Array): 
	for e:entity in entities:
		if e.hasComponent(target):
			update(e, e.getComponent(target))

func update(_e, _c): # is to be redefined by each system instance _e:entity, _c:component
	pass
