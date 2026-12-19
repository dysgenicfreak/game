extends VBoxContainer

var labels: = []


func _ready():
	labels.append($ActionLabel)
	labels.append($ActionLabel2)
	labels.append($ActionLabel3)
	labels.append($ActionLabel4)
	

func update_labels(list: Array):
	for i in range(list.size()):
		labels[i].text = list[i]
		



