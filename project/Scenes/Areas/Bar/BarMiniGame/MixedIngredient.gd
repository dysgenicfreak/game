extends PanelContainer

var textures = {
	- 1: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/no_ingredient.png", 
	0: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/lemon_ingredient.png", 
	1: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/honey_ingredient.png", 
	2: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/whiskey_ingredient.png", 
	3: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/bourbon_ingredient.png", 
	4: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/sugar_ingredient.png", 
	5: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/orange_ingredient.png", 
	6: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/vermouth_ingredient.png", 
	7: "res://Scenes/Areas/Bar/BarMiniGame/gfx/Ingredients/cherry_ingredient.png", 
}


func render(id: int):
	$Icon.texture = load(textures[id])
	$Icon / AnimationPlayer.play("pulse")


func clear():
	render( - 1)
	pass
