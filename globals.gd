extends Node

const r_cCamera = preload("res://Scenes/components/cCamera.tscn")
const r_cMaterial = preload("res://Scenes/components/cMaterial.tscn")
const r_cCharacter = preload("res://Scenes/components/cCharacter.tscn")
const r_cPlayer = preload("res://Scenes/components/cPlayer.tscn")
const r_cOption = preload("res://Scenes/components/cOption.tscn")

const r_sCharacter = preload("res://Scenes/systems/sCharacter.tscn")
const r_sMaterial = preload("res://Scenes/systems/sMaterial.tscn")
const r_sPlayer = preload("res://Scenes/systems/sPlayer.tscn")
const r_sCamera = preload("res://Scenes/systems/sCamera.tscn")
const r_sOption = preload("res://Scenes/systems/sOption.tscn")
const r_sRigidbody = preload("res://Scenes/systems/sRigidbody.tscn")

const r_ePlayer = preload("res://Scenes/entities/ePlayer.tscn")
const r_eBox = preload("res://Scenes/entities/eBox.tscn")
const r_eUI = preload("res://Scenes/entities/eUI.tscn")

#var grav = Vector2(0, 10)
var grav = ProjectSettings.get_setting("physics/2d/default_gravity") * ProjectSettings.get_setting("physics/2d/default_gravity_vector")

var windowFocused = false
