extends Node2D


func _ready():
	$AnimationPlayer.play("idle")
	pass


func render_character(female_character):
	
	
	for part in get_tree().get_nodes_in_group("female_skin"):
		if is_a_parent_of(part):
			part.self_modulate = Color(female_character.get_skin_color())
	
	
	for part in get_tree().get_nodes_in_group("female_hair"):
		if is_a_parent_of(part):
			part.modulate = Color(female_character.get_hair_color())
		
	
	for part in get_tree().get_nodes_in_group("female_hair_container"):
		if is_a_parent_of(part):
			part.set_hair_type(female_character.hair_index)
	
	
	for part in get_tree().get_nodes_in_group("female_eyes"):
		if is_a_parent_of(part):
			part.self_modulate = Color(female_character.get_eye_color())
		
	
	for part in get_tree().get_nodes_in_group("female_brow"):
		if is_a_parent_of(part):
			part.set_brow_type(female_character.get_brow_style())
		
	
	for part in get_tree().get_nodes_in_group("female_brows"):
		if is_a_parent_of(part):
			part.modulate = Color(female_character.get_hair_color())
	
	
	for part in get_tree().get_nodes_in_group("female_hl"):
		if is_a_parent_of(part):
			part.self_modulate.a = female_character.highlights[female_character.skin_index]
		
	
	for part in get_tree().get_nodes_in_group("female_lip"):
		if is_a_parent_of(part):
			part.self_modulate = Color(female_character.get_mouth_color())
		
	for part in get_tree().get_nodes_in_group("female_mouth_container"):
		if is_a_parent_of(part):
			part.set_mouth_style(female_character.get_mouth_style())
			
	
	for part in get_tree().get_nodes_in_group("female_face_acc"):
		if is_a_parent_of(part):
			part.set_face_acc(female_character.get_face_acc())
	
	
	for part in get_tree().get_nodes_in_group("female_eyes_container"):
		if is_a_parent_of(part):
			part.set_eye(female_character.get_eye_style())
			
	
	for part in get_tree().get_nodes_in_group("ass_cheek"):
		if is_a_parent_of(part):
			part.scale.x = female_character.get_ass_size()
			part.scale.y = female_character.get_ass_size()
	
	
	for part in get_tree().get_nodes_in_group("female_leg"):
		if is_a_parent_of(part):
			
			pass
			
	
	for part in get_tree().get_nodes_in_group("female_boobs_container"):
		if is_a_parent_of(part):
			var b_scale = female_character.get_boob_size()
			for child in part.get_children():
				child.scale.x = b_scale
				child.scale.y = b_scale
		
	
