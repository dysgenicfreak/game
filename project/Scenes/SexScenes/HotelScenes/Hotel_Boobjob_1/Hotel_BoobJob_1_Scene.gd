extends SexScene

onready var db_scene = $Characters / GDDragonBones

func _on_Anim1_pressed():
	db_scene.fade_animation("idle", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 1)


func _on_Anim2_pressed():
	db_scene.fade_animation("lick", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 1.5)


func _on_Anim3_pressed():
	db_scene.fade_animation("shake", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 1.5)


func _on_Anim4_pressed():
	db_scene.fade_animation("shake_up", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 1.5)


func _on_Anim5_pressed():
	db_scene.fade_animation("cum", 0, - 1, 1, "grp1")
	db_scene.set("playback/speed", 1)
	$CumFlash / AnimationPlayer.play("flash")

func _on_Skip_pressed():
	emit_signal("scene_finished")
