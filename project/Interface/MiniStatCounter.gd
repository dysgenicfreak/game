extends HBoxContainer

signal pop_animation

func _ready():
	
	connect("pop_animation", self, "PlayAnimation")

func PlayAnimation():
	find_node("AnimationPlayer").play("pop")
	
func update_value(val: String):
	var label = find_node("Label")
	if (label.text != val):
		label.text = val
		PlayAnimation()
		
	
	
