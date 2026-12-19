extends PanelContainer

func _ready():
	visible = false

func render(money: int, energy: int):
	visible = true
	$VBoxContainer / MoneyCounter / MoneyAmmount.text = str(money)
	$VBoxContainer / EnergyCounter / EnergyAmmount.text = str(energy)
	if energy == 0:
		$VBoxContainer / EnergyCounter.visible = false
	


func _on_Okay_pressed():
	get_parent().exit_mini_game()
