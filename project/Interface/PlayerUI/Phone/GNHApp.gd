extends PanelContainer


export (PackedScene) var client_displayer
onready var container = $VBoxContainer / ScrollContainer / Container


func populate():
	
	for child in container.get_children():
		child.queue_free()
	
	
	
	var gnh_manager = GameData.get_area_manager("gnh")
	if gnh_manager == null:
		return
	
	
	for client in gnh_manager.clients:
		var client_data = client["client_data"]
		var client_room = client["room"]
		
		var c = client_displayer.instance()
		container.add_child(c)
		var cust = Customer.new()
		cust.build_data(client_data)
		
		var demands = []
		
		for arrays in cust.demands.values():
			for dem in arrays:
				demands.append(dem)

		c.render(cust, client_room, demands)
