extends CenterContainer

signal okay_pressed

func _ready():
	visible = false

func _on_OkayButton_pressed():
	emit_signal("okay_pressed")
	visible = false


func render_result(mon: int, tip: int, pints: int, sick: bool):
	visible = true
	
	for c in $PanelContainer / VBoxContainer / Counters.get_children():
		c.visible = false
	$PanelContainer / VBoxContainer / OkayButton.visible = false
	
	$PanelContainer / VBoxContainer / Counters / MoneyScore.animate(mon)
	if tip > 0:
		yield(get_tree().create_timer(1), "timeout")
		$PanelContainer / VBoxContainer / Counters / TipScore.animate(tip)
	yield(get_tree().create_timer(1), "timeout")
	$PanelContainer / VBoxContainer / Counters / PointsScore.animate(pints)
	yield(get_tree().create_timer(1), "timeout")
	$PanelContainer / VBoxContainer / Counters / STD.visible = sick
	
	$PanelContainer / VBoxContainer / OkayButton.visible = true
