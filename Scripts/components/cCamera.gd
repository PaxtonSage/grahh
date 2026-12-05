class_name cCamera extends component
@export var camera:Camera2D
@export var locked:bool = 0
@export var spring:float = 1

func _ready() -> void:
	camera = get_node("Camera2D")
