class_name entity extends Node

func addComponent(c:component):
	add_child(c)
	
func removeComponent(c:component):
	remove_child(c)

func getComponent(s:String) -> component:
	return get_node(s)

func hasComponent(s:String) -> bool:
	return has_node(s)
