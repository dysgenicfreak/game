extends PanelContainer

const TONE_NAMES = ["Rare", "Normal", "Often", "Favorite"]
const TONE_WEIGHTS = [0.3, 1.0, 3.0, 8.0]

onready var sandbox_toggle = $VBoxContainer/CenterContainer/VBoxContainer/SandboxMode
onready var appearance_container = $VBoxContainer/CenterContainer/VBoxContainer/AppearanceScroll/AppearanceContainer

var tone_selectors = []
var tone_chance_labels = []


func _ready():
	sandbox_toggle.pressed = Player.sandbox_mode
	sandbox_toggle.connect("toggled", self, "_on_sandbox_mode_toggled")
	build_appearance_rows()
	refresh_appearance_rows()


func build_appearance_rows():
	for i in range(Customer.skins.size()):
		var row = HBoxContainer.new()
		row.name = "ToneRow" + str(i)
		appearance_container.add_child(row)

		var swatch = ColorRect.new()
		swatch.name = "Swatch"
		swatch.rect_min_size = Vector2(24, 24)
		swatch.color = Color(Customer.skins[i])
		row.add_child(swatch)

		var label = Label.new()
		label.name = "ToneLabel"
		label.rect_min_size = Vector2(58, 0)
		label.text = "Tone " + str(i + 1)
		row.add_child(label)

		var selector = OptionButton.new()
		selector.name = "ToneSelector"
		selector.size_flags_horizontal = 3
		for level in range(TONE_NAMES.size()):
			selector.add_item(TONE_NAMES[level], level)
		selector.connect("item_selected", self, "_on_tone_selected", [i])
		row.add_child(selector)
		tone_selectors.append(selector)

		var chance = Label.new()
		chance.name = "Chance"
		chance.rect_min_size = Vector2(62, 0)
		row.add_child(chance)
		tone_chance_labels.append(chance)

	var reset = Button.new()
	reset.name = "ResetToNormal"
	reset.text = "Reset to Normal"
	reset.connect("pressed", self, "_on_reset_to_normal_pressed")
	appearance_container.add_child(reset)

	var caption = Label.new()
	caption.name = "AppearanceCaption"
	caption.autowrap = true
	caption.text = "Applies only to clients generated after this change; existing clients keep their appearance."
	appearance_container.add_child(caption)


func get_tone_weight(index):
	var key = str(index)
	if not Player.partner_weights.has(key):
		return 1.0
	return max(float(Player.partner_weights[key]), 0.0)


func refresh_appearance_rows():
	var total = 0.0
	for i in range(Customer.skins.size()):
		total += get_tone_weight(i)
	for i in range(tone_selectors.size()):
		var weight = get_tone_weight(i)
		var level = TONE_WEIGHTS.find(weight)
		if level < 0:
			level = 1
		tone_selectors[i].select(level)
		var chance = 100.0 / Customer.skins.size()
		if total > 0.0:
			chance = weight * 100.0 / total
		tone_chance_labels[i].text = "%.1f%%" % chance


func _on_sandbox_mode_toggled(pressed):
	Player.sandbox_mode = pressed
	GameData.save_game()


func _on_tone_selected(selected, tone_index):
	Player.partner_weights[str(tone_index)] = TONE_WEIGHTS[selected]
	GameData.save_game()
	refresh_appearance_rows()


func _on_reset_to_normal_pressed():
	for i in range(Customer.skins.size()):
		Player.partner_weights[str(i)] = TONE_WEIGHTS[1]
	GameData.save_game()
	refresh_appearance_rows()
