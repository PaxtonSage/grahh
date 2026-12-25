class_name cPlayer extends component

@export var inputDirection:Vector2
@export var inputDirection2:Vector2
enum menuStates {FOCUSED, UNFOCUSED, MENU, GAMING, FREE, OPTION}
@export var menuState: menuStates

func _notification(what):
	if what == NOTIFICATION_APPLICATION_FOCUS_IN:
		menuState = menuStates.FOCUSED
	elif what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		menuState = menuStates.UNFOCUSED
