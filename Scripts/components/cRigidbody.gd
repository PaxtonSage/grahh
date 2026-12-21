class_name cRigidbody extends component

@export var friction:Vector2
@export var body:RigidBody2D
@export var acceleration:Vector2
@export var accelerationSpeed:float
@export var jumpForce:float
enum moveStates {IDLE, RUNNING, JUMPING, FALLING}
@export var moveState:moveStates

func _ready() -> void:
	body = get_node("RigidBody2D")
