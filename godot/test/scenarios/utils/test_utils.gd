extends Node

func _ready():
	# End test after frame
	StagTest.teardown.call_deferred()

	# Factorial tests
	print("Factorial")
	StagTest.assert_true(is_nan(StagUtils.factorial(-1)), "Negative numbers are undefined")
	StagTest.assert_equal(1, StagUtils.factorial(0), "0! = 1")
	StagTest.assert_equal(1, StagUtils.factorial(1), "1! = 1")
	StagTest.assert_equal(6, StagUtils.factorial(3), "3! = 3 * 2 * 1 = 6")
	StagTest.assert_equal(120, StagUtils.factorial(5), "5! = 5 * 4 * 3 * 2 * 1 = 20 * 6 = 120")
	StagTest.assert_equal(620448401733239409999872.0, StagUtils.factorial(24), "24! = very large number")
	StagTest.assert_equal(2024, StagUtils.factorial(24) / (StagUtils.factorial(3) * StagUtils.factorial(24-3)), "nCr(24, 3)")

	print("Defaults")
	var d: Dictionary = {
		"test": "1.0",
		"coolness": true,
		Vector2.ZERO: 5,
		"dumbness": null,
		"float": 5.0,
	}

	StagTest.assert_equal(1.0, StagUtils.default(d, "test", TYPE_FLOAT), "invalid types should be converted when possible")
	StagTest.assert_equal(0.0, StagUtils.default(d, "test", TYPE_FLOAT, 0.0), "invalid types should use override when provided")
	StagTest.assert_equal(true, StagUtils.default(d, "coolness", TYPE_BOOL), "valid types retain their value")
	StagTest.assert_equal(5, StagUtils.default(d, Vector2.ZERO, TYPE_INT), "non-string keys can be used")
	StagTest.assert_equal(false, StagUtils.default(d, "deer", TYPE_BOOL), "non-existent keys use the corresponding type fallback")
	StagTest.assert_equal(true, StagUtils.default(d, "deer", TYPE_BOOL, true), "non-existent keys use overrides when provided")
	StagTest.assert_equal("", StagUtils.default(d, "deer", TYPE_STRING), "non-existent keys return empty strings")
	StagTest.assert_true(typeof(&"") == typeof(StagUtils.default(d, "deer", TYPE_STRING_NAME)),
		"should retain proper type when loading default")

	StagTest.assert_equal("", StagUtils.default(d, "dumbness", TYPE_STRING),
		"fetched null values are returned as empty strings")
	StagTest.assert_equal(&"", StagUtils.default(d, "dumbness", TYPE_STRING_NAME),
		"fetched null values are returned as empty string names")

	StagTest.assert_equal(5, StagUtils.default(d, "float", TYPE_INT, 1),
		"numbers within reason are converted")
	StagTest.assert_equal(1, StagUtils.default(d, "float", TYPE_INT, 1, false),
		"numbers within reason are not converted without salvage")

	var files := StagUtils.walk_directory("res://test/scenarios/", [".tscn"])
	var files_actual: PackedStringArray = [
		"res://test/scenarios/example/test_hello_world.tscn",
		"res://test/scenarios/example/test_signals.tscn",
		"res://test/scenarios/example/test_tick_timers.tscn",
		"res://test/scenarios/example/test_workflow.tscn",
		"res://test/scenarios/island_builder/test_island_builder.tscn",
		"res://test/scenarios/island_builder/test_settings.tscn",
		"res://test/scenarios/logger/test_logger.tscn",
#		"res://test/scenarios/physics_server/test_raycast.tscn",
		"res://test/scenarios/queues/test_queuefloat.tscn",
		"res://test/scenarios/rope/test_interface.tscn",
		"res://test/scenarios/rope/test_tension.tscn",
		"res://test/scenarios/utils/test_utils.tscn"
	]
	StagTest.assert_equal(files_actual, files)

	var full: Dictionary = {
		"graphics_preset": 1,
		"graphics_textures": 3,
		"graphics_fog": 5,
		"accessibility_gore": false,
	}
	var contains: Dictionary = {
		"graphics_textures": 3,
		"graphics_fog": 5,
	}
	StagTest.assert_true(StagUtils.dictionary_contained(full, contains),
		"dictionaries with matching contents should validate properly")
	contains["graphics_textures"] = 2
	StagTest.assert_false(StagUtils.dictionary_contained(full, contains),
		"if contents no longer match, the method returns false")
	contains["graphics_textures"] = 3
	StagTest.assert_true(StagUtils.dictionary_contained(full, contains),
		"updating the same dictionary can fix the issue")
	contains.set("hello", "world")
	StagTest.assert_false(StagUtils.dictionary_contained(full, contains),
		"adding an unrelated key to the contains dictionary prevents match")
