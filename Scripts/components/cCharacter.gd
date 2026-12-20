class_name cCharacter extends component

@export var friction:Vector2
@export var acceleration:Vector2
@export var accelerationSpeed:float
@export var maxVelocity:float
@export var jumpForce:float
@export var body:CharacterBody2D
enum moveStates {IDLE, RUNNING, JUMPING, FALLING}
@export var moveState:moveStates

func _ready() -> void:
	body = get_node("CharacterBody2D")
