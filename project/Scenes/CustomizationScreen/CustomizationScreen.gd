extends PanelContainer

onready var custom_character: CustomCharacter



func _ready() -> void :
	
	custom_character = CustomCharacter.new()
	custom_character.randomize_character()
	
	
	find_node("Outfit").custom_character = custom_character
	find_node("Outfit").connect("update_outfit", self, "_on_outfit_udpate")
		
	
	find_node("SkinColorChanger").max_range = custom_character.skins.size()
	find_node("HairColorChanger").max_range = custom_character.hair_colors.size()
	find_node("MouthColorChanger").max_range = custom_character.mouth_colors.size()
	find_node("EyesColorChanger2").max_range = custom_character.eyes_colors.size()
	find_node("HairOptionChanger").max_range = custom_character.hair_styles.size()
	find_node("BrowsOptionChanger").max_range = custom_character.brow_styles.size()
	find_node("EyesOptionChanger").max_range = custom_character.eyes_styles.size()
	find_node("MouthOptionChanger").max_range = custom_character.mouth_styles.size()
	find_node("FaceOptionChanger").max_range = custom_character.face_acc.size()
	find_node("BoobsOptionChanger").max_range = custom_character.boob_size.size()
	find_node("ButtOptionChanger").max_range = custom_character.ass_size.size()
	find_node("PubsOptionChanger").max_range = custom_character.pub_hair.size()

	
	update_values()
	render_character()

func randomize_character():
	custom_character.randomize_character()
	
	update_values()
	
	render_character()
	update_indexes()

func render_character():
	
	custom_character.outfit = Player.my_outfit_bag.equipped_outfits
	$Character.render_character(custom_character)


func update_values():
	find_node("MouthColorChanger").set_color(custom_character.get_mouth_color())
	find_node("EyesColorChanger2").set_color(custom_character.get_eye_color())
	find_node("HairColorChanger").set_color(custom_character.get_hair_color())
	find_node("SkinColorChanger").set_color(custom_character.get_skin_color())
	find_node("HairOptionChanger").set_label("Style " + str(custom_character.hair_index + 1))
	find_node("BrowsOptionChanger").set_label("Style " + str(custom_character.brow_index + 1))
	find_node("EyesOptionChanger").set_label("Style " + str(custom_character.eye_style_index + 1))
	find_node("MouthOptionChanger").set_label("Style " + str(custom_character.mouth_index + 1))
	find_node("FaceOptionChanger").set_label("Style " + str(custom_character.face_acc_index + 1))
	find_node("BoobsOptionChanger").set_label("Style " + str(custom_character.boob_size_index + 1))
	find_node("ButtOptionChanger").set_label("Style " + str(custom_character.ass_size_index + 1))
	find_node("PubsOptionChanger").set_label("Style " + str(custom_character.pubic_hair_index + 1))


func update_indexes():
	find_node("MouthColorChanger").index = custom_character.mouth_index
	find_node("EyesColorChanger2").index = custom_character.eye_color_index
	find_node("HairColorChanger").index = custom_character.hair_color_index
	find_node("SkinColorChanger").index = custom_character.skin_index
	find_node("HairOptionChanger").index = custom_character.hair_index
	find_node("BrowsOptionChanger").index = custom_character.brow_index
	find_node("EyesOptionChanger").index = custom_character.eye_style_index
	find_node("FaceOptionChanger").index = custom_character.face_acc_index
	find_node("BoobsOptionChanger").index = custom_character.boob_size_index
	find_node("ButtOptionChanger").index = custom_character.ass_size_index
	find_node("PubsOptionChanger").index = custom_character.pubic_hair_index



func _on_RandomizeButton_pressed() -> void :
	randomize_character()
	

func _on_SkinColorChanger_index_changed(index) -> void :
	custom_character.skin_index = index
	find_node("SkinColorChanger").set_color(custom_character.get_skin_color())
	render_character()


func _on_HairColorChanger_index_changed(index) -> void :
	custom_character.hair_color_index = index
	find_node("HairColorChanger").set_color(custom_character.get_hair_color())
	render_character()


func _on_EyesColorChanger2_index_changed(index) -> void :
	custom_character.eye_color_index = index
	find_node("EyesColorChanger2").set_color(custom_character.get_eye_color())
	render_character()


func _on_MouthColorChanger_index_changed(index) -> void :
	custom_character.mouth_color_index = index
	find_node("MouthColorChanger").set_color(custom_character.get_mouth_color())
	render_character()


func _on_HairOptionChanger_index_changed(index) -> void :
	custom_character.hair_index = index
	find_node("HairOptionChanger").set_label("Style " + str(custom_character.hair_index + 1))
	render_character()


func _on_BrowsOptionChanger_index_changed(index) -> void :
	custom_character.brow_index = index
	find_node("BrowsOptionChanger").set_label("Style " + str(custom_character.brow_index + 1))
	render_character()


func _on_EyesOptionChanger_index_changed(index) -> void :
	custom_character.eye_style_index = index
	find_node("EyesOptionChanger").set_label("Style " + str(custom_character.eye_style_index + 1))
	render_character()


func _on_MouthOptionChanger_index_changed(index) -> void :
	custom_character.mouth_index = index
	find_node("MouthOptionChanger").set_label("Style " + str(custom_character.mouth_index + 1))
	render_character()


func _on_FaceOptionChanger_index_changed(index) -> void :
	custom_character.face_acc_index = index
	find_node("FaceOptionChanger").set_label("Style " + str(custom_character.face_acc_index + 1))
	render_character()


func _on_BoobsOptionChanger_index_changed(index) -> void :
	custom_character.boob_size_index = index
	find_node("BoobsOptionChanger").set_label("Style " + str(custom_character.boob_size_index + 1))
	render_character()


func _on_ButtOptionChanger_index_changed(index) -> void :
	custom_character.ass_size_index = index
	find_node("ButtOptionChanger").set_label("Style " + str(custom_character.ass_size_index + 1))
	render_character()


func _on_PubsOptionChanger_index_changed(index) -> void :
	custom_character.pubic_hair_index = index
	find_node("PubsOptionChanger").set_label("Style " + str(custom_character.pubic_hair_index + 1))
	render_character()


func _on_NextButton_pressed() -> void :
	
	Player.character = custom_character
	

	GameData.emit_signal("transition_scene", "res://Interface/NameInputScreen.tscn", 1)
	GameData.save_game()


func _on_outfit_udpate():
	render_character()
