extends PanelContainer

var gnh_manager

func _ready():
	gnh_manager = GameData.get_area_manager("gnh")
	
	GameData.connect("update_time", self, "render")


func render():
	
	render_stats()


func render_stats():
	if gnh_manager == null:
		return
	
	var cont = $VBoxContainer / Stars
	for i in range(cont.get_child_count()):
		var cond = (i + 1) <= gnh_manager.player_ranking
		cont.get_child(i).render(cond)
	
	
	var points = gnh_manager.promotion_points
	var max_points = gnh_manager.promotion_levels[gnh_manager.player_ranking]
	var promo_text = "Promotion points [" + str(points) + "/" + str(max_points) + "]"
	$VBoxContainer / PromoLabel.text = promo_text
	
	
	$VBoxContainer / BarContainer / ProgressBar.value = points
	$VBoxContainer / BarContainer / ProgressBar.max_value = max_points
	
	
	var gnm = GameData.get_area_manager("gnh")
	if gnm != null:
		$VBoxContainer / PromotionDelays.visible = gnm.promotion_delay > 0
		if gnm.promotion_points < 500:
			$VBoxContainer / PromotionDelays.text = str(gnm.promotion_delay) + " Days to complete!"
		else:
			$VBoxContainer / PromotionDelays.text = "More clients will come next update!"
	else:
		$VBoxContainer / PromotionDelays.visible = false
