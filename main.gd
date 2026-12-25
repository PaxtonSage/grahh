extends world

const eplayer = Globals.r_ePlayer
var ui = Globals.r_eUI.instantiate() #only needs one
const ebox = Globals.r_eBox

const ccamera = Globals.r_cCamera
const cplayer = Globals.r_cPlayer

func _ready() -> void:  # kinda need to add systems through "addSystem()" because it adds them to the list which gets looped
	initSystems()
	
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
