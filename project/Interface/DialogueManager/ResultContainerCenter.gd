extends CenterContainer

signal okay

export (PackedScene) var vfx_instance

var final: = false
var clicked = false


func render(title: String, outcome: String, f: bool = false) -> void :
	visible = true
	hide_self(false)
	find_node("Title").text = title
	find_node("outcome").text = outcome
	self.final = f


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


func hide_self(hide = true):
	for part in get_tree().get_nodes_in_group("res_con_hider"):
		if is_a_parent_of(part):
			part.self_modulate.a = 0.0 if hide else 1.0

func _on_OkayButton_pressed() -> void :
	if clicked:
		return
	clicked = true
	
	hide_self()
	
	var cont = find_node("VFXVContainer")
	
	for child in cont.get_children():
		
		var vfx = vfx_instance.instance()
		
		var data = child.export_data()
		get_tree().current_scene.add_child(vfx)
		vfx.render(data[0], data[1])
		vfx.type = data[2]
		vfx.set_global_pos(data[3])
		
		
		child.visible = false
		
		
		vfx.animate_vfx()
		yield(get_tree().create_timer(0.3), "timeout")
		
		
	yield(get_tree().create_timer(0.5), "timeout")
	emit_signal("okay")
	clicked = false
	visible = false
