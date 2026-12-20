extends world

var controller = Globals.r_sCharacter.instantiate()
var material = Globals.r_sMaterial.instantiate()
var player = Globals.r_sPlayer.instantiate()
var camera = Globals.r_sCamera.instantiate()
var option = Globals.r_sOption.instantiate()
var motion = Globals.r_sRigidbody.instantiate()

const eplayer = Globals.r_ePlayer
const ebox = Globals.r_eBox

func _ready() -> void:  # kinda need to add systems through "addSystem()" because it adds them to the list which gets looped
	addSystem(controller)  
	addSystem(material)
	addSystem(player)
	addSystem(camera)
	addSystem(option)
	addSystem(motion)
	
	addEntity(eplayer.instantiate())
	addEntity(ebox.instantiate())
	addEntity(ebox.instantiate())
	addEntity(ebox.instantiate())
	addEntity(ebox.instantiate())

func _physics_process(_delta: float) -> void:
	update()
	
func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_WINDOW_FOCUS_OUT:
		Globals.windowFocused = false
	if what == NOTIFICATION_WM_WINDOW_FOCUS_IN:
		Globals.windowFocused = true
