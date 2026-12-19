extends GridContainer
signal check_buttons

export (PackedScene) var scene_button
export (NodePath) var no_scenes_path

var current_page = 0
var scenes_per_page = 9
var max_pages = 0
var scenes_data = []
var unlocked_scenes = []

func fetch_data(scenes, open_scenes):
	current_page = 0
	scenes_data = scenes
	unlocked_scenes = open_scenes
	max_pages = ceil(scenes.size() / scenes_per_page)
	
	populate()
	
func next_page():
	if current_page < max_pages:
		current_page += 1
		populate()

func prev_page():
	if current_page > 0:
		current_page -= 1
		populate()

func populate():
	
	for child in get_children():
		child.queue_free()
	
	var min_iteration = min(scenes_per_page, scenes_data.size() - (scenes_per_page * current_page))
	
	for i in range(min_iteration):
		var s_data = scenes_data[(scenes_per_page * current_page) + i]
		var b = scene_button.instance()
		add_child(b)
		b.build(s_data, not (s_data in unlocked_scenes))
		b.connect("hint_pressed", self, "_on_hint_pressed")
	
	if min_iteration == 0:
		get_node(no_scenes_path).visible = true
	emit_signal("check_buttons")
	

func _on_hint_pressed(scene_id: int):
	get_node("../../../../..").get_node("HintPanel").show_hint(scene_id)
