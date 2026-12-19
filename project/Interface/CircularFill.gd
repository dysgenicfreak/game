extends TextureProgress

signal done

func animate(time: float):
	$Tween.interpolate_property(self, "value", 0, 100, time)
	$Tween.start()

	



func _on_Tween_tween_completed(object: Object, key: NodePath) -> void :
	emit_signal("done")
	value = 0
