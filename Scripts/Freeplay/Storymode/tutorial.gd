extends Node2D
@onready var animation_player: AnimationPlayer = $ColorRect/AnimationPlayer
@onready var bg: Control = $BG
const LOADING_SCREEN_FADE = preload("uid://dnkgil0k2g8ap")

var doneBowl = false 
var doneCustomer = false

func _ready() -> void:
	DialogueManager.show_dialogue_balloon(preload("uid://oivqombfgdyo"), "start")

func playFade(goIn, goOut, tut_done : bool = false):
	animation_player.play("fade")
	await animation_player.animation_finished
	var bgIn = bg.get_child(goIn)
	var bgOut = bg.get_child(goOut)
	bgIn.position.x = get_viewport().get_visible_rect().size.x
	bgIn.visible = true
	GlobalVars.item_exit(bgOut)
	GlobalVars.item_enter(bgIn)
	await GlobalVars.itemEntered
	bgOut.visible = false
	if tut_done:
		SceneLoader.load_scene("uid://dsklae1f304tw", 1.5, LOADING_SCREEN_FADE)
	else:
		animation_player.play_backwards("fade")
