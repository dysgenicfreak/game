extends Node2D

var head_shapes = [1, 2]
var hair_styles = [1, 2, 3, 4, 5, 6, 7, 8]
var skins = [
	"#f7ddc4", 
	"#eed0b8", 
	"#f7e2ab", 
	"#efc796", 
	"#d09e7d", 
	"#cd9562", 
	"#ab8b64", 
	"#94623d", 
	"#885633", 
	"#b26949", 
	"#80492a", 
	"#503520", 
]
var hair_colors = [
	"#1e1717", 
	"#2b2016", 
	"#6b4d32", 
	"#937933", 
	"#e7f56d", 
	"#eaff54", 
	"#f0718b", 
	"#ff3434", 
	"#d05eae", 
	"#83409e", 
	"#343c96", 
	"#e69731", 
	"#50f766", 
	"#f4ffdf", 
]

var eyes_colors = [
	"#b16c3e", 
	"#77cfff", 
	"#a36732", 
	"#72f17a", 
	"#4c4c4c", 
]

func _ready() -> void :
	set_expression("idle")
	set_body("idle")
	
	generate_character()


func generate_character():
	randomize()
	
	var shape_index = randi() % head_shapes.size()
	var skin_index = randi() % skins.size()
	var hair_color_index = randi() % hair_colors.size()
	var hair_style_index = randi() % hair_styles.size()
	var eye_color_index = randi() % eyes_colors.size()
	
	
	$Graphics / Head / Shape.set_skin(str(head_shapes[shape_index]))
	$Graphics / Head / HairCOntainer.set_skin(str(hair_styles[hair_style_index]))
	
	
	for part in get_tree().get_nodes_in_group("male_skin"):
		if is_a_parent_of(part):
			part.self_modulate = Color(skins[skin_index])
	
	
	for part in get_tree().get_nodes_in_group("male_hair"):
		if is_a_parent_of(part):
			part.self_modulate = Color(hair_colors[hair_color_index])
	
	
	for part in get_tree().get_nodes_in_group("pupil"):
		if is_a_parent_of(part):
			part.set_color(eyes_colors[eye_color_index])
	
func reset(items):
	$AnimationPlayer.play("FadeIn")
	
	tell_wanted_items(items)
	set_expression("idle")
	
	$ItemsBubble / PanelContainer / HBoxContainer.margin_left = 40
	
	
func tell_wanted_items(items):
	$ItemsBubble.fill_items(items)
	set_body("think")
	$ItemsBubble / PanelContainer / HBoxContainer.margin_left = 40

func fade_out():
	$ItemsBubble.visible = false
	$AnimationPlayer.play("FadeOut")


func angry():
	set_expression("angry")
	set_body("idle")
	pass
	

func happy():
	set_expression("happy")
	set_body("thumb")
	pass


func set_expression(expression: String):
	for child in $Graphics / Head / Expression.get_children():
		child.visible = false
	
	$Graphics / Head / Expression.find_node(expression).visible = true


func set_body(body: String):
	match body:
		"idle":
			$Graphics / Arms.set_skin("idle")
			pass
		
		"think":
			$Graphics / Arms.set_skin("point")
			pass
		
		"thumb":
			$Graphics / Arms.set_skin("thumb")
			pass
