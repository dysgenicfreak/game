extends SceneTree


func _init():
	var sandbox_dir = OS.get_environment("XDG_DATA_HOME")
	if sandbox_dir.empty() or OS.get_user_data_dir() != sandbox_dir.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox_dir.plus_file(".disposable-test")):
		printerr("Use a disposable XDG_DATA_HOME as documented in MISTRAL_HANDOVER.md.")
		quit(2)
		return
	call_deferred("exercise")


func exercise():
	var player = root.get_node("Player")
	var customer_script = load("res://Scripts/Customer.gd")

	# Skewed weights: tone index 2 = Favorite (8.0), the rest Normal (1.0).
	# Expected share for the favored tone: 8 / (8 + 4 * 1) = 66.7%.
	player.partner_weights = {"0": 1.0, "1": 1.0, "2": 8.0, "3": 1.0, "4": 1.0}
	seed(20240)
	var counts = [0, 0, 0, 0, 0]
	for i in range(1000):
		counts[customer_script.pick_skin_index(player.partner_weights)] += 1
	for i in range(5):
		print("OBSERVED tone ", i, ": ", "%.1f%%" % (float(counts[i]) / 10.0))
	var favored = float(counts[2]) / 1000.0
	assert(favored > 0.55, "Favored tone should dominate (expected ~66.7%)")
	for i in [0, 1, 3, 4]:
		assert(favored > 2.0 * (float(counts[i]) / 1000.0), "Favored tone should clearly beat tone " + str(i))

	# The full client-generation path must follow LIVE weight values.
	player.partner_weights = {"0": 8.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0}
	var live_counts = [0, 0, 0, 0, 0]
	for i in range(1000):
		var generated = customer_script.new()
		generated.generate(0)
		live_counts[generated.skin_index] += 1
	for i in range(5):
		print("LIVE tone ", i, ": ", "%.1f%%" % (float(live_counts[i]) / 10.0))
	assert(float(live_counts[0]) / 1000.0 > 0.55, "generate() should follow updated live weights")

	# No tone may ever be excluded under normal weights.
	player.partner_weights = {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0}
	var uniform_counts = [0, 0, 0, 0, 0]
	for i in range(1000):
		uniform_counts[customer_script.pick_skin_index(player.partner_weights)] += 1
	for i in range(5):
		assert(uniform_counts[i] > 0, "Tone " + str(i) + " should still be pickable")

	print("SMOKE PASS: phase-d-skin-weights")
	print("SMOKE PASS")
	quit()
