class_name cMovement extends component

@export var friction:Vector2
@export var acceleration:Vector2
@export var accelerationSpeed:float

@export var maxVelocity:float

@export var body:CharacterBody2D

func _ready() -> void:
	body = get_node("CharacterBody2D")
