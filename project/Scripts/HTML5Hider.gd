extends Button

func _ready() -> void :
	if OS.has_feature("HTML5"):
		visible = false
