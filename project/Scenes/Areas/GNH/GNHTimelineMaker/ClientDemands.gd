extends VBoxContainer

export (PackedScene) var demand_shower
export (NodePath) var selector_paths
export (NodePath) var pos_selector_path
export (NodePath) var chosen_demands_path

func _ready():
	populate()
	get_node(pos_selector_path).connect("visibility_changed", self, "populate")

func populate():
	get_node(chosen_demands_path).populate()
	var container = $demadnsList
	
	for child in container.get_children():
		child.queue_free()
	
	
	
	var selector = get_node(selector_paths)
	var chosen_demands = []
	
	for child in selector.get_children():
		var id = child.pos_id
		if id in SexPosition.ID.values():
			var dat = load(SexPosition.get_position_data(id)) as SexPosition
			for tag in dat.position_tags:
				var tn = SexPosition.get_tag_name(tag)
				if not (tn in chosen_demands):
					chosen_demands.append(tn)
			
			chosen_demands.append(SexPosition.get_type_name(dat.position_type))
	
	var dems = Player.sex_partner.demands
	
	
	var tmaker = get_node("../../..")
	tmaker.total_dems = 0
	tmaker.total_rights = 0
	
	for type in dems["types"]:
		tmaker.total_dems += 1
		var i = demand_shower.instance()
		container.add_child(i)
		var _in = 1 if type in chosen_demands else 0
		if _in == 1:
			tmaker.total_rights += 1
		i.render(type, _in)
	
	for type in dems["tags"]:
		tmaker.total_dems += 1
		var i = demand_shower.instance()
		container.add_child(i)
		var _in = 1 if type in chosen_demands else 0
		if _in == 1:
			tmaker.total_rights += 1
		i.render(type, _in)
