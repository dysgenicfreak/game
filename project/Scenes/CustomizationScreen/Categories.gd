extends HBoxContainer

var cats = []
var panels = []


func _ready() -> void :
	cats.append($BodyCategoryButton)
	cats.append($ClothesCategoryButton)
	
	
	
	panels.append(get_parent().find_node("BodyOptionsPanel"))
	panels.append(get_parent().find_node("OutfitOptonsPanel"))
	
	
	set_active_cat(0)


func set_active_cat(i: int):
	
	for c in cats:
		c.pressed = false
		
	for p in panels:
		p.visible = false
		
	cats[i].pressed = true
	panels[i].visible = true
	
	


func _on_BodyCategoryButton_pressed() -> void :
	set_active_cat(0)


func _on_ClothesCategoryButton_pressed() -> void :
	set_active_cat(1)
