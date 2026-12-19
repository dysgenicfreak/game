extends PanelContainer

export (PackedScene) var effect_shower

func populate():
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	
	var good_container = $Vbox / HBoxContainer / GoodEffects / Vbox
	var bad_container = $Vbox / HBoxContainer / BadEffects / Vbox
	
	for child in good_container.get_children():
		child.queue_free()
	
	for child in bad_container.get_children():
		child.queue_free()
	
	
	for effect in pl.effects.keys():
		if pl.effects[effect]:
			effect = int(effect)
			var data = load(Effects.get_effect_data(int(effect))) as Effects
			var b = effect_shower.instance()
			if data.good_effect:
				good_container.add_child(b)
			else:
				bad_container.add_child(b)
			b.render(effect)
			b.connect("mouse_entered", $"EffectToolTip;/PanelContainer", "render", [effect])
			b.connect("mouse_exited", self, "hide_tooltip")


func hide_tooltip():
	$"EffectToolTip;".visible = false
