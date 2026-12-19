extends VBoxContainer

signal skin_changed

func _ready() -> void :
	pass

func update_feature_name(new_name: String):
	$OptionSwitcher / FeatureName.text = new_name

func _on_LeftButton_pressed() -> void :
	pass


func _on_RightButton_pressed() -> void :
	pass


func _on_LeftButton2_pressed() -> void :
	pass


func _on_RightButton2_pressed() -> void :
	pass
