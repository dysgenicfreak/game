extends GDDragonBones

var skin_slots = [
	"face_acc", "eyes", "ear", "head", 
	"front_hand", "front_leg", "Asshole", 
	"body", "backleg", "head_full"
]

var hair_slots = [
	"brows", "hair_0", "hair_1", "hair_2", "hair_-1", "hair_-2"
]

var eyes_slots = [
	"pupil", 
	"pupil1", 
]

var male_skin_slots = [
	"man_body", "man_dick", "man_arm", "man_back_leg"
]

func _ready():
	fade_animation("idle", 0, - 1, 1, "grp1")
	yield(get_tree(), "idle_frame")
	
	customize()
	blink()
	


func customize():
	var slots = get_armature().get_slots()
	
	
	for slot in slots:
		var s = get_armature().get_slot(slot) as GDSlot
		
		
		if slot in skin_slots:
			var c = Player.character.get_skin_color()
			set_slot_display_color_multiplier(slot, c)
			if slot == "eyes":
				var ind = Player.character.get_eye_style()
				set_slot_by_item_name(slot, str(ind + 1))
			if slot == "face_acc":
				var ind = Player.character.face_acc_index
				set_slot_by_item_name(slot, str(ind + 1))
			continue
		
		
		if slot in eyes_slots:
			var c = Player.character.get_eye_color()
			s.set_display_color_multiplier(c)
			continue
		
		
		if slot in ["mouth"]:
			var c = Player.character.get_mouth_color()
			set_slot_display_color_multiplier(slot, c)
			continue
		
		
		
		
		if slot in hair_slots:
			var c = Player.character.get_hair_color() as Color
			var ind = Player.character.get_hair_style()
			



			set_slot_display_color_multiplier(slot, c)
			if not slot == "brows":
				set_slot_by_item_name(slot, str(ind + 1))
			else:
				var ind2 = Player.character.get_brow_style()
				set_slot_by_item_name(slot, str(ind2 + 1))
			continue
		
		
		
		if slot in male_skin_slots:
			var c = Player.sex_partner.get_skin_color()
			set_slot_display_color_multiplier(slot, c)


func fade_animation(anim: String, time: float, loop: int, layer: = 2, grp = "", fade_mode = GDArmatureDisplay.FadeOut_All):
	get_armature().fade_in(anim, time, loop, layer, grp, fade_mode)
	customize()


func blink():
	var skin_color = Player.character.get_skin_color()
	
	var ind = Player.character.get_eye_style()
	set_slot_by_item_name("eyes", "closed")
	
	set_slot_by_item_name("pupil", "empty")
	set_slot_by_item_name("pupil1", "empty")
	set_slot_display_color_multiplier("eyes_white", skin_color)
	set_slot_display_color_multiplier("eye_tick", skin_color)
	set_slot_display_color_multiplier("eye_tick1", skin_color)
	
	var t = rand_range(0.15, 0.3)
	yield(get_tree().create_timer(t), "timeout")
	set_slot_by_item_name("eyes", str(ind + 1))
	
	set_slot_display_color_multiplier("eyes_white", Color.white)
	set_slot_display_color_multiplier("eye_tick", Color.white)
	set_slot_display_color_multiplier("eye_tick1", Color.white)
	set_slot_by_item_name("pupil", "pupil")
	set_slot_by_item_name("pupil1", "pupil")
	
	
	
	
	t = rand_range(0.5, 3)
	yield(get_tree().create_timer(t), "timeout")
	blink()
