extends SceneTree

var customer


func _init():
	var sandbox_dir = OS.get_environment("XDG_DATA_HOME")
	if sandbox_dir.empty() or OS.get_user_data_dir() != sandbox_dir.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox_dir.plus_file(".disposable-test")):
		printerr("Use a disposable XDG_DATA_HOME as documented in MISTRAL_HANDOVER.md.")
		quit(2)
		return
	call_deferred("exercise")


func count_picks(weights, iterations):
	var counts = []
	for i in range(customer.skins.size()):
		counts.append(0)
	for i in range(iterations):
		var index = customer.pick_skin_index(weights)
		assert(index >= 0)
		assert(index < customer.skins.size())
		counts[index] += 1
	return counts


func exercise():
	customer = load("res://Scripts/Customer.gd").new()
	var normal = {"0": 1, "1": 1, "2": 1, "3": 1, "4": 1}
	seed(12345)
	var counts = count_picks(normal, 10000)
	for count in counts:
		var share = float(count) / 10000.0
		assert(share >= 0.17)
		assert(share <= 0.23)

	var favorite = {"0": 1, "1": 1, "2": 8, "3": 1, "4": 1}
	counts = count_picks(favorite, 10000)
	var favorite_share = float(counts[2]) / 10000.0
	assert(abs(favorite_share - 8.0 / 12.0) <= 0.05)

	count_picks({}, 1000)
	print("SMOKE PASS")
	quit()
