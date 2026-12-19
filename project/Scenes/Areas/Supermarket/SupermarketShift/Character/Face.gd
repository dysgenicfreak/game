extends Sprite

func render(character: CustomCharacter):
	$HairContianer.modulate = Color(character.get_hair_color())

	
	for i in $HairContianer.get_child_count():
		$HairContianer.get_child(i).visible = (i == character.hair_index)

	
	$MouthContainer.modulate = Color(character.get_mouth_color())

	
	for i in $MouthContainer.get_child_count():
		$MouthContainer.get_child(i).visible = (i == character.mouth_index)

	
	$BrowsContainer.modulate = Color(character.get_hair_color())

	
	for i in $BrowsContainer.get_child_count():
		$BrowsContainer.get_child(i).visible = (i == character.brow_index)
	
	
	
	
	for i in $EyesContaienr.get_child_count():
		if $EyesContaienr.get_child(i) is Timer:
			continue
		$EyesContaienr.get_child(i).visible = (i == character.eye_style_index)
	
	for part in get_tree().get_nodes_in_group("female_eyes"):
		if is_a_parent_of(part):
			part.modulate = Color(character.get_eye_color())
