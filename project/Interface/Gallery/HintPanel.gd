extends CenterContainer


func _ready():
	visible = false


func show_hint(id):
	var hint_text = get_parent().scenes_hints[id]["hint"]
	if hint_text != null:
		visible = true
		var final_text = hint_text
		$PanelContainer / VBoxContainer / HintText.text = final_text
	

func _on_OkayButton_pressed():
	visible = false
