extends Node2D

func _ready() -> void :
	$AnimationPlayer.play("idle")
	$AnimationPlayer.playback_speed = 0.85
	render_character(Player.character)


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
		
	for part in get_tree().get_nodes_in_group("female_hips"):
		var n_scale = [1, 1.05, 1.1]
		if is_a_parent_of(part):
			part.scale.x = n_scale[female_character.ass_size_index]

	
	
	for part in get_tree().get_nodes_in_group("female_leg"):
		if is_a_parent_of(part):
			
			pass
			
	
	for part in get_tree().get_nodes_in_group("female_boob"):
		if is_a_parent_of(part):
			var b_scale = female_character.get_boob_size()
			part.scale.x = b_scale
			part.scale.y = b_scale
	
	
	for part in get_tree().get_nodes_in_group("female_pubs_container"):
		if is_a_parent_of(part):
			part.set_pub(female_character.get_pubs_style())
	
	
	render_outfit(female_character)
			

func render_outfit(character: CustomCharacter):
	
	for part in get_tree().get_nodes_in_group("outfit"):
		if is_a_parent_of(part):
			part.visible = false
	
	
	restore_base()
	
	
	
	for part in get_tree().get_nodes_in_group("female_naked_boob"):
		if is_a_parent_of(part):
			part.visible = character.are_boobs_naked()
		
	
	for z in range(character.outfit.size()):
		var outfit_data: Outfit
		outfit_data = load(GameData.outfits_data[str(character.outfit[z])])
		var outfit_code = outfit_data.outfit_group
		for part1 in get_tree().get_nodes_in_group(outfit_code):
			if is_a_parent_of(part1):
				part1.visible = true
				
				
				if "replacer" in part1.get_groups():
					part1.activate()
		
			if (outfit_data.id != GameData.OUTFIT_CODES.NAKED):
				var random_preset = randi() % outfit_data.presets.size()
				
				var preset_index
				var use_custom = character.presets_indexes[str(outfit_data.id)]["use_custom"]
				preset_index = character.presets_indexes[str(outfit_data.id)]["preset_index"]
				
				for i in range(outfit_data.max_colors):
					var group = "outfit_color_" + str(i + 1)
					for part2 in get_tree().get_nodes_in_group(group):
						if part1.is_a_parent_of(part2) and is_a_parent_of(part1):
							
							var final_color: Color
							
							if not use_custom:
								final_color = outfit_data.presets[preset_index][i]
							else:
								
								final_color = Color(character.presets_indexes[str(outfit_data.id)]["custom_colors"][i])
							
							if not ("outfit_unlock_alpha" in part2.get_groups()):
								
								final_color.a = 1
							part2.self_modulate = final_color


func restore_base():
	for part in get_tree().get_nodes_in_group("base"):
		if is_a_parent_of(part):
			part.self_modulate.a = 1
