extends PanelContainer

export (Color) var good_col
export (Color) var bad_col

func render(id: int):
	var data = load(Effects.get_effect_data(id)) as Effects
	$Name.text = data.effect_name
	$BG.modulate = good_col if data.good_effect else bad_col
	

