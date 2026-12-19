extends SexScene

onready var db_scene = $ActionLayer / GDDragonBones

func _on_Anim1_pressed():
	db_scene.fade_animation("squeeze", 0.4, - 1, 1, "grp1")


func _on_Anim2_pressed():
	db_scene.fade_animation("dance", 0.4, - 1, 1, "grp1")


func _on_Skip_pressed():
	emit_signal("scene_finished")
