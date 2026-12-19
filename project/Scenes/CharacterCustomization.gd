extends Control

onready var character: CustomCharacter
	
func _ready() -> void :
	
	get_character()

func get_character():
	character = $Character.get_character()

func update_switchers_labels():
	var boobs_label = "Big" if character.big_boobs else "Normal"
	$Container / GridContainer / BoobsSwitcher.update_feature_name(boobs_label)
	
	var skin_name = character.skins_names[character.skin_index]
	$Container / GridContainer / SkinSwitcher.update_feature_name(skin_name)
	
	var hair_style = "Style " + str(character.hair_index + 1)
	$Container / GridContainer / HairSwitcher.update_feature_name(hair_style)
	
	$Container / GridContainer / HairSwitcher.update_feature_name2(character.get_hair_color())

	
	var brow_style = "Style " + str(character.brow_index + 1)
	$Container / GridContainer / BrowSwitcher.update_feature_name(brow_style)
	
	var eye_style = "Style " + str(character.eye_style_index + 1)
	$Container / GridContainer / EyesSwitcher.update_feature_name(eye_style)
	

func _on_Character_character_randomized() -> void :
	get_character()
	update_switchers_labels()
	


func _on_SkinSwitcher_skin_changed(inc) -> void :
	$Character.character.change_skin(inc)
	$Character.render_character()
	update_switchers_labels()


func _on_HairSwitcher_hair_changed(inc) -> void :
	$Character.character.change_hair_style(inc)
	$Character.render_character()
	update_switchers_labels()


func _on_HairSwitcher_hair_color_changed(inc) -> void :
	$Character.character.change_hair_color(inc)
	$Character.render_character()
	update_switchers_labels()


func _on_EyesSwitcher_eye_color_changed(inc) -> void :
	$Character.character.change_eyes_color(inc)
	$Character.render_character()
	update_switchers_labels()


func _on_EyesSwitcher_eye_shape_changed(inc) -> void :
	$Character.character.change_eyes_style(inc)
	$Character.render_character()
	update_switchers_labels()


func _on_PubicHairSwitcher_pubs_changed(inc) -> void :
	$Character.render_character()
	update_switchers_labels()


func _on_BoobsSwitcher_boobs_changed(inc) -> void :
	$Character.character.change_boobs(inc)
	$Character.render_character()
	update_switchers_labels()


func _on_RandomizeButton_pressed() -> void :
	
	$Character.character.randomize_character()
	$Character.render_character()
	update_switchers_labels()
	


func _on_BrowSwitcher_brow_changed(inc) -> void :
	$Character.character.change_brow_style(inc)
	$Character.render_character()
	update_switchers_labels()
