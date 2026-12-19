extends Node2D


var sex_scenes_timeline = []
var street_work = null

func start_timeline(timeline: Array):
	sex_scenes_timeline = timeline
	if sex_scenes_timeline.size() > 0:
		start_sex_scene(sex_scenes_timeline[0])
		sex_scenes_timeline.pop_front()


func start_sex_scene(scene_id: int, replay = false):
	if not scene_id in SexScene.ID.values():
		printerr("Scene Does not exists")
		breakpoint
	
	var scene = load(SexScene.get_scene_path(scene_id)).instance() as SexScene
	if scene == null:
		print("Sex Scene is null")
		return
	
	
	if replay:
		scene.replay = true
		scene.type = SexScene.SCENE_TYPE.STORY
		CanvasGallery.get_node("GalleryScreen").visible = false
	
	purge_all_sex_scenes()
	
	
	scene.connect("scene_finished", self, "_on_sex_scene_ended", [scene.type, scene.id, scene.replay])
	if scene.type == SexScene.SCENE_TYPE.STORY:
		$Story.add_child(scene)
	elif scene.type == SexScene.SCENE_TYPE.HOTEL:
		$Hotel.add_child(scene)
	
	
	GameData.emit_signal("show_ui", false)
	var area_node = get_node_or_null("../Game/")
	var main_menu = get_node_or_null("../MainMenu/")
	if area_node != null:
		get_node("../Game/").visible = false
	if main_menu != null:
		main_menu.visible = false


func purge_all_sex_scenes():
	for child in $Story.get_children():
		child.queue_free()
	
	for child in $Hotel.get_children():
		child.queue_free()


func _on_sex_scene_ended(type, id, replay: bool = false):
	
	if not replay:
		after_scene_events(id)
	else:
		CanvasGallery.get_node("GalleryScreen").visible = true

	
	if type == SexScene.SCENE_TYPE.STORY:
		end_sex_scene()
	elif type == SexScene.SCENE_TYPE.HOTEL:
		if sex_scenes_timeline.size() > 0:
			start_sex_scene(sex_scenes_timeline[0])
			sex_scenes_timeline.pop_front()
		else:
			if street_work != null:
				var street = street_work
				street_work = null
				end_sex_scene()
				street.on_street_service_finished()
				return
			end_sex_scene()
			
			var hotel_maanger = GameData.get_area_manager("gnh")
			if hotel_maanger != null:
				
				var data = hotel_maanger.reward_calcualtor()
				var money = data[0]
				var tip = data[1]
				var points = data[2]
				var sick = data[3]
				
				
				hotel_maanger.remove_client_at_room(hotel_maanger.current_room)
				hotel_maanger.emit_signal("show_score", money, tip, points, sick)
				
				
			
			var pl = GameData.get_entity("player")
			if pl != null:
				pl.unlock_achievement(Achievements.IDS.FIRST_HOTEL_SEX)


func end_sex_scene():
		purge_all_sex_scenes()
		var area_node = get_node_or_null("../Game/")
		var main_menu = get_node_or_null("../MainMenu/")
		if area_node != null:
			get_node("../Game/").visible = true
		if main_menu != null:
			main_menu.visible = true
		GameData.emit_signal("show_ui", true)
		

func after_scene_events(id: int):
	GameData.emit_signal("update_time")
	if id == SexScene.ID.STORY_MATT_BOOB_FUCK:
		DialogueManager._start_dialogue("studio_after_boob_fuck")
	elif id == SexScene.ID.STORY_AMBER_01:
		DialogueManager._start_dialogue("amber_after_shower_scene")
	elif id == SexScene.ID.STORY_AURORA_01:
		DialogueManager._start_dialogue("after_seeing_aurora_sex_1")

func calculate_results():
	var client = Player.sex_partner as Customer
	
	var money = 0
	var price_per_tier = [60, 70, 90]
	money += price_per_tier[client.tier] * client.max_poses
	Player.money += money
	GameData.emit_signal("update_counters")
	GameData.save_game()
	
	Player.increace_time(client.max_poses)
	return money
	
