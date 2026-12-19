extends Button

enum Gains{
	MONEY = 0, 
	FITNESS = 1, 
	HAPPINESS = 2, 
	HEALTH = 3, 
}
export (int) var work_hours = 2
export (int) var cost = 2
export (Array, Gains) var gain_type
export (String) var parent_name
export (String) var work_name = "Shift"


onready var manager = find_parent(parent_name).find_node("manager")


func _ready():
	
	find_node("Text").text = "    " + str(work_hours) + " Hours " + work_name
	find_node("Cost").text = str(cost)

func check():
	if Player.energy < cost:
		disabled = true
	if manager.worked_today:
		disabled = true


func _on_Work4_pressed() -> void :
	
	if Player.has_perk(Player.PERKS.TIRED):
		OkayDialgue.render("Message", "Your character is tired.\nGet some rest")
		yield(OkayDialgue, "result_done")
		return
	
	Player.energy -= cost
	
	Player.hours_worked_today += work_hours
	GameData.emit_signal("update_counters")
	
	
	var vis = get_parent().get_parent().find_node("Visualizer").find_node("CircularFill")
	vis.animate(work_hours * 2)
	
	manager.working = true
	manager.init()
	manager.worked_today = true
	GameData.save_game()
	yield(vis, "done")
	
	
	for gain in gain_type:
		get_benefits(gain)
	
	Player.time += float(work_hours)
	
	
	GameData.emit_signal("update_time")
	GameData.emit_signal("update_counters")
	manager.working = false
	manager.init()
	GameData.save_game()
	

func get_benefits(gain):
	var pay_rate = manager.payrate
	
	match (gain):
		Gains.MONEY:
			Player.money += pay_rate * work_hours * Player.payrate_mulitplier
			MusicManager.play_sfx("coinpop")
		Gains.FITNESS:
			Player.fitness += pay_rate * work_hours * Player.performance_mulitplier
			Player.no_workout_days = 0
			MusicManager.play_sfx("pop1")
			Player.update_perks()
		Gains.HEALTH:
			Player.health += pay_rate * work_hours
			MusicManager.play_sfx("pop1")
			Player.update_perks()
		Gains.HAPPINESS:
			Player.happiness += pay_rate * work_hours
			MusicManager.play_sfx("pop1")
			Player.update_perks()
