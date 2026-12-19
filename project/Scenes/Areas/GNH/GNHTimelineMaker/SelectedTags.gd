extends VBoxContainer

export (PackedScene) var demand_shower
export (NodePath) var selector_paths


func populate():
	var container = $list
	
	for child in container.get_children():
		child.queue_free()
	
	
	

	var types = []
	var tags = []
	
	var selector = get_node(selector_paths)
	for child in selector.get_children():
		var id = child.pos_id
		if id in SexPosition.ID.values():
			var dat = load(SexPosition.get_position_data(id)) as SexPosition
			for tag in dat.position_tags:
				var tn = SexPosition.get_tag_name(tag)
				if not (tn in tags):
					tags.append(tn)
			
			types.append(SexPosition.get_type_name(dat.position_type))
	
	for type in types:
		var i = demand_shower.instance()
		container.add_child(i)
		i.render(type)
	
	for type in tags:
		var i = demand_shower.instance()
		container.add_child(i)
		i.render(type)
