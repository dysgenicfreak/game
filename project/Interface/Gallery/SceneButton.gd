extends TextureButton

signal hint_pressed(id)

var locked: = true
var scene_id = - 1


func build(id, lock: bool):
	locked = lock
	scene_id = id
	$HintButton.visible = locked
	
	if not locked:
		
		texture_normal = SexScene.get_scene_thumbnail(id)


func _on_SceneButton_pressed():
	if locked:
		return
	
	
	GameData.sex_scene_player().start_sex_scene(scene_id, true)


func _on_HintButton_pressed():
	if not locked:
		return
	emit_signal("hint_pressed", scene_id)
