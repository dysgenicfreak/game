extends Node2D

export var expression: = false

func _ready() -> void :
	render_character(Player.character)
	
	
	if not expression:
		return
		
	GameData.connect("character_speaking", self, "_on_character_speaking")
	_on_character_speaking()


func set_emotion(emotion: String):
	$Head.set_skin(emotion)


func render_character(character: CustomCharacter, render_outfit = true):
	
	$Head.set_skin_styles(character)
	$Body / Body / PubsContainer.set_skin(character.get_pubs_style())

	
	
	for part in get_tree().get_nodes_in_group("pupil"):
		if is_a_parent_of(part):
			part.set_color(character.get_eye_color())
	
	
	for part in get_tree().get_nodes_in_group("female_skin"):
		if is_a_parent_of(part):
			part.self_modulate = Color(character.get_skin_color())
	
	
	for part in get_tree().get_nodes_in_group("female_hair"):
		if is_a_parent_of(part):
			part.self_modulate = Color(character.get_hair_color())
			
	
	for part in get_tree().get_nodes_in_group("female_lip"):
		if is_a_parent_of(part):
			part.self_modulate = Color(character.get_mouth_color())
	
	
	
	if render_outfit:
		render_outfit(character)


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


func _on_character_speaking():
	var cmd = Dialogic.get_variable("player_expression")
	fetch_command(cmd)
	pass
	
	
func fetch_command(cmd: String):
	var commands = cmd.split(" ")
	for command in commands:
		var params = command.split("=")
		if params.size() > 1:
			var cm = params[0]
			var pm = params[1]

			for part in get_tree().get_nodes_in_group(cm):
				if is_a_parent_of(part) or part == self:
					part.set_skin(pm)

		else:
			pass


func set_skin(skin: String):
	match skin:
		"idle":
			$FrontArm.set_skin("idle")
			$BackArm.set_skin("idle")
			pass
		
		"thinking":
			$FrontArm.set_skin("idle")
			$BackArm.set_skin("thinking")
			pass
		
		"angry":
			$FrontArm.set_skin("angry")
			$BackArm.set_skin("angry")
			pass
		
		"scared":
			$FrontArm.set_skin("spreaddown")
			$BackArm.set_skin("spreaddown")
			pass
		
		
		"hush":
			$FrontArm.set_skin("idle")
			$BackArm.set_skin("spreaddown")
			pass
		
		"wave":
			$FrontArm.set_skin("wave")
			$BackArm.set_skin("idle")
			pass
		
		"point":
			$FrontArm.set_skin("idle")
			$BackArm.set_skin("pointing")
			pass
