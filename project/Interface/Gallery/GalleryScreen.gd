extends PanelContainer

export (bool) var main_screen = false
var gallery_file = "user://gallery.dat"


onready var screen = $Vbox / HBoxContainer / View
onready var scenes_selector = $Vbox / HBoxContainer / View / PanelContainer / ScenesSelector
onready var character_selector = $Vbox / HBoxContainer / View / Characters

var scenes_data = {
	"aurora": [
		SexScene.ID.STORY_AURORA_01
	], 
	"amber": [
		SexScene.ID.STORY_AMBER_01, 
	], 
	"lana": [
		
	], 
	"lilly": [
		
	], 
	"mandy": [
		
	], 
	"judith": [
		
	], 
	"christy": [
		
	], 
}

var unlocked_scenes = []

var scenes_hints = {
	SexScene.ID.STORY_AMBER_01: {
		"hint": "Look through the bathroom door while she is taking a shower at (8:00-9:00 AM)"
	}, 
	SexScene.ID.STORY_AURORA_01: {
		"hint": "Check Room 301 after meeting her"
	}
}

func _ready():
	visible = false
	
	screen.set_view(0)
	
	
	if main_screen:
		var g_file = File.new()
		var err = g_file.open(gallery_file, File.READ)
		if err == OK:
			var data = parse_json(g_file.get_line())
			self.load(data)
			g_file.close()
		else:
			print("WARNING: could not open gallery file " + gallery_file + " (error " + str(err) + "), using defaults")
	
	
	set("z", 100)
	
func retrive_data():
	if get_node("root/Game") != null:
		return
	var g_file = File.new()
	var err = g_file.open(gallery_file, File.READ)
	if err != OK:
		print("WARNING: could not open gallery file " + gallery_file + " (error " + str(err) + "), keeping current data")
		return
	var data = parse_json(g_file.get_line())
	self.load(data)
	g_file.close()

func unlock_scene(scene_id: int):
	
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.unlock_scene(scene_id)


func _on_BackButton_pressed():
	if screen.current_view != 0:
		screen.set_view(0)
	else:
		visible = false


func _on_PrevButton_pressed():
	if screen.current_view == 1:
		scenes_selector.prev_page()
	elif screen.current_view == 0:
		character_selector.prev_page()
	
	check_buttons()

	
func _on_NextButton_pressed():
	if screen.current_view == 1:
		scenes_selector.next_page()
	elif screen.current_view == 0:
		character_selector.next_page()
		
	
	check_buttons()


func check_buttons():
	var n_b = $Vbox / HBoxContainer / NextButton
	var p_b = $Vbox / HBoxContainer / PrevButton
	
	if screen.current_view == 0:
		n_b.modulate.a = 1 if (character_selector.current_page < character_selector.max_pages) else 0
		p_b.modulate.a = 1 if (character_selector.current_page > 0) else 0
	else:
		n_b.modulate.a = 1 if (scenes_selector.current_page < scenes_selector.max_pages) else 0
		p_b.modulate.a = 1 if (scenes_selector.current_page > 0) else 0


func character_selector_pressed(character: String):
	
	
	
	retrive_data()
	var pl = GameData.get_entity("player")
	if pl != null:
		unlocked_scenes = pl.gallery_scenes
	
	screen.set_view(1)
	if scenes_data.has(character):
		scenes_selector.fetch_data(scenes_data[character], unlocked_scenes)
	else:
		printerr("Trying to show scenes for a character that does not exist")



func save():
	var data = {}
	
	data["unlocked_scenes"] = unlocked_scenes
	
	
	var g_file = File.new()
	var err = g_file.open(gallery_file, File.WRITE)
	if err != OK:
		print("WARNING: could not open gallery file for writing (error " + str(err) + "), gallery not saved")
		return data
	g_file.store_line(to_json(data))
	g_file.close()
	return data


func load(data):
	if data == null:
		return
	
	if get_node("/root/Game") != null:
		unlocked_scenes = GameData.read_dict(data, "unlocked_scenes", {})
	else:
		unlocked_scenes = GameData.read_dict(data, "unlocked_scenes", unlocked_scenes)
	


func get_guid():
	return "gallery_savable"
