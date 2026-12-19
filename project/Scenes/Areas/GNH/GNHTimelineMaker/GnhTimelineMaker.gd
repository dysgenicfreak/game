extends PanelContainer

var max_poses = 3
var total_dems = 0
var total_rights = 0


func _ready() -> void :
	$CenterContainer / PositionsSelector.visible = false
	connect("visibility_changed", $CenterContainer / Hbox / ClientDemands, "populate")

func open_selector(target):
	$CenterContainer / PositionsSelector.visible = true
	$CenterContainer / PositionsSelector / VBoxContainer / Selector.target = target


func init(poss = 3):
	GameData.emit_signal("show_ui", false)
	self.max_poses = Player.sex_partner.MAXPOSES if Player.sandbox_mode else poss
	$CenterContainer / Hbox / VBoxContainer / SexPositionsPicker.populate(max_poses)
	


func _on_StartButton_pressed() -> void :
	
	var ids = []
	for button in $CenterContainer / Hbox / VBoxContainer / SexPositionsPicker.get_children():
		if (button.is_valid()):
			ids.append(button.get_scene())
		elif not Player.sandbox_mode:
			return
	if ids.empty():
		return
	if Player.sandbox_mode:
		Player.sex_partner.max_poses = ids.size()
	_on_BackButton_pressed()
	GameData.sex_scene_player().start_timeline(ids)
	
	var gnh_manager = GameData.get_area_manager("gnh")
	if gnh_manager != null:
		if Player.sandbox_mode or total_dems == 0:
			gnh_manager.current_sex_success_ratio = 1.0
		else:
			gnh_manager.current_sex_success_ratio = total_rights / total_dems
	
	if not Player.sandbox_mode:
		Player.energy -= 5
	GameData.emit_signal("update_counters")


func _on_BackButton_pressed() -> void :
	visible = false
	GameData.emit_signal("show_ui", true)


func _on_ExitBUtton_pressed():
	$CenterContainer / PositionsSelector.visible = false
