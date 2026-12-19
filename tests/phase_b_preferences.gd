extends SceneTree


func _init():
	var sandbox_dir = OS.get_environment("XDG_DATA_HOME")
	if sandbox_dir.empty() or OS.get_user_data_dir() != sandbox_dir.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox_dir.plus_file(".disposable-test")):
		printerr("Use a disposable XDG_DATA_HOME as documented in MISTRAL_HANDOVER.md.")
		quit(2)
		return
	call_deferred("exercise")


func exercise():
	var phone = load("res://Interface/PlayerUI/Phone/PhoneUI.tscn").instance()
	root.add_child(phone)
	yield(create_timer(0.3), "timeout")
	var screen = phone.get_node("Screen")
	screen._on_Preferences_pressed()
	yield(create_timer(0.3), "timeout")
	var preferences = screen.get_node("Preferences")
	assert(preferences.visible)

	var panel_bottom = preferences.rect_global_position.y + preferences.rect_size.y
	var screen_bottom = screen.rect_global_position.y + screen.rect_size.y
	var header = preferences.get_node("VBoxContainer/HeaderPlaceholder")
	var title = preferences.get_node("VBoxContainer/AppName")
	var scroll = preferences.get_node("VBoxContainer/CenterContainer/VBoxContainer/AppearanceScroll")
	var appearance = scroll.get_node("AppearanceContainer")
	var inner = preferences.get_node("VBoxContainer/CenterContainer/VBoxContainer")

	# B1: header/logo placeholder sits above the "Preferences" title.
	assert(header != null)
	assert(header.rect_global_position.y < title.rect_global_position.y)

	# B1: the panel is inset from the screen edges so it cannot overlap adjacent UI.
	assert(preferences.margin_left == 8.0)
	assert(preferences.margin_top == 8.0)
	assert(preferences.margin_right == -8.0)
	assert(preferences.margin_bottom == -8.0)
	assert(preferences.rect_global_position.x >= screen.rect_global_position.x)
	assert(preferences.rect_global_position.y >= screen.rect_global_position.y)
	assert(panel_bottom <= screen_bottom + 0.5)
	assert(preferences.rect_global_position.x + preferences.rect_size.x <= screen.rect_global_position.x + screen.rect_size.x + 0.5)

	# B1: the tone list lives inside a ScrollContainer so no row is cut off.
	assert(scroll is ScrollContainer)
	assert(appearance.get_parent() == scroll)
	for i in range(5):
		assert(appearance.get_node("ToneRow" + str(i)) != null)

	# B1: nothing extends past the panel bottom; the scroll viewport fits too.
	assert(inner.rect_global_position.y >= preferences.rect_global_position.y - 0.5)
	assert(inner.rect_global_position.y + inner.rect_size.y <= panel_bottom + 0.5)
	assert(scroll.rect_global_position.y + scroll.rect_size.y <= panel_bottom + 0.5)
	for child in inner.get_children():
		assert(child.rect_global_position.y + child.rect_size.y <= panel_bottom + 0.5)

	# B1: the scroll viewport actually scrolls when the tone list is taller.
	assert(appearance.rect_size.y > scroll.rect_size.y)

	# B2 (read-only, timelines are not edited): the "There is nobody there" line
	# uses a character with an empty display name, never a named speaker.
	var timeline_file = File.new()
	assert(timeline_file.open("res://dialogic/timelines/timeline-1631124401.json", File.READ) == OK)
	var parsed = JSON.parse(timeline_file.get_as_text())
	timeline_file.close()
	assert(parsed.error == OK)
	var speaker_name = "unset"
	for event in parsed.result["events"]:
		if event.get("text", "") == "There is nobody there":
			var char_file = File.new()
			assert(char_file.open("res://dialogic/characters/" + event["character"], File.READ) == OK)
			var char_parsed = JSON.parse(char_file.get_as_text())
			char_file.close()
			assert(char_parsed.error == OK)
			speaker_name = char_parsed.result["display_name"]
	assert(speaker_name == "")
	assert(speaker_name != "Yguf")

	print("SMOKE PASS: phase-b-preferences-ui")
	print("SMOKE PASS")
	quit()
