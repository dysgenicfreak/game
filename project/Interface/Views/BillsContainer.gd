extends VBoxContainer

export (PackedScene) var bill_button


func _ready() -> void :
	render()

func render():
	for child in get_children():
		child.queue_free()
		
	for bill in Player.bills.my_bills:
		var f = bill_button.instance()
		add_child(f)
		f.render(bill["id"])
	
