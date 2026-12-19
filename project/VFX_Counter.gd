extends PanelContainer

class_name VFXCounter

enum COUNTER_TYPE{
	ENERGY = 0, 
	HP = 1, 
	STAMINA = 2, 
	HAPPINESS = 3, 
	HUNGER = 4, 
	STRING = 5, 
	MONEY = 6, 
}

onready var counter_text = find_node("AmmouttLabel")
onready var vfx_icon = find_node("VFXIcon")


export (bool) var is_static = false
export (COUNTER_TYPE) var type




var ammount: = 0
var text_ammount: = 0


func _ready() -> void :


	pass


func render(_ammount, icon = null):
	counter_text.visible = true
	vfx_icon.visible = true
	
	
	if (_ammount is int) or (_ammount is float):
		counter_text.text = ""
		if _ammount > 0:
			counter_text.text += "+"
		counter_text.text += str(_ammount)
	else:
		counter_text.text = _ammount
	
	
	vfx_icon.texture = icon












func resize(new_size: float):
	yield(get_tree(), "idle_frame")
	rect_scale.x = new_size
	rect_scale.y = new_size


func animate_vfx():
	if is_static:
		return
	
	
	var start_pos: = rect_global_position
	var target_pos: Vector2
	var dur: = 0.6
	var interface = get_tree().current_scene.find_node("Interface")
	
	rect_global_position = start_pos
	
	if interface == null or (type == COUNTER_TYPE.STRING):
		dur = 0.4
		target_pos = start_pos + Vector2.UP * 32
	else:
		match type:
			COUNTER_TYPE.ENERGY:
				target_pos = interface.energy_counter.rect_global_position
			
			COUNTER_TYPE.HAPPINESS:
				target_pos = interface.happiness_counter.rect_global_position
			
			COUNTER_TYPE.HP:
				target_pos = interface.hp_counter.rect_global_position
			
			COUNTER_TYPE.HUNGER:
				target_pos = interface.hunger_counter.rect_global_position
			
			COUNTER_TYPE.STAMINA:
				target_pos = interface.fitness_counter.rect_global_position
			
			COUNTER_TYPE.MONEY:
				target_pos = interface.money_counter.rect_global_position
				
			_:
				target_pos = start_pos + Vector2.UP * 32
	
	
	
	$Tween.interpolate_property(self, "rect_global_position", start_pos, target_pos, dur, Tween.TRANS_SINE)
	$Tween.start()
	
	$Timer.wait_time = dur
	$Timer.start()


func export_data():
	var data = []
	
	data.append($HBoxContainer / AmmouttLabel.text)
	data.append($HBoxContainer / VFXIcon.texture)
	data.append(type)
	data.append(rect_global_position)
	return data


func set_global_pos(pos):
	rect_global_position = pos
	
func _on_Timer_timeout() -> void :
	
	var interface = get_tree().current_scene.find_node("Interface")

	
	
	if interface:
	
		match type:
				COUNTER_TYPE.ENERGY:
					interface.energy_counter.update_value(Player.energy as String)
					MusicManager.play_sfx("pop1")
				
				COUNTER_TYPE.HAPPINESS:
					interface.happiness_counter.update_value(Player.happiness as String)
					MusicManager.play_sfx("pop1")
				
				COUNTER_TYPE.HP:
					interface.hp_counter.update_value(Player.health as String)
					MusicManager.play_sfx("pop1")
				
				COUNTER_TYPE.HUNGER:
					interface.hunger_counter.update_value(Player.hunger as String)
					MusicManager.play_sfx("pop1")
				
				COUNTER_TYPE.STAMINA:
					interface.fitness_counter.update_value(Player.fitness as String)
					MusicManager.play_sfx("pop1")
					
				COUNTER_TYPE.MONEY:
					interface.money_counter.update_value(Player.fitness as String)
					MusicManager.play_sfx("coinpop")
					
				_:
					
					MusicManager.play_sfx("pop1")
					pass
	
	
	
	
	queue_free()
