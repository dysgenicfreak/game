extends VBoxContainer


func set_value(val):
	find_node("ValueLabel").text = str(val)
	find_node("ProgressBar").value = val
