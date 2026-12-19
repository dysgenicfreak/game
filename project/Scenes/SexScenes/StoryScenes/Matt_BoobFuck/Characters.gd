extends Node2D


func _ready() -> void :
	customize_character(Player.character)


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
	
	$"PlayerBody/HeadContorller/Head/".set_skin_styles(character)
