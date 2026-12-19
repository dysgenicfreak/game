extends SexScene

onready var db_scene = $ActionLayer / SceneAnim

func _on_Anim1_pressed():
	db_scene.fade_animation("idle", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 1)


func _on_Anim2_pressed():
	db_scene.fade_animation("mouth_fuck", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 1)


func _on_Skip_pressed():
	emit_signal("scene_finished")


func _on_Anim3_pressed():
	db_scene.fade_animation("pull_slow", 0, - 1, 1, "grp1")
	db_scene.customize()
	db_scene.set("playback/speed", 1)


func _on_Anim4_pressed():
	db_scene.fade_animation("gag", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 4)


func _on_Anim5_pressed():
	$CumFlash / AnimationPlayer.play("flash")
	db_scene.fade_animation("cum", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 1)
