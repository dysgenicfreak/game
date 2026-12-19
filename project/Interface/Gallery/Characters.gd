extends PanelContainer

var current_page = 0
onready var max_pages = get_child_count() - 1


func _ready():
	show_current_page()


func show_current_page():
	for child in range(get_child_count()):
		get_child(child).visible = (current_page == child)


func next_page():
	current_page += 1
	current_page = clamp(current_page, 0, max_pages)
	show_current_page()
	
func prev_page():
	current_page -= 1
	current_page = clamp(current_page, 0, max_pages)
	show_current_page()
