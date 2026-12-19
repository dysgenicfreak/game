extends VBoxContainer

export (PackedScene) var perk_label

func _ready() -> void :
	GameData.connect("update_perks", self, "populate")
	populate()


func populate():
	
	for child in get_children():
		child.queue_free()

	for perk in Player.perks:
		
		var n = perk_label.instance()
		n.render(perk)
		add_child(n)
