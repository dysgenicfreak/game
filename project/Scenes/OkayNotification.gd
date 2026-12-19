extends PanelContainer

signal okay_clicked


func _on_OkayButton_pressed() -> void :
	emit_signal("okay_clicked")
	$AnimationPlayer.play("fadeout")
