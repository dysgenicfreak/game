extends Node2D



onready var female_character: CustomCharacter
onready var male_character: Customer
var sex_performance = 0

func _ready() -> void :
	randomize()
	female_character = CustomCharacter.new()
	female_character.randomize_character()
	
	male_character = Customer.new()
	
	
	
	_init_scene()
	
	
	$UIConainer.visible = false
	$CameraController / IntroCamera.current = true

func _init_scene():
	
	for part in get_tree().get_nodes_in_group("female_skin"):
		part.self_modulate = Color(female_character.get_skin_color())
	
	for part in get_tree().get_nodes_in_group("male_skin"):
		part.self_modulate = Color(male_character.get_skin_color())
	
	
func _on_SmackMiniGame_minigame_finished(progress) -> void :
	$SexTimer.start(1)
	$UIConainer.visible = false
	sex_performance = progress
	


func _on_CameraController_intro_finished() -> void :
	$UIConainer.visible = true
	$CameraController / SexCamera.current = true
	$UIConainer / SmackMiniGame.start_animation()

