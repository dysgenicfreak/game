extends Node2D

func _physics_process(delta: float) -> void :









	pass

func _ready() -> void :
	customize_character(Player.character)
	
	
	var client = Player.sex_partner
	customize_guy(client)


func customize_character(character: CustomCharacter):
	
	for part in get_tree().get_nodes_in_group("female_skin"):
		if is_a_parent_of(part):
			part.self_modulate = Color(character.get_skin_color())
	
	
	for part in get_tree().get_nodes_in_group("female_hair"):
		if is_a_parent_of(part):
			part.modulate = Color(character.get_hair_color())
	
	
	for part in get_tree().get_nodes_in_group("female_lip"):
		if is_a_parent_of(part):
			part.modulate = Color(character.get_mouth_color())
	
	
	for part in get_tree().get_nodes_in_group("pupil"):
		if is_a_parent_of(part):
			part.set_color(character.get_eye_color())
	
	
	
	$"PlayerBody/Back/Neck/Head/HairContianer".set_skin(character.get_hair_style())
	$"PlayerBody/Back/Neck/Head/BrowsContianer".set_skin(character.get_brow_style())
	$"PlayerBody/Back/Neck/Head/EyesContainer".set_skin(character.get_eye_style())


func customize_guy(character):
	
	for part in get_tree().get_nodes_in_group("male_skin"):
		if is_a_parent_of(part):
			part.self_modulate = Color(character.get_skin_color())
