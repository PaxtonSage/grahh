extends world

var character = Globals.r_sCharacter.instantiate()
var material = Globals.r_sMaterial.instantiate()
var player = Globals.r_sPlayer.instantiate()
var camera = Globals.r_sCamera.instantiate()
var option = Globals.r_sOption.instantiate()
var rigidbody = Globals.r_sRigidbody.instantiate()

const eplayer = Globals.r_ePlayer
var ui = Globals.r_eUI.instantiate() #only needs one
const ebox = Globals.r_eBox

const ccamera = Globals.r_cCamera
const cplayer = Globals.r_cPlayer

func _ready() -> void:  # kinda need to add systems through "addSystem()" because it adds them to the list which gets looped
	
	addSystem(character)  
	addSystem(material)
	addSystem(player)
	addSystem(camera)
	addSystem(option)
	addSystem(rigidbody)
	
	addEntity(ui)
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
