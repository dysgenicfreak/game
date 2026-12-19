extends PanelContainer

var textures = {
	- 1: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/no_ingredient_no_bg.png", 
	0: "res://Scenes/Areas/Bar/BarMiniGame/gfx/results/manhattan_cocktail.png", 
	1: "res://Scenes/Areas/Bar/BarMiniGame/gfx/results/old_fashioned_cocktail.png", 
	2: "res://Scenes/Areas/Bar/BarMiniGame/gfx/results/whiskey_sour_cocktail.png", 
	3: "res://Scenes/Areas/Bar/BarMiniGame/gfx/results/boulvarider_cocktail.png", 
}


func render(id: int):
	$Icon.texture = load(textures[id])
	$Icon / AnimationPlayer.play("pulse")


func clear():
	render( - 1)
	pass
