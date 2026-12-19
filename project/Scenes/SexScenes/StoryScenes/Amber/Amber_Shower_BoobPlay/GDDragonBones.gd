extends GDDragonBones


func fade_animation(anim: String, time: float, loop: int, layer: = 2, grp = "", fade_mode = GDArmatureDisplay.FadeOut_All):
	get_armature().fade_in(anim, time, loop, layer, grp, fade_mode)
