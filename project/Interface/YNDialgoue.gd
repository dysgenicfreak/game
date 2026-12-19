extends CanvasLayer

var confirmed: bool = false

signal result_done

func _ready() -> void :
	hide_children()

func render(title: String, msg: String):
	hide_children(false)
	find_node("QuestoinContainer").render(title, msg)

func hide_children(hide = true):
	get_child(0).visible = not hide

func _on_OkayButton_pressed() -> void :
	confirmed = true
	emit_signal("result_done")
	hide_children()


func _on_NoButton_pressed() -> void :
	confirmed = false
	emit_signal("result_done")
	hide_children()
