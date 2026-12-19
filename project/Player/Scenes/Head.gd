extends Sprite



func set_skin(emotion: String) -> void :
	for part in get_tree().get_nodes_in_group("emotion_setter"):
		if is_a_parent_of(part):
			part.set_skin(emotion)


func set_skin_styles(character: CustomCharacter):
	
	$EyesContainer.set_skin(character.get_eye_style())
	$BrowsContainer.set_skin(character.get_brow_style())
	$HairContianer / HairSelector.set_skin(character.get_hair_style())
	$MouthContainer.set_skin(character.get_mouth_style())
	$FaceAccessory.set_skin(character.get_face_acc())
