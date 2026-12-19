extends PanelContainer

export (PackedScene) var achievement_container
onready var container_box = $VBoxContainer / ScrollContainer / Container


func _ready() -> void :
	
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.connect("achievements_updated", self, "populate")
	populate()


func populate():
	for cild in container_box.get_children():
		cild.queue_free()
	
	var player_entity = GameData.get_entity("player")
	if player_entity == null:
		return
	
	
	for ach in Achievements.get_achievements().keys():
		var a = achievement_container.instance()
		container_box.add_child(a)
		
		var ach_data = load(Achievements.get_achievement_data(ach)) as Achievements
		
		
		var a_title = "Secret Achievement"
		var a_desc = "No hint"
		var a_icon = null
		if ( not ach_data.secret) or (ach in player_entity.unlocked_achievements):
			a_title = ach_data.achievement_title
			a_desc = ach_data.achievement_description
			
		if ach in player_entity.unlocked_achievements:
			
			a_icon = load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/CorrectIcon.png")
		
			
		a.render(a_title, a_desc, a_icon)
		
		
		
		
