extends PanelContainer

export (PackedScene) var vfx_instance


func render(title: String, outcome: String) -> void :
	find_node("Title").text = title
	find_node("outcome").text = outcome


func add_vfx(text, icon, type):
	var cont = find_node("VFXVContainer")
	var vfx = vfx_instance.instance()
	cont.add_child(vfx)
	vfx.render(text, icon)
	vfx.type = type
	vfx.is_static = true

func clear_vfx():
	var cont = find_node("VFXVContainer")
	
	for child in cont.get_children():
		child.queue_free()


