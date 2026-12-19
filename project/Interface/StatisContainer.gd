extends PanelContainer








func _ready() -> void :
	
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.connect("stats_updated", self, "on_stats_updated")
		pl.connect("effects_changed", $Vbox / Effects, "populate")
		on_stats_updated()
	
	
func on_stats_updated():
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	$Vbox / Stats / PopularityCounter.set_value(pl.popularity_points, pl.max_popularity)
	$Vbox / Stats / HpCounter.set_value(pl.health_points, pl.max_health)
	$Vbox / Stats / FitnessCounter.set_value(pl.fitness_points, pl.max_fitness)
	$Vbox / Stats / HappinessCounter.set_value(pl.happiness_points, pl.max_happiness)

