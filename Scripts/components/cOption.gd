class_name cOption extends component

@export var canvas:CanvasLayer

func _ready() -> void:
	canvas = get_node("CanvasLayer")
