extends GDDragonBones

var skin_slots = [
	"body", "head", "front_arm", "front_leg", 
	"back_arm", "back_boob", "back_leg", "ear", 
	"front_boob", "hand_1", "head_back", "head_front", 
	"eyes"
]

var hair_slots = [
	"hair1_1", "hair1_2", "hair1_3", "brows_1", 
	"hair2_1", "hair2_2", "hair2_3", 
	"hair3_1", "hair3_2", "hair3_3", 
	"hair4_1", "hair4_2", "hair4_3", 
	"hair5_1", "hair5_2", "hair5_3", "hair5_31", 
	"hair6_1", "hair6_2", "hair6_3", 
	"hair7_1", "hair7_2", "hair7_3", 
	"hair8_1", "hair8_2", "hair8_3", 
]

var eyes_slots = [
	"pupil", 
	"pupil1", 
]

var male_skin_slots = [
	"man_back_arm", "man_back_leg", 
	"man_balls", "man_dick", 
	"man_front_arm", "man_front_leg", 
	"man_torso"
]

func _ready():
	fade_animation("idle", 0, - 1, 1, "grp1")
	yield(get_tree(), "idle_frame")
	
	customize()
	


func customize():
	var slots = get_armature().get_slots()
	
	
	for slot in slots:
		var s = get_armature().get_slot(slot) as GDSlot
		
		
		if slot in skin_slots:
			var c = Player.character.get_skin_color()
			set_slot_display_color_multiplier(slot, c)
			continue
		
		
		if slot in eyes_slots:
			var c = Player.character.get_eye_color()
			s.set_display_color_multiplier(c)
			continue
		
		
		if slot in ["mouth", "mouth_wrapped"]:
			var c = Player.character.get_mouth_color()
			set_slot_display_color_multiplier(slot, c)
			continue
		
		
		if slot in hair_slots:
			var c = Player.character.get_hair_color() as Color
			var ind = Player.character.get_hair_style()
			if not ("hair" + str(ind + 1)) in slot and ( not "brow" in slot):
				c.a = 0
			set_slot_display_color_multiplier(slot, c)
			continue
		
		
		
		if slot in male_skin_slots:
			var c = Player.sex_partner.get_skin_color()
			set_slot_display_color_multiplier(slot, c)
			continue


func fade_animation(anim: String, time: float, loop: int, layer: = 2, grp = "", fade_mode = GDArmatureDisplay.FadeOut_All):
	get_armature().fade_in(anim, time, loop, layer, grp, fade_mode)
	customize()


func blink():
	if randi() % 2 == 0:
		return
	set_slot_display_index("eyes", 1)
	yield(get_tree().create_timer(rand_range(0.1, 0.3)), "timeout")
	set_slot_display_index("eyes", 0)


func _on_SceneAnim_dragon_anim_event(event):
	blink()
