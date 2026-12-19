extends PanelContainer

onready var sandbox_toggle = $VBoxContainer/CenterContainer/VBoxContainer/SandboxMode


func _ready():
	sandbox_toggle.pressed = Player.sandbox_mode
	sandbox_toggle.connect("toggled", self, "_on_sandbox_mode_toggled")


func _on_sandbox_mode_toggled(pressed):
	Player.sandbox_mode = pressed
	GameData.save_game()
