class_name world extends Node

var entities:Array
var systems:Array

func update():
	for s in systems:
		s.search(entities)

func addSystem(s:system): # almost useless, but modular (?)
	if s not in systems:
		systems.append(s)
		add_child(s)
	else:
		print("ALREADY SYSTEM HERE BUDDY.. or other error?")
		
func initSystems():
	for c in get_children().filter(isSystem):
		systems.append(c)

func removeSystem(s:system): # I have no clue why you would do this
	if s in systems:
		systems.erase(s)
		remove_child(s)
		s.queue_free()
	else:
		print("no system")

func addEntity(e:entity):
	entities.append(e)
	add_child(e)
	
func removeEntity(e:entity):
	entities.erase(e)
	remove_child(e)
	e.queue_free()
	
func listEntities():
	entities = get_children().filter(isEntity)

func isEntity(n:Node):
	if n is entity:
		return true
	else: return false

func isSystem(n:Node):
	if n is system:
		return true
	else: return false
