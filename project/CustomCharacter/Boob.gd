extends Sprite

var tween: Tween


func _ready() -> void :
	
	tween = find_node("Tween")
	var base_scale = scale
	tween.interpolate_property(self, "scale", Vector2(scale.x, scale.y), base_scale + Vector2(base_scale.x * 1.02, base_scale.y * 0.98), 0.5, Tween.TRANS_BACK)
	tween.interpolate_property(self, "scale", Vector2(scale.x, scale.y), base_scale + Vector2(base_scale.x * 0.98, base_scale.y * 0.98), 0.5, Tween.TRANS_BACK)
	tween.interpolate_property(self, "scale", Vector2(scale.x, scale.y), base_scale + Vector2(base_scale.x * 1.02, base_scale.y * 0.98), 0.5, Tween.TRANS_BACK)
