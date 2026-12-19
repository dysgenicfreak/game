extends PanelContainer








func _ready():
	$VBoxContainer / ScrollContainer.visible = GameData.patreon_build
	$VBoxContainer / PatreonOnly.visible = not (GameData.patreon_build)





