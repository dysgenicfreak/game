extends HBoxContainer

func animate(new_val: int):
	visible = true
	$Value.text = "0"
	$Tween.interpolate_method(self, "set_val", 0, new_val, 1.0, Tween.TRANS_LINEAR, Tween.EASE_OUT)
	$Tween.start()


func set_val(val: int):
	$Value.text = str(val)
	
