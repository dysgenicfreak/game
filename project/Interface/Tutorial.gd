extends CanvasLayer

var current_page: = 1
var done_before: = false

func _ready() -> void :
	if (Player.days != 1):
		close_tutorial()
		queue_free()
		return
	
	if (GameData.tut_done == true):
		close_tutorial()
		queue_free()
		return
	
	find_node("Container").visible = true
	find_node("CloseButton").visible = false
	play_tutorial()
	if done_before:
		close_tutorial()


func save() -> Dictionary:
	var dict = {}
	dict["done"] = done_before
	return dict;


func load(data: Dictionary):
	done_before = data["done"]
	
	if done_before:
		close_tutorial()

func get_guid():
	var n = find_node("GUID")
	assert (n != null)
	return find_node("GUID").my_guid
	

func _on_PrevButton_pressed() -> void :
	current_page -= 1
	current_page = clamp(current_page, 1, 9)
	play_tutorial()


func _on_NextButton_pressed() -> void :
	current_page += 1
	if current_page == 9:
		find_node("CloseButton").visible = true
	current_page = clamp(current_page, 1, 9)
	play_tutorial()


func play_tutorial():
	$AnimationPlayer.stop()
	$AnimationPlayer.play(str(current_page))
	update_label()


func update_label():
	find_node("PageLabel").text = str(current_page) + "/9"
	

func close_tutorial():
	done_before = true
	find_node("Container").visible = false


func _on_CloseButton_pressed() -> void :
	GameData.tut_done = true
	done_before = true
	close_tutorial()
	pass
