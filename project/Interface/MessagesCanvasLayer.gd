extends CanvasLayer

func show(_show: bool = true):
	get_parent().visible = _show
	get_child(0).visible = _show
