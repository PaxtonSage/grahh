extends world

var moving = Globals.r_sMovement.instantiate()
var matting = Globals.r_sMaterial.instantiate()
var playing = Globals.r_sPlayer.instantiate()
var camming = Globals.r_sCamera.instantiate()

var player = Globals.r_ePlayer.instantiate()

func _ready() -> void:  # kinda need to add systems through "addSystem()" because it adds them to the list which gets looped
	addSystem(moving)  
	addSystem(matting)
	addSystem(playing)
	addSystem(camming)
	
	addEntity(player)

func _physics_process(_delta: float) -> void:
	update()
